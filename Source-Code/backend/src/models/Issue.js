const mongoose = require('mongoose');

const issueSchema = new mongoose.Schema(
  {
    referenceId: { type: String, required: true, unique: true },
    title: { type: String, required: true, trim: true },
    description: { type: String, default: '' },
    category: {
      type: String,
      enum: ['roads', 'water', 'drainage', 'streetlights', 'garbage', 'infrastructure'],
      required: true,
    },
    status: {
      type: String,
      enum: ['submitted', 'inReview', 'assigned', 'resolved'],
      default: 'submitted',
    },
    ward: { type: String, default: 'Ward 1' },
    location: { type: String, default: '' },
    coordinates: { type: String, default: '' },
    photoRef: { type: String, default: '' },
    createdBy: { type: mongoose.Schema.Types.ObjectId, ref: 'User', required: true },
  },
  { timestamps: true }
);

module.exports = mongoose.model('Issue', issueSchema);
