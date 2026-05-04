const express = require('express');
const keyValueRouter = express.Router();

 const KeyValue = require('../models/keyValue');


keyValueRouter.post('/', async(req, res) => {
    const { key, value } = req.body;
     try {

        if (!key || !value) {
            return res.status(400).json({ message: 'Key and value are required' });
        }

         const existingkeyValue =await KeyValue.findOne({ key });
        if (existingkeyValue) {
            return res.status(409).json({ message: 'Key already exists' });
        }

        const newKeyValue = new KeyValue({ key, value });
        await newKeyValue.save();
       
        res.json({ message: 'Key-Value pair saved successfully!' });
        
     } catch (error) {
        console.error('Error saving key-value pair:', error);
        return res.status(500).json({ message: 'Internal Server Error' });
        
     }

});

keyValueRouter.get('/:key', async(req, res) => {
 try {
    const { key } = req.params;
     const keyValue = await KeyValue.findOne({ key });
    if (!keyValue) {
        return res.status(404).json({ message: 'Key not found' });
    }
    res.json({ key: keyValue.key, value: keyValue.value });

 } catch (error) {
    console.error('Error retrieving key-value pair:', error);
    return res.status(500).json({ message: 'Internal Server Error' });
    
 }
});

keyValueRouter.put('/:key', async(req, res) => {
  try { 
    const { key } = req.params;
    const { value } = req.body;

    if (!value) {
        return res.status(400).json({ message: 'Value is required' });
    }

    const updatedKeyValue = await KeyValue.findOneAndUpdate({ key }, { value }, { new: true }); 
    if (!updatedKeyValue) {
        return res.status(404).json({ message: 'Key not found' });
    }   
    res.json({ message: 'Key-Value put API is working!' });
  } catch (error) {
    console.error('Error updating key-value pair:', error);
    return res.status(500).json({ message: 'Internal Server Error' });
  }
});

keyValueRouter.delete('/:key', (req, res) => {
  try {
    const { key } = req.params;
    const deletedKeyValue = KeyValue.findOneAndDelete({ key });
    if (!deletedKeyValue) {
        return res.status(404).json({ message: 'Key not found' });
    }
    res.json({ message: 'Key-Value delete API is working!' });
  } catch (error) {
    console.error('Error deleting key-value pair:', error);
    return res.status(500).json({ message: 'Internal Server Error' });
  }
});


module.exports = keyValueRouter;