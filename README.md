[![CI](https://github.com/tseemann/iupak/actions/workflows/CI.yml/badge.svg)](https://github.com/tseemann/iupak/actions/workflows/CI.yml)
[![Version](https://img.shields.io/github/v/release/tseemann/iupak)](https://github.com/tseemann/iupak/releases)
[![License: GPL v3](https://img.shields.io/badge/License-GPL%20v3-blue.svg)](https://www.gnu.org/licenses/gpl-3.0.en.html)
![Don't judge me](https://img.shields.io/badge/Language-Perl_5-steelblue.svg)
[![Bioconda Downloads](https://img.shields.io/conda/dn/bioconda/iupak.svg)](https://anaconda.org/bioconda/iupak)

# iupak

Decode and display DNA IUPAC code information on the command line

## Quick Start

<img src="iupak-logo.png" align="right" width="256" alt="iupak logo">

```
% iupak
A=A	C=C	G=G	T=T	
K=GT	M=AC	R=AG	S=GC	
W=AT	Y=CT	B=CGT	D=AGT	
H=ACT	V=ACG	N=ACGT

% iupak GRANT
/G[AG]A[ACGT]T/

% iupak -t
<snip>
Y	CT
B	CGT
D	AGT
H	ACT
V	ACG
N	ACGT

% cat test/dna.fasta
>dna1
GATTACA
>dna2
GRANT

% iupak test/dna.fasta
WARNING: Input files are not supported yet.

```

## Installation

### Conda
If you are using [Conda](https://bioconda.github.io/user/install.html)
```
% conda install -c bioconda iupak # COMING SOON
% iupak -h
```

### Direct script download

```
% wget https://raw.githubusercontent.com/tseemann/iupak/refs/heads/main/iupak
% chmod +x iupak
% iupak -h
```

## Options

| Option | Description |
| --- | --- |
| `-h` | Show help and exit |
| `-v` | Print version and exit |
| `-q` | Quiet mode (suppress warnings) |
| `-t` | Output full table and exit |
| `-u` | RNA mode, use `U` instead of `T` |

## References

* [IUPAC Consortium](https://github.com/IUPAC)

## Citation

Seemann T, `iupak` **GitHub** https://github.com/tseemann/iupak

## Feedback

Please submit via the [GitHub Issues page](https://github.com/tseemann/iupak/issues)

## Licence

[GPL v3](https://raw.githubusercontent.com/tseemann/iupak/main/LICENSE)

## Author

[Torsten Seemann](https://tseemann.github.io/)
