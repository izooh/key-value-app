const express = require('express');
const mongoose = require('mongoose');
const bodyParser = require('body-parser');
const port = process.env.PORT || 3000;

// Import routes
const healthRouter = require('./routes/health');
const keyValueRouter = require('./routes/store');

const app = express();
app.use(bodyParser.json());

app.use('/api/health', healthRouter);
app.use('/api/store', keyValueRouter);


// MongoDB connection
const mongoURI = `mongodb://${process.env.MONGODB_HOST}/${process.env.KEY_VALUE_DB}`;
mongoose.connect(mongoURI,
     {
        auth: {
            username: process.env.KEY_VALUE_USER,
            password: process.env.KEY_VALUE_PASSWORD
        },
        useNewUrlParser: true,
        useUnifiedTopology: true,
        connectTimeoutMS: 10000, // 10 seconds

     }
    )
  .then(() =>{
    console.log('Connected to MongoDB');
    app.listen(port, () => {
      console.log(`Server is running on port ${port}`);
    });
  })
  .catch(err => console.log(err));

// Define a schema and model for key-value pairs 