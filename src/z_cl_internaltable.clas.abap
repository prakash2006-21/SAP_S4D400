CLASS z_cl_internaltable DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS z_cl_internaltable IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  "Internal table declaration
  data it_table TYPE TABLE of i.

  "insert data into the table using APPEND -> keyword
  append 1024 to it_table.
  append 2 * 5 to it_table.

  data(numbers) = 233.
  APPEND numbers to it_table.

  "print values inside the table using out->write statement directly for
*  out->write( it_table ).

*------------------------------------------------------------------------------------------------------------
  "retrieve any specific values or rows inside the table
*  data(value) = it_table[ 1 ].
*  out->write( |Zero Row: { value }| ).

*------------------------------------------------------------------------------------------------------------
  "LOOP AT ... ENDLOOP is used to access and process each row individually,
  "perform calculations, validations, updates, filtering, and other business logic

   "in this loop stage we can create an workarea in both method(inline or explicit)
  LOOP AT it_table into data(lv_workarea).

  if lv_workarea > 100.
  out->write( |Row: { sy-tabix } Content { lv_workarea }| ).
  endif.

  ENDLOOP.
  ENDMETHOD.
ENDCLASS.
