const express = require('express'); const app = express();
const port = process.env.PORT || 8080;
app.get('/', (_,res)=>res.json({ok:true, ts:new Date().toISOString()}));
app.listen(port, ()=>console.log(`listening on ${port}`));
