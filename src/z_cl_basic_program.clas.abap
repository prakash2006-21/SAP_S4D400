CLASS z_cl_basic_program DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS z_cl_basic_program IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  "declaration part
data: text type string,
name type string.

text = 'Hello'.
name = 'Sivam'.
text = name.
text = replace( val = 'Prakash Sivam'
sub = 'Sivam'
with = name ).
out->write( |Replacing Original Text : { text }| ). "Replacing Original Text : Prakash Sivam

text = cond #( when text = '' then 'hello' && name
else text ).
out->write( |String replacing using cond : { text }| ). "String replacing using cond : Sivam
  ENDMETHOD.
ENDCLASS.
