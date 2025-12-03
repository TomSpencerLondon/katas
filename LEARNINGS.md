# Katas Repository - Learning Notes

> A comprehensive TypeScript coding kata collection covering algorithms, data structures, TDD practices, and software design patterns.

---

## Table of Contents

1. [Repository Overview](#repository-overview)
2. [Project Setup & Configuration](#project-setup--configuration)
3. [Algorithm Categories](#algorithm-categories)
4. [Key Algorithms Learned](#key-algorithms-learned)
5. [Data Structures Used](#data-structures-used)
6. [Design Patterns Demonstrated](#design-patterns-demonstrated)
7. [TypeScript Techniques](#typescript-techniques)
8. [Testing Best Practices](#testing-best-practices)
9. [Individual Kata Summaries](#individual-kata-summaries)

---

## Repository Overview

| Metric | Value |
|--------|-------|
| Language | TypeScript (ES2020) |
| Total Modules | 24 katas |
| Test Coverage Required | 95% |
| Testing Framework | Jest |
| Linting | ESLint + Airbnb + Prettier |

**Purpose:** A training ground for mastering algorithms, TDD, and clean code practices through coding exercises (katas).

---

## Project Setup & Configuration

### TypeScript Configuration
```json
{
  "compilerOptions": {
    "strict": true,
    "target": "ES2020",
    "module": "commonjs"
  }
}
```

**Key takeaway:** Always use strict mode for better type safety.

### Pre-commit Hooks
The repo uses **Husky** to enforce:
- Linting passes before commit
- Test coverage meets 95% threshold

**Lesson:** Automated quality gates prevent bad code from entering the codebase.

### Useful Scripts
```bash
yarn lint          # Check code style
yarn lint:fix      # Auto-fix issues
yarn test          # Run tests
yarn test:coverage # Generate coverage report
yarn test:watch    # TDD workflow
```

---

## Algorithm Categories

### 1. Dynamic Programming
| Problem | Key Insight |
|---------|-------------|
| Maximum Path Sum (e018) | Bottom-up DP - start from bottom of triangle, propagate max values upward |
| Coin Sums (e031) | Classic coin change - each coin adds ways to reach target |

### 2. Number Theory
| Problem | Key Insight |
|---------|-------------|
| Amicable Numbers (e021) | Sum of proper divisors, optimize with sqrt |
| Quadratic Primes (e027) | Sieve for primes, test quadratic formula |
| Reciprocal Cycles (e026) | Long division simulation, detect cycles with Map |

### 3. Combinatorics
| Problem | Key Insight |
|---------|-------------|
| Lexicographic Permutations (e024) | Recursive generation with string manipulation |
| Pandigital Products (e032) | Either brute force or permutation-based approach |
| Distinct Powers (e029) | Use Set for automatic deduplication |

### 4. Greedy Algorithms
| Problem | Key Insight |
|---------|-------------|
| Display Number (Codeforces) | Maximize digits by using cheapest representation |

---

## Key Algorithms Learned

### 1. Optimized Divisor Calculation

**Problem:** Finding all divisors of a number efficiently.

**Solution:** Only iterate up to √n, add both divisor and quotient.

```typescript
function getDivisors(n: number): number[] {
  const divisors: number[] = [];
  for (let i = 1; i <= Math.sqrt(n); i++) {
    if (n % i === 0) {
      divisors.push(i);
      if (i !== n / i && n / i !== n) {
        divisors.push(n / i);
      }
    }
  }
  return divisors;
}
```

**Time Complexity:** O(√n) instead of O(n)

---

### 2. Cycle Detection in Decimals

**Problem:** Find repeating cycle length in 1/d.

**Solution:** Track remainders during long division. When a remainder repeats, we've found the cycle.

```typescript
function getCycleLength(d: number): number {
  const remainders = new Map<number, number>();
  let remainder = 1;
  let position = 0;

  while (remainder !== 0 && !remainders.has(remainder)) {
    remainders.set(remainder, position);
    remainder = (remainder * 10) % d;
    position++;
  }

  return remainder === 0 ? 0 : position - remainders.get(remainder)!;
}
```

**Key Insight:** Use a Map to store when each remainder was first seen.

---

### 3. Bottom-Up Dynamic Programming (Triangle Path)

**Problem:** Find maximum path sum through a triangle.

**Traditional approach (top-down):** Recursion with memoization.

**Better approach (bottom-up):** Start from second-to-last row, work upward.

```typescript
function maxPathSum(triangle: number[][]): number {
  const dp = [...triangle[triangle.length - 1]];

  for (let row = triangle.length - 2; row >= 0; row--) {
    for (let col = 0; col <= row; col++) {
      dp[col] = triangle[row][col] + Math.max(dp[col], dp[col + 1]);
    }
  }

  return dp[0];
}
```

**Key Insight:** Bottom-up eliminates recursion overhead and is more intuitive.

---

### 4. Coin Change (Three Approaches)

**Approach 1: Iterative DP**
```typescript
function countWays(coins: number[], target: number): number {
  const dp = Array(target + 1).fill(0);
  dp[0] = 1;

  for (const coin of coins) {
    for (let amount = coin; amount <= target; amount++) {
      dp[amount] += dp[amount - coin];
    }
  }

  return dp[target];
}
```

**Approach 2: Recursive with Memoization**
```typescript
function countWays(coins: number[], target: number, memo = new Map()): number {
  const key = `${coins.length}-${target}`;
  if (memo.has(key)) return memo.get(key);
  if (target === 0) return 1;
  if (target < 0 || coins.length === 0) return 0;

  const result =
    countWays(coins, target - coins[0], memo) +
    countWays(coins.slice(1), target, memo);

  memo.set(key, result);
  return result;
}
```

**Key Insight:** Iterative DP is often cleaner and faster than memoized recursion.

---

### 5. Permutation Generation

```typescript
function* permutations(chars: string): Generator<string> {
  if (chars.length <= 1) {
    yield chars;
    return;
  }

  for (let i = 0; i < chars.length; i++) {
    const char = chars[i];
    const remaining = chars.slice(0, i) + chars.slice(i + 1);
    for (const perm of permutations(remaining)) {
      yield char + perm;
    }
  }
}
```

**Key Insight:** Generators are perfect for permutations - they're lazy and memory-efficient.

---

### 6. Binary Conversion

```typescript
function integerToBinary(n: number): string {
  if (n === 0) return '0';

  let binary = '';
  let num = Math.abs(n);

  while (num > 0) {
    binary = (num % 2) + binary;
    num = Math.floor(num / 2);
  }

  return binary;
}

// Using built-in (simpler)
const binary = n.toString(2);
```

---

### 7. Two's Complement

```typescript
function twosComplement(binary: string): string {
  // Step 1: Invert all bits
  const inverted = binary.split('').map(b => b === '0' ? '1' : '0');

  // Step 2: Add 1
  let carry = 1;
  for (let i = inverted.length - 1; i >= 0 && carry; i--) {
    const sum = parseInt(inverted[i]) + carry;
    inverted[i] = (sum % 2).toString();
    carry = Math.floor(sum / 2);
  }

  return inverted.join('');
}
```

**Key Insight:** Two's complement = invert bits + add 1

---

## Data Structures Used

### Set - For Uniqueness
```typescript
// Counting distinct values (e029)
const distinctPowers = new Set<bigint>();
for (let a = 2n; a <= 100n; a++) {
  for (let b = 2n; b <= 100n; b++) {
    distinctPowers.add(a ** b);
  }
}
return distinctPowers.size;
```

### Map - For Tracking State
```typescript
// Cycle detection (e026)
const remainders = new Map<number, number>();
```

### BigInt - For Large Numbers
```typescript
// Fibonacci with 1000+ digits (e025)
let fib1 = 1n, fib2 = 1n;
while (fib2.toString().length < 1000) {
  [fib1, fib2] = [fib2, fib1 + fib2];
}
```

---

## Design Patterns Demonstrated

### 1. Dependency Injection (Bank Kata)

```typescript
// Bad - hard to test
class Account {
  private clock = new RealClock();
}

// Good - injectable dependencies
class Account {
  constructor(
    private clock: Clock,
    private store: TransactionStore
  ) {}
}
```

**Benefits:**
- Testable with mock dependencies
- Follows Single Responsibility Principle
- Easy to swap implementations

---

### 2. Repository Pattern

```typescript
interface TransactionStore {
  add(transaction: Transaction): void;
  getAll(): Transaction[];
}

class LocalTransactionStore implements TransactionStore {
  private transactions: Transaction[] = [];

  add(transaction: Transaction): void {
    this.transactions.push(transaction);
  }

  getAll(): Transaction[] {
    return [...this.transactions];
  }
}
```

**Benefits:**
- Abstracts data persistence
- Easy to switch storage backends
- Simplifies testing

---

### 3. Adapter Pattern

```typescript
interface Clock {
  today(): string;
}

class RealClock implements Clock {
  today(): string {
    return new Date().toLocaleDateString();
  }
}

class MockClock implements Clock {
  constructor(private date: string) {}
  today(): string { return this.date; }
}
```

---

### 4. State Machine (Spiral Numbers)

```typescript
enum Direction { Right, Down, Left, Up }

function nextDirection(current: Direction): Direction {
  return (current + 1) % 4;
}
```

---

## TypeScript Techniques

### 1. Union Types for Days/Months
```typescript
type Day = 1|2|3|4|5|6|7|8|9|10|11|12|13|14|15|16|17|18|19|20|21|22|23|24|25|26|27|28|29|30|31;
type Month = 1|2|3|4|5|6|7|8|9|10|11|12;
```

### 2. Discriminated Unions
```typescript
type TreeNode = {
  value: number;
  left?: TreeNode;
  right?: TreeNode;
};
```

### 3. Interface Segregation
```typescript
interface Clock { today(): string; }
interface Printer { print(text: string): void; }
interface TransactionStore {
  add(t: Transaction): void;
  getAll(): Transaction[];
}
```

### 4. Readonly Arrays
```typescript
function process(items: readonly number[]): number {
  // items.push(1); // Error - array is readonly
  return items.reduce((a, b) => a + b, 0);
}
```

---

## Testing Best Practices

### 1. Test Structure
```
module/
├── src/
│   └── index.ts          # Implementation
├── test/
│   └── index.test.ts     # Unit tests
└── acceptance/
    └── index.test.ts     # Integration tests
```

### 2. Test Coverage Requirements
- **Statements:** 95%
- **Branches:** 95%
- **Functions:** 95%
- **Lines:** 95%

### 3. Example Test Pattern
```typescript
describe('fizzBuzz', () => {
  it('returns Fizz for multiples of 3', () => {
    expect(fizzBuzz(3)).toBe('Fizz');
    expect(fizzBuzz(9)).toBe('Fizz');
  });

  it('returns Buzz for multiples of 5', () => {
    expect(fizzBuzz(5)).toBe('Buzz');
  });

  it('returns FizzBuzz for multiples of both', () => {
    expect(fizzBuzz(15)).toBe('FizzBuzz');
  });
});
```

### 4. TDD Workflow
1. Write failing test
2. Write minimal code to pass
3. Refactor
4. Repeat

---

## Individual Kata Summaries

### Project Euler Katas

| # | Name | Key Learning |
|---|------|--------------|
| e018 | Maximum Path Sum | Bottom-up DP |
| e019 | Sunday Counting | Date arithmetic, leap years |
| e021 | Amicable Numbers | Divisor calculation |
| e022 | Names Scores | Async file I/O, ASCII values |
| e023 | Non-Abundant Sums | Set operations, divisor sums |
| e024 | Lexicographic Permutations | Recursive permutation generation |
| e025 | 1000-Digit Fibonacci | BigInt for large numbers |
| e026 | Reciprocal Cycles | Cycle detection with Map |
| e027 | Quadratic Primes | Prime testing, quadratic formulas |
| e028 | Number Spiral | State machine, boundary tracking |
| e029 | Distinct Powers | Set deduplication |
| e030 | Digit Fifth Powers | Digit manipulation |
| e031 | Coin Sums | Multiple DP approaches |
| e032 | Pandigital Products | Permutation vs brute force |
| e033 | Digit Cancelling | Fraction simplification |

### Other Katas

| Name | Key Learning |
|------|--------------|
| FizzBuzz | Basic conditional logic |
| Bank | DI, Repository pattern, Clean Architecture |
| Binary Conversion | Number systems, bit operations |
| Two's Complement | Bit manipulation |
| Cubes | Floating-point precision |

---

## Quick Reference Cheat Sheet

### Time Complexity Optimizations
- **Divisor finding:** O(√n) using sqrt trick
- **Prime checking:** O(√n) trial division
- **Permutations:** O(n!) - use generators for memory efficiency
- **Coin change DP:** O(n × m) where n=target, m=coins

### Common Patterns
```typescript
// Deduplication
const unique = [...new Set(array)];

// Sum of array
const sum = arr.reduce((a, b) => a + b, 0);

// Check if palindrome
const isPalindrome = s => s === [...s].reverse().join('');

// Get digits of number
const digits = n.toString().split('').map(Number);
```

### Testing Mocks
```typescript
const mockClock: Clock = { today: () => '01/01/2024' };
const mockPrinter: Printer = { print: jest.fn() };
```

---

## Lessons Learned Summary

1. **Always optimize divisor calculations** with the √n trick
2. **Use Map for cycle detection** - track when you first saw each state
3. **Prefer bottom-up DP** - it's often simpler than memoized recursion
4. **Use Set for uniqueness** - automatic deduplication
5. **Use BigInt for large numbers** - native JavaScript support
6. **Inject dependencies** - makes code testable
7. **Write tests first** - TDD leads to better design
8. **Enforce quality gates** - pre-commit hooks prevent bad code
9. **Multiple solutions teach more** - compare approaches
10. **95% coverage is achievable** - with good architecture

---

*Last updated: December 2024*
