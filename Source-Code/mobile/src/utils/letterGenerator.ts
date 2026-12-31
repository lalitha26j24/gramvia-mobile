import { LetterDraft } from '../types/letters';

export function formatPlainTextLetter(draft: LetterDraft): string {
  const today = new Date().toLocaleDateString('en-IN');
  return [
    `Date: ${today}`,
    '',
    'From:',
    draft.applicantName || '[Your Name]',
    `${draft.village || '[Village / Panchayat]'}, ${draft.district || '[District]'}`,
    draft.phone ? `Phone: ${draft.phone}` : '',
    '',
    'To:',
    draft.recipient,
    draft.village ? `${draft.village}, ${draft.district}` : draft.district,
    '',
    `Subject: ${draft.subject}`,
    '',
    'Respected Sir/Madam,',
    '',
    draft.body,
    '',
    draft.notes ? `Additional Notes: ${draft.notes}\n` : '',
    'Thank you.',
    '',
    'Yours faithfully,',
    draft.applicantName || '[Your Name]',
  ]
    .filter((line, idx, arr) => !(line === '' && arr[idx - 1] === ''))
    .join('\n');
}

export function buildPrintableHtml(draft: LetterDraft): string {
  const plain = formatPlainTextLetter(draft).replace(/\n/g, '<br/>');
  return `<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8" />
  <title>${draft.subject}</title>
  <style>
    body { font-family: Arial, sans-serif; padding: 36px; color: #0F2942; line-height: 1.6; }
    .header { border-bottom: 3px solid #0B4F3A; padding-bottom: 10px; margin-bottom: 24px; }
    .brand { color: #0B4F3A; font-weight: bold; font-size: 18px; letter-spacing: 1px; }
    .letter { font-size: 14px; }
  </style>
</head>
<body>
  <div class="header">
    <div class="brand">GRAMVIA — Printable ${draft.kind === 'complaint' ? 'Complaint' : 'Application'} Summary</div>
  </div>
  <div class="letter">${plain}</div>
</body>
</html>`;
}
