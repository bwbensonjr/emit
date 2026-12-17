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
@"clo.scheme.base:code_252" = private constant [2 x i64] [i64 ptrtoint (ptr @"scheme.base:code_252" to i64), i64 ptrtoint (ptr getelementptr (i8, ptr @"clo.scheme.base:code_252", i64 4) to i64)], align 8
@"clo.scheme.base:code:length" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:length" to i64)], align 8
@.str.proc.14 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.15 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.14, ptr null, i64 0 }
@.str.proc.16 = private unnamed_addr constant [8 x i8] c"reverse\00"
@.proc.17 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.16, ptr null, i64 0 }
@"clo.scheme.base:code_259" = private constant [2 x i64] [i64 ptrtoint (ptr @"scheme.base:code_259" to i64), i64 ptrtoint (ptr getelementptr (i8, ptr @"clo.scheme.base:code_259", i64 4) to i64)], align 8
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
@"clo.scheme.base:code_277" = private constant [2 x i64] [i64 ptrtoint (ptr @"scheme.base:code_277" to i64), i64 ptrtoint (ptr getelementptr (i8, ptr @"clo.scheme.base:code_277", i64 4) to i64)], align 8
@"clo.scheme.base:code:append" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:append" to i64)], align 8
@.str.proc.26 = private unnamed_addr constant [6 x i8] c"%map1\00"
@.proc.27 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.26, ptr null, i64 0 }
@"clo.scheme.base:code:%map1" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%map1" to i64)], align 8
@.str.proc.28 = private unnamed_addr constant [11 x i8] c"%any-null?\00"
@.proc.29 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.28, ptr null, i64 0 }
@"clo.scheme.base:code:%any-null?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%any-null?" to i64)], align 8
@.str.proc.30 = private unnamed_addr constant [6 x i8] c"%mapn\00"
@.proc.31 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.30, ptr null, i64 0 }
@"clo.scheme.base:code_289" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_289" to i64)], align 8
@"clo.scheme.base:code_291" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_291" to i64)], align 8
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
@"clo.scheme.base:code_336" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_336" to i64)], align 8
@"clo.scheme.base:code_338" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_338" to i64)], align 8
@"clo.scheme.base:code:%for-eachn" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%for-eachn" to i64)], align 8
@.str.proc.52 = private unnamed_addr constant [9 x i8] c"for-each\00"
@.proc.53 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.52, ptr null, i64 0 }
@"clo.scheme.base:code:for-each" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:for-each" to i64)], align 8
@.str.proc.54 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.55 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.54, ptr null, i64 0 }
@.str.proc.56 = private unnamed_addr constant [6 x i8] c"list?\00"
@.proc.57 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.56, ptr null, i64 0 }
@"clo.scheme.base:code_354" = private constant [2 x i64] [i64 ptrtoint (ptr @"scheme.base:code_354" to i64), i64 ptrtoint (ptr getelementptr (i8, ptr @"clo.scheme.base:code_354", i64 4) to i64)], align 8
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
@"clo.scheme.base:code_395" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_395" to i64)], align 8
@"clo.scheme.base:code:max" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:max" to i64)], align 8
@.str.proc.76 = private unnamed_addr constant [4 x i8] c"min\00"
@.proc.77 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.76, ptr null, i64 0 }
@"clo.scheme.base:code_404" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_404" to i64)], align 8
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
@"clo.scheme.base:code:exact-integer-sqrt" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:exact-integer-sqrt" to i64)], align 8
@.str.proc.117 = private unnamed_addr constant [6 x i8] c"floor\00"
@.proc.118 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.117, ptr null, i64 0 }
@"clo.scheme.base:code:floor" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:floor" to i64)], align 8
@.str.proc.119 = private unnamed_addr constant [8 x i8] c"ceiling\00"
@.proc.120 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.119, ptr null, i64 0 }
@"clo.scheme.base:code:ceiling" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:ceiling" to i64)], align 8
@.str.proc.121 = private unnamed_addr constant [9 x i8] c"truncate\00"
@.proc.122 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.121, ptr null, i64 0 }
@"clo.scheme.base:code:truncate" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:truncate" to i64)], align 8
@.str.proc.123 = private unnamed_addr constant [6 x i8] c"round\00"
@.proc.124 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.123, ptr null, i64 0 }
@"clo.scheme.base:code:round" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:round" to i64)], align 8
@.str.proc.125 = private unnamed_addr constant [18 x i8] c"truncate-quotient\00"
@.proc.126 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.125, ptr null, i64 0 }
@"clo.scheme.base:code:truncate-quotient" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:truncate-quotient" to i64)], align 8
@.str.proc.127 = private unnamed_addr constant [19 x i8] c"truncate-remainder\00"
@.proc.128 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.127, ptr null, i64 0 }
@"clo.scheme.base:code:truncate-remainder" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:truncate-remainder" to i64)], align 8
@.str.proc.129 = private unnamed_addr constant [16 x i8] c"floor-remainder\00"
@.proc.130 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.129, ptr null, i64 0 }
@"clo.scheme.base:code:floor-remainder" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:floor-remainder" to i64)], align 8
@.str.proc.131 = private unnamed_addr constant [15 x i8] c"floor-quotient\00"
@.proc.132 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.131, ptr null, i64 0 }
@"clo.scheme.base:code:floor-quotient" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:floor-quotient" to i64)], align 8
@.str.proc.133 = private unnamed_addr constant [10 x i8] c"truncate/\00"
@.proc.134 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.133, ptr null, i64 0 }
@"clo.scheme.base:code:truncate/" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:truncate/" to i64)], align 8
@.str.proc.135 = private unnamed_addr constant [7 x i8] c"floor/\00"
@.proc.136 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.135, ptr null, i64 0 }
@"clo.scheme.base:code:floor/" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:floor/" to i64)], align 8
@.str.proc.137 = private unnamed_addr constant [10 x i8] c"numerator\00"
@.proc.138 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.137, ptr null, i64 0 }
@.str.lit.139 = private unnamed_addr constant [26 x i8] c"numerator: not an integer\00"
@"clo.scheme.base:code:numerator" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:numerator" to i64)], align 8
@.str.proc.140 = private unnamed_addr constant [12 x i8] c"denominator\00"
@.proc.141 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.140, ptr null, i64 0 }
@.str.lit.142 = private unnamed_addr constant [28 x i8] c"denominator: not an integer\00"
@"clo.scheme.base:code:denominator" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:denominator" to i64)], align 8
@.str.proc.143 = private unnamed_addr constant [8 x i8] c"inexact\00"
@.proc.144 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.143, ptr null, i64 0 }
@"clo.scheme.base:code:inexact" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:inexact" to i64)], align 8
@.str.proc.145 = private unnamed_addr constant [6 x i8] c"exact\00"
@.proc.146 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.145, ptr null, i64 0 }
@"clo.scheme.base:code:exact" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:exact" to i64)], align 8
@.str.proc.147 = private unnamed_addr constant [7 x i8] c"string\00"
@.proc.148 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.147, ptr null, i64 0 }
@"clo.scheme.base:code:string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string" to i64)], align 8
@.str.proc.149 = private unnamed_addr constant [12 x i8] c"%str-concat\00"
@.proc.150 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.149, ptr null, i64 0 }
@.str.lit.151 = private unnamed_addr constant [1 x i8] c"\00"
@"clo.scheme.base:code:%str-concat" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%str-concat" to i64)], align 8
@.str.proc.152 = private unnamed_addr constant [8 x i8] c"chr-cmp\00"
@.proc.153 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.152, ptr null, i64 0 }
@"clo.scheme.base:code:chr-cmp" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:chr-cmp" to i64)], align 8
@.str.proc.154 = private unnamed_addr constant [7 x i8] c"char=?\00"
@.proc.155 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.154, ptr null, i64 0 }
@"clo.scheme.base:code_531" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_531" to i64)], align 8
@"clo.scheme.base:code:char=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:char=?" to i64)], align 8
@.str.proc.156 = private unnamed_addr constant [7 x i8] c"char<?\00"
@.proc.157 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.156, ptr null, i64 0 }
@"clo.scheme.base:code_541" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_541" to i64)], align 8
@"clo.scheme.base:code:char<?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:char<?" to i64)], align 8
@.str.proc.158 = private unnamed_addr constant [7 x i8] c"char>?\00"
@.proc.159 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.158, ptr null, i64 0 }
@"clo.scheme.base:code_551" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_551" to i64)], align 8
@"clo.scheme.base:code:char>?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:char>?" to i64)], align 8
@.str.proc.160 = private unnamed_addr constant [8 x i8] c"char<=?\00"
@.proc.161 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.160, ptr null, i64 0 }
@"clo.scheme.base:code_561" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_561" to i64)], align 8
@"clo.scheme.base:code:char<=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:char<=?" to i64)], align 8
@.str.proc.162 = private unnamed_addr constant [8 x i8] c"char>=?\00"
@.proc.163 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.162, ptr null, i64 0 }
@"clo.scheme.base:code_571" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_571" to i64)], align 8
@"clo.scheme.base:code:char>=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:char>=?" to i64)], align 8
@.str.proc.164 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.165 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.164, ptr null, i64 0 }
@.str.proc.166 = private unnamed_addr constant [13 x i8] c"string->list\00"
@.proc.167 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.166, ptr null, i64 0 }
@.str.sym.168 = private unnamed_addr constant [13 x i8] c"string->list\00"
@.sym.slot.169 = private global i64 0, align 8
@"clo.scheme.base:code:string->list" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string->list" to i64)], align 8
@.str.proc.170 = private unnamed_addr constant [10 x i8] c"ns-digits\00"
@.proc.171 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.170, ptr null, i64 0 }
@"clo.scheme.base:code:ns-digits" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:ns-digits" to i64)], align 8
@.str.proc.172 = private unnamed_addr constant [15 x i8] c"%ns-digit-char\00"
@.proc.173 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.172, ptr null, i64 0 }
@"clo.scheme.base:code:%ns-digit-char" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%ns-digit-char" to i64)], align 8
@.str.proc.174 = private unnamed_addr constant [16 x i8] c"ns-digits-radix\00"
@.proc.175 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.174, ptr null, i64 0 }
@"clo.scheme.base:code:ns-digits-radix" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:ns-digits-radix" to i64)], align 8
@.str.proc.176 = private unnamed_addr constant [11 x i8] c"%radix-ok?\00"
@.proc.177 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.176, ptr null, i64 0 }
@"clo.scheme.base:code:%radix-ok?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%radix-ok?" to i64)], align 8
@.str.proc.178 = private unnamed_addr constant [15 x i8] c"number->string\00"
@.proc.179 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.178, ptr null, i64 0 }
@.str.lit.180 = private unnamed_addr constant [2 x i8] c"0\00"
@.str.lit.181 = private unnamed_addr constant [55 x i8] c"number->string: radix must be 10 for an inexact number\00"
@.str.lit.182 = private unnamed_addr constant [34 x i8] c"number->string: unsupported radix\00"
@.str.lit.183 = private unnamed_addr constant [2 x i8] c"0\00"
@.str.lit.184 = private unnamed_addr constant [55 x i8] c"number->string: radix must be 10 for an inexact number\00"
@.str.lit.185 = private unnamed_addr constant [34 x i8] c"number->string: unsupported radix\00"
@"clo.scheme.base:code:number->string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:number->string" to i64)], align 8
@.str.proc.186 = private unnamed_addr constant [15 x i8] c"string->number\00"
@.proc.187 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.186, ptr null, i64 0 }
@.str.lit.188 = private unnamed_addr constant [34 x i8] c"string->number: unsupported radix\00"
@.str.lit.189 = private unnamed_addr constant [34 x i8] c"string->number: unsupported radix\00"
@"clo.scheme.base:code:string->number" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string->number" to i64)], align 8
@.str.proc.190 = private unnamed_addr constant [14 x i8] c"%raise-kinded\00"
@.proc.191 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.190, ptr null, i64 0 }
@.str.lit.192 = private unnamed_addr constant [3 x i8] c": \00"
@"clo.scheme.base:code:%raise-kinded" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%raise-kinded" to i64)], align 8
@.str.proc.193 = private unnamed_addr constant [6 x i8] c"error\00"
@.proc.194 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.193, ptr null, i64 0 }
@.str.sym.195 = private unnamed_addr constant [6 x i8] c"error\00"
@.sym.slot.196 = private global i64 0, align 8
@"clo.scheme.base:code:error" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:error" to i64)], align 8
@.str.proc.197 = private unnamed_addr constant [12 x i8] c"%read-error\00"
@.proc.198 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.197, ptr null, i64 0 }
@.str.sym.199 = private unnamed_addr constant [5 x i8] c"read\00"
@.sym.slot.200 = private global i64 0, align 8
@"clo.scheme.base:code:%read-error" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%read-error" to i64)], align 8
@"clo.scheme.base:code_636" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_636" to i64)], align 8
@.str.sym.201 = private unnamed_addr constant [8 x i8] c"call/cc\00"
@.sym.slot.202 = private global i64 0, align 8
@.str.lit.203 = private unnamed_addr constant [40 x i8] c"continuation invoked outside its extent\00"
@.str.lit.204 = private unnamed_addr constant [40 x i8] c"continuation invoked outside its extent\00"
@.str.proc.205 = private unnamed_addr constant [31 x i8] c"call-with-current-continuation\00"
@.proc.206 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.205, ptr null, i64 0 }
@"clo.scheme.base:code:call-with-current-continuation" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:call-with-current-continuation" to i64)], align 8
@.str.proc.207 = private unnamed_addr constant [8 x i8] c"call/cc\00"
@.proc.208 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.207, ptr null, i64 0 }
@"clo.scheme.base:code:call/cc" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:call/cc" to i64)], align 8
@.str.proc.209 = private unnamed_addr constant [23 x i8] c"with-exception-handler\00"
@.proc.210 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.209, ptr null, i64 0 }
@"clo.scheme.base:code:with-exception-handler" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:with-exception-handler" to i64)], align 8
@.str.proc.211 = private unnamed_addr constant [6 x i8] c"raise\00"
@.proc.212 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.211, ptr null, i64 0 }
@.str.lit.213 = private unnamed_addr constant [44 x i8] c"handler returned from non-continuable raise\00"
@"clo.scheme.base:code:raise" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:raise" to i64)], align 8
@.str.proc.214 = private unnamed_addr constant [18 x i8] c"raise-continuable\00"
@.proc.215 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.214, ptr null, i64 0 }
@"clo.scheme.base:code:raise-continuable" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:raise-continuable" to i64)], align 8
@.str.proc.216 = private unnamed_addr constant [9 x i8] c"features\00"
@.proc.217 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.216, ptr null, i64 0 }
@.str.sym.218 = private unnamed_addr constant [5 x i8] c"r7rs\00"
@.sym.slot.219 = private global i64 0, align 8
@.str.sym.220 = private unnamed_addr constant [5 x i8] c"emit\00"
@.sym.slot.221 = private global i64 0, align 8
@.str.sym.222 = private unnamed_addr constant [11 x i8] c"ieee-float\00"
@.sym.slot.223 = private global i64 0, align 8
@.str.sym.224 = private unnamed_addr constant [13 x i8] c"full-unicode\00"
@.sym.slot.225 = private global i64 0, align 8
@.str.sym.226 = private unnamed_addr constant [7 x i8] c"srfi-0\00"
@.sym.slot.227 = private global i64 0, align 8
@.str.sym.228 = private unnamed_addr constant [7 x i8] c"srfi-6\00"
@.sym.slot.229 = private global i64 0, align 8
@.str.sym.230 = private unnamed_addr constant [7 x i8] c"srfi-9\00"
@.sym.slot.231 = private global i64 0, align 8
@.str.sym.232 = private unnamed_addr constant [8 x i8] c"srfi-16\00"
@.sym.slot.233 = private global i64 0, align 8
@.str.sym.234 = private unnamed_addr constant [8 x i8] c"srfi-23\00"
@.sym.slot.235 = private global i64 0, align 8
@.str.sym.236 = private unnamed_addr constant [8 x i8] c"srfi-30\00"
@.sym.slot.237 = private global i64 0, align 8
@.str.sym.238 = private unnamed_addr constant [8 x i8] c"srfi-39\00"
@.sym.slot.239 = private global i64 0, align 8
@.str.sym.240 = private unnamed_addr constant [8 x i8] c"srfi-62\00"
@.sym.slot.241 = private global i64 0, align 8
@.str.sym.242 = private unnamed_addr constant [8 x i8] c"srfi-87\00"
@.sym.slot.243 = private global i64 0, align 8
@"clo.scheme.base:code:features" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:features" to i64)], align 8
@.str.proc.244 = private unnamed_addr constant [14 x i8] c"error-object?\00"
@.proc.245 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.244, ptr null, i64 0 }
@"clo.scheme.base:code:error-object?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:error-object?" to i64)], align 8
@.str.proc.246 = private unnamed_addr constant [21 x i8] c"error-object-message\00"
@.proc.247 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.246, ptr null, i64 0 }
@"clo.scheme.base:code:error-object-message" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:error-object-message" to i64)], align 8
@.str.proc.248 = private unnamed_addr constant [23 x i8] c"error-object-irritants\00"
@.proc.249 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.248, ptr null, i64 0 }
@"clo.scheme.base:code:error-object-irritants" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:error-object-irritants" to i64)], align 8
@.str.proc.250 = private unnamed_addr constant [12 x i8] c"read-error?\00"
@.proc.251 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.250, ptr null, i64 0 }
@"clo.scheme.base:code:read-error?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-error?" to i64)], align 8
@.str.proc.252 = private unnamed_addr constant [12 x i8] c"file-error?\00"
@.proc.253 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.252, ptr null, i64 0 }
@.str.sym.254 = private unnamed_addr constant [5 x i8] c"file\00"
@.sym.slot.255 = private global i64 0, align 8
@"clo.scheme.base:code:file-error?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:file-error?" to i64)], align 8
@.str.proc.256 = private unnamed_addr constant [15 x i8] c"make-parameter\00"
@.proc.257 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.256, ptr null, i64 0 }
@"clo.scheme.base:code_694" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_694" to i64)], align 8
@"clo.scheme.base:code_696" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_696" to i64)], align 8
@"clo.scheme.base:code:make-parameter" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:make-parameter" to i64)], align 8
@"clo.scheme.base:code_714" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_714" to i64)], align 8
@"clo.scheme.base:code_718" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_718" to i64)], align 8
@.str.proc.258 = private unnamed_addr constant [16 x i8] c"with-parameters\00"
@.proc.259 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.258, ptr null, i64 0 }
@"clo.scheme.base:code_710" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_710" to i64)], align 8
@"clo.scheme.base:code:with-parameters" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:with-parameters" to i64)], align 8
@.str.proc.260 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.261 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.260, ptr null, i64 0 }
@.str.proc.262 = private unnamed_addr constant [13 x i8] c"list->vector\00"
@.proc.263 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.262, ptr null, i64 0 }
@"clo.scheme.base:code:list->vector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:list->vector" to i64)], align 8
@.str.proc.264 = private unnamed_addr constant [7 x i8] c"vector\00"
@.proc.265 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.264, ptr null, i64 0 }
@"clo.scheme.base:code:vector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector" to i64)], align 8
@.str.proc.266 = private unnamed_addr constant [11 x i8] c"bytevector\00"
@.proc.267 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.266, ptr null, i64 0 }
@"clo.scheme.base:code:bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:bytevector" to i64)], align 8
@.str.proc.268 = private unnamed_addr constant [10 x i8] c"rng-start\00"
@.proc.269 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.268, ptr null, i64 0 }
@"clo.scheme.base:code:rng-start" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rng-start" to i64)], align 8
@.str.proc.270 = private unnamed_addr constant [8 x i8] c"rng-end\00"
@.proc.271 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.270, ptr null, i64 0 }
@"clo.scheme.base:code:rng-end" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rng-end" to i64)], align 8
@.str.proc.272 = private unnamed_addr constant [10 x i8] c"rng-check\00"
@.proc.273 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.272, ptr null, i64 0 }
@.str.lit.274 = private unnamed_addr constant [20 x i8] c"range out of bounds\00"
@"clo.scheme.base:code:rng-check" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rng-check" to i64)], align 8
@.str.proc.275 = private unnamed_addr constant [5 x i8] c"assv\00"
@.proc.276 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.275, ptr null, i64 0 }
@"clo.scheme.base:code:assv" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:assv" to i64)], align 8
@.str.proc.277 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.278 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.277, ptr null, i64 0 }
@.str.proc.279 = private unnamed_addr constant [10 x i8] c"list-copy\00"
@.proc.280 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.279, ptr null, i64 0 }
@"clo.scheme.base:code:list-copy" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:list-copy" to i64)], align 8
@.str.proc.281 = private unnamed_addr constant [10 x i8] c"boolean=?\00"
@.proc.282 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.281, ptr null, i64 0 }
@"clo.scheme.base:code:boolean=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:boolean=?" to i64)], align 8
@.str.proc.283 = private unnamed_addr constant [9 x i8] c"symbol=?\00"
@.proc.284 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.283, ptr null, i64 0 }
@"clo.scheme.base:code:symbol=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:symbol=?" to i64)], align 8
@.str.proc.285 = private unnamed_addr constant [11 x i8] c"eqv-chain?\00"
@.proc.286 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.285, ptr null, i64 0 }
@"clo.scheme.base:code:eqv-chain?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:eqv-chain?" to i64)], align 8
@.str.proc.287 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.288 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.287, ptr null, i64 0 }
@.str.proc.289 = private unnamed_addr constant [8 x i8] c"str-cmp\00"
@.proc.290 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.289, ptr null, i64 0 }
@"clo.scheme.base:code:str-cmp" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-cmp" to i64)], align 8
@.str.proc.291 = private unnamed_addr constant [11 x i8] c"str-chain?\00"
@.proc.292 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.291, ptr null, i64 0 }
@"clo.scheme.base:code:str-chain?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-chain?" to i64)], align 8
@.str.proc.293 = private unnamed_addr constant [16 x i8] c"str-chain-list?\00"
@.proc.294 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.293, ptr null, i64 0 }
@"clo.scheme.base:code:str-chain-list?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-chain-list?" to i64)], align 8
@.str.proc.295 = private unnamed_addr constant [9 x i8] c"string<?\00"
@.proc.296 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.295, ptr null, i64 0 }
@"clo.scheme.base:code_811" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_811" to i64)], align 8
@"clo.scheme.base:code:string<?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string<?" to i64)], align 8
@.str.proc.297 = private unnamed_addr constant [9 x i8] c"string>?\00"
@.proc.298 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.297, ptr null, i64 0 }
@"clo.scheme.base:code_819" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_819" to i64)], align 8
@"clo.scheme.base:code:string>?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string>?" to i64)], align 8
@.str.proc.299 = private unnamed_addr constant [10 x i8] c"string<=?\00"
@.proc.300 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.299, ptr null, i64 0 }
@"clo.scheme.base:code_827" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_827" to i64)], align 8
@"clo.scheme.base:code:string<=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string<=?" to i64)], align 8
@.str.proc.301 = private unnamed_addr constant [10 x i8] c"string>=?\00"
@.proc.302 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.301, ptr null, i64 0 }
@"clo.scheme.base:code_835" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_835" to i64)], align 8
@"clo.scheme.base:code:string>=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string>=?" to i64)], align 8
@.str.proc.303 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.304 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.303, ptr null, i64 0 }
@.str.proc.305 = private unnamed_addr constant [13 x i8] c"vector->list\00"
@.proc.306 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.305, ptr null, i64 0 }
@.str.sym.307 = private unnamed_addr constant [13 x i8] c"vector->list\00"
@.sym.slot.308 = private global i64 0, align 8
@"clo.scheme.base:code:vector->list" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector->list" to i64)], align 8
@.str.proc.309 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.310 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.309, ptr null, i64 0 }
@.str.proc.311 = private unnamed_addr constant [12 x i8] c"vector-copy\00"
@.proc.312 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.311, ptr null, i64 0 }
@.str.sym.313 = private unnamed_addr constant [12 x i8] c"vector-copy\00"
@.sym.slot.314 = private global i64 0, align 8
@"clo.scheme.base:code:vector-copy" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-copy" to i64)], align 8
@.str.proc.315 = private unnamed_addr constant [6 x i8] c"inner\00"
@.proc.316 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.315, ptr null, i64 0 }
@.str.proc.317 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.318 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.317, ptr null, i64 0 }
@.str.proc.319 = private unnamed_addr constant [14 x i8] c"vector-append\00"
@.proc.320 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.319, ptr null, i64 0 }
@"clo.scheme.base:code:vector-append" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-append" to i64)], align 8
@.str.proc.321 = private unnamed_addr constant [10 x i8] c"vec-total\00"
@.proc.322 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.321, ptr null, i64 0 }
@"clo.scheme.base:code:vec-total" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vec-total" to i64)], align 8
@.str.proc.323 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.324 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.323, ptr null, i64 0 }
@.str.proc.325 = private unnamed_addr constant [13 x i8] c"vector-fill!\00"
@.proc.326 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.325, ptr null, i64 0 }
@.str.sym.327 = private unnamed_addr constant [13 x i8] c"vector-fill!\00"
@.sym.slot.328 = private global i64 0, align 8
@"clo.scheme.base:code:vector-fill!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-fill!" to i64)], align 8
@.str.proc.329 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.330 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.329, ptr null, i64 0 }
@.str.proc.331 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.332 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.331, ptr null, i64 0 }
@.str.proc.333 = private unnamed_addr constant [13 x i8] c"vector-copy!\00"
@.proc.334 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.333, ptr null, i64 0 }
@.str.sym.335 = private unnamed_addr constant [13 x i8] c"vector-copy!\00"
@.sym.slot.336 = private global i64 0, align 8
@"clo.scheme.base:code:vector-copy!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-copy!" to i64)], align 8
@.str.proc.337 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.338 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.337, ptr null, i64 0 }
@.str.proc.339 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.340 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.339, ptr null, i64 0 }
@.str.proc.341 = private unnamed_addr constant [11 x i8] c"vector-map\00"
@.proc.342 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.341, ptr null, i64 0 }
@"clo.scheme.base:code:vector-map" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-map" to i64)], align 8
@.str.proc.343 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.344 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.343, ptr null, i64 0 }
@.str.proc.345 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.346 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.345, ptr null, i64 0 }
@.str.proc.347 = private unnamed_addr constant [16 x i8] c"vector-for-each\00"
@.proc.348 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.347, ptr null, i64 0 }
@"clo.scheme.base:code:vector-for-each" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-for-each" to i64)], align 8
@.str.proc.349 = private unnamed_addr constant [12 x i8] c"vec-min-len\00"
@.proc.350 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.349, ptr null, i64 0 }
@"clo.scheme.base:code:vec-min-len" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vec-min-len" to i64)], align 8
@.str.proc.351 = private unnamed_addr constant [8 x i8] c"vec-nth\00"
@.proc.352 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.351, ptr null, i64 0 }
@"clo.scheme.base:code:vec-nth" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vec-nth" to i64)], align 8
@.str.proc.353 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.354 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.353, ptr null, i64 0 }
@.str.proc.355 = private unnamed_addr constant [15 x i8] c"string->vector\00"
@.proc.356 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.355, ptr null, i64 0 }
@.str.sym.357 = private unnamed_addr constant [15 x i8] c"string->vector\00"
@.sym.slot.358 = private global i64 0, align 8
@"clo.scheme.base:code:string->vector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string->vector" to i64)], align 8
@.str.proc.359 = private unnamed_addr constant [15 x i8] c"vector->string\00"
@.proc.360 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.359, ptr null, i64 0 }
@.str.sym.361 = private unnamed_addr constant [15 x i8] c"vector->string\00"
@.sym.slot.362 = private global i64 0, align 8
@"clo.scheme.base:code:vector->string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector->string" to i64)], align 8
@.str.proc.363 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.364 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.363, ptr null, i64 0 }
@.str.proc.365 = private unnamed_addr constant [11 x i8] c"string-map\00"
@.proc.366 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.365, ptr null, i64 0 }
@"clo.scheme.base:code:string-map" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string-map" to i64)], align 8
@.str.proc.367 = private unnamed_addr constant [13 x i8] c"str-map-call\00"
@.proc.368 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.367, ptr null, i64 0 }
@"clo.scheme.base:code:str-map-call" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-map-call" to i64)], align 8
@.str.proc.369 = private unnamed_addr constant [14 x i8] c"str-map-piece\00"
@.proc.370 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.369, ptr null, i64 0 }
@.str.lit.371 = private unnamed_addr constant [65 x i8] c"string-map: procedure returned a non-character, non-string value\00"
@"clo.scheme.base:code:str-map-piece" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-map-piece" to i64)], align 8
@.str.proc.372 = private unnamed_addr constant [13 x i8] c"str-map-rest\00"
@.proc.373 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.372, ptr null, i64 0 }
@"clo.scheme.base:code:str-map-rest" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-map-rest" to i64)], align 8
@.str.proc.374 = private unnamed_addr constant [5 x i8] c"copy\00"
@.proc.375 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.374, ptr null, i64 0 }
@.str.proc.376 = private unnamed_addr constant [5 x i8] c"fill\00"
@.proc.377 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.376, ptr null, i64 0 }
@.str.proc.378 = private unnamed_addr constant [19 x i8] c"str-concat-reverse\00"
@.proc.379 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.378, ptr null, i64 0 }
@"clo.scheme.base:code:str-concat-reverse" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-concat-reverse" to i64)], align 8
@.str.proc.380 = private unnamed_addr constant [17 x i8] c"str-total-length\00"
@.proc.381 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.380, ptr null, i64 0 }
@"clo.scheme.base:code:str-total-length" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-total-length" to i64)], align 8
@.str.proc.382 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.383 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.382, ptr null, i64 0 }
@.str.proc.384 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.385 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.384, ptr null, i64 0 }
@.str.proc.386 = private unnamed_addr constant [16 x i8] c"string-for-each\00"
@.proc.387 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.386, ptr null, i64 0 }
@"clo.scheme.base:code:string-for-each" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string-for-each" to i64)], align 8
@.str.proc.388 = private unnamed_addr constant [12 x i8] c"str-min-len\00"
@.proc.389 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.388, ptr null, i64 0 }
@"clo.scheme.base:code:str-min-len" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-min-len" to i64)], align 8
@.str.proc.390 = private unnamed_addr constant [8 x i8] c"str-nth\00"
@.proc.391 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.390, ptr null, i64 0 }
@"clo.scheme.base:code:str-nth" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-nth" to i64)], align 8
@.str.proc.392 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.393 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.392, ptr null, i64 0 }
@.str.proc.394 = private unnamed_addr constant [13 x i8] c"string-fill!\00"
@.proc.395 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.394, ptr null, i64 0 }
@.str.sym.396 = private unnamed_addr constant [13 x i8] c"string-fill!\00"
@.sym.slot.397 = private global i64 0, align 8
@"clo.scheme.base:code:string-fill!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string-fill!" to i64)], align 8
@.str.proc.398 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.399 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.398, ptr null, i64 0 }
@.str.proc.400 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.401 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.400, ptr null, i64 0 }
@.str.proc.402 = private unnamed_addr constant [13 x i8] c"string-copy!\00"
@.proc.403 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.402, ptr null, i64 0 }
@.str.sym.404 = private unnamed_addr constant [13 x i8] c"string-copy!\00"
@.sym.slot.405 = private global i64 0, align 8
@"clo.scheme.base:code:string-copy!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string-copy!" to i64)], align 8
@.str.proc.406 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.407 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.406, ptr null, i64 0 }
@.str.proc.408 = private unnamed_addr constant [16 x i8] c"bytevector-copy\00"
@.proc.409 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.408, ptr null, i64 0 }
@.str.sym.410 = private unnamed_addr constant [16 x i8] c"bytevector-copy\00"
@.sym.slot.411 = private global i64 0, align 8
@"clo.scheme.base:code:bytevector-copy" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:bytevector-copy" to i64)], align 8
@.str.proc.412 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.413 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.412, ptr null, i64 0 }
@.str.proc.414 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.415 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.414, ptr null, i64 0 }
@.str.proc.416 = private unnamed_addr constant [17 x i8] c"bytevector-copy!\00"
@.proc.417 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.416, ptr null, i64 0 }
@.str.sym.418 = private unnamed_addr constant [17 x i8] c"bytevector-copy!\00"
@.sym.slot.419 = private global i64 0, align 8
@"clo.scheme.base:code:bytevector-copy!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:bytevector-copy!" to i64)], align 8
@.str.proc.420 = private unnamed_addr constant [6 x i8] c"inner\00"
@.proc.421 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.420, ptr null, i64 0 }
@.str.proc.422 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.423 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.422, ptr null, i64 0 }
@.str.proc.424 = private unnamed_addr constant [18 x i8] c"bytevector-append\00"
@.proc.425 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.424, ptr null, i64 0 }
@"clo.scheme.base:code:bytevector-append" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:bytevector-append" to i64)], align 8
@.str.proc.426 = private unnamed_addr constant [9 x i8] c"bv-total\00"
@.proc.427 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.426, ptr null, i64 0 }
@"clo.scheme.base:code:bv-total" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:bv-total" to i64)], align 8
@.str.proc.428 = private unnamed_addr constant [12 x i8] c"rationalize\00"
@.proc.429 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.428, ptr null, i64 0 }
@"clo.scheme.base:code:rationalize" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rationalize" to i64)], align 8
@.str.proc.430 = private unnamed_addr constant [10 x i8] c"rat-exact\00"
@.proc.431 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.430, ptr null, i64 0 }
@.str.lit.432 = private unnamed_addr constant [70 x i8] c"rationalize: no exact rational in range (Emit has no exact rationals)\00"
@.str.lit.433 = private unnamed_addr constant [70 x i8] c"rationalize: no exact rational in range (Emit has no exact rationals)\00"
@"clo.scheme.base:code:rat-exact" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-exact" to i64)], align 8
@.str.proc.434 = private unnamed_addr constant [9 x i8] c"rat-ceil\00"
@.proc.435 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.434, ptr null, i64 0 }
@"clo.scheme.base:code:rat-ceil" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-ceil" to i64)], align 8
@.str.proc.436 = private unnamed_addr constant [10 x i8] c"rat-floor\00"
@.proc.437 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.436, ptr null, i64 0 }
@"clo.scheme.base:code:rat-floor" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-floor" to i64)], align 8
@.str.proc.438 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.439 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.438, ptr null, i64 0 }
@.str.lit.440 = private unnamed_addr constant [60 x i8] c"rationalize: no rational found within the denominator limit\00"
@.str.proc.441 = private unnamed_addr constant [12 x i8] c"rat-inexact\00"
@.proc.442 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.441, ptr null, i64 0 }
@.flo.443 = private constant { i64, double } { i64 8, double 0.0 }, align 8
@"clo.scheme.base:code:rat-inexact" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-inexact" to i64)], align 8
@.str.proc.444 = private unnamed_addr constant [11 x i8] c"rat-num-in\00"
@.proc.445 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.444, ptr null, i64 0 }
@"clo.scheme.base:code:rat-num-in" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-num-in" to i64)], align 8
@.str.proc.446 = private unnamed_addr constant [13 x i8] c"rat-ceil-flo\00"
@.proc.447 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.446, ptr null, i64 0 }
@"clo.scheme.base:code:rat-ceil-flo" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-ceil-flo" to i64)], align 8
@.str.proc.448 = private unnamed_addr constant [7 x i8] c"values\00"
@.proc.449 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.448, ptr null, i64 0 }
@"clo.scheme.base:code:values" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:values" to i64)], align 8
@.str.proc.450 = private unnamed_addr constant [17 x i8] c"call-with-values\00"
@.proc.451 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.450, ptr null, i64 0 }
@"clo.scheme.base:code:call-with-values" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:call-with-values" to i64)], align 8
@.str.proc.452 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.453 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.452, ptr null, i64 0 }
@.str.lit.454 = private unnamed_addr constant [2 x i8] c":\00"
@.str.lit.455 = private unnamed_addr constant [2 x i8] c":\00"
@.str.lit.456 = private unnamed_addr constant [9 x i8] c": read: \00"
@.str.proc.457 = private unnamed_addr constant [10 x i8] c"rd-report\00"
@.proc.458 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.457, ptr null, i64 0 }
@.str.sym.459 = private unnamed_addr constant [17 x i8] c"rd-block-comment\00"
@.sym.slot.460 = private global i64 0, align 8
@.str.lit.461 = private unnamed_addr constant [30 x i8] c"unterminated block comment #|\00"
@.str.lit.462 = private unnamed_addr constant [17 x i8] c" opened at index\00"
@.str.sym.463 = private unnamed_addr constant [7 x i8] c"rd-bar\00"
@.sym.slot.464 = private global i64 0, align 8
@.str.lit.465 = private unnamed_addr constant [26 x i8] c"unterminated |identifier|\00"
@.str.lit.466 = private unnamed_addr constant [17 x i8] c" opened at index\00"
@.str.sym.467 = private unnamed_addr constant [21 x i8] c"rd-unterminated-list\00"
@.sym.slot.468 = private global i64 0, align 8
@.str.lit.469 = private unnamed_addr constant [14 x i8] c"unterminated \00"
@.str.lit.470 = private unnamed_addr constant [7 x i8] c"list [\00"
@.str.lit.471 = private unnamed_addr constant [16 x i8] c"bytevector #u8(\00"
@.str.lit.472 = private unnamed_addr constant [10 x i8] c"vector #(\00"
@.str.lit.473 = private unnamed_addr constant [7 x i8] c"list (\00"
@.str.lit.474 = private unnamed_addr constant [17 x i8] c" opened at index\00"
@.str.sym.475 = private unnamed_addr constant [23 x i8] c"rd-unterminated-string\00"
@.sym.slot.476 = private global i64 0, align 8
@.str.lit.477 = private unnamed_addr constant [22 x i8] c"unterminated string \22\00"
@.str.lit.478 = private unnamed_addr constant [17 x i8] c" opened at index\00"
@.str.sym.479 = private unnamed_addr constant [13 x i8] c"rd-char-name\00"
@.sym.slot.480 = private global i64 0, align 8
@.str.lit.481 = private unnamed_addr constant [23 x i8] c"unknown character name\00"
@.str.sym.482 = private unnamed_addr constant [14 x i8] c"rd-hash-token\00"
@.sym.slot.483 = private global i64 0, align 8
@.str.lit.484 = private unnamed_addr constant [45 x i8] c"not a boolean; write #t, #true, #f or #false\00"
@.str.sym.485 = private unnamed_addr constant [19 x i8] c"rd-label-duplicate\00"
@.sym.slot.486 = private global i64 0, align 8
@.str.lit.487 = private unnamed_addr constant [22 x i8] c"duplicate datum label\00"
@.str.sym.488 = private unnamed_addr constant [20 x i8] c"rd-label-unresolved\00"
@.sym.slot.489 = private global i64 0, align 8
@.str.lit.490 = private unnamed_addr constant [48 x i8] c"datum label reference has no earlier definition\00"
@.str.sym.491 = private unnamed_addr constant [14 x i8] c"rd-label-self\00"
@.sym.slot.492 = private global i64 0, align 8
@.str.lit.493 = private unnamed_addr constant [56 x i8] c"datum label cannot be defined as only its own reference\00"
@.str.sym.494 = private unnamed_addr constant [9 x i8] c"rd-label\00"
@.sym.slot.495 = private global i64 0, align 8
@.str.lit.496 = private unnamed_addr constant [22 x i8] c"malformed datum label\00"
@.str.sym.497 = private unnamed_addr constant [7 x i8] c"rd-eof\00"
@.sym.slot.498 = private global i64 0, align 8
@.str.lit.499 = private unnamed_addr constant [40 x i8] c"end of input where a datum was expected\00"
@.str.lit.500 = private unnamed_addr constant [11 x i8] c", at index\00"
@.str.sym.501 = private unnamed_addr constant [14 x i8] c"rd-unexpected\00"
@.sym.slot.502 = private global i64 0, align 8
@.str.lit.503 = private unnamed_addr constant [14 x i8] c"no datum here\00"
@.str.lit.504 = private unnamed_addr constant [11 x i8] c", at index\00"
@.str.sym.505 = private unnamed_addr constant [12 x i8] c"rd-rational\00"
@.sym.slot.506 = private global i64 0, align 8
@.str.lit.507 = private unnamed_addr constant [57 x i8] c"rational literal syntax is not supported -- Emit has no \00"
@.str.lit.508 = private unnamed_addr constant [39 x i8] c"exact rationals; write 0.5, or (/ 1 2)\00"
@.str.lit.509 = private unnamed_addr constant [20 x i8] c"unrecognized syntax\00"
@"clo.scheme.base:code:rd-report" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rd-report" to i64)], align 8
@.str.proc.510 = private unnamed_addr constant [6 x i8] c"port?\00"
@.proc.511 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.510, ptr null, i64 0 }
@"clo.scheme.base:code:port?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:port?" to i64)], align 8
@.str.proc.512 = private unnamed_addr constant [12 x i8] c"input-port?\00"
@.proc.513 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.512, ptr null, i64 0 }
@"clo.scheme.base:code:input-port?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:input-port?" to i64)], align 8
@.str.proc.514 = private unnamed_addr constant [13 x i8] c"output-port?\00"
@.proc.515 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.514, ptr null, i64 0 }
@"clo.scheme.base:code:output-port?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:output-port?" to i64)], align 8
@.str.proc.516 = private unnamed_addr constant [14 x i8] c"textual-port?\00"
@.proc.517 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.516, ptr null, i64 0 }
@"clo.scheme.base:code:textual-port?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:textual-port?" to i64)], align 8
@.str.proc.518 = private unnamed_addr constant [13 x i8] c"binary-port?\00"
@.proc.519 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.518, ptr null, i64 0 }
@"clo.scheme.base:code:binary-port?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:binary-port?" to i64)], align 8
@.str.proc.520 = private unnamed_addr constant [17 x i8] c"input-port-open?\00"
@.proc.521 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.520, ptr null, i64 0 }
@"clo.scheme.base:code:input-port-open?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:input-port-open?" to i64)], align 8
@.str.proc.522 = private unnamed_addr constant [18 x i8] c"output-port-open?\00"
@.proc.523 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.522, ptr null, i64 0 }
@"clo.scheme.base:code:output-port-open?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:output-port-open?" to i64)], align 8
@.str.proc.524 = private unnamed_addr constant [18 x i8] c"%check-input-port\00"
@.proc.525 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.524, ptr null, i64 0 }
@.str.lit.526 = private unnamed_addr constant [18 x i8] c"not an input port\00"
@.str.lit.527 = private unnamed_addr constant [15 x i8] c"port is closed\00"
@.str.lit.528 = private unnamed_addr constant [45 x i8] c"binary port where a textual port is required\00"
@"clo.scheme.base:code:%check-input-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%check-input-port" to i64)], align 8
@.str.proc.529 = private unnamed_addr constant [16 x i8] c"%input-port-arg\00"
@.proc.530 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.529, ptr null, i64 0 }
@.str.lit.531 = private unnamed_addr constant [19 x i8] c"too many arguments\00"
@"clo.scheme.base:code:%input-port-arg" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%input-port-arg" to i64)], align 8
@.str.proc.532 = private unnamed_addr constant [19 x i8] c"%check-output-port\00"
@.proc.533 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.532, ptr null, i64 0 }
@.str.lit.534 = private unnamed_addr constant [19 x i8] c"not an output port\00"
@.str.lit.535 = private unnamed_addr constant [15 x i8] c"port is closed\00"
@"clo.scheme.base:code:%check-output-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%check-output-port" to i64)], align 8
@.str.proc.536 = private unnamed_addr constant [18 x i8] c"open-input-string\00"
@.proc.537 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.536, ptr null, i64 0 }
@"clo.scheme.base:code:open-input-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:open-input-string" to i64)], align 8
@.str.proc.538 = private unnamed_addr constant [14 x i8] c"%port-at-eof?\00"
@.proc.539 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.538, ptr null, i64 0 }
@"clo.scheme.base:code:%port-at-eof?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%port-at-eof?" to i64)], align 8
@.str.proc.540 = private unnamed_addr constant [10 x i8] c"read-char\00"
@.proc.541 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.540, ptr null, i64 0 }
@.str.sym.542 = private unnamed_addr constant [10 x i8] c"read-char\00"
@.sym.slot.543 = private global i64 0, align 8
@"clo.scheme.base:code:read-char" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-char" to i64)], align 8
@.str.proc.544 = private unnamed_addr constant [10 x i8] c"peek-char\00"
@.proc.545 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.544, ptr null, i64 0 }
@.str.sym.546 = private unnamed_addr constant [10 x i8] c"peek-char\00"
@.sym.slot.547 = private global i64 0, align 8
@"clo.scheme.base:code:peek-char" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:peek-char" to i64)], align 8
@.str.proc.548 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.549 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.548, ptr null, i64 0 }
@.str.proc.550 = private unnamed_addr constant [10 x i8] c"read-line\00"
@.proc.551 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.550, ptr null, i64 0 }
@.str.sym.552 = private unnamed_addr constant [10 x i8] c"read-line\00"
@.sym.slot.553 = private global i64 0, align 8
@"clo.scheme.base:code:read-line" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-line" to i64)], align 8
@.str.proc.554 = private unnamed_addr constant [12 x i8] c"read-string\00"
@.proc.555 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.554, ptr null, i64 0 }
@.str.sym.556 = private unnamed_addr constant [12 x i8] c"read-string\00"
@.sym.slot.557 = private global i64 0, align 8
@"clo.scheme.base:code:read-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-string" to i64)], align 8
@.str.proc.558 = private unnamed_addr constant [19 x i8] c"open-output-string\00"
@.proc.559 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.558, ptr null, i64 0 }
@.str.sym.560 = private unnamed_addr constant [19 x i8] c"open-output-string\00"
@.sym.slot.561 = private global i64 0, align 8
@.str.lit.562 = private unnamed_addr constant [34 x i8] c"cannot open an output string port\00"
@"clo.scheme.base:code:open-output-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:open-output-string" to i64)], align 8
@.str.proc.563 = private unnamed_addr constant [18 x i8] c"get-output-string\00"
@.proc.564 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.563, ptr null, i64 0 }
@.str.sym.565 = private unnamed_addr constant [18 x i8] c"get-output-string\00"
@.sym.slot.566 = private global i64 0, align 8
@.str.lit.567 = private unnamed_addr constant [19 x i8] c"not an output port\00"
@.str.lit.568 = private unnamed_addr constant [18 x i8] c"not a string port\00"
@"clo.scheme.base:code:get-output-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:get-output-string" to i64)], align 8
@.str.proc.569 = private unnamed_addr constant [18 x i8] c"flush-output-port\00"
@.proc.570 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.569, ptr null, i64 0 }
@.str.sym.571 = private unnamed_addr constant [18 x i8] c"flush-output-port\00"
@.sym.slot.572 = private global i64 0, align 8
@"clo.scheme.base:code:flush-output-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:flush-output-port" to i64)], align 8
@.str.proc.573 = private unnamed_addr constant [11 x i8] c"close-port\00"
@.proc.574 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.573, ptr null, i64 0 }
@.str.sym.575 = private unnamed_addr constant [11 x i8] c"close-port\00"
@.sym.slot.576 = private global i64 0, align 8
@.str.lit.577 = private unnamed_addr constant [11 x i8] c"not a port\00"
@"clo.scheme.base:code:close-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:close-port" to i64)], align 8
@.str.proc.578 = private unnamed_addr constant [17 x i8] c"close-input-port\00"
@.proc.579 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.578, ptr null, i64 0 }
@.str.sym.580 = private unnamed_addr constant [17 x i8] c"close-input-port\00"
@.sym.slot.581 = private global i64 0, align 8
@.str.lit.582 = private unnamed_addr constant [18 x i8] c"not an input port\00"
@"clo.scheme.base:code:close-input-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:close-input-port" to i64)], align 8
@.str.proc.583 = private unnamed_addr constant [18 x i8] c"close-output-port\00"
@.proc.584 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.583, ptr null, i64 0 }
@.str.sym.585 = private unnamed_addr constant [18 x i8] c"close-output-port\00"
@.sym.slot.586 = private global i64 0, align 8
@.str.lit.587 = private unnamed_addr constant [19 x i8] c"not an output port\00"
@"clo.scheme.base:code:close-output-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:close-output-port" to i64)], align 8
@.str.proc.588 = private unnamed_addr constant [12 x i8] c"char-ready?\00"
@.proc.589 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.588, ptr null, i64 0 }
@.str.sym.590 = private unnamed_addr constant [12 x i8] c"char-ready?\00"
@.sym.slot.591 = private global i64 0, align 8
@"clo.scheme.base:code:char-ready?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:char-ready?" to i64)], align 8
@.str.proc.592 = private unnamed_addr constant [10 x i8] c"u8-ready?\00"
@.proc.593 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.592, ptr null, i64 0 }
@.str.sym.594 = private unnamed_addr constant [10 x i8] c"u8-ready?\00"
@.sym.slot.595 = private global i64 0, align 8
@"clo.scheme.base:code:u8-ready?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:u8-ready?" to i64)], align 8
@.str.proc.596 = private unnamed_addr constant [19 x i8] c"%check-binary-port\00"
@.proc.597 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.596, ptr null, i64 0 }
@.str.lit.598 = private unnamed_addr constant [18 x i8] c"not an input port\00"
@.str.lit.599 = private unnamed_addr constant [19 x i8] c"not an output port\00"
@.str.lit.600 = private unnamed_addr constant [15 x i8] c"port is closed\00"
@.str.lit.601 = private unnamed_addr constant [45 x i8] c"textual port where a binary port is required\00"
@"clo.scheme.base:code:%check-binary-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%check-binary-port" to i64)], align 8
@.str.proc.602 = private unnamed_addr constant [18 x i8] c"%binary-input-arg\00"
@.proc.603 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.602, ptr null, i64 0 }
@"clo.scheme.base:code:%binary-input-arg" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%binary-input-arg" to i64)], align 8
@.str.proc.604 = private unnamed_addr constant [19 x i8] c"%binary-output-arg\00"
@.proc.605 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.604, ptr null, i64 0 }
@"clo.scheme.base:code:%binary-output-arg" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%binary-output-arg" to i64)], align 8
@.str.proc.606 = private unnamed_addr constant [12 x i8] c"%byte-range\00"
@.proc.607 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.606, ptr null, i64 0 }
@.str.lit.608 = private unnamed_addr constant [20 x i8] c"range out of bounds\00"
@"clo.scheme.base:code:%byte-range" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%byte-range" to i64)], align 8
@.str.proc.609 = private unnamed_addr constant [22 x i8] c"open-input-bytevector\00"
@.proc.610 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.609, ptr null, i64 0 }
@.str.sym.611 = private unnamed_addr constant [22 x i8] c"open-input-bytevector\00"
@.sym.slot.612 = private global i64 0, align 8
@.str.lit.613 = private unnamed_addr constant [17 x i8] c"not a bytevector\00"
@"clo.scheme.base:code:open-input-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:open-input-bytevector" to i64)], align 8
@.str.proc.614 = private unnamed_addr constant [23 x i8] c"open-output-bytevector\00"
@.proc.615 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.614, ptr null, i64 0 }
@"clo.scheme.base:code:open-output-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:open-output-bytevector" to i64)], align 8
@.str.proc.616 = private unnamed_addr constant [22 x i8] c"get-output-bytevector\00"
@.proc.617 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.616, ptr null, i64 0 }
@.str.sym.618 = private unnamed_addr constant [22 x i8] c"get-output-bytevector\00"
@.sym.slot.619 = private global i64 0, align 8
@.str.lit.620 = private unnamed_addr constant [30 x i8] c"not an output bytevector port\00"
@"clo.scheme.base:code:get-output-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:get-output-bytevector" to i64)], align 8
@.str.proc.621 = private unnamed_addr constant [14 x i8] c"%byte-at-eof?\00"
@.proc.622 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.621, ptr null, i64 0 }
@"clo.scheme.base:code:%byte-at-eof?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%byte-at-eof?" to i64)], align 8
@.str.proc.623 = private unnamed_addr constant [8 x i8] c"read-u8\00"
@.proc.624 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.623, ptr null, i64 0 }
@.str.sym.625 = private unnamed_addr constant [8 x i8] c"read-u8\00"
@.sym.slot.626 = private global i64 0, align 8
@"clo.scheme.base:code:read-u8" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-u8" to i64)], align 8
@.str.proc.627 = private unnamed_addr constant [8 x i8] c"peek-u8\00"
@.proc.628 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.627, ptr null, i64 0 }
@.str.sym.629 = private unnamed_addr constant [8 x i8] c"peek-u8\00"
@.sym.slot.630 = private global i64 0, align 8
@"clo.scheme.base:code:peek-u8" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:peek-u8" to i64)], align 8
@.str.proc.631 = private unnamed_addr constant [16 x i8] c"read-bytevector\00"
@.proc.632 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.631, ptr null, i64 0 }
@.str.sym.633 = private unnamed_addr constant [16 x i8] c"read-bytevector\00"
@.sym.slot.634 = private global i64 0, align 8
@"clo.scheme.base:code:read-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-bytevector" to i64)], align 8
@.str.proc.635 = private unnamed_addr constant [17 x i8] c"read-bytevector!\00"
@.proc.636 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.635, ptr null, i64 0 }
@.str.sym.637 = private unnamed_addr constant [17 x i8] c"read-bytevector!\00"
@.sym.slot.638 = private global i64 0, align 8
@"clo.scheme.base:code:read-bytevector!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-bytevector!" to i64)], align 8
@.str.proc.639 = private unnamed_addr constant [15 x i8] c"%byte-reserve!\00"
@.proc.640 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.639, ptr null, i64 0 }
@"clo.scheme.base:code:%byte-reserve!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%byte-reserve!" to i64)], align 8
@.str.proc.641 = private unnamed_addr constant [9 x i8] c"write-u8\00"
@.proc.642 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.641, ptr null, i64 0 }
@.str.sym.643 = private unnamed_addr constant [9 x i8] c"write-u8\00"
@.sym.slot.644 = private global i64 0, align 8
@.str.lit.645 = private unnamed_addr constant [11 x i8] c"not a byte\00"
@.str.lit.646 = private unnamed_addr constant [11 x i8] c"not a byte\00"
@"clo.scheme.base:code:write-u8" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:write-u8" to i64)], align 8
@.str.proc.647 = private unnamed_addr constant [17 x i8] c"write-bytevector\00"
@.proc.648 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.647, ptr null, i64 0 }
@.str.sym.649 = private unnamed_addr constant [17 x i8] c"write-bytevector\00"
@.sym.slot.650 = private global i64 0, align 8
@"clo.scheme.base:code:write-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:write-bytevector" to i64)], align 8
@.str.proc.651 = private unnamed_addr constant [19 x i8] c"%flush-binary-file\00"
@.proc.652 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.651, ptr null, i64 0 }
@.str.lit.653 = private unnamed_addr constant [18 x i8] c"cannot write file\00"
@"clo.scheme.base:code:%flush-binary-file" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%flush-binary-file" to i64)], align 8
@.str.proc.654 = private unnamed_addr constant [13 x i8] c"string->utf8\00"
@.proc.655 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.654, ptr null, i64 0 }
@"clo.scheme.base:code:string->utf8" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string->utf8" to i64)], align 8
@.str.proc.656 = private unnamed_addr constant [13 x i8] c"utf8->string\00"
@.proc.657 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.656, ptr null, i64 0 }
@"clo.scheme.base:code:utf8->string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:utf8->string" to i64)], align 8
@.str.proc.658 = private unnamed_addr constant [20 x i8] c"current-output-port\00"
@.proc.659 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.658, ptr null, i64 0 }
@"clo.scheme.base:code:current-output-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:current-output-port" to i64)], align 8
@.str.proc.660 = private unnamed_addr constant [19 x i8] c"current-error-port\00"
@.proc.661 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.660, ptr null, i64 0 }
@"clo.scheme.base:code:current-error-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:current-error-port" to i64)], align 8
@.str.proc.662 = private unnamed_addr constant [19 x i8] c"current-input-port\00"
@.proc.663 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.662, ptr null, i64 0 }
@"clo.scheme.base:code:current-input-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:current-input-port" to i64)], align 8
@.str.proc.664 = private unnamed_addr constant [15 x i8] c"call-with-port\00"
@.proc.665 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.664, ptr null, i64 0 }
@"clo.scheme.base:code_1434" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_1434" to i64)], align 8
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

define fastcc i64 @"scheme.base:code_252"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t50 = musttail call fastcc i64 @"scheme.base:code_252"(i64 %self, i64 2, i64 %t41, i64 %t49, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  %t52 = ptrtoint ptr @"clo.scheme.base:code_252" to i64
  %t53 = or i64 %t52, 4
  %t54 = musttail call fastcc i64 @"scheme.base:code_252"(i64 %t53, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t54
}

define fastcc i64 @"scheme.base:code_259"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t64 = musttail call fastcc i64 @"scheme.base:code_259"(i64 %self, i64 2, i64 %t61, i64 %t63, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  %t66 = ptrtoint ptr @"clo.scheme.base:code_259" to i64
  %t67 = or i64 %t66, 4
  %t68 = musttail call fastcc i64 @"scheme.base:code_259"(i64 %t67, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t68
}

define fastcc i64 @"scheme.base:code_269"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t87 = musttail call fastcc i64 @"scheme.base:code_269"(i64 %self, i64 2, i64 %t84, i64 %t86, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"scheme.base:code_269" to i64), ptr %t93
  %t95 = or i64 %t94, 4
  %t96 = getelementptr i64, ptr %t93, i64 1
  store i64 %t92, ptr %t96
  %t97 = getelementptr i64, ptr %t93, i64 2
  store i64 %a1, ptr %t97
  %t98 = getelementptr i64, ptr %t93, i64 3
  store i64 %t95, ptr %t98
  %t99 = call i64 @rt_cdr(i64 %a0)
  %t100 = musttail call fastcc i64 @"scheme.base:code_269"(i64 %t95, i64 2, i64 %t92, i64 %t99, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t100
}

define fastcc i64 @"scheme.base:code_277"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t115 = musttail call fastcc i64 @"scheme.base:code_277"(i64 %self, i64 2, i64 %t113, i64 %t114, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  %t134 = ptrtoint ptr @"clo.scheme.base:code_277" to i64
  %t135 = or i64 %t134, 4
  %t136 = call i64 @rt_car(i64 %t133)
  %t137 = call i64 @rt_cdr(i64 %t133)
  %t138 = musttail call fastcc i64 @"scheme.base:code_277"(i64 %t135, i64 2, i64 %t136, i64 %t137, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  %t147 = ptrtoint ptr @"clo.scheme.base:code_277" to i64
  %t148 = or i64 %t147, 4
  %t149 = call i64 @rt_car(i64 %t146)
  %t150 = call i64 @rt_cdr(i64 %t146)
  %t151 = musttail call fastcc i64 @"scheme.base:code_277"(i64 %t148, i64 2, i64 %t149, i64 %t150, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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

define fastcc i64 @"scheme.base:code_289"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"scheme.base:code_291"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t203 = ptrtoint ptr @"clo.scheme.base:code_289" to i64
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
  %t238 = ptrtoint ptr @"clo.scheme.base:code_291" to i64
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

define fastcc i64 @"scheme.base:code_336"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"scheme.base:code_338"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t538 = ptrtoint ptr @"clo.scheme.base:code_336" to i64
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
  %t573 = ptrtoint ptr @"clo.scheme.base:code_338" to i64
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

define fastcc i64 @"scheme.base:code_354"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t649 = musttail call fastcc i64 @"scheme.base:code_354"(i64 %self, i64 2, i64 %t645, i64 %t646, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  %t651 = ptrtoint ptr @"clo.scheme.base:code_354" to i64
  %t652 = or i64 %t651, 4
  %t653 = musttail call fastcc i64 @"scheme.base:code_354"(i64 %t652, i64 2, i64 %a0, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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

define fastcc i64 @"scheme.base:code_377"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t737 = musttail call fastcc i64 @"scheme.base:code_377"(i64 %self, i64 2, i64 %t731, i64 %t736, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"scheme.base:code_377" to i64), ptr %t752
  %t754 = or i64 %t753, 4
  %t755 = getelementptr i64, ptr %t752, i64 1
  store i64 %t754, ptr %t755
  %t756 = getelementptr i64, ptr %t752, i64 2
  store i64 %t751, ptr %t756
  %t757 = musttail call fastcc i64 @"scheme.base:code_377"(i64 %t754, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"scheme.base:code_377" to i64), ptr %t762
  %t764 = or i64 %t763, 4
  %t765 = getelementptr i64, ptr %t762, i64 1
  store i64 %t764, ptr %t765
  %t766 = getelementptr i64, ptr %t762, i64 2
  store i64 %t761, ptr %t766
  %t767 = musttail call fastcc i64 @"scheme.base:code_377"(i64 %t764, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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

define fastcc i64 @"scheme.base:code_395"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t826 = ptrtoint ptr @"clo.scheme.base:code_395" to i64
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
  %t834 = ptrtoint ptr @"clo.scheme.base:code_395" to i64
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

define fastcc i64 @"scheme.base:code_404"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t864 = ptrtoint ptr @"clo.scheme.base:code_404" to i64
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
  %t872 = ptrtoint ptr @"clo.scheme.base:code_404" to i64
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
  %t1259 = load i64, ptr @"scheme.base:%isqrt"
  call void @rt_check_callable(i64 %t1259)
  %t1260 = and i64 %t1259, -8
  %t1261 = inttoptr i64 %t1260 to ptr
  %t1262 = load i64, ptr %t1261
  %t1263 = inttoptr i64 %t1262 to ptr
  %t1264 = call fastcc i64%t1263(i64 %t1259, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1265 = or i64 %t1264, %t1264
  %t1266 = and i64 %t1265, 7
  %t1267 = icmp eq i64 %t1266, 0
  br i1 %t1267, label %fixfast347, label %fixslow348
fixfast347:
  %t1268 = ashr i64 %t1264, 3
  %t1269 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1268, i64 %t1264)
  %t1270 = extractvalue {i64, i1} %t1269, 0
  %t1271 = extractvalue {i64, i1} %t1269, 1
  br i1 %t1271, label %fixslow348, label %fixmerge349
fixslow348:
  %t1272 = call i64 @rt_mul(i64 %t1264, i64 %t1264)
  br label %fixmerge349
fixmerge349:
  %t1273 = phi i64 [ %t1270, %fixfast347 ], [ %t1272, %fixslow348 ]
  %t1274 = or i64 %a0, %t1273
  %t1275 = and i64 %t1274, 7
  %t1276 = icmp eq i64 %t1275, 0
  br i1 %t1276, label %fixfast350, label %fixslow351
fixfast350:
  %t1277 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t1273)
  %t1278 = extractvalue {i64, i1} %t1277, 0
  %t1279 = extractvalue {i64, i1} %t1277, 1
  br i1 %t1279, label %fixslow351, label %fixmerge352
fixslow351:
  %t1280 = call i64 @rt_sub(i64 %a0, i64 %t1273)
  br label %fixmerge352
fixmerge352:
  %t1281 = phi i64 [ %t1278, %fixfast350 ], [ %t1280, %fixslow351 ]
  %t1282 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t1282)
  %t1283 = and i64 %t1282, -8
  %t1284 = inttoptr i64 %t1283 to ptr
  %t1285 = load i64, ptr %t1284
  %t1286 = inttoptr i64 %t1285 to ptr
  %t1287 = musttail call fastcc i64 %t1286(i64 %t1282, i64 2, i64 %t1264, i64 %t1281, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1287
}

define fastcc i64 @"scheme.base:code:floor"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1291 = icmp eq i64 %argc, 1
  br i1 %t1291, label %argok354, label %arityerr353
arityerr353:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.118)
  unreachable
argok354:
  %t1292 = call i64 @rt_exact_p(i64 %a0)
  %t1293 = icmp ne i64 %t1292, 1
  br i1 %t1293, label %then355, label %else356
then355:
  ret i64 %a0
else356:
  %t1294 = call i64 @rt_flo_floor(i64 %a0)
  ret i64 %t1294
}

define fastcc i64 @"scheme.base:code:ceiling"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1298 = icmp eq i64 %argc, 1
  br i1 %t1298, label %argok358, label %arityerr357
arityerr357:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.120)
  unreachable
argok358:
  %t1299 = call i64 @rt_exact_p(i64 %a0)
  %t1300 = icmp ne i64 %t1299, 1
  br i1 %t1300, label %then359, label %else360
then359:
  ret i64 %a0
else360:
  %t1301 = call i64 @rt_flo_ceiling(i64 %a0)
  ret i64 %t1301
}

define fastcc i64 @"scheme.base:code:truncate"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1305 = icmp eq i64 %argc, 1
  br i1 %t1305, label %argok362, label %arityerr361
arityerr361:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.122)
  unreachable
argok362:
  %t1306 = call i64 @rt_exact_p(i64 %a0)
  %t1307 = icmp ne i64 %t1306, 1
  br i1 %t1307, label %then363, label %else364
then363:
  ret i64 %a0
else364:
  %t1308 = call i64 @rt_flo_truncate(i64 %a0)
  ret i64 %t1308
}

define fastcc i64 @"scheme.base:code:round"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1312 = icmp eq i64 %argc, 1
  br i1 %t1312, label %argok366, label %arityerr365
arityerr365:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.124)
  unreachable
argok366:
  %t1313 = call i64 @rt_exact_p(i64 %a0)
  %t1314 = icmp ne i64 %t1313, 1
  br i1 %t1314, label %then367, label %else368
then367:
  ret i64 %a0
else368:
  %t1315 = call i64 @rt_flo_round(i64 %a0)
  ret i64 %t1315
}

define fastcc i64 @"scheme.base:code:truncate-quotient"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1319 = icmp eq i64 %argc, 2
  br i1 %t1319, label %argok370, label %arityerr369
arityerr369:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.126)
  unreachable
argok370:
  %t1320 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  ret i64 %t1320
}

define fastcc i64 @"scheme.base:code:truncate-remainder"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1324 = icmp eq i64 %argc, 2
  br i1 %t1324, label %argok372, label %arityerr371
arityerr371:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.128)
  unreachable
argok372:
  %t1325 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  ret i64 %t1325
}

define fastcc i64 @"scheme.base:code:floor-remainder"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1329 = icmp eq i64 %argc, 2
  br i1 %t1329, label %argok374, label %arityerr373
arityerr373:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.130)
  unreachable
argok374:
  %t1330 = call i64 @rt_modulo(i64 %a0, i64 %a1)
  ret i64 %t1330
}

define fastcc i64 @"scheme.base:code:floor-quotient"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1334 = icmp eq i64 %argc, 2
  br i1 %t1334, label %argok376, label %arityerr375
arityerr375:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.132)
  unreachable
argok376:
  %t1335 = call i64 @rt_modulo(i64 %a0, i64 %a1)
  %t1336 = or i64 %a0, %t1335
  %t1337 = and i64 %t1336, 7
  %t1338 = icmp eq i64 %t1337, 0
  br i1 %t1338, label %fixfast377, label %fixslow378
fixfast377:
  %t1339 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t1335)
  %t1340 = extractvalue {i64, i1} %t1339, 0
  %t1341 = extractvalue {i64, i1} %t1339, 1
  br i1 %t1341, label %fixslow378, label %fixmerge379
fixslow378:
  %t1342 = call i64 @rt_sub(i64 %a0, i64 %t1335)
  br label %fixmerge379
fixmerge379:
  %t1343 = phi i64 [ %t1340, %fixfast377 ], [ %t1342, %fixslow378 ]
  %t1344 = call i64 @rt_quotient(i64 %t1343, i64 %a1)
  ret i64 %t1344
}

define fastcc i64 @"scheme.base:code:truncate/"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1348 = icmp eq i64 %argc, 2
  br i1 %t1348, label %argok381, label %arityerr380
arityerr380:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.134)
  unreachable
argok381:
  %t1349 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  %t1350 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  %t1351 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t1351)
  %t1352 = and i64 %t1351, -8
  %t1353 = inttoptr i64 %t1352 to ptr
  %t1354 = load i64, ptr %t1353
  %t1355 = inttoptr i64 %t1354 to ptr
  %t1356 = musttail call fastcc i64 %t1355(i64 %t1351, i64 2, i64 %t1349, i64 %t1350, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1356
}

define fastcc i64 @"scheme.base:code:floor/"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1360 = icmp eq i64 %argc, 2
  br i1 %t1360, label %argok383, label %arityerr382
arityerr382:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.136)
  unreachable
argok383:
  %t1361 = load i64, ptr @"scheme.base:floor-quotient"
  call void @rt_check_callable(i64 %t1361)
  %t1362 = and i64 %t1361, -8
  %t1363 = inttoptr i64 %t1362 to ptr
  %t1364 = load i64, ptr %t1363
  %t1365 = inttoptr i64 %t1364 to ptr
  %t1366 = call fastcc i64%t1365(i64 %t1361, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1367 = call i64 @rt_modulo(i64 %a0, i64 %a1)
  %t1368 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t1368)
  %t1369 = and i64 %t1368, -8
  %t1370 = inttoptr i64 %t1369 to ptr
  %t1371 = load i64, ptr %t1370
  %t1372 = inttoptr i64 %t1371 to ptr
  %t1373 = musttail call fastcc i64 %t1372(i64 %t1368, i64 2, i64 %t1366, i64 %t1367, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1373
}

define fastcc i64 @"scheme.base:code:numerator"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1377 = icmp eq i64 %argc, 1
  br i1 %t1377, label %argok385, label %arityerr384
arityerr384:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.138)
  unreachable
argok385:
  %t1378 = call i64 @rt_integer_p(i64 %a0)
  %t1379 = icmp ne i64 %t1378, 1
  br i1 %t1379, label %then386, label %else387
then386:
  ret i64 %a0
else387:
  %t1380 = call i64 @rt_make_string(ptr @.str.lit.139, i64 25)
  %t1381 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1381)
  %t1382 = and i64 %t1381, -8
  %t1383 = inttoptr i64 %t1382 to ptr
  %t1384 = load i64, ptr %t1383
  %t1385 = inttoptr i64 %t1384 to ptr
  %t1386 = musttail call fastcc i64 %t1385(i64 %t1381, i64 2, i64 %t1380, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1386
}

define fastcc i64 @"scheme.base:code:denominator"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1390 = icmp eq i64 %argc, 1
  br i1 %t1390, label %argok389, label %arityerr388
arityerr388:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.141)
  unreachable
argok389:
  %t1391 = call i64 @rt_integer_p(i64 %a0)
  %t1392 = icmp ne i64 %t1391, 1
  br i1 %t1392, label %then390, label %else391
then390:
  %t1393 = call i64 @rt_exact_p(i64 %a0)
  %t1394 = icmp ne i64 %t1393, 1
  br i1 %t1394, label %then392, label %else393
then392:
  ret i64 8
else393:
  %t1395 = ptrtoint ptr @.flo.110 to i64
  %t1396 = or i64 %t1395, 7
  ret i64 %t1396
else391:
  %t1397 = call i64 @rt_make_string(ptr @.str.lit.142, i64 27)
  %t1398 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1398)
  %t1399 = and i64 %t1398, -8
  %t1400 = inttoptr i64 %t1399 to ptr
  %t1401 = load i64, ptr %t1400
  %t1402 = inttoptr i64 %t1401 to ptr
  %t1403 = musttail call fastcc i64 %t1402(i64 %t1398, i64 2, i64 %t1397, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1403
}

define fastcc i64 @"scheme.base:code:inexact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1407 = icmp eq i64 %argc, 1
  br i1 %t1407, label %argok395, label %arityerr394
arityerr394:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.144)
  unreachable
argok395:
  %t1408 = call i64 @rt_exact_to_inexact(i64 %a0)
  ret i64 %t1408
}

define fastcc i64 @"scheme.base:code:exact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1412 = icmp eq i64 %argc, 1
  br i1 %t1412, label %argok397, label %arityerr396
arityerr396:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.146)
  unreachable
argok397:
  %t1413 = call i64 @rt_inexact_to_exact(i64 %a0)
  ret i64 %t1413
}

define fastcc i64 @"scheme.base:code:string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1417 = icmp sge i64 %argc, 0
  br i1 %t1417, label %argok399, label %arityerr398
arityerr398:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.148)
  unreachable
argok399:
  %t1418 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1418
  %t1419 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1419
  %t1420 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1420
  %t1421 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1421
  %t1422 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1422
  %t1423 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1423
  %t1424 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1424
  %t1425 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1425
  %t1426 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t1427 = call i64 @rt_list_to_string(i64 %t1426)
  ret i64 %t1427
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1428 = call i64 @rt_list_to_string(i64 2)
  ret i64 %t1428
}

define fastcc i64 @"scheme.base:code:%str-concat"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1432 = icmp eq i64 %argc, 1
  br i1 %t1432, label %argok401, label %arityerr400
arityerr400:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.150)
  unreachable
argok401:
  %t1433 = call i64 @rt_null_p(i64 %a0)
  %t1434 = icmp ne i64 %t1433, 1
  br i1 %t1434, label %then402, label %else403
then402:
  %t1435 = call i64 @rt_make_string(ptr @.str.lit.151, i64 0)
  ret i64 %t1435
else403:
  %t1436 = call i64 @rt_car(i64 %a0)
  %t1437 = call i64 @rt_cdr(i64 %a0)
  %t1438 = load i64, ptr @"scheme.base:%str-concat"
  call void @rt_check_callable(i64 %t1438)
  %t1439 = and i64 %t1438, -8
  %t1440 = inttoptr i64 %t1439 to ptr
  %t1441 = load i64, ptr %t1440
  %t1442 = inttoptr i64 %t1441 to ptr
  %t1443 = call fastcc i64%t1442(i64 %t1438, i64 1, i64 %t1437, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1444 = call i64 @rt_string_append(i64 %t1436, i64 %t1443)
  ret i64 %t1444
}

define fastcc i64 @"scheme.base:code:chr-cmp"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1448 = icmp eq i64 %argc, 4
  br i1 %t1448, label %argok405, label %arityerr404
arityerr404:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.153)
  unreachable
argok405:
  %t1449 = call i64 @rt_char_to_integer(i64 %a1)
  %t1450 = call i64 @rt_char_to_integer(i64 %a2)
  call void @rt_check_callable(i64 %a0)
  %t1451 = and i64 %a0, -8
  %t1452 = inttoptr i64 %t1451 to ptr
  %t1453 = load i64, ptr %t1452
  %t1454 = inttoptr i64 %t1453 to ptr
  %t1455 = call fastcc i64%t1454(i64 %a0, i64 2, i64 %t1449, i64 %t1450, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1456 = icmp ne i64 %t1455, 1
  br i1 %t1456, label %then406, label %else407
then406:
  %t1457 = call i64 @rt_null_p(i64 %a3)
  %t1458 = icmp ne i64 %t1457, 1
  br i1 %t1458, label %then408, label %else409
then408:
  ret i64 257
else409:
  %t1459 = call i64 @rt_car(i64 %a3)
  %t1460 = call i64 @rt_cdr(i64 %a3)
  %t1461 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1461)
  %t1462 = and i64 %t1461, -8
  %t1463 = inttoptr i64 %t1462 to ptr
  %t1464 = load i64, ptr %t1463
  %t1465 = inttoptr i64 %t1464 to ptr
  %t1466 = musttail call fastcc i64 %t1465(i64 %t1461, i64 4, i64 %a0, i64 %a2, i64 %t1459, i64 %t1460, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1466
else407:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_531"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1470 = icmp eq i64 %argc, 2
  br i1 %t1470, label %argok411, label %arityerr410
arityerr410:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok411:
  %t1471 = or i64 %a0, %a1
  %t1472 = and i64 %t1471, 7
  %t1473 = icmp eq i64 %t1472, 0
  br i1 %t1473, label %fixfast412, label %fixslow413
fixfast412:
  %t1474 = icmp eq i64 %a0, %a1
  %t1475 = select i1 %t1474, i64 257, i64 1
  br label %fixmerge414
fixslow413:
  %t1476 = call i64 @rt_num_eq(i64 %a0, i64 %a1)
  br label %fixmerge414
fixmerge414:
  %t1477 = phi i64 [ %t1475, %fixfast412 ], [ %t1476, %fixslow413 ]
  ret i64 %t1477
}

define fastcc i64 @"scheme.base:code:char=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1478 = icmp sge i64 %argc, 2
  br i1 %t1478, label %argok416, label %arityerr415
arityerr415:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.155)
  unreachable
argok416:
  %t1479 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1479
  %t1480 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1480
  %t1481 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1481
  %t1482 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1482
  %t1483 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1483
  %t1484 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1484
  %t1485 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1485
  %t1486 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1486
  %t1487 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t1488 = ptrtoint ptr @"clo.scheme.base:code_531" to i64
  %t1489 = or i64 %t1488, 4
  %t1490 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1490)
  %t1491 = and i64 %t1490, -8
  %t1492 = inttoptr i64 %t1491 to ptr
  %t1493 = load i64, ptr %t1492
  %t1494 = inttoptr i64 %t1493 to ptr
  %t1495 = musttail call fastcc i64 %t1494(i64 %t1490, i64 4, i64 %t1489, i64 %a0, i64 %a1, i64 %t1487, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1495
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1496 = ptrtoint ptr @"clo.scheme.base:code_531" to i64
  %t1497 = or i64 %t1496, 4
  %t1498 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1498)
  %t1499 = and i64 %t1498, -8
  %t1500 = inttoptr i64 %t1499 to ptr
  %t1501 = load i64, ptr %t1500
  %t1502 = inttoptr i64 %t1501 to ptr
  %t1503 = musttail call fastcc i64 %t1502(i64 %t1498, i64 4, i64 %t1497, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1503
}

define fastcc i64 @"scheme.base:code_541"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1507 = icmp eq i64 %argc, 2
  br i1 %t1507, label %argok418, label %arityerr417
arityerr417:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok418:
  %t1508 = or i64 %a0, %a1
  %t1509 = and i64 %t1508, 7
  %t1510 = icmp eq i64 %t1509, 0
  br i1 %t1510, label %fixfast419, label %fixslow420
fixfast419:
  %t1511 = icmp slt i64 %a0, %a1
  %t1512 = select i1 %t1511, i64 257, i64 1
  br label %fixmerge421
fixslow420:
  %t1513 = call i64 @rt_lt(i64 %a0, i64 %a1)
  br label %fixmerge421
fixmerge421:
  %t1514 = phi i64 [ %t1512, %fixfast419 ], [ %t1513, %fixslow420 ]
  ret i64 %t1514
}

define fastcc i64 @"scheme.base:code:char<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1515 = icmp sge i64 %argc, 2
  br i1 %t1515, label %argok423, label %arityerr422
arityerr422:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.157)
  unreachable
argok423:
  %t1516 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1516
  %t1517 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1517
  %t1518 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1518
  %t1519 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1519
  %t1520 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1520
  %t1521 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1521
  %t1522 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1522
  %t1523 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1523
  %t1524 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t1525 = ptrtoint ptr @"clo.scheme.base:code_541" to i64
  %t1526 = or i64 %t1525, 4
  %t1527 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1527)
  %t1528 = and i64 %t1527, -8
  %t1529 = inttoptr i64 %t1528 to ptr
  %t1530 = load i64, ptr %t1529
  %t1531 = inttoptr i64 %t1530 to ptr
  %t1532 = musttail call fastcc i64 %t1531(i64 %t1527, i64 4, i64 %t1526, i64 %a0, i64 %a1, i64 %t1524, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1532
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1533 = ptrtoint ptr @"clo.scheme.base:code_541" to i64
  %t1534 = or i64 %t1533, 4
  %t1535 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1535)
  %t1536 = and i64 %t1535, -8
  %t1537 = inttoptr i64 %t1536 to ptr
  %t1538 = load i64, ptr %t1537
  %t1539 = inttoptr i64 %t1538 to ptr
  %t1540 = musttail call fastcc i64 %t1539(i64 %t1535, i64 4, i64 %t1534, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1540
}

define fastcc i64 @"scheme.base:code_551"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1544 = icmp eq i64 %argc, 2
  br i1 %t1544, label %argok425, label %arityerr424
arityerr424:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok425:
  %t1545 = or i64 %a1, %a0
  %t1546 = and i64 %t1545, 7
  %t1547 = icmp eq i64 %t1546, 0
  br i1 %t1547, label %fixfast426, label %fixslow427
fixfast426:
  %t1548 = icmp slt i64 %a1, %a0
  %t1549 = select i1 %t1548, i64 257, i64 1
  br label %fixmerge428
fixslow427:
  %t1550 = call i64 @rt_lt(i64 %a1, i64 %a0)
  br label %fixmerge428
fixmerge428:
  %t1551 = phi i64 [ %t1549, %fixfast426 ], [ %t1550, %fixslow427 ]
  ret i64 %t1551
}

define fastcc i64 @"scheme.base:code:char>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1552 = icmp sge i64 %argc, 2
  br i1 %t1552, label %argok430, label %arityerr429
arityerr429:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.159)
  unreachable
argok430:
  %t1553 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1553
  %t1554 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1554
  %t1555 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1555
  %t1556 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1556
  %t1557 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1557
  %t1558 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1558
  %t1559 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1559
  %t1560 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1560
  %t1561 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t1562 = ptrtoint ptr @"clo.scheme.base:code_551" to i64
  %t1563 = or i64 %t1562, 4
  %t1564 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1564)
  %t1565 = and i64 %t1564, -8
  %t1566 = inttoptr i64 %t1565 to ptr
  %t1567 = load i64, ptr %t1566
  %t1568 = inttoptr i64 %t1567 to ptr
  %t1569 = musttail call fastcc i64 %t1568(i64 %t1564, i64 4, i64 %t1563, i64 %a0, i64 %a1, i64 %t1561, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1569
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1570 = ptrtoint ptr @"clo.scheme.base:code_551" to i64
  %t1571 = or i64 %t1570, 4
  %t1572 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1572)
  %t1573 = and i64 %t1572, -8
  %t1574 = inttoptr i64 %t1573 to ptr
  %t1575 = load i64, ptr %t1574
  %t1576 = inttoptr i64 %t1575 to ptr
  %t1577 = musttail call fastcc i64 %t1576(i64 %t1572, i64 4, i64 %t1571, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1577
}

define fastcc i64 @"scheme.base:code_561"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1581 = icmp eq i64 %argc, 2
  br i1 %t1581, label %argok432, label %arityerr431
arityerr431:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok432:
  %t1582 = or i64 %a0, %a1
  %t1583 = and i64 %t1582, 7
  %t1584 = icmp eq i64 %t1583, 0
  br i1 %t1584, label %fixfast433, label %fixslow434
fixfast433:
  %t1585 = icmp slt i64 %a0, %a1
  %t1586 = select i1 %t1585, i64 257, i64 1
  br label %fixmerge435
fixslow434:
  %t1587 = call i64 @rt_lt(i64 %a0, i64 %a1)
  br label %fixmerge435
fixmerge435:
  %t1588 = phi i64 [ %t1586, %fixfast433 ], [ %t1587, %fixslow434 ]
  %t1589 = icmp ne i64 %t1588, 1
  br i1 %t1589, label %then436, label %else437
then436:
  ret i64 257
else437:
  %t1590 = or i64 %a0, %a1
  %t1591 = and i64 %t1590, 7
  %t1592 = icmp eq i64 %t1591, 0
  br i1 %t1592, label %fixfast438, label %fixslow439
fixfast438:
  %t1593 = icmp eq i64 %a0, %a1
  %t1594 = select i1 %t1593, i64 257, i64 1
  br label %fixmerge440
fixslow439:
  %t1595 = call i64 @rt_num_eq(i64 %a0, i64 %a1)
  br label %fixmerge440
fixmerge440:
  %t1596 = phi i64 [ %t1594, %fixfast438 ], [ %t1595, %fixslow439 ]
  ret i64 %t1596
}

define fastcc i64 @"scheme.base:code:char<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1597 = icmp sge i64 %argc, 2
  br i1 %t1597, label %argok442, label %arityerr441
arityerr441:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.161)
  unreachable
argok442:
  %t1598 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1598
  %t1599 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1599
  %t1600 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1600
  %t1601 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1601
  %t1602 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1602
  %t1603 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1603
  %t1604 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1604
  %t1605 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1605
  %t1606 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t1607 = ptrtoint ptr @"clo.scheme.base:code_561" to i64
  %t1608 = or i64 %t1607, 4
  %t1609 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1609)
  %t1610 = and i64 %t1609, -8
  %t1611 = inttoptr i64 %t1610 to ptr
  %t1612 = load i64, ptr %t1611
  %t1613 = inttoptr i64 %t1612 to ptr
  %t1614 = musttail call fastcc i64 %t1613(i64 %t1609, i64 4, i64 %t1608, i64 %a0, i64 %a1, i64 %t1606, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1614
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1615 = ptrtoint ptr @"clo.scheme.base:code_561" to i64
  %t1616 = or i64 %t1615, 4
  %t1617 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1617)
  %t1618 = and i64 %t1617, -8
  %t1619 = inttoptr i64 %t1618 to ptr
  %t1620 = load i64, ptr %t1619
  %t1621 = inttoptr i64 %t1620 to ptr
  %t1622 = musttail call fastcc i64 %t1621(i64 %t1617, i64 4, i64 %t1616, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1622
}

define fastcc i64 @"scheme.base:code_571"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1626 = icmp eq i64 %argc, 2
  br i1 %t1626, label %argok444, label %arityerr443
arityerr443:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok444:
  %t1627 = or i64 %a1, %a0
  %t1628 = and i64 %t1627, 7
  %t1629 = icmp eq i64 %t1628, 0
  br i1 %t1629, label %fixfast445, label %fixslow446
fixfast445:
  %t1630 = icmp slt i64 %a1, %a0
  %t1631 = select i1 %t1630, i64 257, i64 1
  br label %fixmerge447
fixslow446:
  %t1632 = call i64 @rt_lt(i64 %a1, i64 %a0)
  br label %fixmerge447
fixmerge447:
  %t1633 = phi i64 [ %t1631, %fixfast445 ], [ %t1632, %fixslow446 ]
  %t1634 = icmp ne i64 %t1633, 1
  br i1 %t1634, label %then448, label %else449
then448:
  ret i64 257
else449:
  %t1635 = or i64 %a0, %a1
  %t1636 = and i64 %t1635, 7
  %t1637 = icmp eq i64 %t1636, 0
  br i1 %t1637, label %fixfast450, label %fixslow451
fixfast450:
  %t1638 = icmp eq i64 %a0, %a1
  %t1639 = select i1 %t1638, i64 257, i64 1
  br label %fixmerge452
fixslow451:
  %t1640 = call i64 @rt_num_eq(i64 %a0, i64 %a1)
  br label %fixmerge452
fixmerge452:
  %t1641 = phi i64 [ %t1639, %fixfast450 ], [ %t1640, %fixslow451 ]
  ret i64 %t1641
}

define fastcc i64 @"scheme.base:code:char>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1642 = icmp sge i64 %argc, 2
  br i1 %t1642, label %argok454, label %arityerr453
arityerr453:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.163)
  unreachable
argok454:
  %t1643 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1643
  %t1644 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1644
  %t1645 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1645
  %t1646 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1646
  %t1647 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1647
  %t1648 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1648
  %t1649 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1649
  %t1650 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1650
  %t1651 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t1652 = ptrtoint ptr @"clo.scheme.base:code_571" to i64
  %t1653 = or i64 %t1652, 4
  %t1654 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1654)
  %t1655 = and i64 %t1654, -8
  %t1656 = inttoptr i64 %t1655 to ptr
  %t1657 = load i64, ptr %t1656
  %t1658 = inttoptr i64 %t1657 to ptr
  %t1659 = musttail call fastcc i64 %t1658(i64 %t1654, i64 4, i64 %t1653, i64 %a0, i64 %a1, i64 %t1651, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1659
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1660 = ptrtoint ptr @"clo.scheme.base:code_571" to i64
  %t1661 = or i64 %t1660, 4
  %t1662 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1662)
  %t1663 = and i64 %t1662, -8
  %t1664 = inttoptr i64 %t1663 to ptr
  %t1665 = load i64, ptr %t1664
  %t1666 = inttoptr i64 %t1665 to ptr
  %t1667 = musttail call fastcc i64 %t1666(i64 %t1662, i64 4, i64 %t1661, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1667
}

define fastcc i64 @"scheme.base:code_584"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1671 = icmp eq i64 %argc, 2
  br i1 %t1671, label %argok456, label %arityerr455
arityerr455:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.165)
  unreachable
argok456:
  %t1672 = and i64 %self, -8
  %t1673 = inttoptr i64 %t1672 to ptr
  %t1674 = getelementptr i64, ptr %t1673, i64 1
  %t1675 = load i64, ptr %t1674
  %t1676 = or i64 %a0, %t1675
  %t1677 = and i64 %t1676, 7
  %t1678 = icmp eq i64 %t1677, 0
  br i1 %t1678, label %fixfast457, label %fixslow458
fixfast457:
  %t1679 = icmp slt i64 %a0, %t1675
  %t1680 = select i1 %t1679, i64 257, i64 1
  br label %fixmerge459
fixslow458:
  %t1681 = call i64 @rt_lt(i64 %a0, i64 %t1675)
  br label %fixmerge459
fixmerge459:
  %t1682 = phi i64 [ %t1680, %fixfast457 ], [ %t1681, %fixslow458 ]
  %t1683 = icmp ne i64 %t1682, 1
  br i1 %t1683, label %then460, label %else461
then460:
  ret i64 %a1
else461:
  %t1684 = or i64 %a0, 8
  %t1685 = and i64 %t1684, 7
  %t1686 = icmp eq i64 %t1685, 0
  br i1 %t1686, label %fixfast462, label %fixslow463
fixfast462:
  %t1687 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t1688 = extractvalue {i64, i1} %t1687, 0
  %t1689 = extractvalue {i64, i1} %t1687, 1
  br i1 %t1689, label %fixslow463, label %fixmerge464
fixslow463:
  %t1690 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge464
fixmerge464:
  %t1691 = phi i64 [ %t1688, %fixfast462 ], [ %t1690, %fixslow463 ]
  %t1692 = and i64 %self, -8
  %t1693 = inttoptr i64 %t1692 to ptr
  %t1694 = getelementptr i64, ptr %t1693, i64 3
  %t1695 = load i64, ptr %t1694
  %t1696 = call i64 @rt_string_ref(i64 %t1695, i64 %a0)
  %t1697 = call i64 @rt_cons(i64 %t1696, i64 %a1)
  %t1698 = musttail call fastcc i64 @"scheme.base:code_584"(i64 %self, i64 2, i64 %t1691, i64 %t1697, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1698
}

define fastcc i64 @"scheme.base:code:string->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1699 = icmp sge i64 %argc, 1
  br i1 %t1699, label %argok466, label %arityerr465
arityerr465:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.167)
  unreachable
argok466:
  %t1700 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1700
  %t1701 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1701
  %t1702 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1702
  %t1703 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1703
  %t1704 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1704
  %t1705 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1705
  %t1706 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1706
  %t1707 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1707
  %t1708 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t1709 = call i64 @rt_string_length(i64 %a0)
  %t1710 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t1710)
  %t1711 = and i64 %t1710, -8
  %t1712 = inttoptr i64 %t1711 to ptr
  %t1713 = load i64, ptr %t1712
  %t1714 = inttoptr i64 %t1713 to ptr
  %t1715 = call fastcc i64%t1714(i64 %t1710, i64 1, i64 %t1708, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1716 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t1716)
  %t1717 = and i64 %t1716, -8
  %t1718 = inttoptr i64 %t1717 to ptr
  %t1719 = load i64, ptr %t1718
  %t1720 = inttoptr i64 %t1719 to ptr
  %t1721 = call fastcc i64%t1720(i64 %t1716, i64 2, i64 %t1708, i64 %t1709, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1722 = load i64, ptr @.sym.slot.169
  %t1723 = icmp eq i64 %t1722, 0
  br i1 %t1723, label %intern467, label %interned468
intern467:
  %t1724 = call i64 @rt_intern(ptr @.str.sym.168)
  store i64 %t1724, ptr @.sym.slot.169
  br label %interned468
interned468:
  %t1725 = phi i64 [ %t1722, %argok466 ], [ %t1724, %intern467 ]
  %t1726 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t1726)
  %t1727 = and i64 %t1726, -8
  %t1728 = inttoptr i64 %t1727 to ptr
  %t1729 = load i64, ptr %t1728
  %t1730 = inttoptr i64 %t1729 to ptr
  %t1731 = call fastcc i64%t1730(i64 %t1726, i64 4, i64 %t1725, i64 %t1715, i64 %t1721, i64 %t1709, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1732 = call ptr @rt_alloc_words(i64 4)
  %t1733 = ptrtoint ptr %t1732 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_584" to i64), ptr %t1732
  %t1734 = or i64 %t1733, 4
  %t1735 = getelementptr i64, ptr %t1732, i64 1
  store i64 %t1715, ptr %t1735
  %t1736 = getelementptr i64, ptr %t1732, i64 2
  store i64 %t1734, ptr %t1736
  %t1737 = getelementptr i64, ptr %t1732, i64 3
  store i64 %a0, ptr %t1737
  %t1738 = or i64 %t1721, 8
  %t1739 = and i64 %t1738, 7
  %t1740 = icmp eq i64 %t1739, 0
  br i1 %t1740, label %fixfast469, label %fixslow470
fixfast469:
  %t1741 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1721, i64 8)
  %t1742 = extractvalue {i64, i1} %t1741, 0
  %t1743 = extractvalue {i64, i1} %t1741, 1
  br i1 %t1743, label %fixslow470, label %fixmerge471
fixslow470:
  %t1744 = call i64 @rt_sub(i64 %t1721, i64 8)
  br label %fixmerge471
fixmerge471:
  %t1745 = phi i64 [ %t1742, %fixfast469 ], [ %t1744, %fixslow470 ]
  %t1746 = musttail call fastcc i64 @"scheme.base:code_584"(i64 %t1734, i64 2, i64 %t1745, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1746
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1747 = call i64 @rt_string_length(i64 %a0)
  %t1748 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t1748)
  %t1749 = and i64 %t1748, -8
  %t1750 = inttoptr i64 %t1749 to ptr
  %t1751 = load i64, ptr %t1750
  %t1752 = inttoptr i64 %t1751 to ptr
  %t1753 = call fastcc i64%t1752(i64 %t1748, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1754 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t1754)
  %t1755 = and i64 %t1754, -8
  %t1756 = inttoptr i64 %t1755 to ptr
  %t1757 = load i64, ptr %t1756
  %t1758 = inttoptr i64 %t1757 to ptr
  %t1759 = call fastcc i64%t1758(i64 %t1754, i64 2, i64 2, i64 %t1747, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1760 = load i64, ptr @.sym.slot.169
  %t1761 = icmp eq i64 %t1760, 0
  br i1 %t1761, label %intern472, label %interned473
intern472:
  %t1762 = call i64 @rt_intern(ptr @.str.sym.168)
  store i64 %t1762, ptr @.sym.slot.169
  br label %interned473
interned473:
  %t1763 = phi i64 [ %t1760, %entry ], [ %t1762, %intern472 ]
  %t1764 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t1764)
  %t1765 = and i64 %t1764, -8
  %t1766 = inttoptr i64 %t1765 to ptr
  %t1767 = load i64, ptr %t1766
  %t1768 = inttoptr i64 %t1767 to ptr
  %t1769 = call fastcc i64%t1768(i64 %t1764, i64 4, i64 %t1763, i64 %t1753, i64 %t1759, i64 %t1747, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1770 = call ptr @rt_alloc_words(i64 4)
  %t1771 = ptrtoint ptr %t1770 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_584" to i64), ptr %t1770
  %t1772 = or i64 %t1771, 4
  %t1773 = getelementptr i64, ptr %t1770, i64 1
  store i64 %t1753, ptr %t1773
  %t1774 = getelementptr i64, ptr %t1770, i64 2
  store i64 %t1772, ptr %t1774
  %t1775 = getelementptr i64, ptr %t1770, i64 3
  store i64 %a0, ptr %t1775
  %t1776 = or i64 %t1759, 8
  %t1777 = and i64 %t1776, 7
  %t1778 = icmp eq i64 %t1777, 0
  br i1 %t1778, label %fixfast474, label %fixslow475
fixfast474:
  %t1779 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1759, i64 8)
  %t1780 = extractvalue {i64, i1} %t1779, 0
  %t1781 = extractvalue {i64, i1} %t1779, 1
  br i1 %t1781, label %fixslow475, label %fixmerge476
fixslow475:
  %t1782 = call i64 @rt_sub(i64 %t1759, i64 8)
  br label %fixmerge476
fixmerge476:
  %t1783 = phi i64 [ %t1780, %fixfast474 ], [ %t1782, %fixslow475 ]
  %t1784 = musttail call fastcc i64 @"scheme.base:code_584"(i64 %t1772, i64 2, i64 %t1783, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1784
}

define fastcc i64 @"scheme.base:code:ns-digits"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1788 = icmp eq i64 %argc, 2
  br i1 %t1788, label %argok478, label %arityerr477
arityerr477:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.171)
  unreachable
argok478:
  %t1789 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t1789)
  %t1790 = and i64 %t1789, -8
  %t1791 = inttoptr i64 %t1790 to ptr
  %t1792 = load i64, ptr %t1791
  %t1793 = inttoptr i64 %t1792 to ptr
  %t1794 = musttail call fastcc i64 %t1793(i64 %t1789, i64 3, i64 %a0, i64 80, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1794
}

define fastcc i64 @"scheme.base:code:%ns-digit-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1798 = icmp eq i64 %argc, 1
  br i1 %t1798, label %argok480, label %arityerr479
arityerr479:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.173)
  unreachable
argok480:
  %t1799 = or i64 %a0, 80
  %t1800 = and i64 %t1799, 7
  %t1801 = icmp eq i64 %t1800, 0
  br i1 %t1801, label %fixfast481, label %fixslow482
fixfast481:
  %t1802 = icmp slt i64 %a0, 80
  %t1803 = select i1 %t1802, i64 257, i64 1
  br label %fixmerge483
fixslow482:
  %t1804 = call i64 @rt_lt(i64 %a0, i64 80)
  br label %fixmerge483
fixmerge483:
  %t1805 = phi i64 [ %t1803, %fixfast481 ], [ %t1804, %fixslow482 ]
  %t1806 = icmp ne i64 %t1805, 1
  br i1 %t1806, label %then484, label %else485
then484:
  %t1807 = or i64 384, %a0
  %t1808 = and i64 %t1807, 7
  %t1809 = icmp eq i64 %t1808, 0
  br i1 %t1809, label %fixfast486, label %fixslow487
fixfast486:
  %t1810 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 384, i64 %a0)
  %t1811 = extractvalue {i64, i1} %t1810, 0
  %t1812 = extractvalue {i64, i1} %t1810, 1
  br i1 %t1812, label %fixslow487, label %fixmerge488
fixslow487:
  %t1813 = call i64 @rt_add(i64 384, i64 %a0)
  br label %fixmerge488
fixmerge488:
  %t1814 = phi i64 [ %t1811, %fixfast486 ], [ %t1813, %fixslow487 ]
  %t1815 = call i64 @rt_integer_to_char(i64 %t1814)
  ret i64 %t1815
else485:
  %t1816 = or i64 696, %a0
  %t1817 = and i64 %t1816, 7
  %t1818 = icmp eq i64 %t1817, 0
  br i1 %t1818, label %fixfast489, label %fixslow490
fixfast489:
  %t1819 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 696, i64 %a0)
  %t1820 = extractvalue {i64, i1} %t1819, 0
  %t1821 = extractvalue {i64, i1} %t1819, 1
  br i1 %t1821, label %fixslow490, label %fixmerge491
fixslow490:
  %t1822 = call i64 @rt_add(i64 696, i64 %a0)
  br label %fixmerge491
fixmerge491:
  %t1823 = phi i64 [ %t1820, %fixfast489 ], [ %t1822, %fixslow490 ]
  %t1824 = call i64 @rt_integer_to_char(i64 %t1823)
  ret i64 %t1824
}

define fastcc i64 @"scheme.base:code:ns-digits-radix"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1828 = icmp eq i64 %argc, 3
  br i1 %t1828, label %argok493, label %arityerr492
arityerr492:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.175)
  unreachable
argok493:
  %t1829 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  %t1830 = or i64 0, %t1829
  %t1831 = and i64 %t1830, 7
  %t1832 = icmp eq i64 %t1831, 0
  br i1 %t1832, label %fixfast494, label %fixslow495
fixfast494:
  %t1833 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %t1829)
  %t1834 = extractvalue {i64, i1} %t1833, 0
  %t1835 = extractvalue {i64, i1} %t1833, 1
  br i1 %t1835, label %fixslow495, label %fixmerge496
fixslow495:
  %t1836 = call i64 @rt_sub(i64 0, i64 %t1829)
  br label %fixmerge496
fixmerge496:
  %t1837 = phi i64 [ %t1834, %fixfast494 ], [ %t1836, %fixslow495 ]
  %t1838 = load i64, ptr @"scheme.base:%ns-digit-char"
  call void @rt_check_callable(i64 %t1838)
  %t1839 = and i64 %t1838, -8
  %t1840 = inttoptr i64 %t1839 to ptr
  %t1841 = load i64, ptr %t1840
  %t1842 = inttoptr i64 %t1841 to ptr
  %t1843 = call fastcc i64%t1842(i64 %t1838, i64 1, i64 %t1837, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1844 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  %t1845 = or i64 %t1844, 0
  %t1846 = and i64 %t1845, 7
  %t1847 = icmp eq i64 %t1846, 0
  br i1 %t1847, label %fixfast497, label %fixslow498
fixfast497:
  %t1848 = icmp eq i64 %t1844, 0
  %t1849 = select i1 %t1848, i64 257, i64 1
  br label %fixmerge499
fixslow498:
  %t1850 = call i64 @rt_num_eq(i64 %t1844, i64 0)
  br label %fixmerge499
fixmerge499:
  %t1851 = phi i64 [ %t1849, %fixfast497 ], [ %t1850, %fixslow498 ]
  %t1852 = icmp ne i64 %t1851, 1
  br i1 %t1852, label %then500, label %else501
then500:
  %t1853 = call i64 @rt_cons(i64 %t1843, i64 %a2)
  ret i64 %t1853
else501:
  %t1854 = call i64 @rt_cons(i64 %t1843, i64 %a2)
  %t1855 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t1855)
  %t1856 = and i64 %t1855, -8
  %t1857 = inttoptr i64 %t1856 to ptr
  %t1858 = load i64, ptr %t1857
  %t1859 = inttoptr i64 %t1858 to ptr
  %t1860 = musttail call fastcc i64 %t1859(i64 %t1855, i64 3, i64 %t1844, i64 %a1, i64 %t1854, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1860
}

define fastcc i64 @"scheme.base:code:%radix-ok?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1864 = icmp eq i64 %argc, 1
  br i1 %t1864, label %argok503, label %arityerr502
arityerr502:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.177)
  unreachable
argok503:
  %t1865 = or i64 %a0, 80
  %t1866 = and i64 %t1865, 7
  %t1867 = icmp eq i64 %t1866, 0
  br i1 %t1867, label %fixfast504, label %fixslow505
fixfast504:
  %t1868 = icmp eq i64 %a0, 80
  %t1869 = select i1 %t1868, i64 257, i64 1
  br label %fixmerge506
fixslow505:
  %t1870 = call i64 @rt_num_eq(i64 %a0, i64 80)
  br label %fixmerge506
fixmerge506:
  %t1871 = phi i64 [ %t1869, %fixfast504 ], [ %t1870, %fixslow505 ]
  %t1872 = icmp ne i64 %t1871, 1
  br i1 %t1872, label %then507, label %else508
then507:
  ret i64 257
else508:
  %t1873 = or i64 %a0, 128
  %t1874 = and i64 %t1873, 7
  %t1875 = icmp eq i64 %t1874, 0
  br i1 %t1875, label %fixfast509, label %fixslow510
fixfast509:
  %t1876 = icmp eq i64 %a0, 128
  %t1877 = select i1 %t1876, i64 257, i64 1
  br label %fixmerge511
fixslow510:
  %t1878 = call i64 @rt_num_eq(i64 %a0, i64 128)
  br label %fixmerge511
fixmerge511:
  %t1879 = phi i64 [ %t1877, %fixfast509 ], [ %t1878, %fixslow510 ]
  %t1880 = icmp ne i64 %t1879, 1
  br i1 %t1880, label %then512, label %else513
then512:
  ret i64 257
else513:
  %t1881 = or i64 %a0, 64
  %t1882 = and i64 %t1881, 7
  %t1883 = icmp eq i64 %t1882, 0
  br i1 %t1883, label %fixfast514, label %fixslow515
fixfast514:
  %t1884 = icmp eq i64 %a0, 64
  %t1885 = select i1 %t1884, i64 257, i64 1
  br label %fixmerge516
fixslow515:
  %t1886 = call i64 @rt_num_eq(i64 %a0, i64 64)
  br label %fixmerge516
fixmerge516:
  %t1887 = phi i64 [ %t1885, %fixfast514 ], [ %t1886, %fixslow515 ]
  %t1888 = icmp ne i64 %t1887, 1
  br i1 %t1888, label %then517, label %else518
then517:
  ret i64 257
else518:
  %t1889 = or i64 %a0, 16
  %t1890 = and i64 %t1889, 7
  %t1891 = icmp eq i64 %t1890, 0
  br i1 %t1891, label %fixfast519, label %fixslow520
fixfast519:
  %t1892 = icmp eq i64 %a0, 16
  %t1893 = select i1 %t1892, i64 257, i64 1
  br label %fixmerge521
fixslow520:
  %t1894 = call i64 @rt_num_eq(i64 %a0, i64 16)
  br label %fixmerge521
fixmerge521:
  %t1895 = phi i64 [ %t1893, %fixfast519 ], [ %t1894, %fixslow520 ]
  ret i64 %t1895
}

define fastcc i64 @"scheme.base:code:number->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1899 = icmp sge i64 %argc, 1
  br i1 %t1899, label %argok523, label %arityerr522
arityerr522:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.179)
  unreachable
argok523:
  %t1900 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1900
  %t1901 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1901
  %t1902 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1902
  %t1903 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1903
  %t1904 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1904
  %t1905 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1905
  %t1906 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1906
  %t1907 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1907
  %t1908 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t1909 = call i64 @rt_null_p(i64 %t1908)
  %t1910 = icmp ne i64 %t1909, 1
  br i1 %t1910, label %then524, label %else525
then524:
  br label %merge526
else525:
  %t1911 = call i64 @rt_car(i64 %t1908)
  br label %merge526
merge526:
  %t1912 = phi i64 [ 80, %then524 ], [ %t1911, %else525 ]
  %t1913 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t1913)
  %t1914 = and i64 %t1913, -8
  %t1915 = inttoptr i64 %t1914 to ptr
  %t1916 = load i64, ptr %t1915
  %t1917 = inttoptr i64 %t1916 to ptr
  %t1918 = call fastcc i64%t1917(i64 %t1913, i64 1, i64 %t1912, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1919 = icmp ne i64 %t1918, 1
  br i1 %t1919, label %then527, label %else528
then527:
  %t1920 = call i64 @rt_exact_p(i64 %a0)
  %t1921 = icmp ne i64 %t1920, 1
  br i1 %t1921, label %then529, label %else530
then529:
  %t1922 = or i64 %a0, 0
  %t1923 = and i64 %t1922, 7
  %t1924 = icmp eq i64 %t1923, 0
  br i1 %t1924, label %fixfast531, label %fixslow532
fixfast531:
  %t1925 = icmp eq i64 %a0, 0
  %t1926 = select i1 %t1925, i64 257, i64 1
  br label %fixmerge533
fixslow532:
  %t1927 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge533
fixmerge533:
  %t1928 = phi i64 [ %t1926, %fixfast531 ], [ %t1927, %fixslow532 ]
  %t1929 = icmp ne i64 %t1928, 1
  br i1 %t1929, label %then534, label %else535
then534:
  %t1930 = call i64 @rt_make_string(ptr @.str.lit.180, i64 1)
  ret i64 %t1930
else535:
  %t1931 = or i64 %a0, 0
  %t1932 = and i64 %t1931, 7
  %t1933 = icmp eq i64 %t1932, 0
  br i1 %t1933, label %fixfast536, label %fixslow537
fixfast536:
  %t1934 = icmp slt i64 %a0, 0
  %t1935 = select i1 %t1934, i64 257, i64 1
  br label %fixmerge538
fixslow537:
  %t1936 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge538
fixmerge538:
  %t1937 = phi i64 [ %t1935, %fixfast536 ], [ %t1936, %fixslow537 ]
  %t1938 = icmp ne i64 %t1937, 1
  br i1 %t1938, label %then539, label %else540
then539:
  %t1939 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t1939)
  %t1940 = and i64 %t1939, -8
  %t1941 = inttoptr i64 %t1940 to ptr
  %t1942 = load i64, ptr %t1941
  %t1943 = inttoptr i64 %t1942 to ptr
  %t1944 = call fastcc i64%t1943(i64 %t1939, i64 3, i64 %a0, i64 %t1912, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1945 = call i64 @rt_cons(i64 11529, i64 %t1944)
  %t1946 = call i64 @rt_list_to_string(i64 %t1945)
  ret i64 %t1946
else540:
  %t1947 = or i64 0, %a0
  %t1948 = and i64 %t1947, 7
  %t1949 = icmp eq i64 %t1948, 0
  br i1 %t1949, label %fixfast541, label %fixslow542
fixfast541:
  %t1950 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t1951 = extractvalue {i64, i1} %t1950, 0
  %t1952 = extractvalue {i64, i1} %t1950, 1
  br i1 %t1952, label %fixslow542, label %fixmerge543
fixslow542:
  %t1953 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge543
fixmerge543:
  %t1954 = phi i64 [ %t1951, %fixfast541 ], [ %t1953, %fixslow542 ]
  %t1955 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t1955)
  %t1956 = and i64 %t1955, -8
  %t1957 = inttoptr i64 %t1956 to ptr
  %t1958 = load i64, ptr %t1957
  %t1959 = inttoptr i64 %t1958 to ptr
  %t1960 = call fastcc i64%t1959(i64 %t1955, i64 3, i64 %t1954, i64 %t1912, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1961 = call i64 @rt_list_to_string(i64 %t1960)
  ret i64 %t1961
else530:
  %t1962 = or i64 %t1912, 80
  %t1963 = and i64 %t1962, 7
  %t1964 = icmp eq i64 %t1963, 0
  br i1 %t1964, label %fixfast544, label %fixslow545
fixfast544:
  %t1965 = icmp eq i64 %t1912, 80
  %t1966 = select i1 %t1965, i64 257, i64 1
  br label %fixmerge546
fixslow545:
  %t1967 = call i64 @rt_num_eq(i64 %t1912, i64 80)
  br label %fixmerge546
fixmerge546:
  %t1968 = phi i64 [ %t1966, %fixfast544 ], [ %t1967, %fixslow545 ]
  %t1969 = icmp ne i64 %t1968, 1
  br i1 %t1969, label %then547, label %else548
then547:
  %t1970 = call i64 @rt_flonum_to_string(i64 %a0)
  ret i64 %t1970
else548:
  %t1971 = call i64 @rt_make_string(ptr @.str.lit.181, i64 54)
  %t1972 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1972)
  %t1973 = and i64 %t1972, -8
  %t1974 = inttoptr i64 %t1973 to ptr
  %t1975 = load i64, ptr %t1974
  %t1976 = inttoptr i64 %t1975 to ptr
  %t1977 = musttail call fastcc i64 %t1976(i64 %t1972, i64 2, i64 %t1971, i64 %t1912, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1977
else528:
  %t1978 = call i64 @rt_make_string(ptr @.str.lit.182, i64 33)
  %t1979 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1979)
  %t1980 = and i64 %t1979, -8
  %t1981 = inttoptr i64 %t1980 to ptr
  %t1982 = load i64, ptr %t1981
  %t1983 = inttoptr i64 %t1982 to ptr
  %t1984 = musttail call fastcc i64 %t1983(i64 %t1979, i64 2, i64 %t1978, i64 %t1912, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1984
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cnumber->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1985 = call i64 @rt_null_p(i64 2)
  %t1986 = icmp ne i64 %t1985, 1
  br i1 %t1986, label %then549, label %else550
then549:
  br label %merge551
else550:
  %t1987 = call i64 @rt_car(i64 2)
  br label %merge551
merge551:
  %t1988 = phi i64 [ 80, %then549 ], [ %t1987, %else550 ]
  %t1989 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t1989)
  %t1990 = and i64 %t1989, -8
  %t1991 = inttoptr i64 %t1990 to ptr
  %t1992 = load i64, ptr %t1991
  %t1993 = inttoptr i64 %t1992 to ptr
  %t1994 = call fastcc i64%t1993(i64 %t1989, i64 1, i64 %t1988, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1995 = icmp ne i64 %t1994, 1
  br i1 %t1995, label %then552, label %else553
then552:
  %t1996 = call i64 @rt_exact_p(i64 %a0)
  %t1997 = icmp ne i64 %t1996, 1
  br i1 %t1997, label %then554, label %else555
then554:
  %t1998 = or i64 %a0, 0
  %t1999 = and i64 %t1998, 7
  %t2000 = icmp eq i64 %t1999, 0
  br i1 %t2000, label %fixfast556, label %fixslow557
fixfast556:
  %t2001 = icmp eq i64 %a0, 0
  %t2002 = select i1 %t2001, i64 257, i64 1
  br label %fixmerge558
fixslow557:
  %t2003 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge558
fixmerge558:
  %t2004 = phi i64 [ %t2002, %fixfast556 ], [ %t2003, %fixslow557 ]
  %t2005 = icmp ne i64 %t2004, 1
  br i1 %t2005, label %then559, label %else560
then559:
  %t2006 = call i64 @rt_make_string(ptr @.str.lit.183, i64 1)
  ret i64 %t2006
else560:
  %t2007 = or i64 %a0, 0
  %t2008 = and i64 %t2007, 7
  %t2009 = icmp eq i64 %t2008, 0
  br i1 %t2009, label %fixfast561, label %fixslow562
fixfast561:
  %t2010 = icmp slt i64 %a0, 0
  %t2011 = select i1 %t2010, i64 257, i64 1
  br label %fixmerge563
fixslow562:
  %t2012 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge563
fixmerge563:
  %t2013 = phi i64 [ %t2011, %fixfast561 ], [ %t2012, %fixslow562 ]
  %t2014 = icmp ne i64 %t2013, 1
  br i1 %t2014, label %then564, label %else565
then564:
  %t2015 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2015)
  %t2016 = and i64 %t2015, -8
  %t2017 = inttoptr i64 %t2016 to ptr
  %t2018 = load i64, ptr %t2017
  %t2019 = inttoptr i64 %t2018 to ptr
  %t2020 = call fastcc i64%t2019(i64 %t2015, i64 3, i64 %a0, i64 %t1988, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2021 = call i64 @rt_cons(i64 11529, i64 %t2020)
  %t2022 = call i64 @rt_list_to_string(i64 %t2021)
  ret i64 %t2022
else565:
  %t2023 = or i64 0, %a0
  %t2024 = and i64 %t2023, 7
  %t2025 = icmp eq i64 %t2024, 0
  br i1 %t2025, label %fixfast566, label %fixslow567
fixfast566:
  %t2026 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t2027 = extractvalue {i64, i1} %t2026, 0
  %t2028 = extractvalue {i64, i1} %t2026, 1
  br i1 %t2028, label %fixslow567, label %fixmerge568
fixslow567:
  %t2029 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge568
fixmerge568:
  %t2030 = phi i64 [ %t2027, %fixfast566 ], [ %t2029, %fixslow567 ]
  %t2031 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2031)
  %t2032 = and i64 %t2031, -8
  %t2033 = inttoptr i64 %t2032 to ptr
  %t2034 = load i64, ptr %t2033
  %t2035 = inttoptr i64 %t2034 to ptr
  %t2036 = call fastcc i64%t2035(i64 %t2031, i64 3, i64 %t2030, i64 %t1988, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2037 = call i64 @rt_list_to_string(i64 %t2036)
  ret i64 %t2037
else555:
  %t2038 = or i64 %t1988, 80
  %t2039 = and i64 %t2038, 7
  %t2040 = icmp eq i64 %t2039, 0
  br i1 %t2040, label %fixfast569, label %fixslow570
fixfast569:
  %t2041 = icmp eq i64 %t1988, 80
  %t2042 = select i1 %t2041, i64 257, i64 1
  br label %fixmerge571
fixslow570:
  %t2043 = call i64 @rt_num_eq(i64 %t1988, i64 80)
  br label %fixmerge571
fixmerge571:
  %t2044 = phi i64 [ %t2042, %fixfast569 ], [ %t2043, %fixslow570 ]
  %t2045 = icmp ne i64 %t2044, 1
  br i1 %t2045, label %then572, label %else573
then572:
  %t2046 = call i64 @rt_flonum_to_string(i64 %a0)
  ret i64 %t2046
else573:
  %t2047 = call i64 @rt_make_string(ptr @.str.lit.184, i64 54)
  %t2048 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2048)
  %t2049 = and i64 %t2048, -8
  %t2050 = inttoptr i64 %t2049 to ptr
  %t2051 = load i64, ptr %t2050
  %t2052 = inttoptr i64 %t2051 to ptr
  %t2053 = musttail call fastcc i64 %t2052(i64 %t2048, i64 2, i64 %t2047, i64 %t1988, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2053
else553:
  %t2054 = call i64 @rt_make_string(ptr @.str.lit.185, i64 33)
  %t2055 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2055)
  %t2056 = and i64 %t2055, -8
  %t2057 = inttoptr i64 %t2056 to ptr
  %t2058 = load i64, ptr %t2057
  %t2059 = inttoptr i64 %t2058 to ptr
  %t2060 = musttail call fastcc i64 %t2059(i64 %t2055, i64 2, i64 %t2054, i64 %t1988, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2060
}

define fastcc i64 @"scheme.base:code:string->number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2064 = icmp sge i64 %argc, 1
  br i1 %t2064, label %argok575, label %arityerr574
arityerr574:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.187)
  unreachable
argok575:
  %t2065 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2065
  %t2066 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2066
  %t2067 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2067
  %t2068 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2068
  %t2069 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2069
  %t2070 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2070
  %t2071 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2071
  %t2072 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2072
  %t2073 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t2074 = call i64 @rt_null_p(i64 %t2073)
  %t2075 = icmp ne i64 %t2074, 1
  br i1 %t2075, label %then576, label %else577
then576:
  br label %merge578
else577:
  %t2076 = call i64 @rt_car(i64 %t2073)
  br label %merge578
merge578:
  %t2077 = phi i64 [ 80, %then576 ], [ %t2076, %else577 ]
  %t2078 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2078)
  %t2079 = and i64 %t2078, -8
  %t2080 = inttoptr i64 %t2079 to ptr
  %t2081 = load i64, ptr %t2080
  %t2082 = inttoptr i64 %t2081 to ptr
  %t2083 = call fastcc i64%t2082(i64 %t2078, i64 1, i64 %t2077, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2084 = icmp ne i64 %t2083, 1
  br i1 %t2084, label %then579, label %else580
then579:
  %t2085 = load i64, ptr @"emit.internal:rd-number"
  %t2086 = call fastcc i64 @"emit.internal:code:rd-number"(i64 %t2085, i64 2, i64 %a0, i64 %t2077, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2087 = call i64 @rt_symbol_p(i64 %t2086)
  %t2088 = icmp ne i64 %t2087, 1
  br i1 %t2088, label %then581, label %else582
then581:
  ret i64 1
else582:
  ret i64 %t2086
else580:
  %t2089 = call i64 @rt_make_string(ptr @.str.lit.188, i64 33)
  %t2090 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2090)
  %t2091 = and i64 %t2090, -8
  %t2092 = inttoptr i64 %t2091 to ptr
  %t2093 = load i64, ptr %t2092
  %t2094 = inttoptr i64 %t2093 to ptr
  %t2095 = musttail call fastcc i64 %t2094(i64 %t2090, i64 2, i64 %t2089, i64 %t2077, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2095
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2096 = call i64 @rt_null_p(i64 2)
  %t2097 = icmp ne i64 %t2096, 1
  br i1 %t2097, label %then583, label %else584
then583:
  br label %merge585
else584:
  %t2098 = call i64 @rt_car(i64 2)
  br label %merge585
merge585:
  %t2099 = phi i64 [ 80, %then583 ], [ %t2098, %else584 ]
  %t2100 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2100)
  %t2101 = and i64 %t2100, -8
  %t2102 = inttoptr i64 %t2101 to ptr
  %t2103 = load i64, ptr %t2102
  %t2104 = inttoptr i64 %t2103 to ptr
  %t2105 = call fastcc i64%t2104(i64 %t2100, i64 1, i64 %t2099, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2106 = icmp ne i64 %t2105, 1
  br i1 %t2106, label %then586, label %else587
then586:
  %t2107 = load i64, ptr @"emit.internal:rd-number"
  %t2108 = call fastcc i64 @"emit.internal:code:rd-number"(i64 %t2107, i64 2, i64 %a0, i64 %t2099, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2109 = call i64 @rt_symbol_p(i64 %t2108)
  %t2110 = icmp ne i64 %t2109, 1
  br i1 %t2110, label %then588, label %else589
then588:
  ret i64 1
else589:
  ret i64 %t2108
else587:
  %t2111 = call i64 @rt_make_string(ptr @.str.lit.189, i64 33)
  %t2112 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2112)
  %t2113 = and i64 %t2112, -8
  %t2114 = inttoptr i64 %t2113 to ptr
  %t2115 = load i64, ptr %t2114
  %t2116 = inttoptr i64 %t2115 to ptr
  %t2117 = musttail call fastcc i64 %t2116(i64 %t2112, i64 2, i64 %t2111, i64 %t2099, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2117
}

define fastcc i64 @"scheme.base:code:%raise-kinded"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2121 = icmp eq i64 %argc, 3
  br i1 %t2121, label %argok591, label %arityerr590
arityerr590:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.191)
  unreachable
argok591:
  %t2122 = call i64 @rt_string_p(i64 %a1)
  %t2123 = icmp ne i64 %t2122, 1
  br i1 %t2123, label %then592, label %else593
then592:
  %t2124 = call i64 @rt_make_error_object_kind(i64 %a1, i64 %a2, i64 %a0)
  %t2125 = load i64, ptr @"scheme.base:raise"
  call void @rt_check_callable(i64 %t2125)
  %t2126 = and i64 %t2125, -8
  %t2127 = inttoptr i64 %t2126 to ptr
  %t2128 = load i64, ptr %t2127
  %t2129 = inttoptr i64 %t2128 to ptr
  %t2130 = musttail call fastcc i64 %t2129(i64 %t2125, i64 1, i64 %t2124, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2130
else593:
  %t2131 = call i64 @rt_symbol_to_string(i64 %a1)
  %t2132 = call i64 @rt_make_string(ptr @.str.lit.192, i64 2)
  %t2133 = call i64 @rt_car(i64 %a2)
  %t2134 = call i64 @rt_string_append(i64 %t2132, i64 %t2133)
  %t2135 = call i64 @rt_string_append(i64 %t2131, i64 %t2134)
  %t2136 = call i64 @rt_cdr(i64 %a2)
  %t2137 = call i64 @rt_make_error_object_kind(i64 %t2135, i64 %t2136, i64 %a0)
  %t2138 = load i64, ptr @"scheme.base:raise"
  call void @rt_check_callable(i64 %t2138)
  %t2139 = and i64 %t2138, -8
  %t2140 = inttoptr i64 %t2139 to ptr
  %t2141 = load i64, ptr %t2140
  %t2142 = inttoptr i64 %t2141 to ptr
  %t2143 = musttail call fastcc i64 %t2142(i64 %t2138, i64 1, i64 %t2137, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2143
}

define fastcc i64 @"scheme.base:code:error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2147 = icmp sge i64 %argc, 1
  br i1 %t2147, label %argok595, label %arityerr594
arityerr594:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.194)
  unreachable
argok595:
  %t2148 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2148
  %t2149 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2149
  %t2150 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2150
  %t2151 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2151
  %t2152 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2152
  %t2153 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2153
  %t2154 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2154
  %t2155 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2155
  %t2156 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t2157 = load i64, ptr @.sym.slot.196
  %t2158 = icmp eq i64 %t2157, 0
  br i1 %t2158, label %intern596, label %interned597
intern596:
  %t2159 = call i64 @rt_intern(ptr @.str.sym.195)
  store i64 %t2159, ptr @.sym.slot.196
  br label %interned597
interned597:
  %t2160 = phi i64 [ %t2157, %argok595 ], [ %t2159, %intern596 ]
  %t2161 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2161)
  %t2162 = and i64 %t2161, -8
  %t2163 = inttoptr i64 %t2162 to ptr
  %t2164 = load i64, ptr %t2163
  %t2165 = inttoptr i64 %t2164 to ptr
  %t2166 = musttail call fastcc i64 %t2165(i64 %t2161, i64 3, i64 %t2160, i64 %a0, i64 %t2156, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2166
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cerror"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2167 = load i64, ptr @.sym.slot.196
  %t2168 = icmp eq i64 %t2167, 0
  br i1 %t2168, label %intern598, label %interned599
intern598:
  %t2169 = call i64 @rt_intern(ptr @.str.sym.195)
  store i64 %t2169, ptr @.sym.slot.196
  br label %interned599
interned599:
  %t2170 = phi i64 [ %t2167, %entry ], [ %t2169, %intern598 ]
  %t2171 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2171)
  %t2172 = and i64 %t2171, -8
  %t2173 = inttoptr i64 %t2172 to ptr
  %t2174 = load i64, ptr %t2173
  %t2175 = inttoptr i64 %t2174 to ptr
  %t2176 = musttail call fastcc i64 %t2175(i64 %t2171, i64 3, i64 %t2170, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2176
}

define fastcc i64 @"scheme.base:code:%read-error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2180 = icmp sge i64 %argc, 1
  br i1 %t2180, label %argok601, label %arityerr600
arityerr600:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.198)
  unreachable
argok601:
  %t2181 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2181
  %t2182 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2182
  %t2183 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2183
  %t2184 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2184
  %t2185 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2185
  %t2186 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2186
  %t2187 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2187
  %t2188 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2188
  %t2189 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t2190 = load i64, ptr @.sym.slot.200
  %t2191 = icmp eq i64 %t2190, 0
  br i1 %t2191, label %intern602, label %interned603
intern602:
  %t2192 = call i64 @rt_intern(ptr @.str.sym.199)
  store i64 %t2192, ptr @.sym.slot.200
  br label %interned603
interned603:
  %t2193 = phi i64 [ %t2190, %argok601 ], [ %t2192, %intern602 ]
  %t2194 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2194)
  %t2195 = and i64 %t2194, -8
  %t2196 = inttoptr i64 %t2195 to ptr
  %t2197 = load i64, ptr %t2196
  %t2198 = inttoptr i64 %t2197 to ptr
  %t2199 = musttail call fastcc i64 %t2198(i64 %t2194, i64 3, i64 %t2193, i64 %a0, i64 %t2189, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2199
}

define fastcc i64 @"min-entry:$scheme.base$ccode$c%read-error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2200 = load i64, ptr @.sym.slot.200
  %t2201 = icmp eq i64 %t2200, 0
  br i1 %t2201, label %intern604, label %interned605
intern604:
  %t2202 = call i64 @rt_intern(ptr @.str.sym.199)
  store i64 %t2202, ptr @.sym.slot.200
  br label %interned605
interned605:
  %t2203 = phi i64 [ %t2200, %entry ], [ %t2202, %intern604 ]
  %t2204 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2204)
  %t2205 = and i64 %t2204, -8
  %t2206 = inttoptr i64 %t2205 to ptr
  %t2207 = load i64, ptr %t2206
  %t2208 = inttoptr i64 %t2207 to ptr
  %t2209 = musttail call fastcc i64 %t2208(i64 %t2204, i64 3, i64 %t2203, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2209
}

define fastcc i64 @"scheme.base:code_636"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2213 = icmp eq i64 %argc, 0
  br i1 %t2213, label %argok607, label %arityerr606
arityerr606:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok607:
  %t2214 = call i64 @rt_trap_object()
  %t2215 = load i64, ptr @"scheme.base:raise"
  call void @rt_check_callable(i64 %t2215)
  %t2216 = and i64 %t2215, -8
  %t2217 = inttoptr i64 %t2216 to ptr
  %t2218 = load i64, ptr %t2217
  %t2219 = inttoptr i64 %t2218 to ptr
  %t2220 = musttail call fastcc i64 %t2219(i64 %t2215, i64 1, i64 %t2214, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2220
}

define fastcc i64 @"scheme.base:code_645"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2225 = icmp sge i64 %argc, 0
  br i1 %t2225, label %argok609, label %arityerr608
arityerr608:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok609:
  %t2226 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2226
  %t2227 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2227
  %t2228 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2228
  %t2229 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2229
  %t2230 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2230
  %t2231 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2231
  %t2232 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2232
  %t2233 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2233
  %t2234 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t2235 = and i64 %self, -8
  %t2236 = inttoptr i64 %t2235 to ptr
  %t2237 = getelementptr i64, ptr %t2236, i64 1
  %t2238 = load i64, ptr %t2237
  %t2239 = call i64 @rt_escape_live_p(i64 %t2238)
  %t2240 = icmp ne i64 %t2239, 1
  br i1 %t2240, label %then610, label %else611
then610:
  %t2241 = and i64 %self, -8
  %t2242 = inttoptr i64 %t2241 to ptr
  %t2243 = getelementptr i64, ptr %t2242, i64 2
  %t2244 = load i64, ptr %t2243
  %t2245 = load i64, ptr @"emit.internal:%unwind-to"
  %t2246 = call fastcc i64 @"emit.internal:code:%unwind-to"(i64 %t2245, i64 1, i64 %t2244, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2247 = and i64 %self, -8
  %t2248 = inttoptr i64 %t2247 to ptr
  %t2249 = getelementptr i64, ptr %t2248, i64 1
  %t2250 = load i64, ptr %t2249
  %t2251 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t2251)
  %t2252 = and i64 %t2251, -8
  %t2253 = inttoptr i64 %t2252 to ptr
  %t2254 = load i64, ptr %t2253
  %t2255 = inttoptr i64 %t2254 to ptr
  %t2256 = call i64 @rt_list_length(i64 %t2234)
  %t2257 = add i64 0, %t2256
  %t2258 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t2234, i64 8)
  %t2270 = getelementptr i64, ptr %t2258, i64 0
  %t2262 = load i64, ptr %t2270
  %t2271 = getelementptr i64, ptr %t2258, i64 1
  %t2263 = load i64, ptr %t2271
  %t2272 = getelementptr i64, ptr %t2258, i64 2
  %t2264 = load i64, ptr %t2272
  %t2273 = getelementptr i64, ptr %t2258, i64 3
  %t2265 = load i64, ptr %t2273
  %t2274 = getelementptr i64, ptr %t2258, i64 4
  %t2266 = load i64, ptr %t2274
  %t2275 = getelementptr i64, ptr %t2258, i64 5
  %t2267 = load i64, ptr %t2275
  %t2276 = getelementptr i64, ptr %t2258, i64 6
  %t2268 = load i64, ptr %t2276
  %t2277 = getelementptr i64, ptr %t2258, i64 7
  %t2269 = load i64, ptr %t2277
  %t2259 = icmp sgt i64 %t2257, 8
  %t2260 = getelementptr i64, ptr %t2258, i64 8
  %t2261 = select i1 %t2259, ptr %t2260, ptr null
  %t2278 = call fastcc i64%t2255(i64 %t2251, i64 %t2257, i64 %t2262, i64 %t2263, i64 %t2264, i64 %t2265, i64 %t2266, i64 %t2267, i64 %t2268, i64 %t2269, ptr %t2261)
  %t2279 = call i64 @rt_escape_to(i64 %t2250, i64 %t2278)
  br label %merge612
else611:
  br label %merge612
merge612:
  %t2280 = phi i64 [ %t2279, %then610 ], [ 1, %else611 ]
  %t2281 = load i64, ptr @.sym.slot.202
  %t2282 = icmp eq i64 %t2281, 0
  br i1 %t2282, label %intern613, label %interned614
intern613:
  %t2283 = call i64 @rt_intern(ptr @.str.sym.201)
  store i64 %t2283, ptr @.sym.slot.202
  br label %interned614
interned614:
  %t2284 = phi i64 [ %t2281, %merge612 ], [ %t2283, %intern613 ]
  %t2285 = call i64 @rt_make_string(ptr @.str.lit.203, i64 39)
  %t2286 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2286)
  %t2287 = and i64 %t2286, -8
  %t2288 = inttoptr i64 %t2287 to ptr
  %t2289 = load i64, ptr %t2288
  %t2290 = inttoptr i64 %t2289 to ptr
  %t2291 = musttail call fastcc i64 %t2290(i64 %t2286, i64 2, i64 %t2284, i64 %t2285, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2291
}

define fastcc i64 @"min-entry:$scheme.base$ccode_645"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2292 = and i64 %self, -8
  %t2293 = inttoptr i64 %t2292 to ptr
  %t2294 = getelementptr i64, ptr %t2293, i64 1
  %t2295 = load i64, ptr %t2294
  %t2296 = call i64 @rt_escape_live_p(i64 %t2295)
  %t2297 = icmp ne i64 %t2296, 1
  br i1 %t2297, label %then615, label %else616
then615:
  %t2298 = and i64 %self, -8
  %t2299 = inttoptr i64 %t2298 to ptr
  %t2300 = getelementptr i64, ptr %t2299, i64 2
  %t2301 = load i64, ptr %t2300
  %t2302 = load i64, ptr @"emit.internal:%unwind-to"
  %t2303 = call fastcc i64 @"emit.internal:code:%unwind-to"(i64 %t2302, i64 1, i64 %t2301, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2304 = and i64 %self, -8
  %t2305 = inttoptr i64 %t2304 to ptr
  %t2306 = getelementptr i64, ptr %t2305, i64 1
  %t2307 = load i64, ptr %t2306
  %t2308 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t2308)
  %t2309 = and i64 %t2308, -8
  %t2310 = inttoptr i64 %t2309 to ptr
  %t2311 = load i64, ptr %t2310
  %t2312 = inttoptr i64 %t2311 to ptr
  %t2313 = call i64 @rt_list_length(i64 2)
  %t2314 = add i64 0, %t2313
  %t2315 = call ptr @rt_apply_argv(i64 0, ptr null, i64 2, i64 8)
  %t2327 = getelementptr i64, ptr %t2315, i64 0
  %t2319 = load i64, ptr %t2327
  %t2328 = getelementptr i64, ptr %t2315, i64 1
  %t2320 = load i64, ptr %t2328
  %t2329 = getelementptr i64, ptr %t2315, i64 2
  %t2321 = load i64, ptr %t2329
  %t2330 = getelementptr i64, ptr %t2315, i64 3
  %t2322 = load i64, ptr %t2330
  %t2331 = getelementptr i64, ptr %t2315, i64 4
  %t2323 = load i64, ptr %t2331
  %t2332 = getelementptr i64, ptr %t2315, i64 5
  %t2324 = load i64, ptr %t2332
  %t2333 = getelementptr i64, ptr %t2315, i64 6
  %t2325 = load i64, ptr %t2333
  %t2334 = getelementptr i64, ptr %t2315, i64 7
  %t2326 = load i64, ptr %t2334
  %t2316 = icmp sgt i64 %t2314, 8
  %t2317 = getelementptr i64, ptr %t2315, i64 8
  %t2318 = select i1 %t2316, ptr %t2317, ptr null
  %t2335 = call fastcc i64%t2312(i64 %t2308, i64 %t2314, i64 %t2319, i64 %t2320, i64 %t2321, i64 %t2322, i64 %t2323, i64 %t2324, i64 %t2325, i64 %t2326, ptr %t2318)
  %t2336 = call i64 @rt_escape_to(i64 %t2307, i64 %t2335)
  br label %merge617
else616:
  br label %merge617
merge617:
  %t2337 = phi i64 [ %t2336, %then615 ], [ 1, %else616 ]
  %t2338 = load i64, ptr @.sym.slot.202
  %t2339 = icmp eq i64 %t2338, 0
  br i1 %t2339, label %intern618, label %interned619
intern618:
  %t2340 = call i64 @rt_intern(ptr @.str.sym.201)
  store i64 %t2340, ptr @.sym.slot.202
  br label %interned619
interned619:
  %t2341 = phi i64 [ %t2338, %merge617 ], [ %t2340, %intern618 ]
  %t2342 = call i64 @rt_make_string(ptr @.str.lit.204, i64 39)
  %t2343 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2343)
  %t2344 = and i64 %t2343, -8
  %t2345 = inttoptr i64 %t2344 to ptr
  %t2346 = load i64, ptr %t2345
  %t2347 = inttoptr i64 %t2346 to ptr
  %t2348 = musttail call fastcc i64 %t2347(i64 %t2343, i64 2, i64 %t2341, i64 %t2342, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2348
}

define fastcc i64 @"scheme.base:code_643"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2349 = icmp eq i64 %argc, 0
  br i1 %t2349, label %argok621, label %arityerr620
arityerr620:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok621:
  %t2350 = call i64 @rt_escape_frame()
  %t2351 = and i64 %self, -8
  %t2352 = inttoptr i64 %t2351 to ptr
  %t2353 = getelementptr i64, ptr %t2352, i64 2
  %t2354 = load i64, ptr %t2353
  %t2355 = call ptr @rt_alloc_words(i64 3)
  %t2356 = ptrtoint ptr %t2355 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_645" to i64), ptr %t2355
  %t2357 = getelementptr i64, ptr %t2355, i64 1
  store i64 %t2350, ptr %t2357
  %t2358 = getelementptr i64, ptr %t2355, i64 2
  store i64 %t2354, ptr %t2358
  %t2359 = or i64 %t2356, 4
  %t2360 = and i64 %self, -8
  %t2361 = inttoptr i64 %t2360 to ptr
  %t2362 = getelementptr i64, ptr %t2361, i64 1
  %t2363 = load i64, ptr %t2362
  call void @rt_check_callable(i64 %t2363)
  %t2364 = and i64 %t2363, -8
  %t2365 = inttoptr i64 %t2364 to ptr
  %t2366 = load i64, ptr %t2365
  %t2367 = inttoptr i64 %t2366 to ptr
  %t2368 = musttail call fastcc i64 %t2367(i64 %t2363, i64 1, i64 %t2359, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2368
}

define fastcc i64 @"scheme.base:code:call-with-current-continuation"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2369 = icmp eq i64 %argc, 1
  br i1 %t2369, label %argok623, label %arityerr622
arityerr622:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.206)
  unreachable
argok623:
  %t2370 = load i64, ptr @"emit.internal:*winds*"
  %t2371 = call ptr @rt_alloc_words(i64 3)
  %t2372 = ptrtoint ptr %t2371 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_643" to i64), ptr %t2371
  %t2373 = getelementptr i64, ptr %t2371, i64 1
  store i64 %a0, ptr %t2373
  %t2374 = getelementptr i64, ptr %t2371, i64 2
  store i64 %t2370, ptr %t2374
  %t2375 = or i64 %t2372, 4
  %t2376 = call i64 @rt_run_guarded(ptr @__apply0, i64 %t2375)
  %t2377 = call i64 @rt_cdr(i64 %t2376)
  ret i64 %t2377
}

define fastcc i64 @"scheme.base:code:call/cc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2381 = icmp eq i64 %argc, 1
  br i1 %t2381, label %argok625, label %arityerr624
arityerr624:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.208)
  unreachable
argok625:
  %t2382 = load i64, ptr @"scheme.base:call-with-current-continuation"
  call void @rt_check_callable(i64 %t2382)
  %t2383 = and i64 %t2382, -8
  %t2384 = inttoptr i64 %t2383 to ptr
  %t2385 = load i64, ptr %t2384
  %t2386 = inttoptr i64 %t2385 to ptr
  %t2387 = musttail call fastcc i64 %t2386(i64 %t2382, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2387
}

define fastcc i64 @"scheme.base:code_653"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2391 = icmp eq i64 %argc, 0
  br i1 %t2391, label %argok627, label %arityerr626
arityerr626:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok627:
  %t2392 = and i64 %self, -8
  %t2393 = inttoptr i64 %t2392 to ptr
  %t2394 = getelementptr i64, ptr %t2393, i64 1
  %t2395 = load i64, ptr %t2394
  %t2396 = and i64 %self, -8
  %t2397 = inttoptr i64 %t2396 to ptr
  %t2398 = getelementptr i64, ptr %t2397, i64 2
  %t2399 = load i64, ptr %t2398
  %t2400 = call i64 @rt_cons(i64 %t2395, i64 %t2399)
  %t2401 = call i64 @rt_root(i64 %t2400)
  store i64 %t2401, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code_655"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2402 = icmp eq i64 %argc, 0
  br i1 %t2402, label %argok629, label %arityerr628
arityerr628:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok629:
  %t2403 = and i64 %self, -8
  %t2404 = inttoptr i64 %t2403 to ptr
  %t2405 = getelementptr i64, ptr %t2404, i64 1
  %t2406 = load i64, ptr %t2405
  %t2407 = call i64 @rt_root(i64 %t2406)
  store i64 %t2407, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code:with-exception-handler"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2408 = icmp eq i64 %argc, 2
  br i1 %t2408, label %argok631, label %arityerr630
arityerr630:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.210)
  unreachable
argok631:
  %t2409 = load i64, ptr @"scheme.base:*handlers*"
  %t2410 = call ptr @rt_alloc_words(i64 3)
  %t2411 = ptrtoint ptr %t2410 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_653" to i64), ptr %t2410
  %t2412 = getelementptr i64, ptr %t2410, i64 1
  store i64 %a0, ptr %t2412
  %t2413 = getelementptr i64, ptr %t2410, i64 2
  store i64 %t2409, ptr %t2413
  %t2414 = or i64 %t2411, 4
  %t2415 = call ptr @rt_alloc_words(i64 2)
  %t2416 = ptrtoint ptr %t2415 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_655" to i64), ptr %t2415
  %t2417 = getelementptr i64, ptr %t2415, i64 1
  store i64 %t2409, ptr %t2417
  %t2418 = or i64 %t2416, 4
  %t2419 = load i64, ptr @"emit.internal:dynamic-wind"
  %t2420 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t2419, i64 3, i64 %t2414, i64 %a1, i64 %t2418, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2420
}

define fastcc i64 @"scheme.base:code:raise"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2424 = icmp eq i64 %argc, 1
  br i1 %t2424, label %argok633, label %arityerr632
arityerr632:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.212)
  unreachable
argok633:
  %t2425 = load i64, ptr @"scheme.base:*handlers*"
  %t2426 = call i64 @rt_null_p(i64 %t2425)
  %t2427 = icmp ne i64 %t2426, 1
  br i1 %t2427, label %then634, label %else635
then634:
  %t2428 = call i64 @rt_raise(i64 %a0)
  ret i64 %t2428
else635:
  %t2429 = load i64, ptr @"scheme.base:*handlers*"
  %t2430 = call i64 @rt_car(i64 %t2429)
  %t2431 = load i64, ptr @"scheme.base:*handlers*"
  %t2432 = load i64, ptr @"scheme.base:*handlers*"
  %t2433 = call i64 @rt_cdr(i64 %t2432)
  %t2434 = call i64 @rt_root(i64 %t2433)
  store i64 %t2434, ptr @"scheme.base:*handlers*"
  call void @rt_check_callable(i64 %t2430)
  %t2435 = and i64 %t2430, -8
  %t2436 = inttoptr i64 %t2435 to ptr
  %t2437 = load i64, ptr %t2436
  %t2438 = inttoptr i64 %t2437 to ptr
  %t2439 = call fastcc i64%t2438(i64 %t2430, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2440 = load i64, ptr @"scheme.base:*handlers*"
  %t2441 = call i64 @rt_null_p(i64 %t2440)
  %t2442 = icmp ne i64 %t2441, 1
  br i1 %t2442, label %then636, label %else637
then636:
  %t2443 = call i64 @rt_root(i64 %t2431)
  store i64 %t2443, ptr @"scheme.base:*handlers*"
  %t2444 = call i64 @rt_raise(i64 %a0)
  ret i64 %t2444
else637:
  %t2445 = call i64 @rt_make_string(ptr @.str.lit.213, i64 43)
  %t2446 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2446)
  %t2447 = and i64 %t2446, -8
  %t2448 = inttoptr i64 %t2447 to ptr
  %t2449 = load i64, ptr %t2448
  %t2450 = inttoptr i64 %t2449 to ptr
  %t2451 = musttail call fastcc i64 %t2450(i64 %t2446, i64 2, i64 %t2445, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2451
}

define fastcc i64 @"scheme.base:code_665"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2455 = icmp eq i64 %argc, 0
  br i1 %t2455, label %argok639, label %arityerr638
arityerr638:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok639:
  %t2456 = and i64 %self, -8
  %t2457 = inttoptr i64 %t2456 to ptr
  %t2458 = getelementptr i64, ptr %t2457, i64 1
  %t2459 = load i64, ptr %t2458
  %t2460 = call i64 @rt_cdr(i64 %t2459)
  %t2461 = call i64 @rt_root(i64 %t2460)
  store i64 %t2461, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code_667"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2462 = icmp eq i64 %argc, 0
  br i1 %t2462, label %argok641, label %arityerr640
arityerr640:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok641:
  %t2463 = and i64 %self, -8
  %t2464 = inttoptr i64 %t2463 to ptr
  %t2465 = getelementptr i64, ptr %t2464, i64 2
  %t2466 = load i64, ptr %t2465
  %t2467 = and i64 %self, -8
  %t2468 = inttoptr i64 %t2467 to ptr
  %t2469 = getelementptr i64, ptr %t2468, i64 1
  %t2470 = load i64, ptr %t2469
  call void @rt_check_callable(i64 %t2470)
  %t2471 = and i64 %t2470, -8
  %t2472 = inttoptr i64 %t2471 to ptr
  %t2473 = load i64, ptr %t2472
  %t2474 = inttoptr i64 %t2473 to ptr
  %t2475 = musttail call fastcc i64 %t2474(i64 %t2470, i64 1, i64 %t2466, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2475
}

define fastcc i64 @"scheme.base:code_669"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2476 = icmp eq i64 %argc, 0
  br i1 %t2476, label %argok643, label %arityerr642
arityerr642:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok643:
  %t2477 = and i64 %self, -8
  %t2478 = inttoptr i64 %t2477 to ptr
  %t2479 = getelementptr i64, ptr %t2478, i64 1
  %t2480 = load i64, ptr %t2479
  %t2481 = call i64 @rt_root(i64 %t2480)
  store i64 %t2481, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code:raise-continuable"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2482 = icmp eq i64 %argc, 1
  br i1 %t2482, label %argok645, label %arityerr644
arityerr644:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.215)
  unreachable
argok645:
  %t2483 = load i64, ptr @"scheme.base:*handlers*"
  %t2484 = call i64 @rt_null_p(i64 %t2483)
  %t2485 = icmp ne i64 %t2484, 1
  br i1 %t2485, label %then646, label %else647
then646:
  %t2486 = call i64 @rt_raise(i64 %a0)
  ret i64 %t2486
else647:
  %t2487 = load i64, ptr @"scheme.base:*handlers*"
  %t2488 = call i64 @rt_car(i64 %t2487)
  %t2489 = load i64, ptr @"scheme.base:*handlers*"
  %t2490 = call ptr @rt_alloc_words(i64 2)
  %t2491 = ptrtoint ptr %t2490 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_665" to i64), ptr %t2490
  %t2492 = getelementptr i64, ptr %t2490, i64 1
  store i64 %t2489, ptr %t2492
  %t2493 = or i64 %t2491, 4
  %t2494 = call ptr @rt_alloc_words(i64 3)
  %t2495 = ptrtoint ptr %t2494 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_667" to i64), ptr %t2494
  %t2496 = getelementptr i64, ptr %t2494, i64 1
  store i64 %t2488, ptr %t2496
  %t2497 = getelementptr i64, ptr %t2494, i64 2
  store i64 %a0, ptr %t2497
  %t2498 = or i64 %t2495, 4
  %t2499 = call ptr @rt_alloc_words(i64 2)
  %t2500 = ptrtoint ptr %t2499 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_669" to i64), ptr %t2499
  %t2501 = getelementptr i64, ptr %t2499, i64 1
  store i64 %t2489, ptr %t2501
  %t2502 = or i64 %t2500, 4
  %t2503 = load i64, ptr @"emit.internal:dynamic-wind"
  %t2504 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t2503, i64 3, i64 %t2493, i64 %t2498, i64 %t2502, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2504
}

define fastcc i64 @"scheme.base:code:features"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2508 = icmp eq i64 %argc, 0
  br i1 %t2508, label %argok649, label %arityerr648
arityerr648:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.217)
  unreachable
argok649:
  %t2509 = call i64 @rt_cons(i64 17, i64 17)
  %t2510 = load i64, ptr @.sym.slot.219
  %t2511 = icmp eq i64 %t2510, 0
  br i1 %t2511, label %intern650, label %interned651
intern650:
  %t2512 = call i64 @rt_intern(ptr @.str.sym.218)
  store i64 %t2512, ptr @.sym.slot.219
  br label %interned651
interned651:
  %t2513 = phi i64 [ %t2510, %argok649 ], [ %t2512, %intern650 ]
  %t2514 = call i64 @rt_set_car(i64 %t2509, i64 %t2513)
  %t2515 = call i64 @rt_cons(i64 17, i64 17)
  %t2516 = load i64, ptr @.sym.slot.221
  %t2517 = icmp eq i64 %t2516, 0
  br i1 %t2517, label %intern652, label %interned653
intern652:
  %t2518 = call i64 @rt_intern(ptr @.str.sym.220)
  store i64 %t2518, ptr @.sym.slot.221
  br label %interned653
interned653:
  %t2519 = phi i64 [ %t2516, %interned651 ], [ %t2518, %intern652 ]
  %t2520 = call i64 @rt_set_car(i64 %t2515, i64 %t2519)
  %t2521 = call i64 @rt_cons(i64 17, i64 17)
  %t2522 = load i64, ptr @.sym.slot.223
  %t2523 = icmp eq i64 %t2522, 0
  br i1 %t2523, label %intern654, label %interned655
intern654:
  %t2524 = call i64 @rt_intern(ptr @.str.sym.222)
  store i64 %t2524, ptr @.sym.slot.223
  br label %interned655
interned655:
  %t2525 = phi i64 [ %t2522, %interned653 ], [ %t2524, %intern654 ]
  %t2526 = call i64 @rt_set_car(i64 %t2521, i64 %t2525)
  %t2527 = call i64 @rt_cons(i64 17, i64 17)
  %t2528 = load i64, ptr @.sym.slot.225
  %t2529 = icmp eq i64 %t2528, 0
  br i1 %t2529, label %intern656, label %interned657
intern656:
  %t2530 = call i64 @rt_intern(ptr @.str.sym.224)
  store i64 %t2530, ptr @.sym.slot.225
  br label %interned657
interned657:
  %t2531 = phi i64 [ %t2528, %interned655 ], [ %t2530, %intern656 ]
  %t2532 = call i64 @rt_set_car(i64 %t2527, i64 %t2531)
  %t2533 = call i64 @rt_cons(i64 17, i64 17)
  %t2534 = load i64, ptr @.sym.slot.227
  %t2535 = icmp eq i64 %t2534, 0
  br i1 %t2535, label %intern658, label %interned659
intern658:
  %t2536 = call i64 @rt_intern(ptr @.str.sym.226)
  store i64 %t2536, ptr @.sym.slot.227
  br label %interned659
interned659:
  %t2537 = phi i64 [ %t2534, %interned657 ], [ %t2536, %intern658 ]
  %t2538 = call i64 @rt_set_car(i64 %t2533, i64 %t2537)
  %t2539 = call i64 @rt_cons(i64 17, i64 17)
  %t2540 = load i64, ptr @.sym.slot.229
  %t2541 = icmp eq i64 %t2540, 0
  br i1 %t2541, label %intern660, label %interned661
intern660:
  %t2542 = call i64 @rt_intern(ptr @.str.sym.228)
  store i64 %t2542, ptr @.sym.slot.229
  br label %interned661
interned661:
  %t2543 = phi i64 [ %t2540, %interned659 ], [ %t2542, %intern660 ]
  %t2544 = call i64 @rt_set_car(i64 %t2539, i64 %t2543)
  %t2545 = call i64 @rt_cons(i64 17, i64 17)
  %t2546 = load i64, ptr @.sym.slot.231
  %t2547 = icmp eq i64 %t2546, 0
  br i1 %t2547, label %intern662, label %interned663
intern662:
  %t2548 = call i64 @rt_intern(ptr @.str.sym.230)
  store i64 %t2548, ptr @.sym.slot.231
  br label %interned663
interned663:
  %t2549 = phi i64 [ %t2546, %interned661 ], [ %t2548, %intern662 ]
  %t2550 = call i64 @rt_set_car(i64 %t2545, i64 %t2549)
  %t2551 = call i64 @rt_cons(i64 17, i64 17)
  %t2552 = load i64, ptr @.sym.slot.233
  %t2553 = icmp eq i64 %t2552, 0
  br i1 %t2553, label %intern664, label %interned665
intern664:
  %t2554 = call i64 @rt_intern(ptr @.str.sym.232)
  store i64 %t2554, ptr @.sym.slot.233
  br label %interned665
interned665:
  %t2555 = phi i64 [ %t2552, %interned663 ], [ %t2554, %intern664 ]
  %t2556 = call i64 @rt_set_car(i64 %t2551, i64 %t2555)
  %t2557 = call i64 @rt_cons(i64 17, i64 17)
  %t2558 = load i64, ptr @.sym.slot.235
  %t2559 = icmp eq i64 %t2558, 0
  br i1 %t2559, label %intern666, label %interned667
intern666:
  %t2560 = call i64 @rt_intern(ptr @.str.sym.234)
  store i64 %t2560, ptr @.sym.slot.235
  br label %interned667
interned667:
  %t2561 = phi i64 [ %t2558, %interned665 ], [ %t2560, %intern666 ]
  %t2562 = call i64 @rt_set_car(i64 %t2557, i64 %t2561)
  %t2563 = call i64 @rt_cons(i64 17, i64 17)
  %t2564 = load i64, ptr @.sym.slot.237
  %t2565 = icmp eq i64 %t2564, 0
  br i1 %t2565, label %intern668, label %interned669
intern668:
  %t2566 = call i64 @rt_intern(ptr @.str.sym.236)
  store i64 %t2566, ptr @.sym.slot.237
  br label %interned669
interned669:
  %t2567 = phi i64 [ %t2564, %interned667 ], [ %t2566, %intern668 ]
  %t2568 = call i64 @rt_set_car(i64 %t2563, i64 %t2567)
  %t2569 = call i64 @rt_cons(i64 17, i64 17)
  %t2570 = load i64, ptr @.sym.slot.239
  %t2571 = icmp eq i64 %t2570, 0
  br i1 %t2571, label %intern670, label %interned671
intern670:
  %t2572 = call i64 @rt_intern(ptr @.str.sym.238)
  store i64 %t2572, ptr @.sym.slot.239
  br label %interned671
interned671:
  %t2573 = phi i64 [ %t2570, %interned669 ], [ %t2572, %intern670 ]
  %t2574 = call i64 @rt_set_car(i64 %t2569, i64 %t2573)
  %t2575 = call i64 @rt_cons(i64 17, i64 17)
  %t2576 = load i64, ptr @.sym.slot.241
  %t2577 = icmp eq i64 %t2576, 0
  br i1 %t2577, label %intern672, label %interned673
intern672:
  %t2578 = call i64 @rt_intern(ptr @.str.sym.240)
  store i64 %t2578, ptr @.sym.slot.241
  br label %interned673
interned673:
  %t2579 = phi i64 [ %t2576, %interned671 ], [ %t2578, %intern672 ]
  %t2580 = call i64 @rt_set_car(i64 %t2575, i64 %t2579)
  %t2581 = call i64 @rt_cons(i64 17, i64 17)
  %t2582 = load i64, ptr @.sym.slot.243
  %t2583 = icmp eq i64 %t2582, 0
  br i1 %t2583, label %intern674, label %interned675
intern674:
  %t2584 = call i64 @rt_intern(ptr @.str.sym.242)
  store i64 %t2584, ptr @.sym.slot.243
  br label %interned675
interned675:
  %t2585 = phi i64 [ %t2582, %interned673 ], [ %t2584, %intern674 ]
  %t2586 = call i64 @rt_set_car(i64 %t2581, i64 %t2585)
  %t2587 = call i64 @rt_set_cdr(i64 %t2581, i64 2)
  %t2588 = call i64 @rt_set_cdr(i64 %t2575, i64 %t2581)
  %t2589 = call i64 @rt_set_cdr(i64 %t2569, i64 %t2575)
  %t2590 = call i64 @rt_set_cdr(i64 %t2563, i64 %t2569)
  %t2591 = call i64 @rt_set_cdr(i64 %t2557, i64 %t2563)
  %t2592 = call i64 @rt_set_cdr(i64 %t2551, i64 %t2557)
  %t2593 = call i64 @rt_set_cdr(i64 %t2545, i64 %t2551)
  %t2594 = call i64 @rt_set_cdr(i64 %t2539, i64 %t2545)
  %t2595 = call i64 @rt_set_cdr(i64 %t2533, i64 %t2539)
  %t2596 = call i64 @rt_set_cdr(i64 %t2527, i64 %t2533)
  %t2597 = call i64 @rt_set_cdr(i64 %t2521, i64 %t2527)
  %t2598 = call i64 @rt_set_cdr(i64 %t2515, i64 %t2521)
  %t2599 = call i64 @rt_set_cdr(i64 %t2509, i64 %t2515)
  %t2600 = call i64 @rt_platform_features()
  %t2601 = load i64, ptr @"scheme.base:append"
  call void @rt_check_callable(i64 %t2601)
  %t2602 = and i64 %t2601, -8
  %t2603 = inttoptr i64 %t2602 to ptr
  %t2604 = load i64, ptr %t2603
  %t2605 = inttoptr i64 %t2604 to ptr
  %t2606 = musttail call fastcc i64 %t2605(i64 %t2601, i64 2, i64 %t2509, i64 %t2600, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2606
}

define fastcc i64 @"scheme.base:code:error-object?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2610 = icmp eq i64 %argc, 1
  br i1 %t2610, label %argok677, label %arityerr676
arityerr676:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.245)
  unreachable
argok677:
  %t2611 = call i64 @rt_error_object_p(i64 %a0)
  ret i64 %t2611
}

define fastcc i64 @"scheme.base:code:error-object-message"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2615 = icmp eq i64 %argc, 1
  br i1 %t2615, label %argok679, label %arityerr678
arityerr678:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.247)
  unreachable
argok679:
  %t2616 = call i64 @rt_error_object_message(i64 %a0)
  ret i64 %t2616
}

define fastcc i64 @"scheme.base:code:error-object-irritants"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2620 = icmp eq i64 %argc, 1
  br i1 %t2620, label %argok681, label %arityerr680
arityerr680:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.249)
  unreachable
argok681:
  %t2621 = call i64 @rt_error_object_irritants(i64 %a0)
  ret i64 %t2621
}

define fastcc i64 @"scheme.base:code:read-error?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2625 = icmp eq i64 %argc, 1
  br i1 %t2625, label %argok683, label %arityerr682
arityerr682:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.251)
  unreachable
argok683:
  %t2626 = call i64 @rt_error_object_p(i64 %a0)
  %t2627 = icmp ne i64 %t2626, 1
  br i1 %t2627, label %then684, label %else685
then684:
  %t2628 = call i64 @rt_error_object_kind(i64 %a0)
  %t2629 = load i64, ptr @.sym.slot.200
  %t2630 = icmp eq i64 %t2629, 0
  br i1 %t2630, label %intern686, label %interned687
intern686:
  %t2631 = call i64 @rt_intern(ptr @.str.sym.199)
  store i64 %t2631, ptr @.sym.slot.200
  br label %interned687
interned687:
  %t2632 = phi i64 [ %t2629, %then684 ], [ %t2631, %intern686 ]
  %t2633 = call i64 @rt_eq_p(i64 %t2628, i64 %t2632)
  ret i64 %t2633
else685:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:file-error?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2637 = icmp eq i64 %argc, 1
  br i1 %t2637, label %argok689, label %arityerr688
arityerr688:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.253)
  unreachable
argok689:
  %t2638 = call i64 @rt_error_object_p(i64 %a0)
  %t2639 = icmp ne i64 %t2638, 1
  br i1 %t2639, label %then690, label %else691
then690:
  %t2640 = call i64 @rt_error_object_kind(i64 %a0)
  %t2641 = load i64, ptr @.sym.slot.255
  %t2642 = icmp eq i64 %t2641, 0
  br i1 %t2642, label %intern692, label %interned693
intern692:
  %t2643 = call i64 @rt_intern(ptr @.str.sym.254)
  store i64 %t2643, ptr @.sym.slot.255
  br label %interned693
interned693:
  %t2644 = phi i64 [ %t2641, %then690 ], [ %t2643, %intern692 ]
  %t2645 = call i64 @rt_eq_p(i64 %t2640, i64 %t2644)
  ret i64 %t2645
else691:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_694"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2649 = icmp eq i64 %argc, 1
  br i1 %t2649, label %argok695, label %arityerr694
arityerr694:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok695:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_696"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2650 = icmp eq i64 %argc, 1
  br i1 %t2650, label %argok697, label %arityerr696
arityerr696:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok697:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_698"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2651 = icmp sge i64 %argc, 0
  br i1 %t2651, label %argok699, label %arityerr698
arityerr698:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok699:
  %t2652 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2652
  %t2653 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2653
  %t2654 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2654
  %t2655 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2655
  %t2656 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2656
  %t2657 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2657
  %t2658 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2658
  %t2659 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2659
  %t2660 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t2661 = call i64 @rt_null_p(i64 %t2660)
  %t2662 = icmp ne i64 %t2661, 1
  br i1 %t2662, label %then700, label %else701
then700:
  %t2663 = and i64 %self, -8
  %t2664 = inttoptr i64 %t2663 to ptr
  %t2665 = getelementptr i64, ptr %t2664, i64 1
  %t2666 = load i64, ptr %t2665
  %t2667 = call i64 @rt_vector_ref(i64 %t2666, i64 0)
  ret i64 %t2667
else701:
  %t2668 = call i64 @rt_cdr(i64 %t2660)
  %t2669 = call i64 @rt_null_p(i64 %t2668)
  %t2670 = icmp ne i64 %t2669, 1
  br i1 %t2670, label %then702, label %else703
then702:
  %t2671 = and i64 %self, -8
  %t2672 = inttoptr i64 %t2671 to ptr
  %t2673 = getelementptr i64, ptr %t2672, i64 1
  %t2674 = load i64, ptr %t2673
  %t2675 = call i64 @rt_car(i64 %t2660)
  %t2676 = and i64 %self, -8
  %t2677 = inttoptr i64 %t2676 to ptr
  %t2678 = getelementptr i64, ptr %t2677, i64 2
  %t2679 = load i64, ptr %t2678
  call void @rt_check_callable(i64 %t2679)
  %t2680 = and i64 %t2679, -8
  %t2681 = inttoptr i64 %t2680 to ptr
  %t2682 = load i64, ptr %t2681
  %t2683 = inttoptr i64 %t2682 to ptr
  %t2684 = call fastcc i64%t2683(i64 %t2679, i64 1, i64 %t2675, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2685 = call i64 @rt_vector_set(i64 %t2674, i64 0, i64 %t2684)
  ret i64 %t2685
else703:
  %t2686 = and i64 %self, -8
  %t2687 = inttoptr i64 %t2686 to ptr
  %t2688 = getelementptr i64, ptr %t2687, i64 1
  %t2689 = load i64, ptr %t2688
  %t2690 = call i64 @rt_car(i64 %t2660)
  %t2691 = call i64 @rt_vector_set(i64 %t2689, i64 0, i64 %t2690)
  ret i64 %t2691
}

define fastcc i64 @"min-entry:$scheme.base$ccode_698"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2692 = call i64 @rt_null_p(i64 2)
  %t2693 = icmp ne i64 %t2692, 1
  br i1 %t2693, label %then704, label %else705
then704:
  %t2694 = and i64 %self, -8
  %t2695 = inttoptr i64 %t2694 to ptr
  %t2696 = getelementptr i64, ptr %t2695, i64 1
  %t2697 = load i64, ptr %t2696
  %t2698 = call i64 @rt_vector_ref(i64 %t2697, i64 0)
  ret i64 %t2698
else705:
  %t2699 = call i64 @rt_cdr(i64 2)
  %t2700 = call i64 @rt_null_p(i64 %t2699)
  %t2701 = icmp ne i64 %t2700, 1
  br i1 %t2701, label %then706, label %else707
then706:
  %t2702 = and i64 %self, -8
  %t2703 = inttoptr i64 %t2702 to ptr
  %t2704 = getelementptr i64, ptr %t2703, i64 1
  %t2705 = load i64, ptr %t2704
  %t2706 = call i64 @rt_car(i64 2)
  %t2707 = and i64 %self, -8
  %t2708 = inttoptr i64 %t2707 to ptr
  %t2709 = getelementptr i64, ptr %t2708, i64 2
  %t2710 = load i64, ptr %t2709
  call void @rt_check_callable(i64 %t2710)
  %t2711 = and i64 %t2710, -8
  %t2712 = inttoptr i64 %t2711 to ptr
  %t2713 = load i64, ptr %t2712
  %t2714 = inttoptr i64 %t2713 to ptr
  %t2715 = call fastcc i64%t2714(i64 %t2710, i64 1, i64 %t2706, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2716 = call i64 @rt_vector_set(i64 %t2705, i64 0, i64 %t2715)
  ret i64 %t2716
else707:
  %t2717 = and i64 %self, -8
  %t2718 = inttoptr i64 %t2717 to ptr
  %t2719 = getelementptr i64, ptr %t2718, i64 1
  %t2720 = load i64, ptr %t2719
  %t2721 = call i64 @rt_car(i64 2)
  %t2722 = call i64 @rt_vector_set(i64 %t2720, i64 0, i64 %t2721)
  ret i64 %t2722
}

define fastcc i64 @"scheme.base:code:make-parameter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2723 = icmp sge i64 %argc, 1
  br i1 %t2723, label %argok709, label %arityerr708
arityerr708:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.257)
  unreachable
argok709:
  %t2724 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2724
  %t2725 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2725
  %t2726 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2726
  %t2727 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2727
  %t2728 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2728
  %t2729 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2729
  %t2730 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2730
  %t2731 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2731
  %t2732 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t2733 = call i64 @rt_null_p(i64 %t2732)
  %t2734 = icmp ne i64 %t2733, 1
  br i1 %t2734, label %then710, label %else711
then710:
  %t2735 = ptrtoint ptr @"clo.scheme.base:code_694" to i64
  %t2736 = or i64 %t2735, 4
  br label %merge712
else711:
  %t2737 = call i64 @rt_car(i64 %t2732)
  br label %merge712
merge712:
  %t2738 = phi i64 [ %t2736, %then710 ], [ %t2737, %else711 ]
  %t2739 = call i64 @rt_make_vector(i64 8, i64 0)
  %t2740 = call i64 @rt_null_p(i64 %t2732)
  %t2741 = icmp ne i64 %t2740, 1
  br i1 %t2741, label %then713, label %else714
then713:
  %t2742 = ptrtoint ptr @"clo.scheme.base:code_696" to i64
  %t2743 = or i64 %t2742, 4
  br label %merge715
else714:
  %t2744 = call i64 @rt_car(i64 %t2732)
  br label %merge715
merge715:
  %t2745 = phi i64 [ %t2743, %then713 ], [ %t2744, %else714 ]
  call void @rt_check_callable(i64 %t2745)
  %t2746 = and i64 %t2745, -8
  %t2747 = inttoptr i64 %t2746 to ptr
  %t2748 = load i64, ptr %t2747
  %t2749 = inttoptr i64 %t2748 to ptr
  %t2750 = call fastcc i64%t2749(i64 %t2745, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2751 = call i64 @rt_vector_set(i64 %t2739, i64 0, i64 %t2750)
  %t2752 = call ptr @rt_alloc_words(i64 3)
  %t2753 = ptrtoint ptr %t2752 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_698" to i64), ptr %t2752
  %t2754 = getelementptr i64, ptr %t2752, i64 1
  store i64 %t2739, ptr %t2754
  %t2755 = getelementptr i64, ptr %t2752, i64 2
  store i64 %t2738, ptr %t2755
  %t2756 = or i64 %t2753, 4
  ret i64 %t2756
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmake-parameter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2757 = call i64 @rt_null_p(i64 2)
  %t2758 = icmp ne i64 %t2757, 1
  br i1 %t2758, label %then716, label %else717
then716:
  %t2759 = ptrtoint ptr @"clo.scheme.base:code_694" to i64
  %t2760 = or i64 %t2759, 4
  br label %merge718
else717:
  %t2761 = call i64 @rt_car(i64 2)
  br label %merge718
merge718:
  %t2762 = phi i64 [ %t2760, %then716 ], [ %t2761, %else717 ]
  %t2763 = call i64 @rt_make_vector(i64 8, i64 0)
  %t2764 = call i64 @rt_null_p(i64 2)
  %t2765 = icmp ne i64 %t2764, 1
  br i1 %t2765, label %then719, label %else720
then719:
  %t2766 = ptrtoint ptr @"clo.scheme.base:code_696" to i64
  %t2767 = or i64 %t2766, 4
  br label %merge721
else720:
  %t2768 = call i64 @rt_car(i64 2)
  br label %merge721
merge721:
  %t2769 = phi i64 [ %t2767, %then719 ], [ %t2768, %else720 ]
  call void @rt_check_callable(i64 %t2769)
  %t2770 = and i64 %t2769, -8
  %t2771 = inttoptr i64 %t2770 to ptr
  %t2772 = load i64, ptr %t2771
  %t2773 = inttoptr i64 %t2772 to ptr
  %t2774 = call fastcc i64%t2773(i64 %t2769, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2775 = call i64 @rt_vector_set(i64 %t2763, i64 0, i64 %t2774)
  %t2776 = call ptr @rt_alloc_words(i64 3)
  %t2777 = ptrtoint ptr %t2776 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_698" to i64), ptr %t2776
  %t2778 = getelementptr i64, ptr %t2776, i64 1
  store i64 %t2763, ptr %t2778
  %t2779 = getelementptr i64, ptr %t2776, i64 2
  store i64 %t2762, ptr %t2779
  %t2780 = or i64 %t2777, 4
  ret i64 %t2780
}

define fastcc i64 @"scheme.base:code_710"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2784 = icmp eq i64 %argc, 1
  br i1 %t2784, label %argok723, label %arityerr722
arityerr722:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok723:
  call void @rt_check_callable(i64 %a0)
  %t2785 = and i64 %a0, -8
  %t2786 = inttoptr i64 %t2785 to ptr
  %t2787 = load i64, ptr %t2786
  %t2788 = inttoptr i64 %t2787 to ptr
  %t2789 = musttail call fastcc i64 %t2788(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2789
}

define fastcc i64 @"scheme.base:code_714"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2790 = icmp eq i64 %argc, 2
  br i1 %t2790, label %argok725, label %arityerr724
arityerr724:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok725:
  call void @rt_check_callable(i64 %a0)
  %t2791 = and i64 %a0, -8
  %t2792 = inttoptr i64 %t2791 to ptr
  %t2793 = load i64, ptr %t2792
  %t2794 = inttoptr i64 %t2793 to ptr
  %t2795 = musttail call fastcc i64 %t2794(i64 %a0, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2795
}

define fastcc i64 @"scheme.base:code_712"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2796 = icmp eq i64 %argc, 0
  br i1 %t2796, label %argok727, label %arityerr726
arityerr726:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok727:
  %t2797 = ptrtoint ptr @"clo.scheme.base:code_714" to i64
  %t2798 = or i64 %t2797, 4
  %t2799 = and i64 %self, -8
  %t2800 = inttoptr i64 %t2799 to ptr
  %t2801 = getelementptr i64, ptr %t2800, i64 1
  %t2802 = load i64, ptr %t2801
  %t2803 = and i64 %self, -8
  %t2804 = inttoptr i64 %t2803 to ptr
  %t2805 = getelementptr i64, ptr %t2804, i64 2
  %t2806 = load i64, ptr %t2805
  %t2807 = load i64, ptr @"scheme.base:for-each"
  call void @rt_check_callable(i64 %t2807)
  %t2808 = and i64 %t2807, -8
  %t2809 = inttoptr i64 %t2808 to ptr
  %t2810 = load i64, ptr %t2809
  %t2811 = inttoptr i64 %t2810 to ptr
  %t2812 = musttail call fastcc i64 %t2811(i64 %t2807, i64 3, i64 %t2798, i64 %t2802, i64 %t2806, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2812
}

define fastcc i64 @"scheme.base:code_718"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2813 = icmp eq i64 %argc, 2
  br i1 %t2813, label %argok729, label %arityerr728
arityerr728:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok729:
  call void @rt_check_callable(i64 %a0)
  %t2814 = and i64 %a0, -8
  %t2815 = inttoptr i64 %t2814 to ptr
  %t2816 = load i64, ptr %t2815
  %t2817 = inttoptr i64 %t2816 to ptr
  %t2818 = musttail call fastcc i64 %t2817(i64 %a0, i64 2, i64 %a1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2818
}

define fastcc i64 @"scheme.base:code_716"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2819 = icmp eq i64 %argc, 0
  br i1 %t2819, label %argok731, label %arityerr730
arityerr730:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok731:
  %t2820 = ptrtoint ptr @"clo.scheme.base:code_718" to i64
  %t2821 = or i64 %t2820, 4
  %t2822 = and i64 %self, -8
  %t2823 = inttoptr i64 %t2822 to ptr
  %t2824 = getelementptr i64, ptr %t2823, i64 1
  %t2825 = load i64, ptr %t2824
  %t2826 = and i64 %self, -8
  %t2827 = inttoptr i64 %t2826 to ptr
  %t2828 = getelementptr i64, ptr %t2827, i64 2
  %t2829 = load i64, ptr %t2828
  %t2830 = load i64, ptr @"scheme.base:for-each"
  call void @rt_check_callable(i64 %t2830)
  %t2831 = and i64 %t2830, -8
  %t2832 = inttoptr i64 %t2831 to ptr
  %t2833 = load i64, ptr %t2832
  %t2834 = inttoptr i64 %t2833 to ptr
  %t2835 = musttail call fastcc i64 %t2834(i64 %t2830, i64 3, i64 %t2821, i64 %t2825, i64 %t2829, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2835
}

define fastcc i64 @"scheme.base:code:with-parameters"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2836 = icmp eq i64 %argc, 3
  br i1 %t2836, label %argok733, label %arityerr732
arityerr732:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.259)
  unreachable
argok733:
  %t2837 = ptrtoint ptr @"clo.scheme.base:code_710" to i64
  %t2838 = or i64 %t2837, 4
  %t2839 = load i64, ptr @"scheme.base:map"
  call void @rt_check_callable(i64 %t2839)
  %t2840 = and i64 %t2839, -8
  %t2841 = inttoptr i64 %t2840 to ptr
  %t2842 = load i64, ptr %t2841
  %t2843 = inttoptr i64 %t2842 to ptr
  %t2844 = call fastcc i64%t2843(i64 %t2839, i64 2, i64 %t2838, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2845 = call ptr @rt_alloc_words(i64 3)
  %t2846 = ptrtoint ptr %t2845 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_712" to i64), ptr %t2845
  %t2847 = getelementptr i64, ptr %t2845, i64 1
  store i64 %a0, ptr %t2847
  %t2848 = getelementptr i64, ptr %t2845, i64 2
  store i64 %a1, ptr %t2848
  %t2849 = or i64 %t2846, 4
  %t2850 = call ptr @rt_alloc_words(i64 3)
  %t2851 = ptrtoint ptr %t2850 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_716" to i64), ptr %t2850
  %t2852 = getelementptr i64, ptr %t2850, i64 1
  store i64 %a0, ptr %t2852
  %t2853 = getelementptr i64, ptr %t2850, i64 2
  store i64 %t2844, ptr %t2853
  %t2854 = or i64 %t2851, 4
  %t2855 = load i64, ptr @"emit.internal:dynamic-wind"
  %t2856 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t2855, i64 3, i64 %t2849, i64 %a2, i64 %t2854, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2856
}

define fastcc i64 @"scheme.base:code_726"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2860 = icmp eq i64 %argc, 2
  br i1 %t2860, label %argok735, label %arityerr734
arityerr734:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.261)
  unreachable
argok735:
  %t2861 = call i64 @rt_null_p(i64 %a0)
  %t2862 = icmp ne i64 %t2861, 1
  br i1 %t2862, label %then736, label %else737
then736:
  %t2863 = and i64 %self, -8
  %t2864 = inttoptr i64 %t2863 to ptr
  %t2865 = getelementptr i64, ptr %t2864, i64 1
  %t2866 = load i64, ptr %t2865
  ret i64 %t2866
else737:
  %t2867 = and i64 %self, -8
  %t2868 = inttoptr i64 %t2867 to ptr
  %t2869 = getelementptr i64, ptr %t2868, i64 1
  %t2870 = load i64, ptr %t2869
  %t2871 = call i64 @rt_car(i64 %a0)
  %t2872 = call i64 @rt_vector_set(i64 %t2870, i64 %a1, i64 %t2871)
  %t2873 = call i64 @rt_cdr(i64 %a0)
  %t2874 = or i64 %a1, 8
  %t2875 = and i64 %t2874, 7
  %t2876 = icmp eq i64 %t2875, 0
  br i1 %t2876, label %fixfast738, label %fixslow739
fixfast738:
  %t2877 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t2878 = extractvalue {i64, i1} %t2877, 0
  %t2879 = extractvalue {i64, i1} %t2877, 1
  br i1 %t2879, label %fixslow739, label %fixmerge740
fixslow739:
  %t2880 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge740
fixmerge740:
  %t2881 = phi i64 [ %t2878, %fixfast738 ], [ %t2880, %fixslow739 ]
  %t2882 = musttail call fastcc i64 @"scheme.base:code_726"(i64 %self, i64 2, i64 %t2873, i64 %t2881, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2882
}

define fastcc i64 @"scheme.base:code:list->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2883 = icmp eq i64 %argc, 1
  br i1 %t2883, label %argok742, label %arityerr741
arityerr741:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.263)
  unreachable
argok742:
  %t2884 = load i64, ptr @"scheme.base:length"
  call void @rt_check_callable(i64 %t2884)
  %t2885 = and i64 %t2884, -8
  %t2886 = inttoptr i64 %t2885 to ptr
  %t2887 = load i64, ptr %t2886
  %t2888 = inttoptr i64 %t2887 to ptr
  %t2889 = call fastcc i64%t2888(i64 %t2884, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2890 = call i64 @rt_make_vector(i64 %t2889, i64 0)
  %t2891 = call ptr @rt_alloc_words(i64 3)
  %t2892 = ptrtoint ptr %t2891 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_726" to i64), ptr %t2891
  %t2893 = or i64 %t2892, 4
  %t2894 = getelementptr i64, ptr %t2891, i64 1
  store i64 %t2890, ptr %t2894
  %t2895 = getelementptr i64, ptr %t2891, i64 2
  store i64 %t2893, ptr %t2895
  %t2896 = musttail call fastcc i64 @"scheme.base:code_726"(i64 %t2893, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2896
}

define fastcc i64 @"scheme.base:code:vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2900 = icmp sge i64 %argc, 0
  br i1 %t2900, label %argok744, label %arityerr743
arityerr743:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.265)
  unreachable
argok744:
  %t2901 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2901
  %t2902 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2902
  %t2903 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2903
  %t2904 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2904
  %t2905 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2905
  %t2906 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2906
  %t2907 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2907
  %t2908 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2908
  %t2909 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t2910 = load i64, ptr @"scheme.base:list->vector"
  call void @rt_check_callable(i64 %t2910)
  %t2911 = and i64 %t2910, -8
  %t2912 = inttoptr i64 %t2911 to ptr
  %t2913 = load i64, ptr %t2912
  %t2914 = inttoptr i64 %t2913 to ptr
  %t2915 = musttail call fastcc i64 %t2914(i64 %t2910, i64 1, i64 %t2909, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2915
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2916 = load i64, ptr @"scheme.base:list->vector"
  call void @rt_check_callable(i64 %t2916)
  %t2917 = and i64 %t2916, -8
  %t2918 = inttoptr i64 %t2917 to ptr
  %t2919 = load i64, ptr %t2918
  %t2920 = inttoptr i64 %t2919 to ptr
  %t2921 = musttail call fastcc i64 %t2920(i64 %t2916, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2921
}

define fastcc i64 @"scheme.base:code:bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2925 = icmp sge i64 %argc, 0
  br i1 %t2925, label %argok746, label %arityerr745
arityerr745:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.267)
  unreachable
argok746:
  %t2926 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2926
  %t2927 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2927
  %t2928 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2928
  %t2929 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2929
  %t2930 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2930
  %t2931 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2931
  %t2932 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2932
  %t2933 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2933
  %t2934 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t2935 = load i64, ptr @"emit.internal:list->bytevector"
  %t2936 = musttail call fastcc i64 @"emit.internal:code:list->bytevector"(i64 %t2935, i64 1, i64 %t2934, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2936
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2937 = load i64, ptr @"emit.internal:list->bytevector"
  %t2938 = musttail call fastcc i64 @"emit.internal:code:list->bytevector"(i64 %t2937, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2938
}

define fastcc i64 @"scheme.base:code:rng-start"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2942 = icmp eq i64 %argc, 1
  br i1 %t2942, label %argok748, label %arityerr747
arityerr747:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.269)
  unreachable
argok748:
  %t2943 = call i64 @rt_pair_p(i64 %a0)
  %t2944 = icmp ne i64 %t2943, 1
  br i1 %t2944, label %then749, label %else750
then749:
  %t2945 = call i64 @rt_car(i64 %a0)
  ret i64 %t2945
else750:
  ret i64 0
}

define fastcc i64 @"scheme.base:code:rng-end"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2949 = icmp eq i64 %argc, 2
  br i1 %t2949, label %argok752, label %arityerr751
arityerr751:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.271)
  unreachable
argok752:
  %t2950 = call i64 @rt_pair_p(i64 %a0)
  %t2951 = icmp ne i64 %t2950, 1
  br i1 %t2951, label %then753, label %else754
then753:
  %t2952 = call i64 @rt_cdr(i64 %a0)
  %t2953 = call i64 @rt_pair_p(i64 %t2952)
  br label %merge755
else754:
  br label %merge755
merge755:
  %t2954 = phi i64 [ %t2953, %then753 ], [ 1, %else754 ]
  %t2955 = icmp ne i64 %t2954, 1
  br i1 %t2955, label %then756, label %else757
then756:
  %t2956 = call i64 @rt_cdr(i64 %a0)
  %t2957 = call i64 @rt_car(i64 %t2956)
  ret i64 %t2957
else757:
  ret i64 %a1
}

define fastcc i64 @"scheme.base:code:rng-check"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2961 = icmp eq i64 %argc, 4
  br i1 %t2961, label %argok759, label %arityerr758
arityerr758:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.273)
  unreachable
argok759:
  %t2962 = or i64 0, %a1
  %t2963 = and i64 %t2962, 7
  %t2964 = icmp eq i64 %t2963, 0
  br i1 %t2964, label %fixfast760, label %fixslow761
fixfast760:
  %t2965 = icmp slt i64 0, %a1
  %t2966 = select i1 %t2965, i64 257, i64 1
  br label %fixmerge762
fixslow761:
  %t2967 = call i64 @rt_lt(i64 0, i64 %a1)
  br label %fixmerge762
fixmerge762:
  %t2968 = phi i64 [ %t2966, %fixfast760 ], [ %t2967, %fixslow761 ]
  %t2969 = icmp ne i64 %t2968, 1
  br i1 %t2969, label %then763, label %else764
then763:
  br label %merge765
else764:
  %t2970 = or i64 0, %a1
  %t2971 = and i64 %t2970, 7
  %t2972 = icmp eq i64 %t2971, 0
  br i1 %t2972, label %fixfast766, label %fixslow767
fixfast766:
  %t2973 = icmp eq i64 0, %a1
  %t2974 = select i1 %t2973, i64 257, i64 1
  br label %fixmerge768
fixslow767:
  %t2975 = call i64 @rt_num_eq(i64 0, i64 %a1)
  br label %fixmerge768
fixmerge768:
  %t2976 = phi i64 [ %t2974, %fixfast766 ], [ %t2975, %fixslow767 ]
  br label %merge765
merge765:
  %t2977 = phi i64 [ 257, %then763 ], [ %t2976, %fixmerge768 ]
  %t2978 = icmp ne i64 %t2977, 1
  br i1 %t2978, label %then769, label %else770
then769:
  %t2979 = or i64 %a1, %a2
  %t2980 = and i64 %t2979, 7
  %t2981 = icmp eq i64 %t2980, 0
  br i1 %t2981, label %fixfast772, label %fixslow773
fixfast772:
  %t2982 = icmp slt i64 %a1, %a2
  %t2983 = select i1 %t2982, i64 257, i64 1
  br label %fixmerge774
fixslow773:
  %t2984 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge774
fixmerge774:
  %t2985 = phi i64 [ %t2983, %fixfast772 ], [ %t2984, %fixslow773 ]
  %t2986 = icmp ne i64 %t2985, 1
  br i1 %t2986, label %then775, label %else776
then775:
  br label %merge777
else776:
  %t2987 = or i64 %a1, %a2
  %t2988 = and i64 %t2987, 7
  %t2989 = icmp eq i64 %t2988, 0
  br i1 %t2989, label %fixfast778, label %fixslow779
fixfast778:
  %t2990 = icmp eq i64 %a1, %a2
  %t2991 = select i1 %t2990, i64 257, i64 1
  br label %fixmerge780
fixslow779:
  %t2992 = call i64 @rt_num_eq(i64 %a1, i64 %a2)
  br label %fixmerge780
fixmerge780:
  %t2993 = phi i64 [ %t2991, %fixfast778 ], [ %t2992, %fixslow779 ]
  br label %merge777
merge777:
  %t2994 = phi i64 [ 257, %then775 ], [ %t2993, %fixmerge780 ]
  %t2995 = icmp ne i64 %t2994, 1
  br i1 %t2995, label %then781, label %else782
then781:
  %t2996 = or i64 %a2, %a3
  %t2997 = and i64 %t2996, 7
  %t2998 = icmp eq i64 %t2997, 0
  br i1 %t2998, label %fixfast784, label %fixslow785
fixfast784:
  %t2999 = icmp slt i64 %a2, %a3
  %t3000 = select i1 %t2999, i64 257, i64 1
  br label %fixmerge786
fixslow785:
  %t3001 = call i64 @rt_lt(i64 %a2, i64 %a3)
  br label %fixmerge786
fixmerge786:
  %t3002 = phi i64 [ %t3000, %fixfast784 ], [ %t3001, %fixslow785 ]
  %t3003 = icmp ne i64 %t3002, 1
  br i1 %t3003, label %then787, label %else788
then787:
  br label %merge789
else788:
  %t3004 = or i64 %a2, %a3
  %t3005 = and i64 %t3004, 7
  %t3006 = icmp eq i64 %t3005, 0
  br i1 %t3006, label %fixfast790, label %fixslow791
fixfast790:
  %t3007 = icmp eq i64 %a2, %a3
  %t3008 = select i1 %t3007, i64 257, i64 1
  br label %fixmerge792
fixslow791:
  %t3009 = call i64 @rt_num_eq(i64 %a2, i64 %a3)
  br label %fixmerge792
fixmerge792:
  %t3010 = phi i64 [ %t3008, %fixfast790 ], [ %t3009, %fixslow791 ]
  br label %merge789
merge789:
  %t3011 = phi i64 [ 257, %then787 ], [ %t3010, %fixmerge792 ]
  br label %merge783
else782:
  br label %merge783
merge783:
  %t3012 = phi i64 [ %t3011, %merge789 ], [ 1, %else782 ]
  br label %merge771
else770:
  br label %merge771
merge771:
  %t3013 = phi i64 [ %t3012, %merge783 ], [ 1, %else770 ]
  %t3014 = icmp ne i64 %t3013, 1
  br i1 %t3014, label %then793, label %else794
then793:
  ret i64 257
else794:
  %t3015 = call i64 @rt_make_string(ptr @.str.lit.274, i64 19)
  %t3016 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t3016)
  %t3017 = and i64 %t3016, -8
  %t3018 = inttoptr i64 %t3017 to ptr
  %t3019 = load i64, ptr %t3018
  %t3020 = inttoptr i64 %t3019 to ptr
  %t3021 = musttail call fastcc i64 %t3020(i64 %t3016, i64 5, i64 %t3015, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3021
}

define fastcc i64 @"scheme.base:code:assv"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3025 = icmp eq i64 %argc, 2
  br i1 %t3025, label %argok796, label %arityerr795
arityerr795:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.276)
  unreachable
argok796:
  %t3026 = call i64 @rt_null_p(i64 %a1)
  %t3027 = icmp ne i64 %t3026, 1
  br i1 %t3027, label %then797, label %else798
then797:
  ret i64 1
else798:
  %t3028 = call i64 @rt_car(i64 %a1)
  %t3029 = call i64 @rt_car(i64 %t3028)
  %t3030 = call i64 @rt_eqv_p(i64 %a0, i64 %t3029)
  %t3031 = icmp ne i64 %t3030, 1
  br i1 %t3031, label %then799, label %else800
then799:
  %t3032 = call i64 @rt_car(i64 %a1)
  ret i64 %t3032
else800:
  %t3033 = call i64 @rt_cdr(i64 %a1)
  %t3034 = load i64, ptr @"scheme.base:assv"
  call void @rt_check_callable(i64 %t3034)
  %t3035 = and i64 %t3034, -8
  %t3036 = inttoptr i64 %t3035 to ptr
  %t3037 = load i64, ptr %t3036
  %t3038 = inttoptr i64 %t3037 to ptr
  %t3039 = musttail call fastcc i64 %t3038(i64 %t3034, i64 2, i64 %a0, i64 %t3033, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3039
}

define fastcc i64 @"scheme.base:code_760"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3043 = icmp eq i64 %argc, 2
  br i1 %t3043, label %argok802, label %arityerr801
arityerr801:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.278)
  unreachable
argok802:
  %t3044 = call i64 @rt_pair_p(i64 %a1)
  %t3045 = icmp ne i64 %t3044, 1
  br i1 %t3045, label %then803, label %else804
then803:
  %t3046 = call i64 @rt_car(i64 %a1)
  %t3047 = call i64 @rt_cdr(i64 %a1)
  %t3048 = call i64 @rt_cons(i64 %t3046, i64 %t3047)
  %t3049 = call i64 @rt_set_cdr(i64 %a0, i64 %t3048)
  %t3050 = call i64 @rt_cdr(i64 %a1)
  %t3051 = musttail call fastcc i64 @"scheme.base:code_760"(i64 %self, i64 2, i64 %t3048, i64 %t3050, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3051
else804:
  %t3052 = and i64 %self, -8
  %t3053 = inttoptr i64 %t3052 to ptr
  %t3054 = getelementptr i64, ptr %t3053, i64 2
  %t3055 = load i64, ptr %t3054
  ret i64 %t3055
}

define fastcc i64 @"scheme.base:code:list-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3056 = icmp eq i64 %argc, 1
  br i1 %t3056, label %argok806, label %arityerr805
arityerr805:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.280)
  unreachable
argok806:
  %t3057 = call i64 @rt_pair_p(i64 %a0)
  %t3058 = icmp ne i64 %t3057, 1
  br i1 %t3058, label %then807, label %else808
then807:
  %t3059 = call i64 @rt_car(i64 %a0)
  %t3060 = call i64 @rt_cdr(i64 %a0)
  %t3061 = call i64 @rt_cons(i64 %t3059, i64 %t3060)
  %t3062 = call ptr @rt_alloc_words(i64 3)
  %t3063 = ptrtoint ptr %t3062 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_760" to i64), ptr %t3062
  %t3064 = or i64 %t3063, 4
  %t3065 = getelementptr i64, ptr %t3062, i64 1
  store i64 %t3064, ptr %t3065
  %t3066 = getelementptr i64, ptr %t3062, i64 2
  store i64 %t3061, ptr %t3066
  %t3067 = call i64 @rt_cdr(i64 %a0)
  %t3068 = musttail call fastcc i64 @"scheme.base:code_760"(i64 %t3064, i64 2, i64 %t3061, i64 %t3067, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3068
else808:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:boolean=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3072 = icmp sge i64 %argc, 2
  br i1 %t3072, label %argok810, label %arityerr809
arityerr809:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.282)
  unreachable
argok810:
  %t3073 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3073
  %t3074 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3074
  %t3075 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3075
  %t3076 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3076
  %t3077 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3077
  %t3078 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3078
  %t3079 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3079
  %t3080 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3080
  %t3081 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t3082 = call i64 @rt_cons(i64 %a1, i64 %t3081)
  %t3083 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3083)
  %t3084 = and i64 %t3083, -8
  %t3085 = inttoptr i64 %t3084 to ptr
  %t3086 = load i64, ptr %t3085
  %t3087 = inttoptr i64 %t3086 to ptr
  %t3088 = musttail call fastcc i64 %t3087(i64 %t3083, i64 2, i64 %a0, i64 %t3082, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3088
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cboolean=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3089 = call i64 @rt_cons(i64 %a1, i64 2)
  %t3090 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3090)
  %t3091 = and i64 %t3090, -8
  %t3092 = inttoptr i64 %t3091 to ptr
  %t3093 = load i64, ptr %t3092
  %t3094 = inttoptr i64 %t3093 to ptr
  %t3095 = musttail call fastcc i64 %t3094(i64 %t3090, i64 2, i64 %a0, i64 %t3089, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3095
}

define fastcc i64 @"scheme.base:code:symbol=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3099 = icmp sge i64 %argc, 2
  br i1 %t3099, label %argok812, label %arityerr811
arityerr811:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.284)
  unreachable
argok812:
  %t3100 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3100
  %t3101 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3101
  %t3102 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3102
  %t3103 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3103
  %t3104 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3104
  %t3105 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3105
  %t3106 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3106
  %t3107 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3107
  %t3108 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t3109 = call i64 @rt_cons(i64 %a1, i64 %t3108)
  %t3110 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3110)
  %t3111 = and i64 %t3110, -8
  %t3112 = inttoptr i64 %t3111 to ptr
  %t3113 = load i64, ptr %t3112
  %t3114 = inttoptr i64 %t3113 to ptr
  %t3115 = musttail call fastcc i64 %t3114(i64 %t3110, i64 2, i64 %a0, i64 %t3109, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3115
}

define fastcc i64 @"min-entry:$scheme.base$ccode$csymbol=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3116 = call i64 @rt_cons(i64 %a1, i64 2)
  %t3117 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3117)
  %t3118 = and i64 %t3117, -8
  %t3119 = inttoptr i64 %t3118 to ptr
  %t3120 = load i64, ptr %t3119
  %t3121 = inttoptr i64 %t3120 to ptr
  %t3122 = musttail call fastcc i64 %t3121(i64 %t3117, i64 2, i64 %a0, i64 %t3116, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3122
}

define fastcc i64 @"scheme.base:code:eqv-chain?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3126 = icmp eq i64 %argc, 2
  br i1 %t3126, label %argok814, label %arityerr813
arityerr813:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.286)
  unreachable
argok814:
  %t3127 = call i64 @rt_null_p(i64 %a1)
  %t3128 = icmp ne i64 %t3127, 1
  br i1 %t3128, label %then815, label %else816
then815:
  ret i64 257
else816:
  %t3129 = call i64 @rt_car(i64 %a1)
  %t3130 = call i64 @rt_eqv_p(i64 %a0, i64 %t3129)
  %t3131 = icmp ne i64 %t3130, 1
  br i1 %t3131, label %then817, label %else818
then817:
  %t3132 = call i64 @rt_car(i64 %a1)
  %t3133 = call i64 @rt_cdr(i64 %a1)
  %t3134 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3134)
  %t3135 = and i64 %t3134, -8
  %t3136 = inttoptr i64 %t3135 to ptr
  %t3137 = load i64, ptr %t3136
  %t3138 = inttoptr i64 %t3137 to ptr
  %t3139 = musttail call fastcc i64 %t3138(i64 %t3134, i64 2, i64 %t3132, i64 %t3133, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3139
else818:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_796"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3143 = icmp eq i64 %argc, 1
  br i1 %t3143, label %argok820, label %arityerr819
arityerr819:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.288)
  unreachable
argok820:
  %t3144 = and i64 %self, -8
  %t3145 = inttoptr i64 %t3144 to ptr
  %t3146 = getelementptr i64, ptr %t3145, i64 1
  %t3147 = load i64, ptr %t3146
  %t3148 = or i64 %a0, %t3147
  %t3149 = and i64 %t3148, 7
  %t3150 = icmp eq i64 %t3149, 0
  br i1 %t3150, label %fixfast821, label %fixslow822
fixfast821:
  %t3151 = icmp eq i64 %a0, %t3147
  %t3152 = select i1 %t3151, i64 257, i64 1
  br label %fixmerge823
fixslow822:
  %t3153 = call i64 @rt_num_eq(i64 %a0, i64 %t3147)
  br label %fixmerge823
fixmerge823:
  %t3154 = phi i64 [ %t3152, %fixfast821 ], [ %t3153, %fixslow822 ]
  %t3155 = icmp ne i64 %t3154, 1
  br i1 %t3155, label %then824, label %else825
then824:
  %t3156 = and i64 %self, -8
  %t3157 = inttoptr i64 %t3156 to ptr
  %t3158 = getelementptr i64, ptr %t3157, i64 2
  %t3159 = load i64, ptr %t3158
  %t3160 = or i64 %a0, %t3159
  %t3161 = and i64 %t3160, 7
  %t3162 = icmp eq i64 %t3161, 0
  br i1 %t3162, label %fixfast827, label %fixslow828
fixfast827:
  %t3163 = icmp eq i64 %a0, %t3159
  %t3164 = select i1 %t3163, i64 257, i64 1
  br label %fixmerge829
fixslow828:
  %t3165 = call i64 @rt_num_eq(i64 %a0, i64 %t3159)
  br label %fixmerge829
fixmerge829:
  %t3166 = phi i64 [ %t3164, %fixfast827 ], [ %t3165, %fixslow828 ]
  br label %merge826
else825:
  br label %merge826
merge826:
  %t3167 = phi i64 [ %t3166, %fixmerge829 ], [ 1, %else825 ]
  %t3168 = icmp ne i64 %t3167, 1
  br i1 %t3168, label %then830, label %else831
then830:
  ret i64 0
else831:
  %t3169 = and i64 %self, -8
  %t3170 = inttoptr i64 %t3169 to ptr
  %t3171 = getelementptr i64, ptr %t3170, i64 1
  %t3172 = load i64, ptr %t3171
  %t3173 = or i64 %a0, %t3172
  %t3174 = and i64 %t3173, 7
  %t3175 = icmp eq i64 %t3174, 0
  br i1 %t3175, label %fixfast832, label %fixslow833
fixfast832:
  %t3176 = icmp eq i64 %a0, %t3172
  %t3177 = select i1 %t3176, i64 257, i64 1
  br label %fixmerge834
fixslow833:
  %t3178 = call i64 @rt_num_eq(i64 %a0, i64 %t3172)
  br label %fixmerge834
fixmerge834:
  %t3179 = phi i64 [ %t3177, %fixfast832 ], [ %t3178, %fixslow833 ]
  %t3180 = icmp ne i64 %t3179, 1
  br i1 %t3180, label %then835, label %else836
then835:
  ret i64 -8
else836:
  %t3181 = and i64 %self, -8
  %t3182 = inttoptr i64 %t3181 to ptr
  %t3183 = getelementptr i64, ptr %t3182, i64 2
  %t3184 = load i64, ptr %t3183
  %t3185 = or i64 %a0, %t3184
  %t3186 = and i64 %t3185, 7
  %t3187 = icmp eq i64 %t3186, 0
  br i1 %t3187, label %fixfast837, label %fixslow838
fixfast837:
  %t3188 = icmp eq i64 %a0, %t3184
  %t3189 = select i1 %t3188, i64 257, i64 1
  br label %fixmerge839
fixslow838:
  %t3190 = call i64 @rt_num_eq(i64 %a0, i64 %t3184)
  br label %fixmerge839
fixmerge839:
  %t3191 = phi i64 [ %t3189, %fixfast837 ], [ %t3190, %fixslow838 ]
  %t3192 = icmp ne i64 %t3191, 1
  br i1 %t3192, label %then840, label %else841
then840:
  ret i64 8
else841:
  %t3193 = and i64 %self, -8
  %t3194 = inttoptr i64 %t3193 to ptr
  %t3195 = getelementptr i64, ptr %t3194, i64 3
  %t3196 = load i64, ptr %t3195
  %t3197 = call i64 @rt_string_ref(i64 %t3196, i64 %a0)
  %t3198 = call i64 @rt_char_to_integer(i64 %t3197)
  %t3199 = and i64 %self, -8
  %t3200 = inttoptr i64 %t3199 to ptr
  %t3201 = getelementptr i64, ptr %t3200, i64 4
  %t3202 = load i64, ptr %t3201
  %t3203 = call i64 @rt_string_ref(i64 %t3202, i64 %a0)
  %t3204 = call i64 @rt_char_to_integer(i64 %t3203)
  %t3205 = or i64 %t3198, %t3204
  %t3206 = and i64 %t3205, 7
  %t3207 = icmp eq i64 %t3206, 0
  br i1 %t3207, label %fixfast842, label %fixslow843
fixfast842:
  %t3208 = icmp slt i64 %t3198, %t3204
  %t3209 = select i1 %t3208, i64 257, i64 1
  br label %fixmerge844
fixslow843:
  %t3210 = call i64 @rt_lt(i64 %t3198, i64 %t3204)
  br label %fixmerge844
fixmerge844:
  %t3211 = phi i64 [ %t3209, %fixfast842 ], [ %t3210, %fixslow843 ]
  %t3212 = icmp ne i64 %t3211, 1
  br i1 %t3212, label %then845, label %else846
then845:
  ret i64 -8
else846:
  %t3213 = or i64 %t3204, %t3198
  %t3214 = and i64 %t3213, 7
  %t3215 = icmp eq i64 %t3214, 0
  br i1 %t3215, label %fixfast847, label %fixslow848
fixfast847:
  %t3216 = icmp slt i64 %t3204, %t3198
  %t3217 = select i1 %t3216, i64 257, i64 1
  br label %fixmerge849
fixslow848:
  %t3218 = call i64 @rt_lt(i64 %t3204, i64 %t3198)
  br label %fixmerge849
fixmerge849:
  %t3219 = phi i64 [ %t3217, %fixfast847 ], [ %t3218, %fixslow848 ]
  %t3220 = icmp ne i64 %t3219, 1
  br i1 %t3220, label %then850, label %else851
then850:
  ret i64 8
else851:
  %t3221 = or i64 %a0, 8
  %t3222 = and i64 %t3221, 7
  %t3223 = icmp eq i64 %t3222, 0
  br i1 %t3223, label %fixfast852, label %fixslow853
fixfast852:
  %t3224 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3225 = extractvalue {i64, i1} %t3224, 0
  %t3226 = extractvalue {i64, i1} %t3224, 1
  br i1 %t3226, label %fixslow853, label %fixmerge854
fixslow853:
  %t3227 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge854
fixmerge854:
  %t3228 = phi i64 [ %t3225, %fixfast852 ], [ %t3227, %fixslow853 ]
  %t3229 = musttail call fastcc i64 @"scheme.base:code_796"(i64 %self, i64 1, i64 %t3228, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3229
}

define fastcc i64 @"scheme.base:code:str-cmp"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3230 = icmp eq i64 %argc, 2
  br i1 %t3230, label %argok856, label %arityerr855
arityerr855:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.290)
  unreachable
argok856:
  %t3231 = call i64 @rt_string_length(i64 %a0)
  %t3232 = call i64 @rt_string_length(i64 %a1)
  %t3233 = call ptr @rt_alloc_words(i64 6)
  %t3234 = ptrtoint ptr %t3233 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_796" to i64), ptr %t3233
  %t3235 = or i64 %t3234, 4
  %t3236 = getelementptr i64, ptr %t3233, i64 1
  store i64 %t3231, ptr %t3236
  %t3237 = getelementptr i64, ptr %t3233, i64 2
  store i64 %t3232, ptr %t3237
  %t3238 = getelementptr i64, ptr %t3233, i64 3
  store i64 %a0, ptr %t3238
  %t3239 = getelementptr i64, ptr %t3233, i64 4
  store i64 %a1, ptr %t3239
  %t3240 = getelementptr i64, ptr %t3233, i64 5
  store i64 %t3235, ptr %t3240
  %t3241 = musttail call fastcc i64 @"scheme.base:code_796"(i64 %t3235, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3241
}

define fastcc i64 @"scheme.base:code:str-chain?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3245 = icmp eq i64 %argc, 3
  br i1 %t3245, label %argok858, label %arityerr857
arityerr857:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.292)
  unreachable
argok858:
  %t3246 = call i64 @rt_null_p(i64 %a2)
  %t3247 = icmp ne i64 %t3246, 1
  br i1 %t3247, label %then859, label %else860
then859:
  ret i64 257
else860:
  %t3248 = call i64 @rt_car(i64 %a2)
  call void @rt_check_callable(i64 %a0)
  %t3249 = and i64 %a0, -8
  %t3250 = inttoptr i64 %t3249 to ptr
  %t3251 = load i64, ptr %t3250
  %t3252 = inttoptr i64 %t3251 to ptr
  %t3253 = call fastcc i64%t3252(i64 %a0, i64 2, i64 %a1, i64 %t3248, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3254 = icmp ne i64 %t3253, 1
  br i1 %t3254, label %then861, label %else862
then861:
  %t3255 = call i64 @rt_car(i64 %a2)
  %t3256 = call i64 @rt_cdr(i64 %a2)
  %t3257 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3257)
  %t3258 = and i64 %t3257, -8
  %t3259 = inttoptr i64 %t3258 to ptr
  %t3260 = load i64, ptr %t3259
  %t3261 = inttoptr i64 %t3260 to ptr
  %t3262 = musttail call fastcc i64 %t3261(i64 %t3257, i64 3, i64 %a0, i64 %t3255, i64 %t3256, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3262
else862:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:str-chain-list?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3266 = icmp eq i64 %argc, 2
  br i1 %t3266, label %argok864, label %arityerr863
arityerr863:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.294)
  unreachable
argok864:
  %t3267 = call i64 @rt_null_p(i64 %a1)
  %t3268 = icmp ne i64 %t3267, 1
  br i1 %t3268, label %then865, label %else866
then865:
  ret i64 257
else866:
  %t3269 = call i64 @rt_car(i64 %a1)
  %t3270 = call i64 @rt_cdr(i64 %a1)
  %t3271 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3271)
  %t3272 = and i64 %t3271, -8
  %t3273 = inttoptr i64 %t3272 to ptr
  %t3274 = load i64, ptr %t3273
  %t3275 = inttoptr i64 %t3274 to ptr
  %t3276 = musttail call fastcc i64 %t3275(i64 %t3271, i64 3, i64 %a0, i64 %t3269, i64 %t3270, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3276
}

define fastcc i64 @"scheme.base:code_811"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3280 = icmp eq i64 %argc, 2
  br i1 %t3280, label %argok868, label %arityerr867
arityerr867:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok868:
  %t3281 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3281)
  %t3282 = and i64 %t3281, -8
  %t3283 = inttoptr i64 %t3282 to ptr
  %t3284 = load i64, ptr %t3283
  %t3285 = inttoptr i64 %t3284 to ptr
  %t3286 = call fastcc i64%t3285(i64 %t3281, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3287 = or i64 %t3286, 0
  %t3288 = and i64 %t3287, 7
  %t3289 = icmp eq i64 %t3288, 0
  br i1 %t3289, label %fixfast869, label %fixslow870
fixfast869:
  %t3290 = icmp slt i64 %t3286, 0
  %t3291 = select i1 %t3290, i64 257, i64 1
  br label %fixmerge871
fixslow870:
  %t3292 = call i64 @rt_lt(i64 %t3286, i64 0)
  br label %fixmerge871
fixmerge871:
  %t3293 = phi i64 [ %t3291, %fixfast869 ], [ %t3292, %fixslow870 ]
  ret i64 %t3293
}

define fastcc i64 @"scheme.base:code:string<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3294 = icmp sge i64 %argc, 0
  br i1 %t3294, label %argok873, label %arityerr872
arityerr872:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.296)
  unreachable
argok873:
  %t3295 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3295
  %t3296 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3296
  %t3297 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3297
  %t3298 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3298
  %t3299 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3299
  %t3300 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3300
  %t3301 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3301
  %t3302 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3302
  %t3303 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3304 = ptrtoint ptr @"clo.scheme.base:code_811" to i64
  %t3305 = or i64 %t3304, 4
  %t3306 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3306)
  %t3307 = and i64 %t3306, -8
  %t3308 = inttoptr i64 %t3307 to ptr
  %t3309 = load i64, ptr %t3308
  %t3310 = inttoptr i64 %t3309 to ptr
  %t3311 = musttail call fastcc i64 %t3310(i64 %t3306, i64 2, i64 %t3305, i64 %t3303, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3311
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3312 = ptrtoint ptr @"clo.scheme.base:code_811" to i64
  %t3313 = or i64 %t3312, 4
  %t3314 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3314)
  %t3315 = and i64 %t3314, -8
  %t3316 = inttoptr i64 %t3315 to ptr
  %t3317 = load i64, ptr %t3316
  %t3318 = inttoptr i64 %t3317 to ptr
  %t3319 = musttail call fastcc i64 %t3318(i64 %t3314, i64 2, i64 %t3313, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3319
}

define fastcc i64 @"scheme.base:code_819"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3323 = icmp eq i64 %argc, 2
  br i1 %t3323, label %argok875, label %arityerr874
arityerr874:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok875:
  %t3324 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3324)
  %t3325 = and i64 %t3324, -8
  %t3326 = inttoptr i64 %t3325 to ptr
  %t3327 = load i64, ptr %t3326
  %t3328 = inttoptr i64 %t3327 to ptr
  %t3329 = call fastcc i64%t3328(i64 %t3324, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3330 = or i64 0, %t3329
  %t3331 = and i64 %t3330, 7
  %t3332 = icmp eq i64 %t3331, 0
  br i1 %t3332, label %fixfast876, label %fixslow877
fixfast876:
  %t3333 = icmp slt i64 0, %t3329
  %t3334 = select i1 %t3333, i64 257, i64 1
  br label %fixmerge878
fixslow877:
  %t3335 = call i64 @rt_lt(i64 0, i64 %t3329)
  br label %fixmerge878
fixmerge878:
  %t3336 = phi i64 [ %t3334, %fixfast876 ], [ %t3335, %fixslow877 ]
  ret i64 %t3336
}

define fastcc i64 @"scheme.base:code:string>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3337 = icmp sge i64 %argc, 0
  br i1 %t3337, label %argok880, label %arityerr879
arityerr879:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.298)
  unreachable
argok880:
  %t3338 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3338
  %t3339 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3339
  %t3340 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3340
  %t3341 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3341
  %t3342 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3342
  %t3343 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3343
  %t3344 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3344
  %t3345 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3345
  %t3346 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3347 = ptrtoint ptr @"clo.scheme.base:code_819" to i64
  %t3348 = or i64 %t3347, 4
  %t3349 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3349)
  %t3350 = and i64 %t3349, -8
  %t3351 = inttoptr i64 %t3350 to ptr
  %t3352 = load i64, ptr %t3351
  %t3353 = inttoptr i64 %t3352 to ptr
  %t3354 = musttail call fastcc i64 %t3353(i64 %t3349, i64 2, i64 %t3348, i64 %t3346, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3354
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3355 = ptrtoint ptr @"clo.scheme.base:code_819" to i64
  %t3356 = or i64 %t3355, 4
  %t3357 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3357)
  %t3358 = and i64 %t3357, -8
  %t3359 = inttoptr i64 %t3358 to ptr
  %t3360 = load i64, ptr %t3359
  %t3361 = inttoptr i64 %t3360 to ptr
  %t3362 = musttail call fastcc i64 %t3361(i64 %t3357, i64 2, i64 %t3356, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3362
}

define fastcc i64 @"scheme.base:code_827"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3366 = icmp eq i64 %argc, 2
  br i1 %t3366, label %argok882, label %arityerr881
arityerr881:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok882:
  %t3367 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3367)
  %t3368 = and i64 %t3367, -8
  %t3369 = inttoptr i64 %t3368 to ptr
  %t3370 = load i64, ptr %t3369
  %t3371 = inttoptr i64 %t3370 to ptr
  %t3372 = call fastcc i64%t3371(i64 %t3367, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3373 = or i64 0, %t3372
  %t3374 = and i64 %t3373, 7
  %t3375 = icmp eq i64 %t3374, 0
  br i1 %t3375, label %fixfast883, label %fixslow884
fixfast883:
  %t3376 = icmp slt i64 0, %t3372
  %t3377 = select i1 %t3376, i64 257, i64 1
  br label %fixmerge885
fixslow884:
  %t3378 = call i64 @rt_lt(i64 0, i64 %t3372)
  br label %fixmerge885
fixmerge885:
  %t3379 = phi i64 [ %t3377, %fixfast883 ], [ %t3378, %fixslow884 ]
  %t3380 = call i64 @rt_not(i64 %t3379)
  ret i64 %t3380
}

define fastcc i64 @"scheme.base:code:string<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3381 = icmp sge i64 %argc, 0
  br i1 %t3381, label %argok887, label %arityerr886
arityerr886:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.300)
  unreachable
argok887:
  %t3382 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3382
  %t3383 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3383
  %t3384 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3384
  %t3385 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3385
  %t3386 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3386
  %t3387 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3387
  %t3388 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3388
  %t3389 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3389
  %t3390 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3391 = ptrtoint ptr @"clo.scheme.base:code_827" to i64
  %t3392 = or i64 %t3391, 4
  %t3393 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3393)
  %t3394 = and i64 %t3393, -8
  %t3395 = inttoptr i64 %t3394 to ptr
  %t3396 = load i64, ptr %t3395
  %t3397 = inttoptr i64 %t3396 to ptr
  %t3398 = musttail call fastcc i64 %t3397(i64 %t3393, i64 2, i64 %t3392, i64 %t3390, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3398
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3399 = ptrtoint ptr @"clo.scheme.base:code_827" to i64
  %t3400 = or i64 %t3399, 4
  %t3401 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3401)
  %t3402 = and i64 %t3401, -8
  %t3403 = inttoptr i64 %t3402 to ptr
  %t3404 = load i64, ptr %t3403
  %t3405 = inttoptr i64 %t3404 to ptr
  %t3406 = musttail call fastcc i64 %t3405(i64 %t3401, i64 2, i64 %t3400, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3406
}

define fastcc i64 @"scheme.base:code_835"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3410 = icmp eq i64 %argc, 2
  br i1 %t3410, label %argok889, label %arityerr888
arityerr888:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok889:
  %t3411 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3411)
  %t3412 = and i64 %t3411, -8
  %t3413 = inttoptr i64 %t3412 to ptr
  %t3414 = load i64, ptr %t3413
  %t3415 = inttoptr i64 %t3414 to ptr
  %t3416 = call fastcc i64%t3415(i64 %t3411, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3417 = or i64 %t3416, 0
  %t3418 = and i64 %t3417, 7
  %t3419 = icmp eq i64 %t3418, 0
  br i1 %t3419, label %fixfast890, label %fixslow891
fixfast890:
  %t3420 = icmp slt i64 %t3416, 0
  %t3421 = select i1 %t3420, i64 257, i64 1
  br label %fixmerge892
fixslow891:
  %t3422 = call i64 @rt_lt(i64 %t3416, i64 0)
  br label %fixmerge892
fixmerge892:
  %t3423 = phi i64 [ %t3421, %fixfast890 ], [ %t3422, %fixslow891 ]
  %t3424 = call i64 @rt_not(i64 %t3423)
  ret i64 %t3424
}

define fastcc i64 @"scheme.base:code:string>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3425 = icmp sge i64 %argc, 0
  br i1 %t3425, label %argok894, label %arityerr893
arityerr893:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.302)
  unreachable
argok894:
  %t3426 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3426
  %t3427 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3427
  %t3428 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3428
  %t3429 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3429
  %t3430 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3430
  %t3431 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3431
  %t3432 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3432
  %t3433 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3433
  %t3434 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3435 = ptrtoint ptr @"clo.scheme.base:code_835" to i64
  %t3436 = or i64 %t3435, 4
  %t3437 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3437)
  %t3438 = and i64 %t3437, -8
  %t3439 = inttoptr i64 %t3438 to ptr
  %t3440 = load i64, ptr %t3439
  %t3441 = inttoptr i64 %t3440 to ptr
  %t3442 = musttail call fastcc i64 %t3441(i64 %t3437, i64 2, i64 %t3436, i64 %t3434, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3442
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3443 = ptrtoint ptr @"clo.scheme.base:code_835" to i64
  %t3444 = or i64 %t3443, 4
  %t3445 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3445)
  %t3446 = and i64 %t3445, -8
  %t3447 = inttoptr i64 %t3446 to ptr
  %t3448 = load i64, ptr %t3447
  %t3449 = inttoptr i64 %t3448 to ptr
  %t3450 = musttail call fastcc i64 %t3449(i64 %t3445, i64 2, i64 %t3444, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3450
}

define fastcc i64 @"scheme.base:code_848"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3454 = icmp eq i64 %argc, 2
  br i1 %t3454, label %argok896, label %arityerr895
arityerr895:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.304)
  unreachable
argok896:
  %t3455 = and i64 %self, -8
  %t3456 = inttoptr i64 %t3455 to ptr
  %t3457 = getelementptr i64, ptr %t3456, i64 1
  %t3458 = load i64, ptr %t3457
  %t3459 = or i64 %a0, %t3458
  %t3460 = and i64 %t3459, 7
  %t3461 = icmp eq i64 %t3460, 0
  br i1 %t3461, label %fixfast897, label %fixslow898
fixfast897:
  %t3462 = icmp slt i64 %a0, %t3458
  %t3463 = select i1 %t3462, i64 257, i64 1
  br label %fixmerge899
fixslow898:
  %t3464 = call i64 @rt_lt(i64 %a0, i64 %t3458)
  br label %fixmerge899
fixmerge899:
  %t3465 = phi i64 [ %t3463, %fixfast897 ], [ %t3464, %fixslow898 ]
  %t3466 = icmp ne i64 %t3465, 1
  br i1 %t3466, label %then900, label %else901
then900:
  ret i64 %a1
else901:
  %t3467 = or i64 %a0, 8
  %t3468 = and i64 %t3467, 7
  %t3469 = icmp eq i64 %t3468, 0
  br i1 %t3469, label %fixfast902, label %fixslow903
fixfast902:
  %t3470 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t3471 = extractvalue {i64, i1} %t3470, 0
  %t3472 = extractvalue {i64, i1} %t3470, 1
  br i1 %t3472, label %fixslow903, label %fixmerge904
fixslow903:
  %t3473 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge904
fixmerge904:
  %t3474 = phi i64 [ %t3471, %fixfast902 ], [ %t3473, %fixslow903 ]
  %t3475 = and i64 %self, -8
  %t3476 = inttoptr i64 %t3475 to ptr
  %t3477 = getelementptr i64, ptr %t3476, i64 3
  %t3478 = load i64, ptr %t3477
  %t3479 = call i64 @rt_vector_ref(i64 %t3478, i64 %a0)
  %t3480 = call i64 @rt_cons(i64 %t3479, i64 %a1)
  %t3481 = musttail call fastcc i64 @"scheme.base:code_848"(i64 %self, i64 2, i64 %t3474, i64 %t3480, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3481
}

define fastcc i64 @"scheme.base:code:vector->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3482 = icmp sge i64 %argc, 1
  br i1 %t3482, label %argok906, label %arityerr905
arityerr905:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.306)
  unreachable
argok906:
  %t3483 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3483
  %t3484 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3484
  %t3485 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3485
  %t3486 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3486
  %t3487 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3487
  %t3488 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3488
  %t3489 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3489
  %t3490 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3490
  %t3491 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t3492 = call i64 @rt_vector_length(i64 %a0)
  %t3493 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3493)
  %t3494 = and i64 %t3493, -8
  %t3495 = inttoptr i64 %t3494 to ptr
  %t3496 = load i64, ptr %t3495
  %t3497 = inttoptr i64 %t3496 to ptr
  %t3498 = call fastcc i64%t3497(i64 %t3493, i64 1, i64 %t3491, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3499 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3499)
  %t3500 = and i64 %t3499, -8
  %t3501 = inttoptr i64 %t3500 to ptr
  %t3502 = load i64, ptr %t3501
  %t3503 = inttoptr i64 %t3502 to ptr
  %t3504 = call fastcc i64%t3503(i64 %t3499, i64 2, i64 %t3491, i64 %t3492, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3505 = load i64, ptr @.sym.slot.308
  %t3506 = icmp eq i64 %t3505, 0
  br i1 %t3506, label %intern907, label %interned908
intern907:
  %t3507 = call i64 @rt_intern(ptr @.str.sym.307)
  store i64 %t3507, ptr @.sym.slot.308
  br label %interned908
interned908:
  %t3508 = phi i64 [ %t3505, %argok906 ], [ %t3507, %intern907 ]
  %t3509 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3509)
  %t3510 = and i64 %t3509, -8
  %t3511 = inttoptr i64 %t3510 to ptr
  %t3512 = load i64, ptr %t3511
  %t3513 = inttoptr i64 %t3512 to ptr
  %t3514 = call fastcc i64%t3513(i64 %t3509, i64 4, i64 %t3508, i64 %t3498, i64 %t3504, i64 %t3492, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3515 = call ptr @rt_alloc_words(i64 4)
  %t3516 = ptrtoint ptr %t3515 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_848" to i64), ptr %t3515
  %t3517 = or i64 %t3516, 4
  %t3518 = getelementptr i64, ptr %t3515, i64 1
  store i64 %t3498, ptr %t3518
  %t3519 = getelementptr i64, ptr %t3515, i64 2
  store i64 %t3517, ptr %t3519
  %t3520 = getelementptr i64, ptr %t3515, i64 3
  store i64 %a0, ptr %t3520
  %t3521 = or i64 %t3504, 8
  %t3522 = and i64 %t3521, 7
  %t3523 = icmp eq i64 %t3522, 0
  br i1 %t3523, label %fixfast909, label %fixslow910
fixfast909:
  %t3524 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3504, i64 8)
  %t3525 = extractvalue {i64, i1} %t3524, 0
  %t3526 = extractvalue {i64, i1} %t3524, 1
  br i1 %t3526, label %fixslow910, label %fixmerge911
fixslow910:
  %t3527 = call i64 @rt_sub(i64 %t3504, i64 8)
  br label %fixmerge911
fixmerge911:
  %t3528 = phi i64 [ %t3525, %fixfast909 ], [ %t3527, %fixslow910 ]
  %t3529 = musttail call fastcc i64 @"scheme.base:code_848"(i64 %t3517, i64 2, i64 %t3528, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3529
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3530 = call i64 @rt_vector_length(i64 %a0)
  %t3531 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3531)
  %t3532 = and i64 %t3531, -8
  %t3533 = inttoptr i64 %t3532 to ptr
  %t3534 = load i64, ptr %t3533
  %t3535 = inttoptr i64 %t3534 to ptr
  %t3536 = call fastcc i64%t3535(i64 %t3531, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3537 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3537)
  %t3538 = and i64 %t3537, -8
  %t3539 = inttoptr i64 %t3538 to ptr
  %t3540 = load i64, ptr %t3539
  %t3541 = inttoptr i64 %t3540 to ptr
  %t3542 = call fastcc i64%t3541(i64 %t3537, i64 2, i64 2, i64 %t3530, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3543 = load i64, ptr @.sym.slot.308
  %t3544 = icmp eq i64 %t3543, 0
  br i1 %t3544, label %intern912, label %interned913
intern912:
  %t3545 = call i64 @rt_intern(ptr @.str.sym.307)
  store i64 %t3545, ptr @.sym.slot.308
  br label %interned913
interned913:
  %t3546 = phi i64 [ %t3543, %entry ], [ %t3545, %intern912 ]
  %t3547 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3547)
  %t3548 = and i64 %t3547, -8
  %t3549 = inttoptr i64 %t3548 to ptr
  %t3550 = load i64, ptr %t3549
  %t3551 = inttoptr i64 %t3550 to ptr
  %t3552 = call fastcc i64%t3551(i64 %t3547, i64 4, i64 %t3546, i64 %t3536, i64 %t3542, i64 %t3530, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3553 = call ptr @rt_alloc_words(i64 4)
  %t3554 = ptrtoint ptr %t3553 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_848" to i64), ptr %t3553
  %t3555 = or i64 %t3554, 4
  %t3556 = getelementptr i64, ptr %t3553, i64 1
  store i64 %t3536, ptr %t3556
  %t3557 = getelementptr i64, ptr %t3553, i64 2
  store i64 %t3555, ptr %t3557
  %t3558 = getelementptr i64, ptr %t3553, i64 3
  store i64 %a0, ptr %t3558
  %t3559 = or i64 %t3542, 8
  %t3560 = and i64 %t3559, 7
  %t3561 = icmp eq i64 %t3560, 0
  br i1 %t3561, label %fixfast914, label %fixslow915
fixfast914:
  %t3562 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3542, i64 8)
  %t3563 = extractvalue {i64, i1} %t3562, 0
  %t3564 = extractvalue {i64, i1} %t3562, 1
  br i1 %t3564, label %fixslow915, label %fixmerge916
fixslow915:
  %t3565 = call i64 @rt_sub(i64 %t3542, i64 8)
  br label %fixmerge916
fixmerge916:
  %t3566 = phi i64 [ %t3563, %fixfast914 ], [ %t3565, %fixslow915 ]
  %t3567 = musttail call fastcc i64 @"scheme.base:code_848"(i64 %t3555, i64 2, i64 %t3566, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3567
}

define fastcc i64 @"scheme.base:code_861"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3571 = icmp eq i64 %argc, 1
  br i1 %t3571, label %argok918, label %arityerr917
arityerr917:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.310)
  unreachable
argok918:
  %t3572 = and i64 %self, -8
  %t3573 = inttoptr i64 %t3572 to ptr
  %t3574 = getelementptr i64, ptr %t3573, i64 1
  %t3575 = load i64, ptr %t3574
  %t3576 = or i64 %a0, %t3575
  %t3577 = and i64 %t3576, 7
  %t3578 = icmp eq i64 %t3577, 0
  br i1 %t3578, label %fixfast919, label %fixslow920
fixfast919:
  %t3579 = icmp eq i64 %a0, %t3575
  %t3580 = select i1 %t3579, i64 257, i64 1
  br label %fixmerge921
fixslow920:
  %t3581 = call i64 @rt_num_eq(i64 %a0, i64 %t3575)
  br label %fixmerge921
fixmerge921:
  %t3582 = phi i64 [ %t3580, %fixfast919 ], [ %t3581, %fixslow920 ]
  %t3583 = icmp ne i64 %t3582, 1
  br i1 %t3583, label %then922, label %else923
then922:
  %t3584 = and i64 %self, -8
  %t3585 = inttoptr i64 %t3584 to ptr
  %t3586 = getelementptr i64, ptr %t3585, i64 2
  %t3587 = load i64, ptr %t3586
  ret i64 %t3587
else923:
  %t3588 = and i64 %self, -8
  %t3589 = inttoptr i64 %t3588 to ptr
  %t3590 = getelementptr i64, ptr %t3589, i64 2
  %t3591 = load i64, ptr %t3590
  %t3592 = and i64 %self, -8
  %t3593 = inttoptr i64 %t3592 to ptr
  %t3594 = getelementptr i64, ptr %t3593, i64 3
  %t3595 = load i64, ptr %t3594
  %t3596 = or i64 %a0, %t3595
  %t3597 = and i64 %t3596, 7
  %t3598 = icmp eq i64 %t3597, 0
  br i1 %t3598, label %fixfast924, label %fixslow925
fixfast924:
  %t3599 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t3595)
  %t3600 = extractvalue {i64, i1} %t3599, 0
  %t3601 = extractvalue {i64, i1} %t3599, 1
  br i1 %t3601, label %fixslow925, label %fixmerge926
fixslow925:
  %t3602 = call i64 @rt_sub(i64 %a0, i64 %t3595)
  br label %fixmerge926
fixmerge926:
  %t3603 = phi i64 [ %t3600, %fixfast924 ], [ %t3602, %fixslow925 ]
  %t3604 = and i64 %self, -8
  %t3605 = inttoptr i64 %t3604 to ptr
  %t3606 = getelementptr i64, ptr %t3605, i64 4
  %t3607 = load i64, ptr %t3606
  %t3608 = call i64 @rt_vector_ref(i64 %t3607, i64 %a0)
  %t3609 = call i64 @rt_vector_set(i64 %t3591, i64 %t3603, i64 %t3608)
  %t3610 = or i64 %a0, 8
  %t3611 = and i64 %t3610, 7
  %t3612 = icmp eq i64 %t3611, 0
  br i1 %t3612, label %fixfast927, label %fixslow928
fixfast927:
  %t3613 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3614 = extractvalue {i64, i1} %t3613, 0
  %t3615 = extractvalue {i64, i1} %t3613, 1
  br i1 %t3615, label %fixslow928, label %fixmerge929
fixslow928:
  %t3616 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge929
fixmerge929:
  %t3617 = phi i64 [ %t3614, %fixfast927 ], [ %t3616, %fixslow928 ]
  %t3618 = musttail call fastcc i64 @"scheme.base:code_861"(i64 %self, i64 1, i64 %t3617, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3618
}

define fastcc i64 @"scheme.base:code:vector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3619 = icmp sge i64 %argc, 1
  br i1 %t3619, label %argok931, label %arityerr930
arityerr930:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.312)
  unreachable
argok931:
  %t3620 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3620
  %t3621 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3621
  %t3622 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3622
  %t3623 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3623
  %t3624 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3624
  %t3625 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3625
  %t3626 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3626
  %t3627 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3627
  %t3628 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t3629 = call i64 @rt_vector_length(i64 %a0)
  %t3630 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3630)
  %t3631 = and i64 %t3630, -8
  %t3632 = inttoptr i64 %t3631 to ptr
  %t3633 = load i64, ptr %t3632
  %t3634 = inttoptr i64 %t3633 to ptr
  %t3635 = call fastcc i64%t3634(i64 %t3630, i64 1, i64 %t3628, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3636 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3636)
  %t3637 = and i64 %t3636, -8
  %t3638 = inttoptr i64 %t3637 to ptr
  %t3639 = load i64, ptr %t3638
  %t3640 = inttoptr i64 %t3639 to ptr
  %t3641 = call fastcc i64%t3640(i64 %t3636, i64 2, i64 %t3628, i64 %t3629, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3642 = load i64, ptr @.sym.slot.314
  %t3643 = icmp eq i64 %t3642, 0
  br i1 %t3643, label %intern932, label %interned933
intern932:
  %t3644 = call i64 @rt_intern(ptr @.str.sym.313)
  store i64 %t3644, ptr @.sym.slot.314
  br label %interned933
interned933:
  %t3645 = phi i64 [ %t3642, %argok931 ], [ %t3644, %intern932 ]
  %t3646 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3646)
  %t3647 = and i64 %t3646, -8
  %t3648 = inttoptr i64 %t3647 to ptr
  %t3649 = load i64, ptr %t3648
  %t3650 = inttoptr i64 %t3649 to ptr
  %t3651 = call fastcc i64%t3650(i64 %t3646, i64 4, i64 %t3645, i64 %t3635, i64 %t3641, i64 %t3629, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3652 = or i64 %t3641, %t3635
  %t3653 = and i64 %t3652, 7
  %t3654 = icmp eq i64 %t3653, 0
  br i1 %t3654, label %fixfast934, label %fixslow935
fixfast934:
  %t3655 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3641, i64 %t3635)
  %t3656 = extractvalue {i64, i1} %t3655, 0
  %t3657 = extractvalue {i64, i1} %t3655, 1
  br i1 %t3657, label %fixslow935, label %fixmerge936
fixslow935:
  %t3658 = call i64 @rt_sub(i64 %t3641, i64 %t3635)
  br label %fixmerge936
fixmerge936:
  %t3659 = phi i64 [ %t3656, %fixfast934 ], [ %t3658, %fixslow935 ]
  %t3660 = call i64 @rt_make_vector(i64 %t3659, i64 0)
  %t3661 = call ptr @rt_alloc_words(i64 6)
  %t3662 = ptrtoint ptr %t3661 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_861" to i64), ptr %t3661
  %t3663 = or i64 %t3662, 4
  %t3664 = getelementptr i64, ptr %t3661, i64 1
  store i64 %t3641, ptr %t3664
  %t3665 = getelementptr i64, ptr %t3661, i64 2
  store i64 %t3660, ptr %t3665
  %t3666 = getelementptr i64, ptr %t3661, i64 3
  store i64 %t3635, ptr %t3666
  %t3667 = getelementptr i64, ptr %t3661, i64 4
  store i64 %a0, ptr %t3667
  %t3668 = getelementptr i64, ptr %t3661, i64 5
  store i64 %t3663, ptr %t3668
  %t3669 = musttail call fastcc i64 @"scheme.base:code_861"(i64 %t3663, i64 1, i64 %t3635, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3669
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3670 = call i64 @rt_vector_length(i64 %a0)
  %t3671 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3671)
  %t3672 = and i64 %t3671, -8
  %t3673 = inttoptr i64 %t3672 to ptr
  %t3674 = load i64, ptr %t3673
  %t3675 = inttoptr i64 %t3674 to ptr
  %t3676 = call fastcc i64%t3675(i64 %t3671, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3677 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3677)
  %t3678 = and i64 %t3677, -8
  %t3679 = inttoptr i64 %t3678 to ptr
  %t3680 = load i64, ptr %t3679
  %t3681 = inttoptr i64 %t3680 to ptr
  %t3682 = call fastcc i64%t3681(i64 %t3677, i64 2, i64 2, i64 %t3670, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3683 = load i64, ptr @.sym.slot.314
  %t3684 = icmp eq i64 %t3683, 0
  br i1 %t3684, label %intern937, label %interned938
intern937:
  %t3685 = call i64 @rt_intern(ptr @.str.sym.313)
  store i64 %t3685, ptr @.sym.slot.314
  br label %interned938
interned938:
  %t3686 = phi i64 [ %t3683, %entry ], [ %t3685, %intern937 ]
  %t3687 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3687)
  %t3688 = and i64 %t3687, -8
  %t3689 = inttoptr i64 %t3688 to ptr
  %t3690 = load i64, ptr %t3689
  %t3691 = inttoptr i64 %t3690 to ptr
  %t3692 = call fastcc i64%t3691(i64 %t3687, i64 4, i64 %t3686, i64 %t3676, i64 %t3682, i64 %t3670, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3693 = or i64 %t3682, %t3676
  %t3694 = and i64 %t3693, 7
  %t3695 = icmp eq i64 %t3694, 0
  br i1 %t3695, label %fixfast939, label %fixslow940
fixfast939:
  %t3696 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3682, i64 %t3676)
  %t3697 = extractvalue {i64, i1} %t3696, 0
  %t3698 = extractvalue {i64, i1} %t3696, 1
  br i1 %t3698, label %fixslow940, label %fixmerge941
fixslow940:
  %t3699 = call i64 @rt_sub(i64 %t3682, i64 %t3676)
  br label %fixmerge941
fixmerge941:
  %t3700 = phi i64 [ %t3697, %fixfast939 ], [ %t3699, %fixslow940 ]
  %t3701 = call i64 @rt_make_vector(i64 %t3700, i64 0)
  %t3702 = call ptr @rt_alloc_words(i64 6)
  %t3703 = ptrtoint ptr %t3702 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_861" to i64), ptr %t3702
  %t3704 = or i64 %t3703, 4
  %t3705 = getelementptr i64, ptr %t3702, i64 1
  store i64 %t3682, ptr %t3705
  %t3706 = getelementptr i64, ptr %t3702, i64 2
  store i64 %t3701, ptr %t3706
  %t3707 = getelementptr i64, ptr %t3702, i64 3
  store i64 %t3676, ptr %t3707
  %t3708 = getelementptr i64, ptr %t3702, i64 4
  store i64 %a0, ptr %t3708
  %t3709 = getelementptr i64, ptr %t3702, i64 5
  store i64 %t3704, ptr %t3709
  %t3710 = musttail call fastcc i64 @"scheme.base:code_861"(i64 %t3704, i64 1, i64 %t3676, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3710
}

define fastcc i64 @"scheme.base:code_877"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3714 = icmp eq i64 %argc, 1
  br i1 %t3714, label %argok943, label %arityerr942
arityerr942:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.316)
  unreachable
argok943:
  %t3715 = and i64 %self, -8
  %t3716 = inttoptr i64 %t3715 to ptr
  %t3717 = getelementptr i64, ptr %t3716, i64 1
  %t3718 = load i64, ptr %t3717
  %t3719 = or i64 %a0, %t3718
  %t3720 = and i64 %t3719, 7
  %t3721 = icmp eq i64 %t3720, 0
  br i1 %t3721, label %fixfast944, label %fixslow945
fixfast944:
  %t3722 = icmp eq i64 %a0, %t3718
  %t3723 = select i1 %t3722, i64 257, i64 1
  br label %fixmerge946
fixslow945:
  %t3724 = call i64 @rt_num_eq(i64 %a0, i64 %t3718)
  br label %fixmerge946
fixmerge946:
  %t3725 = phi i64 [ %t3723, %fixfast944 ], [ %t3724, %fixslow945 ]
  %t3726 = icmp ne i64 %t3725, 1
  br i1 %t3726, label %then947, label %else948
then947:
  %t3727 = and i64 %self, -8
  %t3728 = inttoptr i64 %t3727 to ptr
  %t3729 = getelementptr i64, ptr %t3728, i64 3
  %t3730 = load i64, ptr %t3729
  %t3731 = call i64 @rt_cdr(i64 %t3730)
  %t3732 = and i64 %self, -8
  %t3733 = inttoptr i64 %t3732 to ptr
  %t3734 = getelementptr i64, ptr %t3733, i64 4
  %t3735 = load i64, ptr %t3734
  %t3736 = and i64 %self, -8
  %t3737 = inttoptr i64 %t3736 to ptr
  %t3738 = getelementptr i64, ptr %t3737, i64 1
  %t3739 = load i64, ptr %t3738
  %t3740 = or i64 %t3735, %t3739
  %t3741 = and i64 %t3740, 7
  %t3742 = icmp eq i64 %t3741, 0
  br i1 %t3742, label %fixfast949, label %fixslow950
fixfast949:
  %t3743 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3735, i64 %t3739)
  %t3744 = extractvalue {i64, i1} %t3743, 0
  %t3745 = extractvalue {i64, i1} %t3743, 1
  br i1 %t3745, label %fixslow950, label %fixmerge951
fixslow950:
  %t3746 = call i64 @rt_add(i64 %t3735, i64 %t3739)
  br label %fixmerge951
fixmerge951:
  %t3747 = phi i64 [ %t3744, %fixfast949 ], [ %t3746, %fixslow950 ]
  %t3748 = and i64 %self, -8
  %t3749 = inttoptr i64 %t3748 to ptr
  %t3750 = getelementptr i64, ptr %t3749, i64 2
  %t3751 = load i64, ptr %t3750
  %t3752 = musttail call fastcc i64 @"scheme.base:code_875"(i64 %t3751, i64 2, i64 %t3731, i64 %t3747, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3752
else948:
  %t3753 = and i64 %self, -8
  %t3754 = inttoptr i64 %t3753 to ptr
  %t3755 = getelementptr i64, ptr %t3754, i64 5
  %t3756 = load i64, ptr %t3755
  %t3757 = and i64 %self, -8
  %t3758 = inttoptr i64 %t3757 to ptr
  %t3759 = getelementptr i64, ptr %t3758, i64 4
  %t3760 = load i64, ptr %t3759
  %t3761 = or i64 %t3760, %a0
  %t3762 = and i64 %t3761, 7
  %t3763 = icmp eq i64 %t3762, 0
  br i1 %t3763, label %fixfast952, label %fixslow953
fixfast952:
  %t3764 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3760, i64 %a0)
  %t3765 = extractvalue {i64, i1} %t3764, 0
  %t3766 = extractvalue {i64, i1} %t3764, 1
  br i1 %t3766, label %fixslow953, label %fixmerge954
fixslow953:
  %t3767 = call i64 @rt_add(i64 %t3760, i64 %a0)
  br label %fixmerge954
fixmerge954:
  %t3768 = phi i64 [ %t3765, %fixfast952 ], [ %t3767, %fixslow953 ]
  %t3769 = and i64 %self, -8
  %t3770 = inttoptr i64 %t3769 to ptr
  %t3771 = getelementptr i64, ptr %t3770, i64 6
  %t3772 = load i64, ptr %t3771
  %t3773 = call i64 @rt_vector_ref(i64 %t3772, i64 %a0)
  %t3774 = call i64 @rt_vector_set(i64 %t3756, i64 %t3768, i64 %t3773)
  %t3775 = or i64 %a0, 8
  %t3776 = and i64 %t3775, 7
  %t3777 = icmp eq i64 %t3776, 0
  br i1 %t3777, label %fixfast955, label %fixslow956
fixfast955:
  %t3778 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3779 = extractvalue {i64, i1} %t3778, 0
  %t3780 = extractvalue {i64, i1} %t3778, 1
  br i1 %t3780, label %fixslow956, label %fixmerge957
fixslow956:
  %t3781 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge957
fixmerge957:
  %t3782 = phi i64 [ %t3779, %fixfast955 ], [ %t3781, %fixslow956 ]
  %t3783 = musttail call fastcc i64 @"scheme.base:code_877"(i64 %self, i64 1, i64 %t3782, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3783
}

define fastcc i64 @"scheme.base:code_875"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3784 = icmp eq i64 %argc, 2
  br i1 %t3784, label %argok959, label %arityerr958
arityerr958:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.318)
  unreachable
argok959:
  %t3785 = call i64 @rt_null_p(i64 %a0)
  %t3786 = icmp ne i64 %t3785, 1
  br i1 %t3786, label %then960, label %else961
then960:
  %t3787 = and i64 %self, -8
  %t3788 = inttoptr i64 %t3787 to ptr
  %t3789 = getelementptr i64, ptr %t3788, i64 1
  %t3790 = load i64, ptr %t3789
  ret i64 %t3790
else961:
  %t3791 = call i64 @rt_car(i64 %a0)
  %t3792 = call i64 @rt_vector_length(i64 %t3791)
  %t3793 = call ptr @rt_alloc_words(i64 8)
  %t3794 = ptrtoint ptr %t3793 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_877" to i64), ptr %t3793
  %t3795 = or i64 %t3794, 4
  %t3796 = getelementptr i64, ptr %t3793, i64 1
  store i64 %t3792, ptr %t3796
  %t3797 = and i64 %self, -8
  %t3798 = inttoptr i64 %t3797 to ptr
  %t3799 = getelementptr i64, ptr %t3798, i64 2
  %t3800 = load i64, ptr %t3799
  %t3801 = getelementptr i64, ptr %t3793, i64 2
  store i64 %t3800, ptr %t3801
  %t3802 = getelementptr i64, ptr %t3793, i64 3
  store i64 %a0, ptr %t3802
  %t3803 = getelementptr i64, ptr %t3793, i64 4
  store i64 %a1, ptr %t3803
  %t3804 = and i64 %self, -8
  %t3805 = inttoptr i64 %t3804 to ptr
  %t3806 = getelementptr i64, ptr %t3805, i64 1
  %t3807 = load i64, ptr %t3806
  %t3808 = getelementptr i64, ptr %t3793, i64 5
  store i64 %t3807, ptr %t3808
  %t3809 = getelementptr i64, ptr %t3793, i64 6
  store i64 %t3791, ptr %t3809
  %t3810 = getelementptr i64, ptr %t3793, i64 7
  store i64 %t3795, ptr %t3810
  %t3811 = musttail call fastcc i64 @"scheme.base:code_877"(i64 %t3795, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3811
}

define fastcc i64 @"scheme.base:code:vector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3812 = icmp sge i64 %argc, 0
  br i1 %t3812, label %argok963, label %arityerr962
arityerr962:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.320)
  unreachable
argok963:
  %t3813 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3813
  %t3814 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3814
  %t3815 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3815
  %t3816 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3816
  %t3817 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3817
  %t3818 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3818
  %t3819 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3819
  %t3820 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3820
  %t3821 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3822 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t3822)
  %t3823 = and i64 %t3822, -8
  %t3824 = inttoptr i64 %t3823 to ptr
  %t3825 = load i64, ptr %t3824
  %t3826 = inttoptr i64 %t3825 to ptr
  %t3827 = call fastcc i64%t3826(i64 %t3822, i64 1, i64 %t3821, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3828 = call i64 @rt_make_vector(i64 %t3827, i64 0)
  %t3829 = call ptr @rt_alloc_words(i64 3)
  %t3830 = ptrtoint ptr %t3829 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_875" to i64), ptr %t3829
  %t3831 = or i64 %t3830, 4
  %t3832 = getelementptr i64, ptr %t3829, i64 1
  store i64 %t3828, ptr %t3832
  %t3833 = getelementptr i64, ptr %t3829, i64 2
  store i64 %t3831, ptr %t3833
  %t3834 = musttail call fastcc i64 @"scheme.base:code_875"(i64 %t3831, i64 2, i64 %t3821, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3834
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3835 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t3835)
  %t3836 = and i64 %t3835, -8
  %t3837 = inttoptr i64 %t3836 to ptr
  %t3838 = load i64, ptr %t3837
  %t3839 = inttoptr i64 %t3838 to ptr
  %t3840 = call fastcc i64%t3839(i64 %t3835, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3841 = call i64 @rt_make_vector(i64 %t3840, i64 0)
  %t3842 = call ptr @rt_alloc_words(i64 3)
  %t3843 = ptrtoint ptr %t3842 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_875" to i64), ptr %t3842
  %t3844 = or i64 %t3843, 4
  %t3845 = getelementptr i64, ptr %t3842, i64 1
  store i64 %t3841, ptr %t3845
  %t3846 = getelementptr i64, ptr %t3842, i64 2
  store i64 %t3844, ptr %t3846
  %t3847 = musttail call fastcc i64 @"scheme.base:code_875"(i64 %t3844, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3847
}

define fastcc i64 @"scheme.base:code:vec-total"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3851 = icmp eq i64 %argc, 1
  br i1 %t3851, label %argok965, label %arityerr964
arityerr964:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.322)
  unreachable
argok965:
  %t3852 = call i64 @rt_null_p(i64 %a0)
  %t3853 = icmp ne i64 %t3852, 1
  br i1 %t3853, label %then966, label %else967
then966:
  ret i64 0
else967:
  %t3854 = call i64 @rt_car(i64 %a0)
  %t3855 = call i64 @rt_vector_length(i64 %t3854)
  %t3856 = call i64 @rt_cdr(i64 %a0)
  %t3857 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t3857)
  %t3858 = and i64 %t3857, -8
  %t3859 = inttoptr i64 %t3858 to ptr
  %t3860 = load i64, ptr %t3859
  %t3861 = inttoptr i64 %t3860 to ptr
  %t3862 = call fastcc i64%t3861(i64 %t3857, i64 1, i64 %t3856, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3863 = or i64 %t3855, %t3862
  %t3864 = and i64 %t3863, 7
  %t3865 = icmp eq i64 %t3864, 0
  br i1 %t3865, label %fixfast968, label %fixslow969
fixfast968:
  %t3866 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3855, i64 %t3862)
  %t3867 = extractvalue {i64, i1} %t3866, 0
  %t3868 = extractvalue {i64, i1} %t3866, 1
  br i1 %t3868, label %fixslow969, label %fixmerge970
fixslow969:
  %t3869 = call i64 @rt_add(i64 %t3855, i64 %t3862)
  br label %fixmerge970
fixmerge970:
  %t3870 = phi i64 [ %t3867, %fixfast968 ], [ %t3869, %fixslow969 ]
  ret i64 %t3870
}

define fastcc i64 @"scheme.base:code_892"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3874 = icmp eq i64 %argc, 1
  br i1 %t3874, label %argok972, label %arityerr971
arityerr971:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.324)
  unreachable
argok972:
  %t3875 = and i64 %self, -8
  %t3876 = inttoptr i64 %t3875 to ptr
  %t3877 = getelementptr i64, ptr %t3876, i64 1
  %t3878 = load i64, ptr %t3877
  %t3879 = or i64 %a0, %t3878
  %t3880 = and i64 %t3879, 7
  %t3881 = icmp eq i64 %t3880, 0
  br i1 %t3881, label %fixfast973, label %fixslow974
fixfast973:
  %t3882 = icmp eq i64 %a0, %t3878
  %t3883 = select i1 %t3882, i64 257, i64 1
  br label %fixmerge975
fixslow974:
  %t3884 = call i64 @rt_num_eq(i64 %a0, i64 %t3878)
  br label %fixmerge975
fixmerge975:
  %t3885 = phi i64 [ %t3883, %fixfast973 ], [ %t3884, %fixslow974 ]
  %t3886 = icmp ne i64 %t3885, 1
  br i1 %t3886, label %then976, label %else977
then976:
  %t3887 = load i64, ptr @"emit.internal:void"
  %t3888 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t3887, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3888
else977:
  %t3889 = and i64 %self, -8
  %t3890 = inttoptr i64 %t3889 to ptr
  %t3891 = getelementptr i64, ptr %t3890, i64 2
  %t3892 = load i64, ptr %t3891
  %t3893 = and i64 %self, -8
  %t3894 = inttoptr i64 %t3893 to ptr
  %t3895 = getelementptr i64, ptr %t3894, i64 3
  %t3896 = load i64, ptr %t3895
  %t3897 = call i64 @rt_vector_set(i64 %t3892, i64 %a0, i64 %t3896)
  %t3898 = or i64 %a0, 8
  %t3899 = and i64 %t3898, 7
  %t3900 = icmp eq i64 %t3899, 0
  br i1 %t3900, label %fixfast978, label %fixslow979
fixfast978:
  %t3901 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3902 = extractvalue {i64, i1} %t3901, 0
  %t3903 = extractvalue {i64, i1} %t3901, 1
  br i1 %t3903, label %fixslow979, label %fixmerge980
fixslow979:
  %t3904 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge980
fixmerge980:
  %t3905 = phi i64 [ %t3902, %fixfast978 ], [ %t3904, %fixslow979 ]
  %t3906 = musttail call fastcc i64 @"scheme.base:code_892"(i64 %self, i64 1, i64 %t3905, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3906
}

define fastcc i64 @"scheme.base:code:vector-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3907 = icmp sge i64 %argc, 2
  br i1 %t3907, label %argok982, label %arityerr981
arityerr981:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.326)
  unreachable
argok982:
  %t3908 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3908
  %t3909 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3909
  %t3910 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3910
  %t3911 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3911
  %t3912 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3912
  %t3913 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3913
  %t3914 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3914
  %t3915 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3915
  %t3916 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t3917 = call i64 @rt_vector_length(i64 %a0)
  %t3918 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3918)
  %t3919 = and i64 %t3918, -8
  %t3920 = inttoptr i64 %t3919 to ptr
  %t3921 = load i64, ptr %t3920
  %t3922 = inttoptr i64 %t3921 to ptr
  %t3923 = call fastcc i64%t3922(i64 %t3918, i64 1, i64 %t3916, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3924 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3924)
  %t3925 = and i64 %t3924, -8
  %t3926 = inttoptr i64 %t3925 to ptr
  %t3927 = load i64, ptr %t3926
  %t3928 = inttoptr i64 %t3927 to ptr
  %t3929 = call fastcc i64%t3928(i64 %t3924, i64 2, i64 %t3916, i64 %t3917, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3930 = load i64, ptr @.sym.slot.328
  %t3931 = icmp eq i64 %t3930, 0
  br i1 %t3931, label %intern983, label %interned984
intern983:
  %t3932 = call i64 @rt_intern(ptr @.str.sym.327)
  store i64 %t3932, ptr @.sym.slot.328
  br label %interned984
interned984:
  %t3933 = phi i64 [ %t3930, %argok982 ], [ %t3932, %intern983 ]
  %t3934 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3934)
  %t3935 = and i64 %t3934, -8
  %t3936 = inttoptr i64 %t3935 to ptr
  %t3937 = load i64, ptr %t3936
  %t3938 = inttoptr i64 %t3937 to ptr
  %t3939 = call fastcc i64%t3938(i64 %t3934, i64 4, i64 %t3933, i64 %t3923, i64 %t3929, i64 %t3917, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3940 = call ptr @rt_alloc_words(i64 5)
  %t3941 = ptrtoint ptr %t3940 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_892" to i64), ptr %t3940
  %t3942 = or i64 %t3941, 4
  %t3943 = getelementptr i64, ptr %t3940, i64 1
  store i64 %t3929, ptr %t3943
  %t3944 = getelementptr i64, ptr %t3940, i64 2
  store i64 %a0, ptr %t3944
  %t3945 = getelementptr i64, ptr %t3940, i64 3
  store i64 %a1, ptr %t3945
  %t3946 = getelementptr i64, ptr %t3940, i64 4
  store i64 %t3942, ptr %t3946
  %t3947 = musttail call fastcc i64 @"scheme.base:code_892"(i64 %t3942, i64 1, i64 %t3923, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3947
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3948 = call i64 @rt_vector_length(i64 %a0)
  %t3949 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3949)
  %t3950 = and i64 %t3949, -8
  %t3951 = inttoptr i64 %t3950 to ptr
  %t3952 = load i64, ptr %t3951
  %t3953 = inttoptr i64 %t3952 to ptr
  %t3954 = call fastcc i64%t3953(i64 %t3949, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3955 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3955)
  %t3956 = and i64 %t3955, -8
  %t3957 = inttoptr i64 %t3956 to ptr
  %t3958 = load i64, ptr %t3957
  %t3959 = inttoptr i64 %t3958 to ptr
  %t3960 = call fastcc i64%t3959(i64 %t3955, i64 2, i64 2, i64 %t3948, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3961 = load i64, ptr @.sym.slot.328
  %t3962 = icmp eq i64 %t3961, 0
  br i1 %t3962, label %intern985, label %interned986
intern985:
  %t3963 = call i64 @rt_intern(ptr @.str.sym.327)
  store i64 %t3963, ptr @.sym.slot.328
  br label %interned986
interned986:
  %t3964 = phi i64 [ %t3961, %entry ], [ %t3963, %intern985 ]
  %t3965 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3965)
  %t3966 = and i64 %t3965, -8
  %t3967 = inttoptr i64 %t3966 to ptr
  %t3968 = load i64, ptr %t3967
  %t3969 = inttoptr i64 %t3968 to ptr
  %t3970 = call fastcc i64%t3969(i64 %t3965, i64 4, i64 %t3964, i64 %t3954, i64 %t3960, i64 %t3948, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3971 = call ptr @rt_alloc_words(i64 5)
  %t3972 = ptrtoint ptr %t3971 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_892" to i64), ptr %t3971
  %t3973 = or i64 %t3972, 4
  %t3974 = getelementptr i64, ptr %t3971, i64 1
  store i64 %t3960, ptr %t3974
  %t3975 = getelementptr i64, ptr %t3971, i64 2
  store i64 %a0, ptr %t3975
  %t3976 = getelementptr i64, ptr %t3971, i64 3
  store i64 %a1, ptr %t3976
  %t3977 = getelementptr i64, ptr %t3971, i64 4
  store i64 %t3973, ptr %t3977
  %t3978 = musttail call fastcc i64 @"scheme.base:code_892"(i64 %t3973, i64 1, i64 %t3954, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3978
}

define fastcc i64 @"scheme.base:code_912"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3982 = icmp eq i64 %argc, 1
  br i1 %t3982, label %argok988, label %arityerr987
arityerr987:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.330)
  unreachable
argok988:
  %t3983 = or i64 %a0, 0
  %t3984 = and i64 %t3983, 7
  %t3985 = icmp eq i64 %t3984, 0
  br i1 %t3985, label %fixfast989, label %fixslow990
fixfast989:
  %t3986 = icmp slt i64 %a0, 0
  %t3987 = select i1 %t3986, i64 257, i64 1
  br label %fixmerge991
fixslow990:
  %t3988 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge991
fixmerge991:
  %t3989 = phi i64 [ %t3987, %fixfast989 ], [ %t3988, %fixslow990 ]
  %t3990 = icmp ne i64 %t3989, 1
  br i1 %t3990, label %then992, label %else993
then992:
  %t3991 = load i64, ptr @"emit.internal:void"
  %t3992 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t3991, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3992
else993:
  %t3993 = and i64 %self, -8
  %t3994 = inttoptr i64 %t3993 to ptr
  %t3995 = getelementptr i64, ptr %t3994, i64 1
  %t3996 = load i64, ptr %t3995
  %t3997 = and i64 %self, -8
  %t3998 = inttoptr i64 %t3997 to ptr
  %t3999 = getelementptr i64, ptr %t3998, i64 2
  %t4000 = load i64, ptr %t3999
  %t4001 = or i64 %t4000, %a0
  %t4002 = and i64 %t4001, 7
  %t4003 = icmp eq i64 %t4002, 0
  br i1 %t4003, label %fixfast994, label %fixslow995
fixfast994:
  %t4004 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4000, i64 %a0)
  %t4005 = extractvalue {i64, i1} %t4004, 0
  %t4006 = extractvalue {i64, i1} %t4004, 1
  br i1 %t4006, label %fixslow995, label %fixmerge996
fixslow995:
  %t4007 = call i64 @rt_add(i64 %t4000, i64 %a0)
  br label %fixmerge996
fixmerge996:
  %t4008 = phi i64 [ %t4005, %fixfast994 ], [ %t4007, %fixslow995 ]
  %t4009 = and i64 %self, -8
  %t4010 = inttoptr i64 %t4009 to ptr
  %t4011 = getelementptr i64, ptr %t4010, i64 3
  %t4012 = load i64, ptr %t4011
  %t4013 = and i64 %self, -8
  %t4014 = inttoptr i64 %t4013 to ptr
  %t4015 = getelementptr i64, ptr %t4014, i64 4
  %t4016 = load i64, ptr %t4015
  %t4017 = or i64 %t4016, %a0
  %t4018 = and i64 %t4017, 7
  %t4019 = icmp eq i64 %t4018, 0
  br i1 %t4019, label %fixfast997, label %fixslow998
fixfast997:
  %t4020 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4016, i64 %a0)
  %t4021 = extractvalue {i64, i1} %t4020, 0
  %t4022 = extractvalue {i64, i1} %t4020, 1
  br i1 %t4022, label %fixslow998, label %fixmerge999
fixslow998:
  %t4023 = call i64 @rt_add(i64 %t4016, i64 %a0)
  br label %fixmerge999
fixmerge999:
  %t4024 = phi i64 [ %t4021, %fixfast997 ], [ %t4023, %fixslow998 ]
  %t4025 = call i64 @rt_vector_ref(i64 %t4012, i64 %t4024)
  %t4026 = call i64 @rt_vector_set(i64 %t3996, i64 %t4008, i64 %t4025)
  %t4027 = or i64 %a0, 8
  %t4028 = and i64 %t4027, 7
  %t4029 = icmp eq i64 %t4028, 0
  br i1 %t4029, label %fixfast1000, label %fixslow1001
fixfast1000:
  %t4030 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t4031 = extractvalue {i64, i1} %t4030, 0
  %t4032 = extractvalue {i64, i1} %t4030, 1
  br i1 %t4032, label %fixslow1001, label %fixmerge1002
fixslow1001:
  %t4033 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1002
fixmerge1002:
  %t4034 = phi i64 [ %t4031, %fixfast1000 ], [ %t4033, %fixslow1001 ]
  %t4035 = musttail call fastcc i64 @"scheme.base:code_912"(i64 %self, i64 1, i64 %t4034, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4035
}

define fastcc i64 @"scheme.base:code_914"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4036 = icmp eq i64 %argc, 1
  br i1 %t4036, label %argok1004, label %arityerr1003
arityerr1003:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.332)
  unreachable
argok1004:
  %t4037 = and i64 %self, -8
  %t4038 = inttoptr i64 %t4037 to ptr
  %t4039 = getelementptr i64, ptr %t4038, i64 1
  %t4040 = load i64, ptr %t4039
  %t4041 = and i64 %self, -8
  %t4042 = inttoptr i64 %t4041 to ptr
  %t4043 = getelementptr i64, ptr %t4042, i64 2
  %t4044 = load i64, ptr %t4043
  %t4045 = or i64 %t4040, %t4044
  %t4046 = and i64 %t4045, 7
  %t4047 = icmp eq i64 %t4046, 0
  br i1 %t4047, label %fixfast1005, label %fixslow1006
fixfast1005:
  %t4048 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4040, i64 %t4044)
  %t4049 = extractvalue {i64, i1} %t4048, 0
  %t4050 = extractvalue {i64, i1} %t4048, 1
  br i1 %t4050, label %fixslow1006, label %fixmerge1007
fixslow1006:
  %t4051 = call i64 @rt_sub(i64 %t4040, i64 %t4044)
  br label %fixmerge1007
fixmerge1007:
  %t4052 = phi i64 [ %t4049, %fixfast1005 ], [ %t4051, %fixslow1006 ]
  %t4053 = or i64 %a0, %t4052
  %t4054 = and i64 %t4053, 7
  %t4055 = icmp eq i64 %t4054, 0
  br i1 %t4055, label %fixfast1008, label %fixslow1009
fixfast1008:
  %t4056 = icmp eq i64 %a0, %t4052
  %t4057 = select i1 %t4056, i64 257, i64 1
  br label %fixmerge1010
fixslow1009:
  %t4058 = call i64 @rt_num_eq(i64 %a0, i64 %t4052)
  br label %fixmerge1010
fixmerge1010:
  %t4059 = phi i64 [ %t4057, %fixfast1008 ], [ %t4058, %fixslow1009 ]
  %t4060 = icmp ne i64 %t4059, 1
  br i1 %t4060, label %then1011, label %else1012
then1011:
  %t4061 = load i64, ptr @"emit.internal:void"
  %t4062 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4061, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4062
else1012:
  %t4063 = and i64 %self, -8
  %t4064 = inttoptr i64 %t4063 to ptr
  %t4065 = getelementptr i64, ptr %t4064, i64 3
  %t4066 = load i64, ptr %t4065
  %t4067 = and i64 %self, -8
  %t4068 = inttoptr i64 %t4067 to ptr
  %t4069 = getelementptr i64, ptr %t4068, i64 4
  %t4070 = load i64, ptr %t4069
  %t4071 = or i64 %t4070, %a0
  %t4072 = and i64 %t4071, 7
  %t4073 = icmp eq i64 %t4072, 0
  br i1 %t4073, label %fixfast1013, label %fixslow1014
fixfast1013:
  %t4074 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4070, i64 %a0)
  %t4075 = extractvalue {i64, i1} %t4074, 0
  %t4076 = extractvalue {i64, i1} %t4074, 1
  br i1 %t4076, label %fixslow1014, label %fixmerge1015
fixslow1014:
  %t4077 = call i64 @rt_add(i64 %t4070, i64 %a0)
  br label %fixmerge1015
fixmerge1015:
  %t4078 = phi i64 [ %t4075, %fixfast1013 ], [ %t4077, %fixslow1014 ]
  %t4079 = and i64 %self, -8
  %t4080 = inttoptr i64 %t4079 to ptr
  %t4081 = getelementptr i64, ptr %t4080, i64 5
  %t4082 = load i64, ptr %t4081
  %t4083 = and i64 %self, -8
  %t4084 = inttoptr i64 %t4083 to ptr
  %t4085 = getelementptr i64, ptr %t4084, i64 2
  %t4086 = load i64, ptr %t4085
  %t4087 = or i64 %t4086, %a0
  %t4088 = and i64 %t4087, 7
  %t4089 = icmp eq i64 %t4088, 0
  br i1 %t4089, label %fixfast1016, label %fixslow1017
fixfast1016:
  %t4090 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4086, i64 %a0)
  %t4091 = extractvalue {i64, i1} %t4090, 0
  %t4092 = extractvalue {i64, i1} %t4090, 1
  br i1 %t4092, label %fixslow1017, label %fixmerge1018
fixslow1017:
  %t4093 = call i64 @rt_add(i64 %t4086, i64 %a0)
  br label %fixmerge1018
fixmerge1018:
  %t4094 = phi i64 [ %t4091, %fixfast1016 ], [ %t4093, %fixslow1017 ]
  %t4095 = call i64 @rt_vector_ref(i64 %t4082, i64 %t4094)
  %t4096 = call i64 @rt_vector_set(i64 %t4066, i64 %t4078, i64 %t4095)
  %t4097 = or i64 %a0, 8
  %t4098 = and i64 %t4097, 7
  %t4099 = icmp eq i64 %t4098, 0
  br i1 %t4099, label %fixfast1019, label %fixslow1020
fixfast1019:
  %t4100 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4101 = extractvalue {i64, i1} %t4100, 0
  %t4102 = extractvalue {i64, i1} %t4100, 1
  br i1 %t4102, label %fixslow1020, label %fixmerge1021
fixslow1020:
  %t4103 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1021
fixmerge1021:
  %t4104 = phi i64 [ %t4101, %fixfast1019 ], [ %t4103, %fixslow1020 ]
  %t4105 = musttail call fastcc i64 @"scheme.base:code_914"(i64 %self, i64 1, i64 %t4104, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4105
}

define fastcc i64 @"scheme.base:code:vector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4106 = icmp sge i64 %argc, 3
  br i1 %t4106, label %argok1023, label %arityerr1022
arityerr1022:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.334)
  unreachable
argok1023:
  %t4107 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4107
  %t4108 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4108
  %t4109 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4109
  %t4110 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4110
  %t4111 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4111
  %t4112 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4112
  %t4113 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4113
  %t4114 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4114
  %t4115 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %restspill, ptr %overflow)
  %t4116 = call i64 @rt_vector_length(i64 %a2)
  %t4117 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4117)
  %t4118 = and i64 %t4117, -8
  %t4119 = inttoptr i64 %t4118 to ptr
  %t4120 = load i64, ptr %t4119
  %t4121 = inttoptr i64 %t4120 to ptr
  %t4122 = call fastcc i64%t4121(i64 %t4117, i64 1, i64 %t4115, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4123 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4123)
  %t4124 = and i64 %t4123, -8
  %t4125 = inttoptr i64 %t4124 to ptr
  %t4126 = load i64, ptr %t4125
  %t4127 = inttoptr i64 %t4126 to ptr
  %t4128 = call fastcc i64%t4127(i64 %t4123, i64 2, i64 %t4115, i64 %t4116, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4129 = load i64, ptr @.sym.slot.336
  %t4130 = icmp eq i64 %t4129, 0
  br i1 %t4130, label %intern1024, label %interned1025
intern1024:
  %t4131 = call i64 @rt_intern(ptr @.str.sym.335)
  store i64 %t4131, ptr @.sym.slot.336
  br label %interned1025
interned1025:
  %t4132 = phi i64 [ %t4129, %argok1023 ], [ %t4131, %intern1024 ]
  %t4133 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4133)
  %t4134 = and i64 %t4133, -8
  %t4135 = inttoptr i64 %t4134 to ptr
  %t4136 = load i64, ptr %t4135
  %t4137 = inttoptr i64 %t4136 to ptr
  %t4138 = call fastcc i64%t4137(i64 %t4133, i64 4, i64 %t4132, i64 %t4122, i64 %t4128, i64 %t4116, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4139 = load i64, ptr @.sym.slot.336
  %t4140 = icmp eq i64 %t4139, 0
  br i1 %t4140, label %intern1026, label %interned1027
intern1026:
  %t4141 = call i64 @rt_intern(ptr @.str.sym.335)
  store i64 %t4141, ptr @.sym.slot.336
  br label %interned1027
interned1027:
  %t4142 = phi i64 [ %t4139, %interned1025 ], [ %t4141, %intern1026 ]
  %t4143 = or i64 %t4128, %t4122
  %t4144 = and i64 %t4143, 7
  %t4145 = icmp eq i64 %t4144, 0
  br i1 %t4145, label %fixfast1028, label %fixslow1029
fixfast1028:
  %t4146 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4128, i64 %t4122)
  %t4147 = extractvalue {i64, i1} %t4146, 0
  %t4148 = extractvalue {i64, i1} %t4146, 1
  br i1 %t4148, label %fixslow1029, label %fixmerge1030
fixslow1029:
  %t4149 = call i64 @rt_sub(i64 %t4128, i64 %t4122)
  br label %fixmerge1030
fixmerge1030:
  %t4150 = phi i64 [ %t4147, %fixfast1028 ], [ %t4149, %fixslow1029 ]
  %t4151 = or i64 %a1, %t4150
  %t4152 = and i64 %t4151, 7
  %t4153 = icmp eq i64 %t4152, 0
  br i1 %t4153, label %fixfast1031, label %fixslow1032
fixfast1031:
  %t4154 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t4150)
  %t4155 = extractvalue {i64, i1} %t4154, 0
  %t4156 = extractvalue {i64, i1} %t4154, 1
  br i1 %t4156, label %fixslow1032, label %fixmerge1033
fixslow1032:
  %t4157 = call i64 @rt_add(i64 %a1, i64 %t4150)
  br label %fixmerge1033
fixmerge1033:
  %t4158 = phi i64 [ %t4155, %fixfast1031 ], [ %t4157, %fixslow1032 ]
  %t4159 = call i64 @rt_vector_length(i64 %a0)
  %t4160 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4160)
  %t4161 = and i64 %t4160, -8
  %t4162 = inttoptr i64 %t4161 to ptr
  %t4163 = load i64, ptr %t4162
  %t4164 = inttoptr i64 %t4163 to ptr
  %t4165 = call fastcc i64%t4164(i64 %t4160, i64 4, i64 %t4142, i64 %a1, i64 %t4158, i64 %t4159, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4166 = or i64 %t4122, %a1
  %t4167 = and i64 %t4166, 7
  %t4168 = icmp eq i64 %t4167, 0
  br i1 %t4168, label %fixfast1034, label %fixslow1035
fixfast1034:
  %t4169 = icmp slt i64 %t4122, %a1
  %t4170 = select i1 %t4169, i64 257, i64 1
  br label %fixmerge1036
fixslow1035:
  %t4171 = call i64 @rt_lt(i64 %t4122, i64 %a1)
  br label %fixmerge1036
fixmerge1036:
  %t4172 = phi i64 [ %t4170, %fixfast1034 ], [ %t4171, %fixslow1035 ]
  %t4173 = icmp ne i64 %t4172, 1
  br i1 %t4173, label %then1037, label %else1038
then1037:
  %t4174 = call ptr @rt_alloc_words(i64 6)
  %t4175 = ptrtoint ptr %t4174 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_912" to i64), ptr %t4174
  %t4176 = or i64 %t4175, 4
  %t4177 = getelementptr i64, ptr %t4174, i64 1
  store i64 %a0, ptr %t4177
  %t4178 = getelementptr i64, ptr %t4174, i64 2
  store i64 %a1, ptr %t4178
  %t4179 = getelementptr i64, ptr %t4174, i64 3
  store i64 %a2, ptr %t4179
  %t4180 = getelementptr i64, ptr %t4174, i64 4
  store i64 %t4122, ptr %t4180
  %t4181 = getelementptr i64, ptr %t4174, i64 5
  store i64 %t4176, ptr %t4181
  %t4182 = or i64 %t4128, %t4122
  %t4183 = and i64 %t4182, 7
  %t4184 = icmp eq i64 %t4183, 0
  br i1 %t4184, label %fixfast1039, label %fixslow1040
fixfast1039:
  %t4185 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4128, i64 %t4122)
  %t4186 = extractvalue {i64, i1} %t4185, 0
  %t4187 = extractvalue {i64, i1} %t4185, 1
  br i1 %t4187, label %fixslow1040, label %fixmerge1041
fixslow1040:
  %t4188 = call i64 @rt_sub(i64 %t4128, i64 %t4122)
  br label %fixmerge1041
fixmerge1041:
  %t4189 = phi i64 [ %t4186, %fixfast1039 ], [ %t4188, %fixslow1040 ]
  %t4190 = or i64 %t4189, 8
  %t4191 = and i64 %t4190, 7
  %t4192 = icmp eq i64 %t4191, 0
  br i1 %t4192, label %fixfast1042, label %fixslow1043
fixfast1042:
  %t4193 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4189, i64 8)
  %t4194 = extractvalue {i64, i1} %t4193, 0
  %t4195 = extractvalue {i64, i1} %t4193, 1
  br i1 %t4195, label %fixslow1043, label %fixmerge1044
fixslow1043:
  %t4196 = call i64 @rt_sub(i64 %t4189, i64 8)
  br label %fixmerge1044
fixmerge1044:
  %t4197 = phi i64 [ %t4194, %fixfast1042 ], [ %t4196, %fixslow1043 ]
  %t4198 = musttail call fastcc i64 @"scheme.base:code_912"(i64 %t4176, i64 1, i64 %t4197, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4198
else1038:
  %t4199 = call ptr @rt_alloc_words(i64 7)
  %t4200 = ptrtoint ptr %t4199 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_914" to i64), ptr %t4199
  %t4201 = or i64 %t4200, 4
  %t4202 = getelementptr i64, ptr %t4199, i64 1
  store i64 %t4128, ptr %t4202
  %t4203 = getelementptr i64, ptr %t4199, i64 2
  store i64 %t4122, ptr %t4203
  %t4204 = getelementptr i64, ptr %t4199, i64 3
  store i64 %a0, ptr %t4204
  %t4205 = getelementptr i64, ptr %t4199, i64 4
  store i64 %a1, ptr %t4205
  %t4206 = getelementptr i64, ptr %t4199, i64 5
  store i64 %a2, ptr %t4206
  %t4207 = getelementptr i64, ptr %t4199, i64 6
  store i64 %t4201, ptr %t4207
  %t4208 = musttail call fastcc i64 @"scheme.base:code_914"(i64 %t4201, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4208
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4209 = call i64 @rt_vector_length(i64 %a2)
  %t4210 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4210)
  %t4211 = and i64 %t4210, -8
  %t4212 = inttoptr i64 %t4211 to ptr
  %t4213 = load i64, ptr %t4212
  %t4214 = inttoptr i64 %t4213 to ptr
  %t4215 = call fastcc i64%t4214(i64 %t4210, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4216 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4216)
  %t4217 = and i64 %t4216, -8
  %t4218 = inttoptr i64 %t4217 to ptr
  %t4219 = load i64, ptr %t4218
  %t4220 = inttoptr i64 %t4219 to ptr
  %t4221 = call fastcc i64%t4220(i64 %t4216, i64 2, i64 2, i64 %t4209, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4222 = load i64, ptr @.sym.slot.336
  %t4223 = icmp eq i64 %t4222, 0
  br i1 %t4223, label %intern1045, label %interned1046
intern1045:
  %t4224 = call i64 @rt_intern(ptr @.str.sym.335)
  store i64 %t4224, ptr @.sym.slot.336
  br label %interned1046
interned1046:
  %t4225 = phi i64 [ %t4222, %entry ], [ %t4224, %intern1045 ]
  %t4226 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4226)
  %t4227 = and i64 %t4226, -8
  %t4228 = inttoptr i64 %t4227 to ptr
  %t4229 = load i64, ptr %t4228
  %t4230 = inttoptr i64 %t4229 to ptr
  %t4231 = call fastcc i64%t4230(i64 %t4226, i64 4, i64 %t4225, i64 %t4215, i64 %t4221, i64 %t4209, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4232 = load i64, ptr @.sym.slot.336
  %t4233 = icmp eq i64 %t4232, 0
  br i1 %t4233, label %intern1047, label %interned1048
intern1047:
  %t4234 = call i64 @rt_intern(ptr @.str.sym.335)
  store i64 %t4234, ptr @.sym.slot.336
  br label %interned1048
interned1048:
  %t4235 = phi i64 [ %t4232, %interned1046 ], [ %t4234, %intern1047 ]
  %t4236 = or i64 %t4221, %t4215
  %t4237 = and i64 %t4236, 7
  %t4238 = icmp eq i64 %t4237, 0
  br i1 %t4238, label %fixfast1049, label %fixslow1050
fixfast1049:
  %t4239 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4221, i64 %t4215)
  %t4240 = extractvalue {i64, i1} %t4239, 0
  %t4241 = extractvalue {i64, i1} %t4239, 1
  br i1 %t4241, label %fixslow1050, label %fixmerge1051
fixslow1050:
  %t4242 = call i64 @rt_sub(i64 %t4221, i64 %t4215)
  br label %fixmerge1051
fixmerge1051:
  %t4243 = phi i64 [ %t4240, %fixfast1049 ], [ %t4242, %fixslow1050 ]
  %t4244 = or i64 %a1, %t4243
  %t4245 = and i64 %t4244, 7
  %t4246 = icmp eq i64 %t4245, 0
  br i1 %t4246, label %fixfast1052, label %fixslow1053
fixfast1052:
  %t4247 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t4243)
  %t4248 = extractvalue {i64, i1} %t4247, 0
  %t4249 = extractvalue {i64, i1} %t4247, 1
  br i1 %t4249, label %fixslow1053, label %fixmerge1054
fixslow1053:
  %t4250 = call i64 @rt_add(i64 %a1, i64 %t4243)
  br label %fixmerge1054
fixmerge1054:
  %t4251 = phi i64 [ %t4248, %fixfast1052 ], [ %t4250, %fixslow1053 ]
  %t4252 = call i64 @rt_vector_length(i64 %a0)
  %t4253 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4253)
  %t4254 = and i64 %t4253, -8
  %t4255 = inttoptr i64 %t4254 to ptr
  %t4256 = load i64, ptr %t4255
  %t4257 = inttoptr i64 %t4256 to ptr
  %t4258 = call fastcc i64%t4257(i64 %t4253, i64 4, i64 %t4235, i64 %a1, i64 %t4251, i64 %t4252, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4259 = or i64 %t4215, %a1
  %t4260 = and i64 %t4259, 7
  %t4261 = icmp eq i64 %t4260, 0
  br i1 %t4261, label %fixfast1055, label %fixslow1056
fixfast1055:
  %t4262 = icmp slt i64 %t4215, %a1
  %t4263 = select i1 %t4262, i64 257, i64 1
  br label %fixmerge1057
fixslow1056:
  %t4264 = call i64 @rt_lt(i64 %t4215, i64 %a1)
  br label %fixmerge1057
fixmerge1057:
  %t4265 = phi i64 [ %t4263, %fixfast1055 ], [ %t4264, %fixslow1056 ]
  %t4266 = icmp ne i64 %t4265, 1
  br i1 %t4266, label %then1058, label %else1059
then1058:
  %t4267 = call ptr @rt_alloc_words(i64 6)
  %t4268 = ptrtoint ptr %t4267 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_912" to i64), ptr %t4267
  %t4269 = or i64 %t4268, 4
  %t4270 = getelementptr i64, ptr %t4267, i64 1
  store i64 %a0, ptr %t4270
  %t4271 = getelementptr i64, ptr %t4267, i64 2
  store i64 %a1, ptr %t4271
  %t4272 = getelementptr i64, ptr %t4267, i64 3
  store i64 %a2, ptr %t4272
  %t4273 = getelementptr i64, ptr %t4267, i64 4
  store i64 %t4215, ptr %t4273
  %t4274 = getelementptr i64, ptr %t4267, i64 5
  store i64 %t4269, ptr %t4274
  %t4275 = or i64 %t4221, %t4215
  %t4276 = and i64 %t4275, 7
  %t4277 = icmp eq i64 %t4276, 0
  br i1 %t4277, label %fixfast1060, label %fixslow1061
fixfast1060:
  %t4278 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4221, i64 %t4215)
  %t4279 = extractvalue {i64, i1} %t4278, 0
  %t4280 = extractvalue {i64, i1} %t4278, 1
  br i1 %t4280, label %fixslow1061, label %fixmerge1062
fixslow1061:
  %t4281 = call i64 @rt_sub(i64 %t4221, i64 %t4215)
  br label %fixmerge1062
fixmerge1062:
  %t4282 = phi i64 [ %t4279, %fixfast1060 ], [ %t4281, %fixslow1061 ]
  %t4283 = or i64 %t4282, 8
  %t4284 = and i64 %t4283, 7
  %t4285 = icmp eq i64 %t4284, 0
  br i1 %t4285, label %fixfast1063, label %fixslow1064
fixfast1063:
  %t4286 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4282, i64 8)
  %t4287 = extractvalue {i64, i1} %t4286, 0
  %t4288 = extractvalue {i64, i1} %t4286, 1
  br i1 %t4288, label %fixslow1064, label %fixmerge1065
fixslow1064:
  %t4289 = call i64 @rt_sub(i64 %t4282, i64 8)
  br label %fixmerge1065
fixmerge1065:
  %t4290 = phi i64 [ %t4287, %fixfast1063 ], [ %t4289, %fixslow1064 ]
  %t4291 = musttail call fastcc i64 @"scheme.base:code_912"(i64 %t4269, i64 1, i64 %t4290, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4291
else1059:
  %t4292 = call ptr @rt_alloc_words(i64 7)
  %t4293 = ptrtoint ptr %t4292 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_914" to i64), ptr %t4292
  %t4294 = or i64 %t4293, 4
  %t4295 = getelementptr i64, ptr %t4292, i64 1
  store i64 %t4221, ptr %t4295
  %t4296 = getelementptr i64, ptr %t4292, i64 2
  store i64 %t4215, ptr %t4296
  %t4297 = getelementptr i64, ptr %t4292, i64 3
  store i64 %a0, ptr %t4297
  %t4298 = getelementptr i64, ptr %t4292, i64 4
  store i64 %a1, ptr %t4298
  %t4299 = getelementptr i64, ptr %t4292, i64 5
  store i64 %a2, ptr %t4299
  %t4300 = getelementptr i64, ptr %t4292, i64 6
  store i64 %t4294, ptr %t4300
  %t4301 = musttail call fastcc i64 @"scheme.base:code_914"(i64 %t4294, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4301
}

define fastcc i64 @"scheme.base:code_933"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4305 = icmp eq i64 %argc, 1
  br i1 %t4305, label %argok1067, label %arityerr1066
arityerr1066:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.338)
  unreachable
argok1067:
  %t4306 = and i64 %self, -8
  %t4307 = inttoptr i64 %t4306 to ptr
  %t4308 = getelementptr i64, ptr %t4307, i64 1
  %t4309 = load i64, ptr %t4308
  %t4310 = or i64 %a0, %t4309
  %t4311 = and i64 %t4310, 7
  %t4312 = icmp eq i64 %t4311, 0
  br i1 %t4312, label %fixfast1068, label %fixslow1069
fixfast1068:
  %t4313 = icmp eq i64 %a0, %t4309
  %t4314 = select i1 %t4313, i64 257, i64 1
  br label %fixmerge1070
fixslow1069:
  %t4315 = call i64 @rt_num_eq(i64 %a0, i64 %t4309)
  br label %fixmerge1070
fixmerge1070:
  %t4316 = phi i64 [ %t4314, %fixfast1068 ], [ %t4315, %fixslow1069 ]
  %t4317 = icmp ne i64 %t4316, 1
  br i1 %t4317, label %then1071, label %else1072
then1071:
  %t4318 = and i64 %self, -8
  %t4319 = inttoptr i64 %t4318 to ptr
  %t4320 = getelementptr i64, ptr %t4319, i64 2
  %t4321 = load i64, ptr %t4320
  ret i64 %t4321
else1072:
  %t4322 = and i64 %self, -8
  %t4323 = inttoptr i64 %t4322 to ptr
  %t4324 = getelementptr i64, ptr %t4323, i64 2
  %t4325 = load i64, ptr %t4324
  %t4326 = and i64 %self, -8
  %t4327 = inttoptr i64 %t4326 to ptr
  %t4328 = getelementptr i64, ptr %t4327, i64 4
  %t4329 = load i64, ptr %t4328
  %t4330 = call i64 @rt_vector_ref(i64 %t4329, i64 %a0)
  %t4331 = and i64 %self, -8
  %t4332 = inttoptr i64 %t4331 to ptr
  %t4333 = getelementptr i64, ptr %t4332, i64 3
  %t4334 = load i64, ptr %t4333
  call void @rt_check_callable(i64 %t4334)
  %t4335 = and i64 %t4334, -8
  %t4336 = inttoptr i64 %t4335 to ptr
  %t4337 = load i64, ptr %t4336
  %t4338 = inttoptr i64 %t4337 to ptr
  %t4339 = call fastcc i64%t4338(i64 %t4334, i64 1, i64 %t4330, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4340 = call i64 @rt_vector_set(i64 %t4325, i64 %a0, i64 %t4339)
  %t4341 = or i64 %a0, 8
  %t4342 = and i64 %t4341, 7
  %t4343 = icmp eq i64 %t4342, 0
  br i1 %t4343, label %fixfast1073, label %fixslow1074
fixfast1073:
  %t4344 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4345 = extractvalue {i64, i1} %t4344, 0
  %t4346 = extractvalue {i64, i1} %t4344, 1
  br i1 %t4346, label %fixslow1074, label %fixmerge1075
fixslow1074:
  %t4347 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1075
fixmerge1075:
  %t4348 = phi i64 [ %t4345, %fixfast1073 ], [ %t4347, %fixslow1074 ]
  %t4349 = musttail call fastcc i64 @"scheme.base:code_933"(i64 %self, i64 1, i64 %t4348, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4349
}

define fastcc i64 @"scheme.base:code_935"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4350 = icmp eq i64 %argc, 1
  br i1 %t4350, label %argok1077, label %arityerr1076
arityerr1076:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.340)
  unreachable
argok1077:
  %t4351 = and i64 %self, -8
  %t4352 = inttoptr i64 %t4351 to ptr
  %t4353 = getelementptr i64, ptr %t4352, i64 1
  %t4354 = load i64, ptr %t4353
  %t4355 = or i64 %a0, %t4354
  %t4356 = and i64 %t4355, 7
  %t4357 = icmp eq i64 %t4356, 0
  br i1 %t4357, label %fixfast1078, label %fixslow1079
fixfast1078:
  %t4358 = icmp eq i64 %a0, %t4354
  %t4359 = select i1 %t4358, i64 257, i64 1
  br label %fixmerge1080
fixslow1079:
  %t4360 = call i64 @rt_num_eq(i64 %a0, i64 %t4354)
  br label %fixmerge1080
fixmerge1080:
  %t4361 = phi i64 [ %t4359, %fixfast1078 ], [ %t4360, %fixslow1079 ]
  %t4362 = icmp ne i64 %t4361, 1
  br i1 %t4362, label %then1081, label %else1082
then1081:
  %t4363 = and i64 %self, -8
  %t4364 = inttoptr i64 %t4363 to ptr
  %t4365 = getelementptr i64, ptr %t4364, i64 2
  %t4366 = load i64, ptr %t4365
  ret i64 %t4366
else1082:
  %t4367 = and i64 %self, -8
  %t4368 = inttoptr i64 %t4367 to ptr
  %t4369 = getelementptr i64, ptr %t4368, i64 2
  %t4370 = load i64, ptr %t4369
  %t4371 = and i64 %self, -8
  %t4372 = inttoptr i64 %t4371 to ptr
  %t4373 = getelementptr i64, ptr %t4372, i64 4
  %t4374 = load i64, ptr %t4373
  %t4375 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4375)
  %t4376 = and i64 %t4375, -8
  %t4377 = inttoptr i64 %t4376 to ptr
  %t4378 = load i64, ptr %t4377
  %t4379 = inttoptr i64 %t4378 to ptr
  %t4380 = call fastcc i64%t4379(i64 %t4375, i64 2, i64 %t4374, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4381 = and i64 %self, -8
  %t4382 = inttoptr i64 %t4381 to ptr
  %t4383 = getelementptr i64, ptr %t4382, i64 3
  %t4384 = load i64, ptr %t4383
  call void @rt_check_callable(i64 %t4384)
  %t4385 = and i64 %t4384, -8
  %t4386 = inttoptr i64 %t4385 to ptr
  %t4387 = load i64, ptr %t4386
  %t4388 = inttoptr i64 %t4387 to ptr
  %t4389 = call i64 @rt_list_length(i64 %t4380)
  %t4390 = add i64 0, %t4389
  %t4391 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t4380, i64 8)
  %t4403 = getelementptr i64, ptr %t4391, i64 0
  %t4395 = load i64, ptr %t4403
  %t4404 = getelementptr i64, ptr %t4391, i64 1
  %t4396 = load i64, ptr %t4404
  %t4405 = getelementptr i64, ptr %t4391, i64 2
  %t4397 = load i64, ptr %t4405
  %t4406 = getelementptr i64, ptr %t4391, i64 3
  %t4398 = load i64, ptr %t4406
  %t4407 = getelementptr i64, ptr %t4391, i64 4
  %t4399 = load i64, ptr %t4407
  %t4408 = getelementptr i64, ptr %t4391, i64 5
  %t4400 = load i64, ptr %t4408
  %t4409 = getelementptr i64, ptr %t4391, i64 6
  %t4401 = load i64, ptr %t4409
  %t4410 = getelementptr i64, ptr %t4391, i64 7
  %t4402 = load i64, ptr %t4410
  %t4392 = icmp sgt i64 %t4390, 8
  %t4393 = getelementptr i64, ptr %t4391, i64 8
  %t4394 = select i1 %t4392, ptr %t4393, ptr null
  %t4411 = call fastcc i64%t4388(i64 %t4384, i64 %t4390, i64 %t4395, i64 %t4396, i64 %t4397, i64 %t4398, i64 %t4399, i64 %t4400, i64 %t4401, i64 %t4402, ptr %t4394)
  %t4412 = call i64 @rt_vector_set(i64 %t4370, i64 %a0, i64 %t4411)
  %t4413 = or i64 %a0, 8
  %t4414 = and i64 %t4413, 7
  %t4415 = icmp eq i64 %t4414, 0
  br i1 %t4415, label %fixfast1083, label %fixslow1084
fixfast1083:
  %t4416 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4417 = extractvalue {i64, i1} %t4416, 0
  %t4418 = extractvalue {i64, i1} %t4416, 1
  br i1 %t4418, label %fixslow1084, label %fixmerge1085
fixslow1084:
  %t4419 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1085
fixmerge1085:
  %t4420 = phi i64 [ %t4417, %fixfast1083 ], [ %t4419, %fixslow1084 ]
  %t4421 = musttail call fastcc i64 @"scheme.base:code_935"(i64 %self, i64 1, i64 %t4420, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4421
}

define fastcc i64 @"scheme.base:code:vector-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4422 = icmp sge i64 %argc, 2
  br i1 %t4422, label %argok1087, label %arityerr1086
arityerr1086:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.342)
  unreachable
argok1087:
  %t4423 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4423
  %t4424 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4424
  %t4425 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4425
  %t4426 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4426
  %t4427 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4427
  %t4428 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4428
  %t4429 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4429
  %t4430 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4430
  %t4431 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t4432 = call i64 @rt_null_p(i64 %t4431)
  %t4433 = icmp ne i64 %t4432, 1
  br i1 %t4433, label %then1088, label %else1089
then1088:
  %t4434 = call i64 @rt_vector_length(i64 %a1)
  %t4435 = call i64 @rt_make_vector(i64 %t4434, i64 0)
  %t4436 = call ptr @rt_alloc_words(i64 6)
  %t4437 = ptrtoint ptr %t4436 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_933" to i64), ptr %t4436
  %t4438 = or i64 %t4437, 4
  %t4439 = getelementptr i64, ptr %t4436, i64 1
  store i64 %t4434, ptr %t4439
  %t4440 = getelementptr i64, ptr %t4436, i64 2
  store i64 %t4435, ptr %t4440
  %t4441 = getelementptr i64, ptr %t4436, i64 3
  store i64 %a0, ptr %t4441
  %t4442 = getelementptr i64, ptr %t4436, i64 4
  store i64 %a1, ptr %t4442
  %t4443 = getelementptr i64, ptr %t4436, i64 5
  store i64 %t4438, ptr %t4443
  %t4444 = musttail call fastcc i64 @"scheme.base:code_933"(i64 %t4438, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4444
else1089:
  %t4445 = call i64 @rt_cons(i64 %a1, i64 %t4431)
  %t4446 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4446)
  %t4447 = and i64 %t4446, -8
  %t4448 = inttoptr i64 %t4447 to ptr
  %t4449 = load i64, ptr %t4448
  %t4450 = inttoptr i64 %t4449 to ptr
  %t4451 = call fastcc i64%t4450(i64 %t4446, i64 1, i64 %t4445, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4452 = call i64 @rt_make_vector(i64 %t4451, i64 0)
  %t4453 = call ptr @rt_alloc_words(i64 6)
  %t4454 = ptrtoint ptr %t4453 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_935" to i64), ptr %t4453
  %t4455 = or i64 %t4454, 4
  %t4456 = getelementptr i64, ptr %t4453, i64 1
  store i64 %t4451, ptr %t4456
  %t4457 = getelementptr i64, ptr %t4453, i64 2
  store i64 %t4452, ptr %t4457
  %t4458 = getelementptr i64, ptr %t4453, i64 3
  store i64 %a0, ptr %t4458
  %t4459 = getelementptr i64, ptr %t4453, i64 4
  store i64 %t4445, ptr %t4459
  %t4460 = getelementptr i64, ptr %t4453, i64 5
  store i64 %t4455, ptr %t4460
  %t4461 = musttail call fastcc i64 @"scheme.base:code_935"(i64 %t4455, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4461
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4462 = call i64 @rt_null_p(i64 2)
  %t4463 = icmp ne i64 %t4462, 1
  br i1 %t4463, label %then1090, label %else1091
then1090:
  %t4464 = call i64 @rt_vector_length(i64 %a1)
  %t4465 = call i64 @rt_make_vector(i64 %t4464, i64 0)
  %t4466 = call ptr @rt_alloc_words(i64 6)
  %t4467 = ptrtoint ptr %t4466 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_933" to i64), ptr %t4466
  %t4468 = or i64 %t4467, 4
  %t4469 = getelementptr i64, ptr %t4466, i64 1
  store i64 %t4464, ptr %t4469
  %t4470 = getelementptr i64, ptr %t4466, i64 2
  store i64 %t4465, ptr %t4470
  %t4471 = getelementptr i64, ptr %t4466, i64 3
  store i64 %a0, ptr %t4471
  %t4472 = getelementptr i64, ptr %t4466, i64 4
  store i64 %a1, ptr %t4472
  %t4473 = getelementptr i64, ptr %t4466, i64 5
  store i64 %t4468, ptr %t4473
  %t4474 = musttail call fastcc i64 @"scheme.base:code_933"(i64 %t4468, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4474
else1091:
  %t4475 = call i64 @rt_cons(i64 %a1, i64 2)
  %t4476 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4476)
  %t4477 = and i64 %t4476, -8
  %t4478 = inttoptr i64 %t4477 to ptr
  %t4479 = load i64, ptr %t4478
  %t4480 = inttoptr i64 %t4479 to ptr
  %t4481 = call fastcc i64%t4480(i64 %t4476, i64 1, i64 %t4475, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4482 = call i64 @rt_make_vector(i64 %t4481, i64 0)
  %t4483 = call ptr @rt_alloc_words(i64 6)
  %t4484 = ptrtoint ptr %t4483 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_935" to i64), ptr %t4483
  %t4485 = or i64 %t4484, 4
  %t4486 = getelementptr i64, ptr %t4483, i64 1
  store i64 %t4481, ptr %t4486
  %t4487 = getelementptr i64, ptr %t4483, i64 2
  store i64 %t4482, ptr %t4487
  %t4488 = getelementptr i64, ptr %t4483, i64 3
  store i64 %a0, ptr %t4488
  %t4489 = getelementptr i64, ptr %t4483, i64 4
  store i64 %t4475, ptr %t4489
  %t4490 = getelementptr i64, ptr %t4483, i64 5
  store i64 %t4485, ptr %t4490
  %t4491 = musttail call fastcc i64 @"scheme.base:code_935"(i64 %t4485, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4491
}

define fastcc i64 @"scheme.base:code_952"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4495 = icmp eq i64 %argc, 1
  br i1 %t4495, label %argok1093, label %arityerr1092
arityerr1092:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.344)
  unreachable
argok1093:
  %t4496 = and i64 %self, -8
  %t4497 = inttoptr i64 %t4496 to ptr
  %t4498 = getelementptr i64, ptr %t4497, i64 1
  %t4499 = load i64, ptr %t4498
  %t4500 = or i64 %a0, %t4499
  %t4501 = and i64 %t4500, 7
  %t4502 = icmp eq i64 %t4501, 0
  br i1 %t4502, label %fixfast1094, label %fixslow1095
fixfast1094:
  %t4503 = icmp eq i64 %a0, %t4499
  %t4504 = select i1 %t4503, i64 257, i64 1
  br label %fixmerge1096
fixslow1095:
  %t4505 = call i64 @rt_num_eq(i64 %a0, i64 %t4499)
  br label %fixmerge1096
fixmerge1096:
  %t4506 = phi i64 [ %t4504, %fixfast1094 ], [ %t4505, %fixslow1095 ]
  %t4507 = icmp ne i64 %t4506, 1
  br i1 %t4507, label %then1097, label %else1098
then1097:
  %t4508 = load i64, ptr @"emit.internal:void"
  %t4509 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4508, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4509
else1098:
  %t4510 = and i64 %self, -8
  %t4511 = inttoptr i64 %t4510 to ptr
  %t4512 = getelementptr i64, ptr %t4511, i64 3
  %t4513 = load i64, ptr %t4512
  %t4514 = call i64 @rt_vector_ref(i64 %t4513, i64 %a0)
  %t4515 = and i64 %self, -8
  %t4516 = inttoptr i64 %t4515 to ptr
  %t4517 = getelementptr i64, ptr %t4516, i64 2
  %t4518 = load i64, ptr %t4517
  call void @rt_check_callable(i64 %t4518)
  %t4519 = and i64 %t4518, -8
  %t4520 = inttoptr i64 %t4519 to ptr
  %t4521 = load i64, ptr %t4520
  %t4522 = inttoptr i64 %t4521 to ptr
  %t4523 = call fastcc i64%t4522(i64 %t4518, i64 1, i64 %t4514, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4524 = or i64 %a0, 8
  %t4525 = and i64 %t4524, 7
  %t4526 = icmp eq i64 %t4525, 0
  br i1 %t4526, label %fixfast1099, label %fixslow1100
fixfast1099:
  %t4527 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4528 = extractvalue {i64, i1} %t4527, 0
  %t4529 = extractvalue {i64, i1} %t4527, 1
  br i1 %t4529, label %fixslow1100, label %fixmerge1101
fixslow1100:
  %t4530 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1101
fixmerge1101:
  %t4531 = phi i64 [ %t4528, %fixfast1099 ], [ %t4530, %fixslow1100 ]
  %t4532 = musttail call fastcc i64 @"scheme.base:code_952"(i64 %self, i64 1, i64 %t4531, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4532
}

define fastcc i64 @"scheme.base:code_954"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4533 = icmp eq i64 %argc, 1
  br i1 %t4533, label %argok1103, label %arityerr1102
arityerr1102:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.346)
  unreachable
argok1103:
  %t4534 = and i64 %self, -8
  %t4535 = inttoptr i64 %t4534 to ptr
  %t4536 = getelementptr i64, ptr %t4535, i64 1
  %t4537 = load i64, ptr %t4536
  %t4538 = or i64 %a0, %t4537
  %t4539 = and i64 %t4538, 7
  %t4540 = icmp eq i64 %t4539, 0
  br i1 %t4540, label %fixfast1104, label %fixslow1105
fixfast1104:
  %t4541 = icmp eq i64 %a0, %t4537
  %t4542 = select i1 %t4541, i64 257, i64 1
  br label %fixmerge1106
fixslow1105:
  %t4543 = call i64 @rt_num_eq(i64 %a0, i64 %t4537)
  br label %fixmerge1106
fixmerge1106:
  %t4544 = phi i64 [ %t4542, %fixfast1104 ], [ %t4543, %fixslow1105 ]
  %t4545 = icmp ne i64 %t4544, 1
  br i1 %t4545, label %then1107, label %else1108
then1107:
  %t4546 = load i64, ptr @"emit.internal:void"
  %t4547 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4546, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4547
else1108:
  %t4548 = and i64 %self, -8
  %t4549 = inttoptr i64 %t4548 to ptr
  %t4550 = getelementptr i64, ptr %t4549, i64 3
  %t4551 = load i64, ptr %t4550
  %t4552 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4552)
  %t4553 = and i64 %t4552, -8
  %t4554 = inttoptr i64 %t4553 to ptr
  %t4555 = load i64, ptr %t4554
  %t4556 = inttoptr i64 %t4555 to ptr
  %t4557 = call fastcc i64%t4556(i64 %t4552, i64 2, i64 %t4551, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4558 = and i64 %self, -8
  %t4559 = inttoptr i64 %t4558 to ptr
  %t4560 = getelementptr i64, ptr %t4559, i64 2
  %t4561 = load i64, ptr %t4560
  call void @rt_check_callable(i64 %t4561)
  %t4562 = and i64 %t4561, -8
  %t4563 = inttoptr i64 %t4562 to ptr
  %t4564 = load i64, ptr %t4563
  %t4565 = inttoptr i64 %t4564 to ptr
  %t4566 = call i64 @rt_list_length(i64 %t4557)
  %t4567 = add i64 0, %t4566
  %t4568 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t4557, i64 8)
  %t4580 = getelementptr i64, ptr %t4568, i64 0
  %t4572 = load i64, ptr %t4580
  %t4581 = getelementptr i64, ptr %t4568, i64 1
  %t4573 = load i64, ptr %t4581
  %t4582 = getelementptr i64, ptr %t4568, i64 2
  %t4574 = load i64, ptr %t4582
  %t4583 = getelementptr i64, ptr %t4568, i64 3
  %t4575 = load i64, ptr %t4583
  %t4584 = getelementptr i64, ptr %t4568, i64 4
  %t4576 = load i64, ptr %t4584
  %t4585 = getelementptr i64, ptr %t4568, i64 5
  %t4577 = load i64, ptr %t4585
  %t4586 = getelementptr i64, ptr %t4568, i64 6
  %t4578 = load i64, ptr %t4586
  %t4587 = getelementptr i64, ptr %t4568, i64 7
  %t4579 = load i64, ptr %t4587
  %t4569 = icmp sgt i64 %t4567, 8
  %t4570 = getelementptr i64, ptr %t4568, i64 8
  %t4571 = select i1 %t4569, ptr %t4570, ptr null
  %t4588 = call fastcc i64%t4565(i64 %t4561, i64 %t4567, i64 %t4572, i64 %t4573, i64 %t4574, i64 %t4575, i64 %t4576, i64 %t4577, i64 %t4578, i64 %t4579, ptr %t4571)
  %t4589 = or i64 %a0, 8
  %t4590 = and i64 %t4589, 7
  %t4591 = icmp eq i64 %t4590, 0
  br i1 %t4591, label %fixfast1109, label %fixslow1110
fixfast1109:
  %t4592 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4593 = extractvalue {i64, i1} %t4592, 0
  %t4594 = extractvalue {i64, i1} %t4592, 1
  br i1 %t4594, label %fixslow1110, label %fixmerge1111
fixslow1110:
  %t4595 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1111
fixmerge1111:
  %t4596 = phi i64 [ %t4593, %fixfast1109 ], [ %t4595, %fixslow1110 ]
  %t4597 = musttail call fastcc i64 @"scheme.base:code_954"(i64 %self, i64 1, i64 %t4596, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4597
}

define fastcc i64 @"scheme.base:code:vector-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4598 = icmp sge i64 %argc, 2
  br i1 %t4598, label %argok1113, label %arityerr1112
arityerr1112:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.348)
  unreachable
argok1113:
  %t4599 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4599
  %t4600 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4600
  %t4601 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4601
  %t4602 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4602
  %t4603 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4603
  %t4604 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4604
  %t4605 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4605
  %t4606 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4606
  %t4607 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t4608 = call i64 @rt_null_p(i64 %t4607)
  %t4609 = icmp ne i64 %t4608, 1
  br i1 %t4609, label %then1114, label %else1115
then1114:
  %t4610 = call i64 @rt_vector_length(i64 %a1)
  %t4611 = call ptr @rt_alloc_words(i64 5)
  %t4612 = ptrtoint ptr %t4611 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_952" to i64), ptr %t4611
  %t4613 = or i64 %t4612, 4
  %t4614 = getelementptr i64, ptr %t4611, i64 1
  store i64 %t4610, ptr %t4614
  %t4615 = getelementptr i64, ptr %t4611, i64 2
  store i64 %a0, ptr %t4615
  %t4616 = getelementptr i64, ptr %t4611, i64 3
  store i64 %a1, ptr %t4616
  %t4617 = getelementptr i64, ptr %t4611, i64 4
  store i64 %t4613, ptr %t4617
  %t4618 = musttail call fastcc i64 @"scheme.base:code_952"(i64 %t4613, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4618
else1115:
  %t4619 = call i64 @rt_cons(i64 %a1, i64 %t4607)
  %t4620 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4620)
  %t4621 = and i64 %t4620, -8
  %t4622 = inttoptr i64 %t4621 to ptr
  %t4623 = load i64, ptr %t4622
  %t4624 = inttoptr i64 %t4623 to ptr
  %t4625 = call fastcc i64%t4624(i64 %t4620, i64 1, i64 %t4619, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4626 = call ptr @rt_alloc_words(i64 5)
  %t4627 = ptrtoint ptr %t4626 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_954" to i64), ptr %t4626
  %t4628 = or i64 %t4627, 4
  %t4629 = getelementptr i64, ptr %t4626, i64 1
  store i64 %t4625, ptr %t4629
  %t4630 = getelementptr i64, ptr %t4626, i64 2
  store i64 %a0, ptr %t4630
  %t4631 = getelementptr i64, ptr %t4626, i64 3
  store i64 %t4619, ptr %t4631
  %t4632 = getelementptr i64, ptr %t4626, i64 4
  store i64 %t4628, ptr %t4632
  %t4633 = musttail call fastcc i64 @"scheme.base:code_954"(i64 %t4628, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4633
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4634 = call i64 @rt_null_p(i64 2)
  %t4635 = icmp ne i64 %t4634, 1
  br i1 %t4635, label %then1116, label %else1117
then1116:
  %t4636 = call i64 @rt_vector_length(i64 %a1)
  %t4637 = call ptr @rt_alloc_words(i64 5)
  %t4638 = ptrtoint ptr %t4637 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_952" to i64), ptr %t4637
  %t4639 = or i64 %t4638, 4
  %t4640 = getelementptr i64, ptr %t4637, i64 1
  store i64 %t4636, ptr %t4640
  %t4641 = getelementptr i64, ptr %t4637, i64 2
  store i64 %a0, ptr %t4641
  %t4642 = getelementptr i64, ptr %t4637, i64 3
  store i64 %a1, ptr %t4642
  %t4643 = getelementptr i64, ptr %t4637, i64 4
  store i64 %t4639, ptr %t4643
  %t4644 = musttail call fastcc i64 @"scheme.base:code_952"(i64 %t4639, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4644
else1117:
  %t4645 = call i64 @rt_cons(i64 %a1, i64 2)
  %t4646 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4646)
  %t4647 = and i64 %t4646, -8
  %t4648 = inttoptr i64 %t4647 to ptr
  %t4649 = load i64, ptr %t4648
  %t4650 = inttoptr i64 %t4649 to ptr
  %t4651 = call fastcc i64%t4650(i64 %t4646, i64 1, i64 %t4645, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4652 = call ptr @rt_alloc_words(i64 5)
  %t4653 = ptrtoint ptr %t4652 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_954" to i64), ptr %t4652
  %t4654 = or i64 %t4653, 4
  %t4655 = getelementptr i64, ptr %t4652, i64 1
  store i64 %t4651, ptr %t4655
  %t4656 = getelementptr i64, ptr %t4652, i64 2
  store i64 %a0, ptr %t4656
  %t4657 = getelementptr i64, ptr %t4652, i64 3
  store i64 %t4645, ptr %t4657
  %t4658 = getelementptr i64, ptr %t4652, i64 4
  store i64 %t4654, ptr %t4658
  %t4659 = musttail call fastcc i64 @"scheme.base:code_954"(i64 %t4654, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4659
}

define fastcc i64 @"scheme.base:code:vec-min-len"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4663 = icmp eq i64 %argc, 1
  br i1 %t4663, label %argok1119, label %arityerr1118
arityerr1118:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.350)
  unreachable
argok1119:
  %t4664 = call i64 @rt_cdr(i64 %a0)
  %t4665 = call i64 @rt_null_p(i64 %t4664)
  %t4666 = icmp ne i64 %t4665, 1
  br i1 %t4666, label %then1120, label %else1121
then1120:
  %t4667 = call i64 @rt_car(i64 %a0)
  %t4668 = call i64 @rt_vector_length(i64 %t4667)
  ret i64 %t4668
else1121:
  %t4669 = call i64 @rt_car(i64 %a0)
  %t4670 = call i64 @rt_vector_length(i64 %t4669)
  %t4671 = call i64 @rt_cdr(i64 %a0)
  %t4672 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4672)
  %t4673 = and i64 %t4672, -8
  %t4674 = inttoptr i64 %t4673 to ptr
  %t4675 = load i64, ptr %t4674
  %t4676 = inttoptr i64 %t4675 to ptr
  %t4677 = call fastcc i64%t4676(i64 %t4672, i64 1, i64 %t4671, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4678 = or i64 %t4670, %t4677
  %t4679 = and i64 %t4678, 7
  %t4680 = icmp eq i64 %t4679, 0
  br i1 %t4680, label %fixfast1122, label %fixslow1123
fixfast1122:
  %t4681 = icmp slt i64 %t4670, %t4677
  %t4682 = select i1 %t4681, i64 257, i64 1
  br label %fixmerge1124
fixslow1123:
  %t4683 = call i64 @rt_lt(i64 %t4670, i64 %t4677)
  br label %fixmerge1124
fixmerge1124:
  %t4684 = phi i64 [ %t4682, %fixfast1122 ], [ %t4683, %fixslow1123 ]
  %t4685 = icmp ne i64 %t4684, 1
  br i1 %t4685, label %then1125, label %else1126
then1125:
  ret i64 %t4670
else1126:
  ret i64 %t4677
}

define fastcc i64 @"scheme.base:code:vec-nth"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4689 = icmp eq i64 %argc, 2
  br i1 %t4689, label %argok1128, label %arityerr1127
arityerr1127:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.352)
  unreachable
argok1128:
  %t4690 = call i64 @rt_null_p(i64 %a0)
  %t4691 = icmp ne i64 %t4690, 1
  br i1 %t4691, label %then1129, label %else1130
then1129:
  ret i64 2
else1130:
  %t4692 = call i64 @rt_car(i64 %a0)
  %t4693 = call i64 @rt_vector_ref(i64 %t4692, i64 %a1)
  %t4694 = call i64 @rt_cdr(i64 %a0)
  %t4695 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4695)
  %t4696 = and i64 %t4695, -8
  %t4697 = inttoptr i64 %t4696 to ptr
  %t4698 = load i64, ptr %t4697
  %t4699 = inttoptr i64 %t4698 to ptr
  %t4700 = call fastcc i64%t4699(i64 %t4695, i64 2, i64 %t4694, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4701 = call i64 @rt_cons(i64 %t4693, i64 %t4700)
  ret i64 %t4701
}

define fastcc i64 @"scheme.base:code_976"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4705 = icmp eq i64 %argc, 1
  br i1 %t4705, label %argok1132, label %arityerr1131
arityerr1131:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.354)
  unreachable
argok1132:
  %t4706 = and i64 %self, -8
  %t4707 = inttoptr i64 %t4706 to ptr
  %t4708 = getelementptr i64, ptr %t4707, i64 1
  %t4709 = load i64, ptr %t4708
  %t4710 = or i64 %a0, %t4709
  %t4711 = and i64 %t4710, 7
  %t4712 = icmp eq i64 %t4711, 0
  br i1 %t4712, label %fixfast1133, label %fixslow1134
fixfast1133:
  %t4713 = icmp eq i64 %a0, %t4709
  %t4714 = select i1 %t4713, i64 257, i64 1
  br label %fixmerge1135
fixslow1134:
  %t4715 = call i64 @rt_num_eq(i64 %a0, i64 %t4709)
  br label %fixmerge1135
fixmerge1135:
  %t4716 = phi i64 [ %t4714, %fixfast1133 ], [ %t4715, %fixslow1134 ]
  %t4717 = icmp ne i64 %t4716, 1
  br i1 %t4717, label %then1136, label %else1137
then1136:
  %t4718 = and i64 %self, -8
  %t4719 = inttoptr i64 %t4718 to ptr
  %t4720 = getelementptr i64, ptr %t4719, i64 2
  %t4721 = load i64, ptr %t4720
  ret i64 %t4721
else1137:
  %t4722 = and i64 %self, -8
  %t4723 = inttoptr i64 %t4722 to ptr
  %t4724 = getelementptr i64, ptr %t4723, i64 2
  %t4725 = load i64, ptr %t4724
  %t4726 = and i64 %self, -8
  %t4727 = inttoptr i64 %t4726 to ptr
  %t4728 = getelementptr i64, ptr %t4727, i64 3
  %t4729 = load i64, ptr %t4728
  %t4730 = or i64 %a0, %t4729
  %t4731 = and i64 %t4730, 7
  %t4732 = icmp eq i64 %t4731, 0
  br i1 %t4732, label %fixfast1138, label %fixslow1139
fixfast1138:
  %t4733 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t4729)
  %t4734 = extractvalue {i64, i1} %t4733, 0
  %t4735 = extractvalue {i64, i1} %t4733, 1
  br i1 %t4735, label %fixslow1139, label %fixmerge1140
fixslow1139:
  %t4736 = call i64 @rt_sub(i64 %a0, i64 %t4729)
  br label %fixmerge1140
fixmerge1140:
  %t4737 = phi i64 [ %t4734, %fixfast1138 ], [ %t4736, %fixslow1139 ]
  %t4738 = and i64 %self, -8
  %t4739 = inttoptr i64 %t4738 to ptr
  %t4740 = getelementptr i64, ptr %t4739, i64 4
  %t4741 = load i64, ptr %t4740
  %t4742 = call i64 @rt_string_ref(i64 %t4741, i64 %a0)
  %t4743 = call i64 @rt_vector_set(i64 %t4725, i64 %t4737, i64 %t4742)
  %t4744 = or i64 %a0, 8
  %t4745 = and i64 %t4744, 7
  %t4746 = icmp eq i64 %t4745, 0
  br i1 %t4746, label %fixfast1141, label %fixslow1142
fixfast1141:
  %t4747 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4748 = extractvalue {i64, i1} %t4747, 0
  %t4749 = extractvalue {i64, i1} %t4747, 1
  br i1 %t4749, label %fixslow1142, label %fixmerge1143
fixslow1142:
  %t4750 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1143
fixmerge1143:
  %t4751 = phi i64 [ %t4748, %fixfast1141 ], [ %t4750, %fixslow1142 ]
  %t4752 = musttail call fastcc i64 @"scheme.base:code_976"(i64 %self, i64 1, i64 %t4751, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4752
}

define fastcc i64 @"scheme.base:code:string->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4753 = icmp sge i64 %argc, 1
  br i1 %t4753, label %argok1145, label %arityerr1144
arityerr1144:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.356)
  unreachable
argok1145:
  %t4754 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4754
  %t4755 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4755
  %t4756 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4756
  %t4757 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4757
  %t4758 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4758
  %t4759 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4759
  %t4760 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4760
  %t4761 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4761
  %t4762 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t4763 = call i64 @rt_string_length(i64 %a0)
  %t4764 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4764)
  %t4765 = and i64 %t4764, -8
  %t4766 = inttoptr i64 %t4765 to ptr
  %t4767 = load i64, ptr %t4766
  %t4768 = inttoptr i64 %t4767 to ptr
  %t4769 = call fastcc i64%t4768(i64 %t4764, i64 1, i64 %t4762, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4770 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4770)
  %t4771 = and i64 %t4770, -8
  %t4772 = inttoptr i64 %t4771 to ptr
  %t4773 = load i64, ptr %t4772
  %t4774 = inttoptr i64 %t4773 to ptr
  %t4775 = call fastcc i64%t4774(i64 %t4770, i64 2, i64 %t4762, i64 %t4763, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4776 = load i64, ptr @.sym.slot.358
  %t4777 = icmp eq i64 %t4776, 0
  br i1 %t4777, label %intern1146, label %interned1147
intern1146:
  %t4778 = call i64 @rt_intern(ptr @.str.sym.357)
  store i64 %t4778, ptr @.sym.slot.358
  br label %interned1147
interned1147:
  %t4779 = phi i64 [ %t4776, %argok1145 ], [ %t4778, %intern1146 ]
  %t4780 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4780)
  %t4781 = and i64 %t4780, -8
  %t4782 = inttoptr i64 %t4781 to ptr
  %t4783 = load i64, ptr %t4782
  %t4784 = inttoptr i64 %t4783 to ptr
  %t4785 = call fastcc i64%t4784(i64 %t4780, i64 4, i64 %t4779, i64 %t4769, i64 %t4775, i64 %t4763, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4786 = or i64 %t4775, %t4769
  %t4787 = and i64 %t4786, 7
  %t4788 = icmp eq i64 %t4787, 0
  br i1 %t4788, label %fixfast1148, label %fixslow1149
fixfast1148:
  %t4789 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4775, i64 %t4769)
  %t4790 = extractvalue {i64, i1} %t4789, 0
  %t4791 = extractvalue {i64, i1} %t4789, 1
  br i1 %t4791, label %fixslow1149, label %fixmerge1150
fixslow1149:
  %t4792 = call i64 @rt_sub(i64 %t4775, i64 %t4769)
  br label %fixmerge1150
fixmerge1150:
  %t4793 = phi i64 [ %t4790, %fixfast1148 ], [ %t4792, %fixslow1149 ]
  %t4794 = call i64 @rt_make_vector(i64 %t4793, i64 0)
  %t4795 = call ptr @rt_alloc_words(i64 6)
  %t4796 = ptrtoint ptr %t4795 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_976" to i64), ptr %t4795
  %t4797 = or i64 %t4796, 4
  %t4798 = getelementptr i64, ptr %t4795, i64 1
  store i64 %t4775, ptr %t4798
  %t4799 = getelementptr i64, ptr %t4795, i64 2
  store i64 %t4794, ptr %t4799
  %t4800 = getelementptr i64, ptr %t4795, i64 3
  store i64 %t4769, ptr %t4800
  %t4801 = getelementptr i64, ptr %t4795, i64 4
  store i64 %a0, ptr %t4801
  %t4802 = getelementptr i64, ptr %t4795, i64 5
  store i64 %t4797, ptr %t4802
  %t4803 = musttail call fastcc i64 @"scheme.base:code_976"(i64 %t4797, i64 1, i64 %t4769, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4803
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4804 = call i64 @rt_string_length(i64 %a0)
  %t4805 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4805)
  %t4806 = and i64 %t4805, -8
  %t4807 = inttoptr i64 %t4806 to ptr
  %t4808 = load i64, ptr %t4807
  %t4809 = inttoptr i64 %t4808 to ptr
  %t4810 = call fastcc i64%t4809(i64 %t4805, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4811 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4811)
  %t4812 = and i64 %t4811, -8
  %t4813 = inttoptr i64 %t4812 to ptr
  %t4814 = load i64, ptr %t4813
  %t4815 = inttoptr i64 %t4814 to ptr
  %t4816 = call fastcc i64%t4815(i64 %t4811, i64 2, i64 2, i64 %t4804, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4817 = load i64, ptr @.sym.slot.358
  %t4818 = icmp eq i64 %t4817, 0
  br i1 %t4818, label %intern1151, label %interned1152
intern1151:
  %t4819 = call i64 @rt_intern(ptr @.str.sym.357)
  store i64 %t4819, ptr @.sym.slot.358
  br label %interned1152
interned1152:
  %t4820 = phi i64 [ %t4817, %entry ], [ %t4819, %intern1151 ]
  %t4821 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4821)
  %t4822 = and i64 %t4821, -8
  %t4823 = inttoptr i64 %t4822 to ptr
  %t4824 = load i64, ptr %t4823
  %t4825 = inttoptr i64 %t4824 to ptr
  %t4826 = call fastcc i64%t4825(i64 %t4821, i64 4, i64 %t4820, i64 %t4810, i64 %t4816, i64 %t4804, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4827 = or i64 %t4816, %t4810
  %t4828 = and i64 %t4827, 7
  %t4829 = icmp eq i64 %t4828, 0
  br i1 %t4829, label %fixfast1153, label %fixslow1154
fixfast1153:
  %t4830 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4816, i64 %t4810)
  %t4831 = extractvalue {i64, i1} %t4830, 0
  %t4832 = extractvalue {i64, i1} %t4830, 1
  br i1 %t4832, label %fixslow1154, label %fixmerge1155
fixslow1154:
  %t4833 = call i64 @rt_sub(i64 %t4816, i64 %t4810)
  br label %fixmerge1155
fixmerge1155:
  %t4834 = phi i64 [ %t4831, %fixfast1153 ], [ %t4833, %fixslow1154 ]
  %t4835 = call i64 @rt_make_vector(i64 %t4834, i64 0)
  %t4836 = call ptr @rt_alloc_words(i64 6)
  %t4837 = ptrtoint ptr %t4836 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_976" to i64), ptr %t4836
  %t4838 = or i64 %t4837, 4
  %t4839 = getelementptr i64, ptr %t4836, i64 1
  store i64 %t4816, ptr %t4839
  %t4840 = getelementptr i64, ptr %t4836, i64 2
  store i64 %t4835, ptr %t4840
  %t4841 = getelementptr i64, ptr %t4836, i64 3
  store i64 %t4810, ptr %t4841
  %t4842 = getelementptr i64, ptr %t4836, i64 4
  store i64 %a0, ptr %t4842
  %t4843 = getelementptr i64, ptr %t4836, i64 5
  store i64 %t4838, ptr %t4843
  %t4844 = musttail call fastcc i64 @"scheme.base:code_976"(i64 %t4838, i64 1, i64 %t4810, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4844
}

define fastcc i64 @"scheme.base:code:vector->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4848 = icmp sge i64 %argc, 1
  br i1 %t4848, label %argok1157, label %arityerr1156
arityerr1156:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.360)
  unreachable
argok1157:
  %t4849 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4849
  %t4850 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4850
  %t4851 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4851
  %t4852 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4852
  %t4853 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4853
  %t4854 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4854
  %t4855 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4855
  %t4856 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4856
  %t4857 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t4858 = call i64 @rt_vector_length(i64 %a0)
  %t4859 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4859)
  %t4860 = and i64 %t4859, -8
  %t4861 = inttoptr i64 %t4860 to ptr
  %t4862 = load i64, ptr %t4861
  %t4863 = inttoptr i64 %t4862 to ptr
  %t4864 = call fastcc i64%t4863(i64 %t4859, i64 1, i64 %t4857, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4865 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4865)
  %t4866 = and i64 %t4865, -8
  %t4867 = inttoptr i64 %t4866 to ptr
  %t4868 = load i64, ptr %t4867
  %t4869 = inttoptr i64 %t4868 to ptr
  %t4870 = call fastcc i64%t4869(i64 %t4865, i64 2, i64 %t4857, i64 %t4858, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4871 = load i64, ptr @.sym.slot.362
  %t4872 = icmp eq i64 %t4871, 0
  br i1 %t4872, label %intern1158, label %interned1159
intern1158:
  %t4873 = call i64 @rt_intern(ptr @.str.sym.361)
  store i64 %t4873, ptr @.sym.slot.362
  br label %interned1159
interned1159:
  %t4874 = phi i64 [ %t4871, %argok1157 ], [ %t4873, %intern1158 ]
  %t4875 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4875)
  %t4876 = and i64 %t4875, -8
  %t4877 = inttoptr i64 %t4876 to ptr
  %t4878 = load i64, ptr %t4877
  %t4879 = inttoptr i64 %t4878 to ptr
  %t4880 = call fastcc i64%t4879(i64 %t4875, i64 4, i64 %t4874, i64 %t4864, i64 %t4870, i64 %t4858, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4881 = load i64, ptr @"scheme.base:vector->list"
  call void @rt_check_callable(i64 %t4881)
  %t4882 = and i64 %t4881, -8
  %t4883 = inttoptr i64 %t4882 to ptr
  %t4884 = load i64, ptr %t4883
  %t4885 = inttoptr i64 %t4884 to ptr
  %t4886 = call fastcc i64%t4885(i64 %t4881, i64 3, i64 %a0, i64 %t4864, i64 %t4870, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4887 = call i64 @rt_list_to_string(i64 %t4886)
  ret i64 %t4887
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4888 = call i64 @rt_vector_length(i64 %a0)
  %t4889 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4889)
  %t4890 = and i64 %t4889, -8
  %t4891 = inttoptr i64 %t4890 to ptr
  %t4892 = load i64, ptr %t4891
  %t4893 = inttoptr i64 %t4892 to ptr
  %t4894 = call fastcc i64%t4893(i64 %t4889, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4895 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4895)
  %t4896 = and i64 %t4895, -8
  %t4897 = inttoptr i64 %t4896 to ptr
  %t4898 = load i64, ptr %t4897
  %t4899 = inttoptr i64 %t4898 to ptr
  %t4900 = call fastcc i64%t4899(i64 %t4895, i64 2, i64 2, i64 %t4888, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4901 = load i64, ptr @.sym.slot.362
  %t4902 = icmp eq i64 %t4901, 0
  br i1 %t4902, label %intern1160, label %interned1161
intern1160:
  %t4903 = call i64 @rt_intern(ptr @.str.sym.361)
  store i64 %t4903, ptr @.sym.slot.362
  br label %interned1161
interned1161:
  %t4904 = phi i64 [ %t4901, %entry ], [ %t4903, %intern1160 ]
  %t4905 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4905)
  %t4906 = and i64 %t4905, -8
  %t4907 = inttoptr i64 %t4906 to ptr
  %t4908 = load i64, ptr %t4907
  %t4909 = inttoptr i64 %t4908 to ptr
  %t4910 = call fastcc i64%t4909(i64 %t4905, i64 4, i64 %t4904, i64 %t4894, i64 %t4900, i64 %t4888, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4911 = load i64, ptr @"scheme.base:vector->list"
  call void @rt_check_callable(i64 %t4911)
  %t4912 = and i64 %t4911, -8
  %t4913 = inttoptr i64 %t4912 to ptr
  %t4914 = load i64, ptr %t4913
  %t4915 = inttoptr i64 %t4914 to ptr
  %t4916 = call fastcc i64%t4915(i64 %t4911, i64 3, i64 %a0, i64 %t4894, i64 %t4900, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4917 = call i64 @rt_list_to_string(i64 %t4916)
  ret i64 %t4917
}

define fastcc i64 @"scheme.base:code_996"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4921 = icmp eq i64 %argc, 1
  br i1 %t4921, label %argok1163, label %arityerr1162
arityerr1162:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.364)
  unreachable
argok1163:
  %t4922 = and i64 %self, -8
  %t4923 = inttoptr i64 %t4922 to ptr
  %t4924 = getelementptr i64, ptr %t4923, i64 1
  %t4925 = load i64, ptr %t4924
  %t4926 = or i64 %a0, %t4925
  %t4927 = and i64 %t4926, 7
  %t4928 = icmp eq i64 %t4927, 0
  br i1 %t4928, label %fixfast1164, label %fixslow1165
fixfast1164:
  %t4929 = icmp eq i64 %a0, %t4925
  %t4930 = select i1 %t4929, i64 257, i64 1
  br label %fixmerge1166
fixslow1165:
  %t4931 = call i64 @rt_num_eq(i64 %a0, i64 %t4925)
  br label %fixmerge1166
fixmerge1166:
  %t4932 = phi i64 [ %t4930, %fixfast1164 ], [ %t4931, %fixslow1165 ]
  %t4933 = icmp ne i64 %t4932, 1
  br i1 %t4933, label %then1167, label %else1168
then1167:
  %t4934 = and i64 %self, -8
  %t4935 = inttoptr i64 %t4934 to ptr
  %t4936 = getelementptr i64, ptr %t4935, i64 2
  %t4937 = load i64, ptr %t4936
  ret i64 %t4937
else1168:
  %t4938 = and i64 %self, -8
  %t4939 = inttoptr i64 %t4938 to ptr
  %t4940 = getelementptr i64, ptr %t4939, i64 3
  %t4941 = load i64, ptr %t4940
  %t4942 = and i64 %self, -8
  %t4943 = inttoptr i64 %t4942 to ptr
  %t4944 = getelementptr i64, ptr %t4943, i64 4
  %t4945 = load i64, ptr %t4944
  %t4946 = and i64 %self, -8
  %t4947 = inttoptr i64 %t4946 to ptr
  %t4948 = getelementptr i64, ptr %t4947, i64 5
  %t4949 = load i64, ptr %t4948
  %t4950 = and i64 %self, -8
  %t4951 = inttoptr i64 %t4950 to ptr
  %t4952 = getelementptr i64, ptr %t4951, i64 6
  %t4953 = load i64, ptr %t4952
  %t4954 = load i64, ptr @"scheme.base:str-map-call"
  call void @rt_check_callable(i64 %t4954)
  %t4955 = and i64 %t4954, -8
  %t4956 = inttoptr i64 %t4955 to ptr
  %t4957 = load i64, ptr %t4956
  %t4958 = inttoptr i64 %t4957 to ptr
  %t4959 = call fastcc i64%t4958(i64 %t4954, i64 5, i64 %t4941, i64 %t4945, i64 %t4949, i64 %t4953, i64 %a0, i64 0, i64 0, i64 0, ptr null)
  %t4960 = call i64 @rt_char_p(i64 %t4959)
  %t4961 = icmp ne i64 %t4960, 1
  br i1 %t4961, label %then1169, label %else1170
then1169:
  %t4962 = and i64 %self, -8
  %t4963 = inttoptr i64 %t4962 to ptr
  %t4964 = getelementptr i64, ptr %t4963, i64 2
  %t4965 = load i64, ptr %t4964
  %t4966 = call i64 @rt_string_set(i64 %t4965, i64 %a0, i64 %t4959)
  %t4967 = or i64 %a0, 8
  %t4968 = and i64 %t4967, 7
  %t4969 = icmp eq i64 %t4968, 0
  br i1 %t4969, label %fixfast1171, label %fixslow1172
fixfast1171:
  %t4970 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4971 = extractvalue {i64, i1} %t4970, 0
  %t4972 = extractvalue {i64, i1} %t4970, 1
  br i1 %t4972, label %fixslow1172, label %fixmerge1173
fixslow1172:
  %t4973 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1173
fixmerge1173:
  %t4974 = phi i64 [ %t4971, %fixfast1171 ], [ %t4973, %fixslow1172 ]
  %t4975 = musttail call fastcc i64 @"scheme.base:code_996"(i64 %self, i64 1, i64 %t4974, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4975
else1170:
  %t4976 = and i64 %self, -8
  %t4977 = inttoptr i64 %t4976 to ptr
  %t4978 = getelementptr i64, ptr %t4977, i64 3
  %t4979 = load i64, ptr %t4978
  %t4980 = and i64 %self, -8
  %t4981 = inttoptr i64 %t4980 to ptr
  %t4982 = getelementptr i64, ptr %t4981, i64 4
  %t4983 = load i64, ptr %t4982
  %t4984 = and i64 %self, -8
  %t4985 = inttoptr i64 %t4984 to ptr
  %t4986 = getelementptr i64, ptr %t4985, i64 5
  %t4987 = load i64, ptr %t4986
  %t4988 = and i64 %self, -8
  %t4989 = inttoptr i64 %t4988 to ptr
  %t4990 = getelementptr i64, ptr %t4989, i64 6
  %t4991 = load i64, ptr %t4990
  %t4992 = and i64 %self, -8
  %t4993 = inttoptr i64 %t4992 to ptr
  %t4994 = getelementptr i64, ptr %t4993, i64 1
  %t4995 = load i64, ptr %t4994
  %t4996 = or i64 %a0, 8
  %t4997 = and i64 %t4996, 7
  %t4998 = icmp eq i64 %t4997, 0
  br i1 %t4998, label %fixfast1174, label %fixslow1175
fixfast1174:
  %t4999 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5000 = extractvalue {i64, i1} %t4999, 0
  %t5001 = extractvalue {i64, i1} %t4999, 1
  br i1 %t5001, label %fixslow1175, label %fixmerge1176
fixslow1175:
  %t5002 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1176
fixmerge1176:
  %t5003 = phi i64 [ %t5000, %fixfast1174 ], [ %t5002, %fixslow1175 ]
  %t5004 = load i64, ptr @"scheme.base:str-map-piece"
  call void @rt_check_callable(i64 %t5004)
  %t5005 = and i64 %t5004, -8
  %t5006 = inttoptr i64 %t5005 to ptr
  %t5007 = load i64, ptr %t5006
  %t5008 = inttoptr i64 %t5007 to ptr
  %t5009 = call fastcc i64%t5008(i64 %t5004, i64 1, i64 %t4959, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5010 = and i64 %self, -8
  %t5011 = inttoptr i64 %t5010 to ptr
  %t5012 = getelementptr i64, ptr %t5011, i64 2
  %t5013 = load i64, ptr %t5012
  %t5014 = call i64 @rt_substring(i64 %t5013, i64 0, i64 %a0)
  %t5015 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t5015)
  %t5016 = and i64 %t5015, -8
  %t5017 = inttoptr i64 %t5016 to ptr
  %t5018 = load i64, ptr %t5017
  %t5019 = inttoptr i64 %t5018 to ptr
  %t5020 = call fastcc i64%t5019(i64 %t5015, i64 2, i64 %t5009, i64 %t5014, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5021 = load i64, ptr @"scheme.base:str-map-rest"
  call void @rt_check_callable(i64 %t5021)
  %t5022 = and i64 %t5021, -8
  %t5023 = inttoptr i64 %t5022 to ptr
  %t5024 = load i64, ptr %t5023
  %t5025 = inttoptr i64 %t5024 to ptr
  %t5026 = musttail call fastcc i64 %t5025(i64 %t5021, i64 7, i64 %t4979, i64 %t4983, i64 %t4987, i64 %t4991, i64 %t4995, i64 %t5003, i64 %t5020, i64 0, ptr null)
  ret i64 %t5026
}

define fastcc i64 @"scheme.base:code:string-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t5027 = icmp sge i64 %argc, 2
  br i1 %t5027, label %argok1178, label %arityerr1177
arityerr1177:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.366)
  unreachable
argok1178:
  %t5028 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t5028
  %t5029 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t5029
  %t5030 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t5030
  %t5031 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t5031
  %t5032 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t5032
  %t5033 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t5033
  %t5034 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t5034
  %t5035 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t5035
  %t5036 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t5037 = call i64 @rt_cons(i64 %a1, i64 %t5036)
  %t5038 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5038)
  %t5039 = and i64 %t5038, -8
  %t5040 = inttoptr i64 %t5039 to ptr
  %t5041 = load i64, ptr %t5040
  %t5042 = inttoptr i64 %t5041 to ptr
  %t5043 = call fastcc i64%t5042(i64 %t5038, i64 1, i64 %t5037, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5044 = call i64 @rt_make_string_fill(i64 %t5043, i64 8201)
  %t5045 = call ptr @rt_alloc_words(i64 8)
  %t5046 = ptrtoint ptr %t5045 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_996" to i64), ptr %t5045
  %t5047 = or i64 %t5046, 4
  %t5048 = getelementptr i64, ptr %t5045, i64 1
  store i64 %t5043, ptr %t5048
  %t5049 = getelementptr i64, ptr %t5045, i64 2
  store i64 %t5044, ptr %t5049
  %t5050 = getelementptr i64, ptr %t5045, i64 3
  store i64 %a0, ptr %t5050
  %t5051 = getelementptr i64, ptr %t5045, i64 4
  store i64 %a1, ptr %t5051
  %t5052 = getelementptr i64, ptr %t5045, i64 5
  store i64 %t5036, ptr %t5052
  %t5053 = getelementptr i64, ptr %t5045, i64 6
  store i64 %t5037, ptr %t5053
  %t5054 = getelementptr i64, ptr %t5045, i64 7
  store i64 %t5047, ptr %t5054
  %t5055 = musttail call fastcc i64 @"scheme.base:code_996"(i64 %t5047, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5055
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5056 = call i64 @rt_cons(i64 %a1, i64 2)
  %t5057 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5057)
  %t5058 = and i64 %t5057, -8
  %t5059 = inttoptr i64 %t5058 to ptr
  %t5060 = load i64, ptr %t5059
  %t5061 = inttoptr i64 %t5060 to ptr
  %t5062 = call fastcc i64%t5061(i64 %t5057, i64 1, i64 %t5056, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5063 = call i64 @rt_make_string_fill(i64 %t5062, i64 8201)
  %t5064 = call ptr @rt_alloc_words(i64 8)
  %t5065 = ptrtoint ptr %t5064 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_996" to i64), ptr %t5064
  %t5066 = or i64 %t5065, 4
  %t5067 = getelementptr i64, ptr %t5064, i64 1
  store i64 %t5062, ptr %t5067
  %t5068 = getelementptr i64, ptr %t5064, i64 2
  store i64 %t5063, ptr %t5068
  %t5069 = getelementptr i64, ptr %t5064, i64 3
  store i64 %a0, ptr %t5069
  %t5070 = getelementptr i64, ptr %t5064, i64 4
  store i64 %a1, ptr %t5070
  %t5071 = getelementptr i64, ptr %t5064, i64 5
  store i64 2, ptr %t5071
  %t5072 = getelementptr i64, ptr %t5064, i64 6
  store i64 %t5056, ptr %t5072
  %t5073 = getelementptr i64, ptr %t5064, i64 7
  store i64 %t5066, ptr %t5073
  %t5074 = musttail call fastcc i64 @"scheme.base:code_996"(i64 %t5066, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5074
}

define fastcc i64 @"scheme.base:code:str-map-call"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5078 = icmp eq i64 %argc, 5
  br i1 %t5078, label %argok1180, label %arityerr1179
arityerr1179:
  call void @rt_arity_error(i64 5, i64 %argc, ptr @.proc.368)
  unreachable
argok1180:
  %t5079 = call i64 @rt_null_p(i64 %a2)
  %t5080 = icmp ne i64 %t5079, 1
  br i1 %t5080, label %then1181, label %else1182
then1181:
  %t5081 = call i64 @rt_string_ref(i64 %a1, i64 %a4)
  call void @rt_check_callable(i64 %a0)
  %t5082 = and i64 %a0, -8
  %t5083 = inttoptr i64 %t5082 to ptr
  %t5084 = load i64, ptr %t5083
  %t5085 = inttoptr i64 %t5084 to ptr
  %t5086 = musttail call fastcc i64 %t5085(i64 %a0, i64 1, i64 %t5081, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5086
else1182:
  %t5087 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5087)
  %t5088 = and i64 %t5087, -8
  %t5089 = inttoptr i64 %t5088 to ptr
  %t5090 = load i64, ptr %t5089
  %t5091 = inttoptr i64 %t5090 to ptr
  %t5092 = call fastcc i64%t5091(i64 %t5087, i64 2, i64 %a3, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  call void @rt_check_callable(i64 %a0)
  %t5093 = and i64 %a0, -8
  %t5094 = inttoptr i64 %t5093 to ptr
  %t5095 = load i64, ptr %t5094
  %t5096 = inttoptr i64 %t5095 to ptr
  %t5097 = call i64 @rt_list_length(i64 %t5092)
  %t5098 = add i64 0, %t5097
  %t5099 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t5092, i64 8)
  %t5111 = getelementptr i64, ptr %t5099, i64 0
  %t5103 = load i64, ptr %t5111
  %t5112 = getelementptr i64, ptr %t5099, i64 1
  %t5104 = load i64, ptr %t5112
  %t5113 = getelementptr i64, ptr %t5099, i64 2
  %t5105 = load i64, ptr %t5113
  %t5114 = getelementptr i64, ptr %t5099, i64 3
  %t5106 = load i64, ptr %t5114
  %t5115 = getelementptr i64, ptr %t5099, i64 4
  %t5107 = load i64, ptr %t5115
  %t5116 = getelementptr i64, ptr %t5099, i64 5
  %t5108 = load i64, ptr %t5116
  %t5117 = getelementptr i64, ptr %t5099, i64 6
  %t5109 = load i64, ptr %t5117
  %t5118 = getelementptr i64, ptr %t5099, i64 7
  %t5110 = load i64, ptr %t5118
  %t5100 = icmp sgt i64 %t5098, 8
  %t5101 = getelementptr i64, ptr %t5099, i64 8
  %t5102 = select i1 %t5100, ptr %t5101, ptr null
  %t5119 = musttail call fastcc i64 %t5096(i64 %a0, i64 %t5098, i64 %t5103, i64 %t5104, i64 %t5105, i64 %t5106, i64 %t5107, i64 %t5108, i64 %t5109, i64 %t5110, ptr %t5102)
  ret i64 %t5119
}

define fastcc i64 @"scheme.base:code:str-map-piece"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5123 = icmp eq i64 %argc, 1
  br i1 %t5123, label %argok1184, label %arityerr1183
arityerr1183:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.370)
  unreachable
argok1184:
  %t5124 = call i64 @rt_char_p(i64 %a0)
  %t5125 = icmp ne i64 %t5124, 1
  br i1 %t5125, label %then1185, label %else1186
then1185:
  %t5126 = load i64, ptr @"scheme.base:string"
  call void @rt_check_callable(i64 %t5126)
  %t5127 = and i64 %t5126, -8
  %t5128 = inttoptr i64 %t5127 to ptr
  %t5129 = load i64, ptr %t5128
  %t5130 = inttoptr i64 %t5129 to ptr
  %t5131 = musttail call fastcc i64 %t5130(i64 %t5126, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5131
else1186:
  %t5132 = call i64 @rt_string_p(i64 %a0)
  %t5133 = icmp ne i64 %t5132, 1
  br i1 %t5133, label %then1187, label %else1188
then1187:
  ret i64 %a0
else1188:
  %t5134 = call i64 @rt_make_string(ptr @.str.lit.371, i64 64)
  %t5135 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t5135)
  %t5136 = and i64 %t5135, -8
  %t5137 = inttoptr i64 %t5136 to ptr
  %t5138 = load i64, ptr %t5137
  %t5139 = inttoptr i64 %t5138 to ptr
  %t5140 = musttail call fastcc i64 %t5139(i64 %t5135, i64 2, i64 %t5134, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5140
}

define fastcc i64 @"scheme.base:code:str-map-rest"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5144 = icmp eq i64 %argc, 7
  br i1 %t5144, label %argok1190, label %arityerr1189
arityerr1189:
  call void @rt_arity_error(i64 7, i64 %argc, ptr @.proc.373)
  unreachable
argok1190:
  %t5145 = or i64 %a5, %a4
  %t5146 = and i64 %t5145, 7
  %t5147 = icmp eq i64 %t5146, 0
  br i1 %t5147, label %fixfast1191, label %fixslow1192
fixfast1191:
  %t5148 = icmp eq i64 %a5, %a4
  %t5149 = select i1 %t5148, i64 257, i64 1
  br label %fixmerge1193
fixslow1192:
  %t5150 = call i64 @rt_num_eq(i64 %a5, i64 %a4)
  br label %fixmerge1193
fixmerge1193:
  %t5151 = phi i64 [ %t5149, %fixfast1191 ], [ %t5150, %fixslow1192 ]
  %t5152 = icmp ne i64 %t5151, 1
  br i1 %t5152, label %then1194, label %else1195
then1194:
  %t5153 = load i64, ptr @"scheme.base:str-concat-reverse"
  call void @rt_check_callable(i64 %t5153)
  %t5154 = and i64 %t5153, -8
  %t5155 = inttoptr i64 %t5154 to ptr
  %t5156 = load i64, ptr %t5155
  %t5157 = inttoptr i64 %t5156 to ptr
  %t5158 = musttail call fastcc i64 %t5157(i64 %t5153, i64 1, i64 %a6, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5158
else1195:
  %t5159 = or i64 %a5, 8
  %t5160 = and i64 %t5159, 7
  %t5161 = icmp eq i64 %t5160, 0
  br i1 %t5161, label %fixfast1196, label %fixslow1197
fixfast1196:
  %t5162 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a5, i64 8)
  %t5163 = extractvalue {i64, i1} %t5162, 0
  %t5164 = extractvalue {i64, i1} %t5162, 1
  br i1 %t5164, label %fixslow1197, label %fixmerge1198
fixslow1197:
  %t5165 = call i64 @rt_add(i64 %a5, i64 8)
  br label %fixmerge1198
fixmerge1198:
  %t5166 = phi i64 [ %t5163, %fixfast1196 ], [ %t5165, %fixslow1197 ]
  %t5167 = load i64, ptr @"scheme.base:str-map-call"
  call void @rt_check_callable(i64 %t5167)
  %t5168 = and i64 %t5167, -8
  %t5169 = inttoptr i64 %t5168 to ptr
  %t5170 = load i64, ptr %t5169
  %t5171 = inttoptr i64 %t5170 to ptr
  %t5172 = call fastcc i64%t5171(i64 %t5167, i64 5, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a5, i64 0, i64 0, i64 0, ptr null)
  %t5173 = load i64, ptr @"scheme.base:str-map-piece"
  call void @rt_check_callable(i64 %t5173)
  %t5174 = and i64 %t5173, -8
  %t5175 = inttoptr i64 %t5174 to ptr
  %t5176 = load i64, ptr %t5175
  %t5177 = inttoptr i64 %t5176 to ptr
  %t5178 = call fastcc i64%t5177(i64 %t5173, i64 1, i64 %t5172, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5179 = call i64 @rt_cons(i64 %t5178, i64 %a6)
  %t5180 = load i64, ptr @"scheme.base:str-map-rest"
  call void @rt_check_callable(i64 %t5180)
  %t5181 = and i64 %t5180, -8
  %t5182 = inttoptr i64 %t5181 to ptr
  %t5183 = load i64, ptr %t5182
  %t5184 = inttoptr i64 %t5183 to ptr
  %t5185 = musttail call fastcc i64 %t5184(i64 %t5180, i64 7, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %t5166, i64 %t5179, i64 0, ptr null)
  ret i64 %t5185
}

define fastcc i64 @"scheme.base:code_1031"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5189 = icmp eq i64 %argc, 1
  br i1 %t5189, label %argok1200, label %arityerr1199
arityerr1199:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.375)
  unreachable
argok1200:
  %t5190 = and i64 %self, -8
  %t5191 = inttoptr i64 %t5190 to ptr
  %t5192 = getelementptr i64, ptr %t5191, i64 1
  %t5193 = load i64, ptr %t5192
  %t5194 = or i64 %a0, %t5193
  %t5195 = and i64 %t5194, 7
  %t5196 = icmp eq i64 %t5195, 0
  br i1 %t5196, label %fixfast1201, label %fixslow1202
fixfast1201:
  %t5197 = icmp eq i64 %a0, %t5193
  %t5198 = select i1 %t5197, i64 257, i64 1
  br label %fixmerge1203
fixslow1202:
  %t5199 = call i64 @rt_num_eq(i64 %a0, i64 %t5193)
  br label %fixmerge1203
fixmerge1203:
  %t5200 = phi i64 [ %t5198, %fixfast1201 ], [ %t5199, %fixslow1202 ]
  %t5201 = icmp ne i64 %t5200, 1
  br i1 %t5201, label %then1204, label %else1205
then1204:
  %t5202 = and i64 %self, -8
  %t5203 = inttoptr i64 %t5202 to ptr
  %t5204 = getelementptr i64, ptr %t5203, i64 3
  %t5205 = load i64, ptr %t5204
  %t5206 = call i64 @rt_cdr(i64 %t5205)
  %t5207 = and i64 %self, -8
  %t5208 = inttoptr i64 %t5207 to ptr
  %t5209 = getelementptr i64, ptr %t5208, i64 4
  %t5210 = load i64, ptr %t5209
  %t5211 = and i64 %self, -8
  %t5212 = inttoptr i64 %t5211 to ptr
  %t5213 = getelementptr i64, ptr %t5212, i64 2
  %t5214 = load i64, ptr %t5213
  %t5215 = musttail call fastcc i64 @"scheme.base:code_1029"(i64 %t5214, i64 2, i64 %t5206, i64 %t5210, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5215
else1205:
  %t5216 = and i64 %self, -8
  %t5217 = inttoptr i64 %t5216 to ptr
  %t5218 = getelementptr i64, ptr %t5217, i64 5
  %t5219 = load i64, ptr %t5218
  %t5220 = and i64 %self, -8
  %t5221 = inttoptr i64 %t5220 to ptr
  %t5222 = getelementptr i64, ptr %t5221, i64 4
  %t5223 = load i64, ptr %t5222
  %t5224 = or i64 %t5223, %a0
  %t5225 = and i64 %t5224, 7
  %t5226 = icmp eq i64 %t5225, 0
  br i1 %t5226, label %fixfast1206, label %fixslow1207
fixfast1206:
  %t5227 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5223, i64 %a0)
  %t5228 = extractvalue {i64, i1} %t5227, 0
  %t5229 = extractvalue {i64, i1} %t5227, 1
  br i1 %t5229, label %fixslow1207, label %fixmerge1208
fixslow1207:
  %t5230 = call i64 @rt_add(i64 %t5223, i64 %a0)
  br label %fixmerge1208
fixmerge1208:
  %t5231 = phi i64 [ %t5228, %fixfast1206 ], [ %t5230, %fixslow1207 ]
  %t5232 = and i64 %self, -8
  %t5233 = inttoptr i64 %t5232 to ptr
  %t5234 = getelementptr i64, ptr %t5233, i64 6
  %t5235 = load i64, ptr %t5234
  %t5236 = call i64 @rt_string_ref(i64 %t5235, i64 %a0)
  %t5237 = call i64 @rt_string_set(i64 %t5219, i64 %t5231, i64 %t5236)
  %t5238 = or i64 %a0, 8
  %t5239 = and i64 %t5238, 7
  %t5240 = icmp eq i64 %t5239, 0
  br i1 %t5240, label %fixfast1209, label %fixslow1210
fixfast1209:
  %t5241 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5242 = extractvalue {i64, i1} %t5241, 0
  %t5243 = extractvalue {i64, i1} %t5241, 1
  br i1 %t5243, label %fixslow1210, label %fixmerge1211
fixslow1210:
  %t5244 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1211
fixmerge1211:
  %t5245 = phi i64 [ %t5242, %fixfast1209 ], [ %t5244, %fixslow1210 ]
  %t5246 = musttail call fastcc i64 @"scheme.base:code_1031"(i64 %self, i64 1, i64 %t5245, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5246
}

define fastcc i64 @"scheme.base:code_1029"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5247 = icmp eq i64 %argc, 2
  br i1 %t5247, label %argok1213, label %arityerr1212
arityerr1212:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.377)
  unreachable
argok1213:
  %t5248 = call i64 @rt_null_p(i64 %a0)
  %t5249 = icmp ne i64 %t5248, 1
  br i1 %t5249, label %then1214, label %else1215
then1214:
  %t5250 = and i64 %self, -8
  %t5251 = inttoptr i64 %t5250 to ptr
  %t5252 = getelementptr i64, ptr %t5251, i64 1
  %t5253 = load i64, ptr %t5252
  ret i64 %t5253
else1215:
  %t5254 = call i64 @rt_car(i64 %a0)
  %t5255 = call i64 @rt_string_length(i64 %t5254)
  %t5256 = or i64 %a1, %t5255
  %t5257 = and i64 %t5256, 7
  %t5258 = icmp eq i64 %t5257, 0
  br i1 %t5258, label %fixfast1216, label %fixslow1217
fixfast1216:
  %t5259 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a1, i64 %t5255)
  %t5260 = extractvalue {i64, i1} %t5259, 0
  %t5261 = extractvalue {i64, i1} %t5259, 1
  br i1 %t5261, label %fixslow1217, label %fixmerge1218
fixslow1217:
  %t5262 = call i64 @rt_sub(i64 %a1, i64 %t5255)
  br label %fixmerge1218
fixmerge1218:
  %t5263 = phi i64 [ %t5260, %fixfast1216 ], [ %t5262, %fixslow1217 ]
  %t5264 = call ptr @rt_alloc_words(i64 8)
  %t5265 = ptrtoint ptr %t5264 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1031" to i64), ptr %t5264
  %t5266 = or i64 %t5265, 4
  %t5267 = getelementptr i64, ptr %t5264, i64 1
  store i64 %t5255, ptr %t5267
  %t5268 = and i64 %self, -8
  %t5269 = inttoptr i64 %t5268 to ptr
  %t5270 = getelementptr i64, ptr %t5269, i64 2
  %t5271 = load i64, ptr %t5270
  %t5272 = getelementptr i64, ptr %t5264, i64 2
  store i64 %t5271, ptr %t5272
  %t5273 = getelementptr i64, ptr %t5264, i64 3
  store i64 %a0, ptr %t5273
  %t5274 = getelementptr i64, ptr %t5264, i64 4
  store i64 %t5263, ptr %t5274
  %t5275 = and i64 %self, -8
  %t5276 = inttoptr i64 %t5275 to ptr
  %t5277 = getelementptr i64, ptr %t5276, i64 1
  %t5278 = load i64, ptr %t5277
  %t5279 = getelementptr i64, ptr %t5264, i64 5
  store i64 %t5278, ptr %t5279
  %t5280 = getelementptr i64, ptr %t5264, i64 6
  store i64 %t5254, ptr %t5280
  %t5281 = getelementptr i64, ptr %t5264, i64 7
  store i64 %t5266, ptr %t5281
  %t5282 = musttail call fastcc i64 @"scheme.base:code_1031"(i64 %t5266, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5282
}

define fastcc i64 @"scheme.base:code:str-concat-reverse"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5283 = icmp eq i64 %argc, 1
  br i1 %t5283, label %argok1220, label %arityerr1219
arityerr1219:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.379)
  unreachable
argok1220:
  %t5284 = load i64, ptr @"scheme.base:str-total-length"
  call void @rt_check_callable(i64 %t5284)
  %t5285 = and i64 %t5284, -8
  %t5286 = inttoptr i64 %t5285 to ptr
  %t5287 = load i64, ptr %t5286
  %t5288 = inttoptr i64 %t5287 to ptr
  %t5289 = call fastcc i64%t5288(i64 %t5284, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5290 = call i64 @rt_make_string_fill(i64 %t5289, i64 8201)
  %t5291 = call ptr @rt_alloc_words(i64 3)
  %t5292 = ptrtoint ptr %t5291 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1029" to i64), ptr %t5291
  %t5293 = or i64 %t5292, 4
  %t5294 = getelementptr i64, ptr %t5291, i64 1
  store i64 %t5290, ptr %t5294
  %t5295 = getelementptr i64, ptr %t5291, i64 2
  store i64 %t5293, ptr %t5295
  %t5296 = call i64 @rt_string_length(i64 %t5290)
  %t5297 = musttail call fastcc i64 @"scheme.base:code_1029"(i64 %t5293, i64 2, i64 %a0, i64 %t5296, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5297
}

define fastcc i64 @"scheme.base:code:str-total-length"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5301 = icmp eq i64 %argc, 2
  br i1 %t5301, label %argok1222, label %arityerr1221
arityerr1221:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.381)
  unreachable
argok1222:
  %t5302 = call i64 @rt_null_p(i64 %a0)
  %t5303 = icmp ne i64 %t5302, 1
  br i1 %t5303, label %then1223, label %else1224
then1223:
  ret i64 %a1
else1224:
  %t5304 = call i64 @rt_cdr(i64 %a0)
  %t5305 = call i64 @rt_car(i64 %a0)
  %t5306 = call i64 @rt_string_length(i64 %t5305)
  %t5307 = or i64 %a1, %t5306
  %t5308 = and i64 %t5307, 7
  %t5309 = icmp eq i64 %t5308, 0
  br i1 %t5309, label %fixfast1225, label %fixslow1226
fixfast1225:
  %t5310 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t5306)
  %t5311 = extractvalue {i64, i1} %t5310, 0
  %t5312 = extractvalue {i64, i1} %t5310, 1
  br i1 %t5312, label %fixslow1226, label %fixmerge1227
fixslow1226:
  %t5313 = call i64 @rt_add(i64 %a1, i64 %t5306)
  br label %fixmerge1227
fixmerge1227:
  %t5314 = phi i64 [ %t5311, %fixfast1225 ], [ %t5313, %fixslow1226 ]
  %t5315 = load i64, ptr @"scheme.base:str-total-length"
  call void @rt_check_callable(i64 %t5315)
  %t5316 = and i64 %t5315, -8
  %t5317 = inttoptr i64 %t5316 to ptr
  %t5318 = load i64, ptr %t5317
  %t5319 = inttoptr i64 %t5318 to ptr
  %t5320 = musttail call fastcc i64 %t5319(i64 %t5315, i64 2, i64 %t5304, i64 %t5314, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5320
}

define fastcc i64 @"scheme.base:code_1051"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5324 = icmp eq i64 %argc, 1
  br i1 %t5324, label %argok1229, label %arityerr1228
arityerr1228:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.383)
  unreachable
argok1229:
  %t5325 = and i64 %self, -8
  %t5326 = inttoptr i64 %t5325 to ptr
  %t5327 = getelementptr i64, ptr %t5326, i64 1
  %t5328 = load i64, ptr %t5327
  %t5329 = or i64 %a0, %t5328
  %t5330 = and i64 %t5329, 7
  %t5331 = icmp eq i64 %t5330, 0
  br i1 %t5331, label %fixfast1230, label %fixslow1231
fixfast1230:
  %t5332 = icmp eq i64 %a0, %t5328
  %t5333 = select i1 %t5332, i64 257, i64 1
  br label %fixmerge1232
fixslow1231:
  %t5334 = call i64 @rt_num_eq(i64 %a0, i64 %t5328)
  br label %fixmerge1232
fixmerge1232:
  %t5335 = phi i64 [ %t5333, %fixfast1230 ], [ %t5334, %fixslow1231 ]
  %t5336 = icmp ne i64 %t5335, 1
  br i1 %t5336, label %then1233, label %else1234
then1233:
  %t5337 = load i64, ptr @"emit.internal:void"
  %t5338 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5337, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5338
else1234:
  %t5339 = and i64 %self, -8
  %t5340 = inttoptr i64 %t5339 to ptr
  %t5341 = getelementptr i64, ptr %t5340, i64 3
  %t5342 = load i64, ptr %t5341
  %t5343 = call i64 @rt_string_ref(i64 %t5342, i64 %a0)
  %t5344 = and i64 %self, -8
  %t5345 = inttoptr i64 %t5344 to ptr
  %t5346 = getelementptr i64, ptr %t5345, i64 2
  %t5347 = load i64, ptr %t5346
  call void @rt_check_callable(i64 %t5347)
  %t5348 = and i64 %t5347, -8
  %t5349 = inttoptr i64 %t5348 to ptr
  %t5350 = load i64, ptr %t5349
  %t5351 = inttoptr i64 %t5350 to ptr
  %t5352 = call fastcc i64%t5351(i64 %t5347, i64 1, i64 %t5343, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5353 = or i64 %a0, 8
  %t5354 = and i64 %t5353, 7
  %t5355 = icmp eq i64 %t5354, 0
  br i1 %t5355, label %fixfast1235, label %fixslow1236
fixfast1235:
  %t5356 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5357 = extractvalue {i64, i1} %t5356, 0
  %t5358 = extractvalue {i64, i1} %t5356, 1
  br i1 %t5358, label %fixslow1236, label %fixmerge1237
fixslow1236:
  %t5359 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1237
fixmerge1237:
  %t5360 = phi i64 [ %t5357, %fixfast1235 ], [ %t5359, %fixslow1236 ]
  %t5361 = musttail call fastcc i64 @"scheme.base:code_1051"(i64 %self, i64 1, i64 %t5360, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5361
}

define fastcc i64 @"scheme.base:code_1053"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5362 = icmp eq i64 %argc, 1
  br i1 %t5362, label %argok1239, label %arityerr1238
arityerr1238:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.385)
  unreachable
argok1239:
  %t5363 = and i64 %self, -8
  %t5364 = inttoptr i64 %t5363 to ptr
  %t5365 = getelementptr i64, ptr %t5364, i64 1
  %t5366 = load i64, ptr %t5365
  %t5367 = or i64 %a0, %t5366
  %t5368 = and i64 %t5367, 7
  %t5369 = icmp eq i64 %t5368, 0
  br i1 %t5369, label %fixfast1240, label %fixslow1241
fixfast1240:
  %t5370 = icmp eq i64 %a0, %t5366
  %t5371 = select i1 %t5370, i64 257, i64 1
  br label %fixmerge1242
fixslow1241:
  %t5372 = call i64 @rt_num_eq(i64 %a0, i64 %t5366)
  br label %fixmerge1242
fixmerge1242:
  %t5373 = phi i64 [ %t5371, %fixfast1240 ], [ %t5372, %fixslow1241 ]
  %t5374 = icmp ne i64 %t5373, 1
  br i1 %t5374, label %then1243, label %else1244
then1243:
  %t5375 = load i64, ptr @"emit.internal:void"
  %t5376 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5375, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5376
else1244:
  %t5377 = and i64 %self, -8
  %t5378 = inttoptr i64 %t5377 to ptr
  %t5379 = getelementptr i64, ptr %t5378, i64 3
  %t5380 = load i64, ptr %t5379
  %t5381 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5381)
  %t5382 = and i64 %t5381, -8
  %t5383 = inttoptr i64 %t5382 to ptr
  %t5384 = load i64, ptr %t5383
  %t5385 = inttoptr i64 %t5384 to ptr
  %t5386 = call fastcc i64%t5385(i64 %t5381, i64 2, i64 %t5380, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5387 = and i64 %self, -8
  %t5388 = inttoptr i64 %t5387 to ptr
  %t5389 = getelementptr i64, ptr %t5388, i64 2
  %t5390 = load i64, ptr %t5389
  call void @rt_check_callable(i64 %t5390)
  %t5391 = and i64 %t5390, -8
  %t5392 = inttoptr i64 %t5391 to ptr
  %t5393 = load i64, ptr %t5392
  %t5394 = inttoptr i64 %t5393 to ptr
  %t5395 = call i64 @rt_list_length(i64 %t5386)
  %t5396 = add i64 0, %t5395
  %t5397 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t5386, i64 8)
  %t5409 = getelementptr i64, ptr %t5397, i64 0
  %t5401 = load i64, ptr %t5409
  %t5410 = getelementptr i64, ptr %t5397, i64 1
  %t5402 = load i64, ptr %t5410
  %t5411 = getelementptr i64, ptr %t5397, i64 2
  %t5403 = load i64, ptr %t5411
  %t5412 = getelementptr i64, ptr %t5397, i64 3
  %t5404 = load i64, ptr %t5412
  %t5413 = getelementptr i64, ptr %t5397, i64 4
  %t5405 = load i64, ptr %t5413
  %t5414 = getelementptr i64, ptr %t5397, i64 5
  %t5406 = load i64, ptr %t5414
  %t5415 = getelementptr i64, ptr %t5397, i64 6
  %t5407 = load i64, ptr %t5415
  %t5416 = getelementptr i64, ptr %t5397, i64 7
  %t5408 = load i64, ptr %t5416
  %t5398 = icmp sgt i64 %t5396, 8
  %t5399 = getelementptr i64, ptr %t5397, i64 8
  %t5400 = select i1 %t5398, ptr %t5399, ptr null
  %t5417 = call fastcc i64%t5394(i64 %t5390, i64 %t5396, i64 %t5401, i64 %t5402, i64 %t5403, i64 %t5404, i64 %t5405, i64 %t5406, i64 %t5407, i64 %t5408, ptr %t5400)
  %t5418 = or i64 %a0, 8
  %t5419 = and i64 %t5418, 7
  %t5420 = icmp eq i64 %t5419, 0
  br i1 %t5420, label %fixfast1245, label %fixslow1246
fixfast1245:
  %t5421 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5422 = extractvalue {i64, i1} %t5421, 0
  %t5423 = extractvalue {i64, i1} %t5421, 1
  br i1 %t5423, label %fixslow1246, label %fixmerge1247
fixslow1246:
  %t5424 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1247
fixmerge1247:
  %t5425 = phi i64 [ %t5422, %fixfast1245 ], [ %t5424, %fixslow1246 ]
  %t5426 = musttail call fastcc i64 @"scheme.base:code_1053"(i64 %self, i64 1, i64 %t5425, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5426
}

define fastcc i64 @"scheme.base:code:string-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t5427 = icmp sge i64 %argc, 2
  br i1 %t5427, label %argok1249, label %arityerr1248
arityerr1248:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.387)
  unreachable
argok1249:
  %t5428 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t5428
  %t5429 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t5429
  %t5430 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t5430
  %t5431 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t5431
  %t5432 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t5432
  %t5433 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t5433
  %t5434 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t5434
  %t5435 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t5435
  %t5436 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t5437 = call i64 @rt_null_p(i64 %t5436)
  %t5438 = icmp ne i64 %t5437, 1
  br i1 %t5438, label %then1250, label %else1251
then1250:
  %t5439 = call i64 @rt_string_length(i64 %a1)
  %t5440 = call ptr @rt_alloc_words(i64 5)
  %t5441 = ptrtoint ptr %t5440 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1051" to i64), ptr %t5440
  %t5442 = or i64 %t5441, 4
  %t5443 = getelementptr i64, ptr %t5440, i64 1
  store i64 %t5439, ptr %t5443
  %t5444 = getelementptr i64, ptr %t5440, i64 2
  store i64 %a0, ptr %t5444
  %t5445 = getelementptr i64, ptr %t5440, i64 3
  store i64 %a1, ptr %t5445
  %t5446 = getelementptr i64, ptr %t5440, i64 4
  store i64 %t5442, ptr %t5446
  %t5447 = musttail call fastcc i64 @"scheme.base:code_1051"(i64 %t5442, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5447
else1251:
  %t5448 = call i64 @rt_cons(i64 %a1, i64 %t5436)
  %t5449 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5449)
  %t5450 = and i64 %t5449, -8
  %t5451 = inttoptr i64 %t5450 to ptr
  %t5452 = load i64, ptr %t5451
  %t5453 = inttoptr i64 %t5452 to ptr
  %t5454 = call fastcc i64%t5453(i64 %t5449, i64 1, i64 %t5448, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5455 = call ptr @rt_alloc_words(i64 5)
  %t5456 = ptrtoint ptr %t5455 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1053" to i64), ptr %t5455
  %t5457 = or i64 %t5456, 4
  %t5458 = getelementptr i64, ptr %t5455, i64 1
  store i64 %t5454, ptr %t5458
  %t5459 = getelementptr i64, ptr %t5455, i64 2
  store i64 %a0, ptr %t5459
  %t5460 = getelementptr i64, ptr %t5455, i64 3
  store i64 %t5448, ptr %t5460
  %t5461 = getelementptr i64, ptr %t5455, i64 4
  store i64 %t5457, ptr %t5461
  %t5462 = musttail call fastcc i64 @"scheme.base:code_1053"(i64 %t5457, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5462
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5463 = call i64 @rt_null_p(i64 2)
  %t5464 = icmp ne i64 %t5463, 1
  br i1 %t5464, label %then1252, label %else1253
then1252:
  %t5465 = call i64 @rt_string_length(i64 %a1)
  %t5466 = call ptr @rt_alloc_words(i64 5)
  %t5467 = ptrtoint ptr %t5466 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1051" to i64), ptr %t5466
  %t5468 = or i64 %t5467, 4
  %t5469 = getelementptr i64, ptr %t5466, i64 1
  store i64 %t5465, ptr %t5469
  %t5470 = getelementptr i64, ptr %t5466, i64 2
  store i64 %a0, ptr %t5470
  %t5471 = getelementptr i64, ptr %t5466, i64 3
  store i64 %a1, ptr %t5471
  %t5472 = getelementptr i64, ptr %t5466, i64 4
  store i64 %t5468, ptr %t5472
  %t5473 = musttail call fastcc i64 @"scheme.base:code_1051"(i64 %t5468, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5473
else1253:
  %t5474 = call i64 @rt_cons(i64 %a1, i64 2)
  %t5475 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5475)
  %t5476 = and i64 %t5475, -8
  %t5477 = inttoptr i64 %t5476 to ptr
  %t5478 = load i64, ptr %t5477
  %t5479 = inttoptr i64 %t5478 to ptr
  %t5480 = call fastcc i64%t5479(i64 %t5475, i64 1, i64 %t5474, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5481 = call ptr @rt_alloc_words(i64 5)
  %t5482 = ptrtoint ptr %t5481 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1053" to i64), ptr %t5481
  %t5483 = or i64 %t5482, 4
  %t5484 = getelementptr i64, ptr %t5481, i64 1
  store i64 %t5480, ptr %t5484
  %t5485 = getelementptr i64, ptr %t5481, i64 2
  store i64 %a0, ptr %t5485
  %t5486 = getelementptr i64, ptr %t5481, i64 3
  store i64 %t5474, ptr %t5486
  %t5487 = getelementptr i64, ptr %t5481, i64 4
  store i64 %t5483, ptr %t5487
  %t5488 = musttail call fastcc i64 @"scheme.base:code_1053"(i64 %t5483, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5488
}

define fastcc i64 @"scheme.base:code:str-min-len"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5492 = icmp eq i64 %argc, 1
  br i1 %t5492, label %argok1255, label %arityerr1254
arityerr1254:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.389)
  unreachable
argok1255:
  %t5493 = call i64 @rt_cdr(i64 %a0)
  %t5494 = call i64 @rt_null_p(i64 %t5493)
  %t5495 = icmp ne i64 %t5494, 1
  br i1 %t5495, label %then1256, label %else1257
then1256:
  %t5496 = call i64 @rt_car(i64 %a0)
  %t5497 = call i64 @rt_string_length(i64 %t5496)
  ret i64 %t5497
else1257:
  %t5498 = call i64 @rt_car(i64 %a0)
  %t5499 = call i64 @rt_string_length(i64 %t5498)
  %t5500 = call i64 @rt_cdr(i64 %a0)
  %t5501 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5501)
  %t5502 = and i64 %t5501, -8
  %t5503 = inttoptr i64 %t5502 to ptr
  %t5504 = load i64, ptr %t5503
  %t5505 = inttoptr i64 %t5504 to ptr
  %t5506 = call fastcc i64%t5505(i64 %t5501, i64 1, i64 %t5500, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5507 = or i64 %t5499, %t5506
  %t5508 = and i64 %t5507, 7
  %t5509 = icmp eq i64 %t5508, 0
  br i1 %t5509, label %fixfast1258, label %fixslow1259
fixfast1258:
  %t5510 = icmp slt i64 %t5499, %t5506
  %t5511 = select i1 %t5510, i64 257, i64 1
  br label %fixmerge1260
fixslow1259:
  %t5512 = call i64 @rt_lt(i64 %t5499, i64 %t5506)
  br label %fixmerge1260
fixmerge1260:
  %t5513 = phi i64 [ %t5511, %fixfast1258 ], [ %t5512, %fixslow1259 ]
  %t5514 = icmp ne i64 %t5513, 1
  br i1 %t5514, label %then1261, label %else1262
then1261:
  ret i64 %t5499
else1262:
  ret i64 %t5506
}

define fastcc i64 @"scheme.base:code:str-nth"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5518 = icmp eq i64 %argc, 2
  br i1 %t5518, label %argok1264, label %arityerr1263
arityerr1263:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.391)
  unreachable
argok1264:
  %t5519 = call i64 @rt_null_p(i64 %a0)
  %t5520 = icmp ne i64 %t5519, 1
  br i1 %t5520, label %then1265, label %else1266
then1265:
  ret i64 2
else1266:
  %t5521 = call i64 @rt_car(i64 %a0)
  %t5522 = call i64 @rt_string_ref(i64 %t5521, i64 %a1)
  %t5523 = call i64 @rt_cdr(i64 %a0)
  %t5524 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5524)
  %t5525 = and i64 %t5524, -8
  %t5526 = inttoptr i64 %t5525 to ptr
  %t5527 = load i64, ptr %t5526
  %t5528 = inttoptr i64 %t5527 to ptr
  %t5529 = call fastcc i64%t5528(i64 %t5524, i64 2, i64 %t5523, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5530 = call i64 @rt_cons(i64 %t5522, i64 %t5529)
  ret i64 %t5530
}

define fastcc i64 @"scheme.base:code_1075"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5534 = icmp eq i64 %argc, 1
  br i1 %t5534, label %argok1268, label %arityerr1267
arityerr1267:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.393)
  unreachable
argok1268:
  %t5535 = and i64 %self, -8
  %t5536 = inttoptr i64 %t5535 to ptr
  %t5537 = getelementptr i64, ptr %t5536, i64 1
  %t5538 = load i64, ptr %t5537
  %t5539 = or i64 %a0, %t5538
  %t5540 = and i64 %t5539, 7
  %t5541 = icmp eq i64 %t5540, 0
  br i1 %t5541, label %fixfast1269, label %fixslow1270
fixfast1269:
  %t5542 = icmp eq i64 %a0, %t5538
  %t5543 = select i1 %t5542, i64 257, i64 1
  br label %fixmerge1271
fixslow1270:
  %t5544 = call i64 @rt_num_eq(i64 %a0, i64 %t5538)
  br label %fixmerge1271
fixmerge1271:
  %t5545 = phi i64 [ %t5543, %fixfast1269 ], [ %t5544, %fixslow1270 ]
  %t5546 = icmp ne i64 %t5545, 1
  br i1 %t5546, label %then1272, label %else1273
then1272:
  %t5547 = load i64, ptr @"emit.internal:void"
  %t5548 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5547, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5548
else1273:
  %t5549 = and i64 %self, -8
  %t5550 = inttoptr i64 %t5549 to ptr
  %t5551 = getelementptr i64, ptr %t5550, i64 2
  %t5552 = load i64, ptr %t5551
  %t5553 = and i64 %self, -8
  %t5554 = inttoptr i64 %t5553 to ptr
  %t5555 = getelementptr i64, ptr %t5554, i64 3
  %t5556 = load i64, ptr %t5555
  %t5557 = call i64 @rt_string_set(i64 %t5552, i64 %a0, i64 %t5556)
  %t5558 = or i64 %a0, 8
  %t5559 = and i64 %t5558, 7
  %t5560 = icmp eq i64 %t5559, 0
  br i1 %t5560, label %fixfast1274, label %fixslow1275
fixfast1274:
  %t5561 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5562 = extractvalue {i64, i1} %t5561, 0
  %t5563 = extractvalue {i64, i1} %t5561, 1
  br i1 %t5563, label %fixslow1275, label %fixmerge1276
fixslow1275:
  %t5564 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1276
fixmerge1276:
  %t5565 = phi i64 [ %t5562, %fixfast1274 ], [ %t5564, %fixslow1275 ]
  %t5566 = musttail call fastcc i64 @"scheme.base:code_1075"(i64 %self, i64 1, i64 %t5565, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5566
}

define fastcc i64 @"scheme.base:code:string-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t5567 = icmp sge i64 %argc, 2
  br i1 %t5567, label %argok1278, label %arityerr1277
arityerr1277:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.395)
  unreachable
argok1278:
  %t5568 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t5568
  %t5569 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t5569
  %t5570 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t5570
  %t5571 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t5571
  %t5572 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t5572
  %t5573 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t5573
  %t5574 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t5574
  %t5575 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t5575
  %t5576 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t5577 = call i64 @rt_string_length(i64 %a0)
  %t5578 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5578)
  %t5579 = and i64 %t5578, -8
  %t5580 = inttoptr i64 %t5579 to ptr
  %t5581 = load i64, ptr %t5580
  %t5582 = inttoptr i64 %t5581 to ptr
  %t5583 = call fastcc i64%t5582(i64 %t5578, i64 1, i64 %t5576, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5584 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5584)
  %t5585 = and i64 %t5584, -8
  %t5586 = inttoptr i64 %t5585 to ptr
  %t5587 = load i64, ptr %t5586
  %t5588 = inttoptr i64 %t5587 to ptr
  %t5589 = call fastcc i64%t5588(i64 %t5584, i64 2, i64 %t5576, i64 %t5577, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5590 = load i64, ptr @.sym.slot.397
  %t5591 = icmp eq i64 %t5590, 0
  br i1 %t5591, label %intern1279, label %interned1280
intern1279:
  %t5592 = call i64 @rt_intern(ptr @.str.sym.396)
  store i64 %t5592, ptr @.sym.slot.397
  br label %interned1280
interned1280:
  %t5593 = phi i64 [ %t5590, %argok1278 ], [ %t5592, %intern1279 ]
  %t5594 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5594)
  %t5595 = and i64 %t5594, -8
  %t5596 = inttoptr i64 %t5595 to ptr
  %t5597 = load i64, ptr %t5596
  %t5598 = inttoptr i64 %t5597 to ptr
  %t5599 = call fastcc i64%t5598(i64 %t5594, i64 4, i64 %t5593, i64 %t5583, i64 %t5589, i64 %t5577, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5600 = call ptr @rt_alloc_words(i64 5)
  %t5601 = ptrtoint ptr %t5600 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1075" to i64), ptr %t5600
  %t5602 = or i64 %t5601, 4
  %t5603 = getelementptr i64, ptr %t5600, i64 1
  store i64 %t5589, ptr %t5603
  %t5604 = getelementptr i64, ptr %t5600, i64 2
  store i64 %a0, ptr %t5604
  %t5605 = getelementptr i64, ptr %t5600, i64 3
  store i64 %a1, ptr %t5605
  %t5606 = getelementptr i64, ptr %t5600, i64 4
  store i64 %t5602, ptr %t5606
  %t5607 = musttail call fastcc i64 @"scheme.base:code_1075"(i64 %t5602, i64 1, i64 %t5583, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5607
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5608 = call i64 @rt_string_length(i64 %a0)
  %t5609 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5609)
  %t5610 = and i64 %t5609, -8
  %t5611 = inttoptr i64 %t5610 to ptr
  %t5612 = load i64, ptr %t5611
  %t5613 = inttoptr i64 %t5612 to ptr
  %t5614 = call fastcc i64%t5613(i64 %t5609, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5615 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5615)
  %t5616 = and i64 %t5615, -8
  %t5617 = inttoptr i64 %t5616 to ptr
  %t5618 = load i64, ptr %t5617
  %t5619 = inttoptr i64 %t5618 to ptr
  %t5620 = call fastcc i64%t5619(i64 %t5615, i64 2, i64 2, i64 %t5608, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5621 = load i64, ptr @.sym.slot.397
  %t5622 = icmp eq i64 %t5621, 0
  br i1 %t5622, label %intern1281, label %interned1282
intern1281:
  %t5623 = call i64 @rt_intern(ptr @.str.sym.396)
  store i64 %t5623, ptr @.sym.slot.397
  br label %interned1282
interned1282:
  %t5624 = phi i64 [ %t5621, %entry ], [ %t5623, %intern1281 ]
  %t5625 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5625)
  %t5626 = and i64 %t5625, -8
  %t5627 = inttoptr i64 %t5626 to ptr
  %t5628 = load i64, ptr %t5627
  %t5629 = inttoptr i64 %t5628 to ptr
  %t5630 = call fastcc i64%t5629(i64 %t5625, i64 4, i64 %t5624, i64 %t5614, i64 %t5620, i64 %t5608, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5631 = call ptr @rt_alloc_words(i64 5)
  %t5632 = ptrtoint ptr %t5631 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1075" to i64), ptr %t5631
  %t5633 = or i64 %t5632, 4
  %t5634 = getelementptr i64, ptr %t5631, i64 1
  store i64 %t5620, ptr %t5634
  %t5635 = getelementptr i64, ptr %t5631, i64 2
  store i64 %a0, ptr %t5635
  %t5636 = getelementptr i64, ptr %t5631, i64 3
  store i64 %a1, ptr %t5636
  %t5637 = getelementptr i64, ptr %t5631, i64 4
  store i64 %t5633, ptr %t5637
  %t5638 = musttail call fastcc i64 @"scheme.base:code_1075"(i64 %t5633, i64 1, i64 %t5614, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5638
}

define fastcc i64 @"scheme.base:code_1095"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5642 = icmp eq i64 %argc, 1
  br i1 %t5642, label %argok1284, label %arityerr1283
arityerr1283:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.399)
  unreachable
argok1284:
  %t5643 = or i64 %a0, 0
  %t5644 = and i64 %t5643, 7
  %t5645 = icmp eq i64 %t5644, 0
  br i1 %t5645, label %fixfast1285, label %fixslow1286
fixfast1285:
  %t5646 = icmp slt i64 %a0, 0
  %t5647 = select i1 %t5646, i64 257, i64 1
  br label %fixmerge1287
fixslow1286:
  %t5648 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1287
fixmerge1287:
  %t5649 = phi i64 [ %t5647, %fixfast1285 ], [ %t5648, %fixslow1286 ]
  %t5650 = icmp ne i64 %t5649, 1
  br i1 %t5650, label %then1288, label %else1289
then1288:
  %t5651 = load i64, ptr @"emit.internal:void"
  %t5652 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5651, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5652
else1289:
  %t5653 = and i64 %self, -8
  %t5654 = inttoptr i64 %t5653 to ptr
  %t5655 = getelementptr i64, ptr %t5654, i64 1
  %t5656 = load i64, ptr %t5655
  %t5657 = and i64 %self, -8
  %t5658 = inttoptr i64 %t5657 to ptr
  %t5659 = getelementptr i64, ptr %t5658, i64 2
  %t5660 = load i64, ptr %t5659
  %t5661 = or i64 %t5660, %a0
  %t5662 = and i64 %t5661, 7
  %t5663 = icmp eq i64 %t5662, 0
  br i1 %t5663, label %fixfast1290, label %fixslow1291
fixfast1290:
  %t5664 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5660, i64 %a0)
  %t5665 = extractvalue {i64, i1} %t5664, 0
  %t5666 = extractvalue {i64, i1} %t5664, 1
  br i1 %t5666, label %fixslow1291, label %fixmerge1292
fixslow1291:
  %t5667 = call i64 @rt_add(i64 %t5660, i64 %a0)
  br label %fixmerge1292
fixmerge1292:
  %t5668 = phi i64 [ %t5665, %fixfast1290 ], [ %t5667, %fixslow1291 ]
  %t5669 = and i64 %self, -8
  %t5670 = inttoptr i64 %t5669 to ptr
  %t5671 = getelementptr i64, ptr %t5670, i64 3
  %t5672 = load i64, ptr %t5671
  %t5673 = and i64 %self, -8
  %t5674 = inttoptr i64 %t5673 to ptr
  %t5675 = getelementptr i64, ptr %t5674, i64 4
  %t5676 = load i64, ptr %t5675
  %t5677 = or i64 %t5676, %a0
  %t5678 = and i64 %t5677, 7
  %t5679 = icmp eq i64 %t5678, 0
  br i1 %t5679, label %fixfast1293, label %fixslow1294
fixfast1293:
  %t5680 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5676, i64 %a0)
  %t5681 = extractvalue {i64, i1} %t5680, 0
  %t5682 = extractvalue {i64, i1} %t5680, 1
  br i1 %t5682, label %fixslow1294, label %fixmerge1295
fixslow1294:
  %t5683 = call i64 @rt_add(i64 %t5676, i64 %a0)
  br label %fixmerge1295
fixmerge1295:
  %t5684 = phi i64 [ %t5681, %fixfast1293 ], [ %t5683, %fixslow1294 ]
  %t5685 = call i64 @rt_string_ref(i64 %t5672, i64 %t5684)
  %t5686 = call i64 @rt_string_set(i64 %t5656, i64 %t5668, i64 %t5685)
  %t5687 = or i64 %a0, 8
  %t5688 = and i64 %t5687, 7
  %t5689 = icmp eq i64 %t5688, 0
  br i1 %t5689, label %fixfast1296, label %fixslow1297
fixfast1296:
  %t5690 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t5691 = extractvalue {i64, i1} %t5690, 0
  %t5692 = extractvalue {i64, i1} %t5690, 1
  br i1 %t5692, label %fixslow1297, label %fixmerge1298
fixslow1297:
  %t5693 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1298
fixmerge1298:
  %t5694 = phi i64 [ %t5691, %fixfast1296 ], [ %t5693, %fixslow1297 ]
  %t5695 = musttail call fastcc i64 @"scheme.base:code_1095"(i64 %self, i64 1, i64 %t5694, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5695
}

define fastcc i64 @"scheme.base:code_1097"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5696 = icmp eq i64 %argc, 1
  br i1 %t5696, label %argok1300, label %arityerr1299
arityerr1299:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.401)
  unreachable
argok1300:
  %t5697 = and i64 %self, -8
  %t5698 = inttoptr i64 %t5697 to ptr
  %t5699 = getelementptr i64, ptr %t5698, i64 1
  %t5700 = load i64, ptr %t5699
  %t5701 = and i64 %self, -8
  %t5702 = inttoptr i64 %t5701 to ptr
  %t5703 = getelementptr i64, ptr %t5702, i64 2
  %t5704 = load i64, ptr %t5703
  %t5705 = or i64 %t5700, %t5704
  %t5706 = and i64 %t5705, 7
  %t5707 = icmp eq i64 %t5706, 0
  br i1 %t5707, label %fixfast1301, label %fixslow1302
fixfast1301:
  %t5708 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5700, i64 %t5704)
  %t5709 = extractvalue {i64, i1} %t5708, 0
  %t5710 = extractvalue {i64, i1} %t5708, 1
  br i1 %t5710, label %fixslow1302, label %fixmerge1303
fixslow1302:
  %t5711 = call i64 @rt_sub(i64 %t5700, i64 %t5704)
  br label %fixmerge1303
fixmerge1303:
  %t5712 = phi i64 [ %t5709, %fixfast1301 ], [ %t5711, %fixslow1302 ]
  %t5713 = or i64 %a0, %t5712
  %t5714 = and i64 %t5713, 7
  %t5715 = icmp eq i64 %t5714, 0
  br i1 %t5715, label %fixfast1304, label %fixslow1305
fixfast1304:
  %t5716 = icmp eq i64 %a0, %t5712
  %t5717 = select i1 %t5716, i64 257, i64 1
  br label %fixmerge1306
fixslow1305:
  %t5718 = call i64 @rt_num_eq(i64 %a0, i64 %t5712)
  br label %fixmerge1306
fixmerge1306:
  %t5719 = phi i64 [ %t5717, %fixfast1304 ], [ %t5718, %fixslow1305 ]
  %t5720 = icmp ne i64 %t5719, 1
  br i1 %t5720, label %then1307, label %else1308
then1307:
  %t5721 = load i64, ptr @"emit.internal:void"
  %t5722 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5721, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5722
else1308:
  %t5723 = and i64 %self, -8
  %t5724 = inttoptr i64 %t5723 to ptr
  %t5725 = getelementptr i64, ptr %t5724, i64 3
  %t5726 = load i64, ptr %t5725
  %t5727 = and i64 %self, -8
  %t5728 = inttoptr i64 %t5727 to ptr
  %t5729 = getelementptr i64, ptr %t5728, i64 4
  %t5730 = load i64, ptr %t5729
  %t5731 = or i64 %t5730, %a0
  %t5732 = and i64 %t5731, 7
  %t5733 = icmp eq i64 %t5732, 0
  br i1 %t5733, label %fixfast1309, label %fixslow1310
fixfast1309:
  %t5734 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5730, i64 %a0)
  %t5735 = extractvalue {i64, i1} %t5734, 0
  %t5736 = extractvalue {i64, i1} %t5734, 1
  br i1 %t5736, label %fixslow1310, label %fixmerge1311
fixslow1310:
  %t5737 = call i64 @rt_add(i64 %t5730, i64 %a0)
  br label %fixmerge1311
fixmerge1311:
  %t5738 = phi i64 [ %t5735, %fixfast1309 ], [ %t5737, %fixslow1310 ]
  %t5739 = and i64 %self, -8
  %t5740 = inttoptr i64 %t5739 to ptr
  %t5741 = getelementptr i64, ptr %t5740, i64 5
  %t5742 = load i64, ptr %t5741
  %t5743 = and i64 %self, -8
  %t5744 = inttoptr i64 %t5743 to ptr
  %t5745 = getelementptr i64, ptr %t5744, i64 2
  %t5746 = load i64, ptr %t5745
  %t5747 = or i64 %t5746, %a0
  %t5748 = and i64 %t5747, 7
  %t5749 = icmp eq i64 %t5748, 0
  br i1 %t5749, label %fixfast1312, label %fixslow1313
fixfast1312:
  %t5750 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5746, i64 %a0)
  %t5751 = extractvalue {i64, i1} %t5750, 0
  %t5752 = extractvalue {i64, i1} %t5750, 1
  br i1 %t5752, label %fixslow1313, label %fixmerge1314
fixslow1313:
  %t5753 = call i64 @rt_add(i64 %t5746, i64 %a0)
  br label %fixmerge1314
fixmerge1314:
  %t5754 = phi i64 [ %t5751, %fixfast1312 ], [ %t5753, %fixslow1313 ]
  %t5755 = call i64 @rt_string_ref(i64 %t5742, i64 %t5754)
  %t5756 = call i64 @rt_string_set(i64 %t5726, i64 %t5738, i64 %t5755)
  %t5757 = or i64 %a0, 8
  %t5758 = and i64 %t5757, 7
  %t5759 = icmp eq i64 %t5758, 0
  br i1 %t5759, label %fixfast1315, label %fixslow1316
fixfast1315:
  %t5760 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5761 = extractvalue {i64, i1} %t5760, 0
  %t5762 = extractvalue {i64, i1} %t5760, 1
  br i1 %t5762, label %fixslow1316, label %fixmerge1317
fixslow1316:
  %t5763 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1317
fixmerge1317:
  %t5764 = phi i64 [ %t5761, %fixfast1315 ], [ %t5763, %fixslow1316 ]
  %t5765 = musttail call fastcc i64 @"scheme.base:code_1097"(i64 %self, i64 1, i64 %t5764, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5765
}

define fastcc i64 @"scheme.base:code:string-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t5766 = icmp sge i64 %argc, 3
  br i1 %t5766, label %argok1319, label %arityerr1318
arityerr1318:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.403)
  unreachable
argok1319:
  %t5767 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t5767
  %t5768 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t5768
  %t5769 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t5769
  %t5770 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t5770
  %t5771 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t5771
  %t5772 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t5772
  %t5773 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t5773
  %t5774 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t5774
  %t5775 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %restspill, ptr %overflow)
  %t5776 = call i64 @rt_string_length(i64 %a2)
  %t5777 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5777)
  %t5778 = and i64 %t5777, -8
  %t5779 = inttoptr i64 %t5778 to ptr
  %t5780 = load i64, ptr %t5779
  %t5781 = inttoptr i64 %t5780 to ptr
  %t5782 = call fastcc i64%t5781(i64 %t5777, i64 1, i64 %t5775, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5783 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5783)
  %t5784 = and i64 %t5783, -8
  %t5785 = inttoptr i64 %t5784 to ptr
  %t5786 = load i64, ptr %t5785
  %t5787 = inttoptr i64 %t5786 to ptr
  %t5788 = call fastcc i64%t5787(i64 %t5783, i64 2, i64 %t5775, i64 %t5776, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5789 = load i64, ptr @.sym.slot.405
  %t5790 = icmp eq i64 %t5789, 0
  br i1 %t5790, label %intern1320, label %interned1321
intern1320:
  %t5791 = call i64 @rt_intern(ptr @.str.sym.404)
  store i64 %t5791, ptr @.sym.slot.405
  br label %interned1321
interned1321:
  %t5792 = phi i64 [ %t5789, %argok1319 ], [ %t5791, %intern1320 ]
  %t5793 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5793)
  %t5794 = and i64 %t5793, -8
  %t5795 = inttoptr i64 %t5794 to ptr
  %t5796 = load i64, ptr %t5795
  %t5797 = inttoptr i64 %t5796 to ptr
  %t5798 = call fastcc i64%t5797(i64 %t5793, i64 4, i64 %t5792, i64 %t5782, i64 %t5788, i64 %t5776, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5799 = load i64, ptr @.sym.slot.405
  %t5800 = icmp eq i64 %t5799, 0
  br i1 %t5800, label %intern1322, label %interned1323
intern1322:
  %t5801 = call i64 @rt_intern(ptr @.str.sym.404)
  store i64 %t5801, ptr @.sym.slot.405
  br label %interned1323
interned1323:
  %t5802 = phi i64 [ %t5799, %interned1321 ], [ %t5801, %intern1322 ]
  %t5803 = or i64 %t5788, %t5782
  %t5804 = and i64 %t5803, 7
  %t5805 = icmp eq i64 %t5804, 0
  br i1 %t5805, label %fixfast1324, label %fixslow1325
fixfast1324:
  %t5806 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5788, i64 %t5782)
  %t5807 = extractvalue {i64, i1} %t5806, 0
  %t5808 = extractvalue {i64, i1} %t5806, 1
  br i1 %t5808, label %fixslow1325, label %fixmerge1326
fixslow1325:
  %t5809 = call i64 @rt_sub(i64 %t5788, i64 %t5782)
  br label %fixmerge1326
fixmerge1326:
  %t5810 = phi i64 [ %t5807, %fixfast1324 ], [ %t5809, %fixslow1325 ]
  %t5811 = or i64 %a1, %t5810
  %t5812 = and i64 %t5811, 7
  %t5813 = icmp eq i64 %t5812, 0
  br i1 %t5813, label %fixfast1327, label %fixslow1328
fixfast1327:
  %t5814 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t5810)
  %t5815 = extractvalue {i64, i1} %t5814, 0
  %t5816 = extractvalue {i64, i1} %t5814, 1
  br i1 %t5816, label %fixslow1328, label %fixmerge1329
fixslow1328:
  %t5817 = call i64 @rt_add(i64 %a1, i64 %t5810)
  br label %fixmerge1329
fixmerge1329:
  %t5818 = phi i64 [ %t5815, %fixfast1327 ], [ %t5817, %fixslow1328 ]
  %t5819 = call i64 @rt_string_length(i64 %a0)
  %t5820 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5820)
  %t5821 = and i64 %t5820, -8
  %t5822 = inttoptr i64 %t5821 to ptr
  %t5823 = load i64, ptr %t5822
  %t5824 = inttoptr i64 %t5823 to ptr
  %t5825 = call fastcc i64%t5824(i64 %t5820, i64 4, i64 %t5802, i64 %a1, i64 %t5818, i64 %t5819, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5826 = or i64 %t5782, %a1
  %t5827 = and i64 %t5826, 7
  %t5828 = icmp eq i64 %t5827, 0
  br i1 %t5828, label %fixfast1330, label %fixslow1331
fixfast1330:
  %t5829 = icmp slt i64 %t5782, %a1
  %t5830 = select i1 %t5829, i64 257, i64 1
  br label %fixmerge1332
fixslow1331:
  %t5831 = call i64 @rt_lt(i64 %t5782, i64 %a1)
  br label %fixmerge1332
fixmerge1332:
  %t5832 = phi i64 [ %t5830, %fixfast1330 ], [ %t5831, %fixslow1331 ]
  %t5833 = icmp ne i64 %t5832, 1
  br i1 %t5833, label %then1333, label %else1334
then1333:
  %t5834 = call ptr @rt_alloc_words(i64 6)
  %t5835 = ptrtoint ptr %t5834 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1095" to i64), ptr %t5834
  %t5836 = or i64 %t5835, 4
  %t5837 = getelementptr i64, ptr %t5834, i64 1
  store i64 %a0, ptr %t5837
  %t5838 = getelementptr i64, ptr %t5834, i64 2
  store i64 %a1, ptr %t5838
  %t5839 = getelementptr i64, ptr %t5834, i64 3
  store i64 %a2, ptr %t5839
  %t5840 = getelementptr i64, ptr %t5834, i64 4
  store i64 %t5782, ptr %t5840
  %t5841 = getelementptr i64, ptr %t5834, i64 5
  store i64 %t5836, ptr %t5841
  %t5842 = or i64 %t5788, %t5782
  %t5843 = and i64 %t5842, 7
  %t5844 = icmp eq i64 %t5843, 0
  br i1 %t5844, label %fixfast1335, label %fixslow1336
fixfast1335:
  %t5845 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5788, i64 %t5782)
  %t5846 = extractvalue {i64, i1} %t5845, 0
  %t5847 = extractvalue {i64, i1} %t5845, 1
  br i1 %t5847, label %fixslow1336, label %fixmerge1337
fixslow1336:
  %t5848 = call i64 @rt_sub(i64 %t5788, i64 %t5782)
  br label %fixmerge1337
fixmerge1337:
  %t5849 = phi i64 [ %t5846, %fixfast1335 ], [ %t5848, %fixslow1336 ]
  %t5850 = or i64 %t5849, 8
  %t5851 = and i64 %t5850, 7
  %t5852 = icmp eq i64 %t5851, 0
  br i1 %t5852, label %fixfast1338, label %fixslow1339
fixfast1338:
  %t5853 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5849, i64 8)
  %t5854 = extractvalue {i64, i1} %t5853, 0
  %t5855 = extractvalue {i64, i1} %t5853, 1
  br i1 %t5855, label %fixslow1339, label %fixmerge1340
fixslow1339:
  %t5856 = call i64 @rt_sub(i64 %t5849, i64 8)
  br label %fixmerge1340
fixmerge1340:
  %t5857 = phi i64 [ %t5854, %fixfast1338 ], [ %t5856, %fixslow1339 ]
  %t5858 = musttail call fastcc i64 @"scheme.base:code_1095"(i64 %t5836, i64 1, i64 %t5857, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5858
else1334:
  %t5859 = call ptr @rt_alloc_words(i64 7)
  %t5860 = ptrtoint ptr %t5859 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1097" to i64), ptr %t5859
  %t5861 = or i64 %t5860, 4
  %t5862 = getelementptr i64, ptr %t5859, i64 1
  store i64 %t5788, ptr %t5862
  %t5863 = getelementptr i64, ptr %t5859, i64 2
  store i64 %t5782, ptr %t5863
  %t5864 = getelementptr i64, ptr %t5859, i64 3
  store i64 %a0, ptr %t5864
  %t5865 = getelementptr i64, ptr %t5859, i64 4
  store i64 %a1, ptr %t5865
  %t5866 = getelementptr i64, ptr %t5859, i64 5
  store i64 %a2, ptr %t5866
  %t5867 = getelementptr i64, ptr %t5859, i64 6
  store i64 %t5861, ptr %t5867
  %t5868 = musttail call fastcc i64 @"scheme.base:code_1097"(i64 %t5861, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5868
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5869 = call i64 @rt_string_length(i64 %a2)
  %t5870 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5870)
  %t5871 = and i64 %t5870, -8
  %t5872 = inttoptr i64 %t5871 to ptr
  %t5873 = load i64, ptr %t5872
  %t5874 = inttoptr i64 %t5873 to ptr
  %t5875 = call fastcc i64%t5874(i64 %t5870, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5876 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5876)
  %t5877 = and i64 %t5876, -8
  %t5878 = inttoptr i64 %t5877 to ptr
  %t5879 = load i64, ptr %t5878
  %t5880 = inttoptr i64 %t5879 to ptr
  %t5881 = call fastcc i64%t5880(i64 %t5876, i64 2, i64 2, i64 %t5869, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5882 = load i64, ptr @.sym.slot.405
  %t5883 = icmp eq i64 %t5882, 0
  br i1 %t5883, label %intern1341, label %interned1342
intern1341:
  %t5884 = call i64 @rt_intern(ptr @.str.sym.404)
  store i64 %t5884, ptr @.sym.slot.405
  br label %interned1342
interned1342:
  %t5885 = phi i64 [ %t5882, %entry ], [ %t5884, %intern1341 ]
  %t5886 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5886)
  %t5887 = and i64 %t5886, -8
  %t5888 = inttoptr i64 %t5887 to ptr
  %t5889 = load i64, ptr %t5888
  %t5890 = inttoptr i64 %t5889 to ptr
  %t5891 = call fastcc i64%t5890(i64 %t5886, i64 4, i64 %t5885, i64 %t5875, i64 %t5881, i64 %t5869, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5892 = load i64, ptr @.sym.slot.405
  %t5893 = icmp eq i64 %t5892, 0
  br i1 %t5893, label %intern1343, label %interned1344
intern1343:
  %t5894 = call i64 @rt_intern(ptr @.str.sym.404)
  store i64 %t5894, ptr @.sym.slot.405
  br label %interned1344
interned1344:
  %t5895 = phi i64 [ %t5892, %interned1342 ], [ %t5894, %intern1343 ]
  %t5896 = or i64 %t5881, %t5875
  %t5897 = and i64 %t5896, 7
  %t5898 = icmp eq i64 %t5897, 0
  br i1 %t5898, label %fixfast1345, label %fixslow1346
fixfast1345:
  %t5899 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5881, i64 %t5875)
  %t5900 = extractvalue {i64, i1} %t5899, 0
  %t5901 = extractvalue {i64, i1} %t5899, 1
  br i1 %t5901, label %fixslow1346, label %fixmerge1347
fixslow1346:
  %t5902 = call i64 @rt_sub(i64 %t5881, i64 %t5875)
  br label %fixmerge1347
fixmerge1347:
  %t5903 = phi i64 [ %t5900, %fixfast1345 ], [ %t5902, %fixslow1346 ]
  %t5904 = or i64 %a1, %t5903
  %t5905 = and i64 %t5904, 7
  %t5906 = icmp eq i64 %t5905, 0
  br i1 %t5906, label %fixfast1348, label %fixslow1349
fixfast1348:
  %t5907 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t5903)
  %t5908 = extractvalue {i64, i1} %t5907, 0
  %t5909 = extractvalue {i64, i1} %t5907, 1
  br i1 %t5909, label %fixslow1349, label %fixmerge1350
fixslow1349:
  %t5910 = call i64 @rt_add(i64 %a1, i64 %t5903)
  br label %fixmerge1350
fixmerge1350:
  %t5911 = phi i64 [ %t5908, %fixfast1348 ], [ %t5910, %fixslow1349 ]
  %t5912 = call i64 @rt_string_length(i64 %a0)
  %t5913 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5913)
  %t5914 = and i64 %t5913, -8
  %t5915 = inttoptr i64 %t5914 to ptr
  %t5916 = load i64, ptr %t5915
  %t5917 = inttoptr i64 %t5916 to ptr
  %t5918 = call fastcc i64%t5917(i64 %t5913, i64 4, i64 %t5895, i64 %a1, i64 %t5911, i64 %t5912, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5919 = or i64 %t5875, %a1
  %t5920 = and i64 %t5919, 7
  %t5921 = icmp eq i64 %t5920, 0
  br i1 %t5921, label %fixfast1351, label %fixslow1352
fixfast1351:
  %t5922 = icmp slt i64 %t5875, %a1
  %t5923 = select i1 %t5922, i64 257, i64 1
  br label %fixmerge1353
fixslow1352:
  %t5924 = call i64 @rt_lt(i64 %t5875, i64 %a1)
  br label %fixmerge1353
fixmerge1353:
  %t5925 = phi i64 [ %t5923, %fixfast1351 ], [ %t5924, %fixslow1352 ]
  %t5926 = icmp ne i64 %t5925, 1
  br i1 %t5926, label %then1354, label %else1355
then1354:
  %t5927 = call ptr @rt_alloc_words(i64 6)
  %t5928 = ptrtoint ptr %t5927 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1095" to i64), ptr %t5927
  %t5929 = or i64 %t5928, 4
  %t5930 = getelementptr i64, ptr %t5927, i64 1
  store i64 %a0, ptr %t5930
  %t5931 = getelementptr i64, ptr %t5927, i64 2
  store i64 %a1, ptr %t5931
  %t5932 = getelementptr i64, ptr %t5927, i64 3
  store i64 %a2, ptr %t5932
  %t5933 = getelementptr i64, ptr %t5927, i64 4
  store i64 %t5875, ptr %t5933
  %t5934 = getelementptr i64, ptr %t5927, i64 5
  store i64 %t5929, ptr %t5934
  %t5935 = or i64 %t5881, %t5875
  %t5936 = and i64 %t5935, 7
  %t5937 = icmp eq i64 %t5936, 0
  br i1 %t5937, label %fixfast1356, label %fixslow1357
fixfast1356:
  %t5938 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5881, i64 %t5875)
  %t5939 = extractvalue {i64, i1} %t5938, 0
  %t5940 = extractvalue {i64, i1} %t5938, 1
  br i1 %t5940, label %fixslow1357, label %fixmerge1358
fixslow1357:
  %t5941 = call i64 @rt_sub(i64 %t5881, i64 %t5875)
  br label %fixmerge1358
fixmerge1358:
  %t5942 = phi i64 [ %t5939, %fixfast1356 ], [ %t5941, %fixslow1357 ]
  %t5943 = or i64 %t5942, 8
  %t5944 = and i64 %t5943, 7
  %t5945 = icmp eq i64 %t5944, 0
  br i1 %t5945, label %fixfast1359, label %fixslow1360
fixfast1359:
  %t5946 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5942, i64 8)
  %t5947 = extractvalue {i64, i1} %t5946, 0
  %t5948 = extractvalue {i64, i1} %t5946, 1
  br i1 %t5948, label %fixslow1360, label %fixmerge1361
fixslow1360:
  %t5949 = call i64 @rt_sub(i64 %t5942, i64 8)
  br label %fixmerge1361
fixmerge1361:
  %t5950 = phi i64 [ %t5947, %fixfast1359 ], [ %t5949, %fixslow1360 ]
  %t5951 = musttail call fastcc i64 @"scheme.base:code_1095"(i64 %t5929, i64 1, i64 %t5950, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5951
else1355:
  %t5952 = call ptr @rt_alloc_words(i64 7)
  %t5953 = ptrtoint ptr %t5952 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1097" to i64), ptr %t5952
  %t5954 = or i64 %t5953, 4
  %t5955 = getelementptr i64, ptr %t5952, i64 1
  store i64 %t5881, ptr %t5955
  %t5956 = getelementptr i64, ptr %t5952, i64 2
  store i64 %t5875, ptr %t5956
  %t5957 = getelementptr i64, ptr %t5952, i64 3
  store i64 %a0, ptr %t5957
  %t5958 = getelementptr i64, ptr %t5952, i64 4
  store i64 %a1, ptr %t5958
  %t5959 = getelementptr i64, ptr %t5952, i64 5
  store i64 %a2, ptr %t5959
  %t5960 = getelementptr i64, ptr %t5952, i64 6
  store i64 %t5954, ptr %t5960
  %t5961 = musttail call fastcc i64 @"scheme.base:code_1097"(i64 %t5954, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5961
}

define fastcc i64 @"scheme.base:code_1110"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5965 = icmp eq i64 %argc, 1
  br i1 %t5965, label %argok1363, label %arityerr1362
arityerr1362:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.407)
  unreachable
argok1363:
  %t5966 = and i64 %self, -8
  %t5967 = inttoptr i64 %t5966 to ptr
  %t5968 = getelementptr i64, ptr %t5967, i64 1
  %t5969 = load i64, ptr %t5968
  %t5970 = or i64 %a0, %t5969
  %t5971 = and i64 %t5970, 7
  %t5972 = icmp eq i64 %t5971, 0
  br i1 %t5972, label %fixfast1364, label %fixslow1365
fixfast1364:
  %t5973 = icmp eq i64 %a0, %t5969
  %t5974 = select i1 %t5973, i64 257, i64 1
  br label %fixmerge1366
fixslow1365:
  %t5975 = call i64 @rt_num_eq(i64 %a0, i64 %t5969)
  br label %fixmerge1366
fixmerge1366:
  %t5976 = phi i64 [ %t5974, %fixfast1364 ], [ %t5975, %fixslow1365 ]
  %t5977 = icmp ne i64 %t5976, 1
  br i1 %t5977, label %then1367, label %else1368
then1367:
  %t5978 = and i64 %self, -8
  %t5979 = inttoptr i64 %t5978 to ptr
  %t5980 = getelementptr i64, ptr %t5979, i64 2
  %t5981 = load i64, ptr %t5980
  ret i64 %t5981
else1368:
  %t5982 = and i64 %self, -8
  %t5983 = inttoptr i64 %t5982 to ptr
  %t5984 = getelementptr i64, ptr %t5983, i64 2
  %t5985 = load i64, ptr %t5984
  %t5986 = and i64 %self, -8
  %t5987 = inttoptr i64 %t5986 to ptr
  %t5988 = getelementptr i64, ptr %t5987, i64 3
  %t5989 = load i64, ptr %t5988
  %t5990 = or i64 %a0, %t5989
  %t5991 = and i64 %t5990, 7
  %t5992 = icmp eq i64 %t5991, 0
  br i1 %t5992, label %fixfast1369, label %fixslow1370
fixfast1369:
  %t5993 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t5989)
  %t5994 = extractvalue {i64, i1} %t5993, 0
  %t5995 = extractvalue {i64, i1} %t5993, 1
  br i1 %t5995, label %fixslow1370, label %fixmerge1371
fixslow1370:
  %t5996 = call i64 @rt_sub(i64 %a0, i64 %t5989)
  br label %fixmerge1371
fixmerge1371:
  %t5997 = phi i64 [ %t5994, %fixfast1369 ], [ %t5996, %fixslow1370 ]
  %t5998 = and i64 %self, -8
  %t5999 = inttoptr i64 %t5998 to ptr
  %t6000 = getelementptr i64, ptr %t5999, i64 4
  %t6001 = load i64, ptr %t6000
  %t6002 = call i64 @rt_bytevector_u8_ref(i64 %t6001, i64 %a0)
  %t6003 = call i64 @rt_bytevector_u8_set(i64 %t5985, i64 %t5997, i64 %t6002)
  %t6004 = or i64 %a0, 8
  %t6005 = and i64 %t6004, 7
  %t6006 = icmp eq i64 %t6005, 0
  br i1 %t6006, label %fixfast1372, label %fixslow1373
fixfast1372:
  %t6007 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6008 = extractvalue {i64, i1} %t6007, 0
  %t6009 = extractvalue {i64, i1} %t6007, 1
  br i1 %t6009, label %fixslow1373, label %fixmerge1374
fixslow1373:
  %t6010 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1374
fixmerge1374:
  %t6011 = phi i64 [ %t6008, %fixfast1372 ], [ %t6010, %fixslow1373 ]
  %t6012 = musttail call fastcc i64 @"scheme.base:code_1110"(i64 %self, i64 1, i64 %t6011, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6012
}

define fastcc i64 @"scheme.base:code:bytevector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t6013 = icmp sge i64 %argc, 1
  br i1 %t6013, label %argok1376, label %arityerr1375
arityerr1375:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.409)
  unreachable
argok1376:
  %t6014 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t6014
  %t6015 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t6015
  %t6016 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t6016
  %t6017 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t6017
  %t6018 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t6018
  %t6019 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t6019
  %t6020 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t6020
  %t6021 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t6021
  %t6022 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t6023 = call i64 @rt_bytevector_length(i64 %a0)
  %t6024 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6024)
  %t6025 = and i64 %t6024, -8
  %t6026 = inttoptr i64 %t6025 to ptr
  %t6027 = load i64, ptr %t6026
  %t6028 = inttoptr i64 %t6027 to ptr
  %t6029 = call fastcc i64%t6028(i64 %t6024, i64 1, i64 %t6022, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6030 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6030)
  %t6031 = and i64 %t6030, -8
  %t6032 = inttoptr i64 %t6031 to ptr
  %t6033 = load i64, ptr %t6032
  %t6034 = inttoptr i64 %t6033 to ptr
  %t6035 = call fastcc i64%t6034(i64 %t6030, i64 2, i64 %t6022, i64 %t6023, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6036 = load i64, ptr @.sym.slot.411
  %t6037 = icmp eq i64 %t6036, 0
  br i1 %t6037, label %intern1377, label %interned1378
intern1377:
  %t6038 = call i64 @rt_intern(ptr @.str.sym.410)
  store i64 %t6038, ptr @.sym.slot.411
  br label %interned1378
interned1378:
  %t6039 = phi i64 [ %t6036, %argok1376 ], [ %t6038, %intern1377 ]
  %t6040 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6040)
  %t6041 = and i64 %t6040, -8
  %t6042 = inttoptr i64 %t6041 to ptr
  %t6043 = load i64, ptr %t6042
  %t6044 = inttoptr i64 %t6043 to ptr
  %t6045 = call fastcc i64%t6044(i64 %t6040, i64 4, i64 %t6039, i64 %t6029, i64 %t6035, i64 %t6023, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6046 = or i64 %t6035, %t6029
  %t6047 = and i64 %t6046, 7
  %t6048 = icmp eq i64 %t6047, 0
  br i1 %t6048, label %fixfast1379, label %fixslow1380
fixfast1379:
  %t6049 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6035, i64 %t6029)
  %t6050 = extractvalue {i64, i1} %t6049, 0
  %t6051 = extractvalue {i64, i1} %t6049, 1
  br i1 %t6051, label %fixslow1380, label %fixmerge1381
fixslow1380:
  %t6052 = call i64 @rt_sub(i64 %t6035, i64 %t6029)
  br label %fixmerge1381
fixmerge1381:
  %t6053 = phi i64 [ %t6050, %fixfast1379 ], [ %t6052, %fixslow1380 ]
  %t6054 = call i64 @rt_make_bytevector(i64 %t6053, i64 0)
  %t6055 = call ptr @rt_alloc_words(i64 6)
  %t6056 = ptrtoint ptr %t6055 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1110" to i64), ptr %t6055
  %t6057 = or i64 %t6056, 4
  %t6058 = getelementptr i64, ptr %t6055, i64 1
  store i64 %t6035, ptr %t6058
  %t6059 = getelementptr i64, ptr %t6055, i64 2
  store i64 %t6054, ptr %t6059
  %t6060 = getelementptr i64, ptr %t6055, i64 3
  store i64 %t6029, ptr %t6060
  %t6061 = getelementptr i64, ptr %t6055, i64 4
  store i64 %a0, ptr %t6061
  %t6062 = getelementptr i64, ptr %t6055, i64 5
  store i64 %t6057, ptr %t6062
  %t6063 = musttail call fastcc i64 @"scheme.base:code_1110"(i64 %t6057, i64 1, i64 %t6029, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6063
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6064 = call i64 @rt_bytevector_length(i64 %a0)
  %t6065 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6065)
  %t6066 = and i64 %t6065, -8
  %t6067 = inttoptr i64 %t6066 to ptr
  %t6068 = load i64, ptr %t6067
  %t6069 = inttoptr i64 %t6068 to ptr
  %t6070 = call fastcc i64%t6069(i64 %t6065, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6071 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6071)
  %t6072 = and i64 %t6071, -8
  %t6073 = inttoptr i64 %t6072 to ptr
  %t6074 = load i64, ptr %t6073
  %t6075 = inttoptr i64 %t6074 to ptr
  %t6076 = call fastcc i64%t6075(i64 %t6071, i64 2, i64 2, i64 %t6064, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6077 = load i64, ptr @.sym.slot.411
  %t6078 = icmp eq i64 %t6077, 0
  br i1 %t6078, label %intern1382, label %interned1383
intern1382:
  %t6079 = call i64 @rt_intern(ptr @.str.sym.410)
  store i64 %t6079, ptr @.sym.slot.411
  br label %interned1383
interned1383:
  %t6080 = phi i64 [ %t6077, %entry ], [ %t6079, %intern1382 ]
  %t6081 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6081)
  %t6082 = and i64 %t6081, -8
  %t6083 = inttoptr i64 %t6082 to ptr
  %t6084 = load i64, ptr %t6083
  %t6085 = inttoptr i64 %t6084 to ptr
  %t6086 = call fastcc i64%t6085(i64 %t6081, i64 4, i64 %t6080, i64 %t6070, i64 %t6076, i64 %t6064, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6087 = or i64 %t6076, %t6070
  %t6088 = and i64 %t6087, 7
  %t6089 = icmp eq i64 %t6088, 0
  br i1 %t6089, label %fixfast1384, label %fixslow1385
fixfast1384:
  %t6090 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6076, i64 %t6070)
  %t6091 = extractvalue {i64, i1} %t6090, 0
  %t6092 = extractvalue {i64, i1} %t6090, 1
  br i1 %t6092, label %fixslow1385, label %fixmerge1386
fixslow1385:
  %t6093 = call i64 @rt_sub(i64 %t6076, i64 %t6070)
  br label %fixmerge1386
fixmerge1386:
  %t6094 = phi i64 [ %t6091, %fixfast1384 ], [ %t6093, %fixslow1385 ]
  %t6095 = call i64 @rt_make_bytevector(i64 %t6094, i64 0)
  %t6096 = call ptr @rt_alloc_words(i64 6)
  %t6097 = ptrtoint ptr %t6096 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1110" to i64), ptr %t6096
  %t6098 = or i64 %t6097, 4
  %t6099 = getelementptr i64, ptr %t6096, i64 1
  store i64 %t6076, ptr %t6099
  %t6100 = getelementptr i64, ptr %t6096, i64 2
  store i64 %t6095, ptr %t6100
  %t6101 = getelementptr i64, ptr %t6096, i64 3
  store i64 %t6070, ptr %t6101
  %t6102 = getelementptr i64, ptr %t6096, i64 4
  store i64 %a0, ptr %t6102
  %t6103 = getelementptr i64, ptr %t6096, i64 5
  store i64 %t6098, ptr %t6103
  %t6104 = musttail call fastcc i64 @"scheme.base:code_1110"(i64 %t6098, i64 1, i64 %t6070, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6104
}

define fastcc i64 @"scheme.base:code_1130"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6108 = icmp eq i64 %argc, 1
  br i1 %t6108, label %argok1388, label %arityerr1387
arityerr1387:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.413)
  unreachable
argok1388:
  %t6109 = or i64 %a0, 0
  %t6110 = and i64 %t6109, 7
  %t6111 = icmp eq i64 %t6110, 0
  br i1 %t6111, label %fixfast1389, label %fixslow1390
fixfast1389:
  %t6112 = icmp slt i64 %a0, 0
  %t6113 = select i1 %t6112, i64 257, i64 1
  br label %fixmerge1391
fixslow1390:
  %t6114 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1391
fixmerge1391:
  %t6115 = phi i64 [ %t6113, %fixfast1389 ], [ %t6114, %fixslow1390 ]
  %t6116 = icmp ne i64 %t6115, 1
  br i1 %t6116, label %then1392, label %else1393
then1392:
  %t6117 = load i64, ptr @"emit.internal:void"
  %t6118 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t6117, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6118
else1393:
  %t6119 = and i64 %self, -8
  %t6120 = inttoptr i64 %t6119 to ptr
  %t6121 = getelementptr i64, ptr %t6120, i64 1
  %t6122 = load i64, ptr %t6121
  %t6123 = and i64 %self, -8
  %t6124 = inttoptr i64 %t6123 to ptr
  %t6125 = getelementptr i64, ptr %t6124, i64 2
  %t6126 = load i64, ptr %t6125
  %t6127 = or i64 %t6126, %a0
  %t6128 = and i64 %t6127, 7
  %t6129 = icmp eq i64 %t6128, 0
  br i1 %t6129, label %fixfast1394, label %fixslow1395
fixfast1394:
  %t6130 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6126, i64 %a0)
  %t6131 = extractvalue {i64, i1} %t6130, 0
  %t6132 = extractvalue {i64, i1} %t6130, 1
  br i1 %t6132, label %fixslow1395, label %fixmerge1396
fixslow1395:
  %t6133 = call i64 @rt_add(i64 %t6126, i64 %a0)
  br label %fixmerge1396
fixmerge1396:
  %t6134 = phi i64 [ %t6131, %fixfast1394 ], [ %t6133, %fixslow1395 ]
  %t6135 = and i64 %self, -8
  %t6136 = inttoptr i64 %t6135 to ptr
  %t6137 = getelementptr i64, ptr %t6136, i64 3
  %t6138 = load i64, ptr %t6137
  %t6139 = and i64 %self, -8
  %t6140 = inttoptr i64 %t6139 to ptr
  %t6141 = getelementptr i64, ptr %t6140, i64 4
  %t6142 = load i64, ptr %t6141
  %t6143 = or i64 %t6142, %a0
  %t6144 = and i64 %t6143, 7
  %t6145 = icmp eq i64 %t6144, 0
  br i1 %t6145, label %fixfast1397, label %fixslow1398
fixfast1397:
  %t6146 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6142, i64 %a0)
  %t6147 = extractvalue {i64, i1} %t6146, 0
  %t6148 = extractvalue {i64, i1} %t6146, 1
  br i1 %t6148, label %fixslow1398, label %fixmerge1399
fixslow1398:
  %t6149 = call i64 @rt_add(i64 %t6142, i64 %a0)
  br label %fixmerge1399
fixmerge1399:
  %t6150 = phi i64 [ %t6147, %fixfast1397 ], [ %t6149, %fixslow1398 ]
  %t6151 = call i64 @rt_bytevector_u8_ref(i64 %t6138, i64 %t6150)
  %t6152 = call i64 @rt_bytevector_u8_set(i64 %t6122, i64 %t6134, i64 %t6151)
  %t6153 = or i64 %a0, 8
  %t6154 = and i64 %t6153, 7
  %t6155 = icmp eq i64 %t6154, 0
  br i1 %t6155, label %fixfast1400, label %fixslow1401
fixfast1400:
  %t6156 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t6157 = extractvalue {i64, i1} %t6156, 0
  %t6158 = extractvalue {i64, i1} %t6156, 1
  br i1 %t6158, label %fixslow1401, label %fixmerge1402
fixslow1401:
  %t6159 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1402
fixmerge1402:
  %t6160 = phi i64 [ %t6157, %fixfast1400 ], [ %t6159, %fixslow1401 ]
  %t6161 = musttail call fastcc i64 @"scheme.base:code_1130"(i64 %self, i64 1, i64 %t6160, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6161
}

define fastcc i64 @"scheme.base:code_1132"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6162 = icmp eq i64 %argc, 1
  br i1 %t6162, label %argok1404, label %arityerr1403
arityerr1403:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.415)
  unreachable
argok1404:
  %t6163 = and i64 %self, -8
  %t6164 = inttoptr i64 %t6163 to ptr
  %t6165 = getelementptr i64, ptr %t6164, i64 1
  %t6166 = load i64, ptr %t6165
  %t6167 = and i64 %self, -8
  %t6168 = inttoptr i64 %t6167 to ptr
  %t6169 = getelementptr i64, ptr %t6168, i64 2
  %t6170 = load i64, ptr %t6169
  %t6171 = or i64 %t6166, %t6170
  %t6172 = and i64 %t6171, 7
  %t6173 = icmp eq i64 %t6172, 0
  br i1 %t6173, label %fixfast1405, label %fixslow1406
fixfast1405:
  %t6174 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6166, i64 %t6170)
  %t6175 = extractvalue {i64, i1} %t6174, 0
  %t6176 = extractvalue {i64, i1} %t6174, 1
  br i1 %t6176, label %fixslow1406, label %fixmerge1407
fixslow1406:
  %t6177 = call i64 @rt_sub(i64 %t6166, i64 %t6170)
  br label %fixmerge1407
fixmerge1407:
  %t6178 = phi i64 [ %t6175, %fixfast1405 ], [ %t6177, %fixslow1406 ]
  %t6179 = or i64 %a0, %t6178
  %t6180 = and i64 %t6179, 7
  %t6181 = icmp eq i64 %t6180, 0
  br i1 %t6181, label %fixfast1408, label %fixslow1409
fixfast1408:
  %t6182 = icmp eq i64 %a0, %t6178
  %t6183 = select i1 %t6182, i64 257, i64 1
  br label %fixmerge1410
fixslow1409:
  %t6184 = call i64 @rt_num_eq(i64 %a0, i64 %t6178)
  br label %fixmerge1410
fixmerge1410:
  %t6185 = phi i64 [ %t6183, %fixfast1408 ], [ %t6184, %fixslow1409 ]
  %t6186 = icmp ne i64 %t6185, 1
  br i1 %t6186, label %then1411, label %else1412
then1411:
  %t6187 = load i64, ptr @"emit.internal:void"
  %t6188 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t6187, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6188
else1412:
  %t6189 = and i64 %self, -8
  %t6190 = inttoptr i64 %t6189 to ptr
  %t6191 = getelementptr i64, ptr %t6190, i64 3
  %t6192 = load i64, ptr %t6191
  %t6193 = and i64 %self, -8
  %t6194 = inttoptr i64 %t6193 to ptr
  %t6195 = getelementptr i64, ptr %t6194, i64 4
  %t6196 = load i64, ptr %t6195
  %t6197 = or i64 %t6196, %a0
  %t6198 = and i64 %t6197, 7
  %t6199 = icmp eq i64 %t6198, 0
  br i1 %t6199, label %fixfast1413, label %fixslow1414
fixfast1413:
  %t6200 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6196, i64 %a0)
  %t6201 = extractvalue {i64, i1} %t6200, 0
  %t6202 = extractvalue {i64, i1} %t6200, 1
  br i1 %t6202, label %fixslow1414, label %fixmerge1415
fixslow1414:
  %t6203 = call i64 @rt_add(i64 %t6196, i64 %a0)
  br label %fixmerge1415
fixmerge1415:
  %t6204 = phi i64 [ %t6201, %fixfast1413 ], [ %t6203, %fixslow1414 ]
  %t6205 = and i64 %self, -8
  %t6206 = inttoptr i64 %t6205 to ptr
  %t6207 = getelementptr i64, ptr %t6206, i64 5
  %t6208 = load i64, ptr %t6207
  %t6209 = and i64 %self, -8
  %t6210 = inttoptr i64 %t6209 to ptr
  %t6211 = getelementptr i64, ptr %t6210, i64 2
  %t6212 = load i64, ptr %t6211
  %t6213 = or i64 %t6212, %a0
  %t6214 = and i64 %t6213, 7
  %t6215 = icmp eq i64 %t6214, 0
  br i1 %t6215, label %fixfast1416, label %fixslow1417
fixfast1416:
  %t6216 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6212, i64 %a0)
  %t6217 = extractvalue {i64, i1} %t6216, 0
  %t6218 = extractvalue {i64, i1} %t6216, 1
  br i1 %t6218, label %fixslow1417, label %fixmerge1418
fixslow1417:
  %t6219 = call i64 @rt_add(i64 %t6212, i64 %a0)
  br label %fixmerge1418
fixmerge1418:
  %t6220 = phi i64 [ %t6217, %fixfast1416 ], [ %t6219, %fixslow1417 ]
  %t6221 = call i64 @rt_bytevector_u8_ref(i64 %t6208, i64 %t6220)
  %t6222 = call i64 @rt_bytevector_u8_set(i64 %t6192, i64 %t6204, i64 %t6221)
  %t6223 = or i64 %a0, 8
  %t6224 = and i64 %t6223, 7
  %t6225 = icmp eq i64 %t6224, 0
  br i1 %t6225, label %fixfast1419, label %fixslow1420
fixfast1419:
  %t6226 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6227 = extractvalue {i64, i1} %t6226, 0
  %t6228 = extractvalue {i64, i1} %t6226, 1
  br i1 %t6228, label %fixslow1420, label %fixmerge1421
fixslow1420:
  %t6229 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1421
fixmerge1421:
  %t6230 = phi i64 [ %t6227, %fixfast1419 ], [ %t6229, %fixslow1420 ]
  %t6231 = musttail call fastcc i64 @"scheme.base:code_1132"(i64 %self, i64 1, i64 %t6230, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6231
}

define fastcc i64 @"scheme.base:code:bytevector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t6232 = icmp sge i64 %argc, 3
  br i1 %t6232, label %argok1423, label %arityerr1422
arityerr1422:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.417)
  unreachable
argok1423:
  %t6233 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t6233
  %t6234 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t6234
  %t6235 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t6235
  %t6236 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t6236
  %t6237 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t6237
  %t6238 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t6238
  %t6239 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t6239
  %t6240 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t6240
  %t6241 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %restspill, ptr %overflow)
  %t6242 = call i64 @rt_bytevector_length(i64 %a2)
  %t6243 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6243)
  %t6244 = and i64 %t6243, -8
  %t6245 = inttoptr i64 %t6244 to ptr
  %t6246 = load i64, ptr %t6245
  %t6247 = inttoptr i64 %t6246 to ptr
  %t6248 = call fastcc i64%t6247(i64 %t6243, i64 1, i64 %t6241, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6249 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6249)
  %t6250 = and i64 %t6249, -8
  %t6251 = inttoptr i64 %t6250 to ptr
  %t6252 = load i64, ptr %t6251
  %t6253 = inttoptr i64 %t6252 to ptr
  %t6254 = call fastcc i64%t6253(i64 %t6249, i64 2, i64 %t6241, i64 %t6242, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6255 = load i64, ptr @.sym.slot.419
  %t6256 = icmp eq i64 %t6255, 0
  br i1 %t6256, label %intern1424, label %interned1425
intern1424:
  %t6257 = call i64 @rt_intern(ptr @.str.sym.418)
  store i64 %t6257, ptr @.sym.slot.419
  br label %interned1425
interned1425:
  %t6258 = phi i64 [ %t6255, %argok1423 ], [ %t6257, %intern1424 ]
  %t6259 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6259)
  %t6260 = and i64 %t6259, -8
  %t6261 = inttoptr i64 %t6260 to ptr
  %t6262 = load i64, ptr %t6261
  %t6263 = inttoptr i64 %t6262 to ptr
  %t6264 = call fastcc i64%t6263(i64 %t6259, i64 4, i64 %t6258, i64 %t6248, i64 %t6254, i64 %t6242, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6265 = load i64, ptr @.sym.slot.419
  %t6266 = icmp eq i64 %t6265, 0
  br i1 %t6266, label %intern1426, label %interned1427
intern1426:
  %t6267 = call i64 @rt_intern(ptr @.str.sym.418)
  store i64 %t6267, ptr @.sym.slot.419
  br label %interned1427
interned1427:
  %t6268 = phi i64 [ %t6265, %interned1425 ], [ %t6267, %intern1426 ]
  %t6269 = or i64 %t6254, %t6248
  %t6270 = and i64 %t6269, 7
  %t6271 = icmp eq i64 %t6270, 0
  br i1 %t6271, label %fixfast1428, label %fixslow1429
fixfast1428:
  %t6272 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6254, i64 %t6248)
  %t6273 = extractvalue {i64, i1} %t6272, 0
  %t6274 = extractvalue {i64, i1} %t6272, 1
  br i1 %t6274, label %fixslow1429, label %fixmerge1430
fixslow1429:
  %t6275 = call i64 @rt_sub(i64 %t6254, i64 %t6248)
  br label %fixmerge1430
fixmerge1430:
  %t6276 = phi i64 [ %t6273, %fixfast1428 ], [ %t6275, %fixslow1429 ]
  %t6277 = or i64 %a1, %t6276
  %t6278 = and i64 %t6277, 7
  %t6279 = icmp eq i64 %t6278, 0
  br i1 %t6279, label %fixfast1431, label %fixslow1432
fixfast1431:
  %t6280 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6276)
  %t6281 = extractvalue {i64, i1} %t6280, 0
  %t6282 = extractvalue {i64, i1} %t6280, 1
  br i1 %t6282, label %fixslow1432, label %fixmerge1433
fixslow1432:
  %t6283 = call i64 @rt_add(i64 %a1, i64 %t6276)
  br label %fixmerge1433
fixmerge1433:
  %t6284 = phi i64 [ %t6281, %fixfast1431 ], [ %t6283, %fixslow1432 ]
  %t6285 = call i64 @rt_bytevector_length(i64 %a0)
  %t6286 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6286)
  %t6287 = and i64 %t6286, -8
  %t6288 = inttoptr i64 %t6287 to ptr
  %t6289 = load i64, ptr %t6288
  %t6290 = inttoptr i64 %t6289 to ptr
  %t6291 = call fastcc i64%t6290(i64 %t6286, i64 4, i64 %t6268, i64 %a1, i64 %t6284, i64 %t6285, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6292 = or i64 %t6248, %a1
  %t6293 = and i64 %t6292, 7
  %t6294 = icmp eq i64 %t6293, 0
  br i1 %t6294, label %fixfast1434, label %fixslow1435
fixfast1434:
  %t6295 = icmp slt i64 %t6248, %a1
  %t6296 = select i1 %t6295, i64 257, i64 1
  br label %fixmerge1436
fixslow1435:
  %t6297 = call i64 @rt_lt(i64 %t6248, i64 %a1)
  br label %fixmerge1436
fixmerge1436:
  %t6298 = phi i64 [ %t6296, %fixfast1434 ], [ %t6297, %fixslow1435 ]
  %t6299 = icmp ne i64 %t6298, 1
  br i1 %t6299, label %then1437, label %else1438
then1437:
  %t6300 = call ptr @rt_alloc_words(i64 6)
  %t6301 = ptrtoint ptr %t6300 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1130" to i64), ptr %t6300
  %t6302 = or i64 %t6301, 4
  %t6303 = getelementptr i64, ptr %t6300, i64 1
  store i64 %a0, ptr %t6303
  %t6304 = getelementptr i64, ptr %t6300, i64 2
  store i64 %a1, ptr %t6304
  %t6305 = getelementptr i64, ptr %t6300, i64 3
  store i64 %a2, ptr %t6305
  %t6306 = getelementptr i64, ptr %t6300, i64 4
  store i64 %t6248, ptr %t6306
  %t6307 = getelementptr i64, ptr %t6300, i64 5
  store i64 %t6302, ptr %t6307
  %t6308 = or i64 %t6254, %t6248
  %t6309 = and i64 %t6308, 7
  %t6310 = icmp eq i64 %t6309, 0
  br i1 %t6310, label %fixfast1439, label %fixslow1440
fixfast1439:
  %t6311 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6254, i64 %t6248)
  %t6312 = extractvalue {i64, i1} %t6311, 0
  %t6313 = extractvalue {i64, i1} %t6311, 1
  br i1 %t6313, label %fixslow1440, label %fixmerge1441
fixslow1440:
  %t6314 = call i64 @rt_sub(i64 %t6254, i64 %t6248)
  br label %fixmerge1441
fixmerge1441:
  %t6315 = phi i64 [ %t6312, %fixfast1439 ], [ %t6314, %fixslow1440 ]
  %t6316 = or i64 %t6315, 8
  %t6317 = and i64 %t6316, 7
  %t6318 = icmp eq i64 %t6317, 0
  br i1 %t6318, label %fixfast1442, label %fixslow1443
fixfast1442:
  %t6319 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6315, i64 8)
  %t6320 = extractvalue {i64, i1} %t6319, 0
  %t6321 = extractvalue {i64, i1} %t6319, 1
  br i1 %t6321, label %fixslow1443, label %fixmerge1444
fixslow1443:
  %t6322 = call i64 @rt_sub(i64 %t6315, i64 8)
  br label %fixmerge1444
fixmerge1444:
  %t6323 = phi i64 [ %t6320, %fixfast1442 ], [ %t6322, %fixslow1443 ]
  %t6324 = musttail call fastcc i64 @"scheme.base:code_1130"(i64 %t6302, i64 1, i64 %t6323, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6324
else1438:
  %t6325 = call ptr @rt_alloc_words(i64 7)
  %t6326 = ptrtoint ptr %t6325 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1132" to i64), ptr %t6325
  %t6327 = or i64 %t6326, 4
  %t6328 = getelementptr i64, ptr %t6325, i64 1
  store i64 %t6254, ptr %t6328
  %t6329 = getelementptr i64, ptr %t6325, i64 2
  store i64 %t6248, ptr %t6329
  %t6330 = getelementptr i64, ptr %t6325, i64 3
  store i64 %a0, ptr %t6330
  %t6331 = getelementptr i64, ptr %t6325, i64 4
  store i64 %a1, ptr %t6331
  %t6332 = getelementptr i64, ptr %t6325, i64 5
  store i64 %a2, ptr %t6332
  %t6333 = getelementptr i64, ptr %t6325, i64 6
  store i64 %t6327, ptr %t6333
  %t6334 = musttail call fastcc i64 @"scheme.base:code_1132"(i64 %t6327, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6334
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6335 = call i64 @rt_bytevector_length(i64 %a2)
  %t6336 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6336)
  %t6337 = and i64 %t6336, -8
  %t6338 = inttoptr i64 %t6337 to ptr
  %t6339 = load i64, ptr %t6338
  %t6340 = inttoptr i64 %t6339 to ptr
  %t6341 = call fastcc i64%t6340(i64 %t6336, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6342 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6342)
  %t6343 = and i64 %t6342, -8
  %t6344 = inttoptr i64 %t6343 to ptr
  %t6345 = load i64, ptr %t6344
  %t6346 = inttoptr i64 %t6345 to ptr
  %t6347 = call fastcc i64%t6346(i64 %t6342, i64 2, i64 2, i64 %t6335, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6348 = load i64, ptr @.sym.slot.419
  %t6349 = icmp eq i64 %t6348, 0
  br i1 %t6349, label %intern1445, label %interned1446
intern1445:
  %t6350 = call i64 @rt_intern(ptr @.str.sym.418)
  store i64 %t6350, ptr @.sym.slot.419
  br label %interned1446
interned1446:
  %t6351 = phi i64 [ %t6348, %entry ], [ %t6350, %intern1445 ]
  %t6352 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6352)
  %t6353 = and i64 %t6352, -8
  %t6354 = inttoptr i64 %t6353 to ptr
  %t6355 = load i64, ptr %t6354
  %t6356 = inttoptr i64 %t6355 to ptr
  %t6357 = call fastcc i64%t6356(i64 %t6352, i64 4, i64 %t6351, i64 %t6341, i64 %t6347, i64 %t6335, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6358 = load i64, ptr @.sym.slot.419
  %t6359 = icmp eq i64 %t6358, 0
  br i1 %t6359, label %intern1447, label %interned1448
intern1447:
  %t6360 = call i64 @rt_intern(ptr @.str.sym.418)
  store i64 %t6360, ptr @.sym.slot.419
  br label %interned1448
interned1448:
  %t6361 = phi i64 [ %t6358, %interned1446 ], [ %t6360, %intern1447 ]
  %t6362 = or i64 %t6347, %t6341
  %t6363 = and i64 %t6362, 7
  %t6364 = icmp eq i64 %t6363, 0
  br i1 %t6364, label %fixfast1449, label %fixslow1450
fixfast1449:
  %t6365 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6347, i64 %t6341)
  %t6366 = extractvalue {i64, i1} %t6365, 0
  %t6367 = extractvalue {i64, i1} %t6365, 1
  br i1 %t6367, label %fixslow1450, label %fixmerge1451
fixslow1450:
  %t6368 = call i64 @rt_sub(i64 %t6347, i64 %t6341)
  br label %fixmerge1451
fixmerge1451:
  %t6369 = phi i64 [ %t6366, %fixfast1449 ], [ %t6368, %fixslow1450 ]
  %t6370 = or i64 %a1, %t6369
  %t6371 = and i64 %t6370, 7
  %t6372 = icmp eq i64 %t6371, 0
  br i1 %t6372, label %fixfast1452, label %fixslow1453
fixfast1452:
  %t6373 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6369)
  %t6374 = extractvalue {i64, i1} %t6373, 0
  %t6375 = extractvalue {i64, i1} %t6373, 1
  br i1 %t6375, label %fixslow1453, label %fixmerge1454
fixslow1453:
  %t6376 = call i64 @rt_add(i64 %a1, i64 %t6369)
  br label %fixmerge1454
fixmerge1454:
  %t6377 = phi i64 [ %t6374, %fixfast1452 ], [ %t6376, %fixslow1453 ]
  %t6378 = call i64 @rt_bytevector_length(i64 %a0)
  %t6379 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6379)
  %t6380 = and i64 %t6379, -8
  %t6381 = inttoptr i64 %t6380 to ptr
  %t6382 = load i64, ptr %t6381
  %t6383 = inttoptr i64 %t6382 to ptr
  %t6384 = call fastcc i64%t6383(i64 %t6379, i64 4, i64 %t6361, i64 %a1, i64 %t6377, i64 %t6378, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6385 = or i64 %t6341, %a1
  %t6386 = and i64 %t6385, 7
  %t6387 = icmp eq i64 %t6386, 0
  br i1 %t6387, label %fixfast1455, label %fixslow1456
fixfast1455:
  %t6388 = icmp slt i64 %t6341, %a1
  %t6389 = select i1 %t6388, i64 257, i64 1
  br label %fixmerge1457
fixslow1456:
  %t6390 = call i64 @rt_lt(i64 %t6341, i64 %a1)
  br label %fixmerge1457
fixmerge1457:
  %t6391 = phi i64 [ %t6389, %fixfast1455 ], [ %t6390, %fixslow1456 ]
  %t6392 = icmp ne i64 %t6391, 1
  br i1 %t6392, label %then1458, label %else1459
then1458:
  %t6393 = call ptr @rt_alloc_words(i64 6)
  %t6394 = ptrtoint ptr %t6393 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1130" to i64), ptr %t6393
  %t6395 = or i64 %t6394, 4
  %t6396 = getelementptr i64, ptr %t6393, i64 1
  store i64 %a0, ptr %t6396
  %t6397 = getelementptr i64, ptr %t6393, i64 2
  store i64 %a1, ptr %t6397
  %t6398 = getelementptr i64, ptr %t6393, i64 3
  store i64 %a2, ptr %t6398
  %t6399 = getelementptr i64, ptr %t6393, i64 4
  store i64 %t6341, ptr %t6399
  %t6400 = getelementptr i64, ptr %t6393, i64 5
  store i64 %t6395, ptr %t6400
  %t6401 = or i64 %t6347, %t6341
  %t6402 = and i64 %t6401, 7
  %t6403 = icmp eq i64 %t6402, 0
  br i1 %t6403, label %fixfast1460, label %fixslow1461
fixfast1460:
  %t6404 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6347, i64 %t6341)
  %t6405 = extractvalue {i64, i1} %t6404, 0
  %t6406 = extractvalue {i64, i1} %t6404, 1
  br i1 %t6406, label %fixslow1461, label %fixmerge1462
fixslow1461:
  %t6407 = call i64 @rt_sub(i64 %t6347, i64 %t6341)
  br label %fixmerge1462
fixmerge1462:
  %t6408 = phi i64 [ %t6405, %fixfast1460 ], [ %t6407, %fixslow1461 ]
  %t6409 = or i64 %t6408, 8
  %t6410 = and i64 %t6409, 7
  %t6411 = icmp eq i64 %t6410, 0
  br i1 %t6411, label %fixfast1463, label %fixslow1464
fixfast1463:
  %t6412 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6408, i64 8)
  %t6413 = extractvalue {i64, i1} %t6412, 0
  %t6414 = extractvalue {i64, i1} %t6412, 1
  br i1 %t6414, label %fixslow1464, label %fixmerge1465
fixslow1464:
  %t6415 = call i64 @rt_sub(i64 %t6408, i64 8)
  br label %fixmerge1465
fixmerge1465:
  %t6416 = phi i64 [ %t6413, %fixfast1463 ], [ %t6415, %fixslow1464 ]
  %t6417 = musttail call fastcc i64 @"scheme.base:code_1130"(i64 %t6395, i64 1, i64 %t6416, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6417
else1459:
  %t6418 = call ptr @rt_alloc_words(i64 7)
  %t6419 = ptrtoint ptr %t6418 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1132" to i64), ptr %t6418
  %t6420 = or i64 %t6419, 4
  %t6421 = getelementptr i64, ptr %t6418, i64 1
  store i64 %t6347, ptr %t6421
  %t6422 = getelementptr i64, ptr %t6418, i64 2
  store i64 %t6341, ptr %t6422
  %t6423 = getelementptr i64, ptr %t6418, i64 3
  store i64 %a0, ptr %t6423
  %t6424 = getelementptr i64, ptr %t6418, i64 4
  store i64 %a1, ptr %t6424
  %t6425 = getelementptr i64, ptr %t6418, i64 5
  store i64 %a2, ptr %t6425
  %t6426 = getelementptr i64, ptr %t6418, i64 6
  store i64 %t6420, ptr %t6426
  %t6427 = musttail call fastcc i64 @"scheme.base:code_1132"(i64 %t6420, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6427
}

define fastcc i64 @"scheme.base:code_1148"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6431 = icmp eq i64 %argc, 1
  br i1 %t6431, label %argok1467, label %arityerr1466
arityerr1466:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.421)
  unreachable
argok1467:
  %t6432 = and i64 %self, -8
  %t6433 = inttoptr i64 %t6432 to ptr
  %t6434 = getelementptr i64, ptr %t6433, i64 1
  %t6435 = load i64, ptr %t6434
  %t6436 = or i64 %a0, %t6435
  %t6437 = and i64 %t6436, 7
  %t6438 = icmp eq i64 %t6437, 0
  br i1 %t6438, label %fixfast1468, label %fixslow1469
fixfast1468:
  %t6439 = icmp eq i64 %a0, %t6435
  %t6440 = select i1 %t6439, i64 257, i64 1
  br label %fixmerge1470
fixslow1469:
  %t6441 = call i64 @rt_num_eq(i64 %a0, i64 %t6435)
  br label %fixmerge1470
fixmerge1470:
  %t6442 = phi i64 [ %t6440, %fixfast1468 ], [ %t6441, %fixslow1469 ]
  %t6443 = icmp ne i64 %t6442, 1
  br i1 %t6443, label %then1471, label %else1472
then1471:
  %t6444 = and i64 %self, -8
  %t6445 = inttoptr i64 %t6444 to ptr
  %t6446 = getelementptr i64, ptr %t6445, i64 3
  %t6447 = load i64, ptr %t6446
  %t6448 = call i64 @rt_cdr(i64 %t6447)
  %t6449 = and i64 %self, -8
  %t6450 = inttoptr i64 %t6449 to ptr
  %t6451 = getelementptr i64, ptr %t6450, i64 4
  %t6452 = load i64, ptr %t6451
  %t6453 = and i64 %self, -8
  %t6454 = inttoptr i64 %t6453 to ptr
  %t6455 = getelementptr i64, ptr %t6454, i64 1
  %t6456 = load i64, ptr %t6455
  %t6457 = or i64 %t6452, %t6456
  %t6458 = and i64 %t6457, 7
  %t6459 = icmp eq i64 %t6458, 0
  br i1 %t6459, label %fixfast1473, label %fixslow1474
fixfast1473:
  %t6460 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6452, i64 %t6456)
  %t6461 = extractvalue {i64, i1} %t6460, 0
  %t6462 = extractvalue {i64, i1} %t6460, 1
  br i1 %t6462, label %fixslow1474, label %fixmerge1475
fixslow1474:
  %t6463 = call i64 @rt_add(i64 %t6452, i64 %t6456)
  br label %fixmerge1475
fixmerge1475:
  %t6464 = phi i64 [ %t6461, %fixfast1473 ], [ %t6463, %fixslow1474 ]
  %t6465 = and i64 %self, -8
  %t6466 = inttoptr i64 %t6465 to ptr
  %t6467 = getelementptr i64, ptr %t6466, i64 2
  %t6468 = load i64, ptr %t6467
  %t6469 = musttail call fastcc i64 @"scheme.base:code_1146"(i64 %t6468, i64 2, i64 %t6448, i64 %t6464, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6469
else1472:
  %t6470 = and i64 %self, -8
  %t6471 = inttoptr i64 %t6470 to ptr
  %t6472 = getelementptr i64, ptr %t6471, i64 5
  %t6473 = load i64, ptr %t6472
  %t6474 = and i64 %self, -8
  %t6475 = inttoptr i64 %t6474 to ptr
  %t6476 = getelementptr i64, ptr %t6475, i64 4
  %t6477 = load i64, ptr %t6476
  %t6478 = or i64 %t6477, %a0
  %t6479 = and i64 %t6478, 7
  %t6480 = icmp eq i64 %t6479, 0
  br i1 %t6480, label %fixfast1476, label %fixslow1477
fixfast1476:
  %t6481 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6477, i64 %a0)
  %t6482 = extractvalue {i64, i1} %t6481, 0
  %t6483 = extractvalue {i64, i1} %t6481, 1
  br i1 %t6483, label %fixslow1477, label %fixmerge1478
fixslow1477:
  %t6484 = call i64 @rt_add(i64 %t6477, i64 %a0)
  br label %fixmerge1478
fixmerge1478:
  %t6485 = phi i64 [ %t6482, %fixfast1476 ], [ %t6484, %fixslow1477 ]
  %t6486 = and i64 %self, -8
  %t6487 = inttoptr i64 %t6486 to ptr
  %t6488 = getelementptr i64, ptr %t6487, i64 6
  %t6489 = load i64, ptr %t6488
  %t6490 = call i64 @rt_bytevector_u8_ref(i64 %t6489, i64 %a0)
  %t6491 = call i64 @rt_bytevector_u8_set(i64 %t6473, i64 %t6485, i64 %t6490)
  %t6492 = or i64 %a0, 8
  %t6493 = and i64 %t6492, 7
  %t6494 = icmp eq i64 %t6493, 0
  br i1 %t6494, label %fixfast1479, label %fixslow1480
fixfast1479:
  %t6495 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6496 = extractvalue {i64, i1} %t6495, 0
  %t6497 = extractvalue {i64, i1} %t6495, 1
  br i1 %t6497, label %fixslow1480, label %fixmerge1481
fixslow1480:
  %t6498 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1481
fixmerge1481:
  %t6499 = phi i64 [ %t6496, %fixfast1479 ], [ %t6498, %fixslow1480 ]
  %t6500 = musttail call fastcc i64 @"scheme.base:code_1148"(i64 %self, i64 1, i64 %t6499, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6500
}

define fastcc i64 @"scheme.base:code_1146"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6501 = icmp eq i64 %argc, 2
  br i1 %t6501, label %argok1483, label %arityerr1482
arityerr1482:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.423)
  unreachable
argok1483:
  %t6502 = call i64 @rt_null_p(i64 %a0)
  %t6503 = icmp ne i64 %t6502, 1
  br i1 %t6503, label %then1484, label %else1485
then1484:
  %t6504 = and i64 %self, -8
  %t6505 = inttoptr i64 %t6504 to ptr
  %t6506 = getelementptr i64, ptr %t6505, i64 1
  %t6507 = load i64, ptr %t6506
  ret i64 %t6507
else1485:
  %t6508 = call i64 @rt_car(i64 %a0)
  %t6509 = call i64 @rt_bytevector_length(i64 %t6508)
  %t6510 = call ptr @rt_alloc_words(i64 8)
  %t6511 = ptrtoint ptr %t6510 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1148" to i64), ptr %t6510
  %t6512 = or i64 %t6511, 4
  %t6513 = getelementptr i64, ptr %t6510, i64 1
  store i64 %t6509, ptr %t6513
  %t6514 = and i64 %self, -8
  %t6515 = inttoptr i64 %t6514 to ptr
  %t6516 = getelementptr i64, ptr %t6515, i64 2
  %t6517 = load i64, ptr %t6516
  %t6518 = getelementptr i64, ptr %t6510, i64 2
  store i64 %t6517, ptr %t6518
  %t6519 = getelementptr i64, ptr %t6510, i64 3
  store i64 %a0, ptr %t6519
  %t6520 = getelementptr i64, ptr %t6510, i64 4
  store i64 %a1, ptr %t6520
  %t6521 = and i64 %self, -8
  %t6522 = inttoptr i64 %t6521 to ptr
  %t6523 = getelementptr i64, ptr %t6522, i64 1
  %t6524 = load i64, ptr %t6523
  %t6525 = getelementptr i64, ptr %t6510, i64 5
  store i64 %t6524, ptr %t6525
  %t6526 = getelementptr i64, ptr %t6510, i64 6
  store i64 %t6508, ptr %t6526
  %t6527 = getelementptr i64, ptr %t6510, i64 7
  store i64 %t6512, ptr %t6527
  %t6528 = musttail call fastcc i64 @"scheme.base:code_1148"(i64 %t6512, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6528
}

define fastcc i64 @"scheme.base:code:bytevector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t6529 = icmp sge i64 %argc, 0
  br i1 %t6529, label %argok1487, label %arityerr1486
arityerr1486:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.425)
  unreachable
argok1487:
  %t6530 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t6530
  %t6531 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t6531
  %t6532 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t6532
  %t6533 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t6533
  %t6534 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t6534
  %t6535 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t6535
  %t6536 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t6536
  %t6537 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t6537
  %t6538 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t6539 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6539)
  %t6540 = and i64 %t6539, -8
  %t6541 = inttoptr i64 %t6540 to ptr
  %t6542 = load i64, ptr %t6541
  %t6543 = inttoptr i64 %t6542 to ptr
  %t6544 = call fastcc i64%t6543(i64 %t6539, i64 1, i64 %t6538, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6545 = call i64 @rt_make_bytevector(i64 %t6544, i64 0)
  %t6546 = call ptr @rt_alloc_words(i64 3)
  %t6547 = ptrtoint ptr %t6546 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1146" to i64), ptr %t6546
  %t6548 = or i64 %t6547, 4
  %t6549 = getelementptr i64, ptr %t6546, i64 1
  store i64 %t6545, ptr %t6549
  %t6550 = getelementptr i64, ptr %t6546, i64 2
  store i64 %t6548, ptr %t6550
  %t6551 = musttail call fastcc i64 @"scheme.base:code_1146"(i64 %t6548, i64 2, i64 %t6538, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6551
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6552 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6552)
  %t6553 = and i64 %t6552, -8
  %t6554 = inttoptr i64 %t6553 to ptr
  %t6555 = load i64, ptr %t6554
  %t6556 = inttoptr i64 %t6555 to ptr
  %t6557 = call fastcc i64%t6556(i64 %t6552, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6558 = call i64 @rt_make_bytevector(i64 %t6557, i64 0)
  %t6559 = call ptr @rt_alloc_words(i64 3)
  %t6560 = ptrtoint ptr %t6559 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1146" to i64), ptr %t6559
  %t6561 = or i64 %t6560, 4
  %t6562 = getelementptr i64, ptr %t6559, i64 1
  store i64 %t6558, ptr %t6562
  %t6563 = getelementptr i64, ptr %t6559, i64 2
  store i64 %t6561, ptr %t6563
  %t6564 = musttail call fastcc i64 @"scheme.base:code_1146"(i64 %t6561, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6564
}

define fastcc i64 @"scheme.base:code:bv-total"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6568 = icmp eq i64 %argc, 1
  br i1 %t6568, label %argok1489, label %arityerr1488
arityerr1488:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.427)
  unreachable
argok1489:
  %t6569 = call i64 @rt_null_p(i64 %a0)
  %t6570 = icmp ne i64 %t6569, 1
  br i1 %t6570, label %then1490, label %else1491
then1490:
  ret i64 0
else1491:
  %t6571 = call i64 @rt_car(i64 %a0)
  %t6572 = call i64 @rt_bytevector_length(i64 %t6571)
  %t6573 = call i64 @rt_cdr(i64 %a0)
  %t6574 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6574)
  %t6575 = and i64 %t6574, -8
  %t6576 = inttoptr i64 %t6575 to ptr
  %t6577 = load i64, ptr %t6576
  %t6578 = inttoptr i64 %t6577 to ptr
  %t6579 = call fastcc i64%t6578(i64 %t6574, i64 1, i64 %t6573, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6580 = or i64 %t6572, %t6579
  %t6581 = and i64 %t6580, 7
  %t6582 = icmp eq i64 %t6581, 0
  br i1 %t6582, label %fixfast1492, label %fixslow1493
fixfast1492:
  %t6583 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6572, i64 %t6579)
  %t6584 = extractvalue {i64, i1} %t6583, 0
  %t6585 = extractvalue {i64, i1} %t6583, 1
  br i1 %t6585, label %fixslow1493, label %fixmerge1494
fixslow1493:
  %t6586 = call i64 @rt_add(i64 %t6572, i64 %t6579)
  br label %fixmerge1494
fixmerge1494:
  %t6587 = phi i64 [ %t6584, %fixfast1492 ], [ %t6586, %fixslow1493 ]
  ret i64 %t6587
}

define fastcc i64 @"scheme.base:code:rationalize"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6592 = icmp eq i64 %argc, 2
  br i1 %t6592, label %argok1496, label %arityerr1495
arityerr1495:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.429)
  unreachable
argok1496:
  %t6593 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t6593)
  %t6594 = and i64 %t6593, -8
  %t6595 = inttoptr i64 %t6594 to ptr
  %t6596 = load i64, ptr %t6595
  %t6597 = inttoptr i64 %t6596 to ptr
  %t6598 = call fastcc i64%t6597(i64 %t6593, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6599 = or i64 %a0, %t6598
  %t6600 = and i64 %t6599, 7
  %t6601 = icmp eq i64 %t6600, 0
  br i1 %t6601, label %fixfast1497, label %fixslow1498
fixfast1497:
  %t6602 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t6598)
  %t6603 = extractvalue {i64, i1} %t6602, 0
  %t6604 = extractvalue {i64, i1} %t6602, 1
  br i1 %t6604, label %fixslow1498, label %fixmerge1499
fixslow1498:
  %t6605 = call i64 @rt_sub(i64 %a0, i64 %t6598)
  br label %fixmerge1499
fixmerge1499:
  %t6606 = phi i64 [ %t6603, %fixfast1497 ], [ %t6605, %fixslow1498 ]
  %t6607 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t6607)
  %t6608 = and i64 %t6607, -8
  %t6609 = inttoptr i64 %t6608 to ptr
  %t6610 = load i64, ptr %t6609
  %t6611 = inttoptr i64 %t6610 to ptr
  %t6612 = call fastcc i64%t6611(i64 %t6607, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6613 = or i64 %a0, %t6612
  %t6614 = and i64 %t6613, 7
  %t6615 = icmp eq i64 %t6614, 0
  br i1 %t6615, label %fixfast1500, label %fixslow1501
fixfast1500:
  %t6616 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 %t6612)
  %t6617 = extractvalue {i64, i1} %t6616, 0
  %t6618 = extractvalue {i64, i1} %t6616, 1
  br i1 %t6618, label %fixslow1501, label %fixmerge1502
fixslow1501:
  %t6619 = call i64 @rt_add(i64 %a0, i64 %t6612)
  br label %fixmerge1502
fixmerge1502:
  %t6620 = phi i64 [ %t6617, %fixfast1500 ], [ %t6619, %fixslow1501 ]
  %t6621 = call i64 @rt_exact_p(i64 %a0)
  %t6622 = icmp ne i64 %t6621, 1
  br i1 %t6622, label %then1503, label %else1504
then1503:
  %t6623 = call i64 @rt_exact_p(i64 %a1)
  br label %merge1505
else1504:
  br label %merge1505
merge1505:
  %t6624 = phi i64 [ %t6623, %then1503 ], [ 1, %else1504 ]
  %t6625 = icmp ne i64 %t6624, 1
  br i1 %t6625, label %then1506, label %else1507
then1506:
  %t6626 = load i64, ptr @"scheme.base:rat-exact"
  call void @rt_check_callable(i64 %t6626)
  %t6627 = and i64 %t6626, -8
  %t6628 = inttoptr i64 %t6627 to ptr
  %t6629 = load i64, ptr %t6628
  %t6630 = inttoptr i64 %t6629 to ptr
  %t6631 = musttail call fastcc i64 %t6630(i64 %t6626, i64 2, i64 %t6606, i64 %t6620, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6631
else1507:
  %t6632 = call i64 @rt_exact_to_inexact(i64 %t6606)
  %t6633 = call i64 @rt_exact_to_inexact(i64 %t6620)
  %t6634 = load i64, ptr @"scheme.base:rat-inexact"
  call void @rt_check_callable(i64 %t6634)
  %t6635 = and i64 %t6634, -8
  %t6636 = inttoptr i64 %t6635 to ptr
  %t6637 = load i64, ptr %t6636
  %t6638 = inttoptr i64 %t6637 to ptr
  %t6639 = musttail call fastcc i64 %t6638(i64 %t6634, i64 2, i64 %t6632, i64 %t6633, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6639
}

define fastcc i64 @"scheme.base:code:rat-exact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6643 = icmp eq i64 %argc, 2
  br i1 %t6643, label %argok1509, label %arityerr1508
arityerr1508:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.431)
  unreachable
argok1509:
  %t6644 = or i64 %a0, 0
  %t6645 = and i64 %t6644, 7
  %t6646 = icmp eq i64 %t6645, 0
  br i1 %t6646, label %fixfast1510, label %fixslow1511
fixfast1510:
  %t6647 = icmp slt i64 %a0, 0
  %t6648 = select i1 %t6647, i64 257, i64 1
  br label %fixmerge1512
fixslow1511:
  %t6649 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1512
fixmerge1512:
  %t6650 = phi i64 [ %t6648, %fixfast1510 ], [ %t6649, %fixslow1511 ]
  %t6651 = icmp ne i64 %t6650, 1
  br i1 %t6651, label %then1513, label %else1514
then1513:
  br label %merge1515
else1514:
  %t6652 = or i64 %a0, 0
  %t6653 = and i64 %t6652, 7
  %t6654 = icmp eq i64 %t6653, 0
  br i1 %t6654, label %fixfast1516, label %fixslow1517
fixfast1516:
  %t6655 = icmp eq i64 %a0, 0
  %t6656 = select i1 %t6655, i64 257, i64 1
  br label %fixmerge1518
fixslow1517:
  %t6657 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge1518
fixmerge1518:
  %t6658 = phi i64 [ %t6656, %fixfast1516 ], [ %t6657, %fixslow1517 ]
  br label %merge1515
merge1515:
  %t6659 = phi i64 [ 257, %then1513 ], [ %t6658, %fixmerge1518 ]
  %t6660 = icmp ne i64 %t6659, 1
  br i1 %t6660, label %then1519, label %else1520
then1519:
  %t6661 = or i64 0, %a1
  %t6662 = and i64 %t6661, 7
  %t6663 = icmp eq i64 %t6662, 0
  br i1 %t6663, label %fixfast1522, label %fixslow1523
fixfast1522:
  %t6664 = icmp slt i64 0, %a1
  %t6665 = select i1 %t6664, i64 257, i64 1
  br label %fixmerge1524
fixslow1523:
  %t6666 = call i64 @rt_lt(i64 0, i64 %a1)
  br label %fixmerge1524
fixmerge1524:
  %t6667 = phi i64 [ %t6665, %fixfast1522 ], [ %t6666, %fixslow1523 ]
  %t6668 = icmp ne i64 %t6667, 1
  br i1 %t6668, label %then1525, label %else1526
then1525:
  br label %merge1527
else1526:
  %t6669 = or i64 0, %a1
  %t6670 = and i64 %t6669, 7
  %t6671 = icmp eq i64 %t6670, 0
  br i1 %t6671, label %fixfast1528, label %fixslow1529
fixfast1528:
  %t6672 = icmp eq i64 0, %a1
  %t6673 = select i1 %t6672, i64 257, i64 1
  br label %fixmerge1530
fixslow1529:
  %t6674 = call i64 @rt_num_eq(i64 0, i64 %a1)
  br label %fixmerge1530
fixmerge1530:
  %t6675 = phi i64 [ %t6673, %fixfast1528 ], [ %t6674, %fixslow1529 ]
  br label %merge1527
merge1527:
  %t6676 = phi i64 [ 257, %then1525 ], [ %t6675, %fixmerge1530 ]
  br label %merge1521
else1520:
  br label %merge1521
merge1521:
  %t6677 = phi i64 [ %t6676, %merge1527 ], [ 1, %else1520 ]
  %t6678 = icmp ne i64 %t6677, 1
  br i1 %t6678, label %then1531, label %else1532
then1531:
  ret i64 0
else1532:
  %t6679 = or i64 0, %a0
  %t6680 = and i64 %t6679, 7
  %t6681 = icmp eq i64 %t6680, 0
  br i1 %t6681, label %fixfast1533, label %fixslow1534
fixfast1533:
  %t6682 = icmp slt i64 0, %a0
  %t6683 = select i1 %t6682, i64 257, i64 1
  br label %fixmerge1535
fixslow1534:
  %t6684 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge1535
fixmerge1535:
  %t6685 = phi i64 [ %t6683, %fixfast1533 ], [ %t6684, %fixslow1534 ]
  %t6686 = icmp ne i64 %t6685, 1
  br i1 %t6686, label %then1536, label %else1537
then1536:
  %t6687 = load i64, ptr @"scheme.base:rat-ceil"
  call void @rt_check_callable(i64 %t6687)
  %t6688 = and i64 %t6687, -8
  %t6689 = inttoptr i64 %t6688 to ptr
  %t6690 = load i64, ptr %t6689
  %t6691 = inttoptr i64 %t6690 to ptr
  %t6692 = call fastcc i64%t6691(i64 %t6687, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6693 = or i64 %t6692, %a1
  %t6694 = and i64 %t6693, 7
  %t6695 = icmp eq i64 %t6694, 0
  br i1 %t6695, label %fixfast1538, label %fixslow1539
fixfast1538:
  %t6696 = icmp slt i64 %t6692, %a1
  %t6697 = select i1 %t6696, i64 257, i64 1
  br label %fixmerge1540
fixslow1539:
  %t6698 = call i64 @rt_lt(i64 %t6692, i64 %a1)
  br label %fixmerge1540
fixmerge1540:
  %t6699 = phi i64 [ %t6697, %fixfast1538 ], [ %t6698, %fixslow1539 ]
  %t6700 = icmp ne i64 %t6699, 1
  br i1 %t6700, label %then1541, label %else1542
then1541:
  br label %merge1543
else1542:
  %t6701 = or i64 %t6692, %a1
  %t6702 = and i64 %t6701, 7
  %t6703 = icmp eq i64 %t6702, 0
  br i1 %t6703, label %fixfast1544, label %fixslow1545
fixfast1544:
  %t6704 = icmp eq i64 %t6692, %a1
  %t6705 = select i1 %t6704, i64 257, i64 1
  br label %fixmerge1546
fixslow1545:
  %t6706 = call i64 @rt_num_eq(i64 %t6692, i64 %a1)
  br label %fixmerge1546
fixmerge1546:
  %t6707 = phi i64 [ %t6705, %fixfast1544 ], [ %t6706, %fixslow1545 ]
  br label %merge1543
merge1543:
  %t6708 = phi i64 [ 257, %then1541 ], [ %t6707, %fixmerge1546 ]
  %t6709 = icmp ne i64 %t6708, 1
  br i1 %t6709, label %then1547, label %else1548
then1547:
  %t6710 = load i64, ptr @"scheme.base:rat-ceil"
  call void @rt_check_callable(i64 %t6710)
  %t6711 = and i64 %t6710, -8
  %t6712 = inttoptr i64 %t6711 to ptr
  %t6713 = load i64, ptr %t6712
  %t6714 = inttoptr i64 %t6713 to ptr
  %t6715 = musttail call fastcc i64 %t6714(i64 %t6710, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6715
else1548:
  %t6716 = call i64 @rt_make_string(ptr @.str.lit.432, i64 69)
  %t6717 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t6717)
  %t6718 = and i64 %t6717, -8
  %t6719 = inttoptr i64 %t6718 to ptr
  %t6720 = load i64, ptr %t6719
  %t6721 = inttoptr i64 %t6720 to ptr
  %t6722 = musttail call fastcc i64 %t6721(i64 %t6717, i64 3, i64 %t6716, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6722
else1537:
  %t6723 = load i64, ptr @"scheme.base:rat-floor"
  call void @rt_check_callable(i64 %t6723)
  %t6724 = and i64 %t6723, -8
  %t6725 = inttoptr i64 %t6724 to ptr
  %t6726 = load i64, ptr %t6725
  %t6727 = inttoptr i64 %t6726 to ptr
  %t6728 = call fastcc i64%t6727(i64 %t6723, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6729 = or i64 %a0, %t6728
  %t6730 = and i64 %t6729, 7
  %t6731 = icmp eq i64 %t6730, 0
  br i1 %t6731, label %fixfast1549, label %fixslow1550
fixfast1549:
  %t6732 = icmp slt i64 %a0, %t6728
  %t6733 = select i1 %t6732, i64 257, i64 1
  br label %fixmerge1551
fixslow1550:
  %t6734 = call i64 @rt_lt(i64 %a0, i64 %t6728)
  br label %fixmerge1551
fixmerge1551:
  %t6735 = phi i64 [ %t6733, %fixfast1549 ], [ %t6734, %fixslow1550 ]
  %t6736 = icmp ne i64 %t6735, 1
  br i1 %t6736, label %then1552, label %else1553
then1552:
  br label %merge1554
else1553:
  %t6737 = or i64 %a0, %t6728
  %t6738 = and i64 %t6737, 7
  %t6739 = icmp eq i64 %t6738, 0
  br i1 %t6739, label %fixfast1555, label %fixslow1556
fixfast1555:
  %t6740 = icmp eq i64 %a0, %t6728
  %t6741 = select i1 %t6740, i64 257, i64 1
  br label %fixmerge1557
fixslow1556:
  %t6742 = call i64 @rt_num_eq(i64 %a0, i64 %t6728)
  br label %fixmerge1557
fixmerge1557:
  %t6743 = phi i64 [ %t6741, %fixfast1555 ], [ %t6742, %fixslow1556 ]
  br label %merge1554
merge1554:
  %t6744 = phi i64 [ 257, %then1552 ], [ %t6743, %fixmerge1557 ]
  %t6745 = icmp ne i64 %t6744, 1
  br i1 %t6745, label %then1558, label %else1559
then1558:
  %t6746 = load i64, ptr @"scheme.base:rat-floor"
  call void @rt_check_callable(i64 %t6746)
  %t6747 = and i64 %t6746, -8
  %t6748 = inttoptr i64 %t6747 to ptr
  %t6749 = load i64, ptr %t6748
  %t6750 = inttoptr i64 %t6749 to ptr
  %t6751 = musttail call fastcc i64 %t6750(i64 %t6746, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6751
else1559:
  %t6752 = call i64 @rt_make_string(ptr @.str.lit.433, i64 69)
  %t6753 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t6753)
  %t6754 = and i64 %t6753, -8
  %t6755 = inttoptr i64 %t6754 to ptr
  %t6756 = load i64, ptr %t6755
  %t6757 = inttoptr i64 %t6756 to ptr
  %t6758 = musttail call fastcc i64 %t6757(i64 %t6753, i64 3, i64 %t6752, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6758
}

define fastcc i64 @"scheme.base:code:rat-ceil"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6762 = icmp eq i64 %argc, 1
  br i1 %t6762, label %argok1561, label %arityerr1560
arityerr1560:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.435)
  unreachable
argok1561:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:rat-floor"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6766 = icmp eq i64 %argc, 1
  br i1 %t6766, label %argok1563, label %arityerr1562
arityerr1562:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.437)
  unreachable
argok1563:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_1186"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6770 = icmp eq i64 %argc, 1
  br i1 %t6770, label %argok1565, label %arityerr1564
arityerr1564:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.439)
  unreachable
argok1565:
  %t6771 = load i64, ptr @"scheme.base:rat-max-denom"
  %t6772 = or i64 %t6771, %a0
  %t6773 = and i64 %t6772, 7
  %t6774 = icmp eq i64 %t6773, 0
  br i1 %t6774, label %fixfast1566, label %fixslow1567
fixfast1566:
  %t6775 = icmp slt i64 %t6771, %a0
  %t6776 = select i1 %t6775, i64 257, i64 1
  br label %fixmerge1568
fixslow1567:
  %t6777 = call i64 @rt_lt(i64 %t6771, i64 %a0)
  br label %fixmerge1568
fixmerge1568:
  %t6778 = phi i64 [ %t6776, %fixfast1566 ], [ %t6777, %fixslow1567 ]
  %t6779 = icmp ne i64 %t6778, 1
  br i1 %t6779, label %then1569, label %else1570
then1569:
  %t6780 = call i64 @rt_make_string(ptr @.str.lit.440, i64 59)
  %t6781 = and i64 %self, -8
  %t6782 = inttoptr i64 %t6781 to ptr
  %t6783 = getelementptr i64, ptr %t6782, i64 1
  %t6784 = load i64, ptr %t6783
  %t6785 = and i64 %self, -8
  %t6786 = inttoptr i64 %t6785 to ptr
  %t6787 = getelementptr i64, ptr %t6786, i64 2
  %t6788 = load i64, ptr %t6787
  %t6789 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t6789)
  %t6790 = and i64 %t6789, -8
  %t6791 = inttoptr i64 %t6790 to ptr
  %t6792 = load i64, ptr %t6791
  %t6793 = inttoptr i64 %t6792 to ptr
  %t6794 = musttail call fastcc i64 %t6793(i64 %t6789, i64 3, i64 %t6780, i64 %t6784, i64 %t6788, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6794
else1570:
  %t6795 = and i64 %self, -8
  %t6796 = inttoptr i64 %t6795 to ptr
  %t6797 = getelementptr i64, ptr %t6796, i64 1
  %t6798 = load i64, ptr %t6797
  %t6799 = or i64 %t6798, %a0
  %t6800 = and i64 %t6799, 7
  %t6801 = icmp eq i64 %t6800, 0
  br i1 %t6801, label %fixfast1571, label %fixslow1572
fixfast1571:
  %t6802 = ashr i64 %t6798, 3
  %t6803 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t6802, i64 %a0)
  %t6804 = extractvalue {i64, i1} %t6803, 0
  %t6805 = extractvalue {i64, i1} %t6803, 1
  br i1 %t6805, label %fixslow1572, label %fixmerge1573
fixslow1572:
  %t6806 = call i64 @rt_mul(i64 %t6798, i64 %a0)
  br label %fixmerge1573
fixmerge1573:
  %t6807 = phi i64 [ %t6804, %fixfast1571 ], [ %t6806, %fixslow1572 ]
  %t6808 = and i64 %self, -8
  %t6809 = inttoptr i64 %t6808 to ptr
  %t6810 = getelementptr i64, ptr %t6809, i64 2
  %t6811 = load i64, ptr %t6810
  %t6812 = or i64 %t6811, %a0
  %t6813 = and i64 %t6812, 7
  %t6814 = icmp eq i64 %t6813, 0
  br i1 %t6814, label %fixfast1574, label %fixslow1575
fixfast1574:
  %t6815 = ashr i64 %t6811, 3
  %t6816 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t6815, i64 %a0)
  %t6817 = extractvalue {i64, i1} %t6816, 0
  %t6818 = extractvalue {i64, i1} %t6816, 1
  br i1 %t6818, label %fixslow1575, label %fixmerge1576
fixslow1575:
  %t6819 = call i64 @rt_mul(i64 %t6811, i64 %a0)
  br label %fixmerge1576
fixmerge1576:
  %t6820 = phi i64 [ %t6817, %fixfast1574 ], [ %t6819, %fixslow1575 ]
  %t6821 = load i64, ptr @"scheme.base:rat-num-in"
  call void @rt_check_callable(i64 %t6821)
  %t6822 = and i64 %t6821, -8
  %t6823 = inttoptr i64 %t6822 to ptr
  %t6824 = load i64, ptr %t6823
  %t6825 = inttoptr i64 %t6824 to ptr
  %t6826 = call fastcc i64%t6825(i64 %t6821, i64 2, i64 %t6807, i64 %t6820, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6827 = icmp ne i64 %t6826, 1
  br i1 %t6827, label %then1577, label %else1578
then1577:
  %t6828 = call i64 @rt_exact_to_inexact(i64 %t6826)
  %t6829 = call i64 @rt_exact_to_inexact(i64 %a0)
  %t6830 = call i64 @rt_div(i64 %t6828, i64 %t6829)
  ret i64 %t6830
else1578:
  %t6831 = or i64 %a0, 8
  %t6832 = and i64 %t6831, 7
  %t6833 = icmp eq i64 %t6832, 0
  br i1 %t6833, label %fixfast1579, label %fixslow1580
fixfast1579:
  %t6834 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6835 = extractvalue {i64, i1} %t6834, 0
  %t6836 = extractvalue {i64, i1} %t6834, 1
  br i1 %t6836, label %fixslow1580, label %fixmerge1581
fixslow1580:
  %t6837 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1581
fixmerge1581:
  %t6838 = phi i64 [ %t6835, %fixfast1579 ], [ %t6837, %fixslow1580 ]
  %t6839 = musttail call fastcc i64 @"scheme.base:code_1186"(i64 %self, i64 1, i64 %t6838, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6839
}

define fastcc i64 @"scheme.base:code:rat-inexact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6840 = icmp eq i64 %argc, 2
  br i1 %t6840, label %argok1583, label %arityerr1582
arityerr1582:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.442)
  unreachable
argok1583:
  %t6841 = ptrtoint ptr @.flo.443 to i64
  %t6842 = or i64 %t6841, 7
  %t6843 = or i64 %a0, %t6842
  %t6844 = and i64 %t6843, 7
  %t6845 = icmp eq i64 %t6844, 0
  br i1 %t6845, label %fixfast1584, label %fixslow1585
fixfast1584:
  %t6846 = icmp slt i64 %a0, %t6842
  %t6847 = select i1 %t6846, i64 257, i64 1
  br label %fixmerge1586
fixslow1585:
  %t6848 = call i64 @rt_lt(i64 %a0, i64 %t6842)
  br label %fixmerge1586
fixmerge1586:
  %t6849 = phi i64 [ %t6847, %fixfast1584 ], [ %t6848, %fixslow1585 ]
  %t6850 = icmp ne i64 %t6849, 1
  br i1 %t6850, label %then1587, label %else1588
then1587:
  br label %merge1589
else1588:
  %t6851 = or i64 %a0, %t6842
  %t6852 = and i64 %t6851, 7
  %t6853 = icmp eq i64 %t6852, 0
  br i1 %t6853, label %fixfast1590, label %fixslow1591
fixfast1590:
  %t6854 = icmp eq i64 %a0, %t6842
  %t6855 = select i1 %t6854, i64 257, i64 1
  br label %fixmerge1592
fixslow1591:
  %t6856 = call i64 @rt_num_eq(i64 %a0, i64 %t6842)
  br label %fixmerge1592
fixmerge1592:
  %t6857 = phi i64 [ %t6855, %fixfast1590 ], [ %t6856, %fixslow1591 ]
  br label %merge1589
merge1589:
  %t6858 = phi i64 [ 257, %then1587 ], [ %t6857, %fixmerge1592 ]
  %t6859 = icmp ne i64 %t6858, 1
  br i1 %t6859, label %then1593, label %else1594
then1593:
  %t6860 = ptrtoint ptr @.flo.443 to i64
  %t6861 = or i64 %t6860, 7
  %t6862 = or i64 %t6861, %a1
  %t6863 = and i64 %t6862, 7
  %t6864 = icmp eq i64 %t6863, 0
  br i1 %t6864, label %fixfast1596, label %fixslow1597
fixfast1596:
  %t6865 = icmp slt i64 %t6861, %a1
  %t6866 = select i1 %t6865, i64 257, i64 1
  br label %fixmerge1598
fixslow1597:
  %t6867 = call i64 @rt_lt(i64 %t6861, i64 %a1)
  br label %fixmerge1598
fixmerge1598:
  %t6868 = phi i64 [ %t6866, %fixfast1596 ], [ %t6867, %fixslow1597 ]
  %t6869 = icmp ne i64 %t6868, 1
  br i1 %t6869, label %then1599, label %else1600
then1599:
  br label %merge1601
else1600:
  %t6870 = or i64 %t6861, %a1
  %t6871 = and i64 %t6870, 7
  %t6872 = icmp eq i64 %t6871, 0
  br i1 %t6872, label %fixfast1602, label %fixslow1603
fixfast1602:
  %t6873 = icmp eq i64 %t6861, %a1
  %t6874 = select i1 %t6873, i64 257, i64 1
  br label %fixmerge1604
fixslow1603:
  %t6875 = call i64 @rt_num_eq(i64 %t6861, i64 %a1)
  br label %fixmerge1604
fixmerge1604:
  %t6876 = phi i64 [ %t6874, %fixfast1602 ], [ %t6875, %fixslow1603 ]
  br label %merge1601
merge1601:
  %t6877 = phi i64 [ 257, %then1599 ], [ %t6876, %fixmerge1604 ]
  br label %merge1595
else1594:
  br label %merge1595
merge1595:
  %t6878 = phi i64 [ %t6877, %merge1601 ], [ 1, %else1594 ]
  %t6879 = icmp ne i64 %t6878, 1
  br i1 %t6879, label %then1605, label %else1606
then1605:
  %t6880 = ptrtoint ptr @.flo.443 to i64
  %t6881 = or i64 %t6880, 7
  ret i64 %t6881
else1606:
  %t6882 = call ptr @rt_alloc_words(i64 4)
  %t6883 = ptrtoint ptr %t6882 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1186" to i64), ptr %t6882
  %t6884 = or i64 %t6883, 4
  %t6885 = getelementptr i64, ptr %t6882, i64 1
  store i64 %a0, ptr %t6885
  %t6886 = getelementptr i64, ptr %t6882, i64 2
  store i64 %a1, ptr %t6886
  %t6887 = getelementptr i64, ptr %t6882, i64 3
  store i64 %t6884, ptr %t6887
  %t6888 = musttail call fastcc i64 @"scheme.base:code_1186"(i64 %t6884, i64 1, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6888
}

define fastcc i64 @"scheme.base:code:rat-num-in"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6892 = icmp eq i64 %argc, 2
  br i1 %t6892, label %argok1608, label %arityerr1607
arityerr1607:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.445)
  unreachable
argok1608:
  %t6893 = load i64, ptr @"scheme.base:rat-ceil-flo"
  call void @rt_check_callable(i64 %t6893)
  %t6894 = and i64 %t6893, -8
  %t6895 = inttoptr i64 %t6894 to ptr
  %t6896 = load i64, ptr %t6895
  %t6897 = inttoptr i64 %t6896 to ptr
  %t6898 = call fastcc i64%t6897(i64 %t6893, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6899 = call i64 @rt_exact_to_inexact(i64 %t6898)
  %t6900 = or i64 %t6899, %a1
  %t6901 = and i64 %t6900, 7
  %t6902 = icmp eq i64 %t6901, 0
  br i1 %t6902, label %fixfast1609, label %fixslow1610
fixfast1609:
  %t6903 = icmp slt i64 %t6899, %a1
  %t6904 = select i1 %t6903, i64 257, i64 1
  br label %fixmerge1611
fixslow1610:
  %t6905 = call i64 @rt_lt(i64 %t6899, i64 %a1)
  br label %fixmerge1611
fixmerge1611:
  %t6906 = phi i64 [ %t6904, %fixfast1609 ], [ %t6905, %fixslow1610 ]
  %t6907 = icmp ne i64 %t6906, 1
  br i1 %t6907, label %then1612, label %else1613
then1612:
  br label %merge1614
else1613:
  %t6908 = or i64 %t6899, %a1
  %t6909 = and i64 %t6908, 7
  %t6910 = icmp eq i64 %t6909, 0
  br i1 %t6910, label %fixfast1615, label %fixslow1616
fixfast1615:
  %t6911 = icmp eq i64 %t6899, %a1
  %t6912 = select i1 %t6911, i64 257, i64 1
  br label %fixmerge1617
fixslow1616:
  %t6913 = call i64 @rt_num_eq(i64 %t6899, i64 %a1)
  br label %fixmerge1617
fixmerge1617:
  %t6914 = phi i64 [ %t6912, %fixfast1615 ], [ %t6913, %fixslow1616 ]
  br label %merge1614
merge1614:
  %t6915 = phi i64 [ 257, %then1612 ], [ %t6914, %fixmerge1617 ]
  %t6916 = icmp ne i64 %t6915, 1
  br i1 %t6916, label %then1618, label %else1619
then1618:
  ret i64 %t6898
else1619:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:rat-ceil-flo"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6920 = icmp eq i64 %argc, 1
  br i1 %t6920, label %argok1621, label %arityerr1620
arityerr1620:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.447)
  unreachable
argok1621:
  %t6921 = load i64, ptr @"scheme.base:floor"
  call void @rt_check_callable(i64 %t6921)
  %t6922 = and i64 %t6921, -8
  %t6923 = inttoptr i64 %t6922 to ptr
  %t6924 = load i64, ptr %t6923
  %t6925 = inttoptr i64 %t6924 to ptr
  %t6926 = call fastcc i64%t6925(i64 %t6921, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6927 = call i64 @rt_inexact_to_exact(i64 %t6926)
  %t6928 = call i64 @rt_exact_to_inexact(i64 %t6927)
  %t6929 = or i64 %t6928, %a0
  %t6930 = and i64 %t6929, 7
  %t6931 = icmp eq i64 %t6930, 0
  br i1 %t6931, label %fixfast1622, label %fixslow1623
fixfast1622:
  %t6932 = icmp slt i64 %t6928, %a0
  %t6933 = select i1 %t6932, i64 257, i64 1
  br label %fixmerge1624
fixslow1623:
  %t6934 = call i64 @rt_lt(i64 %t6928, i64 %a0)
  br label %fixmerge1624
fixmerge1624:
  %t6935 = phi i64 [ %t6933, %fixfast1622 ], [ %t6934, %fixslow1623 ]
  %t6936 = icmp ne i64 %t6935, 1
  br i1 %t6936, label %then1625, label %else1626
then1625:
  %t6937 = or i64 %t6927, 8
  %t6938 = and i64 %t6937, 7
  %t6939 = icmp eq i64 %t6938, 0
  br i1 %t6939, label %fixfast1627, label %fixslow1628
fixfast1627:
  %t6940 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6927, i64 8)
  %t6941 = extractvalue {i64, i1} %t6940, 0
  %t6942 = extractvalue {i64, i1} %t6940, 1
  br i1 %t6942, label %fixslow1628, label %fixmerge1629
fixslow1628:
  %t6943 = call i64 @rt_add(i64 %t6927, i64 8)
  br label %fixmerge1629
fixmerge1629:
  %t6944 = phi i64 [ %t6941, %fixfast1627 ], [ %t6943, %fixslow1628 ]
  ret i64 %t6944
else1626:
  ret i64 %t6927
}

define fastcc i64 @"scheme.base:code:values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t6948 = icmp sge i64 %argc, 0
  br i1 %t6948, label %argok1631, label %arityerr1630
arityerr1630:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.449)
  unreachable
argok1631:
  %t6949 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t6949
  %t6950 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t6950
  %t6951 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t6951
  %t6952 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t6952
  %t6953 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t6953
  %t6954 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t6954
  %t6955 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t6955
  %t6956 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t6956
  %t6957 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t6958 = call i64 @rt_pair_p(i64 %t6957)
  %t6959 = icmp ne i64 %t6958, 1
  br i1 %t6959, label %then1632, label %else1633
then1632:
  %t6960 = call i64 @rt_cdr(i64 %t6957)
  %t6961 = call i64 @rt_null_p(i64 %t6960)
  br label %merge1634
else1633:
  br label %merge1634
merge1634:
  %t6962 = phi i64 [ %t6961, %then1632 ], [ 1, %else1633 ]
  %t6963 = icmp ne i64 %t6962, 1
  br i1 %t6963, label %then1635, label %else1636
then1635:
  %t6964 = call i64 @rt_car(i64 %t6957)
  ret i64 %t6964
else1636:
  %t6965 = call i64 @rt_list_to_mv(i64 %t6957)
  ret i64 %t6965
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvalues"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6966 = call i64 @rt_pair_p(i64 2)
  %t6967 = icmp ne i64 %t6966, 1
  br i1 %t6967, label %then1637, label %else1638
then1637:
  %t6968 = call i64 @rt_cdr(i64 2)
  %t6969 = call i64 @rt_null_p(i64 %t6968)
  br label %merge1639
else1638:
  br label %merge1639
merge1639:
  %t6970 = phi i64 [ %t6969, %then1637 ], [ 1, %else1638 ]
  %t6971 = icmp ne i64 %t6970, 1
  br i1 %t6971, label %then1640, label %else1641
then1640:
  %t6972 = call i64 @rt_car(i64 2)
  ret i64 %t6972
else1641:
  %t6973 = call i64 @rt_list_to_mv(i64 2)
  ret i64 %t6973
}

define fastcc i64 @"scheme.base:code:call-with-values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6977 = icmp eq i64 %argc, 2
  br i1 %t6977, label %argok1643, label %arityerr1642
arityerr1642:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.451)
  unreachable
argok1643:
  call void @rt_check_callable(i64 %a0)
  %t6978 = and i64 %a0, -8
  %t6979 = inttoptr i64 %t6978 to ptr
  %t6980 = load i64, ptr %t6979
  %t6981 = inttoptr i64 %t6980 to ptr
  %t6982 = call fastcc i64%t6981(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6983 = call i64 @rt_mv_p(i64 %t6982)
  %t6984 = icmp ne i64 %t6983, 1
  br i1 %t6984, label %then1644, label %else1645
then1644:
  %t6985 = call i64 @rt_mv_to_list(i64 %t6982)
  call void @rt_check_callable(i64 %a1)
  %t6986 = and i64 %a1, -8
  %t6987 = inttoptr i64 %t6986 to ptr
  %t6988 = load i64, ptr %t6987
  %t6989 = inttoptr i64 %t6988 to ptr
  %t6990 = call i64 @rt_list_length(i64 %t6985)
  %t6991 = add i64 0, %t6990
  %t6992 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t6985, i64 8)
  %t7004 = getelementptr i64, ptr %t6992, i64 0
  %t6996 = load i64, ptr %t7004
  %t7005 = getelementptr i64, ptr %t6992, i64 1
  %t6997 = load i64, ptr %t7005
  %t7006 = getelementptr i64, ptr %t6992, i64 2
  %t6998 = load i64, ptr %t7006
  %t7007 = getelementptr i64, ptr %t6992, i64 3
  %t6999 = load i64, ptr %t7007
  %t7008 = getelementptr i64, ptr %t6992, i64 4
  %t7000 = load i64, ptr %t7008
  %t7009 = getelementptr i64, ptr %t6992, i64 5
  %t7001 = load i64, ptr %t7009
  %t7010 = getelementptr i64, ptr %t6992, i64 6
  %t7002 = load i64, ptr %t7010
  %t7011 = getelementptr i64, ptr %t6992, i64 7
  %t7003 = load i64, ptr %t7011
  %t6993 = icmp sgt i64 %t6991, 8
  %t6994 = getelementptr i64, ptr %t6992, i64 8
  %t6995 = select i1 %t6993, ptr %t6994, ptr null
  %t7012 = musttail call fastcc i64 %t6989(i64 %a1, i64 %t6991, i64 %t6996, i64 %t6997, i64 %t6998, i64 %t6999, i64 %t7000, i64 %t7001, i64 %t7002, i64 %t7003, ptr %t6995)
  ret i64 %t7012
else1645:
  call void @rt_check_callable(i64 %a1)
  %t7013 = and i64 %a1, -8
  %t7014 = inttoptr i64 %t7013 to ptr
  %t7015 = load i64, ptr %t7014
  %t7016 = inttoptr i64 %t7015 to ptr
  %t7017 = musttail call fastcc i64 %t7016(i64 %a1, i64 1, i64 %t6982, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7017
}

define fastcc i64 @"scheme.base:code_1259"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7021 = icmp eq i64 %argc, 3
  br i1 %t7021, label %argok1647, label %arityerr1646
arityerr1646:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.453)
  unreachable
argok1647:
  %t7022 = and i64 %self, -8
  %t7023 = inttoptr i64 %t7022 to ptr
  %t7024 = getelementptr i64, ptr %t7023, i64 1
  %t7025 = load i64, ptr %t7024
  %t7026 = or i64 %t7025, %a0
  %t7027 = and i64 %t7026, 7
  %t7028 = icmp eq i64 %t7027, 0
  br i1 %t7028, label %fixfast1648, label %fixslow1649
fixfast1648:
  %t7029 = icmp slt i64 %t7025, %a0
  %t7030 = select i1 %t7029, i64 257, i64 1
  br label %fixmerge1650
fixslow1649:
  %t7031 = call i64 @rt_lt(i64 %t7025, i64 %a0)
  br label %fixmerge1650
fixmerge1650:
  %t7032 = phi i64 [ %t7030, %fixfast1648 ], [ %t7031, %fixslow1649 ]
  %t7033 = icmp ne i64 %t7032, 1
  br i1 %t7033, label %then1651, label %else1652
then1651:
  br label %merge1653
else1652:
  %t7034 = or i64 %a0, %t7025
  %t7035 = and i64 %t7034, 7
  %t7036 = icmp eq i64 %t7035, 0
  br i1 %t7036, label %fixfast1654, label %fixslow1655
fixfast1654:
  %t7037 = icmp eq i64 %a0, %t7025
  %t7038 = select i1 %t7037, i64 257, i64 1
  br label %fixmerge1656
fixslow1655:
  %t7039 = call i64 @rt_num_eq(i64 %a0, i64 %t7025)
  br label %fixmerge1656
fixmerge1656:
  %t7040 = phi i64 [ %t7038, %fixfast1654 ], [ %t7039, %fixslow1655 ]
  br label %merge1653
merge1653:
  %t7041 = phi i64 [ 257, %then1651 ], [ %t7040, %fixmerge1656 ]
  %t7042 = icmp ne i64 %t7041, 1
  br i1 %t7042, label %then1657, label %else1658
then1657:
  %t7043 = and i64 %self, -8
  %t7044 = inttoptr i64 %t7043 to ptr
  %t7045 = getelementptr i64, ptr %t7044, i64 2
  %t7046 = load i64, ptr %t7045
  %t7047 = call i64 @rt_make_string(ptr @.str.lit.454, i64 1)
  %t7048 = call i64 @rt_string_append(i64 %t7046, i64 %t7047)
  %t7049 = load i64, ptr @"scheme.base:number->string"
  call void @rt_check_callable(i64 %t7049)
  %t7050 = and i64 %t7049, -8
  %t7051 = inttoptr i64 %t7050 to ptr
  %t7052 = load i64, ptr %t7051
  %t7053 = inttoptr i64 %t7052 to ptr
  %t7054 = call fastcc i64%t7053(i64 %t7049, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7055 = call i64 @rt_string_append(i64 %t7048, i64 %t7054)
  %t7056 = call i64 @rt_make_string(ptr @.str.lit.455, i64 1)
  %t7057 = call i64 @rt_string_append(i64 %t7055, i64 %t7056)
  %t7058 = and i64 %self, -8
  %t7059 = inttoptr i64 %t7058 to ptr
  %t7060 = getelementptr i64, ptr %t7059, i64 1
  %t7061 = load i64, ptr %t7060
  %t7062 = or i64 %t7061, %a2
  %t7063 = and i64 %t7062, 7
  %t7064 = icmp eq i64 %t7063, 0
  br i1 %t7064, label %fixfast1659, label %fixslow1660
fixfast1659:
  %t7065 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t7061, i64 %a2)
  %t7066 = extractvalue {i64, i1} %t7065, 0
  %t7067 = extractvalue {i64, i1} %t7065, 1
  br i1 %t7067, label %fixslow1660, label %fixmerge1661
fixslow1660:
  %t7068 = call i64 @rt_sub(i64 %t7061, i64 %a2)
  br label %fixmerge1661
fixmerge1661:
  %t7069 = phi i64 [ %t7066, %fixfast1659 ], [ %t7068, %fixslow1660 ]
  %t7070 = or i64 %t7069, 8
  %t7071 = and i64 %t7070, 7
  %t7072 = icmp eq i64 %t7071, 0
  br i1 %t7072, label %fixfast1662, label %fixslow1663
fixfast1662:
  %t7073 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7069, i64 8)
  %t7074 = extractvalue {i64, i1} %t7073, 0
  %t7075 = extractvalue {i64, i1} %t7073, 1
  br i1 %t7075, label %fixslow1663, label %fixmerge1664
fixslow1663:
  %t7076 = call i64 @rt_add(i64 %t7069, i64 8)
  br label %fixmerge1664
fixmerge1664:
  %t7077 = phi i64 [ %t7074, %fixfast1662 ], [ %t7076, %fixslow1663 ]
  %t7078 = load i64, ptr @"scheme.base:number->string"
  call void @rt_check_callable(i64 %t7078)
  %t7079 = and i64 %t7078, -8
  %t7080 = inttoptr i64 %t7079 to ptr
  %t7081 = load i64, ptr %t7080
  %t7082 = inttoptr i64 %t7081 to ptr
  %t7083 = call fastcc i64%t7082(i64 %t7078, i64 1, i64 %t7077, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7084 = call i64 @rt_string_append(i64 %t7057, i64 %t7083)
  %t7085 = call i64 @rt_make_string(ptr @.str.lit.456, i64 8)
  %t7086 = call i64 @rt_string_append(i64 %t7084, i64 %t7085)
  ret i64 %t7086
else1658:
  %t7087 = and i64 %self, -8
  %t7088 = inttoptr i64 %t7087 to ptr
  %t7089 = getelementptr i64, ptr %t7088, i64 3
  %t7090 = load i64, ptr %t7089
  %t7091 = call i64 @rt_string_ref(i64 %t7090, i64 %a0)
  %t7092 = load i64, ptr @"scheme.base:char=?"
  call void @rt_check_callable(i64 %t7092)
  %t7093 = and i64 %t7092, -8
  %t7094 = inttoptr i64 %t7093 to ptr
  %t7095 = load i64, ptr %t7094
  %t7096 = inttoptr i64 %t7095 to ptr
  %t7097 = call fastcc i64%t7096(i64 %t7092, i64 2, i64 %t7091, i64 2569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7098 = icmp ne i64 %t7097, 1
  br i1 %t7098, label %then1665, label %else1666
then1665:
  %t7099 = or i64 %a0, 8
  %t7100 = and i64 %t7099, 7
  %t7101 = icmp eq i64 %t7100, 0
  br i1 %t7101, label %fixfast1667, label %fixslow1668
fixfast1667:
  %t7102 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7103 = extractvalue {i64, i1} %t7102, 0
  %t7104 = extractvalue {i64, i1} %t7102, 1
  br i1 %t7104, label %fixslow1668, label %fixmerge1669
fixslow1668:
  %t7105 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1669
fixmerge1669:
  %t7106 = phi i64 [ %t7103, %fixfast1667 ], [ %t7105, %fixslow1668 ]
  %t7107 = or i64 %a1, 8
  %t7108 = and i64 %t7107, 7
  %t7109 = icmp eq i64 %t7108, 0
  br i1 %t7109, label %fixfast1670, label %fixslow1671
fixfast1670:
  %t7110 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t7111 = extractvalue {i64, i1} %t7110, 0
  %t7112 = extractvalue {i64, i1} %t7110, 1
  br i1 %t7112, label %fixslow1671, label %fixmerge1672
fixslow1671:
  %t7113 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge1672
fixmerge1672:
  %t7114 = phi i64 [ %t7111, %fixfast1670 ], [ %t7113, %fixslow1671 ]
  %t7115 = or i64 %a0, 8
  %t7116 = and i64 %t7115, 7
  %t7117 = icmp eq i64 %t7116, 0
  br i1 %t7117, label %fixfast1673, label %fixslow1674
fixfast1673:
  %t7118 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7119 = extractvalue {i64, i1} %t7118, 0
  %t7120 = extractvalue {i64, i1} %t7118, 1
  br i1 %t7120, label %fixslow1674, label %fixmerge1675
fixslow1674:
  %t7121 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1675
fixmerge1675:
  %t7122 = phi i64 [ %t7119, %fixfast1673 ], [ %t7121, %fixslow1674 ]
  %t7123 = musttail call fastcc i64 @"scheme.base:code_1259"(i64 %self, i64 3, i64 %t7106, i64 %t7114, i64 %t7122, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7123
else1666:
  %t7124 = or i64 %a0, 8
  %t7125 = and i64 %t7124, 7
  %t7126 = icmp eq i64 %t7125, 0
  br i1 %t7126, label %fixfast1676, label %fixslow1677
fixfast1676:
  %t7127 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7128 = extractvalue {i64, i1} %t7127, 0
  %t7129 = extractvalue {i64, i1} %t7127, 1
  br i1 %t7129, label %fixslow1677, label %fixmerge1678
fixslow1677:
  %t7130 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1678
fixmerge1678:
  %t7131 = phi i64 [ %t7128, %fixfast1676 ], [ %t7130, %fixslow1677 ]
  %t7132 = musttail call fastcc i64 @"scheme.base:code_1259"(i64 %self, i64 3, i64 %t7131, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7132
}

define fastcc i64 @"scheme.base:code:rd-report"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7133 = icmp eq i64 %argc, 4
  br i1 %t7133, label %argok1680, label %arityerr1679
arityerr1679:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.458)
  unreachable
argok1680:
  %t7134 = call i64 @rt_car(i64 %a2)
  %t7135 = call i64 @rt_cdr(i64 %a2)
  %t7136 = load i64, ptr @"emit.internal:rd-fail-pos"
  %t7137 = call fastcc i64 @"emit.internal:code:rd-fail-pos"(i64 %t7136, i64 1, i64 %t7135, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7138 = load i64, ptr @.sym.slot.460
  %t7139 = icmp eq i64 %t7138, 0
  br i1 %t7139, label %intern1681, label %interned1682
intern1681:
  %t7140 = call i64 @rt_intern(ptr @.str.sym.459)
  store i64 %t7140, ptr @.sym.slot.460
  br label %interned1682
interned1682:
  %t7141 = phi i64 [ %t7138, %argok1680 ], [ %t7140, %intern1681 ]
  %t7142 = call i64 @rt_eq_p(i64 %t7134, i64 %t7141)
  %t7143 = icmp ne i64 %t7142, 1
  br i1 %t7143, label %then1683, label %else1684
then1683:
  %t7144 = call i64 @rt_make_string(ptr @.str.lit.461, i64 29)
  %t7145 = call i64 @rt_make_string(ptr @.str.lit.462, i64 16)
  %t7146 = call i64 @rt_cons(i64 %t7144, i64 %t7145)
  br label %merge1685
else1684:
  %t7147 = load i64, ptr @.sym.slot.464
  %t7148 = icmp eq i64 %t7147, 0
  br i1 %t7148, label %intern1686, label %interned1687
intern1686:
  %t7149 = call i64 @rt_intern(ptr @.str.sym.463)
  store i64 %t7149, ptr @.sym.slot.464
  br label %interned1687
interned1687:
  %t7150 = phi i64 [ %t7147, %else1684 ], [ %t7149, %intern1686 ]
  %t7151 = call i64 @rt_eq_p(i64 %t7134, i64 %t7150)
  %t7152 = icmp ne i64 %t7151, 1
  br i1 %t7152, label %then1688, label %else1689
then1688:
  %t7153 = call i64 @rt_make_string(ptr @.str.lit.465, i64 25)
  %t7154 = call i64 @rt_make_string(ptr @.str.lit.466, i64 16)
  %t7155 = call i64 @rt_cons(i64 %t7153, i64 %t7154)
  br label %merge1690
else1689:
  %t7156 = load i64, ptr @.sym.slot.468
  %t7157 = icmp eq i64 %t7156, 0
  br i1 %t7157, label %intern1691, label %interned1692
intern1691:
  %t7158 = call i64 @rt_intern(ptr @.str.sym.467)
  store i64 %t7158, ptr @.sym.slot.468
  br label %interned1692
interned1692:
  %t7159 = phi i64 [ %t7156, %else1689 ], [ %t7158, %intern1691 ]
  %t7160 = call i64 @rt_eq_p(i64 %t7134, i64 %t7159)
  %t7161 = icmp ne i64 %t7160, 1
  br i1 %t7161, label %then1693, label %else1694
then1693:
  %t7162 = call i64 @rt_make_string(ptr @.str.lit.469, i64 13)
  %t7163 = call i64 @rt_string_ref(i64 %a0, i64 %t7137)
  %t7164 = call i64 @rt_char_to_integer(i64 %t7163)
  %t7165 = or i64 %t7164, 728
  %t7166 = and i64 %t7165, 7
  %t7167 = icmp eq i64 %t7166, 0
  br i1 %t7167, label %fixfast1696, label %fixslow1697
fixfast1696:
  %t7168 = icmp eq i64 %t7164, 728
  %t7169 = select i1 %t7168, i64 257, i64 1
  br label %fixmerge1698
fixslow1697:
  %t7170 = call i64 @rt_num_eq(i64 %t7164, i64 728)
  br label %fixmerge1698
fixmerge1698:
  %t7171 = phi i64 [ %t7169, %fixfast1696 ], [ %t7170, %fixslow1697 ]
  %t7172 = icmp ne i64 %t7171, 1
  br i1 %t7172, label %then1699, label %else1700
then1699:
  %t7173 = call i64 @rt_make_string(ptr @.str.lit.470, i64 6)
  br label %merge1701
else1700:
  %t7174 = or i64 %t7164, 280
  %t7175 = and i64 %t7174, 7
  %t7176 = icmp eq i64 %t7175, 0
  br i1 %t7176, label %fixfast1702, label %fixslow1703
fixfast1702:
  %t7177 = icmp eq i64 %t7164, 280
  %t7178 = select i1 %t7177, i64 257, i64 1
  br label %fixmerge1704
fixslow1703:
  %t7179 = call i64 @rt_num_eq(i64 %t7164, i64 280)
  br label %fixmerge1704
fixmerge1704:
  %t7180 = phi i64 [ %t7178, %fixfast1702 ], [ %t7179, %fixslow1703 ]
  %t7181 = icmp ne i64 %t7180, 1
  br i1 %t7181, label %then1705, label %else1706
then1705:
  %t7182 = or i64 %t7137, 8
  %t7183 = and i64 %t7182, 7
  %t7184 = icmp eq i64 %t7183, 0
  br i1 %t7184, label %fixfast1708, label %fixslow1709
fixfast1708:
  %t7185 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7137, i64 8)
  %t7186 = extractvalue {i64, i1} %t7185, 0
  %t7187 = extractvalue {i64, i1} %t7185, 1
  br i1 %t7187, label %fixslow1709, label %fixmerge1710
fixslow1709:
  %t7188 = call i64 @rt_add(i64 %t7137, i64 8)
  br label %fixmerge1710
fixmerge1710:
  %t7189 = phi i64 [ %t7186, %fixfast1708 ], [ %t7188, %fixslow1709 ]
  %t7190 = or i64 %t7189, %a1
  %t7191 = and i64 %t7190, 7
  %t7192 = icmp eq i64 %t7191, 0
  br i1 %t7192, label %fixfast1711, label %fixslow1712
fixfast1711:
  %t7193 = icmp slt i64 %t7189, %a1
  %t7194 = select i1 %t7193, i64 257, i64 1
  br label %fixmerge1713
fixslow1712:
  %t7195 = call i64 @rt_lt(i64 %t7189, i64 %a1)
  br label %fixmerge1713
fixmerge1713:
  %t7196 = phi i64 [ %t7194, %fixfast1711 ], [ %t7195, %fixslow1712 ]
  %t7197 = icmp ne i64 %t7196, 1
  br i1 %t7197, label %then1714, label %else1715
then1714:
  %t7198 = or i64 %t7137, 8
  %t7199 = and i64 %t7198, 7
  %t7200 = icmp eq i64 %t7199, 0
  br i1 %t7200, label %fixfast1717, label %fixslow1718
fixfast1717:
  %t7201 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7137, i64 8)
  %t7202 = extractvalue {i64, i1} %t7201, 0
  %t7203 = extractvalue {i64, i1} %t7201, 1
  br i1 %t7203, label %fixslow1718, label %fixmerge1719
fixslow1718:
  %t7204 = call i64 @rt_add(i64 %t7137, i64 8)
  br label %fixmerge1719
fixmerge1719:
  %t7205 = phi i64 [ %t7202, %fixfast1717 ], [ %t7204, %fixslow1718 ]
  %t7206 = call i64 @rt_string_ref(i64 %a0, i64 %t7205)
  %t7207 = call i64 @rt_char_to_integer(i64 %t7206)
  %t7208 = or i64 %t7207, 936
  %t7209 = and i64 %t7208, 7
  %t7210 = icmp eq i64 %t7209, 0
  br i1 %t7210, label %fixfast1720, label %fixslow1721
fixfast1720:
  %t7211 = icmp eq i64 %t7207, 936
  %t7212 = select i1 %t7211, i64 257, i64 1
  br label %fixmerge1722
fixslow1721:
  %t7213 = call i64 @rt_num_eq(i64 %t7207, i64 936)
  br label %fixmerge1722
fixmerge1722:
  %t7214 = phi i64 [ %t7212, %fixfast1720 ], [ %t7213, %fixslow1721 ]
  br label %merge1716
else1715:
  br label %merge1716
merge1716:
  %t7215 = phi i64 [ %t7214, %fixmerge1722 ], [ 1, %else1715 ]
  br label %merge1707
else1706:
  br label %merge1707
merge1707:
  %t7216 = phi i64 [ %t7215, %merge1716 ], [ 1, %else1706 ]
  %t7217 = icmp ne i64 %t7216, 1
  br i1 %t7217, label %then1723, label %else1724
then1723:
  %t7218 = call i64 @rt_make_string(ptr @.str.lit.471, i64 15)
  br label %merge1725
else1724:
  %t7219 = or i64 %t7164, 280
  %t7220 = and i64 %t7219, 7
  %t7221 = icmp eq i64 %t7220, 0
  br i1 %t7221, label %fixfast1726, label %fixslow1727
fixfast1726:
  %t7222 = icmp eq i64 %t7164, 280
  %t7223 = select i1 %t7222, i64 257, i64 1
  br label %fixmerge1728
fixslow1727:
  %t7224 = call i64 @rt_num_eq(i64 %t7164, i64 280)
  br label %fixmerge1728
fixmerge1728:
  %t7225 = phi i64 [ %t7223, %fixfast1726 ], [ %t7224, %fixslow1727 ]
  %t7226 = icmp ne i64 %t7225, 1
  br i1 %t7226, label %then1729, label %else1730
then1729:
  %t7227 = call i64 @rt_make_string(ptr @.str.lit.472, i64 9)
  br label %merge1731
else1730:
  %t7228 = call i64 @rt_make_string(ptr @.str.lit.473, i64 6)
  br label %merge1731
merge1731:
  %t7229 = phi i64 [ %t7227, %then1729 ], [ %t7228, %else1730 ]
  br label %merge1725
merge1725:
  %t7230 = phi i64 [ %t7218, %then1723 ], [ %t7229, %merge1731 ]
  br label %merge1701
merge1701:
  %t7231 = phi i64 [ %t7173, %then1699 ], [ %t7230, %merge1725 ]
  %t7232 = call i64 @rt_string_append(i64 %t7162, i64 %t7231)
  %t7233 = call i64 @rt_make_string(ptr @.str.lit.474, i64 16)
  %t7234 = call i64 @rt_cons(i64 %t7232, i64 %t7233)
  br label %merge1695
else1694:
  %t7235 = load i64, ptr @.sym.slot.476
  %t7236 = icmp eq i64 %t7235, 0
  br i1 %t7236, label %intern1732, label %interned1733
intern1732:
  %t7237 = call i64 @rt_intern(ptr @.str.sym.475)
  store i64 %t7237, ptr @.sym.slot.476
  br label %interned1733
interned1733:
  %t7238 = phi i64 [ %t7235, %else1694 ], [ %t7237, %intern1732 ]
  %t7239 = call i64 @rt_eq_p(i64 %t7134, i64 %t7238)
  %t7240 = icmp ne i64 %t7239, 1
  br i1 %t7240, label %then1734, label %else1735
then1734:
  %t7241 = call i64 @rt_make_string(ptr @.str.lit.477, i64 21)
  %t7242 = call i64 @rt_make_string(ptr @.str.lit.478, i64 16)
  %t7243 = call i64 @rt_cons(i64 %t7241, i64 %t7242)
  br label %merge1736
else1735:
  %t7244 = load i64, ptr @.sym.slot.480
  %t7245 = icmp eq i64 %t7244, 0
  br i1 %t7245, label %intern1737, label %interned1738
intern1737:
  %t7246 = call i64 @rt_intern(ptr @.str.sym.479)
  store i64 %t7246, ptr @.sym.slot.480
  br label %interned1738
interned1738:
  %t7247 = phi i64 [ %t7244, %else1735 ], [ %t7246, %intern1737 ]
  %t7248 = call i64 @rt_eq_p(i64 %t7134, i64 %t7247)
  %t7249 = icmp ne i64 %t7248, 1
  br i1 %t7249, label %then1739, label %else1740
then1739:
  %t7250 = call i64 @rt_make_string(ptr @.str.lit.481, i64 22)
  %t7251 = call i64 @rt_cons(i64 %t7250, i64 1)
  br label %merge1741
else1740:
  %t7252 = load i64, ptr @.sym.slot.483
  %t7253 = icmp eq i64 %t7252, 0
  br i1 %t7253, label %intern1742, label %interned1743
intern1742:
  %t7254 = call i64 @rt_intern(ptr @.str.sym.482)
  store i64 %t7254, ptr @.sym.slot.483
  br label %interned1743
interned1743:
  %t7255 = phi i64 [ %t7252, %else1740 ], [ %t7254, %intern1742 ]
  %t7256 = call i64 @rt_eq_p(i64 %t7134, i64 %t7255)
  %t7257 = icmp ne i64 %t7256, 1
  br i1 %t7257, label %then1744, label %else1745
then1744:
  %t7258 = call i64 @rt_make_string(ptr @.str.lit.484, i64 44)
  %t7259 = call i64 @rt_cons(i64 %t7258, i64 1)
  br label %merge1746
else1745:
  %t7260 = load i64, ptr @.sym.slot.486
  %t7261 = icmp eq i64 %t7260, 0
  br i1 %t7261, label %intern1747, label %interned1748
intern1747:
  %t7262 = call i64 @rt_intern(ptr @.str.sym.485)
  store i64 %t7262, ptr @.sym.slot.486
  br label %interned1748
interned1748:
  %t7263 = phi i64 [ %t7260, %else1745 ], [ %t7262, %intern1747 ]
  %t7264 = call i64 @rt_eq_p(i64 %t7134, i64 %t7263)
  %t7265 = icmp ne i64 %t7264, 1
  br i1 %t7265, label %then1749, label %else1750
then1749:
  %t7266 = call i64 @rt_make_string(ptr @.str.lit.487, i64 21)
  %t7267 = call i64 @rt_cons(i64 %t7266, i64 1)
  br label %merge1751
else1750:
  %t7268 = load i64, ptr @.sym.slot.489
  %t7269 = icmp eq i64 %t7268, 0
  br i1 %t7269, label %intern1752, label %interned1753
intern1752:
  %t7270 = call i64 @rt_intern(ptr @.str.sym.488)
  store i64 %t7270, ptr @.sym.slot.489
  br label %interned1753
interned1753:
  %t7271 = phi i64 [ %t7268, %else1750 ], [ %t7270, %intern1752 ]
  %t7272 = call i64 @rt_eq_p(i64 %t7134, i64 %t7271)
  %t7273 = icmp ne i64 %t7272, 1
  br i1 %t7273, label %then1754, label %else1755
then1754:
  %t7274 = call i64 @rt_make_string(ptr @.str.lit.490, i64 47)
  %t7275 = call i64 @rt_cons(i64 %t7274, i64 1)
  br label %merge1756
else1755:
  %t7276 = load i64, ptr @.sym.slot.492
  %t7277 = icmp eq i64 %t7276, 0
  br i1 %t7277, label %intern1757, label %interned1758
intern1757:
  %t7278 = call i64 @rt_intern(ptr @.str.sym.491)
  store i64 %t7278, ptr @.sym.slot.492
  br label %interned1758
interned1758:
  %t7279 = phi i64 [ %t7276, %else1755 ], [ %t7278, %intern1757 ]
  %t7280 = call i64 @rt_eq_p(i64 %t7134, i64 %t7279)
  %t7281 = icmp ne i64 %t7280, 1
  br i1 %t7281, label %then1759, label %else1760
then1759:
  %t7282 = call i64 @rt_make_string(ptr @.str.lit.493, i64 55)
  %t7283 = call i64 @rt_cons(i64 %t7282, i64 1)
  br label %merge1761
else1760:
  %t7284 = load i64, ptr @.sym.slot.495
  %t7285 = icmp eq i64 %t7284, 0
  br i1 %t7285, label %intern1762, label %interned1763
intern1762:
  %t7286 = call i64 @rt_intern(ptr @.str.sym.494)
  store i64 %t7286, ptr @.sym.slot.495
  br label %interned1763
interned1763:
  %t7287 = phi i64 [ %t7284, %else1760 ], [ %t7286, %intern1762 ]
  %t7288 = call i64 @rt_eq_p(i64 %t7134, i64 %t7287)
  %t7289 = icmp ne i64 %t7288, 1
  br i1 %t7289, label %then1764, label %else1765
then1764:
  %t7290 = call i64 @rt_make_string(ptr @.str.lit.496, i64 21)
  %t7291 = call i64 @rt_cons(i64 %t7290, i64 1)
  br label %merge1766
else1765:
  %t7292 = load i64, ptr @.sym.slot.498
  %t7293 = icmp eq i64 %t7292, 0
  br i1 %t7293, label %intern1767, label %interned1768
intern1767:
  %t7294 = call i64 @rt_intern(ptr @.str.sym.497)
  store i64 %t7294, ptr @.sym.slot.498
  br label %interned1768
interned1768:
  %t7295 = phi i64 [ %t7292, %else1765 ], [ %t7294, %intern1767 ]
  %t7296 = call i64 @rt_eq_p(i64 %t7134, i64 %t7295)
  %t7297 = icmp ne i64 %t7296, 1
  br i1 %t7297, label %then1769, label %else1770
then1769:
  %t7298 = call i64 @rt_make_string(ptr @.str.lit.499, i64 39)
  %t7299 = call i64 @rt_make_string(ptr @.str.lit.500, i64 10)
  %t7300 = call i64 @rt_cons(i64 %t7298, i64 %t7299)
  br label %merge1771
else1770:
  %t7301 = load i64, ptr @.sym.slot.502
  %t7302 = icmp eq i64 %t7301, 0
  br i1 %t7302, label %intern1772, label %interned1773
intern1772:
  %t7303 = call i64 @rt_intern(ptr @.str.sym.501)
  store i64 %t7303, ptr @.sym.slot.502
  br label %interned1773
interned1773:
  %t7304 = phi i64 [ %t7301, %else1770 ], [ %t7303, %intern1772 ]
  %t7305 = call i64 @rt_eq_p(i64 %t7134, i64 %t7304)
  %t7306 = icmp ne i64 %t7305, 1
  br i1 %t7306, label %then1774, label %else1775
then1774:
  %t7307 = call i64 @rt_make_string(ptr @.str.lit.503, i64 13)
  %t7308 = call i64 @rt_make_string(ptr @.str.lit.504, i64 10)
  %t7309 = call i64 @rt_cons(i64 %t7307, i64 %t7308)
  br label %merge1776
else1775:
  %t7310 = load i64, ptr @.sym.slot.506
  %t7311 = icmp eq i64 %t7310, 0
  br i1 %t7311, label %intern1777, label %interned1778
intern1777:
  %t7312 = call i64 @rt_intern(ptr @.str.sym.505)
  store i64 %t7312, ptr @.sym.slot.506
  br label %interned1778
interned1778:
  %t7313 = phi i64 [ %t7310, %else1775 ], [ %t7312, %intern1777 ]
  %t7314 = call i64 @rt_eq_p(i64 %t7134, i64 %t7313)
  %t7315 = icmp ne i64 %t7314, 1
  br i1 %t7315, label %then1779, label %else1780
then1779:
  %t7316 = call i64 @rt_make_string(ptr @.str.lit.507, i64 56)
  %t7317 = call i64 @rt_make_string(ptr @.str.lit.508, i64 38)
  %t7318 = call i64 @rt_string_append(i64 %t7316, i64 %t7317)
  %t7319 = call i64 @rt_cons(i64 %t7318, i64 1)
  br label %merge1781
else1780:
  %t7320 = call i64 @rt_make_string(ptr @.str.lit.509, i64 19)
  %t7321 = call i64 @rt_cons(i64 %t7320, i64 1)
  br label %merge1781
merge1781:
  %t7322 = phi i64 [ %t7319, %then1779 ], [ %t7321, %else1780 ]
  br label %merge1776
merge1776:
  %t7323 = phi i64 [ %t7309, %then1774 ], [ %t7322, %merge1781 ]
  br label %merge1771
merge1771:
  %t7324 = phi i64 [ %t7300, %then1769 ], [ %t7323, %merge1776 ]
  br label %merge1766
merge1766:
  %t7325 = phi i64 [ %t7291, %then1764 ], [ %t7324, %merge1771 ]
  br label %merge1761
merge1761:
  %t7326 = phi i64 [ %t7283, %then1759 ], [ %t7325, %merge1766 ]
  br label %merge1756
merge1756:
  %t7327 = phi i64 [ %t7275, %then1754 ], [ %t7326, %merge1761 ]
  br label %merge1751
merge1751:
  %t7328 = phi i64 [ %t7267, %then1749 ], [ %t7327, %merge1756 ]
  br label %merge1746
merge1746:
  %t7329 = phi i64 [ %t7259, %then1744 ], [ %t7328, %merge1751 ]
  br label %merge1741
merge1741:
  %t7330 = phi i64 [ %t7251, %then1739 ], [ %t7329, %merge1746 ]
  br label %merge1736
merge1736:
  %t7331 = phi i64 [ %t7243, %then1734 ], [ %t7330, %merge1741 ]
  br label %merge1695
merge1695:
  %t7332 = phi i64 [ %t7234, %merge1701 ], [ %t7331, %merge1736 ]
  br label %merge1690
merge1690:
  %t7333 = phi i64 [ %t7155, %then1688 ], [ %t7332, %merge1695 ]
  br label %merge1685
merge1685:
  %t7334 = phi i64 [ %t7146, %then1683 ], [ %t7333, %merge1690 ]
  %t7335 = call i64 @rt_car(i64 %t7334)
  %t7336 = call i64 @rt_cdr(i64 %t7334)
  %t7337 = icmp ne i64 %a3, 1
  br i1 %t7337, label %then1782, label %else1783
then1782:
  %t7338 = call ptr @rt_alloc_words(i64 5)
  %t7339 = ptrtoint ptr %t7338 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1259" to i64), ptr %t7338
  %t7340 = or i64 %t7339, 4
  %t7341 = getelementptr i64, ptr %t7338, i64 1
  store i64 %t7137, ptr %t7341
  %t7342 = getelementptr i64, ptr %t7338, i64 2
  store i64 %a3, ptr %t7342
  %t7343 = getelementptr i64, ptr %t7338, i64 3
  store i64 %a0, ptr %t7343
  %t7344 = getelementptr i64, ptr %t7338, i64 4
  store i64 %t7340, ptr %t7344
  %t7345 = call fastcc i64 @"scheme.base:code_1259"(i64 %t7340, i64 3, i64 0, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7346 = icmp ne i64 %t7336, 1
  br i1 %t7346, label %then1784, label %else1785
then1784:
  %t7347 = call i64 @rt_string_append(i64 %t7345, i64 %t7335)
  %t7348 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7348)
  %t7349 = and i64 %t7348, -8
  %t7350 = inttoptr i64 %t7349 to ptr
  %t7351 = load i64, ptr %t7350
  %t7352 = inttoptr i64 %t7351 to ptr
  %t7353 = musttail call fastcc i64 %t7352(i64 %t7348, i64 1, i64 %t7347, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7353
else1785:
  %t7354 = call i64 @rt_string_append(i64 %t7345, i64 %t7335)
  %t7355 = load i64, ptr @"emit.internal:rd-token-at"
  %t7356 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t7355, i64 3, i64 %a0, i64 %a1, i64 %t7137, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7357 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7357)
  %t7358 = and i64 %t7357, -8
  %t7359 = inttoptr i64 %t7358 to ptr
  %t7360 = load i64, ptr %t7359
  %t7361 = inttoptr i64 %t7360 to ptr
  %t7362 = musttail call fastcc i64 %t7361(i64 %t7357, i64 2, i64 %t7354, i64 %t7356, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7362
else1783:
  %t7363 = icmp ne i64 %t7336, 1
  br i1 %t7363, label %then1786, label %else1787
then1786:
  %t7364 = load i64, ptr @.sym.slot.200
  %t7365 = icmp eq i64 %t7364, 0
  br i1 %t7365, label %intern1788, label %interned1789
intern1788:
  %t7366 = call i64 @rt_intern(ptr @.str.sym.199)
  store i64 %t7366, ptr @.sym.slot.200
  br label %interned1789
interned1789:
  %t7367 = phi i64 [ %t7364, %then1786 ], [ %t7366, %intern1788 ]
  %t7368 = call i64 @rt_string_append(i64 %t7335, i64 %t7336)
  %t7369 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7369)
  %t7370 = and i64 %t7369, -8
  %t7371 = inttoptr i64 %t7370 to ptr
  %t7372 = load i64, ptr %t7371
  %t7373 = inttoptr i64 %t7372 to ptr
  %t7374 = musttail call fastcc i64 %t7373(i64 %t7369, i64 3, i64 %t7367, i64 %t7368, i64 %t7137, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7374
else1787:
  %t7375 = load i64, ptr @.sym.slot.200
  %t7376 = icmp eq i64 %t7375, 0
  br i1 %t7376, label %intern1790, label %interned1791
intern1790:
  %t7377 = call i64 @rt_intern(ptr @.str.sym.199)
  store i64 %t7377, ptr @.sym.slot.200
  br label %interned1791
interned1791:
  %t7378 = phi i64 [ %t7375, %else1787 ], [ %t7377, %intern1790 ]
  %t7379 = load i64, ptr @"emit.internal:rd-token-at"
  %t7380 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t7379, i64 3, i64 %a0, i64 %a1, i64 %t7137, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7381 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7381)
  %t7382 = and i64 %t7381, -8
  %t7383 = inttoptr i64 %t7382 to ptr
  %t7384 = load i64, ptr %t7383
  %t7385 = inttoptr i64 %t7384 to ptr
  %t7386 = musttail call fastcc i64 %t7385(i64 %t7381, i64 3, i64 %t7378, i64 %t7335, i64 %t7380, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7386
}

define fastcc i64 @"scheme.base:code:port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7390 = icmp eq i64 %argc, 1
  br i1 %t7390, label %argok1793, label %arityerr1792
arityerr1792:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.511)
  unreachable
argok1793:
  %t7391 = load i64, ptr @"emit.internal:%port-rtd"
  %t7392 = call fastcc i64 @"emit.internal:code:%port-rtd"(i64 %t7391, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7393 = call i64 @rt_record_of_type_p(i64 %a0, i64 %t7392)
  ret i64 %t7393
}

define fastcc i64 @"scheme.base:code:input-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7397 = icmp eq i64 %argc, 1
  br i1 %t7397, label %argok1795, label %arityerr1794
arityerr1794:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.513)
  unreachable
argok1795:
  %t7398 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t7398)
  %t7399 = and i64 %t7398, -8
  %t7400 = inttoptr i64 %t7399 to ptr
  %t7401 = load i64, ptr %t7400
  %t7402 = inttoptr i64 %t7401 to ptr
  %t7403 = call fastcc i64%t7402(i64 %t7398, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7404 = icmp ne i64 %t7403, 1
  br i1 %t7404, label %then1796, label %else1797
then1796:
  %t7405 = call i64 @rt_record_ref(i64 %a0, i64 8)
  ret i64 %t7405
else1797:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:output-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7409 = icmp eq i64 %argc, 1
  br i1 %t7409, label %argok1799, label %arityerr1798
arityerr1798:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.515)
  unreachable
argok1799:
  %t7410 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t7410)
  %t7411 = and i64 %t7410, -8
  %t7412 = inttoptr i64 %t7411 to ptr
  %t7413 = load i64, ptr %t7412
  %t7414 = inttoptr i64 %t7413 to ptr
  %t7415 = call fastcc i64%t7414(i64 %t7410, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7416 = icmp ne i64 %t7415, 1
  br i1 %t7416, label %then1800, label %else1801
then1800:
  %t7417 = call i64 @rt_record_ref(i64 %a0, i64 8)
  %t7418 = call i64 @rt_not(i64 %t7417)
  ret i64 %t7418
else1801:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:textual-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7422 = icmp eq i64 %argc, 1
  br i1 %t7422, label %argok1803, label %arityerr1802
arityerr1802:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.517)
  unreachable
argok1803:
  %t7423 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t7423)
  %t7424 = and i64 %t7423, -8
  %t7425 = inttoptr i64 %t7424 to ptr
  %t7426 = load i64, ptr %t7425
  %t7427 = inttoptr i64 %t7426 to ptr
  %t7428 = call fastcc i64%t7427(i64 %t7423, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7429 = icmp ne i64 %t7428, 1
  br i1 %t7429, label %then1804, label %else1805
then1804:
  %t7430 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t7431 = call i64 @rt_not(i64 %t7430)
  ret i64 %t7431
else1805:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:binary-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7435 = icmp eq i64 %argc, 1
  br i1 %t7435, label %argok1807, label %arityerr1806
arityerr1806:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.519)
  unreachable
argok1807:
  %t7436 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t7436)
  %t7437 = and i64 %t7436, -8
  %t7438 = inttoptr i64 %t7437 to ptr
  %t7439 = load i64, ptr %t7438
  %t7440 = inttoptr i64 %t7439 to ptr
  %t7441 = call fastcc i64%t7440(i64 %t7436, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7442 = icmp ne i64 %t7441, 1
  br i1 %t7442, label %then1808, label %else1809
then1808:
  %t7443 = call i64 @rt_record_ref(i64 %a0, i64 56)
  ret i64 %t7443
else1809:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:input-port-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7447 = icmp eq i64 %argc, 1
  br i1 %t7447, label %argok1811, label %arityerr1810
arityerr1810:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.521)
  unreachable
argok1811:
  %t7448 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t7448)
  %t7449 = and i64 %t7448, -8
  %t7450 = inttoptr i64 %t7449 to ptr
  %t7451 = load i64, ptr %t7450
  %t7452 = inttoptr i64 %t7451 to ptr
  %t7453 = call fastcc i64%t7452(i64 %t7448, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7454 = icmp ne i64 %t7453, 1
  br i1 %t7454, label %then1812, label %else1813
then1812:
  %t7455 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t7456 = call i64 @rt_not(i64 %t7455)
  ret i64 %t7456
else1813:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:output-port-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7460 = icmp eq i64 %argc, 1
  br i1 %t7460, label %argok1815, label %arityerr1814
arityerr1814:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.523)
  unreachable
argok1815:
  %t7461 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t7461)
  %t7462 = and i64 %t7461, -8
  %t7463 = inttoptr i64 %t7462 to ptr
  %t7464 = load i64, ptr %t7463
  %t7465 = inttoptr i64 %t7464 to ptr
  %t7466 = call fastcc i64%t7465(i64 %t7461, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7467 = icmp ne i64 %t7466, 1
  br i1 %t7467, label %then1816, label %else1817
then1816:
  %t7468 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t7469 = call i64 @rt_not(i64 %t7468)
  ret i64 %t7469
else1817:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:%check-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7473 = icmp eq i64 %argc, 2
  br i1 %t7473, label %argok1819, label %arityerr1818
arityerr1818:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.525)
  unreachable
argok1819:
  %t7474 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t7474)
  %t7475 = and i64 %t7474, -8
  %t7476 = inttoptr i64 %t7475 to ptr
  %t7477 = load i64, ptr %t7476
  %t7478 = inttoptr i64 %t7477 to ptr
  %t7479 = call fastcc i64%t7478(i64 %t7474, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7480 = call i64 @rt_not(i64 %t7479)
  %t7481 = icmp ne i64 %t7480, 1
  br i1 %t7481, label %then1820, label %else1821
then1820:
  %t7482 = call i64 @rt_make_string(ptr @.str.lit.526, i64 17)
  %t7483 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7483)
  %t7484 = and i64 %t7483, -8
  %t7485 = inttoptr i64 %t7484 to ptr
  %t7486 = load i64, ptr %t7485
  %t7487 = inttoptr i64 %t7486 to ptr
  %t7488 = musttail call fastcc i64 %t7487(i64 %t7483, i64 3, i64 %a1, i64 %t7482, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7488
else1821:
  %t7489 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t7490 = icmp ne i64 %t7489, 1
  br i1 %t7490, label %then1822, label %else1823
then1822:
  %t7491 = call i64 @rt_make_string(ptr @.str.lit.527, i64 14)
  %t7492 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7492)
  %t7493 = and i64 %t7492, -8
  %t7494 = inttoptr i64 %t7493 to ptr
  %t7495 = load i64, ptr %t7494
  %t7496 = inttoptr i64 %t7495 to ptr
  %t7497 = musttail call fastcc i64 %t7496(i64 %t7492, i64 3, i64 %a1, i64 %t7491, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7497
else1823:
  %t7498 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t7499 = icmp ne i64 %t7498, 1
  br i1 %t7499, label %then1824, label %else1825
then1824:
  %t7500 = call i64 @rt_make_string(ptr @.str.lit.528, i64 44)
  %t7501 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7501)
  %t7502 = and i64 %t7501, -8
  %t7503 = inttoptr i64 %t7502 to ptr
  %t7504 = load i64, ptr %t7503
  %t7505 = inttoptr i64 %t7504 to ptr
  %t7506 = musttail call fastcc i64 %t7505(i64 %t7501, i64 3, i64 %a1, i64 %t7500, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7506
else1825:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:%input-port-arg"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7510 = icmp eq i64 %argc, 2
  br i1 %t7510, label %argok1827, label %arityerr1826
arityerr1826:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.530)
  unreachable
argok1827:
  %t7511 = call i64 @rt_null_p(i64 %a0)
  %t7512 = icmp ne i64 %t7511, 1
  br i1 %t7512, label %then1828, label %else1829
then1828:
  %t7513 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t7513)
  %t7514 = and i64 %t7513, -8
  %t7515 = inttoptr i64 %t7514 to ptr
  %t7516 = load i64, ptr %t7515
  %t7517 = inttoptr i64 %t7516 to ptr
  %t7518 = call fastcc i64%t7517(i64 %t7513, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7519 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t7519)
  %t7520 = and i64 %t7519, -8
  %t7521 = inttoptr i64 %t7520 to ptr
  %t7522 = load i64, ptr %t7521
  %t7523 = inttoptr i64 %t7522 to ptr
  %t7524 = musttail call fastcc i64 %t7523(i64 %t7519, i64 2, i64 %t7518, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7524
else1829:
  %t7525 = call i64 @rt_cdr(i64 %a0)
  %t7526 = call i64 @rt_null_p(i64 %t7525)
  %t7527 = icmp ne i64 %t7526, 1
  br i1 %t7527, label %then1830, label %else1831
then1830:
  %t7528 = call i64 @rt_car(i64 %a0)
  %t7529 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t7529)
  %t7530 = and i64 %t7529, -8
  %t7531 = inttoptr i64 %t7530 to ptr
  %t7532 = load i64, ptr %t7531
  %t7533 = inttoptr i64 %t7532 to ptr
  %t7534 = musttail call fastcc i64 %t7533(i64 %t7529, i64 2, i64 %t7528, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7534
else1831:
  %t7535 = call i64 @rt_make_string(ptr @.str.lit.531, i64 18)
  %t7536 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7536)
  %t7537 = and i64 %t7536, -8
  %t7538 = inttoptr i64 %t7537 to ptr
  %t7539 = load i64, ptr %t7538
  %t7540 = inttoptr i64 %t7539 to ptr
  %t7541 = musttail call fastcc i64 %t7540(i64 %t7536, i64 3, i64 %a1, i64 %t7535, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7541
}

define fastcc i64 @"scheme.base:code:%check-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7545 = icmp eq i64 %argc, 2
  br i1 %t7545, label %argok1833, label %arityerr1832
arityerr1832:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.533)
  unreachable
argok1833:
  %t7546 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t7546)
  %t7547 = and i64 %t7546, -8
  %t7548 = inttoptr i64 %t7547 to ptr
  %t7549 = load i64, ptr %t7548
  %t7550 = inttoptr i64 %t7549 to ptr
  %t7551 = call fastcc i64%t7550(i64 %t7546, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7552 = call i64 @rt_not(i64 %t7551)
  %t7553 = icmp ne i64 %t7552, 1
  br i1 %t7553, label %then1834, label %else1835
then1834:
  %t7554 = call i64 @rt_make_string(ptr @.str.lit.534, i64 18)
  %t7555 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7555)
  %t7556 = and i64 %t7555, -8
  %t7557 = inttoptr i64 %t7556 to ptr
  %t7558 = load i64, ptr %t7557
  %t7559 = inttoptr i64 %t7558 to ptr
  %t7560 = musttail call fastcc i64 %t7559(i64 %t7555, i64 3, i64 %a1, i64 %t7554, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7560
else1835:
  %t7561 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t7562 = icmp ne i64 %t7561, 1
  br i1 %t7562, label %then1836, label %else1837
then1836:
  %t7563 = call i64 @rt_make_string(ptr @.str.lit.535, i64 14)
  %t7564 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7564)
  %t7565 = and i64 %t7564, -8
  %t7566 = inttoptr i64 %t7565 to ptr
  %t7567 = load i64, ptr %t7566
  %t7568 = inttoptr i64 %t7567 to ptr
  %t7569 = musttail call fastcc i64 %t7568(i64 %t7564, i64 3, i64 %a1, i64 %t7563, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7569
else1837:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:open-input-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7573 = icmp eq i64 %argc, 1
  br i1 %t7573, label %argok1839, label %arityerr1838
arityerr1838:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.537)
  unreachable
argok1839:
  %t7574 = load i64, ptr @"emit.internal:%make-port"
  %t7575 = musttail call fastcc i64 @"emit.internal:code:%make-port"(i64 %t7574, i64 6, i64 1, i64 257, i64 %a0, i64 0, i64 257, i64 1, i64 0, i64 0, ptr null)
  ret i64 %t7575
}

define fastcc i64 @"scheme.base:code:%port-at-eof?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7579 = icmp eq i64 %argc, 1
  br i1 %t7579, label %argok1841, label %arityerr1840
arityerr1840:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.539)
  unreachable
argok1841:
  %t7580 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t7581 = load i64, ptr @"emit.internal:%port-buf"
  %t7582 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7581, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7583 = call i64 @rt_string_length(i64 %t7582)
  %t7584 = or i64 %t7583, %t7580
  %t7585 = and i64 %t7584, 7
  %t7586 = icmp eq i64 %t7585, 0
  br i1 %t7586, label %fixfast1842, label %fixslow1843
fixfast1842:
  %t7587 = icmp slt i64 %t7583, %t7580
  %t7588 = select i1 %t7587, i64 257, i64 1
  br label %fixmerge1844
fixslow1843:
  %t7589 = call i64 @rt_lt(i64 %t7583, i64 %t7580)
  br label %fixmerge1844
fixmerge1844:
  %t7590 = phi i64 [ %t7588, %fixfast1842 ], [ %t7589, %fixslow1843 ]
  %t7591 = icmp ne i64 %t7590, 1
  br i1 %t7591, label %then1845, label %else1846
then1845:
  ret i64 257
else1846:
  %t7592 = or i64 %t7580, %t7583
  %t7593 = and i64 %t7592, 7
  %t7594 = icmp eq i64 %t7593, 0
  br i1 %t7594, label %fixfast1847, label %fixslow1848
fixfast1847:
  %t7595 = icmp eq i64 %t7580, %t7583
  %t7596 = select i1 %t7595, i64 257, i64 1
  br label %fixmerge1849
fixslow1848:
  %t7597 = call i64 @rt_num_eq(i64 %t7580, i64 %t7583)
  br label %fixmerge1849
fixmerge1849:
  %t7598 = phi i64 [ %t7596, %fixfast1847 ], [ %t7597, %fixslow1848 ]
  ret i64 %t7598
}

define fastcc i64 @"scheme.base:code:read-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t7602 = icmp sge i64 %argc, 0
  br i1 %t7602, label %argok1851, label %arityerr1850
arityerr1850:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.541)
  unreachable
argok1851:
  %t7603 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t7603
  %t7604 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t7604
  %t7605 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t7605
  %t7606 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t7606
  %t7607 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t7607
  %t7608 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t7608
  %t7609 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t7609
  %t7610 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t7610
  %t7611 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t7612 = load i64, ptr @.sym.slot.543
  %t7613 = icmp eq i64 %t7612, 0
  br i1 %t7613, label %intern1852, label %interned1853
intern1852:
  %t7614 = call i64 @rt_intern(ptr @.str.sym.542)
  store i64 %t7614, ptr @.sym.slot.543
  br label %interned1853
interned1853:
  %t7615 = phi i64 [ %t7612, %argok1851 ], [ %t7614, %intern1852 ]
  %t7616 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t7616)
  %t7617 = and i64 %t7616, -8
  %t7618 = inttoptr i64 %t7617 to ptr
  %t7619 = load i64, ptr %t7618
  %t7620 = inttoptr i64 %t7619 to ptr
  %t7621 = call fastcc i64%t7620(i64 %t7616, i64 2, i64 %t7611, i64 %t7615, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7622 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7622)
  %t7623 = and i64 %t7622, -8
  %t7624 = inttoptr i64 %t7623 to ptr
  %t7625 = load i64, ptr %t7624
  %t7626 = inttoptr i64 %t7625 to ptr
  %t7627 = call fastcc i64%t7626(i64 %t7622, i64 1, i64 %t7621, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7628 = icmp ne i64 %t7627, 1
  br i1 %t7628, label %then1854, label %else1855
then1854:
  %t7629 = call i64 @rt_eof_object()
  ret i64 %t7629
else1855:
  %t7630 = call i64 @rt_record_ref(i64 %t7621, i64 24)
  %t7631 = or i64 %t7630, 8
  %t7632 = and i64 %t7631, 7
  %t7633 = icmp eq i64 %t7632, 0
  br i1 %t7633, label %fixfast1856, label %fixslow1857
fixfast1856:
  %t7634 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7630, i64 8)
  %t7635 = extractvalue {i64, i1} %t7634, 0
  %t7636 = extractvalue {i64, i1} %t7634, 1
  br i1 %t7636, label %fixslow1857, label %fixmerge1858
fixslow1857:
  %t7637 = call i64 @rt_add(i64 %t7630, i64 8)
  br label %fixmerge1858
fixmerge1858:
  %t7638 = phi i64 [ %t7635, %fixfast1856 ], [ %t7637, %fixslow1857 ]
  %t7639 = call i64 @rt_record_set(i64 %t7621, i64 24, i64 %t7638)
  %t7640 = load i64, ptr @"emit.internal:%port-buf"
  %t7641 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7640, i64 1, i64 %t7621, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7642 = call i64 @rt_string_ref(i64 %t7641, i64 %t7630)
  ret i64 %t7642
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7643 = load i64, ptr @.sym.slot.543
  %t7644 = icmp eq i64 %t7643, 0
  br i1 %t7644, label %intern1859, label %interned1860
intern1859:
  %t7645 = call i64 @rt_intern(ptr @.str.sym.542)
  store i64 %t7645, ptr @.sym.slot.543
  br label %interned1860
interned1860:
  %t7646 = phi i64 [ %t7643, %entry ], [ %t7645, %intern1859 ]
  %t7647 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t7647)
  %t7648 = and i64 %t7647, -8
  %t7649 = inttoptr i64 %t7648 to ptr
  %t7650 = load i64, ptr %t7649
  %t7651 = inttoptr i64 %t7650 to ptr
  %t7652 = call fastcc i64%t7651(i64 %t7647, i64 2, i64 2, i64 %t7646, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7653 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7653)
  %t7654 = and i64 %t7653, -8
  %t7655 = inttoptr i64 %t7654 to ptr
  %t7656 = load i64, ptr %t7655
  %t7657 = inttoptr i64 %t7656 to ptr
  %t7658 = call fastcc i64%t7657(i64 %t7653, i64 1, i64 %t7652, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7659 = icmp ne i64 %t7658, 1
  br i1 %t7659, label %then1861, label %else1862
then1861:
  %t7660 = call i64 @rt_eof_object()
  ret i64 %t7660
else1862:
  %t7661 = call i64 @rt_record_ref(i64 %t7652, i64 24)
  %t7662 = or i64 %t7661, 8
  %t7663 = and i64 %t7662, 7
  %t7664 = icmp eq i64 %t7663, 0
  br i1 %t7664, label %fixfast1863, label %fixslow1864
fixfast1863:
  %t7665 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7661, i64 8)
  %t7666 = extractvalue {i64, i1} %t7665, 0
  %t7667 = extractvalue {i64, i1} %t7665, 1
  br i1 %t7667, label %fixslow1864, label %fixmerge1865
fixslow1864:
  %t7668 = call i64 @rt_add(i64 %t7661, i64 8)
  br label %fixmerge1865
fixmerge1865:
  %t7669 = phi i64 [ %t7666, %fixfast1863 ], [ %t7668, %fixslow1864 ]
  %t7670 = call i64 @rt_record_set(i64 %t7652, i64 24, i64 %t7669)
  %t7671 = load i64, ptr @"emit.internal:%port-buf"
  %t7672 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7671, i64 1, i64 %t7652, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7673 = call i64 @rt_string_ref(i64 %t7672, i64 %t7661)
  ret i64 %t7673
}

define fastcc i64 @"scheme.base:code:peek-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t7677 = icmp sge i64 %argc, 0
  br i1 %t7677, label %argok1867, label %arityerr1866
arityerr1866:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.545)
  unreachable
argok1867:
  %t7678 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t7678
  %t7679 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t7679
  %t7680 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t7680
  %t7681 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t7681
  %t7682 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t7682
  %t7683 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t7683
  %t7684 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t7684
  %t7685 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t7685
  %t7686 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t7687 = load i64, ptr @.sym.slot.547
  %t7688 = icmp eq i64 %t7687, 0
  br i1 %t7688, label %intern1868, label %interned1869
intern1868:
  %t7689 = call i64 @rt_intern(ptr @.str.sym.546)
  store i64 %t7689, ptr @.sym.slot.547
  br label %interned1869
interned1869:
  %t7690 = phi i64 [ %t7687, %argok1867 ], [ %t7689, %intern1868 ]
  %t7691 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t7691)
  %t7692 = and i64 %t7691, -8
  %t7693 = inttoptr i64 %t7692 to ptr
  %t7694 = load i64, ptr %t7693
  %t7695 = inttoptr i64 %t7694 to ptr
  %t7696 = call fastcc i64%t7695(i64 %t7691, i64 2, i64 %t7686, i64 %t7690, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7697 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7697)
  %t7698 = and i64 %t7697, -8
  %t7699 = inttoptr i64 %t7698 to ptr
  %t7700 = load i64, ptr %t7699
  %t7701 = inttoptr i64 %t7700 to ptr
  %t7702 = call fastcc i64%t7701(i64 %t7697, i64 1, i64 %t7696, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7703 = icmp ne i64 %t7702, 1
  br i1 %t7703, label %then1870, label %else1871
then1870:
  %t7704 = call i64 @rt_eof_object()
  ret i64 %t7704
else1871:
  %t7705 = load i64, ptr @"emit.internal:%port-buf"
  %t7706 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7705, i64 1, i64 %t7696, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7707 = call i64 @rt_record_ref(i64 %t7696, i64 24)
  %t7708 = call i64 @rt_string_ref(i64 %t7706, i64 %t7707)
  ret i64 %t7708
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cpeek-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7709 = load i64, ptr @.sym.slot.547
  %t7710 = icmp eq i64 %t7709, 0
  br i1 %t7710, label %intern1872, label %interned1873
intern1872:
  %t7711 = call i64 @rt_intern(ptr @.str.sym.546)
  store i64 %t7711, ptr @.sym.slot.547
  br label %interned1873
interned1873:
  %t7712 = phi i64 [ %t7709, %entry ], [ %t7711, %intern1872 ]
  %t7713 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t7713)
  %t7714 = and i64 %t7713, -8
  %t7715 = inttoptr i64 %t7714 to ptr
  %t7716 = load i64, ptr %t7715
  %t7717 = inttoptr i64 %t7716 to ptr
  %t7718 = call fastcc i64%t7717(i64 %t7713, i64 2, i64 2, i64 %t7712, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7719 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7719)
  %t7720 = and i64 %t7719, -8
  %t7721 = inttoptr i64 %t7720 to ptr
  %t7722 = load i64, ptr %t7721
  %t7723 = inttoptr i64 %t7722 to ptr
  %t7724 = call fastcc i64%t7723(i64 %t7719, i64 1, i64 %t7718, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7725 = icmp ne i64 %t7724, 1
  br i1 %t7725, label %then1874, label %else1875
then1874:
  %t7726 = call i64 @rt_eof_object()
  ret i64 %t7726
else1875:
  %t7727 = load i64, ptr @"emit.internal:%port-buf"
  %t7728 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7727, i64 1, i64 %t7718, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7729 = call i64 @rt_record_ref(i64 %t7718, i64 24)
  %t7730 = call i64 @rt_string_ref(i64 %t7728, i64 %t7729)
  ret i64 %t7730
}

define fastcc i64 @"scheme.base:code_1308"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7734 = icmp eq i64 %argc, 1
  br i1 %t7734, label %argok1877, label %arityerr1876
arityerr1876:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.549)
  unreachable
argok1877:
  %t7735 = and i64 %self, -8
  %t7736 = inttoptr i64 %t7735 to ptr
  %t7737 = getelementptr i64, ptr %t7736, i64 1
  %t7738 = load i64, ptr %t7737
  %t7739 = or i64 %t7738, %a0
  %t7740 = and i64 %t7739, 7
  %t7741 = icmp eq i64 %t7740, 0
  br i1 %t7741, label %fixfast1878, label %fixslow1879
fixfast1878:
  %t7742 = icmp slt i64 %t7738, %a0
  %t7743 = select i1 %t7742, i64 257, i64 1
  br label %fixmerge1880
fixslow1879:
  %t7744 = call i64 @rt_lt(i64 %t7738, i64 %a0)
  br label %fixmerge1880
fixmerge1880:
  %t7745 = phi i64 [ %t7743, %fixfast1878 ], [ %t7744, %fixslow1879 ]
  %t7746 = icmp ne i64 %t7745, 1
  br i1 %t7746, label %then1881, label %else1882
then1881:
  br label %merge1883
else1882:
  %t7747 = or i64 %a0, %t7738
  %t7748 = and i64 %t7747, 7
  %t7749 = icmp eq i64 %t7748, 0
  br i1 %t7749, label %fixfast1884, label %fixslow1885
fixfast1884:
  %t7750 = icmp eq i64 %a0, %t7738
  %t7751 = select i1 %t7750, i64 257, i64 1
  br label %fixmerge1886
fixslow1885:
  %t7752 = call i64 @rt_num_eq(i64 %a0, i64 %t7738)
  br label %fixmerge1886
fixmerge1886:
  %t7753 = phi i64 [ %t7751, %fixfast1884 ], [ %t7752, %fixslow1885 ]
  br label %merge1883
merge1883:
  %t7754 = phi i64 [ 257, %then1881 ], [ %t7753, %fixmerge1886 ]
  %t7755 = icmp ne i64 %t7754, 1
  br i1 %t7755, label %then1887, label %else1888
then1887:
  %t7756 = and i64 %self, -8
  %t7757 = inttoptr i64 %t7756 to ptr
  %t7758 = getelementptr i64, ptr %t7757, i64 2
  %t7759 = load i64, ptr %t7758
  %t7760 = call i64 @rt_record_ref(i64 %t7759, i64 24)
  %t7761 = and i64 %self, -8
  %t7762 = inttoptr i64 %t7761 to ptr
  %t7763 = getelementptr i64, ptr %t7762, i64 2
  %t7764 = load i64, ptr %t7763
  %t7765 = and i64 %self, -8
  %t7766 = inttoptr i64 %t7765 to ptr
  %t7767 = getelementptr i64, ptr %t7766, i64 1
  %t7768 = load i64, ptr %t7767
  %t7769 = call i64 @rt_record_set(i64 %t7764, i64 24, i64 %t7768)
  %t7770 = and i64 %self, -8
  %t7771 = inttoptr i64 %t7770 to ptr
  %t7772 = getelementptr i64, ptr %t7771, i64 3
  %t7773 = load i64, ptr %t7772
  %t7774 = and i64 %self, -8
  %t7775 = inttoptr i64 %t7774 to ptr
  %t7776 = getelementptr i64, ptr %t7775, i64 1
  %t7777 = load i64, ptr %t7776
  %t7778 = call i64 @rt_substring(i64 %t7773, i64 %t7760, i64 %t7777)
  ret i64 %t7778
else1888:
  %t7779 = and i64 %self, -8
  %t7780 = inttoptr i64 %t7779 to ptr
  %t7781 = getelementptr i64, ptr %t7780, i64 3
  %t7782 = load i64, ptr %t7781
  %t7783 = call i64 @rt_string_ref(i64 %t7782, i64 %a0)
  %t7784 = load i64, ptr @"scheme.base:char=?"
  call void @rt_check_callable(i64 %t7784)
  %t7785 = and i64 %t7784, -8
  %t7786 = inttoptr i64 %t7785 to ptr
  %t7787 = load i64, ptr %t7786
  %t7788 = inttoptr i64 %t7787 to ptr
  %t7789 = call fastcc i64%t7788(i64 %t7784, i64 2, i64 %t7783, i64 2569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7790 = icmp ne i64 %t7789, 1
  br i1 %t7790, label %then1889, label %else1890
then1889:
  %t7791 = and i64 %self, -8
  %t7792 = inttoptr i64 %t7791 to ptr
  %t7793 = getelementptr i64, ptr %t7792, i64 2
  %t7794 = load i64, ptr %t7793
  %t7795 = call i64 @rt_record_ref(i64 %t7794, i64 24)
  %t7796 = and i64 %self, -8
  %t7797 = inttoptr i64 %t7796 to ptr
  %t7798 = getelementptr i64, ptr %t7797, i64 2
  %t7799 = load i64, ptr %t7798
  %t7800 = or i64 %a0, 8
  %t7801 = and i64 %t7800, 7
  %t7802 = icmp eq i64 %t7801, 0
  br i1 %t7802, label %fixfast1891, label %fixslow1892
fixfast1891:
  %t7803 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7804 = extractvalue {i64, i1} %t7803, 0
  %t7805 = extractvalue {i64, i1} %t7803, 1
  br i1 %t7805, label %fixslow1892, label %fixmerge1893
fixslow1892:
  %t7806 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1893
fixmerge1893:
  %t7807 = phi i64 [ %t7804, %fixfast1891 ], [ %t7806, %fixslow1892 ]
  %t7808 = call i64 @rt_record_set(i64 %t7799, i64 24, i64 %t7807)
  %t7809 = and i64 %self, -8
  %t7810 = inttoptr i64 %t7809 to ptr
  %t7811 = getelementptr i64, ptr %t7810, i64 3
  %t7812 = load i64, ptr %t7811
  %t7813 = call i64 @rt_substring(i64 %t7812, i64 %t7795, i64 %a0)
  ret i64 %t7813
else1890:
  %t7814 = or i64 %a0, 8
  %t7815 = and i64 %t7814, 7
  %t7816 = icmp eq i64 %t7815, 0
  br i1 %t7816, label %fixfast1894, label %fixslow1895
fixfast1894:
  %t7817 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7818 = extractvalue {i64, i1} %t7817, 0
  %t7819 = extractvalue {i64, i1} %t7817, 1
  br i1 %t7819, label %fixslow1895, label %fixmerge1896
fixslow1895:
  %t7820 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1896
fixmerge1896:
  %t7821 = phi i64 [ %t7818, %fixfast1894 ], [ %t7820, %fixslow1895 ]
  %t7822 = musttail call fastcc i64 @"scheme.base:code_1308"(i64 %self, i64 1, i64 %t7821, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7822
}

define fastcc i64 @"scheme.base:code:read-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t7823 = icmp sge i64 %argc, 0
  br i1 %t7823, label %argok1898, label %arityerr1897
arityerr1897:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.551)
  unreachable
argok1898:
  %t7824 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t7824
  %t7825 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t7825
  %t7826 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t7826
  %t7827 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t7827
  %t7828 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t7828
  %t7829 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t7829
  %t7830 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t7830
  %t7831 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t7831
  %t7832 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t7833 = load i64, ptr @.sym.slot.553
  %t7834 = icmp eq i64 %t7833, 0
  br i1 %t7834, label %intern1899, label %interned1900
intern1899:
  %t7835 = call i64 @rt_intern(ptr @.str.sym.552)
  store i64 %t7835, ptr @.sym.slot.553
  br label %interned1900
interned1900:
  %t7836 = phi i64 [ %t7833, %argok1898 ], [ %t7835, %intern1899 ]
  %t7837 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t7837)
  %t7838 = and i64 %t7837, -8
  %t7839 = inttoptr i64 %t7838 to ptr
  %t7840 = load i64, ptr %t7839
  %t7841 = inttoptr i64 %t7840 to ptr
  %t7842 = call fastcc i64%t7841(i64 %t7837, i64 2, i64 %t7832, i64 %t7836, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7843 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7843)
  %t7844 = and i64 %t7843, -8
  %t7845 = inttoptr i64 %t7844 to ptr
  %t7846 = load i64, ptr %t7845
  %t7847 = inttoptr i64 %t7846 to ptr
  %t7848 = call fastcc i64%t7847(i64 %t7843, i64 1, i64 %t7842, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7849 = icmp ne i64 %t7848, 1
  br i1 %t7849, label %then1901, label %else1902
then1901:
  %t7850 = call i64 @rt_eof_object()
  ret i64 %t7850
else1902:
  %t7851 = load i64, ptr @"emit.internal:%port-buf"
  %t7852 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7851, i64 1, i64 %t7842, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7853 = call i64 @rt_string_length(i64 %t7852)
  %t7854 = call ptr @rt_alloc_words(i64 5)
  %t7855 = ptrtoint ptr %t7854 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1308" to i64), ptr %t7854
  %t7856 = or i64 %t7855, 4
  %t7857 = getelementptr i64, ptr %t7854, i64 1
  store i64 %t7853, ptr %t7857
  %t7858 = getelementptr i64, ptr %t7854, i64 2
  store i64 %t7842, ptr %t7858
  %t7859 = getelementptr i64, ptr %t7854, i64 3
  store i64 %t7852, ptr %t7859
  %t7860 = getelementptr i64, ptr %t7854, i64 4
  store i64 %t7856, ptr %t7860
  %t7861 = call i64 @rt_record_ref(i64 %t7842, i64 24)
  %t7862 = musttail call fastcc i64 @"scheme.base:code_1308"(i64 %t7856, i64 1, i64 %t7861, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7862
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7863 = load i64, ptr @.sym.slot.553
  %t7864 = icmp eq i64 %t7863, 0
  br i1 %t7864, label %intern1903, label %interned1904
intern1903:
  %t7865 = call i64 @rt_intern(ptr @.str.sym.552)
  store i64 %t7865, ptr @.sym.slot.553
  br label %interned1904
interned1904:
  %t7866 = phi i64 [ %t7863, %entry ], [ %t7865, %intern1903 ]
  %t7867 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t7867)
  %t7868 = and i64 %t7867, -8
  %t7869 = inttoptr i64 %t7868 to ptr
  %t7870 = load i64, ptr %t7869
  %t7871 = inttoptr i64 %t7870 to ptr
  %t7872 = call fastcc i64%t7871(i64 %t7867, i64 2, i64 2, i64 %t7866, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7873 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7873)
  %t7874 = and i64 %t7873, -8
  %t7875 = inttoptr i64 %t7874 to ptr
  %t7876 = load i64, ptr %t7875
  %t7877 = inttoptr i64 %t7876 to ptr
  %t7878 = call fastcc i64%t7877(i64 %t7873, i64 1, i64 %t7872, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7879 = icmp ne i64 %t7878, 1
  br i1 %t7879, label %then1905, label %else1906
then1905:
  %t7880 = call i64 @rt_eof_object()
  ret i64 %t7880
else1906:
  %t7881 = load i64, ptr @"emit.internal:%port-buf"
  %t7882 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7881, i64 1, i64 %t7872, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7883 = call i64 @rt_string_length(i64 %t7882)
  %t7884 = call ptr @rt_alloc_words(i64 5)
  %t7885 = ptrtoint ptr %t7884 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1308" to i64), ptr %t7884
  %t7886 = or i64 %t7885, 4
  %t7887 = getelementptr i64, ptr %t7884, i64 1
  store i64 %t7883, ptr %t7887
  %t7888 = getelementptr i64, ptr %t7884, i64 2
  store i64 %t7872, ptr %t7888
  %t7889 = getelementptr i64, ptr %t7884, i64 3
  store i64 %t7882, ptr %t7889
  %t7890 = getelementptr i64, ptr %t7884, i64 4
  store i64 %t7886, ptr %t7890
  %t7891 = call i64 @rt_record_ref(i64 %t7872, i64 24)
  %t7892 = musttail call fastcc i64 @"scheme.base:code_1308"(i64 %t7886, i64 1, i64 %t7891, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7892
}

define fastcc i64 @"scheme.base:code:read-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t7896 = icmp sge i64 %argc, 1
  br i1 %t7896, label %argok1908, label %arityerr1907
arityerr1907:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.555)
  unreachable
argok1908:
  %t7897 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t7897
  %t7898 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t7898
  %t7899 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t7899
  %t7900 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t7900
  %t7901 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t7901
  %t7902 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t7902
  %t7903 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t7903
  %t7904 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t7904
  %t7905 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t7906 = load i64, ptr @.sym.slot.557
  %t7907 = icmp eq i64 %t7906, 0
  br i1 %t7907, label %intern1909, label %interned1910
intern1909:
  %t7908 = call i64 @rt_intern(ptr @.str.sym.556)
  store i64 %t7908, ptr @.sym.slot.557
  br label %interned1910
interned1910:
  %t7909 = phi i64 [ %t7906, %argok1908 ], [ %t7908, %intern1909 ]
  %t7910 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t7910)
  %t7911 = and i64 %t7910, -8
  %t7912 = inttoptr i64 %t7911 to ptr
  %t7913 = load i64, ptr %t7912
  %t7914 = inttoptr i64 %t7913 to ptr
  %t7915 = call fastcc i64%t7914(i64 %t7910, i64 2, i64 %t7905, i64 %t7909, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7916 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7916)
  %t7917 = and i64 %t7916, -8
  %t7918 = inttoptr i64 %t7917 to ptr
  %t7919 = load i64, ptr %t7918
  %t7920 = inttoptr i64 %t7919 to ptr
  %t7921 = call fastcc i64%t7920(i64 %t7916, i64 1, i64 %t7915, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7922 = icmp ne i64 %t7921, 1
  br i1 %t7922, label %then1911, label %else1912
then1911:
  %t7923 = call i64 @rt_eof_object()
  ret i64 %t7923
else1912:
  %t7924 = load i64, ptr @"emit.internal:%port-buf"
  %t7925 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7924, i64 1, i64 %t7915, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7926 = call i64 @rt_string_length(i64 %t7925)
  %t7927 = call i64 @rt_record_ref(i64 %t7915, i64 24)
  %t7928 = or i64 %t7927, %a0
  %t7929 = and i64 %t7928, 7
  %t7930 = icmp eq i64 %t7929, 0
  br i1 %t7930, label %fixfast1913, label %fixslow1914
fixfast1913:
  %t7931 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7927, i64 %a0)
  %t7932 = extractvalue {i64, i1} %t7931, 0
  %t7933 = extractvalue {i64, i1} %t7931, 1
  br i1 %t7933, label %fixslow1914, label %fixmerge1915
fixslow1914:
  %t7934 = call i64 @rt_add(i64 %t7927, i64 %a0)
  br label %fixmerge1915
fixmerge1915:
  %t7935 = phi i64 [ %t7932, %fixfast1913 ], [ %t7934, %fixslow1914 ]
  %t7936 = or i64 %t7926, %t7935
  %t7937 = and i64 %t7936, 7
  %t7938 = icmp eq i64 %t7937, 0
  br i1 %t7938, label %fixfast1916, label %fixslow1917
fixfast1916:
  %t7939 = icmp slt i64 %t7926, %t7935
  %t7940 = select i1 %t7939, i64 257, i64 1
  br label %fixmerge1918
fixslow1917:
  %t7941 = call i64 @rt_lt(i64 %t7926, i64 %t7935)
  br label %fixmerge1918
fixmerge1918:
  %t7942 = phi i64 [ %t7940, %fixfast1916 ], [ %t7941, %fixslow1917 ]
  %t7943 = icmp ne i64 %t7942, 1
  br i1 %t7943, label %then1919, label %else1920
then1919:
  br label %merge1921
else1920:
  %t7944 = or i64 %t7927, %a0
  %t7945 = and i64 %t7944, 7
  %t7946 = icmp eq i64 %t7945, 0
  br i1 %t7946, label %fixfast1922, label %fixslow1923
fixfast1922:
  %t7947 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7927, i64 %a0)
  %t7948 = extractvalue {i64, i1} %t7947, 0
  %t7949 = extractvalue {i64, i1} %t7947, 1
  br i1 %t7949, label %fixslow1923, label %fixmerge1924
fixslow1923:
  %t7950 = call i64 @rt_add(i64 %t7927, i64 %a0)
  br label %fixmerge1924
fixmerge1924:
  %t7951 = phi i64 [ %t7948, %fixfast1922 ], [ %t7950, %fixslow1923 ]
  br label %merge1921
merge1921:
  %t7952 = phi i64 [ %t7926, %then1919 ], [ %t7951, %fixmerge1924 ]
  %t7953 = call i64 @rt_record_set(i64 %t7915, i64 24, i64 %t7952)
  %t7954 = call i64 @rt_substring(i64 %t7925, i64 %t7927, i64 %t7952)
  ret i64 %t7954
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7955 = load i64, ptr @.sym.slot.557
  %t7956 = icmp eq i64 %t7955, 0
  br i1 %t7956, label %intern1925, label %interned1926
intern1925:
  %t7957 = call i64 @rt_intern(ptr @.str.sym.556)
  store i64 %t7957, ptr @.sym.slot.557
  br label %interned1926
interned1926:
  %t7958 = phi i64 [ %t7955, %entry ], [ %t7957, %intern1925 ]
  %t7959 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t7959)
  %t7960 = and i64 %t7959, -8
  %t7961 = inttoptr i64 %t7960 to ptr
  %t7962 = load i64, ptr %t7961
  %t7963 = inttoptr i64 %t7962 to ptr
  %t7964 = call fastcc i64%t7963(i64 %t7959, i64 2, i64 2, i64 %t7958, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7965 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7965)
  %t7966 = and i64 %t7965, -8
  %t7967 = inttoptr i64 %t7966 to ptr
  %t7968 = load i64, ptr %t7967
  %t7969 = inttoptr i64 %t7968 to ptr
  %t7970 = call fastcc i64%t7969(i64 %t7965, i64 1, i64 %t7964, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7971 = icmp ne i64 %t7970, 1
  br i1 %t7971, label %then1927, label %else1928
then1927:
  %t7972 = call i64 @rt_eof_object()
  ret i64 %t7972
else1928:
  %t7973 = load i64, ptr @"emit.internal:%port-buf"
  %t7974 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7973, i64 1, i64 %t7964, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7975 = call i64 @rt_string_length(i64 %t7974)
  %t7976 = call i64 @rt_record_ref(i64 %t7964, i64 24)
  %t7977 = or i64 %t7976, %a0
  %t7978 = and i64 %t7977, 7
  %t7979 = icmp eq i64 %t7978, 0
  br i1 %t7979, label %fixfast1929, label %fixslow1930
fixfast1929:
  %t7980 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7976, i64 %a0)
  %t7981 = extractvalue {i64, i1} %t7980, 0
  %t7982 = extractvalue {i64, i1} %t7980, 1
  br i1 %t7982, label %fixslow1930, label %fixmerge1931
fixslow1930:
  %t7983 = call i64 @rt_add(i64 %t7976, i64 %a0)
  br label %fixmerge1931
fixmerge1931:
  %t7984 = phi i64 [ %t7981, %fixfast1929 ], [ %t7983, %fixslow1930 ]
  %t7985 = or i64 %t7975, %t7984
  %t7986 = and i64 %t7985, 7
  %t7987 = icmp eq i64 %t7986, 0
  br i1 %t7987, label %fixfast1932, label %fixslow1933
fixfast1932:
  %t7988 = icmp slt i64 %t7975, %t7984
  %t7989 = select i1 %t7988, i64 257, i64 1
  br label %fixmerge1934
fixslow1933:
  %t7990 = call i64 @rt_lt(i64 %t7975, i64 %t7984)
  br label %fixmerge1934
fixmerge1934:
  %t7991 = phi i64 [ %t7989, %fixfast1932 ], [ %t7990, %fixslow1933 ]
  %t7992 = icmp ne i64 %t7991, 1
  br i1 %t7992, label %then1935, label %else1936
then1935:
  br label %merge1937
else1936:
  %t7993 = or i64 %t7976, %a0
  %t7994 = and i64 %t7993, 7
  %t7995 = icmp eq i64 %t7994, 0
  br i1 %t7995, label %fixfast1938, label %fixslow1939
fixfast1938:
  %t7996 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7976, i64 %a0)
  %t7997 = extractvalue {i64, i1} %t7996, 0
  %t7998 = extractvalue {i64, i1} %t7996, 1
  br i1 %t7998, label %fixslow1939, label %fixmerge1940
fixslow1939:
  %t7999 = call i64 @rt_add(i64 %t7976, i64 %a0)
  br label %fixmerge1940
fixmerge1940:
  %t8000 = phi i64 [ %t7997, %fixfast1938 ], [ %t7999, %fixslow1939 ]
  br label %merge1937
merge1937:
  %t8001 = phi i64 [ %t7975, %then1935 ], [ %t8000, %fixmerge1940 ]
  %t8002 = call i64 @rt_record_set(i64 %t7964, i64 24, i64 %t8001)
  %t8003 = call i64 @rt_substring(i64 %t7974, i64 %t7976, i64 %t8001)
  ret i64 %t8003
}

define fastcc i64 @"scheme.base:code:open-output-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8007 = icmp eq i64 %argc, 0
  br i1 %t8007, label %argok1942, label %arityerr1941
arityerr1941:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.559)
  unreachable
argok1942:
  %t8008 = call i64 @rt_port_open_output_string()
  %t8009 = icmp ne i64 %t8008, 1
  br i1 %t8009, label %then1943, label %else1944
then1943:
  %t8010 = load i64, ptr @"emit.internal:%make-port"
  %t8011 = musttail call fastcc i64 @"emit.internal:code:%make-port"(i64 %t8010, i64 6, i64 %t8008, i64 1, i64 1, i64 0, i64 257, i64 1, i64 0, i64 0, ptr null)
  ret i64 %t8011
else1944:
  %t8012 = load i64, ptr @.sym.slot.561
  %t8013 = icmp eq i64 %t8012, 0
  br i1 %t8013, label %intern1945, label %interned1946
intern1945:
  %t8014 = call i64 @rt_intern(ptr @.str.sym.560)
  store i64 %t8014, ptr @.sym.slot.561
  br label %interned1946
interned1946:
  %t8015 = phi i64 [ %t8012, %else1944 ], [ %t8014, %intern1945 ]
  %t8016 = call i64 @rt_make_string(ptr @.str.lit.562, i64 33)
  %t8017 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8017)
  %t8018 = and i64 %t8017, -8
  %t8019 = inttoptr i64 %t8018 to ptr
  %t8020 = load i64, ptr %t8019
  %t8021 = inttoptr i64 %t8020 to ptr
  %t8022 = musttail call fastcc i64 %t8021(i64 %t8017, i64 2, i64 %t8015, i64 %t8016, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8022
}

define fastcc i64 @"scheme.base:code:get-output-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8026 = icmp eq i64 %argc, 1
  br i1 %t8026, label %argok1948, label %arityerr1947
arityerr1947:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.564)
  unreachable
argok1948:
  %t8027 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8027)
  %t8028 = and i64 %t8027, -8
  %t8029 = inttoptr i64 %t8028 to ptr
  %t8030 = load i64, ptr %t8029
  %t8031 = inttoptr i64 %t8030 to ptr
  %t8032 = call fastcc i64%t8031(i64 %t8027, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8033 = call i64 @rt_not(i64 %t8032)
  %t8034 = icmp ne i64 %t8033, 1
  br i1 %t8034, label %then1949, label %else1950
then1949:
  %t8035 = load i64, ptr @.sym.slot.566
  %t8036 = icmp eq i64 %t8035, 0
  br i1 %t8036, label %intern1951, label %interned1952
intern1951:
  %t8037 = call i64 @rt_intern(ptr @.str.sym.565)
  store i64 %t8037, ptr @.sym.slot.566
  br label %interned1952
interned1952:
  %t8038 = phi i64 [ %t8035, %then1949 ], [ %t8037, %intern1951 ]
  %t8039 = call i64 @rt_make_string(ptr @.str.lit.567, i64 18)
  %t8040 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8040)
  %t8041 = and i64 %t8040, -8
  %t8042 = inttoptr i64 %t8041 to ptr
  %t8043 = load i64, ptr %t8042
  %t8044 = inttoptr i64 %t8043 to ptr
  %t8045 = musttail call fastcc i64 %t8044(i64 %t8040, i64 3, i64 %t8038, i64 %t8039, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8045
else1950:
  %t8046 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t8047 = call i64 @rt_not(i64 %t8046)
  %t8048 = icmp ne i64 %t8047, 1
  br i1 %t8048, label %then1953, label %else1954
then1953:
  %t8049 = load i64, ptr @.sym.slot.566
  %t8050 = icmp eq i64 %t8049, 0
  br i1 %t8050, label %intern1955, label %interned1956
intern1955:
  %t8051 = call i64 @rt_intern(ptr @.str.sym.565)
  store i64 %t8051, ptr @.sym.slot.566
  br label %interned1956
interned1956:
  %t8052 = phi i64 [ %t8049, %then1953 ], [ %t8051, %intern1955 ]
  %t8053 = call i64 @rt_make_string(ptr @.str.lit.568, i64 17)
  %t8054 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8054)
  %t8055 = and i64 %t8054, -8
  %t8056 = inttoptr i64 %t8055 to ptr
  %t8057 = load i64, ptr %t8056
  %t8058 = inttoptr i64 %t8057 to ptr
  %t8059 = musttail call fastcc i64 %t8058(i64 %t8054, i64 3, i64 %t8052, i64 %t8053, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8059
else1954:
  %t8060 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t8061 = call i64 @rt_port_get_output_string(i64 %t8060)
  ret i64 %t8061
}

define fastcc i64 @"scheme.base:code:flush-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8065 = icmp sge i64 %argc, 0
  br i1 %t8065, label %argok1958, label %arityerr1957
arityerr1957:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.570)
  unreachable
argok1958:
  %t8066 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8066
  %t8067 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8067
  %t8068 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8068
  %t8069 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8069
  %t8070 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8070
  %t8071 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8071
  %t8072 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8072
  %t8073 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8073
  %t8074 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t8075 = call i64 @rt_null_p(i64 %t8074)
  %t8076 = icmp ne i64 %t8075, 1
  br i1 %t8076, label %then1959, label %else1960
then1959:
  %t8077 = load i64, ptr @"scheme.base:current-output-port"
  call void @rt_check_callable(i64 %t8077)
  %t8078 = and i64 %t8077, -8
  %t8079 = inttoptr i64 %t8078 to ptr
  %t8080 = load i64, ptr %t8079
  %t8081 = inttoptr i64 %t8080 to ptr
  %t8082 = call fastcc i64%t8081(i64 %t8077, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1961
else1960:
  %t8083 = call i64 @rt_car(i64 %t8074)
  br label %merge1961
merge1961:
  %t8084 = phi i64 [ %t8082, %then1959 ], [ %t8083, %else1960 ]
  %t8085 = load i64, ptr @.sym.slot.572
  %t8086 = icmp eq i64 %t8085, 0
  br i1 %t8086, label %intern1962, label %interned1963
intern1962:
  %t8087 = call i64 @rt_intern(ptr @.str.sym.571)
  store i64 %t8087, ptr @.sym.slot.572
  br label %interned1963
interned1963:
  %t8088 = phi i64 [ %t8085, %merge1961 ], [ %t8087, %intern1962 ]
  %t8089 = load i64, ptr @"scheme.base:%check-output-port"
  call void @rt_check_callable(i64 %t8089)
  %t8090 = and i64 %t8089, -8
  %t8091 = inttoptr i64 %t8090 to ptr
  %t8092 = load i64, ptr %t8091
  %t8093 = inttoptr i64 %t8092 to ptr
  %t8094 = call fastcc i64%t8093(i64 %t8089, i64 2, i64 %t8084, i64 %t8088, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8095 = call i64 @rt_record_ref(i64 %t8094, i64 56)
  %t8096 = icmp ne i64 %t8095, 1
  br i1 %t8096, label %then1964, label %else1965
then1964:
  %t8097 = load i64, ptr @"scheme.base:%flush-binary-file"
  call void @rt_check_callable(i64 %t8097)
  %t8098 = and i64 %t8097, -8
  %t8099 = inttoptr i64 %t8098 to ptr
  %t8100 = load i64, ptr %t8099
  %t8101 = inttoptr i64 %t8100 to ptr
  %t8102 = musttail call fastcc i64 %t8101(i64 %t8097, i64 1, i64 %t8094, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8102
else1965:
  %t8103 = call i64 @rt_record_ref(i64 %t8094, i64 0)
  %t8104 = call i64 @rt_port_flush(i64 %t8103)
  ret i64 %t8104
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cflush-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8105 = call i64 @rt_null_p(i64 2)
  %t8106 = icmp ne i64 %t8105, 1
  br i1 %t8106, label %then1966, label %else1967
then1966:
  %t8107 = load i64, ptr @"scheme.base:current-output-port"
  call void @rt_check_callable(i64 %t8107)
  %t8108 = and i64 %t8107, -8
  %t8109 = inttoptr i64 %t8108 to ptr
  %t8110 = load i64, ptr %t8109
  %t8111 = inttoptr i64 %t8110 to ptr
  %t8112 = call fastcc i64%t8111(i64 %t8107, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1968
else1967:
  %t8113 = call i64 @rt_car(i64 2)
  br label %merge1968
merge1968:
  %t8114 = phi i64 [ %t8112, %then1966 ], [ %t8113, %else1967 ]
  %t8115 = load i64, ptr @.sym.slot.572
  %t8116 = icmp eq i64 %t8115, 0
  br i1 %t8116, label %intern1969, label %interned1970
intern1969:
  %t8117 = call i64 @rt_intern(ptr @.str.sym.571)
  store i64 %t8117, ptr @.sym.slot.572
  br label %interned1970
interned1970:
  %t8118 = phi i64 [ %t8115, %merge1968 ], [ %t8117, %intern1969 ]
  %t8119 = load i64, ptr @"scheme.base:%check-output-port"
  call void @rt_check_callable(i64 %t8119)
  %t8120 = and i64 %t8119, -8
  %t8121 = inttoptr i64 %t8120 to ptr
  %t8122 = load i64, ptr %t8121
  %t8123 = inttoptr i64 %t8122 to ptr
  %t8124 = call fastcc i64%t8123(i64 %t8119, i64 2, i64 %t8114, i64 %t8118, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8125 = call i64 @rt_record_ref(i64 %t8124, i64 56)
  %t8126 = icmp ne i64 %t8125, 1
  br i1 %t8126, label %then1971, label %else1972
then1971:
  %t8127 = load i64, ptr @"scheme.base:%flush-binary-file"
  call void @rt_check_callable(i64 %t8127)
  %t8128 = and i64 %t8127, -8
  %t8129 = inttoptr i64 %t8128 to ptr
  %t8130 = load i64, ptr %t8129
  %t8131 = inttoptr i64 %t8130 to ptr
  %t8132 = musttail call fastcc i64 %t8131(i64 %t8127, i64 1, i64 %t8124, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8132
else1972:
  %t8133 = call i64 @rt_record_ref(i64 %t8124, i64 0)
  %t8134 = call i64 @rt_port_flush(i64 %t8133)
  ret i64 %t8134
}

define fastcc i64 @"scheme.base:code:close-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8138 = icmp eq i64 %argc, 1
  br i1 %t8138, label %argok1974, label %arityerr1973
arityerr1973:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.574)
  unreachable
argok1974:
  %t8139 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t8139)
  %t8140 = and i64 %t8139, -8
  %t8141 = inttoptr i64 %t8140 to ptr
  %t8142 = load i64, ptr %t8141
  %t8143 = inttoptr i64 %t8142 to ptr
  %t8144 = call fastcc i64%t8143(i64 %t8139, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8145 = call i64 @rt_not(i64 %t8144)
  %t8146 = icmp ne i64 %t8145, 1
  br i1 %t8146, label %then1975, label %else1976
then1975:
  %t8147 = load i64, ptr @.sym.slot.576
  %t8148 = icmp eq i64 %t8147, 0
  br i1 %t8148, label %intern1977, label %interned1978
intern1977:
  %t8149 = call i64 @rt_intern(ptr @.str.sym.575)
  store i64 %t8149, ptr @.sym.slot.576
  br label %interned1978
interned1978:
  %t8150 = phi i64 [ %t8147, %then1975 ], [ %t8149, %intern1977 ]
  %t8151 = call i64 @rt_make_string(ptr @.str.lit.577, i64 10)
  %t8152 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8152)
  %t8153 = and i64 %t8152, -8
  %t8154 = inttoptr i64 %t8153 to ptr
  %t8155 = load i64, ptr %t8154
  %t8156 = inttoptr i64 %t8155 to ptr
  %t8157 = musttail call fastcc i64 %t8156(i64 %t8152, i64 3, i64 %t8150, i64 %t8151, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8157
else1976:
  %t8158 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8159 = icmp ne i64 %t8158, 1
  br i1 %t8159, label %then1979, label %else1980
then1979:
  %t8160 = icmp ne i64 1, 1
  br i1 %t8160, label %then1981, label %else1982
then1981:
  ret i64 1
else1982:
  ret i64 17
else1980:
  %t8161 = call i64 @rt_record_ref(i64 %a0, i64 8)
  %t8162 = call i64 @rt_not(i64 %t8161)
  %t8163 = icmp ne i64 %t8162, 1
  br i1 %t8163, label %then1983, label %else1984
then1983:
  %t8164 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t8165 = icmp ne i64 %t8164, 1
  br i1 %t8165, label %then1986, label %else1987
then1986:
  %t8166 = load i64, ptr @"scheme.base:%flush-binary-file"
  call void @rt_check_callable(i64 %t8166)
  %t8167 = and i64 %t8166, -8
  %t8168 = inttoptr i64 %t8167 to ptr
  %t8169 = load i64, ptr %t8168
  %t8170 = inttoptr i64 %t8169 to ptr
  %t8171 = call fastcc i64%t8170(i64 %t8166, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1988
else1987:
  %t8172 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t8173 = call i64 @rt_port_close(i64 %t8172)
  br label %merge1988
merge1988:
  %t8174 = phi i64 [ %t8171, %then1986 ], [ %t8173, %else1987 ]
  br label %merge1985
else1984:
  br label %merge1985
merge1985:
  %t8175 = phi i64 [ %t8174, %merge1988 ], [ 17, %else1984 ]
  %t8176 = call i64 @rt_record_set(i64 %a0, i64 40, i64 257)
  %t8177 = icmp ne i64 1, 1
  br i1 %t8177, label %then1989, label %else1990
then1989:
  ret i64 1
else1990:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:close-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8181 = icmp eq i64 %argc, 1
  br i1 %t8181, label %argok1992, label %arityerr1991
arityerr1991:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.579)
  unreachable
argok1992:
  %t8182 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t8182)
  %t8183 = and i64 %t8182, -8
  %t8184 = inttoptr i64 %t8183 to ptr
  %t8185 = load i64, ptr %t8184
  %t8186 = inttoptr i64 %t8185 to ptr
  %t8187 = call fastcc i64%t8186(i64 %t8182, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8188 = icmp ne i64 %t8187, 1
  br i1 %t8188, label %then1993, label %else1994
then1993:
  %t8189 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t8189)
  %t8190 = and i64 %t8189, -8
  %t8191 = inttoptr i64 %t8190 to ptr
  %t8192 = load i64, ptr %t8191
  %t8193 = inttoptr i64 %t8192 to ptr
  %t8194 = musttail call fastcc i64 %t8193(i64 %t8189, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8194
else1994:
  %t8195 = load i64, ptr @.sym.slot.581
  %t8196 = icmp eq i64 %t8195, 0
  br i1 %t8196, label %intern1995, label %interned1996
intern1995:
  %t8197 = call i64 @rt_intern(ptr @.str.sym.580)
  store i64 %t8197, ptr @.sym.slot.581
  br label %interned1996
interned1996:
  %t8198 = phi i64 [ %t8195, %else1994 ], [ %t8197, %intern1995 ]
  %t8199 = call i64 @rt_make_string(ptr @.str.lit.582, i64 17)
  %t8200 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8200)
  %t8201 = and i64 %t8200, -8
  %t8202 = inttoptr i64 %t8201 to ptr
  %t8203 = load i64, ptr %t8202
  %t8204 = inttoptr i64 %t8203 to ptr
  %t8205 = musttail call fastcc i64 %t8204(i64 %t8200, i64 3, i64 %t8198, i64 %t8199, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8205
}

define fastcc i64 @"scheme.base:code:close-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8209 = icmp eq i64 %argc, 1
  br i1 %t8209, label %argok1998, label %arityerr1997
arityerr1997:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.584)
  unreachable
argok1998:
  %t8210 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8210)
  %t8211 = and i64 %t8210, -8
  %t8212 = inttoptr i64 %t8211 to ptr
  %t8213 = load i64, ptr %t8212
  %t8214 = inttoptr i64 %t8213 to ptr
  %t8215 = call fastcc i64%t8214(i64 %t8210, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8216 = icmp ne i64 %t8215, 1
  br i1 %t8216, label %then1999, label %else2000
then1999:
  %t8217 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t8217)
  %t8218 = and i64 %t8217, -8
  %t8219 = inttoptr i64 %t8218 to ptr
  %t8220 = load i64, ptr %t8219
  %t8221 = inttoptr i64 %t8220 to ptr
  %t8222 = musttail call fastcc i64 %t8221(i64 %t8217, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8222
else2000:
  %t8223 = load i64, ptr @.sym.slot.586
  %t8224 = icmp eq i64 %t8223, 0
  br i1 %t8224, label %intern2001, label %interned2002
intern2001:
  %t8225 = call i64 @rt_intern(ptr @.str.sym.585)
  store i64 %t8225, ptr @.sym.slot.586
  br label %interned2002
interned2002:
  %t8226 = phi i64 [ %t8223, %else2000 ], [ %t8225, %intern2001 ]
  %t8227 = call i64 @rt_make_string(ptr @.str.lit.587, i64 18)
  %t8228 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8228)
  %t8229 = and i64 %t8228, -8
  %t8230 = inttoptr i64 %t8229 to ptr
  %t8231 = load i64, ptr %t8230
  %t8232 = inttoptr i64 %t8231 to ptr
  %t8233 = musttail call fastcc i64 %t8232(i64 %t8228, i64 3, i64 %t8226, i64 %t8227, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8233
}

define fastcc i64 @"scheme.base:code:char-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8237 = icmp sge i64 %argc, 0
  br i1 %t8237, label %argok2004, label %arityerr2003
arityerr2003:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.589)
  unreachable
argok2004:
  %t8238 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8238
  %t8239 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8239
  %t8240 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8240
  %t8241 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8241
  %t8242 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8242
  %t8243 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8243
  %t8244 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8244
  %t8245 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8245
  %t8246 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t8247 = load i64, ptr @.sym.slot.591
  %t8248 = icmp eq i64 %t8247, 0
  br i1 %t8248, label %intern2005, label %interned2006
intern2005:
  %t8249 = call i64 @rt_intern(ptr @.str.sym.590)
  store i64 %t8249, ptr @.sym.slot.591
  br label %interned2006
interned2006:
  %t8250 = phi i64 [ %t8247, %argok2004 ], [ %t8249, %intern2005 ]
  %t8251 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8251)
  %t8252 = and i64 %t8251, -8
  %t8253 = inttoptr i64 %t8252 to ptr
  %t8254 = load i64, ptr %t8253
  %t8255 = inttoptr i64 %t8254 to ptr
  %t8256 = call fastcc i64%t8255(i64 %t8251, i64 2, i64 %t8246, i64 %t8250, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 257
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8257 = load i64, ptr @.sym.slot.591
  %t8258 = icmp eq i64 %t8257, 0
  br i1 %t8258, label %intern2007, label %interned2008
intern2007:
  %t8259 = call i64 @rt_intern(ptr @.str.sym.590)
  store i64 %t8259, ptr @.sym.slot.591
  br label %interned2008
interned2008:
  %t8260 = phi i64 [ %t8257, %entry ], [ %t8259, %intern2007 ]
  %t8261 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8261)
  %t8262 = and i64 %t8261, -8
  %t8263 = inttoptr i64 %t8262 to ptr
  %t8264 = load i64, ptr %t8263
  %t8265 = inttoptr i64 %t8264 to ptr
  %t8266 = call fastcc i64%t8265(i64 %t8261, i64 2, i64 2, i64 %t8260, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 257
}

define fastcc i64 @"scheme.base:code:u8-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8270 = icmp sge i64 %argc, 0
  br i1 %t8270, label %argok2010, label %arityerr2009
arityerr2009:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.593)
  unreachable
argok2010:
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
  %t8280 = load i64, ptr @.sym.slot.595
  %t8281 = icmp eq i64 %t8280, 0
  br i1 %t8281, label %intern2011, label %interned2012
intern2011:
  %t8282 = call i64 @rt_intern(ptr @.str.sym.594)
  store i64 %t8282, ptr @.sym.slot.595
  br label %interned2012
interned2012:
  %t8283 = phi i64 [ %t8280, %argok2010 ], [ %t8282, %intern2011 ]
  %t8284 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8284)
  %t8285 = and i64 %t8284, -8
  %t8286 = inttoptr i64 %t8285 to ptr
  %t8287 = load i64, ptr %t8286
  %t8288 = inttoptr i64 %t8287 to ptr
  %t8289 = call fastcc i64%t8288(i64 %t8284, i64 2, i64 %t8279, i64 %t8283, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 257
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cu8-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8290 = load i64, ptr @.sym.slot.595
  %t8291 = icmp eq i64 %t8290, 0
  br i1 %t8291, label %intern2013, label %interned2014
intern2013:
  %t8292 = call i64 @rt_intern(ptr @.str.sym.594)
  store i64 %t8292, ptr @.sym.slot.595
  br label %interned2014
interned2014:
  %t8293 = phi i64 [ %t8290, %entry ], [ %t8292, %intern2013 ]
  %t8294 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8294)
  %t8295 = and i64 %t8294, -8
  %t8296 = inttoptr i64 %t8295 to ptr
  %t8297 = load i64, ptr %t8296
  %t8298 = inttoptr i64 %t8297 to ptr
  %t8299 = call fastcc i64%t8298(i64 %t8294, i64 2, i64 2, i64 %t8293, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 257
}

define fastcc i64 @"scheme.base:code:%check-binary-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8303 = icmp eq i64 %argc, 3
  br i1 %t8303, label %argok2016, label %arityerr2015
arityerr2015:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.597)
  unreachable
argok2016:
  %t8304 = icmp ne i64 %a1, 1
  br i1 %t8304, label %then2017, label %else2018
then2017:
  %t8305 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t8305)
  %t8306 = and i64 %t8305, -8
  %t8307 = inttoptr i64 %t8306 to ptr
  %t8308 = load i64, ptr %t8307
  %t8309 = inttoptr i64 %t8308 to ptr
  %t8310 = call fastcc i64%t8309(i64 %t8305, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2019
else2018:
  %t8311 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8311)
  %t8312 = and i64 %t8311, -8
  %t8313 = inttoptr i64 %t8312 to ptr
  %t8314 = load i64, ptr %t8313
  %t8315 = inttoptr i64 %t8314 to ptr
  %t8316 = call fastcc i64%t8315(i64 %t8311, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2019
merge2019:
  %t8317 = phi i64 [ %t8310, %then2017 ], [ %t8316, %else2018 ]
  %t8318 = call i64 @rt_not(i64 %t8317)
  %t8319 = icmp ne i64 %t8318, 1
  br i1 %t8319, label %then2020, label %else2021
then2020:
  %t8320 = icmp ne i64 %a1, 1
  br i1 %t8320, label %then2022, label %else2023
then2022:
  %t8321 = call i64 @rt_make_string(ptr @.str.lit.598, i64 17)
  br label %merge2024
else2023:
  %t8322 = call i64 @rt_make_string(ptr @.str.lit.599, i64 18)
  br label %merge2024
merge2024:
  %t8323 = phi i64 [ %t8321, %then2022 ], [ %t8322, %else2023 ]
  %t8324 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8324)
  %t8325 = and i64 %t8324, -8
  %t8326 = inttoptr i64 %t8325 to ptr
  %t8327 = load i64, ptr %t8326
  %t8328 = inttoptr i64 %t8327 to ptr
  %t8329 = musttail call fastcc i64 %t8328(i64 %t8324, i64 3, i64 %a2, i64 %t8323, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8329
else2021:
  %t8330 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8331 = icmp ne i64 %t8330, 1
  br i1 %t8331, label %then2025, label %else2026
then2025:
  %t8332 = call i64 @rt_make_string(ptr @.str.lit.600, i64 14)
  %t8333 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8333)
  %t8334 = and i64 %t8333, -8
  %t8335 = inttoptr i64 %t8334 to ptr
  %t8336 = load i64, ptr %t8335
  %t8337 = inttoptr i64 %t8336 to ptr
  %t8338 = musttail call fastcc i64 %t8337(i64 %t8333, i64 3, i64 %a2, i64 %t8332, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8338
else2026:
  %t8339 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t8340 = icmp ne i64 %t8339, 1
  br i1 %t8340, label %then2027, label %else2028
then2027:
  ret i64 %a0
else2028:
  %t8341 = call i64 @rt_make_string(ptr @.str.lit.601, i64 44)
  %t8342 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8342)
  %t8343 = and i64 %t8342, -8
  %t8344 = inttoptr i64 %t8343 to ptr
  %t8345 = load i64, ptr %t8344
  %t8346 = inttoptr i64 %t8345 to ptr
  %t8347 = musttail call fastcc i64 %t8346(i64 %t8342, i64 3, i64 %a2, i64 %t8341, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8347
}

define fastcc i64 @"scheme.base:code:%binary-input-arg"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8351 = icmp eq i64 %argc, 2
  br i1 %t8351, label %argok2030, label %arityerr2029
arityerr2029:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.603)
  unreachable
argok2030:
  %t8352 = call i64 @rt_null_p(i64 %a0)
  %t8353 = icmp ne i64 %t8352, 1
  br i1 %t8353, label %then2031, label %else2032
then2031:
  %t8354 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8354)
  %t8355 = and i64 %t8354, -8
  %t8356 = inttoptr i64 %t8355 to ptr
  %t8357 = load i64, ptr %t8356
  %t8358 = inttoptr i64 %t8357 to ptr
  %t8359 = call fastcc i64%t8358(i64 %t8354, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2033
else2032:
  %t8360 = call i64 @rt_car(i64 %a0)
  br label %merge2033
merge2033:
  %t8361 = phi i64 [ %t8359, %then2031 ], [ %t8360, %else2032 ]
  %t8362 = load i64, ptr @"scheme.base:%check-binary-port"
  call void @rt_check_callable(i64 %t8362)
  %t8363 = and i64 %t8362, -8
  %t8364 = inttoptr i64 %t8363 to ptr
  %t8365 = load i64, ptr %t8364
  %t8366 = inttoptr i64 %t8365 to ptr
  %t8367 = musttail call fastcc i64 %t8366(i64 %t8362, i64 3, i64 %t8361, i64 257, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8367
}

define fastcc i64 @"scheme.base:code:%binary-output-arg"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8371 = icmp eq i64 %argc, 2
  br i1 %t8371, label %argok2035, label %arityerr2034
arityerr2034:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.605)
  unreachable
argok2035:
  %t8372 = call i64 @rt_null_p(i64 %a0)
  %t8373 = icmp ne i64 %t8372, 1
  br i1 %t8373, label %then2036, label %else2037
then2036:
  %t8374 = load i64, ptr @"scheme.base:current-output-port"
  call void @rt_check_callable(i64 %t8374)
  %t8375 = and i64 %t8374, -8
  %t8376 = inttoptr i64 %t8375 to ptr
  %t8377 = load i64, ptr %t8376
  %t8378 = inttoptr i64 %t8377 to ptr
  %t8379 = call fastcc i64%t8378(i64 %t8374, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2038
else2037:
  %t8380 = call i64 @rt_car(i64 %a0)
  br label %merge2038
merge2038:
  %t8381 = phi i64 [ %t8379, %then2036 ], [ %t8380, %else2037 ]
  %t8382 = load i64, ptr @"scheme.base:%check-binary-port"
  call void @rt_check_callable(i64 %t8382)
  %t8383 = and i64 %t8382, -8
  %t8384 = inttoptr i64 %t8383 to ptr
  %t8385 = load i64, ptr %t8384
  %t8386 = inttoptr i64 %t8385 to ptr
  %t8387 = musttail call fastcc i64 %t8386(i64 %t8382, i64 3, i64 %t8381, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8387
}

define fastcc i64 @"scheme.base:code:%byte-range"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8391 = icmp eq i64 %argc, 3
  br i1 %t8391, label %argok2040, label %arityerr2039
arityerr2039:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.607)
  unreachable
argok2040:
  %t8392 = call i64 @rt_bytevector_length(i64 %a1)
  %t8393 = call i64 @rt_pair_p(i64 %a2)
  %t8394 = icmp ne i64 %t8393, 1
  br i1 %t8394, label %then2041, label %else2042
then2041:
  %t8395 = call i64 @rt_cdr(i64 %a2)
  %t8396 = call i64 @rt_pair_p(i64 %t8395)
  br label %merge2043
else2042:
  br label %merge2043
merge2043:
  %t8397 = phi i64 [ %t8396, %then2041 ], [ 1, %else2042 ]
  %t8398 = icmp ne i64 %t8397, 1
  br i1 %t8398, label %then2044, label %else2045
then2044:
  %t8399 = load i64, ptr @"scheme.base:cadr"
  call void @rt_check_callable(i64 %t8399)
  %t8400 = and i64 %t8399, -8
  %t8401 = inttoptr i64 %t8400 to ptr
  %t8402 = load i64, ptr %t8401
  %t8403 = inttoptr i64 %t8402 to ptr
  %t8404 = call fastcc i64%t8403(i64 %t8399, i64 1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2046
else2045:
  br label %merge2046
merge2046:
  %t8405 = phi i64 [ %t8404, %then2044 ], [ 0, %else2045 ]
  %t8406 = call i64 @rt_pair_p(i64 %a2)
  %t8407 = icmp ne i64 %t8406, 1
  br i1 %t8407, label %then2047, label %else2048
then2047:
  %t8408 = call i64 @rt_cdr(i64 %a2)
  %t8409 = call i64 @rt_pair_p(i64 %t8408)
  %t8410 = icmp ne i64 %t8409, 1
  br i1 %t8410, label %then2050, label %else2051
then2050:
  %t8411 = load i64, ptr @"scheme.base:cddr"
  call void @rt_check_callable(i64 %t8411)
  %t8412 = and i64 %t8411, -8
  %t8413 = inttoptr i64 %t8412 to ptr
  %t8414 = load i64, ptr %t8413
  %t8415 = inttoptr i64 %t8414 to ptr
  %t8416 = call fastcc i64%t8415(i64 %t8411, i64 1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8417 = call i64 @rt_pair_p(i64 %t8416)
  br label %merge2052
else2051:
  br label %merge2052
merge2052:
  %t8418 = phi i64 [ %t8417, %then2050 ], [ 1, %else2051 ]
  br label %merge2049
else2048:
  br label %merge2049
merge2049:
  %t8419 = phi i64 [ %t8418, %merge2052 ], [ 1, %else2048 ]
  %t8420 = icmp ne i64 %t8419, 1
  br i1 %t8420, label %then2053, label %else2054
then2053:
  %t8421 = load i64, ptr @"emit.internal:caddr"
  %t8422 = call fastcc i64 @"emit.internal:code:caddr"(i64 %t8421, i64 1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2055
else2054:
  br label %merge2055
merge2055:
  %t8423 = phi i64 [ %t8422, %then2053 ], [ %t8392, %else2054 ]
  %t8424 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t8424)
  %t8425 = and i64 %t8424, -8
  %t8426 = inttoptr i64 %t8425 to ptr
  %t8427 = load i64, ptr %t8426
  %t8428 = inttoptr i64 %t8427 to ptr
  %t8429 = call fastcc i64%t8428(i64 %t8424, i64 1, i64 %t8405, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8430 = icmp ne i64 %t8429, 1
  br i1 %t8430, label %then2056, label %else2057
then2056:
  %t8431 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t8431)
  %t8432 = and i64 %t8431, -8
  %t8433 = inttoptr i64 %t8432 to ptr
  %t8434 = load i64, ptr %t8433
  %t8435 = inttoptr i64 %t8434 to ptr
  %t8436 = call fastcc i64%t8435(i64 %t8431, i64 1, i64 %t8423, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8437 = icmp ne i64 %t8436, 1
  br i1 %t8437, label %then2059, label %else2060
then2059:
  %t8438 = or i64 0, %t8405
  %t8439 = and i64 %t8438, 7
  %t8440 = icmp eq i64 %t8439, 0
  br i1 %t8440, label %fixfast2062, label %fixslow2063
fixfast2062:
  %t8441 = icmp slt i64 0, %t8405
  %t8442 = select i1 %t8441, i64 257, i64 1
  br label %fixmerge2064
fixslow2063:
  %t8443 = call i64 @rt_lt(i64 0, i64 %t8405)
  br label %fixmerge2064
fixmerge2064:
  %t8444 = phi i64 [ %t8442, %fixfast2062 ], [ %t8443, %fixslow2063 ]
  %t8445 = icmp ne i64 %t8444, 1
  br i1 %t8445, label %then2065, label %else2066
then2065:
  br label %merge2067
else2066:
  %t8446 = or i64 0, %t8405
  %t8447 = and i64 %t8446, 7
  %t8448 = icmp eq i64 %t8447, 0
  br i1 %t8448, label %fixfast2068, label %fixslow2069
fixfast2068:
  %t8449 = icmp eq i64 0, %t8405
  %t8450 = select i1 %t8449, i64 257, i64 1
  br label %fixmerge2070
fixslow2069:
  %t8451 = call i64 @rt_num_eq(i64 0, i64 %t8405)
  br label %fixmerge2070
fixmerge2070:
  %t8452 = phi i64 [ %t8450, %fixfast2068 ], [ %t8451, %fixslow2069 ]
  br label %merge2067
merge2067:
  %t8453 = phi i64 [ 257, %then2065 ], [ %t8452, %fixmerge2070 ]
  %t8454 = icmp ne i64 %t8453, 1
  br i1 %t8454, label %then2071, label %else2072
then2071:
  %t8455 = or i64 %t8405, %t8423
  %t8456 = and i64 %t8455, 7
  %t8457 = icmp eq i64 %t8456, 0
  br i1 %t8457, label %fixfast2074, label %fixslow2075
fixfast2074:
  %t8458 = icmp slt i64 %t8405, %t8423
  %t8459 = select i1 %t8458, i64 257, i64 1
  br label %fixmerge2076
fixslow2075:
  %t8460 = call i64 @rt_lt(i64 %t8405, i64 %t8423)
  br label %fixmerge2076
fixmerge2076:
  %t8461 = phi i64 [ %t8459, %fixfast2074 ], [ %t8460, %fixslow2075 ]
  %t8462 = icmp ne i64 %t8461, 1
  br i1 %t8462, label %then2077, label %else2078
then2077:
  br label %merge2079
else2078:
  %t8463 = or i64 %t8405, %t8423
  %t8464 = and i64 %t8463, 7
  %t8465 = icmp eq i64 %t8464, 0
  br i1 %t8465, label %fixfast2080, label %fixslow2081
fixfast2080:
  %t8466 = icmp eq i64 %t8405, %t8423
  %t8467 = select i1 %t8466, i64 257, i64 1
  br label %fixmerge2082
fixslow2081:
  %t8468 = call i64 @rt_num_eq(i64 %t8405, i64 %t8423)
  br label %fixmerge2082
fixmerge2082:
  %t8469 = phi i64 [ %t8467, %fixfast2080 ], [ %t8468, %fixslow2081 ]
  br label %merge2079
merge2079:
  %t8470 = phi i64 [ 257, %then2077 ], [ %t8469, %fixmerge2082 ]
  %t8471 = icmp ne i64 %t8470, 1
  br i1 %t8471, label %then2083, label %else2084
then2083:
  %t8472 = or i64 %t8423, %t8392
  %t8473 = and i64 %t8472, 7
  %t8474 = icmp eq i64 %t8473, 0
  br i1 %t8474, label %fixfast2086, label %fixslow2087
fixfast2086:
  %t8475 = icmp slt i64 %t8423, %t8392
  %t8476 = select i1 %t8475, i64 257, i64 1
  br label %fixmerge2088
fixslow2087:
  %t8477 = call i64 @rt_lt(i64 %t8423, i64 %t8392)
  br label %fixmerge2088
fixmerge2088:
  %t8478 = phi i64 [ %t8476, %fixfast2086 ], [ %t8477, %fixslow2087 ]
  %t8479 = icmp ne i64 %t8478, 1
  br i1 %t8479, label %then2089, label %else2090
then2089:
  br label %merge2091
else2090:
  %t8480 = or i64 %t8423, %t8392
  %t8481 = and i64 %t8480, 7
  %t8482 = icmp eq i64 %t8481, 0
  br i1 %t8482, label %fixfast2092, label %fixslow2093
fixfast2092:
  %t8483 = icmp eq i64 %t8423, %t8392
  %t8484 = select i1 %t8483, i64 257, i64 1
  br label %fixmerge2094
fixslow2093:
  %t8485 = call i64 @rt_num_eq(i64 %t8423, i64 %t8392)
  br label %fixmerge2094
fixmerge2094:
  %t8486 = phi i64 [ %t8484, %fixfast2092 ], [ %t8485, %fixslow2093 ]
  br label %merge2091
merge2091:
  %t8487 = phi i64 [ 257, %then2089 ], [ %t8486, %fixmerge2094 ]
  br label %merge2085
else2084:
  br label %merge2085
merge2085:
  %t8488 = phi i64 [ %t8487, %merge2091 ], [ 1, %else2084 ]
  br label %merge2073
else2072:
  br label %merge2073
merge2073:
  %t8489 = phi i64 [ %t8488, %merge2085 ], [ 1, %else2072 ]
  br label %merge2061
else2060:
  br label %merge2061
merge2061:
  %t8490 = phi i64 [ %t8489, %merge2073 ], [ 1, %else2060 ]
  br label %merge2058
else2057:
  br label %merge2058
merge2058:
  %t8491 = phi i64 [ %t8490, %merge2061 ], [ 1, %else2057 ]
  %t8492 = icmp ne i64 %t8491, 1
  br i1 %t8492, label %then2095, label %else2096
then2095:
  %t8493 = call i64 @rt_cons(i64 %t8405, i64 %t8423)
  ret i64 %t8493
else2096:
  %t8494 = call i64 @rt_make_string(ptr @.str.lit.608, i64 19)
  %t8495 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8495)
  %t8496 = and i64 %t8495, -8
  %t8497 = inttoptr i64 %t8496 to ptr
  %t8498 = load i64, ptr %t8497
  %t8499 = inttoptr i64 %t8498 to ptr
  %t8500 = musttail call fastcc i64 %t8499(i64 %t8495, i64 5, i64 %a0, i64 %t8494, i64 %t8405, i64 %t8423, i64 %t8392, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8500
}

define fastcc i64 @"scheme.base:code:open-input-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8504 = icmp eq i64 %argc, 1
  br i1 %t8504, label %argok2098, label %arityerr2097
arityerr2097:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.610)
  unreachable
argok2098:
  %t8505 = call i64 @rt_bytevector_p(i64 %a0)
  %t8506 = icmp ne i64 %t8505, 1
  br i1 %t8506, label %then2099, label %else2100
then2099:
  %t8507 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t8507)
  %t8508 = and i64 %t8507, -8
  %t8509 = inttoptr i64 %t8508 to ptr
  %t8510 = load i64, ptr %t8509
  %t8511 = inttoptr i64 %t8510 to ptr
  %t8512 = call fastcc i64%t8511(i64 %t8507, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8513 = load i64, ptr @"emit.internal:%make-binary-port"
  %t8514 = musttail call fastcc i64 @"emit.internal:code:%make-binary-port"(i64 %t8513, i64 4, i64 257, i64 %t8512, i64 0, i64 257, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8514
else2100:
  %t8515 = load i64, ptr @.sym.slot.612
  %t8516 = icmp eq i64 %t8515, 0
  br i1 %t8516, label %intern2101, label %interned2102
intern2101:
  %t8517 = call i64 @rt_intern(ptr @.str.sym.611)
  store i64 %t8517, ptr @.sym.slot.612
  br label %interned2102
interned2102:
  %t8518 = phi i64 [ %t8515, %else2100 ], [ %t8517, %intern2101 ]
  %t8519 = call i64 @rt_make_string(ptr @.str.lit.613, i64 16)
  %t8520 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8520)
  %t8521 = and i64 %t8520, -8
  %t8522 = inttoptr i64 %t8521 to ptr
  %t8523 = load i64, ptr %t8522
  %t8524 = inttoptr i64 %t8523 to ptr
  %t8525 = musttail call fastcc i64 %t8524(i64 %t8520, i64 3, i64 %t8518, i64 %t8519, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8525
}

define fastcc i64 @"scheme.base:code:open-output-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8529 = icmp eq i64 %argc, 0
  br i1 %t8529, label %argok2104, label %arityerr2103
arityerr2103:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.615)
  unreachable
argok2104:
  %t8530 = call i64 @rt_make_bytevector(i64 128, i64 0)
  %t8531 = load i64, ptr @"emit.internal:%make-binary-port"
  %t8532 = musttail call fastcc i64 @"emit.internal:code:%make-binary-port"(i64 %t8531, i64 4, i64 1, i64 %t8530, i64 0, i64 257, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8532
}

define fastcc i64 @"scheme.base:code:get-output-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8536 = icmp eq i64 %argc, 1
  br i1 %t8536, label %argok2106, label %arityerr2105
arityerr2105:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.617)
  unreachable
argok2106:
  %t8537 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8537)
  %t8538 = and i64 %t8537, -8
  %t8539 = inttoptr i64 %t8538 to ptr
  %t8540 = load i64, ptr %t8539
  %t8541 = inttoptr i64 %t8540 to ptr
  %t8542 = call fastcc i64%t8541(i64 %t8537, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8543 = icmp ne i64 %t8542, 1
  br i1 %t8543, label %then2107, label %else2108
then2107:
  %t8544 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t8545 = icmp ne i64 %t8544, 1
  br i1 %t8545, label %then2110, label %else2111
then2110:
  %t8546 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t8547 = call i64 @rt_eq_p(i64 %t8546, i64 257)
  br label %merge2112
else2111:
  br label %merge2112
merge2112:
  %t8548 = phi i64 [ %t8547, %then2110 ], [ 1, %else2111 ]
  br label %merge2109
else2108:
  br label %merge2109
merge2109:
  %t8549 = phi i64 [ %t8548, %merge2112 ], [ 1, %else2108 ]
  %t8550 = icmp ne i64 %t8549, 1
  br i1 %t8550, label %then2113, label %else2114
then2113:
  %t8551 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t8552 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t8553 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t8553)
  %t8554 = and i64 %t8553, -8
  %t8555 = inttoptr i64 %t8554 to ptr
  %t8556 = load i64, ptr %t8555
  %t8557 = inttoptr i64 %t8556 to ptr
  %t8558 = musttail call fastcc i64 %t8557(i64 %t8553, i64 3, i64 %t8551, i64 0, i64 %t8552, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8558
else2114:
  %t8559 = load i64, ptr @.sym.slot.619
  %t8560 = icmp eq i64 %t8559, 0
  br i1 %t8560, label %intern2115, label %interned2116
intern2115:
  %t8561 = call i64 @rt_intern(ptr @.str.sym.618)
  store i64 %t8561, ptr @.sym.slot.619
  br label %interned2116
interned2116:
  %t8562 = phi i64 [ %t8559, %else2114 ], [ %t8561, %intern2115 ]
  %t8563 = call i64 @rt_make_string(ptr @.str.lit.620, i64 29)
  %t8564 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8564)
  %t8565 = and i64 %t8564, -8
  %t8566 = inttoptr i64 %t8565 to ptr
  %t8567 = load i64, ptr %t8566
  %t8568 = inttoptr i64 %t8567 to ptr
  %t8569 = musttail call fastcc i64 %t8568(i64 %t8564, i64 3, i64 %t8562, i64 %t8563, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8569
}

define fastcc i64 @"scheme.base:code:%byte-at-eof?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8573 = icmp eq i64 %argc, 1
  br i1 %t8573, label %argok2118, label %arityerr2117
arityerr2117:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.622)
  unreachable
argok2118:
  %t8574 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t8575 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t8576 = call i64 @rt_bytevector_length(i64 %t8575)
  %t8577 = or i64 %t8576, %t8574
  %t8578 = and i64 %t8577, 7
  %t8579 = icmp eq i64 %t8578, 0
  br i1 %t8579, label %fixfast2119, label %fixslow2120
fixfast2119:
  %t8580 = icmp slt i64 %t8576, %t8574
  %t8581 = select i1 %t8580, i64 257, i64 1
  br label %fixmerge2121
fixslow2120:
  %t8582 = call i64 @rt_lt(i64 %t8576, i64 %t8574)
  br label %fixmerge2121
fixmerge2121:
  %t8583 = phi i64 [ %t8581, %fixfast2119 ], [ %t8582, %fixslow2120 ]
  %t8584 = icmp ne i64 %t8583, 1
  br i1 %t8584, label %then2122, label %else2123
then2122:
  ret i64 257
else2123:
  %t8585 = or i64 %t8574, %t8576
  %t8586 = and i64 %t8585, 7
  %t8587 = icmp eq i64 %t8586, 0
  br i1 %t8587, label %fixfast2124, label %fixslow2125
fixfast2124:
  %t8588 = icmp eq i64 %t8574, %t8576
  %t8589 = select i1 %t8588, i64 257, i64 1
  br label %fixmerge2126
fixslow2125:
  %t8590 = call i64 @rt_num_eq(i64 %t8574, i64 %t8576)
  br label %fixmerge2126
fixmerge2126:
  %t8591 = phi i64 [ %t8589, %fixfast2124 ], [ %t8590, %fixslow2125 ]
  ret i64 %t8591
}

define fastcc i64 @"scheme.base:code:read-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8595 = icmp sge i64 %argc, 0
  br i1 %t8595, label %argok2128, label %arityerr2127
arityerr2127:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.624)
  unreachable
argok2128:
  %t8596 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8596
  %t8597 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8597
  %t8598 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8598
  %t8599 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8599
  %t8600 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8600
  %t8601 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8601
  %t8602 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8602
  %t8603 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8603
  %t8604 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t8605 = load i64, ptr @.sym.slot.626
  %t8606 = icmp eq i64 %t8605, 0
  br i1 %t8606, label %intern2129, label %interned2130
intern2129:
  %t8607 = call i64 @rt_intern(ptr @.str.sym.625)
  store i64 %t8607, ptr @.sym.slot.626
  br label %interned2130
interned2130:
  %t8608 = phi i64 [ %t8605, %argok2128 ], [ %t8607, %intern2129 ]
  %t8609 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8609)
  %t8610 = and i64 %t8609, -8
  %t8611 = inttoptr i64 %t8610 to ptr
  %t8612 = load i64, ptr %t8611
  %t8613 = inttoptr i64 %t8612 to ptr
  %t8614 = call fastcc i64%t8613(i64 %t8609, i64 2, i64 %t8604, i64 %t8608, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8615 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8615)
  %t8616 = and i64 %t8615, -8
  %t8617 = inttoptr i64 %t8616 to ptr
  %t8618 = load i64, ptr %t8617
  %t8619 = inttoptr i64 %t8618 to ptr
  %t8620 = call fastcc i64%t8619(i64 %t8615, i64 1, i64 %t8614, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8621 = icmp ne i64 %t8620, 1
  br i1 %t8621, label %then2131, label %else2132
then2131:
  %t8622 = call i64 @rt_eof_object()
  ret i64 %t8622
else2132:
  %t8623 = call i64 @rt_record_ref(i64 %t8614, i64 24)
  %t8624 = or i64 %t8623, 8
  %t8625 = and i64 %t8624, 7
  %t8626 = icmp eq i64 %t8625, 0
  br i1 %t8626, label %fixfast2133, label %fixslow2134
fixfast2133:
  %t8627 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8623, i64 8)
  %t8628 = extractvalue {i64, i1} %t8627, 0
  %t8629 = extractvalue {i64, i1} %t8627, 1
  br i1 %t8629, label %fixslow2134, label %fixmerge2135
fixslow2134:
  %t8630 = call i64 @rt_add(i64 %t8623, i64 8)
  br label %fixmerge2135
fixmerge2135:
  %t8631 = phi i64 [ %t8628, %fixfast2133 ], [ %t8630, %fixslow2134 ]
  %t8632 = call i64 @rt_record_set(i64 %t8614, i64 24, i64 %t8631)
  %t8633 = call i64 @rt_record_ref(i64 %t8614, i64 16)
  %t8634 = call i64 @rt_bytevector_u8_ref(i64 %t8633, i64 %t8623)
  ret i64 %t8634
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8635 = load i64, ptr @.sym.slot.626
  %t8636 = icmp eq i64 %t8635, 0
  br i1 %t8636, label %intern2136, label %interned2137
intern2136:
  %t8637 = call i64 @rt_intern(ptr @.str.sym.625)
  store i64 %t8637, ptr @.sym.slot.626
  br label %interned2137
interned2137:
  %t8638 = phi i64 [ %t8635, %entry ], [ %t8637, %intern2136 ]
  %t8639 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8639)
  %t8640 = and i64 %t8639, -8
  %t8641 = inttoptr i64 %t8640 to ptr
  %t8642 = load i64, ptr %t8641
  %t8643 = inttoptr i64 %t8642 to ptr
  %t8644 = call fastcc i64%t8643(i64 %t8639, i64 2, i64 2, i64 %t8638, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8645 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8645)
  %t8646 = and i64 %t8645, -8
  %t8647 = inttoptr i64 %t8646 to ptr
  %t8648 = load i64, ptr %t8647
  %t8649 = inttoptr i64 %t8648 to ptr
  %t8650 = call fastcc i64%t8649(i64 %t8645, i64 1, i64 %t8644, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8651 = icmp ne i64 %t8650, 1
  br i1 %t8651, label %then2138, label %else2139
then2138:
  %t8652 = call i64 @rt_eof_object()
  ret i64 %t8652
else2139:
  %t8653 = call i64 @rt_record_ref(i64 %t8644, i64 24)
  %t8654 = or i64 %t8653, 8
  %t8655 = and i64 %t8654, 7
  %t8656 = icmp eq i64 %t8655, 0
  br i1 %t8656, label %fixfast2140, label %fixslow2141
fixfast2140:
  %t8657 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8653, i64 8)
  %t8658 = extractvalue {i64, i1} %t8657, 0
  %t8659 = extractvalue {i64, i1} %t8657, 1
  br i1 %t8659, label %fixslow2141, label %fixmerge2142
fixslow2141:
  %t8660 = call i64 @rt_add(i64 %t8653, i64 8)
  br label %fixmerge2142
fixmerge2142:
  %t8661 = phi i64 [ %t8658, %fixfast2140 ], [ %t8660, %fixslow2141 ]
  %t8662 = call i64 @rt_record_set(i64 %t8644, i64 24, i64 %t8661)
  %t8663 = call i64 @rt_record_ref(i64 %t8644, i64 16)
  %t8664 = call i64 @rt_bytevector_u8_ref(i64 %t8663, i64 %t8653)
  ret i64 %t8664
}

define fastcc i64 @"scheme.base:code:peek-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8668 = icmp sge i64 %argc, 0
  br i1 %t8668, label %argok2144, label %arityerr2143
arityerr2143:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.628)
  unreachable
argok2144:
  %t8669 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8669
  %t8670 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8670
  %t8671 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8671
  %t8672 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8672
  %t8673 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8673
  %t8674 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8674
  %t8675 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8675
  %t8676 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8676
  %t8677 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t8678 = load i64, ptr @.sym.slot.630
  %t8679 = icmp eq i64 %t8678, 0
  br i1 %t8679, label %intern2145, label %interned2146
intern2145:
  %t8680 = call i64 @rt_intern(ptr @.str.sym.629)
  store i64 %t8680, ptr @.sym.slot.630
  br label %interned2146
interned2146:
  %t8681 = phi i64 [ %t8678, %argok2144 ], [ %t8680, %intern2145 ]
  %t8682 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8682)
  %t8683 = and i64 %t8682, -8
  %t8684 = inttoptr i64 %t8683 to ptr
  %t8685 = load i64, ptr %t8684
  %t8686 = inttoptr i64 %t8685 to ptr
  %t8687 = call fastcc i64%t8686(i64 %t8682, i64 2, i64 %t8677, i64 %t8681, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8688 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8688)
  %t8689 = and i64 %t8688, -8
  %t8690 = inttoptr i64 %t8689 to ptr
  %t8691 = load i64, ptr %t8690
  %t8692 = inttoptr i64 %t8691 to ptr
  %t8693 = call fastcc i64%t8692(i64 %t8688, i64 1, i64 %t8687, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8694 = icmp ne i64 %t8693, 1
  br i1 %t8694, label %then2147, label %else2148
then2147:
  %t8695 = call i64 @rt_eof_object()
  ret i64 %t8695
else2148:
  %t8696 = call i64 @rt_record_ref(i64 %t8687, i64 16)
  %t8697 = call i64 @rt_record_ref(i64 %t8687, i64 24)
  %t8698 = call i64 @rt_bytevector_u8_ref(i64 %t8696, i64 %t8697)
  ret i64 %t8698
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cpeek-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8699 = load i64, ptr @.sym.slot.630
  %t8700 = icmp eq i64 %t8699, 0
  br i1 %t8700, label %intern2149, label %interned2150
intern2149:
  %t8701 = call i64 @rt_intern(ptr @.str.sym.629)
  store i64 %t8701, ptr @.sym.slot.630
  br label %interned2150
interned2150:
  %t8702 = phi i64 [ %t8699, %entry ], [ %t8701, %intern2149 ]
  %t8703 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8703)
  %t8704 = and i64 %t8703, -8
  %t8705 = inttoptr i64 %t8704 to ptr
  %t8706 = load i64, ptr %t8705
  %t8707 = inttoptr i64 %t8706 to ptr
  %t8708 = call fastcc i64%t8707(i64 %t8703, i64 2, i64 2, i64 %t8702, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8709 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8709)
  %t8710 = and i64 %t8709, -8
  %t8711 = inttoptr i64 %t8710 to ptr
  %t8712 = load i64, ptr %t8711
  %t8713 = inttoptr i64 %t8712 to ptr
  %t8714 = call fastcc i64%t8713(i64 %t8709, i64 1, i64 %t8708, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8715 = icmp ne i64 %t8714, 1
  br i1 %t8715, label %then2151, label %else2152
then2151:
  %t8716 = call i64 @rt_eof_object()
  ret i64 %t8716
else2152:
  %t8717 = call i64 @rt_record_ref(i64 %t8708, i64 16)
  %t8718 = call i64 @rt_record_ref(i64 %t8708, i64 24)
  %t8719 = call i64 @rt_bytevector_u8_ref(i64 %t8717, i64 %t8718)
  ret i64 %t8719
}

define fastcc i64 @"scheme.base:code:read-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8723 = icmp sge i64 %argc, 1
  br i1 %t8723, label %argok2154, label %arityerr2153
arityerr2153:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.632)
  unreachable
argok2154:
  %t8724 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8724
  %t8725 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8725
  %t8726 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8726
  %t8727 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8727
  %t8728 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8728
  %t8729 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8729
  %t8730 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8730
  %t8731 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8731
  %t8732 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t8733 = load i64, ptr @.sym.slot.634
  %t8734 = icmp eq i64 %t8733, 0
  br i1 %t8734, label %intern2155, label %interned2156
intern2155:
  %t8735 = call i64 @rt_intern(ptr @.str.sym.633)
  store i64 %t8735, ptr @.sym.slot.634
  br label %interned2156
interned2156:
  %t8736 = phi i64 [ %t8733, %argok2154 ], [ %t8735, %intern2155 ]
  %t8737 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8737)
  %t8738 = and i64 %t8737, -8
  %t8739 = inttoptr i64 %t8738 to ptr
  %t8740 = load i64, ptr %t8739
  %t8741 = inttoptr i64 %t8740 to ptr
  %t8742 = call fastcc i64%t8741(i64 %t8737, i64 2, i64 %t8732, i64 %t8736, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8743 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8743)
  %t8744 = and i64 %t8743, -8
  %t8745 = inttoptr i64 %t8744 to ptr
  %t8746 = load i64, ptr %t8745
  %t8747 = inttoptr i64 %t8746 to ptr
  %t8748 = call fastcc i64%t8747(i64 %t8743, i64 1, i64 %t8742, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8749 = icmp ne i64 %t8748, 1
  br i1 %t8749, label %then2157, label %else2158
then2157:
  %t8750 = call i64 @rt_eof_object()
  ret i64 %t8750
else2158:
  %t8751 = call i64 @rt_record_ref(i64 %t8742, i64 16)
  %t8752 = call i64 @rt_record_ref(i64 %t8742, i64 24)
  %t8753 = or i64 %t8752, %a0
  %t8754 = and i64 %t8753, 7
  %t8755 = icmp eq i64 %t8754, 0
  br i1 %t8755, label %fixfast2159, label %fixslow2160
fixfast2159:
  %t8756 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8752, i64 %a0)
  %t8757 = extractvalue {i64, i1} %t8756, 0
  %t8758 = extractvalue {i64, i1} %t8756, 1
  br i1 %t8758, label %fixslow2160, label %fixmerge2161
fixslow2160:
  %t8759 = call i64 @rt_add(i64 %t8752, i64 %a0)
  br label %fixmerge2161
fixmerge2161:
  %t8760 = phi i64 [ %t8757, %fixfast2159 ], [ %t8759, %fixslow2160 ]
  %t8761 = call i64 @rt_bytevector_length(i64 %t8751)
  %t8762 = load i64, ptr @"scheme.base:min"
  call void @rt_check_callable(i64 %t8762)
  %t8763 = and i64 %t8762, -8
  %t8764 = inttoptr i64 %t8763 to ptr
  %t8765 = load i64, ptr %t8764
  %t8766 = inttoptr i64 %t8765 to ptr
  %t8767 = call fastcc i64%t8766(i64 %t8762, i64 2, i64 %t8760, i64 %t8761, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8768 = call i64 @rt_record_set(i64 %t8742, i64 24, i64 %t8767)
  %t8769 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t8769)
  %t8770 = and i64 %t8769, -8
  %t8771 = inttoptr i64 %t8770 to ptr
  %t8772 = load i64, ptr %t8771
  %t8773 = inttoptr i64 %t8772 to ptr
  %t8774 = musttail call fastcc i64 %t8773(i64 %t8769, i64 3, i64 %t8751, i64 %t8752, i64 %t8767, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8774
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8775 = load i64, ptr @.sym.slot.634
  %t8776 = icmp eq i64 %t8775, 0
  br i1 %t8776, label %intern2162, label %interned2163
intern2162:
  %t8777 = call i64 @rt_intern(ptr @.str.sym.633)
  store i64 %t8777, ptr @.sym.slot.634
  br label %interned2163
interned2163:
  %t8778 = phi i64 [ %t8775, %entry ], [ %t8777, %intern2162 ]
  %t8779 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8779)
  %t8780 = and i64 %t8779, -8
  %t8781 = inttoptr i64 %t8780 to ptr
  %t8782 = load i64, ptr %t8781
  %t8783 = inttoptr i64 %t8782 to ptr
  %t8784 = call fastcc i64%t8783(i64 %t8779, i64 2, i64 2, i64 %t8778, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8785 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8785)
  %t8786 = and i64 %t8785, -8
  %t8787 = inttoptr i64 %t8786 to ptr
  %t8788 = load i64, ptr %t8787
  %t8789 = inttoptr i64 %t8788 to ptr
  %t8790 = call fastcc i64%t8789(i64 %t8785, i64 1, i64 %t8784, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8791 = icmp ne i64 %t8790, 1
  br i1 %t8791, label %then2164, label %else2165
then2164:
  %t8792 = call i64 @rt_eof_object()
  ret i64 %t8792
else2165:
  %t8793 = call i64 @rt_record_ref(i64 %t8784, i64 16)
  %t8794 = call i64 @rt_record_ref(i64 %t8784, i64 24)
  %t8795 = or i64 %t8794, %a0
  %t8796 = and i64 %t8795, 7
  %t8797 = icmp eq i64 %t8796, 0
  br i1 %t8797, label %fixfast2166, label %fixslow2167
fixfast2166:
  %t8798 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8794, i64 %a0)
  %t8799 = extractvalue {i64, i1} %t8798, 0
  %t8800 = extractvalue {i64, i1} %t8798, 1
  br i1 %t8800, label %fixslow2167, label %fixmerge2168
fixslow2167:
  %t8801 = call i64 @rt_add(i64 %t8794, i64 %a0)
  br label %fixmerge2168
fixmerge2168:
  %t8802 = phi i64 [ %t8799, %fixfast2166 ], [ %t8801, %fixslow2167 ]
  %t8803 = call i64 @rt_bytevector_length(i64 %t8793)
  %t8804 = load i64, ptr @"scheme.base:min"
  call void @rt_check_callable(i64 %t8804)
  %t8805 = and i64 %t8804, -8
  %t8806 = inttoptr i64 %t8805 to ptr
  %t8807 = load i64, ptr %t8806
  %t8808 = inttoptr i64 %t8807 to ptr
  %t8809 = call fastcc i64%t8808(i64 %t8804, i64 2, i64 %t8802, i64 %t8803, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8810 = call i64 @rt_record_set(i64 %t8784, i64 24, i64 %t8809)
  %t8811 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t8811)
  %t8812 = and i64 %t8811, -8
  %t8813 = inttoptr i64 %t8812 to ptr
  %t8814 = load i64, ptr %t8813
  %t8815 = inttoptr i64 %t8814 to ptr
  %t8816 = musttail call fastcc i64 %t8815(i64 %t8811, i64 3, i64 %t8793, i64 %t8794, i64 %t8809, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8816
}

define fastcc i64 @"scheme.base:code:read-bytevector!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8820 = icmp sge i64 %argc, 1
  br i1 %t8820, label %argok2170, label %arityerr2169
arityerr2169:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.636)
  unreachable
argok2170:
  %t8821 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8821
  %t8822 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8822
  %t8823 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8823
  %t8824 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8824
  %t8825 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8825
  %t8826 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8826
  %t8827 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8827
  %t8828 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8828
  %t8829 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t8830 = call i64 @rt_pair_p(i64 %t8829)
  %t8831 = icmp ne i64 %t8830, 1
  br i1 %t8831, label %then2171, label %else2172
then2171:
  %t8832 = call i64 @rt_car(i64 %t8829)
  %t8833 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t8833)
  %t8834 = and i64 %t8833, -8
  %t8835 = inttoptr i64 %t8834 to ptr
  %t8836 = load i64, ptr %t8835
  %t8837 = inttoptr i64 %t8836 to ptr
  %t8838 = call fastcc i64%t8837(i64 %t8833, i64 1, i64 %t8832, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2173
else2172:
  br label %merge2173
merge2173:
  %t8839 = phi i64 [ %t8838, %then2171 ], [ 2, %else2172 ]
  %t8840 = load i64, ptr @.sym.slot.638
  %t8841 = icmp eq i64 %t8840, 0
  br i1 %t8841, label %intern2174, label %interned2175
intern2174:
  %t8842 = call i64 @rt_intern(ptr @.str.sym.637)
  store i64 %t8842, ptr @.sym.slot.638
  br label %interned2175
interned2175:
  %t8843 = phi i64 [ %t8840, %merge2173 ], [ %t8842, %intern2174 ]
  %t8844 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8844)
  %t8845 = and i64 %t8844, -8
  %t8846 = inttoptr i64 %t8845 to ptr
  %t8847 = load i64, ptr %t8846
  %t8848 = inttoptr i64 %t8847 to ptr
  %t8849 = call fastcc i64%t8848(i64 %t8844, i64 2, i64 %t8839, i64 %t8843, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8850 = load i64, ptr @.sym.slot.638
  %t8851 = icmp eq i64 %t8850, 0
  br i1 %t8851, label %intern2176, label %interned2177
intern2176:
  %t8852 = call i64 @rt_intern(ptr @.str.sym.637)
  store i64 %t8852, ptr @.sym.slot.638
  br label %interned2177
interned2177:
  %t8853 = phi i64 [ %t8850, %interned2175 ], [ %t8852, %intern2176 ]
  %t8854 = load i64, ptr @"scheme.base:%byte-range"
  call void @rt_check_callable(i64 %t8854)
  %t8855 = and i64 %t8854, -8
  %t8856 = inttoptr i64 %t8855 to ptr
  %t8857 = load i64, ptr %t8856
  %t8858 = inttoptr i64 %t8857 to ptr
  %t8859 = call fastcc i64%t8858(i64 %t8854, i64 3, i64 %t8853, i64 %a0, i64 %t8829, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8860 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8860)
  %t8861 = and i64 %t8860, -8
  %t8862 = inttoptr i64 %t8861 to ptr
  %t8863 = load i64, ptr %t8862
  %t8864 = inttoptr i64 %t8863 to ptr
  %t8865 = call fastcc i64%t8864(i64 %t8860, i64 1, i64 %t8849, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8866 = icmp ne i64 %t8865, 1
  br i1 %t8866, label %then2178, label %else2179
then2178:
  %t8867 = call i64 @rt_car(i64 %t8859)
  %t8868 = call i64 @rt_cdr(i64 %t8859)
  %t8869 = or i64 %t8867, %t8868
  %t8870 = and i64 %t8869, 7
  %t8871 = icmp eq i64 %t8870, 0
  br i1 %t8871, label %fixfast2181, label %fixslow2182
fixfast2181:
  %t8872 = icmp slt i64 %t8867, %t8868
  %t8873 = select i1 %t8872, i64 257, i64 1
  br label %fixmerge2183
fixslow2182:
  %t8874 = call i64 @rt_lt(i64 %t8867, i64 %t8868)
  br label %fixmerge2183
fixmerge2183:
  %t8875 = phi i64 [ %t8873, %fixfast2181 ], [ %t8874, %fixslow2182 ]
  br label %merge2180
else2179:
  br label %merge2180
merge2180:
  %t8876 = phi i64 [ %t8875, %fixmerge2183 ], [ 1, %else2179 ]
  %t8877 = icmp ne i64 %t8876, 1
  br i1 %t8877, label %then2184, label %else2185
then2184:
  %t8878 = call i64 @rt_eof_object()
  ret i64 %t8878
else2185:
  %t8879 = call i64 @rt_record_ref(i64 %t8849, i64 16)
  %t8880 = call i64 @rt_record_ref(i64 %t8849, i64 24)
  %t8881 = call i64 @rt_cdr(i64 %t8859)
  %t8882 = call i64 @rt_car(i64 %t8859)
  %t8883 = or i64 %t8881, %t8882
  %t8884 = and i64 %t8883, 7
  %t8885 = icmp eq i64 %t8884, 0
  br i1 %t8885, label %fixfast2186, label %fixslow2187
fixfast2186:
  %t8886 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t8881, i64 %t8882)
  %t8887 = extractvalue {i64, i1} %t8886, 0
  %t8888 = extractvalue {i64, i1} %t8886, 1
  br i1 %t8888, label %fixslow2187, label %fixmerge2188
fixslow2187:
  %t8889 = call i64 @rt_sub(i64 %t8881, i64 %t8882)
  br label %fixmerge2188
fixmerge2188:
  %t8890 = phi i64 [ %t8887, %fixfast2186 ], [ %t8889, %fixslow2187 ]
  %t8891 = call i64 @rt_bytevector_length(i64 %t8879)
  %t8892 = or i64 %t8891, %t8880
  %t8893 = and i64 %t8892, 7
  %t8894 = icmp eq i64 %t8893, 0
  br i1 %t8894, label %fixfast2189, label %fixslow2190
fixfast2189:
  %t8895 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t8891, i64 %t8880)
  %t8896 = extractvalue {i64, i1} %t8895, 0
  %t8897 = extractvalue {i64, i1} %t8895, 1
  br i1 %t8897, label %fixslow2190, label %fixmerge2191
fixslow2190:
  %t8898 = call i64 @rt_sub(i64 %t8891, i64 %t8880)
  br label %fixmerge2191
fixmerge2191:
  %t8899 = phi i64 [ %t8896, %fixfast2189 ], [ %t8898, %fixslow2190 ]
  %t8900 = load i64, ptr @"scheme.base:min"
  call void @rt_check_callable(i64 %t8900)
  %t8901 = and i64 %t8900, -8
  %t8902 = inttoptr i64 %t8901 to ptr
  %t8903 = load i64, ptr %t8902
  %t8904 = inttoptr i64 %t8903 to ptr
  %t8905 = call fastcc i64%t8904(i64 %t8900, i64 2, i64 %t8890, i64 %t8899, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8906 = call i64 @rt_car(i64 %t8859)
  %t8907 = or i64 %t8880, %t8905
  %t8908 = and i64 %t8907, 7
  %t8909 = icmp eq i64 %t8908, 0
  br i1 %t8909, label %fixfast2192, label %fixslow2193
fixfast2192:
  %t8910 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8880, i64 %t8905)
  %t8911 = extractvalue {i64, i1} %t8910, 0
  %t8912 = extractvalue {i64, i1} %t8910, 1
  br i1 %t8912, label %fixslow2193, label %fixmerge2194
fixslow2193:
  %t8913 = call i64 @rt_add(i64 %t8880, i64 %t8905)
  br label %fixmerge2194
fixmerge2194:
  %t8914 = phi i64 [ %t8911, %fixfast2192 ], [ %t8913, %fixslow2193 ]
  %t8915 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t8915)
  %t8916 = and i64 %t8915, -8
  %t8917 = inttoptr i64 %t8916 to ptr
  %t8918 = load i64, ptr %t8917
  %t8919 = inttoptr i64 %t8918 to ptr
  %t8920 = call fastcc i64%t8919(i64 %t8915, i64 5, i64 %a0, i64 %t8906, i64 %t8879, i64 %t8880, i64 %t8914, i64 0, i64 0, i64 0, ptr null)
  %t8921 = or i64 %t8880, %t8905
  %t8922 = and i64 %t8921, 7
  %t8923 = icmp eq i64 %t8922, 0
  br i1 %t8923, label %fixfast2195, label %fixslow2196
fixfast2195:
  %t8924 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8880, i64 %t8905)
  %t8925 = extractvalue {i64, i1} %t8924, 0
  %t8926 = extractvalue {i64, i1} %t8924, 1
  br i1 %t8926, label %fixslow2196, label %fixmerge2197
fixslow2196:
  %t8927 = call i64 @rt_add(i64 %t8880, i64 %t8905)
  br label %fixmerge2197
fixmerge2197:
  %t8928 = phi i64 [ %t8925, %fixfast2195 ], [ %t8927, %fixslow2196 ]
  %t8929 = call i64 @rt_record_set(i64 %t8849, i64 24, i64 %t8928)
  ret i64 %t8905
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-bytevector!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8930 = call i64 @rt_pair_p(i64 2)
  %t8931 = icmp ne i64 %t8930, 1
  br i1 %t8931, label %then2198, label %else2199
then2198:
  %t8932 = call i64 @rt_car(i64 2)
  %t8933 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t8933)
  %t8934 = and i64 %t8933, -8
  %t8935 = inttoptr i64 %t8934 to ptr
  %t8936 = load i64, ptr %t8935
  %t8937 = inttoptr i64 %t8936 to ptr
  %t8938 = call fastcc i64%t8937(i64 %t8933, i64 1, i64 %t8932, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2200
else2199:
  br label %merge2200
merge2200:
  %t8939 = phi i64 [ %t8938, %then2198 ], [ 2, %else2199 ]
  %t8940 = load i64, ptr @.sym.slot.638
  %t8941 = icmp eq i64 %t8940, 0
  br i1 %t8941, label %intern2201, label %interned2202
intern2201:
  %t8942 = call i64 @rt_intern(ptr @.str.sym.637)
  store i64 %t8942, ptr @.sym.slot.638
  br label %interned2202
interned2202:
  %t8943 = phi i64 [ %t8940, %merge2200 ], [ %t8942, %intern2201 ]
  %t8944 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8944)
  %t8945 = and i64 %t8944, -8
  %t8946 = inttoptr i64 %t8945 to ptr
  %t8947 = load i64, ptr %t8946
  %t8948 = inttoptr i64 %t8947 to ptr
  %t8949 = call fastcc i64%t8948(i64 %t8944, i64 2, i64 %t8939, i64 %t8943, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8950 = load i64, ptr @.sym.slot.638
  %t8951 = icmp eq i64 %t8950, 0
  br i1 %t8951, label %intern2203, label %interned2204
intern2203:
  %t8952 = call i64 @rt_intern(ptr @.str.sym.637)
  store i64 %t8952, ptr @.sym.slot.638
  br label %interned2204
interned2204:
  %t8953 = phi i64 [ %t8950, %interned2202 ], [ %t8952, %intern2203 ]
  %t8954 = load i64, ptr @"scheme.base:%byte-range"
  call void @rt_check_callable(i64 %t8954)
  %t8955 = and i64 %t8954, -8
  %t8956 = inttoptr i64 %t8955 to ptr
  %t8957 = load i64, ptr %t8956
  %t8958 = inttoptr i64 %t8957 to ptr
  %t8959 = call fastcc i64%t8958(i64 %t8954, i64 3, i64 %t8953, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8960 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8960)
  %t8961 = and i64 %t8960, -8
  %t8962 = inttoptr i64 %t8961 to ptr
  %t8963 = load i64, ptr %t8962
  %t8964 = inttoptr i64 %t8963 to ptr
  %t8965 = call fastcc i64%t8964(i64 %t8960, i64 1, i64 %t8949, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8966 = icmp ne i64 %t8965, 1
  br i1 %t8966, label %then2205, label %else2206
then2205:
  %t8967 = call i64 @rt_car(i64 %t8959)
  %t8968 = call i64 @rt_cdr(i64 %t8959)
  %t8969 = or i64 %t8967, %t8968
  %t8970 = and i64 %t8969, 7
  %t8971 = icmp eq i64 %t8970, 0
  br i1 %t8971, label %fixfast2208, label %fixslow2209
fixfast2208:
  %t8972 = icmp slt i64 %t8967, %t8968
  %t8973 = select i1 %t8972, i64 257, i64 1
  br label %fixmerge2210
fixslow2209:
  %t8974 = call i64 @rt_lt(i64 %t8967, i64 %t8968)
  br label %fixmerge2210
fixmerge2210:
  %t8975 = phi i64 [ %t8973, %fixfast2208 ], [ %t8974, %fixslow2209 ]
  br label %merge2207
else2206:
  br label %merge2207
merge2207:
  %t8976 = phi i64 [ %t8975, %fixmerge2210 ], [ 1, %else2206 ]
  %t8977 = icmp ne i64 %t8976, 1
  br i1 %t8977, label %then2211, label %else2212
then2211:
  %t8978 = call i64 @rt_eof_object()
  ret i64 %t8978
else2212:
  %t8979 = call i64 @rt_record_ref(i64 %t8949, i64 16)
  %t8980 = call i64 @rt_record_ref(i64 %t8949, i64 24)
  %t8981 = call i64 @rt_cdr(i64 %t8959)
  %t8982 = call i64 @rt_car(i64 %t8959)
  %t8983 = or i64 %t8981, %t8982
  %t8984 = and i64 %t8983, 7
  %t8985 = icmp eq i64 %t8984, 0
  br i1 %t8985, label %fixfast2213, label %fixslow2214
fixfast2213:
  %t8986 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t8981, i64 %t8982)
  %t8987 = extractvalue {i64, i1} %t8986, 0
  %t8988 = extractvalue {i64, i1} %t8986, 1
  br i1 %t8988, label %fixslow2214, label %fixmerge2215
fixslow2214:
  %t8989 = call i64 @rt_sub(i64 %t8981, i64 %t8982)
  br label %fixmerge2215
fixmerge2215:
  %t8990 = phi i64 [ %t8987, %fixfast2213 ], [ %t8989, %fixslow2214 ]
  %t8991 = call i64 @rt_bytevector_length(i64 %t8979)
  %t8992 = or i64 %t8991, %t8980
  %t8993 = and i64 %t8992, 7
  %t8994 = icmp eq i64 %t8993, 0
  br i1 %t8994, label %fixfast2216, label %fixslow2217
fixfast2216:
  %t8995 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t8991, i64 %t8980)
  %t8996 = extractvalue {i64, i1} %t8995, 0
  %t8997 = extractvalue {i64, i1} %t8995, 1
  br i1 %t8997, label %fixslow2217, label %fixmerge2218
fixslow2217:
  %t8998 = call i64 @rt_sub(i64 %t8991, i64 %t8980)
  br label %fixmerge2218
fixmerge2218:
  %t8999 = phi i64 [ %t8996, %fixfast2216 ], [ %t8998, %fixslow2217 ]
  %t9000 = load i64, ptr @"scheme.base:min"
  call void @rt_check_callable(i64 %t9000)
  %t9001 = and i64 %t9000, -8
  %t9002 = inttoptr i64 %t9001 to ptr
  %t9003 = load i64, ptr %t9002
  %t9004 = inttoptr i64 %t9003 to ptr
  %t9005 = call fastcc i64%t9004(i64 %t9000, i64 2, i64 %t8990, i64 %t8999, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9006 = call i64 @rt_car(i64 %t8959)
  %t9007 = or i64 %t8980, %t9005
  %t9008 = and i64 %t9007, 7
  %t9009 = icmp eq i64 %t9008, 0
  br i1 %t9009, label %fixfast2219, label %fixslow2220
fixfast2219:
  %t9010 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8980, i64 %t9005)
  %t9011 = extractvalue {i64, i1} %t9010, 0
  %t9012 = extractvalue {i64, i1} %t9010, 1
  br i1 %t9012, label %fixslow2220, label %fixmerge2221
fixslow2220:
  %t9013 = call i64 @rt_add(i64 %t8980, i64 %t9005)
  br label %fixmerge2221
fixmerge2221:
  %t9014 = phi i64 [ %t9011, %fixfast2219 ], [ %t9013, %fixslow2220 ]
  %t9015 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t9015)
  %t9016 = and i64 %t9015, -8
  %t9017 = inttoptr i64 %t9016 to ptr
  %t9018 = load i64, ptr %t9017
  %t9019 = inttoptr i64 %t9018 to ptr
  %t9020 = call fastcc i64%t9019(i64 %t9015, i64 5, i64 %a0, i64 %t9006, i64 %t8979, i64 %t8980, i64 %t9014, i64 0, i64 0, i64 0, ptr null)
  %t9021 = or i64 %t8980, %t9005
  %t9022 = and i64 %t9021, 7
  %t9023 = icmp eq i64 %t9022, 0
  br i1 %t9023, label %fixfast2222, label %fixslow2223
fixfast2222:
  %t9024 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8980, i64 %t9005)
  %t9025 = extractvalue {i64, i1} %t9024, 0
  %t9026 = extractvalue {i64, i1} %t9024, 1
  br i1 %t9026, label %fixslow2223, label %fixmerge2224
fixslow2223:
  %t9027 = call i64 @rt_add(i64 %t8980, i64 %t9005)
  br label %fixmerge2224
fixmerge2224:
  %t9028 = phi i64 [ %t9025, %fixfast2222 ], [ %t9027, %fixslow2223 ]
  %t9029 = call i64 @rt_record_set(i64 %t8949, i64 24, i64 %t9028)
  ret i64 %t9005
}

define fastcc i64 @"scheme.base:code:%byte-reserve!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9033 = icmp eq i64 %argc, 2
  br i1 %t9033, label %argok2226, label %arityerr2225
arityerr2225:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.640)
  unreachable
argok2226:
  %t9034 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t9035 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t9036 = or i64 %t9035, %a1
  %t9037 = and i64 %t9036, 7
  %t9038 = icmp eq i64 %t9037, 0
  br i1 %t9038, label %fixfast2227, label %fixslow2228
fixfast2227:
  %t9039 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9035, i64 %a1)
  %t9040 = extractvalue {i64, i1} %t9039, 0
  %t9041 = extractvalue {i64, i1} %t9039, 1
  br i1 %t9041, label %fixslow2228, label %fixmerge2229
fixslow2228:
  %t9042 = call i64 @rt_add(i64 %t9035, i64 %a1)
  br label %fixmerge2229
fixmerge2229:
  %t9043 = phi i64 [ %t9040, %fixfast2227 ], [ %t9042, %fixslow2228 ]
  %t9044 = call i64 @rt_bytevector_length(i64 %t9034)
  %t9045 = or i64 %t9044, %t9043
  %t9046 = and i64 %t9045, 7
  %t9047 = icmp eq i64 %t9046, 0
  br i1 %t9047, label %fixfast2230, label %fixslow2231
fixfast2230:
  %t9048 = icmp slt i64 %t9044, %t9043
  %t9049 = select i1 %t9048, i64 257, i64 1
  br label %fixmerge2232
fixslow2231:
  %t9050 = call i64 @rt_lt(i64 %t9044, i64 %t9043)
  br label %fixmerge2232
fixmerge2232:
  %t9051 = phi i64 [ %t9049, %fixfast2230 ], [ %t9050, %fixslow2231 ]
  %t9052 = icmp ne i64 %t9051, 1
  br i1 %t9052, label %then2233, label %else2234
then2233:
  %t9053 = call i64 @rt_bytevector_length(i64 %t9034)
  %t9054 = or i64 16, %t9053
  %t9055 = and i64 %t9054, 7
  %t9056 = icmp eq i64 %t9055, 0
  br i1 %t9056, label %fixfast2235, label %fixslow2236
fixfast2235:
  %t9057 = ashr i64 16, 3
  %t9058 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t9057, i64 %t9053)
  %t9059 = extractvalue {i64, i1} %t9058, 0
  %t9060 = extractvalue {i64, i1} %t9058, 1
  br i1 %t9060, label %fixslow2236, label %fixmerge2237
fixslow2236:
  %t9061 = call i64 @rt_mul(i64 16, i64 %t9053)
  br label %fixmerge2237
fixmerge2237:
  %t9062 = phi i64 [ %t9059, %fixfast2235 ], [ %t9061, %fixslow2236 ]
  %t9063 = load i64, ptr @"scheme.base:max"
  call void @rt_check_callable(i64 %t9063)
  %t9064 = and i64 %t9063, -8
  %t9065 = inttoptr i64 %t9064 to ptr
  %t9066 = load i64, ptr %t9065
  %t9067 = inttoptr i64 %t9066 to ptr
  %t9068 = call fastcc i64%t9067(i64 %t9063, i64 2, i64 %t9043, i64 %t9062, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9069 = call i64 @rt_make_bytevector(i64 %t9068, i64 0)
  %t9070 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t9070)
  %t9071 = and i64 %t9070, -8
  %t9072 = inttoptr i64 %t9071 to ptr
  %t9073 = load i64, ptr %t9072
  %t9074 = inttoptr i64 %t9073 to ptr
  %t9075 = call fastcc i64%t9074(i64 %t9070, i64 5, i64 %t9069, i64 0, i64 %t9034, i64 0, i64 %t9035, i64 0, i64 0, i64 0, ptr null)
  %t9076 = call i64 @rt_record_set(i64 %a0, i64 16, i64 %t9069)
  ret i64 %t9076
else2234:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:write-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9080 = icmp sge i64 %argc, 1
  br i1 %t9080, label %argok2239, label %arityerr2238
arityerr2238:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.642)
  unreachable
argok2239:
  %t9081 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9081
  %t9082 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9082
  %t9083 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9083
  %t9084 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9084
  %t9085 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9085
  %t9086 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9086
  %t9087 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9087
  %t9088 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9088
  %t9089 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t9090 = load i64, ptr @.sym.slot.644
  %t9091 = icmp eq i64 %t9090, 0
  br i1 %t9091, label %intern2240, label %interned2241
intern2240:
  %t9092 = call i64 @rt_intern(ptr @.str.sym.643)
  store i64 %t9092, ptr @.sym.slot.644
  br label %interned2241
interned2241:
  %t9093 = phi i64 [ %t9090, %argok2239 ], [ %t9092, %intern2240 ]
  %t9094 = load i64, ptr @"scheme.base:%binary-output-arg"
  call void @rt_check_callable(i64 %t9094)
  %t9095 = and i64 %t9094, -8
  %t9096 = inttoptr i64 %t9095 to ptr
  %t9097 = load i64, ptr %t9096
  %t9098 = inttoptr i64 %t9097 to ptr
  %t9099 = call fastcc i64%t9098(i64 %t9094, i64 2, i64 %t9089, i64 %t9093, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9100 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t9100)
  %t9101 = and i64 %t9100, -8
  %t9102 = inttoptr i64 %t9101 to ptr
  %t9103 = load i64, ptr %t9102
  %t9104 = inttoptr i64 %t9103 to ptr
  %t9105 = call fastcc i64%t9104(i64 %t9100, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9106 = icmp ne i64 %t9105, 1
  br i1 %t9106, label %then2242, label %else2243
then2242:
  %t9107 = or i64 0, %a0
  %t9108 = and i64 %t9107, 7
  %t9109 = icmp eq i64 %t9108, 0
  br i1 %t9109, label %fixfast2245, label %fixslow2246
fixfast2245:
  %t9110 = icmp slt i64 0, %a0
  %t9111 = select i1 %t9110, i64 257, i64 1
  br label %fixmerge2247
fixslow2246:
  %t9112 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge2247
fixmerge2247:
  %t9113 = phi i64 [ %t9111, %fixfast2245 ], [ %t9112, %fixslow2246 ]
  %t9114 = icmp ne i64 %t9113, 1
  br i1 %t9114, label %then2248, label %else2249
then2248:
  br label %merge2250
else2249:
  %t9115 = or i64 0, %a0
  %t9116 = and i64 %t9115, 7
  %t9117 = icmp eq i64 %t9116, 0
  br i1 %t9117, label %fixfast2251, label %fixslow2252
fixfast2251:
  %t9118 = icmp eq i64 0, %a0
  %t9119 = select i1 %t9118, i64 257, i64 1
  br label %fixmerge2253
fixslow2252:
  %t9120 = call i64 @rt_num_eq(i64 0, i64 %a0)
  br label %fixmerge2253
fixmerge2253:
  %t9121 = phi i64 [ %t9119, %fixfast2251 ], [ %t9120, %fixslow2252 ]
  br label %merge2250
merge2250:
  %t9122 = phi i64 [ 257, %then2248 ], [ %t9121, %fixmerge2253 ]
  %t9123 = icmp ne i64 %t9122, 1
  br i1 %t9123, label %then2254, label %else2255
then2254:
  %t9124 = or i64 %a0, 2040
  %t9125 = and i64 %t9124, 7
  %t9126 = icmp eq i64 %t9125, 0
  br i1 %t9126, label %fixfast2257, label %fixslow2258
fixfast2257:
  %t9127 = icmp slt i64 %a0, 2040
  %t9128 = select i1 %t9127, i64 257, i64 1
  br label %fixmerge2259
fixslow2258:
  %t9129 = call i64 @rt_lt(i64 %a0, i64 2040)
  br label %fixmerge2259
fixmerge2259:
  %t9130 = phi i64 [ %t9128, %fixfast2257 ], [ %t9129, %fixslow2258 ]
  %t9131 = icmp ne i64 %t9130, 1
  br i1 %t9131, label %then2260, label %else2261
then2260:
  br label %merge2262
else2261:
  %t9132 = or i64 %a0, 2040
  %t9133 = and i64 %t9132, 7
  %t9134 = icmp eq i64 %t9133, 0
  br i1 %t9134, label %fixfast2263, label %fixslow2264
fixfast2263:
  %t9135 = icmp eq i64 %a0, 2040
  %t9136 = select i1 %t9135, i64 257, i64 1
  br label %fixmerge2265
fixslow2264:
  %t9137 = call i64 @rt_num_eq(i64 %a0, i64 2040)
  br label %fixmerge2265
fixmerge2265:
  %t9138 = phi i64 [ %t9136, %fixfast2263 ], [ %t9137, %fixslow2264 ]
  br label %merge2262
merge2262:
  %t9139 = phi i64 [ 257, %then2260 ], [ %t9138, %fixmerge2265 ]
  br label %merge2256
else2255:
  br label %merge2256
merge2256:
  %t9140 = phi i64 [ %t9139, %merge2262 ], [ 1, %else2255 ]
  br label %merge2244
else2243:
  br label %merge2244
merge2244:
  %t9141 = phi i64 [ %t9140, %merge2256 ], [ 1, %else2243 ]
  %t9142 = call i64 @rt_not(i64 %t9141)
  %t9143 = icmp ne i64 %t9142, 1
  br i1 %t9143, label %then2266, label %else2267
then2266:
  %t9144 = load i64, ptr @.sym.slot.644
  %t9145 = icmp eq i64 %t9144, 0
  br i1 %t9145, label %intern2269, label %interned2270
intern2269:
  %t9146 = call i64 @rt_intern(ptr @.str.sym.643)
  store i64 %t9146, ptr @.sym.slot.644
  br label %interned2270
interned2270:
  %t9147 = phi i64 [ %t9144, %then2266 ], [ %t9146, %intern2269 ]
  %t9148 = call i64 @rt_make_string(ptr @.str.lit.645, i64 10)
  %t9149 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9149)
  %t9150 = and i64 %t9149, -8
  %t9151 = inttoptr i64 %t9150 to ptr
  %t9152 = load i64, ptr %t9151
  %t9153 = inttoptr i64 %t9152 to ptr
  %t9154 = call fastcc i64%t9153(i64 %t9149, i64 3, i64 %t9147, i64 %t9148, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2268
else2267:
  br label %merge2268
merge2268:
  %t9155 = phi i64 [ %t9154, %interned2270 ], [ 17, %else2267 ]
  %t9156 = load i64, ptr @"scheme.base:%byte-reserve!"
  call void @rt_check_callable(i64 %t9156)
  %t9157 = and i64 %t9156, -8
  %t9158 = inttoptr i64 %t9157 to ptr
  %t9159 = load i64, ptr %t9158
  %t9160 = inttoptr i64 %t9159 to ptr
  %t9161 = call fastcc i64%t9160(i64 %t9156, i64 2, i64 %t9099, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9162 = call i64 @rt_record_ref(i64 %t9099, i64 16)
  %t9163 = call i64 @rt_record_ref(i64 %t9099, i64 24)
  %t9164 = call i64 @rt_bytevector_u8_set(i64 %t9162, i64 %t9163, i64 %a0)
  %t9165 = call i64 @rt_record_ref(i64 %t9099, i64 24)
  %t9166 = or i64 %t9165, 8
  %t9167 = and i64 %t9166, 7
  %t9168 = icmp eq i64 %t9167, 0
  br i1 %t9168, label %fixfast2271, label %fixslow2272
fixfast2271:
  %t9169 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9165, i64 8)
  %t9170 = extractvalue {i64, i1} %t9169, 0
  %t9171 = extractvalue {i64, i1} %t9169, 1
  br i1 %t9171, label %fixslow2272, label %fixmerge2273
fixslow2272:
  %t9172 = call i64 @rt_add(i64 %t9165, i64 8)
  br label %fixmerge2273
fixmerge2273:
  %t9173 = phi i64 [ %t9170, %fixfast2271 ], [ %t9172, %fixslow2272 ]
  %t9174 = call i64 @rt_record_set(i64 %t9099, i64 24, i64 %t9173)
  ret i64 %t9174
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cwrite-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9175 = load i64, ptr @.sym.slot.644
  %t9176 = icmp eq i64 %t9175, 0
  br i1 %t9176, label %intern2274, label %interned2275
intern2274:
  %t9177 = call i64 @rt_intern(ptr @.str.sym.643)
  store i64 %t9177, ptr @.sym.slot.644
  br label %interned2275
interned2275:
  %t9178 = phi i64 [ %t9175, %entry ], [ %t9177, %intern2274 ]
  %t9179 = load i64, ptr @"scheme.base:%binary-output-arg"
  call void @rt_check_callable(i64 %t9179)
  %t9180 = and i64 %t9179, -8
  %t9181 = inttoptr i64 %t9180 to ptr
  %t9182 = load i64, ptr %t9181
  %t9183 = inttoptr i64 %t9182 to ptr
  %t9184 = call fastcc i64%t9183(i64 %t9179, i64 2, i64 2, i64 %t9178, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9185 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t9185)
  %t9186 = and i64 %t9185, -8
  %t9187 = inttoptr i64 %t9186 to ptr
  %t9188 = load i64, ptr %t9187
  %t9189 = inttoptr i64 %t9188 to ptr
  %t9190 = call fastcc i64%t9189(i64 %t9185, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9191 = icmp ne i64 %t9190, 1
  br i1 %t9191, label %then2276, label %else2277
then2276:
  %t9192 = or i64 0, %a0
  %t9193 = and i64 %t9192, 7
  %t9194 = icmp eq i64 %t9193, 0
  br i1 %t9194, label %fixfast2279, label %fixslow2280
fixfast2279:
  %t9195 = icmp slt i64 0, %a0
  %t9196 = select i1 %t9195, i64 257, i64 1
  br label %fixmerge2281
fixslow2280:
  %t9197 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge2281
fixmerge2281:
  %t9198 = phi i64 [ %t9196, %fixfast2279 ], [ %t9197, %fixslow2280 ]
  %t9199 = icmp ne i64 %t9198, 1
  br i1 %t9199, label %then2282, label %else2283
then2282:
  br label %merge2284
else2283:
  %t9200 = or i64 0, %a0
  %t9201 = and i64 %t9200, 7
  %t9202 = icmp eq i64 %t9201, 0
  br i1 %t9202, label %fixfast2285, label %fixslow2286
fixfast2285:
  %t9203 = icmp eq i64 0, %a0
  %t9204 = select i1 %t9203, i64 257, i64 1
  br label %fixmerge2287
fixslow2286:
  %t9205 = call i64 @rt_num_eq(i64 0, i64 %a0)
  br label %fixmerge2287
fixmerge2287:
  %t9206 = phi i64 [ %t9204, %fixfast2285 ], [ %t9205, %fixslow2286 ]
  br label %merge2284
merge2284:
  %t9207 = phi i64 [ 257, %then2282 ], [ %t9206, %fixmerge2287 ]
  %t9208 = icmp ne i64 %t9207, 1
  br i1 %t9208, label %then2288, label %else2289
then2288:
  %t9209 = or i64 %a0, 2040
  %t9210 = and i64 %t9209, 7
  %t9211 = icmp eq i64 %t9210, 0
  br i1 %t9211, label %fixfast2291, label %fixslow2292
fixfast2291:
  %t9212 = icmp slt i64 %a0, 2040
  %t9213 = select i1 %t9212, i64 257, i64 1
  br label %fixmerge2293
fixslow2292:
  %t9214 = call i64 @rt_lt(i64 %a0, i64 2040)
  br label %fixmerge2293
fixmerge2293:
  %t9215 = phi i64 [ %t9213, %fixfast2291 ], [ %t9214, %fixslow2292 ]
  %t9216 = icmp ne i64 %t9215, 1
  br i1 %t9216, label %then2294, label %else2295
then2294:
  br label %merge2296
else2295:
  %t9217 = or i64 %a0, 2040
  %t9218 = and i64 %t9217, 7
  %t9219 = icmp eq i64 %t9218, 0
  br i1 %t9219, label %fixfast2297, label %fixslow2298
fixfast2297:
  %t9220 = icmp eq i64 %a0, 2040
  %t9221 = select i1 %t9220, i64 257, i64 1
  br label %fixmerge2299
fixslow2298:
  %t9222 = call i64 @rt_num_eq(i64 %a0, i64 2040)
  br label %fixmerge2299
fixmerge2299:
  %t9223 = phi i64 [ %t9221, %fixfast2297 ], [ %t9222, %fixslow2298 ]
  br label %merge2296
merge2296:
  %t9224 = phi i64 [ 257, %then2294 ], [ %t9223, %fixmerge2299 ]
  br label %merge2290
else2289:
  br label %merge2290
merge2290:
  %t9225 = phi i64 [ %t9224, %merge2296 ], [ 1, %else2289 ]
  br label %merge2278
else2277:
  br label %merge2278
merge2278:
  %t9226 = phi i64 [ %t9225, %merge2290 ], [ 1, %else2277 ]
  %t9227 = call i64 @rt_not(i64 %t9226)
  %t9228 = icmp ne i64 %t9227, 1
  br i1 %t9228, label %then2300, label %else2301
then2300:
  %t9229 = load i64, ptr @.sym.slot.644
  %t9230 = icmp eq i64 %t9229, 0
  br i1 %t9230, label %intern2303, label %interned2304
intern2303:
  %t9231 = call i64 @rt_intern(ptr @.str.sym.643)
  store i64 %t9231, ptr @.sym.slot.644
  br label %interned2304
interned2304:
  %t9232 = phi i64 [ %t9229, %then2300 ], [ %t9231, %intern2303 ]
  %t9233 = call i64 @rt_make_string(ptr @.str.lit.646, i64 10)
  %t9234 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9234)
  %t9235 = and i64 %t9234, -8
  %t9236 = inttoptr i64 %t9235 to ptr
  %t9237 = load i64, ptr %t9236
  %t9238 = inttoptr i64 %t9237 to ptr
  %t9239 = call fastcc i64%t9238(i64 %t9234, i64 3, i64 %t9232, i64 %t9233, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2302
else2301:
  br label %merge2302
merge2302:
  %t9240 = phi i64 [ %t9239, %interned2304 ], [ 17, %else2301 ]
  %t9241 = load i64, ptr @"scheme.base:%byte-reserve!"
  call void @rt_check_callable(i64 %t9241)
  %t9242 = and i64 %t9241, -8
  %t9243 = inttoptr i64 %t9242 to ptr
  %t9244 = load i64, ptr %t9243
  %t9245 = inttoptr i64 %t9244 to ptr
  %t9246 = call fastcc i64%t9245(i64 %t9241, i64 2, i64 %t9184, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9247 = call i64 @rt_record_ref(i64 %t9184, i64 16)
  %t9248 = call i64 @rt_record_ref(i64 %t9184, i64 24)
  %t9249 = call i64 @rt_bytevector_u8_set(i64 %t9247, i64 %t9248, i64 %a0)
  %t9250 = call i64 @rt_record_ref(i64 %t9184, i64 24)
  %t9251 = or i64 %t9250, 8
  %t9252 = and i64 %t9251, 7
  %t9253 = icmp eq i64 %t9252, 0
  br i1 %t9253, label %fixfast2305, label %fixslow2306
fixfast2305:
  %t9254 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9250, i64 8)
  %t9255 = extractvalue {i64, i1} %t9254, 0
  %t9256 = extractvalue {i64, i1} %t9254, 1
  br i1 %t9256, label %fixslow2306, label %fixmerge2307
fixslow2306:
  %t9257 = call i64 @rt_add(i64 %t9250, i64 8)
  br label %fixmerge2307
fixmerge2307:
  %t9258 = phi i64 [ %t9255, %fixfast2305 ], [ %t9257, %fixslow2306 ]
  %t9259 = call i64 @rt_record_set(i64 %t9184, i64 24, i64 %t9258)
  ret i64 %t9259
}

define fastcc i64 @"scheme.base:code:write-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9263 = icmp sge i64 %argc, 1
  br i1 %t9263, label %argok2309, label %arityerr2308
arityerr2308:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.648)
  unreachable
argok2309:
  %t9264 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9264
  %t9265 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9265
  %t9266 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9266
  %t9267 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9267
  %t9268 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9268
  %t9269 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9269
  %t9270 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9270
  %t9271 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9271
  %t9272 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t9273 = call i64 @rt_pair_p(i64 %t9272)
  %t9274 = icmp ne i64 %t9273, 1
  br i1 %t9274, label %then2310, label %else2311
then2310:
  %t9275 = call i64 @rt_car(i64 %t9272)
  %t9276 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t9276)
  %t9277 = and i64 %t9276, -8
  %t9278 = inttoptr i64 %t9277 to ptr
  %t9279 = load i64, ptr %t9278
  %t9280 = inttoptr i64 %t9279 to ptr
  %t9281 = call fastcc i64%t9280(i64 %t9276, i64 1, i64 %t9275, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2312
else2311:
  br label %merge2312
merge2312:
  %t9282 = phi i64 [ %t9281, %then2310 ], [ 2, %else2311 ]
  %t9283 = load i64, ptr @.sym.slot.650
  %t9284 = icmp eq i64 %t9283, 0
  br i1 %t9284, label %intern2313, label %interned2314
intern2313:
  %t9285 = call i64 @rt_intern(ptr @.str.sym.649)
  store i64 %t9285, ptr @.sym.slot.650
  br label %interned2314
interned2314:
  %t9286 = phi i64 [ %t9283, %merge2312 ], [ %t9285, %intern2313 ]
  %t9287 = load i64, ptr @"scheme.base:%binary-output-arg"
  call void @rt_check_callable(i64 %t9287)
  %t9288 = and i64 %t9287, -8
  %t9289 = inttoptr i64 %t9288 to ptr
  %t9290 = load i64, ptr %t9289
  %t9291 = inttoptr i64 %t9290 to ptr
  %t9292 = call fastcc i64%t9291(i64 %t9287, i64 2, i64 %t9282, i64 %t9286, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9293 = load i64, ptr @.sym.slot.650
  %t9294 = icmp eq i64 %t9293, 0
  br i1 %t9294, label %intern2315, label %interned2316
intern2315:
  %t9295 = call i64 @rt_intern(ptr @.str.sym.649)
  store i64 %t9295, ptr @.sym.slot.650
  br label %interned2316
interned2316:
  %t9296 = phi i64 [ %t9293, %interned2314 ], [ %t9295, %intern2315 ]
  %t9297 = load i64, ptr @"scheme.base:%byte-range"
  call void @rt_check_callable(i64 %t9297)
  %t9298 = and i64 %t9297, -8
  %t9299 = inttoptr i64 %t9298 to ptr
  %t9300 = load i64, ptr %t9299
  %t9301 = inttoptr i64 %t9300 to ptr
  %t9302 = call fastcc i64%t9301(i64 %t9297, i64 3, i64 %t9296, i64 %a0, i64 %t9272, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9303 = call i64 @rt_cdr(i64 %t9302)
  %t9304 = call i64 @rt_car(i64 %t9302)
  %t9305 = or i64 %t9303, %t9304
  %t9306 = and i64 %t9305, 7
  %t9307 = icmp eq i64 %t9306, 0
  br i1 %t9307, label %fixfast2317, label %fixslow2318
fixfast2317:
  %t9308 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t9303, i64 %t9304)
  %t9309 = extractvalue {i64, i1} %t9308, 0
  %t9310 = extractvalue {i64, i1} %t9308, 1
  br i1 %t9310, label %fixslow2318, label %fixmerge2319
fixslow2318:
  %t9311 = call i64 @rt_sub(i64 %t9303, i64 %t9304)
  br label %fixmerge2319
fixmerge2319:
  %t9312 = phi i64 [ %t9309, %fixfast2317 ], [ %t9311, %fixslow2318 ]
  %t9313 = load i64, ptr @"scheme.base:%byte-reserve!"
  call void @rt_check_callable(i64 %t9313)
  %t9314 = and i64 %t9313, -8
  %t9315 = inttoptr i64 %t9314 to ptr
  %t9316 = load i64, ptr %t9315
  %t9317 = inttoptr i64 %t9316 to ptr
  %t9318 = call fastcc i64%t9317(i64 %t9313, i64 2, i64 %t9292, i64 %t9312, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9319 = call i64 @rt_record_ref(i64 %t9292, i64 16)
  %t9320 = call i64 @rt_record_ref(i64 %t9292, i64 24)
  %t9321 = call i64 @rt_car(i64 %t9302)
  %t9322 = call i64 @rt_cdr(i64 %t9302)
  %t9323 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t9323)
  %t9324 = and i64 %t9323, -8
  %t9325 = inttoptr i64 %t9324 to ptr
  %t9326 = load i64, ptr %t9325
  %t9327 = inttoptr i64 %t9326 to ptr
  %t9328 = call fastcc i64%t9327(i64 %t9323, i64 5, i64 %t9319, i64 %t9320, i64 %a0, i64 %t9321, i64 %t9322, i64 0, i64 0, i64 0, ptr null)
  %t9329 = call i64 @rt_record_ref(i64 %t9292, i64 24)
  %t9330 = or i64 %t9329, %t9312
  %t9331 = and i64 %t9330, 7
  %t9332 = icmp eq i64 %t9331, 0
  br i1 %t9332, label %fixfast2320, label %fixslow2321
fixfast2320:
  %t9333 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9329, i64 %t9312)
  %t9334 = extractvalue {i64, i1} %t9333, 0
  %t9335 = extractvalue {i64, i1} %t9333, 1
  br i1 %t9335, label %fixslow2321, label %fixmerge2322
fixslow2321:
  %t9336 = call i64 @rt_add(i64 %t9329, i64 %t9312)
  br label %fixmerge2322
fixmerge2322:
  %t9337 = phi i64 [ %t9334, %fixfast2320 ], [ %t9336, %fixslow2321 ]
  %t9338 = call i64 @rt_record_set(i64 %t9292, i64 24, i64 %t9337)
  ret i64 %t9338
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cwrite-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9339 = call i64 @rt_pair_p(i64 2)
  %t9340 = icmp ne i64 %t9339, 1
  br i1 %t9340, label %then2323, label %else2324
then2323:
  %t9341 = call i64 @rt_car(i64 2)
  %t9342 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t9342)
  %t9343 = and i64 %t9342, -8
  %t9344 = inttoptr i64 %t9343 to ptr
  %t9345 = load i64, ptr %t9344
  %t9346 = inttoptr i64 %t9345 to ptr
  %t9347 = call fastcc i64%t9346(i64 %t9342, i64 1, i64 %t9341, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2325
else2324:
  br label %merge2325
merge2325:
  %t9348 = phi i64 [ %t9347, %then2323 ], [ 2, %else2324 ]
  %t9349 = load i64, ptr @.sym.slot.650
  %t9350 = icmp eq i64 %t9349, 0
  br i1 %t9350, label %intern2326, label %interned2327
intern2326:
  %t9351 = call i64 @rt_intern(ptr @.str.sym.649)
  store i64 %t9351, ptr @.sym.slot.650
  br label %interned2327
interned2327:
  %t9352 = phi i64 [ %t9349, %merge2325 ], [ %t9351, %intern2326 ]
  %t9353 = load i64, ptr @"scheme.base:%binary-output-arg"
  call void @rt_check_callable(i64 %t9353)
  %t9354 = and i64 %t9353, -8
  %t9355 = inttoptr i64 %t9354 to ptr
  %t9356 = load i64, ptr %t9355
  %t9357 = inttoptr i64 %t9356 to ptr
  %t9358 = call fastcc i64%t9357(i64 %t9353, i64 2, i64 %t9348, i64 %t9352, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9359 = load i64, ptr @.sym.slot.650
  %t9360 = icmp eq i64 %t9359, 0
  br i1 %t9360, label %intern2328, label %interned2329
intern2328:
  %t9361 = call i64 @rt_intern(ptr @.str.sym.649)
  store i64 %t9361, ptr @.sym.slot.650
  br label %interned2329
interned2329:
  %t9362 = phi i64 [ %t9359, %interned2327 ], [ %t9361, %intern2328 ]
  %t9363 = load i64, ptr @"scheme.base:%byte-range"
  call void @rt_check_callable(i64 %t9363)
  %t9364 = and i64 %t9363, -8
  %t9365 = inttoptr i64 %t9364 to ptr
  %t9366 = load i64, ptr %t9365
  %t9367 = inttoptr i64 %t9366 to ptr
  %t9368 = call fastcc i64%t9367(i64 %t9363, i64 3, i64 %t9362, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9369 = call i64 @rt_cdr(i64 %t9368)
  %t9370 = call i64 @rt_car(i64 %t9368)
  %t9371 = or i64 %t9369, %t9370
  %t9372 = and i64 %t9371, 7
  %t9373 = icmp eq i64 %t9372, 0
  br i1 %t9373, label %fixfast2330, label %fixslow2331
fixfast2330:
  %t9374 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t9369, i64 %t9370)
  %t9375 = extractvalue {i64, i1} %t9374, 0
  %t9376 = extractvalue {i64, i1} %t9374, 1
  br i1 %t9376, label %fixslow2331, label %fixmerge2332
fixslow2331:
  %t9377 = call i64 @rt_sub(i64 %t9369, i64 %t9370)
  br label %fixmerge2332
fixmerge2332:
  %t9378 = phi i64 [ %t9375, %fixfast2330 ], [ %t9377, %fixslow2331 ]
  %t9379 = load i64, ptr @"scheme.base:%byte-reserve!"
  call void @rt_check_callable(i64 %t9379)
  %t9380 = and i64 %t9379, -8
  %t9381 = inttoptr i64 %t9380 to ptr
  %t9382 = load i64, ptr %t9381
  %t9383 = inttoptr i64 %t9382 to ptr
  %t9384 = call fastcc i64%t9383(i64 %t9379, i64 2, i64 %t9358, i64 %t9378, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9385 = call i64 @rt_record_ref(i64 %t9358, i64 16)
  %t9386 = call i64 @rt_record_ref(i64 %t9358, i64 24)
  %t9387 = call i64 @rt_car(i64 %t9368)
  %t9388 = call i64 @rt_cdr(i64 %t9368)
  %t9389 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t9389)
  %t9390 = and i64 %t9389, -8
  %t9391 = inttoptr i64 %t9390 to ptr
  %t9392 = load i64, ptr %t9391
  %t9393 = inttoptr i64 %t9392 to ptr
  %t9394 = call fastcc i64%t9393(i64 %t9389, i64 5, i64 %t9385, i64 %t9386, i64 %a0, i64 %t9387, i64 %t9388, i64 0, i64 0, i64 0, ptr null)
  %t9395 = call i64 @rt_record_ref(i64 %t9358, i64 24)
  %t9396 = or i64 %t9395, %t9378
  %t9397 = and i64 %t9396, 7
  %t9398 = icmp eq i64 %t9397, 0
  br i1 %t9398, label %fixfast2333, label %fixslow2334
fixfast2333:
  %t9399 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9395, i64 %t9378)
  %t9400 = extractvalue {i64, i1} %t9399, 0
  %t9401 = extractvalue {i64, i1} %t9399, 1
  br i1 %t9401, label %fixslow2334, label %fixmerge2335
fixslow2334:
  %t9402 = call i64 @rt_add(i64 %t9395, i64 %t9378)
  br label %fixmerge2335
fixmerge2335:
  %t9403 = phi i64 [ %t9400, %fixfast2333 ], [ %t9402, %fixslow2334 ]
  %t9404 = call i64 @rt_record_set(i64 %t9358, i64 24, i64 %t9403)
  ret i64 %t9404
}

define fastcc i64 @"scheme.base:code:%flush-binary-file"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9408 = icmp eq i64 %argc, 1
  br i1 %t9408, label %argok2337, label %arityerr2336
arityerr2336:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.652)
  unreachable
argok2337:
  %t9409 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t9410 = call i64 @rt_string_p(i64 %t9409)
  %t9411 = icmp ne i64 %t9410, 1
  br i1 %t9411, label %then2338, label %else2339
then2338:
  %t9412 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t9413 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t9414 = call i64 @rt_write_file_bytes(i64 %t9409, i64 %t9412, i64 %t9413)
  %t9415 = call i64 @rt_not(i64 %t9414)
  %t9416 = icmp ne i64 %t9415, 1
  br i1 %t9416, label %then2340, label %else2341
then2340:
  %t9417 = load i64, ptr @.sym.slot.572
  %t9418 = icmp eq i64 %t9417, 0
  br i1 %t9418, label %intern2342, label %interned2343
intern2342:
  %t9419 = call i64 @rt_intern(ptr @.str.sym.571)
  store i64 %t9419, ptr @.sym.slot.572
  br label %interned2343
interned2343:
  %t9420 = phi i64 [ %t9417, %then2340 ], [ %t9419, %intern2342 ]
  %t9421 = call i64 @rt_make_string(ptr @.str.lit.653, i64 17)
  %t9422 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9422)
  %t9423 = and i64 %t9422, -8
  %t9424 = inttoptr i64 %t9423 to ptr
  %t9425 = load i64, ptr %t9424
  %t9426 = inttoptr i64 %t9425 to ptr
  %t9427 = musttail call fastcc i64 %t9426(i64 %t9422, i64 3, i64 %t9420, i64 %t9421, i64 %t9409, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9427
else2341:
  ret i64 17
else2339:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:string->utf8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9431 = icmp sge i64 %argc, 1
  br i1 %t9431, label %argok2345, label %arityerr2344
arityerr2344:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.655)
  unreachable
argok2345:
  %t9432 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9432
  %t9433 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9433
  %t9434 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9434
  %t9435 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9435
  %t9436 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9436
  %t9437 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9437
  %t9438 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9438
  %t9439 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9439
  %t9440 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t9441 = call i64 @rt_null_p(i64 %t9440)
  %t9442 = icmp ne i64 %t9441, 1
  br i1 %t9442, label %then2346, label %else2347
then2346:
  br label %merge2348
else2347:
  %t9443 = call i64 @rt_car(i64 %t9440)
  %t9444 = call i64 @rt_cdr(i64 %t9440)
  %t9445 = call i64 @rt_pair_p(i64 %t9444)
  %t9446 = icmp ne i64 %t9445, 1
  br i1 %t9446, label %then2349, label %else2350
then2349:
  %t9447 = load i64, ptr @"scheme.base:cadr"
  call void @rt_check_callable(i64 %t9447)
  %t9448 = and i64 %t9447, -8
  %t9449 = inttoptr i64 %t9448 to ptr
  %t9450 = load i64, ptr %t9449
  %t9451 = inttoptr i64 %t9450 to ptr
  %t9452 = call fastcc i64%t9451(i64 %t9447, i64 1, i64 %t9440, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2351
else2350:
  %t9453 = call i64 @rt_string_length(i64 %a0)
  br label %merge2351
merge2351:
  %t9454 = phi i64 [ %t9452, %then2349 ], [ %t9453, %else2350 ]
  %t9455 = call i64 @rt_substring(i64 %a0, i64 %t9443, i64 %t9454)
  br label %merge2348
merge2348:
  %t9456 = phi i64 [ %a0, %then2346 ], [ %t9455, %merge2351 ]
  %t9457 = call i64 @rt_string_to_utf8(i64 %t9456)
  ret i64 %t9457
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->utf8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9458 = call i64 @rt_null_p(i64 2)
  %t9459 = icmp ne i64 %t9458, 1
  br i1 %t9459, label %then2352, label %else2353
then2352:
  br label %merge2354
else2353:
  %t9460 = call i64 @rt_car(i64 2)
  %t9461 = call i64 @rt_cdr(i64 2)
  %t9462 = call i64 @rt_pair_p(i64 %t9461)
  %t9463 = icmp ne i64 %t9462, 1
  br i1 %t9463, label %then2355, label %else2356
then2355:
  %t9464 = load i64, ptr @"scheme.base:cadr"
  call void @rt_check_callable(i64 %t9464)
  %t9465 = and i64 %t9464, -8
  %t9466 = inttoptr i64 %t9465 to ptr
  %t9467 = load i64, ptr %t9466
  %t9468 = inttoptr i64 %t9467 to ptr
  %t9469 = call fastcc i64%t9468(i64 %t9464, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2357
else2356:
  %t9470 = call i64 @rt_string_length(i64 %a0)
  br label %merge2357
merge2357:
  %t9471 = phi i64 [ %t9469, %then2355 ], [ %t9470, %else2356 ]
  %t9472 = call i64 @rt_substring(i64 %a0, i64 %t9460, i64 %t9471)
  br label %merge2354
merge2354:
  %t9473 = phi i64 [ %a0, %then2352 ], [ %t9472, %merge2357 ]
  %t9474 = call i64 @rt_string_to_utf8(i64 %t9473)
  ret i64 %t9474
}

define fastcc i64 @"scheme.base:code:utf8->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9478 = icmp sge i64 %argc, 1
  br i1 %t9478, label %argok2359, label %arityerr2358
arityerr2358:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.657)
  unreachable
argok2359:
  %t9479 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9479
  %t9480 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9480
  %t9481 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9481
  %t9482 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9482
  %t9483 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9483
  %t9484 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9484
  %t9485 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9485
  %t9486 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9486
  %t9487 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t9488 = call i64 @rt_null_p(i64 %t9487)
  %t9489 = icmp ne i64 %t9488, 1
  br i1 %t9489, label %then2360, label %else2361
then2360:
  br label %merge2362
else2361:
  %t9490 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t9490)
  %t9491 = and i64 %t9490, -8
  %t9492 = inttoptr i64 %t9491 to ptr
  %t9493 = load i64, ptr %t9492
  %t9494 = inttoptr i64 %t9493 to ptr
  %t9495 = call ptr @rt_alloc_words(i64 1)
  %t9496 = getelementptr i64, ptr %t9495, i64 0
  store i64 %a0, ptr %t9496
  %t9497 = call i64 @rt_list_length(i64 %t9487)
  %t9498 = add i64 1, %t9497
  %t9499 = call ptr @rt_apply_argv(i64 1, ptr %t9495, i64 %t9487, i64 8)
  %t9511 = getelementptr i64, ptr %t9499, i64 0
  %t9503 = load i64, ptr %t9511
  %t9512 = getelementptr i64, ptr %t9499, i64 1
  %t9504 = load i64, ptr %t9512
  %t9513 = getelementptr i64, ptr %t9499, i64 2
  %t9505 = load i64, ptr %t9513
  %t9514 = getelementptr i64, ptr %t9499, i64 3
  %t9506 = load i64, ptr %t9514
  %t9515 = getelementptr i64, ptr %t9499, i64 4
  %t9507 = load i64, ptr %t9515
  %t9516 = getelementptr i64, ptr %t9499, i64 5
  %t9508 = load i64, ptr %t9516
  %t9517 = getelementptr i64, ptr %t9499, i64 6
  %t9509 = load i64, ptr %t9517
  %t9518 = getelementptr i64, ptr %t9499, i64 7
  %t9510 = load i64, ptr %t9518
  %t9500 = icmp sgt i64 %t9498, 8
  %t9501 = getelementptr i64, ptr %t9499, i64 8
  %t9502 = select i1 %t9500, ptr %t9501, ptr null
  %t9519 = call fastcc i64%t9494(i64 %t9490, i64 %t9498, i64 %t9503, i64 %t9504, i64 %t9505, i64 %t9506, i64 %t9507, i64 %t9508, i64 %t9509, i64 %t9510, ptr %t9502)
  br label %merge2362
merge2362:
  %t9520 = phi i64 [ %a0, %then2360 ], [ %t9519, %else2361 ]
  %t9521 = call i64 @rt_utf8_to_string(i64 %t9520)
  ret i64 %t9521
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cutf8->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9522 = call i64 @rt_null_p(i64 2)
  %t9523 = icmp ne i64 %t9522, 1
  br i1 %t9523, label %then2363, label %else2364
then2363:
  br label %merge2365
else2364:
  %t9524 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t9524)
  %t9525 = and i64 %t9524, -8
  %t9526 = inttoptr i64 %t9525 to ptr
  %t9527 = load i64, ptr %t9526
  %t9528 = inttoptr i64 %t9527 to ptr
  %t9529 = call ptr @rt_alloc_words(i64 1)
  %t9530 = getelementptr i64, ptr %t9529, i64 0
  store i64 %a0, ptr %t9530
  %t9531 = call i64 @rt_list_length(i64 2)
  %t9532 = add i64 1, %t9531
  %t9533 = call ptr @rt_apply_argv(i64 1, ptr %t9529, i64 2, i64 8)
  %t9545 = getelementptr i64, ptr %t9533, i64 0
  %t9537 = load i64, ptr %t9545
  %t9546 = getelementptr i64, ptr %t9533, i64 1
  %t9538 = load i64, ptr %t9546
  %t9547 = getelementptr i64, ptr %t9533, i64 2
  %t9539 = load i64, ptr %t9547
  %t9548 = getelementptr i64, ptr %t9533, i64 3
  %t9540 = load i64, ptr %t9548
  %t9549 = getelementptr i64, ptr %t9533, i64 4
  %t9541 = load i64, ptr %t9549
  %t9550 = getelementptr i64, ptr %t9533, i64 5
  %t9542 = load i64, ptr %t9550
  %t9551 = getelementptr i64, ptr %t9533, i64 6
  %t9543 = load i64, ptr %t9551
  %t9552 = getelementptr i64, ptr %t9533, i64 7
  %t9544 = load i64, ptr %t9552
  %t9534 = icmp sgt i64 %t9532, 8
  %t9535 = getelementptr i64, ptr %t9533, i64 8
  %t9536 = select i1 %t9534, ptr %t9535, ptr null
  %t9553 = call fastcc i64%t9528(i64 %t9524, i64 %t9532, i64 %t9537, i64 %t9538, i64 %t9539, i64 %t9540, i64 %t9541, i64 %t9542, i64 %t9543, i64 %t9544, ptr %t9536)
  br label %merge2365
merge2365:
  %t9554 = phi i64 [ %a0, %then2363 ], [ %t9553, %else2364 ]
  %t9555 = call i64 @rt_utf8_to_string(i64 %t9554)
  ret i64 %t9555
}

define fastcc i64 @"scheme.base:code:current-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9562 = icmp sge i64 %argc, 0
  br i1 %t9562, label %argok2367, label %arityerr2366
arityerr2366:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.659)
  unreachable
argok2367:
  %t9563 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9563
  %t9564 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9564
  %t9565 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9565
  %t9566 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9566
  %t9567 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9567
  %t9568 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9568
  %t9569 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9569
  %t9570 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9570
  %t9571 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t9572 = call i64 @rt_null_p(i64 %t9571)
  %t9573 = icmp ne i64 %t9572, 1
  br i1 %t9573, label %then2368, label %else2369
then2368:
  %t9574 = load i64, ptr @"scheme.base:%stdout-port"
  %t9575 = call i64 @rt_not(i64 %t9574)
  %t9576 = icmp ne i64 %t9575, 1
  br i1 %t9576, label %then2370, label %else2371
then2370:
  %t9577 = load i64, ptr @"emit.internal:%make-port"
  %t9578 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9577, i64 6, i64 0, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9579 = call i64 @rt_root(i64 %t9578)
  store i64 %t9579, ptr @"scheme.base:%stdout-port"
  %t9580 = call i64 @rt_set_current_output(i64 0)
  br label %merge2372
else2371:
  br label %merge2372
merge2372:
  %t9581 = phi i64 [ %t9580, %then2370 ], [ 17, %else2371 ]
  %t9582 = load i64, ptr @"scheme.base:%stdout-port"
  ret i64 %t9582
else2369:
  %t9583 = call i64 @rt_car(i64 %t9571)
  %t9584 = call i64 @rt_root(i64 %t9583)
  store i64 %t9584, ptr @"scheme.base:%stdout-port"
  %t9585 = call i64 @rt_record_ref(i64 %t9583, i64 0)
  %t9586 = call i64 @rt_set_current_output(i64 %t9585)
  %t9587 = icmp ne i64 1, 1
  br i1 %t9587, label %then2373, label %else2374
then2373:
  ret i64 1
else2374:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9588 = call i64 @rt_null_p(i64 2)
  %t9589 = icmp ne i64 %t9588, 1
  br i1 %t9589, label %then2375, label %else2376
then2375:
  %t9590 = load i64, ptr @"scheme.base:%stdout-port"
  %t9591 = call i64 @rt_not(i64 %t9590)
  %t9592 = icmp ne i64 %t9591, 1
  br i1 %t9592, label %then2377, label %else2378
then2377:
  %t9593 = load i64, ptr @"emit.internal:%make-port"
  %t9594 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9593, i64 6, i64 0, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9595 = call i64 @rt_root(i64 %t9594)
  store i64 %t9595, ptr @"scheme.base:%stdout-port"
  %t9596 = call i64 @rt_set_current_output(i64 0)
  br label %merge2379
else2378:
  br label %merge2379
merge2379:
  %t9597 = phi i64 [ %t9596, %then2377 ], [ 17, %else2378 ]
  %t9598 = load i64, ptr @"scheme.base:%stdout-port"
  ret i64 %t9598
else2376:
  %t9599 = call i64 @rt_car(i64 2)
  %t9600 = call i64 @rt_root(i64 %t9599)
  store i64 %t9600, ptr @"scheme.base:%stdout-port"
  %t9601 = call i64 @rt_record_ref(i64 %t9599, i64 0)
  %t9602 = call i64 @rt_set_current_output(i64 %t9601)
  %t9603 = icmp ne i64 1, 1
  br i1 %t9603, label %then2380, label %else2381
then2380:
  ret i64 1
else2381:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:current-error-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9607 = icmp sge i64 %argc, 0
  br i1 %t9607, label %argok2383, label %arityerr2382
arityerr2382:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.661)
  unreachable
argok2383:
  %t9608 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9608
  %t9609 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9609
  %t9610 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9610
  %t9611 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9611
  %t9612 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9612
  %t9613 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9613
  %t9614 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9614
  %t9615 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9615
  %t9616 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t9617 = call i64 @rt_null_p(i64 %t9616)
  %t9618 = icmp ne i64 %t9617, 1
  br i1 %t9618, label %then2384, label %else2385
then2384:
  %t9619 = load i64, ptr @"scheme.base:%stderr-port"
  %t9620 = call i64 @rt_not(i64 %t9619)
  %t9621 = icmp ne i64 %t9620, 1
  br i1 %t9621, label %then2386, label %else2387
then2386:
  %t9622 = load i64, ptr @"emit.internal:%make-port"
  %t9623 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9622, i64 6, i64 8, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9624 = call i64 @rt_root(i64 %t9623)
  store i64 %t9624, ptr @"scheme.base:%stderr-port"
  br label %merge2388
else2387:
  br label %merge2388
merge2388:
  %t9625 = phi i64 [ 17, %then2386 ], [ 17, %else2387 ]
  %t9626 = load i64, ptr @"scheme.base:%stderr-port"
  ret i64 %t9626
else2385:
  %t9627 = call i64 @rt_car(i64 %t9616)
  %t9628 = call i64 @rt_root(i64 %t9627)
  store i64 %t9628, ptr @"scheme.base:%stderr-port"
  %t9629 = icmp ne i64 1, 1
  br i1 %t9629, label %then2389, label %else2390
then2389:
  ret i64 1
else2390:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-error-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9630 = call i64 @rt_null_p(i64 2)
  %t9631 = icmp ne i64 %t9630, 1
  br i1 %t9631, label %then2391, label %else2392
then2391:
  %t9632 = load i64, ptr @"scheme.base:%stderr-port"
  %t9633 = call i64 @rt_not(i64 %t9632)
  %t9634 = icmp ne i64 %t9633, 1
  br i1 %t9634, label %then2393, label %else2394
then2393:
  %t9635 = load i64, ptr @"emit.internal:%make-port"
  %t9636 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9635, i64 6, i64 8, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9637 = call i64 @rt_root(i64 %t9636)
  store i64 %t9637, ptr @"scheme.base:%stderr-port"
  br label %merge2395
else2394:
  br label %merge2395
merge2395:
  %t9638 = phi i64 [ 17, %then2393 ], [ 17, %else2394 ]
  %t9639 = load i64, ptr @"scheme.base:%stderr-port"
  ret i64 %t9639
else2392:
  %t9640 = call i64 @rt_car(i64 2)
  %t9641 = call i64 @rt_root(i64 %t9640)
  store i64 %t9641, ptr @"scheme.base:%stderr-port"
  %t9642 = icmp ne i64 1, 1
  br i1 %t9642, label %then2396, label %else2397
then2396:
  ret i64 1
else2397:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:current-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9646 = icmp sge i64 %argc, 0
  br i1 %t9646, label %argok2399, label %arityerr2398
arityerr2398:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.663)
  unreachable
argok2399:
  %t9647 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9647
  %t9648 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9648
  %t9649 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9649
  %t9650 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9650
  %t9651 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9651
  %t9652 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9652
  %t9653 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9653
  %t9654 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9654
  %t9655 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t9656 = call i64 @rt_null_p(i64 %t9655)
  %t9657 = icmp ne i64 %t9656, 1
  br i1 %t9657, label %then2400, label %else2401
then2400:
  %t9658 = load i64, ptr @"scheme.base:%stdin-port"
  %t9659 = call i64 @rt_not(i64 %t9658)
  %t9660 = icmp ne i64 %t9659, 1
  br i1 %t9660, label %then2402, label %else2403
then2402:
  %t9661 = load i64, ptr @"emit.internal:%make-port"
  %t9662 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9661, i64 6, i64 1, i64 257, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9663 = call i64 @rt_root(i64 %t9662)
  store i64 %t9663, ptr @"scheme.base:%stdin-port"
  br label %merge2404
else2403:
  br label %merge2404
merge2404:
  %t9664 = phi i64 [ 17, %then2402 ], [ 17, %else2403 ]
  %t9665 = load i64, ptr @"scheme.base:%stdin-port"
  ret i64 %t9665
else2401:
  %t9666 = call i64 @rt_car(i64 %t9655)
  %t9667 = call i64 @rt_root(i64 %t9666)
  store i64 %t9667, ptr @"scheme.base:%stdin-port"
  %t9668 = icmp ne i64 1, 1
  br i1 %t9668, label %then2405, label %else2406
then2405:
  ret i64 1
else2406:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9669 = call i64 @rt_null_p(i64 2)
  %t9670 = icmp ne i64 %t9669, 1
  br i1 %t9670, label %then2407, label %else2408
then2407:
  %t9671 = load i64, ptr @"scheme.base:%stdin-port"
  %t9672 = call i64 @rt_not(i64 %t9671)
  %t9673 = icmp ne i64 %t9672, 1
  br i1 %t9673, label %then2409, label %else2410
then2409:
  %t9674 = load i64, ptr @"emit.internal:%make-port"
  %t9675 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9674, i64 6, i64 1, i64 257, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9676 = call i64 @rt_root(i64 %t9675)
  store i64 %t9676, ptr @"scheme.base:%stdin-port"
  br label %merge2411
else2410:
  br label %merge2411
merge2411:
  %t9677 = phi i64 [ 17, %then2409 ], [ 17, %else2410 ]
  %t9678 = load i64, ptr @"scheme.base:%stdin-port"
  ret i64 %t9678
else2408:
  %t9679 = call i64 @rt_car(i64 2)
  %t9680 = call i64 @rt_root(i64 %t9679)
  store i64 %t9680, ptr @"scheme.base:%stdin-port"
  %t9681 = icmp ne i64 1, 1
  br i1 %t9681, label %then2412, label %else2413
then2412:
  ret i64 1
else2413:
  ret i64 17
}

define fastcc i64 @"scheme.base:code_1434"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9685 = icmp eq i64 %argc, 0
  br i1 %t9685, label %argok2415, label %arityerr2414
arityerr2414:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok2415:
  %t9686 = icmp ne i64 1, 1
  br i1 %t9686, label %then2416, label %else2417
then2416:
  ret i64 1
else2417:
  ret i64 17
}

define fastcc i64 @"scheme.base:code_1436"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9687 = icmp eq i64 %argc, 0
  br i1 %t9687, label %argok2419, label %arityerr2418
arityerr2418:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok2419:
  %t9688 = and i64 %self, -8
  %t9689 = inttoptr i64 %t9688 to ptr
  %t9690 = getelementptr i64, ptr %t9689, i64 2
  %t9691 = load i64, ptr %t9690
  %t9692 = and i64 %self, -8
  %t9693 = inttoptr i64 %t9692 to ptr
  %t9694 = getelementptr i64, ptr %t9693, i64 1
  %t9695 = load i64, ptr %t9694
  call void @rt_check_callable(i64 %t9695)
  %t9696 = and i64 %t9695, -8
  %t9697 = inttoptr i64 %t9696 to ptr
  %t9698 = load i64, ptr %t9697
  %t9699 = inttoptr i64 %t9698 to ptr
  %t9700 = musttail call fastcc i64 %t9699(i64 %t9695, i64 1, i64 %t9691, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9700
}

define fastcc i64 @"scheme.base:code_1438"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9701 = icmp eq i64 %argc, 0
  br i1 %t9701, label %argok2421, label %arityerr2420
arityerr2420:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok2421:
  %t9702 = and i64 %self, -8
  %t9703 = inttoptr i64 %t9702 to ptr
  %t9704 = getelementptr i64, ptr %t9703, i64 1
  %t9705 = load i64, ptr %t9704
  %t9706 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t9706)
  %t9707 = and i64 %t9706, -8
  %t9708 = inttoptr i64 %t9707 to ptr
  %t9709 = load i64, ptr %t9708
  %t9710 = inttoptr i64 %t9709 to ptr
  %t9711 = musttail call fastcc i64 %t9710(i64 %t9706, i64 1, i64 %t9705, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9711
}

define fastcc i64 @"scheme.base:code:call-with-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9712 = icmp eq i64 %argc, 2
  br i1 %t9712, label %argok2423, label %arityerr2422
arityerr2422:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.665)
  unreachable
argok2423:
  %t9713 = ptrtoint ptr @"clo.scheme.base:code_1434" to i64
  %t9714 = or i64 %t9713, 4
  %t9715 = call ptr @rt_alloc_words(i64 3)
  %t9716 = ptrtoint ptr %t9715 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1436" to i64), ptr %t9715
  %t9717 = getelementptr i64, ptr %t9715, i64 1
  store i64 %a1, ptr %t9717
  %t9718 = getelementptr i64, ptr %t9715, i64 2
  store i64 %a0, ptr %t9718
  %t9719 = or i64 %t9716, 4
  %t9720 = call ptr @rt_alloc_words(i64 2)
  %t9721 = ptrtoint ptr %t9720 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1438" to i64), ptr %t9720
  %t9722 = getelementptr i64, ptr %t9720, i64 1
  store i64 %a0, ptr %t9722
  %t9723 = or i64 %t9721, 4
  %t9724 = load i64, ptr @"emit.internal:dynamic-wind"
  %t9725 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t9724, i64 3, i64 %t9714, i64 %t9719, i64 %t9723, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9725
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
  %t1288 = ptrtoint ptr @"clo.scheme.base:code:exact-integer-sqrt" to i64
  %t1289 = or i64 %t1288, 4
  %t1290 = call i64 @rt_root(i64 %t1289)
  store i64 %t1290, ptr @"scheme.base:exact-integer-sqrt"
  ret i64 17
}

define i64 @"scheme.base:__init_53"() {
entry:
  %t1295 = ptrtoint ptr @"clo.scheme.base:code:floor" to i64
  %t1296 = or i64 %t1295, 4
  %t1297 = call i64 @rt_root(i64 %t1296)
  store i64 %t1297, ptr @"scheme.base:floor"
  ret i64 17
}

define i64 @"scheme.base:__init_54"() {
entry:
  %t1302 = ptrtoint ptr @"clo.scheme.base:code:ceiling" to i64
  %t1303 = or i64 %t1302, 4
  %t1304 = call i64 @rt_root(i64 %t1303)
  store i64 %t1304, ptr @"scheme.base:ceiling"
  ret i64 17
}

define i64 @"scheme.base:__init_55"() {
entry:
  %t1309 = ptrtoint ptr @"clo.scheme.base:code:truncate" to i64
  %t1310 = or i64 %t1309, 4
  %t1311 = call i64 @rt_root(i64 %t1310)
  store i64 %t1311, ptr @"scheme.base:truncate"
  ret i64 17
}

define i64 @"scheme.base:__init_56"() {
entry:
  %t1316 = ptrtoint ptr @"clo.scheme.base:code:round" to i64
  %t1317 = or i64 %t1316, 4
  %t1318 = call i64 @rt_root(i64 %t1317)
  store i64 %t1318, ptr @"scheme.base:round"
  ret i64 17
}

define i64 @"scheme.base:__init_57"() {
entry:
  %t1321 = ptrtoint ptr @"clo.scheme.base:code:truncate-quotient" to i64
  %t1322 = or i64 %t1321, 4
  %t1323 = call i64 @rt_root(i64 %t1322)
  store i64 %t1323, ptr @"scheme.base:truncate-quotient"
  ret i64 17
}

define i64 @"scheme.base:__init_58"() {
entry:
  %t1326 = ptrtoint ptr @"clo.scheme.base:code:truncate-remainder" to i64
  %t1327 = or i64 %t1326, 4
  %t1328 = call i64 @rt_root(i64 %t1327)
  store i64 %t1328, ptr @"scheme.base:truncate-remainder"
  ret i64 17
}

define i64 @"scheme.base:__init_59"() {
entry:
  %t1331 = ptrtoint ptr @"clo.scheme.base:code:floor-remainder" to i64
  %t1332 = or i64 %t1331, 4
  %t1333 = call i64 @rt_root(i64 %t1332)
  store i64 %t1333, ptr @"scheme.base:floor-remainder"
  ret i64 17
}

define i64 @"scheme.base:__init_60"() {
entry:
  %t1345 = ptrtoint ptr @"clo.scheme.base:code:floor-quotient" to i64
  %t1346 = or i64 %t1345, 4
  %t1347 = call i64 @rt_root(i64 %t1346)
  store i64 %t1347, ptr @"scheme.base:floor-quotient"
  ret i64 17
}

define i64 @"scheme.base:__init_61"() {
entry:
  %t1357 = ptrtoint ptr @"clo.scheme.base:code:truncate/" to i64
  %t1358 = or i64 %t1357, 4
  %t1359 = call i64 @rt_root(i64 %t1358)
  store i64 %t1359, ptr @"scheme.base:truncate/"
  ret i64 17
}

define i64 @"scheme.base:__init_62"() {
entry:
  %t1374 = ptrtoint ptr @"clo.scheme.base:code:floor/" to i64
  %t1375 = or i64 %t1374, 4
  %t1376 = call i64 @rt_root(i64 %t1375)
  store i64 %t1376, ptr @"scheme.base:floor/"
  ret i64 17
}

define i64 @"scheme.base:__init_63"() {
entry:
  %t1387 = ptrtoint ptr @"clo.scheme.base:code:numerator" to i64
  %t1388 = or i64 %t1387, 4
  %t1389 = call i64 @rt_root(i64 %t1388)
  store i64 %t1389, ptr @"scheme.base:numerator"
  ret i64 17
}

define i64 @"scheme.base:__init_64"() {
entry:
  %t1404 = ptrtoint ptr @"clo.scheme.base:code:denominator" to i64
  %t1405 = or i64 %t1404, 4
  %t1406 = call i64 @rt_root(i64 %t1405)
  store i64 %t1406, ptr @"scheme.base:denominator"
  ret i64 17
}

define i64 @"scheme.base:__init_65"() {
entry:
  %t1409 = ptrtoint ptr @"clo.scheme.base:code:inexact" to i64
  %t1410 = or i64 %t1409, 4
  %t1411 = call i64 @rt_root(i64 %t1410)
  store i64 %t1411, ptr @"scheme.base:inexact"
  ret i64 17
}

define i64 @"scheme.base:__init_66"() {
entry:
  %t1414 = ptrtoint ptr @"clo.scheme.base:code:exact" to i64
  %t1415 = or i64 %t1414, 4
  %t1416 = call i64 @rt_root(i64 %t1415)
  store i64 %t1416, ptr @"scheme.base:exact"
  ret i64 17
}

define i64 @"scheme.base:__init_67"() {
entry:
  %t1429 = ptrtoint ptr @"clo.scheme.base:code:string" to i64
  %t1430 = or i64 %t1429, 4
  %t1431 = call i64 @rt_root(i64 %t1430)
  store i64 %t1431, ptr @"scheme.base:string"
  ret i64 17
}

define i64 @"scheme.base:__init_68"() {
entry:
  %t1445 = ptrtoint ptr @"clo.scheme.base:code:%str-concat" to i64
  %t1446 = or i64 %t1445, 4
  %t1447 = call i64 @rt_root(i64 %t1446)
  store i64 %t1447, ptr @"scheme.base:%str-concat"
  ret i64 17
}

define i64 @"scheme.base:__init_69"() {
entry:
  %t1467 = ptrtoint ptr @"clo.scheme.base:code:chr-cmp" to i64
  %t1468 = or i64 %t1467, 4
  %t1469 = call i64 @rt_root(i64 %t1468)
  store i64 %t1469, ptr @"scheme.base:chr-cmp"
  ret i64 17
}

define i64 @"scheme.base:__init_70"() {
entry:
  %t1504 = ptrtoint ptr @"clo.scheme.base:code:char=?" to i64
  %t1505 = or i64 %t1504, 4
  %t1506 = call i64 @rt_root(i64 %t1505)
  store i64 %t1506, ptr @"scheme.base:char=?"
  ret i64 17
}

define i64 @"scheme.base:__init_71"() {
entry:
  %t1541 = ptrtoint ptr @"clo.scheme.base:code:char<?" to i64
  %t1542 = or i64 %t1541, 4
  %t1543 = call i64 @rt_root(i64 %t1542)
  store i64 %t1543, ptr @"scheme.base:char<?"
  ret i64 17
}

define i64 @"scheme.base:__init_72"() {
entry:
  %t1578 = ptrtoint ptr @"clo.scheme.base:code:char>?" to i64
  %t1579 = or i64 %t1578, 4
  %t1580 = call i64 @rt_root(i64 %t1579)
  store i64 %t1580, ptr @"scheme.base:char>?"
  ret i64 17
}

define i64 @"scheme.base:__init_73"() {
entry:
  %t1623 = ptrtoint ptr @"clo.scheme.base:code:char<=?" to i64
  %t1624 = or i64 %t1623, 4
  %t1625 = call i64 @rt_root(i64 %t1624)
  store i64 %t1625, ptr @"scheme.base:char<=?"
  ret i64 17
}

define i64 @"scheme.base:__init_74"() {
entry:
  %t1668 = ptrtoint ptr @"clo.scheme.base:code:char>=?" to i64
  %t1669 = or i64 %t1668, 4
  %t1670 = call i64 @rt_root(i64 %t1669)
  store i64 %t1670, ptr @"scheme.base:char>=?"
  ret i64 17
}

define i64 @"scheme.base:__init_75"() {
entry:
  %t1785 = ptrtoint ptr @"clo.scheme.base:code:string->list" to i64
  %t1786 = or i64 %t1785, 4
  %t1787 = call i64 @rt_root(i64 %t1786)
  store i64 %t1787, ptr @"scheme.base:string->list"
  ret i64 17
}

define i64 @"scheme.base:__init_76"() {
entry:
  %t1795 = ptrtoint ptr @"clo.scheme.base:code:ns-digits" to i64
  %t1796 = or i64 %t1795, 4
  %t1797 = call i64 @rt_root(i64 %t1796)
  store i64 %t1797, ptr @"scheme.base:ns-digits"
  ret i64 17
}

define i64 @"scheme.base:__init_77"() {
entry:
  %t1825 = ptrtoint ptr @"clo.scheme.base:code:%ns-digit-char" to i64
  %t1826 = or i64 %t1825, 4
  %t1827 = call i64 @rt_root(i64 %t1826)
  store i64 %t1827, ptr @"scheme.base:%ns-digit-char"
  ret i64 17
}

define i64 @"scheme.base:__init_78"() {
entry:
  %t1861 = ptrtoint ptr @"clo.scheme.base:code:ns-digits-radix" to i64
  %t1862 = or i64 %t1861, 4
  %t1863 = call i64 @rt_root(i64 %t1862)
  store i64 %t1863, ptr @"scheme.base:ns-digits-radix"
  ret i64 17
}

define i64 @"scheme.base:__init_79"() {
entry:
  %t1896 = ptrtoint ptr @"clo.scheme.base:code:%radix-ok?" to i64
  %t1897 = or i64 %t1896, 4
  %t1898 = call i64 @rt_root(i64 %t1897)
  store i64 %t1898, ptr @"scheme.base:%radix-ok?"
  ret i64 17
}

define i64 @"scheme.base:__init_80"() {
entry:
  %t2061 = ptrtoint ptr @"clo.scheme.base:code:number->string" to i64
  %t2062 = or i64 %t2061, 4
  %t2063 = call i64 @rt_root(i64 %t2062)
  store i64 %t2063, ptr @"scheme.base:number->string"
  ret i64 17
}

define i64 @"scheme.base:__init_81"() {
entry:
  %t2118 = ptrtoint ptr @"clo.scheme.base:code:string->number" to i64
  %t2119 = or i64 %t2118, 4
  %t2120 = call i64 @rt_root(i64 %t2119)
  store i64 %t2120, ptr @"scheme.base:string->number"
  ret i64 17
}

define i64 @"scheme.base:__init_82"() {
entry:
  %t2144 = ptrtoint ptr @"clo.scheme.base:code:%raise-kinded" to i64
  %t2145 = or i64 %t2144, 4
  %t2146 = call i64 @rt_root(i64 %t2145)
  store i64 %t2146, ptr @"scheme.base:%raise-kinded"
  ret i64 17
}

define i64 @"scheme.base:__init_83"() {
entry:
  %t2177 = ptrtoint ptr @"clo.scheme.base:code:error" to i64
  %t2178 = or i64 %t2177, 4
  %t2179 = call i64 @rt_root(i64 %t2178)
  store i64 %t2179, ptr @"scheme.base:error"
  ret i64 17
}

define i64 @"scheme.base:__init_84"() {
entry:
  %t2210 = ptrtoint ptr @"clo.scheme.base:code:%read-error" to i64
  %t2211 = or i64 %t2210, 4
  %t2212 = call i64 @rt_root(i64 %t2211)
  store i64 %t2212, ptr @"scheme.base:%read-error"
  ret i64 17
}

define i64 @"scheme.base:__init_85"() {
entry:
  %t2221 = ptrtoint ptr @"clo.scheme.base:code_636" to i64
  %t2222 = or i64 %t2221, 4
  %t2223 = call i64 @rt_set_trap_raiser(ptr @__apply0, i64 %t2222)
  %t2224 = call i64 @rt_root(i64 2)
  store i64 %t2224, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define i64 @"scheme.base:__init_86"() {
entry:
  %t2378 = ptrtoint ptr @"clo.scheme.base:code:call-with-current-continuation" to i64
  %t2379 = or i64 %t2378, 4
  %t2380 = call i64 @rt_root(i64 %t2379)
  store i64 %t2380, ptr @"scheme.base:call-with-current-continuation"
  ret i64 17
}

define i64 @"scheme.base:__init_87"() {
entry:
  %t2388 = ptrtoint ptr @"clo.scheme.base:code:call/cc" to i64
  %t2389 = or i64 %t2388, 4
  %t2390 = call i64 @rt_root(i64 %t2389)
  store i64 %t2390, ptr @"scheme.base:call/cc"
  ret i64 17
}

define i64 @"scheme.base:__init_88"() {
entry:
  %t2421 = ptrtoint ptr @"clo.scheme.base:code:with-exception-handler" to i64
  %t2422 = or i64 %t2421, 4
  %t2423 = call i64 @rt_root(i64 %t2422)
  store i64 %t2423, ptr @"scheme.base:with-exception-handler"
  ret i64 17
}

define i64 @"scheme.base:__init_89"() {
entry:
  %t2452 = ptrtoint ptr @"clo.scheme.base:code:raise" to i64
  %t2453 = or i64 %t2452, 4
  %t2454 = call i64 @rt_root(i64 %t2453)
  store i64 %t2454, ptr @"scheme.base:raise"
  ret i64 17
}

define i64 @"scheme.base:__init_90"() {
entry:
  %t2505 = ptrtoint ptr @"clo.scheme.base:code:raise-continuable" to i64
  %t2506 = or i64 %t2505, 4
  %t2507 = call i64 @rt_root(i64 %t2506)
  store i64 %t2507, ptr @"scheme.base:raise-continuable"
  ret i64 17
}

define i64 @"scheme.base:__init_91"() {
entry:
  %t2607 = ptrtoint ptr @"clo.scheme.base:code:features" to i64
  %t2608 = or i64 %t2607, 4
  %t2609 = call i64 @rt_root(i64 %t2608)
  store i64 %t2609, ptr @"scheme.base:features"
  ret i64 17
}

define i64 @"scheme.base:__init_92"() {
entry:
  %t2612 = ptrtoint ptr @"clo.scheme.base:code:error-object?" to i64
  %t2613 = or i64 %t2612, 4
  %t2614 = call i64 @rt_root(i64 %t2613)
  store i64 %t2614, ptr @"scheme.base:error-object?"
  ret i64 17
}

define i64 @"scheme.base:__init_93"() {
entry:
  %t2617 = ptrtoint ptr @"clo.scheme.base:code:error-object-message" to i64
  %t2618 = or i64 %t2617, 4
  %t2619 = call i64 @rt_root(i64 %t2618)
  store i64 %t2619, ptr @"scheme.base:error-object-message"
  ret i64 17
}

define i64 @"scheme.base:__init_94"() {
entry:
  %t2622 = ptrtoint ptr @"clo.scheme.base:code:error-object-irritants" to i64
  %t2623 = or i64 %t2622, 4
  %t2624 = call i64 @rt_root(i64 %t2623)
  store i64 %t2624, ptr @"scheme.base:error-object-irritants"
  ret i64 17
}

define i64 @"scheme.base:__init_95"() {
entry:
  %t2634 = ptrtoint ptr @"clo.scheme.base:code:read-error?" to i64
  %t2635 = or i64 %t2634, 4
  %t2636 = call i64 @rt_root(i64 %t2635)
  store i64 %t2636, ptr @"scheme.base:read-error?"
  ret i64 17
}

define i64 @"scheme.base:__init_96"() {
entry:
  %t2646 = ptrtoint ptr @"clo.scheme.base:code:file-error?" to i64
  %t2647 = or i64 %t2646, 4
  %t2648 = call i64 @rt_root(i64 %t2647)
  store i64 %t2648, ptr @"scheme.base:file-error?"
  ret i64 17
}

define i64 @"scheme.base:__init_97"() {
entry:
  %t2781 = ptrtoint ptr @"clo.scheme.base:code:make-parameter" to i64
  %t2782 = or i64 %t2781, 4
  %t2783 = call i64 @rt_root(i64 %t2782)
  store i64 %t2783, ptr @"scheme.base:make-parameter"
  ret i64 17
}

define i64 @"scheme.base:__init_98"() {
entry:
  %t2857 = ptrtoint ptr @"clo.scheme.base:code:with-parameters" to i64
  %t2858 = or i64 %t2857, 4
  %t2859 = call i64 @rt_root(i64 %t2858)
  store i64 %t2859, ptr @"scheme.base:with-parameters"
  ret i64 17
}

define i64 @"scheme.base:__init_99"() {
entry:
  %t2897 = ptrtoint ptr @"clo.scheme.base:code:list->vector" to i64
  %t2898 = or i64 %t2897, 4
  %t2899 = call i64 @rt_root(i64 %t2898)
  store i64 %t2899, ptr @"scheme.base:list->vector"
  ret i64 17
}

define i64 @"scheme.base:__init_100"() {
entry:
  %t2922 = ptrtoint ptr @"clo.scheme.base:code:vector" to i64
  %t2923 = or i64 %t2922, 4
  %t2924 = call i64 @rt_root(i64 %t2923)
  store i64 %t2924, ptr @"scheme.base:vector"
  ret i64 17
}

define i64 @"scheme.base:__init_101"() {
entry:
  %t2939 = ptrtoint ptr @"clo.scheme.base:code:bytevector" to i64
  %t2940 = or i64 %t2939, 4
  %t2941 = call i64 @rt_root(i64 %t2940)
  store i64 %t2941, ptr @"scheme.base:bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_102"() {
entry:
  %t2946 = ptrtoint ptr @"clo.scheme.base:code:rng-start" to i64
  %t2947 = or i64 %t2946, 4
  %t2948 = call i64 @rt_root(i64 %t2947)
  store i64 %t2948, ptr @"scheme.base:rng-start"
  ret i64 17
}

define i64 @"scheme.base:__init_103"() {
entry:
  %t2958 = ptrtoint ptr @"clo.scheme.base:code:rng-end" to i64
  %t2959 = or i64 %t2958, 4
  %t2960 = call i64 @rt_root(i64 %t2959)
  store i64 %t2960, ptr @"scheme.base:rng-end"
  ret i64 17
}

define i64 @"scheme.base:__init_104"() {
entry:
  %t3022 = ptrtoint ptr @"clo.scheme.base:code:rng-check" to i64
  %t3023 = or i64 %t3022, 4
  %t3024 = call i64 @rt_root(i64 %t3023)
  store i64 %t3024, ptr @"scheme.base:rng-check"
  ret i64 17
}

define i64 @"scheme.base:__init_105"() {
entry:
  %t3040 = ptrtoint ptr @"clo.scheme.base:code:assv" to i64
  %t3041 = or i64 %t3040, 4
  %t3042 = call i64 @rt_root(i64 %t3041)
  store i64 %t3042, ptr @"scheme.base:assv"
  ret i64 17
}

define i64 @"scheme.base:__init_106"() {
entry:
  %t3069 = ptrtoint ptr @"clo.scheme.base:code:list-copy" to i64
  %t3070 = or i64 %t3069, 4
  %t3071 = call i64 @rt_root(i64 %t3070)
  store i64 %t3071, ptr @"scheme.base:list-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_107"() {
entry:
  %t3096 = ptrtoint ptr @"clo.scheme.base:code:boolean=?" to i64
  %t3097 = or i64 %t3096, 4
  %t3098 = call i64 @rt_root(i64 %t3097)
  store i64 %t3098, ptr @"scheme.base:boolean=?"
  ret i64 17
}

define i64 @"scheme.base:__init_108"() {
entry:
  %t3123 = ptrtoint ptr @"clo.scheme.base:code:symbol=?" to i64
  %t3124 = or i64 %t3123, 4
  %t3125 = call i64 @rt_root(i64 %t3124)
  store i64 %t3125, ptr @"scheme.base:symbol=?"
  ret i64 17
}

define i64 @"scheme.base:__init_109"() {
entry:
  %t3140 = ptrtoint ptr @"clo.scheme.base:code:eqv-chain?" to i64
  %t3141 = or i64 %t3140, 4
  %t3142 = call i64 @rt_root(i64 %t3141)
  store i64 %t3142, ptr @"scheme.base:eqv-chain?"
  ret i64 17
}

define i64 @"scheme.base:__init_110"() {
entry:
  %t3242 = ptrtoint ptr @"clo.scheme.base:code:str-cmp" to i64
  %t3243 = or i64 %t3242, 4
  %t3244 = call i64 @rt_root(i64 %t3243)
  store i64 %t3244, ptr @"scheme.base:str-cmp"
  ret i64 17
}

define i64 @"scheme.base:__init_111"() {
entry:
  %t3263 = ptrtoint ptr @"clo.scheme.base:code:str-chain?" to i64
  %t3264 = or i64 %t3263, 4
  %t3265 = call i64 @rt_root(i64 %t3264)
  store i64 %t3265, ptr @"scheme.base:str-chain?"
  ret i64 17
}

define i64 @"scheme.base:__init_112"() {
entry:
  %t3277 = ptrtoint ptr @"clo.scheme.base:code:str-chain-list?" to i64
  %t3278 = or i64 %t3277, 4
  %t3279 = call i64 @rt_root(i64 %t3278)
  store i64 %t3279, ptr @"scheme.base:str-chain-list?"
  ret i64 17
}

define i64 @"scheme.base:__init_113"() {
entry:
  %t3320 = ptrtoint ptr @"clo.scheme.base:code:string<?" to i64
  %t3321 = or i64 %t3320, 4
  %t3322 = call i64 @rt_root(i64 %t3321)
  store i64 %t3322, ptr @"scheme.base:string<?"
  ret i64 17
}

define i64 @"scheme.base:__init_114"() {
entry:
  %t3363 = ptrtoint ptr @"clo.scheme.base:code:string>?" to i64
  %t3364 = or i64 %t3363, 4
  %t3365 = call i64 @rt_root(i64 %t3364)
  store i64 %t3365, ptr @"scheme.base:string>?"
  ret i64 17
}

define i64 @"scheme.base:__init_115"() {
entry:
  %t3407 = ptrtoint ptr @"clo.scheme.base:code:string<=?" to i64
  %t3408 = or i64 %t3407, 4
  %t3409 = call i64 @rt_root(i64 %t3408)
  store i64 %t3409, ptr @"scheme.base:string<=?"
  ret i64 17
}

define i64 @"scheme.base:__init_116"() {
entry:
  %t3451 = ptrtoint ptr @"clo.scheme.base:code:string>=?" to i64
  %t3452 = or i64 %t3451, 4
  %t3453 = call i64 @rt_root(i64 %t3452)
  store i64 %t3453, ptr @"scheme.base:string>=?"
  ret i64 17
}

define i64 @"scheme.base:__init_117"() {
entry:
  %t3568 = ptrtoint ptr @"clo.scheme.base:code:vector->list" to i64
  %t3569 = or i64 %t3568, 4
  %t3570 = call i64 @rt_root(i64 %t3569)
  store i64 %t3570, ptr @"scheme.base:vector->list"
  ret i64 17
}

define i64 @"scheme.base:__init_118"() {
entry:
  %t3711 = ptrtoint ptr @"clo.scheme.base:code:vector-copy" to i64
  %t3712 = or i64 %t3711, 4
  %t3713 = call i64 @rt_root(i64 %t3712)
  store i64 %t3713, ptr @"scheme.base:vector-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_119"() {
entry:
  %t3848 = ptrtoint ptr @"clo.scheme.base:code:vector-append" to i64
  %t3849 = or i64 %t3848, 4
  %t3850 = call i64 @rt_root(i64 %t3849)
  store i64 %t3850, ptr @"scheme.base:vector-append"
  ret i64 17
}

define i64 @"scheme.base:__init_120"() {
entry:
  %t3871 = ptrtoint ptr @"clo.scheme.base:code:vec-total" to i64
  %t3872 = or i64 %t3871, 4
  %t3873 = call i64 @rt_root(i64 %t3872)
  store i64 %t3873, ptr @"scheme.base:vec-total"
  ret i64 17
}

define i64 @"scheme.base:__init_121"() {
entry:
  %t3979 = ptrtoint ptr @"clo.scheme.base:code:vector-fill!" to i64
  %t3980 = or i64 %t3979, 4
  %t3981 = call i64 @rt_root(i64 %t3980)
  store i64 %t3981, ptr @"scheme.base:vector-fill!"
  ret i64 17
}

define i64 @"scheme.base:__init_122"() {
entry:
  %t4302 = ptrtoint ptr @"clo.scheme.base:code:vector-copy!" to i64
  %t4303 = or i64 %t4302, 4
  %t4304 = call i64 @rt_root(i64 %t4303)
  store i64 %t4304, ptr @"scheme.base:vector-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_123"() {
entry:
  %t4492 = ptrtoint ptr @"clo.scheme.base:code:vector-map" to i64
  %t4493 = or i64 %t4492, 4
  %t4494 = call i64 @rt_root(i64 %t4493)
  store i64 %t4494, ptr @"scheme.base:vector-map"
  ret i64 17
}

define i64 @"scheme.base:__init_124"() {
entry:
  %t4660 = ptrtoint ptr @"clo.scheme.base:code:vector-for-each" to i64
  %t4661 = or i64 %t4660, 4
  %t4662 = call i64 @rt_root(i64 %t4661)
  store i64 %t4662, ptr @"scheme.base:vector-for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_125"() {
entry:
  %t4686 = ptrtoint ptr @"clo.scheme.base:code:vec-min-len" to i64
  %t4687 = or i64 %t4686, 4
  %t4688 = call i64 @rt_root(i64 %t4687)
  store i64 %t4688, ptr @"scheme.base:vec-min-len"
  ret i64 17
}

define i64 @"scheme.base:__init_126"() {
entry:
  %t4702 = ptrtoint ptr @"clo.scheme.base:code:vec-nth" to i64
  %t4703 = or i64 %t4702, 4
  %t4704 = call i64 @rt_root(i64 %t4703)
  store i64 %t4704, ptr @"scheme.base:vec-nth"
  ret i64 17
}

define i64 @"scheme.base:__init_127"() {
entry:
  %t4845 = ptrtoint ptr @"clo.scheme.base:code:string->vector" to i64
  %t4846 = or i64 %t4845, 4
  %t4847 = call i64 @rt_root(i64 %t4846)
  store i64 %t4847, ptr @"scheme.base:string->vector"
  ret i64 17
}

define i64 @"scheme.base:__init_128"() {
entry:
  %t4918 = ptrtoint ptr @"clo.scheme.base:code:vector->string" to i64
  %t4919 = or i64 %t4918, 4
  %t4920 = call i64 @rt_root(i64 %t4919)
  store i64 %t4920, ptr @"scheme.base:vector->string"
  ret i64 17
}

define i64 @"scheme.base:__init_129"() {
entry:
  %t5075 = ptrtoint ptr @"clo.scheme.base:code:string-map" to i64
  %t5076 = or i64 %t5075, 4
  %t5077 = call i64 @rt_root(i64 %t5076)
  store i64 %t5077, ptr @"scheme.base:string-map"
  ret i64 17
}

define i64 @"scheme.base:__init_130"() {
entry:
  %t5120 = ptrtoint ptr @"clo.scheme.base:code:str-map-call" to i64
  %t5121 = or i64 %t5120, 4
  %t5122 = call i64 @rt_root(i64 %t5121)
  store i64 %t5122, ptr @"scheme.base:str-map-call"
  ret i64 17
}

define i64 @"scheme.base:__init_131"() {
entry:
  %t5141 = ptrtoint ptr @"clo.scheme.base:code:str-map-piece" to i64
  %t5142 = or i64 %t5141, 4
  %t5143 = call i64 @rt_root(i64 %t5142)
  store i64 %t5143, ptr @"scheme.base:str-map-piece"
  ret i64 17
}

define i64 @"scheme.base:__init_132"() {
entry:
  %t5186 = ptrtoint ptr @"clo.scheme.base:code:str-map-rest" to i64
  %t5187 = or i64 %t5186, 4
  %t5188 = call i64 @rt_root(i64 %t5187)
  store i64 %t5188, ptr @"scheme.base:str-map-rest"
  ret i64 17
}

define i64 @"scheme.base:__init_133"() {
entry:
  %t5298 = ptrtoint ptr @"clo.scheme.base:code:str-concat-reverse" to i64
  %t5299 = or i64 %t5298, 4
  %t5300 = call i64 @rt_root(i64 %t5299)
  store i64 %t5300, ptr @"scheme.base:str-concat-reverse"
  ret i64 17
}

define i64 @"scheme.base:__init_134"() {
entry:
  %t5321 = ptrtoint ptr @"clo.scheme.base:code:str-total-length" to i64
  %t5322 = or i64 %t5321, 4
  %t5323 = call i64 @rt_root(i64 %t5322)
  store i64 %t5323, ptr @"scheme.base:str-total-length"
  ret i64 17
}

define i64 @"scheme.base:__init_135"() {
entry:
  %t5489 = ptrtoint ptr @"clo.scheme.base:code:string-for-each" to i64
  %t5490 = or i64 %t5489, 4
  %t5491 = call i64 @rt_root(i64 %t5490)
  store i64 %t5491, ptr @"scheme.base:string-for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_136"() {
entry:
  %t5515 = ptrtoint ptr @"clo.scheme.base:code:str-min-len" to i64
  %t5516 = or i64 %t5515, 4
  %t5517 = call i64 @rt_root(i64 %t5516)
  store i64 %t5517, ptr @"scheme.base:str-min-len"
  ret i64 17
}

define i64 @"scheme.base:__init_137"() {
entry:
  %t5531 = ptrtoint ptr @"clo.scheme.base:code:str-nth" to i64
  %t5532 = or i64 %t5531, 4
  %t5533 = call i64 @rt_root(i64 %t5532)
  store i64 %t5533, ptr @"scheme.base:str-nth"
  ret i64 17
}

define i64 @"scheme.base:__init_138"() {
entry:
  %t5639 = ptrtoint ptr @"clo.scheme.base:code:string-fill!" to i64
  %t5640 = or i64 %t5639, 4
  %t5641 = call i64 @rt_root(i64 %t5640)
  store i64 %t5641, ptr @"scheme.base:string-fill!"
  ret i64 17
}

define i64 @"scheme.base:__init_139"() {
entry:
  %t5962 = ptrtoint ptr @"clo.scheme.base:code:string-copy!" to i64
  %t5963 = or i64 %t5962, 4
  %t5964 = call i64 @rt_root(i64 %t5963)
  store i64 %t5964, ptr @"scheme.base:string-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_140"() {
entry:
  %t6105 = ptrtoint ptr @"clo.scheme.base:code:bytevector-copy" to i64
  %t6106 = or i64 %t6105, 4
  %t6107 = call i64 @rt_root(i64 %t6106)
  store i64 %t6107, ptr @"scheme.base:bytevector-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_141"() {
entry:
  %t6428 = ptrtoint ptr @"clo.scheme.base:code:bytevector-copy!" to i64
  %t6429 = or i64 %t6428, 4
  %t6430 = call i64 @rt_root(i64 %t6429)
  store i64 %t6430, ptr @"scheme.base:bytevector-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_142"() {
entry:
  %t6565 = ptrtoint ptr @"clo.scheme.base:code:bytevector-append" to i64
  %t6566 = or i64 %t6565, 4
  %t6567 = call i64 @rt_root(i64 %t6566)
  store i64 %t6567, ptr @"scheme.base:bytevector-append"
  ret i64 17
}

define i64 @"scheme.base:__init_143"() {
entry:
  %t6588 = ptrtoint ptr @"clo.scheme.base:code:bv-total" to i64
  %t6589 = or i64 %t6588, 4
  %t6590 = call i64 @rt_root(i64 %t6589)
  store i64 %t6590, ptr @"scheme.base:bv-total"
  ret i64 17
}

define i64 @"scheme.base:__init_144"() {
entry:
  %t6591 = call i64 @rt_root(i64 8000000)
  store i64 %t6591, ptr @"scheme.base:rat-max-denom"
  ret i64 17
}

define i64 @"scheme.base:__init_145"() {
entry:
  %t6640 = ptrtoint ptr @"clo.scheme.base:code:rationalize" to i64
  %t6641 = or i64 %t6640, 4
  %t6642 = call i64 @rt_root(i64 %t6641)
  store i64 %t6642, ptr @"scheme.base:rationalize"
  ret i64 17
}

define i64 @"scheme.base:__init_146"() {
entry:
  %t6759 = ptrtoint ptr @"clo.scheme.base:code:rat-exact" to i64
  %t6760 = or i64 %t6759, 4
  %t6761 = call i64 @rt_root(i64 %t6760)
  store i64 %t6761, ptr @"scheme.base:rat-exact"
  ret i64 17
}

define i64 @"scheme.base:__init_147"() {
entry:
  %t6763 = ptrtoint ptr @"clo.scheme.base:code:rat-ceil" to i64
  %t6764 = or i64 %t6763, 4
  %t6765 = call i64 @rt_root(i64 %t6764)
  store i64 %t6765, ptr @"scheme.base:rat-ceil"
  ret i64 17
}

define i64 @"scheme.base:__init_148"() {
entry:
  %t6767 = ptrtoint ptr @"clo.scheme.base:code:rat-floor" to i64
  %t6768 = or i64 %t6767, 4
  %t6769 = call i64 @rt_root(i64 %t6768)
  store i64 %t6769, ptr @"scheme.base:rat-floor"
  ret i64 17
}

define i64 @"scheme.base:__init_149"() {
entry:
  %t6889 = ptrtoint ptr @"clo.scheme.base:code:rat-inexact" to i64
  %t6890 = or i64 %t6889, 4
  %t6891 = call i64 @rt_root(i64 %t6890)
  store i64 %t6891, ptr @"scheme.base:rat-inexact"
  ret i64 17
}

define i64 @"scheme.base:__init_150"() {
entry:
  %t6917 = ptrtoint ptr @"clo.scheme.base:code:rat-num-in" to i64
  %t6918 = or i64 %t6917, 4
  %t6919 = call i64 @rt_root(i64 %t6918)
  store i64 %t6919, ptr @"scheme.base:rat-num-in"
  ret i64 17
}

define i64 @"scheme.base:__init_151"() {
entry:
  %t6945 = ptrtoint ptr @"clo.scheme.base:code:rat-ceil-flo" to i64
  %t6946 = or i64 %t6945, 4
  %t6947 = call i64 @rt_root(i64 %t6946)
  store i64 %t6947, ptr @"scheme.base:rat-ceil-flo"
  ret i64 17
}

define i64 @"scheme.base:__init_152"() {
entry:
  %t6974 = ptrtoint ptr @"clo.scheme.base:code:values" to i64
  %t6975 = or i64 %t6974, 4
  %t6976 = call i64 @rt_root(i64 %t6975)
  store i64 %t6976, ptr @"scheme.base:values"
  ret i64 17
}

define i64 @"scheme.base:__init_153"() {
entry:
  %t7018 = ptrtoint ptr @"clo.scheme.base:code:call-with-values" to i64
  %t7019 = or i64 %t7018, 4
  %t7020 = call i64 @rt_root(i64 %t7019)
  store i64 %t7020, ptr @"scheme.base:call-with-values"
  ret i64 17
}

define i64 @"scheme.base:__init_154"() {
entry:
  %t7387 = ptrtoint ptr @"clo.scheme.base:code:rd-report" to i64
  %t7388 = or i64 %t7387, 4
  %t7389 = call i64 @rt_root(i64 %t7388)
  store i64 %t7389, ptr @"scheme.base:rd-report"
  ret i64 17
}

define i64 @"scheme.base:__init_155"() {
entry:
  %t7394 = ptrtoint ptr @"clo.scheme.base:code:port?" to i64
  %t7395 = or i64 %t7394, 4
  %t7396 = call i64 @rt_root(i64 %t7395)
  store i64 %t7396, ptr @"scheme.base:port?"
  ret i64 17
}

define i64 @"scheme.base:__init_156"() {
entry:
  %t7406 = ptrtoint ptr @"clo.scheme.base:code:input-port?" to i64
  %t7407 = or i64 %t7406, 4
  %t7408 = call i64 @rt_root(i64 %t7407)
  store i64 %t7408, ptr @"scheme.base:input-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_157"() {
entry:
  %t7419 = ptrtoint ptr @"clo.scheme.base:code:output-port?" to i64
  %t7420 = or i64 %t7419, 4
  %t7421 = call i64 @rt_root(i64 %t7420)
  store i64 %t7421, ptr @"scheme.base:output-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_158"() {
entry:
  %t7432 = ptrtoint ptr @"clo.scheme.base:code:textual-port?" to i64
  %t7433 = or i64 %t7432, 4
  %t7434 = call i64 @rt_root(i64 %t7433)
  store i64 %t7434, ptr @"scheme.base:textual-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_159"() {
entry:
  %t7444 = ptrtoint ptr @"clo.scheme.base:code:binary-port?" to i64
  %t7445 = or i64 %t7444, 4
  %t7446 = call i64 @rt_root(i64 %t7445)
  store i64 %t7446, ptr @"scheme.base:binary-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_160"() {
entry:
  %t7457 = ptrtoint ptr @"clo.scheme.base:code:input-port-open?" to i64
  %t7458 = or i64 %t7457, 4
  %t7459 = call i64 @rt_root(i64 %t7458)
  store i64 %t7459, ptr @"scheme.base:input-port-open?"
  ret i64 17
}

define i64 @"scheme.base:__init_161"() {
entry:
  %t7470 = ptrtoint ptr @"clo.scheme.base:code:output-port-open?" to i64
  %t7471 = or i64 %t7470, 4
  %t7472 = call i64 @rt_root(i64 %t7471)
  store i64 %t7472, ptr @"scheme.base:output-port-open?"
  ret i64 17
}

define i64 @"scheme.base:__init_162"() {
entry:
  %t7507 = ptrtoint ptr @"clo.scheme.base:code:%check-input-port" to i64
  %t7508 = or i64 %t7507, 4
  %t7509 = call i64 @rt_root(i64 %t7508)
  store i64 %t7509, ptr @"scheme.base:%check-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_163"() {
entry:
  %t7542 = ptrtoint ptr @"clo.scheme.base:code:%input-port-arg" to i64
  %t7543 = or i64 %t7542, 4
  %t7544 = call i64 @rt_root(i64 %t7543)
  store i64 %t7544, ptr @"scheme.base:%input-port-arg"
  ret i64 17
}

define i64 @"scheme.base:__init_164"() {
entry:
  %t7570 = ptrtoint ptr @"clo.scheme.base:code:%check-output-port" to i64
  %t7571 = or i64 %t7570, 4
  %t7572 = call i64 @rt_root(i64 %t7571)
  store i64 %t7572, ptr @"scheme.base:%check-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_165"() {
entry:
  %t7576 = ptrtoint ptr @"clo.scheme.base:code:open-input-string" to i64
  %t7577 = or i64 %t7576, 4
  %t7578 = call i64 @rt_root(i64 %t7577)
  store i64 %t7578, ptr @"scheme.base:open-input-string"
  ret i64 17
}

define i64 @"scheme.base:__init_166"() {
entry:
  %t7599 = ptrtoint ptr @"clo.scheme.base:code:%port-at-eof?" to i64
  %t7600 = or i64 %t7599, 4
  %t7601 = call i64 @rt_root(i64 %t7600)
  store i64 %t7601, ptr @"scheme.base:%port-at-eof?"
  ret i64 17
}

define i64 @"scheme.base:__init_167"() {
entry:
  %t7674 = ptrtoint ptr @"clo.scheme.base:code:read-char" to i64
  %t7675 = or i64 %t7674, 4
  %t7676 = call i64 @rt_root(i64 %t7675)
  store i64 %t7676, ptr @"scheme.base:read-char"
  ret i64 17
}

define i64 @"scheme.base:__init_168"() {
entry:
  %t7731 = ptrtoint ptr @"clo.scheme.base:code:peek-char" to i64
  %t7732 = or i64 %t7731, 4
  %t7733 = call i64 @rt_root(i64 %t7732)
  store i64 %t7733, ptr @"scheme.base:peek-char"
  ret i64 17
}

define i64 @"scheme.base:__init_169"() {
entry:
  %t7893 = ptrtoint ptr @"clo.scheme.base:code:read-line" to i64
  %t7894 = or i64 %t7893, 4
  %t7895 = call i64 @rt_root(i64 %t7894)
  store i64 %t7895, ptr @"scheme.base:read-line"
  ret i64 17
}

define i64 @"scheme.base:__init_170"() {
entry:
  %t8004 = ptrtoint ptr @"clo.scheme.base:code:read-string" to i64
  %t8005 = or i64 %t8004, 4
  %t8006 = call i64 @rt_root(i64 %t8005)
  store i64 %t8006, ptr @"scheme.base:read-string"
  ret i64 17
}

define i64 @"scheme.base:__init_171"() {
entry:
  %t8023 = ptrtoint ptr @"clo.scheme.base:code:open-output-string" to i64
  %t8024 = or i64 %t8023, 4
  %t8025 = call i64 @rt_root(i64 %t8024)
  store i64 %t8025, ptr @"scheme.base:open-output-string"
  ret i64 17
}

define i64 @"scheme.base:__init_172"() {
entry:
  %t8062 = ptrtoint ptr @"clo.scheme.base:code:get-output-string" to i64
  %t8063 = or i64 %t8062, 4
  %t8064 = call i64 @rt_root(i64 %t8063)
  store i64 %t8064, ptr @"scheme.base:get-output-string"
  ret i64 17
}

define i64 @"scheme.base:__init_173"() {
entry:
  %t8135 = ptrtoint ptr @"clo.scheme.base:code:flush-output-port" to i64
  %t8136 = or i64 %t8135, 4
  %t8137 = call i64 @rt_root(i64 %t8136)
  store i64 %t8137, ptr @"scheme.base:flush-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_174"() {
entry:
  %t8178 = ptrtoint ptr @"clo.scheme.base:code:close-port" to i64
  %t8179 = or i64 %t8178, 4
  %t8180 = call i64 @rt_root(i64 %t8179)
  store i64 %t8180, ptr @"scheme.base:close-port"
  ret i64 17
}

define i64 @"scheme.base:__init_175"() {
entry:
  %t8206 = ptrtoint ptr @"clo.scheme.base:code:close-input-port" to i64
  %t8207 = or i64 %t8206, 4
  %t8208 = call i64 @rt_root(i64 %t8207)
  store i64 %t8208, ptr @"scheme.base:close-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_176"() {
entry:
  %t8234 = ptrtoint ptr @"clo.scheme.base:code:close-output-port" to i64
  %t8235 = or i64 %t8234, 4
  %t8236 = call i64 @rt_root(i64 %t8235)
  store i64 %t8236, ptr @"scheme.base:close-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_177"() {
entry:
  %t8267 = ptrtoint ptr @"clo.scheme.base:code:char-ready?" to i64
  %t8268 = or i64 %t8267, 4
  %t8269 = call i64 @rt_root(i64 %t8268)
  store i64 %t8269, ptr @"scheme.base:char-ready?"
  ret i64 17
}

define i64 @"scheme.base:__init_178"() {
entry:
  %t8300 = ptrtoint ptr @"clo.scheme.base:code:u8-ready?" to i64
  %t8301 = or i64 %t8300, 4
  %t8302 = call i64 @rt_root(i64 %t8301)
  store i64 %t8302, ptr @"scheme.base:u8-ready?"
  ret i64 17
}

define i64 @"scheme.base:__init_179"() {
entry:
  %t8348 = ptrtoint ptr @"clo.scheme.base:code:%check-binary-port" to i64
  %t8349 = or i64 %t8348, 4
  %t8350 = call i64 @rt_root(i64 %t8349)
  store i64 %t8350, ptr @"scheme.base:%check-binary-port"
  ret i64 17
}

define i64 @"scheme.base:__init_180"() {
entry:
  %t8368 = ptrtoint ptr @"clo.scheme.base:code:%binary-input-arg" to i64
  %t8369 = or i64 %t8368, 4
  %t8370 = call i64 @rt_root(i64 %t8369)
  store i64 %t8370, ptr @"scheme.base:%binary-input-arg"
  ret i64 17
}

define i64 @"scheme.base:__init_181"() {
entry:
  %t8388 = ptrtoint ptr @"clo.scheme.base:code:%binary-output-arg" to i64
  %t8389 = or i64 %t8388, 4
  %t8390 = call i64 @rt_root(i64 %t8389)
  store i64 %t8390, ptr @"scheme.base:%binary-output-arg"
  ret i64 17
}

define i64 @"scheme.base:__init_182"() {
entry:
  %t8501 = ptrtoint ptr @"clo.scheme.base:code:%byte-range" to i64
  %t8502 = or i64 %t8501, 4
  %t8503 = call i64 @rt_root(i64 %t8502)
  store i64 %t8503, ptr @"scheme.base:%byte-range"
  ret i64 17
}

define i64 @"scheme.base:__init_183"() {
entry:
  %t8526 = ptrtoint ptr @"clo.scheme.base:code:open-input-bytevector" to i64
  %t8527 = or i64 %t8526, 4
  %t8528 = call i64 @rt_root(i64 %t8527)
  store i64 %t8528, ptr @"scheme.base:open-input-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_184"() {
entry:
  %t8533 = ptrtoint ptr @"clo.scheme.base:code:open-output-bytevector" to i64
  %t8534 = or i64 %t8533, 4
  %t8535 = call i64 @rt_root(i64 %t8534)
  store i64 %t8535, ptr @"scheme.base:open-output-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_185"() {
entry:
  %t8570 = ptrtoint ptr @"clo.scheme.base:code:get-output-bytevector" to i64
  %t8571 = or i64 %t8570, 4
  %t8572 = call i64 @rt_root(i64 %t8571)
  store i64 %t8572, ptr @"scheme.base:get-output-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_186"() {
entry:
  %t8592 = ptrtoint ptr @"clo.scheme.base:code:%byte-at-eof?" to i64
  %t8593 = or i64 %t8592, 4
  %t8594 = call i64 @rt_root(i64 %t8593)
  store i64 %t8594, ptr @"scheme.base:%byte-at-eof?"
  ret i64 17
}

define i64 @"scheme.base:__init_187"() {
entry:
  %t8665 = ptrtoint ptr @"clo.scheme.base:code:read-u8" to i64
  %t8666 = or i64 %t8665, 4
  %t8667 = call i64 @rt_root(i64 %t8666)
  store i64 %t8667, ptr @"scheme.base:read-u8"
  ret i64 17
}

define i64 @"scheme.base:__init_188"() {
entry:
  %t8720 = ptrtoint ptr @"clo.scheme.base:code:peek-u8" to i64
  %t8721 = or i64 %t8720, 4
  %t8722 = call i64 @rt_root(i64 %t8721)
  store i64 %t8722, ptr @"scheme.base:peek-u8"
  ret i64 17
}

define i64 @"scheme.base:__init_189"() {
entry:
  %t8817 = ptrtoint ptr @"clo.scheme.base:code:read-bytevector" to i64
  %t8818 = or i64 %t8817, 4
  %t8819 = call i64 @rt_root(i64 %t8818)
  store i64 %t8819, ptr @"scheme.base:read-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_190"() {
entry:
  %t9030 = ptrtoint ptr @"clo.scheme.base:code:read-bytevector!" to i64
  %t9031 = or i64 %t9030, 4
  %t9032 = call i64 @rt_root(i64 %t9031)
  store i64 %t9032, ptr @"scheme.base:read-bytevector!"
  ret i64 17
}

define i64 @"scheme.base:__init_191"() {
entry:
  %t9077 = ptrtoint ptr @"clo.scheme.base:code:%byte-reserve!" to i64
  %t9078 = or i64 %t9077, 4
  %t9079 = call i64 @rt_root(i64 %t9078)
  store i64 %t9079, ptr @"scheme.base:%byte-reserve!"
  ret i64 17
}

define i64 @"scheme.base:__init_192"() {
entry:
  %t9260 = ptrtoint ptr @"clo.scheme.base:code:write-u8" to i64
  %t9261 = or i64 %t9260, 4
  %t9262 = call i64 @rt_root(i64 %t9261)
  store i64 %t9262, ptr @"scheme.base:write-u8"
  ret i64 17
}

define i64 @"scheme.base:__init_193"() {
entry:
  %t9405 = ptrtoint ptr @"clo.scheme.base:code:write-bytevector" to i64
  %t9406 = or i64 %t9405, 4
  %t9407 = call i64 @rt_root(i64 %t9406)
  store i64 %t9407, ptr @"scheme.base:write-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_194"() {
entry:
  %t9428 = ptrtoint ptr @"clo.scheme.base:code:%flush-binary-file" to i64
  %t9429 = or i64 %t9428, 4
  %t9430 = call i64 @rt_root(i64 %t9429)
  store i64 %t9430, ptr @"scheme.base:%flush-binary-file"
  ret i64 17
}

define i64 @"scheme.base:__init_195"() {
entry:
  %t9475 = ptrtoint ptr @"clo.scheme.base:code:string->utf8" to i64
  %t9476 = or i64 %t9475, 4
  %t9477 = call i64 @rt_root(i64 %t9476)
  store i64 %t9477, ptr @"scheme.base:string->utf8"
  ret i64 17
}

define i64 @"scheme.base:__init_196"() {
entry:
  %t9556 = ptrtoint ptr @"clo.scheme.base:code:utf8->string" to i64
  %t9557 = or i64 %t9556, 4
  %t9558 = call i64 @rt_root(i64 %t9557)
  store i64 %t9558, ptr @"scheme.base:utf8->string"
  ret i64 17
}

define i64 @"scheme.base:__init_197"() {
entry:
  %t9559 = call i64 @rt_root(i64 1)
  store i64 %t9559, ptr @"scheme.base:%stdout-port"
  ret i64 17
}

define i64 @"scheme.base:__init_198"() {
entry:
  %t9560 = call i64 @rt_root(i64 1)
  store i64 %t9560, ptr @"scheme.base:%stderr-port"
  ret i64 17
}

define i64 @"scheme.base:__init_199"() {
entry:
  %t9561 = call i64 @rt_root(i64 1)
  store i64 %t9561, ptr @"scheme.base:%stdin-port"
  ret i64 17
}

define i64 @"scheme.base:__init_200"() {
entry:
  %t9604 = ptrtoint ptr @"clo.scheme.base:code:current-output-port" to i64
  %t9605 = or i64 %t9604, 4
  %t9606 = call i64 @rt_root(i64 %t9605)
  store i64 %t9606, ptr @"scheme.base:current-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_201"() {
entry:
  %t9643 = ptrtoint ptr @"clo.scheme.base:code:current-error-port" to i64
  %t9644 = or i64 %t9643, 4
  %t9645 = call i64 @rt_root(i64 %t9644)
  store i64 %t9645, ptr @"scheme.base:current-error-port"
  ret i64 17
}

define i64 @"scheme.base:__init_202"() {
entry:
  %t9682 = ptrtoint ptr @"clo.scheme.base:code:current-input-port" to i64
  %t9683 = or i64 %t9682, 4
  %t9684 = call i64 @rt_root(i64 %t9683)
  store i64 %t9684, ptr @"scheme.base:current-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_203"() {
entry:
  %t9726 = ptrtoint ptr @"clo.scheme.base:code:call-with-port" to i64
  %t9727 = or i64 %t9726, 4
  %t9728 = call i64 @rt_root(i64 %t9727)
  store i64 %t9728, ptr @"scheme.base:call-with-port"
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

