#!/usr/bin/env node
// =============================================================================
// LEETED™ NANO APP — CLI LAUNCHER (npx github:7IKED/4poxxx / leeted-nano)
// Version: 1.33.007.77*_testphase-001[ALPHA] · Target Release: Januar 2027 (1.33.007.77*)
// =============================================================================
const { spawn } = require('child_process');
const path = require('path');

console.log('============================================================================');
console.log('  LEETED™ NANO APP — VERSION 1.33.007.77*_testphase-001[ALPHA]');
console.log('  Official Target Release: Januar 2027 ("1.33.007.77*")');
console.log('  Starting Local Companion Server on Port 1337 + Cloud Sync...');
console.log('============================================================================');

require(path.join(__dirname, '..', 'tablet-server.js'));
