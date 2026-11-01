# configs type
type Postfixadmin::Configs = Hash[
  String[1],
  Variant[String,
    Integer,
    Array[String[1]],
    Hash,
    Undef,
  Boolean]
]
