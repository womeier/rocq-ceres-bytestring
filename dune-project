(lang dune 3.21)
(using rocq 0.11)
(name rocq-ceres-bytestring)
(version dev)

(generate_opam_files true)
(maintenance_intent)

(source (github peregrine-project/rocq-ceres-bytestring))
(license MIT)
(authors "Li-yao Xia")
(maintainers "The Peregrine team")

(package
 (name rocq-ceres-bytestring)
 (synopsis "Library for serialization via S-expressions using bytestrings")
 (depends
  (rocq-core (>= 9.0~))
  rocq-stdlib
  rocq-equations
  (rocq-metarocq-utils (>= 1.4~)))
)
