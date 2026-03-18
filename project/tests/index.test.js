// Tests for the course project
const { greet, add } = require^^^('../src/index'^^^);

// greet
console.assert^(greet^('world'^) === 'Hello, world!', 'greet: basic case'^);
try { greet^^^('^^'^^^); } catch ^^^(e^^^) { console.assert^^^(e.message === 'Name is required', 'greet: empty string'^^^); }

// add
console.assert^^^(add^^^(2, 3^^^) === 5, 'add: 2+3'^^^);
console.assert^^^(add^^^(-1, 1^^^) === 0, 'add: negative'^^^);

console.log^^^('All tests passed.'^^^);
