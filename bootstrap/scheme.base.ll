declare align 8 ptr @rt_alloc_words(i64)
declare i64 @rt_cons(i64, i64)
declare i64 @rt_car(i64)
declare i64 @rt_cdr(i64)
declare i64 @rt_set_car(i64, i64)
declare i64 @rt_set_cdr(i64, i64)
declare i64 @rt_box(i64)
declare i64 @rt_unbox(i64)
declare i64 @rt_set_box(i64, i64)
declare i64 @rt_add(i64, i64)
declare i64 @rt_sub(i64, i64)
declare i64 @rt_mul(i64, i64)
declare i64 @rt_div(i64, i64)
declare i64 @rt_quotient(i64, i64)
declare i64 @rt_remainder(i64, i64)
declare i64 @rt_modulo(i64, i64)
declare i64 @rt_num_eq(i64, i64)
declare i64 @rt_lt(i64, i64)
declare i64 @rt_make_flonum(double)
declare i64 @rt_string_to_flonum(i64)
declare i64 @rt_flonum_to_string(i64)
declare i64 @rt_flonum_p(i64)
declare i64 @rt_number_p(i64)
declare i64 @rt_real_p(i64)
declare i64 @rt_inexact_p(i64)
declare i64 @rt_exact_to_inexact(i64)
declare i64 @rt_inexact_to_exact(i64)
declare i64 @rt_finite_p(i64)
declare i64 @rt_nan_p(i64)
declare i64 @rt_flo_floor(i64)
declare i64 @rt_flo_ceiling(i64)
declare i64 @rt_flo_truncate(i64)
declare i64 @rt_flo_round(i64)
declare i64 @rt_sqrt(i64)
declare i64 @rt_exp(i64)
declare i64 @rt_log(i64)
declare i64 @rt_sin(i64)
declare i64 @rt_cos(i64)
declare i64 @rt_tan(i64)
declare i64 @rt_asin(i64)
declare i64 @rt_acos(i64)
declare i64 @rt_atan(i64)
declare i64 @rt_atan2(i64, i64)
declare i64 @rt_pow(i64, i64)
declare i64 @rt_write_char(i64)
declare i64 @rt_null_p(i64)
declare i64 @rt_pair_p(i64)
declare i64 @rt_procedure_p(i64)
declare i64 @rt_make_string_1(i64)
declare i64 @rt_make_vector_1(i64)
declare i64 @rt_make_bytevector_1(i64)
declare i64 @rt_port_write_string_from(i64, i64, i64)
declare i64 @rt_port_write_string_range(i64, i64, i64, i64)
declare i64 @rt_string_copy_from(i64, i64)
declare i64 @rt_eq_p(i64, i64)
declare i64 @rt_eqv_p(i64, i64)
declare i64 @rt_equal(i64, i64)
declare i64 @rt_not(i64)
declare i64 @rt_intern(ptr)
declare i64 @rt_make_string(ptr, i64)
declare i64 @rt_char_to_integer(i64)
declare i64 @rt_integer_to_char(i64)
declare i64 @rt_string_length(i64)
declare i64 @rt_string_ref(i64, i64)
declare i64 @rt_substring(i64, i64, i64)
declare i64 @rt_string_to_symbol(i64)
declare i64 @rt_string_eq(i64, i64)
declare i64 @rt_string_append(i64, i64)
declare i64 @rt_string_append_list(i64)
declare i64 @rt_mutable_p(i64)
declare i64 @rt_freeze(i64)
declare i64 @rt_symbol_to_string(i64)
declare i64 @rt_list_to_string(i64)
declare i64 @rt_make_string_fill(i64, i64)
declare i64 @rt_string_set(i64, i64, i64)
declare i64 @rt_string_copy(i64)
declare i64 @rt_make_vector(i64, i64)
declare i64 @rt_vector_ref(i64, i64)
declare i64 @rt_vector_set(i64, i64, i64)
declare i64 @rt_vector_length(i64)
declare i64 @rt_vector_p(i64)
declare i64 @rt_make_bytevector(i64, i64)
declare i64 @rt_bytevector_u8_ref(i64, i64)
declare i64 @rt_bytevector_u8_set(i64, i64, i64)
declare i64 @rt_bytevector_length(i64)
declare i64 @rt_bytevector_p(i64)
declare i64 @rt_hash(i64)
declare i64 @rt_eq_hash(i64)
declare i64 @rt_make_hash_table(i64)
declare i64 @rt_hash_table_p(i64)
declare i64 @rt_hash_table_spine(i64)
declare i64 @rt_make_record_type(i64)
declare i64 @rt_set_record_type_writer(ptr, i64, i64, i64)
declare i64 @rt_custom_write_recur(i64, i64)
declare i64 @rt_make_record(i64, i64)
declare i64 @rt_record_ref(i64, i64)
declare i64 @rt_record_set(i64, i64, i64)
declare i64 @rt_record_of_type_p(i64, i64)
declare i64 @rt_record_p(i64)
declare i64 @rt_list_to_mv(i64)
declare i64 @rt_mv_p(i64)
declare i64 @rt_mv_to_list(i64)
declare i64 @rt_symbol_p(i64)
declare i64 @rt_string_p(i64)
declare i64 @rt_char_p(i64)
declare i64 @rt_boolean_p(i64)
declare i64 @rt_integer_p(i64)
declare i64 @rt_exact_p(i64)
declare i64 @rt_read_all_stdin()
declare i64 @rt_no_prelude_p()
declare i64 @rt_dump_level()
declare i64 @rt_stderr_write(i64, i64)
declare void @rt_set_form(ptr, i64)
declare i64 @rt_load_request(i64, i64, i64)
declare i64 @rt_load_invoke(i64)
declare i64 @rt_repl_mode()
declare i64 @rt_repl_input()
declare i64 @rt_repl_state_ref()
declare i64 @rt_repl_state_set(i64)
declare i64 @rt_root(i64)
declare i64 @rt_display(i64)
declare i64 @rt_write_val(i64)
declare i64 @rt_write_simple_val(i64)
declare i64 @rt_write_shared_val(i64)
declare i64 @rt_newline()
declare i64 @rt_eof_object()
declare i64 @rt_eof_object_p(i64)
declare i64 @rt_read_file(i64)
declare i64 @rt_read_file_bytes(i64)
declare i64 @rt_write_file_bytes(i64, i64, i64)
declare i64 @rt_string_to_utf8(i64)
declare i64 @rt_utf8_to_string(i64)
declare i64 @rt_port_open_output_file(i64)
declare i64 @rt_port_open_output_string()
declare i64 @rt_port_output_storage(i64)
declare i64 @rt_port_get_output_string(i64)
declare i64 @rt_port_flush(i64)
declare i64 @rt_port_close(i64)
declare i64 @rt_set_current_output(i64)
declare i64 @rt_write_string(i64)
declare i64 @rt_port_display(i64, i64)
declare i64 @rt_port_write(i64, i64)
declare i64 @rt_port_write_simple(i64, i64)
declare i64 @rt_port_write_shared(i64, i64)
declare i64 @rt_port_newline(i64)
declare i64 @rt_port_write_char(i64, i64)
declare i64 @rt_port_write_string(i64, i64)
declare i64 @rt_command_line()
declare i64 @rt_platform_features()
declare i64 @rt_get_environment_variable(i64)
declare i64 @rt_get_environment_variables()
declare i64 @rt_current_jiffy()
declare i64 @rt_current_second()
declare i64 @rt_process_exit(i64)
declare i64 @rt_process_emergency_exit(i64)
declare i64 @rt_list_length(i64)
declare i64 @rt_build_rest(i64, i64, i64, ptr, ptr)
declare ptr @rt_apply_argv(i64, ptr, i64, i64)
declare void @rt_arity_error(i64, i64, ptr)
declare void @rt_check_callable(i64)
declare i64 @rt_error(i64, i64)
declare i64 @rt_raise(i64)
declare i64 @rt_make_error_object(i64, i64)
declare i64 @rt_make_error_object_kind(i64, i64, i64)
declare i64 @rt_error_object_kind(i64)
declare i64 @rt_set_trap_raiser(ptr, i64)
declare i64 @rt_trap_object()
declare i64 @rt_file_exists_p(i64)
declare i64 @rt_delete_file(i64)
declare i64 @rt_filesystem_directory_list(i64)
declare i64 @rt_filesystem_directory_status(i64)
declare i64 @rt_filesystem_symlink_status(i64)
declare i64 @rt_filesystem_replace_file(i64, i64)
declare i64 @rt_filesystem_create_directory(i64)
declare i64 @rt_filesystem_delete_directory(i64, i64)
declare i64 @rt_process_spawn(i64, i64, i64)
declare i64 @rt_process_read_all(i64)
declare i64 @rt_process_wait(i64)
declare i64 @rt_random_entropy(i64)
declare i64 @rt_escape_frame()
declare i64 @rt_escape_to(i64, i64)
declare i64 @rt_escape_live_p(i64)
declare i64 @rt_run_guarded(ptr, i64)
declare i64 @rt_error_object_p(i64)
declare i64 @rt_error_object_message(i64)
declare i64 @rt_error_object_irritants(i64)
declare {i64, i1} @llvm.sadd.with.overflow.i64(i64, i64)
declare {i64, i1} @llvm.ssub.with.overflow.i64(i64, i64)
declare {i64, i1} @llvm.smul.with.overflow.i64(i64, i64)

@.str.proc.0 = private unnamed_addr constant [5 x i8] c"list\00"
@.proc.1 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.0, ptr null, i64 0 }
@"clo.scheme.base:code:list" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:list" to i64)], align 8
@.str.proc.2 = private unnamed_addr constant [5 x i8] c"caar\00"
@.proc.3 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.2, ptr null, i64 0 }
@"clo.scheme.base:code:caar" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:caar" to i64)], align 8
@.str.proc.4 = private unnamed_addr constant [5 x i8] c"cadr\00"
@.proc.5 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.4, ptr null, i64 0 }
@"clo.scheme.base:code:cadr" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:cadr" to i64)], align 8
@.str.proc.6 = private unnamed_addr constant [5 x i8] c"cdar\00"
@.proc.7 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.6, ptr null, i64 0 }
@"clo.scheme.base:code:cdar" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:cdar" to i64)], align 8
@.str.proc.8 = private unnamed_addr constant [5 x i8] c"cddr\00"
@.proc.9 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.8, ptr null, i64 0 }
@"clo.scheme.base:code:cddr" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:cddr" to i64)], align 8
@.str.proc.10 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.11 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.10, ptr null, i64 0 }
@.str.proc.12 = private unnamed_addr constant [7 x i8] c"length\00"
@.proc.13 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.12, ptr null, i64 0 }
@"clo.scheme.base:code_254" = private constant [2 x i64] [i64 ptrtoint (ptr @"scheme.base:code_254" to i64), i64 ptrtoint (ptr getelementptr (i8, ptr @"clo.scheme.base:code_254", i64 4) to i64)], align 8
@"clo.scheme.base:code:length" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:length" to i64)], align 8
@.str.proc.14 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.15 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.14, ptr null, i64 0 }
@.str.proc.16 = private unnamed_addr constant [8 x i8] c"reverse\00"
@.proc.17 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.16, ptr null, i64 0 }
@"clo.scheme.base:code_261" = private constant [2 x i64] [i64 ptrtoint (ptr @"scheme.base:code_261" to i64), i64 ptrtoint (ptr getelementptr (i8, ptr @"clo.scheme.base:code_261", i64 4) to i64)], align 8
@"clo.scheme.base:code:reverse" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:reverse" to i64)], align 8
@.str.proc.18 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.19 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.18, ptr null, i64 0 }
@.str.proc.20 = private unnamed_addr constant [9 x i8] c"%append2\00"
@.proc.21 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.20, ptr null, i64 0 }
@"clo.scheme.base:code:%append2" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%append2" to i64)], align 8
@.str.proc.22 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.23 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.22, ptr null, i64 0 }
@.str.proc.24 = private unnamed_addr constant [7 x i8] c"append\00"
@.proc.25 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.24, ptr null, i64 0 }
@"clo.scheme.base:code_279" = private constant [2 x i64] [i64 ptrtoint (ptr @"scheme.base:code_279" to i64), i64 ptrtoint (ptr getelementptr (i8, ptr @"clo.scheme.base:code_279", i64 4) to i64)], align 8
@"clo.scheme.base:code:append" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:append" to i64)], align 8
@.str.proc.26 = private unnamed_addr constant [6 x i8] c"%map1\00"
@.proc.27 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.26, ptr null, i64 0 }
@"clo.scheme.base:code:%map1" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%map1" to i64)], align 8
@.str.proc.28 = private unnamed_addr constant [11 x i8] c"%any-null?\00"
@.proc.29 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.28, ptr null, i64 0 }
@"clo.scheme.base:code:%any-null?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%any-null?" to i64)], align 8
@.str.proc.30 = private unnamed_addr constant [6 x i8] c"%mapn\00"
@.proc.31 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.30, ptr null, i64 0 }
@"clo.scheme.base:code_291" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_291" to i64)], align 8
@"clo.scheme.base:code_293" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_293" to i64)], align 8
@"clo.scheme.base:code:%mapn" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%mapn" to i64)], align 8
@.str.proc.32 = private unnamed_addr constant [4 x i8] c"map\00"
@.proc.33 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.32, ptr null, i64 0 }
@"clo.scheme.base:code:map" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:map" to i64)], align 8
@.str.proc.34 = private unnamed_addr constant [5 x i8] c"memq\00"
@.proc.35 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.34, ptr null, i64 0 }
@"clo.scheme.base:code:memq" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:memq" to i64)], align 8
@.str.proc.36 = private unnamed_addr constant [5 x i8] c"memv\00"
@.proc.37 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.36, ptr null, i64 0 }
@"clo.scheme.base:code:memv" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:memv" to i64)], align 8
@.str.proc.38 = private unnamed_addr constant [5 x i8] c"assq\00"
@.proc.39 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.38, ptr null, i64 0 }
@"clo.scheme.base:code:assq" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:assq" to i64)], align 8
@.str.proc.40 = private unnamed_addr constant [7 x i8] c"member\00"
@.proc.41 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.40, ptr null, i64 0 }
@"clo.scheme.base:code:member" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:member" to i64)], align 8
@.str.proc.42 = private unnamed_addr constant [10 x i8] c"member-by\00"
@.proc.43 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.42, ptr null, i64 0 }
@"clo.scheme.base:code:member-by" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:member-by" to i64)], align 8
@.str.proc.44 = private unnamed_addr constant [6 x i8] c"assoc\00"
@.proc.45 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.44, ptr null, i64 0 }
@"clo.scheme.base:code:assoc" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:assoc" to i64)], align 8
@.str.proc.46 = private unnamed_addr constant [9 x i8] c"assoc-by\00"
@.proc.47 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.46, ptr null, i64 0 }
@"clo.scheme.base:code:assoc-by" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:assoc-by" to i64)], align 8
@.str.proc.48 = private unnamed_addr constant [11 x i8] c"%for-each1\00"
@.proc.49 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.48, ptr null, i64 0 }
@"clo.scheme.base:code:%for-each1" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%for-each1" to i64)], align 8
@.str.proc.50 = private unnamed_addr constant [11 x i8] c"%for-eachn\00"
@.proc.51 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.50, ptr null, i64 0 }
@"clo.scheme.base:code_338" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_338" to i64)], align 8
@"clo.scheme.base:code_340" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_340" to i64)], align 8
@"clo.scheme.base:code:%for-eachn" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%for-eachn" to i64)], align 8
@.str.proc.52 = private unnamed_addr constant [9 x i8] c"for-each\00"
@.proc.53 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.52, ptr null, i64 0 }
@"clo.scheme.base:code:for-each" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:for-each" to i64)], align 8
@.str.proc.54 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.55 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.54, ptr null, i64 0 }
@.str.proc.56 = private unnamed_addr constant [6 x i8] c"list?\00"
@.proc.57 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.56, ptr null, i64 0 }
@"clo.scheme.base:code_356" = private constant [2 x i64] [i64 ptrtoint (ptr @"scheme.base:code_356" to i64), i64 ptrtoint (ptr getelementptr (i8, ptr @"clo.scheme.base:code_356", i64 4) to i64)], align 8
@"clo.scheme.base:code:list?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:list?" to i64)], align 8
@.str.proc.58 = private unnamed_addr constant [6 x i8] c"zero?\00"
@.proc.59 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.58, ptr null, i64 0 }
@"clo.scheme.base:code:zero?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:zero?" to i64)], align 8
@.str.proc.60 = private unnamed_addr constant [10 x i8] c"list-tail\00"
@.proc.61 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.60, ptr null, i64 0 }
@"clo.scheme.base:code:list-tail" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:list-tail" to i64)], align 8
@.str.proc.62 = private unnamed_addr constant [9 x i8] c"list-ref\00"
@.proc.63 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.62, ptr null, i64 0 }
@"clo.scheme.base:code:list-ref" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:list-ref" to i64)], align 8
@.str.proc.64 = private unnamed_addr constant [10 x i8] c"list-set!\00"
@.proc.65 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.64, ptr null, i64 0 }
@"clo.scheme.base:code:list-set!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:list-set!" to i64)], align 8
@.str.proc.66 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.67 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.66, ptr null, i64 0 }
@.str.proc.68 = private unnamed_addr constant [10 x i8] c"make-list\00"
@.proc.69 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.68, ptr null, i64 0 }
@"clo.scheme.base:code:make-list" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:make-list" to i64)], align 8
@.str.proc.70 = private unnamed_addr constant [13 x i8] c"%minmax-fold\00"
@.proc.71 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.70, ptr null, i64 0 }
@"clo.scheme.base:code:%minmax-fold" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%minmax-fold" to i64)], align 8
@.str.proc.72 = private unnamed_addr constant [8 x i8] c"%minmax\00"
@.proc.73 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.72, ptr null, i64 0 }
@"clo.scheme.base:code:%minmax" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%minmax" to i64)], align 8
@.str.proc.74 = private unnamed_addr constant [4 x i8] c"max\00"
@.proc.75 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.74, ptr null, i64 0 }
@"clo.scheme.base:code_397" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_397" to i64)], align 8
@"clo.scheme.base:code:max" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:max" to i64)], align 8
@.str.proc.76 = private unnamed_addr constant [4 x i8] c"min\00"
@.proc.77 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.76, ptr null, i64 0 }
@"clo.scheme.base:code_406" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_406" to i64)], align 8
@"clo.scheme.base:code:min" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:min" to i64)], align 8
@.str.proc.78 = private unnamed_addr constant [9 x i8] c"complex?\00"
@.proc.79 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.78, ptr null, i64 0 }
@"clo.scheme.base:code:complex?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:complex?" to i64)], align 8
@.str.proc.80 = private unnamed_addr constant [15 x i8] c"exact-integer?\00"
@.proc.81 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.80, ptr null, i64 0 }
@"clo.scheme.base:code:exact-integer?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:exact-integer?" to i64)], align 8
@.str.proc.82 = private unnamed_addr constant [10 x i8] c"rational?\00"
@.proc.83 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.82, ptr null, i64 0 }
@"clo.scheme.base:code:rational?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rational?" to i64)], align 8
@.str.proc.84 = private unnamed_addr constant [10 x i8] c"positive?\00"
@.proc.85 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.84, ptr null, i64 0 }
@"clo.scheme.base:code:positive?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:positive?" to i64)], align 8
@.str.proc.86 = private unnamed_addr constant [10 x i8] c"negative?\00"
@.proc.87 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.86, ptr null, i64 0 }
@"clo.scheme.base:code:negative?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:negative?" to i64)], align 8
@.str.proc.88 = private unnamed_addr constant [6 x i8] c"even?\00"
@.proc.89 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.88, ptr null, i64 0 }
@"clo.scheme.base:code:even?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:even?" to i64)], align 8
@.str.proc.90 = private unnamed_addr constant [5 x i8] c"odd?\00"
@.proc.91 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.90, ptr null, i64 0 }
@"clo.scheme.base:code:odd?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:odd?" to i64)], align 8
@.str.proc.92 = private unnamed_addr constant [4 x i8] c"abs\00"
@.proc.93 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.92, ptr null, i64 0 }
@"clo.scheme.base:code:abs" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:abs" to i64)], align 8
@.str.proc.94 = private unnamed_addr constant [7 x i8] c"square\00"
@.proc.95 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.94, ptr null, i64 0 }
@"clo.scheme.base:code:square" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:square" to i64)], align 8
@.str.proc.96 = private unnamed_addr constant [6 x i8] c"%gcd2\00"
@.proc.97 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.96, ptr null, i64 0 }
@"clo.scheme.base:code:%gcd2" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%gcd2" to i64)], align 8
@.str.proc.98 = private unnamed_addr constant [10 x i8] c"%gcd-fold\00"
@.proc.99 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.98, ptr null, i64 0 }
@"clo.scheme.base:code:%gcd-fold" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%gcd-fold" to i64)], align 8
@.str.proc.100 = private unnamed_addr constant [10 x i8] c"%lcm-fold\00"
@.proc.101 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.100, ptr null, i64 0 }
@"clo.scheme.base:code:%lcm-fold" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%lcm-fold" to i64)], align 8
@.str.proc.102 = private unnamed_addr constant [4 x i8] c"gcd\00"
@.proc.103 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.102, ptr null, i64 0 }
@"clo.scheme.base:code:gcd" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:gcd" to i64)], align 8
@.str.proc.104 = private unnamed_addr constant [4 x i8] c"lcm\00"
@.proc.105 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.104, ptr null, i64 0 }
@"clo.scheme.base:code:lcm" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:lcm" to i64)], align 8
@.str.proc.106 = private unnamed_addr constant [12 x i8] c"%expt-exact\00"
@.proc.107 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.106, ptr null, i64 0 }
@"clo.scheme.base:code:%expt-exact" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%expt-exact" to i64)], align 8
@.str.proc.108 = private unnamed_addr constant [5 x i8] c"expt\00"
@.proc.109 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.108, ptr null, i64 0 }
@.flo.110 = private constant { i64, double } { i64 8, double 1.0 }, align 8
@"clo.scheme.base:code:expt" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:expt" to i64)], align 8
@.str.proc.111 = private unnamed_addr constant [12 x i8] c"%isqrt-loop\00"
@.proc.112 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.111, ptr null, i64 0 }
@"clo.scheme.base:code:%isqrt-loop" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%isqrt-loop" to i64)], align 8
@.str.proc.113 = private unnamed_addr constant [7 x i8] c"%isqrt\00"
@.proc.114 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.113, ptr null, i64 0 }
@"clo.scheme.base:code:%isqrt" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%isqrt" to i64)], align 8
@.str.proc.115 = private unnamed_addr constant [19 x i8] c"exact-integer-sqrt\00"
@.proc.116 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.115, ptr null, i64 0 }
@.str.lit.117 = private unnamed_addr constant [53 x i8] c"exact-integer-sqrt: not an exact nonnegative integer\00"
@.str.obj.118 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 52, i64 52, ptr @.str.lit.117, ptr null }, align 8
@"clo.scheme.base:code:exact-integer-sqrt" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:exact-integer-sqrt" to i64)], align 8
@.str.proc.119 = private unnamed_addr constant [6 x i8] c"floor\00"
@.proc.120 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.119, ptr null, i64 0 }
@"clo.scheme.base:code:floor" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:floor" to i64)], align 8
@.str.proc.121 = private unnamed_addr constant [8 x i8] c"ceiling\00"
@.proc.122 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.121, ptr null, i64 0 }
@"clo.scheme.base:code:ceiling" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:ceiling" to i64)], align 8
@.str.proc.123 = private unnamed_addr constant [9 x i8] c"truncate\00"
@.proc.124 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.123, ptr null, i64 0 }
@"clo.scheme.base:code:truncate" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:truncate" to i64)], align 8
@.str.proc.125 = private unnamed_addr constant [6 x i8] c"round\00"
@.proc.126 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.125, ptr null, i64 0 }
@"clo.scheme.base:code:round" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:round" to i64)], align 8
@.str.proc.127 = private unnamed_addr constant [18 x i8] c"truncate-quotient\00"
@.proc.128 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.127, ptr null, i64 0 }
@"clo.scheme.base:code:truncate-quotient" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:truncate-quotient" to i64)], align 8
@.str.proc.129 = private unnamed_addr constant [19 x i8] c"truncate-remainder\00"
@.proc.130 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.129, ptr null, i64 0 }
@"clo.scheme.base:code:truncate-remainder" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:truncate-remainder" to i64)], align 8
@.str.proc.131 = private unnamed_addr constant [16 x i8] c"floor-remainder\00"
@.proc.132 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.131, ptr null, i64 0 }
@"clo.scheme.base:code:floor-remainder" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:floor-remainder" to i64)], align 8
@.str.proc.133 = private unnamed_addr constant [15 x i8] c"floor-quotient\00"
@.proc.134 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.133, ptr null, i64 0 }
@"clo.scheme.base:code:floor-quotient" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:floor-quotient" to i64)], align 8
@.str.proc.135 = private unnamed_addr constant [10 x i8] c"truncate/\00"
@.proc.136 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.135, ptr null, i64 0 }
@"clo.scheme.base:code:truncate/" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:truncate/" to i64)], align 8
@.str.proc.137 = private unnamed_addr constant [7 x i8] c"floor/\00"
@.proc.138 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.137, ptr null, i64 0 }
@"clo.scheme.base:code:floor/" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:floor/" to i64)], align 8
@.str.proc.139 = private unnamed_addr constant [10 x i8] c"numerator\00"
@.proc.140 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.139, ptr null, i64 0 }
@.str.lit.141 = private unnamed_addr constant [26 x i8] c"numerator: not an integer\00"
@.str.obj.142 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 25, i64 25, ptr @.str.lit.141, ptr null }, align 8
@"clo.scheme.base:code:numerator" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:numerator" to i64)], align 8
@.str.proc.143 = private unnamed_addr constant [12 x i8] c"denominator\00"
@.proc.144 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.143, ptr null, i64 0 }
@.str.lit.145 = private unnamed_addr constant [28 x i8] c"denominator: not an integer\00"
@.str.obj.146 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 27, i64 27, ptr @.str.lit.145, ptr null }, align 8
@"clo.scheme.base:code:denominator" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:denominator" to i64)], align 8
@.str.proc.147 = private unnamed_addr constant [8 x i8] c"inexact\00"
@.proc.148 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.147, ptr null, i64 0 }
@"clo.scheme.base:code:inexact" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:inexact" to i64)], align 8
@.str.proc.149 = private unnamed_addr constant [6 x i8] c"exact\00"
@.proc.150 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.149, ptr null, i64 0 }
@"clo.scheme.base:code:exact" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:exact" to i64)], align 8
@.str.proc.151 = private unnamed_addr constant [7 x i8] c"string\00"
@.proc.152 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.151, ptr null, i64 0 }
@"clo.scheme.base:code:string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string" to i64)], align 8
@.str.proc.153 = private unnamed_addr constant [12 x i8] c"%str-concat\00"
@.proc.154 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.153, ptr null, i64 0 }
@.str.lit.155 = private unnamed_addr constant [1 x i8] c"\00"
@.str.obj.156 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 0, i64 0, ptr @.str.lit.155, ptr null }, align 8
@"clo.scheme.base:code:%str-concat" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%str-concat" to i64)], align 8
@.str.proc.157 = private unnamed_addr constant [8 x i8] c"chr-cmp\00"
@.proc.158 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.157, ptr null, i64 0 }
@"clo.scheme.base:code:chr-cmp" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:chr-cmp" to i64)], align 8
@.str.proc.159 = private unnamed_addr constant [7 x i8] c"char=?\00"
@.proc.160 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.159, ptr null, i64 0 }
@"clo.scheme.base:code_535" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_535" to i64)], align 8
@"clo.scheme.base:code:char=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:char=?" to i64)], align 8
@.str.proc.161 = private unnamed_addr constant [7 x i8] c"char<?\00"
@.proc.162 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.161, ptr null, i64 0 }
@"clo.scheme.base:code_545" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_545" to i64)], align 8
@"clo.scheme.base:code:char<?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:char<?" to i64)], align 8
@.str.proc.163 = private unnamed_addr constant [7 x i8] c"char>?\00"
@.proc.164 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.163, ptr null, i64 0 }
@"clo.scheme.base:code_555" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_555" to i64)], align 8
@"clo.scheme.base:code:char>?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:char>?" to i64)], align 8
@.str.proc.165 = private unnamed_addr constant [8 x i8] c"char<=?\00"
@.proc.166 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.165, ptr null, i64 0 }
@"clo.scheme.base:code_565" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_565" to i64)], align 8
@"clo.scheme.base:code:char<=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:char<=?" to i64)], align 8
@.str.proc.167 = private unnamed_addr constant [8 x i8] c"char>=?\00"
@.proc.168 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.167, ptr null, i64 0 }
@"clo.scheme.base:code_575" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_575" to i64)], align 8
@"clo.scheme.base:code:char>=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:char>=?" to i64)], align 8
@.str.proc.169 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.170 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.169, ptr null, i64 0 }
@.str.proc.171 = private unnamed_addr constant [13 x i8] c"string->list\00"
@.proc.172 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.171, ptr null, i64 0 }
@.str.sym.173 = private unnamed_addr constant [13 x i8] c"string->list\00"
@.sym.slot.174 = private global i64 0, align 8
@"clo.scheme.base:code:string->list" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string->list" to i64)], align 8
@.str.proc.175 = private unnamed_addr constant [10 x i8] c"ns-digits\00"
@.proc.176 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.175, ptr null, i64 0 }
@"clo.scheme.base:code:ns-digits" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:ns-digits" to i64)], align 8
@.str.proc.177 = private unnamed_addr constant [15 x i8] c"%ns-digit-char\00"
@.proc.178 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.177, ptr null, i64 0 }
@"clo.scheme.base:code:%ns-digit-char" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%ns-digit-char" to i64)], align 8
@.str.proc.179 = private unnamed_addr constant [16 x i8] c"ns-digits-radix\00"
@.proc.180 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.179, ptr null, i64 0 }
@"clo.scheme.base:code:ns-digits-radix" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:ns-digits-radix" to i64)], align 8
@.str.proc.181 = private unnamed_addr constant [11 x i8] c"%radix-ok?\00"
@.proc.182 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.181, ptr null, i64 0 }
@"clo.scheme.base:code:%radix-ok?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%radix-ok?" to i64)], align 8
@.str.proc.183 = private unnamed_addr constant [15 x i8] c"number->string\00"
@.proc.184 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.183, ptr null, i64 0 }
@.str.lit.185 = private unnamed_addr constant [2 x i8] c"0\00"
@.str.obj.186 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 1, i64 1, ptr @.str.lit.185, ptr null }, align 8
@.str.lit.187 = private unnamed_addr constant [55 x i8] c"number->string: radix must be 10 for an inexact number\00"
@.str.obj.188 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 54, i64 54, ptr @.str.lit.187, ptr null }, align 8
@.str.lit.189 = private unnamed_addr constant [34 x i8] c"number->string: unsupported radix\00"
@.str.obj.190 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 33, i64 33, ptr @.str.lit.189, ptr null }, align 8
@"clo.scheme.base:code:number->string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:number->string" to i64)], align 8
@.str.proc.191 = private unnamed_addr constant [15 x i8] c"string->number\00"
@.proc.192 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.191, ptr null, i64 0 }
@.str.lit.193 = private unnamed_addr constant [34 x i8] c"string->number: unsupported radix\00"
@.str.obj.194 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 33, i64 33, ptr @.str.lit.193, ptr null }, align 8
@"clo.scheme.base:code:string->number" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string->number" to i64)], align 8
@.str.proc.195 = private unnamed_addr constant [14 x i8] c"%raise-kinded\00"
@.proc.196 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.195, ptr null, i64 0 }
@.str.lit.197 = private unnamed_addr constant [3 x i8] c": \00"
@.str.obj.198 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 2, i64 2, ptr @.str.lit.197, ptr null }, align 8
@"clo.scheme.base:code:%raise-kinded" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%raise-kinded" to i64)], align 8
@.str.proc.199 = private unnamed_addr constant [6 x i8] c"error\00"
@.proc.200 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.199, ptr null, i64 0 }
@.str.sym.201 = private unnamed_addr constant [6 x i8] c"error\00"
@.sym.slot.202 = private global i64 0, align 8
@"clo.scheme.base:code:error" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:error" to i64)], align 8
@.str.proc.203 = private unnamed_addr constant [12 x i8] c"%read-error\00"
@.proc.204 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.203, ptr null, i64 0 }
@.str.sym.205 = private unnamed_addr constant [5 x i8] c"read\00"
@.sym.slot.206 = private global i64 0, align 8
@"clo.scheme.base:code:%read-error" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%read-error" to i64)], align 8
@"clo.scheme.base:code_640" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_640" to i64)], align 8
@.str.sym.207 = private unnamed_addr constant [8 x i8] c"call/cc\00"
@.sym.slot.208 = private global i64 0, align 8
@.str.lit.209 = private unnamed_addr constant [40 x i8] c"continuation invoked outside its extent\00"
@.str.obj.210 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 39, i64 39, ptr @.str.lit.209, ptr null }, align 8
@.str.proc.211 = private unnamed_addr constant [31 x i8] c"call-with-current-continuation\00"
@.proc.212 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.211, ptr null, i64 0 }
@"clo.scheme.base:code:call-with-current-continuation" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:call-with-current-continuation" to i64)], align 8
@.str.proc.213 = private unnamed_addr constant [8 x i8] c"call/cc\00"
@.proc.214 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.213, ptr null, i64 0 }
@"clo.scheme.base:code:call/cc" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:call/cc" to i64)], align 8
@.str.proc.215 = private unnamed_addr constant [23 x i8] c"with-exception-handler\00"
@.proc.216 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.215, ptr null, i64 0 }
@"clo.scheme.base:code:with-exception-handler" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:with-exception-handler" to i64)], align 8
@.str.proc.217 = private unnamed_addr constant [6 x i8] c"raise\00"
@.proc.218 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.217, ptr null, i64 0 }
@.str.lit.219 = private unnamed_addr constant [44 x i8] c"handler returned from non-continuable raise\00"
@.str.obj.220 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 43, i64 43, ptr @.str.lit.219, ptr null }, align 8
@"clo.scheme.base:code:raise" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:raise" to i64)], align 8
@.str.proc.221 = private unnamed_addr constant [18 x i8] c"raise-continuable\00"
@.proc.222 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.221, ptr null, i64 0 }
@"clo.scheme.base:code:raise-continuable" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:raise-continuable" to i64)], align 8
@.str.proc.223 = private unnamed_addr constant [9 x i8] c"features\00"
@.proc.224 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.223, ptr null, i64 0 }
@.str.sym.225 = private unnamed_addr constant [5 x i8] c"r7rs\00"
@.sym.slot.226 = private global i64 0, align 8
@.str.sym.227 = private unnamed_addr constant [5 x i8] c"emit\00"
@.sym.slot.228 = private global i64 0, align 8
@.str.sym.229 = private unnamed_addr constant [11 x i8] c"ieee-float\00"
@.sym.slot.230 = private global i64 0, align 8
@.str.sym.231 = private unnamed_addr constant [13 x i8] c"full-unicode\00"
@.sym.slot.232 = private global i64 0, align 8
@.str.sym.233 = private unnamed_addr constant [7 x i8] c"srfi-0\00"
@.sym.slot.234 = private global i64 0, align 8
@.str.sym.235 = private unnamed_addr constant [7 x i8] c"srfi-6\00"
@.sym.slot.236 = private global i64 0, align 8
@.str.sym.237 = private unnamed_addr constant [7 x i8] c"srfi-9\00"
@.sym.slot.238 = private global i64 0, align 8
@.str.sym.239 = private unnamed_addr constant [8 x i8] c"srfi-16\00"
@.sym.slot.240 = private global i64 0, align 8
@.str.sym.241 = private unnamed_addr constant [8 x i8] c"srfi-23\00"
@.sym.slot.242 = private global i64 0, align 8
@.str.sym.243 = private unnamed_addr constant [8 x i8] c"srfi-30\00"
@.sym.slot.244 = private global i64 0, align 8
@.str.sym.245 = private unnamed_addr constant [8 x i8] c"srfi-39\00"
@.sym.slot.246 = private global i64 0, align 8
@.str.sym.247 = private unnamed_addr constant [8 x i8] c"srfi-62\00"
@.sym.slot.248 = private global i64 0, align 8
@.str.sym.249 = private unnamed_addr constant [8 x i8] c"srfi-87\00"
@.sym.slot.250 = private global i64 0, align 8
@"clo.scheme.base:code:features" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:features" to i64)], align 8
@.str.proc.251 = private unnamed_addr constant [14 x i8] c"error-object?\00"
@.proc.252 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.251, ptr null, i64 0 }
@"clo.scheme.base:code:error-object?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:error-object?" to i64)], align 8
@.str.proc.253 = private unnamed_addr constant [21 x i8] c"error-object-message\00"
@.proc.254 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.253, ptr null, i64 0 }
@"clo.scheme.base:code:error-object-message" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:error-object-message" to i64)], align 8
@.str.proc.255 = private unnamed_addr constant [23 x i8] c"error-object-irritants\00"
@.proc.256 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.255, ptr null, i64 0 }
@"clo.scheme.base:code:error-object-irritants" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:error-object-irritants" to i64)], align 8
@.str.proc.257 = private unnamed_addr constant [12 x i8] c"read-error?\00"
@.proc.258 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.257, ptr null, i64 0 }
@"clo.scheme.base:code:read-error?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-error?" to i64)], align 8
@.str.proc.259 = private unnamed_addr constant [12 x i8] c"file-error?\00"
@.proc.260 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.259, ptr null, i64 0 }
@.str.sym.261 = private unnamed_addr constant [5 x i8] c"file\00"
@.sym.slot.262 = private global i64 0, align 8
@"clo.scheme.base:code:file-error?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:file-error?" to i64)], align 8
@.str.proc.263 = private unnamed_addr constant [15 x i8] c"make-parameter\00"
@.proc.264 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.263, ptr null, i64 0 }
@"clo.scheme.base:code_698" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_698" to i64)], align 8
@"clo.scheme.base:code_700" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_700" to i64)], align 8
@"clo.scheme.base:code:make-parameter" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:make-parameter" to i64)], align 8
@"clo.scheme.base:code_718" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_718" to i64)], align 8
@"clo.scheme.base:code_722" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_722" to i64)], align 8
@.str.proc.265 = private unnamed_addr constant [16 x i8] c"with-parameters\00"
@.proc.266 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.265, ptr null, i64 0 }
@"clo.scheme.base:code_714" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_714" to i64)], align 8
@"clo.scheme.base:code:with-parameters" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:with-parameters" to i64)], align 8
@.str.proc.267 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.268 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.267, ptr null, i64 0 }
@.str.proc.269 = private unnamed_addr constant [13 x i8] c"list->vector\00"
@.proc.270 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.269, ptr null, i64 0 }
@"clo.scheme.base:code:list->vector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:list->vector" to i64)], align 8
@.str.proc.271 = private unnamed_addr constant [7 x i8] c"vector\00"
@.proc.272 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.271, ptr null, i64 0 }
@"clo.scheme.base:code:vector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector" to i64)], align 8
@.str.proc.273 = private unnamed_addr constant [11 x i8] c"bytevector\00"
@.proc.274 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.273, ptr null, i64 0 }
@"clo.scheme.base:code:bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:bytevector" to i64)], align 8
@.str.proc.275 = private unnamed_addr constant [10 x i8] c"rng-start\00"
@.proc.276 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.275, ptr null, i64 0 }
@"clo.scheme.base:code:rng-start" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rng-start" to i64)], align 8
@.str.proc.277 = private unnamed_addr constant [8 x i8] c"rng-end\00"
@.proc.278 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.277, ptr null, i64 0 }
@"clo.scheme.base:code:rng-end" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rng-end" to i64)], align 8
@.str.proc.279 = private unnamed_addr constant [10 x i8] c"rng-check\00"
@.proc.280 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.279, ptr null, i64 0 }
@.str.lit.281 = private unnamed_addr constant [20 x i8] c"range out of bounds\00"
@.str.obj.282 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 19, i64 19, ptr @.str.lit.281, ptr null }, align 8
@"clo.scheme.base:code:rng-check" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rng-check" to i64)], align 8
@.str.proc.283 = private unnamed_addr constant [5 x i8] c"assv\00"
@.proc.284 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.283, ptr null, i64 0 }
@"clo.scheme.base:code:assv" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:assv" to i64)], align 8
@.str.proc.285 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.286 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.285, ptr null, i64 0 }
@.str.proc.287 = private unnamed_addr constant [10 x i8] c"list-copy\00"
@.proc.288 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.287, ptr null, i64 0 }
@"clo.scheme.base:code:list-copy" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:list-copy" to i64)], align 8
@.str.proc.289 = private unnamed_addr constant [10 x i8] c"boolean=?\00"
@.proc.290 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.289, ptr null, i64 0 }
@"clo.scheme.base:code:boolean=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:boolean=?" to i64)], align 8
@.str.proc.291 = private unnamed_addr constant [9 x i8] c"symbol=?\00"
@.proc.292 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.291, ptr null, i64 0 }
@"clo.scheme.base:code:symbol=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:symbol=?" to i64)], align 8
@.str.proc.293 = private unnamed_addr constant [11 x i8] c"eqv-chain?\00"
@.proc.294 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.293, ptr null, i64 0 }
@"clo.scheme.base:code:eqv-chain?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:eqv-chain?" to i64)], align 8
@.str.proc.295 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.296 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.295, ptr null, i64 0 }
@.str.proc.297 = private unnamed_addr constant [8 x i8] c"str-cmp\00"
@.proc.298 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.297, ptr null, i64 0 }
@"clo.scheme.base:code:str-cmp" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-cmp" to i64)], align 8
@.str.proc.299 = private unnamed_addr constant [11 x i8] c"str-chain?\00"
@.proc.300 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.299, ptr null, i64 0 }
@"clo.scheme.base:code:str-chain?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-chain?" to i64)], align 8
@.str.proc.301 = private unnamed_addr constant [16 x i8] c"str-chain-list?\00"
@.proc.302 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.301, ptr null, i64 0 }
@"clo.scheme.base:code:str-chain-list?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-chain-list?" to i64)], align 8
@.str.proc.303 = private unnamed_addr constant [9 x i8] c"string<?\00"
@.proc.304 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.303, ptr null, i64 0 }
@"clo.scheme.base:code_815" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_815" to i64)], align 8
@"clo.scheme.base:code:string<?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string<?" to i64)], align 8
@.str.proc.305 = private unnamed_addr constant [9 x i8] c"string>?\00"
@.proc.306 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.305, ptr null, i64 0 }
@"clo.scheme.base:code_823" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_823" to i64)], align 8
@"clo.scheme.base:code:string>?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string>?" to i64)], align 8
@.str.proc.307 = private unnamed_addr constant [10 x i8] c"string<=?\00"
@.proc.308 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.307, ptr null, i64 0 }
@"clo.scheme.base:code_831" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_831" to i64)], align 8
@"clo.scheme.base:code:string<=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string<=?" to i64)], align 8
@.str.proc.309 = private unnamed_addr constant [10 x i8] c"string>=?\00"
@.proc.310 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.309, ptr null, i64 0 }
@"clo.scheme.base:code_839" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_839" to i64)], align 8
@"clo.scheme.base:code:string>=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string>=?" to i64)], align 8
@.str.proc.311 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.312 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.311, ptr null, i64 0 }
@.str.proc.313 = private unnamed_addr constant [13 x i8] c"vector->list\00"
@.proc.314 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.313, ptr null, i64 0 }
@.str.sym.315 = private unnamed_addr constant [13 x i8] c"vector->list\00"
@.sym.slot.316 = private global i64 0, align 8
@"clo.scheme.base:code:vector->list" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector->list" to i64)], align 8
@.str.proc.317 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.318 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.317, ptr null, i64 0 }
@.str.proc.319 = private unnamed_addr constant [12 x i8] c"vector-copy\00"
@.proc.320 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.319, ptr null, i64 0 }
@.str.sym.321 = private unnamed_addr constant [12 x i8] c"vector-copy\00"
@.sym.slot.322 = private global i64 0, align 8
@"clo.scheme.base:code:vector-copy" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-copy" to i64)], align 8
@.str.proc.323 = private unnamed_addr constant [6 x i8] c"inner\00"
@.proc.324 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.323, ptr null, i64 0 }
@.str.proc.325 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.326 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.325, ptr null, i64 0 }
@.str.proc.327 = private unnamed_addr constant [14 x i8] c"vector-append\00"
@.proc.328 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.327, ptr null, i64 0 }
@"clo.scheme.base:code:vector-append" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-append" to i64)], align 8
@.str.proc.329 = private unnamed_addr constant [10 x i8] c"vec-total\00"
@.proc.330 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.329, ptr null, i64 0 }
@"clo.scheme.base:code:vec-total" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vec-total" to i64)], align 8
@.str.proc.331 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.332 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.331, ptr null, i64 0 }
@.str.proc.333 = private unnamed_addr constant [13 x i8] c"vector-fill!\00"
@.proc.334 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.333, ptr null, i64 0 }
@.str.sym.335 = private unnamed_addr constant [13 x i8] c"vector-fill!\00"
@.sym.slot.336 = private global i64 0, align 8
@"clo.scheme.base:code:vector-fill!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-fill!" to i64)], align 8
@.str.proc.337 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.338 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.337, ptr null, i64 0 }
@.str.proc.339 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.340 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.339, ptr null, i64 0 }
@.str.proc.341 = private unnamed_addr constant [13 x i8] c"vector-copy!\00"
@.proc.342 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.341, ptr null, i64 0 }
@.str.sym.343 = private unnamed_addr constant [13 x i8] c"vector-copy!\00"
@.sym.slot.344 = private global i64 0, align 8
@"clo.scheme.base:code:vector-copy!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-copy!" to i64)], align 8
@.str.proc.345 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.346 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.345, ptr null, i64 0 }
@.str.proc.347 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.348 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.347, ptr null, i64 0 }
@.str.proc.349 = private unnamed_addr constant [11 x i8] c"vector-map\00"
@.proc.350 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.349, ptr null, i64 0 }
@"clo.scheme.base:code:vector-map" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-map" to i64)], align 8
@.str.proc.351 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.352 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.351, ptr null, i64 0 }
@.str.proc.353 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.354 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.353, ptr null, i64 0 }
@.str.proc.355 = private unnamed_addr constant [16 x i8] c"vector-for-each\00"
@.proc.356 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.355, ptr null, i64 0 }
@"clo.scheme.base:code:vector-for-each" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-for-each" to i64)], align 8
@.str.proc.357 = private unnamed_addr constant [12 x i8] c"vec-min-len\00"
@.proc.358 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.357, ptr null, i64 0 }
@"clo.scheme.base:code:vec-min-len" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vec-min-len" to i64)], align 8
@.str.proc.359 = private unnamed_addr constant [8 x i8] c"vec-nth\00"
@.proc.360 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.359, ptr null, i64 0 }
@"clo.scheme.base:code:vec-nth" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vec-nth" to i64)], align 8
@.str.proc.361 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.362 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.361, ptr null, i64 0 }
@.str.proc.363 = private unnamed_addr constant [15 x i8] c"string->vector\00"
@.proc.364 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.363, ptr null, i64 0 }
@.str.sym.365 = private unnamed_addr constant [15 x i8] c"string->vector\00"
@.sym.slot.366 = private global i64 0, align 8
@"clo.scheme.base:code:string->vector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string->vector" to i64)], align 8
@.str.proc.367 = private unnamed_addr constant [15 x i8] c"vector->string\00"
@.proc.368 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.367, ptr null, i64 0 }
@.str.sym.369 = private unnamed_addr constant [15 x i8] c"vector->string\00"
@.sym.slot.370 = private global i64 0, align 8
@"clo.scheme.base:code:vector->string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector->string" to i64)], align 8
@.str.proc.371 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.372 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.371, ptr null, i64 0 }
@.str.proc.373 = private unnamed_addr constant [11 x i8] c"string-map\00"
@.proc.374 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.373, ptr null, i64 0 }
@"clo.scheme.base:code:string-map" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string-map" to i64)], align 8
@.str.proc.375 = private unnamed_addr constant [13 x i8] c"str-map-call\00"
@.proc.376 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.375, ptr null, i64 0 }
@"clo.scheme.base:code:str-map-call" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-map-call" to i64)], align 8
@.str.proc.377 = private unnamed_addr constant [14 x i8] c"str-map-piece\00"
@.proc.378 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.377, ptr null, i64 0 }
@.str.lit.379 = private unnamed_addr constant [65 x i8] c"string-map: procedure returned a non-character, non-string value\00"
@.str.obj.380 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 64, i64 64, ptr @.str.lit.379, ptr null }, align 8
@"clo.scheme.base:code:str-map-piece" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-map-piece" to i64)], align 8
@.str.proc.381 = private unnamed_addr constant [13 x i8] c"str-map-rest\00"
@.proc.382 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.381, ptr null, i64 0 }
@"clo.scheme.base:code:str-map-rest" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-map-rest" to i64)], align 8
@.str.proc.383 = private unnamed_addr constant [5 x i8] c"copy\00"
@.proc.384 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.383, ptr null, i64 0 }
@.str.proc.385 = private unnamed_addr constant [5 x i8] c"fill\00"
@.proc.386 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.385, ptr null, i64 0 }
@.str.proc.387 = private unnamed_addr constant [19 x i8] c"str-concat-reverse\00"
@.proc.388 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.387, ptr null, i64 0 }
@"clo.scheme.base:code:str-concat-reverse" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-concat-reverse" to i64)], align 8
@.str.proc.389 = private unnamed_addr constant [17 x i8] c"str-total-length\00"
@.proc.390 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.389, ptr null, i64 0 }
@"clo.scheme.base:code:str-total-length" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-total-length" to i64)], align 8
@.str.proc.391 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.392 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.391, ptr null, i64 0 }
@.str.proc.393 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.394 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.393, ptr null, i64 0 }
@.str.proc.395 = private unnamed_addr constant [16 x i8] c"string-for-each\00"
@.proc.396 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.395, ptr null, i64 0 }
@"clo.scheme.base:code:string-for-each" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string-for-each" to i64)], align 8
@.str.proc.397 = private unnamed_addr constant [12 x i8] c"str-min-len\00"
@.proc.398 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.397, ptr null, i64 0 }
@"clo.scheme.base:code:str-min-len" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-min-len" to i64)], align 8
@.str.proc.399 = private unnamed_addr constant [8 x i8] c"str-nth\00"
@.proc.400 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.399, ptr null, i64 0 }
@"clo.scheme.base:code:str-nth" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-nth" to i64)], align 8
@.str.proc.401 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.402 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.401, ptr null, i64 0 }
@.str.proc.403 = private unnamed_addr constant [13 x i8] c"string-fill!\00"
@.proc.404 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.403, ptr null, i64 0 }
@.str.sym.405 = private unnamed_addr constant [13 x i8] c"string-fill!\00"
@.sym.slot.406 = private global i64 0, align 8
@"clo.scheme.base:code:string-fill!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string-fill!" to i64)], align 8
@.str.proc.407 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.408 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.407, ptr null, i64 0 }
@.str.proc.409 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.410 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.409, ptr null, i64 0 }
@.str.proc.411 = private unnamed_addr constant [13 x i8] c"string-copy!\00"
@.proc.412 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.411, ptr null, i64 0 }
@.str.sym.413 = private unnamed_addr constant [13 x i8] c"string-copy!\00"
@.sym.slot.414 = private global i64 0, align 8
@"clo.scheme.base:code:string-copy!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string-copy!" to i64)], align 8
@.str.proc.415 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.416 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.415, ptr null, i64 0 }
@.str.proc.417 = private unnamed_addr constant [16 x i8] c"bytevector-copy\00"
@.proc.418 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.417, ptr null, i64 0 }
@.str.sym.419 = private unnamed_addr constant [16 x i8] c"bytevector-copy\00"
@.sym.slot.420 = private global i64 0, align 8
@"clo.scheme.base:code:bytevector-copy" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:bytevector-copy" to i64)], align 8
@.str.proc.421 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.422 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.421, ptr null, i64 0 }
@.str.proc.423 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.424 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.423, ptr null, i64 0 }
@.str.proc.425 = private unnamed_addr constant [17 x i8] c"bytevector-copy!\00"
@.proc.426 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.425, ptr null, i64 0 }
@.str.sym.427 = private unnamed_addr constant [17 x i8] c"bytevector-copy!\00"
@.sym.slot.428 = private global i64 0, align 8
@"clo.scheme.base:code:bytevector-copy!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:bytevector-copy!" to i64)], align 8
@.str.proc.429 = private unnamed_addr constant [6 x i8] c"inner\00"
@.proc.430 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.429, ptr null, i64 0 }
@.str.proc.431 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.432 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.431, ptr null, i64 0 }
@.str.proc.433 = private unnamed_addr constant [18 x i8] c"bytevector-append\00"
@.proc.434 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.433, ptr null, i64 0 }
@"clo.scheme.base:code:bytevector-append" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:bytevector-append" to i64)], align 8
@.str.proc.435 = private unnamed_addr constant [9 x i8] c"bv-total\00"
@.proc.436 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.435, ptr null, i64 0 }
@"clo.scheme.base:code:bv-total" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:bv-total" to i64)], align 8
@.str.proc.437 = private unnamed_addr constant [12 x i8] c"rationalize\00"
@.proc.438 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.437, ptr null, i64 0 }
@"clo.scheme.base:code:rationalize" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rationalize" to i64)], align 8
@.str.proc.439 = private unnamed_addr constant [10 x i8] c"rat-exact\00"
@.proc.440 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.439, ptr null, i64 0 }
@.str.lit.441 = private unnamed_addr constant [70 x i8] c"rationalize: no exact rational in range (Emit has no exact rationals)\00"
@.str.obj.442 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 69, i64 69, ptr @.str.lit.441, ptr null }, align 8
@"clo.scheme.base:code:rat-exact" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-exact" to i64)], align 8
@.str.proc.443 = private unnamed_addr constant [9 x i8] c"rat-ceil\00"
@.proc.444 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.443, ptr null, i64 0 }
@"clo.scheme.base:code:rat-ceil" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-ceil" to i64)], align 8
@.str.proc.445 = private unnamed_addr constant [10 x i8] c"rat-floor\00"
@.proc.446 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.445, ptr null, i64 0 }
@"clo.scheme.base:code:rat-floor" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-floor" to i64)], align 8
@.str.proc.447 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.448 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.447, ptr null, i64 0 }
@.str.lit.449 = private unnamed_addr constant [60 x i8] c"rationalize: no rational found within the denominator limit\00"
@.str.obj.450 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 59, i64 59, ptr @.str.lit.449, ptr null }, align 8
@.str.proc.451 = private unnamed_addr constant [12 x i8] c"rat-inexact\00"
@.proc.452 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.451, ptr null, i64 0 }
@.flo.453 = private constant { i64, double } { i64 8, double 0.0 }, align 8
@"clo.scheme.base:code:rat-inexact" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-inexact" to i64)], align 8
@.str.proc.454 = private unnamed_addr constant [11 x i8] c"rat-num-in\00"
@.proc.455 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.454, ptr null, i64 0 }
@"clo.scheme.base:code:rat-num-in" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-num-in" to i64)], align 8
@.str.proc.456 = private unnamed_addr constant [13 x i8] c"rat-ceil-flo\00"
@.proc.457 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.456, ptr null, i64 0 }
@"clo.scheme.base:code:rat-ceil-flo" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-ceil-flo" to i64)], align 8
@.str.proc.458 = private unnamed_addr constant [7 x i8] c"values\00"
@.proc.459 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.458, ptr null, i64 0 }
@"clo.scheme.base:code:values" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:values" to i64)], align 8
@.str.proc.460 = private unnamed_addr constant [17 x i8] c"call-with-values\00"
@.proc.461 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.460, ptr null, i64 0 }
@"clo.scheme.base:code:call-with-values" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:call-with-values" to i64)], align 8
@.str.proc.462 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.463 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.462, ptr null, i64 0 }
@.str.lit.464 = private unnamed_addr constant [2 x i8] c":\00"
@.str.obj.465 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 1, i64 1, ptr @.str.lit.464, ptr null }, align 8
@.str.lit.466 = private unnamed_addr constant [9 x i8] c": read: \00"
@.str.obj.467 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 8, i64 8, ptr @.str.lit.466, ptr null }, align 8
@.str.proc.468 = private unnamed_addr constant [10 x i8] c"rd-report\00"
@.proc.469 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.468, ptr null, i64 0 }
@.str.sym.470 = private unnamed_addr constant [17 x i8] c"rd-block-comment\00"
@.sym.slot.471 = private global i64 0, align 8
@.str.lit.472 = private unnamed_addr constant [30 x i8] c"unterminated block comment #|\00"
@.str.obj.473 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 29, i64 29, ptr @.str.lit.472, ptr null }, align 8
@.str.lit.474 = private unnamed_addr constant [17 x i8] c" opened at index\00"
@.str.obj.475 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 16, i64 16, ptr @.str.lit.474, ptr null }, align 8
@.str.sym.476 = private unnamed_addr constant [7 x i8] c"rd-bar\00"
@.sym.slot.477 = private global i64 0, align 8
@.str.lit.478 = private unnamed_addr constant [26 x i8] c"unterminated |identifier|\00"
@.str.obj.479 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 25, i64 25, ptr @.str.lit.478, ptr null }, align 8
@.str.sym.480 = private unnamed_addr constant [21 x i8] c"rd-unterminated-list\00"
@.sym.slot.481 = private global i64 0, align 8
@.str.lit.482 = private unnamed_addr constant [14 x i8] c"unterminated \00"
@.str.obj.483 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 13, i64 13, ptr @.str.lit.482, ptr null }, align 8
@.str.lit.484 = private unnamed_addr constant [7 x i8] c"list [\00"
@.str.obj.485 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 6, i64 6, ptr @.str.lit.484, ptr null }, align 8
@.str.lit.486 = private unnamed_addr constant [16 x i8] c"bytevector #u8(\00"
@.str.obj.487 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 15, i64 15, ptr @.str.lit.486, ptr null }, align 8
@.str.lit.488 = private unnamed_addr constant [10 x i8] c"vector #(\00"
@.str.obj.489 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 9, i64 9, ptr @.str.lit.488, ptr null }, align 8
@.str.lit.490 = private unnamed_addr constant [7 x i8] c"list (\00"
@.str.obj.491 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 6, i64 6, ptr @.str.lit.490, ptr null }, align 8
@.str.sym.492 = private unnamed_addr constant [23 x i8] c"rd-unterminated-string\00"
@.sym.slot.493 = private global i64 0, align 8
@.str.lit.494 = private unnamed_addr constant [22 x i8] c"unterminated string \22\00"
@.str.obj.495 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 21, i64 21, ptr @.str.lit.494, ptr null }, align 8
@.str.sym.496 = private unnamed_addr constant [13 x i8] c"rd-char-name\00"
@.sym.slot.497 = private global i64 0, align 8
@.str.lit.498 = private unnamed_addr constant [23 x i8] c"unknown character name\00"
@.str.obj.499 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 22, i64 22, ptr @.str.lit.498, ptr null }, align 8
@.str.sym.500 = private unnamed_addr constant [14 x i8] c"rd-hash-token\00"
@.sym.slot.501 = private global i64 0, align 8
@.str.lit.502 = private unnamed_addr constant [45 x i8] c"not a boolean; write #t, #true, #f or #false\00"
@.str.obj.503 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 44, i64 44, ptr @.str.lit.502, ptr null }, align 8
@.str.sym.504 = private unnamed_addr constant [19 x i8] c"rd-label-duplicate\00"
@.sym.slot.505 = private global i64 0, align 8
@.str.lit.506 = private unnamed_addr constant [22 x i8] c"duplicate datum label\00"
@.str.obj.507 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 21, i64 21, ptr @.str.lit.506, ptr null }, align 8
@.str.sym.508 = private unnamed_addr constant [20 x i8] c"rd-label-unresolved\00"
@.sym.slot.509 = private global i64 0, align 8
@.str.lit.510 = private unnamed_addr constant [48 x i8] c"datum label reference has no earlier definition\00"
@.str.obj.511 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 47, i64 47, ptr @.str.lit.510, ptr null }, align 8
@.str.sym.512 = private unnamed_addr constant [14 x i8] c"rd-label-self\00"
@.sym.slot.513 = private global i64 0, align 8
@.str.lit.514 = private unnamed_addr constant [56 x i8] c"datum label cannot be defined as only its own reference\00"
@.str.obj.515 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 55, i64 55, ptr @.str.lit.514, ptr null }, align 8
@.str.sym.516 = private unnamed_addr constant [9 x i8] c"rd-label\00"
@.sym.slot.517 = private global i64 0, align 8
@.str.lit.518 = private unnamed_addr constant [22 x i8] c"malformed datum label\00"
@.str.obj.519 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 21, i64 21, ptr @.str.lit.518, ptr null }, align 8
@.str.sym.520 = private unnamed_addr constant [7 x i8] c"rd-eof\00"
@.sym.slot.521 = private global i64 0, align 8
@.str.lit.522 = private unnamed_addr constant [40 x i8] c"end of input where a datum was expected\00"
@.str.obj.523 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 39, i64 39, ptr @.str.lit.522, ptr null }, align 8
@.str.lit.524 = private unnamed_addr constant [11 x i8] c", at index\00"
@.str.obj.525 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 10, i64 10, ptr @.str.lit.524, ptr null }, align 8
@.str.sym.526 = private unnamed_addr constant [14 x i8] c"rd-unexpected\00"
@.sym.slot.527 = private global i64 0, align 8
@.str.lit.528 = private unnamed_addr constant [14 x i8] c"no datum here\00"
@.str.obj.529 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 13, i64 13, ptr @.str.lit.528, ptr null }, align 8
@.str.sym.530 = private unnamed_addr constant [12 x i8] c"rd-rational\00"
@.sym.slot.531 = private global i64 0, align 8
@.str.lit.532 = private unnamed_addr constant [57 x i8] c"rational literal syntax is not supported -- Emit has no \00"
@.str.obj.533 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 56, i64 56, ptr @.str.lit.532, ptr null }, align 8
@.str.lit.534 = private unnamed_addr constant [39 x i8] c"exact rationals; write 0.5, or (/ 1 2)\00"
@.str.obj.535 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 38, i64 38, ptr @.str.lit.534, ptr null }, align 8
@.str.lit.536 = private unnamed_addr constant [20 x i8] c"unrecognized syntax\00"
@.str.obj.537 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 19, i64 19, ptr @.str.lit.536, ptr null }, align 8
@"clo.scheme.base:code:rd-report" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rd-report" to i64)], align 8
@.str.proc.538 = private unnamed_addr constant [6 x i8] c"port?\00"
@.proc.539 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.538, ptr null, i64 0 }
@"clo.scheme.base:code:port?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:port?" to i64)], align 8
@.str.proc.540 = private unnamed_addr constant [12 x i8] c"input-port?\00"
@.proc.541 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.540, ptr null, i64 0 }
@"clo.scheme.base:code:input-port?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:input-port?" to i64)], align 8
@.str.proc.542 = private unnamed_addr constant [13 x i8] c"output-port?\00"
@.proc.543 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.542, ptr null, i64 0 }
@"clo.scheme.base:code:output-port?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:output-port?" to i64)], align 8
@.str.proc.544 = private unnamed_addr constant [14 x i8] c"textual-port?\00"
@.proc.545 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.544, ptr null, i64 0 }
@"clo.scheme.base:code:textual-port?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:textual-port?" to i64)], align 8
@.str.proc.546 = private unnamed_addr constant [13 x i8] c"binary-port?\00"
@.proc.547 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.546, ptr null, i64 0 }
@"clo.scheme.base:code:binary-port?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:binary-port?" to i64)], align 8
@.str.proc.548 = private unnamed_addr constant [17 x i8] c"input-port-open?\00"
@.proc.549 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.548, ptr null, i64 0 }
@"clo.scheme.base:code:input-port-open?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:input-port-open?" to i64)], align 8
@.str.proc.550 = private unnamed_addr constant [18 x i8] c"output-port-open?\00"
@.proc.551 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.550, ptr null, i64 0 }
@"clo.scheme.base:code:output-port-open?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:output-port-open?" to i64)], align 8
@.str.proc.552 = private unnamed_addr constant [18 x i8] c"%check-input-port\00"
@.proc.553 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.552, ptr null, i64 0 }
@.str.lit.554 = private unnamed_addr constant [18 x i8] c"not an input port\00"
@.str.obj.555 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 17, i64 17, ptr @.str.lit.554, ptr null }, align 8
@.str.lit.556 = private unnamed_addr constant [15 x i8] c"port is closed\00"
@.str.obj.557 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 14, i64 14, ptr @.str.lit.556, ptr null }, align 8
@.str.lit.558 = private unnamed_addr constant [45 x i8] c"binary port where a textual port is required\00"
@.str.obj.559 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 44, i64 44, ptr @.str.lit.558, ptr null }, align 8
@"clo.scheme.base:code:%check-input-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%check-input-port" to i64)], align 8
@.str.proc.560 = private unnamed_addr constant [17 x i8] c"%input-port-arg1\00"
@.proc.561 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.560, ptr null, i64 0 }
@.str.lit.562 = private unnamed_addr constant [19 x i8] c"too many arguments\00"
@.str.obj.563 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 18, i64 18, ptr @.str.lit.562, ptr null }, align 8
@"clo.scheme.base:code:%input-port-arg1" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%input-port-arg1" to i64)], align 8
@.str.proc.564 = private unnamed_addr constant [19 x i8] c"%check-output-port\00"
@.proc.565 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.564, ptr null, i64 0 }
@.str.lit.566 = private unnamed_addr constant [19 x i8] c"not an output port\00"
@.str.obj.567 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 18, i64 18, ptr @.str.lit.566, ptr null }, align 8
@"clo.scheme.base:code:%check-output-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%check-output-port" to i64)], align 8
@.str.proc.568 = private unnamed_addr constant [18 x i8] c"open-input-string\00"
@.proc.569 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.568, ptr null, i64 0 }
@"clo.scheme.base:code:open-input-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:open-input-string" to i64)], align 8
@.str.proc.570 = private unnamed_addr constant [14 x i8] c"%port-at-eof?\00"
@.proc.571 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.570, ptr null, i64 0 }
@"clo.scheme.base:code:%port-at-eof?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%port-at-eof?" to i64)], align 8
@.str.proc.572 = private unnamed_addr constant [10 x i8] c"read-char\00"
@.proc.573 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.572, ptr null, i64 0 }
@.str.sym.574 = private unnamed_addr constant [10 x i8] c"read-char\00"
@.sym.slot.575 = private global i64 0, align 8
@"clo.scheme.base:code:read-char" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-char" to i64)], align 8
@.str.proc.576 = private unnamed_addr constant [10 x i8] c"peek-char\00"
@.proc.577 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.576, ptr null, i64 0 }
@.str.sym.578 = private unnamed_addr constant [10 x i8] c"peek-char\00"
@.sym.slot.579 = private global i64 0, align 8
@"clo.scheme.base:code:peek-char" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:peek-char" to i64)], align 8
@.str.proc.580 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.581 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.580, ptr null, i64 0 }
@.str.proc.582 = private unnamed_addr constant [10 x i8] c"read-line\00"
@.proc.583 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.582, ptr null, i64 0 }
@.str.sym.584 = private unnamed_addr constant [10 x i8] c"read-line\00"
@.sym.slot.585 = private global i64 0, align 8
@"clo.scheme.base:code:read-line" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-line" to i64)], align 8
@.str.proc.586 = private unnamed_addr constant [12 x i8] c"read-string\00"
@.proc.587 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.586, ptr null, i64 0 }
@.str.sym.588 = private unnamed_addr constant [12 x i8] c"read-string\00"
@.sym.slot.589 = private global i64 0, align 8
@"clo.scheme.base:code:read-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-string" to i64)], align 8
@.str.proc.590 = private unnamed_addr constant [19 x i8] c"open-output-string\00"
@.proc.591 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.590, ptr null, i64 0 }
@.str.sym.592 = private unnamed_addr constant [19 x i8] c"open-output-string\00"
@.sym.slot.593 = private global i64 0, align 8
@.str.lit.594 = private unnamed_addr constant [34 x i8] c"cannot open an output string port\00"
@.str.obj.595 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 33, i64 33, ptr @.str.lit.594, ptr null }, align 8
@"clo.scheme.base:code:open-output-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:open-output-string" to i64)], align 8
@.str.proc.596 = private unnamed_addr constant [18 x i8] c"get-output-string\00"
@.proc.597 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.596, ptr null, i64 0 }
@.str.sym.598 = private unnamed_addr constant [18 x i8] c"get-output-string\00"
@.sym.slot.599 = private global i64 0, align 8
@.str.lit.600 = private unnamed_addr constant [18 x i8] c"not a string port\00"
@.str.obj.601 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 17, i64 17, ptr @.str.lit.600, ptr null }, align 8
@"clo.scheme.base:code:get-output-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:get-output-string" to i64)], align 8
@.str.proc.602 = private unnamed_addr constant [18 x i8] c"flush-output-port\00"
@.proc.603 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.602, ptr null, i64 0 }
@.str.sym.604 = private unnamed_addr constant [18 x i8] c"flush-output-port\00"
@.sym.slot.605 = private global i64 0, align 8
@"clo.scheme.base:code:flush-output-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:flush-output-port" to i64)], align 8
@.str.proc.606 = private unnamed_addr constant [11 x i8] c"close-port\00"
@.proc.607 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.606, ptr null, i64 0 }
@.str.sym.608 = private unnamed_addr constant [11 x i8] c"close-port\00"
@.sym.slot.609 = private global i64 0, align 8
@.str.lit.610 = private unnamed_addr constant [11 x i8] c"not a port\00"
@.str.obj.611 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 10, i64 10, ptr @.str.lit.610, ptr null }, align 8
@"clo.scheme.base:code:close-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:close-port" to i64)], align 8
@.str.proc.612 = private unnamed_addr constant [17 x i8] c"close-input-port\00"
@.proc.613 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.612, ptr null, i64 0 }
@.str.sym.614 = private unnamed_addr constant [17 x i8] c"close-input-port\00"
@.sym.slot.615 = private global i64 0, align 8
@"clo.scheme.base:code:close-input-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:close-input-port" to i64)], align 8
@.str.proc.616 = private unnamed_addr constant [18 x i8] c"close-output-port\00"
@.proc.617 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.616, ptr null, i64 0 }
@.str.sym.618 = private unnamed_addr constant [18 x i8] c"close-output-port\00"
@.sym.slot.619 = private global i64 0, align 8
@"clo.scheme.base:code:close-output-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:close-output-port" to i64)], align 8
@.str.proc.620 = private unnamed_addr constant [12 x i8] c"char-ready?\00"
@.proc.621 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.620, ptr null, i64 0 }
@.str.sym.622 = private unnamed_addr constant [12 x i8] c"char-ready?\00"
@.sym.slot.623 = private global i64 0, align 8
@"clo.scheme.base:code:char-ready?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:char-ready?" to i64)], align 8
@.str.proc.624 = private unnamed_addr constant [10 x i8] c"u8-ready?\00"
@.proc.625 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.624, ptr null, i64 0 }
@.str.sym.626 = private unnamed_addr constant [10 x i8] c"u8-ready?\00"
@.sym.slot.627 = private global i64 0, align 8
@"clo.scheme.base:code:u8-ready?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:u8-ready?" to i64)], align 8
@.str.proc.628 = private unnamed_addr constant [19 x i8] c"%check-binary-port\00"
@.proc.629 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.628, ptr null, i64 0 }
@.str.lit.630 = private unnamed_addr constant [45 x i8] c"textual port where a binary port is required\00"
@.str.obj.631 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 44, i64 44, ptr @.str.lit.630, ptr null }, align 8
@"clo.scheme.base:code:%check-binary-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%check-binary-port" to i64)], align 8
@.str.proc.632 = private unnamed_addr constant [18 x i8] c"%binary-input-arg\00"
@.proc.633 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.632, ptr null, i64 0 }
@"clo.scheme.base:code:%binary-input-arg" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%binary-input-arg" to i64)], align 8
@.str.proc.634 = private unnamed_addr constant [19 x i8] c"%binary-output-arg\00"
@.proc.635 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.634, ptr null, i64 0 }
@"clo.scheme.base:code:%binary-output-arg" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%binary-output-arg" to i64)], align 8
@.str.proc.636 = private unnamed_addr constant [12 x i8] c"%byte-range\00"
@.proc.637 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.636, ptr null, i64 0 }
@"clo.scheme.base:code:%byte-range" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%byte-range" to i64)], align 8
@.str.proc.638 = private unnamed_addr constant [22 x i8] c"open-input-bytevector\00"
@.proc.639 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.638, ptr null, i64 0 }
@.str.sym.640 = private unnamed_addr constant [22 x i8] c"open-input-bytevector\00"
@.sym.slot.641 = private global i64 0, align 8
@.str.lit.642 = private unnamed_addr constant [17 x i8] c"not a bytevector\00"
@.str.obj.643 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 16, i64 16, ptr @.str.lit.642, ptr null }, align 8
@"clo.scheme.base:code:open-input-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:open-input-bytevector" to i64)], align 8
@.str.proc.644 = private unnamed_addr constant [23 x i8] c"open-output-bytevector\00"
@.proc.645 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.644, ptr null, i64 0 }
@"clo.scheme.base:code:open-output-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:open-output-bytevector" to i64)], align 8
@.str.proc.646 = private unnamed_addr constant [22 x i8] c"get-output-bytevector\00"
@.proc.647 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.646, ptr null, i64 0 }
@.str.sym.648 = private unnamed_addr constant [22 x i8] c"get-output-bytevector\00"
@.sym.slot.649 = private global i64 0, align 8
@.str.lit.650 = private unnamed_addr constant [30 x i8] c"not an output bytevector port\00"
@.str.obj.651 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 29, i64 29, ptr @.str.lit.650, ptr null }, align 8
@"clo.scheme.base:code:get-output-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:get-output-bytevector" to i64)], align 8
@.str.proc.652 = private unnamed_addr constant [14 x i8] c"%byte-at-eof?\00"
@.proc.653 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.652, ptr null, i64 0 }
@"clo.scheme.base:code:%byte-at-eof?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%byte-at-eof?" to i64)], align 8
@.str.proc.654 = private unnamed_addr constant [8 x i8] c"read-u8\00"
@.proc.655 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.654, ptr null, i64 0 }
@.str.sym.656 = private unnamed_addr constant [8 x i8] c"read-u8\00"
@.sym.slot.657 = private global i64 0, align 8
@"clo.scheme.base:code:read-u8" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-u8" to i64)], align 8
@.str.proc.658 = private unnamed_addr constant [8 x i8] c"peek-u8\00"
@.proc.659 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.658, ptr null, i64 0 }
@.str.sym.660 = private unnamed_addr constant [8 x i8] c"peek-u8\00"
@.sym.slot.661 = private global i64 0, align 8
@"clo.scheme.base:code:peek-u8" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:peek-u8" to i64)], align 8
@.str.proc.662 = private unnamed_addr constant [16 x i8] c"read-bytevector\00"
@.proc.663 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.662, ptr null, i64 0 }
@.str.sym.664 = private unnamed_addr constant [16 x i8] c"read-bytevector\00"
@.sym.slot.665 = private global i64 0, align 8
@"clo.scheme.base:code:read-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-bytevector" to i64)], align 8
@.str.proc.666 = private unnamed_addr constant [17 x i8] c"read-bytevector!\00"
@.proc.667 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.666, ptr null, i64 0 }
@.str.sym.668 = private unnamed_addr constant [17 x i8] c"read-bytevector!\00"
@.sym.slot.669 = private global i64 0, align 8
@"clo.scheme.base:code:read-bytevector!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-bytevector!" to i64)], align 8
@.str.proc.670 = private unnamed_addr constant [15 x i8] c"%byte-reserve!\00"
@.proc.671 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.670, ptr null, i64 0 }
@"clo.scheme.base:code:%byte-reserve!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%byte-reserve!" to i64)], align 8
@.str.proc.672 = private unnamed_addr constant [9 x i8] c"write-u8\00"
@.proc.673 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.672, ptr null, i64 0 }
@.str.sym.674 = private unnamed_addr constant [9 x i8] c"write-u8\00"
@.sym.slot.675 = private global i64 0, align 8
@.str.lit.676 = private unnamed_addr constant [11 x i8] c"not a byte\00"
@.str.obj.677 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 10, i64 10, ptr @.str.lit.676, ptr null }, align 8
@"clo.scheme.base:code:write-u8" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:write-u8" to i64)], align 8
@.str.proc.678 = private unnamed_addr constant [17 x i8] c"write-bytevector\00"
@.proc.679 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.678, ptr null, i64 0 }
@.str.sym.680 = private unnamed_addr constant [17 x i8] c"write-bytevector\00"
@.sym.slot.681 = private global i64 0, align 8
@"clo.scheme.base:code:write-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:write-bytevector" to i64)], align 8
@.str.proc.682 = private unnamed_addr constant [19 x i8] c"%flush-binary-file\00"
@.proc.683 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.682, ptr null, i64 0 }
@.str.lit.684 = private unnamed_addr constant [18 x i8] c"cannot write file\00"
@.str.obj.685 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 17, i64 17, ptr @.str.lit.684, ptr null }, align 8
@"clo.scheme.base:code:%flush-binary-file" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%flush-binary-file" to i64)], align 8
@.str.proc.686 = private unnamed_addr constant [13 x i8] c"string->utf8\00"
@.proc.687 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.686, ptr null, i64 0 }
@"clo.scheme.base:code:string->utf8" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string->utf8" to i64)], align 8
@.str.proc.688 = private unnamed_addr constant [13 x i8] c"utf8->string\00"
@.proc.689 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.688, ptr null, i64 0 }
@"clo.scheme.base:code:utf8->string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:utf8->string" to i64)], align 8
@.str.proc.690 = private unnamed_addr constant [20 x i8] c"current-output-port\00"
@.proc.691 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.690, ptr null, i64 0 }
@"clo.scheme.base:code:current-output-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:current-output-port" to i64)], align 8
@.str.proc.692 = private unnamed_addr constant [19 x i8] c"current-error-port\00"
@.proc.693 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.692, ptr null, i64 0 }
@"clo.scheme.base:code:current-error-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:current-error-port" to i64)], align 8
@.str.proc.694 = private unnamed_addr constant [19 x i8] c"current-input-port\00"
@.proc.695 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.694, ptr null, i64 0 }
@"clo.scheme.base:code:current-input-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:current-input-port" to i64)], align 8
@.str.proc.696 = private unnamed_addr constant [15 x i8] c"call-with-port\00"
@.proc.697 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.696, ptr null, i64 0 }
@"clo.scheme.base:code_1439" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_1439" to i64)], align 8
@"clo.scheme.base:code:call-with-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:call-with-port" to i64)], align 8
@"emit.internal:rd-number" = external global i64
@"emit.internal:%unwind-to" = external global i64
@"emit.internal:*winds*" = external global i64
@"emit.internal:dynamic-wind" = external global i64
@"emit.internal:list->bytevector" = external global i64
@"emit.internal:void" = external global i64
@"emit.internal:rd-fail-pos" = external global i64
@"emit.internal:rd-token-at" = external global i64
@"emit.internal:%port-rtd" = external global i64
@"emit.internal:%make-port" = external global i64
@"emit.internal:%port-buf" = external global i64
@"emit.internal:caddr" = external global i64
@"emit.internal:%make-binary-port" = external global i64
declare fastcc i64 @"emit.internal:code:rd-number"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:%unwind-to"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:dynamic-wind"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:list->bytevector"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:void"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:rd-fail-pos"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:rd-token-at"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:%port-rtd"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:%make-port"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:%port-buf"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:caddr"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:%make-binary-port"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
@"scheme.base:__inited" = global i64 0
@"scheme.base:list" = global i64 0
@"scheme.base:caar" = global i64 0
@"scheme.base:cadr" = global i64 0
@"scheme.base:cdar" = global i64 0
@"scheme.base:cddr" = global i64 0
@"scheme.base:length" = global i64 0
@"scheme.base:reverse" = global i64 0
@"scheme.base:%append2" = global i64 0
@"scheme.base:append" = global i64 0
@"scheme.base:%map1" = global i64 0
@"scheme.base:%any-null?" = global i64 0
@"scheme.base:%mapn" = global i64 0
@"scheme.base:map" = global i64 0
@"scheme.base:memq" = global i64 0
@"scheme.base:memv" = global i64 0
@"scheme.base:assq" = global i64 0
@"scheme.base:member" = global i64 0
@"scheme.base:member-by" = global i64 0
@"scheme.base:assoc" = global i64 0
@"scheme.base:assoc-by" = global i64 0
@"scheme.base:%for-each1" = global i64 0
@"scheme.base:%for-eachn" = global i64 0
@"scheme.base:for-each" = global i64 0
@"scheme.base:list?" = global i64 0
@"scheme.base:zero?" = global i64 0
@"scheme.base:list-tail" = global i64 0
@"scheme.base:list-ref" = global i64 0
@"scheme.base:list-set!" = global i64 0
@"scheme.base:make-list" = global i64 0
@"scheme.base:%minmax-fold" = global i64 0
@"scheme.base:%minmax" = global i64 0
@"scheme.base:max" = global i64 0
@"scheme.base:min" = global i64 0
@"scheme.base:complex?" = global i64 0
@"scheme.base:exact-integer?" = global i64 0
@"scheme.base:rational?" = global i64 0
@"scheme.base:positive?" = global i64 0
@"scheme.base:negative?" = global i64 0
@"scheme.base:even?" = global i64 0
@"scheme.base:odd?" = global i64 0
@"scheme.base:abs" = global i64 0
@"scheme.base:square" = global i64 0
@"scheme.base:%gcd2" = global i64 0
@"scheme.base:%gcd-fold" = global i64 0
@"scheme.base:%lcm-fold" = global i64 0
@"scheme.base:gcd" = global i64 0
@"scheme.base:lcm" = global i64 0
@"scheme.base:%expt-exact" = global i64 0
@"scheme.base:expt" = global i64 0
@"scheme.base:%isqrt-loop" = global i64 0
@"scheme.base:%isqrt" = global i64 0
@"scheme.base:exact-integer-sqrt" = global i64 0
@"scheme.base:floor" = global i64 0
@"scheme.base:ceiling" = global i64 0
@"scheme.base:truncate" = global i64 0
@"scheme.base:round" = global i64 0
@"scheme.base:truncate-quotient" = global i64 0
@"scheme.base:truncate-remainder" = global i64 0
@"scheme.base:floor-remainder" = global i64 0
@"scheme.base:floor-quotient" = global i64 0
@"scheme.base:truncate/" = global i64 0
@"scheme.base:floor/" = global i64 0
@"scheme.base:numerator" = global i64 0
@"scheme.base:denominator" = global i64 0
@"scheme.base:inexact" = global i64 0
@"scheme.base:exact" = global i64 0
@"scheme.base:string" = global i64 0
@"scheme.base:%str-concat" = global i64 0
@"scheme.base:chr-cmp" = global i64 0
@"scheme.base:char=?" = global i64 0
@"scheme.base:char<?" = global i64 0
@"scheme.base:char>?" = global i64 0
@"scheme.base:char<=?" = global i64 0
@"scheme.base:char>=?" = global i64 0
@"scheme.base:string->list" = global i64 0
@"scheme.base:ns-digits" = global i64 0
@"scheme.base:%ns-digit-char" = global i64 0
@"scheme.base:ns-digits-radix" = global i64 0
@"scheme.base:%radix-ok?" = global i64 0
@"scheme.base:number->string" = global i64 0
@"scheme.base:string->number" = global i64 0
@"scheme.base:%raise-kinded" = global i64 0
@"scheme.base:error" = global i64 0
@"scheme.base:%read-error" = global i64 0
@"scheme.base:*handlers*" = global i64 0
@"scheme.base:call-with-current-continuation" = global i64 0
@"scheme.base:call/cc" = global i64 0
@"scheme.base:with-exception-handler" = global i64 0
@"scheme.base:raise" = global i64 0
@"scheme.base:raise-continuable" = global i64 0
@"scheme.base:features" = global i64 0
@"scheme.base:error-object?" = global i64 0
@"scheme.base:error-object-message" = global i64 0
@"scheme.base:error-object-irritants" = global i64 0
@"scheme.base:read-error?" = global i64 0
@"scheme.base:file-error?" = global i64 0
@"scheme.base:make-parameter" = global i64 0
@"scheme.base:with-parameters" = global i64 0
@"scheme.base:list->vector" = global i64 0
@"scheme.base:vector" = global i64 0
@"scheme.base:bytevector" = global i64 0
@"scheme.base:rng-start" = global i64 0
@"scheme.base:rng-end" = global i64 0
@"scheme.base:rng-check" = global i64 0
@"scheme.base:assv" = global i64 0
@"scheme.base:list-copy" = global i64 0
@"scheme.base:boolean=?" = global i64 0
@"scheme.base:symbol=?" = global i64 0
@"scheme.base:eqv-chain?" = global i64 0
@"scheme.base:str-cmp" = global i64 0
@"scheme.base:str-chain?" = global i64 0
@"scheme.base:str-chain-list?" = global i64 0
@"scheme.base:string<?" = global i64 0
@"scheme.base:string>?" = global i64 0
@"scheme.base:string<=?" = global i64 0
@"scheme.base:string>=?" = global i64 0
@"scheme.base:vector->list" = global i64 0
@"scheme.base:vector-copy" = global i64 0
@"scheme.base:vector-append" = global i64 0
@"scheme.base:vec-total" = global i64 0
@"scheme.base:vector-fill!" = global i64 0
@"scheme.base:vector-copy!" = global i64 0
@"scheme.base:vector-map" = global i64 0
@"scheme.base:vector-for-each" = global i64 0
@"scheme.base:vec-min-len" = global i64 0
@"scheme.base:vec-nth" = global i64 0
@"scheme.base:string->vector" = global i64 0
@"scheme.base:vector->string" = global i64 0
@"scheme.base:string-map" = global i64 0
@"scheme.base:str-map-call" = global i64 0
@"scheme.base:str-map-piece" = global i64 0
@"scheme.base:str-map-rest" = global i64 0
@"scheme.base:str-concat-reverse" = global i64 0
@"scheme.base:str-total-length" = global i64 0
@"scheme.base:string-for-each" = global i64 0
@"scheme.base:str-min-len" = global i64 0
@"scheme.base:str-nth" = global i64 0
@"scheme.base:string-fill!" = global i64 0
@"scheme.base:string-copy!" = global i64 0
@"scheme.base:bytevector-copy" = global i64 0
@"scheme.base:bytevector-copy!" = global i64 0
@"scheme.base:bytevector-append" = global i64 0
@"scheme.base:bv-total" = global i64 0
@"scheme.base:rat-max-denom" = global i64 0
@"scheme.base:rationalize" = global i64 0
@"scheme.base:rat-exact" = global i64 0
@"scheme.base:rat-ceil" = global i64 0
@"scheme.base:rat-floor" = global i64 0
@"scheme.base:rat-inexact" = global i64 0
@"scheme.base:rat-num-in" = global i64 0
@"scheme.base:rat-ceil-flo" = global i64 0
@"scheme.base:values" = global i64 0
@"scheme.base:call-with-values" = global i64 0
@"scheme.base:rd-report" = global i64 0
@"scheme.base:port?" = global i64 0
@"scheme.base:input-port?" = global i64 0
@"scheme.base:output-port?" = global i64 0
@"scheme.base:textual-port?" = global i64 0
@"scheme.base:binary-port?" = global i64 0
@"scheme.base:input-port-open?" = global i64 0
@"scheme.base:output-port-open?" = global i64 0
@"scheme.base:%check-input-port" = global i64 0
@"scheme.base:%input-port-arg1" = global i64 0
@"scheme.base:%check-output-port" = global i64 0
@"scheme.base:open-input-string" = global i64 0
@"scheme.base:%port-at-eof?" = global i64 0
@"scheme.base:read-char" = global i64 0
@"scheme.base:peek-char" = global i64 0
@"scheme.base:read-line" = global i64 0
@"scheme.base:read-string" = global i64 0
@"scheme.base:open-output-string" = global i64 0
@"scheme.base:get-output-string" = global i64 0
@"scheme.base:flush-output-port" = global i64 0
@"scheme.base:close-port" = global i64 0
@"scheme.base:close-input-port" = global i64 0
@"scheme.base:close-output-port" = global i64 0
@"scheme.base:char-ready?" = global i64 0
@"scheme.base:u8-ready?" = global i64 0
@"scheme.base:%check-binary-port" = global i64 0
@"scheme.base:%binary-input-arg" = global i64 0
@"scheme.base:%binary-output-arg" = global i64 0
@"scheme.base:%byte-range" = global i64 0
@"scheme.base:open-input-bytevector" = global i64 0
@"scheme.base:open-output-bytevector" = global i64 0
@"scheme.base:get-output-bytevector" = global i64 0
@"scheme.base:%byte-at-eof?" = global i64 0
@"scheme.base:read-u8" = global i64 0
@"scheme.base:peek-u8" = global i64 0
@"scheme.base:read-bytevector" = global i64 0
@"scheme.base:read-bytevector!" = global i64 0
@"scheme.base:%byte-reserve!" = global i64 0
@"scheme.base:write-u8" = global i64 0
@"scheme.base:write-bytevector" = global i64 0
@"scheme.base:%flush-binary-file" = global i64 0
@"scheme.base:string->utf8" = global i64 0
@"scheme.base:utf8->string" = global i64 0
@"scheme.base:%stdout-port" = global i64 0
@"scheme.base:%stderr-port" = global i64 0
@"scheme.base:%stdin-port" = global i64 0
@"scheme.base:current-output-port" = global i64 0
@"scheme.base:current-error-port" = global i64 0
@"scheme.base:current-input-port" = global i64 0
@"scheme.base:call-with-port" = global i64 0
define fastcc i64 @"scheme.base:code:list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1 = icmp sge i64 %argc, 0
  br i1 %t1, label %argok2, label %arityerr1
arityerr1:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.1)
  unreachable
argok2:
  %t2 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2
  %t3 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3
  %t4 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4
  %t5 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t5
  %t6 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t6
  %t7 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t7
  %t8 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8
  %t9 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9
  %t10 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  ret i64 %t10
}

define fastcc i64 @"min-entry:$scheme.base$ccode$clist"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  ret i64 2
}

define fastcc i64 @"scheme.base:code:caar"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t14 = icmp eq i64 %argc, 1
  br i1 %t14, label %argok4, label %arityerr3
arityerr3:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.3)
  unreachable
argok4:
  %t15 = call i64 @rt_car(i64 %a0)
  %t16 = call i64 @rt_car(i64 %t15)
  ret i64 %t16
}

define fastcc i64 @"scheme.base:code:cadr"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t20 = icmp eq i64 %argc, 1
  br i1 %t20, label %argok6, label %arityerr5
arityerr5:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.5)
  unreachable
argok6:
  %t21 = call i64 @rt_cdr(i64 %a0)
  %t22 = call i64 @rt_car(i64 %t21)
  ret i64 %t22
}

define fastcc i64 @"scheme.base:code:cdar"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t26 = icmp eq i64 %argc, 1
  br i1 %t26, label %argok8, label %arityerr7
arityerr7:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.7)
  unreachable
argok8:
  %t27 = call i64 @rt_car(i64 %a0)
  %t28 = call i64 @rt_cdr(i64 %t27)
  ret i64 %t28
}

define fastcc i64 @"scheme.base:code:cddr"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t32 = icmp eq i64 %argc, 1
  br i1 %t32, label %argok10, label %arityerr9
arityerr9:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.9)
  unreachable
argok10:
  %t33 = call i64 @rt_cdr(i64 %a0)
  %t34 = call i64 @rt_cdr(i64 %t33)
  ret i64 %t34
}

define fastcc i64 @"scheme.base:code_254"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t38 = icmp eq i64 %argc, 2
  br i1 %t38, label %argok12, label %arityerr11
arityerr11:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.11)
  unreachable
argok12:
  %t39 = call i64 @rt_null_p(i64 %a0)
  %t40 = icmp ne i64 %t39, 1
  br i1 %t40, label %then13, label %else14
then13:
  ret i64 %a1
else14:
  %t41 = call i64 @rt_cdr(i64 %a0)
  %t42 = or i64 %a1, 8
  %t43 = and i64 %t42, 7
  %t44 = icmp eq i64 %t43, 0
  br i1 %t44, label %fixfast15, label %fixslow16
fixfast15:
  %t45 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t46 = extractvalue {i64, i1} %t45, 0
  %t47 = extractvalue {i64, i1} %t45, 1
  br i1 %t47, label %fixslow16, label %fixmerge17
fixslow16:
  %t48 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge17
fixmerge17:
  %t49 = phi i64 [ %t46, %fixfast15 ], [ %t48, %fixslow16 ]
  %t50 = musttail call fastcc i64 @"scheme.base:code_254"(i64 %self, i64 2, i64 %t41, i64 %t49, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t50
}

define fastcc i64 @"scheme.base:code:length"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t51 = icmp eq i64 %argc, 1
  br i1 %t51, label %argok19, label %arityerr18
arityerr18:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.13)
  unreachable
argok19:
  %t52 = ptrtoint ptr @"clo.scheme.base:code_254" to i64
  %t53 = or i64 %t52, 4
  %t54 = musttail call fastcc i64 @"scheme.base:code_254"(i64 %t53, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t54
}

define fastcc i64 @"scheme.base:code_261"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t58 = icmp eq i64 %argc, 2
  br i1 %t58, label %argok21, label %arityerr20
arityerr20:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.15)
  unreachable
argok21:
  %t59 = call i64 @rt_null_p(i64 %a0)
  %t60 = icmp ne i64 %t59, 1
  br i1 %t60, label %then22, label %else23
then22:
  ret i64 %a1
else23:
  %t61 = call i64 @rt_cdr(i64 %a0)
  %t62 = call i64 @rt_car(i64 %a0)
  %t63 = call i64 @rt_cons(i64 %t62, i64 %a1)
  %t64 = musttail call fastcc i64 @"scheme.base:code_261"(i64 %self, i64 2, i64 %t61, i64 %t63, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t64
}

define fastcc i64 @"scheme.base:code:reverse"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t65 = icmp eq i64 %argc, 1
  br i1 %t65, label %argok25, label %arityerr24
arityerr24:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.17)
  unreachable
argok25:
  %t66 = ptrtoint ptr @"clo.scheme.base:code_261" to i64
  %t67 = or i64 %t66, 4
  %t68 = musttail call fastcc i64 @"scheme.base:code_261"(i64 %t67, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t68
}

define fastcc i64 @"scheme.base:code_271"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t72 = icmp eq i64 %argc, 2
  br i1 %t72, label %argok27, label %arityerr26
arityerr26:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.19)
  unreachable
argok27:
  %t73 = call i64 @rt_null_p(i64 %a1)
  %t74 = icmp ne i64 %t73, 1
  br i1 %t74, label %then28, label %else29
then28:
  %t75 = and i64 %self, -8
  %t76 = inttoptr i64 %t75 to ptr
  %t77 = getelementptr i64, ptr %t76, i64 1
  %t78 = load i64, ptr %t77
  ret i64 %t78
else29:
  %t79 = call i64 @rt_car(i64 %a1)
  %t80 = and i64 %self, -8
  %t81 = inttoptr i64 %t80 to ptr
  %t82 = getelementptr i64, ptr %t81, i64 2
  %t83 = load i64, ptr %t82
  %t84 = call i64 @rt_cons(i64 %t79, i64 %t83)
  %t85 = call i64 @rt_set_cdr(i64 %a0, i64 %t84)
  %t86 = call i64 @rt_cdr(i64 %a1)
  %t87 = musttail call fastcc i64 @"scheme.base:code_271"(i64 %self, i64 2, i64 %t84, i64 %t86, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t87
}

define fastcc i64 @"scheme.base:code:%append2"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t88 = icmp eq i64 %argc, 2
  br i1 %t88, label %argok31, label %arityerr30
arityerr30:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.21)
  unreachable
argok31:
  %t89 = call i64 @rt_null_p(i64 %a0)
  %t90 = icmp ne i64 %t89, 1
  br i1 %t90, label %then32, label %else33
then32:
  ret i64 %a1
else33:
  %t91 = call i64 @rt_car(i64 %a0)
  %t92 = call i64 @rt_cons(i64 %t91, i64 %a1)
  %t93 = call ptr @rt_alloc_words(i64 4)
  %t94 = ptrtoint ptr %t93 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_271" to i64), ptr %t93
  %t95 = or i64 %t94, 4
  %t96 = getelementptr i64, ptr %t93, i64 1
  store i64 %t92, ptr %t96
  %t97 = getelementptr i64, ptr %t93, i64 2
  store i64 %a1, ptr %t97
  %t98 = getelementptr i64, ptr %t93, i64 3
  store i64 %t95, ptr %t98
  %t99 = call i64 @rt_cdr(i64 %a0)
  %t100 = musttail call fastcc i64 @"scheme.base:code_271"(i64 %t95, i64 2, i64 %t92, i64 %t99, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t100
}

define fastcc i64 @"scheme.base:code_279"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t104 = icmp eq i64 %argc, 2
  br i1 %t104, label %argok35, label %arityerr34
arityerr34:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.23)
  unreachable
argok35:
  %t105 = call i64 @rt_null_p(i64 %a1)
  %t106 = icmp ne i64 %t105, 1
  br i1 %t106, label %then36, label %else37
then36:
  ret i64 %a0
else37:
  %t107 = call i64 @rt_car(i64 %a1)
  %t108 = load i64, ptr @"scheme.base:%append2"
  call void @rt_check_callable(i64 %t108)
  %t109 = and i64 %t108, -8
  %t110 = inttoptr i64 %t109 to ptr
  %t111 = load i64, ptr %t110
  %t112 = inttoptr i64 %t111 to ptr
  %t113 = call fastcc i64%t112(i64 %t108, i64 2, i64 %t107, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t114 = call i64 @rt_cdr(i64 %a1)
  %t115 = musttail call fastcc i64 @"scheme.base:code_279"(i64 %self, i64 2, i64 %t113, i64 %t114, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t115
}

define fastcc i64 @"scheme.base:code:append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t116 = icmp sge i64 %argc, 0
  br i1 %t116, label %argok39, label %arityerr38
arityerr38:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.25)
  unreachable
argok39:
  %t117 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t117
  %t118 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t118
  %t119 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t119
  %t120 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t120
  %t121 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t121
  %t122 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t122
  %t123 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t123
  %t124 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t124
  %t125 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t126 = call i64 @rt_null_p(i64 %t125)
  %t127 = icmp ne i64 %t126, 1
  br i1 %t127, label %then40, label %else41
then40:
  ret i64 2
else41:
  %t128 = load i64, ptr @"scheme.base:reverse"
  call void @rt_check_callable(i64 %t128)
  %t129 = and i64 %t128, -8
  %t130 = inttoptr i64 %t129 to ptr
  %t131 = load i64, ptr %t130
  %t132 = inttoptr i64 %t131 to ptr
  %t133 = call fastcc i64%t132(i64 %t128, i64 1, i64 %t125, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t134 = ptrtoint ptr @"clo.scheme.base:code_279" to i64
  %t135 = or i64 %t134, 4
  %t136 = call i64 @rt_car(i64 %t133)
  %t137 = call i64 @rt_cdr(i64 %t133)
  %t138 = musttail call fastcc i64 @"scheme.base:code_279"(i64 %t135, i64 2, i64 %t136, i64 %t137, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t138
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cappend"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t139 = call i64 @rt_null_p(i64 2)
  %t140 = icmp ne i64 %t139, 1
  br i1 %t140, label %then42, label %else43
then42:
  ret i64 2
else43:
  %t141 = load i64, ptr @"scheme.base:reverse"
  call void @rt_check_callable(i64 %t141)
  %t142 = and i64 %t141, -8
  %t143 = inttoptr i64 %t142 to ptr
  %t144 = load i64, ptr %t143
  %t145 = inttoptr i64 %t144 to ptr
  %t146 = call fastcc i64%t145(i64 %t141, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t147 = ptrtoint ptr @"clo.scheme.base:code_279" to i64
  %t148 = or i64 %t147, 4
  %t149 = call i64 @rt_car(i64 %t146)
  %t150 = call i64 @rt_cdr(i64 %t146)
  %t151 = musttail call fastcc i64 @"scheme.base:code_279"(i64 %t148, i64 2, i64 %t149, i64 %t150, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t151
}

define fastcc i64 @"scheme.base:code:%map1"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t155 = icmp eq i64 %argc, 2
  br i1 %t155, label %argok45, label %arityerr44
arityerr44:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.27)
  unreachable
argok45:
  %t156 = call i64 @rt_null_p(i64 %a1)
  %t157 = icmp ne i64 %t156, 1
  br i1 %t157, label %then46, label %else47
then46:
  ret i64 2
else47:
  %t158 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t159 = and i64 %a0, -8
  %t160 = inttoptr i64 %t159 to ptr
  %t161 = load i64, ptr %t160
  %t162 = inttoptr i64 %t161 to ptr
  %t163 = call fastcc i64%t162(i64 %a0, i64 1, i64 %t158, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t164 = call i64 @rt_cdr(i64 %a1)
  %t165 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t165)
  %t166 = and i64 %t165, -8
  %t167 = inttoptr i64 %t166 to ptr
  %t168 = load i64, ptr %t167
  %t169 = inttoptr i64 %t168 to ptr
  %t170 = call fastcc i64%t169(i64 %t165, i64 2, i64 %a0, i64 %t164, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t171 = call i64 @rt_cons(i64 %t163, i64 %t170)
  ret i64 %t171
}

define fastcc i64 @"scheme.base:code:%any-null?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t175 = icmp eq i64 %argc, 1
  br i1 %t175, label %argok49, label %arityerr48
arityerr48:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.29)
  unreachable
argok49:
  %t176 = call i64 @rt_null_p(i64 %a0)
  %t177 = icmp ne i64 %t176, 1
  br i1 %t177, label %then50, label %else51
then50:
  ret i64 1
else51:
  %t178 = call i64 @rt_car(i64 %a0)
  %t179 = call i64 @rt_null_p(i64 %t178)
  %t180 = icmp ne i64 %t179, 1
  br i1 %t180, label %then52, label %else53
then52:
  ret i64 257
else53:
  %t181 = call i64 @rt_cdr(i64 %a0)
  %t182 = load i64, ptr @"scheme.base:%any-null?"
  call void @rt_check_callable(i64 %t182)
  %t183 = and i64 %t182, -8
  %t184 = inttoptr i64 %t183 to ptr
  %t185 = load i64, ptr %t184
  %t186 = inttoptr i64 %t185 to ptr
  %t187 = musttail call fastcc i64 %t186(i64 %t182, i64 1, i64 %t181, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t187
}

define fastcc i64 @"scheme.base:code_291"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t191 = icmp eq i64 %argc, 1
  br i1 %t191, label %argok55, label %arityerr54
arityerr54:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok55:
  %t192 = call i64 @rt_car(i64 %a0)
  ret i64 %t192
}

define fastcc i64 @"scheme.base:code_293"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t193 = icmp eq i64 %argc, 1
  br i1 %t193, label %argok57, label %arityerr56
arityerr56:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok57:
  %t194 = call i64 @rt_cdr(i64 %a0)
  ret i64 %t194
}

define fastcc i64 @"scheme.base:code:%mapn"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t195 = icmp eq i64 %argc, 2
  br i1 %t195, label %argok59, label %arityerr58
arityerr58:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.31)
  unreachable
argok59:
  %t196 = load i64, ptr @"scheme.base:%any-null?"
  call void @rt_check_callable(i64 %t196)
  %t197 = and i64 %t196, -8
  %t198 = inttoptr i64 %t197 to ptr
  %t199 = load i64, ptr %t198
  %t200 = inttoptr i64 %t199 to ptr
  %t201 = call fastcc i64%t200(i64 %t196, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t202 = icmp ne i64 %t201, 1
  br i1 %t202, label %then60, label %else61
then60:
  ret i64 2
else61:
  %t203 = ptrtoint ptr @"clo.scheme.base:code_291" to i64
  %t204 = or i64 %t203, 4
  %t205 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t205)
  %t206 = and i64 %t205, -8
  %t207 = inttoptr i64 %t206 to ptr
  %t208 = load i64, ptr %t207
  %t209 = inttoptr i64 %t208 to ptr
  %t210 = call fastcc i64%t209(i64 %t205, i64 2, i64 %t204, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  call void @rt_check_callable(i64 %a0)
  %t211 = and i64 %a0, -8
  %t212 = inttoptr i64 %t211 to ptr
  %t213 = load i64, ptr %t212
  %t214 = inttoptr i64 %t213 to ptr
  %t215 = call i64 @rt_list_length(i64 %t210)
  %t216 = add i64 0, %t215
  %t217 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t210, i64 8)
  %t229 = getelementptr i64, ptr %t217, i64 0
  %t221 = load i64, ptr %t229
  %t230 = getelementptr i64, ptr %t217, i64 1
  %t222 = load i64, ptr %t230
  %t231 = getelementptr i64, ptr %t217, i64 2
  %t223 = load i64, ptr %t231
  %t232 = getelementptr i64, ptr %t217, i64 3
  %t224 = load i64, ptr %t232
  %t233 = getelementptr i64, ptr %t217, i64 4
  %t225 = load i64, ptr %t233
  %t234 = getelementptr i64, ptr %t217, i64 5
  %t226 = load i64, ptr %t234
  %t235 = getelementptr i64, ptr %t217, i64 6
  %t227 = load i64, ptr %t235
  %t236 = getelementptr i64, ptr %t217, i64 7
  %t228 = load i64, ptr %t236
  %t218 = icmp sgt i64 %t216, 8
  %t219 = getelementptr i64, ptr %t217, i64 8
  %t220 = select i1 %t218, ptr %t219, ptr null
  %t237 = call fastcc i64%t214(i64 %a0, i64 %t216, i64 %t221, i64 %t222, i64 %t223, i64 %t224, i64 %t225, i64 %t226, i64 %t227, i64 %t228, ptr %t220)
  %t238 = ptrtoint ptr @"clo.scheme.base:code_293" to i64
  %t239 = or i64 %t238, 4
  %t240 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t240)
  %t241 = and i64 %t240, -8
  %t242 = inttoptr i64 %t241 to ptr
  %t243 = load i64, ptr %t242
  %t244 = inttoptr i64 %t243 to ptr
  %t245 = call fastcc i64%t244(i64 %t240, i64 2, i64 %t239, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t246 = load i64, ptr @"scheme.base:%mapn"
  call void @rt_check_callable(i64 %t246)
  %t247 = and i64 %t246, -8
  %t248 = inttoptr i64 %t247 to ptr
  %t249 = load i64, ptr %t248
  %t250 = inttoptr i64 %t249 to ptr
  %t251 = call fastcc i64%t250(i64 %t246, i64 2, i64 %a0, i64 %t245, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t252 = call i64 @rt_cons(i64 %t237, i64 %t251)
  ret i64 %t252
}

define fastcc i64 @"scheme.base:code:map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t256 = icmp sge i64 %argc, 2
  br i1 %t256, label %argok63, label %arityerr62
arityerr62:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.33)
  unreachable
argok63:
  %t257 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t257
  %t258 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t258
  %t259 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t259
  %t260 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t260
  %t261 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t261
  %t262 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t262
  %t263 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t263
  %t264 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t264
  %t265 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t266 = call i64 @rt_null_p(i64 %t265)
  %t267 = icmp ne i64 %t266, 1
  br i1 %t267, label %then64, label %else65
then64:
  %t268 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t268)
  %t269 = and i64 %t268, -8
  %t270 = inttoptr i64 %t269 to ptr
  %t271 = load i64, ptr %t270
  %t272 = inttoptr i64 %t271 to ptr
  %t273 = musttail call fastcc i64 %t272(i64 %t268, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t273
else65:
  %t274 = call i64 @rt_cons(i64 %a1, i64 %t265)
  %t275 = load i64, ptr @"scheme.base:%mapn"
  call void @rt_check_callable(i64 %t275)
  %t276 = and i64 %t275, -8
  %t277 = inttoptr i64 %t276 to ptr
  %t278 = load i64, ptr %t277
  %t279 = inttoptr i64 %t278 to ptr
  %t280 = musttail call fastcc i64 %t279(i64 %t275, i64 2, i64 %a0, i64 %t274, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t280
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmap"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t281 = call i64 @rt_null_p(i64 2)
  %t282 = icmp ne i64 %t281, 1
  br i1 %t282, label %then66, label %else67
then66:
  %t283 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t283)
  %t284 = and i64 %t283, -8
  %t285 = inttoptr i64 %t284 to ptr
  %t286 = load i64, ptr %t285
  %t287 = inttoptr i64 %t286 to ptr
  %t288 = musttail call fastcc i64 %t287(i64 %t283, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t288
else67:
  %t289 = call i64 @rt_cons(i64 %a1, i64 2)
  %t290 = load i64, ptr @"scheme.base:%mapn"
  call void @rt_check_callable(i64 %t290)
  %t291 = and i64 %t290, -8
  %t292 = inttoptr i64 %t291 to ptr
  %t293 = load i64, ptr %t292
  %t294 = inttoptr i64 %t293 to ptr
  %t295 = musttail call fastcc i64 %t294(i64 %t290, i64 2, i64 %a0, i64 %t289, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t295
}

define fastcc i64 @"scheme.base:code:memq"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t299 = icmp eq i64 %argc, 2
  br i1 %t299, label %argok69, label %arityerr68
arityerr68:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.35)
  unreachable
argok69:
  %t300 = call i64 @rt_null_p(i64 %a1)
  %t301 = icmp ne i64 %t300, 1
  br i1 %t301, label %then70, label %else71
then70:
  ret i64 1
else71:
  %t302 = call i64 @rt_car(i64 %a1)
  %t303 = call i64 @rt_eq_p(i64 %a0, i64 %t302)
  %t304 = icmp ne i64 %t303, 1
  br i1 %t304, label %then72, label %else73
then72:
  ret i64 %a1
else73:
  %t305 = call i64 @rt_cdr(i64 %a1)
  %t306 = load i64, ptr @"scheme.base:memq"
  call void @rt_check_callable(i64 %t306)
  %t307 = and i64 %t306, -8
  %t308 = inttoptr i64 %t307 to ptr
  %t309 = load i64, ptr %t308
  %t310 = inttoptr i64 %t309 to ptr
  %t311 = musttail call fastcc i64 %t310(i64 %t306, i64 2, i64 %a0, i64 %t305, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t311
}

define fastcc i64 @"scheme.base:code:memv"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t315 = icmp eq i64 %argc, 2
  br i1 %t315, label %argok75, label %arityerr74
arityerr74:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.37)
  unreachable
argok75:
  %t316 = call i64 @rt_null_p(i64 %a1)
  %t317 = icmp ne i64 %t316, 1
  br i1 %t317, label %then76, label %else77
then76:
  ret i64 1
else77:
  %t318 = call i64 @rt_car(i64 %a1)
  %t319 = call i64 @rt_eqv_p(i64 %a0, i64 %t318)
  %t320 = icmp ne i64 %t319, 1
  br i1 %t320, label %then78, label %else79
then78:
  ret i64 %a1
else79:
  %t321 = call i64 @rt_cdr(i64 %a1)
  %t322 = load i64, ptr @"scheme.base:memv"
  call void @rt_check_callable(i64 %t322)
  %t323 = and i64 %t322, -8
  %t324 = inttoptr i64 %t323 to ptr
  %t325 = load i64, ptr %t324
  %t326 = inttoptr i64 %t325 to ptr
  %t327 = musttail call fastcc i64 %t326(i64 %t322, i64 2, i64 %a0, i64 %t321, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t327
}

define fastcc i64 @"scheme.base:code:assq"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t331 = icmp eq i64 %argc, 2
  br i1 %t331, label %argok81, label %arityerr80
arityerr80:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.39)
  unreachable
argok81:
  %t332 = call i64 @rt_null_p(i64 %a1)
  %t333 = icmp ne i64 %t332, 1
  br i1 %t333, label %then82, label %else83
then82:
  ret i64 1
else83:
  %t334 = call i64 @rt_car(i64 %a1)
  %t335 = call i64 @rt_car(i64 %t334)
  %t336 = call i64 @rt_eq_p(i64 %a0, i64 %t335)
  %t337 = icmp ne i64 %t336, 1
  br i1 %t337, label %then84, label %else85
then84:
  %t338 = call i64 @rt_car(i64 %a1)
  ret i64 %t338
else85:
  %t339 = call i64 @rt_cdr(i64 %a1)
  %t340 = load i64, ptr @"scheme.base:assq"
  call void @rt_check_callable(i64 %t340)
  %t341 = and i64 %t340, -8
  %t342 = inttoptr i64 %t341 to ptr
  %t343 = load i64, ptr %t342
  %t344 = inttoptr i64 %t343 to ptr
  %t345 = musttail call fastcc i64 %t344(i64 %t340, i64 2, i64 %a0, i64 %t339, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t345
}

define fastcc i64 @"scheme.base:code:member"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t349 = icmp sge i64 %argc, 2
  br i1 %t349, label %argok87, label %arityerr86
arityerr86:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.41)
  unreachable
argok87:
  %t350 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t350
  %t351 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t351
  %t352 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t352
  %t353 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t353
  %t354 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t354
  %t355 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t355
  %t356 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t356
  %t357 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t357
  %t358 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t359 = call i64 @rt_null_p(i64 %t358)
  %t360 = icmp ne i64 %t359, 1
  br i1 %t360, label %then88, label %else89
then88:
  %t361 = call i64 @rt_null_p(i64 %a1)
  %t362 = icmp ne i64 %t361, 1
  br i1 %t362, label %then90, label %else91
then90:
  ret i64 1
else91:
  %t363 = call i64 @rt_car(i64 %a1)
  %t364 = call i64 @rt_equal(i64 %a0, i64 %t363)
  %t365 = icmp ne i64 %t364, 1
  br i1 %t365, label %then92, label %else93
then92:
  ret i64 %a1
else93:
  %t366 = call i64 @rt_cdr(i64 %a1)
  %t367 = load i64, ptr @"scheme.base:member"
  call void @rt_check_callable(i64 %t367)
  %t368 = and i64 %t367, -8
  %t369 = inttoptr i64 %t368 to ptr
  %t370 = load i64, ptr %t369
  %t371 = inttoptr i64 %t370 to ptr
  %t372 = musttail call fastcc i64 %t371(i64 %t367, i64 2, i64 %a0, i64 %t366, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t372
else89:
  %t373 = call i64 @rt_car(i64 %t358)
  %t374 = load i64, ptr @"scheme.base:member-by"
  call void @rt_check_callable(i64 %t374)
  %t375 = and i64 %t374, -8
  %t376 = inttoptr i64 %t375 to ptr
  %t377 = load i64, ptr %t376
  %t378 = inttoptr i64 %t377 to ptr
  %t379 = musttail call fastcc i64 %t378(i64 %t374, i64 3, i64 %a0, i64 %a1, i64 %t373, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t379
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmember"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t380 = call i64 @rt_null_p(i64 2)
  %t381 = icmp ne i64 %t380, 1
  br i1 %t381, label %then94, label %else95
then94:
  %t382 = call i64 @rt_null_p(i64 %a1)
  %t383 = icmp ne i64 %t382, 1
  br i1 %t383, label %then96, label %else97
then96:
  ret i64 1
else97:
  %t384 = call i64 @rt_car(i64 %a1)
  %t385 = call i64 @rt_equal(i64 %a0, i64 %t384)
  %t386 = icmp ne i64 %t385, 1
  br i1 %t386, label %then98, label %else99
then98:
  ret i64 %a1
else99:
  %t387 = call i64 @rt_cdr(i64 %a1)
  %t388 = load i64, ptr @"scheme.base:member"
  call void @rt_check_callable(i64 %t388)
  %t389 = and i64 %t388, -8
  %t390 = inttoptr i64 %t389 to ptr
  %t391 = load i64, ptr %t390
  %t392 = inttoptr i64 %t391 to ptr
  %t393 = musttail call fastcc i64 %t392(i64 %t388, i64 2, i64 %a0, i64 %t387, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t393
else95:
  %t394 = call i64 @rt_car(i64 2)
  %t395 = load i64, ptr @"scheme.base:member-by"
  call void @rt_check_callable(i64 %t395)
  %t396 = and i64 %t395, -8
  %t397 = inttoptr i64 %t396 to ptr
  %t398 = load i64, ptr %t397
  %t399 = inttoptr i64 %t398 to ptr
  %t400 = musttail call fastcc i64 %t399(i64 %t395, i64 3, i64 %a0, i64 %a1, i64 %t394, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t400
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cmember"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t401 = icmp ne i64 1, 1
  br i1 %t401, label %then100, label %else101
then100:
  %t402 = call i64 @rt_null_p(i64 %a1)
  %t403 = icmp ne i64 %t402, 1
  br i1 %t403, label %then102, label %else103
then102:
  ret i64 1
else103:
  %t404 = call i64 @rt_car(i64 %a1)
  %t405 = call i64 @rt_equal(i64 %a0, i64 %t404)
  %t406 = icmp ne i64 %t405, 1
  br i1 %t406, label %then104, label %else105
then104:
  ret i64 %a1
else105:
  %t407 = call i64 @rt_cdr(i64 %a1)
  %t408 = load i64, ptr @"scheme.base:member"
  call void @rt_check_callable(i64 %t408)
  %t409 = and i64 %t408, -8
  %t410 = inttoptr i64 %t409 to ptr
  %t411 = load i64, ptr %t410
  %t412 = inttoptr i64 %t411 to ptr
  %t413 = musttail call fastcc i64 %t412(i64 %t408, i64 2, i64 %a0, i64 %t407, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t413
else101:
  %t414 = load i64, ptr @"scheme.base:member-by"
  call void @rt_check_callable(i64 %t414)
  %t415 = and i64 %t414, -8
  %t416 = inttoptr i64 %t415 to ptr
  %t417 = load i64, ptr %t416
  %t418 = inttoptr i64 %t417 to ptr
  %t419 = musttail call fastcc i64 %t418(i64 %t414, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t419
}

define fastcc i64 @"scheme.base:code:member-by"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t423 = icmp eq i64 %argc, 3
  br i1 %t423, label %argok107, label %arityerr106
arityerr106:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.43)
  unreachable
argok107:
  %t424 = call i64 @rt_null_p(i64 %a1)
  %t425 = icmp ne i64 %t424, 1
  br i1 %t425, label %then108, label %else109
then108:
  ret i64 1
else109:
  %t426 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a2)
  %t427 = and i64 %a2, -8
  %t428 = inttoptr i64 %t427 to ptr
  %t429 = load i64, ptr %t428
  %t430 = inttoptr i64 %t429 to ptr
  %t431 = call fastcc i64%t430(i64 %a2, i64 2, i64 %a0, i64 %t426, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t432 = icmp ne i64 %t431, 1
  br i1 %t432, label %then110, label %else111
then110:
  ret i64 %a1
else111:
  %t433 = call i64 @rt_cdr(i64 %a1)
  %t434 = load i64, ptr @"scheme.base:member-by"
  call void @rt_check_callable(i64 %t434)
  %t435 = and i64 %t434, -8
  %t436 = inttoptr i64 %t435 to ptr
  %t437 = load i64, ptr %t436
  %t438 = inttoptr i64 %t437 to ptr
  %t439 = musttail call fastcc i64 %t438(i64 %t434, i64 3, i64 %a0, i64 %t433, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t439
}

define fastcc i64 @"scheme.base:code:assoc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t443 = icmp sge i64 %argc, 2
  br i1 %t443, label %argok113, label %arityerr112
arityerr112:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.45)
  unreachable
argok113:
  %t444 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t444
  %t445 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t445
  %t446 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t446
  %t447 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t447
  %t448 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t448
  %t449 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t449
  %t450 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t450
  %t451 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t451
  %t452 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t453 = call i64 @rt_null_p(i64 %t452)
  %t454 = icmp ne i64 %t453, 1
  br i1 %t454, label %then114, label %else115
then114:
  %t455 = call i64 @rt_null_p(i64 %a1)
  %t456 = icmp ne i64 %t455, 1
  br i1 %t456, label %then116, label %else117
then116:
  ret i64 1
else117:
  %t457 = call i64 @rt_car(i64 %a1)
  %t458 = call i64 @rt_car(i64 %t457)
  %t459 = call i64 @rt_equal(i64 %a0, i64 %t458)
  %t460 = icmp ne i64 %t459, 1
  br i1 %t460, label %then118, label %else119
then118:
  %t461 = call i64 @rt_car(i64 %a1)
  ret i64 %t461
else119:
  %t462 = call i64 @rt_cdr(i64 %a1)
  %t463 = load i64, ptr @"scheme.base:assoc"
  call void @rt_check_callable(i64 %t463)
  %t464 = and i64 %t463, -8
  %t465 = inttoptr i64 %t464 to ptr
  %t466 = load i64, ptr %t465
  %t467 = inttoptr i64 %t466 to ptr
  %t468 = musttail call fastcc i64 %t467(i64 %t463, i64 2, i64 %a0, i64 %t462, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t468
else115:
  %t469 = call i64 @rt_car(i64 %t452)
  %t470 = load i64, ptr @"scheme.base:assoc-by"
  call void @rt_check_callable(i64 %t470)
  %t471 = and i64 %t470, -8
  %t472 = inttoptr i64 %t471 to ptr
  %t473 = load i64, ptr %t472
  %t474 = inttoptr i64 %t473 to ptr
  %t475 = musttail call fastcc i64 %t474(i64 %t470, i64 3, i64 %a0, i64 %a1, i64 %t469, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t475
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cassoc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t476 = call i64 @rt_null_p(i64 2)
  %t477 = icmp ne i64 %t476, 1
  br i1 %t477, label %then120, label %else121
then120:
  %t478 = call i64 @rt_null_p(i64 %a1)
  %t479 = icmp ne i64 %t478, 1
  br i1 %t479, label %then122, label %else123
then122:
  ret i64 1
else123:
  %t480 = call i64 @rt_car(i64 %a1)
  %t481 = call i64 @rt_car(i64 %t480)
  %t482 = call i64 @rt_equal(i64 %a0, i64 %t481)
  %t483 = icmp ne i64 %t482, 1
  br i1 %t483, label %then124, label %else125
then124:
  %t484 = call i64 @rt_car(i64 %a1)
  ret i64 %t484
else125:
  %t485 = call i64 @rt_cdr(i64 %a1)
  %t486 = load i64, ptr @"scheme.base:assoc"
  call void @rt_check_callable(i64 %t486)
  %t487 = and i64 %t486, -8
  %t488 = inttoptr i64 %t487 to ptr
  %t489 = load i64, ptr %t488
  %t490 = inttoptr i64 %t489 to ptr
  %t491 = musttail call fastcc i64 %t490(i64 %t486, i64 2, i64 %a0, i64 %t485, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t491
else121:
  %t492 = call i64 @rt_car(i64 2)
  %t493 = load i64, ptr @"scheme.base:assoc-by"
  call void @rt_check_callable(i64 %t493)
  %t494 = and i64 %t493, -8
  %t495 = inttoptr i64 %t494 to ptr
  %t496 = load i64, ptr %t495
  %t497 = inttoptr i64 %t496 to ptr
  %t498 = musttail call fastcc i64 %t497(i64 %t493, i64 3, i64 %a0, i64 %a1, i64 %t492, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t498
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cassoc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t499 = icmp ne i64 1, 1
  br i1 %t499, label %then126, label %else127
then126:
  %t500 = call i64 @rt_null_p(i64 %a1)
  %t501 = icmp ne i64 %t500, 1
  br i1 %t501, label %then128, label %else129
then128:
  ret i64 1
else129:
  %t502 = call i64 @rt_car(i64 %a1)
  %t503 = call i64 @rt_car(i64 %t502)
  %t504 = call i64 @rt_equal(i64 %a0, i64 %t503)
  %t505 = icmp ne i64 %t504, 1
  br i1 %t505, label %then130, label %else131
then130:
  %t506 = call i64 @rt_car(i64 %a1)
  ret i64 %t506
else131:
  %t507 = call i64 @rt_cdr(i64 %a1)
  %t508 = load i64, ptr @"scheme.base:assoc"
  call void @rt_check_callable(i64 %t508)
  %t509 = and i64 %t508, -8
  %t510 = inttoptr i64 %t509 to ptr
  %t511 = load i64, ptr %t510
  %t512 = inttoptr i64 %t511 to ptr
  %t513 = musttail call fastcc i64 %t512(i64 %t508, i64 2, i64 %a0, i64 %t507, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t513
else127:
  %t514 = load i64, ptr @"scheme.base:assoc-by"
  call void @rt_check_callable(i64 %t514)
  %t515 = and i64 %t514, -8
  %t516 = inttoptr i64 %t515 to ptr
  %t517 = load i64, ptr %t516
  %t518 = inttoptr i64 %t517 to ptr
  %t519 = musttail call fastcc i64 %t518(i64 %t514, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t519
}

define fastcc i64 @"scheme.base:code:assoc-by"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t523 = icmp eq i64 %argc, 3
  br i1 %t523, label %argok133, label %arityerr132
arityerr132:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.47)
  unreachable
argok133:
  %t524 = call i64 @rt_null_p(i64 %a1)
  %t525 = icmp ne i64 %t524, 1
  br i1 %t525, label %then134, label %else135
then134:
  ret i64 1
else135:
  %t526 = call i64 @rt_car(i64 %a1)
  %t527 = call i64 @rt_car(i64 %t526)
  call void @rt_check_callable(i64 %a2)
  %t528 = and i64 %a2, -8
  %t529 = inttoptr i64 %t528 to ptr
  %t530 = load i64, ptr %t529
  %t531 = inttoptr i64 %t530 to ptr
  %t532 = call fastcc i64%t531(i64 %a2, i64 2, i64 %a0, i64 %t527, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t533 = icmp ne i64 %t532, 1
  br i1 %t533, label %then136, label %else137
then136:
  %t534 = call i64 @rt_car(i64 %a1)
  ret i64 %t534
else137:
  %t535 = call i64 @rt_cdr(i64 %a1)
  %t536 = load i64, ptr @"scheme.base:assoc-by"
  call void @rt_check_callable(i64 %t536)
  %t537 = and i64 %t536, -8
  %t538 = inttoptr i64 %t537 to ptr
  %t539 = load i64, ptr %t538
  %t540 = inttoptr i64 %t539 to ptr
  %t541 = musttail call fastcc i64 %t540(i64 %t536, i64 3, i64 %a0, i64 %t535, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t541
}

define fastcc i64 @"scheme.base:code:%for-each1"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t545 = icmp eq i64 %argc, 2
  br i1 %t545, label %argok139, label %arityerr138
arityerr138:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.49)
  unreachable
argok139:
  %t546 = call i64 @rt_null_p(i64 %a1)
  %t547 = icmp ne i64 %t546, 1
  br i1 %t547, label %then140, label %else141
then140:
  %t548 = icmp ne i64 1, 1
  br i1 %t548, label %then142, label %else143
then142:
  ret i64 1
else143:
  ret i64 17
else141:
  %t549 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t550 = and i64 %a0, -8
  %t551 = inttoptr i64 %t550 to ptr
  %t552 = load i64, ptr %t551
  %t553 = inttoptr i64 %t552 to ptr
  %t554 = call fastcc i64%t553(i64 %a0, i64 1, i64 %t549, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t555 = call i64 @rt_cdr(i64 %a1)
  %t556 = load i64, ptr @"scheme.base:%for-each1"
  call void @rt_check_callable(i64 %t556)
  %t557 = and i64 %t556, -8
  %t558 = inttoptr i64 %t557 to ptr
  %t559 = load i64, ptr %t558
  %t560 = inttoptr i64 %t559 to ptr
  %t561 = musttail call fastcc i64 %t560(i64 %t556, i64 2, i64 %a0, i64 %t555, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t561
}

define fastcc i64 @"scheme.base:code_338"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t565 = icmp eq i64 %argc, 1
  br i1 %t565, label %argok145, label %arityerr144
arityerr144:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok145:
  %t566 = call i64 @rt_car(i64 %a0)
  ret i64 %t566
}

define fastcc i64 @"scheme.base:code_340"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t567 = icmp eq i64 %argc, 1
  br i1 %t567, label %argok147, label %arityerr146
arityerr146:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok147:
  %t568 = call i64 @rt_cdr(i64 %a0)
  ret i64 %t568
}

define fastcc i64 @"scheme.base:code:%for-eachn"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t569 = icmp eq i64 %argc, 2
  br i1 %t569, label %argok149, label %arityerr148
arityerr148:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.51)
  unreachable
argok149:
  %t570 = load i64, ptr @"scheme.base:%any-null?"
  call void @rt_check_callable(i64 %t570)
  %t571 = and i64 %t570, -8
  %t572 = inttoptr i64 %t571 to ptr
  %t573 = load i64, ptr %t572
  %t574 = inttoptr i64 %t573 to ptr
  %t575 = call fastcc i64%t574(i64 %t570, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t576 = icmp ne i64 %t575, 1
  br i1 %t576, label %then150, label %else151
then150:
  %t577 = icmp ne i64 1, 1
  br i1 %t577, label %then152, label %else153
then152:
  ret i64 1
else153:
  ret i64 17
else151:
  %t578 = ptrtoint ptr @"clo.scheme.base:code_338" to i64
  %t579 = or i64 %t578, 4
  %t580 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t580)
  %t581 = and i64 %t580, -8
  %t582 = inttoptr i64 %t581 to ptr
  %t583 = load i64, ptr %t582
  %t584 = inttoptr i64 %t583 to ptr
  %t585 = call fastcc i64%t584(i64 %t580, i64 2, i64 %t579, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  call void @rt_check_callable(i64 %a0)
  %t586 = and i64 %a0, -8
  %t587 = inttoptr i64 %t586 to ptr
  %t588 = load i64, ptr %t587
  %t589 = inttoptr i64 %t588 to ptr
  %t590 = call i64 @rt_list_length(i64 %t585)
  %t591 = add i64 0, %t590
  %t592 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t585, i64 8)
  %t604 = getelementptr i64, ptr %t592, i64 0
  %t596 = load i64, ptr %t604
  %t605 = getelementptr i64, ptr %t592, i64 1
  %t597 = load i64, ptr %t605
  %t606 = getelementptr i64, ptr %t592, i64 2
  %t598 = load i64, ptr %t606
  %t607 = getelementptr i64, ptr %t592, i64 3
  %t599 = load i64, ptr %t607
  %t608 = getelementptr i64, ptr %t592, i64 4
  %t600 = load i64, ptr %t608
  %t609 = getelementptr i64, ptr %t592, i64 5
  %t601 = load i64, ptr %t609
  %t610 = getelementptr i64, ptr %t592, i64 6
  %t602 = load i64, ptr %t610
  %t611 = getelementptr i64, ptr %t592, i64 7
  %t603 = load i64, ptr %t611
  %t593 = icmp sgt i64 %t591, 8
  %t594 = getelementptr i64, ptr %t592, i64 8
  %t595 = select i1 %t593, ptr %t594, ptr null
  %t612 = call fastcc i64%t589(i64 %a0, i64 %t591, i64 %t596, i64 %t597, i64 %t598, i64 %t599, i64 %t600, i64 %t601, i64 %t602, i64 %t603, ptr %t595)
  %t613 = ptrtoint ptr @"clo.scheme.base:code_340" to i64
  %t614 = or i64 %t613, 4
  %t615 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t615)
  %t616 = and i64 %t615, -8
  %t617 = inttoptr i64 %t616 to ptr
  %t618 = load i64, ptr %t617
  %t619 = inttoptr i64 %t618 to ptr
  %t620 = call fastcc i64%t619(i64 %t615, i64 2, i64 %t614, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t621 = load i64, ptr @"scheme.base:%for-eachn"
  call void @rt_check_callable(i64 %t621)
  %t622 = and i64 %t621, -8
  %t623 = inttoptr i64 %t622 to ptr
  %t624 = load i64, ptr %t623
  %t625 = inttoptr i64 %t624 to ptr
  %t626 = musttail call fastcc i64 %t625(i64 %t621, i64 2, i64 %a0, i64 %t620, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t626
}

define fastcc i64 @"scheme.base:code:for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t630 = icmp sge i64 %argc, 2
  br i1 %t630, label %argok155, label %arityerr154
arityerr154:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.53)
  unreachable
argok155:
  %t631 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t631
  %t632 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t632
  %t633 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t633
  %t634 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t634
  %t635 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t635
  %t636 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t636
  %t637 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t637
  %t638 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t638
  %t639 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t640 = call i64 @rt_null_p(i64 %t639)
  %t641 = icmp ne i64 %t640, 1
  br i1 %t641, label %then156, label %else157
then156:
  %t642 = load i64, ptr @"scheme.base:%for-each1"
  call void @rt_check_callable(i64 %t642)
  %t643 = and i64 %t642, -8
  %t644 = inttoptr i64 %t643 to ptr
  %t645 = load i64, ptr %t644
  %t646 = inttoptr i64 %t645 to ptr
  %t647 = musttail call fastcc i64 %t646(i64 %t642, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t647
else157:
  %t648 = call i64 @rt_cons(i64 %a1, i64 %t639)
  %t649 = load i64, ptr @"scheme.base:%for-eachn"
  call void @rt_check_callable(i64 %t649)
  %t650 = and i64 %t649, -8
  %t651 = inttoptr i64 %t650 to ptr
  %t652 = load i64, ptr %t651
  %t653 = inttoptr i64 %t652 to ptr
  %t654 = musttail call fastcc i64 %t653(i64 %t649, i64 2, i64 %a0, i64 %t648, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t654
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cfor-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t655 = call i64 @rt_null_p(i64 2)
  %t656 = icmp ne i64 %t655, 1
  br i1 %t656, label %then158, label %else159
then158:
  %t657 = load i64, ptr @"scheme.base:%for-each1"
  call void @rt_check_callable(i64 %t657)
  %t658 = and i64 %t657, -8
  %t659 = inttoptr i64 %t658 to ptr
  %t660 = load i64, ptr %t659
  %t661 = inttoptr i64 %t660 to ptr
  %t662 = musttail call fastcc i64 %t661(i64 %t657, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t662
else159:
  %t663 = call i64 @rt_cons(i64 %a1, i64 2)
  %t664 = load i64, ptr @"scheme.base:%for-eachn"
  call void @rt_check_callable(i64 %t664)
  %t665 = and i64 %t664, -8
  %t666 = inttoptr i64 %t665 to ptr
  %t667 = load i64, ptr %t666
  %t668 = inttoptr i64 %t667 to ptr
  %t669 = musttail call fastcc i64 %t668(i64 %t664, i64 2, i64 %a0, i64 %t663, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t669
}

define fastcc i64 @"scheme.base:code_356"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t673 = icmp eq i64 %argc, 2
  br i1 %t673, label %argok161, label %arityerr160
arityerr160:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.55)
  unreachable
argok161:
  %t674 = call i64 @rt_null_p(i64 %a1)
  %t675 = icmp ne i64 %t674, 1
  br i1 %t675, label %then162, label %else163
then162:
  ret i64 257
else163:
  %t676 = call i64 @rt_pair_p(i64 %a1)
  %t677 = call i64 @rt_not(i64 %t676)
  %t678 = icmp ne i64 %t677, 1
  br i1 %t678, label %then164, label %else165
then164:
  ret i64 1
else165:
  %t679 = call i64 @rt_cdr(i64 %a1)
  %t680 = call i64 @rt_null_p(i64 %t679)
  %t681 = icmp ne i64 %t680, 1
  br i1 %t681, label %then166, label %else167
then166:
  ret i64 257
else167:
  %t682 = call i64 @rt_pair_p(i64 %t679)
  %t683 = call i64 @rt_not(i64 %t682)
  %t684 = icmp ne i64 %t683, 1
  br i1 %t684, label %then168, label %else169
then168:
  ret i64 1
else169:
  %t685 = call i64 @rt_cdr(i64 %a0)
  %t686 = call i64 @rt_cdr(i64 %t679)
  %t687 = call i64 @rt_eq_p(i64 %t685, i64 %t686)
  %t688 = icmp ne i64 %t687, 1
  br i1 %t688, label %then170, label %else171
then170:
  ret i64 1
else171:
  %t689 = musttail call fastcc i64 @"scheme.base:code_356"(i64 %self, i64 2, i64 %t685, i64 %t686, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t689
}

define fastcc i64 @"scheme.base:code:list?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t690 = icmp eq i64 %argc, 1
  br i1 %t690, label %argok173, label %arityerr172
arityerr172:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.57)
  unreachable
argok173:
  %t691 = ptrtoint ptr @"clo.scheme.base:code_356" to i64
  %t692 = or i64 %t691, 4
  %t693 = musttail call fastcc i64 @"scheme.base:code_356"(i64 %t692, i64 2, i64 %a0, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t693
}

define fastcc i64 @"scheme.base:code:zero?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t697 = icmp eq i64 %argc, 1
  br i1 %t697, label %argok175, label %arityerr174
arityerr174:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.59)
  unreachable
argok175:
  %t698 = or i64 %a0, 0
  %t699 = and i64 %t698, 7
  %t700 = icmp eq i64 %t699, 0
  br i1 %t700, label %fixfast176, label %fixslow177
fixfast176:
  %t701 = icmp eq i64 %a0, 0
  %t702 = select i1 %t701, i64 257, i64 1
  br label %fixmerge178
fixslow177:
  %t703 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge178
fixmerge178:
  %t704 = phi i64 [ %t702, %fixfast176 ], [ %t703, %fixslow177 ]
  ret i64 %t704
}

define fastcc i64 @"scheme.base:code:list-tail"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t708 = icmp eq i64 %argc, 2
  br i1 %t708, label %argok180, label %arityerr179
arityerr179:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.61)
  unreachable
argok180:
  %t709 = load i64, ptr @"scheme.base:zero?"
  call void @rt_check_callable(i64 %t709)
  %t710 = and i64 %t709, -8
  %t711 = inttoptr i64 %t710 to ptr
  %t712 = load i64, ptr %t711
  %t713 = inttoptr i64 %t712 to ptr
  %t714 = call fastcc i64%t713(i64 %t709, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t715 = icmp ne i64 %t714, 1
  br i1 %t715, label %then181, label %else182
then181:
  ret i64 %a0
else182:
  %t716 = call i64 @rt_cdr(i64 %a0)
  %t717 = or i64 %a1, 8
  %t718 = and i64 %t717, 7
  %t719 = icmp eq i64 %t718, 0
  br i1 %t719, label %fixfast183, label %fixslow184
fixfast183:
  %t720 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a1, i64 8)
  %t721 = extractvalue {i64, i1} %t720, 0
  %t722 = extractvalue {i64, i1} %t720, 1
  br i1 %t722, label %fixslow184, label %fixmerge185
fixslow184:
  %t723 = call i64 @rt_sub(i64 %a1, i64 8)
  br label %fixmerge185
fixmerge185:
  %t724 = phi i64 [ %t721, %fixfast183 ], [ %t723, %fixslow184 ]
  %t725 = load i64, ptr @"scheme.base:list-tail"
  call void @rt_check_callable(i64 %t725)
  %t726 = and i64 %t725, -8
  %t727 = inttoptr i64 %t726 to ptr
  %t728 = load i64, ptr %t727
  %t729 = inttoptr i64 %t728 to ptr
  %t730 = musttail call fastcc i64 %t729(i64 %t725, i64 2, i64 %t716, i64 %t724, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t730
}

define fastcc i64 @"scheme.base:code:list-ref"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t734 = icmp eq i64 %argc, 2
  br i1 %t734, label %argok187, label %arityerr186
arityerr186:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.63)
  unreachable
argok187:
  %t735 = load i64, ptr @"scheme.base:list-tail"
  call void @rt_check_callable(i64 %t735)
  %t736 = and i64 %t735, -8
  %t737 = inttoptr i64 %t736 to ptr
  %t738 = load i64, ptr %t737
  %t739 = inttoptr i64 %t738 to ptr
  %t740 = call fastcc i64%t739(i64 %t735, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t741 = call i64 @rt_car(i64 %t740)
  ret i64 %t741
}

define fastcc i64 @"scheme.base:code:list-set!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t745 = icmp eq i64 %argc, 3
  br i1 %t745, label %argok189, label %arityerr188
arityerr188:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.65)
  unreachable
argok189:
  %t746 = load i64, ptr @"scheme.base:list-tail"
  call void @rt_check_callable(i64 %t746)
  %t747 = and i64 %t746, -8
  %t748 = inttoptr i64 %t747 to ptr
  %t749 = load i64, ptr %t748
  %t750 = inttoptr i64 %t749 to ptr
  %t751 = call fastcc i64%t750(i64 %t746, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t752 = call i64 @rt_set_car(i64 %t751, i64 %a2)
  ret i64 %t752
}

define fastcc i64 @"scheme.base:code_379"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t756 = icmp eq i64 %argc, 2
  br i1 %t756, label %argok191, label %arityerr190
arityerr190:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.67)
  unreachable
argok191:
  %t757 = load i64, ptr @"scheme.base:zero?"
  call void @rt_check_callable(i64 %t757)
  %t758 = and i64 %t757, -8
  %t759 = inttoptr i64 %t758 to ptr
  %t760 = load i64, ptr %t759
  %t761 = inttoptr i64 %t760 to ptr
  %t762 = call fastcc i64%t761(i64 %t757, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t763 = icmp ne i64 %t762, 1
  br i1 %t763, label %then192, label %else193
then192:
  ret i64 %a1
else193:
  %t764 = or i64 %a0, 8
  %t765 = and i64 %t764, 7
  %t766 = icmp eq i64 %t765, 0
  br i1 %t766, label %fixfast194, label %fixslow195
fixfast194:
  %t767 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t768 = extractvalue {i64, i1} %t767, 0
  %t769 = extractvalue {i64, i1} %t767, 1
  br i1 %t769, label %fixslow195, label %fixmerge196
fixslow195:
  %t770 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge196
fixmerge196:
  %t771 = phi i64 [ %t768, %fixfast194 ], [ %t770, %fixslow195 ]
  %t772 = and i64 %self, -8
  %t773 = inttoptr i64 %t772 to ptr
  %t774 = getelementptr i64, ptr %t773, i64 2
  %t775 = load i64, ptr %t774
  %t776 = call i64 @rt_cons(i64 %t775, i64 %a1)
  %t777 = musttail call fastcc i64 @"scheme.base:code_379"(i64 %self, i64 2, i64 %t771, i64 %t776, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t777
}

define fastcc i64 @"scheme.base:code:make-list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t778 = icmp sge i64 %argc, 1
  br i1 %t778, label %argok198, label %arityerr197
arityerr197:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.69)
  unreachable
argok198:
  %t779 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t779
  %t780 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t780
  %t781 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t781
  %t782 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t782
  %t783 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t783
  %t784 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t784
  %t785 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t785
  %t786 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t786
  %t787 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t788 = call i64 @rt_pair_p(i64 %t787)
  %t789 = icmp ne i64 %t788, 1
  br i1 %t789, label %then199, label %else200
then199:
  %t790 = call i64 @rt_car(i64 %t787)
  br label %merge201
else200:
  br label %merge201
merge201:
  %t791 = phi i64 [ %t790, %then199 ], [ 0, %else200 ]
  %t792 = call ptr @rt_alloc_words(i64 3)
  %t793 = ptrtoint ptr %t792 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_379" to i64), ptr %t792
  %t794 = or i64 %t793, 4
  %t795 = getelementptr i64, ptr %t792, i64 1
  store i64 %t794, ptr %t795
  %t796 = getelementptr i64, ptr %t792, i64 2
  store i64 %t791, ptr %t796
  %t797 = musttail call fastcc i64 @"scheme.base:code_379"(i64 %t794, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t797
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmake-list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t798 = call i64 @rt_pair_p(i64 2)
  %t799 = icmp ne i64 %t798, 1
  br i1 %t799, label %then202, label %else203
then202:
  %t800 = call i64 @rt_car(i64 2)
  br label %merge204
else203:
  br label %merge204
merge204:
  %t801 = phi i64 [ %t800, %then202 ], [ 0, %else203 ]
  %t802 = call ptr @rt_alloc_words(i64 3)
  %t803 = ptrtoint ptr %t802 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_379" to i64), ptr %t802
  %t804 = or i64 %t803, 4
  %t805 = getelementptr i64, ptr %t802, i64 1
  store i64 %t804, ptr %t805
  %t806 = getelementptr i64, ptr %t802, i64 2
  store i64 %t801, ptr %t806
  %t807 = musttail call fastcc i64 @"scheme.base:code_379"(i64 %t804, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t807
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cmake-list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t808 = icmp ne i64 257, 1
  br i1 %t808, label %then205, label %else206
then205:
  br label %merge207
else206:
  br label %merge207
merge207:
  %t809 = phi i64 [ %a1, %then205 ], [ 0, %else206 ]
  %t810 = call ptr @rt_alloc_words(i64 3)
  %t811 = ptrtoint ptr %t810 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_379" to i64), ptr %t810
  %t812 = or i64 %t811, 4
  %t813 = getelementptr i64, ptr %t810, i64 1
  store i64 %t812, ptr %t813
  %t814 = getelementptr i64, ptr %t810, i64 2
  store i64 %t809, ptr %t814
  %t815 = musttail call fastcc i64 @"scheme.base:code_379"(i64 %t812, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t815
}

define fastcc i64 @"scheme.base:code:%minmax-fold"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t819 = icmp eq i64 %argc, 4
  br i1 %t819, label %argok209, label %arityerr208
arityerr208:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.71)
  unreachable
argok209:
  %t820 = call i64 @rt_null_p(i64 %a1)
  %t821 = icmp ne i64 %t820, 1
  br i1 %t821, label %then210, label %else211
then210:
  %t822 = icmp ne i64 %a3, 1
  br i1 %t822, label %then212, label %else213
then212:
  %t823 = call i64 @rt_exact_to_inexact(i64 %a2)
  ret i64 %t823
else213:
  ret i64 %a2
else211:
  %t824 = call i64 @rt_cdr(i64 %a1)
  %t825 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t826 = and i64 %a0, -8
  %t827 = inttoptr i64 %t826 to ptr
  %t828 = load i64, ptr %t827
  %t829 = inttoptr i64 %t828 to ptr
  %t830 = call fastcc i64%t829(i64 %a0, i64 2, i64 %a2, i64 %t825, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t831 = icmp ne i64 %a3, 1
  br i1 %t831, label %then214, label %else215
then214:
  br label %merge216
else215:
  %t832 = call i64 @rt_car(i64 %a1)
  %t833 = call i64 @rt_inexact_p(i64 %t832)
  br label %merge216
merge216:
  %t834 = phi i64 [ 257, %then214 ], [ %t833, %else215 ]
  %t835 = load i64, ptr @"scheme.base:%minmax-fold"
  call void @rt_check_callable(i64 %t835)
  %t836 = and i64 %t835, -8
  %t837 = inttoptr i64 %t836 to ptr
  %t838 = load i64, ptr %t837
  %t839 = inttoptr i64 %t838 to ptr
  %t840 = musttail call fastcc i64 %t839(i64 %t835, i64 4, i64 %a0, i64 %t824, i64 %t830, i64 %t834, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t840
}

define fastcc i64 @"scheme.base:code:%minmax"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t844 = icmp eq i64 %argc, 3
  br i1 %t844, label %argok218, label %arityerr217
arityerr217:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.73)
  unreachable
argok218:
  %t845 = call i64 @rt_inexact_p(i64 %a1)
  %t846 = load i64, ptr @"scheme.base:%minmax-fold"
  call void @rt_check_callable(i64 %t846)
  %t847 = and i64 %t846, -8
  %t848 = inttoptr i64 %t847 to ptr
  %t849 = load i64, ptr %t848
  %t850 = inttoptr i64 %t849 to ptr
  %t851 = musttail call fastcc i64 %t850(i64 %t846, i64 4, i64 %a0, i64 %a2, i64 %a1, i64 %t845, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t851
}

define fastcc i64 @"scheme.base:code_397"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t855 = icmp eq i64 %argc, 2
  br i1 %t855, label %argok220, label %arityerr219
arityerr219:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok220:
  %t856 = or i64 %a0, %a1
  %t857 = and i64 %t856, 7
  %t858 = icmp eq i64 %t857, 0
  br i1 %t858, label %fixfast221, label %fixslow222
fixfast221:
  %t859 = icmp slt i64 %a0, %a1
  %t860 = select i1 %t859, i64 257, i64 1
  br label %fixmerge223
fixslow222:
  %t861 = call i64 @rt_lt(i64 %a0, i64 %a1)
  br label %fixmerge223
fixmerge223:
  %t862 = phi i64 [ %t860, %fixfast221 ], [ %t861, %fixslow222 ]
  %t863 = icmp ne i64 %t862, 1
  br i1 %t863, label %then224, label %else225
then224:
  ret i64 %a1
else225:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:max"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t864 = icmp sge i64 %argc, 1
  br i1 %t864, label %argok227, label %arityerr226
arityerr226:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.75)
  unreachable
argok227:
  %t865 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t865
  %t866 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t866
  %t867 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t867
  %t868 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t868
  %t869 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t869
  %t870 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t870
  %t871 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t871
  %t872 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t872
  %t873 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t874 = ptrtoint ptr @"clo.scheme.base:code_397" to i64
  %t875 = or i64 %t874, 4
  %t876 = load i64, ptr @"scheme.base:%minmax"
  call void @rt_check_callable(i64 %t876)
  %t877 = and i64 %t876, -8
  %t878 = inttoptr i64 %t877 to ptr
  %t879 = load i64, ptr %t878
  %t880 = inttoptr i64 %t879 to ptr
  %t881 = musttail call fastcc i64 %t880(i64 %t876, i64 3, i64 %t875, i64 %a0, i64 %t873, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t881
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmax"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t882 = ptrtoint ptr @"clo.scheme.base:code_397" to i64
  %t883 = or i64 %t882, 4
  %t884 = load i64, ptr @"scheme.base:%minmax"
  call void @rt_check_callable(i64 %t884)
  %t885 = and i64 %t884, -8
  %t886 = inttoptr i64 %t885 to ptr
  %t887 = load i64, ptr %t886
  %t888 = inttoptr i64 %t887 to ptr
  %t889 = musttail call fastcc i64 %t888(i64 %t884, i64 3, i64 %t883, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t889
}

define fastcc i64 @"scheme.base:code_406"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t893 = icmp eq i64 %argc, 2
  br i1 %t893, label %argok229, label %arityerr228
arityerr228:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok229:
  %t894 = or i64 %a1, %a0
  %t895 = and i64 %t894, 7
  %t896 = icmp eq i64 %t895, 0
  br i1 %t896, label %fixfast230, label %fixslow231
fixfast230:
  %t897 = icmp slt i64 %a1, %a0
  %t898 = select i1 %t897, i64 257, i64 1
  br label %fixmerge232
fixslow231:
  %t899 = call i64 @rt_lt(i64 %a1, i64 %a0)
  br label %fixmerge232
fixmerge232:
  %t900 = phi i64 [ %t898, %fixfast230 ], [ %t899, %fixslow231 ]
  %t901 = icmp ne i64 %t900, 1
  br i1 %t901, label %then233, label %else234
then233:
  ret i64 %a1
else234:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:min"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t902 = icmp sge i64 %argc, 1
  br i1 %t902, label %argok236, label %arityerr235
arityerr235:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.77)
  unreachable
argok236:
  %t903 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t903
  %t904 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t904
  %t905 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t905
  %t906 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t906
  %t907 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t907
  %t908 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t908
  %t909 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t909
  %t910 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t910
  %t911 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t912 = ptrtoint ptr @"clo.scheme.base:code_406" to i64
  %t913 = or i64 %t912, 4
  %t914 = load i64, ptr @"scheme.base:%minmax"
  call void @rt_check_callable(i64 %t914)
  %t915 = and i64 %t914, -8
  %t916 = inttoptr i64 %t915 to ptr
  %t917 = load i64, ptr %t916
  %t918 = inttoptr i64 %t917 to ptr
  %t919 = musttail call fastcc i64 %t918(i64 %t914, i64 3, i64 %t913, i64 %a0, i64 %t911, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t919
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmin"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t920 = ptrtoint ptr @"clo.scheme.base:code_406" to i64
  %t921 = or i64 %t920, 4
  %t922 = load i64, ptr @"scheme.base:%minmax"
  call void @rt_check_callable(i64 %t922)
  %t923 = and i64 %t922, -8
  %t924 = inttoptr i64 %t923 to ptr
  %t925 = load i64, ptr %t924
  %t926 = inttoptr i64 %t925 to ptr
  %t927 = musttail call fastcc i64 %t926(i64 %t922, i64 3, i64 %t921, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t927
}

define fastcc i64 @"scheme.base:code:complex?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t931 = icmp eq i64 %argc, 1
  br i1 %t931, label %argok238, label %arityerr237
arityerr237:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.79)
  unreachable
argok238:
  %t932 = call i64 @rt_number_p(i64 %a0)
  ret i64 %t932
}

define fastcc i64 @"scheme.base:code:exact-integer?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t936 = icmp eq i64 %argc, 1
  br i1 %t936, label %argok240, label %arityerr239
arityerr239:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.81)
  unreachable
argok240:
  %t937 = call i64 @rt_exact_p(i64 %a0)
  %t938 = icmp ne i64 %t937, 1
  br i1 %t938, label %then241, label %else242
then241:
  %t939 = call i64 @rt_integer_p(i64 %a0)
  ret i64 %t939
else242:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:rational?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t943 = icmp eq i64 %argc, 1
  br i1 %t943, label %argok244, label %arityerr243
arityerr243:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.83)
  unreachable
argok244:
  %t944 = call i64 @rt_number_p(i64 %a0)
  %t945 = icmp ne i64 %t944, 1
  br i1 %t945, label %then245, label %else246
then245:
  %t946 = call i64 @rt_finite_p(i64 %a0)
  ret i64 %t946
else246:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:positive?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t950 = icmp eq i64 %argc, 1
  br i1 %t950, label %argok248, label %arityerr247
arityerr247:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.85)
  unreachable
argok248:
  %t951 = or i64 0, %a0
  %t952 = and i64 %t951, 7
  %t953 = icmp eq i64 %t952, 0
  br i1 %t953, label %fixfast249, label %fixslow250
fixfast249:
  %t954 = icmp slt i64 0, %a0
  %t955 = select i1 %t954, i64 257, i64 1
  br label %fixmerge251
fixslow250:
  %t956 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge251
fixmerge251:
  %t957 = phi i64 [ %t955, %fixfast249 ], [ %t956, %fixslow250 ]
  ret i64 %t957
}

define fastcc i64 @"scheme.base:code:negative?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t961 = icmp eq i64 %argc, 1
  br i1 %t961, label %argok253, label %arityerr252
arityerr252:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.87)
  unreachable
argok253:
  %t962 = or i64 %a0, 0
  %t963 = and i64 %t962, 7
  %t964 = icmp eq i64 %t963, 0
  br i1 %t964, label %fixfast254, label %fixslow255
fixfast254:
  %t965 = icmp slt i64 %a0, 0
  %t966 = select i1 %t965, i64 257, i64 1
  br label %fixmerge256
fixslow255:
  %t967 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge256
fixmerge256:
  %t968 = phi i64 [ %t966, %fixfast254 ], [ %t967, %fixslow255 ]
  ret i64 %t968
}

define fastcc i64 @"scheme.base:code:even?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t972 = icmp eq i64 %argc, 1
  br i1 %t972, label %argok258, label %arityerr257
arityerr257:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.89)
  unreachable
argok258:
  %t973 = call i64 @rt_remainder(i64 %a0, i64 16)
  %t974 = or i64 0, %t973
  %t975 = and i64 %t974, 7
  %t976 = icmp eq i64 %t975, 0
  br i1 %t976, label %fixfast259, label %fixslow260
fixfast259:
  %t977 = icmp eq i64 0, %t973
  %t978 = select i1 %t977, i64 257, i64 1
  br label %fixmerge261
fixslow260:
  %t979 = call i64 @rt_num_eq(i64 0, i64 %t973)
  br label %fixmerge261
fixmerge261:
  %t980 = phi i64 [ %t978, %fixfast259 ], [ %t979, %fixslow260 ]
  ret i64 %t980
}

define fastcc i64 @"scheme.base:code:odd?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t984 = icmp eq i64 %argc, 1
  br i1 %t984, label %argok263, label %arityerr262
arityerr262:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.91)
  unreachable
argok263:
  %t985 = call i64 @rt_remainder(i64 %a0, i64 16)
  %t986 = or i64 0, %t985
  %t987 = and i64 %t986, 7
  %t988 = icmp eq i64 %t987, 0
  br i1 %t988, label %fixfast264, label %fixslow265
fixfast264:
  %t989 = icmp eq i64 0, %t985
  %t990 = select i1 %t989, i64 257, i64 1
  br label %fixmerge266
fixslow265:
  %t991 = call i64 @rt_num_eq(i64 0, i64 %t985)
  br label %fixmerge266
fixmerge266:
  %t992 = phi i64 [ %t990, %fixfast264 ], [ %t991, %fixslow265 ]
  %t993 = icmp ne i64 %t992, 1
  br i1 %t993, label %then267, label %else268
then267:
  ret i64 1
else268:
  ret i64 257
}

define fastcc i64 @"scheme.base:code:abs"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t997 = icmp eq i64 %argc, 1
  br i1 %t997, label %argok270, label %arityerr269
arityerr269:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.93)
  unreachable
argok270:
  %t998 = or i64 %a0, 0
  %t999 = and i64 %t998, 7
  %t1000 = icmp eq i64 %t999, 0
  br i1 %t1000, label %fixfast271, label %fixslow272
fixfast271:
  %t1001 = icmp slt i64 %a0, 0
  %t1002 = select i1 %t1001, i64 257, i64 1
  br label %fixmerge273
fixslow272:
  %t1003 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge273
fixmerge273:
  %t1004 = phi i64 [ %t1002, %fixfast271 ], [ %t1003, %fixslow272 ]
  %t1005 = icmp ne i64 %t1004, 1
  br i1 %t1005, label %then274, label %else275
then274:
  %t1006 = or i64 0, %a0
  %t1007 = and i64 %t1006, 7
  %t1008 = icmp eq i64 %t1007, 0
  br i1 %t1008, label %fixfast276, label %fixslow277
fixfast276:
  %t1009 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t1010 = extractvalue {i64, i1} %t1009, 0
  %t1011 = extractvalue {i64, i1} %t1009, 1
  br i1 %t1011, label %fixslow277, label %fixmerge278
fixslow277:
  %t1012 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge278
fixmerge278:
  %t1013 = phi i64 [ %t1010, %fixfast276 ], [ %t1012, %fixslow277 ]
  ret i64 %t1013
else275:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:square"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1017 = icmp eq i64 %argc, 1
  br i1 %t1017, label %argok280, label %arityerr279
arityerr279:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.95)
  unreachable
argok280:
  %t1018 = or i64 %a0, %a0
  %t1019 = and i64 %t1018, 7
  %t1020 = icmp eq i64 %t1019, 0
  br i1 %t1020, label %fixfast281, label %fixslow282
fixfast281:
  %t1021 = ashr i64 %a0, 3
  %t1022 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1021, i64 %a0)
  %t1023 = extractvalue {i64, i1} %t1022, 0
  %t1024 = extractvalue {i64, i1} %t1022, 1
  br i1 %t1024, label %fixslow282, label %fixmerge283
fixslow282:
  %t1025 = call i64 @rt_mul(i64 %a0, i64 %a0)
  br label %fixmerge283
fixmerge283:
  %t1026 = phi i64 [ %t1023, %fixfast281 ], [ %t1025, %fixslow282 ]
  ret i64 %t1026
}

define fastcc i64 @"scheme.base:code:%gcd2"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1030 = icmp eq i64 %argc, 2
  br i1 %t1030, label %argok285, label %arityerr284
arityerr284:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.97)
  unreachable
argok285:
  %t1031 = or i64 %a1, 0
  %t1032 = and i64 %t1031, 7
  %t1033 = icmp eq i64 %t1032, 0
  br i1 %t1033, label %fixfast286, label %fixslow287
fixfast286:
  %t1034 = icmp eq i64 %a1, 0
  %t1035 = select i1 %t1034, i64 257, i64 1
  br label %fixmerge288
fixslow287:
  %t1036 = call i64 @rt_num_eq(i64 %a1, i64 0)
  br label %fixmerge288
fixmerge288:
  %t1037 = phi i64 [ %t1035, %fixfast286 ], [ %t1036, %fixslow287 ]
  %t1038 = icmp ne i64 %t1037, 1
  br i1 %t1038, label %then289, label %else290
then289:
  ret i64 %a0
else290:
  %t1039 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  %t1040 = load i64, ptr @"scheme.base:%gcd2"
  call void @rt_check_callable(i64 %t1040)
  %t1041 = and i64 %t1040, -8
  %t1042 = inttoptr i64 %t1041 to ptr
  %t1043 = load i64, ptr %t1042
  %t1044 = inttoptr i64 %t1043 to ptr
  %t1045 = musttail call fastcc i64 %t1044(i64 %t1040, i64 2, i64 %a1, i64 %t1039, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1045
}

define fastcc i64 @"scheme.base:code:%gcd-fold"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1049 = icmp eq i64 %argc, 2
  br i1 %t1049, label %argok292, label %arityerr291
arityerr291:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.99)
  unreachable
argok292:
  %t1050 = call i64 @rt_null_p(i64 %a0)
  %t1051 = icmp ne i64 %t1050, 1
  br i1 %t1051, label %then293, label %else294
then293:
  ret i64 %a1
else294:
  %t1052 = call i64 @rt_cdr(i64 %a0)
  %t1053 = call i64 @rt_car(i64 %a0)
  %t1054 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t1054)
  %t1055 = and i64 %t1054, -8
  %t1056 = inttoptr i64 %t1055 to ptr
  %t1057 = load i64, ptr %t1056
  %t1058 = inttoptr i64 %t1057 to ptr
  %t1059 = call fastcc i64%t1058(i64 %t1054, i64 1, i64 %t1053, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1060 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t1060)
  %t1061 = and i64 %t1060, -8
  %t1062 = inttoptr i64 %t1061 to ptr
  %t1063 = load i64, ptr %t1062
  %t1064 = inttoptr i64 %t1063 to ptr
  %t1065 = call fastcc i64%t1064(i64 %t1060, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1066 = load i64, ptr @"scheme.base:%gcd2"
  call void @rt_check_callable(i64 %t1066)
  %t1067 = and i64 %t1066, -8
  %t1068 = inttoptr i64 %t1067 to ptr
  %t1069 = load i64, ptr %t1068
  %t1070 = inttoptr i64 %t1069 to ptr
  %t1071 = call fastcc i64%t1070(i64 %t1066, i64 2, i64 %t1059, i64 %t1065, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1072 = load i64, ptr @"scheme.base:%gcd-fold"
  call void @rt_check_callable(i64 %t1072)
  %t1073 = and i64 %t1072, -8
  %t1074 = inttoptr i64 %t1073 to ptr
  %t1075 = load i64, ptr %t1074
  %t1076 = inttoptr i64 %t1075 to ptr
  %t1077 = musttail call fastcc i64 %t1076(i64 %t1072, i64 2, i64 %t1052, i64 %t1071, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1077
}

define fastcc i64 @"scheme.base:code:%lcm-fold"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1081 = icmp eq i64 %argc, 2
  br i1 %t1081, label %argok296, label %arityerr295
arityerr295:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.101)
  unreachable
argok296:
  %t1082 = call i64 @rt_null_p(i64 %a0)
  %t1083 = icmp ne i64 %t1082, 1
  br i1 %t1083, label %then297, label %else298
then297:
  ret i64 %a1
else298:
  %t1084 = call i64 @rt_car(i64 %a0)
  %t1085 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t1085)
  %t1086 = and i64 %t1085, -8
  %t1087 = inttoptr i64 %t1086 to ptr
  %t1088 = load i64, ptr %t1087
  %t1089 = inttoptr i64 %t1088 to ptr
  %t1090 = call fastcc i64%t1089(i64 %t1085, i64 1, i64 %t1084, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1091 = or i64 %t1090, 0
  %t1092 = and i64 %t1091, 7
  %t1093 = icmp eq i64 %t1092, 0
  br i1 %t1093, label %fixfast299, label %fixslow300
fixfast299:
  %t1094 = icmp eq i64 %t1090, 0
  %t1095 = select i1 %t1094, i64 257, i64 1
  br label %fixmerge301
fixslow300:
  %t1096 = call i64 @rt_num_eq(i64 %t1090, i64 0)
  br label %fixmerge301
fixmerge301:
  %t1097 = phi i64 [ %t1095, %fixfast299 ], [ %t1096, %fixslow300 ]
  %t1098 = icmp ne i64 %t1097, 1
  br i1 %t1098, label %then302, label %else303
then302:
  ret i64 0
else303:
  %t1099 = call i64 @rt_cdr(i64 %a0)
  %t1100 = or i64 %a1, %t1090
  %t1101 = and i64 %t1100, 7
  %t1102 = icmp eq i64 %t1101, 0
  br i1 %t1102, label %fixfast304, label %fixslow305
fixfast304:
  %t1103 = ashr i64 %a1, 3
  %t1104 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1103, i64 %t1090)
  %t1105 = extractvalue {i64, i1} %t1104, 0
  %t1106 = extractvalue {i64, i1} %t1104, 1
  br i1 %t1106, label %fixslow305, label %fixmerge306
fixslow305:
  %t1107 = call i64 @rt_mul(i64 %a1, i64 %t1090)
  br label %fixmerge306
fixmerge306:
  %t1108 = phi i64 [ %t1105, %fixfast304 ], [ %t1107, %fixslow305 ]
  %t1109 = load i64, ptr @"scheme.base:%gcd2"
  call void @rt_check_callable(i64 %t1109)
  %t1110 = and i64 %t1109, -8
  %t1111 = inttoptr i64 %t1110 to ptr
  %t1112 = load i64, ptr %t1111
  %t1113 = inttoptr i64 %t1112 to ptr
  %t1114 = call fastcc i64%t1113(i64 %t1109, i64 2, i64 %a1, i64 %t1090, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1115 = call i64 @rt_quotient(i64 %t1108, i64 %t1114)
  %t1116 = load i64, ptr @"scheme.base:%lcm-fold"
  call void @rt_check_callable(i64 %t1116)
  %t1117 = and i64 %t1116, -8
  %t1118 = inttoptr i64 %t1117 to ptr
  %t1119 = load i64, ptr %t1118
  %t1120 = inttoptr i64 %t1119 to ptr
  %t1121 = musttail call fastcc i64 %t1120(i64 %t1116, i64 2, i64 %t1099, i64 %t1115, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1121
}

define fastcc i64 @"scheme.base:code:gcd"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1125 = icmp sge i64 %argc, 0
  br i1 %t1125, label %argok308, label %arityerr307
arityerr307:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.103)
  unreachable
argok308:
  %t1126 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1126
  %t1127 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1127
  %t1128 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1128
  %t1129 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1129
  %t1130 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1130
  %t1131 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1131
  %t1132 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1132
  %t1133 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1133
  %t1134 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t1135 = load i64, ptr @"scheme.base:%gcd-fold"
  call void @rt_check_callable(i64 %t1135)
  %t1136 = and i64 %t1135, -8
  %t1137 = inttoptr i64 %t1136 to ptr
  %t1138 = load i64, ptr %t1137
  %t1139 = inttoptr i64 %t1138 to ptr
  %t1140 = musttail call fastcc i64 %t1139(i64 %t1135, i64 2, i64 %t1134, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1140
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cgcd"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1141 = load i64, ptr @"scheme.base:%gcd-fold"
  call void @rt_check_callable(i64 %t1141)
  %t1142 = and i64 %t1141, -8
  %t1143 = inttoptr i64 %t1142 to ptr
  %t1144 = load i64, ptr %t1143
  %t1145 = inttoptr i64 %t1144 to ptr
  %t1146 = musttail call fastcc i64 %t1145(i64 %t1141, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1146
}

define fastcc i64 @"scheme.base:code:lcm"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1150 = icmp sge i64 %argc, 0
  br i1 %t1150, label %argok310, label %arityerr309
arityerr309:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.105)
  unreachable
argok310:
  %t1151 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1151
  %t1152 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1152
  %t1153 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1153
  %t1154 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1154
  %t1155 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1155
  %t1156 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1156
  %t1157 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1157
  %t1158 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1158
  %t1159 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t1160 = load i64, ptr @"scheme.base:%lcm-fold"
  call void @rt_check_callable(i64 %t1160)
  %t1161 = and i64 %t1160, -8
  %t1162 = inttoptr i64 %t1161 to ptr
  %t1163 = load i64, ptr %t1162
  %t1164 = inttoptr i64 %t1163 to ptr
  %t1165 = musttail call fastcc i64 %t1164(i64 %t1160, i64 2, i64 %t1159, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1165
}

define fastcc i64 @"min-entry:$scheme.base$ccode$clcm"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1166 = load i64, ptr @"scheme.base:%lcm-fold"
  call void @rt_check_callable(i64 %t1166)
  %t1167 = and i64 %t1166, -8
  %t1168 = inttoptr i64 %t1167 to ptr
  %t1169 = load i64, ptr %t1168
  %t1170 = inttoptr i64 %t1169 to ptr
  %t1171 = musttail call fastcc i64 %t1170(i64 %t1166, i64 2, i64 2, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1171
}

define fastcc i64 @"scheme.base:code:%expt-exact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1175 = icmp eq i64 %argc, 3
  br i1 %t1175, label %argok312, label %arityerr311
arityerr311:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.107)
  unreachable
argok312:
  %t1176 = or i64 %a1, 0
  %t1177 = and i64 %t1176, 7
  %t1178 = icmp eq i64 %t1177, 0
  br i1 %t1178, label %fixfast313, label %fixslow314
fixfast313:
  %t1179 = icmp eq i64 %a1, 0
  %t1180 = select i1 %t1179, i64 257, i64 1
  br label %fixmerge315
fixslow314:
  %t1181 = call i64 @rt_num_eq(i64 %a1, i64 0)
  br label %fixmerge315
fixmerge315:
  %t1182 = phi i64 [ %t1180, %fixfast313 ], [ %t1181, %fixslow314 ]
  %t1183 = icmp ne i64 %t1182, 1
  br i1 %t1183, label %then316, label %else317
then316:
  ret i64 %a2
else317:
  %t1184 = load i64, ptr @"scheme.base:odd?"
  call void @rt_check_callable(i64 %t1184)
  %t1185 = and i64 %t1184, -8
  %t1186 = inttoptr i64 %t1185 to ptr
  %t1187 = load i64, ptr %t1186
  %t1188 = inttoptr i64 %t1187 to ptr
  %t1189 = call fastcc i64%t1188(i64 %t1184, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1190 = icmp ne i64 %t1189, 1
  br i1 %t1190, label %then318, label %else319
then318:
  %t1191 = or i64 %a2, %a0
  %t1192 = and i64 %t1191, 7
  %t1193 = icmp eq i64 %t1192, 0
  br i1 %t1193, label %fixfast321, label %fixslow322
fixfast321:
  %t1194 = ashr i64 %a2, 3
  %t1195 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1194, i64 %a0)
  %t1196 = extractvalue {i64, i1} %t1195, 0
  %t1197 = extractvalue {i64, i1} %t1195, 1
  br i1 %t1197, label %fixslow322, label %fixmerge323
fixslow322:
  %t1198 = call i64 @rt_mul(i64 %a2, i64 %a0)
  br label %fixmerge323
fixmerge323:
  %t1199 = phi i64 [ %t1196, %fixfast321 ], [ %t1198, %fixslow322 ]
  br label %merge320
else319:
  br label %merge320
merge320:
  %t1200 = phi i64 [ %t1199, %fixmerge323 ], [ %a2, %else319 ]
  %t1201 = call i64 @rt_quotient(i64 %a1, i64 16)
  %t1202 = or i64 %t1201, 0
  %t1203 = and i64 %t1202, 7
  %t1204 = icmp eq i64 %t1203, 0
  br i1 %t1204, label %fixfast324, label %fixslow325
fixfast324:
  %t1205 = icmp eq i64 %t1201, 0
  %t1206 = select i1 %t1205, i64 257, i64 1
  br label %fixmerge326
fixslow325:
  %t1207 = call i64 @rt_num_eq(i64 %t1201, i64 0)
  br label %fixmerge326
fixmerge326:
  %t1208 = phi i64 [ %t1206, %fixfast324 ], [ %t1207, %fixslow325 ]
  %t1209 = icmp ne i64 %t1208, 1
  br i1 %t1209, label %then327, label %else328
then327:
  ret i64 %t1200
else328:
  %t1210 = or i64 %a0, %a0
  %t1211 = and i64 %t1210, 7
  %t1212 = icmp eq i64 %t1211, 0
  br i1 %t1212, label %fixfast329, label %fixslow330
fixfast329:
  %t1213 = ashr i64 %a0, 3
  %t1214 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1213, i64 %a0)
  %t1215 = extractvalue {i64, i1} %t1214, 0
  %t1216 = extractvalue {i64, i1} %t1214, 1
  br i1 %t1216, label %fixslow330, label %fixmerge331
fixslow330:
  %t1217 = call i64 @rt_mul(i64 %a0, i64 %a0)
  br label %fixmerge331
fixmerge331:
  %t1218 = phi i64 [ %t1215, %fixfast329 ], [ %t1217, %fixslow330 ]
  %t1219 = load i64, ptr @"scheme.base:%expt-exact"
  call void @rt_check_callable(i64 %t1219)
  %t1220 = and i64 %t1219, -8
  %t1221 = inttoptr i64 %t1220 to ptr
  %t1222 = load i64, ptr %t1221
  %t1223 = inttoptr i64 %t1222 to ptr
  %t1224 = musttail call fastcc i64 %t1223(i64 %t1219, i64 3, i64 %t1218, i64 %t1201, i64 %t1200, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1224
}

define fastcc i64 @"scheme.base:code:expt"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1228 = icmp eq i64 %argc, 2
  br i1 %t1228, label %argok333, label %arityerr332
arityerr332:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.109)
  unreachable
argok333:
  %t1229 = call i64 @rt_exact_p(i64 %a1)
  %t1230 = icmp ne i64 %t1229, 1
  br i1 %t1230, label %then334, label %else335
then334:
  %t1231 = or i64 %a1, 0
  %t1232 = and i64 %t1231, 7
  %t1233 = icmp eq i64 %t1232, 0
  br i1 %t1233, label %fixfast336, label %fixslow337
fixfast336:
  %t1234 = icmp slt i64 %a1, 0
  %t1235 = select i1 %t1234, i64 257, i64 1
  br label %fixmerge338
fixslow337:
  %t1236 = call i64 @rt_lt(i64 %a1, i64 0)
  br label %fixmerge338
fixmerge338:
  %t1237 = phi i64 [ %t1235, %fixfast336 ], [ %t1236, %fixslow337 ]
  %t1238 = icmp ne i64 %t1237, 1
  br i1 %t1238, label %then339, label %else340
then339:
  %t1239 = call i64 @rt_pow(i64 %a0, i64 %a1)
  ret i64 %t1239
else340:
  %t1240 = call i64 @rt_exact_p(i64 %a0)
  %t1241 = icmp ne i64 %t1240, 1
  br i1 %t1241, label %then341, label %else342
then341:
  %t1242 = load i64, ptr @"scheme.base:%expt-exact"
  call void @rt_check_callable(i64 %t1242)
  %t1243 = and i64 %t1242, -8
  %t1244 = inttoptr i64 %t1243 to ptr
  %t1245 = load i64, ptr %t1244
  %t1246 = inttoptr i64 %t1245 to ptr
  %t1247 = musttail call fastcc i64 %t1246(i64 %t1242, i64 3, i64 %a0, i64 %a1, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1247
else342:
  %t1248 = ptrtoint ptr @.flo.110 to i64
  %t1249 = or i64 %t1248, 7
  %t1250 = load i64, ptr @"scheme.base:%expt-exact"
  call void @rt_check_callable(i64 %t1250)
  %t1251 = and i64 %t1250, -8
  %t1252 = inttoptr i64 %t1251 to ptr
  %t1253 = load i64, ptr %t1252
  %t1254 = inttoptr i64 %t1253 to ptr
  %t1255 = musttail call fastcc i64 %t1254(i64 %t1250, i64 3, i64 %a0, i64 %a1, i64 %t1249, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1255
else335:
  %t1256 = call i64 @rt_pow(i64 %a0, i64 %a1)
  ret i64 %t1256
}

define fastcc i64 @"scheme.base:code:%isqrt-loop"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1260 = icmp eq i64 %argc, 2
  br i1 %t1260, label %argok344, label %arityerr343
arityerr343:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.112)
  unreachable
argok344:
  %t1261 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  %t1262 = or i64 %a1, %t1261
  %t1263 = and i64 %t1262, 7
  %t1264 = icmp eq i64 %t1263, 0
  br i1 %t1264, label %fixfast345, label %fixslow346
fixfast345:
  %t1265 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t1261)
  %t1266 = extractvalue {i64, i1} %t1265, 0
  %t1267 = extractvalue {i64, i1} %t1265, 1
  br i1 %t1267, label %fixslow346, label %fixmerge347
fixslow346:
  %t1268 = call i64 @rt_add(i64 %a1, i64 %t1261)
  br label %fixmerge347
fixmerge347:
  %t1269 = phi i64 [ %t1266, %fixfast345 ], [ %t1268, %fixslow346 ]
  %t1270 = call i64 @rt_quotient(i64 %t1269, i64 16)
  %t1271 = or i64 %t1270, %a1
  %t1272 = and i64 %t1271, 7
  %t1273 = icmp eq i64 %t1272, 0
  br i1 %t1273, label %fixfast348, label %fixslow349
fixfast348:
  %t1274 = icmp slt i64 %t1270, %a1
  %t1275 = select i1 %t1274, i64 257, i64 1
  br label %fixmerge350
fixslow349:
  %t1276 = call i64 @rt_lt(i64 %t1270, i64 %a1)
  br label %fixmerge350
fixmerge350:
  %t1277 = phi i64 [ %t1275, %fixfast348 ], [ %t1276, %fixslow349 ]
  %t1278 = icmp ne i64 %t1277, 1
  br i1 %t1278, label %then351, label %else352
then351:
  %t1279 = load i64, ptr @"scheme.base:%isqrt-loop"
  call void @rt_check_callable(i64 %t1279)
  %t1280 = and i64 %t1279, -8
  %t1281 = inttoptr i64 %t1280 to ptr
  %t1282 = load i64, ptr %t1281
  %t1283 = inttoptr i64 %t1282 to ptr
  %t1284 = musttail call fastcc i64 %t1283(i64 %t1279, i64 2, i64 %a0, i64 %t1270, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1284
else352:
  ret i64 %a1
}

define fastcc i64 @"scheme.base:code:%isqrt"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1288 = icmp eq i64 %argc, 1
  br i1 %t1288, label %argok354, label %arityerr353
arityerr353:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.114)
  unreachable
argok354:
  %t1289 = or i64 %a0, 0
  %t1290 = and i64 %t1289, 7
  %t1291 = icmp eq i64 %t1290, 0
  br i1 %t1291, label %fixfast355, label %fixslow356
fixfast355:
  %t1292 = icmp eq i64 %a0, 0
  %t1293 = select i1 %t1292, i64 257, i64 1
  br label %fixmerge357
fixslow356:
  %t1294 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge357
fixmerge357:
  %t1295 = phi i64 [ %t1293, %fixfast355 ], [ %t1294, %fixslow356 ]
  %t1296 = icmp ne i64 %t1295, 1
  br i1 %t1296, label %then358, label %else359
then358:
  ret i64 0
else359:
  %t1297 = load i64, ptr @"scheme.base:%isqrt-loop"
  call void @rt_check_callable(i64 %t1297)
  %t1298 = and i64 %t1297, -8
  %t1299 = inttoptr i64 %t1298 to ptr
  %t1300 = load i64, ptr %t1299
  %t1301 = inttoptr i64 %t1300 to ptr
  %t1302 = musttail call fastcc i64 %t1301(i64 %t1297, i64 2, i64 %a0, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1302
}

define fastcc i64 @"scheme.base:code:exact-integer-sqrt"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1306 = icmp eq i64 %argc, 1
  br i1 %t1306, label %argok361, label %arityerr360
arityerr360:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.116)
  unreachable
argok361:
  %t1307 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t1307)
  %t1308 = and i64 %t1307, -8
  %t1309 = inttoptr i64 %t1308 to ptr
  %t1310 = load i64, ptr %t1309
  %t1311 = inttoptr i64 %t1310 to ptr
  %t1312 = call fastcc i64%t1311(i64 %t1307, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1313 = icmp ne i64 %t1312, 1
  br i1 %t1313, label %then362, label %else363
then362:
  %t1314 = or i64 0, %a0
  %t1315 = and i64 %t1314, 7
  %t1316 = icmp eq i64 %t1315, 0
  br i1 %t1316, label %fixfast365, label %fixslow366
fixfast365:
  %t1317 = icmp slt i64 0, %a0
  %t1318 = select i1 %t1317, i64 257, i64 1
  br label %fixmerge367
fixslow366:
  %t1319 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge367
fixmerge367:
  %t1320 = phi i64 [ %t1318, %fixfast365 ], [ %t1319, %fixslow366 ]
  %t1321 = icmp ne i64 %t1320, 1
  br i1 %t1321, label %then368, label %else369
then368:
  br label %merge370
else369:
  %t1322 = or i64 %a0, 0
  %t1323 = and i64 %t1322, 7
  %t1324 = icmp eq i64 %t1323, 0
  br i1 %t1324, label %fixfast371, label %fixslow372
fixfast371:
  %t1325 = icmp eq i64 %a0, 0
  %t1326 = select i1 %t1325, i64 257, i64 1
  br label %fixmerge373
fixslow372:
  %t1327 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge373
fixmerge373:
  %t1328 = phi i64 [ %t1326, %fixfast371 ], [ %t1327, %fixslow372 ]
  br label %merge370
merge370:
  %t1329 = phi i64 [ 257, %then368 ], [ %t1328, %fixmerge373 ]
  br label %merge364
else363:
  br label %merge364
merge364:
  %t1330 = phi i64 [ %t1329, %merge370 ], [ 1, %else363 ]
  %t1331 = icmp ne i64 %t1330, 1
  br i1 %t1331, label %then374, label %else375
then374:
  %t1332 = load i64, ptr @"scheme.base:%isqrt"
  call void @rt_check_callable(i64 %t1332)
  %t1333 = and i64 %t1332, -8
  %t1334 = inttoptr i64 %t1333 to ptr
  %t1335 = load i64, ptr %t1334
  %t1336 = inttoptr i64 %t1335 to ptr
  %t1337 = call fastcc i64%t1336(i64 %t1332, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1338 = or i64 %t1337, %t1337
  %t1339 = and i64 %t1338, 7
  %t1340 = icmp eq i64 %t1339, 0
  br i1 %t1340, label %fixfast376, label %fixslow377
fixfast376:
  %t1341 = ashr i64 %t1337, 3
  %t1342 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1341, i64 %t1337)
  %t1343 = extractvalue {i64, i1} %t1342, 0
  %t1344 = extractvalue {i64, i1} %t1342, 1
  br i1 %t1344, label %fixslow377, label %fixmerge378
fixslow377:
  %t1345 = call i64 @rt_mul(i64 %t1337, i64 %t1337)
  br label %fixmerge378
fixmerge378:
  %t1346 = phi i64 [ %t1343, %fixfast376 ], [ %t1345, %fixslow377 ]
  %t1347 = or i64 %a0, %t1346
  %t1348 = and i64 %t1347, 7
  %t1349 = icmp eq i64 %t1348, 0
  br i1 %t1349, label %fixfast379, label %fixslow380
fixfast379:
  %t1350 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t1346)
  %t1351 = extractvalue {i64, i1} %t1350, 0
  %t1352 = extractvalue {i64, i1} %t1350, 1
  br i1 %t1352, label %fixslow380, label %fixmerge381
fixslow380:
  %t1353 = call i64 @rt_sub(i64 %a0, i64 %t1346)
  br label %fixmerge381
fixmerge381:
  %t1354 = phi i64 [ %t1351, %fixfast379 ], [ %t1353, %fixslow380 ]
  %t1355 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t1355)
  %t1356 = and i64 %t1355, -8
  %t1357 = inttoptr i64 %t1356 to ptr
  %t1358 = load i64, ptr %t1357
  %t1359 = inttoptr i64 %t1358 to ptr
  %t1360 = musttail call fastcc i64 %t1359(i64 %t1355, i64 2, i64 %t1337, i64 %t1354, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1360
else375:
  %t1361 = ptrtoint ptr @.str.obj.118 to i64
  %t1362 = or i64 %t1361, 7
  %t1363 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1363)
  %t1364 = and i64 %t1363, -8
  %t1365 = inttoptr i64 %t1364 to ptr
  %t1366 = load i64, ptr %t1365
  %t1367 = inttoptr i64 %t1366 to ptr
  %t1368 = musttail call fastcc i64 %t1367(i64 %t1363, i64 2, i64 %t1362, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1368
}

define fastcc i64 @"scheme.base:code:floor"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1372 = icmp eq i64 %argc, 1
  br i1 %t1372, label %argok383, label %arityerr382
arityerr382:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.120)
  unreachable
argok383:
  %t1373 = call i64 @rt_exact_p(i64 %a0)
  %t1374 = icmp ne i64 %t1373, 1
  br i1 %t1374, label %then384, label %else385
then384:
  ret i64 %a0
else385:
  %t1375 = call i64 @rt_flo_floor(i64 %a0)
  ret i64 %t1375
}

define fastcc i64 @"scheme.base:code:ceiling"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1379 = icmp eq i64 %argc, 1
  br i1 %t1379, label %argok387, label %arityerr386
arityerr386:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.122)
  unreachable
argok387:
  %t1380 = call i64 @rt_exact_p(i64 %a0)
  %t1381 = icmp ne i64 %t1380, 1
  br i1 %t1381, label %then388, label %else389
then388:
  ret i64 %a0
else389:
  %t1382 = call i64 @rt_flo_ceiling(i64 %a0)
  ret i64 %t1382
}

define fastcc i64 @"scheme.base:code:truncate"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1386 = icmp eq i64 %argc, 1
  br i1 %t1386, label %argok391, label %arityerr390
arityerr390:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.124)
  unreachable
argok391:
  %t1387 = call i64 @rt_exact_p(i64 %a0)
  %t1388 = icmp ne i64 %t1387, 1
  br i1 %t1388, label %then392, label %else393
then392:
  ret i64 %a0
else393:
  %t1389 = call i64 @rt_flo_truncate(i64 %a0)
  ret i64 %t1389
}

define fastcc i64 @"scheme.base:code:round"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1393 = icmp eq i64 %argc, 1
  br i1 %t1393, label %argok395, label %arityerr394
arityerr394:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.126)
  unreachable
argok395:
  %t1394 = call i64 @rt_exact_p(i64 %a0)
  %t1395 = icmp ne i64 %t1394, 1
  br i1 %t1395, label %then396, label %else397
then396:
  ret i64 %a0
else397:
  %t1396 = call i64 @rt_flo_round(i64 %a0)
  ret i64 %t1396
}

define fastcc i64 @"scheme.base:code:truncate-quotient"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1400 = icmp eq i64 %argc, 2
  br i1 %t1400, label %argok399, label %arityerr398
arityerr398:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.128)
  unreachable
argok399:
  %t1401 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  ret i64 %t1401
}

define fastcc i64 @"scheme.base:code:truncate-remainder"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1405 = icmp eq i64 %argc, 2
  br i1 %t1405, label %argok401, label %arityerr400
arityerr400:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.130)
  unreachable
argok401:
  %t1406 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  ret i64 %t1406
}

define fastcc i64 @"scheme.base:code:floor-remainder"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1410 = icmp eq i64 %argc, 2
  br i1 %t1410, label %argok403, label %arityerr402
arityerr402:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.132)
  unreachable
argok403:
  %t1411 = call i64 @rt_modulo(i64 %a0, i64 %a1)
  ret i64 %t1411
}

define fastcc i64 @"scheme.base:code:floor-quotient"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1415 = icmp eq i64 %argc, 2
  br i1 %t1415, label %argok405, label %arityerr404
arityerr404:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.134)
  unreachable
argok405:
  %t1416 = call i64 @rt_modulo(i64 %a0, i64 %a1)
  %t1417 = or i64 %a0, %t1416
  %t1418 = and i64 %t1417, 7
  %t1419 = icmp eq i64 %t1418, 0
  br i1 %t1419, label %fixfast406, label %fixslow407
fixfast406:
  %t1420 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t1416)
  %t1421 = extractvalue {i64, i1} %t1420, 0
  %t1422 = extractvalue {i64, i1} %t1420, 1
  br i1 %t1422, label %fixslow407, label %fixmerge408
fixslow407:
  %t1423 = call i64 @rt_sub(i64 %a0, i64 %t1416)
  br label %fixmerge408
fixmerge408:
  %t1424 = phi i64 [ %t1421, %fixfast406 ], [ %t1423, %fixslow407 ]
  %t1425 = call i64 @rt_quotient(i64 %t1424, i64 %a1)
  ret i64 %t1425
}

define fastcc i64 @"scheme.base:code:truncate/"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1429 = icmp eq i64 %argc, 2
  br i1 %t1429, label %argok410, label %arityerr409
arityerr409:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.136)
  unreachable
argok410:
  %t1430 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  %t1431 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  %t1432 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t1432)
  %t1433 = and i64 %t1432, -8
  %t1434 = inttoptr i64 %t1433 to ptr
  %t1435 = load i64, ptr %t1434
  %t1436 = inttoptr i64 %t1435 to ptr
  %t1437 = musttail call fastcc i64 %t1436(i64 %t1432, i64 2, i64 %t1430, i64 %t1431, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1437
}

define fastcc i64 @"scheme.base:code:floor/"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1441 = icmp eq i64 %argc, 2
  br i1 %t1441, label %argok412, label %arityerr411
arityerr411:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.138)
  unreachable
argok412:
  %t1442 = load i64, ptr @"scheme.base:floor-quotient"
  call void @rt_check_callable(i64 %t1442)
  %t1443 = and i64 %t1442, -8
  %t1444 = inttoptr i64 %t1443 to ptr
  %t1445 = load i64, ptr %t1444
  %t1446 = inttoptr i64 %t1445 to ptr
  %t1447 = call fastcc i64%t1446(i64 %t1442, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1448 = call i64 @rt_modulo(i64 %a0, i64 %a1)
  %t1449 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t1449)
  %t1450 = and i64 %t1449, -8
  %t1451 = inttoptr i64 %t1450 to ptr
  %t1452 = load i64, ptr %t1451
  %t1453 = inttoptr i64 %t1452 to ptr
  %t1454 = musttail call fastcc i64 %t1453(i64 %t1449, i64 2, i64 %t1447, i64 %t1448, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1454
}

define fastcc i64 @"scheme.base:code:numerator"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1458 = icmp eq i64 %argc, 1
  br i1 %t1458, label %argok414, label %arityerr413
arityerr413:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.140)
  unreachable
argok414:
  %t1459 = call i64 @rt_integer_p(i64 %a0)
  %t1460 = icmp ne i64 %t1459, 1
  br i1 %t1460, label %then415, label %else416
then415:
  ret i64 %a0
else416:
  %t1461 = ptrtoint ptr @.str.obj.142 to i64
  %t1462 = or i64 %t1461, 7
  %t1463 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1463)
  %t1464 = and i64 %t1463, -8
  %t1465 = inttoptr i64 %t1464 to ptr
  %t1466 = load i64, ptr %t1465
  %t1467 = inttoptr i64 %t1466 to ptr
  %t1468 = musttail call fastcc i64 %t1467(i64 %t1463, i64 2, i64 %t1462, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1468
}

define fastcc i64 @"scheme.base:code:denominator"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1472 = icmp eq i64 %argc, 1
  br i1 %t1472, label %argok418, label %arityerr417
arityerr417:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.144)
  unreachable
argok418:
  %t1473 = call i64 @rt_integer_p(i64 %a0)
  %t1474 = icmp ne i64 %t1473, 1
  br i1 %t1474, label %then419, label %else420
then419:
  %t1475 = call i64 @rt_exact_p(i64 %a0)
  %t1476 = icmp ne i64 %t1475, 1
  br i1 %t1476, label %then421, label %else422
then421:
  ret i64 8
else422:
  %t1477 = ptrtoint ptr @.flo.110 to i64
  %t1478 = or i64 %t1477, 7
  ret i64 %t1478
else420:
  %t1479 = ptrtoint ptr @.str.obj.146 to i64
  %t1480 = or i64 %t1479, 7
  %t1481 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1481)
  %t1482 = and i64 %t1481, -8
  %t1483 = inttoptr i64 %t1482 to ptr
  %t1484 = load i64, ptr %t1483
  %t1485 = inttoptr i64 %t1484 to ptr
  %t1486 = musttail call fastcc i64 %t1485(i64 %t1481, i64 2, i64 %t1480, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1486
}

define fastcc i64 @"scheme.base:code:inexact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1490 = icmp eq i64 %argc, 1
  br i1 %t1490, label %argok424, label %arityerr423
arityerr423:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.148)
  unreachable
argok424:
  %t1491 = call i64 @rt_exact_to_inexact(i64 %a0)
  ret i64 %t1491
}

define fastcc i64 @"scheme.base:code:exact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1495 = icmp eq i64 %argc, 1
  br i1 %t1495, label %argok426, label %arityerr425
arityerr425:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.150)
  unreachable
argok426:
  %t1496 = call i64 @rt_inexact_to_exact(i64 %a0)
  ret i64 %t1496
}

define fastcc i64 @"scheme.base:code:string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1500 = icmp sge i64 %argc, 0
  br i1 %t1500, label %argok428, label %arityerr427
arityerr427:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.152)
  unreachable
argok428:
  %t1501 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1501
  %t1502 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1502
  %t1503 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1503
  %t1504 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1504
  %t1505 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1505
  %t1506 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1506
  %t1507 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1507
  %t1508 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1508
  %t1509 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t1510 = call i64 @rt_list_to_string(i64 %t1509)
  ret i64 %t1510
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1511 = call i64 @rt_list_to_string(i64 2)
  ret i64 %t1511
}

define fastcc i64 @"scheme.base:code:%str-concat"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1515 = icmp eq i64 %argc, 1
  br i1 %t1515, label %argok430, label %arityerr429
arityerr429:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.154)
  unreachable
argok430:
  %t1516 = call i64 @rt_null_p(i64 %a0)
  %t1517 = icmp ne i64 %t1516, 1
  br i1 %t1517, label %then431, label %else432
then431:
  %t1518 = ptrtoint ptr @.str.obj.156 to i64
  %t1519 = or i64 %t1518, 7
  ret i64 %t1519
else432:
  %t1520 = call i64 @rt_car(i64 %a0)
  %t1521 = call i64 @rt_cdr(i64 %a0)
  %t1522 = load i64, ptr @"scheme.base:%str-concat"
  call void @rt_check_callable(i64 %t1522)
  %t1523 = and i64 %t1522, -8
  %t1524 = inttoptr i64 %t1523 to ptr
  %t1525 = load i64, ptr %t1524
  %t1526 = inttoptr i64 %t1525 to ptr
  %t1527 = call fastcc i64%t1526(i64 %t1522, i64 1, i64 %t1521, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1528 = call i64 @rt_string_append(i64 %t1520, i64 %t1527)
  ret i64 %t1528
}

define fastcc i64 @"scheme.base:code:chr-cmp"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1532 = icmp eq i64 %argc, 4
  br i1 %t1532, label %argok434, label %arityerr433
arityerr433:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.158)
  unreachable
argok434:
  %t1533 = call i64 @rt_char_to_integer(i64 %a1)
  %t1534 = call i64 @rt_char_to_integer(i64 %a2)
  call void @rt_check_callable(i64 %a0)
  %t1535 = and i64 %a0, -8
  %t1536 = inttoptr i64 %t1535 to ptr
  %t1537 = load i64, ptr %t1536
  %t1538 = inttoptr i64 %t1537 to ptr
  %t1539 = call fastcc i64%t1538(i64 %a0, i64 2, i64 %t1533, i64 %t1534, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1540 = icmp ne i64 %t1539, 1
  br i1 %t1540, label %then435, label %else436
then435:
  %t1541 = call i64 @rt_null_p(i64 %a3)
  %t1542 = icmp ne i64 %t1541, 1
  br i1 %t1542, label %then437, label %else438
then437:
  ret i64 257
else438:
  %t1543 = call i64 @rt_car(i64 %a3)
  %t1544 = call i64 @rt_cdr(i64 %a3)
  %t1545 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1545)
  %t1546 = and i64 %t1545, -8
  %t1547 = inttoptr i64 %t1546 to ptr
  %t1548 = load i64, ptr %t1547
  %t1549 = inttoptr i64 %t1548 to ptr
  %t1550 = musttail call fastcc i64 %t1549(i64 %t1545, i64 4, i64 %a0, i64 %a2, i64 %t1543, i64 %t1544, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1550
else436:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_535"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1554 = icmp eq i64 %argc, 2
  br i1 %t1554, label %argok440, label %arityerr439
arityerr439:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok440:
  %t1555 = or i64 %a0, %a1
  %t1556 = and i64 %t1555, 7
  %t1557 = icmp eq i64 %t1556, 0
  br i1 %t1557, label %fixfast441, label %fixslow442
fixfast441:
  %t1558 = icmp eq i64 %a0, %a1
  %t1559 = select i1 %t1558, i64 257, i64 1
  br label %fixmerge443
fixslow442:
  %t1560 = call i64 @rt_num_eq(i64 %a0, i64 %a1)
  br label %fixmerge443
fixmerge443:
  %t1561 = phi i64 [ %t1559, %fixfast441 ], [ %t1560, %fixslow442 ]
  ret i64 %t1561
}

define fastcc i64 @"scheme.base:code:char=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1562 = icmp sge i64 %argc, 2
  br i1 %t1562, label %argok445, label %arityerr444
arityerr444:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.160)
  unreachable
argok445:
  %t1563 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1563
  %t1564 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1564
  %t1565 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1565
  %t1566 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1566
  %t1567 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1567
  %t1568 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1568
  %t1569 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1569
  %t1570 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1570
  %t1571 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t1572 = ptrtoint ptr @"clo.scheme.base:code_535" to i64
  %t1573 = or i64 %t1572, 4
  %t1574 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1574)
  %t1575 = and i64 %t1574, -8
  %t1576 = inttoptr i64 %t1575 to ptr
  %t1577 = load i64, ptr %t1576
  %t1578 = inttoptr i64 %t1577 to ptr
  %t1579 = musttail call fastcc i64 %t1578(i64 %t1574, i64 4, i64 %t1573, i64 %a0, i64 %a1, i64 %t1571, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1579
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1580 = ptrtoint ptr @"clo.scheme.base:code_535" to i64
  %t1581 = or i64 %t1580, 4
  %t1582 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1582)
  %t1583 = and i64 %t1582, -8
  %t1584 = inttoptr i64 %t1583 to ptr
  %t1585 = load i64, ptr %t1584
  %t1586 = inttoptr i64 %t1585 to ptr
  %t1587 = musttail call fastcc i64 %t1586(i64 %t1582, i64 4, i64 %t1581, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1587
}

define fastcc i64 @"scheme.base:code_545"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1591 = icmp eq i64 %argc, 2
  br i1 %t1591, label %argok447, label %arityerr446
arityerr446:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok447:
  %t1592 = or i64 %a0, %a1
  %t1593 = and i64 %t1592, 7
  %t1594 = icmp eq i64 %t1593, 0
  br i1 %t1594, label %fixfast448, label %fixslow449
fixfast448:
  %t1595 = icmp slt i64 %a0, %a1
  %t1596 = select i1 %t1595, i64 257, i64 1
  br label %fixmerge450
fixslow449:
  %t1597 = call i64 @rt_lt(i64 %a0, i64 %a1)
  br label %fixmerge450
fixmerge450:
  %t1598 = phi i64 [ %t1596, %fixfast448 ], [ %t1597, %fixslow449 ]
  ret i64 %t1598
}

define fastcc i64 @"scheme.base:code:char<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1599 = icmp sge i64 %argc, 2
  br i1 %t1599, label %argok452, label %arityerr451
arityerr451:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.162)
  unreachable
argok452:
  %t1600 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1600
  %t1601 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1601
  %t1602 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1602
  %t1603 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1603
  %t1604 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1604
  %t1605 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1605
  %t1606 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1606
  %t1607 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1607
  %t1608 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t1609 = ptrtoint ptr @"clo.scheme.base:code_545" to i64
  %t1610 = or i64 %t1609, 4
  %t1611 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1611)
  %t1612 = and i64 %t1611, -8
  %t1613 = inttoptr i64 %t1612 to ptr
  %t1614 = load i64, ptr %t1613
  %t1615 = inttoptr i64 %t1614 to ptr
  %t1616 = musttail call fastcc i64 %t1615(i64 %t1611, i64 4, i64 %t1610, i64 %a0, i64 %a1, i64 %t1608, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1616
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1617 = ptrtoint ptr @"clo.scheme.base:code_545" to i64
  %t1618 = or i64 %t1617, 4
  %t1619 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1619)
  %t1620 = and i64 %t1619, -8
  %t1621 = inttoptr i64 %t1620 to ptr
  %t1622 = load i64, ptr %t1621
  %t1623 = inttoptr i64 %t1622 to ptr
  %t1624 = musttail call fastcc i64 %t1623(i64 %t1619, i64 4, i64 %t1618, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1624
}

define fastcc i64 @"scheme.base:code_555"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1628 = icmp eq i64 %argc, 2
  br i1 %t1628, label %argok454, label %arityerr453
arityerr453:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok454:
  %t1629 = or i64 %a1, %a0
  %t1630 = and i64 %t1629, 7
  %t1631 = icmp eq i64 %t1630, 0
  br i1 %t1631, label %fixfast455, label %fixslow456
fixfast455:
  %t1632 = icmp slt i64 %a1, %a0
  %t1633 = select i1 %t1632, i64 257, i64 1
  br label %fixmerge457
fixslow456:
  %t1634 = call i64 @rt_lt(i64 %a1, i64 %a0)
  br label %fixmerge457
fixmerge457:
  %t1635 = phi i64 [ %t1633, %fixfast455 ], [ %t1634, %fixslow456 ]
  ret i64 %t1635
}

define fastcc i64 @"scheme.base:code:char>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1636 = icmp sge i64 %argc, 2
  br i1 %t1636, label %argok459, label %arityerr458
arityerr458:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.164)
  unreachable
argok459:
  %t1637 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1637
  %t1638 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1638
  %t1639 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1639
  %t1640 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1640
  %t1641 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1641
  %t1642 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1642
  %t1643 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1643
  %t1644 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1644
  %t1645 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t1646 = ptrtoint ptr @"clo.scheme.base:code_555" to i64
  %t1647 = or i64 %t1646, 4
  %t1648 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1648)
  %t1649 = and i64 %t1648, -8
  %t1650 = inttoptr i64 %t1649 to ptr
  %t1651 = load i64, ptr %t1650
  %t1652 = inttoptr i64 %t1651 to ptr
  %t1653 = musttail call fastcc i64 %t1652(i64 %t1648, i64 4, i64 %t1647, i64 %a0, i64 %a1, i64 %t1645, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1653
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1654 = ptrtoint ptr @"clo.scheme.base:code_555" to i64
  %t1655 = or i64 %t1654, 4
  %t1656 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1656)
  %t1657 = and i64 %t1656, -8
  %t1658 = inttoptr i64 %t1657 to ptr
  %t1659 = load i64, ptr %t1658
  %t1660 = inttoptr i64 %t1659 to ptr
  %t1661 = musttail call fastcc i64 %t1660(i64 %t1656, i64 4, i64 %t1655, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1661
}

define fastcc i64 @"scheme.base:code_565"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1665 = icmp eq i64 %argc, 2
  br i1 %t1665, label %argok461, label %arityerr460
arityerr460:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok461:
  %t1666 = or i64 %a0, %a1
  %t1667 = and i64 %t1666, 7
  %t1668 = icmp eq i64 %t1667, 0
  br i1 %t1668, label %fixfast462, label %fixslow463
fixfast462:
  %t1669 = icmp slt i64 %a0, %a1
  %t1670 = select i1 %t1669, i64 257, i64 1
  br label %fixmerge464
fixslow463:
  %t1671 = call i64 @rt_lt(i64 %a0, i64 %a1)
  br label %fixmerge464
fixmerge464:
  %t1672 = phi i64 [ %t1670, %fixfast462 ], [ %t1671, %fixslow463 ]
  %t1673 = icmp ne i64 %t1672, 1
  br i1 %t1673, label %then465, label %else466
then465:
  ret i64 257
else466:
  %t1674 = or i64 %a0, %a1
  %t1675 = and i64 %t1674, 7
  %t1676 = icmp eq i64 %t1675, 0
  br i1 %t1676, label %fixfast467, label %fixslow468
fixfast467:
  %t1677 = icmp eq i64 %a0, %a1
  %t1678 = select i1 %t1677, i64 257, i64 1
  br label %fixmerge469
fixslow468:
  %t1679 = call i64 @rt_num_eq(i64 %a0, i64 %a1)
  br label %fixmerge469
fixmerge469:
  %t1680 = phi i64 [ %t1678, %fixfast467 ], [ %t1679, %fixslow468 ]
  ret i64 %t1680
}

define fastcc i64 @"scheme.base:code:char<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1681 = icmp sge i64 %argc, 2
  br i1 %t1681, label %argok471, label %arityerr470
arityerr470:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.166)
  unreachable
argok471:
  %t1682 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1682
  %t1683 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1683
  %t1684 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1684
  %t1685 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1685
  %t1686 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1686
  %t1687 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1687
  %t1688 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1688
  %t1689 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1689
  %t1690 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t1691 = ptrtoint ptr @"clo.scheme.base:code_565" to i64
  %t1692 = or i64 %t1691, 4
  %t1693 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1693)
  %t1694 = and i64 %t1693, -8
  %t1695 = inttoptr i64 %t1694 to ptr
  %t1696 = load i64, ptr %t1695
  %t1697 = inttoptr i64 %t1696 to ptr
  %t1698 = musttail call fastcc i64 %t1697(i64 %t1693, i64 4, i64 %t1692, i64 %a0, i64 %a1, i64 %t1690, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1698
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1699 = ptrtoint ptr @"clo.scheme.base:code_565" to i64
  %t1700 = or i64 %t1699, 4
  %t1701 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1701)
  %t1702 = and i64 %t1701, -8
  %t1703 = inttoptr i64 %t1702 to ptr
  %t1704 = load i64, ptr %t1703
  %t1705 = inttoptr i64 %t1704 to ptr
  %t1706 = musttail call fastcc i64 %t1705(i64 %t1701, i64 4, i64 %t1700, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1706
}

define fastcc i64 @"scheme.base:code_575"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1710 = icmp eq i64 %argc, 2
  br i1 %t1710, label %argok473, label %arityerr472
arityerr472:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok473:
  %t1711 = or i64 %a1, %a0
  %t1712 = and i64 %t1711, 7
  %t1713 = icmp eq i64 %t1712, 0
  br i1 %t1713, label %fixfast474, label %fixslow475
fixfast474:
  %t1714 = icmp slt i64 %a1, %a0
  %t1715 = select i1 %t1714, i64 257, i64 1
  br label %fixmerge476
fixslow475:
  %t1716 = call i64 @rt_lt(i64 %a1, i64 %a0)
  br label %fixmerge476
fixmerge476:
  %t1717 = phi i64 [ %t1715, %fixfast474 ], [ %t1716, %fixslow475 ]
  %t1718 = icmp ne i64 %t1717, 1
  br i1 %t1718, label %then477, label %else478
then477:
  ret i64 257
else478:
  %t1719 = or i64 %a0, %a1
  %t1720 = and i64 %t1719, 7
  %t1721 = icmp eq i64 %t1720, 0
  br i1 %t1721, label %fixfast479, label %fixslow480
fixfast479:
  %t1722 = icmp eq i64 %a0, %a1
  %t1723 = select i1 %t1722, i64 257, i64 1
  br label %fixmerge481
fixslow480:
  %t1724 = call i64 @rt_num_eq(i64 %a0, i64 %a1)
  br label %fixmerge481
fixmerge481:
  %t1725 = phi i64 [ %t1723, %fixfast479 ], [ %t1724, %fixslow480 ]
  ret i64 %t1725
}

define fastcc i64 @"scheme.base:code:char>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1726 = icmp sge i64 %argc, 2
  br i1 %t1726, label %argok483, label %arityerr482
arityerr482:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.168)
  unreachable
argok483:
  %t1727 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1727
  %t1728 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1728
  %t1729 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1729
  %t1730 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1730
  %t1731 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1731
  %t1732 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1732
  %t1733 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1733
  %t1734 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1734
  %t1735 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t1736 = ptrtoint ptr @"clo.scheme.base:code_575" to i64
  %t1737 = or i64 %t1736, 4
  %t1738 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1738)
  %t1739 = and i64 %t1738, -8
  %t1740 = inttoptr i64 %t1739 to ptr
  %t1741 = load i64, ptr %t1740
  %t1742 = inttoptr i64 %t1741 to ptr
  %t1743 = musttail call fastcc i64 %t1742(i64 %t1738, i64 4, i64 %t1737, i64 %a0, i64 %a1, i64 %t1735, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1743
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1744 = ptrtoint ptr @"clo.scheme.base:code_575" to i64
  %t1745 = or i64 %t1744, 4
  %t1746 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1746)
  %t1747 = and i64 %t1746, -8
  %t1748 = inttoptr i64 %t1747 to ptr
  %t1749 = load i64, ptr %t1748
  %t1750 = inttoptr i64 %t1749 to ptr
  %t1751 = musttail call fastcc i64 %t1750(i64 %t1746, i64 4, i64 %t1745, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1751
}

define fastcc i64 @"scheme.base:code_588"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1755 = icmp eq i64 %argc, 2
  br i1 %t1755, label %argok485, label %arityerr484
arityerr484:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.170)
  unreachable
argok485:
  %t1756 = and i64 %self, -8
  %t1757 = inttoptr i64 %t1756 to ptr
  %t1758 = getelementptr i64, ptr %t1757, i64 1
  %t1759 = load i64, ptr %t1758
  %t1760 = or i64 %a0, %t1759
  %t1761 = and i64 %t1760, 7
  %t1762 = icmp eq i64 %t1761, 0
  br i1 %t1762, label %fixfast486, label %fixslow487
fixfast486:
  %t1763 = icmp slt i64 %a0, %t1759
  %t1764 = select i1 %t1763, i64 257, i64 1
  br label %fixmerge488
fixslow487:
  %t1765 = call i64 @rt_lt(i64 %a0, i64 %t1759)
  br label %fixmerge488
fixmerge488:
  %t1766 = phi i64 [ %t1764, %fixfast486 ], [ %t1765, %fixslow487 ]
  %t1767 = icmp ne i64 %t1766, 1
  br i1 %t1767, label %then489, label %else490
then489:
  ret i64 %a1
else490:
  %t1768 = or i64 %a0, 8
  %t1769 = and i64 %t1768, 7
  %t1770 = icmp eq i64 %t1769, 0
  br i1 %t1770, label %fixfast491, label %fixslow492
fixfast491:
  %t1771 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t1772 = extractvalue {i64, i1} %t1771, 0
  %t1773 = extractvalue {i64, i1} %t1771, 1
  br i1 %t1773, label %fixslow492, label %fixmerge493
fixslow492:
  %t1774 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge493
fixmerge493:
  %t1775 = phi i64 [ %t1772, %fixfast491 ], [ %t1774, %fixslow492 ]
  %t1776 = and i64 %self, -8
  %t1777 = inttoptr i64 %t1776 to ptr
  %t1778 = getelementptr i64, ptr %t1777, i64 3
  %t1779 = load i64, ptr %t1778
  %t1780 = call i64 @rt_string_ref(i64 %t1779, i64 %a0)
  %t1781 = call i64 @rt_cons(i64 %t1780, i64 %a1)
  %t1782 = musttail call fastcc i64 @"scheme.base:code_588"(i64 %self, i64 2, i64 %t1775, i64 %t1781, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1782
}

define fastcc i64 @"scheme.base:code:string->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1783 = icmp sge i64 %argc, 1
  br i1 %t1783, label %argok495, label %arityerr494
arityerr494:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.172)
  unreachable
argok495:
  %t1784 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1784
  %t1785 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1785
  %t1786 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1786
  %t1787 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1787
  %t1788 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1788
  %t1789 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1789
  %t1790 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1790
  %t1791 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1791
  %t1792 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t1793 = call i64 @rt_string_length(i64 %a0)
  %t1794 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t1794)
  %t1795 = and i64 %t1794, -8
  %t1796 = inttoptr i64 %t1795 to ptr
  %t1797 = load i64, ptr %t1796
  %t1798 = inttoptr i64 %t1797 to ptr
  %t1799 = call fastcc i64%t1798(i64 %t1794, i64 1, i64 %t1792, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1800 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t1800)
  %t1801 = and i64 %t1800, -8
  %t1802 = inttoptr i64 %t1801 to ptr
  %t1803 = load i64, ptr %t1802
  %t1804 = inttoptr i64 %t1803 to ptr
  %t1805 = call fastcc i64%t1804(i64 %t1800, i64 2, i64 %t1792, i64 %t1793, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1806 = load i64, ptr @.sym.slot.174
  %t1807 = icmp eq i64 %t1806, 0
  br i1 %t1807, label %intern496, label %interned497
intern496:
  %t1808 = call i64 @rt_intern(ptr @.str.sym.173)
  store i64 %t1808, ptr @.sym.slot.174
  br label %interned497
interned497:
  %t1809 = phi i64 [ %t1806, %argok495 ], [ %t1808, %intern496 ]
  %t1810 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t1810)
  %t1811 = and i64 %t1810, -8
  %t1812 = inttoptr i64 %t1811 to ptr
  %t1813 = load i64, ptr %t1812
  %t1814 = inttoptr i64 %t1813 to ptr
  %t1815 = call fastcc i64%t1814(i64 %t1810, i64 4, i64 %t1809, i64 %t1799, i64 %t1805, i64 %t1793, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1816 = call ptr @rt_alloc_words(i64 4)
  %t1817 = ptrtoint ptr %t1816 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_588" to i64), ptr %t1816
  %t1818 = or i64 %t1817, 4
  %t1819 = getelementptr i64, ptr %t1816, i64 1
  store i64 %t1799, ptr %t1819
  %t1820 = getelementptr i64, ptr %t1816, i64 2
  store i64 %t1818, ptr %t1820
  %t1821 = getelementptr i64, ptr %t1816, i64 3
  store i64 %a0, ptr %t1821
  %t1822 = or i64 %t1805, 8
  %t1823 = and i64 %t1822, 7
  %t1824 = icmp eq i64 %t1823, 0
  br i1 %t1824, label %fixfast498, label %fixslow499
fixfast498:
  %t1825 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1805, i64 8)
  %t1826 = extractvalue {i64, i1} %t1825, 0
  %t1827 = extractvalue {i64, i1} %t1825, 1
  br i1 %t1827, label %fixslow499, label %fixmerge500
fixslow499:
  %t1828 = call i64 @rt_sub(i64 %t1805, i64 8)
  br label %fixmerge500
fixmerge500:
  %t1829 = phi i64 [ %t1826, %fixfast498 ], [ %t1828, %fixslow499 ]
  %t1830 = musttail call fastcc i64 @"scheme.base:code_588"(i64 %t1818, i64 2, i64 %t1829, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1830
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1831 = call i64 @rt_string_length(i64 %a0)
  %t1832 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t1832)
  %t1833 = and i64 %t1832, -8
  %t1834 = inttoptr i64 %t1833 to ptr
  %t1835 = load i64, ptr %t1834
  %t1836 = inttoptr i64 %t1835 to ptr
  %t1837 = call fastcc i64%t1836(i64 %t1832, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1838 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t1838)
  %t1839 = and i64 %t1838, -8
  %t1840 = inttoptr i64 %t1839 to ptr
  %t1841 = load i64, ptr %t1840
  %t1842 = inttoptr i64 %t1841 to ptr
  %t1843 = call fastcc i64%t1842(i64 %t1838, i64 2, i64 2, i64 %t1831, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1844 = load i64, ptr @.sym.slot.174
  %t1845 = icmp eq i64 %t1844, 0
  br i1 %t1845, label %intern501, label %interned502
intern501:
  %t1846 = call i64 @rt_intern(ptr @.str.sym.173)
  store i64 %t1846, ptr @.sym.slot.174
  br label %interned502
interned502:
  %t1847 = phi i64 [ %t1844, %entry ], [ %t1846, %intern501 ]
  %t1848 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t1848)
  %t1849 = and i64 %t1848, -8
  %t1850 = inttoptr i64 %t1849 to ptr
  %t1851 = load i64, ptr %t1850
  %t1852 = inttoptr i64 %t1851 to ptr
  %t1853 = call fastcc i64%t1852(i64 %t1848, i64 4, i64 %t1847, i64 %t1837, i64 %t1843, i64 %t1831, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1854 = call ptr @rt_alloc_words(i64 4)
  %t1855 = ptrtoint ptr %t1854 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_588" to i64), ptr %t1854
  %t1856 = or i64 %t1855, 4
  %t1857 = getelementptr i64, ptr %t1854, i64 1
  store i64 %t1837, ptr %t1857
  %t1858 = getelementptr i64, ptr %t1854, i64 2
  store i64 %t1856, ptr %t1858
  %t1859 = getelementptr i64, ptr %t1854, i64 3
  store i64 %a0, ptr %t1859
  %t1860 = or i64 %t1843, 8
  %t1861 = and i64 %t1860, 7
  %t1862 = icmp eq i64 %t1861, 0
  br i1 %t1862, label %fixfast503, label %fixslow504
fixfast503:
  %t1863 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1843, i64 8)
  %t1864 = extractvalue {i64, i1} %t1863, 0
  %t1865 = extractvalue {i64, i1} %t1863, 1
  br i1 %t1865, label %fixslow504, label %fixmerge505
fixslow504:
  %t1866 = call i64 @rt_sub(i64 %t1843, i64 8)
  br label %fixmerge505
fixmerge505:
  %t1867 = phi i64 [ %t1864, %fixfast503 ], [ %t1866, %fixslow504 ]
  %t1868 = musttail call fastcc i64 @"scheme.base:code_588"(i64 %t1856, i64 2, i64 %t1867, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1868
}

define fastcc i64 @"scheme.base:code:ns-digits"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1872 = icmp eq i64 %argc, 2
  br i1 %t1872, label %argok507, label %arityerr506
arityerr506:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.176)
  unreachable
argok507:
  %t1873 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t1873)
  %t1874 = and i64 %t1873, -8
  %t1875 = inttoptr i64 %t1874 to ptr
  %t1876 = load i64, ptr %t1875
  %t1877 = inttoptr i64 %t1876 to ptr
  %t1878 = musttail call fastcc i64 %t1877(i64 %t1873, i64 3, i64 %a0, i64 80, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1878
}

define fastcc i64 @"scheme.base:code:%ns-digit-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1882 = icmp eq i64 %argc, 1
  br i1 %t1882, label %argok509, label %arityerr508
arityerr508:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.178)
  unreachable
argok509:
  %t1883 = or i64 %a0, 80
  %t1884 = and i64 %t1883, 7
  %t1885 = icmp eq i64 %t1884, 0
  br i1 %t1885, label %fixfast510, label %fixslow511
fixfast510:
  %t1886 = icmp slt i64 %a0, 80
  %t1887 = select i1 %t1886, i64 257, i64 1
  br label %fixmerge512
fixslow511:
  %t1888 = call i64 @rt_lt(i64 %a0, i64 80)
  br label %fixmerge512
fixmerge512:
  %t1889 = phi i64 [ %t1887, %fixfast510 ], [ %t1888, %fixslow511 ]
  %t1890 = icmp ne i64 %t1889, 1
  br i1 %t1890, label %then513, label %else514
then513:
  %t1891 = or i64 384, %a0
  %t1892 = and i64 %t1891, 7
  %t1893 = icmp eq i64 %t1892, 0
  br i1 %t1893, label %fixfast515, label %fixslow516
fixfast515:
  %t1894 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 384, i64 %a0)
  %t1895 = extractvalue {i64, i1} %t1894, 0
  %t1896 = extractvalue {i64, i1} %t1894, 1
  br i1 %t1896, label %fixslow516, label %fixmerge517
fixslow516:
  %t1897 = call i64 @rt_add(i64 384, i64 %a0)
  br label %fixmerge517
fixmerge517:
  %t1898 = phi i64 [ %t1895, %fixfast515 ], [ %t1897, %fixslow516 ]
  %t1899 = call i64 @rt_integer_to_char(i64 %t1898)
  ret i64 %t1899
else514:
  %t1900 = or i64 696, %a0
  %t1901 = and i64 %t1900, 7
  %t1902 = icmp eq i64 %t1901, 0
  br i1 %t1902, label %fixfast518, label %fixslow519
fixfast518:
  %t1903 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 696, i64 %a0)
  %t1904 = extractvalue {i64, i1} %t1903, 0
  %t1905 = extractvalue {i64, i1} %t1903, 1
  br i1 %t1905, label %fixslow519, label %fixmerge520
fixslow519:
  %t1906 = call i64 @rt_add(i64 696, i64 %a0)
  br label %fixmerge520
fixmerge520:
  %t1907 = phi i64 [ %t1904, %fixfast518 ], [ %t1906, %fixslow519 ]
  %t1908 = call i64 @rt_integer_to_char(i64 %t1907)
  ret i64 %t1908
}

define fastcc i64 @"scheme.base:code:ns-digits-radix"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1912 = icmp eq i64 %argc, 3
  br i1 %t1912, label %argok522, label %arityerr521
arityerr521:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.180)
  unreachable
argok522:
  %t1913 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  %t1914 = or i64 0, %t1913
  %t1915 = and i64 %t1914, 7
  %t1916 = icmp eq i64 %t1915, 0
  br i1 %t1916, label %fixfast523, label %fixslow524
fixfast523:
  %t1917 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %t1913)
  %t1918 = extractvalue {i64, i1} %t1917, 0
  %t1919 = extractvalue {i64, i1} %t1917, 1
  br i1 %t1919, label %fixslow524, label %fixmerge525
fixslow524:
  %t1920 = call i64 @rt_sub(i64 0, i64 %t1913)
  br label %fixmerge525
fixmerge525:
  %t1921 = phi i64 [ %t1918, %fixfast523 ], [ %t1920, %fixslow524 ]
  %t1922 = load i64, ptr @"scheme.base:%ns-digit-char"
  call void @rt_check_callable(i64 %t1922)
  %t1923 = and i64 %t1922, -8
  %t1924 = inttoptr i64 %t1923 to ptr
  %t1925 = load i64, ptr %t1924
  %t1926 = inttoptr i64 %t1925 to ptr
  %t1927 = call fastcc i64%t1926(i64 %t1922, i64 1, i64 %t1921, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1928 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  %t1929 = or i64 %t1928, 0
  %t1930 = and i64 %t1929, 7
  %t1931 = icmp eq i64 %t1930, 0
  br i1 %t1931, label %fixfast526, label %fixslow527
fixfast526:
  %t1932 = icmp eq i64 %t1928, 0
  %t1933 = select i1 %t1932, i64 257, i64 1
  br label %fixmerge528
fixslow527:
  %t1934 = call i64 @rt_num_eq(i64 %t1928, i64 0)
  br label %fixmerge528
fixmerge528:
  %t1935 = phi i64 [ %t1933, %fixfast526 ], [ %t1934, %fixslow527 ]
  %t1936 = icmp ne i64 %t1935, 1
  br i1 %t1936, label %then529, label %else530
then529:
  %t1937 = call i64 @rt_cons(i64 %t1927, i64 %a2)
  ret i64 %t1937
else530:
  %t1938 = call i64 @rt_cons(i64 %t1927, i64 %a2)
  %t1939 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t1939)
  %t1940 = and i64 %t1939, -8
  %t1941 = inttoptr i64 %t1940 to ptr
  %t1942 = load i64, ptr %t1941
  %t1943 = inttoptr i64 %t1942 to ptr
  %t1944 = musttail call fastcc i64 %t1943(i64 %t1939, i64 3, i64 %t1928, i64 %a1, i64 %t1938, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1944
}

define fastcc i64 @"scheme.base:code:%radix-ok?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1948 = icmp eq i64 %argc, 1
  br i1 %t1948, label %argok532, label %arityerr531
arityerr531:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.182)
  unreachable
argok532:
  %t1949 = or i64 %a0, 80
  %t1950 = and i64 %t1949, 7
  %t1951 = icmp eq i64 %t1950, 0
  br i1 %t1951, label %fixfast533, label %fixslow534
fixfast533:
  %t1952 = icmp eq i64 %a0, 80
  %t1953 = select i1 %t1952, i64 257, i64 1
  br label %fixmerge535
fixslow534:
  %t1954 = call i64 @rt_num_eq(i64 %a0, i64 80)
  br label %fixmerge535
fixmerge535:
  %t1955 = phi i64 [ %t1953, %fixfast533 ], [ %t1954, %fixslow534 ]
  %t1956 = icmp ne i64 %t1955, 1
  br i1 %t1956, label %then536, label %else537
then536:
  ret i64 257
else537:
  %t1957 = or i64 %a0, 128
  %t1958 = and i64 %t1957, 7
  %t1959 = icmp eq i64 %t1958, 0
  br i1 %t1959, label %fixfast538, label %fixslow539
fixfast538:
  %t1960 = icmp eq i64 %a0, 128
  %t1961 = select i1 %t1960, i64 257, i64 1
  br label %fixmerge540
fixslow539:
  %t1962 = call i64 @rt_num_eq(i64 %a0, i64 128)
  br label %fixmerge540
fixmerge540:
  %t1963 = phi i64 [ %t1961, %fixfast538 ], [ %t1962, %fixslow539 ]
  %t1964 = icmp ne i64 %t1963, 1
  br i1 %t1964, label %then541, label %else542
then541:
  ret i64 257
else542:
  %t1965 = or i64 %a0, 64
  %t1966 = and i64 %t1965, 7
  %t1967 = icmp eq i64 %t1966, 0
  br i1 %t1967, label %fixfast543, label %fixslow544
fixfast543:
  %t1968 = icmp eq i64 %a0, 64
  %t1969 = select i1 %t1968, i64 257, i64 1
  br label %fixmerge545
fixslow544:
  %t1970 = call i64 @rt_num_eq(i64 %a0, i64 64)
  br label %fixmerge545
fixmerge545:
  %t1971 = phi i64 [ %t1969, %fixfast543 ], [ %t1970, %fixslow544 ]
  %t1972 = icmp ne i64 %t1971, 1
  br i1 %t1972, label %then546, label %else547
then546:
  ret i64 257
else547:
  %t1973 = or i64 %a0, 16
  %t1974 = and i64 %t1973, 7
  %t1975 = icmp eq i64 %t1974, 0
  br i1 %t1975, label %fixfast548, label %fixslow549
fixfast548:
  %t1976 = icmp eq i64 %a0, 16
  %t1977 = select i1 %t1976, i64 257, i64 1
  br label %fixmerge550
fixslow549:
  %t1978 = call i64 @rt_num_eq(i64 %a0, i64 16)
  br label %fixmerge550
fixmerge550:
  %t1979 = phi i64 [ %t1977, %fixfast548 ], [ %t1978, %fixslow549 ]
  ret i64 %t1979
}

define fastcc i64 @"scheme.base:code:number->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1983 = icmp sge i64 %argc, 1
  br i1 %t1983, label %argok552, label %arityerr551
arityerr551:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.184)
  unreachable
argok552:
  %t1984 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1984
  %t1985 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1985
  %t1986 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1986
  %t1987 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1987
  %t1988 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1988
  %t1989 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1989
  %t1990 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1990
  %t1991 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1991
  %t1992 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t1993 = call i64 @rt_null_p(i64 %t1992)
  %t1994 = icmp ne i64 %t1993, 1
  br i1 %t1994, label %then553, label %else554
then553:
  br label %merge555
else554:
  %t1995 = call i64 @rt_car(i64 %t1992)
  br label %merge555
merge555:
  %t1996 = phi i64 [ 80, %then553 ], [ %t1995, %else554 ]
  %t1997 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t1997)
  %t1998 = and i64 %t1997, -8
  %t1999 = inttoptr i64 %t1998 to ptr
  %t2000 = load i64, ptr %t1999
  %t2001 = inttoptr i64 %t2000 to ptr
  %t2002 = call fastcc i64%t2001(i64 %t1997, i64 1, i64 %t1996, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2003 = icmp ne i64 %t2002, 1
  br i1 %t2003, label %then556, label %else557
then556:
  %t2004 = call i64 @rt_exact_p(i64 %a0)
  %t2005 = icmp ne i64 %t2004, 1
  br i1 %t2005, label %then558, label %else559
then558:
  %t2006 = or i64 %a0, 0
  %t2007 = and i64 %t2006, 7
  %t2008 = icmp eq i64 %t2007, 0
  br i1 %t2008, label %fixfast560, label %fixslow561
fixfast560:
  %t2009 = icmp eq i64 %a0, 0
  %t2010 = select i1 %t2009, i64 257, i64 1
  br label %fixmerge562
fixslow561:
  %t2011 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge562
fixmerge562:
  %t2012 = phi i64 [ %t2010, %fixfast560 ], [ %t2011, %fixslow561 ]
  %t2013 = icmp ne i64 %t2012, 1
  br i1 %t2013, label %then563, label %else564
then563:
  %t2014 = ptrtoint ptr @.str.obj.186 to i64
  %t2015 = or i64 %t2014, 7
  %t2016 = call i64 @rt_string_copy(i64 %t2015)
  ret i64 %t2016
else564:
  %t2017 = or i64 %a0, 0
  %t2018 = and i64 %t2017, 7
  %t2019 = icmp eq i64 %t2018, 0
  br i1 %t2019, label %fixfast565, label %fixslow566
fixfast565:
  %t2020 = icmp slt i64 %a0, 0
  %t2021 = select i1 %t2020, i64 257, i64 1
  br label %fixmerge567
fixslow566:
  %t2022 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge567
fixmerge567:
  %t2023 = phi i64 [ %t2021, %fixfast565 ], [ %t2022, %fixslow566 ]
  %t2024 = icmp ne i64 %t2023, 1
  br i1 %t2024, label %then568, label %else569
then568:
  %t2025 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2025)
  %t2026 = and i64 %t2025, -8
  %t2027 = inttoptr i64 %t2026 to ptr
  %t2028 = load i64, ptr %t2027
  %t2029 = inttoptr i64 %t2028 to ptr
  %t2030 = call fastcc i64%t2029(i64 %t2025, i64 3, i64 %a0, i64 %t1996, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2031 = call i64 @rt_cons(i64 11529, i64 %t2030)
  %t2032 = call i64 @rt_list_to_string(i64 %t2031)
  ret i64 %t2032
else569:
  %t2033 = or i64 0, %a0
  %t2034 = and i64 %t2033, 7
  %t2035 = icmp eq i64 %t2034, 0
  br i1 %t2035, label %fixfast570, label %fixslow571
fixfast570:
  %t2036 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t2037 = extractvalue {i64, i1} %t2036, 0
  %t2038 = extractvalue {i64, i1} %t2036, 1
  br i1 %t2038, label %fixslow571, label %fixmerge572
fixslow571:
  %t2039 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge572
fixmerge572:
  %t2040 = phi i64 [ %t2037, %fixfast570 ], [ %t2039, %fixslow571 ]
  %t2041 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2041)
  %t2042 = and i64 %t2041, -8
  %t2043 = inttoptr i64 %t2042 to ptr
  %t2044 = load i64, ptr %t2043
  %t2045 = inttoptr i64 %t2044 to ptr
  %t2046 = call fastcc i64%t2045(i64 %t2041, i64 3, i64 %t2040, i64 %t1996, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2047 = call i64 @rt_list_to_string(i64 %t2046)
  ret i64 %t2047
else559:
  %t2048 = or i64 %t1996, 80
  %t2049 = and i64 %t2048, 7
  %t2050 = icmp eq i64 %t2049, 0
  br i1 %t2050, label %fixfast573, label %fixslow574
fixfast573:
  %t2051 = icmp eq i64 %t1996, 80
  %t2052 = select i1 %t2051, i64 257, i64 1
  br label %fixmerge575
fixslow574:
  %t2053 = call i64 @rt_num_eq(i64 %t1996, i64 80)
  br label %fixmerge575
fixmerge575:
  %t2054 = phi i64 [ %t2052, %fixfast573 ], [ %t2053, %fixslow574 ]
  %t2055 = icmp ne i64 %t2054, 1
  br i1 %t2055, label %then576, label %else577
then576:
  %t2056 = call i64 @rt_flonum_to_string(i64 %a0)
  ret i64 %t2056
else577:
  %t2057 = ptrtoint ptr @.str.obj.188 to i64
  %t2058 = or i64 %t2057, 7
  %t2059 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2059)
  %t2060 = and i64 %t2059, -8
  %t2061 = inttoptr i64 %t2060 to ptr
  %t2062 = load i64, ptr %t2061
  %t2063 = inttoptr i64 %t2062 to ptr
  %t2064 = musttail call fastcc i64 %t2063(i64 %t2059, i64 2, i64 %t2058, i64 %t1996, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2064
else557:
  %t2065 = ptrtoint ptr @.str.obj.190 to i64
  %t2066 = or i64 %t2065, 7
  %t2067 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2067)
  %t2068 = and i64 %t2067, -8
  %t2069 = inttoptr i64 %t2068 to ptr
  %t2070 = load i64, ptr %t2069
  %t2071 = inttoptr i64 %t2070 to ptr
  %t2072 = musttail call fastcc i64 %t2071(i64 %t2067, i64 2, i64 %t2066, i64 %t1996, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2072
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cnumber->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2073 = call i64 @rt_null_p(i64 2)
  %t2074 = icmp ne i64 %t2073, 1
  br i1 %t2074, label %then578, label %else579
then578:
  br label %merge580
else579:
  %t2075 = call i64 @rt_car(i64 2)
  br label %merge580
merge580:
  %t2076 = phi i64 [ 80, %then578 ], [ %t2075, %else579 ]
  %t2077 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2077)
  %t2078 = and i64 %t2077, -8
  %t2079 = inttoptr i64 %t2078 to ptr
  %t2080 = load i64, ptr %t2079
  %t2081 = inttoptr i64 %t2080 to ptr
  %t2082 = call fastcc i64%t2081(i64 %t2077, i64 1, i64 %t2076, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2083 = icmp ne i64 %t2082, 1
  br i1 %t2083, label %then581, label %else582
then581:
  %t2084 = call i64 @rt_exact_p(i64 %a0)
  %t2085 = icmp ne i64 %t2084, 1
  br i1 %t2085, label %then583, label %else584
then583:
  %t2086 = or i64 %a0, 0
  %t2087 = and i64 %t2086, 7
  %t2088 = icmp eq i64 %t2087, 0
  br i1 %t2088, label %fixfast585, label %fixslow586
fixfast585:
  %t2089 = icmp eq i64 %a0, 0
  %t2090 = select i1 %t2089, i64 257, i64 1
  br label %fixmerge587
fixslow586:
  %t2091 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge587
fixmerge587:
  %t2092 = phi i64 [ %t2090, %fixfast585 ], [ %t2091, %fixslow586 ]
  %t2093 = icmp ne i64 %t2092, 1
  br i1 %t2093, label %then588, label %else589
then588:
  %t2094 = ptrtoint ptr @.str.obj.186 to i64
  %t2095 = or i64 %t2094, 7
  %t2096 = call i64 @rt_string_copy(i64 %t2095)
  ret i64 %t2096
else589:
  %t2097 = or i64 %a0, 0
  %t2098 = and i64 %t2097, 7
  %t2099 = icmp eq i64 %t2098, 0
  br i1 %t2099, label %fixfast590, label %fixslow591
fixfast590:
  %t2100 = icmp slt i64 %a0, 0
  %t2101 = select i1 %t2100, i64 257, i64 1
  br label %fixmerge592
fixslow591:
  %t2102 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge592
fixmerge592:
  %t2103 = phi i64 [ %t2101, %fixfast590 ], [ %t2102, %fixslow591 ]
  %t2104 = icmp ne i64 %t2103, 1
  br i1 %t2104, label %then593, label %else594
then593:
  %t2105 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2105)
  %t2106 = and i64 %t2105, -8
  %t2107 = inttoptr i64 %t2106 to ptr
  %t2108 = load i64, ptr %t2107
  %t2109 = inttoptr i64 %t2108 to ptr
  %t2110 = call fastcc i64%t2109(i64 %t2105, i64 3, i64 %a0, i64 %t2076, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2111 = call i64 @rt_cons(i64 11529, i64 %t2110)
  %t2112 = call i64 @rt_list_to_string(i64 %t2111)
  ret i64 %t2112
else594:
  %t2113 = or i64 0, %a0
  %t2114 = and i64 %t2113, 7
  %t2115 = icmp eq i64 %t2114, 0
  br i1 %t2115, label %fixfast595, label %fixslow596
fixfast595:
  %t2116 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t2117 = extractvalue {i64, i1} %t2116, 0
  %t2118 = extractvalue {i64, i1} %t2116, 1
  br i1 %t2118, label %fixslow596, label %fixmerge597
fixslow596:
  %t2119 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge597
fixmerge597:
  %t2120 = phi i64 [ %t2117, %fixfast595 ], [ %t2119, %fixslow596 ]
  %t2121 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2121)
  %t2122 = and i64 %t2121, -8
  %t2123 = inttoptr i64 %t2122 to ptr
  %t2124 = load i64, ptr %t2123
  %t2125 = inttoptr i64 %t2124 to ptr
  %t2126 = call fastcc i64%t2125(i64 %t2121, i64 3, i64 %t2120, i64 %t2076, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2127 = call i64 @rt_list_to_string(i64 %t2126)
  ret i64 %t2127
else584:
  %t2128 = or i64 %t2076, 80
  %t2129 = and i64 %t2128, 7
  %t2130 = icmp eq i64 %t2129, 0
  br i1 %t2130, label %fixfast598, label %fixslow599
fixfast598:
  %t2131 = icmp eq i64 %t2076, 80
  %t2132 = select i1 %t2131, i64 257, i64 1
  br label %fixmerge600
fixslow599:
  %t2133 = call i64 @rt_num_eq(i64 %t2076, i64 80)
  br label %fixmerge600
fixmerge600:
  %t2134 = phi i64 [ %t2132, %fixfast598 ], [ %t2133, %fixslow599 ]
  %t2135 = icmp ne i64 %t2134, 1
  br i1 %t2135, label %then601, label %else602
then601:
  %t2136 = call i64 @rt_flonum_to_string(i64 %a0)
  ret i64 %t2136
else602:
  %t2137 = ptrtoint ptr @.str.obj.188 to i64
  %t2138 = or i64 %t2137, 7
  %t2139 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2139)
  %t2140 = and i64 %t2139, -8
  %t2141 = inttoptr i64 %t2140 to ptr
  %t2142 = load i64, ptr %t2141
  %t2143 = inttoptr i64 %t2142 to ptr
  %t2144 = musttail call fastcc i64 %t2143(i64 %t2139, i64 2, i64 %t2138, i64 %t2076, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2144
else582:
  %t2145 = ptrtoint ptr @.str.obj.190 to i64
  %t2146 = or i64 %t2145, 7
  %t2147 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2147)
  %t2148 = and i64 %t2147, -8
  %t2149 = inttoptr i64 %t2148 to ptr
  %t2150 = load i64, ptr %t2149
  %t2151 = inttoptr i64 %t2150 to ptr
  %t2152 = musttail call fastcc i64 %t2151(i64 %t2147, i64 2, i64 %t2146, i64 %t2076, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2152
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cnumber->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2153 = icmp ne i64 1, 1
  br i1 %t2153, label %then603, label %else604
then603:
  br label %merge605
else604:
  br label %merge605
merge605:
  %t2154 = phi i64 [ 80, %then603 ], [ %a1, %else604 ]
  %t2155 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2155)
  %t2156 = and i64 %t2155, -8
  %t2157 = inttoptr i64 %t2156 to ptr
  %t2158 = load i64, ptr %t2157
  %t2159 = inttoptr i64 %t2158 to ptr
  %t2160 = call fastcc i64%t2159(i64 %t2155, i64 1, i64 %t2154, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2161 = icmp ne i64 %t2160, 1
  br i1 %t2161, label %then606, label %else607
then606:
  %t2162 = call i64 @rt_exact_p(i64 %a0)
  %t2163 = icmp ne i64 %t2162, 1
  br i1 %t2163, label %then608, label %else609
then608:
  %t2164 = or i64 %a0, 0
  %t2165 = and i64 %t2164, 7
  %t2166 = icmp eq i64 %t2165, 0
  br i1 %t2166, label %fixfast610, label %fixslow611
fixfast610:
  %t2167 = icmp eq i64 %a0, 0
  %t2168 = select i1 %t2167, i64 257, i64 1
  br label %fixmerge612
fixslow611:
  %t2169 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge612
fixmerge612:
  %t2170 = phi i64 [ %t2168, %fixfast610 ], [ %t2169, %fixslow611 ]
  %t2171 = icmp ne i64 %t2170, 1
  br i1 %t2171, label %then613, label %else614
then613:
  %t2172 = ptrtoint ptr @.str.obj.186 to i64
  %t2173 = or i64 %t2172, 7
  %t2174 = call i64 @rt_string_copy(i64 %t2173)
  ret i64 %t2174
else614:
  %t2175 = or i64 %a0, 0
  %t2176 = and i64 %t2175, 7
  %t2177 = icmp eq i64 %t2176, 0
  br i1 %t2177, label %fixfast615, label %fixslow616
fixfast615:
  %t2178 = icmp slt i64 %a0, 0
  %t2179 = select i1 %t2178, i64 257, i64 1
  br label %fixmerge617
fixslow616:
  %t2180 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge617
fixmerge617:
  %t2181 = phi i64 [ %t2179, %fixfast615 ], [ %t2180, %fixslow616 ]
  %t2182 = icmp ne i64 %t2181, 1
  br i1 %t2182, label %then618, label %else619
then618:
  %t2183 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2183)
  %t2184 = and i64 %t2183, -8
  %t2185 = inttoptr i64 %t2184 to ptr
  %t2186 = load i64, ptr %t2185
  %t2187 = inttoptr i64 %t2186 to ptr
  %t2188 = call fastcc i64%t2187(i64 %t2183, i64 3, i64 %a0, i64 %t2154, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2189 = call i64 @rt_cons(i64 11529, i64 %t2188)
  %t2190 = call i64 @rt_list_to_string(i64 %t2189)
  ret i64 %t2190
else619:
  %t2191 = or i64 0, %a0
  %t2192 = and i64 %t2191, 7
  %t2193 = icmp eq i64 %t2192, 0
  br i1 %t2193, label %fixfast620, label %fixslow621
fixfast620:
  %t2194 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t2195 = extractvalue {i64, i1} %t2194, 0
  %t2196 = extractvalue {i64, i1} %t2194, 1
  br i1 %t2196, label %fixslow621, label %fixmerge622
fixslow621:
  %t2197 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge622
fixmerge622:
  %t2198 = phi i64 [ %t2195, %fixfast620 ], [ %t2197, %fixslow621 ]
  %t2199 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2199)
  %t2200 = and i64 %t2199, -8
  %t2201 = inttoptr i64 %t2200 to ptr
  %t2202 = load i64, ptr %t2201
  %t2203 = inttoptr i64 %t2202 to ptr
  %t2204 = call fastcc i64%t2203(i64 %t2199, i64 3, i64 %t2198, i64 %t2154, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2205 = call i64 @rt_list_to_string(i64 %t2204)
  ret i64 %t2205
else609:
  %t2206 = or i64 %t2154, 80
  %t2207 = and i64 %t2206, 7
  %t2208 = icmp eq i64 %t2207, 0
  br i1 %t2208, label %fixfast623, label %fixslow624
fixfast623:
  %t2209 = icmp eq i64 %t2154, 80
  %t2210 = select i1 %t2209, i64 257, i64 1
  br label %fixmerge625
fixslow624:
  %t2211 = call i64 @rt_num_eq(i64 %t2154, i64 80)
  br label %fixmerge625
fixmerge625:
  %t2212 = phi i64 [ %t2210, %fixfast623 ], [ %t2211, %fixslow624 ]
  %t2213 = icmp ne i64 %t2212, 1
  br i1 %t2213, label %then626, label %else627
then626:
  %t2214 = call i64 @rt_flonum_to_string(i64 %a0)
  ret i64 %t2214
else627:
  %t2215 = ptrtoint ptr @.str.obj.188 to i64
  %t2216 = or i64 %t2215, 7
  %t2217 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2217)
  %t2218 = and i64 %t2217, -8
  %t2219 = inttoptr i64 %t2218 to ptr
  %t2220 = load i64, ptr %t2219
  %t2221 = inttoptr i64 %t2220 to ptr
  %t2222 = musttail call fastcc i64 %t2221(i64 %t2217, i64 2, i64 %t2216, i64 %t2154, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2222
else607:
  %t2223 = ptrtoint ptr @.str.obj.190 to i64
  %t2224 = or i64 %t2223, 7
  %t2225 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2225)
  %t2226 = and i64 %t2225, -8
  %t2227 = inttoptr i64 %t2226 to ptr
  %t2228 = load i64, ptr %t2227
  %t2229 = inttoptr i64 %t2228 to ptr
  %t2230 = musttail call fastcc i64 %t2229(i64 %t2225, i64 2, i64 %t2224, i64 %t2154, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2230
}

define fastcc i64 @"scheme.base:code:string->number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2234 = icmp sge i64 %argc, 1
  br i1 %t2234, label %argok629, label %arityerr628
arityerr628:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.192)
  unreachable
argok629:
  %t2235 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2235
  %t2236 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2236
  %t2237 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2237
  %t2238 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2238
  %t2239 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2239
  %t2240 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2240
  %t2241 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2241
  %t2242 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2242
  %t2243 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t2244 = call i64 @rt_null_p(i64 %t2243)
  %t2245 = icmp ne i64 %t2244, 1
  br i1 %t2245, label %then630, label %else631
then630:
  br label %merge632
else631:
  %t2246 = call i64 @rt_car(i64 %t2243)
  br label %merge632
merge632:
  %t2247 = phi i64 [ 80, %then630 ], [ %t2246, %else631 ]
  %t2248 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2248)
  %t2249 = and i64 %t2248, -8
  %t2250 = inttoptr i64 %t2249 to ptr
  %t2251 = load i64, ptr %t2250
  %t2252 = inttoptr i64 %t2251 to ptr
  %t2253 = call fastcc i64%t2252(i64 %t2248, i64 1, i64 %t2247, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2254 = icmp ne i64 %t2253, 1
  br i1 %t2254, label %then633, label %else634
then633:
  %t2255 = load i64, ptr @"emit.internal:rd-number"
  %t2256 = call fastcc i64 @"emit.internal:code:rd-number"(i64 %t2255, i64 2, i64 %a0, i64 %t2247, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2257 = call i64 @rt_symbol_p(i64 %t2256)
  %t2258 = icmp ne i64 %t2257, 1
  br i1 %t2258, label %then635, label %else636
then635:
  ret i64 1
else636:
  ret i64 %t2256
else634:
  %t2259 = ptrtoint ptr @.str.obj.194 to i64
  %t2260 = or i64 %t2259, 7
  %t2261 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2261)
  %t2262 = and i64 %t2261, -8
  %t2263 = inttoptr i64 %t2262 to ptr
  %t2264 = load i64, ptr %t2263
  %t2265 = inttoptr i64 %t2264 to ptr
  %t2266 = musttail call fastcc i64 %t2265(i64 %t2261, i64 2, i64 %t2260, i64 %t2247, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2266
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2267 = call i64 @rt_null_p(i64 2)
  %t2268 = icmp ne i64 %t2267, 1
  br i1 %t2268, label %then637, label %else638
then637:
  br label %merge639
else638:
  %t2269 = call i64 @rt_car(i64 2)
  br label %merge639
merge639:
  %t2270 = phi i64 [ 80, %then637 ], [ %t2269, %else638 ]
  %t2271 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2271)
  %t2272 = and i64 %t2271, -8
  %t2273 = inttoptr i64 %t2272 to ptr
  %t2274 = load i64, ptr %t2273
  %t2275 = inttoptr i64 %t2274 to ptr
  %t2276 = call fastcc i64%t2275(i64 %t2271, i64 1, i64 %t2270, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2277 = icmp ne i64 %t2276, 1
  br i1 %t2277, label %then640, label %else641
then640:
  %t2278 = load i64, ptr @"emit.internal:rd-number"
  %t2279 = call fastcc i64 @"emit.internal:code:rd-number"(i64 %t2278, i64 2, i64 %a0, i64 %t2270, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2280 = call i64 @rt_symbol_p(i64 %t2279)
  %t2281 = icmp ne i64 %t2280, 1
  br i1 %t2281, label %then642, label %else643
then642:
  ret i64 1
else643:
  ret i64 %t2279
else641:
  %t2282 = ptrtoint ptr @.str.obj.194 to i64
  %t2283 = or i64 %t2282, 7
  %t2284 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2284)
  %t2285 = and i64 %t2284, -8
  %t2286 = inttoptr i64 %t2285 to ptr
  %t2287 = load i64, ptr %t2286
  %t2288 = inttoptr i64 %t2287 to ptr
  %t2289 = musttail call fastcc i64 %t2288(i64 %t2284, i64 2, i64 %t2283, i64 %t2270, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2289
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cstring->number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2290 = icmp ne i64 1, 1
  br i1 %t2290, label %then644, label %else645
then644:
  br label %merge646
else645:
  br label %merge646
merge646:
  %t2291 = phi i64 [ 80, %then644 ], [ %a1, %else645 ]
  %t2292 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2292)
  %t2293 = and i64 %t2292, -8
  %t2294 = inttoptr i64 %t2293 to ptr
  %t2295 = load i64, ptr %t2294
  %t2296 = inttoptr i64 %t2295 to ptr
  %t2297 = call fastcc i64%t2296(i64 %t2292, i64 1, i64 %t2291, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2298 = icmp ne i64 %t2297, 1
  br i1 %t2298, label %then647, label %else648
then647:
  %t2299 = load i64, ptr @"emit.internal:rd-number"
  %t2300 = call fastcc i64 @"emit.internal:code:rd-number"(i64 %t2299, i64 2, i64 %a0, i64 %t2291, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2301 = call i64 @rt_symbol_p(i64 %t2300)
  %t2302 = icmp ne i64 %t2301, 1
  br i1 %t2302, label %then649, label %else650
then649:
  ret i64 1
else650:
  ret i64 %t2300
else648:
  %t2303 = ptrtoint ptr @.str.obj.194 to i64
  %t2304 = or i64 %t2303, 7
  %t2305 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2305)
  %t2306 = and i64 %t2305, -8
  %t2307 = inttoptr i64 %t2306 to ptr
  %t2308 = load i64, ptr %t2307
  %t2309 = inttoptr i64 %t2308 to ptr
  %t2310 = musttail call fastcc i64 %t2309(i64 %t2305, i64 2, i64 %t2304, i64 %t2291, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2310
}

define fastcc i64 @"scheme.base:code:%raise-kinded"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2314 = icmp eq i64 %argc, 3
  br i1 %t2314, label %argok652, label %arityerr651
arityerr651:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.196)
  unreachable
argok652:
  %t2315 = call i64 @rt_string_p(i64 %a1)
  %t2316 = icmp ne i64 %t2315, 1
  br i1 %t2316, label %then653, label %else654
then653:
  %t2317 = call i64 @rt_make_error_object_kind(i64 %a1, i64 %a2, i64 %a0)
  %t2318 = load i64, ptr @"scheme.base:raise"
  call void @rt_check_callable(i64 %t2318)
  %t2319 = and i64 %t2318, -8
  %t2320 = inttoptr i64 %t2319 to ptr
  %t2321 = load i64, ptr %t2320
  %t2322 = inttoptr i64 %t2321 to ptr
  %t2323 = musttail call fastcc i64 %t2322(i64 %t2318, i64 1, i64 %t2317, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2323
else654:
  %t2324 = call i64 @rt_symbol_to_string(i64 %a1)
  %t2325 = ptrtoint ptr @.str.obj.198 to i64
  %t2326 = or i64 %t2325, 7
  %t2327 = call i64 @rt_car(i64 %a2)
  %t2328 = call i64 @rt_string_append(i64 %t2326, i64 %t2327)
  %t2329 = call i64 @rt_string_append(i64 %t2324, i64 %t2328)
  %t2330 = call i64 @rt_cdr(i64 %a2)
  %t2331 = call i64 @rt_make_error_object_kind(i64 %t2329, i64 %t2330, i64 %a0)
  %t2332 = load i64, ptr @"scheme.base:raise"
  call void @rt_check_callable(i64 %t2332)
  %t2333 = and i64 %t2332, -8
  %t2334 = inttoptr i64 %t2333 to ptr
  %t2335 = load i64, ptr %t2334
  %t2336 = inttoptr i64 %t2335 to ptr
  %t2337 = musttail call fastcc i64 %t2336(i64 %t2332, i64 1, i64 %t2331, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2337
}

define fastcc i64 @"scheme.base:code:error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2341 = icmp sge i64 %argc, 1
  br i1 %t2341, label %argok656, label %arityerr655
arityerr655:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.200)
  unreachable
argok656:
  %t2342 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2342
  %t2343 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2343
  %t2344 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2344
  %t2345 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2345
  %t2346 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2346
  %t2347 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2347
  %t2348 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2348
  %t2349 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2349
  %t2350 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t2351 = load i64, ptr @.sym.slot.202
  %t2352 = icmp eq i64 %t2351, 0
  br i1 %t2352, label %intern657, label %interned658
intern657:
  %t2353 = call i64 @rt_intern(ptr @.str.sym.201)
  store i64 %t2353, ptr @.sym.slot.202
  br label %interned658
interned658:
  %t2354 = phi i64 [ %t2351, %argok656 ], [ %t2353, %intern657 ]
  %t2355 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2355)
  %t2356 = and i64 %t2355, -8
  %t2357 = inttoptr i64 %t2356 to ptr
  %t2358 = load i64, ptr %t2357
  %t2359 = inttoptr i64 %t2358 to ptr
  %t2360 = musttail call fastcc i64 %t2359(i64 %t2355, i64 3, i64 %t2354, i64 %a0, i64 %t2350, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2360
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cerror"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2361 = load i64, ptr @.sym.slot.202
  %t2362 = icmp eq i64 %t2361, 0
  br i1 %t2362, label %intern659, label %interned660
intern659:
  %t2363 = call i64 @rt_intern(ptr @.str.sym.201)
  store i64 %t2363, ptr @.sym.slot.202
  br label %interned660
interned660:
  %t2364 = phi i64 [ %t2361, %entry ], [ %t2363, %intern659 ]
  %t2365 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2365)
  %t2366 = and i64 %t2365, -8
  %t2367 = inttoptr i64 %t2366 to ptr
  %t2368 = load i64, ptr %t2367
  %t2369 = inttoptr i64 %t2368 to ptr
  %t2370 = musttail call fastcc i64 %t2369(i64 %t2365, i64 3, i64 %t2364, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2370
}

define fastcc i64 @"scheme.base:code:%read-error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2374 = icmp sge i64 %argc, 1
  br i1 %t2374, label %argok662, label %arityerr661
arityerr661:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.204)
  unreachable
argok662:
  %t2375 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2375
  %t2376 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2376
  %t2377 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2377
  %t2378 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2378
  %t2379 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2379
  %t2380 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2380
  %t2381 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2381
  %t2382 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2382
  %t2383 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t2384 = load i64, ptr @.sym.slot.206
  %t2385 = icmp eq i64 %t2384, 0
  br i1 %t2385, label %intern663, label %interned664
intern663:
  %t2386 = call i64 @rt_intern(ptr @.str.sym.205)
  store i64 %t2386, ptr @.sym.slot.206
  br label %interned664
interned664:
  %t2387 = phi i64 [ %t2384, %argok662 ], [ %t2386, %intern663 ]
  %t2388 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2388)
  %t2389 = and i64 %t2388, -8
  %t2390 = inttoptr i64 %t2389 to ptr
  %t2391 = load i64, ptr %t2390
  %t2392 = inttoptr i64 %t2391 to ptr
  %t2393 = musttail call fastcc i64 %t2392(i64 %t2388, i64 3, i64 %t2387, i64 %a0, i64 %t2383, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2393
}

define fastcc i64 @"min-entry:$scheme.base$ccode$c%read-error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2394 = load i64, ptr @.sym.slot.206
  %t2395 = icmp eq i64 %t2394, 0
  br i1 %t2395, label %intern665, label %interned666
intern665:
  %t2396 = call i64 @rt_intern(ptr @.str.sym.205)
  store i64 %t2396, ptr @.sym.slot.206
  br label %interned666
interned666:
  %t2397 = phi i64 [ %t2394, %entry ], [ %t2396, %intern665 ]
  %t2398 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2398)
  %t2399 = and i64 %t2398, -8
  %t2400 = inttoptr i64 %t2399 to ptr
  %t2401 = load i64, ptr %t2400
  %t2402 = inttoptr i64 %t2401 to ptr
  %t2403 = musttail call fastcc i64 %t2402(i64 %t2398, i64 3, i64 %t2397, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2403
}

define fastcc i64 @"scheme.base:code_640"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2407 = icmp eq i64 %argc, 0
  br i1 %t2407, label %argok668, label %arityerr667
arityerr667:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok668:
  %t2408 = call i64 @rt_trap_object()
  %t2409 = load i64, ptr @"scheme.base:raise"
  call void @rt_check_callable(i64 %t2409)
  %t2410 = and i64 %t2409, -8
  %t2411 = inttoptr i64 %t2410 to ptr
  %t2412 = load i64, ptr %t2411
  %t2413 = inttoptr i64 %t2412 to ptr
  %t2414 = musttail call fastcc i64 %t2413(i64 %t2409, i64 1, i64 %t2408, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2414
}

define fastcc i64 @"scheme.base:code_649"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2419 = icmp sge i64 %argc, 0
  br i1 %t2419, label %argok670, label %arityerr669
arityerr669:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok670:
  %t2420 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2420
  %t2421 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2421
  %t2422 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2422
  %t2423 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2423
  %t2424 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2424
  %t2425 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2425
  %t2426 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2426
  %t2427 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2427
  %t2428 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t2429 = and i64 %self, -8
  %t2430 = inttoptr i64 %t2429 to ptr
  %t2431 = getelementptr i64, ptr %t2430, i64 1
  %t2432 = load i64, ptr %t2431
  %t2433 = call i64 @rt_escape_live_p(i64 %t2432)
  %t2434 = icmp ne i64 %t2433, 1
  br i1 %t2434, label %then671, label %else672
then671:
  %t2435 = and i64 %self, -8
  %t2436 = inttoptr i64 %t2435 to ptr
  %t2437 = getelementptr i64, ptr %t2436, i64 2
  %t2438 = load i64, ptr %t2437
  %t2439 = load i64, ptr @"emit.internal:%unwind-to"
  %t2440 = call fastcc i64 @"emit.internal:code:%unwind-to"(i64 %t2439, i64 1, i64 %t2438, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2441 = and i64 %self, -8
  %t2442 = inttoptr i64 %t2441 to ptr
  %t2443 = getelementptr i64, ptr %t2442, i64 1
  %t2444 = load i64, ptr %t2443
  %t2445 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t2445)
  %t2446 = and i64 %t2445, -8
  %t2447 = inttoptr i64 %t2446 to ptr
  %t2448 = load i64, ptr %t2447
  %t2449 = inttoptr i64 %t2448 to ptr
  %t2450 = call i64 @rt_list_length(i64 %t2428)
  %t2451 = add i64 0, %t2450
  %t2452 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t2428, i64 8)
  %t2464 = getelementptr i64, ptr %t2452, i64 0
  %t2456 = load i64, ptr %t2464
  %t2465 = getelementptr i64, ptr %t2452, i64 1
  %t2457 = load i64, ptr %t2465
  %t2466 = getelementptr i64, ptr %t2452, i64 2
  %t2458 = load i64, ptr %t2466
  %t2467 = getelementptr i64, ptr %t2452, i64 3
  %t2459 = load i64, ptr %t2467
  %t2468 = getelementptr i64, ptr %t2452, i64 4
  %t2460 = load i64, ptr %t2468
  %t2469 = getelementptr i64, ptr %t2452, i64 5
  %t2461 = load i64, ptr %t2469
  %t2470 = getelementptr i64, ptr %t2452, i64 6
  %t2462 = load i64, ptr %t2470
  %t2471 = getelementptr i64, ptr %t2452, i64 7
  %t2463 = load i64, ptr %t2471
  %t2453 = icmp sgt i64 %t2451, 8
  %t2454 = getelementptr i64, ptr %t2452, i64 8
  %t2455 = select i1 %t2453, ptr %t2454, ptr null
  %t2472 = call fastcc i64%t2449(i64 %t2445, i64 %t2451, i64 %t2456, i64 %t2457, i64 %t2458, i64 %t2459, i64 %t2460, i64 %t2461, i64 %t2462, i64 %t2463, ptr %t2455)
  %t2473 = call i64 @rt_escape_to(i64 %t2444, i64 %t2472)
  br label %merge673
else672:
  br label %merge673
merge673:
  %t2474 = phi i64 [ %t2473, %then671 ], [ 1, %else672 ]
  %t2475 = load i64, ptr @.sym.slot.208
  %t2476 = icmp eq i64 %t2475, 0
  br i1 %t2476, label %intern674, label %interned675
intern674:
  %t2477 = call i64 @rt_intern(ptr @.str.sym.207)
  store i64 %t2477, ptr @.sym.slot.208
  br label %interned675
interned675:
  %t2478 = phi i64 [ %t2475, %merge673 ], [ %t2477, %intern674 ]
  %t2479 = ptrtoint ptr @.str.obj.210 to i64
  %t2480 = or i64 %t2479, 7
  %t2481 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2481)
  %t2482 = and i64 %t2481, -8
  %t2483 = inttoptr i64 %t2482 to ptr
  %t2484 = load i64, ptr %t2483
  %t2485 = inttoptr i64 %t2484 to ptr
  %t2486 = musttail call fastcc i64 %t2485(i64 %t2481, i64 2, i64 %t2478, i64 %t2480, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2486
}

define fastcc i64 @"min-entry:$scheme.base$ccode_649"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2487 = and i64 %self, -8
  %t2488 = inttoptr i64 %t2487 to ptr
  %t2489 = getelementptr i64, ptr %t2488, i64 1
  %t2490 = load i64, ptr %t2489
  %t2491 = call i64 @rt_escape_live_p(i64 %t2490)
  %t2492 = icmp ne i64 %t2491, 1
  br i1 %t2492, label %then676, label %else677
then676:
  %t2493 = and i64 %self, -8
  %t2494 = inttoptr i64 %t2493 to ptr
  %t2495 = getelementptr i64, ptr %t2494, i64 2
  %t2496 = load i64, ptr %t2495
  %t2497 = load i64, ptr @"emit.internal:%unwind-to"
  %t2498 = call fastcc i64 @"emit.internal:code:%unwind-to"(i64 %t2497, i64 1, i64 %t2496, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2499 = and i64 %self, -8
  %t2500 = inttoptr i64 %t2499 to ptr
  %t2501 = getelementptr i64, ptr %t2500, i64 1
  %t2502 = load i64, ptr %t2501
  %t2503 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t2503)
  %t2504 = and i64 %t2503, -8
  %t2505 = inttoptr i64 %t2504 to ptr
  %t2506 = load i64, ptr %t2505
  %t2507 = inttoptr i64 %t2506 to ptr
  %t2508 = call i64 @rt_list_length(i64 2)
  %t2509 = add i64 0, %t2508
  %t2510 = call ptr @rt_apply_argv(i64 0, ptr null, i64 2, i64 8)
  %t2522 = getelementptr i64, ptr %t2510, i64 0
  %t2514 = load i64, ptr %t2522
  %t2523 = getelementptr i64, ptr %t2510, i64 1
  %t2515 = load i64, ptr %t2523
  %t2524 = getelementptr i64, ptr %t2510, i64 2
  %t2516 = load i64, ptr %t2524
  %t2525 = getelementptr i64, ptr %t2510, i64 3
  %t2517 = load i64, ptr %t2525
  %t2526 = getelementptr i64, ptr %t2510, i64 4
  %t2518 = load i64, ptr %t2526
  %t2527 = getelementptr i64, ptr %t2510, i64 5
  %t2519 = load i64, ptr %t2527
  %t2528 = getelementptr i64, ptr %t2510, i64 6
  %t2520 = load i64, ptr %t2528
  %t2529 = getelementptr i64, ptr %t2510, i64 7
  %t2521 = load i64, ptr %t2529
  %t2511 = icmp sgt i64 %t2509, 8
  %t2512 = getelementptr i64, ptr %t2510, i64 8
  %t2513 = select i1 %t2511, ptr %t2512, ptr null
  %t2530 = call fastcc i64%t2507(i64 %t2503, i64 %t2509, i64 %t2514, i64 %t2515, i64 %t2516, i64 %t2517, i64 %t2518, i64 %t2519, i64 %t2520, i64 %t2521, ptr %t2513)
  %t2531 = call i64 @rt_escape_to(i64 %t2502, i64 %t2530)
  br label %merge678
else677:
  br label %merge678
merge678:
  %t2532 = phi i64 [ %t2531, %then676 ], [ 1, %else677 ]
  %t2533 = load i64, ptr @.sym.slot.208
  %t2534 = icmp eq i64 %t2533, 0
  br i1 %t2534, label %intern679, label %interned680
intern679:
  %t2535 = call i64 @rt_intern(ptr @.str.sym.207)
  store i64 %t2535, ptr @.sym.slot.208
  br label %interned680
interned680:
  %t2536 = phi i64 [ %t2533, %merge678 ], [ %t2535, %intern679 ]
  %t2537 = ptrtoint ptr @.str.obj.210 to i64
  %t2538 = or i64 %t2537, 7
  %t2539 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2539)
  %t2540 = and i64 %t2539, -8
  %t2541 = inttoptr i64 %t2540 to ptr
  %t2542 = load i64, ptr %t2541
  %t2543 = inttoptr i64 %t2542 to ptr
  %t2544 = musttail call fastcc i64 %t2543(i64 %t2539, i64 2, i64 %t2536, i64 %t2538, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2544
}

define fastcc i64 @"scheme.base:code_647"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2545 = icmp eq i64 %argc, 0
  br i1 %t2545, label %argok682, label %arityerr681
arityerr681:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok682:
  %t2546 = call i64 @rt_escape_frame()
  %t2547 = and i64 %self, -8
  %t2548 = inttoptr i64 %t2547 to ptr
  %t2549 = getelementptr i64, ptr %t2548, i64 2
  %t2550 = load i64, ptr %t2549
  %t2551 = call ptr @rt_alloc_words(i64 3)
  %t2552 = ptrtoint ptr %t2551 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_649" to i64), ptr %t2551
  %t2553 = getelementptr i64, ptr %t2551, i64 1
  store i64 %t2546, ptr %t2553
  %t2554 = getelementptr i64, ptr %t2551, i64 2
  store i64 %t2550, ptr %t2554
  %t2555 = or i64 %t2552, 4
  %t2556 = and i64 %self, -8
  %t2557 = inttoptr i64 %t2556 to ptr
  %t2558 = getelementptr i64, ptr %t2557, i64 1
  %t2559 = load i64, ptr %t2558
  call void @rt_check_callable(i64 %t2559)
  %t2560 = and i64 %t2559, -8
  %t2561 = inttoptr i64 %t2560 to ptr
  %t2562 = load i64, ptr %t2561
  %t2563 = inttoptr i64 %t2562 to ptr
  %t2564 = musttail call fastcc i64 %t2563(i64 %t2559, i64 1, i64 %t2555, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2564
}

define fastcc i64 @"scheme.base:code:call-with-current-continuation"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2565 = icmp eq i64 %argc, 1
  br i1 %t2565, label %argok684, label %arityerr683
arityerr683:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.212)
  unreachable
argok684:
  %t2566 = load i64, ptr @"emit.internal:*winds*"
  %t2567 = call ptr @rt_alloc_words(i64 3)
  %t2568 = ptrtoint ptr %t2567 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_647" to i64), ptr %t2567
  %t2569 = getelementptr i64, ptr %t2567, i64 1
  store i64 %a0, ptr %t2569
  %t2570 = getelementptr i64, ptr %t2567, i64 2
  store i64 %t2566, ptr %t2570
  %t2571 = or i64 %t2568, 4
  %t2572 = call i64 @rt_run_guarded(ptr @__apply0, i64 %t2571)
  %t2573 = call i64 @rt_cdr(i64 %t2572)
  ret i64 %t2573
}

define fastcc i64 @"scheme.base:code:call/cc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2577 = icmp eq i64 %argc, 1
  br i1 %t2577, label %argok686, label %arityerr685
arityerr685:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.214)
  unreachable
argok686:
  %t2578 = load i64, ptr @"scheme.base:call-with-current-continuation"
  call void @rt_check_callable(i64 %t2578)
  %t2579 = and i64 %t2578, -8
  %t2580 = inttoptr i64 %t2579 to ptr
  %t2581 = load i64, ptr %t2580
  %t2582 = inttoptr i64 %t2581 to ptr
  %t2583 = musttail call fastcc i64 %t2582(i64 %t2578, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2583
}

define fastcc i64 @"scheme.base:code_657"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2587 = icmp eq i64 %argc, 0
  br i1 %t2587, label %argok688, label %arityerr687
arityerr687:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok688:
  %t2588 = and i64 %self, -8
  %t2589 = inttoptr i64 %t2588 to ptr
  %t2590 = getelementptr i64, ptr %t2589, i64 1
  %t2591 = load i64, ptr %t2590
  %t2592 = and i64 %self, -8
  %t2593 = inttoptr i64 %t2592 to ptr
  %t2594 = getelementptr i64, ptr %t2593, i64 2
  %t2595 = load i64, ptr %t2594
  %t2596 = call i64 @rt_cons(i64 %t2591, i64 %t2595)
  %t2597 = call i64 @rt_root(i64 %t2596)
  store i64 %t2597, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code_659"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2598 = icmp eq i64 %argc, 0
  br i1 %t2598, label %argok690, label %arityerr689
arityerr689:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok690:
  %t2599 = and i64 %self, -8
  %t2600 = inttoptr i64 %t2599 to ptr
  %t2601 = getelementptr i64, ptr %t2600, i64 1
  %t2602 = load i64, ptr %t2601
  %t2603 = call i64 @rt_root(i64 %t2602)
  store i64 %t2603, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code:with-exception-handler"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2604 = icmp eq i64 %argc, 2
  br i1 %t2604, label %argok692, label %arityerr691
arityerr691:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.216)
  unreachable
argok692:
  %t2605 = load i64, ptr @"scheme.base:*handlers*"
  %t2606 = call ptr @rt_alloc_words(i64 3)
  %t2607 = ptrtoint ptr %t2606 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_657" to i64), ptr %t2606
  %t2608 = getelementptr i64, ptr %t2606, i64 1
  store i64 %a0, ptr %t2608
  %t2609 = getelementptr i64, ptr %t2606, i64 2
  store i64 %t2605, ptr %t2609
  %t2610 = or i64 %t2607, 4
  %t2611 = call ptr @rt_alloc_words(i64 2)
  %t2612 = ptrtoint ptr %t2611 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_659" to i64), ptr %t2611
  %t2613 = getelementptr i64, ptr %t2611, i64 1
  store i64 %t2605, ptr %t2613
  %t2614 = or i64 %t2612, 4
  %t2615 = load i64, ptr @"emit.internal:dynamic-wind"
  %t2616 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t2615, i64 3, i64 %t2610, i64 %a1, i64 %t2614, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2616
}

define fastcc i64 @"scheme.base:code:raise"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2620 = icmp eq i64 %argc, 1
  br i1 %t2620, label %argok694, label %arityerr693
arityerr693:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.218)
  unreachable
argok694:
  %t2621 = load i64, ptr @"scheme.base:*handlers*"
  %t2622 = call i64 @rt_null_p(i64 %t2621)
  %t2623 = icmp ne i64 %t2622, 1
  br i1 %t2623, label %then695, label %else696
then695:
  %t2624 = call i64 @rt_raise(i64 %a0)
  ret i64 %t2624
else696:
  %t2625 = load i64, ptr @"scheme.base:*handlers*"
  %t2626 = call i64 @rt_car(i64 %t2625)
  %t2627 = load i64, ptr @"scheme.base:*handlers*"
  %t2628 = load i64, ptr @"scheme.base:*handlers*"
  %t2629 = call i64 @rt_cdr(i64 %t2628)
  %t2630 = call i64 @rt_root(i64 %t2629)
  store i64 %t2630, ptr @"scheme.base:*handlers*"
  call void @rt_check_callable(i64 %t2626)
  %t2631 = and i64 %t2626, -8
  %t2632 = inttoptr i64 %t2631 to ptr
  %t2633 = load i64, ptr %t2632
  %t2634 = inttoptr i64 %t2633 to ptr
  %t2635 = call fastcc i64%t2634(i64 %t2626, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2636 = load i64, ptr @"scheme.base:*handlers*"
  %t2637 = call i64 @rt_null_p(i64 %t2636)
  %t2638 = icmp ne i64 %t2637, 1
  br i1 %t2638, label %then697, label %else698
then697:
  %t2639 = call i64 @rt_root(i64 %t2627)
  store i64 %t2639, ptr @"scheme.base:*handlers*"
  %t2640 = call i64 @rt_raise(i64 %a0)
  ret i64 %t2640
else698:
  %t2641 = ptrtoint ptr @.str.obj.220 to i64
  %t2642 = or i64 %t2641, 7
  %t2643 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2643)
  %t2644 = and i64 %t2643, -8
  %t2645 = inttoptr i64 %t2644 to ptr
  %t2646 = load i64, ptr %t2645
  %t2647 = inttoptr i64 %t2646 to ptr
  %t2648 = musttail call fastcc i64 %t2647(i64 %t2643, i64 2, i64 %t2642, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2648
}

define fastcc i64 @"scheme.base:code_669"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2652 = icmp eq i64 %argc, 0
  br i1 %t2652, label %argok700, label %arityerr699
arityerr699:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok700:
  %t2653 = and i64 %self, -8
  %t2654 = inttoptr i64 %t2653 to ptr
  %t2655 = getelementptr i64, ptr %t2654, i64 1
  %t2656 = load i64, ptr %t2655
  %t2657 = call i64 @rt_cdr(i64 %t2656)
  %t2658 = call i64 @rt_root(i64 %t2657)
  store i64 %t2658, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code_671"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2659 = icmp eq i64 %argc, 0
  br i1 %t2659, label %argok702, label %arityerr701
arityerr701:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok702:
  %t2660 = and i64 %self, -8
  %t2661 = inttoptr i64 %t2660 to ptr
  %t2662 = getelementptr i64, ptr %t2661, i64 2
  %t2663 = load i64, ptr %t2662
  %t2664 = and i64 %self, -8
  %t2665 = inttoptr i64 %t2664 to ptr
  %t2666 = getelementptr i64, ptr %t2665, i64 1
  %t2667 = load i64, ptr %t2666
  call void @rt_check_callable(i64 %t2667)
  %t2668 = and i64 %t2667, -8
  %t2669 = inttoptr i64 %t2668 to ptr
  %t2670 = load i64, ptr %t2669
  %t2671 = inttoptr i64 %t2670 to ptr
  %t2672 = musttail call fastcc i64 %t2671(i64 %t2667, i64 1, i64 %t2663, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2672
}

define fastcc i64 @"scheme.base:code_673"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2673 = icmp eq i64 %argc, 0
  br i1 %t2673, label %argok704, label %arityerr703
arityerr703:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok704:
  %t2674 = and i64 %self, -8
  %t2675 = inttoptr i64 %t2674 to ptr
  %t2676 = getelementptr i64, ptr %t2675, i64 1
  %t2677 = load i64, ptr %t2676
  %t2678 = call i64 @rt_root(i64 %t2677)
  store i64 %t2678, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code:raise-continuable"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2679 = icmp eq i64 %argc, 1
  br i1 %t2679, label %argok706, label %arityerr705
arityerr705:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.222)
  unreachable
argok706:
  %t2680 = load i64, ptr @"scheme.base:*handlers*"
  %t2681 = call i64 @rt_null_p(i64 %t2680)
  %t2682 = icmp ne i64 %t2681, 1
  br i1 %t2682, label %then707, label %else708
then707:
  %t2683 = call i64 @rt_raise(i64 %a0)
  ret i64 %t2683
else708:
  %t2684 = load i64, ptr @"scheme.base:*handlers*"
  %t2685 = call i64 @rt_car(i64 %t2684)
  %t2686 = load i64, ptr @"scheme.base:*handlers*"
  %t2687 = call ptr @rt_alloc_words(i64 2)
  %t2688 = ptrtoint ptr %t2687 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_669" to i64), ptr %t2687
  %t2689 = getelementptr i64, ptr %t2687, i64 1
  store i64 %t2686, ptr %t2689
  %t2690 = or i64 %t2688, 4
  %t2691 = call ptr @rt_alloc_words(i64 3)
  %t2692 = ptrtoint ptr %t2691 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_671" to i64), ptr %t2691
  %t2693 = getelementptr i64, ptr %t2691, i64 1
  store i64 %t2685, ptr %t2693
  %t2694 = getelementptr i64, ptr %t2691, i64 2
  store i64 %a0, ptr %t2694
  %t2695 = or i64 %t2692, 4
  %t2696 = call ptr @rt_alloc_words(i64 2)
  %t2697 = ptrtoint ptr %t2696 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_673" to i64), ptr %t2696
  %t2698 = getelementptr i64, ptr %t2696, i64 1
  store i64 %t2686, ptr %t2698
  %t2699 = or i64 %t2697, 4
  %t2700 = load i64, ptr @"emit.internal:dynamic-wind"
  %t2701 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t2700, i64 3, i64 %t2690, i64 %t2695, i64 %t2699, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2701
}

define fastcc i64 @"scheme.base:code:features"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2705 = icmp eq i64 %argc, 0
  br i1 %t2705, label %argok710, label %arityerr709
arityerr709:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.224)
  unreachable
argok710:
  %t2706 = call i64 @rt_cons(i64 17, i64 17)
  %t2707 = load i64, ptr @.sym.slot.226
  %t2708 = icmp eq i64 %t2707, 0
  br i1 %t2708, label %intern711, label %interned712
intern711:
  %t2709 = call i64 @rt_intern(ptr @.str.sym.225)
  store i64 %t2709, ptr @.sym.slot.226
  br label %interned712
interned712:
  %t2710 = phi i64 [ %t2707, %argok710 ], [ %t2709, %intern711 ]
  %t2711 = call i64 @rt_set_car(i64 %t2706, i64 %t2710)
  %t2712 = call i64 @rt_cons(i64 17, i64 17)
  %t2713 = load i64, ptr @.sym.slot.228
  %t2714 = icmp eq i64 %t2713, 0
  br i1 %t2714, label %intern713, label %interned714
intern713:
  %t2715 = call i64 @rt_intern(ptr @.str.sym.227)
  store i64 %t2715, ptr @.sym.slot.228
  br label %interned714
interned714:
  %t2716 = phi i64 [ %t2713, %interned712 ], [ %t2715, %intern713 ]
  %t2717 = call i64 @rt_set_car(i64 %t2712, i64 %t2716)
  %t2718 = call i64 @rt_cons(i64 17, i64 17)
  %t2719 = load i64, ptr @.sym.slot.230
  %t2720 = icmp eq i64 %t2719, 0
  br i1 %t2720, label %intern715, label %interned716
intern715:
  %t2721 = call i64 @rt_intern(ptr @.str.sym.229)
  store i64 %t2721, ptr @.sym.slot.230
  br label %interned716
interned716:
  %t2722 = phi i64 [ %t2719, %interned714 ], [ %t2721, %intern715 ]
  %t2723 = call i64 @rt_set_car(i64 %t2718, i64 %t2722)
  %t2724 = call i64 @rt_cons(i64 17, i64 17)
  %t2725 = load i64, ptr @.sym.slot.232
  %t2726 = icmp eq i64 %t2725, 0
  br i1 %t2726, label %intern717, label %interned718
intern717:
  %t2727 = call i64 @rt_intern(ptr @.str.sym.231)
  store i64 %t2727, ptr @.sym.slot.232
  br label %interned718
interned718:
  %t2728 = phi i64 [ %t2725, %interned716 ], [ %t2727, %intern717 ]
  %t2729 = call i64 @rt_set_car(i64 %t2724, i64 %t2728)
  %t2730 = call i64 @rt_cons(i64 17, i64 17)
  %t2731 = load i64, ptr @.sym.slot.234
  %t2732 = icmp eq i64 %t2731, 0
  br i1 %t2732, label %intern719, label %interned720
intern719:
  %t2733 = call i64 @rt_intern(ptr @.str.sym.233)
  store i64 %t2733, ptr @.sym.slot.234
  br label %interned720
interned720:
  %t2734 = phi i64 [ %t2731, %interned718 ], [ %t2733, %intern719 ]
  %t2735 = call i64 @rt_set_car(i64 %t2730, i64 %t2734)
  %t2736 = call i64 @rt_cons(i64 17, i64 17)
  %t2737 = load i64, ptr @.sym.slot.236
  %t2738 = icmp eq i64 %t2737, 0
  br i1 %t2738, label %intern721, label %interned722
intern721:
  %t2739 = call i64 @rt_intern(ptr @.str.sym.235)
  store i64 %t2739, ptr @.sym.slot.236
  br label %interned722
interned722:
  %t2740 = phi i64 [ %t2737, %interned720 ], [ %t2739, %intern721 ]
  %t2741 = call i64 @rt_set_car(i64 %t2736, i64 %t2740)
  %t2742 = call i64 @rt_cons(i64 17, i64 17)
  %t2743 = load i64, ptr @.sym.slot.238
  %t2744 = icmp eq i64 %t2743, 0
  br i1 %t2744, label %intern723, label %interned724
intern723:
  %t2745 = call i64 @rt_intern(ptr @.str.sym.237)
  store i64 %t2745, ptr @.sym.slot.238
  br label %interned724
interned724:
  %t2746 = phi i64 [ %t2743, %interned722 ], [ %t2745, %intern723 ]
  %t2747 = call i64 @rt_set_car(i64 %t2742, i64 %t2746)
  %t2748 = call i64 @rt_cons(i64 17, i64 17)
  %t2749 = load i64, ptr @.sym.slot.240
  %t2750 = icmp eq i64 %t2749, 0
  br i1 %t2750, label %intern725, label %interned726
intern725:
  %t2751 = call i64 @rt_intern(ptr @.str.sym.239)
  store i64 %t2751, ptr @.sym.slot.240
  br label %interned726
interned726:
  %t2752 = phi i64 [ %t2749, %interned724 ], [ %t2751, %intern725 ]
  %t2753 = call i64 @rt_set_car(i64 %t2748, i64 %t2752)
  %t2754 = call i64 @rt_cons(i64 17, i64 17)
  %t2755 = load i64, ptr @.sym.slot.242
  %t2756 = icmp eq i64 %t2755, 0
  br i1 %t2756, label %intern727, label %interned728
intern727:
  %t2757 = call i64 @rt_intern(ptr @.str.sym.241)
  store i64 %t2757, ptr @.sym.slot.242
  br label %interned728
interned728:
  %t2758 = phi i64 [ %t2755, %interned726 ], [ %t2757, %intern727 ]
  %t2759 = call i64 @rt_set_car(i64 %t2754, i64 %t2758)
  %t2760 = call i64 @rt_cons(i64 17, i64 17)
  %t2761 = load i64, ptr @.sym.slot.244
  %t2762 = icmp eq i64 %t2761, 0
  br i1 %t2762, label %intern729, label %interned730
intern729:
  %t2763 = call i64 @rt_intern(ptr @.str.sym.243)
  store i64 %t2763, ptr @.sym.slot.244
  br label %interned730
interned730:
  %t2764 = phi i64 [ %t2761, %interned728 ], [ %t2763, %intern729 ]
  %t2765 = call i64 @rt_set_car(i64 %t2760, i64 %t2764)
  %t2766 = call i64 @rt_cons(i64 17, i64 17)
  %t2767 = load i64, ptr @.sym.slot.246
  %t2768 = icmp eq i64 %t2767, 0
  br i1 %t2768, label %intern731, label %interned732
intern731:
  %t2769 = call i64 @rt_intern(ptr @.str.sym.245)
  store i64 %t2769, ptr @.sym.slot.246
  br label %interned732
interned732:
  %t2770 = phi i64 [ %t2767, %interned730 ], [ %t2769, %intern731 ]
  %t2771 = call i64 @rt_set_car(i64 %t2766, i64 %t2770)
  %t2772 = call i64 @rt_cons(i64 17, i64 17)
  %t2773 = load i64, ptr @.sym.slot.248
  %t2774 = icmp eq i64 %t2773, 0
  br i1 %t2774, label %intern733, label %interned734
intern733:
  %t2775 = call i64 @rt_intern(ptr @.str.sym.247)
  store i64 %t2775, ptr @.sym.slot.248
  br label %interned734
interned734:
  %t2776 = phi i64 [ %t2773, %interned732 ], [ %t2775, %intern733 ]
  %t2777 = call i64 @rt_set_car(i64 %t2772, i64 %t2776)
  %t2778 = call i64 @rt_cons(i64 17, i64 17)
  %t2779 = load i64, ptr @.sym.slot.250
  %t2780 = icmp eq i64 %t2779, 0
  br i1 %t2780, label %intern735, label %interned736
intern735:
  %t2781 = call i64 @rt_intern(ptr @.str.sym.249)
  store i64 %t2781, ptr @.sym.slot.250
  br label %interned736
interned736:
  %t2782 = phi i64 [ %t2779, %interned734 ], [ %t2781, %intern735 ]
  %t2783 = call i64 @rt_set_car(i64 %t2778, i64 %t2782)
  %t2784 = call i64 @rt_set_cdr(i64 %t2778, i64 2)
  %t2785 = call i64 @rt_set_cdr(i64 %t2772, i64 %t2778)
  %t2786 = call i64 @rt_set_cdr(i64 %t2766, i64 %t2772)
  %t2787 = call i64 @rt_set_cdr(i64 %t2760, i64 %t2766)
  %t2788 = call i64 @rt_set_cdr(i64 %t2754, i64 %t2760)
  %t2789 = call i64 @rt_set_cdr(i64 %t2748, i64 %t2754)
  %t2790 = call i64 @rt_set_cdr(i64 %t2742, i64 %t2748)
  %t2791 = call i64 @rt_set_cdr(i64 %t2736, i64 %t2742)
  %t2792 = call i64 @rt_set_cdr(i64 %t2730, i64 %t2736)
  %t2793 = call i64 @rt_set_cdr(i64 %t2724, i64 %t2730)
  %t2794 = call i64 @rt_set_cdr(i64 %t2718, i64 %t2724)
  %t2795 = call i64 @rt_set_cdr(i64 %t2712, i64 %t2718)
  %t2796 = call i64 @rt_set_cdr(i64 %t2706, i64 %t2712)
  %t2797 = call i64 @rt_platform_features()
  %t2798 = load i64, ptr @"scheme.base:append"
  call void @rt_check_callable(i64 %t2798)
  %t2799 = and i64 %t2798, -8
  %t2800 = inttoptr i64 %t2799 to ptr
  %t2801 = load i64, ptr %t2800
  %t2802 = inttoptr i64 %t2801 to ptr
  %t2803 = musttail call fastcc i64 %t2802(i64 %t2798, i64 2, i64 %t2706, i64 %t2797, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2803
}

define fastcc i64 @"scheme.base:code:error-object?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2807 = icmp eq i64 %argc, 1
  br i1 %t2807, label %argok738, label %arityerr737
arityerr737:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.252)
  unreachable
argok738:
  %t2808 = call i64 @rt_error_object_p(i64 %a0)
  ret i64 %t2808
}

define fastcc i64 @"scheme.base:code:error-object-message"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2812 = icmp eq i64 %argc, 1
  br i1 %t2812, label %argok740, label %arityerr739
arityerr739:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.254)
  unreachable
argok740:
  %t2813 = call i64 @rt_error_object_message(i64 %a0)
  ret i64 %t2813
}

define fastcc i64 @"scheme.base:code:error-object-irritants"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2817 = icmp eq i64 %argc, 1
  br i1 %t2817, label %argok742, label %arityerr741
arityerr741:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.256)
  unreachable
argok742:
  %t2818 = call i64 @rt_error_object_irritants(i64 %a0)
  ret i64 %t2818
}

define fastcc i64 @"scheme.base:code:read-error?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2822 = icmp eq i64 %argc, 1
  br i1 %t2822, label %argok744, label %arityerr743
arityerr743:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.258)
  unreachable
argok744:
  %t2823 = call i64 @rt_error_object_p(i64 %a0)
  %t2824 = icmp ne i64 %t2823, 1
  br i1 %t2824, label %then745, label %else746
then745:
  %t2825 = call i64 @rt_error_object_kind(i64 %a0)
  %t2826 = load i64, ptr @.sym.slot.206
  %t2827 = icmp eq i64 %t2826, 0
  br i1 %t2827, label %intern747, label %interned748
intern747:
  %t2828 = call i64 @rt_intern(ptr @.str.sym.205)
  store i64 %t2828, ptr @.sym.slot.206
  br label %interned748
interned748:
  %t2829 = phi i64 [ %t2826, %then745 ], [ %t2828, %intern747 ]
  %t2830 = call i64 @rt_eq_p(i64 %t2825, i64 %t2829)
  ret i64 %t2830
else746:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:file-error?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2834 = icmp eq i64 %argc, 1
  br i1 %t2834, label %argok750, label %arityerr749
arityerr749:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.260)
  unreachable
argok750:
  %t2835 = call i64 @rt_error_object_p(i64 %a0)
  %t2836 = icmp ne i64 %t2835, 1
  br i1 %t2836, label %then751, label %else752
then751:
  %t2837 = call i64 @rt_error_object_kind(i64 %a0)
  %t2838 = load i64, ptr @.sym.slot.262
  %t2839 = icmp eq i64 %t2838, 0
  br i1 %t2839, label %intern753, label %interned754
intern753:
  %t2840 = call i64 @rt_intern(ptr @.str.sym.261)
  store i64 %t2840, ptr @.sym.slot.262
  br label %interned754
interned754:
  %t2841 = phi i64 [ %t2838, %then751 ], [ %t2840, %intern753 ]
  %t2842 = call i64 @rt_eq_p(i64 %t2837, i64 %t2841)
  ret i64 %t2842
else752:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_698"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2846 = icmp eq i64 %argc, 1
  br i1 %t2846, label %argok756, label %arityerr755
arityerr755:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok756:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_700"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2847 = icmp eq i64 %argc, 1
  br i1 %t2847, label %argok758, label %arityerr757
arityerr757:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok758:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_702"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2848 = icmp sge i64 %argc, 0
  br i1 %t2848, label %argok760, label %arityerr759
arityerr759:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok760:
  %t2849 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2849
  %t2850 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2850
  %t2851 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2851
  %t2852 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2852
  %t2853 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2853
  %t2854 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2854
  %t2855 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2855
  %t2856 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2856
  %t2857 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t2858 = call i64 @rt_null_p(i64 %t2857)
  %t2859 = icmp ne i64 %t2858, 1
  br i1 %t2859, label %then761, label %else762
then761:
  %t2860 = and i64 %self, -8
  %t2861 = inttoptr i64 %t2860 to ptr
  %t2862 = getelementptr i64, ptr %t2861, i64 1
  %t2863 = load i64, ptr %t2862
  %t2864 = call i64 @rt_vector_ref(i64 %t2863, i64 0)
  ret i64 %t2864
else762:
  %t2865 = call i64 @rt_cdr(i64 %t2857)
  %t2866 = call i64 @rt_null_p(i64 %t2865)
  %t2867 = icmp ne i64 %t2866, 1
  br i1 %t2867, label %then763, label %else764
then763:
  %t2868 = and i64 %self, -8
  %t2869 = inttoptr i64 %t2868 to ptr
  %t2870 = getelementptr i64, ptr %t2869, i64 1
  %t2871 = load i64, ptr %t2870
  %t2872 = call i64 @rt_car(i64 %t2857)
  %t2873 = and i64 %self, -8
  %t2874 = inttoptr i64 %t2873 to ptr
  %t2875 = getelementptr i64, ptr %t2874, i64 2
  %t2876 = load i64, ptr %t2875
  call void @rt_check_callable(i64 %t2876)
  %t2877 = and i64 %t2876, -8
  %t2878 = inttoptr i64 %t2877 to ptr
  %t2879 = load i64, ptr %t2878
  %t2880 = inttoptr i64 %t2879 to ptr
  %t2881 = call fastcc i64%t2880(i64 %t2876, i64 1, i64 %t2872, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2882 = call i64 @rt_vector_set(i64 %t2871, i64 0, i64 %t2881)
  ret i64 %t2882
else764:
  %t2883 = and i64 %self, -8
  %t2884 = inttoptr i64 %t2883 to ptr
  %t2885 = getelementptr i64, ptr %t2884, i64 1
  %t2886 = load i64, ptr %t2885
  %t2887 = call i64 @rt_car(i64 %t2857)
  %t2888 = call i64 @rt_vector_set(i64 %t2886, i64 0, i64 %t2887)
  ret i64 %t2888
}

define fastcc i64 @"min-entry:$scheme.base$ccode_702"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2889 = call i64 @rt_null_p(i64 2)
  %t2890 = icmp ne i64 %t2889, 1
  br i1 %t2890, label %then765, label %else766
then765:
  %t2891 = and i64 %self, -8
  %t2892 = inttoptr i64 %t2891 to ptr
  %t2893 = getelementptr i64, ptr %t2892, i64 1
  %t2894 = load i64, ptr %t2893
  %t2895 = call i64 @rt_vector_ref(i64 %t2894, i64 0)
  ret i64 %t2895
else766:
  %t2896 = call i64 @rt_cdr(i64 2)
  %t2897 = call i64 @rt_null_p(i64 %t2896)
  %t2898 = icmp ne i64 %t2897, 1
  br i1 %t2898, label %then767, label %else768
then767:
  %t2899 = and i64 %self, -8
  %t2900 = inttoptr i64 %t2899 to ptr
  %t2901 = getelementptr i64, ptr %t2900, i64 1
  %t2902 = load i64, ptr %t2901
  %t2903 = call i64 @rt_car(i64 2)
  %t2904 = and i64 %self, -8
  %t2905 = inttoptr i64 %t2904 to ptr
  %t2906 = getelementptr i64, ptr %t2905, i64 2
  %t2907 = load i64, ptr %t2906
  call void @rt_check_callable(i64 %t2907)
  %t2908 = and i64 %t2907, -8
  %t2909 = inttoptr i64 %t2908 to ptr
  %t2910 = load i64, ptr %t2909
  %t2911 = inttoptr i64 %t2910 to ptr
  %t2912 = call fastcc i64%t2911(i64 %t2907, i64 1, i64 %t2903, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2913 = call i64 @rt_vector_set(i64 %t2902, i64 0, i64 %t2912)
  ret i64 %t2913
else768:
  %t2914 = and i64 %self, -8
  %t2915 = inttoptr i64 %t2914 to ptr
  %t2916 = getelementptr i64, ptr %t2915, i64 1
  %t2917 = load i64, ptr %t2916
  %t2918 = call i64 @rt_car(i64 2)
  %t2919 = call i64 @rt_vector_set(i64 %t2917, i64 0, i64 %t2918)
  ret i64 %t2919
}

define fastcc i64 @"opt-entry:$scheme.base$ccode_702"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2920 = icmp ne i64 1, 1
  br i1 %t2920, label %then769, label %else770
then769:
  %t2921 = and i64 %self, -8
  %t2922 = inttoptr i64 %t2921 to ptr
  %t2923 = getelementptr i64, ptr %t2922, i64 1
  %t2924 = load i64, ptr %t2923
  %t2925 = call i64 @rt_vector_ref(i64 %t2924, i64 0)
  ret i64 %t2925
else770:
  %t2926 = call i64 @rt_null_p(i64 2)
  %t2927 = icmp ne i64 %t2926, 1
  br i1 %t2927, label %then771, label %else772
then771:
  %t2928 = and i64 %self, -8
  %t2929 = inttoptr i64 %t2928 to ptr
  %t2930 = getelementptr i64, ptr %t2929, i64 1
  %t2931 = load i64, ptr %t2930
  %t2932 = and i64 %self, -8
  %t2933 = inttoptr i64 %t2932 to ptr
  %t2934 = getelementptr i64, ptr %t2933, i64 2
  %t2935 = load i64, ptr %t2934
  call void @rt_check_callable(i64 %t2935)
  %t2936 = and i64 %t2935, -8
  %t2937 = inttoptr i64 %t2936 to ptr
  %t2938 = load i64, ptr %t2937
  %t2939 = inttoptr i64 %t2938 to ptr
  %t2940 = call fastcc i64%t2939(i64 %t2935, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2941 = call i64 @rt_vector_set(i64 %t2931, i64 0, i64 %t2940)
  ret i64 %t2941
else772:
  %t2942 = and i64 %self, -8
  %t2943 = inttoptr i64 %t2942 to ptr
  %t2944 = getelementptr i64, ptr %t2943, i64 1
  %t2945 = load i64, ptr %t2944
  %t2946 = call i64 @rt_vector_set(i64 %t2945, i64 0, i64 %a0)
  ret i64 %t2946
}

define fastcc i64 @"scheme.base:code:make-parameter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2947 = icmp sge i64 %argc, 1
  br i1 %t2947, label %argok774, label %arityerr773
arityerr773:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.264)
  unreachable
argok774:
  %t2948 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2948
  %t2949 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2949
  %t2950 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2950
  %t2951 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2951
  %t2952 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2952
  %t2953 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2953
  %t2954 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2954
  %t2955 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2955
  %t2956 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t2957 = call i64 @rt_null_p(i64 %t2956)
  %t2958 = icmp ne i64 %t2957, 1
  br i1 %t2958, label %then775, label %else776
then775:
  %t2959 = ptrtoint ptr @"clo.scheme.base:code_698" to i64
  %t2960 = or i64 %t2959, 4
  br label %merge777
else776:
  %t2961 = call i64 @rt_car(i64 %t2956)
  br label %merge777
merge777:
  %t2962 = phi i64 [ %t2960, %then775 ], [ %t2961, %else776 ]
  %t2963 = call i64 @rt_make_vector(i64 8, i64 0)
  %t2964 = call i64 @rt_null_p(i64 %t2956)
  %t2965 = icmp ne i64 %t2964, 1
  br i1 %t2965, label %then778, label %else779
then778:
  %t2966 = ptrtoint ptr @"clo.scheme.base:code_700" to i64
  %t2967 = or i64 %t2966, 4
  br label %merge780
else779:
  %t2968 = call i64 @rt_car(i64 %t2956)
  br label %merge780
merge780:
  %t2969 = phi i64 [ %t2967, %then778 ], [ %t2968, %else779 ]
  call void @rt_check_callable(i64 %t2969)
  %t2970 = and i64 %t2969, -8
  %t2971 = inttoptr i64 %t2970 to ptr
  %t2972 = load i64, ptr %t2971
  %t2973 = inttoptr i64 %t2972 to ptr
  %t2974 = call fastcc i64%t2973(i64 %t2969, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2975 = call i64 @rt_vector_set(i64 %t2963, i64 0, i64 %t2974)
  %t2976 = call ptr @rt_alloc_words(i64 3)
  %t2977 = ptrtoint ptr %t2976 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_702" to i64), ptr %t2976
  %t2978 = getelementptr i64, ptr %t2976, i64 1
  store i64 %t2963, ptr %t2978
  %t2979 = getelementptr i64, ptr %t2976, i64 2
  store i64 %t2962, ptr %t2979
  %t2980 = or i64 %t2977, 4
  ret i64 %t2980
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmake-parameter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2981 = call i64 @rt_null_p(i64 2)
  %t2982 = icmp ne i64 %t2981, 1
  br i1 %t2982, label %then781, label %else782
then781:
  %t2983 = ptrtoint ptr @"clo.scheme.base:code_698" to i64
  %t2984 = or i64 %t2983, 4
  br label %merge783
else782:
  %t2985 = call i64 @rt_car(i64 2)
  br label %merge783
merge783:
  %t2986 = phi i64 [ %t2984, %then781 ], [ %t2985, %else782 ]
  %t2987 = call i64 @rt_make_vector(i64 8, i64 0)
  %t2988 = call i64 @rt_null_p(i64 2)
  %t2989 = icmp ne i64 %t2988, 1
  br i1 %t2989, label %then784, label %else785
then784:
  %t2990 = ptrtoint ptr @"clo.scheme.base:code_700" to i64
  %t2991 = or i64 %t2990, 4
  br label %merge786
else785:
  %t2992 = call i64 @rt_car(i64 2)
  br label %merge786
merge786:
  %t2993 = phi i64 [ %t2991, %then784 ], [ %t2992, %else785 ]
  call void @rt_check_callable(i64 %t2993)
  %t2994 = and i64 %t2993, -8
  %t2995 = inttoptr i64 %t2994 to ptr
  %t2996 = load i64, ptr %t2995
  %t2997 = inttoptr i64 %t2996 to ptr
  %t2998 = call fastcc i64%t2997(i64 %t2993, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2999 = call i64 @rt_vector_set(i64 %t2987, i64 0, i64 %t2998)
  %t3000 = call ptr @rt_alloc_words(i64 3)
  %t3001 = ptrtoint ptr %t3000 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_702" to i64), ptr %t3000
  %t3002 = getelementptr i64, ptr %t3000, i64 1
  store i64 %t2987, ptr %t3002
  %t3003 = getelementptr i64, ptr %t3000, i64 2
  store i64 %t2986, ptr %t3003
  %t3004 = or i64 %t3001, 4
  ret i64 %t3004
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cmake-parameter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3005 = icmp ne i64 1, 1
  br i1 %t3005, label %then787, label %else788
then787:
  %t3006 = ptrtoint ptr @"clo.scheme.base:code_698" to i64
  %t3007 = or i64 %t3006, 4
  br label %merge789
else788:
  br label %merge789
merge789:
  %t3008 = phi i64 [ %t3007, %then787 ], [ %a1, %else788 ]
  %t3009 = call i64 @rt_make_vector(i64 8, i64 0)
  %t3010 = icmp ne i64 1, 1
  br i1 %t3010, label %then790, label %else791
then790:
  %t3011 = ptrtoint ptr @"clo.scheme.base:code_700" to i64
  %t3012 = or i64 %t3011, 4
  br label %merge792
else791:
  br label %merge792
merge792:
  %t3013 = phi i64 [ %t3012, %then790 ], [ %a1, %else791 ]
  call void @rt_check_callable(i64 %t3013)
  %t3014 = and i64 %t3013, -8
  %t3015 = inttoptr i64 %t3014 to ptr
  %t3016 = load i64, ptr %t3015
  %t3017 = inttoptr i64 %t3016 to ptr
  %t3018 = call fastcc i64%t3017(i64 %t3013, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3019 = call i64 @rt_vector_set(i64 %t3009, i64 0, i64 %t3018)
  %t3020 = call ptr @rt_alloc_words(i64 3)
  %t3021 = ptrtoint ptr %t3020 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_702" to i64), ptr %t3020
  %t3022 = getelementptr i64, ptr %t3020, i64 1
  store i64 %t3009, ptr %t3022
  %t3023 = getelementptr i64, ptr %t3020, i64 2
  store i64 %t3008, ptr %t3023
  %t3024 = or i64 %t3021, 4
  ret i64 %t3024
}

define fastcc i64 @"scheme.base:code_714"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3028 = icmp eq i64 %argc, 1
  br i1 %t3028, label %argok794, label %arityerr793
arityerr793:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok794:
  call void @rt_check_callable(i64 %a0)
  %t3029 = and i64 %a0, -8
  %t3030 = inttoptr i64 %t3029 to ptr
  %t3031 = load i64, ptr %t3030
  %t3032 = inttoptr i64 %t3031 to ptr
  %t3033 = musttail call fastcc i64 %t3032(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3033
}

define fastcc i64 @"scheme.base:code_718"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3034 = icmp eq i64 %argc, 2
  br i1 %t3034, label %argok796, label %arityerr795
arityerr795:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok796:
  call void @rt_check_callable(i64 %a0)
  %t3035 = and i64 %a0, -8
  %t3036 = inttoptr i64 %t3035 to ptr
  %t3037 = load i64, ptr %t3036
  %t3038 = inttoptr i64 %t3037 to ptr
  %t3039 = musttail call fastcc i64 %t3038(i64 %a0, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3039
}

define fastcc i64 @"scheme.base:code_716"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3040 = icmp eq i64 %argc, 0
  br i1 %t3040, label %argok798, label %arityerr797
arityerr797:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok798:
  %t3041 = ptrtoint ptr @"clo.scheme.base:code_718" to i64
  %t3042 = or i64 %t3041, 4
  %t3043 = and i64 %self, -8
  %t3044 = inttoptr i64 %t3043 to ptr
  %t3045 = getelementptr i64, ptr %t3044, i64 1
  %t3046 = load i64, ptr %t3045
  %t3047 = and i64 %self, -8
  %t3048 = inttoptr i64 %t3047 to ptr
  %t3049 = getelementptr i64, ptr %t3048, i64 2
  %t3050 = load i64, ptr %t3049
  %t3051 = load i64, ptr @"scheme.base:for-each"
  call void @rt_check_callable(i64 %t3051)
  %t3052 = and i64 %t3051, -8
  %t3053 = inttoptr i64 %t3052 to ptr
  %t3054 = load i64, ptr %t3053
  %t3055 = inttoptr i64 %t3054 to ptr
  %t3056 = musttail call fastcc i64 %t3055(i64 %t3051, i64 3, i64 %t3042, i64 %t3046, i64 %t3050, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3056
}

define fastcc i64 @"scheme.base:code_722"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3057 = icmp eq i64 %argc, 2
  br i1 %t3057, label %argok800, label %arityerr799
arityerr799:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok800:
  call void @rt_check_callable(i64 %a0)
  %t3058 = and i64 %a0, -8
  %t3059 = inttoptr i64 %t3058 to ptr
  %t3060 = load i64, ptr %t3059
  %t3061 = inttoptr i64 %t3060 to ptr
  %t3062 = musttail call fastcc i64 %t3061(i64 %a0, i64 2, i64 %a1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3062
}

define fastcc i64 @"scheme.base:code_720"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3063 = icmp eq i64 %argc, 0
  br i1 %t3063, label %argok802, label %arityerr801
arityerr801:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok802:
  %t3064 = ptrtoint ptr @"clo.scheme.base:code_722" to i64
  %t3065 = or i64 %t3064, 4
  %t3066 = and i64 %self, -8
  %t3067 = inttoptr i64 %t3066 to ptr
  %t3068 = getelementptr i64, ptr %t3067, i64 1
  %t3069 = load i64, ptr %t3068
  %t3070 = and i64 %self, -8
  %t3071 = inttoptr i64 %t3070 to ptr
  %t3072 = getelementptr i64, ptr %t3071, i64 2
  %t3073 = load i64, ptr %t3072
  %t3074 = load i64, ptr @"scheme.base:for-each"
  call void @rt_check_callable(i64 %t3074)
  %t3075 = and i64 %t3074, -8
  %t3076 = inttoptr i64 %t3075 to ptr
  %t3077 = load i64, ptr %t3076
  %t3078 = inttoptr i64 %t3077 to ptr
  %t3079 = musttail call fastcc i64 %t3078(i64 %t3074, i64 3, i64 %t3065, i64 %t3069, i64 %t3073, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3079
}

define fastcc i64 @"scheme.base:code:with-parameters"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3080 = icmp eq i64 %argc, 3
  br i1 %t3080, label %argok804, label %arityerr803
arityerr803:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.266)
  unreachable
argok804:
  %t3081 = ptrtoint ptr @"clo.scheme.base:code_714" to i64
  %t3082 = or i64 %t3081, 4
  %t3083 = load i64, ptr @"scheme.base:map"
  call void @rt_check_callable(i64 %t3083)
  %t3084 = and i64 %t3083, -8
  %t3085 = inttoptr i64 %t3084 to ptr
  %t3086 = load i64, ptr %t3085
  %t3087 = inttoptr i64 %t3086 to ptr
  %t3088 = call fastcc i64%t3087(i64 %t3083, i64 2, i64 %t3082, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3089 = call ptr @rt_alloc_words(i64 3)
  %t3090 = ptrtoint ptr %t3089 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_716" to i64), ptr %t3089
  %t3091 = getelementptr i64, ptr %t3089, i64 1
  store i64 %a0, ptr %t3091
  %t3092 = getelementptr i64, ptr %t3089, i64 2
  store i64 %a1, ptr %t3092
  %t3093 = or i64 %t3090, 4
  %t3094 = call ptr @rt_alloc_words(i64 3)
  %t3095 = ptrtoint ptr %t3094 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_720" to i64), ptr %t3094
  %t3096 = getelementptr i64, ptr %t3094, i64 1
  store i64 %a0, ptr %t3096
  %t3097 = getelementptr i64, ptr %t3094, i64 2
  store i64 %t3088, ptr %t3097
  %t3098 = or i64 %t3095, 4
  %t3099 = load i64, ptr @"emit.internal:dynamic-wind"
  %t3100 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t3099, i64 3, i64 %t3093, i64 %a2, i64 %t3098, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3100
}

define fastcc i64 @"scheme.base:code_730"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3104 = icmp eq i64 %argc, 2
  br i1 %t3104, label %argok806, label %arityerr805
arityerr805:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.268)
  unreachable
argok806:
  %t3105 = call i64 @rt_null_p(i64 %a0)
  %t3106 = icmp ne i64 %t3105, 1
  br i1 %t3106, label %then807, label %else808
then807:
  %t3107 = and i64 %self, -8
  %t3108 = inttoptr i64 %t3107 to ptr
  %t3109 = getelementptr i64, ptr %t3108, i64 1
  %t3110 = load i64, ptr %t3109
  ret i64 %t3110
else808:
  %t3111 = and i64 %self, -8
  %t3112 = inttoptr i64 %t3111 to ptr
  %t3113 = getelementptr i64, ptr %t3112, i64 1
  %t3114 = load i64, ptr %t3113
  %t3115 = call i64 @rt_car(i64 %a0)
  %t3116 = call i64 @rt_vector_set(i64 %t3114, i64 %a1, i64 %t3115)
  %t3117 = call i64 @rt_cdr(i64 %a0)
  %t3118 = or i64 %a1, 8
  %t3119 = and i64 %t3118, 7
  %t3120 = icmp eq i64 %t3119, 0
  br i1 %t3120, label %fixfast809, label %fixslow810
fixfast809:
  %t3121 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t3122 = extractvalue {i64, i1} %t3121, 0
  %t3123 = extractvalue {i64, i1} %t3121, 1
  br i1 %t3123, label %fixslow810, label %fixmerge811
fixslow810:
  %t3124 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge811
fixmerge811:
  %t3125 = phi i64 [ %t3122, %fixfast809 ], [ %t3124, %fixslow810 ]
  %t3126 = musttail call fastcc i64 @"scheme.base:code_730"(i64 %self, i64 2, i64 %t3117, i64 %t3125, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3126
}

define fastcc i64 @"scheme.base:code:list->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3127 = icmp eq i64 %argc, 1
  br i1 %t3127, label %argok813, label %arityerr812
arityerr812:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.270)
  unreachable
argok813:
  %t3128 = load i64, ptr @"scheme.base:length"
  call void @rt_check_callable(i64 %t3128)
  %t3129 = and i64 %t3128, -8
  %t3130 = inttoptr i64 %t3129 to ptr
  %t3131 = load i64, ptr %t3130
  %t3132 = inttoptr i64 %t3131 to ptr
  %t3133 = call fastcc i64%t3132(i64 %t3128, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3134 = call i64 @rt_make_vector(i64 %t3133, i64 0)
  %t3135 = call ptr @rt_alloc_words(i64 3)
  %t3136 = ptrtoint ptr %t3135 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_730" to i64), ptr %t3135
  %t3137 = or i64 %t3136, 4
  %t3138 = getelementptr i64, ptr %t3135, i64 1
  store i64 %t3134, ptr %t3138
  %t3139 = getelementptr i64, ptr %t3135, i64 2
  store i64 %t3137, ptr %t3139
  %t3140 = musttail call fastcc i64 @"scheme.base:code_730"(i64 %t3137, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3140
}

define fastcc i64 @"scheme.base:code:vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3144 = icmp sge i64 %argc, 0
  br i1 %t3144, label %argok815, label %arityerr814
arityerr814:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.272)
  unreachable
argok815:
  %t3145 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3145
  %t3146 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3146
  %t3147 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3147
  %t3148 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3148
  %t3149 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3149
  %t3150 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3150
  %t3151 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3151
  %t3152 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3152
  %t3153 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3154 = load i64, ptr @"scheme.base:list->vector"
  call void @rt_check_callable(i64 %t3154)
  %t3155 = and i64 %t3154, -8
  %t3156 = inttoptr i64 %t3155 to ptr
  %t3157 = load i64, ptr %t3156
  %t3158 = inttoptr i64 %t3157 to ptr
  %t3159 = musttail call fastcc i64 %t3158(i64 %t3154, i64 1, i64 %t3153, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3159
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3160 = load i64, ptr @"scheme.base:list->vector"
  call void @rt_check_callable(i64 %t3160)
  %t3161 = and i64 %t3160, -8
  %t3162 = inttoptr i64 %t3161 to ptr
  %t3163 = load i64, ptr %t3162
  %t3164 = inttoptr i64 %t3163 to ptr
  %t3165 = musttail call fastcc i64 %t3164(i64 %t3160, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3165
}

define fastcc i64 @"scheme.base:code:bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3169 = icmp sge i64 %argc, 0
  br i1 %t3169, label %argok817, label %arityerr816
arityerr816:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.274)
  unreachable
argok817:
  %t3170 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3170
  %t3171 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3171
  %t3172 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3172
  %t3173 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3173
  %t3174 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3174
  %t3175 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3175
  %t3176 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3176
  %t3177 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3177
  %t3178 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3179 = load i64, ptr @"emit.internal:list->bytevector"
  %t3180 = musttail call fastcc i64 @"emit.internal:code:list->bytevector"(i64 %t3179, i64 1, i64 %t3178, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3180
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3181 = load i64, ptr @"emit.internal:list->bytevector"
  %t3182 = musttail call fastcc i64 @"emit.internal:code:list->bytevector"(i64 %t3181, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3182
}

define fastcc i64 @"scheme.base:code:rng-start"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3186 = icmp eq i64 %argc, 1
  br i1 %t3186, label %argok819, label %arityerr818
arityerr818:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.276)
  unreachable
argok819:
  %t3187 = call i64 @rt_pair_p(i64 %a0)
  %t3188 = icmp ne i64 %t3187, 1
  br i1 %t3188, label %then820, label %else821
then820:
  %t3189 = call i64 @rt_car(i64 %a0)
  ret i64 %t3189
else821:
  ret i64 0
}

define fastcc i64 @"scheme.base:code:rng-end"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3193 = icmp eq i64 %argc, 2
  br i1 %t3193, label %argok823, label %arityerr822
arityerr822:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.278)
  unreachable
argok823:
  %t3194 = call i64 @rt_pair_p(i64 %a0)
  %t3195 = icmp ne i64 %t3194, 1
  br i1 %t3195, label %then824, label %else825
then824:
  %t3196 = call i64 @rt_cdr(i64 %a0)
  %t3197 = call i64 @rt_pair_p(i64 %t3196)
  br label %merge826
else825:
  br label %merge826
merge826:
  %t3198 = phi i64 [ %t3197, %then824 ], [ 1, %else825 ]
  %t3199 = icmp ne i64 %t3198, 1
  br i1 %t3199, label %then827, label %else828
then827:
  %t3200 = call i64 @rt_cdr(i64 %a0)
  %t3201 = call i64 @rt_car(i64 %t3200)
  ret i64 %t3201
else828:
  ret i64 %a1
}

define fastcc i64 @"scheme.base:code:rng-check"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3205 = icmp eq i64 %argc, 4
  br i1 %t3205, label %argok830, label %arityerr829
arityerr829:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.280)
  unreachable
argok830:
  %t3206 = or i64 0, %a1
  %t3207 = and i64 %t3206, 7
  %t3208 = icmp eq i64 %t3207, 0
  br i1 %t3208, label %fixfast831, label %fixslow832
fixfast831:
  %t3209 = icmp slt i64 0, %a1
  %t3210 = select i1 %t3209, i64 257, i64 1
  br label %fixmerge833
fixslow832:
  %t3211 = call i64 @rt_lt(i64 0, i64 %a1)
  br label %fixmerge833
fixmerge833:
  %t3212 = phi i64 [ %t3210, %fixfast831 ], [ %t3211, %fixslow832 ]
  %t3213 = icmp ne i64 %t3212, 1
  br i1 %t3213, label %then834, label %else835
then834:
  br label %merge836
else835:
  %t3214 = or i64 0, %a1
  %t3215 = and i64 %t3214, 7
  %t3216 = icmp eq i64 %t3215, 0
  br i1 %t3216, label %fixfast837, label %fixslow838
fixfast837:
  %t3217 = icmp eq i64 0, %a1
  %t3218 = select i1 %t3217, i64 257, i64 1
  br label %fixmerge839
fixslow838:
  %t3219 = call i64 @rt_num_eq(i64 0, i64 %a1)
  br label %fixmerge839
fixmerge839:
  %t3220 = phi i64 [ %t3218, %fixfast837 ], [ %t3219, %fixslow838 ]
  br label %merge836
merge836:
  %t3221 = phi i64 [ 257, %then834 ], [ %t3220, %fixmerge839 ]
  %t3222 = icmp ne i64 %t3221, 1
  br i1 %t3222, label %then840, label %else841
then840:
  %t3223 = or i64 %a1, %a2
  %t3224 = and i64 %t3223, 7
  %t3225 = icmp eq i64 %t3224, 0
  br i1 %t3225, label %fixfast843, label %fixslow844
fixfast843:
  %t3226 = icmp slt i64 %a1, %a2
  %t3227 = select i1 %t3226, i64 257, i64 1
  br label %fixmerge845
fixslow844:
  %t3228 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge845
fixmerge845:
  %t3229 = phi i64 [ %t3227, %fixfast843 ], [ %t3228, %fixslow844 ]
  %t3230 = icmp ne i64 %t3229, 1
  br i1 %t3230, label %then846, label %else847
then846:
  br label %merge848
else847:
  %t3231 = or i64 %a1, %a2
  %t3232 = and i64 %t3231, 7
  %t3233 = icmp eq i64 %t3232, 0
  br i1 %t3233, label %fixfast849, label %fixslow850
fixfast849:
  %t3234 = icmp eq i64 %a1, %a2
  %t3235 = select i1 %t3234, i64 257, i64 1
  br label %fixmerge851
fixslow850:
  %t3236 = call i64 @rt_num_eq(i64 %a1, i64 %a2)
  br label %fixmerge851
fixmerge851:
  %t3237 = phi i64 [ %t3235, %fixfast849 ], [ %t3236, %fixslow850 ]
  br label %merge848
merge848:
  %t3238 = phi i64 [ 257, %then846 ], [ %t3237, %fixmerge851 ]
  %t3239 = icmp ne i64 %t3238, 1
  br i1 %t3239, label %then852, label %else853
then852:
  %t3240 = or i64 %a2, %a3
  %t3241 = and i64 %t3240, 7
  %t3242 = icmp eq i64 %t3241, 0
  br i1 %t3242, label %fixfast855, label %fixslow856
fixfast855:
  %t3243 = icmp slt i64 %a2, %a3
  %t3244 = select i1 %t3243, i64 257, i64 1
  br label %fixmerge857
fixslow856:
  %t3245 = call i64 @rt_lt(i64 %a2, i64 %a3)
  br label %fixmerge857
fixmerge857:
  %t3246 = phi i64 [ %t3244, %fixfast855 ], [ %t3245, %fixslow856 ]
  %t3247 = icmp ne i64 %t3246, 1
  br i1 %t3247, label %then858, label %else859
then858:
  br label %merge860
else859:
  %t3248 = or i64 %a2, %a3
  %t3249 = and i64 %t3248, 7
  %t3250 = icmp eq i64 %t3249, 0
  br i1 %t3250, label %fixfast861, label %fixslow862
fixfast861:
  %t3251 = icmp eq i64 %a2, %a3
  %t3252 = select i1 %t3251, i64 257, i64 1
  br label %fixmerge863
fixslow862:
  %t3253 = call i64 @rt_num_eq(i64 %a2, i64 %a3)
  br label %fixmerge863
fixmerge863:
  %t3254 = phi i64 [ %t3252, %fixfast861 ], [ %t3253, %fixslow862 ]
  br label %merge860
merge860:
  %t3255 = phi i64 [ 257, %then858 ], [ %t3254, %fixmerge863 ]
  br label %merge854
else853:
  br label %merge854
merge854:
  %t3256 = phi i64 [ %t3255, %merge860 ], [ 1, %else853 ]
  br label %merge842
else841:
  br label %merge842
merge842:
  %t3257 = phi i64 [ %t3256, %merge854 ], [ 1, %else841 ]
  %t3258 = icmp ne i64 %t3257, 1
  br i1 %t3258, label %then864, label %else865
then864:
  ret i64 257
else865:
  %t3259 = ptrtoint ptr @.str.obj.282 to i64
  %t3260 = or i64 %t3259, 7
  %t3261 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t3261)
  %t3262 = and i64 %t3261, -8
  %t3263 = inttoptr i64 %t3262 to ptr
  %t3264 = load i64, ptr %t3263
  %t3265 = inttoptr i64 %t3264 to ptr
  %t3266 = musttail call fastcc i64 %t3265(i64 %t3261, i64 5, i64 %t3260, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3266
}

define fastcc i64 @"scheme.base:code:assv"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3270 = icmp eq i64 %argc, 2
  br i1 %t3270, label %argok867, label %arityerr866
arityerr866:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.284)
  unreachable
argok867:
  %t3271 = call i64 @rt_null_p(i64 %a1)
  %t3272 = icmp ne i64 %t3271, 1
  br i1 %t3272, label %then868, label %else869
then868:
  ret i64 1
else869:
  %t3273 = call i64 @rt_car(i64 %a1)
  %t3274 = call i64 @rt_car(i64 %t3273)
  %t3275 = call i64 @rt_eqv_p(i64 %a0, i64 %t3274)
  %t3276 = icmp ne i64 %t3275, 1
  br i1 %t3276, label %then870, label %else871
then870:
  %t3277 = call i64 @rt_car(i64 %a1)
  ret i64 %t3277
else871:
  %t3278 = call i64 @rt_cdr(i64 %a1)
  %t3279 = load i64, ptr @"scheme.base:assv"
  call void @rt_check_callable(i64 %t3279)
  %t3280 = and i64 %t3279, -8
  %t3281 = inttoptr i64 %t3280 to ptr
  %t3282 = load i64, ptr %t3281
  %t3283 = inttoptr i64 %t3282 to ptr
  %t3284 = musttail call fastcc i64 %t3283(i64 %t3279, i64 2, i64 %a0, i64 %t3278, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3284
}

define fastcc i64 @"scheme.base:code_764"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3288 = icmp eq i64 %argc, 2
  br i1 %t3288, label %argok873, label %arityerr872
arityerr872:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.286)
  unreachable
argok873:
  %t3289 = call i64 @rt_pair_p(i64 %a1)
  %t3290 = icmp ne i64 %t3289, 1
  br i1 %t3290, label %then874, label %else875
then874:
  %t3291 = call i64 @rt_car(i64 %a1)
  %t3292 = call i64 @rt_cdr(i64 %a1)
  %t3293 = call i64 @rt_cons(i64 %t3291, i64 %t3292)
  %t3294 = call i64 @rt_set_cdr(i64 %a0, i64 %t3293)
  %t3295 = call i64 @rt_cdr(i64 %a1)
  %t3296 = musttail call fastcc i64 @"scheme.base:code_764"(i64 %self, i64 2, i64 %t3293, i64 %t3295, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3296
else875:
  %t3297 = and i64 %self, -8
  %t3298 = inttoptr i64 %t3297 to ptr
  %t3299 = getelementptr i64, ptr %t3298, i64 2
  %t3300 = load i64, ptr %t3299
  ret i64 %t3300
}

define fastcc i64 @"scheme.base:code:list-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3301 = icmp eq i64 %argc, 1
  br i1 %t3301, label %argok877, label %arityerr876
arityerr876:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.288)
  unreachable
argok877:
  %t3302 = call i64 @rt_pair_p(i64 %a0)
  %t3303 = icmp ne i64 %t3302, 1
  br i1 %t3303, label %then878, label %else879
then878:
  %t3304 = call i64 @rt_car(i64 %a0)
  %t3305 = call i64 @rt_cdr(i64 %a0)
  %t3306 = call i64 @rt_cons(i64 %t3304, i64 %t3305)
  %t3307 = call ptr @rt_alloc_words(i64 3)
  %t3308 = ptrtoint ptr %t3307 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_764" to i64), ptr %t3307
  %t3309 = or i64 %t3308, 4
  %t3310 = getelementptr i64, ptr %t3307, i64 1
  store i64 %t3309, ptr %t3310
  %t3311 = getelementptr i64, ptr %t3307, i64 2
  store i64 %t3306, ptr %t3311
  %t3312 = call i64 @rt_cdr(i64 %a0)
  %t3313 = musttail call fastcc i64 @"scheme.base:code_764"(i64 %t3309, i64 2, i64 %t3306, i64 %t3312, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3313
else879:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:boolean=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3317 = icmp sge i64 %argc, 2
  br i1 %t3317, label %argok881, label %arityerr880
arityerr880:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.290)
  unreachable
argok881:
  %t3318 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3318
  %t3319 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3319
  %t3320 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3320
  %t3321 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3321
  %t3322 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3322
  %t3323 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3323
  %t3324 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3324
  %t3325 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3325
  %t3326 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t3327 = call i64 @rt_cons(i64 %a1, i64 %t3326)
  %t3328 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3328)
  %t3329 = and i64 %t3328, -8
  %t3330 = inttoptr i64 %t3329 to ptr
  %t3331 = load i64, ptr %t3330
  %t3332 = inttoptr i64 %t3331 to ptr
  %t3333 = musttail call fastcc i64 %t3332(i64 %t3328, i64 2, i64 %a0, i64 %t3327, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3333
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cboolean=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3334 = call i64 @rt_cons(i64 %a1, i64 2)
  %t3335 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3335)
  %t3336 = and i64 %t3335, -8
  %t3337 = inttoptr i64 %t3336 to ptr
  %t3338 = load i64, ptr %t3337
  %t3339 = inttoptr i64 %t3338 to ptr
  %t3340 = musttail call fastcc i64 %t3339(i64 %t3335, i64 2, i64 %a0, i64 %t3334, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3340
}

define fastcc i64 @"scheme.base:code:symbol=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3344 = icmp sge i64 %argc, 2
  br i1 %t3344, label %argok883, label %arityerr882
arityerr882:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.292)
  unreachable
argok883:
  %t3345 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3345
  %t3346 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3346
  %t3347 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3347
  %t3348 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3348
  %t3349 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3349
  %t3350 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3350
  %t3351 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3351
  %t3352 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3352
  %t3353 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t3354 = call i64 @rt_cons(i64 %a1, i64 %t3353)
  %t3355 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3355)
  %t3356 = and i64 %t3355, -8
  %t3357 = inttoptr i64 %t3356 to ptr
  %t3358 = load i64, ptr %t3357
  %t3359 = inttoptr i64 %t3358 to ptr
  %t3360 = musttail call fastcc i64 %t3359(i64 %t3355, i64 2, i64 %a0, i64 %t3354, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3360
}

define fastcc i64 @"min-entry:$scheme.base$ccode$csymbol=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3361 = call i64 @rt_cons(i64 %a1, i64 2)
  %t3362 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3362)
  %t3363 = and i64 %t3362, -8
  %t3364 = inttoptr i64 %t3363 to ptr
  %t3365 = load i64, ptr %t3364
  %t3366 = inttoptr i64 %t3365 to ptr
  %t3367 = musttail call fastcc i64 %t3366(i64 %t3362, i64 2, i64 %a0, i64 %t3361, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3367
}

define fastcc i64 @"scheme.base:code:eqv-chain?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3371 = icmp eq i64 %argc, 2
  br i1 %t3371, label %argok885, label %arityerr884
arityerr884:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.294)
  unreachable
argok885:
  %t3372 = call i64 @rt_null_p(i64 %a1)
  %t3373 = icmp ne i64 %t3372, 1
  br i1 %t3373, label %then886, label %else887
then886:
  ret i64 257
else887:
  %t3374 = call i64 @rt_car(i64 %a1)
  %t3375 = call i64 @rt_eqv_p(i64 %a0, i64 %t3374)
  %t3376 = icmp ne i64 %t3375, 1
  br i1 %t3376, label %then888, label %else889
then888:
  %t3377 = call i64 @rt_car(i64 %a1)
  %t3378 = call i64 @rt_cdr(i64 %a1)
  %t3379 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3379)
  %t3380 = and i64 %t3379, -8
  %t3381 = inttoptr i64 %t3380 to ptr
  %t3382 = load i64, ptr %t3381
  %t3383 = inttoptr i64 %t3382 to ptr
  %t3384 = musttail call fastcc i64 %t3383(i64 %t3379, i64 2, i64 %t3377, i64 %t3378, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3384
else889:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_800"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3388 = icmp eq i64 %argc, 1
  br i1 %t3388, label %argok891, label %arityerr890
arityerr890:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.296)
  unreachable
argok891:
  %t3389 = and i64 %self, -8
  %t3390 = inttoptr i64 %t3389 to ptr
  %t3391 = getelementptr i64, ptr %t3390, i64 1
  %t3392 = load i64, ptr %t3391
  %t3393 = or i64 %a0, %t3392
  %t3394 = and i64 %t3393, 7
  %t3395 = icmp eq i64 %t3394, 0
  br i1 %t3395, label %fixfast892, label %fixslow893
fixfast892:
  %t3396 = icmp eq i64 %a0, %t3392
  %t3397 = select i1 %t3396, i64 257, i64 1
  br label %fixmerge894
fixslow893:
  %t3398 = call i64 @rt_num_eq(i64 %a0, i64 %t3392)
  br label %fixmerge894
fixmerge894:
  %t3399 = phi i64 [ %t3397, %fixfast892 ], [ %t3398, %fixslow893 ]
  %t3400 = icmp ne i64 %t3399, 1
  br i1 %t3400, label %then895, label %else896
then895:
  %t3401 = and i64 %self, -8
  %t3402 = inttoptr i64 %t3401 to ptr
  %t3403 = getelementptr i64, ptr %t3402, i64 2
  %t3404 = load i64, ptr %t3403
  %t3405 = or i64 %a0, %t3404
  %t3406 = and i64 %t3405, 7
  %t3407 = icmp eq i64 %t3406, 0
  br i1 %t3407, label %fixfast898, label %fixslow899
fixfast898:
  %t3408 = icmp eq i64 %a0, %t3404
  %t3409 = select i1 %t3408, i64 257, i64 1
  br label %fixmerge900
fixslow899:
  %t3410 = call i64 @rt_num_eq(i64 %a0, i64 %t3404)
  br label %fixmerge900
fixmerge900:
  %t3411 = phi i64 [ %t3409, %fixfast898 ], [ %t3410, %fixslow899 ]
  br label %merge897
else896:
  br label %merge897
merge897:
  %t3412 = phi i64 [ %t3411, %fixmerge900 ], [ 1, %else896 ]
  %t3413 = icmp ne i64 %t3412, 1
  br i1 %t3413, label %then901, label %else902
then901:
  ret i64 0
else902:
  %t3414 = and i64 %self, -8
  %t3415 = inttoptr i64 %t3414 to ptr
  %t3416 = getelementptr i64, ptr %t3415, i64 1
  %t3417 = load i64, ptr %t3416
  %t3418 = or i64 %a0, %t3417
  %t3419 = and i64 %t3418, 7
  %t3420 = icmp eq i64 %t3419, 0
  br i1 %t3420, label %fixfast903, label %fixslow904
fixfast903:
  %t3421 = icmp eq i64 %a0, %t3417
  %t3422 = select i1 %t3421, i64 257, i64 1
  br label %fixmerge905
fixslow904:
  %t3423 = call i64 @rt_num_eq(i64 %a0, i64 %t3417)
  br label %fixmerge905
fixmerge905:
  %t3424 = phi i64 [ %t3422, %fixfast903 ], [ %t3423, %fixslow904 ]
  %t3425 = icmp ne i64 %t3424, 1
  br i1 %t3425, label %then906, label %else907
then906:
  ret i64 -8
else907:
  %t3426 = and i64 %self, -8
  %t3427 = inttoptr i64 %t3426 to ptr
  %t3428 = getelementptr i64, ptr %t3427, i64 2
  %t3429 = load i64, ptr %t3428
  %t3430 = or i64 %a0, %t3429
  %t3431 = and i64 %t3430, 7
  %t3432 = icmp eq i64 %t3431, 0
  br i1 %t3432, label %fixfast908, label %fixslow909
fixfast908:
  %t3433 = icmp eq i64 %a0, %t3429
  %t3434 = select i1 %t3433, i64 257, i64 1
  br label %fixmerge910
fixslow909:
  %t3435 = call i64 @rt_num_eq(i64 %a0, i64 %t3429)
  br label %fixmerge910
fixmerge910:
  %t3436 = phi i64 [ %t3434, %fixfast908 ], [ %t3435, %fixslow909 ]
  %t3437 = icmp ne i64 %t3436, 1
  br i1 %t3437, label %then911, label %else912
then911:
  ret i64 8
else912:
  %t3438 = and i64 %self, -8
  %t3439 = inttoptr i64 %t3438 to ptr
  %t3440 = getelementptr i64, ptr %t3439, i64 3
  %t3441 = load i64, ptr %t3440
  %t3442 = call i64 @rt_string_ref(i64 %t3441, i64 %a0)
  %t3443 = call i64 @rt_char_to_integer(i64 %t3442)
  %t3444 = and i64 %self, -8
  %t3445 = inttoptr i64 %t3444 to ptr
  %t3446 = getelementptr i64, ptr %t3445, i64 4
  %t3447 = load i64, ptr %t3446
  %t3448 = call i64 @rt_string_ref(i64 %t3447, i64 %a0)
  %t3449 = call i64 @rt_char_to_integer(i64 %t3448)
  %t3450 = or i64 %t3443, %t3449
  %t3451 = and i64 %t3450, 7
  %t3452 = icmp eq i64 %t3451, 0
  br i1 %t3452, label %fixfast913, label %fixslow914
fixfast913:
  %t3453 = icmp slt i64 %t3443, %t3449
  %t3454 = select i1 %t3453, i64 257, i64 1
  br label %fixmerge915
fixslow914:
  %t3455 = call i64 @rt_lt(i64 %t3443, i64 %t3449)
  br label %fixmerge915
fixmerge915:
  %t3456 = phi i64 [ %t3454, %fixfast913 ], [ %t3455, %fixslow914 ]
  %t3457 = icmp ne i64 %t3456, 1
  br i1 %t3457, label %then916, label %else917
then916:
  ret i64 -8
else917:
  %t3458 = or i64 %t3449, %t3443
  %t3459 = and i64 %t3458, 7
  %t3460 = icmp eq i64 %t3459, 0
  br i1 %t3460, label %fixfast918, label %fixslow919
fixfast918:
  %t3461 = icmp slt i64 %t3449, %t3443
  %t3462 = select i1 %t3461, i64 257, i64 1
  br label %fixmerge920
fixslow919:
  %t3463 = call i64 @rt_lt(i64 %t3449, i64 %t3443)
  br label %fixmerge920
fixmerge920:
  %t3464 = phi i64 [ %t3462, %fixfast918 ], [ %t3463, %fixslow919 ]
  %t3465 = icmp ne i64 %t3464, 1
  br i1 %t3465, label %then921, label %else922
then921:
  ret i64 8
else922:
  %t3466 = or i64 %a0, 8
  %t3467 = and i64 %t3466, 7
  %t3468 = icmp eq i64 %t3467, 0
  br i1 %t3468, label %fixfast923, label %fixslow924
fixfast923:
  %t3469 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3470 = extractvalue {i64, i1} %t3469, 0
  %t3471 = extractvalue {i64, i1} %t3469, 1
  br i1 %t3471, label %fixslow924, label %fixmerge925
fixslow924:
  %t3472 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge925
fixmerge925:
  %t3473 = phi i64 [ %t3470, %fixfast923 ], [ %t3472, %fixslow924 ]
  %t3474 = musttail call fastcc i64 @"scheme.base:code_800"(i64 %self, i64 1, i64 %t3473, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3474
}

define fastcc i64 @"scheme.base:code:str-cmp"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3475 = icmp eq i64 %argc, 2
  br i1 %t3475, label %argok927, label %arityerr926
arityerr926:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.298)
  unreachable
argok927:
  %t3476 = call i64 @rt_string_length(i64 %a0)
  %t3477 = call i64 @rt_string_length(i64 %a1)
  %t3478 = call ptr @rt_alloc_words(i64 6)
  %t3479 = ptrtoint ptr %t3478 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_800" to i64), ptr %t3478
  %t3480 = or i64 %t3479, 4
  %t3481 = getelementptr i64, ptr %t3478, i64 1
  store i64 %t3476, ptr %t3481
  %t3482 = getelementptr i64, ptr %t3478, i64 2
  store i64 %t3477, ptr %t3482
  %t3483 = getelementptr i64, ptr %t3478, i64 3
  store i64 %a0, ptr %t3483
  %t3484 = getelementptr i64, ptr %t3478, i64 4
  store i64 %a1, ptr %t3484
  %t3485 = getelementptr i64, ptr %t3478, i64 5
  store i64 %t3480, ptr %t3485
  %t3486 = musttail call fastcc i64 @"scheme.base:code_800"(i64 %t3480, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3486
}

define fastcc i64 @"scheme.base:code:str-chain?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3490 = icmp eq i64 %argc, 3
  br i1 %t3490, label %argok929, label %arityerr928
arityerr928:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.300)
  unreachable
argok929:
  %t3491 = call i64 @rt_null_p(i64 %a2)
  %t3492 = icmp ne i64 %t3491, 1
  br i1 %t3492, label %then930, label %else931
then930:
  ret i64 257
else931:
  %t3493 = call i64 @rt_car(i64 %a2)
  call void @rt_check_callable(i64 %a0)
  %t3494 = and i64 %a0, -8
  %t3495 = inttoptr i64 %t3494 to ptr
  %t3496 = load i64, ptr %t3495
  %t3497 = inttoptr i64 %t3496 to ptr
  %t3498 = call fastcc i64%t3497(i64 %a0, i64 2, i64 %a1, i64 %t3493, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3499 = icmp ne i64 %t3498, 1
  br i1 %t3499, label %then932, label %else933
then932:
  %t3500 = call i64 @rt_car(i64 %a2)
  %t3501 = call i64 @rt_cdr(i64 %a2)
  %t3502 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3502)
  %t3503 = and i64 %t3502, -8
  %t3504 = inttoptr i64 %t3503 to ptr
  %t3505 = load i64, ptr %t3504
  %t3506 = inttoptr i64 %t3505 to ptr
  %t3507 = musttail call fastcc i64 %t3506(i64 %t3502, i64 3, i64 %a0, i64 %t3500, i64 %t3501, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3507
else933:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:str-chain-list?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3511 = icmp eq i64 %argc, 2
  br i1 %t3511, label %argok935, label %arityerr934
arityerr934:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.302)
  unreachable
argok935:
  %t3512 = call i64 @rt_null_p(i64 %a1)
  %t3513 = icmp ne i64 %t3512, 1
  br i1 %t3513, label %then936, label %else937
then936:
  ret i64 257
else937:
  %t3514 = call i64 @rt_car(i64 %a1)
  %t3515 = call i64 @rt_cdr(i64 %a1)
  %t3516 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3516)
  %t3517 = and i64 %t3516, -8
  %t3518 = inttoptr i64 %t3517 to ptr
  %t3519 = load i64, ptr %t3518
  %t3520 = inttoptr i64 %t3519 to ptr
  %t3521 = musttail call fastcc i64 %t3520(i64 %t3516, i64 3, i64 %a0, i64 %t3514, i64 %t3515, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3521
}

define fastcc i64 @"scheme.base:code_815"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3525 = icmp eq i64 %argc, 2
  br i1 %t3525, label %argok939, label %arityerr938
arityerr938:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok939:
  %t3526 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3526)
  %t3527 = and i64 %t3526, -8
  %t3528 = inttoptr i64 %t3527 to ptr
  %t3529 = load i64, ptr %t3528
  %t3530 = inttoptr i64 %t3529 to ptr
  %t3531 = call fastcc i64%t3530(i64 %t3526, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3532 = or i64 %t3531, 0
  %t3533 = and i64 %t3532, 7
  %t3534 = icmp eq i64 %t3533, 0
  br i1 %t3534, label %fixfast940, label %fixslow941
fixfast940:
  %t3535 = icmp slt i64 %t3531, 0
  %t3536 = select i1 %t3535, i64 257, i64 1
  br label %fixmerge942
fixslow941:
  %t3537 = call i64 @rt_lt(i64 %t3531, i64 0)
  br label %fixmerge942
fixmerge942:
  %t3538 = phi i64 [ %t3536, %fixfast940 ], [ %t3537, %fixslow941 ]
  ret i64 %t3538
}

define fastcc i64 @"scheme.base:code:string<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3539 = icmp sge i64 %argc, 0
  br i1 %t3539, label %argok944, label %arityerr943
arityerr943:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.304)
  unreachable
argok944:
  %t3540 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3540
  %t3541 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3541
  %t3542 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3542
  %t3543 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3543
  %t3544 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3544
  %t3545 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3545
  %t3546 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3546
  %t3547 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3547
  %t3548 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3549 = ptrtoint ptr @"clo.scheme.base:code_815" to i64
  %t3550 = or i64 %t3549, 4
  %t3551 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3551)
  %t3552 = and i64 %t3551, -8
  %t3553 = inttoptr i64 %t3552 to ptr
  %t3554 = load i64, ptr %t3553
  %t3555 = inttoptr i64 %t3554 to ptr
  %t3556 = musttail call fastcc i64 %t3555(i64 %t3551, i64 2, i64 %t3550, i64 %t3548, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3556
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3557 = ptrtoint ptr @"clo.scheme.base:code_815" to i64
  %t3558 = or i64 %t3557, 4
  %t3559 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3559)
  %t3560 = and i64 %t3559, -8
  %t3561 = inttoptr i64 %t3560 to ptr
  %t3562 = load i64, ptr %t3561
  %t3563 = inttoptr i64 %t3562 to ptr
  %t3564 = musttail call fastcc i64 %t3563(i64 %t3559, i64 2, i64 %t3558, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3564
}

define fastcc i64 @"scheme.base:code_823"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3568 = icmp eq i64 %argc, 2
  br i1 %t3568, label %argok946, label %arityerr945
arityerr945:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok946:
  %t3569 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3569)
  %t3570 = and i64 %t3569, -8
  %t3571 = inttoptr i64 %t3570 to ptr
  %t3572 = load i64, ptr %t3571
  %t3573 = inttoptr i64 %t3572 to ptr
  %t3574 = call fastcc i64%t3573(i64 %t3569, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3575 = or i64 0, %t3574
  %t3576 = and i64 %t3575, 7
  %t3577 = icmp eq i64 %t3576, 0
  br i1 %t3577, label %fixfast947, label %fixslow948
fixfast947:
  %t3578 = icmp slt i64 0, %t3574
  %t3579 = select i1 %t3578, i64 257, i64 1
  br label %fixmerge949
fixslow948:
  %t3580 = call i64 @rt_lt(i64 0, i64 %t3574)
  br label %fixmerge949
fixmerge949:
  %t3581 = phi i64 [ %t3579, %fixfast947 ], [ %t3580, %fixslow948 ]
  ret i64 %t3581
}

define fastcc i64 @"scheme.base:code:string>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3582 = icmp sge i64 %argc, 0
  br i1 %t3582, label %argok951, label %arityerr950
arityerr950:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.306)
  unreachable
argok951:
  %t3583 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3583
  %t3584 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3584
  %t3585 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3585
  %t3586 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3586
  %t3587 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3587
  %t3588 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3588
  %t3589 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3589
  %t3590 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3590
  %t3591 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3592 = ptrtoint ptr @"clo.scheme.base:code_823" to i64
  %t3593 = or i64 %t3592, 4
  %t3594 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3594)
  %t3595 = and i64 %t3594, -8
  %t3596 = inttoptr i64 %t3595 to ptr
  %t3597 = load i64, ptr %t3596
  %t3598 = inttoptr i64 %t3597 to ptr
  %t3599 = musttail call fastcc i64 %t3598(i64 %t3594, i64 2, i64 %t3593, i64 %t3591, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3599
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3600 = ptrtoint ptr @"clo.scheme.base:code_823" to i64
  %t3601 = or i64 %t3600, 4
  %t3602 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3602)
  %t3603 = and i64 %t3602, -8
  %t3604 = inttoptr i64 %t3603 to ptr
  %t3605 = load i64, ptr %t3604
  %t3606 = inttoptr i64 %t3605 to ptr
  %t3607 = musttail call fastcc i64 %t3606(i64 %t3602, i64 2, i64 %t3601, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3607
}

define fastcc i64 @"scheme.base:code_831"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3611 = icmp eq i64 %argc, 2
  br i1 %t3611, label %argok953, label %arityerr952
arityerr952:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok953:
  %t3612 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3612)
  %t3613 = and i64 %t3612, -8
  %t3614 = inttoptr i64 %t3613 to ptr
  %t3615 = load i64, ptr %t3614
  %t3616 = inttoptr i64 %t3615 to ptr
  %t3617 = call fastcc i64%t3616(i64 %t3612, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3618 = or i64 0, %t3617
  %t3619 = and i64 %t3618, 7
  %t3620 = icmp eq i64 %t3619, 0
  br i1 %t3620, label %fixfast954, label %fixslow955
fixfast954:
  %t3621 = icmp slt i64 0, %t3617
  %t3622 = select i1 %t3621, i64 257, i64 1
  br label %fixmerge956
fixslow955:
  %t3623 = call i64 @rt_lt(i64 0, i64 %t3617)
  br label %fixmerge956
fixmerge956:
  %t3624 = phi i64 [ %t3622, %fixfast954 ], [ %t3623, %fixslow955 ]
  %t3625 = call i64 @rt_not(i64 %t3624)
  ret i64 %t3625
}

define fastcc i64 @"scheme.base:code:string<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3626 = icmp sge i64 %argc, 0
  br i1 %t3626, label %argok958, label %arityerr957
arityerr957:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.308)
  unreachable
argok958:
  %t3627 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3627
  %t3628 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3628
  %t3629 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3629
  %t3630 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3630
  %t3631 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3631
  %t3632 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3632
  %t3633 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3633
  %t3634 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3634
  %t3635 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3636 = ptrtoint ptr @"clo.scheme.base:code_831" to i64
  %t3637 = or i64 %t3636, 4
  %t3638 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3638)
  %t3639 = and i64 %t3638, -8
  %t3640 = inttoptr i64 %t3639 to ptr
  %t3641 = load i64, ptr %t3640
  %t3642 = inttoptr i64 %t3641 to ptr
  %t3643 = musttail call fastcc i64 %t3642(i64 %t3638, i64 2, i64 %t3637, i64 %t3635, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3643
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3644 = ptrtoint ptr @"clo.scheme.base:code_831" to i64
  %t3645 = or i64 %t3644, 4
  %t3646 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3646)
  %t3647 = and i64 %t3646, -8
  %t3648 = inttoptr i64 %t3647 to ptr
  %t3649 = load i64, ptr %t3648
  %t3650 = inttoptr i64 %t3649 to ptr
  %t3651 = musttail call fastcc i64 %t3650(i64 %t3646, i64 2, i64 %t3645, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3651
}

define fastcc i64 @"scheme.base:code_839"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3655 = icmp eq i64 %argc, 2
  br i1 %t3655, label %argok960, label %arityerr959
arityerr959:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok960:
  %t3656 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3656)
  %t3657 = and i64 %t3656, -8
  %t3658 = inttoptr i64 %t3657 to ptr
  %t3659 = load i64, ptr %t3658
  %t3660 = inttoptr i64 %t3659 to ptr
  %t3661 = call fastcc i64%t3660(i64 %t3656, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3662 = or i64 %t3661, 0
  %t3663 = and i64 %t3662, 7
  %t3664 = icmp eq i64 %t3663, 0
  br i1 %t3664, label %fixfast961, label %fixslow962
fixfast961:
  %t3665 = icmp slt i64 %t3661, 0
  %t3666 = select i1 %t3665, i64 257, i64 1
  br label %fixmerge963
fixslow962:
  %t3667 = call i64 @rt_lt(i64 %t3661, i64 0)
  br label %fixmerge963
fixmerge963:
  %t3668 = phi i64 [ %t3666, %fixfast961 ], [ %t3667, %fixslow962 ]
  %t3669 = call i64 @rt_not(i64 %t3668)
  ret i64 %t3669
}

define fastcc i64 @"scheme.base:code:string>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3670 = icmp sge i64 %argc, 0
  br i1 %t3670, label %argok965, label %arityerr964
arityerr964:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.310)
  unreachable
argok965:
  %t3671 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3671
  %t3672 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3672
  %t3673 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3673
  %t3674 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3674
  %t3675 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3675
  %t3676 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3676
  %t3677 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3677
  %t3678 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3678
  %t3679 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3680 = ptrtoint ptr @"clo.scheme.base:code_839" to i64
  %t3681 = or i64 %t3680, 4
  %t3682 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3682)
  %t3683 = and i64 %t3682, -8
  %t3684 = inttoptr i64 %t3683 to ptr
  %t3685 = load i64, ptr %t3684
  %t3686 = inttoptr i64 %t3685 to ptr
  %t3687 = musttail call fastcc i64 %t3686(i64 %t3682, i64 2, i64 %t3681, i64 %t3679, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3687
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3688 = ptrtoint ptr @"clo.scheme.base:code_839" to i64
  %t3689 = or i64 %t3688, 4
  %t3690 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3690)
  %t3691 = and i64 %t3690, -8
  %t3692 = inttoptr i64 %t3691 to ptr
  %t3693 = load i64, ptr %t3692
  %t3694 = inttoptr i64 %t3693 to ptr
  %t3695 = musttail call fastcc i64 %t3694(i64 %t3690, i64 2, i64 %t3689, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3695
}

define fastcc i64 @"scheme.base:code_852"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3699 = icmp eq i64 %argc, 2
  br i1 %t3699, label %argok967, label %arityerr966
arityerr966:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.312)
  unreachable
argok967:
  %t3700 = and i64 %self, -8
  %t3701 = inttoptr i64 %t3700 to ptr
  %t3702 = getelementptr i64, ptr %t3701, i64 1
  %t3703 = load i64, ptr %t3702
  %t3704 = or i64 %a0, %t3703
  %t3705 = and i64 %t3704, 7
  %t3706 = icmp eq i64 %t3705, 0
  br i1 %t3706, label %fixfast968, label %fixslow969
fixfast968:
  %t3707 = icmp slt i64 %a0, %t3703
  %t3708 = select i1 %t3707, i64 257, i64 1
  br label %fixmerge970
fixslow969:
  %t3709 = call i64 @rt_lt(i64 %a0, i64 %t3703)
  br label %fixmerge970
fixmerge970:
  %t3710 = phi i64 [ %t3708, %fixfast968 ], [ %t3709, %fixslow969 ]
  %t3711 = icmp ne i64 %t3710, 1
  br i1 %t3711, label %then971, label %else972
then971:
  ret i64 %a1
else972:
  %t3712 = or i64 %a0, 8
  %t3713 = and i64 %t3712, 7
  %t3714 = icmp eq i64 %t3713, 0
  br i1 %t3714, label %fixfast973, label %fixslow974
fixfast973:
  %t3715 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t3716 = extractvalue {i64, i1} %t3715, 0
  %t3717 = extractvalue {i64, i1} %t3715, 1
  br i1 %t3717, label %fixslow974, label %fixmerge975
fixslow974:
  %t3718 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge975
fixmerge975:
  %t3719 = phi i64 [ %t3716, %fixfast973 ], [ %t3718, %fixslow974 ]
  %t3720 = and i64 %self, -8
  %t3721 = inttoptr i64 %t3720 to ptr
  %t3722 = getelementptr i64, ptr %t3721, i64 3
  %t3723 = load i64, ptr %t3722
  %t3724 = call i64 @rt_vector_ref(i64 %t3723, i64 %a0)
  %t3725 = call i64 @rt_cons(i64 %t3724, i64 %a1)
  %t3726 = musttail call fastcc i64 @"scheme.base:code_852"(i64 %self, i64 2, i64 %t3719, i64 %t3725, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3726
}

define fastcc i64 @"scheme.base:code:vector->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3727 = icmp sge i64 %argc, 1
  br i1 %t3727, label %argok977, label %arityerr976
arityerr976:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.314)
  unreachable
argok977:
  %t3728 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3728
  %t3729 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3729
  %t3730 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3730
  %t3731 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3731
  %t3732 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3732
  %t3733 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3733
  %t3734 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3734
  %t3735 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3735
  %t3736 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t3737 = call i64 @rt_vector_length(i64 %a0)
  %t3738 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3738)
  %t3739 = and i64 %t3738, -8
  %t3740 = inttoptr i64 %t3739 to ptr
  %t3741 = load i64, ptr %t3740
  %t3742 = inttoptr i64 %t3741 to ptr
  %t3743 = call fastcc i64%t3742(i64 %t3738, i64 1, i64 %t3736, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3744 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3744)
  %t3745 = and i64 %t3744, -8
  %t3746 = inttoptr i64 %t3745 to ptr
  %t3747 = load i64, ptr %t3746
  %t3748 = inttoptr i64 %t3747 to ptr
  %t3749 = call fastcc i64%t3748(i64 %t3744, i64 2, i64 %t3736, i64 %t3737, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3750 = load i64, ptr @.sym.slot.316
  %t3751 = icmp eq i64 %t3750, 0
  br i1 %t3751, label %intern978, label %interned979
intern978:
  %t3752 = call i64 @rt_intern(ptr @.str.sym.315)
  store i64 %t3752, ptr @.sym.slot.316
  br label %interned979
interned979:
  %t3753 = phi i64 [ %t3750, %argok977 ], [ %t3752, %intern978 ]
  %t3754 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3754)
  %t3755 = and i64 %t3754, -8
  %t3756 = inttoptr i64 %t3755 to ptr
  %t3757 = load i64, ptr %t3756
  %t3758 = inttoptr i64 %t3757 to ptr
  %t3759 = call fastcc i64%t3758(i64 %t3754, i64 4, i64 %t3753, i64 %t3743, i64 %t3749, i64 %t3737, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3760 = call ptr @rt_alloc_words(i64 4)
  %t3761 = ptrtoint ptr %t3760 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_852" to i64), ptr %t3760
  %t3762 = or i64 %t3761, 4
  %t3763 = getelementptr i64, ptr %t3760, i64 1
  store i64 %t3743, ptr %t3763
  %t3764 = getelementptr i64, ptr %t3760, i64 2
  store i64 %t3762, ptr %t3764
  %t3765 = getelementptr i64, ptr %t3760, i64 3
  store i64 %a0, ptr %t3765
  %t3766 = or i64 %t3749, 8
  %t3767 = and i64 %t3766, 7
  %t3768 = icmp eq i64 %t3767, 0
  br i1 %t3768, label %fixfast980, label %fixslow981
fixfast980:
  %t3769 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3749, i64 8)
  %t3770 = extractvalue {i64, i1} %t3769, 0
  %t3771 = extractvalue {i64, i1} %t3769, 1
  br i1 %t3771, label %fixslow981, label %fixmerge982
fixslow981:
  %t3772 = call i64 @rt_sub(i64 %t3749, i64 8)
  br label %fixmerge982
fixmerge982:
  %t3773 = phi i64 [ %t3770, %fixfast980 ], [ %t3772, %fixslow981 ]
  %t3774 = musttail call fastcc i64 @"scheme.base:code_852"(i64 %t3762, i64 2, i64 %t3773, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3774
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3775 = call i64 @rt_vector_length(i64 %a0)
  %t3776 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3776)
  %t3777 = and i64 %t3776, -8
  %t3778 = inttoptr i64 %t3777 to ptr
  %t3779 = load i64, ptr %t3778
  %t3780 = inttoptr i64 %t3779 to ptr
  %t3781 = call fastcc i64%t3780(i64 %t3776, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3782 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3782)
  %t3783 = and i64 %t3782, -8
  %t3784 = inttoptr i64 %t3783 to ptr
  %t3785 = load i64, ptr %t3784
  %t3786 = inttoptr i64 %t3785 to ptr
  %t3787 = call fastcc i64%t3786(i64 %t3782, i64 2, i64 2, i64 %t3775, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3788 = load i64, ptr @.sym.slot.316
  %t3789 = icmp eq i64 %t3788, 0
  br i1 %t3789, label %intern983, label %interned984
intern983:
  %t3790 = call i64 @rt_intern(ptr @.str.sym.315)
  store i64 %t3790, ptr @.sym.slot.316
  br label %interned984
interned984:
  %t3791 = phi i64 [ %t3788, %entry ], [ %t3790, %intern983 ]
  %t3792 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3792)
  %t3793 = and i64 %t3792, -8
  %t3794 = inttoptr i64 %t3793 to ptr
  %t3795 = load i64, ptr %t3794
  %t3796 = inttoptr i64 %t3795 to ptr
  %t3797 = call fastcc i64%t3796(i64 %t3792, i64 4, i64 %t3791, i64 %t3781, i64 %t3787, i64 %t3775, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3798 = call ptr @rt_alloc_words(i64 4)
  %t3799 = ptrtoint ptr %t3798 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_852" to i64), ptr %t3798
  %t3800 = or i64 %t3799, 4
  %t3801 = getelementptr i64, ptr %t3798, i64 1
  store i64 %t3781, ptr %t3801
  %t3802 = getelementptr i64, ptr %t3798, i64 2
  store i64 %t3800, ptr %t3802
  %t3803 = getelementptr i64, ptr %t3798, i64 3
  store i64 %a0, ptr %t3803
  %t3804 = or i64 %t3787, 8
  %t3805 = and i64 %t3804, 7
  %t3806 = icmp eq i64 %t3805, 0
  br i1 %t3806, label %fixfast985, label %fixslow986
fixfast985:
  %t3807 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3787, i64 8)
  %t3808 = extractvalue {i64, i1} %t3807, 0
  %t3809 = extractvalue {i64, i1} %t3807, 1
  br i1 %t3809, label %fixslow986, label %fixmerge987
fixslow986:
  %t3810 = call i64 @rt_sub(i64 %t3787, i64 8)
  br label %fixmerge987
fixmerge987:
  %t3811 = phi i64 [ %t3808, %fixfast985 ], [ %t3810, %fixslow986 ]
  %t3812 = musttail call fastcc i64 @"scheme.base:code_852"(i64 %t3800, i64 2, i64 %t3811, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3812
}

define fastcc i64 @"scheme.base:code_865"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3816 = icmp eq i64 %argc, 1
  br i1 %t3816, label %argok989, label %arityerr988
arityerr988:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.318)
  unreachable
argok989:
  %t3817 = and i64 %self, -8
  %t3818 = inttoptr i64 %t3817 to ptr
  %t3819 = getelementptr i64, ptr %t3818, i64 1
  %t3820 = load i64, ptr %t3819
  %t3821 = or i64 %a0, %t3820
  %t3822 = and i64 %t3821, 7
  %t3823 = icmp eq i64 %t3822, 0
  br i1 %t3823, label %fixfast990, label %fixslow991
fixfast990:
  %t3824 = icmp eq i64 %a0, %t3820
  %t3825 = select i1 %t3824, i64 257, i64 1
  br label %fixmerge992
fixslow991:
  %t3826 = call i64 @rt_num_eq(i64 %a0, i64 %t3820)
  br label %fixmerge992
fixmerge992:
  %t3827 = phi i64 [ %t3825, %fixfast990 ], [ %t3826, %fixslow991 ]
  %t3828 = icmp ne i64 %t3827, 1
  br i1 %t3828, label %then993, label %else994
then993:
  %t3829 = and i64 %self, -8
  %t3830 = inttoptr i64 %t3829 to ptr
  %t3831 = getelementptr i64, ptr %t3830, i64 2
  %t3832 = load i64, ptr %t3831
  ret i64 %t3832
else994:
  %t3833 = and i64 %self, -8
  %t3834 = inttoptr i64 %t3833 to ptr
  %t3835 = getelementptr i64, ptr %t3834, i64 2
  %t3836 = load i64, ptr %t3835
  %t3837 = and i64 %self, -8
  %t3838 = inttoptr i64 %t3837 to ptr
  %t3839 = getelementptr i64, ptr %t3838, i64 3
  %t3840 = load i64, ptr %t3839
  %t3841 = or i64 %a0, %t3840
  %t3842 = and i64 %t3841, 7
  %t3843 = icmp eq i64 %t3842, 0
  br i1 %t3843, label %fixfast995, label %fixslow996
fixfast995:
  %t3844 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t3840)
  %t3845 = extractvalue {i64, i1} %t3844, 0
  %t3846 = extractvalue {i64, i1} %t3844, 1
  br i1 %t3846, label %fixslow996, label %fixmerge997
fixslow996:
  %t3847 = call i64 @rt_sub(i64 %a0, i64 %t3840)
  br label %fixmerge997
fixmerge997:
  %t3848 = phi i64 [ %t3845, %fixfast995 ], [ %t3847, %fixslow996 ]
  %t3849 = and i64 %self, -8
  %t3850 = inttoptr i64 %t3849 to ptr
  %t3851 = getelementptr i64, ptr %t3850, i64 4
  %t3852 = load i64, ptr %t3851
  %t3853 = call i64 @rt_vector_ref(i64 %t3852, i64 %a0)
  %t3854 = call i64 @rt_vector_set(i64 %t3836, i64 %t3848, i64 %t3853)
  %t3855 = or i64 %a0, 8
  %t3856 = and i64 %t3855, 7
  %t3857 = icmp eq i64 %t3856, 0
  br i1 %t3857, label %fixfast998, label %fixslow999
fixfast998:
  %t3858 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3859 = extractvalue {i64, i1} %t3858, 0
  %t3860 = extractvalue {i64, i1} %t3858, 1
  br i1 %t3860, label %fixslow999, label %fixmerge1000
fixslow999:
  %t3861 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1000
fixmerge1000:
  %t3862 = phi i64 [ %t3859, %fixfast998 ], [ %t3861, %fixslow999 ]
  %t3863 = musttail call fastcc i64 @"scheme.base:code_865"(i64 %self, i64 1, i64 %t3862, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3863
}

define fastcc i64 @"scheme.base:code:vector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3864 = icmp sge i64 %argc, 1
  br i1 %t3864, label %argok1002, label %arityerr1001
arityerr1001:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.320)
  unreachable
argok1002:
  %t3865 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3865
  %t3866 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3866
  %t3867 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3867
  %t3868 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3868
  %t3869 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3869
  %t3870 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3870
  %t3871 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3871
  %t3872 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3872
  %t3873 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t3874 = call i64 @rt_vector_length(i64 %a0)
  %t3875 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3875)
  %t3876 = and i64 %t3875, -8
  %t3877 = inttoptr i64 %t3876 to ptr
  %t3878 = load i64, ptr %t3877
  %t3879 = inttoptr i64 %t3878 to ptr
  %t3880 = call fastcc i64%t3879(i64 %t3875, i64 1, i64 %t3873, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3881 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3881)
  %t3882 = and i64 %t3881, -8
  %t3883 = inttoptr i64 %t3882 to ptr
  %t3884 = load i64, ptr %t3883
  %t3885 = inttoptr i64 %t3884 to ptr
  %t3886 = call fastcc i64%t3885(i64 %t3881, i64 2, i64 %t3873, i64 %t3874, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3887 = load i64, ptr @.sym.slot.322
  %t3888 = icmp eq i64 %t3887, 0
  br i1 %t3888, label %intern1003, label %interned1004
intern1003:
  %t3889 = call i64 @rt_intern(ptr @.str.sym.321)
  store i64 %t3889, ptr @.sym.slot.322
  br label %interned1004
interned1004:
  %t3890 = phi i64 [ %t3887, %argok1002 ], [ %t3889, %intern1003 ]
  %t3891 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3891)
  %t3892 = and i64 %t3891, -8
  %t3893 = inttoptr i64 %t3892 to ptr
  %t3894 = load i64, ptr %t3893
  %t3895 = inttoptr i64 %t3894 to ptr
  %t3896 = call fastcc i64%t3895(i64 %t3891, i64 4, i64 %t3890, i64 %t3880, i64 %t3886, i64 %t3874, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3897 = or i64 %t3886, %t3880
  %t3898 = and i64 %t3897, 7
  %t3899 = icmp eq i64 %t3898, 0
  br i1 %t3899, label %fixfast1005, label %fixslow1006
fixfast1005:
  %t3900 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3886, i64 %t3880)
  %t3901 = extractvalue {i64, i1} %t3900, 0
  %t3902 = extractvalue {i64, i1} %t3900, 1
  br i1 %t3902, label %fixslow1006, label %fixmerge1007
fixslow1006:
  %t3903 = call i64 @rt_sub(i64 %t3886, i64 %t3880)
  br label %fixmerge1007
fixmerge1007:
  %t3904 = phi i64 [ %t3901, %fixfast1005 ], [ %t3903, %fixslow1006 ]
  %t3905 = call i64 @rt_make_vector(i64 %t3904, i64 0)
  %t3906 = call ptr @rt_alloc_words(i64 6)
  %t3907 = ptrtoint ptr %t3906 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_865" to i64), ptr %t3906
  %t3908 = or i64 %t3907, 4
  %t3909 = getelementptr i64, ptr %t3906, i64 1
  store i64 %t3886, ptr %t3909
  %t3910 = getelementptr i64, ptr %t3906, i64 2
  store i64 %t3905, ptr %t3910
  %t3911 = getelementptr i64, ptr %t3906, i64 3
  store i64 %t3880, ptr %t3911
  %t3912 = getelementptr i64, ptr %t3906, i64 4
  store i64 %a0, ptr %t3912
  %t3913 = getelementptr i64, ptr %t3906, i64 5
  store i64 %t3908, ptr %t3913
  %t3914 = musttail call fastcc i64 @"scheme.base:code_865"(i64 %t3908, i64 1, i64 %t3880, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3914
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3915 = call i64 @rt_vector_length(i64 %a0)
  %t3916 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3916)
  %t3917 = and i64 %t3916, -8
  %t3918 = inttoptr i64 %t3917 to ptr
  %t3919 = load i64, ptr %t3918
  %t3920 = inttoptr i64 %t3919 to ptr
  %t3921 = call fastcc i64%t3920(i64 %t3916, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3922 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3922)
  %t3923 = and i64 %t3922, -8
  %t3924 = inttoptr i64 %t3923 to ptr
  %t3925 = load i64, ptr %t3924
  %t3926 = inttoptr i64 %t3925 to ptr
  %t3927 = call fastcc i64%t3926(i64 %t3922, i64 2, i64 2, i64 %t3915, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3928 = load i64, ptr @.sym.slot.322
  %t3929 = icmp eq i64 %t3928, 0
  br i1 %t3929, label %intern1008, label %interned1009
intern1008:
  %t3930 = call i64 @rt_intern(ptr @.str.sym.321)
  store i64 %t3930, ptr @.sym.slot.322
  br label %interned1009
interned1009:
  %t3931 = phi i64 [ %t3928, %entry ], [ %t3930, %intern1008 ]
  %t3932 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3932)
  %t3933 = and i64 %t3932, -8
  %t3934 = inttoptr i64 %t3933 to ptr
  %t3935 = load i64, ptr %t3934
  %t3936 = inttoptr i64 %t3935 to ptr
  %t3937 = call fastcc i64%t3936(i64 %t3932, i64 4, i64 %t3931, i64 %t3921, i64 %t3927, i64 %t3915, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3938 = or i64 %t3927, %t3921
  %t3939 = and i64 %t3938, 7
  %t3940 = icmp eq i64 %t3939, 0
  br i1 %t3940, label %fixfast1010, label %fixslow1011
fixfast1010:
  %t3941 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3927, i64 %t3921)
  %t3942 = extractvalue {i64, i1} %t3941, 0
  %t3943 = extractvalue {i64, i1} %t3941, 1
  br i1 %t3943, label %fixslow1011, label %fixmerge1012
fixslow1011:
  %t3944 = call i64 @rt_sub(i64 %t3927, i64 %t3921)
  br label %fixmerge1012
fixmerge1012:
  %t3945 = phi i64 [ %t3942, %fixfast1010 ], [ %t3944, %fixslow1011 ]
  %t3946 = call i64 @rt_make_vector(i64 %t3945, i64 0)
  %t3947 = call ptr @rt_alloc_words(i64 6)
  %t3948 = ptrtoint ptr %t3947 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_865" to i64), ptr %t3947
  %t3949 = or i64 %t3948, 4
  %t3950 = getelementptr i64, ptr %t3947, i64 1
  store i64 %t3927, ptr %t3950
  %t3951 = getelementptr i64, ptr %t3947, i64 2
  store i64 %t3946, ptr %t3951
  %t3952 = getelementptr i64, ptr %t3947, i64 3
  store i64 %t3921, ptr %t3952
  %t3953 = getelementptr i64, ptr %t3947, i64 4
  store i64 %a0, ptr %t3953
  %t3954 = getelementptr i64, ptr %t3947, i64 5
  store i64 %t3949, ptr %t3954
  %t3955 = musttail call fastcc i64 @"scheme.base:code_865"(i64 %t3949, i64 1, i64 %t3921, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3955
}

define fastcc i64 @"scheme.base:code_881"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3959 = icmp eq i64 %argc, 1
  br i1 %t3959, label %argok1014, label %arityerr1013
arityerr1013:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.324)
  unreachable
argok1014:
  %t3960 = and i64 %self, -8
  %t3961 = inttoptr i64 %t3960 to ptr
  %t3962 = getelementptr i64, ptr %t3961, i64 1
  %t3963 = load i64, ptr %t3962
  %t3964 = or i64 %a0, %t3963
  %t3965 = and i64 %t3964, 7
  %t3966 = icmp eq i64 %t3965, 0
  br i1 %t3966, label %fixfast1015, label %fixslow1016
fixfast1015:
  %t3967 = icmp eq i64 %a0, %t3963
  %t3968 = select i1 %t3967, i64 257, i64 1
  br label %fixmerge1017
fixslow1016:
  %t3969 = call i64 @rt_num_eq(i64 %a0, i64 %t3963)
  br label %fixmerge1017
fixmerge1017:
  %t3970 = phi i64 [ %t3968, %fixfast1015 ], [ %t3969, %fixslow1016 ]
  %t3971 = icmp ne i64 %t3970, 1
  br i1 %t3971, label %then1018, label %else1019
then1018:
  %t3972 = and i64 %self, -8
  %t3973 = inttoptr i64 %t3972 to ptr
  %t3974 = getelementptr i64, ptr %t3973, i64 3
  %t3975 = load i64, ptr %t3974
  %t3976 = call i64 @rt_cdr(i64 %t3975)
  %t3977 = and i64 %self, -8
  %t3978 = inttoptr i64 %t3977 to ptr
  %t3979 = getelementptr i64, ptr %t3978, i64 4
  %t3980 = load i64, ptr %t3979
  %t3981 = and i64 %self, -8
  %t3982 = inttoptr i64 %t3981 to ptr
  %t3983 = getelementptr i64, ptr %t3982, i64 1
  %t3984 = load i64, ptr %t3983
  %t3985 = or i64 %t3980, %t3984
  %t3986 = and i64 %t3985, 7
  %t3987 = icmp eq i64 %t3986, 0
  br i1 %t3987, label %fixfast1020, label %fixslow1021
fixfast1020:
  %t3988 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3980, i64 %t3984)
  %t3989 = extractvalue {i64, i1} %t3988, 0
  %t3990 = extractvalue {i64, i1} %t3988, 1
  br i1 %t3990, label %fixslow1021, label %fixmerge1022
fixslow1021:
  %t3991 = call i64 @rt_add(i64 %t3980, i64 %t3984)
  br label %fixmerge1022
fixmerge1022:
  %t3992 = phi i64 [ %t3989, %fixfast1020 ], [ %t3991, %fixslow1021 ]
  %t3993 = and i64 %self, -8
  %t3994 = inttoptr i64 %t3993 to ptr
  %t3995 = getelementptr i64, ptr %t3994, i64 2
  %t3996 = load i64, ptr %t3995
  %t3997 = musttail call fastcc i64 @"scheme.base:code_879"(i64 %t3996, i64 2, i64 %t3976, i64 %t3992, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3997
else1019:
  %t3998 = and i64 %self, -8
  %t3999 = inttoptr i64 %t3998 to ptr
  %t4000 = getelementptr i64, ptr %t3999, i64 5
  %t4001 = load i64, ptr %t4000
  %t4002 = and i64 %self, -8
  %t4003 = inttoptr i64 %t4002 to ptr
  %t4004 = getelementptr i64, ptr %t4003, i64 4
  %t4005 = load i64, ptr %t4004
  %t4006 = or i64 %t4005, %a0
  %t4007 = and i64 %t4006, 7
  %t4008 = icmp eq i64 %t4007, 0
  br i1 %t4008, label %fixfast1023, label %fixslow1024
fixfast1023:
  %t4009 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4005, i64 %a0)
  %t4010 = extractvalue {i64, i1} %t4009, 0
  %t4011 = extractvalue {i64, i1} %t4009, 1
  br i1 %t4011, label %fixslow1024, label %fixmerge1025
fixslow1024:
  %t4012 = call i64 @rt_add(i64 %t4005, i64 %a0)
  br label %fixmerge1025
fixmerge1025:
  %t4013 = phi i64 [ %t4010, %fixfast1023 ], [ %t4012, %fixslow1024 ]
  %t4014 = and i64 %self, -8
  %t4015 = inttoptr i64 %t4014 to ptr
  %t4016 = getelementptr i64, ptr %t4015, i64 6
  %t4017 = load i64, ptr %t4016
  %t4018 = call i64 @rt_vector_ref(i64 %t4017, i64 %a0)
  %t4019 = call i64 @rt_vector_set(i64 %t4001, i64 %t4013, i64 %t4018)
  %t4020 = or i64 %a0, 8
  %t4021 = and i64 %t4020, 7
  %t4022 = icmp eq i64 %t4021, 0
  br i1 %t4022, label %fixfast1026, label %fixslow1027
fixfast1026:
  %t4023 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4024 = extractvalue {i64, i1} %t4023, 0
  %t4025 = extractvalue {i64, i1} %t4023, 1
  br i1 %t4025, label %fixslow1027, label %fixmerge1028
fixslow1027:
  %t4026 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1028
fixmerge1028:
  %t4027 = phi i64 [ %t4024, %fixfast1026 ], [ %t4026, %fixslow1027 ]
  %t4028 = musttail call fastcc i64 @"scheme.base:code_881"(i64 %self, i64 1, i64 %t4027, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4028
}

define fastcc i64 @"scheme.base:code_879"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4029 = icmp eq i64 %argc, 2
  br i1 %t4029, label %argok1030, label %arityerr1029
arityerr1029:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.326)
  unreachable
argok1030:
  %t4030 = call i64 @rt_null_p(i64 %a0)
  %t4031 = icmp ne i64 %t4030, 1
  br i1 %t4031, label %then1031, label %else1032
then1031:
  %t4032 = and i64 %self, -8
  %t4033 = inttoptr i64 %t4032 to ptr
  %t4034 = getelementptr i64, ptr %t4033, i64 1
  %t4035 = load i64, ptr %t4034
  ret i64 %t4035
else1032:
  %t4036 = call i64 @rt_car(i64 %a0)
  %t4037 = call i64 @rt_vector_length(i64 %t4036)
  %t4038 = call ptr @rt_alloc_words(i64 8)
  %t4039 = ptrtoint ptr %t4038 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_881" to i64), ptr %t4038
  %t4040 = or i64 %t4039, 4
  %t4041 = getelementptr i64, ptr %t4038, i64 1
  store i64 %t4037, ptr %t4041
  %t4042 = and i64 %self, -8
  %t4043 = inttoptr i64 %t4042 to ptr
  %t4044 = getelementptr i64, ptr %t4043, i64 2
  %t4045 = load i64, ptr %t4044
  %t4046 = getelementptr i64, ptr %t4038, i64 2
  store i64 %t4045, ptr %t4046
  %t4047 = getelementptr i64, ptr %t4038, i64 3
  store i64 %a0, ptr %t4047
  %t4048 = getelementptr i64, ptr %t4038, i64 4
  store i64 %a1, ptr %t4048
  %t4049 = and i64 %self, -8
  %t4050 = inttoptr i64 %t4049 to ptr
  %t4051 = getelementptr i64, ptr %t4050, i64 1
  %t4052 = load i64, ptr %t4051
  %t4053 = getelementptr i64, ptr %t4038, i64 5
  store i64 %t4052, ptr %t4053
  %t4054 = getelementptr i64, ptr %t4038, i64 6
  store i64 %t4036, ptr %t4054
  %t4055 = getelementptr i64, ptr %t4038, i64 7
  store i64 %t4040, ptr %t4055
  %t4056 = musttail call fastcc i64 @"scheme.base:code_881"(i64 %t4040, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4056
}

define fastcc i64 @"scheme.base:code:vector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4057 = icmp sge i64 %argc, 0
  br i1 %t4057, label %argok1034, label %arityerr1033
arityerr1033:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.328)
  unreachable
argok1034:
  %t4058 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4058
  %t4059 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4059
  %t4060 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4060
  %t4061 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4061
  %t4062 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4062
  %t4063 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4063
  %t4064 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4064
  %t4065 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4065
  %t4066 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t4067 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t4067)
  %t4068 = and i64 %t4067, -8
  %t4069 = inttoptr i64 %t4068 to ptr
  %t4070 = load i64, ptr %t4069
  %t4071 = inttoptr i64 %t4070 to ptr
  %t4072 = call fastcc i64%t4071(i64 %t4067, i64 1, i64 %t4066, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4073 = call i64 @rt_make_vector(i64 %t4072, i64 0)
  %t4074 = call ptr @rt_alloc_words(i64 3)
  %t4075 = ptrtoint ptr %t4074 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_879" to i64), ptr %t4074
  %t4076 = or i64 %t4075, 4
  %t4077 = getelementptr i64, ptr %t4074, i64 1
  store i64 %t4073, ptr %t4077
  %t4078 = getelementptr i64, ptr %t4074, i64 2
  store i64 %t4076, ptr %t4078
  %t4079 = musttail call fastcc i64 @"scheme.base:code_879"(i64 %t4076, i64 2, i64 %t4066, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4079
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4080 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t4080)
  %t4081 = and i64 %t4080, -8
  %t4082 = inttoptr i64 %t4081 to ptr
  %t4083 = load i64, ptr %t4082
  %t4084 = inttoptr i64 %t4083 to ptr
  %t4085 = call fastcc i64%t4084(i64 %t4080, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4086 = call i64 @rt_make_vector(i64 %t4085, i64 0)
  %t4087 = call ptr @rt_alloc_words(i64 3)
  %t4088 = ptrtoint ptr %t4087 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_879" to i64), ptr %t4087
  %t4089 = or i64 %t4088, 4
  %t4090 = getelementptr i64, ptr %t4087, i64 1
  store i64 %t4086, ptr %t4090
  %t4091 = getelementptr i64, ptr %t4087, i64 2
  store i64 %t4089, ptr %t4091
  %t4092 = musttail call fastcc i64 @"scheme.base:code_879"(i64 %t4089, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4092
}

define fastcc i64 @"scheme.base:code:vec-total"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4096 = icmp eq i64 %argc, 1
  br i1 %t4096, label %argok1036, label %arityerr1035
arityerr1035:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.330)
  unreachable
argok1036:
  %t4097 = call i64 @rt_null_p(i64 %a0)
  %t4098 = icmp ne i64 %t4097, 1
  br i1 %t4098, label %then1037, label %else1038
then1037:
  ret i64 0
else1038:
  %t4099 = call i64 @rt_car(i64 %a0)
  %t4100 = call i64 @rt_vector_length(i64 %t4099)
  %t4101 = call i64 @rt_cdr(i64 %a0)
  %t4102 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t4102)
  %t4103 = and i64 %t4102, -8
  %t4104 = inttoptr i64 %t4103 to ptr
  %t4105 = load i64, ptr %t4104
  %t4106 = inttoptr i64 %t4105 to ptr
  %t4107 = call fastcc i64%t4106(i64 %t4102, i64 1, i64 %t4101, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4108 = or i64 %t4100, %t4107
  %t4109 = and i64 %t4108, 7
  %t4110 = icmp eq i64 %t4109, 0
  br i1 %t4110, label %fixfast1039, label %fixslow1040
fixfast1039:
  %t4111 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4100, i64 %t4107)
  %t4112 = extractvalue {i64, i1} %t4111, 0
  %t4113 = extractvalue {i64, i1} %t4111, 1
  br i1 %t4113, label %fixslow1040, label %fixmerge1041
fixslow1040:
  %t4114 = call i64 @rt_add(i64 %t4100, i64 %t4107)
  br label %fixmerge1041
fixmerge1041:
  %t4115 = phi i64 [ %t4112, %fixfast1039 ], [ %t4114, %fixslow1040 ]
  ret i64 %t4115
}

define fastcc i64 @"scheme.base:code_896"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4119 = icmp eq i64 %argc, 1
  br i1 %t4119, label %argok1043, label %arityerr1042
arityerr1042:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.332)
  unreachable
argok1043:
  %t4120 = and i64 %self, -8
  %t4121 = inttoptr i64 %t4120 to ptr
  %t4122 = getelementptr i64, ptr %t4121, i64 1
  %t4123 = load i64, ptr %t4122
  %t4124 = or i64 %a0, %t4123
  %t4125 = and i64 %t4124, 7
  %t4126 = icmp eq i64 %t4125, 0
  br i1 %t4126, label %fixfast1044, label %fixslow1045
fixfast1044:
  %t4127 = icmp eq i64 %a0, %t4123
  %t4128 = select i1 %t4127, i64 257, i64 1
  br label %fixmerge1046
fixslow1045:
  %t4129 = call i64 @rt_num_eq(i64 %a0, i64 %t4123)
  br label %fixmerge1046
fixmerge1046:
  %t4130 = phi i64 [ %t4128, %fixfast1044 ], [ %t4129, %fixslow1045 ]
  %t4131 = icmp ne i64 %t4130, 1
  br i1 %t4131, label %then1047, label %else1048
then1047:
  %t4132 = load i64, ptr @"emit.internal:void"
  %t4133 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4132, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4133
else1048:
  %t4134 = and i64 %self, -8
  %t4135 = inttoptr i64 %t4134 to ptr
  %t4136 = getelementptr i64, ptr %t4135, i64 2
  %t4137 = load i64, ptr %t4136
  %t4138 = and i64 %self, -8
  %t4139 = inttoptr i64 %t4138 to ptr
  %t4140 = getelementptr i64, ptr %t4139, i64 3
  %t4141 = load i64, ptr %t4140
  %t4142 = call i64 @rt_vector_set(i64 %t4137, i64 %a0, i64 %t4141)
  %t4143 = or i64 %a0, 8
  %t4144 = and i64 %t4143, 7
  %t4145 = icmp eq i64 %t4144, 0
  br i1 %t4145, label %fixfast1049, label %fixslow1050
fixfast1049:
  %t4146 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4147 = extractvalue {i64, i1} %t4146, 0
  %t4148 = extractvalue {i64, i1} %t4146, 1
  br i1 %t4148, label %fixslow1050, label %fixmerge1051
fixslow1050:
  %t4149 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1051
fixmerge1051:
  %t4150 = phi i64 [ %t4147, %fixfast1049 ], [ %t4149, %fixslow1050 ]
  %t4151 = musttail call fastcc i64 @"scheme.base:code_896"(i64 %self, i64 1, i64 %t4150, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4151
}

define fastcc i64 @"scheme.base:code:vector-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4152 = icmp sge i64 %argc, 2
  br i1 %t4152, label %argok1053, label %arityerr1052
arityerr1052:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.334)
  unreachable
argok1053:
  %t4153 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4153
  %t4154 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4154
  %t4155 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4155
  %t4156 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4156
  %t4157 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4157
  %t4158 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4158
  %t4159 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4159
  %t4160 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4160
  %t4161 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t4162 = call i64 @rt_vector_length(i64 %a0)
  %t4163 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4163)
  %t4164 = and i64 %t4163, -8
  %t4165 = inttoptr i64 %t4164 to ptr
  %t4166 = load i64, ptr %t4165
  %t4167 = inttoptr i64 %t4166 to ptr
  %t4168 = call fastcc i64%t4167(i64 %t4163, i64 1, i64 %t4161, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4169 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4169)
  %t4170 = and i64 %t4169, -8
  %t4171 = inttoptr i64 %t4170 to ptr
  %t4172 = load i64, ptr %t4171
  %t4173 = inttoptr i64 %t4172 to ptr
  %t4174 = call fastcc i64%t4173(i64 %t4169, i64 2, i64 %t4161, i64 %t4162, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4175 = load i64, ptr @.sym.slot.336
  %t4176 = icmp eq i64 %t4175, 0
  br i1 %t4176, label %intern1054, label %interned1055
intern1054:
  %t4177 = call i64 @rt_intern(ptr @.str.sym.335)
  store i64 %t4177, ptr @.sym.slot.336
  br label %interned1055
interned1055:
  %t4178 = phi i64 [ %t4175, %argok1053 ], [ %t4177, %intern1054 ]
  %t4179 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4179)
  %t4180 = and i64 %t4179, -8
  %t4181 = inttoptr i64 %t4180 to ptr
  %t4182 = load i64, ptr %t4181
  %t4183 = inttoptr i64 %t4182 to ptr
  %t4184 = call fastcc i64%t4183(i64 %t4179, i64 4, i64 %t4178, i64 %t4168, i64 %t4174, i64 %t4162, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4185 = call ptr @rt_alloc_words(i64 5)
  %t4186 = ptrtoint ptr %t4185 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_896" to i64), ptr %t4185
  %t4187 = or i64 %t4186, 4
  %t4188 = getelementptr i64, ptr %t4185, i64 1
  store i64 %t4174, ptr %t4188
  %t4189 = getelementptr i64, ptr %t4185, i64 2
  store i64 %a0, ptr %t4189
  %t4190 = getelementptr i64, ptr %t4185, i64 3
  store i64 %a1, ptr %t4190
  %t4191 = getelementptr i64, ptr %t4185, i64 4
  store i64 %t4187, ptr %t4191
  %t4192 = musttail call fastcc i64 @"scheme.base:code_896"(i64 %t4187, i64 1, i64 %t4168, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4192
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4193 = call i64 @rt_vector_length(i64 %a0)
  %t4194 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4194)
  %t4195 = and i64 %t4194, -8
  %t4196 = inttoptr i64 %t4195 to ptr
  %t4197 = load i64, ptr %t4196
  %t4198 = inttoptr i64 %t4197 to ptr
  %t4199 = call fastcc i64%t4198(i64 %t4194, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4200 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4200)
  %t4201 = and i64 %t4200, -8
  %t4202 = inttoptr i64 %t4201 to ptr
  %t4203 = load i64, ptr %t4202
  %t4204 = inttoptr i64 %t4203 to ptr
  %t4205 = call fastcc i64%t4204(i64 %t4200, i64 2, i64 2, i64 %t4193, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4206 = load i64, ptr @.sym.slot.336
  %t4207 = icmp eq i64 %t4206, 0
  br i1 %t4207, label %intern1056, label %interned1057
intern1056:
  %t4208 = call i64 @rt_intern(ptr @.str.sym.335)
  store i64 %t4208, ptr @.sym.slot.336
  br label %interned1057
interned1057:
  %t4209 = phi i64 [ %t4206, %entry ], [ %t4208, %intern1056 ]
  %t4210 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4210)
  %t4211 = and i64 %t4210, -8
  %t4212 = inttoptr i64 %t4211 to ptr
  %t4213 = load i64, ptr %t4212
  %t4214 = inttoptr i64 %t4213 to ptr
  %t4215 = call fastcc i64%t4214(i64 %t4210, i64 4, i64 %t4209, i64 %t4199, i64 %t4205, i64 %t4193, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4216 = call ptr @rt_alloc_words(i64 5)
  %t4217 = ptrtoint ptr %t4216 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_896" to i64), ptr %t4216
  %t4218 = or i64 %t4217, 4
  %t4219 = getelementptr i64, ptr %t4216, i64 1
  store i64 %t4205, ptr %t4219
  %t4220 = getelementptr i64, ptr %t4216, i64 2
  store i64 %a0, ptr %t4220
  %t4221 = getelementptr i64, ptr %t4216, i64 3
  store i64 %a1, ptr %t4221
  %t4222 = getelementptr i64, ptr %t4216, i64 4
  store i64 %t4218, ptr %t4222
  %t4223 = musttail call fastcc i64 @"scheme.base:code_896"(i64 %t4218, i64 1, i64 %t4199, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4223
}

define fastcc i64 @"scheme.base:code_916"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4227 = icmp eq i64 %argc, 1
  br i1 %t4227, label %argok1059, label %arityerr1058
arityerr1058:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.338)
  unreachable
argok1059:
  %t4228 = or i64 %a0, 0
  %t4229 = and i64 %t4228, 7
  %t4230 = icmp eq i64 %t4229, 0
  br i1 %t4230, label %fixfast1060, label %fixslow1061
fixfast1060:
  %t4231 = icmp slt i64 %a0, 0
  %t4232 = select i1 %t4231, i64 257, i64 1
  br label %fixmerge1062
fixslow1061:
  %t4233 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1062
fixmerge1062:
  %t4234 = phi i64 [ %t4232, %fixfast1060 ], [ %t4233, %fixslow1061 ]
  %t4235 = icmp ne i64 %t4234, 1
  br i1 %t4235, label %then1063, label %else1064
then1063:
  %t4236 = load i64, ptr @"emit.internal:void"
  %t4237 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4236, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4237
else1064:
  %t4238 = and i64 %self, -8
  %t4239 = inttoptr i64 %t4238 to ptr
  %t4240 = getelementptr i64, ptr %t4239, i64 1
  %t4241 = load i64, ptr %t4240
  %t4242 = and i64 %self, -8
  %t4243 = inttoptr i64 %t4242 to ptr
  %t4244 = getelementptr i64, ptr %t4243, i64 2
  %t4245 = load i64, ptr %t4244
  %t4246 = or i64 %t4245, %a0
  %t4247 = and i64 %t4246, 7
  %t4248 = icmp eq i64 %t4247, 0
  br i1 %t4248, label %fixfast1065, label %fixslow1066
fixfast1065:
  %t4249 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4245, i64 %a0)
  %t4250 = extractvalue {i64, i1} %t4249, 0
  %t4251 = extractvalue {i64, i1} %t4249, 1
  br i1 %t4251, label %fixslow1066, label %fixmerge1067
fixslow1066:
  %t4252 = call i64 @rt_add(i64 %t4245, i64 %a0)
  br label %fixmerge1067
fixmerge1067:
  %t4253 = phi i64 [ %t4250, %fixfast1065 ], [ %t4252, %fixslow1066 ]
  %t4254 = and i64 %self, -8
  %t4255 = inttoptr i64 %t4254 to ptr
  %t4256 = getelementptr i64, ptr %t4255, i64 3
  %t4257 = load i64, ptr %t4256
  %t4258 = and i64 %self, -8
  %t4259 = inttoptr i64 %t4258 to ptr
  %t4260 = getelementptr i64, ptr %t4259, i64 4
  %t4261 = load i64, ptr %t4260
  %t4262 = or i64 %t4261, %a0
  %t4263 = and i64 %t4262, 7
  %t4264 = icmp eq i64 %t4263, 0
  br i1 %t4264, label %fixfast1068, label %fixslow1069
fixfast1068:
  %t4265 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4261, i64 %a0)
  %t4266 = extractvalue {i64, i1} %t4265, 0
  %t4267 = extractvalue {i64, i1} %t4265, 1
  br i1 %t4267, label %fixslow1069, label %fixmerge1070
fixslow1069:
  %t4268 = call i64 @rt_add(i64 %t4261, i64 %a0)
  br label %fixmerge1070
fixmerge1070:
  %t4269 = phi i64 [ %t4266, %fixfast1068 ], [ %t4268, %fixslow1069 ]
  %t4270 = call i64 @rt_vector_ref(i64 %t4257, i64 %t4269)
  %t4271 = call i64 @rt_vector_set(i64 %t4241, i64 %t4253, i64 %t4270)
  %t4272 = or i64 %a0, 8
  %t4273 = and i64 %t4272, 7
  %t4274 = icmp eq i64 %t4273, 0
  br i1 %t4274, label %fixfast1071, label %fixslow1072
fixfast1071:
  %t4275 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t4276 = extractvalue {i64, i1} %t4275, 0
  %t4277 = extractvalue {i64, i1} %t4275, 1
  br i1 %t4277, label %fixslow1072, label %fixmerge1073
fixslow1072:
  %t4278 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1073
fixmerge1073:
  %t4279 = phi i64 [ %t4276, %fixfast1071 ], [ %t4278, %fixslow1072 ]
  %t4280 = musttail call fastcc i64 @"scheme.base:code_916"(i64 %self, i64 1, i64 %t4279, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4280
}

define fastcc i64 @"scheme.base:code_918"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4281 = icmp eq i64 %argc, 1
  br i1 %t4281, label %argok1075, label %arityerr1074
arityerr1074:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.340)
  unreachable
argok1075:
  %t4282 = and i64 %self, -8
  %t4283 = inttoptr i64 %t4282 to ptr
  %t4284 = getelementptr i64, ptr %t4283, i64 1
  %t4285 = load i64, ptr %t4284
  %t4286 = and i64 %self, -8
  %t4287 = inttoptr i64 %t4286 to ptr
  %t4288 = getelementptr i64, ptr %t4287, i64 2
  %t4289 = load i64, ptr %t4288
  %t4290 = or i64 %t4285, %t4289
  %t4291 = and i64 %t4290, 7
  %t4292 = icmp eq i64 %t4291, 0
  br i1 %t4292, label %fixfast1076, label %fixslow1077
fixfast1076:
  %t4293 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4285, i64 %t4289)
  %t4294 = extractvalue {i64, i1} %t4293, 0
  %t4295 = extractvalue {i64, i1} %t4293, 1
  br i1 %t4295, label %fixslow1077, label %fixmerge1078
fixslow1077:
  %t4296 = call i64 @rt_sub(i64 %t4285, i64 %t4289)
  br label %fixmerge1078
fixmerge1078:
  %t4297 = phi i64 [ %t4294, %fixfast1076 ], [ %t4296, %fixslow1077 ]
  %t4298 = or i64 %a0, %t4297
  %t4299 = and i64 %t4298, 7
  %t4300 = icmp eq i64 %t4299, 0
  br i1 %t4300, label %fixfast1079, label %fixslow1080
fixfast1079:
  %t4301 = icmp eq i64 %a0, %t4297
  %t4302 = select i1 %t4301, i64 257, i64 1
  br label %fixmerge1081
fixslow1080:
  %t4303 = call i64 @rt_num_eq(i64 %a0, i64 %t4297)
  br label %fixmerge1081
fixmerge1081:
  %t4304 = phi i64 [ %t4302, %fixfast1079 ], [ %t4303, %fixslow1080 ]
  %t4305 = icmp ne i64 %t4304, 1
  br i1 %t4305, label %then1082, label %else1083
then1082:
  %t4306 = load i64, ptr @"emit.internal:void"
  %t4307 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4306, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4307
else1083:
  %t4308 = and i64 %self, -8
  %t4309 = inttoptr i64 %t4308 to ptr
  %t4310 = getelementptr i64, ptr %t4309, i64 3
  %t4311 = load i64, ptr %t4310
  %t4312 = and i64 %self, -8
  %t4313 = inttoptr i64 %t4312 to ptr
  %t4314 = getelementptr i64, ptr %t4313, i64 4
  %t4315 = load i64, ptr %t4314
  %t4316 = or i64 %t4315, %a0
  %t4317 = and i64 %t4316, 7
  %t4318 = icmp eq i64 %t4317, 0
  br i1 %t4318, label %fixfast1084, label %fixslow1085
fixfast1084:
  %t4319 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4315, i64 %a0)
  %t4320 = extractvalue {i64, i1} %t4319, 0
  %t4321 = extractvalue {i64, i1} %t4319, 1
  br i1 %t4321, label %fixslow1085, label %fixmerge1086
fixslow1085:
  %t4322 = call i64 @rt_add(i64 %t4315, i64 %a0)
  br label %fixmerge1086
fixmerge1086:
  %t4323 = phi i64 [ %t4320, %fixfast1084 ], [ %t4322, %fixslow1085 ]
  %t4324 = and i64 %self, -8
  %t4325 = inttoptr i64 %t4324 to ptr
  %t4326 = getelementptr i64, ptr %t4325, i64 5
  %t4327 = load i64, ptr %t4326
  %t4328 = and i64 %self, -8
  %t4329 = inttoptr i64 %t4328 to ptr
  %t4330 = getelementptr i64, ptr %t4329, i64 2
  %t4331 = load i64, ptr %t4330
  %t4332 = or i64 %t4331, %a0
  %t4333 = and i64 %t4332, 7
  %t4334 = icmp eq i64 %t4333, 0
  br i1 %t4334, label %fixfast1087, label %fixslow1088
fixfast1087:
  %t4335 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4331, i64 %a0)
  %t4336 = extractvalue {i64, i1} %t4335, 0
  %t4337 = extractvalue {i64, i1} %t4335, 1
  br i1 %t4337, label %fixslow1088, label %fixmerge1089
fixslow1088:
  %t4338 = call i64 @rt_add(i64 %t4331, i64 %a0)
  br label %fixmerge1089
fixmerge1089:
  %t4339 = phi i64 [ %t4336, %fixfast1087 ], [ %t4338, %fixslow1088 ]
  %t4340 = call i64 @rt_vector_ref(i64 %t4327, i64 %t4339)
  %t4341 = call i64 @rt_vector_set(i64 %t4311, i64 %t4323, i64 %t4340)
  %t4342 = or i64 %a0, 8
  %t4343 = and i64 %t4342, 7
  %t4344 = icmp eq i64 %t4343, 0
  br i1 %t4344, label %fixfast1090, label %fixslow1091
fixfast1090:
  %t4345 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4346 = extractvalue {i64, i1} %t4345, 0
  %t4347 = extractvalue {i64, i1} %t4345, 1
  br i1 %t4347, label %fixslow1091, label %fixmerge1092
fixslow1091:
  %t4348 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1092
fixmerge1092:
  %t4349 = phi i64 [ %t4346, %fixfast1090 ], [ %t4348, %fixslow1091 ]
  %t4350 = musttail call fastcc i64 @"scheme.base:code_918"(i64 %self, i64 1, i64 %t4349, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4350
}

define fastcc i64 @"scheme.base:code:vector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4351 = icmp sge i64 %argc, 3
  br i1 %t4351, label %argok1094, label %arityerr1093
arityerr1093:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.342)
  unreachable
argok1094:
  %t4352 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4352
  %t4353 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4353
  %t4354 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4354
  %t4355 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4355
  %t4356 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4356
  %t4357 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4357
  %t4358 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4358
  %t4359 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4359
  %t4360 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %restspill, ptr %overflow)
  %t4361 = call i64 @rt_vector_length(i64 %a2)
  %t4362 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4362)
  %t4363 = and i64 %t4362, -8
  %t4364 = inttoptr i64 %t4363 to ptr
  %t4365 = load i64, ptr %t4364
  %t4366 = inttoptr i64 %t4365 to ptr
  %t4367 = call fastcc i64%t4366(i64 %t4362, i64 1, i64 %t4360, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4368 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4368)
  %t4369 = and i64 %t4368, -8
  %t4370 = inttoptr i64 %t4369 to ptr
  %t4371 = load i64, ptr %t4370
  %t4372 = inttoptr i64 %t4371 to ptr
  %t4373 = call fastcc i64%t4372(i64 %t4368, i64 2, i64 %t4360, i64 %t4361, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4374 = load i64, ptr @.sym.slot.344
  %t4375 = icmp eq i64 %t4374, 0
  br i1 %t4375, label %intern1095, label %interned1096
intern1095:
  %t4376 = call i64 @rt_intern(ptr @.str.sym.343)
  store i64 %t4376, ptr @.sym.slot.344
  br label %interned1096
interned1096:
  %t4377 = phi i64 [ %t4374, %argok1094 ], [ %t4376, %intern1095 ]
  %t4378 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4378)
  %t4379 = and i64 %t4378, -8
  %t4380 = inttoptr i64 %t4379 to ptr
  %t4381 = load i64, ptr %t4380
  %t4382 = inttoptr i64 %t4381 to ptr
  %t4383 = call fastcc i64%t4382(i64 %t4378, i64 4, i64 %t4377, i64 %t4367, i64 %t4373, i64 %t4361, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4384 = load i64, ptr @.sym.slot.344
  %t4385 = icmp eq i64 %t4384, 0
  br i1 %t4385, label %intern1097, label %interned1098
intern1097:
  %t4386 = call i64 @rt_intern(ptr @.str.sym.343)
  store i64 %t4386, ptr @.sym.slot.344
  br label %interned1098
interned1098:
  %t4387 = phi i64 [ %t4384, %interned1096 ], [ %t4386, %intern1097 ]
  %t4388 = or i64 %t4373, %t4367
  %t4389 = and i64 %t4388, 7
  %t4390 = icmp eq i64 %t4389, 0
  br i1 %t4390, label %fixfast1099, label %fixslow1100
fixfast1099:
  %t4391 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4373, i64 %t4367)
  %t4392 = extractvalue {i64, i1} %t4391, 0
  %t4393 = extractvalue {i64, i1} %t4391, 1
  br i1 %t4393, label %fixslow1100, label %fixmerge1101
fixslow1100:
  %t4394 = call i64 @rt_sub(i64 %t4373, i64 %t4367)
  br label %fixmerge1101
fixmerge1101:
  %t4395 = phi i64 [ %t4392, %fixfast1099 ], [ %t4394, %fixslow1100 ]
  %t4396 = or i64 %a1, %t4395
  %t4397 = and i64 %t4396, 7
  %t4398 = icmp eq i64 %t4397, 0
  br i1 %t4398, label %fixfast1102, label %fixslow1103
fixfast1102:
  %t4399 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t4395)
  %t4400 = extractvalue {i64, i1} %t4399, 0
  %t4401 = extractvalue {i64, i1} %t4399, 1
  br i1 %t4401, label %fixslow1103, label %fixmerge1104
fixslow1103:
  %t4402 = call i64 @rt_add(i64 %a1, i64 %t4395)
  br label %fixmerge1104
fixmerge1104:
  %t4403 = phi i64 [ %t4400, %fixfast1102 ], [ %t4402, %fixslow1103 ]
  %t4404 = call i64 @rt_vector_length(i64 %a0)
  %t4405 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4405)
  %t4406 = and i64 %t4405, -8
  %t4407 = inttoptr i64 %t4406 to ptr
  %t4408 = load i64, ptr %t4407
  %t4409 = inttoptr i64 %t4408 to ptr
  %t4410 = call fastcc i64%t4409(i64 %t4405, i64 4, i64 %t4387, i64 %a1, i64 %t4403, i64 %t4404, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4411 = or i64 %t4367, %a1
  %t4412 = and i64 %t4411, 7
  %t4413 = icmp eq i64 %t4412, 0
  br i1 %t4413, label %fixfast1105, label %fixslow1106
fixfast1105:
  %t4414 = icmp slt i64 %t4367, %a1
  %t4415 = select i1 %t4414, i64 257, i64 1
  br label %fixmerge1107
fixslow1106:
  %t4416 = call i64 @rt_lt(i64 %t4367, i64 %a1)
  br label %fixmerge1107
fixmerge1107:
  %t4417 = phi i64 [ %t4415, %fixfast1105 ], [ %t4416, %fixslow1106 ]
  %t4418 = icmp ne i64 %t4417, 1
  br i1 %t4418, label %then1108, label %else1109
then1108:
  %t4419 = call ptr @rt_alloc_words(i64 6)
  %t4420 = ptrtoint ptr %t4419 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_916" to i64), ptr %t4419
  %t4421 = or i64 %t4420, 4
  %t4422 = getelementptr i64, ptr %t4419, i64 1
  store i64 %a0, ptr %t4422
  %t4423 = getelementptr i64, ptr %t4419, i64 2
  store i64 %a1, ptr %t4423
  %t4424 = getelementptr i64, ptr %t4419, i64 3
  store i64 %a2, ptr %t4424
  %t4425 = getelementptr i64, ptr %t4419, i64 4
  store i64 %t4367, ptr %t4425
  %t4426 = getelementptr i64, ptr %t4419, i64 5
  store i64 %t4421, ptr %t4426
  %t4427 = or i64 %t4373, %t4367
  %t4428 = and i64 %t4427, 7
  %t4429 = icmp eq i64 %t4428, 0
  br i1 %t4429, label %fixfast1110, label %fixslow1111
fixfast1110:
  %t4430 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4373, i64 %t4367)
  %t4431 = extractvalue {i64, i1} %t4430, 0
  %t4432 = extractvalue {i64, i1} %t4430, 1
  br i1 %t4432, label %fixslow1111, label %fixmerge1112
fixslow1111:
  %t4433 = call i64 @rt_sub(i64 %t4373, i64 %t4367)
  br label %fixmerge1112
fixmerge1112:
  %t4434 = phi i64 [ %t4431, %fixfast1110 ], [ %t4433, %fixslow1111 ]
  %t4435 = or i64 %t4434, 8
  %t4436 = and i64 %t4435, 7
  %t4437 = icmp eq i64 %t4436, 0
  br i1 %t4437, label %fixfast1113, label %fixslow1114
fixfast1113:
  %t4438 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4434, i64 8)
  %t4439 = extractvalue {i64, i1} %t4438, 0
  %t4440 = extractvalue {i64, i1} %t4438, 1
  br i1 %t4440, label %fixslow1114, label %fixmerge1115
fixslow1114:
  %t4441 = call i64 @rt_sub(i64 %t4434, i64 8)
  br label %fixmerge1115
fixmerge1115:
  %t4442 = phi i64 [ %t4439, %fixfast1113 ], [ %t4441, %fixslow1114 ]
  %t4443 = musttail call fastcc i64 @"scheme.base:code_916"(i64 %t4421, i64 1, i64 %t4442, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4443
else1109:
  %t4444 = call ptr @rt_alloc_words(i64 7)
  %t4445 = ptrtoint ptr %t4444 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_918" to i64), ptr %t4444
  %t4446 = or i64 %t4445, 4
  %t4447 = getelementptr i64, ptr %t4444, i64 1
  store i64 %t4373, ptr %t4447
  %t4448 = getelementptr i64, ptr %t4444, i64 2
  store i64 %t4367, ptr %t4448
  %t4449 = getelementptr i64, ptr %t4444, i64 3
  store i64 %a0, ptr %t4449
  %t4450 = getelementptr i64, ptr %t4444, i64 4
  store i64 %a1, ptr %t4450
  %t4451 = getelementptr i64, ptr %t4444, i64 5
  store i64 %a2, ptr %t4451
  %t4452 = getelementptr i64, ptr %t4444, i64 6
  store i64 %t4446, ptr %t4452
  %t4453 = musttail call fastcc i64 @"scheme.base:code_918"(i64 %t4446, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4453
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4454 = call i64 @rt_vector_length(i64 %a2)
  %t4455 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4455)
  %t4456 = and i64 %t4455, -8
  %t4457 = inttoptr i64 %t4456 to ptr
  %t4458 = load i64, ptr %t4457
  %t4459 = inttoptr i64 %t4458 to ptr
  %t4460 = call fastcc i64%t4459(i64 %t4455, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4461 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4461)
  %t4462 = and i64 %t4461, -8
  %t4463 = inttoptr i64 %t4462 to ptr
  %t4464 = load i64, ptr %t4463
  %t4465 = inttoptr i64 %t4464 to ptr
  %t4466 = call fastcc i64%t4465(i64 %t4461, i64 2, i64 2, i64 %t4454, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4467 = load i64, ptr @.sym.slot.344
  %t4468 = icmp eq i64 %t4467, 0
  br i1 %t4468, label %intern1116, label %interned1117
intern1116:
  %t4469 = call i64 @rt_intern(ptr @.str.sym.343)
  store i64 %t4469, ptr @.sym.slot.344
  br label %interned1117
interned1117:
  %t4470 = phi i64 [ %t4467, %entry ], [ %t4469, %intern1116 ]
  %t4471 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4471)
  %t4472 = and i64 %t4471, -8
  %t4473 = inttoptr i64 %t4472 to ptr
  %t4474 = load i64, ptr %t4473
  %t4475 = inttoptr i64 %t4474 to ptr
  %t4476 = call fastcc i64%t4475(i64 %t4471, i64 4, i64 %t4470, i64 %t4460, i64 %t4466, i64 %t4454, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4477 = load i64, ptr @.sym.slot.344
  %t4478 = icmp eq i64 %t4477, 0
  br i1 %t4478, label %intern1118, label %interned1119
intern1118:
  %t4479 = call i64 @rt_intern(ptr @.str.sym.343)
  store i64 %t4479, ptr @.sym.slot.344
  br label %interned1119
interned1119:
  %t4480 = phi i64 [ %t4477, %interned1117 ], [ %t4479, %intern1118 ]
  %t4481 = or i64 %t4466, %t4460
  %t4482 = and i64 %t4481, 7
  %t4483 = icmp eq i64 %t4482, 0
  br i1 %t4483, label %fixfast1120, label %fixslow1121
fixfast1120:
  %t4484 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4466, i64 %t4460)
  %t4485 = extractvalue {i64, i1} %t4484, 0
  %t4486 = extractvalue {i64, i1} %t4484, 1
  br i1 %t4486, label %fixslow1121, label %fixmerge1122
fixslow1121:
  %t4487 = call i64 @rt_sub(i64 %t4466, i64 %t4460)
  br label %fixmerge1122
fixmerge1122:
  %t4488 = phi i64 [ %t4485, %fixfast1120 ], [ %t4487, %fixslow1121 ]
  %t4489 = or i64 %a1, %t4488
  %t4490 = and i64 %t4489, 7
  %t4491 = icmp eq i64 %t4490, 0
  br i1 %t4491, label %fixfast1123, label %fixslow1124
fixfast1123:
  %t4492 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t4488)
  %t4493 = extractvalue {i64, i1} %t4492, 0
  %t4494 = extractvalue {i64, i1} %t4492, 1
  br i1 %t4494, label %fixslow1124, label %fixmerge1125
fixslow1124:
  %t4495 = call i64 @rt_add(i64 %a1, i64 %t4488)
  br label %fixmerge1125
fixmerge1125:
  %t4496 = phi i64 [ %t4493, %fixfast1123 ], [ %t4495, %fixslow1124 ]
  %t4497 = call i64 @rt_vector_length(i64 %a0)
  %t4498 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4498)
  %t4499 = and i64 %t4498, -8
  %t4500 = inttoptr i64 %t4499 to ptr
  %t4501 = load i64, ptr %t4500
  %t4502 = inttoptr i64 %t4501 to ptr
  %t4503 = call fastcc i64%t4502(i64 %t4498, i64 4, i64 %t4480, i64 %a1, i64 %t4496, i64 %t4497, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4504 = or i64 %t4460, %a1
  %t4505 = and i64 %t4504, 7
  %t4506 = icmp eq i64 %t4505, 0
  br i1 %t4506, label %fixfast1126, label %fixslow1127
fixfast1126:
  %t4507 = icmp slt i64 %t4460, %a1
  %t4508 = select i1 %t4507, i64 257, i64 1
  br label %fixmerge1128
fixslow1127:
  %t4509 = call i64 @rt_lt(i64 %t4460, i64 %a1)
  br label %fixmerge1128
fixmerge1128:
  %t4510 = phi i64 [ %t4508, %fixfast1126 ], [ %t4509, %fixslow1127 ]
  %t4511 = icmp ne i64 %t4510, 1
  br i1 %t4511, label %then1129, label %else1130
then1129:
  %t4512 = call ptr @rt_alloc_words(i64 6)
  %t4513 = ptrtoint ptr %t4512 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_916" to i64), ptr %t4512
  %t4514 = or i64 %t4513, 4
  %t4515 = getelementptr i64, ptr %t4512, i64 1
  store i64 %a0, ptr %t4515
  %t4516 = getelementptr i64, ptr %t4512, i64 2
  store i64 %a1, ptr %t4516
  %t4517 = getelementptr i64, ptr %t4512, i64 3
  store i64 %a2, ptr %t4517
  %t4518 = getelementptr i64, ptr %t4512, i64 4
  store i64 %t4460, ptr %t4518
  %t4519 = getelementptr i64, ptr %t4512, i64 5
  store i64 %t4514, ptr %t4519
  %t4520 = or i64 %t4466, %t4460
  %t4521 = and i64 %t4520, 7
  %t4522 = icmp eq i64 %t4521, 0
  br i1 %t4522, label %fixfast1131, label %fixslow1132
fixfast1131:
  %t4523 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4466, i64 %t4460)
  %t4524 = extractvalue {i64, i1} %t4523, 0
  %t4525 = extractvalue {i64, i1} %t4523, 1
  br i1 %t4525, label %fixslow1132, label %fixmerge1133
fixslow1132:
  %t4526 = call i64 @rt_sub(i64 %t4466, i64 %t4460)
  br label %fixmerge1133
fixmerge1133:
  %t4527 = phi i64 [ %t4524, %fixfast1131 ], [ %t4526, %fixslow1132 ]
  %t4528 = or i64 %t4527, 8
  %t4529 = and i64 %t4528, 7
  %t4530 = icmp eq i64 %t4529, 0
  br i1 %t4530, label %fixfast1134, label %fixslow1135
fixfast1134:
  %t4531 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4527, i64 8)
  %t4532 = extractvalue {i64, i1} %t4531, 0
  %t4533 = extractvalue {i64, i1} %t4531, 1
  br i1 %t4533, label %fixslow1135, label %fixmerge1136
fixslow1135:
  %t4534 = call i64 @rt_sub(i64 %t4527, i64 8)
  br label %fixmerge1136
fixmerge1136:
  %t4535 = phi i64 [ %t4532, %fixfast1134 ], [ %t4534, %fixslow1135 ]
  %t4536 = musttail call fastcc i64 @"scheme.base:code_916"(i64 %t4514, i64 1, i64 %t4535, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4536
else1130:
  %t4537 = call ptr @rt_alloc_words(i64 7)
  %t4538 = ptrtoint ptr %t4537 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_918" to i64), ptr %t4537
  %t4539 = or i64 %t4538, 4
  %t4540 = getelementptr i64, ptr %t4537, i64 1
  store i64 %t4466, ptr %t4540
  %t4541 = getelementptr i64, ptr %t4537, i64 2
  store i64 %t4460, ptr %t4541
  %t4542 = getelementptr i64, ptr %t4537, i64 3
  store i64 %a0, ptr %t4542
  %t4543 = getelementptr i64, ptr %t4537, i64 4
  store i64 %a1, ptr %t4543
  %t4544 = getelementptr i64, ptr %t4537, i64 5
  store i64 %a2, ptr %t4544
  %t4545 = getelementptr i64, ptr %t4537, i64 6
  store i64 %t4539, ptr %t4545
  %t4546 = musttail call fastcc i64 @"scheme.base:code_918"(i64 %t4539, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4546
}

define fastcc i64 @"scheme.base:code_937"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4550 = icmp eq i64 %argc, 1
  br i1 %t4550, label %argok1138, label %arityerr1137
arityerr1137:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.346)
  unreachable
argok1138:
  %t4551 = and i64 %self, -8
  %t4552 = inttoptr i64 %t4551 to ptr
  %t4553 = getelementptr i64, ptr %t4552, i64 1
  %t4554 = load i64, ptr %t4553
  %t4555 = or i64 %a0, %t4554
  %t4556 = and i64 %t4555, 7
  %t4557 = icmp eq i64 %t4556, 0
  br i1 %t4557, label %fixfast1139, label %fixslow1140
fixfast1139:
  %t4558 = icmp eq i64 %a0, %t4554
  %t4559 = select i1 %t4558, i64 257, i64 1
  br label %fixmerge1141
fixslow1140:
  %t4560 = call i64 @rt_num_eq(i64 %a0, i64 %t4554)
  br label %fixmerge1141
fixmerge1141:
  %t4561 = phi i64 [ %t4559, %fixfast1139 ], [ %t4560, %fixslow1140 ]
  %t4562 = icmp ne i64 %t4561, 1
  br i1 %t4562, label %then1142, label %else1143
then1142:
  %t4563 = and i64 %self, -8
  %t4564 = inttoptr i64 %t4563 to ptr
  %t4565 = getelementptr i64, ptr %t4564, i64 2
  %t4566 = load i64, ptr %t4565
  ret i64 %t4566
else1143:
  %t4567 = and i64 %self, -8
  %t4568 = inttoptr i64 %t4567 to ptr
  %t4569 = getelementptr i64, ptr %t4568, i64 2
  %t4570 = load i64, ptr %t4569
  %t4571 = and i64 %self, -8
  %t4572 = inttoptr i64 %t4571 to ptr
  %t4573 = getelementptr i64, ptr %t4572, i64 4
  %t4574 = load i64, ptr %t4573
  %t4575 = call i64 @rt_vector_ref(i64 %t4574, i64 %a0)
  %t4576 = and i64 %self, -8
  %t4577 = inttoptr i64 %t4576 to ptr
  %t4578 = getelementptr i64, ptr %t4577, i64 3
  %t4579 = load i64, ptr %t4578
  call void @rt_check_callable(i64 %t4579)
  %t4580 = and i64 %t4579, -8
  %t4581 = inttoptr i64 %t4580 to ptr
  %t4582 = load i64, ptr %t4581
  %t4583 = inttoptr i64 %t4582 to ptr
  %t4584 = call fastcc i64%t4583(i64 %t4579, i64 1, i64 %t4575, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4585 = call i64 @rt_vector_set(i64 %t4570, i64 %a0, i64 %t4584)
  %t4586 = or i64 %a0, 8
  %t4587 = and i64 %t4586, 7
  %t4588 = icmp eq i64 %t4587, 0
  br i1 %t4588, label %fixfast1144, label %fixslow1145
fixfast1144:
  %t4589 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4590 = extractvalue {i64, i1} %t4589, 0
  %t4591 = extractvalue {i64, i1} %t4589, 1
  br i1 %t4591, label %fixslow1145, label %fixmerge1146
fixslow1145:
  %t4592 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1146
fixmerge1146:
  %t4593 = phi i64 [ %t4590, %fixfast1144 ], [ %t4592, %fixslow1145 ]
  %t4594 = musttail call fastcc i64 @"scheme.base:code_937"(i64 %self, i64 1, i64 %t4593, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4594
}

define fastcc i64 @"scheme.base:code_939"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4595 = icmp eq i64 %argc, 1
  br i1 %t4595, label %argok1148, label %arityerr1147
arityerr1147:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.348)
  unreachable
argok1148:
  %t4596 = and i64 %self, -8
  %t4597 = inttoptr i64 %t4596 to ptr
  %t4598 = getelementptr i64, ptr %t4597, i64 1
  %t4599 = load i64, ptr %t4598
  %t4600 = or i64 %a0, %t4599
  %t4601 = and i64 %t4600, 7
  %t4602 = icmp eq i64 %t4601, 0
  br i1 %t4602, label %fixfast1149, label %fixslow1150
fixfast1149:
  %t4603 = icmp eq i64 %a0, %t4599
  %t4604 = select i1 %t4603, i64 257, i64 1
  br label %fixmerge1151
fixslow1150:
  %t4605 = call i64 @rt_num_eq(i64 %a0, i64 %t4599)
  br label %fixmerge1151
fixmerge1151:
  %t4606 = phi i64 [ %t4604, %fixfast1149 ], [ %t4605, %fixslow1150 ]
  %t4607 = icmp ne i64 %t4606, 1
  br i1 %t4607, label %then1152, label %else1153
then1152:
  %t4608 = and i64 %self, -8
  %t4609 = inttoptr i64 %t4608 to ptr
  %t4610 = getelementptr i64, ptr %t4609, i64 2
  %t4611 = load i64, ptr %t4610
  ret i64 %t4611
else1153:
  %t4612 = and i64 %self, -8
  %t4613 = inttoptr i64 %t4612 to ptr
  %t4614 = getelementptr i64, ptr %t4613, i64 2
  %t4615 = load i64, ptr %t4614
  %t4616 = and i64 %self, -8
  %t4617 = inttoptr i64 %t4616 to ptr
  %t4618 = getelementptr i64, ptr %t4617, i64 4
  %t4619 = load i64, ptr %t4618
  %t4620 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4620)
  %t4621 = and i64 %t4620, -8
  %t4622 = inttoptr i64 %t4621 to ptr
  %t4623 = load i64, ptr %t4622
  %t4624 = inttoptr i64 %t4623 to ptr
  %t4625 = call fastcc i64%t4624(i64 %t4620, i64 2, i64 %t4619, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4626 = and i64 %self, -8
  %t4627 = inttoptr i64 %t4626 to ptr
  %t4628 = getelementptr i64, ptr %t4627, i64 3
  %t4629 = load i64, ptr %t4628
  call void @rt_check_callable(i64 %t4629)
  %t4630 = and i64 %t4629, -8
  %t4631 = inttoptr i64 %t4630 to ptr
  %t4632 = load i64, ptr %t4631
  %t4633 = inttoptr i64 %t4632 to ptr
  %t4634 = call i64 @rt_list_length(i64 %t4625)
  %t4635 = add i64 0, %t4634
  %t4636 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t4625, i64 8)
  %t4648 = getelementptr i64, ptr %t4636, i64 0
  %t4640 = load i64, ptr %t4648
  %t4649 = getelementptr i64, ptr %t4636, i64 1
  %t4641 = load i64, ptr %t4649
  %t4650 = getelementptr i64, ptr %t4636, i64 2
  %t4642 = load i64, ptr %t4650
  %t4651 = getelementptr i64, ptr %t4636, i64 3
  %t4643 = load i64, ptr %t4651
  %t4652 = getelementptr i64, ptr %t4636, i64 4
  %t4644 = load i64, ptr %t4652
  %t4653 = getelementptr i64, ptr %t4636, i64 5
  %t4645 = load i64, ptr %t4653
  %t4654 = getelementptr i64, ptr %t4636, i64 6
  %t4646 = load i64, ptr %t4654
  %t4655 = getelementptr i64, ptr %t4636, i64 7
  %t4647 = load i64, ptr %t4655
  %t4637 = icmp sgt i64 %t4635, 8
  %t4638 = getelementptr i64, ptr %t4636, i64 8
  %t4639 = select i1 %t4637, ptr %t4638, ptr null
  %t4656 = call fastcc i64%t4633(i64 %t4629, i64 %t4635, i64 %t4640, i64 %t4641, i64 %t4642, i64 %t4643, i64 %t4644, i64 %t4645, i64 %t4646, i64 %t4647, ptr %t4639)
  %t4657 = call i64 @rt_vector_set(i64 %t4615, i64 %a0, i64 %t4656)
  %t4658 = or i64 %a0, 8
  %t4659 = and i64 %t4658, 7
  %t4660 = icmp eq i64 %t4659, 0
  br i1 %t4660, label %fixfast1154, label %fixslow1155
fixfast1154:
  %t4661 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4662 = extractvalue {i64, i1} %t4661, 0
  %t4663 = extractvalue {i64, i1} %t4661, 1
  br i1 %t4663, label %fixslow1155, label %fixmerge1156
fixslow1155:
  %t4664 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1156
fixmerge1156:
  %t4665 = phi i64 [ %t4662, %fixfast1154 ], [ %t4664, %fixslow1155 ]
  %t4666 = musttail call fastcc i64 @"scheme.base:code_939"(i64 %self, i64 1, i64 %t4665, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4666
}

define fastcc i64 @"scheme.base:code:vector-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4667 = icmp sge i64 %argc, 2
  br i1 %t4667, label %argok1158, label %arityerr1157
arityerr1157:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.350)
  unreachable
argok1158:
  %t4668 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4668
  %t4669 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4669
  %t4670 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4670
  %t4671 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4671
  %t4672 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4672
  %t4673 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4673
  %t4674 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4674
  %t4675 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4675
  %t4676 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t4677 = call i64 @rt_null_p(i64 %t4676)
  %t4678 = icmp ne i64 %t4677, 1
  br i1 %t4678, label %then1159, label %else1160
then1159:
  %t4679 = call i64 @rt_vector_length(i64 %a1)
  %t4680 = call i64 @rt_make_vector(i64 %t4679, i64 0)
  %t4681 = call ptr @rt_alloc_words(i64 6)
  %t4682 = ptrtoint ptr %t4681 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_937" to i64), ptr %t4681
  %t4683 = or i64 %t4682, 4
  %t4684 = getelementptr i64, ptr %t4681, i64 1
  store i64 %t4679, ptr %t4684
  %t4685 = getelementptr i64, ptr %t4681, i64 2
  store i64 %t4680, ptr %t4685
  %t4686 = getelementptr i64, ptr %t4681, i64 3
  store i64 %a0, ptr %t4686
  %t4687 = getelementptr i64, ptr %t4681, i64 4
  store i64 %a1, ptr %t4687
  %t4688 = getelementptr i64, ptr %t4681, i64 5
  store i64 %t4683, ptr %t4688
  %t4689 = musttail call fastcc i64 @"scheme.base:code_937"(i64 %t4683, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4689
else1160:
  %t4690 = call i64 @rt_cons(i64 %a1, i64 %t4676)
  %t4691 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4691)
  %t4692 = and i64 %t4691, -8
  %t4693 = inttoptr i64 %t4692 to ptr
  %t4694 = load i64, ptr %t4693
  %t4695 = inttoptr i64 %t4694 to ptr
  %t4696 = call fastcc i64%t4695(i64 %t4691, i64 1, i64 %t4690, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4697 = call i64 @rt_make_vector(i64 %t4696, i64 0)
  %t4698 = call ptr @rt_alloc_words(i64 6)
  %t4699 = ptrtoint ptr %t4698 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_939" to i64), ptr %t4698
  %t4700 = or i64 %t4699, 4
  %t4701 = getelementptr i64, ptr %t4698, i64 1
  store i64 %t4696, ptr %t4701
  %t4702 = getelementptr i64, ptr %t4698, i64 2
  store i64 %t4697, ptr %t4702
  %t4703 = getelementptr i64, ptr %t4698, i64 3
  store i64 %a0, ptr %t4703
  %t4704 = getelementptr i64, ptr %t4698, i64 4
  store i64 %t4690, ptr %t4704
  %t4705 = getelementptr i64, ptr %t4698, i64 5
  store i64 %t4700, ptr %t4705
  %t4706 = musttail call fastcc i64 @"scheme.base:code_939"(i64 %t4700, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4706
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4707 = call i64 @rt_null_p(i64 2)
  %t4708 = icmp ne i64 %t4707, 1
  br i1 %t4708, label %then1161, label %else1162
then1161:
  %t4709 = call i64 @rt_vector_length(i64 %a1)
  %t4710 = call i64 @rt_make_vector(i64 %t4709, i64 0)
  %t4711 = call ptr @rt_alloc_words(i64 6)
  %t4712 = ptrtoint ptr %t4711 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_937" to i64), ptr %t4711
  %t4713 = or i64 %t4712, 4
  %t4714 = getelementptr i64, ptr %t4711, i64 1
  store i64 %t4709, ptr %t4714
  %t4715 = getelementptr i64, ptr %t4711, i64 2
  store i64 %t4710, ptr %t4715
  %t4716 = getelementptr i64, ptr %t4711, i64 3
  store i64 %a0, ptr %t4716
  %t4717 = getelementptr i64, ptr %t4711, i64 4
  store i64 %a1, ptr %t4717
  %t4718 = getelementptr i64, ptr %t4711, i64 5
  store i64 %t4713, ptr %t4718
  %t4719 = musttail call fastcc i64 @"scheme.base:code_937"(i64 %t4713, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4719
else1162:
  %t4720 = call i64 @rt_cons(i64 %a1, i64 2)
  %t4721 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4721)
  %t4722 = and i64 %t4721, -8
  %t4723 = inttoptr i64 %t4722 to ptr
  %t4724 = load i64, ptr %t4723
  %t4725 = inttoptr i64 %t4724 to ptr
  %t4726 = call fastcc i64%t4725(i64 %t4721, i64 1, i64 %t4720, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4727 = call i64 @rt_make_vector(i64 %t4726, i64 0)
  %t4728 = call ptr @rt_alloc_words(i64 6)
  %t4729 = ptrtoint ptr %t4728 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_939" to i64), ptr %t4728
  %t4730 = or i64 %t4729, 4
  %t4731 = getelementptr i64, ptr %t4728, i64 1
  store i64 %t4726, ptr %t4731
  %t4732 = getelementptr i64, ptr %t4728, i64 2
  store i64 %t4727, ptr %t4732
  %t4733 = getelementptr i64, ptr %t4728, i64 3
  store i64 %a0, ptr %t4733
  %t4734 = getelementptr i64, ptr %t4728, i64 4
  store i64 %t4720, ptr %t4734
  %t4735 = getelementptr i64, ptr %t4728, i64 5
  store i64 %t4730, ptr %t4735
  %t4736 = musttail call fastcc i64 @"scheme.base:code_939"(i64 %t4730, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4736
}

define fastcc i64 @"scheme.base:code_956"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4740 = icmp eq i64 %argc, 1
  br i1 %t4740, label %argok1164, label %arityerr1163
arityerr1163:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.352)
  unreachable
argok1164:
  %t4741 = and i64 %self, -8
  %t4742 = inttoptr i64 %t4741 to ptr
  %t4743 = getelementptr i64, ptr %t4742, i64 1
  %t4744 = load i64, ptr %t4743
  %t4745 = or i64 %a0, %t4744
  %t4746 = and i64 %t4745, 7
  %t4747 = icmp eq i64 %t4746, 0
  br i1 %t4747, label %fixfast1165, label %fixslow1166
fixfast1165:
  %t4748 = icmp eq i64 %a0, %t4744
  %t4749 = select i1 %t4748, i64 257, i64 1
  br label %fixmerge1167
fixslow1166:
  %t4750 = call i64 @rt_num_eq(i64 %a0, i64 %t4744)
  br label %fixmerge1167
fixmerge1167:
  %t4751 = phi i64 [ %t4749, %fixfast1165 ], [ %t4750, %fixslow1166 ]
  %t4752 = icmp ne i64 %t4751, 1
  br i1 %t4752, label %then1168, label %else1169
then1168:
  %t4753 = load i64, ptr @"emit.internal:void"
  %t4754 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4753, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4754
else1169:
  %t4755 = and i64 %self, -8
  %t4756 = inttoptr i64 %t4755 to ptr
  %t4757 = getelementptr i64, ptr %t4756, i64 3
  %t4758 = load i64, ptr %t4757
  %t4759 = call i64 @rt_vector_ref(i64 %t4758, i64 %a0)
  %t4760 = and i64 %self, -8
  %t4761 = inttoptr i64 %t4760 to ptr
  %t4762 = getelementptr i64, ptr %t4761, i64 2
  %t4763 = load i64, ptr %t4762
  call void @rt_check_callable(i64 %t4763)
  %t4764 = and i64 %t4763, -8
  %t4765 = inttoptr i64 %t4764 to ptr
  %t4766 = load i64, ptr %t4765
  %t4767 = inttoptr i64 %t4766 to ptr
  %t4768 = call fastcc i64%t4767(i64 %t4763, i64 1, i64 %t4759, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4769 = or i64 %a0, 8
  %t4770 = and i64 %t4769, 7
  %t4771 = icmp eq i64 %t4770, 0
  br i1 %t4771, label %fixfast1170, label %fixslow1171
fixfast1170:
  %t4772 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4773 = extractvalue {i64, i1} %t4772, 0
  %t4774 = extractvalue {i64, i1} %t4772, 1
  br i1 %t4774, label %fixslow1171, label %fixmerge1172
fixslow1171:
  %t4775 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1172
fixmerge1172:
  %t4776 = phi i64 [ %t4773, %fixfast1170 ], [ %t4775, %fixslow1171 ]
  %t4777 = musttail call fastcc i64 @"scheme.base:code_956"(i64 %self, i64 1, i64 %t4776, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4777
}

define fastcc i64 @"scheme.base:code_958"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4778 = icmp eq i64 %argc, 1
  br i1 %t4778, label %argok1174, label %arityerr1173
arityerr1173:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.354)
  unreachable
argok1174:
  %t4779 = and i64 %self, -8
  %t4780 = inttoptr i64 %t4779 to ptr
  %t4781 = getelementptr i64, ptr %t4780, i64 1
  %t4782 = load i64, ptr %t4781
  %t4783 = or i64 %a0, %t4782
  %t4784 = and i64 %t4783, 7
  %t4785 = icmp eq i64 %t4784, 0
  br i1 %t4785, label %fixfast1175, label %fixslow1176
fixfast1175:
  %t4786 = icmp eq i64 %a0, %t4782
  %t4787 = select i1 %t4786, i64 257, i64 1
  br label %fixmerge1177
fixslow1176:
  %t4788 = call i64 @rt_num_eq(i64 %a0, i64 %t4782)
  br label %fixmerge1177
fixmerge1177:
  %t4789 = phi i64 [ %t4787, %fixfast1175 ], [ %t4788, %fixslow1176 ]
  %t4790 = icmp ne i64 %t4789, 1
  br i1 %t4790, label %then1178, label %else1179
then1178:
  %t4791 = load i64, ptr @"emit.internal:void"
  %t4792 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4791, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4792
else1179:
  %t4793 = and i64 %self, -8
  %t4794 = inttoptr i64 %t4793 to ptr
  %t4795 = getelementptr i64, ptr %t4794, i64 3
  %t4796 = load i64, ptr %t4795
  %t4797 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4797)
  %t4798 = and i64 %t4797, -8
  %t4799 = inttoptr i64 %t4798 to ptr
  %t4800 = load i64, ptr %t4799
  %t4801 = inttoptr i64 %t4800 to ptr
  %t4802 = call fastcc i64%t4801(i64 %t4797, i64 2, i64 %t4796, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4803 = and i64 %self, -8
  %t4804 = inttoptr i64 %t4803 to ptr
  %t4805 = getelementptr i64, ptr %t4804, i64 2
  %t4806 = load i64, ptr %t4805
  call void @rt_check_callable(i64 %t4806)
  %t4807 = and i64 %t4806, -8
  %t4808 = inttoptr i64 %t4807 to ptr
  %t4809 = load i64, ptr %t4808
  %t4810 = inttoptr i64 %t4809 to ptr
  %t4811 = call i64 @rt_list_length(i64 %t4802)
  %t4812 = add i64 0, %t4811
  %t4813 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t4802, i64 8)
  %t4825 = getelementptr i64, ptr %t4813, i64 0
  %t4817 = load i64, ptr %t4825
  %t4826 = getelementptr i64, ptr %t4813, i64 1
  %t4818 = load i64, ptr %t4826
  %t4827 = getelementptr i64, ptr %t4813, i64 2
  %t4819 = load i64, ptr %t4827
  %t4828 = getelementptr i64, ptr %t4813, i64 3
  %t4820 = load i64, ptr %t4828
  %t4829 = getelementptr i64, ptr %t4813, i64 4
  %t4821 = load i64, ptr %t4829
  %t4830 = getelementptr i64, ptr %t4813, i64 5
  %t4822 = load i64, ptr %t4830
  %t4831 = getelementptr i64, ptr %t4813, i64 6
  %t4823 = load i64, ptr %t4831
  %t4832 = getelementptr i64, ptr %t4813, i64 7
  %t4824 = load i64, ptr %t4832
  %t4814 = icmp sgt i64 %t4812, 8
  %t4815 = getelementptr i64, ptr %t4813, i64 8
  %t4816 = select i1 %t4814, ptr %t4815, ptr null
  %t4833 = call fastcc i64%t4810(i64 %t4806, i64 %t4812, i64 %t4817, i64 %t4818, i64 %t4819, i64 %t4820, i64 %t4821, i64 %t4822, i64 %t4823, i64 %t4824, ptr %t4816)
  %t4834 = or i64 %a0, 8
  %t4835 = and i64 %t4834, 7
  %t4836 = icmp eq i64 %t4835, 0
  br i1 %t4836, label %fixfast1180, label %fixslow1181
fixfast1180:
  %t4837 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4838 = extractvalue {i64, i1} %t4837, 0
  %t4839 = extractvalue {i64, i1} %t4837, 1
  br i1 %t4839, label %fixslow1181, label %fixmerge1182
fixslow1181:
  %t4840 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1182
fixmerge1182:
  %t4841 = phi i64 [ %t4838, %fixfast1180 ], [ %t4840, %fixslow1181 ]
  %t4842 = musttail call fastcc i64 @"scheme.base:code_958"(i64 %self, i64 1, i64 %t4841, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4842
}

define fastcc i64 @"scheme.base:code:vector-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4843 = icmp sge i64 %argc, 2
  br i1 %t4843, label %argok1184, label %arityerr1183
arityerr1183:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.356)
  unreachable
argok1184:
  %t4844 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4844
  %t4845 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4845
  %t4846 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4846
  %t4847 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4847
  %t4848 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4848
  %t4849 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4849
  %t4850 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4850
  %t4851 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4851
  %t4852 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t4853 = call i64 @rt_null_p(i64 %t4852)
  %t4854 = icmp ne i64 %t4853, 1
  br i1 %t4854, label %then1185, label %else1186
then1185:
  %t4855 = call i64 @rt_vector_length(i64 %a1)
  %t4856 = call ptr @rt_alloc_words(i64 5)
  %t4857 = ptrtoint ptr %t4856 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_956" to i64), ptr %t4856
  %t4858 = or i64 %t4857, 4
  %t4859 = getelementptr i64, ptr %t4856, i64 1
  store i64 %t4855, ptr %t4859
  %t4860 = getelementptr i64, ptr %t4856, i64 2
  store i64 %a0, ptr %t4860
  %t4861 = getelementptr i64, ptr %t4856, i64 3
  store i64 %a1, ptr %t4861
  %t4862 = getelementptr i64, ptr %t4856, i64 4
  store i64 %t4858, ptr %t4862
  %t4863 = musttail call fastcc i64 @"scheme.base:code_956"(i64 %t4858, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4863
else1186:
  %t4864 = call i64 @rt_cons(i64 %a1, i64 %t4852)
  %t4865 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4865)
  %t4866 = and i64 %t4865, -8
  %t4867 = inttoptr i64 %t4866 to ptr
  %t4868 = load i64, ptr %t4867
  %t4869 = inttoptr i64 %t4868 to ptr
  %t4870 = call fastcc i64%t4869(i64 %t4865, i64 1, i64 %t4864, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4871 = call ptr @rt_alloc_words(i64 5)
  %t4872 = ptrtoint ptr %t4871 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_958" to i64), ptr %t4871
  %t4873 = or i64 %t4872, 4
  %t4874 = getelementptr i64, ptr %t4871, i64 1
  store i64 %t4870, ptr %t4874
  %t4875 = getelementptr i64, ptr %t4871, i64 2
  store i64 %a0, ptr %t4875
  %t4876 = getelementptr i64, ptr %t4871, i64 3
  store i64 %t4864, ptr %t4876
  %t4877 = getelementptr i64, ptr %t4871, i64 4
  store i64 %t4873, ptr %t4877
  %t4878 = musttail call fastcc i64 @"scheme.base:code_958"(i64 %t4873, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4878
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4879 = call i64 @rt_null_p(i64 2)
  %t4880 = icmp ne i64 %t4879, 1
  br i1 %t4880, label %then1187, label %else1188
then1187:
  %t4881 = call i64 @rt_vector_length(i64 %a1)
  %t4882 = call ptr @rt_alloc_words(i64 5)
  %t4883 = ptrtoint ptr %t4882 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_956" to i64), ptr %t4882
  %t4884 = or i64 %t4883, 4
  %t4885 = getelementptr i64, ptr %t4882, i64 1
  store i64 %t4881, ptr %t4885
  %t4886 = getelementptr i64, ptr %t4882, i64 2
  store i64 %a0, ptr %t4886
  %t4887 = getelementptr i64, ptr %t4882, i64 3
  store i64 %a1, ptr %t4887
  %t4888 = getelementptr i64, ptr %t4882, i64 4
  store i64 %t4884, ptr %t4888
  %t4889 = musttail call fastcc i64 @"scheme.base:code_956"(i64 %t4884, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4889
else1188:
  %t4890 = call i64 @rt_cons(i64 %a1, i64 2)
  %t4891 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4891)
  %t4892 = and i64 %t4891, -8
  %t4893 = inttoptr i64 %t4892 to ptr
  %t4894 = load i64, ptr %t4893
  %t4895 = inttoptr i64 %t4894 to ptr
  %t4896 = call fastcc i64%t4895(i64 %t4891, i64 1, i64 %t4890, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4897 = call ptr @rt_alloc_words(i64 5)
  %t4898 = ptrtoint ptr %t4897 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_958" to i64), ptr %t4897
  %t4899 = or i64 %t4898, 4
  %t4900 = getelementptr i64, ptr %t4897, i64 1
  store i64 %t4896, ptr %t4900
  %t4901 = getelementptr i64, ptr %t4897, i64 2
  store i64 %a0, ptr %t4901
  %t4902 = getelementptr i64, ptr %t4897, i64 3
  store i64 %t4890, ptr %t4902
  %t4903 = getelementptr i64, ptr %t4897, i64 4
  store i64 %t4899, ptr %t4903
  %t4904 = musttail call fastcc i64 @"scheme.base:code_958"(i64 %t4899, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4904
}

define fastcc i64 @"scheme.base:code:vec-min-len"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4908 = icmp eq i64 %argc, 1
  br i1 %t4908, label %argok1190, label %arityerr1189
arityerr1189:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.358)
  unreachable
argok1190:
  %t4909 = call i64 @rt_cdr(i64 %a0)
  %t4910 = call i64 @rt_null_p(i64 %t4909)
  %t4911 = icmp ne i64 %t4910, 1
  br i1 %t4911, label %then1191, label %else1192
then1191:
  %t4912 = call i64 @rt_car(i64 %a0)
  %t4913 = call i64 @rt_vector_length(i64 %t4912)
  ret i64 %t4913
else1192:
  %t4914 = call i64 @rt_car(i64 %a0)
  %t4915 = call i64 @rt_vector_length(i64 %t4914)
  %t4916 = call i64 @rt_cdr(i64 %a0)
  %t4917 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4917)
  %t4918 = and i64 %t4917, -8
  %t4919 = inttoptr i64 %t4918 to ptr
  %t4920 = load i64, ptr %t4919
  %t4921 = inttoptr i64 %t4920 to ptr
  %t4922 = call fastcc i64%t4921(i64 %t4917, i64 1, i64 %t4916, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4923 = or i64 %t4915, %t4922
  %t4924 = and i64 %t4923, 7
  %t4925 = icmp eq i64 %t4924, 0
  br i1 %t4925, label %fixfast1193, label %fixslow1194
fixfast1193:
  %t4926 = icmp slt i64 %t4915, %t4922
  %t4927 = select i1 %t4926, i64 257, i64 1
  br label %fixmerge1195
fixslow1194:
  %t4928 = call i64 @rt_lt(i64 %t4915, i64 %t4922)
  br label %fixmerge1195
fixmerge1195:
  %t4929 = phi i64 [ %t4927, %fixfast1193 ], [ %t4928, %fixslow1194 ]
  %t4930 = icmp ne i64 %t4929, 1
  br i1 %t4930, label %then1196, label %else1197
then1196:
  ret i64 %t4915
else1197:
  ret i64 %t4922
}

define fastcc i64 @"scheme.base:code:vec-nth"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4934 = icmp eq i64 %argc, 2
  br i1 %t4934, label %argok1199, label %arityerr1198
arityerr1198:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.360)
  unreachable
argok1199:
  %t4935 = call i64 @rt_null_p(i64 %a0)
  %t4936 = icmp ne i64 %t4935, 1
  br i1 %t4936, label %then1200, label %else1201
then1200:
  ret i64 2
else1201:
  %t4937 = call i64 @rt_car(i64 %a0)
  %t4938 = call i64 @rt_vector_ref(i64 %t4937, i64 %a1)
  %t4939 = call i64 @rt_cdr(i64 %a0)
  %t4940 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4940)
  %t4941 = and i64 %t4940, -8
  %t4942 = inttoptr i64 %t4941 to ptr
  %t4943 = load i64, ptr %t4942
  %t4944 = inttoptr i64 %t4943 to ptr
  %t4945 = call fastcc i64%t4944(i64 %t4940, i64 2, i64 %t4939, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4946 = call i64 @rt_cons(i64 %t4938, i64 %t4945)
  ret i64 %t4946
}

define fastcc i64 @"scheme.base:code_980"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4950 = icmp eq i64 %argc, 1
  br i1 %t4950, label %argok1203, label %arityerr1202
arityerr1202:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.362)
  unreachable
argok1203:
  %t4951 = and i64 %self, -8
  %t4952 = inttoptr i64 %t4951 to ptr
  %t4953 = getelementptr i64, ptr %t4952, i64 1
  %t4954 = load i64, ptr %t4953
  %t4955 = or i64 %a0, %t4954
  %t4956 = and i64 %t4955, 7
  %t4957 = icmp eq i64 %t4956, 0
  br i1 %t4957, label %fixfast1204, label %fixslow1205
fixfast1204:
  %t4958 = icmp eq i64 %a0, %t4954
  %t4959 = select i1 %t4958, i64 257, i64 1
  br label %fixmerge1206
fixslow1205:
  %t4960 = call i64 @rt_num_eq(i64 %a0, i64 %t4954)
  br label %fixmerge1206
fixmerge1206:
  %t4961 = phi i64 [ %t4959, %fixfast1204 ], [ %t4960, %fixslow1205 ]
  %t4962 = icmp ne i64 %t4961, 1
  br i1 %t4962, label %then1207, label %else1208
then1207:
  %t4963 = and i64 %self, -8
  %t4964 = inttoptr i64 %t4963 to ptr
  %t4965 = getelementptr i64, ptr %t4964, i64 2
  %t4966 = load i64, ptr %t4965
  ret i64 %t4966
else1208:
  %t4967 = and i64 %self, -8
  %t4968 = inttoptr i64 %t4967 to ptr
  %t4969 = getelementptr i64, ptr %t4968, i64 2
  %t4970 = load i64, ptr %t4969
  %t4971 = and i64 %self, -8
  %t4972 = inttoptr i64 %t4971 to ptr
  %t4973 = getelementptr i64, ptr %t4972, i64 3
  %t4974 = load i64, ptr %t4973
  %t4975 = or i64 %a0, %t4974
  %t4976 = and i64 %t4975, 7
  %t4977 = icmp eq i64 %t4976, 0
  br i1 %t4977, label %fixfast1209, label %fixslow1210
fixfast1209:
  %t4978 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t4974)
  %t4979 = extractvalue {i64, i1} %t4978, 0
  %t4980 = extractvalue {i64, i1} %t4978, 1
  br i1 %t4980, label %fixslow1210, label %fixmerge1211
fixslow1210:
  %t4981 = call i64 @rt_sub(i64 %a0, i64 %t4974)
  br label %fixmerge1211
fixmerge1211:
  %t4982 = phi i64 [ %t4979, %fixfast1209 ], [ %t4981, %fixslow1210 ]
  %t4983 = and i64 %self, -8
  %t4984 = inttoptr i64 %t4983 to ptr
  %t4985 = getelementptr i64, ptr %t4984, i64 4
  %t4986 = load i64, ptr %t4985
  %t4987 = call i64 @rt_string_ref(i64 %t4986, i64 %a0)
  %t4988 = call i64 @rt_vector_set(i64 %t4970, i64 %t4982, i64 %t4987)
  %t4989 = or i64 %a0, 8
  %t4990 = and i64 %t4989, 7
  %t4991 = icmp eq i64 %t4990, 0
  br i1 %t4991, label %fixfast1212, label %fixslow1213
fixfast1212:
  %t4992 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4993 = extractvalue {i64, i1} %t4992, 0
  %t4994 = extractvalue {i64, i1} %t4992, 1
  br i1 %t4994, label %fixslow1213, label %fixmerge1214
fixslow1213:
  %t4995 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1214
fixmerge1214:
  %t4996 = phi i64 [ %t4993, %fixfast1212 ], [ %t4995, %fixslow1213 ]
  %t4997 = musttail call fastcc i64 @"scheme.base:code_980"(i64 %self, i64 1, i64 %t4996, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4997
}

define fastcc i64 @"scheme.base:code:string->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4998 = icmp sge i64 %argc, 1
  br i1 %t4998, label %argok1216, label %arityerr1215
arityerr1215:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.364)
  unreachable
argok1216:
  %t4999 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4999
  %t5000 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t5000
  %t5001 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t5001
  %t5002 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t5002
  %t5003 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t5003
  %t5004 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t5004
  %t5005 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t5005
  %t5006 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t5006
  %t5007 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t5008 = call i64 @rt_string_length(i64 %a0)
  %t5009 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5009)
  %t5010 = and i64 %t5009, -8
  %t5011 = inttoptr i64 %t5010 to ptr
  %t5012 = load i64, ptr %t5011
  %t5013 = inttoptr i64 %t5012 to ptr
  %t5014 = call fastcc i64%t5013(i64 %t5009, i64 1, i64 %t5007, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5015 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5015)
  %t5016 = and i64 %t5015, -8
  %t5017 = inttoptr i64 %t5016 to ptr
  %t5018 = load i64, ptr %t5017
  %t5019 = inttoptr i64 %t5018 to ptr
  %t5020 = call fastcc i64%t5019(i64 %t5015, i64 2, i64 %t5007, i64 %t5008, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5021 = load i64, ptr @.sym.slot.366
  %t5022 = icmp eq i64 %t5021, 0
  br i1 %t5022, label %intern1217, label %interned1218
intern1217:
  %t5023 = call i64 @rt_intern(ptr @.str.sym.365)
  store i64 %t5023, ptr @.sym.slot.366
  br label %interned1218
interned1218:
  %t5024 = phi i64 [ %t5021, %argok1216 ], [ %t5023, %intern1217 ]
  %t5025 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5025)
  %t5026 = and i64 %t5025, -8
  %t5027 = inttoptr i64 %t5026 to ptr
  %t5028 = load i64, ptr %t5027
  %t5029 = inttoptr i64 %t5028 to ptr
  %t5030 = call fastcc i64%t5029(i64 %t5025, i64 4, i64 %t5024, i64 %t5014, i64 %t5020, i64 %t5008, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5031 = or i64 %t5020, %t5014
  %t5032 = and i64 %t5031, 7
  %t5033 = icmp eq i64 %t5032, 0
  br i1 %t5033, label %fixfast1219, label %fixslow1220
fixfast1219:
  %t5034 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5020, i64 %t5014)
  %t5035 = extractvalue {i64, i1} %t5034, 0
  %t5036 = extractvalue {i64, i1} %t5034, 1
  br i1 %t5036, label %fixslow1220, label %fixmerge1221
fixslow1220:
  %t5037 = call i64 @rt_sub(i64 %t5020, i64 %t5014)
  br label %fixmerge1221
fixmerge1221:
  %t5038 = phi i64 [ %t5035, %fixfast1219 ], [ %t5037, %fixslow1220 ]
  %t5039 = call i64 @rt_make_vector(i64 %t5038, i64 0)
  %t5040 = call ptr @rt_alloc_words(i64 6)
  %t5041 = ptrtoint ptr %t5040 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_980" to i64), ptr %t5040
  %t5042 = or i64 %t5041, 4
  %t5043 = getelementptr i64, ptr %t5040, i64 1
  store i64 %t5020, ptr %t5043
  %t5044 = getelementptr i64, ptr %t5040, i64 2
  store i64 %t5039, ptr %t5044
  %t5045 = getelementptr i64, ptr %t5040, i64 3
  store i64 %t5014, ptr %t5045
  %t5046 = getelementptr i64, ptr %t5040, i64 4
  store i64 %a0, ptr %t5046
  %t5047 = getelementptr i64, ptr %t5040, i64 5
  store i64 %t5042, ptr %t5047
  %t5048 = musttail call fastcc i64 @"scheme.base:code_980"(i64 %t5042, i64 1, i64 %t5014, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5048
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5049 = call i64 @rt_string_length(i64 %a0)
  %t5050 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5050)
  %t5051 = and i64 %t5050, -8
  %t5052 = inttoptr i64 %t5051 to ptr
  %t5053 = load i64, ptr %t5052
  %t5054 = inttoptr i64 %t5053 to ptr
  %t5055 = call fastcc i64%t5054(i64 %t5050, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5056 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5056)
  %t5057 = and i64 %t5056, -8
  %t5058 = inttoptr i64 %t5057 to ptr
  %t5059 = load i64, ptr %t5058
  %t5060 = inttoptr i64 %t5059 to ptr
  %t5061 = call fastcc i64%t5060(i64 %t5056, i64 2, i64 2, i64 %t5049, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5062 = load i64, ptr @.sym.slot.366
  %t5063 = icmp eq i64 %t5062, 0
  br i1 %t5063, label %intern1222, label %interned1223
intern1222:
  %t5064 = call i64 @rt_intern(ptr @.str.sym.365)
  store i64 %t5064, ptr @.sym.slot.366
  br label %interned1223
interned1223:
  %t5065 = phi i64 [ %t5062, %entry ], [ %t5064, %intern1222 ]
  %t5066 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5066)
  %t5067 = and i64 %t5066, -8
  %t5068 = inttoptr i64 %t5067 to ptr
  %t5069 = load i64, ptr %t5068
  %t5070 = inttoptr i64 %t5069 to ptr
  %t5071 = call fastcc i64%t5070(i64 %t5066, i64 4, i64 %t5065, i64 %t5055, i64 %t5061, i64 %t5049, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5072 = or i64 %t5061, %t5055
  %t5073 = and i64 %t5072, 7
  %t5074 = icmp eq i64 %t5073, 0
  br i1 %t5074, label %fixfast1224, label %fixslow1225
fixfast1224:
  %t5075 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5061, i64 %t5055)
  %t5076 = extractvalue {i64, i1} %t5075, 0
  %t5077 = extractvalue {i64, i1} %t5075, 1
  br i1 %t5077, label %fixslow1225, label %fixmerge1226
fixslow1225:
  %t5078 = call i64 @rt_sub(i64 %t5061, i64 %t5055)
  br label %fixmerge1226
fixmerge1226:
  %t5079 = phi i64 [ %t5076, %fixfast1224 ], [ %t5078, %fixslow1225 ]
  %t5080 = call i64 @rt_make_vector(i64 %t5079, i64 0)
  %t5081 = call ptr @rt_alloc_words(i64 6)
  %t5082 = ptrtoint ptr %t5081 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_980" to i64), ptr %t5081
  %t5083 = or i64 %t5082, 4
  %t5084 = getelementptr i64, ptr %t5081, i64 1
  store i64 %t5061, ptr %t5084
  %t5085 = getelementptr i64, ptr %t5081, i64 2
  store i64 %t5080, ptr %t5085
  %t5086 = getelementptr i64, ptr %t5081, i64 3
  store i64 %t5055, ptr %t5086
  %t5087 = getelementptr i64, ptr %t5081, i64 4
  store i64 %a0, ptr %t5087
  %t5088 = getelementptr i64, ptr %t5081, i64 5
  store i64 %t5083, ptr %t5088
  %t5089 = musttail call fastcc i64 @"scheme.base:code_980"(i64 %t5083, i64 1, i64 %t5055, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5089
}

define fastcc i64 @"scheme.base:code:vector->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t5093 = icmp sge i64 %argc, 1
  br i1 %t5093, label %argok1228, label %arityerr1227
arityerr1227:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.368)
  unreachable
argok1228:
  %t5094 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t5094
  %t5095 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t5095
  %t5096 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t5096
  %t5097 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t5097
  %t5098 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t5098
  %t5099 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t5099
  %t5100 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t5100
  %t5101 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t5101
  %t5102 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t5103 = call i64 @rt_vector_length(i64 %a0)
  %t5104 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5104)
  %t5105 = and i64 %t5104, -8
  %t5106 = inttoptr i64 %t5105 to ptr
  %t5107 = load i64, ptr %t5106
  %t5108 = inttoptr i64 %t5107 to ptr
  %t5109 = call fastcc i64%t5108(i64 %t5104, i64 1, i64 %t5102, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5110 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5110)
  %t5111 = and i64 %t5110, -8
  %t5112 = inttoptr i64 %t5111 to ptr
  %t5113 = load i64, ptr %t5112
  %t5114 = inttoptr i64 %t5113 to ptr
  %t5115 = call fastcc i64%t5114(i64 %t5110, i64 2, i64 %t5102, i64 %t5103, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5116 = load i64, ptr @.sym.slot.370
  %t5117 = icmp eq i64 %t5116, 0
  br i1 %t5117, label %intern1229, label %interned1230
intern1229:
  %t5118 = call i64 @rt_intern(ptr @.str.sym.369)
  store i64 %t5118, ptr @.sym.slot.370
  br label %interned1230
interned1230:
  %t5119 = phi i64 [ %t5116, %argok1228 ], [ %t5118, %intern1229 ]
  %t5120 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5120)
  %t5121 = and i64 %t5120, -8
  %t5122 = inttoptr i64 %t5121 to ptr
  %t5123 = load i64, ptr %t5122
  %t5124 = inttoptr i64 %t5123 to ptr
  %t5125 = call fastcc i64%t5124(i64 %t5120, i64 4, i64 %t5119, i64 %t5109, i64 %t5115, i64 %t5103, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5126 = load i64, ptr @"scheme.base:vector->list"
  call void @rt_check_callable(i64 %t5126)
  %t5127 = and i64 %t5126, -8
  %t5128 = inttoptr i64 %t5127 to ptr
  %t5129 = load i64, ptr %t5128
  %t5130 = inttoptr i64 %t5129 to ptr
  %t5131 = call fastcc i64%t5130(i64 %t5126, i64 3, i64 %a0, i64 %t5109, i64 %t5115, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5132 = call i64 @rt_list_to_string(i64 %t5131)
  ret i64 %t5132
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5133 = call i64 @rt_vector_length(i64 %a0)
  %t5134 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5134)
  %t5135 = and i64 %t5134, -8
  %t5136 = inttoptr i64 %t5135 to ptr
  %t5137 = load i64, ptr %t5136
  %t5138 = inttoptr i64 %t5137 to ptr
  %t5139 = call fastcc i64%t5138(i64 %t5134, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5140 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5140)
  %t5141 = and i64 %t5140, -8
  %t5142 = inttoptr i64 %t5141 to ptr
  %t5143 = load i64, ptr %t5142
  %t5144 = inttoptr i64 %t5143 to ptr
  %t5145 = call fastcc i64%t5144(i64 %t5140, i64 2, i64 2, i64 %t5133, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5146 = load i64, ptr @.sym.slot.370
  %t5147 = icmp eq i64 %t5146, 0
  br i1 %t5147, label %intern1231, label %interned1232
intern1231:
  %t5148 = call i64 @rt_intern(ptr @.str.sym.369)
  store i64 %t5148, ptr @.sym.slot.370
  br label %interned1232
interned1232:
  %t5149 = phi i64 [ %t5146, %entry ], [ %t5148, %intern1231 ]
  %t5150 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5150)
  %t5151 = and i64 %t5150, -8
  %t5152 = inttoptr i64 %t5151 to ptr
  %t5153 = load i64, ptr %t5152
  %t5154 = inttoptr i64 %t5153 to ptr
  %t5155 = call fastcc i64%t5154(i64 %t5150, i64 4, i64 %t5149, i64 %t5139, i64 %t5145, i64 %t5133, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5156 = load i64, ptr @"scheme.base:vector->list"
  call void @rt_check_callable(i64 %t5156)
  %t5157 = and i64 %t5156, -8
  %t5158 = inttoptr i64 %t5157 to ptr
  %t5159 = load i64, ptr %t5158
  %t5160 = inttoptr i64 %t5159 to ptr
  %t5161 = call fastcc i64%t5160(i64 %t5156, i64 3, i64 %a0, i64 %t5139, i64 %t5145, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5162 = call i64 @rt_list_to_string(i64 %t5161)
  ret i64 %t5162
}

define fastcc i64 @"scheme.base:code_1000"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5166 = icmp eq i64 %argc, 1
  br i1 %t5166, label %argok1234, label %arityerr1233
arityerr1233:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.372)
  unreachable
argok1234:
  %t5167 = and i64 %self, -8
  %t5168 = inttoptr i64 %t5167 to ptr
  %t5169 = getelementptr i64, ptr %t5168, i64 1
  %t5170 = load i64, ptr %t5169
  %t5171 = or i64 %a0, %t5170
  %t5172 = and i64 %t5171, 7
  %t5173 = icmp eq i64 %t5172, 0
  br i1 %t5173, label %fixfast1235, label %fixslow1236
fixfast1235:
  %t5174 = icmp eq i64 %a0, %t5170
  %t5175 = select i1 %t5174, i64 257, i64 1
  br label %fixmerge1237
fixslow1236:
  %t5176 = call i64 @rt_num_eq(i64 %a0, i64 %t5170)
  br label %fixmerge1237
fixmerge1237:
  %t5177 = phi i64 [ %t5175, %fixfast1235 ], [ %t5176, %fixslow1236 ]
  %t5178 = icmp ne i64 %t5177, 1
  br i1 %t5178, label %then1238, label %else1239
then1238:
  %t5179 = and i64 %self, -8
  %t5180 = inttoptr i64 %t5179 to ptr
  %t5181 = getelementptr i64, ptr %t5180, i64 2
  %t5182 = load i64, ptr %t5181
  ret i64 %t5182
else1239:
  %t5183 = and i64 %self, -8
  %t5184 = inttoptr i64 %t5183 to ptr
  %t5185 = getelementptr i64, ptr %t5184, i64 3
  %t5186 = load i64, ptr %t5185
  %t5187 = and i64 %self, -8
  %t5188 = inttoptr i64 %t5187 to ptr
  %t5189 = getelementptr i64, ptr %t5188, i64 4
  %t5190 = load i64, ptr %t5189
  %t5191 = and i64 %self, -8
  %t5192 = inttoptr i64 %t5191 to ptr
  %t5193 = getelementptr i64, ptr %t5192, i64 5
  %t5194 = load i64, ptr %t5193
  %t5195 = and i64 %self, -8
  %t5196 = inttoptr i64 %t5195 to ptr
  %t5197 = getelementptr i64, ptr %t5196, i64 6
  %t5198 = load i64, ptr %t5197
  %t5199 = load i64, ptr @"scheme.base:str-map-call"
  call void @rt_check_callable(i64 %t5199)
  %t5200 = and i64 %t5199, -8
  %t5201 = inttoptr i64 %t5200 to ptr
  %t5202 = load i64, ptr %t5201
  %t5203 = inttoptr i64 %t5202 to ptr
  %t5204 = call fastcc i64%t5203(i64 %t5199, i64 5, i64 %t5186, i64 %t5190, i64 %t5194, i64 %t5198, i64 %a0, i64 0, i64 0, i64 0, ptr null)
  %t5205 = call i64 @rt_char_p(i64 %t5204)
  %t5206 = icmp ne i64 %t5205, 1
  br i1 %t5206, label %then1240, label %else1241
then1240:
  %t5207 = and i64 %self, -8
  %t5208 = inttoptr i64 %t5207 to ptr
  %t5209 = getelementptr i64, ptr %t5208, i64 2
  %t5210 = load i64, ptr %t5209
  %t5211 = call i64 @rt_string_set(i64 %t5210, i64 %a0, i64 %t5204)
  %t5212 = or i64 %a0, 8
  %t5213 = and i64 %t5212, 7
  %t5214 = icmp eq i64 %t5213, 0
  br i1 %t5214, label %fixfast1242, label %fixslow1243
fixfast1242:
  %t5215 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5216 = extractvalue {i64, i1} %t5215, 0
  %t5217 = extractvalue {i64, i1} %t5215, 1
  br i1 %t5217, label %fixslow1243, label %fixmerge1244
fixslow1243:
  %t5218 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1244
fixmerge1244:
  %t5219 = phi i64 [ %t5216, %fixfast1242 ], [ %t5218, %fixslow1243 ]
  %t5220 = musttail call fastcc i64 @"scheme.base:code_1000"(i64 %self, i64 1, i64 %t5219, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5220
else1241:
  %t5221 = and i64 %self, -8
  %t5222 = inttoptr i64 %t5221 to ptr
  %t5223 = getelementptr i64, ptr %t5222, i64 3
  %t5224 = load i64, ptr %t5223
  %t5225 = and i64 %self, -8
  %t5226 = inttoptr i64 %t5225 to ptr
  %t5227 = getelementptr i64, ptr %t5226, i64 4
  %t5228 = load i64, ptr %t5227
  %t5229 = and i64 %self, -8
  %t5230 = inttoptr i64 %t5229 to ptr
  %t5231 = getelementptr i64, ptr %t5230, i64 5
  %t5232 = load i64, ptr %t5231
  %t5233 = and i64 %self, -8
  %t5234 = inttoptr i64 %t5233 to ptr
  %t5235 = getelementptr i64, ptr %t5234, i64 6
  %t5236 = load i64, ptr %t5235
  %t5237 = and i64 %self, -8
  %t5238 = inttoptr i64 %t5237 to ptr
  %t5239 = getelementptr i64, ptr %t5238, i64 1
  %t5240 = load i64, ptr %t5239
  %t5241 = or i64 %a0, 8
  %t5242 = and i64 %t5241, 7
  %t5243 = icmp eq i64 %t5242, 0
  br i1 %t5243, label %fixfast1245, label %fixslow1246
fixfast1245:
  %t5244 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5245 = extractvalue {i64, i1} %t5244, 0
  %t5246 = extractvalue {i64, i1} %t5244, 1
  br i1 %t5246, label %fixslow1246, label %fixmerge1247
fixslow1246:
  %t5247 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1247
fixmerge1247:
  %t5248 = phi i64 [ %t5245, %fixfast1245 ], [ %t5247, %fixslow1246 ]
  %t5249 = load i64, ptr @"scheme.base:str-map-piece"
  call void @rt_check_callable(i64 %t5249)
  %t5250 = and i64 %t5249, -8
  %t5251 = inttoptr i64 %t5250 to ptr
  %t5252 = load i64, ptr %t5251
  %t5253 = inttoptr i64 %t5252 to ptr
  %t5254 = call fastcc i64%t5253(i64 %t5249, i64 1, i64 %t5204, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5255 = and i64 %self, -8
  %t5256 = inttoptr i64 %t5255 to ptr
  %t5257 = getelementptr i64, ptr %t5256, i64 2
  %t5258 = load i64, ptr %t5257
  %t5259 = call i64 @rt_substring(i64 %t5258, i64 0, i64 %a0)
  %t5260 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t5260)
  %t5261 = and i64 %t5260, -8
  %t5262 = inttoptr i64 %t5261 to ptr
  %t5263 = load i64, ptr %t5262
  %t5264 = inttoptr i64 %t5263 to ptr
  %t5265 = call fastcc i64%t5264(i64 %t5260, i64 2, i64 %t5254, i64 %t5259, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5266 = load i64, ptr @"scheme.base:str-map-rest"
  call void @rt_check_callable(i64 %t5266)
  %t5267 = and i64 %t5266, -8
  %t5268 = inttoptr i64 %t5267 to ptr
  %t5269 = load i64, ptr %t5268
  %t5270 = inttoptr i64 %t5269 to ptr
  %t5271 = musttail call fastcc i64 %t5270(i64 %t5266, i64 7, i64 %t5224, i64 %t5228, i64 %t5232, i64 %t5236, i64 %t5240, i64 %t5248, i64 %t5265, i64 0, ptr null)
  ret i64 %t5271
}

define fastcc i64 @"scheme.base:code:string-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t5272 = icmp sge i64 %argc, 2
  br i1 %t5272, label %argok1249, label %arityerr1248
arityerr1248:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.374)
  unreachable
argok1249:
  %t5273 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t5273
  %t5274 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t5274
  %t5275 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t5275
  %t5276 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t5276
  %t5277 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t5277
  %t5278 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t5278
  %t5279 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t5279
  %t5280 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t5280
  %t5281 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t5282 = call i64 @rt_cons(i64 %a1, i64 %t5281)
  %t5283 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5283)
  %t5284 = and i64 %t5283, -8
  %t5285 = inttoptr i64 %t5284 to ptr
  %t5286 = load i64, ptr %t5285
  %t5287 = inttoptr i64 %t5286 to ptr
  %t5288 = call fastcc i64%t5287(i64 %t5283, i64 1, i64 %t5282, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5289 = call i64 @rt_make_string_fill(i64 %t5288, i64 8201)
  %t5290 = call ptr @rt_alloc_words(i64 8)
  %t5291 = ptrtoint ptr %t5290 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1000" to i64), ptr %t5290
  %t5292 = or i64 %t5291, 4
  %t5293 = getelementptr i64, ptr %t5290, i64 1
  store i64 %t5288, ptr %t5293
  %t5294 = getelementptr i64, ptr %t5290, i64 2
  store i64 %t5289, ptr %t5294
  %t5295 = getelementptr i64, ptr %t5290, i64 3
  store i64 %a0, ptr %t5295
  %t5296 = getelementptr i64, ptr %t5290, i64 4
  store i64 %a1, ptr %t5296
  %t5297 = getelementptr i64, ptr %t5290, i64 5
  store i64 %t5281, ptr %t5297
  %t5298 = getelementptr i64, ptr %t5290, i64 6
  store i64 %t5282, ptr %t5298
  %t5299 = getelementptr i64, ptr %t5290, i64 7
  store i64 %t5292, ptr %t5299
  %t5300 = musttail call fastcc i64 @"scheme.base:code_1000"(i64 %t5292, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5300
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5301 = call i64 @rt_cons(i64 %a1, i64 2)
  %t5302 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5302)
  %t5303 = and i64 %t5302, -8
  %t5304 = inttoptr i64 %t5303 to ptr
  %t5305 = load i64, ptr %t5304
  %t5306 = inttoptr i64 %t5305 to ptr
  %t5307 = call fastcc i64%t5306(i64 %t5302, i64 1, i64 %t5301, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5308 = call i64 @rt_make_string_fill(i64 %t5307, i64 8201)
  %t5309 = call ptr @rt_alloc_words(i64 8)
  %t5310 = ptrtoint ptr %t5309 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1000" to i64), ptr %t5309
  %t5311 = or i64 %t5310, 4
  %t5312 = getelementptr i64, ptr %t5309, i64 1
  store i64 %t5307, ptr %t5312
  %t5313 = getelementptr i64, ptr %t5309, i64 2
  store i64 %t5308, ptr %t5313
  %t5314 = getelementptr i64, ptr %t5309, i64 3
  store i64 %a0, ptr %t5314
  %t5315 = getelementptr i64, ptr %t5309, i64 4
  store i64 %a1, ptr %t5315
  %t5316 = getelementptr i64, ptr %t5309, i64 5
  store i64 2, ptr %t5316
  %t5317 = getelementptr i64, ptr %t5309, i64 6
  store i64 %t5301, ptr %t5317
  %t5318 = getelementptr i64, ptr %t5309, i64 7
  store i64 %t5311, ptr %t5318
  %t5319 = musttail call fastcc i64 @"scheme.base:code_1000"(i64 %t5311, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5319
}

define fastcc i64 @"scheme.base:code:str-map-call"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5323 = icmp eq i64 %argc, 5
  br i1 %t5323, label %argok1251, label %arityerr1250
arityerr1250:
  call void @rt_arity_error(i64 5, i64 %argc, ptr @.proc.376)
  unreachable
argok1251:
  %t5324 = call i64 @rt_null_p(i64 %a2)
  %t5325 = icmp ne i64 %t5324, 1
  br i1 %t5325, label %then1252, label %else1253
then1252:
  %t5326 = call i64 @rt_string_ref(i64 %a1, i64 %a4)
  call void @rt_check_callable(i64 %a0)
  %t5327 = and i64 %a0, -8
  %t5328 = inttoptr i64 %t5327 to ptr
  %t5329 = load i64, ptr %t5328
  %t5330 = inttoptr i64 %t5329 to ptr
  %t5331 = musttail call fastcc i64 %t5330(i64 %a0, i64 1, i64 %t5326, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5331
else1253:
  %t5332 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5332)
  %t5333 = and i64 %t5332, -8
  %t5334 = inttoptr i64 %t5333 to ptr
  %t5335 = load i64, ptr %t5334
  %t5336 = inttoptr i64 %t5335 to ptr
  %t5337 = call fastcc i64%t5336(i64 %t5332, i64 2, i64 %a3, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  call void @rt_check_callable(i64 %a0)
  %t5338 = and i64 %a0, -8
  %t5339 = inttoptr i64 %t5338 to ptr
  %t5340 = load i64, ptr %t5339
  %t5341 = inttoptr i64 %t5340 to ptr
  %t5342 = call i64 @rt_list_length(i64 %t5337)
  %t5343 = add i64 0, %t5342
  %t5344 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t5337, i64 8)
  %t5356 = getelementptr i64, ptr %t5344, i64 0
  %t5348 = load i64, ptr %t5356
  %t5357 = getelementptr i64, ptr %t5344, i64 1
  %t5349 = load i64, ptr %t5357
  %t5358 = getelementptr i64, ptr %t5344, i64 2
  %t5350 = load i64, ptr %t5358
  %t5359 = getelementptr i64, ptr %t5344, i64 3
  %t5351 = load i64, ptr %t5359
  %t5360 = getelementptr i64, ptr %t5344, i64 4
  %t5352 = load i64, ptr %t5360
  %t5361 = getelementptr i64, ptr %t5344, i64 5
  %t5353 = load i64, ptr %t5361
  %t5362 = getelementptr i64, ptr %t5344, i64 6
  %t5354 = load i64, ptr %t5362
  %t5363 = getelementptr i64, ptr %t5344, i64 7
  %t5355 = load i64, ptr %t5363
  %t5345 = icmp sgt i64 %t5343, 8
  %t5346 = getelementptr i64, ptr %t5344, i64 8
  %t5347 = select i1 %t5345, ptr %t5346, ptr null
  %t5364 = musttail call fastcc i64 %t5341(i64 %a0, i64 %t5343, i64 %t5348, i64 %t5349, i64 %t5350, i64 %t5351, i64 %t5352, i64 %t5353, i64 %t5354, i64 %t5355, ptr %t5347)
  ret i64 %t5364
}

define fastcc i64 @"scheme.base:code:str-map-piece"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5368 = icmp eq i64 %argc, 1
  br i1 %t5368, label %argok1255, label %arityerr1254
arityerr1254:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.378)
  unreachable
argok1255:
  %t5369 = call i64 @rt_char_p(i64 %a0)
  %t5370 = icmp ne i64 %t5369, 1
  br i1 %t5370, label %then1256, label %else1257
then1256:
  %t5371 = load i64, ptr @"scheme.base:string"
  call void @rt_check_callable(i64 %t5371)
  %t5372 = and i64 %t5371, -8
  %t5373 = inttoptr i64 %t5372 to ptr
  %t5374 = load i64, ptr %t5373
  %t5375 = inttoptr i64 %t5374 to ptr
  %t5376 = musttail call fastcc i64 %t5375(i64 %t5371, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5376
else1257:
  %t5377 = call i64 @rt_string_p(i64 %a0)
  %t5378 = icmp ne i64 %t5377, 1
  br i1 %t5378, label %then1258, label %else1259
then1258:
  ret i64 %a0
else1259:
  %t5379 = ptrtoint ptr @.str.obj.380 to i64
  %t5380 = or i64 %t5379, 7
  %t5381 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t5381)
  %t5382 = and i64 %t5381, -8
  %t5383 = inttoptr i64 %t5382 to ptr
  %t5384 = load i64, ptr %t5383
  %t5385 = inttoptr i64 %t5384 to ptr
  %t5386 = musttail call fastcc i64 %t5385(i64 %t5381, i64 2, i64 %t5380, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5386
}

define fastcc i64 @"scheme.base:code:str-map-rest"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5390 = icmp eq i64 %argc, 7
  br i1 %t5390, label %argok1261, label %arityerr1260
arityerr1260:
  call void @rt_arity_error(i64 7, i64 %argc, ptr @.proc.382)
  unreachable
argok1261:
  %t5391 = or i64 %a5, %a4
  %t5392 = and i64 %t5391, 7
  %t5393 = icmp eq i64 %t5392, 0
  br i1 %t5393, label %fixfast1262, label %fixslow1263
fixfast1262:
  %t5394 = icmp eq i64 %a5, %a4
  %t5395 = select i1 %t5394, i64 257, i64 1
  br label %fixmerge1264
fixslow1263:
  %t5396 = call i64 @rt_num_eq(i64 %a5, i64 %a4)
  br label %fixmerge1264
fixmerge1264:
  %t5397 = phi i64 [ %t5395, %fixfast1262 ], [ %t5396, %fixslow1263 ]
  %t5398 = icmp ne i64 %t5397, 1
  br i1 %t5398, label %then1265, label %else1266
then1265:
  %t5399 = load i64, ptr @"scheme.base:str-concat-reverse"
  call void @rt_check_callable(i64 %t5399)
  %t5400 = and i64 %t5399, -8
  %t5401 = inttoptr i64 %t5400 to ptr
  %t5402 = load i64, ptr %t5401
  %t5403 = inttoptr i64 %t5402 to ptr
  %t5404 = musttail call fastcc i64 %t5403(i64 %t5399, i64 1, i64 %a6, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5404
else1266:
  %t5405 = or i64 %a5, 8
  %t5406 = and i64 %t5405, 7
  %t5407 = icmp eq i64 %t5406, 0
  br i1 %t5407, label %fixfast1267, label %fixslow1268
fixfast1267:
  %t5408 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a5, i64 8)
  %t5409 = extractvalue {i64, i1} %t5408, 0
  %t5410 = extractvalue {i64, i1} %t5408, 1
  br i1 %t5410, label %fixslow1268, label %fixmerge1269
fixslow1268:
  %t5411 = call i64 @rt_add(i64 %a5, i64 8)
  br label %fixmerge1269
fixmerge1269:
  %t5412 = phi i64 [ %t5409, %fixfast1267 ], [ %t5411, %fixslow1268 ]
  %t5413 = load i64, ptr @"scheme.base:str-map-call"
  call void @rt_check_callable(i64 %t5413)
  %t5414 = and i64 %t5413, -8
  %t5415 = inttoptr i64 %t5414 to ptr
  %t5416 = load i64, ptr %t5415
  %t5417 = inttoptr i64 %t5416 to ptr
  %t5418 = call fastcc i64%t5417(i64 %t5413, i64 5, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a5, i64 0, i64 0, i64 0, ptr null)
  %t5419 = load i64, ptr @"scheme.base:str-map-piece"
  call void @rt_check_callable(i64 %t5419)
  %t5420 = and i64 %t5419, -8
  %t5421 = inttoptr i64 %t5420 to ptr
  %t5422 = load i64, ptr %t5421
  %t5423 = inttoptr i64 %t5422 to ptr
  %t5424 = call fastcc i64%t5423(i64 %t5419, i64 1, i64 %t5418, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5425 = call i64 @rt_cons(i64 %t5424, i64 %a6)
  %t5426 = load i64, ptr @"scheme.base:str-map-rest"
  call void @rt_check_callable(i64 %t5426)
  %t5427 = and i64 %t5426, -8
  %t5428 = inttoptr i64 %t5427 to ptr
  %t5429 = load i64, ptr %t5428
  %t5430 = inttoptr i64 %t5429 to ptr
  %t5431 = musttail call fastcc i64 %t5430(i64 %t5426, i64 7, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %t5412, i64 %t5425, i64 0, ptr null)
  ret i64 %t5431
}

define fastcc i64 @"scheme.base:code_1035"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5435 = icmp eq i64 %argc, 1
  br i1 %t5435, label %argok1271, label %arityerr1270
arityerr1270:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.384)
  unreachable
argok1271:
  %t5436 = and i64 %self, -8
  %t5437 = inttoptr i64 %t5436 to ptr
  %t5438 = getelementptr i64, ptr %t5437, i64 1
  %t5439 = load i64, ptr %t5438
  %t5440 = or i64 %a0, %t5439
  %t5441 = and i64 %t5440, 7
  %t5442 = icmp eq i64 %t5441, 0
  br i1 %t5442, label %fixfast1272, label %fixslow1273
fixfast1272:
  %t5443 = icmp eq i64 %a0, %t5439
  %t5444 = select i1 %t5443, i64 257, i64 1
  br label %fixmerge1274
fixslow1273:
  %t5445 = call i64 @rt_num_eq(i64 %a0, i64 %t5439)
  br label %fixmerge1274
fixmerge1274:
  %t5446 = phi i64 [ %t5444, %fixfast1272 ], [ %t5445, %fixslow1273 ]
  %t5447 = icmp ne i64 %t5446, 1
  br i1 %t5447, label %then1275, label %else1276
then1275:
  %t5448 = and i64 %self, -8
  %t5449 = inttoptr i64 %t5448 to ptr
  %t5450 = getelementptr i64, ptr %t5449, i64 3
  %t5451 = load i64, ptr %t5450
  %t5452 = call i64 @rt_cdr(i64 %t5451)
  %t5453 = and i64 %self, -8
  %t5454 = inttoptr i64 %t5453 to ptr
  %t5455 = getelementptr i64, ptr %t5454, i64 4
  %t5456 = load i64, ptr %t5455
  %t5457 = and i64 %self, -8
  %t5458 = inttoptr i64 %t5457 to ptr
  %t5459 = getelementptr i64, ptr %t5458, i64 2
  %t5460 = load i64, ptr %t5459
  %t5461 = musttail call fastcc i64 @"scheme.base:code_1033"(i64 %t5460, i64 2, i64 %t5452, i64 %t5456, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5461
else1276:
  %t5462 = and i64 %self, -8
  %t5463 = inttoptr i64 %t5462 to ptr
  %t5464 = getelementptr i64, ptr %t5463, i64 5
  %t5465 = load i64, ptr %t5464
  %t5466 = and i64 %self, -8
  %t5467 = inttoptr i64 %t5466 to ptr
  %t5468 = getelementptr i64, ptr %t5467, i64 4
  %t5469 = load i64, ptr %t5468
  %t5470 = or i64 %t5469, %a0
  %t5471 = and i64 %t5470, 7
  %t5472 = icmp eq i64 %t5471, 0
  br i1 %t5472, label %fixfast1277, label %fixslow1278
fixfast1277:
  %t5473 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5469, i64 %a0)
  %t5474 = extractvalue {i64, i1} %t5473, 0
  %t5475 = extractvalue {i64, i1} %t5473, 1
  br i1 %t5475, label %fixslow1278, label %fixmerge1279
fixslow1278:
  %t5476 = call i64 @rt_add(i64 %t5469, i64 %a0)
  br label %fixmerge1279
fixmerge1279:
  %t5477 = phi i64 [ %t5474, %fixfast1277 ], [ %t5476, %fixslow1278 ]
  %t5478 = and i64 %self, -8
  %t5479 = inttoptr i64 %t5478 to ptr
  %t5480 = getelementptr i64, ptr %t5479, i64 6
  %t5481 = load i64, ptr %t5480
  %t5482 = call i64 @rt_string_ref(i64 %t5481, i64 %a0)
  %t5483 = call i64 @rt_string_set(i64 %t5465, i64 %t5477, i64 %t5482)
  %t5484 = or i64 %a0, 8
  %t5485 = and i64 %t5484, 7
  %t5486 = icmp eq i64 %t5485, 0
  br i1 %t5486, label %fixfast1280, label %fixslow1281
fixfast1280:
  %t5487 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5488 = extractvalue {i64, i1} %t5487, 0
  %t5489 = extractvalue {i64, i1} %t5487, 1
  br i1 %t5489, label %fixslow1281, label %fixmerge1282
fixslow1281:
  %t5490 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1282
fixmerge1282:
  %t5491 = phi i64 [ %t5488, %fixfast1280 ], [ %t5490, %fixslow1281 ]
  %t5492 = musttail call fastcc i64 @"scheme.base:code_1035"(i64 %self, i64 1, i64 %t5491, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5492
}

define fastcc i64 @"scheme.base:code_1033"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5493 = icmp eq i64 %argc, 2
  br i1 %t5493, label %argok1284, label %arityerr1283
arityerr1283:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.386)
  unreachable
argok1284:
  %t5494 = call i64 @rt_null_p(i64 %a0)
  %t5495 = icmp ne i64 %t5494, 1
  br i1 %t5495, label %then1285, label %else1286
then1285:
  %t5496 = and i64 %self, -8
  %t5497 = inttoptr i64 %t5496 to ptr
  %t5498 = getelementptr i64, ptr %t5497, i64 1
  %t5499 = load i64, ptr %t5498
  ret i64 %t5499
else1286:
  %t5500 = call i64 @rt_car(i64 %a0)
  %t5501 = call i64 @rt_string_length(i64 %t5500)
  %t5502 = or i64 %a1, %t5501
  %t5503 = and i64 %t5502, 7
  %t5504 = icmp eq i64 %t5503, 0
  br i1 %t5504, label %fixfast1287, label %fixslow1288
fixfast1287:
  %t5505 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a1, i64 %t5501)
  %t5506 = extractvalue {i64, i1} %t5505, 0
  %t5507 = extractvalue {i64, i1} %t5505, 1
  br i1 %t5507, label %fixslow1288, label %fixmerge1289
fixslow1288:
  %t5508 = call i64 @rt_sub(i64 %a1, i64 %t5501)
  br label %fixmerge1289
fixmerge1289:
  %t5509 = phi i64 [ %t5506, %fixfast1287 ], [ %t5508, %fixslow1288 ]
  %t5510 = call ptr @rt_alloc_words(i64 8)
  %t5511 = ptrtoint ptr %t5510 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1035" to i64), ptr %t5510
  %t5512 = or i64 %t5511, 4
  %t5513 = getelementptr i64, ptr %t5510, i64 1
  store i64 %t5501, ptr %t5513
  %t5514 = and i64 %self, -8
  %t5515 = inttoptr i64 %t5514 to ptr
  %t5516 = getelementptr i64, ptr %t5515, i64 2
  %t5517 = load i64, ptr %t5516
  %t5518 = getelementptr i64, ptr %t5510, i64 2
  store i64 %t5517, ptr %t5518
  %t5519 = getelementptr i64, ptr %t5510, i64 3
  store i64 %a0, ptr %t5519
  %t5520 = getelementptr i64, ptr %t5510, i64 4
  store i64 %t5509, ptr %t5520
  %t5521 = and i64 %self, -8
  %t5522 = inttoptr i64 %t5521 to ptr
  %t5523 = getelementptr i64, ptr %t5522, i64 1
  %t5524 = load i64, ptr %t5523
  %t5525 = getelementptr i64, ptr %t5510, i64 5
  store i64 %t5524, ptr %t5525
  %t5526 = getelementptr i64, ptr %t5510, i64 6
  store i64 %t5500, ptr %t5526
  %t5527 = getelementptr i64, ptr %t5510, i64 7
  store i64 %t5512, ptr %t5527
  %t5528 = musttail call fastcc i64 @"scheme.base:code_1035"(i64 %t5512, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5528
}

define fastcc i64 @"scheme.base:code:str-concat-reverse"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5529 = icmp eq i64 %argc, 1
  br i1 %t5529, label %argok1291, label %arityerr1290
arityerr1290:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.388)
  unreachable
argok1291:
  %t5530 = load i64, ptr @"scheme.base:str-total-length"
  call void @rt_check_callable(i64 %t5530)
  %t5531 = and i64 %t5530, -8
  %t5532 = inttoptr i64 %t5531 to ptr
  %t5533 = load i64, ptr %t5532
  %t5534 = inttoptr i64 %t5533 to ptr
  %t5535 = call fastcc i64%t5534(i64 %t5530, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5536 = call i64 @rt_make_string_fill(i64 %t5535, i64 8201)
  %t5537 = call ptr @rt_alloc_words(i64 3)
  %t5538 = ptrtoint ptr %t5537 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1033" to i64), ptr %t5537
  %t5539 = or i64 %t5538, 4
  %t5540 = getelementptr i64, ptr %t5537, i64 1
  store i64 %t5536, ptr %t5540
  %t5541 = getelementptr i64, ptr %t5537, i64 2
  store i64 %t5539, ptr %t5541
  %t5542 = call i64 @rt_string_length(i64 %t5536)
  %t5543 = musttail call fastcc i64 @"scheme.base:code_1033"(i64 %t5539, i64 2, i64 %a0, i64 %t5542, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5543
}

define fastcc i64 @"scheme.base:code:str-total-length"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5547 = icmp eq i64 %argc, 2
  br i1 %t5547, label %argok1293, label %arityerr1292
arityerr1292:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.390)
  unreachable
argok1293:
  %t5548 = call i64 @rt_null_p(i64 %a0)
  %t5549 = icmp ne i64 %t5548, 1
  br i1 %t5549, label %then1294, label %else1295
then1294:
  ret i64 %a1
else1295:
  %t5550 = call i64 @rt_cdr(i64 %a0)
  %t5551 = call i64 @rt_car(i64 %a0)
  %t5552 = call i64 @rt_string_length(i64 %t5551)
  %t5553 = or i64 %a1, %t5552
  %t5554 = and i64 %t5553, 7
  %t5555 = icmp eq i64 %t5554, 0
  br i1 %t5555, label %fixfast1296, label %fixslow1297
fixfast1296:
  %t5556 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t5552)
  %t5557 = extractvalue {i64, i1} %t5556, 0
  %t5558 = extractvalue {i64, i1} %t5556, 1
  br i1 %t5558, label %fixslow1297, label %fixmerge1298
fixslow1297:
  %t5559 = call i64 @rt_add(i64 %a1, i64 %t5552)
  br label %fixmerge1298
fixmerge1298:
  %t5560 = phi i64 [ %t5557, %fixfast1296 ], [ %t5559, %fixslow1297 ]
  %t5561 = load i64, ptr @"scheme.base:str-total-length"
  call void @rt_check_callable(i64 %t5561)
  %t5562 = and i64 %t5561, -8
  %t5563 = inttoptr i64 %t5562 to ptr
  %t5564 = load i64, ptr %t5563
  %t5565 = inttoptr i64 %t5564 to ptr
  %t5566 = musttail call fastcc i64 %t5565(i64 %t5561, i64 2, i64 %t5550, i64 %t5560, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5566
}

define fastcc i64 @"scheme.base:code_1055"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5570 = icmp eq i64 %argc, 1
  br i1 %t5570, label %argok1300, label %arityerr1299
arityerr1299:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.392)
  unreachable
argok1300:
  %t5571 = and i64 %self, -8
  %t5572 = inttoptr i64 %t5571 to ptr
  %t5573 = getelementptr i64, ptr %t5572, i64 1
  %t5574 = load i64, ptr %t5573
  %t5575 = or i64 %a0, %t5574
  %t5576 = and i64 %t5575, 7
  %t5577 = icmp eq i64 %t5576, 0
  br i1 %t5577, label %fixfast1301, label %fixslow1302
fixfast1301:
  %t5578 = icmp eq i64 %a0, %t5574
  %t5579 = select i1 %t5578, i64 257, i64 1
  br label %fixmerge1303
fixslow1302:
  %t5580 = call i64 @rt_num_eq(i64 %a0, i64 %t5574)
  br label %fixmerge1303
fixmerge1303:
  %t5581 = phi i64 [ %t5579, %fixfast1301 ], [ %t5580, %fixslow1302 ]
  %t5582 = icmp ne i64 %t5581, 1
  br i1 %t5582, label %then1304, label %else1305
then1304:
  %t5583 = load i64, ptr @"emit.internal:void"
  %t5584 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5583, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5584
else1305:
  %t5585 = and i64 %self, -8
  %t5586 = inttoptr i64 %t5585 to ptr
  %t5587 = getelementptr i64, ptr %t5586, i64 3
  %t5588 = load i64, ptr %t5587
  %t5589 = call i64 @rt_string_ref(i64 %t5588, i64 %a0)
  %t5590 = and i64 %self, -8
  %t5591 = inttoptr i64 %t5590 to ptr
  %t5592 = getelementptr i64, ptr %t5591, i64 2
  %t5593 = load i64, ptr %t5592
  call void @rt_check_callable(i64 %t5593)
  %t5594 = and i64 %t5593, -8
  %t5595 = inttoptr i64 %t5594 to ptr
  %t5596 = load i64, ptr %t5595
  %t5597 = inttoptr i64 %t5596 to ptr
  %t5598 = call fastcc i64%t5597(i64 %t5593, i64 1, i64 %t5589, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5599 = or i64 %a0, 8
  %t5600 = and i64 %t5599, 7
  %t5601 = icmp eq i64 %t5600, 0
  br i1 %t5601, label %fixfast1306, label %fixslow1307
fixfast1306:
  %t5602 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5603 = extractvalue {i64, i1} %t5602, 0
  %t5604 = extractvalue {i64, i1} %t5602, 1
  br i1 %t5604, label %fixslow1307, label %fixmerge1308
fixslow1307:
  %t5605 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1308
fixmerge1308:
  %t5606 = phi i64 [ %t5603, %fixfast1306 ], [ %t5605, %fixslow1307 ]
  %t5607 = musttail call fastcc i64 @"scheme.base:code_1055"(i64 %self, i64 1, i64 %t5606, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5607
}

define fastcc i64 @"scheme.base:code_1057"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5608 = icmp eq i64 %argc, 1
  br i1 %t5608, label %argok1310, label %arityerr1309
arityerr1309:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.394)
  unreachable
argok1310:
  %t5609 = and i64 %self, -8
  %t5610 = inttoptr i64 %t5609 to ptr
  %t5611 = getelementptr i64, ptr %t5610, i64 1
  %t5612 = load i64, ptr %t5611
  %t5613 = or i64 %a0, %t5612
  %t5614 = and i64 %t5613, 7
  %t5615 = icmp eq i64 %t5614, 0
  br i1 %t5615, label %fixfast1311, label %fixslow1312
fixfast1311:
  %t5616 = icmp eq i64 %a0, %t5612
  %t5617 = select i1 %t5616, i64 257, i64 1
  br label %fixmerge1313
fixslow1312:
  %t5618 = call i64 @rt_num_eq(i64 %a0, i64 %t5612)
  br label %fixmerge1313
fixmerge1313:
  %t5619 = phi i64 [ %t5617, %fixfast1311 ], [ %t5618, %fixslow1312 ]
  %t5620 = icmp ne i64 %t5619, 1
  br i1 %t5620, label %then1314, label %else1315
then1314:
  %t5621 = load i64, ptr @"emit.internal:void"
  %t5622 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5621, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5622
else1315:
  %t5623 = and i64 %self, -8
  %t5624 = inttoptr i64 %t5623 to ptr
  %t5625 = getelementptr i64, ptr %t5624, i64 3
  %t5626 = load i64, ptr %t5625
  %t5627 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5627)
  %t5628 = and i64 %t5627, -8
  %t5629 = inttoptr i64 %t5628 to ptr
  %t5630 = load i64, ptr %t5629
  %t5631 = inttoptr i64 %t5630 to ptr
  %t5632 = call fastcc i64%t5631(i64 %t5627, i64 2, i64 %t5626, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5633 = and i64 %self, -8
  %t5634 = inttoptr i64 %t5633 to ptr
  %t5635 = getelementptr i64, ptr %t5634, i64 2
  %t5636 = load i64, ptr %t5635
  call void @rt_check_callable(i64 %t5636)
  %t5637 = and i64 %t5636, -8
  %t5638 = inttoptr i64 %t5637 to ptr
  %t5639 = load i64, ptr %t5638
  %t5640 = inttoptr i64 %t5639 to ptr
  %t5641 = call i64 @rt_list_length(i64 %t5632)
  %t5642 = add i64 0, %t5641
  %t5643 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t5632, i64 8)
  %t5655 = getelementptr i64, ptr %t5643, i64 0
  %t5647 = load i64, ptr %t5655
  %t5656 = getelementptr i64, ptr %t5643, i64 1
  %t5648 = load i64, ptr %t5656
  %t5657 = getelementptr i64, ptr %t5643, i64 2
  %t5649 = load i64, ptr %t5657
  %t5658 = getelementptr i64, ptr %t5643, i64 3
  %t5650 = load i64, ptr %t5658
  %t5659 = getelementptr i64, ptr %t5643, i64 4
  %t5651 = load i64, ptr %t5659
  %t5660 = getelementptr i64, ptr %t5643, i64 5
  %t5652 = load i64, ptr %t5660
  %t5661 = getelementptr i64, ptr %t5643, i64 6
  %t5653 = load i64, ptr %t5661
  %t5662 = getelementptr i64, ptr %t5643, i64 7
  %t5654 = load i64, ptr %t5662
  %t5644 = icmp sgt i64 %t5642, 8
  %t5645 = getelementptr i64, ptr %t5643, i64 8
  %t5646 = select i1 %t5644, ptr %t5645, ptr null
  %t5663 = call fastcc i64%t5640(i64 %t5636, i64 %t5642, i64 %t5647, i64 %t5648, i64 %t5649, i64 %t5650, i64 %t5651, i64 %t5652, i64 %t5653, i64 %t5654, ptr %t5646)
  %t5664 = or i64 %a0, 8
  %t5665 = and i64 %t5664, 7
  %t5666 = icmp eq i64 %t5665, 0
  br i1 %t5666, label %fixfast1316, label %fixslow1317
fixfast1316:
  %t5667 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5668 = extractvalue {i64, i1} %t5667, 0
  %t5669 = extractvalue {i64, i1} %t5667, 1
  br i1 %t5669, label %fixslow1317, label %fixmerge1318
fixslow1317:
  %t5670 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1318
fixmerge1318:
  %t5671 = phi i64 [ %t5668, %fixfast1316 ], [ %t5670, %fixslow1317 ]
  %t5672 = musttail call fastcc i64 @"scheme.base:code_1057"(i64 %self, i64 1, i64 %t5671, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5672
}

define fastcc i64 @"scheme.base:code:string-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t5673 = icmp sge i64 %argc, 2
  br i1 %t5673, label %argok1320, label %arityerr1319
arityerr1319:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.396)
  unreachable
argok1320:
  %t5674 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t5674
  %t5675 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t5675
  %t5676 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t5676
  %t5677 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t5677
  %t5678 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t5678
  %t5679 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t5679
  %t5680 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t5680
  %t5681 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t5681
  %t5682 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t5683 = call i64 @rt_null_p(i64 %t5682)
  %t5684 = icmp ne i64 %t5683, 1
  br i1 %t5684, label %then1321, label %else1322
then1321:
  %t5685 = call i64 @rt_string_length(i64 %a1)
  %t5686 = call ptr @rt_alloc_words(i64 5)
  %t5687 = ptrtoint ptr %t5686 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1055" to i64), ptr %t5686
  %t5688 = or i64 %t5687, 4
  %t5689 = getelementptr i64, ptr %t5686, i64 1
  store i64 %t5685, ptr %t5689
  %t5690 = getelementptr i64, ptr %t5686, i64 2
  store i64 %a0, ptr %t5690
  %t5691 = getelementptr i64, ptr %t5686, i64 3
  store i64 %a1, ptr %t5691
  %t5692 = getelementptr i64, ptr %t5686, i64 4
  store i64 %t5688, ptr %t5692
  %t5693 = musttail call fastcc i64 @"scheme.base:code_1055"(i64 %t5688, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5693
else1322:
  %t5694 = call i64 @rt_cons(i64 %a1, i64 %t5682)
  %t5695 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5695)
  %t5696 = and i64 %t5695, -8
  %t5697 = inttoptr i64 %t5696 to ptr
  %t5698 = load i64, ptr %t5697
  %t5699 = inttoptr i64 %t5698 to ptr
  %t5700 = call fastcc i64%t5699(i64 %t5695, i64 1, i64 %t5694, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5701 = call ptr @rt_alloc_words(i64 5)
  %t5702 = ptrtoint ptr %t5701 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1057" to i64), ptr %t5701
  %t5703 = or i64 %t5702, 4
  %t5704 = getelementptr i64, ptr %t5701, i64 1
  store i64 %t5700, ptr %t5704
  %t5705 = getelementptr i64, ptr %t5701, i64 2
  store i64 %a0, ptr %t5705
  %t5706 = getelementptr i64, ptr %t5701, i64 3
  store i64 %t5694, ptr %t5706
  %t5707 = getelementptr i64, ptr %t5701, i64 4
  store i64 %t5703, ptr %t5707
  %t5708 = musttail call fastcc i64 @"scheme.base:code_1057"(i64 %t5703, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5708
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5709 = call i64 @rt_null_p(i64 2)
  %t5710 = icmp ne i64 %t5709, 1
  br i1 %t5710, label %then1323, label %else1324
then1323:
  %t5711 = call i64 @rt_string_length(i64 %a1)
  %t5712 = call ptr @rt_alloc_words(i64 5)
  %t5713 = ptrtoint ptr %t5712 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1055" to i64), ptr %t5712
  %t5714 = or i64 %t5713, 4
  %t5715 = getelementptr i64, ptr %t5712, i64 1
  store i64 %t5711, ptr %t5715
  %t5716 = getelementptr i64, ptr %t5712, i64 2
  store i64 %a0, ptr %t5716
  %t5717 = getelementptr i64, ptr %t5712, i64 3
  store i64 %a1, ptr %t5717
  %t5718 = getelementptr i64, ptr %t5712, i64 4
  store i64 %t5714, ptr %t5718
  %t5719 = musttail call fastcc i64 @"scheme.base:code_1055"(i64 %t5714, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5719
else1324:
  %t5720 = call i64 @rt_cons(i64 %a1, i64 2)
  %t5721 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5721)
  %t5722 = and i64 %t5721, -8
  %t5723 = inttoptr i64 %t5722 to ptr
  %t5724 = load i64, ptr %t5723
  %t5725 = inttoptr i64 %t5724 to ptr
  %t5726 = call fastcc i64%t5725(i64 %t5721, i64 1, i64 %t5720, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5727 = call ptr @rt_alloc_words(i64 5)
  %t5728 = ptrtoint ptr %t5727 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1057" to i64), ptr %t5727
  %t5729 = or i64 %t5728, 4
  %t5730 = getelementptr i64, ptr %t5727, i64 1
  store i64 %t5726, ptr %t5730
  %t5731 = getelementptr i64, ptr %t5727, i64 2
  store i64 %a0, ptr %t5731
  %t5732 = getelementptr i64, ptr %t5727, i64 3
  store i64 %t5720, ptr %t5732
  %t5733 = getelementptr i64, ptr %t5727, i64 4
  store i64 %t5729, ptr %t5733
  %t5734 = musttail call fastcc i64 @"scheme.base:code_1057"(i64 %t5729, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5734
}

define fastcc i64 @"scheme.base:code:str-min-len"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5738 = icmp eq i64 %argc, 1
  br i1 %t5738, label %argok1326, label %arityerr1325
arityerr1325:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.398)
  unreachable
argok1326:
  %t5739 = call i64 @rt_cdr(i64 %a0)
  %t5740 = call i64 @rt_null_p(i64 %t5739)
  %t5741 = icmp ne i64 %t5740, 1
  br i1 %t5741, label %then1327, label %else1328
then1327:
  %t5742 = call i64 @rt_car(i64 %a0)
  %t5743 = call i64 @rt_string_length(i64 %t5742)
  ret i64 %t5743
else1328:
  %t5744 = call i64 @rt_car(i64 %a0)
  %t5745 = call i64 @rt_string_length(i64 %t5744)
  %t5746 = call i64 @rt_cdr(i64 %a0)
  %t5747 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5747)
  %t5748 = and i64 %t5747, -8
  %t5749 = inttoptr i64 %t5748 to ptr
  %t5750 = load i64, ptr %t5749
  %t5751 = inttoptr i64 %t5750 to ptr
  %t5752 = call fastcc i64%t5751(i64 %t5747, i64 1, i64 %t5746, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5753 = or i64 %t5745, %t5752
  %t5754 = and i64 %t5753, 7
  %t5755 = icmp eq i64 %t5754, 0
  br i1 %t5755, label %fixfast1329, label %fixslow1330
fixfast1329:
  %t5756 = icmp slt i64 %t5745, %t5752
  %t5757 = select i1 %t5756, i64 257, i64 1
  br label %fixmerge1331
fixslow1330:
  %t5758 = call i64 @rt_lt(i64 %t5745, i64 %t5752)
  br label %fixmerge1331
fixmerge1331:
  %t5759 = phi i64 [ %t5757, %fixfast1329 ], [ %t5758, %fixslow1330 ]
  %t5760 = icmp ne i64 %t5759, 1
  br i1 %t5760, label %then1332, label %else1333
then1332:
  ret i64 %t5745
else1333:
  ret i64 %t5752
}

define fastcc i64 @"scheme.base:code:str-nth"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5764 = icmp eq i64 %argc, 2
  br i1 %t5764, label %argok1335, label %arityerr1334
arityerr1334:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.400)
  unreachable
argok1335:
  %t5765 = call i64 @rt_null_p(i64 %a0)
  %t5766 = icmp ne i64 %t5765, 1
  br i1 %t5766, label %then1336, label %else1337
then1336:
  ret i64 2
else1337:
  %t5767 = call i64 @rt_car(i64 %a0)
  %t5768 = call i64 @rt_string_ref(i64 %t5767, i64 %a1)
  %t5769 = call i64 @rt_cdr(i64 %a0)
  %t5770 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5770)
  %t5771 = and i64 %t5770, -8
  %t5772 = inttoptr i64 %t5771 to ptr
  %t5773 = load i64, ptr %t5772
  %t5774 = inttoptr i64 %t5773 to ptr
  %t5775 = call fastcc i64%t5774(i64 %t5770, i64 2, i64 %t5769, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5776 = call i64 @rt_cons(i64 %t5768, i64 %t5775)
  ret i64 %t5776
}

define fastcc i64 @"scheme.base:code_1079"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5780 = icmp eq i64 %argc, 1
  br i1 %t5780, label %argok1339, label %arityerr1338
arityerr1338:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.402)
  unreachable
argok1339:
  %t5781 = and i64 %self, -8
  %t5782 = inttoptr i64 %t5781 to ptr
  %t5783 = getelementptr i64, ptr %t5782, i64 1
  %t5784 = load i64, ptr %t5783
  %t5785 = or i64 %a0, %t5784
  %t5786 = and i64 %t5785, 7
  %t5787 = icmp eq i64 %t5786, 0
  br i1 %t5787, label %fixfast1340, label %fixslow1341
fixfast1340:
  %t5788 = icmp eq i64 %a0, %t5784
  %t5789 = select i1 %t5788, i64 257, i64 1
  br label %fixmerge1342
fixslow1341:
  %t5790 = call i64 @rt_num_eq(i64 %a0, i64 %t5784)
  br label %fixmerge1342
fixmerge1342:
  %t5791 = phi i64 [ %t5789, %fixfast1340 ], [ %t5790, %fixslow1341 ]
  %t5792 = icmp ne i64 %t5791, 1
  br i1 %t5792, label %then1343, label %else1344
then1343:
  %t5793 = load i64, ptr @"emit.internal:void"
  %t5794 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5793, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5794
else1344:
  %t5795 = and i64 %self, -8
  %t5796 = inttoptr i64 %t5795 to ptr
  %t5797 = getelementptr i64, ptr %t5796, i64 2
  %t5798 = load i64, ptr %t5797
  %t5799 = and i64 %self, -8
  %t5800 = inttoptr i64 %t5799 to ptr
  %t5801 = getelementptr i64, ptr %t5800, i64 3
  %t5802 = load i64, ptr %t5801
  %t5803 = call i64 @rt_string_set(i64 %t5798, i64 %a0, i64 %t5802)
  %t5804 = or i64 %a0, 8
  %t5805 = and i64 %t5804, 7
  %t5806 = icmp eq i64 %t5805, 0
  br i1 %t5806, label %fixfast1345, label %fixslow1346
fixfast1345:
  %t5807 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5808 = extractvalue {i64, i1} %t5807, 0
  %t5809 = extractvalue {i64, i1} %t5807, 1
  br i1 %t5809, label %fixslow1346, label %fixmerge1347
fixslow1346:
  %t5810 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1347
fixmerge1347:
  %t5811 = phi i64 [ %t5808, %fixfast1345 ], [ %t5810, %fixslow1346 ]
  %t5812 = musttail call fastcc i64 @"scheme.base:code_1079"(i64 %self, i64 1, i64 %t5811, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5812
}

define fastcc i64 @"scheme.base:code:string-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t5813 = icmp sge i64 %argc, 2
  br i1 %t5813, label %argok1349, label %arityerr1348
arityerr1348:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.404)
  unreachable
argok1349:
  %t5814 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t5814
  %t5815 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t5815
  %t5816 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t5816
  %t5817 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t5817
  %t5818 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t5818
  %t5819 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t5819
  %t5820 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t5820
  %t5821 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t5821
  %t5822 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t5823 = call i64 @rt_string_length(i64 %a0)
  %t5824 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5824)
  %t5825 = and i64 %t5824, -8
  %t5826 = inttoptr i64 %t5825 to ptr
  %t5827 = load i64, ptr %t5826
  %t5828 = inttoptr i64 %t5827 to ptr
  %t5829 = call fastcc i64%t5828(i64 %t5824, i64 1, i64 %t5822, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5830 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5830)
  %t5831 = and i64 %t5830, -8
  %t5832 = inttoptr i64 %t5831 to ptr
  %t5833 = load i64, ptr %t5832
  %t5834 = inttoptr i64 %t5833 to ptr
  %t5835 = call fastcc i64%t5834(i64 %t5830, i64 2, i64 %t5822, i64 %t5823, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5836 = load i64, ptr @.sym.slot.406
  %t5837 = icmp eq i64 %t5836, 0
  br i1 %t5837, label %intern1350, label %interned1351
intern1350:
  %t5838 = call i64 @rt_intern(ptr @.str.sym.405)
  store i64 %t5838, ptr @.sym.slot.406
  br label %interned1351
interned1351:
  %t5839 = phi i64 [ %t5836, %argok1349 ], [ %t5838, %intern1350 ]
  %t5840 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5840)
  %t5841 = and i64 %t5840, -8
  %t5842 = inttoptr i64 %t5841 to ptr
  %t5843 = load i64, ptr %t5842
  %t5844 = inttoptr i64 %t5843 to ptr
  %t5845 = call fastcc i64%t5844(i64 %t5840, i64 4, i64 %t5839, i64 %t5829, i64 %t5835, i64 %t5823, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5846 = call ptr @rt_alloc_words(i64 5)
  %t5847 = ptrtoint ptr %t5846 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1079" to i64), ptr %t5846
  %t5848 = or i64 %t5847, 4
  %t5849 = getelementptr i64, ptr %t5846, i64 1
  store i64 %t5835, ptr %t5849
  %t5850 = getelementptr i64, ptr %t5846, i64 2
  store i64 %a0, ptr %t5850
  %t5851 = getelementptr i64, ptr %t5846, i64 3
  store i64 %a1, ptr %t5851
  %t5852 = getelementptr i64, ptr %t5846, i64 4
  store i64 %t5848, ptr %t5852
  %t5853 = musttail call fastcc i64 @"scheme.base:code_1079"(i64 %t5848, i64 1, i64 %t5829, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5853
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5854 = call i64 @rt_string_length(i64 %a0)
  %t5855 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5855)
  %t5856 = and i64 %t5855, -8
  %t5857 = inttoptr i64 %t5856 to ptr
  %t5858 = load i64, ptr %t5857
  %t5859 = inttoptr i64 %t5858 to ptr
  %t5860 = call fastcc i64%t5859(i64 %t5855, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5861 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5861)
  %t5862 = and i64 %t5861, -8
  %t5863 = inttoptr i64 %t5862 to ptr
  %t5864 = load i64, ptr %t5863
  %t5865 = inttoptr i64 %t5864 to ptr
  %t5866 = call fastcc i64%t5865(i64 %t5861, i64 2, i64 2, i64 %t5854, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5867 = load i64, ptr @.sym.slot.406
  %t5868 = icmp eq i64 %t5867, 0
  br i1 %t5868, label %intern1352, label %interned1353
intern1352:
  %t5869 = call i64 @rt_intern(ptr @.str.sym.405)
  store i64 %t5869, ptr @.sym.slot.406
  br label %interned1353
interned1353:
  %t5870 = phi i64 [ %t5867, %entry ], [ %t5869, %intern1352 ]
  %t5871 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5871)
  %t5872 = and i64 %t5871, -8
  %t5873 = inttoptr i64 %t5872 to ptr
  %t5874 = load i64, ptr %t5873
  %t5875 = inttoptr i64 %t5874 to ptr
  %t5876 = call fastcc i64%t5875(i64 %t5871, i64 4, i64 %t5870, i64 %t5860, i64 %t5866, i64 %t5854, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5877 = call ptr @rt_alloc_words(i64 5)
  %t5878 = ptrtoint ptr %t5877 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1079" to i64), ptr %t5877
  %t5879 = or i64 %t5878, 4
  %t5880 = getelementptr i64, ptr %t5877, i64 1
  store i64 %t5866, ptr %t5880
  %t5881 = getelementptr i64, ptr %t5877, i64 2
  store i64 %a0, ptr %t5881
  %t5882 = getelementptr i64, ptr %t5877, i64 3
  store i64 %a1, ptr %t5882
  %t5883 = getelementptr i64, ptr %t5877, i64 4
  store i64 %t5879, ptr %t5883
  %t5884 = musttail call fastcc i64 @"scheme.base:code_1079"(i64 %t5879, i64 1, i64 %t5860, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5884
}

define fastcc i64 @"scheme.base:code_1099"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5888 = icmp eq i64 %argc, 1
  br i1 %t5888, label %argok1355, label %arityerr1354
arityerr1354:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.408)
  unreachable
argok1355:
  %t5889 = or i64 %a0, 0
  %t5890 = and i64 %t5889, 7
  %t5891 = icmp eq i64 %t5890, 0
  br i1 %t5891, label %fixfast1356, label %fixslow1357
fixfast1356:
  %t5892 = icmp slt i64 %a0, 0
  %t5893 = select i1 %t5892, i64 257, i64 1
  br label %fixmerge1358
fixslow1357:
  %t5894 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1358
fixmerge1358:
  %t5895 = phi i64 [ %t5893, %fixfast1356 ], [ %t5894, %fixslow1357 ]
  %t5896 = icmp ne i64 %t5895, 1
  br i1 %t5896, label %then1359, label %else1360
then1359:
  %t5897 = load i64, ptr @"emit.internal:void"
  %t5898 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5897, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5898
else1360:
  %t5899 = and i64 %self, -8
  %t5900 = inttoptr i64 %t5899 to ptr
  %t5901 = getelementptr i64, ptr %t5900, i64 1
  %t5902 = load i64, ptr %t5901
  %t5903 = and i64 %self, -8
  %t5904 = inttoptr i64 %t5903 to ptr
  %t5905 = getelementptr i64, ptr %t5904, i64 2
  %t5906 = load i64, ptr %t5905
  %t5907 = or i64 %t5906, %a0
  %t5908 = and i64 %t5907, 7
  %t5909 = icmp eq i64 %t5908, 0
  br i1 %t5909, label %fixfast1361, label %fixslow1362
fixfast1361:
  %t5910 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5906, i64 %a0)
  %t5911 = extractvalue {i64, i1} %t5910, 0
  %t5912 = extractvalue {i64, i1} %t5910, 1
  br i1 %t5912, label %fixslow1362, label %fixmerge1363
fixslow1362:
  %t5913 = call i64 @rt_add(i64 %t5906, i64 %a0)
  br label %fixmerge1363
fixmerge1363:
  %t5914 = phi i64 [ %t5911, %fixfast1361 ], [ %t5913, %fixslow1362 ]
  %t5915 = and i64 %self, -8
  %t5916 = inttoptr i64 %t5915 to ptr
  %t5917 = getelementptr i64, ptr %t5916, i64 3
  %t5918 = load i64, ptr %t5917
  %t5919 = and i64 %self, -8
  %t5920 = inttoptr i64 %t5919 to ptr
  %t5921 = getelementptr i64, ptr %t5920, i64 4
  %t5922 = load i64, ptr %t5921
  %t5923 = or i64 %t5922, %a0
  %t5924 = and i64 %t5923, 7
  %t5925 = icmp eq i64 %t5924, 0
  br i1 %t5925, label %fixfast1364, label %fixslow1365
fixfast1364:
  %t5926 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5922, i64 %a0)
  %t5927 = extractvalue {i64, i1} %t5926, 0
  %t5928 = extractvalue {i64, i1} %t5926, 1
  br i1 %t5928, label %fixslow1365, label %fixmerge1366
fixslow1365:
  %t5929 = call i64 @rt_add(i64 %t5922, i64 %a0)
  br label %fixmerge1366
fixmerge1366:
  %t5930 = phi i64 [ %t5927, %fixfast1364 ], [ %t5929, %fixslow1365 ]
  %t5931 = call i64 @rt_string_ref(i64 %t5918, i64 %t5930)
  %t5932 = call i64 @rt_string_set(i64 %t5902, i64 %t5914, i64 %t5931)
  %t5933 = or i64 %a0, 8
  %t5934 = and i64 %t5933, 7
  %t5935 = icmp eq i64 %t5934, 0
  br i1 %t5935, label %fixfast1367, label %fixslow1368
fixfast1367:
  %t5936 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t5937 = extractvalue {i64, i1} %t5936, 0
  %t5938 = extractvalue {i64, i1} %t5936, 1
  br i1 %t5938, label %fixslow1368, label %fixmerge1369
fixslow1368:
  %t5939 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1369
fixmerge1369:
  %t5940 = phi i64 [ %t5937, %fixfast1367 ], [ %t5939, %fixslow1368 ]
  %t5941 = musttail call fastcc i64 @"scheme.base:code_1099"(i64 %self, i64 1, i64 %t5940, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5941
}

define fastcc i64 @"scheme.base:code_1101"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5942 = icmp eq i64 %argc, 1
  br i1 %t5942, label %argok1371, label %arityerr1370
arityerr1370:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.410)
  unreachable
argok1371:
  %t5943 = and i64 %self, -8
  %t5944 = inttoptr i64 %t5943 to ptr
  %t5945 = getelementptr i64, ptr %t5944, i64 1
  %t5946 = load i64, ptr %t5945
  %t5947 = and i64 %self, -8
  %t5948 = inttoptr i64 %t5947 to ptr
  %t5949 = getelementptr i64, ptr %t5948, i64 2
  %t5950 = load i64, ptr %t5949
  %t5951 = or i64 %t5946, %t5950
  %t5952 = and i64 %t5951, 7
  %t5953 = icmp eq i64 %t5952, 0
  br i1 %t5953, label %fixfast1372, label %fixslow1373
fixfast1372:
  %t5954 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5946, i64 %t5950)
  %t5955 = extractvalue {i64, i1} %t5954, 0
  %t5956 = extractvalue {i64, i1} %t5954, 1
  br i1 %t5956, label %fixslow1373, label %fixmerge1374
fixslow1373:
  %t5957 = call i64 @rt_sub(i64 %t5946, i64 %t5950)
  br label %fixmerge1374
fixmerge1374:
  %t5958 = phi i64 [ %t5955, %fixfast1372 ], [ %t5957, %fixslow1373 ]
  %t5959 = or i64 %a0, %t5958
  %t5960 = and i64 %t5959, 7
  %t5961 = icmp eq i64 %t5960, 0
  br i1 %t5961, label %fixfast1375, label %fixslow1376
fixfast1375:
  %t5962 = icmp eq i64 %a0, %t5958
  %t5963 = select i1 %t5962, i64 257, i64 1
  br label %fixmerge1377
fixslow1376:
  %t5964 = call i64 @rt_num_eq(i64 %a0, i64 %t5958)
  br label %fixmerge1377
fixmerge1377:
  %t5965 = phi i64 [ %t5963, %fixfast1375 ], [ %t5964, %fixslow1376 ]
  %t5966 = icmp ne i64 %t5965, 1
  br i1 %t5966, label %then1378, label %else1379
then1378:
  %t5967 = load i64, ptr @"emit.internal:void"
  %t5968 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5967, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5968
else1379:
  %t5969 = and i64 %self, -8
  %t5970 = inttoptr i64 %t5969 to ptr
  %t5971 = getelementptr i64, ptr %t5970, i64 3
  %t5972 = load i64, ptr %t5971
  %t5973 = and i64 %self, -8
  %t5974 = inttoptr i64 %t5973 to ptr
  %t5975 = getelementptr i64, ptr %t5974, i64 4
  %t5976 = load i64, ptr %t5975
  %t5977 = or i64 %t5976, %a0
  %t5978 = and i64 %t5977, 7
  %t5979 = icmp eq i64 %t5978, 0
  br i1 %t5979, label %fixfast1380, label %fixslow1381
fixfast1380:
  %t5980 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5976, i64 %a0)
  %t5981 = extractvalue {i64, i1} %t5980, 0
  %t5982 = extractvalue {i64, i1} %t5980, 1
  br i1 %t5982, label %fixslow1381, label %fixmerge1382
fixslow1381:
  %t5983 = call i64 @rt_add(i64 %t5976, i64 %a0)
  br label %fixmerge1382
fixmerge1382:
  %t5984 = phi i64 [ %t5981, %fixfast1380 ], [ %t5983, %fixslow1381 ]
  %t5985 = and i64 %self, -8
  %t5986 = inttoptr i64 %t5985 to ptr
  %t5987 = getelementptr i64, ptr %t5986, i64 5
  %t5988 = load i64, ptr %t5987
  %t5989 = and i64 %self, -8
  %t5990 = inttoptr i64 %t5989 to ptr
  %t5991 = getelementptr i64, ptr %t5990, i64 2
  %t5992 = load i64, ptr %t5991
  %t5993 = or i64 %t5992, %a0
  %t5994 = and i64 %t5993, 7
  %t5995 = icmp eq i64 %t5994, 0
  br i1 %t5995, label %fixfast1383, label %fixslow1384
fixfast1383:
  %t5996 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5992, i64 %a0)
  %t5997 = extractvalue {i64, i1} %t5996, 0
  %t5998 = extractvalue {i64, i1} %t5996, 1
  br i1 %t5998, label %fixslow1384, label %fixmerge1385
fixslow1384:
  %t5999 = call i64 @rt_add(i64 %t5992, i64 %a0)
  br label %fixmerge1385
fixmerge1385:
  %t6000 = phi i64 [ %t5997, %fixfast1383 ], [ %t5999, %fixslow1384 ]
  %t6001 = call i64 @rt_string_ref(i64 %t5988, i64 %t6000)
  %t6002 = call i64 @rt_string_set(i64 %t5972, i64 %t5984, i64 %t6001)
  %t6003 = or i64 %a0, 8
  %t6004 = and i64 %t6003, 7
  %t6005 = icmp eq i64 %t6004, 0
  br i1 %t6005, label %fixfast1386, label %fixslow1387
fixfast1386:
  %t6006 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6007 = extractvalue {i64, i1} %t6006, 0
  %t6008 = extractvalue {i64, i1} %t6006, 1
  br i1 %t6008, label %fixslow1387, label %fixmerge1388
fixslow1387:
  %t6009 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1388
fixmerge1388:
  %t6010 = phi i64 [ %t6007, %fixfast1386 ], [ %t6009, %fixslow1387 ]
  %t6011 = musttail call fastcc i64 @"scheme.base:code_1101"(i64 %self, i64 1, i64 %t6010, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6011
}

define fastcc i64 @"scheme.base:code:string-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t6012 = icmp sge i64 %argc, 3
  br i1 %t6012, label %argok1390, label %arityerr1389
arityerr1389:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.412)
  unreachable
argok1390:
  %t6013 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t6013
  %t6014 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t6014
  %t6015 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t6015
  %t6016 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t6016
  %t6017 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t6017
  %t6018 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t6018
  %t6019 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t6019
  %t6020 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t6020
  %t6021 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %restspill, ptr %overflow)
  %t6022 = call i64 @rt_string_length(i64 %a2)
  %t6023 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6023)
  %t6024 = and i64 %t6023, -8
  %t6025 = inttoptr i64 %t6024 to ptr
  %t6026 = load i64, ptr %t6025
  %t6027 = inttoptr i64 %t6026 to ptr
  %t6028 = call fastcc i64%t6027(i64 %t6023, i64 1, i64 %t6021, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6029 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6029)
  %t6030 = and i64 %t6029, -8
  %t6031 = inttoptr i64 %t6030 to ptr
  %t6032 = load i64, ptr %t6031
  %t6033 = inttoptr i64 %t6032 to ptr
  %t6034 = call fastcc i64%t6033(i64 %t6029, i64 2, i64 %t6021, i64 %t6022, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6035 = load i64, ptr @.sym.slot.414
  %t6036 = icmp eq i64 %t6035, 0
  br i1 %t6036, label %intern1391, label %interned1392
intern1391:
  %t6037 = call i64 @rt_intern(ptr @.str.sym.413)
  store i64 %t6037, ptr @.sym.slot.414
  br label %interned1392
interned1392:
  %t6038 = phi i64 [ %t6035, %argok1390 ], [ %t6037, %intern1391 ]
  %t6039 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6039)
  %t6040 = and i64 %t6039, -8
  %t6041 = inttoptr i64 %t6040 to ptr
  %t6042 = load i64, ptr %t6041
  %t6043 = inttoptr i64 %t6042 to ptr
  %t6044 = call fastcc i64%t6043(i64 %t6039, i64 4, i64 %t6038, i64 %t6028, i64 %t6034, i64 %t6022, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6045 = load i64, ptr @.sym.slot.414
  %t6046 = icmp eq i64 %t6045, 0
  br i1 %t6046, label %intern1393, label %interned1394
intern1393:
  %t6047 = call i64 @rt_intern(ptr @.str.sym.413)
  store i64 %t6047, ptr @.sym.slot.414
  br label %interned1394
interned1394:
  %t6048 = phi i64 [ %t6045, %interned1392 ], [ %t6047, %intern1393 ]
  %t6049 = or i64 %t6034, %t6028
  %t6050 = and i64 %t6049, 7
  %t6051 = icmp eq i64 %t6050, 0
  br i1 %t6051, label %fixfast1395, label %fixslow1396
fixfast1395:
  %t6052 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6034, i64 %t6028)
  %t6053 = extractvalue {i64, i1} %t6052, 0
  %t6054 = extractvalue {i64, i1} %t6052, 1
  br i1 %t6054, label %fixslow1396, label %fixmerge1397
fixslow1396:
  %t6055 = call i64 @rt_sub(i64 %t6034, i64 %t6028)
  br label %fixmerge1397
fixmerge1397:
  %t6056 = phi i64 [ %t6053, %fixfast1395 ], [ %t6055, %fixslow1396 ]
  %t6057 = or i64 %a1, %t6056
  %t6058 = and i64 %t6057, 7
  %t6059 = icmp eq i64 %t6058, 0
  br i1 %t6059, label %fixfast1398, label %fixslow1399
fixfast1398:
  %t6060 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6056)
  %t6061 = extractvalue {i64, i1} %t6060, 0
  %t6062 = extractvalue {i64, i1} %t6060, 1
  br i1 %t6062, label %fixslow1399, label %fixmerge1400
fixslow1399:
  %t6063 = call i64 @rt_add(i64 %a1, i64 %t6056)
  br label %fixmerge1400
fixmerge1400:
  %t6064 = phi i64 [ %t6061, %fixfast1398 ], [ %t6063, %fixslow1399 ]
  %t6065 = call i64 @rt_string_length(i64 %a0)
  %t6066 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6066)
  %t6067 = and i64 %t6066, -8
  %t6068 = inttoptr i64 %t6067 to ptr
  %t6069 = load i64, ptr %t6068
  %t6070 = inttoptr i64 %t6069 to ptr
  %t6071 = call fastcc i64%t6070(i64 %t6066, i64 4, i64 %t6048, i64 %a1, i64 %t6064, i64 %t6065, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6072 = or i64 %t6028, %a1
  %t6073 = and i64 %t6072, 7
  %t6074 = icmp eq i64 %t6073, 0
  br i1 %t6074, label %fixfast1401, label %fixslow1402
fixfast1401:
  %t6075 = icmp slt i64 %t6028, %a1
  %t6076 = select i1 %t6075, i64 257, i64 1
  br label %fixmerge1403
fixslow1402:
  %t6077 = call i64 @rt_lt(i64 %t6028, i64 %a1)
  br label %fixmerge1403
fixmerge1403:
  %t6078 = phi i64 [ %t6076, %fixfast1401 ], [ %t6077, %fixslow1402 ]
  %t6079 = icmp ne i64 %t6078, 1
  br i1 %t6079, label %then1404, label %else1405
then1404:
  %t6080 = call ptr @rt_alloc_words(i64 6)
  %t6081 = ptrtoint ptr %t6080 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1099" to i64), ptr %t6080
  %t6082 = or i64 %t6081, 4
  %t6083 = getelementptr i64, ptr %t6080, i64 1
  store i64 %a0, ptr %t6083
  %t6084 = getelementptr i64, ptr %t6080, i64 2
  store i64 %a1, ptr %t6084
  %t6085 = getelementptr i64, ptr %t6080, i64 3
  store i64 %a2, ptr %t6085
  %t6086 = getelementptr i64, ptr %t6080, i64 4
  store i64 %t6028, ptr %t6086
  %t6087 = getelementptr i64, ptr %t6080, i64 5
  store i64 %t6082, ptr %t6087
  %t6088 = or i64 %t6034, %t6028
  %t6089 = and i64 %t6088, 7
  %t6090 = icmp eq i64 %t6089, 0
  br i1 %t6090, label %fixfast1406, label %fixslow1407
fixfast1406:
  %t6091 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6034, i64 %t6028)
  %t6092 = extractvalue {i64, i1} %t6091, 0
  %t6093 = extractvalue {i64, i1} %t6091, 1
  br i1 %t6093, label %fixslow1407, label %fixmerge1408
fixslow1407:
  %t6094 = call i64 @rt_sub(i64 %t6034, i64 %t6028)
  br label %fixmerge1408
fixmerge1408:
  %t6095 = phi i64 [ %t6092, %fixfast1406 ], [ %t6094, %fixslow1407 ]
  %t6096 = or i64 %t6095, 8
  %t6097 = and i64 %t6096, 7
  %t6098 = icmp eq i64 %t6097, 0
  br i1 %t6098, label %fixfast1409, label %fixslow1410
fixfast1409:
  %t6099 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6095, i64 8)
  %t6100 = extractvalue {i64, i1} %t6099, 0
  %t6101 = extractvalue {i64, i1} %t6099, 1
  br i1 %t6101, label %fixslow1410, label %fixmerge1411
fixslow1410:
  %t6102 = call i64 @rt_sub(i64 %t6095, i64 8)
  br label %fixmerge1411
fixmerge1411:
  %t6103 = phi i64 [ %t6100, %fixfast1409 ], [ %t6102, %fixslow1410 ]
  %t6104 = musttail call fastcc i64 @"scheme.base:code_1099"(i64 %t6082, i64 1, i64 %t6103, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6104
else1405:
  %t6105 = call ptr @rt_alloc_words(i64 7)
  %t6106 = ptrtoint ptr %t6105 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1101" to i64), ptr %t6105
  %t6107 = or i64 %t6106, 4
  %t6108 = getelementptr i64, ptr %t6105, i64 1
  store i64 %t6034, ptr %t6108
  %t6109 = getelementptr i64, ptr %t6105, i64 2
  store i64 %t6028, ptr %t6109
  %t6110 = getelementptr i64, ptr %t6105, i64 3
  store i64 %a0, ptr %t6110
  %t6111 = getelementptr i64, ptr %t6105, i64 4
  store i64 %a1, ptr %t6111
  %t6112 = getelementptr i64, ptr %t6105, i64 5
  store i64 %a2, ptr %t6112
  %t6113 = getelementptr i64, ptr %t6105, i64 6
  store i64 %t6107, ptr %t6113
  %t6114 = musttail call fastcc i64 @"scheme.base:code_1101"(i64 %t6107, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6114
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6115 = call i64 @rt_string_length(i64 %a2)
  %t6116 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6116)
  %t6117 = and i64 %t6116, -8
  %t6118 = inttoptr i64 %t6117 to ptr
  %t6119 = load i64, ptr %t6118
  %t6120 = inttoptr i64 %t6119 to ptr
  %t6121 = call fastcc i64%t6120(i64 %t6116, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6122 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6122)
  %t6123 = and i64 %t6122, -8
  %t6124 = inttoptr i64 %t6123 to ptr
  %t6125 = load i64, ptr %t6124
  %t6126 = inttoptr i64 %t6125 to ptr
  %t6127 = call fastcc i64%t6126(i64 %t6122, i64 2, i64 2, i64 %t6115, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6128 = load i64, ptr @.sym.slot.414
  %t6129 = icmp eq i64 %t6128, 0
  br i1 %t6129, label %intern1412, label %interned1413
intern1412:
  %t6130 = call i64 @rt_intern(ptr @.str.sym.413)
  store i64 %t6130, ptr @.sym.slot.414
  br label %interned1413
interned1413:
  %t6131 = phi i64 [ %t6128, %entry ], [ %t6130, %intern1412 ]
  %t6132 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6132)
  %t6133 = and i64 %t6132, -8
  %t6134 = inttoptr i64 %t6133 to ptr
  %t6135 = load i64, ptr %t6134
  %t6136 = inttoptr i64 %t6135 to ptr
  %t6137 = call fastcc i64%t6136(i64 %t6132, i64 4, i64 %t6131, i64 %t6121, i64 %t6127, i64 %t6115, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6138 = load i64, ptr @.sym.slot.414
  %t6139 = icmp eq i64 %t6138, 0
  br i1 %t6139, label %intern1414, label %interned1415
intern1414:
  %t6140 = call i64 @rt_intern(ptr @.str.sym.413)
  store i64 %t6140, ptr @.sym.slot.414
  br label %interned1415
interned1415:
  %t6141 = phi i64 [ %t6138, %interned1413 ], [ %t6140, %intern1414 ]
  %t6142 = or i64 %t6127, %t6121
  %t6143 = and i64 %t6142, 7
  %t6144 = icmp eq i64 %t6143, 0
  br i1 %t6144, label %fixfast1416, label %fixslow1417
fixfast1416:
  %t6145 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6127, i64 %t6121)
  %t6146 = extractvalue {i64, i1} %t6145, 0
  %t6147 = extractvalue {i64, i1} %t6145, 1
  br i1 %t6147, label %fixslow1417, label %fixmerge1418
fixslow1417:
  %t6148 = call i64 @rt_sub(i64 %t6127, i64 %t6121)
  br label %fixmerge1418
fixmerge1418:
  %t6149 = phi i64 [ %t6146, %fixfast1416 ], [ %t6148, %fixslow1417 ]
  %t6150 = or i64 %a1, %t6149
  %t6151 = and i64 %t6150, 7
  %t6152 = icmp eq i64 %t6151, 0
  br i1 %t6152, label %fixfast1419, label %fixslow1420
fixfast1419:
  %t6153 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6149)
  %t6154 = extractvalue {i64, i1} %t6153, 0
  %t6155 = extractvalue {i64, i1} %t6153, 1
  br i1 %t6155, label %fixslow1420, label %fixmerge1421
fixslow1420:
  %t6156 = call i64 @rt_add(i64 %a1, i64 %t6149)
  br label %fixmerge1421
fixmerge1421:
  %t6157 = phi i64 [ %t6154, %fixfast1419 ], [ %t6156, %fixslow1420 ]
  %t6158 = call i64 @rt_string_length(i64 %a0)
  %t6159 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6159)
  %t6160 = and i64 %t6159, -8
  %t6161 = inttoptr i64 %t6160 to ptr
  %t6162 = load i64, ptr %t6161
  %t6163 = inttoptr i64 %t6162 to ptr
  %t6164 = call fastcc i64%t6163(i64 %t6159, i64 4, i64 %t6141, i64 %a1, i64 %t6157, i64 %t6158, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6165 = or i64 %t6121, %a1
  %t6166 = and i64 %t6165, 7
  %t6167 = icmp eq i64 %t6166, 0
  br i1 %t6167, label %fixfast1422, label %fixslow1423
fixfast1422:
  %t6168 = icmp slt i64 %t6121, %a1
  %t6169 = select i1 %t6168, i64 257, i64 1
  br label %fixmerge1424
fixslow1423:
  %t6170 = call i64 @rt_lt(i64 %t6121, i64 %a1)
  br label %fixmerge1424
fixmerge1424:
  %t6171 = phi i64 [ %t6169, %fixfast1422 ], [ %t6170, %fixslow1423 ]
  %t6172 = icmp ne i64 %t6171, 1
  br i1 %t6172, label %then1425, label %else1426
then1425:
  %t6173 = call ptr @rt_alloc_words(i64 6)
  %t6174 = ptrtoint ptr %t6173 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1099" to i64), ptr %t6173
  %t6175 = or i64 %t6174, 4
  %t6176 = getelementptr i64, ptr %t6173, i64 1
  store i64 %a0, ptr %t6176
  %t6177 = getelementptr i64, ptr %t6173, i64 2
  store i64 %a1, ptr %t6177
  %t6178 = getelementptr i64, ptr %t6173, i64 3
  store i64 %a2, ptr %t6178
  %t6179 = getelementptr i64, ptr %t6173, i64 4
  store i64 %t6121, ptr %t6179
  %t6180 = getelementptr i64, ptr %t6173, i64 5
  store i64 %t6175, ptr %t6180
  %t6181 = or i64 %t6127, %t6121
  %t6182 = and i64 %t6181, 7
  %t6183 = icmp eq i64 %t6182, 0
  br i1 %t6183, label %fixfast1427, label %fixslow1428
fixfast1427:
  %t6184 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6127, i64 %t6121)
  %t6185 = extractvalue {i64, i1} %t6184, 0
  %t6186 = extractvalue {i64, i1} %t6184, 1
  br i1 %t6186, label %fixslow1428, label %fixmerge1429
fixslow1428:
  %t6187 = call i64 @rt_sub(i64 %t6127, i64 %t6121)
  br label %fixmerge1429
fixmerge1429:
  %t6188 = phi i64 [ %t6185, %fixfast1427 ], [ %t6187, %fixslow1428 ]
  %t6189 = or i64 %t6188, 8
  %t6190 = and i64 %t6189, 7
  %t6191 = icmp eq i64 %t6190, 0
  br i1 %t6191, label %fixfast1430, label %fixslow1431
fixfast1430:
  %t6192 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6188, i64 8)
  %t6193 = extractvalue {i64, i1} %t6192, 0
  %t6194 = extractvalue {i64, i1} %t6192, 1
  br i1 %t6194, label %fixslow1431, label %fixmerge1432
fixslow1431:
  %t6195 = call i64 @rt_sub(i64 %t6188, i64 8)
  br label %fixmerge1432
fixmerge1432:
  %t6196 = phi i64 [ %t6193, %fixfast1430 ], [ %t6195, %fixslow1431 ]
  %t6197 = musttail call fastcc i64 @"scheme.base:code_1099"(i64 %t6175, i64 1, i64 %t6196, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6197
else1426:
  %t6198 = call ptr @rt_alloc_words(i64 7)
  %t6199 = ptrtoint ptr %t6198 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1101" to i64), ptr %t6198
  %t6200 = or i64 %t6199, 4
  %t6201 = getelementptr i64, ptr %t6198, i64 1
  store i64 %t6127, ptr %t6201
  %t6202 = getelementptr i64, ptr %t6198, i64 2
  store i64 %t6121, ptr %t6202
  %t6203 = getelementptr i64, ptr %t6198, i64 3
  store i64 %a0, ptr %t6203
  %t6204 = getelementptr i64, ptr %t6198, i64 4
  store i64 %a1, ptr %t6204
  %t6205 = getelementptr i64, ptr %t6198, i64 5
  store i64 %a2, ptr %t6205
  %t6206 = getelementptr i64, ptr %t6198, i64 6
  store i64 %t6200, ptr %t6206
  %t6207 = musttail call fastcc i64 @"scheme.base:code_1101"(i64 %t6200, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6207
}

define fastcc i64 @"scheme.base:code_1114"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6211 = icmp eq i64 %argc, 1
  br i1 %t6211, label %argok1434, label %arityerr1433
arityerr1433:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.416)
  unreachable
argok1434:
  %t6212 = and i64 %self, -8
  %t6213 = inttoptr i64 %t6212 to ptr
  %t6214 = getelementptr i64, ptr %t6213, i64 1
  %t6215 = load i64, ptr %t6214
  %t6216 = or i64 %a0, %t6215
  %t6217 = and i64 %t6216, 7
  %t6218 = icmp eq i64 %t6217, 0
  br i1 %t6218, label %fixfast1435, label %fixslow1436
fixfast1435:
  %t6219 = icmp eq i64 %a0, %t6215
  %t6220 = select i1 %t6219, i64 257, i64 1
  br label %fixmerge1437
fixslow1436:
  %t6221 = call i64 @rt_num_eq(i64 %a0, i64 %t6215)
  br label %fixmerge1437
fixmerge1437:
  %t6222 = phi i64 [ %t6220, %fixfast1435 ], [ %t6221, %fixslow1436 ]
  %t6223 = icmp ne i64 %t6222, 1
  br i1 %t6223, label %then1438, label %else1439
then1438:
  %t6224 = and i64 %self, -8
  %t6225 = inttoptr i64 %t6224 to ptr
  %t6226 = getelementptr i64, ptr %t6225, i64 2
  %t6227 = load i64, ptr %t6226
  ret i64 %t6227
else1439:
  %t6228 = and i64 %self, -8
  %t6229 = inttoptr i64 %t6228 to ptr
  %t6230 = getelementptr i64, ptr %t6229, i64 2
  %t6231 = load i64, ptr %t6230
  %t6232 = and i64 %self, -8
  %t6233 = inttoptr i64 %t6232 to ptr
  %t6234 = getelementptr i64, ptr %t6233, i64 3
  %t6235 = load i64, ptr %t6234
  %t6236 = or i64 %a0, %t6235
  %t6237 = and i64 %t6236, 7
  %t6238 = icmp eq i64 %t6237, 0
  br i1 %t6238, label %fixfast1440, label %fixslow1441
fixfast1440:
  %t6239 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t6235)
  %t6240 = extractvalue {i64, i1} %t6239, 0
  %t6241 = extractvalue {i64, i1} %t6239, 1
  br i1 %t6241, label %fixslow1441, label %fixmerge1442
fixslow1441:
  %t6242 = call i64 @rt_sub(i64 %a0, i64 %t6235)
  br label %fixmerge1442
fixmerge1442:
  %t6243 = phi i64 [ %t6240, %fixfast1440 ], [ %t6242, %fixslow1441 ]
  %t6244 = and i64 %self, -8
  %t6245 = inttoptr i64 %t6244 to ptr
  %t6246 = getelementptr i64, ptr %t6245, i64 4
  %t6247 = load i64, ptr %t6246
  %t6248 = call i64 @rt_bytevector_u8_ref(i64 %t6247, i64 %a0)
  %t6249 = call i64 @rt_bytevector_u8_set(i64 %t6231, i64 %t6243, i64 %t6248)
  %t6250 = or i64 %a0, 8
  %t6251 = and i64 %t6250, 7
  %t6252 = icmp eq i64 %t6251, 0
  br i1 %t6252, label %fixfast1443, label %fixslow1444
fixfast1443:
  %t6253 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6254 = extractvalue {i64, i1} %t6253, 0
  %t6255 = extractvalue {i64, i1} %t6253, 1
  br i1 %t6255, label %fixslow1444, label %fixmerge1445
fixslow1444:
  %t6256 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1445
fixmerge1445:
  %t6257 = phi i64 [ %t6254, %fixfast1443 ], [ %t6256, %fixslow1444 ]
  %t6258 = musttail call fastcc i64 @"scheme.base:code_1114"(i64 %self, i64 1, i64 %t6257, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6258
}

define fastcc i64 @"scheme.base:code:bytevector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t6259 = icmp sge i64 %argc, 1
  br i1 %t6259, label %argok1447, label %arityerr1446
arityerr1446:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.418)
  unreachable
argok1447:
  %t6260 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t6260
  %t6261 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t6261
  %t6262 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t6262
  %t6263 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t6263
  %t6264 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t6264
  %t6265 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t6265
  %t6266 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t6266
  %t6267 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t6267
  %t6268 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t6269 = call i64 @rt_bytevector_length(i64 %a0)
  %t6270 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6270)
  %t6271 = and i64 %t6270, -8
  %t6272 = inttoptr i64 %t6271 to ptr
  %t6273 = load i64, ptr %t6272
  %t6274 = inttoptr i64 %t6273 to ptr
  %t6275 = call fastcc i64%t6274(i64 %t6270, i64 1, i64 %t6268, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6276 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6276)
  %t6277 = and i64 %t6276, -8
  %t6278 = inttoptr i64 %t6277 to ptr
  %t6279 = load i64, ptr %t6278
  %t6280 = inttoptr i64 %t6279 to ptr
  %t6281 = call fastcc i64%t6280(i64 %t6276, i64 2, i64 %t6268, i64 %t6269, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6282 = load i64, ptr @.sym.slot.420
  %t6283 = icmp eq i64 %t6282, 0
  br i1 %t6283, label %intern1448, label %interned1449
intern1448:
  %t6284 = call i64 @rt_intern(ptr @.str.sym.419)
  store i64 %t6284, ptr @.sym.slot.420
  br label %interned1449
interned1449:
  %t6285 = phi i64 [ %t6282, %argok1447 ], [ %t6284, %intern1448 ]
  %t6286 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6286)
  %t6287 = and i64 %t6286, -8
  %t6288 = inttoptr i64 %t6287 to ptr
  %t6289 = load i64, ptr %t6288
  %t6290 = inttoptr i64 %t6289 to ptr
  %t6291 = call fastcc i64%t6290(i64 %t6286, i64 4, i64 %t6285, i64 %t6275, i64 %t6281, i64 %t6269, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6292 = or i64 %t6281, %t6275
  %t6293 = and i64 %t6292, 7
  %t6294 = icmp eq i64 %t6293, 0
  br i1 %t6294, label %fixfast1450, label %fixslow1451
fixfast1450:
  %t6295 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6281, i64 %t6275)
  %t6296 = extractvalue {i64, i1} %t6295, 0
  %t6297 = extractvalue {i64, i1} %t6295, 1
  br i1 %t6297, label %fixslow1451, label %fixmerge1452
fixslow1451:
  %t6298 = call i64 @rt_sub(i64 %t6281, i64 %t6275)
  br label %fixmerge1452
fixmerge1452:
  %t6299 = phi i64 [ %t6296, %fixfast1450 ], [ %t6298, %fixslow1451 ]
  %t6300 = call i64 @rt_make_bytevector(i64 %t6299, i64 0)
  %t6301 = call ptr @rt_alloc_words(i64 6)
  %t6302 = ptrtoint ptr %t6301 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1114" to i64), ptr %t6301
  %t6303 = or i64 %t6302, 4
  %t6304 = getelementptr i64, ptr %t6301, i64 1
  store i64 %t6281, ptr %t6304
  %t6305 = getelementptr i64, ptr %t6301, i64 2
  store i64 %t6300, ptr %t6305
  %t6306 = getelementptr i64, ptr %t6301, i64 3
  store i64 %t6275, ptr %t6306
  %t6307 = getelementptr i64, ptr %t6301, i64 4
  store i64 %a0, ptr %t6307
  %t6308 = getelementptr i64, ptr %t6301, i64 5
  store i64 %t6303, ptr %t6308
  %t6309 = musttail call fastcc i64 @"scheme.base:code_1114"(i64 %t6303, i64 1, i64 %t6275, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6309
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6310 = call i64 @rt_bytevector_length(i64 %a0)
  %t6311 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6311)
  %t6312 = and i64 %t6311, -8
  %t6313 = inttoptr i64 %t6312 to ptr
  %t6314 = load i64, ptr %t6313
  %t6315 = inttoptr i64 %t6314 to ptr
  %t6316 = call fastcc i64%t6315(i64 %t6311, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6317 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6317)
  %t6318 = and i64 %t6317, -8
  %t6319 = inttoptr i64 %t6318 to ptr
  %t6320 = load i64, ptr %t6319
  %t6321 = inttoptr i64 %t6320 to ptr
  %t6322 = call fastcc i64%t6321(i64 %t6317, i64 2, i64 2, i64 %t6310, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6323 = load i64, ptr @.sym.slot.420
  %t6324 = icmp eq i64 %t6323, 0
  br i1 %t6324, label %intern1453, label %interned1454
intern1453:
  %t6325 = call i64 @rt_intern(ptr @.str.sym.419)
  store i64 %t6325, ptr @.sym.slot.420
  br label %interned1454
interned1454:
  %t6326 = phi i64 [ %t6323, %entry ], [ %t6325, %intern1453 ]
  %t6327 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6327)
  %t6328 = and i64 %t6327, -8
  %t6329 = inttoptr i64 %t6328 to ptr
  %t6330 = load i64, ptr %t6329
  %t6331 = inttoptr i64 %t6330 to ptr
  %t6332 = call fastcc i64%t6331(i64 %t6327, i64 4, i64 %t6326, i64 %t6316, i64 %t6322, i64 %t6310, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6333 = or i64 %t6322, %t6316
  %t6334 = and i64 %t6333, 7
  %t6335 = icmp eq i64 %t6334, 0
  br i1 %t6335, label %fixfast1455, label %fixslow1456
fixfast1455:
  %t6336 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6322, i64 %t6316)
  %t6337 = extractvalue {i64, i1} %t6336, 0
  %t6338 = extractvalue {i64, i1} %t6336, 1
  br i1 %t6338, label %fixslow1456, label %fixmerge1457
fixslow1456:
  %t6339 = call i64 @rt_sub(i64 %t6322, i64 %t6316)
  br label %fixmerge1457
fixmerge1457:
  %t6340 = phi i64 [ %t6337, %fixfast1455 ], [ %t6339, %fixslow1456 ]
  %t6341 = call i64 @rt_make_bytevector(i64 %t6340, i64 0)
  %t6342 = call ptr @rt_alloc_words(i64 6)
  %t6343 = ptrtoint ptr %t6342 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1114" to i64), ptr %t6342
  %t6344 = or i64 %t6343, 4
  %t6345 = getelementptr i64, ptr %t6342, i64 1
  store i64 %t6322, ptr %t6345
  %t6346 = getelementptr i64, ptr %t6342, i64 2
  store i64 %t6341, ptr %t6346
  %t6347 = getelementptr i64, ptr %t6342, i64 3
  store i64 %t6316, ptr %t6347
  %t6348 = getelementptr i64, ptr %t6342, i64 4
  store i64 %a0, ptr %t6348
  %t6349 = getelementptr i64, ptr %t6342, i64 5
  store i64 %t6344, ptr %t6349
  %t6350 = musttail call fastcc i64 @"scheme.base:code_1114"(i64 %t6344, i64 1, i64 %t6316, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6350
}

define fastcc i64 @"scheme.base:code_1134"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6354 = icmp eq i64 %argc, 1
  br i1 %t6354, label %argok1459, label %arityerr1458
arityerr1458:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.422)
  unreachable
argok1459:
  %t6355 = or i64 %a0, 0
  %t6356 = and i64 %t6355, 7
  %t6357 = icmp eq i64 %t6356, 0
  br i1 %t6357, label %fixfast1460, label %fixslow1461
fixfast1460:
  %t6358 = icmp slt i64 %a0, 0
  %t6359 = select i1 %t6358, i64 257, i64 1
  br label %fixmerge1462
fixslow1461:
  %t6360 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1462
fixmerge1462:
  %t6361 = phi i64 [ %t6359, %fixfast1460 ], [ %t6360, %fixslow1461 ]
  %t6362 = icmp ne i64 %t6361, 1
  br i1 %t6362, label %then1463, label %else1464
then1463:
  %t6363 = load i64, ptr @"emit.internal:void"
  %t6364 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t6363, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6364
else1464:
  %t6365 = and i64 %self, -8
  %t6366 = inttoptr i64 %t6365 to ptr
  %t6367 = getelementptr i64, ptr %t6366, i64 1
  %t6368 = load i64, ptr %t6367
  %t6369 = and i64 %self, -8
  %t6370 = inttoptr i64 %t6369 to ptr
  %t6371 = getelementptr i64, ptr %t6370, i64 2
  %t6372 = load i64, ptr %t6371
  %t6373 = or i64 %t6372, %a0
  %t6374 = and i64 %t6373, 7
  %t6375 = icmp eq i64 %t6374, 0
  br i1 %t6375, label %fixfast1465, label %fixslow1466
fixfast1465:
  %t6376 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6372, i64 %a0)
  %t6377 = extractvalue {i64, i1} %t6376, 0
  %t6378 = extractvalue {i64, i1} %t6376, 1
  br i1 %t6378, label %fixslow1466, label %fixmerge1467
fixslow1466:
  %t6379 = call i64 @rt_add(i64 %t6372, i64 %a0)
  br label %fixmerge1467
fixmerge1467:
  %t6380 = phi i64 [ %t6377, %fixfast1465 ], [ %t6379, %fixslow1466 ]
  %t6381 = and i64 %self, -8
  %t6382 = inttoptr i64 %t6381 to ptr
  %t6383 = getelementptr i64, ptr %t6382, i64 3
  %t6384 = load i64, ptr %t6383
  %t6385 = and i64 %self, -8
  %t6386 = inttoptr i64 %t6385 to ptr
  %t6387 = getelementptr i64, ptr %t6386, i64 4
  %t6388 = load i64, ptr %t6387
  %t6389 = or i64 %t6388, %a0
  %t6390 = and i64 %t6389, 7
  %t6391 = icmp eq i64 %t6390, 0
  br i1 %t6391, label %fixfast1468, label %fixslow1469
fixfast1468:
  %t6392 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6388, i64 %a0)
  %t6393 = extractvalue {i64, i1} %t6392, 0
  %t6394 = extractvalue {i64, i1} %t6392, 1
  br i1 %t6394, label %fixslow1469, label %fixmerge1470
fixslow1469:
  %t6395 = call i64 @rt_add(i64 %t6388, i64 %a0)
  br label %fixmerge1470
fixmerge1470:
  %t6396 = phi i64 [ %t6393, %fixfast1468 ], [ %t6395, %fixslow1469 ]
  %t6397 = call i64 @rt_bytevector_u8_ref(i64 %t6384, i64 %t6396)
  %t6398 = call i64 @rt_bytevector_u8_set(i64 %t6368, i64 %t6380, i64 %t6397)
  %t6399 = or i64 %a0, 8
  %t6400 = and i64 %t6399, 7
  %t6401 = icmp eq i64 %t6400, 0
  br i1 %t6401, label %fixfast1471, label %fixslow1472
fixfast1471:
  %t6402 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t6403 = extractvalue {i64, i1} %t6402, 0
  %t6404 = extractvalue {i64, i1} %t6402, 1
  br i1 %t6404, label %fixslow1472, label %fixmerge1473
fixslow1472:
  %t6405 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1473
fixmerge1473:
  %t6406 = phi i64 [ %t6403, %fixfast1471 ], [ %t6405, %fixslow1472 ]
  %t6407 = musttail call fastcc i64 @"scheme.base:code_1134"(i64 %self, i64 1, i64 %t6406, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6407
}

define fastcc i64 @"scheme.base:code_1136"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6408 = icmp eq i64 %argc, 1
  br i1 %t6408, label %argok1475, label %arityerr1474
arityerr1474:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.424)
  unreachable
argok1475:
  %t6409 = and i64 %self, -8
  %t6410 = inttoptr i64 %t6409 to ptr
  %t6411 = getelementptr i64, ptr %t6410, i64 1
  %t6412 = load i64, ptr %t6411
  %t6413 = and i64 %self, -8
  %t6414 = inttoptr i64 %t6413 to ptr
  %t6415 = getelementptr i64, ptr %t6414, i64 2
  %t6416 = load i64, ptr %t6415
  %t6417 = or i64 %t6412, %t6416
  %t6418 = and i64 %t6417, 7
  %t6419 = icmp eq i64 %t6418, 0
  br i1 %t6419, label %fixfast1476, label %fixslow1477
fixfast1476:
  %t6420 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6412, i64 %t6416)
  %t6421 = extractvalue {i64, i1} %t6420, 0
  %t6422 = extractvalue {i64, i1} %t6420, 1
  br i1 %t6422, label %fixslow1477, label %fixmerge1478
fixslow1477:
  %t6423 = call i64 @rt_sub(i64 %t6412, i64 %t6416)
  br label %fixmerge1478
fixmerge1478:
  %t6424 = phi i64 [ %t6421, %fixfast1476 ], [ %t6423, %fixslow1477 ]
  %t6425 = or i64 %a0, %t6424
  %t6426 = and i64 %t6425, 7
  %t6427 = icmp eq i64 %t6426, 0
  br i1 %t6427, label %fixfast1479, label %fixslow1480
fixfast1479:
  %t6428 = icmp eq i64 %a0, %t6424
  %t6429 = select i1 %t6428, i64 257, i64 1
  br label %fixmerge1481
fixslow1480:
  %t6430 = call i64 @rt_num_eq(i64 %a0, i64 %t6424)
  br label %fixmerge1481
fixmerge1481:
  %t6431 = phi i64 [ %t6429, %fixfast1479 ], [ %t6430, %fixslow1480 ]
  %t6432 = icmp ne i64 %t6431, 1
  br i1 %t6432, label %then1482, label %else1483
then1482:
  %t6433 = load i64, ptr @"emit.internal:void"
  %t6434 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t6433, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6434
else1483:
  %t6435 = and i64 %self, -8
  %t6436 = inttoptr i64 %t6435 to ptr
  %t6437 = getelementptr i64, ptr %t6436, i64 3
  %t6438 = load i64, ptr %t6437
  %t6439 = and i64 %self, -8
  %t6440 = inttoptr i64 %t6439 to ptr
  %t6441 = getelementptr i64, ptr %t6440, i64 4
  %t6442 = load i64, ptr %t6441
  %t6443 = or i64 %t6442, %a0
  %t6444 = and i64 %t6443, 7
  %t6445 = icmp eq i64 %t6444, 0
  br i1 %t6445, label %fixfast1484, label %fixslow1485
fixfast1484:
  %t6446 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6442, i64 %a0)
  %t6447 = extractvalue {i64, i1} %t6446, 0
  %t6448 = extractvalue {i64, i1} %t6446, 1
  br i1 %t6448, label %fixslow1485, label %fixmerge1486
fixslow1485:
  %t6449 = call i64 @rt_add(i64 %t6442, i64 %a0)
  br label %fixmerge1486
fixmerge1486:
  %t6450 = phi i64 [ %t6447, %fixfast1484 ], [ %t6449, %fixslow1485 ]
  %t6451 = and i64 %self, -8
  %t6452 = inttoptr i64 %t6451 to ptr
  %t6453 = getelementptr i64, ptr %t6452, i64 5
  %t6454 = load i64, ptr %t6453
  %t6455 = and i64 %self, -8
  %t6456 = inttoptr i64 %t6455 to ptr
  %t6457 = getelementptr i64, ptr %t6456, i64 2
  %t6458 = load i64, ptr %t6457
  %t6459 = or i64 %t6458, %a0
  %t6460 = and i64 %t6459, 7
  %t6461 = icmp eq i64 %t6460, 0
  br i1 %t6461, label %fixfast1487, label %fixslow1488
fixfast1487:
  %t6462 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6458, i64 %a0)
  %t6463 = extractvalue {i64, i1} %t6462, 0
  %t6464 = extractvalue {i64, i1} %t6462, 1
  br i1 %t6464, label %fixslow1488, label %fixmerge1489
fixslow1488:
  %t6465 = call i64 @rt_add(i64 %t6458, i64 %a0)
  br label %fixmerge1489
fixmerge1489:
  %t6466 = phi i64 [ %t6463, %fixfast1487 ], [ %t6465, %fixslow1488 ]
  %t6467 = call i64 @rt_bytevector_u8_ref(i64 %t6454, i64 %t6466)
  %t6468 = call i64 @rt_bytevector_u8_set(i64 %t6438, i64 %t6450, i64 %t6467)
  %t6469 = or i64 %a0, 8
  %t6470 = and i64 %t6469, 7
  %t6471 = icmp eq i64 %t6470, 0
  br i1 %t6471, label %fixfast1490, label %fixslow1491
fixfast1490:
  %t6472 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6473 = extractvalue {i64, i1} %t6472, 0
  %t6474 = extractvalue {i64, i1} %t6472, 1
  br i1 %t6474, label %fixslow1491, label %fixmerge1492
fixslow1491:
  %t6475 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1492
fixmerge1492:
  %t6476 = phi i64 [ %t6473, %fixfast1490 ], [ %t6475, %fixslow1491 ]
  %t6477 = musttail call fastcc i64 @"scheme.base:code_1136"(i64 %self, i64 1, i64 %t6476, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6477
}

define fastcc i64 @"scheme.base:code:bytevector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t6478 = icmp sge i64 %argc, 3
  br i1 %t6478, label %argok1494, label %arityerr1493
arityerr1493:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.426)
  unreachable
argok1494:
  %t6479 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t6479
  %t6480 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t6480
  %t6481 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t6481
  %t6482 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t6482
  %t6483 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t6483
  %t6484 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t6484
  %t6485 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t6485
  %t6486 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t6486
  %t6487 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %restspill, ptr %overflow)
  %t6488 = call i64 @rt_bytevector_length(i64 %a2)
  %t6489 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6489)
  %t6490 = and i64 %t6489, -8
  %t6491 = inttoptr i64 %t6490 to ptr
  %t6492 = load i64, ptr %t6491
  %t6493 = inttoptr i64 %t6492 to ptr
  %t6494 = call fastcc i64%t6493(i64 %t6489, i64 1, i64 %t6487, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6495 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6495)
  %t6496 = and i64 %t6495, -8
  %t6497 = inttoptr i64 %t6496 to ptr
  %t6498 = load i64, ptr %t6497
  %t6499 = inttoptr i64 %t6498 to ptr
  %t6500 = call fastcc i64%t6499(i64 %t6495, i64 2, i64 %t6487, i64 %t6488, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6501 = load i64, ptr @.sym.slot.428
  %t6502 = icmp eq i64 %t6501, 0
  br i1 %t6502, label %intern1495, label %interned1496
intern1495:
  %t6503 = call i64 @rt_intern(ptr @.str.sym.427)
  store i64 %t6503, ptr @.sym.slot.428
  br label %interned1496
interned1496:
  %t6504 = phi i64 [ %t6501, %argok1494 ], [ %t6503, %intern1495 ]
  %t6505 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6505)
  %t6506 = and i64 %t6505, -8
  %t6507 = inttoptr i64 %t6506 to ptr
  %t6508 = load i64, ptr %t6507
  %t6509 = inttoptr i64 %t6508 to ptr
  %t6510 = call fastcc i64%t6509(i64 %t6505, i64 4, i64 %t6504, i64 %t6494, i64 %t6500, i64 %t6488, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6511 = load i64, ptr @.sym.slot.428
  %t6512 = icmp eq i64 %t6511, 0
  br i1 %t6512, label %intern1497, label %interned1498
intern1497:
  %t6513 = call i64 @rt_intern(ptr @.str.sym.427)
  store i64 %t6513, ptr @.sym.slot.428
  br label %interned1498
interned1498:
  %t6514 = phi i64 [ %t6511, %interned1496 ], [ %t6513, %intern1497 ]
  %t6515 = or i64 %t6500, %t6494
  %t6516 = and i64 %t6515, 7
  %t6517 = icmp eq i64 %t6516, 0
  br i1 %t6517, label %fixfast1499, label %fixslow1500
fixfast1499:
  %t6518 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6500, i64 %t6494)
  %t6519 = extractvalue {i64, i1} %t6518, 0
  %t6520 = extractvalue {i64, i1} %t6518, 1
  br i1 %t6520, label %fixslow1500, label %fixmerge1501
fixslow1500:
  %t6521 = call i64 @rt_sub(i64 %t6500, i64 %t6494)
  br label %fixmerge1501
fixmerge1501:
  %t6522 = phi i64 [ %t6519, %fixfast1499 ], [ %t6521, %fixslow1500 ]
  %t6523 = or i64 %a1, %t6522
  %t6524 = and i64 %t6523, 7
  %t6525 = icmp eq i64 %t6524, 0
  br i1 %t6525, label %fixfast1502, label %fixslow1503
fixfast1502:
  %t6526 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6522)
  %t6527 = extractvalue {i64, i1} %t6526, 0
  %t6528 = extractvalue {i64, i1} %t6526, 1
  br i1 %t6528, label %fixslow1503, label %fixmerge1504
fixslow1503:
  %t6529 = call i64 @rt_add(i64 %a1, i64 %t6522)
  br label %fixmerge1504
fixmerge1504:
  %t6530 = phi i64 [ %t6527, %fixfast1502 ], [ %t6529, %fixslow1503 ]
  %t6531 = call i64 @rt_bytevector_length(i64 %a0)
  %t6532 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6532)
  %t6533 = and i64 %t6532, -8
  %t6534 = inttoptr i64 %t6533 to ptr
  %t6535 = load i64, ptr %t6534
  %t6536 = inttoptr i64 %t6535 to ptr
  %t6537 = call fastcc i64%t6536(i64 %t6532, i64 4, i64 %t6514, i64 %a1, i64 %t6530, i64 %t6531, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6538 = or i64 %t6494, %a1
  %t6539 = and i64 %t6538, 7
  %t6540 = icmp eq i64 %t6539, 0
  br i1 %t6540, label %fixfast1505, label %fixslow1506
fixfast1505:
  %t6541 = icmp slt i64 %t6494, %a1
  %t6542 = select i1 %t6541, i64 257, i64 1
  br label %fixmerge1507
fixslow1506:
  %t6543 = call i64 @rt_lt(i64 %t6494, i64 %a1)
  br label %fixmerge1507
fixmerge1507:
  %t6544 = phi i64 [ %t6542, %fixfast1505 ], [ %t6543, %fixslow1506 ]
  %t6545 = icmp ne i64 %t6544, 1
  br i1 %t6545, label %then1508, label %else1509
then1508:
  %t6546 = call ptr @rt_alloc_words(i64 6)
  %t6547 = ptrtoint ptr %t6546 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1134" to i64), ptr %t6546
  %t6548 = or i64 %t6547, 4
  %t6549 = getelementptr i64, ptr %t6546, i64 1
  store i64 %a0, ptr %t6549
  %t6550 = getelementptr i64, ptr %t6546, i64 2
  store i64 %a1, ptr %t6550
  %t6551 = getelementptr i64, ptr %t6546, i64 3
  store i64 %a2, ptr %t6551
  %t6552 = getelementptr i64, ptr %t6546, i64 4
  store i64 %t6494, ptr %t6552
  %t6553 = getelementptr i64, ptr %t6546, i64 5
  store i64 %t6548, ptr %t6553
  %t6554 = or i64 %t6500, %t6494
  %t6555 = and i64 %t6554, 7
  %t6556 = icmp eq i64 %t6555, 0
  br i1 %t6556, label %fixfast1510, label %fixslow1511
fixfast1510:
  %t6557 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6500, i64 %t6494)
  %t6558 = extractvalue {i64, i1} %t6557, 0
  %t6559 = extractvalue {i64, i1} %t6557, 1
  br i1 %t6559, label %fixslow1511, label %fixmerge1512
fixslow1511:
  %t6560 = call i64 @rt_sub(i64 %t6500, i64 %t6494)
  br label %fixmerge1512
fixmerge1512:
  %t6561 = phi i64 [ %t6558, %fixfast1510 ], [ %t6560, %fixslow1511 ]
  %t6562 = or i64 %t6561, 8
  %t6563 = and i64 %t6562, 7
  %t6564 = icmp eq i64 %t6563, 0
  br i1 %t6564, label %fixfast1513, label %fixslow1514
fixfast1513:
  %t6565 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6561, i64 8)
  %t6566 = extractvalue {i64, i1} %t6565, 0
  %t6567 = extractvalue {i64, i1} %t6565, 1
  br i1 %t6567, label %fixslow1514, label %fixmerge1515
fixslow1514:
  %t6568 = call i64 @rt_sub(i64 %t6561, i64 8)
  br label %fixmerge1515
fixmerge1515:
  %t6569 = phi i64 [ %t6566, %fixfast1513 ], [ %t6568, %fixslow1514 ]
  %t6570 = musttail call fastcc i64 @"scheme.base:code_1134"(i64 %t6548, i64 1, i64 %t6569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6570
else1509:
  %t6571 = call ptr @rt_alloc_words(i64 7)
  %t6572 = ptrtoint ptr %t6571 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1136" to i64), ptr %t6571
  %t6573 = or i64 %t6572, 4
  %t6574 = getelementptr i64, ptr %t6571, i64 1
  store i64 %t6500, ptr %t6574
  %t6575 = getelementptr i64, ptr %t6571, i64 2
  store i64 %t6494, ptr %t6575
  %t6576 = getelementptr i64, ptr %t6571, i64 3
  store i64 %a0, ptr %t6576
  %t6577 = getelementptr i64, ptr %t6571, i64 4
  store i64 %a1, ptr %t6577
  %t6578 = getelementptr i64, ptr %t6571, i64 5
  store i64 %a2, ptr %t6578
  %t6579 = getelementptr i64, ptr %t6571, i64 6
  store i64 %t6573, ptr %t6579
  %t6580 = musttail call fastcc i64 @"scheme.base:code_1136"(i64 %t6573, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6580
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6581 = call i64 @rt_bytevector_length(i64 %a2)
  %t6582 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6582)
  %t6583 = and i64 %t6582, -8
  %t6584 = inttoptr i64 %t6583 to ptr
  %t6585 = load i64, ptr %t6584
  %t6586 = inttoptr i64 %t6585 to ptr
  %t6587 = call fastcc i64%t6586(i64 %t6582, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6588 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6588)
  %t6589 = and i64 %t6588, -8
  %t6590 = inttoptr i64 %t6589 to ptr
  %t6591 = load i64, ptr %t6590
  %t6592 = inttoptr i64 %t6591 to ptr
  %t6593 = call fastcc i64%t6592(i64 %t6588, i64 2, i64 2, i64 %t6581, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6594 = load i64, ptr @.sym.slot.428
  %t6595 = icmp eq i64 %t6594, 0
  br i1 %t6595, label %intern1516, label %interned1517
intern1516:
  %t6596 = call i64 @rt_intern(ptr @.str.sym.427)
  store i64 %t6596, ptr @.sym.slot.428
  br label %interned1517
interned1517:
  %t6597 = phi i64 [ %t6594, %entry ], [ %t6596, %intern1516 ]
  %t6598 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6598)
  %t6599 = and i64 %t6598, -8
  %t6600 = inttoptr i64 %t6599 to ptr
  %t6601 = load i64, ptr %t6600
  %t6602 = inttoptr i64 %t6601 to ptr
  %t6603 = call fastcc i64%t6602(i64 %t6598, i64 4, i64 %t6597, i64 %t6587, i64 %t6593, i64 %t6581, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6604 = load i64, ptr @.sym.slot.428
  %t6605 = icmp eq i64 %t6604, 0
  br i1 %t6605, label %intern1518, label %interned1519
intern1518:
  %t6606 = call i64 @rt_intern(ptr @.str.sym.427)
  store i64 %t6606, ptr @.sym.slot.428
  br label %interned1519
interned1519:
  %t6607 = phi i64 [ %t6604, %interned1517 ], [ %t6606, %intern1518 ]
  %t6608 = or i64 %t6593, %t6587
  %t6609 = and i64 %t6608, 7
  %t6610 = icmp eq i64 %t6609, 0
  br i1 %t6610, label %fixfast1520, label %fixslow1521
fixfast1520:
  %t6611 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6593, i64 %t6587)
  %t6612 = extractvalue {i64, i1} %t6611, 0
  %t6613 = extractvalue {i64, i1} %t6611, 1
  br i1 %t6613, label %fixslow1521, label %fixmerge1522
fixslow1521:
  %t6614 = call i64 @rt_sub(i64 %t6593, i64 %t6587)
  br label %fixmerge1522
fixmerge1522:
  %t6615 = phi i64 [ %t6612, %fixfast1520 ], [ %t6614, %fixslow1521 ]
  %t6616 = or i64 %a1, %t6615
  %t6617 = and i64 %t6616, 7
  %t6618 = icmp eq i64 %t6617, 0
  br i1 %t6618, label %fixfast1523, label %fixslow1524
fixfast1523:
  %t6619 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6615)
  %t6620 = extractvalue {i64, i1} %t6619, 0
  %t6621 = extractvalue {i64, i1} %t6619, 1
  br i1 %t6621, label %fixslow1524, label %fixmerge1525
fixslow1524:
  %t6622 = call i64 @rt_add(i64 %a1, i64 %t6615)
  br label %fixmerge1525
fixmerge1525:
  %t6623 = phi i64 [ %t6620, %fixfast1523 ], [ %t6622, %fixslow1524 ]
  %t6624 = call i64 @rt_bytevector_length(i64 %a0)
  %t6625 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6625)
  %t6626 = and i64 %t6625, -8
  %t6627 = inttoptr i64 %t6626 to ptr
  %t6628 = load i64, ptr %t6627
  %t6629 = inttoptr i64 %t6628 to ptr
  %t6630 = call fastcc i64%t6629(i64 %t6625, i64 4, i64 %t6607, i64 %a1, i64 %t6623, i64 %t6624, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6631 = or i64 %t6587, %a1
  %t6632 = and i64 %t6631, 7
  %t6633 = icmp eq i64 %t6632, 0
  br i1 %t6633, label %fixfast1526, label %fixslow1527
fixfast1526:
  %t6634 = icmp slt i64 %t6587, %a1
  %t6635 = select i1 %t6634, i64 257, i64 1
  br label %fixmerge1528
fixslow1527:
  %t6636 = call i64 @rt_lt(i64 %t6587, i64 %a1)
  br label %fixmerge1528
fixmerge1528:
  %t6637 = phi i64 [ %t6635, %fixfast1526 ], [ %t6636, %fixslow1527 ]
  %t6638 = icmp ne i64 %t6637, 1
  br i1 %t6638, label %then1529, label %else1530
then1529:
  %t6639 = call ptr @rt_alloc_words(i64 6)
  %t6640 = ptrtoint ptr %t6639 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1134" to i64), ptr %t6639
  %t6641 = or i64 %t6640, 4
  %t6642 = getelementptr i64, ptr %t6639, i64 1
  store i64 %a0, ptr %t6642
  %t6643 = getelementptr i64, ptr %t6639, i64 2
  store i64 %a1, ptr %t6643
  %t6644 = getelementptr i64, ptr %t6639, i64 3
  store i64 %a2, ptr %t6644
  %t6645 = getelementptr i64, ptr %t6639, i64 4
  store i64 %t6587, ptr %t6645
  %t6646 = getelementptr i64, ptr %t6639, i64 5
  store i64 %t6641, ptr %t6646
  %t6647 = or i64 %t6593, %t6587
  %t6648 = and i64 %t6647, 7
  %t6649 = icmp eq i64 %t6648, 0
  br i1 %t6649, label %fixfast1531, label %fixslow1532
fixfast1531:
  %t6650 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6593, i64 %t6587)
  %t6651 = extractvalue {i64, i1} %t6650, 0
  %t6652 = extractvalue {i64, i1} %t6650, 1
  br i1 %t6652, label %fixslow1532, label %fixmerge1533
fixslow1532:
  %t6653 = call i64 @rt_sub(i64 %t6593, i64 %t6587)
  br label %fixmerge1533
fixmerge1533:
  %t6654 = phi i64 [ %t6651, %fixfast1531 ], [ %t6653, %fixslow1532 ]
  %t6655 = or i64 %t6654, 8
  %t6656 = and i64 %t6655, 7
  %t6657 = icmp eq i64 %t6656, 0
  br i1 %t6657, label %fixfast1534, label %fixslow1535
fixfast1534:
  %t6658 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6654, i64 8)
  %t6659 = extractvalue {i64, i1} %t6658, 0
  %t6660 = extractvalue {i64, i1} %t6658, 1
  br i1 %t6660, label %fixslow1535, label %fixmerge1536
fixslow1535:
  %t6661 = call i64 @rt_sub(i64 %t6654, i64 8)
  br label %fixmerge1536
fixmerge1536:
  %t6662 = phi i64 [ %t6659, %fixfast1534 ], [ %t6661, %fixslow1535 ]
  %t6663 = musttail call fastcc i64 @"scheme.base:code_1134"(i64 %t6641, i64 1, i64 %t6662, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6663
else1530:
  %t6664 = call ptr @rt_alloc_words(i64 7)
  %t6665 = ptrtoint ptr %t6664 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1136" to i64), ptr %t6664
  %t6666 = or i64 %t6665, 4
  %t6667 = getelementptr i64, ptr %t6664, i64 1
  store i64 %t6593, ptr %t6667
  %t6668 = getelementptr i64, ptr %t6664, i64 2
  store i64 %t6587, ptr %t6668
  %t6669 = getelementptr i64, ptr %t6664, i64 3
  store i64 %a0, ptr %t6669
  %t6670 = getelementptr i64, ptr %t6664, i64 4
  store i64 %a1, ptr %t6670
  %t6671 = getelementptr i64, ptr %t6664, i64 5
  store i64 %a2, ptr %t6671
  %t6672 = getelementptr i64, ptr %t6664, i64 6
  store i64 %t6666, ptr %t6672
  %t6673 = musttail call fastcc i64 @"scheme.base:code_1136"(i64 %t6666, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6673
}

define fastcc i64 @"scheme.base:code_1152"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6677 = icmp eq i64 %argc, 1
  br i1 %t6677, label %argok1538, label %arityerr1537
arityerr1537:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.430)
  unreachable
argok1538:
  %t6678 = and i64 %self, -8
  %t6679 = inttoptr i64 %t6678 to ptr
  %t6680 = getelementptr i64, ptr %t6679, i64 1
  %t6681 = load i64, ptr %t6680
  %t6682 = or i64 %a0, %t6681
  %t6683 = and i64 %t6682, 7
  %t6684 = icmp eq i64 %t6683, 0
  br i1 %t6684, label %fixfast1539, label %fixslow1540
fixfast1539:
  %t6685 = icmp eq i64 %a0, %t6681
  %t6686 = select i1 %t6685, i64 257, i64 1
  br label %fixmerge1541
fixslow1540:
  %t6687 = call i64 @rt_num_eq(i64 %a0, i64 %t6681)
  br label %fixmerge1541
fixmerge1541:
  %t6688 = phi i64 [ %t6686, %fixfast1539 ], [ %t6687, %fixslow1540 ]
  %t6689 = icmp ne i64 %t6688, 1
  br i1 %t6689, label %then1542, label %else1543
then1542:
  %t6690 = and i64 %self, -8
  %t6691 = inttoptr i64 %t6690 to ptr
  %t6692 = getelementptr i64, ptr %t6691, i64 3
  %t6693 = load i64, ptr %t6692
  %t6694 = call i64 @rt_cdr(i64 %t6693)
  %t6695 = and i64 %self, -8
  %t6696 = inttoptr i64 %t6695 to ptr
  %t6697 = getelementptr i64, ptr %t6696, i64 4
  %t6698 = load i64, ptr %t6697
  %t6699 = and i64 %self, -8
  %t6700 = inttoptr i64 %t6699 to ptr
  %t6701 = getelementptr i64, ptr %t6700, i64 1
  %t6702 = load i64, ptr %t6701
  %t6703 = or i64 %t6698, %t6702
  %t6704 = and i64 %t6703, 7
  %t6705 = icmp eq i64 %t6704, 0
  br i1 %t6705, label %fixfast1544, label %fixslow1545
fixfast1544:
  %t6706 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6698, i64 %t6702)
  %t6707 = extractvalue {i64, i1} %t6706, 0
  %t6708 = extractvalue {i64, i1} %t6706, 1
  br i1 %t6708, label %fixslow1545, label %fixmerge1546
fixslow1545:
  %t6709 = call i64 @rt_add(i64 %t6698, i64 %t6702)
  br label %fixmerge1546
fixmerge1546:
  %t6710 = phi i64 [ %t6707, %fixfast1544 ], [ %t6709, %fixslow1545 ]
  %t6711 = and i64 %self, -8
  %t6712 = inttoptr i64 %t6711 to ptr
  %t6713 = getelementptr i64, ptr %t6712, i64 2
  %t6714 = load i64, ptr %t6713
  %t6715 = musttail call fastcc i64 @"scheme.base:code_1150"(i64 %t6714, i64 2, i64 %t6694, i64 %t6710, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6715
else1543:
  %t6716 = and i64 %self, -8
  %t6717 = inttoptr i64 %t6716 to ptr
  %t6718 = getelementptr i64, ptr %t6717, i64 5
  %t6719 = load i64, ptr %t6718
  %t6720 = and i64 %self, -8
  %t6721 = inttoptr i64 %t6720 to ptr
  %t6722 = getelementptr i64, ptr %t6721, i64 4
  %t6723 = load i64, ptr %t6722
  %t6724 = or i64 %t6723, %a0
  %t6725 = and i64 %t6724, 7
  %t6726 = icmp eq i64 %t6725, 0
  br i1 %t6726, label %fixfast1547, label %fixslow1548
fixfast1547:
  %t6727 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6723, i64 %a0)
  %t6728 = extractvalue {i64, i1} %t6727, 0
  %t6729 = extractvalue {i64, i1} %t6727, 1
  br i1 %t6729, label %fixslow1548, label %fixmerge1549
fixslow1548:
  %t6730 = call i64 @rt_add(i64 %t6723, i64 %a0)
  br label %fixmerge1549
fixmerge1549:
  %t6731 = phi i64 [ %t6728, %fixfast1547 ], [ %t6730, %fixslow1548 ]
  %t6732 = and i64 %self, -8
  %t6733 = inttoptr i64 %t6732 to ptr
  %t6734 = getelementptr i64, ptr %t6733, i64 6
  %t6735 = load i64, ptr %t6734
  %t6736 = call i64 @rt_bytevector_u8_ref(i64 %t6735, i64 %a0)
  %t6737 = call i64 @rt_bytevector_u8_set(i64 %t6719, i64 %t6731, i64 %t6736)
  %t6738 = or i64 %a0, 8
  %t6739 = and i64 %t6738, 7
  %t6740 = icmp eq i64 %t6739, 0
  br i1 %t6740, label %fixfast1550, label %fixslow1551
fixfast1550:
  %t6741 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6742 = extractvalue {i64, i1} %t6741, 0
  %t6743 = extractvalue {i64, i1} %t6741, 1
  br i1 %t6743, label %fixslow1551, label %fixmerge1552
fixslow1551:
  %t6744 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1552
fixmerge1552:
  %t6745 = phi i64 [ %t6742, %fixfast1550 ], [ %t6744, %fixslow1551 ]
  %t6746 = musttail call fastcc i64 @"scheme.base:code_1152"(i64 %self, i64 1, i64 %t6745, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6746
}

define fastcc i64 @"scheme.base:code_1150"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6747 = icmp eq i64 %argc, 2
  br i1 %t6747, label %argok1554, label %arityerr1553
arityerr1553:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.432)
  unreachable
argok1554:
  %t6748 = call i64 @rt_null_p(i64 %a0)
  %t6749 = icmp ne i64 %t6748, 1
  br i1 %t6749, label %then1555, label %else1556
then1555:
  %t6750 = and i64 %self, -8
  %t6751 = inttoptr i64 %t6750 to ptr
  %t6752 = getelementptr i64, ptr %t6751, i64 1
  %t6753 = load i64, ptr %t6752
  ret i64 %t6753
else1556:
  %t6754 = call i64 @rt_car(i64 %a0)
  %t6755 = call i64 @rt_bytevector_length(i64 %t6754)
  %t6756 = call ptr @rt_alloc_words(i64 8)
  %t6757 = ptrtoint ptr %t6756 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1152" to i64), ptr %t6756
  %t6758 = or i64 %t6757, 4
  %t6759 = getelementptr i64, ptr %t6756, i64 1
  store i64 %t6755, ptr %t6759
  %t6760 = and i64 %self, -8
  %t6761 = inttoptr i64 %t6760 to ptr
  %t6762 = getelementptr i64, ptr %t6761, i64 2
  %t6763 = load i64, ptr %t6762
  %t6764 = getelementptr i64, ptr %t6756, i64 2
  store i64 %t6763, ptr %t6764
  %t6765 = getelementptr i64, ptr %t6756, i64 3
  store i64 %a0, ptr %t6765
  %t6766 = getelementptr i64, ptr %t6756, i64 4
  store i64 %a1, ptr %t6766
  %t6767 = and i64 %self, -8
  %t6768 = inttoptr i64 %t6767 to ptr
  %t6769 = getelementptr i64, ptr %t6768, i64 1
  %t6770 = load i64, ptr %t6769
  %t6771 = getelementptr i64, ptr %t6756, i64 5
  store i64 %t6770, ptr %t6771
  %t6772 = getelementptr i64, ptr %t6756, i64 6
  store i64 %t6754, ptr %t6772
  %t6773 = getelementptr i64, ptr %t6756, i64 7
  store i64 %t6758, ptr %t6773
  %t6774 = musttail call fastcc i64 @"scheme.base:code_1152"(i64 %t6758, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6774
}

define fastcc i64 @"scheme.base:code:bytevector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t6775 = icmp sge i64 %argc, 0
  br i1 %t6775, label %argok1558, label %arityerr1557
arityerr1557:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.434)
  unreachable
argok1558:
  %t6776 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t6776
  %t6777 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t6777
  %t6778 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t6778
  %t6779 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t6779
  %t6780 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t6780
  %t6781 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t6781
  %t6782 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t6782
  %t6783 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t6783
  %t6784 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t6785 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6785)
  %t6786 = and i64 %t6785, -8
  %t6787 = inttoptr i64 %t6786 to ptr
  %t6788 = load i64, ptr %t6787
  %t6789 = inttoptr i64 %t6788 to ptr
  %t6790 = call fastcc i64%t6789(i64 %t6785, i64 1, i64 %t6784, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6791 = call i64 @rt_make_bytevector(i64 %t6790, i64 0)
  %t6792 = call ptr @rt_alloc_words(i64 3)
  %t6793 = ptrtoint ptr %t6792 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1150" to i64), ptr %t6792
  %t6794 = or i64 %t6793, 4
  %t6795 = getelementptr i64, ptr %t6792, i64 1
  store i64 %t6791, ptr %t6795
  %t6796 = getelementptr i64, ptr %t6792, i64 2
  store i64 %t6794, ptr %t6796
  %t6797 = musttail call fastcc i64 @"scheme.base:code_1150"(i64 %t6794, i64 2, i64 %t6784, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6797
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6798 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6798)
  %t6799 = and i64 %t6798, -8
  %t6800 = inttoptr i64 %t6799 to ptr
  %t6801 = load i64, ptr %t6800
  %t6802 = inttoptr i64 %t6801 to ptr
  %t6803 = call fastcc i64%t6802(i64 %t6798, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6804 = call i64 @rt_make_bytevector(i64 %t6803, i64 0)
  %t6805 = call ptr @rt_alloc_words(i64 3)
  %t6806 = ptrtoint ptr %t6805 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1150" to i64), ptr %t6805
  %t6807 = or i64 %t6806, 4
  %t6808 = getelementptr i64, ptr %t6805, i64 1
  store i64 %t6804, ptr %t6808
  %t6809 = getelementptr i64, ptr %t6805, i64 2
  store i64 %t6807, ptr %t6809
  %t6810 = musttail call fastcc i64 @"scheme.base:code_1150"(i64 %t6807, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6810
}

define fastcc i64 @"scheme.base:code:bv-total"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6814 = icmp eq i64 %argc, 1
  br i1 %t6814, label %argok1560, label %arityerr1559
arityerr1559:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.436)
  unreachable
argok1560:
  %t6815 = call i64 @rt_null_p(i64 %a0)
  %t6816 = icmp ne i64 %t6815, 1
  br i1 %t6816, label %then1561, label %else1562
then1561:
  ret i64 0
else1562:
  %t6817 = call i64 @rt_car(i64 %a0)
  %t6818 = call i64 @rt_bytevector_length(i64 %t6817)
  %t6819 = call i64 @rt_cdr(i64 %a0)
  %t6820 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6820)
  %t6821 = and i64 %t6820, -8
  %t6822 = inttoptr i64 %t6821 to ptr
  %t6823 = load i64, ptr %t6822
  %t6824 = inttoptr i64 %t6823 to ptr
  %t6825 = call fastcc i64%t6824(i64 %t6820, i64 1, i64 %t6819, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6826 = or i64 %t6818, %t6825
  %t6827 = and i64 %t6826, 7
  %t6828 = icmp eq i64 %t6827, 0
  br i1 %t6828, label %fixfast1563, label %fixslow1564
fixfast1563:
  %t6829 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6818, i64 %t6825)
  %t6830 = extractvalue {i64, i1} %t6829, 0
  %t6831 = extractvalue {i64, i1} %t6829, 1
  br i1 %t6831, label %fixslow1564, label %fixmerge1565
fixslow1564:
  %t6832 = call i64 @rt_add(i64 %t6818, i64 %t6825)
  br label %fixmerge1565
fixmerge1565:
  %t6833 = phi i64 [ %t6830, %fixfast1563 ], [ %t6832, %fixslow1564 ]
  ret i64 %t6833
}

define fastcc i64 @"scheme.base:code:rationalize"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6838 = icmp eq i64 %argc, 2
  br i1 %t6838, label %argok1567, label %arityerr1566
arityerr1566:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.438)
  unreachable
argok1567:
  %t6839 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t6839)
  %t6840 = and i64 %t6839, -8
  %t6841 = inttoptr i64 %t6840 to ptr
  %t6842 = load i64, ptr %t6841
  %t6843 = inttoptr i64 %t6842 to ptr
  %t6844 = call fastcc i64%t6843(i64 %t6839, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6845 = or i64 %a0, %t6844
  %t6846 = and i64 %t6845, 7
  %t6847 = icmp eq i64 %t6846, 0
  br i1 %t6847, label %fixfast1568, label %fixslow1569
fixfast1568:
  %t6848 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t6844)
  %t6849 = extractvalue {i64, i1} %t6848, 0
  %t6850 = extractvalue {i64, i1} %t6848, 1
  br i1 %t6850, label %fixslow1569, label %fixmerge1570
fixslow1569:
  %t6851 = call i64 @rt_sub(i64 %a0, i64 %t6844)
  br label %fixmerge1570
fixmerge1570:
  %t6852 = phi i64 [ %t6849, %fixfast1568 ], [ %t6851, %fixslow1569 ]
  %t6853 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t6853)
  %t6854 = and i64 %t6853, -8
  %t6855 = inttoptr i64 %t6854 to ptr
  %t6856 = load i64, ptr %t6855
  %t6857 = inttoptr i64 %t6856 to ptr
  %t6858 = call fastcc i64%t6857(i64 %t6853, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6859 = or i64 %a0, %t6858
  %t6860 = and i64 %t6859, 7
  %t6861 = icmp eq i64 %t6860, 0
  br i1 %t6861, label %fixfast1571, label %fixslow1572
fixfast1571:
  %t6862 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 %t6858)
  %t6863 = extractvalue {i64, i1} %t6862, 0
  %t6864 = extractvalue {i64, i1} %t6862, 1
  br i1 %t6864, label %fixslow1572, label %fixmerge1573
fixslow1572:
  %t6865 = call i64 @rt_add(i64 %a0, i64 %t6858)
  br label %fixmerge1573
fixmerge1573:
  %t6866 = phi i64 [ %t6863, %fixfast1571 ], [ %t6865, %fixslow1572 ]
  %t6867 = call i64 @rt_exact_p(i64 %a0)
  %t6868 = icmp ne i64 %t6867, 1
  br i1 %t6868, label %then1574, label %else1575
then1574:
  %t6869 = call i64 @rt_exact_p(i64 %a1)
  br label %merge1576
else1575:
  br label %merge1576
merge1576:
  %t6870 = phi i64 [ %t6869, %then1574 ], [ 1, %else1575 ]
  %t6871 = icmp ne i64 %t6870, 1
  br i1 %t6871, label %then1577, label %else1578
then1577:
  %t6872 = load i64, ptr @"scheme.base:rat-exact"
  call void @rt_check_callable(i64 %t6872)
  %t6873 = and i64 %t6872, -8
  %t6874 = inttoptr i64 %t6873 to ptr
  %t6875 = load i64, ptr %t6874
  %t6876 = inttoptr i64 %t6875 to ptr
  %t6877 = musttail call fastcc i64 %t6876(i64 %t6872, i64 2, i64 %t6852, i64 %t6866, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6877
else1578:
  %t6878 = call i64 @rt_exact_to_inexact(i64 %t6852)
  %t6879 = call i64 @rt_exact_to_inexact(i64 %t6866)
  %t6880 = load i64, ptr @"scheme.base:rat-inexact"
  call void @rt_check_callable(i64 %t6880)
  %t6881 = and i64 %t6880, -8
  %t6882 = inttoptr i64 %t6881 to ptr
  %t6883 = load i64, ptr %t6882
  %t6884 = inttoptr i64 %t6883 to ptr
  %t6885 = musttail call fastcc i64 %t6884(i64 %t6880, i64 2, i64 %t6878, i64 %t6879, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6885
}

define fastcc i64 @"scheme.base:code:rat-exact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6889 = icmp eq i64 %argc, 2
  br i1 %t6889, label %argok1580, label %arityerr1579
arityerr1579:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.440)
  unreachable
argok1580:
  %t6890 = or i64 %a0, 0
  %t6891 = and i64 %t6890, 7
  %t6892 = icmp eq i64 %t6891, 0
  br i1 %t6892, label %fixfast1581, label %fixslow1582
fixfast1581:
  %t6893 = icmp slt i64 %a0, 0
  %t6894 = select i1 %t6893, i64 257, i64 1
  br label %fixmerge1583
fixslow1582:
  %t6895 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1583
fixmerge1583:
  %t6896 = phi i64 [ %t6894, %fixfast1581 ], [ %t6895, %fixslow1582 ]
  %t6897 = icmp ne i64 %t6896, 1
  br i1 %t6897, label %then1584, label %else1585
then1584:
  br label %merge1586
else1585:
  %t6898 = or i64 %a0, 0
  %t6899 = and i64 %t6898, 7
  %t6900 = icmp eq i64 %t6899, 0
  br i1 %t6900, label %fixfast1587, label %fixslow1588
fixfast1587:
  %t6901 = icmp eq i64 %a0, 0
  %t6902 = select i1 %t6901, i64 257, i64 1
  br label %fixmerge1589
fixslow1588:
  %t6903 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge1589
fixmerge1589:
  %t6904 = phi i64 [ %t6902, %fixfast1587 ], [ %t6903, %fixslow1588 ]
  br label %merge1586
merge1586:
  %t6905 = phi i64 [ 257, %then1584 ], [ %t6904, %fixmerge1589 ]
  %t6906 = icmp ne i64 %t6905, 1
  br i1 %t6906, label %then1590, label %else1591
then1590:
  %t6907 = or i64 0, %a1
  %t6908 = and i64 %t6907, 7
  %t6909 = icmp eq i64 %t6908, 0
  br i1 %t6909, label %fixfast1593, label %fixslow1594
fixfast1593:
  %t6910 = icmp slt i64 0, %a1
  %t6911 = select i1 %t6910, i64 257, i64 1
  br label %fixmerge1595
fixslow1594:
  %t6912 = call i64 @rt_lt(i64 0, i64 %a1)
  br label %fixmerge1595
fixmerge1595:
  %t6913 = phi i64 [ %t6911, %fixfast1593 ], [ %t6912, %fixslow1594 ]
  %t6914 = icmp ne i64 %t6913, 1
  br i1 %t6914, label %then1596, label %else1597
then1596:
  br label %merge1598
else1597:
  %t6915 = or i64 0, %a1
  %t6916 = and i64 %t6915, 7
  %t6917 = icmp eq i64 %t6916, 0
  br i1 %t6917, label %fixfast1599, label %fixslow1600
fixfast1599:
  %t6918 = icmp eq i64 0, %a1
  %t6919 = select i1 %t6918, i64 257, i64 1
  br label %fixmerge1601
fixslow1600:
  %t6920 = call i64 @rt_num_eq(i64 0, i64 %a1)
  br label %fixmerge1601
fixmerge1601:
  %t6921 = phi i64 [ %t6919, %fixfast1599 ], [ %t6920, %fixslow1600 ]
  br label %merge1598
merge1598:
  %t6922 = phi i64 [ 257, %then1596 ], [ %t6921, %fixmerge1601 ]
  br label %merge1592
else1591:
  br label %merge1592
merge1592:
  %t6923 = phi i64 [ %t6922, %merge1598 ], [ 1, %else1591 ]
  %t6924 = icmp ne i64 %t6923, 1
  br i1 %t6924, label %then1602, label %else1603
then1602:
  ret i64 0
else1603:
  %t6925 = or i64 0, %a0
  %t6926 = and i64 %t6925, 7
  %t6927 = icmp eq i64 %t6926, 0
  br i1 %t6927, label %fixfast1604, label %fixslow1605
fixfast1604:
  %t6928 = icmp slt i64 0, %a0
  %t6929 = select i1 %t6928, i64 257, i64 1
  br label %fixmerge1606
fixslow1605:
  %t6930 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge1606
fixmerge1606:
  %t6931 = phi i64 [ %t6929, %fixfast1604 ], [ %t6930, %fixslow1605 ]
  %t6932 = icmp ne i64 %t6931, 1
  br i1 %t6932, label %then1607, label %else1608
then1607:
  %t6933 = load i64, ptr @"scheme.base:rat-ceil"
  call void @rt_check_callable(i64 %t6933)
  %t6934 = and i64 %t6933, -8
  %t6935 = inttoptr i64 %t6934 to ptr
  %t6936 = load i64, ptr %t6935
  %t6937 = inttoptr i64 %t6936 to ptr
  %t6938 = call fastcc i64%t6937(i64 %t6933, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6939 = or i64 %t6938, %a1
  %t6940 = and i64 %t6939, 7
  %t6941 = icmp eq i64 %t6940, 0
  br i1 %t6941, label %fixfast1609, label %fixslow1610
fixfast1609:
  %t6942 = icmp slt i64 %t6938, %a1
  %t6943 = select i1 %t6942, i64 257, i64 1
  br label %fixmerge1611
fixslow1610:
  %t6944 = call i64 @rt_lt(i64 %t6938, i64 %a1)
  br label %fixmerge1611
fixmerge1611:
  %t6945 = phi i64 [ %t6943, %fixfast1609 ], [ %t6944, %fixslow1610 ]
  %t6946 = icmp ne i64 %t6945, 1
  br i1 %t6946, label %then1612, label %else1613
then1612:
  br label %merge1614
else1613:
  %t6947 = or i64 %t6938, %a1
  %t6948 = and i64 %t6947, 7
  %t6949 = icmp eq i64 %t6948, 0
  br i1 %t6949, label %fixfast1615, label %fixslow1616
fixfast1615:
  %t6950 = icmp eq i64 %t6938, %a1
  %t6951 = select i1 %t6950, i64 257, i64 1
  br label %fixmerge1617
fixslow1616:
  %t6952 = call i64 @rt_num_eq(i64 %t6938, i64 %a1)
  br label %fixmerge1617
fixmerge1617:
  %t6953 = phi i64 [ %t6951, %fixfast1615 ], [ %t6952, %fixslow1616 ]
  br label %merge1614
merge1614:
  %t6954 = phi i64 [ 257, %then1612 ], [ %t6953, %fixmerge1617 ]
  %t6955 = icmp ne i64 %t6954, 1
  br i1 %t6955, label %then1618, label %else1619
then1618:
  %t6956 = load i64, ptr @"scheme.base:rat-ceil"
  call void @rt_check_callable(i64 %t6956)
  %t6957 = and i64 %t6956, -8
  %t6958 = inttoptr i64 %t6957 to ptr
  %t6959 = load i64, ptr %t6958
  %t6960 = inttoptr i64 %t6959 to ptr
  %t6961 = musttail call fastcc i64 %t6960(i64 %t6956, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6961
else1619:
  %t6962 = ptrtoint ptr @.str.obj.442 to i64
  %t6963 = or i64 %t6962, 7
  %t6964 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t6964)
  %t6965 = and i64 %t6964, -8
  %t6966 = inttoptr i64 %t6965 to ptr
  %t6967 = load i64, ptr %t6966
  %t6968 = inttoptr i64 %t6967 to ptr
  %t6969 = musttail call fastcc i64 %t6968(i64 %t6964, i64 3, i64 %t6963, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6969
else1608:
  %t6970 = load i64, ptr @"scheme.base:rat-floor"
  call void @rt_check_callable(i64 %t6970)
  %t6971 = and i64 %t6970, -8
  %t6972 = inttoptr i64 %t6971 to ptr
  %t6973 = load i64, ptr %t6972
  %t6974 = inttoptr i64 %t6973 to ptr
  %t6975 = call fastcc i64%t6974(i64 %t6970, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6976 = or i64 %a0, %t6975
  %t6977 = and i64 %t6976, 7
  %t6978 = icmp eq i64 %t6977, 0
  br i1 %t6978, label %fixfast1620, label %fixslow1621
fixfast1620:
  %t6979 = icmp slt i64 %a0, %t6975
  %t6980 = select i1 %t6979, i64 257, i64 1
  br label %fixmerge1622
fixslow1621:
  %t6981 = call i64 @rt_lt(i64 %a0, i64 %t6975)
  br label %fixmerge1622
fixmerge1622:
  %t6982 = phi i64 [ %t6980, %fixfast1620 ], [ %t6981, %fixslow1621 ]
  %t6983 = icmp ne i64 %t6982, 1
  br i1 %t6983, label %then1623, label %else1624
then1623:
  br label %merge1625
else1624:
  %t6984 = or i64 %a0, %t6975
  %t6985 = and i64 %t6984, 7
  %t6986 = icmp eq i64 %t6985, 0
  br i1 %t6986, label %fixfast1626, label %fixslow1627
fixfast1626:
  %t6987 = icmp eq i64 %a0, %t6975
  %t6988 = select i1 %t6987, i64 257, i64 1
  br label %fixmerge1628
fixslow1627:
  %t6989 = call i64 @rt_num_eq(i64 %a0, i64 %t6975)
  br label %fixmerge1628
fixmerge1628:
  %t6990 = phi i64 [ %t6988, %fixfast1626 ], [ %t6989, %fixslow1627 ]
  br label %merge1625
merge1625:
  %t6991 = phi i64 [ 257, %then1623 ], [ %t6990, %fixmerge1628 ]
  %t6992 = icmp ne i64 %t6991, 1
  br i1 %t6992, label %then1629, label %else1630
then1629:
  %t6993 = load i64, ptr @"scheme.base:rat-floor"
  call void @rt_check_callable(i64 %t6993)
  %t6994 = and i64 %t6993, -8
  %t6995 = inttoptr i64 %t6994 to ptr
  %t6996 = load i64, ptr %t6995
  %t6997 = inttoptr i64 %t6996 to ptr
  %t6998 = musttail call fastcc i64 %t6997(i64 %t6993, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6998
else1630:
  %t6999 = ptrtoint ptr @.str.obj.442 to i64
  %t7000 = or i64 %t6999, 7
  %t7001 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7001)
  %t7002 = and i64 %t7001, -8
  %t7003 = inttoptr i64 %t7002 to ptr
  %t7004 = load i64, ptr %t7003
  %t7005 = inttoptr i64 %t7004 to ptr
  %t7006 = musttail call fastcc i64 %t7005(i64 %t7001, i64 3, i64 %t7000, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7006
}

define fastcc i64 @"scheme.base:code:rat-ceil"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7010 = icmp eq i64 %argc, 1
  br i1 %t7010, label %argok1632, label %arityerr1631
arityerr1631:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.444)
  unreachable
argok1632:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:rat-floor"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7014 = icmp eq i64 %argc, 1
  br i1 %t7014, label %argok1634, label %arityerr1633
arityerr1633:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.446)
  unreachable
argok1634:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_1190"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7018 = icmp eq i64 %argc, 1
  br i1 %t7018, label %argok1636, label %arityerr1635
arityerr1635:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.448)
  unreachable
argok1636:
  %t7019 = load i64, ptr @"scheme.base:rat-max-denom"
  %t7020 = or i64 %t7019, %a0
  %t7021 = and i64 %t7020, 7
  %t7022 = icmp eq i64 %t7021, 0
  br i1 %t7022, label %fixfast1637, label %fixslow1638
fixfast1637:
  %t7023 = icmp slt i64 %t7019, %a0
  %t7024 = select i1 %t7023, i64 257, i64 1
  br label %fixmerge1639
fixslow1638:
  %t7025 = call i64 @rt_lt(i64 %t7019, i64 %a0)
  br label %fixmerge1639
fixmerge1639:
  %t7026 = phi i64 [ %t7024, %fixfast1637 ], [ %t7025, %fixslow1638 ]
  %t7027 = icmp ne i64 %t7026, 1
  br i1 %t7027, label %then1640, label %else1641
then1640:
  %t7028 = ptrtoint ptr @.str.obj.450 to i64
  %t7029 = or i64 %t7028, 7
  %t7030 = and i64 %self, -8
  %t7031 = inttoptr i64 %t7030 to ptr
  %t7032 = getelementptr i64, ptr %t7031, i64 1
  %t7033 = load i64, ptr %t7032
  %t7034 = and i64 %self, -8
  %t7035 = inttoptr i64 %t7034 to ptr
  %t7036 = getelementptr i64, ptr %t7035, i64 2
  %t7037 = load i64, ptr %t7036
  %t7038 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7038)
  %t7039 = and i64 %t7038, -8
  %t7040 = inttoptr i64 %t7039 to ptr
  %t7041 = load i64, ptr %t7040
  %t7042 = inttoptr i64 %t7041 to ptr
  %t7043 = musttail call fastcc i64 %t7042(i64 %t7038, i64 3, i64 %t7029, i64 %t7033, i64 %t7037, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7043
else1641:
  %t7044 = and i64 %self, -8
  %t7045 = inttoptr i64 %t7044 to ptr
  %t7046 = getelementptr i64, ptr %t7045, i64 1
  %t7047 = load i64, ptr %t7046
  %t7048 = or i64 %t7047, %a0
  %t7049 = and i64 %t7048, 7
  %t7050 = icmp eq i64 %t7049, 0
  br i1 %t7050, label %fixfast1642, label %fixslow1643
fixfast1642:
  %t7051 = ashr i64 %t7047, 3
  %t7052 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t7051, i64 %a0)
  %t7053 = extractvalue {i64, i1} %t7052, 0
  %t7054 = extractvalue {i64, i1} %t7052, 1
  br i1 %t7054, label %fixslow1643, label %fixmerge1644
fixslow1643:
  %t7055 = call i64 @rt_mul(i64 %t7047, i64 %a0)
  br label %fixmerge1644
fixmerge1644:
  %t7056 = phi i64 [ %t7053, %fixfast1642 ], [ %t7055, %fixslow1643 ]
  %t7057 = and i64 %self, -8
  %t7058 = inttoptr i64 %t7057 to ptr
  %t7059 = getelementptr i64, ptr %t7058, i64 2
  %t7060 = load i64, ptr %t7059
  %t7061 = or i64 %t7060, %a0
  %t7062 = and i64 %t7061, 7
  %t7063 = icmp eq i64 %t7062, 0
  br i1 %t7063, label %fixfast1645, label %fixslow1646
fixfast1645:
  %t7064 = ashr i64 %t7060, 3
  %t7065 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t7064, i64 %a0)
  %t7066 = extractvalue {i64, i1} %t7065, 0
  %t7067 = extractvalue {i64, i1} %t7065, 1
  br i1 %t7067, label %fixslow1646, label %fixmerge1647
fixslow1646:
  %t7068 = call i64 @rt_mul(i64 %t7060, i64 %a0)
  br label %fixmerge1647
fixmerge1647:
  %t7069 = phi i64 [ %t7066, %fixfast1645 ], [ %t7068, %fixslow1646 ]
  %t7070 = load i64, ptr @"scheme.base:rat-num-in"
  call void @rt_check_callable(i64 %t7070)
  %t7071 = and i64 %t7070, -8
  %t7072 = inttoptr i64 %t7071 to ptr
  %t7073 = load i64, ptr %t7072
  %t7074 = inttoptr i64 %t7073 to ptr
  %t7075 = call fastcc i64%t7074(i64 %t7070, i64 2, i64 %t7056, i64 %t7069, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7076 = icmp ne i64 %t7075, 1
  br i1 %t7076, label %then1648, label %else1649
then1648:
  %t7077 = call i64 @rt_exact_to_inexact(i64 %t7075)
  %t7078 = call i64 @rt_exact_to_inexact(i64 %a0)
  %t7079 = call i64 @rt_div(i64 %t7077, i64 %t7078)
  ret i64 %t7079
else1649:
  %t7080 = or i64 %a0, 8
  %t7081 = and i64 %t7080, 7
  %t7082 = icmp eq i64 %t7081, 0
  br i1 %t7082, label %fixfast1650, label %fixslow1651
fixfast1650:
  %t7083 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7084 = extractvalue {i64, i1} %t7083, 0
  %t7085 = extractvalue {i64, i1} %t7083, 1
  br i1 %t7085, label %fixslow1651, label %fixmerge1652
fixslow1651:
  %t7086 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1652
fixmerge1652:
  %t7087 = phi i64 [ %t7084, %fixfast1650 ], [ %t7086, %fixslow1651 ]
  %t7088 = musttail call fastcc i64 @"scheme.base:code_1190"(i64 %self, i64 1, i64 %t7087, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7088
}

define fastcc i64 @"scheme.base:code:rat-inexact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7089 = icmp eq i64 %argc, 2
  br i1 %t7089, label %argok1654, label %arityerr1653
arityerr1653:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.452)
  unreachable
argok1654:
  %t7090 = ptrtoint ptr @.flo.453 to i64
  %t7091 = or i64 %t7090, 7
  %t7092 = or i64 %a0, %t7091
  %t7093 = and i64 %t7092, 7
  %t7094 = icmp eq i64 %t7093, 0
  br i1 %t7094, label %fixfast1655, label %fixslow1656
fixfast1655:
  %t7095 = icmp slt i64 %a0, %t7091
  %t7096 = select i1 %t7095, i64 257, i64 1
  br label %fixmerge1657
fixslow1656:
  %t7097 = call i64 @rt_lt(i64 %a0, i64 %t7091)
  br label %fixmerge1657
fixmerge1657:
  %t7098 = phi i64 [ %t7096, %fixfast1655 ], [ %t7097, %fixslow1656 ]
  %t7099 = icmp ne i64 %t7098, 1
  br i1 %t7099, label %then1658, label %else1659
then1658:
  br label %merge1660
else1659:
  %t7100 = or i64 %a0, %t7091
  %t7101 = and i64 %t7100, 7
  %t7102 = icmp eq i64 %t7101, 0
  br i1 %t7102, label %fixfast1661, label %fixslow1662
fixfast1661:
  %t7103 = icmp eq i64 %a0, %t7091
  %t7104 = select i1 %t7103, i64 257, i64 1
  br label %fixmerge1663
fixslow1662:
  %t7105 = call i64 @rt_num_eq(i64 %a0, i64 %t7091)
  br label %fixmerge1663
fixmerge1663:
  %t7106 = phi i64 [ %t7104, %fixfast1661 ], [ %t7105, %fixslow1662 ]
  br label %merge1660
merge1660:
  %t7107 = phi i64 [ 257, %then1658 ], [ %t7106, %fixmerge1663 ]
  %t7108 = icmp ne i64 %t7107, 1
  br i1 %t7108, label %then1664, label %else1665
then1664:
  %t7109 = ptrtoint ptr @.flo.453 to i64
  %t7110 = or i64 %t7109, 7
  %t7111 = or i64 %t7110, %a1
  %t7112 = and i64 %t7111, 7
  %t7113 = icmp eq i64 %t7112, 0
  br i1 %t7113, label %fixfast1667, label %fixslow1668
fixfast1667:
  %t7114 = icmp slt i64 %t7110, %a1
  %t7115 = select i1 %t7114, i64 257, i64 1
  br label %fixmerge1669
fixslow1668:
  %t7116 = call i64 @rt_lt(i64 %t7110, i64 %a1)
  br label %fixmerge1669
fixmerge1669:
  %t7117 = phi i64 [ %t7115, %fixfast1667 ], [ %t7116, %fixslow1668 ]
  %t7118 = icmp ne i64 %t7117, 1
  br i1 %t7118, label %then1670, label %else1671
then1670:
  br label %merge1672
else1671:
  %t7119 = or i64 %t7110, %a1
  %t7120 = and i64 %t7119, 7
  %t7121 = icmp eq i64 %t7120, 0
  br i1 %t7121, label %fixfast1673, label %fixslow1674
fixfast1673:
  %t7122 = icmp eq i64 %t7110, %a1
  %t7123 = select i1 %t7122, i64 257, i64 1
  br label %fixmerge1675
fixslow1674:
  %t7124 = call i64 @rt_num_eq(i64 %t7110, i64 %a1)
  br label %fixmerge1675
fixmerge1675:
  %t7125 = phi i64 [ %t7123, %fixfast1673 ], [ %t7124, %fixslow1674 ]
  br label %merge1672
merge1672:
  %t7126 = phi i64 [ 257, %then1670 ], [ %t7125, %fixmerge1675 ]
  br label %merge1666
else1665:
  br label %merge1666
merge1666:
  %t7127 = phi i64 [ %t7126, %merge1672 ], [ 1, %else1665 ]
  %t7128 = icmp ne i64 %t7127, 1
  br i1 %t7128, label %then1676, label %else1677
then1676:
  %t7129 = ptrtoint ptr @.flo.453 to i64
  %t7130 = or i64 %t7129, 7
  ret i64 %t7130
else1677:
  %t7131 = call ptr @rt_alloc_words(i64 4)
  %t7132 = ptrtoint ptr %t7131 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1190" to i64), ptr %t7131
  %t7133 = or i64 %t7132, 4
  %t7134 = getelementptr i64, ptr %t7131, i64 1
  store i64 %a0, ptr %t7134
  %t7135 = getelementptr i64, ptr %t7131, i64 2
  store i64 %a1, ptr %t7135
  %t7136 = getelementptr i64, ptr %t7131, i64 3
  store i64 %t7133, ptr %t7136
  %t7137 = musttail call fastcc i64 @"scheme.base:code_1190"(i64 %t7133, i64 1, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7137
}

define fastcc i64 @"scheme.base:code:rat-num-in"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7141 = icmp eq i64 %argc, 2
  br i1 %t7141, label %argok1679, label %arityerr1678
arityerr1678:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.455)
  unreachable
argok1679:
  %t7142 = load i64, ptr @"scheme.base:rat-ceil-flo"
  call void @rt_check_callable(i64 %t7142)
  %t7143 = and i64 %t7142, -8
  %t7144 = inttoptr i64 %t7143 to ptr
  %t7145 = load i64, ptr %t7144
  %t7146 = inttoptr i64 %t7145 to ptr
  %t7147 = call fastcc i64%t7146(i64 %t7142, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7148 = call i64 @rt_exact_to_inexact(i64 %t7147)
  %t7149 = or i64 %t7148, %a1
  %t7150 = and i64 %t7149, 7
  %t7151 = icmp eq i64 %t7150, 0
  br i1 %t7151, label %fixfast1680, label %fixslow1681
fixfast1680:
  %t7152 = icmp slt i64 %t7148, %a1
  %t7153 = select i1 %t7152, i64 257, i64 1
  br label %fixmerge1682
fixslow1681:
  %t7154 = call i64 @rt_lt(i64 %t7148, i64 %a1)
  br label %fixmerge1682
fixmerge1682:
  %t7155 = phi i64 [ %t7153, %fixfast1680 ], [ %t7154, %fixslow1681 ]
  %t7156 = icmp ne i64 %t7155, 1
  br i1 %t7156, label %then1683, label %else1684
then1683:
  br label %merge1685
else1684:
  %t7157 = or i64 %t7148, %a1
  %t7158 = and i64 %t7157, 7
  %t7159 = icmp eq i64 %t7158, 0
  br i1 %t7159, label %fixfast1686, label %fixslow1687
fixfast1686:
  %t7160 = icmp eq i64 %t7148, %a1
  %t7161 = select i1 %t7160, i64 257, i64 1
  br label %fixmerge1688
fixslow1687:
  %t7162 = call i64 @rt_num_eq(i64 %t7148, i64 %a1)
  br label %fixmerge1688
fixmerge1688:
  %t7163 = phi i64 [ %t7161, %fixfast1686 ], [ %t7162, %fixslow1687 ]
  br label %merge1685
merge1685:
  %t7164 = phi i64 [ 257, %then1683 ], [ %t7163, %fixmerge1688 ]
  %t7165 = icmp ne i64 %t7164, 1
  br i1 %t7165, label %then1689, label %else1690
then1689:
  ret i64 %t7147
else1690:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:rat-ceil-flo"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7169 = icmp eq i64 %argc, 1
  br i1 %t7169, label %argok1692, label %arityerr1691
arityerr1691:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.457)
  unreachable
argok1692:
  %t7170 = load i64, ptr @"scheme.base:floor"
  call void @rt_check_callable(i64 %t7170)
  %t7171 = and i64 %t7170, -8
  %t7172 = inttoptr i64 %t7171 to ptr
  %t7173 = load i64, ptr %t7172
  %t7174 = inttoptr i64 %t7173 to ptr
  %t7175 = call fastcc i64%t7174(i64 %t7170, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7176 = call i64 @rt_inexact_to_exact(i64 %t7175)
  %t7177 = call i64 @rt_exact_to_inexact(i64 %t7176)
  %t7178 = or i64 %t7177, %a0
  %t7179 = and i64 %t7178, 7
  %t7180 = icmp eq i64 %t7179, 0
  br i1 %t7180, label %fixfast1693, label %fixslow1694
fixfast1693:
  %t7181 = icmp slt i64 %t7177, %a0
  %t7182 = select i1 %t7181, i64 257, i64 1
  br label %fixmerge1695
fixslow1694:
  %t7183 = call i64 @rt_lt(i64 %t7177, i64 %a0)
  br label %fixmerge1695
fixmerge1695:
  %t7184 = phi i64 [ %t7182, %fixfast1693 ], [ %t7183, %fixslow1694 ]
  %t7185 = icmp ne i64 %t7184, 1
  br i1 %t7185, label %then1696, label %else1697
then1696:
  %t7186 = or i64 %t7176, 8
  %t7187 = and i64 %t7186, 7
  %t7188 = icmp eq i64 %t7187, 0
  br i1 %t7188, label %fixfast1698, label %fixslow1699
fixfast1698:
  %t7189 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7176, i64 8)
  %t7190 = extractvalue {i64, i1} %t7189, 0
  %t7191 = extractvalue {i64, i1} %t7189, 1
  br i1 %t7191, label %fixslow1699, label %fixmerge1700
fixslow1699:
  %t7192 = call i64 @rt_add(i64 %t7176, i64 8)
  br label %fixmerge1700
fixmerge1700:
  %t7193 = phi i64 [ %t7190, %fixfast1698 ], [ %t7192, %fixslow1699 ]
  ret i64 %t7193
else1697:
  ret i64 %t7176
}

define fastcc i64 @"scheme.base:code:values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t7197 = icmp sge i64 %argc, 0
  br i1 %t7197, label %argok1702, label %arityerr1701
arityerr1701:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.459)
  unreachable
argok1702:
  %t7198 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t7198
  %t7199 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t7199
  %t7200 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t7200
  %t7201 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t7201
  %t7202 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t7202
  %t7203 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t7203
  %t7204 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t7204
  %t7205 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t7205
  %t7206 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t7207 = call i64 @rt_pair_p(i64 %t7206)
  %t7208 = icmp ne i64 %t7207, 1
  br i1 %t7208, label %then1703, label %else1704
then1703:
  %t7209 = call i64 @rt_cdr(i64 %t7206)
  %t7210 = call i64 @rt_null_p(i64 %t7209)
  br label %merge1705
else1704:
  br label %merge1705
merge1705:
  %t7211 = phi i64 [ %t7210, %then1703 ], [ 1, %else1704 ]
  %t7212 = icmp ne i64 %t7211, 1
  br i1 %t7212, label %then1706, label %else1707
then1706:
  %t7213 = call i64 @rt_car(i64 %t7206)
  ret i64 %t7213
else1707:
  %t7214 = call i64 @rt_list_to_mv(i64 %t7206)
  ret i64 %t7214
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvalues"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7215 = call i64 @rt_pair_p(i64 2)
  %t7216 = icmp ne i64 %t7215, 1
  br i1 %t7216, label %then1708, label %else1709
then1708:
  %t7217 = call i64 @rt_cdr(i64 2)
  %t7218 = call i64 @rt_null_p(i64 %t7217)
  br label %merge1710
else1709:
  br label %merge1710
merge1710:
  %t7219 = phi i64 [ %t7218, %then1708 ], [ 1, %else1709 ]
  %t7220 = icmp ne i64 %t7219, 1
  br i1 %t7220, label %then1711, label %else1712
then1711:
  %t7221 = call i64 @rt_car(i64 2)
  ret i64 %t7221
else1712:
  %t7222 = call i64 @rt_list_to_mv(i64 2)
  ret i64 %t7222
}

define fastcc i64 @"scheme.base:code:call-with-values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7226 = icmp eq i64 %argc, 2
  br i1 %t7226, label %argok1714, label %arityerr1713
arityerr1713:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.461)
  unreachable
argok1714:
  call void @rt_check_callable(i64 %a0)
  %t7227 = and i64 %a0, -8
  %t7228 = inttoptr i64 %t7227 to ptr
  %t7229 = load i64, ptr %t7228
  %t7230 = inttoptr i64 %t7229 to ptr
  %t7231 = call fastcc i64%t7230(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7232 = call i64 @rt_mv_p(i64 %t7231)
  %t7233 = icmp ne i64 %t7232, 1
  br i1 %t7233, label %then1715, label %else1716
then1715:
  %t7234 = call i64 @rt_mv_to_list(i64 %t7231)
  call void @rt_check_callable(i64 %a1)
  %t7235 = and i64 %a1, -8
  %t7236 = inttoptr i64 %t7235 to ptr
  %t7237 = load i64, ptr %t7236
  %t7238 = inttoptr i64 %t7237 to ptr
  %t7239 = call i64 @rt_list_length(i64 %t7234)
  %t7240 = add i64 0, %t7239
  %t7241 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t7234, i64 8)
  %t7253 = getelementptr i64, ptr %t7241, i64 0
  %t7245 = load i64, ptr %t7253
  %t7254 = getelementptr i64, ptr %t7241, i64 1
  %t7246 = load i64, ptr %t7254
  %t7255 = getelementptr i64, ptr %t7241, i64 2
  %t7247 = load i64, ptr %t7255
  %t7256 = getelementptr i64, ptr %t7241, i64 3
  %t7248 = load i64, ptr %t7256
  %t7257 = getelementptr i64, ptr %t7241, i64 4
  %t7249 = load i64, ptr %t7257
  %t7258 = getelementptr i64, ptr %t7241, i64 5
  %t7250 = load i64, ptr %t7258
  %t7259 = getelementptr i64, ptr %t7241, i64 6
  %t7251 = load i64, ptr %t7259
  %t7260 = getelementptr i64, ptr %t7241, i64 7
  %t7252 = load i64, ptr %t7260
  %t7242 = icmp sgt i64 %t7240, 8
  %t7243 = getelementptr i64, ptr %t7241, i64 8
  %t7244 = select i1 %t7242, ptr %t7243, ptr null
  %t7261 = musttail call fastcc i64 %t7238(i64 %a1, i64 %t7240, i64 %t7245, i64 %t7246, i64 %t7247, i64 %t7248, i64 %t7249, i64 %t7250, i64 %t7251, i64 %t7252, ptr %t7244)
  ret i64 %t7261
else1716:
  call void @rt_check_callable(i64 %a1)
  %t7262 = and i64 %a1, -8
  %t7263 = inttoptr i64 %t7262 to ptr
  %t7264 = load i64, ptr %t7263
  %t7265 = inttoptr i64 %t7264 to ptr
  %t7266 = musttail call fastcc i64 %t7265(i64 %a1, i64 1, i64 %t7231, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7266
}

define fastcc i64 @"scheme.base:code_1263"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7270 = icmp eq i64 %argc, 3
  br i1 %t7270, label %argok1718, label %arityerr1717
arityerr1717:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.463)
  unreachable
argok1718:
  %t7271 = and i64 %self, -8
  %t7272 = inttoptr i64 %t7271 to ptr
  %t7273 = getelementptr i64, ptr %t7272, i64 1
  %t7274 = load i64, ptr %t7273
  %t7275 = or i64 %t7274, %a0
  %t7276 = and i64 %t7275, 7
  %t7277 = icmp eq i64 %t7276, 0
  br i1 %t7277, label %fixfast1719, label %fixslow1720
fixfast1719:
  %t7278 = icmp slt i64 %t7274, %a0
  %t7279 = select i1 %t7278, i64 257, i64 1
  br label %fixmerge1721
fixslow1720:
  %t7280 = call i64 @rt_lt(i64 %t7274, i64 %a0)
  br label %fixmerge1721
fixmerge1721:
  %t7281 = phi i64 [ %t7279, %fixfast1719 ], [ %t7280, %fixslow1720 ]
  %t7282 = icmp ne i64 %t7281, 1
  br i1 %t7282, label %then1722, label %else1723
then1722:
  br label %merge1724
else1723:
  %t7283 = or i64 %a0, %t7274
  %t7284 = and i64 %t7283, 7
  %t7285 = icmp eq i64 %t7284, 0
  br i1 %t7285, label %fixfast1725, label %fixslow1726
fixfast1725:
  %t7286 = icmp eq i64 %a0, %t7274
  %t7287 = select i1 %t7286, i64 257, i64 1
  br label %fixmerge1727
fixslow1726:
  %t7288 = call i64 @rt_num_eq(i64 %a0, i64 %t7274)
  br label %fixmerge1727
fixmerge1727:
  %t7289 = phi i64 [ %t7287, %fixfast1725 ], [ %t7288, %fixslow1726 ]
  br label %merge1724
merge1724:
  %t7290 = phi i64 [ 257, %then1722 ], [ %t7289, %fixmerge1727 ]
  %t7291 = icmp ne i64 %t7290, 1
  br i1 %t7291, label %then1728, label %else1729
then1728:
  %t7292 = and i64 %self, -8
  %t7293 = inttoptr i64 %t7292 to ptr
  %t7294 = getelementptr i64, ptr %t7293, i64 2
  %t7295 = load i64, ptr %t7294
  %t7296 = ptrtoint ptr @.str.obj.465 to i64
  %t7297 = or i64 %t7296, 7
  %t7298 = call i64 @rt_string_append(i64 %t7295, i64 %t7297)
  %t7299 = load i64, ptr @"scheme.base:number->string"
  call void @rt_check_callable(i64 %t7299)
  %t7300 = and i64 %t7299, -8
  %t7301 = inttoptr i64 %t7300 to ptr
  %t7302 = load i64, ptr %t7301
  %t7303 = inttoptr i64 %t7302 to ptr
  %t7304 = call fastcc i64%t7303(i64 %t7299, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7305 = call i64 @rt_string_append(i64 %t7298, i64 %t7304)
  %t7306 = ptrtoint ptr @.str.obj.465 to i64
  %t7307 = or i64 %t7306, 7
  %t7308 = call i64 @rt_string_append(i64 %t7305, i64 %t7307)
  %t7309 = and i64 %self, -8
  %t7310 = inttoptr i64 %t7309 to ptr
  %t7311 = getelementptr i64, ptr %t7310, i64 1
  %t7312 = load i64, ptr %t7311
  %t7313 = or i64 %t7312, %a2
  %t7314 = and i64 %t7313, 7
  %t7315 = icmp eq i64 %t7314, 0
  br i1 %t7315, label %fixfast1730, label %fixslow1731
fixfast1730:
  %t7316 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t7312, i64 %a2)
  %t7317 = extractvalue {i64, i1} %t7316, 0
  %t7318 = extractvalue {i64, i1} %t7316, 1
  br i1 %t7318, label %fixslow1731, label %fixmerge1732
fixslow1731:
  %t7319 = call i64 @rt_sub(i64 %t7312, i64 %a2)
  br label %fixmerge1732
fixmerge1732:
  %t7320 = phi i64 [ %t7317, %fixfast1730 ], [ %t7319, %fixslow1731 ]
  %t7321 = or i64 %t7320, 8
  %t7322 = and i64 %t7321, 7
  %t7323 = icmp eq i64 %t7322, 0
  br i1 %t7323, label %fixfast1733, label %fixslow1734
fixfast1733:
  %t7324 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7320, i64 8)
  %t7325 = extractvalue {i64, i1} %t7324, 0
  %t7326 = extractvalue {i64, i1} %t7324, 1
  br i1 %t7326, label %fixslow1734, label %fixmerge1735
fixslow1734:
  %t7327 = call i64 @rt_add(i64 %t7320, i64 8)
  br label %fixmerge1735
fixmerge1735:
  %t7328 = phi i64 [ %t7325, %fixfast1733 ], [ %t7327, %fixslow1734 ]
  %t7329 = load i64, ptr @"scheme.base:number->string"
  call void @rt_check_callable(i64 %t7329)
  %t7330 = and i64 %t7329, -8
  %t7331 = inttoptr i64 %t7330 to ptr
  %t7332 = load i64, ptr %t7331
  %t7333 = inttoptr i64 %t7332 to ptr
  %t7334 = call fastcc i64%t7333(i64 %t7329, i64 1, i64 %t7328, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7335 = call i64 @rt_string_append(i64 %t7308, i64 %t7334)
  %t7336 = ptrtoint ptr @.str.obj.467 to i64
  %t7337 = or i64 %t7336, 7
  %t7338 = call i64 @rt_string_append(i64 %t7335, i64 %t7337)
  ret i64 %t7338
else1729:
  %t7339 = and i64 %self, -8
  %t7340 = inttoptr i64 %t7339 to ptr
  %t7341 = getelementptr i64, ptr %t7340, i64 3
  %t7342 = load i64, ptr %t7341
  %t7343 = call i64 @rt_string_ref(i64 %t7342, i64 %a0)
  %t7344 = load i64, ptr @"scheme.base:char=?"
  call void @rt_check_callable(i64 %t7344)
  %t7345 = and i64 %t7344, -8
  %t7346 = inttoptr i64 %t7345 to ptr
  %t7347 = load i64, ptr %t7346
  %t7348 = inttoptr i64 %t7347 to ptr
  %t7349 = call fastcc i64%t7348(i64 %t7344, i64 2, i64 %t7343, i64 2569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7350 = icmp ne i64 %t7349, 1
  br i1 %t7350, label %then1736, label %else1737
then1736:
  %t7351 = or i64 %a0, 8
  %t7352 = and i64 %t7351, 7
  %t7353 = icmp eq i64 %t7352, 0
  br i1 %t7353, label %fixfast1738, label %fixslow1739
fixfast1738:
  %t7354 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7355 = extractvalue {i64, i1} %t7354, 0
  %t7356 = extractvalue {i64, i1} %t7354, 1
  br i1 %t7356, label %fixslow1739, label %fixmerge1740
fixslow1739:
  %t7357 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1740
fixmerge1740:
  %t7358 = phi i64 [ %t7355, %fixfast1738 ], [ %t7357, %fixslow1739 ]
  %t7359 = or i64 %a1, 8
  %t7360 = and i64 %t7359, 7
  %t7361 = icmp eq i64 %t7360, 0
  br i1 %t7361, label %fixfast1741, label %fixslow1742
fixfast1741:
  %t7362 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t7363 = extractvalue {i64, i1} %t7362, 0
  %t7364 = extractvalue {i64, i1} %t7362, 1
  br i1 %t7364, label %fixslow1742, label %fixmerge1743
fixslow1742:
  %t7365 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge1743
fixmerge1743:
  %t7366 = phi i64 [ %t7363, %fixfast1741 ], [ %t7365, %fixslow1742 ]
  %t7367 = or i64 %a0, 8
  %t7368 = and i64 %t7367, 7
  %t7369 = icmp eq i64 %t7368, 0
  br i1 %t7369, label %fixfast1744, label %fixslow1745
fixfast1744:
  %t7370 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7371 = extractvalue {i64, i1} %t7370, 0
  %t7372 = extractvalue {i64, i1} %t7370, 1
  br i1 %t7372, label %fixslow1745, label %fixmerge1746
fixslow1745:
  %t7373 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1746
fixmerge1746:
  %t7374 = phi i64 [ %t7371, %fixfast1744 ], [ %t7373, %fixslow1745 ]
  %t7375 = musttail call fastcc i64 @"scheme.base:code_1263"(i64 %self, i64 3, i64 %t7358, i64 %t7366, i64 %t7374, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7375
else1737:
  %t7376 = or i64 %a0, 8
  %t7377 = and i64 %t7376, 7
  %t7378 = icmp eq i64 %t7377, 0
  br i1 %t7378, label %fixfast1747, label %fixslow1748
fixfast1747:
  %t7379 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7380 = extractvalue {i64, i1} %t7379, 0
  %t7381 = extractvalue {i64, i1} %t7379, 1
  br i1 %t7381, label %fixslow1748, label %fixmerge1749
fixslow1748:
  %t7382 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1749
fixmerge1749:
  %t7383 = phi i64 [ %t7380, %fixfast1747 ], [ %t7382, %fixslow1748 ]
  %t7384 = musttail call fastcc i64 @"scheme.base:code_1263"(i64 %self, i64 3, i64 %t7383, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7384
}

define fastcc i64 @"scheme.base:code:rd-report"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7385 = icmp eq i64 %argc, 4
  br i1 %t7385, label %argok1751, label %arityerr1750
arityerr1750:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.469)
  unreachable
argok1751:
  %t7386 = call i64 @rt_car(i64 %a2)
  %t7387 = call i64 @rt_cdr(i64 %a2)
  %t7388 = load i64, ptr @"emit.internal:rd-fail-pos"
  %t7389 = call fastcc i64 @"emit.internal:code:rd-fail-pos"(i64 %t7388, i64 1, i64 %t7387, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7390 = load i64, ptr @.sym.slot.471
  %t7391 = icmp eq i64 %t7390, 0
  br i1 %t7391, label %intern1752, label %interned1753
intern1752:
  %t7392 = call i64 @rt_intern(ptr @.str.sym.470)
  store i64 %t7392, ptr @.sym.slot.471
  br label %interned1753
interned1753:
  %t7393 = phi i64 [ %t7390, %argok1751 ], [ %t7392, %intern1752 ]
  %t7394 = call i64 @rt_eq_p(i64 %t7386, i64 %t7393)
  %t7395 = icmp ne i64 %t7394, 1
  br i1 %t7395, label %then1754, label %else1755
then1754:
  %t7396 = ptrtoint ptr @.str.obj.473 to i64
  %t7397 = or i64 %t7396, 7
  %t7398 = ptrtoint ptr @.str.obj.475 to i64
  %t7399 = or i64 %t7398, 7
  %t7400 = call i64 @rt_cons(i64 %t7397, i64 %t7399)
  br label %merge1756
else1755:
  %t7401 = load i64, ptr @.sym.slot.477
  %t7402 = icmp eq i64 %t7401, 0
  br i1 %t7402, label %intern1757, label %interned1758
intern1757:
  %t7403 = call i64 @rt_intern(ptr @.str.sym.476)
  store i64 %t7403, ptr @.sym.slot.477
  br label %interned1758
interned1758:
  %t7404 = phi i64 [ %t7401, %else1755 ], [ %t7403, %intern1757 ]
  %t7405 = call i64 @rt_eq_p(i64 %t7386, i64 %t7404)
  %t7406 = icmp ne i64 %t7405, 1
  br i1 %t7406, label %then1759, label %else1760
then1759:
  %t7407 = ptrtoint ptr @.str.obj.479 to i64
  %t7408 = or i64 %t7407, 7
  %t7409 = ptrtoint ptr @.str.obj.475 to i64
  %t7410 = or i64 %t7409, 7
  %t7411 = call i64 @rt_cons(i64 %t7408, i64 %t7410)
  br label %merge1761
else1760:
  %t7412 = load i64, ptr @.sym.slot.481
  %t7413 = icmp eq i64 %t7412, 0
  br i1 %t7413, label %intern1762, label %interned1763
intern1762:
  %t7414 = call i64 @rt_intern(ptr @.str.sym.480)
  store i64 %t7414, ptr @.sym.slot.481
  br label %interned1763
interned1763:
  %t7415 = phi i64 [ %t7412, %else1760 ], [ %t7414, %intern1762 ]
  %t7416 = call i64 @rt_eq_p(i64 %t7386, i64 %t7415)
  %t7417 = icmp ne i64 %t7416, 1
  br i1 %t7417, label %then1764, label %else1765
then1764:
  %t7418 = ptrtoint ptr @.str.obj.483 to i64
  %t7419 = or i64 %t7418, 7
  %t7420 = call i64 @rt_string_ref(i64 %a0, i64 %t7389)
  %t7421 = call i64 @rt_char_to_integer(i64 %t7420)
  %t7422 = or i64 %t7421, 728
  %t7423 = and i64 %t7422, 7
  %t7424 = icmp eq i64 %t7423, 0
  br i1 %t7424, label %fixfast1767, label %fixslow1768
fixfast1767:
  %t7425 = icmp eq i64 %t7421, 728
  %t7426 = select i1 %t7425, i64 257, i64 1
  br label %fixmerge1769
fixslow1768:
  %t7427 = call i64 @rt_num_eq(i64 %t7421, i64 728)
  br label %fixmerge1769
fixmerge1769:
  %t7428 = phi i64 [ %t7426, %fixfast1767 ], [ %t7427, %fixslow1768 ]
  %t7429 = icmp ne i64 %t7428, 1
  br i1 %t7429, label %then1770, label %else1771
then1770:
  %t7430 = ptrtoint ptr @.str.obj.485 to i64
  %t7431 = or i64 %t7430, 7
  br label %merge1772
else1771:
  %t7432 = or i64 %t7421, 280
  %t7433 = and i64 %t7432, 7
  %t7434 = icmp eq i64 %t7433, 0
  br i1 %t7434, label %fixfast1773, label %fixslow1774
fixfast1773:
  %t7435 = icmp eq i64 %t7421, 280
  %t7436 = select i1 %t7435, i64 257, i64 1
  br label %fixmerge1775
fixslow1774:
  %t7437 = call i64 @rt_num_eq(i64 %t7421, i64 280)
  br label %fixmerge1775
fixmerge1775:
  %t7438 = phi i64 [ %t7436, %fixfast1773 ], [ %t7437, %fixslow1774 ]
  %t7439 = icmp ne i64 %t7438, 1
  br i1 %t7439, label %then1776, label %else1777
then1776:
  %t7440 = or i64 %t7389, 8
  %t7441 = and i64 %t7440, 7
  %t7442 = icmp eq i64 %t7441, 0
  br i1 %t7442, label %fixfast1779, label %fixslow1780
fixfast1779:
  %t7443 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7389, i64 8)
  %t7444 = extractvalue {i64, i1} %t7443, 0
  %t7445 = extractvalue {i64, i1} %t7443, 1
  br i1 %t7445, label %fixslow1780, label %fixmerge1781
fixslow1780:
  %t7446 = call i64 @rt_add(i64 %t7389, i64 8)
  br label %fixmerge1781
fixmerge1781:
  %t7447 = phi i64 [ %t7444, %fixfast1779 ], [ %t7446, %fixslow1780 ]
  %t7448 = or i64 %t7447, %a1
  %t7449 = and i64 %t7448, 7
  %t7450 = icmp eq i64 %t7449, 0
  br i1 %t7450, label %fixfast1782, label %fixslow1783
fixfast1782:
  %t7451 = icmp slt i64 %t7447, %a1
  %t7452 = select i1 %t7451, i64 257, i64 1
  br label %fixmerge1784
fixslow1783:
  %t7453 = call i64 @rt_lt(i64 %t7447, i64 %a1)
  br label %fixmerge1784
fixmerge1784:
  %t7454 = phi i64 [ %t7452, %fixfast1782 ], [ %t7453, %fixslow1783 ]
  %t7455 = icmp ne i64 %t7454, 1
  br i1 %t7455, label %then1785, label %else1786
then1785:
  %t7456 = or i64 %t7389, 8
  %t7457 = and i64 %t7456, 7
  %t7458 = icmp eq i64 %t7457, 0
  br i1 %t7458, label %fixfast1788, label %fixslow1789
fixfast1788:
  %t7459 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7389, i64 8)
  %t7460 = extractvalue {i64, i1} %t7459, 0
  %t7461 = extractvalue {i64, i1} %t7459, 1
  br i1 %t7461, label %fixslow1789, label %fixmerge1790
fixslow1789:
  %t7462 = call i64 @rt_add(i64 %t7389, i64 8)
  br label %fixmerge1790
fixmerge1790:
  %t7463 = phi i64 [ %t7460, %fixfast1788 ], [ %t7462, %fixslow1789 ]
  %t7464 = call i64 @rt_string_ref(i64 %a0, i64 %t7463)
  %t7465 = call i64 @rt_char_to_integer(i64 %t7464)
  %t7466 = or i64 %t7465, 936
  %t7467 = and i64 %t7466, 7
  %t7468 = icmp eq i64 %t7467, 0
  br i1 %t7468, label %fixfast1791, label %fixslow1792
fixfast1791:
  %t7469 = icmp eq i64 %t7465, 936
  %t7470 = select i1 %t7469, i64 257, i64 1
  br label %fixmerge1793
fixslow1792:
  %t7471 = call i64 @rt_num_eq(i64 %t7465, i64 936)
  br label %fixmerge1793
fixmerge1793:
  %t7472 = phi i64 [ %t7470, %fixfast1791 ], [ %t7471, %fixslow1792 ]
  br label %merge1787
else1786:
  br label %merge1787
merge1787:
  %t7473 = phi i64 [ %t7472, %fixmerge1793 ], [ 1, %else1786 ]
  br label %merge1778
else1777:
  br label %merge1778
merge1778:
  %t7474 = phi i64 [ %t7473, %merge1787 ], [ 1, %else1777 ]
  %t7475 = icmp ne i64 %t7474, 1
  br i1 %t7475, label %then1794, label %else1795
then1794:
  %t7476 = ptrtoint ptr @.str.obj.487 to i64
  %t7477 = or i64 %t7476, 7
  br label %merge1796
else1795:
  %t7478 = or i64 %t7421, 280
  %t7479 = and i64 %t7478, 7
  %t7480 = icmp eq i64 %t7479, 0
  br i1 %t7480, label %fixfast1797, label %fixslow1798
fixfast1797:
  %t7481 = icmp eq i64 %t7421, 280
  %t7482 = select i1 %t7481, i64 257, i64 1
  br label %fixmerge1799
fixslow1798:
  %t7483 = call i64 @rt_num_eq(i64 %t7421, i64 280)
  br label %fixmerge1799
fixmerge1799:
  %t7484 = phi i64 [ %t7482, %fixfast1797 ], [ %t7483, %fixslow1798 ]
  %t7485 = icmp ne i64 %t7484, 1
  br i1 %t7485, label %then1800, label %else1801
then1800:
  %t7486 = ptrtoint ptr @.str.obj.489 to i64
  %t7487 = or i64 %t7486, 7
  br label %merge1802
else1801:
  %t7488 = ptrtoint ptr @.str.obj.491 to i64
  %t7489 = or i64 %t7488, 7
  br label %merge1802
merge1802:
  %t7490 = phi i64 [ %t7487, %then1800 ], [ %t7489, %else1801 ]
  br label %merge1796
merge1796:
  %t7491 = phi i64 [ %t7477, %then1794 ], [ %t7490, %merge1802 ]
  br label %merge1772
merge1772:
  %t7492 = phi i64 [ %t7431, %then1770 ], [ %t7491, %merge1796 ]
  %t7493 = call i64 @rt_string_append(i64 %t7419, i64 %t7492)
  %t7494 = ptrtoint ptr @.str.obj.475 to i64
  %t7495 = or i64 %t7494, 7
  %t7496 = call i64 @rt_cons(i64 %t7493, i64 %t7495)
  br label %merge1766
else1765:
  %t7497 = load i64, ptr @.sym.slot.493
  %t7498 = icmp eq i64 %t7497, 0
  br i1 %t7498, label %intern1803, label %interned1804
intern1803:
  %t7499 = call i64 @rt_intern(ptr @.str.sym.492)
  store i64 %t7499, ptr @.sym.slot.493
  br label %interned1804
interned1804:
  %t7500 = phi i64 [ %t7497, %else1765 ], [ %t7499, %intern1803 ]
  %t7501 = call i64 @rt_eq_p(i64 %t7386, i64 %t7500)
  %t7502 = icmp ne i64 %t7501, 1
  br i1 %t7502, label %then1805, label %else1806
then1805:
  %t7503 = ptrtoint ptr @.str.obj.495 to i64
  %t7504 = or i64 %t7503, 7
  %t7505 = ptrtoint ptr @.str.obj.475 to i64
  %t7506 = or i64 %t7505, 7
  %t7507 = call i64 @rt_cons(i64 %t7504, i64 %t7506)
  br label %merge1807
else1806:
  %t7508 = load i64, ptr @.sym.slot.497
  %t7509 = icmp eq i64 %t7508, 0
  br i1 %t7509, label %intern1808, label %interned1809
intern1808:
  %t7510 = call i64 @rt_intern(ptr @.str.sym.496)
  store i64 %t7510, ptr @.sym.slot.497
  br label %interned1809
interned1809:
  %t7511 = phi i64 [ %t7508, %else1806 ], [ %t7510, %intern1808 ]
  %t7512 = call i64 @rt_eq_p(i64 %t7386, i64 %t7511)
  %t7513 = icmp ne i64 %t7512, 1
  br i1 %t7513, label %then1810, label %else1811
then1810:
  %t7514 = ptrtoint ptr @.str.obj.499 to i64
  %t7515 = or i64 %t7514, 7
  %t7516 = call i64 @rt_cons(i64 %t7515, i64 1)
  br label %merge1812
else1811:
  %t7517 = load i64, ptr @.sym.slot.501
  %t7518 = icmp eq i64 %t7517, 0
  br i1 %t7518, label %intern1813, label %interned1814
intern1813:
  %t7519 = call i64 @rt_intern(ptr @.str.sym.500)
  store i64 %t7519, ptr @.sym.slot.501
  br label %interned1814
interned1814:
  %t7520 = phi i64 [ %t7517, %else1811 ], [ %t7519, %intern1813 ]
  %t7521 = call i64 @rt_eq_p(i64 %t7386, i64 %t7520)
  %t7522 = icmp ne i64 %t7521, 1
  br i1 %t7522, label %then1815, label %else1816
then1815:
  %t7523 = ptrtoint ptr @.str.obj.503 to i64
  %t7524 = or i64 %t7523, 7
  %t7525 = call i64 @rt_cons(i64 %t7524, i64 1)
  br label %merge1817
else1816:
  %t7526 = load i64, ptr @.sym.slot.505
  %t7527 = icmp eq i64 %t7526, 0
  br i1 %t7527, label %intern1818, label %interned1819
intern1818:
  %t7528 = call i64 @rt_intern(ptr @.str.sym.504)
  store i64 %t7528, ptr @.sym.slot.505
  br label %interned1819
interned1819:
  %t7529 = phi i64 [ %t7526, %else1816 ], [ %t7528, %intern1818 ]
  %t7530 = call i64 @rt_eq_p(i64 %t7386, i64 %t7529)
  %t7531 = icmp ne i64 %t7530, 1
  br i1 %t7531, label %then1820, label %else1821
then1820:
  %t7532 = ptrtoint ptr @.str.obj.507 to i64
  %t7533 = or i64 %t7532, 7
  %t7534 = call i64 @rt_cons(i64 %t7533, i64 1)
  br label %merge1822
else1821:
  %t7535 = load i64, ptr @.sym.slot.509
  %t7536 = icmp eq i64 %t7535, 0
  br i1 %t7536, label %intern1823, label %interned1824
intern1823:
  %t7537 = call i64 @rt_intern(ptr @.str.sym.508)
  store i64 %t7537, ptr @.sym.slot.509
  br label %interned1824
interned1824:
  %t7538 = phi i64 [ %t7535, %else1821 ], [ %t7537, %intern1823 ]
  %t7539 = call i64 @rt_eq_p(i64 %t7386, i64 %t7538)
  %t7540 = icmp ne i64 %t7539, 1
  br i1 %t7540, label %then1825, label %else1826
then1825:
  %t7541 = ptrtoint ptr @.str.obj.511 to i64
  %t7542 = or i64 %t7541, 7
  %t7543 = call i64 @rt_cons(i64 %t7542, i64 1)
  br label %merge1827
else1826:
  %t7544 = load i64, ptr @.sym.slot.513
  %t7545 = icmp eq i64 %t7544, 0
  br i1 %t7545, label %intern1828, label %interned1829
intern1828:
  %t7546 = call i64 @rt_intern(ptr @.str.sym.512)
  store i64 %t7546, ptr @.sym.slot.513
  br label %interned1829
interned1829:
  %t7547 = phi i64 [ %t7544, %else1826 ], [ %t7546, %intern1828 ]
  %t7548 = call i64 @rt_eq_p(i64 %t7386, i64 %t7547)
  %t7549 = icmp ne i64 %t7548, 1
  br i1 %t7549, label %then1830, label %else1831
then1830:
  %t7550 = ptrtoint ptr @.str.obj.515 to i64
  %t7551 = or i64 %t7550, 7
  %t7552 = call i64 @rt_cons(i64 %t7551, i64 1)
  br label %merge1832
else1831:
  %t7553 = load i64, ptr @.sym.slot.517
  %t7554 = icmp eq i64 %t7553, 0
  br i1 %t7554, label %intern1833, label %interned1834
intern1833:
  %t7555 = call i64 @rt_intern(ptr @.str.sym.516)
  store i64 %t7555, ptr @.sym.slot.517
  br label %interned1834
interned1834:
  %t7556 = phi i64 [ %t7553, %else1831 ], [ %t7555, %intern1833 ]
  %t7557 = call i64 @rt_eq_p(i64 %t7386, i64 %t7556)
  %t7558 = icmp ne i64 %t7557, 1
  br i1 %t7558, label %then1835, label %else1836
then1835:
  %t7559 = ptrtoint ptr @.str.obj.519 to i64
  %t7560 = or i64 %t7559, 7
  %t7561 = call i64 @rt_cons(i64 %t7560, i64 1)
  br label %merge1837
else1836:
  %t7562 = load i64, ptr @.sym.slot.521
  %t7563 = icmp eq i64 %t7562, 0
  br i1 %t7563, label %intern1838, label %interned1839
intern1838:
  %t7564 = call i64 @rt_intern(ptr @.str.sym.520)
  store i64 %t7564, ptr @.sym.slot.521
  br label %interned1839
interned1839:
  %t7565 = phi i64 [ %t7562, %else1836 ], [ %t7564, %intern1838 ]
  %t7566 = call i64 @rt_eq_p(i64 %t7386, i64 %t7565)
  %t7567 = icmp ne i64 %t7566, 1
  br i1 %t7567, label %then1840, label %else1841
then1840:
  %t7568 = ptrtoint ptr @.str.obj.523 to i64
  %t7569 = or i64 %t7568, 7
  %t7570 = ptrtoint ptr @.str.obj.525 to i64
  %t7571 = or i64 %t7570, 7
  %t7572 = call i64 @rt_cons(i64 %t7569, i64 %t7571)
  br label %merge1842
else1841:
  %t7573 = load i64, ptr @.sym.slot.527
  %t7574 = icmp eq i64 %t7573, 0
  br i1 %t7574, label %intern1843, label %interned1844
intern1843:
  %t7575 = call i64 @rt_intern(ptr @.str.sym.526)
  store i64 %t7575, ptr @.sym.slot.527
  br label %interned1844
interned1844:
  %t7576 = phi i64 [ %t7573, %else1841 ], [ %t7575, %intern1843 ]
  %t7577 = call i64 @rt_eq_p(i64 %t7386, i64 %t7576)
  %t7578 = icmp ne i64 %t7577, 1
  br i1 %t7578, label %then1845, label %else1846
then1845:
  %t7579 = ptrtoint ptr @.str.obj.529 to i64
  %t7580 = or i64 %t7579, 7
  %t7581 = ptrtoint ptr @.str.obj.525 to i64
  %t7582 = or i64 %t7581, 7
  %t7583 = call i64 @rt_cons(i64 %t7580, i64 %t7582)
  br label %merge1847
else1846:
  %t7584 = load i64, ptr @.sym.slot.531
  %t7585 = icmp eq i64 %t7584, 0
  br i1 %t7585, label %intern1848, label %interned1849
intern1848:
  %t7586 = call i64 @rt_intern(ptr @.str.sym.530)
  store i64 %t7586, ptr @.sym.slot.531
  br label %interned1849
interned1849:
  %t7587 = phi i64 [ %t7584, %else1846 ], [ %t7586, %intern1848 ]
  %t7588 = call i64 @rt_eq_p(i64 %t7386, i64 %t7587)
  %t7589 = icmp ne i64 %t7588, 1
  br i1 %t7589, label %then1850, label %else1851
then1850:
  %t7590 = ptrtoint ptr @.str.obj.533 to i64
  %t7591 = or i64 %t7590, 7
  %t7592 = ptrtoint ptr @.str.obj.535 to i64
  %t7593 = or i64 %t7592, 7
  %t7594 = call i64 @rt_string_append(i64 %t7591, i64 %t7593)
  %t7595 = call i64 @rt_cons(i64 %t7594, i64 1)
  br label %merge1852
else1851:
  %t7596 = ptrtoint ptr @.str.obj.537 to i64
  %t7597 = or i64 %t7596, 7
  %t7598 = call i64 @rt_cons(i64 %t7597, i64 1)
  br label %merge1852
merge1852:
  %t7599 = phi i64 [ %t7595, %then1850 ], [ %t7598, %else1851 ]
  br label %merge1847
merge1847:
  %t7600 = phi i64 [ %t7583, %then1845 ], [ %t7599, %merge1852 ]
  br label %merge1842
merge1842:
  %t7601 = phi i64 [ %t7572, %then1840 ], [ %t7600, %merge1847 ]
  br label %merge1837
merge1837:
  %t7602 = phi i64 [ %t7561, %then1835 ], [ %t7601, %merge1842 ]
  br label %merge1832
merge1832:
  %t7603 = phi i64 [ %t7552, %then1830 ], [ %t7602, %merge1837 ]
  br label %merge1827
merge1827:
  %t7604 = phi i64 [ %t7543, %then1825 ], [ %t7603, %merge1832 ]
  br label %merge1822
merge1822:
  %t7605 = phi i64 [ %t7534, %then1820 ], [ %t7604, %merge1827 ]
  br label %merge1817
merge1817:
  %t7606 = phi i64 [ %t7525, %then1815 ], [ %t7605, %merge1822 ]
  br label %merge1812
merge1812:
  %t7607 = phi i64 [ %t7516, %then1810 ], [ %t7606, %merge1817 ]
  br label %merge1807
merge1807:
  %t7608 = phi i64 [ %t7507, %then1805 ], [ %t7607, %merge1812 ]
  br label %merge1766
merge1766:
  %t7609 = phi i64 [ %t7496, %merge1772 ], [ %t7608, %merge1807 ]
  br label %merge1761
merge1761:
  %t7610 = phi i64 [ %t7411, %then1759 ], [ %t7609, %merge1766 ]
  br label %merge1756
merge1756:
  %t7611 = phi i64 [ %t7400, %then1754 ], [ %t7610, %merge1761 ]
  %t7612 = call i64 @rt_car(i64 %t7611)
  %t7613 = call i64 @rt_cdr(i64 %t7611)
  %t7614 = icmp ne i64 %a3, 1
  br i1 %t7614, label %then1853, label %else1854
then1853:
  %t7615 = call ptr @rt_alloc_words(i64 5)
  %t7616 = ptrtoint ptr %t7615 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1263" to i64), ptr %t7615
  %t7617 = or i64 %t7616, 4
  %t7618 = getelementptr i64, ptr %t7615, i64 1
  store i64 %t7389, ptr %t7618
  %t7619 = getelementptr i64, ptr %t7615, i64 2
  store i64 %a3, ptr %t7619
  %t7620 = getelementptr i64, ptr %t7615, i64 3
  store i64 %a0, ptr %t7620
  %t7621 = getelementptr i64, ptr %t7615, i64 4
  store i64 %t7617, ptr %t7621
  %t7622 = call fastcc i64 @"scheme.base:code_1263"(i64 %t7617, i64 3, i64 0, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7623 = icmp ne i64 %t7613, 1
  br i1 %t7623, label %then1855, label %else1856
then1855:
  %t7624 = call i64 @rt_string_append(i64 %t7622, i64 %t7612)
  %t7625 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7625)
  %t7626 = and i64 %t7625, -8
  %t7627 = inttoptr i64 %t7626 to ptr
  %t7628 = load i64, ptr %t7627
  %t7629 = inttoptr i64 %t7628 to ptr
  %t7630 = musttail call fastcc i64 %t7629(i64 %t7625, i64 1, i64 %t7624, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7630
else1856:
  %t7631 = call i64 @rt_string_append(i64 %t7622, i64 %t7612)
  %t7632 = load i64, ptr @"emit.internal:rd-token-at"
  %t7633 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t7632, i64 3, i64 %a0, i64 %a1, i64 %t7389, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7634 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7634)
  %t7635 = and i64 %t7634, -8
  %t7636 = inttoptr i64 %t7635 to ptr
  %t7637 = load i64, ptr %t7636
  %t7638 = inttoptr i64 %t7637 to ptr
  %t7639 = musttail call fastcc i64 %t7638(i64 %t7634, i64 2, i64 %t7631, i64 %t7633, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7639
else1854:
  %t7640 = icmp ne i64 %t7613, 1
  br i1 %t7640, label %then1857, label %else1858
then1857:
  %t7641 = load i64, ptr @.sym.slot.206
  %t7642 = icmp eq i64 %t7641, 0
  br i1 %t7642, label %intern1859, label %interned1860
intern1859:
  %t7643 = call i64 @rt_intern(ptr @.str.sym.205)
  store i64 %t7643, ptr @.sym.slot.206
  br label %interned1860
interned1860:
  %t7644 = phi i64 [ %t7641, %then1857 ], [ %t7643, %intern1859 ]
  %t7645 = call i64 @rt_string_append(i64 %t7612, i64 %t7613)
  %t7646 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7646)
  %t7647 = and i64 %t7646, -8
  %t7648 = inttoptr i64 %t7647 to ptr
  %t7649 = load i64, ptr %t7648
  %t7650 = inttoptr i64 %t7649 to ptr
  %t7651 = musttail call fastcc i64 %t7650(i64 %t7646, i64 3, i64 %t7644, i64 %t7645, i64 %t7389, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7651
else1858:
  %t7652 = load i64, ptr @.sym.slot.206
  %t7653 = icmp eq i64 %t7652, 0
  br i1 %t7653, label %intern1861, label %interned1862
intern1861:
  %t7654 = call i64 @rt_intern(ptr @.str.sym.205)
  store i64 %t7654, ptr @.sym.slot.206
  br label %interned1862
interned1862:
  %t7655 = phi i64 [ %t7652, %else1858 ], [ %t7654, %intern1861 ]
  %t7656 = load i64, ptr @"emit.internal:rd-token-at"
  %t7657 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t7656, i64 3, i64 %a0, i64 %a1, i64 %t7389, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7658 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7658)
  %t7659 = and i64 %t7658, -8
  %t7660 = inttoptr i64 %t7659 to ptr
  %t7661 = load i64, ptr %t7660
  %t7662 = inttoptr i64 %t7661 to ptr
  %t7663 = musttail call fastcc i64 %t7662(i64 %t7658, i64 3, i64 %t7655, i64 %t7612, i64 %t7657, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7663
}

define fastcc i64 @"scheme.base:code:port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7667 = icmp eq i64 %argc, 1
  br i1 %t7667, label %argok1864, label %arityerr1863
arityerr1863:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.539)
  unreachable
argok1864:
  %t7668 = load i64, ptr @"emit.internal:%port-rtd"
  %t7669 = call fastcc i64 @"emit.internal:code:%port-rtd"(i64 %t7668, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7670 = call i64 @rt_record_of_type_p(i64 %a0, i64 %t7669)
  ret i64 %t7670
}

define fastcc i64 @"scheme.base:code:input-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7674 = icmp eq i64 %argc, 1
  br i1 %t7674, label %argok1866, label %arityerr1865
arityerr1865:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.541)
  unreachable
argok1866:
  %t7675 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t7675)
  %t7676 = and i64 %t7675, -8
  %t7677 = inttoptr i64 %t7676 to ptr
  %t7678 = load i64, ptr %t7677
  %t7679 = inttoptr i64 %t7678 to ptr
  %t7680 = call fastcc i64%t7679(i64 %t7675, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7681 = icmp ne i64 %t7680, 1
  br i1 %t7681, label %then1867, label %else1868
then1867:
  %t7682 = call i64 @rt_record_ref(i64 %a0, i64 8)
  ret i64 %t7682
else1868:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:output-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7686 = icmp eq i64 %argc, 1
  br i1 %t7686, label %argok1870, label %arityerr1869
arityerr1869:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.543)
  unreachable
argok1870:
  %t7687 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t7687)
  %t7688 = and i64 %t7687, -8
  %t7689 = inttoptr i64 %t7688 to ptr
  %t7690 = load i64, ptr %t7689
  %t7691 = inttoptr i64 %t7690 to ptr
  %t7692 = call fastcc i64%t7691(i64 %t7687, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7693 = icmp ne i64 %t7692, 1
  br i1 %t7693, label %then1871, label %else1872
then1871:
  %t7694 = call i64 @rt_record_ref(i64 %a0, i64 8)
  %t7695 = call i64 @rt_not(i64 %t7694)
  ret i64 %t7695
else1872:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:textual-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7699 = icmp eq i64 %argc, 1
  br i1 %t7699, label %argok1874, label %arityerr1873
arityerr1873:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.545)
  unreachable
argok1874:
  %t7700 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t7700)
  %t7701 = and i64 %t7700, -8
  %t7702 = inttoptr i64 %t7701 to ptr
  %t7703 = load i64, ptr %t7702
  %t7704 = inttoptr i64 %t7703 to ptr
  %t7705 = call fastcc i64%t7704(i64 %t7700, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7706 = icmp ne i64 %t7705, 1
  br i1 %t7706, label %then1875, label %else1876
then1875:
  %t7707 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t7708 = call i64 @rt_not(i64 %t7707)
  ret i64 %t7708
else1876:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:binary-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7712 = icmp eq i64 %argc, 1
  br i1 %t7712, label %argok1878, label %arityerr1877
arityerr1877:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.547)
  unreachable
argok1878:
  %t7713 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t7713)
  %t7714 = and i64 %t7713, -8
  %t7715 = inttoptr i64 %t7714 to ptr
  %t7716 = load i64, ptr %t7715
  %t7717 = inttoptr i64 %t7716 to ptr
  %t7718 = call fastcc i64%t7717(i64 %t7713, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7719 = icmp ne i64 %t7718, 1
  br i1 %t7719, label %then1879, label %else1880
then1879:
  %t7720 = call i64 @rt_record_ref(i64 %a0, i64 56)
  ret i64 %t7720
else1880:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:input-port-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7724 = icmp eq i64 %argc, 1
  br i1 %t7724, label %argok1882, label %arityerr1881
arityerr1881:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.549)
  unreachable
argok1882:
  %t7725 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t7725)
  %t7726 = and i64 %t7725, -8
  %t7727 = inttoptr i64 %t7726 to ptr
  %t7728 = load i64, ptr %t7727
  %t7729 = inttoptr i64 %t7728 to ptr
  %t7730 = call fastcc i64%t7729(i64 %t7725, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7731 = icmp ne i64 %t7730, 1
  br i1 %t7731, label %then1883, label %else1884
then1883:
  %t7732 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t7733 = call i64 @rt_not(i64 %t7732)
  ret i64 %t7733
else1884:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:output-port-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7737 = icmp eq i64 %argc, 1
  br i1 %t7737, label %argok1886, label %arityerr1885
arityerr1885:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.551)
  unreachable
argok1886:
  %t7738 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t7738)
  %t7739 = and i64 %t7738, -8
  %t7740 = inttoptr i64 %t7739 to ptr
  %t7741 = load i64, ptr %t7740
  %t7742 = inttoptr i64 %t7741 to ptr
  %t7743 = call fastcc i64%t7742(i64 %t7738, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7744 = icmp ne i64 %t7743, 1
  br i1 %t7744, label %then1887, label %else1888
then1887:
  %t7745 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t7746 = call i64 @rt_not(i64 %t7745)
  ret i64 %t7746
else1888:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:%check-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7750 = icmp eq i64 %argc, 2
  br i1 %t7750, label %argok1890, label %arityerr1889
arityerr1889:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.553)
  unreachable
argok1890:
  %t7751 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t7751)
  %t7752 = and i64 %t7751, -8
  %t7753 = inttoptr i64 %t7752 to ptr
  %t7754 = load i64, ptr %t7753
  %t7755 = inttoptr i64 %t7754 to ptr
  %t7756 = call fastcc i64%t7755(i64 %t7751, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7757 = call i64 @rt_not(i64 %t7756)
  %t7758 = icmp ne i64 %t7757, 1
  br i1 %t7758, label %then1891, label %else1892
then1891:
  %t7759 = ptrtoint ptr @.str.obj.555 to i64
  %t7760 = or i64 %t7759, 7
  %t7761 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7761)
  %t7762 = and i64 %t7761, -8
  %t7763 = inttoptr i64 %t7762 to ptr
  %t7764 = load i64, ptr %t7763
  %t7765 = inttoptr i64 %t7764 to ptr
  %t7766 = musttail call fastcc i64 %t7765(i64 %t7761, i64 3, i64 %a1, i64 %t7760, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7766
else1892:
  %t7767 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t7768 = icmp ne i64 %t7767, 1
  br i1 %t7768, label %then1893, label %else1894
then1893:
  %t7769 = ptrtoint ptr @.str.obj.557 to i64
  %t7770 = or i64 %t7769, 7
  %t7771 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7771)
  %t7772 = and i64 %t7771, -8
  %t7773 = inttoptr i64 %t7772 to ptr
  %t7774 = load i64, ptr %t7773
  %t7775 = inttoptr i64 %t7774 to ptr
  %t7776 = musttail call fastcc i64 %t7775(i64 %t7771, i64 3, i64 %a1, i64 %t7770, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7776
else1894:
  %t7777 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t7778 = icmp ne i64 %t7777, 1
  br i1 %t7778, label %then1895, label %else1896
then1895:
  %t7779 = ptrtoint ptr @.str.obj.559 to i64
  %t7780 = or i64 %t7779, 7
  %t7781 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7781)
  %t7782 = and i64 %t7781, -8
  %t7783 = inttoptr i64 %t7782 to ptr
  %t7784 = load i64, ptr %t7783
  %t7785 = inttoptr i64 %t7784 to ptr
  %t7786 = musttail call fastcc i64 %t7785(i64 %t7781, i64 3, i64 %a1, i64 %t7780, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7786
else1896:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:%input-port-arg1"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7790 = icmp eq i64 %argc, 3
  br i1 %t7790, label %argok1898, label %arityerr1897
arityerr1897:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.561)
  unreachable
argok1898:
  %t7791 = call i64 @rt_null_p(i64 %a1)
  %t7792 = icmp ne i64 %t7791, 1
  br i1 %t7792, label %then1899, label %else1900
then1899:
  %t7793 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t7793)
  %t7794 = and i64 %t7793, -8
  %t7795 = inttoptr i64 %t7794 to ptr
  %t7796 = load i64, ptr %t7795
  %t7797 = inttoptr i64 %t7796 to ptr
  %t7798 = musttail call fastcc i64 %t7797(i64 %t7793, i64 2, i64 %a0, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7798
else1900:
  %t7799 = ptrtoint ptr @.str.obj.563 to i64
  %t7800 = or i64 %t7799, 7
  %t7801 = call i64 @rt_cons(i64 %a0, i64 %a1)
  %t7802 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7802)
  %t7803 = and i64 %t7802, -8
  %t7804 = inttoptr i64 %t7803 to ptr
  %t7805 = load i64, ptr %t7804
  %t7806 = inttoptr i64 %t7805 to ptr
  %t7807 = musttail call fastcc i64 %t7806(i64 %t7802, i64 3, i64 %a2, i64 %t7800, i64 %t7801, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7807
}

define fastcc i64 @"scheme.base:code:%check-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7811 = icmp eq i64 %argc, 2
  br i1 %t7811, label %argok1902, label %arityerr1901
arityerr1901:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.565)
  unreachable
argok1902:
  %t7812 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t7812)
  %t7813 = and i64 %t7812, -8
  %t7814 = inttoptr i64 %t7813 to ptr
  %t7815 = load i64, ptr %t7814
  %t7816 = inttoptr i64 %t7815 to ptr
  %t7817 = call fastcc i64%t7816(i64 %t7812, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7818 = call i64 @rt_not(i64 %t7817)
  %t7819 = icmp ne i64 %t7818, 1
  br i1 %t7819, label %then1903, label %else1904
then1903:
  %t7820 = ptrtoint ptr @.str.obj.567 to i64
  %t7821 = or i64 %t7820, 7
  %t7822 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7822)
  %t7823 = and i64 %t7822, -8
  %t7824 = inttoptr i64 %t7823 to ptr
  %t7825 = load i64, ptr %t7824
  %t7826 = inttoptr i64 %t7825 to ptr
  %t7827 = musttail call fastcc i64 %t7826(i64 %t7822, i64 3, i64 %a1, i64 %t7821, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7827
else1904:
  %t7828 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t7829 = icmp ne i64 %t7828, 1
  br i1 %t7829, label %then1905, label %else1906
then1905:
  %t7830 = ptrtoint ptr @.str.obj.557 to i64
  %t7831 = or i64 %t7830, 7
  %t7832 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7832)
  %t7833 = and i64 %t7832, -8
  %t7834 = inttoptr i64 %t7833 to ptr
  %t7835 = load i64, ptr %t7834
  %t7836 = inttoptr i64 %t7835 to ptr
  %t7837 = musttail call fastcc i64 %t7836(i64 %t7832, i64 3, i64 %a1, i64 %t7831, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7837
else1906:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:open-input-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7841 = icmp eq i64 %argc, 1
  br i1 %t7841, label %argok1908, label %arityerr1907
arityerr1907:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.569)
  unreachable
argok1908:
  %t7842 = load i64, ptr @"emit.internal:%make-port"
  %t7843 = musttail call fastcc i64 @"emit.internal:code:%make-port"(i64 %t7842, i64 6, i64 1, i64 257, i64 %a0, i64 0, i64 257, i64 1, i64 0, i64 0, ptr null)
  ret i64 %t7843
}

define fastcc i64 @"scheme.base:code:%port-at-eof?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7847 = icmp eq i64 %argc, 1
  br i1 %t7847, label %argok1910, label %arityerr1909
arityerr1909:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.571)
  unreachable
argok1910:
  %t7848 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t7849 = load i64, ptr @"emit.internal:%port-buf"
  %t7850 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7849, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7851 = call i64 @rt_string_length(i64 %t7850)
  %t7852 = or i64 %t7851, %t7848
  %t7853 = and i64 %t7852, 7
  %t7854 = icmp eq i64 %t7853, 0
  br i1 %t7854, label %fixfast1911, label %fixslow1912
fixfast1911:
  %t7855 = icmp slt i64 %t7851, %t7848
  %t7856 = select i1 %t7855, i64 257, i64 1
  br label %fixmerge1913
fixslow1912:
  %t7857 = call i64 @rt_lt(i64 %t7851, i64 %t7848)
  br label %fixmerge1913
fixmerge1913:
  %t7858 = phi i64 [ %t7856, %fixfast1911 ], [ %t7857, %fixslow1912 ]
  %t7859 = icmp ne i64 %t7858, 1
  br i1 %t7859, label %then1914, label %else1915
then1914:
  ret i64 257
else1915:
  %t7860 = or i64 %t7848, %t7851
  %t7861 = and i64 %t7860, 7
  %t7862 = icmp eq i64 %t7861, 0
  br i1 %t7862, label %fixfast1916, label %fixslow1917
fixfast1916:
  %t7863 = icmp eq i64 %t7848, %t7851
  %t7864 = select i1 %t7863, i64 257, i64 1
  br label %fixmerge1918
fixslow1917:
  %t7865 = call i64 @rt_num_eq(i64 %t7848, i64 %t7851)
  br label %fixmerge1918
fixmerge1918:
  %t7866 = phi i64 [ %t7864, %fixfast1916 ], [ %t7865, %fixslow1917 ]
  ret i64 %t7866
}

define fastcc i64 @"scheme.base:code:read-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t7870 = icmp sge i64 %argc, 0
  br i1 %t7870, label %argok1920, label %arityerr1919
arityerr1919:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.573)
  unreachable
argok1920:
  %t7871 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t7871
  %t7872 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t7872
  %t7873 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t7873
  %t7874 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t7874
  %t7875 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t7875
  %t7876 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t7876
  %t7877 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t7877
  %t7878 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t7878
  %t7879 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t7880 = call i64 @rt_null_p(i64 %t7879)
  %t7881 = icmp ne i64 %t7880, 1
  br i1 %t7881, label %then1921, label %else1922
then1921:
  %t7882 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t7882)
  %t7883 = and i64 %t7882, -8
  %t7884 = inttoptr i64 %t7883 to ptr
  %t7885 = load i64, ptr %t7884
  %t7886 = inttoptr i64 %t7885 to ptr
  %t7887 = call fastcc i64%t7886(i64 %t7882, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7888 = load i64, ptr @.sym.slot.575
  %t7889 = icmp eq i64 %t7888, 0
  br i1 %t7889, label %intern1924, label %interned1925
intern1924:
  %t7890 = call i64 @rt_intern(ptr @.str.sym.574)
  store i64 %t7890, ptr @.sym.slot.575
  br label %interned1925
interned1925:
  %t7891 = phi i64 [ %t7888, %then1921 ], [ %t7890, %intern1924 ]
  %t7892 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t7892)
  %t7893 = and i64 %t7892, -8
  %t7894 = inttoptr i64 %t7893 to ptr
  %t7895 = load i64, ptr %t7894
  %t7896 = inttoptr i64 %t7895 to ptr
  %t7897 = call fastcc i64%t7896(i64 %t7892, i64 2, i64 %t7887, i64 %t7891, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1923
else1922:
  %t7898 = call i64 @rt_car(i64 %t7879)
  %t7899 = call i64 @rt_cdr(i64 %t7879)
  %t7900 = load i64, ptr @.sym.slot.575
  %t7901 = icmp eq i64 %t7900, 0
  br i1 %t7901, label %intern1926, label %interned1927
intern1926:
  %t7902 = call i64 @rt_intern(ptr @.str.sym.574)
  store i64 %t7902, ptr @.sym.slot.575
  br label %interned1927
interned1927:
  %t7903 = phi i64 [ %t7900, %else1922 ], [ %t7902, %intern1926 ]
  %t7904 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t7904)
  %t7905 = and i64 %t7904, -8
  %t7906 = inttoptr i64 %t7905 to ptr
  %t7907 = load i64, ptr %t7906
  %t7908 = inttoptr i64 %t7907 to ptr
  %t7909 = call fastcc i64%t7908(i64 %t7904, i64 3, i64 %t7898, i64 %t7899, i64 %t7903, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1923
merge1923:
  %t7910 = phi i64 [ %t7897, %interned1925 ], [ %t7909, %interned1927 ]
  %t7911 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7911)
  %t7912 = and i64 %t7911, -8
  %t7913 = inttoptr i64 %t7912 to ptr
  %t7914 = load i64, ptr %t7913
  %t7915 = inttoptr i64 %t7914 to ptr
  %t7916 = call fastcc i64%t7915(i64 %t7911, i64 1, i64 %t7910, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7917 = icmp ne i64 %t7916, 1
  br i1 %t7917, label %then1928, label %else1929
then1928:
  %t7918 = call i64 @rt_eof_object()
  ret i64 %t7918
else1929:
  %t7919 = call i64 @rt_record_ref(i64 %t7910, i64 24)
  %t7920 = or i64 %t7919, 8
  %t7921 = and i64 %t7920, 7
  %t7922 = icmp eq i64 %t7921, 0
  br i1 %t7922, label %fixfast1930, label %fixslow1931
fixfast1930:
  %t7923 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7919, i64 8)
  %t7924 = extractvalue {i64, i1} %t7923, 0
  %t7925 = extractvalue {i64, i1} %t7923, 1
  br i1 %t7925, label %fixslow1931, label %fixmerge1932
fixslow1931:
  %t7926 = call i64 @rt_add(i64 %t7919, i64 8)
  br label %fixmerge1932
fixmerge1932:
  %t7927 = phi i64 [ %t7924, %fixfast1930 ], [ %t7926, %fixslow1931 ]
  %t7928 = call i64 @rt_record_set(i64 %t7910, i64 24, i64 %t7927)
  %t7929 = load i64, ptr @"emit.internal:%port-buf"
  %t7930 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7929, i64 1, i64 %t7910, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7931 = call i64 @rt_string_ref(i64 %t7930, i64 %t7919)
  ret i64 %t7931
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7932 = call i64 @rt_null_p(i64 2)
  %t7933 = icmp ne i64 %t7932, 1
  br i1 %t7933, label %then1933, label %else1934
then1933:
  %t7934 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t7934)
  %t7935 = and i64 %t7934, -8
  %t7936 = inttoptr i64 %t7935 to ptr
  %t7937 = load i64, ptr %t7936
  %t7938 = inttoptr i64 %t7937 to ptr
  %t7939 = call fastcc i64%t7938(i64 %t7934, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7940 = load i64, ptr @.sym.slot.575
  %t7941 = icmp eq i64 %t7940, 0
  br i1 %t7941, label %intern1936, label %interned1937
intern1936:
  %t7942 = call i64 @rt_intern(ptr @.str.sym.574)
  store i64 %t7942, ptr @.sym.slot.575
  br label %interned1937
interned1937:
  %t7943 = phi i64 [ %t7940, %then1933 ], [ %t7942, %intern1936 ]
  %t7944 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t7944)
  %t7945 = and i64 %t7944, -8
  %t7946 = inttoptr i64 %t7945 to ptr
  %t7947 = load i64, ptr %t7946
  %t7948 = inttoptr i64 %t7947 to ptr
  %t7949 = call fastcc i64%t7948(i64 %t7944, i64 2, i64 %t7939, i64 %t7943, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1935
else1934:
  %t7950 = call i64 @rt_car(i64 2)
  %t7951 = call i64 @rt_cdr(i64 2)
  %t7952 = load i64, ptr @.sym.slot.575
  %t7953 = icmp eq i64 %t7952, 0
  br i1 %t7953, label %intern1938, label %interned1939
intern1938:
  %t7954 = call i64 @rt_intern(ptr @.str.sym.574)
  store i64 %t7954, ptr @.sym.slot.575
  br label %interned1939
interned1939:
  %t7955 = phi i64 [ %t7952, %else1934 ], [ %t7954, %intern1938 ]
  %t7956 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t7956)
  %t7957 = and i64 %t7956, -8
  %t7958 = inttoptr i64 %t7957 to ptr
  %t7959 = load i64, ptr %t7958
  %t7960 = inttoptr i64 %t7959 to ptr
  %t7961 = call fastcc i64%t7960(i64 %t7956, i64 3, i64 %t7950, i64 %t7951, i64 %t7955, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1935
merge1935:
  %t7962 = phi i64 [ %t7949, %interned1937 ], [ %t7961, %interned1939 ]
  %t7963 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7963)
  %t7964 = and i64 %t7963, -8
  %t7965 = inttoptr i64 %t7964 to ptr
  %t7966 = load i64, ptr %t7965
  %t7967 = inttoptr i64 %t7966 to ptr
  %t7968 = call fastcc i64%t7967(i64 %t7963, i64 1, i64 %t7962, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7969 = icmp ne i64 %t7968, 1
  br i1 %t7969, label %then1940, label %else1941
then1940:
  %t7970 = call i64 @rt_eof_object()
  ret i64 %t7970
else1941:
  %t7971 = call i64 @rt_record_ref(i64 %t7962, i64 24)
  %t7972 = or i64 %t7971, 8
  %t7973 = and i64 %t7972, 7
  %t7974 = icmp eq i64 %t7973, 0
  br i1 %t7974, label %fixfast1942, label %fixslow1943
fixfast1942:
  %t7975 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7971, i64 8)
  %t7976 = extractvalue {i64, i1} %t7975, 0
  %t7977 = extractvalue {i64, i1} %t7975, 1
  br i1 %t7977, label %fixslow1943, label %fixmerge1944
fixslow1943:
  %t7978 = call i64 @rt_add(i64 %t7971, i64 8)
  br label %fixmerge1944
fixmerge1944:
  %t7979 = phi i64 [ %t7976, %fixfast1942 ], [ %t7978, %fixslow1943 ]
  %t7980 = call i64 @rt_record_set(i64 %t7962, i64 24, i64 %t7979)
  %t7981 = load i64, ptr @"emit.internal:%port-buf"
  %t7982 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7981, i64 1, i64 %t7962, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7983 = call i64 @rt_string_ref(i64 %t7982, i64 %t7971)
  ret i64 %t7983
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cread-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7984 = icmp ne i64 1, 1
  br i1 %t7984, label %then1945, label %else1946
then1945:
  %t7985 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t7985)
  %t7986 = and i64 %t7985, -8
  %t7987 = inttoptr i64 %t7986 to ptr
  %t7988 = load i64, ptr %t7987
  %t7989 = inttoptr i64 %t7988 to ptr
  %t7990 = call fastcc i64%t7989(i64 %t7985, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7991 = load i64, ptr @.sym.slot.575
  %t7992 = icmp eq i64 %t7991, 0
  br i1 %t7992, label %intern1948, label %interned1949
intern1948:
  %t7993 = call i64 @rt_intern(ptr @.str.sym.574)
  store i64 %t7993, ptr @.sym.slot.575
  br label %interned1949
interned1949:
  %t7994 = phi i64 [ %t7991, %then1945 ], [ %t7993, %intern1948 ]
  %t7995 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t7995)
  %t7996 = and i64 %t7995, -8
  %t7997 = inttoptr i64 %t7996 to ptr
  %t7998 = load i64, ptr %t7997
  %t7999 = inttoptr i64 %t7998 to ptr
  %t8000 = call fastcc i64%t7999(i64 %t7995, i64 2, i64 %t7990, i64 %t7994, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1947
else1946:
  %t8001 = load i64, ptr @.sym.slot.575
  %t8002 = icmp eq i64 %t8001, 0
  br i1 %t8002, label %intern1950, label %interned1951
intern1950:
  %t8003 = call i64 @rt_intern(ptr @.str.sym.574)
  store i64 %t8003, ptr @.sym.slot.575
  br label %interned1951
interned1951:
  %t8004 = phi i64 [ %t8001, %else1946 ], [ %t8003, %intern1950 ]
  %t8005 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8005)
  %t8006 = and i64 %t8005, -8
  %t8007 = inttoptr i64 %t8006 to ptr
  %t8008 = load i64, ptr %t8007
  %t8009 = inttoptr i64 %t8008 to ptr
  %t8010 = call fastcc i64%t8009(i64 %t8005, i64 3, i64 %a0, i64 2, i64 %t8004, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1947
merge1947:
  %t8011 = phi i64 [ %t8000, %interned1949 ], [ %t8010, %interned1951 ]
  %t8012 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8012)
  %t8013 = and i64 %t8012, -8
  %t8014 = inttoptr i64 %t8013 to ptr
  %t8015 = load i64, ptr %t8014
  %t8016 = inttoptr i64 %t8015 to ptr
  %t8017 = call fastcc i64%t8016(i64 %t8012, i64 1, i64 %t8011, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8018 = icmp ne i64 %t8017, 1
  br i1 %t8018, label %then1952, label %else1953
then1952:
  %t8019 = call i64 @rt_eof_object()
  ret i64 %t8019
else1953:
  %t8020 = call i64 @rt_record_ref(i64 %t8011, i64 24)
  %t8021 = or i64 %t8020, 8
  %t8022 = and i64 %t8021, 7
  %t8023 = icmp eq i64 %t8022, 0
  br i1 %t8023, label %fixfast1954, label %fixslow1955
fixfast1954:
  %t8024 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8020, i64 8)
  %t8025 = extractvalue {i64, i1} %t8024, 0
  %t8026 = extractvalue {i64, i1} %t8024, 1
  br i1 %t8026, label %fixslow1955, label %fixmerge1956
fixslow1955:
  %t8027 = call i64 @rt_add(i64 %t8020, i64 8)
  br label %fixmerge1956
fixmerge1956:
  %t8028 = phi i64 [ %t8025, %fixfast1954 ], [ %t8027, %fixslow1955 ]
  %t8029 = call i64 @rt_record_set(i64 %t8011, i64 24, i64 %t8028)
  %t8030 = load i64, ptr @"emit.internal:%port-buf"
  %t8031 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8030, i64 1, i64 %t8011, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8032 = call i64 @rt_string_ref(i64 %t8031, i64 %t8020)
  ret i64 %t8032
}

define fastcc i64 @"scheme.base:code:peek-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8036 = icmp sge i64 %argc, 0
  br i1 %t8036, label %argok1958, label %arityerr1957
arityerr1957:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.577)
  unreachable
argok1958:
  %t8037 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8037
  %t8038 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8038
  %t8039 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8039
  %t8040 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8040
  %t8041 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8041
  %t8042 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8042
  %t8043 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8043
  %t8044 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8044
  %t8045 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t8046 = call i64 @rt_null_p(i64 %t8045)
  %t8047 = icmp ne i64 %t8046, 1
  br i1 %t8047, label %then1959, label %else1960
then1959:
  %t8048 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8048)
  %t8049 = and i64 %t8048, -8
  %t8050 = inttoptr i64 %t8049 to ptr
  %t8051 = load i64, ptr %t8050
  %t8052 = inttoptr i64 %t8051 to ptr
  %t8053 = call fastcc i64%t8052(i64 %t8048, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8054 = load i64, ptr @.sym.slot.579
  %t8055 = icmp eq i64 %t8054, 0
  br i1 %t8055, label %intern1962, label %interned1963
intern1962:
  %t8056 = call i64 @rt_intern(ptr @.str.sym.578)
  store i64 %t8056, ptr @.sym.slot.579
  br label %interned1963
interned1963:
  %t8057 = phi i64 [ %t8054, %then1959 ], [ %t8056, %intern1962 ]
  %t8058 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8058)
  %t8059 = and i64 %t8058, -8
  %t8060 = inttoptr i64 %t8059 to ptr
  %t8061 = load i64, ptr %t8060
  %t8062 = inttoptr i64 %t8061 to ptr
  %t8063 = call fastcc i64%t8062(i64 %t8058, i64 2, i64 %t8053, i64 %t8057, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1961
else1960:
  %t8064 = call i64 @rt_car(i64 %t8045)
  %t8065 = call i64 @rt_cdr(i64 %t8045)
  %t8066 = load i64, ptr @.sym.slot.579
  %t8067 = icmp eq i64 %t8066, 0
  br i1 %t8067, label %intern1964, label %interned1965
intern1964:
  %t8068 = call i64 @rt_intern(ptr @.str.sym.578)
  store i64 %t8068, ptr @.sym.slot.579
  br label %interned1965
interned1965:
  %t8069 = phi i64 [ %t8066, %else1960 ], [ %t8068, %intern1964 ]
  %t8070 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8070)
  %t8071 = and i64 %t8070, -8
  %t8072 = inttoptr i64 %t8071 to ptr
  %t8073 = load i64, ptr %t8072
  %t8074 = inttoptr i64 %t8073 to ptr
  %t8075 = call fastcc i64%t8074(i64 %t8070, i64 3, i64 %t8064, i64 %t8065, i64 %t8069, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1961
merge1961:
  %t8076 = phi i64 [ %t8063, %interned1963 ], [ %t8075, %interned1965 ]
  %t8077 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8077)
  %t8078 = and i64 %t8077, -8
  %t8079 = inttoptr i64 %t8078 to ptr
  %t8080 = load i64, ptr %t8079
  %t8081 = inttoptr i64 %t8080 to ptr
  %t8082 = call fastcc i64%t8081(i64 %t8077, i64 1, i64 %t8076, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8083 = icmp ne i64 %t8082, 1
  br i1 %t8083, label %then1966, label %else1967
then1966:
  %t8084 = call i64 @rt_eof_object()
  ret i64 %t8084
else1967:
  %t8085 = load i64, ptr @"emit.internal:%port-buf"
  %t8086 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8085, i64 1, i64 %t8076, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8087 = call i64 @rt_record_ref(i64 %t8076, i64 24)
  %t8088 = call i64 @rt_string_ref(i64 %t8086, i64 %t8087)
  ret i64 %t8088
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cpeek-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8089 = call i64 @rt_null_p(i64 2)
  %t8090 = icmp ne i64 %t8089, 1
  br i1 %t8090, label %then1968, label %else1969
then1968:
  %t8091 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8091)
  %t8092 = and i64 %t8091, -8
  %t8093 = inttoptr i64 %t8092 to ptr
  %t8094 = load i64, ptr %t8093
  %t8095 = inttoptr i64 %t8094 to ptr
  %t8096 = call fastcc i64%t8095(i64 %t8091, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8097 = load i64, ptr @.sym.slot.579
  %t8098 = icmp eq i64 %t8097, 0
  br i1 %t8098, label %intern1971, label %interned1972
intern1971:
  %t8099 = call i64 @rt_intern(ptr @.str.sym.578)
  store i64 %t8099, ptr @.sym.slot.579
  br label %interned1972
interned1972:
  %t8100 = phi i64 [ %t8097, %then1968 ], [ %t8099, %intern1971 ]
  %t8101 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8101)
  %t8102 = and i64 %t8101, -8
  %t8103 = inttoptr i64 %t8102 to ptr
  %t8104 = load i64, ptr %t8103
  %t8105 = inttoptr i64 %t8104 to ptr
  %t8106 = call fastcc i64%t8105(i64 %t8101, i64 2, i64 %t8096, i64 %t8100, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1970
else1969:
  %t8107 = call i64 @rt_car(i64 2)
  %t8108 = call i64 @rt_cdr(i64 2)
  %t8109 = load i64, ptr @.sym.slot.579
  %t8110 = icmp eq i64 %t8109, 0
  br i1 %t8110, label %intern1973, label %interned1974
intern1973:
  %t8111 = call i64 @rt_intern(ptr @.str.sym.578)
  store i64 %t8111, ptr @.sym.slot.579
  br label %interned1974
interned1974:
  %t8112 = phi i64 [ %t8109, %else1969 ], [ %t8111, %intern1973 ]
  %t8113 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8113)
  %t8114 = and i64 %t8113, -8
  %t8115 = inttoptr i64 %t8114 to ptr
  %t8116 = load i64, ptr %t8115
  %t8117 = inttoptr i64 %t8116 to ptr
  %t8118 = call fastcc i64%t8117(i64 %t8113, i64 3, i64 %t8107, i64 %t8108, i64 %t8112, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1970
merge1970:
  %t8119 = phi i64 [ %t8106, %interned1972 ], [ %t8118, %interned1974 ]
  %t8120 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8120)
  %t8121 = and i64 %t8120, -8
  %t8122 = inttoptr i64 %t8121 to ptr
  %t8123 = load i64, ptr %t8122
  %t8124 = inttoptr i64 %t8123 to ptr
  %t8125 = call fastcc i64%t8124(i64 %t8120, i64 1, i64 %t8119, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8126 = icmp ne i64 %t8125, 1
  br i1 %t8126, label %then1975, label %else1976
then1975:
  %t8127 = call i64 @rt_eof_object()
  ret i64 %t8127
else1976:
  %t8128 = load i64, ptr @"emit.internal:%port-buf"
  %t8129 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8128, i64 1, i64 %t8119, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8130 = call i64 @rt_record_ref(i64 %t8119, i64 24)
  %t8131 = call i64 @rt_string_ref(i64 %t8129, i64 %t8130)
  ret i64 %t8131
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cpeek-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8132 = icmp ne i64 1, 1
  br i1 %t8132, label %then1977, label %else1978
then1977:
  %t8133 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8133)
  %t8134 = and i64 %t8133, -8
  %t8135 = inttoptr i64 %t8134 to ptr
  %t8136 = load i64, ptr %t8135
  %t8137 = inttoptr i64 %t8136 to ptr
  %t8138 = call fastcc i64%t8137(i64 %t8133, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8139 = load i64, ptr @.sym.slot.579
  %t8140 = icmp eq i64 %t8139, 0
  br i1 %t8140, label %intern1980, label %interned1981
intern1980:
  %t8141 = call i64 @rt_intern(ptr @.str.sym.578)
  store i64 %t8141, ptr @.sym.slot.579
  br label %interned1981
interned1981:
  %t8142 = phi i64 [ %t8139, %then1977 ], [ %t8141, %intern1980 ]
  %t8143 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8143)
  %t8144 = and i64 %t8143, -8
  %t8145 = inttoptr i64 %t8144 to ptr
  %t8146 = load i64, ptr %t8145
  %t8147 = inttoptr i64 %t8146 to ptr
  %t8148 = call fastcc i64%t8147(i64 %t8143, i64 2, i64 %t8138, i64 %t8142, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1979
else1978:
  %t8149 = load i64, ptr @.sym.slot.579
  %t8150 = icmp eq i64 %t8149, 0
  br i1 %t8150, label %intern1982, label %interned1983
intern1982:
  %t8151 = call i64 @rt_intern(ptr @.str.sym.578)
  store i64 %t8151, ptr @.sym.slot.579
  br label %interned1983
interned1983:
  %t8152 = phi i64 [ %t8149, %else1978 ], [ %t8151, %intern1982 ]
  %t8153 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8153)
  %t8154 = and i64 %t8153, -8
  %t8155 = inttoptr i64 %t8154 to ptr
  %t8156 = load i64, ptr %t8155
  %t8157 = inttoptr i64 %t8156 to ptr
  %t8158 = call fastcc i64%t8157(i64 %t8153, i64 3, i64 %a0, i64 2, i64 %t8152, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1979
merge1979:
  %t8159 = phi i64 [ %t8148, %interned1981 ], [ %t8158, %interned1983 ]
  %t8160 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8160)
  %t8161 = and i64 %t8160, -8
  %t8162 = inttoptr i64 %t8161 to ptr
  %t8163 = load i64, ptr %t8162
  %t8164 = inttoptr i64 %t8163 to ptr
  %t8165 = call fastcc i64%t8164(i64 %t8160, i64 1, i64 %t8159, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8166 = icmp ne i64 %t8165, 1
  br i1 %t8166, label %then1984, label %else1985
then1984:
  %t8167 = call i64 @rt_eof_object()
  ret i64 %t8167
else1985:
  %t8168 = load i64, ptr @"emit.internal:%port-buf"
  %t8169 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8168, i64 1, i64 %t8159, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8170 = call i64 @rt_record_ref(i64 %t8159, i64 24)
  %t8171 = call i64 @rt_string_ref(i64 %t8169, i64 %t8170)
  ret i64 %t8171
}

define fastcc i64 @"scheme.base:code_1313"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8175 = icmp eq i64 %argc, 1
  br i1 %t8175, label %argok1987, label %arityerr1986
arityerr1986:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.581)
  unreachable
argok1987:
  %t8176 = and i64 %self, -8
  %t8177 = inttoptr i64 %t8176 to ptr
  %t8178 = getelementptr i64, ptr %t8177, i64 1
  %t8179 = load i64, ptr %t8178
  %t8180 = or i64 %t8179, %a0
  %t8181 = and i64 %t8180, 7
  %t8182 = icmp eq i64 %t8181, 0
  br i1 %t8182, label %fixfast1988, label %fixslow1989
fixfast1988:
  %t8183 = icmp slt i64 %t8179, %a0
  %t8184 = select i1 %t8183, i64 257, i64 1
  br label %fixmerge1990
fixslow1989:
  %t8185 = call i64 @rt_lt(i64 %t8179, i64 %a0)
  br label %fixmerge1990
fixmerge1990:
  %t8186 = phi i64 [ %t8184, %fixfast1988 ], [ %t8185, %fixslow1989 ]
  %t8187 = icmp ne i64 %t8186, 1
  br i1 %t8187, label %then1991, label %else1992
then1991:
  br label %merge1993
else1992:
  %t8188 = or i64 %a0, %t8179
  %t8189 = and i64 %t8188, 7
  %t8190 = icmp eq i64 %t8189, 0
  br i1 %t8190, label %fixfast1994, label %fixslow1995
fixfast1994:
  %t8191 = icmp eq i64 %a0, %t8179
  %t8192 = select i1 %t8191, i64 257, i64 1
  br label %fixmerge1996
fixslow1995:
  %t8193 = call i64 @rt_num_eq(i64 %a0, i64 %t8179)
  br label %fixmerge1996
fixmerge1996:
  %t8194 = phi i64 [ %t8192, %fixfast1994 ], [ %t8193, %fixslow1995 ]
  br label %merge1993
merge1993:
  %t8195 = phi i64 [ 257, %then1991 ], [ %t8194, %fixmerge1996 ]
  %t8196 = icmp ne i64 %t8195, 1
  br i1 %t8196, label %then1997, label %else1998
then1997:
  %t8197 = and i64 %self, -8
  %t8198 = inttoptr i64 %t8197 to ptr
  %t8199 = getelementptr i64, ptr %t8198, i64 2
  %t8200 = load i64, ptr %t8199
  %t8201 = call i64 @rt_record_ref(i64 %t8200, i64 24)
  %t8202 = and i64 %self, -8
  %t8203 = inttoptr i64 %t8202 to ptr
  %t8204 = getelementptr i64, ptr %t8203, i64 2
  %t8205 = load i64, ptr %t8204
  %t8206 = and i64 %self, -8
  %t8207 = inttoptr i64 %t8206 to ptr
  %t8208 = getelementptr i64, ptr %t8207, i64 1
  %t8209 = load i64, ptr %t8208
  %t8210 = call i64 @rt_record_set(i64 %t8205, i64 24, i64 %t8209)
  %t8211 = and i64 %self, -8
  %t8212 = inttoptr i64 %t8211 to ptr
  %t8213 = getelementptr i64, ptr %t8212, i64 3
  %t8214 = load i64, ptr %t8213
  %t8215 = and i64 %self, -8
  %t8216 = inttoptr i64 %t8215 to ptr
  %t8217 = getelementptr i64, ptr %t8216, i64 1
  %t8218 = load i64, ptr %t8217
  %t8219 = call i64 @rt_substring(i64 %t8214, i64 %t8201, i64 %t8218)
  ret i64 %t8219
else1998:
  %t8220 = and i64 %self, -8
  %t8221 = inttoptr i64 %t8220 to ptr
  %t8222 = getelementptr i64, ptr %t8221, i64 3
  %t8223 = load i64, ptr %t8222
  %t8224 = call i64 @rt_string_ref(i64 %t8223, i64 %a0)
  %t8225 = load i64, ptr @"scheme.base:char=?"
  call void @rt_check_callable(i64 %t8225)
  %t8226 = and i64 %t8225, -8
  %t8227 = inttoptr i64 %t8226 to ptr
  %t8228 = load i64, ptr %t8227
  %t8229 = inttoptr i64 %t8228 to ptr
  %t8230 = call fastcc i64%t8229(i64 %t8225, i64 2, i64 %t8224, i64 2569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8231 = icmp ne i64 %t8230, 1
  br i1 %t8231, label %then1999, label %else2000
then1999:
  %t8232 = and i64 %self, -8
  %t8233 = inttoptr i64 %t8232 to ptr
  %t8234 = getelementptr i64, ptr %t8233, i64 2
  %t8235 = load i64, ptr %t8234
  %t8236 = call i64 @rt_record_ref(i64 %t8235, i64 24)
  %t8237 = and i64 %self, -8
  %t8238 = inttoptr i64 %t8237 to ptr
  %t8239 = getelementptr i64, ptr %t8238, i64 2
  %t8240 = load i64, ptr %t8239
  %t8241 = or i64 %a0, 8
  %t8242 = and i64 %t8241, 7
  %t8243 = icmp eq i64 %t8242, 0
  br i1 %t8243, label %fixfast2001, label %fixslow2002
fixfast2001:
  %t8244 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t8245 = extractvalue {i64, i1} %t8244, 0
  %t8246 = extractvalue {i64, i1} %t8244, 1
  br i1 %t8246, label %fixslow2002, label %fixmerge2003
fixslow2002:
  %t8247 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge2003
fixmerge2003:
  %t8248 = phi i64 [ %t8245, %fixfast2001 ], [ %t8247, %fixslow2002 ]
  %t8249 = call i64 @rt_record_set(i64 %t8240, i64 24, i64 %t8248)
  %t8250 = and i64 %self, -8
  %t8251 = inttoptr i64 %t8250 to ptr
  %t8252 = getelementptr i64, ptr %t8251, i64 3
  %t8253 = load i64, ptr %t8252
  %t8254 = call i64 @rt_substring(i64 %t8253, i64 %t8236, i64 %a0)
  ret i64 %t8254
else2000:
  %t8255 = or i64 %a0, 8
  %t8256 = and i64 %t8255, 7
  %t8257 = icmp eq i64 %t8256, 0
  br i1 %t8257, label %fixfast2004, label %fixslow2005
fixfast2004:
  %t8258 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t8259 = extractvalue {i64, i1} %t8258, 0
  %t8260 = extractvalue {i64, i1} %t8258, 1
  br i1 %t8260, label %fixslow2005, label %fixmerge2006
fixslow2005:
  %t8261 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge2006
fixmerge2006:
  %t8262 = phi i64 [ %t8259, %fixfast2004 ], [ %t8261, %fixslow2005 ]
  %t8263 = musttail call fastcc i64 @"scheme.base:code_1313"(i64 %self, i64 1, i64 %t8262, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8263
}

define fastcc i64 @"scheme.base:code:read-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8264 = icmp sge i64 %argc, 0
  br i1 %t8264, label %argok2008, label %arityerr2007
arityerr2007:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.583)
  unreachable
argok2008:
  %t8265 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8265
  %t8266 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8266
  %t8267 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8267
  %t8268 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8268
  %t8269 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8269
  %t8270 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8270
  %t8271 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8271
  %t8272 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8272
  %t8273 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t8274 = call i64 @rt_null_p(i64 %t8273)
  %t8275 = icmp ne i64 %t8274, 1
  br i1 %t8275, label %then2009, label %else2010
then2009:
  %t8276 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8276)
  %t8277 = and i64 %t8276, -8
  %t8278 = inttoptr i64 %t8277 to ptr
  %t8279 = load i64, ptr %t8278
  %t8280 = inttoptr i64 %t8279 to ptr
  %t8281 = call fastcc i64%t8280(i64 %t8276, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8282 = load i64, ptr @.sym.slot.585
  %t8283 = icmp eq i64 %t8282, 0
  br i1 %t8283, label %intern2012, label %interned2013
intern2012:
  %t8284 = call i64 @rt_intern(ptr @.str.sym.584)
  store i64 %t8284, ptr @.sym.slot.585
  br label %interned2013
interned2013:
  %t8285 = phi i64 [ %t8282, %then2009 ], [ %t8284, %intern2012 ]
  %t8286 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8286)
  %t8287 = and i64 %t8286, -8
  %t8288 = inttoptr i64 %t8287 to ptr
  %t8289 = load i64, ptr %t8288
  %t8290 = inttoptr i64 %t8289 to ptr
  %t8291 = call fastcc i64%t8290(i64 %t8286, i64 2, i64 %t8281, i64 %t8285, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2011
else2010:
  %t8292 = call i64 @rt_car(i64 %t8273)
  %t8293 = call i64 @rt_cdr(i64 %t8273)
  %t8294 = load i64, ptr @.sym.slot.585
  %t8295 = icmp eq i64 %t8294, 0
  br i1 %t8295, label %intern2014, label %interned2015
intern2014:
  %t8296 = call i64 @rt_intern(ptr @.str.sym.584)
  store i64 %t8296, ptr @.sym.slot.585
  br label %interned2015
interned2015:
  %t8297 = phi i64 [ %t8294, %else2010 ], [ %t8296, %intern2014 ]
  %t8298 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8298)
  %t8299 = and i64 %t8298, -8
  %t8300 = inttoptr i64 %t8299 to ptr
  %t8301 = load i64, ptr %t8300
  %t8302 = inttoptr i64 %t8301 to ptr
  %t8303 = call fastcc i64%t8302(i64 %t8298, i64 3, i64 %t8292, i64 %t8293, i64 %t8297, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2011
merge2011:
  %t8304 = phi i64 [ %t8291, %interned2013 ], [ %t8303, %interned2015 ]
  %t8305 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8305)
  %t8306 = and i64 %t8305, -8
  %t8307 = inttoptr i64 %t8306 to ptr
  %t8308 = load i64, ptr %t8307
  %t8309 = inttoptr i64 %t8308 to ptr
  %t8310 = call fastcc i64%t8309(i64 %t8305, i64 1, i64 %t8304, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8311 = icmp ne i64 %t8310, 1
  br i1 %t8311, label %then2016, label %else2017
then2016:
  %t8312 = call i64 @rt_eof_object()
  ret i64 %t8312
else2017:
  %t8313 = load i64, ptr @"emit.internal:%port-buf"
  %t8314 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8313, i64 1, i64 %t8304, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8315 = call i64 @rt_string_length(i64 %t8314)
  %t8316 = call ptr @rt_alloc_words(i64 5)
  %t8317 = ptrtoint ptr %t8316 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1313" to i64), ptr %t8316
  %t8318 = or i64 %t8317, 4
  %t8319 = getelementptr i64, ptr %t8316, i64 1
  store i64 %t8315, ptr %t8319
  %t8320 = getelementptr i64, ptr %t8316, i64 2
  store i64 %t8304, ptr %t8320
  %t8321 = getelementptr i64, ptr %t8316, i64 3
  store i64 %t8314, ptr %t8321
  %t8322 = getelementptr i64, ptr %t8316, i64 4
  store i64 %t8318, ptr %t8322
  %t8323 = call i64 @rt_record_ref(i64 %t8304, i64 24)
  %t8324 = musttail call fastcc i64 @"scheme.base:code_1313"(i64 %t8318, i64 1, i64 %t8323, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8324
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8325 = call i64 @rt_null_p(i64 2)
  %t8326 = icmp ne i64 %t8325, 1
  br i1 %t8326, label %then2018, label %else2019
then2018:
  %t8327 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8327)
  %t8328 = and i64 %t8327, -8
  %t8329 = inttoptr i64 %t8328 to ptr
  %t8330 = load i64, ptr %t8329
  %t8331 = inttoptr i64 %t8330 to ptr
  %t8332 = call fastcc i64%t8331(i64 %t8327, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8333 = load i64, ptr @.sym.slot.585
  %t8334 = icmp eq i64 %t8333, 0
  br i1 %t8334, label %intern2021, label %interned2022
intern2021:
  %t8335 = call i64 @rt_intern(ptr @.str.sym.584)
  store i64 %t8335, ptr @.sym.slot.585
  br label %interned2022
interned2022:
  %t8336 = phi i64 [ %t8333, %then2018 ], [ %t8335, %intern2021 ]
  %t8337 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8337)
  %t8338 = and i64 %t8337, -8
  %t8339 = inttoptr i64 %t8338 to ptr
  %t8340 = load i64, ptr %t8339
  %t8341 = inttoptr i64 %t8340 to ptr
  %t8342 = call fastcc i64%t8341(i64 %t8337, i64 2, i64 %t8332, i64 %t8336, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2020
else2019:
  %t8343 = call i64 @rt_car(i64 2)
  %t8344 = call i64 @rt_cdr(i64 2)
  %t8345 = load i64, ptr @.sym.slot.585
  %t8346 = icmp eq i64 %t8345, 0
  br i1 %t8346, label %intern2023, label %interned2024
intern2023:
  %t8347 = call i64 @rt_intern(ptr @.str.sym.584)
  store i64 %t8347, ptr @.sym.slot.585
  br label %interned2024
interned2024:
  %t8348 = phi i64 [ %t8345, %else2019 ], [ %t8347, %intern2023 ]
  %t8349 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8349)
  %t8350 = and i64 %t8349, -8
  %t8351 = inttoptr i64 %t8350 to ptr
  %t8352 = load i64, ptr %t8351
  %t8353 = inttoptr i64 %t8352 to ptr
  %t8354 = call fastcc i64%t8353(i64 %t8349, i64 3, i64 %t8343, i64 %t8344, i64 %t8348, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2020
merge2020:
  %t8355 = phi i64 [ %t8342, %interned2022 ], [ %t8354, %interned2024 ]
  %t8356 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8356)
  %t8357 = and i64 %t8356, -8
  %t8358 = inttoptr i64 %t8357 to ptr
  %t8359 = load i64, ptr %t8358
  %t8360 = inttoptr i64 %t8359 to ptr
  %t8361 = call fastcc i64%t8360(i64 %t8356, i64 1, i64 %t8355, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8362 = icmp ne i64 %t8361, 1
  br i1 %t8362, label %then2025, label %else2026
then2025:
  %t8363 = call i64 @rt_eof_object()
  ret i64 %t8363
else2026:
  %t8364 = load i64, ptr @"emit.internal:%port-buf"
  %t8365 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8364, i64 1, i64 %t8355, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8366 = call i64 @rt_string_length(i64 %t8365)
  %t8367 = call ptr @rt_alloc_words(i64 5)
  %t8368 = ptrtoint ptr %t8367 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1313" to i64), ptr %t8367
  %t8369 = or i64 %t8368, 4
  %t8370 = getelementptr i64, ptr %t8367, i64 1
  store i64 %t8366, ptr %t8370
  %t8371 = getelementptr i64, ptr %t8367, i64 2
  store i64 %t8355, ptr %t8371
  %t8372 = getelementptr i64, ptr %t8367, i64 3
  store i64 %t8365, ptr %t8372
  %t8373 = getelementptr i64, ptr %t8367, i64 4
  store i64 %t8369, ptr %t8373
  %t8374 = call i64 @rt_record_ref(i64 %t8355, i64 24)
  %t8375 = musttail call fastcc i64 @"scheme.base:code_1313"(i64 %t8369, i64 1, i64 %t8374, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8375
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cread-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8376 = icmp ne i64 1, 1
  br i1 %t8376, label %then2027, label %else2028
then2027:
  %t8377 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8377)
  %t8378 = and i64 %t8377, -8
  %t8379 = inttoptr i64 %t8378 to ptr
  %t8380 = load i64, ptr %t8379
  %t8381 = inttoptr i64 %t8380 to ptr
  %t8382 = call fastcc i64%t8381(i64 %t8377, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8383 = load i64, ptr @.sym.slot.585
  %t8384 = icmp eq i64 %t8383, 0
  br i1 %t8384, label %intern2030, label %interned2031
intern2030:
  %t8385 = call i64 @rt_intern(ptr @.str.sym.584)
  store i64 %t8385, ptr @.sym.slot.585
  br label %interned2031
interned2031:
  %t8386 = phi i64 [ %t8383, %then2027 ], [ %t8385, %intern2030 ]
  %t8387 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8387)
  %t8388 = and i64 %t8387, -8
  %t8389 = inttoptr i64 %t8388 to ptr
  %t8390 = load i64, ptr %t8389
  %t8391 = inttoptr i64 %t8390 to ptr
  %t8392 = call fastcc i64%t8391(i64 %t8387, i64 2, i64 %t8382, i64 %t8386, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2029
else2028:
  %t8393 = load i64, ptr @.sym.slot.585
  %t8394 = icmp eq i64 %t8393, 0
  br i1 %t8394, label %intern2032, label %interned2033
intern2032:
  %t8395 = call i64 @rt_intern(ptr @.str.sym.584)
  store i64 %t8395, ptr @.sym.slot.585
  br label %interned2033
interned2033:
  %t8396 = phi i64 [ %t8393, %else2028 ], [ %t8395, %intern2032 ]
  %t8397 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8397)
  %t8398 = and i64 %t8397, -8
  %t8399 = inttoptr i64 %t8398 to ptr
  %t8400 = load i64, ptr %t8399
  %t8401 = inttoptr i64 %t8400 to ptr
  %t8402 = call fastcc i64%t8401(i64 %t8397, i64 3, i64 %a0, i64 2, i64 %t8396, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2029
merge2029:
  %t8403 = phi i64 [ %t8392, %interned2031 ], [ %t8402, %interned2033 ]
  %t8404 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8404)
  %t8405 = and i64 %t8404, -8
  %t8406 = inttoptr i64 %t8405 to ptr
  %t8407 = load i64, ptr %t8406
  %t8408 = inttoptr i64 %t8407 to ptr
  %t8409 = call fastcc i64%t8408(i64 %t8404, i64 1, i64 %t8403, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8410 = icmp ne i64 %t8409, 1
  br i1 %t8410, label %then2034, label %else2035
then2034:
  %t8411 = call i64 @rt_eof_object()
  ret i64 %t8411
else2035:
  %t8412 = load i64, ptr @"emit.internal:%port-buf"
  %t8413 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8412, i64 1, i64 %t8403, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8414 = call i64 @rt_string_length(i64 %t8413)
  %t8415 = call ptr @rt_alloc_words(i64 5)
  %t8416 = ptrtoint ptr %t8415 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1313" to i64), ptr %t8415
  %t8417 = or i64 %t8416, 4
  %t8418 = getelementptr i64, ptr %t8415, i64 1
  store i64 %t8414, ptr %t8418
  %t8419 = getelementptr i64, ptr %t8415, i64 2
  store i64 %t8403, ptr %t8419
  %t8420 = getelementptr i64, ptr %t8415, i64 3
  store i64 %t8413, ptr %t8420
  %t8421 = getelementptr i64, ptr %t8415, i64 4
  store i64 %t8417, ptr %t8421
  %t8422 = call i64 @rt_record_ref(i64 %t8403, i64 24)
  %t8423 = musttail call fastcc i64 @"scheme.base:code_1313"(i64 %t8417, i64 1, i64 %t8422, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8423
}

define fastcc i64 @"scheme.base:code:read-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8427 = icmp sge i64 %argc, 1
  br i1 %t8427, label %argok2037, label %arityerr2036
arityerr2036:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.587)
  unreachable
argok2037:
  %t8428 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8428
  %t8429 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8429
  %t8430 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8430
  %t8431 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8431
  %t8432 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8432
  %t8433 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8433
  %t8434 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8434
  %t8435 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8435
  %t8436 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t8437 = call i64 @rt_null_p(i64 %t8436)
  %t8438 = icmp ne i64 %t8437, 1
  br i1 %t8438, label %then2038, label %else2039
then2038:
  %t8439 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8439)
  %t8440 = and i64 %t8439, -8
  %t8441 = inttoptr i64 %t8440 to ptr
  %t8442 = load i64, ptr %t8441
  %t8443 = inttoptr i64 %t8442 to ptr
  %t8444 = call fastcc i64%t8443(i64 %t8439, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8445 = load i64, ptr @.sym.slot.589
  %t8446 = icmp eq i64 %t8445, 0
  br i1 %t8446, label %intern2041, label %interned2042
intern2041:
  %t8447 = call i64 @rt_intern(ptr @.str.sym.588)
  store i64 %t8447, ptr @.sym.slot.589
  br label %interned2042
interned2042:
  %t8448 = phi i64 [ %t8445, %then2038 ], [ %t8447, %intern2041 ]
  %t8449 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8449)
  %t8450 = and i64 %t8449, -8
  %t8451 = inttoptr i64 %t8450 to ptr
  %t8452 = load i64, ptr %t8451
  %t8453 = inttoptr i64 %t8452 to ptr
  %t8454 = call fastcc i64%t8453(i64 %t8449, i64 2, i64 %t8444, i64 %t8448, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2040
else2039:
  %t8455 = call i64 @rt_car(i64 %t8436)
  %t8456 = call i64 @rt_cdr(i64 %t8436)
  %t8457 = load i64, ptr @.sym.slot.589
  %t8458 = icmp eq i64 %t8457, 0
  br i1 %t8458, label %intern2043, label %interned2044
intern2043:
  %t8459 = call i64 @rt_intern(ptr @.str.sym.588)
  store i64 %t8459, ptr @.sym.slot.589
  br label %interned2044
interned2044:
  %t8460 = phi i64 [ %t8457, %else2039 ], [ %t8459, %intern2043 ]
  %t8461 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8461)
  %t8462 = and i64 %t8461, -8
  %t8463 = inttoptr i64 %t8462 to ptr
  %t8464 = load i64, ptr %t8463
  %t8465 = inttoptr i64 %t8464 to ptr
  %t8466 = call fastcc i64%t8465(i64 %t8461, i64 3, i64 %t8455, i64 %t8456, i64 %t8460, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2040
merge2040:
  %t8467 = phi i64 [ %t8454, %interned2042 ], [ %t8466, %interned2044 ]
  %t8468 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8468)
  %t8469 = and i64 %t8468, -8
  %t8470 = inttoptr i64 %t8469 to ptr
  %t8471 = load i64, ptr %t8470
  %t8472 = inttoptr i64 %t8471 to ptr
  %t8473 = call fastcc i64%t8472(i64 %t8468, i64 1, i64 %t8467, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8474 = icmp ne i64 %t8473, 1
  br i1 %t8474, label %then2045, label %else2046
then2045:
  %t8475 = call i64 @rt_eof_object()
  ret i64 %t8475
else2046:
  %t8476 = load i64, ptr @"emit.internal:%port-buf"
  %t8477 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8476, i64 1, i64 %t8467, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8478 = call i64 @rt_string_length(i64 %t8477)
  %t8479 = call i64 @rt_record_ref(i64 %t8467, i64 24)
  %t8480 = or i64 %t8479, %a0
  %t8481 = and i64 %t8480, 7
  %t8482 = icmp eq i64 %t8481, 0
  br i1 %t8482, label %fixfast2047, label %fixslow2048
fixfast2047:
  %t8483 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8479, i64 %a0)
  %t8484 = extractvalue {i64, i1} %t8483, 0
  %t8485 = extractvalue {i64, i1} %t8483, 1
  br i1 %t8485, label %fixslow2048, label %fixmerge2049
fixslow2048:
  %t8486 = call i64 @rt_add(i64 %t8479, i64 %a0)
  br label %fixmerge2049
fixmerge2049:
  %t8487 = phi i64 [ %t8484, %fixfast2047 ], [ %t8486, %fixslow2048 ]
  %t8488 = or i64 %t8478, %t8487
  %t8489 = and i64 %t8488, 7
  %t8490 = icmp eq i64 %t8489, 0
  br i1 %t8490, label %fixfast2050, label %fixslow2051
fixfast2050:
  %t8491 = icmp slt i64 %t8478, %t8487
  %t8492 = select i1 %t8491, i64 257, i64 1
  br label %fixmerge2052
fixslow2051:
  %t8493 = call i64 @rt_lt(i64 %t8478, i64 %t8487)
  br label %fixmerge2052
fixmerge2052:
  %t8494 = phi i64 [ %t8492, %fixfast2050 ], [ %t8493, %fixslow2051 ]
  %t8495 = icmp ne i64 %t8494, 1
  br i1 %t8495, label %then2053, label %else2054
then2053:
  br label %merge2055
else2054:
  %t8496 = or i64 %t8479, %a0
  %t8497 = and i64 %t8496, 7
  %t8498 = icmp eq i64 %t8497, 0
  br i1 %t8498, label %fixfast2056, label %fixslow2057
fixfast2056:
  %t8499 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8479, i64 %a0)
  %t8500 = extractvalue {i64, i1} %t8499, 0
  %t8501 = extractvalue {i64, i1} %t8499, 1
  br i1 %t8501, label %fixslow2057, label %fixmerge2058
fixslow2057:
  %t8502 = call i64 @rt_add(i64 %t8479, i64 %a0)
  br label %fixmerge2058
fixmerge2058:
  %t8503 = phi i64 [ %t8500, %fixfast2056 ], [ %t8502, %fixslow2057 ]
  br label %merge2055
merge2055:
  %t8504 = phi i64 [ %t8478, %then2053 ], [ %t8503, %fixmerge2058 ]
  %t8505 = call i64 @rt_record_set(i64 %t8467, i64 24, i64 %t8504)
  %t8506 = call i64 @rt_substring(i64 %t8477, i64 %t8479, i64 %t8504)
  ret i64 %t8506
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8507 = call i64 @rt_null_p(i64 2)
  %t8508 = icmp ne i64 %t8507, 1
  br i1 %t8508, label %then2059, label %else2060
then2059:
  %t8509 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8509)
  %t8510 = and i64 %t8509, -8
  %t8511 = inttoptr i64 %t8510 to ptr
  %t8512 = load i64, ptr %t8511
  %t8513 = inttoptr i64 %t8512 to ptr
  %t8514 = call fastcc i64%t8513(i64 %t8509, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8515 = load i64, ptr @.sym.slot.589
  %t8516 = icmp eq i64 %t8515, 0
  br i1 %t8516, label %intern2062, label %interned2063
intern2062:
  %t8517 = call i64 @rt_intern(ptr @.str.sym.588)
  store i64 %t8517, ptr @.sym.slot.589
  br label %interned2063
interned2063:
  %t8518 = phi i64 [ %t8515, %then2059 ], [ %t8517, %intern2062 ]
  %t8519 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8519)
  %t8520 = and i64 %t8519, -8
  %t8521 = inttoptr i64 %t8520 to ptr
  %t8522 = load i64, ptr %t8521
  %t8523 = inttoptr i64 %t8522 to ptr
  %t8524 = call fastcc i64%t8523(i64 %t8519, i64 2, i64 %t8514, i64 %t8518, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2061
else2060:
  %t8525 = call i64 @rt_car(i64 2)
  %t8526 = call i64 @rt_cdr(i64 2)
  %t8527 = load i64, ptr @.sym.slot.589
  %t8528 = icmp eq i64 %t8527, 0
  br i1 %t8528, label %intern2064, label %interned2065
intern2064:
  %t8529 = call i64 @rt_intern(ptr @.str.sym.588)
  store i64 %t8529, ptr @.sym.slot.589
  br label %interned2065
interned2065:
  %t8530 = phi i64 [ %t8527, %else2060 ], [ %t8529, %intern2064 ]
  %t8531 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8531)
  %t8532 = and i64 %t8531, -8
  %t8533 = inttoptr i64 %t8532 to ptr
  %t8534 = load i64, ptr %t8533
  %t8535 = inttoptr i64 %t8534 to ptr
  %t8536 = call fastcc i64%t8535(i64 %t8531, i64 3, i64 %t8525, i64 %t8526, i64 %t8530, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2061
merge2061:
  %t8537 = phi i64 [ %t8524, %interned2063 ], [ %t8536, %interned2065 ]
  %t8538 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8538)
  %t8539 = and i64 %t8538, -8
  %t8540 = inttoptr i64 %t8539 to ptr
  %t8541 = load i64, ptr %t8540
  %t8542 = inttoptr i64 %t8541 to ptr
  %t8543 = call fastcc i64%t8542(i64 %t8538, i64 1, i64 %t8537, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8544 = icmp ne i64 %t8543, 1
  br i1 %t8544, label %then2066, label %else2067
then2066:
  %t8545 = call i64 @rt_eof_object()
  ret i64 %t8545
else2067:
  %t8546 = load i64, ptr @"emit.internal:%port-buf"
  %t8547 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8546, i64 1, i64 %t8537, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8548 = call i64 @rt_string_length(i64 %t8547)
  %t8549 = call i64 @rt_record_ref(i64 %t8537, i64 24)
  %t8550 = or i64 %t8549, %a0
  %t8551 = and i64 %t8550, 7
  %t8552 = icmp eq i64 %t8551, 0
  br i1 %t8552, label %fixfast2068, label %fixslow2069
fixfast2068:
  %t8553 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8549, i64 %a0)
  %t8554 = extractvalue {i64, i1} %t8553, 0
  %t8555 = extractvalue {i64, i1} %t8553, 1
  br i1 %t8555, label %fixslow2069, label %fixmerge2070
fixslow2069:
  %t8556 = call i64 @rt_add(i64 %t8549, i64 %a0)
  br label %fixmerge2070
fixmerge2070:
  %t8557 = phi i64 [ %t8554, %fixfast2068 ], [ %t8556, %fixslow2069 ]
  %t8558 = or i64 %t8548, %t8557
  %t8559 = and i64 %t8558, 7
  %t8560 = icmp eq i64 %t8559, 0
  br i1 %t8560, label %fixfast2071, label %fixslow2072
fixfast2071:
  %t8561 = icmp slt i64 %t8548, %t8557
  %t8562 = select i1 %t8561, i64 257, i64 1
  br label %fixmerge2073
fixslow2072:
  %t8563 = call i64 @rt_lt(i64 %t8548, i64 %t8557)
  br label %fixmerge2073
fixmerge2073:
  %t8564 = phi i64 [ %t8562, %fixfast2071 ], [ %t8563, %fixslow2072 ]
  %t8565 = icmp ne i64 %t8564, 1
  br i1 %t8565, label %then2074, label %else2075
then2074:
  br label %merge2076
else2075:
  %t8566 = or i64 %t8549, %a0
  %t8567 = and i64 %t8566, 7
  %t8568 = icmp eq i64 %t8567, 0
  br i1 %t8568, label %fixfast2077, label %fixslow2078
fixfast2077:
  %t8569 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8549, i64 %a0)
  %t8570 = extractvalue {i64, i1} %t8569, 0
  %t8571 = extractvalue {i64, i1} %t8569, 1
  br i1 %t8571, label %fixslow2078, label %fixmerge2079
fixslow2078:
  %t8572 = call i64 @rt_add(i64 %t8549, i64 %a0)
  br label %fixmerge2079
fixmerge2079:
  %t8573 = phi i64 [ %t8570, %fixfast2077 ], [ %t8572, %fixslow2078 ]
  br label %merge2076
merge2076:
  %t8574 = phi i64 [ %t8548, %then2074 ], [ %t8573, %fixmerge2079 ]
  %t8575 = call i64 @rt_record_set(i64 %t8537, i64 24, i64 %t8574)
  %t8576 = call i64 @rt_substring(i64 %t8547, i64 %t8549, i64 %t8574)
  ret i64 %t8576
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cread-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8577 = icmp ne i64 1, 1
  br i1 %t8577, label %then2080, label %else2081
then2080:
  %t8578 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8578)
  %t8579 = and i64 %t8578, -8
  %t8580 = inttoptr i64 %t8579 to ptr
  %t8581 = load i64, ptr %t8580
  %t8582 = inttoptr i64 %t8581 to ptr
  %t8583 = call fastcc i64%t8582(i64 %t8578, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8584 = load i64, ptr @.sym.slot.589
  %t8585 = icmp eq i64 %t8584, 0
  br i1 %t8585, label %intern2083, label %interned2084
intern2083:
  %t8586 = call i64 @rt_intern(ptr @.str.sym.588)
  store i64 %t8586, ptr @.sym.slot.589
  br label %interned2084
interned2084:
  %t8587 = phi i64 [ %t8584, %then2080 ], [ %t8586, %intern2083 ]
  %t8588 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8588)
  %t8589 = and i64 %t8588, -8
  %t8590 = inttoptr i64 %t8589 to ptr
  %t8591 = load i64, ptr %t8590
  %t8592 = inttoptr i64 %t8591 to ptr
  %t8593 = call fastcc i64%t8592(i64 %t8588, i64 2, i64 %t8583, i64 %t8587, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2082
else2081:
  %t8594 = load i64, ptr @.sym.slot.589
  %t8595 = icmp eq i64 %t8594, 0
  br i1 %t8595, label %intern2085, label %interned2086
intern2085:
  %t8596 = call i64 @rt_intern(ptr @.str.sym.588)
  store i64 %t8596, ptr @.sym.slot.589
  br label %interned2086
interned2086:
  %t8597 = phi i64 [ %t8594, %else2081 ], [ %t8596, %intern2085 ]
  %t8598 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8598)
  %t8599 = and i64 %t8598, -8
  %t8600 = inttoptr i64 %t8599 to ptr
  %t8601 = load i64, ptr %t8600
  %t8602 = inttoptr i64 %t8601 to ptr
  %t8603 = call fastcc i64%t8602(i64 %t8598, i64 3, i64 %a1, i64 2, i64 %t8597, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2082
merge2082:
  %t8604 = phi i64 [ %t8593, %interned2084 ], [ %t8603, %interned2086 ]
  %t8605 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8605)
  %t8606 = and i64 %t8605, -8
  %t8607 = inttoptr i64 %t8606 to ptr
  %t8608 = load i64, ptr %t8607
  %t8609 = inttoptr i64 %t8608 to ptr
  %t8610 = call fastcc i64%t8609(i64 %t8605, i64 1, i64 %t8604, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8611 = icmp ne i64 %t8610, 1
  br i1 %t8611, label %then2087, label %else2088
then2087:
  %t8612 = call i64 @rt_eof_object()
  ret i64 %t8612
else2088:
  %t8613 = load i64, ptr @"emit.internal:%port-buf"
  %t8614 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8613, i64 1, i64 %t8604, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8615 = call i64 @rt_string_length(i64 %t8614)
  %t8616 = call i64 @rt_record_ref(i64 %t8604, i64 24)
  %t8617 = or i64 %t8616, %a0
  %t8618 = and i64 %t8617, 7
  %t8619 = icmp eq i64 %t8618, 0
  br i1 %t8619, label %fixfast2089, label %fixslow2090
fixfast2089:
  %t8620 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8616, i64 %a0)
  %t8621 = extractvalue {i64, i1} %t8620, 0
  %t8622 = extractvalue {i64, i1} %t8620, 1
  br i1 %t8622, label %fixslow2090, label %fixmerge2091
fixslow2090:
  %t8623 = call i64 @rt_add(i64 %t8616, i64 %a0)
  br label %fixmerge2091
fixmerge2091:
  %t8624 = phi i64 [ %t8621, %fixfast2089 ], [ %t8623, %fixslow2090 ]
  %t8625 = or i64 %t8615, %t8624
  %t8626 = and i64 %t8625, 7
  %t8627 = icmp eq i64 %t8626, 0
  br i1 %t8627, label %fixfast2092, label %fixslow2093
fixfast2092:
  %t8628 = icmp slt i64 %t8615, %t8624
  %t8629 = select i1 %t8628, i64 257, i64 1
  br label %fixmerge2094
fixslow2093:
  %t8630 = call i64 @rt_lt(i64 %t8615, i64 %t8624)
  br label %fixmerge2094
fixmerge2094:
  %t8631 = phi i64 [ %t8629, %fixfast2092 ], [ %t8630, %fixslow2093 ]
  %t8632 = icmp ne i64 %t8631, 1
  br i1 %t8632, label %then2095, label %else2096
then2095:
  br label %merge2097
else2096:
  %t8633 = or i64 %t8616, %a0
  %t8634 = and i64 %t8633, 7
  %t8635 = icmp eq i64 %t8634, 0
  br i1 %t8635, label %fixfast2098, label %fixslow2099
fixfast2098:
  %t8636 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8616, i64 %a0)
  %t8637 = extractvalue {i64, i1} %t8636, 0
  %t8638 = extractvalue {i64, i1} %t8636, 1
  br i1 %t8638, label %fixslow2099, label %fixmerge2100
fixslow2099:
  %t8639 = call i64 @rt_add(i64 %t8616, i64 %a0)
  br label %fixmerge2100
fixmerge2100:
  %t8640 = phi i64 [ %t8637, %fixfast2098 ], [ %t8639, %fixslow2099 ]
  br label %merge2097
merge2097:
  %t8641 = phi i64 [ %t8615, %then2095 ], [ %t8640, %fixmerge2100 ]
  %t8642 = call i64 @rt_record_set(i64 %t8604, i64 24, i64 %t8641)
  %t8643 = call i64 @rt_substring(i64 %t8614, i64 %t8616, i64 %t8641)
  ret i64 %t8643
}

define fastcc i64 @"scheme.base:code:open-output-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8647 = icmp eq i64 %argc, 0
  br i1 %t8647, label %argok2102, label %arityerr2101
arityerr2101:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.591)
  unreachable
argok2102:
  %t8648 = call i64 @rt_port_open_output_string()
  %t8649 = icmp ne i64 %t8648, 1
  br i1 %t8649, label %then2103, label %else2104
then2103:
  %t8650 = call i64 @rt_port_output_storage(i64 %t8648)
  %t8651 = load i64, ptr @"emit.internal:%make-port"
  %t8652 = musttail call fastcc i64 @"emit.internal:code:%make-port"(i64 %t8651, i64 6, i64 %t8648, i64 1, i64 %t8650, i64 0, i64 257, i64 1, i64 0, i64 0, ptr null)
  ret i64 %t8652
else2104:
  %t8653 = load i64, ptr @.sym.slot.593
  %t8654 = icmp eq i64 %t8653, 0
  br i1 %t8654, label %intern2105, label %interned2106
intern2105:
  %t8655 = call i64 @rt_intern(ptr @.str.sym.592)
  store i64 %t8655, ptr @.sym.slot.593
  br label %interned2106
interned2106:
  %t8656 = phi i64 [ %t8653, %else2104 ], [ %t8655, %intern2105 ]
  %t8657 = ptrtoint ptr @.str.obj.595 to i64
  %t8658 = or i64 %t8657, 7
  %t8659 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8659)
  %t8660 = and i64 %t8659, -8
  %t8661 = inttoptr i64 %t8660 to ptr
  %t8662 = load i64, ptr %t8661
  %t8663 = inttoptr i64 %t8662 to ptr
  %t8664 = musttail call fastcc i64 %t8663(i64 %t8659, i64 2, i64 %t8656, i64 %t8658, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8664
}

define fastcc i64 @"scheme.base:code:get-output-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8668 = icmp eq i64 %argc, 1
  br i1 %t8668, label %argok2108, label %arityerr2107
arityerr2107:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.597)
  unreachable
argok2108:
  %t8669 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8669)
  %t8670 = and i64 %t8669, -8
  %t8671 = inttoptr i64 %t8670 to ptr
  %t8672 = load i64, ptr %t8671
  %t8673 = inttoptr i64 %t8672 to ptr
  %t8674 = call fastcc i64%t8673(i64 %t8669, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8675 = call i64 @rt_not(i64 %t8674)
  %t8676 = icmp ne i64 %t8675, 1
  br i1 %t8676, label %then2109, label %else2110
then2109:
  %t8677 = load i64, ptr @.sym.slot.599
  %t8678 = icmp eq i64 %t8677, 0
  br i1 %t8678, label %intern2111, label %interned2112
intern2111:
  %t8679 = call i64 @rt_intern(ptr @.str.sym.598)
  store i64 %t8679, ptr @.sym.slot.599
  br label %interned2112
interned2112:
  %t8680 = phi i64 [ %t8677, %then2109 ], [ %t8679, %intern2111 ]
  %t8681 = ptrtoint ptr @.str.obj.567 to i64
  %t8682 = or i64 %t8681, 7
  %t8683 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8683)
  %t8684 = and i64 %t8683, -8
  %t8685 = inttoptr i64 %t8684 to ptr
  %t8686 = load i64, ptr %t8685
  %t8687 = inttoptr i64 %t8686 to ptr
  %t8688 = musttail call fastcc i64 %t8687(i64 %t8683, i64 3, i64 %t8680, i64 %t8682, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8688
else2110:
  %t8689 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t8690 = call i64 @rt_not(i64 %t8689)
  %t8691 = icmp ne i64 %t8690, 1
  br i1 %t8691, label %then2113, label %else2114
then2113:
  %t8692 = load i64, ptr @.sym.slot.599
  %t8693 = icmp eq i64 %t8692, 0
  br i1 %t8693, label %intern2115, label %interned2116
intern2115:
  %t8694 = call i64 @rt_intern(ptr @.str.sym.598)
  store i64 %t8694, ptr @.sym.slot.599
  br label %interned2116
interned2116:
  %t8695 = phi i64 [ %t8692, %then2113 ], [ %t8694, %intern2115 ]
  %t8696 = ptrtoint ptr @.str.obj.601 to i64
  %t8697 = or i64 %t8696, 7
  %t8698 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8698)
  %t8699 = and i64 %t8698, -8
  %t8700 = inttoptr i64 %t8699 to ptr
  %t8701 = load i64, ptr %t8700
  %t8702 = inttoptr i64 %t8701 to ptr
  %t8703 = musttail call fastcc i64 %t8702(i64 %t8698, i64 3, i64 %t8695, i64 %t8697, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8703
else2114:
  %t8704 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t8705 = call i64 @rt_port_get_output_string(i64 %t8704)
  ret i64 %t8705
}

define fastcc i64 @"scheme.base:code:flush-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8709 = icmp sge i64 %argc, 0
  br i1 %t8709, label %argok2118, label %arityerr2117
arityerr2117:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.603)
  unreachable
argok2118:
  %t8710 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8710
  %t8711 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8711
  %t8712 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8712
  %t8713 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8713
  %t8714 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8714
  %t8715 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8715
  %t8716 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8716
  %t8717 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8717
  %t8718 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t8719 = call i64 @rt_null_p(i64 %t8718)
  %t8720 = icmp ne i64 %t8719, 1
  br i1 %t8720, label %then2119, label %else2120
then2119:
  %t8721 = load i64, ptr @"scheme.base:current-output-port"
  call void @rt_check_callable(i64 %t8721)
  %t8722 = and i64 %t8721, -8
  %t8723 = inttoptr i64 %t8722 to ptr
  %t8724 = load i64, ptr %t8723
  %t8725 = inttoptr i64 %t8724 to ptr
  %t8726 = call fastcc i64%t8725(i64 %t8721, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2121
else2120:
  %t8727 = call i64 @rt_car(i64 %t8718)
  br label %merge2121
merge2121:
  %t8728 = phi i64 [ %t8726, %then2119 ], [ %t8727, %else2120 ]
  %t8729 = load i64, ptr @.sym.slot.605
  %t8730 = icmp eq i64 %t8729, 0
  br i1 %t8730, label %intern2122, label %interned2123
intern2122:
  %t8731 = call i64 @rt_intern(ptr @.str.sym.604)
  store i64 %t8731, ptr @.sym.slot.605
  br label %interned2123
interned2123:
  %t8732 = phi i64 [ %t8729, %merge2121 ], [ %t8731, %intern2122 ]
  %t8733 = load i64, ptr @"scheme.base:%check-output-port"
  call void @rt_check_callable(i64 %t8733)
  %t8734 = and i64 %t8733, -8
  %t8735 = inttoptr i64 %t8734 to ptr
  %t8736 = load i64, ptr %t8735
  %t8737 = inttoptr i64 %t8736 to ptr
  %t8738 = call fastcc i64%t8737(i64 %t8733, i64 2, i64 %t8728, i64 %t8732, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8739 = call i64 @rt_record_ref(i64 %t8738, i64 56)
  %t8740 = icmp ne i64 %t8739, 1
  br i1 %t8740, label %then2124, label %else2125
then2124:
  %t8741 = load i64, ptr @"scheme.base:%flush-binary-file"
  call void @rt_check_callable(i64 %t8741)
  %t8742 = and i64 %t8741, -8
  %t8743 = inttoptr i64 %t8742 to ptr
  %t8744 = load i64, ptr %t8743
  %t8745 = inttoptr i64 %t8744 to ptr
  %t8746 = musttail call fastcc i64 %t8745(i64 %t8741, i64 1, i64 %t8738, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8746
else2125:
  %t8747 = call i64 @rt_record_ref(i64 %t8738, i64 0)
  %t8748 = call i64 @rt_port_flush(i64 %t8747)
  ret i64 %t8748
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cflush-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8749 = call i64 @rt_null_p(i64 2)
  %t8750 = icmp ne i64 %t8749, 1
  br i1 %t8750, label %then2126, label %else2127
then2126:
  %t8751 = load i64, ptr @"scheme.base:current-output-port"
  call void @rt_check_callable(i64 %t8751)
  %t8752 = and i64 %t8751, -8
  %t8753 = inttoptr i64 %t8752 to ptr
  %t8754 = load i64, ptr %t8753
  %t8755 = inttoptr i64 %t8754 to ptr
  %t8756 = call fastcc i64%t8755(i64 %t8751, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2128
else2127:
  %t8757 = call i64 @rt_car(i64 2)
  br label %merge2128
merge2128:
  %t8758 = phi i64 [ %t8756, %then2126 ], [ %t8757, %else2127 ]
  %t8759 = load i64, ptr @.sym.slot.605
  %t8760 = icmp eq i64 %t8759, 0
  br i1 %t8760, label %intern2129, label %interned2130
intern2129:
  %t8761 = call i64 @rt_intern(ptr @.str.sym.604)
  store i64 %t8761, ptr @.sym.slot.605
  br label %interned2130
interned2130:
  %t8762 = phi i64 [ %t8759, %merge2128 ], [ %t8761, %intern2129 ]
  %t8763 = load i64, ptr @"scheme.base:%check-output-port"
  call void @rt_check_callable(i64 %t8763)
  %t8764 = and i64 %t8763, -8
  %t8765 = inttoptr i64 %t8764 to ptr
  %t8766 = load i64, ptr %t8765
  %t8767 = inttoptr i64 %t8766 to ptr
  %t8768 = call fastcc i64%t8767(i64 %t8763, i64 2, i64 %t8758, i64 %t8762, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8769 = call i64 @rt_record_ref(i64 %t8768, i64 56)
  %t8770 = icmp ne i64 %t8769, 1
  br i1 %t8770, label %then2131, label %else2132
then2131:
  %t8771 = load i64, ptr @"scheme.base:%flush-binary-file"
  call void @rt_check_callable(i64 %t8771)
  %t8772 = and i64 %t8771, -8
  %t8773 = inttoptr i64 %t8772 to ptr
  %t8774 = load i64, ptr %t8773
  %t8775 = inttoptr i64 %t8774 to ptr
  %t8776 = musttail call fastcc i64 %t8775(i64 %t8771, i64 1, i64 %t8768, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8776
else2132:
  %t8777 = call i64 @rt_record_ref(i64 %t8768, i64 0)
  %t8778 = call i64 @rt_port_flush(i64 %t8777)
  ret i64 %t8778
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cflush-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8779 = icmp ne i64 1, 1
  br i1 %t8779, label %then2133, label %else2134
then2133:
  %t8780 = load i64, ptr @"scheme.base:current-output-port"
  call void @rt_check_callable(i64 %t8780)
  %t8781 = and i64 %t8780, -8
  %t8782 = inttoptr i64 %t8781 to ptr
  %t8783 = load i64, ptr %t8782
  %t8784 = inttoptr i64 %t8783 to ptr
  %t8785 = call fastcc i64%t8784(i64 %t8780, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2135
else2134:
  br label %merge2135
merge2135:
  %t8786 = phi i64 [ %t8785, %then2133 ], [ %a0, %else2134 ]
  %t8787 = load i64, ptr @.sym.slot.605
  %t8788 = icmp eq i64 %t8787, 0
  br i1 %t8788, label %intern2136, label %interned2137
intern2136:
  %t8789 = call i64 @rt_intern(ptr @.str.sym.604)
  store i64 %t8789, ptr @.sym.slot.605
  br label %interned2137
interned2137:
  %t8790 = phi i64 [ %t8787, %merge2135 ], [ %t8789, %intern2136 ]
  %t8791 = load i64, ptr @"scheme.base:%check-output-port"
  call void @rt_check_callable(i64 %t8791)
  %t8792 = and i64 %t8791, -8
  %t8793 = inttoptr i64 %t8792 to ptr
  %t8794 = load i64, ptr %t8793
  %t8795 = inttoptr i64 %t8794 to ptr
  %t8796 = call fastcc i64%t8795(i64 %t8791, i64 2, i64 %t8786, i64 %t8790, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8797 = call i64 @rt_record_ref(i64 %t8796, i64 56)
  %t8798 = icmp ne i64 %t8797, 1
  br i1 %t8798, label %then2138, label %else2139
then2138:
  %t8799 = load i64, ptr @"scheme.base:%flush-binary-file"
  call void @rt_check_callable(i64 %t8799)
  %t8800 = and i64 %t8799, -8
  %t8801 = inttoptr i64 %t8800 to ptr
  %t8802 = load i64, ptr %t8801
  %t8803 = inttoptr i64 %t8802 to ptr
  %t8804 = musttail call fastcc i64 %t8803(i64 %t8799, i64 1, i64 %t8796, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8804
else2139:
  %t8805 = call i64 @rt_record_ref(i64 %t8796, i64 0)
  %t8806 = call i64 @rt_port_flush(i64 %t8805)
  ret i64 %t8806
}

define fastcc i64 @"scheme.base:code:close-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8810 = icmp eq i64 %argc, 1
  br i1 %t8810, label %argok2141, label %arityerr2140
arityerr2140:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.607)
  unreachable
argok2141:
  %t8811 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t8811)
  %t8812 = and i64 %t8811, -8
  %t8813 = inttoptr i64 %t8812 to ptr
  %t8814 = load i64, ptr %t8813
  %t8815 = inttoptr i64 %t8814 to ptr
  %t8816 = call fastcc i64%t8815(i64 %t8811, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8817 = call i64 @rt_not(i64 %t8816)
  %t8818 = icmp ne i64 %t8817, 1
  br i1 %t8818, label %then2142, label %else2143
then2142:
  %t8819 = load i64, ptr @.sym.slot.609
  %t8820 = icmp eq i64 %t8819, 0
  br i1 %t8820, label %intern2144, label %interned2145
intern2144:
  %t8821 = call i64 @rt_intern(ptr @.str.sym.608)
  store i64 %t8821, ptr @.sym.slot.609
  br label %interned2145
interned2145:
  %t8822 = phi i64 [ %t8819, %then2142 ], [ %t8821, %intern2144 ]
  %t8823 = ptrtoint ptr @.str.obj.611 to i64
  %t8824 = or i64 %t8823, 7
  %t8825 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8825)
  %t8826 = and i64 %t8825, -8
  %t8827 = inttoptr i64 %t8826 to ptr
  %t8828 = load i64, ptr %t8827
  %t8829 = inttoptr i64 %t8828 to ptr
  %t8830 = musttail call fastcc i64 %t8829(i64 %t8825, i64 3, i64 %t8822, i64 %t8824, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8830
else2143:
  %t8831 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8832 = icmp ne i64 %t8831, 1
  br i1 %t8832, label %then2146, label %else2147
then2146:
  %t8833 = icmp ne i64 1, 1
  br i1 %t8833, label %then2148, label %else2149
then2148:
  ret i64 1
else2149:
  ret i64 17
else2147:
  %t8834 = call i64 @rt_record_ref(i64 %a0, i64 8)
  %t8835 = call i64 @rt_not(i64 %t8834)
  %t8836 = icmp ne i64 %t8835, 1
  br i1 %t8836, label %then2150, label %else2151
then2150:
  %t8837 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t8838 = icmp ne i64 %t8837, 1
  br i1 %t8838, label %then2153, label %else2154
then2153:
  %t8839 = load i64, ptr @"scheme.base:%flush-binary-file"
  call void @rt_check_callable(i64 %t8839)
  %t8840 = and i64 %t8839, -8
  %t8841 = inttoptr i64 %t8840 to ptr
  %t8842 = load i64, ptr %t8841
  %t8843 = inttoptr i64 %t8842 to ptr
  %t8844 = call fastcc i64%t8843(i64 %t8839, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2155
else2154:
  %t8845 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t8846 = call i64 @rt_port_close(i64 %t8845)
  br label %merge2155
merge2155:
  %t8847 = phi i64 [ %t8844, %then2153 ], [ %t8846, %else2154 ]
  br label %merge2152
else2151:
  br label %merge2152
merge2152:
  %t8848 = phi i64 [ %t8847, %merge2155 ], [ 17, %else2151 ]
  %t8849 = call i64 @rt_record_set(i64 %a0, i64 40, i64 257)
  %t8850 = icmp ne i64 1, 1
  br i1 %t8850, label %then2156, label %else2157
then2156:
  ret i64 1
else2157:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:close-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8854 = icmp eq i64 %argc, 1
  br i1 %t8854, label %argok2159, label %arityerr2158
arityerr2158:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.613)
  unreachable
argok2159:
  %t8855 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t8855)
  %t8856 = and i64 %t8855, -8
  %t8857 = inttoptr i64 %t8856 to ptr
  %t8858 = load i64, ptr %t8857
  %t8859 = inttoptr i64 %t8858 to ptr
  %t8860 = call fastcc i64%t8859(i64 %t8855, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8861 = icmp ne i64 %t8860, 1
  br i1 %t8861, label %then2160, label %else2161
then2160:
  %t8862 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t8862)
  %t8863 = and i64 %t8862, -8
  %t8864 = inttoptr i64 %t8863 to ptr
  %t8865 = load i64, ptr %t8864
  %t8866 = inttoptr i64 %t8865 to ptr
  %t8867 = musttail call fastcc i64 %t8866(i64 %t8862, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8867
else2161:
  %t8868 = load i64, ptr @.sym.slot.615
  %t8869 = icmp eq i64 %t8868, 0
  br i1 %t8869, label %intern2162, label %interned2163
intern2162:
  %t8870 = call i64 @rt_intern(ptr @.str.sym.614)
  store i64 %t8870, ptr @.sym.slot.615
  br label %interned2163
interned2163:
  %t8871 = phi i64 [ %t8868, %else2161 ], [ %t8870, %intern2162 ]
  %t8872 = ptrtoint ptr @.str.obj.555 to i64
  %t8873 = or i64 %t8872, 7
  %t8874 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8874)
  %t8875 = and i64 %t8874, -8
  %t8876 = inttoptr i64 %t8875 to ptr
  %t8877 = load i64, ptr %t8876
  %t8878 = inttoptr i64 %t8877 to ptr
  %t8879 = musttail call fastcc i64 %t8878(i64 %t8874, i64 3, i64 %t8871, i64 %t8873, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8879
}

define fastcc i64 @"scheme.base:code:close-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8883 = icmp eq i64 %argc, 1
  br i1 %t8883, label %argok2165, label %arityerr2164
arityerr2164:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.617)
  unreachable
argok2165:
  %t8884 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8884)
  %t8885 = and i64 %t8884, -8
  %t8886 = inttoptr i64 %t8885 to ptr
  %t8887 = load i64, ptr %t8886
  %t8888 = inttoptr i64 %t8887 to ptr
  %t8889 = call fastcc i64%t8888(i64 %t8884, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8890 = icmp ne i64 %t8889, 1
  br i1 %t8890, label %then2166, label %else2167
then2166:
  %t8891 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t8891)
  %t8892 = and i64 %t8891, -8
  %t8893 = inttoptr i64 %t8892 to ptr
  %t8894 = load i64, ptr %t8893
  %t8895 = inttoptr i64 %t8894 to ptr
  %t8896 = musttail call fastcc i64 %t8895(i64 %t8891, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8896
else2167:
  %t8897 = load i64, ptr @.sym.slot.619
  %t8898 = icmp eq i64 %t8897, 0
  br i1 %t8898, label %intern2168, label %interned2169
intern2168:
  %t8899 = call i64 @rt_intern(ptr @.str.sym.618)
  store i64 %t8899, ptr @.sym.slot.619
  br label %interned2169
interned2169:
  %t8900 = phi i64 [ %t8897, %else2167 ], [ %t8899, %intern2168 ]
  %t8901 = ptrtoint ptr @.str.obj.567 to i64
  %t8902 = or i64 %t8901, 7
  %t8903 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8903)
  %t8904 = and i64 %t8903, -8
  %t8905 = inttoptr i64 %t8904 to ptr
  %t8906 = load i64, ptr %t8905
  %t8907 = inttoptr i64 %t8906 to ptr
  %t8908 = musttail call fastcc i64 %t8907(i64 %t8903, i64 3, i64 %t8900, i64 %t8902, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8908
}

define fastcc i64 @"scheme.base:code:char-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8912 = icmp sge i64 %argc, 0
  br i1 %t8912, label %argok2171, label %arityerr2170
arityerr2170:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.621)
  unreachable
argok2171:
  %t8913 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8913
  %t8914 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8914
  %t8915 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8915
  %t8916 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8916
  %t8917 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8917
  %t8918 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8918
  %t8919 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8919
  %t8920 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8920
  %t8921 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t8922 = call i64 @rt_null_p(i64 %t8921)
  %t8923 = icmp ne i64 %t8922, 1
  br i1 %t8923, label %then2172, label %else2173
then2172:
  %t8924 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8924)
  %t8925 = and i64 %t8924, -8
  %t8926 = inttoptr i64 %t8925 to ptr
  %t8927 = load i64, ptr %t8926
  %t8928 = inttoptr i64 %t8927 to ptr
  %t8929 = call fastcc i64%t8928(i64 %t8924, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8930 = load i64, ptr @.sym.slot.623
  %t8931 = icmp eq i64 %t8930, 0
  br i1 %t8931, label %intern2175, label %interned2176
intern2175:
  %t8932 = call i64 @rt_intern(ptr @.str.sym.622)
  store i64 %t8932, ptr @.sym.slot.623
  br label %interned2176
interned2176:
  %t8933 = phi i64 [ %t8930, %then2172 ], [ %t8932, %intern2175 ]
  %t8934 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8934)
  %t8935 = and i64 %t8934, -8
  %t8936 = inttoptr i64 %t8935 to ptr
  %t8937 = load i64, ptr %t8936
  %t8938 = inttoptr i64 %t8937 to ptr
  %t8939 = call fastcc i64%t8938(i64 %t8934, i64 2, i64 %t8929, i64 %t8933, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2174
else2173:
  %t8940 = call i64 @rt_car(i64 %t8921)
  %t8941 = call i64 @rt_cdr(i64 %t8921)
  %t8942 = load i64, ptr @.sym.slot.623
  %t8943 = icmp eq i64 %t8942, 0
  br i1 %t8943, label %intern2177, label %interned2178
intern2177:
  %t8944 = call i64 @rt_intern(ptr @.str.sym.622)
  store i64 %t8944, ptr @.sym.slot.623
  br label %interned2178
interned2178:
  %t8945 = phi i64 [ %t8942, %else2173 ], [ %t8944, %intern2177 ]
  %t8946 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8946)
  %t8947 = and i64 %t8946, -8
  %t8948 = inttoptr i64 %t8947 to ptr
  %t8949 = load i64, ptr %t8948
  %t8950 = inttoptr i64 %t8949 to ptr
  %t8951 = call fastcc i64%t8950(i64 %t8946, i64 3, i64 %t8940, i64 %t8941, i64 %t8945, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2174
merge2174:
  %t8952 = phi i64 [ %t8939, %interned2176 ], [ %t8951, %interned2178 ]
  ret i64 257
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8953 = call i64 @rt_null_p(i64 2)
  %t8954 = icmp ne i64 %t8953, 1
  br i1 %t8954, label %then2179, label %else2180
then2179:
  %t8955 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8955)
  %t8956 = and i64 %t8955, -8
  %t8957 = inttoptr i64 %t8956 to ptr
  %t8958 = load i64, ptr %t8957
  %t8959 = inttoptr i64 %t8958 to ptr
  %t8960 = call fastcc i64%t8959(i64 %t8955, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8961 = load i64, ptr @.sym.slot.623
  %t8962 = icmp eq i64 %t8961, 0
  br i1 %t8962, label %intern2182, label %interned2183
intern2182:
  %t8963 = call i64 @rt_intern(ptr @.str.sym.622)
  store i64 %t8963, ptr @.sym.slot.623
  br label %interned2183
interned2183:
  %t8964 = phi i64 [ %t8961, %then2179 ], [ %t8963, %intern2182 ]
  %t8965 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8965)
  %t8966 = and i64 %t8965, -8
  %t8967 = inttoptr i64 %t8966 to ptr
  %t8968 = load i64, ptr %t8967
  %t8969 = inttoptr i64 %t8968 to ptr
  %t8970 = call fastcc i64%t8969(i64 %t8965, i64 2, i64 %t8960, i64 %t8964, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2181
else2180:
  %t8971 = call i64 @rt_car(i64 2)
  %t8972 = call i64 @rt_cdr(i64 2)
  %t8973 = load i64, ptr @.sym.slot.623
  %t8974 = icmp eq i64 %t8973, 0
  br i1 %t8974, label %intern2184, label %interned2185
intern2184:
  %t8975 = call i64 @rt_intern(ptr @.str.sym.622)
  store i64 %t8975, ptr @.sym.slot.623
  br label %interned2185
interned2185:
  %t8976 = phi i64 [ %t8973, %else2180 ], [ %t8975, %intern2184 ]
  %t8977 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8977)
  %t8978 = and i64 %t8977, -8
  %t8979 = inttoptr i64 %t8978 to ptr
  %t8980 = load i64, ptr %t8979
  %t8981 = inttoptr i64 %t8980 to ptr
  %t8982 = call fastcc i64%t8981(i64 %t8977, i64 3, i64 %t8971, i64 %t8972, i64 %t8976, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2181
merge2181:
  %t8983 = phi i64 [ %t8970, %interned2183 ], [ %t8982, %interned2185 ]
  ret i64 257
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cchar-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8984 = icmp ne i64 1, 1
  br i1 %t8984, label %then2186, label %else2187
then2186:
  %t8985 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8985)
  %t8986 = and i64 %t8985, -8
  %t8987 = inttoptr i64 %t8986 to ptr
  %t8988 = load i64, ptr %t8987
  %t8989 = inttoptr i64 %t8988 to ptr
  %t8990 = call fastcc i64%t8989(i64 %t8985, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8991 = load i64, ptr @.sym.slot.623
  %t8992 = icmp eq i64 %t8991, 0
  br i1 %t8992, label %intern2189, label %interned2190
intern2189:
  %t8993 = call i64 @rt_intern(ptr @.str.sym.622)
  store i64 %t8993, ptr @.sym.slot.623
  br label %interned2190
interned2190:
  %t8994 = phi i64 [ %t8991, %then2186 ], [ %t8993, %intern2189 ]
  %t8995 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8995)
  %t8996 = and i64 %t8995, -8
  %t8997 = inttoptr i64 %t8996 to ptr
  %t8998 = load i64, ptr %t8997
  %t8999 = inttoptr i64 %t8998 to ptr
  %t9000 = call fastcc i64%t8999(i64 %t8995, i64 2, i64 %t8990, i64 %t8994, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2188
else2187:
  %t9001 = load i64, ptr @.sym.slot.623
  %t9002 = icmp eq i64 %t9001, 0
  br i1 %t9002, label %intern2191, label %interned2192
intern2191:
  %t9003 = call i64 @rt_intern(ptr @.str.sym.622)
  store i64 %t9003, ptr @.sym.slot.623
  br label %interned2192
interned2192:
  %t9004 = phi i64 [ %t9001, %else2187 ], [ %t9003, %intern2191 ]
  %t9005 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t9005)
  %t9006 = and i64 %t9005, -8
  %t9007 = inttoptr i64 %t9006 to ptr
  %t9008 = load i64, ptr %t9007
  %t9009 = inttoptr i64 %t9008 to ptr
  %t9010 = call fastcc i64%t9009(i64 %t9005, i64 3, i64 %a0, i64 2, i64 %t9004, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2188
merge2188:
  %t9011 = phi i64 [ %t9000, %interned2190 ], [ %t9010, %interned2192 ]
  ret i64 257
}

define fastcc i64 @"scheme.base:code:u8-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9015 = icmp sge i64 %argc, 0
  br i1 %t9015, label %argok2194, label %arityerr2193
arityerr2193:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.625)
  unreachable
argok2194:
  %t9016 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9016
  %t9017 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9017
  %t9018 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9018
  %t9019 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9019
  %t9020 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9020
  %t9021 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9021
  %t9022 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9022
  %t9023 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9023
  %t9024 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t9025 = load i64, ptr @.sym.slot.627
  %t9026 = icmp eq i64 %t9025, 0
  br i1 %t9026, label %intern2195, label %interned2196
intern2195:
  %t9027 = call i64 @rt_intern(ptr @.str.sym.626)
  store i64 %t9027, ptr @.sym.slot.627
  br label %interned2196
interned2196:
  %t9028 = phi i64 [ %t9025, %argok2194 ], [ %t9027, %intern2195 ]
  %t9029 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t9029)
  %t9030 = and i64 %t9029, -8
  %t9031 = inttoptr i64 %t9030 to ptr
  %t9032 = load i64, ptr %t9031
  %t9033 = inttoptr i64 %t9032 to ptr
  %t9034 = call fastcc i64%t9033(i64 %t9029, i64 2, i64 %t9024, i64 %t9028, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 257
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cu8-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9035 = load i64, ptr @.sym.slot.627
  %t9036 = icmp eq i64 %t9035, 0
  br i1 %t9036, label %intern2197, label %interned2198
intern2197:
  %t9037 = call i64 @rt_intern(ptr @.str.sym.626)
  store i64 %t9037, ptr @.sym.slot.627
  br label %interned2198
interned2198:
  %t9038 = phi i64 [ %t9035, %entry ], [ %t9037, %intern2197 ]
  %t9039 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t9039)
  %t9040 = and i64 %t9039, -8
  %t9041 = inttoptr i64 %t9040 to ptr
  %t9042 = load i64, ptr %t9041
  %t9043 = inttoptr i64 %t9042 to ptr
  %t9044 = call fastcc i64%t9043(i64 %t9039, i64 2, i64 2, i64 %t9038, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 257
}

define fastcc i64 @"scheme.base:code:%check-binary-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9048 = icmp eq i64 %argc, 3
  br i1 %t9048, label %argok2200, label %arityerr2199
arityerr2199:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.629)
  unreachable
argok2200:
  %t9049 = icmp ne i64 %a1, 1
  br i1 %t9049, label %then2201, label %else2202
then2201:
  %t9050 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t9050)
  %t9051 = and i64 %t9050, -8
  %t9052 = inttoptr i64 %t9051 to ptr
  %t9053 = load i64, ptr %t9052
  %t9054 = inttoptr i64 %t9053 to ptr
  %t9055 = call fastcc i64%t9054(i64 %t9050, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2203
else2202:
  %t9056 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t9056)
  %t9057 = and i64 %t9056, -8
  %t9058 = inttoptr i64 %t9057 to ptr
  %t9059 = load i64, ptr %t9058
  %t9060 = inttoptr i64 %t9059 to ptr
  %t9061 = call fastcc i64%t9060(i64 %t9056, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2203
merge2203:
  %t9062 = phi i64 [ %t9055, %then2201 ], [ %t9061, %else2202 ]
  %t9063 = call i64 @rt_not(i64 %t9062)
  %t9064 = icmp ne i64 %t9063, 1
  br i1 %t9064, label %then2204, label %else2205
then2204:
  %t9065 = icmp ne i64 %a1, 1
  br i1 %t9065, label %then2206, label %else2207
then2206:
  %t9066 = ptrtoint ptr @.str.obj.555 to i64
  %t9067 = or i64 %t9066, 7
  br label %merge2208
else2207:
  %t9068 = ptrtoint ptr @.str.obj.567 to i64
  %t9069 = or i64 %t9068, 7
  br label %merge2208
merge2208:
  %t9070 = phi i64 [ %t9067, %then2206 ], [ %t9069, %else2207 ]
  %t9071 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9071)
  %t9072 = and i64 %t9071, -8
  %t9073 = inttoptr i64 %t9072 to ptr
  %t9074 = load i64, ptr %t9073
  %t9075 = inttoptr i64 %t9074 to ptr
  %t9076 = musttail call fastcc i64 %t9075(i64 %t9071, i64 3, i64 %a2, i64 %t9070, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9076
else2205:
  %t9077 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t9078 = icmp ne i64 %t9077, 1
  br i1 %t9078, label %then2209, label %else2210
then2209:
  %t9079 = ptrtoint ptr @.str.obj.557 to i64
  %t9080 = or i64 %t9079, 7
  %t9081 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9081)
  %t9082 = and i64 %t9081, -8
  %t9083 = inttoptr i64 %t9082 to ptr
  %t9084 = load i64, ptr %t9083
  %t9085 = inttoptr i64 %t9084 to ptr
  %t9086 = musttail call fastcc i64 %t9085(i64 %t9081, i64 3, i64 %a2, i64 %t9080, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9086
else2210:
  %t9087 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t9088 = icmp ne i64 %t9087, 1
  br i1 %t9088, label %then2211, label %else2212
then2211:
  ret i64 %a0
else2212:
  %t9089 = ptrtoint ptr @.str.obj.631 to i64
  %t9090 = or i64 %t9089, 7
  %t9091 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9091)
  %t9092 = and i64 %t9091, -8
  %t9093 = inttoptr i64 %t9092 to ptr
  %t9094 = load i64, ptr %t9093
  %t9095 = inttoptr i64 %t9094 to ptr
  %t9096 = musttail call fastcc i64 %t9095(i64 %t9091, i64 3, i64 %a2, i64 %t9090, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9096
}

define fastcc i64 @"scheme.base:code:%binary-input-arg"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9100 = icmp eq i64 %argc, 2
  br i1 %t9100, label %argok2214, label %arityerr2213
arityerr2213:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.633)
  unreachable
argok2214:
  %t9101 = call i64 @rt_null_p(i64 %a0)
  %t9102 = icmp ne i64 %t9101, 1
  br i1 %t9102, label %then2215, label %else2216
then2215:
  %t9103 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t9103)
  %t9104 = and i64 %t9103, -8
  %t9105 = inttoptr i64 %t9104 to ptr
  %t9106 = load i64, ptr %t9105
  %t9107 = inttoptr i64 %t9106 to ptr
  %t9108 = call fastcc i64%t9107(i64 %t9103, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2217
else2216:
  %t9109 = call i64 @rt_car(i64 %a0)
  br label %merge2217
merge2217:
  %t9110 = phi i64 [ %t9108, %then2215 ], [ %t9109, %else2216 ]
  %t9111 = load i64, ptr @"scheme.base:%check-binary-port"
  call void @rt_check_callable(i64 %t9111)
  %t9112 = and i64 %t9111, -8
  %t9113 = inttoptr i64 %t9112 to ptr
  %t9114 = load i64, ptr %t9113
  %t9115 = inttoptr i64 %t9114 to ptr
  %t9116 = musttail call fastcc i64 %t9115(i64 %t9111, i64 3, i64 %t9110, i64 257, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9116
}

define fastcc i64 @"scheme.base:code:%binary-output-arg"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9120 = icmp eq i64 %argc, 2
  br i1 %t9120, label %argok2219, label %arityerr2218
arityerr2218:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.635)
  unreachable
argok2219:
  %t9121 = call i64 @rt_null_p(i64 %a0)
  %t9122 = icmp ne i64 %t9121, 1
  br i1 %t9122, label %then2220, label %else2221
then2220:
  %t9123 = load i64, ptr @"scheme.base:current-output-port"
  call void @rt_check_callable(i64 %t9123)
  %t9124 = and i64 %t9123, -8
  %t9125 = inttoptr i64 %t9124 to ptr
  %t9126 = load i64, ptr %t9125
  %t9127 = inttoptr i64 %t9126 to ptr
  %t9128 = call fastcc i64%t9127(i64 %t9123, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2222
else2221:
  %t9129 = call i64 @rt_car(i64 %a0)
  br label %merge2222
merge2222:
  %t9130 = phi i64 [ %t9128, %then2220 ], [ %t9129, %else2221 ]
  %t9131 = load i64, ptr @"scheme.base:%check-binary-port"
  call void @rt_check_callable(i64 %t9131)
  %t9132 = and i64 %t9131, -8
  %t9133 = inttoptr i64 %t9132 to ptr
  %t9134 = load i64, ptr %t9133
  %t9135 = inttoptr i64 %t9134 to ptr
  %t9136 = musttail call fastcc i64 %t9135(i64 %t9131, i64 3, i64 %t9130, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9136
}

define fastcc i64 @"scheme.base:code:%byte-range"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9140 = icmp eq i64 %argc, 3
  br i1 %t9140, label %argok2224, label %arityerr2223
arityerr2223:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.637)
  unreachable
argok2224:
  %t9141 = call i64 @rt_bytevector_length(i64 %a1)
  %t9142 = call i64 @rt_pair_p(i64 %a2)
  %t9143 = icmp ne i64 %t9142, 1
  br i1 %t9143, label %then2225, label %else2226
then2225:
  %t9144 = call i64 @rt_cdr(i64 %a2)
  %t9145 = call i64 @rt_pair_p(i64 %t9144)
  br label %merge2227
else2226:
  br label %merge2227
merge2227:
  %t9146 = phi i64 [ %t9145, %then2225 ], [ 1, %else2226 ]
  %t9147 = icmp ne i64 %t9146, 1
  br i1 %t9147, label %then2228, label %else2229
then2228:
  %t9148 = load i64, ptr @"scheme.base:cadr"
  call void @rt_check_callable(i64 %t9148)
  %t9149 = and i64 %t9148, -8
  %t9150 = inttoptr i64 %t9149 to ptr
  %t9151 = load i64, ptr %t9150
  %t9152 = inttoptr i64 %t9151 to ptr
  %t9153 = call fastcc i64%t9152(i64 %t9148, i64 1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2230
else2229:
  br label %merge2230
merge2230:
  %t9154 = phi i64 [ %t9153, %then2228 ], [ 0, %else2229 ]
  %t9155 = call i64 @rt_pair_p(i64 %a2)
  %t9156 = icmp ne i64 %t9155, 1
  br i1 %t9156, label %then2231, label %else2232
then2231:
  %t9157 = call i64 @rt_cdr(i64 %a2)
  %t9158 = call i64 @rt_pair_p(i64 %t9157)
  %t9159 = icmp ne i64 %t9158, 1
  br i1 %t9159, label %then2234, label %else2235
then2234:
  %t9160 = load i64, ptr @"scheme.base:cddr"
  call void @rt_check_callable(i64 %t9160)
  %t9161 = and i64 %t9160, -8
  %t9162 = inttoptr i64 %t9161 to ptr
  %t9163 = load i64, ptr %t9162
  %t9164 = inttoptr i64 %t9163 to ptr
  %t9165 = call fastcc i64%t9164(i64 %t9160, i64 1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9166 = call i64 @rt_pair_p(i64 %t9165)
  br label %merge2236
else2235:
  br label %merge2236
merge2236:
  %t9167 = phi i64 [ %t9166, %then2234 ], [ 1, %else2235 ]
  br label %merge2233
else2232:
  br label %merge2233
merge2233:
  %t9168 = phi i64 [ %t9167, %merge2236 ], [ 1, %else2232 ]
  %t9169 = icmp ne i64 %t9168, 1
  br i1 %t9169, label %then2237, label %else2238
then2237:
  %t9170 = load i64, ptr @"emit.internal:caddr"
  %t9171 = call fastcc i64 @"emit.internal:code:caddr"(i64 %t9170, i64 1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2239
else2238:
  br label %merge2239
merge2239:
  %t9172 = phi i64 [ %t9171, %then2237 ], [ %t9141, %else2238 ]
  %t9173 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t9173)
  %t9174 = and i64 %t9173, -8
  %t9175 = inttoptr i64 %t9174 to ptr
  %t9176 = load i64, ptr %t9175
  %t9177 = inttoptr i64 %t9176 to ptr
  %t9178 = call fastcc i64%t9177(i64 %t9173, i64 1, i64 %t9154, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9179 = icmp ne i64 %t9178, 1
  br i1 %t9179, label %then2240, label %else2241
then2240:
  %t9180 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t9180)
  %t9181 = and i64 %t9180, -8
  %t9182 = inttoptr i64 %t9181 to ptr
  %t9183 = load i64, ptr %t9182
  %t9184 = inttoptr i64 %t9183 to ptr
  %t9185 = call fastcc i64%t9184(i64 %t9180, i64 1, i64 %t9172, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9186 = icmp ne i64 %t9185, 1
  br i1 %t9186, label %then2243, label %else2244
then2243:
  %t9187 = or i64 0, %t9154
  %t9188 = and i64 %t9187, 7
  %t9189 = icmp eq i64 %t9188, 0
  br i1 %t9189, label %fixfast2246, label %fixslow2247
fixfast2246:
  %t9190 = icmp slt i64 0, %t9154
  %t9191 = select i1 %t9190, i64 257, i64 1
  br label %fixmerge2248
fixslow2247:
  %t9192 = call i64 @rt_lt(i64 0, i64 %t9154)
  br label %fixmerge2248
fixmerge2248:
  %t9193 = phi i64 [ %t9191, %fixfast2246 ], [ %t9192, %fixslow2247 ]
  %t9194 = icmp ne i64 %t9193, 1
  br i1 %t9194, label %then2249, label %else2250
then2249:
  br label %merge2251
else2250:
  %t9195 = or i64 0, %t9154
  %t9196 = and i64 %t9195, 7
  %t9197 = icmp eq i64 %t9196, 0
  br i1 %t9197, label %fixfast2252, label %fixslow2253
fixfast2252:
  %t9198 = icmp eq i64 0, %t9154
  %t9199 = select i1 %t9198, i64 257, i64 1
  br label %fixmerge2254
fixslow2253:
  %t9200 = call i64 @rt_num_eq(i64 0, i64 %t9154)
  br label %fixmerge2254
fixmerge2254:
  %t9201 = phi i64 [ %t9199, %fixfast2252 ], [ %t9200, %fixslow2253 ]
  br label %merge2251
merge2251:
  %t9202 = phi i64 [ 257, %then2249 ], [ %t9201, %fixmerge2254 ]
  %t9203 = icmp ne i64 %t9202, 1
  br i1 %t9203, label %then2255, label %else2256
then2255:
  %t9204 = or i64 %t9154, %t9172
  %t9205 = and i64 %t9204, 7
  %t9206 = icmp eq i64 %t9205, 0
  br i1 %t9206, label %fixfast2258, label %fixslow2259
fixfast2258:
  %t9207 = icmp slt i64 %t9154, %t9172
  %t9208 = select i1 %t9207, i64 257, i64 1
  br label %fixmerge2260
fixslow2259:
  %t9209 = call i64 @rt_lt(i64 %t9154, i64 %t9172)
  br label %fixmerge2260
fixmerge2260:
  %t9210 = phi i64 [ %t9208, %fixfast2258 ], [ %t9209, %fixslow2259 ]
  %t9211 = icmp ne i64 %t9210, 1
  br i1 %t9211, label %then2261, label %else2262
then2261:
  br label %merge2263
else2262:
  %t9212 = or i64 %t9154, %t9172
  %t9213 = and i64 %t9212, 7
  %t9214 = icmp eq i64 %t9213, 0
  br i1 %t9214, label %fixfast2264, label %fixslow2265
fixfast2264:
  %t9215 = icmp eq i64 %t9154, %t9172
  %t9216 = select i1 %t9215, i64 257, i64 1
  br label %fixmerge2266
fixslow2265:
  %t9217 = call i64 @rt_num_eq(i64 %t9154, i64 %t9172)
  br label %fixmerge2266
fixmerge2266:
  %t9218 = phi i64 [ %t9216, %fixfast2264 ], [ %t9217, %fixslow2265 ]
  br label %merge2263
merge2263:
  %t9219 = phi i64 [ 257, %then2261 ], [ %t9218, %fixmerge2266 ]
  %t9220 = icmp ne i64 %t9219, 1
  br i1 %t9220, label %then2267, label %else2268
then2267:
  %t9221 = or i64 %t9172, %t9141
  %t9222 = and i64 %t9221, 7
  %t9223 = icmp eq i64 %t9222, 0
  br i1 %t9223, label %fixfast2270, label %fixslow2271
fixfast2270:
  %t9224 = icmp slt i64 %t9172, %t9141
  %t9225 = select i1 %t9224, i64 257, i64 1
  br label %fixmerge2272
fixslow2271:
  %t9226 = call i64 @rt_lt(i64 %t9172, i64 %t9141)
  br label %fixmerge2272
fixmerge2272:
  %t9227 = phi i64 [ %t9225, %fixfast2270 ], [ %t9226, %fixslow2271 ]
  %t9228 = icmp ne i64 %t9227, 1
  br i1 %t9228, label %then2273, label %else2274
then2273:
  br label %merge2275
else2274:
  %t9229 = or i64 %t9172, %t9141
  %t9230 = and i64 %t9229, 7
  %t9231 = icmp eq i64 %t9230, 0
  br i1 %t9231, label %fixfast2276, label %fixslow2277
fixfast2276:
  %t9232 = icmp eq i64 %t9172, %t9141
  %t9233 = select i1 %t9232, i64 257, i64 1
  br label %fixmerge2278
fixslow2277:
  %t9234 = call i64 @rt_num_eq(i64 %t9172, i64 %t9141)
  br label %fixmerge2278
fixmerge2278:
  %t9235 = phi i64 [ %t9233, %fixfast2276 ], [ %t9234, %fixslow2277 ]
  br label %merge2275
merge2275:
  %t9236 = phi i64 [ 257, %then2273 ], [ %t9235, %fixmerge2278 ]
  br label %merge2269
else2268:
  br label %merge2269
merge2269:
  %t9237 = phi i64 [ %t9236, %merge2275 ], [ 1, %else2268 ]
  br label %merge2257
else2256:
  br label %merge2257
merge2257:
  %t9238 = phi i64 [ %t9237, %merge2269 ], [ 1, %else2256 ]
  br label %merge2245
else2244:
  br label %merge2245
merge2245:
  %t9239 = phi i64 [ %t9238, %merge2257 ], [ 1, %else2244 ]
  br label %merge2242
else2241:
  br label %merge2242
merge2242:
  %t9240 = phi i64 [ %t9239, %merge2245 ], [ 1, %else2241 ]
  %t9241 = icmp ne i64 %t9240, 1
  br i1 %t9241, label %then2279, label %else2280
then2279:
  %t9242 = call i64 @rt_cons(i64 %t9154, i64 %t9172)
  ret i64 %t9242
else2280:
  %t9243 = ptrtoint ptr @.str.obj.282 to i64
  %t9244 = or i64 %t9243, 7
  %t9245 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9245)
  %t9246 = and i64 %t9245, -8
  %t9247 = inttoptr i64 %t9246 to ptr
  %t9248 = load i64, ptr %t9247
  %t9249 = inttoptr i64 %t9248 to ptr
  %t9250 = musttail call fastcc i64 %t9249(i64 %t9245, i64 5, i64 %a0, i64 %t9244, i64 %t9154, i64 %t9172, i64 %t9141, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9250
}

define fastcc i64 @"scheme.base:code:open-input-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9254 = icmp eq i64 %argc, 1
  br i1 %t9254, label %argok2282, label %arityerr2281
arityerr2281:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.639)
  unreachable
argok2282:
  %t9255 = call i64 @rt_bytevector_p(i64 %a0)
  %t9256 = icmp ne i64 %t9255, 1
  br i1 %t9256, label %then2283, label %else2284
then2283:
  %t9257 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t9257)
  %t9258 = and i64 %t9257, -8
  %t9259 = inttoptr i64 %t9258 to ptr
  %t9260 = load i64, ptr %t9259
  %t9261 = inttoptr i64 %t9260 to ptr
  %t9262 = call fastcc i64%t9261(i64 %t9257, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9263 = load i64, ptr @"emit.internal:%make-binary-port"
  %t9264 = musttail call fastcc i64 @"emit.internal:code:%make-binary-port"(i64 %t9263, i64 4, i64 257, i64 %t9262, i64 0, i64 257, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9264
else2284:
  %t9265 = load i64, ptr @.sym.slot.641
  %t9266 = icmp eq i64 %t9265, 0
  br i1 %t9266, label %intern2285, label %interned2286
intern2285:
  %t9267 = call i64 @rt_intern(ptr @.str.sym.640)
  store i64 %t9267, ptr @.sym.slot.641
  br label %interned2286
interned2286:
  %t9268 = phi i64 [ %t9265, %else2284 ], [ %t9267, %intern2285 ]
  %t9269 = ptrtoint ptr @.str.obj.643 to i64
  %t9270 = or i64 %t9269, 7
  %t9271 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9271)
  %t9272 = and i64 %t9271, -8
  %t9273 = inttoptr i64 %t9272 to ptr
  %t9274 = load i64, ptr %t9273
  %t9275 = inttoptr i64 %t9274 to ptr
  %t9276 = musttail call fastcc i64 %t9275(i64 %t9271, i64 3, i64 %t9268, i64 %t9270, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9276
}

define fastcc i64 @"scheme.base:code:open-output-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9280 = icmp eq i64 %argc, 0
  br i1 %t9280, label %argok2288, label %arityerr2287
arityerr2287:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.645)
  unreachable
argok2288:
  %t9281 = call i64 @rt_make_bytevector(i64 128, i64 0)
  %t9282 = load i64, ptr @"emit.internal:%make-binary-port"
  %t9283 = musttail call fastcc i64 @"emit.internal:code:%make-binary-port"(i64 %t9282, i64 4, i64 1, i64 %t9281, i64 0, i64 257, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9283
}

define fastcc i64 @"scheme.base:code:get-output-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9287 = icmp eq i64 %argc, 1
  br i1 %t9287, label %argok2290, label %arityerr2289
arityerr2289:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.647)
  unreachable
argok2290:
  %t9288 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t9288)
  %t9289 = and i64 %t9288, -8
  %t9290 = inttoptr i64 %t9289 to ptr
  %t9291 = load i64, ptr %t9290
  %t9292 = inttoptr i64 %t9291 to ptr
  %t9293 = call fastcc i64%t9292(i64 %t9288, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9294 = icmp ne i64 %t9293, 1
  br i1 %t9294, label %then2291, label %else2292
then2291:
  %t9295 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t9296 = icmp ne i64 %t9295, 1
  br i1 %t9296, label %then2294, label %else2295
then2294:
  %t9297 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t9298 = call i64 @rt_eq_p(i64 %t9297, i64 257)
  br label %merge2296
else2295:
  br label %merge2296
merge2296:
  %t9299 = phi i64 [ %t9298, %then2294 ], [ 1, %else2295 ]
  br label %merge2293
else2292:
  br label %merge2293
merge2293:
  %t9300 = phi i64 [ %t9299, %merge2296 ], [ 1, %else2292 ]
  %t9301 = icmp ne i64 %t9300, 1
  br i1 %t9301, label %then2297, label %else2298
then2297:
  %t9302 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t9303 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t9304 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t9304)
  %t9305 = and i64 %t9304, -8
  %t9306 = inttoptr i64 %t9305 to ptr
  %t9307 = load i64, ptr %t9306
  %t9308 = inttoptr i64 %t9307 to ptr
  %t9309 = musttail call fastcc i64 %t9308(i64 %t9304, i64 3, i64 %t9302, i64 0, i64 %t9303, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9309
else2298:
  %t9310 = load i64, ptr @.sym.slot.649
  %t9311 = icmp eq i64 %t9310, 0
  br i1 %t9311, label %intern2299, label %interned2300
intern2299:
  %t9312 = call i64 @rt_intern(ptr @.str.sym.648)
  store i64 %t9312, ptr @.sym.slot.649
  br label %interned2300
interned2300:
  %t9313 = phi i64 [ %t9310, %else2298 ], [ %t9312, %intern2299 ]
  %t9314 = ptrtoint ptr @.str.obj.651 to i64
  %t9315 = or i64 %t9314, 7
  %t9316 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9316)
  %t9317 = and i64 %t9316, -8
  %t9318 = inttoptr i64 %t9317 to ptr
  %t9319 = load i64, ptr %t9318
  %t9320 = inttoptr i64 %t9319 to ptr
  %t9321 = musttail call fastcc i64 %t9320(i64 %t9316, i64 3, i64 %t9313, i64 %t9315, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9321
}

define fastcc i64 @"scheme.base:code:%byte-at-eof?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9325 = icmp eq i64 %argc, 1
  br i1 %t9325, label %argok2302, label %arityerr2301
arityerr2301:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.653)
  unreachable
argok2302:
  %t9326 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t9327 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t9328 = call i64 @rt_bytevector_length(i64 %t9327)
  %t9329 = or i64 %t9328, %t9326
  %t9330 = and i64 %t9329, 7
  %t9331 = icmp eq i64 %t9330, 0
  br i1 %t9331, label %fixfast2303, label %fixslow2304
fixfast2303:
  %t9332 = icmp slt i64 %t9328, %t9326
  %t9333 = select i1 %t9332, i64 257, i64 1
  br label %fixmerge2305
fixslow2304:
  %t9334 = call i64 @rt_lt(i64 %t9328, i64 %t9326)
  br label %fixmerge2305
fixmerge2305:
  %t9335 = phi i64 [ %t9333, %fixfast2303 ], [ %t9334, %fixslow2304 ]
  %t9336 = icmp ne i64 %t9335, 1
  br i1 %t9336, label %then2306, label %else2307
then2306:
  ret i64 257
else2307:
  %t9337 = or i64 %t9326, %t9328
  %t9338 = and i64 %t9337, 7
  %t9339 = icmp eq i64 %t9338, 0
  br i1 %t9339, label %fixfast2308, label %fixslow2309
fixfast2308:
  %t9340 = icmp eq i64 %t9326, %t9328
  %t9341 = select i1 %t9340, i64 257, i64 1
  br label %fixmerge2310
fixslow2309:
  %t9342 = call i64 @rt_num_eq(i64 %t9326, i64 %t9328)
  br label %fixmerge2310
fixmerge2310:
  %t9343 = phi i64 [ %t9341, %fixfast2308 ], [ %t9342, %fixslow2309 ]
  ret i64 %t9343
}

define fastcc i64 @"scheme.base:code:read-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9347 = icmp sge i64 %argc, 0
  br i1 %t9347, label %argok2312, label %arityerr2311
arityerr2311:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.655)
  unreachable
argok2312:
  %t9348 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9348
  %t9349 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9349
  %t9350 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9350
  %t9351 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9351
  %t9352 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9352
  %t9353 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9353
  %t9354 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9354
  %t9355 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9355
  %t9356 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t9357 = load i64, ptr @.sym.slot.657
  %t9358 = icmp eq i64 %t9357, 0
  br i1 %t9358, label %intern2313, label %interned2314
intern2313:
  %t9359 = call i64 @rt_intern(ptr @.str.sym.656)
  store i64 %t9359, ptr @.sym.slot.657
  br label %interned2314
interned2314:
  %t9360 = phi i64 [ %t9357, %argok2312 ], [ %t9359, %intern2313 ]
  %t9361 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t9361)
  %t9362 = and i64 %t9361, -8
  %t9363 = inttoptr i64 %t9362 to ptr
  %t9364 = load i64, ptr %t9363
  %t9365 = inttoptr i64 %t9364 to ptr
  %t9366 = call fastcc i64%t9365(i64 %t9361, i64 2, i64 %t9356, i64 %t9360, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9367 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t9367)
  %t9368 = and i64 %t9367, -8
  %t9369 = inttoptr i64 %t9368 to ptr
  %t9370 = load i64, ptr %t9369
  %t9371 = inttoptr i64 %t9370 to ptr
  %t9372 = call fastcc i64%t9371(i64 %t9367, i64 1, i64 %t9366, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9373 = icmp ne i64 %t9372, 1
  br i1 %t9373, label %then2315, label %else2316
then2315:
  %t9374 = call i64 @rt_eof_object()
  ret i64 %t9374
else2316:
  %t9375 = call i64 @rt_record_ref(i64 %t9366, i64 24)
  %t9376 = or i64 %t9375, 8
  %t9377 = and i64 %t9376, 7
  %t9378 = icmp eq i64 %t9377, 0
  br i1 %t9378, label %fixfast2317, label %fixslow2318
fixfast2317:
  %t9379 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9375, i64 8)
  %t9380 = extractvalue {i64, i1} %t9379, 0
  %t9381 = extractvalue {i64, i1} %t9379, 1
  br i1 %t9381, label %fixslow2318, label %fixmerge2319
fixslow2318:
  %t9382 = call i64 @rt_add(i64 %t9375, i64 8)
  br label %fixmerge2319
fixmerge2319:
  %t9383 = phi i64 [ %t9380, %fixfast2317 ], [ %t9382, %fixslow2318 ]
  %t9384 = call i64 @rt_record_set(i64 %t9366, i64 24, i64 %t9383)
  %t9385 = call i64 @rt_record_ref(i64 %t9366, i64 16)
  %t9386 = call i64 @rt_bytevector_u8_ref(i64 %t9385, i64 %t9375)
  ret i64 %t9386
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9387 = load i64, ptr @.sym.slot.657
  %t9388 = icmp eq i64 %t9387, 0
  br i1 %t9388, label %intern2320, label %interned2321
intern2320:
  %t9389 = call i64 @rt_intern(ptr @.str.sym.656)
  store i64 %t9389, ptr @.sym.slot.657
  br label %interned2321
interned2321:
  %t9390 = phi i64 [ %t9387, %entry ], [ %t9389, %intern2320 ]
  %t9391 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t9391)
  %t9392 = and i64 %t9391, -8
  %t9393 = inttoptr i64 %t9392 to ptr
  %t9394 = load i64, ptr %t9393
  %t9395 = inttoptr i64 %t9394 to ptr
  %t9396 = call fastcc i64%t9395(i64 %t9391, i64 2, i64 2, i64 %t9390, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9397 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t9397)
  %t9398 = and i64 %t9397, -8
  %t9399 = inttoptr i64 %t9398 to ptr
  %t9400 = load i64, ptr %t9399
  %t9401 = inttoptr i64 %t9400 to ptr
  %t9402 = call fastcc i64%t9401(i64 %t9397, i64 1, i64 %t9396, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9403 = icmp ne i64 %t9402, 1
  br i1 %t9403, label %then2322, label %else2323
then2322:
  %t9404 = call i64 @rt_eof_object()
  ret i64 %t9404
else2323:
  %t9405 = call i64 @rt_record_ref(i64 %t9396, i64 24)
  %t9406 = or i64 %t9405, 8
  %t9407 = and i64 %t9406, 7
  %t9408 = icmp eq i64 %t9407, 0
  br i1 %t9408, label %fixfast2324, label %fixslow2325
fixfast2324:
  %t9409 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9405, i64 8)
  %t9410 = extractvalue {i64, i1} %t9409, 0
  %t9411 = extractvalue {i64, i1} %t9409, 1
  br i1 %t9411, label %fixslow2325, label %fixmerge2326
fixslow2325:
  %t9412 = call i64 @rt_add(i64 %t9405, i64 8)
  br label %fixmerge2326
fixmerge2326:
  %t9413 = phi i64 [ %t9410, %fixfast2324 ], [ %t9412, %fixslow2325 ]
  %t9414 = call i64 @rt_record_set(i64 %t9396, i64 24, i64 %t9413)
  %t9415 = call i64 @rt_record_ref(i64 %t9396, i64 16)
  %t9416 = call i64 @rt_bytevector_u8_ref(i64 %t9415, i64 %t9405)
  ret i64 %t9416
}

define fastcc i64 @"scheme.base:code:peek-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9420 = icmp sge i64 %argc, 0
  br i1 %t9420, label %argok2328, label %arityerr2327
arityerr2327:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.659)
  unreachable
argok2328:
  %t9421 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9421
  %t9422 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9422
  %t9423 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9423
  %t9424 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9424
  %t9425 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9425
  %t9426 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9426
  %t9427 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9427
  %t9428 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9428
  %t9429 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t9430 = load i64, ptr @.sym.slot.661
  %t9431 = icmp eq i64 %t9430, 0
  br i1 %t9431, label %intern2329, label %interned2330
intern2329:
  %t9432 = call i64 @rt_intern(ptr @.str.sym.660)
  store i64 %t9432, ptr @.sym.slot.661
  br label %interned2330
interned2330:
  %t9433 = phi i64 [ %t9430, %argok2328 ], [ %t9432, %intern2329 ]
  %t9434 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t9434)
  %t9435 = and i64 %t9434, -8
  %t9436 = inttoptr i64 %t9435 to ptr
  %t9437 = load i64, ptr %t9436
  %t9438 = inttoptr i64 %t9437 to ptr
  %t9439 = call fastcc i64%t9438(i64 %t9434, i64 2, i64 %t9429, i64 %t9433, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9440 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t9440)
  %t9441 = and i64 %t9440, -8
  %t9442 = inttoptr i64 %t9441 to ptr
  %t9443 = load i64, ptr %t9442
  %t9444 = inttoptr i64 %t9443 to ptr
  %t9445 = call fastcc i64%t9444(i64 %t9440, i64 1, i64 %t9439, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9446 = icmp ne i64 %t9445, 1
  br i1 %t9446, label %then2331, label %else2332
then2331:
  %t9447 = call i64 @rt_eof_object()
  ret i64 %t9447
else2332:
  %t9448 = call i64 @rt_record_ref(i64 %t9439, i64 16)
  %t9449 = call i64 @rt_record_ref(i64 %t9439, i64 24)
  %t9450 = call i64 @rt_bytevector_u8_ref(i64 %t9448, i64 %t9449)
  ret i64 %t9450
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cpeek-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9451 = load i64, ptr @.sym.slot.661
  %t9452 = icmp eq i64 %t9451, 0
  br i1 %t9452, label %intern2333, label %interned2334
intern2333:
  %t9453 = call i64 @rt_intern(ptr @.str.sym.660)
  store i64 %t9453, ptr @.sym.slot.661
  br label %interned2334
interned2334:
  %t9454 = phi i64 [ %t9451, %entry ], [ %t9453, %intern2333 ]
  %t9455 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t9455)
  %t9456 = and i64 %t9455, -8
  %t9457 = inttoptr i64 %t9456 to ptr
  %t9458 = load i64, ptr %t9457
  %t9459 = inttoptr i64 %t9458 to ptr
  %t9460 = call fastcc i64%t9459(i64 %t9455, i64 2, i64 2, i64 %t9454, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9461 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t9461)
  %t9462 = and i64 %t9461, -8
  %t9463 = inttoptr i64 %t9462 to ptr
  %t9464 = load i64, ptr %t9463
  %t9465 = inttoptr i64 %t9464 to ptr
  %t9466 = call fastcc i64%t9465(i64 %t9461, i64 1, i64 %t9460, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9467 = icmp ne i64 %t9466, 1
  br i1 %t9467, label %then2335, label %else2336
then2335:
  %t9468 = call i64 @rt_eof_object()
  ret i64 %t9468
else2336:
  %t9469 = call i64 @rt_record_ref(i64 %t9460, i64 16)
  %t9470 = call i64 @rt_record_ref(i64 %t9460, i64 24)
  %t9471 = call i64 @rt_bytevector_u8_ref(i64 %t9469, i64 %t9470)
  ret i64 %t9471
}

define fastcc i64 @"scheme.base:code:read-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9475 = icmp sge i64 %argc, 1
  br i1 %t9475, label %argok2338, label %arityerr2337
arityerr2337:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.663)
  unreachable
argok2338:
  %t9476 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9476
  %t9477 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9477
  %t9478 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9478
  %t9479 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9479
  %t9480 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9480
  %t9481 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9481
  %t9482 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9482
  %t9483 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9483
  %t9484 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t9485 = load i64, ptr @.sym.slot.665
  %t9486 = icmp eq i64 %t9485, 0
  br i1 %t9486, label %intern2339, label %interned2340
intern2339:
  %t9487 = call i64 @rt_intern(ptr @.str.sym.664)
  store i64 %t9487, ptr @.sym.slot.665
  br label %interned2340
interned2340:
  %t9488 = phi i64 [ %t9485, %argok2338 ], [ %t9487, %intern2339 ]
  %t9489 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t9489)
  %t9490 = and i64 %t9489, -8
  %t9491 = inttoptr i64 %t9490 to ptr
  %t9492 = load i64, ptr %t9491
  %t9493 = inttoptr i64 %t9492 to ptr
  %t9494 = call fastcc i64%t9493(i64 %t9489, i64 2, i64 %t9484, i64 %t9488, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9495 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t9495)
  %t9496 = and i64 %t9495, -8
  %t9497 = inttoptr i64 %t9496 to ptr
  %t9498 = load i64, ptr %t9497
  %t9499 = inttoptr i64 %t9498 to ptr
  %t9500 = call fastcc i64%t9499(i64 %t9495, i64 1, i64 %t9494, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9501 = icmp ne i64 %t9500, 1
  br i1 %t9501, label %then2341, label %else2342
then2341:
  %t9502 = call i64 @rt_eof_object()
  ret i64 %t9502
else2342:
  %t9503 = call i64 @rt_record_ref(i64 %t9494, i64 16)
  %t9504 = call i64 @rt_record_ref(i64 %t9494, i64 24)
  %t9505 = or i64 %t9504, %a0
  %t9506 = and i64 %t9505, 7
  %t9507 = icmp eq i64 %t9506, 0
  br i1 %t9507, label %fixfast2343, label %fixslow2344
fixfast2343:
  %t9508 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9504, i64 %a0)
  %t9509 = extractvalue {i64, i1} %t9508, 0
  %t9510 = extractvalue {i64, i1} %t9508, 1
  br i1 %t9510, label %fixslow2344, label %fixmerge2345
fixslow2344:
  %t9511 = call i64 @rt_add(i64 %t9504, i64 %a0)
  br label %fixmerge2345
fixmerge2345:
  %t9512 = phi i64 [ %t9509, %fixfast2343 ], [ %t9511, %fixslow2344 ]
  %t9513 = call i64 @rt_bytevector_length(i64 %t9503)
  %t9514 = load i64, ptr @"scheme.base:min"
  call void @rt_check_callable(i64 %t9514)
  %t9515 = and i64 %t9514, -8
  %t9516 = inttoptr i64 %t9515 to ptr
  %t9517 = load i64, ptr %t9516
  %t9518 = inttoptr i64 %t9517 to ptr
  %t9519 = call fastcc i64%t9518(i64 %t9514, i64 2, i64 %t9512, i64 %t9513, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9520 = call i64 @rt_record_set(i64 %t9494, i64 24, i64 %t9519)
  %t9521 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t9521)
  %t9522 = and i64 %t9521, -8
  %t9523 = inttoptr i64 %t9522 to ptr
  %t9524 = load i64, ptr %t9523
  %t9525 = inttoptr i64 %t9524 to ptr
  %t9526 = musttail call fastcc i64 %t9525(i64 %t9521, i64 3, i64 %t9503, i64 %t9504, i64 %t9519, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9526
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9527 = load i64, ptr @.sym.slot.665
  %t9528 = icmp eq i64 %t9527, 0
  br i1 %t9528, label %intern2346, label %interned2347
intern2346:
  %t9529 = call i64 @rt_intern(ptr @.str.sym.664)
  store i64 %t9529, ptr @.sym.slot.665
  br label %interned2347
interned2347:
  %t9530 = phi i64 [ %t9527, %entry ], [ %t9529, %intern2346 ]
  %t9531 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t9531)
  %t9532 = and i64 %t9531, -8
  %t9533 = inttoptr i64 %t9532 to ptr
  %t9534 = load i64, ptr %t9533
  %t9535 = inttoptr i64 %t9534 to ptr
  %t9536 = call fastcc i64%t9535(i64 %t9531, i64 2, i64 2, i64 %t9530, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9537 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t9537)
  %t9538 = and i64 %t9537, -8
  %t9539 = inttoptr i64 %t9538 to ptr
  %t9540 = load i64, ptr %t9539
  %t9541 = inttoptr i64 %t9540 to ptr
  %t9542 = call fastcc i64%t9541(i64 %t9537, i64 1, i64 %t9536, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9543 = icmp ne i64 %t9542, 1
  br i1 %t9543, label %then2348, label %else2349
then2348:
  %t9544 = call i64 @rt_eof_object()
  ret i64 %t9544
else2349:
  %t9545 = call i64 @rt_record_ref(i64 %t9536, i64 16)
  %t9546 = call i64 @rt_record_ref(i64 %t9536, i64 24)
  %t9547 = or i64 %t9546, %a0
  %t9548 = and i64 %t9547, 7
  %t9549 = icmp eq i64 %t9548, 0
  br i1 %t9549, label %fixfast2350, label %fixslow2351
fixfast2350:
  %t9550 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9546, i64 %a0)
  %t9551 = extractvalue {i64, i1} %t9550, 0
  %t9552 = extractvalue {i64, i1} %t9550, 1
  br i1 %t9552, label %fixslow2351, label %fixmerge2352
fixslow2351:
  %t9553 = call i64 @rt_add(i64 %t9546, i64 %a0)
  br label %fixmerge2352
fixmerge2352:
  %t9554 = phi i64 [ %t9551, %fixfast2350 ], [ %t9553, %fixslow2351 ]
  %t9555 = call i64 @rt_bytevector_length(i64 %t9545)
  %t9556 = load i64, ptr @"scheme.base:min"
  call void @rt_check_callable(i64 %t9556)
  %t9557 = and i64 %t9556, -8
  %t9558 = inttoptr i64 %t9557 to ptr
  %t9559 = load i64, ptr %t9558
  %t9560 = inttoptr i64 %t9559 to ptr
  %t9561 = call fastcc i64%t9560(i64 %t9556, i64 2, i64 %t9554, i64 %t9555, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9562 = call i64 @rt_record_set(i64 %t9536, i64 24, i64 %t9561)
  %t9563 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t9563)
  %t9564 = and i64 %t9563, -8
  %t9565 = inttoptr i64 %t9564 to ptr
  %t9566 = load i64, ptr %t9565
  %t9567 = inttoptr i64 %t9566 to ptr
  %t9568 = musttail call fastcc i64 %t9567(i64 %t9563, i64 3, i64 %t9545, i64 %t9546, i64 %t9561, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9568
}

define fastcc i64 @"scheme.base:code:read-bytevector!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9572 = icmp sge i64 %argc, 1
  br i1 %t9572, label %argok2354, label %arityerr2353
arityerr2353:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.667)
  unreachable
argok2354:
  %t9573 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9573
  %t9574 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9574
  %t9575 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9575
  %t9576 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9576
  %t9577 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9577
  %t9578 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9578
  %t9579 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9579
  %t9580 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9580
  %t9581 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t9582 = call i64 @rt_pair_p(i64 %t9581)
  %t9583 = icmp ne i64 %t9582, 1
  br i1 %t9583, label %then2355, label %else2356
then2355:
  %t9584 = call i64 @rt_car(i64 %t9581)
  %t9585 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t9585)
  %t9586 = and i64 %t9585, -8
  %t9587 = inttoptr i64 %t9586 to ptr
  %t9588 = load i64, ptr %t9587
  %t9589 = inttoptr i64 %t9588 to ptr
  %t9590 = call fastcc i64%t9589(i64 %t9585, i64 1, i64 %t9584, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2357
else2356:
  br label %merge2357
merge2357:
  %t9591 = phi i64 [ %t9590, %then2355 ], [ 2, %else2356 ]
  %t9592 = load i64, ptr @.sym.slot.669
  %t9593 = icmp eq i64 %t9592, 0
  br i1 %t9593, label %intern2358, label %interned2359
intern2358:
  %t9594 = call i64 @rt_intern(ptr @.str.sym.668)
  store i64 %t9594, ptr @.sym.slot.669
  br label %interned2359
interned2359:
  %t9595 = phi i64 [ %t9592, %merge2357 ], [ %t9594, %intern2358 ]
  %t9596 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t9596)
  %t9597 = and i64 %t9596, -8
  %t9598 = inttoptr i64 %t9597 to ptr
  %t9599 = load i64, ptr %t9598
  %t9600 = inttoptr i64 %t9599 to ptr
  %t9601 = call fastcc i64%t9600(i64 %t9596, i64 2, i64 %t9591, i64 %t9595, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9602 = load i64, ptr @.sym.slot.669
  %t9603 = icmp eq i64 %t9602, 0
  br i1 %t9603, label %intern2360, label %interned2361
intern2360:
  %t9604 = call i64 @rt_intern(ptr @.str.sym.668)
  store i64 %t9604, ptr @.sym.slot.669
  br label %interned2361
interned2361:
  %t9605 = phi i64 [ %t9602, %interned2359 ], [ %t9604, %intern2360 ]
  %t9606 = load i64, ptr @"scheme.base:%byte-range"
  call void @rt_check_callable(i64 %t9606)
  %t9607 = and i64 %t9606, -8
  %t9608 = inttoptr i64 %t9607 to ptr
  %t9609 = load i64, ptr %t9608
  %t9610 = inttoptr i64 %t9609 to ptr
  %t9611 = call fastcc i64%t9610(i64 %t9606, i64 3, i64 %t9605, i64 %a0, i64 %t9581, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9612 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t9612)
  %t9613 = and i64 %t9612, -8
  %t9614 = inttoptr i64 %t9613 to ptr
  %t9615 = load i64, ptr %t9614
  %t9616 = inttoptr i64 %t9615 to ptr
  %t9617 = call fastcc i64%t9616(i64 %t9612, i64 1, i64 %t9601, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9618 = icmp ne i64 %t9617, 1
  br i1 %t9618, label %then2362, label %else2363
then2362:
  %t9619 = call i64 @rt_car(i64 %t9611)
  %t9620 = call i64 @rt_cdr(i64 %t9611)
  %t9621 = or i64 %t9619, %t9620
  %t9622 = and i64 %t9621, 7
  %t9623 = icmp eq i64 %t9622, 0
  br i1 %t9623, label %fixfast2365, label %fixslow2366
fixfast2365:
  %t9624 = icmp slt i64 %t9619, %t9620
  %t9625 = select i1 %t9624, i64 257, i64 1
  br label %fixmerge2367
fixslow2366:
  %t9626 = call i64 @rt_lt(i64 %t9619, i64 %t9620)
  br label %fixmerge2367
fixmerge2367:
  %t9627 = phi i64 [ %t9625, %fixfast2365 ], [ %t9626, %fixslow2366 ]
  br label %merge2364
else2363:
  br label %merge2364
merge2364:
  %t9628 = phi i64 [ %t9627, %fixmerge2367 ], [ 1, %else2363 ]
  %t9629 = icmp ne i64 %t9628, 1
  br i1 %t9629, label %then2368, label %else2369
then2368:
  %t9630 = call i64 @rt_eof_object()
  ret i64 %t9630
else2369:
  %t9631 = call i64 @rt_record_ref(i64 %t9601, i64 16)
  %t9632 = call i64 @rt_record_ref(i64 %t9601, i64 24)
  %t9633 = call i64 @rt_cdr(i64 %t9611)
  %t9634 = call i64 @rt_car(i64 %t9611)
  %t9635 = or i64 %t9633, %t9634
  %t9636 = and i64 %t9635, 7
  %t9637 = icmp eq i64 %t9636, 0
  br i1 %t9637, label %fixfast2370, label %fixslow2371
fixfast2370:
  %t9638 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t9633, i64 %t9634)
  %t9639 = extractvalue {i64, i1} %t9638, 0
  %t9640 = extractvalue {i64, i1} %t9638, 1
  br i1 %t9640, label %fixslow2371, label %fixmerge2372
fixslow2371:
  %t9641 = call i64 @rt_sub(i64 %t9633, i64 %t9634)
  br label %fixmerge2372
fixmerge2372:
  %t9642 = phi i64 [ %t9639, %fixfast2370 ], [ %t9641, %fixslow2371 ]
  %t9643 = call i64 @rt_bytevector_length(i64 %t9631)
  %t9644 = or i64 %t9643, %t9632
  %t9645 = and i64 %t9644, 7
  %t9646 = icmp eq i64 %t9645, 0
  br i1 %t9646, label %fixfast2373, label %fixslow2374
fixfast2373:
  %t9647 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t9643, i64 %t9632)
  %t9648 = extractvalue {i64, i1} %t9647, 0
  %t9649 = extractvalue {i64, i1} %t9647, 1
  br i1 %t9649, label %fixslow2374, label %fixmerge2375
fixslow2374:
  %t9650 = call i64 @rt_sub(i64 %t9643, i64 %t9632)
  br label %fixmerge2375
fixmerge2375:
  %t9651 = phi i64 [ %t9648, %fixfast2373 ], [ %t9650, %fixslow2374 ]
  %t9652 = load i64, ptr @"scheme.base:min"
  call void @rt_check_callable(i64 %t9652)
  %t9653 = and i64 %t9652, -8
  %t9654 = inttoptr i64 %t9653 to ptr
  %t9655 = load i64, ptr %t9654
  %t9656 = inttoptr i64 %t9655 to ptr
  %t9657 = call fastcc i64%t9656(i64 %t9652, i64 2, i64 %t9642, i64 %t9651, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9658 = call i64 @rt_car(i64 %t9611)
  %t9659 = or i64 %t9632, %t9657
  %t9660 = and i64 %t9659, 7
  %t9661 = icmp eq i64 %t9660, 0
  br i1 %t9661, label %fixfast2376, label %fixslow2377
fixfast2376:
  %t9662 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9632, i64 %t9657)
  %t9663 = extractvalue {i64, i1} %t9662, 0
  %t9664 = extractvalue {i64, i1} %t9662, 1
  br i1 %t9664, label %fixslow2377, label %fixmerge2378
fixslow2377:
  %t9665 = call i64 @rt_add(i64 %t9632, i64 %t9657)
  br label %fixmerge2378
fixmerge2378:
  %t9666 = phi i64 [ %t9663, %fixfast2376 ], [ %t9665, %fixslow2377 ]
  %t9667 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t9667)
  %t9668 = and i64 %t9667, -8
  %t9669 = inttoptr i64 %t9668 to ptr
  %t9670 = load i64, ptr %t9669
  %t9671 = inttoptr i64 %t9670 to ptr
  %t9672 = call fastcc i64%t9671(i64 %t9667, i64 5, i64 %a0, i64 %t9658, i64 %t9631, i64 %t9632, i64 %t9666, i64 0, i64 0, i64 0, ptr null)
  %t9673 = or i64 %t9632, %t9657
  %t9674 = and i64 %t9673, 7
  %t9675 = icmp eq i64 %t9674, 0
  br i1 %t9675, label %fixfast2379, label %fixslow2380
fixfast2379:
  %t9676 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9632, i64 %t9657)
  %t9677 = extractvalue {i64, i1} %t9676, 0
  %t9678 = extractvalue {i64, i1} %t9676, 1
  br i1 %t9678, label %fixslow2380, label %fixmerge2381
fixslow2380:
  %t9679 = call i64 @rt_add(i64 %t9632, i64 %t9657)
  br label %fixmerge2381
fixmerge2381:
  %t9680 = phi i64 [ %t9677, %fixfast2379 ], [ %t9679, %fixslow2380 ]
  %t9681 = call i64 @rt_record_set(i64 %t9601, i64 24, i64 %t9680)
  ret i64 %t9657
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-bytevector!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9682 = call i64 @rt_pair_p(i64 2)
  %t9683 = icmp ne i64 %t9682, 1
  br i1 %t9683, label %then2382, label %else2383
then2382:
  %t9684 = call i64 @rt_car(i64 2)
  %t9685 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t9685)
  %t9686 = and i64 %t9685, -8
  %t9687 = inttoptr i64 %t9686 to ptr
  %t9688 = load i64, ptr %t9687
  %t9689 = inttoptr i64 %t9688 to ptr
  %t9690 = call fastcc i64%t9689(i64 %t9685, i64 1, i64 %t9684, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2384
else2383:
  br label %merge2384
merge2384:
  %t9691 = phi i64 [ %t9690, %then2382 ], [ 2, %else2383 ]
  %t9692 = load i64, ptr @.sym.slot.669
  %t9693 = icmp eq i64 %t9692, 0
  br i1 %t9693, label %intern2385, label %interned2386
intern2385:
  %t9694 = call i64 @rt_intern(ptr @.str.sym.668)
  store i64 %t9694, ptr @.sym.slot.669
  br label %interned2386
interned2386:
  %t9695 = phi i64 [ %t9692, %merge2384 ], [ %t9694, %intern2385 ]
  %t9696 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t9696)
  %t9697 = and i64 %t9696, -8
  %t9698 = inttoptr i64 %t9697 to ptr
  %t9699 = load i64, ptr %t9698
  %t9700 = inttoptr i64 %t9699 to ptr
  %t9701 = call fastcc i64%t9700(i64 %t9696, i64 2, i64 %t9691, i64 %t9695, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9702 = load i64, ptr @.sym.slot.669
  %t9703 = icmp eq i64 %t9702, 0
  br i1 %t9703, label %intern2387, label %interned2388
intern2387:
  %t9704 = call i64 @rt_intern(ptr @.str.sym.668)
  store i64 %t9704, ptr @.sym.slot.669
  br label %interned2388
interned2388:
  %t9705 = phi i64 [ %t9702, %interned2386 ], [ %t9704, %intern2387 ]
  %t9706 = load i64, ptr @"scheme.base:%byte-range"
  call void @rt_check_callable(i64 %t9706)
  %t9707 = and i64 %t9706, -8
  %t9708 = inttoptr i64 %t9707 to ptr
  %t9709 = load i64, ptr %t9708
  %t9710 = inttoptr i64 %t9709 to ptr
  %t9711 = call fastcc i64%t9710(i64 %t9706, i64 3, i64 %t9705, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9712 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t9712)
  %t9713 = and i64 %t9712, -8
  %t9714 = inttoptr i64 %t9713 to ptr
  %t9715 = load i64, ptr %t9714
  %t9716 = inttoptr i64 %t9715 to ptr
  %t9717 = call fastcc i64%t9716(i64 %t9712, i64 1, i64 %t9701, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9718 = icmp ne i64 %t9717, 1
  br i1 %t9718, label %then2389, label %else2390
then2389:
  %t9719 = call i64 @rt_car(i64 %t9711)
  %t9720 = call i64 @rt_cdr(i64 %t9711)
  %t9721 = or i64 %t9719, %t9720
  %t9722 = and i64 %t9721, 7
  %t9723 = icmp eq i64 %t9722, 0
  br i1 %t9723, label %fixfast2392, label %fixslow2393
fixfast2392:
  %t9724 = icmp slt i64 %t9719, %t9720
  %t9725 = select i1 %t9724, i64 257, i64 1
  br label %fixmerge2394
fixslow2393:
  %t9726 = call i64 @rt_lt(i64 %t9719, i64 %t9720)
  br label %fixmerge2394
fixmerge2394:
  %t9727 = phi i64 [ %t9725, %fixfast2392 ], [ %t9726, %fixslow2393 ]
  br label %merge2391
else2390:
  br label %merge2391
merge2391:
  %t9728 = phi i64 [ %t9727, %fixmerge2394 ], [ 1, %else2390 ]
  %t9729 = icmp ne i64 %t9728, 1
  br i1 %t9729, label %then2395, label %else2396
then2395:
  %t9730 = call i64 @rt_eof_object()
  ret i64 %t9730
else2396:
  %t9731 = call i64 @rt_record_ref(i64 %t9701, i64 16)
  %t9732 = call i64 @rt_record_ref(i64 %t9701, i64 24)
  %t9733 = call i64 @rt_cdr(i64 %t9711)
  %t9734 = call i64 @rt_car(i64 %t9711)
  %t9735 = or i64 %t9733, %t9734
  %t9736 = and i64 %t9735, 7
  %t9737 = icmp eq i64 %t9736, 0
  br i1 %t9737, label %fixfast2397, label %fixslow2398
fixfast2397:
  %t9738 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t9733, i64 %t9734)
  %t9739 = extractvalue {i64, i1} %t9738, 0
  %t9740 = extractvalue {i64, i1} %t9738, 1
  br i1 %t9740, label %fixslow2398, label %fixmerge2399
fixslow2398:
  %t9741 = call i64 @rt_sub(i64 %t9733, i64 %t9734)
  br label %fixmerge2399
fixmerge2399:
  %t9742 = phi i64 [ %t9739, %fixfast2397 ], [ %t9741, %fixslow2398 ]
  %t9743 = call i64 @rt_bytevector_length(i64 %t9731)
  %t9744 = or i64 %t9743, %t9732
  %t9745 = and i64 %t9744, 7
  %t9746 = icmp eq i64 %t9745, 0
  br i1 %t9746, label %fixfast2400, label %fixslow2401
fixfast2400:
  %t9747 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t9743, i64 %t9732)
  %t9748 = extractvalue {i64, i1} %t9747, 0
  %t9749 = extractvalue {i64, i1} %t9747, 1
  br i1 %t9749, label %fixslow2401, label %fixmerge2402
fixslow2401:
  %t9750 = call i64 @rt_sub(i64 %t9743, i64 %t9732)
  br label %fixmerge2402
fixmerge2402:
  %t9751 = phi i64 [ %t9748, %fixfast2400 ], [ %t9750, %fixslow2401 ]
  %t9752 = load i64, ptr @"scheme.base:min"
  call void @rt_check_callable(i64 %t9752)
  %t9753 = and i64 %t9752, -8
  %t9754 = inttoptr i64 %t9753 to ptr
  %t9755 = load i64, ptr %t9754
  %t9756 = inttoptr i64 %t9755 to ptr
  %t9757 = call fastcc i64%t9756(i64 %t9752, i64 2, i64 %t9742, i64 %t9751, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9758 = call i64 @rt_car(i64 %t9711)
  %t9759 = or i64 %t9732, %t9757
  %t9760 = and i64 %t9759, 7
  %t9761 = icmp eq i64 %t9760, 0
  br i1 %t9761, label %fixfast2403, label %fixslow2404
fixfast2403:
  %t9762 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9732, i64 %t9757)
  %t9763 = extractvalue {i64, i1} %t9762, 0
  %t9764 = extractvalue {i64, i1} %t9762, 1
  br i1 %t9764, label %fixslow2404, label %fixmerge2405
fixslow2404:
  %t9765 = call i64 @rt_add(i64 %t9732, i64 %t9757)
  br label %fixmerge2405
fixmerge2405:
  %t9766 = phi i64 [ %t9763, %fixfast2403 ], [ %t9765, %fixslow2404 ]
  %t9767 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t9767)
  %t9768 = and i64 %t9767, -8
  %t9769 = inttoptr i64 %t9768 to ptr
  %t9770 = load i64, ptr %t9769
  %t9771 = inttoptr i64 %t9770 to ptr
  %t9772 = call fastcc i64%t9771(i64 %t9767, i64 5, i64 %a0, i64 %t9758, i64 %t9731, i64 %t9732, i64 %t9766, i64 0, i64 0, i64 0, ptr null)
  %t9773 = or i64 %t9732, %t9757
  %t9774 = and i64 %t9773, 7
  %t9775 = icmp eq i64 %t9774, 0
  br i1 %t9775, label %fixfast2406, label %fixslow2407
fixfast2406:
  %t9776 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9732, i64 %t9757)
  %t9777 = extractvalue {i64, i1} %t9776, 0
  %t9778 = extractvalue {i64, i1} %t9776, 1
  br i1 %t9778, label %fixslow2407, label %fixmerge2408
fixslow2407:
  %t9779 = call i64 @rt_add(i64 %t9732, i64 %t9757)
  br label %fixmerge2408
fixmerge2408:
  %t9780 = phi i64 [ %t9777, %fixfast2406 ], [ %t9779, %fixslow2407 ]
  %t9781 = call i64 @rt_record_set(i64 %t9701, i64 24, i64 %t9780)
  ret i64 %t9757
}

define fastcc i64 @"scheme.base:code:%byte-reserve!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9785 = icmp eq i64 %argc, 2
  br i1 %t9785, label %argok2410, label %arityerr2409
arityerr2409:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.671)
  unreachable
argok2410:
  %t9786 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t9787 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t9788 = or i64 %t9787, %a1
  %t9789 = and i64 %t9788, 7
  %t9790 = icmp eq i64 %t9789, 0
  br i1 %t9790, label %fixfast2411, label %fixslow2412
fixfast2411:
  %t9791 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9787, i64 %a1)
  %t9792 = extractvalue {i64, i1} %t9791, 0
  %t9793 = extractvalue {i64, i1} %t9791, 1
  br i1 %t9793, label %fixslow2412, label %fixmerge2413
fixslow2412:
  %t9794 = call i64 @rt_add(i64 %t9787, i64 %a1)
  br label %fixmerge2413
fixmerge2413:
  %t9795 = phi i64 [ %t9792, %fixfast2411 ], [ %t9794, %fixslow2412 ]
  %t9796 = call i64 @rt_bytevector_length(i64 %t9786)
  %t9797 = or i64 %t9796, %t9795
  %t9798 = and i64 %t9797, 7
  %t9799 = icmp eq i64 %t9798, 0
  br i1 %t9799, label %fixfast2414, label %fixslow2415
fixfast2414:
  %t9800 = icmp slt i64 %t9796, %t9795
  %t9801 = select i1 %t9800, i64 257, i64 1
  br label %fixmerge2416
fixslow2415:
  %t9802 = call i64 @rt_lt(i64 %t9796, i64 %t9795)
  br label %fixmerge2416
fixmerge2416:
  %t9803 = phi i64 [ %t9801, %fixfast2414 ], [ %t9802, %fixslow2415 ]
  %t9804 = icmp ne i64 %t9803, 1
  br i1 %t9804, label %then2417, label %else2418
then2417:
  %t9805 = call i64 @rt_bytevector_length(i64 %t9786)
  %t9806 = or i64 16, %t9805
  %t9807 = and i64 %t9806, 7
  %t9808 = icmp eq i64 %t9807, 0
  br i1 %t9808, label %fixfast2419, label %fixslow2420
fixfast2419:
  %t9809 = ashr i64 16, 3
  %t9810 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t9809, i64 %t9805)
  %t9811 = extractvalue {i64, i1} %t9810, 0
  %t9812 = extractvalue {i64, i1} %t9810, 1
  br i1 %t9812, label %fixslow2420, label %fixmerge2421
fixslow2420:
  %t9813 = call i64 @rt_mul(i64 16, i64 %t9805)
  br label %fixmerge2421
fixmerge2421:
  %t9814 = phi i64 [ %t9811, %fixfast2419 ], [ %t9813, %fixslow2420 ]
  %t9815 = load i64, ptr @"scheme.base:max"
  call void @rt_check_callable(i64 %t9815)
  %t9816 = and i64 %t9815, -8
  %t9817 = inttoptr i64 %t9816 to ptr
  %t9818 = load i64, ptr %t9817
  %t9819 = inttoptr i64 %t9818 to ptr
  %t9820 = call fastcc i64%t9819(i64 %t9815, i64 2, i64 %t9795, i64 %t9814, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9821 = call i64 @rt_make_bytevector(i64 %t9820, i64 0)
  %t9822 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t9822)
  %t9823 = and i64 %t9822, -8
  %t9824 = inttoptr i64 %t9823 to ptr
  %t9825 = load i64, ptr %t9824
  %t9826 = inttoptr i64 %t9825 to ptr
  %t9827 = call fastcc i64%t9826(i64 %t9822, i64 5, i64 %t9821, i64 0, i64 %t9786, i64 0, i64 %t9787, i64 0, i64 0, i64 0, ptr null)
  %t9828 = call i64 @rt_record_set(i64 %a0, i64 16, i64 %t9821)
  ret i64 %t9828
else2418:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:write-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9832 = icmp sge i64 %argc, 1
  br i1 %t9832, label %argok2423, label %arityerr2422
arityerr2422:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.673)
  unreachable
argok2423:
  %t9833 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9833
  %t9834 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9834
  %t9835 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9835
  %t9836 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9836
  %t9837 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9837
  %t9838 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9838
  %t9839 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9839
  %t9840 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9840
  %t9841 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t9842 = load i64, ptr @.sym.slot.675
  %t9843 = icmp eq i64 %t9842, 0
  br i1 %t9843, label %intern2424, label %interned2425
intern2424:
  %t9844 = call i64 @rt_intern(ptr @.str.sym.674)
  store i64 %t9844, ptr @.sym.slot.675
  br label %interned2425
interned2425:
  %t9845 = phi i64 [ %t9842, %argok2423 ], [ %t9844, %intern2424 ]
  %t9846 = load i64, ptr @"scheme.base:%binary-output-arg"
  call void @rt_check_callable(i64 %t9846)
  %t9847 = and i64 %t9846, -8
  %t9848 = inttoptr i64 %t9847 to ptr
  %t9849 = load i64, ptr %t9848
  %t9850 = inttoptr i64 %t9849 to ptr
  %t9851 = call fastcc i64%t9850(i64 %t9846, i64 2, i64 %t9841, i64 %t9845, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9852 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t9852)
  %t9853 = and i64 %t9852, -8
  %t9854 = inttoptr i64 %t9853 to ptr
  %t9855 = load i64, ptr %t9854
  %t9856 = inttoptr i64 %t9855 to ptr
  %t9857 = call fastcc i64%t9856(i64 %t9852, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9858 = icmp ne i64 %t9857, 1
  br i1 %t9858, label %then2426, label %else2427
then2426:
  %t9859 = or i64 0, %a0
  %t9860 = and i64 %t9859, 7
  %t9861 = icmp eq i64 %t9860, 0
  br i1 %t9861, label %fixfast2429, label %fixslow2430
fixfast2429:
  %t9862 = icmp slt i64 0, %a0
  %t9863 = select i1 %t9862, i64 257, i64 1
  br label %fixmerge2431
fixslow2430:
  %t9864 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge2431
fixmerge2431:
  %t9865 = phi i64 [ %t9863, %fixfast2429 ], [ %t9864, %fixslow2430 ]
  %t9866 = icmp ne i64 %t9865, 1
  br i1 %t9866, label %then2432, label %else2433
then2432:
  br label %merge2434
else2433:
  %t9867 = or i64 0, %a0
  %t9868 = and i64 %t9867, 7
  %t9869 = icmp eq i64 %t9868, 0
  br i1 %t9869, label %fixfast2435, label %fixslow2436
fixfast2435:
  %t9870 = icmp eq i64 0, %a0
  %t9871 = select i1 %t9870, i64 257, i64 1
  br label %fixmerge2437
fixslow2436:
  %t9872 = call i64 @rt_num_eq(i64 0, i64 %a0)
  br label %fixmerge2437
fixmerge2437:
  %t9873 = phi i64 [ %t9871, %fixfast2435 ], [ %t9872, %fixslow2436 ]
  br label %merge2434
merge2434:
  %t9874 = phi i64 [ 257, %then2432 ], [ %t9873, %fixmerge2437 ]
  %t9875 = icmp ne i64 %t9874, 1
  br i1 %t9875, label %then2438, label %else2439
then2438:
  %t9876 = or i64 %a0, 2040
  %t9877 = and i64 %t9876, 7
  %t9878 = icmp eq i64 %t9877, 0
  br i1 %t9878, label %fixfast2441, label %fixslow2442
fixfast2441:
  %t9879 = icmp slt i64 %a0, 2040
  %t9880 = select i1 %t9879, i64 257, i64 1
  br label %fixmerge2443
fixslow2442:
  %t9881 = call i64 @rt_lt(i64 %a0, i64 2040)
  br label %fixmerge2443
fixmerge2443:
  %t9882 = phi i64 [ %t9880, %fixfast2441 ], [ %t9881, %fixslow2442 ]
  %t9883 = icmp ne i64 %t9882, 1
  br i1 %t9883, label %then2444, label %else2445
then2444:
  br label %merge2446
else2445:
  %t9884 = or i64 %a0, 2040
  %t9885 = and i64 %t9884, 7
  %t9886 = icmp eq i64 %t9885, 0
  br i1 %t9886, label %fixfast2447, label %fixslow2448
fixfast2447:
  %t9887 = icmp eq i64 %a0, 2040
  %t9888 = select i1 %t9887, i64 257, i64 1
  br label %fixmerge2449
fixslow2448:
  %t9889 = call i64 @rt_num_eq(i64 %a0, i64 2040)
  br label %fixmerge2449
fixmerge2449:
  %t9890 = phi i64 [ %t9888, %fixfast2447 ], [ %t9889, %fixslow2448 ]
  br label %merge2446
merge2446:
  %t9891 = phi i64 [ 257, %then2444 ], [ %t9890, %fixmerge2449 ]
  br label %merge2440
else2439:
  br label %merge2440
merge2440:
  %t9892 = phi i64 [ %t9891, %merge2446 ], [ 1, %else2439 ]
  br label %merge2428
else2427:
  br label %merge2428
merge2428:
  %t9893 = phi i64 [ %t9892, %merge2440 ], [ 1, %else2427 ]
  %t9894 = call i64 @rt_not(i64 %t9893)
  %t9895 = icmp ne i64 %t9894, 1
  br i1 %t9895, label %then2450, label %else2451
then2450:
  %t9896 = load i64, ptr @.sym.slot.675
  %t9897 = icmp eq i64 %t9896, 0
  br i1 %t9897, label %intern2453, label %interned2454
intern2453:
  %t9898 = call i64 @rt_intern(ptr @.str.sym.674)
  store i64 %t9898, ptr @.sym.slot.675
  br label %interned2454
interned2454:
  %t9899 = phi i64 [ %t9896, %then2450 ], [ %t9898, %intern2453 ]
  %t9900 = ptrtoint ptr @.str.obj.677 to i64
  %t9901 = or i64 %t9900, 7
  %t9902 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9902)
  %t9903 = and i64 %t9902, -8
  %t9904 = inttoptr i64 %t9903 to ptr
  %t9905 = load i64, ptr %t9904
  %t9906 = inttoptr i64 %t9905 to ptr
  %t9907 = call fastcc i64%t9906(i64 %t9902, i64 3, i64 %t9899, i64 %t9901, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2452
else2451:
  br label %merge2452
merge2452:
  %t9908 = phi i64 [ %t9907, %interned2454 ], [ 17, %else2451 ]
  %t9909 = load i64, ptr @"scheme.base:%byte-reserve!"
  call void @rt_check_callable(i64 %t9909)
  %t9910 = and i64 %t9909, -8
  %t9911 = inttoptr i64 %t9910 to ptr
  %t9912 = load i64, ptr %t9911
  %t9913 = inttoptr i64 %t9912 to ptr
  %t9914 = call fastcc i64%t9913(i64 %t9909, i64 2, i64 %t9851, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9915 = call i64 @rt_record_ref(i64 %t9851, i64 16)
  %t9916 = call i64 @rt_record_ref(i64 %t9851, i64 24)
  %t9917 = call i64 @rt_bytevector_u8_set(i64 %t9915, i64 %t9916, i64 %a0)
  %t9918 = call i64 @rt_record_ref(i64 %t9851, i64 24)
  %t9919 = or i64 %t9918, 8
  %t9920 = and i64 %t9919, 7
  %t9921 = icmp eq i64 %t9920, 0
  br i1 %t9921, label %fixfast2455, label %fixslow2456
fixfast2455:
  %t9922 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9918, i64 8)
  %t9923 = extractvalue {i64, i1} %t9922, 0
  %t9924 = extractvalue {i64, i1} %t9922, 1
  br i1 %t9924, label %fixslow2456, label %fixmerge2457
fixslow2456:
  %t9925 = call i64 @rt_add(i64 %t9918, i64 8)
  br label %fixmerge2457
fixmerge2457:
  %t9926 = phi i64 [ %t9923, %fixfast2455 ], [ %t9925, %fixslow2456 ]
  %t9927 = call i64 @rt_record_set(i64 %t9851, i64 24, i64 %t9926)
  ret i64 %t9927
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cwrite-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9928 = load i64, ptr @.sym.slot.675
  %t9929 = icmp eq i64 %t9928, 0
  br i1 %t9929, label %intern2458, label %interned2459
intern2458:
  %t9930 = call i64 @rt_intern(ptr @.str.sym.674)
  store i64 %t9930, ptr @.sym.slot.675
  br label %interned2459
interned2459:
  %t9931 = phi i64 [ %t9928, %entry ], [ %t9930, %intern2458 ]
  %t9932 = load i64, ptr @"scheme.base:%binary-output-arg"
  call void @rt_check_callable(i64 %t9932)
  %t9933 = and i64 %t9932, -8
  %t9934 = inttoptr i64 %t9933 to ptr
  %t9935 = load i64, ptr %t9934
  %t9936 = inttoptr i64 %t9935 to ptr
  %t9937 = call fastcc i64%t9936(i64 %t9932, i64 2, i64 2, i64 %t9931, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9938 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t9938)
  %t9939 = and i64 %t9938, -8
  %t9940 = inttoptr i64 %t9939 to ptr
  %t9941 = load i64, ptr %t9940
  %t9942 = inttoptr i64 %t9941 to ptr
  %t9943 = call fastcc i64%t9942(i64 %t9938, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9944 = icmp ne i64 %t9943, 1
  br i1 %t9944, label %then2460, label %else2461
then2460:
  %t9945 = or i64 0, %a0
  %t9946 = and i64 %t9945, 7
  %t9947 = icmp eq i64 %t9946, 0
  br i1 %t9947, label %fixfast2463, label %fixslow2464
fixfast2463:
  %t9948 = icmp slt i64 0, %a0
  %t9949 = select i1 %t9948, i64 257, i64 1
  br label %fixmerge2465
fixslow2464:
  %t9950 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge2465
fixmerge2465:
  %t9951 = phi i64 [ %t9949, %fixfast2463 ], [ %t9950, %fixslow2464 ]
  %t9952 = icmp ne i64 %t9951, 1
  br i1 %t9952, label %then2466, label %else2467
then2466:
  br label %merge2468
else2467:
  %t9953 = or i64 0, %a0
  %t9954 = and i64 %t9953, 7
  %t9955 = icmp eq i64 %t9954, 0
  br i1 %t9955, label %fixfast2469, label %fixslow2470
fixfast2469:
  %t9956 = icmp eq i64 0, %a0
  %t9957 = select i1 %t9956, i64 257, i64 1
  br label %fixmerge2471
fixslow2470:
  %t9958 = call i64 @rt_num_eq(i64 0, i64 %a0)
  br label %fixmerge2471
fixmerge2471:
  %t9959 = phi i64 [ %t9957, %fixfast2469 ], [ %t9958, %fixslow2470 ]
  br label %merge2468
merge2468:
  %t9960 = phi i64 [ 257, %then2466 ], [ %t9959, %fixmerge2471 ]
  %t9961 = icmp ne i64 %t9960, 1
  br i1 %t9961, label %then2472, label %else2473
then2472:
  %t9962 = or i64 %a0, 2040
  %t9963 = and i64 %t9962, 7
  %t9964 = icmp eq i64 %t9963, 0
  br i1 %t9964, label %fixfast2475, label %fixslow2476
fixfast2475:
  %t9965 = icmp slt i64 %a0, 2040
  %t9966 = select i1 %t9965, i64 257, i64 1
  br label %fixmerge2477
fixslow2476:
  %t9967 = call i64 @rt_lt(i64 %a0, i64 2040)
  br label %fixmerge2477
fixmerge2477:
  %t9968 = phi i64 [ %t9966, %fixfast2475 ], [ %t9967, %fixslow2476 ]
  %t9969 = icmp ne i64 %t9968, 1
  br i1 %t9969, label %then2478, label %else2479
then2478:
  br label %merge2480
else2479:
  %t9970 = or i64 %a0, 2040
  %t9971 = and i64 %t9970, 7
  %t9972 = icmp eq i64 %t9971, 0
  br i1 %t9972, label %fixfast2481, label %fixslow2482
fixfast2481:
  %t9973 = icmp eq i64 %a0, 2040
  %t9974 = select i1 %t9973, i64 257, i64 1
  br label %fixmerge2483
fixslow2482:
  %t9975 = call i64 @rt_num_eq(i64 %a0, i64 2040)
  br label %fixmerge2483
fixmerge2483:
  %t9976 = phi i64 [ %t9974, %fixfast2481 ], [ %t9975, %fixslow2482 ]
  br label %merge2480
merge2480:
  %t9977 = phi i64 [ 257, %then2478 ], [ %t9976, %fixmerge2483 ]
  br label %merge2474
else2473:
  br label %merge2474
merge2474:
  %t9978 = phi i64 [ %t9977, %merge2480 ], [ 1, %else2473 ]
  br label %merge2462
else2461:
  br label %merge2462
merge2462:
  %t9979 = phi i64 [ %t9978, %merge2474 ], [ 1, %else2461 ]
  %t9980 = call i64 @rt_not(i64 %t9979)
  %t9981 = icmp ne i64 %t9980, 1
  br i1 %t9981, label %then2484, label %else2485
then2484:
  %t9982 = load i64, ptr @.sym.slot.675
  %t9983 = icmp eq i64 %t9982, 0
  br i1 %t9983, label %intern2487, label %interned2488
intern2487:
  %t9984 = call i64 @rt_intern(ptr @.str.sym.674)
  store i64 %t9984, ptr @.sym.slot.675
  br label %interned2488
interned2488:
  %t9985 = phi i64 [ %t9982, %then2484 ], [ %t9984, %intern2487 ]
  %t9986 = ptrtoint ptr @.str.obj.677 to i64
  %t9987 = or i64 %t9986, 7
  %t9988 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9988)
  %t9989 = and i64 %t9988, -8
  %t9990 = inttoptr i64 %t9989 to ptr
  %t9991 = load i64, ptr %t9990
  %t9992 = inttoptr i64 %t9991 to ptr
  %t9993 = call fastcc i64%t9992(i64 %t9988, i64 3, i64 %t9985, i64 %t9987, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2486
else2485:
  br label %merge2486
merge2486:
  %t9994 = phi i64 [ %t9993, %interned2488 ], [ 17, %else2485 ]
  %t9995 = load i64, ptr @"scheme.base:%byte-reserve!"
  call void @rt_check_callable(i64 %t9995)
  %t9996 = and i64 %t9995, -8
  %t9997 = inttoptr i64 %t9996 to ptr
  %t9998 = load i64, ptr %t9997
  %t9999 = inttoptr i64 %t9998 to ptr
  %t10000 = call fastcc i64%t9999(i64 %t9995, i64 2, i64 %t9937, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10001 = call i64 @rt_record_ref(i64 %t9937, i64 16)
  %t10002 = call i64 @rt_record_ref(i64 %t9937, i64 24)
  %t10003 = call i64 @rt_bytevector_u8_set(i64 %t10001, i64 %t10002, i64 %a0)
  %t10004 = call i64 @rt_record_ref(i64 %t9937, i64 24)
  %t10005 = or i64 %t10004, 8
  %t10006 = and i64 %t10005, 7
  %t10007 = icmp eq i64 %t10006, 0
  br i1 %t10007, label %fixfast2489, label %fixslow2490
fixfast2489:
  %t10008 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t10004, i64 8)
  %t10009 = extractvalue {i64, i1} %t10008, 0
  %t10010 = extractvalue {i64, i1} %t10008, 1
  br i1 %t10010, label %fixslow2490, label %fixmerge2491
fixslow2490:
  %t10011 = call i64 @rt_add(i64 %t10004, i64 8)
  br label %fixmerge2491
fixmerge2491:
  %t10012 = phi i64 [ %t10009, %fixfast2489 ], [ %t10011, %fixslow2490 ]
  %t10013 = call i64 @rt_record_set(i64 %t9937, i64 24, i64 %t10012)
  ret i64 %t10013
}

define fastcc i64 @"scheme.base:code:write-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t10017 = icmp sge i64 %argc, 1
  br i1 %t10017, label %argok2493, label %arityerr2492
arityerr2492:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.679)
  unreachable
argok2493:
  %t10018 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t10018
  %t10019 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t10019
  %t10020 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t10020
  %t10021 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t10021
  %t10022 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t10022
  %t10023 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t10023
  %t10024 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t10024
  %t10025 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t10025
  %t10026 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t10027 = call i64 @rt_pair_p(i64 %t10026)
  %t10028 = icmp ne i64 %t10027, 1
  br i1 %t10028, label %then2494, label %else2495
then2494:
  %t10029 = call i64 @rt_car(i64 %t10026)
  %t10030 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t10030)
  %t10031 = and i64 %t10030, -8
  %t10032 = inttoptr i64 %t10031 to ptr
  %t10033 = load i64, ptr %t10032
  %t10034 = inttoptr i64 %t10033 to ptr
  %t10035 = call fastcc i64%t10034(i64 %t10030, i64 1, i64 %t10029, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2496
else2495:
  br label %merge2496
merge2496:
  %t10036 = phi i64 [ %t10035, %then2494 ], [ 2, %else2495 ]
  %t10037 = load i64, ptr @.sym.slot.681
  %t10038 = icmp eq i64 %t10037, 0
  br i1 %t10038, label %intern2497, label %interned2498
intern2497:
  %t10039 = call i64 @rt_intern(ptr @.str.sym.680)
  store i64 %t10039, ptr @.sym.slot.681
  br label %interned2498
interned2498:
  %t10040 = phi i64 [ %t10037, %merge2496 ], [ %t10039, %intern2497 ]
  %t10041 = load i64, ptr @"scheme.base:%binary-output-arg"
  call void @rt_check_callable(i64 %t10041)
  %t10042 = and i64 %t10041, -8
  %t10043 = inttoptr i64 %t10042 to ptr
  %t10044 = load i64, ptr %t10043
  %t10045 = inttoptr i64 %t10044 to ptr
  %t10046 = call fastcc i64%t10045(i64 %t10041, i64 2, i64 %t10036, i64 %t10040, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10047 = load i64, ptr @.sym.slot.681
  %t10048 = icmp eq i64 %t10047, 0
  br i1 %t10048, label %intern2499, label %interned2500
intern2499:
  %t10049 = call i64 @rt_intern(ptr @.str.sym.680)
  store i64 %t10049, ptr @.sym.slot.681
  br label %interned2500
interned2500:
  %t10050 = phi i64 [ %t10047, %interned2498 ], [ %t10049, %intern2499 ]
  %t10051 = load i64, ptr @"scheme.base:%byte-range"
  call void @rt_check_callable(i64 %t10051)
  %t10052 = and i64 %t10051, -8
  %t10053 = inttoptr i64 %t10052 to ptr
  %t10054 = load i64, ptr %t10053
  %t10055 = inttoptr i64 %t10054 to ptr
  %t10056 = call fastcc i64%t10055(i64 %t10051, i64 3, i64 %t10050, i64 %a0, i64 %t10026, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10057 = call i64 @rt_cdr(i64 %t10056)
  %t10058 = call i64 @rt_car(i64 %t10056)
  %t10059 = or i64 %t10057, %t10058
  %t10060 = and i64 %t10059, 7
  %t10061 = icmp eq i64 %t10060, 0
  br i1 %t10061, label %fixfast2501, label %fixslow2502
fixfast2501:
  %t10062 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t10057, i64 %t10058)
  %t10063 = extractvalue {i64, i1} %t10062, 0
  %t10064 = extractvalue {i64, i1} %t10062, 1
  br i1 %t10064, label %fixslow2502, label %fixmerge2503
fixslow2502:
  %t10065 = call i64 @rt_sub(i64 %t10057, i64 %t10058)
  br label %fixmerge2503
fixmerge2503:
  %t10066 = phi i64 [ %t10063, %fixfast2501 ], [ %t10065, %fixslow2502 ]
  %t10067 = load i64, ptr @"scheme.base:%byte-reserve!"
  call void @rt_check_callable(i64 %t10067)
  %t10068 = and i64 %t10067, -8
  %t10069 = inttoptr i64 %t10068 to ptr
  %t10070 = load i64, ptr %t10069
  %t10071 = inttoptr i64 %t10070 to ptr
  %t10072 = call fastcc i64%t10071(i64 %t10067, i64 2, i64 %t10046, i64 %t10066, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10073 = call i64 @rt_record_ref(i64 %t10046, i64 16)
  %t10074 = call i64 @rt_record_ref(i64 %t10046, i64 24)
  %t10075 = call i64 @rt_car(i64 %t10056)
  %t10076 = call i64 @rt_cdr(i64 %t10056)
  %t10077 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t10077)
  %t10078 = and i64 %t10077, -8
  %t10079 = inttoptr i64 %t10078 to ptr
  %t10080 = load i64, ptr %t10079
  %t10081 = inttoptr i64 %t10080 to ptr
  %t10082 = call fastcc i64%t10081(i64 %t10077, i64 5, i64 %t10073, i64 %t10074, i64 %a0, i64 %t10075, i64 %t10076, i64 0, i64 0, i64 0, ptr null)
  %t10083 = call i64 @rt_record_ref(i64 %t10046, i64 24)
  %t10084 = or i64 %t10083, %t10066
  %t10085 = and i64 %t10084, 7
  %t10086 = icmp eq i64 %t10085, 0
  br i1 %t10086, label %fixfast2504, label %fixslow2505
fixfast2504:
  %t10087 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t10083, i64 %t10066)
  %t10088 = extractvalue {i64, i1} %t10087, 0
  %t10089 = extractvalue {i64, i1} %t10087, 1
  br i1 %t10089, label %fixslow2505, label %fixmerge2506
fixslow2505:
  %t10090 = call i64 @rt_add(i64 %t10083, i64 %t10066)
  br label %fixmerge2506
fixmerge2506:
  %t10091 = phi i64 [ %t10088, %fixfast2504 ], [ %t10090, %fixslow2505 ]
  %t10092 = call i64 @rt_record_set(i64 %t10046, i64 24, i64 %t10091)
  ret i64 %t10092
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cwrite-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10093 = call i64 @rt_pair_p(i64 2)
  %t10094 = icmp ne i64 %t10093, 1
  br i1 %t10094, label %then2507, label %else2508
then2507:
  %t10095 = call i64 @rt_car(i64 2)
  %t10096 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t10096)
  %t10097 = and i64 %t10096, -8
  %t10098 = inttoptr i64 %t10097 to ptr
  %t10099 = load i64, ptr %t10098
  %t10100 = inttoptr i64 %t10099 to ptr
  %t10101 = call fastcc i64%t10100(i64 %t10096, i64 1, i64 %t10095, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2509
else2508:
  br label %merge2509
merge2509:
  %t10102 = phi i64 [ %t10101, %then2507 ], [ 2, %else2508 ]
  %t10103 = load i64, ptr @.sym.slot.681
  %t10104 = icmp eq i64 %t10103, 0
  br i1 %t10104, label %intern2510, label %interned2511
intern2510:
  %t10105 = call i64 @rt_intern(ptr @.str.sym.680)
  store i64 %t10105, ptr @.sym.slot.681
  br label %interned2511
interned2511:
  %t10106 = phi i64 [ %t10103, %merge2509 ], [ %t10105, %intern2510 ]
  %t10107 = load i64, ptr @"scheme.base:%binary-output-arg"
  call void @rt_check_callable(i64 %t10107)
  %t10108 = and i64 %t10107, -8
  %t10109 = inttoptr i64 %t10108 to ptr
  %t10110 = load i64, ptr %t10109
  %t10111 = inttoptr i64 %t10110 to ptr
  %t10112 = call fastcc i64%t10111(i64 %t10107, i64 2, i64 %t10102, i64 %t10106, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10113 = load i64, ptr @.sym.slot.681
  %t10114 = icmp eq i64 %t10113, 0
  br i1 %t10114, label %intern2512, label %interned2513
intern2512:
  %t10115 = call i64 @rt_intern(ptr @.str.sym.680)
  store i64 %t10115, ptr @.sym.slot.681
  br label %interned2513
interned2513:
  %t10116 = phi i64 [ %t10113, %interned2511 ], [ %t10115, %intern2512 ]
  %t10117 = load i64, ptr @"scheme.base:%byte-range"
  call void @rt_check_callable(i64 %t10117)
  %t10118 = and i64 %t10117, -8
  %t10119 = inttoptr i64 %t10118 to ptr
  %t10120 = load i64, ptr %t10119
  %t10121 = inttoptr i64 %t10120 to ptr
  %t10122 = call fastcc i64%t10121(i64 %t10117, i64 3, i64 %t10116, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10123 = call i64 @rt_cdr(i64 %t10122)
  %t10124 = call i64 @rt_car(i64 %t10122)
  %t10125 = or i64 %t10123, %t10124
  %t10126 = and i64 %t10125, 7
  %t10127 = icmp eq i64 %t10126, 0
  br i1 %t10127, label %fixfast2514, label %fixslow2515
fixfast2514:
  %t10128 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t10123, i64 %t10124)
  %t10129 = extractvalue {i64, i1} %t10128, 0
  %t10130 = extractvalue {i64, i1} %t10128, 1
  br i1 %t10130, label %fixslow2515, label %fixmerge2516
fixslow2515:
  %t10131 = call i64 @rt_sub(i64 %t10123, i64 %t10124)
  br label %fixmerge2516
fixmerge2516:
  %t10132 = phi i64 [ %t10129, %fixfast2514 ], [ %t10131, %fixslow2515 ]
  %t10133 = load i64, ptr @"scheme.base:%byte-reserve!"
  call void @rt_check_callable(i64 %t10133)
  %t10134 = and i64 %t10133, -8
  %t10135 = inttoptr i64 %t10134 to ptr
  %t10136 = load i64, ptr %t10135
  %t10137 = inttoptr i64 %t10136 to ptr
  %t10138 = call fastcc i64%t10137(i64 %t10133, i64 2, i64 %t10112, i64 %t10132, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10139 = call i64 @rt_record_ref(i64 %t10112, i64 16)
  %t10140 = call i64 @rt_record_ref(i64 %t10112, i64 24)
  %t10141 = call i64 @rt_car(i64 %t10122)
  %t10142 = call i64 @rt_cdr(i64 %t10122)
  %t10143 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t10143)
  %t10144 = and i64 %t10143, -8
  %t10145 = inttoptr i64 %t10144 to ptr
  %t10146 = load i64, ptr %t10145
  %t10147 = inttoptr i64 %t10146 to ptr
  %t10148 = call fastcc i64%t10147(i64 %t10143, i64 5, i64 %t10139, i64 %t10140, i64 %a0, i64 %t10141, i64 %t10142, i64 0, i64 0, i64 0, ptr null)
  %t10149 = call i64 @rt_record_ref(i64 %t10112, i64 24)
  %t10150 = or i64 %t10149, %t10132
  %t10151 = and i64 %t10150, 7
  %t10152 = icmp eq i64 %t10151, 0
  br i1 %t10152, label %fixfast2517, label %fixslow2518
fixfast2517:
  %t10153 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t10149, i64 %t10132)
  %t10154 = extractvalue {i64, i1} %t10153, 0
  %t10155 = extractvalue {i64, i1} %t10153, 1
  br i1 %t10155, label %fixslow2518, label %fixmerge2519
fixslow2518:
  %t10156 = call i64 @rt_add(i64 %t10149, i64 %t10132)
  br label %fixmerge2519
fixmerge2519:
  %t10157 = phi i64 [ %t10154, %fixfast2517 ], [ %t10156, %fixslow2518 ]
  %t10158 = call i64 @rt_record_set(i64 %t10112, i64 24, i64 %t10157)
  ret i64 %t10158
}

define fastcc i64 @"scheme.base:code:%flush-binary-file"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10162 = icmp eq i64 %argc, 1
  br i1 %t10162, label %argok2521, label %arityerr2520
arityerr2520:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.683)
  unreachable
argok2521:
  %t10163 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t10164 = call i64 @rt_string_p(i64 %t10163)
  %t10165 = icmp ne i64 %t10164, 1
  br i1 %t10165, label %then2522, label %else2523
then2522:
  %t10166 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t10167 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t10168 = call i64 @rt_write_file_bytes(i64 %t10163, i64 %t10166, i64 %t10167)
  %t10169 = call i64 @rt_not(i64 %t10168)
  %t10170 = icmp ne i64 %t10169, 1
  br i1 %t10170, label %then2524, label %else2525
then2524:
  %t10171 = load i64, ptr @.sym.slot.605
  %t10172 = icmp eq i64 %t10171, 0
  br i1 %t10172, label %intern2526, label %interned2527
intern2526:
  %t10173 = call i64 @rt_intern(ptr @.str.sym.604)
  store i64 %t10173, ptr @.sym.slot.605
  br label %interned2527
interned2527:
  %t10174 = phi i64 [ %t10171, %then2524 ], [ %t10173, %intern2526 ]
  %t10175 = ptrtoint ptr @.str.obj.685 to i64
  %t10176 = or i64 %t10175, 7
  %t10177 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t10177)
  %t10178 = and i64 %t10177, -8
  %t10179 = inttoptr i64 %t10178 to ptr
  %t10180 = load i64, ptr %t10179
  %t10181 = inttoptr i64 %t10180 to ptr
  %t10182 = musttail call fastcc i64 %t10181(i64 %t10177, i64 3, i64 %t10174, i64 %t10176, i64 %t10163, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t10182
else2525:
  ret i64 17
else2523:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:string->utf8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t10186 = icmp sge i64 %argc, 1
  br i1 %t10186, label %argok2529, label %arityerr2528
arityerr2528:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.687)
  unreachable
argok2529:
  %t10187 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t10187
  %t10188 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t10188
  %t10189 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t10189
  %t10190 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t10190
  %t10191 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t10191
  %t10192 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t10192
  %t10193 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t10193
  %t10194 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t10194
  %t10195 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t10196 = call i64 @rt_null_p(i64 %t10195)
  %t10197 = icmp ne i64 %t10196, 1
  br i1 %t10197, label %then2530, label %else2531
then2530:
  br label %merge2532
else2531:
  %t10198 = call i64 @rt_car(i64 %t10195)
  %t10199 = call i64 @rt_cdr(i64 %t10195)
  %t10200 = call i64 @rt_pair_p(i64 %t10199)
  %t10201 = icmp ne i64 %t10200, 1
  br i1 %t10201, label %then2533, label %else2534
then2533:
  %t10202 = load i64, ptr @"scheme.base:cadr"
  call void @rt_check_callable(i64 %t10202)
  %t10203 = and i64 %t10202, -8
  %t10204 = inttoptr i64 %t10203 to ptr
  %t10205 = load i64, ptr %t10204
  %t10206 = inttoptr i64 %t10205 to ptr
  %t10207 = call fastcc i64%t10206(i64 %t10202, i64 1, i64 %t10195, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2535
else2534:
  %t10208 = call i64 @rt_string_length(i64 %a0)
  br label %merge2535
merge2535:
  %t10209 = phi i64 [ %t10207, %then2533 ], [ %t10208, %else2534 ]
  %t10210 = call i64 @rt_substring(i64 %a0, i64 %t10198, i64 %t10209)
  br label %merge2532
merge2532:
  %t10211 = phi i64 [ %a0, %then2530 ], [ %t10210, %merge2535 ]
  %t10212 = call i64 @rt_string_to_utf8(i64 %t10211)
  ret i64 %t10212
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->utf8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10213 = call i64 @rt_null_p(i64 2)
  %t10214 = icmp ne i64 %t10213, 1
  br i1 %t10214, label %then2536, label %else2537
then2536:
  br label %merge2538
else2537:
  %t10215 = call i64 @rt_car(i64 2)
  %t10216 = call i64 @rt_cdr(i64 2)
  %t10217 = call i64 @rt_pair_p(i64 %t10216)
  %t10218 = icmp ne i64 %t10217, 1
  br i1 %t10218, label %then2539, label %else2540
then2539:
  %t10219 = load i64, ptr @"scheme.base:cadr"
  call void @rt_check_callable(i64 %t10219)
  %t10220 = and i64 %t10219, -8
  %t10221 = inttoptr i64 %t10220 to ptr
  %t10222 = load i64, ptr %t10221
  %t10223 = inttoptr i64 %t10222 to ptr
  %t10224 = call fastcc i64%t10223(i64 %t10219, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2541
else2540:
  %t10225 = call i64 @rt_string_length(i64 %a0)
  br label %merge2541
merge2541:
  %t10226 = phi i64 [ %t10224, %then2539 ], [ %t10225, %else2540 ]
  %t10227 = call i64 @rt_substring(i64 %a0, i64 %t10215, i64 %t10226)
  br label %merge2538
merge2538:
  %t10228 = phi i64 [ %a0, %then2536 ], [ %t10227, %merge2541 ]
  %t10229 = call i64 @rt_string_to_utf8(i64 %t10228)
  ret i64 %t10229
}

define fastcc i64 @"scheme.base:code:utf8->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t10233 = icmp sge i64 %argc, 1
  br i1 %t10233, label %argok2543, label %arityerr2542
arityerr2542:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.689)
  unreachable
argok2543:
  %t10234 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t10234
  %t10235 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t10235
  %t10236 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t10236
  %t10237 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t10237
  %t10238 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t10238
  %t10239 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t10239
  %t10240 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t10240
  %t10241 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t10241
  %t10242 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t10243 = call i64 @rt_null_p(i64 %t10242)
  %t10244 = icmp ne i64 %t10243, 1
  br i1 %t10244, label %then2544, label %else2545
then2544:
  br label %merge2546
else2545:
  %t10245 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t10245)
  %t10246 = and i64 %t10245, -8
  %t10247 = inttoptr i64 %t10246 to ptr
  %t10248 = load i64, ptr %t10247
  %t10249 = inttoptr i64 %t10248 to ptr
  %t10250 = call ptr @rt_alloc_words(i64 1)
  %t10251 = getelementptr i64, ptr %t10250, i64 0
  store i64 %a0, ptr %t10251
  %t10252 = call i64 @rt_list_length(i64 %t10242)
  %t10253 = add i64 1, %t10252
  %t10254 = call ptr @rt_apply_argv(i64 1, ptr %t10250, i64 %t10242, i64 8)
  %t10266 = getelementptr i64, ptr %t10254, i64 0
  %t10258 = load i64, ptr %t10266
  %t10267 = getelementptr i64, ptr %t10254, i64 1
  %t10259 = load i64, ptr %t10267
  %t10268 = getelementptr i64, ptr %t10254, i64 2
  %t10260 = load i64, ptr %t10268
  %t10269 = getelementptr i64, ptr %t10254, i64 3
  %t10261 = load i64, ptr %t10269
  %t10270 = getelementptr i64, ptr %t10254, i64 4
  %t10262 = load i64, ptr %t10270
  %t10271 = getelementptr i64, ptr %t10254, i64 5
  %t10263 = load i64, ptr %t10271
  %t10272 = getelementptr i64, ptr %t10254, i64 6
  %t10264 = load i64, ptr %t10272
  %t10273 = getelementptr i64, ptr %t10254, i64 7
  %t10265 = load i64, ptr %t10273
  %t10255 = icmp sgt i64 %t10253, 8
  %t10256 = getelementptr i64, ptr %t10254, i64 8
  %t10257 = select i1 %t10255, ptr %t10256, ptr null
  %t10274 = call fastcc i64%t10249(i64 %t10245, i64 %t10253, i64 %t10258, i64 %t10259, i64 %t10260, i64 %t10261, i64 %t10262, i64 %t10263, i64 %t10264, i64 %t10265, ptr %t10257)
  br label %merge2546
merge2546:
  %t10275 = phi i64 [ %a0, %then2544 ], [ %t10274, %else2545 ]
  %t10276 = call i64 @rt_utf8_to_string(i64 %t10275)
  ret i64 %t10276
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cutf8->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10277 = call i64 @rt_null_p(i64 2)
  %t10278 = icmp ne i64 %t10277, 1
  br i1 %t10278, label %then2547, label %else2548
then2547:
  br label %merge2549
else2548:
  %t10279 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t10279)
  %t10280 = and i64 %t10279, -8
  %t10281 = inttoptr i64 %t10280 to ptr
  %t10282 = load i64, ptr %t10281
  %t10283 = inttoptr i64 %t10282 to ptr
  %t10284 = call ptr @rt_alloc_words(i64 1)
  %t10285 = getelementptr i64, ptr %t10284, i64 0
  store i64 %a0, ptr %t10285
  %t10286 = call i64 @rt_list_length(i64 2)
  %t10287 = add i64 1, %t10286
  %t10288 = call ptr @rt_apply_argv(i64 1, ptr %t10284, i64 2, i64 8)
  %t10300 = getelementptr i64, ptr %t10288, i64 0
  %t10292 = load i64, ptr %t10300
  %t10301 = getelementptr i64, ptr %t10288, i64 1
  %t10293 = load i64, ptr %t10301
  %t10302 = getelementptr i64, ptr %t10288, i64 2
  %t10294 = load i64, ptr %t10302
  %t10303 = getelementptr i64, ptr %t10288, i64 3
  %t10295 = load i64, ptr %t10303
  %t10304 = getelementptr i64, ptr %t10288, i64 4
  %t10296 = load i64, ptr %t10304
  %t10305 = getelementptr i64, ptr %t10288, i64 5
  %t10297 = load i64, ptr %t10305
  %t10306 = getelementptr i64, ptr %t10288, i64 6
  %t10298 = load i64, ptr %t10306
  %t10307 = getelementptr i64, ptr %t10288, i64 7
  %t10299 = load i64, ptr %t10307
  %t10289 = icmp sgt i64 %t10287, 8
  %t10290 = getelementptr i64, ptr %t10288, i64 8
  %t10291 = select i1 %t10289, ptr %t10290, ptr null
  %t10308 = call fastcc i64%t10283(i64 %t10279, i64 %t10287, i64 %t10292, i64 %t10293, i64 %t10294, i64 %t10295, i64 %t10296, i64 %t10297, i64 %t10298, i64 %t10299, ptr %t10291)
  br label %merge2549
merge2549:
  %t10309 = phi i64 [ %a0, %then2547 ], [ %t10308, %else2548 ]
  %t10310 = call i64 @rt_utf8_to_string(i64 %t10309)
  ret i64 %t10310
}

define fastcc i64 @"scheme.base:code:current-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t10317 = icmp sge i64 %argc, 0
  br i1 %t10317, label %argok2551, label %arityerr2550
arityerr2550:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.691)
  unreachable
argok2551:
  %t10318 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t10318
  %t10319 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t10319
  %t10320 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t10320
  %t10321 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t10321
  %t10322 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t10322
  %t10323 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t10323
  %t10324 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t10324
  %t10325 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t10325
  %t10326 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t10327 = call i64 @rt_null_p(i64 %t10326)
  %t10328 = icmp ne i64 %t10327, 1
  br i1 %t10328, label %then2552, label %else2553
then2552:
  %t10329 = load i64, ptr @"scheme.base:%stdout-port"
  %t10330 = call i64 @rt_not(i64 %t10329)
  %t10331 = icmp ne i64 %t10330, 1
  br i1 %t10331, label %then2554, label %else2555
then2554:
  %t10332 = load i64, ptr @"emit.internal:%make-port"
  %t10333 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t10332, i64 6, i64 0, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t10334 = call i64 @rt_root(i64 %t10333)
  store i64 %t10334, ptr @"scheme.base:%stdout-port"
  %t10335 = call i64 @rt_set_current_output(i64 0)
  br label %merge2556
else2555:
  br label %merge2556
merge2556:
  %t10336 = phi i64 [ %t10335, %then2554 ], [ 17, %else2555 ]
  %t10337 = load i64, ptr @"scheme.base:%stdout-port"
  ret i64 %t10337
else2553:
  %t10338 = call i64 @rt_car(i64 %t10326)
  %t10339 = call i64 @rt_root(i64 %t10338)
  store i64 %t10339, ptr @"scheme.base:%stdout-port"
  %t10340 = call i64 @rt_record_ref(i64 %t10338, i64 0)
  %t10341 = call i64 @rt_set_current_output(i64 %t10340)
  %t10342 = icmp ne i64 1, 1
  br i1 %t10342, label %then2557, label %else2558
then2557:
  ret i64 1
else2558:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10343 = call i64 @rt_null_p(i64 2)
  %t10344 = icmp ne i64 %t10343, 1
  br i1 %t10344, label %then2559, label %else2560
then2559:
  %t10345 = load i64, ptr @"scheme.base:%stdout-port"
  %t10346 = call i64 @rt_not(i64 %t10345)
  %t10347 = icmp ne i64 %t10346, 1
  br i1 %t10347, label %then2561, label %else2562
then2561:
  %t10348 = load i64, ptr @"emit.internal:%make-port"
  %t10349 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t10348, i64 6, i64 0, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t10350 = call i64 @rt_root(i64 %t10349)
  store i64 %t10350, ptr @"scheme.base:%stdout-port"
  %t10351 = call i64 @rt_set_current_output(i64 0)
  br label %merge2563
else2562:
  br label %merge2563
merge2563:
  %t10352 = phi i64 [ %t10351, %then2561 ], [ 17, %else2562 ]
  %t10353 = load i64, ptr @"scheme.base:%stdout-port"
  ret i64 %t10353
else2560:
  %t10354 = call i64 @rt_car(i64 2)
  %t10355 = call i64 @rt_root(i64 %t10354)
  store i64 %t10355, ptr @"scheme.base:%stdout-port"
  %t10356 = call i64 @rt_record_ref(i64 %t10354, i64 0)
  %t10357 = call i64 @rt_set_current_output(i64 %t10356)
  %t10358 = icmp ne i64 1, 1
  br i1 %t10358, label %then2564, label %else2565
then2564:
  ret i64 1
else2565:
  ret i64 17
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$ccurrent-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10359 = icmp ne i64 1, 1
  br i1 %t10359, label %then2566, label %else2567
then2566:
  %t10360 = load i64, ptr @"scheme.base:%stdout-port"
  %t10361 = call i64 @rt_not(i64 %t10360)
  %t10362 = icmp ne i64 %t10361, 1
  br i1 %t10362, label %then2568, label %else2569
then2568:
  %t10363 = load i64, ptr @"emit.internal:%make-port"
  %t10364 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t10363, i64 6, i64 0, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t10365 = call i64 @rt_root(i64 %t10364)
  store i64 %t10365, ptr @"scheme.base:%stdout-port"
  %t10366 = call i64 @rt_set_current_output(i64 0)
  br label %merge2570
else2569:
  br label %merge2570
merge2570:
  %t10367 = phi i64 [ %t10366, %then2568 ], [ 17, %else2569 ]
  %t10368 = load i64, ptr @"scheme.base:%stdout-port"
  ret i64 %t10368
else2567:
  %t10369 = call i64 @rt_root(i64 %a0)
  store i64 %t10369, ptr @"scheme.base:%stdout-port"
  %t10370 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t10371 = call i64 @rt_set_current_output(i64 %t10370)
  %t10372 = icmp ne i64 1, 1
  br i1 %t10372, label %then2571, label %else2572
then2571:
  ret i64 1
else2572:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:current-error-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t10376 = icmp sge i64 %argc, 0
  br i1 %t10376, label %argok2574, label %arityerr2573
arityerr2573:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.693)
  unreachable
argok2574:
  %t10377 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t10377
  %t10378 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t10378
  %t10379 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t10379
  %t10380 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t10380
  %t10381 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t10381
  %t10382 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t10382
  %t10383 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t10383
  %t10384 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t10384
  %t10385 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t10386 = call i64 @rt_null_p(i64 %t10385)
  %t10387 = icmp ne i64 %t10386, 1
  br i1 %t10387, label %then2575, label %else2576
then2575:
  %t10388 = load i64, ptr @"scheme.base:%stderr-port"
  %t10389 = call i64 @rt_not(i64 %t10388)
  %t10390 = icmp ne i64 %t10389, 1
  br i1 %t10390, label %then2577, label %else2578
then2577:
  %t10391 = load i64, ptr @"emit.internal:%make-port"
  %t10392 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t10391, i64 6, i64 8, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t10393 = call i64 @rt_root(i64 %t10392)
  store i64 %t10393, ptr @"scheme.base:%stderr-port"
  br label %merge2579
else2578:
  br label %merge2579
merge2579:
  %t10394 = phi i64 [ 17, %then2577 ], [ 17, %else2578 ]
  %t10395 = load i64, ptr @"scheme.base:%stderr-port"
  ret i64 %t10395
else2576:
  %t10396 = call i64 @rt_car(i64 %t10385)
  %t10397 = call i64 @rt_root(i64 %t10396)
  store i64 %t10397, ptr @"scheme.base:%stderr-port"
  %t10398 = icmp ne i64 1, 1
  br i1 %t10398, label %then2580, label %else2581
then2580:
  ret i64 1
else2581:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-error-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10399 = call i64 @rt_null_p(i64 2)
  %t10400 = icmp ne i64 %t10399, 1
  br i1 %t10400, label %then2582, label %else2583
then2582:
  %t10401 = load i64, ptr @"scheme.base:%stderr-port"
  %t10402 = call i64 @rt_not(i64 %t10401)
  %t10403 = icmp ne i64 %t10402, 1
  br i1 %t10403, label %then2584, label %else2585
then2584:
  %t10404 = load i64, ptr @"emit.internal:%make-port"
  %t10405 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t10404, i64 6, i64 8, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t10406 = call i64 @rt_root(i64 %t10405)
  store i64 %t10406, ptr @"scheme.base:%stderr-port"
  br label %merge2586
else2585:
  br label %merge2586
merge2586:
  %t10407 = phi i64 [ 17, %then2584 ], [ 17, %else2585 ]
  %t10408 = load i64, ptr @"scheme.base:%stderr-port"
  ret i64 %t10408
else2583:
  %t10409 = call i64 @rt_car(i64 2)
  %t10410 = call i64 @rt_root(i64 %t10409)
  store i64 %t10410, ptr @"scheme.base:%stderr-port"
  %t10411 = icmp ne i64 1, 1
  br i1 %t10411, label %then2587, label %else2588
then2587:
  ret i64 1
else2588:
  ret i64 17
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$ccurrent-error-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10412 = icmp ne i64 1, 1
  br i1 %t10412, label %then2589, label %else2590
then2589:
  %t10413 = load i64, ptr @"scheme.base:%stderr-port"
  %t10414 = call i64 @rt_not(i64 %t10413)
  %t10415 = icmp ne i64 %t10414, 1
  br i1 %t10415, label %then2591, label %else2592
then2591:
  %t10416 = load i64, ptr @"emit.internal:%make-port"
  %t10417 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t10416, i64 6, i64 8, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t10418 = call i64 @rt_root(i64 %t10417)
  store i64 %t10418, ptr @"scheme.base:%stderr-port"
  br label %merge2593
else2592:
  br label %merge2593
merge2593:
  %t10419 = phi i64 [ 17, %then2591 ], [ 17, %else2592 ]
  %t10420 = load i64, ptr @"scheme.base:%stderr-port"
  ret i64 %t10420
else2590:
  %t10421 = call i64 @rt_root(i64 %a0)
  store i64 %t10421, ptr @"scheme.base:%stderr-port"
  %t10422 = icmp ne i64 1, 1
  br i1 %t10422, label %then2594, label %else2595
then2594:
  ret i64 1
else2595:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:current-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t10426 = icmp sge i64 %argc, 0
  br i1 %t10426, label %argok2597, label %arityerr2596
arityerr2596:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.695)
  unreachable
argok2597:
  %t10427 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t10427
  %t10428 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t10428
  %t10429 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t10429
  %t10430 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t10430
  %t10431 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t10431
  %t10432 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t10432
  %t10433 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t10433
  %t10434 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t10434
  %t10435 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t10436 = call i64 @rt_null_p(i64 %t10435)
  %t10437 = icmp ne i64 %t10436, 1
  br i1 %t10437, label %then2598, label %else2599
then2598:
  %t10438 = load i64, ptr @"scheme.base:%stdin-port"
  %t10439 = call i64 @rt_not(i64 %t10438)
  %t10440 = icmp ne i64 %t10439, 1
  br i1 %t10440, label %then2600, label %else2601
then2600:
  %t10441 = load i64, ptr @"emit.internal:%make-port"
  %t10442 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t10441, i64 6, i64 1, i64 257, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t10443 = call i64 @rt_root(i64 %t10442)
  store i64 %t10443, ptr @"scheme.base:%stdin-port"
  br label %merge2602
else2601:
  br label %merge2602
merge2602:
  %t10444 = phi i64 [ 17, %then2600 ], [ 17, %else2601 ]
  %t10445 = load i64, ptr @"scheme.base:%stdin-port"
  ret i64 %t10445
else2599:
  %t10446 = call i64 @rt_car(i64 %t10435)
  %t10447 = call i64 @rt_root(i64 %t10446)
  store i64 %t10447, ptr @"scheme.base:%stdin-port"
  %t10448 = icmp ne i64 1, 1
  br i1 %t10448, label %then2603, label %else2604
then2603:
  ret i64 1
else2604:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10449 = call i64 @rt_null_p(i64 2)
  %t10450 = icmp ne i64 %t10449, 1
  br i1 %t10450, label %then2605, label %else2606
then2605:
  %t10451 = load i64, ptr @"scheme.base:%stdin-port"
  %t10452 = call i64 @rt_not(i64 %t10451)
  %t10453 = icmp ne i64 %t10452, 1
  br i1 %t10453, label %then2607, label %else2608
then2607:
  %t10454 = load i64, ptr @"emit.internal:%make-port"
  %t10455 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t10454, i64 6, i64 1, i64 257, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t10456 = call i64 @rt_root(i64 %t10455)
  store i64 %t10456, ptr @"scheme.base:%stdin-port"
  br label %merge2609
else2608:
  br label %merge2609
merge2609:
  %t10457 = phi i64 [ 17, %then2607 ], [ 17, %else2608 ]
  %t10458 = load i64, ptr @"scheme.base:%stdin-port"
  ret i64 %t10458
else2606:
  %t10459 = call i64 @rt_car(i64 2)
  %t10460 = call i64 @rt_root(i64 %t10459)
  store i64 %t10460, ptr @"scheme.base:%stdin-port"
  %t10461 = icmp ne i64 1, 1
  br i1 %t10461, label %then2610, label %else2611
then2610:
  ret i64 1
else2611:
  ret i64 17
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$ccurrent-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10462 = icmp ne i64 1, 1
  br i1 %t10462, label %then2612, label %else2613
then2612:
  %t10463 = load i64, ptr @"scheme.base:%stdin-port"
  %t10464 = call i64 @rt_not(i64 %t10463)
  %t10465 = icmp ne i64 %t10464, 1
  br i1 %t10465, label %then2614, label %else2615
then2614:
  %t10466 = load i64, ptr @"emit.internal:%make-port"
  %t10467 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t10466, i64 6, i64 1, i64 257, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t10468 = call i64 @rt_root(i64 %t10467)
  store i64 %t10468, ptr @"scheme.base:%stdin-port"
  br label %merge2616
else2615:
  br label %merge2616
merge2616:
  %t10469 = phi i64 [ 17, %then2614 ], [ 17, %else2615 ]
  %t10470 = load i64, ptr @"scheme.base:%stdin-port"
  ret i64 %t10470
else2613:
  %t10471 = call i64 @rt_root(i64 %a0)
  store i64 %t10471, ptr @"scheme.base:%stdin-port"
  %t10472 = icmp ne i64 1, 1
  br i1 %t10472, label %then2617, label %else2618
then2617:
  ret i64 1
else2618:
  ret i64 17
}

define fastcc i64 @"scheme.base:code_1439"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10476 = icmp eq i64 %argc, 0
  br i1 %t10476, label %argok2620, label %arityerr2619
arityerr2619:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok2620:
  %t10477 = icmp ne i64 1, 1
  br i1 %t10477, label %then2621, label %else2622
then2621:
  ret i64 1
else2622:
  ret i64 17
}

define fastcc i64 @"scheme.base:code_1441"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10478 = icmp eq i64 %argc, 0
  br i1 %t10478, label %argok2624, label %arityerr2623
arityerr2623:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok2624:
  %t10479 = and i64 %self, -8
  %t10480 = inttoptr i64 %t10479 to ptr
  %t10481 = getelementptr i64, ptr %t10480, i64 2
  %t10482 = load i64, ptr %t10481
  %t10483 = and i64 %self, -8
  %t10484 = inttoptr i64 %t10483 to ptr
  %t10485 = getelementptr i64, ptr %t10484, i64 1
  %t10486 = load i64, ptr %t10485
  call void @rt_check_callable(i64 %t10486)
  %t10487 = and i64 %t10486, -8
  %t10488 = inttoptr i64 %t10487 to ptr
  %t10489 = load i64, ptr %t10488
  %t10490 = inttoptr i64 %t10489 to ptr
  %t10491 = musttail call fastcc i64 %t10490(i64 %t10486, i64 1, i64 %t10482, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t10491
}

define fastcc i64 @"scheme.base:code_1443"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10492 = icmp eq i64 %argc, 0
  br i1 %t10492, label %argok2626, label %arityerr2625
arityerr2625:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok2626:
  %t10493 = and i64 %self, -8
  %t10494 = inttoptr i64 %t10493 to ptr
  %t10495 = getelementptr i64, ptr %t10494, i64 1
  %t10496 = load i64, ptr %t10495
  %t10497 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t10497)
  %t10498 = and i64 %t10497, -8
  %t10499 = inttoptr i64 %t10498 to ptr
  %t10500 = load i64, ptr %t10499
  %t10501 = inttoptr i64 %t10500 to ptr
  %t10502 = musttail call fastcc i64 %t10501(i64 %t10497, i64 1, i64 %t10496, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t10502
}

define fastcc i64 @"scheme.base:code:call-with-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10503 = icmp eq i64 %argc, 2
  br i1 %t10503, label %argok2628, label %arityerr2627
arityerr2627:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.697)
  unreachable
argok2628:
  %t10504 = ptrtoint ptr @"clo.scheme.base:code_1439" to i64
  %t10505 = or i64 %t10504, 4
  %t10506 = call ptr @rt_alloc_words(i64 3)
  %t10507 = ptrtoint ptr %t10506 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1441" to i64), ptr %t10506
  %t10508 = getelementptr i64, ptr %t10506, i64 1
  store i64 %a1, ptr %t10508
  %t10509 = getelementptr i64, ptr %t10506, i64 2
  store i64 %a0, ptr %t10509
  %t10510 = or i64 %t10507, 4
  %t10511 = call ptr @rt_alloc_words(i64 2)
  %t10512 = ptrtoint ptr %t10511 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1443" to i64), ptr %t10511
  %t10513 = getelementptr i64, ptr %t10511, i64 1
  store i64 %a0, ptr %t10513
  %t10514 = or i64 %t10512, 4
  %t10515 = load i64, ptr @"emit.internal:dynamic-wind"
  %t10516 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t10515, i64 3, i64 %t10505, i64 %t10510, i64 %t10514, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t10516
}

define i64 @"scheme.base:__init_1"() {
entry:
  %t11 = ptrtoint ptr @"clo.scheme.base:code:list" to i64
  %t12 = or i64 %t11, 4
  %t13 = call i64 @rt_root(i64 %t12)
  store i64 %t13, ptr @"scheme.base:list"
  ret i64 17
}

define i64 @"scheme.base:__init_2"() {
entry:
  %t17 = ptrtoint ptr @"clo.scheme.base:code:caar" to i64
  %t18 = or i64 %t17, 4
  %t19 = call i64 @rt_root(i64 %t18)
  store i64 %t19, ptr @"scheme.base:caar"
  ret i64 17
}

define i64 @"scheme.base:__init_3"() {
entry:
  %t23 = ptrtoint ptr @"clo.scheme.base:code:cadr" to i64
  %t24 = or i64 %t23, 4
  %t25 = call i64 @rt_root(i64 %t24)
  store i64 %t25, ptr @"scheme.base:cadr"
  ret i64 17
}

define i64 @"scheme.base:__init_4"() {
entry:
  %t29 = ptrtoint ptr @"clo.scheme.base:code:cdar" to i64
  %t30 = or i64 %t29, 4
  %t31 = call i64 @rt_root(i64 %t30)
  store i64 %t31, ptr @"scheme.base:cdar"
  ret i64 17
}

define i64 @"scheme.base:__init_5"() {
entry:
  %t35 = ptrtoint ptr @"clo.scheme.base:code:cddr" to i64
  %t36 = or i64 %t35, 4
  %t37 = call i64 @rt_root(i64 %t36)
  store i64 %t37, ptr @"scheme.base:cddr"
  ret i64 17
}

define i64 @"scheme.base:__init_6"() {
entry:
  %t55 = ptrtoint ptr @"clo.scheme.base:code:length" to i64
  %t56 = or i64 %t55, 4
  %t57 = call i64 @rt_root(i64 %t56)
  store i64 %t57, ptr @"scheme.base:length"
  ret i64 17
}

define i64 @"scheme.base:__init_7"() {
entry:
  %t69 = ptrtoint ptr @"clo.scheme.base:code:reverse" to i64
  %t70 = or i64 %t69, 4
  %t71 = call i64 @rt_root(i64 %t70)
  store i64 %t71, ptr @"scheme.base:reverse"
  ret i64 17
}

define i64 @"scheme.base:__init_8"() {
entry:
  %t101 = ptrtoint ptr @"clo.scheme.base:code:%append2" to i64
  %t102 = or i64 %t101, 4
  %t103 = call i64 @rt_root(i64 %t102)
  store i64 %t103, ptr @"scheme.base:%append2"
  ret i64 17
}

define i64 @"scheme.base:__init_9"() {
entry:
  %t152 = ptrtoint ptr @"clo.scheme.base:code:append" to i64
  %t153 = or i64 %t152, 4
  %t154 = call i64 @rt_root(i64 %t153)
  store i64 %t154, ptr @"scheme.base:append"
  ret i64 17
}

define i64 @"scheme.base:__init_10"() {
entry:
  %t172 = ptrtoint ptr @"clo.scheme.base:code:%map1" to i64
  %t173 = or i64 %t172, 4
  %t174 = call i64 @rt_root(i64 %t173)
  store i64 %t174, ptr @"scheme.base:%map1"
  ret i64 17
}

define i64 @"scheme.base:__init_11"() {
entry:
  %t188 = ptrtoint ptr @"clo.scheme.base:code:%any-null?" to i64
  %t189 = or i64 %t188, 4
  %t190 = call i64 @rt_root(i64 %t189)
  store i64 %t190, ptr @"scheme.base:%any-null?"
  ret i64 17
}

define i64 @"scheme.base:__init_12"() {
entry:
  %t253 = ptrtoint ptr @"clo.scheme.base:code:%mapn" to i64
  %t254 = or i64 %t253, 4
  %t255 = call i64 @rt_root(i64 %t254)
  store i64 %t255, ptr @"scheme.base:%mapn"
  ret i64 17
}

define i64 @"scheme.base:__init_13"() {
entry:
  %t296 = ptrtoint ptr @"clo.scheme.base:code:map" to i64
  %t297 = or i64 %t296, 4
  %t298 = call i64 @rt_root(i64 %t297)
  store i64 %t298, ptr @"scheme.base:map"
  ret i64 17
}

define i64 @"scheme.base:__init_14"() {
entry:
  %t312 = ptrtoint ptr @"clo.scheme.base:code:memq" to i64
  %t313 = or i64 %t312, 4
  %t314 = call i64 @rt_root(i64 %t313)
  store i64 %t314, ptr @"scheme.base:memq"
  ret i64 17
}

define i64 @"scheme.base:__init_15"() {
entry:
  %t328 = ptrtoint ptr @"clo.scheme.base:code:memv" to i64
  %t329 = or i64 %t328, 4
  %t330 = call i64 @rt_root(i64 %t329)
  store i64 %t330, ptr @"scheme.base:memv"
  ret i64 17
}

define i64 @"scheme.base:__init_16"() {
entry:
  %t346 = ptrtoint ptr @"clo.scheme.base:code:assq" to i64
  %t347 = or i64 %t346, 4
  %t348 = call i64 @rt_root(i64 %t347)
  store i64 %t348, ptr @"scheme.base:assq"
  ret i64 17
}

define i64 @"scheme.base:__init_17"() {
entry:
  %t420 = ptrtoint ptr @"clo.scheme.base:code:member" to i64
  %t421 = or i64 %t420, 4
  %t422 = call i64 @rt_root(i64 %t421)
  store i64 %t422, ptr @"scheme.base:member"
  ret i64 17
}

define i64 @"scheme.base:__init_18"() {
entry:
  %t440 = ptrtoint ptr @"clo.scheme.base:code:member-by" to i64
  %t441 = or i64 %t440, 4
  %t442 = call i64 @rt_root(i64 %t441)
  store i64 %t442, ptr @"scheme.base:member-by"
  ret i64 17
}

define i64 @"scheme.base:__init_19"() {
entry:
  %t520 = ptrtoint ptr @"clo.scheme.base:code:assoc" to i64
  %t521 = or i64 %t520, 4
  %t522 = call i64 @rt_root(i64 %t521)
  store i64 %t522, ptr @"scheme.base:assoc"
  ret i64 17
}

define i64 @"scheme.base:__init_20"() {
entry:
  %t542 = ptrtoint ptr @"clo.scheme.base:code:assoc-by" to i64
  %t543 = or i64 %t542, 4
  %t544 = call i64 @rt_root(i64 %t543)
  store i64 %t544, ptr @"scheme.base:assoc-by"
  ret i64 17
}

define i64 @"scheme.base:__init_21"() {
entry:
  %t562 = ptrtoint ptr @"clo.scheme.base:code:%for-each1" to i64
  %t563 = or i64 %t562, 4
  %t564 = call i64 @rt_root(i64 %t563)
  store i64 %t564, ptr @"scheme.base:%for-each1"
  ret i64 17
}

define i64 @"scheme.base:__init_22"() {
entry:
  %t627 = ptrtoint ptr @"clo.scheme.base:code:%for-eachn" to i64
  %t628 = or i64 %t627, 4
  %t629 = call i64 @rt_root(i64 %t628)
  store i64 %t629, ptr @"scheme.base:%for-eachn"
  ret i64 17
}

define i64 @"scheme.base:__init_23"() {
entry:
  %t670 = ptrtoint ptr @"clo.scheme.base:code:for-each" to i64
  %t671 = or i64 %t670, 4
  %t672 = call i64 @rt_root(i64 %t671)
  store i64 %t672, ptr @"scheme.base:for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_24"() {
entry:
  %t694 = ptrtoint ptr @"clo.scheme.base:code:list?" to i64
  %t695 = or i64 %t694, 4
  %t696 = call i64 @rt_root(i64 %t695)
  store i64 %t696, ptr @"scheme.base:list?"
  ret i64 17
}

define i64 @"scheme.base:__init_25"() {
entry:
  %t705 = ptrtoint ptr @"clo.scheme.base:code:zero?" to i64
  %t706 = or i64 %t705, 4
  %t707 = call i64 @rt_root(i64 %t706)
  store i64 %t707, ptr @"scheme.base:zero?"
  ret i64 17
}

define i64 @"scheme.base:__init_26"() {
entry:
  %t731 = ptrtoint ptr @"clo.scheme.base:code:list-tail" to i64
  %t732 = or i64 %t731, 4
  %t733 = call i64 @rt_root(i64 %t732)
  store i64 %t733, ptr @"scheme.base:list-tail"
  ret i64 17
}

define i64 @"scheme.base:__init_27"() {
entry:
  %t742 = ptrtoint ptr @"clo.scheme.base:code:list-ref" to i64
  %t743 = or i64 %t742, 4
  %t744 = call i64 @rt_root(i64 %t743)
  store i64 %t744, ptr @"scheme.base:list-ref"
  ret i64 17
}

define i64 @"scheme.base:__init_28"() {
entry:
  %t753 = ptrtoint ptr @"clo.scheme.base:code:list-set!" to i64
  %t754 = or i64 %t753, 4
  %t755 = call i64 @rt_root(i64 %t754)
  store i64 %t755, ptr @"scheme.base:list-set!"
  ret i64 17
}

define i64 @"scheme.base:__init_29"() {
entry:
  %t816 = ptrtoint ptr @"clo.scheme.base:code:make-list" to i64
  %t817 = or i64 %t816, 4
  %t818 = call i64 @rt_root(i64 %t817)
  store i64 %t818, ptr @"scheme.base:make-list"
  ret i64 17
}

define i64 @"scheme.base:__init_30"() {
entry:
  %t841 = ptrtoint ptr @"clo.scheme.base:code:%minmax-fold" to i64
  %t842 = or i64 %t841, 4
  %t843 = call i64 @rt_root(i64 %t842)
  store i64 %t843, ptr @"scheme.base:%minmax-fold"
  ret i64 17
}

define i64 @"scheme.base:__init_31"() {
entry:
  %t852 = ptrtoint ptr @"clo.scheme.base:code:%minmax" to i64
  %t853 = or i64 %t852, 4
  %t854 = call i64 @rt_root(i64 %t853)
  store i64 %t854, ptr @"scheme.base:%minmax"
  ret i64 17
}

define i64 @"scheme.base:__init_32"() {
entry:
  %t890 = ptrtoint ptr @"clo.scheme.base:code:max" to i64
  %t891 = or i64 %t890, 4
  %t892 = call i64 @rt_root(i64 %t891)
  store i64 %t892, ptr @"scheme.base:max"
  ret i64 17
}

define i64 @"scheme.base:__init_33"() {
entry:
  %t928 = ptrtoint ptr @"clo.scheme.base:code:min" to i64
  %t929 = or i64 %t928, 4
  %t930 = call i64 @rt_root(i64 %t929)
  store i64 %t930, ptr @"scheme.base:min"
  ret i64 17
}

define i64 @"scheme.base:__init_34"() {
entry:
  %t933 = ptrtoint ptr @"clo.scheme.base:code:complex?" to i64
  %t934 = or i64 %t933, 4
  %t935 = call i64 @rt_root(i64 %t934)
  store i64 %t935, ptr @"scheme.base:complex?"
  ret i64 17
}

define i64 @"scheme.base:__init_35"() {
entry:
  %t940 = ptrtoint ptr @"clo.scheme.base:code:exact-integer?" to i64
  %t941 = or i64 %t940, 4
  %t942 = call i64 @rt_root(i64 %t941)
  store i64 %t942, ptr @"scheme.base:exact-integer?"
  ret i64 17
}

define i64 @"scheme.base:__init_36"() {
entry:
  %t947 = ptrtoint ptr @"clo.scheme.base:code:rational?" to i64
  %t948 = or i64 %t947, 4
  %t949 = call i64 @rt_root(i64 %t948)
  store i64 %t949, ptr @"scheme.base:rational?"
  ret i64 17
}

define i64 @"scheme.base:__init_37"() {
entry:
  %t958 = ptrtoint ptr @"clo.scheme.base:code:positive?" to i64
  %t959 = or i64 %t958, 4
  %t960 = call i64 @rt_root(i64 %t959)
  store i64 %t960, ptr @"scheme.base:positive?"
  ret i64 17
}

define i64 @"scheme.base:__init_38"() {
entry:
  %t969 = ptrtoint ptr @"clo.scheme.base:code:negative?" to i64
  %t970 = or i64 %t969, 4
  %t971 = call i64 @rt_root(i64 %t970)
  store i64 %t971, ptr @"scheme.base:negative?"
  ret i64 17
}

define i64 @"scheme.base:__init_39"() {
entry:
  %t981 = ptrtoint ptr @"clo.scheme.base:code:even?" to i64
  %t982 = or i64 %t981, 4
  %t983 = call i64 @rt_root(i64 %t982)
  store i64 %t983, ptr @"scheme.base:even?"
  ret i64 17
}

define i64 @"scheme.base:__init_40"() {
entry:
  %t994 = ptrtoint ptr @"clo.scheme.base:code:odd?" to i64
  %t995 = or i64 %t994, 4
  %t996 = call i64 @rt_root(i64 %t995)
  store i64 %t996, ptr @"scheme.base:odd?"
  ret i64 17
}

define i64 @"scheme.base:__init_41"() {
entry:
  %t1014 = ptrtoint ptr @"clo.scheme.base:code:abs" to i64
  %t1015 = or i64 %t1014, 4
  %t1016 = call i64 @rt_root(i64 %t1015)
  store i64 %t1016, ptr @"scheme.base:abs"
  ret i64 17
}

define i64 @"scheme.base:__init_42"() {
entry:
  %t1027 = ptrtoint ptr @"clo.scheme.base:code:square" to i64
  %t1028 = or i64 %t1027, 4
  %t1029 = call i64 @rt_root(i64 %t1028)
  store i64 %t1029, ptr @"scheme.base:square"
  ret i64 17
}

define i64 @"scheme.base:__init_43"() {
entry:
  %t1046 = ptrtoint ptr @"clo.scheme.base:code:%gcd2" to i64
  %t1047 = or i64 %t1046, 4
  %t1048 = call i64 @rt_root(i64 %t1047)
  store i64 %t1048, ptr @"scheme.base:%gcd2"
  ret i64 17
}

define i64 @"scheme.base:__init_44"() {
entry:
  %t1078 = ptrtoint ptr @"clo.scheme.base:code:%gcd-fold" to i64
  %t1079 = or i64 %t1078, 4
  %t1080 = call i64 @rt_root(i64 %t1079)
  store i64 %t1080, ptr @"scheme.base:%gcd-fold"
  ret i64 17
}

define i64 @"scheme.base:__init_45"() {
entry:
  %t1122 = ptrtoint ptr @"clo.scheme.base:code:%lcm-fold" to i64
  %t1123 = or i64 %t1122, 4
  %t1124 = call i64 @rt_root(i64 %t1123)
  store i64 %t1124, ptr @"scheme.base:%lcm-fold"
  ret i64 17
}

define i64 @"scheme.base:__init_46"() {
entry:
  %t1147 = ptrtoint ptr @"clo.scheme.base:code:gcd" to i64
  %t1148 = or i64 %t1147, 4
  %t1149 = call i64 @rt_root(i64 %t1148)
  store i64 %t1149, ptr @"scheme.base:gcd"
  ret i64 17
}

define i64 @"scheme.base:__init_47"() {
entry:
  %t1172 = ptrtoint ptr @"clo.scheme.base:code:lcm" to i64
  %t1173 = or i64 %t1172, 4
  %t1174 = call i64 @rt_root(i64 %t1173)
  store i64 %t1174, ptr @"scheme.base:lcm"
  ret i64 17
}

define i64 @"scheme.base:__init_48"() {
entry:
  %t1225 = ptrtoint ptr @"clo.scheme.base:code:%expt-exact" to i64
  %t1226 = or i64 %t1225, 4
  %t1227 = call i64 @rt_root(i64 %t1226)
  store i64 %t1227, ptr @"scheme.base:%expt-exact"
  ret i64 17
}

define i64 @"scheme.base:__init_49"() {
entry:
  %t1257 = ptrtoint ptr @"clo.scheme.base:code:expt" to i64
  %t1258 = or i64 %t1257, 4
  %t1259 = call i64 @rt_root(i64 %t1258)
  store i64 %t1259, ptr @"scheme.base:expt"
  ret i64 17
}

define i64 @"scheme.base:__init_50"() {
entry:
  %t1285 = ptrtoint ptr @"clo.scheme.base:code:%isqrt-loop" to i64
  %t1286 = or i64 %t1285, 4
  %t1287 = call i64 @rt_root(i64 %t1286)
  store i64 %t1287, ptr @"scheme.base:%isqrt-loop"
  ret i64 17
}

define i64 @"scheme.base:__init_51"() {
entry:
  %t1303 = ptrtoint ptr @"clo.scheme.base:code:%isqrt" to i64
  %t1304 = or i64 %t1303, 4
  %t1305 = call i64 @rt_root(i64 %t1304)
  store i64 %t1305, ptr @"scheme.base:%isqrt"
  ret i64 17
}

define i64 @"scheme.base:__init_52"() {
entry:
  %t1369 = ptrtoint ptr @"clo.scheme.base:code:exact-integer-sqrt" to i64
  %t1370 = or i64 %t1369, 4
  %t1371 = call i64 @rt_root(i64 %t1370)
  store i64 %t1371, ptr @"scheme.base:exact-integer-sqrt"
  ret i64 17
}

define i64 @"scheme.base:__init_53"() {
entry:
  %t1376 = ptrtoint ptr @"clo.scheme.base:code:floor" to i64
  %t1377 = or i64 %t1376, 4
  %t1378 = call i64 @rt_root(i64 %t1377)
  store i64 %t1378, ptr @"scheme.base:floor"
  ret i64 17
}

define i64 @"scheme.base:__init_54"() {
entry:
  %t1383 = ptrtoint ptr @"clo.scheme.base:code:ceiling" to i64
  %t1384 = or i64 %t1383, 4
  %t1385 = call i64 @rt_root(i64 %t1384)
  store i64 %t1385, ptr @"scheme.base:ceiling"
  ret i64 17
}

define i64 @"scheme.base:__init_55"() {
entry:
  %t1390 = ptrtoint ptr @"clo.scheme.base:code:truncate" to i64
  %t1391 = or i64 %t1390, 4
  %t1392 = call i64 @rt_root(i64 %t1391)
  store i64 %t1392, ptr @"scheme.base:truncate"
  ret i64 17
}

define i64 @"scheme.base:__init_56"() {
entry:
  %t1397 = ptrtoint ptr @"clo.scheme.base:code:round" to i64
  %t1398 = or i64 %t1397, 4
  %t1399 = call i64 @rt_root(i64 %t1398)
  store i64 %t1399, ptr @"scheme.base:round"
  ret i64 17
}

define i64 @"scheme.base:__init_57"() {
entry:
  %t1402 = ptrtoint ptr @"clo.scheme.base:code:truncate-quotient" to i64
  %t1403 = or i64 %t1402, 4
  %t1404 = call i64 @rt_root(i64 %t1403)
  store i64 %t1404, ptr @"scheme.base:truncate-quotient"
  ret i64 17
}

define i64 @"scheme.base:__init_58"() {
entry:
  %t1407 = ptrtoint ptr @"clo.scheme.base:code:truncate-remainder" to i64
  %t1408 = or i64 %t1407, 4
  %t1409 = call i64 @rt_root(i64 %t1408)
  store i64 %t1409, ptr @"scheme.base:truncate-remainder"
  ret i64 17
}

define i64 @"scheme.base:__init_59"() {
entry:
  %t1412 = ptrtoint ptr @"clo.scheme.base:code:floor-remainder" to i64
  %t1413 = or i64 %t1412, 4
  %t1414 = call i64 @rt_root(i64 %t1413)
  store i64 %t1414, ptr @"scheme.base:floor-remainder"
  ret i64 17
}

define i64 @"scheme.base:__init_60"() {
entry:
  %t1426 = ptrtoint ptr @"clo.scheme.base:code:floor-quotient" to i64
  %t1427 = or i64 %t1426, 4
  %t1428 = call i64 @rt_root(i64 %t1427)
  store i64 %t1428, ptr @"scheme.base:floor-quotient"
  ret i64 17
}

define i64 @"scheme.base:__init_61"() {
entry:
  %t1438 = ptrtoint ptr @"clo.scheme.base:code:truncate/" to i64
  %t1439 = or i64 %t1438, 4
  %t1440 = call i64 @rt_root(i64 %t1439)
  store i64 %t1440, ptr @"scheme.base:truncate/"
  ret i64 17
}

define i64 @"scheme.base:__init_62"() {
entry:
  %t1455 = ptrtoint ptr @"clo.scheme.base:code:floor/" to i64
  %t1456 = or i64 %t1455, 4
  %t1457 = call i64 @rt_root(i64 %t1456)
  store i64 %t1457, ptr @"scheme.base:floor/"
  ret i64 17
}

define i64 @"scheme.base:__init_63"() {
entry:
  %t1469 = ptrtoint ptr @"clo.scheme.base:code:numerator" to i64
  %t1470 = or i64 %t1469, 4
  %t1471 = call i64 @rt_root(i64 %t1470)
  store i64 %t1471, ptr @"scheme.base:numerator"
  ret i64 17
}

define i64 @"scheme.base:__init_64"() {
entry:
  %t1487 = ptrtoint ptr @"clo.scheme.base:code:denominator" to i64
  %t1488 = or i64 %t1487, 4
  %t1489 = call i64 @rt_root(i64 %t1488)
  store i64 %t1489, ptr @"scheme.base:denominator"
  ret i64 17
}

define i64 @"scheme.base:__init_65"() {
entry:
  %t1492 = ptrtoint ptr @"clo.scheme.base:code:inexact" to i64
  %t1493 = or i64 %t1492, 4
  %t1494 = call i64 @rt_root(i64 %t1493)
  store i64 %t1494, ptr @"scheme.base:inexact"
  ret i64 17
}

define i64 @"scheme.base:__init_66"() {
entry:
  %t1497 = ptrtoint ptr @"clo.scheme.base:code:exact" to i64
  %t1498 = or i64 %t1497, 4
  %t1499 = call i64 @rt_root(i64 %t1498)
  store i64 %t1499, ptr @"scheme.base:exact"
  ret i64 17
}

define i64 @"scheme.base:__init_67"() {
entry:
  %t1512 = ptrtoint ptr @"clo.scheme.base:code:string" to i64
  %t1513 = or i64 %t1512, 4
  %t1514 = call i64 @rt_root(i64 %t1513)
  store i64 %t1514, ptr @"scheme.base:string"
  ret i64 17
}

define i64 @"scheme.base:__init_68"() {
entry:
  %t1529 = ptrtoint ptr @"clo.scheme.base:code:%str-concat" to i64
  %t1530 = or i64 %t1529, 4
  %t1531 = call i64 @rt_root(i64 %t1530)
  store i64 %t1531, ptr @"scheme.base:%str-concat"
  ret i64 17
}

define i64 @"scheme.base:__init_69"() {
entry:
  %t1551 = ptrtoint ptr @"clo.scheme.base:code:chr-cmp" to i64
  %t1552 = or i64 %t1551, 4
  %t1553 = call i64 @rt_root(i64 %t1552)
  store i64 %t1553, ptr @"scheme.base:chr-cmp"
  ret i64 17
}

define i64 @"scheme.base:__init_70"() {
entry:
  %t1588 = ptrtoint ptr @"clo.scheme.base:code:char=?" to i64
  %t1589 = or i64 %t1588, 4
  %t1590 = call i64 @rt_root(i64 %t1589)
  store i64 %t1590, ptr @"scheme.base:char=?"
  ret i64 17
}

define i64 @"scheme.base:__init_71"() {
entry:
  %t1625 = ptrtoint ptr @"clo.scheme.base:code:char<?" to i64
  %t1626 = or i64 %t1625, 4
  %t1627 = call i64 @rt_root(i64 %t1626)
  store i64 %t1627, ptr @"scheme.base:char<?"
  ret i64 17
}

define i64 @"scheme.base:__init_72"() {
entry:
  %t1662 = ptrtoint ptr @"clo.scheme.base:code:char>?" to i64
  %t1663 = or i64 %t1662, 4
  %t1664 = call i64 @rt_root(i64 %t1663)
  store i64 %t1664, ptr @"scheme.base:char>?"
  ret i64 17
}

define i64 @"scheme.base:__init_73"() {
entry:
  %t1707 = ptrtoint ptr @"clo.scheme.base:code:char<=?" to i64
  %t1708 = or i64 %t1707, 4
  %t1709 = call i64 @rt_root(i64 %t1708)
  store i64 %t1709, ptr @"scheme.base:char<=?"
  ret i64 17
}

define i64 @"scheme.base:__init_74"() {
entry:
  %t1752 = ptrtoint ptr @"clo.scheme.base:code:char>=?" to i64
  %t1753 = or i64 %t1752, 4
  %t1754 = call i64 @rt_root(i64 %t1753)
  store i64 %t1754, ptr @"scheme.base:char>=?"
  ret i64 17
}

define i64 @"scheme.base:__init_75"() {
entry:
  %t1869 = ptrtoint ptr @"clo.scheme.base:code:string->list" to i64
  %t1870 = or i64 %t1869, 4
  %t1871 = call i64 @rt_root(i64 %t1870)
  store i64 %t1871, ptr @"scheme.base:string->list"
  ret i64 17
}

define i64 @"scheme.base:__init_76"() {
entry:
  %t1879 = ptrtoint ptr @"clo.scheme.base:code:ns-digits" to i64
  %t1880 = or i64 %t1879, 4
  %t1881 = call i64 @rt_root(i64 %t1880)
  store i64 %t1881, ptr @"scheme.base:ns-digits"
  ret i64 17
}

define i64 @"scheme.base:__init_77"() {
entry:
  %t1909 = ptrtoint ptr @"clo.scheme.base:code:%ns-digit-char" to i64
  %t1910 = or i64 %t1909, 4
  %t1911 = call i64 @rt_root(i64 %t1910)
  store i64 %t1911, ptr @"scheme.base:%ns-digit-char"
  ret i64 17
}

define i64 @"scheme.base:__init_78"() {
entry:
  %t1945 = ptrtoint ptr @"clo.scheme.base:code:ns-digits-radix" to i64
  %t1946 = or i64 %t1945, 4
  %t1947 = call i64 @rt_root(i64 %t1946)
  store i64 %t1947, ptr @"scheme.base:ns-digits-radix"
  ret i64 17
}

define i64 @"scheme.base:__init_79"() {
entry:
  %t1980 = ptrtoint ptr @"clo.scheme.base:code:%radix-ok?" to i64
  %t1981 = or i64 %t1980, 4
  %t1982 = call i64 @rt_root(i64 %t1981)
  store i64 %t1982, ptr @"scheme.base:%radix-ok?"
  ret i64 17
}

define i64 @"scheme.base:__init_80"() {
entry:
  %t2231 = ptrtoint ptr @"clo.scheme.base:code:number->string" to i64
  %t2232 = or i64 %t2231, 4
  %t2233 = call i64 @rt_root(i64 %t2232)
  store i64 %t2233, ptr @"scheme.base:number->string"
  ret i64 17
}

define i64 @"scheme.base:__init_81"() {
entry:
  %t2311 = ptrtoint ptr @"clo.scheme.base:code:string->number" to i64
  %t2312 = or i64 %t2311, 4
  %t2313 = call i64 @rt_root(i64 %t2312)
  store i64 %t2313, ptr @"scheme.base:string->number"
  ret i64 17
}

define i64 @"scheme.base:__init_82"() {
entry:
  %t2338 = ptrtoint ptr @"clo.scheme.base:code:%raise-kinded" to i64
  %t2339 = or i64 %t2338, 4
  %t2340 = call i64 @rt_root(i64 %t2339)
  store i64 %t2340, ptr @"scheme.base:%raise-kinded"
  ret i64 17
}

define i64 @"scheme.base:__init_83"() {
entry:
  %t2371 = ptrtoint ptr @"clo.scheme.base:code:error" to i64
  %t2372 = or i64 %t2371, 4
  %t2373 = call i64 @rt_root(i64 %t2372)
  store i64 %t2373, ptr @"scheme.base:error"
  ret i64 17
}

define i64 @"scheme.base:__init_84"() {
entry:
  %t2404 = ptrtoint ptr @"clo.scheme.base:code:%read-error" to i64
  %t2405 = or i64 %t2404, 4
  %t2406 = call i64 @rt_root(i64 %t2405)
  store i64 %t2406, ptr @"scheme.base:%read-error"
  ret i64 17
}

define i64 @"scheme.base:__init_85"() {
entry:
  %t2415 = ptrtoint ptr @"clo.scheme.base:code_640" to i64
  %t2416 = or i64 %t2415, 4
  %t2417 = call i64 @rt_set_trap_raiser(ptr @__apply0, i64 %t2416)
  %t2418 = call i64 @rt_root(i64 2)
  store i64 %t2418, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define i64 @"scheme.base:__init_86"() {
entry:
  %t2574 = ptrtoint ptr @"clo.scheme.base:code:call-with-current-continuation" to i64
  %t2575 = or i64 %t2574, 4
  %t2576 = call i64 @rt_root(i64 %t2575)
  store i64 %t2576, ptr @"scheme.base:call-with-current-continuation"
  ret i64 17
}

define i64 @"scheme.base:__init_87"() {
entry:
  %t2584 = ptrtoint ptr @"clo.scheme.base:code:call/cc" to i64
  %t2585 = or i64 %t2584, 4
  %t2586 = call i64 @rt_root(i64 %t2585)
  store i64 %t2586, ptr @"scheme.base:call/cc"
  ret i64 17
}

define i64 @"scheme.base:__init_88"() {
entry:
  %t2617 = ptrtoint ptr @"clo.scheme.base:code:with-exception-handler" to i64
  %t2618 = or i64 %t2617, 4
  %t2619 = call i64 @rt_root(i64 %t2618)
  store i64 %t2619, ptr @"scheme.base:with-exception-handler"
  ret i64 17
}

define i64 @"scheme.base:__init_89"() {
entry:
  %t2649 = ptrtoint ptr @"clo.scheme.base:code:raise" to i64
  %t2650 = or i64 %t2649, 4
  %t2651 = call i64 @rt_root(i64 %t2650)
  store i64 %t2651, ptr @"scheme.base:raise"
  ret i64 17
}

define i64 @"scheme.base:__init_90"() {
entry:
  %t2702 = ptrtoint ptr @"clo.scheme.base:code:raise-continuable" to i64
  %t2703 = or i64 %t2702, 4
  %t2704 = call i64 @rt_root(i64 %t2703)
  store i64 %t2704, ptr @"scheme.base:raise-continuable"
  ret i64 17
}

define i64 @"scheme.base:__init_91"() {
entry:
  %t2804 = ptrtoint ptr @"clo.scheme.base:code:features" to i64
  %t2805 = or i64 %t2804, 4
  %t2806 = call i64 @rt_root(i64 %t2805)
  store i64 %t2806, ptr @"scheme.base:features"
  ret i64 17
}

define i64 @"scheme.base:__init_92"() {
entry:
  %t2809 = ptrtoint ptr @"clo.scheme.base:code:error-object?" to i64
  %t2810 = or i64 %t2809, 4
  %t2811 = call i64 @rt_root(i64 %t2810)
  store i64 %t2811, ptr @"scheme.base:error-object?"
  ret i64 17
}

define i64 @"scheme.base:__init_93"() {
entry:
  %t2814 = ptrtoint ptr @"clo.scheme.base:code:error-object-message" to i64
  %t2815 = or i64 %t2814, 4
  %t2816 = call i64 @rt_root(i64 %t2815)
  store i64 %t2816, ptr @"scheme.base:error-object-message"
  ret i64 17
}

define i64 @"scheme.base:__init_94"() {
entry:
  %t2819 = ptrtoint ptr @"clo.scheme.base:code:error-object-irritants" to i64
  %t2820 = or i64 %t2819, 4
  %t2821 = call i64 @rt_root(i64 %t2820)
  store i64 %t2821, ptr @"scheme.base:error-object-irritants"
  ret i64 17
}

define i64 @"scheme.base:__init_95"() {
entry:
  %t2831 = ptrtoint ptr @"clo.scheme.base:code:read-error?" to i64
  %t2832 = or i64 %t2831, 4
  %t2833 = call i64 @rt_root(i64 %t2832)
  store i64 %t2833, ptr @"scheme.base:read-error?"
  ret i64 17
}

define i64 @"scheme.base:__init_96"() {
entry:
  %t2843 = ptrtoint ptr @"clo.scheme.base:code:file-error?" to i64
  %t2844 = or i64 %t2843, 4
  %t2845 = call i64 @rt_root(i64 %t2844)
  store i64 %t2845, ptr @"scheme.base:file-error?"
  ret i64 17
}

define i64 @"scheme.base:__init_97"() {
entry:
  %t3025 = ptrtoint ptr @"clo.scheme.base:code:make-parameter" to i64
  %t3026 = or i64 %t3025, 4
  %t3027 = call i64 @rt_root(i64 %t3026)
  store i64 %t3027, ptr @"scheme.base:make-parameter"
  ret i64 17
}

define i64 @"scheme.base:__init_98"() {
entry:
  %t3101 = ptrtoint ptr @"clo.scheme.base:code:with-parameters" to i64
  %t3102 = or i64 %t3101, 4
  %t3103 = call i64 @rt_root(i64 %t3102)
  store i64 %t3103, ptr @"scheme.base:with-parameters"
  ret i64 17
}

define i64 @"scheme.base:__init_99"() {
entry:
  %t3141 = ptrtoint ptr @"clo.scheme.base:code:list->vector" to i64
  %t3142 = or i64 %t3141, 4
  %t3143 = call i64 @rt_root(i64 %t3142)
  store i64 %t3143, ptr @"scheme.base:list->vector"
  ret i64 17
}

define i64 @"scheme.base:__init_100"() {
entry:
  %t3166 = ptrtoint ptr @"clo.scheme.base:code:vector" to i64
  %t3167 = or i64 %t3166, 4
  %t3168 = call i64 @rt_root(i64 %t3167)
  store i64 %t3168, ptr @"scheme.base:vector"
  ret i64 17
}

define i64 @"scheme.base:__init_101"() {
entry:
  %t3183 = ptrtoint ptr @"clo.scheme.base:code:bytevector" to i64
  %t3184 = or i64 %t3183, 4
  %t3185 = call i64 @rt_root(i64 %t3184)
  store i64 %t3185, ptr @"scheme.base:bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_102"() {
entry:
  %t3190 = ptrtoint ptr @"clo.scheme.base:code:rng-start" to i64
  %t3191 = or i64 %t3190, 4
  %t3192 = call i64 @rt_root(i64 %t3191)
  store i64 %t3192, ptr @"scheme.base:rng-start"
  ret i64 17
}

define i64 @"scheme.base:__init_103"() {
entry:
  %t3202 = ptrtoint ptr @"clo.scheme.base:code:rng-end" to i64
  %t3203 = or i64 %t3202, 4
  %t3204 = call i64 @rt_root(i64 %t3203)
  store i64 %t3204, ptr @"scheme.base:rng-end"
  ret i64 17
}

define i64 @"scheme.base:__init_104"() {
entry:
  %t3267 = ptrtoint ptr @"clo.scheme.base:code:rng-check" to i64
  %t3268 = or i64 %t3267, 4
  %t3269 = call i64 @rt_root(i64 %t3268)
  store i64 %t3269, ptr @"scheme.base:rng-check"
  ret i64 17
}

define i64 @"scheme.base:__init_105"() {
entry:
  %t3285 = ptrtoint ptr @"clo.scheme.base:code:assv" to i64
  %t3286 = or i64 %t3285, 4
  %t3287 = call i64 @rt_root(i64 %t3286)
  store i64 %t3287, ptr @"scheme.base:assv"
  ret i64 17
}

define i64 @"scheme.base:__init_106"() {
entry:
  %t3314 = ptrtoint ptr @"clo.scheme.base:code:list-copy" to i64
  %t3315 = or i64 %t3314, 4
  %t3316 = call i64 @rt_root(i64 %t3315)
  store i64 %t3316, ptr @"scheme.base:list-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_107"() {
entry:
  %t3341 = ptrtoint ptr @"clo.scheme.base:code:boolean=?" to i64
  %t3342 = or i64 %t3341, 4
  %t3343 = call i64 @rt_root(i64 %t3342)
  store i64 %t3343, ptr @"scheme.base:boolean=?"
  ret i64 17
}

define i64 @"scheme.base:__init_108"() {
entry:
  %t3368 = ptrtoint ptr @"clo.scheme.base:code:symbol=?" to i64
  %t3369 = or i64 %t3368, 4
  %t3370 = call i64 @rt_root(i64 %t3369)
  store i64 %t3370, ptr @"scheme.base:symbol=?"
  ret i64 17
}

define i64 @"scheme.base:__init_109"() {
entry:
  %t3385 = ptrtoint ptr @"clo.scheme.base:code:eqv-chain?" to i64
  %t3386 = or i64 %t3385, 4
  %t3387 = call i64 @rt_root(i64 %t3386)
  store i64 %t3387, ptr @"scheme.base:eqv-chain?"
  ret i64 17
}

define i64 @"scheme.base:__init_110"() {
entry:
  %t3487 = ptrtoint ptr @"clo.scheme.base:code:str-cmp" to i64
  %t3488 = or i64 %t3487, 4
  %t3489 = call i64 @rt_root(i64 %t3488)
  store i64 %t3489, ptr @"scheme.base:str-cmp"
  ret i64 17
}

define i64 @"scheme.base:__init_111"() {
entry:
  %t3508 = ptrtoint ptr @"clo.scheme.base:code:str-chain?" to i64
  %t3509 = or i64 %t3508, 4
  %t3510 = call i64 @rt_root(i64 %t3509)
  store i64 %t3510, ptr @"scheme.base:str-chain?"
  ret i64 17
}

define i64 @"scheme.base:__init_112"() {
entry:
  %t3522 = ptrtoint ptr @"clo.scheme.base:code:str-chain-list?" to i64
  %t3523 = or i64 %t3522, 4
  %t3524 = call i64 @rt_root(i64 %t3523)
  store i64 %t3524, ptr @"scheme.base:str-chain-list?"
  ret i64 17
}

define i64 @"scheme.base:__init_113"() {
entry:
  %t3565 = ptrtoint ptr @"clo.scheme.base:code:string<?" to i64
  %t3566 = or i64 %t3565, 4
  %t3567 = call i64 @rt_root(i64 %t3566)
  store i64 %t3567, ptr @"scheme.base:string<?"
  ret i64 17
}

define i64 @"scheme.base:__init_114"() {
entry:
  %t3608 = ptrtoint ptr @"clo.scheme.base:code:string>?" to i64
  %t3609 = or i64 %t3608, 4
  %t3610 = call i64 @rt_root(i64 %t3609)
  store i64 %t3610, ptr @"scheme.base:string>?"
  ret i64 17
}

define i64 @"scheme.base:__init_115"() {
entry:
  %t3652 = ptrtoint ptr @"clo.scheme.base:code:string<=?" to i64
  %t3653 = or i64 %t3652, 4
  %t3654 = call i64 @rt_root(i64 %t3653)
  store i64 %t3654, ptr @"scheme.base:string<=?"
  ret i64 17
}

define i64 @"scheme.base:__init_116"() {
entry:
  %t3696 = ptrtoint ptr @"clo.scheme.base:code:string>=?" to i64
  %t3697 = or i64 %t3696, 4
  %t3698 = call i64 @rt_root(i64 %t3697)
  store i64 %t3698, ptr @"scheme.base:string>=?"
  ret i64 17
}

define i64 @"scheme.base:__init_117"() {
entry:
  %t3813 = ptrtoint ptr @"clo.scheme.base:code:vector->list" to i64
  %t3814 = or i64 %t3813, 4
  %t3815 = call i64 @rt_root(i64 %t3814)
  store i64 %t3815, ptr @"scheme.base:vector->list"
  ret i64 17
}

define i64 @"scheme.base:__init_118"() {
entry:
  %t3956 = ptrtoint ptr @"clo.scheme.base:code:vector-copy" to i64
  %t3957 = or i64 %t3956, 4
  %t3958 = call i64 @rt_root(i64 %t3957)
  store i64 %t3958, ptr @"scheme.base:vector-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_119"() {
entry:
  %t4093 = ptrtoint ptr @"clo.scheme.base:code:vector-append" to i64
  %t4094 = or i64 %t4093, 4
  %t4095 = call i64 @rt_root(i64 %t4094)
  store i64 %t4095, ptr @"scheme.base:vector-append"
  ret i64 17
}

define i64 @"scheme.base:__init_120"() {
entry:
  %t4116 = ptrtoint ptr @"clo.scheme.base:code:vec-total" to i64
  %t4117 = or i64 %t4116, 4
  %t4118 = call i64 @rt_root(i64 %t4117)
  store i64 %t4118, ptr @"scheme.base:vec-total"
  ret i64 17
}

define i64 @"scheme.base:__init_121"() {
entry:
  %t4224 = ptrtoint ptr @"clo.scheme.base:code:vector-fill!" to i64
  %t4225 = or i64 %t4224, 4
  %t4226 = call i64 @rt_root(i64 %t4225)
  store i64 %t4226, ptr @"scheme.base:vector-fill!"
  ret i64 17
}

define i64 @"scheme.base:__init_122"() {
entry:
  %t4547 = ptrtoint ptr @"clo.scheme.base:code:vector-copy!" to i64
  %t4548 = or i64 %t4547, 4
  %t4549 = call i64 @rt_root(i64 %t4548)
  store i64 %t4549, ptr @"scheme.base:vector-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_123"() {
entry:
  %t4737 = ptrtoint ptr @"clo.scheme.base:code:vector-map" to i64
  %t4738 = or i64 %t4737, 4
  %t4739 = call i64 @rt_root(i64 %t4738)
  store i64 %t4739, ptr @"scheme.base:vector-map"
  ret i64 17
}

define i64 @"scheme.base:__init_124"() {
entry:
  %t4905 = ptrtoint ptr @"clo.scheme.base:code:vector-for-each" to i64
  %t4906 = or i64 %t4905, 4
  %t4907 = call i64 @rt_root(i64 %t4906)
  store i64 %t4907, ptr @"scheme.base:vector-for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_125"() {
entry:
  %t4931 = ptrtoint ptr @"clo.scheme.base:code:vec-min-len" to i64
  %t4932 = or i64 %t4931, 4
  %t4933 = call i64 @rt_root(i64 %t4932)
  store i64 %t4933, ptr @"scheme.base:vec-min-len"
  ret i64 17
}

define i64 @"scheme.base:__init_126"() {
entry:
  %t4947 = ptrtoint ptr @"clo.scheme.base:code:vec-nth" to i64
  %t4948 = or i64 %t4947, 4
  %t4949 = call i64 @rt_root(i64 %t4948)
  store i64 %t4949, ptr @"scheme.base:vec-nth"
  ret i64 17
}

define i64 @"scheme.base:__init_127"() {
entry:
  %t5090 = ptrtoint ptr @"clo.scheme.base:code:string->vector" to i64
  %t5091 = or i64 %t5090, 4
  %t5092 = call i64 @rt_root(i64 %t5091)
  store i64 %t5092, ptr @"scheme.base:string->vector"
  ret i64 17
}

define i64 @"scheme.base:__init_128"() {
entry:
  %t5163 = ptrtoint ptr @"clo.scheme.base:code:vector->string" to i64
  %t5164 = or i64 %t5163, 4
  %t5165 = call i64 @rt_root(i64 %t5164)
  store i64 %t5165, ptr @"scheme.base:vector->string"
  ret i64 17
}

define i64 @"scheme.base:__init_129"() {
entry:
  %t5320 = ptrtoint ptr @"clo.scheme.base:code:string-map" to i64
  %t5321 = or i64 %t5320, 4
  %t5322 = call i64 @rt_root(i64 %t5321)
  store i64 %t5322, ptr @"scheme.base:string-map"
  ret i64 17
}

define i64 @"scheme.base:__init_130"() {
entry:
  %t5365 = ptrtoint ptr @"clo.scheme.base:code:str-map-call" to i64
  %t5366 = or i64 %t5365, 4
  %t5367 = call i64 @rt_root(i64 %t5366)
  store i64 %t5367, ptr @"scheme.base:str-map-call"
  ret i64 17
}

define i64 @"scheme.base:__init_131"() {
entry:
  %t5387 = ptrtoint ptr @"clo.scheme.base:code:str-map-piece" to i64
  %t5388 = or i64 %t5387, 4
  %t5389 = call i64 @rt_root(i64 %t5388)
  store i64 %t5389, ptr @"scheme.base:str-map-piece"
  ret i64 17
}

define i64 @"scheme.base:__init_132"() {
entry:
  %t5432 = ptrtoint ptr @"clo.scheme.base:code:str-map-rest" to i64
  %t5433 = or i64 %t5432, 4
  %t5434 = call i64 @rt_root(i64 %t5433)
  store i64 %t5434, ptr @"scheme.base:str-map-rest"
  ret i64 17
}

define i64 @"scheme.base:__init_133"() {
entry:
  %t5544 = ptrtoint ptr @"clo.scheme.base:code:str-concat-reverse" to i64
  %t5545 = or i64 %t5544, 4
  %t5546 = call i64 @rt_root(i64 %t5545)
  store i64 %t5546, ptr @"scheme.base:str-concat-reverse"
  ret i64 17
}

define i64 @"scheme.base:__init_134"() {
entry:
  %t5567 = ptrtoint ptr @"clo.scheme.base:code:str-total-length" to i64
  %t5568 = or i64 %t5567, 4
  %t5569 = call i64 @rt_root(i64 %t5568)
  store i64 %t5569, ptr @"scheme.base:str-total-length"
  ret i64 17
}

define i64 @"scheme.base:__init_135"() {
entry:
  %t5735 = ptrtoint ptr @"clo.scheme.base:code:string-for-each" to i64
  %t5736 = or i64 %t5735, 4
  %t5737 = call i64 @rt_root(i64 %t5736)
  store i64 %t5737, ptr @"scheme.base:string-for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_136"() {
entry:
  %t5761 = ptrtoint ptr @"clo.scheme.base:code:str-min-len" to i64
  %t5762 = or i64 %t5761, 4
  %t5763 = call i64 @rt_root(i64 %t5762)
  store i64 %t5763, ptr @"scheme.base:str-min-len"
  ret i64 17
}

define i64 @"scheme.base:__init_137"() {
entry:
  %t5777 = ptrtoint ptr @"clo.scheme.base:code:str-nth" to i64
  %t5778 = or i64 %t5777, 4
  %t5779 = call i64 @rt_root(i64 %t5778)
  store i64 %t5779, ptr @"scheme.base:str-nth"
  ret i64 17
}

define i64 @"scheme.base:__init_138"() {
entry:
  %t5885 = ptrtoint ptr @"clo.scheme.base:code:string-fill!" to i64
  %t5886 = or i64 %t5885, 4
  %t5887 = call i64 @rt_root(i64 %t5886)
  store i64 %t5887, ptr @"scheme.base:string-fill!"
  ret i64 17
}

define i64 @"scheme.base:__init_139"() {
entry:
  %t6208 = ptrtoint ptr @"clo.scheme.base:code:string-copy!" to i64
  %t6209 = or i64 %t6208, 4
  %t6210 = call i64 @rt_root(i64 %t6209)
  store i64 %t6210, ptr @"scheme.base:string-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_140"() {
entry:
  %t6351 = ptrtoint ptr @"clo.scheme.base:code:bytevector-copy" to i64
  %t6352 = or i64 %t6351, 4
  %t6353 = call i64 @rt_root(i64 %t6352)
  store i64 %t6353, ptr @"scheme.base:bytevector-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_141"() {
entry:
  %t6674 = ptrtoint ptr @"clo.scheme.base:code:bytevector-copy!" to i64
  %t6675 = or i64 %t6674, 4
  %t6676 = call i64 @rt_root(i64 %t6675)
  store i64 %t6676, ptr @"scheme.base:bytevector-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_142"() {
entry:
  %t6811 = ptrtoint ptr @"clo.scheme.base:code:bytevector-append" to i64
  %t6812 = or i64 %t6811, 4
  %t6813 = call i64 @rt_root(i64 %t6812)
  store i64 %t6813, ptr @"scheme.base:bytevector-append"
  ret i64 17
}

define i64 @"scheme.base:__init_143"() {
entry:
  %t6834 = ptrtoint ptr @"clo.scheme.base:code:bv-total" to i64
  %t6835 = or i64 %t6834, 4
  %t6836 = call i64 @rt_root(i64 %t6835)
  store i64 %t6836, ptr @"scheme.base:bv-total"
  ret i64 17
}

define i64 @"scheme.base:__init_144"() {
entry:
  %t6837 = call i64 @rt_root(i64 8000000)
  store i64 %t6837, ptr @"scheme.base:rat-max-denom"
  ret i64 17
}

define i64 @"scheme.base:__init_145"() {
entry:
  %t6886 = ptrtoint ptr @"clo.scheme.base:code:rationalize" to i64
  %t6887 = or i64 %t6886, 4
  %t6888 = call i64 @rt_root(i64 %t6887)
  store i64 %t6888, ptr @"scheme.base:rationalize"
  ret i64 17
}

define i64 @"scheme.base:__init_146"() {
entry:
  %t7007 = ptrtoint ptr @"clo.scheme.base:code:rat-exact" to i64
  %t7008 = or i64 %t7007, 4
  %t7009 = call i64 @rt_root(i64 %t7008)
  store i64 %t7009, ptr @"scheme.base:rat-exact"
  ret i64 17
}

define i64 @"scheme.base:__init_147"() {
entry:
  %t7011 = ptrtoint ptr @"clo.scheme.base:code:rat-ceil" to i64
  %t7012 = or i64 %t7011, 4
  %t7013 = call i64 @rt_root(i64 %t7012)
  store i64 %t7013, ptr @"scheme.base:rat-ceil"
  ret i64 17
}

define i64 @"scheme.base:__init_148"() {
entry:
  %t7015 = ptrtoint ptr @"clo.scheme.base:code:rat-floor" to i64
  %t7016 = or i64 %t7015, 4
  %t7017 = call i64 @rt_root(i64 %t7016)
  store i64 %t7017, ptr @"scheme.base:rat-floor"
  ret i64 17
}

define i64 @"scheme.base:__init_149"() {
entry:
  %t7138 = ptrtoint ptr @"clo.scheme.base:code:rat-inexact" to i64
  %t7139 = or i64 %t7138, 4
  %t7140 = call i64 @rt_root(i64 %t7139)
  store i64 %t7140, ptr @"scheme.base:rat-inexact"
  ret i64 17
}

define i64 @"scheme.base:__init_150"() {
entry:
  %t7166 = ptrtoint ptr @"clo.scheme.base:code:rat-num-in" to i64
  %t7167 = or i64 %t7166, 4
  %t7168 = call i64 @rt_root(i64 %t7167)
  store i64 %t7168, ptr @"scheme.base:rat-num-in"
  ret i64 17
}

define i64 @"scheme.base:__init_151"() {
entry:
  %t7194 = ptrtoint ptr @"clo.scheme.base:code:rat-ceil-flo" to i64
  %t7195 = or i64 %t7194, 4
  %t7196 = call i64 @rt_root(i64 %t7195)
  store i64 %t7196, ptr @"scheme.base:rat-ceil-flo"
  ret i64 17
}

define i64 @"scheme.base:__init_152"() {
entry:
  %t7223 = ptrtoint ptr @"clo.scheme.base:code:values" to i64
  %t7224 = or i64 %t7223, 4
  %t7225 = call i64 @rt_root(i64 %t7224)
  store i64 %t7225, ptr @"scheme.base:values"
  ret i64 17
}

define i64 @"scheme.base:__init_153"() {
entry:
  %t7267 = ptrtoint ptr @"clo.scheme.base:code:call-with-values" to i64
  %t7268 = or i64 %t7267, 4
  %t7269 = call i64 @rt_root(i64 %t7268)
  store i64 %t7269, ptr @"scheme.base:call-with-values"
  ret i64 17
}

define i64 @"scheme.base:__init_154"() {
entry:
  %t7664 = ptrtoint ptr @"clo.scheme.base:code:rd-report" to i64
  %t7665 = or i64 %t7664, 4
  %t7666 = call i64 @rt_root(i64 %t7665)
  store i64 %t7666, ptr @"scheme.base:rd-report"
  ret i64 17
}

define i64 @"scheme.base:__init_155"() {
entry:
  %t7671 = ptrtoint ptr @"clo.scheme.base:code:port?" to i64
  %t7672 = or i64 %t7671, 4
  %t7673 = call i64 @rt_root(i64 %t7672)
  store i64 %t7673, ptr @"scheme.base:port?"
  ret i64 17
}

define i64 @"scheme.base:__init_156"() {
entry:
  %t7683 = ptrtoint ptr @"clo.scheme.base:code:input-port?" to i64
  %t7684 = or i64 %t7683, 4
  %t7685 = call i64 @rt_root(i64 %t7684)
  store i64 %t7685, ptr @"scheme.base:input-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_157"() {
entry:
  %t7696 = ptrtoint ptr @"clo.scheme.base:code:output-port?" to i64
  %t7697 = or i64 %t7696, 4
  %t7698 = call i64 @rt_root(i64 %t7697)
  store i64 %t7698, ptr @"scheme.base:output-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_158"() {
entry:
  %t7709 = ptrtoint ptr @"clo.scheme.base:code:textual-port?" to i64
  %t7710 = or i64 %t7709, 4
  %t7711 = call i64 @rt_root(i64 %t7710)
  store i64 %t7711, ptr @"scheme.base:textual-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_159"() {
entry:
  %t7721 = ptrtoint ptr @"clo.scheme.base:code:binary-port?" to i64
  %t7722 = or i64 %t7721, 4
  %t7723 = call i64 @rt_root(i64 %t7722)
  store i64 %t7723, ptr @"scheme.base:binary-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_160"() {
entry:
  %t7734 = ptrtoint ptr @"clo.scheme.base:code:input-port-open?" to i64
  %t7735 = or i64 %t7734, 4
  %t7736 = call i64 @rt_root(i64 %t7735)
  store i64 %t7736, ptr @"scheme.base:input-port-open?"
  ret i64 17
}

define i64 @"scheme.base:__init_161"() {
entry:
  %t7747 = ptrtoint ptr @"clo.scheme.base:code:output-port-open?" to i64
  %t7748 = or i64 %t7747, 4
  %t7749 = call i64 @rt_root(i64 %t7748)
  store i64 %t7749, ptr @"scheme.base:output-port-open?"
  ret i64 17
}

define i64 @"scheme.base:__init_162"() {
entry:
  %t7787 = ptrtoint ptr @"clo.scheme.base:code:%check-input-port" to i64
  %t7788 = or i64 %t7787, 4
  %t7789 = call i64 @rt_root(i64 %t7788)
  store i64 %t7789, ptr @"scheme.base:%check-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_163"() {
entry:
  %t7808 = ptrtoint ptr @"clo.scheme.base:code:%input-port-arg1" to i64
  %t7809 = or i64 %t7808, 4
  %t7810 = call i64 @rt_root(i64 %t7809)
  store i64 %t7810, ptr @"scheme.base:%input-port-arg1"
  ret i64 17
}

define i64 @"scheme.base:__init_164"() {
entry:
  %t7838 = ptrtoint ptr @"clo.scheme.base:code:%check-output-port" to i64
  %t7839 = or i64 %t7838, 4
  %t7840 = call i64 @rt_root(i64 %t7839)
  store i64 %t7840, ptr @"scheme.base:%check-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_165"() {
entry:
  %t7844 = ptrtoint ptr @"clo.scheme.base:code:open-input-string" to i64
  %t7845 = or i64 %t7844, 4
  %t7846 = call i64 @rt_root(i64 %t7845)
  store i64 %t7846, ptr @"scheme.base:open-input-string"
  ret i64 17
}

define i64 @"scheme.base:__init_166"() {
entry:
  %t7867 = ptrtoint ptr @"clo.scheme.base:code:%port-at-eof?" to i64
  %t7868 = or i64 %t7867, 4
  %t7869 = call i64 @rt_root(i64 %t7868)
  store i64 %t7869, ptr @"scheme.base:%port-at-eof?"
  ret i64 17
}

define i64 @"scheme.base:__init_167"() {
entry:
  %t8033 = ptrtoint ptr @"clo.scheme.base:code:read-char" to i64
  %t8034 = or i64 %t8033, 4
  %t8035 = call i64 @rt_root(i64 %t8034)
  store i64 %t8035, ptr @"scheme.base:read-char"
  ret i64 17
}

define i64 @"scheme.base:__init_168"() {
entry:
  %t8172 = ptrtoint ptr @"clo.scheme.base:code:peek-char" to i64
  %t8173 = or i64 %t8172, 4
  %t8174 = call i64 @rt_root(i64 %t8173)
  store i64 %t8174, ptr @"scheme.base:peek-char"
  ret i64 17
}

define i64 @"scheme.base:__init_169"() {
entry:
  %t8424 = ptrtoint ptr @"clo.scheme.base:code:read-line" to i64
  %t8425 = or i64 %t8424, 4
  %t8426 = call i64 @rt_root(i64 %t8425)
  store i64 %t8426, ptr @"scheme.base:read-line"
  ret i64 17
}

define i64 @"scheme.base:__init_170"() {
entry:
  %t8644 = ptrtoint ptr @"clo.scheme.base:code:read-string" to i64
  %t8645 = or i64 %t8644, 4
  %t8646 = call i64 @rt_root(i64 %t8645)
  store i64 %t8646, ptr @"scheme.base:read-string"
  ret i64 17
}

define i64 @"scheme.base:__init_171"() {
entry:
  %t8665 = ptrtoint ptr @"clo.scheme.base:code:open-output-string" to i64
  %t8666 = or i64 %t8665, 4
  %t8667 = call i64 @rt_root(i64 %t8666)
  store i64 %t8667, ptr @"scheme.base:open-output-string"
  ret i64 17
}

define i64 @"scheme.base:__init_172"() {
entry:
  %t8706 = ptrtoint ptr @"clo.scheme.base:code:get-output-string" to i64
  %t8707 = or i64 %t8706, 4
  %t8708 = call i64 @rt_root(i64 %t8707)
  store i64 %t8708, ptr @"scheme.base:get-output-string"
  ret i64 17
}

define i64 @"scheme.base:__init_173"() {
entry:
  %t8807 = ptrtoint ptr @"clo.scheme.base:code:flush-output-port" to i64
  %t8808 = or i64 %t8807, 4
  %t8809 = call i64 @rt_root(i64 %t8808)
  store i64 %t8809, ptr @"scheme.base:flush-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_174"() {
entry:
  %t8851 = ptrtoint ptr @"clo.scheme.base:code:close-port" to i64
  %t8852 = or i64 %t8851, 4
  %t8853 = call i64 @rt_root(i64 %t8852)
  store i64 %t8853, ptr @"scheme.base:close-port"
  ret i64 17
}

define i64 @"scheme.base:__init_175"() {
entry:
  %t8880 = ptrtoint ptr @"clo.scheme.base:code:close-input-port" to i64
  %t8881 = or i64 %t8880, 4
  %t8882 = call i64 @rt_root(i64 %t8881)
  store i64 %t8882, ptr @"scheme.base:close-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_176"() {
entry:
  %t8909 = ptrtoint ptr @"clo.scheme.base:code:close-output-port" to i64
  %t8910 = or i64 %t8909, 4
  %t8911 = call i64 @rt_root(i64 %t8910)
  store i64 %t8911, ptr @"scheme.base:close-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_177"() {
entry:
  %t9012 = ptrtoint ptr @"clo.scheme.base:code:char-ready?" to i64
  %t9013 = or i64 %t9012, 4
  %t9014 = call i64 @rt_root(i64 %t9013)
  store i64 %t9014, ptr @"scheme.base:char-ready?"
  ret i64 17
}

define i64 @"scheme.base:__init_178"() {
entry:
  %t9045 = ptrtoint ptr @"clo.scheme.base:code:u8-ready?" to i64
  %t9046 = or i64 %t9045, 4
  %t9047 = call i64 @rt_root(i64 %t9046)
  store i64 %t9047, ptr @"scheme.base:u8-ready?"
  ret i64 17
}

define i64 @"scheme.base:__init_179"() {
entry:
  %t9097 = ptrtoint ptr @"clo.scheme.base:code:%check-binary-port" to i64
  %t9098 = or i64 %t9097, 4
  %t9099 = call i64 @rt_root(i64 %t9098)
  store i64 %t9099, ptr @"scheme.base:%check-binary-port"
  ret i64 17
}

define i64 @"scheme.base:__init_180"() {
entry:
  %t9117 = ptrtoint ptr @"clo.scheme.base:code:%binary-input-arg" to i64
  %t9118 = or i64 %t9117, 4
  %t9119 = call i64 @rt_root(i64 %t9118)
  store i64 %t9119, ptr @"scheme.base:%binary-input-arg"
  ret i64 17
}

define i64 @"scheme.base:__init_181"() {
entry:
  %t9137 = ptrtoint ptr @"clo.scheme.base:code:%binary-output-arg" to i64
  %t9138 = or i64 %t9137, 4
  %t9139 = call i64 @rt_root(i64 %t9138)
  store i64 %t9139, ptr @"scheme.base:%binary-output-arg"
  ret i64 17
}

define i64 @"scheme.base:__init_182"() {
entry:
  %t9251 = ptrtoint ptr @"clo.scheme.base:code:%byte-range" to i64
  %t9252 = or i64 %t9251, 4
  %t9253 = call i64 @rt_root(i64 %t9252)
  store i64 %t9253, ptr @"scheme.base:%byte-range"
  ret i64 17
}

define i64 @"scheme.base:__init_183"() {
entry:
  %t9277 = ptrtoint ptr @"clo.scheme.base:code:open-input-bytevector" to i64
  %t9278 = or i64 %t9277, 4
  %t9279 = call i64 @rt_root(i64 %t9278)
  store i64 %t9279, ptr @"scheme.base:open-input-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_184"() {
entry:
  %t9284 = ptrtoint ptr @"clo.scheme.base:code:open-output-bytevector" to i64
  %t9285 = or i64 %t9284, 4
  %t9286 = call i64 @rt_root(i64 %t9285)
  store i64 %t9286, ptr @"scheme.base:open-output-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_185"() {
entry:
  %t9322 = ptrtoint ptr @"clo.scheme.base:code:get-output-bytevector" to i64
  %t9323 = or i64 %t9322, 4
  %t9324 = call i64 @rt_root(i64 %t9323)
  store i64 %t9324, ptr @"scheme.base:get-output-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_186"() {
entry:
  %t9344 = ptrtoint ptr @"clo.scheme.base:code:%byte-at-eof?" to i64
  %t9345 = or i64 %t9344, 4
  %t9346 = call i64 @rt_root(i64 %t9345)
  store i64 %t9346, ptr @"scheme.base:%byte-at-eof?"
  ret i64 17
}

define i64 @"scheme.base:__init_187"() {
entry:
  %t9417 = ptrtoint ptr @"clo.scheme.base:code:read-u8" to i64
  %t9418 = or i64 %t9417, 4
  %t9419 = call i64 @rt_root(i64 %t9418)
  store i64 %t9419, ptr @"scheme.base:read-u8"
  ret i64 17
}

define i64 @"scheme.base:__init_188"() {
entry:
  %t9472 = ptrtoint ptr @"clo.scheme.base:code:peek-u8" to i64
  %t9473 = or i64 %t9472, 4
  %t9474 = call i64 @rt_root(i64 %t9473)
  store i64 %t9474, ptr @"scheme.base:peek-u8"
  ret i64 17
}

define i64 @"scheme.base:__init_189"() {
entry:
  %t9569 = ptrtoint ptr @"clo.scheme.base:code:read-bytevector" to i64
  %t9570 = or i64 %t9569, 4
  %t9571 = call i64 @rt_root(i64 %t9570)
  store i64 %t9571, ptr @"scheme.base:read-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_190"() {
entry:
  %t9782 = ptrtoint ptr @"clo.scheme.base:code:read-bytevector!" to i64
  %t9783 = or i64 %t9782, 4
  %t9784 = call i64 @rt_root(i64 %t9783)
  store i64 %t9784, ptr @"scheme.base:read-bytevector!"
  ret i64 17
}

define i64 @"scheme.base:__init_191"() {
entry:
  %t9829 = ptrtoint ptr @"clo.scheme.base:code:%byte-reserve!" to i64
  %t9830 = or i64 %t9829, 4
  %t9831 = call i64 @rt_root(i64 %t9830)
  store i64 %t9831, ptr @"scheme.base:%byte-reserve!"
  ret i64 17
}

define i64 @"scheme.base:__init_192"() {
entry:
  %t10014 = ptrtoint ptr @"clo.scheme.base:code:write-u8" to i64
  %t10015 = or i64 %t10014, 4
  %t10016 = call i64 @rt_root(i64 %t10015)
  store i64 %t10016, ptr @"scheme.base:write-u8"
  ret i64 17
}

define i64 @"scheme.base:__init_193"() {
entry:
  %t10159 = ptrtoint ptr @"clo.scheme.base:code:write-bytevector" to i64
  %t10160 = or i64 %t10159, 4
  %t10161 = call i64 @rt_root(i64 %t10160)
  store i64 %t10161, ptr @"scheme.base:write-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_194"() {
entry:
  %t10183 = ptrtoint ptr @"clo.scheme.base:code:%flush-binary-file" to i64
  %t10184 = or i64 %t10183, 4
  %t10185 = call i64 @rt_root(i64 %t10184)
  store i64 %t10185, ptr @"scheme.base:%flush-binary-file"
  ret i64 17
}

define i64 @"scheme.base:__init_195"() {
entry:
  %t10230 = ptrtoint ptr @"clo.scheme.base:code:string->utf8" to i64
  %t10231 = or i64 %t10230, 4
  %t10232 = call i64 @rt_root(i64 %t10231)
  store i64 %t10232, ptr @"scheme.base:string->utf8"
  ret i64 17
}

define i64 @"scheme.base:__init_196"() {
entry:
  %t10311 = ptrtoint ptr @"clo.scheme.base:code:utf8->string" to i64
  %t10312 = or i64 %t10311, 4
  %t10313 = call i64 @rt_root(i64 %t10312)
  store i64 %t10313, ptr @"scheme.base:utf8->string"
  ret i64 17
}

define i64 @"scheme.base:__init_197"() {
entry:
  %t10314 = call i64 @rt_root(i64 1)
  store i64 %t10314, ptr @"scheme.base:%stdout-port"
  ret i64 17
}

define i64 @"scheme.base:__init_198"() {
entry:
  %t10315 = call i64 @rt_root(i64 1)
  store i64 %t10315, ptr @"scheme.base:%stderr-port"
  ret i64 17
}

define i64 @"scheme.base:__init_199"() {
entry:
  %t10316 = call i64 @rt_root(i64 1)
  store i64 %t10316, ptr @"scheme.base:%stdin-port"
  ret i64 17
}

define i64 @"scheme.base:__init_200"() {
entry:
  %t10373 = ptrtoint ptr @"clo.scheme.base:code:current-output-port" to i64
  %t10374 = or i64 %t10373, 4
  %t10375 = call i64 @rt_root(i64 %t10374)
  store i64 %t10375, ptr @"scheme.base:current-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_201"() {
entry:
  %t10423 = ptrtoint ptr @"clo.scheme.base:code:current-error-port" to i64
  %t10424 = or i64 %t10423, 4
  %t10425 = call i64 @rt_root(i64 %t10424)
  store i64 %t10425, ptr @"scheme.base:current-error-port"
  ret i64 17
}

define i64 @"scheme.base:__init_202"() {
entry:
  %t10473 = ptrtoint ptr @"clo.scheme.base:code:current-input-port" to i64
  %t10474 = or i64 %t10473, 4
  %t10475 = call i64 @rt_root(i64 %t10474)
  store i64 %t10475, ptr @"scheme.base:current-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_203"() {
entry:
  %t10517 = ptrtoint ptr @"clo.scheme.base:code:call-with-port" to i64
  %t10518 = or i64 %t10517, 4
  %t10519 = call i64 @rt_root(i64 %t10518)
  store i64 %t10519, ptr @"scheme.base:call-with-port"
  ret i64 17
}

define i64 @"scheme.base:__init"() {
entry:
  %f = load i64, ptr @"scheme.base:__inited"
  %c = icmp ne i64 %f, 0
  br i1 %c, label %already, label %run
already:
  ret i64 2
run:
  store i64 8, ptr @"scheme.base:__inited"
  call i64 @"scheme.base:__init_1"()
  call i64 @"scheme.base:__init_2"()
  call i64 @"scheme.base:__init_3"()
  call i64 @"scheme.base:__init_4"()
  call i64 @"scheme.base:__init_5"()
  call i64 @"scheme.base:__init_6"()
  call i64 @"scheme.base:__init_7"()
  call i64 @"scheme.base:__init_8"()
  call i64 @"scheme.base:__init_9"()
  call i64 @"scheme.base:__init_10"()
  call i64 @"scheme.base:__init_11"()
  call i64 @"scheme.base:__init_12"()
  call i64 @"scheme.base:__init_13"()
  call i64 @"scheme.base:__init_14"()
  call i64 @"scheme.base:__init_15"()
  call i64 @"scheme.base:__init_16"()
  call i64 @"scheme.base:__init_17"()
  call i64 @"scheme.base:__init_18"()
  call i64 @"scheme.base:__init_19"()
  call i64 @"scheme.base:__init_20"()
  call i64 @"scheme.base:__init_21"()
  call i64 @"scheme.base:__init_22"()
  call i64 @"scheme.base:__init_23"()
  call i64 @"scheme.base:__init_24"()
  call i64 @"scheme.base:__init_25"()
  call i64 @"scheme.base:__init_26"()
  call i64 @"scheme.base:__init_27"()
  call i64 @"scheme.base:__init_28"()
  call i64 @"scheme.base:__init_29"()
  call i64 @"scheme.base:__init_30"()
  call i64 @"scheme.base:__init_31"()
  call i64 @"scheme.base:__init_32"()
  call i64 @"scheme.base:__init_33"()
  call i64 @"scheme.base:__init_34"()
  call i64 @"scheme.base:__init_35"()
  call i64 @"scheme.base:__init_36"()
  call i64 @"scheme.base:__init_37"()
  call i64 @"scheme.base:__init_38"()
  call i64 @"scheme.base:__init_39"()
  call i64 @"scheme.base:__init_40"()
  call i64 @"scheme.base:__init_41"()
  call i64 @"scheme.base:__init_42"()
  call i64 @"scheme.base:__init_43"()
  call i64 @"scheme.base:__init_44"()
  call i64 @"scheme.base:__init_45"()
  call i64 @"scheme.base:__init_46"()
  call i64 @"scheme.base:__init_47"()
  call i64 @"scheme.base:__init_48"()
  call i64 @"scheme.base:__init_49"()
  call i64 @"scheme.base:__init_50"()
  call i64 @"scheme.base:__init_51"()
  call i64 @"scheme.base:__init_52"()
  call i64 @"scheme.base:__init_53"()
  call i64 @"scheme.base:__init_54"()
  call i64 @"scheme.base:__init_55"()
  call i64 @"scheme.base:__init_56"()
  call i64 @"scheme.base:__init_57"()
  call i64 @"scheme.base:__init_58"()
  call i64 @"scheme.base:__init_59"()
  call i64 @"scheme.base:__init_60"()
  call i64 @"scheme.base:__init_61"()
  call i64 @"scheme.base:__init_62"()
  call i64 @"scheme.base:__init_63"()
  call i64 @"scheme.base:__init_64"()
  call i64 @"scheme.base:__init_65"()
  call i64 @"scheme.base:__init_66"()
  call i64 @"scheme.base:__init_67"()
  call i64 @"scheme.base:__init_68"()
  call i64 @"scheme.base:__init_69"()
  call i64 @"scheme.base:__init_70"()
  call i64 @"scheme.base:__init_71"()
  call i64 @"scheme.base:__init_72"()
  call i64 @"scheme.base:__init_73"()
  call i64 @"scheme.base:__init_74"()
  call i64 @"scheme.base:__init_75"()
  call i64 @"scheme.base:__init_76"()
  call i64 @"scheme.base:__init_77"()
  call i64 @"scheme.base:__init_78"()
  call i64 @"scheme.base:__init_79"()
  call i64 @"scheme.base:__init_80"()
  call i64 @"scheme.base:__init_81"()
  call i64 @"scheme.base:__init_82"()
  call i64 @"scheme.base:__init_83"()
  call i64 @"scheme.base:__init_84"()
  call i64 @"scheme.base:__init_85"()
  call i64 @"scheme.base:__init_86"()
  call i64 @"scheme.base:__init_87"()
  call i64 @"scheme.base:__init_88"()
  call i64 @"scheme.base:__init_89"()
  call i64 @"scheme.base:__init_90"()
  call i64 @"scheme.base:__init_91"()
  call i64 @"scheme.base:__init_92"()
  call i64 @"scheme.base:__init_93"()
  call i64 @"scheme.base:__init_94"()
  call i64 @"scheme.base:__init_95"()
  call i64 @"scheme.base:__init_96"()
  call i64 @"scheme.base:__init_97"()
  call i64 @"scheme.base:__init_98"()
  call i64 @"scheme.base:__init_99"()
  call i64 @"scheme.base:__init_100"()
  call i64 @"scheme.base:__init_101"()
  call i64 @"scheme.base:__init_102"()
  call i64 @"scheme.base:__init_103"()
  call i64 @"scheme.base:__init_104"()
  call i64 @"scheme.base:__init_105"()
  call i64 @"scheme.base:__init_106"()
  call i64 @"scheme.base:__init_107"()
  call i64 @"scheme.base:__init_108"()
  call i64 @"scheme.base:__init_109"()
  call i64 @"scheme.base:__init_110"()
  call i64 @"scheme.base:__init_111"()
  call i64 @"scheme.base:__init_112"()
  call i64 @"scheme.base:__init_113"()
  call i64 @"scheme.base:__init_114"()
  call i64 @"scheme.base:__init_115"()
  call i64 @"scheme.base:__init_116"()
  call i64 @"scheme.base:__init_117"()
  call i64 @"scheme.base:__init_118"()
  call i64 @"scheme.base:__init_119"()
  call i64 @"scheme.base:__init_120"()
  call i64 @"scheme.base:__init_121"()
  call i64 @"scheme.base:__init_122"()
  call i64 @"scheme.base:__init_123"()
  call i64 @"scheme.base:__init_124"()
  call i64 @"scheme.base:__init_125"()
  call i64 @"scheme.base:__init_126"()
  call i64 @"scheme.base:__init_127"()
  call i64 @"scheme.base:__init_128"()
  call i64 @"scheme.base:__init_129"()
  call i64 @"scheme.base:__init_130"()
  call i64 @"scheme.base:__init_131"()
  call i64 @"scheme.base:__init_132"()
  call i64 @"scheme.base:__init_133"()
  call i64 @"scheme.base:__init_134"()
  call i64 @"scheme.base:__init_135"()
  call i64 @"scheme.base:__init_136"()
  call i64 @"scheme.base:__init_137"()
  call i64 @"scheme.base:__init_138"()
  call i64 @"scheme.base:__init_139"()
  call i64 @"scheme.base:__init_140"()
  call i64 @"scheme.base:__init_141"()
  call i64 @"scheme.base:__init_142"()
  call i64 @"scheme.base:__init_143"()
  call i64 @"scheme.base:__init_144"()
  call i64 @"scheme.base:__init_145"()
  call i64 @"scheme.base:__init_146"()
  call i64 @"scheme.base:__init_147"()
  call i64 @"scheme.base:__init_148"()
  call i64 @"scheme.base:__init_149"()
  call i64 @"scheme.base:__init_150"()
  call i64 @"scheme.base:__init_151"()
  call i64 @"scheme.base:__init_152"()
  call i64 @"scheme.base:__init_153"()
  call i64 @"scheme.base:__init_154"()
  call i64 @"scheme.base:__init_155"()
  call i64 @"scheme.base:__init_156"()
  call i64 @"scheme.base:__init_157"()
  call i64 @"scheme.base:__init_158"()
  call i64 @"scheme.base:__init_159"()
  call i64 @"scheme.base:__init_160"()
  call i64 @"scheme.base:__init_161"()
  call i64 @"scheme.base:__init_162"()
  call i64 @"scheme.base:__init_163"()
  call i64 @"scheme.base:__init_164"()
  call i64 @"scheme.base:__init_165"()
  call i64 @"scheme.base:__init_166"()
  call i64 @"scheme.base:__init_167"()
  call i64 @"scheme.base:__init_168"()
  call i64 @"scheme.base:__init_169"()
  call i64 @"scheme.base:__init_170"()
  call i64 @"scheme.base:__init_171"()
  call i64 @"scheme.base:__init_172"()
  call i64 @"scheme.base:__init_173"()
  call i64 @"scheme.base:__init_174"()
  call i64 @"scheme.base:__init_175"()
  call i64 @"scheme.base:__init_176"()
  call i64 @"scheme.base:__init_177"()
  call i64 @"scheme.base:__init_178"()
  call i64 @"scheme.base:__init_179"()
  call i64 @"scheme.base:__init_180"()
  call i64 @"scheme.base:__init_181"()
  call i64 @"scheme.base:__init_182"()
  call i64 @"scheme.base:__init_183"()
  call i64 @"scheme.base:__init_184"()
  call i64 @"scheme.base:__init_185"()
  call i64 @"scheme.base:__init_186"()
  call i64 @"scheme.base:__init_187"()
  call i64 @"scheme.base:__init_188"()
  call i64 @"scheme.base:__init_189"()
  call i64 @"scheme.base:__init_190"()
  call i64 @"scheme.base:__init_191"()
  call i64 @"scheme.base:__init_192"()
  call i64 @"scheme.base:__init_193"()
  call i64 @"scheme.base:__init_194"()
  call i64 @"scheme.base:__init_195"()
  call i64 @"scheme.base:__init_196"()
  call i64 @"scheme.base:__init_197"()
  call i64 @"scheme.base:__init_198"()
  call i64 @"scheme.base:__init_199"()
  call i64 @"scheme.base:__init_200"()
  call i64 @"scheme.base:__init_201"()
  call i64 @"scheme.base:__init_202"()
  call i64 @"scheme.base:__init_203"()
  ret i64 2
}
define internal i64 @__apply0(i64 %clos) {
entry:
  %b = and i64 %clos, -8
  %bp = inttoptr i64 %b to ptr
  %code = load i64, ptr %bp
  %fp = inttoptr i64 %code to ptr
  %r = call fastcc i64 %fp(i64 %clos, i64 0, i64 undef, i64 undef, i64 undef, i64 undef, i64 undef, i64 undef, i64 undef, i64 undef, ptr null)
  ret i64 %r
}

define internal i64 @__apply_writer(i64 %clos, i64 %object, i64 %port, i64 %mode, i64 %context) {
entry:
  %b = and i64 %clos, -8
  %bp = inttoptr i64 %b to ptr
  %code = load i64, ptr %bp
  %fp = inttoptr i64 %code to ptr
  %r = call fastcc i64 %fp(i64 %clos, i64 4, i64 %object, i64 %port, i64 %mode, i64 %context, i64 undef, i64 undef, i64 undef, i64 undef, ptr null)
  ret i64 %r
}

