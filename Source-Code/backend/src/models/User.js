const mongoose = require('mongoose');

const userSchema = new mongoose.Schema(
  {
    name: { type: String, required: true, trim: true },
    email: { type: String, required: true, unique: true, lowercase: true, trim: true },
    passwordHash: { type: String, required: true, select: false },
    role: {
      type: String,
      enum: ['citizen', 'moderator', 'admin'],
      default: 'citizen',
    },
    preferredLanguage: { type: String, default: 'en' },
    ward: { type: String, default: 'Ward 1' },
  },
  { timestamps: true }
);

module.exports = mongoose.model('User', userSchema);
