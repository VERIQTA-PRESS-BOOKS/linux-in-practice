# Chapter 12: Linux Networking Fundamentals

**Book:** printed page 1487 · **Competency checklist:** printed page 2769.

| What you need | Printed pages |
| --- | --- |
| Check required tools and free local ports | 1570 |
| Create the lab page and start the server | 1576–1577 |
| Try the second loopback address | 1583–1584 |
| Try a one-request name override and a download | 1585–1586 |
| Take the Knowledge Check and check answers | 1616–1617, 1619–1620 |
| Complete Final Practice | 1618 |
| Check the route, resolver, and socket | 1621 |
| Compare the expected failures and stop the server | 1622 |
| Use the Chapter 12 Cheat Sheet | 1624–1625 |
| Compare your terminal results | 1623 and 1626 |

## Trace a request in one VM

Open two terminals inside the same disposable Ubuntu VM. Keep the Python server in Terminal 1 and run route, socket, and HTTP checks in Terminal 2. Use the loopback address from the book.

Record the selected route, the resolver result, the listening address and port, and the page returned by the successful request. Check that port 8081 has no listener before testing its expected refusal. Compare that TCP failure with the HTTP 404 from the server on port 8080.

Use the book’s hostname override for one curl invocation. After stopping the server, check that its socket is gone and the original URL fails to connect.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
