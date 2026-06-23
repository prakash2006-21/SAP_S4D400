CLASS z_cl_typeconv DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.

CLASS z_cl_typeconv IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    "--- Declarations and Initializations ---

    " Numeric to character and vice versa
    DATA lv_num    TYPE i    VALUE 0.
    DATA lv_char   TYPE c LENGTH 5 VALUE ''.

    lv_num  = 12345.               " Integer initialized to 12345
    lv_char = lv_num.              " Implicit: integer to character

    lv_char = '99'.                " Character initialized to '99'
    lv_num  = lv_char.             " Implicit: character to integer

    " Date to string
    DATA lv_date TYPE d VALUE '20231231'.
    DATA lv_str  TYPE string.

    lv_str = lv_date.              " Implicit: date to string

    " Character to integer with initial (blank) value
    DATA my_char TYPE c.
    DATA my_int  TYPE i.

    my_int = my_char.              " Blank char to integer, results in 0

    " Character to packed number
    DATA my_pack TYPE p LENGTH 8 DECIMALS 2.
    my_pack = '-248.13'.           " Implicit: character to packed

    " Longer character to shorter character (truncation)
    DATA my_char10 TYPE c LENGTH 10 VALUE 'abcdefghij'.
    DATA my_char4  TYPE c LENGTH 4.

    my_char4 = my_char10.          " Only first 4 characters assigned

    " Character to string, ignore trailing blanks
    DATA my_string TYPE string.
    my_string = 'Hello '.          " Trailing blank ignored

    "--- Output Statements ---

    out->write( |Integer to character: { lv_char }| ).
    out->write( |Character '99' to integer: { lv_num }| ).
    out->write( |Date to string: { lv_str }| ).
    out->write( |Blank character to integer (should be 0): { my_int }| ).
    out->write( |Character '-248.13' to packed: { my_pack }| ).
    out->write( |Long char to short char (truncated): { my_char4 }| ).
    out->write( |Character 'Hello ' to string (no trailing space): '{ my_string }'| ).

  ENDMETHOD.

ENDCLASS.
