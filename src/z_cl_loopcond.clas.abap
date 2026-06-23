CLASS z_cl_loopcond DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS z_cl_loopcond IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA lv_n TYPE i VALUE 4.

  out->write( 'DO LOOP WITH FIXED ITERATION' ).
  out->write( '***********************************' ).
  DO lv_n TIMES.   "" sy-index starts at 1, not 0!
    out->write( |Iteration { sy-index }| ).
  ENDDO.
  out->write( '***********************************' ).

*--------------------------------------------------------------------------

DATA lv_val TYPE i VALUE 10.
  out->write( 'DO LOOP WITH EXIT CONDITION' ).
  out->write( '***********************************' ).
DO.
  out->write( |{ sy-index }: { lv_val }| ).
  lv_val = lv_val - 2.

  IF lv_val <= 0.
    EXIT. " jump out of loop
  ENDIF.
ENDDO.

out->write( 'Done!' ).
out->write( '***********************************' ).

*--------------------------------------------------------------------------
  out->write( ' LOOP AT ... INTO (internal table iteration)' ).
  out->write( '***********************************' ).
" Step 1: Define a structure type
TYPES: BEGIN OF ty_student,
         name  TYPE string,
         score TYPE i,
       END OF ty_student.

" Step 2: Declare table and work area
DATA lt_students TYPE TABLE OF ty_student.
DATA ls_student  TYPE ty_student.

" Step 3: Fill the table
APPEND VALUE #( name = 'Alice' score = 90 ) TO lt_students.
APPEND VALUE #( name = 'Bob'   score = 62 ) TO lt_students.
APPEND VALUE #( name = 'Carol' score = 85 ) TO lt_students.

" Step 4: Loop — sy-tabix = actual row number in table
LOOP AT lt_students INTO ls_student.
  out->write( |Row { sy-tabix }: { ls_student-name } = { ls_student-score }| ).
ENDLOOP.

"── WHERE filter: sy-tabix shows real table position ───
LOOP AT lt_students INTO ls_student WHERE score >= 80.
  out->write( |Pass (row { sy-tabix }): { ls_student-name }| ).
ENDLOOP.
  out->write( '***********************************' ).

  ENDMETHOD.
ENDCLASS.
