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
@"clo.scheme.base:code:exact-integer-sqrt" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:exact-integer-sqrt" to i64)], align 8
@.str.proc.118 = private unnamed_addr constant [6 x i8] c"floor\00"
@.proc.119 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.118, ptr null, i64 0 }
@"clo.scheme.base:code:floor" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:floor" to i64)], align 8
@.str.proc.120 = private unnamed_addr constant [8 x i8] c"ceiling\00"
@.proc.121 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.120, ptr null, i64 0 }
@"clo.scheme.base:code:ceiling" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:ceiling" to i64)], align 8
@.str.proc.122 = private unnamed_addr constant [9 x i8] c"truncate\00"
@.proc.123 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.122, ptr null, i64 0 }
@"clo.scheme.base:code:truncate" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:truncate" to i64)], align 8
@.str.proc.124 = private unnamed_addr constant [6 x i8] c"round\00"
@.proc.125 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.124, ptr null, i64 0 }
@"clo.scheme.base:code:round" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:round" to i64)], align 8
@.str.proc.126 = private unnamed_addr constant [18 x i8] c"truncate-quotient\00"
@.proc.127 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.126, ptr null, i64 0 }
@"clo.scheme.base:code:truncate-quotient" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:truncate-quotient" to i64)], align 8
@.str.proc.128 = private unnamed_addr constant [19 x i8] c"truncate-remainder\00"
@.proc.129 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.128, ptr null, i64 0 }
@"clo.scheme.base:code:truncate-remainder" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:truncate-remainder" to i64)], align 8
@.str.proc.130 = private unnamed_addr constant [16 x i8] c"floor-remainder\00"
@.proc.131 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.130, ptr null, i64 0 }
@"clo.scheme.base:code:floor-remainder" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:floor-remainder" to i64)], align 8
@.str.proc.132 = private unnamed_addr constant [15 x i8] c"floor-quotient\00"
@.proc.133 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.132, ptr null, i64 0 }
@"clo.scheme.base:code:floor-quotient" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:floor-quotient" to i64)], align 8
@.str.proc.134 = private unnamed_addr constant [10 x i8] c"truncate/\00"
@.proc.135 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.134, ptr null, i64 0 }
@"clo.scheme.base:code:truncate/" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:truncate/" to i64)], align 8
@.str.proc.136 = private unnamed_addr constant [7 x i8] c"floor/\00"
@.proc.137 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.136, ptr null, i64 0 }
@"clo.scheme.base:code:floor/" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:floor/" to i64)], align 8
@.str.proc.138 = private unnamed_addr constant [10 x i8] c"numerator\00"
@.proc.139 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.138, ptr null, i64 0 }
@.str.lit.140 = private unnamed_addr constant [26 x i8] c"numerator: not an integer\00"
@"clo.scheme.base:code:numerator" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:numerator" to i64)], align 8
@.str.proc.141 = private unnamed_addr constant [12 x i8] c"denominator\00"
@.proc.142 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.141, ptr null, i64 0 }
@.str.lit.143 = private unnamed_addr constant [28 x i8] c"denominator: not an integer\00"
@"clo.scheme.base:code:denominator" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:denominator" to i64)], align 8
@.str.proc.144 = private unnamed_addr constant [8 x i8] c"inexact\00"
@.proc.145 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.144, ptr null, i64 0 }
@"clo.scheme.base:code:inexact" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:inexact" to i64)], align 8
@.str.proc.146 = private unnamed_addr constant [6 x i8] c"exact\00"
@.proc.147 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.146, ptr null, i64 0 }
@"clo.scheme.base:code:exact" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:exact" to i64)], align 8
@.str.proc.148 = private unnamed_addr constant [7 x i8] c"string\00"
@.proc.149 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.148, ptr null, i64 0 }
@"clo.scheme.base:code:string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string" to i64)], align 8
@.str.proc.150 = private unnamed_addr constant [12 x i8] c"%str-concat\00"
@.proc.151 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.150, ptr null, i64 0 }
@.str.lit.152 = private unnamed_addr constant [1 x i8] c"\00"
@"clo.scheme.base:code:%str-concat" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%str-concat" to i64)], align 8
@.str.proc.153 = private unnamed_addr constant [8 x i8] c"chr-cmp\00"
@.proc.154 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.153, ptr null, i64 0 }
@"clo.scheme.base:code:chr-cmp" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:chr-cmp" to i64)], align 8
@.str.proc.155 = private unnamed_addr constant [7 x i8] c"char=?\00"
@.proc.156 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.155, ptr null, i64 0 }
@"clo.scheme.base:code_535" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_535" to i64)], align 8
@"clo.scheme.base:code:char=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:char=?" to i64)], align 8
@.str.proc.157 = private unnamed_addr constant [7 x i8] c"char<?\00"
@.proc.158 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.157, ptr null, i64 0 }
@"clo.scheme.base:code_545" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_545" to i64)], align 8
@"clo.scheme.base:code:char<?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:char<?" to i64)], align 8
@.str.proc.159 = private unnamed_addr constant [7 x i8] c"char>?\00"
@.proc.160 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.159, ptr null, i64 0 }
@"clo.scheme.base:code_555" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_555" to i64)], align 8
@"clo.scheme.base:code:char>?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:char>?" to i64)], align 8
@.str.proc.161 = private unnamed_addr constant [8 x i8] c"char<=?\00"
@.proc.162 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.161, ptr null, i64 0 }
@"clo.scheme.base:code_565" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_565" to i64)], align 8
@"clo.scheme.base:code:char<=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:char<=?" to i64)], align 8
@.str.proc.163 = private unnamed_addr constant [8 x i8] c"char>=?\00"
@.proc.164 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.163, ptr null, i64 0 }
@"clo.scheme.base:code_575" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_575" to i64)], align 8
@"clo.scheme.base:code:char>=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:char>=?" to i64)], align 8
@.str.proc.165 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.166 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.165, ptr null, i64 0 }
@.str.proc.167 = private unnamed_addr constant [13 x i8] c"string->list\00"
@.proc.168 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.167, ptr null, i64 0 }
@.str.sym.169 = private unnamed_addr constant [13 x i8] c"string->list\00"
@.sym.slot.170 = private global i64 0, align 8
@"clo.scheme.base:code:string->list" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string->list" to i64)], align 8
@.str.proc.171 = private unnamed_addr constant [10 x i8] c"ns-digits\00"
@.proc.172 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.171, ptr null, i64 0 }
@"clo.scheme.base:code:ns-digits" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:ns-digits" to i64)], align 8
@.str.proc.173 = private unnamed_addr constant [15 x i8] c"%ns-digit-char\00"
@.proc.174 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.173, ptr null, i64 0 }
@"clo.scheme.base:code:%ns-digit-char" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%ns-digit-char" to i64)], align 8
@.str.proc.175 = private unnamed_addr constant [16 x i8] c"ns-digits-radix\00"
@.proc.176 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.175, ptr null, i64 0 }
@"clo.scheme.base:code:ns-digits-radix" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:ns-digits-radix" to i64)], align 8
@.str.proc.177 = private unnamed_addr constant [11 x i8] c"%radix-ok?\00"
@.proc.178 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.177, ptr null, i64 0 }
@"clo.scheme.base:code:%radix-ok?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%radix-ok?" to i64)], align 8
@.str.proc.179 = private unnamed_addr constant [15 x i8] c"number->string\00"
@.proc.180 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.179, ptr null, i64 0 }
@.str.lit.181 = private unnamed_addr constant [2 x i8] c"0\00"
@.str.lit.182 = private unnamed_addr constant [55 x i8] c"number->string: radix must be 10 for an inexact number\00"
@.str.lit.183 = private unnamed_addr constant [34 x i8] c"number->string: unsupported radix\00"
@.str.lit.184 = private unnamed_addr constant [2 x i8] c"0\00"
@.str.lit.185 = private unnamed_addr constant [55 x i8] c"number->string: radix must be 10 for an inexact number\00"
@.str.lit.186 = private unnamed_addr constant [34 x i8] c"number->string: unsupported radix\00"
@"clo.scheme.base:code:number->string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:number->string" to i64)], align 8
@.str.proc.187 = private unnamed_addr constant [15 x i8] c"string->number\00"
@.proc.188 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.187, ptr null, i64 0 }
@.str.lit.189 = private unnamed_addr constant [34 x i8] c"string->number: unsupported radix\00"
@.str.lit.190 = private unnamed_addr constant [34 x i8] c"string->number: unsupported radix\00"
@"clo.scheme.base:code:string->number" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string->number" to i64)], align 8
@.str.proc.191 = private unnamed_addr constant [14 x i8] c"%raise-kinded\00"
@.proc.192 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.191, ptr null, i64 0 }
@.str.lit.193 = private unnamed_addr constant [3 x i8] c": \00"
@"clo.scheme.base:code:%raise-kinded" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%raise-kinded" to i64)], align 8
@.str.proc.194 = private unnamed_addr constant [6 x i8] c"error\00"
@.proc.195 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.194, ptr null, i64 0 }
@.str.sym.196 = private unnamed_addr constant [6 x i8] c"error\00"
@.sym.slot.197 = private global i64 0, align 8
@"clo.scheme.base:code:error" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:error" to i64)], align 8
@.str.proc.198 = private unnamed_addr constant [12 x i8] c"%read-error\00"
@.proc.199 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.198, ptr null, i64 0 }
@.str.sym.200 = private unnamed_addr constant [5 x i8] c"read\00"
@.sym.slot.201 = private global i64 0, align 8
@"clo.scheme.base:code:%read-error" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%read-error" to i64)], align 8
@"clo.scheme.base:code_640" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_640" to i64)], align 8
@.str.sym.202 = private unnamed_addr constant [8 x i8] c"call/cc\00"
@.sym.slot.203 = private global i64 0, align 8
@.str.lit.204 = private unnamed_addr constant [40 x i8] c"continuation invoked outside its extent\00"
@.str.lit.205 = private unnamed_addr constant [40 x i8] c"continuation invoked outside its extent\00"
@.str.proc.206 = private unnamed_addr constant [31 x i8] c"call-with-current-continuation\00"
@.proc.207 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.206, ptr null, i64 0 }
@"clo.scheme.base:code:call-with-current-continuation" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:call-with-current-continuation" to i64)], align 8
@.str.proc.208 = private unnamed_addr constant [8 x i8] c"call/cc\00"
@.proc.209 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.208, ptr null, i64 0 }
@"clo.scheme.base:code:call/cc" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:call/cc" to i64)], align 8
@.str.proc.210 = private unnamed_addr constant [23 x i8] c"with-exception-handler\00"
@.proc.211 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.210, ptr null, i64 0 }
@"clo.scheme.base:code:with-exception-handler" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:with-exception-handler" to i64)], align 8
@.str.proc.212 = private unnamed_addr constant [6 x i8] c"raise\00"
@.proc.213 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.212, ptr null, i64 0 }
@.str.lit.214 = private unnamed_addr constant [44 x i8] c"handler returned from non-continuable raise\00"
@"clo.scheme.base:code:raise" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:raise" to i64)], align 8
@.str.proc.215 = private unnamed_addr constant [18 x i8] c"raise-continuable\00"
@.proc.216 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.215, ptr null, i64 0 }
@"clo.scheme.base:code:raise-continuable" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:raise-continuable" to i64)], align 8
@.str.proc.217 = private unnamed_addr constant [9 x i8] c"features\00"
@.proc.218 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.217, ptr null, i64 0 }
@.str.sym.219 = private unnamed_addr constant [5 x i8] c"r7rs\00"
@.sym.slot.220 = private global i64 0, align 8
@.str.sym.221 = private unnamed_addr constant [5 x i8] c"emit\00"
@.sym.slot.222 = private global i64 0, align 8
@.str.sym.223 = private unnamed_addr constant [11 x i8] c"ieee-float\00"
@.sym.slot.224 = private global i64 0, align 8
@.str.sym.225 = private unnamed_addr constant [13 x i8] c"full-unicode\00"
@.sym.slot.226 = private global i64 0, align 8
@.str.sym.227 = private unnamed_addr constant [7 x i8] c"srfi-0\00"
@.sym.slot.228 = private global i64 0, align 8
@.str.sym.229 = private unnamed_addr constant [7 x i8] c"srfi-6\00"
@.sym.slot.230 = private global i64 0, align 8
@.str.sym.231 = private unnamed_addr constant [7 x i8] c"srfi-9\00"
@.sym.slot.232 = private global i64 0, align 8
@.str.sym.233 = private unnamed_addr constant [8 x i8] c"srfi-16\00"
@.sym.slot.234 = private global i64 0, align 8
@.str.sym.235 = private unnamed_addr constant [8 x i8] c"srfi-23\00"
@.sym.slot.236 = private global i64 0, align 8
@.str.sym.237 = private unnamed_addr constant [8 x i8] c"srfi-30\00"
@.sym.slot.238 = private global i64 0, align 8
@.str.sym.239 = private unnamed_addr constant [8 x i8] c"srfi-39\00"
@.sym.slot.240 = private global i64 0, align 8
@.str.sym.241 = private unnamed_addr constant [8 x i8] c"srfi-62\00"
@.sym.slot.242 = private global i64 0, align 8
@.str.sym.243 = private unnamed_addr constant [8 x i8] c"srfi-87\00"
@.sym.slot.244 = private global i64 0, align 8
@"clo.scheme.base:code:features" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:features" to i64)], align 8
@.str.proc.245 = private unnamed_addr constant [14 x i8] c"error-object?\00"
@.proc.246 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.245, ptr null, i64 0 }
@"clo.scheme.base:code:error-object?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:error-object?" to i64)], align 8
@.str.proc.247 = private unnamed_addr constant [21 x i8] c"error-object-message\00"
@.proc.248 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.247, ptr null, i64 0 }
@"clo.scheme.base:code:error-object-message" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:error-object-message" to i64)], align 8
@.str.proc.249 = private unnamed_addr constant [23 x i8] c"error-object-irritants\00"
@.proc.250 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.249, ptr null, i64 0 }
@"clo.scheme.base:code:error-object-irritants" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:error-object-irritants" to i64)], align 8
@.str.proc.251 = private unnamed_addr constant [12 x i8] c"read-error?\00"
@.proc.252 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.251, ptr null, i64 0 }
@"clo.scheme.base:code:read-error?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-error?" to i64)], align 8
@.str.proc.253 = private unnamed_addr constant [12 x i8] c"file-error?\00"
@.proc.254 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.253, ptr null, i64 0 }
@.str.sym.255 = private unnamed_addr constant [5 x i8] c"file\00"
@.sym.slot.256 = private global i64 0, align 8
@"clo.scheme.base:code:file-error?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:file-error?" to i64)], align 8
@.str.proc.257 = private unnamed_addr constant [15 x i8] c"make-parameter\00"
@.proc.258 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.257, ptr null, i64 0 }
@"clo.scheme.base:code_698" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_698" to i64)], align 8
@"clo.scheme.base:code_700" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_700" to i64)], align 8
@"clo.scheme.base:code:make-parameter" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:make-parameter" to i64)], align 8
@"clo.scheme.base:code_718" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_718" to i64)], align 8
@"clo.scheme.base:code_722" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_722" to i64)], align 8
@.str.proc.259 = private unnamed_addr constant [16 x i8] c"with-parameters\00"
@.proc.260 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.259, ptr null, i64 0 }
@"clo.scheme.base:code_714" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_714" to i64)], align 8
@"clo.scheme.base:code:with-parameters" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:with-parameters" to i64)], align 8
@.str.proc.261 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.262 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.261, ptr null, i64 0 }
@.str.proc.263 = private unnamed_addr constant [13 x i8] c"list->vector\00"
@.proc.264 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.263, ptr null, i64 0 }
@"clo.scheme.base:code:list->vector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:list->vector" to i64)], align 8
@.str.proc.265 = private unnamed_addr constant [7 x i8] c"vector\00"
@.proc.266 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.265, ptr null, i64 0 }
@"clo.scheme.base:code:vector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector" to i64)], align 8
@.str.proc.267 = private unnamed_addr constant [11 x i8] c"bytevector\00"
@.proc.268 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.267, ptr null, i64 0 }
@"clo.scheme.base:code:bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:bytevector" to i64)], align 8
@.str.proc.269 = private unnamed_addr constant [10 x i8] c"rng-start\00"
@.proc.270 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.269, ptr null, i64 0 }
@"clo.scheme.base:code:rng-start" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rng-start" to i64)], align 8
@.str.proc.271 = private unnamed_addr constant [8 x i8] c"rng-end\00"
@.proc.272 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.271, ptr null, i64 0 }
@"clo.scheme.base:code:rng-end" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rng-end" to i64)], align 8
@.str.proc.273 = private unnamed_addr constant [10 x i8] c"rng-check\00"
@.proc.274 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.273, ptr null, i64 0 }
@.str.lit.275 = private unnamed_addr constant [20 x i8] c"range out of bounds\00"
@"clo.scheme.base:code:rng-check" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rng-check" to i64)], align 8
@.str.proc.276 = private unnamed_addr constant [5 x i8] c"assv\00"
@.proc.277 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.276, ptr null, i64 0 }
@"clo.scheme.base:code:assv" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:assv" to i64)], align 8
@.str.proc.278 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.279 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.278, ptr null, i64 0 }
@.str.proc.280 = private unnamed_addr constant [10 x i8] c"list-copy\00"
@.proc.281 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.280, ptr null, i64 0 }
@"clo.scheme.base:code:list-copy" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:list-copy" to i64)], align 8
@.str.proc.282 = private unnamed_addr constant [10 x i8] c"boolean=?\00"
@.proc.283 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.282, ptr null, i64 0 }
@"clo.scheme.base:code:boolean=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:boolean=?" to i64)], align 8
@.str.proc.284 = private unnamed_addr constant [9 x i8] c"symbol=?\00"
@.proc.285 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.284, ptr null, i64 0 }
@"clo.scheme.base:code:symbol=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:symbol=?" to i64)], align 8
@.str.proc.286 = private unnamed_addr constant [11 x i8] c"eqv-chain?\00"
@.proc.287 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.286, ptr null, i64 0 }
@"clo.scheme.base:code:eqv-chain?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:eqv-chain?" to i64)], align 8
@.str.proc.288 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.289 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.288, ptr null, i64 0 }
@.str.proc.290 = private unnamed_addr constant [8 x i8] c"str-cmp\00"
@.proc.291 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.290, ptr null, i64 0 }
@"clo.scheme.base:code:str-cmp" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-cmp" to i64)], align 8
@.str.proc.292 = private unnamed_addr constant [11 x i8] c"str-chain?\00"
@.proc.293 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.292, ptr null, i64 0 }
@"clo.scheme.base:code:str-chain?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-chain?" to i64)], align 8
@.str.proc.294 = private unnamed_addr constant [16 x i8] c"str-chain-list?\00"
@.proc.295 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.294, ptr null, i64 0 }
@"clo.scheme.base:code:str-chain-list?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-chain-list?" to i64)], align 8
@.str.proc.296 = private unnamed_addr constant [9 x i8] c"string<?\00"
@.proc.297 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.296, ptr null, i64 0 }
@"clo.scheme.base:code_815" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_815" to i64)], align 8
@"clo.scheme.base:code:string<?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string<?" to i64)], align 8
@.str.proc.298 = private unnamed_addr constant [9 x i8] c"string>?\00"
@.proc.299 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.298, ptr null, i64 0 }
@"clo.scheme.base:code_823" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_823" to i64)], align 8
@"clo.scheme.base:code:string>?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string>?" to i64)], align 8
@.str.proc.300 = private unnamed_addr constant [10 x i8] c"string<=?\00"
@.proc.301 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.300, ptr null, i64 0 }
@"clo.scheme.base:code_831" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_831" to i64)], align 8
@"clo.scheme.base:code:string<=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string<=?" to i64)], align 8
@.str.proc.302 = private unnamed_addr constant [10 x i8] c"string>=?\00"
@.proc.303 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.302, ptr null, i64 0 }
@"clo.scheme.base:code_839" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_839" to i64)], align 8
@"clo.scheme.base:code:string>=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string>=?" to i64)], align 8
@.str.proc.304 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.305 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.304, ptr null, i64 0 }
@.str.proc.306 = private unnamed_addr constant [13 x i8] c"vector->list\00"
@.proc.307 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.306, ptr null, i64 0 }
@.str.sym.308 = private unnamed_addr constant [13 x i8] c"vector->list\00"
@.sym.slot.309 = private global i64 0, align 8
@"clo.scheme.base:code:vector->list" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector->list" to i64)], align 8
@.str.proc.310 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.311 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.310, ptr null, i64 0 }
@.str.proc.312 = private unnamed_addr constant [12 x i8] c"vector-copy\00"
@.proc.313 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.312, ptr null, i64 0 }
@.str.sym.314 = private unnamed_addr constant [12 x i8] c"vector-copy\00"
@.sym.slot.315 = private global i64 0, align 8
@"clo.scheme.base:code:vector-copy" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-copy" to i64)], align 8
@.str.proc.316 = private unnamed_addr constant [6 x i8] c"inner\00"
@.proc.317 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.316, ptr null, i64 0 }
@.str.proc.318 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.319 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.318, ptr null, i64 0 }
@.str.proc.320 = private unnamed_addr constant [14 x i8] c"vector-append\00"
@.proc.321 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.320, ptr null, i64 0 }
@"clo.scheme.base:code:vector-append" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-append" to i64)], align 8
@.str.proc.322 = private unnamed_addr constant [10 x i8] c"vec-total\00"
@.proc.323 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.322, ptr null, i64 0 }
@"clo.scheme.base:code:vec-total" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vec-total" to i64)], align 8
@.str.proc.324 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.325 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.324, ptr null, i64 0 }
@.str.proc.326 = private unnamed_addr constant [13 x i8] c"vector-fill!\00"
@.proc.327 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.326, ptr null, i64 0 }
@.str.sym.328 = private unnamed_addr constant [13 x i8] c"vector-fill!\00"
@.sym.slot.329 = private global i64 0, align 8
@"clo.scheme.base:code:vector-fill!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-fill!" to i64)], align 8
@.str.proc.330 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.331 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.330, ptr null, i64 0 }
@.str.proc.332 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.333 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.332, ptr null, i64 0 }
@.str.proc.334 = private unnamed_addr constant [13 x i8] c"vector-copy!\00"
@.proc.335 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.334, ptr null, i64 0 }
@.str.sym.336 = private unnamed_addr constant [13 x i8] c"vector-copy!\00"
@.sym.slot.337 = private global i64 0, align 8
@"clo.scheme.base:code:vector-copy!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-copy!" to i64)], align 8
@.str.proc.338 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.339 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.338, ptr null, i64 0 }
@.str.proc.340 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.341 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.340, ptr null, i64 0 }
@.str.proc.342 = private unnamed_addr constant [11 x i8] c"vector-map\00"
@.proc.343 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.342, ptr null, i64 0 }
@"clo.scheme.base:code:vector-map" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-map" to i64)], align 8
@.str.proc.344 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.345 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.344, ptr null, i64 0 }
@.str.proc.346 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.347 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.346, ptr null, i64 0 }
@.str.proc.348 = private unnamed_addr constant [16 x i8] c"vector-for-each\00"
@.proc.349 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.348, ptr null, i64 0 }
@"clo.scheme.base:code:vector-for-each" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-for-each" to i64)], align 8
@.str.proc.350 = private unnamed_addr constant [12 x i8] c"vec-min-len\00"
@.proc.351 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.350, ptr null, i64 0 }
@"clo.scheme.base:code:vec-min-len" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vec-min-len" to i64)], align 8
@.str.proc.352 = private unnamed_addr constant [8 x i8] c"vec-nth\00"
@.proc.353 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.352, ptr null, i64 0 }
@"clo.scheme.base:code:vec-nth" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vec-nth" to i64)], align 8
@.str.proc.354 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.355 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.354, ptr null, i64 0 }
@.str.proc.356 = private unnamed_addr constant [15 x i8] c"string->vector\00"
@.proc.357 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.356, ptr null, i64 0 }
@.str.sym.358 = private unnamed_addr constant [15 x i8] c"string->vector\00"
@.sym.slot.359 = private global i64 0, align 8
@"clo.scheme.base:code:string->vector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string->vector" to i64)], align 8
@.str.proc.360 = private unnamed_addr constant [15 x i8] c"vector->string\00"
@.proc.361 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.360, ptr null, i64 0 }
@.str.sym.362 = private unnamed_addr constant [15 x i8] c"vector->string\00"
@.sym.slot.363 = private global i64 0, align 8
@"clo.scheme.base:code:vector->string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector->string" to i64)], align 8
@.str.proc.364 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.365 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.364, ptr null, i64 0 }
@.str.proc.366 = private unnamed_addr constant [11 x i8] c"string-map\00"
@.proc.367 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.366, ptr null, i64 0 }
@"clo.scheme.base:code:string-map" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string-map" to i64)], align 8
@.str.proc.368 = private unnamed_addr constant [13 x i8] c"str-map-call\00"
@.proc.369 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.368, ptr null, i64 0 }
@"clo.scheme.base:code:str-map-call" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-map-call" to i64)], align 8
@.str.proc.370 = private unnamed_addr constant [14 x i8] c"str-map-piece\00"
@.proc.371 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.370, ptr null, i64 0 }
@.str.lit.372 = private unnamed_addr constant [65 x i8] c"string-map: procedure returned a non-character, non-string value\00"
@"clo.scheme.base:code:str-map-piece" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-map-piece" to i64)], align 8
@.str.proc.373 = private unnamed_addr constant [13 x i8] c"str-map-rest\00"
@.proc.374 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.373, ptr null, i64 0 }
@"clo.scheme.base:code:str-map-rest" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-map-rest" to i64)], align 8
@.str.proc.375 = private unnamed_addr constant [5 x i8] c"copy\00"
@.proc.376 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.375, ptr null, i64 0 }
@.str.proc.377 = private unnamed_addr constant [5 x i8] c"fill\00"
@.proc.378 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.377, ptr null, i64 0 }
@.str.proc.379 = private unnamed_addr constant [19 x i8] c"str-concat-reverse\00"
@.proc.380 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.379, ptr null, i64 0 }
@"clo.scheme.base:code:str-concat-reverse" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-concat-reverse" to i64)], align 8
@.str.proc.381 = private unnamed_addr constant [17 x i8] c"str-total-length\00"
@.proc.382 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.381, ptr null, i64 0 }
@"clo.scheme.base:code:str-total-length" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-total-length" to i64)], align 8
@.str.proc.383 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.384 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.383, ptr null, i64 0 }
@.str.proc.385 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.386 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.385, ptr null, i64 0 }
@.str.proc.387 = private unnamed_addr constant [16 x i8] c"string-for-each\00"
@.proc.388 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.387, ptr null, i64 0 }
@"clo.scheme.base:code:string-for-each" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string-for-each" to i64)], align 8
@.str.proc.389 = private unnamed_addr constant [12 x i8] c"str-min-len\00"
@.proc.390 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.389, ptr null, i64 0 }
@"clo.scheme.base:code:str-min-len" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-min-len" to i64)], align 8
@.str.proc.391 = private unnamed_addr constant [8 x i8] c"str-nth\00"
@.proc.392 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.391, ptr null, i64 0 }
@"clo.scheme.base:code:str-nth" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-nth" to i64)], align 8
@.str.proc.393 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.394 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.393, ptr null, i64 0 }
@.str.proc.395 = private unnamed_addr constant [13 x i8] c"string-fill!\00"
@.proc.396 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.395, ptr null, i64 0 }
@.str.sym.397 = private unnamed_addr constant [13 x i8] c"string-fill!\00"
@.sym.slot.398 = private global i64 0, align 8
@"clo.scheme.base:code:string-fill!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string-fill!" to i64)], align 8
@.str.proc.399 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.400 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.399, ptr null, i64 0 }
@.str.proc.401 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.402 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.401, ptr null, i64 0 }
@.str.proc.403 = private unnamed_addr constant [13 x i8] c"string-copy!\00"
@.proc.404 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.403, ptr null, i64 0 }
@.str.sym.405 = private unnamed_addr constant [13 x i8] c"string-copy!\00"
@.sym.slot.406 = private global i64 0, align 8
@"clo.scheme.base:code:string-copy!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string-copy!" to i64)], align 8
@.str.proc.407 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.408 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.407, ptr null, i64 0 }
@.str.proc.409 = private unnamed_addr constant [16 x i8] c"bytevector-copy\00"
@.proc.410 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.409, ptr null, i64 0 }
@.str.sym.411 = private unnamed_addr constant [16 x i8] c"bytevector-copy\00"
@.sym.slot.412 = private global i64 0, align 8
@"clo.scheme.base:code:bytevector-copy" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:bytevector-copy" to i64)], align 8
@.str.proc.413 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.414 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.413, ptr null, i64 0 }
@.str.proc.415 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.416 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.415, ptr null, i64 0 }
@.str.proc.417 = private unnamed_addr constant [17 x i8] c"bytevector-copy!\00"
@.proc.418 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.417, ptr null, i64 0 }
@.str.sym.419 = private unnamed_addr constant [17 x i8] c"bytevector-copy!\00"
@.sym.slot.420 = private global i64 0, align 8
@"clo.scheme.base:code:bytevector-copy!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:bytevector-copy!" to i64)], align 8
@.str.proc.421 = private unnamed_addr constant [6 x i8] c"inner\00"
@.proc.422 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.421, ptr null, i64 0 }
@.str.proc.423 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.424 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.423, ptr null, i64 0 }
@.str.proc.425 = private unnamed_addr constant [18 x i8] c"bytevector-append\00"
@.proc.426 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.425, ptr null, i64 0 }
@"clo.scheme.base:code:bytevector-append" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:bytevector-append" to i64)], align 8
@.str.proc.427 = private unnamed_addr constant [9 x i8] c"bv-total\00"
@.proc.428 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.427, ptr null, i64 0 }
@"clo.scheme.base:code:bv-total" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:bv-total" to i64)], align 8
@.str.proc.429 = private unnamed_addr constant [12 x i8] c"rationalize\00"
@.proc.430 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.429, ptr null, i64 0 }
@"clo.scheme.base:code:rationalize" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rationalize" to i64)], align 8
@.str.proc.431 = private unnamed_addr constant [10 x i8] c"rat-exact\00"
@.proc.432 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.431, ptr null, i64 0 }
@.str.lit.433 = private unnamed_addr constant [70 x i8] c"rationalize: no exact rational in range (Emit has no exact rationals)\00"
@.str.lit.434 = private unnamed_addr constant [70 x i8] c"rationalize: no exact rational in range (Emit has no exact rationals)\00"
@"clo.scheme.base:code:rat-exact" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-exact" to i64)], align 8
@.str.proc.435 = private unnamed_addr constant [9 x i8] c"rat-ceil\00"
@.proc.436 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.435, ptr null, i64 0 }
@"clo.scheme.base:code:rat-ceil" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-ceil" to i64)], align 8
@.str.proc.437 = private unnamed_addr constant [10 x i8] c"rat-floor\00"
@.proc.438 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.437, ptr null, i64 0 }
@"clo.scheme.base:code:rat-floor" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-floor" to i64)], align 8
@.str.proc.439 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.440 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.439, ptr null, i64 0 }
@.str.lit.441 = private unnamed_addr constant [60 x i8] c"rationalize: no rational found within the denominator limit\00"
@.str.proc.442 = private unnamed_addr constant [12 x i8] c"rat-inexact\00"
@.proc.443 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.442, ptr null, i64 0 }
@.flo.444 = private constant { i64, double } { i64 8, double 0.0 }, align 8
@"clo.scheme.base:code:rat-inexact" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-inexact" to i64)], align 8
@.str.proc.445 = private unnamed_addr constant [11 x i8] c"rat-num-in\00"
@.proc.446 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.445, ptr null, i64 0 }
@"clo.scheme.base:code:rat-num-in" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-num-in" to i64)], align 8
@.str.proc.447 = private unnamed_addr constant [13 x i8] c"rat-ceil-flo\00"
@.proc.448 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.447, ptr null, i64 0 }
@"clo.scheme.base:code:rat-ceil-flo" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-ceil-flo" to i64)], align 8
@.str.proc.449 = private unnamed_addr constant [7 x i8] c"values\00"
@.proc.450 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.449, ptr null, i64 0 }
@"clo.scheme.base:code:values" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:values" to i64)], align 8
@.str.proc.451 = private unnamed_addr constant [17 x i8] c"call-with-values\00"
@.proc.452 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.451, ptr null, i64 0 }
@"clo.scheme.base:code:call-with-values" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:call-with-values" to i64)], align 8
@.str.proc.453 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.454 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.453, ptr null, i64 0 }
@.str.lit.455 = private unnamed_addr constant [2 x i8] c":\00"
@.str.lit.456 = private unnamed_addr constant [2 x i8] c":\00"
@.str.lit.457 = private unnamed_addr constant [9 x i8] c": read: \00"
@.str.proc.458 = private unnamed_addr constant [10 x i8] c"rd-report\00"
@.proc.459 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.458, ptr null, i64 0 }
@.str.sym.460 = private unnamed_addr constant [17 x i8] c"rd-block-comment\00"
@.sym.slot.461 = private global i64 0, align 8
@.str.lit.462 = private unnamed_addr constant [30 x i8] c"unterminated block comment #|\00"
@.str.lit.463 = private unnamed_addr constant [17 x i8] c" opened at index\00"
@.str.sym.464 = private unnamed_addr constant [7 x i8] c"rd-bar\00"
@.sym.slot.465 = private global i64 0, align 8
@.str.lit.466 = private unnamed_addr constant [26 x i8] c"unterminated |identifier|\00"
@.str.lit.467 = private unnamed_addr constant [17 x i8] c" opened at index\00"
@.str.sym.468 = private unnamed_addr constant [21 x i8] c"rd-unterminated-list\00"
@.sym.slot.469 = private global i64 0, align 8
@.str.lit.470 = private unnamed_addr constant [14 x i8] c"unterminated \00"
@.str.lit.471 = private unnamed_addr constant [7 x i8] c"list [\00"
@.str.lit.472 = private unnamed_addr constant [16 x i8] c"bytevector #u8(\00"
@.str.lit.473 = private unnamed_addr constant [10 x i8] c"vector #(\00"
@.str.lit.474 = private unnamed_addr constant [7 x i8] c"list (\00"
@.str.lit.475 = private unnamed_addr constant [17 x i8] c" opened at index\00"
@.str.sym.476 = private unnamed_addr constant [23 x i8] c"rd-unterminated-string\00"
@.sym.slot.477 = private global i64 0, align 8
@.str.lit.478 = private unnamed_addr constant [22 x i8] c"unterminated string \22\00"
@.str.lit.479 = private unnamed_addr constant [17 x i8] c" opened at index\00"
@.str.sym.480 = private unnamed_addr constant [13 x i8] c"rd-char-name\00"
@.sym.slot.481 = private global i64 0, align 8
@.str.lit.482 = private unnamed_addr constant [23 x i8] c"unknown character name\00"
@.str.sym.483 = private unnamed_addr constant [14 x i8] c"rd-hash-token\00"
@.sym.slot.484 = private global i64 0, align 8
@.str.lit.485 = private unnamed_addr constant [45 x i8] c"not a boolean; write #t, #true, #f or #false\00"
@.str.sym.486 = private unnamed_addr constant [19 x i8] c"rd-label-duplicate\00"
@.sym.slot.487 = private global i64 0, align 8
@.str.lit.488 = private unnamed_addr constant [22 x i8] c"duplicate datum label\00"
@.str.sym.489 = private unnamed_addr constant [20 x i8] c"rd-label-unresolved\00"
@.sym.slot.490 = private global i64 0, align 8
@.str.lit.491 = private unnamed_addr constant [48 x i8] c"datum label reference has no earlier definition\00"
@.str.sym.492 = private unnamed_addr constant [14 x i8] c"rd-label-self\00"
@.sym.slot.493 = private global i64 0, align 8
@.str.lit.494 = private unnamed_addr constant [56 x i8] c"datum label cannot be defined as only its own reference\00"
@.str.sym.495 = private unnamed_addr constant [9 x i8] c"rd-label\00"
@.sym.slot.496 = private global i64 0, align 8
@.str.lit.497 = private unnamed_addr constant [22 x i8] c"malformed datum label\00"
@.str.sym.498 = private unnamed_addr constant [7 x i8] c"rd-eof\00"
@.sym.slot.499 = private global i64 0, align 8
@.str.lit.500 = private unnamed_addr constant [40 x i8] c"end of input where a datum was expected\00"
@.str.lit.501 = private unnamed_addr constant [11 x i8] c", at index\00"
@.str.sym.502 = private unnamed_addr constant [14 x i8] c"rd-unexpected\00"
@.sym.slot.503 = private global i64 0, align 8
@.str.lit.504 = private unnamed_addr constant [14 x i8] c"no datum here\00"
@.str.lit.505 = private unnamed_addr constant [11 x i8] c", at index\00"
@.str.sym.506 = private unnamed_addr constant [12 x i8] c"rd-rational\00"
@.sym.slot.507 = private global i64 0, align 8
@.str.lit.508 = private unnamed_addr constant [57 x i8] c"rational literal syntax is not supported -- Emit has no \00"
@.str.lit.509 = private unnamed_addr constant [39 x i8] c"exact rationals; write 0.5, or (/ 1 2)\00"
@.str.lit.510 = private unnamed_addr constant [20 x i8] c"unrecognized syntax\00"
@"clo.scheme.base:code:rd-report" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rd-report" to i64)], align 8
@.str.proc.511 = private unnamed_addr constant [6 x i8] c"port?\00"
@.proc.512 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.511, ptr null, i64 0 }
@"clo.scheme.base:code:port?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:port?" to i64)], align 8
@.str.proc.513 = private unnamed_addr constant [12 x i8] c"input-port?\00"
@.proc.514 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.513, ptr null, i64 0 }
@"clo.scheme.base:code:input-port?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:input-port?" to i64)], align 8
@.str.proc.515 = private unnamed_addr constant [13 x i8] c"output-port?\00"
@.proc.516 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.515, ptr null, i64 0 }
@"clo.scheme.base:code:output-port?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:output-port?" to i64)], align 8
@.str.proc.517 = private unnamed_addr constant [14 x i8] c"textual-port?\00"
@.proc.518 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.517, ptr null, i64 0 }
@"clo.scheme.base:code:textual-port?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:textual-port?" to i64)], align 8
@.str.proc.519 = private unnamed_addr constant [13 x i8] c"binary-port?\00"
@.proc.520 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.519, ptr null, i64 0 }
@"clo.scheme.base:code:binary-port?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:binary-port?" to i64)], align 8
@.str.proc.521 = private unnamed_addr constant [17 x i8] c"input-port-open?\00"
@.proc.522 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.521, ptr null, i64 0 }
@"clo.scheme.base:code:input-port-open?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:input-port-open?" to i64)], align 8
@.str.proc.523 = private unnamed_addr constant [18 x i8] c"output-port-open?\00"
@.proc.524 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.523, ptr null, i64 0 }
@"clo.scheme.base:code:output-port-open?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:output-port-open?" to i64)], align 8
@.str.proc.525 = private unnamed_addr constant [18 x i8] c"%check-input-port\00"
@.proc.526 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.525, ptr null, i64 0 }
@.str.lit.527 = private unnamed_addr constant [18 x i8] c"not an input port\00"
@.str.lit.528 = private unnamed_addr constant [15 x i8] c"port is closed\00"
@.str.lit.529 = private unnamed_addr constant [45 x i8] c"binary port where a textual port is required\00"
@"clo.scheme.base:code:%check-input-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%check-input-port" to i64)], align 8
@.str.proc.530 = private unnamed_addr constant [16 x i8] c"%input-port-arg\00"
@.proc.531 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.530, ptr null, i64 0 }
@.str.lit.532 = private unnamed_addr constant [19 x i8] c"too many arguments\00"
@"clo.scheme.base:code:%input-port-arg" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%input-port-arg" to i64)], align 8
@.str.proc.533 = private unnamed_addr constant [19 x i8] c"%check-output-port\00"
@.proc.534 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.533, ptr null, i64 0 }
@.str.lit.535 = private unnamed_addr constant [19 x i8] c"not an output port\00"
@.str.lit.536 = private unnamed_addr constant [15 x i8] c"port is closed\00"
@"clo.scheme.base:code:%check-output-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%check-output-port" to i64)], align 8
@.str.proc.537 = private unnamed_addr constant [18 x i8] c"open-input-string\00"
@.proc.538 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.537, ptr null, i64 0 }
@"clo.scheme.base:code:open-input-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:open-input-string" to i64)], align 8
@.str.proc.539 = private unnamed_addr constant [14 x i8] c"%port-at-eof?\00"
@.proc.540 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.539, ptr null, i64 0 }
@"clo.scheme.base:code:%port-at-eof?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%port-at-eof?" to i64)], align 8
@.str.proc.541 = private unnamed_addr constant [10 x i8] c"read-char\00"
@.proc.542 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.541, ptr null, i64 0 }
@.str.sym.543 = private unnamed_addr constant [10 x i8] c"read-char\00"
@.sym.slot.544 = private global i64 0, align 8
@"clo.scheme.base:code:read-char" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-char" to i64)], align 8
@.str.proc.545 = private unnamed_addr constant [10 x i8] c"peek-char\00"
@.proc.546 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.545, ptr null, i64 0 }
@.str.sym.547 = private unnamed_addr constant [10 x i8] c"peek-char\00"
@.sym.slot.548 = private global i64 0, align 8
@"clo.scheme.base:code:peek-char" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:peek-char" to i64)], align 8
@.str.proc.549 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.550 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.549, ptr null, i64 0 }
@.str.proc.551 = private unnamed_addr constant [10 x i8] c"read-line\00"
@.proc.552 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.551, ptr null, i64 0 }
@.str.sym.553 = private unnamed_addr constant [10 x i8] c"read-line\00"
@.sym.slot.554 = private global i64 0, align 8
@"clo.scheme.base:code:read-line" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-line" to i64)], align 8
@.str.proc.555 = private unnamed_addr constant [12 x i8] c"read-string\00"
@.proc.556 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.555, ptr null, i64 0 }
@.str.sym.557 = private unnamed_addr constant [12 x i8] c"read-string\00"
@.sym.slot.558 = private global i64 0, align 8
@"clo.scheme.base:code:read-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-string" to i64)], align 8
@.str.proc.559 = private unnamed_addr constant [19 x i8] c"open-output-string\00"
@.proc.560 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.559, ptr null, i64 0 }
@.str.sym.561 = private unnamed_addr constant [19 x i8] c"open-output-string\00"
@.sym.slot.562 = private global i64 0, align 8
@.str.lit.563 = private unnamed_addr constant [34 x i8] c"cannot open an output string port\00"
@"clo.scheme.base:code:open-output-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:open-output-string" to i64)], align 8
@.str.proc.564 = private unnamed_addr constant [18 x i8] c"get-output-string\00"
@.proc.565 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.564, ptr null, i64 0 }
@.str.sym.566 = private unnamed_addr constant [18 x i8] c"get-output-string\00"
@.sym.slot.567 = private global i64 0, align 8
@.str.lit.568 = private unnamed_addr constant [19 x i8] c"not an output port\00"
@.str.lit.569 = private unnamed_addr constant [18 x i8] c"not a string port\00"
@"clo.scheme.base:code:get-output-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:get-output-string" to i64)], align 8
@.str.proc.570 = private unnamed_addr constant [18 x i8] c"flush-output-port\00"
@.proc.571 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.570, ptr null, i64 0 }
@.str.sym.572 = private unnamed_addr constant [18 x i8] c"flush-output-port\00"
@.sym.slot.573 = private global i64 0, align 8
@"clo.scheme.base:code:flush-output-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:flush-output-port" to i64)], align 8
@.str.proc.574 = private unnamed_addr constant [11 x i8] c"close-port\00"
@.proc.575 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.574, ptr null, i64 0 }
@.str.sym.576 = private unnamed_addr constant [11 x i8] c"close-port\00"
@.sym.slot.577 = private global i64 0, align 8
@.str.lit.578 = private unnamed_addr constant [11 x i8] c"not a port\00"
@"clo.scheme.base:code:close-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:close-port" to i64)], align 8
@.str.proc.579 = private unnamed_addr constant [17 x i8] c"close-input-port\00"
@.proc.580 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.579, ptr null, i64 0 }
@.str.sym.581 = private unnamed_addr constant [17 x i8] c"close-input-port\00"
@.sym.slot.582 = private global i64 0, align 8
@.str.lit.583 = private unnamed_addr constant [18 x i8] c"not an input port\00"
@"clo.scheme.base:code:close-input-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:close-input-port" to i64)], align 8
@.str.proc.584 = private unnamed_addr constant [18 x i8] c"close-output-port\00"
@.proc.585 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.584, ptr null, i64 0 }
@.str.sym.586 = private unnamed_addr constant [18 x i8] c"close-output-port\00"
@.sym.slot.587 = private global i64 0, align 8
@.str.lit.588 = private unnamed_addr constant [19 x i8] c"not an output port\00"
@"clo.scheme.base:code:close-output-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:close-output-port" to i64)], align 8
@.str.proc.589 = private unnamed_addr constant [12 x i8] c"char-ready?\00"
@.proc.590 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.589, ptr null, i64 0 }
@.str.sym.591 = private unnamed_addr constant [12 x i8] c"char-ready?\00"
@.sym.slot.592 = private global i64 0, align 8
@"clo.scheme.base:code:char-ready?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:char-ready?" to i64)], align 8
@.str.proc.593 = private unnamed_addr constant [10 x i8] c"u8-ready?\00"
@.proc.594 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.593, ptr null, i64 0 }
@.str.sym.595 = private unnamed_addr constant [10 x i8] c"u8-ready?\00"
@.sym.slot.596 = private global i64 0, align 8
@"clo.scheme.base:code:u8-ready?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:u8-ready?" to i64)], align 8
@.str.proc.597 = private unnamed_addr constant [19 x i8] c"%check-binary-port\00"
@.proc.598 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.597, ptr null, i64 0 }
@.str.lit.599 = private unnamed_addr constant [18 x i8] c"not an input port\00"
@.str.lit.600 = private unnamed_addr constant [19 x i8] c"not an output port\00"
@.str.lit.601 = private unnamed_addr constant [15 x i8] c"port is closed\00"
@.str.lit.602 = private unnamed_addr constant [45 x i8] c"textual port where a binary port is required\00"
@"clo.scheme.base:code:%check-binary-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%check-binary-port" to i64)], align 8
@.str.proc.603 = private unnamed_addr constant [18 x i8] c"%binary-input-arg\00"
@.proc.604 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.603, ptr null, i64 0 }
@"clo.scheme.base:code:%binary-input-arg" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%binary-input-arg" to i64)], align 8
@.str.proc.605 = private unnamed_addr constant [19 x i8] c"%binary-output-arg\00"
@.proc.606 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.605, ptr null, i64 0 }
@"clo.scheme.base:code:%binary-output-arg" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%binary-output-arg" to i64)], align 8
@.str.proc.607 = private unnamed_addr constant [12 x i8] c"%byte-range\00"
@.proc.608 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.607, ptr null, i64 0 }
@.str.lit.609 = private unnamed_addr constant [20 x i8] c"range out of bounds\00"
@"clo.scheme.base:code:%byte-range" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%byte-range" to i64)], align 8
@.str.proc.610 = private unnamed_addr constant [22 x i8] c"open-input-bytevector\00"
@.proc.611 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.610, ptr null, i64 0 }
@.str.sym.612 = private unnamed_addr constant [22 x i8] c"open-input-bytevector\00"
@.sym.slot.613 = private global i64 0, align 8
@.str.lit.614 = private unnamed_addr constant [17 x i8] c"not a bytevector\00"
@"clo.scheme.base:code:open-input-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:open-input-bytevector" to i64)], align 8
@.str.proc.615 = private unnamed_addr constant [23 x i8] c"open-output-bytevector\00"
@.proc.616 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.615, ptr null, i64 0 }
@"clo.scheme.base:code:open-output-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:open-output-bytevector" to i64)], align 8
@.str.proc.617 = private unnamed_addr constant [22 x i8] c"get-output-bytevector\00"
@.proc.618 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.617, ptr null, i64 0 }
@.str.sym.619 = private unnamed_addr constant [22 x i8] c"get-output-bytevector\00"
@.sym.slot.620 = private global i64 0, align 8
@.str.lit.621 = private unnamed_addr constant [30 x i8] c"not an output bytevector port\00"
@"clo.scheme.base:code:get-output-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:get-output-bytevector" to i64)], align 8
@.str.proc.622 = private unnamed_addr constant [14 x i8] c"%byte-at-eof?\00"
@.proc.623 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.622, ptr null, i64 0 }
@"clo.scheme.base:code:%byte-at-eof?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%byte-at-eof?" to i64)], align 8
@.str.proc.624 = private unnamed_addr constant [8 x i8] c"read-u8\00"
@.proc.625 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.624, ptr null, i64 0 }
@.str.sym.626 = private unnamed_addr constant [8 x i8] c"read-u8\00"
@.sym.slot.627 = private global i64 0, align 8
@"clo.scheme.base:code:read-u8" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-u8" to i64)], align 8
@.str.proc.628 = private unnamed_addr constant [8 x i8] c"peek-u8\00"
@.proc.629 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.628, ptr null, i64 0 }
@.str.sym.630 = private unnamed_addr constant [8 x i8] c"peek-u8\00"
@.sym.slot.631 = private global i64 0, align 8
@"clo.scheme.base:code:peek-u8" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:peek-u8" to i64)], align 8
@.str.proc.632 = private unnamed_addr constant [16 x i8] c"read-bytevector\00"
@.proc.633 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.632, ptr null, i64 0 }
@.str.sym.634 = private unnamed_addr constant [16 x i8] c"read-bytevector\00"
@.sym.slot.635 = private global i64 0, align 8
@"clo.scheme.base:code:read-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-bytevector" to i64)], align 8
@.str.proc.636 = private unnamed_addr constant [17 x i8] c"read-bytevector!\00"
@.proc.637 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.636, ptr null, i64 0 }
@.str.sym.638 = private unnamed_addr constant [17 x i8] c"read-bytevector!\00"
@.sym.slot.639 = private global i64 0, align 8
@"clo.scheme.base:code:read-bytevector!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-bytevector!" to i64)], align 8
@.str.proc.640 = private unnamed_addr constant [15 x i8] c"%byte-reserve!\00"
@.proc.641 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.640, ptr null, i64 0 }
@"clo.scheme.base:code:%byte-reserve!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%byte-reserve!" to i64)], align 8
@.str.proc.642 = private unnamed_addr constant [9 x i8] c"write-u8\00"
@.proc.643 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.642, ptr null, i64 0 }
@.str.sym.644 = private unnamed_addr constant [9 x i8] c"write-u8\00"
@.sym.slot.645 = private global i64 0, align 8
@.str.lit.646 = private unnamed_addr constant [11 x i8] c"not a byte\00"
@.str.lit.647 = private unnamed_addr constant [11 x i8] c"not a byte\00"
@"clo.scheme.base:code:write-u8" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:write-u8" to i64)], align 8
@.str.proc.648 = private unnamed_addr constant [17 x i8] c"write-bytevector\00"
@.proc.649 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.648, ptr null, i64 0 }
@.str.sym.650 = private unnamed_addr constant [17 x i8] c"write-bytevector\00"
@.sym.slot.651 = private global i64 0, align 8
@"clo.scheme.base:code:write-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:write-bytevector" to i64)], align 8
@.str.proc.652 = private unnamed_addr constant [19 x i8] c"%flush-binary-file\00"
@.proc.653 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.652, ptr null, i64 0 }
@.str.lit.654 = private unnamed_addr constant [18 x i8] c"cannot write file\00"
@"clo.scheme.base:code:%flush-binary-file" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%flush-binary-file" to i64)], align 8
@.str.proc.655 = private unnamed_addr constant [13 x i8] c"string->utf8\00"
@.proc.656 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.655, ptr null, i64 0 }
@"clo.scheme.base:code:string->utf8" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string->utf8" to i64)], align 8
@.str.proc.657 = private unnamed_addr constant [13 x i8] c"utf8->string\00"
@.proc.658 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.657, ptr null, i64 0 }
@"clo.scheme.base:code:utf8->string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:utf8->string" to i64)], align 8
@.str.proc.659 = private unnamed_addr constant [20 x i8] c"current-output-port\00"
@.proc.660 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.659, ptr null, i64 0 }
@"clo.scheme.base:code:current-output-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:current-output-port" to i64)], align 8
@.str.proc.661 = private unnamed_addr constant [19 x i8] c"current-error-port\00"
@.proc.662 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.661, ptr null, i64 0 }
@"clo.scheme.base:code:current-error-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:current-error-port" to i64)], align 8
@.str.proc.663 = private unnamed_addr constant [19 x i8] c"current-input-port\00"
@.proc.664 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.663, ptr null, i64 0 }
@"clo.scheme.base:code:current-input-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:current-input-port" to i64)], align 8
@.str.proc.665 = private unnamed_addr constant [15 x i8] c"call-with-port\00"
@.proc.666 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.665, ptr null, i64 0 }
@"clo.scheme.base:code_1438" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_1438" to i64)], align 8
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
@"scheme.base:%input-port-arg" = global i64 0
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

define fastcc i64 @"scheme.base:code:member-by"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t404 = icmp eq i64 %argc, 3
  br i1 %t404, label %argok101, label %arityerr100
arityerr100:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.43)
  unreachable
argok101:
  %t405 = call i64 @rt_null_p(i64 %a1)
  %t406 = icmp ne i64 %t405, 1
  br i1 %t406, label %then102, label %else103
then102:
  ret i64 1
else103:
  %t407 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a2)
  %t408 = and i64 %a2, -8
  %t409 = inttoptr i64 %t408 to ptr
  %t410 = load i64, ptr %t409
  %t411 = inttoptr i64 %t410 to ptr
  %t412 = call fastcc i64%t411(i64 %a2, i64 2, i64 %a0, i64 %t407, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t413 = icmp ne i64 %t412, 1
  br i1 %t413, label %then104, label %else105
then104:
  ret i64 %a1
else105:
  %t414 = call i64 @rt_cdr(i64 %a1)
  %t415 = load i64, ptr @"scheme.base:member-by"
  call void @rt_check_callable(i64 %t415)
  %t416 = and i64 %t415, -8
  %t417 = inttoptr i64 %t416 to ptr
  %t418 = load i64, ptr %t417
  %t419 = inttoptr i64 %t418 to ptr
  %t420 = musttail call fastcc i64 %t419(i64 %t415, i64 3, i64 %a0, i64 %t414, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t420
}

define fastcc i64 @"scheme.base:code:assoc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t424 = icmp sge i64 %argc, 2
  br i1 %t424, label %argok107, label %arityerr106
arityerr106:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.45)
  unreachable
argok107:
  %t425 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t425
  %t426 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t426
  %t427 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t427
  %t428 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t428
  %t429 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t429
  %t430 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t430
  %t431 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t431
  %t432 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t432
  %t433 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t434 = call i64 @rt_null_p(i64 %t433)
  %t435 = icmp ne i64 %t434, 1
  br i1 %t435, label %then108, label %else109
then108:
  %t436 = call i64 @rt_null_p(i64 %a1)
  %t437 = icmp ne i64 %t436, 1
  br i1 %t437, label %then110, label %else111
then110:
  ret i64 1
else111:
  %t438 = call i64 @rt_car(i64 %a1)
  %t439 = call i64 @rt_car(i64 %t438)
  %t440 = call i64 @rt_equal(i64 %a0, i64 %t439)
  %t441 = icmp ne i64 %t440, 1
  br i1 %t441, label %then112, label %else113
then112:
  %t442 = call i64 @rt_car(i64 %a1)
  ret i64 %t442
else113:
  %t443 = call i64 @rt_cdr(i64 %a1)
  %t444 = load i64, ptr @"scheme.base:assoc"
  call void @rt_check_callable(i64 %t444)
  %t445 = and i64 %t444, -8
  %t446 = inttoptr i64 %t445 to ptr
  %t447 = load i64, ptr %t446
  %t448 = inttoptr i64 %t447 to ptr
  %t449 = musttail call fastcc i64 %t448(i64 %t444, i64 2, i64 %a0, i64 %t443, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t449
else109:
  %t450 = call i64 @rt_car(i64 %t433)
  %t451 = load i64, ptr @"scheme.base:assoc-by"
  call void @rt_check_callable(i64 %t451)
  %t452 = and i64 %t451, -8
  %t453 = inttoptr i64 %t452 to ptr
  %t454 = load i64, ptr %t453
  %t455 = inttoptr i64 %t454 to ptr
  %t456 = musttail call fastcc i64 %t455(i64 %t451, i64 3, i64 %a0, i64 %a1, i64 %t450, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t456
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cassoc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t457 = call i64 @rt_null_p(i64 2)
  %t458 = icmp ne i64 %t457, 1
  br i1 %t458, label %then114, label %else115
then114:
  %t459 = call i64 @rt_null_p(i64 %a1)
  %t460 = icmp ne i64 %t459, 1
  br i1 %t460, label %then116, label %else117
then116:
  ret i64 1
else117:
  %t461 = call i64 @rt_car(i64 %a1)
  %t462 = call i64 @rt_car(i64 %t461)
  %t463 = call i64 @rt_equal(i64 %a0, i64 %t462)
  %t464 = icmp ne i64 %t463, 1
  br i1 %t464, label %then118, label %else119
then118:
  %t465 = call i64 @rt_car(i64 %a1)
  ret i64 %t465
else119:
  %t466 = call i64 @rt_cdr(i64 %a1)
  %t467 = load i64, ptr @"scheme.base:assoc"
  call void @rt_check_callable(i64 %t467)
  %t468 = and i64 %t467, -8
  %t469 = inttoptr i64 %t468 to ptr
  %t470 = load i64, ptr %t469
  %t471 = inttoptr i64 %t470 to ptr
  %t472 = musttail call fastcc i64 %t471(i64 %t467, i64 2, i64 %a0, i64 %t466, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t472
else115:
  %t473 = call i64 @rt_car(i64 2)
  %t474 = load i64, ptr @"scheme.base:assoc-by"
  call void @rt_check_callable(i64 %t474)
  %t475 = and i64 %t474, -8
  %t476 = inttoptr i64 %t475 to ptr
  %t477 = load i64, ptr %t476
  %t478 = inttoptr i64 %t477 to ptr
  %t479 = musttail call fastcc i64 %t478(i64 %t474, i64 3, i64 %a0, i64 %a1, i64 %t473, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t479
}

define fastcc i64 @"scheme.base:code:assoc-by"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t483 = icmp eq i64 %argc, 3
  br i1 %t483, label %argok121, label %arityerr120
arityerr120:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.47)
  unreachable
argok121:
  %t484 = call i64 @rt_null_p(i64 %a1)
  %t485 = icmp ne i64 %t484, 1
  br i1 %t485, label %then122, label %else123
then122:
  ret i64 1
else123:
  %t486 = call i64 @rt_car(i64 %a1)
  %t487 = call i64 @rt_car(i64 %t486)
  call void @rt_check_callable(i64 %a2)
  %t488 = and i64 %a2, -8
  %t489 = inttoptr i64 %t488 to ptr
  %t490 = load i64, ptr %t489
  %t491 = inttoptr i64 %t490 to ptr
  %t492 = call fastcc i64%t491(i64 %a2, i64 2, i64 %a0, i64 %t487, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t493 = icmp ne i64 %t492, 1
  br i1 %t493, label %then124, label %else125
then124:
  %t494 = call i64 @rt_car(i64 %a1)
  ret i64 %t494
else125:
  %t495 = call i64 @rt_cdr(i64 %a1)
  %t496 = load i64, ptr @"scheme.base:assoc-by"
  call void @rt_check_callable(i64 %t496)
  %t497 = and i64 %t496, -8
  %t498 = inttoptr i64 %t497 to ptr
  %t499 = load i64, ptr %t498
  %t500 = inttoptr i64 %t499 to ptr
  %t501 = musttail call fastcc i64 %t500(i64 %t496, i64 3, i64 %a0, i64 %t495, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t501
}

define fastcc i64 @"scheme.base:code:%for-each1"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t505 = icmp eq i64 %argc, 2
  br i1 %t505, label %argok127, label %arityerr126
arityerr126:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.49)
  unreachable
argok127:
  %t506 = call i64 @rt_null_p(i64 %a1)
  %t507 = icmp ne i64 %t506, 1
  br i1 %t507, label %then128, label %else129
then128:
  %t508 = icmp ne i64 1, 1
  br i1 %t508, label %then130, label %else131
then130:
  ret i64 1
else131:
  ret i64 17
else129:
  %t509 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t510 = and i64 %a0, -8
  %t511 = inttoptr i64 %t510 to ptr
  %t512 = load i64, ptr %t511
  %t513 = inttoptr i64 %t512 to ptr
  %t514 = call fastcc i64%t513(i64 %a0, i64 1, i64 %t509, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t515 = call i64 @rt_cdr(i64 %a1)
  %t516 = load i64, ptr @"scheme.base:%for-each1"
  call void @rt_check_callable(i64 %t516)
  %t517 = and i64 %t516, -8
  %t518 = inttoptr i64 %t517 to ptr
  %t519 = load i64, ptr %t518
  %t520 = inttoptr i64 %t519 to ptr
  %t521 = musttail call fastcc i64 %t520(i64 %t516, i64 2, i64 %a0, i64 %t515, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t521
}

define fastcc i64 @"scheme.base:code_338"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t525 = icmp eq i64 %argc, 1
  br i1 %t525, label %argok133, label %arityerr132
arityerr132:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok133:
  %t526 = call i64 @rt_car(i64 %a0)
  ret i64 %t526
}

define fastcc i64 @"scheme.base:code_340"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t527 = icmp eq i64 %argc, 1
  br i1 %t527, label %argok135, label %arityerr134
arityerr134:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok135:
  %t528 = call i64 @rt_cdr(i64 %a0)
  ret i64 %t528
}

define fastcc i64 @"scheme.base:code:%for-eachn"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t529 = icmp eq i64 %argc, 2
  br i1 %t529, label %argok137, label %arityerr136
arityerr136:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.51)
  unreachable
argok137:
  %t530 = load i64, ptr @"scheme.base:%any-null?"
  call void @rt_check_callable(i64 %t530)
  %t531 = and i64 %t530, -8
  %t532 = inttoptr i64 %t531 to ptr
  %t533 = load i64, ptr %t532
  %t534 = inttoptr i64 %t533 to ptr
  %t535 = call fastcc i64%t534(i64 %t530, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t536 = icmp ne i64 %t535, 1
  br i1 %t536, label %then138, label %else139
then138:
  %t537 = icmp ne i64 1, 1
  br i1 %t537, label %then140, label %else141
then140:
  ret i64 1
else141:
  ret i64 17
else139:
  %t538 = ptrtoint ptr @"clo.scheme.base:code_338" to i64
  %t539 = or i64 %t538, 4
  %t540 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t540)
  %t541 = and i64 %t540, -8
  %t542 = inttoptr i64 %t541 to ptr
  %t543 = load i64, ptr %t542
  %t544 = inttoptr i64 %t543 to ptr
  %t545 = call fastcc i64%t544(i64 %t540, i64 2, i64 %t539, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  call void @rt_check_callable(i64 %a0)
  %t546 = and i64 %a0, -8
  %t547 = inttoptr i64 %t546 to ptr
  %t548 = load i64, ptr %t547
  %t549 = inttoptr i64 %t548 to ptr
  %t550 = call i64 @rt_list_length(i64 %t545)
  %t551 = add i64 0, %t550
  %t552 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t545, i64 8)
  %t564 = getelementptr i64, ptr %t552, i64 0
  %t556 = load i64, ptr %t564
  %t565 = getelementptr i64, ptr %t552, i64 1
  %t557 = load i64, ptr %t565
  %t566 = getelementptr i64, ptr %t552, i64 2
  %t558 = load i64, ptr %t566
  %t567 = getelementptr i64, ptr %t552, i64 3
  %t559 = load i64, ptr %t567
  %t568 = getelementptr i64, ptr %t552, i64 4
  %t560 = load i64, ptr %t568
  %t569 = getelementptr i64, ptr %t552, i64 5
  %t561 = load i64, ptr %t569
  %t570 = getelementptr i64, ptr %t552, i64 6
  %t562 = load i64, ptr %t570
  %t571 = getelementptr i64, ptr %t552, i64 7
  %t563 = load i64, ptr %t571
  %t553 = icmp sgt i64 %t551, 8
  %t554 = getelementptr i64, ptr %t552, i64 8
  %t555 = select i1 %t553, ptr %t554, ptr null
  %t572 = call fastcc i64%t549(i64 %a0, i64 %t551, i64 %t556, i64 %t557, i64 %t558, i64 %t559, i64 %t560, i64 %t561, i64 %t562, i64 %t563, ptr %t555)
  %t573 = ptrtoint ptr @"clo.scheme.base:code_340" to i64
  %t574 = or i64 %t573, 4
  %t575 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t575)
  %t576 = and i64 %t575, -8
  %t577 = inttoptr i64 %t576 to ptr
  %t578 = load i64, ptr %t577
  %t579 = inttoptr i64 %t578 to ptr
  %t580 = call fastcc i64%t579(i64 %t575, i64 2, i64 %t574, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t581 = load i64, ptr @"scheme.base:%for-eachn"
  call void @rt_check_callable(i64 %t581)
  %t582 = and i64 %t581, -8
  %t583 = inttoptr i64 %t582 to ptr
  %t584 = load i64, ptr %t583
  %t585 = inttoptr i64 %t584 to ptr
  %t586 = musttail call fastcc i64 %t585(i64 %t581, i64 2, i64 %a0, i64 %t580, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t586
}

define fastcc i64 @"scheme.base:code:for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t590 = icmp sge i64 %argc, 2
  br i1 %t590, label %argok143, label %arityerr142
arityerr142:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.53)
  unreachable
argok143:
  %t591 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t591
  %t592 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t592
  %t593 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t593
  %t594 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t594
  %t595 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t595
  %t596 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t596
  %t597 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t597
  %t598 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t598
  %t599 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t600 = call i64 @rt_null_p(i64 %t599)
  %t601 = icmp ne i64 %t600, 1
  br i1 %t601, label %then144, label %else145
then144:
  %t602 = load i64, ptr @"scheme.base:%for-each1"
  call void @rt_check_callable(i64 %t602)
  %t603 = and i64 %t602, -8
  %t604 = inttoptr i64 %t603 to ptr
  %t605 = load i64, ptr %t604
  %t606 = inttoptr i64 %t605 to ptr
  %t607 = musttail call fastcc i64 %t606(i64 %t602, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t607
else145:
  %t608 = call i64 @rt_cons(i64 %a1, i64 %t599)
  %t609 = load i64, ptr @"scheme.base:%for-eachn"
  call void @rt_check_callable(i64 %t609)
  %t610 = and i64 %t609, -8
  %t611 = inttoptr i64 %t610 to ptr
  %t612 = load i64, ptr %t611
  %t613 = inttoptr i64 %t612 to ptr
  %t614 = musttail call fastcc i64 %t613(i64 %t609, i64 2, i64 %a0, i64 %t608, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t614
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cfor-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t615 = call i64 @rt_null_p(i64 2)
  %t616 = icmp ne i64 %t615, 1
  br i1 %t616, label %then146, label %else147
then146:
  %t617 = load i64, ptr @"scheme.base:%for-each1"
  call void @rt_check_callable(i64 %t617)
  %t618 = and i64 %t617, -8
  %t619 = inttoptr i64 %t618 to ptr
  %t620 = load i64, ptr %t619
  %t621 = inttoptr i64 %t620 to ptr
  %t622 = musttail call fastcc i64 %t621(i64 %t617, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t622
else147:
  %t623 = call i64 @rt_cons(i64 %a1, i64 2)
  %t624 = load i64, ptr @"scheme.base:%for-eachn"
  call void @rt_check_callable(i64 %t624)
  %t625 = and i64 %t624, -8
  %t626 = inttoptr i64 %t625 to ptr
  %t627 = load i64, ptr %t626
  %t628 = inttoptr i64 %t627 to ptr
  %t629 = musttail call fastcc i64 %t628(i64 %t624, i64 2, i64 %a0, i64 %t623, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t629
}

define fastcc i64 @"scheme.base:code_356"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t633 = icmp eq i64 %argc, 2
  br i1 %t633, label %argok149, label %arityerr148
arityerr148:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.55)
  unreachable
argok149:
  %t634 = call i64 @rt_null_p(i64 %a1)
  %t635 = icmp ne i64 %t634, 1
  br i1 %t635, label %then150, label %else151
then150:
  ret i64 257
else151:
  %t636 = call i64 @rt_pair_p(i64 %a1)
  %t637 = call i64 @rt_not(i64 %t636)
  %t638 = icmp ne i64 %t637, 1
  br i1 %t638, label %then152, label %else153
then152:
  ret i64 1
else153:
  %t639 = call i64 @rt_cdr(i64 %a1)
  %t640 = call i64 @rt_null_p(i64 %t639)
  %t641 = icmp ne i64 %t640, 1
  br i1 %t641, label %then154, label %else155
then154:
  ret i64 257
else155:
  %t642 = call i64 @rt_pair_p(i64 %t639)
  %t643 = call i64 @rt_not(i64 %t642)
  %t644 = icmp ne i64 %t643, 1
  br i1 %t644, label %then156, label %else157
then156:
  ret i64 1
else157:
  %t645 = call i64 @rt_cdr(i64 %a0)
  %t646 = call i64 @rt_cdr(i64 %t639)
  %t647 = call i64 @rt_eq_p(i64 %t645, i64 %t646)
  %t648 = icmp ne i64 %t647, 1
  br i1 %t648, label %then158, label %else159
then158:
  ret i64 1
else159:
  %t649 = musttail call fastcc i64 @"scheme.base:code_356"(i64 %self, i64 2, i64 %t645, i64 %t646, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t649
}

define fastcc i64 @"scheme.base:code:list?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t650 = icmp eq i64 %argc, 1
  br i1 %t650, label %argok161, label %arityerr160
arityerr160:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.57)
  unreachable
argok161:
  %t651 = ptrtoint ptr @"clo.scheme.base:code_356" to i64
  %t652 = or i64 %t651, 4
  %t653 = musttail call fastcc i64 @"scheme.base:code_356"(i64 %t652, i64 2, i64 %a0, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t653
}

define fastcc i64 @"scheme.base:code:zero?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t657 = icmp eq i64 %argc, 1
  br i1 %t657, label %argok163, label %arityerr162
arityerr162:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.59)
  unreachable
argok163:
  %t658 = or i64 %a0, 0
  %t659 = and i64 %t658, 7
  %t660 = icmp eq i64 %t659, 0
  br i1 %t660, label %fixfast164, label %fixslow165
fixfast164:
  %t661 = icmp eq i64 %a0, 0
  %t662 = select i1 %t661, i64 257, i64 1
  br label %fixmerge166
fixslow165:
  %t663 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge166
fixmerge166:
  %t664 = phi i64 [ %t662, %fixfast164 ], [ %t663, %fixslow165 ]
  ret i64 %t664
}

define fastcc i64 @"scheme.base:code:list-tail"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t668 = icmp eq i64 %argc, 2
  br i1 %t668, label %argok168, label %arityerr167
arityerr167:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.61)
  unreachable
argok168:
  %t669 = load i64, ptr @"scheme.base:zero?"
  call void @rt_check_callable(i64 %t669)
  %t670 = and i64 %t669, -8
  %t671 = inttoptr i64 %t670 to ptr
  %t672 = load i64, ptr %t671
  %t673 = inttoptr i64 %t672 to ptr
  %t674 = call fastcc i64%t673(i64 %t669, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t675 = icmp ne i64 %t674, 1
  br i1 %t675, label %then169, label %else170
then169:
  ret i64 %a0
else170:
  %t676 = call i64 @rt_cdr(i64 %a0)
  %t677 = or i64 %a1, 8
  %t678 = and i64 %t677, 7
  %t679 = icmp eq i64 %t678, 0
  br i1 %t679, label %fixfast171, label %fixslow172
fixfast171:
  %t680 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a1, i64 8)
  %t681 = extractvalue {i64, i1} %t680, 0
  %t682 = extractvalue {i64, i1} %t680, 1
  br i1 %t682, label %fixslow172, label %fixmerge173
fixslow172:
  %t683 = call i64 @rt_sub(i64 %a1, i64 8)
  br label %fixmerge173
fixmerge173:
  %t684 = phi i64 [ %t681, %fixfast171 ], [ %t683, %fixslow172 ]
  %t685 = load i64, ptr @"scheme.base:list-tail"
  call void @rt_check_callable(i64 %t685)
  %t686 = and i64 %t685, -8
  %t687 = inttoptr i64 %t686 to ptr
  %t688 = load i64, ptr %t687
  %t689 = inttoptr i64 %t688 to ptr
  %t690 = musttail call fastcc i64 %t689(i64 %t685, i64 2, i64 %t676, i64 %t684, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t690
}

define fastcc i64 @"scheme.base:code:list-ref"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t694 = icmp eq i64 %argc, 2
  br i1 %t694, label %argok175, label %arityerr174
arityerr174:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.63)
  unreachable
argok175:
  %t695 = load i64, ptr @"scheme.base:list-tail"
  call void @rt_check_callable(i64 %t695)
  %t696 = and i64 %t695, -8
  %t697 = inttoptr i64 %t696 to ptr
  %t698 = load i64, ptr %t697
  %t699 = inttoptr i64 %t698 to ptr
  %t700 = call fastcc i64%t699(i64 %t695, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t701 = call i64 @rt_car(i64 %t700)
  ret i64 %t701
}

define fastcc i64 @"scheme.base:code:list-set!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t705 = icmp eq i64 %argc, 3
  br i1 %t705, label %argok177, label %arityerr176
arityerr176:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.65)
  unreachable
argok177:
  %t706 = load i64, ptr @"scheme.base:list-tail"
  call void @rt_check_callable(i64 %t706)
  %t707 = and i64 %t706, -8
  %t708 = inttoptr i64 %t707 to ptr
  %t709 = load i64, ptr %t708
  %t710 = inttoptr i64 %t709 to ptr
  %t711 = call fastcc i64%t710(i64 %t706, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t712 = call i64 @rt_set_car(i64 %t711, i64 %a2)
  ret i64 %t712
}

define fastcc i64 @"scheme.base:code_379"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t716 = icmp eq i64 %argc, 2
  br i1 %t716, label %argok179, label %arityerr178
arityerr178:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.67)
  unreachable
argok179:
  %t717 = load i64, ptr @"scheme.base:zero?"
  call void @rt_check_callable(i64 %t717)
  %t718 = and i64 %t717, -8
  %t719 = inttoptr i64 %t718 to ptr
  %t720 = load i64, ptr %t719
  %t721 = inttoptr i64 %t720 to ptr
  %t722 = call fastcc i64%t721(i64 %t717, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t723 = icmp ne i64 %t722, 1
  br i1 %t723, label %then180, label %else181
then180:
  ret i64 %a1
else181:
  %t724 = or i64 %a0, 8
  %t725 = and i64 %t724, 7
  %t726 = icmp eq i64 %t725, 0
  br i1 %t726, label %fixfast182, label %fixslow183
fixfast182:
  %t727 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t728 = extractvalue {i64, i1} %t727, 0
  %t729 = extractvalue {i64, i1} %t727, 1
  br i1 %t729, label %fixslow183, label %fixmerge184
fixslow183:
  %t730 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge184
fixmerge184:
  %t731 = phi i64 [ %t728, %fixfast182 ], [ %t730, %fixslow183 ]
  %t732 = and i64 %self, -8
  %t733 = inttoptr i64 %t732 to ptr
  %t734 = getelementptr i64, ptr %t733, i64 2
  %t735 = load i64, ptr %t734
  %t736 = call i64 @rt_cons(i64 %t735, i64 %a1)
  %t737 = musttail call fastcc i64 @"scheme.base:code_379"(i64 %self, i64 2, i64 %t731, i64 %t736, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t737
}

define fastcc i64 @"scheme.base:code:make-list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t738 = icmp sge i64 %argc, 1
  br i1 %t738, label %argok186, label %arityerr185
arityerr185:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.69)
  unreachable
argok186:
  %t739 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t739
  %t740 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t740
  %t741 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t741
  %t742 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t742
  %t743 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t743
  %t744 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t744
  %t745 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t745
  %t746 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t746
  %t747 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t748 = call i64 @rt_pair_p(i64 %t747)
  %t749 = icmp ne i64 %t748, 1
  br i1 %t749, label %then187, label %else188
then187:
  %t750 = call i64 @rt_car(i64 %t747)
  br label %merge189
else188:
  br label %merge189
merge189:
  %t751 = phi i64 [ %t750, %then187 ], [ 0, %else188 ]
  %t752 = call ptr @rt_alloc_words(i64 3)
  %t753 = ptrtoint ptr %t752 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_379" to i64), ptr %t752
  %t754 = or i64 %t753, 4
  %t755 = getelementptr i64, ptr %t752, i64 1
  store i64 %t754, ptr %t755
  %t756 = getelementptr i64, ptr %t752, i64 2
  store i64 %t751, ptr %t756
  %t757 = musttail call fastcc i64 @"scheme.base:code_379"(i64 %t754, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t757
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmake-list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t758 = call i64 @rt_pair_p(i64 2)
  %t759 = icmp ne i64 %t758, 1
  br i1 %t759, label %then190, label %else191
then190:
  %t760 = call i64 @rt_car(i64 2)
  br label %merge192
else191:
  br label %merge192
merge192:
  %t761 = phi i64 [ %t760, %then190 ], [ 0, %else191 ]
  %t762 = call ptr @rt_alloc_words(i64 3)
  %t763 = ptrtoint ptr %t762 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_379" to i64), ptr %t762
  %t764 = or i64 %t763, 4
  %t765 = getelementptr i64, ptr %t762, i64 1
  store i64 %t764, ptr %t765
  %t766 = getelementptr i64, ptr %t762, i64 2
  store i64 %t761, ptr %t766
  %t767 = musttail call fastcc i64 @"scheme.base:code_379"(i64 %t764, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t767
}

define fastcc i64 @"scheme.base:code:%minmax-fold"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t771 = icmp eq i64 %argc, 4
  br i1 %t771, label %argok194, label %arityerr193
arityerr193:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.71)
  unreachable
argok194:
  %t772 = call i64 @rt_null_p(i64 %a1)
  %t773 = icmp ne i64 %t772, 1
  br i1 %t773, label %then195, label %else196
then195:
  %t774 = icmp ne i64 %a3, 1
  br i1 %t774, label %then197, label %else198
then197:
  %t775 = call i64 @rt_exact_to_inexact(i64 %a2)
  ret i64 %t775
else198:
  ret i64 %a2
else196:
  %t776 = call i64 @rt_cdr(i64 %a1)
  %t777 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t778 = and i64 %a0, -8
  %t779 = inttoptr i64 %t778 to ptr
  %t780 = load i64, ptr %t779
  %t781 = inttoptr i64 %t780 to ptr
  %t782 = call fastcc i64%t781(i64 %a0, i64 2, i64 %a2, i64 %t777, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t783 = icmp ne i64 %a3, 1
  br i1 %t783, label %then199, label %else200
then199:
  br label %merge201
else200:
  %t784 = call i64 @rt_car(i64 %a1)
  %t785 = call i64 @rt_inexact_p(i64 %t784)
  br label %merge201
merge201:
  %t786 = phi i64 [ 257, %then199 ], [ %t785, %else200 ]
  %t787 = load i64, ptr @"scheme.base:%minmax-fold"
  call void @rt_check_callable(i64 %t787)
  %t788 = and i64 %t787, -8
  %t789 = inttoptr i64 %t788 to ptr
  %t790 = load i64, ptr %t789
  %t791 = inttoptr i64 %t790 to ptr
  %t792 = musttail call fastcc i64 %t791(i64 %t787, i64 4, i64 %a0, i64 %t776, i64 %t782, i64 %t786, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t792
}

define fastcc i64 @"scheme.base:code:%minmax"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t796 = icmp eq i64 %argc, 3
  br i1 %t796, label %argok203, label %arityerr202
arityerr202:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.73)
  unreachable
argok203:
  %t797 = call i64 @rt_inexact_p(i64 %a1)
  %t798 = load i64, ptr @"scheme.base:%minmax-fold"
  call void @rt_check_callable(i64 %t798)
  %t799 = and i64 %t798, -8
  %t800 = inttoptr i64 %t799 to ptr
  %t801 = load i64, ptr %t800
  %t802 = inttoptr i64 %t801 to ptr
  %t803 = musttail call fastcc i64 %t802(i64 %t798, i64 4, i64 %a0, i64 %a2, i64 %a1, i64 %t797, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t803
}

define fastcc i64 @"scheme.base:code_397"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t807 = icmp eq i64 %argc, 2
  br i1 %t807, label %argok205, label %arityerr204
arityerr204:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok205:
  %t808 = or i64 %a0, %a1
  %t809 = and i64 %t808, 7
  %t810 = icmp eq i64 %t809, 0
  br i1 %t810, label %fixfast206, label %fixslow207
fixfast206:
  %t811 = icmp slt i64 %a0, %a1
  %t812 = select i1 %t811, i64 257, i64 1
  br label %fixmerge208
fixslow207:
  %t813 = call i64 @rt_lt(i64 %a0, i64 %a1)
  br label %fixmerge208
fixmerge208:
  %t814 = phi i64 [ %t812, %fixfast206 ], [ %t813, %fixslow207 ]
  %t815 = icmp ne i64 %t814, 1
  br i1 %t815, label %then209, label %else210
then209:
  ret i64 %a1
else210:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:max"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t816 = icmp sge i64 %argc, 1
  br i1 %t816, label %argok212, label %arityerr211
arityerr211:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.75)
  unreachable
argok212:
  %t817 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t817
  %t818 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t818
  %t819 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t819
  %t820 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t820
  %t821 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t821
  %t822 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t822
  %t823 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t823
  %t824 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t824
  %t825 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t826 = ptrtoint ptr @"clo.scheme.base:code_397" to i64
  %t827 = or i64 %t826, 4
  %t828 = load i64, ptr @"scheme.base:%minmax"
  call void @rt_check_callable(i64 %t828)
  %t829 = and i64 %t828, -8
  %t830 = inttoptr i64 %t829 to ptr
  %t831 = load i64, ptr %t830
  %t832 = inttoptr i64 %t831 to ptr
  %t833 = musttail call fastcc i64 %t832(i64 %t828, i64 3, i64 %t827, i64 %a0, i64 %t825, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t833
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmax"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t834 = ptrtoint ptr @"clo.scheme.base:code_397" to i64
  %t835 = or i64 %t834, 4
  %t836 = load i64, ptr @"scheme.base:%minmax"
  call void @rt_check_callable(i64 %t836)
  %t837 = and i64 %t836, -8
  %t838 = inttoptr i64 %t837 to ptr
  %t839 = load i64, ptr %t838
  %t840 = inttoptr i64 %t839 to ptr
  %t841 = musttail call fastcc i64 %t840(i64 %t836, i64 3, i64 %t835, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t841
}

define fastcc i64 @"scheme.base:code_406"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t845 = icmp eq i64 %argc, 2
  br i1 %t845, label %argok214, label %arityerr213
arityerr213:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok214:
  %t846 = or i64 %a1, %a0
  %t847 = and i64 %t846, 7
  %t848 = icmp eq i64 %t847, 0
  br i1 %t848, label %fixfast215, label %fixslow216
fixfast215:
  %t849 = icmp slt i64 %a1, %a0
  %t850 = select i1 %t849, i64 257, i64 1
  br label %fixmerge217
fixslow216:
  %t851 = call i64 @rt_lt(i64 %a1, i64 %a0)
  br label %fixmerge217
fixmerge217:
  %t852 = phi i64 [ %t850, %fixfast215 ], [ %t851, %fixslow216 ]
  %t853 = icmp ne i64 %t852, 1
  br i1 %t853, label %then218, label %else219
then218:
  ret i64 %a1
else219:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:min"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t854 = icmp sge i64 %argc, 1
  br i1 %t854, label %argok221, label %arityerr220
arityerr220:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.77)
  unreachable
argok221:
  %t855 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t855
  %t856 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t856
  %t857 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t857
  %t858 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t858
  %t859 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t859
  %t860 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t860
  %t861 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t861
  %t862 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t862
  %t863 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t864 = ptrtoint ptr @"clo.scheme.base:code_406" to i64
  %t865 = or i64 %t864, 4
  %t866 = load i64, ptr @"scheme.base:%minmax"
  call void @rt_check_callable(i64 %t866)
  %t867 = and i64 %t866, -8
  %t868 = inttoptr i64 %t867 to ptr
  %t869 = load i64, ptr %t868
  %t870 = inttoptr i64 %t869 to ptr
  %t871 = musttail call fastcc i64 %t870(i64 %t866, i64 3, i64 %t865, i64 %a0, i64 %t863, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t871
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmin"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t872 = ptrtoint ptr @"clo.scheme.base:code_406" to i64
  %t873 = or i64 %t872, 4
  %t874 = load i64, ptr @"scheme.base:%minmax"
  call void @rt_check_callable(i64 %t874)
  %t875 = and i64 %t874, -8
  %t876 = inttoptr i64 %t875 to ptr
  %t877 = load i64, ptr %t876
  %t878 = inttoptr i64 %t877 to ptr
  %t879 = musttail call fastcc i64 %t878(i64 %t874, i64 3, i64 %t873, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t879
}

define fastcc i64 @"scheme.base:code:complex?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t883 = icmp eq i64 %argc, 1
  br i1 %t883, label %argok223, label %arityerr222
arityerr222:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.79)
  unreachable
argok223:
  %t884 = call i64 @rt_number_p(i64 %a0)
  ret i64 %t884
}

define fastcc i64 @"scheme.base:code:exact-integer?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t888 = icmp eq i64 %argc, 1
  br i1 %t888, label %argok225, label %arityerr224
arityerr224:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.81)
  unreachable
argok225:
  %t889 = call i64 @rt_exact_p(i64 %a0)
  %t890 = icmp ne i64 %t889, 1
  br i1 %t890, label %then226, label %else227
then226:
  %t891 = call i64 @rt_integer_p(i64 %a0)
  ret i64 %t891
else227:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:rational?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t895 = icmp eq i64 %argc, 1
  br i1 %t895, label %argok229, label %arityerr228
arityerr228:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.83)
  unreachable
argok229:
  %t896 = call i64 @rt_number_p(i64 %a0)
  %t897 = icmp ne i64 %t896, 1
  br i1 %t897, label %then230, label %else231
then230:
  %t898 = call i64 @rt_finite_p(i64 %a0)
  ret i64 %t898
else231:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:positive?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t902 = icmp eq i64 %argc, 1
  br i1 %t902, label %argok233, label %arityerr232
arityerr232:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.85)
  unreachable
argok233:
  %t903 = or i64 0, %a0
  %t904 = and i64 %t903, 7
  %t905 = icmp eq i64 %t904, 0
  br i1 %t905, label %fixfast234, label %fixslow235
fixfast234:
  %t906 = icmp slt i64 0, %a0
  %t907 = select i1 %t906, i64 257, i64 1
  br label %fixmerge236
fixslow235:
  %t908 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge236
fixmerge236:
  %t909 = phi i64 [ %t907, %fixfast234 ], [ %t908, %fixslow235 ]
  ret i64 %t909
}

define fastcc i64 @"scheme.base:code:negative?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t913 = icmp eq i64 %argc, 1
  br i1 %t913, label %argok238, label %arityerr237
arityerr237:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.87)
  unreachable
argok238:
  %t914 = or i64 %a0, 0
  %t915 = and i64 %t914, 7
  %t916 = icmp eq i64 %t915, 0
  br i1 %t916, label %fixfast239, label %fixslow240
fixfast239:
  %t917 = icmp slt i64 %a0, 0
  %t918 = select i1 %t917, i64 257, i64 1
  br label %fixmerge241
fixslow240:
  %t919 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge241
fixmerge241:
  %t920 = phi i64 [ %t918, %fixfast239 ], [ %t919, %fixslow240 ]
  ret i64 %t920
}

define fastcc i64 @"scheme.base:code:even?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t924 = icmp eq i64 %argc, 1
  br i1 %t924, label %argok243, label %arityerr242
arityerr242:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.89)
  unreachable
argok243:
  %t925 = call i64 @rt_remainder(i64 %a0, i64 16)
  %t926 = or i64 0, %t925
  %t927 = and i64 %t926, 7
  %t928 = icmp eq i64 %t927, 0
  br i1 %t928, label %fixfast244, label %fixslow245
fixfast244:
  %t929 = icmp eq i64 0, %t925
  %t930 = select i1 %t929, i64 257, i64 1
  br label %fixmerge246
fixslow245:
  %t931 = call i64 @rt_num_eq(i64 0, i64 %t925)
  br label %fixmerge246
fixmerge246:
  %t932 = phi i64 [ %t930, %fixfast244 ], [ %t931, %fixslow245 ]
  ret i64 %t932
}

define fastcc i64 @"scheme.base:code:odd?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t936 = icmp eq i64 %argc, 1
  br i1 %t936, label %argok248, label %arityerr247
arityerr247:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.91)
  unreachable
argok248:
  %t937 = call i64 @rt_remainder(i64 %a0, i64 16)
  %t938 = or i64 0, %t937
  %t939 = and i64 %t938, 7
  %t940 = icmp eq i64 %t939, 0
  br i1 %t940, label %fixfast249, label %fixslow250
fixfast249:
  %t941 = icmp eq i64 0, %t937
  %t942 = select i1 %t941, i64 257, i64 1
  br label %fixmerge251
fixslow250:
  %t943 = call i64 @rt_num_eq(i64 0, i64 %t937)
  br label %fixmerge251
fixmerge251:
  %t944 = phi i64 [ %t942, %fixfast249 ], [ %t943, %fixslow250 ]
  %t945 = icmp ne i64 %t944, 1
  br i1 %t945, label %then252, label %else253
then252:
  ret i64 1
else253:
  ret i64 257
}

define fastcc i64 @"scheme.base:code:abs"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t949 = icmp eq i64 %argc, 1
  br i1 %t949, label %argok255, label %arityerr254
arityerr254:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.93)
  unreachable
argok255:
  %t950 = or i64 %a0, 0
  %t951 = and i64 %t950, 7
  %t952 = icmp eq i64 %t951, 0
  br i1 %t952, label %fixfast256, label %fixslow257
fixfast256:
  %t953 = icmp slt i64 %a0, 0
  %t954 = select i1 %t953, i64 257, i64 1
  br label %fixmerge258
fixslow257:
  %t955 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge258
fixmerge258:
  %t956 = phi i64 [ %t954, %fixfast256 ], [ %t955, %fixslow257 ]
  %t957 = icmp ne i64 %t956, 1
  br i1 %t957, label %then259, label %else260
then259:
  %t958 = or i64 0, %a0
  %t959 = and i64 %t958, 7
  %t960 = icmp eq i64 %t959, 0
  br i1 %t960, label %fixfast261, label %fixslow262
fixfast261:
  %t961 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t962 = extractvalue {i64, i1} %t961, 0
  %t963 = extractvalue {i64, i1} %t961, 1
  br i1 %t963, label %fixslow262, label %fixmerge263
fixslow262:
  %t964 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge263
fixmerge263:
  %t965 = phi i64 [ %t962, %fixfast261 ], [ %t964, %fixslow262 ]
  ret i64 %t965
else260:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:square"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t969 = icmp eq i64 %argc, 1
  br i1 %t969, label %argok265, label %arityerr264
arityerr264:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.95)
  unreachable
argok265:
  %t970 = or i64 %a0, %a0
  %t971 = and i64 %t970, 7
  %t972 = icmp eq i64 %t971, 0
  br i1 %t972, label %fixfast266, label %fixslow267
fixfast266:
  %t973 = ashr i64 %a0, 3
  %t974 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t973, i64 %a0)
  %t975 = extractvalue {i64, i1} %t974, 0
  %t976 = extractvalue {i64, i1} %t974, 1
  br i1 %t976, label %fixslow267, label %fixmerge268
fixslow267:
  %t977 = call i64 @rt_mul(i64 %a0, i64 %a0)
  br label %fixmerge268
fixmerge268:
  %t978 = phi i64 [ %t975, %fixfast266 ], [ %t977, %fixslow267 ]
  ret i64 %t978
}

define fastcc i64 @"scheme.base:code:%gcd2"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t982 = icmp eq i64 %argc, 2
  br i1 %t982, label %argok270, label %arityerr269
arityerr269:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.97)
  unreachable
argok270:
  %t983 = or i64 %a1, 0
  %t984 = and i64 %t983, 7
  %t985 = icmp eq i64 %t984, 0
  br i1 %t985, label %fixfast271, label %fixslow272
fixfast271:
  %t986 = icmp eq i64 %a1, 0
  %t987 = select i1 %t986, i64 257, i64 1
  br label %fixmerge273
fixslow272:
  %t988 = call i64 @rt_num_eq(i64 %a1, i64 0)
  br label %fixmerge273
fixmerge273:
  %t989 = phi i64 [ %t987, %fixfast271 ], [ %t988, %fixslow272 ]
  %t990 = icmp ne i64 %t989, 1
  br i1 %t990, label %then274, label %else275
then274:
  ret i64 %a0
else275:
  %t991 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  %t992 = load i64, ptr @"scheme.base:%gcd2"
  call void @rt_check_callable(i64 %t992)
  %t993 = and i64 %t992, -8
  %t994 = inttoptr i64 %t993 to ptr
  %t995 = load i64, ptr %t994
  %t996 = inttoptr i64 %t995 to ptr
  %t997 = musttail call fastcc i64 %t996(i64 %t992, i64 2, i64 %a1, i64 %t991, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t997
}

define fastcc i64 @"scheme.base:code:%gcd-fold"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1001 = icmp eq i64 %argc, 2
  br i1 %t1001, label %argok277, label %arityerr276
arityerr276:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.99)
  unreachable
argok277:
  %t1002 = call i64 @rt_null_p(i64 %a0)
  %t1003 = icmp ne i64 %t1002, 1
  br i1 %t1003, label %then278, label %else279
then278:
  ret i64 %a1
else279:
  %t1004 = call i64 @rt_cdr(i64 %a0)
  %t1005 = call i64 @rt_car(i64 %a0)
  %t1006 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t1006)
  %t1007 = and i64 %t1006, -8
  %t1008 = inttoptr i64 %t1007 to ptr
  %t1009 = load i64, ptr %t1008
  %t1010 = inttoptr i64 %t1009 to ptr
  %t1011 = call fastcc i64%t1010(i64 %t1006, i64 1, i64 %t1005, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1012 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t1012)
  %t1013 = and i64 %t1012, -8
  %t1014 = inttoptr i64 %t1013 to ptr
  %t1015 = load i64, ptr %t1014
  %t1016 = inttoptr i64 %t1015 to ptr
  %t1017 = call fastcc i64%t1016(i64 %t1012, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1018 = load i64, ptr @"scheme.base:%gcd2"
  call void @rt_check_callable(i64 %t1018)
  %t1019 = and i64 %t1018, -8
  %t1020 = inttoptr i64 %t1019 to ptr
  %t1021 = load i64, ptr %t1020
  %t1022 = inttoptr i64 %t1021 to ptr
  %t1023 = call fastcc i64%t1022(i64 %t1018, i64 2, i64 %t1011, i64 %t1017, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1024 = load i64, ptr @"scheme.base:%gcd-fold"
  call void @rt_check_callable(i64 %t1024)
  %t1025 = and i64 %t1024, -8
  %t1026 = inttoptr i64 %t1025 to ptr
  %t1027 = load i64, ptr %t1026
  %t1028 = inttoptr i64 %t1027 to ptr
  %t1029 = musttail call fastcc i64 %t1028(i64 %t1024, i64 2, i64 %t1004, i64 %t1023, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1029
}

define fastcc i64 @"scheme.base:code:%lcm-fold"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1033 = icmp eq i64 %argc, 2
  br i1 %t1033, label %argok281, label %arityerr280
arityerr280:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.101)
  unreachable
argok281:
  %t1034 = call i64 @rt_null_p(i64 %a0)
  %t1035 = icmp ne i64 %t1034, 1
  br i1 %t1035, label %then282, label %else283
then282:
  ret i64 %a1
else283:
  %t1036 = call i64 @rt_car(i64 %a0)
  %t1037 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t1037)
  %t1038 = and i64 %t1037, -8
  %t1039 = inttoptr i64 %t1038 to ptr
  %t1040 = load i64, ptr %t1039
  %t1041 = inttoptr i64 %t1040 to ptr
  %t1042 = call fastcc i64%t1041(i64 %t1037, i64 1, i64 %t1036, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1043 = or i64 %t1042, 0
  %t1044 = and i64 %t1043, 7
  %t1045 = icmp eq i64 %t1044, 0
  br i1 %t1045, label %fixfast284, label %fixslow285
fixfast284:
  %t1046 = icmp eq i64 %t1042, 0
  %t1047 = select i1 %t1046, i64 257, i64 1
  br label %fixmerge286
fixslow285:
  %t1048 = call i64 @rt_num_eq(i64 %t1042, i64 0)
  br label %fixmerge286
fixmerge286:
  %t1049 = phi i64 [ %t1047, %fixfast284 ], [ %t1048, %fixslow285 ]
  %t1050 = icmp ne i64 %t1049, 1
  br i1 %t1050, label %then287, label %else288
then287:
  ret i64 0
else288:
  %t1051 = call i64 @rt_cdr(i64 %a0)
  %t1052 = or i64 %a1, %t1042
  %t1053 = and i64 %t1052, 7
  %t1054 = icmp eq i64 %t1053, 0
  br i1 %t1054, label %fixfast289, label %fixslow290
fixfast289:
  %t1055 = ashr i64 %a1, 3
  %t1056 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1055, i64 %t1042)
  %t1057 = extractvalue {i64, i1} %t1056, 0
  %t1058 = extractvalue {i64, i1} %t1056, 1
  br i1 %t1058, label %fixslow290, label %fixmerge291
fixslow290:
  %t1059 = call i64 @rt_mul(i64 %a1, i64 %t1042)
  br label %fixmerge291
fixmerge291:
  %t1060 = phi i64 [ %t1057, %fixfast289 ], [ %t1059, %fixslow290 ]
  %t1061 = load i64, ptr @"scheme.base:%gcd2"
  call void @rt_check_callable(i64 %t1061)
  %t1062 = and i64 %t1061, -8
  %t1063 = inttoptr i64 %t1062 to ptr
  %t1064 = load i64, ptr %t1063
  %t1065 = inttoptr i64 %t1064 to ptr
  %t1066 = call fastcc i64%t1065(i64 %t1061, i64 2, i64 %a1, i64 %t1042, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1067 = call i64 @rt_quotient(i64 %t1060, i64 %t1066)
  %t1068 = load i64, ptr @"scheme.base:%lcm-fold"
  call void @rt_check_callable(i64 %t1068)
  %t1069 = and i64 %t1068, -8
  %t1070 = inttoptr i64 %t1069 to ptr
  %t1071 = load i64, ptr %t1070
  %t1072 = inttoptr i64 %t1071 to ptr
  %t1073 = musttail call fastcc i64 %t1072(i64 %t1068, i64 2, i64 %t1051, i64 %t1067, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1073
}

define fastcc i64 @"scheme.base:code:gcd"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1077 = icmp sge i64 %argc, 0
  br i1 %t1077, label %argok293, label %arityerr292
arityerr292:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.103)
  unreachable
argok293:
  %t1078 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1078
  %t1079 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1079
  %t1080 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1080
  %t1081 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1081
  %t1082 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1082
  %t1083 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1083
  %t1084 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1084
  %t1085 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1085
  %t1086 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t1087 = load i64, ptr @"scheme.base:%gcd-fold"
  call void @rt_check_callable(i64 %t1087)
  %t1088 = and i64 %t1087, -8
  %t1089 = inttoptr i64 %t1088 to ptr
  %t1090 = load i64, ptr %t1089
  %t1091 = inttoptr i64 %t1090 to ptr
  %t1092 = musttail call fastcc i64 %t1091(i64 %t1087, i64 2, i64 %t1086, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1092
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cgcd"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1093 = load i64, ptr @"scheme.base:%gcd-fold"
  call void @rt_check_callable(i64 %t1093)
  %t1094 = and i64 %t1093, -8
  %t1095 = inttoptr i64 %t1094 to ptr
  %t1096 = load i64, ptr %t1095
  %t1097 = inttoptr i64 %t1096 to ptr
  %t1098 = musttail call fastcc i64 %t1097(i64 %t1093, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1098
}

define fastcc i64 @"scheme.base:code:lcm"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1102 = icmp sge i64 %argc, 0
  br i1 %t1102, label %argok295, label %arityerr294
arityerr294:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.105)
  unreachable
argok295:
  %t1103 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1103
  %t1104 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1104
  %t1105 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1105
  %t1106 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1106
  %t1107 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1107
  %t1108 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1108
  %t1109 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1109
  %t1110 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1110
  %t1111 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t1112 = load i64, ptr @"scheme.base:%lcm-fold"
  call void @rt_check_callable(i64 %t1112)
  %t1113 = and i64 %t1112, -8
  %t1114 = inttoptr i64 %t1113 to ptr
  %t1115 = load i64, ptr %t1114
  %t1116 = inttoptr i64 %t1115 to ptr
  %t1117 = musttail call fastcc i64 %t1116(i64 %t1112, i64 2, i64 %t1111, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1117
}

define fastcc i64 @"min-entry:$scheme.base$ccode$clcm"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1118 = load i64, ptr @"scheme.base:%lcm-fold"
  call void @rt_check_callable(i64 %t1118)
  %t1119 = and i64 %t1118, -8
  %t1120 = inttoptr i64 %t1119 to ptr
  %t1121 = load i64, ptr %t1120
  %t1122 = inttoptr i64 %t1121 to ptr
  %t1123 = musttail call fastcc i64 %t1122(i64 %t1118, i64 2, i64 2, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1123
}

define fastcc i64 @"scheme.base:code:%expt-exact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1127 = icmp eq i64 %argc, 3
  br i1 %t1127, label %argok297, label %arityerr296
arityerr296:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.107)
  unreachable
argok297:
  %t1128 = or i64 %a1, 0
  %t1129 = and i64 %t1128, 7
  %t1130 = icmp eq i64 %t1129, 0
  br i1 %t1130, label %fixfast298, label %fixslow299
fixfast298:
  %t1131 = icmp eq i64 %a1, 0
  %t1132 = select i1 %t1131, i64 257, i64 1
  br label %fixmerge300
fixslow299:
  %t1133 = call i64 @rt_num_eq(i64 %a1, i64 0)
  br label %fixmerge300
fixmerge300:
  %t1134 = phi i64 [ %t1132, %fixfast298 ], [ %t1133, %fixslow299 ]
  %t1135 = icmp ne i64 %t1134, 1
  br i1 %t1135, label %then301, label %else302
then301:
  ret i64 %a2
else302:
  %t1136 = load i64, ptr @"scheme.base:odd?"
  call void @rt_check_callable(i64 %t1136)
  %t1137 = and i64 %t1136, -8
  %t1138 = inttoptr i64 %t1137 to ptr
  %t1139 = load i64, ptr %t1138
  %t1140 = inttoptr i64 %t1139 to ptr
  %t1141 = call fastcc i64%t1140(i64 %t1136, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1142 = icmp ne i64 %t1141, 1
  br i1 %t1142, label %then303, label %else304
then303:
  %t1143 = or i64 %a2, %a0
  %t1144 = and i64 %t1143, 7
  %t1145 = icmp eq i64 %t1144, 0
  br i1 %t1145, label %fixfast306, label %fixslow307
fixfast306:
  %t1146 = ashr i64 %a2, 3
  %t1147 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1146, i64 %a0)
  %t1148 = extractvalue {i64, i1} %t1147, 0
  %t1149 = extractvalue {i64, i1} %t1147, 1
  br i1 %t1149, label %fixslow307, label %fixmerge308
fixslow307:
  %t1150 = call i64 @rt_mul(i64 %a2, i64 %a0)
  br label %fixmerge308
fixmerge308:
  %t1151 = phi i64 [ %t1148, %fixfast306 ], [ %t1150, %fixslow307 ]
  br label %merge305
else304:
  br label %merge305
merge305:
  %t1152 = phi i64 [ %t1151, %fixmerge308 ], [ %a2, %else304 ]
  %t1153 = call i64 @rt_quotient(i64 %a1, i64 16)
  %t1154 = or i64 %t1153, 0
  %t1155 = and i64 %t1154, 7
  %t1156 = icmp eq i64 %t1155, 0
  br i1 %t1156, label %fixfast309, label %fixslow310
fixfast309:
  %t1157 = icmp eq i64 %t1153, 0
  %t1158 = select i1 %t1157, i64 257, i64 1
  br label %fixmerge311
fixslow310:
  %t1159 = call i64 @rt_num_eq(i64 %t1153, i64 0)
  br label %fixmerge311
fixmerge311:
  %t1160 = phi i64 [ %t1158, %fixfast309 ], [ %t1159, %fixslow310 ]
  %t1161 = icmp ne i64 %t1160, 1
  br i1 %t1161, label %then312, label %else313
then312:
  ret i64 %t1152
else313:
  %t1162 = or i64 %a0, %a0
  %t1163 = and i64 %t1162, 7
  %t1164 = icmp eq i64 %t1163, 0
  br i1 %t1164, label %fixfast314, label %fixslow315
fixfast314:
  %t1165 = ashr i64 %a0, 3
  %t1166 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1165, i64 %a0)
  %t1167 = extractvalue {i64, i1} %t1166, 0
  %t1168 = extractvalue {i64, i1} %t1166, 1
  br i1 %t1168, label %fixslow315, label %fixmerge316
fixslow315:
  %t1169 = call i64 @rt_mul(i64 %a0, i64 %a0)
  br label %fixmerge316
fixmerge316:
  %t1170 = phi i64 [ %t1167, %fixfast314 ], [ %t1169, %fixslow315 ]
  %t1171 = load i64, ptr @"scheme.base:%expt-exact"
  call void @rt_check_callable(i64 %t1171)
  %t1172 = and i64 %t1171, -8
  %t1173 = inttoptr i64 %t1172 to ptr
  %t1174 = load i64, ptr %t1173
  %t1175 = inttoptr i64 %t1174 to ptr
  %t1176 = musttail call fastcc i64 %t1175(i64 %t1171, i64 3, i64 %t1170, i64 %t1153, i64 %t1152, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1176
}

define fastcc i64 @"scheme.base:code:expt"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1180 = icmp eq i64 %argc, 2
  br i1 %t1180, label %argok318, label %arityerr317
arityerr317:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.109)
  unreachable
argok318:
  %t1181 = call i64 @rt_exact_p(i64 %a1)
  %t1182 = icmp ne i64 %t1181, 1
  br i1 %t1182, label %then319, label %else320
then319:
  %t1183 = or i64 %a1, 0
  %t1184 = and i64 %t1183, 7
  %t1185 = icmp eq i64 %t1184, 0
  br i1 %t1185, label %fixfast321, label %fixslow322
fixfast321:
  %t1186 = icmp slt i64 %a1, 0
  %t1187 = select i1 %t1186, i64 257, i64 1
  br label %fixmerge323
fixslow322:
  %t1188 = call i64 @rt_lt(i64 %a1, i64 0)
  br label %fixmerge323
fixmerge323:
  %t1189 = phi i64 [ %t1187, %fixfast321 ], [ %t1188, %fixslow322 ]
  %t1190 = icmp ne i64 %t1189, 1
  br i1 %t1190, label %then324, label %else325
then324:
  %t1191 = call i64 @rt_pow(i64 %a0, i64 %a1)
  ret i64 %t1191
else325:
  %t1192 = call i64 @rt_exact_p(i64 %a0)
  %t1193 = icmp ne i64 %t1192, 1
  br i1 %t1193, label %then326, label %else327
then326:
  %t1194 = load i64, ptr @"scheme.base:%expt-exact"
  call void @rt_check_callable(i64 %t1194)
  %t1195 = and i64 %t1194, -8
  %t1196 = inttoptr i64 %t1195 to ptr
  %t1197 = load i64, ptr %t1196
  %t1198 = inttoptr i64 %t1197 to ptr
  %t1199 = musttail call fastcc i64 %t1198(i64 %t1194, i64 3, i64 %a0, i64 %a1, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1199
else327:
  %t1200 = ptrtoint ptr @.flo.110 to i64
  %t1201 = or i64 %t1200, 7
  %t1202 = load i64, ptr @"scheme.base:%expt-exact"
  call void @rt_check_callable(i64 %t1202)
  %t1203 = and i64 %t1202, -8
  %t1204 = inttoptr i64 %t1203 to ptr
  %t1205 = load i64, ptr %t1204
  %t1206 = inttoptr i64 %t1205 to ptr
  %t1207 = musttail call fastcc i64 %t1206(i64 %t1202, i64 3, i64 %a0, i64 %a1, i64 %t1201, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1207
else320:
  %t1208 = call i64 @rt_pow(i64 %a0, i64 %a1)
  ret i64 %t1208
}

define fastcc i64 @"scheme.base:code:%isqrt-loop"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1212 = icmp eq i64 %argc, 2
  br i1 %t1212, label %argok329, label %arityerr328
arityerr328:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.112)
  unreachable
argok329:
  %t1213 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  %t1214 = or i64 %a1, %t1213
  %t1215 = and i64 %t1214, 7
  %t1216 = icmp eq i64 %t1215, 0
  br i1 %t1216, label %fixfast330, label %fixslow331
fixfast330:
  %t1217 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t1213)
  %t1218 = extractvalue {i64, i1} %t1217, 0
  %t1219 = extractvalue {i64, i1} %t1217, 1
  br i1 %t1219, label %fixslow331, label %fixmerge332
fixslow331:
  %t1220 = call i64 @rt_add(i64 %a1, i64 %t1213)
  br label %fixmerge332
fixmerge332:
  %t1221 = phi i64 [ %t1218, %fixfast330 ], [ %t1220, %fixslow331 ]
  %t1222 = call i64 @rt_quotient(i64 %t1221, i64 16)
  %t1223 = or i64 %t1222, %a1
  %t1224 = and i64 %t1223, 7
  %t1225 = icmp eq i64 %t1224, 0
  br i1 %t1225, label %fixfast333, label %fixslow334
fixfast333:
  %t1226 = icmp slt i64 %t1222, %a1
  %t1227 = select i1 %t1226, i64 257, i64 1
  br label %fixmerge335
fixslow334:
  %t1228 = call i64 @rt_lt(i64 %t1222, i64 %a1)
  br label %fixmerge335
fixmerge335:
  %t1229 = phi i64 [ %t1227, %fixfast333 ], [ %t1228, %fixslow334 ]
  %t1230 = icmp ne i64 %t1229, 1
  br i1 %t1230, label %then336, label %else337
then336:
  %t1231 = load i64, ptr @"scheme.base:%isqrt-loop"
  call void @rt_check_callable(i64 %t1231)
  %t1232 = and i64 %t1231, -8
  %t1233 = inttoptr i64 %t1232 to ptr
  %t1234 = load i64, ptr %t1233
  %t1235 = inttoptr i64 %t1234 to ptr
  %t1236 = musttail call fastcc i64 %t1235(i64 %t1231, i64 2, i64 %a0, i64 %t1222, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1236
else337:
  ret i64 %a1
}

define fastcc i64 @"scheme.base:code:%isqrt"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1240 = icmp eq i64 %argc, 1
  br i1 %t1240, label %argok339, label %arityerr338
arityerr338:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.114)
  unreachable
argok339:
  %t1241 = or i64 %a0, 0
  %t1242 = and i64 %t1241, 7
  %t1243 = icmp eq i64 %t1242, 0
  br i1 %t1243, label %fixfast340, label %fixslow341
fixfast340:
  %t1244 = icmp eq i64 %a0, 0
  %t1245 = select i1 %t1244, i64 257, i64 1
  br label %fixmerge342
fixslow341:
  %t1246 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge342
fixmerge342:
  %t1247 = phi i64 [ %t1245, %fixfast340 ], [ %t1246, %fixslow341 ]
  %t1248 = icmp ne i64 %t1247, 1
  br i1 %t1248, label %then343, label %else344
then343:
  ret i64 0
else344:
  %t1249 = load i64, ptr @"scheme.base:%isqrt-loop"
  call void @rt_check_callable(i64 %t1249)
  %t1250 = and i64 %t1249, -8
  %t1251 = inttoptr i64 %t1250 to ptr
  %t1252 = load i64, ptr %t1251
  %t1253 = inttoptr i64 %t1252 to ptr
  %t1254 = musttail call fastcc i64 %t1253(i64 %t1249, i64 2, i64 %a0, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1254
}

define fastcc i64 @"scheme.base:code:exact-integer-sqrt"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1258 = icmp eq i64 %argc, 1
  br i1 %t1258, label %argok346, label %arityerr345
arityerr345:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.116)
  unreachable
argok346:
  %t1259 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t1259)
  %t1260 = and i64 %t1259, -8
  %t1261 = inttoptr i64 %t1260 to ptr
  %t1262 = load i64, ptr %t1261
  %t1263 = inttoptr i64 %t1262 to ptr
  %t1264 = call fastcc i64%t1263(i64 %t1259, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1265 = icmp ne i64 %t1264, 1
  br i1 %t1265, label %then347, label %else348
then347:
  %t1266 = or i64 0, %a0
  %t1267 = and i64 %t1266, 7
  %t1268 = icmp eq i64 %t1267, 0
  br i1 %t1268, label %fixfast350, label %fixslow351
fixfast350:
  %t1269 = icmp slt i64 0, %a0
  %t1270 = select i1 %t1269, i64 257, i64 1
  br label %fixmerge352
fixslow351:
  %t1271 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge352
fixmerge352:
  %t1272 = phi i64 [ %t1270, %fixfast350 ], [ %t1271, %fixslow351 ]
  %t1273 = icmp ne i64 %t1272, 1
  br i1 %t1273, label %then353, label %else354
then353:
  br label %merge355
else354:
  %t1274 = or i64 %a0, 0
  %t1275 = and i64 %t1274, 7
  %t1276 = icmp eq i64 %t1275, 0
  br i1 %t1276, label %fixfast356, label %fixslow357
fixfast356:
  %t1277 = icmp eq i64 %a0, 0
  %t1278 = select i1 %t1277, i64 257, i64 1
  br label %fixmerge358
fixslow357:
  %t1279 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge358
fixmerge358:
  %t1280 = phi i64 [ %t1278, %fixfast356 ], [ %t1279, %fixslow357 ]
  br label %merge355
merge355:
  %t1281 = phi i64 [ 257, %then353 ], [ %t1280, %fixmerge358 ]
  br label %merge349
else348:
  br label %merge349
merge349:
  %t1282 = phi i64 [ %t1281, %merge355 ], [ 1, %else348 ]
  %t1283 = icmp ne i64 %t1282, 1
  br i1 %t1283, label %then359, label %else360
then359:
  %t1284 = load i64, ptr @"scheme.base:%isqrt"
  call void @rt_check_callable(i64 %t1284)
  %t1285 = and i64 %t1284, -8
  %t1286 = inttoptr i64 %t1285 to ptr
  %t1287 = load i64, ptr %t1286
  %t1288 = inttoptr i64 %t1287 to ptr
  %t1289 = call fastcc i64%t1288(i64 %t1284, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1290 = or i64 %t1289, %t1289
  %t1291 = and i64 %t1290, 7
  %t1292 = icmp eq i64 %t1291, 0
  br i1 %t1292, label %fixfast361, label %fixslow362
fixfast361:
  %t1293 = ashr i64 %t1289, 3
  %t1294 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1293, i64 %t1289)
  %t1295 = extractvalue {i64, i1} %t1294, 0
  %t1296 = extractvalue {i64, i1} %t1294, 1
  br i1 %t1296, label %fixslow362, label %fixmerge363
fixslow362:
  %t1297 = call i64 @rt_mul(i64 %t1289, i64 %t1289)
  br label %fixmerge363
fixmerge363:
  %t1298 = phi i64 [ %t1295, %fixfast361 ], [ %t1297, %fixslow362 ]
  %t1299 = or i64 %a0, %t1298
  %t1300 = and i64 %t1299, 7
  %t1301 = icmp eq i64 %t1300, 0
  br i1 %t1301, label %fixfast364, label %fixslow365
fixfast364:
  %t1302 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t1298)
  %t1303 = extractvalue {i64, i1} %t1302, 0
  %t1304 = extractvalue {i64, i1} %t1302, 1
  br i1 %t1304, label %fixslow365, label %fixmerge366
fixslow365:
  %t1305 = call i64 @rt_sub(i64 %a0, i64 %t1298)
  br label %fixmerge366
fixmerge366:
  %t1306 = phi i64 [ %t1303, %fixfast364 ], [ %t1305, %fixslow365 ]
  %t1307 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t1307)
  %t1308 = and i64 %t1307, -8
  %t1309 = inttoptr i64 %t1308 to ptr
  %t1310 = load i64, ptr %t1309
  %t1311 = inttoptr i64 %t1310 to ptr
  %t1312 = musttail call fastcc i64 %t1311(i64 %t1307, i64 2, i64 %t1289, i64 %t1306, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1312
else360:
  %t1313 = call i64 @rt_make_string(ptr @.str.lit.117, i64 52)
  %t1314 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1314)
  %t1315 = and i64 %t1314, -8
  %t1316 = inttoptr i64 %t1315 to ptr
  %t1317 = load i64, ptr %t1316
  %t1318 = inttoptr i64 %t1317 to ptr
  %t1319 = musttail call fastcc i64 %t1318(i64 %t1314, i64 2, i64 %t1313, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1319
}

define fastcc i64 @"scheme.base:code:floor"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1323 = icmp eq i64 %argc, 1
  br i1 %t1323, label %argok368, label %arityerr367
arityerr367:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.119)
  unreachable
argok368:
  %t1324 = call i64 @rt_exact_p(i64 %a0)
  %t1325 = icmp ne i64 %t1324, 1
  br i1 %t1325, label %then369, label %else370
then369:
  ret i64 %a0
else370:
  %t1326 = call i64 @rt_flo_floor(i64 %a0)
  ret i64 %t1326
}

define fastcc i64 @"scheme.base:code:ceiling"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1330 = icmp eq i64 %argc, 1
  br i1 %t1330, label %argok372, label %arityerr371
arityerr371:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.121)
  unreachable
argok372:
  %t1331 = call i64 @rt_exact_p(i64 %a0)
  %t1332 = icmp ne i64 %t1331, 1
  br i1 %t1332, label %then373, label %else374
then373:
  ret i64 %a0
else374:
  %t1333 = call i64 @rt_flo_ceiling(i64 %a0)
  ret i64 %t1333
}

define fastcc i64 @"scheme.base:code:truncate"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1337 = icmp eq i64 %argc, 1
  br i1 %t1337, label %argok376, label %arityerr375
arityerr375:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.123)
  unreachable
argok376:
  %t1338 = call i64 @rt_exact_p(i64 %a0)
  %t1339 = icmp ne i64 %t1338, 1
  br i1 %t1339, label %then377, label %else378
then377:
  ret i64 %a0
else378:
  %t1340 = call i64 @rt_flo_truncate(i64 %a0)
  ret i64 %t1340
}

define fastcc i64 @"scheme.base:code:round"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1344 = icmp eq i64 %argc, 1
  br i1 %t1344, label %argok380, label %arityerr379
arityerr379:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.125)
  unreachable
argok380:
  %t1345 = call i64 @rt_exact_p(i64 %a0)
  %t1346 = icmp ne i64 %t1345, 1
  br i1 %t1346, label %then381, label %else382
then381:
  ret i64 %a0
else382:
  %t1347 = call i64 @rt_flo_round(i64 %a0)
  ret i64 %t1347
}

define fastcc i64 @"scheme.base:code:truncate-quotient"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1351 = icmp eq i64 %argc, 2
  br i1 %t1351, label %argok384, label %arityerr383
arityerr383:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.127)
  unreachable
argok384:
  %t1352 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  ret i64 %t1352
}

define fastcc i64 @"scheme.base:code:truncate-remainder"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1356 = icmp eq i64 %argc, 2
  br i1 %t1356, label %argok386, label %arityerr385
arityerr385:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.129)
  unreachable
argok386:
  %t1357 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  ret i64 %t1357
}

define fastcc i64 @"scheme.base:code:floor-remainder"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1361 = icmp eq i64 %argc, 2
  br i1 %t1361, label %argok388, label %arityerr387
arityerr387:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.131)
  unreachable
argok388:
  %t1362 = call i64 @rt_modulo(i64 %a0, i64 %a1)
  ret i64 %t1362
}

define fastcc i64 @"scheme.base:code:floor-quotient"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1366 = icmp eq i64 %argc, 2
  br i1 %t1366, label %argok390, label %arityerr389
arityerr389:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.133)
  unreachable
argok390:
  %t1367 = call i64 @rt_modulo(i64 %a0, i64 %a1)
  %t1368 = or i64 %a0, %t1367
  %t1369 = and i64 %t1368, 7
  %t1370 = icmp eq i64 %t1369, 0
  br i1 %t1370, label %fixfast391, label %fixslow392
fixfast391:
  %t1371 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t1367)
  %t1372 = extractvalue {i64, i1} %t1371, 0
  %t1373 = extractvalue {i64, i1} %t1371, 1
  br i1 %t1373, label %fixslow392, label %fixmerge393
fixslow392:
  %t1374 = call i64 @rt_sub(i64 %a0, i64 %t1367)
  br label %fixmerge393
fixmerge393:
  %t1375 = phi i64 [ %t1372, %fixfast391 ], [ %t1374, %fixslow392 ]
  %t1376 = call i64 @rt_quotient(i64 %t1375, i64 %a1)
  ret i64 %t1376
}

define fastcc i64 @"scheme.base:code:truncate/"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1380 = icmp eq i64 %argc, 2
  br i1 %t1380, label %argok395, label %arityerr394
arityerr394:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.135)
  unreachable
argok395:
  %t1381 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  %t1382 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  %t1383 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t1383)
  %t1384 = and i64 %t1383, -8
  %t1385 = inttoptr i64 %t1384 to ptr
  %t1386 = load i64, ptr %t1385
  %t1387 = inttoptr i64 %t1386 to ptr
  %t1388 = musttail call fastcc i64 %t1387(i64 %t1383, i64 2, i64 %t1381, i64 %t1382, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1388
}

define fastcc i64 @"scheme.base:code:floor/"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1392 = icmp eq i64 %argc, 2
  br i1 %t1392, label %argok397, label %arityerr396
arityerr396:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.137)
  unreachable
argok397:
  %t1393 = load i64, ptr @"scheme.base:floor-quotient"
  call void @rt_check_callable(i64 %t1393)
  %t1394 = and i64 %t1393, -8
  %t1395 = inttoptr i64 %t1394 to ptr
  %t1396 = load i64, ptr %t1395
  %t1397 = inttoptr i64 %t1396 to ptr
  %t1398 = call fastcc i64%t1397(i64 %t1393, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1399 = call i64 @rt_modulo(i64 %a0, i64 %a1)
  %t1400 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t1400)
  %t1401 = and i64 %t1400, -8
  %t1402 = inttoptr i64 %t1401 to ptr
  %t1403 = load i64, ptr %t1402
  %t1404 = inttoptr i64 %t1403 to ptr
  %t1405 = musttail call fastcc i64 %t1404(i64 %t1400, i64 2, i64 %t1398, i64 %t1399, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1405
}

define fastcc i64 @"scheme.base:code:numerator"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1409 = icmp eq i64 %argc, 1
  br i1 %t1409, label %argok399, label %arityerr398
arityerr398:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.139)
  unreachable
argok399:
  %t1410 = call i64 @rt_integer_p(i64 %a0)
  %t1411 = icmp ne i64 %t1410, 1
  br i1 %t1411, label %then400, label %else401
then400:
  ret i64 %a0
else401:
  %t1412 = call i64 @rt_make_string(ptr @.str.lit.140, i64 25)
  %t1413 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1413)
  %t1414 = and i64 %t1413, -8
  %t1415 = inttoptr i64 %t1414 to ptr
  %t1416 = load i64, ptr %t1415
  %t1417 = inttoptr i64 %t1416 to ptr
  %t1418 = musttail call fastcc i64 %t1417(i64 %t1413, i64 2, i64 %t1412, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1418
}

define fastcc i64 @"scheme.base:code:denominator"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1422 = icmp eq i64 %argc, 1
  br i1 %t1422, label %argok403, label %arityerr402
arityerr402:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.142)
  unreachable
argok403:
  %t1423 = call i64 @rt_integer_p(i64 %a0)
  %t1424 = icmp ne i64 %t1423, 1
  br i1 %t1424, label %then404, label %else405
then404:
  %t1425 = call i64 @rt_exact_p(i64 %a0)
  %t1426 = icmp ne i64 %t1425, 1
  br i1 %t1426, label %then406, label %else407
then406:
  ret i64 8
else407:
  %t1427 = ptrtoint ptr @.flo.110 to i64
  %t1428 = or i64 %t1427, 7
  ret i64 %t1428
else405:
  %t1429 = call i64 @rt_make_string(ptr @.str.lit.143, i64 27)
  %t1430 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1430)
  %t1431 = and i64 %t1430, -8
  %t1432 = inttoptr i64 %t1431 to ptr
  %t1433 = load i64, ptr %t1432
  %t1434 = inttoptr i64 %t1433 to ptr
  %t1435 = musttail call fastcc i64 %t1434(i64 %t1430, i64 2, i64 %t1429, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1435
}

define fastcc i64 @"scheme.base:code:inexact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1439 = icmp eq i64 %argc, 1
  br i1 %t1439, label %argok409, label %arityerr408
arityerr408:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.145)
  unreachable
argok409:
  %t1440 = call i64 @rt_exact_to_inexact(i64 %a0)
  ret i64 %t1440
}

define fastcc i64 @"scheme.base:code:exact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1444 = icmp eq i64 %argc, 1
  br i1 %t1444, label %argok411, label %arityerr410
arityerr410:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.147)
  unreachable
argok411:
  %t1445 = call i64 @rt_inexact_to_exact(i64 %a0)
  ret i64 %t1445
}

define fastcc i64 @"scheme.base:code:string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1449 = icmp sge i64 %argc, 0
  br i1 %t1449, label %argok413, label %arityerr412
arityerr412:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.149)
  unreachable
argok413:
  %t1450 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1450
  %t1451 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1451
  %t1452 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1452
  %t1453 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1453
  %t1454 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1454
  %t1455 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1455
  %t1456 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1456
  %t1457 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1457
  %t1458 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t1459 = call i64 @rt_list_to_string(i64 %t1458)
  ret i64 %t1459
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1460 = call i64 @rt_list_to_string(i64 2)
  ret i64 %t1460
}

define fastcc i64 @"scheme.base:code:%str-concat"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1464 = icmp eq i64 %argc, 1
  br i1 %t1464, label %argok415, label %arityerr414
arityerr414:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.151)
  unreachable
argok415:
  %t1465 = call i64 @rt_null_p(i64 %a0)
  %t1466 = icmp ne i64 %t1465, 1
  br i1 %t1466, label %then416, label %else417
then416:
  %t1467 = call i64 @rt_make_string(ptr @.str.lit.152, i64 0)
  ret i64 %t1467
else417:
  %t1468 = call i64 @rt_car(i64 %a0)
  %t1469 = call i64 @rt_cdr(i64 %a0)
  %t1470 = load i64, ptr @"scheme.base:%str-concat"
  call void @rt_check_callable(i64 %t1470)
  %t1471 = and i64 %t1470, -8
  %t1472 = inttoptr i64 %t1471 to ptr
  %t1473 = load i64, ptr %t1472
  %t1474 = inttoptr i64 %t1473 to ptr
  %t1475 = call fastcc i64%t1474(i64 %t1470, i64 1, i64 %t1469, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1476 = call i64 @rt_string_append(i64 %t1468, i64 %t1475)
  ret i64 %t1476
}

define fastcc i64 @"scheme.base:code:chr-cmp"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1480 = icmp eq i64 %argc, 4
  br i1 %t1480, label %argok419, label %arityerr418
arityerr418:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.154)
  unreachable
argok419:
  %t1481 = call i64 @rt_char_to_integer(i64 %a1)
  %t1482 = call i64 @rt_char_to_integer(i64 %a2)
  call void @rt_check_callable(i64 %a0)
  %t1483 = and i64 %a0, -8
  %t1484 = inttoptr i64 %t1483 to ptr
  %t1485 = load i64, ptr %t1484
  %t1486 = inttoptr i64 %t1485 to ptr
  %t1487 = call fastcc i64%t1486(i64 %a0, i64 2, i64 %t1481, i64 %t1482, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1488 = icmp ne i64 %t1487, 1
  br i1 %t1488, label %then420, label %else421
then420:
  %t1489 = call i64 @rt_null_p(i64 %a3)
  %t1490 = icmp ne i64 %t1489, 1
  br i1 %t1490, label %then422, label %else423
then422:
  ret i64 257
else423:
  %t1491 = call i64 @rt_car(i64 %a3)
  %t1492 = call i64 @rt_cdr(i64 %a3)
  %t1493 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1493)
  %t1494 = and i64 %t1493, -8
  %t1495 = inttoptr i64 %t1494 to ptr
  %t1496 = load i64, ptr %t1495
  %t1497 = inttoptr i64 %t1496 to ptr
  %t1498 = musttail call fastcc i64 %t1497(i64 %t1493, i64 4, i64 %a0, i64 %a2, i64 %t1491, i64 %t1492, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1498
else421:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_535"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1502 = icmp eq i64 %argc, 2
  br i1 %t1502, label %argok425, label %arityerr424
arityerr424:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok425:
  %t1503 = or i64 %a0, %a1
  %t1504 = and i64 %t1503, 7
  %t1505 = icmp eq i64 %t1504, 0
  br i1 %t1505, label %fixfast426, label %fixslow427
fixfast426:
  %t1506 = icmp eq i64 %a0, %a1
  %t1507 = select i1 %t1506, i64 257, i64 1
  br label %fixmerge428
fixslow427:
  %t1508 = call i64 @rt_num_eq(i64 %a0, i64 %a1)
  br label %fixmerge428
fixmerge428:
  %t1509 = phi i64 [ %t1507, %fixfast426 ], [ %t1508, %fixslow427 ]
  ret i64 %t1509
}

define fastcc i64 @"scheme.base:code:char=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1510 = icmp sge i64 %argc, 2
  br i1 %t1510, label %argok430, label %arityerr429
arityerr429:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.156)
  unreachable
argok430:
  %t1511 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1511
  %t1512 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1512
  %t1513 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1513
  %t1514 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1514
  %t1515 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1515
  %t1516 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1516
  %t1517 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1517
  %t1518 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1518
  %t1519 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t1520 = ptrtoint ptr @"clo.scheme.base:code_535" to i64
  %t1521 = or i64 %t1520, 4
  %t1522 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1522)
  %t1523 = and i64 %t1522, -8
  %t1524 = inttoptr i64 %t1523 to ptr
  %t1525 = load i64, ptr %t1524
  %t1526 = inttoptr i64 %t1525 to ptr
  %t1527 = musttail call fastcc i64 %t1526(i64 %t1522, i64 4, i64 %t1521, i64 %a0, i64 %a1, i64 %t1519, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1527
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1528 = ptrtoint ptr @"clo.scheme.base:code_535" to i64
  %t1529 = or i64 %t1528, 4
  %t1530 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1530)
  %t1531 = and i64 %t1530, -8
  %t1532 = inttoptr i64 %t1531 to ptr
  %t1533 = load i64, ptr %t1532
  %t1534 = inttoptr i64 %t1533 to ptr
  %t1535 = musttail call fastcc i64 %t1534(i64 %t1530, i64 4, i64 %t1529, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1535
}

define fastcc i64 @"scheme.base:code_545"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1539 = icmp eq i64 %argc, 2
  br i1 %t1539, label %argok432, label %arityerr431
arityerr431:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok432:
  %t1540 = or i64 %a0, %a1
  %t1541 = and i64 %t1540, 7
  %t1542 = icmp eq i64 %t1541, 0
  br i1 %t1542, label %fixfast433, label %fixslow434
fixfast433:
  %t1543 = icmp slt i64 %a0, %a1
  %t1544 = select i1 %t1543, i64 257, i64 1
  br label %fixmerge435
fixslow434:
  %t1545 = call i64 @rt_lt(i64 %a0, i64 %a1)
  br label %fixmerge435
fixmerge435:
  %t1546 = phi i64 [ %t1544, %fixfast433 ], [ %t1545, %fixslow434 ]
  ret i64 %t1546
}

define fastcc i64 @"scheme.base:code:char<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1547 = icmp sge i64 %argc, 2
  br i1 %t1547, label %argok437, label %arityerr436
arityerr436:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.158)
  unreachable
argok437:
  %t1548 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1548
  %t1549 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1549
  %t1550 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1550
  %t1551 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1551
  %t1552 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1552
  %t1553 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1553
  %t1554 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1554
  %t1555 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1555
  %t1556 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t1557 = ptrtoint ptr @"clo.scheme.base:code_545" to i64
  %t1558 = or i64 %t1557, 4
  %t1559 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1559)
  %t1560 = and i64 %t1559, -8
  %t1561 = inttoptr i64 %t1560 to ptr
  %t1562 = load i64, ptr %t1561
  %t1563 = inttoptr i64 %t1562 to ptr
  %t1564 = musttail call fastcc i64 %t1563(i64 %t1559, i64 4, i64 %t1558, i64 %a0, i64 %a1, i64 %t1556, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1564
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1565 = ptrtoint ptr @"clo.scheme.base:code_545" to i64
  %t1566 = or i64 %t1565, 4
  %t1567 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1567)
  %t1568 = and i64 %t1567, -8
  %t1569 = inttoptr i64 %t1568 to ptr
  %t1570 = load i64, ptr %t1569
  %t1571 = inttoptr i64 %t1570 to ptr
  %t1572 = musttail call fastcc i64 %t1571(i64 %t1567, i64 4, i64 %t1566, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1572
}

define fastcc i64 @"scheme.base:code_555"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1576 = icmp eq i64 %argc, 2
  br i1 %t1576, label %argok439, label %arityerr438
arityerr438:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok439:
  %t1577 = or i64 %a1, %a0
  %t1578 = and i64 %t1577, 7
  %t1579 = icmp eq i64 %t1578, 0
  br i1 %t1579, label %fixfast440, label %fixslow441
fixfast440:
  %t1580 = icmp slt i64 %a1, %a0
  %t1581 = select i1 %t1580, i64 257, i64 1
  br label %fixmerge442
fixslow441:
  %t1582 = call i64 @rt_lt(i64 %a1, i64 %a0)
  br label %fixmerge442
fixmerge442:
  %t1583 = phi i64 [ %t1581, %fixfast440 ], [ %t1582, %fixslow441 ]
  ret i64 %t1583
}

define fastcc i64 @"scheme.base:code:char>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1584 = icmp sge i64 %argc, 2
  br i1 %t1584, label %argok444, label %arityerr443
arityerr443:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.160)
  unreachable
argok444:
  %t1585 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1585
  %t1586 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1586
  %t1587 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1587
  %t1588 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1588
  %t1589 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1589
  %t1590 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1590
  %t1591 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1591
  %t1592 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1592
  %t1593 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t1594 = ptrtoint ptr @"clo.scheme.base:code_555" to i64
  %t1595 = or i64 %t1594, 4
  %t1596 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1596)
  %t1597 = and i64 %t1596, -8
  %t1598 = inttoptr i64 %t1597 to ptr
  %t1599 = load i64, ptr %t1598
  %t1600 = inttoptr i64 %t1599 to ptr
  %t1601 = musttail call fastcc i64 %t1600(i64 %t1596, i64 4, i64 %t1595, i64 %a0, i64 %a1, i64 %t1593, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1601
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1602 = ptrtoint ptr @"clo.scheme.base:code_555" to i64
  %t1603 = or i64 %t1602, 4
  %t1604 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1604)
  %t1605 = and i64 %t1604, -8
  %t1606 = inttoptr i64 %t1605 to ptr
  %t1607 = load i64, ptr %t1606
  %t1608 = inttoptr i64 %t1607 to ptr
  %t1609 = musttail call fastcc i64 %t1608(i64 %t1604, i64 4, i64 %t1603, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1609
}

define fastcc i64 @"scheme.base:code_565"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1613 = icmp eq i64 %argc, 2
  br i1 %t1613, label %argok446, label %arityerr445
arityerr445:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok446:
  %t1614 = or i64 %a0, %a1
  %t1615 = and i64 %t1614, 7
  %t1616 = icmp eq i64 %t1615, 0
  br i1 %t1616, label %fixfast447, label %fixslow448
fixfast447:
  %t1617 = icmp slt i64 %a0, %a1
  %t1618 = select i1 %t1617, i64 257, i64 1
  br label %fixmerge449
fixslow448:
  %t1619 = call i64 @rt_lt(i64 %a0, i64 %a1)
  br label %fixmerge449
fixmerge449:
  %t1620 = phi i64 [ %t1618, %fixfast447 ], [ %t1619, %fixslow448 ]
  %t1621 = icmp ne i64 %t1620, 1
  br i1 %t1621, label %then450, label %else451
then450:
  ret i64 257
else451:
  %t1622 = or i64 %a0, %a1
  %t1623 = and i64 %t1622, 7
  %t1624 = icmp eq i64 %t1623, 0
  br i1 %t1624, label %fixfast452, label %fixslow453
fixfast452:
  %t1625 = icmp eq i64 %a0, %a1
  %t1626 = select i1 %t1625, i64 257, i64 1
  br label %fixmerge454
fixslow453:
  %t1627 = call i64 @rt_num_eq(i64 %a0, i64 %a1)
  br label %fixmerge454
fixmerge454:
  %t1628 = phi i64 [ %t1626, %fixfast452 ], [ %t1627, %fixslow453 ]
  ret i64 %t1628
}

define fastcc i64 @"scheme.base:code:char<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1629 = icmp sge i64 %argc, 2
  br i1 %t1629, label %argok456, label %arityerr455
arityerr455:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.162)
  unreachable
argok456:
  %t1630 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1630
  %t1631 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1631
  %t1632 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1632
  %t1633 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1633
  %t1634 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1634
  %t1635 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1635
  %t1636 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1636
  %t1637 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1637
  %t1638 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t1639 = ptrtoint ptr @"clo.scheme.base:code_565" to i64
  %t1640 = or i64 %t1639, 4
  %t1641 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1641)
  %t1642 = and i64 %t1641, -8
  %t1643 = inttoptr i64 %t1642 to ptr
  %t1644 = load i64, ptr %t1643
  %t1645 = inttoptr i64 %t1644 to ptr
  %t1646 = musttail call fastcc i64 %t1645(i64 %t1641, i64 4, i64 %t1640, i64 %a0, i64 %a1, i64 %t1638, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1646
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1647 = ptrtoint ptr @"clo.scheme.base:code_565" to i64
  %t1648 = or i64 %t1647, 4
  %t1649 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1649)
  %t1650 = and i64 %t1649, -8
  %t1651 = inttoptr i64 %t1650 to ptr
  %t1652 = load i64, ptr %t1651
  %t1653 = inttoptr i64 %t1652 to ptr
  %t1654 = musttail call fastcc i64 %t1653(i64 %t1649, i64 4, i64 %t1648, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1654
}

define fastcc i64 @"scheme.base:code_575"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1658 = icmp eq i64 %argc, 2
  br i1 %t1658, label %argok458, label %arityerr457
arityerr457:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok458:
  %t1659 = or i64 %a1, %a0
  %t1660 = and i64 %t1659, 7
  %t1661 = icmp eq i64 %t1660, 0
  br i1 %t1661, label %fixfast459, label %fixslow460
fixfast459:
  %t1662 = icmp slt i64 %a1, %a0
  %t1663 = select i1 %t1662, i64 257, i64 1
  br label %fixmerge461
fixslow460:
  %t1664 = call i64 @rt_lt(i64 %a1, i64 %a0)
  br label %fixmerge461
fixmerge461:
  %t1665 = phi i64 [ %t1663, %fixfast459 ], [ %t1664, %fixslow460 ]
  %t1666 = icmp ne i64 %t1665, 1
  br i1 %t1666, label %then462, label %else463
then462:
  ret i64 257
else463:
  %t1667 = or i64 %a0, %a1
  %t1668 = and i64 %t1667, 7
  %t1669 = icmp eq i64 %t1668, 0
  br i1 %t1669, label %fixfast464, label %fixslow465
fixfast464:
  %t1670 = icmp eq i64 %a0, %a1
  %t1671 = select i1 %t1670, i64 257, i64 1
  br label %fixmerge466
fixslow465:
  %t1672 = call i64 @rt_num_eq(i64 %a0, i64 %a1)
  br label %fixmerge466
fixmerge466:
  %t1673 = phi i64 [ %t1671, %fixfast464 ], [ %t1672, %fixslow465 ]
  ret i64 %t1673
}

define fastcc i64 @"scheme.base:code:char>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1674 = icmp sge i64 %argc, 2
  br i1 %t1674, label %argok468, label %arityerr467
arityerr467:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.164)
  unreachable
argok468:
  %t1675 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1675
  %t1676 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1676
  %t1677 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1677
  %t1678 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1678
  %t1679 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1679
  %t1680 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1680
  %t1681 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1681
  %t1682 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1682
  %t1683 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t1684 = ptrtoint ptr @"clo.scheme.base:code_575" to i64
  %t1685 = or i64 %t1684, 4
  %t1686 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1686)
  %t1687 = and i64 %t1686, -8
  %t1688 = inttoptr i64 %t1687 to ptr
  %t1689 = load i64, ptr %t1688
  %t1690 = inttoptr i64 %t1689 to ptr
  %t1691 = musttail call fastcc i64 %t1690(i64 %t1686, i64 4, i64 %t1685, i64 %a0, i64 %a1, i64 %t1683, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1691
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1692 = ptrtoint ptr @"clo.scheme.base:code_575" to i64
  %t1693 = or i64 %t1692, 4
  %t1694 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1694)
  %t1695 = and i64 %t1694, -8
  %t1696 = inttoptr i64 %t1695 to ptr
  %t1697 = load i64, ptr %t1696
  %t1698 = inttoptr i64 %t1697 to ptr
  %t1699 = musttail call fastcc i64 %t1698(i64 %t1694, i64 4, i64 %t1693, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1699
}

define fastcc i64 @"scheme.base:code_588"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1703 = icmp eq i64 %argc, 2
  br i1 %t1703, label %argok470, label %arityerr469
arityerr469:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.166)
  unreachable
argok470:
  %t1704 = and i64 %self, -8
  %t1705 = inttoptr i64 %t1704 to ptr
  %t1706 = getelementptr i64, ptr %t1705, i64 1
  %t1707 = load i64, ptr %t1706
  %t1708 = or i64 %a0, %t1707
  %t1709 = and i64 %t1708, 7
  %t1710 = icmp eq i64 %t1709, 0
  br i1 %t1710, label %fixfast471, label %fixslow472
fixfast471:
  %t1711 = icmp slt i64 %a0, %t1707
  %t1712 = select i1 %t1711, i64 257, i64 1
  br label %fixmerge473
fixslow472:
  %t1713 = call i64 @rt_lt(i64 %a0, i64 %t1707)
  br label %fixmerge473
fixmerge473:
  %t1714 = phi i64 [ %t1712, %fixfast471 ], [ %t1713, %fixslow472 ]
  %t1715 = icmp ne i64 %t1714, 1
  br i1 %t1715, label %then474, label %else475
then474:
  ret i64 %a1
else475:
  %t1716 = or i64 %a0, 8
  %t1717 = and i64 %t1716, 7
  %t1718 = icmp eq i64 %t1717, 0
  br i1 %t1718, label %fixfast476, label %fixslow477
fixfast476:
  %t1719 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t1720 = extractvalue {i64, i1} %t1719, 0
  %t1721 = extractvalue {i64, i1} %t1719, 1
  br i1 %t1721, label %fixslow477, label %fixmerge478
fixslow477:
  %t1722 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge478
fixmerge478:
  %t1723 = phi i64 [ %t1720, %fixfast476 ], [ %t1722, %fixslow477 ]
  %t1724 = and i64 %self, -8
  %t1725 = inttoptr i64 %t1724 to ptr
  %t1726 = getelementptr i64, ptr %t1725, i64 3
  %t1727 = load i64, ptr %t1726
  %t1728 = call i64 @rt_string_ref(i64 %t1727, i64 %a0)
  %t1729 = call i64 @rt_cons(i64 %t1728, i64 %a1)
  %t1730 = musttail call fastcc i64 @"scheme.base:code_588"(i64 %self, i64 2, i64 %t1723, i64 %t1729, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1730
}

define fastcc i64 @"scheme.base:code:string->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1731 = icmp sge i64 %argc, 1
  br i1 %t1731, label %argok480, label %arityerr479
arityerr479:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.168)
  unreachable
argok480:
  %t1732 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1732
  %t1733 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1733
  %t1734 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1734
  %t1735 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1735
  %t1736 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1736
  %t1737 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1737
  %t1738 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1738
  %t1739 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1739
  %t1740 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t1741 = call i64 @rt_string_length(i64 %a0)
  %t1742 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t1742)
  %t1743 = and i64 %t1742, -8
  %t1744 = inttoptr i64 %t1743 to ptr
  %t1745 = load i64, ptr %t1744
  %t1746 = inttoptr i64 %t1745 to ptr
  %t1747 = call fastcc i64%t1746(i64 %t1742, i64 1, i64 %t1740, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1748 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t1748)
  %t1749 = and i64 %t1748, -8
  %t1750 = inttoptr i64 %t1749 to ptr
  %t1751 = load i64, ptr %t1750
  %t1752 = inttoptr i64 %t1751 to ptr
  %t1753 = call fastcc i64%t1752(i64 %t1748, i64 2, i64 %t1740, i64 %t1741, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1754 = load i64, ptr @.sym.slot.170
  %t1755 = icmp eq i64 %t1754, 0
  br i1 %t1755, label %intern481, label %interned482
intern481:
  %t1756 = call i64 @rt_intern(ptr @.str.sym.169)
  store i64 %t1756, ptr @.sym.slot.170
  br label %interned482
interned482:
  %t1757 = phi i64 [ %t1754, %argok480 ], [ %t1756, %intern481 ]
  %t1758 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t1758)
  %t1759 = and i64 %t1758, -8
  %t1760 = inttoptr i64 %t1759 to ptr
  %t1761 = load i64, ptr %t1760
  %t1762 = inttoptr i64 %t1761 to ptr
  %t1763 = call fastcc i64%t1762(i64 %t1758, i64 4, i64 %t1757, i64 %t1747, i64 %t1753, i64 %t1741, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1764 = call ptr @rt_alloc_words(i64 4)
  %t1765 = ptrtoint ptr %t1764 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_588" to i64), ptr %t1764
  %t1766 = or i64 %t1765, 4
  %t1767 = getelementptr i64, ptr %t1764, i64 1
  store i64 %t1747, ptr %t1767
  %t1768 = getelementptr i64, ptr %t1764, i64 2
  store i64 %t1766, ptr %t1768
  %t1769 = getelementptr i64, ptr %t1764, i64 3
  store i64 %a0, ptr %t1769
  %t1770 = or i64 %t1753, 8
  %t1771 = and i64 %t1770, 7
  %t1772 = icmp eq i64 %t1771, 0
  br i1 %t1772, label %fixfast483, label %fixslow484
fixfast483:
  %t1773 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1753, i64 8)
  %t1774 = extractvalue {i64, i1} %t1773, 0
  %t1775 = extractvalue {i64, i1} %t1773, 1
  br i1 %t1775, label %fixslow484, label %fixmerge485
fixslow484:
  %t1776 = call i64 @rt_sub(i64 %t1753, i64 8)
  br label %fixmerge485
fixmerge485:
  %t1777 = phi i64 [ %t1774, %fixfast483 ], [ %t1776, %fixslow484 ]
  %t1778 = musttail call fastcc i64 @"scheme.base:code_588"(i64 %t1766, i64 2, i64 %t1777, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1778
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1779 = call i64 @rt_string_length(i64 %a0)
  %t1780 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t1780)
  %t1781 = and i64 %t1780, -8
  %t1782 = inttoptr i64 %t1781 to ptr
  %t1783 = load i64, ptr %t1782
  %t1784 = inttoptr i64 %t1783 to ptr
  %t1785 = call fastcc i64%t1784(i64 %t1780, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1786 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t1786)
  %t1787 = and i64 %t1786, -8
  %t1788 = inttoptr i64 %t1787 to ptr
  %t1789 = load i64, ptr %t1788
  %t1790 = inttoptr i64 %t1789 to ptr
  %t1791 = call fastcc i64%t1790(i64 %t1786, i64 2, i64 2, i64 %t1779, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1792 = load i64, ptr @.sym.slot.170
  %t1793 = icmp eq i64 %t1792, 0
  br i1 %t1793, label %intern486, label %interned487
intern486:
  %t1794 = call i64 @rt_intern(ptr @.str.sym.169)
  store i64 %t1794, ptr @.sym.slot.170
  br label %interned487
interned487:
  %t1795 = phi i64 [ %t1792, %entry ], [ %t1794, %intern486 ]
  %t1796 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t1796)
  %t1797 = and i64 %t1796, -8
  %t1798 = inttoptr i64 %t1797 to ptr
  %t1799 = load i64, ptr %t1798
  %t1800 = inttoptr i64 %t1799 to ptr
  %t1801 = call fastcc i64%t1800(i64 %t1796, i64 4, i64 %t1795, i64 %t1785, i64 %t1791, i64 %t1779, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1802 = call ptr @rt_alloc_words(i64 4)
  %t1803 = ptrtoint ptr %t1802 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_588" to i64), ptr %t1802
  %t1804 = or i64 %t1803, 4
  %t1805 = getelementptr i64, ptr %t1802, i64 1
  store i64 %t1785, ptr %t1805
  %t1806 = getelementptr i64, ptr %t1802, i64 2
  store i64 %t1804, ptr %t1806
  %t1807 = getelementptr i64, ptr %t1802, i64 3
  store i64 %a0, ptr %t1807
  %t1808 = or i64 %t1791, 8
  %t1809 = and i64 %t1808, 7
  %t1810 = icmp eq i64 %t1809, 0
  br i1 %t1810, label %fixfast488, label %fixslow489
fixfast488:
  %t1811 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1791, i64 8)
  %t1812 = extractvalue {i64, i1} %t1811, 0
  %t1813 = extractvalue {i64, i1} %t1811, 1
  br i1 %t1813, label %fixslow489, label %fixmerge490
fixslow489:
  %t1814 = call i64 @rt_sub(i64 %t1791, i64 8)
  br label %fixmerge490
fixmerge490:
  %t1815 = phi i64 [ %t1812, %fixfast488 ], [ %t1814, %fixslow489 ]
  %t1816 = musttail call fastcc i64 @"scheme.base:code_588"(i64 %t1804, i64 2, i64 %t1815, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1816
}

define fastcc i64 @"scheme.base:code:ns-digits"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1820 = icmp eq i64 %argc, 2
  br i1 %t1820, label %argok492, label %arityerr491
arityerr491:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.172)
  unreachable
argok492:
  %t1821 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t1821)
  %t1822 = and i64 %t1821, -8
  %t1823 = inttoptr i64 %t1822 to ptr
  %t1824 = load i64, ptr %t1823
  %t1825 = inttoptr i64 %t1824 to ptr
  %t1826 = musttail call fastcc i64 %t1825(i64 %t1821, i64 3, i64 %a0, i64 80, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1826
}

define fastcc i64 @"scheme.base:code:%ns-digit-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1830 = icmp eq i64 %argc, 1
  br i1 %t1830, label %argok494, label %arityerr493
arityerr493:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.174)
  unreachable
argok494:
  %t1831 = or i64 %a0, 80
  %t1832 = and i64 %t1831, 7
  %t1833 = icmp eq i64 %t1832, 0
  br i1 %t1833, label %fixfast495, label %fixslow496
fixfast495:
  %t1834 = icmp slt i64 %a0, 80
  %t1835 = select i1 %t1834, i64 257, i64 1
  br label %fixmerge497
fixslow496:
  %t1836 = call i64 @rt_lt(i64 %a0, i64 80)
  br label %fixmerge497
fixmerge497:
  %t1837 = phi i64 [ %t1835, %fixfast495 ], [ %t1836, %fixslow496 ]
  %t1838 = icmp ne i64 %t1837, 1
  br i1 %t1838, label %then498, label %else499
then498:
  %t1839 = or i64 384, %a0
  %t1840 = and i64 %t1839, 7
  %t1841 = icmp eq i64 %t1840, 0
  br i1 %t1841, label %fixfast500, label %fixslow501
fixfast500:
  %t1842 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 384, i64 %a0)
  %t1843 = extractvalue {i64, i1} %t1842, 0
  %t1844 = extractvalue {i64, i1} %t1842, 1
  br i1 %t1844, label %fixslow501, label %fixmerge502
fixslow501:
  %t1845 = call i64 @rt_add(i64 384, i64 %a0)
  br label %fixmerge502
fixmerge502:
  %t1846 = phi i64 [ %t1843, %fixfast500 ], [ %t1845, %fixslow501 ]
  %t1847 = call i64 @rt_integer_to_char(i64 %t1846)
  ret i64 %t1847
else499:
  %t1848 = or i64 696, %a0
  %t1849 = and i64 %t1848, 7
  %t1850 = icmp eq i64 %t1849, 0
  br i1 %t1850, label %fixfast503, label %fixslow504
fixfast503:
  %t1851 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 696, i64 %a0)
  %t1852 = extractvalue {i64, i1} %t1851, 0
  %t1853 = extractvalue {i64, i1} %t1851, 1
  br i1 %t1853, label %fixslow504, label %fixmerge505
fixslow504:
  %t1854 = call i64 @rt_add(i64 696, i64 %a0)
  br label %fixmerge505
fixmerge505:
  %t1855 = phi i64 [ %t1852, %fixfast503 ], [ %t1854, %fixslow504 ]
  %t1856 = call i64 @rt_integer_to_char(i64 %t1855)
  ret i64 %t1856
}

define fastcc i64 @"scheme.base:code:ns-digits-radix"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1860 = icmp eq i64 %argc, 3
  br i1 %t1860, label %argok507, label %arityerr506
arityerr506:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.176)
  unreachable
argok507:
  %t1861 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  %t1862 = or i64 0, %t1861
  %t1863 = and i64 %t1862, 7
  %t1864 = icmp eq i64 %t1863, 0
  br i1 %t1864, label %fixfast508, label %fixslow509
fixfast508:
  %t1865 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %t1861)
  %t1866 = extractvalue {i64, i1} %t1865, 0
  %t1867 = extractvalue {i64, i1} %t1865, 1
  br i1 %t1867, label %fixslow509, label %fixmerge510
fixslow509:
  %t1868 = call i64 @rt_sub(i64 0, i64 %t1861)
  br label %fixmerge510
fixmerge510:
  %t1869 = phi i64 [ %t1866, %fixfast508 ], [ %t1868, %fixslow509 ]
  %t1870 = load i64, ptr @"scheme.base:%ns-digit-char"
  call void @rt_check_callable(i64 %t1870)
  %t1871 = and i64 %t1870, -8
  %t1872 = inttoptr i64 %t1871 to ptr
  %t1873 = load i64, ptr %t1872
  %t1874 = inttoptr i64 %t1873 to ptr
  %t1875 = call fastcc i64%t1874(i64 %t1870, i64 1, i64 %t1869, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1876 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  %t1877 = or i64 %t1876, 0
  %t1878 = and i64 %t1877, 7
  %t1879 = icmp eq i64 %t1878, 0
  br i1 %t1879, label %fixfast511, label %fixslow512
fixfast511:
  %t1880 = icmp eq i64 %t1876, 0
  %t1881 = select i1 %t1880, i64 257, i64 1
  br label %fixmerge513
fixslow512:
  %t1882 = call i64 @rt_num_eq(i64 %t1876, i64 0)
  br label %fixmerge513
fixmerge513:
  %t1883 = phi i64 [ %t1881, %fixfast511 ], [ %t1882, %fixslow512 ]
  %t1884 = icmp ne i64 %t1883, 1
  br i1 %t1884, label %then514, label %else515
then514:
  %t1885 = call i64 @rt_cons(i64 %t1875, i64 %a2)
  ret i64 %t1885
else515:
  %t1886 = call i64 @rt_cons(i64 %t1875, i64 %a2)
  %t1887 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t1887)
  %t1888 = and i64 %t1887, -8
  %t1889 = inttoptr i64 %t1888 to ptr
  %t1890 = load i64, ptr %t1889
  %t1891 = inttoptr i64 %t1890 to ptr
  %t1892 = musttail call fastcc i64 %t1891(i64 %t1887, i64 3, i64 %t1876, i64 %a1, i64 %t1886, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1892
}

define fastcc i64 @"scheme.base:code:%radix-ok?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1896 = icmp eq i64 %argc, 1
  br i1 %t1896, label %argok517, label %arityerr516
arityerr516:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.178)
  unreachable
argok517:
  %t1897 = or i64 %a0, 80
  %t1898 = and i64 %t1897, 7
  %t1899 = icmp eq i64 %t1898, 0
  br i1 %t1899, label %fixfast518, label %fixslow519
fixfast518:
  %t1900 = icmp eq i64 %a0, 80
  %t1901 = select i1 %t1900, i64 257, i64 1
  br label %fixmerge520
fixslow519:
  %t1902 = call i64 @rt_num_eq(i64 %a0, i64 80)
  br label %fixmerge520
fixmerge520:
  %t1903 = phi i64 [ %t1901, %fixfast518 ], [ %t1902, %fixslow519 ]
  %t1904 = icmp ne i64 %t1903, 1
  br i1 %t1904, label %then521, label %else522
then521:
  ret i64 257
else522:
  %t1905 = or i64 %a0, 128
  %t1906 = and i64 %t1905, 7
  %t1907 = icmp eq i64 %t1906, 0
  br i1 %t1907, label %fixfast523, label %fixslow524
fixfast523:
  %t1908 = icmp eq i64 %a0, 128
  %t1909 = select i1 %t1908, i64 257, i64 1
  br label %fixmerge525
fixslow524:
  %t1910 = call i64 @rt_num_eq(i64 %a0, i64 128)
  br label %fixmerge525
fixmerge525:
  %t1911 = phi i64 [ %t1909, %fixfast523 ], [ %t1910, %fixslow524 ]
  %t1912 = icmp ne i64 %t1911, 1
  br i1 %t1912, label %then526, label %else527
then526:
  ret i64 257
else527:
  %t1913 = or i64 %a0, 64
  %t1914 = and i64 %t1913, 7
  %t1915 = icmp eq i64 %t1914, 0
  br i1 %t1915, label %fixfast528, label %fixslow529
fixfast528:
  %t1916 = icmp eq i64 %a0, 64
  %t1917 = select i1 %t1916, i64 257, i64 1
  br label %fixmerge530
fixslow529:
  %t1918 = call i64 @rt_num_eq(i64 %a0, i64 64)
  br label %fixmerge530
fixmerge530:
  %t1919 = phi i64 [ %t1917, %fixfast528 ], [ %t1918, %fixslow529 ]
  %t1920 = icmp ne i64 %t1919, 1
  br i1 %t1920, label %then531, label %else532
then531:
  ret i64 257
else532:
  %t1921 = or i64 %a0, 16
  %t1922 = and i64 %t1921, 7
  %t1923 = icmp eq i64 %t1922, 0
  br i1 %t1923, label %fixfast533, label %fixslow534
fixfast533:
  %t1924 = icmp eq i64 %a0, 16
  %t1925 = select i1 %t1924, i64 257, i64 1
  br label %fixmerge535
fixslow534:
  %t1926 = call i64 @rt_num_eq(i64 %a0, i64 16)
  br label %fixmerge535
fixmerge535:
  %t1927 = phi i64 [ %t1925, %fixfast533 ], [ %t1926, %fixslow534 ]
  ret i64 %t1927
}

define fastcc i64 @"scheme.base:code:number->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1931 = icmp sge i64 %argc, 1
  br i1 %t1931, label %argok537, label %arityerr536
arityerr536:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.180)
  unreachable
argok537:
  %t1932 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1932
  %t1933 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1933
  %t1934 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1934
  %t1935 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1935
  %t1936 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1936
  %t1937 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1937
  %t1938 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1938
  %t1939 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1939
  %t1940 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t1941 = call i64 @rt_null_p(i64 %t1940)
  %t1942 = icmp ne i64 %t1941, 1
  br i1 %t1942, label %then538, label %else539
then538:
  br label %merge540
else539:
  %t1943 = call i64 @rt_car(i64 %t1940)
  br label %merge540
merge540:
  %t1944 = phi i64 [ 80, %then538 ], [ %t1943, %else539 ]
  %t1945 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t1945)
  %t1946 = and i64 %t1945, -8
  %t1947 = inttoptr i64 %t1946 to ptr
  %t1948 = load i64, ptr %t1947
  %t1949 = inttoptr i64 %t1948 to ptr
  %t1950 = call fastcc i64%t1949(i64 %t1945, i64 1, i64 %t1944, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1951 = icmp ne i64 %t1950, 1
  br i1 %t1951, label %then541, label %else542
then541:
  %t1952 = call i64 @rt_exact_p(i64 %a0)
  %t1953 = icmp ne i64 %t1952, 1
  br i1 %t1953, label %then543, label %else544
then543:
  %t1954 = or i64 %a0, 0
  %t1955 = and i64 %t1954, 7
  %t1956 = icmp eq i64 %t1955, 0
  br i1 %t1956, label %fixfast545, label %fixslow546
fixfast545:
  %t1957 = icmp eq i64 %a0, 0
  %t1958 = select i1 %t1957, i64 257, i64 1
  br label %fixmerge547
fixslow546:
  %t1959 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge547
fixmerge547:
  %t1960 = phi i64 [ %t1958, %fixfast545 ], [ %t1959, %fixslow546 ]
  %t1961 = icmp ne i64 %t1960, 1
  br i1 %t1961, label %then548, label %else549
then548:
  %t1962 = call i64 @rt_make_string(ptr @.str.lit.181, i64 1)
  ret i64 %t1962
else549:
  %t1963 = or i64 %a0, 0
  %t1964 = and i64 %t1963, 7
  %t1965 = icmp eq i64 %t1964, 0
  br i1 %t1965, label %fixfast550, label %fixslow551
fixfast550:
  %t1966 = icmp slt i64 %a0, 0
  %t1967 = select i1 %t1966, i64 257, i64 1
  br label %fixmerge552
fixslow551:
  %t1968 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge552
fixmerge552:
  %t1969 = phi i64 [ %t1967, %fixfast550 ], [ %t1968, %fixslow551 ]
  %t1970 = icmp ne i64 %t1969, 1
  br i1 %t1970, label %then553, label %else554
then553:
  %t1971 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t1971)
  %t1972 = and i64 %t1971, -8
  %t1973 = inttoptr i64 %t1972 to ptr
  %t1974 = load i64, ptr %t1973
  %t1975 = inttoptr i64 %t1974 to ptr
  %t1976 = call fastcc i64%t1975(i64 %t1971, i64 3, i64 %a0, i64 %t1944, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1977 = call i64 @rt_cons(i64 11529, i64 %t1976)
  %t1978 = call i64 @rt_list_to_string(i64 %t1977)
  ret i64 %t1978
else554:
  %t1979 = or i64 0, %a0
  %t1980 = and i64 %t1979, 7
  %t1981 = icmp eq i64 %t1980, 0
  br i1 %t1981, label %fixfast555, label %fixslow556
fixfast555:
  %t1982 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t1983 = extractvalue {i64, i1} %t1982, 0
  %t1984 = extractvalue {i64, i1} %t1982, 1
  br i1 %t1984, label %fixslow556, label %fixmerge557
fixslow556:
  %t1985 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge557
fixmerge557:
  %t1986 = phi i64 [ %t1983, %fixfast555 ], [ %t1985, %fixslow556 ]
  %t1987 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t1987)
  %t1988 = and i64 %t1987, -8
  %t1989 = inttoptr i64 %t1988 to ptr
  %t1990 = load i64, ptr %t1989
  %t1991 = inttoptr i64 %t1990 to ptr
  %t1992 = call fastcc i64%t1991(i64 %t1987, i64 3, i64 %t1986, i64 %t1944, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1993 = call i64 @rt_list_to_string(i64 %t1992)
  ret i64 %t1993
else544:
  %t1994 = or i64 %t1944, 80
  %t1995 = and i64 %t1994, 7
  %t1996 = icmp eq i64 %t1995, 0
  br i1 %t1996, label %fixfast558, label %fixslow559
fixfast558:
  %t1997 = icmp eq i64 %t1944, 80
  %t1998 = select i1 %t1997, i64 257, i64 1
  br label %fixmerge560
fixslow559:
  %t1999 = call i64 @rt_num_eq(i64 %t1944, i64 80)
  br label %fixmerge560
fixmerge560:
  %t2000 = phi i64 [ %t1998, %fixfast558 ], [ %t1999, %fixslow559 ]
  %t2001 = icmp ne i64 %t2000, 1
  br i1 %t2001, label %then561, label %else562
then561:
  %t2002 = call i64 @rt_flonum_to_string(i64 %a0)
  ret i64 %t2002
else562:
  %t2003 = call i64 @rt_make_string(ptr @.str.lit.182, i64 54)
  %t2004 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2004)
  %t2005 = and i64 %t2004, -8
  %t2006 = inttoptr i64 %t2005 to ptr
  %t2007 = load i64, ptr %t2006
  %t2008 = inttoptr i64 %t2007 to ptr
  %t2009 = musttail call fastcc i64 %t2008(i64 %t2004, i64 2, i64 %t2003, i64 %t1944, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2009
else542:
  %t2010 = call i64 @rt_make_string(ptr @.str.lit.183, i64 33)
  %t2011 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2011)
  %t2012 = and i64 %t2011, -8
  %t2013 = inttoptr i64 %t2012 to ptr
  %t2014 = load i64, ptr %t2013
  %t2015 = inttoptr i64 %t2014 to ptr
  %t2016 = musttail call fastcc i64 %t2015(i64 %t2011, i64 2, i64 %t2010, i64 %t1944, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2016
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cnumber->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2017 = call i64 @rt_null_p(i64 2)
  %t2018 = icmp ne i64 %t2017, 1
  br i1 %t2018, label %then563, label %else564
then563:
  br label %merge565
else564:
  %t2019 = call i64 @rt_car(i64 2)
  br label %merge565
merge565:
  %t2020 = phi i64 [ 80, %then563 ], [ %t2019, %else564 ]
  %t2021 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2021)
  %t2022 = and i64 %t2021, -8
  %t2023 = inttoptr i64 %t2022 to ptr
  %t2024 = load i64, ptr %t2023
  %t2025 = inttoptr i64 %t2024 to ptr
  %t2026 = call fastcc i64%t2025(i64 %t2021, i64 1, i64 %t2020, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2027 = icmp ne i64 %t2026, 1
  br i1 %t2027, label %then566, label %else567
then566:
  %t2028 = call i64 @rt_exact_p(i64 %a0)
  %t2029 = icmp ne i64 %t2028, 1
  br i1 %t2029, label %then568, label %else569
then568:
  %t2030 = or i64 %a0, 0
  %t2031 = and i64 %t2030, 7
  %t2032 = icmp eq i64 %t2031, 0
  br i1 %t2032, label %fixfast570, label %fixslow571
fixfast570:
  %t2033 = icmp eq i64 %a0, 0
  %t2034 = select i1 %t2033, i64 257, i64 1
  br label %fixmerge572
fixslow571:
  %t2035 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge572
fixmerge572:
  %t2036 = phi i64 [ %t2034, %fixfast570 ], [ %t2035, %fixslow571 ]
  %t2037 = icmp ne i64 %t2036, 1
  br i1 %t2037, label %then573, label %else574
then573:
  %t2038 = call i64 @rt_make_string(ptr @.str.lit.184, i64 1)
  ret i64 %t2038
else574:
  %t2039 = or i64 %a0, 0
  %t2040 = and i64 %t2039, 7
  %t2041 = icmp eq i64 %t2040, 0
  br i1 %t2041, label %fixfast575, label %fixslow576
fixfast575:
  %t2042 = icmp slt i64 %a0, 0
  %t2043 = select i1 %t2042, i64 257, i64 1
  br label %fixmerge577
fixslow576:
  %t2044 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge577
fixmerge577:
  %t2045 = phi i64 [ %t2043, %fixfast575 ], [ %t2044, %fixslow576 ]
  %t2046 = icmp ne i64 %t2045, 1
  br i1 %t2046, label %then578, label %else579
then578:
  %t2047 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2047)
  %t2048 = and i64 %t2047, -8
  %t2049 = inttoptr i64 %t2048 to ptr
  %t2050 = load i64, ptr %t2049
  %t2051 = inttoptr i64 %t2050 to ptr
  %t2052 = call fastcc i64%t2051(i64 %t2047, i64 3, i64 %a0, i64 %t2020, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2053 = call i64 @rt_cons(i64 11529, i64 %t2052)
  %t2054 = call i64 @rt_list_to_string(i64 %t2053)
  ret i64 %t2054
else579:
  %t2055 = or i64 0, %a0
  %t2056 = and i64 %t2055, 7
  %t2057 = icmp eq i64 %t2056, 0
  br i1 %t2057, label %fixfast580, label %fixslow581
fixfast580:
  %t2058 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t2059 = extractvalue {i64, i1} %t2058, 0
  %t2060 = extractvalue {i64, i1} %t2058, 1
  br i1 %t2060, label %fixslow581, label %fixmerge582
fixslow581:
  %t2061 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge582
fixmerge582:
  %t2062 = phi i64 [ %t2059, %fixfast580 ], [ %t2061, %fixslow581 ]
  %t2063 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2063)
  %t2064 = and i64 %t2063, -8
  %t2065 = inttoptr i64 %t2064 to ptr
  %t2066 = load i64, ptr %t2065
  %t2067 = inttoptr i64 %t2066 to ptr
  %t2068 = call fastcc i64%t2067(i64 %t2063, i64 3, i64 %t2062, i64 %t2020, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2069 = call i64 @rt_list_to_string(i64 %t2068)
  ret i64 %t2069
else569:
  %t2070 = or i64 %t2020, 80
  %t2071 = and i64 %t2070, 7
  %t2072 = icmp eq i64 %t2071, 0
  br i1 %t2072, label %fixfast583, label %fixslow584
fixfast583:
  %t2073 = icmp eq i64 %t2020, 80
  %t2074 = select i1 %t2073, i64 257, i64 1
  br label %fixmerge585
fixslow584:
  %t2075 = call i64 @rt_num_eq(i64 %t2020, i64 80)
  br label %fixmerge585
fixmerge585:
  %t2076 = phi i64 [ %t2074, %fixfast583 ], [ %t2075, %fixslow584 ]
  %t2077 = icmp ne i64 %t2076, 1
  br i1 %t2077, label %then586, label %else587
then586:
  %t2078 = call i64 @rt_flonum_to_string(i64 %a0)
  ret i64 %t2078
else587:
  %t2079 = call i64 @rt_make_string(ptr @.str.lit.185, i64 54)
  %t2080 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2080)
  %t2081 = and i64 %t2080, -8
  %t2082 = inttoptr i64 %t2081 to ptr
  %t2083 = load i64, ptr %t2082
  %t2084 = inttoptr i64 %t2083 to ptr
  %t2085 = musttail call fastcc i64 %t2084(i64 %t2080, i64 2, i64 %t2079, i64 %t2020, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2085
else567:
  %t2086 = call i64 @rt_make_string(ptr @.str.lit.186, i64 33)
  %t2087 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2087)
  %t2088 = and i64 %t2087, -8
  %t2089 = inttoptr i64 %t2088 to ptr
  %t2090 = load i64, ptr %t2089
  %t2091 = inttoptr i64 %t2090 to ptr
  %t2092 = musttail call fastcc i64 %t2091(i64 %t2087, i64 2, i64 %t2086, i64 %t2020, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2092
}

define fastcc i64 @"scheme.base:code:string->number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2096 = icmp sge i64 %argc, 1
  br i1 %t2096, label %argok589, label %arityerr588
arityerr588:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.188)
  unreachable
argok589:
  %t2097 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2097
  %t2098 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2098
  %t2099 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2099
  %t2100 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2100
  %t2101 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2101
  %t2102 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2102
  %t2103 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2103
  %t2104 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2104
  %t2105 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t2106 = call i64 @rt_null_p(i64 %t2105)
  %t2107 = icmp ne i64 %t2106, 1
  br i1 %t2107, label %then590, label %else591
then590:
  br label %merge592
else591:
  %t2108 = call i64 @rt_car(i64 %t2105)
  br label %merge592
merge592:
  %t2109 = phi i64 [ 80, %then590 ], [ %t2108, %else591 ]
  %t2110 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2110)
  %t2111 = and i64 %t2110, -8
  %t2112 = inttoptr i64 %t2111 to ptr
  %t2113 = load i64, ptr %t2112
  %t2114 = inttoptr i64 %t2113 to ptr
  %t2115 = call fastcc i64%t2114(i64 %t2110, i64 1, i64 %t2109, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2116 = icmp ne i64 %t2115, 1
  br i1 %t2116, label %then593, label %else594
then593:
  %t2117 = load i64, ptr @"emit.internal:rd-number"
  %t2118 = call fastcc i64 @"emit.internal:code:rd-number"(i64 %t2117, i64 2, i64 %a0, i64 %t2109, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2119 = call i64 @rt_symbol_p(i64 %t2118)
  %t2120 = icmp ne i64 %t2119, 1
  br i1 %t2120, label %then595, label %else596
then595:
  ret i64 1
else596:
  ret i64 %t2118
else594:
  %t2121 = call i64 @rt_make_string(ptr @.str.lit.189, i64 33)
  %t2122 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2122)
  %t2123 = and i64 %t2122, -8
  %t2124 = inttoptr i64 %t2123 to ptr
  %t2125 = load i64, ptr %t2124
  %t2126 = inttoptr i64 %t2125 to ptr
  %t2127 = musttail call fastcc i64 %t2126(i64 %t2122, i64 2, i64 %t2121, i64 %t2109, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2127
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2128 = call i64 @rt_null_p(i64 2)
  %t2129 = icmp ne i64 %t2128, 1
  br i1 %t2129, label %then597, label %else598
then597:
  br label %merge599
else598:
  %t2130 = call i64 @rt_car(i64 2)
  br label %merge599
merge599:
  %t2131 = phi i64 [ 80, %then597 ], [ %t2130, %else598 ]
  %t2132 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2132)
  %t2133 = and i64 %t2132, -8
  %t2134 = inttoptr i64 %t2133 to ptr
  %t2135 = load i64, ptr %t2134
  %t2136 = inttoptr i64 %t2135 to ptr
  %t2137 = call fastcc i64%t2136(i64 %t2132, i64 1, i64 %t2131, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2138 = icmp ne i64 %t2137, 1
  br i1 %t2138, label %then600, label %else601
then600:
  %t2139 = load i64, ptr @"emit.internal:rd-number"
  %t2140 = call fastcc i64 @"emit.internal:code:rd-number"(i64 %t2139, i64 2, i64 %a0, i64 %t2131, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2141 = call i64 @rt_symbol_p(i64 %t2140)
  %t2142 = icmp ne i64 %t2141, 1
  br i1 %t2142, label %then602, label %else603
then602:
  ret i64 1
else603:
  ret i64 %t2140
else601:
  %t2143 = call i64 @rt_make_string(ptr @.str.lit.190, i64 33)
  %t2144 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2144)
  %t2145 = and i64 %t2144, -8
  %t2146 = inttoptr i64 %t2145 to ptr
  %t2147 = load i64, ptr %t2146
  %t2148 = inttoptr i64 %t2147 to ptr
  %t2149 = musttail call fastcc i64 %t2148(i64 %t2144, i64 2, i64 %t2143, i64 %t2131, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2149
}

define fastcc i64 @"scheme.base:code:%raise-kinded"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2153 = icmp eq i64 %argc, 3
  br i1 %t2153, label %argok605, label %arityerr604
arityerr604:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.192)
  unreachable
argok605:
  %t2154 = call i64 @rt_string_p(i64 %a1)
  %t2155 = icmp ne i64 %t2154, 1
  br i1 %t2155, label %then606, label %else607
then606:
  %t2156 = call i64 @rt_make_error_object_kind(i64 %a1, i64 %a2, i64 %a0)
  %t2157 = load i64, ptr @"scheme.base:raise"
  call void @rt_check_callable(i64 %t2157)
  %t2158 = and i64 %t2157, -8
  %t2159 = inttoptr i64 %t2158 to ptr
  %t2160 = load i64, ptr %t2159
  %t2161 = inttoptr i64 %t2160 to ptr
  %t2162 = musttail call fastcc i64 %t2161(i64 %t2157, i64 1, i64 %t2156, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2162
else607:
  %t2163 = call i64 @rt_symbol_to_string(i64 %a1)
  %t2164 = call i64 @rt_make_string(ptr @.str.lit.193, i64 2)
  %t2165 = call i64 @rt_car(i64 %a2)
  %t2166 = call i64 @rt_string_append(i64 %t2164, i64 %t2165)
  %t2167 = call i64 @rt_string_append(i64 %t2163, i64 %t2166)
  %t2168 = call i64 @rt_cdr(i64 %a2)
  %t2169 = call i64 @rt_make_error_object_kind(i64 %t2167, i64 %t2168, i64 %a0)
  %t2170 = load i64, ptr @"scheme.base:raise"
  call void @rt_check_callable(i64 %t2170)
  %t2171 = and i64 %t2170, -8
  %t2172 = inttoptr i64 %t2171 to ptr
  %t2173 = load i64, ptr %t2172
  %t2174 = inttoptr i64 %t2173 to ptr
  %t2175 = musttail call fastcc i64 %t2174(i64 %t2170, i64 1, i64 %t2169, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2175
}

define fastcc i64 @"scheme.base:code:error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2179 = icmp sge i64 %argc, 1
  br i1 %t2179, label %argok609, label %arityerr608
arityerr608:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.195)
  unreachable
argok609:
  %t2180 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2180
  %t2181 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2181
  %t2182 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2182
  %t2183 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2183
  %t2184 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2184
  %t2185 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2185
  %t2186 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2186
  %t2187 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2187
  %t2188 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t2189 = load i64, ptr @.sym.slot.197
  %t2190 = icmp eq i64 %t2189, 0
  br i1 %t2190, label %intern610, label %interned611
intern610:
  %t2191 = call i64 @rt_intern(ptr @.str.sym.196)
  store i64 %t2191, ptr @.sym.slot.197
  br label %interned611
interned611:
  %t2192 = phi i64 [ %t2189, %argok609 ], [ %t2191, %intern610 ]
  %t2193 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2193)
  %t2194 = and i64 %t2193, -8
  %t2195 = inttoptr i64 %t2194 to ptr
  %t2196 = load i64, ptr %t2195
  %t2197 = inttoptr i64 %t2196 to ptr
  %t2198 = musttail call fastcc i64 %t2197(i64 %t2193, i64 3, i64 %t2192, i64 %a0, i64 %t2188, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2198
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cerror"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2199 = load i64, ptr @.sym.slot.197
  %t2200 = icmp eq i64 %t2199, 0
  br i1 %t2200, label %intern612, label %interned613
intern612:
  %t2201 = call i64 @rt_intern(ptr @.str.sym.196)
  store i64 %t2201, ptr @.sym.slot.197
  br label %interned613
interned613:
  %t2202 = phi i64 [ %t2199, %entry ], [ %t2201, %intern612 ]
  %t2203 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2203)
  %t2204 = and i64 %t2203, -8
  %t2205 = inttoptr i64 %t2204 to ptr
  %t2206 = load i64, ptr %t2205
  %t2207 = inttoptr i64 %t2206 to ptr
  %t2208 = musttail call fastcc i64 %t2207(i64 %t2203, i64 3, i64 %t2202, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2208
}

define fastcc i64 @"scheme.base:code:%read-error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2212 = icmp sge i64 %argc, 1
  br i1 %t2212, label %argok615, label %arityerr614
arityerr614:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.199)
  unreachable
argok615:
  %t2213 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2213
  %t2214 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2214
  %t2215 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2215
  %t2216 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2216
  %t2217 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2217
  %t2218 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2218
  %t2219 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2219
  %t2220 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2220
  %t2221 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t2222 = load i64, ptr @.sym.slot.201
  %t2223 = icmp eq i64 %t2222, 0
  br i1 %t2223, label %intern616, label %interned617
intern616:
  %t2224 = call i64 @rt_intern(ptr @.str.sym.200)
  store i64 %t2224, ptr @.sym.slot.201
  br label %interned617
interned617:
  %t2225 = phi i64 [ %t2222, %argok615 ], [ %t2224, %intern616 ]
  %t2226 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2226)
  %t2227 = and i64 %t2226, -8
  %t2228 = inttoptr i64 %t2227 to ptr
  %t2229 = load i64, ptr %t2228
  %t2230 = inttoptr i64 %t2229 to ptr
  %t2231 = musttail call fastcc i64 %t2230(i64 %t2226, i64 3, i64 %t2225, i64 %a0, i64 %t2221, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2231
}

define fastcc i64 @"min-entry:$scheme.base$ccode$c%read-error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2232 = load i64, ptr @.sym.slot.201
  %t2233 = icmp eq i64 %t2232, 0
  br i1 %t2233, label %intern618, label %interned619
intern618:
  %t2234 = call i64 @rt_intern(ptr @.str.sym.200)
  store i64 %t2234, ptr @.sym.slot.201
  br label %interned619
interned619:
  %t2235 = phi i64 [ %t2232, %entry ], [ %t2234, %intern618 ]
  %t2236 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2236)
  %t2237 = and i64 %t2236, -8
  %t2238 = inttoptr i64 %t2237 to ptr
  %t2239 = load i64, ptr %t2238
  %t2240 = inttoptr i64 %t2239 to ptr
  %t2241 = musttail call fastcc i64 %t2240(i64 %t2236, i64 3, i64 %t2235, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2241
}

define fastcc i64 @"scheme.base:code_640"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2245 = icmp eq i64 %argc, 0
  br i1 %t2245, label %argok621, label %arityerr620
arityerr620:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok621:
  %t2246 = call i64 @rt_trap_object()
  %t2247 = load i64, ptr @"scheme.base:raise"
  call void @rt_check_callable(i64 %t2247)
  %t2248 = and i64 %t2247, -8
  %t2249 = inttoptr i64 %t2248 to ptr
  %t2250 = load i64, ptr %t2249
  %t2251 = inttoptr i64 %t2250 to ptr
  %t2252 = musttail call fastcc i64 %t2251(i64 %t2247, i64 1, i64 %t2246, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2252
}

define fastcc i64 @"scheme.base:code_649"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2257 = icmp sge i64 %argc, 0
  br i1 %t2257, label %argok623, label %arityerr622
arityerr622:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok623:
  %t2258 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2258
  %t2259 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2259
  %t2260 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2260
  %t2261 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2261
  %t2262 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2262
  %t2263 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2263
  %t2264 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2264
  %t2265 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2265
  %t2266 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t2267 = and i64 %self, -8
  %t2268 = inttoptr i64 %t2267 to ptr
  %t2269 = getelementptr i64, ptr %t2268, i64 1
  %t2270 = load i64, ptr %t2269
  %t2271 = call i64 @rt_escape_live_p(i64 %t2270)
  %t2272 = icmp ne i64 %t2271, 1
  br i1 %t2272, label %then624, label %else625
then624:
  %t2273 = and i64 %self, -8
  %t2274 = inttoptr i64 %t2273 to ptr
  %t2275 = getelementptr i64, ptr %t2274, i64 2
  %t2276 = load i64, ptr %t2275
  %t2277 = load i64, ptr @"emit.internal:%unwind-to"
  %t2278 = call fastcc i64 @"emit.internal:code:%unwind-to"(i64 %t2277, i64 1, i64 %t2276, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2279 = and i64 %self, -8
  %t2280 = inttoptr i64 %t2279 to ptr
  %t2281 = getelementptr i64, ptr %t2280, i64 1
  %t2282 = load i64, ptr %t2281
  %t2283 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t2283)
  %t2284 = and i64 %t2283, -8
  %t2285 = inttoptr i64 %t2284 to ptr
  %t2286 = load i64, ptr %t2285
  %t2287 = inttoptr i64 %t2286 to ptr
  %t2288 = call i64 @rt_list_length(i64 %t2266)
  %t2289 = add i64 0, %t2288
  %t2290 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t2266, i64 8)
  %t2302 = getelementptr i64, ptr %t2290, i64 0
  %t2294 = load i64, ptr %t2302
  %t2303 = getelementptr i64, ptr %t2290, i64 1
  %t2295 = load i64, ptr %t2303
  %t2304 = getelementptr i64, ptr %t2290, i64 2
  %t2296 = load i64, ptr %t2304
  %t2305 = getelementptr i64, ptr %t2290, i64 3
  %t2297 = load i64, ptr %t2305
  %t2306 = getelementptr i64, ptr %t2290, i64 4
  %t2298 = load i64, ptr %t2306
  %t2307 = getelementptr i64, ptr %t2290, i64 5
  %t2299 = load i64, ptr %t2307
  %t2308 = getelementptr i64, ptr %t2290, i64 6
  %t2300 = load i64, ptr %t2308
  %t2309 = getelementptr i64, ptr %t2290, i64 7
  %t2301 = load i64, ptr %t2309
  %t2291 = icmp sgt i64 %t2289, 8
  %t2292 = getelementptr i64, ptr %t2290, i64 8
  %t2293 = select i1 %t2291, ptr %t2292, ptr null
  %t2310 = call fastcc i64%t2287(i64 %t2283, i64 %t2289, i64 %t2294, i64 %t2295, i64 %t2296, i64 %t2297, i64 %t2298, i64 %t2299, i64 %t2300, i64 %t2301, ptr %t2293)
  %t2311 = call i64 @rt_escape_to(i64 %t2282, i64 %t2310)
  br label %merge626
else625:
  br label %merge626
merge626:
  %t2312 = phi i64 [ %t2311, %then624 ], [ 1, %else625 ]
  %t2313 = load i64, ptr @.sym.slot.203
  %t2314 = icmp eq i64 %t2313, 0
  br i1 %t2314, label %intern627, label %interned628
intern627:
  %t2315 = call i64 @rt_intern(ptr @.str.sym.202)
  store i64 %t2315, ptr @.sym.slot.203
  br label %interned628
interned628:
  %t2316 = phi i64 [ %t2313, %merge626 ], [ %t2315, %intern627 ]
  %t2317 = call i64 @rt_make_string(ptr @.str.lit.204, i64 39)
  %t2318 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2318)
  %t2319 = and i64 %t2318, -8
  %t2320 = inttoptr i64 %t2319 to ptr
  %t2321 = load i64, ptr %t2320
  %t2322 = inttoptr i64 %t2321 to ptr
  %t2323 = musttail call fastcc i64 %t2322(i64 %t2318, i64 2, i64 %t2316, i64 %t2317, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2323
}

define fastcc i64 @"min-entry:$scheme.base$ccode_649"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2324 = and i64 %self, -8
  %t2325 = inttoptr i64 %t2324 to ptr
  %t2326 = getelementptr i64, ptr %t2325, i64 1
  %t2327 = load i64, ptr %t2326
  %t2328 = call i64 @rt_escape_live_p(i64 %t2327)
  %t2329 = icmp ne i64 %t2328, 1
  br i1 %t2329, label %then629, label %else630
then629:
  %t2330 = and i64 %self, -8
  %t2331 = inttoptr i64 %t2330 to ptr
  %t2332 = getelementptr i64, ptr %t2331, i64 2
  %t2333 = load i64, ptr %t2332
  %t2334 = load i64, ptr @"emit.internal:%unwind-to"
  %t2335 = call fastcc i64 @"emit.internal:code:%unwind-to"(i64 %t2334, i64 1, i64 %t2333, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2336 = and i64 %self, -8
  %t2337 = inttoptr i64 %t2336 to ptr
  %t2338 = getelementptr i64, ptr %t2337, i64 1
  %t2339 = load i64, ptr %t2338
  %t2340 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t2340)
  %t2341 = and i64 %t2340, -8
  %t2342 = inttoptr i64 %t2341 to ptr
  %t2343 = load i64, ptr %t2342
  %t2344 = inttoptr i64 %t2343 to ptr
  %t2345 = call i64 @rt_list_length(i64 2)
  %t2346 = add i64 0, %t2345
  %t2347 = call ptr @rt_apply_argv(i64 0, ptr null, i64 2, i64 8)
  %t2359 = getelementptr i64, ptr %t2347, i64 0
  %t2351 = load i64, ptr %t2359
  %t2360 = getelementptr i64, ptr %t2347, i64 1
  %t2352 = load i64, ptr %t2360
  %t2361 = getelementptr i64, ptr %t2347, i64 2
  %t2353 = load i64, ptr %t2361
  %t2362 = getelementptr i64, ptr %t2347, i64 3
  %t2354 = load i64, ptr %t2362
  %t2363 = getelementptr i64, ptr %t2347, i64 4
  %t2355 = load i64, ptr %t2363
  %t2364 = getelementptr i64, ptr %t2347, i64 5
  %t2356 = load i64, ptr %t2364
  %t2365 = getelementptr i64, ptr %t2347, i64 6
  %t2357 = load i64, ptr %t2365
  %t2366 = getelementptr i64, ptr %t2347, i64 7
  %t2358 = load i64, ptr %t2366
  %t2348 = icmp sgt i64 %t2346, 8
  %t2349 = getelementptr i64, ptr %t2347, i64 8
  %t2350 = select i1 %t2348, ptr %t2349, ptr null
  %t2367 = call fastcc i64%t2344(i64 %t2340, i64 %t2346, i64 %t2351, i64 %t2352, i64 %t2353, i64 %t2354, i64 %t2355, i64 %t2356, i64 %t2357, i64 %t2358, ptr %t2350)
  %t2368 = call i64 @rt_escape_to(i64 %t2339, i64 %t2367)
  br label %merge631
else630:
  br label %merge631
merge631:
  %t2369 = phi i64 [ %t2368, %then629 ], [ 1, %else630 ]
  %t2370 = load i64, ptr @.sym.slot.203
  %t2371 = icmp eq i64 %t2370, 0
  br i1 %t2371, label %intern632, label %interned633
intern632:
  %t2372 = call i64 @rt_intern(ptr @.str.sym.202)
  store i64 %t2372, ptr @.sym.slot.203
  br label %interned633
interned633:
  %t2373 = phi i64 [ %t2370, %merge631 ], [ %t2372, %intern632 ]
  %t2374 = call i64 @rt_make_string(ptr @.str.lit.205, i64 39)
  %t2375 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2375)
  %t2376 = and i64 %t2375, -8
  %t2377 = inttoptr i64 %t2376 to ptr
  %t2378 = load i64, ptr %t2377
  %t2379 = inttoptr i64 %t2378 to ptr
  %t2380 = musttail call fastcc i64 %t2379(i64 %t2375, i64 2, i64 %t2373, i64 %t2374, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2380
}

define fastcc i64 @"scheme.base:code_647"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2381 = icmp eq i64 %argc, 0
  br i1 %t2381, label %argok635, label %arityerr634
arityerr634:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok635:
  %t2382 = call i64 @rt_escape_frame()
  %t2383 = and i64 %self, -8
  %t2384 = inttoptr i64 %t2383 to ptr
  %t2385 = getelementptr i64, ptr %t2384, i64 2
  %t2386 = load i64, ptr %t2385
  %t2387 = call ptr @rt_alloc_words(i64 3)
  %t2388 = ptrtoint ptr %t2387 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_649" to i64), ptr %t2387
  %t2389 = getelementptr i64, ptr %t2387, i64 1
  store i64 %t2382, ptr %t2389
  %t2390 = getelementptr i64, ptr %t2387, i64 2
  store i64 %t2386, ptr %t2390
  %t2391 = or i64 %t2388, 4
  %t2392 = and i64 %self, -8
  %t2393 = inttoptr i64 %t2392 to ptr
  %t2394 = getelementptr i64, ptr %t2393, i64 1
  %t2395 = load i64, ptr %t2394
  call void @rt_check_callable(i64 %t2395)
  %t2396 = and i64 %t2395, -8
  %t2397 = inttoptr i64 %t2396 to ptr
  %t2398 = load i64, ptr %t2397
  %t2399 = inttoptr i64 %t2398 to ptr
  %t2400 = musttail call fastcc i64 %t2399(i64 %t2395, i64 1, i64 %t2391, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2400
}

define fastcc i64 @"scheme.base:code:call-with-current-continuation"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2401 = icmp eq i64 %argc, 1
  br i1 %t2401, label %argok637, label %arityerr636
arityerr636:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.207)
  unreachable
argok637:
  %t2402 = load i64, ptr @"emit.internal:*winds*"
  %t2403 = call ptr @rt_alloc_words(i64 3)
  %t2404 = ptrtoint ptr %t2403 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_647" to i64), ptr %t2403
  %t2405 = getelementptr i64, ptr %t2403, i64 1
  store i64 %a0, ptr %t2405
  %t2406 = getelementptr i64, ptr %t2403, i64 2
  store i64 %t2402, ptr %t2406
  %t2407 = or i64 %t2404, 4
  %t2408 = call i64 @rt_run_guarded(ptr @__apply0, i64 %t2407)
  %t2409 = call i64 @rt_cdr(i64 %t2408)
  ret i64 %t2409
}

define fastcc i64 @"scheme.base:code:call/cc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2413 = icmp eq i64 %argc, 1
  br i1 %t2413, label %argok639, label %arityerr638
arityerr638:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.209)
  unreachable
argok639:
  %t2414 = load i64, ptr @"scheme.base:call-with-current-continuation"
  call void @rt_check_callable(i64 %t2414)
  %t2415 = and i64 %t2414, -8
  %t2416 = inttoptr i64 %t2415 to ptr
  %t2417 = load i64, ptr %t2416
  %t2418 = inttoptr i64 %t2417 to ptr
  %t2419 = musttail call fastcc i64 %t2418(i64 %t2414, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2419
}

define fastcc i64 @"scheme.base:code_657"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2423 = icmp eq i64 %argc, 0
  br i1 %t2423, label %argok641, label %arityerr640
arityerr640:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok641:
  %t2424 = and i64 %self, -8
  %t2425 = inttoptr i64 %t2424 to ptr
  %t2426 = getelementptr i64, ptr %t2425, i64 1
  %t2427 = load i64, ptr %t2426
  %t2428 = and i64 %self, -8
  %t2429 = inttoptr i64 %t2428 to ptr
  %t2430 = getelementptr i64, ptr %t2429, i64 2
  %t2431 = load i64, ptr %t2430
  %t2432 = call i64 @rt_cons(i64 %t2427, i64 %t2431)
  %t2433 = call i64 @rt_root(i64 %t2432)
  store i64 %t2433, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code_659"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2434 = icmp eq i64 %argc, 0
  br i1 %t2434, label %argok643, label %arityerr642
arityerr642:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok643:
  %t2435 = and i64 %self, -8
  %t2436 = inttoptr i64 %t2435 to ptr
  %t2437 = getelementptr i64, ptr %t2436, i64 1
  %t2438 = load i64, ptr %t2437
  %t2439 = call i64 @rt_root(i64 %t2438)
  store i64 %t2439, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code:with-exception-handler"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2440 = icmp eq i64 %argc, 2
  br i1 %t2440, label %argok645, label %arityerr644
arityerr644:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.211)
  unreachable
argok645:
  %t2441 = load i64, ptr @"scheme.base:*handlers*"
  %t2442 = call ptr @rt_alloc_words(i64 3)
  %t2443 = ptrtoint ptr %t2442 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_657" to i64), ptr %t2442
  %t2444 = getelementptr i64, ptr %t2442, i64 1
  store i64 %a0, ptr %t2444
  %t2445 = getelementptr i64, ptr %t2442, i64 2
  store i64 %t2441, ptr %t2445
  %t2446 = or i64 %t2443, 4
  %t2447 = call ptr @rt_alloc_words(i64 2)
  %t2448 = ptrtoint ptr %t2447 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_659" to i64), ptr %t2447
  %t2449 = getelementptr i64, ptr %t2447, i64 1
  store i64 %t2441, ptr %t2449
  %t2450 = or i64 %t2448, 4
  %t2451 = load i64, ptr @"emit.internal:dynamic-wind"
  %t2452 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t2451, i64 3, i64 %t2446, i64 %a1, i64 %t2450, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2452
}

define fastcc i64 @"scheme.base:code:raise"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2456 = icmp eq i64 %argc, 1
  br i1 %t2456, label %argok647, label %arityerr646
arityerr646:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.213)
  unreachable
argok647:
  %t2457 = load i64, ptr @"scheme.base:*handlers*"
  %t2458 = call i64 @rt_null_p(i64 %t2457)
  %t2459 = icmp ne i64 %t2458, 1
  br i1 %t2459, label %then648, label %else649
then648:
  %t2460 = call i64 @rt_raise(i64 %a0)
  ret i64 %t2460
else649:
  %t2461 = load i64, ptr @"scheme.base:*handlers*"
  %t2462 = call i64 @rt_car(i64 %t2461)
  %t2463 = load i64, ptr @"scheme.base:*handlers*"
  %t2464 = load i64, ptr @"scheme.base:*handlers*"
  %t2465 = call i64 @rt_cdr(i64 %t2464)
  %t2466 = call i64 @rt_root(i64 %t2465)
  store i64 %t2466, ptr @"scheme.base:*handlers*"
  call void @rt_check_callable(i64 %t2462)
  %t2467 = and i64 %t2462, -8
  %t2468 = inttoptr i64 %t2467 to ptr
  %t2469 = load i64, ptr %t2468
  %t2470 = inttoptr i64 %t2469 to ptr
  %t2471 = call fastcc i64%t2470(i64 %t2462, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2472 = load i64, ptr @"scheme.base:*handlers*"
  %t2473 = call i64 @rt_null_p(i64 %t2472)
  %t2474 = icmp ne i64 %t2473, 1
  br i1 %t2474, label %then650, label %else651
then650:
  %t2475 = call i64 @rt_root(i64 %t2463)
  store i64 %t2475, ptr @"scheme.base:*handlers*"
  %t2476 = call i64 @rt_raise(i64 %a0)
  ret i64 %t2476
else651:
  %t2477 = call i64 @rt_make_string(ptr @.str.lit.214, i64 43)
  %t2478 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2478)
  %t2479 = and i64 %t2478, -8
  %t2480 = inttoptr i64 %t2479 to ptr
  %t2481 = load i64, ptr %t2480
  %t2482 = inttoptr i64 %t2481 to ptr
  %t2483 = musttail call fastcc i64 %t2482(i64 %t2478, i64 2, i64 %t2477, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2483
}

define fastcc i64 @"scheme.base:code_669"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2487 = icmp eq i64 %argc, 0
  br i1 %t2487, label %argok653, label %arityerr652
arityerr652:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok653:
  %t2488 = and i64 %self, -8
  %t2489 = inttoptr i64 %t2488 to ptr
  %t2490 = getelementptr i64, ptr %t2489, i64 1
  %t2491 = load i64, ptr %t2490
  %t2492 = call i64 @rt_cdr(i64 %t2491)
  %t2493 = call i64 @rt_root(i64 %t2492)
  store i64 %t2493, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code_671"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2494 = icmp eq i64 %argc, 0
  br i1 %t2494, label %argok655, label %arityerr654
arityerr654:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok655:
  %t2495 = and i64 %self, -8
  %t2496 = inttoptr i64 %t2495 to ptr
  %t2497 = getelementptr i64, ptr %t2496, i64 2
  %t2498 = load i64, ptr %t2497
  %t2499 = and i64 %self, -8
  %t2500 = inttoptr i64 %t2499 to ptr
  %t2501 = getelementptr i64, ptr %t2500, i64 1
  %t2502 = load i64, ptr %t2501
  call void @rt_check_callable(i64 %t2502)
  %t2503 = and i64 %t2502, -8
  %t2504 = inttoptr i64 %t2503 to ptr
  %t2505 = load i64, ptr %t2504
  %t2506 = inttoptr i64 %t2505 to ptr
  %t2507 = musttail call fastcc i64 %t2506(i64 %t2502, i64 1, i64 %t2498, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2507
}

define fastcc i64 @"scheme.base:code_673"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2508 = icmp eq i64 %argc, 0
  br i1 %t2508, label %argok657, label %arityerr656
arityerr656:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok657:
  %t2509 = and i64 %self, -8
  %t2510 = inttoptr i64 %t2509 to ptr
  %t2511 = getelementptr i64, ptr %t2510, i64 1
  %t2512 = load i64, ptr %t2511
  %t2513 = call i64 @rt_root(i64 %t2512)
  store i64 %t2513, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code:raise-continuable"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2514 = icmp eq i64 %argc, 1
  br i1 %t2514, label %argok659, label %arityerr658
arityerr658:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.216)
  unreachable
argok659:
  %t2515 = load i64, ptr @"scheme.base:*handlers*"
  %t2516 = call i64 @rt_null_p(i64 %t2515)
  %t2517 = icmp ne i64 %t2516, 1
  br i1 %t2517, label %then660, label %else661
then660:
  %t2518 = call i64 @rt_raise(i64 %a0)
  ret i64 %t2518
else661:
  %t2519 = load i64, ptr @"scheme.base:*handlers*"
  %t2520 = call i64 @rt_car(i64 %t2519)
  %t2521 = load i64, ptr @"scheme.base:*handlers*"
  %t2522 = call ptr @rt_alloc_words(i64 2)
  %t2523 = ptrtoint ptr %t2522 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_669" to i64), ptr %t2522
  %t2524 = getelementptr i64, ptr %t2522, i64 1
  store i64 %t2521, ptr %t2524
  %t2525 = or i64 %t2523, 4
  %t2526 = call ptr @rt_alloc_words(i64 3)
  %t2527 = ptrtoint ptr %t2526 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_671" to i64), ptr %t2526
  %t2528 = getelementptr i64, ptr %t2526, i64 1
  store i64 %t2520, ptr %t2528
  %t2529 = getelementptr i64, ptr %t2526, i64 2
  store i64 %a0, ptr %t2529
  %t2530 = or i64 %t2527, 4
  %t2531 = call ptr @rt_alloc_words(i64 2)
  %t2532 = ptrtoint ptr %t2531 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_673" to i64), ptr %t2531
  %t2533 = getelementptr i64, ptr %t2531, i64 1
  store i64 %t2521, ptr %t2533
  %t2534 = or i64 %t2532, 4
  %t2535 = load i64, ptr @"emit.internal:dynamic-wind"
  %t2536 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t2535, i64 3, i64 %t2525, i64 %t2530, i64 %t2534, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2536
}

define fastcc i64 @"scheme.base:code:features"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2540 = icmp eq i64 %argc, 0
  br i1 %t2540, label %argok663, label %arityerr662
arityerr662:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.218)
  unreachable
argok663:
  %t2541 = call i64 @rt_cons(i64 17, i64 17)
  %t2542 = load i64, ptr @.sym.slot.220
  %t2543 = icmp eq i64 %t2542, 0
  br i1 %t2543, label %intern664, label %interned665
intern664:
  %t2544 = call i64 @rt_intern(ptr @.str.sym.219)
  store i64 %t2544, ptr @.sym.slot.220
  br label %interned665
interned665:
  %t2545 = phi i64 [ %t2542, %argok663 ], [ %t2544, %intern664 ]
  %t2546 = call i64 @rt_set_car(i64 %t2541, i64 %t2545)
  %t2547 = call i64 @rt_cons(i64 17, i64 17)
  %t2548 = load i64, ptr @.sym.slot.222
  %t2549 = icmp eq i64 %t2548, 0
  br i1 %t2549, label %intern666, label %interned667
intern666:
  %t2550 = call i64 @rt_intern(ptr @.str.sym.221)
  store i64 %t2550, ptr @.sym.slot.222
  br label %interned667
interned667:
  %t2551 = phi i64 [ %t2548, %interned665 ], [ %t2550, %intern666 ]
  %t2552 = call i64 @rt_set_car(i64 %t2547, i64 %t2551)
  %t2553 = call i64 @rt_cons(i64 17, i64 17)
  %t2554 = load i64, ptr @.sym.slot.224
  %t2555 = icmp eq i64 %t2554, 0
  br i1 %t2555, label %intern668, label %interned669
intern668:
  %t2556 = call i64 @rt_intern(ptr @.str.sym.223)
  store i64 %t2556, ptr @.sym.slot.224
  br label %interned669
interned669:
  %t2557 = phi i64 [ %t2554, %interned667 ], [ %t2556, %intern668 ]
  %t2558 = call i64 @rt_set_car(i64 %t2553, i64 %t2557)
  %t2559 = call i64 @rt_cons(i64 17, i64 17)
  %t2560 = load i64, ptr @.sym.slot.226
  %t2561 = icmp eq i64 %t2560, 0
  br i1 %t2561, label %intern670, label %interned671
intern670:
  %t2562 = call i64 @rt_intern(ptr @.str.sym.225)
  store i64 %t2562, ptr @.sym.slot.226
  br label %interned671
interned671:
  %t2563 = phi i64 [ %t2560, %interned669 ], [ %t2562, %intern670 ]
  %t2564 = call i64 @rt_set_car(i64 %t2559, i64 %t2563)
  %t2565 = call i64 @rt_cons(i64 17, i64 17)
  %t2566 = load i64, ptr @.sym.slot.228
  %t2567 = icmp eq i64 %t2566, 0
  br i1 %t2567, label %intern672, label %interned673
intern672:
  %t2568 = call i64 @rt_intern(ptr @.str.sym.227)
  store i64 %t2568, ptr @.sym.slot.228
  br label %interned673
interned673:
  %t2569 = phi i64 [ %t2566, %interned671 ], [ %t2568, %intern672 ]
  %t2570 = call i64 @rt_set_car(i64 %t2565, i64 %t2569)
  %t2571 = call i64 @rt_cons(i64 17, i64 17)
  %t2572 = load i64, ptr @.sym.slot.230
  %t2573 = icmp eq i64 %t2572, 0
  br i1 %t2573, label %intern674, label %interned675
intern674:
  %t2574 = call i64 @rt_intern(ptr @.str.sym.229)
  store i64 %t2574, ptr @.sym.slot.230
  br label %interned675
interned675:
  %t2575 = phi i64 [ %t2572, %interned673 ], [ %t2574, %intern674 ]
  %t2576 = call i64 @rt_set_car(i64 %t2571, i64 %t2575)
  %t2577 = call i64 @rt_cons(i64 17, i64 17)
  %t2578 = load i64, ptr @.sym.slot.232
  %t2579 = icmp eq i64 %t2578, 0
  br i1 %t2579, label %intern676, label %interned677
intern676:
  %t2580 = call i64 @rt_intern(ptr @.str.sym.231)
  store i64 %t2580, ptr @.sym.slot.232
  br label %interned677
interned677:
  %t2581 = phi i64 [ %t2578, %interned675 ], [ %t2580, %intern676 ]
  %t2582 = call i64 @rt_set_car(i64 %t2577, i64 %t2581)
  %t2583 = call i64 @rt_cons(i64 17, i64 17)
  %t2584 = load i64, ptr @.sym.slot.234
  %t2585 = icmp eq i64 %t2584, 0
  br i1 %t2585, label %intern678, label %interned679
intern678:
  %t2586 = call i64 @rt_intern(ptr @.str.sym.233)
  store i64 %t2586, ptr @.sym.slot.234
  br label %interned679
interned679:
  %t2587 = phi i64 [ %t2584, %interned677 ], [ %t2586, %intern678 ]
  %t2588 = call i64 @rt_set_car(i64 %t2583, i64 %t2587)
  %t2589 = call i64 @rt_cons(i64 17, i64 17)
  %t2590 = load i64, ptr @.sym.slot.236
  %t2591 = icmp eq i64 %t2590, 0
  br i1 %t2591, label %intern680, label %interned681
intern680:
  %t2592 = call i64 @rt_intern(ptr @.str.sym.235)
  store i64 %t2592, ptr @.sym.slot.236
  br label %interned681
interned681:
  %t2593 = phi i64 [ %t2590, %interned679 ], [ %t2592, %intern680 ]
  %t2594 = call i64 @rt_set_car(i64 %t2589, i64 %t2593)
  %t2595 = call i64 @rt_cons(i64 17, i64 17)
  %t2596 = load i64, ptr @.sym.slot.238
  %t2597 = icmp eq i64 %t2596, 0
  br i1 %t2597, label %intern682, label %interned683
intern682:
  %t2598 = call i64 @rt_intern(ptr @.str.sym.237)
  store i64 %t2598, ptr @.sym.slot.238
  br label %interned683
interned683:
  %t2599 = phi i64 [ %t2596, %interned681 ], [ %t2598, %intern682 ]
  %t2600 = call i64 @rt_set_car(i64 %t2595, i64 %t2599)
  %t2601 = call i64 @rt_cons(i64 17, i64 17)
  %t2602 = load i64, ptr @.sym.slot.240
  %t2603 = icmp eq i64 %t2602, 0
  br i1 %t2603, label %intern684, label %interned685
intern684:
  %t2604 = call i64 @rt_intern(ptr @.str.sym.239)
  store i64 %t2604, ptr @.sym.slot.240
  br label %interned685
interned685:
  %t2605 = phi i64 [ %t2602, %interned683 ], [ %t2604, %intern684 ]
  %t2606 = call i64 @rt_set_car(i64 %t2601, i64 %t2605)
  %t2607 = call i64 @rt_cons(i64 17, i64 17)
  %t2608 = load i64, ptr @.sym.slot.242
  %t2609 = icmp eq i64 %t2608, 0
  br i1 %t2609, label %intern686, label %interned687
intern686:
  %t2610 = call i64 @rt_intern(ptr @.str.sym.241)
  store i64 %t2610, ptr @.sym.slot.242
  br label %interned687
interned687:
  %t2611 = phi i64 [ %t2608, %interned685 ], [ %t2610, %intern686 ]
  %t2612 = call i64 @rt_set_car(i64 %t2607, i64 %t2611)
  %t2613 = call i64 @rt_cons(i64 17, i64 17)
  %t2614 = load i64, ptr @.sym.slot.244
  %t2615 = icmp eq i64 %t2614, 0
  br i1 %t2615, label %intern688, label %interned689
intern688:
  %t2616 = call i64 @rt_intern(ptr @.str.sym.243)
  store i64 %t2616, ptr @.sym.slot.244
  br label %interned689
interned689:
  %t2617 = phi i64 [ %t2614, %interned687 ], [ %t2616, %intern688 ]
  %t2618 = call i64 @rt_set_car(i64 %t2613, i64 %t2617)
  %t2619 = call i64 @rt_set_cdr(i64 %t2613, i64 2)
  %t2620 = call i64 @rt_set_cdr(i64 %t2607, i64 %t2613)
  %t2621 = call i64 @rt_set_cdr(i64 %t2601, i64 %t2607)
  %t2622 = call i64 @rt_set_cdr(i64 %t2595, i64 %t2601)
  %t2623 = call i64 @rt_set_cdr(i64 %t2589, i64 %t2595)
  %t2624 = call i64 @rt_set_cdr(i64 %t2583, i64 %t2589)
  %t2625 = call i64 @rt_set_cdr(i64 %t2577, i64 %t2583)
  %t2626 = call i64 @rt_set_cdr(i64 %t2571, i64 %t2577)
  %t2627 = call i64 @rt_set_cdr(i64 %t2565, i64 %t2571)
  %t2628 = call i64 @rt_set_cdr(i64 %t2559, i64 %t2565)
  %t2629 = call i64 @rt_set_cdr(i64 %t2553, i64 %t2559)
  %t2630 = call i64 @rt_set_cdr(i64 %t2547, i64 %t2553)
  %t2631 = call i64 @rt_set_cdr(i64 %t2541, i64 %t2547)
  %t2632 = call i64 @rt_platform_features()
  %t2633 = load i64, ptr @"scheme.base:append"
  call void @rt_check_callable(i64 %t2633)
  %t2634 = and i64 %t2633, -8
  %t2635 = inttoptr i64 %t2634 to ptr
  %t2636 = load i64, ptr %t2635
  %t2637 = inttoptr i64 %t2636 to ptr
  %t2638 = musttail call fastcc i64 %t2637(i64 %t2633, i64 2, i64 %t2541, i64 %t2632, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2638
}

define fastcc i64 @"scheme.base:code:error-object?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2642 = icmp eq i64 %argc, 1
  br i1 %t2642, label %argok691, label %arityerr690
arityerr690:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.246)
  unreachable
argok691:
  %t2643 = call i64 @rt_error_object_p(i64 %a0)
  ret i64 %t2643
}

define fastcc i64 @"scheme.base:code:error-object-message"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2647 = icmp eq i64 %argc, 1
  br i1 %t2647, label %argok693, label %arityerr692
arityerr692:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.248)
  unreachable
argok693:
  %t2648 = call i64 @rt_error_object_message(i64 %a0)
  ret i64 %t2648
}

define fastcc i64 @"scheme.base:code:error-object-irritants"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2652 = icmp eq i64 %argc, 1
  br i1 %t2652, label %argok695, label %arityerr694
arityerr694:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.250)
  unreachable
argok695:
  %t2653 = call i64 @rt_error_object_irritants(i64 %a0)
  ret i64 %t2653
}

define fastcc i64 @"scheme.base:code:read-error?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2657 = icmp eq i64 %argc, 1
  br i1 %t2657, label %argok697, label %arityerr696
arityerr696:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.252)
  unreachable
argok697:
  %t2658 = call i64 @rt_error_object_p(i64 %a0)
  %t2659 = icmp ne i64 %t2658, 1
  br i1 %t2659, label %then698, label %else699
then698:
  %t2660 = call i64 @rt_error_object_kind(i64 %a0)
  %t2661 = load i64, ptr @.sym.slot.201
  %t2662 = icmp eq i64 %t2661, 0
  br i1 %t2662, label %intern700, label %interned701
intern700:
  %t2663 = call i64 @rt_intern(ptr @.str.sym.200)
  store i64 %t2663, ptr @.sym.slot.201
  br label %interned701
interned701:
  %t2664 = phi i64 [ %t2661, %then698 ], [ %t2663, %intern700 ]
  %t2665 = call i64 @rt_eq_p(i64 %t2660, i64 %t2664)
  ret i64 %t2665
else699:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:file-error?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2669 = icmp eq i64 %argc, 1
  br i1 %t2669, label %argok703, label %arityerr702
arityerr702:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.254)
  unreachable
argok703:
  %t2670 = call i64 @rt_error_object_p(i64 %a0)
  %t2671 = icmp ne i64 %t2670, 1
  br i1 %t2671, label %then704, label %else705
then704:
  %t2672 = call i64 @rt_error_object_kind(i64 %a0)
  %t2673 = load i64, ptr @.sym.slot.256
  %t2674 = icmp eq i64 %t2673, 0
  br i1 %t2674, label %intern706, label %interned707
intern706:
  %t2675 = call i64 @rt_intern(ptr @.str.sym.255)
  store i64 %t2675, ptr @.sym.slot.256
  br label %interned707
interned707:
  %t2676 = phi i64 [ %t2673, %then704 ], [ %t2675, %intern706 ]
  %t2677 = call i64 @rt_eq_p(i64 %t2672, i64 %t2676)
  ret i64 %t2677
else705:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_698"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2681 = icmp eq i64 %argc, 1
  br i1 %t2681, label %argok709, label %arityerr708
arityerr708:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok709:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_700"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2682 = icmp eq i64 %argc, 1
  br i1 %t2682, label %argok711, label %arityerr710
arityerr710:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok711:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_702"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2683 = icmp sge i64 %argc, 0
  br i1 %t2683, label %argok713, label %arityerr712
arityerr712:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok713:
  %t2684 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2684
  %t2685 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2685
  %t2686 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2686
  %t2687 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2687
  %t2688 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2688
  %t2689 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2689
  %t2690 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2690
  %t2691 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2691
  %t2692 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t2693 = call i64 @rt_null_p(i64 %t2692)
  %t2694 = icmp ne i64 %t2693, 1
  br i1 %t2694, label %then714, label %else715
then714:
  %t2695 = and i64 %self, -8
  %t2696 = inttoptr i64 %t2695 to ptr
  %t2697 = getelementptr i64, ptr %t2696, i64 1
  %t2698 = load i64, ptr %t2697
  %t2699 = call i64 @rt_vector_ref(i64 %t2698, i64 0)
  ret i64 %t2699
else715:
  %t2700 = call i64 @rt_cdr(i64 %t2692)
  %t2701 = call i64 @rt_null_p(i64 %t2700)
  %t2702 = icmp ne i64 %t2701, 1
  br i1 %t2702, label %then716, label %else717
then716:
  %t2703 = and i64 %self, -8
  %t2704 = inttoptr i64 %t2703 to ptr
  %t2705 = getelementptr i64, ptr %t2704, i64 1
  %t2706 = load i64, ptr %t2705
  %t2707 = call i64 @rt_car(i64 %t2692)
  %t2708 = and i64 %self, -8
  %t2709 = inttoptr i64 %t2708 to ptr
  %t2710 = getelementptr i64, ptr %t2709, i64 2
  %t2711 = load i64, ptr %t2710
  call void @rt_check_callable(i64 %t2711)
  %t2712 = and i64 %t2711, -8
  %t2713 = inttoptr i64 %t2712 to ptr
  %t2714 = load i64, ptr %t2713
  %t2715 = inttoptr i64 %t2714 to ptr
  %t2716 = call fastcc i64%t2715(i64 %t2711, i64 1, i64 %t2707, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2717 = call i64 @rt_vector_set(i64 %t2706, i64 0, i64 %t2716)
  ret i64 %t2717
else717:
  %t2718 = and i64 %self, -8
  %t2719 = inttoptr i64 %t2718 to ptr
  %t2720 = getelementptr i64, ptr %t2719, i64 1
  %t2721 = load i64, ptr %t2720
  %t2722 = call i64 @rt_car(i64 %t2692)
  %t2723 = call i64 @rt_vector_set(i64 %t2721, i64 0, i64 %t2722)
  ret i64 %t2723
}

define fastcc i64 @"min-entry:$scheme.base$ccode_702"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2724 = call i64 @rt_null_p(i64 2)
  %t2725 = icmp ne i64 %t2724, 1
  br i1 %t2725, label %then718, label %else719
then718:
  %t2726 = and i64 %self, -8
  %t2727 = inttoptr i64 %t2726 to ptr
  %t2728 = getelementptr i64, ptr %t2727, i64 1
  %t2729 = load i64, ptr %t2728
  %t2730 = call i64 @rt_vector_ref(i64 %t2729, i64 0)
  ret i64 %t2730
else719:
  %t2731 = call i64 @rt_cdr(i64 2)
  %t2732 = call i64 @rt_null_p(i64 %t2731)
  %t2733 = icmp ne i64 %t2732, 1
  br i1 %t2733, label %then720, label %else721
then720:
  %t2734 = and i64 %self, -8
  %t2735 = inttoptr i64 %t2734 to ptr
  %t2736 = getelementptr i64, ptr %t2735, i64 1
  %t2737 = load i64, ptr %t2736
  %t2738 = call i64 @rt_car(i64 2)
  %t2739 = and i64 %self, -8
  %t2740 = inttoptr i64 %t2739 to ptr
  %t2741 = getelementptr i64, ptr %t2740, i64 2
  %t2742 = load i64, ptr %t2741
  call void @rt_check_callable(i64 %t2742)
  %t2743 = and i64 %t2742, -8
  %t2744 = inttoptr i64 %t2743 to ptr
  %t2745 = load i64, ptr %t2744
  %t2746 = inttoptr i64 %t2745 to ptr
  %t2747 = call fastcc i64%t2746(i64 %t2742, i64 1, i64 %t2738, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2748 = call i64 @rt_vector_set(i64 %t2737, i64 0, i64 %t2747)
  ret i64 %t2748
else721:
  %t2749 = and i64 %self, -8
  %t2750 = inttoptr i64 %t2749 to ptr
  %t2751 = getelementptr i64, ptr %t2750, i64 1
  %t2752 = load i64, ptr %t2751
  %t2753 = call i64 @rt_car(i64 2)
  %t2754 = call i64 @rt_vector_set(i64 %t2752, i64 0, i64 %t2753)
  ret i64 %t2754
}

define fastcc i64 @"scheme.base:code:make-parameter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2755 = icmp sge i64 %argc, 1
  br i1 %t2755, label %argok723, label %arityerr722
arityerr722:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.258)
  unreachable
argok723:
  %t2756 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2756
  %t2757 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2757
  %t2758 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2758
  %t2759 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2759
  %t2760 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2760
  %t2761 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2761
  %t2762 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2762
  %t2763 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2763
  %t2764 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t2765 = call i64 @rt_null_p(i64 %t2764)
  %t2766 = icmp ne i64 %t2765, 1
  br i1 %t2766, label %then724, label %else725
then724:
  %t2767 = ptrtoint ptr @"clo.scheme.base:code_698" to i64
  %t2768 = or i64 %t2767, 4
  br label %merge726
else725:
  %t2769 = call i64 @rt_car(i64 %t2764)
  br label %merge726
merge726:
  %t2770 = phi i64 [ %t2768, %then724 ], [ %t2769, %else725 ]
  %t2771 = call i64 @rt_make_vector(i64 8, i64 0)
  %t2772 = call i64 @rt_null_p(i64 %t2764)
  %t2773 = icmp ne i64 %t2772, 1
  br i1 %t2773, label %then727, label %else728
then727:
  %t2774 = ptrtoint ptr @"clo.scheme.base:code_700" to i64
  %t2775 = or i64 %t2774, 4
  br label %merge729
else728:
  %t2776 = call i64 @rt_car(i64 %t2764)
  br label %merge729
merge729:
  %t2777 = phi i64 [ %t2775, %then727 ], [ %t2776, %else728 ]
  call void @rt_check_callable(i64 %t2777)
  %t2778 = and i64 %t2777, -8
  %t2779 = inttoptr i64 %t2778 to ptr
  %t2780 = load i64, ptr %t2779
  %t2781 = inttoptr i64 %t2780 to ptr
  %t2782 = call fastcc i64%t2781(i64 %t2777, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2783 = call i64 @rt_vector_set(i64 %t2771, i64 0, i64 %t2782)
  %t2784 = call ptr @rt_alloc_words(i64 3)
  %t2785 = ptrtoint ptr %t2784 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_702" to i64), ptr %t2784
  %t2786 = getelementptr i64, ptr %t2784, i64 1
  store i64 %t2771, ptr %t2786
  %t2787 = getelementptr i64, ptr %t2784, i64 2
  store i64 %t2770, ptr %t2787
  %t2788 = or i64 %t2785, 4
  ret i64 %t2788
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmake-parameter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2789 = call i64 @rt_null_p(i64 2)
  %t2790 = icmp ne i64 %t2789, 1
  br i1 %t2790, label %then730, label %else731
then730:
  %t2791 = ptrtoint ptr @"clo.scheme.base:code_698" to i64
  %t2792 = or i64 %t2791, 4
  br label %merge732
else731:
  %t2793 = call i64 @rt_car(i64 2)
  br label %merge732
merge732:
  %t2794 = phi i64 [ %t2792, %then730 ], [ %t2793, %else731 ]
  %t2795 = call i64 @rt_make_vector(i64 8, i64 0)
  %t2796 = call i64 @rt_null_p(i64 2)
  %t2797 = icmp ne i64 %t2796, 1
  br i1 %t2797, label %then733, label %else734
then733:
  %t2798 = ptrtoint ptr @"clo.scheme.base:code_700" to i64
  %t2799 = or i64 %t2798, 4
  br label %merge735
else734:
  %t2800 = call i64 @rt_car(i64 2)
  br label %merge735
merge735:
  %t2801 = phi i64 [ %t2799, %then733 ], [ %t2800, %else734 ]
  call void @rt_check_callable(i64 %t2801)
  %t2802 = and i64 %t2801, -8
  %t2803 = inttoptr i64 %t2802 to ptr
  %t2804 = load i64, ptr %t2803
  %t2805 = inttoptr i64 %t2804 to ptr
  %t2806 = call fastcc i64%t2805(i64 %t2801, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2807 = call i64 @rt_vector_set(i64 %t2795, i64 0, i64 %t2806)
  %t2808 = call ptr @rt_alloc_words(i64 3)
  %t2809 = ptrtoint ptr %t2808 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_702" to i64), ptr %t2808
  %t2810 = getelementptr i64, ptr %t2808, i64 1
  store i64 %t2795, ptr %t2810
  %t2811 = getelementptr i64, ptr %t2808, i64 2
  store i64 %t2794, ptr %t2811
  %t2812 = or i64 %t2809, 4
  ret i64 %t2812
}

define fastcc i64 @"scheme.base:code_714"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2816 = icmp eq i64 %argc, 1
  br i1 %t2816, label %argok737, label %arityerr736
arityerr736:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok737:
  call void @rt_check_callable(i64 %a0)
  %t2817 = and i64 %a0, -8
  %t2818 = inttoptr i64 %t2817 to ptr
  %t2819 = load i64, ptr %t2818
  %t2820 = inttoptr i64 %t2819 to ptr
  %t2821 = musttail call fastcc i64 %t2820(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2821
}

define fastcc i64 @"scheme.base:code_718"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2822 = icmp eq i64 %argc, 2
  br i1 %t2822, label %argok739, label %arityerr738
arityerr738:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok739:
  call void @rt_check_callable(i64 %a0)
  %t2823 = and i64 %a0, -8
  %t2824 = inttoptr i64 %t2823 to ptr
  %t2825 = load i64, ptr %t2824
  %t2826 = inttoptr i64 %t2825 to ptr
  %t2827 = musttail call fastcc i64 %t2826(i64 %a0, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2827
}

define fastcc i64 @"scheme.base:code_716"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2828 = icmp eq i64 %argc, 0
  br i1 %t2828, label %argok741, label %arityerr740
arityerr740:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok741:
  %t2829 = ptrtoint ptr @"clo.scheme.base:code_718" to i64
  %t2830 = or i64 %t2829, 4
  %t2831 = and i64 %self, -8
  %t2832 = inttoptr i64 %t2831 to ptr
  %t2833 = getelementptr i64, ptr %t2832, i64 1
  %t2834 = load i64, ptr %t2833
  %t2835 = and i64 %self, -8
  %t2836 = inttoptr i64 %t2835 to ptr
  %t2837 = getelementptr i64, ptr %t2836, i64 2
  %t2838 = load i64, ptr %t2837
  %t2839 = load i64, ptr @"scheme.base:for-each"
  call void @rt_check_callable(i64 %t2839)
  %t2840 = and i64 %t2839, -8
  %t2841 = inttoptr i64 %t2840 to ptr
  %t2842 = load i64, ptr %t2841
  %t2843 = inttoptr i64 %t2842 to ptr
  %t2844 = musttail call fastcc i64 %t2843(i64 %t2839, i64 3, i64 %t2830, i64 %t2834, i64 %t2838, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2844
}

define fastcc i64 @"scheme.base:code_722"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2845 = icmp eq i64 %argc, 2
  br i1 %t2845, label %argok743, label %arityerr742
arityerr742:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok743:
  call void @rt_check_callable(i64 %a0)
  %t2846 = and i64 %a0, -8
  %t2847 = inttoptr i64 %t2846 to ptr
  %t2848 = load i64, ptr %t2847
  %t2849 = inttoptr i64 %t2848 to ptr
  %t2850 = musttail call fastcc i64 %t2849(i64 %a0, i64 2, i64 %a1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2850
}

define fastcc i64 @"scheme.base:code_720"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2851 = icmp eq i64 %argc, 0
  br i1 %t2851, label %argok745, label %arityerr744
arityerr744:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok745:
  %t2852 = ptrtoint ptr @"clo.scheme.base:code_722" to i64
  %t2853 = or i64 %t2852, 4
  %t2854 = and i64 %self, -8
  %t2855 = inttoptr i64 %t2854 to ptr
  %t2856 = getelementptr i64, ptr %t2855, i64 1
  %t2857 = load i64, ptr %t2856
  %t2858 = and i64 %self, -8
  %t2859 = inttoptr i64 %t2858 to ptr
  %t2860 = getelementptr i64, ptr %t2859, i64 2
  %t2861 = load i64, ptr %t2860
  %t2862 = load i64, ptr @"scheme.base:for-each"
  call void @rt_check_callable(i64 %t2862)
  %t2863 = and i64 %t2862, -8
  %t2864 = inttoptr i64 %t2863 to ptr
  %t2865 = load i64, ptr %t2864
  %t2866 = inttoptr i64 %t2865 to ptr
  %t2867 = musttail call fastcc i64 %t2866(i64 %t2862, i64 3, i64 %t2853, i64 %t2857, i64 %t2861, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2867
}

define fastcc i64 @"scheme.base:code:with-parameters"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2868 = icmp eq i64 %argc, 3
  br i1 %t2868, label %argok747, label %arityerr746
arityerr746:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.260)
  unreachable
argok747:
  %t2869 = ptrtoint ptr @"clo.scheme.base:code_714" to i64
  %t2870 = or i64 %t2869, 4
  %t2871 = load i64, ptr @"scheme.base:map"
  call void @rt_check_callable(i64 %t2871)
  %t2872 = and i64 %t2871, -8
  %t2873 = inttoptr i64 %t2872 to ptr
  %t2874 = load i64, ptr %t2873
  %t2875 = inttoptr i64 %t2874 to ptr
  %t2876 = call fastcc i64%t2875(i64 %t2871, i64 2, i64 %t2870, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2877 = call ptr @rt_alloc_words(i64 3)
  %t2878 = ptrtoint ptr %t2877 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_716" to i64), ptr %t2877
  %t2879 = getelementptr i64, ptr %t2877, i64 1
  store i64 %a0, ptr %t2879
  %t2880 = getelementptr i64, ptr %t2877, i64 2
  store i64 %a1, ptr %t2880
  %t2881 = or i64 %t2878, 4
  %t2882 = call ptr @rt_alloc_words(i64 3)
  %t2883 = ptrtoint ptr %t2882 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_720" to i64), ptr %t2882
  %t2884 = getelementptr i64, ptr %t2882, i64 1
  store i64 %a0, ptr %t2884
  %t2885 = getelementptr i64, ptr %t2882, i64 2
  store i64 %t2876, ptr %t2885
  %t2886 = or i64 %t2883, 4
  %t2887 = load i64, ptr @"emit.internal:dynamic-wind"
  %t2888 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t2887, i64 3, i64 %t2881, i64 %a2, i64 %t2886, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2888
}

define fastcc i64 @"scheme.base:code_730"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2892 = icmp eq i64 %argc, 2
  br i1 %t2892, label %argok749, label %arityerr748
arityerr748:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.262)
  unreachable
argok749:
  %t2893 = call i64 @rt_null_p(i64 %a0)
  %t2894 = icmp ne i64 %t2893, 1
  br i1 %t2894, label %then750, label %else751
then750:
  %t2895 = and i64 %self, -8
  %t2896 = inttoptr i64 %t2895 to ptr
  %t2897 = getelementptr i64, ptr %t2896, i64 1
  %t2898 = load i64, ptr %t2897
  ret i64 %t2898
else751:
  %t2899 = and i64 %self, -8
  %t2900 = inttoptr i64 %t2899 to ptr
  %t2901 = getelementptr i64, ptr %t2900, i64 1
  %t2902 = load i64, ptr %t2901
  %t2903 = call i64 @rt_car(i64 %a0)
  %t2904 = call i64 @rt_vector_set(i64 %t2902, i64 %a1, i64 %t2903)
  %t2905 = call i64 @rt_cdr(i64 %a0)
  %t2906 = or i64 %a1, 8
  %t2907 = and i64 %t2906, 7
  %t2908 = icmp eq i64 %t2907, 0
  br i1 %t2908, label %fixfast752, label %fixslow753
fixfast752:
  %t2909 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t2910 = extractvalue {i64, i1} %t2909, 0
  %t2911 = extractvalue {i64, i1} %t2909, 1
  br i1 %t2911, label %fixslow753, label %fixmerge754
fixslow753:
  %t2912 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge754
fixmerge754:
  %t2913 = phi i64 [ %t2910, %fixfast752 ], [ %t2912, %fixslow753 ]
  %t2914 = musttail call fastcc i64 @"scheme.base:code_730"(i64 %self, i64 2, i64 %t2905, i64 %t2913, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2914
}

define fastcc i64 @"scheme.base:code:list->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2915 = icmp eq i64 %argc, 1
  br i1 %t2915, label %argok756, label %arityerr755
arityerr755:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.264)
  unreachable
argok756:
  %t2916 = load i64, ptr @"scheme.base:length"
  call void @rt_check_callable(i64 %t2916)
  %t2917 = and i64 %t2916, -8
  %t2918 = inttoptr i64 %t2917 to ptr
  %t2919 = load i64, ptr %t2918
  %t2920 = inttoptr i64 %t2919 to ptr
  %t2921 = call fastcc i64%t2920(i64 %t2916, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2922 = call i64 @rt_make_vector(i64 %t2921, i64 0)
  %t2923 = call ptr @rt_alloc_words(i64 3)
  %t2924 = ptrtoint ptr %t2923 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_730" to i64), ptr %t2923
  %t2925 = or i64 %t2924, 4
  %t2926 = getelementptr i64, ptr %t2923, i64 1
  store i64 %t2922, ptr %t2926
  %t2927 = getelementptr i64, ptr %t2923, i64 2
  store i64 %t2925, ptr %t2927
  %t2928 = musttail call fastcc i64 @"scheme.base:code_730"(i64 %t2925, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2928
}

define fastcc i64 @"scheme.base:code:vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2932 = icmp sge i64 %argc, 0
  br i1 %t2932, label %argok758, label %arityerr757
arityerr757:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.266)
  unreachable
argok758:
  %t2933 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2933
  %t2934 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2934
  %t2935 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2935
  %t2936 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2936
  %t2937 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2937
  %t2938 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2938
  %t2939 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2939
  %t2940 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2940
  %t2941 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t2942 = load i64, ptr @"scheme.base:list->vector"
  call void @rt_check_callable(i64 %t2942)
  %t2943 = and i64 %t2942, -8
  %t2944 = inttoptr i64 %t2943 to ptr
  %t2945 = load i64, ptr %t2944
  %t2946 = inttoptr i64 %t2945 to ptr
  %t2947 = musttail call fastcc i64 %t2946(i64 %t2942, i64 1, i64 %t2941, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2947
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2948 = load i64, ptr @"scheme.base:list->vector"
  call void @rt_check_callable(i64 %t2948)
  %t2949 = and i64 %t2948, -8
  %t2950 = inttoptr i64 %t2949 to ptr
  %t2951 = load i64, ptr %t2950
  %t2952 = inttoptr i64 %t2951 to ptr
  %t2953 = musttail call fastcc i64 %t2952(i64 %t2948, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2953
}

define fastcc i64 @"scheme.base:code:bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2957 = icmp sge i64 %argc, 0
  br i1 %t2957, label %argok760, label %arityerr759
arityerr759:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.268)
  unreachable
argok760:
  %t2958 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2958
  %t2959 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2959
  %t2960 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2960
  %t2961 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2961
  %t2962 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2962
  %t2963 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2963
  %t2964 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2964
  %t2965 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2965
  %t2966 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t2967 = load i64, ptr @"emit.internal:list->bytevector"
  %t2968 = musttail call fastcc i64 @"emit.internal:code:list->bytevector"(i64 %t2967, i64 1, i64 %t2966, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2968
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2969 = load i64, ptr @"emit.internal:list->bytevector"
  %t2970 = musttail call fastcc i64 @"emit.internal:code:list->bytevector"(i64 %t2969, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2970
}

define fastcc i64 @"scheme.base:code:rng-start"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2974 = icmp eq i64 %argc, 1
  br i1 %t2974, label %argok762, label %arityerr761
arityerr761:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.270)
  unreachable
argok762:
  %t2975 = call i64 @rt_pair_p(i64 %a0)
  %t2976 = icmp ne i64 %t2975, 1
  br i1 %t2976, label %then763, label %else764
then763:
  %t2977 = call i64 @rt_car(i64 %a0)
  ret i64 %t2977
else764:
  ret i64 0
}

define fastcc i64 @"scheme.base:code:rng-end"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2981 = icmp eq i64 %argc, 2
  br i1 %t2981, label %argok766, label %arityerr765
arityerr765:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.272)
  unreachable
argok766:
  %t2982 = call i64 @rt_pair_p(i64 %a0)
  %t2983 = icmp ne i64 %t2982, 1
  br i1 %t2983, label %then767, label %else768
then767:
  %t2984 = call i64 @rt_cdr(i64 %a0)
  %t2985 = call i64 @rt_pair_p(i64 %t2984)
  br label %merge769
else768:
  br label %merge769
merge769:
  %t2986 = phi i64 [ %t2985, %then767 ], [ 1, %else768 ]
  %t2987 = icmp ne i64 %t2986, 1
  br i1 %t2987, label %then770, label %else771
then770:
  %t2988 = call i64 @rt_cdr(i64 %a0)
  %t2989 = call i64 @rt_car(i64 %t2988)
  ret i64 %t2989
else771:
  ret i64 %a1
}

define fastcc i64 @"scheme.base:code:rng-check"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2993 = icmp eq i64 %argc, 4
  br i1 %t2993, label %argok773, label %arityerr772
arityerr772:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.274)
  unreachable
argok773:
  %t2994 = or i64 0, %a1
  %t2995 = and i64 %t2994, 7
  %t2996 = icmp eq i64 %t2995, 0
  br i1 %t2996, label %fixfast774, label %fixslow775
fixfast774:
  %t2997 = icmp slt i64 0, %a1
  %t2998 = select i1 %t2997, i64 257, i64 1
  br label %fixmerge776
fixslow775:
  %t2999 = call i64 @rt_lt(i64 0, i64 %a1)
  br label %fixmerge776
fixmerge776:
  %t3000 = phi i64 [ %t2998, %fixfast774 ], [ %t2999, %fixslow775 ]
  %t3001 = icmp ne i64 %t3000, 1
  br i1 %t3001, label %then777, label %else778
then777:
  br label %merge779
else778:
  %t3002 = or i64 0, %a1
  %t3003 = and i64 %t3002, 7
  %t3004 = icmp eq i64 %t3003, 0
  br i1 %t3004, label %fixfast780, label %fixslow781
fixfast780:
  %t3005 = icmp eq i64 0, %a1
  %t3006 = select i1 %t3005, i64 257, i64 1
  br label %fixmerge782
fixslow781:
  %t3007 = call i64 @rt_num_eq(i64 0, i64 %a1)
  br label %fixmerge782
fixmerge782:
  %t3008 = phi i64 [ %t3006, %fixfast780 ], [ %t3007, %fixslow781 ]
  br label %merge779
merge779:
  %t3009 = phi i64 [ 257, %then777 ], [ %t3008, %fixmerge782 ]
  %t3010 = icmp ne i64 %t3009, 1
  br i1 %t3010, label %then783, label %else784
then783:
  %t3011 = or i64 %a1, %a2
  %t3012 = and i64 %t3011, 7
  %t3013 = icmp eq i64 %t3012, 0
  br i1 %t3013, label %fixfast786, label %fixslow787
fixfast786:
  %t3014 = icmp slt i64 %a1, %a2
  %t3015 = select i1 %t3014, i64 257, i64 1
  br label %fixmerge788
fixslow787:
  %t3016 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge788
fixmerge788:
  %t3017 = phi i64 [ %t3015, %fixfast786 ], [ %t3016, %fixslow787 ]
  %t3018 = icmp ne i64 %t3017, 1
  br i1 %t3018, label %then789, label %else790
then789:
  br label %merge791
else790:
  %t3019 = or i64 %a1, %a2
  %t3020 = and i64 %t3019, 7
  %t3021 = icmp eq i64 %t3020, 0
  br i1 %t3021, label %fixfast792, label %fixslow793
fixfast792:
  %t3022 = icmp eq i64 %a1, %a2
  %t3023 = select i1 %t3022, i64 257, i64 1
  br label %fixmerge794
fixslow793:
  %t3024 = call i64 @rt_num_eq(i64 %a1, i64 %a2)
  br label %fixmerge794
fixmerge794:
  %t3025 = phi i64 [ %t3023, %fixfast792 ], [ %t3024, %fixslow793 ]
  br label %merge791
merge791:
  %t3026 = phi i64 [ 257, %then789 ], [ %t3025, %fixmerge794 ]
  %t3027 = icmp ne i64 %t3026, 1
  br i1 %t3027, label %then795, label %else796
then795:
  %t3028 = or i64 %a2, %a3
  %t3029 = and i64 %t3028, 7
  %t3030 = icmp eq i64 %t3029, 0
  br i1 %t3030, label %fixfast798, label %fixslow799
fixfast798:
  %t3031 = icmp slt i64 %a2, %a3
  %t3032 = select i1 %t3031, i64 257, i64 1
  br label %fixmerge800
fixslow799:
  %t3033 = call i64 @rt_lt(i64 %a2, i64 %a3)
  br label %fixmerge800
fixmerge800:
  %t3034 = phi i64 [ %t3032, %fixfast798 ], [ %t3033, %fixslow799 ]
  %t3035 = icmp ne i64 %t3034, 1
  br i1 %t3035, label %then801, label %else802
then801:
  br label %merge803
else802:
  %t3036 = or i64 %a2, %a3
  %t3037 = and i64 %t3036, 7
  %t3038 = icmp eq i64 %t3037, 0
  br i1 %t3038, label %fixfast804, label %fixslow805
fixfast804:
  %t3039 = icmp eq i64 %a2, %a3
  %t3040 = select i1 %t3039, i64 257, i64 1
  br label %fixmerge806
fixslow805:
  %t3041 = call i64 @rt_num_eq(i64 %a2, i64 %a3)
  br label %fixmerge806
fixmerge806:
  %t3042 = phi i64 [ %t3040, %fixfast804 ], [ %t3041, %fixslow805 ]
  br label %merge803
merge803:
  %t3043 = phi i64 [ 257, %then801 ], [ %t3042, %fixmerge806 ]
  br label %merge797
else796:
  br label %merge797
merge797:
  %t3044 = phi i64 [ %t3043, %merge803 ], [ 1, %else796 ]
  br label %merge785
else784:
  br label %merge785
merge785:
  %t3045 = phi i64 [ %t3044, %merge797 ], [ 1, %else784 ]
  %t3046 = icmp ne i64 %t3045, 1
  br i1 %t3046, label %then807, label %else808
then807:
  ret i64 257
else808:
  %t3047 = call i64 @rt_make_string(ptr @.str.lit.275, i64 19)
  %t3048 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t3048)
  %t3049 = and i64 %t3048, -8
  %t3050 = inttoptr i64 %t3049 to ptr
  %t3051 = load i64, ptr %t3050
  %t3052 = inttoptr i64 %t3051 to ptr
  %t3053 = musttail call fastcc i64 %t3052(i64 %t3048, i64 5, i64 %t3047, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3053
}

define fastcc i64 @"scheme.base:code:assv"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3057 = icmp eq i64 %argc, 2
  br i1 %t3057, label %argok810, label %arityerr809
arityerr809:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.277)
  unreachable
argok810:
  %t3058 = call i64 @rt_null_p(i64 %a1)
  %t3059 = icmp ne i64 %t3058, 1
  br i1 %t3059, label %then811, label %else812
then811:
  ret i64 1
else812:
  %t3060 = call i64 @rt_car(i64 %a1)
  %t3061 = call i64 @rt_car(i64 %t3060)
  %t3062 = call i64 @rt_eqv_p(i64 %a0, i64 %t3061)
  %t3063 = icmp ne i64 %t3062, 1
  br i1 %t3063, label %then813, label %else814
then813:
  %t3064 = call i64 @rt_car(i64 %a1)
  ret i64 %t3064
else814:
  %t3065 = call i64 @rt_cdr(i64 %a1)
  %t3066 = load i64, ptr @"scheme.base:assv"
  call void @rt_check_callable(i64 %t3066)
  %t3067 = and i64 %t3066, -8
  %t3068 = inttoptr i64 %t3067 to ptr
  %t3069 = load i64, ptr %t3068
  %t3070 = inttoptr i64 %t3069 to ptr
  %t3071 = musttail call fastcc i64 %t3070(i64 %t3066, i64 2, i64 %a0, i64 %t3065, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3071
}

define fastcc i64 @"scheme.base:code_764"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3075 = icmp eq i64 %argc, 2
  br i1 %t3075, label %argok816, label %arityerr815
arityerr815:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.279)
  unreachable
argok816:
  %t3076 = call i64 @rt_pair_p(i64 %a1)
  %t3077 = icmp ne i64 %t3076, 1
  br i1 %t3077, label %then817, label %else818
then817:
  %t3078 = call i64 @rt_car(i64 %a1)
  %t3079 = call i64 @rt_cdr(i64 %a1)
  %t3080 = call i64 @rt_cons(i64 %t3078, i64 %t3079)
  %t3081 = call i64 @rt_set_cdr(i64 %a0, i64 %t3080)
  %t3082 = call i64 @rt_cdr(i64 %a1)
  %t3083 = musttail call fastcc i64 @"scheme.base:code_764"(i64 %self, i64 2, i64 %t3080, i64 %t3082, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3083
else818:
  %t3084 = and i64 %self, -8
  %t3085 = inttoptr i64 %t3084 to ptr
  %t3086 = getelementptr i64, ptr %t3085, i64 2
  %t3087 = load i64, ptr %t3086
  ret i64 %t3087
}

define fastcc i64 @"scheme.base:code:list-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3088 = icmp eq i64 %argc, 1
  br i1 %t3088, label %argok820, label %arityerr819
arityerr819:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.281)
  unreachable
argok820:
  %t3089 = call i64 @rt_pair_p(i64 %a0)
  %t3090 = icmp ne i64 %t3089, 1
  br i1 %t3090, label %then821, label %else822
then821:
  %t3091 = call i64 @rt_car(i64 %a0)
  %t3092 = call i64 @rt_cdr(i64 %a0)
  %t3093 = call i64 @rt_cons(i64 %t3091, i64 %t3092)
  %t3094 = call ptr @rt_alloc_words(i64 3)
  %t3095 = ptrtoint ptr %t3094 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_764" to i64), ptr %t3094
  %t3096 = or i64 %t3095, 4
  %t3097 = getelementptr i64, ptr %t3094, i64 1
  store i64 %t3096, ptr %t3097
  %t3098 = getelementptr i64, ptr %t3094, i64 2
  store i64 %t3093, ptr %t3098
  %t3099 = call i64 @rt_cdr(i64 %a0)
  %t3100 = musttail call fastcc i64 @"scheme.base:code_764"(i64 %t3096, i64 2, i64 %t3093, i64 %t3099, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3100
else822:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:boolean=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3104 = icmp sge i64 %argc, 2
  br i1 %t3104, label %argok824, label %arityerr823
arityerr823:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.283)
  unreachable
argok824:
  %t3105 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3105
  %t3106 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3106
  %t3107 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3107
  %t3108 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3108
  %t3109 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3109
  %t3110 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3110
  %t3111 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3111
  %t3112 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3112
  %t3113 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t3114 = call i64 @rt_cons(i64 %a1, i64 %t3113)
  %t3115 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3115)
  %t3116 = and i64 %t3115, -8
  %t3117 = inttoptr i64 %t3116 to ptr
  %t3118 = load i64, ptr %t3117
  %t3119 = inttoptr i64 %t3118 to ptr
  %t3120 = musttail call fastcc i64 %t3119(i64 %t3115, i64 2, i64 %a0, i64 %t3114, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3120
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cboolean=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3121 = call i64 @rt_cons(i64 %a1, i64 2)
  %t3122 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3122)
  %t3123 = and i64 %t3122, -8
  %t3124 = inttoptr i64 %t3123 to ptr
  %t3125 = load i64, ptr %t3124
  %t3126 = inttoptr i64 %t3125 to ptr
  %t3127 = musttail call fastcc i64 %t3126(i64 %t3122, i64 2, i64 %a0, i64 %t3121, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3127
}

define fastcc i64 @"scheme.base:code:symbol=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3131 = icmp sge i64 %argc, 2
  br i1 %t3131, label %argok826, label %arityerr825
arityerr825:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.285)
  unreachable
argok826:
  %t3132 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3132
  %t3133 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3133
  %t3134 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3134
  %t3135 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3135
  %t3136 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3136
  %t3137 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3137
  %t3138 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3138
  %t3139 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3139
  %t3140 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t3141 = call i64 @rt_cons(i64 %a1, i64 %t3140)
  %t3142 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3142)
  %t3143 = and i64 %t3142, -8
  %t3144 = inttoptr i64 %t3143 to ptr
  %t3145 = load i64, ptr %t3144
  %t3146 = inttoptr i64 %t3145 to ptr
  %t3147 = musttail call fastcc i64 %t3146(i64 %t3142, i64 2, i64 %a0, i64 %t3141, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3147
}

define fastcc i64 @"min-entry:$scheme.base$ccode$csymbol=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3148 = call i64 @rt_cons(i64 %a1, i64 2)
  %t3149 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3149)
  %t3150 = and i64 %t3149, -8
  %t3151 = inttoptr i64 %t3150 to ptr
  %t3152 = load i64, ptr %t3151
  %t3153 = inttoptr i64 %t3152 to ptr
  %t3154 = musttail call fastcc i64 %t3153(i64 %t3149, i64 2, i64 %a0, i64 %t3148, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3154
}

define fastcc i64 @"scheme.base:code:eqv-chain?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3158 = icmp eq i64 %argc, 2
  br i1 %t3158, label %argok828, label %arityerr827
arityerr827:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.287)
  unreachable
argok828:
  %t3159 = call i64 @rt_null_p(i64 %a1)
  %t3160 = icmp ne i64 %t3159, 1
  br i1 %t3160, label %then829, label %else830
then829:
  ret i64 257
else830:
  %t3161 = call i64 @rt_car(i64 %a1)
  %t3162 = call i64 @rt_eqv_p(i64 %a0, i64 %t3161)
  %t3163 = icmp ne i64 %t3162, 1
  br i1 %t3163, label %then831, label %else832
then831:
  %t3164 = call i64 @rt_car(i64 %a1)
  %t3165 = call i64 @rt_cdr(i64 %a1)
  %t3166 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3166)
  %t3167 = and i64 %t3166, -8
  %t3168 = inttoptr i64 %t3167 to ptr
  %t3169 = load i64, ptr %t3168
  %t3170 = inttoptr i64 %t3169 to ptr
  %t3171 = musttail call fastcc i64 %t3170(i64 %t3166, i64 2, i64 %t3164, i64 %t3165, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3171
else832:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_800"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3175 = icmp eq i64 %argc, 1
  br i1 %t3175, label %argok834, label %arityerr833
arityerr833:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.289)
  unreachable
argok834:
  %t3176 = and i64 %self, -8
  %t3177 = inttoptr i64 %t3176 to ptr
  %t3178 = getelementptr i64, ptr %t3177, i64 1
  %t3179 = load i64, ptr %t3178
  %t3180 = or i64 %a0, %t3179
  %t3181 = and i64 %t3180, 7
  %t3182 = icmp eq i64 %t3181, 0
  br i1 %t3182, label %fixfast835, label %fixslow836
fixfast835:
  %t3183 = icmp eq i64 %a0, %t3179
  %t3184 = select i1 %t3183, i64 257, i64 1
  br label %fixmerge837
fixslow836:
  %t3185 = call i64 @rt_num_eq(i64 %a0, i64 %t3179)
  br label %fixmerge837
fixmerge837:
  %t3186 = phi i64 [ %t3184, %fixfast835 ], [ %t3185, %fixslow836 ]
  %t3187 = icmp ne i64 %t3186, 1
  br i1 %t3187, label %then838, label %else839
then838:
  %t3188 = and i64 %self, -8
  %t3189 = inttoptr i64 %t3188 to ptr
  %t3190 = getelementptr i64, ptr %t3189, i64 2
  %t3191 = load i64, ptr %t3190
  %t3192 = or i64 %a0, %t3191
  %t3193 = and i64 %t3192, 7
  %t3194 = icmp eq i64 %t3193, 0
  br i1 %t3194, label %fixfast841, label %fixslow842
fixfast841:
  %t3195 = icmp eq i64 %a0, %t3191
  %t3196 = select i1 %t3195, i64 257, i64 1
  br label %fixmerge843
fixslow842:
  %t3197 = call i64 @rt_num_eq(i64 %a0, i64 %t3191)
  br label %fixmerge843
fixmerge843:
  %t3198 = phi i64 [ %t3196, %fixfast841 ], [ %t3197, %fixslow842 ]
  br label %merge840
else839:
  br label %merge840
merge840:
  %t3199 = phi i64 [ %t3198, %fixmerge843 ], [ 1, %else839 ]
  %t3200 = icmp ne i64 %t3199, 1
  br i1 %t3200, label %then844, label %else845
then844:
  ret i64 0
else845:
  %t3201 = and i64 %self, -8
  %t3202 = inttoptr i64 %t3201 to ptr
  %t3203 = getelementptr i64, ptr %t3202, i64 1
  %t3204 = load i64, ptr %t3203
  %t3205 = or i64 %a0, %t3204
  %t3206 = and i64 %t3205, 7
  %t3207 = icmp eq i64 %t3206, 0
  br i1 %t3207, label %fixfast846, label %fixslow847
fixfast846:
  %t3208 = icmp eq i64 %a0, %t3204
  %t3209 = select i1 %t3208, i64 257, i64 1
  br label %fixmerge848
fixslow847:
  %t3210 = call i64 @rt_num_eq(i64 %a0, i64 %t3204)
  br label %fixmerge848
fixmerge848:
  %t3211 = phi i64 [ %t3209, %fixfast846 ], [ %t3210, %fixslow847 ]
  %t3212 = icmp ne i64 %t3211, 1
  br i1 %t3212, label %then849, label %else850
then849:
  ret i64 -8
else850:
  %t3213 = and i64 %self, -8
  %t3214 = inttoptr i64 %t3213 to ptr
  %t3215 = getelementptr i64, ptr %t3214, i64 2
  %t3216 = load i64, ptr %t3215
  %t3217 = or i64 %a0, %t3216
  %t3218 = and i64 %t3217, 7
  %t3219 = icmp eq i64 %t3218, 0
  br i1 %t3219, label %fixfast851, label %fixslow852
fixfast851:
  %t3220 = icmp eq i64 %a0, %t3216
  %t3221 = select i1 %t3220, i64 257, i64 1
  br label %fixmerge853
fixslow852:
  %t3222 = call i64 @rt_num_eq(i64 %a0, i64 %t3216)
  br label %fixmerge853
fixmerge853:
  %t3223 = phi i64 [ %t3221, %fixfast851 ], [ %t3222, %fixslow852 ]
  %t3224 = icmp ne i64 %t3223, 1
  br i1 %t3224, label %then854, label %else855
then854:
  ret i64 8
else855:
  %t3225 = and i64 %self, -8
  %t3226 = inttoptr i64 %t3225 to ptr
  %t3227 = getelementptr i64, ptr %t3226, i64 3
  %t3228 = load i64, ptr %t3227
  %t3229 = call i64 @rt_string_ref(i64 %t3228, i64 %a0)
  %t3230 = call i64 @rt_char_to_integer(i64 %t3229)
  %t3231 = and i64 %self, -8
  %t3232 = inttoptr i64 %t3231 to ptr
  %t3233 = getelementptr i64, ptr %t3232, i64 4
  %t3234 = load i64, ptr %t3233
  %t3235 = call i64 @rt_string_ref(i64 %t3234, i64 %a0)
  %t3236 = call i64 @rt_char_to_integer(i64 %t3235)
  %t3237 = or i64 %t3230, %t3236
  %t3238 = and i64 %t3237, 7
  %t3239 = icmp eq i64 %t3238, 0
  br i1 %t3239, label %fixfast856, label %fixslow857
fixfast856:
  %t3240 = icmp slt i64 %t3230, %t3236
  %t3241 = select i1 %t3240, i64 257, i64 1
  br label %fixmerge858
fixslow857:
  %t3242 = call i64 @rt_lt(i64 %t3230, i64 %t3236)
  br label %fixmerge858
fixmerge858:
  %t3243 = phi i64 [ %t3241, %fixfast856 ], [ %t3242, %fixslow857 ]
  %t3244 = icmp ne i64 %t3243, 1
  br i1 %t3244, label %then859, label %else860
then859:
  ret i64 -8
else860:
  %t3245 = or i64 %t3236, %t3230
  %t3246 = and i64 %t3245, 7
  %t3247 = icmp eq i64 %t3246, 0
  br i1 %t3247, label %fixfast861, label %fixslow862
fixfast861:
  %t3248 = icmp slt i64 %t3236, %t3230
  %t3249 = select i1 %t3248, i64 257, i64 1
  br label %fixmerge863
fixslow862:
  %t3250 = call i64 @rt_lt(i64 %t3236, i64 %t3230)
  br label %fixmerge863
fixmerge863:
  %t3251 = phi i64 [ %t3249, %fixfast861 ], [ %t3250, %fixslow862 ]
  %t3252 = icmp ne i64 %t3251, 1
  br i1 %t3252, label %then864, label %else865
then864:
  ret i64 8
else865:
  %t3253 = or i64 %a0, 8
  %t3254 = and i64 %t3253, 7
  %t3255 = icmp eq i64 %t3254, 0
  br i1 %t3255, label %fixfast866, label %fixslow867
fixfast866:
  %t3256 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3257 = extractvalue {i64, i1} %t3256, 0
  %t3258 = extractvalue {i64, i1} %t3256, 1
  br i1 %t3258, label %fixslow867, label %fixmerge868
fixslow867:
  %t3259 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge868
fixmerge868:
  %t3260 = phi i64 [ %t3257, %fixfast866 ], [ %t3259, %fixslow867 ]
  %t3261 = musttail call fastcc i64 @"scheme.base:code_800"(i64 %self, i64 1, i64 %t3260, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3261
}

define fastcc i64 @"scheme.base:code:str-cmp"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3262 = icmp eq i64 %argc, 2
  br i1 %t3262, label %argok870, label %arityerr869
arityerr869:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.291)
  unreachable
argok870:
  %t3263 = call i64 @rt_string_length(i64 %a0)
  %t3264 = call i64 @rt_string_length(i64 %a1)
  %t3265 = call ptr @rt_alloc_words(i64 6)
  %t3266 = ptrtoint ptr %t3265 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_800" to i64), ptr %t3265
  %t3267 = or i64 %t3266, 4
  %t3268 = getelementptr i64, ptr %t3265, i64 1
  store i64 %t3263, ptr %t3268
  %t3269 = getelementptr i64, ptr %t3265, i64 2
  store i64 %t3264, ptr %t3269
  %t3270 = getelementptr i64, ptr %t3265, i64 3
  store i64 %a0, ptr %t3270
  %t3271 = getelementptr i64, ptr %t3265, i64 4
  store i64 %a1, ptr %t3271
  %t3272 = getelementptr i64, ptr %t3265, i64 5
  store i64 %t3267, ptr %t3272
  %t3273 = musttail call fastcc i64 @"scheme.base:code_800"(i64 %t3267, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3273
}

define fastcc i64 @"scheme.base:code:str-chain?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3277 = icmp eq i64 %argc, 3
  br i1 %t3277, label %argok872, label %arityerr871
arityerr871:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.293)
  unreachable
argok872:
  %t3278 = call i64 @rt_null_p(i64 %a2)
  %t3279 = icmp ne i64 %t3278, 1
  br i1 %t3279, label %then873, label %else874
then873:
  ret i64 257
else874:
  %t3280 = call i64 @rt_car(i64 %a2)
  call void @rt_check_callable(i64 %a0)
  %t3281 = and i64 %a0, -8
  %t3282 = inttoptr i64 %t3281 to ptr
  %t3283 = load i64, ptr %t3282
  %t3284 = inttoptr i64 %t3283 to ptr
  %t3285 = call fastcc i64%t3284(i64 %a0, i64 2, i64 %a1, i64 %t3280, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3286 = icmp ne i64 %t3285, 1
  br i1 %t3286, label %then875, label %else876
then875:
  %t3287 = call i64 @rt_car(i64 %a2)
  %t3288 = call i64 @rt_cdr(i64 %a2)
  %t3289 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3289)
  %t3290 = and i64 %t3289, -8
  %t3291 = inttoptr i64 %t3290 to ptr
  %t3292 = load i64, ptr %t3291
  %t3293 = inttoptr i64 %t3292 to ptr
  %t3294 = musttail call fastcc i64 %t3293(i64 %t3289, i64 3, i64 %a0, i64 %t3287, i64 %t3288, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3294
else876:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:str-chain-list?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3298 = icmp eq i64 %argc, 2
  br i1 %t3298, label %argok878, label %arityerr877
arityerr877:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.295)
  unreachable
argok878:
  %t3299 = call i64 @rt_null_p(i64 %a1)
  %t3300 = icmp ne i64 %t3299, 1
  br i1 %t3300, label %then879, label %else880
then879:
  ret i64 257
else880:
  %t3301 = call i64 @rt_car(i64 %a1)
  %t3302 = call i64 @rt_cdr(i64 %a1)
  %t3303 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3303)
  %t3304 = and i64 %t3303, -8
  %t3305 = inttoptr i64 %t3304 to ptr
  %t3306 = load i64, ptr %t3305
  %t3307 = inttoptr i64 %t3306 to ptr
  %t3308 = musttail call fastcc i64 %t3307(i64 %t3303, i64 3, i64 %a0, i64 %t3301, i64 %t3302, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3308
}

define fastcc i64 @"scheme.base:code_815"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3312 = icmp eq i64 %argc, 2
  br i1 %t3312, label %argok882, label %arityerr881
arityerr881:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok882:
  %t3313 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3313)
  %t3314 = and i64 %t3313, -8
  %t3315 = inttoptr i64 %t3314 to ptr
  %t3316 = load i64, ptr %t3315
  %t3317 = inttoptr i64 %t3316 to ptr
  %t3318 = call fastcc i64%t3317(i64 %t3313, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3319 = or i64 %t3318, 0
  %t3320 = and i64 %t3319, 7
  %t3321 = icmp eq i64 %t3320, 0
  br i1 %t3321, label %fixfast883, label %fixslow884
fixfast883:
  %t3322 = icmp slt i64 %t3318, 0
  %t3323 = select i1 %t3322, i64 257, i64 1
  br label %fixmerge885
fixslow884:
  %t3324 = call i64 @rt_lt(i64 %t3318, i64 0)
  br label %fixmerge885
fixmerge885:
  %t3325 = phi i64 [ %t3323, %fixfast883 ], [ %t3324, %fixslow884 ]
  ret i64 %t3325
}

define fastcc i64 @"scheme.base:code:string<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3326 = icmp sge i64 %argc, 0
  br i1 %t3326, label %argok887, label %arityerr886
arityerr886:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.297)
  unreachable
argok887:
  %t3327 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3327
  %t3328 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3328
  %t3329 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3329
  %t3330 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3330
  %t3331 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3331
  %t3332 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3332
  %t3333 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3333
  %t3334 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3334
  %t3335 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3336 = ptrtoint ptr @"clo.scheme.base:code_815" to i64
  %t3337 = or i64 %t3336, 4
  %t3338 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3338)
  %t3339 = and i64 %t3338, -8
  %t3340 = inttoptr i64 %t3339 to ptr
  %t3341 = load i64, ptr %t3340
  %t3342 = inttoptr i64 %t3341 to ptr
  %t3343 = musttail call fastcc i64 %t3342(i64 %t3338, i64 2, i64 %t3337, i64 %t3335, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3343
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3344 = ptrtoint ptr @"clo.scheme.base:code_815" to i64
  %t3345 = or i64 %t3344, 4
  %t3346 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3346)
  %t3347 = and i64 %t3346, -8
  %t3348 = inttoptr i64 %t3347 to ptr
  %t3349 = load i64, ptr %t3348
  %t3350 = inttoptr i64 %t3349 to ptr
  %t3351 = musttail call fastcc i64 %t3350(i64 %t3346, i64 2, i64 %t3345, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3351
}

define fastcc i64 @"scheme.base:code_823"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3355 = icmp eq i64 %argc, 2
  br i1 %t3355, label %argok889, label %arityerr888
arityerr888:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok889:
  %t3356 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3356)
  %t3357 = and i64 %t3356, -8
  %t3358 = inttoptr i64 %t3357 to ptr
  %t3359 = load i64, ptr %t3358
  %t3360 = inttoptr i64 %t3359 to ptr
  %t3361 = call fastcc i64%t3360(i64 %t3356, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3362 = or i64 0, %t3361
  %t3363 = and i64 %t3362, 7
  %t3364 = icmp eq i64 %t3363, 0
  br i1 %t3364, label %fixfast890, label %fixslow891
fixfast890:
  %t3365 = icmp slt i64 0, %t3361
  %t3366 = select i1 %t3365, i64 257, i64 1
  br label %fixmerge892
fixslow891:
  %t3367 = call i64 @rt_lt(i64 0, i64 %t3361)
  br label %fixmerge892
fixmerge892:
  %t3368 = phi i64 [ %t3366, %fixfast890 ], [ %t3367, %fixslow891 ]
  ret i64 %t3368
}

define fastcc i64 @"scheme.base:code:string>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3369 = icmp sge i64 %argc, 0
  br i1 %t3369, label %argok894, label %arityerr893
arityerr893:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.299)
  unreachable
argok894:
  %t3370 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3370
  %t3371 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3371
  %t3372 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3372
  %t3373 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3373
  %t3374 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3374
  %t3375 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3375
  %t3376 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3376
  %t3377 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3377
  %t3378 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3379 = ptrtoint ptr @"clo.scheme.base:code_823" to i64
  %t3380 = or i64 %t3379, 4
  %t3381 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3381)
  %t3382 = and i64 %t3381, -8
  %t3383 = inttoptr i64 %t3382 to ptr
  %t3384 = load i64, ptr %t3383
  %t3385 = inttoptr i64 %t3384 to ptr
  %t3386 = musttail call fastcc i64 %t3385(i64 %t3381, i64 2, i64 %t3380, i64 %t3378, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3386
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3387 = ptrtoint ptr @"clo.scheme.base:code_823" to i64
  %t3388 = or i64 %t3387, 4
  %t3389 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3389)
  %t3390 = and i64 %t3389, -8
  %t3391 = inttoptr i64 %t3390 to ptr
  %t3392 = load i64, ptr %t3391
  %t3393 = inttoptr i64 %t3392 to ptr
  %t3394 = musttail call fastcc i64 %t3393(i64 %t3389, i64 2, i64 %t3388, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3394
}

define fastcc i64 @"scheme.base:code_831"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3398 = icmp eq i64 %argc, 2
  br i1 %t3398, label %argok896, label %arityerr895
arityerr895:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok896:
  %t3399 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3399)
  %t3400 = and i64 %t3399, -8
  %t3401 = inttoptr i64 %t3400 to ptr
  %t3402 = load i64, ptr %t3401
  %t3403 = inttoptr i64 %t3402 to ptr
  %t3404 = call fastcc i64%t3403(i64 %t3399, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3405 = or i64 0, %t3404
  %t3406 = and i64 %t3405, 7
  %t3407 = icmp eq i64 %t3406, 0
  br i1 %t3407, label %fixfast897, label %fixslow898
fixfast897:
  %t3408 = icmp slt i64 0, %t3404
  %t3409 = select i1 %t3408, i64 257, i64 1
  br label %fixmerge899
fixslow898:
  %t3410 = call i64 @rt_lt(i64 0, i64 %t3404)
  br label %fixmerge899
fixmerge899:
  %t3411 = phi i64 [ %t3409, %fixfast897 ], [ %t3410, %fixslow898 ]
  %t3412 = call i64 @rt_not(i64 %t3411)
  ret i64 %t3412
}

define fastcc i64 @"scheme.base:code:string<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3413 = icmp sge i64 %argc, 0
  br i1 %t3413, label %argok901, label %arityerr900
arityerr900:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.301)
  unreachable
argok901:
  %t3414 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3414
  %t3415 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3415
  %t3416 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3416
  %t3417 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3417
  %t3418 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3418
  %t3419 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3419
  %t3420 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3420
  %t3421 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3421
  %t3422 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3423 = ptrtoint ptr @"clo.scheme.base:code_831" to i64
  %t3424 = or i64 %t3423, 4
  %t3425 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3425)
  %t3426 = and i64 %t3425, -8
  %t3427 = inttoptr i64 %t3426 to ptr
  %t3428 = load i64, ptr %t3427
  %t3429 = inttoptr i64 %t3428 to ptr
  %t3430 = musttail call fastcc i64 %t3429(i64 %t3425, i64 2, i64 %t3424, i64 %t3422, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3430
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3431 = ptrtoint ptr @"clo.scheme.base:code_831" to i64
  %t3432 = or i64 %t3431, 4
  %t3433 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3433)
  %t3434 = and i64 %t3433, -8
  %t3435 = inttoptr i64 %t3434 to ptr
  %t3436 = load i64, ptr %t3435
  %t3437 = inttoptr i64 %t3436 to ptr
  %t3438 = musttail call fastcc i64 %t3437(i64 %t3433, i64 2, i64 %t3432, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3438
}

define fastcc i64 @"scheme.base:code_839"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3442 = icmp eq i64 %argc, 2
  br i1 %t3442, label %argok903, label %arityerr902
arityerr902:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok903:
  %t3443 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3443)
  %t3444 = and i64 %t3443, -8
  %t3445 = inttoptr i64 %t3444 to ptr
  %t3446 = load i64, ptr %t3445
  %t3447 = inttoptr i64 %t3446 to ptr
  %t3448 = call fastcc i64%t3447(i64 %t3443, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3449 = or i64 %t3448, 0
  %t3450 = and i64 %t3449, 7
  %t3451 = icmp eq i64 %t3450, 0
  br i1 %t3451, label %fixfast904, label %fixslow905
fixfast904:
  %t3452 = icmp slt i64 %t3448, 0
  %t3453 = select i1 %t3452, i64 257, i64 1
  br label %fixmerge906
fixslow905:
  %t3454 = call i64 @rt_lt(i64 %t3448, i64 0)
  br label %fixmerge906
fixmerge906:
  %t3455 = phi i64 [ %t3453, %fixfast904 ], [ %t3454, %fixslow905 ]
  %t3456 = call i64 @rt_not(i64 %t3455)
  ret i64 %t3456
}

define fastcc i64 @"scheme.base:code:string>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3457 = icmp sge i64 %argc, 0
  br i1 %t3457, label %argok908, label %arityerr907
arityerr907:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.303)
  unreachable
argok908:
  %t3458 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3458
  %t3459 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3459
  %t3460 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3460
  %t3461 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3461
  %t3462 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3462
  %t3463 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3463
  %t3464 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3464
  %t3465 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3465
  %t3466 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3467 = ptrtoint ptr @"clo.scheme.base:code_839" to i64
  %t3468 = or i64 %t3467, 4
  %t3469 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3469)
  %t3470 = and i64 %t3469, -8
  %t3471 = inttoptr i64 %t3470 to ptr
  %t3472 = load i64, ptr %t3471
  %t3473 = inttoptr i64 %t3472 to ptr
  %t3474 = musttail call fastcc i64 %t3473(i64 %t3469, i64 2, i64 %t3468, i64 %t3466, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3474
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3475 = ptrtoint ptr @"clo.scheme.base:code_839" to i64
  %t3476 = or i64 %t3475, 4
  %t3477 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3477)
  %t3478 = and i64 %t3477, -8
  %t3479 = inttoptr i64 %t3478 to ptr
  %t3480 = load i64, ptr %t3479
  %t3481 = inttoptr i64 %t3480 to ptr
  %t3482 = musttail call fastcc i64 %t3481(i64 %t3477, i64 2, i64 %t3476, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3482
}

define fastcc i64 @"scheme.base:code_852"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3486 = icmp eq i64 %argc, 2
  br i1 %t3486, label %argok910, label %arityerr909
arityerr909:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.305)
  unreachable
argok910:
  %t3487 = and i64 %self, -8
  %t3488 = inttoptr i64 %t3487 to ptr
  %t3489 = getelementptr i64, ptr %t3488, i64 1
  %t3490 = load i64, ptr %t3489
  %t3491 = or i64 %a0, %t3490
  %t3492 = and i64 %t3491, 7
  %t3493 = icmp eq i64 %t3492, 0
  br i1 %t3493, label %fixfast911, label %fixslow912
fixfast911:
  %t3494 = icmp slt i64 %a0, %t3490
  %t3495 = select i1 %t3494, i64 257, i64 1
  br label %fixmerge913
fixslow912:
  %t3496 = call i64 @rt_lt(i64 %a0, i64 %t3490)
  br label %fixmerge913
fixmerge913:
  %t3497 = phi i64 [ %t3495, %fixfast911 ], [ %t3496, %fixslow912 ]
  %t3498 = icmp ne i64 %t3497, 1
  br i1 %t3498, label %then914, label %else915
then914:
  ret i64 %a1
else915:
  %t3499 = or i64 %a0, 8
  %t3500 = and i64 %t3499, 7
  %t3501 = icmp eq i64 %t3500, 0
  br i1 %t3501, label %fixfast916, label %fixslow917
fixfast916:
  %t3502 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t3503 = extractvalue {i64, i1} %t3502, 0
  %t3504 = extractvalue {i64, i1} %t3502, 1
  br i1 %t3504, label %fixslow917, label %fixmerge918
fixslow917:
  %t3505 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge918
fixmerge918:
  %t3506 = phi i64 [ %t3503, %fixfast916 ], [ %t3505, %fixslow917 ]
  %t3507 = and i64 %self, -8
  %t3508 = inttoptr i64 %t3507 to ptr
  %t3509 = getelementptr i64, ptr %t3508, i64 3
  %t3510 = load i64, ptr %t3509
  %t3511 = call i64 @rt_vector_ref(i64 %t3510, i64 %a0)
  %t3512 = call i64 @rt_cons(i64 %t3511, i64 %a1)
  %t3513 = musttail call fastcc i64 @"scheme.base:code_852"(i64 %self, i64 2, i64 %t3506, i64 %t3512, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3513
}

define fastcc i64 @"scheme.base:code:vector->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3514 = icmp sge i64 %argc, 1
  br i1 %t3514, label %argok920, label %arityerr919
arityerr919:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.307)
  unreachable
argok920:
  %t3515 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3515
  %t3516 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3516
  %t3517 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3517
  %t3518 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3518
  %t3519 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3519
  %t3520 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3520
  %t3521 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3521
  %t3522 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3522
  %t3523 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t3524 = call i64 @rt_vector_length(i64 %a0)
  %t3525 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3525)
  %t3526 = and i64 %t3525, -8
  %t3527 = inttoptr i64 %t3526 to ptr
  %t3528 = load i64, ptr %t3527
  %t3529 = inttoptr i64 %t3528 to ptr
  %t3530 = call fastcc i64%t3529(i64 %t3525, i64 1, i64 %t3523, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3531 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3531)
  %t3532 = and i64 %t3531, -8
  %t3533 = inttoptr i64 %t3532 to ptr
  %t3534 = load i64, ptr %t3533
  %t3535 = inttoptr i64 %t3534 to ptr
  %t3536 = call fastcc i64%t3535(i64 %t3531, i64 2, i64 %t3523, i64 %t3524, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3537 = load i64, ptr @.sym.slot.309
  %t3538 = icmp eq i64 %t3537, 0
  br i1 %t3538, label %intern921, label %interned922
intern921:
  %t3539 = call i64 @rt_intern(ptr @.str.sym.308)
  store i64 %t3539, ptr @.sym.slot.309
  br label %interned922
interned922:
  %t3540 = phi i64 [ %t3537, %argok920 ], [ %t3539, %intern921 ]
  %t3541 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3541)
  %t3542 = and i64 %t3541, -8
  %t3543 = inttoptr i64 %t3542 to ptr
  %t3544 = load i64, ptr %t3543
  %t3545 = inttoptr i64 %t3544 to ptr
  %t3546 = call fastcc i64%t3545(i64 %t3541, i64 4, i64 %t3540, i64 %t3530, i64 %t3536, i64 %t3524, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3547 = call ptr @rt_alloc_words(i64 4)
  %t3548 = ptrtoint ptr %t3547 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_852" to i64), ptr %t3547
  %t3549 = or i64 %t3548, 4
  %t3550 = getelementptr i64, ptr %t3547, i64 1
  store i64 %t3530, ptr %t3550
  %t3551 = getelementptr i64, ptr %t3547, i64 2
  store i64 %t3549, ptr %t3551
  %t3552 = getelementptr i64, ptr %t3547, i64 3
  store i64 %a0, ptr %t3552
  %t3553 = or i64 %t3536, 8
  %t3554 = and i64 %t3553, 7
  %t3555 = icmp eq i64 %t3554, 0
  br i1 %t3555, label %fixfast923, label %fixslow924
fixfast923:
  %t3556 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3536, i64 8)
  %t3557 = extractvalue {i64, i1} %t3556, 0
  %t3558 = extractvalue {i64, i1} %t3556, 1
  br i1 %t3558, label %fixslow924, label %fixmerge925
fixslow924:
  %t3559 = call i64 @rt_sub(i64 %t3536, i64 8)
  br label %fixmerge925
fixmerge925:
  %t3560 = phi i64 [ %t3557, %fixfast923 ], [ %t3559, %fixslow924 ]
  %t3561 = musttail call fastcc i64 @"scheme.base:code_852"(i64 %t3549, i64 2, i64 %t3560, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3561
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3562 = call i64 @rt_vector_length(i64 %a0)
  %t3563 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3563)
  %t3564 = and i64 %t3563, -8
  %t3565 = inttoptr i64 %t3564 to ptr
  %t3566 = load i64, ptr %t3565
  %t3567 = inttoptr i64 %t3566 to ptr
  %t3568 = call fastcc i64%t3567(i64 %t3563, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3569 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3569)
  %t3570 = and i64 %t3569, -8
  %t3571 = inttoptr i64 %t3570 to ptr
  %t3572 = load i64, ptr %t3571
  %t3573 = inttoptr i64 %t3572 to ptr
  %t3574 = call fastcc i64%t3573(i64 %t3569, i64 2, i64 2, i64 %t3562, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3575 = load i64, ptr @.sym.slot.309
  %t3576 = icmp eq i64 %t3575, 0
  br i1 %t3576, label %intern926, label %interned927
intern926:
  %t3577 = call i64 @rt_intern(ptr @.str.sym.308)
  store i64 %t3577, ptr @.sym.slot.309
  br label %interned927
interned927:
  %t3578 = phi i64 [ %t3575, %entry ], [ %t3577, %intern926 ]
  %t3579 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3579)
  %t3580 = and i64 %t3579, -8
  %t3581 = inttoptr i64 %t3580 to ptr
  %t3582 = load i64, ptr %t3581
  %t3583 = inttoptr i64 %t3582 to ptr
  %t3584 = call fastcc i64%t3583(i64 %t3579, i64 4, i64 %t3578, i64 %t3568, i64 %t3574, i64 %t3562, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3585 = call ptr @rt_alloc_words(i64 4)
  %t3586 = ptrtoint ptr %t3585 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_852" to i64), ptr %t3585
  %t3587 = or i64 %t3586, 4
  %t3588 = getelementptr i64, ptr %t3585, i64 1
  store i64 %t3568, ptr %t3588
  %t3589 = getelementptr i64, ptr %t3585, i64 2
  store i64 %t3587, ptr %t3589
  %t3590 = getelementptr i64, ptr %t3585, i64 3
  store i64 %a0, ptr %t3590
  %t3591 = or i64 %t3574, 8
  %t3592 = and i64 %t3591, 7
  %t3593 = icmp eq i64 %t3592, 0
  br i1 %t3593, label %fixfast928, label %fixslow929
fixfast928:
  %t3594 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3574, i64 8)
  %t3595 = extractvalue {i64, i1} %t3594, 0
  %t3596 = extractvalue {i64, i1} %t3594, 1
  br i1 %t3596, label %fixslow929, label %fixmerge930
fixslow929:
  %t3597 = call i64 @rt_sub(i64 %t3574, i64 8)
  br label %fixmerge930
fixmerge930:
  %t3598 = phi i64 [ %t3595, %fixfast928 ], [ %t3597, %fixslow929 ]
  %t3599 = musttail call fastcc i64 @"scheme.base:code_852"(i64 %t3587, i64 2, i64 %t3598, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3599
}

define fastcc i64 @"scheme.base:code_865"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3603 = icmp eq i64 %argc, 1
  br i1 %t3603, label %argok932, label %arityerr931
arityerr931:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.311)
  unreachable
argok932:
  %t3604 = and i64 %self, -8
  %t3605 = inttoptr i64 %t3604 to ptr
  %t3606 = getelementptr i64, ptr %t3605, i64 1
  %t3607 = load i64, ptr %t3606
  %t3608 = or i64 %a0, %t3607
  %t3609 = and i64 %t3608, 7
  %t3610 = icmp eq i64 %t3609, 0
  br i1 %t3610, label %fixfast933, label %fixslow934
fixfast933:
  %t3611 = icmp eq i64 %a0, %t3607
  %t3612 = select i1 %t3611, i64 257, i64 1
  br label %fixmerge935
fixslow934:
  %t3613 = call i64 @rt_num_eq(i64 %a0, i64 %t3607)
  br label %fixmerge935
fixmerge935:
  %t3614 = phi i64 [ %t3612, %fixfast933 ], [ %t3613, %fixslow934 ]
  %t3615 = icmp ne i64 %t3614, 1
  br i1 %t3615, label %then936, label %else937
then936:
  %t3616 = and i64 %self, -8
  %t3617 = inttoptr i64 %t3616 to ptr
  %t3618 = getelementptr i64, ptr %t3617, i64 2
  %t3619 = load i64, ptr %t3618
  ret i64 %t3619
else937:
  %t3620 = and i64 %self, -8
  %t3621 = inttoptr i64 %t3620 to ptr
  %t3622 = getelementptr i64, ptr %t3621, i64 2
  %t3623 = load i64, ptr %t3622
  %t3624 = and i64 %self, -8
  %t3625 = inttoptr i64 %t3624 to ptr
  %t3626 = getelementptr i64, ptr %t3625, i64 3
  %t3627 = load i64, ptr %t3626
  %t3628 = or i64 %a0, %t3627
  %t3629 = and i64 %t3628, 7
  %t3630 = icmp eq i64 %t3629, 0
  br i1 %t3630, label %fixfast938, label %fixslow939
fixfast938:
  %t3631 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t3627)
  %t3632 = extractvalue {i64, i1} %t3631, 0
  %t3633 = extractvalue {i64, i1} %t3631, 1
  br i1 %t3633, label %fixslow939, label %fixmerge940
fixslow939:
  %t3634 = call i64 @rt_sub(i64 %a0, i64 %t3627)
  br label %fixmerge940
fixmerge940:
  %t3635 = phi i64 [ %t3632, %fixfast938 ], [ %t3634, %fixslow939 ]
  %t3636 = and i64 %self, -8
  %t3637 = inttoptr i64 %t3636 to ptr
  %t3638 = getelementptr i64, ptr %t3637, i64 4
  %t3639 = load i64, ptr %t3638
  %t3640 = call i64 @rt_vector_ref(i64 %t3639, i64 %a0)
  %t3641 = call i64 @rt_vector_set(i64 %t3623, i64 %t3635, i64 %t3640)
  %t3642 = or i64 %a0, 8
  %t3643 = and i64 %t3642, 7
  %t3644 = icmp eq i64 %t3643, 0
  br i1 %t3644, label %fixfast941, label %fixslow942
fixfast941:
  %t3645 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3646 = extractvalue {i64, i1} %t3645, 0
  %t3647 = extractvalue {i64, i1} %t3645, 1
  br i1 %t3647, label %fixslow942, label %fixmerge943
fixslow942:
  %t3648 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge943
fixmerge943:
  %t3649 = phi i64 [ %t3646, %fixfast941 ], [ %t3648, %fixslow942 ]
  %t3650 = musttail call fastcc i64 @"scheme.base:code_865"(i64 %self, i64 1, i64 %t3649, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3650
}

define fastcc i64 @"scheme.base:code:vector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3651 = icmp sge i64 %argc, 1
  br i1 %t3651, label %argok945, label %arityerr944
arityerr944:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.313)
  unreachable
argok945:
  %t3652 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3652
  %t3653 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3653
  %t3654 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3654
  %t3655 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3655
  %t3656 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3656
  %t3657 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3657
  %t3658 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3658
  %t3659 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3659
  %t3660 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t3661 = call i64 @rt_vector_length(i64 %a0)
  %t3662 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3662)
  %t3663 = and i64 %t3662, -8
  %t3664 = inttoptr i64 %t3663 to ptr
  %t3665 = load i64, ptr %t3664
  %t3666 = inttoptr i64 %t3665 to ptr
  %t3667 = call fastcc i64%t3666(i64 %t3662, i64 1, i64 %t3660, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3668 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3668)
  %t3669 = and i64 %t3668, -8
  %t3670 = inttoptr i64 %t3669 to ptr
  %t3671 = load i64, ptr %t3670
  %t3672 = inttoptr i64 %t3671 to ptr
  %t3673 = call fastcc i64%t3672(i64 %t3668, i64 2, i64 %t3660, i64 %t3661, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3674 = load i64, ptr @.sym.slot.315
  %t3675 = icmp eq i64 %t3674, 0
  br i1 %t3675, label %intern946, label %interned947
intern946:
  %t3676 = call i64 @rt_intern(ptr @.str.sym.314)
  store i64 %t3676, ptr @.sym.slot.315
  br label %interned947
interned947:
  %t3677 = phi i64 [ %t3674, %argok945 ], [ %t3676, %intern946 ]
  %t3678 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3678)
  %t3679 = and i64 %t3678, -8
  %t3680 = inttoptr i64 %t3679 to ptr
  %t3681 = load i64, ptr %t3680
  %t3682 = inttoptr i64 %t3681 to ptr
  %t3683 = call fastcc i64%t3682(i64 %t3678, i64 4, i64 %t3677, i64 %t3667, i64 %t3673, i64 %t3661, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3684 = or i64 %t3673, %t3667
  %t3685 = and i64 %t3684, 7
  %t3686 = icmp eq i64 %t3685, 0
  br i1 %t3686, label %fixfast948, label %fixslow949
fixfast948:
  %t3687 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3673, i64 %t3667)
  %t3688 = extractvalue {i64, i1} %t3687, 0
  %t3689 = extractvalue {i64, i1} %t3687, 1
  br i1 %t3689, label %fixslow949, label %fixmerge950
fixslow949:
  %t3690 = call i64 @rt_sub(i64 %t3673, i64 %t3667)
  br label %fixmerge950
fixmerge950:
  %t3691 = phi i64 [ %t3688, %fixfast948 ], [ %t3690, %fixslow949 ]
  %t3692 = call i64 @rt_make_vector(i64 %t3691, i64 0)
  %t3693 = call ptr @rt_alloc_words(i64 6)
  %t3694 = ptrtoint ptr %t3693 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_865" to i64), ptr %t3693
  %t3695 = or i64 %t3694, 4
  %t3696 = getelementptr i64, ptr %t3693, i64 1
  store i64 %t3673, ptr %t3696
  %t3697 = getelementptr i64, ptr %t3693, i64 2
  store i64 %t3692, ptr %t3697
  %t3698 = getelementptr i64, ptr %t3693, i64 3
  store i64 %t3667, ptr %t3698
  %t3699 = getelementptr i64, ptr %t3693, i64 4
  store i64 %a0, ptr %t3699
  %t3700 = getelementptr i64, ptr %t3693, i64 5
  store i64 %t3695, ptr %t3700
  %t3701 = musttail call fastcc i64 @"scheme.base:code_865"(i64 %t3695, i64 1, i64 %t3667, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3701
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3702 = call i64 @rt_vector_length(i64 %a0)
  %t3703 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3703)
  %t3704 = and i64 %t3703, -8
  %t3705 = inttoptr i64 %t3704 to ptr
  %t3706 = load i64, ptr %t3705
  %t3707 = inttoptr i64 %t3706 to ptr
  %t3708 = call fastcc i64%t3707(i64 %t3703, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3709 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3709)
  %t3710 = and i64 %t3709, -8
  %t3711 = inttoptr i64 %t3710 to ptr
  %t3712 = load i64, ptr %t3711
  %t3713 = inttoptr i64 %t3712 to ptr
  %t3714 = call fastcc i64%t3713(i64 %t3709, i64 2, i64 2, i64 %t3702, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3715 = load i64, ptr @.sym.slot.315
  %t3716 = icmp eq i64 %t3715, 0
  br i1 %t3716, label %intern951, label %interned952
intern951:
  %t3717 = call i64 @rt_intern(ptr @.str.sym.314)
  store i64 %t3717, ptr @.sym.slot.315
  br label %interned952
interned952:
  %t3718 = phi i64 [ %t3715, %entry ], [ %t3717, %intern951 ]
  %t3719 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3719)
  %t3720 = and i64 %t3719, -8
  %t3721 = inttoptr i64 %t3720 to ptr
  %t3722 = load i64, ptr %t3721
  %t3723 = inttoptr i64 %t3722 to ptr
  %t3724 = call fastcc i64%t3723(i64 %t3719, i64 4, i64 %t3718, i64 %t3708, i64 %t3714, i64 %t3702, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3725 = or i64 %t3714, %t3708
  %t3726 = and i64 %t3725, 7
  %t3727 = icmp eq i64 %t3726, 0
  br i1 %t3727, label %fixfast953, label %fixslow954
fixfast953:
  %t3728 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3714, i64 %t3708)
  %t3729 = extractvalue {i64, i1} %t3728, 0
  %t3730 = extractvalue {i64, i1} %t3728, 1
  br i1 %t3730, label %fixslow954, label %fixmerge955
fixslow954:
  %t3731 = call i64 @rt_sub(i64 %t3714, i64 %t3708)
  br label %fixmerge955
fixmerge955:
  %t3732 = phi i64 [ %t3729, %fixfast953 ], [ %t3731, %fixslow954 ]
  %t3733 = call i64 @rt_make_vector(i64 %t3732, i64 0)
  %t3734 = call ptr @rt_alloc_words(i64 6)
  %t3735 = ptrtoint ptr %t3734 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_865" to i64), ptr %t3734
  %t3736 = or i64 %t3735, 4
  %t3737 = getelementptr i64, ptr %t3734, i64 1
  store i64 %t3714, ptr %t3737
  %t3738 = getelementptr i64, ptr %t3734, i64 2
  store i64 %t3733, ptr %t3738
  %t3739 = getelementptr i64, ptr %t3734, i64 3
  store i64 %t3708, ptr %t3739
  %t3740 = getelementptr i64, ptr %t3734, i64 4
  store i64 %a0, ptr %t3740
  %t3741 = getelementptr i64, ptr %t3734, i64 5
  store i64 %t3736, ptr %t3741
  %t3742 = musttail call fastcc i64 @"scheme.base:code_865"(i64 %t3736, i64 1, i64 %t3708, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3742
}

define fastcc i64 @"scheme.base:code_881"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3746 = icmp eq i64 %argc, 1
  br i1 %t3746, label %argok957, label %arityerr956
arityerr956:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.317)
  unreachable
argok957:
  %t3747 = and i64 %self, -8
  %t3748 = inttoptr i64 %t3747 to ptr
  %t3749 = getelementptr i64, ptr %t3748, i64 1
  %t3750 = load i64, ptr %t3749
  %t3751 = or i64 %a0, %t3750
  %t3752 = and i64 %t3751, 7
  %t3753 = icmp eq i64 %t3752, 0
  br i1 %t3753, label %fixfast958, label %fixslow959
fixfast958:
  %t3754 = icmp eq i64 %a0, %t3750
  %t3755 = select i1 %t3754, i64 257, i64 1
  br label %fixmerge960
fixslow959:
  %t3756 = call i64 @rt_num_eq(i64 %a0, i64 %t3750)
  br label %fixmerge960
fixmerge960:
  %t3757 = phi i64 [ %t3755, %fixfast958 ], [ %t3756, %fixslow959 ]
  %t3758 = icmp ne i64 %t3757, 1
  br i1 %t3758, label %then961, label %else962
then961:
  %t3759 = and i64 %self, -8
  %t3760 = inttoptr i64 %t3759 to ptr
  %t3761 = getelementptr i64, ptr %t3760, i64 3
  %t3762 = load i64, ptr %t3761
  %t3763 = call i64 @rt_cdr(i64 %t3762)
  %t3764 = and i64 %self, -8
  %t3765 = inttoptr i64 %t3764 to ptr
  %t3766 = getelementptr i64, ptr %t3765, i64 4
  %t3767 = load i64, ptr %t3766
  %t3768 = and i64 %self, -8
  %t3769 = inttoptr i64 %t3768 to ptr
  %t3770 = getelementptr i64, ptr %t3769, i64 1
  %t3771 = load i64, ptr %t3770
  %t3772 = or i64 %t3767, %t3771
  %t3773 = and i64 %t3772, 7
  %t3774 = icmp eq i64 %t3773, 0
  br i1 %t3774, label %fixfast963, label %fixslow964
fixfast963:
  %t3775 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3767, i64 %t3771)
  %t3776 = extractvalue {i64, i1} %t3775, 0
  %t3777 = extractvalue {i64, i1} %t3775, 1
  br i1 %t3777, label %fixslow964, label %fixmerge965
fixslow964:
  %t3778 = call i64 @rt_add(i64 %t3767, i64 %t3771)
  br label %fixmerge965
fixmerge965:
  %t3779 = phi i64 [ %t3776, %fixfast963 ], [ %t3778, %fixslow964 ]
  %t3780 = and i64 %self, -8
  %t3781 = inttoptr i64 %t3780 to ptr
  %t3782 = getelementptr i64, ptr %t3781, i64 2
  %t3783 = load i64, ptr %t3782
  %t3784 = musttail call fastcc i64 @"scheme.base:code_879"(i64 %t3783, i64 2, i64 %t3763, i64 %t3779, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3784
else962:
  %t3785 = and i64 %self, -8
  %t3786 = inttoptr i64 %t3785 to ptr
  %t3787 = getelementptr i64, ptr %t3786, i64 5
  %t3788 = load i64, ptr %t3787
  %t3789 = and i64 %self, -8
  %t3790 = inttoptr i64 %t3789 to ptr
  %t3791 = getelementptr i64, ptr %t3790, i64 4
  %t3792 = load i64, ptr %t3791
  %t3793 = or i64 %t3792, %a0
  %t3794 = and i64 %t3793, 7
  %t3795 = icmp eq i64 %t3794, 0
  br i1 %t3795, label %fixfast966, label %fixslow967
fixfast966:
  %t3796 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3792, i64 %a0)
  %t3797 = extractvalue {i64, i1} %t3796, 0
  %t3798 = extractvalue {i64, i1} %t3796, 1
  br i1 %t3798, label %fixslow967, label %fixmerge968
fixslow967:
  %t3799 = call i64 @rt_add(i64 %t3792, i64 %a0)
  br label %fixmerge968
fixmerge968:
  %t3800 = phi i64 [ %t3797, %fixfast966 ], [ %t3799, %fixslow967 ]
  %t3801 = and i64 %self, -8
  %t3802 = inttoptr i64 %t3801 to ptr
  %t3803 = getelementptr i64, ptr %t3802, i64 6
  %t3804 = load i64, ptr %t3803
  %t3805 = call i64 @rt_vector_ref(i64 %t3804, i64 %a0)
  %t3806 = call i64 @rt_vector_set(i64 %t3788, i64 %t3800, i64 %t3805)
  %t3807 = or i64 %a0, 8
  %t3808 = and i64 %t3807, 7
  %t3809 = icmp eq i64 %t3808, 0
  br i1 %t3809, label %fixfast969, label %fixslow970
fixfast969:
  %t3810 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3811 = extractvalue {i64, i1} %t3810, 0
  %t3812 = extractvalue {i64, i1} %t3810, 1
  br i1 %t3812, label %fixslow970, label %fixmerge971
fixslow970:
  %t3813 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge971
fixmerge971:
  %t3814 = phi i64 [ %t3811, %fixfast969 ], [ %t3813, %fixslow970 ]
  %t3815 = musttail call fastcc i64 @"scheme.base:code_881"(i64 %self, i64 1, i64 %t3814, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3815
}

define fastcc i64 @"scheme.base:code_879"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3816 = icmp eq i64 %argc, 2
  br i1 %t3816, label %argok973, label %arityerr972
arityerr972:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.319)
  unreachable
argok973:
  %t3817 = call i64 @rt_null_p(i64 %a0)
  %t3818 = icmp ne i64 %t3817, 1
  br i1 %t3818, label %then974, label %else975
then974:
  %t3819 = and i64 %self, -8
  %t3820 = inttoptr i64 %t3819 to ptr
  %t3821 = getelementptr i64, ptr %t3820, i64 1
  %t3822 = load i64, ptr %t3821
  ret i64 %t3822
else975:
  %t3823 = call i64 @rt_car(i64 %a0)
  %t3824 = call i64 @rt_vector_length(i64 %t3823)
  %t3825 = call ptr @rt_alloc_words(i64 8)
  %t3826 = ptrtoint ptr %t3825 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_881" to i64), ptr %t3825
  %t3827 = or i64 %t3826, 4
  %t3828 = getelementptr i64, ptr %t3825, i64 1
  store i64 %t3824, ptr %t3828
  %t3829 = and i64 %self, -8
  %t3830 = inttoptr i64 %t3829 to ptr
  %t3831 = getelementptr i64, ptr %t3830, i64 2
  %t3832 = load i64, ptr %t3831
  %t3833 = getelementptr i64, ptr %t3825, i64 2
  store i64 %t3832, ptr %t3833
  %t3834 = getelementptr i64, ptr %t3825, i64 3
  store i64 %a0, ptr %t3834
  %t3835 = getelementptr i64, ptr %t3825, i64 4
  store i64 %a1, ptr %t3835
  %t3836 = and i64 %self, -8
  %t3837 = inttoptr i64 %t3836 to ptr
  %t3838 = getelementptr i64, ptr %t3837, i64 1
  %t3839 = load i64, ptr %t3838
  %t3840 = getelementptr i64, ptr %t3825, i64 5
  store i64 %t3839, ptr %t3840
  %t3841 = getelementptr i64, ptr %t3825, i64 6
  store i64 %t3823, ptr %t3841
  %t3842 = getelementptr i64, ptr %t3825, i64 7
  store i64 %t3827, ptr %t3842
  %t3843 = musttail call fastcc i64 @"scheme.base:code_881"(i64 %t3827, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3843
}

define fastcc i64 @"scheme.base:code:vector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3844 = icmp sge i64 %argc, 0
  br i1 %t3844, label %argok977, label %arityerr976
arityerr976:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.321)
  unreachable
argok977:
  %t3845 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3845
  %t3846 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3846
  %t3847 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3847
  %t3848 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3848
  %t3849 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3849
  %t3850 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3850
  %t3851 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3851
  %t3852 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3852
  %t3853 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3854 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t3854)
  %t3855 = and i64 %t3854, -8
  %t3856 = inttoptr i64 %t3855 to ptr
  %t3857 = load i64, ptr %t3856
  %t3858 = inttoptr i64 %t3857 to ptr
  %t3859 = call fastcc i64%t3858(i64 %t3854, i64 1, i64 %t3853, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3860 = call i64 @rt_make_vector(i64 %t3859, i64 0)
  %t3861 = call ptr @rt_alloc_words(i64 3)
  %t3862 = ptrtoint ptr %t3861 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_879" to i64), ptr %t3861
  %t3863 = or i64 %t3862, 4
  %t3864 = getelementptr i64, ptr %t3861, i64 1
  store i64 %t3860, ptr %t3864
  %t3865 = getelementptr i64, ptr %t3861, i64 2
  store i64 %t3863, ptr %t3865
  %t3866 = musttail call fastcc i64 @"scheme.base:code_879"(i64 %t3863, i64 2, i64 %t3853, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3866
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3867 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t3867)
  %t3868 = and i64 %t3867, -8
  %t3869 = inttoptr i64 %t3868 to ptr
  %t3870 = load i64, ptr %t3869
  %t3871 = inttoptr i64 %t3870 to ptr
  %t3872 = call fastcc i64%t3871(i64 %t3867, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3873 = call i64 @rt_make_vector(i64 %t3872, i64 0)
  %t3874 = call ptr @rt_alloc_words(i64 3)
  %t3875 = ptrtoint ptr %t3874 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_879" to i64), ptr %t3874
  %t3876 = or i64 %t3875, 4
  %t3877 = getelementptr i64, ptr %t3874, i64 1
  store i64 %t3873, ptr %t3877
  %t3878 = getelementptr i64, ptr %t3874, i64 2
  store i64 %t3876, ptr %t3878
  %t3879 = musttail call fastcc i64 @"scheme.base:code_879"(i64 %t3876, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3879
}

define fastcc i64 @"scheme.base:code:vec-total"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3883 = icmp eq i64 %argc, 1
  br i1 %t3883, label %argok979, label %arityerr978
arityerr978:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.323)
  unreachable
argok979:
  %t3884 = call i64 @rt_null_p(i64 %a0)
  %t3885 = icmp ne i64 %t3884, 1
  br i1 %t3885, label %then980, label %else981
then980:
  ret i64 0
else981:
  %t3886 = call i64 @rt_car(i64 %a0)
  %t3887 = call i64 @rt_vector_length(i64 %t3886)
  %t3888 = call i64 @rt_cdr(i64 %a0)
  %t3889 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t3889)
  %t3890 = and i64 %t3889, -8
  %t3891 = inttoptr i64 %t3890 to ptr
  %t3892 = load i64, ptr %t3891
  %t3893 = inttoptr i64 %t3892 to ptr
  %t3894 = call fastcc i64%t3893(i64 %t3889, i64 1, i64 %t3888, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3895 = or i64 %t3887, %t3894
  %t3896 = and i64 %t3895, 7
  %t3897 = icmp eq i64 %t3896, 0
  br i1 %t3897, label %fixfast982, label %fixslow983
fixfast982:
  %t3898 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3887, i64 %t3894)
  %t3899 = extractvalue {i64, i1} %t3898, 0
  %t3900 = extractvalue {i64, i1} %t3898, 1
  br i1 %t3900, label %fixslow983, label %fixmerge984
fixslow983:
  %t3901 = call i64 @rt_add(i64 %t3887, i64 %t3894)
  br label %fixmerge984
fixmerge984:
  %t3902 = phi i64 [ %t3899, %fixfast982 ], [ %t3901, %fixslow983 ]
  ret i64 %t3902
}

define fastcc i64 @"scheme.base:code_896"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3906 = icmp eq i64 %argc, 1
  br i1 %t3906, label %argok986, label %arityerr985
arityerr985:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.325)
  unreachable
argok986:
  %t3907 = and i64 %self, -8
  %t3908 = inttoptr i64 %t3907 to ptr
  %t3909 = getelementptr i64, ptr %t3908, i64 1
  %t3910 = load i64, ptr %t3909
  %t3911 = or i64 %a0, %t3910
  %t3912 = and i64 %t3911, 7
  %t3913 = icmp eq i64 %t3912, 0
  br i1 %t3913, label %fixfast987, label %fixslow988
fixfast987:
  %t3914 = icmp eq i64 %a0, %t3910
  %t3915 = select i1 %t3914, i64 257, i64 1
  br label %fixmerge989
fixslow988:
  %t3916 = call i64 @rt_num_eq(i64 %a0, i64 %t3910)
  br label %fixmerge989
fixmerge989:
  %t3917 = phi i64 [ %t3915, %fixfast987 ], [ %t3916, %fixslow988 ]
  %t3918 = icmp ne i64 %t3917, 1
  br i1 %t3918, label %then990, label %else991
then990:
  %t3919 = load i64, ptr @"emit.internal:void"
  %t3920 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t3919, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3920
else991:
  %t3921 = and i64 %self, -8
  %t3922 = inttoptr i64 %t3921 to ptr
  %t3923 = getelementptr i64, ptr %t3922, i64 2
  %t3924 = load i64, ptr %t3923
  %t3925 = and i64 %self, -8
  %t3926 = inttoptr i64 %t3925 to ptr
  %t3927 = getelementptr i64, ptr %t3926, i64 3
  %t3928 = load i64, ptr %t3927
  %t3929 = call i64 @rt_vector_set(i64 %t3924, i64 %a0, i64 %t3928)
  %t3930 = or i64 %a0, 8
  %t3931 = and i64 %t3930, 7
  %t3932 = icmp eq i64 %t3931, 0
  br i1 %t3932, label %fixfast992, label %fixslow993
fixfast992:
  %t3933 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3934 = extractvalue {i64, i1} %t3933, 0
  %t3935 = extractvalue {i64, i1} %t3933, 1
  br i1 %t3935, label %fixslow993, label %fixmerge994
fixslow993:
  %t3936 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge994
fixmerge994:
  %t3937 = phi i64 [ %t3934, %fixfast992 ], [ %t3936, %fixslow993 ]
  %t3938 = musttail call fastcc i64 @"scheme.base:code_896"(i64 %self, i64 1, i64 %t3937, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3938
}

define fastcc i64 @"scheme.base:code:vector-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3939 = icmp sge i64 %argc, 2
  br i1 %t3939, label %argok996, label %arityerr995
arityerr995:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.327)
  unreachable
argok996:
  %t3940 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3940
  %t3941 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3941
  %t3942 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3942
  %t3943 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3943
  %t3944 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3944
  %t3945 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3945
  %t3946 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3946
  %t3947 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3947
  %t3948 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t3949 = call i64 @rt_vector_length(i64 %a0)
  %t3950 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3950)
  %t3951 = and i64 %t3950, -8
  %t3952 = inttoptr i64 %t3951 to ptr
  %t3953 = load i64, ptr %t3952
  %t3954 = inttoptr i64 %t3953 to ptr
  %t3955 = call fastcc i64%t3954(i64 %t3950, i64 1, i64 %t3948, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3956 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3956)
  %t3957 = and i64 %t3956, -8
  %t3958 = inttoptr i64 %t3957 to ptr
  %t3959 = load i64, ptr %t3958
  %t3960 = inttoptr i64 %t3959 to ptr
  %t3961 = call fastcc i64%t3960(i64 %t3956, i64 2, i64 %t3948, i64 %t3949, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3962 = load i64, ptr @.sym.slot.329
  %t3963 = icmp eq i64 %t3962, 0
  br i1 %t3963, label %intern997, label %interned998
intern997:
  %t3964 = call i64 @rt_intern(ptr @.str.sym.328)
  store i64 %t3964, ptr @.sym.slot.329
  br label %interned998
interned998:
  %t3965 = phi i64 [ %t3962, %argok996 ], [ %t3964, %intern997 ]
  %t3966 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3966)
  %t3967 = and i64 %t3966, -8
  %t3968 = inttoptr i64 %t3967 to ptr
  %t3969 = load i64, ptr %t3968
  %t3970 = inttoptr i64 %t3969 to ptr
  %t3971 = call fastcc i64%t3970(i64 %t3966, i64 4, i64 %t3965, i64 %t3955, i64 %t3961, i64 %t3949, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3972 = call ptr @rt_alloc_words(i64 5)
  %t3973 = ptrtoint ptr %t3972 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_896" to i64), ptr %t3972
  %t3974 = or i64 %t3973, 4
  %t3975 = getelementptr i64, ptr %t3972, i64 1
  store i64 %t3961, ptr %t3975
  %t3976 = getelementptr i64, ptr %t3972, i64 2
  store i64 %a0, ptr %t3976
  %t3977 = getelementptr i64, ptr %t3972, i64 3
  store i64 %a1, ptr %t3977
  %t3978 = getelementptr i64, ptr %t3972, i64 4
  store i64 %t3974, ptr %t3978
  %t3979 = musttail call fastcc i64 @"scheme.base:code_896"(i64 %t3974, i64 1, i64 %t3955, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3979
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3980 = call i64 @rt_vector_length(i64 %a0)
  %t3981 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3981)
  %t3982 = and i64 %t3981, -8
  %t3983 = inttoptr i64 %t3982 to ptr
  %t3984 = load i64, ptr %t3983
  %t3985 = inttoptr i64 %t3984 to ptr
  %t3986 = call fastcc i64%t3985(i64 %t3981, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3987 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3987)
  %t3988 = and i64 %t3987, -8
  %t3989 = inttoptr i64 %t3988 to ptr
  %t3990 = load i64, ptr %t3989
  %t3991 = inttoptr i64 %t3990 to ptr
  %t3992 = call fastcc i64%t3991(i64 %t3987, i64 2, i64 2, i64 %t3980, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3993 = load i64, ptr @.sym.slot.329
  %t3994 = icmp eq i64 %t3993, 0
  br i1 %t3994, label %intern999, label %interned1000
intern999:
  %t3995 = call i64 @rt_intern(ptr @.str.sym.328)
  store i64 %t3995, ptr @.sym.slot.329
  br label %interned1000
interned1000:
  %t3996 = phi i64 [ %t3993, %entry ], [ %t3995, %intern999 ]
  %t3997 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3997)
  %t3998 = and i64 %t3997, -8
  %t3999 = inttoptr i64 %t3998 to ptr
  %t4000 = load i64, ptr %t3999
  %t4001 = inttoptr i64 %t4000 to ptr
  %t4002 = call fastcc i64%t4001(i64 %t3997, i64 4, i64 %t3996, i64 %t3986, i64 %t3992, i64 %t3980, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4003 = call ptr @rt_alloc_words(i64 5)
  %t4004 = ptrtoint ptr %t4003 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_896" to i64), ptr %t4003
  %t4005 = or i64 %t4004, 4
  %t4006 = getelementptr i64, ptr %t4003, i64 1
  store i64 %t3992, ptr %t4006
  %t4007 = getelementptr i64, ptr %t4003, i64 2
  store i64 %a0, ptr %t4007
  %t4008 = getelementptr i64, ptr %t4003, i64 3
  store i64 %a1, ptr %t4008
  %t4009 = getelementptr i64, ptr %t4003, i64 4
  store i64 %t4005, ptr %t4009
  %t4010 = musttail call fastcc i64 @"scheme.base:code_896"(i64 %t4005, i64 1, i64 %t3986, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4010
}

define fastcc i64 @"scheme.base:code_916"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4014 = icmp eq i64 %argc, 1
  br i1 %t4014, label %argok1002, label %arityerr1001
arityerr1001:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.331)
  unreachable
argok1002:
  %t4015 = or i64 %a0, 0
  %t4016 = and i64 %t4015, 7
  %t4017 = icmp eq i64 %t4016, 0
  br i1 %t4017, label %fixfast1003, label %fixslow1004
fixfast1003:
  %t4018 = icmp slt i64 %a0, 0
  %t4019 = select i1 %t4018, i64 257, i64 1
  br label %fixmerge1005
fixslow1004:
  %t4020 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1005
fixmerge1005:
  %t4021 = phi i64 [ %t4019, %fixfast1003 ], [ %t4020, %fixslow1004 ]
  %t4022 = icmp ne i64 %t4021, 1
  br i1 %t4022, label %then1006, label %else1007
then1006:
  %t4023 = load i64, ptr @"emit.internal:void"
  %t4024 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4023, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4024
else1007:
  %t4025 = and i64 %self, -8
  %t4026 = inttoptr i64 %t4025 to ptr
  %t4027 = getelementptr i64, ptr %t4026, i64 1
  %t4028 = load i64, ptr %t4027
  %t4029 = and i64 %self, -8
  %t4030 = inttoptr i64 %t4029 to ptr
  %t4031 = getelementptr i64, ptr %t4030, i64 2
  %t4032 = load i64, ptr %t4031
  %t4033 = or i64 %t4032, %a0
  %t4034 = and i64 %t4033, 7
  %t4035 = icmp eq i64 %t4034, 0
  br i1 %t4035, label %fixfast1008, label %fixslow1009
fixfast1008:
  %t4036 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4032, i64 %a0)
  %t4037 = extractvalue {i64, i1} %t4036, 0
  %t4038 = extractvalue {i64, i1} %t4036, 1
  br i1 %t4038, label %fixslow1009, label %fixmerge1010
fixslow1009:
  %t4039 = call i64 @rt_add(i64 %t4032, i64 %a0)
  br label %fixmerge1010
fixmerge1010:
  %t4040 = phi i64 [ %t4037, %fixfast1008 ], [ %t4039, %fixslow1009 ]
  %t4041 = and i64 %self, -8
  %t4042 = inttoptr i64 %t4041 to ptr
  %t4043 = getelementptr i64, ptr %t4042, i64 3
  %t4044 = load i64, ptr %t4043
  %t4045 = and i64 %self, -8
  %t4046 = inttoptr i64 %t4045 to ptr
  %t4047 = getelementptr i64, ptr %t4046, i64 4
  %t4048 = load i64, ptr %t4047
  %t4049 = or i64 %t4048, %a0
  %t4050 = and i64 %t4049, 7
  %t4051 = icmp eq i64 %t4050, 0
  br i1 %t4051, label %fixfast1011, label %fixslow1012
fixfast1011:
  %t4052 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4048, i64 %a0)
  %t4053 = extractvalue {i64, i1} %t4052, 0
  %t4054 = extractvalue {i64, i1} %t4052, 1
  br i1 %t4054, label %fixslow1012, label %fixmerge1013
fixslow1012:
  %t4055 = call i64 @rt_add(i64 %t4048, i64 %a0)
  br label %fixmerge1013
fixmerge1013:
  %t4056 = phi i64 [ %t4053, %fixfast1011 ], [ %t4055, %fixslow1012 ]
  %t4057 = call i64 @rt_vector_ref(i64 %t4044, i64 %t4056)
  %t4058 = call i64 @rt_vector_set(i64 %t4028, i64 %t4040, i64 %t4057)
  %t4059 = or i64 %a0, 8
  %t4060 = and i64 %t4059, 7
  %t4061 = icmp eq i64 %t4060, 0
  br i1 %t4061, label %fixfast1014, label %fixslow1015
fixfast1014:
  %t4062 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t4063 = extractvalue {i64, i1} %t4062, 0
  %t4064 = extractvalue {i64, i1} %t4062, 1
  br i1 %t4064, label %fixslow1015, label %fixmerge1016
fixslow1015:
  %t4065 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1016
fixmerge1016:
  %t4066 = phi i64 [ %t4063, %fixfast1014 ], [ %t4065, %fixslow1015 ]
  %t4067 = musttail call fastcc i64 @"scheme.base:code_916"(i64 %self, i64 1, i64 %t4066, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4067
}

define fastcc i64 @"scheme.base:code_918"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4068 = icmp eq i64 %argc, 1
  br i1 %t4068, label %argok1018, label %arityerr1017
arityerr1017:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.333)
  unreachable
argok1018:
  %t4069 = and i64 %self, -8
  %t4070 = inttoptr i64 %t4069 to ptr
  %t4071 = getelementptr i64, ptr %t4070, i64 1
  %t4072 = load i64, ptr %t4071
  %t4073 = and i64 %self, -8
  %t4074 = inttoptr i64 %t4073 to ptr
  %t4075 = getelementptr i64, ptr %t4074, i64 2
  %t4076 = load i64, ptr %t4075
  %t4077 = or i64 %t4072, %t4076
  %t4078 = and i64 %t4077, 7
  %t4079 = icmp eq i64 %t4078, 0
  br i1 %t4079, label %fixfast1019, label %fixslow1020
fixfast1019:
  %t4080 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4072, i64 %t4076)
  %t4081 = extractvalue {i64, i1} %t4080, 0
  %t4082 = extractvalue {i64, i1} %t4080, 1
  br i1 %t4082, label %fixslow1020, label %fixmerge1021
fixslow1020:
  %t4083 = call i64 @rt_sub(i64 %t4072, i64 %t4076)
  br label %fixmerge1021
fixmerge1021:
  %t4084 = phi i64 [ %t4081, %fixfast1019 ], [ %t4083, %fixslow1020 ]
  %t4085 = or i64 %a0, %t4084
  %t4086 = and i64 %t4085, 7
  %t4087 = icmp eq i64 %t4086, 0
  br i1 %t4087, label %fixfast1022, label %fixslow1023
fixfast1022:
  %t4088 = icmp eq i64 %a0, %t4084
  %t4089 = select i1 %t4088, i64 257, i64 1
  br label %fixmerge1024
fixslow1023:
  %t4090 = call i64 @rt_num_eq(i64 %a0, i64 %t4084)
  br label %fixmerge1024
fixmerge1024:
  %t4091 = phi i64 [ %t4089, %fixfast1022 ], [ %t4090, %fixslow1023 ]
  %t4092 = icmp ne i64 %t4091, 1
  br i1 %t4092, label %then1025, label %else1026
then1025:
  %t4093 = load i64, ptr @"emit.internal:void"
  %t4094 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4093, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4094
else1026:
  %t4095 = and i64 %self, -8
  %t4096 = inttoptr i64 %t4095 to ptr
  %t4097 = getelementptr i64, ptr %t4096, i64 3
  %t4098 = load i64, ptr %t4097
  %t4099 = and i64 %self, -8
  %t4100 = inttoptr i64 %t4099 to ptr
  %t4101 = getelementptr i64, ptr %t4100, i64 4
  %t4102 = load i64, ptr %t4101
  %t4103 = or i64 %t4102, %a0
  %t4104 = and i64 %t4103, 7
  %t4105 = icmp eq i64 %t4104, 0
  br i1 %t4105, label %fixfast1027, label %fixslow1028
fixfast1027:
  %t4106 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4102, i64 %a0)
  %t4107 = extractvalue {i64, i1} %t4106, 0
  %t4108 = extractvalue {i64, i1} %t4106, 1
  br i1 %t4108, label %fixslow1028, label %fixmerge1029
fixslow1028:
  %t4109 = call i64 @rt_add(i64 %t4102, i64 %a0)
  br label %fixmerge1029
fixmerge1029:
  %t4110 = phi i64 [ %t4107, %fixfast1027 ], [ %t4109, %fixslow1028 ]
  %t4111 = and i64 %self, -8
  %t4112 = inttoptr i64 %t4111 to ptr
  %t4113 = getelementptr i64, ptr %t4112, i64 5
  %t4114 = load i64, ptr %t4113
  %t4115 = and i64 %self, -8
  %t4116 = inttoptr i64 %t4115 to ptr
  %t4117 = getelementptr i64, ptr %t4116, i64 2
  %t4118 = load i64, ptr %t4117
  %t4119 = or i64 %t4118, %a0
  %t4120 = and i64 %t4119, 7
  %t4121 = icmp eq i64 %t4120, 0
  br i1 %t4121, label %fixfast1030, label %fixslow1031
fixfast1030:
  %t4122 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4118, i64 %a0)
  %t4123 = extractvalue {i64, i1} %t4122, 0
  %t4124 = extractvalue {i64, i1} %t4122, 1
  br i1 %t4124, label %fixslow1031, label %fixmerge1032
fixslow1031:
  %t4125 = call i64 @rt_add(i64 %t4118, i64 %a0)
  br label %fixmerge1032
fixmerge1032:
  %t4126 = phi i64 [ %t4123, %fixfast1030 ], [ %t4125, %fixslow1031 ]
  %t4127 = call i64 @rt_vector_ref(i64 %t4114, i64 %t4126)
  %t4128 = call i64 @rt_vector_set(i64 %t4098, i64 %t4110, i64 %t4127)
  %t4129 = or i64 %a0, 8
  %t4130 = and i64 %t4129, 7
  %t4131 = icmp eq i64 %t4130, 0
  br i1 %t4131, label %fixfast1033, label %fixslow1034
fixfast1033:
  %t4132 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4133 = extractvalue {i64, i1} %t4132, 0
  %t4134 = extractvalue {i64, i1} %t4132, 1
  br i1 %t4134, label %fixslow1034, label %fixmerge1035
fixslow1034:
  %t4135 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1035
fixmerge1035:
  %t4136 = phi i64 [ %t4133, %fixfast1033 ], [ %t4135, %fixslow1034 ]
  %t4137 = musttail call fastcc i64 @"scheme.base:code_918"(i64 %self, i64 1, i64 %t4136, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4137
}

define fastcc i64 @"scheme.base:code:vector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4138 = icmp sge i64 %argc, 3
  br i1 %t4138, label %argok1037, label %arityerr1036
arityerr1036:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.335)
  unreachable
argok1037:
  %t4139 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4139
  %t4140 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4140
  %t4141 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4141
  %t4142 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4142
  %t4143 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4143
  %t4144 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4144
  %t4145 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4145
  %t4146 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4146
  %t4147 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %restspill, ptr %overflow)
  %t4148 = call i64 @rt_vector_length(i64 %a2)
  %t4149 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4149)
  %t4150 = and i64 %t4149, -8
  %t4151 = inttoptr i64 %t4150 to ptr
  %t4152 = load i64, ptr %t4151
  %t4153 = inttoptr i64 %t4152 to ptr
  %t4154 = call fastcc i64%t4153(i64 %t4149, i64 1, i64 %t4147, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4155 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4155)
  %t4156 = and i64 %t4155, -8
  %t4157 = inttoptr i64 %t4156 to ptr
  %t4158 = load i64, ptr %t4157
  %t4159 = inttoptr i64 %t4158 to ptr
  %t4160 = call fastcc i64%t4159(i64 %t4155, i64 2, i64 %t4147, i64 %t4148, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4161 = load i64, ptr @.sym.slot.337
  %t4162 = icmp eq i64 %t4161, 0
  br i1 %t4162, label %intern1038, label %interned1039
intern1038:
  %t4163 = call i64 @rt_intern(ptr @.str.sym.336)
  store i64 %t4163, ptr @.sym.slot.337
  br label %interned1039
interned1039:
  %t4164 = phi i64 [ %t4161, %argok1037 ], [ %t4163, %intern1038 ]
  %t4165 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4165)
  %t4166 = and i64 %t4165, -8
  %t4167 = inttoptr i64 %t4166 to ptr
  %t4168 = load i64, ptr %t4167
  %t4169 = inttoptr i64 %t4168 to ptr
  %t4170 = call fastcc i64%t4169(i64 %t4165, i64 4, i64 %t4164, i64 %t4154, i64 %t4160, i64 %t4148, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4171 = load i64, ptr @.sym.slot.337
  %t4172 = icmp eq i64 %t4171, 0
  br i1 %t4172, label %intern1040, label %interned1041
intern1040:
  %t4173 = call i64 @rt_intern(ptr @.str.sym.336)
  store i64 %t4173, ptr @.sym.slot.337
  br label %interned1041
interned1041:
  %t4174 = phi i64 [ %t4171, %interned1039 ], [ %t4173, %intern1040 ]
  %t4175 = or i64 %t4160, %t4154
  %t4176 = and i64 %t4175, 7
  %t4177 = icmp eq i64 %t4176, 0
  br i1 %t4177, label %fixfast1042, label %fixslow1043
fixfast1042:
  %t4178 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4160, i64 %t4154)
  %t4179 = extractvalue {i64, i1} %t4178, 0
  %t4180 = extractvalue {i64, i1} %t4178, 1
  br i1 %t4180, label %fixslow1043, label %fixmerge1044
fixslow1043:
  %t4181 = call i64 @rt_sub(i64 %t4160, i64 %t4154)
  br label %fixmerge1044
fixmerge1044:
  %t4182 = phi i64 [ %t4179, %fixfast1042 ], [ %t4181, %fixslow1043 ]
  %t4183 = or i64 %a1, %t4182
  %t4184 = and i64 %t4183, 7
  %t4185 = icmp eq i64 %t4184, 0
  br i1 %t4185, label %fixfast1045, label %fixslow1046
fixfast1045:
  %t4186 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t4182)
  %t4187 = extractvalue {i64, i1} %t4186, 0
  %t4188 = extractvalue {i64, i1} %t4186, 1
  br i1 %t4188, label %fixslow1046, label %fixmerge1047
fixslow1046:
  %t4189 = call i64 @rt_add(i64 %a1, i64 %t4182)
  br label %fixmerge1047
fixmerge1047:
  %t4190 = phi i64 [ %t4187, %fixfast1045 ], [ %t4189, %fixslow1046 ]
  %t4191 = call i64 @rt_vector_length(i64 %a0)
  %t4192 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4192)
  %t4193 = and i64 %t4192, -8
  %t4194 = inttoptr i64 %t4193 to ptr
  %t4195 = load i64, ptr %t4194
  %t4196 = inttoptr i64 %t4195 to ptr
  %t4197 = call fastcc i64%t4196(i64 %t4192, i64 4, i64 %t4174, i64 %a1, i64 %t4190, i64 %t4191, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4198 = or i64 %t4154, %a1
  %t4199 = and i64 %t4198, 7
  %t4200 = icmp eq i64 %t4199, 0
  br i1 %t4200, label %fixfast1048, label %fixslow1049
fixfast1048:
  %t4201 = icmp slt i64 %t4154, %a1
  %t4202 = select i1 %t4201, i64 257, i64 1
  br label %fixmerge1050
fixslow1049:
  %t4203 = call i64 @rt_lt(i64 %t4154, i64 %a1)
  br label %fixmerge1050
fixmerge1050:
  %t4204 = phi i64 [ %t4202, %fixfast1048 ], [ %t4203, %fixslow1049 ]
  %t4205 = icmp ne i64 %t4204, 1
  br i1 %t4205, label %then1051, label %else1052
then1051:
  %t4206 = call ptr @rt_alloc_words(i64 6)
  %t4207 = ptrtoint ptr %t4206 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_916" to i64), ptr %t4206
  %t4208 = or i64 %t4207, 4
  %t4209 = getelementptr i64, ptr %t4206, i64 1
  store i64 %a0, ptr %t4209
  %t4210 = getelementptr i64, ptr %t4206, i64 2
  store i64 %a1, ptr %t4210
  %t4211 = getelementptr i64, ptr %t4206, i64 3
  store i64 %a2, ptr %t4211
  %t4212 = getelementptr i64, ptr %t4206, i64 4
  store i64 %t4154, ptr %t4212
  %t4213 = getelementptr i64, ptr %t4206, i64 5
  store i64 %t4208, ptr %t4213
  %t4214 = or i64 %t4160, %t4154
  %t4215 = and i64 %t4214, 7
  %t4216 = icmp eq i64 %t4215, 0
  br i1 %t4216, label %fixfast1053, label %fixslow1054
fixfast1053:
  %t4217 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4160, i64 %t4154)
  %t4218 = extractvalue {i64, i1} %t4217, 0
  %t4219 = extractvalue {i64, i1} %t4217, 1
  br i1 %t4219, label %fixslow1054, label %fixmerge1055
fixslow1054:
  %t4220 = call i64 @rt_sub(i64 %t4160, i64 %t4154)
  br label %fixmerge1055
fixmerge1055:
  %t4221 = phi i64 [ %t4218, %fixfast1053 ], [ %t4220, %fixslow1054 ]
  %t4222 = or i64 %t4221, 8
  %t4223 = and i64 %t4222, 7
  %t4224 = icmp eq i64 %t4223, 0
  br i1 %t4224, label %fixfast1056, label %fixslow1057
fixfast1056:
  %t4225 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4221, i64 8)
  %t4226 = extractvalue {i64, i1} %t4225, 0
  %t4227 = extractvalue {i64, i1} %t4225, 1
  br i1 %t4227, label %fixslow1057, label %fixmerge1058
fixslow1057:
  %t4228 = call i64 @rt_sub(i64 %t4221, i64 8)
  br label %fixmerge1058
fixmerge1058:
  %t4229 = phi i64 [ %t4226, %fixfast1056 ], [ %t4228, %fixslow1057 ]
  %t4230 = musttail call fastcc i64 @"scheme.base:code_916"(i64 %t4208, i64 1, i64 %t4229, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4230
else1052:
  %t4231 = call ptr @rt_alloc_words(i64 7)
  %t4232 = ptrtoint ptr %t4231 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_918" to i64), ptr %t4231
  %t4233 = or i64 %t4232, 4
  %t4234 = getelementptr i64, ptr %t4231, i64 1
  store i64 %t4160, ptr %t4234
  %t4235 = getelementptr i64, ptr %t4231, i64 2
  store i64 %t4154, ptr %t4235
  %t4236 = getelementptr i64, ptr %t4231, i64 3
  store i64 %a0, ptr %t4236
  %t4237 = getelementptr i64, ptr %t4231, i64 4
  store i64 %a1, ptr %t4237
  %t4238 = getelementptr i64, ptr %t4231, i64 5
  store i64 %a2, ptr %t4238
  %t4239 = getelementptr i64, ptr %t4231, i64 6
  store i64 %t4233, ptr %t4239
  %t4240 = musttail call fastcc i64 @"scheme.base:code_918"(i64 %t4233, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4240
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4241 = call i64 @rt_vector_length(i64 %a2)
  %t4242 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4242)
  %t4243 = and i64 %t4242, -8
  %t4244 = inttoptr i64 %t4243 to ptr
  %t4245 = load i64, ptr %t4244
  %t4246 = inttoptr i64 %t4245 to ptr
  %t4247 = call fastcc i64%t4246(i64 %t4242, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4248 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4248)
  %t4249 = and i64 %t4248, -8
  %t4250 = inttoptr i64 %t4249 to ptr
  %t4251 = load i64, ptr %t4250
  %t4252 = inttoptr i64 %t4251 to ptr
  %t4253 = call fastcc i64%t4252(i64 %t4248, i64 2, i64 2, i64 %t4241, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4254 = load i64, ptr @.sym.slot.337
  %t4255 = icmp eq i64 %t4254, 0
  br i1 %t4255, label %intern1059, label %interned1060
intern1059:
  %t4256 = call i64 @rt_intern(ptr @.str.sym.336)
  store i64 %t4256, ptr @.sym.slot.337
  br label %interned1060
interned1060:
  %t4257 = phi i64 [ %t4254, %entry ], [ %t4256, %intern1059 ]
  %t4258 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4258)
  %t4259 = and i64 %t4258, -8
  %t4260 = inttoptr i64 %t4259 to ptr
  %t4261 = load i64, ptr %t4260
  %t4262 = inttoptr i64 %t4261 to ptr
  %t4263 = call fastcc i64%t4262(i64 %t4258, i64 4, i64 %t4257, i64 %t4247, i64 %t4253, i64 %t4241, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4264 = load i64, ptr @.sym.slot.337
  %t4265 = icmp eq i64 %t4264, 0
  br i1 %t4265, label %intern1061, label %interned1062
intern1061:
  %t4266 = call i64 @rt_intern(ptr @.str.sym.336)
  store i64 %t4266, ptr @.sym.slot.337
  br label %interned1062
interned1062:
  %t4267 = phi i64 [ %t4264, %interned1060 ], [ %t4266, %intern1061 ]
  %t4268 = or i64 %t4253, %t4247
  %t4269 = and i64 %t4268, 7
  %t4270 = icmp eq i64 %t4269, 0
  br i1 %t4270, label %fixfast1063, label %fixslow1064
fixfast1063:
  %t4271 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4253, i64 %t4247)
  %t4272 = extractvalue {i64, i1} %t4271, 0
  %t4273 = extractvalue {i64, i1} %t4271, 1
  br i1 %t4273, label %fixslow1064, label %fixmerge1065
fixslow1064:
  %t4274 = call i64 @rt_sub(i64 %t4253, i64 %t4247)
  br label %fixmerge1065
fixmerge1065:
  %t4275 = phi i64 [ %t4272, %fixfast1063 ], [ %t4274, %fixslow1064 ]
  %t4276 = or i64 %a1, %t4275
  %t4277 = and i64 %t4276, 7
  %t4278 = icmp eq i64 %t4277, 0
  br i1 %t4278, label %fixfast1066, label %fixslow1067
fixfast1066:
  %t4279 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t4275)
  %t4280 = extractvalue {i64, i1} %t4279, 0
  %t4281 = extractvalue {i64, i1} %t4279, 1
  br i1 %t4281, label %fixslow1067, label %fixmerge1068
fixslow1067:
  %t4282 = call i64 @rt_add(i64 %a1, i64 %t4275)
  br label %fixmerge1068
fixmerge1068:
  %t4283 = phi i64 [ %t4280, %fixfast1066 ], [ %t4282, %fixslow1067 ]
  %t4284 = call i64 @rt_vector_length(i64 %a0)
  %t4285 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4285)
  %t4286 = and i64 %t4285, -8
  %t4287 = inttoptr i64 %t4286 to ptr
  %t4288 = load i64, ptr %t4287
  %t4289 = inttoptr i64 %t4288 to ptr
  %t4290 = call fastcc i64%t4289(i64 %t4285, i64 4, i64 %t4267, i64 %a1, i64 %t4283, i64 %t4284, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4291 = or i64 %t4247, %a1
  %t4292 = and i64 %t4291, 7
  %t4293 = icmp eq i64 %t4292, 0
  br i1 %t4293, label %fixfast1069, label %fixslow1070
fixfast1069:
  %t4294 = icmp slt i64 %t4247, %a1
  %t4295 = select i1 %t4294, i64 257, i64 1
  br label %fixmerge1071
fixslow1070:
  %t4296 = call i64 @rt_lt(i64 %t4247, i64 %a1)
  br label %fixmerge1071
fixmerge1071:
  %t4297 = phi i64 [ %t4295, %fixfast1069 ], [ %t4296, %fixslow1070 ]
  %t4298 = icmp ne i64 %t4297, 1
  br i1 %t4298, label %then1072, label %else1073
then1072:
  %t4299 = call ptr @rt_alloc_words(i64 6)
  %t4300 = ptrtoint ptr %t4299 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_916" to i64), ptr %t4299
  %t4301 = or i64 %t4300, 4
  %t4302 = getelementptr i64, ptr %t4299, i64 1
  store i64 %a0, ptr %t4302
  %t4303 = getelementptr i64, ptr %t4299, i64 2
  store i64 %a1, ptr %t4303
  %t4304 = getelementptr i64, ptr %t4299, i64 3
  store i64 %a2, ptr %t4304
  %t4305 = getelementptr i64, ptr %t4299, i64 4
  store i64 %t4247, ptr %t4305
  %t4306 = getelementptr i64, ptr %t4299, i64 5
  store i64 %t4301, ptr %t4306
  %t4307 = or i64 %t4253, %t4247
  %t4308 = and i64 %t4307, 7
  %t4309 = icmp eq i64 %t4308, 0
  br i1 %t4309, label %fixfast1074, label %fixslow1075
fixfast1074:
  %t4310 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4253, i64 %t4247)
  %t4311 = extractvalue {i64, i1} %t4310, 0
  %t4312 = extractvalue {i64, i1} %t4310, 1
  br i1 %t4312, label %fixslow1075, label %fixmerge1076
fixslow1075:
  %t4313 = call i64 @rt_sub(i64 %t4253, i64 %t4247)
  br label %fixmerge1076
fixmerge1076:
  %t4314 = phi i64 [ %t4311, %fixfast1074 ], [ %t4313, %fixslow1075 ]
  %t4315 = or i64 %t4314, 8
  %t4316 = and i64 %t4315, 7
  %t4317 = icmp eq i64 %t4316, 0
  br i1 %t4317, label %fixfast1077, label %fixslow1078
fixfast1077:
  %t4318 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4314, i64 8)
  %t4319 = extractvalue {i64, i1} %t4318, 0
  %t4320 = extractvalue {i64, i1} %t4318, 1
  br i1 %t4320, label %fixslow1078, label %fixmerge1079
fixslow1078:
  %t4321 = call i64 @rt_sub(i64 %t4314, i64 8)
  br label %fixmerge1079
fixmerge1079:
  %t4322 = phi i64 [ %t4319, %fixfast1077 ], [ %t4321, %fixslow1078 ]
  %t4323 = musttail call fastcc i64 @"scheme.base:code_916"(i64 %t4301, i64 1, i64 %t4322, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4323
else1073:
  %t4324 = call ptr @rt_alloc_words(i64 7)
  %t4325 = ptrtoint ptr %t4324 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_918" to i64), ptr %t4324
  %t4326 = or i64 %t4325, 4
  %t4327 = getelementptr i64, ptr %t4324, i64 1
  store i64 %t4253, ptr %t4327
  %t4328 = getelementptr i64, ptr %t4324, i64 2
  store i64 %t4247, ptr %t4328
  %t4329 = getelementptr i64, ptr %t4324, i64 3
  store i64 %a0, ptr %t4329
  %t4330 = getelementptr i64, ptr %t4324, i64 4
  store i64 %a1, ptr %t4330
  %t4331 = getelementptr i64, ptr %t4324, i64 5
  store i64 %a2, ptr %t4331
  %t4332 = getelementptr i64, ptr %t4324, i64 6
  store i64 %t4326, ptr %t4332
  %t4333 = musttail call fastcc i64 @"scheme.base:code_918"(i64 %t4326, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4333
}

define fastcc i64 @"scheme.base:code_937"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4337 = icmp eq i64 %argc, 1
  br i1 %t4337, label %argok1081, label %arityerr1080
arityerr1080:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.339)
  unreachable
argok1081:
  %t4338 = and i64 %self, -8
  %t4339 = inttoptr i64 %t4338 to ptr
  %t4340 = getelementptr i64, ptr %t4339, i64 1
  %t4341 = load i64, ptr %t4340
  %t4342 = or i64 %a0, %t4341
  %t4343 = and i64 %t4342, 7
  %t4344 = icmp eq i64 %t4343, 0
  br i1 %t4344, label %fixfast1082, label %fixslow1083
fixfast1082:
  %t4345 = icmp eq i64 %a0, %t4341
  %t4346 = select i1 %t4345, i64 257, i64 1
  br label %fixmerge1084
fixslow1083:
  %t4347 = call i64 @rt_num_eq(i64 %a0, i64 %t4341)
  br label %fixmerge1084
fixmerge1084:
  %t4348 = phi i64 [ %t4346, %fixfast1082 ], [ %t4347, %fixslow1083 ]
  %t4349 = icmp ne i64 %t4348, 1
  br i1 %t4349, label %then1085, label %else1086
then1085:
  %t4350 = and i64 %self, -8
  %t4351 = inttoptr i64 %t4350 to ptr
  %t4352 = getelementptr i64, ptr %t4351, i64 2
  %t4353 = load i64, ptr %t4352
  ret i64 %t4353
else1086:
  %t4354 = and i64 %self, -8
  %t4355 = inttoptr i64 %t4354 to ptr
  %t4356 = getelementptr i64, ptr %t4355, i64 2
  %t4357 = load i64, ptr %t4356
  %t4358 = and i64 %self, -8
  %t4359 = inttoptr i64 %t4358 to ptr
  %t4360 = getelementptr i64, ptr %t4359, i64 4
  %t4361 = load i64, ptr %t4360
  %t4362 = call i64 @rt_vector_ref(i64 %t4361, i64 %a0)
  %t4363 = and i64 %self, -8
  %t4364 = inttoptr i64 %t4363 to ptr
  %t4365 = getelementptr i64, ptr %t4364, i64 3
  %t4366 = load i64, ptr %t4365
  call void @rt_check_callable(i64 %t4366)
  %t4367 = and i64 %t4366, -8
  %t4368 = inttoptr i64 %t4367 to ptr
  %t4369 = load i64, ptr %t4368
  %t4370 = inttoptr i64 %t4369 to ptr
  %t4371 = call fastcc i64%t4370(i64 %t4366, i64 1, i64 %t4362, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4372 = call i64 @rt_vector_set(i64 %t4357, i64 %a0, i64 %t4371)
  %t4373 = or i64 %a0, 8
  %t4374 = and i64 %t4373, 7
  %t4375 = icmp eq i64 %t4374, 0
  br i1 %t4375, label %fixfast1087, label %fixslow1088
fixfast1087:
  %t4376 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4377 = extractvalue {i64, i1} %t4376, 0
  %t4378 = extractvalue {i64, i1} %t4376, 1
  br i1 %t4378, label %fixslow1088, label %fixmerge1089
fixslow1088:
  %t4379 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1089
fixmerge1089:
  %t4380 = phi i64 [ %t4377, %fixfast1087 ], [ %t4379, %fixslow1088 ]
  %t4381 = musttail call fastcc i64 @"scheme.base:code_937"(i64 %self, i64 1, i64 %t4380, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4381
}

define fastcc i64 @"scheme.base:code_939"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4382 = icmp eq i64 %argc, 1
  br i1 %t4382, label %argok1091, label %arityerr1090
arityerr1090:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.341)
  unreachable
argok1091:
  %t4383 = and i64 %self, -8
  %t4384 = inttoptr i64 %t4383 to ptr
  %t4385 = getelementptr i64, ptr %t4384, i64 1
  %t4386 = load i64, ptr %t4385
  %t4387 = or i64 %a0, %t4386
  %t4388 = and i64 %t4387, 7
  %t4389 = icmp eq i64 %t4388, 0
  br i1 %t4389, label %fixfast1092, label %fixslow1093
fixfast1092:
  %t4390 = icmp eq i64 %a0, %t4386
  %t4391 = select i1 %t4390, i64 257, i64 1
  br label %fixmerge1094
fixslow1093:
  %t4392 = call i64 @rt_num_eq(i64 %a0, i64 %t4386)
  br label %fixmerge1094
fixmerge1094:
  %t4393 = phi i64 [ %t4391, %fixfast1092 ], [ %t4392, %fixslow1093 ]
  %t4394 = icmp ne i64 %t4393, 1
  br i1 %t4394, label %then1095, label %else1096
then1095:
  %t4395 = and i64 %self, -8
  %t4396 = inttoptr i64 %t4395 to ptr
  %t4397 = getelementptr i64, ptr %t4396, i64 2
  %t4398 = load i64, ptr %t4397
  ret i64 %t4398
else1096:
  %t4399 = and i64 %self, -8
  %t4400 = inttoptr i64 %t4399 to ptr
  %t4401 = getelementptr i64, ptr %t4400, i64 2
  %t4402 = load i64, ptr %t4401
  %t4403 = and i64 %self, -8
  %t4404 = inttoptr i64 %t4403 to ptr
  %t4405 = getelementptr i64, ptr %t4404, i64 4
  %t4406 = load i64, ptr %t4405
  %t4407 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4407)
  %t4408 = and i64 %t4407, -8
  %t4409 = inttoptr i64 %t4408 to ptr
  %t4410 = load i64, ptr %t4409
  %t4411 = inttoptr i64 %t4410 to ptr
  %t4412 = call fastcc i64%t4411(i64 %t4407, i64 2, i64 %t4406, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4413 = and i64 %self, -8
  %t4414 = inttoptr i64 %t4413 to ptr
  %t4415 = getelementptr i64, ptr %t4414, i64 3
  %t4416 = load i64, ptr %t4415
  call void @rt_check_callable(i64 %t4416)
  %t4417 = and i64 %t4416, -8
  %t4418 = inttoptr i64 %t4417 to ptr
  %t4419 = load i64, ptr %t4418
  %t4420 = inttoptr i64 %t4419 to ptr
  %t4421 = call i64 @rt_list_length(i64 %t4412)
  %t4422 = add i64 0, %t4421
  %t4423 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t4412, i64 8)
  %t4435 = getelementptr i64, ptr %t4423, i64 0
  %t4427 = load i64, ptr %t4435
  %t4436 = getelementptr i64, ptr %t4423, i64 1
  %t4428 = load i64, ptr %t4436
  %t4437 = getelementptr i64, ptr %t4423, i64 2
  %t4429 = load i64, ptr %t4437
  %t4438 = getelementptr i64, ptr %t4423, i64 3
  %t4430 = load i64, ptr %t4438
  %t4439 = getelementptr i64, ptr %t4423, i64 4
  %t4431 = load i64, ptr %t4439
  %t4440 = getelementptr i64, ptr %t4423, i64 5
  %t4432 = load i64, ptr %t4440
  %t4441 = getelementptr i64, ptr %t4423, i64 6
  %t4433 = load i64, ptr %t4441
  %t4442 = getelementptr i64, ptr %t4423, i64 7
  %t4434 = load i64, ptr %t4442
  %t4424 = icmp sgt i64 %t4422, 8
  %t4425 = getelementptr i64, ptr %t4423, i64 8
  %t4426 = select i1 %t4424, ptr %t4425, ptr null
  %t4443 = call fastcc i64%t4420(i64 %t4416, i64 %t4422, i64 %t4427, i64 %t4428, i64 %t4429, i64 %t4430, i64 %t4431, i64 %t4432, i64 %t4433, i64 %t4434, ptr %t4426)
  %t4444 = call i64 @rt_vector_set(i64 %t4402, i64 %a0, i64 %t4443)
  %t4445 = or i64 %a0, 8
  %t4446 = and i64 %t4445, 7
  %t4447 = icmp eq i64 %t4446, 0
  br i1 %t4447, label %fixfast1097, label %fixslow1098
fixfast1097:
  %t4448 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4449 = extractvalue {i64, i1} %t4448, 0
  %t4450 = extractvalue {i64, i1} %t4448, 1
  br i1 %t4450, label %fixslow1098, label %fixmerge1099
fixslow1098:
  %t4451 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1099
fixmerge1099:
  %t4452 = phi i64 [ %t4449, %fixfast1097 ], [ %t4451, %fixslow1098 ]
  %t4453 = musttail call fastcc i64 @"scheme.base:code_939"(i64 %self, i64 1, i64 %t4452, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4453
}

define fastcc i64 @"scheme.base:code:vector-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4454 = icmp sge i64 %argc, 2
  br i1 %t4454, label %argok1101, label %arityerr1100
arityerr1100:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.343)
  unreachable
argok1101:
  %t4455 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4455
  %t4456 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4456
  %t4457 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4457
  %t4458 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4458
  %t4459 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4459
  %t4460 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4460
  %t4461 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4461
  %t4462 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4462
  %t4463 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t4464 = call i64 @rt_null_p(i64 %t4463)
  %t4465 = icmp ne i64 %t4464, 1
  br i1 %t4465, label %then1102, label %else1103
then1102:
  %t4466 = call i64 @rt_vector_length(i64 %a1)
  %t4467 = call i64 @rt_make_vector(i64 %t4466, i64 0)
  %t4468 = call ptr @rt_alloc_words(i64 6)
  %t4469 = ptrtoint ptr %t4468 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_937" to i64), ptr %t4468
  %t4470 = or i64 %t4469, 4
  %t4471 = getelementptr i64, ptr %t4468, i64 1
  store i64 %t4466, ptr %t4471
  %t4472 = getelementptr i64, ptr %t4468, i64 2
  store i64 %t4467, ptr %t4472
  %t4473 = getelementptr i64, ptr %t4468, i64 3
  store i64 %a0, ptr %t4473
  %t4474 = getelementptr i64, ptr %t4468, i64 4
  store i64 %a1, ptr %t4474
  %t4475 = getelementptr i64, ptr %t4468, i64 5
  store i64 %t4470, ptr %t4475
  %t4476 = musttail call fastcc i64 @"scheme.base:code_937"(i64 %t4470, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4476
else1103:
  %t4477 = call i64 @rt_cons(i64 %a1, i64 %t4463)
  %t4478 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4478)
  %t4479 = and i64 %t4478, -8
  %t4480 = inttoptr i64 %t4479 to ptr
  %t4481 = load i64, ptr %t4480
  %t4482 = inttoptr i64 %t4481 to ptr
  %t4483 = call fastcc i64%t4482(i64 %t4478, i64 1, i64 %t4477, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4484 = call i64 @rt_make_vector(i64 %t4483, i64 0)
  %t4485 = call ptr @rt_alloc_words(i64 6)
  %t4486 = ptrtoint ptr %t4485 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_939" to i64), ptr %t4485
  %t4487 = or i64 %t4486, 4
  %t4488 = getelementptr i64, ptr %t4485, i64 1
  store i64 %t4483, ptr %t4488
  %t4489 = getelementptr i64, ptr %t4485, i64 2
  store i64 %t4484, ptr %t4489
  %t4490 = getelementptr i64, ptr %t4485, i64 3
  store i64 %a0, ptr %t4490
  %t4491 = getelementptr i64, ptr %t4485, i64 4
  store i64 %t4477, ptr %t4491
  %t4492 = getelementptr i64, ptr %t4485, i64 5
  store i64 %t4487, ptr %t4492
  %t4493 = musttail call fastcc i64 @"scheme.base:code_939"(i64 %t4487, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4493
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4494 = call i64 @rt_null_p(i64 2)
  %t4495 = icmp ne i64 %t4494, 1
  br i1 %t4495, label %then1104, label %else1105
then1104:
  %t4496 = call i64 @rt_vector_length(i64 %a1)
  %t4497 = call i64 @rt_make_vector(i64 %t4496, i64 0)
  %t4498 = call ptr @rt_alloc_words(i64 6)
  %t4499 = ptrtoint ptr %t4498 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_937" to i64), ptr %t4498
  %t4500 = or i64 %t4499, 4
  %t4501 = getelementptr i64, ptr %t4498, i64 1
  store i64 %t4496, ptr %t4501
  %t4502 = getelementptr i64, ptr %t4498, i64 2
  store i64 %t4497, ptr %t4502
  %t4503 = getelementptr i64, ptr %t4498, i64 3
  store i64 %a0, ptr %t4503
  %t4504 = getelementptr i64, ptr %t4498, i64 4
  store i64 %a1, ptr %t4504
  %t4505 = getelementptr i64, ptr %t4498, i64 5
  store i64 %t4500, ptr %t4505
  %t4506 = musttail call fastcc i64 @"scheme.base:code_937"(i64 %t4500, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4506
else1105:
  %t4507 = call i64 @rt_cons(i64 %a1, i64 2)
  %t4508 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4508)
  %t4509 = and i64 %t4508, -8
  %t4510 = inttoptr i64 %t4509 to ptr
  %t4511 = load i64, ptr %t4510
  %t4512 = inttoptr i64 %t4511 to ptr
  %t4513 = call fastcc i64%t4512(i64 %t4508, i64 1, i64 %t4507, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4514 = call i64 @rt_make_vector(i64 %t4513, i64 0)
  %t4515 = call ptr @rt_alloc_words(i64 6)
  %t4516 = ptrtoint ptr %t4515 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_939" to i64), ptr %t4515
  %t4517 = or i64 %t4516, 4
  %t4518 = getelementptr i64, ptr %t4515, i64 1
  store i64 %t4513, ptr %t4518
  %t4519 = getelementptr i64, ptr %t4515, i64 2
  store i64 %t4514, ptr %t4519
  %t4520 = getelementptr i64, ptr %t4515, i64 3
  store i64 %a0, ptr %t4520
  %t4521 = getelementptr i64, ptr %t4515, i64 4
  store i64 %t4507, ptr %t4521
  %t4522 = getelementptr i64, ptr %t4515, i64 5
  store i64 %t4517, ptr %t4522
  %t4523 = musttail call fastcc i64 @"scheme.base:code_939"(i64 %t4517, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4523
}

define fastcc i64 @"scheme.base:code_956"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4527 = icmp eq i64 %argc, 1
  br i1 %t4527, label %argok1107, label %arityerr1106
arityerr1106:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.345)
  unreachable
argok1107:
  %t4528 = and i64 %self, -8
  %t4529 = inttoptr i64 %t4528 to ptr
  %t4530 = getelementptr i64, ptr %t4529, i64 1
  %t4531 = load i64, ptr %t4530
  %t4532 = or i64 %a0, %t4531
  %t4533 = and i64 %t4532, 7
  %t4534 = icmp eq i64 %t4533, 0
  br i1 %t4534, label %fixfast1108, label %fixslow1109
fixfast1108:
  %t4535 = icmp eq i64 %a0, %t4531
  %t4536 = select i1 %t4535, i64 257, i64 1
  br label %fixmerge1110
fixslow1109:
  %t4537 = call i64 @rt_num_eq(i64 %a0, i64 %t4531)
  br label %fixmerge1110
fixmerge1110:
  %t4538 = phi i64 [ %t4536, %fixfast1108 ], [ %t4537, %fixslow1109 ]
  %t4539 = icmp ne i64 %t4538, 1
  br i1 %t4539, label %then1111, label %else1112
then1111:
  %t4540 = load i64, ptr @"emit.internal:void"
  %t4541 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4540, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4541
else1112:
  %t4542 = and i64 %self, -8
  %t4543 = inttoptr i64 %t4542 to ptr
  %t4544 = getelementptr i64, ptr %t4543, i64 3
  %t4545 = load i64, ptr %t4544
  %t4546 = call i64 @rt_vector_ref(i64 %t4545, i64 %a0)
  %t4547 = and i64 %self, -8
  %t4548 = inttoptr i64 %t4547 to ptr
  %t4549 = getelementptr i64, ptr %t4548, i64 2
  %t4550 = load i64, ptr %t4549
  call void @rt_check_callable(i64 %t4550)
  %t4551 = and i64 %t4550, -8
  %t4552 = inttoptr i64 %t4551 to ptr
  %t4553 = load i64, ptr %t4552
  %t4554 = inttoptr i64 %t4553 to ptr
  %t4555 = call fastcc i64%t4554(i64 %t4550, i64 1, i64 %t4546, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4556 = or i64 %a0, 8
  %t4557 = and i64 %t4556, 7
  %t4558 = icmp eq i64 %t4557, 0
  br i1 %t4558, label %fixfast1113, label %fixslow1114
fixfast1113:
  %t4559 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4560 = extractvalue {i64, i1} %t4559, 0
  %t4561 = extractvalue {i64, i1} %t4559, 1
  br i1 %t4561, label %fixslow1114, label %fixmerge1115
fixslow1114:
  %t4562 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1115
fixmerge1115:
  %t4563 = phi i64 [ %t4560, %fixfast1113 ], [ %t4562, %fixslow1114 ]
  %t4564 = musttail call fastcc i64 @"scheme.base:code_956"(i64 %self, i64 1, i64 %t4563, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4564
}

define fastcc i64 @"scheme.base:code_958"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4565 = icmp eq i64 %argc, 1
  br i1 %t4565, label %argok1117, label %arityerr1116
arityerr1116:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.347)
  unreachable
argok1117:
  %t4566 = and i64 %self, -8
  %t4567 = inttoptr i64 %t4566 to ptr
  %t4568 = getelementptr i64, ptr %t4567, i64 1
  %t4569 = load i64, ptr %t4568
  %t4570 = or i64 %a0, %t4569
  %t4571 = and i64 %t4570, 7
  %t4572 = icmp eq i64 %t4571, 0
  br i1 %t4572, label %fixfast1118, label %fixslow1119
fixfast1118:
  %t4573 = icmp eq i64 %a0, %t4569
  %t4574 = select i1 %t4573, i64 257, i64 1
  br label %fixmerge1120
fixslow1119:
  %t4575 = call i64 @rt_num_eq(i64 %a0, i64 %t4569)
  br label %fixmerge1120
fixmerge1120:
  %t4576 = phi i64 [ %t4574, %fixfast1118 ], [ %t4575, %fixslow1119 ]
  %t4577 = icmp ne i64 %t4576, 1
  br i1 %t4577, label %then1121, label %else1122
then1121:
  %t4578 = load i64, ptr @"emit.internal:void"
  %t4579 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4578, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4579
else1122:
  %t4580 = and i64 %self, -8
  %t4581 = inttoptr i64 %t4580 to ptr
  %t4582 = getelementptr i64, ptr %t4581, i64 3
  %t4583 = load i64, ptr %t4582
  %t4584 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4584)
  %t4585 = and i64 %t4584, -8
  %t4586 = inttoptr i64 %t4585 to ptr
  %t4587 = load i64, ptr %t4586
  %t4588 = inttoptr i64 %t4587 to ptr
  %t4589 = call fastcc i64%t4588(i64 %t4584, i64 2, i64 %t4583, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4590 = and i64 %self, -8
  %t4591 = inttoptr i64 %t4590 to ptr
  %t4592 = getelementptr i64, ptr %t4591, i64 2
  %t4593 = load i64, ptr %t4592
  call void @rt_check_callable(i64 %t4593)
  %t4594 = and i64 %t4593, -8
  %t4595 = inttoptr i64 %t4594 to ptr
  %t4596 = load i64, ptr %t4595
  %t4597 = inttoptr i64 %t4596 to ptr
  %t4598 = call i64 @rt_list_length(i64 %t4589)
  %t4599 = add i64 0, %t4598
  %t4600 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t4589, i64 8)
  %t4612 = getelementptr i64, ptr %t4600, i64 0
  %t4604 = load i64, ptr %t4612
  %t4613 = getelementptr i64, ptr %t4600, i64 1
  %t4605 = load i64, ptr %t4613
  %t4614 = getelementptr i64, ptr %t4600, i64 2
  %t4606 = load i64, ptr %t4614
  %t4615 = getelementptr i64, ptr %t4600, i64 3
  %t4607 = load i64, ptr %t4615
  %t4616 = getelementptr i64, ptr %t4600, i64 4
  %t4608 = load i64, ptr %t4616
  %t4617 = getelementptr i64, ptr %t4600, i64 5
  %t4609 = load i64, ptr %t4617
  %t4618 = getelementptr i64, ptr %t4600, i64 6
  %t4610 = load i64, ptr %t4618
  %t4619 = getelementptr i64, ptr %t4600, i64 7
  %t4611 = load i64, ptr %t4619
  %t4601 = icmp sgt i64 %t4599, 8
  %t4602 = getelementptr i64, ptr %t4600, i64 8
  %t4603 = select i1 %t4601, ptr %t4602, ptr null
  %t4620 = call fastcc i64%t4597(i64 %t4593, i64 %t4599, i64 %t4604, i64 %t4605, i64 %t4606, i64 %t4607, i64 %t4608, i64 %t4609, i64 %t4610, i64 %t4611, ptr %t4603)
  %t4621 = or i64 %a0, 8
  %t4622 = and i64 %t4621, 7
  %t4623 = icmp eq i64 %t4622, 0
  br i1 %t4623, label %fixfast1123, label %fixslow1124
fixfast1123:
  %t4624 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4625 = extractvalue {i64, i1} %t4624, 0
  %t4626 = extractvalue {i64, i1} %t4624, 1
  br i1 %t4626, label %fixslow1124, label %fixmerge1125
fixslow1124:
  %t4627 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1125
fixmerge1125:
  %t4628 = phi i64 [ %t4625, %fixfast1123 ], [ %t4627, %fixslow1124 ]
  %t4629 = musttail call fastcc i64 @"scheme.base:code_958"(i64 %self, i64 1, i64 %t4628, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4629
}

define fastcc i64 @"scheme.base:code:vector-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4630 = icmp sge i64 %argc, 2
  br i1 %t4630, label %argok1127, label %arityerr1126
arityerr1126:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.349)
  unreachable
argok1127:
  %t4631 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4631
  %t4632 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4632
  %t4633 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4633
  %t4634 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4634
  %t4635 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4635
  %t4636 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4636
  %t4637 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4637
  %t4638 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4638
  %t4639 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t4640 = call i64 @rt_null_p(i64 %t4639)
  %t4641 = icmp ne i64 %t4640, 1
  br i1 %t4641, label %then1128, label %else1129
then1128:
  %t4642 = call i64 @rt_vector_length(i64 %a1)
  %t4643 = call ptr @rt_alloc_words(i64 5)
  %t4644 = ptrtoint ptr %t4643 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_956" to i64), ptr %t4643
  %t4645 = or i64 %t4644, 4
  %t4646 = getelementptr i64, ptr %t4643, i64 1
  store i64 %t4642, ptr %t4646
  %t4647 = getelementptr i64, ptr %t4643, i64 2
  store i64 %a0, ptr %t4647
  %t4648 = getelementptr i64, ptr %t4643, i64 3
  store i64 %a1, ptr %t4648
  %t4649 = getelementptr i64, ptr %t4643, i64 4
  store i64 %t4645, ptr %t4649
  %t4650 = musttail call fastcc i64 @"scheme.base:code_956"(i64 %t4645, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4650
else1129:
  %t4651 = call i64 @rt_cons(i64 %a1, i64 %t4639)
  %t4652 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4652)
  %t4653 = and i64 %t4652, -8
  %t4654 = inttoptr i64 %t4653 to ptr
  %t4655 = load i64, ptr %t4654
  %t4656 = inttoptr i64 %t4655 to ptr
  %t4657 = call fastcc i64%t4656(i64 %t4652, i64 1, i64 %t4651, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4658 = call ptr @rt_alloc_words(i64 5)
  %t4659 = ptrtoint ptr %t4658 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_958" to i64), ptr %t4658
  %t4660 = or i64 %t4659, 4
  %t4661 = getelementptr i64, ptr %t4658, i64 1
  store i64 %t4657, ptr %t4661
  %t4662 = getelementptr i64, ptr %t4658, i64 2
  store i64 %a0, ptr %t4662
  %t4663 = getelementptr i64, ptr %t4658, i64 3
  store i64 %t4651, ptr %t4663
  %t4664 = getelementptr i64, ptr %t4658, i64 4
  store i64 %t4660, ptr %t4664
  %t4665 = musttail call fastcc i64 @"scheme.base:code_958"(i64 %t4660, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4665
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4666 = call i64 @rt_null_p(i64 2)
  %t4667 = icmp ne i64 %t4666, 1
  br i1 %t4667, label %then1130, label %else1131
then1130:
  %t4668 = call i64 @rt_vector_length(i64 %a1)
  %t4669 = call ptr @rt_alloc_words(i64 5)
  %t4670 = ptrtoint ptr %t4669 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_956" to i64), ptr %t4669
  %t4671 = or i64 %t4670, 4
  %t4672 = getelementptr i64, ptr %t4669, i64 1
  store i64 %t4668, ptr %t4672
  %t4673 = getelementptr i64, ptr %t4669, i64 2
  store i64 %a0, ptr %t4673
  %t4674 = getelementptr i64, ptr %t4669, i64 3
  store i64 %a1, ptr %t4674
  %t4675 = getelementptr i64, ptr %t4669, i64 4
  store i64 %t4671, ptr %t4675
  %t4676 = musttail call fastcc i64 @"scheme.base:code_956"(i64 %t4671, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4676
else1131:
  %t4677 = call i64 @rt_cons(i64 %a1, i64 2)
  %t4678 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4678)
  %t4679 = and i64 %t4678, -8
  %t4680 = inttoptr i64 %t4679 to ptr
  %t4681 = load i64, ptr %t4680
  %t4682 = inttoptr i64 %t4681 to ptr
  %t4683 = call fastcc i64%t4682(i64 %t4678, i64 1, i64 %t4677, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4684 = call ptr @rt_alloc_words(i64 5)
  %t4685 = ptrtoint ptr %t4684 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_958" to i64), ptr %t4684
  %t4686 = or i64 %t4685, 4
  %t4687 = getelementptr i64, ptr %t4684, i64 1
  store i64 %t4683, ptr %t4687
  %t4688 = getelementptr i64, ptr %t4684, i64 2
  store i64 %a0, ptr %t4688
  %t4689 = getelementptr i64, ptr %t4684, i64 3
  store i64 %t4677, ptr %t4689
  %t4690 = getelementptr i64, ptr %t4684, i64 4
  store i64 %t4686, ptr %t4690
  %t4691 = musttail call fastcc i64 @"scheme.base:code_958"(i64 %t4686, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4691
}

define fastcc i64 @"scheme.base:code:vec-min-len"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4695 = icmp eq i64 %argc, 1
  br i1 %t4695, label %argok1133, label %arityerr1132
arityerr1132:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.351)
  unreachable
argok1133:
  %t4696 = call i64 @rt_cdr(i64 %a0)
  %t4697 = call i64 @rt_null_p(i64 %t4696)
  %t4698 = icmp ne i64 %t4697, 1
  br i1 %t4698, label %then1134, label %else1135
then1134:
  %t4699 = call i64 @rt_car(i64 %a0)
  %t4700 = call i64 @rt_vector_length(i64 %t4699)
  ret i64 %t4700
else1135:
  %t4701 = call i64 @rt_car(i64 %a0)
  %t4702 = call i64 @rt_vector_length(i64 %t4701)
  %t4703 = call i64 @rt_cdr(i64 %a0)
  %t4704 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4704)
  %t4705 = and i64 %t4704, -8
  %t4706 = inttoptr i64 %t4705 to ptr
  %t4707 = load i64, ptr %t4706
  %t4708 = inttoptr i64 %t4707 to ptr
  %t4709 = call fastcc i64%t4708(i64 %t4704, i64 1, i64 %t4703, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4710 = or i64 %t4702, %t4709
  %t4711 = and i64 %t4710, 7
  %t4712 = icmp eq i64 %t4711, 0
  br i1 %t4712, label %fixfast1136, label %fixslow1137
fixfast1136:
  %t4713 = icmp slt i64 %t4702, %t4709
  %t4714 = select i1 %t4713, i64 257, i64 1
  br label %fixmerge1138
fixslow1137:
  %t4715 = call i64 @rt_lt(i64 %t4702, i64 %t4709)
  br label %fixmerge1138
fixmerge1138:
  %t4716 = phi i64 [ %t4714, %fixfast1136 ], [ %t4715, %fixslow1137 ]
  %t4717 = icmp ne i64 %t4716, 1
  br i1 %t4717, label %then1139, label %else1140
then1139:
  ret i64 %t4702
else1140:
  ret i64 %t4709
}

define fastcc i64 @"scheme.base:code:vec-nth"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4721 = icmp eq i64 %argc, 2
  br i1 %t4721, label %argok1142, label %arityerr1141
arityerr1141:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.353)
  unreachable
argok1142:
  %t4722 = call i64 @rt_null_p(i64 %a0)
  %t4723 = icmp ne i64 %t4722, 1
  br i1 %t4723, label %then1143, label %else1144
then1143:
  ret i64 2
else1144:
  %t4724 = call i64 @rt_car(i64 %a0)
  %t4725 = call i64 @rt_vector_ref(i64 %t4724, i64 %a1)
  %t4726 = call i64 @rt_cdr(i64 %a0)
  %t4727 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4727)
  %t4728 = and i64 %t4727, -8
  %t4729 = inttoptr i64 %t4728 to ptr
  %t4730 = load i64, ptr %t4729
  %t4731 = inttoptr i64 %t4730 to ptr
  %t4732 = call fastcc i64%t4731(i64 %t4727, i64 2, i64 %t4726, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4733 = call i64 @rt_cons(i64 %t4725, i64 %t4732)
  ret i64 %t4733
}

define fastcc i64 @"scheme.base:code_980"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4737 = icmp eq i64 %argc, 1
  br i1 %t4737, label %argok1146, label %arityerr1145
arityerr1145:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.355)
  unreachable
argok1146:
  %t4738 = and i64 %self, -8
  %t4739 = inttoptr i64 %t4738 to ptr
  %t4740 = getelementptr i64, ptr %t4739, i64 1
  %t4741 = load i64, ptr %t4740
  %t4742 = or i64 %a0, %t4741
  %t4743 = and i64 %t4742, 7
  %t4744 = icmp eq i64 %t4743, 0
  br i1 %t4744, label %fixfast1147, label %fixslow1148
fixfast1147:
  %t4745 = icmp eq i64 %a0, %t4741
  %t4746 = select i1 %t4745, i64 257, i64 1
  br label %fixmerge1149
fixslow1148:
  %t4747 = call i64 @rt_num_eq(i64 %a0, i64 %t4741)
  br label %fixmerge1149
fixmerge1149:
  %t4748 = phi i64 [ %t4746, %fixfast1147 ], [ %t4747, %fixslow1148 ]
  %t4749 = icmp ne i64 %t4748, 1
  br i1 %t4749, label %then1150, label %else1151
then1150:
  %t4750 = and i64 %self, -8
  %t4751 = inttoptr i64 %t4750 to ptr
  %t4752 = getelementptr i64, ptr %t4751, i64 2
  %t4753 = load i64, ptr %t4752
  ret i64 %t4753
else1151:
  %t4754 = and i64 %self, -8
  %t4755 = inttoptr i64 %t4754 to ptr
  %t4756 = getelementptr i64, ptr %t4755, i64 2
  %t4757 = load i64, ptr %t4756
  %t4758 = and i64 %self, -8
  %t4759 = inttoptr i64 %t4758 to ptr
  %t4760 = getelementptr i64, ptr %t4759, i64 3
  %t4761 = load i64, ptr %t4760
  %t4762 = or i64 %a0, %t4761
  %t4763 = and i64 %t4762, 7
  %t4764 = icmp eq i64 %t4763, 0
  br i1 %t4764, label %fixfast1152, label %fixslow1153
fixfast1152:
  %t4765 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t4761)
  %t4766 = extractvalue {i64, i1} %t4765, 0
  %t4767 = extractvalue {i64, i1} %t4765, 1
  br i1 %t4767, label %fixslow1153, label %fixmerge1154
fixslow1153:
  %t4768 = call i64 @rt_sub(i64 %a0, i64 %t4761)
  br label %fixmerge1154
fixmerge1154:
  %t4769 = phi i64 [ %t4766, %fixfast1152 ], [ %t4768, %fixslow1153 ]
  %t4770 = and i64 %self, -8
  %t4771 = inttoptr i64 %t4770 to ptr
  %t4772 = getelementptr i64, ptr %t4771, i64 4
  %t4773 = load i64, ptr %t4772
  %t4774 = call i64 @rt_string_ref(i64 %t4773, i64 %a0)
  %t4775 = call i64 @rt_vector_set(i64 %t4757, i64 %t4769, i64 %t4774)
  %t4776 = or i64 %a0, 8
  %t4777 = and i64 %t4776, 7
  %t4778 = icmp eq i64 %t4777, 0
  br i1 %t4778, label %fixfast1155, label %fixslow1156
fixfast1155:
  %t4779 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4780 = extractvalue {i64, i1} %t4779, 0
  %t4781 = extractvalue {i64, i1} %t4779, 1
  br i1 %t4781, label %fixslow1156, label %fixmerge1157
fixslow1156:
  %t4782 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1157
fixmerge1157:
  %t4783 = phi i64 [ %t4780, %fixfast1155 ], [ %t4782, %fixslow1156 ]
  %t4784 = musttail call fastcc i64 @"scheme.base:code_980"(i64 %self, i64 1, i64 %t4783, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4784
}

define fastcc i64 @"scheme.base:code:string->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4785 = icmp sge i64 %argc, 1
  br i1 %t4785, label %argok1159, label %arityerr1158
arityerr1158:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.357)
  unreachable
argok1159:
  %t4786 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4786
  %t4787 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4787
  %t4788 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4788
  %t4789 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4789
  %t4790 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4790
  %t4791 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4791
  %t4792 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4792
  %t4793 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4793
  %t4794 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t4795 = call i64 @rt_string_length(i64 %a0)
  %t4796 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4796)
  %t4797 = and i64 %t4796, -8
  %t4798 = inttoptr i64 %t4797 to ptr
  %t4799 = load i64, ptr %t4798
  %t4800 = inttoptr i64 %t4799 to ptr
  %t4801 = call fastcc i64%t4800(i64 %t4796, i64 1, i64 %t4794, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4802 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4802)
  %t4803 = and i64 %t4802, -8
  %t4804 = inttoptr i64 %t4803 to ptr
  %t4805 = load i64, ptr %t4804
  %t4806 = inttoptr i64 %t4805 to ptr
  %t4807 = call fastcc i64%t4806(i64 %t4802, i64 2, i64 %t4794, i64 %t4795, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4808 = load i64, ptr @.sym.slot.359
  %t4809 = icmp eq i64 %t4808, 0
  br i1 %t4809, label %intern1160, label %interned1161
intern1160:
  %t4810 = call i64 @rt_intern(ptr @.str.sym.358)
  store i64 %t4810, ptr @.sym.slot.359
  br label %interned1161
interned1161:
  %t4811 = phi i64 [ %t4808, %argok1159 ], [ %t4810, %intern1160 ]
  %t4812 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4812)
  %t4813 = and i64 %t4812, -8
  %t4814 = inttoptr i64 %t4813 to ptr
  %t4815 = load i64, ptr %t4814
  %t4816 = inttoptr i64 %t4815 to ptr
  %t4817 = call fastcc i64%t4816(i64 %t4812, i64 4, i64 %t4811, i64 %t4801, i64 %t4807, i64 %t4795, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4818 = or i64 %t4807, %t4801
  %t4819 = and i64 %t4818, 7
  %t4820 = icmp eq i64 %t4819, 0
  br i1 %t4820, label %fixfast1162, label %fixslow1163
fixfast1162:
  %t4821 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4807, i64 %t4801)
  %t4822 = extractvalue {i64, i1} %t4821, 0
  %t4823 = extractvalue {i64, i1} %t4821, 1
  br i1 %t4823, label %fixslow1163, label %fixmerge1164
fixslow1163:
  %t4824 = call i64 @rt_sub(i64 %t4807, i64 %t4801)
  br label %fixmerge1164
fixmerge1164:
  %t4825 = phi i64 [ %t4822, %fixfast1162 ], [ %t4824, %fixslow1163 ]
  %t4826 = call i64 @rt_make_vector(i64 %t4825, i64 0)
  %t4827 = call ptr @rt_alloc_words(i64 6)
  %t4828 = ptrtoint ptr %t4827 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_980" to i64), ptr %t4827
  %t4829 = or i64 %t4828, 4
  %t4830 = getelementptr i64, ptr %t4827, i64 1
  store i64 %t4807, ptr %t4830
  %t4831 = getelementptr i64, ptr %t4827, i64 2
  store i64 %t4826, ptr %t4831
  %t4832 = getelementptr i64, ptr %t4827, i64 3
  store i64 %t4801, ptr %t4832
  %t4833 = getelementptr i64, ptr %t4827, i64 4
  store i64 %a0, ptr %t4833
  %t4834 = getelementptr i64, ptr %t4827, i64 5
  store i64 %t4829, ptr %t4834
  %t4835 = musttail call fastcc i64 @"scheme.base:code_980"(i64 %t4829, i64 1, i64 %t4801, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4835
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4836 = call i64 @rt_string_length(i64 %a0)
  %t4837 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4837)
  %t4838 = and i64 %t4837, -8
  %t4839 = inttoptr i64 %t4838 to ptr
  %t4840 = load i64, ptr %t4839
  %t4841 = inttoptr i64 %t4840 to ptr
  %t4842 = call fastcc i64%t4841(i64 %t4837, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4843 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4843)
  %t4844 = and i64 %t4843, -8
  %t4845 = inttoptr i64 %t4844 to ptr
  %t4846 = load i64, ptr %t4845
  %t4847 = inttoptr i64 %t4846 to ptr
  %t4848 = call fastcc i64%t4847(i64 %t4843, i64 2, i64 2, i64 %t4836, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4849 = load i64, ptr @.sym.slot.359
  %t4850 = icmp eq i64 %t4849, 0
  br i1 %t4850, label %intern1165, label %interned1166
intern1165:
  %t4851 = call i64 @rt_intern(ptr @.str.sym.358)
  store i64 %t4851, ptr @.sym.slot.359
  br label %interned1166
interned1166:
  %t4852 = phi i64 [ %t4849, %entry ], [ %t4851, %intern1165 ]
  %t4853 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4853)
  %t4854 = and i64 %t4853, -8
  %t4855 = inttoptr i64 %t4854 to ptr
  %t4856 = load i64, ptr %t4855
  %t4857 = inttoptr i64 %t4856 to ptr
  %t4858 = call fastcc i64%t4857(i64 %t4853, i64 4, i64 %t4852, i64 %t4842, i64 %t4848, i64 %t4836, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4859 = or i64 %t4848, %t4842
  %t4860 = and i64 %t4859, 7
  %t4861 = icmp eq i64 %t4860, 0
  br i1 %t4861, label %fixfast1167, label %fixslow1168
fixfast1167:
  %t4862 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4848, i64 %t4842)
  %t4863 = extractvalue {i64, i1} %t4862, 0
  %t4864 = extractvalue {i64, i1} %t4862, 1
  br i1 %t4864, label %fixslow1168, label %fixmerge1169
fixslow1168:
  %t4865 = call i64 @rt_sub(i64 %t4848, i64 %t4842)
  br label %fixmerge1169
fixmerge1169:
  %t4866 = phi i64 [ %t4863, %fixfast1167 ], [ %t4865, %fixslow1168 ]
  %t4867 = call i64 @rt_make_vector(i64 %t4866, i64 0)
  %t4868 = call ptr @rt_alloc_words(i64 6)
  %t4869 = ptrtoint ptr %t4868 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_980" to i64), ptr %t4868
  %t4870 = or i64 %t4869, 4
  %t4871 = getelementptr i64, ptr %t4868, i64 1
  store i64 %t4848, ptr %t4871
  %t4872 = getelementptr i64, ptr %t4868, i64 2
  store i64 %t4867, ptr %t4872
  %t4873 = getelementptr i64, ptr %t4868, i64 3
  store i64 %t4842, ptr %t4873
  %t4874 = getelementptr i64, ptr %t4868, i64 4
  store i64 %a0, ptr %t4874
  %t4875 = getelementptr i64, ptr %t4868, i64 5
  store i64 %t4870, ptr %t4875
  %t4876 = musttail call fastcc i64 @"scheme.base:code_980"(i64 %t4870, i64 1, i64 %t4842, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4876
}

define fastcc i64 @"scheme.base:code:vector->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4880 = icmp sge i64 %argc, 1
  br i1 %t4880, label %argok1171, label %arityerr1170
arityerr1170:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.361)
  unreachable
argok1171:
  %t4881 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4881
  %t4882 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4882
  %t4883 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4883
  %t4884 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4884
  %t4885 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4885
  %t4886 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4886
  %t4887 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4887
  %t4888 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4888
  %t4889 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t4890 = call i64 @rt_vector_length(i64 %a0)
  %t4891 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4891)
  %t4892 = and i64 %t4891, -8
  %t4893 = inttoptr i64 %t4892 to ptr
  %t4894 = load i64, ptr %t4893
  %t4895 = inttoptr i64 %t4894 to ptr
  %t4896 = call fastcc i64%t4895(i64 %t4891, i64 1, i64 %t4889, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4897 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4897)
  %t4898 = and i64 %t4897, -8
  %t4899 = inttoptr i64 %t4898 to ptr
  %t4900 = load i64, ptr %t4899
  %t4901 = inttoptr i64 %t4900 to ptr
  %t4902 = call fastcc i64%t4901(i64 %t4897, i64 2, i64 %t4889, i64 %t4890, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4903 = load i64, ptr @.sym.slot.363
  %t4904 = icmp eq i64 %t4903, 0
  br i1 %t4904, label %intern1172, label %interned1173
intern1172:
  %t4905 = call i64 @rt_intern(ptr @.str.sym.362)
  store i64 %t4905, ptr @.sym.slot.363
  br label %interned1173
interned1173:
  %t4906 = phi i64 [ %t4903, %argok1171 ], [ %t4905, %intern1172 ]
  %t4907 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4907)
  %t4908 = and i64 %t4907, -8
  %t4909 = inttoptr i64 %t4908 to ptr
  %t4910 = load i64, ptr %t4909
  %t4911 = inttoptr i64 %t4910 to ptr
  %t4912 = call fastcc i64%t4911(i64 %t4907, i64 4, i64 %t4906, i64 %t4896, i64 %t4902, i64 %t4890, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4913 = load i64, ptr @"scheme.base:vector->list"
  call void @rt_check_callable(i64 %t4913)
  %t4914 = and i64 %t4913, -8
  %t4915 = inttoptr i64 %t4914 to ptr
  %t4916 = load i64, ptr %t4915
  %t4917 = inttoptr i64 %t4916 to ptr
  %t4918 = call fastcc i64%t4917(i64 %t4913, i64 3, i64 %a0, i64 %t4896, i64 %t4902, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4919 = call i64 @rt_list_to_string(i64 %t4918)
  ret i64 %t4919
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4920 = call i64 @rt_vector_length(i64 %a0)
  %t4921 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4921)
  %t4922 = and i64 %t4921, -8
  %t4923 = inttoptr i64 %t4922 to ptr
  %t4924 = load i64, ptr %t4923
  %t4925 = inttoptr i64 %t4924 to ptr
  %t4926 = call fastcc i64%t4925(i64 %t4921, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4927 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4927)
  %t4928 = and i64 %t4927, -8
  %t4929 = inttoptr i64 %t4928 to ptr
  %t4930 = load i64, ptr %t4929
  %t4931 = inttoptr i64 %t4930 to ptr
  %t4932 = call fastcc i64%t4931(i64 %t4927, i64 2, i64 2, i64 %t4920, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4933 = load i64, ptr @.sym.slot.363
  %t4934 = icmp eq i64 %t4933, 0
  br i1 %t4934, label %intern1174, label %interned1175
intern1174:
  %t4935 = call i64 @rt_intern(ptr @.str.sym.362)
  store i64 %t4935, ptr @.sym.slot.363
  br label %interned1175
interned1175:
  %t4936 = phi i64 [ %t4933, %entry ], [ %t4935, %intern1174 ]
  %t4937 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4937)
  %t4938 = and i64 %t4937, -8
  %t4939 = inttoptr i64 %t4938 to ptr
  %t4940 = load i64, ptr %t4939
  %t4941 = inttoptr i64 %t4940 to ptr
  %t4942 = call fastcc i64%t4941(i64 %t4937, i64 4, i64 %t4936, i64 %t4926, i64 %t4932, i64 %t4920, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4943 = load i64, ptr @"scheme.base:vector->list"
  call void @rt_check_callable(i64 %t4943)
  %t4944 = and i64 %t4943, -8
  %t4945 = inttoptr i64 %t4944 to ptr
  %t4946 = load i64, ptr %t4945
  %t4947 = inttoptr i64 %t4946 to ptr
  %t4948 = call fastcc i64%t4947(i64 %t4943, i64 3, i64 %a0, i64 %t4926, i64 %t4932, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4949 = call i64 @rt_list_to_string(i64 %t4948)
  ret i64 %t4949
}

define fastcc i64 @"scheme.base:code_1000"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4953 = icmp eq i64 %argc, 1
  br i1 %t4953, label %argok1177, label %arityerr1176
arityerr1176:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.365)
  unreachable
argok1177:
  %t4954 = and i64 %self, -8
  %t4955 = inttoptr i64 %t4954 to ptr
  %t4956 = getelementptr i64, ptr %t4955, i64 1
  %t4957 = load i64, ptr %t4956
  %t4958 = or i64 %a0, %t4957
  %t4959 = and i64 %t4958, 7
  %t4960 = icmp eq i64 %t4959, 0
  br i1 %t4960, label %fixfast1178, label %fixslow1179
fixfast1178:
  %t4961 = icmp eq i64 %a0, %t4957
  %t4962 = select i1 %t4961, i64 257, i64 1
  br label %fixmerge1180
fixslow1179:
  %t4963 = call i64 @rt_num_eq(i64 %a0, i64 %t4957)
  br label %fixmerge1180
fixmerge1180:
  %t4964 = phi i64 [ %t4962, %fixfast1178 ], [ %t4963, %fixslow1179 ]
  %t4965 = icmp ne i64 %t4964, 1
  br i1 %t4965, label %then1181, label %else1182
then1181:
  %t4966 = and i64 %self, -8
  %t4967 = inttoptr i64 %t4966 to ptr
  %t4968 = getelementptr i64, ptr %t4967, i64 2
  %t4969 = load i64, ptr %t4968
  ret i64 %t4969
else1182:
  %t4970 = and i64 %self, -8
  %t4971 = inttoptr i64 %t4970 to ptr
  %t4972 = getelementptr i64, ptr %t4971, i64 3
  %t4973 = load i64, ptr %t4972
  %t4974 = and i64 %self, -8
  %t4975 = inttoptr i64 %t4974 to ptr
  %t4976 = getelementptr i64, ptr %t4975, i64 4
  %t4977 = load i64, ptr %t4976
  %t4978 = and i64 %self, -8
  %t4979 = inttoptr i64 %t4978 to ptr
  %t4980 = getelementptr i64, ptr %t4979, i64 5
  %t4981 = load i64, ptr %t4980
  %t4982 = and i64 %self, -8
  %t4983 = inttoptr i64 %t4982 to ptr
  %t4984 = getelementptr i64, ptr %t4983, i64 6
  %t4985 = load i64, ptr %t4984
  %t4986 = load i64, ptr @"scheme.base:str-map-call"
  call void @rt_check_callable(i64 %t4986)
  %t4987 = and i64 %t4986, -8
  %t4988 = inttoptr i64 %t4987 to ptr
  %t4989 = load i64, ptr %t4988
  %t4990 = inttoptr i64 %t4989 to ptr
  %t4991 = call fastcc i64%t4990(i64 %t4986, i64 5, i64 %t4973, i64 %t4977, i64 %t4981, i64 %t4985, i64 %a0, i64 0, i64 0, i64 0, ptr null)
  %t4992 = call i64 @rt_char_p(i64 %t4991)
  %t4993 = icmp ne i64 %t4992, 1
  br i1 %t4993, label %then1183, label %else1184
then1183:
  %t4994 = and i64 %self, -8
  %t4995 = inttoptr i64 %t4994 to ptr
  %t4996 = getelementptr i64, ptr %t4995, i64 2
  %t4997 = load i64, ptr %t4996
  %t4998 = call i64 @rt_string_set(i64 %t4997, i64 %a0, i64 %t4991)
  %t4999 = or i64 %a0, 8
  %t5000 = and i64 %t4999, 7
  %t5001 = icmp eq i64 %t5000, 0
  br i1 %t5001, label %fixfast1185, label %fixslow1186
fixfast1185:
  %t5002 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5003 = extractvalue {i64, i1} %t5002, 0
  %t5004 = extractvalue {i64, i1} %t5002, 1
  br i1 %t5004, label %fixslow1186, label %fixmerge1187
fixslow1186:
  %t5005 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1187
fixmerge1187:
  %t5006 = phi i64 [ %t5003, %fixfast1185 ], [ %t5005, %fixslow1186 ]
  %t5007 = musttail call fastcc i64 @"scheme.base:code_1000"(i64 %self, i64 1, i64 %t5006, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5007
else1184:
  %t5008 = and i64 %self, -8
  %t5009 = inttoptr i64 %t5008 to ptr
  %t5010 = getelementptr i64, ptr %t5009, i64 3
  %t5011 = load i64, ptr %t5010
  %t5012 = and i64 %self, -8
  %t5013 = inttoptr i64 %t5012 to ptr
  %t5014 = getelementptr i64, ptr %t5013, i64 4
  %t5015 = load i64, ptr %t5014
  %t5016 = and i64 %self, -8
  %t5017 = inttoptr i64 %t5016 to ptr
  %t5018 = getelementptr i64, ptr %t5017, i64 5
  %t5019 = load i64, ptr %t5018
  %t5020 = and i64 %self, -8
  %t5021 = inttoptr i64 %t5020 to ptr
  %t5022 = getelementptr i64, ptr %t5021, i64 6
  %t5023 = load i64, ptr %t5022
  %t5024 = and i64 %self, -8
  %t5025 = inttoptr i64 %t5024 to ptr
  %t5026 = getelementptr i64, ptr %t5025, i64 1
  %t5027 = load i64, ptr %t5026
  %t5028 = or i64 %a0, 8
  %t5029 = and i64 %t5028, 7
  %t5030 = icmp eq i64 %t5029, 0
  br i1 %t5030, label %fixfast1188, label %fixslow1189
fixfast1188:
  %t5031 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5032 = extractvalue {i64, i1} %t5031, 0
  %t5033 = extractvalue {i64, i1} %t5031, 1
  br i1 %t5033, label %fixslow1189, label %fixmerge1190
fixslow1189:
  %t5034 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1190
fixmerge1190:
  %t5035 = phi i64 [ %t5032, %fixfast1188 ], [ %t5034, %fixslow1189 ]
  %t5036 = load i64, ptr @"scheme.base:str-map-piece"
  call void @rt_check_callable(i64 %t5036)
  %t5037 = and i64 %t5036, -8
  %t5038 = inttoptr i64 %t5037 to ptr
  %t5039 = load i64, ptr %t5038
  %t5040 = inttoptr i64 %t5039 to ptr
  %t5041 = call fastcc i64%t5040(i64 %t5036, i64 1, i64 %t4991, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5042 = and i64 %self, -8
  %t5043 = inttoptr i64 %t5042 to ptr
  %t5044 = getelementptr i64, ptr %t5043, i64 2
  %t5045 = load i64, ptr %t5044
  %t5046 = call i64 @rt_substring(i64 %t5045, i64 0, i64 %a0)
  %t5047 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t5047)
  %t5048 = and i64 %t5047, -8
  %t5049 = inttoptr i64 %t5048 to ptr
  %t5050 = load i64, ptr %t5049
  %t5051 = inttoptr i64 %t5050 to ptr
  %t5052 = call fastcc i64%t5051(i64 %t5047, i64 2, i64 %t5041, i64 %t5046, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5053 = load i64, ptr @"scheme.base:str-map-rest"
  call void @rt_check_callable(i64 %t5053)
  %t5054 = and i64 %t5053, -8
  %t5055 = inttoptr i64 %t5054 to ptr
  %t5056 = load i64, ptr %t5055
  %t5057 = inttoptr i64 %t5056 to ptr
  %t5058 = musttail call fastcc i64 %t5057(i64 %t5053, i64 7, i64 %t5011, i64 %t5015, i64 %t5019, i64 %t5023, i64 %t5027, i64 %t5035, i64 %t5052, i64 0, ptr null)
  ret i64 %t5058
}

define fastcc i64 @"scheme.base:code:string-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t5059 = icmp sge i64 %argc, 2
  br i1 %t5059, label %argok1192, label %arityerr1191
arityerr1191:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.367)
  unreachable
argok1192:
  %t5060 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t5060
  %t5061 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t5061
  %t5062 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t5062
  %t5063 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t5063
  %t5064 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t5064
  %t5065 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t5065
  %t5066 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t5066
  %t5067 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t5067
  %t5068 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t5069 = call i64 @rt_cons(i64 %a1, i64 %t5068)
  %t5070 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5070)
  %t5071 = and i64 %t5070, -8
  %t5072 = inttoptr i64 %t5071 to ptr
  %t5073 = load i64, ptr %t5072
  %t5074 = inttoptr i64 %t5073 to ptr
  %t5075 = call fastcc i64%t5074(i64 %t5070, i64 1, i64 %t5069, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5076 = call i64 @rt_make_string_fill(i64 %t5075, i64 8201)
  %t5077 = call ptr @rt_alloc_words(i64 8)
  %t5078 = ptrtoint ptr %t5077 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1000" to i64), ptr %t5077
  %t5079 = or i64 %t5078, 4
  %t5080 = getelementptr i64, ptr %t5077, i64 1
  store i64 %t5075, ptr %t5080
  %t5081 = getelementptr i64, ptr %t5077, i64 2
  store i64 %t5076, ptr %t5081
  %t5082 = getelementptr i64, ptr %t5077, i64 3
  store i64 %a0, ptr %t5082
  %t5083 = getelementptr i64, ptr %t5077, i64 4
  store i64 %a1, ptr %t5083
  %t5084 = getelementptr i64, ptr %t5077, i64 5
  store i64 %t5068, ptr %t5084
  %t5085 = getelementptr i64, ptr %t5077, i64 6
  store i64 %t5069, ptr %t5085
  %t5086 = getelementptr i64, ptr %t5077, i64 7
  store i64 %t5079, ptr %t5086
  %t5087 = musttail call fastcc i64 @"scheme.base:code_1000"(i64 %t5079, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5087
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5088 = call i64 @rt_cons(i64 %a1, i64 2)
  %t5089 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5089)
  %t5090 = and i64 %t5089, -8
  %t5091 = inttoptr i64 %t5090 to ptr
  %t5092 = load i64, ptr %t5091
  %t5093 = inttoptr i64 %t5092 to ptr
  %t5094 = call fastcc i64%t5093(i64 %t5089, i64 1, i64 %t5088, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5095 = call i64 @rt_make_string_fill(i64 %t5094, i64 8201)
  %t5096 = call ptr @rt_alloc_words(i64 8)
  %t5097 = ptrtoint ptr %t5096 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1000" to i64), ptr %t5096
  %t5098 = or i64 %t5097, 4
  %t5099 = getelementptr i64, ptr %t5096, i64 1
  store i64 %t5094, ptr %t5099
  %t5100 = getelementptr i64, ptr %t5096, i64 2
  store i64 %t5095, ptr %t5100
  %t5101 = getelementptr i64, ptr %t5096, i64 3
  store i64 %a0, ptr %t5101
  %t5102 = getelementptr i64, ptr %t5096, i64 4
  store i64 %a1, ptr %t5102
  %t5103 = getelementptr i64, ptr %t5096, i64 5
  store i64 2, ptr %t5103
  %t5104 = getelementptr i64, ptr %t5096, i64 6
  store i64 %t5088, ptr %t5104
  %t5105 = getelementptr i64, ptr %t5096, i64 7
  store i64 %t5098, ptr %t5105
  %t5106 = musttail call fastcc i64 @"scheme.base:code_1000"(i64 %t5098, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5106
}

define fastcc i64 @"scheme.base:code:str-map-call"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5110 = icmp eq i64 %argc, 5
  br i1 %t5110, label %argok1194, label %arityerr1193
arityerr1193:
  call void @rt_arity_error(i64 5, i64 %argc, ptr @.proc.369)
  unreachable
argok1194:
  %t5111 = call i64 @rt_null_p(i64 %a2)
  %t5112 = icmp ne i64 %t5111, 1
  br i1 %t5112, label %then1195, label %else1196
then1195:
  %t5113 = call i64 @rt_string_ref(i64 %a1, i64 %a4)
  call void @rt_check_callable(i64 %a0)
  %t5114 = and i64 %a0, -8
  %t5115 = inttoptr i64 %t5114 to ptr
  %t5116 = load i64, ptr %t5115
  %t5117 = inttoptr i64 %t5116 to ptr
  %t5118 = musttail call fastcc i64 %t5117(i64 %a0, i64 1, i64 %t5113, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5118
else1196:
  %t5119 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5119)
  %t5120 = and i64 %t5119, -8
  %t5121 = inttoptr i64 %t5120 to ptr
  %t5122 = load i64, ptr %t5121
  %t5123 = inttoptr i64 %t5122 to ptr
  %t5124 = call fastcc i64%t5123(i64 %t5119, i64 2, i64 %a3, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  call void @rt_check_callable(i64 %a0)
  %t5125 = and i64 %a0, -8
  %t5126 = inttoptr i64 %t5125 to ptr
  %t5127 = load i64, ptr %t5126
  %t5128 = inttoptr i64 %t5127 to ptr
  %t5129 = call i64 @rt_list_length(i64 %t5124)
  %t5130 = add i64 0, %t5129
  %t5131 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t5124, i64 8)
  %t5143 = getelementptr i64, ptr %t5131, i64 0
  %t5135 = load i64, ptr %t5143
  %t5144 = getelementptr i64, ptr %t5131, i64 1
  %t5136 = load i64, ptr %t5144
  %t5145 = getelementptr i64, ptr %t5131, i64 2
  %t5137 = load i64, ptr %t5145
  %t5146 = getelementptr i64, ptr %t5131, i64 3
  %t5138 = load i64, ptr %t5146
  %t5147 = getelementptr i64, ptr %t5131, i64 4
  %t5139 = load i64, ptr %t5147
  %t5148 = getelementptr i64, ptr %t5131, i64 5
  %t5140 = load i64, ptr %t5148
  %t5149 = getelementptr i64, ptr %t5131, i64 6
  %t5141 = load i64, ptr %t5149
  %t5150 = getelementptr i64, ptr %t5131, i64 7
  %t5142 = load i64, ptr %t5150
  %t5132 = icmp sgt i64 %t5130, 8
  %t5133 = getelementptr i64, ptr %t5131, i64 8
  %t5134 = select i1 %t5132, ptr %t5133, ptr null
  %t5151 = musttail call fastcc i64 %t5128(i64 %a0, i64 %t5130, i64 %t5135, i64 %t5136, i64 %t5137, i64 %t5138, i64 %t5139, i64 %t5140, i64 %t5141, i64 %t5142, ptr %t5134)
  ret i64 %t5151
}

define fastcc i64 @"scheme.base:code:str-map-piece"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5155 = icmp eq i64 %argc, 1
  br i1 %t5155, label %argok1198, label %arityerr1197
arityerr1197:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.371)
  unreachable
argok1198:
  %t5156 = call i64 @rt_char_p(i64 %a0)
  %t5157 = icmp ne i64 %t5156, 1
  br i1 %t5157, label %then1199, label %else1200
then1199:
  %t5158 = load i64, ptr @"scheme.base:string"
  call void @rt_check_callable(i64 %t5158)
  %t5159 = and i64 %t5158, -8
  %t5160 = inttoptr i64 %t5159 to ptr
  %t5161 = load i64, ptr %t5160
  %t5162 = inttoptr i64 %t5161 to ptr
  %t5163 = musttail call fastcc i64 %t5162(i64 %t5158, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5163
else1200:
  %t5164 = call i64 @rt_string_p(i64 %a0)
  %t5165 = icmp ne i64 %t5164, 1
  br i1 %t5165, label %then1201, label %else1202
then1201:
  ret i64 %a0
else1202:
  %t5166 = call i64 @rt_make_string(ptr @.str.lit.372, i64 64)
  %t5167 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t5167)
  %t5168 = and i64 %t5167, -8
  %t5169 = inttoptr i64 %t5168 to ptr
  %t5170 = load i64, ptr %t5169
  %t5171 = inttoptr i64 %t5170 to ptr
  %t5172 = musttail call fastcc i64 %t5171(i64 %t5167, i64 2, i64 %t5166, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5172
}

define fastcc i64 @"scheme.base:code:str-map-rest"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5176 = icmp eq i64 %argc, 7
  br i1 %t5176, label %argok1204, label %arityerr1203
arityerr1203:
  call void @rt_arity_error(i64 7, i64 %argc, ptr @.proc.374)
  unreachable
argok1204:
  %t5177 = or i64 %a5, %a4
  %t5178 = and i64 %t5177, 7
  %t5179 = icmp eq i64 %t5178, 0
  br i1 %t5179, label %fixfast1205, label %fixslow1206
fixfast1205:
  %t5180 = icmp eq i64 %a5, %a4
  %t5181 = select i1 %t5180, i64 257, i64 1
  br label %fixmerge1207
fixslow1206:
  %t5182 = call i64 @rt_num_eq(i64 %a5, i64 %a4)
  br label %fixmerge1207
fixmerge1207:
  %t5183 = phi i64 [ %t5181, %fixfast1205 ], [ %t5182, %fixslow1206 ]
  %t5184 = icmp ne i64 %t5183, 1
  br i1 %t5184, label %then1208, label %else1209
then1208:
  %t5185 = load i64, ptr @"scheme.base:str-concat-reverse"
  call void @rt_check_callable(i64 %t5185)
  %t5186 = and i64 %t5185, -8
  %t5187 = inttoptr i64 %t5186 to ptr
  %t5188 = load i64, ptr %t5187
  %t5189 = inttoptr i64 %t5188 to ptr
  %t5190 = musttail call fastcc i64 %t5189(i64 %t5185, i64 1, i64 %a6, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5190
else1209:
  %t5191 = or i64 %a5, 8
  %t5192 = and i64 %t5191, 7
  %t5193 = icmp eq i64 %t5192, 0
  br i1 %t5193, label %fixfast1210, label %fixslow1211
fixfast1210:
  %t5194 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a5, i64 8)
  %t5195 = extractvalue {i64, i1} %t5194, 0
  %t5196 = extractvalue {i64, i1} %t5194, 1
  br i1 %t5196, label %fixslow1211, label %fixmerge1212
fixslow1211:
  %t5197 = call i64 @rt_add(i64 %a5, i64 8)
  br label %fixmerge1212
fixmerge1212:
  %t5198 = phi i64 [ %t5195, %fixfast1210 ], [ %t5197, %fixslow1211 ]
  %t5199 = load i64, ptr @"scheme.base:str-map-call"
  call void @rt_check_callable(i64 %t5199)
  %t5200 = and i64 %t5199, -8
  %t5201 = inttoptr i64 %t5200 to ptr
  %t5202 = load i64, ptr %t5201
  %t5203 = inttoptr i64 %t5202 to ptr
  %t5204 = call fastcc i64%t5203(i64 %t5199, i64 5, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a5, i64 0, i64 0, i64 0, ptr null)
  %t5205 = load i64, ptr @"scheme.base:str-map-piece"
  call void @rt_check_callable(i64 %t5205)
  %t5206 = and i64 %t5205, -8
  %t5207 = inttoptr i64 %t5206 to ptr
  %t5208 = load i64, ptr %t5207
  %t5209 = inttoptr i64 %t5208 to ptr
  %t5210 = call fastcc i64%t5209(i64 %t5205, i64 1, i64 %t5204, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5211 = call i64 @rt_cons(i64 %t5210, i64 %a6)
  %t5212 = load i64, ptr @"scheme.base:str-map-rest"
  call void @rt_check_callable(i64 %t5212)
  %t5213 = and i64 %t5212, -8
  %t5214 = inttoptr i64 %t5213 to ptr
  %t5215 = load i64, ptr %t5214
  %t5216 = inttoptr i64 %t5215 to ptr
  %t5217 = musttail call fastcc i64 %t5216(i64 %t5212, i64 7, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %t5198, i64 %t5211, i64 0, ptr null)
  ret i64 %t5217
}

define fastcc i64 @"scheme.base:code_1035"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5221 = icmp eq i64 %argc, 1
  br i1 %t5221, label %argok1214, label %arityerr1213
arityerr1213:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.376)
  unreachable
argok1214:
  %t5222 = and i64 %self, -8
  %t5223 = inttoptr i64 %t5222 to ptr
  %t5224 = getelementptr i64, ptr %t5223, i64 1
  %t5225 = load i64, ptr %t5224
  %t5226 = or i64 %a0, %t5225
  %t5227 = and i64 %t5226, 7
  %t5228 = icmp eq i64 %t5227, 0
  br i1 %t5228, label %fixfast1215, label %fixslow1216
fixfast1215:
  %t5229 = icmp eq i64 %a0, %t5225
  %t5230 = select i1 %t5229, i64 257, i64 1
  br label %fixmerge1217
fixslow1216:
  %t5231 = call i64 @rt_num_eq(i64 %a0, i64 %t5225)
  br label %fixmerge1217
fixmerge1217:
  %t5232 = phi i64 [ %t5230, %fixfast1215 ], [ %t5231, %fixslow1216 ]
  %t5233 = icmp ne i64 %t5232, 1
  br i1 %t5233, label %then1218, label %else1219
then1218:
  %t5234 = and i64 %self, -8
  %t5235 = inttoptr i64 %t5234 to ptr
  %t5236 = getelementptr i64, ptr %t5235, i64 3
  %t5237 = load i64, ptr %t5236
  %t5238 = call i64 @rt_cdr(i64 %t5237)
  %t5239 = and i64 %self, -8
  %t5240 = inttoptr i64 %t5239 to ptr
  %t5241 = getelementptr i64, ptr %t5240, i64 4
  %t5242 = load i64, ptr %t5241
  %t5243 = and i64 %self, -8
  %t5244 = inttoptr i64 %t5243 to ptr
  %t5245 = getelementptr i64, ptr %t5244, i64 2
  %t5246 = load i64, ptr %t5245
  %t5247 = musttail call fastcc i64 @"scheme.base:code_1033"(i64 %t5246, i64 2, i64 %t5238, i64 %t5242, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5247
else1219:
  %t5248 = and i64 %self, -8
  %t5249 = inttoptr i64 %t5248 to ptr
  %t5250 = getelementptr i64, ptr %t5249, i64 5
  %t5251 = load i64, ptr %t5250
  %t5252 = and i64 %self, -8
  %t5253 = inttoptr i64 %t5252 to ptr
  %t5254 = getelementptr i64, ptr %t5253, i64 4
  %t5255 = load i64, ptr %t5254
  %t5256 = or i64 %t5255, %a0
  %t5257 = and i64 %t5256, 7
  %t5258 = icmp eq i64 %t5257, 0
  br i1 %t5258, label %fixfast1220, label %fixslow1221
fixfast1220:
  %t5259 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5255, i64 %a0)
  %t5260 = extractvalue {i64, i1} %t5259, 0
  %t5261 = extractvalue {i64, i1} %t5259, 1
  br i1 %t5261, label %fixslow1221, label %fixmerge1222
fixslow1221:
  %t5262 = call i64 @rt_add(i64 %t5255, i64 %a0)
  br label %fixmerge1222
fixmerge1222:
  %t5263 = phi i64 [ %t5260, %fixfast1220 ], [ %t5262, %fixslow1221 ]
  %t5264 = and i64 %self, -8
  %t5265 = inttoptr i64 %t5264 to ptr
  %t5266 = getelementptr i64, ptr %t5265, i64 6
  %t5267 = load i64, ptr %t5266
  %t5268 = call i64 @rt_string_ref(i64 %t5267, i64 %a0)
  %t5269 = call i64 @rt_string_set(i64 %t5251, i64 %t5263, i64 %t5268)
  %t5270 = or i64 %a0, 8
  %t5271 = and i64 %t5270, 7
  %t5272 = icmp eq i64 %t5271, 0
  br i1 %t5272, label %fixfast1223, label %fixslow1224
fixfast1223:
  %t5273 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5274 = extractvalue {i64, i1} %t5273, 0
  %t5275 = extractvalue {i64, i1} %t5273, 1
  br i1 %t5275, label %fixslow1224, label %fixmerge1225
fixslow1224:
  %t5276 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1225
fixmerge1225:
  %t5277 = phi i64 [ %t5274, %fixfast1223 ], [ %t5276, %fixslow1224 ]
  %t5278 = musttail call fastcc i64 @"scheme.base:code_1035"(i64 %self, i64 1, i64 %t5277, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5278
}

define fastcc i64 @"scheme.base:code_1033"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5279 = icmp eq i64 %argc, 2
  br i1 %t5279, label %argok1227, label %arityerr1226
arityerr1226:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.378)
  unreachable
argok1227:
  %t5280 = call i64 @rt_null_p(i64 %a0)
  %t5281 = icmp ne i64 %t5280, 1
  br i1 %t5281, label %then1228, label %else1229
then1228:
  %t5282 = and i64 %self, -8
  %t5283 = inttoptr i64 %t5282 to ptr
  %t5284 = getelementptr i64, ptr %t5283, i64 1
  %t5285 = load i64, ptr %t5284
  ret i64 %t5285
else1229:
  %t5286 = call i64 @rt_car(i64 %a0)
  %t5287 = call i64 @rt_string_length(i64 %t5286)
  %t5288 = or i64 %a1, %t5287
  %t5289 = and i64 %t5288, 7
  %t5290 = icmp eq i64 %t5289, 0
  br i1 %t5290, label %fixfast1230, label %fixslow1231
fixfast1230:
  %t5291 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a1, i64 %t5287)
  %t5292 = extractvalue {i64, i1} %t5291, 0
  %t5293 = extractvalue {i64, i1} %t5291, 1
  br i1 %t5293, label %fixslow1231, label %fixmerge1232
fixslow1231:
  %t5294 = call i64 @rt_sub(i64 %a1, i64 %t5287)
  br label %fixmerge1232
fixmerge1232:
  %t5295 = phi i64 [ %t5292, %fixfast1230 ], [ %t5294, %fixslow1231 ]
  %t5296 = call ptr @rt_alloc_words(i64 8)
  %t5297 = ptrtoint ptr %t5296 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1035" to i64), ptr %t5296
  %t5298 = or i64 %t5297, 4
  %t5299 = getelementptr i64, ptr %t5296, i64 1
  store i64 %t5287, ptr %t5299
  %t5300 = and i64 %self, -8
  %t5301 = inttoptr i64 %t5300 to ptr
  %t5302 = getelementptr i64, ptr %t5301, i64 2
  %t5303 = load i64, ptr %t5302
  %t5304 = getelementptr i64, ptr %t5296, i64 2
  store i64 %t5303, ptr %t5304
  %t5305 = getelementptr i64, ptr %t5296, i64 3
  store i64 %a0, ptr %t5305
  %t5306 = getelementptr i64, ptr %t5296, i64 4
  store i64 %t5295, ptr %t5306
  %t5307 = and i64 %self, -8
  %t5308 = inttoptr i64 %t5307 to ptr
  %t5309 = getelementptr i64, ptr %t5308, i64 1
  %t5310 = load i64, ptr %t5309
  %t5311 = getelementptr i64, ptr %t5296, i64 5
  store i64 %t5310, ptr %t5311
  %t5312 = getelementptr i64, ptr %t5296, i64 6
  store i64 %t5286, ptr %t5312
  %t5313 = getelementptr i64, ptr %t5296, i64 7
  store i64 %t5298, ptr %t5313
  %t5314 = musttail call fastcc i64 @"scheme.base:code_1035"(i64 %t5298, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5314
}

define fastcc i64 @"scheme.base:code:str-concat-reverse"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5315 = icmp eq i64 %argc, 1
  br i1 %t5315, label %argok1234, label %arityerr1233
arityerr1233:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.380)
  unreachable
argok1234:
  %t5316 = load i64, ptr @"scheme.base:str-total-length"
  call void @rt_check_callable(i64 %t5316)
  %t5317 = and i64 %t5316, -8
  %t5318 = inttoptr i64 %t5317 to ptr
  %t5319 = load i64, ptr %t5318
  %t5320 = inttoptr i64 %t5319 to ptr
  %t5321 = call fastcc i64%t5320(i64 %t5316, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5322 = call i64 @rt_make_string_fill(i64 %t5321, i64 8201)
  %t5323 = call ptr @rt_alloc_words(i64 3)
  %t5324 = ptrtoint ptr %t5323 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1033" to i64), ptr %t5323
  %t5325 = or i64 %t5324, 4
  %t5326 = getelementptr i64, ptr %t5323, i64 1
  store i64 %t5322, ptr %t5326
  %t5327 = getelementptr i64, ptr %t5323, i64 2
  store i64 %t5325, ptr %t5327
  %t5328 = call i64 @rt_string_length(i64 %t5322)
  %t5329 = musttail call fastcc i64 @"scheme.base:code_1033"(i64 %t5325, i64 2, i64 %a0, i64 %t5328, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5329
}

define fastcc i64 @"scheme.base:code:str-total-length"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5333 = icmp eq i64 %argc, 2
  br i1 %t5333, label %argok1236, label %arityerr1235
arityerr1235:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.382)
  unreachable
argok1236:
  %t5334 = call i64 @rt_null_p(i64 %a0)
  %t5335 = icmp ne i64 %t5334, 1
  br i1 %t5335, label %then1237, label %else1238
then1237:
  ret i64 %a1
else1238:
  %t5336 = call i64 @rt_cdr(i64 %a0)
  %t5337 = call i64 @rt_car(i64 %a0)
  %t5338 = call i64 @rt_string_length(i64 %t5337)
  %t5339 = or i64 %a1, %t5338
  %t5340 = and i64 %t5339, 7
  %t5341 = icmp eq i64 %t5340, 0
  br i1 %t5341, label %fixfast1239, label %fixslow1240
fixfast1239:
  %t5342 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t5338)
  %t5343 = extractvalue {i64, i1} %t5342, 0
  %t5344 = extractvalue {i64, i1} %t5342, 1
  br i1 %t5344, label %fixslow1240, label %fixmerge1241
fixslow1240:
  %t5345 = call i64 @rt_add(i64 %a1, i64 %t5338)
  br label %fixmerge1241
fixmerge1241:
  %t5346 = phi i64 [ %t5343, %fixfast1239 ], [ %t5345, %fixslow1240 ]
  %t5347 = load i64, ptr @"scheme.base:str-total-length"
  call void @rt_check_callable(i64 %t5347)
  %t5348 = and i64 %t5347, -8
  %t5349 = inttoptr i64 %t5348 to ptr
  %t5350 = load i64, ptr %t5349
  %t5351 = inttoptr i64 %t5350 to ptr
  %t5352 = musttail call fastcc i64 %t5351(i64 %t5347, i64 2, i64 %t5336, i64 %t5346, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5352
}

define fastcc i64 @"scheme.base:code_1055"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5356 = icmp eq i64 %argc, 1
  br i1 %t5356, label %argok1243, label %arityerr1242
arityerr1242:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.384)
  unreachable
argok1243:
  %t5357 = and i64 %self, -8
  %t5358 = inttoptr i64 %t5357 to ptr
  %t5359 = getelementptr i64, ptr %t5358, i64 1
  %t5360 = load i64, ptr %t5359
  %t5361 = or i64 %a0, %t5360
  %t5362 = and i64 %t5361, 7
  %t5363 = icmp eq i64 %t5362, 0
  br i1 %t5363, label %fixfast1244, label %fixslow1245
fixfast1244:
  %t5364 = icmp eq i64 %a0, %t5360
  %t5365 = select i1 %t5364, i64 257, i64 1
  br label %fixmerge1246
fixslow1245:
  %t5366 = call i64 @rt_num_eq(i64 %a0, i64 %t5360)
  br label %fixmerge1246
fixmerge1246:
  %t5367 = phi i64 [ %t5365, %fixfast1244 ], [ %t5366, %fixslow1245 ]
  %t5368 = icmp ne i64 %t5367, 1
  br i1 %t5368, label %then1247, label %else1248
then1247:
  %t5369 = load i64, ptr @"emit.internal:void"
  %t5370 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5369, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5370
else1248:
  %t5371 = and i64 %self, -8
  %t5372 = inttoptr i64 %t5371 to ptr
  %t5373 = getelementptr i64, ptr %t5372, i64 3
  %t5374 = load i64, ptr %t5373
  %t5375 = call i64 @rt_string_ref(i64 %t5374, i64 %a0)
  %t5376 = and i64 %self, -8
  %t5377 = inttoptr i64 %t5376 to ptr
  %t5378 = getelementptr i64, ptr %t5377, i64 2
  %t5379 = load i64, ptr %t5378
  call void @rt_check_callable(i64 %t5379)
  %t5380 = and i64 %t5379, -8
  %t5381 = inttoptr i64 %t5380 to ptr
  %t5382 = load i64, ptr %t5381
  %t5383 = inttoptr i64 %t5382 to ptr
  %t5384 = call fastcc i64%t5383(i64 %t5379, i64 1, i64 %t5375, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5385 = or i64 %a0, 8
  %t5386 = and i64 %t5385, 7
  %t5387 = icmp eq i64 %t5386, 0
  br i1 %t5387, label %fixfast1249, label %fixslow1250
fixfast1249:
  %t5388 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5389 = extractvalue {i64, i1} %t5388, 0
  %t5390 = extractvalue {i64, i1} %t5388, 1
  br i1 %t5390, label %fixslow1250, label %fixmerge1251
fixslow1250:
  %t5391 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1251
fixmerge1251:
  %t5392 = phi i64 [ %t5389, %fixfast1249 ], [ %t5391, %fixslow1250 ]
  %t5393 = musttail call fastcc i64 @"scheme.base:code_1055"(i64 %self, i64 1, i64 %t5392, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5393
}

define fastcc i64 @"scheme.base:code_1057"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5394 = icmp eq i64 %argc, 1
  br i1 %t5394, label %argok1253, label %arityerr1252
arityerr1252:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.386)
  unreachable
argok1253:
  %t5395 = and i64 %self, -8
  %t5396 = inttoptr i64 %t5395 to ptr
  %t5397 = getelementptr i64, ptr %t5396, i64 1
  %t5398 = load i64, ptr %t5397
  %t5399 = or i64 %a0, %t5398
  %t5400 = and i64 %t5399, 7
  %t5401 = icmp eq i64 %t5400, 0
  br i1 %t5401, label %fixfast1254, label %fixslow1255
fixfast1254:
  %t5402 = icmp eq i64 %a0, %t5398
  %t5403 = select i1 %t5402, i64 257, i64 1
  br label %fixmerge1256
fixslow1255:
  %t5404 = call i64 @rt_num_eq(i64 %a0, i64 %t5398)
  br label %fixmerge1256
fixmerge1256:
  %t5405 = phi i64 [ %t5403, %fixfast1254 ], [ %t5404, %fixslow1255 ]
  %t5406 = icmp ne i64 %t5405, 1
  br i1 %t5406, label %then1257, label %else1258
then1257:
  %t5407 = load i64, ptr @"emit.internal:void"
  %t5408 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5407, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5408
else1258:
  %t5409 = and i64 %self, -8
  %t5410 = inttoptr i64 %t5409 to ptr
  %t5411 = getelementptr i64, ptr %t5410, i64 3
  %t5412 = load i64, ptr %t5411
  %t5413 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5413)
  %t5414 = and i64 %t5413, -8
  %t5415 = inttoptr i64 %t5414 to ptr
  %t5416 = load i64, ptr %t5415
  %t5417 = inttoptr i64 %t5416 to ptr
  %t5418 = call fastcc i64%t5417(i64 %t5413, i64 2, i64 %t5412, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5419 = and i64 %self, -8
  %t5420 = inttoptr i64 %t5419 to ptr
  %t5421 = getelementptr i64, ptr %t5420, i64 2
  %t5422 = load i64, ptr %t5421
  call void @rt_check_callable(i64 %t5422)
  %t5423 = and i64 %t5422, -8
  %t5424 = inttoptr i64 %t5423 to ptr
  %t5425 = load i64, ptr %t5424
  %t5426 = inttoptr i64 %t5425 to ptr
  %t5427 = call i64 @rt_list_length(i64 %t5418)
  %t5428 = add i64 0, %t5427
  %t5429 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t5418, i64 8)
  %t5441 = getelementptr i64, ptr %t5429, i64 0
  %t5433 = load i64, ptr %t5441
  %t5442 = getelementptr i64, ptr %t5429, i64 1
  %t5434 = load i64, ptr %t5442
  %t5443 = getelementptr i64, ptr %t5429, i64 2
  %t5435 = load i64, ptr %t5443
  %t5444 = getelementptr i64, ptr %t5429, i64 3
  %t5436 = load i64, ptr %t5444
  %t5445 = getelementptr i64, ptr %t5429, i64 4
  %t5437 = load i64, ptr %t5445
  %t5446 = getelementptr i64, ptr %t5429, i64 5
  %t5438 = load i64, ptr %t5446
  %t5447 = getelementptr i64, ptr %t5429, i64 6
  %t5439 = load i64, ptr %t5447
  %t5448 = getelementptr i64, ptr %t5429, i64 7
  %t5440 = load i64, ptr %t5448
  %t5430 = icmp sgt i64 %t5428, 8
  %t5431 = getelementptr i64, ptr %t5429, i64 8
  %t5432 = select i1 %t5430, ptr %t5431, ptr null
  %t5449 = call fastcc i64%t5426(i64 %t5422, i64 %t5428, i64 %t5433, i64 %t5434, i64 %t5435, i64 %t5436, i64 %t5437, i64 %t5438, i64 %t5439, i64 %t5440, ptr %t5432)
  %t5450 = or i64 %a0, 8
  %t5451 = and i64 %t5450, 7
  %t5452 = icmp eq i64 %t5451, 0
  br i1 %t5452, label %fixfast1259, label %fixslow1260
fixfast1259:
  %t5453 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5454 = extractvalue {i64, i1} %t5453, 0
  %t5455 = extractvalue {i64, i1} %t5453, 1
  br i1 %t5455, label %fixslow1260, label %fixmerge1261
fixslow1260:
  %t5456 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1261
fixmerge1261:
  %t5457 = phi i64 [ %t5454, %fixfast1259 ], [ %t5456, %fixslow1260 ]
  %t5458 = musttail call fastcc i64 @"scheme.base:code_1057"(i64 %self, i64 1, i64 %t5457, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5458
}

define fastcc i64 @"scheme.base:code:string-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t5459 = icmp sge i64 %argc, 2
  br i1 %t5459, label %argok1263, label %arityerr1262
arityerr1262:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.388)
  unreachable
argok1263:
  %t5460 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t5460
  %t5461 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t5461
  %t5462 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t5462
  %t5463 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t5463
  %t5464 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t5464
  %t5465 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t5465
  %t5466 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t5466
  %t5467 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t5467
  %t5468 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t5469 = call i64 @rt_null_p(i64 %t5468)
  %t5470 = icmp ne i64 %t5469, 1
  br i1 %t5470, label %then1264, label %else1265
then1264:
  %t5471 = call i64 @rt_string_length(i64 %a1)
  %t5472 = call ptr @rt_alloc_words(i64 5)
  %t5473 = ptrtoint ptr %t5472 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1055" to i64), ptr %t5472
  %t5474 = or i64 %t5473, 4
  %t5475 = getelementptr i64, ptr %t5472, i64 1
  store i64 %t5471, ptr %t5475
  %t5476 = getelementptr i64, ptr %t5472, i64 2
  store i64 %a0, ptr %t5476
  %t5477 = getelementptr i64, ptr %t5472, i64 3
  store i64 %a1, ptr %t5477
  %t5478 = getelementptr i64, ptr %t5472, i64 4
  store i64 %t5474, ptr %t5478
  %t5479 = musttail call fastcc i64 @"scheme.base:code_1055"(i64 %t5474, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5479
else1265:
  %t5480 = call i64 @rt_cons(i64 %a1, i64 %t5468)
  %t5481 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5481)
  %t5482 = and i64 %t5481, -8
  %t5483 = inttoptr i64 %t5482 to ptr
  %t5484 = load i64, ptr %t5483
  %t5485 = inttoptr i64 %t5484 to ptr
  %t5486 = call fastcc i64%t5485(i64 %t5481, i64 1, i64 %t5480, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5487 = call ptr @rt_alloc_words(i64 5)
  %t5488 = ptrtoint ptr %t5487 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1057" to i64), ptr %t5487
  %t5489 = or i64 %t5488, 4
  %t5490 = getelementptr i64, ptr %t5487, i64 1
  store i64 %t5486, ptr %t5490
  %t5491 = getelementptr i64, ptr %t5487, i64 2
  store i64 %a0, ptr %t5491
  %t5492 = getelementptr i64, ptr %t5487, i64 3
  store i64 %t5480, ptr %t5492
  %t5493 = getelementptr i64, ptr %t5487, i64 4
  store i64 %t5489, ptr %t5493
  %t5494 = musttail call fastcc i64 @"scheme.base:code_1057"(i64 %t5489, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5494
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5495 = call i64 @rt_null_p(i64 2)
  %t5496 = icmp ne i64 %t5495, 1
  br i1 %t5496, label %then1266, label %else1267
then1266:
  %t5497 = call i64 @rt_string_length(i64 %a1)
  %t5498 = call ptr @rt_alloc_words(i64 5)
  %t5499 = ptrtoint ptr %t5498 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1055" to i64), ptr %t5498
  %t5500 = or i64 %t5499, 4
  %t5501 = getelementptr i64, ptr %t5498, i64 1
  store i64 %t5497, ptr %t5501
  %t5502 = getelementptr i64, ptr %t5498, i64 2
  store i64 %a0, ptr %t5502
  %t5503 = getelementptr i64, ptr %t5498, i64 3
  store i64 %a1, ptr %t5503
  %t5504 = getelementptr i64, ptr %t5498, i64 4
  store i64 %t5500, ptr %t5504
  %t5505 = musttail call fastcc i64 @"scheme.base:code_1055"(i64 %t5500, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5505
else1267:
  %t5506 = call i64 @rt_cons(i64 %a1, i64 2)
  %t5507 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5507)
  %t5508 = and i64 %t5507, -8
  %t5509 = inttoptr i64 %t5508 to ptr
  %t5510 = load i64, ptr %t5509
  %t5511 = inttoptr i64 %t5510 to ptr
  %t5512 = call fastcc i64%t5511(i64 %t5507, i64 1, i64 %t5506, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5513 = call ptr @rt_alloc_words(i64 5)
  %t5514 = ptrtoint ptr %t5513 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1057" to i64), ptr %t5513
  %t5515 = or i64 %t5514, 4
  %t5516 = getelementptr i64, ptr %t5513, i64 1
  store i64 %t5512, ptr %t5516
  %t5517 = getelementptr i64, ptr %t5513, i64 2
  store i64 %a0, ptr %t5517
  %t5518 = getelementptr i64, ptr %t5513, i64 3
  store i64 %t5506, ptr %t5518
  %t5519 = getelementptr i64, ptr %t5513, i64 4
  store i64 %t5515, ptr %t5519
  %t5520 = musttail call fastcc i64 @"scheme.base:code_1057"(i64 %t5515, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5520
}

define fastcc i64 @"scheme.base:code:str-min-len"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5524 = icmp eq i64 %argc, 1
  br i1 %t5524, label %argok1269, label %arityerr1268
arityerr1268:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.390)
  unreachable
argok1269:
  %t5525 = call i64 @rt_cdr(i64 %a0)
  %t5526 = call i64 @rt_null_p(i64 %t5525)
  %t5527 = icmp ne i64 %t5526, 1
  br i1 %t5527, label %then1270, label %else1271
then1270:
  %t5528 = call i64 @rt_car(i64 %a0)
  %t5529 = call i64 @rt_string_length(i64 %t5528)
  ret i64 %t5529
else1271:
  %t5530 = call i64 @rt_car(i64 %a0)
  %t5531 = call i64 @rt_string_length(i64 %t5530)
  %t5532 = call i64 @rt_cdr(i64 %a0)
  %t5533 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5533)
  %t5534 = and i64 %t5533, -8
  %t5535 = inttoptr i64 %t5534 to ptr
  %t5536 = load i64, ptr %t5535
  %t5537 = inttoptr i64 %t5536 to ptr
  %t5538 = call fastcc i64%t5537(i64 %t5533, i64 1, i64 %t5532, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5539 = or i64 %t5531, %t5538
  %t5540 = and i64 %t5539, 7
  %t5541 = icmp eq i64 %t5540, 0
  br i1 %t5541, label %fixfast1272, label %fixslow1273
fixfast1272:
  %t5542 = icmp slt i64 %t5531, %t5538
  %t5543 = select i1 %t5542, i64 257, i64 1
  br label %fixmerge1274
fixslow1273:
  %t5544 = call i64 @rt_lt(i64 %t5531, i64 %t5538)
  br label %fixmerge1274
fixmerge1274:
  %t5545 = phi i64 [ %t5543, %fixfast1272 ], [ %t5544, %fixslow1273 ]
  %t5546 = icmp ne i64 %t5545, 1
  br i1 %t5546, label %then1275, label %else1276
then1275:
  ret i64 %t5531
else1276:
  ret i64 %t5538
}

define fastcc i64 @"scheme.base:code:str-nth"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5550 = icmp eq i64 %argc, 2
  br i1 %t5550, label %argok1278, label %arityerr1277
arityerr1277:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.392)
  unreachable
argok1278:
  %t5551 = call i64 @rt_null_p(i64 %a0)
  %t5552 = icmp ne i64 %t5551, 1
  br i1 %t5552, label %then1279, label %else1280
then1279:
  ret i64 2
else1280:
  %t5553 = call i64 @rt_car(i64 %a0)
  %t5554 = call i64 @rt_string_ref(i64 %t5553, i64 %a1)
  %t5555 = call i64 @rt_cdr(i64 %a0)
  %t5556 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5556)
  %t5557 = and i64 %t5556, -8
  %t5558 = inttoptr i64 %t5557 to ptr
  %t5559 = load i64, ptr %t5558
  %t5560 = inttoptr i64 %t5559 to ptr
  %t5561 = call fastcc i64%t5560(i64 %t5556, i64 2, i64 %t5555, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5562 = call i64 @rt_cons(i64 %t5554, i64 %t5561)
  ret i64 %t5562
}

define fastcc i64 @"scheme.base:code_1079"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5566 = icmp eq i64 %argc, 1
  br i1 %t5566, label %argok1282, label %arityerr1281
arityerr1281:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.394)
  unreachable
argok1282:
  %t5567 = and i64 %self, -8
  %t5568 = inttoptr i64 %t5567 to ptr
  %t5569 = getelementptr i64, ptr %t5568, i64 1
  %t5570 = load i64, ptr %t5569
  %t5571 = or i64 %a0, %t5570
  %t5572 = and i64 %t5571, 7
  %t5573 = icmp eq i64 %t5572, 0
  br i1 %t5573, label %fixfast1283, label %fixslow1284
fixfast1283:
  %t5574 = icmp eq i64 %a0, %t5570
  %t5575 = select i1 %t5574, i64 257, i64 1
  br label %fixmerge1285
fixslow1284:
  %t5576 = call i64 @rt_num_eq(i64 %a0, i64 %t5570)
  br label %fixmerge1285
fixmerge1285:
  %t5577 = phi i64 [ %t5575, %fixfast1283 ], [ %t5576, %fixslow1284 ]
  %t5578 = icmp ne i64 %t5577, 1
  br i1 %t5578, label %then1286, label %else1287
then1286:
  %t5579 = load i64, ptr @"emit.internal:void"
  %t5580 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5579, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5580
else1287:
  %t5581 = and i64 %self, -8
  %t5582 = inttoptr i64 %t5581 to ptr
  %t5583 = getelementptr i64, ptr %t5582, i64 2
  %t5584 = load i64, ptr %t5583
  %t5585 = and i64 %self, -8
  %t5586 = inttoptr i64 %t5585 to ptr
  %t5587 = getelementptr i64, ptr %t5586, i64 3
  %t5588 = load i64, ptr %t5587
  %t5589 = call i64 @rt_string_set(i64 %t5584, i64 %a0, i64 %t5588)
  %t5590 = or i64 %a0, 8
  %t5591 = and i64 %t5590, 7
  %t5592 = icmp eq i64 %t5591, 0
  br i1 %t5592, label %fixfast1288, label %fixslow1289
fixfast1288:
  %t5593 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5594 = extractvalue {i64, i1} %t5593, 0
  %t5595 = extractvalue {i64, i1} %t5593, 1
  br i1 %t5595, label %fixslow1289, label %fixmerge1290
fixslow1289:
  %t5596 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1290
fixmerge1290:
  %t5597 = phi i64 [ %t5594, %fixfast1288 ], [ %t5596, %fixslow1289 ]
  %t5598 = musttail call fastcc i64 @"scheme.base:code_1079"(i64 %self, i64 1, i64 %t5597, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5598
}

define fastcc i64 @"scheme.base:code:string-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t5599 = icmp sge i64 %argc, 2
  br i1 %t5599, label %argok1292, label %arityerr1291
arityerr1291:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.396)
  unreachable
argok1292:
  %t5600 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t5600
  %t5601 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t5601
  %t5602 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t5602
  %t5603 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t5603
  %t5604 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t5604
  %t5605 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t5605
  %t5606 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t5606
  %t5607 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t5607
  %t5608 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t5609 = call i64 @rt_string_length(i64 %a0)
  %t5610 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5610)
  %t5611 = and i64 %t5610, -8
  %t5612 = inttoptr i64 %t5611 to ptr
  %t5613 = load i64, ptr %t5612
  %t5614 = inttoptr i64 %t5613 to ptr
  %t5615 = call fastcc i64%t5614(i64 %t5610, i64 1, i64 %t5608, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5616 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5616)
  %t5617 = and i64 %t5616, -8
  %t5618 = inttoptr i64 %t5617 to ptr
  %t5619 = load i64, ptr %t5618
  %t5620 = inttoptr i64 %t5619 to ptr
  %t5621 = call fastcc i64%t5620(i64 %t5616, i64 2, i64 %t5608, i64 %t5609, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5622 = load i64, ptr @.sym.slot.398
  %t5623 = icmp eq i64 %t5622, 0
  br i1 %t5623, label %intern1293, label %interned1294
intern1293:
  %t5624 = call i64 @rt_intern(ptr @.str.sym.397)
  store i64 %t5624, ptr @.sym.slot.398
  br label %interned1294
interned1294:
  %t5625 = phi i64 [ %t5622, %argok1292 ], [ %t5624, %intern1293 ]
  %t5626 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5626)
  %t5627 = and i64 %t5626, -8
  %t5628 = inttoptr i64 %t5627 to ptr
  %t5629 = load i64, ptr %t5628
  %t5630 = inttoptr i64 %t5629 to ptr
  %t5631 = call fastcc i64%t5630(i64 %t5626, i64 4, i64 %t5625, i64 %t5615, i64 %t5621, i64 %t5609, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5632 = call ptr @rt_alloc_words(i64 5)
  %t5633 = ptrtoint ptr %t5632 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1079" to i64), ptr %t5632
  %t5634 = or i64 %t5633, 4
  %t5635 = getelementptr i64, ptr %t5632, i64 1
  store i64 %t5621, ptr %t5635
  %t5636 = getelementptr i64, ptr %t5632, i64 2
  store i64 %a0, ptr %t5636
  %t5637 = getelementptr i64, ptr %t5632, i64 3
  store i64 %a1, ptr %t5637
  %t5638 = getelementptr i64, ptr %t5632, i64 4
  store i64 %t5634, ptr %t5638
  %t5639 = musttail call fastcc i64 @"scheme.base:code_1079"(i64 %t5634, i64 1, i64 %t5615, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5639
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5640 = call i64 @rt_string_length(i64 %a0)
  %t5641 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5641)
  %t5642 = and i64 %t5641, -8
  %t5643 = inttoptr i64 %t5642 to ptr
  %t5644 = load i64, ptr %t5643
  %t5645 = inttoptr i64 %t5644 to ptr
  %t5646 = call fastcc i64%t5645(i64 %t5641, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5647 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5647)
  %t5648 = and i64 %t5647, -8
  %t5649 = inttoptr i64 %t5648 to ptr
  %t5650 = load i64, ptr %t5649
  %t5651 = inttoptr i64 %t5650 to ptr
  %t5652 = call fastcc i64%t5651(i64 %t5647, i64 2, i64 2, i64 %t5640, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5653 = load i64, ptr @.sym.slot.398
  %t5654 = icmp eq i64 %t5653, 0
  br i1 %t5654, label %intern1295, label %interned1296
intern1295:
  %t5655 = call i64 @rt_intern(ptr @.str.sym.397)
  store i64 %t5655, ptr @.sym.slot.398
  br label %interned1296
interned1296:
  %t5656 = phi i64 [ %t5653, %entry ], [ %t5655, %intern1295 ]
  %t5657 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5657)
  %t5658 = and i64 %t5657, -8
  %t5659 = inttoptr i64 %t5658 to ptr
  %t5660 = load i64, ptr %t5659
  %t5661 = inttoptr i64 %t5660 to ptr
  %t5662 = call fastcc i64%t5661(i64 %t5657, i64 4, i64 %t5656, i64 %t5646, i64 %t5652, i64 %t5640, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5663 = call ptr @rt_alloc_words(i64 5)
  %t5664 = ptrtoint ptr %t5663 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1079" to i64), ptr %t5663
  %t5665 = or i64 %t5664, 4
  %t5666 = getelementptr i64, ptr %t5663, i64 1
  store i64 %t5652, ptr %t5666
  %t5667 = getelementptr i64, ptr %t5663, i64 2
  store i64 %a0, ptr %t5667
  %t5668 = getelementptr i64, ptr %t5663, i64 3
  store i64 %a1, ptr %t5668
  %t5669 = getelementptr i64, ptr %t5663, i64 4
  store i64 %t5665, ptr %t5669
  %t5670 = musttail call fastcc i64 @"scheme.base:code_1079"(i64 %t5665, i64 1, i64 %t5646, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5670
}

define fastcc i64 @"scheme.base:code_1099"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5674 = icmp eq i64 %argc, 1
  br i1 %t5674, label %argok1298, label %arityerr1297
arityerr1297:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.400)
  unreachable
argok1298:
  %t5675 = or i64 %a0, 0
  %t5676 = and i64 %t5675, 7
  %t5677 = icmp eq i64 %t5676, 0
  br i1 %t5677, label %fixfast1299, label %fixslow1300
fixfast1299:
  %t5678 = icmp slt i64 %a0, 0
  %t5679 = select i1 %t5678, i64 257, i64 1
  br label %fixmerge1301
fixslow1300:
  %t5680 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1301
fixmerge1301:
  %t5681 = phi i64 [ %t5679, %fixfast1299 ], [ %t5680, %fixslow1300 ]
  %t5682 = icmp ne i64 %t5681, 1
  br i1 %t5682, label %then1302, label %else1303
then1302:
  %t5683 = load i64, ptr @"emit.internal:void"
  %t5684 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5683, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5684
else1303:
  %t5685 = and i64 %self, -8
  %t5686 = inttoptr i64 %t5685 to ptr
  %t5687 = getelementptr i64, ptr %t5686, i64 1
  %t5688 = load i64, ptr %t5687
  %t5689 = and i64 %self, -8
  %t5690 = inttoptr i64 %t5689 to ptr
  %t5691 = getelementptr i64, ptr %t5690, i64 2
  %t5692 = load i64, ptr %t5691
  %t5693 = or i64 %t5692, %a0
  %t5694 = and i64 %t5693, 7
  %t5695 = icmp eq i64 %t5694, 0
  br i1 %t5695, label %fixfast1304, label %fixslow1305
fixfast1304:
  %t5696 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5692, i64 %a0)
  %t5697 = extractvalue {i64, i1} %t5696, 0
  %t5698 = extractvalue {i64, i1} %t5696, 1
  br i1 %t5698, label %fixslow1305, label %fixmerge1306
fixslow1305:
  %t5699 = call i64 @rt_add(i64 %t5692, i64 %a0)
  br label %fixmerge1306
fixmerge1306:
  %t5700 = phi i64 [ %t5697, %fixfast1304 ], [ %t5699, %fixslow1305 ]
  %t5701 = and i64 %self, -8
  %t5702 = inttoptr i64 %t5701 to ptr
  %t5703 = getelementptr i64, ptr %t5702, i64 3
  %t5704 = load i64, ptr %t5703
  %t5705 = and i64 %self, -8
  %t5706 = inttoptr i64 %t5705 to ptr
  %t5707 = getelementptr i64, ptr %t5706, i64 4
  %t5708 = load i64, ptr %t5707
  %t5709 = or i64 %t5708, %a0
  %t5710 = and i64 %t5709, 7
  %t5711 = icmp eq i64 %t5710, 0
  br i1 %t5711, label %fixfast1307, label %fixslow1308
fixfast1307:
  %t5712 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5708, i64 %a0)
  %t5713 = extractvalue {i64, i1} %t5712, 0
  %t5714 = extractvalue {i64, i1} %t5712, 1
  br i1 %t5714, label %fixslow1308, label %fixmerge1309
fixslow1308:
  %t5715 = call i64 @rt_add(i64 %t5708, i64 %a0)
  br label %fixmerge1309
fixmerge1309:
  %t5716 = phi i64 [ %t5713, %fixfast1307 ], [ %t5715, %fixslow1308 ]
  %t5717 = call i64 @rt_string_ref(i64 %t5704, i64 %t5716)
  %t5718 = call i64 @rt_string_set(i64 %t5688, i64 %t5700, i64 %t5717)
  %t5719 = or i64 %a0, 8
  %t5720 = and i64 %t5719, 7
  %t5721 = icmp eq i64 %t5720, 0
  br i1 %t5721, label %fixfast1310, label %fixslow1311
fixfast1310:
  %t5722 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t5723 = extractvalue {i64, i1} %t5722, 0
  %t5724 = extractvalue {i64, i1} %t5722, 1
  br i1 %t5724, label %fixslow1311, label %fixmerge1312
fixslow1311:
  %t5725 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1312
fixmerge1312:
  %t5726 = phi i64 [ %t5723, %fixfast1310 ], [ %t5725, %fixslow1311 ]
  %t5727 = musttail call fastcc i64 @"scheme.base:code_1099"(i64 %self, i64 1, i64 %t5726, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5727
}

define fastcc i64 @"scheme.base:code_1101"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5728 = icmp eq i64 %argc, 1
  br i1 %t5728, label %argok1314, label %arityerr1313
arityerr1313:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.402)
  unreachable
argok1314:
  %t5729 = and i64 %self, -8
  %t5730 = inttoptr i64 %t5729 to ptr
  %t5731 = getelementptr i64, ptr %t5730, i64 1
  %t5732 = load i64, ptr %t5731
  %t5733 = and i64 %self, -8
  %t5734 = inttoptr i64 %t5733 to ptr
  %t5735 = getelementptr i64, ptr %t5734, i64 2
  %t5736 = load i64, ptr %t5735
  %t5737 = or i64 %t5732, %t5736
  %t5738 = and i64 %t5737, 7
  %t5739 = icmp eq i64 %t5738, 0
  br i1 %t5739, label %fixfast1315, label %fixslow1316
fixfast1315:
  %t5740 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5732, i64 %t5736)
  %t5741 = extractvalue {i64, i1} %t5740, 0
  %t5742 = extractvalue {i64, i1} %t5740, 1
  br i1 %t5742, label %fixslow1316, label %fixmerge1317
fixslow1316:
  %t5743 = call i64 @rt_sub(i64 %t5732, i64 %t5736)
  br label %fixmerge1317
fixmerge1317:
  %t5744 = phi i64 [ %t5741, %fixfast1315 ], [ %t5743, %fixslow1316 ]
  %t5745 = or i64 %a0, %t5744
  %t5746 = and i64 %t5745, 7
  %t5747 = icmp eq i64 %t5746, 0
  br i1 %t5747, label %fixfast1318, label %fixslow1319
fixfast1318:
  %t5748 = icmp eq i64 %a0, %t5744
  %t5749 = select i1 %t5748, i64 257, i64 1
  br label %fixmerge1320
fixslow1319:
  %t5750 = call i64 @rt_num_eq(i64 %a0, i64 %t5744)
  br label %fixmerge1320
fixmerge1320:
  %t5751 = phi i64 [ %t5749, %fixfast1318 ], [ %t5750, %fixslow1319 ]
  %t5752 = icmp ne i64 %t5751, 1
  br i1 %t5752, label %then1321, label %else1322
then1321:
  %t5753 = load i64, ptr @"emit.internal:void"
  %t5754 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5753, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5754
else1322:
  %t5755 = and i64 %self, -8
  %t5756 = inttoptr i64 %t5755 to ptr
  %t5757 = getelementptr i64, ptr %t5756, i64 3
  %t5758 = load i64, ptr %t5757
  %t5759 = and i64 %self, -8
  %t5760 = inttoptr i64 %t5759 to ptr
  %t5761 = getelementptr i64, ptr %t5760, i64 4
  %t5762 = load i64, ptr %t5761
  %t5763 = or i64 %t5762, %a0
  %t5764 = and i64 %t5763, 7
  %t5765 = icmp eq i64 %t5764, 0
  br i1 %t5765, label %fixfast1323, label %fixslow1324
fixfast1323:
  %t5766 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5762, i64 %a0)
  %t5767 = extractvalue {i64, i1} %t5766, 0
  %t5768 = extractvalue {i64, i1} %t5766, 1
  br i1 %t5768, label %fixslow1324, label %fixmerge1325
fixslow1324:
  %t5769 = call i64 @rt_add(i64 %t5762, i64 %a0)
  br label %fixmerge1325
fixmerge1325:
  %t5770 = phi i64 [ %t5767, %fixfast1323 ], [ %t5769, %fixslow1324 ]
  %t5771 = and i64 %self, -8
  %t5772 = inttoptr i64 %t5771 to ptr
  %t5773 = getelementptr i64, ptr %t5772, i64 5
  %t5774 = load i64, ptr %t5773
  %t5775 = and i64 %self, -8
  %t5776 = inttoptr i64 %t5775 to ptr
  %t5777 = getelementptr i64, ptr %t5776, i64 2
  %t5778 = load i64, ptr %t5777
  %t5779 = or i64 %t5778, %a0
  %t5780 = and i64 %t5779, 7
  %t5781 = icmp eq i64 %t5780, 0
  br i1 %t5781, label %fixfast1326, label %fixslow1327
fixfast1326:
  %t5782 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5778, i64 %a0)
  %t5783 = extractvalue {i64, i1} %t5782, 0
  %t5784 = extractvalue {i64, i1} %t5782, 1
  br i1 %t5784, label %fixslow1327, label %fixmerge1328
fixslow1327:
  %t5785 = call i64 @rt_add(i64 %t5778, i64 %a0)
  br label %fixmerge1328
fixmerge1328:
  %t5786 = phi i64 [ %t5783, %fixfast1326 ], [ %t5785, %fixslow1327 ]
  %t5787 = call i64 @rt_string_ref(i64 %t5774, i64 %t5786)
  %t5788 = call i64 @rt_string_set(i64 %t5758, i64 %t5770, i64 %t5787)
  %t5789 = or i64 %a0, 8
  %t5790 = and i64 %t5789, 7
  %t5791 = icmp eq i64 %t5790, 0
  br i1 %t5791, label %fixfast1329, label %fixslow1330
fixfast1329:
  %t5792 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5793 = extractvalue {i64, i1} %t5792, 0
  %t5794 = extractvalue {i64, i1} %t5792, 1
  br i1 %t5794, label %fixslow1330, label %fixmerge1331
fixslow1330:
  %t5795 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1331
fixmerge1331:
  %t5796 = phi i64 [ %t5793, %fixfast1329 ], [ %t5795, %fixslow1330 ]
  %t5797 = musttail call fastcc i64 @"scheme.base:code_1101"(i64 %self, i64 1, i64 %t5796, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5797
}

define fastcc i64 @"scheme.base:code:string-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t5798 = icmp sge i64 %argc, 3
  br i1 %t5798, label %argok1333, label %arityerr1332
arityerr1332:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.404)
  unreachable
argok1333:
  %t5799 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t5799
  %t5800 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t5800
  %t5801 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t5801
  %t5802 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t5802
  %t5803 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t5803
  %t5804 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t5804
  %t5805 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t5805
  %t5806 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t5806
  %t5807 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %restspill, ptr %overflow)
  %t5808 = call i64 @rt_string_length(i64 %a2)
  %t5809 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5809)
  %t5810 = and i64 %t5809, -8
  %t5811 = inttoptr i64 %t5810 to ptr
  %t5812 = load i64, ptr %t5811
  %t5813 = inttoptr i64 %t5812 to ptr
  %t5814 = call fastcc i64%t5813(i64 %t5809, i64 1, i64 %t5807, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5815 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5815)
  %t5816 = and i64 %t5815, -8
  %t5817 = inttoptr i64 %t5816 to ptr
  %t5818 = load i64, ptr %t5817
  %t5819 = inttoptr i64 %t5818 to ptr
  %t5820 = call fastcc i64%t5819(i64 %t5815, i64 2, i64 %t5807, i64 %t5808, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5821 = load i64, ptr @.sym.slot.406
  %t5822 = icmp eq i64 %t5821, 0
  br i1 %t5822, label %intern1334, label %interned1335
intern1334:
  %t5823 = call i64 @rt_intern(ptr @.str.sym.405)
  store i64 %t5823, ptr @.sym.slot.406
  br label %interned1335
interned1335:
  %t5824 = phi i64 [ %t5821, %argok1333 ], [ %t5823, %intern1334 ]
  %t5825 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5825)
  %t5826 = and i64 %t5825, -8
  %t5827 = inttoptr i64 %t5826 to ptr
  %t5828 = load i64, ptr %t5827
  %t5829 = inttoptr i64 %t5828 to ptr
  %t5830 = call fastcc i64%t5829(i64 %t5825, i64 4, i64 %t5824, i64 %t5814, i64 %t5820, i64 %t5808, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5831 = load i64, ptr @.sym.slot.406
  %t5832 = icmp eq i64 %t5831, 0
  br i1 %t5832, label %intern1336, label %interned1337
intern1336:
  %t5833 = call i64 @rt_intern(ptr @.str.sym.405)
  store i64 %t5833, ptr @.sym.slot.406
  br label %interned1337
interned1337:
  %t5834 = phi i64 [ %t5831, %interned1335 ], [ %t5833, %intern1336 ]
  %t5835 = or i64 %t5820, %t5814
  %t5836 = and i64 %t5835, 7
  %t5837 = icmp eq i64 %t5836, 0
  br i1 %t5837, label %fixfast1338, label %fixslow1339
fixfast1338:
  %t5838 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5820, i64 %t5814)
  %t5839 = extractvalue {i64, i1} %t5838, 0
  %t5840 = extractvalue {i64, i1} %t5838, 1
  br i1 %t5840, label %fixslow1339, label %fixmerge1340
fixslow1339:
  %t5841 = call i64 @rt_sub(i64 %t5820, i64 %t5814)
  br label %fixmerge1340
fixmerge1340:
  %t5842 = phi i64 [ %t5839, %fixfast1338 ], [ %t5841, %fixslow1339 ]
  %t5843 = or i64 %a1, %t5842
  %t5844 = and i64 %t5843, 7
  %t5845 = icmp eq i64 %t5844, 0
  br i1 %t5845, label %fixfast1341, label %fixslow1342
fixfast1341:
  %t5846 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t5842)
  %t5847 = extractvalue {i64, i1} %t5846, 0
  %t5848 = extractvalue {i64, i1} %t5846, 1
  br i1 %t5848, label %fixslow1342, label %fixmerge1343
fixslow1342:
  %t5849 = call i64 @rt_add(i64 %a1, i64 %t5842)
  br label %fixmerge1343
fixmerge1343:
  %t5850 = phi i64 [ %t5847, %fixfast1341 ], [ %t5849, %fixslow1342 ]
  %t5851 = call i64 @rt_string_length(i64 %a0)
  %t5852 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5852)
  %t5853 = and i64 %t5852, -8
  %t5854 = inttoptr i64 %t5853 to ptr
  %t5855 = load i64, ptr %t5854
  %t5856 = inttoptr i64 %t5855 to ptr
  %t5857 = call fastcc i64%t5856(i64 %t5852, i64 4, i64 %t5834, i64 %a1, i64 %t5850, i64 %t5851, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5858 = or i64 %t5814, %a1
  %t5859 = and i64 %t5858, 7
  %t5860 = icmp eq i64 %t5859, 0
  br i1 %t5860, label %fixfast1344, label %fixslow1345
fixfast1344:
  %t5861 = icmp slt i64 %t5814, %a1
  %t5862 = select i1 %t5861, i64 257, i64 1
  br label %fixmerge1346
fixslow1345:
  %t5863 = call i64 @rt_lt(i64 %t5814, i64 %a1)
  br label %fixmerge1346
fixmerge1346:
  %t5864 = phi i64 [ %t5862, %fixfast1344 ], [ %t5863, %fixslow1345 ]
  %t5865 = icmp ne i64 %t5864, 1
  br i1 %t5865, label %then1347, label %else1348
then1347:
  %t5866 = call ptr @rt_alloc_words(i64 6)
  %t5867 = ptrtoint ptr %t5866 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1099" to i64), ptr %t5866
  %t5868 = or i64 %t5867, 4
  %t5869 = getelementptr i64, ptr %t5866, i64 1
  store i64 %a0, ptr %t5869
  %t5870 = getelementptr i64, ptr %t5866, i64 2
  store i64 %a1, ptr %t5870
  %t5871 = getelementptr i64, ptr %t5866, i64 3
  store i64 %a2, ptr %t5871
  %t5872 = getelementptr i64, ptr %t5866, i64 4
  store i64 %t5814, ptr %t5872
  %t5873 = getelementptr i64, ptr %t5866, i64 5
  store i64 %t5868, ptr %t5873
  %t5874 = or i64 %t5820, %t5814
  %t5875 = and i64 %t5874, 7
  %t5876 = icmp eq i64 %t5875, 0
  br i1 %t5876, label %fixfast1349, label %fixslow1350
fixfast1349:
  %t5877 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5820, i64 %t5814)
  %t5878 = extractvalue {i64, i1} %t5877, 0
  %t5879 = extractvalue {i64, i1} %t5877, 1
  br i1 %t5879, label %fixslow1350, label %fixmerge1351
fixslow1350:
  %t5880 = call i64 @rt_sub(i64 %t5820, i64 %t5814)
  br label %fixmerge1351
fixmerge1351:
  %t5881 = phi i64 [ %t5878, %fixfast1349 ], [ %t5880, %fixslow1350 ]
  %t5882 = or i64 %t5881, 8
  %t5883 = and i64 %t5882, 7
  %t5884 = icmp eq i64 %t5883, 0
  br i1 %t5884, label %fixfast1352, label %fixslow1353
fixfast1352:
  %t5885 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5881, i64 8)
  %t5886 = extractvalue {i64, i1} %t5885, 0
  %t5887 = extractvalue {i64, i1} %t5885, 1
  br i1 %t5887, label %fixslow1353, label %fixmerge1354
fixslow1353:
  %t5888 = call i64 @rt_sub(i64 %t5881, i64 8)
  br label %fixmerge1354
fixmerge1354:
  %t5889 = phi i64 [ %t5886, %fixfast1352 ], [ %t5888, %fixslow1353 ]
  %t5890 = musttail call fastcc i64 @"scheme.base:code_1099"(i64 %t5868, i64 1, i64 %t5889, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5890
else1348:
  %t5891 = call ptr @rt_alloc_words(i64 7)
  %t5892 = ptrtoint ptr %t5891 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1101" to i64), ptr %t5891
  %t5893 = or i64 %t5892, 4
  %t5894 = getelementptr i64, ptr %t5891, i64 1
  store i64 %t5820, ptr %t5894
  %t5895 = getelementptr i64, ptr %t5891, i64 2
  store i64 %t5814, ptr %t5895
  %t5896 = getelementptr i64, ptr %t5891, i64 3
  store i64 %a0, ptr %t5896
  %t5897 = getelementptr i64, ptr %t5891, i64 4
  store i64 %a1, ptr %t5897
  %t5898 = getelementptr i64, ptr %t5891, i64 5
  store i64 %a2, ptr %t5898
  %t5899 = getelementptr i64, ptr %t5891, i64 6
  store i64 %t5893, ptr %t5899
  %t5900 = musttail call fastcc i64 @"scheme.base:code_1101"(i64 %t5893, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5900
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5901 = call i64 @rt_string_length(i64 %a2)
  %t5902 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5902)
  %t5903 = and i64 %t5902, -8
  %t5904 = inttoptr i64 %t5903 to ptr
  %t5905 = load i64, ptr %t5904
  %t5906 = inttoptr i64 %t5905 to ptr
  %t5907 = call fastcc i64%t5906(i64 %t5902, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5908 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5908)
  %t5909 = and i64 %t5908, -8
  %t5910 = inttoptr i64 %t5909 to ptr
  %t5911 = load i64, ptr %t5910
  %t5912 = inttoptr i64 %t5911 to ptr
  %t5913 = call fastcc i64%t5912(i64 %t5908, i64 2, i64 2, i64 %t5901, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5914 = load i64, ptr @.sym.slot.406
  %t5915 = icmp eq i64 %t5914, 0
  br i1 %t5915, label %intern1355, label %interned1356
intern1355:
  %t5916 = call i64 @rt_intern(ptr @.str.sym.405)
  store i64 %t5916, ptr @.sym.slot.406
  br label %interned1356
interned1356:
  %t5917 = phi i64 [ %t5914, %entry ], [ %t5916, %intern1355 ]
  %t5918 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5918)
  %t5919 = and i64 %t5918, -8
  %t5920 = inttoptr i64 %t5919 to ptr
  %t5921 = load i64, ptr %t5920
  %t5922 = inttoptr i64 %t5921 to ptr
  %t5923 = call fastcc i64%t5922(i64 %t5918, i64 4, i64 %t5917, i64 %t5907, i64 %t5913, i64 %t5901, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5924 = load i64, ptr @.sym.slot.406
  %t5925 = icmp eq i64 %t5924, 0
  br i1 %t5925, label %intern1357, label %interned1358
intern1357:
  %t5926 = call i64 @rt_intern(ptr @.str.sym.405)
  store i64 %t5926, ptr @.sym.slot.406
  br label %interned1358
interned1358:
  %t5927 = phi i64 [ %t5924, %interned1356 ], [ %t5926, %intern1357 ]
  %t5928 = or i64 %t5913, %t5907
  %t5929 = and i64 %t5928, 7
  %t5930 = icmp eq i64 %t5929, 0
  br i1 %t5930, label %fixfast1359, label %fixslow1360
fixfast1359:
  %t5931 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5913, i64 %t5907)
  %t5932 = extractvalue {i64, i1} %t5931, 0
  %t5933 = extractvalue {i64, i1} %t5931, 1
  br i1 %t5933, label %fixslow1360, label %fixmerge1361
fixslow1360:
  %t5934 = call i64 @rt_sub(i64 %t5913, i64 %t5907)
  br label %fixmerge1361
fixmerge1361:
  %t5935 = phi i64 [ %t5932, %fixfast1359 ], [ %t5934, %fixslow1360 ]
  %t5936 = or i64 %a1, %t5935
  %t5937 = and i64 %t5936, 7
  %t5938 = icmp eq i64 %t5937, 0
  br i1 %t5938, label %fixfast1362, label %fixslow1363
fixfast1362:
  %t5939 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t5935)
  %t5940 = extractvalue {i64, i1} %t5939, 0
  %t5941 = extractvalue {i64, i1} %t5939, 1
  br i1 %t5941, label %fixslow1363, label %fixmerge1364
fixslow1363:
  %t5942 = call i64 @rt_add(i64 %a1, i64 %t5935)
  br label %fixmerge1364
fixmerge1364:
  %t5943 = phi i64 [ %t5940, %fixfast1362 ], [ %t5942, %fixslow1363 ]
  %t5944 = call i64 @rt_string_length(i64 %a0)
  %t5945 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5945)
  %t5946 = and i64 %t5945, -8
  %t5947 = inttoptr i64 %t5946 to ptr
  %t5948 = load i64, ptr %t5947
  %t5949 = inttoptr i64 %t5948 to ptr
  %t5950 = call fastcc i64%t5949(i64 %t5945, i64 4, i64 %t5927, i64 %a1, i64 %t5943, i64 %t5944, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5951 = or i64 %t5907, %a1
  %t5952 = and i64 %t5951, 7
  %t5953 = icmp eq i64 %t5952, 0
  br i1 %t5953, label %fixfast1365, label %fixslow1366
fixfast1365:
  %t5954 = icmp slt i64 %t5907, %a1
  %t5955 = select i1 %t5954, i64 257, i64 1
  br label %fixmerge1367
fixslow1366:
  %t5956 = call i64 @rt_lt(i64 %t5907, i64 %a1)
  br label %fixmerge1367
fixmerge1367:
  %t5957 = phi i64 [ %t5955, %fixfast1365 ], [ %t5956, %fixslow1366 ]
  %t5958 = icmp ne i64 %t5957, 1
  br i1 %t5958, label %then1368, label %else1369
then1368:
  %t5959 = call ptr @rt_alloc_words(i64 6)
  %t5960 = ptrtoint ptr %t5959 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1099" to i64), ptr %t5959
  %t5961 = or i64 %t5960, 4
  %t5962 = getelementptr i64, ptr %t5959, i64 1
  store i64 %a0, ptr %t5962
  %t5963 = getelementptr i64, ptr %t5959, i64 2
  store i64 %a1, ptr %t5963
  %t5964 = getelementptr i64, ptr %t5959, i64 3
  store i64 %a2, ptr %t5964
  %t5965 = getelementptr i64, ptr %t5959, i64 4
  store i64 %t5907, ptr %t5965
  %t5966 = getelementptr i64, ptr %t5959, i64 5
  store i64 %t5961, ptr %t5966
  %t5967 = or i64 %t5913, %t5907
  %t5968 = and i64 %t5967, 7
  %t5969 = icmp eq i64 %t5968, 0
  br i1 %t5969, label %fixfast1370, label %fixslow1371
fixfast1370:
  %t5970 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5913, i64 %t5907)
  %t5971 = extractvalue {i64, i1} %t5970, 0
  %t5972 = extractvalue {i64, i1} %t5970, 1
  br i1 %t5972, label %fixslow1371, label %fixmerge1372
fixslow1371:
  %t5973 = call i64 @rt_sub(i64 %t5913, i64 %t5907)
  br label %fixmerge1372
fixmerge1372:
  %t5974 = phi i64 [ %t5971, %fixfast1370 ], [ %t5973, %fixslow1371 ]
  %t5975 = or i64 %t5974, 8
  %t5976 = and i64 %t5975, 7
  %t5977 = icmp eq i64 %t5976, 0
  br i1 %t5977, label %fixfast1373, label %fixslow1374
fixfast1373:
  %t5978 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5974, i64 8)
  %t5979 = extractvalue {i64, i1} %t5978, 0
  %t5980 = extractvalue {i64, i1} %t5978, 1
  br i1 %t5980, label %fixslow1374, label %fixmerge1375
fixslow1374:
  %t5981 = call i64 @rt_sub(i64 %t5974, i64 8)
  br label %fixmerge1375
fixmerge1375:
  %t5982 = phi i64 [ %t5979, %fixfast1373 ], [ %t5981, %fixslow1374 ]
  %t5983 = musttail call fastcc i64 @"scheme.base:code_1099"(i64 %t5961, i64 1, i64 %t5982, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5983
else1369:
  %t5984 = call ptr @rt_alloc_words(i64 7)
  %t5985 = ptrtoint ptr %t5984 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1101" to i64), ptr %t5984
  %t5986 = or i64 %t5985, 4
  %t5987 = getelementptr i64, ptr %t5984, i64 1
  store i64 %t5913, ptr %t5987
  %t5988 = getelementptr i64, ptr %t5984, i64 2
  store i64 %t5907, ptr %t5988
  %t5989 = getelementptr i64, ptr %t5984, i64 3
  store i64 %a0, ptr %t5989
  %t5990 = getelementptr i64, ptr %t5984, i64 4
  store i64 %a1, ptr %t5990
  %t5991 = getelementptr i64, ptr %t5984, i64 5
  store i64 %a2, ptr %t5991
  %t5992 = getelementptr i64, ptr %t5984, i64 6
  store i64 %t5986, ptr %t5992
  %t5993 = musttail call fastcc i64 @"scheme.base:code_1101"(i64 %t5986, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5993
}

define fastcc i64 @"scheme.base:code_1114"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5997 = icmp eq i64 %argc, 1
  br i1 %t5997, label %argok1377, label %arityerr1376
arityerr1376:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.408)
  unreachable
argok1377:
  %t5998 = and i64 %self, -8
  %t5999 = inttoptr i64 %t5998 to ptr
  %t6000 = getelementptr i64, ptr %t5999, i64 1
  %t6001 = load i64, ptr %t6000
  %t6002 = or i64 %a0, %t6001
  %t6003 = and i64 %t6002, 7
  %t6004 = icmp eq i64 %t6003, 0
  br i1 %t6004, label %fixfast1378, label %fixslow1379
fixfast1378:
  %t6005 = icmp eq i64 %a0, %t6001
  %t6006 = select i1 %t6005, i64 257, i64 1
  br label %fixmerge1380
fixslow1379:
  %t6007 = call i64 @rt_num_eq(i64 %a0, i64 %t6001)
  br label %fixmerge1380
fixmerge1380:
  %t6008 = phi i64 [ %t6006, %fixfast1378 ], [ %t6007, %fixslow1379 ]
  %t6009 = icmp ne i64 %t6008, 1
  br i1 %t6009, label %then1381, label %else1382
then1381:
  %t6010 = and i64 %self, -8
  %t6011 = inttoptr i64 %t6010 to ptr
  %t6012 = getelementptr i64, ptr %t6011, i64 2
  %t6013 = load i64, ptr %t6012
  ret i64 %t6013
else1382:
  %t6014 = and i64 %self, -8
  %t6015 = inttoptr i64 %t6014 to ptr
  %t6016 = getelementptr i64, ptr %t6015, i64 2
  %t6017 = load i64, ptr %t6016
  %t6018 = and i64 %self, -8
  %t6019 = inttoptr i64 %t6018 to ptr
  %t6020 = getelementptr i64, ptr %t6019, i64 3
  %t6021 = load i64, ptr %t6020
  %t6022 = or i64 %a0, %t6021
  %t6023 = and i64 %t6022, 7
  %t6024 = icmp eq i64 %t6023, 0
  br i1 %t6024, label %fixfast1383, label %fixslow1384
fixfast1383:
  %t6025 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t6021)
  %t6026 = extractvalue {i64, i1} %t6025, 0
  %t6027 = extractvalue {i64, i1} %t6025, 1
  br i1 %t6027, label %fixslow1384, label %fixmerge1385
fixslow1384:
  %t6028 = call i64 @rt_sub(i64 %a0, i64 %t6021)
  br label %fixmerge1385
fixmerge1385:
  %t6029 = phi i64 [ %t6026, %fixfast1383 ], [ %t6028, %fixslow1384 ]
  %t6030 = and i64 %self, -8
  %t6031 = inttoptr i64 %t6030 to ptr
  %t6032 = getelementptr i64, ptr %t6031, i64 4
  %t6033 = load i64, ptr %t6032
  %t6034 = call i64 @rt_bytevector_u8_ref(i64 %t6033, i64 %a0)
  %t6035 = call i64 @rt_bytevector_u8_set(i64 %t6017, i64 %t6029, i64 %t6034)
  %t6036 = or i64 %a0, 8
  %t6037 = and i64 %t6036, 7
  %t6038 = icmp eq i64 %t6037, 0
  br i1 %t6038, label %fixfast1386, label %fixslow1387
fixfast1386:
  %t6039 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6040 = extractvalue {i64, i1} %t6039, 0
  %t6041 = extractvalue {i64, i1} %t6039, 1
  br i1 %t6041, label %fixslow1387, label %fixmerge1388
fixslow1387:
  %t6042 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1388
fixmerge1388:
  %t6043 = phi i64 [ %t6040, %fixfast1386 ], [ %t6042, %fixslow1387 ]
  %t6044 = musttail call fastcc i64 @"scheme.base:code_1114"(i64 %self, i64 1, i64 %t6043, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6044
}

define fastcc i64 @"scheme.base:code:bytevector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t6045 = icmp sge i64 %argc, 1
  br i1 %t6045, label %argok1390, label %arityerr1389
arityerr1389:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.410)
  unreachable
argok1390:
  %t6046 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t6046
  %t6047 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t6047
  %t6048 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t6048
  %t6049 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t6049
  %t6050 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t6050
  %t6051 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t6051
  %t6052 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t6052
  %t6053 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t6053
  %t6054 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t6055 = call i64 @rt_bytevector_length(i64 %a0)
  %t6056 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6056)
  %t6057 = and i64 %t6056, -8
  %t6058 = inttoptr i64 %t6057 to ptr
  %t6059 = load i64, ptr %t6058
  %t6060 = inttoptr i64 %t6059 to ptr
  %t6061 = call fastcc i64%t6060(i64 %t6056, i64 1, i64 %t6054, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6062 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6062)
  %t6063 = and i64 %t6062, -8
  %t6064 = inttoptr i64 %t6063 to ptr
  %t6065 = load i64, ptr %t6064
  %t6066 = inttoptr i64 %t6065 to ptr
  %t6067 = call fastcc i64%t6066(i64 %t6062, i64 2, i64 %t6054, i64 %t6055, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6068 = load i64, ptr @.sym.slot.412
  %t6069 = icmp eq i64 %t6068, 0
  br i1 %t6069, label %intern1391, label %interned1392
intern1391:
  %t6070 = call i64 @rt_intern(ptr @.str.sym.411)
  store i64 %t6070, ptr @.sym.slot.412
  br label %interned1392
interned1392:
  %t6071 = phi i64 [ %t6068, %argok1390 ], [ %t6070, %intern1391 ]
  %t6072 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6072)
  %t6073 = and i64 %t6072, -8
  %t6074 = inttoptr i64 %t6073 to ptr
  %t6075 = load i64, ptr %t6074
  %t6076 = inttoptr i64 %t6075 to ptr
  %t6077 = call fastcc i64%t6076(i64 %t6072, i64 4, i64 %t6071, i64 %t6061, i64 %t6067, i64 %t6055, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6078 = or i64 %t6067, %t6061
  %t6079 = and i64 %t6078, 7
  %t6080 = icmp eq i64 %t6079, 0
  br i1 %t6080, label %fixfast1393, label %fixslow1394
fixfast1393:
  %t6081 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6067, i64 %t6061)
  %t6082 = extractvalue {i64, i1} %t6081, 0
  %t6083 = extractvalue {i64, i1} %t6081, 1
  br i1 %t6083, label %fixslow1394, label %fixmerge1395
fixslow1394:
  %t6084 = call i64 @rt_sub(i64 %t6067, i64 %t6061)
  br label %fixmerge1395
fixmerge1395:
  %t6085 = phi i64 [ %t6082, %fixfast1393 ], [ %t6084, %fixslow1394 ]
  %t6086 = call i64 @rt_make_bytevector(i64 %t6085, i64 0)
  %t6087 = call ptr @rt_alloc_words(i64 6)
  %t6088 = ptrtoint ptr %t6087 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1114" to i64), ptr %t6087
  %t6089 = or i64 %t6088, 4
  %t6090 = getelementptr i64, ptr %t6087, i64 1
  store i64 %t6067, ptr %t6090
  %t6091 = getelementptr i64, ptr %t6087, i64 2
  store i64 %t6086, ptr %t6091
  %t6092 = getelementptr i64, ptr %t6087, i64 3
  store i64 %t6061, ptr %t6092
  %t6093 = getelementptr i64, ptr %t6087, i64 4
  store i64 %a0, ptr %t6093
  %t6094 = getelementptr i64, ptr %t6087, i64 5
  store i64 %t6089, ptr %t6094
  %t6095 = musttail call fastcc i64 @"scheme.base:code_1114"(i64 %t6089, i64 1, i64 %t6061, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6095
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6096 = call i64 @rt_bytevector_length(i64 %a0)
  %t6097 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6097)
  %t6098 = and i64 %t6097, -8
  %t6099 = inttoptr i64 %t6098 to ptr
  %t6100 = load i64, ptr %t6099
  %t6101 = inttoptr i64 %t6100 to ptr
  %t6102 = call fastcc i64%t6101(i64 %t6097, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6103 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6103)
  %t6104 = and i64 %t6103, -8
  %t6105 = inttoptr i64 %t6104 to ptr
  %t6106 = load i64, ptr %t6105
  %t6107 = inttoptr i64 %t6106 to ptr
  %t6108 = call fastcc i64%t6107(i64 %t6103, i64 2, i64 2, i64 %t6096, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6109 = load i64, ptr @.sym.slot.412
  %t6110 = icmp eq i64 %t6109, 0
  br i1 %t6110, label %intern1396, label %interned1397
intern1396:
  %t6111 = call i64 @rt_intern(ptr @.str.sym.411)
  store i64 %t6111, ptr @.sym.slot.412
  br label %interned1397
interned1397:
  %t6112 = phi i64 [ %t6109, %entry ], [ %t6111, %intern1396 ]
  %t6113 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6113)
  %t6114 = and i64 %t6113, -8
  %t6115 = inttoptr i64 %t6114 to ptr
  %t6116 = load i64, ptr %t6115
  %t6117 = inttoptr i64 %t6116 to ptr
  %t6118 = call fastcc i64%t6117(i64 %t6113, i64 4, i64 %t6112, i64 %t6102, i64 %t6108, i64 %t6096, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6119 = or i64 %t6108, %t6102
  %t6120 = and i64 %t6119, 7
  %t6121 = icmp eq i64 %t6120, 0
  br i1 %t6121, label %fixfast1398, label %fixslow1399
fixfast1398:
  %t6122 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6108, i64 %t6102)
  %t6123 = extractvalue {i64, i1} %t6122, 0
  %t6124 = extractvalue {i64, i1} %t6122, 1
  br i1 %t6124, label %fixslow1399, label %fixmerge1400
fixslow1399:
  %t6125 = call i64 @rt_sub(i64 %t6108, i64 %t6102)
  br label %fixmerge1400
fixmerge1400:
  %t6126 = phi i64 [ %t6123, %fixfast1398 ], [ %t6125, %fixslow1399 ]
  %t6127 = call i64 @rt_make_bytevector(i64 %t6126, i64 0)
  %t6128 = call ptr @rt_alloc_words(i64 6)
  %t6129 = ptrtoint ptr %t6128 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1114" to i64), ptr %t6128
  %t6130 = or i64 %t6129, 4
  %t6131 = getelementptr i64, ptr %t6128, i64 1
  store i64 %t6108, ptr %t6131
  %t6132 = getelementptr i64, ptr %t6128, i64 2
  store i64 %t6127, ptr %t6132
  %t6133 = getelementptr i64, ptr %t6128, i64 3
  store i64 %t6102, ptr %t6133
  %t6134 = getelementptr i64, ptr %t6128, i64 4
  store i64 %a0, ptr %t6134
  %t6135 = getelementptr i64, ptr %t6128, i64 5
  store i64 %t6130, ptr %t6135
  %t6136 = musttail call fastcc i64 @"scheme.base:code_1114"(i64 %t6130, i64 1, i64 %t6102, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6136
}

define fastcc i64 @"scheme.base:code_1134"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6140 = icmp eq i64 %argc, 1
  br i1 %t6140, label %argok1402, label %arityerr1401
arityerr1401:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.414)
  unreachable
argok1402:
  %t6141 = or i64 %a0, 0
  %t6142 = and i64 %t6141, 7
  %t6143 = icmp eq i64 %t6142, 0
  br i1 %t6143, label %fixfast1403, label %fixslow1404
fixfast1403:
  %t6144 = icmp slt i64 %a0, 0
  %t6145 = select i1 %t6144, i64 257, i64 1
  br label %fixmerge1405
fixslow1404:
  %t6146 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1405
fixmerge1405:
  %t6147 = phi i64 [ %t6145, %fixfast1403 ], [ %t6146, %fixslow1404 ]
  %t6148 = icmp ne i64 %t6147, 1
  br i1 %t6148, label %then1406, label %else1407
then1406:
  %t6149 = load i64, ptr @"emit.internal:void"
  %t6150 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t6149, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6150
else1407:
  %t6151 = and i64 %self, -8
  %t6152 = inttoptr i64 %t6151 to ptr
  %t6153 = getelementptr i64, ptr %t6152, i64 1
  %t6154 = load i64, ptr %t6153
  %t6155 = and i64 %self, -8
  %t6156 = inttoptr i64 %t6155 to ptr
  %t6157 = getelementptr i64, ptr %t6156, i64 2
  %t6158 = load i64, ptr %t6157
  %t6159 = or i64 %t6158, %a0
  %t6160 = and i64 %t6159, 7
  %t6161 = icmp eq i64 %t6160, 0
  br i1 %t6161, label %fixfast1408, label %fixslow1409
fixfast1408:
  %t6162 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6158, i64 %a0)
  %t6163 = extractvalue {i64, i1} %t6162, 0
  %t6164 = extractvalue {i64, i1} %t6162, 1
  br i1 %t6164, label %fixslow1409, label %fixmerge1410
fixslow1409:
  %t6165 = call i64 @rt_add(i64 %t6158, i64 %a0)
  br label %fixmerge1410
fixmerge1410:
  %t6166 = phi i64 [ %t6163, %fixfast1408 ], [ %t6165, %fixslow1409 ]
  %t6167 = and i64 %self, -8
  %t6168 = inttoptr i64 %t6167 to ptr
  %t6169 = getelementptr i64, ptr %t6168, i64 3
  %t6170 = load i64, ptr %t6169
  %t6171 = and i64 %self, -8
  %t6172 = inttoptr i64 %t6171 to ptr
  %t6173 = getelementptr i64, ptr %t6172, i64 4
  %t6174 = load i64, ptr %t6173
  %t6175 = or i64 %t6174, %a0
  %t6176 = and i64 %t6175, 7
  %t6177 = icmp eq i64 %t6176, 0
  br i1 %t6177, label %fixfast1411, label %fixslow1412
fixfast1411:
  %t6178 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6174, i64 %a0)
  %t6179 = extractvalue {i64, i1} %t6178, 0
  %t6180 = extractvalue {i64, i1} %t6178, 1
  br i1 %t6180, label %fixslow1412, label %fixmerge1413
fixslow1412:
  %t6181 = call i64 @rt_add(i64 %t6174, i64 %a0)
  br label %fixmerge1413
fixmerge1413:
  %t6182 = phi i64 [ %t6179, %fixfast1411 ], [ %t6181, %fixslow1412 ]
  %t6183 = call i64 @rt_bytevector_u8_ref(i64 %t6170, i64 %t6182)
  %t6184 = call i64 @rt_bytevector_u8_set(i64 %t6154, i64 %t6166, i64 %t6183)
  %t6185 = or i64 %a0, 8
  %t6186 = and i64 %t6185, 7
  %t6187 = icmp eq i64 %t6186, 0
  br i1 %t6187, label %fixfast1414, label %fixslow1415
fixfast1414:
  %t6188 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t6189 = extractvalue {i64, i1} %t6188, 0
  %t6190 = extractvalue {i64, i1} %t6188, 1
  br i1 %t6190, label %fixslow1415, label %fixmerge1416
fixslow1415:
  %t6191 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1416
fixmerge1416:
  %t6192 = phi i64 [ %t6189, %fixfast1414 ], [ %t6191, %fixslow1415 ]
  %t6193 = musttail call fastcc i64 @"scheme.base:code_1134"(i64 %self, i64 1, i64 %t6192, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6193
}

define fastcc i64 @"scheme.base:code_1136"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6194 = icmp eq i64 %argc, 1
  br i1 %t6194, label %argok1418, label %arityerr1417
arityerr1417:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.416)
  unreachable
argok1418:
  %t6195 = and i64 %self, -8
  %t6196 = inttoptr i64 %t6195 to ptr
  %t6197 = getelementptr i64, ptr %t6196, i64 1
  %t6198 = load i64, ptr %t6197
  %t6199 = and i64 %self, -8
  %t6200 = inttoptr i64 %t6199 to ptr
  %t6201 = getelementptr i64, ptr %t6200, i64 2
  %t6202 = load i64, ptr %t6201
  %t6203 = or i64 %t6198, %t6202
  %t6204 = and i64 %t6203, 7
  %t6205 = icmp eq i64 %t6204, 0
  br i1 %t6205, label %fixfast1419, label %fixslow1420
fixfast1419:
  %t6206 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6198, i64 %t6202)
  %t6207 = extractvalue {i64, i1} %t6206, 0
  %t6208 = extractvalue {i64, i1} %t6206, 1
  br i1 %t6208, label %fixslow1420, label %fixmerge1421
fixslow1420:
  %t6209 = call i64 @rt_sub(i64 %t6198, i64 %t6202)
  br label %fixmerge1421
fixmerge1421:
  %t6210 = phi i64 [ %t6207, %fixfast1419 ], [ %t6209, %fixslow1420 ]
  %t6211 = or i64 %a0, %t6210
  %t6212 = and i64 %t6211, 7
  %t6213 = icmp eq i64 %t6212, 0
  br i1 %t6213, label %fixfast1422, label %fixslow1423
fixfast1422:
  %t6214 = icmp eq i64 %a0, %t6210
  %t6215 = select i1 %t6214, i64 257, i64 1
  br label %fixmerge1424
fixslow1423:
  %t6216 = call i64 @rt_num_eq(i64 %a0, i64 %t6210)
  br label %fixmerge1424
fixmerge1424:
  %t6217 = phi i64 [ %t6215, %fixfast1422 ], [ %t6216, %fixslow1423 ]
  %t6218 = icmp ne i64 %t6217, 1
  br i1 %t6218, label %then1425, label %else1426
then1425:
  %t6219 = load i64, ptr @"emit.internal:void"
  %t6220 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t6219, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6220
else1426:
  %t6221 = and i64 %self, -8
  %t6222 = inttoptr i64 %t6221 to ptr
  %t6223 = getelementptr i64, ptr %t6222, i64 3
  %t6224 = load i64, ptr %t6223
  %t6225 = and i64 %self, -8
  %t6226 = inttoptr i64 %t6225 to ptr
  %t6227 = getelementptr i64, ptr %t6226, i64 4
  %t6228 = load i64, ptr %t6227
  %t6229 = or i64 %t6228, %a0
  %t6230 = and i64 %t6229, 7
  %t6231 = icmp eq i64 %t6230, 0
  br i1 %t6231, label %fixfast1427, label %fixslow1428
fixfast1427:
  %t6232 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6228, i64 %a0)
  %t6233 = extractvalue {i64, i1} %t6232, 0
  %t6234 = extractvalue {i64, i1} %t6232, 1
  br i1 %t6234, label %fixslow1428, label %fixmerge1429
fixslow1428:
  %t6235 = call i64 @rt_add(i64 %t6228, i64 %a0)
  br label %fixmerge1429
fixmerge1429:
  %t6236 = phi i64 [ %t6233, %fixfast1427 ], [ %t6235, %fixslow1428 ]
  %t6237 = and i64 %self, -8
  %t6238 = inttoptr i64 %t6237 to ptr
  %t6239 = getelementptr i64, ptr %t6238, i64 5
  %t6240 = load i64, ptr %t6239
  %t6241 = and i64 %self, -8
  %t6242 = inttoptr i64 %t6241 to ptr
  %t6243 = getelementptr i64, ptr %t6242, i64 2
  %t6244 = load i64, ptr %t6243
  %t6245 = or i64 %t6244, %a0
  %t6246 = and i64 %t6245, 7
  %t6247 = icmp eq i64 %t6246, 0
  br i1 %t6247, label %fixfast1430, label %fixslow1431
fixfast1430:
  %t6248 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6244, i64 %a0)
  %t6249 = extractvalue {i64, i1} %t6248, 0
  %t6250 = extractvalue {i64, i1} %t6248, 1
  br i1 %t6250, label %fixslow1431, label %fixmerge1432
fixslow1431:
  %t6251 = call i64 @rt_add(i64 %t6244, i64 %a0)
  br label %fixmerge1432
fixmerge1432:
  %t6252 = phi i64 [ %t6249, %fixfast1430 ], [ %t6251, %fixslow1431 ]
  %t6253 = call i64 @rt_bytevector_u8_ref(i64 %t6240, i64 %t6252)
  %t6254 = call i64 @rt_bytevector_u8_set(i64 %t6224, i64 %t6236, i64 %t6253)
  %t6255 = or i64 %a0, 8
  %t6256 = and i64 %t6255, 7
  %t6257 = icmp eq i64 %t6256, 0
  br i1 %t6257, label %fixfast1433, label %fixslow1434
fixfast1433:
  %t6258 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6259 = extractvalue {i64, i1} %t6258, 0
  %t6260 = extractvalue {i64, i1} %t6258, 1
  br i1 %t6260, label %fixslow1434, label %fixmerge1435
fixslow1434:
  %t6261 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1435
fixmerge1435:
  %t6262 = phi i64 [ %t6259, %fixfast1433 ], [ %t6261, %fixslow1434 ]
  %t6263 = musttail call fastcc i64 @"scheme.base:code_1136"(i64 %self, i64 1, i64 %t6262, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6263
}

define fastcc i64 @"scheme.base:code:bytevector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t6264 = icmp sge i64 %argc, 3
  br i1 %t6264, label %argok1437, label %arityerr1436
arityerr1436:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.418)
  unreachable
argok1437:
  %t6265 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t6265
  %t6266 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t6266
  %t6267 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t6267
  %t6268 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t6268
  %t6269 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t6269
  %t6270 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t6270
  %t6271 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t6271
  %t6272 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t6272
  %t6273 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %restspill, ptr %overflow)
  %t6274 = call i64 @rt_bytevector_length(i64 %a2)
  %t6275 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6275)
  %t6276 = and i64 %t6275, -8
  %t6277 = inttoptr i64 %t6276 to ptr
  %t6278 = load i64, ptr %t6277
  %t6279 = inttoptr i64 %t6278 to ptr
  %t6280 = call fastcc i64%t6279(i64 %t6275, i64 1, i64 %t6273, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6281 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6281)
  %t6282 = and i64 %t6281, -8
  %t6283 = inttoptr i64 %t6282 to ptr
  %t6284 = load i64, ptr %t6283
  %t6285 = inttoptr i64 %t6284 to ptr
  %t6286 = call fastcc i64%t6285(i64 %t6281, i64 2, i64 %t6273, i64 %t6274, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6287 = load i64, ptr @.sym.slot.420
  %t6288 = icmp eq i64 %t6287, 0
  br i1 %t6288, label %intern1438, label %interned1439
intern1438:
  %t6289 = call i64 @rt_intern(ptr @.str.sym.419)
  store i64 %t6289, ptr @.sym.slot.420
  br label %interned1439
interned1439:
  %t6290 = phi i64 [ %t6287, %argok1437 ], [ %t6289, %intern1438 ]
  %t6291 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6291)
  %t6292 = and i64 %t6291, -8
  %t6293 = inttoptr i64 %t6292 to ptr
  %t6294 = load i64, ptr %t6293
  %t6295 = inttoptr i64 %t6294 to ptr
  %t6296 = call fastcc i64%t6295(i64 %t6291, i64 4, i64 %t6290, i64 %t6280, i64 %t6286, i64 %t6274, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6297 = load i64, ptr @.sym.slot.420
  %t6298 = icmp eq i64 %t6297, 0
  br i1 %t6298, label %intern1440, label %interned1441
intern1440:
  %t6299 = call i64 @rt_intern(ptr @.str.sym.419)
  store i64 %t6299, ptr @.sym.slot.420
  br label %interned1441
interned1441:
  %t6300 = phi i64 [ %t6297, %interned1439 ], [ %t6299, %intern1440 ]
  %t6301 = or i64 %t6286, %t6280
  %t6302 = and i64 %t6301, 7
  %t6303 = icmp eq i64 %t6302, 0
  br i1 %t6303, label %fixfast1442, label %fixslow1443
fixfast1442:
  %t6304 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6286, i64 %t6280)
  %t6305 = extractvalue {i64, i1} %t6304, 0
  %t6306 = extractvalue {i64, i1} %t6304, 1
  br i1 %t6306, label %fixslow1443, label %fixmerge1444
fixslow1443:
  %t6307 = call i64 @rt_sub(i64 %t6286, i64 %t6280)
  br label %fixmerge1444
fixmerge1444:
  %t6308 = phi i64 [ %t6305, %fixfast1442 ], [ %t6307, %fixslow1443 ]
  %t6309 = or i64 %a1, %t6308
  %t6310 = and i64 %t6309, 7
  %t6311 = icmp eq i64 %t6310, 0
  br i1 %t6311, label %fixfast1445, label %fixslow1446
fixfast1445:
  %t6312 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6308)
  %t6313 = extractvalue {i64, i1} %t6312, 0
  %t6314 = extractvalue {i64, i1} %t6312, 1
  br i1 %t6314, label %fixslow1446, label %fixmerge1447
fixslow1446:
  %t6315 = call i64 @rt_add(i64 %a1, i64 %t6308)
  br label %fixmerge1447
fixmerge1447:
  %t6316 = phi i64 [ %t6313, %fixfast1445 ], [ %t6315, %fixslow1446 ]
  %t6317 = call i64 @rt_bytevector_length(i64 %a0)
  %t6318 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6318)
  %t6319 = and i64 %t6318, -8
  %t6320 = inttoptr i64 %t6319 to ptr
  %t6321 = load i64, ptr %t6320
  %t6322 = inttoptr i64 %t6321 to ptr
  %t6323 = call fastcc i64%t6322(i64 %t6318, i64 4, i64 %t6300, i64 %a1, i64 %t6316, i64 %t6317, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6324 = or i64 %t6280, %a1
  %t6325 = and i64 %t6324, 7
  %t6326 = icmp eq i64 %t6325, 0
  br i1 %t6326, label %fixfast1448, label %fixslow1449
fixfast1448:
  %t6327 = icmp slt i64 %t6280, %a1
  %t6328 = select i1 %t6327, i64 257, i64 1
  br label %fixmerge1450
fixslow1449:
  %t6329 = call i64 @rt_lt(i64 %t6280, i64 %a1)
  br label %fixmerge1450
fixmerge1450:
  %t6330 = phi i64 [ %t6328, %fixfast1448 ], [ %t6329, %fixslow1449 ]
  %t6331 = icmp ne i64 %t6330, 1
  br i1 %t6331, label %then1451, label %else1452
then1451:
  %t6332 = call ptr @rt_alloc_words(i64 6)
  %t6333 = ptrtoint ptr %t6332 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1134" to i64), ptr %t6332
  %t6334 = or i64 %t6333, 4
  %t6335 = getelementptr i64, ptr %t6332, i64 1
  store i64 %a0, ptr %t6335
  %t6336 = getelementptr i64, ptr %t6332, i64 2
  store i64 %a1, ptr %t6336
  %t6337 = getelementptr i64, ptr %t6332, i64 3
  store i64 %a2, ptr %t6337
  %t6338 = getelementptr i64, ptr %t6332, i64 4
  store i64 %t6280, ptr %t6338
  %t6339 = getelementptr i64, ptr %t6332, i64 5
  store i64 %t6334, ptr %t6339
  %t6340 = or i64 %t6286, %t6280
  %t6341 = and i64 %t6340, 7
  %t6342 = icmp eq i64 %t6341, 0
  br i1 %t6342, label %fixfast1453, label %fixslow1454
fixfast1453:
  %t6343 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6286, i64 %t6280)
  %t6344 = extractvalue {i64, i1} %t6343, 0
  %t6345 = extractvalue {i64, i1} %t6343, 1
  br i1 %t6345, label %fixslow1454, label %fixmerge1455
fixslow1454:
  %t6346 = call i64 @rt_sub(i64 %t6286, i64 %t6280)
  br label %fixmerge1455
fixmerge1455:
  %t6347 = phi i64 [ %t6344, %fixfast1453 ], [ %t6346, %fixslow1454 ]
  %t6348 = or i64 %t6347, 8
  %t6349 = and i64 %t6348, 7
  %t6350 = icmp eq i64 %t6349, 0
  br i1 %t6350, label %fixfast1456, label %fixslow1457
fixfast1456:
  %t6351 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6347, i64 8)
  %t6352 = extractvalue {i64, i1} %t6351, 0
  %t6353 = extractvalue {i64, i1} %t6351, 1
  br i1 %t6353, label %fixslow1457, label %fixmerge1458
fixslow1457:
  %t6354 = call i64 @rt_sub(i64 %t6347, i64 8)
  br label %fixmerge1458
fixmerge1458:
  %t6355 = phi i64 [ %t6352, %fixfast1456 ], [ %t6354, %fixslow1457 ]
  %t6356 = musttail call fastcc i64 @"scheme.base:code_1134"(i64 %t6334, i64 1, i64 %t6355, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6356
else1452:
  %t6357 = call ptr @rt_alloc_words(i64 7)
  %t6358 = ptrtoint ptr %t6357 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1136" to i64), ptr %t6357
  %t6359 = or i64 %t6358, 4
  %t6360 = getelementptr i64, ptr %t6357, i64 1
  store i64 %t6286, ptr %t6360
  %t6361 = getelementptr i64, ptr %t6357, i64 2
  store i64 %t6280, ptr %t6361
  %t6362 = getelementptr i64, ptr %t6357, i64 3
  store i64 %a0, ptr %t6362
  %t6363 = getelementptr i64, ptr %t6357, i64 4
  store i64 %a1, ptr %t6363
  %t6364 = getelementptr i64, ptr %t6357, i64 5
  store i64 %a2, ptr %t6364
  %t6365 = getelementptr i64, ptr %t6357, i64 6
  store i64 %t6359, ptr %t6365
  %t6366 = musttail call fastcc i64 @"scheme.base:code_1136"(i64 %t6359, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6366
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6367 = call i64 @rt_bytevector_length(i64 %a2)
  %t6368 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6368)
  %t6369 = and i64 %t6368, -8
  %t6370 = inttoptr i64 %t6369 to ptr
  %t6371 = load i64, ptr %t6370
  %t6372 = inttoptr i64 %t6371 to ptr
  %t6373 = call fastcc i64%t6372(i64 %t6368, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6374 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6374)
  %t6375 = and i64 %t6374, -8
  %t6376 = inttoptr i64 %t6375 to ptr
  %t6377 = load i64, ptr %t6376
  %t6378 = inttoptr i64 %t6377 to ptr
  %t6379 = call fastcc i64%t6378(i64 %t6374, i64 2, i64 2, i64 %t6367, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6380 = load i64, ptr @.sym.slot.420
  %t6381 = icmp eq i64 %t6380, 0
  br i1 %t6381, label %intern1459, label %interned1460
intern1459:
  %t6382 = call i64 @rt_intern(ptr @.str.sym.419)
  store i64 %t6382, ptr @.sym.slot.420
  br label %interned1460
interned1460:
  %t6383 = phi i64 [ %t6380, %entry ], [ %t6382, %intern1459 ]
  %t6384 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6384)
  %t6385 = and i64 %t6384, -8
  %t6386 = inttoptr i64 %t6385 to ptr
  %t6387 = load i64, ptr %t6386
  %t6388 = inttoptr i64 %t6387 to ptr
  %t6389 = call fastcc i64%t6388(i64 %t6384, i64 4, i64 %t6383, i64 %t6373, i64 %t6379, i64 %t6367, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6390 = load i64, ptr @.sym.slot.420
  %t6391 = icmp eq i64 %t6390, 0
  br i1 %t6391, label %intern1461, label %interned1462
intern1461:
  %t6392 = call i64 @rt_intern(ptr @.str.sym.419)
  store i64 %t6392, ptr @.sym.slot.420
  br label %interned1462
interned1462:
  %t6393 = phi i64 [ %t6390, %interned1460 ], [ %t6392, %intern1461 ]
  %t6394 = or i64 %t6379, %t6373
  %t6395 = and i64 %t6394, 7
  %t6396 = icmp eq i64 %t6395, 0
  br i1 %t6396, label %fixfast1463, label %fixslow1464
fixfast1463:
  %t6397 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6379, i64 %t6373)
  %t6398 = extractvalue {i64, i1} %t6397, 0
  %t6399 = extractvalue {i64, i1} %t6397, 1
  br i1 %t6399, label %fixslow1464, label %fixmerge1465
fixslow1464:
  %t6400 = call i64 @rt_sub(i64 %t6379, i64 %t6373)
  br label %fixmerge1465
fixmerge1465:
  %t6401 = phi i64 [ %t6398, %fixfast1463 ], [ %t6400, %fixslow1464 ]
  %t6402 = or i64 %a1, %t6401
  %t6403 = and i64 %t6402, 7
  %t6404 = icmp eq i64 %t6403, 0
  br i1 %t6404, label %fixfast1466, label %fixslow1467
fixfast1466:
  %t6405 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6401)
  %t6406 = extractvalue {i64, i1} %t6405, 0
  %t6407 = extractvalue {i64, i1} %t6405, 1
  br i1 %t6407, label %fixslow1467, label %fixmerge1468
fixslow1467:
  %t6408 = call i64 @rt_add(i64 %a1, i64 %t6401)
  br label %fixmerge1468
fixmerge1468:
  %t6409 = phi i64 [ %t6406, %fixfast1466 ], [ %t6408, %fixslow1467 ]
  %t6410 = call i64 @rt_bytevector_length(i64 %a0)
  %t6411 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6411)
  %t6412 = and i64 %t6411, -8
  %t6413 = inttoptr i64 %t6412 to ptr
  %t6414 = load i64, ptr %t6413
  %t6415 = inttoptr i64 %t6414 to ptr
  %t6416 = call fastcc i64%t6415(i64 %t6411, i64 4, i64 %t6393, i64 %a1, i64 %t6409, i64 %t6410, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6417 = or i64 %t6373, %a1
  %t6418 = and i64 %t6417, 7
  %t6419 = icmp eq i64 %t6418, 0
  br i1 %t6419, label %fixfast1469, label %fixslow1470
fixfast1469:
  %t6420 = icmp slt i64 %t6373, %a1
  %t6421 = select i1 %t6420, i64 257, i64 1
  br label %fixmerge1471
fixslow1470:
  %t6422 = call i64 @rt_lt(i64 %t6373, i64 %a1)
  br label %fixmerge1471
fixmerge1471:
  %t6423 = phi i64 [ %t6421, %fixfast1469 ], [ %t6422, %fixslow1470 ]
  %t6424 = icmp ne i64 %t6423, 1
  br i1 %t6424, label %then1472, label %else1473
then1472:
  %t6425 = call ptr @rt_alloc_words(i64 6)
  %t6426 = ptrtoint ptr %t6425 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1134" to i64), ptr %t6425
  %t6427 = or i64 %t6426, 4
  %t6428 = getelementptr i64, ptr %t6425, i64 1
  store i64 %a0, ptr %t6428
  %t6429 = getelementptr i64, ptr %t6425, i64 2
  store i64 %a1, ptr %t6429
  %t6430 = getelementptr i64, ptr %t6425, i64 3
  store i64 %a2, ptr %t6430
  %t6431 = getelementptr i64, ptr %t6425, i64 4
  store i64 %t6373, ptr %t6431
  %t6432 = getelementptr i64, ptr %t6425, i64 5
  store i64 %t6427, ptr %t6432
  %t6433 = or i64 %t6379, %t6373
  %t6434 = and i64 %t6433, 7
  %t6435 = icmp eq i64 %t6434, 0
  br i1 %t6435, label %fixfast1474, label %fixslow1475
fixfast1474:
  %t6436 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6379, i64 %t6373)
  %t6437 = extractvalue {i64, i1} %t6436, 0
  %t6438 = extractvalue {i64, i1} %t6436, 1
  br i1 %t6438, label %fixslow1475, label %fixmerge1476
fixslow1475:
  %t6439 = call i64 @rt_sub(i64 %t6379, i64 %t6373)
  br label %fixmerge1476
fixmerge1476:
  %t6440 = phi i64 [ %t6437, %fixfast1474 ], [ %t6439, %fixslow1475 ]
  %t6441 = or i64 %t6440, 8
  %t6442 = and i64 %t6441, 7
  %t6443 = icmp eq i64 %t6442, 0
  br i1 %t6443, label %fixfast1477, label %fixslow1478
fixfast1477:
  %t6444 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6440, i64 8)
  %t6445 = extractvalue {i64, i1} %t6444, 0
  %t6446 = extractvalue {i64, i1} %t6444, 1
  br i1 %t6446, label %fixslow1478, label %fixmerge1479
fixslow1478:
  %t6447 = call i64 @rt_sub(i64 %t6440, i64 8)
  br label %fixmerge1479
fixmerge1479:
  %t6448 = phi i64 [ %t6445, %fixfast1477 ], [ %t6447, %fixslow1478 ]
  %t6449 = musttail call fastcc i64 @"scheme.base:code_1134"(i64 %t6427, i64 1, i64 %t6448, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6449
else1473:
  %t6450 = call ptr @rt_alloc_words(i64 7)
  %t6451 = ptrtoint ptr %t6450 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1136" to i64), ptr %t6450
  %t6452 = or i64 %t6451, 4
  %t6453 = getelementptr i64, ptr %t6450, i64 1
  store i64 %t6379, ptr %t6453
  %t6454 = getelementptr i64, ptr %t6450, i64 2
  store i64 %t6373, ptr %t6454
  %t6455 = getelementptr i64, ptr %t6450, i64 3
  store i64 %a0, ptr %t6455
  %t6456 = getelementptr i64, ptr %t6450, i64 4
  store i64 %a1, ptr %t6456
  %t6457 = getelementptr i64, ptr %t6450, i64 5
  store i64 %a2, ptr %t6457
  %t6458 = getelementptr i64, ptr %t6450, i64 6
  store i64 %t6452, ptr %t6458
  %t6459 = musttail call fastcc i64 @"scheme.base:code_1136"(i64 %t6452, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6459
}

define fastcc i64 @"scheme.base:code_1152"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6463 = icmp eq i64 %argc, 1
  br i1 %t6463, label %argok1481, label %arityerr1480
arityerr1480:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.422)
  unreachable
argok1481:
  %t6464 = and i64 %self, -8
  %t6465 = inttoptr i64 %t6464 to ptr
  %t6466 = getelementptr i64, ptr %t6465, i64 1
  %t6467 = load i64, ptr %t6466
  %t6468 = or i64 %a0, %t6467
  %t6469 = and i64 %t6468, 7
  %t6470 = icmp eq i64 %t6469, 0
  br i1 %t6470, label %fixfast1482, label %fixslow1483
fixfast1482:
  %t6471 = icmp eq i64 %a0, %t6467
  %t6472 = select i1 %t6471, i64 257, i64 1
  br label %fixmerge1484
fixslow1483:
  %t6473 = call i64 @rt_num_eq(i64 %a0, i64 %t6467)
  br label %fixmerge1484
fixmerge1484:
  %t6474 = phi i64 [ %t6472, %fixfast1482 ], [ %t6473, %fixslow1483 ]
  %t6475 = icmp ne i64 %t6474, 1
  br i1 %t6475, label %then1485, label %else1486
then1485:
  %t6476 = and i64 %self, -8
  %t6477 = inttoptr i64 %t6476 to ptr
  %t6478 = getelementptr i64, ptr %t6477, i64 3
  %t6479 = load i64, ptr %t6478
  %t6480 = call i64 @rt_cdr(i64 %t6479)
  %t6481 = and i64 %self, -8
  %t6482 = inttoptr i64 %t6481 to ptr
  %t6483 = getelementptr i64, ptr %t6482, i64 4
  %t6484 = load i64, ptr %t6483
  %t6485 = and i64 %self, -8
  %t6486 = inttoptr i64 %t6485 to ptr
  %t6487 = getelementptr i64, ptr %t6486, i64 1
  %t6488 = load i64, ptr %t6487
  %t6489 = or i64 %t6484, %t6488
  %t6490 = and i64 %t6489, 7
  %t6491 = icmp eq i64 %t6490, 0
  br i1 %t6491, label %fixfast1487, label %fixslow1488
fixfast1487:
  %t6492 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6484, i64 %t6488)
  %t6493 = extractvalue {i64, i1} %t6492, 0
  %t6494 = extractvalue {i64, i1} %t6492, 1
  br i1 %t6494, label %fixslow1488, label %fixmerge1489
fixslow1488:
  %t6495 = call i64 @rt_add(i64 %t6484, i64 %t6488)
  br label %fixmerge1489
fixmerge1489:
  %t6496 = phi i64 [ %t6493, %fixfast1487 ], [ %t6495, %fixslow1488 ]
  %t6497 = and i64 %self, -8
  %t6498 = inttoptr i64 %t6497 to ptr
  %t6499 = getelementptr i64, ptr %t6498, i64 2
  %t6500 = load i64, ptr %t6499
  %t6501 = musttail call fastcc i64 @"scheme.base:code_1150"(i64 %t6500, i64 2, i64 %t6480, i64 %t6496, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6501
else1486:
  %t6502 = and i64 %self, -8
  %t6503 = inttoptr i64 %t6502 to ptr
  %t6504 = getelementptr i64, ptr %t6503, i64 5
  %t6505 = load i64, ptr %t6504
  %t6506 = and i64 %self, -8
  %t6507 = inttoptr i64 %t6506 to ptr
  %t6508 = getelementptr i64, ptr %t6507, i64 4
  %t6509 = load i64, ptr %t6508
  %t6510 = or i64 %t6509, %a0
  %t6511 = and i64 %t6510, 7
  %t6512 = icmp eq i64 %t6511, 0
  br i1 %t6512, label %fixfast1490, label %fixslow1491
fixfast1490:
  %t6513 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6509, i64 %a0)
  %t6514 = extractvalue {i64, i1} %t6513, 0
  %t6515 = extractvalue {i64, i1} %t6513, 1
  br i1 %t6515, label %fixslow1491, label %fixmerge1492
fixslow1491:
  %t6516 = call i64 @rt_add(i64 %t6509, i64 %a0)
  br label %fixmerge1492
fixmerge1492:
  %t6517 = phi i64 [ %t6514, %fixfast1490 ], [ %t6516, %fixslow1491 ]
  %t6518 = and i64 %self, -8
  %t6519 = inttoptr i64 %t6518 to ptr
  %t6520 = getelementptr i64, ptr %t6519, i64 6
  %t6521 = load i64, ptr %t6520
  %t6522 = call i64 @rt_bytevector_u8_ref(i64 %t6521, i64 %a0)
  %t6523 = call i64 @rt_bytevector_u8_set(i64 %t6505, i64 %t6517, i64 %t6522)
  %t6524 = or i64 %a0, 8
  %t6525 = and i64 %t6524, 7
  %t6526 = icmp eq i64 %t6525, 0
  br i1 %t6526, label %fixfast1493, label %fixslow1494
fixfast1493:
  %t6527 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6528 = extractvalue {i64, i1} %t6527, 0
  %t6529 = extractvalue {i64, i1} %t6527, 1
  br i1 %t6529, label %fixslow1494, label %fixmerge1495
fixslow1494:
  %t6530 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1495
fixmerge1495:
  %t6531 = phi i64 [ %t6528, %fixfast1493 ], [ %t6530, %fixslow1494 ]
  %t6532 = musttail call fastcc i64 @"scheme.base:code_1152"(i64 %self, i64 1, i64 %t6531, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6532
}

define fastcc i64 @"scheme.base:code_1150"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6533 = icmp eq i64 %argc, 2
  br i1 %t6533, label %argok1497, label %arityerr1496
arityerr1496:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.424)
  unreachable
argok1497:
  %t6534 = call i64 @rt_null_p(i64 %a0)
  %t6535 = icmp ne i64 %t6534, 1
  br i1 %t6535, label %then1498, label %else1499
then1498:
  %t6536 = and i64 %self, -8
  %t6537 = inttoptr i64 %t6536 to ptr
  %t6538 = getelementptr i64, ptr %t6537, i64 1
  %t6539 = load i64, ptr %t6538
  ret i64 %t6539
else1499:
  %t6540 = call i64 @rt_car(i64 %a0)
  %t6541 = call i64 @rt_bytevector_length(i64 %t6540)
  %t6542 = call ptr @rt_alloc_words(i64 8)
  %t6543 = ptrtoint ptr %t6542 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1152" to i64), ptr %t6542
  %t6544 = or i64 %t6543, 4
  %t6545 = getelementptr i64, ptr %t6542, i64 1
  store i64 %t6541, ptr %t6545
  %t6546 = and i64 %self, -8
  %t6547 = inttoptr i64 %t6546 to ptr
  %t6548 = getelementptr i64, ptr %t6547, i64 2
  %t6549 = load i64, ptr %t6548
  %t6550 = getelementptr i64, ptr %t6542, i64 2
  store i64 %t6549, ptr %t6550
  %t6551 = getelementptr i64, ptr %t6542, i64 3
  store i64 %a0, ptr %t6551
  %t6552 = getelementptr i64, ptr %t6542, i64 4
  store i64 %a1, ptr %t6552
  %t6553 = and i64 %self, -8
  %t6554 = inttoptr i64 %t6553 to ptr
  %t6555 = getelementptr i64, ptr %t6554, i64 1
  %t6556 = load i64, ptr %t6555
  %t6557 = getelementptr i64, ptr %t6542, i64 5
  store i64 %t6556, ptr %t6557
  %t6558 = getelementptr i64, ptr %t6542, i64 6
  store i64 %t6540, ptr %t6558
  %t6559 = getelementptr i64, ptr %t6542, i64 7
  store i64 %t6544, ptr %t6559
  %t6560 = musttail call fastcc i64 @"scheme.base:code_1152"(i64 %t6544, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6560
}

define fastcc i64 @"scheme.base:code:bytevector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t6561 = icmp sge i64 %argc, 0
  br i1 %t6561, label %argok1501, label %arityerr1500
arityerr1500:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.426)
  unreachable
argok1501:
  %t6562 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t6562
  %t6563 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t6563
  %t6564 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t6564
  %t6565 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t6565
  %t6566 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t6566
  %t6567 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t6567
  %t6568 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t6568
  %t6569 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t6569
  %t6570 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t6571 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6571)
  %t6572 = and i64 %t6571, -8
  %t6573 = inttoptr i64 %t6572 to ptr
  %t6574 = load i64, ptr %t6573
  %t6575 = inttoptr i64 %t6574 to ptr
  %t6576 = call fastcc i64%t6575(i64 %t6571, i64 1, i64 %t6570, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6577 = call i64 @rt_make_bytevector(i64 %t6576, i64 0)
  %t6578 = call ptr @rt_alloc_words(i64 3)
  %t6579 = ptrtoint ptr %t6578 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1150" to i64), ptr %t6578
  %t6580 = or i64 %t6579, 4
  %t6581 = getelementptr i64, ptr %t6578, i64 1
  store i64 %t6577, ptr %t6581
  %t6582 = getelementptr i64, ptr %t6578, i64 2
  store i64 %t6580, ptr %t6582
  %t6583 = musttail call fastcc i64 @"scheme.base:code_1150"(i64 %t6580, i64 2, i64 %t6570, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6583
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6584 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6584)
  %t6585 = and i64 %t6584, -8
  %t6586 = inttoptr i64 %t6585 to ptr
  %t6587 = load i64, ptr %t6586
  %t6588 = inttoptr i64 %t6587 to ptr
  %t6589 = call fastcc i64%t6588(i64 %t6584, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6590 = call i64 @rt_make_bytevector(i64 %t6589, i64 0)
  %t6591 = call ptr @rt_alloc_words(i64 3)
  %t6592 = ptrtoint ptr %t6591 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1150" to i64), ptr %t6591
  %t6593 = or i64 %t6592, 4
  %t6594 = getelementptr i64, ptr %t6591, i64 1
  store i64 %t6590, ptr %t6594
  %t6595 = getelementptr i64, ptr %t6591, i64 2
  store i64 %t6593, ptr %t6595
  %t6596 = musttail call fastcc i64 @"scheme.base:code_1150"(i64 %t6593, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6596
}

define fastcc i64 @"scheme.base:code:bv-total"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6600 = icmp eq i64 %argc, 1
  br i1 %t6600, label %argok1503, label %arityerr1502
arityerr1502:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.428)
  unreachable
argok1503:
  %t6601 = call i64 @rt_null_p(i64 %a0)
  %t6602 = icmp ne i64 %t6601, 1
  br i1 %t6602, label %then1504, label %else1505
then1504:
  ret i64 0
else1505:
  %t6603 = call i64 @rt_car(i64 %a0)
  %t6604 = call i64 @rt_bytevector_length(i64 %t6603)
  %t6605 = call i64 @rt_cdr(i64 %a0)
  %t6606 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6606)
  %t6607 = and i64 %t6606, -8
  %t6608 = inttoptr i64 %t6607 to ptr
  %t6609 = load i64, ptr %t6608
  %t6610 = inttoptr i64 %t6609 to ptr
  %t6611 = call fastcc i64%t6610(i64 %t6606, i64 1, i64 %t6605, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6612 = or i64 %t6604, %t6611
  %t6613 = and i64 %t6612, 7
  %t6614 = icmp eq i64 %t6613, 0
  br i1 %t6614, label %fixfast1506, label %fixslow1507
fixfast1506:
  %t6615 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6604, i64 %t6611)
  %t6616 = extractvalue {i64, i1} %t6615, 0
  %t6617 = extractvalue {i64, i1} %t6615, 1
  br i1 %t6617, label %fixslow1507, label %fixmerge1508
fixslow1507:
  %t6618 = call i64 @rt_add(i64 %t6604, i64 %t6611)
  br label %fixmerge1508
fixmerge1508:
  %t6619 = phi i64 [ %t6616, %fixfast1506 ], [ %t6618, %fixslow1507 ]
  ret i64 %t6619
}

define fastcc i64 @"scheme.base:code:rationalize"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6624 = icmp eq i64 %argc, 2
  br i1 %t6624, label %argok1510, label %arityerr1509
arityerr1509:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.430)
  unreachable
argok1510:
  %t6625 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t6625)
  %t6626 = and i64 %t6625, -8
  %t6627 = inttoptr i64 %t6626 to ptr
  %t6628 = load i64, ptr %t6627
  %t6629 = inttoptr i64 %t6628 to ptr
  %t6630 = call fastcc i64%t6629(i64 %t6625, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6631 = or i64 %a0, %t6630
  %t6632 = and i64 %t6631, 7
  %t6633 = icmp eq i64 %t6632, 0
  br i1 %t6633, label %fixfast1511, label %fixslow1512
fixfast1511:
  %t6634 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t6630)
  %t6635 = extractvalue {i64, i1} %t6634, 0
  %t6636 = extractvalue {i64, i1} %t6634, 1
  br i1 %t6636, label %fixslow1512, label %fixmerge1513
fixslow1512:
  %t6637 = call i64 @rt_sub(i64 %a0, i64 %t6630)
  br label %fixmerge1513
fixmerge1513:
  %t6638 = phi i64 [ %t6635, %fixfast1511 ], [ %t6637, %fixslow1512 ]
  %t6639 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t6639)
  %t6640 = and i64 %t6639, -8
  %t6641 = inttoptr i64 %t6640 to ptr
  %t6642 = load i64, ptr %t6641
  %t6643 = inttoptr i64 %t6642 to ptr
  %t6644 = call fastcc i64%t6643(i64 %t6639, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6645 = or i64 %a0, %t6644
  %t6646 = and i64 %t6645, 7
  %t6647 = icmp eq i64 %t6646, 0
  br i1 %t6647, label %fixfast1514, label %fixslow1515
fixfast1514:
  %t6648 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 %t6644)
  %t6649 = extractvalue {i64, i1} %t6648, 0
  %t6650 = extractvalue {i64, i1} %t6648, 1
  br i1 %t6650, label %fixslow1515, label %fixmerge1516
fixslow1515:
  %t6651 = call i64 @rt_add(i64 %a0, i64 %t6644)
  br label %fixmerge1516
fixmerge1516:
  %t6652 = phi i64 [ %t6649, %fixfast1514 ], [ %t6651, %fixslow1515 ]
  %t6653 = call i64 @rt_exact_p(i64 %a0)
  %t6654 = icmp ne i64 %t6653, 1
  br i1 %t6654, label %then1517, label %else1518
then1517:
  %t6655 = call i64 @rt_exact_p(i64 %a1)
  br label %merge1519
else1518:
  br label %merge1519
merge1519:
  %t6656 = phi i64 [ %t6655, %then1517 ], [ 1, %else1518 ]
  %t6657 = icmp ne i64 %t6656, 1
  br i1 %t6657, label %then1520, label %else1521
then1520:
  %t6658 = load i64, ptr @"scheme.base:rat-exact"
  call void @rt_check_callable(i64 %t6658)
  %t6659 = and i64 %t6658, -8
  %t6660 = inttoptr i64 %t6659 to ptr
  %t6661 = load i64, ptr %t6660
  %t6662 = inttoptr i64 %t6661 to ptr
  %t6663 = musttail call fastcc i64 %t6662(i64 %t6658, i64 2, i64 %t6638, i64 %t6652, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6663
else1521:
  %t6664 = call i64 @rt_exact_to_inexact(i64 %t6638)
  %t6665 = call i64 @rt_exact_to_inexact(i64 %t6652)
  %t6666 = load i64, ptr @"scheme.base:rat-inexact"
  call void @rt_check_callable(i64 %t6666)
  %t6667 = and i64 %t6666, -8
  %t6668 = inttoptr i64 %t6667 to ptr
  %t6669 = load i64, ptr %t6668
  %t6670 = inttoptr i64 %t6669 to ptr
  %t6671 = musttail call fastcc i64 %t6670(i64 %t6666, i64 2, i64 %t6664, i64 %t6665, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6671
}

define fastcc i64 @"scheme.base:code:rat-exact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6675 = icmp eq i64 %argc, 2
  br i1 %t6675, label %argok1523, label %arityerr1522
arityerr1522:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.432)
  unreachable
argok1523:
  %t6676 = or i64 %a0, 0
  %t6677 = and i64 %t6676, 7
  %t6678 = icmp eq i64 %t6677, 0
  br i1 %t6678, label %fixfast1524, label %fixslow1525
fixfast1524:
  %t6679 = icmp slt i64 %a0, 0
  %t6680 = select i1 %t6679, i64 257, i64 1
  br label %fixmerge1526
fixslow1525:
  %t6681 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1526
fixmerge1526:
  %t6682 = phi i64 [ %t6680, %fixfast1524 ], [ %t6681, %fixslow1525 ]
  %t6683 = icmp ne i64 %t6682, 1
  br i1 %t6683, label %then1527, label %else1528
then1527:
  br label %merge1529
else1528:
  %t6684 = or i64 %a0, 0
  %t6685 = and i64 %t6684, 7
  %t6686 = icmp eq i64 %t6685, 0
  br i1 %t6686, label %fixfast1530, label %fixslow1531
fixfast1530:
  %t6687 = icmp eq i64 %a0, 0
  %t6688 = select i1 %t6687, i64 257, i64 1
  br label %fixmerge1532
fixslow1531:
  %t6689 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge1532
fixmerge1532:
  %t6690 = phi i64 [ %t6688, %fixfast1530 ], [ %t6689, %fixslow1531 ]
  br label %merge1529
merge1529:
  %t6691 = phi i64 [ 257, %then1527 ], [ %t6690, %fixmerge1532 ]
  %t6692 = icmp ne i64 %t6691, 1
  br i1 %t6692, label %then1533, label %else1534
then1533:
  %t6693 = or i64 0, %a1
  %t6694 = and i64 %t6693, 7
  %t6695 = icmp eq i64 %t6694, 0
  br i1 %t6695, label %fixfast1536, label %fixslow1537
fixfast1536:
  %t6696 = icmp slt i64 0, %a1
  %t6697 = select i1 %t6696, i64 257, i64 1
  br label %fixmerge1538
fixslow1537:
  %t6698 = call i64 @rt_lt(i64 0, i64 %a1)
  br label %fixmerge1538
fixmerge1538:
  %t6699 = phi i64 [ %t6697, %fixfast1536 ], [ %t6698, %fixslow1537 ]
  %t6700 = icmp ne i64 %t6699, 1
  br i1 %t6700, label %then1539, label %else1540
then1539:
  br label %merge1541
else1540:
  %t6701 = or i64 0, %a1
  %t6702 = and i64 %t6701, 7
  %t6703 = icmp eq i64 %t6702, 0
  br i1 %t6703, label %fixfast1542, label %fixslow1543
fixfast1542:
  %t6704 = icmp eq i64 0, %a1
  %t6705 = select i1 %t6704, i64 257, i64 1
  br label %fixmerge1544
fixslow1543:
  %t6706 = call i64 @rt_num_eq(i64 0, i64 %a1)
  br label %fixmerge1544
fixmerge1544:
  %t6707 = phi i64 [ %t6705, %fixfast1542 ], [ %t6706, %fixslow1543 ]
  br label %merge1541
merge1541:
  %t6708 = phi i64 [ 257, %then1539 ], [ %t6707, %fixmerge1544 ]
  br label %merge1535
else1534:
  br label %merge1535
merge1535:
  %t6709 = phi i64 [ %t6708, %merge1541 ], [ 1, %else1534 ]
  %t6710 = icmp ne i64 %t6709, 1
  br i1 %t6710, label %then1545, label %else1546
then1545:
  ret i64 0
else1546:
  %t6711 = or i64 0, %a0
  %t6712 = and i64 %t6711, 7
  %t6713 = icmp eq i64 %t6712, 0
  br i1 %t6713, label %fixfast1547, label %fixslow1548
fixfast1547:
  %t6714 = icmp slt i64 0, %a0
  %t6715 = select i1 %t6714, i64 257, i64 1
  br label %fixmerge1549
fixslow1548:
  %t6716 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge1549
fixmerge1549:
  %t6717 = phi i64 [ %t6715, %fixfast1547 ], [ %t6716, %fixslow1548 ]
  %t6718 = icmp ne i64 %t6717, 1
  br i1 %t6718, label %then1550, label %else1551
then1550:
  %t6719 = load i64, ptr @"scheme.base:rat-ceil"
  call void @rt_check_callable(i64 %t6719)
  %t6720 = and i64 %t6719, -8
  %t6721 = inttoptr i64 %t6720 to ptr
  %t6722 = load i64, ptr %t6721
  %t6723 = inttoptr i64 %t6722 to ptr
  %t6724 = call fastcc i64%t6723(i64 %t6719, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6725 = or i64 %t6724, %a1
  %t6726 = and i64 %t6725, 7
  %t6727 = icmp eq i64 %t6726, 0
  br i1 %t6727, label %fixfast1552, label %fixslow1553
fixfast1552:
  %t6728 = icmp slt i64 %t6724, %a1
  %t6729 = select i1 %t6728, i64 257, i64 1
  br label %fixmerge1554
fixslow1553:
  %t6730 = call i64 @rt_lt(i64 %t6724, i64 %a1)
  br label %fixmerge1554
fixmerge1554:
  %t6731 = phi i64 [ %t6729, %fixfast1552 ], [ %t6730, %fixslow1553 ]
  %t6732 = icmp ne i64 %t6731, 1
  br i1 %t6732, label %then1555, label %else1556
then1555:
  br label %merge1557
else1556:
  %t6733 = or i64 %t6724, %a1
  %t6734 = and i64 %t6733, 7
  %t6735 = icmp eq i64 %t6734, 0
  br i1 %t6735, label %fixfast1558, label %fixslow1559
fixfast1558:
  %t6736 = icmp eq i64 %t6724, %a1
  %t6737 = select i1 %t6736, i64 257, i64 1
  br label %fixmerge1560
fixslow1559:
  %t6738 = call i64 @rt_num_eq(i64 %t6724, i64 %a1)
  br label %fixmerge1560
fixmerge1560:
  %t6739 = phi i64 [ %t6737, %fixfast1558 ], [ %t6738, %fixslow1559 ]
  br label %merge1557
merge1557:
  %t6740 = phi i64 [ 257, %then1555 ], [ %t6739, %fixmerge1560 ]
  %t6741 = icmp ne i64 %t6740, 1
  br i1 %t6741, label %then1561, label %else1562
then1561:
  %t6742 = load i64, ptr @"scheme.base:rat-ceil"
  call void @rt_check_callable(i64 %t6742)
  %t6743 = and i64 %t6742, -8
  %t6744 = inttoptr i64 %t6743 to ptr
  %t6745 = load i64, ptr %t6744
  %t6746 = inttoptr i64 %t6745 to ptr
  %t6747 = musttail call fastcc i64 %t6746(i64 %t6742, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6747
else1562:
  %t6748 = call i64 @rt_make_string(ptr @.str.lit.433, i64 69)
  %t6749 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t6749)
  %t6750 = and i64 %t6749, -8
  %t6751 = inttoptr i64 %t6750 to ptr
  %t6752 = load i64, ptr %t6751
  %t6753 = inttoptr i64 %t6752 to ptr
  %t6754 = musttail call fastcc i64 %t6753(i64 %t6749, i64 3, i64 %t6748, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6754
else1551:
  %t6755 = load i64, ptr @"scheme.base:rat-floor"
  call void @rt_check_callable(i64 %t6755)
  %t6756 = and i64 %t6755, -8
  %t6757 = inttoptr i64 %t6756 to ptr
  %t6758 = load i64, ptr %t6757
  %t6759 = inttoptr i64 %t6758 to ptr
  %t6760 = call fastcc i64%t6759(i64 %t6755, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6761 = or i64 %a0, %t6760
  %t6762 = and i64 %t6761, 7
  %t6763 = icmp eq i64 %t6762, 0
  br i1 %t6763, label %fixfast1563, label %fixslow1564
fixfast1563:
  %t6764 = icmp slt i64 %a0, %t6760
  %t6765 = select i1 %t6764, i64 257, i64 1
  br label %fixmerge1565
fixslow1564:
  %t6766 = call i64 @rt_lt(i64 %a0, i64 %t6760)
  br label %fixmerge1565
fixmerge1565:
  %t6767 = phi i64 [ %t6765, %fixfast1563 ], [ %t6766, %fixslow1564 ]
  %t6768 = icmp ne i64 %t6767, 1
  br i1 %t6768, label %then1566, label %else1567
then1566:
  br label %merge1568
else1567:
  %t6769 = or i64 %a0, %t6760
  %t6770 = and i64 %t6769, 7
  %t6771 = icmp eq i64 %t6770, 0
  br i1 %t6771, label %fixfast1569, label %fixslow1570
fixfast1569:
  %t6772 = icmp eq i64 %a0, %t6760
  %t6773 = select i1 %t6772, i64 257, i64 1
  br label %fixmerge1571
fixslow1570:
  %t6774 = call i64 @rt_num_eq(i64 %a0, i64 %t6760)
  br label %fixmerge1571
fixmerge1571:
  %t6775 = phi i64 [ %t6773, %fixfast1569 ], [ %t6774, %fixslow1570 ]
  br label %merge1568
merge1568:
  %t6776 = phi i64 [ 257, %then1566 ], [ %t6775, %fixmerge1571 ]
  %t6777 = icmp ne i64 %t6776, 1
  br i1 %t6777, label %then1572, label %else1573
then1572:
  %t6778 = load i64, ptr @"scheme.base:rat-floor"
  call void @rt_check_callable(i64 %t6778)
  %t6779 = and i64 %t6778, -8
  %t6780 = inttoptr i64 %t6779 to ptr
  %t6781 = load i64, ptr %t6780
  %t6782 = inttoptr i64 %t6781 to ptr
  %t6783 = musttail call fastcc i64 %t6782(i64 %t6778, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6783
else1573:
  %t6784 = call i64 @rt_make_string(ptr @.str.lit.434, i64 69)
  %t6785 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t6785)
  %t6786 = and i64 %t6785, -8
  %t6787 = inttoptr i64 %t6786 to ptr
  %t6788 = load i64, ptr %t6787
  %t6789 = inttoptr i64 %t6788 to ptr
  %t6790 = musttail call fastcc i64 %t6789(i64 %t6785, i64 3, i64 %t6784, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6790
}

define fastcc i64 @"scheme.base:code:rat-ceil"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6794 = icmp eq i64 %argc, 1
  br i1 %t6794, label %argok1575, label %arityerr1574
arityerr1574:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.436)
  unreachable
argok1575:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:rat-floor"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6798 = icmp eq i64 %argc, 1
  br i1 %t6798, label %argok1577, label %arityerr1576
arityerr1576:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.438)
  unreachable
argok1577:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_1190"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6802 = icmp eq i64 %argc, 1
  br i1 %t6802, label %argok1579, label %arityerr1578
arityerr1578:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.440)
  unreachable
argok1579:
  %t6803 = load i64, ptr @"scheme.base:rat-max-denom"
  %t6804 = or i64 %t6803, %a0
  %t6805 = and i64 %t6804, 7
  %t6806 = icmp eq i64 %t6805, 0
  br i1 %t6806, label %fixfast1580, label %fixslow1581
fixfast1580:
  %t6807 = icmp slt i64 %t6803, %a0
  %t6808 = select i1 %t6807, i64 257, i64 1
  br label %fixmerge1582
fixslow1581:
  %t6809 = call i64 @rt_lt(i64 %t6803, i64 %a0)
  br label %fixmerge1582
fixmerge1582:
  %t6810 = phi i64 [ %t6808, %fixfast1580 ], [ %t6809, %fixslow1581 ]
  %t6811 = icmp ne i64 %t6810, 1
  br i1 %t6811, label %then1583, label %else1584
then1583:
  %t6812 = call i64 @rt_make_string(ptr @.str.lit.441, i64 59)
  %t6813 = and i64 %self, -8
  %t6814 = inttoptr i64 %t6813 to ptr
  %t6815 = getelementptr i64, ptr %t6814, i64 1
  %t6816 = load i64, ptr %t6815
  %t6817 = and i64 %self, -8
  %t6818 = inttoptr i64 %t6817 to ptr
  %t6819 = getelementptr i64, ptr %t6818, i64 2
  %t6820 = load i64, ptr %t6819
  %t6821 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t6821)
  %t6822 = and i64 %t6821, -8
  %t6823 = inttoptr i64 %t6822 to ptr
  %t6824 = load i64, ptr %t6823
  %t6825 = inttoptr i64 %t6824 to ptr
  %t6826 = musttail call fastcc i64 %t6825(i64 %t6821, i64 3, i64 %t6812, i64 %t6816, i64 %t6820, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6826
else1584:
  %t6827 = and i64 %self, -8
  %t6828 = inttoptr i64 %t6827 to ptr
  %t6829 = getelementptr i64, ptr %t6828, i64 1
  %t6830 = load i64, ptr %t6829
  %t6831 = or i64 %t6830, %a0
  %t6832 = and i64 %t6831, 7
  %t6833 = icmp eq i64 %t6832, 0
  br i1 %t6833, label %fixfast1585, label %fixslow1586
fixfast1585:
  %t6834 = ashr i64 %t6830, 3
  %t6835 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t6834, i64 %a0)
  %t6836 = extractvalue {i64, i1} %t6835, 0
  %t6837 = extractvalue {i64, i1} %t6835, 1
  br i1 %t6837, label %fixslow1586, label %fixmerge1587
fixslow1586:
  %t6838 = call i64 @rt_mul(i64 %t6830, i64 %a0)
  br label %fixmerge1587
fixmerge1587:
  %t6839 = phi i64 [ %t6836, %fixfast1585 ], [ %t6838, %fixslow1586 ]
  %t6840 = and i64 %self, -8
  %t6841 = inttoptr i64 %t6840 to ptr
  %t6842 = getelementptr i64, ptr %t6841, i64 2
  %t6843 = load i64, ptr %t6842
  %t6844 = or i64 %t6843, %a0
  %t6845 = and i64 %t6844, 7
  %t6846 = icmp eq i64 %t6845, 0
  br i1 %t6846, label %fixfast1588, label %fixslow1589
fixfast1588:
  %t6847 = ashr i64 %t6843, 3
  %t6848 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t6847, i64 %a0)
  %t6849 = extractvalue {i64, i1} %t6848, 0
  %t6850 = extractvalue {i64, i1} %t6848, 1
  br i1 %t6850, label %fixslow1589, label %fixmerge1590
fixslow1589:
  %t6851 = call i64 @rt_mul(i64 %t6843, i64 %a0)
  br label %fixmerge1590
fixmerge1590:
  %t6852 = phi i64 [ %t6849, %fixfast1588 ], [ %t6851, %fixslow1589 ]
  %t6853 = load i64, ptr @"scheme.base:rat-num-in"
  call void @rt_check_callable(i64 %t6853)
  %t6854 = and i64 %t6853, -8
  %t6855 = inttoptr i64 %t6854 to ptr
  %t6856 = load i64, ptr %t6855
  %t6857 = inttoptr i64 %t6856 to ptr
  %t6858 = call fastcc i64%t6857(i64 %t6853, i64 2, i64 %t6839, i64 %t6852, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6859 = icmp ne i64 %t6858, 1
  br i1 %t6859, label %then1591, label %else1592
then1591:
  %t6860 = call i64 @rt_exact_to_inexact(i64 %t6858)
  %t6861 = call i64 @rt_exact_to_inexact(i64 %a0)
  %t6862 = call i64 @rt_div(i64 %t6860, i64 %t6861)
  ret i64 %t6862
else1592:
  %t6863 = or i64 %a0, 8
  %t6864 = and i64 %t6863, 7
  %t6865 = icmp eq i64 %t6864, 0
  br i1 %t6865, label %fixfast1593, label %fixslow1594
fixfast1593:
  %t6866 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6867 = extractvalue {i64, i1} %t6866, 0
  %t6868 = extractvalue {i64, i1} %t6866, 1
  br i1 %t6868, label %fixslow1594, label %fixmerge1595
fixslow1594:
  %t6869 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1595
fixmerge1595:
  %t6870 = phi i64 [ %t6867, %fixfast1593 ], [ %t6869, %fixslow1594 ]
  %t6871 = musttail call fastcc i64 @"scheme.base:code_1190"(i64 %self, i64 1, i64 %t6870, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6871
}

define fastcc i64 @"scheme.base:code:rat-inexact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6872 = icmp eq i64 %argc, 2
  br i1 %t6872, label %argok1597, label %arityerr1596
arityerr1596:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.443)
  unreachable
argok1597:
  %t6873 = ptrtoint ptr @.flo.444 to i64
  %t6874 = or i64 %t6873, 7
  %t6875 = or i64 %a0, %t6874
  %t6876 = and i64 %t6875, 7
  %t6877 = icmp eq i64 %t6876, 0
  br i1 %t6877, label %fixfast1598, label %fixslow1599
fixfast1598:
  %t6878 = icmp slt i64 %a0, %t6874
  %t6879 = select i1 %t6878, i64 257, i64 1
  br label %fixmerge1600
fixslow1599:
  %t6880 = call i64 @rt_lt(i64 %a0, i64 %t6874)
  br label %fixmerge1600
fixmerge1600:
  %t6881 = phi i64 [ %t6879, %fixfast1598 ], [ %t6880, %fixslow1599 ]
  %t6882 = icmp ne i64 %t6881, 1
  br i1 %t6882, label %then1601, label %else1602
then1601:
  br label %merge1603
else1602:
  %t6883 = or i64 %a0, %t6874
  %t6884 = and i64 %t6883, 7
  %t6885 = icmp eq i64 %t6884, 0
  br i1 %t6885, label %fixfast1604, label %fixslow1605
fixfast1604:
  %t6886 = icmp eq i64 %a0, %t6874
  %t6887 = select i1 %t6886, i64 257, i64 1
  br label %fixmerge1606
fixslow1605:
  %t6888 = call i64 @rt_num_eq(i64 %a0, i64 %t6874)
  br label %fixmerge1606
fixmerge1606:
  %t6889 = phi i64 [ %t6887, %fixfast1604 ], [ %t6888, %fixslow1605 ]
  br label %merge1603
merge1603:
  %t6890 = phi i64 [ 257, %then1601 ], [ %t6889, %fixmerge1606 ]
  %t6891 = icmp ne i64 %t6890, 1
  br i1 %t6891, label %then1607, label %else1608
then1607:
  %t6892 = ptrtoint ptr @.flo.444 to i64
  %t6893 = or i64 %t6892, 7
  %t6894 = or i64 %t6893, %a1
  %t6895 = and i64 %t6894, 7
  %t6896 = icmp eq i64 %t6895, 0
  br i1 %t6896, label %fixfast1610, label %fixslow1611
fixfast1610:
  %t6897 = icmp slt i64 %t6893, %a1
  %t6898 = select i1 %t6897, i64 257, i64 1
  br label %fixmerge1612
fixslow1611:
  %t6899 = call i64 @rt_lt(i64 %t6893, i64 %a1)
  br label %fixmerge1612
fixmerge1612:
  %t6900 = phi i64 [ %t6898, %fixfast1610 ], [ %t6899, %fixslow1611 ]
  %t6901 = icmp ne i64 %t6900, 1
  br i1 %t6901, label %then1613, label %else1614
then1613:
  br label %merge1615
else1614:
  %t6902 = or i64 %t6893, %a1
  %t6903 = and i64 %t6902, 7
  %t6904 = icmp eq i64 %t6903, 0
  br i1 %t6904, label %fixfast1616, label %fixslow1617
fixfast1616:
  %t6905 = icmp eq i64 %t6893, %a1
  %t6906 = select i1 %t6905, i64 257, i64 1
  br label %fixmerge1618
fixslow1617:
  %t6907 = call i64 @rt_num_eq(i64 %t6893, i64 %a1)
  br label %fixmerge1618
fixmerge1618:
  %t6908 = phi i64 [ %t6906, %fixfast1616 ], [ %t6907, %fixslow1617 ]
  br label %merge1615
merge1615:
  %t6909 = phi i64 [ 257, %then1613 ], [ %t6908, %fixmerge1618 ]
  br label %merge1609
else1608:
  br label %merge1609
merge1609:
  %t6910 = phi i64 [ %t6909, %merge1615 ], [ 1, %else1608 ]
  %t6911 = icmp ne i64 %t6910, 1
  br i1 %t6911, label %then1619, label %else1620
then1619:
  %t6912 = ptrtoint ptr @.flo.444 to i64
  %t6913 = or i64 %t6912, 7
  ret i64 %t6913
else1620:
  %t6914 = call ptr @rt_alloc_words(i64 4)
  %t6915 = ptrtoint ptr %t6914 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1190" to i64), ptr %t6914
  %t6916 = or i64 %t6915, 4
  %t6917 = getelementptr i64, ptr %t6914, i64 1
  store i64 %a0, ptr %t6917
  %t6918 = getelementptr i64, ptr %t6914, i64 2
  store i64 %a1, ptr %t6918
  %t6919 = getelementptr i64, ptr %t6914, i64 3
  store i64 %t6916, ptr %t6919
  %t6920 = musttail call fastcc i64 @"scheme.base:code_1190"(i64 %t6916, i64 1, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6920
}

define fastcc i64 @"scheme.base:code:rat-num-in"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6924 = icmp eq i64 %argc, 2
  br i1 %t6924, label %argok1622, label %arityerr1621
arityerr1621:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.446)
  unreachable
argok1622:
  %t6925 = load i64, ptr @"scheme.base:rat-ceil-flo"
  call void @rt_check_callable(i64 %t6925)
  %t6926 = and i64 %t6925, -8
  %t6927 = inttoptr i64 %t6926 to ptr
  %t6928 = load i64, ptr %t6927
  %t6929 = inttoptr i64 %t6928 to ptr
  %t6930 = call fastcc i64%t6929(i64 %t6925, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6931 = call i64 @rt_exact_to_inexact(i64 %t6930)
  %t6932 = or i64 %t6931, %a1
  %t6933 = and i64 %t6932, 7
  %t6934 = icmp eq i64 %t6933, 0
  br i1 %t6934, label %fixfast1623, label %fixslow1624
fixfast1623:
  %t6935 = icmp slt i64 %t6931, %a1
  %t6936 = select i1 %t6935, i64 257, i64 1
  br label %fixmerge1625
fixslow1624:
  %t6937 = call i64 @rt_lt(i64 %t6931, i64 %a1)
  br label %fixmerge1625
fixmerge1625:
  %t6938 = phi i64 [ %t6936, %fixfast1623 ], [ %t6937, %fixslow1624 ]
  %t6939 = icmp ne i64 %t6938, 1
  br i1 %t6939, label %then1626, label %else1627
then1626:
  br label %merge1628
else1627:
  %t6940 = or i64 %t6931, %a1
  %t6941 = and i64 %t6940, 7
  %t6942 = icmp eq i64 %t6941, 0
  br i1 %t6942, label %fixfast1629, label %fixslow1630
fixfast1629:
  %t6943 = icmp eq i64 %t6931, %a1
  %t6944 = select i1 %t6943, i64 257, i64 1
  br label %fixmerge1631
fixslow1630:
  %t6945 = call i64 @rt_num_eq(i64 %t6931, i64 %a1)
  br label %fixmerge1631
fixmerge1631:
  %t6946 = phi i64 [ %t6944, %fixfast1629 ], [ %t6945, %fixslow1630 ]
  br label %merge1628
merge1628:
  %t6947 = phi i64 [ 257, %then1626 ], [ %t6946, %fixmerge1631 ]
  %t6948 = icmp ne i64 %t6947, 1
  br i1 %t6948, label %then1632, label %else1633
then1632:
  ret i64 %t6930
else1633:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:rat-ceil-flo"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6952 = icmp eq i64 %argc, 1
  br i1 %t6952, label %argok1635, label %arityerr1634
arityerr1634:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.448)
  unreachable
argok1635:
  %t6953 = load i64, ptr @"scheme.base:floor"
  call void @rt_check_callable(i64 %t6953)
  %t6954 = and i64 %t6953, -8
  %t6955 = inttoptr i64 %t6954 to ptr
  %t6956 = load i64, ptr %t6955
  %t6957 = inttoptr i64 %t6956 to ptr
  %t6958 = call fastcc i64%t6957(i64 %t6953, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6959 = call i64 @rt_inexact_to_exact(i64 %t6958)
  %t6960 = call i64 @rt_exact_to_inexact(i64 %t6959)
  %t6961 = or i64 %t6960, %a0
  %t6962 = and i64 %t6961, 7
  %t6963 = icmp eq i64 %t6962, 0
  br i1 %t6963, label %fixfast1636, label %fixslow1637
fixfast1636:
  %t6964 = icmp slt i64 %t6960, %a0
  %t6965 = select i1 %t6964, i64 257, i64 1
  br label %fixmerge1638
fixslow1637:
  %t6966 = call i64 @rt_lt(i64 %t6960, i64 %a0)
  br label %fixmerge1638
fixmerge1638:
  %t6967 = phi i64 [ %t6965, %fixfast1636 ], [ %t6966, %fixslow1637 ]
  %t6968 = icmp ne i64 %t6967, 1
  br i1 %t6968, label %then1639, label %else1640
then1639:
  %t6969 = or i64 %t6959, 8
  %t6970 = and i64 %t6969, 7
  %t6971 = icmp eq i64 %t6970, 0
  br i1 %t6971, label %fixfast1641, label %fixslow1642
fixfast1641:
  %t6972 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6959, i64 8)
  %t6973 = extractvalue {i64, i1} %t6972, 0
  %t6974 = extractvalue {i64, i1} %t6972, 1
  br i1 %t6974, label %fixslow1642, label %fixmerge1643
fixslow1642:
  %t6975 = call i64 @rt_add(i64 %t6959, i64 8)
  br label %fixmerge1643
fixmerge1643:
  %t6976 = phi i64 [ %t6973, %fixfast1641 ], [ %t6975, %fixslow1642 ]
  ret i64 %t6976
else1640:
  ret i64 %t6959
}

define fastcc i64 @"scheme.base:code:values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t6980 = icmp sge i64 %argc, 0
  br i1 %t6980, label %argok1645, label %arityerr1644
arityerr1644:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.450)
  unreachable
argok1645:
  %t6981 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t6981
  %t6982 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t6982
  %t6983 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t6983
  %t6984 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t6984
  %t6985 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t6985
  %t6986 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t6986
  %t6987 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t6987
  %t6988 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t6988
  %t6989 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t6990 = call i64 @rt_pair_p(i64 %t6989)
  %t6991 = icmp ne i64 %t6990, 1
  br i1 %t6991, label %then1646, label %else1647
then1646:
  %t6992 = call i64 @rt_cdr(i64 %t6989)
  %t6993 = call i64 @rt_null_p(i64 %t6992)
  br label %merge1648
else1647:
  br label %merge1648
merge1648:
  %t6994 = phi i64 [ %t6993, %then1646 ], [ 1, %else1647 ]
  %t6995 = icmp ne i64 %t6994, 1
  br i1 %t6995, label %then1649, label %else1650
then1649:
  %t6996 = call i64 @rt_car(i64 %t6989)
  ret i64 %t6996
else1650:
  %t6997 = call i64 @rt_list_to_mv(i64 %t6989)
  ret i64 %t6997
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvalues"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6998 = call i64 @rt_pair_p(i64 2)
  %t6999 = icmp ne i64 %t6998, 1
  br i1 %t6999, label %then1651, label %else1652
then1651:
  %t7000 = call i64 @rt_cdr(i64 2)
  %t7001 = call i64 @rt_null_p(i64 %t7000)
  br label %merge1653
else1652:
  br label %merge1653
merge1653:
  %t7002 = phi i64 [ %t7001, %then1651 ], [ 1, %else1652 ]
  %t7003 = icmp ne i64 %t7002, 1
  br i1 %t7003, label %then1654, label %else1655
then1654:
  %t7004 = call i64 @rt_car(i64 2)
  ret i64 %t7004
else1655:
  %t7005 = call i64 @rt_list_to_mv(i64 2)
  ret i64 %t7005
}

define fastcc i64 @"scheme.base:code:call-with-values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7009 = icmp eq i64 %argc, 2
  br i1 %t7009, label %argok1657, label %arityerr1656
arityerr1656:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.452)
  unreachable
argok1657:
  call void @rt_check_callable(i64 %a0)
  %t7010 = and i64 %a0, -8
  %t7011 = inttoptr i64 %t7010 to ptr
  %t7012 = load i64, ptr %t7011
  %t7013 = inttoptr i64 %t7012 to ptr
  %t7014 = call fastcc i64%t7013(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7015 = call i64 @rt_mv_p(i64 %t7014)
  %t7016 = icmp ne i64 %t7015, 1
  br i1 %t7016, label %then1658, label %else1659
then1658:
  %t7017 = call i64 @rt_mv_to_list(i64 %t7014)
  call void @rt_check_callable(i64 %a1)
  %t7018 = and i64 %a1, -8
  %t7019 = inttoptr i64 %t7018 to ptr
  %t7020 = load i64, ptr %t7019
  %t7021 = inttoptr i64 %t7020 to ptr
  %t7022 = call i64 @rt_list_length(i64 %t7017)
  %t7023 = add i64 0, %t7022
  %t7024 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t7017, i64 8)
  %t7036 = getelementptr i64, ptr %t7024, i64 0
  %t7028 = load i64, ptr %t7036
  %t7037 = getelementptr i64, ptr %t7024, i64 1
  %t7029 = load i64, ptr %t7037
  %t7038 = getelementptr i64, ptr %t7024, i64 2
  %t7030 = load i64, ptr %t7038
  %t7039 = getelementptr i64, ptr %t7024, i64 3
  %t7031 = load i64, ptr %t7039
  %t7040 = getelementptr i64, ptr %t7024, i64 4
  %t7032 = load i64, ptr %t7040
  %t7041 = getelementptr i64, ptr %t7024, i64 5
  %t7033 = load i64, ptr %t7041
  %t7042 = getelementptr i64, ptr %t7024, i64 6
  %t7034 = load i64, ptr %t7042
  %t7043 = getelementptr i64, ptr %t7024, i64 7
  %t7035 = load i64, ptr %t7043
  %t7025 = icmp sgt i64 %t7023, 8
  %t7026 = getelementptr i64, ptr %t7024, i64 8
  %t7027 = select i1 %t7025, ptr %t7026, ptr null
  %t7044 = musttail call fastcc i64 %t7021(i64 %a1, i64 %t7023, i64 %t7028, i64 %t7029, i64 %t7030, i64 %t7031, i64 %t7032, i64 %t7033, i64 %t7034, i64 %t7035, ptr %t7027)
  ret i64 %t7044
else1659:
  call void @rt_check_callable(i64 %a1)
  %t7045 = and i64 %a1, -8
  %t7046 = inttoptr i64 %t7045 to ptr
  %t7047 = load i64, ptr %t7046
  %t7048 = inttoptr i64 %t7047 to ptr
  %t7049 = musttail call fastcc i64 %t7048(i64 %a1, i64 1, i64 %t7014, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7049
}

define fastcc i64 @"scheme.base:code_1263"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7053 = icmp eq i64 %argc, 3
  br i1 %t7053, label %argok1661, label %arityerr1660
arityerr1660:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.454)
  unreachable
argok1661:
  %t7054 = and i64 %self, -8
  %t7055 = inttoptr i64 %t7054 to ptr
  %t7056 = getelementptr i64, ptr %t7055, i64 1
  %t7057 = load i64, ptr %t7056
  %t7058 = or i64 %t7057, %a0
  %t7059 = and i64 %t7058, 7
  %t7060 = icmp eq i64 %t7059, 0
  br i1 %t7060, label %fixfast1662, label %fixslow1663
fixfast1662:
  %t7061 = icmp slt i64 %t7057, %a0
  %t7062 = select i1 %t7061, i64 257, i64 1
  br label %fixmerge1664
fixslow1663:
  %t7063 = call i64 @rt_lt(i64 %t7057, i64 %a0)
  br label %fixmerge1664
fixmerge1664:
  %t7064 = phi i64 [ %t7062, %fixfast1662 ], [ %t7063, %fixslow1663 ]
  %t7065 = icmp ne i64 %t7064, 1
  br i1 %t7065, label %then1665, label %else1666
then1665:
  br label %merge1667
else1666:
  %t7066 = or i64 %a0, %t7057
  %t7067 = and i64 %t7066, 7
  %t7068 = icmp eq i64 %t7067, 0
  br i1 %t7068, label %fixfast1668, label %fixslow1669
fixfast1668:
  %t7069 = icmp eq i64 %a0, %t7057
  %t7070 = select i1 %t7069, i64 257, i64 1
  br label %fixmerge1670
fixslow1669:
  %t7071 = call i64 @rt_num_eq(i64 %a0, i64 %t7057)
  br label %fixmerge1670
fixmerge1670:
  %t7072 = phi i64 [ %t7070, %fixfast1668 ], [ %t7071, %fixslow1669 ]
  br label %merge1667
merge1667:
  %t7073 = phi i64 [ 257, %then1665 ], [ %t7072, %fixmerge1670 ]
  %t7074 = icmp ne i64 %t7073, 1
  br i1 %t7074, label %then1671, label %else1672
then1671:
  %t7075 = and i64 %self, -8
  %t7076 = inttoptr i64 %t7075 to ptr
  %t7077 = getelementptr i64, ptr %t7076, i64 2
  %t7078 = load i64, ptr %t7077
  %t7079 = call i64 @rt_make_string(ptr @.str.lit.455, i64 1)
  %t7080 = call i64 @rt_string_append(i64 %t7078, i64 %t7079)
  %t7081 = load i64, ptr @"scheme.base:number->string"
  call void @rt_check_callable(i64 %t7081)
  %t7082 = and i64 %t7081, -8
  %t7083 = inttoptr i64 %t7082 to ptr
  %t7084 = load i64, ptr %t7083
  %t7085 = inttoptr i64 %t7084 to ptr
  %t7086 = call fastcc i64%t7085(i64 %t7081, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7087 = call i64 @rt_string_append(i64 %t7080, i64 %t7086)
  %t7088 = call i64 @rt_make_string(ptr @.str.lit.456, i64 1)
  %t7089 = call i64 @rt_string_append(i64 %t7087, i64 %t7088)
  %t7090 = and i64 %self, -8
  %t7091 = inttoptr i64 %t7090 to ptr
  %t7092 = getelementptr i64, ptr %t7091, i64 1
  %t7093 = load i64, ptr %t7092
  %t7094 = or i64 %t7093, %a2
  %t7095 = and i64 %t7094, 7
  %t7096 = icmp eq i64 %t7095, 0
  br i1 %t7096, label %fixfast1673, label %fixslow1674
fixfast1673:
  %t7097 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t7093, i64 %a2)
  %t7098 = extractvalue {i64, i1} %t7097, 0
  %t7099 = extractvalue {i64, i1} %t7097, 1
  br i1 %t7099, label %fixslow1674, label %fixmerge1675
fixslow1674:
  %t7100 = call i64 @rt_sub(i64 %t7093, i64 %a2)
  br label %fixmerge1675
fixmerge1675:
  %t7101 = phi i64 [ %t7098, %fixfast1673 ], [ %t7100, %fixslow1674 ]
  %t7102 = or i64 %t7101, 8
  %t7103 = and i64 %t7102, 7
  %t7104 = icmp eq i64 %t7103, 0
  br i1 %t7104, label %fixfast1676, label %fixslow1677
fixfast1676:
  %t7105 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7101, i64 8)
  %t7106 = extractvalue {i64, i1} %t7105, 0
  %t7107 = extractvalue {i64, i1} %t7105, 1
  br i1 %t7107, label %fixslow1677, label %fixmerge1678
fixslow1677:
  %t7108 = call i64 @rt_add(i64 %t7101, i64 8)
  br label %fixmerge1678
fixmerge1678:
  %t7109 = phi i64 [ %t7106, %fixfast1676 ], [ %t7108, %fixslow1677 ]
  %t7110 = load i64, ptr @"scheme.base:number->string"
  call void @rt_check_callable(i64 %t7110)
  %t7111 = and i64 %t7110, -8
  %t7112 = inttoptr i64 %t7111 to ptr
  %t7113 = load i64, ptr %t7112
  %t7114 = inttoptr i64 %t7113 to ptr
  %t7115 = call fastcc i64%t7114(i64 %t7110, i64 1, i64 %t7109, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7116 = call i64 @rt_string_append(i64 %t7089, i64 %t7115)
  %t7117 = call i64 @rt_make_string(ptr @.str.lit.457, i64 8)
  %t7118 = call i64 @rt_string_append(i64 %t7116, i64 %t7117)
  ret i64 %t7118
else1672:
  %t7119 = and i64 %self, -8
  %t7120 = inttoptr i64 %t7119 to ptr
  %t7121 = getelementptr i64, ptr %t7120, i64 3
  %t7122 = load i64, ptr %t7121
  %t7123 = call i64 @rt_string_ref(i64 %t7122, i64 %a0)
  %t7124 = load i64, ptr @"scheme.base:char=?"
  call void @rt_check_callable(i64 %t7124)
  %t7125 = and i64 %t7124, -8
  %t7126 = inttoptr i64 %t7125 to ptr
  %t7127 = load i64, ptr %t7126
  %t7128 = inttoptr i64 %t7127 to ptr
  %t7129 = call fastcc i64%t7128(i64 %t7124, i64 2, i64 %t7123, i64 2569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7130 = icmp ne i64 %t7129, 1
  br i1 %t7130, label %then1679, label %else1680
then1679:
  %t7131 = or i64 %a0, 8
  %t7132 = and i64 %t7131, 7
  %t7133 = icmp eq i64 %t7132, 0
  br i1 %t7133, label %fixfast1681, label %fixslow1682
fixfast1681:
  %t7134 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7135 = extractvalue {i64, i1} %t7134, 0
  %t7136 = extractvalue {i64, i1} %t7134, 1
  br i1 %t7136, label %fixslow1682, label %fixmerge1683
fixslow1682:
  %t7137 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1683
fixmerge1683:
  %t7138 = phi i64 [ %t7135, %fixfast1681 ], [ %t7137, %fixslow1682 ]
  %t7139 = or i64 %a1, 8
  %t7140 = and i64 %t7139, 7
  %t7141 = icmp eq i64 %t7140, 0
  br i1 %t7141, label %fixfast1684, label %fixslow1685
fixfast1684:
  %t7142 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t7143 = extractvalue {i64, i1} %t7142, 0
  %t7144 = extractvalue {i64, i1} %t7142, 1
  br i1 %t7144, label %fixslow1685, label %fixmerge1686
fixslow1685:
  %t7145 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge1686
fixmerge1686:
  %t7146 = phi i64 [ %t7143, %fixfast1684 ], [ %t7145, %fixslow1685 ]
  %t7147 = or i64 %a0, 8
  %t7148 = and i64 %t7147, 7
  %t7149 = icmp eq i64 %t7148, 0
  br i1 %t7149, label %fixfast1687, label %fixslow1688
fixfast1687:
  %t7150 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7151 = extractvalue {i64, i1} %t7150, 0
  %t7152 = extractvalue {i64, i1} %t7150, 1
  br i1 %t7152, label %fixslow1688, label %fixmerge1689
fixslow1688:
  %t7153 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1689
fixmerge1689:
  %t7154 = phi i64 [ %t7151, %fixfast1687 ], [ %t7153, %fixslow1688 ]
  %t7155 = musttail call fastcc i64 @"scheme.base:code_1263"(i64 %self, i64 3, i64 %t7138, i64 %t7146, i64 %t7154, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7155
else1680:
  %t7156 = or i64 %a0, 8
  %t7157 = and i64 %t7156, 7
  %t7158 = icmp eq i64 %t7157, 0
  br i1 %t7158, label %fixfast1690, label %fixslow1691
fixfast1690:
  %t7159 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7160 = extractvalue {i64, i1} %t7159, 0
  %t7161 = extractvalue {i64, i1} %t7159, 1
  br i1 %t7161, label %fixslow1691, label %fixmerge1692
fixslow1691:
  %t7162 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1692
fixmerge1692:
  %t7163 = phi i64 [ %t7160, %fixfast1690 ], [ %t7162, %fixslow1691 ]
  %t7164 = musttail call fastcc i64 @"scheme.base:code_1263"(i64 %self, i64 3, i64 %t7163, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7164
}

define fastcc i64 @"scheme.base:code:rd-report"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7165 = icmp eq i64 %argc, 4
  br i1 %t7165, label %argok1694, label %arityerr1693
arityerr1693:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.459)
  unreachable
argok1694:
  %t7166 = call i64 @rt_car(i64 %a2)
  %t7167 = call i64 @rt_cdr(i64 %a2)
  %t7168 = load i64, ptr @"emit.internal:rd-fail-pos"
  %t7169 = call fastcc i64 @"emit.internal:code:rd-fail-pos"(i64 %t7168, i64 1, i64 %t7167, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7170 = load i64, ptr @.sym.slot.461
  %t7171 = icmp eq i64 %t7170, 0
  br i1 %t7171, label %intern1695, label %interned1696
intern1695:
  %t7172 = call i64 @rt_intern(ptr @.str.sym.460)
  store i64 %t7172, ptr @.sym.slot.461
  br label %interned1696
interned1696:
  %t7173 = phi i64 [ %t7170, %argok1694 ], [ %t7172, %intern1695 ]
  %t7174 = call i64 @rt_eq_p(i64 %t7166, i64 %t7173)
  %t7175 = icmp ne i64 %t7174, 1
  br i1 %t7175, label %then1697, label %else1698
then1697:
  %t7176 = call i64 @rt_make_string(ptr @.str.lit.462, i64 29)
  %t7177 = call i64 @rt_make_string(ptr @.str.lit.463, i64 16)
  %t7178 = call i64 @rt_cons(i64 %t7176, i64 %t7177)
  br label %merge1699
else1698:
  %t7179 = load i64, ptr @.sym.slot.465
  %t7180 = icmp eq i64 %t7179, 0
  br i1 %t7180, label %intern1700, label %interned1701
intern1700:
  %t7181 = call i64 @rt_intern(ptr @.str.sym.464)
  store i64 %t7181, ptr @.sym.slot.465
  br label %interned1701
interned1701:
  %t7182 = phi i64 [ %t7179, %else1698 ], [ %t7181, %intern1700 ]
  %t7183 = call i64 @rt_eq_p(i64 %t7166, i64 %t7182)
  %t7184 = icmp ne i64 %t7183, 1
  br i1 %t7184, label %then1702, label %else1703
then1702:
  %t7185 = call i64 @rt_make_string(ptr @.str.lit.466, i64 25)
  %t7186 = call i64 @rt_make_string(ptr @.str.lit.467, i64 16)
  %t7187 = call i64 @rt_cons(i64 %t7185, i64 %t7186)
  br label %merge1704
else1703:
  %t7188 = load i64, ptr @.sym.slot.469
  %t7189 = icmp eq i64 %t7188, 0
  br i1 %t7189, label %intern1705, label %interned1706
intern1705:
  %t7190 = call i64 @rt_intern(ptr @.str.sym.468)
  store i64 %t7190, ptr @.sym.slot.469
  br label %interned1706
interned1706:
  %t7191 = phi i64 [ %t7188, %else1703 ], [ %t7190, %intern1705 ]
  %t7192 = call i64 @rt_eq_p(i64 %t7166, i64 %t7191)
  %t7193 = icmp ne i64 %t7192, 1
  br i1 %t7193, label %then1707, label %else1708
then1707:
  %t7194 = call i64 @rt_make_string(ptr @.str.lit.470, i64 13)
  %t7195 = call i64 @rt_string_ref(i64 %a0, i64 %t7169)
  %t7196 = call i64 @rt_char_to_integer(i64 %t7195)
  %t7197 = or i64 %t7196, 728
  %t7198 = and i64 %t7197, 7
  %t7199 = icmp eq i64 %t7198, 0
  br i1 %t7199, label %fixfast1710, label %fixslow1711
fixfast1710:
  %t7200 = icmp eq i64 %t7196, 728
  %t7201 = select i1 %t7200, i64 257, i64 1
  br label %fixmerge1712
fixslow1711:
  %t7202 = call i64 @rt_num_eq(i64 %t7196, i64 728)
  br label %fixmerge1712
fixmerge1712:
  %t7203 = phi i64 [ %t7201, %fixfast1710 ], [ %t7202, %fixslow1711 ]
  %t7204 = icmp ne i64 %t7203, 1
  br i1 %t7204, label %then1713, label %else1714
then1713:
  %t7205 = call i64 @rt_make_string(ptr @.str.lit.471, i64 6)
  br label %merge1715
else1714:
  %t7206 = or i64 %t7196, 280
  %t7207 = and i64 %t7206, 7
  %t7208 = icmp eq i64 %t7207, 0
  br i1 %t7208, label %fixfast1716, label %fixslow1717
fixfast1716:
  %t7209 = icmp eq i64 %t7196, 280
  %t7210 = select i1 %t7209, i64 257, i64 1
  br label %fixmerge1718
fixslow1717:
  %t7211 = call i64 @rt_num_eq(i64 %t7196, i64 280)
  br label %fixmerge1718
fixmerge1718:
  %t7212 = phi i64 [ %t7210, %fixfast1716 ], [ %t7211, %fixslow1717 ]
  %t7213 = icmp ne i64 %t7212, 1
  br i1 %t7213, label %then1719, label %else1720
then1719:
  %t7214 = or i64 %t7169, 8
  %t7215 = and i64 %t7214, 7
  %t7216 = icmp eq i64 %t7215, 0
  br i1 %t7216, label %fixfast1722, label %fixslow1723
fixfast1722:
  %t7217 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7169, i64 8)
  %t7218 = extractvalue {i64, i1} %t7217, 0
  %t7219 = extractvalue {i64, i1} %t7217, 1
  br i1 %t7219, label %fixslow1723, label %fixmerge1724
fixslow1723:
  %t7220 = call i64 @rt_add(i64 %t7169, i64 8)
  br label %fixmerge1724
fixmerge1724:
  %t7221 = phi i64 [ %t7218, %fixfast1722 ], [ %t7220, %fixslow1723 ]
  %t7222 = or i64 %t7221, %a1
  %t7223 = and i64 %t7222, 7
  %t7224 = icmp eq i64 %t7223, 0
  br i1 %t7224, label %fixfast1725, label %fixslow1726
fixfast1725:
  %t7225 = icmp slt i64 %t7221, %a1
  %t7226 = select i1 %t7225, i64 257, i64 1
  br label %fixmerge1727
fixslow1726:
  %t7227 = call i64 @rt_lt(i64 %t7221, i64 %a1)
  br label %fixmerge1727
fixmerge1727:
  %t7228 = phi i64 [ %t7226, %fixfast1725 ], [ %t7227, %fixslow1726 ]
  %t7229 = icmp ne i64 %t7228, 1
  br i1 %t7229, label %then1728, label %else1729
then1728:
  %t7230 = or i64 %t7169, 8
  %t7231 = and i64 %t7230, 7
  %t7232 = icmp eq i64 %t7231, 0
  br i1 %t7232, label %fixfast1731, label %fixslow1732
fixfast1731:
  %t7233 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7169, i64 8)
  %t7234 = extractvalue {i64, i1} %t7233, 0
  %t7235 = extractvalue {i64, i1} %t7233, 1
  br i1 %t7235, label %fixslow1732, label %fixmerge1733
fixslow1732:
  %t7236 = call i64 @rt_add(i64 %t7169, i64 8)
  br label %fixmerge1733
fixmerge1733:
  %t7237 = phi i64 [ %t7234, %fixfast1731 ], [ %t7236, %fixslow1732 ]
  %t7238 = call i64 @rt_string_ref(i64 %a0, i64 %t7237)
  %t7239 = call i64 @rt_char_to_integer(i64 %t7238)
  %t7240 = or i64 %t7239, 936
  %t7241 = and i64 %t7240, 7
  %t7242 = icmp eq i64 %t7241, 0
  br i1 %t7242, label %fixfast1734, label %fixslow1735
fixfast1734:
  %t7243 = icmp eq i64 %t7239, 936
  %t7244 = select i1 %t7243, i64 257, i64 1
  br label %fixmerge1736
fixslow1735:
  %t7245 = call i64 @rt_num_eq(i64 %t7239, i64 936)
  br label %fixmerge1736
fixmerge1736:
  %t7246 = phi i64 [ %t7244, %fixfast1734 ], [ %t7245, %fixslow1735 ]
  br label %merge1730
else1729:
  br label %merge1730
merge1730:
  %t7247 = phi i64 [ %t7246, %fixmerge1736 ], [ 1, %else1729 ]
  br label %merge1721
else1720:
  br label %merge1721
merge1721:
  %t7248 = phi i64 [ %t7247, %merge1730 ], [ 1, %else1720 ]
  %t7249 = icmp ne i64 %t7248, 1
  br i1 %t7249, label %then1737, label %else1738
then1737:
  %t7250 = call i64 @rt_make_string(ptr @.str.lit.472, i64 15)
  br label %merge1739
else1738:
  %t7251 = or i64 %t7196, 280
  %t7252 = and i64 %t7251, 7
  %t7253 = icmp eq i64 %t7252, 0
  br i1 %t7253, label %fixfast1740, label %fixslow1741
fixfast1740:
  %t7254 = icmp eq i64 %t7196, 280
  %t7255 = select i1 %t7254, i64 257, i64 1
  br label %fixmerge1742
fixslow1741:
  %t7256 = call i64 @rt_num_eq(i64 %t7196, i64 280)
  br label %fixmerge1742
fixmerge1742:
  %t7257 = phi i64 [ %t7255, %fixfast1740 ], [ %t7256, %fixslow1741 ]
  %t7258 = icmp ne i64 %t7257, 1
  br i1 %t7258, label %then1743, label %else1744
then1743:
  %t7259 = call i64 @rt_make_string(ptr @.str.lit.473, i64 9)
  br label %merge1745
else1744:
  %t7260 = call i64 @rt_make_string(ptr @.str.lit.474, i64 6)
  br label %merge1745
merge1745:
  %t7261 = phi i64 [ %t7259, %then1743 ], [ %t7260, %else1744 ]
  br label %merge1739
merge1739:
  %t7262 = phi i64 [ %t7250, %then1737 ], [ %t7261, %merge1745 ]
  br label %merge1715
merge1715:
  %t7263 = phi i64 [ %t7205, %then1713 ], [ %t7262, %merge1739 ]
  %t7264 = call i64 @rt_string_append(i64 %t7194, i64 %t7263)
  %t7265 = call i64 @rt_make_string(ptr @.str.lit.475, i64 16)
  %t7266 = call i64 @rt_cons(i64 %t7264, i64 %t7265)
  br label %merge1709
else1708:
  %t7267 = load i64, ptr @.sym.slot.477
  %t7268 = icmp eq i64 %t7267, 0
  br i1 %t7268, label %intern1746, label %interned1747
intern1746:
  %t7269 = call i64 @rt_intern(ptr @.str.sym.476)
  store i64 %t7269, ptr @.sym.slot.477
  br label %interned1747
interned1747:
  %t7270 = phi i64 [ %t7267, %else1708 ], [ %t7269, %intern1746 ]
  %t7271 = call i64 @rt_eq_p(i64 %t7166, i64 %t7270)
  %t7272 = icmp ne i64 %t7271, 1
  br i1 %t7272, label %then1748, label %else1749
then1748:
  %t7273 = call i64 @rt_make_string(ptr @.str.lit.478, i64 21)
  %t7274 = call i64 @rt_make_string(ptr @.str.lit.479, i64 16)
  %t7275 = call i64 @rt_cons(i64 %t7273, i64 %t7274)
  br label %merge1750
else1749:
  %t7276 = load i64, ptr @.sym.slot.481
  %t7277 = icmp eq i64 %t7276, 0
  br i1 %t7277, label %intern1751, label %interned1752
intern1751:
  %t7278 = call i64 @rt_intern(ptr @.str.sym.480)
  store i64 %t7278, ptr @.sym.slot.481
  br label %interned1752
interned1752:
  %t7279 = phi i64 [ %t7276, %else1749 ], [ %t7278, %intern1751 ]
  %t7280 = call i64 @rt_eq_p(i64 %t7166, i64 %t7279)
  %t7281 = icmp ne i64 %t7280, 1
  br i1 %t7281, label %then1753, label %else1754
then1753:
  %t7282 = call i64 @rt_make_string(ptr @.str.lit.482, i64 22)
  %t7283 = call i64 @rt_cons(i64 %t7282, i64 1)
  br label %merge1755
else1754:
  %t7284 = load i64, ptr @.sym.slot.484
  %t7285 = icmp eq i64 %t7284, 0
  br i1 %t7285, label %intern1756, label %interned1757
intern1756:
  %t7286 = call i64 @rt_intern(ptr @.str.sym.483)
  store i64 %t7286, ptr @.sym.slot.484
  br label %interned1757
interned1757:
  %t7287 = phi i64 [ %t7284, %else1754 ], [ %t7286, %intern1756 ]
  %t7288 = call i64 @rt_eq_p(i64 %t7166, i64 %t7287)
  %t7289 = icmp ne i64 %t7288, 1
  br i1 %t7289, label %then1758, label %else1759
then1758:
  %t7290 = call i64 @rt_make_string(ptr @.str.lit.485, i64 44)
  %t7291 = call i64 @rt_cons(i64 %t7290, i64 1)
  br label %merge1760
else1759:
  %t7292 = load i64, ptr @.sym.slot.487
  %t7293 = icmp eq i64 %t7292, 0
  br i1 %t7293, label %intern1761, label %interned1762
intern1761:
  %t7294 = call i64 @rt_intern(ptr @.str.sym.486)
  store i64 %t7294, ptr @.sym.slot.487
  br label %interned1762
interned1762:
  %t7295 = phi i64 [ %t7292, %else1759 ], [ %t7294, %intern1761 ]
  %t7296 = call i64 @rt_eq_p(i64 %t7166, i64 %t7295)
  %t7297 = icmp ne i64 %t7296, 1
  br i1 %t7297, label %then1763, label %else1764
then1763:
  %t7298 = call i64 @rt_make_string(ptr @.str.lit.488, i64 21)
  %t7299 = call i64 @rt_cons(i64 %t7298, i64 1)
  br label %merge1765
else1764:
  %t7300 = load i64, ptr @.sym.slot.490
  %t7301 = icmp eq i64 %t7300, 0
  br i1 %t7301, label %intern1766, label %interned1767
intern1766:
  %t7302 = call i64 @rt_intern(ptr @.str.sym.489)
  store i64 %t7302, ptr @.sym.slot.490
  br label %interned1767
interned1767:
  %t7303 = phi i64 [ %t7300, %else1764 ], [ %t7302, %intern1766 ]
  %t7304 = call i64 @rt_eq_p(i64 %t7166, i64 %t7303)
  %t7305 = icmp ne i64 %t7304, 1
  br i1 %t7305, label %then1768, label %else1769
then1768:
  %t7306 = call i64 @rt_make_string(ptr @.str.lit.491, i64 47)
  %t7307 = call i64 @rt_cons(i64 %t7306, i64 1)
  br label %merge1770
else1769:
  %t7308 = load i64, ptr @.sym.slot.493
  %t7309 = icmp eq i64 %t7308, 0
  br i1 %t7309, label %intern1771, label %interned1772
intern1771:
  %t7310 = call i64 @rt_intern(ptr @.str.sym.492)
  store i64 %t7310, ptr @.sym.slot.493
  br label %interned1772
interned1772:
  %t7311 = phi i64 [ %t7308, %else1769 ], [ %t7310, %intern1771 ]
  %t7312 = call i64 @rt_eq_p(i64 %t7166, i64 %t7311)
  %t7313 = icmp ne i64 %t7312, 1
  br i1 %t7313, label %then1773, label %else1774
then1773:
  %t7314 = call i64 @rt_make_string(ptr @.str.lit.494, i64 55)
  %t7315 = call i64 @rt_cons(i64 %t7314, i64 1)
  br label %merge1775
else1774:
  %t7316 = load i64, ptr @.sym.slot.496
  %t7317 = icmp eq i64 %t7316, 0
  br i1 %t7317, label %intern1776, label %interned1777
intern1776:
  %t7318 = call i64 @rt_intern(ptr @.str.sym.495)
  store i64 %t7318, ptr @.sym.slot.496
  br label %interned1777
interned1777:
  %t7319 = phi i64 [ %t7316, %else1774 ], [ %t7318, %intern1776 ]
  %t7320 = call i64 @rt_eq_p(i64 %t7166, i64 %t7319)
  %t7321 = icmp ne i64 %t7320, 1
  br i1 %t7321, label %then1778, label %else1779
then1778:
  %t7322 = call i64 @rt_make_string(ptr @.str.lit.497, i64 21)
  %t7323 = call i64 @rt_cons(i64 %t7322, i64 1)
  br label %merge1780
else1779:
  %t7324 = load i64, ptr @.sym.slot.499
  %t7325 = icmp eq i64 %t7324, 0
  br i1 %t7325, label %intern1781, label %interned1782
intern1781:
  %t7326 = call i64 @rt_intern(ptr @.str.sym.498)
  store i64 %t7326, ptr @.sym.slot.499
  br label %interned1782
interned1782:
  %t7327 = phi i64 [ %t7324, %else1779 ], [ %t7326, %intern1781 ]
  %t7328 = call i64 @rt_eq_p(i64 %t7166, i64 %t7327)
  %t7329 = icmp ne i64 %t7328, 1
  br i1 %t7329, label %then1783, label %else1784
then1783:
  %t7330 = call i64 @rt_make_string(ptr @.str.lit.500, i64 39)
  %t7331 = call i64 @rt_make_string(ptr @.str.lit.501, i64 10)
  %t7332 = call i64 @rt_cons(i64 %t7330, i64 %t7331)
  br label %merge1785
else1784:
  %t7333 = load i64, ptr @.sym.slot.503
  %t7334 = icmp eq i64 %t7333, 0
  br i1 %t7334, label %intern1786, label %interned1787
intern1786:
  %t7335 = call i64 @rt_intern(ptr @.str.sym.502)
  store i64 %t7335, ptr @.sym.slot.503
  br label %interned1787
interned1787:
  %t7336 = phi i64 [ %t7333, %else1784 ], [ %t7335, %intern1786 ]
  %t7337 = call i64 @rt_eq_p(i64 %t7166, i64 %t7336)
  %t7338 = icmp ne i64 %t7337, 1
  br i1 %t7338, label %then1788, label %else1789
then1788:
  %t7339 = call i64 @rt_make_string(ptr @.str.lit.504, i64 13)
  %t7340 = call i64 @rt_make_string(ptr @.str.lit.505, i64 10)
  %t7341 = call i64 @rt_cons(i64 %t7339, i64 %t7340)
  br label %merge1790
else1789:
  %t7342 = load i64, ptr @.sym.slot.507
  %t7343 = icmp eq i64 %t7342, 0
  br i1 %t7343, label %intern1791, label %interned1792
intern1791:
  %t7344 = call i64 @rt_intern(ptr @.str.sym.506)
  store i64 %t7344, ptr @.sym.slot.507
  br label %interned1792
interned1792:
  %t7345 = phi i64 [ %t7342, %else1789 ], [ %t7344, %intern1791 ]
  %t7346 = call i64 @rt_eq_p(i64 %t7166, i64 %t7345)
  %t7347 = icmp ne i64 %t7346, 1
  br i1 %t7347, label %then1793, label %else1794
then1793:
  %t7348 = call i64 @rt_make_string(ptr @.str.lit.508, i64 56)
  %t7349 = call i64 @rt_make_string(ptr @.str.lit.509, i64 38)
  %t7350 = call i64 @rt_string_append(i64 %t7348, i64 %t7349)
  %t7351 = call i64 @rt_cons(i64 %t7350, i64 1)
  br label %merge1795
else1794:
  %t7352 = call i64 @rt_make_string(ptr @.str.lit.510, i64 19)
  %t7353 = call i64 @rt_cons(i64 %t7352, i64 1)
  br label %merge1795
merge1795:
  %t7354 = phi i64 [ %t7351, %then1793 ], [ %t7353, %else1794 ]
  br label %merge1790
merge1790:
  %t7355 = phi i64 [ %t7341, %then1788 ], [ %t7354, %merge1795 ]
  br label %merge1785
merge1785:
  %t7356 = phi i64 [ %t7332, %then1783 ], [ %t7355, %merge1790 ]
  br label %merge1780
merge1780:
  %t7357 = phi i64 [ %t7323, %then1778 ], [ %t7356, %merge1785 ]
  br label %merge1775
merge1775:
  %t7358 = phi i64 [ %t7315, %then1773 ], [ %t7357, %merge1780 ]
  br label %merge1770
merge1770:
  %t7359 = phi i64 [ %t7307, %then1768 ], [ %t7358, %merge1775 ]
  br label %merge1765
merge1765:
  %t7360 = phi i64 [ %t7299, %then1763 ], [ %t7359, %merge1770 ]
  br label %merge1760
merge1760:
  %t7361 = phi i64 [ %t7291, %then1758 ], [ %t7360, %merge1765 ]
  br label %merge1755
merge1755:
  %t7362 = phi i64 [ %t7283, %then1753 ], [ %t7361, %merge1760 ]
  br label %merge1750
merge1750:
  %t7363 = phi i64 [ %t7275, %then1748 ], [ %t7362, %merge1755 ]
  br label %merge1709
merge1709:
  %t7364 = phi i64 [ %t7266, %merge1715 ], [ %t7363, %merge1750 ]
  br label %merge1704
merge1704:
  %t7365 = phi i64 [ %t7187, %then1702 ], [ %t7364, %merge1709 ]
  br label %merge1699
merge1699:
  %t7366 = phi i64 [ %t7178, %then1697 ], [ %t7365, %merge1704 ]
  %t7367 = call i64 @rt_car(i64 %t7366)
  %t7368 = call i64 @rt_cdr(i64 %t7366)
  %t7369 = icmp ne i64 %a3, 1
  br i1 %t7369, label %then1796, label %else1797
then1796:
  %t7370 = call ptr @rt_alloc_words(i64 5)
  %t7371 = ptrtoint ptr %t7370 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1263" to i64), ptr %t7370
  %t7372 = or i64 %t7371, 4
  %t7373 = getelementptr i64, ptr %t7370, i64 1
  store i64 %t7169, ptr %t7373
  %t7374 = getelementptr i64, ptr %t7370, i64 2
  store i64 %a3, ptr %t7374
  %t7375 = getelementptr i64, ptr %t7370, i64 3
  store i64 %a0, ptr %t7375
  %t7376 = getelementptr i64, ptr %t7370, i64 4
  store i64 %t7372, ptr %t7376
  %t7377 = call fastcc i64 @"scheme.base:code_1263"(i64 %t7372, i64 3, i64 0, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7378 = icmp ne i64 %t7368, 1
  br i1 %t7378, label %then1798, label %else1799
then1798:
  %t7379 = call i64 @rt_string_append(i64 %t7377, i64 %t7367)
  %t7380 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7380)
  %t7381 = and i64 %t7380, -8
  %t7382 = inttoptr i64 %t7381 to ptr
  %t7383 = load i64, ptr %t7382
  %t7384 = inttoptr i64 %t7383 to ptr
  %t7385 = musttail call fastcc i64 %t7384(i64 %t7380, i64 1, i64 %t7379, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7385
else1799:
  %t7386 = call i64 @rt_string_append(i64 %t7377, i64 %t7367)
  %t7387 = load i64, ptr @"emit.internal:rd-token-at"
  %t7388 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t7387, i64 3, i64 %a0, i64 %a1, i64 %t7169, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7389 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7389)
  %t7390 = and i64 %t7389, -8
  %t7391 = inttoptr i64 %t7390 to ptr
  %t7392 = load i64, ptr %t7391
  %t7393 = inttoptr i64 %t7392 to ptr
  %t7394 = musttail call fastcc i64 %t7393(i64 %t7389, i64 2, i64 %t7386, i64 %t7388, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7394
else1797:
  %t7395 = icmp ne i64 %t7368, 1
  br i1 %t7395, label %then1800, label %else1801
then1800:
  %t7396 = load i64, ptr @.sym.slot.201
  %t7397 = icmp eq i64 %t7396, 0
  br i1 %t7397, label %intern1802, label %interned1803
intern1802:
  %t7398 = call i64 @rt_intern(ptr @.str.sym.200)
  store i64 %t7398, ptr @.sym.slot.201
  br label %interned1803
interned1803:
  %t7399 = phi i64 [ %t7396, %then1800 ], [ %t7398, %intern1802 ]
  %t7400 = call i64 @rt_string_append(i64 %t7367, i64 %t7368)
  %t7401 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7401)
  %t7402 = and i64 %t7401, -8
  %t7403 = inttoptr i64 %t7402 to ptr
  %t7404 = load i64, ptr %t7403
  %t7405 = inttoptr i64 %t7404 to ptr
  %t7406 = musttail call fastcc i64 %t7405(i64 %t7401, i64 3, i64 %t7399, i64 %t7400, i64 %t7169, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7406
else1801:
  %t7407 = load i64, ptr @.sym.slot.201
  %t7408 = icmp eq i64 %t7407, 0
  br i1 %t7408, label %intern1804, label %interned1805
intern1804:
  %t7409 = call i64 @rt_intern(ptr @.str.sym.200)
  store i64 %t7409, ptr @.sym.slot.201
  br label %interned1805
interned1805:
  %t7410 = phi i64 [ %t7407, %else1801 ], [ %t7409, %intern1804 ]
  %t7411 = load i64, ptr @"emit.internal:rd-token-at"
  %t7412 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t7411, i64 3, i64 %a0, i64 %a1, i64 %t7169, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7413 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7413)
  %t7414 = and i64 %t7413, -8
  %t7415 = inttoptr i64 %t7414 to ptr
  %t7416 = load i64, ptr %t7415
  %t7417 = inttoptr i64 %t7416 to ptr
  %t7418 = musttail call fastcc i64 %t7417(i64 %t7413, i64 3, i64 %t7410, i64 %t7367, i64 %t7412, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7418
}

define fastcc i64 @"scheme.base:code:port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7422 = icmp eq i64 %argc, 1
  br i1 %t7422, label %argok1807, label %arityerr1806
arityerr1806:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.512)
  unreachable
argok1807:
  %t7423 = load i64, ptr @"emit.internal:%port-rtd"
  %t7424 = call fastcc i64 @"emit.internal:code:%port-rtd"(i64 %t7423, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7425 = call i64 @rt_record_of_type_p(i64 %a0, i64 %t7424)
  ret i64 %t7425
}

define fastcc i64 @"scheme.base:code:input-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7429 = icmp eq i64 %argc, 1
  br i1 %t7429, label %argok1809, label %arityerr1808
arityerr1808:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.514)
  unreachable
argok1809:
  %t7430 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t7430)
  %t7431 = and i64 %t7430, -8
  %t7432 = inttoptr i64 %t7431 to ptr
  %t7433 = load i64, ptr %t7432
  %t7434 = inttoptr i64 %t7433 to ptr
  %t7435 = call fastcc i64%t7434(i64 %t7430, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7436 = icmp ne i64 %t7435, 1
  br i1 %t7436, label %then1810, label %else1811
then1810:
  %t7437 = call i64 @rt_record_ref(i64 %a0, i64 8)
  ret i64 %t7437
else1811:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:output-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7441 = icmp eq i64 %argc, 1
  br i1 %t7441, label %argok1813, label %arityerr1812
arityerr1812:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.516)
  unreachable
argok1813:
  %t7442 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t7442)
  %t7443 = and i64 %t7442, -8
  %t7444 = inttoptr i64 %t7443 to ptr
  %t7445 = load i64, ptr %t7444
  %t7446 = inttoptr i64 %t7445 to ptr
  %t7447 = call fastcc i64%t7446(i64 %t7442, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7448 = icmp ne i64 %t7447, 1
  br i1 %t7448, label %then1814, label %else1815
then1814:
  %t7449 = call i64 @rt_record_ref(i64 %a0, i64 8)
  %t7450 = call i64 @rt_not(i64 %t7449)
  ret i64 %t7450
else1815:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:textual-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7454 = icmp eq i64 %argc, 1
  br i1 %t7454, label %argok1817, label %arityerr1816
arityerr1816:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.518)
  unreachable
argok1817:
  %t7455 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t7455)
  %t7456 = and i64 %t7455, -8
  %t7457 = inttoptr i64 %t7456 to ptr
  %t7458 = load i64, ptr %t7457
  %t7459 = inttoptr i64 %t7458 to ptr
  %t7460 = call fastcc i64%t7459(i64 %t7455, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7461 = icmp ne i64 %t7460, 1
  br i1 %t7461, label %then1818, label %else1819
then1818:
  %t7462 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t7463 = call i64 @rt_not(i64 %t7462)
  ret i64 %t7463
else1819:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:binary-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7467 = icmp eq i64 %argc, 1
  br i1 %t7467, label %argok1821, label %arityerr1820
arityerr1820:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.520)
  unreachable
argok1821:
  %t7468 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t7468)
  %t7469 = and i64 %t7468, -8
  %t7470 = inttoptr i64 %t7469 to ptr
  %t7471 = load i64, ptr %t7470
  %t7472 = inttoptr i64 %t7471 to ptr
  %t7473 = call fastcc i64%t7472(i64 %t7468, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7474 = icmp ne i64 %t7473, 1
  br i1 %t7474, label %then1822, label %else1823
then1822:
  %t7475 = call i64 @rt_record_ref(i64 %a0, i64 56)
  ret i64 %t7475
else1823:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:input-port-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7479 = icmp eq i64 %argc, 1
  br i1 %t7479, label %argok1825, label %arityerr1824
arityerr1824:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.522)
  unreachable
argok1825:
  %t7480 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t7480)
  %t7481 = and i64 %t7480, -8
  %t7482 = inttoptr i64 %t7481 to ptr
  %t7483 = load i64, ptr %t7482
  %t7484 = inttoptr i64 %t7483 to ptr
  %t7485 = call fastcc i64%t7484(i64 %t7480, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7486 = icmp ne i64 %t7485, 1
  br i1 %t7486, label %then1826, label %else1827
then1826:
  %t7487 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t7488 = call i64 @rt_not(i64 %t7487)
  ret i64 %t7488
else1827:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:output-port-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7492 = icmp eq i64 %argc, 1
  br i1 %t7492, label %argok1829, label %arityerr1828
arityerr1828:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.524)
  unreachable
argok1829:
  %t7493 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t7493)
  %t7494 = and i64 %t7493, -8
  %t7495 = inttoptr i64 %t7494 to ptr
  %t7496 = load i64, ptr %t7495
  %t7497 = inttoptr i64 %t7496 to ptr
  %t7498 = call fastcc i64%t7497(i64 %t7493, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7499 = icmp ne i64 %t7498, 1
  br i1 %t7499, label %then1830, label %else1831
then1830:
  %t7500 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t7501 = call i64 @rt_not(i64 %t7500)
  ret i64 %t7501
else1831:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:%check-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7505 = icmp eq i64 %argc, 2
  br i1 %t7505, label %argok1833, label %arityerr1832
arityerr1832:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.526)
  unreachable
argok1833:
  %t7506 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t7506)
  %t7507 = and i64 %t7506, -8
  %t7508 = inttoptr i64 %t7507 to ptr
  %t7509 = load i64, ptr %t7508
  %t7510 = inttoptr i64 %t7509 to ptr
  %t7511 = call fastcc i64%t7510(i64 %t7506, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7512 = call i64 @rt_not(i64 %t7511)
  %t7513 = icmp ne i64 %t7512, 1
  br i1 %t7513, label %then1834, label %else1835
then1834:
  %t7514 = call i64 @rt_make_string(ptr @.str.lit.527, i64 17)
  %t7515 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7515)
  %t7516 = and i64 %t7515, -8
  %t7517 = inttoptr i64 %t7516 to ptr
  %t7518 = load i64, ptr %t7517
  %t7519 = inttoptr i64 %t7518 to ptr
  %t7520 = musttail call fastcc i64 %t7519(i64 %t7515, i64 3, i64 %a1, i64 %t7514, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7520
else1835:
  %t7521 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t7522 = icmp ne i64 %t7521, 1
  br i1 %t7522, label %then1836, label %else1837
then1836:
  %t7523 = call i64 @rt_make_string(ptr @.str.lit.528, i64 14)
  %t7524 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7524)
  %t7525 = and i64 %t7524, -8
  %t7526 = inttoptr i64 %t7525 to ptr
  %t7527 = load i64, ptr %t7526
  %t7528 = inttoptr i64 %t7527 to ptr
  %t7529 = musttail call fastcc i64 %t7528(i64 %t7524, i64 3, i64 %a1, i64 %t7523, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7529
else1837:
  %t7530 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t7531 = icmp ne i64 %t7530, 1
  br i1 %t7531, label %then1838, label %else1839
then1838:
  %t7532 = call i64 @rt_make_string(ptr @.str.lit.529, i64 44)
  %t7533 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7533)
  %t7534 = and i64 %t7533, -8
  %t7535 = inttoptr i64 %t7534 to ptr
  %t7536 = load i64, ptr %t7535
  %t7537 = inttoptr i64 %t7536 to ptr
  %t7538 = musttail call fastcc i64 %t7537(i64 %t7533, i64 3, i64 %a1, i64 %t7532, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7538
else1839:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:%input-port-arg"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7542 = icmp eq i64 %argc, 2
  br i1 %t7542, label %argok1841, label %arityerr1840
arityerr1840:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.531)
  unreachable
argok1841:
  %t7543 = call i64 @rt_null_p(i64 %a0)
  %t7544 = icmp ne i64 %t7543, 1
  br i1 %t7544, label %then1842, label %else1843
then1842:
  %t7545 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t7545)
  %t7546 = and i64 %t7545, -8
  %t7547 = inttoptr i64 %t7546 to ptr
  %t7548 = load i64, ptr %t7547
  %t7549 = inttoptr i64 %t7548 to ptr
  %t7550 = call fastcc i64%t7549(i64 %t7545, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7551 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t7551)
  %t7552 = and i64 %t7551, -8
  %t7553 = inttoptr i64 %t7552 to ptr
  %t7554 = load i64, ptr %t7553
  %t7555 = inttoptr i64 %t7554 to ptr
  %t7556 = musttail call fastcc i64 %t7555(i64 %t7551, i64 2, i64 %t7550, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7556
else1843:
  %t7557 = call i64 @rt_cdr(i64 %a0)
  %t7558 = call i64 @rt_null_p(i64 %t7557)
  %t7559 = icmp ne i64 %t7558, 1
  br i1 %t7559, label %then1844, label %else1845
then1844:
  %t7560 = call i64 @rt_car(i64 %a0)
  %t7561 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t7561)
  %t7562 = and i64 %t7561, -8
  %t7563 = inttoptr i64 %t7562 to ptr
  %t7564 = load i64, ptr %t7563
  %t7565 = inttoptr i64 %t7564 to ptr
  %t7566 = musttail call fastcc i64 %t7565(i64 %t7561, i64 2, i64 %t7560, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7566
else1845:
  %t7567 = call i64 @rt_make_string(ptr @.str.lit.532, i64 18)
  %t7568 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7568)
  %t7569 = and i64 %t7568, -8
  %t7570 = inttoptr i64 %t7569 to ptr
  %t7571 = load i64, ptr %t7570
  %t7572 = inttoptr i64 %t7571 to ptr
  %t7573 = musttail call fastcc i64 %t7572(i64 %t7568, i64 3, i64 %a1, i64 %t7567, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7573
}

define fastcc i64 @"scheme.base:code:%check-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7577 = icmp eq i64 %argc, 2
  br i1 %t7577, label %argok1847, label %arityerr1846
arityerr1846:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.534)
  unreachable
argok1847:
  %t7578 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t7578)
  %t7579 = and i64 %t7578, -8
  %t7580 = inttoptr i64 %t7579 to ptr
  %t7581 = load i64, ptr %t7580
  %t7582 = inttoptr i64 %t7581 to ptr
  %t7583 = call fastcc i64%t7582(i64 %t7578, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7584 = call i64 @rt_not(i64 %t7583)
  %t7585 = icmp ne i64 %t7584, 1
  br i1 %t7585, label %then1848, label %else1849
then1848:
  %t7586 = call i64 @rt_make_string(ptr @.str.lit.535, i64 18)
  %t7587 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7587)
  %t7588 = and i64 %t7587, -8
  %t7589 = inttoptr i64 %t7588 to ptr
  %t7590 = load i64, ptr %t7589
  %t7591 = inttoptr i64 %t7590 to ptr
  %t7592 = musttail call fastcc i64 %t7591(i64 %t7587, i64 3, i64 %a1, i64 %t7586, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7592
else1849:
  %t7593 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t7594 = icmp ne i64 %t7593, 1
  br i1 %t7594, label %then1850, label %else1851
then1850:
  %t7595 = call i64 @rt_make_string(ptr @.str.lit.536, i64 14)
  %t7596 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7596)
  %t7597 = and i64 %t7596, -8
  %t7598 = inttoptr i64 %t7597 to ptr
  %t7599 = load i64, ptr %t7598
  %t7600 = inttoptr i64 %t7599 to ptr
  %t7601 = musttail call fastcc i64 %t7600(i64 %t7596, i64 3, i64 %a1, i64 %t7595, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7601
else1851:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:open-input-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7605 = icmp eq i64 %argc, 1
  br i1 %t7605, label %argok1853, label %arityerr1852
arityerr1852:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.538)
  unreachable
argok1853:
  %t7606 = load i64, ptr @"emit.internal:%make-port"
  %t7607 = musttail call fastcc i64 @"emit.internal:code:%make-port"(i64 %t7606, i64 6, i64 1, i64 257, i64 %a0, i64 0, i64 257, i64 1, i64 0, i64 0, ptr null)
  ret i64 %t7607
}

define fastcc i64 @"scheme.base:code:%port-at-eof?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7611 = icmp eq i64 %argc, 1
  br i1 %t7611, label %argok1855, label %arityerr1854
arityerr1854:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.540)
  unreachable
argok1855:
  %t7612 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t7613 = load i64, ptr @"emit.internal:%port-buf"
  %t7614 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7613, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7615 = call i64 @rt_string_length(i64 %t7614)
  %t7616 = or i64 %t7615, %t7612
  %t7617 = and i64 %t7616, 7
  %t7618 = icmp eq i64 %t7617, 0
  br i1 %t7618, label %fixfast1856, label %fixslow1857
fixfast1856:
  %t7619 = icmp slt i64 %t7615, %t7612
  %t7620 = select i1 %t7619, i64 257, i64 1
  br label %fixmerge1858
fixslow1857:
  %t7621 = call i64 @rt_lt(i64 %t7615, i64 %t7612)
  br label %fixmerge1858
fixmerge1858:
  %t7622 = phi i64 [ %t7620, %fixfast1856 ], [ %t7621, %fixslow1857 ]
  %t7623 = icmp ne i64 %t7622, 1
  br i1 %t7623, label %then1859, label %else1860
then1859:
  ret i64 257
else1860:
  %t7624 = or i64 %t7612, %t7615
  %t7625 = and i64 %t7624, 7
  %t7626 = icmp eq i64 %t7625, 0
  br i1 %t7626, label %fixfast1861, label %fixslow1862
fixfast1861:
  %t7627 = icmp eq i64 %t7612, %t7615
  %t7628 = select i1 %t7627, i64 257, i64 1
  br label %fixmerge1863
fixslow1862:
  %t7629 = call i64 @rt_num_eq(i64 %t7612, i64 %t7615)
  br label %fixmerge1863
fixmerge1863:
  %t7630 = phi i64 [ %t7628, %fixfast1861 ], [ %t7629, %fixslow1862 ]
  ret i64 %t7630
}

define fastcc i64 @"scheme.base:code:read-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t7634 = icmp sge i64 %argc, 0
  br i1 %t7634, label %argok1865, label %arityerr1864
arityerr1864:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.542)
  unreachable
argok1865:
  %t7635 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t7635
  %t7636 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t7636
  %t7637 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t7637
  %t7638 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t7638
  %t7639 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t7639
  %t7640 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t7640
  %t7641 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t7641
  %t7642 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t7642
  %t7643 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t7644 = load i64, ptr @.sym.slot.544
  %t7645 = icmp eq i64 %t7644, 0
  br i1 %t7645, label %intern1866, label %interned1867
intern1866:
  %t7646 = call i64 @rt_intern(ptr @.str.sym.543)
  store i64 %t7646, ptr @.sym.slot.544
  br label %interned1867
interned1867:
  %t7647 = phi i64 [ %t7644, %argok1865 ], [ %t7646, %intern1866 ]
  %t7648 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t7648)
  %t7649 = and i64 %t7648, -8
  %t7650 = inttoptr i64 %t7649 to ptr
  %t7651 = load i64, ptr %t7650
  %t7652 = inttoptr i64 %t7651 to ptr
  %t7653 = call fastcc i64%t7652(i64 %t7648, i64 2, i64 %t7643, i64 %t7647, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7654 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7654)
  %t7655 = and i64 %t7654, -8
  %t7656 = inttoptr i64 %t7655 to ptr
  %t7657 = load i64, ptr %t7656
  %t7658 = inttoptr i64 %t7657 to ptr
  %t7659 = call fastcc i64%t7658(i64 %t7654, i64 1, i64 %t7653, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7660 = icmp ne i64 %t7659, 1
  br i1 %t7660, label %then1868, label %else1869
then1868:
  %t7661 = call i64 @rt_eof_object()
  ret i64 %t7661
else1869:
  %t7662 = call i64 @rt_record_ref(i64 %t7653, i64 24)
  %t7663 = or i64 %t7662, 8
  %t7664 = and i64 %t7663, 7
  %t7665 = icmp eq i64 %t7664, 0
  br i1 %t7665, label %fixfast1870, label %fixslow1871
fixfast1870:
  %t7666 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7662, i64 8)
  %t7667 = extractvalue {i64, i1} %t7666, 0
  %t7668 = extractvalue {i64, i1} %t7666, 1
  br i1 %t7668, label %fixslow1871, label %fixmerge1872
fixslow1871:
  %t7669 = call i64 @rt_add(i64 %t7662, i64 8)
  br label %fixmerge1872
fixmerge1872:
  %t7670 = phi i64 [ %t7667, %fixfast1870 ], [ %t7669, %fixslow1871 ]
  %t7671 = call i64 @rt_record_set(i64 %t7653, i64 24, i64 %t7670)
  %t7672 = load i64, ptr @"emit.internal:%port-buf"
  %t7673 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7672, i64 1, i64 %t7653, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7674 = call i64 @rt_string_ref(i64 %t7673, i64 %t7662)
  ret i64 %t7674
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7675 = load i64, ptr @.sym.slot.544
  %t7676 = icmp eq i64 %t7675, 0
  br i1 %t7676, label %intern1873, label %interned1874
intern1873:
  %t7677 = call i64 @rt_intern(ptr @.str.sym.543)
  store i64 %t7677, ptr @.sym.slot.544
  br label %interned1874
interned1874:
  %t7678 = phi i64 [ %t7675, %entry ], [ %t7677, %intern1873 ]
  %t7679 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t7679)
  %t7680 = and i64 %t7679, -8
  %t7681 = inttoptr i64 %t7680 to ptr
  %t7682 = load i64, ptr %t7681
  %t7683 = inttoptr i64 %t7682 to ptr
  %t7684 = call fastcc i64%t7683(i64 %t7679, i64 2, i64 2, i64 %t7678, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7685 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7685)
  %t7686 = and i64 %t7685, -8
  %t7687 = inttoptr i64 %t7686 to ptr
  %t7688 = load i64, ptr %t7687
  %t7689 = inttoptr i64 %t7688 to ptr
  %t7690 = call fastcc i64%t7689(i64 %t7685, i64 1, i64 %t7684, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7691 = icmp ne i64 %t7690, 1
  br i1 %t7691, label %then1875, label %else1876
then1875:
  %t7692 = call i64 @rt_eof_object()
  ret i64 %t7692
else1876:
  %t7693 = call i64 @rt_record_ref(i64 %t7684, i64 24)
  %t7694 = or i64 %t7693, 8
  %t7695 = and i64 %t7694, 7
  %t7696 = icmp eq i64 %t7695, 0
  br i1 %t7696, label %fixfast1877, label %fixslow1878
fixfast1877:
  %t7697 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7693, i64 8)
  %t7698 = extractvalue {i64, i1} %t7697, 0
  %t7699 = extractvalue {i64, i1} %t7697, 1
  br i1 %t7699, label %fixslow1878, label %fixmerge1879
fixslow1878:
  %t7700 = call i64 @rt_add(i64 %t7693, i64 8)
  br label %fixmerge1879
fixmerge1879:
  %t7701 = phi i64 [ %t7698, %fixfast1877 ], [ %t7700, %fixslow1878 ]
  %t7702 = call i64 @rt_record_set(i64 %t7684, i64 24, i64 %t7701)
  %t7703 = load i64, ptr @"emit.internal:%port-buf"
  %t7704 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7703, i64 1, i64 %t7684, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7705 = call i64 @rt_string_ref(i64 %t7704, i64 %t7693)
  ret i64 %t7705
}

define fastcc i64 @"scheme.base:code:peek-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t7709 = icmp sge i64 %argc, 0
  br i1 %t7709, label %argok1881, label %arityerr1880
arityerr1880:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.546)
  unreachable
argok1881:
  %t7710 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t7710
  %t7711 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t7711
  %t7712 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t7712
  %t7713 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t7713
  %t7714 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t7714
  %t7715 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t7715
  %t7716 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t7716
  %t7717 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t7717
  %t7718 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t7719 = load i64, ptr @.sym.slot.548
  %t7720 = icmp eq i64 %t7719, 0
  br i1 %t7720, label %intern1882, label %interned1883
intern1882:
  %t7721 = call i64 @rt_intern(ptr @.str.sym.547)
  store i64 %t7721, ptr @.sym.slot.548
  br label %interned1883
interned1883:
  %t7722 = phi i64 [ %t7719, %argok1881 ], [ %t7721, %intern1882 ]
  %t7723 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t7723)
  %t7724 = and i64 %t7723, -8
  %t7725 = inttoptr i64 %t7724 to ptr
  %t7726 = load i64, ptr %t7725
  %t7727 = inttoptr i64 %t7726 to ptr
  %t7728 = call fastcc i64%t7727(i64 %t7723, i64 2, i64 %t7718, i64 %t7722, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7729 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7729)
  %t7730 = and i64 %t7729, -8
  %t7731 = inttoptr i64 %t7730 to ptr
  %t7732 = load i64, ptr %t7731
  %t7733 = inttoptr i64 %t7732 to ptr
  %t7734 = call fastcc i64%t7733(i64 %t7729, i64 1, i64 %t7728, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7735 = icmp ne i64 %t7734, 1
  br i1 %t7735, label %then1884, label %else1885
then1884:
  %t7736 = call i64 @rt_eof_object()
  ret i64 %t7736
else1885:
  %t7737 = load i64, ptr @"emit.internal:%port-buf"
  %t7738 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7737, i64 1, i64 %t7728, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7739 = call i64 @rt_record_ref(i64 %t7728, i64 24)
  %t7740 = call i64 @rt_string_ref(i64 %t7738, i64 %t7739)
  ret i64 %t7740
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cpeek-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7741 = load i64, ptr @.sym.slot.548
  %t7742 = icmp eq i64 %t7741, 0
  br i1 %t7742, label %intern1886, label %interned1887
intern1886:
  %t7743 = call i64 @rt_intern(ptr @.str.sym.547)
  store i64 %t7743, ptr @.sym.slot.548
  br label %interned1887
interned1887:
  %t7744 = phi i64 [ %t7741, %entry ], [ %t7743, %intern1886 ]
  %t7745 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t7745)
  %t7746 = and i64 %t7745, -8
  %t7747 = inttoptr i64 %t7746 to ptr
  %t7748 = load i64, ptr %t7747
  %t7749 = inttoptr i64 %t7748 to ptr
  %t7750 = call fastcc i64%t7749(i64 %t7745, i64 2, i64 2, i64 %t7744, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7751 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7751)
  %t7752 = and i64 %t7751, -8
  %t7753 = inttoptr i64 %t7752 to ptr
  %t7754 = load i64, ptr %t7753
  %t7755 = inttoptr i64 %t7754 to ptr
  %t7756 = call fastcc i64%t7755(i64 %t7751, i64 1, i64 %t7750, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7757 = icmp ne i64 %t7756, 1
  br i1 %t7757, label %then1888, label %else1889
then1888:
  %t7758 = call i64 @rt_eof_object()
  ret i64 %t7758
else1889:
  %t7759 = load i64, ptr @"emit.internal:%port-buf"
  %t7760 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7759, i64 1, i64 %t7750, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7761 = call i64 @rt_record_ref(i64 %t7750, i64 24)
  %t7762 = call i64 @rt_string_ref(i64 %t7760, i64 %t7761)
  ret i64 %t7762
}

define fastcc i64 @"scheme.base:code_1312"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7766 = icmp eq i64 %argc, 1
  br i1 %t7766, label %argok1891, label %arityerr1890
arityerr1890:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.550)
  unreachable
argok1891:
  %t7767 = and i64 %self, -8
  %t7768 = inttoptr i64 %t7767 to ptr
  %t7769 = getelementptr i64, ptr %t7768, i64 1
  %t7770 = load i64, ptr %t7769
  %t7771 = or i64 %t7770, %a0
  %t7772 = and i64 %t7771, 7
  %t7773 = icmp eq i64 %t7772, 0
  br i1 %t7773, label %fixfast1892, label %fixslow1893
fixfast1892:
  %t7774 = icmp slt i64 %t7770, %a0
  %t7775 = select i1 %t7774, i64 257, i64 1
  br label %fixmerge1894
fixslow1893:
  %t7776 = call i64 @rt_lt(i64 %t7770, i64 %a0)
  br label %fixmerge1894
fixmerge1894:
  %t7777 = phi i64 [ %t7775, %fixfast1892 ], [ %t7776, %fixslow1893 ]
  %t7778 = icmp ne i64 %t7777, 1
  br i1 %t7778, label %then1895, label %else1896
then1895:
  br label %merge1897
else1896:
  %t7779 = or i64 %a0, %t7770
  %t7780 = and i64 %t7779, 7
  %t7781 = icmp eq i64 %t7780, 0
  br i1 %t7781, label %fixfast1898, label %fixslow1899
fixfast1898:
  %t7782 = icmp eq i64 %a0, %t7770
  %t7783 = select i1 %t7782, i64 257, i64 1
  br label %fixmerge1900
fixslow1899:
  %t7784 = call i64 @rt_num_eq(i64 %a0, i64 %t7770)
  br label %fixmerge1900
fixmerge1900:
  %t7785 = phi i64 [ %t7783, %fixfast1898 ], [ %t7784, %fixslow1899 ]
  br label %merge1897
merge1897:
  %t7786 = phi i64 [ 257, %then1895 ], [ %t7785, %fixmerge1900 ]
  %t7787 = icmp ne i64 %t7786, 1
  br i1 %t7787, label %then1901, label %else1902
then1901:
  %t7788 = and i64 %self, -8
  %t7789 = inttoptr i64 %t7788 to ptr
  %t7790 = getelementptr i64, ptr %t7789, i64 2
  %t7791 = load i64, ptr %t7790
  %t7792 = call i64 @rt_record_ref(i64 %t7791, i64 24)
  %t7793 = and i64 %self, -8
  %t7794 = inttoptr i64 %t7793 to ptr
  %t7795 = getelementptr i64, ptr %t7794, i64 2
  %t7796 = load i64, ptr %t7795
  %t7797 = and i64 %self, -8
  %t7798 = inttoptr i64 %t7797 to ptr
  %t7799 = getelementptr i64, ptr %t7798, i64 1
  %t7800 = load i64, ptr %t7799
  %t7801 = call i64 @rt_record_set(i64 %t7796, i64 24, i64 %t7800)
  %t7802 = and i64 %self, -8
  %t7803 = inttoptr i64 %t7802 to ptr
  %t7804 = getelementptr i64, ptr %t7803, i64 3
  %t7805 = load i64, ptr %t7804
  %t7806 = and i64 %self, -8
  %t7807 = inttoptr i64 %t7806 to ptr
  %t7808 = getelementptr i64, ptr %t7807, i64 1
  %t7809 = load i64, ptr %t7808
  %t7810 = call i64 @rt_substring(i64 %t7805, i64 %t7792, i64 %t7809)
  ret i64 %t7810
else1902:
  %t7811 = and i64 %self, -8
  %t7812 = inttoptr i64 %t7811 to ptr
  %t7813 = getelementptr i64, ptr %t7812, i64 3
  %t7814 = load i64, ptr %t7813
  %t7815 = call i64 @rt_string_ref(i64 %t7814, i64 %a0)
  %t7816 = load i64, ptr @"scheme.base:char=?"
  call void @rt_check_callable(i64 %t7816)
  %t7817 = and i64 %t7816, -8
  %t7818 = inttoptr i64 %t7817 to ptr
  %t7819 = load i64, ptr %t7818
  %t7820 = inttoptr i64 %t7819 to ptr
  %t7821 = call fastcc i64%t7820(i64 %t7816, i64 2, i64 %t7815, i64 2569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7822 = icmp ne i64 %t7821, 1
  br i1 %t7822, label %then1903, label %else1904
then1903:
  %t7823 = and i64 %self, -8
  %t7824 = inttoptr i64 %t7823 to ptr
  %t7825 = getelementptr i64, ptr %t7824, i64 2
  %t7826 = load i64, ptr %t7825
  %t7827 = call i64 @rt_record_ref(i64 %t7826, i64 24)
  %t7828 = and i64 %self, -8
  %t7829 = inttoptr i64 %t7828 to ptr
  %t7830 = getelementptr i64, ptr %t7829, i64 2
  %t7831 = load i64, ptr %t7830
  %t7832 = or i64 %a0, 8
  %t7833 = and i64 %t7832, 7
  %t7834 = icmp eq i64 %t7833, 0
  br i1 %t7834, label %fixfast1905, label %fixslow1906
fixfast1905:
  %t7835 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7836 = extractvalue {i64, i1} %t7835, 0
  %t7837 = extractvalue {i64, i1} %t7835, 1
  br i1 %t7837, label %fixslow1906, label %fixmerge1907
fixslow1906:
  %t7838 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1907
fixmerge1907:
  %t7839 = phi i64 [ %t7836, %fixfast1905 ], [ %t7838, %fixslow1906 ]
  %t7840 = call i64 @rt_record_set(i64 %t7831, i64 24, i64 %t7839)
  %t7841 = and i64 %self, -8
  %t7842 = inttoptr i64 %t7841 to ptr
  %t7843 = getelementptr i64, ptr %t7842, i64 3
  %t7844 = load i64, ptr %t7843
  %t7845 = call i64 @rt_substring(i64 %t7844, i64 %t7827, i64 %a0)
  ret i64 %t7845
else1904:
  %t7846 = or i64 %a0, 8
  %t7847 = and i64 %t7846, 7
  %t7848 = icmp eq i64 %t7847, 0
  br i1 %t7848, label %fixfast1908, label %fixslow1909
fixfast1908:
  %t7849 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7850 = extractvalue {i64, i1} %t7849, 0
  %t7851 = extractvalue {i64, i1} %t7849, 1
  br i1 %t7851, label %fixslow1909, label %fixmerge1910
fixslow1909:
  %t7852 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1910
fixmerge1910:
  %t7853 = phi i64 [ %t7850, %fixfast1908 ], [ %t7852, %fixslow1909 ]
  %t7854 = musttail call fastcc i64 @"scheme.base:code_1312"(i64 %self, i64 1, i64 %t7853, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7854
}

define fastcc i64 @"scheme.base:code:read-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t7855 = icmp sge i64 %argc, 0
  br i1 %t7855, label %argok1912, label %arityerr1911
arityerr1911:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.552)
  unreachable
argok1912:
  %t7856 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t7856
  %t7857 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t7857
  %t7858 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t7858
  %t7859 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t7859
  %t7860 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t7860
  %t7861 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t7861
  %t7862 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t7862
  %t7863 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t7863
  %t7864 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t7865 = load i64, ptr @.sym.slot.554
  %t7866 = icmp eq i64 %t7865, 0
  br i1 %t7866, label %intern1913, label %interned1914
intern1913:
  %t7867 = call i64 @rt_intern(ptr @.str.sym.553)
  store i64 %t7867, ptr @.sym.slot.554
  br label %interned1914
interned1914:
  %t7868 = phi i64 [ %t7865, %argok1912 ], [ %t7867, %intern1913 ]
  %t7869 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t7869)
  %t7870 = and i64 %t7869, -8
  %t7871 = inttoptr i64 %t7870 to ptr
  %t7872 = load i64, ptr %t7871
  %t7873 = inttoptr i64 %t7872 to ptr
  %t7874 = call fastcc i64%t7873(i64 %t7869, i64 2, i64 %t7864, i64 %t7868, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7875 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7875)
  %t7876 = and i64 %t7875, -8
  %t7877 = inttoptr i64 %t7876 to ptr
  %t7878 = load i64, ptr %t7877
  %t7879 = inttoptr i64 %t7878 to ptr
  %t7880 = call fastcc i64%t7879(i64 %t7875, i64 1, i64 %t7874, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7881 = icmp ne i64 %t7880, 1
  br i1 %t7881, label %then1915, label %else1916
then1915:
  %t7882 = call i64 @rt_eof_object()
  ret i64 %t7882
else1916:
  %t7883 = load i64, ptr @"emit.internal:%port-buf"
  %t7884 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7883, i64 1, i64 %t7874, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7885 = call i64 @rt_string_length(i64 %t7884)
  %t7886 = call ptr @rt_alloc_words(i64 5)
  %t7887 = ptrtoint ptr %t7886 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1312" to i64), ptr %t7886
  %t7888 = or i64 %t7887, 4
  %t7889 = getelementptr i64, ptr %t7886, i64 1
  store i64 %t7885, ptr %t7889
  %t7890 = getelementptr i64, ptr %t7886, i64 2
  store i64 %t7874, ptr %t7890
  %t7891 = getelementptr i64, ptr %t7886, i64 3
  store i64 %t7884, ptr %t7891
  %t7892 = getelementptr i64, ptr %t7886, i64 4
  store i64 %t7888, ptr %t7892
  %t7893 = call i64 @rt_record_ref(i64 %t7874, i64 24)
  %t7894 = musttail call fastcc i64 @"scheme.base:code_1312"(i64 %t7888, i64 1, i64 %t7893, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7894
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7895 = load i64, ptr @.sym.slot.554
  %t7896 = icmp eq i64 %t7895, 0
  br i1 %t7896, label %intern1917, label %interned1918
intern1917:
  %t7897 = call i64 @rt_intern(ptr @.str.sym.553)
  store i64 %t7897, ptr @.sym.slot.554
  br label %interned1918
interned1918:
  %t7898 = phi i64 [ %t7895, %entry ], [ %t7897, %intern1917 ]
  %t7899 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t7899)
  %t7900 = and i64 %t7899, -8
  %t7901 = inttoptr i64 %t7900 to ptr
  %t7902 = load i64, ptr %t7901
  %t7903 = inttoptr i64 %t7902 to ptr
  %t7904 = call fastcc i64%t7903(i64 %t7899, i64 2, i64 2, i64 %t7898, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7905 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7905)
  %t7906 = and i64 %t7905, -8
  %t7907 = inttoptr i64 %t7906 to ptr
  %t7908 = load i64, ptr %t7907
  %t7909 = inttoptr i64 %t7908 to ptr
  %t7910 = call fastcc i64%t7909(i64 %t7905, i64 1, i64 %t7904, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7911 = icmp ne i64 %t7910, 1
  br i1 %t7911, label %then1919, label %else1920
then1919:
  %t7912 = call i64 @rt_eof_object()
  ret i64 %t7912
else1920:
  %t7913 = load i64, ptr @"emit.internal:%port-buf"
  %t7914 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7913, i64 1, i64 %t7904, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7915 = call i64 @rt_string_length(i64 %t7914)
  %t7916 = call ptr @rt_alloc_words(i64 5)
  %t7917 = ptrtoint ptr %t7916 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1312" to i64), ptr %t7916
  %t7918 = or i64 %t7917, 4
  %t7919 = getelementptr i64, ptr %t7916, i64 1
  store i64 %t7915, ptr %t7919
  %t7920 = getelementptr i64, ptr %t7916, i64 2
  store i64 %t7904, ptr %t7920
  %t7921 = getelementptr i64, ptr %t7916, i64 3
  store i64 %t7914, ptr %t7921
  %t7922 = getelementptr i64, ptr %t7916, i64 4
  store i64 %t7918, ptr %t7922
  %t7923 = call i64 @rt_record_ref(i64 %t7904, i64 24)
  %t7924 = musttail call fastcc i64 @"scheme.base:code_1312"(i64 %t7918, i64 1, i64 %t7923, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7924
}

define fastcc i64 @"scheme.base:code:read-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t7928 = icmp sge i64 %argc, 1
  br i1 %t7928, label %argok1922, label %arityerr1921
arityerr1921:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.556)
  unreachable
argok1922:
  %t7929 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t7929
  %t7930 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t7930
  %t7931 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t7931
  %t7932 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t7932
  %t7933 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t7933
  %t7934 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t7934
  %t7935 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t7935
  %t7936 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t7936
  %t7937 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t7938 = load i64, ptr @.sym.slot.558
  %t7939 = icmp eq i64 %t7938, 0
  br i1 %t7939, label %intern1923, label %interned1924
intern1923:
  %t7940 = call i64 @rt_intern(ptr @.str.sym.557)
  store i64 %t7940, ptr @.sym.slot.558
  br label %interned1924
interned1924:
  %t7941 = phi i64 [ %t7938, %argok1922 ], [ %t7940, %intern1923 ]
  %t7942 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t7942)
  %t7943 = and i64 %t7942, -8
  %t7944 = inttoptr i64 %t7943 to ptr
  %t7945 = load i64, ptr %t7944
  %t7946 = inttoptr i64 %t7945 to ptr
  %t7947 = call fastcc i64%t7946(i64 %t7942, i64 2, i64 %t7937, i64 %t7941, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7948 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7948)
  %t7949 = and i64 %t7948, -8
  %t7950 = inttoptr i64 %t7949 to ptr
  %t7951 = load i64, ptr %t7950
  %t7952 = inttoptr i64 %t7951 to ptr
  %t7953 = call fastcc i64%t7952(i64 %t7948, i64 1, i64 %t7947, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7954 = icmp ne i64 %t7953, 1
  br i1 %t7954, label %then1925, label %else1926
then1925:
  %t7955 = call i64 @rt_eof_object()
  ret i64 %t7955
else1926:
  %t7956 = load i64, ptr @"emit.internal:%port-buf"
  %t7957 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7956, i64 1, i64 %t7947, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7958 = call i64 @rt_string_length(i64 %t7957)
  %t7959 = call i64 @rt_record_ref(i64 %t7947, i64 24)
  %t7960 = or i64 %t7959, %a0
  %t7961 = and i64 %t7960, 7
  %t7962 = icmp eq i64 %t7961, 0
  br i1 %t7962, label %fixfast1927, label %fixslow1928
fixfast1927:
  %t7963 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7959, i64 %a0)
  %t7964 = extractvalue {i64, i1} %t7963, 0
  %t7965 = extractvalue {i64, i1} %t7963, 1
  br i1 %t7965, label %fixslow1928, label %fixmerge1929
fixslow1928:
  %t7966 = call i64 @rt_add(i64 %t7959, i64 %a0)
  br label %fixmerge1929
fixmerge1929:
  %t7967 = phi i64 [ %t7964, %fixfast1927 ], [ %t7966, %fixslow1928 ]
  %t7968 = or i64 %t7958, %t7967
  %t7969 = and i64 %t7968, 7
  %t7970 = icmp eq i64 %t7969, 0
  br i1 %t7970, label %fixfast1930, label %fixslow1931
fixfast1930:
  %t7971 = icmp slt i64 %t7958, %t7967
  %t7972 = select i1 %t7971, i64 257, i64 1
  br label %fixmerge1932
fixslow1931:
  %t7973 = call i64 @rt_lt(i64 %t7958, i64 %t7967)
  br label %fixmerge1932
fixmerge1932:
  %t7974 = phi i64 [ %t7972, %fixfast1930 ], [ %t7973, %fixslow1931 ]
  %t7975 = icmp ne i64 %t7974, 1
  br i1 %t7975, label %then1933, label %else1934
then1933:
  br label %merge1935
else1934:
  %t7976 = or i64 %t7959, %a0
  %t7977 = and i64 %t7976, 7
  %t7978 = icmp eq i64 %t7977, 0
  br i1 %t7978, label %fixfast1936, label %fixslow1937
fixfast1936:
  %t7979 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7959, i64 %a0)
  %t7980 = extractvalue {i64, i1} %t7979, 0
  %t7981 = extractvalue {i64, i1} %t7979, 1
  br i1 %t7981, label %fixslow1937, label %fixmerge1938
fixslow1937:
  %t7982 = call i64 @rt_add(i64 %t7959, i64 %a0)
  br label %fixmerge1938
fixmerge1938:
  %t7983 = phi i64 [ %t7980, %fixfast1936 ], [ %t7982, %fixslow1937 ]
  br label %merge1935
merge1935:
  %t7984 = phi i64 [ %t7958, %then1933 ], [ %t7983, %fixmerge1938 ]
  %t7985 = call i64 @rt_record_set(i64 %t7947, i64 24, i64 %t7984)
  %t7986 = call i64 @rt_substring(i64 %t7957, i64 %t7959, i64 %t7984)
  ret i64 %t7986
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7987 = load i64, ptr @.sym.slot.558
  %t7988 = icmp eq i64 %t7987, 0
  br i1 %t7988, label %intern1939, label %interned1940
intern1939:
  %t7989 = call i64 @rt_intern(ptr @.str.sym.557)
  store i64 %t7989, ptr @.sym.slot.558
  br label %interned1940
interned1940:
  %t7990 = phi i64 [ %t7987, %entry ], [ %t7989, %intern1939 ]
  %t7991 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t7991)
  %t7992 = and i64 %t7991, -8
  %t7993 = inttoptr i64 %t7992 to ptr
  %t7994 = load i64, ptr %t7993
  %t7995 = inttoptr i64 %t7994 to ptr
  %t7996 = call fastcc i64%t7995(i64 %t7991, i64 2, i64 2, i64 %t7990, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7997 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7997)
  %t7998 = and i64 %t7997, -8
  %t7999 = inttoptr i64 %t7998 to ptr
  %t8000 = load i64, ptr %t7999
  %t8001 = inttoptr i64 %t8000 to ptr
  %t8002 = call fastcc i64%t8001(i64 %t7997, i64 1, i64 %t7996, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8003 = icmp ne i64 %t8002, 1
  br i1 %t8003, label %then1941, label %else1942
then1941:
  %t8004 = call i64 @rt_eof_object()
  ret i64 %t8004
else1942:
  %t8005 = load i64, ptr @"emit.internal:%port-buf"
  %t8006 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8005, i64 1, i64 %t7996, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8007 = call i64 @rt_string_length(i64 %t8006)
  %t8008 = call i64 @rt_record_ref(i64 %t7996, i64 24)
  %t8009 = or i64 %t8008, %a0
  %t8010 = and i64 %t8009, 7
  %t8011 = icmp eq i64 %t8010, 0
  br i1 %t8011, label %fixfast1943, label %fixslow1944
fixfast1943:
  %t8012 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8008, i64 %a0)
  %t8013 = extractvalue {i64, i1} %t8012, 0
  %t8014 = extractvalue {i64, i1} %t8012, 1
  br i1 %t8014, label %fixslow1944, label %fixmerge1945
fixslow1944:
  %t8015 = call i64 @rt_add(i64 %t8008, i64 %a0)
  br label %fixmerge1945
fixmerge1945:
  %t8016 = phi i64 [ %t8013, %fixfast1943 ], [ %t8015, %fixslow1944 ]
  %t8017 = or i64 %t8007, %t8016
  %t8018 = and i64 %t8017, 7
  %t8019 = icmp eq i64 %t8018, 0
  br i1 %t8019, label %fixfast1946, label %fixslow1947
fixfast1946:
  %t8020 = icmp slt i64 %t8007, %t8016
  %t8021 = select i1 %t8020, i64 257, i64 1
  br label %fixmerge1948
fixslow1947:
  %t8022 = call i64 @rt_lt(i64 %t8007, i64 %t8016)
  br label %fixmerge1948
fixmerge1948:
  %t8023 = phi i64 [ %t8021, %fixfast1946 ], [ %t8022, %fixslow1947 ]
  %t8024 = icmp ne i64 %t8023, 1
  br i1 %t8024, label %then1949, label %else1950
then1949:
  br label %merge1951
else1950:
  %t8025 = or i64 %t8008, %a0
  %t8026 = and i64 %t8025, 7
  %t8027 = icmp eq i64 %t8026, 0
  br i1 %t8027, label %fixfast1952, label %fixslow1953
fixfast1952:
  %t8028 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8008, i64 %a0)
  %t8029 = extractvalue {i64, i1} %t8028, 0
  %t8030 = extractvalue {i64, i1} %t8028, 1
  br i1 %t8030, label %fixslow1953, label %fixmerge1954
fixslow1953:
  %t8031 = call i64 @rt_add(i64 %t8008, i64 %a0)
  br label %fixmerge1954
fixmerge1954:
  %t8032 = phi i64 [ %t8029, %fixfast1952 ], [ %t8031, %fixslow1953 ]
  br label %merge1951
merge1951:
  %t8033 = phi i64 [ %t8007, %then1949 ], [ %t8032, %fixmerge1954 ]
  %t8034 = call i64 @rt_record_set(i64 %t7996, i64 24, i64 %t8033)
  %t8035 = call i64 @rt_substring(i64 %t8006, i64 %t8008, i64 %t8033)
  ret i64 %t8035
}

define fastcc i64 @"scheme.base:code:open-output-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8039 = icmp eq i64 %argc, 0
  br i1 %t8039, label %argok1956, label %arityerr1955
arityerr1955:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.560)
  unreachable
argok1956:
  %t8040 = call i64 @rt_port_open_output_string()
  %t8041 = icmp ne i64 %t8040, 1
  br i1 %t8041, label %then1957, label %else1958
then1957:
  %t8042 = call i64 @rt_port_output_storage(i64 %t8040)
  %t8043 = load i64, ptr @"emit.internal:%make-port"
  %t8044 = musttail call fastcc i64 @"emit.internal:code:%make-port"(i64 %t8043, i64 6, i64 %t8040, i64 1, i64 %t8042, i64 0, i64 257, i64 1, i64 0, i64 0, ptr null)
  ret i64 %t8044
else1958:
  %t8045 = load i64, ptr @.sym.slot.562
  %t8046 = icmp eq i64 %t8045, 0
  br i1 %t8046, label %intern1959, label %interned1960
intern1959:
  %t8047 = call i64 @rt_intern(ptr @.str.sym.561)
  store i64 %t8047, ptr @.sym.slot.562
  br label %interned1960
interned1960:
  %t8048 = phi i64 [ %t8045, %else1958 ], [ %t8047, %intern1959 ]
  %t8049 = call i64 @rt_make_string(ptr @.str.lit.563, i64 33)
  %t8050 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8050)
  %t8051 = and i64 %t8050, -8
  %t8052 = inttoptr i64 %t8051 to ptr
  %t8053 = load i64, ptr %t8052
  %t8054 = inttoptr i64 %t8053 to ptr
  %t8055 = musttail call fastcc i64 %t8054(i64 %t8050, i64 2, i64 %t8048, i64 %t8049, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8055
}

define fastcc i64 @"scheme.base:code:get-output-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8059 = icmp eq i64 %argc, 1
  br i1 %t8059, label %argok1962, label %arityerr1961
arityerr1961:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.565)
  unreachable
argok1962:
  %t8060 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8060)
  %t8061 = and i64 %t8060, -8
  %t8062 = inttoptr i64 %t8061 to ptr
  %t8063 = load i64, ptr %t8062
  %t8064 = inttoptr i64 %t8063 to ptr
  %t8065 = call fastcc i64%t8064(i64 %t8060, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8066 = call i64 @rt_not(i64 %t8065)
  %t8067 = icmp ne i64 %t8066, 1
  br i1 %t8067, label %then1963, label %else1964
then1963:
  %t8068 = load i64, ptr @.sym.slot.567
  %t8069 = icmp eq i64 %t8068, 0
  br i1 %t8069, label %intern1965, label %interned1966
intern1965:
  %t8070 = call i64 @rt_intern(ptr @.str.sym.566)
  store i64 %t8070, ptr @.sym.slot.567
  br label %interned1966
interned1966:
  %t8071 = phi i64 [ %t8068, %then1963 ], [ %t8070, %intern1965 ]
  %t8072 = call i64 @rt_make_string(ptr @.str.lit.568, i64 18)
  %t8073 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8073)
  %t8074 = and i64 %t8073, -8
  %t8075 = inttoptr i64 %t8074 to ptr
  %t8076 = load i64, ptr %t8075
  %t8077 = inttoptr i64 %t8076 to ptr
  %t8078 = musttail call fastcc i64 %t8077(i64 %t8073, i64 3, i64 %t8071, i64 %t8072, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8078
else1964:
  %t8079 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t8080 = call i64 @rt_not(i64 %t8079)
  %t8081 = icmp ne i64 %t8080, 1
  br i1 %t8081, label %then1967, label %else1968
then1967:
  %t8082 = load i64, ptr @.sym.slot.567
  %t8083 = icmp eq i64 %t8082, 0
  br i1 %t8083, label %intern1969, label %interned1970
intern1969:
  %t8084 = call i64 @rt_intern(ptr @.str.sym.566)
  store i64 %t8084, ptr @.sym.slot.567
  br label %interned1970
interned1970:
  %t8085 = phi i64 [ %t8082, %then1967 ], [ %t8084, %intern1969 ]
  %t8086 = call i64 @rt_make_string(ptr @.str.lit.569, i64 17)
  %t8087 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8087)
  %t8088 = and i64 %t8087, -8
  %t8089 = inttoptr i64 %t8088 to ptr
  %t8090 = load i64, ptr %t8089
  %t8091 = inttoptr i64 %t8090 to ptr
  %t8092 = musttail call fastcc i64 %t8091(i64 %t8087, i64 3, i64 %t8085, i64 %t8086, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8092
else1968:
  %t8093 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t8094 = call i64 @rt_port_get_output_string(i64 %t8093)
  ret i64 %t8094
}

define fastcc i64 @"scheme.base:code:flush-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8098 = icmp sge i64 %argc, 0
  br i1 %t8098, label %argok1972, label %arityerr1971
arityerr1971:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.571)
  unreachable
argok1972:
  %t8099 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8099
  %t8100 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8100
  %t8101 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8101
  %t8102 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8102
  %t8103 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8103
  %t8104 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8104
  %t8105 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8105
  %t8106 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8106
  %t8107 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t8108 = call i64 @rt_null_p(i64 %t8107)
  %t8109 = icmp ne i64 %t8108, 1
  br i1 %t8109, label %then1973, label %else1974
then1973:
  %t8110 = load i64, ptr @"scheme.base:current-output-port"
  call void @rt_check_callable(i64 %t8110)
  %t8111 = and i64 %t8110, -8
  %t8112 = inttoptr i64 %t8111 to ptr
  %t8113 = load i64, ptr %t8112
  %t8114 = inttoptr i64 %t8113 to ptr
  %t8115 = call fastcc i64%t8114(i64 %t8110, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1975
else1974:
  %t8116 = call i64 @rt_car(i64 %t8107)
  br label %merge1975
merge1975:
  %t8117 = phi i64 [ %t8115, %then1973 ], [ %t8116, %else1974 ]
  %t8118 = load i64, ptr @.sym.slot.573
  %t8119 = icmp eq i64 %t8118, 0
  br i1 %t8119, label %intern1976, label %interned1977
intern1976:
  %t8120 = call i64 @rt_intern(ptr @.str.sym.572)
  store i64 %t8120, ptr @.sym.slot.573
  br label %interned1977
interned1977:
  %t8121 = phi i64 [ %t8118, %merge1975 ], [ %t8120, %intern1976 ]
  %t8122 = load i64, ptr @"scheme.base:%check-output-port"
  call void @rt_check_callable(i64 %t8122)
  %t8123 = and i64 %t8122, -8
  %t8124 = inttoptr i64 %t8123 to ptr
  %t8125 = load i64, ptr %t8124
  %t8126 = inttoptr i64 %t8125 to ptr
  %t8127 = call fastcc i64%t8126(i64 %t8122, i64 2, i64 %t8117, i64 %t8121, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8128 = call i64 @rt_record_ref(i64 %t8127, i64 56)
  %t8129 = icmp ne i64 %t8128, 1
  br i1 %t8129, label %then1978, label %else1979
then1978:
  %t8130 = load i64, ptr @"scheme.base:%flush-binary-file"
  call void @rt_check_callable(i64 %t8130)
  %t8131 = and i64 %t8130, -8
  %t8132 = inttoptr i64 %t8131 to ptr
  %t8133 = load i64, ptr %t8132
  %t8134 = inttoptr i64 %t8133 to ptr
  %t8135 = musttail call fastcc i64 %t8134(i64 %t8130, i64 1, i64 %t8127, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8135
else1979:
  %t8136 = call i64 @rt_record_ref(i64 %t8127, i64 0)
  %t8137 = call i64 @rt_port_flush(i64 %t8136)
  ret i64 %t8137
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cflush-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8138 = call i64 @rt_null_p(i64 2)
  %t8139 = icmp ne i64 %t8138, 1
  br i1 %t8139, label %then1980, label %else1981
then1980:
  %t8140 = load i64, ptr @"scheme.base:current-output-port"
  call void @rt_check_callable(i64 %t8140)
  %t8141 = and i64 %t8140, -8
  %t8142 = inttoptr i64 %t8141 to ptr
  %t8143 = load i64, ptr %t8142
  %t8144 = inttoptr i64 %t8143 to ptr
  %t8145 = call fastcc i64%t8144(i64 %t8140, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1982
else1981:
  %t8146 = call i64 @rt_car(i64 2)
  br label %merge1982
merge1982:
  %t8147 = phi i64 [ %t8145, %then1980 ], [ %t8146, %else1981 ]
  %t8148 = load i64, ptr @.sym.slot.573
  %t8149 = icmp eq i64 %t8148, 0
  br i1 %t8149, label %intern1983, label %interned1984
intern1983:
  %t8150 = call i64 @rt_intern(ptr @.str.sym.572)
  store i64 %t8150, ptr @.sym.slot.573
  br label %interned1984
interned1984:
  %t8151 = phi i64 [ %t8148, %merge1982 ], [ %t8150, %intern1983 ]
  %t8152 = load i64, ptr @"scheme.base:%check-output-port"
  call void @rt_check_callable(i64 %t8152)
  %t8153 = and i64 %t8152, -8
  %t8154 = inttoptr i64 %t8153 to ptr
  %t8155 = load i64, ptr %t8154
  %t8156 = inttoptr i64 %t8155 to ptr
  %t8157 = call fastcc i64%t8156(i64 %t8152, i64 2, i64 %t8147, i64 %t8151, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8158 = call i64 @rt_record_ref(i64 %t8157, i64 56)
  %t8159 = icmp ne i64 %t8158, 1
  br i1 %t8159, label %then1985, label %else1986
then1985:
  %t8160 = load i64, ptr @"scheme.base:%flush-binary-file"
  call void @rt_check_callable(i64 %t8160)
  %t8161 = and i64 %t8160, -8
  %t8162 = inttoptr i64 %t8161 to ptr
  %t8163 = load i64, ptr %t8162
  %t8164 = inttoptr i64 %t8163 to ptr
  %t8165 = musttail call fastcc i64 %t8164(i64 %t8160, i64 1, i64 %t8157, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8165
else1986:
  %t8166 = call i64 @rt_record_ref(i64 %t8157, i64 0)
  %t8167 = call i64 @rt_port_flush(i64 %t8166)
  ret i64 %t8167
}

define fastcc i64 @"scheme.base:code:close-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8171 = icmp eq i64 %argc, 1
  br i1 %t8171, label %argok1988, label %arityerr1987
arityerr1987:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.575)
  unreachable
argok1988:
  %t8172 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t8172)
  %t8173 = and i64 %t8172, -8
  %t8174 = inttoptr i64 %t8173 to ptr
  %t8175 = load i64, ptr %t8174
  %t8176 = inttoptr i64 %t8175 to ptr
  %t8177 = call fastcc i64%t8176(i64 %t8172, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8178 = call i64 @rt_not(i64 %t8177)
  %t8179 = icmp ne i64 %t8178, 1
  br i1 %t8179, label %then1989, label %else1990
then1989:
  %t8180 = load i64, ptr @.sym.slot.577
  %t8181 = icmp eq i64 %t8180, 0
  br i1 %t8181, label %intern1991, label %interned1992
intern1991:
  %t8182 = call i64 @rt_intern(ptr @.str.sym.576)
  store i64 %t8182, ptr @.sym.slot.577
  br label %interned1992
interned1992:
  %t8183 = phi i64 [ %t8180, %then1989 ], [ %t8182, %intern1991 ]
  %t8184 = call i64 @rt_make_string(ptr @.str.lit.578, i64 10)
  %t8185 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8185)
  %t8186 = and i64 %t8185, -8
  %t8187 = inttoptr i64 %t8186 to ptr
  %t8188 = load i64, ptr %t8187
  %t8189 = inttoptr i64 %t8188 to ptr
  %t8190 = musttail call fastcc i64 %t8189(i64 %t8185, i64 3, i64 %t8183, i64 %t8184, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8190
else1990:
  %t8191 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8192 = icmp ne i64 %t8191, 1
  br i1 %t8192, label %then1993, label %else1994
then1993:
  %t8193 = icmp ne i64 1, 1
  br i1 %t8193, label %then1995, label %else1996
then1995:
  ret i64 1
else1996:
  ret i64 17
else1994:
  %t8194 = call i64 @rt_record_ref(i64 %a0, i64 8)
  %t8195 = call i64 @rt_not(i64 %t8194)
  %t8196 = icmp ne i64 %t8195, 1
  br i1 %t8196, label %then1997, label %else1998
then1997:
  %t8197 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t8198 = icmp ne i64 %t8197, 1
  br i1 %t8198, label %then2000, label %else2001
then2000:
  %t8199 = load i64, ptr @"scheme.base:%flush-binary-file"
  call void @rt_check_callable(i64 %t8199)
  %t8200 = and i64 %t8199, -8
  %t8201 = inttoptr i64 %t8200 to ptr
  %t8202 = load i64, ptr %t8201
  %t8203 = inttoptr i64 %t8202 to ptr
  %t8204 = call fastcc i64%t8203(i64 %t8199, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2002
else2001:
  %t8205 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t8206 = call i64 @rt_port_close(i64 %t8205)
  br label %merge2002
merge2002:
  %t8207 = phi i64 [ %t8204, %then2000 ], [ %t8206, %else2001 ]
  br label %merge1999
else1998:
  br label %merge1999
merge1999:
  %t8208 = phi i64 [ %t8207, %merge2002 ], [ 17, %else1998 ]
  %t8209 = call i64 @rt_record_set(i64 %a0, i64 40, i64 257)
  %t8210 = icmp ne i64 1, 1
  br i1 %t8210, label %then2003, label %else2004
then2003:
  ret i64 1
else2004:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:close-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8214 = icmp eq i64 %argc, 1
  br i1 %t8214, label %argok2006, label %arityerr2005
arityerr2005:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.580)
  unreachable
argok2006:
  %t8215 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t8215)
  %t8216 = and i64 %t8215, -8
  %t8217 = inttoptr i64 %t8216 to ptr
  %t8218 = load i64, ptr %t8217
  %t8219 = inttoptr i64 %t8218 to ptr
  %t8220 = call fastcc i64%t8219(i64 %t8215, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8221 = icmp ne i64 %t8220, 1
  br i1 %t8221, label %then2007, label %else2008
then2007:
  %t8222 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t8222)
  %t8223 = and i64 %t8222, -8
  %t8224 = inttoptr i64 %t8223 to ptr
  %t8225 = load i64, ptr %t8224
  %t8226 = inttoptr i64 %t8225 to ptr
  %t8227 = musttail call fastcc i64 %t8226(i64 %t8222, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8227
else2008:
  %t8228 = load i64, ptr @.sym.slot.582
  %t8229 = icmp eq i64 %t8228, 0
  br i1 %t8229, label %intern2009, label %interned2010
intern2009:
  %t8230 = call i64 @rt_intern(ptr @.str.sym.581)
  store i64 %t8230, ptr @.sym.slot.582
  br label %interned2010
interned2010:
  %t8231 = phi i64 [ %t8228, %else2008 ], [ %t8230, %intern2009 ]
  %t8232 = call i64 @rt_make_string(ptr @.str.lit.583, i64 17)
  %t8233 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8233)
  %t8234 = and i64 %t8233, -8
  %t8235 = inttoptr i64 %t8234 to ptr
  %t8236 = load i64, ptr %t8235
  %t8237 = inttoptr i64 %t8236 to ptr
  %t8238 = musttail call fastcc i64 %t8237(i64 %t8233, i64 3, i64 %t8231, i64 %t8232, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8238
}

define fastcc i64 @"scheme.base:code:close-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8242 = icmp eq i64 %argc, 1
  br i1 %t8242, label %argok2012, label %arityerr2011
arityerr2011:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.585)
  unreachable
argok2012:
  %t8243 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8243)
  %t8244 = and i64 %t8243, -8
  %t8245 = inttoptr i64 %t8244 to ptr
  %t8246 = load i64, ptr %t8245
  %t8247 = inttoptr i64 %t8246 to ptr
  %t8248 = call fastcc i64%t8247(i64 %t8243, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8249 = icmp ne i64 %t8248, 1
  br i1 %t8249, label %then2013, label %else2014
then2013:
  %t8250 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t8250)
  %t8251 = and i64 %t8250, -8
  %t8252 = inttoptr i64 %t8251 to ptr
  %t8253 = load i64, ptr %t8252
  %t8254 = inttoptr i64 %t8253 to ptr
  %t8255 = musttail call fastcc i64 %t8254(i64 %t8250, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8255
else2014:
  %t8256 = load i64, ptr @.sym.slot.587
  %t8257 = icmp eq i64 %t8256, 0
  br i1 %t8257, label %intern2015, label %interned2016
intern2015:
  %t8258 = call i64 @rt_intern(ptr @.str.sym.586)
  store i64 %t8258, ptr @.sym.slot.587
  br label %interned2016
interned2016:
  %t8259 = phi i64 [ %t8256, %else2014 ], [ %t8258, %intern2015 ]
  %t8260 = call i64 @rt_make_string(ptr @.str.lit.588, i64 18)
  %t8261 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8261)
  %t8262 = and i64 %t8261, -8
  %t8263 = inttoptr i64 %t8262 to ptr
  %t8264 = load i64, ptr %t8263
  %t8265 = inttoptr i64 %t8264 to ptr
  %t8266 = musttail call fastcc i64 %t8265(i64 %t8261, i64 3, i64 %t8259, i64 %t8260, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8266
}

define fastcc i64 @"scheme.base:code:char-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8270 = icmp sge i64 %argc, 0
  br i1 %t8270, label %argok2018, label %arityerr2017
arityerr2017:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.590)
  unreachable
argok2018:
  %t8271 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8271
  %t8272 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8272
  %t8273 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8273
  %t8274 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8274
  %t8275 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8275
  %t8276 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8276
  %t8277 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8277
  %t8278 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8278
  %t8279 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t8280 = load i64, ptr @.sym.slot.592
  %t8281 = icmp eq i64 %t8280, 0
  br i1 %t8281, label %intern2019, label %interned2020
intern2019:
  %t8282 = call i64 @rt_intern(ptr @.str.sym.591)
  store i64 %t8282, ptr @.sym.slot.592
  br label %interned2020
interned2020:
  %t8283 = phi i64 [ %t8280, %argok2018 ], [ %t8282, %intern2019 ]
  %t8284 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8284)
  %t8285 = and i64 %t8284, -8
  %t8286 = inttoptr i64 %t8285 to ptr
  %t8287 = load i64, ptr %t8286
  %t8288 = inttoptr i64 %t8287 to ptr
  %t8289 = call fastcc i64%t8288(i64 %t8284, i64 2, i64 %t8279, i64 %t8283, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 257
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8290 = load i64, ptr @.sym.slot.592
  %t8291 = icmp eq i64 %t8290, 0
  br i1 %t8291, label %intern2021, label %interned2022
intern2021:
  %t8292 = call i64 @rt_intern(ptr @.str.sym.591)
  store i64 %t8292, ptr @.sym.slot.592
  br label %interned2022
interned2022:
  %t8293 = phi i64 [ %t8290, %entry ], [ %t8292, %intern2021 ]
  %t8294 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8294)
  %t8295 = and i64 %t8294, -8
  %t8296 = inttoptr i64 %t8295 to ptr
  %t8297 = load i64, ptr %t8296
  %t8298 = inttoptr i64 %t8297 to ptr
  %t8299 = call fastcc i64%t8298(i64 %t8294, i64 2, i64 2, i64 %t8293, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 257
}

define fastcc i64 @"scheme.base:code:u8-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8303 = icmp sge i64 %argc, 0
  br i1 %t8303, label %argok2024, label %arityerr2023
arityerr2023:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.594)
  unreachable
argok2024:
  %t8304 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8304
  %t8305 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8305
  %t8306 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8306
  %t8307 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8307
  %t8308 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8308
  %t8309 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8309
  %t8310 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8310
  %t8311 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8311
  %t8312 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t8313 = load i64, ptr @.sym.slot.596
  %t8314 = icmp eq i64 %t8313, 0
  br i1 %t8314, label %intern2025, label %interned2026
intern2025:
  %t8315 = call i64 @rt_intern(ptr @.str.sym.595)
  store i64 %t8315, ptr @.sym.slot.596
  br label %interned2026
interned2026:
  %t8316 = phi i64 [ %t8313, %argok2024 ], [ %t8315, %intern2025 ]
  %t8317 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8317)
  %t8318 = and i64 %t8317, -8
  %t8319 = inttoptr i64 %t8318 to ptr
  %t8320 = load i64, ptr %t8319
  %t8321 = inttoptr i64 %t8320 to ptr
  %t8322 = call fastcc i64%t8321(i64 %t8317, i64 2, i64 %t8312, i64 %t8316, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 257
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cu8-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8323 = load i64, ptr @.sym.slot.596
  %t8324 = icmp eq i64 %t8323, 0
  br i1 %t8324, label %intern2027, label %interned2028
intern2027:
  %t8325 = call i64 @rt_intern(ptr @.str.sym.595)
  store i64 %t8325, ptr @.sym.slot.596
  br label %interned2028
interned2028:
  %t8326 = phi i64 [ %t8323, %entry ], [ %t8325, %intern2027 ]
  %t8327 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8327)
  %t8328 = and i64 %t8327, -8
  %t8329 = inttoptr i64 %t8328 to ptr
  %t8330 = load i64, ptr %t8329
  %t8331 = inttoptr i64 %t8330 to ptr
  %t8332 = call fastcc i64%t8331(i64 %t8327, i64 2, i64 2, i64 %t8326, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 257
}

define fastcc i64 @"scheme.base:code:%check-binary-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8336 = icmp eq i64 %argc, 3
  br i1 %t8336, label %argok2030, label %arityerr2029
arityerr2029:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.598)
  unreachable
argok2030:
  %t8337 = icmp ne i64 %a1, 1
  br i1 %t8337, label %then2031, label %else2032
then2031:
  %t8338 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t8338)
  %t8339 = and i64 %t8338, -8
  %t8340 = inttoptr i64 %t8339 to ptr
  %t8341 = load i64, ptr %t8340
  %t8342 = inttoptr i64 %t8341 to ptr
  %t8343 = call fastcc i64%t8342(i64 %t8338, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2033
else2032:
  %t8344 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8344)
  %t8345 = and i64 %t8344, -8
  %t8346 = inttoptr i64 %t8345 to ptr
  %t8347 = load i64, ptr %t8346
  %t8348 = inttoptr i64 %t8347 to ptr
  %t8349 = call fastcc i64%t8348(i64 %t8344, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2033
merge2033:
  %t8350 = phi i64 [ %t8343, %then2031 ], [ %t8349, %else2032 ]
  %t8351 = call i64 @rt_not(i64 %t8350)
  %t8352 = icmp ne i64 %t8351, 1
  br i1 %t8352, label %then2034, label %else2035
then2034:
  %t8353 = icmp ne i64 %a1, 1
  br i1 %t8353, label %then2036, label %else2037
then2036:
  %t8354 = call i64 @rt_make_string(ptr @.str.lit.599, i64 17)
  br label %merge2038
else2037:
  %t8355 = call i64 @rt_make_string(ptr @.str.lit.600, i64 18)
  br label %merge2038
merge2038:
  %t8356 = phi i64 [ %t8354, %then2036 ], [ %t8355, %else2037 ]
  %t8357 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8357)
  %t8358 = and i64 %t8357, -8
  %t8359 = inttoptr i64 %t8358 to ptr
  %t8360 = load i64, ptr %t8359
  %t8361 = inttoptr i64 %t8360 to ptr
  %t8362 = musttail call fastcc i64 %t8361(i64 %t8357, i64 3, i64 %a2, i64 %t8356, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8362
else2035:
  %t8363 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8364 = icmp ne i64 %t8363, 1
  br i1 %t8364, label %then2039, label %else2040
then2039:
  %t8365 = call i64 @rt_make_string(ptr @.str.lit.601, i64 14)
  %t8366 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8366)
  %t8367 = and i64 %t8366, -8
  %t8368 = inttoptr i64 %t8367 to ptr
  %t8369 = load i64, ptr %t8368
  %t8370 = inttoptr i64 %t8369 to ptr
  %t8371 = musttail call fastcc i64 %t8370(i64 %t8366, i64 3, i64 %a2, i64 %t8365, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8371
else2040:
  %t8372 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t8373 = icmp ne i64 %t8372, 1
  br i1 %t8373, label %then2041, label %else2042
then2041:
  ret i64 %a0
else2042:
  %t8374 = call i64 @rt_make_string(ptr @.str.lit.602, i64 44)
  %t8375 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8375)
  %t8376 = and i64 %t8375, -8
  %t8377 = inttoptr i64 %t8376 to ptr
  %t8378 = load i64, ptr %t8377
  %t8379 = inttoptr i64 %t8378 to ptr
  %t8380 = musttail call fastcc i64 %t8379(i64 %t8375, i64 3, i64 %a2, i64 %t8374, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8380
}

define fastcc i64 @"scheme.base:code:%binary-input-arg"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8384 = icmp eq i64 %argc, 2
  br i1 %t8384, label %argok2044, label %arityerr2043
arityerr2043:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.604)
  unreachable
argok2044:
  %t8385 = call i64 @rt_null_p(i64 %a0)
  %t8386 = icmp ne i64 %t8385, 1
  br i1 %t8386, label %then2045, label %else2046
then2045:
  %t8387 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8387)
  %t8388 = and i64 %t8387, -8
  %t8389 = inttoptr i64 %t8388 to ptr
  %t8390 = load i64, ptr %t8389
  %t8391 = inttoptr i64 %t8390 to ptr
  %t8392 = call fastcc i64%t8391(i64 %t8387, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2047
else2046:
  %t8393 = call i64 @rt_car(i64 %a0)
  br label %merge2047
merge2047:
  %t8394 = phi i64 [ %t8392, %then2045 ], [ %t8393, %else2046 ]
  %t8395 = load i64, ptr @"scheme.base:%check-binary-port"
  call void @rt_check_callable(i64 %t8395)
  %t8396 = and i64 %t8395, -8
  %t8397 = inttoptr i64 %t8396 to ptr
  %t8398 = load i64, ptr %t8397
  %t8399 = inttoptr i64 %t8398 to ptr
  %t8400 = musttail call fastcc i64 %t8399(i64 %t8395, i64 3, i64 %t8394, i64 257, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8400
}

define fastcc i64 @"scheme.base:code:%binary-output-arg"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8404 = icmp eq i64 %argc, 2
  br i1 %t8404, label %argok2049, label %arityerr2048
arityerr2048:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.606)
  unreachable
argok2049:
  %t8405 = call i64 @rt_null_p(i64 %a0)
  %t8406 = icmp ne i64 %t8405, 1
  br i1 %t8406, label %then2050, label %else2051
then2050:
  %t8407 = load i64, ptr @"scheme.base:current-output-port"
  call void @rt_check_callable(i64 %t8407)
  %t8408 = and i64 %t8407, -8
  %t8409 = inttoptr i64 %t8408 to ptr
  %t8410 = load i64, ptr %t8409
  %t8411 = inttoptr i64 %t8410 to ptr
  %t8412 = call fastcc i64%t8411(i64 %t8407, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2052
else2051:
  %t8413 = call i64 @rt_car(i64 %a0)
  br label %merge2052
merge2052:
  %t8414 = phi i64 [ %t8412, %then2050 ], [ %t8413, %else2051 ]
  %t8415 = load i64, ptr @"scheme.base:%check-binary-port"
  call void @rt_check_callable(i64 %t8415)
  %t8416 = and i64 %t8415, -8
  %t8417 = inttoptr i64 %t8416 to ptr
  %t8418 = load i64, ptr %t8417
  %t8419 = inttoptr i64 %t8418 to ptr
  %t8420 = musttail call fastcc i64 %t8419(i64 %t8415, i64 3, i64 %t8414, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8420
}

define fastcc i64 @"scheme.base:code:%byte-range"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8424 = icmp eq i64 %argc, 3
  br i1 %t8424, label %argok2054, label %arityerr2053
arityerr2053:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.608)
  unreachable
argok2054:
  %t8425 = call i64 @rt_bytevector_length(i64 %a1)
  %t8426 = call i64 @rt_pair_p(i64 %a2)
  %t8427 = icmp ne i64 %t8426, 1
  br i1 %t8427, label %then2055, label %else2056
then2055:
  %t8428 = call i64 @rt_cdr(i64 %a2)
  %t8429 = call i64 @rt_pair_p(i64 %t8428)
  br label %merge2057
else2056:
  br label %merge2057
merge2057:
  %t8430 = phi i64 [ %t8429, %then2055 ], [ 1, %else2056 ]
  %t8431 = icmp ne i64 %t8430, 1
  br i1 %t8431, label %then2058, label %else2059
then2058:
  %t8432 = load i64, ptr @"scheme.base:cadr"
  call void @rt_check_callable(i64 %t8432)
  %t8433 = and i64 %t8432, -8
  %t8434 = inttoptr i64 %t8433 to ptr
  %t8435 = load i64, ptr %t8434
  %t8436 = inttoptr i64 %t8435 to ptr
  %t8437 = call fastcc i64%t8436(i64 %t8432, i64 1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2060
else2059:
  br label %merge2060
merge2060:
  %t8438 = phi i64 [ %t8437, %then2058 ], [ 0, %else2059 ]
  %t8439 = call i64 @rt_pair_p(i64 %a2)
  %t8440 = icmp ne i64 %t8439, 1
  br i1 %t8440, label %then2061, label %else2062
then2061:
  %t8441 = call i64 @rt_cdr(i64 %a2)
  %t8442 = call i64 @rt_pair_p(i64 %t8441)
  %t8443 = icmp ne i64 %t8442, 1
  br i1 %t8443, label %then2064, label %else2065
then2064:
  %t8444 = load i64, ptr @"scheme.base:cddr"
  call void @rt_check_callable(i64 %t8444)
  %t8445 = and i64 %t8444, -8
  %t8446 = inttoptr i64 %t8445 to ptr
  %t8447 = load i64, ptr %t8446
  %t8448 = inttoptr i64 %t8447 to ptr
  %t8449 = call fastcc i64%t8448(i64 %t8444, i64 1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8450 = call i64 @rt_pair_p(i64 %t8449)
  br label %merge2066
else2065:
  br label %merge2066
merge2066:
  %t8451 = phi i64 [ %t8450, %then2064 ], [ 1, %else2065 ]
  br label %merge2063
else2062:
  br label %merge2063
merge2063:
  %t8452 = phi i64 [ %t8451, %merge2066 ], [ 1, %else2062 ]
  %t8453 = icmp ne i64 %t8452, 1
  br i1 %t8453, label %then2067, label %else2068
then2067:
  %t8454 = load i64, ptr @"emit.internal:caddr"
  %t8455 = call fastcc i64 @"emit.internal:code:caddr"(i64 %t8454, i64 1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2069
else2068:
  br label %merge2069
merge2069:
  %t8456 = phi i64 [ %t8455, %then2067 ], [ %t8425, %else2068 ]
  %t8457 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t8457)
  %t8458 = and i64 %t8457, -8
  %t8459 = inttoptr i64 %t8458 to ptr
  %t8460 = load i64, ptr %t8459
  %t8461 = inttoptr i64 %t8460 to ptr
  %t8462 = call fastcc i64%t8461(i64 %t8457, i64 1, i64 %t8438, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8463 = icmp ne i64 %t8462, 1
  br i1 %t8463, label %then2070, label %else2071
then2070:
  %t8464 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t8464)
  %t8465 = and i64 %t8464, -8
  %t8466 = inttoptr i64 %t8465 to ptr
  %t8467 = load i64, ptr %t8466
  %t8468 = inttoptr i64 %t8467 to ptr
  %t8469 = call fastcc i64%t8468(i64 %t8464, i64 1, i64 %t8456, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8470 = icmp ne i64 %t8469, 1
  br i1 %t8470, label %then2073, label %else2074
then2073:
  %t8471 = or i64 0, %t8438
  %t8472 = and i64 %t8471, 7
  %t8473 = icmp eq i64 %t8472, 0
  br i1 %t8473, label %fixfast2076, label %fixslow2077
fixfast2076:
  %t8474 = icmp slt i64 0, %t8438
  %t8475 = select i1 %t8474, i64 257, i64 1
  br label %fixmerge2078
fixslow2077:
  %t8476 = call i64 @rt_lt(i64 0, i64 %t8438)
  br label %fixmerge2078
fixmerge2078:
  %t8477 = phi i64 [ %t8475, %fixfast2076 ], [ %t8476, %fixslow2077 ]
  %t8478 = icmp ne i64 %t8477, 1
  br i1 %t8478, label %then2079, label %else2080
then2079:
  br label %merge2081
else2080:
  %t8479 = or i64 0, %t8438
  %t8480 = and i64 %t8479, 7
  %t8481 = icmp eq i64 %t8480, 0
  br i1 %t8481, label %fixfast2082, label %fixslow2083
fixfast2082:
  %t8482 = icmp eq i64 0, %t8438
  %t8483 = select i1 %t8482, i64 257, i64 1
  br label %fixmerge2084
fixslow2083:
  %t8484 = call i64 @rt_num_eq(i64 0, i64 %t8438)
  br label %fixmerge2084
fixmerge2084:
  %t8485 = phi i64 [ %t8483, %fixfast2082 ], [ %t8484, %fixslow2083 ]
  br label %merge2081
merge2081:
  %t8486 = phi i64 [ 257, %then2079 ], [ %t8485, %fixmerge2084 ]
  %t8487 = icmp ne i64 %t8486, 1
  br i1 %t8487, label %then2085, label %else2086
then2085:
  %t8488 = or i64 %t8438, %t8456
  %t8489 = and i64 %t8488, 7
  %t8490 = icmp eq i64 %t8489, 0
  br i1 %t8490, label %fixfast2088, label %fixslow2089
fixfast2088:
  %t8491 = icmp slt i64 %t8438, %t8456
  %t8492 = select i1 %t8491, i64 257, i64 1
  br label %fixmerge2090
fixslow2089:
  %t8493 = call i64 @rt_lt(i64 %t8438, i64 %t8456)
  br label %fixmerge2090
fixmerge2090:
  %t8494 = phi i64 [ %t8492, %fixfast2088 ], [ %t8493, %fixslow2089 ]
  %t8495 = icmp ne i64 %t8494, 1
  br i1 %t8495, label %then2091, label %else2092
then2091:
  br label %merge2093
else2092:
  %t8496 = or i64 %t8438, %t8456
  %t8497 = and i64 %t8496, 7
  %t8498 = icmp eq i64 %t8497, 0
  br i1 %t8498, label %fixfast2094, label %fixslow2095
fixfast2094:
  %t8499 = icmp eq i64 %t8438, %t8456
  %t8500 = select i1 %t8499, i64 257, i64 1
  br label %fixmerge2096
fixslow2095:
  %t8501 = call i64 @rt_num_eq(i64 %t8438, i64 %t8456)
  br label %fixmerge2096
fixmerge2096:
  %t8502 = phi i64 [ %t8500, %fixfast2094 ], [ %t8501, %fixslow2095 ]
  br label %merge2093
merge2093:
  %t8503 = phi i64 [ 257, %then2091 ], [ %t8502, %fixmerge2096 ]
  %t8504 = icmp ne i64 %t8503, 1
  br i1 %t8504, label %then2097, label %else2098
then2097:
  %t8505 = or i64 %t8456, %t8425
  %t8506 = and i64 %t8505, 7
  %t8507 = icmp eq i64 %t8506, 0
  br i1 %t8507, label %fixfast2100, label %fixslow2101
fixfast2100:
  %t8508 = icmp slt i64 %t8456, %t8425
  %t8509 = select i1 %t8508, i64 257, i64 1
  br label %fixmerge2102
fixslow2101:
  %t8510 = call i64 @rt_lt(i64 %t8456, i64 %t8425)
  br label %fixmerge2102
fixmerge2102:
  %t8511 = phi i64 [ %t8509, %fixfast2100 ], [ %t8510, %fixslow2101 ]
  %t8512 = icmp ne i64 %t8511, 1
  br i1 %t8512, label %then2103, label %else2104
then2103:
  br label %merge2105
else2104:
  %t8513 = or i64 %t8456, %t8425
  %t8514 = and i64 %t8513, 7
  %t8515 = icmp eq i64 %t8514, 0
  br i1 %t8515, label %fixfast2106, label %fixslow2107
fixfast2106:
  %t8516 = icmp eq i64 %t8456, %t8425
  %t8517 = select i1 %t8516, i64 257, i64 1
  br label %fixmerge2108
fixslow2107:
  %t8518 = call i64 @rt_num_eq(i64 %t8456, i64 %t8425)
  br label %fixmerge2108
fixmerge2108:
  %t8519 = phi i64 [ %t8517, %fixfast2106 ], [ %t8518, %fixslow2107 ]
  br label %merge2105
merge2105:
  %t8520 = phi i64 [ 257, %then2103 ], [ %t8519, %fixmerge2108 ]
  br label %merge2099
else2098:
  br label %merge2099
merge2099:
  %t8521 = phi i64 [ %t8520, %merge2105 ], [ 1, %else2098 ]
  br label %merge2087
else2086:
  br label %merge2087
merge2087:
  %t8522 = phi i64 [ %t8521, %merge2099 ], [ 1, %else2086 ]
  br label %merge2075
else2074:
  br label %merge2075
merge2075:
  %t8523 = phi i64 [ %t8522, %merge2087 ], [ 1, %else2074 ]
  br label %merge2072
else2071:
  br label %merge2072
merge2072:
  %t8524 = phi i64 [ %t8523, %merge2075 ], [ 1, %else2071 ]
  %t8525 = icmp ne i64 %t8524, 1
  br i1 %t8525, label %then2109, label %else2110
then2109:
  %t8526 = call i64 @rt_cons(i64 %t8438, i64 %t8456)
  ret i64 %t8526
else2110:
  %t8527 = call i64 @rt_make_string(ptr @.str.lit.609, i64 19)
  %t8528 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8528)
  %t8529 = and i64 %t8528, -8
  %t8530 = inttoptr i64 %t8529 to ptr
  %t8531 = load i64, ptr %t8530
  %t8532 = inttoptr i64 %t8531 to ptr
  %t8533 = musttail call fastcc i64 %t8532(i64 %t8528, i64 5, i64 %a0, i64 %t8527, i64 %t8438, i64 %t8456, i64 %t8425, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8533
}

define fastcc i64 @"scheme.base:code:open-input-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8537 = icmp eq i64 %argc, 1
  br i1 %t8537, label %argok2112, label %arityerr2111
arityerr2111:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.611)
  unreachable
argok2112:
  %t8538 = call i64 @rt_bytevector_p(i64 %a0)
  %t8539 = icmp ne i64 %t8538, 1
  br i1 %t8539, label %then2113, label %else2114
then2113:
  %t8540 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t8540)
  %t8541 = and i64 %t8540, -8
  %t8542 = inttoptr i64 %t8541 to ptr
  %t8543 = load i64, ptr %t8542
  %t8544 = inttoptr i64 %t8543 to ptr
  %t8545 = call fastcc i64%t8544(i64 %t8540, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8546 = load i64, ptr @"emit.internal:%make-binary-port"
  %t8547 = musttail call fastcc i64 @"emit.internal:code:%make-binary-port"(i64 %t8546, i64 4, i64 257, i64 %t8545, i64 0, i64 257, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8547
else2114:
  %t8548 = load i64, ptr @.sym.slot.613
  %t8549 = icmp eq i64 %t8548, 0
  br i1 %t8549, label %intern2115, label %interned2116
intern2115:
  %t8550 = call i64 @rt_intern(ptr @.str.sym.612)
  store i64 %t8550, ptr @.sym.slot.613
  br label %interned2116
interned2116:
  %t8551 = phi i64 [ %t8548, %else2114 ], [ %t8550, %intern2115 ]
  %t8552 = call i64 @rt_make_string(ptr @.str.lit.614, i64 16)
  %t8553 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8553)
  %t8554 = and i64 %t8553, -8
  %t8555 = inttoptr i64 %t8554 to ptr
  %t8556 = load i64, ptr %t8555
  %t8557 = inttoptr i64 %t8556 to ptr
  %t8558 = musttail call fastcc i64 %t8557(i64 %t8553, i64 3, i64 %t8551, i64 %t8552, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8558
}

define fastcc i64 @"scheme.base:code:open-output-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8562 = icmp eq i64 %argc, 0
  br i1 %t8562, label %argok2118, label %arityerr2117
arityerr2117:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.616)
  unreachable
argok2118:
  %t8563 = call i64 @rt_make_bytevector(i64 128, i64 0)
  %t8564 = load i64, ptr @"emit.internal:%make-binary-port"
  %t8565 = musttail call fastcc i64 @"emit.internal:code:%make-binary-port"(i64 %t8564, i64 4, i64 1, i64 %t8563, i64 0, i64 257, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8565
}

define fastcc i64 @"scheme.base:code:get-output-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8569 = icmp eq i64 %argc, 1
  br i1 %t8569, label %argok2120, label %arityerr2119
arityerr2119:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.618)
  unreachable
argok2120:
  %t8570 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8570)
  %t8571 = and i64 %t8570, -8
  %t8572 = inttoptr i64 %t8571 to ptr
  %t8573 = load i64, ptr %t8572
  %t8574 = inttoptr i64 %t8573 to ptr
  %t8575 = call fastcc i64%t8574(i64 %t8570, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8576 = icmp ne i64 %t8575, 1
  br i1 %t8576, label %then2121, label %else2122
then2121:
  %t8577 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t8578 = icmp ne i64 %t8577, 1
  br i1 %t8578, label %then2124, label %else2125
then2124:
  %t8579 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t8580 = call i64 @rt_eq_p(i64 %t8579, i64 257)
  br label %merge2126
else2125:
  br label %merge2126
merge2126:
  %t8581 = phi i64 [ %t8580, %then2124 ], [ 1, %else2125 ]
  br label %merge2123
else2122:
  br label %merge2123
merge2123:
  %t8582 = phi i64 [ %t8581, %merge2126 ], [ 1, %else2122 ]
  %t8583 = icmp ne i64 %t8582, 1
  br i1 %t8583, label %then2127, label %else2128
then2127:
  %t8584 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t8585 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t8586 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t8586)
  %t8587 = and i64 %t8586, -8
  %t8588 = inttoptr i64 %t8587 to ptr
  %t8589 = load i64, ptr %t8588
  %t8590 = inttoptr i64 %t8589 to ptr
  %t8591 = musttail call fastcc i64 %t8590(i64 %t8586, i64 3, i64 %t8584, i64 0, i64 %t8585, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8591
else2128:
  %t8592 = load i64, ptr @.sym.slot.620
  %t8593 = icmp eq i64 %t8592, 0
  br i1 %t8593, label %intern2129, label %interned2130
intern2129:
  %t8594 = call i64 @rt_intern(ptr @.str.sym.619)
  store i64 %t8594, ptr @.sym.slot.620
  br label %interned2130
interned2130:
  %t8595 = phi i64 [ %t8592, %else2128 ], [ %t8594, %intern2129 ]
  %t8596 = call i64 @rt_make_string(ptr @.str.lit.621, i64 29)
  %t8597 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8597)
  %t8598 = and i64 %t8597, -8
  %t8599 = inttoptr i64 %t8598 to ptr
  %t8600 = load i64, ptr %t8599
  %t8601 = inttoptr i64 %t8600 to ptr
  %t8602 = musttail call fastcc i64 %t8601(i64 %t8597, i64 3, i64 %t8595, i64 %t8596, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8602
}

define fastcc i64 @"scheme.base:code:%byte-at-eof?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8606 = icmp eq i64 %argc, 1
  br i1 %t8606, label %argok2132, label %arityerr2131
arityerr2131:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.623)
  unreachable
argok2132:
  %t8607 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t8608 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t8609 = call i64 @rt_bytevector_length(i64 %t8608)
  %t8610 = or i64 %t8609, %t8607
  %t8611 = and i64 %t8610, 7
  %t8612 = icmp eq i64 %t8611, 0
  br i1 %t8612, label %fixfast2133, label %fixslow2134
fixfast2133:
  %t8613 = icmp slt i64 %t8609, %t8607
  %t8614 = select i1 %t8613, i64 257, i64 1
  br label %fixmerge2135
fixslow2134:
  %t8615 = call i64 @rt_lt(i64 %t8609, i64 %t8607)
  br label %fixmerge2135
fixmerge2135:
  %t8616 = phi i64 [ %t8614, %fixfast2133 ], [ %t8615, %fixslow2134 ]
  %t8617 = icmp ne i64 %t8616, 1
  br i1 %t8617, label %then2136, label %else2137
then2136:
  ret i64 257
else2137:
  %t8618 = or i64 %t8607, %t8609
  %t8619 = and i64 %t8618, 7
  %t8620 = icmp eq i64 %t8619, 0
  br i1 %t8620, label %fixfast2138, label %fixslow2139
fixfast2138:
  %t8621 = icmp eq i64 %t8607, %t8609
  %t8622 = select i1 %t8621, i64 257, i64 1
  br label %fixmerge2140
fixslow2139:
  %t8623 = call i64 @rt_num_eq(i64 %t8607, i64 %t8609)
  br label %fixmerge2140
fixmerge2140:
  %t8624 = phi i64 [ %t8622, %fixfast2138 ], [ %t8623, %fixslow2139 ]
  ret i64 %t8624
}

define fastcc i64 @"scheme.base:code:read-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8628 = icmp sge i64 %argc, 0
  br i1 %t8628, label %argok2142, label %arityerr2141
arityerr2141:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.625)
  unreachable
argok2142:
  %t8629 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8629
  %t8630 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8630
  %t8631 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8631
  %t8632 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8632
  %t8633 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8633
  %t8634 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8634
  %t8635 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8635
  %t8636 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8636
  %t8637 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t8638 = load i64, ptr @.sym.slot.627
  %t8639 = icmp eq i64 %t8638, 0
  br i1 %t8639, label %intern2143, label %interned2144
intern2143:
  %t8640 = call i64 @rt_intern(ptr @.str.sym.626)
  store i64 %t8640, ptr @.sym.slot.627
  br label %interned2144
interned2144:
  %t8641 = phi i64 [ %t8638, %argok2142 ], [ %t8640, %intern2143 ]
  %t8642 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8642)
  %t8643 = and i64 %t8642, -8
  %t8644 = inttoptr i64 %t8643 to ptr
  %t8645 = load i64, ptr %t8644
  %t8646 = inttoptr i64 %t8645 to ptr
  %t8647 = call fastcc i64%t8646(i64 %t8642, i64 2, i64 %t8637, i64 %t8641, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8648 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8648)
  %t8649 = and i64 %t8648, -8
  %t8650 = inttoptr i64 %t8649 to ptr
  %t8651 = load i64, ptr %t8650
  %t8652 = inttoptr i64 %t8651 to ptr
  %t8653 = call fastcc i64%t8652(i64 %t8648, i64 1, i64 %t8647, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8654 = icmp ne i64 %t8653, 1
  br i1 %t8654, label %then2145, label %else2146
then2145:
  %t8655 = call i64 @rt_eof_object()
  ret i64 %t8655
else2146:
  %t8656 = call i64 @rt_record_ref(i64 %t8647, i64 24)
  %t8657 = or i64 %t8656, 8
  %t8658 = and i64 %t8657, 7
  %t8659 = icmp eq i64 %t8658, 0
  br i1 %t8659, label %fixfast2147, label %fixslow2148
fixfast2147:
  %t8660 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8656, i64 8)
  %t8661 = extractvalue {i64, i1} %t8660, 0
  %t8662 = extractvalue {i64, i1} %t8660, 1
  br i1 %t8662, label %fixslow2148, label %fixmerge2149
fixslow2148:
  %t8663 = call i64 @rt_add(i64 %t8656, i64 8)
  br label %fixmerge2149
fixmerge2149:
  %t8664 = phi i64 [ %t8661, %fixfast2147 ], [ %t8663, %fixslow2148 ]
  %t8665 = call i64 @rt_record_set(i64 %t8647, i64 24, i64 %t8664)
  %t8666 = call i64 @rt_record_ref(i64 %t8647, i64 16)
  %t8667 = call i64 @rt_bytevector_u8_ref(i64 %t8666, i64 %t8656)
  ret i64 %t8667
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8668 = load i64, ptr @.sym.slot.627
  %t8669 = icmp eq i64 %t8668, 0
  br i1 %t8669, label %intern2150, label %interned2151
intern2150:
  %t8670 = call i64 @rt_intern(ptr @.str.sym.626)
  store i64 %t8670, ptr @.sym.slot.627
  br label %interned2151
interned2151:
  %t8671 = phi i64 [ %t8668, %entry ], [ %t8670, %intern2150 ]
  %t8672 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8672)
  %t8673 = and i64 %t8672, -8
  %t8674 = inttoptr i64 %t8673 to ptr
  %t8675 = load i64, ptr %t8674
  %t8676 = inttoptr i64 %t8675 to ptr
  %t8677 = call fastcc i64%t8676(i64 %t8672, i64 2, i64 2, i64 %t8671, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8678 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8678)
  %t8679 = and i64 %t8678, -8
  %t8680 = inttoptr i64 %t8679 to ptr
  %t8681 = load i64, ptr %t8680
  %t8682 = inttoptr i64 %t8681 to ptr
  %t8683 = call fastcc i64%t8682(i64 %t8678, i64 1, i64 %t8677, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8684 = icmp ne i64 %t8683, 1
  br i1 %t8684, label %then2152, label %else2153
then2152:
  %t8685 = call i64 @rt_eof_object()
  ret i64 %t8685
else2153:
  %t8686 = call i64 @rt_record_ref(i64 %t8677, i64 24)
  %t8687 = or i64 %t8686, 8
  %t8688 = and i64 %t8687, 7
  %t8689 = icmp eq i64 %t8688, 0
  br i1 %t8689, label %fixfast2154, label %fixslow2155
fixfast2154:
  %t8690 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8686, i64 8)
  %t8691 = extractvalue {i64, i1} %t8690, 0
  %t8692 = extractvalue {i64, i1} %t8690, 1
  br i1 %t8692, label %fixslow2155, label %fixmerge2156
fixslow2155:
  %t8693 = call i64 @rt_add(i64 %t8686, i64 8)
  br label %fixmerge2156
fixmerge2156:
  %t8694 = phi i64 [ %t8691, %fixfast2154 ], [ %t8693, %fixslow2155 ]
  %t8695 = call i64 @rt_record_set(i64 %t8677, i64 24, i64 %t8694)
  %t8696 = call i64 @rt_record_ref(i64 %t8677, i64 16)
  %t8697 = call i64 @rt_bytevector_u8_ref(i64 %t8696, i64 %t8686)
  ret i64 %t8697
}

define fastcc i64 @"scheme.base:code:peek-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8701 = icmp sge i64 %argc, 0
  br i1 %t8701, label %argok2158, label %arityerr2157
arityerr2157:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.629)
  unreachable
argok2158:
  %t8702 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8702
  %t8703 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8703
  %t8704 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8704
  %t8705 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8705
  %t8706 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8706
  %t8707 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8707
  %t8708 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8708
  %t8709 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8709
  %t8710 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t8711 = load i64, ptr @.sym.slot.631
  %t8712 = icmp eq i64 %t8711, 0
  br i1 %t8712, label %intern2159, label %interned2160
intern2159:
  %t8713 = call i64 @rt_intern(ptr @.str.sym.630)
  store i64 %t8713, ptr @.sym.slot.631
  br label %interned2160
interned2160:
  %t8714 = phi i64 [ %t8711, %argok2158 ], [ %t8713, %intern2159 ]
  %t8715 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8715)
  %t8716 = and i64 %t8715, -8
  %t8717 = inttoptr i64 %t8716 to ptr
  %t8718 = load i64, ptr %t8717
  %t8719 = inttoptr i64 %t8718 to ptr
  %t8720 = call fastcc i64%t8719(i64 %t8715, i64 2, i64 %t8710, i64 %t8714, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8721 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8721)
  %t8722 = and i64 %t8721, -8
  %t8723 = inttoptr i64 %t8722 to ptr
  %t8724 = load i64, ptr %t8723
  %t8725 = inttoptr i64 %t8724 to ptr
  %t8726 = call fastcc i64%t8725(i64 %t8721, i64 1, i64 %t8720, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8727 = icmp ne i64 %t8726, 1
  br i1 %t8727, label %then2161, label %else2162
then2161:
  %t8728 = call i64 @rt_eof_object()
  ret i64 %t8728
else2162:
  %t8729 = call i64 @rt_record_ref(i64 %t8720, i64 16)
  %t8730 = call i64 @rt_record_ref(i64 %t8720, i64 24)
  %t8731 = call i64 @rt_bytevector_u8_ref(i64 %t8729, i64 %t8730)
  ret i64 %t8731
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cpeek-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8732 = load i64, ptr @.sym.slot.631
  %t8733 = icmp eq i64 %t8732, 0
  br i1 %t8733, label %intern2163, label %interned2164
intern2163:
  %t8734 = call i64 @rt_intern(ptr @.str.sym.630)
  store i64 %t8734, ptr @.sym.slot.631
  br label %interned2164
interned2164:
  %t8735 = phi i64 [ %t8732, %entry ], [ %t8734, %intern2163 ]
  %t8736 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8736)
  %t8737 = and i64 %t8736, -8
  %t8738 = inttoptr i64 %t8737 to ptr
  %t8739 = load i64, ptr %t8738
  %t8740 = inttoptr i64 %t8739 to ptr
  %t8741 = call fastcc i64%t8740(i64 %t8736, i64 2, i64 2, i64 %t8735, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8742 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8742)
  %t8743 = and i64 %t8742, -8
  %t8744 = inttoptr i64 %t8743 to ptr
  %t8745 = load i64, ptr %t8744
  %t8746 = inttoptr i64 %t8745 to ptr
  %t8747 = call fastcc i64%t8746(i64 %t8742, i64 1, i64 %t8741, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8748 = icmp ne i64 %t8747, 1
  br i1 %t8748, label %then2165, label %else2166
then2165:
  %t8749 = call i64 @rt_eof_object()
  ret i64 %t8749
else2166:
  %t8750 = call i64 @rt_record_ref(i64 %t8741, i64 16)
  %t8751 = call i64 @rt_record_ref(i64 %t8741, i64 24)
  %t8752 = call i64 @rt_bytevector_u8_ref(i64 %t8750, i64 %t8751)
  ret i64 %t8752
}

define fastcc i64 @"scheme.base:code:read-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8756 = icmp sge i64 %argc, 1
  br i1 %t8756, label %argok2168, label %arityerr2167
arityerr2167:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.633)
  unreachable
argok2168:
  %t8757 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8757
  %t8758 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8758
  %t8759 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8759
  %t8760 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8760
  %t8761 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8761
  %t8762 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8762
  %t8763 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8763
  %t8764 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8764
  %t8765 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t8766 = load i64, ptr @.sym.slot.635
  %t8767 = icmp eq i64 %t8766, 0
  br i1 %t8767, label %intern2169, label %interned2170
intern2169:
  %t8768 = call i64 @rt_intern(ptr @.str.sym.634)
  store i64 %t8768, ptr @.sym.slot.635
  br label %interned2170
interned2170:
  %t8769 = phi i64 [ %t8766, %argok2168 ], [ %t8768, %intern2169 ]
  %t8770 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8770)
  %t8771 = and i64 %t8770, -8
  %t8772 = inttoptr i64 %t8771 to ptr
  %t8773 = load i64, ptr %t8772
  %t8774 = inttoptr i64 %t8773 to ptr
  %t8775 = call fastcc i64%t8774(i64 %t8770, i64 2, i64 %t8765, i64 %t8769, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8776 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8776)
  %t8777 = and i64 %t8776, -8
  %t8778 = inttoptr i64 %t8777 to ptr
  %t8779 = load i64, ptr %t8778
  %t8780 = inttoptr i64 %t8779 to ptr
  %t8781 = call fastcc i64%t8780(i64 %t8776, i64 1, i64 %t8775, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8782 = icmp ne i64 %t8781, 1
  br i1 %t8782, label %then2171, label %else2172
then2171:
  %t8783 = call i64 @rt_eof_object()
  ret i64 %t8783
else2172:
  %t8784 = call i64 @rt_record_ref(i64 %t8775, i64 16)
  %t8785 = call i64 @rt_record_ref(i64 %t8775, i64 24)
  %t8786 = or i64 %t8785, %a0
  %t8787 = and i64 %t8786, 7
  %t8788 = icmp eq i64 %t8787, 0
  br i1 %t8788, label %fixfast2173, label %fixslow2174
fixfast2173:
  %t8789 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8785, i64 %a0)
  %t8790 = extractvalue {i64, i1} %t8789, 0
  %t8791 = extractvalue {i64, i1} %t8789, 1
  br i1 %t8791, label %fixslow2174, label %fixmerge2175
fixslow2174:
  %t8792 = call i64 @rt_add(i64 %t8785, i64 %a0)
  br label %fixmerge2175
fixmerge2175:
  %t8793 = phi i64 [ %t8790, %fixfast2173 ], [ %t8792, %fixslow2174 ]
  %t8794 = call i64 @rt_bytevector_length(i64 %t8784)
  %t8795 = load i64, ptr @"scheme.base:min"
  call void @rt_check_callable(i64 %t8795)
  %t8796 = and i64 %t8795, -8
  %t8797 = inttoptr i64 %t8796 to ptr
  %t8798 = load i64, ptr %t8797
  %t8799 = inttoptr i64 %t8798 to ptr
  %t8800 = call fastcc i64%t8799(i64 %t8795, i64 2, i64 %t8793, i64 %t8794, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8801 = call i64 @rt_record_set(i64 %t8775, i64 24, i64 %t8800)
  %t8802 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t8802)
  %t8803 = and i64 %t8802, -8
  %t8804 = inttoptr i64 %t8803 to ptr
  %t8805 = load i64, ptr %t8804
  %t8806 = inttoptr i64 %t8805 to ptr
  %t8807 = musttail call fastcc i64 %t8806(i64 %t8802, i64 3, i64 %t8784, i64 %t8785, i64 %t8800, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8807
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8808 = load i64, ptr @.sym.slot.635
  %t8809 = icmp eq i64 %t8808, 0
  br i1 %t8809, label %intern2176, label %interned2177
intern2176:
  %t8810 = call i64 @rt_intern(ptr @.str.sym.634)
  store i64 %t8810, ptr @.sym.slot.635
  br label %interned2177
interned2177:
  %t8811 = phi i64 [ %t8808, %entry ], [ %t8810, %intern2176 ]
  %t8812 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8812)
  %t8813 = and i64 %t8812, -8
  %t8814 = inttoptr i64 %t8813 to ptr
  %t8815 = load i64, ptr %t8814
  %t8816 = inttoptr i64 %t8815 to ptr
  %t8817 = call fastcc i64%t8816(i64 %t8812, i64 2, i64 2, i64 %t8811, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8818 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8818)
  %t8819 = and i64 %t8818, -8
  %t8820 = inttoptr i64 %t8819 to ptr
  %t8821 = load i64, ptr %t8820
  %t8822 = inttoptr i64 %t8821 to ptr
  %t8823 = call fastcc i64%t8822(i64 %t8818, i64 1, i64 %t8817, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8824 = icmp ne i64 %t8823, 1
  br i1 %t8824, label %then2178, label %else2179
then2178:
  %t8825 = call i64 @rt_eof_object()
  ret i64 %t8825
else2179:
  %t8826 = call i64 @rt_record_ref(i64 %t8817, i64 16)
  %t8827 = call i64 @rt_record_ref(i64 %t8817, i64 24)
  %t8828 = or i64 %t8827, %a0
  %t8829 = and i64 %t8828, 7
  %t8830 = icmp eq i64 %t8829, 0
  br i1 %t8830, label %fixfast2180, label %fixslow2181
fixfast2180:
  %t8831 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8827, i64 %a0)
  %t8832 = extractvalue {i64, i1} %t8831, 0
  %t8833 = extractvalue {i64, i1} %t8831, 1
  br i1 %t8833, label %fixslow2181, label %fixmerge2182
fixslow2181:
  %t8834 = call i64 @rt_add(i64 %t8827, i64 %a0)
  br label %fixmerge2182
fixmerge2182:
  %t8835 = phi i64 [ %t8832, %fixfast2180 ], [ %t8834, %fixslow2181 ]
  %t8836 = call i64 @rt_bytevector_length(i64 %t8826)
  %t8837 = load i64, ptr @"scheme.base:min"
  call void @rt_check_callable(i64 %t8837)
  %t8838 = and i64 %t8837, -8
  %t8839 = inttoptr i64 %t8838 to ptr
  %t8840 = load i64, ptr %t8839
  %t8841 = inttoptr i64 %t8840 to ptr
  %t8842 = call fastcc i64%t8841(i64 %t8837, i64 2, i64 %t8835, i64 %t8836, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8843 = call i64 @rt_record_set(i64 %t8817, i64 24, i64 %t8842)
  %t8844 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t8844)
  %t8845 = and i64 %t8844, -8
  %t8846 = inttoptr i64 %t8845 to ptr
  %t8847 = load i64, ptr %t8846
  %t8848 = inttoptr i64 %t8847 to ptr
  %t8849 = musttail call fastcc i64 %t8848(i64 %t8844, i64 3, i64 %t8826, i64 %t8827, i64 %t8842, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8849
}

define fastcc i64 @"scheme.base:code:read-bytevector!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8853 = icmp sge i64 %argc, 1
  br i1 %t8853, label %argok2184, label %arityerr2183
arityerr2183:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.637)
  unreachable
argok2184:
  %t8854 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8854
  %t8855 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8855
  %t8856 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8856
  %t8857 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8857
  %t8858 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8858
  %t8859 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8859
  %t8860 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8860
  %t8861 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8861
  %t8862 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t8863 = call i64 @rt_pair_p(i64 %t8862)
  %t8864 = icmp ne i64 %t8863, 1
  br i1 %t8864, label %then2185, label %else2186
then2185:
  %t8865 = call i64 @rt_car(i64 %t8862)
  %t8866 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t8866)
  %t8867 = and i64 %t8866, -8
  %t8868 = inttoptr i64 %t8867 to ptr
  %t8869 = load i64, ptr %t8868
  %t8870 = inttoptr i64 %t8869 to ptr
  %t8871 = call fastcc i64%t8870(i64 %t8866, i64 1, i64 %t8865, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2187
else2186:
  br label %merge2187
merge2187:
  %t8872 = phi i64 [ %t8871, %then2185 ], [ 2, %else2186 ]
  %t8873 = load i64, ptr @.sym.slot.639
  %t8874 = icmp eq i64 %t8873, 0
  br i1 %t8874, label %intern2188, label %interned2189
intern2188:
  %t8875 = call i64 @rt_intern(ptr @.str.sym.638)
  store i64 %t8875, ptr @.sym.slot.639
  br label %interned2189
interned2189:
  %t8876 = phi i64 [ %t8873, %merge2187 ], [ %t8875, %intern2188 ]
  %t8877 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8877)
  %t8878 = and i64 %t8877, -8
  %t8879 = inttoptr i64 %t8878 to ptr
  %t8880 = load i64, ptr %t8879
  %t8881 = inttoptr i64 %t8880 to ptr
  %t8882 = call fastcc i64%t8881(i64 %t8877, i64 2, i64 %t8872, i64 %t8876, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8883 = load i64, ptr @.sym.slot.639
  %t8884 = icmp eq i64 %t8883, 0
  br i1 %t8884, label %intern2190, label %interned2191
intern2190:
  %t8885 = call i64 @rt_intern(ptr @.str.sym.638)
  store i64 %t8885, ptr @.sym.slot.639
  br label %interned2191
interned2191:
  %t8886 = phi i64 [ %t8883, %interned2189 ], [ %t8885, %intern2190 ]
  %t8887 = load i64, ptr @"scheme.base:%byte-range"
  call void @rt_check_callable(i64 %t8887)
  %t8888 = and i64 %t8887, -8
  %t8889 = inttoptr i64 %t8888 to ptr
  %t8890 = load i64, ptr %t8889
  %t8891 = inttoptr i64 %t8890 to ptr
  %t8892 = call fastcc i64%t8891(i64 %t8887, i64 3, i64 %t8886, i64 %a0, i64 %t8862, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8893 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8893)
  %t8894 = and i64 %t8893, -8
  %t8895 = inttoptr i64 %t8894 to ptr
  %t8896 = load i64, ptr %t8895
  %t8897 = inttoptr i64 %t8896 to ptr
  %t8898 = call fastcc i64%t8897(i64 %t8893, i64 1, i64 %t8882, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8899 = icmp ne i64 %t8898, 1
  br i1 %t8899, label %then2192, label %else2193
then2192:
  %t8900 = call i64 @rt_car(i64 %t8892)
  %t8901 = call i64 @rt_cdr(i64 %t8892)
  %t8902 = or i64 %t8900, %t8901
  %t8903 = and i64 %t8902, 7
  %t8904 = icmp eq i64 %t8903, 0
  br i1 %t8904, label %fixfast2195, label %fixslow2196
fixfast2195:
  %t8905 = icmp slt i64 %t8900, %t8901
  %t8906 = select i1 %t8905, i64 257, i64 1
  br label %fixmerge2197
fixslow2196:
  %t8907 = call i64 @rt_lt(i64 %t8900, i64 %t8901)
  br label %fixmerge2197
fixmerge2197:
  %t8908 = phi i64 [ %t8906, %fixfast2195 ], [ %t8907, %fixslow2196 ]
  br label %merge2194
else2193:
  br label %merge2194
merge2194:
  %t8909 = phi i64 [ %t8908, %fixmerge2197 ], [ 1, %else2193 ]
  %t8910 = icmp ne i64 %t8909, 1
  br i1 %t8910, label %then2198, label %else2199
then2198:
  %t8911 = call i64 @rt_eof_object()
  ret i64 %t8911
else2199:
  %t8912 = call i64 @rt_record_ref(i64 %t8882, i64 16)
  %t8913 = call i64 @rt_record_ref(i64 %t8882, i64 24)
  %t8914 = call i64 @rt_cdr(i64 %t8892)
  %t8915 = call i64 @rt_car(i64 %t8892)
  %t8916 = or i64 %t8914, %t8915
  %t8917 = and i64 %t8916, 7
  %t8918 = icmp eq i64 %t8917, 0
  br i1 %t8918, label %fixfast2200, label %fixslow2201
fixfast2200:
  %t8919 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t8914, i64 %t8915)
  %t8920 = extractvalue {i64, i1} %t8919, 0
  %t8921 = extractvalue {i64, i1} %t8919, 1
  br i1 %t8921, label %fixslow2201, label %fixmerge2202
fixslow2201:
  %t8922 = call i64 @rt_sub(i64 %t8914, i64 %t8915)
  br label %fixmerge2202
fixmerge2202:
  %t8923 = phi i64 [ %t8920, %fixfast2200 ], [ %t8922, %fixslow2201 ]
  %t8924 = call i64 @rt_bytevector_length(i64 %t8912)
  %t8925 = or i64 %t8924, %t8913
  %t8926 = and i64 %t8925, 7
  %t8927 = icmp eq i64 %t8926, 0
  br i1 %t8927, label %fixfast2203, label %fixslow2204
fixfast2203:
  %t8928 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t8924, i64 %t8913)
  %t8929 = extractvalue {i64, i1} %t8928, 0
  %t8930 = extractvalue {i64, i1} %t8928, 1
  br i1 %t8930, label %fixslow2204, label %fixmerge2205
fixslow2204:
  %t8931 = call i64 @rt_sub(i64 %t8924, i64 %t8913)
  br label %fixmerge2205
fixmerge2205:
  %t8932 = phi i64 [ %t8929, %fixfast2203 ], [ %t8931, %fixslow2204 ]
  %t8933 = load i64, ptr @"scheme.base:min"
  call void @rt_check_callable(i64 %t8933)
  %t8934 = and i64 %t8933, -8
  %t8935 = inttoptr i64 %t8934 to ptr
  %t8936 = load i64, ptr %t8935
  %t8937 = inttoptr i64 %t8936 to ptr
  %t8938 = call fastcc i64%t8937(i64 %t8933, i64 2, i64 %t8923, i64 %t8932, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8939 = call i64 @rt_car(i64 %t8892)
  %t8940 = or i64 %t8913, %t8938
  %t8941 = and i64 %t8940, 7
  %t8942 = icmp eq i64 %t8941, 0
  br i1 %t8942, label %fixfast2206, label %fixslow2207
fixfast2206:
  %t8943 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8913, i64 %t8938)
  %t8944 = extractvalue {i64, i1} %t8943, 0
  %t8945 = extractvalue {i64, i1} %t8943, 1
  br i1 %t8945, label %fixslow2207, label %fixmerge2208
fixslow2207:
  %t8946 = call i64 @rt_add(i64 %t8913, i64 %t8938)
  br label %fixmerge2208
fixmerge2208:
  %t8947 = phi i64 [ %t8944, %fixfast2206 ], [ %t8946, %fixslow2207 ]
  %t8948 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t8948)
  %t8949 = and i64 %t8948, -8
  %t8950 = inttoptr i64 %t8949 to ptr
  %t8951 = load i64, ptr %t8950
  %t8952 = inttoptr i64 %t8951 to ptr
  %t8953 = call fastcc i64%t8952(i64 %t8948, i64 5, i64 %a0, i64 %t8939, i64 %t8912, i64 %t8913, i64 %t8947, i64 0, i64 0, i64 0, ptr null)
  %t8954 = or i64 %t8913, %t8938
  %t8955 = and i64 %t8954, 7
  %t8956 = icmp eq i64 %t8955, 0
  br i1 %t8956, label %fixfast2209, label %fixslow2210
fixfast2209:
  %t8957 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8913, i64 %t8938)
  %t8958 = extractvalue {i64, i1} %t8957, 0
  %t8959 = extractvalue {i64, i1} %t8957, 1
  br i1 %t8959, label %fixslow2210, label %fixmerge2211
fixslow2210:
  %t8960 = call i64 @rt_add(i64 %t8913, i64 %t8938)
  br label %fixmerge2211
fixmerge2211:
  %t8961 = phi i64 [ %t8958, %fixfast2209 ], [ %t8960, %fixslow2210 ]
  %t8962 = call i64 @rt_record_set(i64 %t8882, i64 24, i64 %t8961)
  ret i64 %t8938
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-bytevector!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8963 = call i64 @rt_pair_p(i64 2)
  %t8964 = icmp ne i64 %t8963, 1
  br i1 %t8964, label %then2212, label %else2213
then2212:
  %t8965 = call i64 @rt_car(i64 2)
  %t8966 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t8966)
  %t8967 = and i64 %t8966, -8
  %t8968 = inttoptr i64 %t8967 to ptr
  %t8969 = load i64, ptr %t8968
  %t8970 = inttoptr i64 %t8969 to ptr
  %t8971 = call fastcc i64%t8970(i64 %t8966, i64 1, i64 %t8965, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2214
else2213:
  br label %merge2214
merge2214:
  %t8972 = phi i64 [ %t8971, %then2212 ], [ 2, %else2213 ]
  %t8973 = load i64, ptr @.sym.slot.639
  %t8974 = icmp eq i64 %t8973, 0
  br i1 %t8974, label %intern2215, label %interned2216
intern2215:
  %t8975 = call i64 @rt_intern(ptr @.str.sym.638)
  store i64 %t8975, ptr @.sym.slot.639
  br label %interned2216
interned2216:
  %t8976 = phi i64 [ %t8973, %merge2214 ], [ %t8975, %intern2215 ]
  %t8977 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8977)
  %t8978 = and i64 %t8977, -8
  %t8979 = inttoptr i64 %t8978 to ptr
  %t8980 = load i64, ptr %t8979
  %t8981 = inttoptr i64 %t8980 to ptr
  %t8982 = call fastcc i64%t8981(i64 %t8977, i64 2, i64 %t8972, i64 %t8976, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8983 = load i64, ptr @.sym.slot.639
  %t8984 = icmp eq i64 %t8983, 0
  br i1 %t8984, label %intern2217, label %interned2218
intern2217:
  %t8985 = call i64 @rt_intern(ptr @.str.sym.638)
  store i64 %t8985, ptr @.sym.slot.639
  br label %interned2218
interned2218:
  %t8986 = phi i64 [ %t8983, %interned2216 ], [ %t8985, %intern2217 ]
  %t8987 = load i64, ptr @"scheme.base:%byte-range"
  call void @rt_check_callable(i64 %t8987)
  %t8988 = and i64 %t8987, -8
  %t8989 = inttoptr i64 %t8988 to ptr
  %t8990 = load i64, ptr %t8989
  %t8991 = inttoptr i64 %t8990 to ptr
  %t8992 = call fastcc i64%t8991(i64 %t8987, i64 3, i64 %t8986, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8993 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8993)
  %t8994 = and i64 %t8993, -8
  %t8995 = inttoptr i64 %t8994 to ptr
  %t8996 = load i64, ptr %t8995
  %t8997 = inttoptr i64 %t8996 to ptr
  %t8998 = call fastcc i64%t8997(i64 %t8993, i64 1, i64 %t8982, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8999 = icmp ne i64 %t8998, 1
  br i1 %t8999, label %then2219, label %else2220
then2219:
  %t9000 = call i64 @rt_car(i64 %t8992)
  %t9001 = call i64 @rt_cdr(i64 %t8992)
  %t9002 = or i64 %t9000, %t9001
  %t9003 = and i64 %t9002, 7
  %t9004 = icmp eq i64 %t9003, 0
  br i1 %t9004, label %fixfast2222, label %fixslow2223
fixfast2222:
  %t9005 = icmp slt i64 %t9000, %t9001
  %t9006 = select i1 %t9005, i64 257, i64 1
  br label %fixmerge2224
fixslow2223:
  %t9007 = call i64 @rt_lt(i64 %t9000, i64 %t9001)
  br label %fixmerge2224
fixmerge2224:
  %t9008 = phi i64 [ %t9006, %fixfast2222 ], [ %t9007, %fixslow2223 ]
  br label %merge2221
else2220:
  br label %merge2221
merge2221:
  %t9009 = phi i64 [ %t9008, %fixmerge2224 ], [ 1, %else2220 ]
  %t9010 = icmp ne i64 %t9009, 1
  br i1 %t9010, label %then2225, label %else2226
then2225:
  %t9011 = call i64 @rt_eof_object()
  ret i64 %t9011
else2226:
  %t9012 = call i64 @rt_record_ref(i64 %t8982, i64 16)
  %t9013 = call i64 @rt_record_ref(i64 %t8982, i64 24)
  %t9014 = call i64 @rt_cdr(i64 %t8992)
  %t9015 = call i64 @rt_car(i64 %t8992)
  %t9016 = or i64 %t9014, %t9015
  %t9017 = and i64 %t9016, 7
  %t9018 = icmp eq i64 %t9017, 0
  br i1 %t9018, label %fixfast2227, label %fixslow2228
fixfast2227:
  %t9019 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t9014, i64 %t9015)
  %t9020 = extractvalue {i64, i1} %t9019, 0
  %t9021 = extractvalue {i64, i1} %t9019, 1
  br i1 %t9021, label %fixslow2228, label %fixmerge2229
fixslow2228:
  %t9022 = call i64 @rt_sub(i64 %t9014, i64 %t9015)
  br label %fixmerge2229
fixmerge2229:
  %t9023 = phi i64 [ %t9020, %fixfast2227 ], [ %t9022, %fixslow2228 ]
  %t9024 = call i64 @rt_bytevector_length(i64 %t9012)
  %t9025 = or i64 %t9024, %t9013
  %t9026 = and i64 %t9025, 7
  %t9027 = icmp eq i64 %t9026, 0
  br i1 %t9027, label %fixfast2230, label %fixslow2231
fixfast2230:
  %t9028 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t9024, i64 %t9013)
  %t9029 = extractvalue {i64, i1} %t9028, 0
  %t9030 = extractvalue {i64, i1} %t9028, 1
  br i1 %t9030, label %fixslow2231, label %fixmerge2232
fixslow2231:
  %t9031 = call i64 @rt_sub(i64 %t9024, i64 %t9013)
  br label %fixmerge2232
fixmerge2232:
  %t9032 = phi i64 [ %t9029, %fixfast2230 ], [ %t9031, %fixslow2231 ]
  %t9033 = load i64, ptr @"scheme.base:min"
  call void @rt_check_callable(i64 %t9033)
  %t9034 = and i64 %t9033, -8
  %t9035 = inttoptr i64 %t9034 to ptr
  %t9036 = load i64, ptr %t9035
  %t9037 = inttoptr i64 %t9036 to ptr
  %t9038 = call fastcc i64%t9037(i64 %t9033, i64 2, i64 %t9023, i64 %t9032, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9039 = call i64 @rt_car(i64 %t8992)
  %t9040 = or i64 %t9013, %t9038
  %t9041 = and i64 %t9040, 7
  %t9042 = icmp eq i64 %t9041, 0
  br i1 %t9042, label %fixfast2233, label %fixslow2234
fixfast2233:
  %t9043 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9013, i64 %t9038)
  %t9044 = extractvalue {i64, i1} %t9043, 0
  %t9045 = extractvalue {i64, i1} %t9043, 1
  br i1 %t9045, label %fixslow2234, label %fixmerge2235
fixslow2234:
  %t9046 = call i64 @rt_add(i64 %t9013, i64 %t9038)
  br label %fixmerge2235
fixmerge2235:
  %t9047 = phi i64 [ %t9044, %fixfast2233 ], [ %t9046, %fixslow2234 ]
  %t9048 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t9048)
  %t9049 = and i64 %t9048, -8
  %t9050 = inttoptr i64 %t9049 to ptr
  %t9051 = load i64, ptr %t9050
  %t9052 = inttoptr i64 %t9051 to ptr
  %t9053 = call fastcc i64%t9052(i64 %t9048, i64 5, i64 %a0, i64 %t9039, i64 %t9012, i64 %t9013, i64 %t9047, i64 0, i64 0, i64 0, ptr null)
  %t9054 = or i64 %t9013, %t9038
  %t9055 = and i64 %t9054, 7
  %t9056 = icmp eq i64 %t9055, 0
  br i1 %t9056, label %fixfast2236, label %fixslow2237
fixfast2236:
  %t9057 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9013, i64 %t9038)
  %t9058 = extractvalue {i64, i1} %t9057, 0
  %t9059 = extractvalue {i64, i1} %t9057, 1
  br i1 %t9059, label %fixslow2237, label %fixmerge2238
fixslow2237:
  %t9060 = call i64 @rt_add(i64 %t9013, i64 %t9038)
  br label %fixmerge2238
fixmerge2238:
  %t9061 = phi i64 [ %t9058, %fixfast2236 ], [ %t9060, %fixslow2237 ]
  %t9062 = call i64 @rt_record_set(i64 %t8982, i64 24, i64 %t9061)
  ret i64 %t9038
}

define fastcc i64 @"scheme.base:code:%byte-reserve!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9066 = icmp eq i64 %argc, 2
  br i1 %t9066, label %argok2240, label %arityerr2239
arityerr2239:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.641)
  unreachable
argok2240:
  %t9067 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t9068 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t9069 = or i64 %t9068, %a1
  %t9070 = and i64 %t9069, 7
  %t9071 = icmp eq i64 %t9070, 0
  br i1 %t9071, label %fixfast2241, label %fixslow2242
fixfast2241:
  %t9072 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9068, i64 %a1)
  %t9073 = extractvalue {i64, i1} %t9072, 0
  %t9074 = extractvalue {i64, i1} %t9072, 1
  br i1 %t9074, label %fixslow2242, label %fixmerge2243
fixslow2242:
  %t9075 = call i64 @rt_add(i64 %t9068, i64 %a1)
  br label %fixmerge2243
fixmerge2243:
  %t9076 = phi i64 [ %t9073, %fixfast2241 ], [ %t9075, %fixslow2242 ]
  %t9077 = call i64 @rt_bytevector_length(i64 %t9067)
  %t9078 = or i64 %t9077, %t9076
  %t9079 = and i64 %t9078, 7
  %t9080 = icmp eq i64 %t9079, 0
  br i1 %t9080, label %fixfast2244, label %fixslow2245
fixfast2244:
  %t9081 = icmp slt i64 %t9077, %t9076
  %t9082 = select i1 %t9081, i64 257, i64 1
  br label %fixmerge2246
fixslow2245:
  %t9083 = call i64 @rt_lt(i64 %t9077, i64 %t9076)
  br label %fixmerge2246
fixmerge2246:
  %t9084 = phi i64 [ %t9082, %fixfast2244 ], [ %t9083, %fixslow2245 ]
  %t9085 = icmp ne i64 %t9084, 1
  br i1 %t9085, label %then2247, label %else2248
then2247:
  %t9086 = call i64 @rt_bytevector_length(i64 %t9067)
  %t9087 = or i64 16, %t9086
  %t9088 = and i64 %t9087, 7
  %t9089 = icmp eq i64 %t9088, 0
  br i1 %t9089, label %fixfast2249, label %fixslow2250
fixfast2249:
  %t9090 = ashr i64 16, 3
  %t9091 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t9090, i64 %t9086)
  %t9092 = extractvalue {i64, i1} %t9091, 0
  %t9093 = extractvalue {i64, i1} %t9091, 1
  br i1 %t9093, label %fixslow2250, label %fixmerge2251
fixslow2250:
  %t9094 = call i64 @rt_mul(i64 16, i64 %t9086)
  br label %fixmerge2251
fixmerge2251:
  %t9095 = phi i64 [ %t9092, %fixfast2249 ], [ %t9094, %fixslow2250 ]
  %t9096 = load i64, ptr @"scheme.base:max"
  call void @rt_check_callable(i64 %t9096)
  %t9097 = and i64 %t9096, -8
  %t9098 = inttoptr i64 %t9097 to ptr
  %t9099 = load i64, ptr %t9098
  %t9100 = inttoptr i64 %t9099 to ptr
  %t9101 = call fastcc i64%t9100(i64 %t9096, i64 2, i64 %t9076, i64 %t9095, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9102 = call i64 @rt_make_bytevector(i64 %t9101, i64 0)
  %t9103 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t9103)
  %t9104 = and i64 %t9103, -8
  %t9105 = inttoptr i64 %t9104 to ptr
  %t9106 = load i64, ptr %t9105
  %t9107 = inttoptr i64 %t9106 to ptr
  %t9108 = call fastcc i64%t9107(i64 %t9103, i64 5, i64 %t9102, i64 0, i64 %t9067, i64 0, i64 %t9068, i64 0, i64 0, i64 0, ptr null)
  %t9109 = call i64 @rt_record_set(i64 %a0, i64 16, i64 %t9102)
  ret i64 %t9109
else2248:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:write-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9113 = icmp sge i64 %argc, 1
  br i1 %t9113, label %argok2253, label %arityerr2252
arityerr2252:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.643)
  unreachable
argok2253:
  %t9114 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9114
  %t9115 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9115
  %t9116 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9116
  %t9117 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9117
  %t9118 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9118
  %t9119 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9119
  %t9120 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9120
  %t9121 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9121
  %t9122 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t9123 = load i64, ptr @.sym.slot.645
  %t9124 = icmp eq i64 %t9123, 0
  br i1 %t9124, label %intern2254, label %interned2255
intern2254:
  %t9125 = call i64 @rt_intern(ptr @.str.sym.644)
  store i64 %t9125, ptr @.sym.slot.645
  br label %interned2255
interned2255:
  %t9126 = phi i64 [ %t9123, %argok2253 ], [ %t9125, %intern2254 ]
  %t9127 = load i64, ptr @"scheme.base:%binary-output-arg"
  call void @rt_check_callable(i64 %t9127)
  %t9128 = and i64 %t9127, -8
  %t9129 = inttoptr i64 %t9128 to ptr
  %t9130 = load i64, ptr %t9129
  %t9131 = inttoptr i64 %t9130 to ptr
  %t9132 = call fastcc i64%t9131(i64 %t9127, i64 2, i64 %t9122, i64 %t9126, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9133 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t9133)
  %t9134 = and i64 %t9133, -8
  %t9135 = inttoptr i64 %t9134 to ptr
  %t9136 = load i64, ptr %t9135
  %t9137 = inttoptr i64 %t9136 to ptr
  %t9138 = call fastcc i64%t9137(i64 %t9133, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9139 = icmp ne i64 %t9138, 1
  br i1 %t9139, label %then2256, label %else2257
then2256:
  %t9140 = or i64 0, %a0
  %t9141 = and i64 %t9140, 7
  %t9142 = icmp eq i64 %t9141, 0
  br i1 %t9142, label %fixfast2259, label %fixslow2260
fixfast2259:
  %t9143 = icmp slt i64 0, %a0
  %t9144 = select i1 %t9143, i64 257, i64 1
  br label %fixmerge2261
fixslow2260:
  %t9145 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge2261
fixmerge2261:
  %t9146 = phi i64 [ %t9144, %fixfast2259 ], [ %t9145, %fixslow2260 ]
  %t9147 = icmp ne i64 %t9146, 1
  br i1 %t9147, label %then2262, label %else2263
then2262:
  br label %merge2264
else2263:
  %t9148 = or i64 0, %a0
  %t9149 = and i64 %t9148, 7
  %t9150 = icmp eq i64 %t9149, 0
  br i1 %t9150, label %fixfast2265, label %fixslow2266
fixfast2265:
  %t9151 = icmp eq i64 0, %a0
  %t9152 = select i1 %t9151, i64 257, i64 1
  br label %fixmerge2267
fixslow2266:
  %t9153 = call i64 @rt_num_eq(i64 0, i64 %a0)
  br label %fixmerge2267
fixmerge2267:
  %t9154 = phi i64 [ %t9152, %fixfast2265 ], [ %t9153, %fixslow2266 ]
  br label %merge2264
merge2264:
  %t9155 = phi i64 [ 257, %then2262 ], [ %t9154, %fixmerge2267 ]
  %t9156 = icmp ne i64 %t9155, 1
  br i1 %t9156, label %then2268, label %else2269
then2268:
  %t9157 = or i64 %a0, 2040
  %t9158 = and i64 %t9157, 7
  %t9159 = icmp eq i64 %t9158, 0
  br i1 %t9159, label %fixfast2271, label %fixslow2272
fixfast2271:
  %t9160 = icmp slt i64 %a0, 2040
  %t9161 = select i1 %t9160, i64 257, i64 1
  br label %fixmerge2273
fixslow2272:
  %t9162 = call i64 @rt_lt(i64 %a0, i64 2040)
  br label %fixmerge2273
fixmerge2273:
  %t9163 = phi i64 [ %t9161, %fixfast2271 ], [ %t9162, %fixslow2272 ]
  %t9164 = icmp ne i64 %t9163, 1
  br i1 %t9164, label %then2274, label %else2275
then2274:
  br label %merge2276
else2275:
  %t9165 = or i64 %a0, 2040
  %t9166 = and i64 %t9165, 7
  %t9167 = icmp eq i64 %t9166, 0
  br i1 %t9167, label %fixfast2277, label %fixslow2278
fixfast2277:
  %t9168 = icmp eq i64 %a0, 2040
  %t9169 = select i1 %t9168, i64 257, i64 1
  br label %fixmerge2279
fixslow2278:
  %t9170 = call i64 @rt_num_eq(i64 %a0, i64 2040)
  br label %fixmerge2279
fixmerge2279:
  %t9171 = phi i64 [ %t9169, %fixfast2277 ], [ %t9170, %fixslow2278 ]
  br label %merge2276
merge2276:
  %t9172 = phi i64 [ 257, %then2274 ], [ %t9171, %fixmerge2279 ]
  br label %merge2270
else2269:
  br label %merge2270
merge2270:
  %t9173 = phi i64 [ %t9172, %merge2276 ], [ 1, %else2269 ]
  br label %merge2258
else2257:
  br label %merge2258
merge2258:
  %t9174 = phi i64 [ %t9173, %merge2270 ], [ 1, %else2257 ]
  %t9175 = call i64 @rt_not(i64 %t9174)
  %t9176 = icmp ne i64 %t9175, 1
  br i1 %t9176, label %then2280, label %else2281
then2280:
  %t9177 = load i64, ptr @.sym.slot.645
  %t9178 = icmp eq i64 %t9177, 0
  br i1 %t9178, label %intern2283, label %interned2284
intern2283:
  %t9179 = call i64 @rt_intern(ptr @.str.sym.644)
  store i64 %t9179, ptr @.sym.slot.645
  br label %interned2284
interned2284:
  %t9180 = phi i64 [ %t9177, %then2280 ], [ %t9179, %intern2283 ]
  %t9181 = call i64 @rt_make_string(ptr @.str.lit.646, i64 10)
  %t9182 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9182)
  %t9183 = and i64 %t9182, -8
  %t9184 = inttoptr i64 %t9183 to ptr
  %t9185 = load i64, ptr %t9184
  %t9186 = inttoptr i64 %t9185 to ptr
  %t9187 = call fastcc i64%t9186(i64 %t9182, i64 3, i64 %t9180, i64 %t9181, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2282
else2281:
  br label %merge2282
merge2282:
  %t9188 = phi i64 [ %t9187, %interned2284 ], [ 17, %else2281 ]
  %t9189 = load i64, ptr @"scheme.base:%byte-reserve!"
  call void @rt_check_callable(i64 %t9189)
  %t9190 = and i64 %t9189, -8
  %t9191 = inttoptr i64 %t9190 to ptr
  %t9192 = load i64, ptr %t9191
  %t9193 = inttoptr i64 %t9192 to ptr
  %t9194 = call fastcc i64%t9193(i64 %t9189, i64 2, i64 %t9132, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9195 = call i64 @rt_record_ref(i64 %t9132, i64 16)
  %t9196 = call i64 @rt_record_ref(i64 %t9132, i64 24)
  %t9197 = call i64 @rt_bytevector_u8_set(i64 %t9195, i64 %t9196, i64 %a0)
  %t9198 = call i64 @rt_record_ref(i64 %t9132, i64 24)
  %t9199 = or i64 %t9198, 8
  %t9200 = and i64 %t9199, 7
  %t9201 = icmp eq i64 %t9200, 0
  br i1 %t9201, label %fixfast2285, label %fixslow2286
fixfast2285:
  %t9202 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9198, i64 8)
  %t9203 = extractvalue {i64, i1} %t9202, 0
  %t9204 = extractvalue {i64, i1} %t9202, 1
  br i1 %t9204, label %fixslow2286, label %fixmerge2287
fixslow2286:
  %t9205 = call i64 @rt_add(i64 %t9198, i64 8)
  br label %fixmerge2287
fixmerge2287:
  %t9206 = phi i64 [ %t9203, %fixfast2285 ], [ %t9205, %fixslow2286 ]
  %t9207 = call i64 @rt_record_set(i64 %t9132, i64 24, i64 %t9206)
  ret i64 %t9207
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cwrite-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9208 = load i64, ptr @.sym.slot.645
  %t9209 = icmp eq i64 %t9208, 0
  br i1 %t9209, label %intern2288, label %interned2289
intern2288:
  %t9210 = call i64 @rt_intern(ptr @.str.sym.644)
  store i64 %t9210, ptr @.sym.slot.645
  br label %interned2289
interned2289:
  %t9211 = phi i64 [ %t9208, %entry ], [ %t9210, %intern2288 ]
  %t9212 = load i64, ptr @"scheme.base:%binary-output-arg"
  call void @rt_check_callable(i64 %t9212)
  %t9213 = and i64 %t9212, -8
  %t9214 = inttoptr i64 %t9213 to ptr
  %t9215 = load i64, ptr %t9214
  %t9216 = inttoptr i64 %t9215 to ptr
  %t9217 = call fastcc i64%t9216(i64 %t9212, i64 2, i64 2, i64 %t9211, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9218 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t9218)
  %t9219 = and i64 %t9218, -8
  %t9220 = inttoptr i64 %t9219 to ptr
  %t9221 = load i64, ptr %t9220
  %t9222 = inttoptr i64 %t9221 to ptr
  %t9223 = call fastcc i64%t9222(i64 %t9218, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9224 = icmp ne i64 %t9223, 1
  br i1 %t9224, label %then2290, label %else2291
then2290:
  %t9225 = or i64 0, %a0
  %t9226 = and i64 %t9225, 7
  %t9227 = icmp eq i64 %t9226, 0
  br i1 %t9227, label %fixfast2293, label %fixslow2294
fixfast2293:
  %t9228 = icmp slt i64 0, %a0
  %t9229 = select i1 %t9228, i64 257, i64 1
  br label %fixmerge2295
fixslow2294:
  %t9230 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge2295
fixmerge2295:
  %t9231 = phi i64 [ %t9229, %fixfast2293 ], [ %t9230, %fixslow2294 ]
  %t9232 = icmp ne i64 %t9231, 1
  br i1 %t9232, label %then2296, label %else2297
then2296:
  br label %merge2298
else2297:
  %t9233 = or i64 0, %a0
  %t9234 = and i64 %t9233, 7
  %t9235 = icmp eq i64 %t9234, 0
  br i1 %t9235, label %fixfast2299, label %fixslow2300
fixfast2299:
  %t9236 = icmp eq i64 0, %a0
  %t9237 = select i1 %t9236, i64 257, i64 1
  br label %fixmerge2301
fixslow2300:
  %t9238 = call i64 @rt_num_eq(i64 0, i64 %a0)
  br label %fixmerge2301
fixmerge2301:
  %t9239 = phi i64 [ %t9237, %fixfast2299 ], [ %t9238, %fixslow2300 ]
  br label %merge2298
merge2298:
  %t9240 = phi i64 [ 257, %then2296 ], [ %t9239, %fixmerge2301 ]
  %t9241 = icmp ne i64 %t9240, 1
  br i1 %t9241, label %then2302, label %else2303
then2302:
  %t9242 = or i64 %a0, 2040
  %t9243 = and i64 %t9242, 7
  %t9244 = icmp eq i64 %t9243, 0
  br i1 %t9244, label %fixfast2305, label %fixslow2306
fixfast2305:
  %t9245 = icmp slt i64 %a0, 2040
  %t9246 = select i1 %t9245, i64 257, i64 1
  br label %fixmerge2307
fixslow2306:
  %t9247 = call i64 @rt_lt(i64 %a0, i64 2040)
  br label %fixmerge2307
fixmerge2307:
  %t9248 = phi i64 [ %t9246, %fixfast2305 ], [ %t9247, %fixslow2306 ]
  %t9249 = icmp ne i64 %t9248, 1
  br i1 %t9249, label %then2308, label %else2309
then2308:
  br label %merge2310
else2309:
  %t9250 = or i64 %a0, 2040
  %t9251 = and i64 %t9250, 7
  %t9252 = icmp eq i64 %t9251, 0
  br i1 %t9252, label %fixfast2311, label %fixslow2312
fixfast2311:
  %t9253 = icmp eq i64 %a0, 2040
  %t9254 = select i1 %t9253, i64 257, i64 1
  br label %fixmerge2313
fixslow2312:
  %t9255 = call i64 @rt_num_eq(i64 %a0, i64 2040)
  br label %fixmerge2313
fixmerge2313:
  %t9256 = phi i64 [ %t9254, %fixfast2311 ], [ %t9255, %fixslow2312 ]
  br label %merge2310
merge2310:
  %t9257 = phi i64 [ 257, %then2308 ], [ %t9256, %fixmerge2313 ]
  br label %merge2304
else2303:
  br label %merge2304
merge2304:
  %t9258 = phi i64 [ %t9257, %merge2310 ], [ 1, %else2303 ]
  br label %merge2292
else2291:
  br label %merge2292
merge2292:
  %t9259 = phi i64 [ %t9258, %merge2304 ], [ 1, %else2291 ]
  %t9260 = call i64 @rt_not(i64 %t9259)
  %t9261 = icmp ne i64 %t9260, 1
  br i1 %t9261, label %then2314, label %else2315
then2314:
  %t9262 = load i64, ptr @.sym.slot.645
  %t9263 = icmp eq i64 %t9262, 0
  br i1 %t9263, label %intern2317, label %interned2318
intern2317:
  %t9264 = call i64 @rt_intern(ptr @.str.sym.644)
  store i64 %t9264, ptr @.sym.slot.645
  br label %interned2318
interned2318:
  %t9265 = phi i64 [ %t9262, %then2314 ], [ %t9264, %intern2317 ]
  %t9266 = call i64 @rt_make_string(ptr @.str.lit.647, i64 10)
  %t9267 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9267)
  %t9268 = and i64 %t9267, -8
  %t9269 = inttoptr i64 %t9268 to ptr
  %t9270 = load i64, ptr %t9269
  %t9271 = inttoptr i64 %t9270 to ptr
  %t9272 = call fastcc i64%t9271(i64 %t9267, i64 3, i64 %t9265, i64 %t9266, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2316
else2315:
  br label %merge2316
merge2316:
  %t9273 = phi i64 [ %t9272, %interned2318 ], [ 17, %else2315 ]
  %t9274 = load i64, ptr @"scheme.base:%byte-reserve!"
  call void @rt_check_callable(i64 %t9274)
  %t9275 = and i64 %t9274, -8
  %t9276 = inttoptr i64 %t9275 to ptr
  %t9277 = load i64, ptr %t9276
  %t9278 = inttoptr i64 %t9277 to ptr
  %t9279 = call fastcc i64%t9278(i64 %t9274, i64 2, i64 %t9217, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9280 = call i64 @rt_record_ref(i64 %t9217, i64 16)
  %t9281 = call i64 @rt_record_ref(i64 %t9217, i64 24)
  %t9282 = call i64 @rt_bytevector_u8_set(i64 %t9280, i64 %t9281, i64 %a0)
  %t9283 = call i64 @rt_record_ref(i64 %t9217, i64 24)
  %t9284 = or i64 %t9283, 8
  %t9285 = and i64 %t9284, 7
  %t9286 = icmp eq i64 %t9285, 0
  br i1 %t9286, label %fixfast2319, label %fixslow2320
fixfast2319:
  %t9287 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9283, i64 8)
  %t9288 = extractvalue {i64, i1} %t9287, 0
  %t9289 = extractvalue {i64, i1} %t9287, 1
  br i1 %t9289, label %fixslow2320, label %fixmerge2321
fixslow2320:
  %t9290 = call i64 @rt_add(i64 %t9283, i64 8)
  br label %fixmerge2321
fixmerge2321:
  %t9291 = phi i64 [ %t9288, %fixfast2319 ], [ %t9290, %fixslow2320 ]
  %t9292 = call i64 @rt_record_set(i64 %t9217, i64 24, i64 %t9291)
  ret i64 %t9292
}

define fastcc i64 @"scheme.base:code:write-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9296 = icmp sge i64 %argc, 1
  br i1 %t9296, label %argok2323, label %arityerr2322
arityerr2322:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.649)
  unreachable
argok2323:
  %t9297 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9297
  %t9298 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9298
  %t9299 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9299
  %t9300 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9300
  %t9301 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9301
  %t9302 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9302
  %t9303 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9303
  %t9304 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9304
  %t9305 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t9306 = call i64 @rt_pair_p(i64 %t9305)
  %t9307 = icmp ne i64 %t9306, 1
  br i1 %t9307, label %then2324, label %else2325
then2324:
  %t9308 = call i64 @rt_car(i64 %t9305)
  %t9309 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t9309)
  %t9310 = and i64 %t9309, -8
  %t9311 = inttoptr i64 %t9310 to ptr
  %t9312 = load i64, ptr %t9311
  %t9313 = inttoptr i64 %t9312 to ptr
  %t9314 = call fastcc i64%t9313(i64 %t9309, i64 1, i64 %t9308, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2326
else2325:
  br label %merge2326
merge2326:
  %t9315 = phi i64 [ %t9314, %then2324 ], [ 2, %else2325 ]
  %t9316 = load i64, ptr @.sym.slot.651
  %t9317 = icmp eq i64 %t9316, 0
  br i1 %t9317, label %intern2327, label %interned2328
intern2327:
  %t9318 = call i64 @rt_intern(ptr @.str.sym.650)
  store i64 %t9318, ptr @.sym.slot.651
  br label %interned2328
interned2328:
  %t9319 = phi i64 [ %t9316, %merge2326 ], [ %t9318, %intern2327 ]
  %t9320 = load i64, ptr @"scheme.base:%binary-output-arg"
  call void @rt_check_callable(i64 %t9320)
  %t9321 = and i64 %t9320, -8
  %t9322 = inttoptr i64 %t9321 to ptr
  %t9323 = load i64, ptr %t9322
  %t9324 = inttoptr i64 %t9323 to ptr
  %t9325 = call fastcc i64%t9324(i64 %t9320, i64 2, i64 %t9315, i64 %t9319, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9326 = load i64, ptr @.sym.slot.651
  %t9327 = icmp eq i64 %t9326, 0
  br i1 %t9327, label %intern2329, label %interned2330
intern2329:
  %t9328 = call i64 @rt_intern(ptr @.str.sym.650)
  store i64 %t9328, ptr @.sym.slot.651
  br label %interned2330
interned2330:
  %t9329 = phi i64 [ %t9326, %interned2328 ], [ %t9328, %intern2329 ]
  %t9330 = load i64, ptr @"scheme.base:%byte-range"
  call void @rt_check_callable(i64 %t9330)
  %t9331 = and i64 %t9330, -8
  %t9332 = inttoptr i64 %t9331 to ptr
  %t9333 = load i64, ptr %t9332
  %t9334 = inttoptr i64 %t9333 to ptr
  %t9335 = call fastcc i64%t9334(i64 %t9330, i64 3, i64 %t9329, i64 %a0, i64 %t9305, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9336 = call i64 @rt_cdr(i64 %t9335)
  %t9337 = call i64 @rt_car(i64 %t9335)
  %t9338 = or i64 %t9336, %t9337
  %t9339 = and i64 %t9338, 7
  %t9340 = icmp eq i64 %t9339, 0
  br i1 %t9340, label %fixfast2331, label %fixslow2332
fixfast2331:
  %t9341 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t9336, i64 %t9337)
  %t9342 = extractvalue {i64, i1} %t9341, 0
  %t9343 = extractvalue {i64, i1} %t9341, 1
  br i1 %t9343, label %fixslow2332, label %fixmerge2333
fixslow2332:
  %t9344 = call i64 @rt_sub(i64 %t9336, i64 %t9337)
  br label %fixmerge2333
fixmerge2333:
  %t9345 = phi i64 [ %t9342, %fixfast2331 ], [ %t9344, %fixslow2332 ]
  %t9346 = load i64, ptr @"scheme.base:%byte-reserve!"
  call void @rt_check_callable(i64 %t9346)
  %t9347 = and i64 %t9346, -8
  %t9348 = inttoptr i64 %t9347 to ptr
  %t9349 = load i64, ptr %t9348
  %t9350 = inttoptr i64 %t9349 to ptr
  %t9351 = call fastcc i64%t9350(i64 %t9346, i64 2, i64 %t9325, i64 %t9345, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9352 = call i64 @rt_record_ref(i64 %t9325, i64 16)
  %t9353 = call i64 @rt_record_ref(i64 %t9325, i64 24)
  %t9354 = call i64 @rt_car(i64 %t9335)
  %t9355 = call i64 @rt_cdr(i64 %t9335)
  %t9356 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t9356)
  %t9357 = and i64 %t9356, -8
  %t9358 = inttoptr i64 %t9357 to ptr
  %t9359 = load i64, ptr %t9358
  %t9360 = inttoptr i64 %t9359 to ptr
  %t9361 = call fastcc i64%t9360(i64 %t9356, i64 5, i64 %t9352, i64 %t9353, i64 %a0, i64 %t9354, i64 %t9355, i64 0, i64 0, i64 0, ptr null)
  %t9362 = call i64 @rt_record_ref(i64 %t9325, i64 24)
  %t9363 = or i64 %t9362, %t9345
  %t9364 = and i64 %t9363, 7
  %t9365 = icmp eq i64 %t9364, 0
  br i1 %t9365, label %fixfast2334, label %fixslow2335
fixfast2334:
  %t9366 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9362, i64 %t9345)
  %t9367 = extractvalue {i64, i1} %t9366, 0
  %t9368 = extractvalue {i64, i1} %t9366, 1
  br i1 %t9368, label %fixslow2335, label %fixmerge2336
fixslow2335:
  %t9369 = call i64 @rt_add(i64 %t9362, i64 %t9345)
  br label %fixmerge2336
fixmerge2336:
  %t9370 = phi i64 [ %t9367, %fixfast2334 ], [ %t9369, %fixslow2335 ]
  %t9371 = call i64 @rt_record_set(i64 %t9325, i64 24, i64 %t9370)
  ret i64 %t9371
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cwrite-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9372 = call i64 @rt_pair_p(i64 2)
  %t9373 = icmp ne i64 %t9372, 1
  br i1 %t9373, label %then2337, label %else2338
then2337:
  %t9374 = call i64 @rt_car(i64 2)
  %t9375 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t9375)
  %t9376 = and i64 %t9375, -8
  %t9377 = inttoptr i64 %t9376 to ptr
  %t9378 = load i64, ptr %t9377
  %t9379 = inttoptr i64 %t9378 to ptr
  %t9380 = call fastcc i64%t9379(i64 %t9375, i64 1, i64 %t9374, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2339
else2338:
  br label %merge2339
merge2339:
  %t9381 = phi i64 [ %t9380, %then2337 ], [ 2, %else2338 ]
  %t9382 = load i64, ptr @.sym.slot.651
  %t9383 = icmp eq i64 %t9382, 0
  br i1 %t9383, label %intern2340, label %interned2341
intern2340:
  %t9384 = call i64 @rt_intern(ptr @.str.sym.650)
  store i64 %t9384, ptr @.sym.slot.651
  br label %interned2341
interned2341:
  %t9385 = phi i64 [ %t9382, %merge2339 ], [ %t9384, %intern2340 ]
  %t9386 = load i64, ptr @"scheme.base:%binary-output-arg"
  call void @rt_check_callable(i64 %t9386)
  %t9387 = and i64 %t9386, -8
  %t9388 = inttoptr i64 %t9387 to ptr
  %t9389 = load i64, ptr %t9388
  %t9390 = inttoptr i64 %t9389 to ptr
  %t9391 = call fastcc i64%t9390(i64 %t9386, i64 2, i64 %t9381, i64 %t9385, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9392 = load i64, ptr @.sym.slot.651
  %t9393 = icmp eq i64 %t9392, 0
  br i1 %t9393, label %intern2342, label %interned2343
intern2342:
  %t9394 = call i64 @rt_intern(ptr @.str.sym.650)
  store i64 %t9394, ptr @.sym.slot.651
  br label %interned2343
interned2343:
  %t9395 = phi i64 [ %t9392, %interned2341 ], [ %t9394, %intern2342 ]
  %t9396 = load i64, ptr @"scheme.base:%byte-range"
  call void @rt_check_callable(i64 %t9396)
  %t9397 = and i64 %t9396, -8
  %t9398 = inttoptr i64 %t9397 to ptr
  %t9399 = load i64, ptr %t9398
  %t9400 = inttoptr i64 %t9399 to ptr
  %t9401 = call fastcc i64%t9400(i64 %t9396, i64 3, i64 %t9395, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9402 = call i64 @rt_cdr(i64 %t9401)
  %t9403 = call i64 @rt_car(i64 %t9401)
  %t9404 = or i64 %t9402, %t9403
  %t9405 = and i64 %t9404, 7
  %t9406 = icmp eq i64 %t9405, 0
  br i1 %t9406, label %fixfast2344, label %fixslow2345
fixfast2344:
  %t9407 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t9402, i64 %t9403)
  %t9408 = extractvalue {i64, i1} %t9407, 0
  %t9409 = extractvalue {i64, i1} %t9407, 1
  br i1 %t9409, label %fixslow2345, label %fixmerge2346
fixslow2345:
  %t9410 = call i64 @rt_sub(i64 %t9402, i64 %t9403)
  br label %fixmerge2346
fixmerge2346:
  %t9411 = phi i64 [ %t9408, %fixfast2344 ], [ %t9410, %fixslow2345 ]
  %t9412 = load i64, ptr @"scheme.base:%byte-reserve!"
  call void @rt_check_callable(i64 %t9412)
  %t9413 = and i64 %t9412, -8
  %t9414 = inttoptr i64 %t9413 to ptr
  %t9415 = load i64, ptr %t9414
  %t9416 = inttoptr i64 %t9415 to ptr
  %t9417 = call fastcc i64%t9416(i64 %t9412, i64 2, i64 %t9391, i64 %t9411, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9418 = call i64 @rt_record_ref(i64 %t9391, i64 16)
  %t9419 = call i64 @rt_record_ref(i64 %t9391, i64 24)
  %t9420 = call i64 @rt_car(i64 %t9401)
  %t9421 = call i64 @rt_cdr(i64 %t9401)
  %t9422 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t9422)
  %t9423 = and i64 %t9422, -8
  %t9424 = inttoptr i64 %t9423 to ptr
  %t9425 = load i64, ptr %t9424
  %t9426 = inttoptr i64 %t9425 to ptr
  %t9427 = call fastcc i64%t9426(i64 %t9422, i64 5, i64 %t9418, i64 %t9419, i64 %a0, i64 %t9420, i64 %t9421, i64 0, i64 0, i64 0, ptr null)
  %t9428 = call i64 @rt_record_ref(i64 %t9391, i64 24)
  %t9429 = or i64 %t9428, %t9411
  %t9430 = and i64 %t9429, 7
  %t9431 = icmp eq i64 %t9430, 0
  br i1 %t9431, label %fixfast2347, label %fixslow2348
fixfast2347:
  %t9432 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9428, i64 %t9411)
  %t9433 = extractvalue {i64, i1} %t9432, 0
  %t9434 = extractvalue {i64, i1} %t9432, 1
  br i1 %t9434, label %fixslow2348, label %fixmerge2349
fixslow2348:
  %t9435 = call i64 @rt_add(i64 %t9428, i64 %t9411)
  br label %fixmerge2349
fixmerge2349:
  %t9436 = phi i64 [ %t9433, %fixfast2347 ], [ %t9435, %fixslow2348 ]
  %t9437 = call i64 @rt_record_set(i64 %t9391, i64 24, i64 %t9436)
  ret i64 %t9437
}

define fastcc i64 @"scheme.base:code:%flush-binary-file"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9441 = icmp eq i64 %argc, 1
  br i1 %t9441, label %argok2351, label %arityerr2350
arityerr2350:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.653)
  unreachable
argok2351:
  %t9442 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t9443 = call i64 @rt_string_p(i64 %t9442)
  %t9444 = icmp ne i64 %t9443, 1
  br i1 %t9444, label %then2352, label %else2353
then2352:
  %t9445 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t9446 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t9447 = call i64 @rt_write_file_bytes(i64 %t9442, i64 %t9445, i64 %t9446)
  %t9448 = call i64 @rt_not(i64 %t9447)
  %t9449 = icmp ne i64 %t9448, 1
  br i1 %t9449, label %then2354, label %else2355
then2354:
  %t9450 = load i64, ptr @.sym.slot.573
  %t9451 = icmp eq i64 %t9450, 0
  br i1 %t9451, label %intern2356, label %interned2357
intern2356:
  %t9452 = call i64 @rt_intern(ptr @.str.sym.572)
  store i64 %t9452, ptr @.sym.slot.573
  br label %interned2357
interned2357:
  %t9453 = phi i64 [ %t9450, %then2354 ], [ %t9452, %intern2356 ]
  %t9454 = call i64 @rt_make_string(ptr @.str.lit.654, i64 17)
  %t9455 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9455)
  %t9456 = and i64 %t9455, -8
  %t9457 = inttoptr i64 %t9456 to ptr
  %t9458 = load i64, ptr %t9457
  %t9459 = inttoptr i64 %t9458 to ptr
  %t9460 = musttail call fastcc i64 %t9459(i64 %t9455, i64 3, i64 %t9453, i64 %t9454, i64 %t9442, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9460
else2355:
  ret i64 17
else2353:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:string->utf8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9464 = icmp sge i64 %argc, 1
  br i1 %t9464, label %argok2359, label %arityerr2358
arityerr2358:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.656)
  unreachable
argok2359:
  %t9465 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9465
  %t9466 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9466
  %t9467 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9467
  %t9468 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9468
  %t9469 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9469
  %t9470 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9470
  %t9471 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9471
  %t9472 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9472
  %t9473 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t9474 = call i64 @rt_null_p(i64 %t9473)
  %t9475 = icmp ne i64 %t9474, 1
  br i1 %t9475, label %then2360, label %else2361
then2360:
  br label %merge2362
else2361:
  %t9476 = call i64 @rt_car(i64 %t9473)
  %t9477 = call i64 @rt_cdr(i64 %t9473)
  %t9478 = call i64 @rt_pair_p(i64 %t9477)
  %t9479 = icmp ne i64 %t9478, 1
  br i1 %t9479, label %then2363, label %else2364
then2363:
  %t9480 = load i64, ptr @"scheme.base:cadr"
  call void @rt_check_callable(i64 %t9480)
  %t9481 = and i64 %t9480, -8
  %t9482 = inttoptr i64 %t9481 to ptr
  %t9483 = load i64, ptr %t9482
  %t9484 = inttoptr i64 %t9483 to ptr
  %t9485 = call fastcc i64%t9484(i64 %t9480, i64 1, i64 %t9473, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2365
else2364:
  %t9486 = call i64 @rt_string_length(i64 %a0)
  br label %merge2365
merge2365:
  %t9487 = phi i64 [ %t9485, %then2363 ], [ %t9486, %else2364 ]
  %t9488 = call i64 @rt_substring(i64 %a0, i64 %t9476, i64 %t9487)
  br label %merge2362
merge2362:
  %t9489 = phi i64 [ %a0, %then2360 ], [ %t9488, %merge2365 ]
  %t9490 = call i64 @rt_string_to_utf8(i64 %t9489)
  ret i64 %t9490
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->utf8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9491 = call i64 @rt_null_p(i64 2)
  %t9492 = icmp ne i64 %t9491, 1
  br i1 %t9492, label %then2366, label %else2367
then2366:
  br label %merge2368
else2367:
  %t9493 = call i64 @rt_car(i64 2)
  %t9494 = call i64 @rt_cdr(i64 2)
  %t9495 = call i64 @rt_pair_p(i64 %t9494)
  %t9496 = icmp ne i64 %t9495, 1
  br i1 %t9496, label %then2369, label %else2370
then2369:
  %t9497 = load i64, ptr @"scheme.base:cadr"
  call void @rt_check_callable(i64 %t9497)
  %t9498 = and i64 %t9497, -8
  %t9499 = inttoptr i64 %t9498 to ptr
  %t9500 = load i64, ptr %t9499
  %t9501 = inttoptr i64 %t9500 to ptr
  %t9502 = call fastcc i64%t9501(i64 %t9497, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2371
else2370:
  %t9503 = call i64 @rt_string_length(i64 %a0)
  br label %merge2371
merge2371:
  %t9504 = phi i64 [ %t9502, %then2369 ], [ %t9503, %else2370 ]
  %t9505 = call i64 @rt_substring(i64 %a0, i64 %t9493, i64 %t9504)
  br label %merge2368
merge2368:
  %t9506 = phi i64 [ %a0, %then2366 ], [ %t9505, %merge2371 ]
  %t9507 = call i64 @rt_string_to_utf8(i64 %t9506)
  ret i64 %t9507
}

define fastcc i64 @"scheme.base:code:utf8->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9511 = icmp sge i64 %argc, 1
  br i1 %t9511, label %argok2373, label %arityerr2372
arityerr2372:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.658)
  unreachable
argok2373:
  %t9512 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9512
  %t9513 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9513
  %t9514 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9514
  %t9515 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9515
  %t9516 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9516
  %t9517 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9517
  %t9518 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9518
  %t9519 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9519
  %t9520 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t9521 = call i64 @rt_null_p(i64 %t9520)
  %t9522 = icmp ne i64 %t9521, 1
  br i1 %t9522, label %then2374, label %else2375
then2374:
  br label %merge2376
else2375:
  %t9523 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t9523)
  %t9524 = and i64 %t9523, -8
  %t9525 = inttoptr i64 %t9524 to ptr
  %t9526 = load i64, ptr %t9525
  %t9527 = inttoptr i64 %t9526 to ptr
  %t9528 = call ptr @rt_alloc_words(i64 1)
  %t9529 = getelementptr i64, ptr %t9528, i64 0
  store i64 %a0, ptr %t9529
  %t9530 = call i64 @rt_list_length(i64 %t9520)
  %t9531 = add i64 1, %t9530
  %t9532 = call ptr @rt_apply_argv(i64 1, ptr %t9528, i64 %t9520, i64 8)
  %t9544 = getelementptr i64, ptr %t9532, i64 0
  %t9536 = load i64, ptr %t9544
  %t9545 = getelementptr i64, ptr %t9532, i64 1
  %t9537 = load i64, ptr %t9545
  %t9546 = getelementptr i64, ptr %t9532, i64 2
  %t9538 = load i64, ptr %t9546
  %t9547 = getelementptr i64, ptr %t9532, i64 3
  %t9539 = load i64, ptr %t9547
  %t9548 = getelementptr i64, ptr %t9532, i64 4
  %t9540 = load i64, ptr %t9548
  %t9549 = getelementptr i64, ptr %t9532, i64 5
  %t9541 = load i64, ptr %t9549
  %t9550 = getelementptr i64, ptr %t9532, i64 6
  %t9542 = load i64, ptr %t9550
  %t9551 = getelementptr i64, ptr %t9532, i64 7
  %t9543 = load i64, ptr %t9551
  %t9533 = icmp sgt i64 %t9531, 8
  %t9534 = getelementptr i64, ptr %t9532, i64 8
  %t9535 = select i1 %t9533, ptr %t9534, ptr null
  %t9552 = call fastcc i64%t9527(i64 %t9523, i64 %t9531, i64 %t9536, i64 %t9537, i64 %t9538, i64 %t9539, i64 %t9540, i64 %t9541, i64 %t9542, i64 %t9543, ptr %t9535)
  br label %merge2376
merge2376:
  %t9553 = phi i64 [ %a0, %then2374 ], [ %t9552, %else2375 ]
  %t9554 = call i64 @rt_utf8_to_string(i64 %t9553)
  ret i64 %t9554
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cutf8->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9555 = call i64 @rt_null_p(i64 2)
  %t9556 = icmp ne i64 %t9555, 1
  br i1 %t9556, label %then2377, label %else2378
then2377:
  br label %merge2379
else2378:
  %t9557 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t9557)
  %t9558 = and i64 %t9557, -8
  %t9559 = inttoptr i64 %t9558 to ptr
  %t9560 = load i64, ptr %t9559
  %t9561 = inttoptr i64 %t9560 to ptr
  %t9562 = call ptr @rt_alloc_words(i64 1)
  %t9563 = getelementptr i64, ptr %t9562, i64 0
  store i64 %a0, ptr %t9563
  %t9564 = call i64 @rt_list_length(i64 2)
  %t9565 = add i64 1, %t9564
  %t9566 = call ptr @rt_apply_argv(i64 1, ptr %t9562, i64 2, i64 8)
  %t9578 = getelementptr i64, ptr %t9566, i64 0
  %t9570 = load i64, ptr %t9578
  %t9579 = getelementptr i64, ptr %t9566, i64 1
  %t9571 = load i64, ptr %t9579
  %t9580 = getelementptr i64, ptr %t9566, i64 2
  %t9572 = load i64, ptr %t9580
  %t9581 = getelementptr i64, ptr %t9566, i64 3
  %t9573 = load i64, ptr %t9581
  %t9582 = getelementptr i64, ptr %t9566, i64 4
  %t9574 = load i64, ptr %t9582
  %t9583 = getelementptr i64, ptr %t9566, i64 5
  %t9575 = load i64, ptr %t9583
  %t9584 = getelementptr i64, ptr %t9566, i64 6
  %t9576 = load i64, ptr %t9584
  %t9585 = getelementptr i64, ptr %t9566, i64 7
  %t9577 = load i64, ptr %t9585
  %t9567 = icmp sgt i64 %t9565, 8
  %t9568 = getelementptr i64, ptr %t9566, i64 8
  %t9569 = select i1 %t9567, ptr %t9568, ptr null
  %t9586 = call fastcc i64%t9561(i64 %t9557, i64 %t9565, i64 %t9570, i64 %t9571, i64 %t9572, i64 %t9573, i64 %t9574, i64 %t9575, i64 %t9576, i64 %t9577, ptr %t9569)
  br label %merge2379
merge2379:
  %t9587 = phi i64 [ %a0, %then2377 ], [ %t9586, %else2378 ]
  %t9588 = call i64 @rt_utf8_to_string(i64 %t9587)
  ret i64 %t9588
}

define fastcc i64 @"scheme.base:code:current-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9595 = icmp sge i64 %argc, 0
  br i1 %t9595, label %argok2381, label %arityerr2380
arityerr2380:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.660)
  unreachable
argok2381:
  %t9596 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9596
  %t9597 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9597
  %t9598 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9598
  %t9599 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9599
  %t9600 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9600
  %t9601 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9601
  %t9602 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9602
  %t9603 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9603
  %t9604 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t9605 = call i64 @rt_null_p(i64 %t9604)
  %t9606 = icmp ne i64 %t9605, 1
  br i1 %t9606, label %then2382, label %else2383
then2382:
  %t9607 = load i64, ptr @"scheme.base:%stdout-port"
  %t9608 = call i64 @rt_not(i64 %t9607)
  %t9609 = icmp ne i64 %t9608, 1
  br i1 %t9609, label %then2384, label %else2385
then2384:
  %t9610 = load i64, ptr @"emit.internal:%make-port"
  %t9611 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9610, i64 6, i64 0, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9612 = call i64 @rt_root(i64 %t9611)
  store i64 %t9612, ptr @"scheme.base:%stdout-port"
  %t9613 = call i64 @rt_set_current_output(i64 0)
  br label %merge2386
else2385:
  br label %merge2386
merge2386:
  %t9614 = phi i64 [ %t9613, %then2384 ], [ 17, %else2385 ]
  %t9615 = load i64, ptr @"scheme.base:%stdout-port"
  ret i64 %t9615
else2383:
  %t9616 = call i64 @rt_car(i64 %t9604)
  %t9617 = call i64 @rt_root(i64 %t9616)
  store i64 %t9617, ptr @"scheme.base:%stdout-port"
  %t9618 = call i64 @rt_record_ref(i64 %t9616, i64 0)
  %t9619 = call i64 @rt_set_current_output(i64 %t9618)
  %t9620 = icmp ne i64 1, 1
  br i1 %t9620, label %then2387, label %else2388
then2387:
  ret i64 1
else2388:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9621 = call i64 @rt_null_p(i64 2)
  %t9622 = icmp ne i64 %t9621, 1
  br i1 %t9622, label %then2389, label %else2390
then2389:
  %t9623 = load i64, ptr @"scheme.base:%stdout-port"
  %t9624 = call i64 @rt_not(i64 %t9623)
  %t9625 = icmp ne i64 %t9624, 1
  br i1 %t9625, label %then2391, label %else2392
then2391:
  %t9626 = load i64, ptr @"emit.internal:%make-port"
  %t9627 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9626, i64 6, i64 0, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9628 = call i64 @rt_root(i64 %t9627)
  store i64 %t9628, ptr @"scheme.base:%stdout-port"
  %t9629 = call i64 @rt_set_current_output(i64 0)
  br label %merge2393
else2392:
  br label %merge2393
merge2393:
  %t9630 = phi i64 [ %t9629, %then2391 ], [ 17, %else2392 ]
  %t9631 = load i64, ptr @"scheme.base:%stdout-port"
  ret i64 %t9631
else2390:
  %t9632 = call i64 @rt_car(i64 2)
  %t9633 = call i64 @rt_root(i64 %t9632)
  store i64 %t9633, ptr @"scheme.base:%stdout-port"
  %t9634 = call i64 @rt_record_ref(i64 %t9632, i64 0)
  %t9635 = call i64 @rt_set_current_output(i64 %t9634)
  %t9636 = icmp ne i64 1, 1
  br i1 %t9636, label %then2394, label %else2395
then2394:
  ret i64 1
else2395:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:current-error-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9640 = icmp sge i64 %argc, 0
  br i1 %t9640, label %argok2397, label %arityerr2396
arityerr2396:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.662)
  unreachable
argok2397:
  %t9641 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9641
  %t9642 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9642
  %t9643 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9643
  %t9644 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9644
  %t9645 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9645
  %t9646 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9646
  %t9647 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9647
  %t9648 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9648
  %t9649 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t9650 = call i64 @rt_null_p(i64 %t9649)
  %t9651 = icmp ne i64 %t9650, 1
  br i1 %t9651, label %then2398, label %else2399
then2398:
  %t9652 = load i64, ptr @"scheme.base:%stderr-port"
  %t9653 = call i64 @rt_not(i64 %t9652)
  %t9654 = icmp ne i64 %t9653, 1
  br i1 %t9654, label %then2400, label %else2401
then2400:
  %t9655 = load i64, ptr @"emit.internal:%make-port"
  %t9656 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9655, i64 6, i64 8, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9657 = call i64 @rt_root(i64 %t9656)
  store i64 %t9657, ptr @"scheme.base:%stderr-port"
  br label %merge2402
else2401:
  br label %merge2402
merge2402:
  %t9658 = phi i64 [ 17, %then2400 ], [ 17, %else2401 ]
  %t9659 = load i64, ptr @"scheme.base:%stderr-port"
  ret i64 %t9659
else2399:
  %t9660 = call i64 @rt_car(i64 %t9649)
  %t9661 = call i64 @rt_root(i64 %t9660)
  store i64 %t9661, ptr @"scheme.base:%stderr-port"
  %t9662 = icmp ne i64 1, 1
  br i1 %t9662, label %then2403, label %else2404
then2403:
  ret i64 1
else2404:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-error-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9663 = call i64 @rt_null_p(i64 2)
  %t9664 = icmp ne i64 %t9663, 1
  br i1 %t9664, label %then2405, label %else2406
then2405:
  %t9665 = load i64, ptr @"scheme.base:%stderr-port"
  %t9666 = call i64 @rt_not(i64 %t9665)
  %t9667 = icmp ne i64 %t9666, 1
  br i1 %t9667, label %then2407, label %else2408
then2407:
  %t9668 = load i64, ptr @"emit.internal:%make-port"
  %t9669 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9668, i64 6, i64 8, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9670 = call i64 @rt_root(i64 %t9669)
  store i64 %t9670, ptr @"scheme.base:%stderr-port"
  br label %merge2409
else2408:
  br label %merge2409
merge2409:
  %t9671 = phi i64 [ 17, %then2407 ], [ 17, %else2408 ]
  %t9672 = load i64, ptr @"scheme.base:%stderr-port"
  ret i64 %t9672
else2406:
  %t9673 = call i64 @rt_car(i64 2)
  %t9674 = call i64 @rt_root(i64 %t9673)
  store i64 %t9674, ptr @"scheme.base:%stderr-port"
  %t9675 = icmp ne i64 1, 1
  br i1 %t9675, label %then2410, label %else2411
then2410:
  ret i64 1
else2411:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:current-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9679 = icmp sge i64 %argc, 0
  br i1 %t9679, label %argok2413, label %arityerr2412
arityerr2412:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.664)
  unreachable
argok2413:
  %t9680 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9680
  %t9681 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9681
  %t9682 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9682
  %t9683 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9683
  %t9684 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9684
  %t9685 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9685
  %t9686 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9686
  %t9687 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9687
  %t9688 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t9689 = call i64 @rt_null_p(i64 %t9688)
  %t9690 = icmp ne i64 %t9689, 1
  br i1 %t9690, label %then2414, label %else2415
then2414:
  %t9691 = load i64, ptr @"scheme.base:%stdin-port"
  %t9692 = call i64 @rt_not(i64 %t9691)
  %t9693 = icmp ne i64 %t9692, 1
  br i1 %t9693, label %then2416, label %else2417
then2416:
  %t9694 = load i64, ptr @"emit.internal:%make-port"
  %t9695 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9694, i64 6, i64 1, i64 257, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9696 = call i64 @rt_root(i64 %t9695)
  store i64 %t9696, ptr @"scheme.base:%stdin-port"
  br label %merge2418
else2417:
  br label %merge2418
merge2418:
  %t9697 = phi i64 [ 17, %then2416 ], [ 17, %else2417 ]
  %t9698 = load i64, ptr @"scheme.base:%stdin-port"
  ret i64 %t9698
else2415:
  %t9699 = call i64 @rt_car(i64 %t9688)
  %t9700 = call i64 @rt_root(i64 %t9699)
  store i64 %t9700, ptr @"scheme.base:%stdin-port"
  %t9701 = icmp ne i64 1, 1
  br i1 %t9701, label %then2419, label %else2420
then2419:
  ret i64 1
else2420:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9702 = call i64 @rt_null_p(i64 2)
  %t9703 = icmp ne i64 %t9702, 1
  br i1 %t9703, label %then2421, label %else2422
then2421:
  %t9704 = load i64, ptr @"scheme.base:%stdin-port"
  %t9705 = call i64 @rt_not(i64 %t9704)
  %t9706 = icmp ne i64 %t9705, 1
  br i1 %t9706, label %then2423, label %else2424
then2423:
  %t9707 = load i64, ptr @"emit.internal:%make-port"
  %t9708 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9707, i64 6, i64 1, i64 257, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9709 = call i64 @rt_root(i64 %t9708)
  store i64 %t9709, ptr @"scheme.base:%stdin-port"
  br label %merge2425
else2424:
  br label %merge2425
merge2425:
  %t9710 = phi i64 [ 17, %then2423 ], [ 17, %else2424 ]
  %t9711 = load i64, ptr @"scheme.base:%stdin-port"
  ret i64 %t9711
else2422:
  %t9712 = call i64 @rt_car(i64 2)
  %t9713 = call i64 @rt_root(i64 %t9712)
  store i64 %t9713, ptr @"scheme.base:%stdin-port"
  %t9714 = icmp ne i64 1, 1
  br i1 %t9714, label %then2426, label %else2427
then2426:
  ret i64 1
else2427:
  ret i64 17
}

define fastcc i64 @"scheme.base:code_1438"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9718 = icmp eq i64 %argc, 0
  br i1 %t9718, label %argok2429, label %arityerr2428
arityerr2428:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok2429:
  %t9719 = icmp ne i64 1, 1
  br i1 %t9719, label %then2430, label %else2431
then2430:
  ret i64 1
else2431:
  ret i64 17
}

define fastcc i64 @"scheme.base:code_1440"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9720 = icmp eq i64 %argc, 0
  br i1 %t9720, label %argok2433, label %arityerr2432
arityerr2432:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok2433:
  %t9721 = and i64 %self, -8
  %t9722 = inttoptr i64 %t9721 to ptr
  %t9723 = getelementptr i64, ptr %t9722, i64 2
  %t9724 = load i64, ptr %t9723
  %t9725 = and i64 %self, -8
  %t9726 = inttoptr i64 %t9725 to ptr
  %t9727 = getelementptr i64, ptr %t9726, i64 1
  %t9728 = load i64, ptr %t9727
  call void @rt_check_callable(i64 %t9728)
  %t9729 = and i64 %t9728, -8
  %t9730 = inttoptr i64 %t9729 to ptr
  %t9731 = load i64, ptr %t9730
  %t9732 = inttoptr i64 %t9731 to ptr
  %t9733 = musttail call fastcc i64 %t9732(i64 %t9728, i64 1, i64 %t9724, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9733
}

define fastcc i64 @"scheme.base:code_1442"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9734 = icmp eq i64 %argc, 0
  br i1 %t9734, label %argok2435, label %arityerr2434
arityerr2434:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok2435:
  %t9735 = and i64 %self, -8
  %t9736 = inttoptr i64 %t9735 to ptr
  %t9737 = getelementptr i64, ptr %t9736, i64 1
  %t9738 = load i64, ptr %t9737
  %t9739 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t9739)
  %t9740 = and i64 %t9739, -8
  %t9741 = inttoptr i64 %t9740 to ptr
  %t9742 = load i64, ptr %t9741
  %t9743 = inttoptr i64 %t9742 to ptr
  %t9744 = musttail call fastcc i64 %t9743(i64 %t9739, i64 1, i64 %t9738, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9744
}

define fastcc i64 @"scheme.base:code:call-with-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9745 = icmp eq i64 %argc, 2
  br i1 %t9745, label %argok2437, label %arityerr2436
arityerr2436:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.666)
  unreachable
argok2437:
  %t9746 = ptrtoint ptr @"clo.scheme.base:code_1438" to i64
  %t9747 = or i64 %t9746, 4
  %t9748 = call ptr @rt_alloc_words(i64 3)
  %t9749 = ptrtoint ptr %t9748 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1440" to i64), ptr %t9748
  %t9750 = getelementptr i64, ptr %t9748, i64 1
  store i64 %a1, ptr %t9750
  %t9751 = getelementptr i64, ptr %t9748, i64 2
  store i64 %a0, ptr %t9751
  %t9752 = or i64 %t9749, 4
  %t9753 = call ptr @rt_alloc_words(i64 2)
  %t9754 = ptrtoint ptr %t9753 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1442" to i64), ptr %t9753
  %t9755 = getelementptr i64, ptr %t9753, i64 1
  store i64 %a0, ptr %t9755
  %t9756 = or i64 %t9754, 4
  %t9757 = load i64, ptr @"emit.internal:dynamic-wind"
  %t9758 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t9757, i64 3, i64 %t9747, i64 %t9752, i64 %t9756, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9758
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
  %t401 = ptrtoint ptr @"clo.scheme.base:code:member" to i64
  %t402 = or i64 %t401, 4
  %t403 = call i64 @rt_root(i64 %t402)
  store i64 %t403, ptr @"scheme.base:member"
  ret i64 17
}

define i64 @"scheme.base:__init_18"() {
entry:
  %t421 = ptrtoint ptr @"clo.scheme.base:code:member-by" to i64
  %t422 = or i64 %t421, 4
  %t423 = call i64 @rt_root(i64 %t422)
  store i64 %t423, ptr @"scheme.base:member-by"
  ret i64 17
}

define i64 @"scheme.base:__init_19"() {
entry:
  %t480 = ptrtoint ptr @"clo.scheme.base:code:assoc" to i64
  %t481 = or i64 %t480, 4
  %t482 = call i64 @rt_root(i64 %t481)
  store i64 %t482, ptr @"scheme.base:assoc"
  ret i64 17
}

define i64 @"scheme.base:__init_20"() {
entry:
  %t502 = ptrtoint ptr @"clo.scheme.base:code:assoc-by" to i64
  %t503 = or i64 %t502, 4
  %t504 = call i64 @rt_root(i64 %t503)
  store i64 %t504, ptr @"scheme.base:assoc-by"
  ret i64 17
}

define i64 @"scheme.base:__init_21"() {
entry:
  %t522 = ptrtoint ptr @"clo.scheme.base:code:%for-each1" to i64
  %t523 = or i64 %t522, 4
  %t524 = call i64 @rt_root(i64 %t523)
  store i64 %t524, ptr @"scheme.base:%for-each1"
  ret i64 17
}

define i64 @"scheme.base:__init_22"() {
entry:
  %t587 = ptrtoint ptr @"clo.scheme.base:code:%for-eachn" to i64
  %t588 = or i64 %t587, 4
  %t589 = call i64 @rt_root(i64 %t588)
  store i64 %t589, ptr @"scheme.base:%for-eachn"
  ret i64 17
}

define i64 @"scheme.base:__init_23"() {
entry:
  %t630 = ptrtoint ptr @"clo.scheme.base:code:for-each" to i64
  %t631 = or i64 %t630, 4
  %t632 = call i64 @rt_root(i64 %t631)
  store i64 %t632, ptr @"scheme.base:for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_24"() {
entry:
  %t654 = ptrtoint ptr @"clo.scheme.base:code:list?" to i64
  %t655 = or i64 %t654, 4
  %t656 = call i64 @rt_root(i64 %t655)
  store i64 %t656, ptr @"scheme.base:list?"
  ret i64 17
}

define i64 @"scheme.base:__init_25"() {
entry:
  %t665 = ptrtoint ptr @"clo.scheme.base:code:zero?" to i64
  %t666 = or i64 %t665, 4
  %t667 = call i64 @rt_root(i64 %t666)
  store i64 %t667, ptr @"scheme.base:zero?"
  ret i64 17
}

define i64 @"scheme.base:__init_26"() {
entry:
  %t691 = ptrtoint ptr @"clo.scheme.base:code:list-tail" to i64
  %t692 = or i64 %t691, 4
  %t693 = call i64 @rt_root(i64 %t692)
  store i64 %t693, ptr @"scheme.base:list-tail"
  ret i64 17
}

define i64 @"scheme.base:__init_27"() {
entry:
  %t702 = ptrtoint ptr @"clo.scheme.base:code:list-ref" to i64
  %t703 = or i64 %t702, 4
  %t704 = call i64 @rt_root(i64 %t703)
  store i64 %t704, ptr @"scheme.base:list-ref"
  ret i64 17
}

define i64 @"scheme.base:__init_28"() {
entry:
  %t713 = ptrtoint ptr @"clo.scheme.base:code:list-set!" to i64
  %t714 = or i64 %t713, 4
  %t715 = call i64 @rt_root(i64 %t714)
  store i64 %t715, ptr @"scheme.base:list-set!"
  ret i64 17
}

define i64 @"scheme.base:__init_29"() {
entry:
  %t768 = ptrtoint ptr @"clo.scheme.base:code:make-list" to i64
  %t769 = or i64 %t768, 4
  %t770 = call i64 @rt_root(i64 %t769)
  store i64 %t770, ptr @"scheme.base:make-list"
  ret i64 17
}

define i64 @"scheme.base:__init_30"() {
entry:
  %t793 = ptrtoint ptr @"clo.scheme.base:code:%minmax-fold" to i64
  %t794 = or i64 %t793, 4
  %t795 = call i64 @rt_root(i64 %t794)
  store i64 %t795, ptr @"scheme.base:%minmax-fold"
  ret i64 17
}

define i64 @"scheme.base:__init_31"() {
entry:
  %t804 = ptrtoint ptr @"clo.scheme.base:code:%minmax" to i64
  %t805 = or i64 %t804, 4
  %t806 = call i64 @rt_root(i64 %t805)
  store i64 %t806, ptr @"scheme.base:%minmax"
  ret i64 17
}

define i64 @"scheme.base:__init_32"() {
entry:
  %t842 = ptrtoint ptr @"clo.scheme.base:code:max" to i64
  %t843 = or i64 %t842, 4
  %t844 = call i64 @rt_root(i64 %t843)
  store i64 %t844, ptr @"scheme.base:max"
  ret i64 17
}

define i64 @"scheme.base:__init_33"() {
entry:
  %t880 = ptrtoint ptr @"clo.scheme.base:code:min" to i64
  %t881 = or i64 %t880, 4
  %t882 = call i64 @rt_root(i64 %t881)
  store i64 %t882, ptr @"scheme.base:min"
  ret i64 17
}

define i64 @"scheme.base:__init_34"() {
entry:
  %t885 = ptrtoint ptr @"clo.scheme.base:code:complex?" to i64
  %t886 = or i64 %t885, 4
  %t887 = call i64 @rt_root(i64 %t886)
  store i64 %t887, ptr @"scheme.base:complex?"
  ret i64 17
}

define i64 @"scheme.base:__init_35"() {
entry:
  %t892 = ptrtoint ptr @"clo.scheme.base:code:exact-integer?" to i64
  %t893 = or i64 %t892, 4
  %t894 = call i64 @rt_root(i64 %t893)
  store i64 %t894, ptr @"scheme.base:exact-integer?"
  ret i64 17
}

define i64 @"scheme.base:__init_36"() {
entry:
  %t899 = ptrtoint ptr @"clo.scheme.base:code:rational?" to i64
  %t900 = or i64 %t899, 4
  %t901 = call i64 @rt_root(i64 %t900)
  store i64 %t901, ptr @"scheme.base:rational?"
  ret i64 17
}

define i64 @"scheme.base:__init_37"() {
entry:
  %t910 = ptrtoint ptr @"clo.scheme.base:code:positive?" to i64
  %t911 = or i64 %t910, 4
  %t912 = call i64 @rt_root(i64 %t911)
  store i64 %t912, ptr @"scheme.base:positive?"
  ret i64 17
}

define i64 @"scheme.base:__init_38"() {
entry:
  %t921 = ptrtoint ptr @"clo.scheme.base:code:negative?" to i64
  %t922 = or i64 %t921, 4
  %t923 = call i64 @rt_root(i64 %t922)
  store i64 %t923, ptr @"scheme.base:negative?"
  ret i64 17
}

define i64 @"scheme.base:__init_39"() {
entry:
  %t933 = ptrtoint ptr @"clo.scheme.base:code:even?" to i64
  %t934 = or i64 %t933, 4
  %t935 = call i64 @rt_root(i64 %t934)
  store i64 %t935, ptr @"scheme.base:even?"
  ret i64 17
}

define i64 @"scheme.base:__init_40"() {
entry:
  %t946 = ptrtoint ptr @"clo.scheme.base:code:odd?" to i64
  %t947 = or i64 %t946, 4
  %t948 = call i64 @rt_root(i64 %t947)
  store i64 %t948, ptr @"scheme.base:odd?"
  ret i64 17
}

define i64 @"scheme.base:__init_41"() {
entry:
  %t966 = ptrtoint ptr @"clo.scheme.base:code:abs" to i64
  %t967 = or i64 %t966, 4
  %t968 = call i64 @rt_root(i64 %t967)
  store i64 %t968, ptr @"scheme.base:abs"
  ret i64 17
}

define i64 @"scheme.base:__init_42"() {
entry:
  %t979 = ptrtoint ptr @"clo.scheme.base:code:square" to i64
  %t980 = or i64 %t979, 4
  %t981 = call i64 @rt_root(i64 %t980)
  store i64 %t981, ptr @"scheme.base:square"
  ret i64 17
}

define i64 @"scheme.base:__init_43"() {
entry:
  %t998 = ptrtoint ptr @"clo.scheme.base:code:%gcd2" to i64
  %t999 = or i64 %t998, 4
  %t1000 = call i64 @rt_root(i64 %t999)
  store i64 %t1000, ptr @"scheme.base:%gcd2"
  ret i64 17
}

define i64 @"scheme.base:__init_44"() {
entry:
  %t1030 = ptrtoint ptr @"clo.scheme.base:code:%gcd-fold" to i64
  %t1031 = or i64 %t1030, 4
  %t1032 = call i64 @rt_root(i64 %t1031)
  store i64 %t1032, ptr @"scheme.base:%gcd-fold"
  ret i64 17
}

define i64 @"scheme.base:__init_45"() {
entry:
  %t1074 = ptrtoint ptr @"clo.scheme.base:code:%lcm-fold" to i64
  %t1075 = or i64 %t1074, 4
  %t1076 = call i64 @rt_root(i64 %t1075)
  store i64 %t1076, ptr @"scheme.base:%lcm-fold"
  ret i64 17
}

define i64 @"scheme.base:__init_46"() {
entry:
  %t1099 = ptrtoint ptr @"clo.scheme.base:code:gcd" to i64
  %t1100 = or i64 %t1099, 4
  %t1101 = call i64 @rt_root(i64 %t1100)
  store i64 %t1101, ptr @"scheme.base:gcd"
  ret i64 17
}

define i64 @"scheme.base:__init_47"() {
entry:
  %t1124 = ptrtoint ptr @"clo.scheme.base:code:lcm" to i64
  %t1125 = or i64 %t1124, 4
  %t1126 = call i64 @rt_root(i64 %t1125)
  store i64 %t1126, ptr @"scheme.base:lcm"
  ret i64 17
}

define i64 @"scheme.base:__init_48"() {
entry:
  %t1177 = ptrtoint ptr @"clo.scheme.base:code:%expt-exact" to i64
  %t1178 = or i64 %t1177, 4
  %t1179 = call i64 @rt_root(i64 %t1178)
  store i64 %t1179, ptr @"scheme.base:%expt-exact"
  ret i64 17
}

define i64 @"scheme.base:__init_49"() {
entry:
  %t1209 = ptrtoint ptr @"clo.scheme.base:code:expt" to i64
  %t1210 = or i64 %t1209, 4
  %t1211 = call i64 @rt_root(i64 %t1210)
  store i64 %t1211, ptr @"scheme.base:expt"
  ret i64 17
}

define i64 @"scheme.base:__init_50"() {
entry:
  %t1237 = ptrtoint ptr @"clo.scheme.base:code:%isqrt-loop" to i64
  %t1238 = or i64 %t1237, 4
  %t1239 = call i64 @rt_root(i64 %t1238)
  store i64 %t1239, ptr @"scheme.base:%isqrt-loop"
  ret i64 17
}

define i64 @"scheme.base:__init_51"() {
entry:
  %t1255 = ptrtoint ptr @"clo.scheme.base:code:%isqrt" to i64
  %t1256 = or i64 %t1255, 4
  %t1257 = call i64 @rt_root(i64 %t1256)
  store i64 %t1257, ptr @"scheme.base:%isqrt"
  ret i64 17
}

define i64 @"scheme.base:__init_52"() {
entry:
  %t1320 = ptrtoint ptr @"clo.scheme.base:code:exact-integer-sqrt" to i64
  %t1321 = or i64 %t1320, 4
  %t1322 = call i64 @rt_root(i64 %t1321)
  store i64 %t1322, ptr @"scheme.base:exact-integer-sqrt"
  ret i64 17
}

define i64 @"scheme.base:__init_53"() {
entry:
  %t1327 = ptrtoint ptr @"clo.scheme.base:code:floor" to i64
  %t1328 = or i64 %t1327, 4
  %t1329 = call i64 @rt_root(i64 %t1328)
  store i64 %t1329, ptr @"scheme.base:floor"
  ret i64 17
}

define i64 @"scheme.base:__init_54"() {
entry:
  %t1334 = ptrtoint ptr @"clo.scheme.base:code:ceiling" to i64
  %t1335 = or i64 %t1334, 4
  %t1336 = call i64 @rt_root(i64 %t1335)
  store i64 %t1336, ptr @"scheme.base:ceiling"
  ret i64 17
}

define i64 @"scheme.base:__init_55"() {
entry:
  %t1341 = ptrtoint ptr @"clo.scheme.base:code:truncate" to i64
  %t1342 = or i64 %t1341, 4
  %t1343 = call i64 @rt_root(i64 %t1342)
  store i64 %t1343, ptr @"scheme.base:truncate"
  ret i64 17
}

define i64 @"scheme.base:__init_56"() {
entry:
  %t1348 = ptrtoint ptr @"clo.scheme.base:code:round" to i64
  %t1349 = or i64 %t1348, 4
  %t1350 = call i64 @rt_root(i64 %t1349)
  store i64 %t1350, ptr @"scheme.base:round"
  ret i64 17
}

define i64 @"scheme.base:__init_57"() {
entry:
  %t1353 = ptrtoint ptr @"clo.scheme.base:code:truncate-quotient" to i64
  %t1354 = or i64 %t1353, 4
  %t1355 = call i64 @rt_root(i64 %t1354)
  store i64 %t1355, ptr @"scheme.base:truncate-quotient"
  ret i64 17
}

define i64 @"scheme.base:__init_58"() {
entry:
  %t1358 = ptrtoint ptr @"clo.scheme.base:code:truncate-remainder" to i64
  %t1359 = or i64 %t1358, 4
  %t1360 = call i64 @rt_root(i64 %t1359)
  store i64 %t1360, ptr @"scheme.base:truncate-remainder"
  ret i64 17
}

define i64 @"scheme.base:__init_59"() {
entry:
  %t1363 = ptrtoint ptr @"clo.scheme.base:code:floor-remainder" to i64
  %t1364 = or i64 %t1363, 4
  %t1365 = call i64 @rt_root(i64 %t1364)
  store i64 %t1365, ptr @"scheme.base:floor-remainder"
  ret i64 17
}

define i64 @"scheme.base:__init_60"() {
entry:
  %t1377 = ptrtoint ptr @"clo.scheme.base:code:floor-quotient" to i64
  %t1378 = or i64 %t1377, 4
  %t1379 = call i64 @rt_root(i64 %t1378)
  store i64 %t1379, ptr @"scheme.base:floor-quotient"
  ret i64 17
}

define i64 @"scheme.base:__init_61"() {
entry:
  %t1389 = ptrtoint ptr @"clo.scheme.base:code:truncate/" to i64
  %t1390 = or i64 %t1389, 4
  %t1391 = call i64 @rt_root(i64 %t1390)
  store i64 %t1391, ptr @"scheme.base:truncate/"
  ret i64 17
}

define i64 @"scheme.base:__init_62"() {
entry:
  %t1406 = ptrtoint ptr @"clo.scheme.base:code:floor/" to i64
  %t1407 = or i64 %t1406, 4
  %t1408 = call i64 @rt_root(i64 %t1407)
  store i64 %t1408, ptr @"scheme.base:floor/"
  ret i64 17
}

define i64 @"scheme.base:__init_63"() {
entry:
  %t1419 = ptrtoint ptr @"clo.scheme.base:code:numerator" to i64
  %t1420 = or i64 %t1419, 4
  %t1421 = call i64 @rt_root(i64 %t1420)
  store i64 %t1421, ptr @"scheme.base:numerator"
  ret i64 17
}

define i64 @"scheme.base:__init_64"() {
entry:
  %t1436 = ptrtoint ptr @"clo.scheme.base:code:denominator" to i64
  %t1437 = or i64 %t1436, 4
  %t1438 = call i64 @rt_root(i64 %t1437)
  store i64 %t1438, ptr @"scheme.base:denominator"
  ret i64 17
}

define i64 @"scheme.base:__init_65"() {
entry:
  %t1441 = ptrtoint ptr @"clo.scheme.base:code:inexact" to i64
  %t1442 = or i64 %t1441, 4
  %t1443 = call i64 @rt_root(i64 %t1442)
  store i64 %t1443, ptr @"scheme.base:inexact"
  ret i64 17
}

define i64 @"scheme.base:__init_66"() {
entry:
  %t1446 = ptrtoint ptr @"clo.scheme.base:code:exact" to i64
  %t1447 = or i64 %t1446, 4
  %t1448 = call i64 @rt_root(i64 %t1447)
  store i64 %t1448, ptr @"scheme.base:exact"
  ret i64 17
}

define i64 @"scheme.base:__init_67"() {
entry:
  %t1461 = ptrtoint ptr @"clo.scheme.base:code:string" to i64
  %t1462 = or i64 %t1461, 4
  %t1463 = call i64 @rt_root(i64 %t1462)
  store i64 %t1463, ptr @"scheme.base:string"
  ret i64 17
}

define i64 @"scheme.base:__init_68"() {
entry:
  %t1477 = ptrtoint ptr @"clo.scheme.base:code:%str-concat" to i64
  %t1478 = or i64 %t1477, 4
  %t1479 = call i64 @rt_root(i64 %t1478)
  store i64 %t1479, ptr @"scheme.base:%str-concat"
  ret i64 17
}

define i64 @"scheme.base:__init_69"() {
entry:
  %t1499 = ptrtoint ptr @"clo.scheme.base:code:chr-cmp" to i64
  %t1500 = or i64 %t1499, 4
  %t1501 = call i64 @rt_root(i64 %t1500)
  store i64 %t1501, ptr @"scheme.base:chr-cmp"
  ret i64 17
}

define i64 @"scheme.base:__init_70"() {
entry:
  %t1536 = ptrtoint ptr @"clo.scheme.base:code:char=?" to i64
  %t1537 = or i64 %t1536, 4
  %t1538 = call i64 @rt_root(i64 %t1537)
  store i64 %t1538, ptr @"scheme.base:char=?"
  ret i64 17
}

define i64 @"scheme.base:__init_71"() {
entry:
  %t1573 = ptrtoint ptr @"clo.scheme.base:code:char<?" to i64
  %t1574 = or i64 %t1573, 4
  %t1575 = call i64 @rt_root(i64 %t1574)
  store i64 %t1575, ptr @"scheme.base:char<?"
  ret i64 17
}

define i64 @"scheme.base:__init_72"() {
entry:
  %t1610 = ptrtoint ptr @"clo.scheme.base:code:char>?" to i64
  %t1611 = or i64 %t1610, 4
  %t1612 = call i64 @rt_root(i64 %t1611)
  store i64 %t1612, ptr @"scheme.base:char>?"
  ret i64 17
}

define i64 @"scheme.base:__init_73"() {
entry:
  %t1655 = ptrtoint ptr @"clo.scheme.base:code:char<=?" to i64
  %t1656 = or i64 %t1655, 4
  %t1657 = call i64 @rt_root(i64 %t1656)
  store i64 %t1657, ptr @"scheme.base:char<=?"
  ret i64 17
}

define i64 @"scheme.base:__init_74"() {
entry:
  %t1700 = ptrtoint ptr @"clo.scheme.base:code:char>=?" to i64
  %t1701 = or i64 %t1700, 4
  %t1702 = call i64 @rt_root(i64 %t1701)
  store i64 %t1702, ptr @"scheme.base:char>=?"
  ret i64 17
}

define i64 @"scheme.base:__init_75"() {
entry:
  %t1817 = ptrtoint ptr @"clo.scheme.base:code:string->list" to i64
  %t1818 = or i64 %t1817, 4
  %t1819 = call i64 @rt_root(i64 %t1818)
  store i64 %t1819, ptr @"scheme.base:string->list"
  ret i64 17
}

define i64 @"scheme.base:__init_76"() {
entry:
  %t1827 = ptrtoint ptr @"clo.scheme.base:code:ns-digits" to i64
  %t1828 = or i64 %t1827, 4
  %t1829 = call i64 @rt_root(i64 %t1828)
  store i64 %t1829, ptr @"scheme.base:ns-digits"
  ret i64 17
}

define i64 @"scheme.base:__init_77"() {
entry:
  %t1857 = ptrtoint ptr @"clo.scheme.base:code:%ns-digit-char" to i64
  %t1858 = or i64 %t1857, 4
  %t1859 = call i64 @rt_root(i64 %t1858)
  store i64 %t1859, ptr @"scheme.base:%ns-digit-char"
  ret i64 17
}

define i64 @"scheme.base:__init_78"() {
entry:
  %t1893 = ptrtoint ptr @"clo.scheme.base:code:ns-digits-radix" to i64
  %t1894 = or i64 %t1893, 4
  %t1895 = call i64 @rt_root(i64 %t1894)
  store i64 %t1895, ptr @"scheme.base:ns-digits-radix"
  ret i64 17
}

define i64 @"scheme.base:__init_79"() {
entry:
  %t1928 = ptrtoint ptr @"clo.scheme.base:code:%radix-ok?" to i64
  %t1929 = or i64 %t1928, 4
  %t1930 = call i64 @rt_root(i64 %t1929)
  store i64 %t1930, ptr @"scheme.base:%radix-ok?"
  ret i64 17
}

define i64 @"scheme.base:__init_80"() {
entry:
  %t2093 = ptrtoint ptr @"clo.scheme.base:code:number->string" to i64
  %t2094 = or i64 %t2093, 4
  %t2095 = call i64 @rt_root(i64 %t2094)
  store i64 %t2095, ptr @"scheme.base:number->string"
  ret i64 17
}

define i64 @"scheme.base:__init_81"() {
entry:
  %t2150 = ptrtoint ptr @"clo.scheme.base:code:string->number" to i64
  %t2151 = or i64 %t2150, 4
  %t2152 = call i64 @rt_root(i64 %t2151)
  store i64 %t2152, ptr @"scheme.base:string->number"
  ret i64 17
}

define i64 @"scheme.base:__init_82"() {
entry:
  %t2176 = ptrtoint ptr @"clo.scheme.base:code:%raise-kinded" to i64
  %t2177 = or i64 %t2176, 4
  %t2178 = call i64 @rt_root(i64 %t2177)
  store i64 %t2178, ptr @"scheme.base:%raise-kinded"
  ret i64 17
}

define i64 @"scheme.base:__init_83"() {
entry:
  %t2209 = ptrtoint ptr @"clo.scheme.base:code:error" to i64
  %t2210 = or i64 %t2209, 4
  %t2211 = call i64 @rt_root(i64 %t2210)
  store i64 %t2211, ptr @"scheme.base:error"
  ret i64 17
}

define i64 @"scheme.base:__init_84"() {
entry:
  %t2242 = ptrtoint ptr @"clo.scheme.base:code:%read-error" to i64
  %t2243 = or i64 %t2242, 4
  %t2244 = call i64 @rt_root(i64 %t2243)
  store i64 %t2244, ptr @"scheme.base:%read-error"
  ret i64 17
}

define i64 @"scheme.base:__init_85"() {
entry:
  %t2253 = ptrtoint ptr @"clo.scheme.base:code_640" to i64
  %t2254 = or i64 %t2253, 4
  %t2255 = call i64 @rt_set_trap_raiser(ptr @__apply0, i64 %t2254)
  %t2256 = call i64 @rt_root(i64 2)
  store i64 %t2256, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define i64 @"scheme.base:__init_86"() {
entry:
  %t2410 = ptrtoint ptr @"clo.scheme.base:code:call-with-current-continuation" to i64
  %t2411 = or i64 %t2410, 4
  %t2412 = call i64 @rt_root(i64 %t2411)
  store i64 %t2412, ptr @"scheme.base:call-with-current-continuation"
  ret i64 17
}

define i64 @"scheme.base:__init_87"() {
entry:
  %t2420 = ptrtoint ptr @"clo.scheme.base:code:call/cc" to i64
  %t2421 = or i64 %t2420, 4
  %t2422 = call i64 @rt_root(i64 %t2421)
  store i64 %t2422, ptr @"scheme.base:call/cc"
  ret i64 17
}

define i64 @"scheme.base:__init_88"() {
entry:
  %t2453 = ptrtoint ptr @"clo.scheme.base:code:with-exception-handler" to i64
  %t2454 = or i64 %t2453, 4
  %t2455 = call i64 @rt_root(i64 %t2454)
  store i64 %t2455, ptr @"scheme.base:with-exception-handler"
  ret i64 17
}

define i64 @"scheme.base:__init_89"() {
entry:
  %t2484 = ptrtoint ptr @"clo.scheme.base:code:raise" to i64
  %t2485 = or i64 %t2484, 4
  %t2486 = call i64 @rt_root(i64 %t2485)
  store i64 %t2486, ptr @"scheme.base:raise"
  ret i64 17
}

define i64 @"scheme.base:__init_90"() {
entry:
  %t2537 = ptrtoint ptr @"clo.scheme.base:code:raise-continuable" to i64
  %t2538 = or i64 %t2537, 4
  %t2539 = call i64 @rt_root(i64 %t2538)
  store i64 %t2539, ptr @"scheme.base:raise-continuable"
  ret i64 17
}

define i64 @"scheme.base:__init_91"() {
entry:
  %t2639 = ptrtoint ptr @"clo.scheme.base:code:features" to i64
  %t2640 = or i64 %t2639, 4
  %t2641 = call i64 @rt_root(i64 %t2640)
  store i64 %t2641, ptr @"scheme.base:features"
  ret i64 17
}

define i64 @"scheme.base:__init_92"() {
entry:
  %t2644 = ptrtoint ptr @"clo.scheme.base:code:error-object?" to i64
  %t2645 = or i64 %t2644, 4
  %t2646 = call i64 @rt_root(i64 %t2645)
  store i64 %t2646, ptr @"scheme.base:error-object?"
  ret i64 17
}

define i64 @"scheme.base:__init_93"() {
entry:
  %t2649 = ptrtoint ptr @"clo.scheme.base:code:error-object-message" to i64
  %t2650 = or i64 %t2649, 4
  %t2651 = call i64 @rt_root(i64 %t2650)
  store i64 %t2651, ptr @"scheme.base:error-object-message"
  ret i64 17
}

define i64 @"scheme.base:__init_94"() {
entry:
  %t2654 = ptrtoint ptr @"clo.scheme.base:code:error-object-irritants" to i64
  %t2655 = or i64 %t2654, 4
  %t2656 = call i64 @rt_root(i64 %t2655)
  store i64 %t2656, ptr @"scheme.base:error-object-irritants"
  ret i64 17
}

define i64 @"scheme.base:__init_95"() {
entry:
  %t2666 = ptrtoint ptr @"clo.scheme.base:code:read-error?" to i64
  %t2667 = or i64 %t2666, 4
  %t2668 = call i64 @rt_root(i64 %t2667)
  store i64 %t2668, ptr @"scheme.base:read-error?"
  ret i64 17
}

define i64 @"scheme.base:__init_96"() {
entry:
  %t2678 = ptrtoint ptr @"clo.scheme.base:code:file-error?" to i64
  %t2679 = or i64 %t2678, 4
  %t2680 = call i64 @rt_root(i64 %t2679)
  store i64 %t2680, ptr @"scheme.base:file-error?"
  ret i64 17
}

define i64 @"scheme.base:__init_97"() {
entry:
  %t2813 = ptrtoint ptr @"clo.scheme.base:code:make-parameter" to i64
  %t2814 = or i64 %t2813, 4
  %t2815 = call i64 @rt_root(i64 %t2814)
  store i64 %t2815, ptr @"scheme.base:make-parameter"
  ret i64 17
}

define i64 @"scheme.base:__init_98"() {
entry:
  %t2889 = ptrtoint ptr @"clo.scheme.base:code:with-parameters" to i64
  %t2890 = or i64 %t2889, 4
  %t2891 = call i64 @rt_root(i64 %t2890)
  store i64 %t2891, ptr @"scheme.base:with-parameters"
  ret i64 17
}

define i64 @"scheme.base:__init_99"() {
entry:
  %t2929 = ptrtoint ptr @"clo.scheme.base:code:list->vector" to i64
  %t2930 = or i64 %t2929, 4
  %t2931 = call i64 @rt_root(i64 %t2930)
  store i64 %t2931, ptr @"scheme.base:list->vector"
  ret i64 17
}

define i64 @"scheme.base:__init_100"() {
entry:
  %t2954 = ptrtoint ptr @"clo.scheme.base:code:vector" to i64
  %t2955 = or i64 %t2954, 4
  %t2956 = call i64 @rt_root(i64 %t2955)
  store i64 %t2956, ptr @"scheme.base:vector"
  ret i64 17
}

define i64 @"scheme.base:__init_101"() {
entry:
  %t2971 = ptrtoint ptr @"clo.scheme.base:code:bytevector" to i64
  %t2972 = or i64 %t2971, 4
  %t2973 = call i64 @rt_root(i64 %t2972)
  store i64 %t2973, ptr @"scheme.base:bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_102"() {
entry:
  %t2978 = ptrtoint ptr @"clo.scheme.base:code:rng-start" to i64
  %t2979 = or i64 %t2978, 4
  %t2980 = call i64 @rt_root(i64 %t2979)
  store i64 %t2980, ptr @"scheme.base:rng-start"
  ret i64 17
}

define i64 @"scheme.base:__init_103"() {
entry:
  %t2990 = ptrtoint ptr @"clo.scheme.base:code:rng-end" to i64
  %t2991 = or i64 %t2990, 4
  %t2992 = call i64 @rt_root(i64 %t2991)
  store i64 %t2992, ptr @"scheme.base:rng-end"
  ret i64 17
}

define i64 @"scheme.base:__init_104"() {
entry:
  %t3054 = ptrtoint ptr @"clo.scheme.base:code:rng-check" to i64
  %t3055 = or i64 %t3054, 4
  %t3056 = call i64 @rt_root(i64 %t3055)
  store i64 %t3056, ptr @"scheme.base:rng-check"
  ret i64 17
}

define i64 @"scheme.base:__init_105"() {
entry:
  %t3072 = ptrtoint ptr @"clo.scheme.base:code:assv" to i64
  %t3073 = or i64 %t3072, 4
  %t3074 = call i64 @rt_root(i64 %t3073)
  store i64 %t3074, ptr @"scheme.base:assv"
  ret i64 17
}

define i64 @"scheme.base:__init_106"() {
entry:
  %t3101 = ptrtoint ptr @"clo.scheme.base:code:list-copy" to i64
  %t3102 = or i64 %t3101, 4
  %t3103 = call i64 @rt_root(i64 %t3102)
  store i64 %t3103, ptr @"scheme.base:list-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_107"() {
entry:
  %t3128 = ptrtoint ptr @"clo.scheme.base:code:boolean=?" to i64
  %t3129 = or i64 %t3128, 4
  %t3130 = call i64 @rt_root(i64 %t3129)
  store i64 %t3130, ptr @"scheme.base:boolean=?"
  ret i64 17
}

define i64 @"scheme.base:__init_108"() {
entry:
  %t3155 = ptrtoint ptr @"clo.scheme.base:code:symbol=?" to i64
  %t3156 = or i64 %t3155, 4
  %t3157 = call i64 @rt_root(i64 %t3156)
  store i64 %t3157, ptr @"scheme.base:symbol=?"
  ret i64 17
}

define i64 @"scheme.base:__init_109"() {
entry:
  %t3172 = ptrtoint ptr @"clo.scheme.base:code:eqv-chain?" to i64
  %t3173 = or i64 %t3172, 4
  %t3174 = call i64 @rt_root(i64 %t3173)
  store i64 %t3174, ptr @"scheme.base:eqv-chain?"
  ret i64 17
}

define i64 @"scheme.base:__init_110"() {
entry:
  %t3274 = ptrtoint ptr @"clo.scheme.base:code:str-cmp" to i64
  %t3275 = or i64 %t3274, 4
  %t3276 = call i64 @rt_root(i64 %t3275)
  store i64 %t3276, ptr @"scheme.base:str-cmp"
  ret i64 17
}

define i64 @"scheme.base:__init_111"() {
entry:
  %t3295 = ptrtoint ptr @"clo.scheme.base:code:str-chain?" to i64
  %t3296 = or i64 %t3295, 4
  %t3297 = call i64 @rt_root(i64 %t3296)
  store i64 %t3297, ptr @"scheme.base:str-chain?"
  ret i64 17
}

define i64 @"scheme.base:__init_112"() {
entry:
  %t3309 = ptrtoint ptr @"clo.scheme.base:code:str-chain-list?" to i64
  %t3310 = or i64 %t3309, 4
  %t3311 = call i64 @rt_root(i64 %t3310)
  store i64 %t3311, ptr @"scheme.base:str-chain-list?"
  ret i64 17
}

define i64 @"scheme.base:__init_113"() {
entry:
  %t3352 = ptrtoint ptr @"clo.scheme.base:code:string<?" to i64
  %t3353 = or i64 %t3352, 4
  %t3354 = call i64 @rt_root(i64 %t3353)
  store i64 %t3354, ptr @"scheme.base:string<?"
  ret i64 17
}

define i64 @"scheme.base:__init_114"() {
entry:
  %t3395 = ptrtoint ptr @"clo.scheme.base:code:string>?" to i64
  %t3396 = or i64 %t3395, 4
  %t3397 = call i64 @rt_root(i64 %t3396)
  store i64 %t3397, ptr @"scheme.base:string>?"
  ret i64 17
}

define i64 @"scheme.base:__init_115"() {
entry:
  %t3439 = ptrtoint ptr @"clo.scheme.base:code:string<=?" to i64
  %t3440 = or i64 %t3439, 4
  %t3441 = call i64 @rt_root(i64 %t3440)
  store i64 %t3441, ptr @"scheme.base:string<=?"
  ret i64 17
}

define i64 @"scheme.base:__init_116"() {
entry:
  %t3483 = ptrtoint ptr @"clo.scheme.base:code:string>=?" to i64
  %t3484 = or i64 %t3483, 4
  %t3485 = call i64 @rt_root(i64 %t3484)
  store i64 %t3485, ptr @"scheme.base:string>=?"
  ret i64 17
}

define i64 @"scheme.base:__init_117"() {
entry:
  %t3600 = ptrtoint ptr @"clo.scheme.base:code:vector->list" to i64
  %t3601 = or i64 %t3600, 4
  %t3602 = call i64 @rt_root(i64 %t3601)
  store i64 %t3602, ptr @"scheme.base:vector->list"
  ret i64 17
}

define i64 @"scheme.base:__init_118"() {
entry:
  %t3743 = ptrtoint ptr @"clo.scheme.base:code:vector-copy" to i64
  %t3744 = or i64 %t3743, 4
  %t3745 = call i64 @rt_root(i64 %t3744)
  store i64 %t3745, ptr @"scheme.base:vector-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_119"() {
entry:
  %t3880 = ptrtoint ptr @"clo.scheme.base:code:vector-append" to i64
  %t3881 = or i64 %t3880, 4
  %t3882 = call i64 @rt_root(i64 %t3881)
  store i64 %t3882, ptr @"scheme.base:vector-append"
  ret i64 17
}

define i64 @"scheme.base:__init_120"() {
entry:
  %t3903 = ptrtoint ptr @"clo.scheme.base:code:vec-total" to i64
  %t3904 = or i64 %t3903, 4
  %t3905 = call i64 @rt_root(i64 %t3904)
  store i64 %t3905, ptr @"scheme.base:vec-total"
  ret i64 17
}

define i64 @"scheme.base:__init_121"() {
entry:
  %t4011 = ptrtoint ptr @"clo.scheme.base:code:vector-fill!" to i64
  %t4012 = or i64 %t4011, 4
  %t4013 = call i64 @rt_root(i64 %t4012)
  store i64 %t4013, ptr @"scheme.base:vector-fill!"
  ret i64 17
}

define i64 @"scheme.base:__init_122"() {
entry:
  %t4334 = ptrtoint ptr @"clo.scheme.base:code:vector-copy!" to i64
  %t4335 = or i64 %t4334, 4
  %t4336 = call i64 @rt_root(i64 %t4335)
  store i64 %t4336, ptr @"scheme.base:vector-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_123"() {
entry:
  %t4524 = ptrtoint ptr @"clo.scheme.base:code:vector-map" to i64
  %t4525 = or i64 %t4524, 4
  %t4526 = call i64 @rt_root(i64 %t4525)
  store i64 %t4526, ptr @"scheme.base:vector-map"
  ret i64 17
}

define i64 @"scheme.base:__init_124"() {
entry:
  %t4692 = ptrtoint ptr @"clo.scheme.base:code:vector-for-each" to i64
  %t4693 = or i64 %t4692, 4
  %t4694 = call i64 @rt_root(i64 %t4693)
  store i64 %t4694, ptr @"scheme.base:vector-for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_125"() {
entry:
  %t4718 = ptrtoint ptr @"clo.scheme.base:code:vec-min-len" to i64
  %t4719 = or i64 %t4718, 4
  %t4720 = call i64 @rt_root(i64 %t4719)
  store i64 %t4720, ptr @"scheme.base:vec-min-len"
  ret i64 17
}

define i64 @"scheme.base:__init_126"() {
entry:
  %t4734 = ptrtoint ptr @"clo.scheme.base:code:vec-nth" to i64
  %t4735 = or i64 %t4734, 4
  %t4736 = call i64 @rt_root(i64 %t4735)
  store i64 %t4736, ptr @"scheme.base:vec-nth"
  ret i64 17
}

define i64 @"scheme.base:__init_127"() {
entry:
  %t4877 = ptrtoint ptr @"clo.scheme.base:code:string->vector" to i64
  %t4878 = or i64 %t4877, 4
  %t4879 = call i64 @rt_root(i64 %t4878)
  store i64 %t4879, ptr @"scheme.base:string->vector"
  ret i64 17
}

define i64 @"scheme.base:__init_128"() {
entry:
  %t4950 = ptrtoint ptr @"clo.scheme.base:code:vector->string" to i64
  %t4951 = or i64 %t4950, 4
  %t4952 = call i64 @rt_root(i64 %t4951)
  store i64 %t4952, ptr @"scheme.base:vector->string"
  ret i64 17
}

define i64 @"scheme.base:__init_129"() {
entry:
  %t5107 = ptrtoint ptr @"clo.scheme.base:code:string-map" to i64
  %t5108 = or i64 %t5107, 4
  %t5109 = call i64 @rt_root(i64 %t5108)
  store i64 %t5109, ptr @"scheme.base:string-map"
  ret i64 17
}

define i64 @"scheme.base:__init_130"() {
entry:
  %t5152 = ptrtoint ptr @"clo.scheme.base:code:str-map-call" to i64
  %t5153 = or i64 %t5152, 4
  %t5154 = call i64 @rt_root(i64 %t5153)
  store i64 %t5154, ptr @"scheme.base:str-map-call"
  ret i64 17
}

define i64 @"scheme.base:__init_131"() {
entry:
  %t5173 = ptrtoint ptr @"clo.scheme.base:code:str-map-piece" to i64
  %t5174 = or i64 %t5173, 4
  %t5175 = call i64 @rt_root(i64 %t5174)
  store i64 %t5175, ptr @"scheme.base:str-map-piece"
  ret i64 17
}

define i64 @"scheme.base:__init_132"() {
entry:
  %t5218 = ptrtoint ptr @"clo.scheme.base:code:str-map-rest" to i64
  %t5219 = or i64 %t5218, 4
  %t5220 = call i64 @rt_root(i64 %t5219)
  store i64 %t5220, ptr @"scheme.base:str-map-rest"
  ret i64 17
}

define i64 @"scheme.base:__init_133"() {
entry:
  %t5330 = ptrtoint ptr @"clo.scheme.base:code:str-concat-reverse" to i64
  %t5331 = or i64 %t5330, 4
  %t5332 = call i64 @rt_root(i64 %t5331)
  store i64 %t5332, ptr @"scheme.base:str-concat-reverse"
  ret i64 17
}

define i64 @"scheme.base:__init_134"() {
entry:
  %t5353 = ptrtoint ptr @"clo.scheme.base:code:str-total-length" to i64
  %t5354 = or i64 %t5353, 4
  %t5355 = call i64 @rt_root(i64 %t5354)
  store i64 %t5355, ptr @"scheme.base:str-total-length"
  ret i64 17
}

define i64 @"scheme.base:__init_135"() {
entry:
  %t5521 = ptrtoint ptr @"clo.scheme.base:code:string-for-each" to i64
  %t5522 = or i64 %t5521, 4
  %t5523 = call i64 @rt_root(i64 %t5522)
  store i64 %t5523, ptr @"scheme.base:string-for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_136"() {
entry:
  %t5547 = ptrtoint ptr @"clo.scheme.base:code:str-min-len" to i64
  %t5548 = or i64 %t5547, 4
  %t5549 = call i64 @rt_root(i64 %t5548)
  store i64 %t5549, ptr @"scheme.base:str-min-len"
  ret i64 17
}

define i64 @"scheme.base:__init_137"() {
entry:
  %t5563 = ptrtoint ptr @"clo.scheme.base:code:str-nth" to i64
  %t5564 = or i64 %t5563, 4
  %t5565 = call i64 @rt_root(i64 %t5564)
  store i64 %t5565, ptr @"scheme.base:str-nth"
  ret i64 17
}

define i64 @"scheme.base:__init_138"() {
entry:
  %t5671 = ptrtoint ptr @"clo.scheme.base:code:string-fill!" to i64
  %t5672 = or i64 %t5671, 4
  %t5673 = call i64 @rt_root(i64 %t5672)
  store i64 %t5673, ptr @"scheme.base:string-fill!"
  ret i64 17
}

define i64 @"scheme.base:__init_139"() {
entry:
  %t5994 = ptrtoint ptr @"clo.scheme.base:code:string-copy!" to i64
  %t5995 = or i64 %t5994, 4
  %t5996 = call i64 @rt_root(i64 %t5995)
  store i64 %t5996, ptr @"scheme.base:string-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_140"() {
entry:
  %t6137 = ptrtoint ptr @"clo.scheme.base:code:bytevector-copy" to i64
  %t6138 = or i64 %t6137, 4
  %t6139 = call i64 @rt_root(i64 %t6138)
  store i64 %t6139, ptr @"scheme.base:bytevector-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_141"() {
entry:
  %t6460 = ptrtoint ptr @"clo.scheme.base:code:bytevector-copy!" to i64
  %t6461 = or i64 %t6460, 4
  %t6462 = call i64 @rt_root(i64 %t6461)
  store i64 %t6462, ptr @"scheme.base:bytevector-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_142"() {
entry:
  %t6597 = ptrtoint ptr @"clo.scheme.base:code:bytevector-append" to i64
  %t6598 = or i64 %t6597, 4
  %t6599 = call i64 @rt_root(i64 %t6598)
  store i64 %t6599, ptr @"scheme.base:bytevector-append"
  ret i64 17
}

define i64 @"scheme.base:__init_143"() {
entry:
  %t6620 = ptrtoint ptr @"clo.scheme.base:code:bv-total" to i64
  %t6621 = or i64 %t6620, 4
  %t6622 = call i64 @rt_root(i64 %t6621)
  store i64 %t6622, ptr @"scheme.base:bv-total"
  ret i64 17
}

define i64 @"scheme.base:__init_144"() {
entry:
  %t6623 = call i64 @rt_root(i64 8000000)
  store i64 %t6623, ptr @"scheme.base:rat-max-denom"
  ret i64 17
}

define i64 @"scheme.base:__init_145"() {
entry:
  %t6672 = ptrtoint ptr @"clo.scheme.base:code:rationalize" to i64
  %t6673 = or i64 %t6672, 4
  %t6674 = call i64 @rt_root(i64 %t6673)
  store i64 %t6674, ptr @"scheme.base:rationalize"
  ret i64 17
}

define i64 @"scheme.base:__init_146"() {
entry:
  %t6791 = ptrtoint ptr @"clo.scheme.base:code:rat-exact" to i64
  %t6792 = or i64 %t6791, 4
  %t6793 = call i64 @rt_root(i64 %t6792)
  store i64 %t6793, ptr @"scheme.base:rat-exact"
  ret i64 17
}

define i64 @"scheme.base:__init_147"() {
entry:
  %t6795 = ptrtoint ptr @"clo.scheme.base:code:rat-ceil" to i64
  %t6796 = or i64 %t6795, 4
  %t6797 = call i64 @rt_root(i64 %t6796)
  store i64 %t6797, ptr @"scheme.base:rat-ceil"
  ret i64 17
}

define i64 @"scheme.base:__init_148"() {
entry:
  %t6799 = ptrtoint ptr @"clo.scheme.base:code:rat-floor" to i64
  %t6800 = or i64 %t6799, 4
  %t6801 = call i64 @rt_root(i64 %t6800)
  store i64 %t6801, ptr @"scheme.base:rat-floor"
  ret i64 17
}

define i64 @"scheme.base:__init_149"() {
entry:
  %t6921 = ptrtoint ptr @"clo.scheme.base:code:rat-inexact" to i64
  %t6922 = or i64 %t6921, 4
  %t6923 = call i64 @rt_root(i64 %t6922)
  store i64 %t6923, ptr @"scheme.base:rat-inexact"
  ret i64 17
}

define i64 @"scheme.base:__init_150"() {
entry:
  %t6949 = ptrtoint ptr @"clo.scheme.base:code:rat-num-in" to i64
  %t6950 = or i64 %t6949, 4
  %t6951 = call i64 @rt_root(i64 %t6950)
  store i64 %t6951, ptr @"scheme.base:rat-num-in"
  ret i64 17
}

define i64 @"scheme.base:__init_151"() {
entry:
  %t6977 = ptrtoint ptr @"clo.scheme.base:code:rat-ceil-flo" to i64
  %t6978 = or i64 %t6977, 4
  %t6979 = call i64 @rt_root(i64 %t6978)
  store i64 %t6979, ptr @"scheme.base:rat-ceil-flo"
  ret i64 17
}

define i64 @"scheme.base:__init_152"() {
entry:
  %t7006 = ptrtoint ptr @"clo.scheme.base:code:values" to i64
  %t7007 = or i64 %t7006, 4
  %t7008 = call i64 @rt_root(i64 %t7007)
  store i64 %t7008, ptr @"scheme.base:values"
  ret i64 17
}

define i64 @"scheme.base:__init_153"() {
entry:
  %t7050 = ptrtoint ptr @"clo.scheme.base:code:call-with-values" to i64
  %t7051 = or i64 %t7050, 4
  %t7052 = call i64 @rt_root(i64 %t7051)
  store i64 %t7052, ptr @"scheme.base:call-with-values"
  ret i64 17
}

define i64 @"scheme.base:__init_154"() {
entry:
  %t7419 = ptrtoint ptr @"clo.scheme.base:code:rd-report" to i64
  %t7420 = or i64 %t7419, 4
  %t7421 = call i64 @rt_root(i64 %t7420)
  store i64 %t7421, ptr @"scheme.base:rd-report"
  ret i64 17
}

define i64 @"scheme.base:__init_155"() {
entry:
  %t7426 = ptrtoint ptr @"clo.scheme.base:code:port?" to i64
  %t7427 = or i64 %t7426, 4
  %t7428 = call i64 @rt_root(i64 %t7427)
  store i64 %t7428, ptr @"scheme.base:port?"
  ret i64 17
}

define i64 @"scheme.base:__init_156"() {
entry:
  %t7438 = ptrtoint ptr @"clo.scheme.base:code:input-port?" to i64
  %t7439 = or i64 %t7438, 4
  %t7440 = call i64 @rt_root(i64 %t7439)
  store i64 %t7440, ptr @"scheme.base:input-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_157"() {
entry:
  %t7451 = ptrtoint ptr @"clo.scheme.base:code:output-port?" to i64
  %t7452 = or i64 %t7451, 4
  %t7453 = call i64 @rt_root(i64 %t7452)
  store i64 %t7453, ptr @"scheme.base:output-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_158"() {
entry:
  %t7464 = ptrtoint ptr @"clo.scheme.base:code:textual-port?" to i64
  %t7465 = or i64 %t7464, 4
  %t7466 = call i64 @rt_root(i64 %t7465)
  store i64 %t7466, ptr @"scheme.base:textual-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_159"() {
entry:
  %t7476 = ptrtoint ptr @"clo.scheme.base:code:binary-port?" to i64
  %t7477 = or i64 %t7476, 4
  %t7478 = call i64 @rt_root(i64 %t7477)
  store i64 %t7478, ptr @"scheme.base:binary-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_160"() {
entry:
  %t7489 = ptrtoint ptr @"clo.scheme.base:code:input-port-open?" to i64
  %t7490 = or i64 %t7489, 4
  %t7491 = call i64 @rt_root(i64 %t7490)
  store i64 %t7491, ptr @"scheme.base:input-port-open?"
  ret i64 17
}

define i64 @"scheme.base:__init_161"() {
entry:
  %t7502 = ptrtoint ptr @"clo.scheme.base:code:output-port-open?" to i64
  %t7503 = or i64 %t7502, 4
  %t7504 = call i64 @rt_root(i64 %t7503)
  store i64 %t7504, ptr @"scheme.base:output-port-open?"
  ret i64 17
}

define i64 @"scheme.base:__init_162"() {
entry:
  %t7539 = ptrtoint ptr @"clo.scheme.base:code:%check-input-port" to i64
  %t7540 = or i64 %t7539, 4
  %t7541 = call i64 @rt_root(i64 %t7540)
  store i64 %t7541, ptr @"scheme.base:%check-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_163"() {
entry:
  %t7574 = ptrtoint ptr @"clo.scheme.base:code:%input-port-arg" to i64
  %t7575 = or i64 %t7574, 4
  %t7576 = call i64 @rt_root(i64 %t7575)
  store i64 %t7576, ptr @"scheme.base:%input-port-arg"
  ret i64 17
}

define i64 @"scheme.base:__init_164"() {
entry:
  %t7602 = ptrtoint ptr @"clo.scheme.base:code:%check-output-port" to i64
  %t7603 = or i64 %t7602, 4
  %t7604 = call i64 @rt_root(i64 %t7603)
  store i64 %t7604, ptr @"scheme.base:%check-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_165"() {
entry:
  %t7608 = ptrtoint ptr @"clo.scheme.base:code:open-input-string" to i64
  %t7609 = or i64 %t7608, 4
  %t7610 = call i64 @rt_root(i64 %t7609)
  store i64 %t7610, ptr @"scheme.base:open-input-string"
  ret i64 17
}

define i64 @"scheme.base:__init_166"() {
entry:
  %t7631 = ptrtoint ptr @"clo.scheme.base:code:%port-at-eof?" to i64
  %t7632 = or i64 %t7631, 4
  %t7633 = call i64 @rt_root(i64 %t7632)
  store i64 %t7633, ptr @"scheme.base:%port-at-eof?"
  ret i64 17
}

define i64 @"scheme.base:__init_167"() {
entry:
  %t7706 = ptrtoint ptr @"clo.scheme.base:code:read-char" to i64
  %t7707 = or i64 %t7706, 4
  %t7708 = call i64 @rt_root(i64 %t7707)
  store i64 %t7708, ptr @"scheme.base:read-char"
  ret i64 17
}

define i64 @"scheme.base:__init_168"() {
entry:
  %t7763 = ptrtoint ptr @"clo.scheme.base:code:peek-char" to i64
  %t7764 = or i64 %t7763, 4
  %t7765 = call i64 @rt_root(i64 %t7764)
  store i64 %t7765, ptr @"scheme.base:peek-char"
  ret i64 17
}

define i64 @"scheme.base:__init_169"() {
entry:
  %t7925 = ptrtoint ptr @"clo.scheme.base:code:read-line" to i64
  %t7926 = or i64 %t7925, 4
  %t7927 = call i64 @rt_root(i64 %t7926)
  store i64 %t7927, ptr @"scheme.base:read-line"
  ret i64 17
}

define i64 @"scheme.base:__init_170"() {
entry:
  %t8036 = ptrtoint ptr @"clo.scheme.base:code:read-string" to i64
  %t8037 = or i64 %t8036, 4
  %t8038 = call i64 @rt_root(i64 %t8037)
  store i64 %t8038, ptr @"scheme.base:read-string"
  ret i64 17
}

define i64 @"scheme.base:__init_171"() {
entry:
  %t8056 = ptrtoint ptr @"clo.scheme.base:code:open-output-string" to i64
  %t8057 = or i64 %t8056, 4
  %t8058 = call i64 @rt_root(i64 %t8057)
  store i64 %t8058, ptr @"scheme.base:open-output-string"
  ret i64 17
}

define i64 @"scheme.base:__init_172"() {
entry:
  %t8095 = ptrtoint ptr @"clo.scheme.base:code:get-output-string" to i64
  %t8096 = or i64 %t8095, 4
  %t8097 = call i64 @rt_root(i64 %t8096)
  store i64 %t8097, ptr @"scheme.base:get-output-string"
  ret i64 17
}

define i64 @"scheme.base:__init_173"() {
entry:
  %t8168 = ptrtoint ptr @"clo.scheme.base:code:flush-output-port" to i64
  %t8169 = or i64 %t8168, 4
  %t8170 = call i64 @rt_root(i64 %t8169)
  store i64 %t8170, ptr @"scheme.base:flush-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_174"() {
entry:
  %t8211 = ptrtoint ptr @"clo.scheme.base:code:close-port" to i64
  %t8212 = or i64 %t8211, 4
  %t8213 = call i64 @rt_root(i64 %t8212)
  store i64 %t8213, ptr @"scheme.base:close-port"
  ret i64 17
}

define i64 @"scheme.base:__init_175"() {
entry:
  %t8239 = ptrtoint ptr @"clo.scheme.base:code:close-input-port" to i64
  %t8240 = or i64 %t8239, 4
  %t8241 = call i64 @rt_root(i64 %t8240)
  store i64 %t8241, ptr @"scheme.base:close-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_176"() {
entry:
  %t8267 = ptrtoint ptr @"clo.scheme.base:code:close-output-port" to i64
  %t8268 = or i64 %t8267, 4
  %t8269 = call i64 @rt_root(i64 %t8268)
  store i64 %t8269, ptr @"scheme.base:close-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_177"() {
entry:
  %t8300 = ptrtoint ptr @"clo.scheme.base:code:char-ready?" to i64
  %t8301 = or i64 %t8300, 4
  %t8302 = call i64 @rt_root(i64 %t8301)
  store i64 %t8302, ptr @"scheme.base:char-ready?"
  ret i64 17
}

define i64 @"scheme.base:__init_178"() {
entry:
  %t8333 = ptrtoint ptr @"clo.scheme.base:code:u8-ready?" to i64
  %t8334 = or i64 %t8333, 4
  %t8335 = call i64 @rt_root(i64 %t8334)
  store i64 %t8335, ptr @"scheme.base:u8-ready?"
  ret i64 17
}

define i64 @"scheme.base:__init_179"() {
entry:
  %t8381 = ptrtoint ptr @"clo.scheme.base:code:%check-binary-port" to i64
  %t8382 = or i64 %t8381, 4
  %t8383 = call i64 @rt_root(i64 %t8382)
  store i64 %t8383, ptr @"scheme.base:%check-binary-port"
  ret i64 17
}

define i64 @"scheme.base:__init_180"() {
entry:
  %t8401 = ptrtoint ptr @"clo.scheme.base:code:%binary-input-arg" to i64
  %t8402 = or i64 %t8401, 4
  %t8403 = call i64 @rt_root(i64 %t8402)
  store i64 %t8403, ptr @"scheme.base:%binary-input-arg"
  ret i64 17
}

define i64 @"scheme.base:__init_181"() {
entry:
  %t8421 = ptrtoint ptr @"clo.scheme.base:code:%binary-output-arg" to i64
  %t8422 = or i64 %t8421, 4
  %t8423 = call i64 @rt_root(i64 %t8422)
  store i64 %t8423, ptr @"scheme.base:%binary-output-arg"
  ret i64 17
}

define i64 @"scheme.base:__init_182"() {
entry:
  %t8534 = ptrtoint ptr @"clo.scheme.base:code:%byte-range" to i64
  %t8535 = or i64 %t8534, 4
  %t8536 = call i64 @rt_root(i64 %t8535)
  store i64 %t8536, ptr @"scheme.base:%byte-range"
  ret i64 17
}

define i64 @"scheme.base:__init_183"() {
entry:
  %t8559 = ptrtoint ptr @"clo.scheme.base:code:open-input-bytevector" to i64
  %t8560 = or i64 %t8559, 4
  %t8561 = call i64 @rt_root(i64 %t8560)
  store i64 %t8561, ptr @"scheme.base:open-input-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_184"() {
entry:
  %t8566 = ptrtoint ptr @"clo.scheme.base:code:open-output-bytevector" to i64
  %t8567 = or i64 %t8566, 4
  %t8568 = call i64 @rt_root(i64 %t8567)
  store i64 %t8568, ptr @"scheme.base:open-output-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_185"() {
entry:
  %t8603 = ptrtoint ptr @"clo.scheme.base:code:get-output-bytevector" to i64
  %t8604 = or i64 %t8603, 4
  %t8605 = call i64 @rt_root(i64 %t8604)
  store i64 %t8605, ptr @"scheme.base:get-output-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_186"() {
entry:
  %t8625 = ptrtoint ptr @"clo.scheme.base:code:%byte-at-eof?" to i64
  %t8626 = or i64 %t8625, 4
  %t8627 = call i64 @rt_root(i64 %t8626)
  store i64 %t8627, ptr @"scheme.base:%byte-at-eof?"
  ret i64 17
}

define i64 @"scheme.base:__init_187"() {
entry:
  %t8698 = ptrtoint ptr @"clo.scheme.base:code:read-u8" to i64
  %t8699 = or i64 %t8698, 4
  %t8700 = call i64 @rt_root(i64 %t8699)
  store i64 %t8700, ptr @"scheme.base:read-u8"
  ret i64 17
}

define i64 @"scheme.base:__init_188"() {
entry:
  %t8753 = ptrtoint ptr @"clo.scheme.base:code:peek-u8" to i64
  %t8754 = or i64 %t8753, 4
  %t8755 = call i64 @rt_root(i64 %t8754)
  store i64 %t8755, ptr @"scheme.base:peek-u8"
  ret i64 17
}

define i64 @"scheme.base:__init_189"() {
entry:
  %t8850 = ptrtoint ptr @"clo.scheme.base:code:read-bytevector" to i64
  %t8851 = or i64 %t8850, 4
  %t8852 = call i64 @rt_root(i64 %t8851)
  store i64 %t8852, ptr @"scheme.base:read-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_190"() {
entry:
  %t9063 = ptrtoint ptr @"clo.scheme.base:code:read-bytevector!" to i64
  %t9064 = or i64 %t9063, 4
  %t9065 = call i64 @rt_root(i64 %t9064)
  store i64 %t9065, ptr @"scheme.base:read-bytevector!"
  ret i64 17
}

define i64 @"scheme.base:__init_191"() {
entry:
  %t9110 = ptrtoint ptr @"clo.scheme.base:code:%byte-reserve!" to i64
  %t9111 = or i64 %t9110, 4
  %t9112 = call i64 @rt_root(i64 %t9111)
  store i64 %t9112, ptr @"scheme.base:%byte-reserve!"
  ret i64 17
}

define i64 @"scheme.base:__init_192"() {
entry:
  %t9293 = ptrtoint ptr @"clo.scheme.base:code:write-u8" to i64
  %t9294 = or i64 %t9293, 4
  %t9295 = call i64 @rt_root(i64 %t9294)
  store i64 %t9295, ptr @"scheme.base:write-u8"
  ret i64 17
}

define i64 @"scheme.base:__init_193"() {
entry:
  %t9438 = ptrtoint ptr @"clo.scheme.base:code:write-bytevector" to i64
  %t9439 = or i64 %t9438, 4
  %t9440 = call i64 @rt_root(i64 %t9439)
  store i64 %t9440, ptr @"scheme.base:write-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_194"() {
entry:
  %t9461 = ptrtoint ptr @"clo.scheme.base:code:%flush-binary-file" to i64
  %t9462 = or i64 %t9461, 4
  %t9463 = call i64 @rt_root(i64 %t9462)
  store i64 %t9463, ptr @"scheme.base:%flush-binary-file"
  ret i64 17
}

define i64 @"scheme.base:__init_195"() {
entry:
  %t9508 = ptrtoint ptr @"clo.scheme.base:code:string->utf8" to i64
  %t9509 = or i64 %t9508, 4
  %t9510 = call i64 @rt_root(i64 %t9509)
  store i64 %t9510, ptr @"scheme.base:string->utf8"
  ret i64 17
}

define i64 @"scheme.base:__init_196"() {
entry:
  %t9589 = ptrtoint ptr @"clo.scheme.base:code:utf8->string" to i64
  %t9590 = or i64 %t9589, 4
  %t9591 = call i64 @rt_root(i64 %t9590)
  store i64 %t9591, ptr @"scheme.base:utf8->string"
  ret i64 17
}

define i64 @"scheme.base:__init_197"() {
entry:
  %t9592 = call i64 @rt_root(i64 1)
  store i64 %t9592, ptr @"scheme.base:%stdout-port"
  ret i64 17
}

define i64 @"scheme.base:__init_198"() {
entry:
  %t9593 = call i64 @rt_root(i64 1)
  store i64 %t9593, ptr @"scheme.base:%stderr-port"
  ret i64 17
}

define i64 @"scheme.base:__init_199"() {
entry:
  %t9594 = call i64 @rt_root(i64 1)
  store i64 %t9594, ptr @"scheme.base:%stdin-port"
  ret i64 17
}

define i64 @"scheme.base:__init_200"() {
entry:
  %t9637 = ptrtoint ptr @"clo.scheme.base:code:current-output-port" to i64
  %t9638 = or i64 %t9637, 4
  %t9639 = call i64 @rt_root(i64 %t9638)
  store i64 %t9639, ptr @"scheme.base:current-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_201"() {
entry:
  %t9676 = ptrtoint ptr @"clo.scheme.base:code:current-error-port" to i64
  %t9677 = or i64 %t9676, 4
  %t9678 = call i64 @rt_root(i64 %t9677)
  store i64 %t9678, ptr @"scheme.base:current-error-port"
  ret i64 17
}

define i64 @"scheme.base:__init_202"() {
entry:
  %t9715 = ptrtoint ptr @"clo.scheme.base:code:current-input-port" to i64
  %t9716 = or i64 %t9715, 4
  %t9717 = call i64 @rt_root(i64 %t9716)
  store i64 %t9717, ptr @"scheme.base:current-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_203"() {
entry:
  %t9759 = ptrtoint ptr @"clo.scheme.base:code:call-with-port" to i64
  %t9760 = or i64 %t9759, 4
  %t9761 = call i64 @rt_root(i64 %t9760)
  store i64 %t9761, ptr @"scheme.base:call-with-port"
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

