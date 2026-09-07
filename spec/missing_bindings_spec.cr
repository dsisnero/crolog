require "./spec_helper"

describe "Missing SWI-Prolog bindings" do
  it "defines CVT_* constants with SWI-Prolog values" do
    # These constants are used by chiasmus prolog_solver.cr.
    LibProlog::CVT_ATOM.should eq(0x00000001_u32)
    LibProlog::CVT_STRING.should eq(0x00000002_u32)
    LibProlog::CVT_LIST.should eq(0x00000004_u32)
    LibProlog::CVT_INTEGER.should eq(0x00000008_u32)
    LibProlog::CVT_RATIONAL.should eq(0x00000010_u32)
    LibProlog::CVT_FLOAT.should eq(0x00000020_u32)
    LibProlog::CVT_VARIABLE.should eq(0x00000040_u32)
    LibProlog::CVT_WRITE.should eq(0x00000080_u32)
    LibProlog::CVT_WRITEQ.should eq(0x00000200_u32)
    LibProlog::CVT_EXCEPTION.should eq(0x00001000_u32)
    LibProlog::CVT_ALL.should eq(0x00000037_u32)
    LibProlog::BUF_STACK.should eq(0x00010000_u32)
    LibProlog::BUF_RING.should eq(LibProlog::BUF_STACK)
  end

  it "defines PL_exception function" do
    # Function should exist in lib binding - check type signature
    # Query is UInt8*, Term is UInt8*
    query = uninitialized LibProlog::Query
    typeof(LibProlog.exception(query)).should eq(LibProlog::Term)
  end

  it "defines PL_chars_to_term function" do
    # Function should exist in lib binding
    term = uninitialized LibProlog::Term
    typeof(LibProlog.chars_to_term(Pointer(UInt8).null, term)).should eq(Int32)
  end

  it "defines PL_clear_exception function" do
    # Function should exist in lib binding
    typeof(LibProlog.clear_exception).should eq(Nil)
  end

  it "defines PL_put_variable function" do
    # Function should exist in lib binding
    term = uninitialized LibProlog::Term
    typeof(LibProlog.put_variable(term)).should eq(Int32)
  end

  it "defines PL_get_chars function" do
    # Function should exist in lib binding
    term = uninitialized LibProlog::Term
    ptr = Pointer(Pointer(UInt8)).malloc(1)
    typeof(LibProlog.get_chars(term, ptr, 0_u32)).should eq(Int32)
  end

  it "defines PL_get_arg function" do
    # Function should exist in lib binding
    term1 = uninitialized LibProlog::Term
    term2 = uninitialized LibProlog::Term
    typeof(LibProlog.get_arg(0, term1, term2)).should eq(Int32)
  end

  it "defines PL_get_list function" do
    # Function should exist in lib binding
    term1 = uninitialized LibProlog::Term
    term2 = uninitialized LibProlog::Term
    term3 = uninitialized LibProlog::Term
    typeof(LibProlog.get_list(term1, term2, term3)).should eq(Int32)
  end

  it "defines PL_get_nil function" do
    # Function should exist in lib binding
    term = uninitialized LibProlog::Term
    typeof(LibProlog.get_nil(term)).should eq(Int32)
  end

  it "has working term_n macro" do
    # Test that term_n macro compiles correctly
    {% begin %}
      # This should compile without syntax error
      term = Pointer(UInt8).malloc(1)
      result = term_n(term, 0)
      typeof(result).should eq(Pointer(UInt8))
    {% end %}
  end
end
