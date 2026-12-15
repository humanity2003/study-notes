---
draft: true   # remove when this note is ready to publish
---

# 1. Client Server Architecture
Almost every web application that you use is built on this simple yet owerfule concept called client-server architecture. On one side, you have a client - this could be a web browser, a mobile app pr any frontend application .
And omn the other side, you have a server - a powerful machine that runs continuously to serve and handle incoming requests.
The client sends a request to store, trrieve or modify a daya.
The server receives the request , processes it, performs the necessar operations and sends back a response.
That sounds simpl,e but there is a big question: **How does the client eveb know where to find the server?**
---

# 2. IP Address
A client does not magically know where a server is, it needs an address to locate and communicate with it.
On the internet, computers identify each other using IPaddresses, which work like a phone numbers for servers.
Every publicly deployed server has a unique IP addewsss. When a cloent wants to intyeract with a server it must send request to the correct IP address,.
But ther;'s a problem:

- When we visit a website, we dont type IP address, we just enter the website name,
- We can't expect for users(even system) to memorize some random string of numbers for every service they connect to.
- And if we migrate our service to another service - it's IP address may change - breaking all direct connections.

---

# 3. DNS
Instead of dependeing on the IP addresses, we use something much more human friendly: domain names.
But we need a way to map the domain names to it;s corresponding IP address.
This is where DNS(or Domain Names System) comes in. Itr maps wasy to remember domain names (like google.com) to their corresponding IP addresses.
*This is what happens behind the scene*
- When you type google.com in the browser, the computer asks a DNS server for teh corresponding IP address
- Once the server responds back with an IP address, the browser establishes a connection with the server and make a request

Tip: You can find the IP address of a domain name. Open a terminal and type 'ping' following by the domain name. And it will return the IP address currently assigned to that domain.

---

# 4. Proxy/Reverse Proxy:
When you visit a website, your requests does not always go directly to the server - sometimes, it passes through a proxy or a reverse proxy first.

A proxy server acts as a middleman between the device and the internet.

When you request to connect to a server the proxy forwards the request to the server, gets the response and send it back to the user.
A *reverse proxy* works just the opposite way. It intercepts client request and forwards them to the backend servers based on predefined rules.

Allowing direct access to servers can pose a security risks, exposing them to threats like hackers and DDoS(a cyberattack where multiple compromised devices flood a website, server, or network with fake traffic to knock it offline for real users. Unlike a standard DoS attack that comes from a single source, DDoS attacks use a botnet (a network of hacked computers, phones, or smart devices) so the traffic is harder to trace and block.) attacks.

A reverse proxy mitigates these risks by acting as a controlled entry point that regulates incoming traffic and hides server IPs.
It can also act as a load balancer, distributing traffic across multiple servers.

# 5. Latency:
Whenever a client communicates with a server, there's a;lways a delay. One of the biggest cause of this delay is physical distance.
For example, if the server is in *New York*, but a user from India sends a request, the data has to travel ahalfway across the world -0 and rhen the response has to make the same long tgrip back.
This rpund trip delay is called latency - the total time ot takes for fata to trabel between the client and the server. High latency can make the applications feel slow and unrfesponsive.
One way to reduce latency is to deploy the servers across multiple data centers across worldwide.
Thisway, users can connect to the nearest server instead of waiting for data to travel across the globe.

*Once a connection is made, how do the clients and tge server actually communicate?*

# 6. HTTP/HTTPS:
A network protocol is a standardized set of rules that defines how data is formatted, sent, received, and understood between devices on a computer network. For web communication, we use HTTP protocol(HTTP (Hypertext Transfer Protocol) is the foundational request-response protocol that lets web browsers, apps, and servers exchange information across the World Wide Web. Created by Tim Berners-Lee in the early 1990s, it runs at the application layer and typically uses a client-server model where a client (like your browser) asks for a resource and a server sends back a reply.). 
Every time user visits a webste, the browser nad the server communicates uing a set of rule called HTTP.

That is why mosy of the URL starts with http:// or its secure version: https://

*Here;s how it works*
- The client sends a request to the server. This request includes a header(comntainng details lie the request type, browser type, and cookies) and sometimes a request body ( which carries additional data like form inputs)
- The server processes the request and responds with an HTTP response - either returning the requested data or an error message is domething goes wrong.

HTTP has a major security flaw, it sends data in plain text. This is a serious problem, especially for sensitive information like passowrds, credit card details and personal data.

That's why modern websites use HTTPS(Hypertext Transfer Protocol Secure) instead. HTTPS encrypts all data using SSL/TLS, ensuring that even if someone intercepots the request, they can't read or alter it.

But clients and servers don't directly exchange raw HTTP requests and response.
HTTPS is just a protocol for transferring data but it doesn't refine:
 - How request should be structured
 - What format the responses should be in
 - or how different cllients should interact with the servers

This is where API(Application Programming Interface) comes in.

---

# 7. API #
Think of API as a midleman that allows clients (like web and mobile apps) to communicate with servers without worrying about low-level details.

Almost every dif=gital service that is being used today - social media, e commerce, banking, even cab hailing apps - is built on APIs working together behind the scenes.

Here's how it typically works:
1. A client sends a request to an API.
2. The API, hosted on a server, process the requests - interactswith a database pr otehr services, and preparesa response.
3. The nds back the respionses in structured format - like JSON or XML, which the client understahnds and can display.

API provides a layer of abstraction.The client does not need to know how the serer processes the request - on ly that it rteturns the expected data.

But not all APIs are same. Different API stle exists to serve different needs. 
Two o the most ppular onesare REST and GraphQL.

---

# 8. REST API #

Aong the different API styles, REST(Representational State Transfer) is the most widely used.

A REST API follows a set of rules that define how cliemnts and servers communiate over HTTP in a structured way.

REST is:
- *Stateless:* Every request is independent; the server doesn't stre client states.
- *Resource based:* everythibg is treated as a resurce (eg /users. /orders, /products).
- *Uses Standard HTTP Methods:* Client interacts withy the resource using HTTP methods like:
    - GET:  Retrieves data - fetching a user profile
    - POST: Creates new data - adding a new user
    - PUT/PATCH: Updates existing data - changing user settings
    - DELETE - Removes data - deleting an account

REST APIs are great because it is simple, scalable and easy to cache, but they have limitations, especially when dealing with complex data retrieval.
REST endpoints often return more data than needed, leading to inefficient network usage. If an API doesn't return deleted data, then client might need to make multiple requests to retrieve all required information.

To address these challenges GraphQL was introduced by FaceBook in 2015.

---

# 9. GraphQL #

Unlike REST,  which forces clients to retrieve fixed sets of data, GraphQL lets clients ask for exctly what they need - nothing more and nothing less.
With REST API, if you need a user details, user profile details along with their recent posts, you might have to make multiple requests to different endpoints.

1. GET /api/users/123 -> fetch user details
2. GET /api/users/123/profile -> fetch user profile
3. GET /api/users/123/posts -> fetch user's posts

With GraphQL, you can combine those requests into one and fetch exactly the data you need in a single query:

The server responds with only the requested fields, reducing unnecessary data transfer and improving efficiency.

However, GraphQL also comes with trade-offs - it requires more processing on the server side and is not as easy to cache as REST.

Now, when a client makes a request they usually want to store or retrieve data.
But this brings another question - *where is the actual data stored*

---

# 10. Databases *