---
title: Zod
description: Runtime schema validation
tags:
  - zod
  - typescript
  - javascript
  - backend-engineering
  - api-development
  - runtime-validation
status: fundamentals-completed
zod-version: 4
created: 2026-12-07
---

# Zod - Runtime Validation with TypeScript

## 1. Introduction to Zod

### What is Zod?

Zod is a TypeScript-first schema validation library that allows us to define the expected structure of data and validate it at runtime.
It helps ensure that data received by an application conforms to the expected structure before the application processes it.

### Why do we need Zod?

TypeScript types are **erased at compile time**. They cannot check what actually arrives at runtime:

- HTTP request bodies, query strings, route params
- Environment variables
- Responses from third-party APIs
- Data read from a DB, a queue or a file
- LLM output (see [[Structured Outputs]])

Consider this incoming request body:

```json
{
  "name": "Industrial Camera",
  "price": "15000",
  "quantity": 5
}
```

Our application might expect `price` to be a number, but the incoming request contains a string. TypeScript alone cannot validate this incoming JSON at runtime.
This is where Zod becomes useful.

**Mental model:** Parse, don't validate. Turn `unknown` into a typed value once, at the edge of the system. Everything inside can then assume the data is well formed.

**Single source of truth:** write the schema once, derive the type with `z.infer`. Schema and type can never drift apart.

### Typical Use Cases

- Validating API request bodies
- Validating responses from external APIs
- Validating environment variables
- Validating AI model outputs
- Validating streaming events
- Validating messages received from queues
- Ensuring data conforms to expected application contracts

### Set up

```bash
npm install zod
```

```ts
import { z } from "zod";
```

Requirements: TypeScript 5.5+, `"strict": true` in `tsconfig.json`.

> [!warning] Zod 3 vs Zod 4
> Most tutorials online still show Zod 3. See [[#14. Zod 3 vs Zod 4 Cheat Sheet]] for the differences. Notes here use **Zod 4** syntax. If an example from a blog or Stack Overflow doesn't compile, check its Zod version first.

---

## 2. Basic Schema Definition

**Example: Product Schema**

```ts
import { z } from "zod";

const productSchema = z.object({
  name: z.string(),
  price: z.number(),
  quantity: z.number()
});
```

Here:

- `z.object()` defines an object schema.
- `z.string()` expects a string.
- `z.number()` expects a number.

**Understanding `parse()`**

```ts
const product = productSchema.parse({
  name: "Industrial Camera",
  price: "15000",
  quantity: 5
});
```

This throws an error because `price` is a string rather than a number.

```ts
const product = productSchema.parse({
  name: "Industrial Camera",
  price: 15000,
  quantity: 5
});

console.log(product);
```

If the data is valid, Zod returns the parsed data. If validation fails, Zod throws a `ZodError`.

---

## 3. Validating data using safeParse()

Instead of throwing an exception when validation fails, we can use `safeParse()`.

```ts
const result = productSchema.safeParse({
  name: "Industrial Camera",
  price: 15000,
  quantity: 5
});

if (result.success) {
  console.log(result.data);   // typed as the schema's output
} else {
  console.log(result.error);  // ZodError
}
```

We can use `result.success` to determine which result we received. TypeScript narrows `result` automatically inside each branch.

**Formatting validation errors**

Zod 4 provides several helpers to convert a `ZodError` into something usable:

```ts
if (!result.success) {
  console.log(z.treeifyError(result.error));   // nested object mirroring the schema
  console.log(z.flattenError(result.error));   // { formErrors: [], fieldErrors: { price: [...] } }
  console.log(z.prettifyError(result.error));  // human-readable string, good for logs
}
```

`treeifyError` is useful when returning validation errors to API consumers; `prettifyError` is handy in logs and scripts.

**`parse()` vs `safeParse()`**

| Feature | `parse()` | `safeParse()` |
|---|---|---|
| Valid data | Returns parsed data | Returns `{ success: true, data }` |
| Invalid data | Throws an error | Returns `{ success: false, error }` |
| Error handling | `try/catch` | Check `success` |
| Typical use | Exception-based validation, startup config | API boundaries and user input |

Practical guideline: prefer `safeParse()` at API boundaries where invalid input is an expected possibility. `parse()` is fine where invalid data is a genuine bug or should crash the app (for example, environment variables at startup).

Async variants exist (`parseAsync`, `safeParseAsync`) and are required if any refinement is asynchronous.

---

## 4. Common Validation Methods

Zod provides methods to apply additional constraints to individual fields.

### 4.1 String Validation

```ts
const userSchema = z.object({
  name: z.string().min(3),
  username: z.string().max(20),
  email: z.email(),
  website: z.url(),
  employeeCode: z.string().length(8)
});
```

Common string methods:

| Method | Purpose |
|---|---|
| `.min(n)` | Minimum string length |
| `.max(n)` | Maximum string length |
| `.length(n)` | Exact string length |
| `.regex(re)` | Must match a regular expression |
| `.trim()` | Trims whitespace (transforms the output) |
| `.toLowerCase()` | Converts to lowercase (transforms the output) |

Format validators are **top-level functions in Zod 4**: `z.email()`, `z.url()`, `z.uuid()`, `z.iso.datetime()`, `z.iso.date()`. The old method forms (`z.string().email()`) still work but are deprecated.

### 4.2 Number Validation

```ts
const measurementSchema = z.object({
  confidence: z.number().min(0).max(1),
  quantity: z.number().int().nonnegative(),
  temperature: z.number().positive(),
  adjustment: z.number().negative()
});
```

Common number methods:

| Method | Purpose |
|---|---|
| `.min(n)` | Minimum value |
| `.max(n)` | Maximum value |
| `.positive()` | Greater than zero |
| `.negative()` | Less than zero |
| `.int()` | Integer only (`z.int()` also exists in Zod 4) |
| `.nonnegative()` | Zero or greater |
| `.nonpositive()` | Zero or less |

For example, an object detection confidence score can be constrained between 0 and 1.

### 4.3 Boolean Validation

```ts
const deviceSchema = z.object({
  isActive: z.boolean(),
  isConnected: z.boolean()
});
```

A boolean field accepts only `true` or `false`.

### 4.4 Enums and Literals

```ts
const statusSchema = z.enum(["idle", "running", "faulted"]);
type Status = z.infer<typeof statusSchema>;   // "idle" | "running" | "faulted"

statusSchema.options;   // ["idle", "running", "faulted"]

z.literal("detection"); // exactly this one value
```

Use `z.enum()` for a fixed set of strings (device states, statuses, roles) and `z.literal()` for a single exact value. `z.literal()` is what makes discriminated unions work (section 8).

### 4.5 Arrays and Nested Objects

```ts
const detectionSchema = z.object({
  objectName: z.string(),
  confidence: z.number().min(0).max(1),
  boundingBox: z.object({
    x: z.number(),
    y: z.number(),
    width: z.number().positive(),
    height: z.number().positive()
  })
});

const frameResultSchema = z.object({
  frameId: z.string(),
  detections: z.array(detectionSchema).max(500),
  tags: z.array(z.string()).default([])
});
```

Nested schemas are just schemas used as values. `z.array(schema)` validates every element, and error paths include the index (e.g. `detections[2].confidence`).

---

## 5. Optional, Nullable and Default Values

These concepts are important when designing API contracts.

### 5.1 Optional

```ts
const productSchema = z.object({
  name: z.string(),
  description: z.string().optional()
});
```

The `description` property can be omitted.

Both of these are valid:

```ts
{ name: "Camera" }

{ name: "Camera", description: "Industrial AI Camera" }
```

### 5.2 Nullable

```ts
const productSchema = z.object({
  name: z.string(),
  description: z.string().nullable()
});
```

The `description` property must be present, but it can contain `null`.

Valid:

```ts
{ name: "Camera", description: null }
```

### 5.3 Nullish

```ts
description: z.string().nullish()
```

Allows either an omitted property (`undefined`) or a property containing `null`.

### 5.4 Default

```ts
const productSchema = z.object({
  name: z.string(),
  isAvailable: z.boolean().default(true)
});
```

If `isAvailable` is omitted, Zod supplies `true`.

```ts
const result = productSchema.parse({
  name: "Industrial Camera"
});

console.log(result);
```

Output:

```json
{
  "name": "Industrial Camera",
  "isAvailable": true
}
```

> [!note] `.default()` in Zod 4
> If the input is `undefined`, Zod 4 returns the default immediately without running the rest of the schema, so the default must match the **output** type. If you want the default to be run through the schema first, use `.prefault()`.

**Comparison**

| Method | Can omit property? | Can be `null`? |
|---|---|---|
| `.optional()` | Yes | No |
| `.nullable()` | No | Yes |
| `.nullish()` | Yes | Yes |
| `.default(value)` | Yes | No, unless the schema allows `null` |

---

## 6. TypeScript Integration

One of Zod's biggest advantages is that we can derive TypeScript types directly from schemas.

### Using z.infer

```ts
const employeeSchema = z.object({
  name: z.string(),
  age: z.number(),
  department: z.string()
});

type Employee = z.infer<typeof employeeSchema>;
```

The inferred type is equivalent to:

```ts
type Employee = {
  name: string;
  age: number;
  department: string;
};
```

We don't need to maintain the same structure separately in both the schema and the TypeScript type.

### Why is this important?

```ts
function createEmployee(employee: Employee) {
  console.log(employee.name);
  console.log(employee.department);
}
```

TypeScript now understands the expected structure of an employee.

### Runtime validation vs compile-time type checking

| TypeScript | Zod |
|---|---|
| Checks types during development | Validates data at runtime |
| Provides autocomplete | Checks incoming data |
| Detects type errors during compilation | Detects invalid external data |
| Types disappear at runtime | Schemas remain available at runtime |

> [!important]
> TypeScript types do not replace runtime validation. Data coming from an API, queue, database or external system must be validated when appropriate.

### Input type vs Output type

An additional useful distinction appears when using defaults, coercion or transformations.

```ts
const userSchema = z.object({
  name: z.string(),
  isActive: z.boolean().default(true)
});

type UserInput = z.input<typeof userSchema>;
type UserOutput = z.output<typeof userSchema>;
```

- `UserInput` describes the data accepted by the schema. `isActive` can be omitted.
- `UserOutput` describes the parsed data. `isActive` is always a boolean.

`z.infer<typeof userSchema>` is equivalent to `z.output<typeof userSchema>`.

---

## 7. Express API Integration

Zod can validate incoming request bodies before the application executes business logic.

### Example: Product API

```ts
import express from "express";
import { z } from "zod";

const app = express();

app.use(express.json());

const productSchema = z.object({
  name: z.string().min(3),
  price: z.number().positive(),
  quantity: z.number().int().nonnegative(),
  description: z.string().optional(),
  isAvailable: z.boolean().default(true)
});

type Product = z.infer<typeof productSchema>;

app.post("/products", (req, res) => {
  const validated = productSchema.safeParse(req.body);

  if (!validated.success) {
    return res.status(400).json({
      errors: z.treeifyError(validated.error)
    });
  }

  const product: Product = validated.data;

  // Pass validated product to the service layer.

  return res.status(201).json({
    message: "Product created successfully",
    product
  });
});
```

### What happens here?

1. Express receives the request.
2. `express.json()` parses the incoming JSON.
3. Zod validates the request body.
4. If validation fails, the API returns HTTP 400.
5. If validation succeeds, the application receives validated data.
6. The validated data can be passed to the service layer.

### Architectural principle

Validate incoming data at the application boundary.

A useful separation of responsibilities:

- **Controller:** handles HTTP requests and validation.
- **Service:** executes business logic.
- **Repository / Data Access:** handles database operations.

This keeps business logic independent of Express-specific request handling.

### Reusable validation middleware

Repeating `safeParse` in every route gets noisy. A small middleware keeps controllers clean and works for body, query and route params:

```ts
import { Request, Response, NextFunction } from "express";
import { z, ZodType } from "zod";

type Source = "body" | "query" | "params";

export const validate =
  (schema: ZodType, source: Source = "body") =>
  (req: Request, res: Response, next: NextFunction) => {
    const result = schema.safeParse(req[source]);

    if (!result.success) {
      return res.status(400).json({
        error: "validation_failed",
        details: z.treeifyError(result.error)
      });
    }

    res.locals[source] = result.data;   // parsed, coerced, unknown keys stripped
    next();
  };

app.post("/products", validate(productSchema), (req, res) => {
  const product = res.locals.body as Product;
  // ...
});
```

> [!warning] Express 5 gotcha
> In Express 5, `req.query` is a read-only getter, so `req.query = result.data` fails. Storing parsed data in `res.locals` avoids that for all three sources.

### Validating query and route params

Query values and route params always arrive as **strings**, so use coercion (section 10.3):

```ts
const listProductsQuery = z.object({
  page: z.coerce.number().int().min(1).default(1),
  limit: z.coerce.number().int().min(1).max(100).default(20),
  available: z.enum(["true", "false"]).transform(v => v === "true").optional()
});

const idParams = z.object({ id: z.uuid() });

app.get("/products", validate(listProductsQuery, "query"), listProducts);
app.get("/products/:id", validate(idParams, "params"), getProduct);
```

### Consistent validation errors

Return the same error shape everywhere (see [[API Error Handling]]): a stable machine-readable `error` code, a `400` (or `422`, pick one and keep it consistent) and field-level `details` that a frontend can map to form inputs. Never return a raw `ZodError` to clients.

---

## 8. Discriminated Unions

### What is a discriminated union?

A discriminated union allows us to define multiple possible object structures under one schema.

Each object contains a common property whose value identifies which structure applies.

This common property is called the **discriminator**.

In Zod, we use:

```ts
z.discriminatedUnion("type", [...])
```

### Example: Streaming API Events

Imagine an application consuming a streaming API.

The stream can produce different types of events:

- `delta`: a new text fragment has arrived.
- `done`: the stream has completed.
- `error`: an error has occurred.

We can model these events using one schema.

```ts
const StreamEventSchema = z.discriminatedUnion("type", [
  z.object({
    type: z.literal("delta"),
    text: z.string()
  }),
  z.object({
    type: z.literal("done"),
    finishReason: z.string().nullable()
  }),
  z.object({
    type: z.literal("error"),
    message: z.string()
  })
]);

type StreamEvent = z.infer<typeof StreamEventSchema>;
```

Here, `type` is the discriminator.

Each event has a different structure, but all events share the same discriminator property.

### Handling Different Events

```ts
function handleStreamEvent(event: StreamEvent) {
  switch (event.type) {
    case "delta":
      console.log(event.text);
      break;

    case "done":
      console.log(event.finishReason);
      break;

    case "error":
      console.error(event.message);
      break;
  }
}
```

TypeScript automatically understands which properties are available based on the value of `event.type`.

This behaviour is called **discriminated union narrowing**.

### Why is this useful?

- Handling different streaming event types.
- Modelling API response variants.
- Processing different message types.
- Defining event-driven application contracts.
- Implementing message queue consumers.

### Why not a plain `z.union()`?

`z.union()` tries each option in turn and reports errors from all of them. `z.discriminatedUnion()` reads the discriminator first and validates only the matching variant, which is faster and gives much clearer error messages.

An event whose `type` matches no variant fails validation. That is usually what you want, but it also means a producer adding a new event type will break consumers that don't know about it yet. Decide deliberately how strict a contract should be.

---

## 9. Practical Example: Machine Vision Pipeline Events

Let's apply discriminated unions to an industrial machine vision pipeline.

Imagine a pipeline producing different events during image processing.

Possible events:

| Event | Meaning |
|---|---|
| `detection` | An object has been detected |
| `warning` | A processing warning occurred |
| `completed` | Processing has finished |
| `heartbeat` | A device reports its status |

### Step 1: Define the schema

```ts
const PipelineEventSchema = z.discriminatedUnion("type", [
  z.object({
    type: z.literal("detection"),
    objectName: z.string(),
    confidence: z.number().min(0).max(1)
  }),
  z.object({
    type: z.literal("warning"),
    message: z.string()
  }),
  z.object({
    type: z.literal("completed"),
    processedCount: z.number().int().nonnegative()
  }),
  z.object({
    type: z.literal("heartbeat"),
    timestamp: z.number().int().positive()   // epoch milliseconds
  })
]);

type PipelineEvent = z.infer<typeof PipelineEventSchema>;
```

### Step 2: Implement event handling

```ts
function handlePipelineEvent(event: PipelineEvent) {
  switch (event.type) {
    case "detection":
      console.log(event.objectName);
      console.log(event.confidence);
      break;

    case "warning":
      console.log(event.message);
      break;

    case "completed":
      console.log(event.processedCount);
      break;

    case "heartbeat":
      console.log(event.timestamp);
      break;

    default: {
      // Compile-time exhaustiveness check: if a new event type is added to the
      // schema and not handled above, TypeScript reports an error here.
      const _exhaustive: never = event;
      return _exhaustive;
    }
  }
}
```

### Step 3: Validate incoming events

```ts
const result = PipelineEventSchema.safeParse(incomingData);

if (result.success) {
  handlePipelineEvent(result.data);
} else {
  console.error(z.prettifyError(result.error));
}
```

### What did we achieve?

- We defined four event structures using one schema.
- Zod validates incoming events at runtime.
- TypeScript infers the possible event types.
- The `switch` statement automatically narrows the type.
- We can safely access properties belonging to each event.
- The `never` check makes the compiler tell us when a handler is missing for a new event.

**Architectural relevance:** this approach is useful when designing event contracts between components in a machine vision pipeline or distributed application.

---

## 10. Important Concepts and Behaviour

### 10.1 Unknown Object Properties

By default, `z.object()` **strips** unknown properties from the parsed output.

```ts
const schema = z.object({
  name: z.string()
});

const result = schema.parse({
  name: "Camera",
  extraField: "ignored"
});
```

The parsed result contains only:

```json
{ "name": "Camera" }
```

| Schema | Unknown keys |
|---|---|
| `z.object({...})` | Stripped silently (default) |
| `z.strictObject({...})` | Validation fails |
| `z.looseObject({...})` | Kept in the output |

```ts
const schema = z.strictObject({
  name: z.string()
});
```

Stripping is a sensible default for API input because clients cannot smuggle in extra fields (for example `isAdmin: true`). Use `strictObject` when an API contract must reject unexpected fields.

### 10.2 Validation and Transformation

Zod can also transform data during parsing.

```ts
const nameSchema = z.string().trim().toLowerCase();

const result = nameSchema.parse("  CAMERA  ");

console.log(result);
```

Output:

```
camera
```

This means Zod can do more than simply check whether data is valid. It can also normalize data.

For custom conversions use `.transform()`. After a transform, `z.input` and `z.output` can differ:

```ts
const slugSchema = z.string().transform(s => s.toLowerCase().replace(/\s+/g, "-"));
```

### 10.3 Coercion

Query strings, route params, form data and environment variables are always strings. `z.coerce` converts the value **before** validating it:

```ts
z.coerce.number()   // "42" -> 42
z.coerce.date()     // "2026-12-25" -> Date
```

Going back to the payload from section 1, `price: "15000"` would pass `z.coerce.number()`.

> [!warning] Coerce selectively
> - Use coercion for **query strings, params and environment variables**.
> - For **JSON bodies**, prefer strict types. A client sending `"15000"` instead of `15000` is usually a client bug you want to surface, not hide.
> - `z.coerce.boolean()` is a trap: any non-empty string is truthy, so `"false"` becomes `true`. Use `z.enum(["true", "false"]).transform(v => v === "true")` instead.

---

## 11. Schema Composition

Define one **entity** schema and derive the others from it instead of copy-pasting:

```ts
const Product = z.object({
  id: z.uuid(),
  name: z.string().min(3),
  price: z.number().positive(),
  quantity: z.number().int().nonnegative(),
  createdAt: z.date()
});

const CreateProductInput = Product.omit({ id: true, createdAt: true });
const UpdateProductInput = CreateProductInput.partial();   // PATCH: all fields optional
const ProductSummary     = Product.pick({ id: true, name: true });
const ProductWithOwner   = Product.extend({ ownerId: z.uuid() });
```

| Method | Purpose |
|---|---|
| `.pick({...})` | Keep only these keys |
| `.omit({...})` | Drop these keys |
| `.partial()` | Make all keys optional (typical for PATCH) |
| `.required()` | Make all keys required |
| `.extend({...})` | Add or override keys (replaces `.merge()` from Zod 3) |
| `.keyof()` | Enum of the schema's keys |

Typical CRUD pattern: **entity schema → Create / Update / Summary schemas**, each with its own `z.infer` type.

---

## 12. Refinements (Custom Validation)

Built-in checks cannot express every rule. `.refine()` adds a custom one, which is useful for rules that involve several fields:

```ts
const timeRangeSchema = z
  .object({
    startTime: z.coerce.date(),
    endTime: z.coerce.date()
  })
  .refine(r => r.endTime > r.startTime, {
    error: "endTime must be after startTime",
    path: ["endTime"]          // attach the error to this field
  });
```

- Custom messages use `{ error: "..." }` in Zod 4 (Zod 3 used `{ message: "..." }`).
- Use `.superRefine()` when one check needs to report several issues.
- Refinements on an object only run once all of its fields have parsed successfully.

---

## 13. Environment Variable Validation

Fail fast at startup with a clear message instead of failing mysteriously later:

```ts
// env.ts
import { z } from "zod";

const Env = z.object({
  NODE_ENV: z.enum(["development", "test", "production"]).default("development"),
  PORT: z.coerce.number().int().default(3000),
  DATABASE_URL: z.url(),
  API_KEY: z.string().min(1)
});

export const env = Env.parse(process.env);   // crashes at startup if invalid
```

Import `env` everywhere instead of reading `process.env` directly. You get typed, validated, defaulted configuration in one place. This is a case where `parse()` (throwing) is the right choice, because an invalid configuration should stop the application.

---

## 14. Zod 3 vs Zod 4 Cheat Sheet

| Topic | Zod 3 | Zod 4 |
|---|---|---|
| Email / UUID / URL | `z.string().email()` | `z.email()`, `z.uuid()`, `z.url()` (method forms deprecated) |
| Error message | `{ message: "..." }` | `{ error: "..." }` (`message` deprecated) |
| Error list | `error.errors` | `error.issues` |
| Error formatting | `error.format()` / `.flatten()` | `z.treeifyError()` / `z.flattenError()` / `z.prettifyError()` |
| Merge objects | `.merge(other)` | `.extend(other.shape)` or spread |
| Strict / loose objects | `.strict()` / `.passthrough()` | `z.strictObject()` / `z.looseObject()` |
| Native enums | `z.nativeEnum(E)` | `z.enum(E)` |
| Records | `z.record(valueSchema)` | `z.record(keySchema, valueSchema)` |
| Integers | `z.number().int()` | `z.int()` also available |
| JSON Schema | third-party libraries | built-in `z.toJSONSchema()` |
| `.default()` | parsed through the schema | returns the default as-is (use `.prefault()` for old behaviour) |

---

## 15. Common Mistakes to Avoid

| Mistake | Correct approach |
|---|---|
| Assuming TypeScript validates external JSON | Use Zod at runtime |
| Using `parse()` without handling exceptions | Consider `safeParse()` |
| Confusing optional and nullable | Remember omitted vs `null` |
| Using `z.discriminationUnion()` | Use `z.discriminatedUnion()` |
| Defining a discriminator with `z.string()` | Use `z.literal()` for each variant |
| Passing unvalidated data to business logic | Pass parsed data instead |
| Maintaining duplicate TypeScript interfaces and schemas | Use `z.infer` where appropriate |
| Using `z.coerce.boolean()` on `"false"` | Parse `"true"`/`"false"` explicitly |
| Validating only on the client | Always validate on the server; client validation is UX only |
| Returning raw `ZodError` objects to API consumers | Convert to a consistent error format |
| Using `z.any()` | Use `z.unknown()` and narrow with a schema |
| Assuming `z.infer` is the input type when defaults or transforms exist | Use `z.input` for the accepted shape |

---

## 16. Practical Applications in My Engineering Work

Zod can be useful in several areas of AI, robotics and backend engineering.

| Application | Possible use |
|---|---|
| AI API integration | Validate structured model responses |
| Streaming APIs | Validate incoming stream events |
| Backend APIs | Validate request and response payloads |
| Machine vision pipeline | Validate detection and processing events |
| Message queues | Validate messages before processing |
| Device communication | Validate device configuration and status messages |
| Application configuration | Validate environment variables at startup |

### Application to a machine vision pipeline

For a machine vision pipeline, different components may exchange detection results, processing status, warnings and device events.

Zod can help establish clear data contracts between TypeScript-based services and consumers.

For Python-based services such as FastAPI, the corresponding validation approach is generally **Pydantic** rather than Zod.

### Zod and structured LLM output

The OpenAI and Anthropic TypeScript SDKs can accept a Zod schema to describe the shape of a model response and parse it back into typed data. Even then, handle failures: output can be refused, truncated or incomplete, so check the result before passing it to application logic. See [[Structured Outputs]].

### Zod, JSON Schema and OpenAPI

Zod 4 can export JSON Schema with `z.toJSONSchema(schema)`, and community libraries (for example `zod-openapi`) can generate OpenAPI specs from schemas. This lets one schema serve as validator, TypeScript type and API documentation. Whether Zod or a hand-written OpenAPI spec is the source of truth is a good topic for an ADR (see [[Architecture Decision Records]]).

---

## 17. Key Takeaways

| Concept | What I learned |
|---|---|
| Zod | Runtime schema validation |
| `z.object()` | Defines object structures |
| `z.string()` / `z.number()` | Defines expected property types |
| `.optional()` | Allows omitted properties |
| `.nullable()` | Allows `null` values |
| `.default()` | Supplies default values |
| `parse()` | Validates and throws on failure |
| `safeParse()` | Validates without throwing on failure |
| `z.infer` / `z.input` / `z.output` | Derives TypeScript types |
| `z.discriminatedUnion()` | Defines multiple object variants |
| Type narrowing | Identifies available properties based on the discriminator |
| `z.treeifyError()` | Structures validation errors |
| `z.coerce` | Converts strings from queries, params and env vars |
| `.pick()` / `.omit()` / `.partial()` | Derive schemas from one entity schema |
| `.refine()` | Custom and cross-field rules |

**Core principle:** Zod validates data at runtime. TypeScript helps us work with validated data safely during development.
Together, they improve reliability at application boundaries.

---

## 18. Interview Questions

(Move to `98 Interview Questions` if you prefer to keep them in one place.)

1. **Why do you need runtime validation if you already use TypeScript?**
   Types are erased at compile time and cannot verify external data. Zod checks it at the boundary.
2. **What does `z.infer` give you, and why does it matter?**
   The static type derived from the schema, giving one source of truth.
3. **`parse()` vs `safeParse()`?**
   `parse()` throws a `ZodError`; `safeParse()` returns `{ success, data | error }`. Prefer `safeParse()` where invalid input is expected.
4. **Optional vs nullable vs nullish?**
   Optional can be omitted, nullable can be `null`, nullish allows both.
5. **What happens to unknown keys by default?**
   They are stripped. Use `strictObject` to reject or `looseObject` to keep them.
6. **When would you use a discriminated union instead of a union?**
   When variants share a tag field. It validates only the matching variant, gives better errors and enables type narrowing.
7. **Why `z.coerce` for query parameters but not for JSON bodies?**
   Query values are always strings. In JSON bodies a wrong type is a client bug that should be surfaced.
8. **How would you build a PATCH schema from a create schema?**
   `CreateSchema.partial()`.
9. **Where does validation belong in a layered architecture?**
   At the boundary (controller or middleware) for input shape. Business rules stay in the service layer.
10. **Zod vs Pydantic?**
    Same idea in different ecosystems: Zod for TypeScript/JavaScript, Pydantic for Python (e.g. FastAPI).

---

## 19. Learning Progress

- [x] Understand Zod and runtime validation
- [x] Create basic object schemas
- [x] Apply string and number constraints
- [x] Understand optional, nullable and default values
- [x] Use `parse()` and `safeParse()`
- [x] Format validation errors
- [x] Integrate Zod with TypeScript using `z.infer`
- [x] Validate Express API requests
- [x] Understand discriminated unions
- [x] Implement TypeScript type narrowing
- [x] Validate streaming and pipeline events
- [ ] Practise coercion for query params and env vars
- [ ] Derive Create / Update schemas with `.omit()` and `.partial()`
- [ ] Write a reusable Express validation middleware
- [ ] Write unit tests for schemas (empty value, wrong type, extra key, defaults)

**Status:** Fundamentals completed.

---

## 20. Further Learning

Topics to explore when a practical requirement arises:

- `.superRefine()` for multi-issue custom validation.
- `.pipe()` and preprocessing.
- Async validation (`parseAsync`, async refinements).
- Sharing schemas between backend and frontend (e.g. Angular) in a shared package.
- `z.toJSONSchema()` and OpenAPI generation.
- Zod integration with API frameworks.

**Next practical exercise:** use Zod to validate a structured AI model response and handle invalid or incomplete output before passing it to application logic.

**Tip:** schemas are pure functions, so they are cheap to unit test. Test the failure cases, not just the happy path.

---

## Related Topics

[[TypeScript]]
[[REST API Design]]
[[API Error Handling]]
[[OpenAI API]]
[[Responses API]]
[[Structured Outputs]]
[[Streaming]]
[[Event Driven Architecture]]
[[Architecture Decision Records]]
[[03 Software Architecture/02 Messaging & Event Driven Architecture/Message Queues|Message Queues]]
