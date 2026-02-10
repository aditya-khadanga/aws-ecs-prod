require('http').createServer((req,res)=>{
  if (req.url.startsWith('/api')) {
    res.end("API OK");
  } else {
    res.end("Backend Running");
  }
}).listen(8080);
