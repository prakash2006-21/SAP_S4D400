CLASS z_cl_join_operator DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS z_cl_join_operator IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA firstname TYPE STRING.
  DATA lastname TYPE STRING.
  DATA age TYPE i.
  DATA city TYPE string.

  firstname = 'prakash'.
  lastname = 'selvi'.
  age = 20.
  city = 'Ariyalur'.

  data(full_name) = firstname && lastname.
  out->write( |Example 1: Basic Concatenation : { full_name }| ).
  out->write( '=====================================================' ).

  DATA(full_names) = firstname && '  ' && lastname.
  out->write( 'Example 2: Adding Space Manually using 2 methods....' ).
  out->write( |Method 1 using(' ') : { full_names }| ).
  out->write( '=====================================================' ).

  DATA(full_namess) = firstname && | | && lastname.
  out->write( 'Example 2: Adding Space Manually using 2 methods....' ).
  out->write( |Method 2 using pipeline : { full_namess }| ).
  out->write( '=====================================================' ).

  data(separator) = firstname && ' s/o ' && lastname.
  out->write( |Example 3: Using Separator 's/o' : { separator }| ).
  out->write( '=====================================================' ).

  data(mixed_expr) = 'NAME :' && firstname && | AGE :| && age.
  out->write( |Example 4: Mixing Variables and Text : { mixed_expr }| ).
  out->write( '=====================================================' ).

  data(complex_expr) = firstname && ' (age is : ' && age && ') -> city : ' && city.
  out->write( |Example 5: Complex Combination.. : { complex_expr }| ).
  ENDMETHOD.
ENDCLASS.
