import http
import net
import .index

main:
  network := net.open
  server-socket := network.tcp-listen 0
  port := server-socket.local-address.port
  print "Listening on http://$network.address:$port/"

  clients := []
  server := http.Server --max-tasks=5
  server.listen server-socket:: | request/http.RequestIncoming response-writer/http.ResponseWriter |
    if request.path == "/" or request.path == "/index.html":
      response-writer.headers.add "Content-Type" "text/html"
      response-writer.out.write INDEX-HTML
    else if request.path == "/ws":
      web-socket := server.web-socket request response-writer
      // The result is null if the request isn't a WebSocket request.
      if web-socket: chat web-socket clients
    else:
      response-writer.write-headers http.STATUS-NOT-FOUND --message="Not Found"

chat web-socket/http.WebSocket clients/List -> none:
  clients.add web-socket
  try:
    while data := web-socket.receive:
      // Use a copy, since clients can come and go while we are sending.
      clients.copy.do: | client/http.WebSocket |
        // A client that is gone, or that doesn't read its messages, must not
        // affect the others.
        exception := catch: with-timeout --ms=5_000: client.send data
        if exception: clients.remove client
  finally:
    clients.remove web-socket
