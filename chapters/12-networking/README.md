# Chapter 12: Linux Networking Fundamentals

**Book:** printed page 1516 · **Competency checklist:** printed page 2649.

| What you need | Printed pages |
| --- | --- |
| Check required tools and free local ports | 1598A |
| Create the lab page and start the server | 1604–1605 |
| Try the second loopback address | 1610–1611 |
| Try a one-request name override and a download | 1612–1613 |
| Take the Knowledge Check and check answers | 1642A–1642A2, 1642A4–1642A5 |
| Complete Final Practice | 1642A3 |
| Check the route, resolver, and socket | 1642A6 |
| Compare the expected failures and stop the server | 1642A7 |
| Use the Chapter 12 Cheat Sheet | 1642B–1642B2 |
| Compare your terminal results | 1642A7T and 1642T |

## Trace a request in one VM

Open two terminals inside the same disposable Ubuntu VM. Keep the Python server in Terminal 1 and run route, socket, and HTTP checks in Terminal 2. Use the loopback address from the book.

Record the selected route, the resolver result, the listening address and port, and the page returned by the successful request. Check that port 8081 has no listener before testing its expected refusal. Compare that TCP failure with the HTTP 404 from the server on port 8080.

Use the book’s hostname override for one curl invocation. After stopping the server, check that its socket is gone and the original URL fails to connect.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
