require 'webrick'

server = WEBrick::HTTPServer.new(Port: 8080)

server.mount_proc '/' do |req, res|
  puts "Received Request:"
  puts "Method: #{req.request_method}"
  puts "Path: #{req.path}"
  puts "Headers: #{req.header}"
  puts "Body: #{req.body}"

  res['Content-Type'] = 'text/plain'
  res.body = "1234567890"
end

trap('INT') { server.shutdown }
server.start
