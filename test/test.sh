#!/usr/bin/env bats

setup() {
  name="iupak"
  bats_require_minimum_version 1.5.0
  dir=$(dirname "$BATS_TEST_FILENAME")
  cd "$dir"
  bin="$dir/../$name"
}

@test "Script syntax check" {
  run -0 perl -c "$dir/../$name"
}
@test "Version" {
  run -0 $bin -v
  [[ "$output" =~ ^${name}\ [0-9]+\.[0-9]+\.[0-9]+$ ]]
}
@test "Help" {
  run -0 $bin -h
  [[ "$output" =~ "SYNOPSIS" ]]
  [[ "$output" =~ "USAGE" ]]
  [[ "$output" =~ "OPTIONS" ]]
  [[ "$output" =~ "HOMEPAGE" ]]
  [[ "$output" =~ "https://github.com/tseemann/iupak" ]]
  [[ "${lines[-1]}" == "END" ]]
}
@test "No parameters" {
  run -0 $bin
  [[ "${#lines[@]}" -eq 4 ]]
  [[ "$output" =~ "N=ACGT" ]]
  [[ ! "${lines[0]}" =~ $'\t'$ ]]
}
@test "No parameters -u (RNA compact table)" {
  run -0 $bin -u
  [[ "${#lines[@]}" -eq 4 ]]
  [[ "$output" =~ "N=ACGU" ]]
  [[ ! "$output" =~ "T" ]]
}
@test "Bad option" {
  run -2 $bin -X
  [[ "$output" =~ "Unknown option" ]]
  [[ ! "$output" =~ "USAGE" ]]
}
@test "Show table -t" {
  run -0 $bin -t
  [[ "${#lines[@]}" -eq 15 ]]
  [[ "$output" =~ "ACGT" ]]
  [[ ! "$output" =~ "=" ]]
}
@test "Show table -t -u (RNA)" {
  run -0 $bin -t -u
  [[ "${#lines[@]}" -eq 15 ]]
  [[ "$output" =~ "ACGU" ]]
  [[ ! "$output" =~ "T" ]]
  [[ ! "$output" =~ "=" ]]
}
@test "DNA string" {
  run -0 $bin "RANT"
  [[ "${lines[0]}" == '/[AG]A[ACGT]T/' ]]
}
@test "Lowercase DNA string" {
  run -0 $bin "grant"
  [[ "${lines[0]}" == '/G[AG]A[ACGT]T/' ]]
}
@test "All 15 IUPAC DNA codes" {
  run -0 $bin "ACGTMRWSYKVHDBN"
  [[ "${lines[0]}" == '/ACGT[AC][AG][AT][GC][CT][GT][ACG][ACT][AGT][CGT][ACGT]/' ]]
}
@test "All 15 IUPAC codes -u (RNA)" {
  run -0 $bin -u "ACGUMRWSYKVHDBN"
  [[ "${lines[0]}" == '/ACGU[AC][AG][AU][GC][CU][GU][ACG][ACU][AGU][CGU][ACGU]/' ]]
}
@test "RNA string -u converts T to U" {
  run -0 $bin -u "GRANT"
  [[ "${lines[0]}" == '/G[AG]A[ACGU]U/' ]]
}
@test "Multiple DNA arguments" {
  run -0 $bin "GATTACA" "GRANT"
  [[ "${#lines[@]}" -eq 2 ]]
  [[ "${lines[0]}" == '/GATTACA/' ]]
  [[ "${lines[1]}" == '/G[AG]A[ACGT]T/' ]]
}
@test "Input file warns unsupported" {
  run -0 $bin "dna.fasta"
  [[ "$output" =~ "WARNING:" ]]
  [[ "$output" =~ "Input files are not supported yet." ]]
}
@test "Quiet mode -q suppresses file warning" {
  run -0 $bin -q "dna.fasta"
  [[ -z "$output" ]]
}
@test "Non-IUPAC warning and regex escaping" {
  run -0 $bin "A/B"
  [[ "$output" =~ "WARNING:" ]]
  [[ "$output" =~ '/A\/[CGT]/' ]]
}
@test "Quiet mode -q suppresses non-IUPAC warning" {
  run -0 $bin -q "A/B"
  [[ ! "$output" =~ "WARNING:" ]]
  [[ "${lines[0]}" == '/A\/[CGT]/' ]]
}
