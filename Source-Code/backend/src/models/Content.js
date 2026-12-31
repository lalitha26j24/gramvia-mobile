const mongoose = require('mongoose');

const contentSchema = new mongoose.Schema(
  {
    title: { type: String, required: true, trim: true },
    type: {
      type: String,
      enum: ['guide', 'scheme', 'announcement', 'translation'],
      required: true,
    },
    language: { type: String, default: 'en' },
    body: { type: String, required: true },
    sourceLabel: { type: String, default: 'Panchayat Official Notice' },
    verification: {
      type: String,
      enum: ['pending', 'verified', 'flagged'],
      default: 'pending',
    },
    updatedBy: { type: mongoose.Schema.Types.ObjectId, ref: 'User' },
  },
  { timestamps: true }
);

module.exports = mongoose.model('Content', contentSchema);
