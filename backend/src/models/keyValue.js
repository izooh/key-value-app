const moongoose = require('mongoose');

const keyValueSchema = new moongoose.Schema({
    key: { type: String, required: true, unique: true },
    value: { type: String, required: true }
});

const KeyValue = moongoose.model('KeyValue', keyValueSchema);

module.exports = KeyValue;