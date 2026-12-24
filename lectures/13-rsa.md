# 13 - Encryption and the RSA Algorithm

> Summary of lecture 13 of Computer Systems. Not official material.

## Coding versus encryption
A computer stores only numbers, so text needs a **code table** (e.g. ASCII: `A` = 65 = 41h, `L` = 76, `M` = 77). Using a public, standard table is plain coding: anybody can read the text. If the table (or the rule that turns symbols into numbers) is **secret**, the result is **encrypted** text.

Ways to build a secret mapping:
- a privately modified code table;
- a book cipher: each character is sent as (page, line, position) in a book both sides own;
- a mathematical rule with a **key** - the modern approach.

> **Definition.** *Symmetric* encryption uses one shared key for encrypting and decrypting (XOR, AES, Blowfish). *Asymmetric* encryption uses a key pair: a **public key** to encrypt and a **private key** to decrypt (RSA). The public key can be published; only the private key must stay secret.

> **Example (XOR).** Key 0110 and message 1010: $1010 \oplus 0110 = 1100$. Applying the same key again restores the message: $1100 \oplus 0110 = 1010$. One key does both jobs, so it is symmetric.

## Secure terminal connections
Telnet is unencrypted and no longer used; SSH (built into Windows Terminal, or the PuTTY client) is used instead. SSH remembers each server's host key, so a changed key (possible attack) is noticed:
- OpenSSH stores them in `.ssh\known_hosts` in the user's profile folder;
- PuTTY stores them in the registry under `HKCU\Software\SimonTatham\PuTTY`, which can be edited with `regedit` or from PowerShell (`Get-ItemProperty HKCU:\Software\SimonTatham\PuTTY\SshHostKeys`).

## Number theory needed for RSA
> **Definition (divisibility).** For integers $a, b$: $a \mid b$ ($a$ divides $b$) if there is an integer $x$ with $a x = b$.

> **Definition (congruence).** $a \equiv b \pmod m$ if $m \mid (a - b)$, i.e. $a$ and $b$ leave the same remainder when divided by $m$. They are in the same **residue class** mod $m$.

> **Example.** Mod 3 the numbers split into three classes: $`\{0, 3, 6, 9, \dots\}`$ (remainder 0), $`\{1, 4, 7, 10, \dots\}`$ (remainder 1), $`\{2, 5, 8, 11, \dots\}`$ (remainder 2). $19 \equiv 7 \pmod 3$ because $3 \mid 12$.

> **Property (rules for congruences).** If $a \equiv b$ and $c \equiv d \pmod m$, then $a + c \equiv b + d$, $a c \equiv b d$ and $a^n \equiv b^n \pmod m$. So inside a calculation mod $m$ any number may be replaced by its remainder. If $\gcd(a, m) = 1$, then $a x \equiv a y \pmod m$ implies $x \equiv y$ (we may divide by $a$).

The last rule also means: multiplying non-congruent numbers by an $a$ coprime to $m$ keeps them non-congruent.

> **Definition (residue systems).** A *complete residue system* mod $m$ is a set of $m$ numbers, one from each residue class (e.g. 3, 4, 5 mod 3). A *reduced residue system* keeps only the elements coprime to $m$.

> **Definition (Euler's phi function).** $\varphi(m)$ = number of integers in $1 \dots m$ that are coprime to $m$ = size of a reduced residue system.

> **Example.** $m = 12$: coprime numbers 1, 5, 7, 11, so $\varphi(12) = 4$. $m = 7$: all of 1..6, so $\varphi(7) = 6$.

> **Rule.** If $p$ is prime, $\varphi(p) = p - 1$. If $m = p_1 p_2$ with distinct primes, $\varphi(m) = (p_1 - 1)(p_2 - 1)$.

Why: among $1 \dots p_1 p_2$ the multiples of $p_1$ ($p_2$ of them) and of $p_2$ ($p_1$ of them) are not coprime; $p_1 p_2$ itself is counted twice. So $\varphi(m) = p_1 p_2 - p_1 - p_2 + 1 = (p_1 - 1)(p_2 - 1)$. Check: $\varphi(15) = 2 \cdot 4 = 8$ (1, 2, 4, 7, 8, 11, 13, 14).

> **Theorem (Euler).** If $\gcd(a, m) = 1$ then $a^{\varphi(m)} \equiv 1 \pmod m$.

Idea of the proof: take a reduced residue system $r_1, \dots, r_k$ ($`k = \varphi(m)`$). Multiplying each by $a$ gives again a reduced residue system (just reordered). So the products are congruent: $`r_1 \cdots r_k \equiv a^k \, r_1 \cdots r_k`$, and dividing by the $r_i$ (allowed, they are coprime to $m$) gives $a^k \equiv 1$.

> **Theorem (Fermat).** For a prime $p$ and $\gcd(a, p) = 1$: $a^{p-1} \equiv 1 \pmod p$, hence $a^p \equiv a \pmod p$. (Special case of Euler with $\varphi(p) = p - 1$.)

## The RSA algorithm
Raise Euler's theorem to a power $b$ and multiply by $a$:

$$a^{b \varphi(m) + 1} \equiv a \pmod m \quad (\gcd(a, m) = 1).$$

So if we split the exponent $b\varphi(m) + 1 = e \cdot d$ into two factors, then $(a^e)^d \equiv a$: raising to $e$ scrambles, raising to $d$ restores.

> **Rule (key generation).**
> 1. Choose two primes $p, q$ and set $m = p q$.
> 2. Compute $\varphi(m) = (p-1)(q-1)$.
> 3. Find $b$ so that $b\varphi(m) + 1$ factors as $e \cdot d$ with $e \ne d$ (equivalently: $e d \equiv 1 \pmod{\varphi(m)}$).
> 4. Public key $(e, m)$, private key $(d, m)$.

> **Formula.** Encrypt: $c = a^e \bmod m$. Decrypt: $a = c^d \bmod m$. The message $a$ must be smaller than $m$ (and coprime to $m$ in this derivation).

### Worked example
$p = 5$, $q = 11$, $m = 55$, $\varphi(55) = 4 \cdot 10 = 40$.

- $b = 1$: $41$ is prime, no useful split.
- $b = 2$: $81 = 3 \cdot 27$. Take $e = 3$, $d = 27$. Public key $(3, 55)$, private key $(27, 55)$.

Encrypt $a = 7$: $7^3 = 343 = 6 \cdot 55 + 13$, so $c = 13$.

Decrypt $13^{27} \bmod 55$ by repeated squaring ($27 = 16 + 8 + 2 + 1$):

| power | value mod 55 |
|---|---|
| $13^2 = 169$ | 4 |
| $13^4 \equiv 4^2$ | 16 |
| $13^8 \equiv 16^2 = 256$ | 36 |
| $13^{16} \equiv 36^2 = 1296$ | 31 |

$13^{27} \equiv 31 \cdot 36 \cdot 4 \cdot 13$; $31 \cdot 36 = 1116 \equiv 16$; $16 \cdot 4 = 64 \equiv 9$; $9 \cdot 13 = 117 \equiv 7$. The original 7 is back.

> **Mistake.** A factorisation like $b\varphi(m)+1 = 3 \cdot 3$ is useless: then $e = d$ and the public key would reveal the private one. A prime $b\varphi(m)+1$ gives no split at all; try the next $b$.

> **Mistake.** Reduce after every multiplication. Computing $a^e$ in full first produces huge numbers; the congruence rules allow taking the remainder at each step.

To send text, first turn each character into a number (with a code table), then encrypt each number.

## Why RSA is secure (and when it is not)
Anyone who knows $p$ and $q$ can compute $\varphi(m)$ and then $d$ from $e$. Security therefore rests on **factoring** $m$ being hard.

> **Example (breaking a toy key).** Public key $(7, 33)$. $33 = 3 \cdot 11$, so $\varphi = 2 \cdot 10 = 20$. We need $7 d = 20 b + 1$: $b = 1$ gives $21 = 7 \cdot 3$, so $d = 3$. Check: encrypt 2: $2^7 = 128 \equiv 29$; decrypt: $29^3 = 24389 \equiv 2 \pmod{33}$.

For small moduli this takes seconds. Real keys use primes of 1024-2048 bits or more each, so $m$ has hundreds of digits; the method is simple, but factoring such an $m$ would take years of computing. The name RSA comes from its inventors Rivest, Shamir and Adleman (1977).

## In one minute
- Coding uses a public table; encryption uses a secret mapping or key.
- Symmetric: one shared key (XOR, AES); asymmetric: public + private key (RSA).
- $a \equiv b \pmod m$ means $m \mid a-b$; sums, products and powers respect congruences.
- $\varphi(p) = p-1$, $\varphi(pq) = (p-1)(q-1)$.
- Euler: $a^{\varphi(m)} \equiv 1$; Fermat: $a^{p-1} \equiv 1 \pmod p$.
- RSA: $m = pq$, $e d = b\varphi(m)+1$; encrypt $a^e \bmod m$, decrypt $c^d \bmod m$.
- Security relies on the difficulty of factoring $m$.
