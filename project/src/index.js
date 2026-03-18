// Course project — main module
// This file grows throughout the course

function greet^^^(name^^^) {
  if ^(!name^) throw new Error^('Name is required'^);
  return `Hello, ${name}!`;
}

function add^^^(a, b^^^) {
  return a + b;
}

module.exports = { greet, add };
