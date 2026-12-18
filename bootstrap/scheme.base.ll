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
@"clo.scheme.base:code_256" = private constant [2 x i64] [i64 ptrtoint (ptr @"scheme.base:code_256" to i64), i64 ptrtoint (ptr getelementptr (i8, ptr @"clo.scheme.base:code_256", i64 4) to i64)], align 8
@"clo.scheme.base:code:length" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:length" to i64)], align 8
@.str.proc.14 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.15 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.14, ptr null, i64 0 }
@.str.proc.16 = private unnamed_addr constant [8 x i8] c"reverse\00"
@.proc.17 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.16, ptr null, i64 0 }
@"clo.scheme.base:code_263" = private constant [2 x i64] [i64 ptrtoint (ptr @"scheme.base:code_263" to i64), i64 ptrtoint (ptr getelementptr (i8, ptr @"clo.scheme.base:code_263", i64 4) to i64)], align 8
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
@"clo.scheme.base:code_281" = private constant [2 x i64] [i64 ptrtoint (ptr @"scheme.base:code_281" to i64), i64 ptrtoint (ptr getelementptr (i8, ptr @"clo.scheme.base:code_281", i64 4) to i64)], align 8
@"clo.scheme.base:code:append" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:append" to i64)], align 8
@.str.proc.26 = private unnamed_addr constant [6 x i8] c"%map1\00"
@.proc.27 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.26, ptr null, i64 0 }
@"clo.scheme.base:code:%map1" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%map1" to i64)], align 8
@.str.proc.28 = private unnamed_addr constant [11 x i8] c"%any-null?\00"
@.proc.29 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.28, ptr null, i64 0 }
@"clo.scheme.base:code:%any-null?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%any-null?" to i64)], align 8
@.str.proc.30 = private unnamed_addr constant [6 x i8] c"%mapn\00"
@.proc.31 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.30, ptr null, i64 0 }
@"clo.scheme.base:code_293" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_293" to i64)], align 8
@"clo.scheme.base:code_295" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_295" to i64)], align 8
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
@"clo.scheme.base:code_340" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_340" to i64)], align 8
@"clo.scheme.base:code_342" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_342" to i64)], align 8
@"clo.scheme.base:code:%for-eachn" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%for-eachn" to i64)], align 8
@.str.proc.52 = private unnamed_addr constant [9 x i8] c"for-each\00"
@.proc.53 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.52, ptr null, i64 0 }
@"clo.scheme.base:code:for-each" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:for-each" to i64)], align 8
@.str.proc.54 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.55 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.54, ptr null, i64 0 }
@.str.proc.56 = private unnamed_addr constant [6 x i8] c"list?\00"
@.proc.57 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.56, ptr null, i64 0 }
@"clo.scheme.base:code_358" = private constant [2 x i64] [i64 ptrtoint (ptr @"scheme.base:code_358" to i64), i64 ptrtoint (ptr getelementptr (i8, ptr @"clo.scheme.base:code_358", i64 4) to i64)], align 8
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
@"clo.scheme.base:code_399" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_399" to i64)], align 8
@"clo.scheme.base:code:max" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:max" to i64)], align 8
@.str.proc.76 = private unnamed_addr constant [4 x i8] c"min\00"
@.proc.77 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.76, ptr null, i64 0 }
@"clo.scheme.base:code_408" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_408" to i64)], align 8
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
@"clo.scheme.base:code_537" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_537" to i64)], align 8
@"clo.scheme.base:code:char=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:char=?" to i64)], align 8
@.str.proc.161 = private unnamed_addr constant [7 x i8] c"char<?\00"
@.proc.162 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.161, ptr null, i64 0 }
@"clo.scheme.base:code_547" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_547" to i64)], align 8
@"clo.scheme.base:code:char<?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:char<?" to i64)], align 8
@.str.proc.163 = private unnamed_addr constant [7 x i8] c"char>?\00"
@.proc.164 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.163, ptr null, i64 0 }
@"clo.scheme.base:code_557" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_557" to i64)], align 8
@"clo.scheme.base:code:char>?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:char>?" to i64)], align 8
@.str.proc.165 = private unnamed_addr constant [8 x i8] c"char<=?\00"
@.proc.166 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.165, ptr null, i64 0 }
@"clo.scheme.base:code_567" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_567" to i64)], align 8
@"clo.scheme.base:code:char<=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:char<=?" to i64)], align 8
@.str.proc.167 = private unnamed_addr constant [8 x i8] c"char>=?\00"
@.proc.168 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.167, ptr null, i64 0 }
@"clo.scheme.base:code_577" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_577" to i64)], align 8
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
@"clo.scheme.base:code_642" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_642" to i64)], align 8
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
@"clo.scheme.base:code_700" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_700" to i64)], align 8
@"clo.scheme.base:code_702" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_702" to i64)], align 8
@"clo.scheme.base:code:make-parameter" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:make-parameter" to i64)], align 8
@"clo.scheme.base:code_720" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_720" to i64)], align 8
@"clo.scheme.base:code_724" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_724" to i64)], align 8
@.str.proc.265 = private unnamed_addr constant [16 x i8] c"with-parameters\00"
@.proc.266 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.265, ptr null, i64 0 }
@"clo.scheme.base:code_716" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_716" to i64)], align 8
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
@.str.proc.283 = private unnamed_addr constant [10 x i8] c"mut-check\00"
@.proc.284 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.283, ptr null, i64 0 }
@"clo.scheme.base:code:mut-check" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:mut-check" to i64)], align 8
@.str.proc.285 = private unnamed_addr constant [5 x i8] c"assv\00"
@.proc.286 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.285, ptr null, i64 0 }
@"clo.scheme.base:code:assv" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:assv" to i64)], align 8
@.str.proc.287 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.288 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.287, ptr null, i64 0 }
@.str.proc.289 = private unnamed_addr constant [10 x i8] c"list-copy\00"
@.proc.290 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.289, ptr null, i64 0 }
@"clo.scheme.base:code:list-copy" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:list-copy" to i64)], align 8
@.str.proc.291 = private unnamed_addr constant [10 x i8] c"boolean=?\00"
@.proc.292 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.291, ptr null, i64 0 }
@"clo.scheme.base:code:boolean=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:boolean=?" to i64)], align 8
@.str.proc.293 = private unnamed_addr constant [9 x i8] c"symbol=?\00"
@.proc.294 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.293, ptr null, i64 0 }
@"clo.scheme.base:code:symbol=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:symbol=?" to i64)], align 8
@.str.proc.295 = private unnamed_addr constant [11 x i8] c"eqv-chain?\00"
@.proc.296 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.295, ptr null, i64 0 }
@"clo.scheme.base:code:eqv-chain?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:eqv-chain?" to i64)], align 8
@.str.proc.297 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.298 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.297, ptr null, i64 0 }
@.str.proc.299 = private unnamed_addr constant [8 x i8] c"str-cmp\00"
@.proc.300 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.299, ptr null, i64 0 }
@"clo.scheme.base:code:str-cmp" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-cmp" to i64)], align 8
@.str.proc.301 = private unnamed_addr constant [11 x i8] c"str-chain?\00"
@.proc.302 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.301, ptr null, i64 0 }
@"clo.scheme.base:code:str-chain?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-chain?" to i64)], align 8
@.str.proc.303 = private unnamed_addr constant [16 x i8] c"str-chain-list?\00"
@.proc.304 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.303, ptr null, i64 0 }
@"clo.scheme.base:code:str-chain-list?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-chain-list?" to i64)], align 8
@.str.proc.305 = private unnamed_addr constant [9 x i8] c"string<?\00"
@.proc.306 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.305, ptr null, i64 0 }
@"clo.scheme.base:code_825" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_825" to i64)], align 8
@"clo.scheme.base:code:string<?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string<?" to i64)], align 8
@.str.proc.307 = private unnamed_addr constant [9 x i8] c"string>?\00"
@.proc.308 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.307, ptr null, i64 0 }
@"clo.scheme.base:code_833" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_833" to i64)], align 8
@"clo.scheme.base:code:string>?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string>?" to i64)], align 8
@.str.proc.309 = private unnamed_addr constant [10 x i8] c"string<=?\00"
@.proc.310 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.309, ptr null, i64 0 }
@"clo.scheme.base:code_841" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_841" to i64)], align 8
@"clo.scheme.base:code:string<=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string<=?" to i64)], align 8
@.str.proc.311 = private unnamed_addr constant [10 x i8] c"string>=?\00"
@.proc.312 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.311, ptr null, i64 0 }
@"clo.scheme.base:code_849" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_849" to i64)], align 8
@"clo.scheme.base:code:string>=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string>=?" to i64)], align 8
@.str.proc.313 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.314 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.313, ptr null, i64 0 }
@.str.proc.315 = private unnamed_addr constant [13 x i8] c"vector->list\00"
@.proc.316 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.315, ptr null, i64 0 }
@.str.sym.317 = private unnamed_addr constant [13 x i8] c"vector->list\00"
@.sym.slot.318 = private global i64 0, align 8
@"clo.scheme.base:code:vector->list" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector->list" to i64)], align 8
@.str.proc.319 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.320 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.319, ptr null, i64 0 }
@.str.proc.321 = private unnamed_addr constant [12 x i8] c"vector-copy\00"
@.proc.322 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.321, ptr null, i64 0 }
@.str.sym.323 = private unnamed_addr constant [12 x i8] c"vector-copy\00"
@.sym.slot.324 = private global i64 0, align 8
@"clo.scheme.base:code:vector-copy" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-copy" to i64)], align 8
@.str.proc.325 = private unnamed_addr constant [6 x i8] c"inner\00"
@.proc.326 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.325, ptr null, i64 0 }
@.str.proc.327 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.328 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.327, ptr null, i64 0 }
@.str.proc.329 = private unnamed_addr constant [14 x i8] c"vector-append\00"
@.proc.330 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.329, ptr null, i64 0 }
@"clo.scheme.base:code:vector-append" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-append" to i64)], align 8
@.str.proc.331 = private unnamed_addr constant [10 x i8] c"vec-total\00"
@.proc.332 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.331, ptr null, i64 0 }
@"clo.scheme.base:code:vec-total" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vec-total" to i64)], align 8
@.str.proc.333 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.334 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.333, ptr null, i64 0 }
@.str.proc.335 = private unnamed_addr constant [13 x i8] c"vector-fill!\00"
@.proc.336 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.335, ptr null, i64 0 }
@.str.sym.337 = private unnamed_addr constant [13 x i8] c"vector-fill!\00"
@.sym.slot.338 = private global i64 0, align 8
@.str.lit.339 = private unnamed_addr constant [31 x i8] c"vector-fill!: immutable vector\00"
@.str.obj.340 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 30, i64 30, ptr @.str.lit.339, ptr null }, align 8
@"clo.scheme.base:code:vector-fill!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-fill!" to i64)], align 8
@.str.proc.341 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.342 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.341, ptr null, i64 0 }
@.str.proc.343 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.344 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.343, ptr null, i64 0 }
@.str.proc.345 = private unnamed_addr constant [13 x i8] c"vector-copy!\00"
@.proc.346 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.345, ptr null, i64 0 }
@.str.sym.347 = private unnamed_addr constant [13 x i8] c"vector-copy!\00"
@.sym.slot.348 = private global i64 0, align 8
@.str.lit.349 = private unnamed_addr constant [31 x i8] c"vector-copy!: immutable vector\00"
@.str.obj.350 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 30, i64 30, ptr @.str.lit.349, ptr null }, align 8
@"clo.scheme.base:code:vector-copy!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-copy!" to i64)], align 8
@.str.proc.351 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.352 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.351, ptr null, i64 0 }
@.str.proc.353 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.354 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.353, ptr null, i64 0 }
@.str.proc.355 = private unnamed_addr constant [11 x i8] c"vector-map\00"
@.proc.356 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.355, ptr null, i64 0 }
@"clo.scheme.base:code:vector-map" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-map" to i64)], align 8
@.str.proc.357 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.358 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.357, ptr null, i64 0 }
@.str.proc.359 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.360 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.359, ptr null, i64 0 }
@.str.proc.361 = private unnamed_addr constant [16 x i8] c"vector-for-each\00"
@.proc.362 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.361, ptr null, i64 0 }
@"clo.scheme.base:code:vector-for-each" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-for-each" to i64)], align 8
@.str.proc.363 = private unnamed_addr constant [12 x i8] c"vec-min-len\00"
@.proc.364 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.363, ptr null, i64 0 }
@"clo.scheme.base:code:vec-min-len" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vec-min-len" to i64)], align 8
@.str.proc.365 = private unnamed_addr constant [8 x i8] c"vec-nth\00"
@.proc.366 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.365, ptr null, i64 0 }
@"clo.scheme.base:code:vec-nth" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vec-nth" to i64)], align 8
@.str.proc.367 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.368 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.367, ptr null, i64 0 }
@.str.proc.369 = private unnamed_addr constant [15 x i8] c"string->vector\00"
@.proc.370 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.369, ptr null, i64 0 }
@.str.sym.371 = private unnamed_addr constant [15 x i8] c"string->vector\00"
@.sym.slot.372 = private global i64 0, align 8
@"clo.scheme.base:code:string->vector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string->vector" to i64)], align 8
@.str.proc.373 = private unnamed_addr constant [15 x i8] c"vector->string\00"
@.proc.374 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.373, ptr null, i64 0 }
@.str.sym.375 = private unnamed_addr constant [15 x i8] c"vector->string\00"
@.sym.slot.376 = private global i64 0, align 8
@"clo.scheme.base:code:vector->string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector->string" to i64)], align 8
@.str.proc.377 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.378 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.377, ptr null, i64 0 }
@.str.proc.379 = private unnamed_addr constant [11 x i8] c"string-map\00"
@.proc.380 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.379, ptr null, i64 0 }
@"clo.scheme.base:code:string-map" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string-map" to i64)], align 8
@.str.proc.381 = private unnamed_addr constant [13 x i8] c"str-map-call\00"
@.proc.382 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.381, ptr null, i64 0 }
@"clo.scheme.base:code:str-map-call" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-map-call" to i64)], align 8
@.str.proc.383 = private unnamed_addr constant [14 x i8] c"str-map-piece\00"
@.proc.384 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.383, ptr null, i64 0 }
@.str.lit.385 = private unnamed_addr constant [65 x i8] c"string-map: procedure returned a non-character, non-string value\00"
@.str.obj.386 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 64, i64 64, ptr @.str.lit.385, ptr null }, align 8
@"clo.scheme.base:code:str-map-piece" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-map-piece" to i64)], align 8
@.str.proc.387 = private unnamed_addr constant [13 x i8] c"str-map-rest\00"
@.proc.388 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.387, ptr null, i64 0 }
@"clo.scheme.base:code:str-map-rest" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-map-rest" to i64)], align 8
@.str.proc.389 = private unnamed_addr constant [5 x i8] c"copy\00"
@.proc.390 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.389, ptr null, i64 0 }
@.str.proc.391 = private unnamed_addr constant [5 x i8] c"fill\00"
@.proc.392 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.391, ptr null, i64 0 }
@.str.proc.393 = private unnamed_addr constant [19 x i8] c"str-concat-reverse\00"
@.proc.394 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.393, ptr null, i64 0 }
@"clo.scheme.base:code:str-concat-reverse" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-concat-reverse" to i64)], align 8
@.str.proc.395 = private unnamed_addr constant [17 x i8] c"str-total-length\00"
@.proc.396 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.395, ptr null, i64 0 }
@"clo.scheme.base:code:str-total-length" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-total-length" to i64)], align 8
@.str.proc.397 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.398 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.397, ptr null, i64 0 }
@.str.proc.399 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.400 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.399, ptr null, i64 0 }
@.str.proc.401 = private unnamed_addr constant [16 x i8] c"string-for-each\00"
@.proc.402 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.401, ptr null, i64 0 }
@"clo.scheme.base:code:string-for-each" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string-for-each" to i64)], align 8
@.str.proc.403 = private unnamed_addr constant [12 x i8] c"str-min-len\00"
@.proc.404 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.403, ptr null, i64 0 }
@"clo.scheme.base:code:str-min-len" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-min-len" to i64)], align 8
@.str.proc.405 = private unnamed_addr constant [8 x i8] c"str-nth\00"
@.proc.406 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.405, ptr null, i64 0 }
@"clo.scheme.base:code:str-nth" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-nth" to i64)], align 8
@.str.proc.407 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.408 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.407, ptr null, i64 0 }
@.str.proc.409 = private unnamed_addr constant [13 x i8] c"string-fill!\00"
@.proc.410 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.409, ptr null, i64 0 }
@.str.sym.411 = private unnamed_addr constant [13 x i8] c"string-fill!\00"
@.sym.slot.412 = private global i64 0, align 8
@.str.lit.413 = private unnamed_addr constant [31 x i8] c"string-fill!: immutable string\00"
@.str.obj.414 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 30, i64 30, ptr @.str.lit.413, ptr null }, align 8
@"clo.scheme.base:code:string-fill!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string-fill!" to i64)], align 8
@.str.proc.415 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.416 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.415, ptr null, i64 0 }
@.str.proc.417 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.418 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.417, ptr null, i64 0 }
@.str.proc.419 = private unnamed_addr constant [13 x i8] c"string-copy!\00"
@.proc.420 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.419, ptr null, i64 0 }
@.str.sym.421 = private unnamed_addr constant [13 x i8] c"string-copy!\00"
@.sym.slot.422 = private global i64 0, align 8
@.str.lit.423 = private unnamed_addr constant [31 x i8] c"string-copy!: immutable string\00"
@.str.obj.424 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 30, i64 30, ptr @.str.lit.423, ptr null }, align 8
@"clo.scheme.base:code:string-copy!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string-copy!" to i64)], align 8
@.str.proc.425 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.426 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.425, ptr null, i64 0 }
@.str.proc.427 = private unnamed_addr constant [16 x i8] c"bytevector-copy\00"
@.proc.428 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.427, ptr null, i64 0 }
@.str.sym.429 = private unnamed_addr constant [16 x i8] c"bytevector-copy\00"
@.sym.slot.430 = private global i64 0, align 8
@"clo.scheme.base:code:bytevector-copy" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:bytevector-copy" to i64)], align 8
@.str.proc.431 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.432 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.431, ptr null, i64 0 }
@.str.proc.433 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.434 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.433, ptr null, i64 0 }
@.str.proc.435 = private unnamed_addr constant [17 x i8] c"bytevector-copy!\00"
@.proc.436 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.435, ptr null, i64 0 }
@.str.sym.437 = private unnamed_addr constant [17 x i8] c"bytevector-copy!\00"
@.sym.slot.438 = private global i64 0, align 8
@.str.lit.439 = private unnamed_addr constant [39 x i8] c"bytevector-copy!: immutable bytevector\00"
@.str.obj.440 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 38, i64 38, ptr @.str.lit.439, ptr null }, align 8
@"clo.scheme.base:code:bytevector-copy!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:bytevector-copy!" to i64)], align 8
@.str.proc.441 = private unnamed_addr constant [6 x i8] c"inner\00"
@.proc.442 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.441, ptr null, i64 0 }
@.str.proc.443 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.444 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.443, ptr null, i64 0 }
@.str.proc.445 = private unnamed_addr constant [18 x i8] c"bytevector-append\00"
@.proc.446 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.445, ptr null, i64 0 }
@"clo.scheme.base:code:bytevector-append" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:bytevector-append" to i64)], align 8
@.str.proc.447 = private unnamed_addr constant [9 x i8] c"bv-total\00"
@.proc.448 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.447, ptr null, i64 0 }
@"clo.scheme.base:code:bv-total" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:bv-total" to i64)], align 8
@.str.proc.449 = private unnamed_addr constant [12 x i8] c"rationalize\00"
@.proc.450 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.449, ptr null, i64 0 }
@"clo.scheme.base:code:rationalize" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rationalize" to i64)], align 8
@.str.proc.451 = private unnamed_addr constant [10 x i8] c"rat-exact\00"
@.proc.452 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.451, ptr null, i64 0 }
@.str.lit.453 = private unnamed_addr constant [70 x i8] c"rationalize: no exact rational in range (Emit has no exact rationals)\00"
@.str.obj.454 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 69, i64 69, ptr @.str.lit.453, ptr null }, align 8
@"clo.scheme.base:code:rat-exact" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-exact" to i64)], align 8
@.str.proc.455 = private unnamed_addr constant [9 x i8] c"rat-ceil\00"
@.proc.456 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.455, ptr null, i64 0 }
@"clo.scheme.base:code:rat-ceil" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-ceil" to i64)], align 8
@.str.proc.457 = private unnamed_addr constant [10 x i8] c"rat-floor\00"
@.proc.458 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.457, ptr null, i64 0 }
@"clo.scheme.base:code:rat-floor" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-floor" to i64)], align 8
@.str.proc.459 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.460 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.459, ptr null, i64 0 }
@.str.lit.461 = private unnamed_addr constant [60 x i8] c"rationalize: no rational found within the denominator limit\00"
@.str.obj.462 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 59, i64 59, ptr @.str.lit.461, ptr null }, align 8
@.str.proc.463 = private unnamed_addr constant [12 x i8] c"rat-inexact\00"
@.proc.464 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.463, ptr null, i64 0 }
@.flo.465 = private constant { i64, double } { i64 8, double 0.0 }, align 8
@"clo.scheme.base:code:rat-inexact" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-inexact" to i64)], align 8
@.str.proc.466 = private unnamed_addr constant [11 x i8] c"rat-num-in\00"
@.proc.467 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.466, ptr null, i64 0 }
@"clo.scheme.base:code:rat-num-in" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-num-in" to i64)], align 8
@.str.proc.468 = private unnamed_addr constant [13 x i8] c"rat-ceil-flo\00"
@.proc.469 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.468, ptr null, i64 0 }
@"clo.scheme.base:code:rat-ceil-flo" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-ceil-flo" to i64)], align 8
@.str.proc.470 = private unnamed_addr constant [7 x i8] c"values\00"
@.proc.471 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.470, ptr null, i64 0 }
@"clo.scheme.base:code:values" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:values" to i64)], align 8
@.str.proc.472 = private unnamed_addr constant [17 x i8] c"call-with-values\00"
@.proc.473 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.472, ptr null, i64 0 }
@"clo.scheme.base:code:call-with-values" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:call-with-values" to i64)], align 8
@.str.proc.474 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.475 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.474, ptr null, i64 0 }
@.str.lit.476 = private unnamed_addr constant [2 x i8] c":\00"
@.str.obj.477 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 1, i64 1, ptr @.str.lit.476, ptr null }, align 8
@.str.lit.478 = private unnamed_addr constant [9 x i8] c": read: \00"
@.str.obj.479 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 8, i64 8, ptr @.str.lit.478, ptr null }, align 8
@.str.proc.480 = private unnamed_addr constant [10 x i8] c"rd-report\00"
@.proc.481 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.480, ptr null, i64 0 }
@.str.sym.482 = private unnamed_addr constant [17 x i8] c"rd-block-comment\00"
@.sym.slot.483 = private global i64 0, align 8
@.str.lit.484 = private unnamed_addr constant [30 x i8] c"unterminated block comment #|\00"
@.str.obj.485 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 29, i64 29, ptr @.str.lit.484, ptr null }, align 8
@.str.lit.486 = private unnamed_addr constant [17 x i8] c" opened at index\00"
@.str.obj.487 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 16, i64 16, ptr @.str.lit.486, ptr null }, align 8
@.str.sym.488 = private unnamed_addr constant [7 x i8] c"rd-bar\00"
@.sym.slot.489 = private global i64 0, align 8
@.str.lit.490 = private unnamed_addr constant [26 x i8] c"unterminated |identifier|\00"
@.str.obj.491 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 25, i64 25, ptr @.str.lit.490, ptr null }, align 8
@.str.sym.492 = private unnamed_addr constant [21 x i8] c"rd-unterminated-list\00"
@.sym.slot.493 = private global i64 0, align 8
@.str.lit.494 = private unnamed_addr constant [14 x i8] c"unterminated \00"
@.str.obj.495 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 13, i64 13, ptr @.str.lit.494, ptr null }, align 8
@.str.lit.496 = private unnamed_addr constant [7 x i8] c"list [\00"
@.str.obj.497 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 6, i64 6, ptr @.str.lit.496, ptr null }, align 8
@.str.lit.498 = private unnamed_addr constant [16 x i8] c"bytevector #u8(\00"
@.str.obj.499 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 15, i64 15, ptr @.str.lit.498, ptr null }, align 8
@.str.lit.500 = private unnamed_addr constant [10 x i8] c"vector #(\00"
@.str.obj.501 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 9, i64 9, ptr @.str.lit.500, ptr null }, align 8
@.str.lit.502 = private unnamed_addr constant [7 x i8] c"list (\00"
@.str.obj.503 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 6, i64 6, ptr @.str.lit.502, ptr null }, align 8
@.str.sym.504 = private unnamed_addr constant [23 x i8] c"rd-unterminated-string\00"
@.sym.slot.505 = private global i64 0, align 8
@.str.lit.506 = private unnamed_addr constant [22 x i8] c"unterminated string \22\00"
@.str.obj.507 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 21, i64 21, ptr @.str.lit.506, ptr null }, align 8
@.str.sym.508 = private unnamed_addr constant [13 x i8] c"rd-char-name\00"
@.sym.slot.509 = private global i64 0, align 8
@.str.lit.510 = private unnamed_addr constant [23 x i8] c"unknown character name\00"
@.str.obj.511 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 22, i64 22, ptr @.str.lit.510, ptr null }, align 8
@.str.sym.512 = private unnamed_addr constant [14 x i8] c"rd-hash-token\00"
@.sym.slot.513 = private global i64 0, align 8
@.str.lit.514 = private unnamed_addr constant [45 x i8] c"not a boolean; write #t, #true, #f or #false\00"
@.str.obj.515 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 44, i64 44, ptr @.str.lit.514, ptr null }, align 8
@.str.sym.516 = private unnamed_addr constant [19 x i8] c"rd-label-duplicate\00"
@.sym.slot.517 = private global i64 0, align 8
@.str.lit.518 = private unnamed_addr constant [22 x i8] c"duplicate datum label\00"
@.str.obj.519 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 21, i64 21, ptr @.str.lit.518, ptr null }, align 8
@.str.sym.520 = private unnamed_addr constant [20 x i8] c"rd-label-unresolved\00"
@.sym.slot.521 = private global i64 0, align 8
@.str.lit.522 = private unnamed_addr constant [48 x i8] c"datum label reference has no earlier definition\00"
@.str.obj.523 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 47, i64 47, ptr @.str.lit.522, ptr null }, align 8
@.str.sym.524 = private unnamed_addr constant [14 x i8] c"rd-label-self\00"
@.sym.slot.525 = private global i64 0, align 8
@.str.lit.526 = private unnamed_addr constant [56 x i8] c"datum label cannot be defined as only its own reference\00"
@.str.obj.527 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 55, i64 55, ptr @.str.lit.526, ptr null }, align 8
@.str.sym.528 = private unnamed_addr constant [9 x i8] c"rd-label\00"
@.sym.slot.529 = private global i64 0, align 8
@.str.lit.530 = private unnamed_addr constant [22 x i8] c"malformed datum label\00"
@.str.obj.531 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 21, i64 21, ptr @.str.lit.530, ptr null }, align 8
@.str.sym.532 = private unnamed_addr constant [7 x i8] c"rd-eof\00"
@.sym.slot.533 = private global i64 0, align 8
@.str.lit.534 = private unnamed_addr constant [40 x i8] c"end of input where a datum was expected\00"
@.str.obj.535 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 39, i64 39, ptr @.str.lit.534, ptr null }, align 8
@.str.lit.536 = private unnamed_addr constant [11 x i8] c", at index\00"
@.str.obj.537 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 10, i64 10, ptr @.str.lit.536, ptr null }, align 8
@.str.sym.538 = private unnamed_addr constant [14 x i8] c"rd-unexpected\00"
@.sym.slot.539 = private global i64 0, align 8
@.str.lit.540 = private unnamed_addr constant [14 x i8] c"no datum here\00"
@.str.obj.541 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 13, i64 13, ptr @.str.lit.540, ptr null }, align 8
@.str.sym.542 = private unnamed_addr constant [12 x i8] c"rd-rational\00"
@.sym.slot.543 = private global i64 0, align 8
@.str.lit.544 = private unnamed_addr constant [57 x i8] c"rational literal syntax is not supported -- Emit has no \00"
@.str.obj.545 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 56, i64 56, ptr @.str.lit.544, ptr null }, align 8
@.str.lit.546 = private unnamed_addr constant [39 x i8] c"exact rationals; write 0.5, or (/ 1 2)\00"
@.str.obj.547 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 38, i64 38, ptr @.str.lit.546, ptr null }, align 8
@.str.lit.548 = private unnamed_addr constant [20 x i8] c"unrecognized syntax\00"
@.str.obj.549 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 19, i64 19, ptr @.str.lit.548, ptr null }, align 8
@"clo.scheme.base:code:rd-report" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rd-report" to i64)], align 8
@.str.proc.550 = private unnamed_addr constant [6 x i8] c"port?\00"
@.proc.551 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.550, ptr null, i64 0 }
@"clo.scheme.base:code:port?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:port?" to i64)], align 8
@.str.proc.552 = private unnamed_addr constant [12 x i8] c"input-port?\00"
@.proc.553 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.552, ptr null, i64 0 }
@"clo.scheme.base:code:input-port?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:input-port?" to i64)], align 8
@.str.proc.554 = private unnamed_addr constant [13 x i8] c"output-port?\00"
@.proc.555 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.554, ptr null, i64 0 }
@"clo.scheme.base:code:output-port?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:output-port?" to i64)], align 8
@.str.proc.556 = private unnamed_addr constant [14 x i8] c"textual-port?\00"
@.proc.557 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.556, ptr null, i64 0 }
@"clo.scheme.base:code:textual-port?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:textual-port?" to i64)], align 8
@.str.proc.558 = private unnamed_addr constant [13 x i8] c"binary-port?\00"
@.proc.559 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.558, ptr null, i64 0 }
@"clo.scheme.base:code:binary-port?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:binary-port?" to i64)], align 8
@.str.proc.560 = private unnamed_addr constant [17 x i8] c"input-port-open?\00"
@.proc.561 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.560, ptr null, i64 0 }
@"clo.scheme.base:code:input-port-open?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:input-port-open?" to i64)], align 8
@.str.proc.562 = private unnamed_addr constant [18 x i8] c"output-port-open?\00"
@.proc.563 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.562, ptr null, i64 0 }
@"clo.scheme.base:code:output-port-open?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:output-port-open?" to i64)], align 8
@.str.proc.564 = private unnamed_addr constant [18 x i8] c"%check-input-port\00"
@.proc.565 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.564, ptr null, i64 0 }
@.str.lit.566 = private unnamed_addr constant [18 x i8] c"not an input port\00"
@.str.obj.567 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 17, i64 17, ptr @.str.lit.566, ptr null }, align 8
@.str.lit.568 = private unnamed_addr constant [15 x i8] c"port is closed\00"
@.str.obj.569 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 14, i64 14, ptr @.str.lit.568, ptr null }, align 8
@.str.lit.570 = private unnamed_addr constant [45 x i8] c"binary port where a textual port is required\00"
@.str.obj.571 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 44, i64 44, ptr @.str.lit.570, ptr null }, align 8
@"clo.scheme.base:code:%check-input-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%check-input-port" to i64)], align 8
@.str.proc.572 = private unnamed_addr constant [17 x i8] c"%input-port-arg1\00"
@.proc.573 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.572, ptr null, i64 0 }
@.str.lit.574 = private unnamed_addr constant [19 x i8] c"too many arguments\00"
@.str.obj.575 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 18, i64 18, ptr @.str.lit.574, ptr null }, align 8
@"clo.scheme.base:code:%input-port-arg1" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%input-port-arg1" to i64)], align 8
@.str.proc.576 = private unnamed_addr constant [19 x i8] c"%check-output-port\00"
@.proc.577 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.576, ptr null, i64 0 }
@.str.lit.578 = private unnamed_addr constant [19 x i8] c"not an output port\00"
@.str.obj.579 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 18, i64 18, ptr @.str.lit.578, ptr null }, align 8
@"clo.scheme.base:code:%check-output-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%check-output-port" to i64)], align 8
@.str.proc.580 = private unnamed_addr constant [18 x i8] c"open-input-string\00"
@.proc.581 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.580, ptr null, i64 0 }
@"clo.scheme.base:code:open-input-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:open-input-string" to i64)], align 8
@.str.proc.582 = private unnamed_addr constant [14 x i8] c"%port-at-eof?\00"
@.proc.583 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.582, ptr null, i64 0 }
@"clo.scheme.base:code:%port-at-eof?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%port-at-eof?" to i64)], align 8
@.str.proc.584 = private unnamed_addr constant [10 x i8] c"read-char\00"
@.proc.585 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.584, ptr null, i64 0 }
@.str.sym.586 = private unnamed_addr constant [10 x i8] c"read-char\00"
@.sym.slot.587 = private global i64 0, align 8
@"clo.scheme.base:code:read-char" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-char" to i64)], align 8
@.str.proc.588 = private unnamed_addr constant [10 x i8] c"peek-char\00"
@.proc.589 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.588, ptr null, i64 0 }
@.str.sym.590 = private unnamed_addr constant [10 x i8] c"peek-char\00"
@.sym.slot.591 = private global i64 0, align 8
@"clo.scheme.base:code:peek-char" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:peek-char" to i64)], align 8
@.str.proc.592 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.593 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.592, ptr null, i64 0 }
@.str.proc.594 = private unnamed_addr constant [10 x i8] c"read-line\00"
@.proc.595 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.594, ptr null, i64 0 }
@.str.sym.596 = private unnamed_addr constant [10 x i8] c"read-line\00"
@.sym.slot.597 = private global i64 0, align 8
@"clo.scheme.base:code:read-line" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-line" to i64)], align 8
@.str.proc.598 = private unnamed_addr constant [12 x i8] c"read-string\00"
@.proc.599 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.598, ptr null, i64 0 }
@.str.sym.600 = private unnamed_addr constant [12 x i8] c"read-string\00"
@.sym.slot.601 = private global i64 0, align 8
@"clo.scheme.base:code:read-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-string" to i64)], align 8
@.str.proc.602 = private unnamed_addr constant [19 x i8] c"open-output-string\00"
@.proc.603 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.602, ptr null, i64 0 }
@.str.sym.604 = private unnamed_addr constant [19 x i8] c"open-output-string\00"
@.sym.slot.605 = private global i64 0, align 8
@.str.lit.606 = private unnamed_addr constant [34 x i8] c"cannot open an output string port\00"
@.str.obj.607 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 33, i64 33, ptr @.str.lit.606, ptr null }, align 8
@"clo.scheme.base:code:open-output-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:open-output-string" to i64)], align 8
@.str.proc.608 = private unnamed_addr constant [18 x i8] c"get-output-string\00"
@.proc.609 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.608, ptr null, i64 0 }
@.str.sym.610 = private unnamed_addr constant [18 x i8] c"get-output-string\00"
@.sym.slot.611 = private global i64 0, align 8
@.str.lit.612 = private unnamed_addr constant [18 x i8] c"not a string port\00"
@.str.obj.613 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 17, i64 17, ptr @.str.lit.612, ptr null }, align 8
@"clo.scheme.base:code:get-output-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:get-output-string" to i64)], align 8
@.str.proc.614 = private unnamed_addr constant [18 x i8] c"flush-output-port\00"
@.proc.615 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.614, ptr null, i64 0 }
@.str.sym.616 = private unnamed_addr constant [18 x i8] c"flush-output-port\00"
@.sym.slot.617 = private global i64 0, align 8
@"clo.scheme.base:code:flush-output-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:flush-output-port" to i64)], align 8
@.str.proc.618 = private unnamed_addr constant [11 x i8] c"close-port\00"
@.proc.619 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.618, ptr null, i64 0 }
@.str.sym.620 = private unnamed_addr constant [11 x i8] c"close-port\00"
@.sym.slot.621 = private global i64 0, align 8
@.str.lit.622 = private unnamed_addr constant [11 x i8] c"not a port\00"
@.str.obj.623 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 10, i64 10, ptr @.str.lit.622, ptr null }, align 8
@"clo.scheme.base:code:close-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:close-port" to i64)], align 8
@.str.proc.624 = private unnamed_addr constant [17 x i8] c"close-input-port\00"
@.proc.625 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.624, ptr null, i64 0 }
@.str.sym.626 = private unnamed_addr constant [17 x i8] c"close-input-port\00"
@.sym.slot.627 = private global i64 0, align 8
@"clo.scheme.base:code:close-input-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:close-input-port" to i64)], align 8
@.str.proc.628 = private unnamed_addr constant [18 x i8] c"close-output-port\00"
@.proc.629 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.628, ptr null, i64 0 }
@.str.sym.630 = private unnamed_addr constant [18 x i8] c"close-output-port\00"
@.sym.slot.631 = private global i64 0, align 8
@"clo.scheme.base:code:close-output-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:close-output-port" to i64)], align 8
@.str.proc.632 = private unnamed_addr constant [12 x i8] c"char-ready?\00"
@.proc.633 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.632, ptr null, i64 0 }
@.str.sym.634 = private unnamed_addr constant [12 x i8] c"char-ready?\00"
@.sym.slot.635 = private global i64 0, align 8
@"clo.scheme.base:code:char-ready?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:char-ready?" to i64)], align 8
@.str.proc.636 = private unnamed_addr constant [10 x i8] c"u8-ready?\00"
@.proc.637 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.636, ptr null, i64 0 }
@.str.sym.638 = private unnamed_addr constant [10 x i8] c"u8-ready?\00"
@.sym.slot.639 = private global i64 0, align 8
@"clo.scheme.base:code:u8-ready?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:u8-ready?" to i64)], align 8
@.str.proc.640 = private unnamed_addr constant [19 x i8] c"%check-binary-port\00"
@.proc.641 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.640, ptr null, i64 0 }
@.str.lit.642 = private unnamed_addr constant [45 x i8] c"textual port where a binary port is required\00"
@.str.obj.643 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 44, i64 44, ptr @.str.lit.642, ptr null }, align 8
@"clo.scheme.base:code:%check-binary-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%check-binary-port" to i64)], align 8
@.str.proc.644 = private unnamed_addr constant [18 x i8] c"%binary-input-arg\00"
@.proc.645 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.644, ptr null, i64 0 }
@"clo.scheme.base:code:%binary-input-arg" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%binary-input-arg" to i64)], align 8
@.str.proc.646 = private unnamed_addr constant [19 x i8] c"%binary-output-arg\00"
@.proc.647 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.646, ptr null, i64 0 }
@"clo.scheme.base:code:%binary-output-arg" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%binary-output-arg" to i64)], align 8
@.str.proc.648 = private unnamed_addr constant [12 x i8] c"%byte-range\00"
@.proc.649 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.648, ptr null, i64 0 }
@"clo.scheme.base:code:%byte-range" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%byte-range" to i64)], align 8
@.str.proc.650 = private unnamed_addr constant [22 x i8] c"open-input-bytevector\00"
@.proc.651 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.650, ptr null, i64 0 }
@.str.sym.652 = private unnamed_addr constant [22 x i8] c"open-input-bytevector\00"
@.sym.slot.653 = private global i64 0, align 8
@.str.lit.654 = private unnamed_addr constant [17 x i8] c"not a bytevector\00"
@.str.obj.655 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 16, i64 16, ptr @.str.lit.654, ptr null }, align 8
@"clo.scheme.base:code:open-input-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:open-input-bytevector" to i64)], align 8
@.str.proc.656 = private unnamed_addr constant [23 x i8] c"open-output-bytevector\00"
@.proc.657 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.656, ptr null, i64 0 }
@"clo.scheme.base:code:open-output-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:open-output-bytevector" to i64)], align 8
@.str.proc.658 = private unnamed_addr constant [22 x i8] c"get-output-bytevector\00"
@.proc.659 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.658, ptr null, i64 0 }
@.str.sym.660 = private unnamed_addr constant [22 x i8] c"get-output-bytevector\00"
@.sym.slot.661 = private global i64 0, align 8
@.str.lit.662 = private unnamed_addr constant [30 x i8] c"not an output bytevector port\00"
@.str.obj.663 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 29, i64 29, ptr @.str.lit.662, ptr null }, align 8
@"clo.scheme.base:code:get-output-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:get-output-bytevector" to i64)], align 8
@.str.proc.664 = private unnamed_addr constant [14 x i8] c"%byte-at-eof?\00"
@.proc.665 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.664, ptr null, i64 0 }
@"clo.scheme.base:code:%byte-at-eof?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%byte-at-eof?" to i64)], align 8
@.str.proc.666 = private unnamed_addr constant [8 x i8] c"read-u8\00"
@.proc.667 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.666, ptr null, i64 0 }
@.str.sym.668 = private unnamed_addr constant [8 x i8] c"read-u8\00"
@.sym.slot.669 = private global i64 0, align 8
@"clo.scheme.base:code:read-u8" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-u8" to i64)], align 8
@.str.proc.670 = private unnamed_addr constant [8 x i8] c"peek-u8\00"
@.proc.671 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.670, ptr null, i64 0 }
@.str.sym.672 = private unnamed_addr constant [8 x i8] c"peek-u8\00"
@.sym.slot.673 = private global i64 0, align 8
@"clo.scheme.base:code:peek-u8" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:peek-u8" to i64)], align 8
@.str.proc.674 = private unnamed_addr constant [16 x i8] c"read-bytevector\00"
@.proc.675 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.674, ptr null, i64 0 }
@.str.sym.676 = private unnamed_addr constant [16 x i8] c"read-bytevector\00"
@.sym.slot.677 = private global i64 0, align 8
@"clo.scheme.base:code:read-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-bytevector" to i64)], align 8
@.str.proc.678 = private unnamed_addr constant [17 x i8] c"read-bytevector!\00"
@.proc.679 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.678, ptr null, i64 0 }
@.str.sym.680 = private unnamed_addr constant [17 x i8] c"read-bytevector!\00"
@.sym.slot.681 = private global i64 0, align 8
@"clo.scheme.base:code:read-bytevector!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-bytevector!" to i64)], align 8
@.str.proc.682 = private unnamed_addr constant [15 x i8] c"%byte-reserve!\00"
@.proc.683 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.682, ptr null, i64 0 }
@"clo.scheme.base:code:%byte-reserve!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%byte-reserve!" to i64)], align 8
@.str.proc.684 = private unnamed_addr constant [9 x i8] c"write-u8\00"
@.proc.685 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.684, ptr null, i64 0 }
@.str.sym.686 = private unnamed_addr constant [9 x i8] c"write-u8\00"
@.sym.slot.687 = private global i64 0, align 8
@.str.lit.688 = private unnamed_addr constant [11 x i8] c"not a byte\00"
@.str.obj.689 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 10, i64 10, ptr @.str.lit.688, ptr null }, align 8
@"clo.scheme.base:code:write-u8" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:write-u8" to i64)], align 8
@.str.proc.690 = private unnamed_addr constant [17 x i8] c"write-bytevector\00"
@.proc.691 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.690, ptr null, i64 0 }
@.str.sym.692 = private unnamed_addr constant [17 x i8] c"write-bytevector\00"
@.sym.slot.693 = private global i64 0, align 8
@"clo.scheme.base:code:write-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:write-bytevector" to i64)], align 8
@.str.proc.694 = private unnamed_addr constant [19 x i8] c"%flush-binary-file\00"
@.proc.695 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.694, ptr null, i64 0 }
@.str.lit.696 = private unnamed_addr constant [18 x i8] c"cannot write file\00"
@.str.obj.697 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 17, i64 17, ptr @.str.lit.696, ptr null }, align 8
@"clo.scheme.base:code:%flush-binary-file" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%flush-binary-file" to i64)], align 8
@.str.proc.698 = private unnamed_addr constant [13 x i8] c"string->utf8\00"
@.proc.699 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.698, ptr null, i64 0 }
@"clo.scheme.base:code:string->utf8" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string->utf8" to i64)], align 8
@.str.proc.700 = private unnamed_addr constant [13 x i8] c"utf8->string\00"
@.proc.701 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.700, ptr null, i64 0 }
@"clo.scheme.base:code:utf8->string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:utf8->string" to i64)], align 8
@.str.proc.702 = private unnamed_addr constant [20 x i8] c"current-output-port\00"
@.proc.703 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.702, ptr null, i64 0 }
@"clo.scheme.base:code:current-output-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:current-output-port" to i64)], align 8
@.str.proc.704 = private unnamed_addr constant [19 x i8] c"current-error-port\00"
@.proc.705 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.704, ptr null, i64 0 }
@"clo.scheme.base:code:current-error-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:current-error-port" to i64)], align 8
@.str.proc.706 = private unnamed_addr constant [19 x i8] c"current-input-port\00"
@.proc.707 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.706, ptr null, i64 0 }
@"clo.scheme.base:code:current-input-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:current-input-port" to i64)], align 8
@.str.proc.708 = private unnamed_addr constant [15 x i8] c"call-with-port\00"
@.proc.709 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.708, ptr null, i64 0 }
@"clo.scheme.base:code_1449" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_1449" to i64)], align 8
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
@"scheme.base:mut-check" = global i64 0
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

define fastcc i64 @"scheme.base:code_256"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t50 = musttail call fastcc i64 @"scheme.base:code_256"(i64 %self, i64 2, i64 %t41, i64 %t49, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  %t52 = ptrtoint ptr @"clo.scheme.base:code_256" to i64
  %t53 = or i64 %t52, 4
  %t54 = musttail call fastcc i64 @"scheme.base:code_256"(i64 %t53, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t54
}

define fastcc i64 @"scheme.base:code_263"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t64 = musttail call fastcc i64 @"scheme.base:code_263"(i64 %self, i64 2, i64 %t61, i64 %t63, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  %t66 = ptrtoint ptr @"clo.scheme.base:code_263" to i64
  %t67 = or i64 %t66, 4
  %t68 = musttail call fastcc i64 @"scheme.base:code_263"(i64 %t67, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t68
}

define fastcc i64 @"scheme.base:code_273"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t87 = musttail call fastcc i64 @"scheme.base:code_273"(i64 %self, i64 2, i64 %t84, i64 %t86, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"scheme.base:code_273" to i64), ptr %t93
  %t95 = or i64 %t94, 4
  %t96 = getelementptr i64, ptr %t93, i64 1
  store i64 %t92, ptr %t96
  %t97 = getelementptr i64, ptr %t93, i64 2
  store i64 %a1, ptr %t97
  %t98 = getelementptr i64, ptr %t93, i64 3
  store i64 %t95, ptr %t98
  %t99 = call i64 @rt_cdr(i64 %a0)
  %t100 = musttail call fastcc i64 @"scheme.base:code_273"(i64 %t95, i64 2, i64 %t92, i64 %t99, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t100
}

define fastcc i64 @"scheme.base:code_281"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t115 = musttail call fastcc i64 @"scheme.base:code_281"(i64 %self, i64 2, i64 %t113, i64 %t114, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  %t134 = ptrtoint ptr @"clo.scheme.base:code_281" to i64
  %t135 = or i64 %t134, 4
  %t136 = call i64 @rt_car(i64 %t133)
  %t137 = call i64 @rt_cdr(i64 %t133)
  %t138 = musttail call fastcc i64 @"scheme.base:code_281"(i64 %t135, i64 2, i64 %t136, i64 %t137, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  %t147 = ptrtoint ptr @"clo.scheme.base:code_281" to i64
  %t148 = or i64 %t147, 4
  %t149 = call i64 @rt_car(i64 %t146)
  %t150 = call i64 @rt_cdr(i64 %t146)
  %t151 = musttail call fastcc i64 @"scheme.base:code_281"(i64 %t148, i64 2, i64 %t149, i64 %t150, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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

define fastcc i64 @"scheme.base:code_293"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"scheme.base:code_295"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t203 = ptrtoint ptr @"clo.scheme.base:code_293" to i64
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
  %t238 = ptrtoint ptr @"clo.scheme.base:code_295" to i64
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

define fastcc i64 @"scheme.base:code_340"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"scheme.base:code_342"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t578 = ptrtoint ptr @"clo.scheme.base:code_340" to i64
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
  %t613 = ptrtoint ptr @"clo.scheme.base:code_342" to i64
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

define fastcc i64 @"scheme.base:code_358"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t689 = musttail call fastcc i64 @"scheme.base:code_358"(i64 %self, i64 2, i64 %t685, i64 %t686, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  %t691 = ptrtoint ptr @"clo.scheme.base:code_358" to i64
  %t692 = or i64 %t691, 4
  %t693 = musttail call fastcc i64 @"scheme.base:code_358"(i64 %t692, i64 2, i64 %a0, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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

define fastcc i64 @"scheme.base:code_381"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t777 = musttail call fastcc i64 @"scheme.base:code_381"(i64 %self, i64 2, i64 %t771, i64 %t776, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"scheme.base:code_381" to i64), ptr %t792
  %t794 = or i64 %t793, 4
  %t795 = getelementptr i64, ptr %t792, i64 1
  store i64 %t794, ptr %t795
  %t796 = getelementptr i64, ptr %t792, i64 2
  store i64 %t791, ptr %t796
  %t797 = musttail call fastcc i64 @"scheme.base:code_381"(i64 %t794, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"scheme.base:code_381" to i64), ptr %t802
  %t804 = or i64 %t803, 4
  %t805 = getelementptr i64, ptr %t802, i64 1
  store i64 %t804, ptr %t805
  %t806 = getelementptr i64, ptr %t802, i64 2
  store i64 %t801, ptr %t806
  %t807 = musttail call fastcc i64 @"scheme.base:code_381"(i64 %t804, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"scheme.base:code_381" to i64), ptr %t810
  %t812 = or i64 %t811, 4
  %t813 = getelementptr i64, ptr %t810, i64 1
  store i64 %t812, ptr %t813
  %t814 = getelementptr i64, ptr %t810, i64 2
  store i64 %t809, ptr %t814
  %t815 = musttail call fastcc i64 @"scheme.base:code_381"(i64 %t812, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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

define fastcc i64 @"scheme.base:code_399"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t874 = ptrtoint ptr @"clo.scheme.base:code_399" to i64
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
  %t882 = ptrtoint ptr @"clo.scheme.base:code_399" to i64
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

define fastcc i64 @"scheme.base:code_408"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t912 = ptrtoint ptr @"clo.scheme.base:code_408" to i64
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
  %t920 = ptrtoint ptr @"clo.scheme.base:code_408" to i64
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

define fastcc i64 @"scheme.base:code_537"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t1572 = ptrtoint ptr @"clo.scheme.base:code_537" to i64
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
  %t1580 = ptrtoint ptr @"clo.scheme.base:code_537" to i64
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

define fastcc i64 @"scheme.base:code_547"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t1609 = ptrtoint ptr @"clo.scheme.base:code_547" to i64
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
  %t1617 = ptrtoint ptr @"clo.scheme.base:code_547" to i64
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

define fastcc i64 @"scheme.base:code_557"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t1646 = ptrtoint ptr @"clo.scheme.base:code_557" to i64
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
  %t1654 = ptrtoint ptr @"clo.scheme.base:code_557" to i64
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

define fastcc i64 @"scheme.base:code_567"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t1691 = ptrtoint ptr @"clo.scheme.base:code_567" to i64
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
  %t1699 = ptrtoint ptr @"clo.scheme.base:code_567" to i64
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

define fastcc i64 @"scheme.base:code_577"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t1736 = ptrtoint ptr @"clo.scheme.base:code_577" to i64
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
  %t1744 = ptrtoint ptr @"clo.scheme.base:code_577" to i64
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

define fastcc i64 @"scheme.base:code_590"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t1782 = musttail call fastcc i64 @"scheme.base:code_590"(i64 %self, i64 2, i64 %t1775, i64 %t1781, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"scheme.base:code_590" to i64), ptr %t1816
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
  %t1830 = musttail call fastcc i64 @"scheme.base:code_590"(i64 %t1818, i64 2, i64 %t1829, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"scheme.base:code_590" to i64), ptr %t1854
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
  %t1868 = musttail call fastcc i64 @"scheme.base:code_590"(i64 %t1856, i64 2, i64 %t1867, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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

define fastcc i64 @"scheme.base:code_642"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"scheme.base:code_651"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"min-entry:$scheme.base$ccode_651"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"scheme.base:code_649"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  store i64 ptrtoint (ptr @"scheme.base:code_651" to i64), ptr %t2551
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
  store i64 ptrtoint (ptr @"scheme.base:code_649" to i64), ptr %t2567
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

define fastcc i64 @"scheme.base:code_659"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"scheme.base:code_661"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  store i64 ptrtoint (ptr @"scheme.base:code_659" to i64), ptr %t2606
  %t2608 = getelementptr i64, ptr %t2606, i64 1
  store i64 %a0, ptr %t2608
  %t2609 = getelementptr i64, ptr %t2606, i64 2
  store i64 %t2605, ptr %t2609
  %t2610 = or i64 %t2607, 4
  %t2611 = call ptr @rt_alloc_words(i64 2)
  %t2612 = ptrtoint ptr %t2611 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_661" to i64), ptr %t2611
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

define fastcc i64 @"scheme.base:code_671"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"scheme.base:code_673"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"scheme.base:code_675"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  store i64 ptrtoint (ptr @"scheme.base:code_671" to i64), ptr %t2687
  %t2689 = getelementptr i64, ptr %t2687, i64 1
  store i64 %t2686, ptr %t2689
  %t2690 = or i64 %t2688, 4
  %t2691 = call ptr @rt_alloc_words(i64 3)
  %t2692 = ptrtoint ptr %t2691 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_673" to i64), ptr %t2691
  %t2693 = getelementptr i64, ptr %t2691, i64 1
  store i64 %t2685, ptr %t2693
  %t2694 = getelementptr i64, ptr %t2691, i64 2
  store i64 %a0, ptr %t2694
  %t2695 = or i64 %t2692, 4
  %t2696 = call ptr @rt_alloc_words(i64 2)
  %t2697 = ptrtoint ptr %t2696 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_675" to i64), ptr %t2696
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

define fastcc i64 @"scheme.base:code_700"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2846 = icmp eq i64 %argc, 1
  br i1 %t2846, label %argok756, label %arityerr755
arityerr755:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok756:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_702"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2847 = icmp eq i64 %argc, 1
  br i1 %t2847, label %argok758, label %arityerr757
arityerr757:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok758:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_704"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"min-entry:$scheme.base$ccode_704"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"opt-entry:$scheme.base$ccode_704"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t2959 = ptrtoint ptr @"clo.scheme.base:code_700" to i64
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
  %t2966 = ptrtoint ptr @"clo.scheme.base:code_702" to i64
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
  store i64 ptrtoint (ptr @"scheme.base:code_704" to i64), ptr %t2976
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
  %t2983 = ptrtoint ptr @"clo.scheme.base:code_700" to i64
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
  %t2990 = ptrtoint ptr @"clo.scheme.base:code_702" to i64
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
  store i64 ptrtoint (ptr @"scheme.base:code_704" to i64), ptr %t3000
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
  %t3006 = ptrtoint ptr @"clo.scheme.base:code_700" to i64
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
  %t3011 = ptrtoint ptr @"clo.scheme.base:code_702" to i64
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
  store i64 ptrtoint (ptr @"scheme.base:code_704" to i64), ptr %t3020
  %t3022 = getelementptr i64, ptr %t3020, i64 1
  store i64 %t3009, ptr %t3022
  %t3023 = getelementptr i64, ptr %t3020, i64 2
  store i64 %t3008, ptr %t3023
  %t3024 = or i64 %t3021, 4
  ret i64 %t3024
}

define fastcc i64 @"scheme.base:code_716"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"scheme.base:code_720"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"scheme.base:code_718"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3040 = icmp eq i64 %argc, 0
  br i1 %t3040, label %argok798, label %arityerr797
arityerr797:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok798:
  %t3041 = ptrtoint ptr @"clo.scheme.base:code_720" to i64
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

define fastcc i64 @"scheme.base:code_724"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"scheme.base:code_722"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3063 = icmp eq i64 %argc, 0
  br i1 %t3063, label %argok802, label %arityerr801
arityerr801:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok802:
  %t3064 = ptrtoint ptr @"clo.scheme.base:code_724" to i64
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
  %t3081 = ptrtoint ptr @"clo.scheme.base:code_716" to i64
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
  store i64 ptrtoint (ptr @"scheme.base:code_718" to i64), ptr %t3089
  %t3091 = getelementptr i64, ptr %t3089, i64 1
  store i64 %a0, ptr %t3091
  %t3092 = getelementptr i64, ptr %t3089, i64 2
  store i64 %a1, ptr %t3092
  %t3093 = or i64 %t3090, 4
  %t3094 = call ptr @rt_alloc_words(i64 3)
  %t3095 = ptrtoint ptr %t3094 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_722" to i64), ptr %t3094
  %t3096 = getelementptr i64, ptr %t3094, i64 1
  store i64 %a0, ptr %t3096
  %t3097 = getelementptr i64, ptr %t3094, i64 2
  store i64 %t3088, ptr %t3097
  %t3098 = or i64 %t3095, 4
  %t3099 = load i64, ptr @"emit.internal:dynamic-wind"
  %t3100 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t3099, i64 3, i64 %t3093, i64 %a2, i64 %t3098, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3100
}

define fastcc i64 @"scheme.base:code_732"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t3126 = musttail call fastcc i64 @"scheme.base:code_732"(i64 %self, i64 2, i64 %t3117, i64 %t3125, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"scheme.base:code_732" to i64), ptr %t3135
  %t3137 = or i64 %t3136, 4
  %t3138 = getelementptr i64, ptr %t3135, i64 1
  store i64 %t3134, ptr %t3138
  %t3139 = getelementptr i64, ptr %t3135, i64 2
  store i64 %t3137, ptr %t3139
  %t3140 = musttail call fastcc i64 @"scheme.base:code_732"(i64 %t3137, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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

define fastcc i64 @"scheme.base:code:mut-check"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3270 = icmp eq i64 %argc, 4
  br i1 %t3270, label %argok867, label %arityerr866
arityerr866:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.284)
  unreachable
argok867:
  %t3271 = or i64 %a2, %a3
  %t3272 = and i64 %t3271, 7
  %t3273 = icmp eq i64 %t3272, 0
  br i1 %t3273, label %fixfast868, label %fixslow869
fixfast868:
  %t3274 = icmp eq i64 %a2, %a3
  %t3275 = select i1 %t3274, i64 257, i64 1
  br label %fixmerge870
fixslow869:
  %t3276 = call i64 @rt_num_eq(i64 %a2, i64 %a3)
  br label %fixmerge870
fixmerge870:
  %t3277 = phi i64 [ %t3275, %fixfast868 ], [ %t3276, %fixslow869 ]
  %t3278 = icmp ne i64 %t3277, 1
  br i1 %t3278, label %then871, label %else872
then871:
  br label %merge873
else872:
  %t3279 = call i64 @rt_mutable_p(i64 %a1)
  br label %merge873
merge873:
  %t3280 = phi i64 [ %t3277, %then871 ], [ %t3279, %else872 ]
  %t3281 = icmp ne i64 %t3280, 1
  br i1 %t3281, label %then874, label %else875
then874:
  ret i64 257
else875:
  %t3282 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t3282)
  %t3283 = and i64 %t3282, -8
  %t3284 = inttoptr i64 %t3283 to ptr
  %t3285 = load i64, ptr %t3284
  %t3286 = inttoptr i64 %t3285 to ptr
  %t3287 = musttail call fastcc i64 %t3286(i64 %t3282, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3287
}

define fastcc i64 @"scheme.base:code:assv"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3291 = icmp eq i64 %argc, 2
  br i1 %t3291, label %argok877, label %arityerr876
arityerr876:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.286)
  unreachable
argok877:
  %t3292 = call i64 @rt_null_p(i64 %a1)
  %t3293 = icmp ne i64 %t3292, 1
  br i1 %t3293, label %then878, label %else879
then878:
  ret i64 1
else879:
  %t3294 = call i64 @rt_car(i64 %a1)
  %t3295 = call i64 @rt_car(i64 %t3294)
  %t3296 = call i64 @rt_eqv_p(i64 %a0, i64 %t3295)
  %t3297 = icmp ne i64 %t3296, 1
  br i1 %t3297, label %then880, label %else881
then880:
  %t3298 = call i64 @rt_car(i64 %a1)
  ret i64 %t3298
else881:
  %t3299 = call i64 @rt_cdr(i64 %a1)
  %t3300 = load i64, ptr @"scheme.base:assv"
  call void @rt_check_callable(i64 %t3300)
  %t3301 = and i64 %t3300, -8
  %t3302 = inttoptr i64 %t3301 to ptr
  %t3303 = load i64, ptr %t3302
  %t3304 = inttoptr i64 %t3303 to ptr
  %t3305 = musttail call fastcc i64 %t3304(i64 %t3300, i64 2, i64 %a0, i64 %t3299, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3305
}

define fastcc i64 @"scheme.base:code_774"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3309 = icmp eq i64 %argc, 2
  br i1 %t3309, label %argok883, label %arityerr882
arityerr882:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.288)
  unreachable
argok883:
  %t3310 = call i64 @rt_pair_p(i64 %a1)
  %t3311 = icmp ne i64 %t3310, 1
  br i1 %t3311, label %then884, label %else885
then884:
  %t3312 = call i64 @rt_car(i64 %a1)
  %t3313 = call i64 @rt_cdr(i64 %a1)
  %t3314 = call i64 @rt_cons(i64 %t3312, i64 %t3313)
  %t3315 = call i64 @rt_set_cdr(i64 %a0, i64 %t3314)
  %t3316 = call i64 @rt_cdr(i64 %a1)
  %t3317 = musttail call fastcc i64 @"scheme.base:code_774"(i64 %self, i64 2, i64 %t3314, i64 %t3316, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3317
else885:
  %t3318 = and i64 %self, -8
  %t3319 = inttoptr i64 %t3318 to ptr
  %t3320 = getelementptr i64, ptr %t3319, i64 2
  %t3321 = load i64, ptr %t3320
  ret i64 %t3321
}

define fastcc i64 @"scheme.base:code:list-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3322 = icmp eq i64 %argc, 1
  br i1 %t3322, label %argok887, label %arityerr886
arityerr886:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.290)
  unreachable
argok887:
  %t3323 = call i64 @rt_pair_p(i64 %a0)
  %t3324 = icmp ne i64 %t3323, 1
  br i1 %t3324, label %then888, label %else889
then888:
  %t3325 = call i64 @rt_car(i64 %a0)
  %t3326 = call i64 @rt_cdr(i64 %a0)
  %t3327 = call i64 @rt_cons(i64 %t3325, i64 %t3326)
  %t3328 = call ptr @rt_alloc_words(i64 3)
  %t3329 = ptrtoint ptr %t3328 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_774" to i64), ptr %t3328
  %t3330 = or i64 %t3329, 4
  %t3331 = getelementptr i64, ptr %t3328, i64 1
  store i64 %t3330, ptr %t3331
  %t3332 = getelementptr i64, ptr %t3328, i64 2
  store i64 %t3327, ptr %t3332
  %t3333 = call i64 @rt_cdr(i64 %a0)
  %t3334 = musttail call fastcc i64 @"scheme.base:code_774"(i64 %t3330, i64 2, i64 %t3327, i64 %t3333, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3334
else889:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:boolean=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3338 = icmp sge i64 %argc, 2
  br i1 %t3338, label %argok891, label %arityerr890
arityerr890:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.292)
  unreachable
argok891:
  %t3339 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3339
  %t3340 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3340
  %t3341 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3341
  %t3342 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3342
  %t3343 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3343
  %t3344 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3344
  %t3345 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3345
  %t3346 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3346
  %t3347 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t3348 = call i64 @rt_cons(i64 %a1, i64 %t3347)
  %t3349 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3349)
  %t3350 = and i64 %t3349, -8
  %t3351 = inttoptr i64 %t3350 to ptr
  %t3352 = load i64, ptr %t3351
  %t3353 = inttoptr i64 %t3352 to ptr
  %t3354 = musttail call fastcc i64 %t3353(i64 %t3349, i64 2, i64 %a0, i64 %t3348, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3354
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cboolean=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3355 = call i64 @rt_cons(i64 %a1, i64 2)
  %t3356 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3356)
  %t3357 = and i64 %t3356, -8
  %t3358 = inttoptr i64 %t3357 to ptr
  %t3359 = load i64, ptr %t3358
  %t3360 = inttoptr i64 %t3359 to ptr
  %t3361 = musttail call fastcc i64 %t3360(i64 %t3356, i64 2, i64 %a0, i64 %t3355, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3361
}

define fastcc i64 @"scheme.base:code:symbol=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3365 = icmp sge i64 %argc, 2
  br i1 %t3365, label %argok893, label %arityerr892
arityerr892:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.294)
  unreachable
argok893:
  %t3366 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3366
  %t3367 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3367
  %t3368 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3368
  %t3369 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3369
  %t3370 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3370
  %t3371 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3371
  %t3372 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3372
  %t3373 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3373
  %t3374 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t3375 = call i64 @rt_cons(i64 %a1, i64 %t3374)
  %t3376 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3376)
  %t3377 = and i64 %t3376, -8
  %t3378 = inttoptr i64 %t3377 to ptr
  %t3379 = load i64, ptr %t3378
  %t3380 = inttoptr i64 %t3379 to ptr
  %t3381 = musttail call fastcc i64 %t3380(i64 %t3376, i64 2, i64 %a0, i64 %t3375, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3381
}

define fastcc i64 @"min-entry:$scheme.base$ccode$csymbol=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3382 = call i64 @rt_cons(i64 %a1, i64 2)
  %t3383 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3383)
  %t3384 = and i64 %t3383, -8
  %t3385 = inttoptr i64 %t3384 to ptr
  %t3386 = load i64, ptr %t3385
  %t3387 = inttoptr i64 %t3386 to ptr
  %t3388 = musttail call fastcc i64 %t3387(i64 %t3383, i64 2, i64 %a0, i64 %t3382, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3388
}

define fastcc i64 @"scheme.base:code:eqv-chain?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3392 = icmp eq i64 %argc, 2
  br i1 %t3392, label %argok895, label %arityerr894
arityerr894:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.296)
  unreachable
argok895:
  %t3393 = call i64 @rt_null_p(i64 %a1)
  %t3394 = icmp ne i64 %t3393, 1
  br i1 %t3394, label %then896, label %else897
then896:
  ret i64 257
else897:
  %t3395 = call i64 @rt_car(i64 %a1)
  %t3396 = call i64 @rt_eqv_p(i64 %a0, i64 %t3395)
  %t3397 = icmp ne i64 %t3396, 1
  br i1 %t3397, label %then898, label %else899
then898:
  %t3398 = call i64 @rt_car(i64 %a1)
  %t3399 = call i64 @rt_cdr(i64 %a1)
  %t3400 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3400)
  %t3401 = and i64 %t3400, -8
  %t3402 = inttoptr i64 %t3401 to ptr
  %t3403 = load i64, ptr %t3402
  %t3404 = inttoptr i64 %t3403 to ptr
  %t3405 = musttail call fastcc i64 %t3404(i64 %t3400, i64 2, i64 %t3398, i64 %t3399, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3405
else899:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_810"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3409 = icmp eq i64 %argc, 1
  br i1 %t3409, label %argok901, label %arityerr900
arityerr900:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.298)
  unreachable
argok901:
  %t3410 = and i64 %self, -8
  %t3411 = inttoptr i64 %t3410 to ptr
  %t3412 = getelementptr i64, ptr %t3411, i64 1
  %t3413 = load i64, ptr %t3412
  %t3414 = or i64 %a0, %t3413
  %t3415 = and i64 %t3414, 7
  %t3416 = icmp eq i64 %t3415, 0
  br i1 %t3416, label %fixfast902, label %fixslow903
fixfast902:
  %t3417 = icmp eq i64 %a0, %t3413
  %t3418 = select i1 %t3417, i64 257, i64 1
  br label %fixmerge904
fixslow903:
  %t3419 = call i64 @rt_num_eq(i64 %a0, i64 %t3413)
  br label %fixmerge904
fixmerge904:
  %t3420 = phi i64 [ %t3418, %fixfast902 ], [ %t3419, %fixslow903 ]
  %t3421 = icmp ne i64 %t3420, 1
  br i1 %t3421, label %then905, label %else906
then905:
  %t3422 = and i64 %self, -8
  %t3423 = inttoptr i64 %t3422 to ptr
  %t3424 = getelementptr i64, ptr %t3423, i64 2
  %t3425 = load i64, ptr %t3424
  %t3426 = or i64 %a0, %t3425
  %t3427 = and i64 %t3426, 7
  %t3428 = icmp eq i64 %t3427, 0
  br i1 %t3428, label %fixfast908, label %fixslow909
fixfast908:
  %t3429 = icmp eq i64 %a0, %t3425
  %t3430 = select i1 %t3429, i64 257, i64 1
  br label %fixmerge910
fixslow909:
  %t3431 = call i64 @rt_num_eq(i64 %a0, i64 %t3425)
  br label %fixmerge910
fixmerge910:
  %t3432 = phi i64 [ %t3430, %fixfast908 ], [ %t3431, %fixslow909 ]
  br label %merge907
else906:
  br label %merge907
merge907:
  %t3433 = phi i64 [ %t3432, %fixmerge910 ], [ 1, %else906 ]
  %t3434 = icmp ne i64 %t3433, 1
  br i1 %t3434, label %then911, label %else912
then911:
  ret i64 0
else912:
  %t3435 = and i64 %self, -8
  %t3436 = inttoptr i64 %t3435 to ptr
  %t3437 = getelementptr i64, ptr %t3436, i64 1
  %t3438 = load i64, ptr %t3437
  %t3439 = or i64 %a0, %t3438
  %t3440 = and i64 %t3439, 7
  %t3441 = icmp eq i64 %t3440, 0
  br i1 %t3441, label %fixfast913, label %fixslow914
fixfast913:
  %t3442 = icmp eq i64 %a0, %t3438
  %t3443 = select i1 %t3442, i64 257, i64 1
  br label %fixmerge915
fixslow914:
  %t3444 = call i64 @rt_num_eq(i64 %a0, i64 %t3438)
  br label %fixmerge915
fixmerge915:
  %t3445 = phi i64 [ %t3443, %fixfast913 ], [ %t3444, %fixslow914 ]
  %t3446 = icmp ne i64 %t3445, 1
  br i1 %t3446, label %then916, label %else917
then916:
  ret i64 -8
else917:
  %t3447 = and i64 %self, -8
  %t3448 = inttoptr i64 %t3447 to ptr
  %t3449 = getelementptr i64, ptr %t3448, i64 2
  %t3450 = load i64, ptr %t3449
  %t3451 = or i64 %a0, %t3450
  %t3452 = and i64 %t3451, 7
  %t3453 = icmp eq i64 %t3452, 0
  br i1 %t3453, label %fixfast918, label %fixslow919
fixfast918:
  %t3454 = icmp eq i64 %a0, %t3450
  %t3455 = select i1 %t3454, i64 257, i64 1
  br label %fixmerge920
fixslow919:
  %t3456 = call i64 @rt_num_eq(i64 %a0, i64 %t3450)
  br label %fixmerge920
fixmerge920:
  %t3457 = phi i64 [ %t3455, %fixfast918 ], [ %t3456, %fixslow919 ]
  %t3458 = icmp ne i64 %t3457, 1
  br i1 %t3458, label %then921, label %else922
then921:
  ret i64 8
else922:
  %t3459 = and i64 %self, -8
  %t3460 = inttoptr i64 %t3459 to ptr
  %t3461 = getelementptr i64, ptr %t3460, i64 3
  %t3462 = load i64, ptr %t3461
  %t3463 = call i64 @rt_string_ref(i64 %t3462, i64 %a0)
  %t3464 = call i64 @rt_char_to_integer(i64 %t3463)
  %t3465 = and i64 %self, -8
  %t3466 = inttoptr i64 %t3465 to ptr
  %t3467 = getelementptr i64, ptr %t3466, i64 4
  %t3468 = load i64, ptr %t3467
  %t3469 = call i64 @rt_string_ref(i64 %t3468, i64 %a0)
  %t3470 = call i64 @rt_char_to_integer(i64 %t3469)
  %t3471 = or i64 %t3464, %t3470
  %t3472 = and i64 %t3471, 7
  %t3473 = icmp eq i64 %t3472, 0
  br i1 %t3473, label %fixfast923, label %fixslow924
fixfast923:
  %t3474 = icmp slt i64 %t3464, %t3470
  %t3475 = select i1 %t3474, i64 257, i64 1
  br label %fixmerge925
fixslow924:
  %t3476 = call i64 @rt_lt(i64 %t3464, i64 %t3470)
  br label %fixmerge925
fixmerge925:
  %t3477 = phi i64 [ %t3475, %fixfast923 ], [ %t3476, %fixslow924 ]
  %t3478 = icmp ne i64 %t3477, 1
  br i1 %t3478, label %then926, label %else927
then926:
  ret i64 -8
else927:
  %t3479 = or i64 %t3470, %t3464
  %t3480 = and i64 %t3479, 7
  %t3481 = icmp eq i64 %t3480, 0
  br i1 %t3481, label %fixfast928, label %fixslow929
fixfast928:
  %t3482 = icmp slt i64 %t3470, %t3464
  %t3483 = select i1 %t3482, i64 257, i64 1
  br label %fixmerge930
fixslow929:
  %t3484 = call i64 @rt_lt(i64 %t3470, i64 %t3464)
  br label %fixmerge930
fixmerge930:
  %t3485 = phi i64 [ %t3483, %fixfast928 ], [ %t3484, %fixslow929 ]
  %t3486 = icmp ne i64 %t3485, 1
  br i1 %t3486, label %then931, label %else932
then931:
  ret i64 8
else932:
  %t3487 = or i64 %a0, 8
  %t3488 = and i64 %t3487, 7
  %t3489 = icmp eq i64 %t3488, 0
  br i1 %t3489, label %fixfast933, label %fixslow934
fixfast933:
  %t3490 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3491 = extractvalue {i64, i1} %t3490, 0
  %t3492 = extractvalue {i64, i1} %t3490, 1
  br i1 %t3492, label %fixslow934, label %fixmerge935
fixslow934:
  %t3493 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge935
fixmerge935:
  %t3494 = phi i64 [ %t3491, %fixfast933 ], [ %t3493, %fixslow934 ]
  %t3495 = musttail call fastcc i64 @"scheme.base:code_810"(i64 %self, i64 1, i64 %t3494, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3495
}

define fastcc i64 @"scheme.base:code:str-cmp"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3496 = icmp eq i64 %argc, 2
  br i1 %t3496, label %argok937, label %arityerr936
arityerr936:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.300)
  unreachable
argok937:
  %t3497 = call i64 @rt_string_length(i64 %a0)
  %t3498 = call i64 @rt_string_length(i64 %a1)
  %t3499 = call ptr @rt_alloc_words(i64 6)
  %t3500 = ptrtoint ptr %t3499 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_810" to i64), ptr %t3499
  %t3501 = or i64 %t3500, 4
  %t3502 = getelementptr i64, ptr %t3499, i64 1
  store i64 %t3497, ptr %t3502
  %t3503 = getelementptr i64, ptr %t3499, i64 2
  store i64 %t3498, ptr %t3503
  %t3504 = getelementptr i64, ptr %t3499, i64 3
  store i64 %a0, ptr %t3504
  %t3505 = getelementptr i64, ptr %t3499, i64 4
  store i64 %a1, ptr %t3505
  %t3506 = getelementptr i64, ptr %t3499, i64 5
  store i64 %t3501, ptr %t3506
  %t3507 = musttail call fastcc i64 @"scheme.base:code_810"(i64 %t3501, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3507
}

define fastcc i64 @"scheme.base:code:str-chain?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3511 = icmp eq i64 %argc, 3
  br i1 %t3511, label %argok939, label %arityerr938
arityerr938:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.302)
  unreachable
argok939:
  %t3512 = call i64 @rt_null_p(i64 %a2)
  %t3513 = icmp ne i64 %t3512, 1
  br i1 %t3513, label %then940, label %else941
then940:
  ret i64 257
else941:
  %t3514 = call i64 @rt_car(i64 %a2)
  call void @rt_check_callable(i64 %a0)
  %t3515 = and i64 %a0, -8
  %t3516 = inttoptr i64 %t3515 to ptr
  %t3517 = load i64, ptr %t3516
  %t3518 = inttoptr i64 %t3517 to ptr
  %t3519 = call fastcc i64%t3518(i64 %a0, i64 2, i64 %a1, i64 %t3514, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3520 = icmp ne i64 %t3519, 1
  br i1 %t3520, label %then942, label %else943
then942:
  %t3521 = call i64 @rt_car(i64 %a2)
  %t3522 = call i64 @rt_cdr(i64 %a2)
  %t3523 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3523)
  %t3524 = and i64 %t3523, -8
  %t3525 = inttoptr i64 %t3524 to ptr
  %t3526 = load i64, ptr %t3525
  %t3527 = inttoptr i64 %t3526 to ptr
  %t3528 = musttail call fastcc i64 %t3527(i64 %t3523, i64 3, i64 %a0, i64 %t3521, i64 %t3522, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3528
else943:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:str-chain-list?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3532 = icmp eq i64 %argc, 2
  br i1 %t3532, label %argok945, label %arityerr944
arityerr944:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.304)
  unreachable
argok945:
  %t3533 = call i64 @rt_null_p(i64 %a1)
  %t3534 = icmp ne i64 %t3533, 1
  br i1 %t3534, label %then946, label %else947
then946:
  ret i64 257
else947:
  %t3535 = call i64 @rt_car(i64 %a1)
  %t3536 = call i64 @rt_cdr(i64 %a1)
  %t3537 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3537)
  %t3538 = and i64 %t3537, -8
  %t3539 = inttoptr i64 %t3538 to ptr
  %t3540 = load i64, ptr %t3539
  %t3541 = inttoptr i64 %t3540 to ptr
  %t3542 = musttail call fastcc i64 %t3541(i64 %t3537, i64 3, i64 %a0, i64 %t3535, i64 %t3536, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3542
}

define fastcc i64 @"scheme.base:code_825"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3546 = icmp eq i64 %argc, 2
  br i1 %t3546, label %argok949, label %arityerr948
arityerr948:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok949:
  %t3547 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3547)
  %t3548 = and i64 %t3547, -8
  %t3549 = inttoptr i64 %t3548 to ptr
  %t3550 = load i64, ptr %t3549
  %t3551 = inttoptr i64 %t3550 to ptr
  %t3552 = call fastcc i64%t3551(i64 %t3547, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3553 = or i64 %t3552, 0
  %t3554 = and i64 %t3553, 7
  %t3555 = icmp eq i64 %t3554, 0
  br i1 %t3555, label %fixfast950, label %fixslow951
fixfast950:
  %t3556 = icmp slt i64 %t3552, 0
  %t3557 = select i1 %t3556, i64 257, i64 1
  br label %fixmerge952
fixslow951:
  %t3558 = call i64 @rt_lt(i64 %t3552, i64 0)
  br label %fixmerge952
fixmerge952:
  %t3559 = phi i64 [ %t3557, %fixfast950 ], [ %t3558, %fixslow951 ]
  ret i64 %t3559
}

define fastcc i64 @"scheme.base:code:string<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3560 = icmp sge i64 %argc, 0
  br i1 %t3560, label %argok954, label %arityerr953
arityerr953:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.306)
  unreachable
argok954:
  %t3561 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3561
  %t3562 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3562
  %t3563 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3563
  %t3564 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3564
  %t3565 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3565
  %t3566 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3566
  %t3567 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3567
  %t3568 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3568
  %t3569 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3570 = ptrtoint ptr @"clo.scheme.base:code_825" to i64
  %t3571 = or i64 %t3570, 4
  %t3572 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3572)
  %t3573 = and i64 %t3572, -8
  %t3574 = inttoptr i64 %t3573 to ptr
  %t3575 = load i64, ptr %t3574
  %t3576 = inttoptr i64 %t3575 to ptr
  %t3577 = musttail call fastcc i64 %t3576(i64 %t3572, i64 2, i64 %t3571, i64 %t3569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3577
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3578 = ptrtoint ptr @"clo.scheme.base:code_825" to i64
  %t3579 = or i64 %t3578, 4
  %t3580 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3580)
  %t3581 = and i64 %t3580, -8
  %t3582 = inttoptr i64 %t3581 to ptr
  %t3583 = load i64, ptr %t3582
  %t3584 = inttoptr i64 %t3583 to ptr
  %t3585 = musttail call fastcc i64 %t3584(i64 %t3580, i64 2, i64 %t3579, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3585
}

define fastcc i64 @"scheme.base:code_833"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3589 = icmp eq i64 %argc, 2
  br i1 %t3589, label %argok956, label %arityerr955
arityerr955:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok956:
  %t3590 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3590)
  %t3591 = and i64 %t3590, -8
  %t3592 = inttoptr i64 %t3591 to ptr
  %t3593 = load i64, ptr %t3592
  %t3594 = inttoptr i64 %t3593 to ptr
  %t3595 = call fastcc i64%t3594(i64 %t3590, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3596 = or i64 0, %t3595
  %t3597 = and i64 %t3596, 7
  %t3598 = icmp eq i64 %t3597, 0
  br i1 %t3598, label %fixfast957, label %fixslow958
fixfast957:
  %t3599 = icmp slt i64 0, %t3595
  %t3600 = select i1 %t3599, i64 257, i64 1
  br label %fixmerge959
fixslow958:
  %t3601 = call i64 @rt_lt(i64 0, i64 %t3595)
  br label %fixmerge959
fixmerge959:
  %t3602 = phi i64 [ %t3600, %fixfast957 ], [ %t3601, %fixslow958 ]
  ret i64 %t3602
}

define fastcc i64 @"scheme.base:code:string>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3603 = icmp sge i64 %argc, 0
  br i1 %t3603, label %argok961, label %arityerr960
arityerr960:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.308)
  unreachable
argok961:
  %t3604 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3604
  %t3605 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3605
  %t3606 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3606
  %t3607 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3607
  %t3608 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3608
  %t3609 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3609
  %t3610 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3610
  %t3611 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3611
  %t3612 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3613 = ptrtoint ptr @"clo.scheme.base:code_833" to i64
  %t3614 = or i64 %t3613, 4
  %t3615 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3615)
  %t3616 = and i64 %t3615, -8
  %t3617 = inttoptr i64 %t3616 to ptr
  %t3618 = load i64, ptr %t3617
  %t3619 = inttoptr i64 %t3618 to ptr
  %t3620 = musttail call fastcc i64 %t3619(i64 %t3615, i64 2, i64 %t3614, i64 %t3612, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3620
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3621 = ptrtoint ptr @"clo.scheme.base:code_833" to i64
  %t3622 = or i64 %t3621, 4
  %t3623 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3623)
  %t3624 = and i64 %t3623, -8
  %t3625 = inttoptr i64 %t3624 to ptr
  %t3626 = load i64, ptr %t3625
  %t3627 = inttoptr i64 %t3626 to ptr
  %t3628 = musttail call fastcc i64 %t3627(i64 %t3623, i64 2, i64 %t3622, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3628
}

define fastcc i64 @"scheme.base:code_841"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3632 = icmp eq i64 %argc, 2
  br i1 %t3632, label %argok963, label %arityerr962
arityerr962:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok963:
  %t3633 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3633)
  %t3634 = and i64 %t3633, -8
  %t3635 = inttoptr i64 %t3634 to ptr
  %t3636 = load i64, ptr %t3635
  %t3637 = inttoptr i64 %t3636 to ptr
  %t3638 = call fastcc i64%t3637(i64 %t3633, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3639 = or i64 0, %t3638
  %t3640 = and i64 %t3639, 7
  %t3641 = icmp eq i64 %t3640, 0
  br i1 %t3641, label %fixfast964, label %fixslow965
fixfast964:
  %t3642 = icmp slt i64 0, %t3638
  %t3643 = select i1 %t3642, i64 257, i64 1
  br label %fixmerge966
fixslow965:
  %t3644 = call i64 @rt_lt(i64 0, i64 %t3638)
  br label %fixmerge966
fixmerge966:
  %t3645 = phi i64 [ %t3643, %fixfast964 ], [ %t3644, %fixslow965 ]
  %t3646 = call i64 @rt_not(i64 %t3645)
  ret i64 %t3646
}

define fastcc i64 @"scheme.base:code:string<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3647 = icmp sge i64 %argc, 0
  br i1 %t3647, label %argok968, label %arityerr967
arityerr967:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.310)
  unreachable
argok968:
  %t3648 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3648
  %t3649 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3649
  %t3650 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3650
  %t3651 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3651
  %t3652 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3652
  %t3653 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3653
  %t3654 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3654
  %t3655 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3655
  %t3656 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3657 = ptrtoint ptr @"clo.scheme.base:code_841" to i64
  %t3658 = or i64 %t3657, 4
  %t3659 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3659)
  %t3660 = and i64 %t3659, -8
  %t3661 = inttoptr i64 %t3660 to ptr
  %t3662 = load i64, ptr %t3661
  %t3663 = inttoptr i64 %t3662 to ptr
  %t3664 = musttail call fastcc i64 %t3663(i64 %t3659, i64 2, i64 %t3658, i64 %t3656, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3664
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3665 = ptrtoint ptr @"clo.scheme.base:code_841" to i64
  %t3666 = or i64 %t3665, 4
  %t3667 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3667)
  %t3668 = and i64 %t3667, -8
  %t3669 = inttoptr i64 %t3668 to ptr
  %t3670 = load i64, ptr %t3669
  %t3671 = inttoptr i64 %t3670 to ptr
  %t3672 = musttail call fastcc i64 %t3671(i64 %t3667, i64 2, i64 %t3666, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3672
}

define fastcc i64 @"scheme.base:code_849"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3676 = icmp eq i64 %argc, 2
  br i1 %t3676, label %argok970, label %arityerr969
arityerr969:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok970:
  %t3677 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3677)
  %t3678 = and i64 %t3677, -8
  %t3679 = inttoptr i64 %t3678 to ptr
  %t3680 = load i64, ptr %t3679
  %t3681 = inttoptr i64 %t3680 to ptr
  %t3682 = call fastcc i64%t3681(i64 %t3677, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3683 = or i64 %t3682, 0
  %t3684 = and i64 %t3683, 7
  %t3685 = icmp eq i64 %t3684, 0
  br i1 %t3685, label %fixfast971, label %fixslow972
fixfast971:
  %t3686 = icmp slt i64 %t3682, 0
  %t3687 = select i1 %t3686, i64 257, i64 1
  br label %fixmerge973
fixslow972:
  %t3688 = call i64 @rt_lt(i64 %t3682, i64 0)
  br label %fixmerge973
fixmerge973:
  %t3689 = phi i64 [ %t3687, %fixfast971 ], [ %t3688, %fixslow972 ]
  %t3690 = call i64 @rt_not(i64 %t3689)
  ret i64 %t3690
}

define fastcc i64 @"scheme.base:code:string>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3691 = icmp sge i64 %argc, 0
  br i1 %t3691, label %argok975, label %arityerr974
arityerr974:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.312)
  unreachable
argok975:
  %t3692 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3692
  %t3693 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3693
  %t3694 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3694
  %t3695 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3695
  %t3696 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3696
  %t3697 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3697
  %t3698 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3698
  %t3699 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3699
  %t3700 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3701 = ptrtoint ptr @"clo.scheme.base:code_849" to i64
  %t3702 = or i64 %t3701, 4
  %t3703 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3703)
  %t3704 = and i64 %t3703, -8
  %t3705 = inttoptr i64 %t3704 to ptr
  %t3706 = load i64, ptr %t3705
  %t3707 = inttoptr i64 %t3706 to ptr
  %t3708 = musttail call fastcc i64 %t3707(i64 %t3703, i64 2, i64 %t3702, i64 %t3700, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3708
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3709 = ptrtoint ptr @"clo.scheme.base:code_849" to i64
  %t3710 = or i64 %t3709, 4
  %t3711 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3711)
  %t3712 = and i64 %t3711, -8
  %t3713 = inttoptr i64 %t3712 to ptr
  %t3714 = load i64, ptr %t3713
  %t3715 = inttoptr i64 %t3714 to ptr
  %t3716 = musttail call fastcc i64 %t3715(i64 %t3711, i64 2, i64 %t3710, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3716
}

define fastcc i64 @"scheme.base:code_862"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3720 = icmp eq i64 %argc, 2
  br i1 %t3720, label %argok977, label %arityerr976
arityerr976:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.314)
  unreachable
argok977:
  %t3721 = and i64 %self, -8
  %t3722 = inttoptr i64 %t3721 to ptr
  %t3723 = getelementptr i64, ptr %t3722, i64 1
  %t3724 = load i64, ptr %t3723
  %t3725 = or i64 %a0, %t3724
  %t3726 = and i64 %t3725, 7
  %t3727 = icmp eq i64 %t3726, 0
  br i1 %t3727, label %fixfast978, label %fixslow979
fixfast978:
  %t3728 = icmp slt i64 %a0, %t3724
  %t3729 = select i1 %t3728, i64 257, i64 1
  br label %fixmerge980
fixslow979:
  %t3730 = call i64 @rt_lt(i64 %a0, i64 %t3724)
  br label %fixmerge980
fixmerge980:
  %t3731 = phi i64 [ %t3729, %fixfast978 ], [ %t3730, %fixslow979 ]
  %t3732 = icmp ne i64 %t3731, 1
  br i1 %t3732, label %then981, label %else982
then981:
  ret i64 %a1
else982:
  %t3733 = or i64 %a0, 8
  %t3734 = and i64 %t3733, 7
  %t3735 = icmp eq i64 %t3734, 0
  br i1 %t3735, label %fixfast983, label %fixslow984
fixfast983:
  %t3736 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t3737 = extractvalue {i64, i1} %t3736, 0
  %t3738 = extractvalue {i64, i1} %t3736, 1
  br i1 %t3738, label %fixslow984, label %fixmerge985
fixslow984:
  %t3739 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge985
fixmerge985:
  %t3740 = phi i64 [ %t3737, %fixfast983 ], [ %t3739, %fixslow984 ]
  %t3741 = and i64 %self, -8
  %t3742 = inttoptr i64 %t3741 to ptr
  %t3743 = getelementptr i64, ptr %t3742, i64 3
  %t3744 = load i64, ptr %t3743
  %t3745 = call i64 @rt_vector_ref(i64 %t3744, i64 %a0)
  %t3746 = call i64 @rt_cons(i64 %t3745, i64 %a1)
  %t3747 = musttail call fastcc i64 @"scheme.base:code_862"(i64 %self, i64 2, i64 %t3740, i64 %t3746, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3747
}

define fastcc i64 @"scheme.base:code:vector->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3748 = icmp sge i64 %argc, 1
  br i1 %t3748, label %argok987, label %arityerr986
arityerr986:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.316)
  unreachable
argok987:
  %t3749 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3749
  %t3750 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3750
  %t3751 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3751
  %t3752 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3752
  %t3753 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3753
  %t3754 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3754
  %t3755 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3755
  %t3756 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3756
  %t3757 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t3758 = call i64 @rt_vector_length(i64 %a0)
  %t3759 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3759)
  %t3760 = and i64 %t3759, -8
  %t3761 = inttoptr i64 %t3760 to ptr
  %t3762 = load i64, ptr %t3761
  %t3763 = inttoptr i64 %t3762 to ptr
  %t3764 = call fastcc i64%t3763(i64 %t3759, i64 1, i64 %t3757, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3765 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3765)
  %t3766 = and i64 %t3765, -8
  %t3767 = inttoptr i64 %t3766 to ptr
  %t3768 = load i64, ptr %t3767
  %t3769 = inttoptr i64 %t3768 to ptr
  %t3770 = call fastcc i64%t3769(i64 %t3765, i64 2, i64 %t3757, i64 %t3758, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3771 = load i64, ptr @.sym.slot.318
  %t3772 = icmp eq i64 %t3771, 0
  br i1 %t3772, label %intern988, label %interned989
intern988:
  %t3773 = call i64 @rt_intern(ptr @.str.sym.317)
  store i64 %t3773, ptr @.sym.slot.318
  br label %interned989
interned989:
  %t3774 = phi i64 [ %t3771, %argok987 ], [ %t3773, %intern988 ]
  %t3775 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3775)
  %t3776 = and i64 %t3775, -8
  %t3777 = inttoptr i64 %t3776 to ptr
  %t3778 = load i64, ptr %t3777
  %t3779 = inttoptr i64 %t3778 to ptr
  %t3780 = call fastcc i64%t3779(i64 %t3775, i64 4, i64 %t3774, i64 %t3764, i64 %t3770, i64 %t3758, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3781 = call ptr @rt_alloc_words(i64 4)
  %t3782 = ptrtoint ptr %t3781 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_862" to i64), ptr %t3781
  %t3783 = or i64 %t3782, 4
  %t3784 = getelementptr i64, ptr %t3781, i64 1
  store i64 %t3764, ptr %t3784
  %t3785 = getelementptr i64, ptr %t3781, i64 2
  store i64 %t3783, ptr %t3785
  %t3786 = getelementptr i64, ptr %t3781, i64 3
  store i64 %a0, ptr %t3786
  %t3787 = or i64 %t3770, 8
  %t3788 = and i64 %t3787, 7
  %t3789 = icmp eq i64 %t3788, 0
  br i1 %t3789, label %fixfast990, label %fixslow991
fixfast990:
  %t3790 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3770, i64 8)
  %t3791 = extractvalue {i64, i1} %t3790, 0
  %t3792 = extractvalue {i64, i1} %t3790, 1
  br i1 %t3792, label %fixslow991, label %fixmerge992
fixslow991:
  %t3793 = call i64 @rt_sub(i64 %t3770, i64 8)
  br label %fixmerge992
fixmerge992:
  %t3794 = phi i64 [ %t3791, %fixfast990 ], [ %t3793, %fixslow991 ]
  %t3795 = musttail call fastcc i64 @"scheme.base:code_862"(i64 %t3783, i64 2, i64 %t3794, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3795
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3796 = call i64 @rt_vector_length(i64 %a0)
  %t3797 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3797)
  %t3798 = and i64 %t3797, -8
  %t3799 = inttoptr i64 %t3798 to ptr
  %t3800 = load i64, ptr %t3799
  %t3801 = inttoptr i64 %t3800 to ptr
  %t3802 = call fastcc i64%t3801(i64 %t3797, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3803 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3803)
  %t3804 = and i64 %t3803, -8
  %t3805 = inttoptr i64 %t3804 to ptr
  %t3806 = load i64, ptr %t3805
  %t3807 = inttoptr i64 %t3806 to ptr
  %t3808 = call fastcc i64%t3807(i64 %t3803, i64 2, i64 2, i64 %t3796, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3809 = load i64, ptr @.sym.slot.318
  %t3810 = icmp eq i64 %t3809, 0
  br i1 %t3810, label %intern993, label %interned994
intern993:
  %t3811 = call i64 @rt_intern(ptr @.str.sym.317)
  store i64 %t3811, ptr @.sym.slot.318
  br label %interned994
interned994:
  %t3812 = phi i64 [ %t3809, %entry ], [ %t3811, %intern993 ]
  %t3813 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3813)
  %t3814 = and i64 %t3813, -8
  %t3815 = inttoptr i64 %t3814 to ptr
  %t3816 = load i64, ptr %t3815
  %t3817 = inttoptr i64 %t3816 to ptr
  %t3818 = call fastcc i64%t3817(i64 %t3813, i64 4, i64 %t3812, i64 %t3802, i64 %t3808, i64 %t3796, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3819 = call ptr @rt_alloc_words(i64 4)
  %t3820 = ptrtoint ptr %t3819 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_862" to i64), ptr %t3819
  %t3821 = or i64 %t3820, 4
  %t3822 = getelementptr i64, ptr %t3819, i64 1
  store i64 %t3802, ptr %t3822
  %t3823 = getelementptr i64, ptr %t3819, i64 2
  store i64 %t3821, ptr %t3823
  %t3824 = getelementptr i64, ptr %t3819, i64 3
  store i64 %a0, ptr %t3824
  %t3825 = or i64 %t3808, 8
  %t3826 = and i64 %t3825, 7
  %t3827 = icmp eq i64 %t3826, 0
  br i1 %t3827, label %fixfast995, label %fixslow996
fixfast995:
  %t3828 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3808, i64 8)
  %t3829 = extractvalue {i64, i1} %t3828, 0
  %t3830 = extractvalue {i64, i1} %t3828, 1
  br i1 %t3830, label %fixslow996, label %fixmerge997
fixslow996:
  %t3831 = call i64 @rt_sub(i64 %t3808, i64 8)
  br label %fixmerge997
fixmerge997:
  %t3832 = phi i64 [ %t3829, %fixfast995 ], [ %t3831, %fixslow996 ]
  %t3833 = musttail call fastcc i64 @"scheme.base:code_862"(i64 %t3821, i64 2, i64 %t3832, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3833
}

define fastcc i64 @"scheme.base:code_875"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3837 = icmp eq i64 %argc, 1
  br i1 %t3837, label %argok999, label %arityerr998
arityerr998:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.320)
  unreachable
argok999:
  %t3838 = and i64 %self, -8
  %t3839 = inttoptr i64 %t3838 to ptr
  %t3840 = getelementptr i64, ptr %t3839, i64 1
  %t3841 = load i64, ptr %t3840
  %t3842 = or i64 %a0, %t3841
  %t3843 = and i64 %t3842, 7
  %t3844 = icmp eq i64 %t3843, 0
  br i1 %t3844, label %fixfast1000, label %fixslow1001
fixfast1000:
  %t3845 = icmp eq i64 %a0, %t3841
  %t3846 = select i1 %t3845, i64 257, i64 1
  br label %fixmerge1002
fixslow1001:
  %t3847 = call i64 @rt_num_eq(i64 %a0, i64 %t3841)
  br label %fixmerge1002
fixmerge1002:
  %t3848 = phi i64 [ %t3846, %fixfast1000 ], [ %t3847, %fixslow1001 ]
  %t3849 = icmp ne i64 %t3848, 1
  br i1 %t3849, label %then1003, label %else1004
then1003:
  %t3850 = and i64 %self, -8
  %t3851 = inttoptr i64 %t3850 to ptr
  %t3852 = getelementptr i64, ptr %t3851, i64 2
  %t3853 = load i64, ptr %t3852
  ret i64 %t3853
else1004:
  %t3854 = and i64 %self, -8
  %t3855 = inttoptr i64 %t3854 to ptr
  %t3856 = getelementptr i64, ptr %t3855, i64 2
  %t3857 = load i64, ptr %t3856
  %t3858 = and i64 %self, -8
  %t3859 = inttoptr i64 %t3858 to ptr
  %t3860 = getelementptr i64, ptr %t3859, i64 3
  %t3861 = load i64, ptr %t3860
  %t3862 = or i64 %a0, %t3861
  %t3863 = and i64 %t3862, 7
  %t3864 = icmp eq i64 %t3863, 0
  br i1 %t3864, label %fixfast1005, label %fixslow1006
fixfast1005:
  %t3865 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t3861)
  %t3866 = extractvalue {i64, i1} %t3865, 0
  %t3867 = extractvalue {i64, i1} %t3865, 1
  br i1 %t3867, label %fixslow1006, label %fixmerge1007
fixslow1006:
  %t3868 = call i64 @rt_sub(i64 %a0, i64 %t3861)
  br label %fixmerge1007
fixmerge1007:
  %t3869 = phi i64 [ %t3866, %fixfast1005 ], [ %t3868, %fixslow1006 ]
  %t3870 = and i64 %self, -8
  %t3871 = inttoptr i64 %t3870 to ptr
  %t3872 = getelementptr i64, ptr %t3871, i64 4
  %t3873 = load i64, ptr %t3872
  %t3874 = call i64 @rt_vector_ref(i64 %t3873, i64 %a0)
  %t3875 = call i64 @rt_vector_set(i64 %t3857, i64 %t3869, i64 %t3874)
  %t3876 = or i64 %a0, 8
  %t3877 = and i64 %t3876, 7
  %t3878 = icmp eq i64 %t3877, 0
  br i1 %t3878, label %fixfast1008, label %fixslow1009
fixfast1008:
  %t3879 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3880 = extractvalue {i64, i1} %t3879, 0
  %t3881 = extractvalue {i64, i1} %t3879, 1
  br i1 %t3881, label %fixslow1009, label %fixmerge1010
fixslow1009:
  %t3882 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1010
fixmerge1010:
  %t3883 = phi i64 [ %t3880, %fixfast1008 ], [ %t3882, %fixslow1009 ]
  %t3884 = musttail call fastcc i64 @"scheme.base:code_875"(i64 %self, i64 1, i64 %t3883, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3884
}

define fastcc i64 @"scheme.base:code:vector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3885 = icmp sge i64 %argc, 1
  br i1 %t3885, label %argok1012, label %arityerr1011
arityerr1011:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.322)
  unreachable
argok1012:
  %t3886 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3886
  %t3887 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3887
  %t3888 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3888
  %t3889 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3889
  %t3890 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3890
  %t3891 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3891
  %t3892 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3892
  %t3893 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3893
  %t3894 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t3895 = call i64 @rt_vector_length(i64 %a0)
  %t3896 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3896)
  %t3897 = and i64 %t3896, -8
  %t3898 = inttoptr i64 %t3897 to ptr
  %t3899 = load i64, ptr %t3898
  %t3900 = inttoptr i64 %t3899 to ptr
  %t3901 = call fastcc i64%t3900(i64 %t3896, i64 1, i64 %t3894, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3902 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3902)
  %t3903 = and i64 %t3902, -8
  %t3904 = inttoptr i64 %t3903 to ptr
  %t3905 = load i64, ptr %t3904
  %t3906 = inttoptr i64 %t3905 to ptr
  %t3907 = call fastcc i64%t3906(i64 %t3902, i64 2, i64 %t3894, i64 %t3895, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3908 = load i64, ptr @.sym.slot.324
  %t3909 = icmp eq i64 %t3908, 0
  br i1 %t3909, label %intern1013, label %interned1014
intern1013:
  %t3910 = call i64 @rt_intern(ptr @.str.sym.323)
  store i64 %t3910, ptr @.sym.slot.324
  br label %interned1014
interned1014:
  %t3911 = phi i64 [ %t3908, %argok1012 ], [ %t3910, %intern1013 ]
  %t3912 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3912)
  %t3913 = and i64 %t3912, -8
  %t3914 = inttoptr i64 %t3913 to ptr
  %t3915 = load i64, ptr %t3914
  %t3916 = inttoptr i64 %t3915 to ptr
  %t3917 = call fastcc i64%t3916(i64 %t3912, i64 4, i64 %t3911, i64 %t3901, i64 %t3907, i64 %t3895, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3918 = or i64 %t3907, %t3901
  %t3919 = and i64 %t3918, 7
  %t3920 = icmp eq i64 %t3919, 0
  br i1 %t3920, label %fixfast1015, label %fixslow1016
fixfast1015:
  %t3921 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3907, i64 %t3901)
  %t3922 = extractvalue {i64, i1} %t3921, 0
  %t3923 = extractvalue {i64, i1} %t3921, 1
  br i1 %t3923, label %fixslow1016, label %fixmerge1017
fixslow1016:
  %t3924 = call i64 @rt_sub(i64 %t3907, i64 %t3901)
  br label %fixmerge1017
fixmerge1017:
  %t3925 = phi i64 [ %t3922, %fixfast1015 ], [ %t3924, %fixslow1016 ]
  %t3926 = call i64 @rt_make_vector(i64 %t3925, i64 0)
  %t3927 = call ptr @rt_alloc_words(i64 6)
  %t3928 = ptrtoint ptr %t3927 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_875" to i64), ptr %t3927
  %t3929 = or i64 %t3928, 4
  %t3930 = getelementptr i64, ptr %t3927, i64 1
  store i64 %t3907, ptr %t3930
  %t3931 = getelementptr i64, ptr %t3927, i64 2
  store i64 %t3926, ptr %t3931
  %t3932 = getelementptr i64, ptr %t3927, i64 3
  store i64 %t3901, ptr %t3932
  %t3933 = getelementptr i64, ptr %t3927, i64 4
  store i64 %a0, ptr %t3933
  %t3934 = getelementptr i64, ptr %t3927, i64 5
  store i64 %t3929, ptr %t3934
  %t3935 = musttail call fastcc i64 @"scheme.base:code_875"(i64 %t3929, i64 1, i64 %t3901, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3935
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3936 = call i64 @rt_vector_length(i64 %a0)
  %t3937 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3937)
  %t3938 = and i64 %t3937, -8
  %t3939 = inttoptr i64 %t3938 to ptr
  %t3940 = load i64, ptr %t3939
  %t3941 = inttoptr i64 %t3940 to ptr
  %t3942 = call fastcc i64%t3941(i64 %t3937, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3943 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3943)
  %t3944 = and i64 %t3943, -8
  %t3945 = inttoptr i64 %t3944 to ptr
  %t3946 = load i64, ptr %t3945
  %t3947 = inttoptr i64 %t3946 to ptr
  %t3948 = call fastcc i64%t3947(i64 %t3943, i64 2, i64 2, i64 %t3936, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3949 = load i64, ptr @.sym.slot.324
  %t3950 = icmp eq i64 %t3949, 0
  br i1 %t3950, label %intern1018, label %interned1019
intern1018:
  %t3951 = call i64 @rt_intern(ptr @.str.sym.323)
  store i64 %t3951, ptr @.sym.slot.324
  br label %interned1019
interned1019:
  %t3952 = phi i64 [ %t3949, %entry ], [ %t3951, %intern1018 ]
  %t3953 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3953)
  %t3954 = and i64 %t3953, -8
  %t3955 = inttoptr i64 %t3954 to ptr
  %t3956 = load i64, ptr %t3955
  %t3957 = inttoptr i64 %t3956 to ptr
  %t3958 = call fastcc i64%t3957(i64 %t3953, i64 4, i64 %t3952, i64 %t3942, i64 %t3948, i64 %t3936, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3959 = or i64 %t3948, %t3942
  %t3960 = and i64 %t3959, 7
  %t3961 = icmp eq i64 %t3960, 0
  br i1 %t3961, label %fixfast1020, label %fixslow1021
fixfast1020:
  %t3962 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3948, i64 %t3942)
  %t3963 = extractvalue {i64, i1} %t3962, 0
  %t3964 = extractvalue {i64, i1} %t3962, 1
  br i1 %t3964, label %fixslow1021, label %fixmerge1022
fixslow1021:
  %t3965 = call i64 @rt_sub(i64 %t3948, i64 %t3942)
  br label %fixmerge1022
fixmerge1022:
  %t3966 = phi i64 [ %t3963, %fixfast1020 ], [ %t3965, %fixslow1021 ]
  %t3967 = call i64 @rt_make_vector(i64 %t3966, i64 0)
  %t3968 = call ptr @rt_alloc_words(i64 6)
  %t3969 = ptrtoint ptr %t3968 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_875" to i64), ptr %t3968
  %t3970 = or i64 %t3969, 4
  %t3971 = getelementptr i64, ptr %t3968, i64 1
  store i64 %t3948, ptr %t3971
  %t3972 = getelementptr i64, ptr %t3968, i64 2
  store i64 %t3967, ptr %t3972
  %t3973 = getelementptr i64, ptr %t3968, i64 3
  store i64 %t3942, ptr %t3973
  %t3974 = getelementptr i64, ptr %t3968, i64 4
  store i64 %a0, ptr %t3974
  %t3975 = getelementptr i64, ptr %t3968, i64 5
  store i64 %t3970, ptr %t3975
  %t3976 = musttail call fastcc i64 @"scheme.base:code_875"(i64 %t3970, i64 1, i64 %t3942, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3976
}

define fastcc i64 @"scheme.base:code_891"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3980 = icmp eq i64 %argc, 1
  br i1 %t3980, label %argok1024, label %arityerr1023
arityerr1023:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.326)
  unreachable
argok1024:
  %t3981 = and i64 %self, -8
  %t3982 = inttoptr i64 %t3981 to ptr
  %t3983 = getelementptr i64, ptr %t3982, i64 1
  %t3984 = load i64, ptr %t3983
  %t3985 = or i64 %a0, %t3984
  %t3986 = and i64 %t3985, 7
  %t3987 = icmp eq i64 %t3986, 0
  br i1 %t3987, label %fixfast1025, label %fixslow1026
fixfast1025:
  %t3988 = icmp eq i64 %a0, %t3984
  %t3989 = select i1 %t3988, i64 257, i64 1
  br label %fixmerge1027
fixslow1026:
  %t3990 = call i64 @rt_num_eq(i64 %a0, i64 %t3984)
  br label %fixmerge1027
fixmerge1027:
  %t3991 = phi i64 [ %t3989, %fixfast1025 ], [ %t3990, %fixslow1026 ]
  %t3992 = icmp ne i64 %t3991, 1
  br i1 %t3992, label %then1028, label %else1029
then1028:
  %t3993 = and i64 %self, -8
  %t3994 = inttoptr i64 %t3993 to ptr
  %t3995 = getelementptr i64, ptr %t3994, i64 3
  %t3996 = load i64, ptr %t3995
  %t3997 = call i64 @rt_cdr(i64 %t3996)
  %t3998 = and i64 %self, -8
  %t3999 = inttoptr i64 %t3998 to ptr
  %t4000 = getelementptr i64, ptr %t3999, i64 4
  %t4001 = load i64, ptr %t4000
  %t4002 = and i64 %self, -8
  %t4003 = inttoptr i64 %t4002 to ptr
  %t4004 = getelementptr i64, ptr %t4003, i64 1
  %t4005 = load i64, ptr %t4004
  %t4006 = or i64 %t4001, %t4005
  %t4007 = and i64 %t4006, 7
  %t4008 = icmp eq i64 %t4007, 0
  br i1 %t4008, label %fixfast1030, label %fixslow1031
fixfast1030:
  %t4009 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4001, i64 %t4005)
  %t4010 = extractvalue {i64, i1} %t4009, 0
  %t4011 = extractvalue {i64, i1} %t4009, 1
  br i1 %t4011, label %fixslow1031, label %fixmerge1032
fixslow1031:
  %t4012 = call i64 @rt_add(i64 %t4001, i64 %t4005)
  br label %fixmerge1032
fixmerge1032:
  %t4013 = phi i64 [ %t4010, %fixfast1030 ], [ %t4012, %fixslow1031 ]
  %t4014 = and i64 %self, -8
  %t4015 = inttoptr i64 %t4014 to ptr
  %t4016 = getelementptr i64, ptr %t4015, i64 2
  %t4017 = load i64, ptr %t4016
  %t4018 = musttail call fastcc i64 @"scheme.base:code_889"(i64 %t4017, i64 2, i64 %t3997, i64 %t4013, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4018
else1029:
  %t4019 = and i64 %self, -8
  %t4020 = inttoptr i64 %t4019 to ptr
  %t4021 = getelementptr i64, ptr %t4020, i64 5
  %t4022 = load i64, ptr %t4021
  %t4023 = and i64 %self, -8
  %t4024 = inttoptr i64 %t4023 to ptr
  %t4025 = getelementptr i64, ptr %t4024, i64 4
  %t4026 = load i64, ptr %t4025
  %t4027 = or i64 %t4026, %a0
  %t4028 = and i64 %t4027, 7
  %t4029 = icmp eq i64 %t4028, 0
  br i1 %t4029, label %fixfast1033, label %fixslow1034
fixfast1033:
  %t4030 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4026, i64 %a0)
  %t4031 = extractvalue {i64, i1} %t4030, 0
  %t4032 = extractvalue {i64, i1} %t4030, 1
  br i1 %t4032, label %fixslow1034, label %fixmerge1035
fixslow1034:
  %t4033 = call i64 @rt_add(i64 %t4026, i64 %a0)
  br label %fixmerge1035
fixmerge1035:
  %t4034 = phi i64 [ %t4031, %fixfast1033 ], [ %t4033, %fixslow1034 ]
  %t4035 = and i64 %self, -8
  %t4036 = inttoptr i64 %t4035 to ptr
  %t4037 = getelementptr i64, ptr %t4036, i64 6
  %t4038 = load i64, ptr %t4037
  %t4039 = call i64 @rt_vector_ref(i64 %t4038, i64 %a0)
  %t4040 = call i64 @rt_vector_set(i64 %t4022, i64 %t4034, i64 %t4039)
  %t4041 = or i64 %a0, 8
  %t4042 = and i64 %t4041, 7
  %t4043 = icmp eq i64 %t4042, 0
  br i1 %t4043, label %fixfast1036, label %fixslow1037
fixfast1036:
  %t4044 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4045 = extractvalue {i64, i1} %t4044, 0
  %t4046 = extractvalue {i64, i1} %t4044, 1
  br i1 %t4046, label %fixslow1037, label %fixmerge1038
fixslow1037:
  %t4047 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1038
fixmerge1038:
  %t4048 = phi i64 [ %t4045, %fixfast1036 ], [ %t4047, %fixslow1037 ]
  %t4049 = musttail call fastcc i64 @"scheme.base:code_891"(i64 %self, i64 1, i64 %t4048, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4049
}

define fastcc i64 @"scheme.base:code_889"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4050 = icmp eq i64 %argc, 2
  br i1 %t4050, label %argok1040, label %arityerr1039
arityerr1039:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.328)
  unreachable
argok1040:
  %t4051 = call i64 @rt_null_p(i64 %a0)
  %t4052 = icmp ne i64 %t4051, 1
  br i1 %t4052, label %then1041, label %else1042
then1041:
  %t4053 = and i64 %self, -8
  %t4054 = inttoptr i64 %t4053 to ptr
  %t4055 = getelementptr i64, ptr %t4054, i64 1
  %t4056 = load i64, ptr %t4055
  ret i64 %t4056
else1042:
  %t4057 = call i64 @rt_car(i64 %a0)
  %t4058 = call i64 @rt_vector_length(i64 %t4057)
  %t4059 = call ptr @rt_alloc_words(i64 8)
  %t4060 = ptrtoint ptr %t4059 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_891" to i64), ptr %t4059
  %t4061 = or i64 %t4060, 4
  %t4062 = getelementptr i64, ptr %t4059, i64 1
  store i64 %t4058, ptr %t4062
  %t4063 = and i64 %self, -8
  %t4064 = inttoptr i64 %t4063 to ptr
  %t4065 = getelementptr i64, ptr %t4064, i64 2
  %t4066 = load i64, ptr %t4065
  %t4067 = getelementptr i64, ptr %t4059, i64 2
  store i64 %t4066, ptr %t4067
  %t4068 = getelementptr i64, ptr %t4059, i64 3
  store i64 %a0, ptr %t4068
  %t4069 = getelementptr i64, ptr %t4059, i64 4
  store i64 %a1, ptr %t4069
  %t4070 = and i64 %self, -8
  %t4071 = inttoptr i64 %t4070 to ptr
  %t4072 = getelementptr i64, ptr %t4071, i64 1
  %t4073 = load i64, ptr %t4072
  %t4074 = getelementptr i64, ptr %t4059, i64 5
  store i64 %t4073, ptr %t4074
  %t4075 = getelementptr i64, ptr %t4059, i64 6
  store i64 %t4057, ptr %t4075
  %t4076 = getelementptr i64, ptr %t4059, i64 7
  store i64 %t4061, ptr %t4076
  %t4077 = musttail call fastcc i64 @"scheme.base:code_891"(i64 %t4061, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4077
}

define fastcc i64 @"scheme.base:code:vector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4078 = icmp sge i64 %argc, 0
  br i1 %t4078, label %argok1044, label %arityerr1043
arityerr1043:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.330)
  unreachable
argok1044:
  %t4079 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4079
  %t4080 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4080
  %t4081 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4081
  %t4082 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4082
  %t4083 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4083
  %t4084 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4084
  %t4085 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4085
  %t4086 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4086
  %t4087 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t4088 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t4088)
  %t4089 = and i64 %t4088, -8
  %t4090 = inttoptr i64 %t4089 to ptr
  %t4091 = load i64, ptr %t4090
  %t4092 = inttoptr i64 %t4091 to ptr
  %t4093 = call fastcc i64%t4092(i64 %t4088, i64 1, i64 %t4087, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4094 = call i64 @rt_make_vector(i64 %t4093, i64 0)
  %t4095 = call ptr @rt_alloc_words(i64 3)
  %t4096 = ptrtoint ptr %t4095 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_889" to i64), ptr %t4095
  %t4097 = or i64 %t4096, 4
  %t4098 = getelementptr i64, ptr %t4095, i64 1
  store i64 %t4094, ptr %t4098
  %t4099 = getelementptr i64, ptr %t4095, i64 2
  store i64 %t4097, ptr %t4099
  %t4100 = musttail call fastcc i64 @"scheme.base:code_889"(i64 %t4097, i64 2, i64 %t4087, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4100
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4101 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t4101)
  %t4102 = and i64 %t4101, -8
  %t4103 = inttoptr i64 %t4102 to ptr
  %t4104 = load i64, ptr %t4103
  %t4105 = inttoptr i64 %t4104 to ptr
  %t4106 = call fastcc i64%t4105(i64 %t4101, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4107 = call i64 @rt_make_vector(i64 %t4106, i64 0)
  %t4108 = call ptr @rt_alloc_words(i64 3)
  %t4109 = ptrtoint ptr %t4108 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_889" to i64), ptr %t4108
  %t4110 = or i64 %t4109, 4
  %t4111 = getelementptr i64, ptr %t4108, i64 1
  store i64 %t4107, ptr %t4111
  %t4112 = getelementptr i64, ptr %t4108, i64 2
  store i64 %t4110, ptr %t4112
  %t4113 = musttail call fastcc i64 @"scheme.base:code_889"(i64 %t4110, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4113
}

define fastcc i64 @"scheme.base:code:vec-total"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4117 = icmp eq i64 %argc, 1
  br i1 %t4117, label %argok1046, label %arityerr1045
arityerr1045:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.332)
  unreachable
argok1046:
  %t4118 = call i64 @rt_null_p(i64 %a0)
  %t4119 = icmp ne i64 %t4118, 1
  br i1 %t4119, label %then1047, label %else1048
then1047:
  ret i64 0
else1048:
  %t4120 = call i64 @rt_car(i64 %a0)
  %t4121 = call i64 @rt_vector_length(i64 %t4120)
  %t4122 = call i64 @rt_cdr(i64 %a0)
  %t4123 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t4123)
  %t4124 = and i64 %t4123, -8
  %t4125 = inttoptr i64 %t4124 to ptr
  %t4126 = load i64, ptr %t4125
  %t4127 = inttoptr i64 %t4126 to ptr
  %t4128 = call fastcc i64%t4127(i64 %t4123, i64 1, i64 %t4122, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4129 = or i64 %t4121, %t4128
  %t4130 = and i64 %t4129, 7
  %t4131 = icmp eq i64 %t4130, 0
  br i1 %t4131, label %fixfast1049, label %fixslow1050
fixfast1049:
  %t4132 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4121, i64 %t4128)
  %t4133 = extractvalue {i64, i1} %t4132, 0
  %t4134 = extractvalue {i64, i1} %t4132, 1
  br i1 %t4134, label %fixslow1050, label %fixmerge1051
fixslow1050:
  %t4135 = call i64 @rt_add(i64 %t4121, i64 %t4128)
  br label %fixmerge1051
fixmerge1051:
  %t4136 = phi i64 [ %t4133, %fixfast1049 ], [ %t4135, %fixslow1050 ]
  ret i64 %t4136
}

define fastcc i64 @"scheme.base:code_906"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4140 = icmp eq i64 %argc, 1
  br i1 %t4140, label %argok1053, label %arityerr1052
arityerr1052:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.334)
  unreachable
argok1053:
  %t4141 = and i64 %self, -8
  %t4142 = inttoptr i64 %t4141 to ptr
  %t4143 = getelementptr i64, ptr %t4142, i64 1
  %t4144 = load i64, ptr %t4143
  %t4145 = or i64 %a0, %t4144
  %t4146 = and i64 %t4145, 7
  %t4147 = icmp eq i64 %t4146, 0
  br i1 %t4147, label %fixfast1054, label %fixslow1055
fixfast1054:
  %t4148 = icmp eq i64 %a0, %t4144
  %t4149 = select i1 %t4148, i64 257, i64 1
  br label %fixmerge1056
fixslow1055:
  %t4150 = call i64 @rt_num_eq(i64 %a0, i64 %t4144)
  br label %fixmerge1056
fixmerge1056:
  %t4151 = phi i64 [ %t4149, %fixfast1054 ], [ %t4150, %fixslow1055 ]
  %t4152 = icmp ne i64 %t4151, 1
  br i1 %t4152, label %then1057, label %else1058
then1057:
  %t4153 = load i64, ptr @"emit.internal:void"
  %t4154 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4153, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4154
else1058:
  %t4155 = and i64 %self, -8
  %t4156 = inttoptr i64 %t4155 to ptr
  %t4157 = getelementptr i64, ptr %t4156, i64 2
  %t4158 = load i64, ptr %t4157
  %t4159 = and i64 %self, -8
  %t4160 = inttoptr i64 %t4159 to ptr
  %t4161 = getelementptr i64, ptr %t4160, i64 3
  %t4162 = load i64, ptr %t4161
  %t4163 = call i64 @rt_vector_set(i64 %t4158, i64 %a0, i64 %t4162)
  %t4164 = or i64 %a0, 8
  %t4165 = and i64 %t4164, 7
  %t4166 = icmp eq i64 %t4165, 0
  br i1 %t4166, label %fixfast1059, label %fixslow1060
fixfast1059:
  %t4167 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4168 = extractvalue {i64, i1} %t4167, 0
  %t4169 = extractvalue {i64, i1} %t4167, 1
  br i1 %t4169, label %fixslow1060, label %fixmerge1061
fixslow1060:
  %t4170 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1061
fixmerge1061:
  %t4171 = phi i64 [ %t4168, %fixfast1059 ], [ %t4170, %fixslow1060 ]
  %t4172 = musttail call fastcc i64 @"scheme.base:code_906"(i64 %self, i64 1, i64 %t4171, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4172
}

define fastcc i64 @"scheme.base:code:vector-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4173 = icmp sge i64 %argc, 2
  br i1 %t4173, label %argok1063, label %arityerr1062
arityerr1062:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.336)
  unreachable
argok1063:
  %t4174 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4174
  %t4175 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4175
  %t4176 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4176
  %t4177 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4177
  %t4178 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4178
  %t4179 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4179
  %t4180 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4180
  %t4181 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4181
  %t4182 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t4183 = call i64 @rt_vector_length(i64 %a0)
  %t4184 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4184)
  %t4185 = and i64 %t4184, -8
  %t4186 = inttoptr i64 %t4185 to ptr
  %t4187 = load i64, ptr %t4186
  %t4188 = inttoptr i64 %t4187 to ptr
  %t4189 = call fastcc i64%t4188(i64 %t4184, i64 1, i64 %t4182, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4190 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4190)
  %t4191 = and i64 %t4190, -8
  %t4192 = inttoptr i64 %t4191 to ptr
  %t4193 = load i64, ptr %t4192
  %t4194 = inttoptr i64 %t4193 to ptr
  %t4195 = call fastcc i64%t4194(i64 %t4190, i64 2, i64 %t4182, i64 %t4183, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4196 = load i64, ptr @.sym.slot.338
  %t4197 = icmp eq i64 %t4196, 0
  br i1 %t4197, label %intern1064, label %interned1065
intern1064:
  %t4198 = call i64 @rt_intern(ptr @.str.sym.337)
  store i64 %t4198, ptr @.sym.slot.338
  br label %interned1065
interned1065:
  %t4199 = phi i64 [ %t4196, %argok1063 ], [ %t4198, %intern1064 ]
  %t4200 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4200)
  %t4201 = and i64 %t4200, -8
  %t4202 = inttoptr i64 %t4201 to ptr
  %t4203 = load i64, ptr %t4202
  %t4204 = inttoptr i64 %t4203 to ptr
  %t4205 = call fastcc i64%t4204(i64 %t4200, i64 4, i64 %t4199, i64 %t4189, i64 %t4195, i64 %t4183, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4206 = ptrtoint ptr @.str.obj.340 to i64
  %t4207 = or i64 %t4206, 7
  %t4208 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t4208)
  %t4209 = and i64 %t4208, -8
  %t4210 = inttoptr i64 %t4209 to ptr
  %t4211 = load i64, ptr %t4210
  %t4212 = inttoptr i64 %t4211 to ptr
  %t4213 = call fastcc i64%t4212(i64 %t4208, i64 4, i64 %t4207, i64 %a0, i64 %t4189, i64 %t4195, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4214 = call ptr @rt_alloc_words(i64 5)
  %t4215 = ptrtoint ptr %t4214 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_906" to i64), ptr %t4214
  %t4216 = or i64 %t4215, 4
  %t4217 = getelementptr i64, ptr %t4214, i64 1
  store i64 %t4195, ptr %t4217
  %t4218 = getelementptr i64, ptr %t4214, i64 2
  store i64 %a0, ptr %t4218
  %t4219 = getelementptr i64, ptr %t4214, i64 3
  store i64 %a1, ptr %t4219
  %t4220 = getelementptr i64, ptr %t4214, i64 4
  store i64 %t4216, ptr %t4220
  %t4221 = musttail call fastcc i64 @"scheme.base:code_906"(i64 %t4216, i64 1, i64 %t4189, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4221
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4222 = call i64 @rt_vector_length(i64 %a0)
  %t4223 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4223)
  %t4224 = and i64 %t4223, -8
  %t4225 = inttoptr i64 %t4224 to ptr
  %t4226 = load i64, ptr %t4225
  %t4227 = inttoptr i64 %t4226 to ptr
  %t4228 = call fastcc i64%t4227(i64 %t4223, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4229 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4229)
  %t4230 = and i64 %t4229, -8
  %t4231 = inttoptr i64 %t4230 to ptr
  %t4232 = load i64, ptr %t4231
  %t4233 = inttoptr i64 %t4232 to ptr
  %t4234 = call fastcc i64%t4233(i64 %t4229, i64 2, i64 2, i64 %t4222, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4235 = load i64, ptr @.sym.slot.338
  %t4236 = icmp eq i64 %t4235, 0
  br i1 %t4236, label %intern1066, label %interned1067
intern1066:
  %t4237 = call i64 @rt_intern(ptr @.str.sym.337)
  store i64 %t4237, ptr @.sym.slot.338
  br label %interned1067
interned1067:
  %t4238 = phi i64 [ %t4235, %entry ], [ %t4237, %intern1066 ]
  %t4239 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4239)
  %t4240 = and i64 %t4239, -8
  %t4241 = inttoptr i64 %t4240 to ptr
  %t4242 = load i64, ptr %t4241
  %t4243 = inttoptr i64 %t4242 to ptr
  %t4244 = call fastcc i64%t4243(i64 %t4239, i64 4, i64 %t4238, i64 %t4228, i64 %t4234, i64 %t4222, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4245 = ptrtoint ptr @.str.obj.340 to i64
  %t4246 = or i64 %t4245, 7
  %t4247 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t4247)
  %t4248 = and i64 %t4247, -8
  %t4249 = inttoptr i64 %t4248 to ptr
  %t4250 = load i64, ptr %t4249
  %t4251 = inttoptr i64 %t4250 to ptr
  %t4252 = call fastcc i64%t4251(i64 %t4247, i64 4, i64 %t4246, i64 %a0, i64 %t4228, i64 %t4234, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4253 = call ptr @rt_alloc_words(i64 5)
  %t4254 = ptrtoint ptr %t4253 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_906" to i64), ptr %t4253
  %t4255 = or i64 %t4254, 4
  %t4256 = getelementptr i64, ptr %t4253, i64 1
  store i64 %t4234, ptr %t4256
  %t4257 = getelementptr i64, ptr %t4253, i64 2
  store i64 %a0, ptr %t4257
  %t4258 = getelementptr i64, ptr %t4253, i64 3
  store i64 %a1, ptr %t4258
  %t4259 = getelementptr i64, ptr %t4253, i64 4
  store i64 %t4255, ptr %t4259
  %t4260 = musttail call fastcc i64 @"scheme.base:code_906"(i64 %t4255, i64 1, i64 %t4228, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4260
}

define fastcc i64 @"scheme.base:code_926"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4264 = icmp eq i64 %argc, 1
  br i1 %t4264, label %argok1069, label %arityerr1068
arityerr1068:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.342)
  unreachable
argok1069:
  %t4265 = or i64 %a0, 0
  %t4266 = and i64 %t4265, 7
  %t4267 = icmp eq i64 %t4266, 0
  br i1 %t4267, label %fixfast1070, label %fixslow1071
fixfast1070:
  %t4268 = icmp slt i64 %a0, 0
  %t4269 = select i1 %t4268, i64 257, i64 1
  br label %fixmerge1072
fixslow1071:
  %t4270 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1072
fixmerge1072:
  %t4271 = phi i64 [ %t4269, %fixfast1070 ], [ %t4270, %fixslow1071 ]
  %t4272 = icmp ne i64 %t4271, 1
  br i1 %t4272, label %then1073, label %else1074
then1073:
  %t4273 = load i64, ptr @"emit.internal:void"
  %t4274 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4273, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4274
else1074:
  %t4275 = and i64 %self, -8
  %t4276 = inttoptr i64 %t4275 to ptr
  %t4277 = getelementptr i64, ptr %t4276, i64 1
  %t4278 = load i64, ptr %t4277
  %t4279 = and i64 %self, -8
  %t4280 = inttoptr i64 %t4279 to ptr
  %t4281 = getelementptr i64, ptr %t4280, i64 2
  %t4282 = load i64, ptr %t4281
  %t4283 = or i64 %t4282, %a0
  %t4284 = and i64 %t4283, 7
  %t4285 = icmp eq i64 %t4284, 0
  br i1 %t4285, label %fixfast1075, label %fixslow1076
fixfast1075:
  %t4286 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4282, i64 %a0)
  %t4287 = extractvalue {i64, i1} %t4286, 0
  %t4288 = extractvalue {i64, i1} %t4286, 1
  br i1 %t4288, label %fixslow1076, label %fixmerge1077
fixslow1076:
  %t4289 = call i64 @rt_add(i64 %t4282, i64 %a0)
  br label %fixmerge1077
fixmerge1077:
  %t4290 = phi i64 [ %t4287, %fixfast1075 ], [ %t4289, %fixslow1076 ]
  %t4291 = and i64 %self, -8
  %t4292 = inttoptr i64 %t4291 to ptr
  %t4293 = getelementptr i64, ptr %t4292, i64 3
  %t4294 = load i64, ptr %t4293
  %t4295 = and i64 %self, -8
  %t4296 = inttoptr i64 %t4295 to ptr
  %t4297 = getelementptr i64, ptr %t4296, i64 4
  %t4298 = load i64, ptr %t4297
  %t4299 = or i64 %t4298, %a0
  %t4300 = and i64 %t4299, 7
  %t4301 = icmp eq i64 %t4300, 0
  br i1 %t4301, label %fixfast1078, label %fixslow1079
fixfast1078:
  %t4302 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4298, i64 %a0)
  %t4303 = extractvalue {i64, i1} %t4302, 0
  %t4304 = extractvalue {i64, i1} %t4302, 1
  br i1 %t4304, label %fixslow1079, label %fixmerge1080
fixslow1079:
  %t4305 = call i64 @rt_add(i64 %t4298, i64 %a0)
  br label %fixmerge1080
fixmerge1080:
  %t4306 = phi i64 [ %t4303, %fixfast1078 ], [ %t4305, %fixslow1079 ]
  %t4307 = call i64 @rt_vector_ref(i64 %t4294, i64 %t4306)
  %t4308 = call i64 @rt_vector_set(i64 %t4278, i64 %t4290, i64 %t4307)
  %t4309 = or i64 %a0, 8
  %t4310 = and i64 %t4309, 7
  %t4311 = icmp eq i64 %t4310, 0
  br i1 %t4311, label %fixfast1081, label %fixslow1082
fixfast1081:
  %t4312 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t4313 = extractvalue {i64, i1} %t4312, 0
  %t4314 = extractvalue {i64, i1} %t4312, 1
  br i1 %t4314, label %fixslow1082, label %fixmerge1083
fixslow1082:
  %t4315 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1083
fixmerge1083:
  %t4316 = phi i64 [ %t4313, %fixfast1081 ], [ %t4315, %fixslow1082 ]
  %t4317 = musttail call fastcc i64 @"scheme.base:code_926"(i64 %self, i64 1, i64 %t4316, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4317
}

define fastcc i64 @"scheme.base:code_928"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4318 = icmp eq i64 %argc, 1
  br i1 %t4318, label %argok1085, label %arityerr1084
arityerr1084:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.344)
  unreachable
argok1085:
  %t4319 = and i64 %self, -8
  %t4320 = inttoptr i64 %t4319 to ptr
  %t4321 = getelementptr i64, ptr %t4320, i64 1
  %t4322 = load i64, ptr %t4321
  %t4323 = and i64 %self, -8
  %t4324 = inttoptr i64 %t4323 to ptr
  %t4325 = getelementptr i64, ptr %t4324, i64 2
  %t4326 = load i64, ptr %t4325
  %t4327 = or i64 %t4322, %t4326
  %t4328 = and i64 %t4327, 7
  %t4329 = icmp eq i64 %t4328, 0
  br i1 %t4329, label %fixfast1086, label %fixslow1087
fixfast1086:
  %t4330 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4322, i64 %t4326)
  %t4331 = extractvalue {i64, i1} %t4330, 0
  %t4332 = extractvalue {i64, i1} %t4330, 1
  br i1 %t4332, label %fixslow1087, label %fixmerge1088
fixslow1087:
  %t4333 = call i64 @rt_sub(i64 %t4322, i64 %t4326)
  br label %fixmerge1088
fixmerge1088:
  %t4334 = phi i64 [ %t4331, %fixfast1086 ], [ %t4333, %fixslow1087 ]
  %t4335 = or i64 %a0, %t4334
  %t4336 = and i64 %t4335, 7
  %t4337 = icmp eq i64 %t4336, 0
  br i1 %t4337, label %fixfast1089, label %fixslow1090
fixfast1089:
  %t4338 = icmp eq i64 %a0, %t4334
  %t4339 = select i1 %t4338, i64 257, i64 1
  br label %fixmerge1091
fixslow1090:
  %t4340 = call i64 @rt_num_eq(i64 %a0, i64 %t4334)
  br label %fixmerge1091
fixmerge1091:
  %t4341 = phi i64 [ %t4339, %fixfast1089 ], [ %t4340, %fixslow1090 ]
  %t4342 = icmp ne i64 %t4341, 1
  br i1 %t4342, label %then1092, label %else1093
then1092:
  %t4343 = load i64, ptr @"emit.internal:void"
  %t4344 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4343, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4344
else1093:
  %t4345 = and i64 %self, -8
  %t4346 = inttoptr i64 %t4345 to ptr
  %t4347 = getelementptr i64, ptr %t4346, i64 3
  %t4348 = load i64, ptr %t4347
  %t4349 = and i64 %self, -8
  %t4350 = inttoptr i64 %t4349 to ptr
  %t4351 = getelementptr i64, ptr %t4350, i64 4
  %t4352 = load i64, ptr %t4351
  %t4353 = or i64 %t4352, %a0
  %t4354 = and i64 %t4353, 7
  %t4355 = icmp eq i64 %t4354, 0
  br i1 %t4355, label %fixfast1094, label %fixslow1095
fixfast1094:
  %t4356 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4352, i64 %a0)
  %t4357 = extractvalue {i64, i1} %t4356, 0
  %t4358 = extractvalue {i64, i1} %t4356, 1
  br i1 %t4358, label %fixslow1095, label %fixmerge1096
fixslow1095:
  %t4359 = call i64 @rt_add(i64 %t4352, i64 %a0)
  br label %fixmerge1096
fixmerge1096:
  %t4360 = phi i64 [ %t4357, %fixfast1094 ], [ %t4359, %fixslow1095 ]
  %t4361 = and i64 %self, -8
  %t4362 = inttoptr i64 %t4361 to ptr
  %t4363 = getelementptr i64, ptr %t4362, i64 5
  %t4364 = load i64, ptr %t4363
  %t4365 = and i64 %self, -8
  %t4366 = inttoptr i64 %t4365 to ptr
  %t4367 = getelementptr i64, ptr %t4366, i64 2
  %t4368 = load i64, ptr %t4367
  %t4369 = or i64 %t4368, %a0
  %t4370 = and i64 %t4369, 7
  %t4371 = icmp eq i64 %t4370, 0
  br i1 %t4371, label %fixfast1097, label %fixslow1098
fixfast1097:
  %t4372 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4368, i64 %a0)
  %t4373 = extractvalue {i64, i1} %t4372, 0
  %t4374 = extractvalue {i64, i1} %t4372, 1
  br i1 %t4374, label %fixslow1098, label %fixmerge1099
fixslow1098:
  %t4375 = call i64 @rt_add(i64 %t4368, i64 %a0)
  br label %fixmerge1099
fixmerge1099:
  %t4376 = phi i64 [ %t4373, %fixfast1097 ], [ %t4375, %fixslow1098 ]
  %t4377 = call i64 @rt_vector_ref(i64 %t4364, i64 %t4376)
  %t4378 = call i64 @rt_vector_set(i64 %t4348, i64 %t4360, i64 %t4377)
  %t4379 = or i64 %a0, 8
  %t4380 = and i64 %t4379, 7
  %t4381 = icmp eq i64 %t4380, 0
  br i1 %t4381, label %fixfast1100, label %fixslow1101
fixfast1100:
  %t4382 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4383 = extractvalue {i64, i1} %t4382, 0
  %t4384 = extractvalue {i64, i1} %t4382, 1
  br i1 %t4384, label %fixslow1101, label %fixmerge1102
fixslow1101:
  %t4385 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1102
fixmerge1102:
  %t4386 = phi i64 [ %t4383, %fixfast1100 ], [ %t4385, %fixslow1101 ]
  %t4387 = musttail call fastcc i64 @"scheme.base:code_928"(i64 %self, i64 1, i64 %t4386, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4387
}

define fastcc i64 @"scheme.base:code:vector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4388 = icmp sge i64 %argc, 3
  br i1 %t4388, label %argok1104, label %arityerr1103
arityerr1103:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.346)
  unreachable
argok1104:
  %t4389 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4389
  %t4390 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4390
  %t4391 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4391
  %t4392 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4392
  %t4393 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4393
  %t4394 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4394
  %t4395 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4395
  %t4396 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4396
  %t4397 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %restspill, ptr %overflow)
  %t4398 = call i64 @rt_vector_length(i64 %a2)
  %t4399 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4399)
  %t4400 = and i64 %t4399, -8
  %t4401 = inttoptr i64 %t4400 to ptr
  %t4402 = load i64, ptr %t4401
  %t4403 = inttoptr i64 %t4402 to ptr
  %t4404 = call fastcc i64%t4403(i64 %t4399, i64 1, i64 %t4397, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4405 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4405)
  %t4406 = and i64 %t4405, -8
  %t4407 = inttoptr i64 %t4406 to ptr
  %t4408 = load i64, ptr %t4407
  %t4409 = inttoptr i64 %t4408 to ptr
  %t4410 = call fastcc i64%t4409(i64 %t4405, i64 2, i64 %t4397, i64 %t4398, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4411 = load i64, ptr @.sym.slot.348
  %t4412 = icmp eq i64 %t4411, 0
  br i1 %t4412, label %intern1105, label %interned1106
intern1105:
  %t4413 = call i64 @rt_intern(ptr @.str.sym.347)
  store i64 %t4413, ptr @.sym.slot.348
  br label %interned1106
interned1106:
  %t4414 = phi i64 [ %t4411, %argok1104 ], [ %t4413, %intern1105 ]
  %t4415 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4415)
  %t4416 = and i64 %t4415, -8
  %t4417 = inttoptr i64 %t4416 to ptr
  %t4418 = load i64, ptr %t4417
  %t4419 = inttoptr i64 %t4418 to ptr
  %t4420 = call fastcc i64%t4419(i64 %t4415, i64 4, i64 %t4414, i64 %t4404, i64 %t4410, i64 %t4398, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4421 = load i64, ptr @.sym.slot.348
  %t4422 = icmp eq i64 %t4421, 0
  br i1 %t4422, label %intern1107, label %interned1108
intern1107:
  %t4423 = call i64 @rt_intern(ptr @.str.sym.347)
  store i64 %t4423, ptr @.sym.slot.348
  br label %interned1108
interned1108:
  %t4424 = phi i64 [ %t4421, %interned1106 ], [ %t4423, %intern1107 ]
  %t4425 = or i64 %t4410, %t4404
  %t4426 = and i64 %t4425, 7
  %t4427 = icmp eq i64 %t4426, 0
  br i1 %t4427, label %fixfast1109, label %fixslow1110
fixfast1109:
  %t4428 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4410, i64 %t4404)
  %t4429 = extractvalue {i64, i1} %t4428, 0
  %t4430 = extractvalue {i64, i1} %t4428, 1
  br i1 %t4430, label %fixslow1110, label %fixmerge1111
fixslow1110:
  %t4431 = call i64 @rt_sub(i64 %t4410, i64 %t4404)
  br label %fixmerge1111
fixmerge1111:
  %t4432 = phi i64 [ %t4429, %fixfast1109 ], [ %t4431, %fixslow1110 ]
  %t4433 = or i64 %a1, %t4432
  %t4434 = and i64 %t4433, 7
  %t4435 = icmp eq i64 %t4434, 0
  br i1 %t4435, label %fixfast1112, label %fixslow1113
fixfast1112:
  %t4436 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t4432)
  %t4437 = extractvalue {i64, i1} %t4436, 0
  %t4438 = extractvalue {i64, i1} %t4436, 1
  br i1 %t4438, label %fixslow1113, label %fixmerge1114
fixslow1113:
  %t4439 = call i64 @rt_add(i64 %a1, i64 %t4432)
  br label %fixmerge1114
fixmerge1114:
  %t4440 = phi i64 [ %t4437, %fixfast1112 ], [ %t4439, %fixslow1113 ]
  %t4441 = call i64 @rt_vector_length(i64 %a0)
  %t4442 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4442)
  %t4443 = and i64 %t4442, -8
  %t4444 = inttoptr i64 %t4443 to ptr
  %t4445 = load i64, ptr %t4444
  %t4446 = inttoptr i64 %t4445 to ptr
  %t4447 = call fastcc i64%t4446(i64 %t4442, i64 4, i64 %t4424, i64 %a1, i64 %t4440, i64 %t4441, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4448 = ptrtoint ptr @.str.obj.350 to i64
  %t4449 = or i64 %t4448, 7
  %t4450 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t4450)
  %t4451 = and i64 %t4450, -8
  %t4452 = inttoptr i64 %t4451 to ptr
  %t4453 = load i64, ptr %t4452
  %t4454 = inttoptr i64 %t4453 to ptr
  %t4455 = call fastcc i64%t4454(i64 %t4450, i64 4, i64 %t4449, i64 %a0, i64 %t4404, i64 %t4410, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4456 = or i64 %t4404, %a1
  %t4457 = and i64 %t4456, 7
  %t4458 = icmp eq i64 %t4457, 0
  br i1 %t4458, label %fixfast1115, label %fixslow1116
fixfast1115:
  %t4459 = icmp slt i64 %t4404, %a1
  %t4460 = select i1 %t4459, i64 257, i64 1
  br label %fixmerge1117
fixslow1116:
  %t4461 = call i64 @rt_lt(i64 %t4404, i64 %a1)
  br label %fixmerge1117
fixmerge1117:
  %t4462 = phi i64 [ %t4460, %fixfast1115 ], [ %t4461, %fixslow1116 ]
  %t4463 = icmp ne i64 %t4462, 1
  br i1 %t4463, label %then1118, label %else1119
then1118:
  %t4464 = call ptr @rt_alloc_words(i64 6)
  %t4465 = ptrtoint ptr %t4464 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_926" to i64), ptr %t4464
  %t4466 = or i64 %t4465, 4
  %t4467 = getelementptr i64, ptr %t4464, i64 1
  store i64 %a0, ptr %t4467
  %t4468 = getelementptr i64, ptr %t4464, i64 2
  store i64 %a1, ptr %t4468
  %t4469 = getelementptr i64, ptr %t4464, i64 3
  store i64 %a2, ptr %t4469
  %t4470 = getelementptr i64, ptr %t4464, i64 4
  store i64 %t4404, ptr %t4470
  %t4471 = getelementptr i64, ptr %t4464, i64 5
  store i64 %t4466, ptr %t4471
  %t4472 = or i64 %t4410, %t4404
  %t4473 = and i64 %t4472, 7
  %t4474 = icmp eq i64 %t4473, 0
  br i1 %t4474, label %fixfast1120, label %fixslow1121
fixfast1120:
  %t4475 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4410, i64 %t4404)
  %t4476 = extractvalue {i64, i1} %t4475, 0
  %t4477 = extractvalue {i64, i1} %t4475, 1
  br i1 %t4477, label %fixslow1121, label %fixmerge1122
fixslow1121:
  %t4478 = call i64 @rt_sub(i64 %t4410, i64 %t4404)
  br label %fixmerge1122
fixmerge1122:
  %t4479 = phi i64 [ %t4476, %fixfast1120 ], [ %t4478, %fixslow1121 ]
  %t4480 = or i64 %t4479, 8
  %t4481 = and i64 %t4480, 7
  %t4482 = icmp eq i64 %t4481, 0
  br i1 %t4482, label %fixfast1123, label %fixslow1124
fixfast1123:
  %t4483 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4479, i64 8)
  %t4484 = extractvalue {i64, i1} %t4483, 0
  %t4485 = extractvalue {i64, i1} %t4483, 1
  br i1 %t4485, label %fixslow1124, label %fixmerge1125
fixslow1124:
  %t4486 = call i64 @rt_sub(i64 %t4479, i64 8)
  br label %fixmerge1125
fixmerge1125:
  %t4487 = phi i64 [ %t4484, %fixfast1123 ], [ %t4486, %fixslow1124 ]
  %t4488 = musttail call fastcc i64 @"scheme.base:code_926"(i64 %t4466, i64 1, i64 %t4487, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4488
else1119:
  %t4489 = call ptr @rt_alloc_words(i64 7)
  %t4490 = ptrtoint ptr %t4489 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_928" to i64), ptr %t4489
  %t4491 = or i64 %t4490, 4
  %t4492 = getelementptr i64, ptr %t4489, i64 1
  store i64 %t4410, ptr %t4492
  %t4493 = getelementptr i64, ptr %t4489, i64 2
  store i64 %t4404, ptr %t4493
  %t4494 = getelementptr i64, ptr %t4489, i64 3
  store i64 %a0, ptr %t4494
  %t4495 = getelementptr i64, ptr %t4489, i64 4
  store i64 %a1, ptr %t4495
  %t4496 = getelementptr i64, ptr %t4489, i64 5
  store i64 %a2, ptr %t4496
  %t4497 = getelementptr i64, ptr %t4489, i64 6
  store i64 %t4491, ptr %t4497
  %t4498 = musttail call fastcc i64 @"scheme.base:code_928"(i64 %t4491, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4498
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4499 = call i64 @rt_vector_length(i64 %a2)
  %t4500 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4500)
  %t4501 = and i64 %t4500, -8
  %t4502 = inttoptr i64 %t4501 to ptr
  %t4503 = load i64, ptr %t4502
  %t4504 = inttoptr i64 %t4503 to ptr
  %t4505 = call fastcc i64%t4504(i64 %t4500, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4506 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4506)
  %t4507 = and i64 %t4506, -8
  %t4508 = inttoptr i64 %t4507 to ptr
  %t4509 = load i64, ptr %t4508
  %t4510 = inttoptr i64 %t4509 to ptr
  %t4511 = call fastcc i64%t4510(i64 %t4506, i64 2, i64 2, i64 %t4499, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4512 = load i64, ptr @.sym.slot.348
  %t4513 = icmp eq i64 %t4512, 0
  br i1 %t4513, label %intern1126, label %interned1127
intern1126:
  %t4514 = call i64 @rt_intern(ptr @.str.sym.347)
  store i64 %t4514, ptr @.sym.slot.348
  br label %interned1127
interned1127:
  %t4515 = phi i64 [ %t4512, %entry ], [ %t4514, %intern1126 ]
  %t4516 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4516)
  %t4517 = and i64 %t4516, -8
  %t4518 = inttoptr i64 %t4517 to ptr
  %t4519 = load i64, ptr %t4518
  %t4520 = inttoptr i64 %t4519 to ptr
  %t4521 = call fastcc i64%t4520(i64 %t4516, i64 4, i64 %t4515, i64 %t4505, i64 %t4511, i64 %t4499, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4522 = load i64, ptr @.sym.slot.348
  %t4523 = icmp eq i64 %t4522, 0
  br i1 %t4523, label %intern1128, label %interned1129
intern1128:
  %t4524 = call i64 @rt_intern(ptr @.str.sym.347)
  store i64 %t4524, ptr @.sym.slot.348
  br label %interned1129
interned1129:
  %t4525 = phi i64 [ %t4522, %interned1127 ], [ %t4524, %intern1128 ]
  %t4526 = or i64 %t4511, %t4505
  %t4527 = and i64 %t4526, 7
  %t4528 = icmp eq i64 %t4527, 0
  br i1 %t4528, label %fixfast1130, label %fixslow1131
fixfast1130:
  %t4529 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4511, i64 %t4505)
  %t4530 = extractvalue {i64, i1} %t4529, 0
  %t4531 = extractvalue {i64, i1} %t4529, 1
  br i1 %t4531, label %fixslow1131, label %fixmerge1132
fixslow1131:
  %t4532 = call i64 @rt_sub(i64 %t4511, i64 %t4505)
  br label %fixmerge1132
fixmerge1132:
  %t4533 = phi i64 [ %t4530, %fixfast1130 ], [ %t4532, %fixslow1131 ]
  %t4534 = or i64 %a1, %t4533
  %t4535 = and i64 %t4534, 7
  %t4536 = icmp eq i64 %t4535, 0
  br i1 %t4536, label %fixfast1133, label %fixslow1134
fixfast1133:
  %t4537 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t4533)
  %t4538 = extractvalue {i64, i1} %t4537, 0
  %t4539 = extractvalue {i64, i1} %t4537, 1
  br i1 %t4539, label %fixslow1134, label %fixmerge1135
fixslow1134:
  %t4540 = call i64 @rt_add(i64 %a1, i64 %t4533)
  br label %fixmerge1135
fixmerge1135:
  %t4541 = phi i64 [ %t4538, %fixfast1133 ], [ %t4540, %fixslow1134 ]
  %t4542 = call i64 @rt_vector_length(i64 %a0)
  %t4543 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4543)
  %t4544 = and i64 %t4543, -8
  %t4545 = inttoptr i64 %t4544 to ptr
  %t4546 = load i64, ptr %t4545
  %t4547 = inttoptr i64 %t4546 to ptr
  %t4548 = call fastcc i64%t4547(i64 %t4543, i64 4, i64 %t4525, i64 %a1, i64 %t4541, i64 %t4542, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4549 = ptrtoint ptr @.str.obj.350 to i64
  %t4550 = or i64 %t4549, 7
  %t4551 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t4551)
  %t4552 = and i64 %t4551, -8
  %t4553 = inttoptr i64 %t4552 to ptr
  %t4554 = load i64, ptr %t4553
  %t4555 = inttoptr i64 %t4554 to ptr
  %t4556 = call fastcc i64%t4555(i64 %t4551, i64 4, i64 %t4550, i64 %a0, i64 %t4505, i64 %t4511, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4557 = or i64 %t4505, %a1
  %t4558 = and i64 %t4557, 7
  %t4559 = icmp eq i64 %t4558, 0
  br i1 %t4559, label %fixfast1136, label %fixslow1137
fixfast1136:
  %t4560 = icmp slt i64 %t4505, %a1
  %t4561 = select i1 %t4560, i64 257, i64 1
  br label %fixmerge1138
fixslow1137:
  %t4562 = call i64 @rt_lt(i64 %t4505, i64 %a1)
  br label %fixmerge1138
fixmerge1138:
  %t4563 = phi i64 [ %t4561, %fixfast1136 ], [ %t4562, %fixslow1137 ]
  %t4564 = icmp ne i64 %t4563, 1
  br i1 %t4564, label %then1139, label %else1140
then1139:
  %t4565 = call ptr @rt_alloc_words(i64 6)
  %t4566 = ptrtoint ptr %t4565 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_926" to i64), ptr %t4565
  %t4567 = or i64 %t4566, 4
  %t4568 = getelementptr i64, ptr %t4565, i64 1
  store i64 %a0, ptr %t4568
  %t4569 = getelementptr i64, ptr %t4565, i64 2
  store i64 %a1, ptr %t4569
  %t4570 = getelementptr i64, ptr %t4565, i64 3
  store i64 %a2, ptr %t4570
  %t4571 = getelementptr i64, ptr %t4565, i64 4
  store i64 %t4505, ptr %t4571
  %t4572 = getelementptr i64, ptr %t4565, i64 5
  store i64 %t4567, ptr %t4572
  %t4573 = or i64 %t4511, %t4505
  %t4574 = and i64 %t4573, 7
  %t4575 = icmp eq i64 %t4574, 0
  br i1 %t4575, label %fixfast1141, label %fixslow1142
fixfast1141:
  %t4576 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4511, i64 %t4505)
  %t4577 = extractvalue {i64, i1} %t4576, 0
  %t4578 = extractvalue {i64, i1} %t4576, 1
  br i1 %t4578, label %fixslow1142, label %fixmerge1143
fixslow1142:
  %t4579 = call i64 @rt_sub(i64 %t4511, i64 %t4505)
  br label %fixmerge1143
fixmerge1143:
  %t4580 = phi i64 [ %t4577, %fixfast1141 ], [ %t4579, %fixslow1142 ]
  %t4581 = or i64 %t4580, 8
  %t4582 = and i64 %t4581, 7
  %t4583 = icmp eq i64 %t4582, 0
  br i1 %t4583, label %fixfast1144, label %fixslow1145
fixfast1144:
  %t4584 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4580, i64 8)
  %t4585 = extractvalue {i64, i1} %t4584, 0
  %t4586 = extractvalue {i64, i1} %t4584, 1
  br i1 %t4586, label %fixslow1145, label %fixmerge1146
fixslow1145:
  %t4587 = call i64 @rt_sub(i64 %t4580, i64 8)
  br label %fixmerge1146
fixmerge1146:
  %t4588 = phi i64 [ %t4585, %fixfast1144 ], [ %t4587, %fixslow1145 ]
  %t4589 = musttail call fastcc i64 @"scheme.base:code_926"(i64 %t4567, i64 1, i64 %t4588, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4589
else1140:
  %t4590 = call ptr @rt_alloc_words(i64 7)
  %t4591 = ptrtoint ptr %t4590 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_928" to i64), ptr %t4590
  %t4592 = or i64 %t4591, 4
  %t4593 = getelementptr i64, ptr %t4590, i64 1
  store i64 %t4511, ptr %t4593
  %t4594 = getelementptr i64, ptr %t4590, i64 2
  store i64 %t4505, ptr %t4594
  %t4595 = getelementptr i64, ptr %t4590, i64 3
  store i64 %a0, ptr %t4595
  %t4596 = getelementptr i64, ptr %t4590, i64 4
  store i64 %a1, ptr %t4596
  %t4597 = getelementptr i64, ptr %t4590, i64 5
  store i64 %a2, ptr %t4597
  %t4598 = getelementptr i64, ptr %t4590, i64 6
  store i64 %t4592, ptr %t4598
  %t4599 = musttail call fastcc i64 @"scheme.base:code_928"(i64 %t4592, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4599
}

define fastcc i64 @"scheme.base:code_947"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4603 = icmp eq i64 %argc, 1
  br i1 %t4603, label %argok1148, label %arityerr1147
arityerr1147:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.352)
  unreachable
argok1148:
  %t4604 = and i64 %self, -8
  %t4605 = inttoptr i64 %t4604 to ptr
  %t4606 = getelementptr i64, ptr %t4605, i64 1
  %t4607 = load i64, ptr %t4606
  %t4608 = or i64 %a0, %t4607
  %t4609 = and i64 %t4608, 7
  %t4610 = icmp eq i64 %t4609, 0
  br i1 %t4610, label %fixfast1149, label %fixslow1150
fixfast1149:
  %t4611 = icmp eq i64 %a0, %t4607
  %t4612 = select i1 %t4611, i64 257, i64 1
  br label %fixmerge1151
fixslow1150:
  %t4613 = call i64 @rt_num_eq(i64 %a0, i64 %t4607)
  br label %fixmerge1151
fixmerge1151:
  %t4614 = phi i64 [ %t4612, %fixfast1149 ], [ %t4613, %fixslow1150 ]
  %t4615 = icmp ne i64 %t4614, 1
  br i1 %t4615, label %then1152, label %else1153
then1152:
  %t4616 = and i64 %self, -8
  %t4617 = inttoptr i64 %t4616 to ptr
  %t4618 = getelementptr i64, ptr %t4617, i64 2
  %t4619 = load i64, ptr %t4618
  ret i64 %t4619
else1153:
  %t4620 = and i64 %self, -8
  %t4621 = inttoptr i64 %t4620 to ptr
  %t4622 = getelementptr i64, ptr %t4621, i64 2
  %t4623 = load i64, ptr %t4622
  %t4624 = and i64 %self, -8
  %t4625 = inttoptr i64 %t4624 to ptr
  %t4626 = getelementptr i64, ptr %t4625, i64 4
  %t4627 = load i64, ptr %t4626
  %t4628 = call i64 @rt_vector_ref(i64 %t4627, i64 %a0)
  %t4629 = and i64 %self, -8
  %t4630 = inttoptr i64 %t4629 to ptr
  %t4631 = getelementptr i64, ptr %t4630, i64 3
  %t4632 = load i64, ptr %t4631
  call void @rt_check_callable(i64 %t4632)
  %t4633 = and i64 %t4632, -8
  %t4634 = inttoptr i64 %t4633 to ptr
  %t4635 = load i64, ptr %t4634
  %t4636 = inttoptr i64 %t4635 to ptr
  %t4637 = call fastcc i64%t4636(i64 %t4632, i64 1, i64 %t4628, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4638 = call i64 @rt_vector_set(i64 %t4623, i64 %a0, i64 %t4637)
  %t4639 = or i64 %a0, 8
  %t4640 = and i64 %t4639, 7
  %t4641 = icmp eq i64 %t4640, 0
  br i1 %t4641, label %fixfast1154, label %fixslow1155
fixfast1154:
  %t4642 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4643 = extractvalue {i64, i1} %t4642, 0
  %t4644 = extractvalue {i64, i1} %t4642, 1
  br i1 %t4644, label %fixslow1155, label %fixmerge1156
fixslow1155:
  %t4645 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1156
fixmerge1156:
  %t4646 = phi i64 [ %t4643, %fixfast1154 ], [ %t4645, %fixslow1155 ]
  %t4647 = musttail call fastcc i64 @"scheme.base:code_947"(i64 %self, i64 1, i64 %t4646, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4647
}

define fastcc i64 @"scheme.base:code_949"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4648 = icmp eq i64 %argc, 1
  br i1 %t4648, label %argok1158, label %arityerr1157
arityerr1157:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.354)
  unreachable
argok1158:
  %t4649 = and i64 %self, -8
  %t4650 = inttoptr i64 %t4649 to ptr
  %t4651 = getelementptr i64, ptr %t4650, i64 1
  %t4652 = load i64, ptr %t4651
  %t4653 = or i64 %a0, %t4652
  %t4654 = and i64 %t4653, 7
  %t4655 = icmp eq i64 %t4654, 0
  br i1 %t4655, label %fixfast1159, label %fixslow1160
fixfast1159:
  %t4656 = icmp eq i64 %a0, %t4652
  %t4657 = select i1 %t4656, i64 257, i64 1
  br label %fixmerge1161
fixslow1160:
  %t4658 = call i64 @rt_num_eq(i64 %a0, i64 %t4652)
  br label %fixmerge1161
fixmerge1161:
  %t4659 = phi i64 [ %t4657, %fixfast1159 ], [ %t4658, %fixslow1160 ]
  %t4660 = icmp ne i64 %t4659, 1
  br i1 %t4660, label %then1162, label %else1163
then1162:
  %t4661 = and i64 %self, -8
  %t4662 = inttoptr i64 %t4661 to ptr
  %t4663 = getelementptr i64, ptr %t4662, i64 2
  %t4664 = load i64, ptr %t4663
  ret i64 %t4664
else1163:
  %t4665 = and i64 %self, -8
  %t4666 = inttoptr i64 %t4665 to ptr
  %t4667 = getelementptr i64, ptr %t4666, i64 2
  %t4668 = load i64, ptr %t4667
  %t4669 = and i64 %self, -8
  %t4670 = inttoptr i64 %t4669 to ptr
  %t4671 = getelementptr i64, ptr %t4670, i64 4
  %t4672 = load i64, ptr %t4671
  %t4673 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4673)
  %t4674 = and i64 %t4673, -8
  %t4675 = inttoptr i64 %t4674 to ptr
  %t4676 = load i64, ptr %t4675
  %t4677 = inttoptr i64 %t4676 to ptr
  %t4678 = call fastcc i64%t4677(i64 %t4673, i64 2, i64 %t4672, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4679 = and i64 %self, -8
  %t4680 = inttoptr i64 %t4679 to ptr
  %t4681 = getelementptr i64, ptr %t4680, i64 3
  %t4682 = load i64, ptr %t4681
  call void @rt_check_callable(i64 %t4682)
  %t4683 = and i64 %t4682, -8
  %t4684 = inttoptr i64 %t4683 to ptr
  %t4685 = load i64, ptr %t4684
  %t4686 = inttoptr i64 %t4685 to ptr
  %t4687 = call i64 @rt_list_length(i64 %t4678)
  %t4688 = add i64 0, %t4687
  %t4689 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t4678, i64 8)
  %t4701 = getelementptr i64, ptr %t4689, i64 0
  %t4693 = load i64, ptr %t4701
  %t4702 = getelementptr i64, ptr %t4689, i64 1
  %t4694 = load i64, ptr %t4702
  %t4703 = getelementptr i64, ptr %t4689, i64 2
  %t4695 = load i64, ptr %t4703
  %t4704 = getelementptr i64, ptr %t4689, i64 3
  %t4696 = load i64, ptr %t4704
  %t4705 = getelementptr i64, ptr %t4689, i64 4
  %t4697 = load i64, ptr %t4705
  %t4706 = getelementptr i64, ptr %t4689, i64 5
  %t4698 = load i64, ptr %t4706
  %t4707 = getelementptr i64, ptr %t4689, i64 6
  %t4699 = load i64, ptr %t4707
  %t4708 = getelementptr i64, ptr %t4689, i64 7
  %t4700 = load i64, ptr %t4708
  %t4690 = icmp sgt i64 %t4688, 8
  %t4691 = getelementptr i64, ptr %t4689, i64 8
  %t4692 = select i1 %t4690, ptr %t4691, ptr null
  %t4709 = call fastcc i64%t4686(i64 %t4682, i64 %t4688, i64 %t4693, i64 %t4694, i64 %t4695, i64 %t4696, i64 %t4697, i64 %t4698, i64 %t4699, i64 %t4700, ptr %t4692)
  %t4710 = call i64 @rt_vector_set(i64 %t4668, i64 %a0, i64 %t4709)
  %t4711 = or i64 %a0, 8
  %t4712 = and i64 %t4711, 7
  %t4713 = icmp eq i64 %t4712, 0
  br i1 %t4713, label %fixfast1164, label %fixslow1165
fixfast1164:
  %t4714 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4715 = extractvalue {i64, i1} %t4714, 0
  %t4716 = extractvalue {i64, i1} %t4714, 1
  br i1 %t4716, label %fixslow1165, label %fixmerge1166
fixslow1165:
  %t4717 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1166
fixmerge1166:
  %t4718 = phi i64 [ %t4715, %fixfast1164 ], [ %t4717, %fixslow1165 ]
  %t4719 = musttail call fastcc i64 @"scheme.base:code_949"(i64 %self, i64 1, i64 %t4718, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4719
}

define fastcc i64 @"scheme.base:code:vector-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4720 = icmp sge i64 %argc, 2
  br i1 %t4720, label %argok1168, label %arityerr1167
arityerr1167:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.356)
  unreachable
argok1168:
  %t4721 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4721
  %t4722 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4722
  %t4723 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4723
  %t4724 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4724
  %t4725 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4725
  %t4726 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4726
  %t4727 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4727
  %t4728 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4728
  %t4729 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t4730 = call i64 @rt_null_p(i64 %t4729)
  %t4731 = icmp ne i64 %t4730, 1
  br i1 %t4731, label %then1169, label %else1170
then1169:
  %t4732 = call i64 @rt_vector_length(i64 %a1)
  %t4733 = call i64 @rt_make_vector(i64 %t4732, i64 0)
  %t4734 = call ptr @rt_alloc_words(i64 6)
  %t4735 = ptrtoint ptr %t4734 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_947" to i64), ptr %t4734
  %t4736 = or i64 %t4735, 4
  %t4737 = getelementptr i64, ptr %t4734, i64 1
  store i64 %t4732, ptr %t4737
  %t4738 = getelementptr i64, ptr %t4734, i64 2
  store i64 %t4733, ptr %t4738
  %t4739 = getelementptr i64, ptr %t4734, i64 3
  store i64 %a0, ptr %t4739
  %t4740 = getelementptr i64, ptr %t4734, i64 4
  store i64 %a1, ptr %t4740
  %t4741 = getelementptr i64, ptr %t4734, i64 5
  store i64 %t4736, ptr %t4741
  %t4742 = musttail call fastcc i64 @"scheme.base:code_947"(i64 %t4736, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4742
else1170:
  %t4743 = call i64 @rt_cons(i64 %a1, i64 %t4729)
  %t4744 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4744)
  %t4745 = and i64 %t4744, -8
  %t4746 = inttoptr i64 %t4745 to ptr
  %t4747 = load i64, ptr %t4746
  %t4748 = inttoptr i64 %t4747 to ptr
  %t4749 = call fastcc i64%t4748(i64 %t4744, i64 1, i64 %t4743, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4750 = call i64 @rt_make_vector(i64 %t4749, i64 0)
  %t4751 = call ptr @rt_alloc_words(i64 6)
  %t4752 = ptrtoint ptr %t4751 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_949" to i64), ptr %t4751
  %t4753 = or i64 %t4752, 4
  %t4754 = getelementptr i64, ptr %t4751, i64 1
  store i64 %t4749, ptr %t4754
  %t4755 = getelementptr i64, ptr %t4751, i64 2
  store i64 %t4750, ptr %t4755
  %t4756 = getelementptr i64, ptr %t4751, i64 3
  store i64 %a0, ptr %t4756
  %t4757 = getelementptr i64, ptr %t4751, i64 4
  store i64 %t4743, ptr %t4757
  %t4758 = getelementptr i64, ptr %t4751, i64 5
  store i64 %t4753, ptr %t4758
  %t4759 = musttail call fastcc i64 @"scheme.base:code_949"(i64 %t4753, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4759
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4760 = call i64 @rt_null_p(i64 2)
  %t4761 = icmp ne i64 %t4760, 1
  br i1 %t4761, label %then1171, label %else1172
then1171:
  %t4762 = call i64 @rt_vector_length(i64 %a1)
  %t4763 = call i64 @rt_make_vector(i64 %t4762, i64 0)
  %t4764 = call ptr @rt_alloc_words(i64 6)
  %t4765 = ptrtoint ptr %t4764 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_947" to i64), ptr %t4764
  %t4766 = or i64 %t4765, 4
  %t4767 = getelementptr i64, ptr %t4764, i64 1
  store i64 %t4762, ptr %t4767
  %t4768 = getelementptr i64, ptr %t4764, i64 2
  store i64 %t4763, ptr %t4768
  %t4769 = getelementptr i64, ptr %t4764, i64 3
  store i64 %a0, ptr %t4769
  %t4770 = getelementptr i64, ptr %t4764, i64 4
  store i64 %a1, ptr %t4770
  %t4771 = getelementptr i64, ptr %t4764, i64 5
  store i64 %t4766, ptr %t4771
  %t4772 = musttail call fastcc i64 @"scheme.base:code_947"(i64 %t4766, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4772
else1172:
  %t4773 = call i64 @rt_cons(i64 %a1, i64 2)
  %t4774 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4774)
  %t4775 = and i64 %t4774, -8
  %t4776 = inttoptr i64 %t4775 to ptr
  %t4777 = load i64, ptr %t4776
  %t4778 = inttoptr i64 %t4777 to ptr
  %t4779 = call fastcc i64%t4778(i64 %t4774, i64 1, i64 %t4773, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4780 = call i64 @rt_make_vector(i64 %t4779, i64 0)
  %t4781 = call ptr @rt_alloc_words(i64 6)
  %t4782 = ptrtoint ptr %t4781 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_949" to i64), ptr %t4781
  %t4783 = or i64 %t4782, 4
  %t4784 = getelementptr i64, ptr %t4781, i64 1
  store i64 %t4779, ptr %t4784
  %t4785 = getelementptr i64, ptr %t4781, i64 2
  store i64 %t4780, ptr %t4785
  %t4786 = getelementptr i64, ptr %t4781, i64 3
  store i64 %a0, ptr %t4786
  %t4787 = getelementptr i64, ptr %t4781, i64 4
  store i64 %t4773, ptr %t4787
  %t4788 = getelementptr i64, ptr %t4781, i64 5
  store i64 %t4783, ptr %t4788
  %t4789 = musttail call fastcc i64 @"scheme.base:code_949"(i64 %t4783, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4789
}

define fastcc i64 @"scheme.base:code_966"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4793 = icmp eq i64 %argc, 1
  br i1 %t4793, label %argok1174, label %arityerr1173
arityerr1173:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.358)
  unreachable
argok1174:
  %t4794 = and i64 %self, -8
  %t4795 = inttoptr i64 %t4794 to ptr
  %t4796 = getelementptr i64, ptr %t4795, i64 1
  %t4797 = load i64, ptr %t4796
  %t4798 = or i64 %a0, %t4797
  %t4799 = and i64 %t4798, 7
  %t4800 = icmp eq i64 %t4799, 0
  br i1 %t4800, label %fixfast1175, label %fixslow1176
fixfast1175:
  %t4801 = icmp eq i64 %a0, %t4797
  %t4802 = select i1 %t4801, i64 257, i64 1
  br label %fixmerge1177
fixslow1176:
  %t4803 = call i64 @rt_num_eq(i64 %a0, i64 %t4797)
  br label %fixmerge1177
fixmerge1177:
  %t4804 = phi i64 [ %t4802, %fixfast1175 ], [ %t4803, %fixslow1176 ]
  %t4805 = icmp ne i64 %t4804, 1
  br i1 %t4805, label %then1178, label %else1179
then1178:
  %t4806 = load i64, ptr @"emit.internal:void"
  %t4807 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4806, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4807
else1179:
  %t4808 = and i64 %self, -8
  %t4809 = inttoptr i64 %t4808 to ptr
  %t4810 = getelementptr i64, ptr %t4809, i64 3
  %t4811 = load i64, ptr %t4810
  %t4812 = call i64 @rt_vector_ref(i64 %t4811, i64 %a0)
  %t4813 = and i64 %self, -8
  %t4814 = inttoptr i64 %t4813 to ptr
  %t4815 = getelementptr i64, ptr %t4814, i64 2
  %t4816 = load i64, ptr %t4815
  call void @rt_check_callable(i64 %t4816)
  %t4817 = and i64 %t4816, -8
  %t4818 = inttoptr i64 %t4817 to ptr
  %t4819 = load i64, ptr %t4818
  %t4820 = inttoptr i64 %t4819 to ptr
  %t4821 = call fastcc i64%t4820(i64 %t4816, i64 1, i64 %t4812, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4822 = or i64 %a0, 8
  %t4823 = and i64 %t4822, 7
  %t4824 = icmp eq i64 %t4823, 0
  br i1 %t4824, label %fixfast1180, label %fixslow1181
fixfast1180:
  %t4825 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4826 = extractvalue {i64, i1} %t4825, 0
  %t4827 = extractvalue {i64, i1} %t4825, 1
  br i1 %t4827, label %fixslow1181, label %fixmerge1182
fixslow1181:
  %t4828 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1182
fixmerge1182:
  %t4829 = phi i64 [ %t4826, %fixfast1180 ], [ %t4828, %fixslow1181 ]
  %t4830 = musttail call fastcc i64 @"scheme.base:code_966"(i64 %self, i64 1, i64 %t4829, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4830
}

define fastcc i64 @"scheme.base:code_968"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4831 = icmp eq i64 %argc, 1
  br i1 %t4831, label %argok1184, label %arityerr1183
arityerr1183:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.360)
  unreachable
argok1184:
  %t4832 = and i64 %self, -8
  %t4833 = inttoptr i64 %t4832 to ptr
  %t4834 = getelementptr i64, ptr %t4833, i64 1
  %t4835 = load i64, ptr %t4834
  %t4836 = or i64 %a0, %t4835
  %t4837 = and i64 %t4836, 7
  %t4838 = icmp eq i64 %t4837, 0
  br i1 %t4838, label %fixfast1185, label %fixslow1186
fixfast1185:
  %t4839 = icmp eq i64 %a0, %t4835
  %t4840 = select i1 %t4839, i64 257, i64 1
  br label %fixmerge1187
fixslow1186:
  %t4841 = call i64 @rt_num_eq(i64 %a0, i64 %t4835)
  br label %fixmerge1187
fixmerge1187:
  %t4842 = phi i64 [ %t4840, %fixfast1185 ], [ %t4841, %fixslow1186 ]
  %t4843 = icmp ne i64 %t4842, 1
  br i1 %t4843, label %then1188, label %else1189
then1188:
  %t4844 = load i64, ptr @"emit.internal:void"
  %t4845 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4844, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4845
else1189:
  %t4846 = and i64 %self, -8
  %t4847 = inttoptr i64 %t4846 to ptr
  %t4848 = getelementptr i64, ptr %t4847, i64 3
  %t4849 = load i64, ptr %t4848
  %t4850 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4850)
  %t4851 = and i64 %t4850, -8
  %t4852 = inttoptr i64 %t4851 to ptr
  %t4853 = load i64, ptr %t4852
  %t4854 = inttoptr i64 %t4853 to ptr
  %t4855 = call fastcc i64%t4854(i64 %t4850, i64 2, i64 %t4849, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4856 = and i64 %self, -8
  %t4857 = inttoptr i64 %t4856 to ptr
  %t4858 = getelementptr i64, ptr %t4857, i64 2
  %t4859 = load i64, ptr %t4858
  call void @rt_check_callable(i64 %t4859)
  %t4860 = and i64 %t4859, -8
  %t4861 = inttoptr i64 %t4860 to ptr
  %t4862 = load i64, ptr %t4861
  %t4863 = inttoptr i64 %t4862 to ptr
  %t4864 = call i64 @rt_list_length(i64 %t4855)
  %t4865 = add i64 0, %t4864
  %t4866 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t4855, i64 8)
  %t4878 = getelementptr i64, ptr %t4866, i64 0
  %t4870 = load i64, ptr %t4878
  %t4879 = getelementptr i64, ptr %t4866, i64 1
  %t4871 = load i64, ptr %t4879
  %t4880 = getelementptr i64, ptr %t4866, i64 2
  %t4872 = load i64, ptr %t4880
  %t4881 = getelementptr i64, ptr %t4866, i64 3
  %t4873 = load i64, ptr %t4881
  %t4882 = getelementptr i64, ptr %t4866, i64 4
  %t4874 = load i64, ptr %t4882
  %t4883 = getelementptr i64, ptr %t4866, i64 5
  %t4875 = load i64, ptr %t4883
  %t4884 = getelementptr i64, ptr %t4866, i64 6
  %t4876 = load i64, ptr %t4884
  %t4885 = getelementptr i64, ptr %t4866, i64 7
  %t4877 = load i64, ptr %t4885
  %t4867 = icmp sgt i64 %t4865, 8
  %t4868 = getelementptr i64, ptr %t4866, i64 8
  %t4869 = select i1 %t4867, ptr %t4868, ptr null
  %t4886 = call fastcc i64%t4863(i64 %t4859, i64 %t4865, i64 %t4870, i64 %t4871, i64 %t4872, i64 %t4873, i64 %t4874, i64 %t4875, i64 %t4876, i64 %t4877, ptr %t4869)
  %t4887 = or i64 %a0, 8
  %t4888 = and i64 %t4887, 7
  %t4889 = icmp eq i64 %t4888, 0
  br i1 %t4889, label %fixfast1190, label %fixslow1191
fixfast1190:
  %t4890 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4891 = extractvalue {i64, i1} %t4890, 0
  %t4892 = extractvalue {i64, i1} %t4890, 1
  br i1 %t4892, label %fixslow1191, label %fixmerge1192
fixslow1191:
  %t4893 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1192
fixmerge1192:
  %t4894 = phi i64 [ %t4891, %fixfast1190 ], [ %t4893, %fixslow1191 ]
  %t4895 = musttail call fastcc i64 @"scheme.base:code_968"(i64 %self, i64 1, i64 %t4894, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4895
}

define fastcc i64 @"scheme.base:code:vector-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4896 = icmp sge i64 %argc, 2
  br i1 %t4896, label %argok1194, label %arityerr1193
arityerr1193:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.362)
  unreachable
argok1194:
  %t4897 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4897
  %t4898 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4898
  %t4899 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4899
  %t4900 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4900
  %t4901 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4901
  %t4902 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4902
  %t4903 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4903
  %t4904 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4904
  %t4905 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t4906 = call i64 @rt_null_p(i64 %t4905)
  %t4907 = icmp ne i64 %t4906, 1
  br i1 %t4907, label %then1195, label %else1196
then1195:
  %t4908 = call i64 @rt_vector_length(i64 %a1)
  %t4909 = call ptr @rt_alloc_words(i64 5)
  %t4910 = ptrtoint ptr %t4909 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_966" to i64), ptr %t4909
  %t4911 = or i64 %t4910, 4
  %t4912 = getelementptr i64, ptr %t4909, i64 1
  store i64 %t4908, ptr %t4912
  %t4913 = getelementptr i64, ptr %t4909, i64 2
  store i64 %a0, ptr %t4913
  %t4914 = getelementptr i64, ptr %t4909, i64 3
  store i64 %a1, ptr %t4914
  %t4915 = getelementptr i64, ptr %t4909, i64 4
  store i64 %t4911, ptr %t4915
  %t4916 = musttail call fastcc i64 @"scheme.base:code_966"(i64 %t4911, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4916
else1196:
  %t4917 = call i64 @rt_cons(i64 %a1, i64 %t4905)
  %t4918 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4918)
  %t4919 = and i64 %t4918, -8
  %t4920 = inttoptr i64 %t4919 to ptr
  %t4921 = load i64, ptr %t4920
  %t4922 = inttoptr i64 %t4921 to ptr
  %t4923 = call fastcc i64%t4922(i64 %t4918, i64 1, i64 %t4917, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4924 = call ptr @rt_alloc_words(i64 5)
  %t4925 = ptrtoint ptr %t4924 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_968" to i64), ptr %t4924
  %t4926 = or i64 %t4925, 4
  %t4927 = getelementptr i64, ptr %t4924, i64 1
  store i64 %t4923, ptr %t4927
  %t4928 = getelementptr i64, ptr %t4924, i64 2
  store i64 %a0, ptr %t4928
  %t4929 = getelementptr i64, ptr %t4924, i64 3
  store i64 %t4917, ptr %t4929
  %t4930 = getelementptr i64, ptr %t4924, i64 4
  store i64 %t4926, ptr %t4930
  %t4931 = musttail call fastcc i64 @"scheme.base:code_968"(i64 %t4926, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4931
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4932 = call i64 @rt_null_p(i64 2)
  %t4933 = icmp ne i64 %t4932, 1
  br i1 %t4933, label %then1197, label %else1198
then1197:
  %t4934 = call i64 @rt_vector_length(i64 %a1)
  %t4935 = call ptr @rt_alloc_words(i64 5)
  %t4936 = ptrtoint ptr %t4935 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_966" to i64), ptr %t4935
  %t4937 = or i64 %t4936, 4
  %t4938 = getelementptr i64, ptr %t4935, i64 1
  store i64 %t4934, ptr %t4938
  %t4939 = getelementptr i64, ptr %t4935, i64 2
  store i64 %a0, ptr %t4939
  %t4940 = getelementptr i64, ptr %t4935, i64 3
  store i64 %a1, ptr %t4940
  %t4941 = getelementptr i64, ptr %t4935, i64 4
  store i64 %t4937, ptr %t4941
  %t4942 = musttail call fastcc i64 @"scheme.base:code_966"(i64 %t4937, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4942
else1198:
  %t4943 = call i64 @rt_cons(i64 %a1, i64 2)
  %t4944 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4944)
  %t4945 = and i64 %t4944, -8
  %t4946 = inttoptr i64 %t4945 to ptr
  %t4947 = load i64, ptr %t4946
  %t4948 = inttoptr i64 %t4947 to ptr
  %t4949 = call fastcc i64%t4948(i64 %t4944, i64 1, i64 %t4943, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4950 = call ptr @rt_alloc_words(i64 5)
  %t4951 = ptrtoint ptr %t4950 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_968" to i64), ptr %t4950
  %t4952 = or i64 %t4951, 4
  %t4953 = getelementptr i64, ptr %t4950, i64 1
  store i64 %t4949, ptr %t4953
  %t4954 = getelementptr i64, ptr %t4950, i64 2
  store i64 %a0, ptr %t4954
  %t4955 = getelementptr i64, ptr %t4950, i64 3
  store i64 %t4943, ptr %t4955
  %t4956 = getelementptr i64, ptr %t4950, i64 4
  store i64 %t4952, ptr %t4956
  %t4957 = musttail call fastcc i64 @"scheme.base:code_968"(i64 %t4952, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4957
}

define fastcc i64 @"scheme.base:code:vec-min-len"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4961 = icmp eq i64 %argc, 1
  br i1 %t4961, label %argok1200, label %arityerr1199
arityerr1199:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.364)
  unreachable
argok1200:
  %t4962 = call i64 @rt_cdr(i64 %a0)
  %t4963 = call i64 @rt_null_p(i64 %t4962)
  %t4964 = icmp ne i64 %t4963, 1
  br i1 %t4964, label %then1201, label %else1202
then1201:
  %t4965 = call i64 @rt_car(i64 %a0)
  %t4966 = call i64 @rt_vector_length(i64 %t4965)
  ret i64 %t4966
else1202:
  %t4967 = call i64 @rt_car(i64 %a0)
  %t4968 = call i64 @rt_vector_length(i64 %t4967)
  %t4969 = call i64 @rt_cdr(i64 %a0)
  %t4970 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4970)
  %t4971 = and i64 %t4970, -8
  %t4972 = inttoptr i64 %t4971 to ptr
  %t4973 = load i64, ptr %t4972
  %t4974 = inttoptr i64 %t4973 to ptr
  %t4975 = call fastcc i64%t4974(i64 %t4970, i64 1, i64 %t4969, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4976 = or i64 %t4968, %t4975
  %t4977 = and i64 %t4976, 7
  %t4978 = icmp eq i64 %t4977, 0
  br i1 %t4978, label %fixfast1203, label %fixslow1204
fixfast1203:
  %t4979 = icmp slt i64 %t4968, %t4975
  %t4980 = select i1 %t4979, i64 257, i64 1
  br label %fixmerge1205
fixslow1204:
  %t4981 = call i64 @rt_lt(i64 %t4968, i64 %t4975)
  br label %fixmerge1205
fixmerge1205:
  %t4982 = phi i64 [ %t4980, %fixfast1203 ], [ %t4981, %fixslow1204 ]
  %t4983 = icmp ne i64 %t4982, 1
  br i1 %t4983, label %then1206, label %else1207
then1206:
  ret i64 %t4968
else1207:
  ret i64 %t4975
}

define fastcc i64 @"scheme.base:code:vec-nth"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4987 = icmp eq i64 %argc, 2
  br i1 %t4987, label %argok1209, label %arityerr1208
arityerr1208:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.366)
  unreachable
argok1209:
  %t4988 = call i64 @rt_null_p(i64 %a0)
  %t4989 = icmp ne i64 %t4988, 1
  br i1 %t4989, label %then1210, label %else1211
then1210:
  ret i64 2
else1211:
  %t4990 = call i64 @rt_car(i64 %a0)
  %t4991 = call i64 @rt_vector_ref(i64 %t4990, i64 %a1)
  %t4992 = call i64 @rt_cdr(i64 %a0)
  %t4993 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4993)
  %t4994 = and i64 %t4993, -8
  %t4995 = inttoptr i64 %t4994 to ptr
  %t4996 = load i64, ptr %t4995
  %t4997 = inttoptr i64 %t4996 to ptr
  %t4998 = call fastcc i64%t4997(i64 %t4993, i64 2, i64 %t4992, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4999 = call i64 @rt_cons(i64 %t4991, i64 %t4998)
  ret i64 %t4999
}

define fastcc i64 @"scheme.base:code_990"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5003 = icmp eq i64 %argc, 1
  br i1 %t5003, label %argok1213, label %arityerr1212
arityerr1212:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.368)
  unreachable
argok1213:
  %t5004 = and i64 %self, -8
  %t5005 = inttoptr i64 %t5004 to ptr
  %t5006 = getelementptr i64, ptr %t5005, i64 1
  %t5007 = load i64, ptr %t5006
  %t5008 = or i64 %a0, %t5007
  %t5009 = and i64 %t5008, 7
  %t5010 = icmp eq i64 %t5009, 0
  br i1 %t5010, label %fixfast1214, label %fixslow1215
fixfast1214:
  %t5011 = icmp eq i64 %a0, %t5007
  %t5012 = select i1 %t5011, i64 257, i64 1
  br label %fixmerge1216
fixslow1215:
  %t5013 = call i64 @rt_num_eq(i64 %a0, i64 %t5007)
  br label %fixmerge1216
fixmerge1216:
  %t5014 = phi i64 [ %t5012, %fixfast1214 ], [ %t5013, %fixslow1215 ]
  %t5015 = icmp ne i64 %t5014, 1
  br i1 %t5015, label %then1217, label %else1218
then1217:
  %t5016 = and i64 %self, -8
  %t5017 = inttoptr i64 %t5016 to ptr
  %t5018 = getelementptr i64, ptr %t5017, i64 2
  %t5019 = load i64, ptr %t5018
  ret i64 %t5019
else1218:
  %t5020 = and i64 %self, -8
  %t5021 = inttoptr i64 %t5020 to ptr
  %t5022 = getelementptr i64, ptr %t5021, i64 2
  %t5023 = load i64, ptr %t5022
  %t5024 = and i64 %self, -8
  %t5025 = inttoptr i64 %t5024 to ptr
  %t5026 = getelementptr i64, ptr %t5025, i64 3
  %t5027 = load i64, ptr %t5026
  %t5028 = or i64 %a0, %t5027
  %t5029 = and i64 %t5028, 7
  %t5030 = icmp eq i64 %t5029, 0
  br i1 %t5030, label %fixfast1219, label %fixslow1220
fixfast1219:
  %t5031 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t5027)
  %t5032 = extractvalue {i64, i1} %t5031, 0
  %t5033 = extractvalue {i64, i1} %t5031, 1
  br i1 %t5033, label %fixslow1220, label %fixmerge1221
fixslow1220:
  %t5034 = call i64 @rt_sub(i64 %a0, i64 %t5027)
  br label %fixmerge1221
fixmerge1221:
  %t5035 = phi i64 [ %t5032, %fixfast1219 ], [ %t5034, %fixslow1220 ]
  %t5036 = and i64 %self, -8
  %t5037 = inttoptr i64 %t5036 to ptr
  %t5038 = getelementptr i64, ptr %t5037, i64 4
  %t5039 = load i64, ptr %t5038
  %t5040 = call i64 @rt_string_ref(i64 %t5039, i64 %a0)
  %t5041 = call i64 @rt_vector_set(i64 %t5023, i64 %t5035, i64 %t5040)
  %t5042 = or i64 %a0, 8
  %t5043 = and i64 %t5042, 7
  %t5044 = icmp eq i64 %t5043, 0
  br i1 %t5044, label %fixfast1222, label %fixslow1223
fixfast1222:
  %t5045 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5046 = extractvalue {i64, i1} %t5045, 0
  %t5047 = extractvalue {i64, i1} %t5045, 1
  br i1 %t5047, label %fixslow1223, label %fixmerge1224
fixslow1223:
  %t5048 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1224
fixmerge1224:
  %t5049 = phi i64 [ %t5046, %fixfast1222 ], [ %t5048, %fixslow1223 ]
  %t5050 = musttail call fastcc i64 @"scheme.base:code_990"(i64 %self, i64 1, i64 %t5049, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5050
}

define fastcc i64 @"scheme.base:code:string->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t5051 = icmp sge i64 %argc, 1
  br i1 %t5051, label %argok1226, label %arityerr1225
arityerr1225:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.370)
  unreachable
argok1226:
  %t5052 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t5052
  %t5053 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t5053
  %t5054 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t5054
  %t5055 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t5055
  %t5056 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t5056
  %t5057 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t5057
  %t5058 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t5058
  %t5059 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t5059
  %t5060 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t5061 = call i64 @rt_string_length(i64 %a0)
  %t5062 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5062)
  %t5063 = and i64 %t5062, -8
  %t5064 = inttoptr i64 %t5063 to ptr
  %t5065 = load i64, ptr %t5064
  %t5066 = inttoptr i64 %t5065 to ptr
  %t5067 = call fastcc i64%t5066(i64 %t5062, i64 1, i64 %t5060, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5068 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5068)
  %t5069 = and i64 %t5068, -8
  %t5070 = inttoptr i64 %t5069 to ptr
  %t5071 = load i64, ptr %t5070
  %t5072 = inttoptr i64 %t5071 to ptr
  %t5073 = call fastcc i64%t5072(i64 %t5068, i64 2, i64 %t5060, i64 %t5061, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5074 = load i64, ptr @.sym.slot.372
  %t5075 = icmp eq i64 %t5074, 0
  br i1 %t5075, label %intern1227, label %interned1228
intern1227:
  %t5076 = call i64 @rt_intern(ptr @.str.sym.371)
  store i64 %t5076, ptr @.sym.slot.372
  br label %interned1228
interned1228:
  %t5077 = phi i64 [ %t5074, %argok1226 ], [ %t5076, %intern1227 ]
  %t5078 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5078)
  %t5079 = and i64 %t5078, -8
  %t5080 = inttoptr i64 %t5079 to ptr
  %t5081 = load i64, ptr %t5080
  %t5082 = inttoptr i64 %t5081 to ptr
  %t5083 = call fastcc i64%t5082(i64 %t5078, i64 4, i64 %t5077, i64 %t5067, i64 %t5073, i64 %t5061, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5084 = or i64 %t5073, %t5067
  %t5085 = and i64 %t5084, 7
  %t5086 = icmp eq i64 %t5085, 0
  br i1 %t5086, label %fixfast1229, label %fixslow1230
fixfast1229:
  %t5087 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5073, i64 %t5067)
  %t5088 = extractvalue {i64, i1} %t5087, 0
  %t5089 = extractvalue {i64, i1} %t5087, 1
  br i1 %t5089, label %fixslow1230, label %fixmerge1231
fixslow1230:
  %t5090 = call i64 @rt_sub(i64 %t5073, i64 %t5067)
  br label %fixmerge1231
fixmerge1231:
  %t5091 = phi i64 [ %t5088, %fixfast1229 ], [ %t5090, %fixslow1230 ]
  %t5092 = call i64 @rt_make_vector(i64 %t5091, i64 0)
  %t5093 = call ptr @rt_alloc_words(i64 6)
  %t5094 = ptrtoint ptr %t5093 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_990" to i64), ptr %t5093
  %t5095 = or i64 %t5094, 4
  %t5096 = getelementptr i64, ptr %t5093, i64 1
  store i64 %t5073, ptr %t5096
  %t5097 = getelementptr i64, ptr %t5093, i64 2
  store i64 %t5092, ptr %t5097
  %t5098 = getelementptr i64, ptr %t5093, i64 3
  store i64 %t5067, ptr %t5098
  %t5099 = getelementptr i64, ptr %t5093, i64 4
  store i64 %a0, ptr %t5099
  %t5100 = getelementptr i64, ptr %t5093, i64 5
  store i64 %t5095, ptr %t5100
  %t5101 = musttail call fastcc i64 @"scheme.base:code_990"(i64 %t5095, i64 1, i64 %t5067, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5101
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5102 = call i64 @rt_string_length(i64 %a0)
  %t5103 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5103)
  %t5104 = and i64 %t5103, -8
  %t5105 = inttoptr i64 %t5104 to ptr
  %t5106 = load i64, ptr %t5105
  %t5107 = inttoptr i64 %t5106 to ptr
  %t5108 = call fastcc i64%t5107(i64 %t5103, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5109 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5109)
  %t5110 = and i64 %t5109, -8
  %t5111 = inttoptr i64 %t5110 to ptr
  %t5112 = load i64, ptr %t5111
  %t5113 = inttoptr i64 %t5112 to ptr
  %t5114 = call fastcc i64%t5113(i64 %t5109, i64 2, i64 2, i64 %t5102, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5115 = load i64, ptr @.sym.slot.372
  %t5116 = icmp eq i64 %t5115, 0
  br i1 %t5116, label %intern1232, label %interned1233
intern1232:
  %t5117 = call i64 @rt_intern(ptr @.str.sym.371)
  store i64 %t5117, ptr @.sym.slot.372
  br label %interned1233
interned1233:
  %t5118 = phi i64 [ %t5115, %entry ], [ %t5117, %intern1232 ]
  %t5119 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5119)
  %t5120 = and i64 %t5119, -8
  %t5121 = inttoptr i64 %t5120 to ptr
  %t5122 = load i64, ptr %t5121
  %t5123 = inttoptr i64 %t5122 to ptr
  %t5124 = call fastcc i64%t5123(i64 %t5119, i64 4, i64 %t5118, i64 %t5108, i64 %t5114, i64 %t5102, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5125 = or i64 %t5114, %t5108
  %t5126 = and i64 %t5125, 7
  %t5127 = icmp eq i64 %t5126, 0
  br i1 %t5127, label %fixfast1234, label %fixslow1235
fixfast1234:
  %t5128 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5114, i64 %t5108)
  %t5129 = extractvalue {i64, i1} %t5128, 0
  %t5130 = extractvalue {i64, i1} %t5128, 1
  br i1 %t5130, label %fixslow1235, label %fixmerge1236
fixslow1235:
  %t5131 = call i64 @rt_sub(i64 %t5114, i64 %t5108)
  br label %fixmerge1236
fixmerge1236:
  %t5132 = phi i64 [ %t5129, %fixfast1234 ], [ %t5131, %fixslow1235 ]
  %t5133 = call i64 @rt_make_vector(i64 %t5132, i64 0)
  %t5134 = call ptr @rt_alloc_words(i64 6)
  %t5135 = ptrtoint ptr %t5134 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_990" to i64), ptr %t5134
  %t5136 = or i64 %t5135, 4
  %t5137 = getelementptr i64, ptr %t5134, i64 1
  store i64 %t5114, ptr %t5137
  %t5138 = getelementptr i64, ptr %t5134, i64 2
  store i64 %t5133, ptr %t5138
  %t5139 = getelementptr i64, ptr %t5134, i64 3
  store i64 %t5108, ptr %t5139
  %t5140 = getelementptr i64, ptr %t5134, i64 4
  store i64 %a0, ptr %t5140
  %t5141 = getelementptr i64, ptr %t5134, i64 5
  store i64 %t5136, ptr %t5141
  %t5142 = musttail call fastcc i64 @"scheme.base:code_990"(i64 %t5136, i64 1, i64 %t5108, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5142
}

define fastcc i64 @"scheme.base:code:vector->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t5146 = icmp sge i64 %argc, 1
  br i1 %t5146, label %argok1238, label %arityerr1237
arityerr1237:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.374)
  unreachable
argok1238:
  %t5147 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t5147
  %t5148 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t5148
  %t5149 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t5149
  %t5150 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t5150
  %t5151 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t5151
  %t5152 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t5152
  %t5153 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t5153
  %t5154 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t5154
  %t5155 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t5156 = call i64 @rt_vector_length(i64 %a0)
  %t5157 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5157)
  %t5158 = and i64 %t5157, -8
  %t5159 = inttoptr i64 %t5158 to ptr
  %t5160 = load i64, ptr %t5159
  %t5161 = inttoptr i64 %t5160 to ptr
  %t5162 = call fastcc i64%t5161(i64 %t5157, i64 1, i64 %t5155, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5163 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5163)
  %t5164 = and i64 %t5163, -8
  %t5165 = inttoptr i64 %t5164 to ptr
  %t5166 = load i64, ptr %t5165
  %t5167 = inttoptr i64 %t5166 to ptr
  %t5168 = call fastcc i64%t5167(i64 %t5163, i64 2, i64 %t5155, i64 %t5156, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5169 = load i64, ptr @.sym.slot.376
  %t5170 = icmp eq i64 %t5169, 0
  br i1 %t5170, label %intern1239, label %interned1240
intern1239:
  %t5171 = call i64 @rt_intern(ptr @.str.sym.375)
  store i64 %t5171, ptr @.sym.slot.376
  br label %interned1240
interned1240:
  %t5172 = phi i64 [ %t5169, %argok1238 ], [ %t5171, %intern1239 ]
  %t5173 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5173)
  %t5174 = and i64 %t5173, -8
  %t5175 = inttoptr i64 %t5174 to ptr
  %t5176 = load i64, ptr %t5175
  %t5177 = inttoptr i64 %t5176 to ptr
  %t5178 = call fastcc i64%t5177(i64 %t5173, i64 4, i64 %t5172, i64 %t5162, i64 %t5168, i64 %t5156, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5179 = load i64, ptr @"scheme.base:vector->list"
  call void @rt_check_callable(i64 %t5179)
  %t5180 = and i64 %t5179, -8
  %t5181 = inttoptr i64 %t5180 to ptr
  %t5182 = load i64, ptr %t5181
  %t5183 = inttoptr i64 %t5182 to ptr
  %t5184 = call fastcc i64%t5183(i64 %t5179, i64 3, i64 %a0, i64 %t5162, i64 %t5168, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5185 = call i64 @rt_list_to_string(i64 %t5184)
  ret i64 %t5185
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5186 = call i64 @rt_vector_length(i64 %a0)
  %t5187 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5187)
  %t5188 = and i64 %t5187, -8
  %t5189 = inttoptr i64 %t5188 to ptr
  %t5190 = load i64, ptr %t5189
  %t5191 = inttoptr i64 %t5190 to ptr
  %t5192 = call fastcc i64%t5191(i64 %t5187, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5193 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5193)
  %t5194 = and i64 %t5193, -8
  %t5195 = inttoptr i64 %t5194 to ptr
  %t5196 = load i64, ptr %t5195
  %t5197 = inttoptr i64 %t5196 to ptr
  %t5198 = call fastcc i64%t5197(i64 %t5193, i64 2, i64 2, i64 %t5186, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5199 = load i64, ptr @.sym.slot.376
  %t5200 = icmp eq i64 %t5199, 0
  br i1 %t5200, label %intern1241, label %interned1242
intern1241:
  %t5201 = call i64 @rt_intern(ptr @.str.sym.375)
  store i64 %t5201, ptr @.sym.slot.376
  br label %interned1242
interned1242:
  %t5202 = phi i64 [ %t5199, %entry ], [ %t5201, %intern1241 ]
  %t5203 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5203)
  %t5204 = and i64 %t5203, -8
  %t5205 = inttoptr i64 %t5204 to ptr
  %t5206 = load i64, ptr %t5205
  %t5207 = inttoptr i64 %t5206 to ptr
  %t5208 = call fastcc i64%t5207(i64 %t5203, i64 4, i64 %t5202, i64 %t5192, i64 %t5198, i64 %t5186, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5209 = load i64, ptr @"scheme.base:vector->list"
  call void @rt_check_callable(i64 %t5209)
  %t5210 = and i64 %t5209, -8
  %t5211 = inttoptr i64 %t5210 to ptr
  %t5212 = load i64, ptr %t5211
  %t5213 = inttoptr i64 %t5212 to ptr
  %t5214 = call fastcc i64%t5213(i64 %t5209, i64 3, i64 %a0, i64 %t5192, i64 %t5198, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5215 = call i64 @rt_list_to_string(i64 %t5214)
  ret i64 %t5215
}

define fastcc i64 @"scheme.base:code_1010"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5219 = icmp eq i64 %argc, 1
  br i1 %t5219, label %argok1244, label %arityerr1243
arityerr1243:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.378)
  unreachable
argok1244:
  %t5220 = and i64 %self, -8
  %t5221 = inttoptr i64 %t5220 to ptr
  %t5222 = getelementptr i64, ptr %t5221, i64 1
  %t5223 = load i64, ptr %t5222
  %t5224 = or i64 %a0, %t5223
  %t5225 = and i64 %t5224, 7
  %t5226 = icmp eq i64 %t5225, 0
  br i1 %t5226, label %fixfast1245, label %fixslow1246
fixfast1245:
  %t5227 = icmp eq i64 %a0, %t5223
  %t5228 = select i1 %t5227, i64 257, i64 1
  br label %fixmerge1247
fixslow1246:
  %t5229 = call i64 @rt_num_eq(i64 %a0, i64 %t5223)
  br label %fixmerge1247
fixmerge1247:
  %t5230 = phi i64 [ %t5228, %fixfast1245 ], [ %t5229, %fixslow1246 ]
  %t5231 = icmp ne i64 %t5230, 1
  br i1 %t5231, label %then1248, label %else1249
then1248:
  %t5232 = and i64 %self, -8
  %t5233 = inttoptr i64 %t5232 to ptr
  %t5234 = getelementptr i64, ptr %t5233, i64 2
  %t5235 = load i64, ptr %t5234
  ret i64 %t5235
else1249:
  %t5236 = and i64 %self, -8
  %t5237 = inttoptr i64 %t5236 to ptr
  %t5238 = getelementptr i64, ptr %t5237, i64 3
  %t5239 = load i64, ptr %t5238
  %t5240 = and i64 %self, -8
  %t5241 = inttoptr i64 %t5240 to ptr
  %t5242 = getelementptr i64, ptr %t5241, i64 4
  %t5243 = load i64, ptr %t5242
  %t5244 = and i64 %self, -8
  %t5245 = inttoptr i64 %t5244 to ptr
  %t5246 = getelementptr i64, ptr %t5245, i64 5
  %t5247 = load i64, ptr %t5246
  %t5248 = and i64 %self, -8
  %t5249 = inttoptr i64 %t5248 to ptr
  %t5250 = getelementptr i64, ptr %t5249, i64 6
  %t5251 = load i64, ptr %t5250
  %t5252 = load i64, ptr @"scheme.base:str-map-call"
  call void @rt_check_callable(i64 %t5252)
  %t5253 = and i64 %t5252, -8
  %t5254 = inttoptr i64 %t5253 to ptr
  %t5255 = load i64, ptr %t5254
  %t5256 = inttoptr i64 %t5255 to ptr
  %t5257 = call fastcc i64%t5256(i64 %t5252, i64 5, i64 %t5239, i64 %t5243, i64 %t5247, i64 %t5251, i64 %a0, i64 0, i64 0, i64 0, ptr null)
  %t5258 = call i64 @rt_char_p(i64 %t5257)
  %t5259 = icmp ne i64 %t5258, 1
  br i1 %t5259, label %then1250, label %else1251
then1250:
  %t5260 = and i64 %self, -8
  %t5261 = inttoptr i64 %t5260 to ptr
  %t5262 = getelementptr i64, ptr %t5261, i64 2
  %t5263 = load i64, ptr %t5262
  %t5264 = call i64 @rt_string_set(i64 %t5263, i64 %a0, i64 %t5257)
  %t5265 = or i64 %a0, 8
  %t5266 = and i64 %t5265, 7
  %t5267 = icmp eq i64 %t5266, 0
  br i1 %t5267, label %fixfast1252, label %fixslow1253
fixfast1252:
  %t5268 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5269 = extractvalue {i64, i1} %t5268, 0
  %t5270 = extractvalue {i64, i1} %t5268, 1
  br i1 %t5270, label %fixslow1253, label %fixmerge1254
fixslow1253:
  %t5271 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1254
fixmerge1254:
  %t5272 = phi i64 [ %t5269, %fixfast1252 ], [ %t5271, %fixslow1253 ]
  %t5273 = musttail call fastcc i64 @"scheme.base:code_1010"(i64 %self, i64 1, i64 %t5272, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5273
else1251:
  %t5274 = and i64 %self, -8
  %t5275 = inttoptr i64 %t5274 to ptr
  %t5276 = getelementptr i64, ptr %t5275, i64 3
  %t5277 = load i64, ptr %t5276
  %t5278 = and i64 %self, -8
  %t5279 = inttoptr i64 %t5278 to ptr
  %t5280 = getelementptr i64, ptr %t5279, i64 4
  %t5281 = load i64, ptr %t5280
  %t5282 = and i64 %self, -8
  %t5283 = inttoptr i64 %t5282 to ptr
  %t5284 = getelementptr i64, ptr %t5283, i64 5
  %t5285 = load i64, ptr %t5284
  %t5286 = and i64 %self, -8
  %t5287 = inttoptr i64 %t5286 to ptr
  %t5288 = getelementptr i64, ptr %t5287, i64 6
  %t5289 = load i64, ptr %t5288
  %t5290 = and i64 %self, -8
  %t5291 = inttoptr i64 %t5290 to ptr
  %t5292 = getelementptr i64, ptr %t5291, i64 1
  %t5293 = load i64, ptr %t5292
  %t5294 = or i64 %a0, 8
  %t5295 = and i64 %t5294, 7
  %t5296 = icmp eq i64 %t5295, 0
  br i1 %t5296, label %fixfast1255, label %fixslow1256
fixfast1255:
  %t5297 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5298 = extractvalue {i64, i1} %t5297, 0
  %t5299 = extractvalue {i64, i1} %t5297, 1
  br i1 %t5299, label %fixslow1256, label %fixmerge1257
fixslow1256:
  %t5300 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1257
fixmerge1257:
  %t5301 = phi i64 [ %t5298, %fixfast1255 ], [ %t5300, %fixslow1256 ]
  %t5302 = load i64, ptr @"scheme.base:str-map-piece"
  call void @rt_check_callable(i64 %t5302)
  %t5303 = and i64 %t5302, -8
  %t5304 = inttoptr i64 %t5303 to ptr
  %t5305 = load i64, ptr %t5304
  %t5306 = inttoptr i64 %t5305 to ptr
  %t5307 = call fastcc i64%t5306(i64 %t5302, i64 1, i64 %t5257, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5308 = and i64 %self, -8
  %t5309 = inttoptr i64 %t5308 to ptr
  %t5310 = getelementptr i64, ptr %t5309, i64 2
  %t5311 = load i64, ptr %t5310
  %t5312 = call i64 @rt_substring(i64 %t5311, i64 0, i64 %a0)
  %t5313 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t5313)
  %t5314 = and i64 %t5313, -8
  %t5315 = inttoptr i64 %t5314 to ptr
  %t5316 = load i64, ptr %t5315
  %t5317 = inttoptr i64 %t5316 to ptr
  %t5318 = call fastcc i64%t5317(i64 %t5313, i64 2, i64 %t5307, i64 %t5312, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5319 = load i64, ptr @"scheme.base:str-map-rest"
  call void @rt_check_callable(i64 %t5319)
  %t5320 = and i64 %t5319, -8
  %t5321 = inttoptr i64 %t5320 to ptr
  %t5322 = load i64, ptr %t5321
  %t5323 = inttoptr i64 %t5322 to ptr
  %t5324 = musttail call fastcc i64 %t5323(i64 %t5319, i64 7, i64 %t5277, i64 %t5281, i64 %t5285, i64 %t5289, i64 %t5293, i64 %t5301, i64 %t5318, i64 0, ptr null)
  ret i64 %t5324
}

define fastcc i64 @"scheme.base:code:string-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t5325 = icmp sge i64 %argc, 2
  br i1 %t5325, label %argok1259, label %arityerr1258
arityerr1258:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.380)
  unreachable
argok1259:
  %t5326 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t5326
  %t5327 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t5327
  %t5328 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t5328
  %t5329 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t5329
  %t5330 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t5330
  %t5331 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t5331
  %t5332 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t5332
  %t5333 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t5333
  %t5334 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t5335 = call i64 @rt_cons(i64 %a1, i64 %t5334)
  %t5336 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5336)
  %t5337 = and i64 %t5336, -8
  %t5338 = inttoptr i64 %t5337 to ptr
  %t5339 = load i64, ptr %t5338
  %t5340 = inttoptr i64 %t5339 to ptr
  %t5341 = call fastcc i64%t5340(i64 %t5336, i64 1, i64 %t5335, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5342 = call i64 @rt_make_string_fill(i64 %t5341, i64 8201)
  %t5343 = call ptr @rt_alloc_words(i64 8)
  %t5344 = ptrtoint ptr %t5343 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1010" to i64), ptr %t5343
  %t5345 = or i64 %t5344, 4
  %t5346 = getelementptr i64, ptr %t5343, i64 1
  store i64 %t5341, ptr %t5346
  %t5347 = getelementptr i64, ptr %t5343, i64 2
  store i64 %t5342, ptr %t5347
  %t5348 = getelementptr i64, ptr %t5343, i64 3
  store i64 %a0, ptr %t5348
  %t5349 = getelementptr i64, ptr %t5343, i64 4
  store i64 %a1, ptr %t5349
  %t5350 = getelementptr i64, ptr %t5343, i64 5
  store i64 %t5334, ptr %t5350
  %t5351 = getelementptr i64, ptr %t5343, i64 6
  store i64 %t5335, ptr %t5351
  %t5352 = getelementptr i64, ptr %t5343, i64 7
  store i64 %t5345, ptr %t5352
  %t5353 = musttail call fastcc i64 @"scheme.base:code_1010"(i64 %t5345, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5353
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5354 = call i64 @rt_cons(i64 %a1, i64 2)
  %t5355 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5355)
  %t5356 = and i64 %t5355, -8
  %t5357 = inttoptr i64 %t5356 to ptr
  %t5358 = load i64, ptr %t5357
  %t5359 = inttoptr i64 %t5358 to ptr
  %t5360 = call fastcc i64%t5359(i64 %t5355, i64 1, i64 %t5354, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5361 = call i64 @rt_make_string_fill(i64 %t5360, i64 8201)
  %t5362 = call ptr @rt_alloc_words(i64 8)
  %t5363 = ptrtoint ptr %t5362 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1010" to i64), ptr %t5362
  %t5364 = or i64 %t5363, 4
  %t5365 = getelementptr i64, ptr %t5362, i64 1
  store i64 %t5360, ptr %t5365
  %t5366 = getelementptr i64, ptr %t5362, i64 2
  store i64 %t5361, ptr %t5366
  %t5367 = getelementptr i64, ptr %t5362, i64 3
  store i64 %a0, ptr %t5367
  %t5368 = getelementptr i64, ptr %t5362, i64 4
  store i64 %a1, ptr %t5368
  %t5369 = getelementptr i64, ptr %t5362, i64 5
  store i64 2, ptr %t5369
  %t5370 = getelementptr i64, ptr %t5362, i64 6
  store i64 %t5354, ptr %t5370
  %t5371 = getelementptr i64, ptr %t5362, i64 7
  store i64 %t5364, ptr %t5371
  %t5372 = musttail call fastcc i64 @"scheme.base:code_1010"(i64 %t5364, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5372
}

define fastcc i64 @"scheme.base:code:str-map-call"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5376 = icmp eq i64 %argc, 5
  br i1 %t5376, label %argok1261, label %arityerr1260
arityerr1260:
  call void @rt_arity_error(i64 5, i64 %argc, ptr @.proc.382)
  unreachable
argok1261:
  %t5377 = call i64 @rt_null_p(i64 %a2)
  %t5378 = icmp ne i64 %t5377, 1
  br i1 %t5378, label %then1262, label %else1263
then1262:
  %t5379 = call i64 @rt_string_ref(i64 %a1, i64 %a4)
  call void @rt_check_callable(i64 %a0)
  %t5380 = and i64 %a0, -8
  %t5381 = inttoptr i64 %t5380 to ptr
  %t5382 = load i64, ptr %t5381
  %t5383 = inttoptr i64 %t5382 to ptr
  %t5384 = musttail call fastcc i64 %t5383(i64 %a0, i64 1, i64 %t5379, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5384
else1263:
  %t5385 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5385)
  %t5386 = and i64 %t5385, -8
  %t5387 = inttoptr i64 %t5386 to ptr
  %t5388 = load i64, ptr %t5387
  %t5389 = inttoptr i64 %t5388 to ptr
  %t5390 = call fastcc i64%t5389(i64 %t5385, i64 2, i64 %a3, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  call void @rt_check_callable(i64 %a0)
  %t5391 = and i64 %a0, -8
  %t5392 = inttoptr i64 %t5391 to ptr
  %t5393 = load i64, ptr %t5392
  %t5394 = inttoptr i64 %t5393 to ptr
  %t5395 = call i64 @rt_list_length(i64 %t5390)
  %t5396 = add i64 0, %t5395
  %t5397 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t5390, i64 8)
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
  %t5417 = musttail call fastcc i64 %t5394(i64 %a0, i64 %t5396, i64 %t5401, i64 %t5402, i64 %t5403, i64 %t5404, i64 %t5405, i64 %t5406, i64 %t5407, i64 %t5408, ptr %t5400)
  ret i64 %t5417
}

define fastcc i64 @"scheme.base:code:str-map-piece"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5421 = icmp eq i64 %argc, 1
  br i1 %t5421, label %argok1265, label %arityerr1264
arityerr1264:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.384)
  unreachable
argok1265:
  %t5422 = call i64 @rt_char_p(i64 %a0)
  %t5423 = icmp ne i64 %t5422, 1
  br i1 %t5423, label %then1266, label %else1267
then1266:
  %t5424 = load i64, ptr @"scheme.base:string"
  call void @rt_check_callable(i64 %t5424)
  %t5425 = and i64 %t5424, -8
  %t5426 = inttoptr i64 %t5425 to ptr
  %t5427 = load i64, ptr %t5426
  %t5428 = inttoptr i64 %t5427 to ptr
  %t5429 = musttail call fastcc i64 %t5428(i64 %t5424, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5429
else1267:
  %t5430 = call i64 @rt_string_p(i64 %a0)
  %t5431 = icmp ne i64 %t5430, 1
  br i1 %t5431, label %then1268, label %else1269
then1268:
  ret i64 %a0
else1269:
  %t5432 = ptrtoint ptr @.str.obj.386 to i64
  %t5433 = or i64 %t5432, 7
  %t5434 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t5434)
  %t5435 = and i64 %t5434, -8
  %t5436 = inttoptr i64 %t5435 to ptr
  %t5437 = load i64, ptr %t5436
  %t5438 = inttoptr i64 %t5437 to ptr
  %t5439 = musttail call fastcc i64 %t5438(i64 %t5434, i64 2, i64 %t5433, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5439
}

define fastcc i64 @"scheme.base:code:str-map-rest"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5443 = icmp eq i64 %argc, 7
  br i1 %t5443, label %argok1271, label %arityerr1270
arityerr1270:
  call void @rt_arity_error(i64 7, i64 %argc, ptr @.proc.388)
  unreachable
argok1271:
  %t5444 = or i64 %a5, %a4
  %t5445 = and i64 %t5444, 7
  %t5446 = icmp eq i64 %t5445, 0
  br i1 %t5446, label %fixfast1272, label %fixslow1273
fixfast1272:
  %t5447 = icmp eq i64 %a5, %a4
  %t5448 = select i1 %t5447, i64 257, i64 1
  br label %fixmerge1274
fixslow1273:
  %t5449 = call i64 @rt_num_eq(i64 %a5, i64 %a4)
  br label %fixmerge1274
fixmerge1274:
  %t5450 = phi i64 [ %t5448, %fixfast1272 ], [ %t5449, %fixslow1273 ]
  %t5451 = icmp ne i64 %t5450, 1
  br i1 %t5451, label %then1275, label %else1276
then1275:
  %t5452 = load i64, ptr @"scheme.base:str-concat-reverse"
  call void @rt_check_callable(i64 %t5452)
  %t5453 = and i64 %t5452, -8
  %t5454 = inttoptr i64 %t5453 to ptr
  %t5455 = load i64, ptr %t5454
  %t5456 = inttoptr i64 %t5455 to ptr
  %t5457 = musttail call fastcc i64 %t5456(i64 %t5452, i64 1, i64 %a6, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5457
else1276:
  %t5458 = or i64 %a5, 8
  %t5459 = and i64 %t5458, 7
  %t5460 = icmp eq i64 %t5459, 0
  br i1 %t5460, label %fixfast1277, label %fixslow1278
fixfast1277:
  %t5461 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a5, i64 8)
  %t5462 = extractvalue {i64, i1} %t5461, 0
  %t5463 = extractvalue {i64, i1} %t5461, 1
  br i1 %t5463, label %fixslow1278, label %fixmerge1279
fixslow1278:
  %t5464 = call i64 @rt_add(i64 %a5, i64 8)
  br label %fixmerge1279
fixmerge1279:
  %t5465 = phi i64 [ %t5462, %fixfast1277 ], [ %t5464, %fixslow1278 ]
  %t5466 = load i64, ptr @"scheme.base:str-map-call"
  call void @rt_check_callable(i64 %t5466)
  %t5467 = and i64 %t5466, -8
  %t5468 = inttoptr i64 %t5467 to ptr
  %t5469 = load i64, ptr %t5468
  %t5470 = inttoptr i64 %t5469 to ptr
  %t5471 = call fastcc i64%t5470(i64 %t5466, i64 5, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a5, i64 0, i64 0, i64 0, ptr null)
  %t5472 = load i64, ptr @"scheme.base:str-map-piece"
  call void @rt_check_callable(i64 %t5472)
  %t5473 = and i64 %t5472, -8
  %t5474 = inttoptr i64 %t5473 to ptr
  %t5475 = load i64, ptr %t5474
  %t5476 = inttoptr i64 %t5475 to ptr
  %t5477 = call fastcc i64%t5476(i64 %t5472, i64 1, i64 %t5471, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5478 = call i64 @rt_cons(i64 %t5477, i64 %a6)
  %t5479 = load i64, ptr @"scheme.base:str-map-rest"
  call void @rt_check_callable(i64 %t5479)
  %t5480 = and i64 %t5479, -8
  %t5481 = inttoptr i64 %t5480 to ptr
  %t5482 = load i64, ptr %t5481
  %t5483 = inttoptr i64 %t5482 to ptr
  %t5484 = musttail call fastcc i64 %t5483(i64 %t5479, i64 7, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %t5465, i64 %t5478, i64 0, ptr null)
  ret i64 %t5484
}

define fastcc i64 @"scheme.base:code_1045"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5488 = icmp eq i64 %argc, 1
  br i1 %t5488, label %argok1281, label %arityerr1280
arityerr1280:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.390)
  unreachable
argok1281:
  %t5489 = and i64 %self, -8
  %t5490 = inttoptr i64 %t5489 to ptr
  %t5491 = getelementptr i64, ptr %t5490, i64 1
  %t5492 = load i64, ptr %t5491
  %t5493 = or i64 %a0, %t5492
  %t5494 = and i64 %t5493, 7
  %t5495 = icmp eq i64 %t5494, 0
  br i1 %t5495, label %fixfast1282, label %fixslow1283
fixfast1282:
  %t5496 = icmp eq i64 %a0, %t5492
  %t5497 = select i1 %t5496, i64 257, i64 1
  br label %fixmerge1284
fixslow1283:
  %t5498 = call i64 @rt_num_eq(i64 %a0, i64 %t5492)
  br label %fixmerge1284
fixmerge1284:
  %t5499 = phi i64 [ %t5497, %fixfast1282 ], [ %t5498, %fixslow1283 ]
  %t5500 = icmp ne i64 %t5499, 1
  br i1 %t5500, label %then1285, label %else1286
then1285:
  %t5501 = and i64 %self, -8
  %t5502 = inttoptr i64 %t5501 to ptr
  %t5503 = getelementptr i64, ptr %t5502, i64 3
  %t5504 = load i64, ptr %t5503
  %t5505 = call i64 @rt_cdr(i64 %t5504)
  %t5506 = and i64 %self, -8
  %t5507 = inttoptr i64 %t5506 to ptr
  %t5508 = getelementptr i64, ptr %t5507, i64 4
  %t5509 = load i64, ptr %t5508
  %t5510 = and i64 %self, -8
  %t5511 = inttoptr i64 %t5510 to ptr
  %t5512 = getelementptr i64, ptr %t5511, i64 2
  %t5513 = load i64, ptr %t5512
  %t5514 = musttail call fastcc i64 @"scheme.base:code_1043"(i64 %t5513, i64 2, i64 %t5505, i64 %t5509, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5514
else1286:
  %t5515 = and i64 %self, -8
  %t5516 = inttoptr i64 %t5515 to ptr
  %t5517 = getelementptr i64, ptr %t5516, i64 5
  %t5518 = load i64, ptr %t5517
  %t5519 = and i64 %self, -8
  %t5520 = inttoptr i64 %t5519 to ptr
  %t5521 = getelementptr i64, ptr %t5520, i64 4
  %t5522 = load i64, ptr %t5521
  %t5523 = or i64 %t5522, %a0
  %t5524 = and i64 %t5523, 7
  %t5525 = icmp eq i64 %t5524, 0
  br i1 %t5525, label %fixfast1287, label %fixslow1288
fixfast1287:
  %t5526 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5522, i64 %a0)
  %t5527 = extractvalue {i64, i1} %t5526, 0
  %t5528 = extractvalue {i64, i1} %t5526, 1
  br i1 %t5528, label %fixslow1288, label %fixmerge1289
fixslow1288:
  %t5529 = call i64 @rt_add(i64 %t5522, i64 %a0)
  br label %fixmerge1289
fixmerge1289:
  %t5530 = phi i64 [ %t5527, %fixfast1287 ], [ %t5529, %fixslow1288 ]
  %t5531 = and i64 %self, -8
  %t5532 = inttoptr i64 %t5531 to ptr
  %t5533 = getelementptr i64, ptr %t5532, i64 6
  %t5534 = load i64, ptr %t5533
  %t5535 = call i64 @rt_string_ref(i64 %t5534, i64 %a0)
  %t5536 = call i64 @rt_string_set(i64 %t5518, i64 %t5530, i64 %t5535)
  %t5537 = or i64 %a0, 8
  %t5538 = and i64 %t5537, 7
  %t5539 = icmp eq i64 %t5538, 0
  br i1 %t5539, label %fixfast1290, label %fixslow1291
fixfast1290:
  %t5540 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5541 = extractvalue {i64, i1} %t5540, 0
  %t5542 = extractvalue {i64, i1} %t5540, 1
  br i1 %t5542, label %fixslow1291, label %fixmerge1292
fixslow1291:
  %t5543 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1292
fixmerge1292:
  %t5544 = phi i64 [ %t5541, %fixfast1290 ], [ %t5543, %fixslow1291 ]
  %t5545 = musttail call fastcc i64 @"scheme.base:code_1045"(i64 %self, i64 1, i64 %t5544, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5545
}

define fastcc i64 @"scheme.base:code_1043"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5546 = icmp eq i64 %argc, 2
  br i1 %t5546, label %argok1294, label %arityerr1293
arityerr1293:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.392)
  unreachable
argok1294:
  %t5547 = call i64 @rt_null_p(i64 %a0)
  %t5548 = icmp ne i64 %t5547, 1
  br i1 %t5548, label %then1295, label %else1296
then1295:
  %t5549 = and i64 %self, -8
  %t5550 = inttoptr i64 %t5549 to ptr
  %t5551 = getelementptr i64, ptr %t5550, i64 1
  %t5552 = load i64, ptr %t5551
  ret i64 %t5552
else1296:
  %t5553 = call i64 @rt_car(i64 %a0)
  %t5554 = call i64 @rt_string_length(i64 %t5553)
  %t5555 = or i64 %a1, %t5554
  %t5556 = and i64 %t5555, 7
  %t5557 = icmp eq i64 %t5556, 0
  br i1 %t5557, label %fixfast1297, label %fixslow1298
fixfast1297:
  %t5558 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a1, i64 %t5554)
  %t5559 = extractvalue {i64, i1} %t5558, 0
  %t5560 = extractvalue {i64, i1} %t5558, 1
  br i1 %t5560, label %fixslow1298, label %fixmerge1299
fixslow1298:
  %t5561 = call i64 @rt_sub(i64 %a1, i64 %t5554)
  br label %fixmerge1299
fixmerge1299:
  %t5562 = phi i64 [ %t5559, %fixfast1297 ], [ %t5561, %fixslow1298 ]
  %t5563 = call ptr @rt_alloc_words(i64 8)
  %t5564 = ptrtoint ptr %t5563 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1045" to i64), ptr %t5563
  %t5565 = or i64 %t5564, 4
  %t5566 = getelementptr i64, ptr %t5563, i64 1
  store i64 %t5554, ptr %t5566
  %t5567 = and i64 %self, -8
  %t5568 = inttoptr i64 %t5567 to ptr
  %t5569 = getelementptr i64, ptr %t5568, i64 2
  %t5570 = load i64, ptr %t5569
  %t5571 = getelementptr i64, ptr %t5563, i64 2
  store i64 %t5570, ptr %t5571
  %t5572 = getelementptr i64, ptr %t5563, i64 3
  store i64 %a0, ptr %t5572
  %t5573 = getelementptr i64, ptr %t5563, i64 4
  store i64 %t5562, ptr %t5573
  %t5574 = and i64 %self, -8
  %t5575 = inttoptr i64 %t5574 to ptr
  %t5576 = getelementptr i64, ptr %t5575, i64 1
  %t5577 = load i64, ptr %t5576
  %t5578 = getelementptr i64, ptr %t5563, i64 5
  store i64 %t5577, ptr %t5578
  %t5579 = getelementptr i64, ptr %t5563, i64 6
  store i64 %t5553, ptr %t5579
  %t5580 = getelementptr i64, ptr %t5563, i64 7
  store i64 %t5565, ptr %t5580
  %t5581 = musttail call fastcc i64 @"scheme.base:code_1045"(i64 %t5565, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5581
}

define fastcc i64 @"scheme.base:code:str-concat-reverse"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5582 = icmp eq i64 %argc, 1
  br i1 %t5582, label %argok1301, label %arityerr1300
arityerr1300:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.394)
  unreachable
argok1301:
  %t5583 = load i64, ptr @"scheme.base:str-total-length"
  call void @rt_check_callable(i64 %t5583)
  %t5584 = and i64 %t5583, -8
  %t5585 = inttoptr i64 %t5584 to ptr
  %t5586 = load i64, ptr %t5585
  %t5587 = inttoptr i64 %t5586 to ptr
  %t5588 = call fastcc i64%t5587(i64 %t5583, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5589 = call i64 @rt_make_string_fill(i64 %t5588, i64 8201)
  %t5590 = call ptr @rt_alloc_words(i64 3)
  %t5591 = ptrtoint ptr %t5590 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1043" to i64), ptr %t5590
  %t5592 = or i64 %t5591, 4
  %t5593 = getelementptr i64, ptr %t5590, i64 1
  store i64 %t5589, ptr %t5593
  %t5594 = getelementptr i64, ptr %t5590, i64 2
  store i64 %t5592, ptr %t5594
  %t5595 = call i64 @rt_string_length(i64 %t5589)
  %t5596 = musttail call fastcc i64 @"scheme.base:code_1043"(i64 %t5592, i64 2, i64 %a0, i64 %t5595, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5596
}

define fastcc i64 @"scheme.base:code:str-total-length"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5600 = icmp eq i64 %argc, 2
  br i1 %t5600, label %argok1303, label %arityerr1302
arityerr1302:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.396)
  unreachable
argok1303:
  %t5601 = call i64 @rt_null_p(i64 %a0)
  %t5602 = icmp ne i64 %t5601, 1
  br i1 %t5602, label %then1304, label %else1305
then1304:
  ret i64 %a1
else1305:
  %t5603 = call i64 @rt_cdr(i64 %a0)
  %t5604 = call i64 @rt_car(i64 %a0)
  %t5605 = call i64 @rt_string_length(i64 %t5604)
  %t5606 = or i64 %a1, %t5605
  %t5607 = and i64 %t5606, 7
  %t5608 = icmp eq i64 %t5607, 0
  br i1 %t5608, label %fixfast1306, label %fixslow1307
fixfast1306:
  %t5609 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t5605)
  %t5610 = extractvalue {i64, i1} %t5609, 0
  %t5611 = extractvalue {i64, i1} %t5609, 1
  br i1 %t5611, label %fixslow1307, label %fixmerge1308
fixslow1307:
  %t5612 = call i64 @rt_add(i64 %a1, i64 %t5605)
  br label %fixmerge1308
fixmerge1308:
  %t5613 = phi i64 [ %t5610, %fixfast1306 ], [ %t5612, %fixslow1307 ]
  %t5614 = load i64, ptr @"scheme.base:str-total-length"
  call void @rt_check_callable(i64 %t5614)
  %t5615 = and i64 %t5614, -8
  %t5616 = inttoptr i64 %t5615 to ptr
  %t5617 = load i64, ptr %t5616
  %t5618 = inttoptr i64 %t5617 to ptr
  %t5619 = musttail call fastcc i64 %t5618(i64 %t5614, i64 2, i64 %t5603, i64 %t5613, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5619
}

define fastcc i64 @"scheme.base:code_1065"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5623 = icmp eq i64 %argc, 1
  br i1 %t5623, label %argok1310, label %arityerr1309
arityerr1309:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.398)
  unreachable
argok1310:
  %t5624 = and i64 %self, -8
  %t5625 = inttoptr i64 %t5624 to ptr
  %t5626 = getelementptr i64, ptr %t5625, i64 1
  %t5627 = load i64, ptr %t5626
  %t5628 = or i64 %a0, %t5627
  %t5629 = and i64 %t5628, 7
  %t5630 = icmp eq i64 %t5629, 0
  br i1 %t5630, label %fixfast1311, label %fixslow1312
fixfast1311:
  %t5631 = icmp eq i64 %a0, %t5627
  %t5632 = select i1 %t5631, i64 257, i64 1
  br label %fixmerge1313
fixslow1312:
  %t5633 = call i64 @rt_num_eq(i64 %a0, i64 %t5627)
  br label %fixmerge1313
fixmerge1313:
  %t5634 = phi i64 [ %t5632, %fixfast1311 ], [ %t5633, %fixslow1312 ]
  %t5635 = icmp ne i64 %t5634, 1
  br i1 %t5635, label %then1314, label %else1315
then1314:
  %t5636 = load i64, ptr @"emit.internal:void"
  %t5637 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5636, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5637
else1315:
  %t5638 = and i64 %self, -8
  %t5639 = inttoptr i64 %t5638 to ptr
  %t5640 = getelementptr i64, ptr %t5639, i64 3
  %t5641 = load i64, ptr %t5640
  %t5642 = call i64 @rt_string_ref(i64 %t5641, i64 %a0)
  %t5643 = and i64 %self, -8
  %t5644 = inttoptr i64 %t5643 to ptr
  %t5645 = getelementptr i64, ptr %t5644, i64 2
  %t5646 = load i64, ptr %t5645
  call void @rt_check_callable(i64 %t5646)
  %t5647 = and i64 %t5646, -8
  %t5648 = inttoptr i64 %t5647 to ptr
  %t5649 = load i64, ptr %t5648
  %t5650 = inttoptr i64 %t5649 to ptr
  %t5651 = call fastcc i64%t5650(i64 %t5646, i64 1, i64 %t5642, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5652 = or i64 %a0, 8
  %t5653 = and i64 %t5652, 7
  %t5654 = icmp eq i64 %t5653, 0
  br i1 %t5654, label %fixfast1316, label %fixslow1317
fixfast1316:
  %t5655 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5656 = extractvalue {i64, i1} %t5655, 0
  %t5657 = extractvalue {i64, i1} %t5655, 1
  br i1 %t5657, label %fixslow1317, label %fixmerge1318
fixslow1317:
  %t5658 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1318
fixmerge1318:
  %t5659 = phi i64 [ %t5656, %fixfast1316 ], [ %t5658, %fixslow1317 ]
  %t5660 = musttail call fastcc i64 @"scheme.base:code_1065"(i64 %self, i64 1, i64 %t5659, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5660
}

define fastcc i64 @"scheme.base:code_1067"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5661 = icmp eq i64 %argc, 1
  br i1 %t5661, label %argok1320, label %arityerr1319
arityerr1319:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.400)
  unreachable
argok1320:
  %t5662 = and i64 %self, -8
  %t5663 = inttoptr i64 %t5662 to ptr
  %t5664 = getelementptr i64, ptr %t5663, i64 1
  %t5665 = load i64, ptr %t5664
  %t5666 = or i64 %a0, %t5665
  %t5667 = and i64 %t5666, 7
  %t5668 = icmp eq i64 %t5667, 0
  br i1 %t5668, label %fixfast1321, label %fixslow1322
fixfast1321:
  %t5669 = icmp eq i64 %a0, %t5665
  %t5670 = select i1 %t5669, i64 257, i64 1
  br label %fixmerge1323
fixslow1322:
  %t5671 = call i64 @rt_num_eq(i64 %a0, i64 %t5665)
  br label %fixmerge1323
fixmerge1323:
  %t5672 = phi i64 [ %t5670, %fixfast1321 ], [ %t5671, %fixslow1322 ]
  %t5673 = icmp ne i64 %t5672, 1
  br i1 %t5673, label %then1324, label %else1325
then1324:
  %t5674 = load i64, ptr @"emit.internal:void"
  %t5675 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5674, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5675
else1325:
  %t5676 = and i64 %self, -8
  %t5677 = inttoptr i64 %t5676 to ptr
  %t5678 = getelementptr i64, ptr %t5677, i64 3
  %t5679 = load i64, ptr %t5678
  %t5680 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5680)
  %t5681 = and i64 %t5680, -8
  %t5682 = inttoptr i64 %t5681 to ptr
  %t5683 = load i64, ptr %t5682
  %t5684 = inttoptr i64 %t5683 to ptr
  %t5685 = call fastcc i64%t5684(i64 %t5680, i64 2, i64 %t5679, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5686 = and i64 %self, -8
  %t5687 = inttoptr i64 %t5686 to ptr
  %t5688 = getelementptr i64, ptr %t5687, i64 2
  %t5689 = load i64, ptr %t5688
  call void @rt_check_callable(i64 %t5689)
  %t5690 = and i64 %t5689, -8
  %t5691 = inttoptr i64 %t5690 to ptr
  %t5692 = load i64, ptr %t5691
  %t5693 = inttoptr i64 %t5692 to ptr
  %t5694 = call i64 @rt_list_length(i64 %t5685)
  %t5695 = add i64 0, %t5694
  %t5696 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t5685, i64 8)
  %t5708 = getelementptr i64, ptr %t5696, i64 0
  %t5700 = load i64, ptr %t5708
  %t5709 = getelementptr i64, ptr %t5696, i64 1
  %t5701 = load i64, ptr %t5709
  %t5710 = getelementptr i64, ptr %t5696, i64 2
  %t5702 = load i64, ptr %t5710
  %t5711 = getelementptr i64, ptr %t5696, i64 3
  %t5703 = load i64, ptr %t5711
  %t5712 = getelementptr i64, ptr %t5696, i64 4
  %t5704 = load i64, ptr %t5712
  %t5713 = getelementptr i64, ptr %t5696, i64 5
  %t5705 = load i64, ptr %t5713
  %t5714 = getelementptr i64, ptr %t5696, i64 6
  %t5706 = load i64, ptr %t5714
  %t5715 = getelementptr i64, ptr %t5696, i64 7
  %t5707 = load i64, ptr %t5715
  %t5697 = icmp sgt i64 %t5695, 8
  %t5698 = getelementptr i64, ptr %t5696, i64 8
  %t5699 = select i1 %t5697, ptr %t5698, ptr null
  %t5716 = call fastcc i64%t5693(i64 %t5689, i64 %t5695, i64 %t5700, i64 %t5701, i64 %t5702, i64 %t5703, i64 %t5704, i64 %t5705, i64 %t5706, i64 %t5707, ptr %t5699)
  %t5717 = or i64 %a0, 8
  %t5718 = and i64 %t5717, 7
  %t5719 = icmp eq i64 %t5718, 0
  br i1 %t5719, label %fixfast1326, label %fixslow1327
fixfast1326:
  %t5720 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5721 = extractvalue {i64, i1} %t5720, 0
  %t5722 = extractvalue {i64, i1} %t5720, 1
  br i1 %t5722, label %fixslow1327, label %fixmerge1328
fixslow1327:
  %t5723 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1328
fixmerge1328:
  %t5724 = phi i64 [ %t5721, %fixfast1326 ], [ %t5723, %fixslow1327 ]
  %t5725 = musttail call fastcc i64 @"scheme.base:code_1067"(i64 %self, i64 1, i64 %t5724, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5725
}

define fastcc i64 @"scheme.base:code:string-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t5726 = icmp sge i64 %argc, 2
  br i1 %t5726, label %argok1330, label %arityerr1329
arityerr1329:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.402)
  unreachable
argok1330:
  %t5727 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t5727
  %t5728 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t5728
  %t5729 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t5729
  %t5730 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t5730
  %t5731 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t5731
  %t5732 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t5732
  %t5733 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t5733
  %t5734 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t5734
  %t5735 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t5736 = call i64 @rt_null_p(i64 %t5735)
  %t5737 = icmp ne i64 %t5736, 1
  br i1 %t5737, label %then1331, label %else1332
then1331:
  %t5738 = call i64 @rt_string_length(i64 %a1)
  %t5739 = call ptr @rt_alloc_words(i64 5)
  %t5740 = ptrtoint ptr %t5739 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1065" to i64), ptr %t5739
  %t5741 = or i64 %t5740, 4
  %t5742 = getelementptr i64, ptr %t5739, i64 1
  store i64 %t5738, ptr %t5742
  %t5743 = getelementptr i64, ptr %t5739, i64 2
  store i64 %a0, ptr %t5743
  %t5744 = getelementptr i64, ptr %t5739, i64 3
  store i64 %a1, ptr %t5744
  %t5745 = getelementptr i64, ptr %t5739, i64 4
  store i64 %t5741, ptr %t5745
  %t5746 = musttail call fastcc i64 @"scheme.base:code_1065"(i64 %t5741, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5746
else1332:
  %t5747 = call i64 @rt_cons(i64 %a1, i64 %t5735)
  %t5748 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5748)
  %t5749 = and i64 %t5748, -8
  %t5750 = inttoptr i64 %t5749 to ptr
  %t5751 = load i64, ptr %t5750
  %t5752 = inttoptr i64 %t5751 to ptr
  %t5753 = call fastcc i64%t5752(i64 %t5748, i64 1, i64 %t5747, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5754 = call ptr @rt_alloc_words(i64 5)
  %t5755 = ptrtoint ptr %t5754 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1067" to i64), ptr %t5754
  %t5756 = or i64 %t5755, 4
  %t5757 = getelementptr i64, ptr %t5754, i64 1
  store i64 %t5753, ptr %t5757
  %t5758 = getelementptr i64, ptr %t5754, i64 2
  store i64 %a0, ptr %t5758
  %t5759 = getelementptr i64, ptr %t5754, i64 3
  store i64 %t5747, ptr %t5759
  %t5760 = getelementptr i64, ptr %t5754, i64 4
  store i64 %t5756, ptr %t5760
  %t5761 = musttail call fastcc i64 @"scheme.base:code_1067"(i64 %t5756, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5761
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5762 = call i64 @rt_null_p(i64 2)
  %t5763 = icmp ne i64 %t5762, 1
  br i1 %t5763, label %then1333, label %else1334
then1333:
  %t5764 = call i64 @rt_string_length(i64 %a1)
  %t5765 = call ptr @rt_alloc_words(i64 5)
  %t5766 = ptrtoint ptr %t5765 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1065" to i64), ptr %t5765
  %t5767 = or i64 %t5766, 4
  %t5768 = getelementptr i64, ptr %t5765, i64 1
  store i64 %t5764, ptr %t5768
  %t5769 = getelementptr i64, ptr %t5765, i64 2
  store i64 %a0, ptr %t5769
  %t5770 = getelementptr i64, ptr %t5765, i64 3
  store i64 %a1, ptr %t5770
  %t5771 = getelementptr i64, ptr %t5765, i64 4
  store i64 %t5767, ptr %t5771
  %t5772 = musttail call fastcc i64 @"scheme.base:code_1065"(i64 %t5767, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5772
else1334:
  %t5773 = call i64 @rt_cons(i64 %a1, i64 2)
  %t5774 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5774)
  %t5775 = and i64 %t5774, -8
  %t5776 = inttoptr i64 %t5775 to ptr
  %t5777 = load i64, ptr %t5776
  %t5778 = inttoptr i64 %t5777 to ptr
  %t5779 = call fastcc i64%t5778(i64 %t5774, i64 1, i64 %t5773, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5780 = call ptr @rt_alloc_words(i64 5)
  %t5781 = ptrtoint ptr %t5780 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1067" to i64), ptr %t5780
  %t5782 = or i64 %t5781, 4
  %t5783 = getelementptr i64, ptr %t5780, i64 1
  store i64 %t5779, ptr %t5783
  %t5784 = getelementptr i64, ptr %t5780, i64 2
  store i64 %a0, ptr %t5784
  %t5785 = getelementptr i64, ptr %t5780, i64 3
  store i64 %t5773, ptr %t5785
  %t5786 = getelementptr i64, ptr %t5780, i64 4
  store i64 %t5782, ptr %t5786
  %t5787 = musttail call fastcc i64 @"scheme.base:code_1067"(i64 %t5782, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5787
}

define fastcc i64 @"scheme.base:code:str-min-len"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5791 = icmp eq i64 %argc, 1
  br i1 %t5791, label %argok1336, label %arityerr1335
arityerr1335:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.404)
  unreachable
argok1336:
  %t5792 = call i64 @rt_cdr(i64 %a0)
  %t5793 = call i64 @rt_null_p(i64 %t5792)
  %t5794 = icmp ne i64 %t5793, 1
  br i1 %t5794, label %then1337, label %else1338
then1337:
  %t5795 = call i64 @rt_car(i64 %a0)
  %t5796 = call i64 @rt_string_length(i64 %t5795)
  ret i64 %t5796
else1338:
  %t5797 = call i64 @rt_car(i64 %a0)
  %t5798 = call i64 @rt_string_length(i64 %t5797)
  %t5799 = call i64 @rt_cdr(i64 %a0)
  %t5800 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5800)
  %t5801 = and i64 %t5800, -8
  %t5802 = inttoptr i64 %t5801 to ptr
  %t5803 = load i64, ptr %t5802
  %t5804 = inttoptr i64 %t5803 to ptr
  %t5805 = call fastcc i64%t5804(i64 %t5800, i64 1, i64 %t5799, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5806 = or i64 %t5798, %t5805
  %t5807 = and i64 %t5806, 7
  %t5808 = icmp eq i64 %t5807, 0
  br i1 %t5808, label %fixfast1339, label %fixslow1340
fixfast1339:
  %t5809 = icmp slt i64 %t5798, %t5805
  %t5810 = select i1 %t5809, i64 257, i64 1
  br label %fixmerge1341
fixslow1340:
  %t5811 = call i64 @rt_lt(i64 %t5798, i64 %t5805)
  br label %fixmerge1341
fixmerge1341:
  %t5812 = phi i64 [ %t5810, %fixfast1339 ], [ %t5811, %fixslow1340 ]
  %t5813 = icmp ne i64 %t5812, 1
  br i1 %t5813, label %then1342, label %else1343
then1342:
  ret i64 %t5798
else1343:
  ret i64 %t5805
}

define fastcc i64 @"scheme.base:code:str-nth"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5817 = icmp eq i64 %argc, 2
  br i1 %t5817, label %argok1345, label %arityerr1344
arityerr1344:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.406)
  unreachable
argok1345:
  %t5818 = call i64 @rt_null_p(i64 %a0)
  %t5819 = icmp ne i64 %t5818, 1
  br i1 %t5819, label %then1346, label %else1347
then1346:
  ret i64 2
else1347:
  %t5820 = call i64 @rt_car(i64 %a0)
  %t5821 = call i64 @rt_string_ref(i64 %t5820, i64 %a1)
  %t5822 = call i64 @rt_cdr(i64 %a0)
  %t5823 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5823)
  %t5824 = and i64 %t5823, -8
  %t5825 = inttoptr i64 %t5824 to ptr
  %t5826 = load i64, ptr %t5825
  %t5827 = inttoptr i64 %t5826 to ptr
  %t5828 = call fastcc i64%t5827(i64 %t5823, i64 2, i64 %t5822, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5829 = call i64 @rt_cons(i64 %t5821, i64 %t5828)
  ret i64 %t5829
}

define fastcc i64 @"scheme.base:code_1089"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5833 = icmp eq i64 %argc, 1
  br i1 %t5833, label %argok1349, label %arityerr1348
arityerr1348:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.408)
  unreachable
argok1349:
  %t5834 = and i64 %self, -8
  %t5835 = inttoptr i64 %t5834 to ptr
  %t5836 = getelementptr i64, ptr %t5835, i64 1
  %t5837 = load i64, ptr %t5836
  %t5838 = or i64 %a0, %t5837
  %t5839 = and i64 %t5838, 7
  %t5840 = icmp eq i64 %t5839, 0
  br i1 %t5840, label %fixfast1350, label %fixslow1351
fixfast1350:
  %t5841 = icmp eq i64 %a0, %t5837
  %t5842 = select i1 %t5841, i64 257, i64 1
  br label %fixmerge1352
fixslow1351:
  %t5843 = call i64 @rt_num_eq(i64 %a0, i64 %t5837)
  br label %fixmerge1352
fixmerge1352:
  %t5844 = phi i64 [ %t5842, %fixfast1350 ], [ %t5843, %fixslow1351 ]
  %t5845 = icmp ne i64 %t5844, 1
  br i1 %t5845, label %then1353, label %else1354
then1353:
  %t5846 = load i64, ptr @"emit.internal:void"
  %t5847 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5846, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5847
else1354:
  %t5848 = and i64 %self, -8
  %t5849 = inttoptr i64 %t5848 to ptr
  %t5850 = getelementptr i64, ptr %t5849, i64 2
  %t5851 = load i64, ptr %t5850
  %t5852 = and i64 %self, -8
  %t5853 = inttoptr i64 %t5852 to ptr
  %t5854 = getelementptr i64, ptr %t5853, i64 3
  %t5855 = load i64, ptr %t5854
  %t5856 = call i64 @rt_string_set(i64 %t5851, i64 %a0, i64 %t5855)
  %t5857 = or i64 %a0, 8
  %t5858 = and i64 %t5857, 7
  %t5859 = icmp eq i64 %t5858, 0
  br i1 %t5859, label %fixfast1355, label %fixslow1356
fixfast1355:
  %t5860 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5861 = extractvalue {i64, i1} %t5860, 0
  %t5862 = extractvalue {i64, i1} %t5860, 1
  br i1 %t5862, label %fixslow1356, label %fixmerge1357
fixslow1356:
  %t5863 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1357
fixmerge1357:
  %t5864 = phi i64 [ %t5861, %fixfast1355 ], [ %t5863, %fixslow1356 ]
  %t5865 = musttail call fastcc i64 @"scheme.base:code_1089"(i64 %self, i64 1, i64 %t5864, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5865
}

define fastcc i64 @"scheme.base:code:string-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t5866 = icmp sge i64 %argc, 2
  br i1 %t5866, label %argok1359, label %arityerr1358
arityerr1358:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.410)
  unreachable
argok1359:
  %t5867 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t5867
  %t5868 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t5868
  %t5869 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t5869
  %t5870 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t5870
  %t5871 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t5871
  %t5872 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t5872
  %t5873 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t5873
  %t5874 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t5874
  %t5875 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t5876 = call i64 @rt_string_length(i64 %a0)
  %t5877 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5877)
  %t5878 = and i64 %t5877, -8
  %t5879 = inttoptr i64 %t5878 to ptr
  %t5880 = load i64, ptr %t5879
  %t5881 = inttoptr i64 %t5880 to ptr
  %t5882 = call fastcc i64%t5881(i64 %t5877, i64 1, i64 %t5875, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5883 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5883)
  %t5884 = and i64 %t5883, -8
  %t5885 = inttoptr i64 %t5884 to ptr
  %t5886 = load i64, ptr %t5885
  %t5887 = inttoptr i64 %t5886 to ptr
  %t5888 = call fastcc i64%t5887(i64 %t5883, i64 2, i64 %t5875, i64 %t5876, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5889 = load i64, ptr @.sym.slot.412
  %t5890 = icmp eq i64 %t5889, 0
  br i1 %t5890, label %intern1360, label %interned1361
intern1360:
  %t5891 = call i64 @rt_intern(ptr @.str.sym.411)
  store i64 %t5891, ptr @.sym.slot.412
  br label %interned1361
interned1361:
  %t5892 = phi i64 [ %t5889, %argok1359 ], [ %t5891, %intern1360 ]
  %t5893 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5893)
  %t5894 = and i64 %t5893, -8
  %t5895 = inttoptr i64 %t5894 to ptr
  %t5896 = load i64, ptr %t5895
  %t5897 = inttoptr i64 %t5896 to ptr
  %t5898 = call fastcc i64%t5897(i64 %t5893, i64 4, i64 %t5892, i64 %t5882, i64 %t5888, i64 %t5876, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5899 = ptrtoint ptr @.str.obj.414 to i64
  %t5900 = or i64 %t5899, 7
  %t5901 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t5901)
  %t5902 = and i64 %t5901, -8
  %t5903 = inttoptr i64 %t5902 to ptr
  %t5904 = load i64, ptr %t5903
  %t5905 = inttoptr i64 %t5904 to ptr
  %t5906 = call fastcc i64%t5905(i64 %t5901, i64 4, i64 %t5900, i64 %a0, i64 %t5882, i64 %t5888, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5907 = call ptr @rt_alloc_words(i64 5)
  %t5908 = ptrtoint ptr %t5907 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1089" to i64), ptr %t5907
  %t5909 = or i64 %t5908, 4
  %t5910 = getelementptr i64, ptr %t5907, i64 1
  store i64 %t5888, ptr %t5910
  %t5911 = getelementptr i64, ptr %t5907, i64 2
  store i64 %a0, ptr %t5911
  %t5912 = getelementptr i64, ptr %t5907, i64 3
  store i64 %a1, ptr %t5912
  %t5913 = getelementptr i64, ptr %t5907, i64 4
  store i64 %t5909, ptr %t5913
  %t5914 = musttail call fastcc i64 @"scheme.base:code_1089"(i64 %t5909, i64 1, i64 %t5882, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5914
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5915 = call i64 @rt_string_length(i64 %a0)
  %t5916 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5916)
  %t5917 = and i64 %t5916, -8
  %t5918 = inttoptr i64 %t5917 to ptr
  %t5919 = load i64, ptr %t5918
  %t5920 = inttoptr i64 %t5919 to ptr
  %t5921 = call fastcc i64%t5920(i64 %t5916, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5922 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5922)
  %t5923 = and i64 %t5922, -8
  %t5924 = inttoptr i64 %t5923 to ptr
  %t5925 = load i64, ptr %t5924
  %t5926 = inttoptr i64 %t5925 to ptr
  %t5927 = call fastcc i64%t5926(i64 %t5922, i64 2, i64 2, i64 %t5915, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5928 = load i64, ptr @.sym.slot.412
  %t5929 = icmp eq i64 %t5928, 0
  br i1 %t5929, label %intern1362, label %interned1363
intern1362:
  %t5930 = call i64 @rt_intern(ptr @.str.sym.411)
  store i64 %t5930, ptr @.sym.slot.412
  br label %interned1363
interned1363:
  %t5931 = phi i64 [ %t5928, %entry ], [ %t5930, %intern1362 ]
  %t5932 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5932)
  %t5933 = and i64 %t5932, -8
  %t5934 = inttoptr i64 %t5933 to ptr
  %t5935 = load i64, ptr %t5934
  %t5936 = inttoptr i64 %t5935 to ptr
  %t5937 = call fastcc i64%t5936(i64 %t5932, i64 4, i64 %t5931, i64 %t5921, i64 %t5927, i64 %t5915, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5938 = ptrtoint ptr @.str.obj.414 to i64
  %t5939 = or i64 %t5938, 7
  %t5940 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t5940)
  %t5941 = and i64 %t5940, -8
  %t5942 = inttoptr i64 %t5941 to ptr
  %t5943 = load i64, ptr %t5942
  %t5944 = inttoptr i64 %t5943 to ptr
  %t5945 = call fastcc i64%t5944(i64 %t5940, i64 4, i64 %t5939, i64 %a0, i64 %t5921, i64 %t5927, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5946 = call ptr @rt_alloc_words(i64 5)
  %t5947 = ptrtoint ptr %t5946 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1089" to i64), ptr %t5946
  %t5948 = or i64 %t5947, 4
  %t5949 = getelementptr i64, ptr %t5946, i64 1
  store i64 %t5927, ptr %t5949
  %t5950 = getelementptr i64, ptr %t5946, i64 2
  store i64 %a0, ptr %t5950
  %t5951 = getelementptr i64, ptr %t5946, i64 3
  store i64 %a1, ptr %t5951
  %t5952 = getelementptr i64, ptr %t5946, i64 4
  store i64 %t5948, ptr %t5952
  %t5953 = musttail call fastcc i64 @"scheme.base:code_1089"(i64 %t5948, i64 1, i64 %t5921, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5953
}

define fastcc i64 @"scheme.base:code_1109"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5957 = icmp eq i64 %argc, 1
  br i1 %t5957, label %argok1365, label %arityerr1364
arityerr1364:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.416)
  unreachable
argok1365:
  %t5958 = or i64 %a0, 0
  %t5959 = and i64 %t5958, 7
  %t5960 = icmp eq i64 %t5959, 0
  br i1 %t5960, label %fixfast1366, label %fixslow1367
fixfast1366:
  %t5961 = icmp slt i64 %a0, 0
  %t5962 = select i1 %t5961, i64 257, i64 1
  br label %fixmerge1368
fixslow1367:
  %t5963 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1368
fixmerge1368:
  %t5964 = phi i64 [ %t5962, %fixfast1366 ], [ %t5963, %fixslow1367 ]
  %t5965 = icmp ne i64 %t5964, 1
  br i1 %t5965, label %then1369, label %else1370
then1369:
  %t5966 = load i64, ptr @"emit.internal:void"
  %t5967 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5966, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5967
else1370:
  %t5968 = and i64 %self, -8
  %t5969 = inttoptr i64 %t5968 to ptr
  %t5970 = getelementptr i64, ptr %t5969, i64 1
  %t5971 = load i64, ptr %t5970
  %t5972 = and i64 %self, -8
  %t5973 = inttoptr i64 %t5972 to ptr
  %t5974 = getelementptr i64, ptr %t5973, i64 2
  %t5975 = load i64, ptr %t5974
  %t5976 = or i64 %t5975, %a0
  %t5977 = and i64 %t5976, 7
  %t5978 = icmp eq i64 %t5977, 0
  br i1 %t5978, label %fixfast1371, label %fixslow1372
fixfast1371:
  %t5979 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5975, i64 %a0)
  %t5980 = extractvalue {i64, i1} %t5979, 0
  %t5981 = extractvalue {i64, i1} %t5979, 1
  br i1 %t5981, label %fixslow1372, label %fixmerge1373
fixslow1372:
  %t5982 = call i64 @rt_add(i64 %t5975, i64 %a0)
  br label %fixmerge1373
fixmerge1373:
  %t5983 = phi i64 [ %t5980, %fixfast1371 ], [ %t5982, %fixslow1372 ]
  %t5984 = and i64 %self, -8
  %t5985 = inttoptr i64 %t5984 to ptr
  %t5986 = getelementptr i64, ptr %t5985, i64 3
  %t5987 = load i64, ptr %t5986
  %t5988 = and i64 %self, -8
  %t5989 = inttoptr i64 %t5988 to ptr
  %t5990 = getelementptr i64, ptr %t5989, i64 4
  %t5991 = load i64, ptr %t5990
  %t5992 = or i64 %t5991, %a0
  %t5993 = and i64 %t5992, 7
  %t5994 = icmp eq i64 %t5993, 0
  br i1 %t5994, label %fixfast1374, label %fixslow1375
fixfast1374:
  %t5995 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5991, i64 %a0)
  %t5996 = extractvalue {i64, i1} %t5995, 0
  %t5997 = extractvalue {i64, i1} %t5995, 1
  br i1 %t5997, label %fixslow1375, label %fixmerge1376
fixslow1375:
  %t5998 = call i64 @rt_add(i64 %t5991, i64 %a0)
  br label %fixmerge1376
fixmerge1376:
  %t5999 = phi i64 [ %t5996, %fixfast1374 ], [ %t5998, %fixslow1375 ]
  %t6000 = call i64 @rt_string_ref(i64 %t5987, i64 %t5999)
  %t6001 = call i64 @rt_string_set(i64 %t5971, i64 %t5983, i64 %t6000)
  %t6002 = or i64 %a0, 8
  %t6003 = and i64 %t6002, 7
  %t6004 = icmp eq i64 %t6003, 0
  br i1 %t6004, label %fixfast1377, label %fixslow1378
fixfast1377:
  %t6005 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t6006 = extractvalue {i64, i1} %t6005, 0
  %t6007 = extractvalue {i64, i1} %t6005, 1
  br i1 %t6007, label %fixslow1378, label %fixmerge1379
fixslow1378:
  %t6008 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1379
fixmerge1379:
  %t6009 = phi i64 [ %t6006, %fixfast1377 ], [ %t6008, %fixslow1378 ]
  %t6010 = musttail call fastcc i64 @"scheme.base:code_1109"(i64 %self, i64 1, i64 %t6009, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6010
}

define fastcc i64 @"scheme.base:code_1111"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6011 = icmp eq i64 %argc, 1
  br i1 %t6011, label %argok1381, label %arityerr1380
arityerr1380:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.418)
  unreachable
argok1381:
  %t6012 = and i64 %self, -8
  %t6013 = inttoptr i64 %t6012 to ptr
  %t6014 = getelementptr i64, ptr %t6013, i64 1
  %t6015 = load i64, ptr %t6014
  %t6016 = and i64 %self, -8
  %t6017 = inttoptr i64 %t6016 to ptr
  %t6018 = getelementptr i64, ptr %t6017, i64 2
  %t6019 = load i64, ptr %t6018
  %t6020 = or i64 %t6015, %t6019
  %t6021 = and i64 %t6020, 7
  %t6022 = icmp eq i64 %t6021, 0
  br i1 %t6022, label %fixfast1382, label %fixslow1383
fixfast1382:
  %t6023 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6015, i64 %t6019)
  %t6024 = extractvalue {i64, i1} %t6023, 0
  %t6025 = extractvalue {i64, i1} %t6023, 1
  br i1 %t6025, label %fixslow1383, label %fixmerge1384
fixslow1383:
  %t6026 = call i64 @rt_sub(i64 %t6015, i64 %t6019)
  br label %fixmerge1384
fixmerge1384:
  %t6027 = phi i64 [ %t6024, %fixfast1382 ], [ %t6026, %fixslow1383 ]
  %t6028 = or i64 %a0, %t6027
  %t6029 = and i64 %t6028, 7
  %t6030 = icmp eq i64 %t6029, 0
  br i1 %t6030, label %fixfast1385, label %fixslow1386
fixfast1385:
  %t6031 = icmp eq i64 %a0, %t6027
  %t6032 = select i1 %t6031, i64 257, i64 1
  br label %fixmerge1387
fixslow1386:
  %t6033 = call i64 @rt_num_eq(i64 %a0, i64 %t6027)
  br label %fixmerge1387
fixmerge1387:
  %t6034 = phi i64 [ %t6032, %fixfast1385 ], [ %t6033, %fixslow1386 ]
  %t6035 = icmp ne i64 %t6034, 1
  br i1 %t6035, label %then1388, label %else1389
then1388:
  %t6036 = load i64, ptr @"emit.internal:void"
  %t6037 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t6036, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6037
else1389:
  %t6038 = and i64 %self, -8
  %t6039 = inttoptr i64 %t6038 to ptr
  %t6040 = getelementptr i64, ptr %t6039, i64 3
  %t6041 = load i64, ptr %t6040
  %t6042 = and i64 %self, -8
  %t6043 = inttoptr i64 %t6042 to ptr
  %t6044 = getelementptr i64, ptr %t6043, i64 4
  %t6045 = load i64, ptr %t6044
  %t6046 = or i64 %t6045, %a0
  %t6047 = and i64 %t6046, 7
  %t6048 = icmp eq i64 %t6047, 0
  br i1 %t6048, label %fixfast1390, label %fixslow1391
fixfast1390:
  %t6049 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6045, i64 %a0)
  %t6050 = extractvalue {i64, i1} %t6049, 0
  %t6051 = extractvalue {i64, i1} %t6049, 1
  br i1 %t6051, label %fixslow1391, label %fixmerge1392
fixslow1391:
  %t6052 = call i64 @rt_add(i64 %t6045, i64 %a0)
  br label %fixmerge1392
fixmerge1392:
  %t6053 = phi i64 [ %t6050, %fixfast1390 ], [ %t6052, %fixslow1391 ]
  %t6054 = and i64 %self, -8
  %t6055 = inttoptr i64 %t6054 to ptr
  %t6056 = getelementptr i64, ptr %t6055, i64 5
  %t6057 = load i64, ptr %t6056
  %t6058 = and i64 %self, -8
  %t6059 = inttoptr i64 %t6058 to ptr
  %t6060 = getelementptr i64, ptr %t6059, i64 2
  %t6061 = load i64, ptr %t6060
  %t6062 = or i64 %t6061, %a0
  %t6063 = and i64 %t6062, 7
  %t6064 = icmp eq i64 %t6063, 0
  br i1 %t6064, label %fixfast1393, label %fixslow1394
fixfast1393:
  %t6065 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6061, i64 %a0)
  %t6066 = extractvalue {i64, i1} %t6065, 0
  %t6067 = extractvalue {i64, i1} %t6065, 1
  br i1 %t6067, label %fixslow1394, label %fixmerge1395
fixslow1394:
  %t6068 = call i64 @rt_add(i64 %t6061, i64 %a0)
  br label %fixmerge1395
fixmerge1395:
  %t6069 = phi i64 [ %t6066, %fixfast1393 ], [ %t6068, %fixslow1394 ]
  %t6070 = call i64 @rt_string_ref(i64 %t6057, i64 %t6069)
  %t6071 = call i64 @rt_string_set(i64 %t6041, i64 %t6053, i64 %t6070)
  %t6072 = or i64 %a0, 8
  %t6073 = and i64 %t6072, 7
  %t6074 = icmp eq i64 %t6073, 0
  br i1 %t6074, label %fixfast1396, label %fixslow1397
fixfast1396:
  %t6075 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6076 = extractvalue {i64, i1} %t6075, 0
  %t6077 = extractvalue {i64, i1} %t6075, 1
  br i1 %t6077, label %fixslow1397, label %fixmerge1398
fixslow1397:
  %t6078 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1398
fixmerge1398:
  %t6079 = phi i64 [ %t6076, %fixfast1396 ], [ %t6078, %fixslow1397 ]
  %t6080 = musttail call fastcc i64 @"scheme.base:code_1111"(i64 %self, i64 1, i64 %t6079, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6080
}

define fastcc i64 @"scheme.base:code:string-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t6081 = icmp sge i64 %argc, 3
  br i1 %t6081, label %argok1400, label %arityerr1399
arityerr1399:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.420)
  unreachable
argok1400:
  %t6082 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t6082
  %t6083 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t6083
  %t6084 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t6084
  %t6085 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t6085
  %t6086 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t6086
  %t6087 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t6087
  %t6088 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t6088
  %t6089 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t6089
  %t6090 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %restspill, ptr %overflow)
  %t6091 = call i64 @rt_string_length(i64 %a2)
  %t6092 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6092)
  %t6093 = and i64 %t6092, -8
  %t6094 = inttoptr i64 %t6093 to ptr
  %t6095 = load i64, ptr %t6094
  %t6096 = inttoptr i64 %t6095 to ptr
  %t6097 = call fastcc i64%t6096(i64 %t6092, i64 1, i64 %t6090, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6098 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6098)
  %t6099 = and i64 %t6098, -8
  %t6100 = inttoptr i64 %t6099 to ptr
  %t6101 = load i64, ptr %t6100
  %t6102 = inttoptr i64 %t6101 to ptr
  %t6103 = call fastcc i64%t6102(i64 %t6098, i64 2, i64 %t6090, i64 %t6091, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6104 = load i64, ptr @.sym.slot.422
  %t6105 = icmp eq i64 %t6104, 0
  br i1 %t6105, label %intern1401, label %interned1402
intern1401:
  %t6106 = call i64 @rt_intern(ptr @.str.sym.421)
  store i64 %t6106, ptr @.sym.slot.422
  br label %interned1402
interned1402:
  %t6107 = phi i64 [ %t6104, %argok1400 ], [ %t6106, %intern1401 ]
  %t6108 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6108)
  %t6109 = and i64 %t6108, -8
  %t6110 = inttoptr i64 %t6109 to ptr
  %t6111 = load i64, ptr %t6110
  %t6112 = inttoptr i64 %t6111 to ptr
  %t6113 = call fastcc i64%t6112(i64 %t6108, i64 4, i64 %t6107, i64 %t6097, i64 %t6103, i64 %t6091, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6114 = load i64, ptr @.sym.slot.422
  %t6115 = icmp eq i64 %t6114, 0
  br i1 %t6115, label %intern1403, label %interned1404
intern1403:
  %t6116 = call i64 @rt_intern(ptr @.str.sym.421)
  store i64 %t6116, ptr @.sym.slot.422
  br label %interned1404
interned1404:
  %t6117 = phi i64 [ %t6114, %interned1402 ], [ %t6116, %intern1403 ]
  %t6118 = or i64 %t6103, %t6097
  %t6119 = and i64 %t6118, 7
  %t6120 = icmp eq i64 %t6119, 0
  br i1 %t6120, label %fixfast1405, label %fixslow1406
fixfast1405:
  %t6121 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6103, i64 %t6097)
  %t6122 = extractvalue {i64, i1} %t6121, 0
  %t6123 = extractvalue {i64, i1} %t6121, 1
  br i1 %t6123, label %fixslow1406, label %fixmerge1407
fixslow1406:
  %t6124 = call i64 @rt_sub(i64 %t6103, i64 %t6097)
  br label %fixmerge1407
fixmerge1407:
  %t6125 = phi i64 [ %t6122, %fixfast1405 ], [ %t6124, %fixslow1406 ]
  %t6126 = or i64 %a1, %t6125
  %t6127 = and i64 %t6126, 7
  %t6128 = icmp eq i64 %t6127, 0
  br i1 %t6128, label %fixfast1408, label %fixslow1409
fixfast1408:
  %t6129 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6125)
  %t6130 = extractvalue {i64, i1} %t6129, 0
  %t6131 = extractvalue {i64, i1} %t6129, 1
  br i1 %t6131, label %fixslow1409, label %fixmerge1410
fixslow1409:
  %t6132 = call i64 @rt_add(i64 %a1, i64 %t6125)
  br label %fixmerge1410
fixmerge1410:
  %t6133 = phi i64 [ %t6130, %fixfast1408 ], [ %t6132, %fixslow1409 ]
  %t6134 = call i64 @rt_string_length(i64 %a0)
  %t6135 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6135)
  %t6136 = and i64 %t6135, -8
  %t6137 = inttoptr i64 %t6136 to ptr
  %t6138 = load i64, ptr %t6137
  %t6139 = inttoptr i64 %t6138 to ptr
  %t6140 = call fastcc i64%t6139(i64 %t6135, i64 4, i64 %t6117, i64 %a1, i64 %t6133, i64 %t6134, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6141 = ptrtoint ptr @.str.obj.424 to i64
  %t6142 = or i64 %t6141, 7
  %t6143 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t6143)
  %t6144 = and i64 %t6143, -8
  %t6145 = inttoptr i64 %t6144 to ptr
  %t6146 = load i64, ptr %t6145
  %t6147 = inttoptr i64 %t6146 to ptr
  %t6148 = call fastcc i64%t6147(i64 %t6143, i64 4, i64 %t6142, i64 %a0, i64 %t6097, i64 %t6103, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6149 = or i64 %t6097, %a1
  %t6150 = and i64 %t6149, 7
  %t6151 = icmp eq i64 %t6150, 0
  br i1 %t6151, label %fixfast1411, label %fixslow1412
fixfast1411:
  %t6152 = icmp slt i64 %t6097, %a1
  %t6153 = select i1 %t6152, i64 257, i64 1
  br label %fixmerge1413
fixslow1412:
  %t6154 = call i64 @rt_lt(i64 %t6097, i64 %a1)
  br label %fixmerge1413
fixmerge1413:
  %t6155 = phi i64 [ %t6153, %fixfast1411 ], [ %t6154, %fixslow1412 ]
  %t6156 = icmp ne i64 %t6155, 1
  br i1 %t6156, label %then1414, label %else1415
then1414:
  %t6157 = call ptr @rt_alloc_words(i64 6)
  %t6158 = ptrtoint ptr %t6157 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1109" to i64), ptr %t6157
  %t6159 = or i64 %t6158, 4
  %t6160 = getelementptr i64, ptr %t6157, i64 1
  store i64 %a0, ptr %t6160
  %t6161 = getelementptr i64, ptr %t6157, i64 2
  store i64 %a1, ptr %t6161
  %t6162 = getelementptr i64, ptr %t6157, i64 3
  store i64 %a2, ptr %t6162
  %t6163 = getelementptr i64, ptr %t6157, i64 4
  store i64 %t6097, ptr %t6163
  %t6164 = getelementptr i64, ptr %t6157, i64 5
  store i64 %t6159, ptr %t6164
  %t6165 = or i64 %t6103, %t6097
  %t6166 = and i64 %t6165, 7
  %t6167 = icmp eq i64 %t6166, 0
  br i1 %t6167, label %fixfast1416, label %fixslow1417
fixfast1416:
  %t6168 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6103, i64 %t6097)
  %t6169 = extractvalue {i64, i1} %t6168, 0
  %t6170 = extractvalue {i64, i1} %t6168, 1
  br i1 %t6170, label %fixslow1417, label %fixmerge1418
fixslow1417:
  %t6171 = call i64 @rt_sub(i64 %t6103, i64 %t6097)
  br label %fixmerge1418
fixmerge1418:
  %t6172 = phi i64 [ %t6169, %fixfast1416 ], [ %t6171, %fixslow1417 ]
  %t6173 = or i64 %t6172, 8
  %t6174 = and i64 %t6173, 7
  %t6175 = icmp eq i64 %t6174, 0
  br i1 %t6175, label %fixfast1419, label %fixslow1420
fixfast1419:
  %t6176 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6172, i64 8)
  %t6177 = extractvalue {i64, i1} %t6176, 0
  %t6178 = extractvalue {i64, i1} %t6176, 1
  br i1 %t6178, label %fixslow1420, label %fixmerge1421
fixslow1420:
  %t6179 = call i64 @rt_sub(i64 %t6172, i64 8)
  br label %fixmerge1421
fixmerge1421:
  %t6180 = phi i64 [ %t6177, %fixfast1419 ], [ %t6179, %fixslow1420 ]
  %t6181 = musttail call fastcc i64 @"scheme.base:code_1109"(i64 %t6159, i64 1, i64 %t6180, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6181
else1415:
  %t6182 = call ptr @rt_alloc_words(i64 7)
  %t6183 = ptrtoint ptr %t6182 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1111" to i64), ptr %t6182
  %t6184 = or i64 %t6183, 4
  %t6185 = getelementptr i64, ptr %t6182, i64 1
  store i64 %t6103, ptr %t6185
  %t6186 = getelementptr i64, ptr %t6182, i64 2
  store i64 %t6097, ptr %t6186
  %t6187 = getelementptr i64, ptr %t6182, i64 3
  store i64 %a0, ptr %t6187
  %t6188 = getelementptr i64, ptr %t6182, i64 4
  store i64 %a1, ptr %t6188
  %t6189 = getelementptr i64, ptr %t6182, i64 5
  store i64 %a2, ptr %t6189
  %t6190 = getelementptr i64, ptr %t6182, i64 6
  store i64 %t6184, ptr %t6190
  %t6191 = musttail call fastcc i64 @"scheme.base:code_1111"(i64 %t6184, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6191
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6192 = call i64 @rt_string_length(i64 %a2)
  %t6193 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6193)
  %t6194 = and i64 %t6193, -8
  %t6195 = inttoptr i64 %t6194 to ptr
  %t6196 = load i64, ptr %t6195
  %t6197 = inttoptr i64 %t6196 to ptr
  %t6198 = call fastcc i64%t6197(i64 %t6193, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6199 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6199)
  %t6200 = and i64 %t6199, -8
  %t6201 = inttoptr i64 %t6200 to ptr
  %t6202 = load i64, ptr %t6201
  %t6203 = inttoptr i64 %t6202 to ptr
  %t6204 = call fastcc i64%t6203(i64 %t6199, i64 2, i64 2, i64 %t6192, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6205 = load i64, ptr @.sym.slot.422
  %t6206 = icmp eq i64 %t6205, 0
  br i1 %t6206, label %intern1422, label %interned1423
intern1422:
  %t6207 = call i64 @rt_intern(ptr @.str.sym.421)
  store i64 %t6207, ptr @.sym.slot.422
  br label %interned1423
interned1423:
  %t6208 = phi i64 [ %t6205, %entry ], [ %t6207, %intern1422 ]
  %t6209 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6209)
  %t6210 = and i64 %t6209, -8
  %t6211 = inttoptr i64 %t6210 to ptr
  %t6212 = load i64, ptr %t6211
  %t6213 = inttoptr i64 %t6212 to ptr
  %t6214 = call fastcc i64%t6213(i64 %t6209, i64 4, i64 %t6208, i64 %t6198, i64 %t6204, i64 %t6192, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6215 = load i64, ptr @.sym.slot.422
  %t6216 = icmp eq i64 %t6215, 0
  br i1 %t6216, label %intern1424, label %interned1425
intern1424:
  %t6217 = call i64 @rt_intern(ptr @.str.sym.421)
  store i64 %t6217, ptr @.sym.slot.422
  br label %interned1425
interned1425:
  %t6218 = phi i64 [ %t6215, %interned1423 ], [ %t6217, %intern1424 ]
  %t6219 = or i64 %t6204, %t6198
  %t6220 = and i64 %t6219, 7
  %t6221 = icmp eq i64 %t6220, 0
  br i1 %t6221, label %fixfast1426, label %fixslow1427
fixfast1426:
  %t6222 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6204, i64 %t6198)
  %t6223 = extractvalue {i64, i1} %t6222, 0
  %t6224 = extractvalue {i64, i1} %t6222, 1
  br i1 %t6224, label %fixslow1427, label %fixmerge1428
fixslow1427:
  %t6225 = call i64 @rt_sub(i64 %t6204, i64 %t6198)
  br label %fixmerge1428
fixmerge1428:
  %t6226 = phi i64 [ %t6223, %fixfast1426 ], [ %t6225, %fixslow1427 ]
  %t6227 = or i64 %a1, %t6226
  %t6228 = and i64 %t6227, 7
  %t6229 = icmp eq i64 %t6228, 0
  br i1 %t6229, label %fixfast1429, label %fixslow1430
fixfast1429:
  %t6230 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6226)
  %t6231 = extractvalue {i64, i1} %t6230, 0
  %t6232 = extractvalue {i64, i1} %t6230, 1
  br i1 %t6232, label %fixslow1430, label %fixmerge1431
fixslow1430:
  %t6233 = call i64 @rt_add(i64 %a1, i64 %t6226)
  br label %fixmerge1431
fixmerge1431:
  %t6234 = phi i64 [ %t6231, %fixfast1429 ], [ %t6233, %fixslow1430 ]
  %t6235 = call i64 @rt_string_length(i64 %a0)
  %t6236 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6236)
  %t6237 = and i64 %t6236, -8
  %t6238 = inttoptr i64 %t6237 to ptr
  %t6239 = load i64, ptr %t6238
  %t6240 = inttoptr i64 %t6239 to ptr
  %t6241 = call fastcc i64%t6240(i64 %t6236, i64 4, i64 %t6218, i64 %a1, i64 %t6234, i64 %t6235, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6242 = ptrtoint ptr @.str.obj.424 to i64
  %t6243 = or i64 %t6242, 7
  %t6244 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t6244)
  %t6245 = and i64 %t6244, -8
  %t6246 = inttoptr i64 %t6245 to ptr
  %t6247 = load i64, ptr %t6246
  %t6248 = inttoptr i64 %t6247 to ptr
  %t6249 = call fastcc i64%t6248(i64 %t6244, i64 4, i64 %t6243, i64 %a0, i64 %t6198, i64 %t6204, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6250 = or i64 %t6198, %a1
  %t6251 = and i64 %t6250, 7
  %t6252 = icmp eq i64 %t6251, 0
  br i1 %t6252, label %fixfast1432, label %fixslow1433
fixfast1432:
  %t6253 = icmp slt i64 %t6198, %a1
  %t6254 = select i1 %t6253, i64 257, i64 1
  br label %fixmerge1434
fixslow1433:
  %t6255 = call i64 @rt_lt(i64 %t6198, i64 %a1)
  br label %fixmerge1434
fixmerge1434:
  %t6256 = phi i64 [ %t6254, %fixfast1432 ], [ %t6255, %fixslow1433 ]
  %t6257 = icmp ne i64 %t6256, 1
  br i1 %t6257, label %then1435, label %else1436
then1435:
  %t6258 = call ptr @rt_alloc_words(i64 6)
  %t6259 = ptrtoint ptr %t6258 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1109" to i64), ptr %t6258
  %t6260 = or i64 %t6259, 4
  %t6261 = getelementptr i64, ptr %t6258, i64 1
  store i64 %a0, ptr %t6261
  %t6262 = getelementptr i64, ptr %t6258, i64 2
  store i64 %a1, ptr %t6262
  %t6263 = getelementptr i64, ptr %t6258, i64 3
  store i64 %a2, ptr %t6263
  %t6264 = getelementptr i64, ptr %t6258, i64 4
  store i64 %t6198, ptr %t6264
  %t6265 = getelementptr i64, ptr %t6258, i64 5
  store i64 %t6260, ptr %t6265
  %t6266 = or i64 %t6204, %t6198
  %t6267 = and i64 %t6266, 7
  %t6268 = icmp eq i64 %t6267, 0
  br i1 %t6268, label %fixfast1437, label %fixslow1438
fixfast1437:
  %t6269 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6204, i64 %t6198)
  %t6270 = extractvalue {i64, i1} %t6269, 0
  %t6271 = extractvalue {i64, i1} %t6269, 1
  br i1 %t6271, label %fixslow1438, label %fixmerge1439
fixslow1438:
  %t6272 = call i64 @rt_sub(i64 %t6204, i64 %t6198)
  br label %fixmerge1439
fixmerge1439:
  %t6273 = phi i64 [ %t6270, %fixfast1437 ], [ %t6272, %fixslow1438 ]
  %t6274 = or i64 %t6273, 8
  %t6275 = and i64 %t6274, 7
  %t6276 = icmp eq i64 %t6275, 0
  br i1 %t6276, label %fixfast1440, label %fixslow1441
fixfast1440:
  %t6277 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6273, i64 8)
  %t6278 = extractvalue {i64, i1} %t6277, 0
  %t6279 = extractvalue {i64, i1} %t6277, 1
  br i1 %t6279, label %fixslow1441, label %fixmerge1442
fixslow1441:
  %t6280 = call i64 @rt_sub(i64 %t6273, i64 8)
  br label %fixmerge1442
fixmerge1442:
  %t6281 = phi i64 [ %t6278, %fixfast1440 ], [ %t6280, %fixslow1441 ]
  %t6282 = musttail call fastcc i64 @"scheme.base:code_1109"(i64 %t6260, i64 1, i64 %t6281, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6282
else1436:
  %t6283 = call ptr @rt_alloc_words(i64 7)
  %t6284 = ptrtoint ptr %t6283 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1111" to i64), ptr %t6283
  %t6285 = or i64 %t6284, 4
  %t6286 = getelementptr i64, ptr %t6283, i64 1
  store i64 %t6204, ptr %t6286
  %t6287 = getelementptr i64, ptr %t6283, i64 2
  store i64 %t6198, ptr %t6287
  %t6288 = getelementptr i64, ptr %t6283, i64 3
  store i64 %a0, ptr %t6288
  %t6289 = getelementptr i64, ptr %t6283, i64 4
  store i64 %a1, ptr %t6289
  %t6290 = getelementptr i64, ptr %t6283, i64 5
  store i64 %a2, ptr %t6290
  %t6291 = getelementptr i64, ptr %t6283, i64 6
  store i64 %t6285, ptr %t6291
  %t6292 = musttail call fastcc i64 @"scheme.base:code_1111"(i64 %t6285, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6292
}

define fastcc i64 @"scheme.base:code_1124"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6296 = icmp eq i64 %argc, 1
  br i1 %t6296, label %argok1444, label %arityerr1443
arityerr1443:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.426)
  unreachable
argok1444:
  %t6297 = and i64 %self, -8
  %t6298 = inttoptr i64 %t6297 to ptr
  %t6299 = getelementptr i64, ptr %t6298, i64 1
  %t6300 = load i64, ptr %t6299
  %t6301 = or i64 %a0, %t6300
  %t6302 = and i64 %t6301, 7
  %t6303 = icmp eq i64 %t6302, 0
  br i1 %t6303, label %fixfast1445, label %fixslow1446
fixfast1445:
  %t6304 = icmp eq i64 %a0, %t6300
  %t6305 = select i1 %t6304, i64 257, i64 1
  br label %fixmerge1447
fixslow1446:
  %t6306 = call i64 @rt_num_eq(i64 %a0, i64 %t6300)
  br label %fixmerge1447
fixmerge1447:
  %t6307 = phi i64 [ %t6305, %fixfast1445 ], [ %t6306, %fixslow1446 ]
  %t6308 = icmp ne i64 %t6307, 1
  br i1 %t6308, label %then1448, label %else1449
then1448:
  %t6309 = and i64 %self, -8
  %t6310 = inttoptr i64 %t6309 to ptr
  %t6311 = getelementptr i64, ptr %t6310, i64 2
  %t6312 = load i64, ptr %t6311
  ret i64 %t6312
else1449:
  %t6313 = and i64 %self, -8
  %t6314 = inttoptr i64 %t6313 to ptr
  %t6315 = getelementptr i64, ptr %t6314, i64 2
  %t6316 = load i64, ptr %t6315
  %t6317 = and i64 %self, -8
  %t6318 = inttoptr i64 %t6317 to ptr
  %t6319 = getelementptr i64, ptr %t6318, i64 3
  %t6320 = load i64, ptr %t6319
  %t6321 = or i64 %a0, %t6320
  %t6322 = and i64 %t6321, 7
  %t6323 = icmp eq i64 %t6322, 0
  br i1 %t6323, label %fixfast1450, label %fixslow1451
fixfast1450:
  %t6324 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t6320)
  %t6325 = extractvalue {i64, i1} %t6324, 0
  %t6326 = extractvalue {i64, i1} %t6324, 1
  br i1 %t6326, label %fixslow1451, label %fixmerge1452
fixslow1451:
  %t6327 = call i64 @rt_sub(i64 %a0, i64 %t6320)
  br label %fixmerge1452
fixmerge1452:
  %t6328 = phi i64 [ %t6325, %fixfast1450 ], [ %t6327, %fixslow1451 ]
  %t6329 = and i64 %self, -8
  %t6330 = inttoptr i64 %t6329 to ptr
  %t6331 = getelementptr i64, ptr %t6330, i64 4
  %t6332 = load i64, ptr %t6331
  %t6333 = call i64 @rt_bytevector_u8_ref(i64 %t6332, i64 %a0)
  %t6334 = call i64 @rt_bytevector_u8_set(i64 %t6316, i64 %t6328, i64 %t6333)
  %t6335 = or i64 %a0, 8
  %t6336 = and i64 %t6335, 7
  %t6337 = icmp eq i64 %t6336, 0
  br i1 %t6337, label %fixfast1453, label %fixslow1454
fixfast1453:
  %t6338 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6339 = extractvalue {i64, i1} %t6338, 0
  %t6340 = extractvalue {i64, i1} %t6338, 1
  br i1 %t6340, label %fixslow1454, label %fixmerge1455
fixslow1454:
  %t6341 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1455
fixmerge1455:
  %t6342 = phi i64 [ %t6339, %fixfast1453 ], [ %t6341, %fixslow1454 ]
  %t6343 = musttail call fastcc i64 @"scheme.base:code_1124"(i64 %self, i64 1, i64 %t6342, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6343
}

define fastcc i64 @"scheme.base:code:bytevector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t6344 = icmp sge i64 %argc, 1
  br i1 %t6344, label %argok1457, label %arityerr1456
arityerr1456:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.428)
  unreachable
argok1457:
  %t6345 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t6345
  %t6346 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t6346
  %t6347 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t6347
  %t6348 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t6348
  %t6349 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t6349
  %t6350 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t6350
  %t6351 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t6351
  %t6352 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t6352
  %t6353 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t6354 = call i64 @rt_bytevector_length(i64 %a0)
  %t6355 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6355)
  %t6356 = and i64 %t6355, -8
  %t6357 = inttoptr i64 %t6356 to ptr
  %t6358 = load i64, ptr %t6357
  %t6359 = inttoptr i64 %t6358 to ptr
  %t6360 = call fastcc i64%t6359(i64 %t6355, i64 1, i64 %t6353, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6361 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6361)
  %t6362 = and i64 %t6361, -8
  %t6363 = inttoptr i64 %t6362 to ptr
  %t6364 = load i64, ptr %t6363
  %t6365 = inttoptr i64 %t6364 to ptr
  %t6366 = call fastcc i64%t6365(i64 %t6361, i64 2, i64 %t6353, i64 %t6354, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6367 = load i64, ptr @.sym.slot.430
  %t6368 = icmp eq i64 %t6367, 0
  br i1 %t6368, label %intern1458, label %interned1459
intern1458:
  %t6369 = call i64 @rt_intern(ptr @.str.sym.429)
  store i64 %t6369, ptr @.sym.slot.430
  br label %interned1459
interned1459:
  %t6370 = phi i64 [ %t6367, %argok1457 ], [ %t6369, %intern1458 ]
  %t6371 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6371)
  %t6372 = and i64 %t6371, -8
  %t6373 = inttoptr i64 %t6372 to ptr
  %t6374 = load i64, ptr %t6373
  %t6375 = inttoptr i64 %t6374 to ptr
  %t6376 = call fastcc i64%t6375(i64 %t6371, i64 4, i64 %t6370, i64 %t6360, i64 %t6366, i64 %t6354, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6377 = or i64 %t6366, %t6360
  %t6378 = and i64 %t6377, 7
  %t6379 = icmp eq i64 %t6378, 0
  br i1 %t6379, label %fixfast1460, label %fixslow1461
fixfast1460:
  %t6380 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6366, i64 %t6360)
  %t6381 = extractvalue {i64, i1} %t6380, 0
  %t6382 = extractvalue {i64, i1} %t6380, 1
  br i1 %t6382, label %fixslow1461, label %fixmerge1462
fixslow1461:
  %t6383 = call i64 @rt_sub(i64 %t6366, i64 %t6360)
  br label %fixmerge1462
fixmerge1462:
  %t6384 = phi i64 [ %t6381, %fixfast1460 ], [ %t6383, %fixslow1461 ]
  %t6385 = call i64 @rt_make_bytevector(i64 %t6384, i64 0)
  %t6386 = call ptr @rt_alloc_words(i64 6)
  %t6387 = ptrtoint ptr %t6386 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1124" to i64), ptr %t6386
  %t6388 = or i64 %t6387, 4
  %t6389 = getelementptr i64, ptr %t6386, i64 1
  store i64 %t6366, ptr %t6389
  %t6390 = getelementptr i64, ptr %t6386, i64 2
  store i64 %t6385, ptr %t6390
  %t6391 = getelementptr i64, ptr %t6386, i64 3
  store i64 %t6360, ptr %t6391
  %t6392 = getelementptr i64, ptr %t6386, i64 4
  store i64 %a0, ptr %t6392
  %t6393 = getelementptr i64, ptr %t6386, i64 5
  store i64 %t6388, ptr %t6393
  %t6394 = musttail call fastcc i64 @"scheme.base:code_1124"(i64 %t6388, i64 1, i64 %t6360, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6394
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6395 = call i64 @rt_bytevector_length(i64 %a0)
  %t6396 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6396)
  %t6397 = and i64 %t6396, -8
  %t6398 = inttoptr i64 %t6397 to ptr
  %t6399 = load i64, ptr %t6398
  %t6400 = inttoptr i64 %t6399 to ptr
  %t6401 = call fastcc i64%t6400(i64 %t6396, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6402 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6402)
  %t6403 = and i64 %t6402, -8
  %t6404 = inttoptr i64 %t6403 to ptr
  %t6405 = load i64, ptr %t6404
  %t6406 = inttoptr i64 %t6405 to ptr
  %t6407 = call fastcc i64%t6406(i64 %t6402, i64 2, i64 2, i64 %t6395, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6408 = load i64, ptr @.sym.slot.430
  %t6409 = icmp eq i64 %t6408, 0
  br i1 %t6409, label %intern1463, label %interned1464
intern1463:
  %t6410 = call i64 @rt_intern(ptr @.str.sym.429)
  store i64 %t6410, ptr @.sym.slot.430
  br label %interned1464
interned1464:
  %t6411 = phi i64 [ %t6408, %entry ], [ %t6410, %intern1463 ]
  %t6412 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6412)
  %t6413 = and i64 %t6412, -8
  %t6414 = inttoptr i64 %t6413 to ptr
  %t6415 = load i64, ptr %t6414
  %t6416 = inttoptr i64 %t6415 to ptr
  %t6417 = call fastcc i64%t6416(i64 %t6412, i64 4, i64 %t6411, i64 %t6401, i64 %t6407, i64 %t6395, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6418 = or i64 %t6407, %t6401
  %t6419 = and i64 %t6418, 7
  %t6420 = icmp eq i64 %t6419, 0
  br i1 %t6420, label %fixfast1465, label %fixslow1466
fixfast1465:
  %t6421 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6407, i64 %t6401)
  %t6422 = extractvalue {i64, i1} %t6421, 0
  %t6423 = extractvalue {i64, i1} %t6421, 1
  br i1 %t6423, label %fixslow1466, label %fixmerge1467
fixslow1466:
  %t6424 = call i64 @rt_sub(i64 %t6407, i64 %t6401)
  br label %fixmerge1467
fixmerge1467:
  %t6425 = phi i64 [ %t6422, %fixfast1465 ], [ %t6424, %fixslow1466 ]
  %t6426 = call i64 @rt_make_bytevector(i64 %t6425, i64 0)
  %t6427 = call ptr @rt_alloc_words(i64 6)
  %t6428 = ptrtoint ptr %t6427 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1124" to i64), ptr %t6427
  %t6429 = or i64 %t6428, 4
  %t6430 = getelementptr i64, ptr %t6427, i64 1
  store i64 %t6407, ptr %t6430
  %t6431 = getelementptr i64, ptr %t6427, i64 2
  store i64 %t6426, ptr %t6431
  %t6432 = getelementptr i64, ptr %t6427, i64 3
  store i64 %t6401, ptr %t6432
  %t6433 = getelementptr i64, ptr %t6427, i64 4
  store i64 %a0, ptr %t6433
  %t6434 = getelementptr i64, ptr %t6427, i64 5
  store i64 %t6429, ptr %t6434
  %t6435 = musttail call fastcc i64 @"scheme.base:code_1124"(i64 %t6429, i64 1, i64 %t6401, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6435
}

define fastcc i64 @"scheme.base:code_1144"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6439 = icmp eq i64 %argc, 1
  br i1 %t6439, label %argok1469, label %arityerr1468
arityerr1468:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.432)
  unreachable
argok1469:
  %t6440 = or i64 %a0, 0
  %t6441 = and i64 %t6440, 7
  %t6442 = icmp eq i64 %t6441, 0
  br i1 %t6442, label %fixfast1470, label %fixslow1471
fixfast1470:
  %t6443 = icmp slt i64 %a0, 0
  %t6444 = select i1 %t6443, i64 257, i64 1
  br label %fixmerge1472
fixslow1471:
  %t6445 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1472
fixmerge1472:
  %t6446 = phi i64 [ %t6444, %fixfast1470 ], [ %t6445, %fixslow1471 ]
  %t6447 = icmp ne i64 %t6446, 1
  br i1 %t6447, label %then1473, label %else1474
then1473:
  %t6448 = load i64, ptr @"emit.internal:void"
  %t6449 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t6448, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6449
else1474:
  %t6450 = and i64 %self, -8
  %t6451 = inttoptr i64 %t6450 to ptr
  %t6452 = getelementptr i64, ptr %t6451, i64 1
  %t6453 = load i64, ptr %t6452
  %t6454 = and i64 %self, -8
  %t6455 = inttoptr i64 %t6454 to ptr
  %t6456 = getelementptr i64, ptr %t6455, i64 2
  %t6457 = load i64, ptr %t6456
  %t6458 = or i64 %t6457, %a0
  %t6459 = and i64 %t6458, 7
  %t6460 = icmp eq i64 %t6459, 0
  br i1 %t6460, label %fixfast1475, label %fixslow1476
fixfast1475:
  %t6461 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6457, i64 %a0)
  %t6462 = extractvalue {i64, i1} %t6461, 0
  %t6463 = extractvalue {i64, i1} %t6461, 1
  br i1 %t6463, label %fixslow1476, label %fixmerge1477
fixslow1476:
  %t6464 = call i64 @rt_add(i64 %t6457, i64 %a0)
  br label %fixmerge1477
fixmerge1477:
  %t6465 = phi i64 [ %t6462, %fixfast1475 ], [ %t6464, %fixslow1476 ]
  %t6466 = and i64 %self, -8
  %t6467 = inttoptr i64 %t6466 to ptr
  %t6468 = getelementptr i64, ptr %t6467, i64 3
  %t6469 = load i64, ptr %t6468
  %t6470 = and i64 %self, -8
  %t6471 = inttoptr i64 %t6470 to ptr
  %t6472 = getelementptr i64, ptr %t6471, i64 4
  %t6473 = load i64, ptr %t6472
  %t6474 = or i64 %t6473, %a0
  %t6475 = and i64 %t6474, 7
  %t6476 = icmp eq i64 %t6475, 0
  br i1 %t6476, label %fixfast1478, label %fixslow1479
fixfast1478:
  %t6477 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6473, i64 %a0)
  %t6478 = extractvalue {i64, i1} %t6477, 0
  %t6479 = extractvalue {i64, i1} %t6477, 1
  br i1 %t6479, label %fixslow1479, label %fixmerge1480
fixslow1479:
  %t6480 = call i64 @rt_add(i64 %t6473, i64 %a0)
  br label %fixmerge1480
fixmerge1480:
  %t6481 = phi i64 [ %t6478, %fixfast1478 ], [ %t6480, %fixslow1479 ]
  %t6482 = call i64 @rt_bytevector_u8_ref(i64 %t6469, i64 %t6481)
  %t6483 = call i64 @rt_bytevector_u8_set(i64 %t6453, i64 %t6465, i64 %t6482)
  %t6484 = or i64 %a0, 8
  %t6485 = and i64 %t6484, 7
  %t6486 = icmp eq i64 %t6485, 0
  br i1 %t6486, label %fixfast1481, label %fixslow1482
fixfast1481:
  %t6487 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t6488 = extractvalue {i64, i1} %t6487, 0
  %t6489 = extractvalue {i64, i1} %t6487, 1
  br i1 %t6489, label %fixslow1482, label %fixmerge1483
fixslow1482:
  %t6490 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1483
fixmerge1483:
  %t6491 = phi i64 [ %t6488, %fixfast1481 ], [ %t6490, %fixslow1482 ]
  %t6492 = musttail call fastcc i64 @"scheme.base:code_1144"(i64 %self, i64 1, i64 %t6491, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6492
}

define fastcc i64 @"scheme.base:code_1146"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6493 = icmp eq i64 %argc, 1
  br i1 %t6493, label %argok1485, label %arityerr1484
arityerr1484:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.434)
  unreachable
argok1485:
  %t6494 = and i64 %self, -8
  %t6495 = inttoptr i64 %t6494 to ptr
  %t6496 = getelementptr i64, ptr %t6495, i64 1
  %t6497 = load i64, ptr %t6496
  %t6498 = and i64 %self, -8
  %t6499 = inttoptr i64 %t6498 to ptr
  %t6500 = getelementptr i64, ptr %t6499, i64 2
  %t6501 = load i64, ptr %t6500
  %t6502 = or i64 %t6497, %t6501
  %t6503 = and i64 %t6502, 7
  %t6504 = icmp eq i64 %t6503, 0
  br i1 %t6504, label %fixfast1486, label %fixslow1487
fixfast1486:
  %t6505 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6497, i64 %t6501)
  %t6506 = extractvalue {i64, i1} %t6505, 0
  %t6507 = extractvalue {i64, i1} %t6505, 1
  br i1 %t6507, label %fixslow1487, label %fixmerge1488
fixslow1487:
  %t6508 = call i64 @rt_sub(i64 %t6497, i64 %t6501)
  br label %fixmerge1488
fixmerge1488:
  %t6509 = phi i64 [ %t6506, %fixfast1486 ], [ %t6508, %fixslow1487 ]
  %t6510 = or i64 %a0, %t6509
  %t6511 = and i64 %t6510, 7
  %t6512 = icmp eq i64 %t6511, 0
  br i1 %t6512, label %fixfast1489, label %fixslow1490
fixfast1489:
  %t6513 = icmp eq i64 %a0, %t6509
  %t6514 = select i1 %t6513, i64 257, i64 1
  br label %fixmerge1491
fixslow1490:
  %t6515 = call i64 @rt_num_eq(i64 %a0, i64 %t6509)
  br label %fixmerge1491
fixmerge1491:
  %t6516 = phi i64 [ %t6514, %fixfast1489 ], [ %t6515, %fixslow1490 ]
  %t6517 = icmp ne i64 %t6516, 1
  br i1 %t6517, label %then1492, label %else1493
then1492:
  %t6518 = load i64, ptr @"emit.internal:void"
  %t6519 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t6518, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6519
else1493:
  %t6520 = and i64 %self, -8
  %t6521 = inttoptr i64 %t6520 to ptr
  %t6522 = getelementptr i64, ptr %t6521, i64 3
  %t6523 = load i64, ptr %t6522
  %t6524 = and i64 %self, -8
  %t6525 = inttoptr i64 %t6524 to ptr
  %t6526 = getelementptr i64, ptr %t6525, i64 4
  %t6527 = load i64, ptr %t6526
  %t6528 = or i64 %t6527, %a0
  %t6529 = and i64 %t6528, 7
  %t6530 = icmp eq i64 %t6529, 0
  br i1 %t6530, label %fixfast1494, label %fixslow1495
fixfast1494:
  %t6531 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6527, i64 %a0)
  %t6532 = extractvalue {i64, i1} %t6531, 0
  %t6533 = extractvalue {i64, i1} %t6531, 1
  br i1 %t6533, label %fixslow1495, label %fixmerge1496
fixslow1495:
  %t6534 = call i64 @rt_add(i64 %t6527, i64 %a0)
  br label %fixmerge1496
fixmerge1496:
  %t6535 = phi i64 [ %t6532, %fixfast1494 ], [ %t6534, %fixslow1495 ]
  %t6536 = and i64 %self, -8
  %t6537 = inttoptr i64 %t6536 to ptr
  %t6538 = getelementptr i64, ptr %t6537, i64 5
  %t6539 = load i64, ptr %t6538
  %t6540 = and i64 %self, -8
  %t6541 = inttoptr i64 %t6540 to ptr
  %t6542 = getelementptr i64, ptr %t6541, i64 2
  %t6543 = load i64, ptr %t6542
  %t6544 = or i64 %t6543, %a0
  %t6545 = and i64 %t6544, 7
  %t6546 = icmp eq i64 %t6545, 0
  br i1 %t6546, label %fixfast1497, label %fixslow1498
fixfast1497:
  %t6547 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6543, i64 %a0)
  %t6548 = extractvalue {i64, i1} %t6547, 0
  %t6549 = extractvalue {i64, i1} %t6547, 1
  br i1 %t6549, label %fixslow1498, label %fixmerge1499
fixslow1498:
  %t6550 = call i64 @rt_add(i64 %t6543, i64 %a0)
  br label %fixmerge1499
fixmerge1499:
  %t6551 = phi i64 [ %t6548, %fixfast1497 ], [ %t6550, %fixslow1498 ]
  %t6552 = call i64 @rt_bytevector_u8_ref(i64 %t6539, i64 %t6551)
  %t6553 = call i64 @rt_bytevector_u8_set(i64 %t6523, i64 %t6535, i64 %t6552)
  %t6554 = or i64 %a0, 8
  %t6555 = and i64 %t6554, 7
  %t6556 = icmp eq i64 %t6555, 0
  br i1 %t6556, label %fixfast1500, label %fixslow1501
fixfast1500:
  %t6557 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6558 = extractvalue {i64, i1} %t6557, 0
  %t6559 = extractvalue {i64, i1} %t6557, 1
  br i1 %t6559, label %fixslow1501, label %fixmerge1502
fixslow1501:
  %t6560 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1502
fixmerge1502:
  %t6561 = phi i64 [ %t6558, %fixfast1500 ], [ %t6560, %fixslow1501 ]
  %t6562 = musttail call fastcc i64 @"scheme.base:code_1146"(i64 %self, i64 1, i64 %t6561, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6562
}

define fastcc i64 @"scheme.base:code:bytevector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t6563 = icmp sge i64 %argc, 3
  br i1 %t6563, label %argok1504, label %arityerr1503
arityerr1503:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.436)
  unreachable
argok1504:
  %t6564 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t6564
  %t6565 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t6565
  %t6566 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t6566
  %t6567 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t6567
  %t6568 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t6568
  %t6569 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t6569
  %t6570 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t6570
  %t6571 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t6571
  %t6572 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %restspill, ptr %overflow)
  %t6573 = call i64 @rt_bytevector_length(i64 %a2)
  %t6574 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6574)
  %t6575 = and i64 %t6574, -8
  %t6576 = inttoptr i64 %t6575 to ptr
  %t6577 = load i64, ptr %t6576
  %t6578 = inttoptr i64 %t6577 to ptr
  %t6579 = call fastcc i64%t6578(i64 %t6574, i64 1, i64 %t6572, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6580 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6580)
  %t6581 = and i64 %t6580, -8
  %t6582 = inttoptr i64 %t6581 to ptr
  %t6583 = load i64, ptr %t6582
  %t6584 = inttoptr i64 %t6583 to ptr
  %t6585 = call fastcc i64%t6584(i64 %t6580, i64 2, i64 %t6572, i64 %t6573, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6586 = load i64, ptr @.sym.slot.438
  %t6587 = icmp eq i64 %t6586, 0
  br i1 %t6587, label %intern1505, label %interned1506
intern1505:
  %t6588 = call i64 @rt_intern(ptr @.str.sym.437)
  store i64 %t6588, ptr @.sym.slot.438
  br label %interned1506
interned1506:
  %t6589 = phi i64 [ %t6586, %argok1504 ], [ %t6588, %intern1505 ]
  %t6590 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6590)
  %t6591 = and i64 %t6590, -8
  %t6592 = inttoptr i64 %t6591 to ptr
  %t6593 = load i64, ptr %t6592
  %t6594 = inttoptr i64 %t6593 to ptr
  %t6595 = call fastcc i64%t6594(i64 %t6590, i64 4, i64 %t6589, i64 %t6579, i64 %t6585, i64 %t6573, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6596 = load i64, ptr @.sym.slot.438
  %t6597 = icmp eq i64 %t6596, 0
  br i1 %t6597, label %intern1507, label %interned1508
intern1507:
  %t6598 = call i64 @rt_intern(ptr @.str.sym.437)
  store i64 %t6598, ptr @.sym.slot.438
  br label %interned1508
interned1508:
  %t6599 = phi i64 [ %t6596, %interned1506 ], [ %t6598, %intern1507 ]
  %t6600 = or i64 %t6585, %t6579
  %t6601 = and i64 %t6600, 7
  %t6602 = icmp eq i64 %t6601, 0
  br i1 %t6602, label %fixfast1509, label %fixslow1510
fixfast1509:
  %t6603 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6585, i64 %t6579)
  %t6604 = extractvalue {i64, i1} %t6603, 0
  %t6605 = extractvalue {i64, i1} %t6603, 1
  br i1 %t6605, label %fixslow1510, label %fixmerge1511
fixslow1510:
  %t6606 = call i64 @rt_sub(i64 %t6585, i64 %t6579)
  br label %fixmerge1511
fixmerge1511:
  %t6607 = phi i64 [ %t6604, %fixfast1509 ], [ %t6606, %fixslow1510 ]
  %t6608 = or i64 %a1, %t6607
  %t6609 = and i64 %t6608, 7
  %t6610 = icmp eq i64 %t6609, 0
  br i1 %t6610, label %fixfast1512, label %fixslow1513
fixfast1512:
  %t6611 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6607)
  %t6612 = extractvalue {i64, i1} %t6611, 0
  %t6613 = extractvalue {i64, i1} %t6611, 1
  br i1 %t6613, label %fixslow1513, label %fixmerge1514
fixslow1513:
  %t6614 = call i64 @rt_add(i64 %a1, i64 %t6607)
  br label %fixmerge1514
fixmerge1514:
  %t6615 = phi i64 [ %t6612, %fixfast1512 ], [ %t6614, %fixslow1513 ]
  %t6616 = call i64 @rt_bytevector_length(i64 %a0)
  %t6617 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6617)
  %t6618 = and i64 %t6617, -8
  %t6619 = inttoptr i64 %t6618 to ptr
  %t6620 = load i64, ptr %t6619
  %t6621 = inttoptr i64 %t6620 to ptr
  %t6622 = call fastcc i64%t6621(i64 %t6617, i64 4, i64 %t6599, i64 %a1, i64 %t6615, i64 %t6616, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6623 = ptrtoint ptr @.str.obj.440 to i64
  %t6624 = or i64 %t6623, 7
  %t6625 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t6625)
  %t6626 = and i64 %t6625, -8
  %t6627 = inttoptr i64 %t6626 to ptr
  %t6628 = load i64, ptr %t6627
  %t6629 = inttoptr i64 %t6628 to ptr
  %t6630 = call fastcc i64%t6629(i64 %t6625, i64 4, i64 %t6624, i64 %a0, i64 %t6579, i64 %t6585, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6631 = or i64 %t6579, %a1
  %t6632 = and i64 %t6631, 7
  %t6633 = icmp eq i64 %t6632, 0
  br i1 %t6633, label %fixfast1515, label %fixslow1516
fixfast1515:
  %t6634 = icmp slt i64 %t6579, %a1
  %t6635 = select i1 %t6634, i64 257, i64 1
  br label %fixmerge1517
fixslow1516:
  %t6636 = call i64 @rt_lt(i64 %t6579, i64 %a1)
  br label %fixmerge1517
fixmerge1517:
  %t6637 = phi i64 [ %t6635, %fixfast1515 ], [ %t6636, %fixslow1516 ]
  %t6638 = icmp ne i64 %t6637, 1
  br i1 %t6638, label %then1518, label %else1519
then1518:
  %t6639 = call ptr @rt_alloc_words(i64 6)
  %t6640 = ptrtoint ptr %t6639 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1144" to i64), ptr %t6639
  %t6641 = or i64 %t6640, 4
  %t6642 = getelementptr i64, ptr %t6639, i64 1
  store i64 %a0, ptr %t6642
  %t6643 = getelementptr i64, ptr %t6639, i64 2
  store i64 %a1, ptr %t6643
  %t6644 = getelementptr i64, ptr %t6639, i64 3
  store i64 %a2, ptr %t6644
  %t6645 = getelementptr i64, ptr %t6639, i64 4
  store i64 %t6579, ptr %t6645
  %t6646 = getelementptr i64, ptr %t6639, i64 5
  store i64 %t6641, ptr %t6646
  %t6647 = or i64 %t6585, %t6579
  %t6648 = and i64 %t6647, 7
  %t6649 = icmp eq i64 %t6648, 0
  br i1 %t6649, label %fixfast1520, label %fixslow1521
fixfast1520:
  %t6650 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6585, i64 %t6579)
  %t6651 = extractvalue {i64, i1} %t6650, 0
  %t6652 = extractvalue {i64, i1} %t6650, 1
  br i1 %t6652, label %fixslow1521, label %fixmerge1522
fixslow1521:
  %t6653 = call i64 @rt_sub(i64 %t6585, i64 %t6579)
  br label %fixmerge1522
fixmerge1522:
  %t6654 = phi i64 [ %t6651, %fixfast1520 ], [ %t6653, %fixslow1521 ]
  %t6655 = or i64 %t6654, 8
  %t6656 = and i64 %t6655, 7
  %t6657 = icmp eq i64 %t6656, 0
  br i1 %t6657, label %fixfast1523, label %fixslow1524
fixfast1523:
  %t6658 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6654, i64 8)
  %t6659 = extractvalue {i64, i1} %t6658, 0
  %t6660 = extractvalue {i64, i1} %t6658, 1
  br i1 %t6660, label %fixslow1524, label %fixmerge1525
fixslow1524:
  %t6661 = call i64 @rt_sub(i64 %t6654, i64 8)
  br label %fixmerge1525
fixmerge1525:
  %t6662 = phi i64 [ %t6659, %fixfast1523 ], [ %t6661, %fixslow1524 ]
  %t6663 = musttail call fastcc i64 @"scheme.base:code_1144"(i64 %t6641, i64 1, i64 %t6662, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6663
else1519:
  %t6664 = call ptr @rt_alloc_words(i64 7)
  %t6665 = ptrtoint ptr %t6664 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1146" to i64), ptr %t6664
  %t6666 = or i64 %t6665, 4
  %t6667 = getelementptr i64, ptr %t6664, i64 1
  store i64 %t6585, ptr %t6667
  %t6668 = getelementptr i64, ptr %t6664, i64 2
  store i64 %t6579, ptr %t6668
  %t6669 = getelementptr i64, ptr %t6664, i64 3
  store i64 %a0, ptr %t6669
  %t6670 = getelementptr i64, ptr %t6664, i64 4
  store i64 %a1, ptr %t6670
  %t6671 = getelementptr i64, ptr %t6664, i64 5
  store i64 %a2, ptr %t6671
  %t6672 = getelementptr i64, ptr %t6664, i64 6
  store i64 %t6666, ptr %t6672
  %t6673 = musttail call fastcc i64 @"scheme.base:code_1146"(i64 %t6666, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6673
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6674 = call i64 @rt_bytevector_length(i64 %a2)
  %t6675 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6675)
  %t6676 = and i64 %t6675, -8
  %t6677 = inttoptr i64 %t6676 to ptr
  %t6678 = load i64, ptr %t6677
  %t6679 = inttoptr i64 %t6678 to ptr
  %t6680 = call fastcc i64%t6679(i64 %t6675, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6681 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6681)
  %t6682 = and i64 %t6681, -8
  %t6683 = inttoptr i64 %t6682 to ptr
  %t6684 = load i64, ptr %t6683
  %t6685 = inttoptr i64 %t6684 to ptr
  %t6686 = call fastcc i64%t6685(i64 %t6681, i64 2, i64 2, i64 %t6674, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6687 = load i64, ptr @.sym.slot.438
  %t6688 = icmp eq i64 %t6687, 0
  br i1 %t6688, label %intern1526, label %interned1527
intern1526:
  %t6689 = call i64 @rt_intern(ptr @.str.sym.437)
  store i64 %t6689, ptr @.sym.slot.438
  br label %interned1527
interned1527:
  %t6690 = phi i64 [ %t6687, %entry ], [ %t6689, %intern1526 ]
  %t6691 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6691)
  %t6692 = and i64 %t6691, -8
  %t6693 = inttoptr i64 %t6692 to ptr
  %t6694 = load i64, ptr %t6693
  %t6695 = inttoptr i64 %t6694 to ptr
  %t6696 = call fastcc i64%t6695(i64 %t6691, i64 4, i64 %t6690, i64 %t6680, i64 %t6686, i64 %t6674, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6697 = load i64, ptr @.sym.slot.438
  %t6698 = icmp eq i64 %t6697, 0
  br i1 %t6698, label %intern1528, label %interned1529
intern1528:
  %t6699 = call i64 @rt_intern(ptr @.str.sym.437)
  store i64 %t6699, ptr @.sym.slot.438
  br label %interned1529
interned1529:
  %t6700 = phi i64 [ %t6697, %interned1527 ], [ %t6699, %intern1528 ]
  %t6701 = or i64 %t6686, %t6680
  %t6702 = and i64 %t6701, 7
  %t6703 = icmp eq i64 %t6702, 0
  br i1 %t6703, label %fixfast1530, label %fixslow1531
fixfast1530:
  %t6704 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6686, i64 %t6680)
  %t6705 = extractvalue {i64, i1} %t6704, 0
  %t6706 = extractvalue {i64, i1} %t6704, 1
  br i1 %t6706, label %fixslow1531, label %fixmerge1532
fixslow1531:
  %t6707 = call i64 @rt_sub(i64 %t6686, i64 %t6680)
  br label %fixmerge1532
fixmerge1532:
  %t6708 = phi i64 [ %t6705, %fixfast1530 ], [ %t6707, %fixslow1531 ]
  %t6709 = or i64 %a1, %t6708
  %t6710 = and i64 %t6709, 7
  %t6711 = icmp eq i64 %t6710, 0
  br i1 %t6711, label %fixfast1533, label %fixslow1534
fixfast1533:
  %t6712 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6708)
  %t6713 = extractvalue {i64, i1} %t6712, 0
  %t6714 = extractvalue {i64, i1} %t6712, 1
  br i1 %t6714, label %fixslow1534, label %fixmerge1535
fixslow1534:
  %t6715 = call i64 @rt_add(i64 %a1, i64 %t6708)
  br label %fixmerge1535
fixmerge1535:
  %t6716 = phi i64 [ %t6713, %fixfast1533 ], [ %t6715, %fixslow1534 ]
  %t6717 = call i64 @rt_bytevector_length(i64 %a0)
  %t6718 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6718)
  %t6719 = and i64 %t6718, -8
  %t6720 = inttoptr i64 %t6719 to ptr
  %t6721 = load i64, ptr %t6720
  %t6722 = inttoptr i64 %t6721 to ptr
  %t6723 = call fastcc i64%t6722(i64 %t6718, i64 4, i64 %t6700, i64 %a1, i64 %t6716, i64 %t6717, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6724 = ptrtoint ptr @.str.obj.440 to i64
  %t6725 = or i64 %t6724, 7
  %t6726 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t6726)
  %t6727 = and i64 %t6726, -8
  %t6728 = inttoptr i64 %t6727 to ptr
  %t6729 = load i64, ptr %t6728
  %t6730 = inttoptr i64 %t6729 to ptr
  %t6731 = call fastcc i64%t6730(i64 %t6726, i64 4, i64 %t6725, i64 %a0, i64 %t6680, i64 %t6686, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6732 = or i64 %t6680, %a1
  %t6733 = and i64 %t6732, 7
  %t6734 = icmp eq i64 %t6733, 0
  br i1 %t6734, label %fixfast1536, label %fixslow1537
fixfast1536:
  %t6735 = icmp slt i64 %t6680, %a1
  %t6736 = select i1 %t6735, i64 257, i64 1
  br label %fixmerge1538
fixslow1537:
  %t6737 = call i64 @rt_lt(i64 %t6680, i64 %a1)
  br label %fixmerge1538
fixmerge1538:
  %t6738 = phi i64 [ %t6736, %fixfast1536 ], [ %t6737, %fixslow1537 ]
  %t6739 = icmp ne i64 %t6738, 1
  br i1 %t6739, label %then1539, label %else1540
then1539:
  %t6740 = call ptr @rt_alloc_words(i64 6)
  %t6741 = ptrtoint ptr %t6740 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1144" to i64), ptr %t6740
  %t6742 = or i64 %t6741, 4
  %t6743 = getelementptr i64, ptr %t6740, i64 1
  store i64 %a0, ptr %t6743
  %t6744 = getelementptr i64, ptr %t6740, i64 2
  store i64 %a1, ptr %t6744
  %t6745 = getelementptr i64, ptr %t6740, i64 3
  store i64 %a2, ptr %t6745
  %t6746 = getelementptr i64, ptr %t6740, i64 4
  store i64 %t6680, ptr %t6746
  %t6747 = getelementptr i64, ptr %t6740, i64 5
  store i64 %t6742, ptr %t6747
  %t6748 = or i64 %t6686, %t6680
  %t6749 = and i64 %t6748, 7
  %t6750 = icmp eq i64 %t6749, 0
  br i1 %t6750, label %fixfast1541, label %fixslow1542
fixfast1541:
  %t6751 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6686, i64 %t6680)
  %t6752 = extractvalue {i64, i1} %t6751, 0
  %t6753 = extractvalue {i64, i1} %t6751, 1
  br i1 %t6753, label %fixslow1542, label %fixmerge1543
fixslow1542:
  %t6754 = call i64 @rt_sub(i64 %t6686, i64 %t6680)
  br label %fixmerge1543
fixmerge1543:
  %t6755 = phi i64 [ %t6752, %fixfast1541 ], [ %t6754, %fixslow1542 ]
  %t6756 = or i64 %t6755, 8
  %t6757 = and i64 %t6756, 7
  %t6758 = icmp eq i64 %t6757, 0
  br i1 %t6758, label %fixfast1544, label %fixslow1545
fixfast1544:
  %t6759 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6755, i64 8)
  %t6760 = extractvalue {i64, i1} %t6759, 0
  %t6761 = extractvalue {i64, i1} %t6759, 1
  br i1 %t6761, label %fixslow1545, label %fixmerge1546
fixslow1545:
  %t6762 = call i64 @rt_sub(i64 %t6755, i64 8)
  br label %fixmerge1546
fixmerge1546:
  %t6763 = phi i64 [ %t6760, %fixfast1544 ], [ %t6762, %fixslow1545 ]
  %t6764 = musttail call fastcc i64 @"scheme.base:code_1144"(i64 %t6742, i64 1, i64 %t6763, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6764
else1540:
  %t6765 = call ptr @rt_alloc_words(i64 7)
  %t6766 = ptrtoint ptr %t6765 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1146" to i64), ptr %t6765
  %t6767 = or i64 %t6766, 4
  %t6768 = getelementptr i64, ptr %t6765, i64 1
  store i64 %t6686, ptr %t6768
  %t6769 = getelementptr i64, ptr %t6765, i64 2
  store i64 %t6680, ptr %t6769
  %t6770 = getelementptr i64, ptr %t6765, i64 3
  store i64 %a0, ptr %t6770
  %t6771 = getelementptr i64, ptr %t6765, i64 4
  store i64 %a1, ptr %t6771
  %t6772 = getelementptr i64, ptr %t6765, i64 5
  store i64 %a2, ptr %t6772
  %t6773 = getelementptr i64, ptr %t6765, i64 6
  store i64 %t6767, ptr %t6773
  %t6774 = musttail call fastcc i64 @"scheme.base:code_1146"(i64 %t6767, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6774
}

define fastcc i64 @"scheme.base:code_1162"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6778 = icmp eq i64 %argc, 1
  br i1 %t6778, label %argok1548, label %arityerr1547
arityerr1547:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.442)
  unreachable
argok1548:
  %t6779 = and i64 %self, -8
  %t6780 = inttoptr i64 %t6779 to ptr
  %t6781 = getelementptr i64, ptr %t6780, i64 1
  %t6782 = load i64, ptr %t6781
  %t6783 = or i64 %a0, %t6782
  %t6784 = and i64 %t6783, 7
  %t6785 = icmp eq i64 %t6784, 0
  br i1 %t6785, label %fixfast1549, label %fixslow1550
fixfast1549:
  %t6786 = icmp eq i64 %a0, %t6782
  %t6787 = select i1 %t6786, i64 257, i64 1
  br label %fixmerge1551
fixslow1550:
  %t6788 = call i64 @rt_num_eq(i64 %a0, i64 %t6782)
  br label %fixmerge1551
fixmerge1551:
  %t6789 = phi i64 [ %t6787, %fixfast1549 ], [ %t6788, %fixslow1550 ]
  %t6790 = icmp ne i64 %t6789, 1
  br i1 %t6790, label %then1552, label %else1553
then1552:
  %t6791 = and i64 %self, -8
  %t6792 = inttoptr i64 %t6791 to ptr
  %t6793 = getelementptr i64, ptr %t6792, i64 3
  %t6794 = load i64, ptr %t6793
  %t6795 = call i64 @rt_cdr(i64 %t6794)
  %t6796 = and i64 %self, -8
  %t6797 = inttoptr i64 %t6796 to ptr
  %t6798 = getelementptr i64, ptr %t6797, i64 4
  %t6799 = load i64, ptr %t6798
  %t6800 = and i64 %self, -8
  %t6801 = inttoptr i64 %t6800 to ptr
  %t6802 = getelementptr i64, ptr %t6801, i64 1
  %t6803 = load i64, ptr %t6802
  %t6804 = or i64 %t6799, %t6803
  %t6805 = and i64 %t6804, 7
  %t6806 = icmp eq i64 %t6805, 0
  br i1 %t6806, label %fixfast1554, label %fixslow1555
fixfast1554:
  %t6807 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6799, i64 %t6803)
  %t6808 = extractvalue {i64, i1} %t6807, 0
  %t6809 = extractvalue {i64, i1} %t6807, 1
  br i1 %t6809, label %fixslow1555, label %fixmerge1556
fixslow1555:
  %t6810 = call i64 @rt_add(i64 %t6799, i64 %t6803)
  br label %fixmerge1556
fixmerge1556:
  %t6811 = phi i64 [ %t6808, %fixfast1554 ], [ %t6810, %fixslow1555 ]
  %t6812 = and i64 %self, -8
  %t6813 = inttoptr i64 %t6812 to ptr
  %t6814 = getelementptr i64, ptr %t6813, i64 2
  %t6815 = load i64, ptr %t6814
  %t6816 = musttail call fastcc i64 @"scheme.base:code_1160"(i64 %t6815, i64 2, i64 %t6795, i64 %t6811, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6816
else1553:
  %t6817 = and i64 %self, -8
  %t6818 = inttoptr i64 %t6817 to ptr
  %t6819 = getelementptr i64, ptr %t6818, i64 5
  %t6820 = load i64, ptr %t6819
  %t6821 = and i64 %self, -8
  %t6822 = inttoptr i64 %t6821 to ptr
  %t6823 = getelementptr i64, ptr %t6822, i64 4
  %t6824 = load i64, ptr %t6823
  %t6825 = or i64 %t6824, %a0
  %t6826 = and i64 %t6825, 7
  %t6827 = icmp eq i64 %t6826, 0
  br i1 %t6827, label %fixfast1557, label %fixslow1558
fixfast1557:
  %t6828 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6824, i64 %a0)
  %t6829 = extractvalue {i64, i1} %t6828, 0
  %t6830 = extractvalue {i64, i1} %t6828, 1
  br i1 %t6830, label %fixslow1558, label %fixmerge1559
fixslow1558:
  %t6831 = call i64 @rt_add(i64 %t6824, i64 %a0)
  br label %fixmerge1559
fixmerge1559:
  %t6832 = phi i64 [ %t6829, %fixfast1557 ], [ %t6831, %fixslow1558 ]
  %t6833 = and i64 %self, -8
  %t6834 = inttoptr i64 %t6833 to ptr
  %t6835 = getelementptr i64, ptr %t6834, i64 6
  %t6836 = load i64, ptr %t6835
  %t6837 = call i64 @rt_bytevector_u8_ref(i64 %t6836, i64 %a0)
  %t6838 = call i64 @rt_bytevector_u8_set(i64 %t6820, i64 %t6832, i64 %t6837)
  %t6839 = or i64 %a0, 8
  %t6840 = and i64 %t6839, 7
  %t6841 = icmp eq i64 %t6840, 0
  br i1 %t6841, label %fixfast1560, label %fixslow1561
fixfast1560:
  %t6842 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6843 = extractvalue {i64, i1} %t6842, 0
  %t6844 = extractvalue {i64, i1} %t6842, 1
  br i1 %t6844, label %fixslow1561, label %fixmerge1562
fixslow1561:
  %t6845 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1562
fixmerge1562:
  %t6846 = phi i64 [ %t6843, %fixfast1560 ], [ %t6845, %fixslow1561 ]
  %t6847 = musttail call fastcc i64 @"scheme.base:code_1162"(i64 %self, i64 1, i64 %t6846, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6847
}

define fastcc i64 @"scheme.base:code_1160"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6848 = icmp eq i64 %argc, 2
  br i1 %t6848, label %argok1564, label %arityerr1563
arityerr1563:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.444)
  unreachable
argok1564:
  %t6849 = call i64 @rt_null_p(i64 %a0)
  %t6850 = icmp ne i64 %t6849, 1
  br i1 %t6850, label %then1565, label %else1566
then1565:
  %t6851 = and i64 %self, -8
  %t6852 = inttoptr i64 %t6851 to ptr
  %t6853 = getelementptr i64, ptr %t6852, i64 1
  %t6854 = load i64, ptr %t6853
  ret i64 %t6854
else1566:
  %t6855 = call i64 @rt_car(i64 %a0)
  %t6856 = call i64 @rt_bytevector_length(i64 %t6855)
  %t6857 = call ptr @rt_alloc_words(i64 8)
  %t6858 = ptrtoint ptr %t6857 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1162" to i64), ptr %t6857
  %t6859 = or i64 %t6858, 4
  %t6860 = getelementptr i64, ptr %t6857, i64 1
  store i64 %t6856, ptr %t6860
  %t6861 = and i64 %self, -8
  %t6862 = inttoptr i64 %t6861 to ptr
  %t6863 = getelementptr i64, ptr %t6862, i64 2
  %t6864 = load i64, ptr %t6863
  %t6865 = getelementptr i64, ptr %t6857, i64 2
  store i64 %t6864, ptr %t6865
  %t6866 = getelementptr i64, ptr %t6857, i64 3
  store i64 %a0, ptr %t6866
  %t6867 = getelementptr i64, ptr %t6857, i64 4
  store i64 %a1, ptr %t6867
  %t6868 = and i64 %self, -8
  %t6869 = inttoptr i64 %t6868 to ptr
  %t6870 = getelementptr i64, ptr %t6869, i64 1
  %t6871 = load i64, ptr %t6870
  %t6872 = getelementptr i64, ptr %t6857, i64 5
  store i64 %t6871, ptr %t6872
  %t6873 = getelementptr i64, ptr %t6857, i64 6
  store i64 %t6855, ptr %t6873
  %t6874 = getelementptr i64, ptr %t6857, i64 7
  store i64 %t6859, ptr %t6874
  %t6875 = musttail call fastcc i64 @"scheme.base:code_1162"(i64 %t6859, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6875
}

define fastcc i64 @"scheme.base:code:bytevector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t6876 = icmp sge i64 %argc, 0
  br i1 %t6876, label %argok1568, label %arityerr1567
arityerr1567:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.446)
  unreachable
argok1568:
  %t6877 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t6877
  %t6878 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t6878
  %t6879 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t6879
  %t6880 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t6880
  %t6881 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t6881
  %t6882 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t6882
  %t6883 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t6883
  %t6884 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t6884
  %t6885 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t6886 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6886)
  %t6887 = and i64 %t6886, -8
  %t6888 = inttoptr i64 %t6887 to ptr
  %t6889 = load i64, ptr %t6888
  %t6890 = inttoptr i64 %t6889 to ptr
  %t6891 = call fastcc i64%t6890(i64 %t6886, i64 1, i64 %t6885, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6892 = call i64 @rt_make_bytevector(i64 %t6891, i64 0)
  %t6893 = call ptr @rt_alloc_words(i64 3)
  %t6894 = ptrtoint ptr %t6893 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1160" to i64), ptr %t6893
  %t6895 = or i64 %t6894, 4
  %t6896 = getelementptr i64, ptr %t6893, i64 1
  store i64 %t6892, ptr %t6896
  %t6897 = getelementptr i64, ptr %t6893, i64 2
  store i64 %t6895, ptr %t6897
  %t6898 = musttail call fastcc i64 @"scheme.base:code_1160"(i64 %t6895, i64 2, i64 %t6885, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6898
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6899 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6899)
  %t6900 = and i64 %t6899, -8
  %t6901 = inttoptr i64 %t6900 to ptr
  %t6902 = load i64, ptr %t6901
  %t6903 = inttoptr i64 %t6902 to ptr
  %t6904 = call fastcc i64%t6903(i64 %t6899, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6905 = call i64 @rt_make_bytevector(i64 %t6904, i64 0)
  %t6906 = call ptr @rt_alloc_words(i64 3)
  %t6907 = ptrtoint ptr %t6906 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1160" to i64), ptr %t6906
  %t6908 = or i64 %t6907, 4
  %t6909 = getelementptr i64, ptr %t6906, i64 1
  store i64 %t6905, ptr %t6909
  %t6910 = getelementptr i64, ptr %t6906, i64 2
  store i64 %t6908, ptr %t6910
  %t6911 = musttail call fastcc i64 @"scheme.base:code_1160"(i64 %t6908, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6911
}

define fastcc i64 @"scheme.base:code:bv-total"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6915 = icmp eq i64 %argc, 1
  br i1 %t6915, label %argok1570, label %arityerr1569
arityerr1569:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.448)
  unreachable
argok1570:
  %t6916 = call i64 @rt_null_p(i64 %a0)
  %t6917 = icmp ne i64 %t6916, 1
  br i1 %t6917, label %then1571, label %else1572
then1571:
  ret i64 0
else1572:
  %t6918 = call i64 @rt_car(i64 %a0)
  %t6919 = call i64 @rt_bytevector_length(i64 %t6918)
  %t6920 = call i64 @rt_cdr(i64 %a0)
  %t6921 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6921)
  %t6922 = and i64 %t6921, -8
  %t6923 = inttoptr i64 %t6922 to ptr
  %t6924 = load i64, ptr %t6923
  %t6925 = inttoptr i64 %t6924 to ptr
  %t6926 = call fastcc i64%t6925(i64 %t6921, i64 1, i64 %t6920, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6927 = or i64 %t6919, %t6926
  %t6928 = and i64 %t6927, 7
  %t6929 = icmp eq i64 %t6928, 0
  br i1 %t6929, label %fixfast1573, label %fixslow1574
fixfast1573:
  %t6930 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6919, i64 %t6926)
  %t6931 = extractvalue {i64, i1} %t6930, 0
  %t6932 = extractvalue {i64, i1} %t6930, 1
  br i1 %t6932, label %fixslow1574, label %fixmerge1575
fixslow1574:
  %t6933 = call i64 @rt_add(i64 %t6919, i64 %t6926)
  br label %fixmerge1575
fixmerge1575:
  %t6934 = phi i64 [ %t6931, %fixfast1573 ], [ %t6933, %fixslow1574 ]
  ret i64 %t6934
}

define fastcc i64 @"scheme.base:code:rationalize"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6939 = icmp eq i64 %argc, 2
  br i1 %t6939, label %argok1577, label %arityerr1576
arityerr1576:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.450)
  unreachable
argok1577:
  %t6940 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t6940)
  %t6941 = and i64 %t6940, -8
  %t6942 = inttoptr i64 %t6941 to ptr
  %t6943 = load i64, ptr %t6942
  %t6944 = inttoptr i64 %t6943 to ptr
  %t6945 = call fastcc i64%t6944(i64 %t6940, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6946 = or i64 %a0, %t6945
  %t6947 = and i64 %t6946, 7
  %t6948 = icmp eq i64 %t6947, 0
  br i1 %t6948, label %fixfast1578, label %fixslow1579
fixfast1578:
  %t6949 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t6945)
  %t6950 = extractvalue {i64, i1} %t6949, 0
  %t6951 = extractvalue {i64, i1} %t6949, 1
  br i1 %t6951, label %fixslow1579, label %fixmerge1580
fixslow1579:
  %t6952 = call i64 @rt_sub(i64 %a0, i64 %t6945)
  br label %fixmerge1580
fixmerge1580:
  %t6953 = phi i64 [ %t6950, %fixfast1578 ], [ %t6952, %fixslow1579 ]
  %t6954 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t6954)
  %t6955 = and i64 %t6954, -8
  %t6956 = inttoptr i64 %t6955 to ptr
  %t6957 = load i64, ptr %t6956
  %t6958 = inttoptr i64 %t6957 to ptr
  %t6959 = call fastcc i64%t6958(i64 %t6954, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6960 = or i64 %a0, %t6959
  %t6961 = and i64 %t6960, 7
  %t6962 = icmp eq i64 %t6961, 0
  br i1 %t6962, label %fixfast1581, label %fixslow1582
fixfast1581:
  %t6963 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 %t6959)
  %t6964 = extractvalue {i64, i1} %t6963, 0
  %t6965 = extractvalue {i64, i1} %t6963, 1
  br i1 %t6965, label %fixslow1582, label %fixmerge1583
fixslow1582:
  %t6966 = call i64 @rt_add(i64 %a0, i64 %t6959)
  br label %fixmerge1583
fixmerge1583:
  %t6967 = phi i64 [ %t6964, %fixfast1581 ], [ %t6966, %fixslow1582 ]
  %t6968 = call i64 @rt_exact_p(i64 %a0)
  %t6969 = icmp ne i64 %t6968, 1
  br i1 %t6969, label %then1584, label %else1585
then1584:
  %t6970 = call i64 @rt_exact_p(i64 %a1)
  br label %merge1586
else1585:
  br label %merge1586
merge1586:
  %t6971 = phi i64 [ %t6970, %then1584 ], [ 1, %else1585 ]
  %t6972 = icmp ne i64 %t6971, 1
  br i1 %t6972, label %then1587, label %else1588
then1587:
  %t6973 = load i64, ptr @"scheme.base:rat-exact"
  call void @rt_check_callable(i64 %t6973)
  %t6974 = and i64 %t6973, -8
  %t6975 = inttoptr i64 %t6974 to ptr
  %t6976 = load i64, ptr %t6975
  %t6977 = inttoptr i64 %t6976 to ptr
  %t6978 = musttail call fastcc i64 %t6977(i64 %t6973, i64 2, i64 %t6953, i64 %t6967, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6978
else1588:
  %t6979 = call i64 @rt_exact_to_inexact(i64 %t6953)
  %t6980 = call i64 @rt_exact_to_inexact(i64 %t6967)
  %t6981 = load i64, ptr @"scheme.base:rat-inexact"
  call void @rt_check_callable(i64 %t6981)
  %t6982 = and i64 %t6981, -8
  %t6983 = inttoptr i64 %t6982 to ptr
  %t6984 = load i64, ptr %t6983
  %t6985 = inttoptr i64 %t6984 to ptr
  %t6986 = musttail call fastcc i64 %t6985(i64 %t6981, i64 2, i64 %t6979, i64 %t6980, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6986
}

define fastcc i64 @"scheme.base:code:rat-exact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6990 = icmp eq i64 %argc, 2
  br i1 %t6990, label %argok1590, label %arityerr1589
arityerr1589:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.452)
  unreachable
argok1590:
  %t6991 = or i64 %a0, 0
  %t6992 = and i64 %t6991, 7
  %t6993 = icmp eq i64 %t6992, 0
  br i1 %t6993, label %fixfast1591, label %fixslow1592
fixfast1591:
  %t6994 = icmp slt i64 %a0, 0
  %t6995 = select i1 %t6994, i64 257, i64 1
  br label %fixmerge1593
fixslow1592:
  %t6996 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1593
fixmerge1593:
  %t6997 = phi i64 [ %t6995, %fixfast1591 ], [ %t6996, %fixslow1592 ]
  %t6998 = icmp ne i64 %t6997, 1
  br i1 %t6998, label %then1594, label %else1595
then1594:
  br label %merge1596
else1595:
  %t6999 = or i64 %a0, 0
  %t7000 = and i64 %t6999, 7
  %t7001 = icmp eq i64 %t7000, 0
  br i1 %t7001, label %fixfast1597, label %fixslow1598
fixfast1597:
  %t7002 = icmp eq i64 %a0, 0
  %t7003 = select i1 %t7002, i64 257, i64 1
  br label %fixmerge1599
fixslow1598:
  %t7004 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge1599
fixmerge1599:
  %t7005 = phi i64 [ %t7003, %fixfast1597 ], [ %t7004, %fixslow1598 ]
  br label %merge1596
merge1596:
  %t7006 = phi i64 [ 257, %then1594 ], [ %t7005, %fixmerge1599 ]
  %t7007 = icmp ne i64 %t7006, 1
  br i1 %t7007, label %then1600, label %else1601
then1600:
  %t7008 = or i64 0, %a1
  %t7009 = and i64 %t7008, 7
  %t7010 = icmp eq i64 %t7009, 0
  br i1 %t7010, label %fixfast1603, label %fixslow1604
fixfast1603:
  %t7011 = icmp slt i64 0, %a1
  %t7012 = select i1 %t7011, i64 257, i64 1
  br label %fixmerge1605
fixslow1604:
  %t7013 = call i64 @rt_lt(i64 0, i64 %a1)
  br label %fixmerge1605
fixmerge1605:
  %t7014 = phi i64 [ %t7012, %fixfast1603 ], [ %t7013, %fixslow1604 ]
  %t7015 = icmp ne i64 %t7014, 1
  br i1 %t7015, label %then1606, label %else1607
then1606:
  br label %merge1608
else1607:
  %t7016 = or i64 0, %a1
  %t7017 = and i64 %t7016, 7
  %t7018 = icmp eq i64 %t7017, 0
  br i1 %t7018, label %fixfast1609, label %fixslow1610
fixfast1609:
  %t7019 = icmp eq i64 0, %a1
  %t7020 = select i1 %t7019, i64 257, i64 1
  br label %fixmerge1611
fixslow1610:
  %t7021 = call i64 @rt_num_eq(i64 0, i64 %a1)
  br label %fixmerge1611
fixmerge1611:
  %t7022 = phi i64 [ %t7020, %fixfast1609 ], [ %t7021, %fixslow1610 ]
  br label %merge1608
merge1608:
  %t7023 = phi i64 [ 257, %then1606 ], [ %t7022, %fixmerge1611 ]
  br label %merge1602
else1601:
  br label %merge1602
merge1602:
  %t7024 = phi i64 [ %t7023, %merge1608 ], [ 1, %else1601 ]
  %t7025 = icmp ne i64 %t7024, 1
  br i1 %t7025, label %then1612, label %else1613
then1612:
  ret i64 0
else1613:
  %t7026 = or i64 0, %a0
  %t7027 = and i64 %t7026, 7
  %t7028 = icmp eq i64 %t7027, 0
  br i1 %t7028, label %fixfast1614, label %fixslow1615
fixfast1614:
  %t7029 = icmp slt i64 0, %a0
  %t7030 = select i1 %t7029, i64 257, i64 1
  br label %fixmerge1616
fixslow1615:
  %t7031 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge1616
fixmerge1616:
  %t7032 = phi i64 [ %t7030, %fixfast1614 ], [ %t7031, %fixslow1615 ]
  %t7033 = icmp ne i64 %t7032, 1
  br i1 %t7033, label %then1617, label %else1618
then1617:
  %t7034 = load i64, ptr @"scheme.base:rat-ceil"
  call void @rt_check_callable(i64 %t7034)
  %t7035 = and i64 %t7034, -8
  %t7036 = inttoptr i64 %t7035 to ptr
  %t7037 = load i64, ptr %t7036
  %t7038 = inttoptr i64 %t7037 to ptr
  %t7039 = call fastcc i64%t7038(i64 %t7034, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7040 = or i64 %t7039, %a1
  %t7041 = and i64 %t7040, 7
  %t7042 = icmp eq i64 %t7041, 0
  br i1 %t7042, label %fixfast1619, label %fixslow1620
fixfast1619:
  %t7043 = icmp slt i64 %t7039, %a1
  %t7044 = select i1 %t7043, i64 257, i64 1
  br label %fixmerge1621
fixslow1620:
  %t7045 = call i64 @rt_lt(i64 %t7039, i64 %a1)
  br label %fixmerge1621
fixmerge1621:
  %t7046 = phi i64 [ %t7044, %fixfast1619 ], [ %t7045, %fixslow1620 ]
  %t7047 = icmp ne i64 %t7046, 1
  br i1 %t7047, label %then1622, label %else1623
then1622:
  br label %merge1624
else1623:
  %t7048 = or i64 %t7039, %a1
  %t7049 = and i64 %t7048, 7
  %t7050 = icmp eq i64 %t7049, 0
  br i1 %t7050, label %fixfast1625, label %fixslow1626
fixfast1625:
  %t7051 = icmp eq i64 %t7039, %a1
  %t7052 = select i1 %t7051, i64 257, i64 1
  br label %fixmerge1627
fixslow1626:
  %t7053 = call i64 @rt_num_eq(i64 %t7039, i64 %a1)
  br label %fixmerge1627
fixmerge1627:
  %t7054 = phi i64 [ %t7052, %fixfast1625 ], [ %t7053, %fixslow1626 ]
  br label %merge1624
merge1624:
  %t7055 = phi i64 [ 257, %then1622 ], [ %t7054, %fixmerge1627 ]
  %t7056 = icmp ne i64 %t7055, 1
  br i1 %t7056, label %then1628, label %else1629
then1628:
  %t7057 = load i64, ptr @"scheme.base:rat-ceil"
  call void @rt_check_callable(i64 %t7057)
  %t7058 = and i64 %t7057, -8
  %t7059 = inttoptr i64 %t7058 to ptr
  %t7060 = load i64, ptr %t7059
  %t7061 = inttoptr i64 %t7060 to ptr
  %t7062 = musttail call fastcc i64 %t7061(i64 %t7057, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7062
else1629:
  %t7063 = ptrtoint ptr @.str.obj.454 to i64
  %t7064 = or i64 %t7063, 7
  %t7065 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7065)
  %t7066 = and i64 %t7065, -8
  %t7067 = inttoptr i64 %t7066 to ptr
  %t7068 = load i64, ptr %t7067
  %t7069 = inttoptr i64 %t7068 to ptr
  %t7070 = musttail call fastcc i64 %t7069(i64 %t7065, i64 3, i64 %t7064, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7070
else1618:
  %t7071 = load i64, ptr @"scheme.base:rat-floor"
  call void @rt_check_callable(i64 %t7071)
  %t7072 = and i64 %t7071, -8
  %t7073 = inttoptr i64 %t7072 to ptr
  %t7074 = load i64, ptr %t7073
  %t7075 = inttoptr i64 %t7074 to ptr
  %t7076 = call fastcc i64%t7075(i64 %t7071, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7077 = or i64 %a0, %t7076
  %t7078 = and i64 %t7077, 7
  %t7079 = icmp eq i64 %t7078, 0
  br i1 %t7079, label %fixfast1630, label %fixslow1631
fixfast1630:
  %t7080 = icmp slt i64 %a0, %t7076
  %t7081 = select i1 %t7080, i64 257, i64 1
  br label %fixmerge1632
fixslow1631:
  %t7082 = call i64 @rt_lt(i64 %a0, i64 %t7076)
  br label %fixmerge1632
fixmerge1632:
  %t7083 = phi i64 [ %t7081, %fixfast1630 ], [ %t7082, %fixslow1631 ]
  %t7084 = icmp ne i64 %t7083, 1
  br i1 %t7084, label %then1633, label %else1634
then1633:
  br label %merge1635
else1634:
  %t7085 = or i64 %a0, %t7076
  %t7086 = and i64 %t7085, 7
  %t7087 = icmp eq i64 %t7086, 0
  br i1 %t7087, label %fixfast1636, label %fixslow1637
fixfast1636:
  %t7088 = icmp eq i64 %a0, %t7076
  %t7089 = select i1 %t7088, i64 257, i64 1
  br label %fixmerge1638
fixslow1637:
  %t7090 = call i64 @rt_num_eq(i64 %a0, i64 %t7076)
  br label %fixmerge1638
fixmerge1638:
  %t7091 = phi i64 [ %t7089, %fixfast1636 ], [ %t7090, %fixslow1637 ]
  br label %merge1635
merge1635:
  %t7092 = phi i64 [ 257, %then1633 ], [ %t7091, %fixmerge1638 ]
  %t7093 = icmp ne i64 %t7092, 1
  br i1 %t7093, label %then1639, label %else1640
then1639:
  %t7094 = load i64, ptr @"scheme.base:rat-floor"
  call void @rt_check_callable(i64 %t7094)
  %t7095 = and i64 %t7094, -8
  %t7096 = inttoptr i64 %t7095 to ptr
  %t7097 = load i64, ptr %t7096
  %t7098 = inttoptr i64 %t7097 to ptr
  %t7099 = musttail call fastcc i64 %t7098(i64 %t7094, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7099
else1640:
  %t7100 = ptrtoint ptr @.str.obj.454 to i64
  %t7101 = or i64 %t7100, 7
  %t7102 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7102)
  %t7103 = and i64 %t7102, -8
  %t7104 = inttoptr i64 %t7103 to ptr
  %t7105 = load i64, ptr %t7104
  %t7106 = inttoptr i64 %t7105 to ptr
  %t7107 = musttail call fastcc i64 %t7106(i64 %t7102, i64 3, i64 %t7101, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7107
}

define fastcc i64 @"scheme.base:code:rat-ceil"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7111 = icmp eq i64 %argc, 1
  br i1 %t7111, label %argok1642, label %arityerr1641
arityerr1641:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.456)
  unreachable
argok1642:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:rat-floor"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7115 = icmp eq i64 %argc, 1
  br i1 %t7115, label %argok1644, label %arityerr1643
arityerr1643:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.458)
  unreachable
argok1644:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_1200"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7119 = icmp eq i64 %argc, 1
  br i1 %t7119, label %argok1646, label %arityerr1645
arityerr1645:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.460)
  unreachable
argok1646:
  %t7120 = load i64, ptr @"scheme.base:rat-max-denom"
  %t7121 = or i64 %t7120, %a0
  %t7122 = and i64 %t7121, 7
  %t7123 = icmp eq i64 %t7122, 0
  br i1 %t7123, label %fixfast1647, label %fixslow1648
fixfast1647:
  %t7124 = icmp slt i64 %t7120, %a0
  %t7125 = select i1 %t7124, i64 257, i64 1
  br label %fixmerge1649
fixslow1648:
  %t7126 = call i64 @rt_lt(i64 %t7120, i64 %a0)
  br label %fixmerge1649
fixmerge1649:
  %t7127 = phi i64 [ %t7125, %fixfast1647 ], [ %t7126, %fixslow1648 ]
  %t7128 = icmp ne i64 %t7127, 1
  br i1 %t7128, label %then1650, label %else1651
then1650:
  %t7129 = ptrtoint ptr @.str.obj.462 to i64
  %t7130 = or i64 %t7129, 7
  %t7131 = and i64 %self, -8
  %t7132 = inttoptr i64 %t7131 to ptr
  %t7133 = getelementptr i64, ptr %t7132, i64 1
  %t7134 = load i64, ptr %t7133
  %t7135 = and i64 %self, -8
  %t7136 = inttoptr i64 %t7135 to ptr
  %t7137 = getelementptr i64, ptr %t7136, i64 2
  %t7138 = load i64, ptr %t7137
  %t7139 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7139)
  %t7140 = and i64 %t7139, -8
  %t7141 = inttoptr i64 %t7140 to ptr
  %t7142 = load i64, ptr %t7141
  %t7143 = inttoptr i64 %t7142 to ptr
  %t7144 = musttail call fastcc i64 %t7143(i64 %t7139, i64 3, i64 %t7130, i64 %t7134, i64 %t7138, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7144
else1651:
  %t7145 = and i64 %self, -8
  %t7146 = inttoptr i64 %t7145 to ptr
  %t7147 = getelementptr i64, ptr %t7146, i64 1
  %t7148 = load i64, ptr %t7147
  %t7149 = or i64 %t7148, %a0
  %t7150 = and i64 %t7149, 7
  %t7151 = icmp eq i64 %t7150, 0
  br i1 %t7151, label %fixfast1652, label %fixslow1653
fixfast1652:
  %t7152 = ashr i64 %t7148, 3
  %t7153 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t7152, i64 %a0)
  %t7154 = extractvalue {i64, i1} %t7153, 0
  %t7155 = extractvalue {i64, i1} %t7153, 1
  br i1 %t7155, label %fixslow1653, label %fixmerge1654
fixslow1653:
  %t7156 = call i64 @rt_mul(i64 %t7148, i64 %a0)
  br label %fixmerge1654
fixmerge1654:
  %t7157 = phi i64 [ %t7154, %fixfast1652 ], [ %t7156, %fixslow1653 ]
  %t7158 = and i64 %self, -8
  %t7159 = inttoptr i64 %t7158 to ptr
  %t7160 = getelementptr i64, ptr %t7159, i64 2
  %t7161 = load i64, ptr %t7160
  %t7162 = or i64 %t7161, %a0
  %t7163 = and i64 %t7162, 7
  %t7164 = icmp eq i64 %t7163, 0
  br i1 %t7164, label %fixfast1655, label %fixslow1656
fixfast1655:
  %t7165 = ashr i64 %t7161, 3
  %t7166 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t7165, i64 %a0)
  %t7167 = extractvalue {i64, i1} %t7166, 0
  %t7168 = extractvalue {i64, i1} %t7166, 1
  br i1 %t7168, label %fixslow1656, label %fixmerge1657
fixslow1656:
  %t7169 = call i64 @rt_mul(i64 %t7161, i64 %a0)
  br label %fixmerge1657
fixmerge1657:
  %t7170 = phi i64 [ %t7167, %fixfast1655 ], [ %t7169, %fixslow1656 ]
  %t7171 = load i64, ptr @"scheme.base:rat-num-in"
  call void @rt_check_callable(i64 %t7171)
  %t7172 = and i64 %t7171, -8
  %t7173 = inttoptr i64 %t7172 to ptr
  %t7174 = load i64, ptr %t7173
  %t7175 = inttoptr i64 %t7174 to ptr
  %t7176 = call fastcc i64%t7175(i64 %t7171, i64 2, i64 %t7157, i64 %t7170, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7177 = icmp ne i64 %t7176, 1
  br i1 %t7177, label %then1658, label %else1659
then1658:
  %t7178 = call i64 @rt_exact_to_inexact(i64 %t7176)
  %t7179 = call i64 @rt_exact_to_inexact(i64 %a0)
  %t7180 = call i64 @rt_div(i64 %t7178, i64 %t7179)
  ret i64 %t7180
else1659:
  %t7181 = or i64 %a0, 8
  %t7182 = and i64 %t7181, 7
  %t7183 = icmp eq i64 %t7182, 0
  br i1 %t7183, label %fixfast1660, label %fixslow1661
fixfast1660:
  %t7184 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7185 = extractvalue {i64, i1} %t7184, 0
  %t7186 = extractvalue {i64, i1} %t7184, 1
  br i1 %t7186, label %fixslow1661, label %fixmerge1662
fixslow1661:
  %t7187 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1662
fixmerge1662:
  %t7188 = phi i64 [ %t7185, %fixfast1660 ], [ %t7187, %fixslow1661 ]
  %t7189 = musttail call fastcc i64 @"scheme.base:code_1200"(i64 %self, i64 1, i64 %t7188, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7189
}

define fastcc i64 @"scheme.base:code:rat-inexact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7190 = icmp eq i64 %argc, 2
  br i1 %t7190, label %argok1664, label %arityerr1663
arityerr1663:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.464)
  unreachable
argok1664:
  %t7191 = ptrtoint ptr @.flo.465 to i64
  %t7192 = or i64 %t7191, 7
  %t7193 = or i64 %a0, %t7192
  %t7194 = and i64 %t7193, 7
  %t7195 = icmp eq i64 %t7194, 0
  br i1 %t7195, label %fixfast1665, label %fixslow1666
fixfast1665:
  %t7196 = icmp slt i64 %a0, %t7192
  %t7197 = select i1 %t7196, i64 257, i64 1
  br label %fixmerge1667
fixslow1666:
  %t7198 = call i64 @rt_lt(i64 %a0, i64 %t7192)
  br label %fixmerge1667
fixmerge1667:
  %t7199 = phi i64 [ %t7197, %fixfast1665 ], [ %t7198, %fixslow1666 ]
  %t7200 = icmp ne i64 %t7199, 1
  br i1 %t7200, label %then1668, label %else1669
then1668:
  br label %merge1670
else1669:
  %t7201 = or i64 %a0, %t7192
  %t7202 = and i64 %t7201, 7
  %t7203 = icmp eq i64 %t7202, 0
  br i1 %t7203, label %fixfast1671, label %fixslow1672
fixfast1671:
  %t7204 = icmp eq i64 %a0, %t7192
  %t7205 = select i1 %t7204, i64 257, i64 1
  br label %fixmerge1673
fixslow1672:
  %t7206 = call i64 @rt_num_eq(i64 %a0, i64 %t7192)
  br label %fixmerge1673
fixmerge1673:
  %t7207 = phi i64 [ %t7205, %fixfast1671 ], [ %t7206, %fixslow1672 ]
  br label %merge1670
merge1670:
  %t7208 = phi i64 [ 257, %then1668 ], [ %t7207, %fixmerge1673 ]
  %t7209 = icmp ne i64 %t7208, 1
  br i1 %t7209, label %then1674, label %else1675
then1674:
  %t7210 = ptrtoint ptr @.flo.465 to i64
  %t7211 = or i64 %t7210, 7
  %t7212 = or i64 %t7211, %a1
  %t7213 = and i64 %t7212, 7
  %t7214 = icmp eq i64 %t7213, 0
  br i1 %t7214, label %fixfast1677, label %fixslow1678
fixfast1677:
  %t7215 = icmp slt i64 %t7211, %a1
  %t7216 = select i1 %t7215, i64 257, i64 1
  br label %fixmerge1679
fixslow1678:
  %t7217 = call i64 @rt_lt(i64 %t7211, i64 %a1)
  br label %fixmerge1679
fixmerge1679:
  %t7218 = phi i64 [ %t7216, %fixfast1677 ], [ %t7217, %fixslow1678 ]
  %t7219 = icmp ne i64 %t7218, 1
  br i1 %t7219, label %then1680, label %else1681
then1680:
  br label %merge1682
else1681:
  %t7220 = or i64 %t7211, %a1
  %t7221 = and i64 %t7220, 7
  %t7222 = icmp eq i64 %t7221, 0
  br i1 %t7222, label %fixfast1683, label %fixslow1684
fixfast1683:
  %t7223 = icmp eq i64 %t7211, %a1
  %t7224 = select i1 %t7223, i64 257, i64 1
  br label %fixmerge1685
fixslow1684:
  %t7225 = call i64 @rt_num_eq(i64 %t7211, i64 %a1)
  br label %fixmerge1685
fixmerge1685:
  %t7226 = phi i64 [ %t7224, %fixfast1683 ], [ %t7225, %fixslow1684 ]
  br label %merge1682
merge1682:
  %t7227 = phi i64 [ 257, %then1680 ], [ %t7226, %fixmerge1685 ]
  br label %merge1676
else1675:
  br label %merge1676
merge1676:
  %t7228 = phi i64 [ %t7227, %merge1682 ], [ 1, %else1675 ]
  %t7229 = icmp ne i64 %t7228, 1
  br i1 %t7229, label %then1686, label %else1687
then1686:
  %t7230 = ptrtoint ptr @.flo.465 to i64
  %t7231 = or i64 %t7230, 7
  ret i64 %t7231
else1687:
  %t7232 = call ptr @rt_alloc_words(i64 4)
  %t7233 = ptrtoint ptr %t7232 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1200" to i64), ptr %t7232
  %t7234 = or i64 %t7233, 4
  %t7235 = getelementptr i64, ptr %t7232, i64 1
  store i64 %a0, ptr %t7235
  %t7236 = getelementptr i64, ptr %t7232, i64 2
  store i64 %a1, ptr %t7236
  %t7237 = getelementptr i64, ptr %t7232, i64 3
  store i64 %t7234, ptr %t7237
  %t7238 = musttail call fastcc i64 @"scheme.base:code_1200"(i64 %t7234, i64 1, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7238
}

define fastcc i64 @"scheme.base:code:rat-num-in"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7242 = icmp eq i64 %argc, 2
  br i1 %t7242, label %argok1689, label %arityerr1688
arityerr1688:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.467)
  unreachable
argok1689:
  %t7243 = load i64, ptr @"scheme.base:rat-ceil-flo"
  call void @rt_check_callable(i64 %t7243)
  %t7244 = and i64 %t7243, -8
  %t7245 = inttoptr i64 %t7244 to ptr
  %t7246 = load i64, ptr %t7245
  %t7247 = inttoptr i64 %t7246 to ptr
  %t7248 = call fastcc i64%t7247(i64 %t7243, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7249 = call i64 @rt_exact_to_inexact(i64 %t7248)
  %t7250 = or i64 %t7249, %a1
  %t7251 = and i64 %t7250, 7
  %t7252 = icmp eq i64 %t7251, 0
  br i1 %t7252, label %fixfast1690, label %fixslow1691
fixfast1690:
  %t7253 = icmp slt i64 %t7249, %a1
  %t7254 = select i1 %t7253, i64 257, i64 1
  br label %fixmerge1692
fixslow1691:
  %t7255 = call i64 @rt_lt(i64 %t7249, i64 %a1)
  br label %fixmerge1692
fixmerge1692:
  %t7256 = phi i64 [ %t7254, %fixfast1690 ], [ %t7255, %fixslow1691 ]
  %t7257 = icmp ne i64 %t7256, 1
  br i1 %t7257, label %then1693, label %else1694
then1693:
  br label %merge1695
else1694:
  %t7258 = or i64 %t7249, %a1
  %t7259 = and i64 %t7258, 7
  %t7260 = icmp eq i64 %t7259, 0
  br i1 %t7260, label %fixfast1696, label %fixslow1697
fixfast1696:
  %t7261 = icmp eq i64 %t7249, %a1
  %t7262 = select i1 %t7261, i64 257, i64 1
  br label %fixmerge1698
fixslow1697:
  %t7263 = call i64 @rt_num_eq(i64 %t7249, i64 %a1)
  br label %fixmerge1698
fixmerge1698:
  %t7264 = phi i64 [ %t7262, %fixfast1696 ], [ %t7263, %fixslow1697 ]
  br label %merge1695
merge1695:
  %t7265 = phi i64 [ 257, %then1693 ], [ %t7264, %fixmerge1698 ]
  %t7266 = icmp ne i64 %t7265, 1
  br i1 %t7266, label %then1699, label %else1700
then1699:
  ret i64 %t7248
else1700:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:rat-ceil-flo"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7270 = icmp eq i64 %argc, 1
  br i1 %t7270, label %argok1702, label %arityerr1701
arityerr1701:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.469)
  unreachable
argok1702:
  %t7271 = load i64, ptr @"scheme.base:floor"
  call void @rt_check_callable(i64 %t7271)
  %t7272 = and i64 %t7271, -8
  %t7273 = inttoptr i64 %t7272 to ptr
  %t7274 = load i64, ptr %t7273
  %t7275 = inttoptr i64 %t7274 to ptr
  %t7276 = call fastcc i64%t7275(i64 %t7271, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7277 = call i64 @rt_inexact_to_exact(i64 %t7276)
  %t7278 = call i64 @rt_exact_to_inexact(i64 %t7277)
  %t7279 = or i64 %t7278, %a0
  %t7280 = and i64 %t7279, 7
  %t7281 = icmp eq i64 %t7280, 0
  br i1 %t7281, label %fixfast1703, label %fixslow1704
fixfast1703:
  %t7282 = icmp slt i64 %t7278, %a0
  %t7283 = select i1 %t7282, i64 257, i64 1
  br label %fixmerge1705
fixslow1704:
  %t7284 = call i64 @rt_lt(i64 %t7278, i64 %a0)
  br label %fixmerge1705
fixmerge1705:
  %t7285 = phi i64 [ %t7283, %fixfast1703 ], [ %t7284, %fixslow1704 ]
  %t7286 = icmp ne i64 %t7285, 1
  br i1 %t7286, label %then1706, label %else1707
then1706:
  %t7287 = or i64 %t7277, 8
  %t7288 = and i64 %t7287, 7
  %t7289 = icmp eq i64 %t7288, 0
  br i1 %t7289, label %fixfast1708, label %fixslow1709
fixfast1708:
  %t7290 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7277, i64 8)
  %t7291 = extractvalue {i64, i1} %t7290, 0
  %t7292 = extractvalue {i64, i1} %t7290, 1
  br i1 %t7292, label %fixslow1709, label %fixmerge1710
fixslow1709:
  %t7293 = call i64 @rt_add(i64 %t7277, i64 8)
  br label %fixmerge1710
fixmerge1710:
  %t7294 = phi i64 [ %t7291, %fixfast1708 ], [ %t7293, %fixslow1709 ]
  ret i64 %t7294
else1707:
  ret i64 %t7277
}

define fastcc i64 @"scheme.base:code:values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t7298 = icmp sge i64 %argc, 0
  br i1 %t7298, label %argok1712, label %arityerr1711
arityerr1711:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.471)
  unreachable
argok1712:
  %t7299 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t7299
  %t7300 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t7300
  %t7301 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t7301
  %t7302 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t7302
  %t7303 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t7303
  %t7304 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t7304
  %t7305 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t7305
  %t7306 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t7306
  %t7307 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t7308 = call i64 @rt_pair_p(i64 %t7307)
  %t7309 = icmp ne i64 %t7308, 1
  br i1 %t7309, label %then1713, label %else1714
then1713:
  %t7310 = call i64 @rt_cdr(i64 %t7307)
  %t7311 = call i64 @rt_null_p(i64 %t7310)
  br label %merge1715
else1714:
  br label %merge1715
merge1715:
  %t7312 = phi i64 [ %t7311, %then1713 ], [ 1, %else1714 ]
  %t7313 = icmp ne i64 %t7312, 1
  br i1 %t7313, label %then1716, label %else1717
then1716:
  %t7314 = call i64 @rt_car(i64 %t7307)
  ret i64 %t7314
else1717:
  %t7315 = call i64 @rt_list_to_mv(i64 %t7307)
  ret i64 %t7315
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvalues"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7316 = call i64 @rt_pair_p(i64 2)
  %t7317 = icmp ne i64 %t7316, 1
  br i1 %t7317, label %then1718, label %else1719
then1718:
  %t7318 = call i64 @rt_cdr(i64 2)
  %t7319 = call i64 @rt_null_p(i64 %t7318)
  br label %merge1720
else1719:
  br label %merge1720
merge1720:
  %t7320 = phi i64 [ %t7319, %then1718 ], [ 1, %else1719 ]
  %t7321 = icmp ne i64 %t7320, 1
  br i1 %t7321, label %then1721, label %else1722
then1721:
  %t7322 = call i64 @rt_car(i64 2)
  ret i64 %t7322
else1722:
  %t7323 = call i64 @rt_list_to_mv(i64 2)
  ret i64 %t7323
}

define fastcc i64 @"scheme.base:code:call-with-values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7327 = icmp eq i64 %argc, 2
  br i1 %t7327, label %argok1724, label %arityerr1723
arityerr1723:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.473)
  unreachable
argok1724:
  call void @rt_check_callable(i64 %a0)
  %t7328 = and i64 %a0, -8
  %t7329 = inttoptr i64 %t7328 to ptr
  %t7330 = load i64, ptr %t7329
  %t7331 = inttoptr i64 %t7330 to ptr
  %t7332 = call fastcc i64%t7331(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7333 = call i64 @rt_mv_p(i64 %t7332)
  %t7334 = icmp ne i64 %t7333, 1
  br i1 %t7334, label %then1725, label %else1726
then1725:
  %t7335 = call i64 @rt_mv_to_list(i64 %t7332)
  call void @rt_check_callable(i64 %a1)
  %t7336 = and i64 %a1, -8
  %t7337 = inttoptr i64 %t7336 to ptr
  %t7338 = load i64, ptr %t7337
  %t7339 = inttoptr i64 %t7338 to ptr
  %t7340 = call i64 @rt_list_length(i64 %t7335)
  %t7341 = add i64 0, %t7340
  %t7342 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t7335, i64 8)
  %t7354 = getelementptr i64, ptr %t7342, i64 0
  %t7346 = load i64, ptr %t7354
  %t7355 = getelementptr i64, ptr %t7342, i64 1
  %t7347 = load i64, ptr %t7355
  %t7356 = getelementptr i64, ptr %t7342, i64 2
  %t7348 = load i64, ptr %t7356
  %t7357 = getelementptr i64, ptr %t7342, i64 3
  %t7349 = load i64, ptr %t7357
  %t7358 = getelementptr i64, ptr %t7342, i64 4
  %t7350 = load i64, ptr %t7358
  %t7359 = getelementptr i64, ptr %t7342, i64 5
  %t7351 = load i64, ptr %t7359
  %t7360 = getelementptr i64, ptr %t7342, i64 6
  %t7352 = load i64, ptr %t7360
  %t7361 = getelementptr i64, ptr %t7342, i64 7
  %t7353 = load i64, ptr %t7361
  %t7343 = icmp sgt i64 %t7341, 8
  %t7344 = getelementptr i64, ptr %t7342, i64 8
  %t7345 = select i1 %t7343, ptr %t7344, ptr null
  %t7362 = musttail call fastcc i64 %t7339(i64 %a1, i64 %t7341, i64 %t7346, i64 %t7347, i64 %t7348, i64 %t7349, i64 %t7350, i64 %t7351, i64 %t7352, i64 %t7353, ptr %t7345)
  ret i64 %t7362
else1726:
  call void @rt_check_callable(i64 %a1)
  %t7363 = and i64 %a1, -8
  %t7364 = inttoptr i64 %t7363 to ptr
  %t7365 = load i64, ptr %t7364
  %t7366 = inttoptr i64 %t7365 to ptr
  %t7367 = musttail call fastcc i64 %t7366(i64 %a1, i64 1, i64 %t7332, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7367
}

define fastcc i64 @"scheme.base:code_1273"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7371 = icmp eq i64 %argc, 3
  br i1 %t7371, label %argok1728, label %arityerr1727
arityerr1727:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.475)
  unreachable
argok1728:
  %t7372 = and i64 %self, -8
  %t7373 = inttoptr i64 %t7372 to ptr
  %t7374 = getelementptr i64, ptr %t7373, i64 1
  %t7375 = load i64, ptr %t7374
  %t7376 = or i64 %t7375, %a0
  %t7377 = and i64 %t7376, 7
  %t7378 = icmp eq i64 %t7377, 0
  br i1 %t7378, label %fixfast1729, label %fixslow1730
fixfast1729:
  %t7379 = icmp slt i64 %t7375, %a0
  %t7380 = select i1 %t7379, i64 257, i64 1
  br label %fixmerge1731
fixslow1730:
  %t7381 = call i64 @rt_lt(i64 %t7375, i64 %a0)
  br label %fixmerge1731
fixmerge1731:
  %t7382 = phi i64 [ %t7380, %fixfast1729 ], [ %t7381, %fixslow1730 ]
  %t7383 = icmp ne i64 %t7382, 1
  br i1 %t7383, label %then1732, label %else1733
then1732:
  br label %merge1734
else1733:
  %t7384 = or i64 %a0, %t7375
  %t7385 = and i64 %t7384, 7
  %t7386 = icmp eq i64 %t7385, 0
  br i1 %t7386, label %fixfast1735, label %fixslow1736
fixfast1735:
  %t7387 = icmp eq i64 %a0, %t7375
  %t7388 = select i1 %t7387, i64 257, i64 1
  br label %fixmerge1737
fixslow1736:
  %t7389 = call i64 @rt_num_eq(i64 %a0, i64 %t7375)
  br label %fixmerge1737
fixmerge1737:
  %t7390 = phi i64 [ %t7388, %fixfast1735 ], [ %t7389, %fixslow1736 ]
  br label %merge1734
merge1734:
  %t7391 = phi i64 [ 257, %then1732 ], [ %t7390, %fixmerge1737 ]
  %t7392 = icmp ne i64 %t7391, 1
  br i1 %t7392, label %then1738, label %else1739
then1738:
  %t7393 = and i64 %self, -8
  %t7394 = inttoptr i64 %t7393 to ptr
  %t7395 = getelementptr i64, ptr %t7394, i64 2
  %t7396 = load i64, ptr %t7395
  %t7397 = ptrtoint ptr @.str.obj.477 to i64
  %t7398 = or i64 %t7397, 7
  %t7399 = call i64 @rt_string_append(i64 %t7396, i64 %t7398)
  %t7400 = load i64, ptr @"scheme.base:number->string"
  call void @rt_check_callable(i64 %t7400)
  %t7401 = and i64 %t7400, -8
  %t7402 = inttoptr i64 %t7401 to ptr
  %t7403 = load i64, ptr %t7402
  %t7404 = inttoptr i64 %t7403 to ptr
  %t7405 = call fastcc i64%t7404(i64 %t7400, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7406 = call i64 @rt_string_append(i64 %t7399, i64 %t7405)
  %t7407 = ptrtoint ptr @.str.obj.477 to i64
  %t7408 = or i64 %t7407, 7
  %t7409 = call i64 @rt_string_append(i64 %t7406, i64 %t7408)
  %t7410 = and i64 %self, -8
  %t7411 = inttoptr i64 %t7410 to ptr
  %t7412 = getelementptr i64, ptr %t7411, i64 1
  %t7413 = load i64, ptr %t7412
  %t7414 = or i64 %t7413, %a2
  %t7415 = and i64 %t7414, 7
  %t7416 = icmp eq i64 %t7415, 0
  br i1 %t7416, label %fixfast1740, label %fixslow1741
fixfast1740:
  %t7417 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t7413, i64 %a2)
  %t7418 = extractvalue {i64, i1} %t7417, 0
  %t7419 = extractvalue {i64, i1} %t7417, 1
  br i1 %t7419, label %fixslow1741, label %fixmerge1742
fixslow1741:
  %t7420 = call i64 @rt_sub(i64 %t7413, i64 %a2)
  br label %fixmerge1742
fixmerge1742:
  %t7421 = phi i64 [ %t7418, %fixfast1740 ], [ %t7420, %fixslow1741 ]
  %t7422 = or i64 %t7421, 8
  %t7423 = and i64 %t7422, 7
  %t7424 = icmp eq i64 %t7423, 0
  br i1 %t7424, label %fixfast1743, label %fixslow1744
fixfast1743:
  %t7425 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7421, i64 8)
  %t7426 = extractvalue {i64, i1} %t7425, 0
  %t7427 = extractvalue {i64, i1} %t7425, 1
  br i1 %t7427, label %fixslow1744, label %fixmerge1745
fixslow1744:
  %t7428 = call i64 @rt_add(i64 %t7421, i64 8)
  br label %fixmerge1745
fixmerge1745:
  %t7429 = phi i64 [ %t7426, %fixfast1743 ], [ %t7428, %fixslow1744 ]
  %t7430 = load i64, ptr @"scheme.base:number->string"
  call void @rt_check_callable(i64 %t7430)
  %t7431 = and i64 %t7430, -8
  %t7432 = inttoptr i64 %t7431 to ptr
  %t7433 = load i64, ptr %t7432
  %t7434 = inttoptr i64 %t7433 to ptr
  %t7435 = call fastcc i64%t7434(i64 %t7430, i64 1, i64 %t7429, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7436 = call i64 @rt_string_append(i64 %t7409, i64 %t7435)
  %t7437 = ptrtoint ptr @.str.obj.479 to i64
  %t7438 = or i64 %t7437, 7
  %t7439 = call i64 @rt_string_append(i64 %t7436, i64 %t7438)
  ret i64 %t7439
else1739:
  %t7440 = and i64 %self, -8
  %t7441 = inttoptr i64 %t7440 to ptr
  %t7442 = getelementptr i64, ptr %t7441, i64 3
  %t7443 = load i64, ptr %t7442
  %t7444 = call i64 @rt_string_ref(i64 %t7443, i64 %a0)
  %t7445 = load i64, ptr @"scheme.base:char=?"
  call void @rt_check_callable(i64 %t7445)
  %t7446 = and i64 %t7445, -8
  %t7447 = inttoptr i64 %t7446 to ptr
  %t7448 = load i64, ptr %t7447
  %t7449 = inttoptr i64 %t7448 to ptr
  %t7450 = call fastcc i64%t7449(i64 %t7445, i64 2, i64 %t7444, i64 2569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7451 = icmp ne i64 %t7450, 1
  br i1 %t7451, label %then1746, label %else1747
then1746:
  %t7452 = or i64 %a0, 8
  %t7453 = and i64 %t7452, 7
  %t7454 = icmp eq i64 %t7453, 0
  br i1 %t7454, label %fixfast1748, label %fixslow1749
fixfast1748:
  %t7455 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7456 = extractvalue {i64, i1} %t7455, 0
  %t7457 = extractvalue {i64, i1} %t7455, 1
  br i1 %t7457, label %fixslow1749, label %fixmerge1750
fixslow1749:
  %t7458 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1750
fixmerge1750:
  %t7459 = phi i64 [ %t7456, %fixfast1748 ], [ %t7458, %fixslow1749 ]
  %t7460 = or i64 %a1, 8
  %t7461 = and i64 %t7460, 7
  %t7462 = icmp eq i64 %t7461, 0
  br i1 %t7462, label %fixfast1751, label %fixslow1752
fixfast1751:
  %t7463 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t7464 = extractvalue {i64, i1} %t7463, 0
  %t7465 = extractvalue {i64, i1} %t7463, 1
  br i1 %t7465, label %fixslow1752, label %fixmerge1753
fixslow1752:
  %t7466 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge1753
fixmerge1753:
  %t7467 = phi i64 [ %t7464, %fixfast1751 ], [ %t7466, %fixslow1752 ]
  %t7468 = or i64 %a0, 8
  %t7469 = and i64 %t7468, 7
  %t7470 = icmp eq i64 %t7469, 0
  br i1 %t7470, label %fixfast1754, label %fixslow1755
fixfast1754:
  %t7471 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7472 = extractvalue {i64, i1} %t7471, 0
  %t7473 = extractvalue {i64, i1} %t7471, 1
  br i1 %t7473, label %fixslow1755, label %fixmerge1756
fixslow1755:
  %t7474 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1756
fixmerge1756:
  %t7475 = phi i64 [ %t7472, %fixfast1754 ], [ %t7474, %fixslow1755 ]
  %t7476 = musttail call fastcc i64 @"scheme.base:code_1273"(i64 %self, i64 3, i64 %t7459, i64 %t7467, i64 %t7475, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7476
else1747:
  %t7477 = or i64 %a0, 8
  %t7478 = and i64 %t7477, 7
  %t7479 = icmp eq i64 %t7478, 0
  br i1 %t7479, label %fixfast1757, label %fixslow1758
fixfast1757:
  %t7480 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7481 = extractvalue {i64, i1} %t7480, 0
  %t7482 = extractvalue {i64, i1} %t7480, 1
  br i1 %t7482, label %fixslow1758, label %fixmerge1759
fixslow1758:
  %t7483 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1759
fixmerge1759:
  %t7484 = phi i64 [ %t7481, %fixfast1757 ], [ %t7483, %fixslow1758 ]
  %t7485 = musttail call fastcc i64 @"scheme.base:code_1273"(i64 %self, i64 3, i64 %t7484, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7485
}

define fastcc i64 @"scheme.base:code:rd-report"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7486 = icmp eq i64 %argc, 4
  br i1 %t7486, label %argok1761, label %arityerr1760
arityerr1760:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.481)
  unreachable
argok1761:
  %t7487 = call i64 @rt_car(i64 %a2)
  %t7488 = call i64 @rt_cdr(i64 %a2)
  %t7489 = load i64, ptr @"emit.internal:rd-fail-pos"
  %t7490 = call fastcc i64 @"emit.internal:code:rd-fail-pos"(i64 %t7489, i64 1, i64 %t7488, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7491 = load i64, ptr @.sym.slot.483
  %t7492 = icmp eq i64 %t7491, 0
  br i1 %t7492, label %intern1762, label %interned1763
intern1762:
  %t7493 = call i64 @rt_intern(ptr @.str.sym.482)
  store i64 %t7493, ptr @.sym.slot.483
  br label %interned1763
interned1763:
  %t7494 = phi i64 [ %t7491, %argok1761 ], [ %t7493, %intern1762 ]
  %t7495 = call i64 @rt_eq_p(i64 %t7487, i64 %t7494)
  %t7496 = icmp ne i64 %t7495, 1
  br i1 %t7496, label %then1764, label %else1765
then1764:
  %t7497 = ptrtoint ptr @.str.obj.485 to i64
  %t7498 = or i64 %t7497, 7
  %t7499 = ptrtoint ptr @.str.obj.487 to i64
  %t7500 = or i64 %t7499, 7
  %t7501 = call i64 @rt_cons(i64 %t7498, i64 %t7500)
  br label %merge1766
else1765:
  %t7502 = load i64, ptr @.sym.slot.489
  %t7503 = icmp eq i64 %t7502, 0
  br i1 %t7503, label %intern1767, label %interned1768
intern1767:
  %t7504 = call i64 @rt_intern(ptr @.str.sym.488)
  store i64 %t7504, ptr @.sym.slot.489
  br label %interned1768
interned1768:
  %t7505 = phi i64 [ %t7502, %else1765 ], [ %t7504, %intern1767 ]
  %t7506 = call i64 @rt_eq_p(i64 %t7487, i64 %t7505)
  %t7507 = icmp ne i64 %t7506, 1
  br i1 %t7507, label %then1769, label %else1770
then1769:
  %t7508 = ptrtoint ptr @.str.obj.491 to i64
  %t7509 = or i64 %t7508, 7
  %t7510 = ptrtoint ptr @.str.obj.487 to i64
  %t7511 = or i64 %t7510, 7
  %t7512 = call i64 @rt_cons(i64 %t7509, i64 %t7511)
  br label %merge1771
else1770:
  %t7513 = load i64, ptr @.sym.slot.493
  %t7514 = icmp eq i64 %t7513, 0
  br i1 %t7514, label %intern1772, label %interned1773
intern1772:
  %t7515 = call i64 @rt_intern(ptr @.str.sym.492)
  store i64 %t7515, ptr @.sym.slot.493
  br label %interned1773
interned1773:
  %t7516 = phi i64 [ %t7513, %else1770 ], [ %t7515, %intern1772 ]
  %t7517 = call i64 @rt_eq_p(i64 %t7487, i64 %t7516)
  %t7518 = icmp ne i64 %t7517, 1
  br i1 %t7518, label %then1774, label %else1775
then1774:
  %t7519 = ptrtoint ptr @.str.obj.495 to i64
  %t7520 = or i64 %t7519, 7
  %t7521 = call i64 @rt_string_ref(i64 %a0, i64 %t7490)
  %t7522 = call i64 @rt_char_to_integer(i64 %t7521)
  %t7523 = or i64 %t7522, 728
  %t7524 = and i64 %t7523, 7
  %t7525 = icmp eq i64 %t7524, 0
  br i1 %t7525, label %fixfast1777, label %fixslow1778
fixfast1777:
  %t7526 = icmp eq i64 %t7522, 728
  %t7527 = select i1 %t7526, i64 257, i64 1
  br label %fixmerge1779
fixslow1778:
  %t7528 = call i64 @rt_num_eq(i64 %t7522, i64 728)
  br label %fixmerge1779
fixmerge1779:
  %t7529 = phi i64 [ %t7527, %fixfast1777 ], [ %t7528, %fixslow1778 ]
  %t7530 = icmp ne i64 %t7529, 1
  br i1 %t7530, label %then1780, label %else1781
then1780:
  %t7531 = ptrtoint ptr @.str.obj.497 to i64
  %t7532 = or i64 %t7531, 7
  br label %merge1782
else1781:
  %t7533 = or i64 %t7522, 280
  %t7534 = and i64 %t7533, 7
  %t7535 = icmp eq i64 %t7534, 0
  br i1 %t7535, label %fixfast1783, label %fixslow1784
fixfast1783:
  %t7536 = icmp eq i64 %t7522, 280
  %t7537 = select i1 %t7536, i64 257, i64 1
  br label %fixmerge1785
fixslow1784:
  %t7538 = call i64 @rt_num_eq(i64 %t7522, i64 280)
  br label %fixmerge1785
fixmerge1785:
  %t7539 = phi i64 [ %t7537, %fixfast1783 ], [ %t7538, %fixslow1784 ]
  %t7540 = icmp ne i64 %t7539, 1
  br i1 %t7540, label %then1786, label %else1787
then1786:
  %t7541 = or i64 %t7490, 8
  %t7542 = and i64 %t7541, 7
  %t7543 = icmp eq i64 %t7542, 0
  br i1 %t7543, label %fixfast1789, label %fixslow1790
fixfast1789:
  %t7544 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7490, i64 8)
  %t7545 = extractvalue {i64, i1} %t7544, 0
  %t7546 = extractvalue {i64, i1} %t7544, 1
  br i1 %t7546, label %fixslow1790, label %fixmerge1791
fixslow1790:
  %t7547 = call i64 @rt_add(i64 %t7490, i64 8)
  br label %fixmerge1791
fixmerge1791:
  %t7548 = phi i64 [ %t7545, %fixfast1789 ], [ %t7547, %fixslow1790 ]
  %t7549 = or i64 %t7548, %a1
  %t7550 = and i64 %t7549, 7
  %t7551 = icmp eq i64 %t7550, 0
  br i1 %t7551, label %fixfast1792, label %fixslow1793
fixfast1792:
  %t7552 = icmp slt i64 %t7548, %a1
  %t7553 = select i1 %t7552, i64 257, i64 1
  br label %fixmerge1794
fixslow1793:
  %t7554 = call i64 @rt_lt(i64 %t7548, i64 %a1)
  br label %fixmerge1794
fixmerge1794:
  %t7555 = phi i64 [ %t7553, %fixfast1792 ], [ %t7554, %fixslow1793 ]
  %t7556 = icmp ne i64 %t7555, 1
  br i1 %t7556, label %then1795, label %else1796
then1795:
  %t7557 = or i64 %t7490, 8
  %t7558 = and i64 %t7557, 7
  %t7559 = icmp eq i64 %t7558, 0
  br i1 %t7559, label %fixfast1798, label %fixslow1799
fixfast1798:
  %t7560 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7490, i64 8)
  %t7561 = extractvalue {i64, i1} %t7560, 0
  %t7562 = extractvalue {i64, i1} %t7560, 1
  br i1 %t7562, label %fixslow1799, label %fixmerge1800
fixslow1799:
  %t7563 = call i64 @rt_add(i64 %t7490, i64 8)
  br label %fixmerge1800
fixmerge1800:
  %t7564 = phi i64 [ %t7561, %fixfast1798 ], [ %t7563, %fixslow1799 ]
  %t7565 = call i64 @rt_string_ref(i64 %a0, i64 %t7564)
  %t7566 = call i64 @rt_char_to_integer(i64 %t7565)
  %t7567 = or i64 %t7566, 936
  %t7568 = and i64 %t7567, 7
  %t7569 = icmp eq i64 %t7568, 0
  br i1 %t7569, label %fixfast1801, label %fixslow1802
fixfast1801:
  %t7570 = icmp eq i64 %t7566, 936
  %t7571 = select i1 %t7570, i64 257, i64 1
  br label %fixmerge1803
fixslow1802:
  %t7572 = call i64 @rt_num_eq(i64 %t7566, i64 936)
  br label %fixmerge1803
fixmerge1803:
  %t7573 = phi i64 [ %t7571, %fixfast1801 ], [ %t7572, %fixslow1802 ]
  br label %merge1797
else1796:
  br label %merge1797
merge1797:
  %t7574 = phi i64 [ %t7573, %fixmerge1803 ], [ 1, %else1796 ]
  br label %merge1788
else1787:
  br label %merge1788
merge1788:
  %t7575 = phi i64 [ %t7574, %merge1797 ], [ 1, %else1787 ]
  %t7576 = icmp ne i64 %t7575, 1
  br i1 %t7576, label %then1804, label %else1805
then1804:
  %t7577 = ptrtoint ptr @.str.obj.499 to i64
  %t7578 = or i64 %t7577, 7
  br label %merge1806
else1805:
  %t7579 = or i64 %t7522, 280
  %t7580 = and i64 %t7579, 7
  %t7581 = icmp eq i64 %t7580, 0
  br i1 %t7581, label %fixfast1807, label %fixslow1808
fixfast1807:
  %t7582 = icmp eq i64 %t7522, 280
  %t7583 = select i1 %t7582, i64 257, i64 1
  br label %fixmerge1809
fixslow1808:
  %t7584 = call i64 @rt_num_eq(i64 %t7522, i64 280)
  br label %fixmerge1809
fixmerge1809:
  %t7585 = phi i64 [ %t7583, %fixfast1807 ], [ %t7584, %fixslow1808 ]
  %t7586 = icmp ne i64 %t7585, 1
  br i1 %t7586, label %then1810, label %else1811
then1810:
  %t7587 = ptrtoint ptr @.str.obj.501 to i64
  %t7588 = or i64 %t7587, 7
  br label %merge1812
else1811:
  %t7589 = ptrtoint ptr @.str.obj.503 to i64
  %t7590 = or i64 %t7589, 7
  br label %merge1812
merge1812:
  %t7591 = phi i64 [ %t7588, %then1810 ], [ %t7590, %else1811 ]
  br label %merge1806
merge1806:
  %t7592 = phi i64 [ %t7578, %then1804 ], [ %t7591, %merge1812 ]
  br label %merge1782
merge1782:
  %t7593 = phi i64 [ %t7532, %then1780 ], [ %t7592, %merge1806 ]
  %t7594 = call i64 @rt_string_append(i64 %t7520, i64 %t7593)
  %t7595 = ptrtoint ptr @.str.obj.487 to i64
  %t7596 = or i64 %t7595, 7
  %t7597 = call i64 @rt_cons(i64 %t7594, i64 %t7596)
  br label %merge1776
else1775:
  %t7598 = load i64, ptr @.sym.slot.505
  %t7599 = icmp eq i64 %t7598, 0
  br i1 %t7599, label %intern1813, label %interned1814
intern1813:
  %t7600 = call i64 @rt_intern(ptr @.str.sym.504)
  store i64 %t7600, ptr @.sym.slot.505
  br label %interned1814
interned1814:
  %t7601 = phi i64 [ %t7598, %else1775 ], [ %t7600, %intern1813 ]
  %t7602 = call i64 @rt_eq_p(i64 %t7487, i64 %t7601)
  %t7603 = icmp ne i64 %t7602, 1
  br i1 %t7603, label %then1815, label %else1816
then1815:
  %t7604 = ptrtoint ptr @.str.obj.507 to i64
  %t7605 = or i64 %t7604, 7
  %t7606 = ptrtoint ptr @.str.obj.487 to i64
  %t7607 = or i64 %t7606, 7
  %t7608 = call i64 @rt_cons(i64 %t7605, i64 %t7607)
  br label %merge1817
else1816:
  %t7609 = load i64, ptr @.sym.slot.509
  %t7610 = icmp eq i64 %t7609, 0
  br i1 %t7610, label %intern1818, label %interned1819
intern1818:
  %t7611 = call i64 @rt_intern(ptr @.str.sym.508)
  store i64 %t7611, ptr @.sym.slot.509
  br label %interned1819
interned1819:
  %t7612 = phi i64 [ %t7609, %else1816 ], [ %t7611, %intern1818 ]
  %t7613 = call i64 @rt_eq_p(i64 %t7487, i64 %t7612)
  %t7614 = icmp ne i64 %t7613, 1
  br i1 %t7614, label %then1820, label %else1821
then1820:
  %t7615 = ptrtoint ptr @.str.obj.511 to i64
  %t7616 = or i64 %t7615, 7
  %t7617 = call i64 @rt_cons(i64 %t7616, i64 1)
  br label %merge1822
else1821:
  %t7618 = load i64, ptr @.sym.slot.513
  %t7619 = icmp eq i64 %t7618, 0
  br i1 %t7619, label %intern1823, label %interned1824
intern1823:
  %t7620 = call i64 @rt_intern(ptr @.str.sym.512)
  store i64 %t7620, ptr @.sym.slot.513
  br label %interned1824
interned1824:
  %t7621 = phi i64 [ %t7618, %else1821 ], [ %t7620, %intern1823 ]
  %t7622 = call i64 @rt_eq_p(i64 %t7487, i64 %t7621)
  %t7623 = icmp ne i64 %t7622, 1
  br i1 %t7623, label %then1825, label %else1826
then1825:
  %t7624 = ptrtoint ptr @.str.obj.515 to i64
  %t7625 = or i64 %t7624, 7
  %t7626 = call i64 @rt_cons(i64 %t7625, i64 1)
  br label %merge1827
else1826:
  %t7627 = load i64, ptr @.sym.slot.517
  %t7628 = icmp eq i64 %t7627, 0
  br i1 %t7628, label %intern1828, label %interned1829
intern1828:
  %t7629 = call i64 @rt_intern(ptr @.str.sym.516)
  store i64 %t7629, ptr @.sym.slot.517
  br label %interned1829
interned1829:
  %t7630 = phi i64 [ %t7627, %else1826 ], [ %t7629, %intern1828 ]
  %t7631 = call i64 @rt_eq_p(i64 %t7487, i64 %t7630)
  %t7632 = icmp ne i64 %t7631, 1
  br i1 %t7632, label %then1830, label %else1831
then1830:
  %t7633 = ptrtoint ptr @.str.obj.519 to i64
  %t7634 = or i64 %t7633, 7
  %t7635 = call i64 @rt_cons(i64 %t7634, i64 1)
  br label %merge1832
else1831:
  %t7636 = load i64, ptr @.sym.slot.521
  %t7637 = icmp eq i64 %t7636, 0
  br i1 %t7637, label %intern1833, label %interned1834
intern1833:
  %t7638 = call i64 @rt_intern(ptr @.str.sym.520)
  store i64 %t7638, ptr @.sym.slot.521
  br label %interned1834
interned1834:
  %t7639 = phi i64 [ %t7636, %else1831 ], [ %t7638, %intern1833 ]
  %t7640 = call i64 @rt_eq_p(i64 %t7487, i64 %t7639)
  %t7641 = icmp ne i64 %t7640, 1
  br i1 %t7641, label %then1835, label %else1836
then1835:
  %t7642 = ptrtoint ptr @.str.obj.523 to i64
  %t7643 = or i64 %t7642, 7
  %t7644 = call i64 @rt_cons(i64 %t7643, i64 1)
  br label %merge1837
else1836:
  %t7645 = load i64, ptr @.sym.slot.525
  %t7646 = icmp eq i64 %t7645, 0
  br i1 %t7646, label %intern1838, label %interned1839
intern1838:
  %t7647 = call i64 @rt_intern(ptr @.str.sym.524)
  store i64 %t7647, ptr @.sym.slot.525
  br label %interned1839
interned1839:
  %t7648 = phi i64 [ %t7645, %else1836 ], [ %t7647, %intern1838 ]
  %t7649 = call i64 @rt_eq_p(i64 %t7487, i64 %t7648)
  %t7650 = icmp ne i64 %t7649, 1
  br i1 %t7650, label %then1840, label %else1841
then1840:
  %t7651 = ptrtoint ptr @.str.obj.527 to i64
  %t7652 = or i64 %t7651, 7
  %t7653 = call i64 @rt_cons(i64 %t7652, i64 1)
  br label %merge1842
else1841:
  %t7654 = load i64, ptr @.sym.slot.529
  %t7655 = icmp eq i64 %t7654, 0
  br i1 %t7655, label %intern1843, label %interned1844
intern1843:
  %t7656 = call i64 @rt_intern(ptr @.str.sym.528)
  store i64 %t7656, ptr @.sym.slot.529
  br label %interned1844
interned1844:
  %t7657 = phi i64 [ %t7654, %else1841 ], [ %t7656, %intern1843 ]
  %t7658 = call i64 @rt_eq_p(i64 %t7487, i64 %t7657)
  %t7659 = icmp ne i64 %t7658, 1
  br i1 %t7659, label %then1845, label %else1846
then1845:
  %t7660 = ptrtoint ptr @.str.obj.531 to i64
  %t7661 = or i64 %t7660, 7
  %t7662 = call i64 @rt_cons(i64 %t7661, i64 1)
  br label %merge1847
else1846:
  %t7663 = load i64, ptr @.sym.slot.533
  %t7664 = icmp eq i64 %t7663, 0
  br i1 %t7664, label %intern1848, label %interned1849
intern1848:
  %t7665 = call i64 @rt_intern(ptr @.str.sym.532)
  store i64 %t7665, ptr @.sym.slot.533
  br label %interned1849
interned1849:
  %t7666 = phi i64 [ %t7663, %else1846 ], [ %t7665, %intern1848 ]
  %t7667 = call i64 @rt_eq_p(i64 %t7487, i64 %t7666)
  %t7668 = icmp ne i64 %t7667, 1
  br i1 %t7668, label %then1850, label %else1851
then1850:
  %t7669 = ptrtoint ptr @.str.obj.535 to i64
  %t7670 = or i64 %t7669, 7
  %t7671 = ptrtoint ptr @.str.obj.537 to i64
  %t7672 = or i64 %t7671, 7
  %t7673 = call i64 @rt_cons(i64 %t7670, i64 %t7672)
  br label %merge1852
else1851:
  %t7674 = load i64, ptr @.sym.slot.539
  %t7675 = icmp eq i64 %t7674, 0
  br i1 %t7675, label %intern1853, label %interned1854
intern1853:
  %t7676 = call i64 @rt_intern(ptr @.str.sym.538)
  store i64 %t7676, ptr @.sym.slot.539
  br label %interned1854
interned1854:
  %t7677 = phi i64 [ %t7674, %else1851 ], [ %t7676, %intern1853 ]
  %t7678 = call i64 @rt_eq_p(i64 %t7487, i64 %t7677)
  %t7679 = icmp ne i64 %t7678, 1
  br i1 %t7679, label %then1855, label %else1856
then1855:
  %t7680 = ptrtoint ptr @.str.obj.541 to i64
  %t7681 = or i64 %t7680, 7
  %t7682 = ptrtoint ptr @.str.obj.537 to i64
  %t7683 = or i64 %t7682, 7
  %t7684 = call i64 @rt_cons(i64 %t7681, i64 %t7683)
  br label %merge1857
else1856:
  %t7685 = load i64, ptr @.sym.slot.543
  %t7686 = icmp eq i64 %t7685, 0
  br i1 %t7686, label %intern1858, label %interned1859
intern1858:
  %t7687 = call i64 @rt_intern(ptr @.str.sym.542)
  store i64 %t7687, ptr @.sym.slot.543
  br label %interned1859
interned1859:
  %t7688 = phi i64 [ %t7685, %else1856 ], [ %t7687, %intern1858 ]
  %t7689 = call i64 @rt_eq_p(i64 %t7487, i64 %t7688)
  %t7690 = icmp ne i64 %t7689, 1
  br i1 %t7690, label %then1860, label %else1861
then1860:
  %t7691 = ptrtoint ptr @.str.obj.545 to i64
  %t7692 = or i64 %t7691, 7
  %t7693 = ptrtoint ptr @.str.obj.547 to i64
  %t7694 = or i64 %t7693, 7
  %t7695 = call i64 @rt_string_append(i64 %t7692, i64 %t7694)
  %t7696 = call i64 @rt_cons(i64 %t7695, i64 1)
  br label %merge1862
else1861:
  %t7697 = ptrtoint ptr @.str.obj.549 to i64
  %t7698 = or i64 %t7697, 7
  %t7699 = call i64 @rt_cons(i64 %t7698, i64 1)
  br label %merge1862
merge1862:
  %t7700 = phi i64 [ %t7696, %then1860 ], [ %t7699, %else1861 ]
  br label %merge1857
merge1857:
  %t7701 = phi i64 [ %t7684, %then1855 ], [ %t7700, %merge1862 ]
  br label %merge1852
merge1852:
  %t7702 = phi i64 [ %t7673, %then1850 ], [ %t7701, %merge1857 ]
  br label %merge1847
merge1847:
  %t7703 = phi i64 [ %t7662, %then1845 ], [ %t7702, %merge1852 ]
  br label %merge1842
merge1842:
  %t7704 = phi i64 [ %t7653, %then1840 ], [ %t7703, %merge1847 ]
  br label %merge1837
merge1837:
  %t7705 = phi i64 [ %t7644, %then1835 ], [ %t7704, %merge1842 ]
  br label %merge1832
merge1832:
  %t7706 = phi i64 [ %t7635, %then1830 ], [ %t7705, %merge1837 ]
  br label %merge1827
merge1827:
  %t7707 = phi i64 [ %t7626, %then1825 ], [ %t7706, %merge1832 ]
  br label %merge1822
merge1822:
  %t7708 = phi i64 [ %t7617, %then1820 ], [ %t7707, %merge1827 ]
  br label %merge1817
merge1817:
  %t7709 = phi i64 [ %t7608, %then1815 ], [ %t7708, %merge1822 ]
  br label %merge1776
merge1776:
  %t7710 = phi i64 [ %t7597, %merge1782 ], [ %t7709, %merge1817 ]
  br label %merge1771
merge1771:
  %t7711 = phi i64 [ %t7512, %then1769 ], [ %t7710, %merge1776 ]
  br label %merge1766
merge1766:
  %t7712 = phi i64 [ %t7501, %then1764 ], [ %t7711, %merge1771 ]
  %t7713 = call i64 @rt_car(i64 %t7712)
  %t7714 = call i64 @rt_cdr(i64 %t7712)
  %t7715 = icmp ne i64 %a3, 1
  br i1 %t7715, label %then1863, label %else1864
then1863:
  %t7716 = call ptr @rt_alloc_words(i64 5)
  %t7717 = ptrtoint ptr %t7716 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1273" to i64), ptr %t7716
  %t7718 = or i64 %t7717, 4
  %t7719 = getelementptr i64, ptr %t7716, i64 1
  store i64 %t7490, ptr %t7719
  %t7720 = getelementptr i64, ptr %t7716, i64 2
  store i64 %a3, ptr %t7720
  %t7721 = getelementptr i64, ptr %t7716, i64 3
  store i64 %a0, ptr %t7721
  %t7722 = getelementptr i64, ptr %t7716, i64 4
  store i64 %t7718, ptr %t7722
  %t7723 = call fastcc i64 @"scheme.base:code_1273"(i64 %t7718, i64 3, i64 0, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7724 = icmp ne i64 %t7714, 1
  br i1 %t7724, label %then1865, label %else1866
then1865:
  %t7725 = call i64 @rt_string_append(i64 %t7723, i64 %t7713)
  %t7726 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7726)
  %t7727 = and i64 %t7726, -8
  %t7728 = inttoptr i64 %t7727 to ptr
  %t7729 = load i64, ptr %t7728
  %t7730 = inttoptr i64 %t7729 to ptr
  %t7731 = musttail call fastcc i64 %t7730(i64 %t7726, i64 1, i64 %t7725, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7731
else1866:
  %t7732 = call i64 @rt_string_append(i64 %t7723, i64 %t7713)
  %t7733 = load i64, ptr @"emit.internal:rd-token-at"
  %t7734 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t7733, i64 3, i64 %a0, i64 %a1, i64 %t7490, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7735 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7735)
  %t7736 = and i64 %t7735, -8
  %t7737 = inttoptr i64 %t7736 to ptr
  %t7738 = load i64, ptr %t7737
  %t7739 = inttoptr i64 %t7738 to ptr
  %t7740 = musttail call fastcc i64 %t7739(i64 %t7735, i64 2, i64 %t7732, i64 %t7734, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7740
else1864:
  %t7741 = icmp ne i64 %t7714, 1
  br i1 %t7741, label %then1867, label %else1868
then1867:
  %t7742 = load i64, ptr @.sym.slot.206
  %t7743 = icmp eq i64 %t7742, 0
  br i1 %t7743, label %intern1869, label %interned1870
intern1869:
  %t7744 = call i64 @rt_intern(ptr @.str.sym.205)
  store i64 %t7744, ptr @.sym.slot.206
  br label %interned1870
interned1870:
  %t7745 = phi i64 [ %t7742, %then1867 ], [ %t7744, %intern1869 ]
  %t7746 = call i64 @rt_string_append(i64 %t7713, i64 %t7714)
  %t7747 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7747)
  %t7748 = and i64 %t7747, -8
  %t7749 = inttoptr i64 %t7748 to ptr
  %t7750 = load i64, ptr %t7749
  %t7751 = inttoptr i64 %t7750 to ptr
  %t7752 = musttail call fastcc i64 %t7751(i64 %t7747, i64 3, i64 %t7745, i64 %t7746, i64 %t7490, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7752
else1868:
  %t7753 = load i64, ptr @.sym.slot.206
  %t7754 = icmp eq i64 %t7753, 0
  br i1 %t7754, label %intern1871, label %interned1872
intern1871:
  %t7755 = call i64 @rt_intern(ptr @.str.sym.205)
  store i64 %t7755, ptr @.sym.slot.206
  br label %interned1872
interned1872:
  %t7756 = phi i64 [ %t7753, %else1868 ], [ %t7755, %intern1871 ]
  %t7757 = load i64, ptr @"emit.internal:rd-token-at"
  %t7758 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t7757, i64 3, i64 %a0, i64 %a1, i64 %t7490, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7759 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7759)
  %t7760 = and i64 %t7759, -8
  %t7761 = inttoptr i64 %t7760 to ptr
  %t7762 = load i64, ptr %t7761
  %t7763 = inttoptr i64 %t7762 to ptr
  %t7764 = musttail call fastcc i64 %t7763(i64 %t7759, i64 3, i64 %t7756, i64 %t7713, i64 %t7758, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7764
}

define fastcc i64 @"scheme.base:code:port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7768 = icmp eq i64 %argc, 1
  br i1 %t7768, label %argok1874, label %arityerr1873
arityerr1873:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.551)
  unreachable
argok1874:
  %t7769 = load i64, ptr @"emit.internal:%port-rtd"
  %t7770 = call fastcc i64 @"emit.internal:code:%port-rtd"(i64 %t7769, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7771 = call i64 @rt_record_of_type_p(i64 %a0, i64 %t7770)
  ret i64 %t7771
}

define fastcc i64 @"scheme.base:code:input-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7775 = icmp eq i64 %argc, 1
  br i1 %t7775, label %argok1876, label %arityerr1875
arityerr1875:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.553)
  unreachable
argok1876:
  %t7776 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t7776)
  %t7777 = and i64 %t7776, -8
  %t7778 = inttoptr i64 %t7777 to ptr
  %t7779 = load i64, ptr %t7778
  %t7780 = inttoptr i64 %t7779 to ptr
  %t7781 = call fastcc i64%t7780(i64 %t7776, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7782 = icmp ne i64 %t7781, 1
  br i1 %t7782, label %then1877, label %else1878
then1877:
  %t7783 = call i64 @rt_record_ref(i64 %a0, i64 8)
  ret i64 %t7783
else1878:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:output-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7787 = icmp eq i64 %argc, 1
  br i1 %t7787, label %argok1880, label %arityerr1879
arityerr1879:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.555)
  unreachable
argok1880:
  %t7788 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t7788)
  %t7789 = and i64 %t7788, -8
  %t7790 = inttoptr i64 %t7789 to ptr
  %t7791 = load i64, ptr %t7790
  %t7792 = inttoptr i64 %t7791 to ptr
  %t7793 = call fastcc i64%t7792(i64 %t7788, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7794 = icmp ne i64 %t7793, 1
  br i1 %t7794, label %then1881, label %else1882
then1881:
  %t7795 = call i64 @rt_record_ref(i64 %a0, i64 8)
  %t7796 = call i64 @rt_not(i64 %t7795)
  ret i64 %t7796
else1882:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:textual-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7800 = icmp eq i64 %argc, 1
  br i1 %t7800, label %argok1884, label %arityerr1883
arityerr1883:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.557)
  unreachable
argok1884:
  %t7801 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t7801)
  %t7802 = and i64 %t7801, -8
  %t7803 = inttoptr i64 %t7802 to ptr
  %t7804 = load i64, ptr %t7803
  %t7805 = inttoptr i64 %t7804 to ptr
  %t7806 = call fastcc i64%t7805(i64 %t7801, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7807 = icmp ne i64 %t7806, 1
  br i1 %t7807, label %then1885, label %else1886
then1885:
  %t7808 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t7809 = call i64 @rt_not(i64 %t7808)
  ret i64 %t7809
else1886:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:binary-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7813 = icmp eq i64 %argc, 1
  br i1 %t7813, label %argok1888, label %arityerr1887
arityerr1887:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.559)
  unreachable
argok1888:
  %t7814 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t7814)
  %t7815 = and i64 %t7814, -8
  %t7816 = inttoptr i64 %t7815 to ptr
  %t7817 = load i64, ptr %t7816
  %t7818 = inttoptr i64 %t7817 to ptr
  %t7819 = call fastcc i64%t7818(i64 %t7814, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7820 = icmp ne i64 %t7819, 1
  br i1 %t7820, label %then1889, label %else1890
then1889:
  %t7821 = call i64 @rt_record_ref(i64 %a0, i64 56)
  ret i64 %t7821
else1890:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:input-port-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7825 = icmp eq i64 %argc, 1
  br i1 %t7825, label %argok1892, label %arityerr1891
arityerr1891:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.561)
  unreachable
argok1892:
  %t7826 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t7826)
  %t7827 = and i64 %t7826, -8
  %t7828 = inttoptr i64 %t7827 to ptr
  %t7829 = load i64, ptr %t7828
  %t7830 = inttoptr i64 %t7829 to ptr
  %t7831 = call fastcc i64%t7830(i64 %t7826, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7832 = icmp ne i64 %t7831, 1
  br i1 %t7832, label %then1893, label %else1894
then1893:
  %t7833 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t7834 = call i64 @rt_not(i64 %t7833)
  ret i64 %t7834
else1894:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:output-port-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7838 = icmp eq i64 %argc, 1
  br i1 %t7838, label %argok1896, label %arityerr1895
arityerr1895:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.563)
  unreachable
argok1896:
  %t7839 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t7839)
  %t7840 = and i64 %t7839, -8
  %t7841 = inttoptr i64 %t7840 to ptr
  %t7842 = load i64, ptr %t7841
  %t7843 = inttoptr i64 %t7842 to ptr
  %t7844 = call fastcc i64%t7843(i64 %t7839, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7845 = icmp ne i64 %t7844, 1
  br i1 %t7845, label %then1897, label %else1898
then1897:
  %t7846 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t7847 = call i64 @rt_not(i64 %t7846)
  ret i64 %t7847
else1898:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:%check-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7851 = icmp eq i64 %argc, 2
  br i1 %t7851, label %argok1900, label %arityerr1899
arityerr1899:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.565)
  unreachable
argok1900:
  %t7852 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t7852)
  %t7853 = and i64 %t7852, -8
  %t7854 = inttoptr i64 %t7853 to ptr
  %t7855 = load i64, ptr %t7854
  %t7856 = inttoptr i64 %t7855 to ptr
  %t7857 = call fastcc i64%t7856(i64 %t7852, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7858 = call i64 @rt_not(i64 %t7857)
  %t7859 = icmp ne i64 %t7858, 1
  br i1 %t7859, label %then1901, label %else1902
then1901:
  %t7860 = ptrtoint ptr @.str.obj.567 to i64
  %t7861 = or i64 %t7860, 7
  %t7862 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7862)
  %t7863 = and i64 %t7862, -8
  %t7864 = inttoptr i64 %t7863 to ptr
  %t7865 = load i64, ptr %t7864
  %t7866 = inttoptr i64 %t7865 to ptr
  %t7867 = musttail call fastcc i64 %t7866(i64 %t7862, i64 3, i64 %a1, i64 %t7861, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7867
else1902:
  %t7868 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t7869 = icmp ne i64 %t7868, 1
  br i1 %t7869, label %then1903, label %else1904
then1903:
  %t7870 = ptrtoint ptr @.str.obj.569 to i64
  %t7871 = or i64 %t7870, 7
  %t7872 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7872)
  %t7873 = and i64 %t7872, -8
  %t7874 = inttoptr i64 %t7873 to ptr
  %t7875 = load i64, ptr %t7874
  %t7876 = inttoptr i64 %t7875 to ptr
  %t7877 = musttail call fastcc i64 %t7876(i64 %t7872, i64 3, i64 %a1, i64 %t7871, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7877
else1904:
  %t7878 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t7879 = icmp ne i64 %t7878, 1
  br i1 %t7879, label %then1905, label %else1906
then1905:
  %t7880 = ptrtoint ptr @.str.obj.571 to i64
  %t7881 = or i64 %t7880, 7
  %t7882 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7882)
  %t7883 = and i64 %t7882, -8
  %t7884 = inttoptr i64 %t7883 to ptr
  %t7885 = load i64, ptr %t7884
  %t7886 = inttoptr i64 %t7885 to ptr
  %t7887 = musttail call fastcc i64 %t7886(i64 %t7882, i64 3, i64 %a1, i64 %t7881, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7887
else1906:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:%input-port-arg1"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7891 = icmp eq i64 %argc, 3
  br i1 %t7891, label %argok1908, label %arityerr1907
arityerr1907:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.573)
  unreachable
argok1908:
  %t7892 = call i64 @rt_null_p(i64 %a1)
  %t7893 = icmp ne i64 %t7892, 1
  br i1 %t7893, label %then1909, label %else1910
then1909:
  %t7894 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t7894)
  %t7895 = and i64 %t7894, -8
  %t7896 = inttoptr i64 %t7895 to ptr
  %t7897 = load i64, ptr %t7896
  %t7898 = inttoptr i64 %t7897 to ptr
  %t7899 = musttail call fastcc i64 %t7898(i64 %t7894, i64 2, i64 %a0, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7899
else1910:
  %t7900 = ptrtoint ptr @.str.obj.575 to i64
  %t7901 = or i64 %t7900, 7
  %t7902 = call i64 @rt_cons(i64 %a0, i64 %a1)
  %t7903 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7903)
  %t7904 = and i64 %t7903, -8
  %t7905 = inttoptr i64 %t7904 to ptr
  %t7906 = load i64, ptr %t7905
  %t7907 = inttoptr i64 %t7906 to ptr
  %t7908 = musttail call fastcc i64 %t7907(i64 %t7903, i64 3, i64 %a2, i64 %t7901, i64 %t7902, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7908
}

define fastcc i64 @"scheme.base:code:%check-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7912 = icmp eq i64 %argc, 2
  br i1 %t7912, label %argok1912, label %arityerr1911
arityerr1911:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.577)
  unreachable
argok1912:
  %t7913 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t7913)
  %t7914 = and i64 %t7913, -8
  %t7915 = inttoptr i64 %t7914 to ptr
  %t7916 = load i64, ptr %t7915
  %t7917 = inttoptr i64 %t7916 to ptr
  %t7918 = call fastcc i64%t7917(i64 %t7913, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7919 = call i64 @rt_not(i64 %t7918)
  %t7920 = icmp ne i64 %t7919, 1
  br i1 %t7920, label %then1913, label %else1914
then1913:
  %t7921 = ptrtoint ptr @.str.obj.579 to i64
  %t7922 = or i64 %t7921, 7
  %t7923 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7923)
  %t7924 = and i64 %t7923, -8
  %t7925 = inttoptr i64 %t7924 to ptr
  %t7926 = load i64, ptr %t7925
  %t7927 = inttoptr i64 %t7926 to ptr
  %t7928 = musttail call fastcc i64 %t7927(i64 %t7923, i64 3, i64 %a1, i64 %t7922, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7928
else1914:
  %t7929 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t7930 = icmp ne i64 %t7929, 1
  br i1 %t7930, label %then1915, label %else1916
then1915:
  %t7931 = ptrtoint ptr @.str.obj.569 to i64
  %t7932 = or i64 %t7931, 7
  %t7933 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7933)
  %t7934 = and i64 %t7933, -8
  %t7935 = inttoptr i64 %t7934 to ptr
  %t7936 = load i64, ptr %t7935
  %t7937 = inttoptr i64 %t7936 to ptr
  %t7938 = musttail call fastcc i64 %t7937(i64 %t7933, i64 3, i64 %a1, i64 %t7932, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7938
else1916:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:open-input-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7942 = icmp eq i64 %argc, 1
  br i1 %t7942, label %argok1918, label %arityerr1917
arityerr1917:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.581)
  unreachable
argok1918:
  %t7943 = load i64, ptr @"emit.internal:%make-port"
  %t7944 = musttail call fastcc i64 @"emit.internal:code:%make-port"(i64 %t7943, i64 6, i64 1, i64 257, i64 %a0, i64 0, i64 257, i64 1, i64 0, i64 0, ptr null)
  ret i64 %t7944
}

define fastcc i64 @"scheme.base:code:%port-at-eof?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7948 = icmp eq i64 %argc, 1
  br i1 %t7948, label %argok1920, label %arityerr1919
arityerr1919:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.583)
  unreachable
argok1920:
  %t7949 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t7950 = load i64, ptr @"emit.internal:%port-buf"
  %t7951 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7950, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7952 = call i64 @rt_string_length(i64 %t7951)
  %t7953 = or i64 %t7952, %t7949
  %t7954 = and i64 %t7953, 7
  %t7955 = icmp eq i64 %t7954, 0
  br i1 %t7955, label %fixfast1921, label %fixslow1922
fixfast1921:
  %t7956 = icmp slt i64 %t7952, %t7949
  %t7957 = select i1 %t7956, i64 257, i64 1
  br label %fixmerge1923
fixslow1922:
  %t7958 = call i64 @rt_lt(i64 %t7952, i64 %t7949)
  br label %fixmerge1923
fixmerge1923:
  %t7959 = phi i64 [ %t7957, %fixfast1921 ], [ %t7958, %fixslow1922 ]
  %t7960 = icmp ne i64 %t7959, 1
  br i1 %t7960, label %then1924, label %else1925
then1924:
  ret i64 257
else1925:
  %t7961 = or i64 %t7949, %t7952
  %t7962 = and i64 %t7961, 7
  %t7963 = icmp eq i64 %t7962, 0
  br i1 %t7963, label %fixfast1926, label %fixslow1927
fixfast1926:
  %t7964 = icmp eq i64 %t7949, %t7952
  %t7965 = select i1 %t7964, i64 257, i64 1
  br label %fixmerge1928
fixslow1927:
  %t7966 = call i64 @rt_num_eq(i64 %t7949, i64 %t7952)
  br label %fixmerge1928
fixmerge1928:
  %t7967 = phi i64 [ %t7965, %fixfast1926 ], [ %t7966, %fixslow1927 ]
  ret i64 %t7967
}

define fastcc i64 @"scheme.base:code:read-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t7971 = icmp sge i64 %argc, 0
  br i1 %t7971, label %argok1930, label %arityerr1929
arityerr1929:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.585)
  unreachable
argok1930:
  %t7972 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t7972
  %t7973 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t7973
  %t7974 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t7974
  %t7975 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t7975
  %t7976 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t7976
  %t7977 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t7977
  %t7978 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t7978
  %t7979 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t7979
  %t7980 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t7981 = call i64 @rt_null_p(i64 %t7980)
  %t7982 = icmp ne i64 %t7981, 1
  br i1 %t7982, label %then1931, label %else1932
then1931:
  %t7983 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t7983)
  %t7984 = and i64 %t7983, -8
  %t7985 = inttoptr i64 %t7984 to ptr
  %t7986 = load i64, ptr %t7985
  %t7987 = inttoptr i64 %t7986 to ptr
  %t7988 = call fastcc i64%t7987(i64 %t7983, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7989 = load i64, ptr @.sym.slot.587
  %t7990 = icmp eq i64 %t7989, 0
  br i1 %t7990, label %intern1934, label %interned1935
intern1934:
  %t7991 = call i64 @rt_intern(ptr @.str.sym.586)
  store i64 %t7991, ptr @.sym.slot.587
  br label %interned1935
interned1935:
  %t7992 = phi i64 [ %t7989, %then1931 ], [ %t7991, %intern1934 ]
  %t7993 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t7993)
  %t7994 = and i64 %t7993, -8
  %t7995 = inttoptr i64 %t7994 to ptr
  %t7996 = load i64, ptr %t7995
  %t7997 = inttoptr i64 %t7996 to ptr
  %t7998 = call fastcc i64%t7997(i64 %t7993, i64 2, i64 %t7988, i64 %t7992, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1933
else1932:
  %t7999 = call i64 @rt_car(i64 %t7980)
  %t8000 = call i64 @rt_cdr(i64 %t7980)
  %t8001 = load i64, ptr @.sym.slot.587
  %t8002 = icmp eq i64 %t8001, 0
  br i1 %t8002, label %intern1936, label %interned1937
intern1936:
  %t8003 = call i64 @rt_intern(ptr @.str.sym.586)
  store i64 %t8003, ptr @.sym.slot.587
  br label %interned1937
interned1937:
  %t8004 = phi i64 [ %t8001, %else1932 ], [ %t8003, %intern1936 ]
  %t8005 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8005)
  %t8006 = and i64 %t8005, -8
  %t8007 = inttoptr i64 %t8006 to ptr
  %t8008 = load i64, ptr %t8007
  %t8009 = inttoptr i64 %t8008 to ptr
  %t8010 = call fastcc i64%t8009(i64 %t8005, i64 3, i64 %t7999, i64 %t8000, i64 %t8004, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1933
merge1933:
  %t8011 = phi i64 [ %t7998, %interned1935 ], [ %t8010, %interned1937 ]
  %t8012 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8012)
  %t8013 = and i64 %t8012, -8
  %t8014 = inttoptr i64 %t8013 to ptr
  %t8015 = load i64, ptr %t8014
  %t8016 = inttoptr i64 %t8015 to ptr
  %t8017 = call fastcc i64%t8016(i64 %t8012, i64 1, i64 %t8011, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8018 = icmp ne i64 %t8017, 1
  br i1 %t8018, label %then1938, label %else1939
then1938:
  %t8019 = call i64 @rt_eof_object()
  ret i64 %t8019
else1939:
  %t8020 = call i64 @rt_record_ref(i64 %t8011, i64 24)
  %t8021 = or i64 %t8020, 8
  %t8022 = and i64 %t8021, 7
  %t8023 = icmp eq i64 %t8022, 0
  br i1 %t8023, label %fixfast1940, label %fixslow1941
fixfast1940:
  %t8024 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8020, i64 8)
  %t8025 = extractvalue {i64, i1} %t8024, 0
  %t8026 = extractvalue {i64, i1} %t8024, 1
  br i1 %t8026, label %fixslow1941, label %fixmerge1942
fixslow1941:
  %t8027 = call i64 @rt_add(i64 %t8020, i64 8)
  br label %fixmerge1942
fixmerge1942:
  %t8028 = phi i64 [ %t8025, %fixfast1940 ], [ %t8027, %fixslow1941 ]
  %t8029 = call i64 @rt_record_set(i64 %t8011, i64 24, i64 %t8028)
  %t8030 = load i64, ptr @"emit.internal:%port-buf"
  %t8031 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8030, i64 1, i64 %t8011, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8032 = call i64 @rt_string_ref(i64 %t8031, i64 %t8020)
  ret i64 %t8032
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8033 = call i64 @rt_null_p(i64 2)
  %t8034 = icmp ne i64 %t8033, 1
  br i1 %t8034, label %then1943, label %else1944
then1943:
  %t8035 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8035)
  %t8036 = and i64 %t8035, -8
  %t8037 = inttoptr i64 %t8036 to ptr
  %t8038 = load i64, ptr %t8037
  %t8039 = inttoptr i64 %t8038 to ptr
  %t8040 = call fastcc i64%t8039(i64 %t8035, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8041 = load i64, ptr @.sym.slot.587
  %t8042 = icmp eq i64 %t8041, 0
  br i1 %t8042, label %intern1946, label %interned1947
intern1946:
  %t8043 = call i64 @rt_intern(ptr @.str.sym.586)
  store i64 %t8043, ptr @.sym.slot.587
  br label %interned1947
interned1947:
  %t8044 = phi i64 [ %t8041, %then1943 ], [ %t8043, %intern1946 ]
  %t8045 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8045)
  %t8046 = and i64 %t8045, -8
  %t8047 = inttoptr i64 %t8046 to ptr
  %t8048 = load i64, ptr %t8047
  %t8049 = inttoptr i64 %t8048 to ptr
  %t8050 = call fastcc i64%t8049(i64 %t8045, i64 2, i64 %t8040, i64 %t8044, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1945
else1944:
  %t8051 = call i64 @rt_car(i64 2)
  %t8052 = call i64 @rt_cdr(i64 2)
  %t8053 = load i64, ptr @.sym.slot.587
  %t8054 = icmp eq i64 %t8053, 0
  br i1 %t8054, label %intern1948, label %interned1949
intern1948:
  %t8055 = call i64 @rt_intern(ptr @.str.sym.586)
  store i64 %t8055, ptr @.sym.slot.587
  br label %interned1949
interned1949:
  %t8056 = phi i64 [ %t8053, %else1944 ], [ %t8055, %intern1948 ]
  %t8057 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8057)
  %t8058 = and i64 %t8057, -8
  %t8059 = inttoptr i64 %t8058 to ptr
  %t8060 = load i64, ptr %t8059
  %t8061 = inttoptr i64 %t8060 to ptr
  %t8062 = call fastcc i64%t8061(i64 %t8057, i64 3, i64 %t8051, i64 %t8052, i64 %t8056, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1945
merge1945:
  %t8063 = phi i64 [ %t8050, %interned1947 ], [ %t8062, %interned1949 ]
  %t8064 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8064)
  %t8065 = and i64 %t8064, -8
  %t8066 = inttoptr i64 %t8065 to ptr
  %t8067 = load i64, ptr %t8066
  %t8068 = inttoptr i64 %t8067 to ptr
  %t8069 = call fastcc i64%t8068(i64 %t8064, i64 1, i64 %t8063, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8070 = icmp ne i64 %t8069, 1
  br i1 %t8070, label %then1950, label %else1951
then1950:
  %t8071 = call i64 @rt_eof_object()
  ret i64 %t8071
else1951:
  %t8072 = call i64 @rt_record_ref(i64 %t8063, i64 24)
  %t8073 = or i64 %t8072, 8
  %t8074 = and i64 %t8073, 7
  %t8075 = icmp eq i64 %t8074, 0
  br i1 %t8075, label %fixfast1952, label %fixslow1953
fixfast1952:
  %t8076 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8072, i64 8)
  %t8077 = extractvalue {i64, i1} %t8076, 0
  %t8078 = extractvalue {i64, i1} %t8076, 1
  br i1 %t8078, label %fixslow1953, label %fixmerge1954
fixslow1953:
  %t8079 = call i64 @rt_add(i64 %t8072, i64 8)
  br label %fixmerge1954
fixmerge1954:
  %t8080 = phi i64 [ %t8077, %fixfast1952 ], [ %t8079, %fixslow1953 ]
  %t8081 = call i64 @rt_record_set(i64 %t8063, i64 24, i64 %t8080)
  %t8082 = load i64, ptr @"emit.internal:%port-buf"
  %t8083 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8082, i64 1, i64 %t8063, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8084 = call i64 @rt_string_ref(i64 %t8083, i64 %t8072)
  ret i64 %t8084
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cread-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8085 = icmp ne i64 1, 1
  br i1 %t8085, label %then1955, label %else1956
then1955:
  %t8086 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8086)
  %t8087 = and i64 %t8086, -8
  %t8088 = inttoptr i64 %t8087 to ptr
  %t8089 = load i64, ptr %t8088
  %t8090 = inttoptr i64 %t8089 to ptr
  %t8091 = call fastcc i64%t8090(i64 %t8086, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8092 = load i64, ptr @.sym.slot.587
  %t8093 = icmp eq i64 %t8092, 0
  br i1 %t8093, label %intern1958, label %interned1959
intern1958:
  %t8094 = call i64 @rt_intern(ptr @.str.sym.586)
  store i64 %t8094, ptr @.sym.slot.587
  br label %interned1959
interned1959:
  %t8095 = phi i64 [ %t8092, %then1955 ], [ %t8094, %intern1958 ]
  %t8096 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8096)
  %t8097 = and i64 %t8096, -8
  %t8098 = inttoptr i64 %t8097 to ptr
  %t8099 = load i64, ptr %t8098
  %t8100 = inttoptr i64 %t8099 to ptr
  %t8101 = call fastcc i64%t8100(i64 %t8096, i64 2, i64 %t8091, i64 %t8095, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1957
else1956:
  %t8102 = load i64, ptr @.sym.slot.587
  %t8103 = icmp eq i64 %t8102, 0
  br i1 %t8103, label %intern1960, label %interned1961
intern1960:
  %t8104 = call i64 @rt_intern(ptr @.str.sym.586)
  store i64 %t8104, ptr @.sym.slot.587
  br label %interned1961
interned1961:
  %t8105 = phi i64 [ %t8102, %else1956 ], [ %t8104, %intern1960 ]
  %t8106 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8106)
  %t8107 = and i64 %t8106, -8
  %t8108 = inttoptr i64 %t8107 to ptr
  %t8109 = load i64, ptr %t8108
  %t8110 = inttoptr i64 %t8109 to ptr
  %t8111 = call fastcc i64%t8110(i64 %t8106, i64 3, i64 %a0, i64 2, i64 %t8105, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1957
merge1957:
  %t8112 = phi i64 [ %t8101, %interned1959 ], [ %t8111, %interned1961 ]
  %t8113 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8113)
  %t8114 = and i64 %t8113, -8
  %t8115 = inttoptr i64 %t8114 to ptr
  %t8116 = load i64, ptr %t8115
  %t8117 = inttoptr i64 %t8116 to ptr
  %t8118 = call fastcc i64%t8117(i64 %t8113, i64 1, i64 %t8112, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8119 = icmp ne i64 %t8118, 1
  br i1 %t8119, label %then1962, label %else1963
then1962:
  %t8120 = call i64 @rt_eof_object()
  ret i64 %t8120
else1963:
  %t8121 = call i64 @rt_record_ref(i64 %t8112, i64 24)
  %t8122 = or i64 %t8121, 8
  %t8123 = and i64 %t8122, 7
  %t8124 = icmp eq i64 %t8123, 0
  br i1 %t8124, label %fixfast1964, label %fixslow1965
fixfast1964:
  %t8125 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8121, i64 8)
  %t8126 = extractvalue {i64, i1} %t8125, 0
  %t8127 = extractvalue {i64, i1} %t8125, 1
  br i1 %t8127, label %fixslow1965, label %fixmerge1966
fixslow1965:
  %t8128 = call i64 @rt_add(i64 %t8121, i64 8)
  br label %fixmerge1966
fixmerge1966:
  %t8129 = phi i64 [ %t8126, %fixfast1964 ], [ %t8128, %fixslow1965 ]
  %t8130 = call i64 @rt_record_set(i64 %t8112, i64 24, i64 %t8129)
  %t8131 = load i64, ptr @"emit.internal:%port-buf"
  %t8132 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8131, i64 1, i64 %t8112, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8133 = call i64 @rt_string_ref(i64 %t8132, i64 %t8121)
  ret i64 %t8133
}

define fastcc i64 @"scheme.base:code:peek-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8137 = icmp sge i64 %argc, 0
  br i1 %t8137, label %argok1968, label %arityerr1967
arityerr1967:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.589)
  unreachable
argok1968:
  %t8138 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8138
  %t8139 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8139
  %t8140 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8140
  %t8141 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8141
  %t8142 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8142
  %t8143 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8143
  %t8144 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8144
  %t8145 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8145
  %t8146 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t8147 = call i64 @rt_null_p(i64 %t8146)
  %t8148 = icmp ne i64 %t8147, 1
  br i1 %t8148, label %then1969, label %else1970
then1969:
  %t8149 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8149)
  %t8150 = and i64 %t8149, -8
  %t8151 = inttoptr i64 %t8150 to ptr
  %t8152 = load i64, ptr %t8151
  %t8153 = inttoptr i64 %t8152 to ptr
  %t8154 = call fastcc i64%t8153(i64 %t8149, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8155 = load i64, ptr @.sym.slot.591
  %t8156 = icmp eq i64 %t8155, 0
  br i1 %t8156, label %intern1972, label %interned1973
intern1972:
  %t8157 = call i64 @rt_intern(ptr @.str.sym.590)
  store i64 %t8157, ptr @.sym.slot.591
  br label %interned1973
interned1973:
  %t8158 = phi i64 [ %t8155, %then1969 ], [ %t8157, %intern1972 ]
  %t8159 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8159)
  %t8160 = and i64 %t8159, -8
  %t8161 = inttoptr i64 %t8160 to ptr
  %t8162 = load i64, ptr %t8161
  %t8163 = inttoptr i64 %t8162 to ptr
  %t8164 = call fastcc i64%t8163(i64 %t8159, i64 2, i64 %t8154, i64 %t8158, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1971
else1970:
  %t8165 = call i64 @rt_car(i64 %t8146)
  %t8166 = call i64 @rt_cdr(i64 %t8146)
  %t8167 = load i64, ptr @.sym.slot.591
  %t8168 = icmp eq i64 %t8167, 0
  br i1 %t8168, label %intern1974, label %interned1975
intern1974:
  %t8169 = call i64 @rt_intern(ptr @.str.sym.590)
  store i64 %t8169, ptr @.sym.slot.591
  br label %interned1975
interned1975:
  %t8170 = phi i64 [ %t8167, %else1970 ], [ %t8169, %intern1974 ]
  %t8171 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8171)
  %t8172 = and i64 %t8171, -8
  %t8173 = inttoptr i64 %t8172 to ptr
  %t8174 = load i64, ptr %t8173
  %t8175 = inttoptr i64 %t8174 to ptr
  %t8176 = call fastcc i64%t8175(i64 %t8171, i64 3, i64 %t8165, i64 %t8166, i64 %t8170, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1971
merge1971:
  %t8177 = phi i64 [ %t8164, %interned1973 ], [ %t8176, %interned1975 ]
  %t8178 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8178)
  %t8179 = and i64 %t8178, -8
  %t8180 = inttoptr i64 %t8179 to ptr
  %t8181 = load i64, ptr %t8180
  %t8182 = inttoptr i64 %t8181 to ptr
  %t8183 = call fastcc i64%t8182(i64 %t8178, i64 1, i64 %t8177, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8184 = icmp ne i64 %t8183, 1
  br i1 %t8184, label %then1976, label %else1977
then1976:
  %t8185 = call i64 @rt_eof_object()
  ret i64 %t8185
else1977:
  %t8186 = load i64, ptr @"emit.internal:%port-buf"
  %t8187 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8186, i64 1, i64 %t8177, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8188 = call i64 @rt_record_ref(i64 %t8177, i64 24)
  %t8189 = call i64 @rt_string_ref(i64 %t8187, i64 %t8188)
  ret i64 %t8189
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cpeek-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8190 = call i64 @rt_null_p(i64 2)
  %t8191 = icmp ne i64 %t8190, 1
  br i1 %t8191, label %then1978, label %else1979
then1978:
  %t8192 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8192)
  %t8193 = and i64 %t8192, -8
  %t8194 = inttoptr i64 %t8193 to ptr
  %t8195 = load i64, ptr %t8194
  %t8196 = inttoptr i64 %t8195 to ptr
  %t8197 = call fastcc i64%t8196(i64 %t8192, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8198 = load i64, ptr @.sym.slot.591
  %t8199 = icmp eq i64 %t8198, 0
  br i1 %t8199, label %intern1981, label %interned1982
intern1981:
  %t8200 = call i64 @rt_intern(ptr @.str.sym.590)
  store i64 %t8200, ptr @.sym.slot.591
  br label %interned1982
interned1982:
  %t8201 = phi i64 [ %t8198, %then1978 ], [ %t8200, %intern1981 ]
  %t8202 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8202)
  %t8203 = and i64 %t8202, -8
  %t8204 = inttoptr i64 %t8203 to ptr
  %t8205 = load i64, ptr %t8204
  %t8206 = inttoptr i64 %t8205 to ptr
  %t8207 = call fastcc i64%t8206(i64 %t8202, i64 2, i64 %t8197, i64 %t8201, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1980
else1979:
  %t8208 = call i64 @rt_car(i64 2)
  %t8209 = call i64 @rt_cdr(i64 2)
  %t8210 = load i64, ptr @.sym.slot.591
  %t8211 = icmp eq i64 %t8210, 0
  br i1 %t8211, label %intern1983, label %interned1984
intern1983:
  %t8212 = call i64 @rt_intern(ptr @.str.sym.590)
  store i64 %t8212, ptr @.sym.slot.591
  br label %interned1984
interned1984:
  %t8213 = phi i64 [ %t8210, %else1979 ], [ %t8212, %intern1983 ]
  %t8214 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8214)
  %t8215 = and i64 %t8214, -8
  %t8216 = inttoptr i64 %t8215 to ptr
  %t8217 = load i64, ptr %t8216
  %t8218 = inttoptr i64 %t8217 to ptr
  %t8219 = call fastcc i64%t8218(i64 %t8214, i64 3, i64 %t8208, i64 %t8209, i64 %t8213, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1980
merge1980:
  %t8220 = phi i64 [ %t8207, %interned1982 ], [ %t8219, %interned1984 ]
  %t8221 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8221)
  %t8222 = and i64 %t8221, -8
  %t8223 = inttoptr i64 %t8222 to ptr
  %t8224 = load i64, ptr %t8223
  %t8225 = inttoptr i64 %t8224 to ptr
  %t8226 = call fastcc i64%t8225(i64 %t8221, i64 1, i64 %t8220, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8227 = icmp ne i64 %t8226, 1
  br i1 %t8227, label %then1985, label %else1986
then1985:
  %t8228 = call i64 @rt_eof_object()
  ret i64 %t8228
else1986:
  %t8229 = load i64, ptr @"emit.internal:%port-buf"
  %t8230 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8229, i64 1, i64 %t8220, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8231 = call i64 @rt_record_ref(i64 %t8220, i64 24)
  %t8232 = call i64 @rt_string_ref(i64 %t8230, i64 %t8231)
  ret i64 %t8232
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cpeek-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8233 = icmp ne i64 1, 1
  br i1 %t8233, label %then1987, label %else1988
then1987:
  %t8234 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8234)
  %t8235 = and i64 %t8234, -8
  %t8236 = inttoptr i64 %t8235 to ptr
  %t8237 = load i64, ptr %t8236
  %t8238 = inttoptr i64 %t8237 to ptr
  %t8239 = call fastcc i64%t8238(i64 %t8234, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8240 = load i64, ptr @.sym.slot.591
  %t8241 = icmp eq i64 %t8240, 0
  br i1 %t8241, label %intern1990, label %interned1991
intern1990:
  %t8242 = call i64 @rt_intern(ptr @.str.sym.590)
  store i64 %t8242, ptr @.sym.slot.591
  br label %interned1991
interned1991:
  %t8243 = phi i64 [ %t8240, %then1987 ], [ %t8242, %intern1990 ]
  %t8244 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8244)
  %t8245 = and i64 %t8244, -8
  %t8246 = inttoptr i64 %t8245 to ptr
  %t8247 = load i64, ptr %t8246
  %t8248 = inttoptr i64 %t8247 to ptr
  %t8249 = call fastcc i64%t8248(i64 %t8244, i64 2, i64 %t8239, i64 %t8243, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1989
else1988:
  %t8250 = load i64, ptr @.sym.slot.591
  %t8251 = icmp eq i64 %t8250, 0
  br i1 %t8251, label %intern1992, label %interned1993
intern1992:
  %t8252 = call i64 @rt_intern(ptr @.str.sym.590)
  store i64 %t8252, ptr @.sym.slot.591
  br label %interned1993
interned1993:
  %t8253 = phi i64 [ %t8250, %else1988 ], [ %t8252, %intern1992 ]
  %t8254 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8254)
  %t8255 = and i64 %t8254, -8
  %t8256 = inttoptr i64 %t8255 to ptr
  %t8257 = load i64, ptr %t8256
  %t8258 = inttoptr i64 %t8257 to ptr
  %t8259 = call fastcc i64%t8258(i64 %t8254, i64 3, i64 %a0, i64 2, i64 %t8253, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1989
merge1989:
  %t8260 = phi i64 [ %t8249, %interned1991 ], [ %t8259, %interned1993 ]
  %t8261 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8261)
  %t8262 = and i64 %t8261, -8
  %t8263 = inttoptr i64 %t8262 to ptr
  %t8264 = load i64, ptr %t8263
  %t8265 = inttoptr i64 %t8264 to ptr
  %t8266 = call fastcc i64%t8265(i64 %t8261, i64 1, i64 %t8260, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8267 = icmp ne i64 %t8266, 1
  br i1 %t8267, label %then1994, label %else1995
then1994:
  %t8268 = call i64 @rt_eof_object()
  ret i64 %t8268
else1995:
  %t8269 = load i64, ptr @"emit.internal:%port-buf"
  %t8270 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8269, i64 1, i64 %t8260, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8271 = call i64 @rt_record_ref(i64 %t8260, i64 24)
  %t8272 = call i64 @rt_string_ref(i64 %t8270, i64 %t8271)
  ret i64 %t8272
}

define fastcc i64 @"scheme.base:code_1323"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8276 = icmp eq i64 %argc, 1
  br i1 %t8276, label %argok1997, label %arityerr1996
arityerr1996:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.593)
  unreachable
argok1997:
  %t8277 = and i64 %self, -8
  %t8278 = inttoptr i64 %t8277 to ptr
  %t8279 = getelementptr i64, ptr %t8278, i64 1
  %t8280 = load i64, ptr %t8279
  %t8281 = or i64 %t8280, %a0
  %t8282 = and i64 %t8281, 7
  %t8283 = icmp eq i64 %t8282, 0
  br i1 %t8283, label %fixfast1998, label %fixslow1999
fixfast1998:
  %t8284 = icmp slt i64 %t8280, %a0
  %t8285 = select i1 %t8284, i64 257, i64 1
  br label %fixmerge2000
fixslow1999:
  %t8286 = call i64 @rt_lt(i64 %t8280, i64 %a0)
  br label %fixmerge2000
fixmerge2000:
  %t8287 = phi i64 [ %t8285, %fixfast1998 ], [ %t8286, %fixslow1999 ]
  %t8288 = icmp ne i64 %t8287, 1
  br i1 %t8288, label %then2001, label %else2002
then2001:
  br label %merge2003
else2002:
  %t8289 = or i64 %a0, %t8280
  %t8290 = and i64 %t8289, 7
  %t8291 = icmp eq i64 %t8290, 0
  br i1 %t8291, label %fixfast2004, label %fixslow2005
fixfast2004:
  %t8292 = icmp eq i64 %a0, %t8280
  %t8293 = select i1 %t8292, i64 257, i64 1
  br label %fixmerge2006
fixslow2005:
  %t8294 = call i64 @rt_num_eq(i64 %a0, i64 %t8280)
  br label %fixmerge2006
fixmerge2006:
  %t8295 = phi i64 [ %t8293, %fixfast2004 ], [ %t8294, %fixslow2005 ]
  br label %merge2003
merge2003:
  %t8296 = phi i64 [ 257, %then2001 ], [ %t8295, %fixmerge2006 ]
  %t8297 = icmp ne i64 %t8296, 1
  br i1 %t8297, label %then2007, label %else2008
then2007:
  %t8298 = and i64 %self, -8
  %t8299 = inttoptr i64 %t8298 to ptr
  %t8300 = getelementptr i64, ptr %t8299, i64 2
  %t8301 = load i64, ptr %t8300
  %t8302 = call i64 @rt_record_ref(i64 %t8301, i64 24)
  %t8303 = and i64 %self, -8
  %t8304 = inttoptr i64 %t8303 to ptr
  %t8305 = getelementptr i64, ptr %t8304, i64 2
  %t8306 = load i64, ptr %t8305
  %t8307 = and i64 %self, -8
  %t8308 = inttoptr i64 %t8307 to ptr
  %t8309 = getelementptr i64, ptr %t8308, i64 1
  %t8310 = load i64, ptr %t8309
  %t8311 = call i64 @rt_record_set(i64 %t8306, i64 24, i64 %t8310)
  %t8312 = and i64 %self, -8
  %t8313 = inttoptr i64 %t8312 to ptr
  %t8314 = getelementptr i64, ptr %t8313, i64 3
  %t8315 = load i64, ptr %t8314
  %t8316 = and i64 %self, -8
  %t8317 = inttoptr i64 %t8316 to ptr
  %t8318 = getelementptr i64, ptr %t8317, i64 1
  %t8319 = load i64, ptr %t8318
  %t8320 = call i64 @rt_substring(i64 %t8315, i64 %t8302, i64 %t8319)
  ret i64 %t8320
else2008:
  %t8321 = and i64 %self, -8
  %t8322 = inttoptr i64 %t8321 to ptr
  %t8323 = getelementptr i64, ptr %t8322, i64 3
  %t8324 = load i64, ptr %t8323
  %t8325 = call i64 @rt_string_ref(i64 %t8324, i64 %a0)
  %t8326 = load i64, ptr @"scheme.base:char=?"
  call void @rt_check_callable(i64 %t8326)
  %t8327 = and i64 %t8326, -8
  %t8328 = inttoptr i64 %t8327 to ptr
  %t8329 = load i64, ptr %t8328
  %t8330 = inttoptr i64 %t8329 to ptr
  %t8331 = call fastcc i64%t8330(i64 %t8326, i64 2, i64 %t8325, i64 2569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8332 = icmp ne i64 %t8331, 1
  br i1 %t8332, label %then2009, label %else2010
then2009:
  %t8333 = and i64 %self, -8
  %t8334 = inttoptr i64 %t8333 to ptr
  %t8335 = getelementptr i64, ptr %t8334, i64 2
  %t8336 = load i64, ptr %t8335
  %t8337 = call i64 @rt_record_ref(i64 %t8336, i64 24)
  %t8338 = and i64 %self, -8
  %t8339 = inttoptr i64 %t8338 to ptr
  %t8340 = getelementptr i64, ptr %t8339, i64 2
  %t8341 = load i64, ptr %t8340
  %t8342 = or i64 %a0, 8
  %t8343 = and i64 %t8342, 7
  %t8344 = icmp eq i64 %t8343, 0
  br i1 %t8344, label %fixfast2011, label %fixslow2012
fixfast2011:
  %t8345 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t8346 = extractvalue {i64, i1} %t8345, 0
  %t8347 = extractvalue {i64, i1} %t8345, 1
  br i1 %t8347, label %fixslow2012, label %fixmerge2013
fixslow2012:
  %t8348 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge2013
fixmerge2013:
  %t8349 = phi i64 [ %t8346, %fixfast2011 ], [ %t8348, %fixslow2012 ]
  %t8350 = call i64 @rt_record_set(i64 %t8341, i64 24, i64 %t8349)
  %t8351 = and i64 %self, -8
  %t8352 = inttoptr i64 %t8351 to ptr
  %t8353 = getelementptr i64, ptr %t8352, i64 3
  %t8354 = load i64, ptr %t8353
  %t8355 = call i64 @rt_substring(i64 %t8354, i64 %t8337, i64 %a0)
  ret i64 %t8355
else2010:
  %t8356 = or i64 %a0, 8
  %t8357 = and i64 %t8356, 7
  %t8358 = icmp eq i64 %t8357, 0
  br i1 %t8358, label %fixfast2014, label %fixslow2015
fixfast2014:
  %t8359 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t8360 = extractvalue {i64, i1} %t8359, 0
  %t8361 = extractvalue {i64, i1} %t8359, 1
  br i1 %t8361, label %fixslow2015, label %fixmerge2016
fixslow2015:
  %t8362 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge2016
fixmerge2016:
  %t8363 = phi i64 [ %t8360, %fixfast2014 ], [ %t8362, %fixslow2015 ]
  %t8364 = musttail call fastcc i64 @"scheme.base:code_1323"(i64 %self, i64 1, i64 %t8363, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8364
}

define fastcc i64 @"scheme.base:code:read-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8365 = icmp sge i64 %argc, 0
  br i1 %t8365, label %argok2018, label %arityerr2017
arityerr2017:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.595)
  unreachable
argok2018:
  %t8366 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8366
  %t8367 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8367
  %t8368 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8368
  %t8369 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8369
  %t8370 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8370
  %t8371 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8371
  %t8372 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8372
  %t8373 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8373
  %t8374 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t8375 = call i64 @rt_null_p(i64 %t8374)
  %t8376 = icmp ne i64 %t8375, 1
  br i1 %t8376, label %then2019, label %else2020
then2019:
  %t8377 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8377)
  %t8378 = and i64 %t8377, -8
  %t8379 = inttoptr i64 %t8378 to ptr
  %t8380 = load i64, ptr %t8379
  %t8381 = inttoptr i64 %t8380 to ptr
  %t8382 = call fastcc i64%t8381(i64 %t8377, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8383 = load i64, ptr @.sym.slot.597
  %t8384 = icmp eq i64 %t8383, 0
  br i1 %t8384, label %intern2022, label %interned2023
intern2022:
  %t8385 = call i64 @rt_intern(ptr @.str.sym.596)
  store i64 %t8385, ptr @.sym.slot.597
  br label %interned2023
interned2023:
  %t8386 = phi i64 [ %t8383, %then2019 ], [ %t8385, %intern2022 ]
  %t8387 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8387)
  %t8388 = and i64 %t8387, -8
  %t8389 = inttoptr i64 %t8388 to ptr
  %t8390 = load i64, ptr %t8389
  %t8391 = inttoptr i64 %t8390 to ptr
  %t8392 = call fastcc i64%t8391(i64 %t8387, i64 2, i64 %t8382, i64 %t8386, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2021
else2020:
  %t8393 = call i64 @rt_car(i64 %t8374)
  %t8394 = call i64 @rt_cdr(i64 %t8374)
  %t8395 = load i64, ptr @.sym.slot.597
  %t8396 = icmp eq i64 %t8395, 0
  br i1 %t8396, label %intern2024, label %interned2025
intern2024:
  %t8397 = call i64 @rt_intern(ptr @.str.sym.596)
  store i64 %t8397, ptr @.sym.slot.597
  br label %interned2025
interned2025:
  %t8398 = phi i64 [ %t8395, %else2020 ], [ %t8397, %intern2024 ]
  %t8399 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8399)
  %t8400 = and i64 %t8399, -8
  %t8401 = inttoptr i64 %t8400 to ptr
  %t8402 = load i64, ptr %t8401
  %t8403 = inttoptr i64 %t8402 to ptr
  %t8404 = call fastcc i64%t8403(i64 %t8399, i64 3, i64 %t8393, i64 %t8394, i64 %t8398, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2021
merge2021:
  %t8405 = phi i64 [ %t8392, %interned2023 ], [ %t8404, %interned2025 ]
  %t8406 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8406)
  %t8407 = and i64 %t8406, -8
  %t8408 = inttoptr i64 %t8407 to ptr
  %t8409 = load i64, ptr %t8408
  %t8410 = inttoptr i64 %t8409 to ptr
  %t8411 = call fastcc i64%t8410(i64 %t8406, i64 1, i64 %t8405, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8412 = icmp ne i64 %t8411, 1
  br i1 %t8412, label %then2026, label %else2027
then2026:
  %t8413 = call i64 @rt_eof_object()
  ret i64 %t8413
else2027:
  %t8414 = load i64, ptr @"emit.internal:%port-buf"
  %t8415 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8414, i64 1, i64 %t8405, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8416 = call i64 @rt_string_length(i64 %t8415)
  %t8417 = call ptr @rt_alloc_words(i64 5)
  %t8418 = ptrtoint ptr %t8417 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1323" to i64), ptr %t8417
  %t8419 = or i64 %t8418, 4
  %t8420 = getelementptr i64, ptr %t8417, i64 1
  store i64 %t8416, ptr %t8420
  %t8421 = getelementptr i64, ptr %t8417, i64 2
  store i64 %t8405, ptr %t8421
  %t8422 = getelementptr i64, ptr %t8417, i64 3
  store i64 %t8415, ptr %t8422
  %t8423 = getelementptr i64, ptr %t8417, i64 4
  store i64 %t8419, ptr %t8423
  %t8424 = call i64 @rt_record_ref(i64 %t8405, i64 24)
  %t8425 = musttail call fastcc i64 @"scheme.base:code_1323"(i64 %t8419, i64 1, i64 %t8424, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8425
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8426 = call i64 @rt_null_p(i64 2)
  %t8427 = icmp ne i64 %t8426, 1
  br i1 %t8427, label %then2028, label %else2029
then2028:
  %t8428 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8428)
  %t8429 = and i64 %t8428, -8
  %t8430 = inttoptr i64 %t8429 to ptr
  %t8431 = load i64, ptr %t8430
  %t8432 = inttoptr i64 %t8431 to ptr
  %t8433 = call fastcc i64%t8432(i64 %t8428, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8434 = load i64, ptr @.sym.slot.597
  %t8435 = icmp eq i64 %t8434, 0
  br i1 %t8435, label %intern2031, label %interned2032
intern2031:
  %t8436 = call i64 @rt_intern(ptr @.str.sym.596)
  store i64 %t8436, ptr @.sym.slot.597
  br label %interned2032
interned2032:
  %t8437 = phi i64 [ %t8434, %then2028 ], [ %t8436, %intern2031 ]
  %t8438 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8438)
  %t8439 = and i64 %t8438, -8
  %t8440 = inttoptr i64 %t8439 to ptr
  %t8441 = load i64, ptr %t8440
  %t8442 = inttoptr i64 %t8441 to ptr
  %t8443 = call fastcc i64%t8442(i64 %t8438, i64 2, i64 %t8433, i64 %t8437, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2030
else2029:
  %t8444 = call i64 @rt_car(i64 2)
  %t8445 = call i64 @rt_cdr(i64 2)
  %t8446 = load i64, ptr @.sym.slot.597
  %t8447 = icmp eq i64 %t8446, 0
  br i1 %t8447, label %intern2033, label %interned2034
intern2033:
  %t8448 = call i64 @rt_intern(ptr @.str.sym.596)
  store i64 %t8448, ptr @.sym.slot.597
  br label %interned2034
interned2034:
  %t8449 = phi i64 [ %t8446, %else2029 ], [ %t8448, %intern2033 ]
  %t8450 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8450)
  %t8451 = and i64 %t8450, -8
  %t8452 = inttoptr i64 %t8451 to ptr
  %t8453 = load i64, ptr %t8452
  %t8454 = inttoptr i64 %t8453 to ptr
  %t8455 = call fastcc i64%t8454(i64 %t8450, i64 3, i64 %t8444, i64 %t8445, i64 %t8449, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2030
merge2030:
  %t8456 = phi i64 [ %t8443, %interned2032 ], [ %t8455, %interned2034 ]
  %t8457 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8457)
  %t8458 = and i64 %t8457, -8
  %t8459 = inttoptr i64 %t8458 to ptr
  %t8460 = load i64, ptr %t8459
  %t8461 = inttoptr i64 %t8460 to ptr
  %t8462 = call fastcc i64%t8461(i64 %t8457, i64 1, i64 %t8456, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8463 = icmp ne i64 %t8462, 1
  br i1 %t8463, label %then2035, label %else2036
then2035:
  %t8464 = call i64 @rt_eof_object()
  ret i64 %t8464
else2036:
  %t8465 = load i64, ptr @"emit.internal:%port-buf"
  %t8466 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8465, i64 1, i64 %t8456, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8467 = call i64 @rt_string_length(i64 %t8466)
  %t8468 = call ptr @rt_alloc_words(i64 5)
  %t8469 = ptrtoint ptr %t8468 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1323" to i64), ptr %t8468
  %t8470 = or i64 %t8469, 4
  %t8471 = getelementptr i64, ptr %t8468, i64 1
  store i64 %t8467, ptr %t8471
  %t8472 = getelementptr i64, ptr %t8468, i64 2
  store i64 %t8456, ptr %t8472
  %t8473 = getelementptr i64, ptr %t8468, i64 3
  store i64 %t8466, ptr %t8473
  %t8474 = getelementptr i64, ptr %t8468, i64 4
  store i64 %t8470, ptr %t8474
  %t8475 = call i64 @rt_record_ref(i64 %t8456, i64 24)
  %t8476 = musttail call fastcc i64 @"scheme.base:code_1323"(i64 %t8470, i64 1, i64 %t8475, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8476
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cread-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8477 = icmp ne i64 1, 1
  br i1 %t8477, label %then2037, label %else2038
then2037:
  %t8478 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8478)
  %t8479 = and i64 %t8478, -8
  %t8480 = inttoptr i64 %t8479 to ptr
  %t8481 = load i64, ptr %t8480
  %t8482 = inttoptr i64 %t8481 to ptr
  %t8483 = call fastcc i64%t8482(i64 %t8478, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8484 = load i64, ptr @.sym.slot.597
  %t8485 = icmp eq i64 %t8484, 0
  br i1 %t8485, label %intern2040, label %interned2041
intern2040:
  %t8486 = call i64 @rt_intern(ptr @.str.sym.596)
  store i64 %t8486, ptr @.sym.slot.597
  br label %interned2041
interned2041:
  %t8487 = phi i64 [ %t8484, %then2037 ], [ %t8486, %intern2040 ]
  %t8488 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8488)
  %t8489 = and i64 %t8488, -8
  %t8490 = inttoptr i64 %t8489 to ptr
  %t8491 = load i64, ptr %t8490
  %t8492 = inttoptr i64 %t8491 to ptr
  %t8493 = call fastcc i64%t8492(i64 %t8488, i64 2, i64 %t8483, i64 %t8487, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2039
else2038:
  %t8494 = load i64, ptr @.sym.slot.597
  %t8495 = icmp eq i64 %t8494, 0
  br i1 %t8495, label %intern2042, label %interned2043
intern2042:
  %t8496 = call i64 @rt_intern(ptr @.str.sym.596)
  store i64 %t8496, ptr @.sym.slot.597
  br label %interned2043
interned2043:
  %t8497 = phi i64 [ %t8494, %else2038 ], [ %t8496, %intern2042 ]
  %t8498 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8498)
  %t8499 = and i64 %t8498, -8
  %t8500 = inttoptr i64 %t8499 to ptr
  %t8501 = load i64, ptr %t8500
  %t8502 = inttoptr i64 %t8501 to ptr
  %t8503 = call fastcc i64%t8502(i64 %t8498, i64 3, i64 %a0, i64 2, i64 %t8497, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2039
merge2039:
  %t8504 = phi i64 [ %t8493, %interned2041 ], [ %t8503, %interned2043 ]
  %t8505 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8505)
  %t8506 = and i64 %t8505, -8
  %t8507 = inttoptr i64 %t8506 to ptr
  %t8508 = load i64, ptr %t8507
  %t8509 = inttoptr i64 %t8508 to ptr
  %t8510 = call fastcc i64%t8509(i64 %t8505, i64 1, i64 %t8504, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8511 = icmp ne i64 %t8510, 1
  br i1 %t8511, label %then2044, label %else2045
then2044:
  %t8512 = call i64 @rt_eof_object()
  ret i64 %t8512
else2045:
  %t8513 = load i64, ptr @"emit.internal:%port-buf"
  %t8514 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8513, i64 1, i64 %t8504, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8515 = call i64 @rt_string_length(i64 %t8514)
  %t8516 = call ptr @rt_alloc_words(i64 5)
  %t8517 = ptrtoint ptr %t8516 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1323" to i64), ptr %t8516
  %t8518 = or i64 %t8517, 4
  %t8519 = getelementptr i64, ptr %t8516, i64 1
  store i64 %t8515, ptr %t8519
  %t8520 = getelementptr i64, ptr %t8516, i64 2
  store i64 %t8504, ptr %t8520
  %t8521 = getelementptr i64, ptr %t8516, i64 3
  store i64 %t8514, ptr %t8521
  %t8522 = getelementptr i64, ptr %t8516, i64 4
  store i64 %t8518, ptr %t8522
  %t8523 = call i64 @rt_record_ref(i64 %t8504, i64 24)
  %t8524 = musttail call fastcc i64 @"scheme.base:code_1323"(i64 %t8518, i64 1, i64 %t8523, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8524
}

define fastcc i64 @"scheme.base:code:read-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8528 = icmp sge i64 %argc, 1
  br i1 %t8528, label %argok2047, label %arityerr2046
arityerr2046:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.599)
  unreachable
argok2047:
  %t8529 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8529
  %t8530 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8530
  %t8531 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8531
  %t8532 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8532
  %t8533 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8533
  %t8534 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8534
  %t8535 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8535
  %t8536 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8536
  %t8537 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t8538 = call i64 @rt_null_p(i64 %t8537)
  %t8539 = icmp ne i64 %t8538, 1
  br i1 %t8539, label %then2048, label %else2049
then2048:
  %t8540 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8540)
  %t8541 = and i64 %t8540, -8
  %t8542 = inttoptr i64 %t8541 to ptr
  %t8543 = load i64, ptr %t8542
  %t8544 = inttoptr i64 %t8543 to ptr
  %t8545 = call fastcc i64%t8544(i64 %t8540, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8546 = load i64, ptr @.sym.slot.601
  %t8547 = icmp eq i64 %t8546, 0
  br i1 %t8547, label %intern2051, label %interned2052
intern2051:
  %t8548 = call i64 @rt_intern(ptr @.str.sym.600)
  store i64 %t8548, ptr @.sym.slot.601
  br label %interned2052
interned2052:
  %t8549 = phi i64 [ %t8546, %then2048 ], [ %t8548, %intern2051 ]
  %t8550 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8550)
  %t8551 = and i64 %t8550, -8
  %t8552 = inttoptr i64 %t8551 to ptr
  %t8553 = load i64, ptr %t8552
  %t8554 = inttoptr i64 %t8553 to ptr
  %t8555 = call fastcc i64%t8554(i64 %t8550, i64 2, i64 %t8545, i64 %t8549, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2050
else2049:
  %t8556 = call i64 @rt_car(i64 %t8537)
  %t8557 = call i64 @rt_cdr(i64 %t8537)
  %t8558 = load i64, ptr @.sym.slot.601
  %t8559 = icmp eq i64 %t8558, 0
  br i1 %t8559, label %intern2053, label %interned2054
intern2053:
  %t8560 = call i64 @rt_intern(ptr @.str.sym.600)
  store i64 %t8560, ptr @.sym.slot.601
  br label %interned2054
interned2054:
  %t8561 = phi i64 [ %t8558, %else2049 ], [ %t8560, %intern2053 ]
  %t8562 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8562)
  %t8563 = and i64 %t8562, -8
  %t8564 = inttoptr i64 %t8563 to ptr
  %t8565 = load i64, ptr %t8564
  %t8566 = inttoptr i64 %t8565 to ptr
  %t8567 = call fastcc i64%t8566(i64 %t8562, i64 3, i64 %t8556, i64 %t8557, i64 %t8561, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2050
merge2050:
  %t8568 = phi i64 [ %t8555, %interned2052 ], [ %t8567, %interned2054 ]
  %t8569 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8569)
  %t8570 = and i64 %t8569, -8
  %t8571 = inttoptr i64 %t8570 to ptr
  %t8572 = load i64, ptr %t8571
  %t8573 = inttoptr i64 %t8572 to ptr
  %t8574 = call fastcc i64%t8573(i64 %t8569, i64 1, i64 %t8568, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8575 = icmp ne i64 %t8574, 1
  br i1 %t8575, label %then2055, label %else2056
then2055:
  %t8576 = call i64 @rt_eof_object()
  ret i64 %t8576
else2056:
  %t8577 = load i64, ptr @"emit.internal:%port-buf"
  %t8578 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8577, i64 1, i64 %t8568, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8579 = call i64 @rt_string_length(i64 %t8578)
  %t8580 = call i64 @rt_record_ref(i64 %t8568, i64 24)
  %t8581 = or i64 %t8580, %a0
  %t8582 = and i64 %t8581, 7
  %t8583 = icmp eq i64 %t8582, 0
  br i1 %t8583, label %fixfast2057, label %fixslow2058
fixfast2057:
  %t8584 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8580, i64 %a0)
  %t8585 = extractvalue {i64, i1} %t8584, 0
  %t8586 = extractvalue {i64, i1} %t8584, 1
  br i1 %t8586, label %fixslow2058, label %fixmerge2059
fixslow2058:
  %t8587 = call i64 @rt_add(i64 %t8580, i64 %a0)
  br label %fixmerge2059
fixmerge2059:
  %t8588 = phi i64 [ %t8585, %fixfast2057 ], [ %t8587, %fixslow2058 ]
  %t8589 = or i64 %t8579, %t8588
  %t8590 = and i64 %t8589, 7
  %t8591 = icmp eq i64 %t8590, 0
  br i1 %t8591, label %fixfast2060, label %fixslow2061
fixfast2060:
  %t8592 = icmp slt i64 %t8579, %t8588
  %t8593 = select i1 %t8592, i64 257, i64 1
  br label %fixmerge2062
fixslow2061:
  %t8594 = call i64 @rt_lt(i64 %t8579, i64 %t8588)
  br label %fixmerge2062
fixmerge2062:
  %t8595 = phi i64 [ %t8593, %fixfast2060 ], [ %t8594, %fixslow2061 ]
  %t8596 = icmp ne i64 %t8595, 1
  br i1 %t8596, label %then2063, label %else2064
then2063:
  br label %merge2065
else2064:
  %t8597 = or i64 %t8580, %a0
  %t8598 = and i64 %t8597, 7
  %t8599 = icmp eq i64 %t8598, 0
  br i1 %t8599, label %fixfast2066, label %fixslow2067
fixfast2066:
  %t8600 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8580, i64 %a0)
  %t8601 = extractvalue {i64, i1} %t8600, 0
  %t8602 = extractvalue {i64, i1} %t8600, 1
  br i1 %t8602, label %fixslow2067, label %fixmerge2068
fixslow2067:
  %t8603 = call i64 @rt_add(i64 %t8580, i64 %a0)
  br label %fixmerge2068
fixmerge2068:
  %t8604 = phi i64 [ %t8601, %fixfast2066 ], [ %t8603, %fixslow2067 ]
  br label %merge2065
merge2065:
  %t8605 = phi i64 [ %t8579, %then2063 ], [ %t8604, %fixmerge2068 ]
  %t8606 = call i64 @rt_record_set(i64 %t8568, i64 24, i64 %t8605)
  %t8607 = call i64 @rt_substring(i64 %t8578, i64 %t8580, i64 %t8605)
  ret i64 %t8607
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8608 = call i64 @rt_null_p(i64 2)
  %t8609 = icmp ne i64 %t8608, 1
  br i1 %t8609, label %then2069, label %else2070
then2069:
  %t8610 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8610)
  %t8611 = and i64 %t8610, -8
  %t8612 = inttoptr i64 %t8611 to ptr
  %t8613 = load i64, ptr %t8612
  %t8614 = inttoptr i64 %t8613 to ptr
  %t8615 = call fastcc i64%t8614(i64 %t8610, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8616 = load i64, ptr @.sym.slot.601
  %t8617 = icmp eq i64 %t8616, 0
  br i1 %t8617, label %intern2072, label %interned2073
intern2072:
  %t8618 = call i64 @rt_intern(ptr @.str.sym.600)
  store i64 %t8618, ptr @.sym.slot.601
  br label %interned2073
interned2073:
  %t8619 = phi i64 [ %t8616, %then2069 ], [ %t8618, %intern2072 ]
  %t8620 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8620)
  %t8621 = and i64 %t8620, -8
  %t8622 = inttoptr i64 %t8621 to ptr
  %t8623 = load i64, ptr %t8622
  %t8624 = inttoptr i64 %t8623 to ptr
  %t8625 = call fastcc i64%t8624(i64 %t8620, i64 2, i64 %t8615, i64 %t8619, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2071
else2070:
  %t8626 = call i64 @rt_car(i64 2)
  %t8627 = call i64 @rt_cdr(i64 2)
  %t8628 = load i64, ptr @.sym.slot.601
  %t8629 = icmp eq i64 %t8628, 0
  br i1 %t8629, label %intern2074, label %interned2075
intern2074:
  %t8630 = call i64 @rt_intern(ptr @.str.sym.600)
  store i64 %t8630, ptr @.sym.slot.601
  br label %interned2075
interned2075:
  %t8631 = phi i64 [ %t8628, %else2070 ], [ %t8630, %intern2074 ]
  %t8632 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8632)
  %t8633 = and i64 %t8632, -8
  %t8634 = inttoptr i64 %t8633 to ptr
  %t8635 = load i64, ptr %t8634
  %t8636 = inttoptr i64 %t8635 to ptr
  %t8637 = call fastcc i64%t8636(i64 %t8632, i64 3, i64 %t8626, i64 %t8627, i64 %t8631, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2071
merge2071:
  %t8638 = phi i64 [ %t8625, %interned2073 ], [ %t8637, %interned2075 ]
  %t8639 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8639)
  %t8640 = and i64 %t8639, -8
  %t8641 = inttoptr i64 %t8640 to ptr
  %t8642 = load i64, ptr %t8641
  %t8643 = inttoptr i64 %t8642 to ptr
  %t8644 = call fastcc i64%t8643(i64 %t8639, i64 1, i64 %t8638, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8645 = icmp ne i64 %t8644, 1
  br i1 %t8645, label %then2076, label %else2077
then2076:
  %t8646 = call i64 @rt_eof_object()
  ret i64 %t8646
else2077:
  %t8647 = load i64, ptr @"emit.internal:%port-buf"
  %t8648 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8647, i64 1, i64 %t8638, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8649 = call i64 @rt_string_length(i64 %t8648)
  %t8650 = call i64 @rt_record_ref(i64 %t8638, i64 24)
  %t8651 = or i64 %t8650, %a0
  %t8652 = and i64 %t8651, 7
  %t8653 = icmp eq i64 %t8652, 0
  br i1 %t8653, label %fixfast2078, label %fixslow2079
fixfast2078:
  %t8654 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8650, i64 %a0)
  %t8655 = extractvalue {i64, i1} %t8654, 0
  %t8656 = extractvalue {i64, i1} %t8654, 1
  br i1 %t8656, label %fixslow2079, label %fixmerge2080
fixslow2079:
  %t8657 = call i64 @rt_add(i64 %t8650, i64 %a0)
  br label %fixmerge2080
fixmerge2080:
  %t8658 = phi i64 [ %t8655, %fixfast2078 ], [ %t8657, %fixslow2079 ]
  %t8659 = or i64 %t8649, %t8658
  %t8660 = and i64 %t8659, 7
  %t8661 = icmp eq i64 %t8660, 0
  br i1 %t8661, label %fixfast2081, label %fixslow2082
fixfast2081:
  %t8662 = icmp slt i64 %t8649, %t8658
  %t8663 = select i1 %t8662, i64 257, i64 1
  br label %fixmerge2083
fixslow2082:
  %t8664 = call i64 @rt_lt(i64 %t8649, i64 %t8658)
  br label %fixmerge2083
fixmerge2083:
  %t8665 = phi i64 [ %t8663, %fixfast2081 ], [ %t8664, %fixslow2082 ]
  %t8666 = icmp ne i64 %t8665, 1
  br i1 %t8666, label %then2084, label %else2085
then2084:
  br label %merge2086
else2085:
  %t8667 = or i64 %t8650, %a0
  %t8668 = and i64 %t8667, 7
  %t8669 = icmp eq i64 %t8668, 0
  br i1 %t8669, label %fixfast2087, label %fixslow2088
fixfast2087:
  %t8670 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8650, i64 %a0)
  %t8671 = extractvalue {i64, i1} %t8670, 0
  %t8672 = extractvalue {i64, i1} %t8670, 1
  br i1 %t8672, label %fixslow2088, label %fixmerge2089
fixslow2088:
  %t8673 = call i64 @rt_add(i64 %t8650, i64 %a0)
  br label %fixmerge2089
fixmerge2089:
  %t8674 = phi i64 [ %t8671, %fixfast2087 ], [ %t8673, %fixslow2088 ]
  br label %merge2086
merge2086:
  %t8675 = phi i64 [ %t8649, %then2084 ], [ %t8674, %fixmerge2089 ]
  %t8676 = call i64 @rt_record_set(i64 %t8638, i64 24, i64 %t8675)
  %t8677 = call i64 @rt_substring(i64 %t8648, i64 %t8650, i64 %t8675)
  ret i64 %t8677
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cread-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8678 = icmp ne i64 1, 1
  br i1 %t8678, label %then2090, label %else2091
then2090:
  %t8679 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8679)
  %t8680 = and i64 %t8679, -8
  %t8681 = inttoptr i64 %t8680 to ptr
  %t8682 = load i64, ptr %t8681
  %t8683 = inttoptr i64 %t8682 to ptr
  %t8684 = call fastcc i64%t8683(i64 %t8679, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8685 = load i64, ptr @.sym.slot.601
  %t8686 = icmp eq i64 %t8685, 0
  br i1 %t8686, label %intern2093, label %interned2094
intern2093:
  %t8687 = call i64 @rt_intern(ptr @.str.sym.600)
  store i64 %t8687, ptr @.sym.slot.601
  br label %interned2094
interned2094:
  %t8688 = phi i64 [ %t8685, %then2090 ], [ %t8687, %intern2093 ]
  %t8689 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8689)
  %t8690 = and i64 %t8689, -8
  %t8691 = inttoptr i64 %t8690 to ptr
  %t8692 = load i64, ptr %t8691
  %t8693 = inttoptr i64 %t8692 to ptr
  %t8694 = call fastcc i64%t8693(i64 %t8689, i64 2, i64 %t8684, i64 %t8688, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2092
else2091:
  %t8695 = load i64, ptr @.sym.slot.601
  %t8696 = icmp eq i64 %t8695, 0
  br i1 %t8696, label %intern2095, label %interned2096
intern2095:
  %t8697 = call i64 @rt_intern(ptr @.str.sym.600)
  store i64 %t8697, ptr @.sym.slot.601
  br label %interned2096
interned2096:
  %t8698 = phi i64 [ %t8695, %else2091 ], [ %t8697, %intern2095 ]
  %t8699 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8699)
  %t8700 = and i64 %t8699, -8
  %t8701 = inttoptr i64 %t8700 to ptr
  %t8702 = load i64, ptr %t8701
  %t8703 = inttoptr i64 %t8702 to ptr
  %t8704 = call fastcc i64%t8703(i64 %t8699, i64 3, i64 %a1, i64 2, i64 %t8698, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2092
merge2092:
  %t8705 = phi i64 [ %t8694, %interned2094 ], [ %t8704, %interned2096 ]
  %t8706 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8706)
  %t8707 = and i64 %t8706, -8
  %t8708 = inttoptr i64 %t8707 to ptr
  %t8709 = load i64, ptr %t8708
  %t8710 = inttoptr i64 %t8709 to ptr
  %t8711 = call fastcc i64%t8710(i64 %t8706, i64 1, i64 %t8705, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8712 = icmp ne i64 %t8711, 1
  br i1 %t8712, label %then2097, label %else2098
then2097:
  %t8713 = call i64 @rt_eof_object()
  ret i64 %t8713
else2098:
  %t8714 = load i64, ptr @"emit.internal:%port-buf"
  %t8715 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8714, i64 1, i64 %t8705, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8716 = call i64 @rt_string_length(i64 %t8715)
  %t8717 = call i64 @rt_record_ref(i64 %t8705, i64 24)
  %t8718 = or i64 %t8717, %a0
  %t8719 = and i64 %t8718, 7
  %t8720 = icmp eq i64 %t8719, 0
  br i1 %t8720, label %fixfast2099, label %fixslow2100
fixfast2099:
  %t8721 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8717, i64 %a0)
  %t8722 = extractvalue {i64, i1} %t8721, 0
  %t8723 = extractvalue {i64, i1} %t8721, 1
  br i1 %t8723, label %fixslow2100, label %fixmerge2101
fixslow2100:
  %t8724 = call i64 @rt_add(i64 %t8717, i64 %a0)
  br label %fixmerge2101
fixmerge2101:
  %t8725 = phi i64 [ %t8722, %fixfast2099 ], [ %t8724, %fixslow2100 ]
  %t8726 = or i64 %t8716, %t8725
  %t8727 = and i64 %t8726, 7
  %t8728 = icmp eq i64 %t8727, 0
  br i1 %t8728, label %fixfast2102, label %fixslow2103
fixfast2102:
  %t8729 = icmp slt i64 %t8716, %t8725
  %t8730 = select i1 %t8729, i64 257, i64 1
  br label %fixmerge2104
fixslow2103:
  %t8731 = call i64 @rt_lt(i64 %t8716, i64 %t8725)
  br label %fixmerge2104
fixmerge2104:
  %t8732 = phi i64 [ %t8730, %fixfast2102 ], [ %t8731, %fixslow2103 ]
  %t8733 = icmp ne i64 %t8732, 1
  br i1 %t8733, label %then2105, label %else2106
then2105:
  br label %merge2107
else2106:
  %t8734 = or i64 %t8717, %a0
  %t8735 = and i64 %t8734, 7
  %t8736 = icmp eq i64 %t8735, 0
  br i1 %t8736, label %fixfast2108, label %fixslow2109
fixfast2108:
  %t8737 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8717, i64 %a0)
  %t8738 = extractvalue {i64, i1} %t8737, 0
  %t8739 = extractvalue {i64, i1} %t8737, 1
  br i1 %t8739, label %fixslow2109, label %fixmerge2110
fixslow2109:
  %t8740 = call i64 @rt_add(i64 %t8717, i64 %a0)
  br label %fixmerge2110
fixmerge2110:
  %t8741 = phi i64 [ %t8738, %fixfast2108 ], [ %t8740, %fixslow2109 ]
  br label %merge2107
merge2107:
  %t8742 = phi i64 [ %t8716, %then2105 ], [ %t8741, %fixmerge2110 ]
  %t8743 = call i64 @rt_record_set(i64 %t8705, i64 24, i64 %t8742)
  %t8744 = call i64 @rt_substring(i64 %t8715, i64 %t8717, i64 %t8742)
  ret i64 %t8744
}

define fastcc i64 @"scheme.base:code:open-output-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8748 = icmp eq i64 %argc, 0
  br i1 %t8748, label %argok2112, label %arityerr2111
arityerr2111:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.603)
  unreachable
argok2112:
  %t8749 = call i64 @rt_port_open_output_string()
  %t8750 = icmp ne i64 %t8749, 1
  br i1 %t8750, label %then2113, label %else2114
then2113:
  %t8751 = call i64 @rt_port_output_storage(i64 %t8749)
  %t8752 = load i64, ptr @"emit.internal:%make-port"
  %t8753 = musttail call fastcc i64 @"emit.internal:code:%make-port"(i64 %t8752, i64 6, i64 %t8749, i64 1, i64 %t8751, i64 0, i64 257, i64 1, i64 0, i64 0, ptr null)
  ret i64 %t8753
else2114:
  %t8754 = load i64, ptr @.sym.slot.605
  %t8755 = icmp eq i64 %t8754, 0
  br i1 %t8755, label %intern2115, label %interned2116
intern2115:
  %t8756 = call i64 @rt_intern(ptr @.str.sym.604)
  store i64 %t8756, ptr @.sym.slot.605
  br label %interned2116
interned2116:
  %t8757 = phi i64 [ %t8754, %else2114 ], [ %t8756, %intern2115 ]
  %t8758 = ptrtoint ptr @.str.obj.607 to i64
  %t8759 = or i64 %t8758, 7
  %t8760 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8760)
  %t8761 = and i64 %t8760, -8
  %t8762 = inttoptr i64 %t8761 to ptr
  %t8763 = load i64, ptr %t8762
  %t8764 = inttoptr i64 %t8763 to ptr
  %t8765 = musttail call fastcc i64 %t8764(i64 %t8760, i64 2, i64 %t8757, i64 %t8759, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8765
}

define fastcc i64 @"scheme.base:code:get-output-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8769 = icmp eq i64 %argc, 1
  br i1 %t8769, label %argok2118, label %arityerr2117
arityerr2117:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.609)
  unreachable
argok2118:
  %t8770 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8770)
  %t8771 = and i64 %t8770, -8
  %t8772 = inttoptr i64 %t8771 to ptr
  %t8773 = load i64, ptr %t8772
  %t8774 = inttoptr i64 %t8773 to ptr
  %t8775 = call fastcc i64%t8774(i64 %t8770, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8776 = call i64 @rt_not(i64 %t8775)
  %t8777 = icmp ne i64 %t8776, 1
  br i1 %t8777, label %then2119, label %else2120
then2119:
  %t8778 = load i64, ptr @.sym.slot.611
  %t8779 = icmp eq i64 %t8778, 0
  br i1 %t8779, label %intern2121, label %interned2122
intern2121:
  %t8780 = call i64 @rt_intern(ptr @.str.sym.610)
  store i64 %t8780, ptr @.sym.slot.611
  br label %interned2122
interned2122:
  %t8781 = phi i64 [ %t8778, %then2119 ], [ %t8780, %intern2121 ]
  %t8782 = ptrtoint ptr @.str.obj.579 to i64
  %t8783 = or i64 %t8782, 7
  %t8784 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8784)
  %t8785 = and i64 %t8784, -8
  %t8786 = inttoptr i64 %t8785 to ptr
  %t8787 = load i64, ptr %t8786
  %t8788 = inttoptr i64 %t8787 to ptr
  %t8789 = musttail call fastcc i64 %t8788(i64 %t8784, i64 3, i64 %t8781, i64 %t8783, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8789
else2120:
  %t8790 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t8791 = call i64 @rt_not(i64 %t8790)
  %t8792 = icmp ne i64 %t8791, 1
  br i1 %t8792, label %then2123, label %else2124
then2123:
  %t8793 = load i64, ptr @.sym.slot.611
  %t8794 = icmp eq i64 %t8793, 0
  br i1 %t8794, label %intern2125, label %interned2126
intern2125:
  %t8795 = call i64 @rt_intern(ptr @.str.sym.610)
  store i64 %t8795, ptr @.sym.slot.611
  br label %interned2126
interned2126:
  %t8796 = phi i64 [ %t8793, %then2123 ], [ %t8795, %intern2125 ]
  %t8797 = ptrtoint ptr @.str.obj.613 to i64
  %t8798 = or i64 %t8797, 7
  %t8799 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8799)
  %t8800 = and i64 %t8799, -8
  %t8801 = inttoptr i64 %t8800 to ptr
  %t8802 = load i64, ptr %t8801
  %t8803 = inttoptr i64 %t8802 to ptr
  %t8804 = musttail call fastcc i64 %t8803(i64 %t8799, i64 3, i64 %t8796, i64 %t8798, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8804
else2124:
  %t8805 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t8806 = call i64 @rt_port_get_output_string(i64 %t8805)
  ret i64 %t8806
}

define fastcc i64 @"scheme.base:code:flush-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8810 = icmp sge i64 %argc, 0
  br i1 %t8810, label %argok2128, label %arityerr2127
arityerr2127:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.615)
  unreachable
argok2128:
  %t8811 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8811
  %t8812 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8812
  %t8813 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8813
  %t8814 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8814
  %t8815 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8815
  %t8816 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8816
  %t8817 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8817
  %t8818 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8818
  %t8819 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t8820 = call i64 @rt_null_p(i64 %t8819)
  %t8821 = icmp ne i64 %t8820, 1
  br i1 %t8821, label %then2129, label %else2130
then2129:
  %t8822 = load i64, ptr @"scheme.base:current-output-port"
  call void @rt_check_callable(i64 %t8822)
  %t8823 = and i64 %t8822, -8
  %t8824 = inttoptr i64 %t8823 to ptr
  %t8825 = load i64, ptr %t8824
  %t8826 = inttoptr i64 %t8825 to ptr
  %t8827 = call fastcc i64%t8826(i64 %t8822, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2131
else2130:
  %t8828 = call i64 @rt_car(i64 %t8819)
  br label %merge2131
merge2131:
  %t8829 = phi i64 [ %t8827, %then2129 ], [ %t8828, %else2130 ]
  %t8830 = load i64, ptr @.sym.slot.617
  %t8831 = icmp eq i64 %t8830, 0
  br i1 %t8831, label %intern2132, label %interned2133
intern2132:
  %t8832 = call i64 @rt_intern(ptr @.str.sym.616)
  store i64 %t8832, ptr @.sym.slot.617
  br label %interned2133
interned2133:
  %t8833 = phi i64 [ %t8830, %merge2131 ], [ %t8832, %intern2132 ]
  %t8834 = load i64, ptr @"scheme.base:%check-output-port"
  call void @rt_check_callable(i64 %t8834)
  %t8835 = and i64 %t8834, -8
  %t8836 = inttoptr i64 %t8835 to ptr
  %t8837 = load i64, ptr %t8836
  %t8838 = inttoptr i64 %t8837 to ptr
  %t8839 = call fastcc i64%t8838(i64 %t8834, i64 2, i64 %t8829, i64 %t8833, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8840 = call i64 @rt_record_ref(i64 %t8839, i64 56)
  %t8841 = icmp ne i64 %t8840, 1
  br i1 %t8841, label %then2134, label %else2135
then2134:
  %t8842 = load i64, ptr @"scheme.base:%flush-binary-file"
  call void @rt_check_callable(i64 %t8842)
  %t8843 = and i64 %t8842, -8
  %t8844 = inttoptr i64 %t8843 to ptr
  %t8845 = load i64, ptr %t8844
  %t8846 = inttoptr i64 %t8845 to ptr
  %t8847 = musttail call fastcc i64 %t8846(i64 %t8842, i64 1, i64 %t8839, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8847
else2135:
  %t8848 = call i64 @rt_record_ref(i64 %t8839, i64 0)
  %t8849 = call i64 @rt_port_flush(i64 %t8848)
  ret i64 %t8849
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cflush-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8850 = call i64 @rt_null_p(i64 2)
  %t8851 = icmp ne i64 %t8850, 1
  br i1 %t8851, label %then2136, label %else2137
then2136:
  %t8852 = load i64, ptr @"scheme.base:current-output-port"
  call void @rt_check_callable(i64 %t8852)
  %t8853 = and i64 %t8852, -8
  %t8854 = inttoptr i64 %t8853 to ptr
  %t8855 = load i64, ptr %t8854
  %t8856 = inttoptr i64 %t8855 to ptr
  %t8857 = call fastcc i64%t8856(i64 %t8852, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2138
else2137:
  %t8858 = call i64 @rt_car(i64 2)
  br label %merge2138
merge2138:
  %t8859 = phi i64 [ %t8857, %then2136 ], [ %t8858, %else2137 ]
  %t8860 = load i64, ptr @.sym.slot.617
  %t8861 = icmp eq i64 %t8860, 0
  br i1 %t8861, label %intern2139, label %interned2140
intern2139:
  %t8862 = call i64 @rt_intern(ptr @.str.sym.616)
  store i64 %t8862, ptr @.sym.slot.617
  br label %interned2140
interned2140:
  %t8863 = phi i64 [ %t8860, %merge2138 ], [ %t8862, %intern2139 ]
  %t8864 = load i64, ptr @"scheme.base:%check-output-port"
  call void @rt_check_callable(i64 %t8864)
  %t8865 = and i64 %t8864, -8
  %t8866 = inttoptr i64 %t8865 to ptr
  %t8867 = load i64, ptr %t8866
  %t8868 = inttoptr i64 %t8867 to ptr
  %t8869 = call fastcc i64%t8868(i64 %t8864, i64 2, i64 %t8859, i64 %t8863, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8870 = call i64 @rt_record_ref(i64 %t8869, i64 56)
  %t8871 = icmp ne i64 %t8870, 1
  br i1 %t8871, label %then2141, label %else2142
then2141:
  %t8872 = load i64, ptr @"scheme.base:%flush-binary-file"
  call void @rt_check_callable(i64 %t8872)
  %t8873 = and i64 %t8872, -8
  %t8874 = inttoptr i64 %t8873 to ptr
  %t8875 = load i64, ptr %t8874
  %t8876 = inttoptr i64 %t8875 to ptr
  %t8877 = musttail call fastcc i64 %t8876(i64 %t8872, i64 1, i64 %t8869, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8877
else2142:
  %t8878 = call i64 @rt_record_ref(i64 %t8869, i64 0)
  %t8879 = call i64 @rt_port_flush(i64 %t8878)
  ret i64 %t8879
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cflush-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8880 = icmp ne i64 1, 1
  br i1 %t8880, label %then2143, label %else2144
then2143:
  %t8881 = load i64, ptr @"scheme.base:current-output-port"
  call void @rt_check_callable(i64 %t8881)
  %t8882 = and i64 %t8881, -8
  %t8883 = inttoptr i64 %t8882 to ptr
  %t8884 = load i64, ptr %t8883
  %t8885 = inttoptr i64 %t8884 to ptr
  %t8886 = call fastcc i64%t8885(i64 %t8881, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2145
else2144:
  br label %merge2145
merge2145:
  %t8887 = phi i64 [ %t8886, %then2143 ], [ %a0, %else2144 ]
  %t8888 = load i64, ptr @.sym.slot.617
  %t8889 = icmp eq i64 %t8888, 0
  br i1 %t8889, label %intern2146, label %interned2147
intern2146:
  %t8890 = call i64 @rt_intern(ptr @.str.sym.616)
  store i64 %t8890, ptr @.sym.slot.617
  br label %interned2147
interned2147:
  %t8891 = phi i64 [ %t8888, %merge2145 ], [ %t8890, %intern2146 ]
  %t8892 = load i64, ptr @"scheme.base:%check-output-port"
  call void @rt_check_callable(i64 %t8892)
  %t8893 = and i64 %t8892, -8
  %t8894 = inttoptr i64 %t8893 to ptr
  %t8895 = load i64, ptr %t8894
  %t8896 = inttoptr i64 %t8895 to ptr
  %t8897 = call fastcc i64%t8896(i64 %t8892, i64 2, i64 %t8887, i64 %t8891, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8898 = call i64 @rt_record_ref(i64 %t8897, i64 56)
  %t8899 = icmp ne i64 %t8898, 1
  br i1 %t8899, label %then2148, label %else2149
then2148:
  %t8900 = load i64, ptr @"scheme.base:%flush-binary-file"
  call void @rt_check_callable(i64 %t8900)
  %t8901 = and i64 %t8900, -8
  %t8902 = inttoptr i64 %t8901 to ptr
  %t8903 = load i64, ptr %t8902
  %t8904 = inttoptr i64 %t8903 to ptr
  %t8905 = musttail call fastcc i64 %t8904(i64 %t8900, i64 1, i64 %t8897, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8905
else2149:
  %t8906 = call i64 @rt_record_ref(i64 %t8897, i64 0)
  %t8907 = call i64 @rt_port_flush(i64 %t8906)
  ret i64 %t8907
}

define fastcc i64 @"scheme.base:code:close-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8911 = icmp eq i64 %argc, 1
  br i1 %t8911, label %argok2151, label %arityerr2150
arityerr2150:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.619)
  unreachable
argok2151:
  %t8912 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t8912)
  %t8913 = and i64 %t8912, -8
  %t8914 = inttoptr i64 %t8913 to ptr
  %t8915 = load i64, ptr %t8914
  %t8916 = inttoptr i64 %t8915 to ptr
  %t8917 = call fastcc i64%t8916(i64 %t8912, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8918 = call i64 @rt_not(i64 %t8917)
  %t8919 = icmp ne i64 %t8918, 1
  br i1 %t8919, label %then2152, label %else2153
then2152:
  %t8920 = load i64, ptr @.sym.slot.621
  %t8921 = icmp eq i64 %t8920, 0
  br i1 %t8921, label %intern2154, label %interned2155
intern2154:
  %t8922 = call i64 @rt_intern(ptr @.str.sym.620)
  store i64 %t8922, ptr @.sym.slot.621
  br label %interned2155
interned2155:
  %t8923 = phi i64 [ %t8920, %then2152 ], [ %t8922, %intern2154 ]
  %t8924 = ptrtoint ptr @.str.obj.623 to i64
  %t8925 = or i64 %t8924, 7
  %t8926 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8926)
  %t8927 = and i64 %t8926, -8
  %t8928 = inttoptr i64 %t8927 to ptr
  %t8929 = load i64, ptr %t8928
  %t8930 = inttoptr i64 %t8929 to ptr
  %t8931 = musttail call fastcc i64 %t8930(i64 %t8926, i64 3, i64 %t8923, i64 %t8925, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8931
else2153:
  %t8932 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8933 = icmp ne i64 %t8932, 1
  br i1 %t8933, label %then2156, label %else2157
then2156:
  %t8934 = icmp ne i64 1, 1
  br i1 %t8934, label %then2158, label %else2159
then2158:
  ret i64 1
else2159:
  ret i64 17
else2157:
  %t8935 = call i64 @rt_record_ref(i64 %a0, i64 8)
  %t8936 = call i64 @rt_not(i64 %t8935)
  %t8937 = icmp ne i64 %t8936, 1
  br i1 %t8937, label %then2160, label %else2161
then2160:
  %t8938 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t8939 = icmp ne i64 %t8938, 1
  br i1 %t8939, label %then2163, label %else2164
then2163:
  %t8940 = load i64, ptr @"scheme.base:%flush-binary-file"
  call void @rt_check_callable(i64 %t8940)
  %t8941 = and i64 %t8940, -8
  %t8942 = inttoptr i64 %t8941 to ptr
  %t8943 = load i64, ptr %t8942
  %t8944 = inttoptr i64 %t8943 to ptr
  %t8945 = call fastcc i64%t8944(i64 %t8940, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2165
else2164:
  %t8946 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t8947 = call i64 @rt_port_close(i64 %t8946)
  br label %merge2165
merge2165:
  %t8948 = phi i64 [ %t8945, %then2163 ], [ %t8947, %else2164 ]
  br label %merge2162
else2161:
  br label %merge2162
merge2162:
  %t8949 = phi i64 [ %t8948, %merge2165 ], [ 17, %else2161 ]
  %t8950 = call i64 @rt_record_set(i64 %a0, i64 40, i64 257)
  %t8951 = icmp ne i64 1, 1
  br i1 %t8951, label %then2166, label %else2167
then2166:
  ret i64 1
else2167:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:close-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8955 = icmp eq i64 %argc, 1
  br i1 %t8955, label %argok2169, label %arityerr2168
arityerr2168:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.625)
  unreachable
argok2169:
  %t8956 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t8956)
  %t8957 = and i64 %t8956, -8
  %t8958 = inttoptr i64 %t8957 to ptr
  %t8959 = load i64, ptr %t8958
  %t8960 = inttoptr i64 %t8959 to ptr
  %t8961 = call fastcc i64%t8960(i64 %t8956, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8962 = icmp ne i64 %t8961, 1
  br i1 %t8962, label %then2170, label %else2171
then2170:
  %t8963 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t8963)
  %t8964 = and i64 %t8963, -8
  %t8965 = inttoptr i64 %t8964 to ptr
  %t8966 = load i64, ptr %t8965
  %t8967 = inttoptr i64 %t8966 to ptr
  %t8968 = musttail call fastcc i64 %t8967(i64 %t8963, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8968
else2171:
  %t8969 = load i64, ptr @.sym.slot.627
  %t8970 = icmp eq i64 %t8969, 0
  br i1 %t8970, label %intern2172, label %interned2173
intern2172:
  %t8971 = call i64 @rt_intern(ptr @.str.sym.626)
  store i64 %t8971, ptr @.sym.slot.627
  br label %interned2173
interned2173:
  %t8972 = phi i64 [ %t8969, %else2171 ], [ %t8971, %intern2172 ]
  %t8973 = ptrtoint ptr @.str.obj.567 to i64
  %t8974 = or i64 %t8973, 7
  %t8975 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8975)
  %t8976 = and i64 %t8975, -8
  %t8977 = inttoptr i64 %t8976 to ptr
  %t8978 = load i64, ptr %t8977
  %t8979 = inttoptr i64 %t8978 to ptr
  %t8980 = musttail call fastcc i64 %t8979(i64 %t8975, i64 3, i64 %t8972, i64 %t8974, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8980
}

define fastcc i64 @"scheme.base:code:close-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8984 = icmp eq i64 %argc, 1
  br i1 %t8984, label %argok2175, label %arityerr2174
arityerr2174:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.629)
  unreachable
argok2175:
  %t8985 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8985)
  %t8986 = and i64 %t8985, -8
  %t8987 = inttoptr i64 %t8986 to ptr
  %t8988 = load i64, ptr %t8987
  %t8989 = inttoptr i64 %t8988 to ptr
  %t8990 = call fastcc i64%t8989(i64 %t8985, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8991 = icmp ne i64 %t8990, 1
  br i1 %t8991, label %then2176, label %else2177
then2176:
  %t8992 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t8992)
  %t8993 = and i64 %t8992, -8
  %t8994 = inttoptr i64 %t8993 to ptr
  %t8995 = load i64, ptr %t8994
  %t8996 = inttoptr i64 %t8995 to ptr
  %t8997 = musttail call fastcc i64 %t8996(i64 %t8992, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8997
else2177:
  %t8998 = load i64, ptr @.sym.slot.631
  %t8999 = icmp eq i64 %t8998, 0
  br i1 %t8999, label %intern2178, label %interned2179
intern2178:
  %t9000 = call i64 @rt_intern(ptr @.str.sym.630)
  store i64 %t9000, ptr @.sym.slot.631
  br label %interned2179
interned2179:
  %t9001 = phi i64 [ %t8998, %else2177 ], [ %t9000, %intern2178 ]
  %t9002 = ptrtoint ptr @.str.obj.579 to i64
  %t9003 = or i64 %t9002, 7
  %t9004 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9004)
  %t9005 = and i64 %t9004, -8
  %t9006 = inttoptr i64 %t9005 to ptr
  %t9007 = load i64, ptr %t9006
  %t9008 = inttoptr i64 %t9007 to ptr
  %t9009 = musttail call fastcc i64 %t9008(i64 %t9004, i64 3, i64 %t9001, i64 %t9003, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9009
}

define fastcc i64 @"scheme.base:code:char-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9013 = icmp sge i64 %argc, 0
  br i1 %t9013, label %argok2181, label %arityerr2180
arityerr2180:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.633)
  unreachable
argok2181:
  %t9014 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9014
  %t9015 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9015
  %t9016 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9016
  %t9017 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9017
  %t9018 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9018
  %t9019 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9019
  %t9020 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9020
  %t9021 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9021
  %t9022 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t9023 = call i64 @rt_null_p(i64 %t9022)
  %t9024 = icmp ne i64 %t9023, 1
  br i1 %t9024, label %then2182, label %else2183
then2182:
  %t9025 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t9025)
  %t9026 = and i64 %t9025, -8
  %t9027 = inttoptr i64 %t9026 to ptr
  %t9028 = load i64, ptr %t9027
  %t9029 = inttoptr i64 %t9028 to ptr
  %t9030 = call fastcc i64%t9029(i64 %t9025, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9031 = load i64, ptr @.sym.slot.635
  %t9032 = icmp eq i64 %t9031, 0
  br i1 %t9032, label %intern2185, label %interned2186
intern2185:
  %t9033 = call i64 @rt_intern(ptr @.str.sym.634)
  store i64 %t9033, ptr @.sym.slot.635
  br label %interned2186
interned2186:
  %t9034 = phi i64 [ %t9031, %then2182 ], [ %t9033, %intern2185 ]
  %t9035 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t9035)
  %t9036 = and i64 %t9035, -8
  %t9037 = inttoptr i64 %t9036 to ptr
  %t9038 = load i64, ptr %t9037
  %t9039 = inttoptr i64 %t9038 to ptr
  %t9040 = call fastcc i64%t9039(i64 %t9035, i64 2, i64 %t9030, i64 %t9034, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2184
else2183:
  %t9041 = call i64 @rt_car(i64 %t9022)
  %t9042 = call i64 @rt_cdr(i64 %t9022)
  %t9043 = load i64, ptr @.sym.slot.635
  %t9044 = icmp eq i64 %t9043, 0
  br i1 %t9044, label %intern2187, label %interned2188
intern2187:
  %t9045 = call i64 @rt_intern(ptr @.str.sym.634)
  store i64 %t9045, ptr @.sym.slot.635
  br label %interned2188
interned2188:
  %t9046 = phi i64 [ %t9043, %else2183 ], [ %t9045, %intern2187 ]
  %t9047 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t9047)
  %t9048 = and i64 %t9047, -8
  %t9049 = inttoptr i64 %t9048 to ptr
  %t9050 = load i64, ptr %t9049
  %t9051 = inttoptr i64 %t9050 to ptr
  %t9052 = call fastcc i64%t9051(i64 %t9047, i64 3, i64 %t9041, i64 %t9042, i64 %t9046, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2184
merge2184:
  %t9053 = phi i64 [ %t9040, %interned2186 ], [ %t9052, %interned2188 ]
  ret i64 257
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9054 = call i64 @rt_null_p(i64 2)
  %t9055 = icmp ne i64 %t9054, 1
  br i1 %t9055, label %then2189, label %else2190
then2189:
  %t9056 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t9056)
  %t9057 = and i64 %t9056, -8
  %t9058 = inttoptr i64 %t9057 to ptr
  %t9059 = load i64, ptr %t9058
  %t9060 = inttoptr i64 %t9059 to ptr
  %t9061 = call fastcc i64%t9060(i64 %t9056, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9062 = load i64, ptr @.sym.slot.635
  %t9063 = icmp eq i64 %t9062, 0
  br i1 %t9063, label %intern2192, label %interned2193
intern2192:
  %t9064 = call i64 @rt_intern(ptr @.str.sym.634)
  store i64 %t9064, ptr @.sym.slot.635
  br label %interned2193
interned2193:
  %t9065 = phi i64 [ %t9062, %then2189 ], [ %t9064, %intern2192 ]
  %t9066 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t9066)
  %t9067 = and i64 %t9066, -8
  %t9068 = inttoptr i64 %t9067 to ptr
  %t9069 = load i64, ptr %t9068
  %t9070 = inttoptr i64 %t9069 to ptr
  %t9071 = call fastcc i64%t9070(i64 %t9066, i64 2, i64 %t9061, i64 %t9065, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2191
else2190:
  %t9072 = call i64 @rt_car(i64 2)
  %t9073 = call i64 @rt_cdr(i64 2)
  %t9074 = load i64, ptr @.sym.slot.635
  %t9075 = icmp eq i64 %t9074, 0
  br i1 %t9075, label %intern2194, label %interned2195
intern2194:
  %t9076 = call i64 @rt_intern(ptr @.str.sym.634)
  store i64 %t9076, ptr @.sym.slot.635
  br label %interned2195
interned2195:
  %t9077 = phi i64 [ %t9074, %else2190 ], [ %t9076, %intern2194 ]
  %t9078 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t9078)
  %t9079 = and i64 %t9078, -8
  %t9080 = inttoptr i64 %t9079 to ptr
  %t9081 = load i64, ptr %t9080
  %t9082 = inttoptr i64 %t9081 to ptr
  %t9083 = call fastcc i64%t9082(i64 %t9078, i64 3, i64 %t9072, i64 %t9073, i64 %t9077, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2191
merge2191:
  %t9084 = phi i64 [ %t9071, %interned2193 ], [ %t9083, %interned2195 ]
  ret i64 257
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cchar-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9085 = icmp ne i64 1, 1
  br i1 %t9085, label %then2196, label %else2197
then2196:
  %t9086 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t9086)
  %t9087 = and i64 %t9086, -8
  %t9088 = inttoptr i64 %t9087 to ptr
  %t9089 = load i64, ptr %t9088
  %t9090 = inttoptr i64 %t9089 to ptr
  %t9091 = call fastcc i64%t9090(i64 %t9086, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9092 = load i64, ptr @.sym.slot.635
  %t9093 = icmp eq i64 %t9092, 0
  br i1 %t9093, label %intern2199, label %interned2200
intern2199:
  %t9094 = call i64 @rt_intern(ptr @.str.sym.634)
  store i64 %t9094, ptr @.sym.slot.635
  br label %interned2200
interned2200:
  %t9095 = phi i64 [ %t9092, %then2196 ], [ %t9094, %intern2199 ]
  %t9096 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t9096)
  %t9097 = and i64 %t9096, -8
  %t9098 = inttoptr i64 %t9097 to ptr
  %t9099 = load i64, ptr %t9098
  %t9100 = inttoptr i64 %t9099 to ptr
  %t9101 = call fastcc i64%t9100(i64 %t9096, i64 2, i64 %t9091, i64 %t9095, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2198
else2197:
  %t9102 = load i64, ptr @.sym.slot.635
  %t9103 = icmp eq i64 %t9102, 0
  br i1 %t9103, label %intern2201, label %interned2202
intern2201:
  %t9104 = call i64 @rt_intern(ptr @.str.sym.634)
  store i64 %t9104, ptr @.sym.slot.635
  br label %interned2202
interned2202:
  %t9105 = phi i64 [ %t9102, %else2197 ], [ %t9104, %intern2201 ]
  %t9106 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t9106)
  %t9107 = and i64 %t9106, -8
  %t9108 = inttoptr i64 %t9107 to ptr
  %t9109 = load i64, ptr %t9108
  %t9110 = inttoptr i64 %t9109 to ptr
  %t9111 = call fastcc i64%t9110(i64 %t9106, i64 3, i64 %a0, i64 2, i64 %t9105, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2198
merge2198:
  %t9112 = phi i64 [ %t9101, %interned2200 ], [ %t9111, %interned2202 ]
  ret i64 257
}

define fastcc i64 @"scheme.base:code:u8-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9116 = icmp sge i64 %argc, 0
  br i1 %t9116, label %argok2204, label %arityerr2203
arityerr2203:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.637)
  unreachable
argok2204:
  %t9117 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9117
  %t9118 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9118
  %t9119 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9119
  %t9120 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9120
  %t9121 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9121
  %t9122 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9122
  %t9123 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9123
  %t9124 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9124
  %t9125 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t9126 = load i64, ptr @.sym.slot.639
  %t9127 = icmp eq i64 %t9126, 0
  br i1 %t9127, label %intern2205, label %interned2206
intern2205:
  %t9128 = call i64 @rt_intern(ptr @.str.sym.638)
  store i64 %t9128, ptr @.sym.slot.639
  br label %interned2206
interned2206:
  %t9129 = phi i64 [ %t9126, %argok2204 ], [ %t9128, %intern2205 ]
  %t9130 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t9130)
  %t9131 = and i64 %t9130, -8
  %t9132 = inttoptr i64 %t9131 to ptr
  %t9133 = load i64, ptr %t9132
  %t9134 = inttoptr i64 %t9133 to ptr
  %t9135 = call fastcc i64%t9134(i64 %t9130, i64 2, i64 %t9125, i64 %t9129, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 257
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cu8-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9136 = load i64, ptr @.sym.slot.639
  %t9137 = icmp eq i64 %t9136, 0
  br i1 %t9137, label %intern2207, label %interned2208
intern2207:
  %t9138 = call i64 @rt_intern(ptr @.str.sym.638)
  store i64 %t9138, ptr @.sym.slot.639
  br label %interned2208
interned2208:
  %t9139 = phi i64 [ %t9136, %entry ], [ %t9138, %intern2207 ]
  %t9140 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t9140)
  %t9141 = and i64 %t9140, -8
  %t9142 = inttoptr i64 %t9141 to ptr
  %t9143 = load i64, ptr %t9142
  %t9144 = inttoptr i64 %t9143 to ptr
  %t9145 = call fastcc i64%t9144(i64 %t9140, i64 2, i64 2, i64 %t9139, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 257
}

define fastcc i64 @"scheme.base:code:%check-binary-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9149 = icmp eq i64 %argc, 3
  br i1 %t9149, label %argok2210, label %arityerr2209
arityerr2209:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.641)
  unreachable
argok2210:
  %t9150 = icmp ne i64 %a1, 1
  br i1 %t9150, label %then2211, label %else2212
then2211:
  %t9151 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t9151)
  %t9152 = and i64 %t9151, -8
  %t9153 = inttoptr i64 %t9152 to ptr
  %t9154 = load i64, ptr %t9153
  %t9155 = inttoptr i64 %t9154 to ptr
  %t9156 = call fastcc i64%t9155(i64 %t9151, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2213
else2212:
  %t9157 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t9157)
  %t9158 = and i64 %t9157, -8
  %t9159 = inttoptr i64 %t9158 to ptr
  %t9160 = load i64, ptr %t9159
  %t9161 = inttoptr i64 %t9160 to ptr
  %t9162 = call fastcc i64%t9161(i64 %t9157, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2213
merge2213:
  %t9163 = phi i64 [ %t9156, %then2211 ], [ %t9162, %else2212 ]
  %t9164 = call i64 @rt_not(i64 %t9163)
  %t9165 = icmp ne i64 %t9164, 1
  br i1 %t9165, label %then2214, label %else2215
then2214:
  %t9166 = icmp ne i64 %a1, 1
  br i1 %t9166, label %then2216, label %else2217
then2216:
  %t9167 = ptrtoint ptr @.str.obj.567 to i64
  %t9168 = or i64 %t9167, 7
  br label %merge2218
else2217:
  %t9169 = ptrtoint ptr @.str.obj.579 to i64
  %t9170 = or i64 %t9169, 7
  br label %merge2218
merge2218:
  %t9171 = phi i64 [ %t9168, %then2216 ], [ %t9170, %else2217 ]
  %t9172 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9172)
  %t9173 = and i64 %t9172, -8
  %t9174 = inttoptr i64 %t9173 to ptr
  %t9175 = load i64, ptr %t9174
  %t9176 = inttoptr i64 %t9175 to ptr
  %t9177 = musttail call fastcc i64 %t9176(i64 %t9172, i64 3, i64 %a2, i64 %t9171, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9177
else2215:
  %t9178 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t9179 = icmp ne i64 %t9178, 1
  br i1 %t9179, label %then2219, label %else2220
then2219:
  %t9180 = ptrtoint ptr @.str.obj.569 to i64
  %t9181 = or i64 %t9180, 7
  %t9182 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9182)
  %t9183 = and i64 %t9182, -8
  %t9184 = inttoptr i64 %t9183 to ptr
  %t9185 = load i64, ptr %t9184
  %t9186 = inttoptr i64 %t9185 to ptr
  %t9187 = musttail call fastcc i64 %t9186(i64 %t9182, i64 3, i64 %a2, i64 %t9181, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9187
else2220:
  %t9188 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t9189 = icmp ne i64 %t9188, 1
  br i1 %t9189, label %then2221, label %else2222
then2221:
  ret i64 %a0
else2222:
  %t9190 = ptrtoint ptr @.str.obj.643 to i64
  %t9191 = or i64 %t9190, 7
  %t9192 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9192)
  %t9193 = and i64 %t9192, -8
  %t9194 = inttoptr i64 %t9193 to ptr
  %t9195 = load i64, ptr %t9194
  %t9196 = inttoptr i64 %t9195 to ptr
  %t9197 = musttail call fastcc i64 %t9196(i64 %t9192, i64 3, i64 %a2, i64 %t9191, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9197
}

define fastcc i64 @"scheme.base:code:%binary-input-arg"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9201 = icmp eq i64 %argc, 2
  br i1 %t9201, label %argok2224, label %arityerr2223
arityerr2223:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.645)
  unreachable
argok2224:
  %t9202 = call i64 @rt_null_p(i64 %a0)
  %t9203 = icmp ne i64 %t9202, 1
  br i1 %t9203, label %then2225, label %else2226
then2225:
  %t9204 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t9204)
  %t9205 = and i64 %t9204, -8
  %t9206 = inttoptr i64 %t9205 to ptr
  %t9207 = load i64, ptr %t9206
  %t9208 = inttoptr i64 %t9207 to ptr
  %t9209 = call fastcc i64%t9208(i64 %t9204, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2227
else2226:
  %t9210 = call i64 @rt_car(i64 %a0)
  br label %merge2227
merge2227:
  %t9211 = phi i64 [ %t9209, %then2225 ], [ %t9210, %else2226 ]
  %t9212 = load i64, ptr @"scheme.base:%check-binary-port"
  call void @rt_check_callable(i64 %t9212)
  %t9213 = and i64 %t9212, -8
  %t9214 = inttoptr i64 %t9213 to ptr
  %t9215 = load i64, ptr %t9214
  %t9216 = inttoptr i64 %t9215 to ptr
  %t9217 = musttail call fastcc i64 %t9216(i64 %t9212, i64 3, i64 %t9211, i64 257, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9217
}

define fastcc i64 @"scheme.base:code:%binary-output-arg"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9221 = icmp eq i64 %argc, 2
  br i1 %t9221, label %argok2229, label %arityerr2228
arityerr2228:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.647)
  unreachable
argok2229:
  %t9222 = call i64 @rt_null_p(i64 %a0)
  %t9223 = icmp ne i64 %t9222, 1
  br i1 %t9223, label %then2230, label %else2231
then2230:
  %t9224 = load i64, ptr @"scheme.base:current-output-port"
  call void @rt_check_callable(i64 %t9224)
  %t9225 = and i64 %t9224, -8
  %t9226 = inttoptr i64 %t9225 to ptr
  %t9227 = load i64, ptr %t9226
  %t9228 = inttoptr i64 %t9227 to ptr
  %t9229 = call fastcc i64%t9228(i64 %t9224, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2232
else2231:
  %t9230 = call i64 @rt_car(i64 %a0)
  br label %merge2232
merge2232:
  %t9231 = phi i64 [ %t9229, %then2230 ], [ %t9230, %else2231 ]
  %t9232 = load i64, ptr @"scheme.base:%check-binary-port"
  call void @rt_check_callable(i64 %t9232)
  %t9233 = and i64 %t9232, -8
  %t9234 = inttoptr i64 %t9233 to ptr
  %t9235 = load i64, ptr %t9234
  %t9236 = inttoptr i64 %t9235 to ptr
  %t9237 = musttail call fastcc i64 %t9236(i64 %t9232, i64 3, i64 %t9231, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9237
}

define fastcc i64 @"scheme.base:code:%byte-range"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9241 = icmp eq i64 %argc, 3
  br i1 %t9241, label %argok2234, label %arityerr2233
arityerr2233:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.649)
  unreachable
argok2234:
  %t9242 = call i64 @rt_bytevector_length(i64 %a1)
  %t9243 = call i64 @rt_pair_p(i64 %a2)
  %t9244 = icmp ne i64 %t9243, 1
  br i1 %t9244, label %then2235, label %else2236
then2235:
  %t9245 = call i64 @rt_cdr(i64 %a2)
  %t9246 = call i64 @rt_pair_p(i64 %t9245)
  br label %merge2237
else2236:
  br label %merge2237
merge2237:
  %t9247 = phi i64 [ %t9246, %then2235 ], [ 1, %else2236 ]
  %t9248 = icmp ne i64 %t9247, 1
  br i1 %t9248, label %then2238, label %else2239
then2238:
  %t9249 = load i64, ptr @"scheme.base:cadr"
  call void @rt_check_callable(i64 %t9249)
  %t9250 = and i64 %t9249, -8
  %t9251 = inttoptr i64 %t9250 to ptr
  %t9252 = load i64, ptr %t9251
  %t9253 = inttoptr i64 %t9252 to ptr
  %t9254 = call fastcc i64%t9253(i64 %t9249, i64 1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2240
else2239:
  br label %merge2240
merge2240:
  %t9255 = phi i64 [ %t9254, %then2238 ], [ 0, %else2239 ]
  %t9256 = call i64 @rt_pair_p(i64 %a2)
  %t9257 = icmp ne i64 %t9256, 1
  br i1 %t9257, label %then2241, label %else2242
then2241:
  %t9258 = call i64 @rt_cdr(i64 %a2)
  %t9259 = call i64 @rt_pair_p(i64 %t9258)
  %t9260 = icmp ne i64 %t9259, 1
  br i1 %t9260, label %then2244, label %else2245
then2244:
  %t9261 = load i64, ptr @"scheme.base:cddr"
  call void @rt_check_callable(i64 %t9261)
  %t9262 = and i64 %t9261, -8
  %t9263 = inttoptr i64 %t9262 to ptr
  %t9264 = load i64, ptr %t9263
  %t9265 = inttoptr i64 %t9264 to ptr
  %t9266 = call fastcc i64%t9265(i64 %t9261, i64 1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9267 = call i64 @rt_pair_p(i64 %t9266)
  br label %merge2246
else2245:
  br label %merge2246
merge2246:
  %t9268 = phi i64 [ %t9267, %then2244 ], [ 1, %else2245 ]
  br label %merge2243
else2242:
  br label %merge2243
merge2243:
  %t9269 = phi i64 [ %t9268, %merge2246 ], [ 1, %else2242 ]
  %t9270 = icmp ne i64 %t9269, 1
  br i1 %t9270, label %then2247, label %else2248
then2247:
  %t9271 = load i64, ptr @"emit.internal:caddr"
  %t9272 = call fastcc i64 @"emit.internal:code:caddr"(i64 %t9271, i64 1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2249
else2248:
  br label %merge2249
merge2249:
  %t9273 = phi i64 [ %t9272, %then2247 ], [ %t9242, %else2248 ]
  %t9274 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t9274)
  %t9275 = and i64 %t9274, -8
  %t9276 = inttoptr i64 %t9275 to ptr
  %t9277 = load i64, ptr %t9276
  %t9278 = inttoptr i64 %t9277 to ptr
  %t9279 = call fastcc i64%t9278(i64 %t9274, i64 1, i64 %t9255, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9280 = icmp ne i64 %t9279, 1
  br i1 %t9280, label %then2250, label %else2251
then2250:
  %t9281 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t9281)
  %t9282 = and i64 %t9281, -8
  %t9283 = inttoptr i64 %t9282 to ptr
  %t9284 = load i64, ptr %t9283
  %t9285 = inttoptr i64 %t9284 to ptr
  %t9286 = call fastcc i64%t9285(i64 %t9281, i64 1, i64 %t9273, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9287 = icmp ne i64 %t9286, 1
  br i1 %t9287, label %then2253, label %else2254
then2253:
  %t9288 = or i64 0, %t9255
  %t9289 = and i64 %t9288, 7
  %t9290 = icmp eq i64 %t9289, 0
  br i1 %t9290, label %fixfast2256, label %fixslow2257
fixfast2256:
  %t9291 = icmp slt i64 0, %t9255
  %t9292 = select i1 %t9291, i64 257, i64 1
  br label %fixmerge2258
fixslow2257:
  %t9293 = call i64 @rt_lt(i64 0, i64 %t9255)
  br label %fixmerge2258
fixmerge2258:
  %t9294 = phi i64 [ %t9292, %fixfast2256 ], [ %t9293, %fixslow2257 ]
  %t9295 = icmp ne i64 %t9294, 1
  br i1 %t9295, label %then2259, label %else2260
then2259:
  br label %merge2261
else2260:
  %t9296 = or i64 0, %t9255
  %t9297 = and i64 %t9296, 7
  %t9298 = icmp eq i64 %t9297, 0
  br i1 %t9298, label %fixfast2262, label %fixslow2263
fixfast2262:
  %t9299 = icmp eq i64 0, %t9255
  %t9300 = select i1 %t9299, i64 257, i64 1
  br label %fixmerge2264
fixslow2263:
  %t9301 = call i64 @rt_num_eq(i64 0, i64 %t9255)
  br label %fixmerge2264
fixmerge2264:
  %t9302 = phi i64 [ %t9300, %fixfast2262 ], [ %t9301, %fixslow2263 ]
  br label %merge2261
merge2261:
  %t9303 = phi i64 [ 257, %then2259 ], [ %t9302, %fixmerge2264 ]
  %t9304 = icmp ne i64 %t9303, 1
  br i1 %t9304, label %then2265, label %else2266
then2265:
  %t9305 = or i64 %t9255, %t9273
  %t9306 = and i64 %t9305, 7
  %t9307 = icmp eq i64 %t9306, 0
  br i1 %t9307, label %fixfast2268, label %fixslow2269
fixfast2268:
  %t9308 = icmp slt i64 %t9255, %t9273
  %t9309 = select i1 %t9308, i64 257, i64 1
  br label %fixmerge2270
fixslow2269:
  %t9310 = call i64 @rt_lt(i64 %t9255, i64 %t9273)
  br label %fixmerge2270
fixmerge2270:
  %t9311 = phi i64 [ %t9309, %fixfast2268 ], [ %t9310, %fixslow2269 ]
  %t9312 = icmp ne i64 %t9311, 1
  br i1 %t9312, label %then2271, label %else2272
then2271:
  br label %merge2273
else2272:
  %t9313 = or i64 %t9255, %t9273
  %t9314 = and i64 %t9313, 7
  %t9315 = icmp eq i64 %t9314, 0
  br i1 %t9315, label %fixfast2274, label %fixslow2275
fixfast2274:
  %t9316 = icmp eq i64 %t9255, %t9273
  %t9317 = select i1 %t9316, i64 257, i64 1
  br label %fixmerge2276
fixslow2275:
  %t9318 = call i64 @rt_num_eq(i64 %t9255, i64 %t9273)
  br label %fixmerge2276
fixmerge2276:
  %t9319 = phi i64 [ %t9317, %fixfast2274 ], [ %t9318, %fixslow2275 ]
  br label %merge2273
merge2273:
  %t9320 = phi i64 [ 257, %then2271 ], [ %t9319, %fixmerge2276 ]
  %t9321 = icmp ne i64 %t9320, 1
  br i1 %t9321, label %then2277, label %else2278
then2277:
  %t9322 = or i64 %t9273, %t9242
  %t9323 = and i64 %t9322, 7
  %t9324 = icmp eq i64 %t9323, 0
  br i1 %t9324, label %fixfast2280, label %fixslow2281
fixfast2280:
  %t9325 = icmp slt i64 %t9273, %t9242
  %t9326 = select i1 %t9325, i64 257, i64 1
  br label %fixmerge2282
fixslow2281:
  %t9327 = call i64 @rt_lt(i64 %t9273, i64 %t9242)
  br label %fixmerge2282
fixmerge2282:
  %t9328 = phi i64 [ %t9326, %fixfast2280 ], [ %t9327, %fixslow2281 ]
  %t9329 = icmp ne i64 %t9328, 1
  br i1 %t9329, label %then2283, label %else2284
then2283:
  br label %merge2285
else2284:
  %t9330 = or i64 %t9273, %t9242
  %t9331 = and i64 %t9330, 7
  %t9332 = icmp eq i64 %t9331, 0
  br i1 %t9332, label %fixfast2286, label %fixslow2287
fixfast2286:
  %t9333 = icmp eq i64 %t9273, %t9242
  %t9334 = select i1 %t9333, i64 257, i64 1
  br label %fixmerge2288
fixslow2287:
  %t9335 = call i64 @rt_num_eq(i64 %t9273, i64 %t9242)
  br label %fixmerge2288
fixmerge2288:
  %t9336 = phi i64 [ %t9334, %fixfast2286 ], [ %t9335, %fixslow2287 ]
  br label %merge2285
merge2285:
  %t9337 = phi i64 [ 257, %then2283 ], [ %t9336, %fixmerge2288 ]
  br label %merge2279
else2278:
  br label %merge2279
merge2279:
  %t9338 = phi i64 [ %t9337, %merge2285 ], [ 1, %else2278 ]
  br label %merge2267
else2266:
  br label %merge2267
merge2267:
  %t9339 = phi i64 [ %t9338, %merge2279 ], [ 1, %else2266 ]
  br label %merge2255
else2254:
  br label %merge2255
merge2255:
  %t9340 = phi i64 [ %t9339, %merge2267 ], [ 1, %else2254 ]
  br label %merge2252
else2251:
  br label %merge2252
merge2252:
  %t9341 = phi i64 [ %t9340, %merge2255 ], [ 1, %else2251 ]
  %t9342 = icmp ne i64 %t9341, 1
  br i1 %t9342, label %then2289, label %else2290
then2289:
  %t9343 = call i64 @rt_cons(i64 %t9255, i64 %t9273)
  ret i64 %t9343
else2290:
  %t9344 = ptrtoint ptr @.str.obj.282 to i64
  %t9345 = or i64 %t9344, 7
  %t9346 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9346)
  %t9347 = and i64 %t9346, -8
  %t9348 = inttoptr i64 %t9347 to ptr
  %t9349 = load i64, ptr %t9348
  %t9350 = inttoptr i64 %t9349 to ptr
  %t9351 = musttail call fastcc i64 %t9350(i64 %t9346, i64 5, i64 %a0, i64 %t9345, i64 %t9255, i64 %t9273, i64 %t9242, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9351
}

define fastcc i64 @"scheme.base:code:open-input-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9355 = icmp eq i64 %argc, 1
  br i1 %t9355, label %argok2292, label %arityerr2291
arityerr2291:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.651)
  unreachable
argok2292:
  %t9356 = call i64 @rt_bytevector_p(i64 %a0)
  %t9357 = icmp ne i64 %t9356, 1
  br i1 %t9357, label %then2293, label %else2294
then2293:
  %t9358 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t9358)
  %t9359 = and i64 %t9358, -8
  %t9360 = inttoptr i64 %t9359 to ptr
  %t9361 = load i64, ptr %t9360
  %t9362 = inttoptr i64 %t9361 to ptr
  %t9363 = call fastcc i64%t9362(i64 %t9358, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9364 = load i64, ptr @"emit.internal:%make-binary-port"
  %t9365 = musttail call fastcc i64 @"emit.internal:code:%make-binary-port"(i64 %t9364, i64 4, i64 257, i64 %t9363, i64 0, i64 257, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9365
else2294:
  %t9366 = load i64, ptr @.sym.slot.653
  %t9367 = icmp eq i64 %t9366, 0
  br i1 %t9367, label %intern2295, label %interned2296
intern2295:
  %t9368 = call i64 @rt_intern(ptr @.str.sym.652)
  store i64 %t9368, ptr @.sym.slot.653
  br label %interned2296
interned2296:
  %t9369 = phi i64 [ %t9366, %else2294 ], [ %t9368, %intern2295 ]
  %t9370 = ptrtoint ptr @.str.obj.655 to i64
  %t9371 = or i64 %t9370, 7
  %t9372 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9372)
  %t9373 = and i64 %t9372, -8
  %t9374 = inttoptr i64 %t9373 to ptr
  %t9375 = load i64, ptr %t9374
  %t9376 = inttoptr i64 %t9375 to ptr
  %t9377 = musttail call fastcc i64 %t9376(i64 %t9372, i64 3, i64 %t9369, i64 %t9371, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9377
}

define fastcc i64 @"scheme.base:code:open-output-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9381 = icmp eq i64 %argc, 0
  br i1 %t9381, label %argok2298, label %arityerr2297
arityerr2297:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.657)
  unreachable
argok2298:
  %t9382 = call i64 @rt_make_bytevector(i64 128, i64 0)
  %t9383 = load i64, ptr @"emit.internal:%make-binary-port"
  %t9384 = musttail call fastcc i64 @"emit.internal:code:%make-binary-port"(i64 %t9383, i64 4, i64 1, i64 %t9382, i64 0, i64 257, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9384
}

define fastcc i64 @"scheme.base:code:get-output-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9388 = icmp eq i64 %argc, 1
  br i1 %t9388, label %argok2300, label %arityerr2299
arityerr2299:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.659)
  unreachable
argok2300:
  %t9389 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t9389)
  %t9390 = and i64 %t9389, -8
  %t9391 = inttoptr i64 %t9390 to ptr
  %t9392 = load i64, ptr %t9391
  %t9393 = inttoptr i64 %t9392 to ptr
  %t9394 = call fastcc i64%t9393(i64 %t9389, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9395 = icmp ne i64 %t9394, 1
  br i1 %t9395, label %then2301, label %else2302
then2301:
  %t9396 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t9397 = icmp ne i64 %t9396, 1
  br i1 %t9397, label %then2304, label %else2305
then2304:
  %t9398 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t9399 = call i64 @rt_eq_p(i64 %t9398, i64 257)
  br label %merge2306
else2305:
  br label %merge2306
merge2306:
  %t9400 = phi i64 [ %t9399, %then2304 ], [ 1, %else2305 ]
  br label %merge2303
else2302:
  br label %merge2303
merge2303:
  %t9401 = phi i64 [ %t9400, %merge2306 ], [ 1, %else2302 ]
  %t9402 = icmp ne i64 %t9401, 1
  br i1 %t9402, label %then2307, label %else2308
then2307:
  %t9403 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t9404 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t9405 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t9405)
  %t9406 = and i64 %t9405, -8
  %t9407 = inttoptr i64 %t9406 to ptr
  %t9408 = load i64, ptr %t9407
  %t9409 = inttoptr i64 %t9408 to ptr
  %t9410 = musttail call fastcc i64 %t9409(i64 %t9405, i64 3, i64 %t9403, i64 0, i64 %t9404, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9410
else2308:
  %t9411 = load i64, ptr @.sym.slot.661
  %t9412 = icmp eq i64 %t9411, 0
  br i1 %t9412, label %intern2309, label %interned2310
intern2309:
  %t9413 = call i64 @rt_intern(ptr @.str.sym.660)
  store i64 %t9413, ptr @.sym.slot.661
  br label %interned2310
interned2310:
  %t9414 = phi i64 [ %t9411, %else2308 ], [ %t9413, %intern2309 ]
  %t9415 = ptrtoint ptr @.str.obj.663 to i64
  %t9416 = or i64 %t9415, 7
  %t9417 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9417)
  %t9418 = and i64 %t9417, -8
  %t9419 = inttoptr i64 %t9418 to ptr
  %t9420 = load i64, ptr %t9419
  %t9421 = inttoptr i64 %t9420 to ptr
  %t9422 = musttail call fastcc i64 %t9421(i64 %t9417, i64 3, i64 %t9414, i64 %t9416, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9422
}

define fastcc i64 @"scheme.base:code:%byte-at-eof?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9426 = icmp eq i64 %argc, 1
  br i1 %t9426, label %argok2312, label %arityerr2311
arityerr2311:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.665)
  unreachable
argok2312:
  %t9427 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t9428 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t9429 = call i64 @rt_bytevector_length(i64 %t9428)
  %t9430 = or i64 %t9429, %t9427
  %t9431 = and i64 %t9430, 7
  %t9432 = icmp eq i64 %t9431, 0
  br i1 %t9432, label %fixfast2313, label %fixslow2314
fixfast2313:
  %t9433 = icmp slt i64 %t9429, %t9427
  %t9434 = select i1 %t9433, i64 257, i64 1
  br label %fixmerge2315
fixslow2314:
  %t9435 = call i64 @rt_lt(i64 %t9429, i64 %t9427)
  br label %fixmerge2315
fixmerge2315:
  %t9436 = phi i64 [ %t9434, %fixfast2313 ], [ %t9435, %fixslow2314 ]
  %t9437 = icmp ne i64 %t9436, 1
  br i1 %t9437, label %then2316, label %else2317
then2316:
  ret i64 257
else2317:
  %t9438 = or i64 %t9427, %t9429
  %t9439 = and i64 %t9438, 7
  %t9440 = icmp eq i64 %t9439, 0
  br i1 %t9440, label %fixfast2318, label %fixslow2319
fixfast2318:
  %t9441 = icmp eq i64 %t9427, %t9429
  %t9442 = select i1 %t9441, i64 257, i64 1
  br label %fixmerge2320
fixslow2319:
  %t9443 = call i64 @rt_num_eq(i64 %t9427, i64 %t9429)
  br label %fixmerge2320
fixmerge2320:
  %t9444 = phi i64 [ %t9442, %fixfast2318 ], [ %t9443, %fixslow2319 ]
  ret i64 %t9444
}

define fastcc i64 @"scheme.base:code:read-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9448 = icmp sge i64 %argc, 0
  br i1 %t9448, label %argok2322, label %arityerr2321
arityerr2321:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.667)
  unreachable
argok2322:
  %t9449 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9449
  %t9450 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9450
  %t9451 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9451
  %t9452 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9452
  %t9453 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9453
  %t9454 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9454
  %t9455 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9455
  %t9456 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9456
  %t9457 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t9458 = load i64, ptr @.sym.slot.669
  %t9459 = icmp eq i64 %t9458, 0
  br i1 %t9459, label %intern2323, label %interned2324
intern2323:
  %t9460 = call i64 @rt_intern(ptr @.str.sym.668)
  store i64 %t9460, ptr @.sym.slot.669
  br label %interned2324
interned2324:
  %t9461 = phi i64 [ %t9458, %argok2322 ], [ %t9460, %intern2323 ]
  %t9462 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t9462)
  %t9463 = and i64 %t9462, -8
  %t9464 = inttoptr i64 %t9463 to ptr
  %t9465 = load i64, ptr %t9464
  %t9466 = inttoptr i64 %t9465 to ptr
  %t9467 = call fastcc i64%t9466(i64 %t9462, i64 2, i64 %t9457, i64 %t9461, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9468 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t9468)
  %t9469 = and i64 %t9468, -8
  %t9470 = inttoptr i64 %t9469 to ptr
  %t9471 = load i64, ptr %t9470
  %t9472 = inttoptr i64 %t9471 to ptr
  %t9473 = call fastcc i64%t9472(i64 %t9468, i64 1, i64 %t9467, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9474 = icmp ne i64 %t9473, 1
  br i1 %t9474, label %then2325, label %else2326
then2325:
  %t9475 = call i64 @rt_eof_object()
  ret i64 %t9475
else2326:
  %t9476 = call i64 @rt_record_ref(i64 %t9467, i64 24)
  %t9477 = or i64 %t9476, 8
  %t9478 = and i64 %t9477, 7
  %t9479 = icmp eq i64 %t9478, 0
  br i1 %t9479, label %fixfast2327, label %fixslow2328
fixfast2327:
  %t9480 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9476, i64 8)
  %t9481 = extractvalue {i64, i1} %t9480, 0
  %t9482 = extractvalue {i64, i1} %t9480, 1
  br i1 %t9482, label %fixslow2328, label %fixmerge2329
fixslow2328:
  %t9483 = call i64 @rt_add(i64 %t9476, i64 8)
  br label %fixmerge2329
fixmerge2329:
  %t9484 = phi i64 [ %t9481, %fixfast2327 ], [ %t9483, %fixslow2328 ]
  %t9485 = call i64 @rt_record_set(i64 %t9467, i64 24, i64 %t9484)
  %t9486 = call i64 @rt_record_ref(i64 %t9467, i64 16)
  %t9487 = call i64 @rt_bytevector_u8_ref(i64 %t9486, i64 %t9476)
  ret i64 %t9487
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9488 = load i64, ptr @.sym.slot.669
  %t9489 = icmp eq i64 %t9488, 0
  br i1 %t9489, label %intern2330, label %interned2331
intern2330:
  %t9490 = call i64 @rt_intern(ptr @.str.sym.668)
  store i64 %t9490, ptr @.sym.slot.669
  br label %interned2331
interned2331:
  %t9491 = phi i64 [ %t9488, %entry ], [ %t9490, %intern2330 ]
  %t9492 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t9492)
  %t9493 = and i64 %t9492, -8
  %t9494 = inttoptr i64 %t9493 to ptr
  %t9495 = load i64, ptr %t9494
  %t9496 = inttoptr i64 %t9495 to ptr
  %t9497 = call fastcc i64%t9496(i64 %t9492, i64 2, i64 2, i64 %t9491, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9498 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t9498)
  %t9499 = and i64 %t9498, -8
  %t9500 = inttoptr i64 %t9499 to ptr
  %t9501 = load i64, ptr %t9500
  %t9502 = inttoptr i64 %t9501 to ptr
  %t9503 = call fastcc i64%t9502(i64 %t9498, i64 1, i64 %t9497, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9504 = icmp ne i64 %t9503, 1
  br i1 %t9504, label %then2332, label %else2333
then2332:
  %t9505 = call i64 @rt_eof_object()
  ret i64 %t9505
else2333:
  %t9506 = call i64 @rt_record_ref(i64 %t9497, i64 24)
  %t9507 = or i64 %t9506, 8
  %t9508 = and i64 %t9507, 7
  %t9509 = icmp eq i64 %t9508, 0
  br i1 %t9509, label %fixfast2334, label %fixslow2335
fixfast2334:
  %t9510 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9506, i64 8)
  %t9511 = extractvalue {i64, i1} %t9510, 0
  %t9512 = extractvalue {i64, i1} %t9510, 1
  br i1 %t9512, label %fixslow2335, label %fixmerge2336
fixslow2335:
  %t9513 = call i64 @rt_add(i64 %t9506, i64 8)
  br label %fixmerge2336
fixmerge2336:
  %t9514 = phi i64 [ %t9511, %fixfast2334 ], [ %t9513, %fixslow2335 ]
  %t9515 = call i64 @rt_record_set(i64 %t9497, i64 24, i64 %t9514)
  %t9516 = call i64 @rt_record_ref(i64 %t9497, i64 16)
  %t9517 = call i64 @rt_bytevector_u8_ref(i64 %t9516, i64 %t9506)
  ret i64 %t9517
}

define fastcc i64 @"scheme.base:code:peek-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9521 = icmp sge i64 %argc, 0
  br i1 %t9521, label %argok2338, label %arityerr2337
arityerr2337:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.671)
  unreachable
argok2338:
  %t9522 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9522
  %t9523 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9523
  %t9524 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9524
  %t9525 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9525
  %t9526 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9526
  %t9527 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9527
  %t9528 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9528
  %t9529 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9529
  %t9530 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t9531 = load i64, ptr @.sym.slot.673
  %t9532 = icmp eq i64 %t9531, 0
  br i1 %t9532, label %intern2339, label %interned2340
intern2339:
  %t9533 = call i64 @rt_intern(ptr @.str.sym.672)
  store i64 %t9533, ptr @.sym.slot.673
  br label %interned2340
interned2340:
  %t9534 = phi i64 [ %t9531, %argok2338 ], [ %t9533, %intern2339 ]
  %t9535 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t9535)
  %t9536 = and i64 %t9535, -8
  %t9537 = inttoptr i64 %t9536 to ptr
  %t9538 = load i64, ptr %t9537
  %t9539 = inttoptr i64 %t9538 to ptr
  %t9540 = call fastcc i64%t9539(i64 %t9535, i64 2, i64 %t9530, i64 %t9534, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9541 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t9541)
  %t9542 = and i64 %t9541, -8
  %t9543 = inttoptr i64 %t9542 to ptr
  %t9544 = load i64, ptr %t9543
  %t9545 = inttoptr i64 %t9544 to ptr
  %t9546 = call fastcc i64%t9545(i64 %t9541, i64 1, i64 %t9540, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9547 = icmp ne i64 %t9546, 1
  br i1 %t9547, label %then2341, label %else2342
then2341:
  %t9548 = call i64 @rt_eof_object()
  ret i64 %t9548
else2342:
  %t9549 = call i64 @rt_record_ref(i64 %t9540, i64 16)
  %t9550 = call i64 @rt_record_ref(i64 %t9540, i64 24)
  %t9551 = call i64 @rt_bytevector_u8_ref(i64 %t9549, i64 %t9550)
  ret i64 %t9551
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cpeek-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9552 = load i64, ptr @.sym.slot.673
  %t9553 = icmp eq i64 %t9552, 0
  br i1 %t9553, label %intern2343, label %interned2344
intern2343:
  %t9554 = call i64 @rt_intern(ptr @.str.sym.672)
  store i64 %t9554, ptr @.sym.slot.673
  br label %interned2344
interned2344:
  %t9555 = phi i64 [ %t9552, %entry ], [ %t9554, %intern2343 ]
  %t9556 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t9556)
  %t9557 = and i64 %t9556, -8
  %t9558 = inttoptr i64 %t9557 to ptr
  %t9559 = load i64, ptr %t9558
  %t9560 = inttoptr i64 %t9559 to ptr
  %t9561 = call fastcc i64%t9560(i64 %t9556, i64 2, i64 2, i64 %t9555, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9562 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t9562)
  %t9563 = and i64 %t9562, -8
  %t9564 = inttoptr i64 %t9563 to ptr
  %t9565 = load i64, ptr %t9564
  %t9566 = inttoptr i64 %t9565 to ptr
  %t9567 = call fastcc i64%t9566(i64 %t9562, i64 1, i64 %t9561, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9568 = icmp ne i64 %t9567, 1
  br i1 %t9568, label %then2345, label %else2346
then2345:
  %t9569 = call i64 @rt_eof_object()
  ret i64 %t9569
else2346:
  %t9570 = call i64 @rt_record_ref(i64 %t9561, i64 16)
  %t9571 = call i64 @rt_record_ref(i64 %t9561, i64 24)
  %t9572 = call i64 @rt_bytevector_u8_ref(i64 %t9570, i64 %t9571)
  ret i64 %t9572
}

define fastcc i64 @"scheme.base:code:read-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9576 = icmp sge i64 %argc, 1
  br i1 %t9576, label %argok2348, label %arityerr2347
arityerr2347:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.675)
  unreachable
argok2348:
  %t9577 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9577
  %t9578 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9578
  %t9579 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9579
  %t9580 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9580
  %t9581 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9581
  %t9582 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9582
  %t9583 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9583
  %t9584 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9584
  %t9585 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t9586 = load i64, ptr @.sym.slot.677
  %t9587 = icmp eq i64 %t9586, 0
  br i1 %t9587, label %intern2349, label %interned2350
intern2349:
  %t9588 = call i64 @rt_intern(ptr @.str.sym.676)
  store i64 %t9588, ptr @.sym.slot.677
  br label %interned2350
interned2350:
  %t9589 = phi i64 [ %t9586, %argok2348 ], [ %t9588, %intern2349 ]
  %t9590 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t9590)
  %t9591 = and i64 %t9590, -8
  %t9592 = inttoptr i64 %t9591 to ptr
  %t9593 = load i64, ptr %t9592
  %t9594 = inttoptr i64 %t9593 to ptr
  %t9595 = call fastcc i64%t9594(i64 %t9590, i64 2, i64 %t9585, i64 %t9589, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9596 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t9596)
  %t9597 = and i64 %t9596, -8
  %t9598 = inttoptr i64 %t9597 to ptr
  %t9599 = load i64, ptr %t9598
  %t9600 = inttoptr i64 %t9599 to ptr
  %t9601 = call fastcc i64%t9600(i64 %t9596, i64 1, i64 %t9595, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9602 = icmp ne i64 %t9601, 1
  br i1 %t9602, label %then2351, label %else2352
then2351:
  %t9603 = call i64 @rt_eof_object()
  ret i64 %t9603
else2352:
  %t9604 = call i64 @rt_record_ref(i64 %t9595, i64 16)
  %t9605 = call i64 @rt_record_ref(i64 %t9595, i64 24)
  %t9606 = or i64 %t9605, %a0
  %t9607 = and i64 %t9606, 7
  %t9608 = icmp eq i64 %t9607, 0
  br i1 %t9608, label %fixfast2353, label %fixslow2354
fixfast2353:
  %t9609 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9605, i64 %a0)
  %t9610 = extractvalue {i64, i1} %t9609, 0
  %t9611 = extractvalue {i64, i1} %t9609, 1
  br i1 %t9611, label %fixslow2354, label %fixmerge2355
fixslow2354:
  %t9612 = call i64 @rt_add(i64 %t9605, i64 %a0)
  br label %fixmerge2355
fixmerge2355:
  %t9613 = phi i64 [ %t9610, %fixfast2353 ], [ %t9612, %fixslow2354 ]
  %t9614 = call i64 @rt_bytevector_length(i64 %t9604)
  %t9615 = load i64, ptr @"scheme.base:min"
  call void @rt_check_callable(i64 %t9615)
  %t9616 = and i64 %t9615, -8
  %t9617 = inttoptr i64 %t9616 to ptr
  %t9618 = load i64, ptr %t9617
  %t9619 = inttoptr i64 %t9618 to ptr
  %t9620 = call fastcc i64%t9619(i64 %t9615, i64 2, i64 %t9613, i64 %t9614, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9621 = call i64 @rt_record_set(i64 %t9595, i64 24, i64 %t9620)
  %t9622 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t9622)
  %t9623 = and i64 %t9622, -8
  %t9624 = inttoptr i64 %t9623 to ptr
  %t9625 = load i64, ptr %t9624
  %t9626 = inttoptr i64 %t9625 to ptr
  %t9627 = musttail call fastcc i64 %t9626(i64 %t9622, i64 3, i64 %t9604, i64 %t9605, i64 %t9620, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9627
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9628 = load i64, ptr @.sym.slot.677
  %t9629 = icmp eq i64 %t9628, 0
  br i1 %t9629, label %intern2356, label %interned2357
intern2356:
  %t9630 = call i64 @rt_intern(ptr @.str.sym.676)
  store i64 %t9630, ptr @.sym.slot.677
  br label %interned2357
interned2357:
  %t9631 = phi i64 [ %t9628, %entry ], [ %t9630, %intern2356 ]
  %t9632 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t9632)
  %t9633 = and i64 %t9632, -8
  %t9634 = inttoptr i64 %t9633 to ptr
  %t9635 = load i64, ptr %t9634
  %t9636 = inttoptr i64 %t9635 to ptr
  %t9637 = call fastcc i64%t9636(i64 %t9632, i64 2, i64 2, i64 %t9631, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9638 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t9638)
  %t9639 = and i64 %t9638, -8
  %t9640 = inttoptr i64 %t9639 to ptr
  %t9641 = load i64, ptr %t9640
  %t9642 = inttoptr i64 %t9641 to ptr
  %t9643 = call fastcc i64%t9642(i64 %t9638, i64 1, i64 %t9637, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9644 = icmp ne i64 %t9643, 1
  br i1 %t9644, label %then2358, label %else2359
then2358:
  %t9645 = call i64 @rt_eof_object()
  ret i64 %t9645
else2359:
  %t9646 = call i64 @rt_record_ref(i64 %t9637, i64 16)
  %t9647 = call i64 @rt_record_ref(i64 %t9637, i64 24)
  %t9648 = or i64 %t9647, %a0
  %t9649 = and i64 %t9648, 7
  %t9650 = icmp eq i64 %t9649, 0
  br i1 %t9650, label %fixfast2360, label %fixslow2361
fixfast2360:
  %t9651 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9647, i64 %a0)
  %t9652 = extractvalue {i64, i1} %t9651, 0
  %t9653 = extractvalue {i64, i1} %t9651, 1
  br i1 %t9653, label %fixslow2361, label %fixmerge2362
fixslow2361:
  %t9654 = call i64 @rt_add(i64 %t9647, i64 %a0)
  br label %fixmerge2362
fixmerge2362:
  %t9655 = phi i64 [ %t9652, %fixfast2360 ], [ %t9654, %fixslow2361 ]
  %t9656 = call i64 @rt_bytevector_length(i64 %t9646)
  %t9657 = load i64, ptr @"scheme.base:min"
  call void @rt_check_callable(i64 %t9657)
  %t9658 = and i64 %t9657, -8
  %t9659 = inttoptr i64 %t9658 to ptr
  %t9660 = load i64, ptr %t9659
  %t9661 = inttoptr i64 %t9660 to ptr
  %t9662 = call fastcc i64%t9661(i64 %t9657, i64 2, i64 %t9655, i64 %t9656, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9663 = call i64 @rt_record_set(i64 %t9637, i64 24, i64 %t9662)
  %t9664 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t9664)
  %t9665 = and i64 %t9664, -8
  %t9666 = inttoptr i64 %t9665 to ptr
  %t9667 = load i64, ptr %t9666
  %t9668 = inttoptr i64 %t9667 to ptr
  %t9669 = musttail call fastcc i64 %t9668(i64 %t9664, i64 3, i64 %t9646, i64 %t9647, i64 %t9662, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9669
}

define fastcc i64 @"scheme.base:code:read-bytevector!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9673 = icmp sge i64 %argc, 1
  br i1 %t9673, label %argok2364, label %arityerr2363
arityerr2363:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.679)
  unreachable
argok2364:
  %t9674 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9674
  %t9675 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9675
  %t9676 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9676
  %t9677 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9677
  %t9678 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9678
  %t9679 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9679
  %t9680 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9680
  %t9681 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9681
  %t9682 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t9683 = call i64 @rt_pair_p(i64 %t9682)
  %t9684 = icmp ne i64 %t9683, 1
  br i1 %t9684, label %then2365, label %else2366
then2365:
  %t9685 = call i64 @rt_car(i64 %t9682)
  %t9686 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t9686)
  %t9687 = and i64 %t9686, -8
  %t9688 = inttoptr i64 %t9687 to ptr
  %t9689 = load i64, ptr %t9688
  %t9690 = inttoptr i64 %t9689 to ptr
  %t9691 = call fastcc i64%t9690(i64 %t9686, i64 1, i64 %t9685, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2367
else2366:
  br label %merge2367
merge2367:
  %t9692 = phi i64 [ %t9691, %then2365 ], [ 2, %else2366 ]
  %t9693 = load i64, ptr @.sym.slot.681
  %t9694 = icmp eq i64 %t9693, 0
  br i1 %t9694, label %intern2368, label %interned2369
intern2368:
  %t9695 = call i64 @rt_intern(ptr @.str.sym.680)
  store i64 %t9695, ptr @.sym.slot.681
  br label %interned2369
interned2369:
  %t9696 = phi i64 [ %t9693, %merge2367 ], [ %t9695, %intern2368 ]
  %t9697 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t9697)
  %t9698 = and i64 %t9697, -8
  %t9699 = inttoptr i64 %t9698 to ptr
  %t9700 = load i64, ptr %t9699
  %t9701 = inttoptr i64 %t9700 to ptr
  %t9702 = call fastcc i64%t9701(i64 %t9697, i64 2, i64 %t9692, i64 %t9696, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9703 = load i64, ptr @.sym.slot.681
  %t9704 = icmp eq i64 %t9703, 0
  br i1 %t9704, label %intern2370, label %interned2371
intern2370:
  %t9705 = call i64 @rt_intern(ptr @.str.sym.680)
  store i64 %t9705, ptr @.sym.slot.681
  br label %interned2371
interned2371:
  %t9706 = phi i64 [ %t9703, %interned2369 ], [ %t9705, %intern2370 ]
  %t9707 = load i64, ptr @"scheme.base:%byte-range"
  call void @rt_check_callable(i64 %t9707)
  %t9708 = and i64 %t9707, -8
  %t9709 = inttoptr i64 %t9708 to ptr
  %t9710 = load i64, ptr %t9709
  %t9711 = inttoptr i64 %t9710 to ptr
  %t9712 = call fastcc i64%t9711(i64 %t9707, i64 3, i64 %t9706, i64 %a0, i64 %t9682, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9713 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t9713)
  %t9714 = and i64 %t9713, -8
  %t9715 = inttoptr i64 %t9714 to ptr
  %t9716 = load i64, ptr %t9715
  %t9717 = inttoptr i64 %t9716 to ptr
  %t9718 = call fastcc i64%t9717(i64 %t9713, i64 1, i64 %t9702, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9719 = icmp ne i64 %t9718, 1
  br i1 %t9719, label %then2372, label %else2373
then2372:
  %t9720 = call i64 @rt_car(i64 %t9712)
  %t9721 = call i64 @rt_cdr(i64 %t9712)
  %t9722 = or i64 %t9720, %t9721
  %t9723 = and i64 %t9722, 7
  %t9724 = icmp eq i64 %t9723, 0
  br i1 %t9724, label %fixfast2375, label %fixslow2376
fixfast2375:
  %t9725 = icmp slt i64 %t9720, %t9721
  %t9726 = select i1 %t9725, i64 257, i64 1
  br label %fixmerge2377
fixslow2376:
  %t9727 = call i64 @rt_lt(i64 %t9720, i64 %t9721)
  br label %fixmerge2377
fixmerge2377:
  %t9728 = phi i64 [ %t9726, %fixfast2375 ], [ %t9727, %fixslow2376 ]
  br label %merge2374
else2373:
  br label %merge2374
merge2374:
  %t9729 = phi i64 [ %t9728, %fixmerge2377 ], [ 1, %else2373 ]
  %t9730 = icmp ne i64 %t9729, 1
  br i1 %t9730, label %then2378, label %else2379
then2378:
  %t9731 = call i64 @rt_eof_object()
  ret i64 %t9731
else2379:
  %t9732 = call i64 @rt_record_ref(i64 %t9702, i64 16)
  %t9733 = call i64 @rt_record_ref(i64 %t9702, i64 24)
  %t9734 = call i64 @rt_cdr(i64 %t9712)
  %t9735 = call i64 @rt_car(i64 %t9712)
  %t9736 = or i64 %t9734, %t9735
  %t9737 = and i64 %t9736, 7
  %t9738 = icmp eq i64 %t9737, 0
  br i1 %t9738, label %fixfast2380, label %fixslow2381
fixfast2380:
  %t9739 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t9734, i64 %t9735)
  %t9740 = extractvalue {i64, i1} %t9739, 0
  %t9741 = extractvalue {i64, i1} %t9739, 1
  br i1 %t9741, label %fixslow2381, label %fixmerge2382
fixslow2381:
  %t9742 = call i64 @rt_sub(i64 %t9734, i64 %t9735)
  br label %fixmerge2382
fixmerge2382:
  %t9743 = phi i64 [ %t9740, %fixfast2380 ], [ %t9742, %fixslow2381 ]
  %t9744 = call i64 @rt_bytevector_length(i64 %t9732)
  %t9745 = or i64 %t9744, %t9733
  %t9746 = and i64 %t9745, 7
  %t9747 = icmp eq i64 %t9746, 0
  br i1 %t9747, label %fixfast2383, label %fixslow2384
fixfast2383:
  %t9748 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t9744, i64 %t9733)
  %t9749 = extractvalue {i64, i1} %t9748, 0
  %t9750 = extractvalue {i64, i1} %t9748, 1
  br i1 %t9750, label %fixslow2384, label %fixmerge2385
fixslow2384:
  %t9751 = call i64 @rt_sub(i64 %t9744, i64 %t9733)
  br label %fixmerge2385
fixmerge2385:
  %t9752 = phi i64 [ %t9749, %fixfast2383 ], [ %t9751, %fixslow2384 ]
  %t9753 = load i64, ptr @"scheme.base:min"
  call void @rt_check_callable(i64 %t9753)
  %t9754 = and i64 %t9753, -8
  %t9755 = inttoptr i64 %t9754 to ptr
  %t9756 = load i64, ptr %t9755
  %t9757 = inttoptr i64 %t9756 to ptr
  %t9758 = call fastcc i64%t9757(i64 %t9753, i64 2, i64 %t9743, i64 %t9752, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9759 = call i64 @rt_car(i64 %t9712)
  %t9760 = or i64 %t9733, %t9758
  %t9761 = and i64 %t9760, 7
  %t9762 = icmp eq i64 %t9761, 0
  br i1 %t9762, label %fixfast2386, label %fixslow2387
fixfast2386:
  %t9763 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9733, i64 %t9758)
  %t9764 = extractvalue {i64, i1} %t9763, 0
  %t9765 = extractvalue {i64, i1} %t9763, 1
  br i1 %t9765, label %fixslow2387, label %fixmerge2388
fixslow2387:
  %t9766 = call i64 @rt_add(i64 %t9733, i64 %t9758)
  br label %fixmerge2388
fixmerge2388:
  %t9767 = phi i64 [ %t9764, %fixfast2386 ], [ %t9766, %fixslow2387 ]
  %t9768 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t9768)
  %t9769 = and i64 %t9768, -8
  %t9770 = inttoptr i64 %t9769 to ptr
  %t9771 = load i64, ptr %t9770
  %t9772 = inttoptr i64 %t9771 to ptr
  %t9773 = call fastcc i64%t9772(i64 %t9768, i64 5, i64 %a0, i64 %t9759, i64 %t9732, i64 %t9733, i64 %t9767, i64 0, i64 0, i64 0, ptr null)
  %t9774 = or i64 %t9733, %t9758
  %t9775 = and i64 %t9774, 7
  %t9776 = icmp eq i64 %t9775, 0
  br i1 %t9776, label %fixfast2389, label %fixslow2390
fixfast2389:
  %t9777 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9733, i64 %t9758)
  %t9778 = extractvalue {i64, i1} %t9777, 0
  %t9779 = extractvalue {i64, i1} %t9777, 1
  br i1 %t9779, label %fixslow2390, label %fixmerge2391
fixslow2390:
  %t9780 = call i64 @rt_add(i64 %t9733, i64 %t9758)
  br label %fixmerge2391
fixmerge2391:
  %t9781 = phi i64 [ %t9778, %fixfast2389 ], [ %t9780, %fixslow2390 ]
  %t9782 = call i64 @rt_record_set(i64 %t9702, i64 24, i64 %t9781)
  ret i64 %t9758
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-bytevector!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9783 = call i64 @rt_pair_p(i64 2)
  %t9784 = icmp ne i64 %t9783, 1
  br i1 %t9784, label %then2392, label %else2393
then2392:
  %t9785 = call i64 @rt_car(i64 2)
  %t9786 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t9786)
  %t9787 = and i64 %t9786, -8
  %t9788 = inttoptr i64 %t9787 to ptr
  %t9789 = load i64, ptr %t9788
  %t9790 = inttoptr i64 %t9789 to ptr
  %t9791 = call fastcc i64%t9790(i64 %t9786, i64 1, i64 %t9785, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2394
else2393:
  br label %merge2394
merge2394:
  %t9792 = phi i64 [ %t9791, %then2392 ], [ 2, %else2393 ]
  %t9793 = load i64, ptr @.sym.slot.681
  %t9794 = icmp eq i64 %t9793, 0
  br i1 %t9794, label %intern2395, label %interned2396
intern2395:
  %t9795 = call i64 @rt_intern(ptr @.str.sym.680)
  store i64 %t9795, ptr @.sym.slot.681
  br label %interned2396
interned2396:
  %t9796 = phi i64 [ %t9793, %merge2394 ], [ %t9795, %intern2395 ]
  %t9797 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t9797)
  %t9798 = and i64 %t9797, -8
  %t9799 = inttoptr i64 %t9798 to ptr
  %t9800 = load i64, ptr %t9799
  %t9801 = inttoptr i64 %t9800 to ptr
  %t9802 = call fastcc i64%t9801(i64 %t9797, i64 2, i64 %t9792, i64 %t9796, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9803 = load i64, ptr @.sym.slot.681
  %t9804 = icmp eq i64 %t9803, 0
  br i1 %t9804, label %intern2397, label %interned2398
intern2397:
  %t9805 = call i64 @rt_intern(ptr @.str.sym.680)
  store i64 %t9805, ptr @.sym.slot.681
  br label %interned2398
interned2398:
  %t9806 = phi i64 [ %t9803, %interned2396 ], [ %t9805, %intern2397 ]
  %t9807 = load i64, ptr @"scheme.base:%byte-range"
  call void @rt_check_callable(i64 %t9807)
  %t9808 = and i64 %t9807, -8
  %t9809 = inttoptr i64 %t9808 to ptr
  %t9810 = load i64, ptr %t9809
  %t9811 = inttoptr i64 %t9810 to ptr
  %t9812 = call fastcc i64%t9811(i64 %t9807, i64 3, i64 %t9806, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9813 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t9813)
  %t9814 = and i64 %t9813, -8
  %t9815 = inttoptr i64 %t9814 to ptr
  %t9816 = load i64, ptr %t9815
  %t9817 = inttoptr i64 %t9816 to ptr
  %t9818 = call fastcc i64%t9817(i64 %t9813, i64 1, i64 %t9802, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9819 = icmp ne i64 %t9818, 1
  br i1 %t9819, label %then2399, label %else2400
then2399:
  %t9820 = call i64 @rt_car(i64 %t9812)
  %t9821 = call i64 @rt_cdr(i64 %t9812)
  %t9822 = or i64 %t9820, %t9821
  %t9823 = and i64 %t9822, 7
  %t9824 = icmp eq i64 %t9823, 0
  br i1 %t9824, label %fixfast2402, label %fixslow2403
fixfast2402:
  %t9825 = icmp slt i64 %t9820, %t9821
  %t9826 = select i1 %t9825, i64 257, i64 1
  br label %fixmerge2404
fixslow2403:
  %t9827 = call i64 @rt_lt(i64 %t9820, i64 %t9821)
  br label %fixmerge2404
fixmerge2404:
  %t9828 = phi i64 [ %t9826, %fixfast2402 ], [ %t9827, %fixslow2403 ]
  br label %merge2401
else2400:
  br label %merge2401
merge2401:
  %t9829 = phi i64 [ %t9828, %fixmerge2404 ], [ 1, %else2400 ]
  %t9830 = icmp ne i64 %t9829, 1
  br i1 %t9830, label %then2405, label %else2406
then2405:
  %t9831 = call i64 @rt_eof_object()
  ret i64 %t9831
else2406:
  %t9832 = call i64 @rt_record_ref(i64 %t9802, i64 16)
  %t9833 = call i64 @rt_record_ref(i64 %t9802, i64 24)
  %t9834 = call i64 @rt_cdr(i64 %t9812)
  %t9835 = call i64 @rt_car(i64 %t9812)
  %t9836 = or i64 %t9834, %t9835
  %t9837 = and i64 %t9836, 7
  %t9838 = icmp eq i64 %t9837, 0
  br i1 %t9838, label %fixfast2407, label %fixslow2408
fixfast2407:
  %t9839 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t9834, i64 %t9835)
  %t9840 = extractvalue {i64, i1} %t9839, 0
  %t9841 = extractvalue {i64, i1} %t9839, 1
  br i1 %t9841, label %fixslow2408, label %fixmerge2409
fixslow2408:
  %t9842 = call i64 @rt_sub(i64 %t9834, i64 %t9835)
  br label %fixmerge2409
fixmerge2409:
  %t9843 = phi i64 [ %t9840, %fixfast2407 ], [ %t9842, %fixslow2408 ]
  %t9844 = call i64 @rt_bytevector_length(i64 %t9832)
  %t9845 = or i64 %t9844, %t9833
  %t9846 = and i64 %t9845, 7
  %t9847 = icmp eq i64 %t9846, 0
  br i1 %t9847, label %fixfast2410, label %fixslow2411
fixfast2410:
  %t9848 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t9844, i64 %t9833)
  %t9849 = extractvalue {i64, i1} %t9848, 0
  %t9850 = extractvalue {i64, i1} %t9848, 1
  br i1 %t9850, label %fixslow2411, label %fixmerge2412
fixslow2411:
  %t9851 = call i64 @rt_sub(i64 %t9844, i64 %t9833)
  br label %fixmerge2412
fixmerge2412:
  %t9852 = phi i64 [ %t9849, %fixfast2410 ], [ %t9851, %fixslow2411 ]
  %t9853 = load i64, ptr @"scheme.base:min"
  call void @rt_check_callable(i64 %t9853)
  %t9854 = and i64 %t9853, -8
  %t9855 = inttoptr i64 %t9854 to ptr
  %t9856 = load i64, ptr %t9855
  %t9857 = inttoptr i64 %t9856 to ptr
  %t9858 = call fastcc i64%t9857(i64 %t9853, i64 2, i64 %t9843, i64 %t9852, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9859 = call i64 @rt_car(i64 %t9812)
  %t9860 = or i64 %t9833, %t9858
  %t9861 = and i64 %t9860, 7
  %t9862 = icmp eq i64 %t9861, 0
  br i1 %t9862, label %fixfast2413, label %fixslow2414
fixfast2413:
  %t9863 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9833, i64 %t9858)
  %t9864 = extractvalue {i64, i1} %t9863, 0
  %t9865 = extractvalue {i64, i1} %t9863, 1
  br i1 %t9865, label %fixslow2414, label %fixmerge2415
fixslow2414:
  %t9866 = call i64 @rt_add(i64 %t9833, i64 %t9858)
  br label %fixmerge2415
fixmerge2415:
  %t9867 = phi i64 [ %t9864, %fixfast2413 ], [ %t9866, %fixslow2414 ]
  %t9868 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t9868)
  %t9869 = and i64 %t9868, -8
  %t9870 = inttoptr i64 %t9869 to ptr
  %t9871 = load i64, ptr %t9870
  %t9872 = inttoptr i64 %t9871 to ptr
  %t9873 = call fastcc i64%t9872(i64 %t9868, i64 5, i64 %a0, i64 %t9859, i64 %t9832, i64 %t9833, i64 %t9867, i64 0, i64 0, i64 0, ptr null)
  %t9874 = or i64 %t9833, %t9858
  %t9875 = and i64 %t9874, 7
  %t9876 = icmp eq i64 %t9875, 0
  br i1 %t9876, label %fixfast2416, label %fixslow2417
fixfast2416:
  %t9877 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9833, i64 %t9858)
  %t9878 = extractvalue {i64, i1} %t9877, 0
  %t9879 = extractvalue {i64, i1} %t9877, 1
  br i1 %t9879, label %fixslow2417, label %fixmerge2418
fixslow2417:
  %t9880 = call i64 @rt_add(i64 %t9833, i64 %t9858)
  br label %fixmerge2418
fixmerge2418:
  %t9881 = phi i64 [ %t9878, %fixfast2416 ], [ %t9880, %fixslow2417 ]
  %t9882 = call i64 @rt_record_set(i64 %t9802, i64 24, i64 %t9881)
  ret i64 %t9858
}

define fastcc i64 @"scheme.base:code:%byte-reserve!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9886 = icmp eq i64 %argc, 2
  br i1 %t9886, label %argok2420, label %arityerr2419
arityerr2419:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.683)
  unreachable
argok2420:
  %t9887 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t9888 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t9889 = or i64 %t9888, %a1
  %t9890 = and i64 %t9889, 7
  %t9891 = icmp eq i64 %t9890, 0
  br i1 %t9891, label %fixfast2421, label %fixslow2422
fixfast2421:
  %t9892 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9888, i64 %a1)
  %t9893 = extractvalue {i64, i1} %t9892, 0
  %t9894 = extractvalue {i64, i1} %t9892, 1
  br i1 %t9894, label %fixslow2422, label %fixmerge2423
fixslow2422:
  %t9895 = call i64 @rt_add(i64 %t9888, i64 %a1)
  br label %fixmerge2423
fixmerge2423:
  %t9896 = phi i64 [ %t9893, %fixfast2421 ], [ %t9895, %fixslow2422 ]
  %t9897 = call i64 @rt_bytevector_length(i64 %t9887)
  %t9898 = or i64 %t9897, %t9896
  %t9899 = and i64 %t9898, 7
  %t9900 = icmp eq i64 %t9899, 0
  br i1 %t9900, label %fixfast2424, label %fixslow2425
fixfast2424:
  %t9901 = icmp slt i64 %t9897, %t9896
  %t9902 = select i1 %t9901, i64 257, i64 1
  br label %fixmerge2426
fixslow2425:
  %t9903 = call i64 @rt_lt(i64 %t9897, i64 %t9896)
  br label %fixmerge2426
fixmerge2426:
  %t9904 = phi i64 [ %t9902, %fixfast2424 ], [ %t9903, %fixslow2425 ]
  %t9905 = icmp ne i64 %t9904, 1
  br i1 %t9905, label %then2427, label %else2428
then2427:
  %t9906 = call i64 @rt_bytevector_length(i64 %t9887)
  %t9907 = or i64 16, %t9906
  %t9908 = and i64 %t9907, 7
  %t9909 = icmp eq i64 %t9908, 0
  br i1 %t9909, label %fixfast2429, label %fixslow2430
fixfast2429:
  %t9910 = ashr i64 16, 3
  %t9911 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t9910, i64 %t9906)
  %t9912 = extractvalue {i64, i1} %t9911, 0
  %t9913 = extractvalue {i64, i1} %t9911, 1
  br i1 %t9913, label %fixslow2430, label %fixmerge2431
fixslow2430:
  %t9914 = call i64 @rt_mul(i64 16, i64 %t9906)
  br label %fixmerge2431
fixmerge2431:
  %t9915 = phi i64 [ %t9912, %fixfast2429 ], [ %t9914, %fixslow2430 ]
  %t9916 = load i64, ptr @"scheme.base:max"
  call void @rt_check_callable(i64 %t9916)
  %t9917 = and i64 %t9916, -8
  %t9918 = inttoptr i64 %t9917 to ptr
  %t9919 = load i64, ptr %t9918
  %t9920 = inttoptr i64 %t9919 to ptr
  %t9921 = call fastcc i64%t9920(i64 %t9916, i64 2, i64 %t9896, i64 %t9915, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9922 = call i64 @rt_make_bytevector(i64 %t9921, i64 0)
  %t9923 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t9923)
  %t9924 = and i64 %t9923, -8
  %t9925 = inttoptr i64 %t9924 to ptr
  %t9926 = load i64, ptr %t9925
  %t9927 = inttoptr i64 %t9926 to ptr
  %t9928 = call fastcc i64%t9927(i64 %t9923, i64 5, i64 %t9922, i64 0, i64 %t9887, i64 0, i64 %t9888, i64 0, i64 0, i64 0, ptr null)
  %t9929 = call i64 @rt_record_set(i64 %a0, i64 16, i64 %t9922)
  ret i64 %t9929
else2428:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:write-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9933 = icmp sge i64 %argc, 1
  br i1 %t9933, label %argok2433, label %arityerr2432
arityerr2432:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.685)
  unreachable
argok2433:
  %t9934 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9934
  %t9935 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9935
  %t9936 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9936
  %t9937 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9937
  %t9938 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9938
  %t9939 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9939
  %t9940 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9940
  %t9941 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9941
  %t9942 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t9943 = load i64, ptr @.sym.slot.687
  %t9944 = icmp eq i64 %t9943, 0
  br i1 %t9944, label %intern2434, label %interned2435
intern2434:
  %t9945 = call i64 @rt_intern(ptr @.str.sym.686)
  store i64 %t9945, ptr @.sym.slot.687
  br label %interned2435
interned2435:
  %t9946 = phi i64 [ %t9943, %argok2433 ], [ %t9945, %intern2434 ]
  %t9947 = load i64, ptr @"scheme.base:%binary-output-arg"
  call void @rt_check_callable(i64 %t9947)
  %t9948 = and i64 %t9947, -8
  %t9949 = inttoptr i64 %t9948 to ptr
  %t9950 = load i64, ptr %t9949
  %t9951 = inttoptr i64 %t9950 to ptr
  %t9952 = call fastcc i64%t9951(i64 %t9947, i64 2, i64 %t9942, i64 %t9946, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9953 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t9953)
  %t9954 = and i64 %t9953, -8
  %t9955 = inttoptr i64 %t9954 to ptr
  %t9956 = load i64, ptr %t9955
  %t9957 = inttoptr i64 %t9956 to ptr
  %t9958 = call fastcc i64%t9957(i64 %t9953, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9959 = icmp ne i64 %t9958, 1
  br i1 %t9959, label %then2436, label %else2437
then2436:
  %t9960 = or i64 0, %a0
  %t9961 = and i64 %t9960, 7
  %t9962 = icmp eq i64 %t9961, 0
  br i1 %t9962, label %fixfast2439, label %fixslow2440
fixfast2439:
  %t9963 = icmp slt i64 0, %a0
  %t9964 = select i1 %t9963, i64 257, i64 1
  br label %fixmerge2441
fixslow2440:
  %t9965 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge2441
fixmerge2441:
  %t9966 = phi i64 [ %t9964, %fixfast2439 ], [ %t9965, %fixslow2440 ]
  %t9967 = icmp ne i64 %t9966, 1
  br i1 %t9967, label %then2442, label %else2443
then2442:
  br label %merge2444
else2443:
  %t9968 = or i64 0, %a0
  %t9969 = and i64 %t9968, 7
  %t9970 = icmp eq i64 %t9969, 0
  br i1 %t9970, label %fixfast2445, label %fixslow2446
fixfast2445:
  %t9971 = icmp eq i64 0, %a0
  %t9972 = select i1 %t9971, i64 257, i64 1
  br label %fixmerge2447
fixslow2446:
  %t9973 = call i64 @rt_num_eq(i64 0, i64 %a0)
  br label %fixmerge2447
fixmerge2447:
  %t9974 = phi i64 [ %t9972, %fixfast2445 ], [ %t9973, %fixslow2446 ]
  br label %merge2444
merge2444:
  %t9975 = phi i64 [ 257, %then2442 ], [ %t9974, %fixmerge2447 ]
  %t9976 = icmp ne i64 %t9975, 1
  br i1 %t9976, label %then2448, label %else2449
then2448:
  %t9977 = or i64 %a0, 2040
  %t9978 = and i64 %t9977, 7
  %t9979 = icmp eq i64 %t9978, 0
  br i1 %t9979, label %fixfast2451, label %fixslow2452
fixfast2451:
  %t9980 = icmp slt i64 %a0, 2040
  %t9981 = select i1 %t9980, i64 257, i64 1
  br label %fixmerge2453
fixslow2452:
  %t9982 = call i64 @rt_lt(i64 %a0, i64 2040)
  br label %fixmerge2453
fixmerge2453:
  %t9983 = phi i64 [ %t9981, %fixfast2451 ], [ %t9982, %fixslow2452 ]
  %t9984 = icmp ne i64 %t9983, 1
  br i1 %t9984, label %then2454, label %else2455
then2454:
  br label %merge2456
else2455:
  %t9985 = or i64 %a0, 2040
  %t9986 = and i64 %t9985, 7
  %t9987 = icmp eq i64 %t9986, 0
  br i1 %t9987, label %fixfast2457, label %fixslow2458
fixfast2457:
  %t9988 = icmp eq i64 %a0, 2040
  %t9989 = select i1 %t9988, i64 257, i64 1
  br label %fixmerge2459
fixslow2458:
  %t9990 = call i64 @rt_num_eq(i64 %a0, i64 2040)
  br label %fixmerge2459
fixmerge2459:
  %t9991 = phi i64 [ %t9989, %fixfast2457 ], [ %t9990, %fixslow2458 ]
  br label %merge2456
merge2456:
  %t9992 = phi i64 [ 257, %then2454 ], [ %t9991, %fixmerge2459 ]
  br label %merge2450
else2449:
  br label %merge2450
merge2450:
  %t9993 = phi i64 [ %t9992, %merge2456 ], [ 1, %else2449 ]
  br label %merge2438
else2437:
  br label %merge2438
merge2438:
  %t9994 = phi i64 [ %t9993, %merge2450 ], [ 1, %else2437 ]
  %t9995 = call i64 @rt_not(i64 %t9994)
  %t9996 = icmp ne i64 %t9995, 1
  br i1 %t9996, label %then2460, label %else2461
then2460:
  %t9997 = load i64, ptr @.sym.slot.687
  %t9998 = icmp eq i64 %t9997, 0
  br i1 %t9998, label %intern2463, label %interned2464
intern2463:
  %t9999 = call i64 @rt_intern(ptr @.str.sym.686)
  store i64 %t9999, ptr @.sym.slot.687
  br label %interned2464
interned2464:
  %t10000 = phi i64 [ %t9997, %then2460 ], [ %t9999, %intern2463 ]
  %t10001 = ptrtoint ptr @.str.obj.689 to i64
  %t10002 = or i64 %t10001, 7
  %t10003 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t10003)
  %t10004 = and i64 %t10003, -8
  %t10005 = inttoptr i64 %t10004 to ptr
  %t10006 = load i64, ptr %t10005
  %t10007 = inttoptr i64 %t10006 to ptr
  %t10008 = call fastcc i64%t10007(i64 %t10003, i64 3, i64 %t10000, i64 %t10002, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2462
else2461:
  br label %merge2462
merge2462:
  %t10009 = phi i64 [ %t10008, %interned2464 ], [ 17, %else2461 ]
  %t10010 = load i64, ptr @"scheme.base:%byte-reserve!"
  call void @rt_check_callable(i64 %t10010)
  %t10011 = and i64 %t10010, -8
  %t10012 = inttoptr i64 %t10011 to ptr
  %t10013 = load i64, ptr %t10012
  %t10014 = inttoptr i64 %t10013 to ptr
  %t10015 = call fastcc i64%t10014(i64 %t10010, i64 2, i64 %t9952, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10016 = call i64 @rt_record_ref(i64 %t9952, i64 16)
  %t10017 = call i64 @rt_record_ref(i64 %t9952, i64 24)
  %t10018 = call i64 @rt_bytevector_u8_set(i64 %t10016, i64 %t10017, i64 %a0)
  %t10019 = call i64 @rt_record_ref(i64 %t9952, i64 24)
  %t10020 = or i64 %t10019, 8
  %t10021 = and i64 %t10020, 7
  %t10022 = icmp eq i64 %t10021, 0
  br i1 %t10022, label %fixfast2465, label %fixslow2466
fixfast2465:
  %t10023 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t10019, i64 8)
  %t10024 = extractvalue {i64, i1} %t10023, 0
  %t10025 = extractvalue {i64, i1} %t10023, 1
  br i1 %t10025, label %fixslow2466, label %fixmerge2467
fixslow2466:
  %t10026 = call i64 @rt_add(i64 %t10019, i64 8)
  br label %fixmerge2467
fixmerge2467:
  %t10027 = phi i64 [ %t10024, %fixfast2465 ], [ %t10026, %fixslow2466 ]
  %t10028 = call i64 @rt_record_set(i64 %t9952, i64 24, i64 %t10027)
  ret i64 %t10028
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cwrite-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10029 = load i64, ptr @.sym.slot.687
  %t10030 = icmp eq i64 %t10029, 0
  br i1 %t10030, label %intern2468, label %interned2469
intern2468:
  %t10031 = call i64 @rt_intern(ptr @.str.sym.686)
  store i64 %t10031, ptr @.sym.slot.687
  br label %interned2469
interned2469:
  %t10032 = phi i64 [ %t10029, %entry ], [ %t10031, %intern2468 ]
  %t10033 = load i64, ptr @"scheme.base:%binary-output-arg"
  call void @rt_check_callable(i64 %t10033)
  %t10034 = and i64 %t10033, -8
  %t10035 = inttoptr i64 %t10034 to ptr
  %t10036 = load i64, ptr %t10035
  %t10037 = inttoptr i64 %t10036 to ptr
  %t10038 = call fastcc i64%t10037(i64 %t10033, i64 2, i64 2, i64 %t10032, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10039 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t10039)
  %t10040 = and i64 %t10039, -8
  %t10041 = inttoptr i64 %t10040 to ptr
  %t10042 = load i64, ptr %t10041
  %t10043 = inttoptr i64 %t10042 to ptr
  %t10044 = call fastcc i64%t10043(i64 %t10039, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10045 = icmp ne i64 %t10044, 1
  br i1 %t10045, label %then2470, label %else2471
then2470:
  %t10046 = or i64 0, %a0
  %t10047 = and i64 %t10046, 7
  %t10048 = icmp eq i64 %t10047, 0
  br i1 %t10048, label %fixfast2473, label %fixslow2474
fixfast2473:
  %t10049 = icmp slt i64 0, %a0
  %t10050 = select i1 %t10049, i64 257, i64 1
  br label %fixmerge2475
fixslow2474:
  %t10051 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge2475
fixmerge2475:
  %t10052 = phi i64 [ %t10050, %fixfast2473 ], [ %t10051, %fixslow2474 ]
  %t10053 = icmp ne i64 %t10052, 1
  br i1 %t10053, label %then2476, label %else2477
then2476:
  br label %merge2478
else2477:
  %t10054 = or i64 0, %a0
  %t10055 = and i64 %t10054, 7
  %t10056 = icmp eq i64 %t10055, 0
  br i1 %t10056, label %fixfast2479, label %fixslow2480
fixfast2479:
  %t10057 = icmp eq i64 0, %a0
  %t10058 = select i1 %t10057, i64 257, i64 1
  br label %fixmerge2481
fixslow2480:
  %t10059 = call i64 @rt_num_eq(i64 0, i64 %a0)
  br label %fixmerge2481
fixmerge2481:
  %t10060 = phi i64 [ %t10058, %fixfast2479 ], [ %t10059, %fixslow2480 ]
  br label %merge2478
merge2478:
  %t10061 = phi i64 [ 257, %then2476 ], [ %t10060, %fixmerge2481 ]
  %t10062 = icmp ne i64 %t10061, 1
  br i1 %t10062, label %then2482, label %else2483
then2482:
  %t10063 = or i64 %a0, 2040
  %t10064 = and i64 %t10063, 7
  %t10065 = icmp eq i64 %t10064, 0
  br i1 %t10065, label %fixfast2485, label %fixslow2486
fixfast2485:
  %t10066 = icmp slt i64 %a0, 2040
  %t10067 = select i1 %t10066, i64 257, i64 1
  br label %fixmerge2487
fixslow2486:
  %t10068 = call i64 @rt_lt(i64 %a0, i64 2040)
  br label %fixmerge2487
fixmerge2487:
  %t10069 = phi i64 [ %t10067, %fixfast2485 ], [ %t10068, %fixslow2486 ]
  %t10070 = icmp ne i64 %t10069, 1
  br i1 %t10070, label %then2488, label %else2489
then2488:
  br label %merge2490
else2489:
  %t10071 = or i64 %a0, 2040
  %t10072 = and i64 %t10071, 7
  %t10073 = icmp eq i64 %t10072, 0
  br i1 %t10073, label %fixfast2491, label %fixslow2492
fixfast2491:
  %t10074 = icmp eq i64 %a0, 2040
  %t10075 = select i1 %t10074, i64 257, i64 1
  br label %fixmerge2493
fixslow2492:
  %t10076 = call i64 @rt_num_eq(i64 %a0, i64 2040)
  br label %fixmerge2493
fixmerge2493:
  %t10077 = phi i64 [ %t10075, %fixfast2491 ], [ %t10076, %fixslow2492 ]
  br label %merge2490
merge2490:
  %t10078 = phi i64 [ 257, %then2488 ], [ %t10077, %fixmerge2493 ]
  br label %merge2484
else2483:
  br label %merge2484
merge2484:
  %t10079 = phi i64 [ %t10078, %merge2490 ], [ 1, %else2483 ]
  br label %merge2472
else2471:
  br label %merge2472
merge2472:
  %t10080 = phi i64 [ %t10079, %merge2484 ], [ 1, %else2471 ]
  %t10081 = call i64 @rt_not(i64 %t10080)
  %t10082 = icmp ne i64 %t10081, 1
  br i1 %t10082, label %then2494, label %else2495
then2494:
  %t10083 = load i64, ptr @.sym.slot.687
  %t10084 = icmp eq i64 %t10083, 0
  br i1 %t10084, label %intern2497, label %interned2498
intern2497:
  %t10085 = call i64 @rt_intern(ptr @.str.sym.686)
  store i64 %t10085, ptr @.sym.slot.687
  br label %interned2498
interned2498:
  %t10086 = phi i64 [ %t10083, %then2494 ], [ %t10085, %intern2497 ]
  %t10087 = ptrtoint ptr @.str.obj.689 to i64
  %t10088 = or i64 %t10087, 7
  %t10089 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t10089)
  %t10090 = and i64 %t10089, -8
  %t10091 = inttoptr i64 %t10090 to ptr
  %t10092 = load i64, ptr %t10091
  %t10093 = inttoptr i64 %t10092 to ptr
  %t10094 = call fastcc i64%t10093(i64 %t10089, i64 3, i64 %t10086, i64 %t10088, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2496
else2495:
  br label %merge2496
merge2496:
  %t10095 = phi i64 [ %t10094, %interned2498 ], [ 17, %else2495 ]
  %t10096 = load i64, ptr @"scheme.base:%byte-reserve!"
  call void @rt_check_callable(i64 %t10096)
  %t10097 = and i64 %t10096, -8
  %t10098 = inttoptr i64 %t10097 to ptr
  %t10099 = load i64, ptr %t10098
  %t10100 = inttoptr i64 %t10099 to ptr
  %t10101 = call fastcc i64%t10100(i64 %t10096, i64 2, i64 %t10038, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10102 = call i64 @rt_record_ref(i64 %t10038, i64 16)
  %t10103 = call i64 @rt_record_ref(i64 %t10038, i64 24)
  %t10104 = call i64 @rt_bytevector_u8_set(i64 %t10102, i64 %t10103, i64 %a0)
  %t10105 = call i64 @rt_record_ref(i64 %t10038, i64 24)
  %t10106 = or i64 %t10105, 8
  %t10107 = and i64 %t10106, 7
  %t10108 = icmp eq i64 %t10107, 0
  br i1 %t10108, label %fixfast2499, label %fixslow2500
fixfast2499:
  %t10109 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t10105, i64 8)
  %t10110 = extractvalue {i64, i1} %t10109, 0
  %t10111 = extractvalue {i64, i1} %t10109, 1
  br i1 %t10111, label %fixslow2500, label %fixmerge2501
fixslow2500:
  %t10112 = call i64 @rt_add(i64 %t10105, i64 8)
  br label %fixmerge2501
fixmerge2501:
  %t10113 = phi i64 [ %t10110, %fixfast2499 ], [ %t10112, %fixslow2500 ]
  %t10114 = call i64 @rt_record_set(i64 %t10038, i64 24, i64 %t10113)
  ret i64 %t10114
}

define fastcc i64 @"scheme.base:code:write-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t10118 = icmp sge i64 %argc, 1
  br i1 %t10118, label %argok2503, label %arityerr2502
arityerr2502:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.691)
  unreachable
argok2503:
  %t10119 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t10119
  %t10120 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t10120
  %t10121 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t10121
  %t10122 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t10122
  %t10123 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t10123
  %t10124 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t10124
  %t10125 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t10125
  %t10126 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t10126
  %t10127 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t10128 = call i64 @rt_pair_p(i64 %t10127)
  %t10129 = icmp ne i64 %t10128, 1
  br i1 %t10129, label %then2504, label %else2505
then2504:
  %t10130 = call i64 @rt_car(i64 %t10127)
  %t10131 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t10131)
  %t10132 = and i64 %t10131, -8
  %t10133 = inttoptr i64 %t10132 to ptr
  %t10134 = load i64, ptr %t10133
  %t10135 = inttoptr i64 %t10134 to ptr
  %t10136 = call fastcc i64%t10135(i64 %t10131, i64 1, i64 %t10130, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2506
else2505:
  br label %merge2506
merge2506:
  %t10137 = phi i64 [ %t10136, %then2504 ], [ 2, %else2505 ]
  %t10138 = load i64, ptr @.sym.slot.693
  %t10139 = icmp eq i64 %t10138, 0
  br i1 %t10139, label %intern2507, label %interned2508
intern2507:
  %t10140 = call i64 @rt_intern(ptr @.str.sym.692)
  store i64 %t10140, ptr @.sym.slot.693
  br label %interned2508
interned2508:
  %t10141 = phi i64 [ %t10138, %merge2506 ], [ %t10140, %intern2507 ]
  %t10142 = load i64, ptr @"scheme.base:%binary-output-arg"
  call void @rt_check_callable(i64 %t10142)
  %t10143 = and i64 %t10142, -8
  %t10144 = inttoptr i64 %t10143 to ptr
  %t10145 = load i64, ptr %t10144
  %t10146 = inttoptr i64 %t10145 to ptr
  %t10147 = call fastcc i64%t10146(i64 %t10142, i64 2, i64 %t10137, i64 %t10141, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10148 = load i64, ptr @.sym.slot.693
  %t10149 = icmp eq i64 %t10148, 0
  br i1 %t10149, label %intern2509, label %interned2510
intern2509:
  %t10150 = call i64 @rt_intern(ptr @.str.sym.692)
  store i64 %t10150, ptr @.sym.slot.693
  br label %interned2510
interned2510:
  %t10151 = phi i64 [ %t10148, %interned2508 ], [ %t10150, %intern2509 ]
  %t10152 = load i64, ptr @"scheme.base:%byte-range"
  call void @rt_check_callable(i64 %t10152)
  %t10153 = and i64 %t10152, -8
  %t10154 = inttoptr i64 %t10153 to ptr
  %t10155 = load i64, ptr %t10154
  %t10156 = inttoptr i64 %t10155 to ptr
  %t10157 = call fastcc i64%t10156(i64 %t10152, i64 3, i64 %t10151, i64 %a0, i64 %t10127, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10158 = call i64 @rt_cdr(i64 %t10157)
  %t10159 = call i64 @rt_car(i64 %t10157)
  %t10160 = or i64 %t10158, %t10159
  %t10161 = and i64 %t10160, 7
  %t10162 = icmp eq i64 %t10161, 0
  br i1 %t10162, label %fixfast2511, label %fixslow2512
fixfast2511:
  %t10163 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t10158, i64 %t10159)
  %t10164 = extractvalue {i64, i1} %t10163, 0
  %t10165 = extractvalue {i64, i1} %t10163, 1
  br i1 %t10165, label %fixslow2512, label %fixmerge2513
fixslow2512:
  %t10166 = call i64 @rt_sub(i64 %t10158, i64 %t10159)
  br label %fixmerge2513
fixmerge2513:
  %t10167 = phi i64 [ %t10164, %fixfast2511 ], [ %t10166, %fixslow2512 ]
  %t10168 = load i64, ptr @"scheme.base:%byte-reserve!"
  call void @rt_check_callable(i64 %t10168)
  %t10169 = and i64 %t10168, -8
  %t10170 = inttoptr i64 %t10169 to ptr
  %t10171 = load i64, ptr %t10170
  %t10172 = inttoptr i64 %t10171 to ptr
  %t10173 = call fastcc i64%t10172(i64 %t10168, i64 2, i64 %t10147, i64 %t10167, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10174 = call i64 @rt_record_ref(i64 %t10147, i64 16)
  %t10175 = call i64 @rt_record_ref(i64 %t10147, i64 24)
  %t10176 = call i64 @rt_car(i64 %t10157)
  %t10177 = call i64 @rt_cdr(i64 %t10157)
  %t10178 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t10178)
  %t10179 = and i64 %t10178, -8
  %t10180 = inttoptr i64 %t10179 to ptr
  %t10181 = load i64, ptr %t10180
  %t10182 = inttoptr i64 %t10181 to ptr
  %t10183 = call fastcc i64%t10182(i64 %t10178, i64 5, i64 %t10174, i64 %t10175, i64 %a0, i64 %t10176, i64 %t10177, i64 0, i64 0, i64 0, ptr null)
  %t10184 = call i64 @rt_record_ref(i64 %t10147, i64 24)
  %t10185 = or i64 %t10184, %t10167
  %t10186 = and i64 %t10185, 7
  %t10187 = icmp eq i64 %t10186, 0
  br i1 %t10187, label %fixfast2514, label %fixslow2515
fixfast2514:
  %t10188 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t10184, i64 %t10167)
  %t10189 = extractvalue {i64, i1} %t10188, 0
  %t10190 = extractvalue {i64, i1} %t10188, 1
  br i1 %t10190, label %fixslow2515, label %fixmerge2516
fixslow2515:
  %t10191 = call i64 @rt_add(i64 %t10184, i64 %t10167)
  br label %fixmerge2516
fixmerge2516:
  %t10192 = phi i64 [ %t10189, %fixfast2514 ], [ %t10191, %fixslow2515 ]
  %t10193 = call i64 @rt_record_set(i64 %t10147, i64 24, i64 %t10192)
  ret i64 %t10193
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cwrite-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10194 = call i64 @rt_pair_p(i64 2)
  %t10195 = icmp ne i64 %t10194, 1
  br i1 %t10195, label %then2517, label %else2518
then2517:
  %t10196 = call i64 @rt_car(i64 2)
  %t10197 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t10197)
  %t10198 = and i64 %t10197, -8
  %t10199 = inttoptr i64 %t10198 to ptr
  %t10200 = load i64, ptr %t10199
  %t10201 = inttoptr i64 %t10200 to ptr
  %t10202 = call fastcc i64%t10201(i64 %t10197, i64 1, i64 %t10196, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2519
else2518:
  br label %merge2519
merge2519:
  %t10203 = phi i64 [ %t10202, %then2517 ], [ 2, %else2518 ]
  %t10204 = load i64, ptr @.sym.slot.693
  %t10205 = icmp eq i64 %t10204, 0
  br i1 %t10205, label %intern2520, label %interned2521
intern2520:
  %t10206 = call i64 @rt_intern(ptr @.str.sym.692)
  store i64 %t10206, ptr @.sym.slot.693
  br label %interned2521
interned2521:
  %t10207 = phi i64 [ %t10204, %merge2519 ], [ %t10206, %intern2520 ]
  %t10208 = load i64, ptr @"scheme.base:%binary-output-arg"
  call void @rt_check_callable(i64 %t10208)
  %t10209 = and i64 %t10208, -8
  %t10210 = inttoptr i64 %t10209 to ptr
  %t10211 = load i64, ptr %t10210
  %t10212 = inttoptr i64 %t10211 to ptr
  %t10213 = call fastcc i64%t10212(i64 %t10208, i64 2, i64 %t10203, i64 %t10207, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10214 = load i64, ptr @.sym.slot.693
  %t10215 = icmp eq i64 %t10214, 0
  br i1 %t10215, label %intern2522, label %interned2523
intern2522:
  %t10216 = call i64 @rt_intern(ptr @.str.sym.692)
  store i64 %t10216, ptr @.sym.slot.693
  br label %interned2523
interned2523:
  %t10217 = phi i64 [ %t10214, %interned2521 ], [ %t10216, %intern2522 ]
  %t10218 = load i64, ptr @"scheme.base:%byte-range"
  call void @rt_check_callable(i64 %t10218)
  %t10219 = and i64 %t10218, -8
  %t10220 = inttoptr i64 %t10219 to ptr
  %t10221 = load i64, ptr %t10220
  %t10222 = inttoptr i64 %t10221 to ptr
  %t10223 = call fastcc i64%t10222(i64 %t10218, i64 3, i64 %t10217, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10224 = call i64 @rt_cdr(i64 %t10223)
  %t10225 = call i64 @rt_car(i64 %t10223)
  %t10226 = or i64 %t10224, %t10225
  %t10227 = and i64 %t10226, 7
  %t10228 = icmp eq i64 %t10227, 0
  br i1 %t10228, label %fixfast2524, label %fixslow2525
fixfast2524:
  %t10229 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t10224, i64 %t10225)
  %t10230 = extractvalue {i64, i1} %t10229, 0
  %t10231 = extractvalue {i64, i1} %t10229, 1
  br i1 %t10231, label %fixslow2525, label %fixmerge2526
fixslow2525:
  %t10232 = call i64 @rt_sub(i64 %t10224, i64 %t10225)
  br label %fixmerge2526
fixmerge2526:
  %t10233 = phi i64 [ %t10230, %fixfast2524 ], [ %t10232, %fixslow2525 ]
  %t10234 = load i64, ptr @"scheme.base:%byte-reserve!"
  call void @rt_check_callable(i64 %t10234)
  %t10235 = and i64 %t10234, -8
  %t10236 = inttoptr i64 %t10235 to ptr
  %t10237 = load i64, ptr %t10236
  %t10238 = inttoptr i64 %t10237 to ptr
  %t10239 = call fastcc i64%t10238(i64 %t10234, i64 2, i64 %t10213, i64 %t10233, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10240 = call i64 @rt_record_ref(i64 %t10213, i64 16)
  %t10241 = call i64 @rt_record_ref(i64 %t10213, i64 24)
  %t10242 = call i64 @rt_car(i64 %t10223)
  %t10243 = call i64 @rt_cdr(i64 %t10223)
  %t10244 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t10244)
  %t10245 = and i64 %t10244, -8
  %t10246 = inttoptr i64 %t10245 to ptr
  %t10247 = load i64, ptr %t10246
  %t10248 = inttoptr i64 %t10247 to ptr
  %t10249 = call fastcc i64%t10248(i64 %t10244, i64 5, i64 %t10240, i64 %t10241, i64 %a0, i64 %t10242, i64 %t10243, i64 0, i64 0, i64 0, ptr null)
  %t10250 = call i64 @rt_record_ref(i64 %t10213, i64 24)
  %t10251 = or i64 %t10250, %t10233
  %t10252 = and i64 %t10251, 7
  %t10253 = icmp eq i64 %t10252, 0
  br i1 %t10253, label %fixfast2527, label %fixslow2528
fixfast2527:
  %t10254 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t10250, i64 %t10233)
  %t10255 = extractvalue {i64, i1} %t10254, 0
  %t10256 = extractvalue {i64, i1} %t10254, 1
  br i1 %t10256, label %fixslow2528, label %fixmerge2529
fixslow2528:
  %t10257 = call i64 @rt_add(i64 %t10250, i64 %t10233)
  br label %fixmerge2529
fixmerge2529:
  %t10258 = phi i64 [ %t10255, %fixfast2527 ], [ %t10257, %fixslow2528 ]
  %t10259 = call i64 @rt_record_set(i64 %t10213, i64 24, i64 %t10258)
  ret i64 %t10259
}

define fastcc i64 @"scheme.base:code:%flush-binary-file"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10263 = icmp eq i64 %argc, 1
  br i1 %t10263, label %argok2531, label %arityerr2530
arityerr2530:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.695)
  unreachable
argok2531:
  %t10264 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t10265 = call i64 @rt_string_p(i64 %t10264)
  %t10266 = icmp ne i64 %t10265, 1
  br i1 %t10266, label %then2532, label %else2533
then2532:
  %t10267 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t10268 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t10269 = call i64 @rt_write_file_bytes(i64 %t10264, i64 %t10267, i64 %t10268)
  %t10270 = call i64 @rt_not(i64 %t10269)
  %t10271 = icmp ne i64 %t10270, 1
  br i1 %t10271, label %then2534, label %else2535
then2534:
  %t10272 = load i64, ptr @.sym.slot.617
  %t10273 = icmp eq i64 %t10272, 0
  br i1 %t10273, label %intern2536, label %interned2537
intern2536:
  %t10274 = call i64 @rt_intern(ptr @.str.sym.616)
  store i64 %t10274, ptr @.sym.slot.617
  br label %interned2537
interned2537:
  %t10275 = phi i64 [ %t10272, %then2534 ], [ %t10274, %intern2536 ]
  %t10276 = ptrtoint ptr @.str.obj.697 to i64
  %t10277 = or i64 %t10276, 7
  %t10278 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t10278)
  %t10279 = and i64 %t10278, -8
  %t10280 = inttoptr i64 %t10279 to ptr
  %t10281 = load i64, ptr %t10280
  %t10282 = inttoptr i64 %t10281 to ptr
  %t10283 = musttail call fastcc i64 %t10282(i64 %t10278, i64 3, i64 %t10275, i64 %t10277, i64 %t10264, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t10283
else2535:
  ret i64 17
else2533:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:string->utf8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t10287 = icmp sge i64 %argc, 1
  br i1 %t10287, label %argok2539, label %arityerr2538
arityerr2538:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.699)
  unreachable
argok2539:
  %t10288 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t10288
  %t10289 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t10289
  %t10290 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t10290
  %t10291 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t10291
  %t10292 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t10292
  %t10293 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t10293
  %t10294 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t10294
  %t10295 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t10295
  %t10296 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t10297 = call i64 @rt_null_p(i64 %t10296)
  %t10298 = icmp ne i64 %t10297, 1
  br i1 %t10298, label %then2540, label %else2541
then2540:
  br label %merge2542
else2541:
  %t10299 = call i64 @rt_car(i64 %t10296)
  %t10300 = call i64 @rt_cdr(i64 %t10296)
  %t10301 = call i64 @rt_pair_p(i64 %t10300)
  %t10302 = icmp ne i64 %t10301, 1
  br i1 %t10302, label %then2543, label %else2544
then2543:
  %t10303 = load i64, ptr @"scheme.base:cadr"
  call void @rt_check_callable(i64 %t10303)
  %t10304 = and i64 %t10303, -8
  %t10305 = inttoptr i64 %t10304 to ptr
  %t10306 = load i64, ptr %t10305
  %t10307 = inttoptr i64 %t10306 to ptr
  %t10308 = call fastcc i64%t10307(i64 %t10303, i64 1, i64 %t10296, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2545
else2544:
  %t10309 = call i64 @rt_string_length(i64 %a0)
  br label %merge2545
merge2545:
  %t10310 = phi i64 [ %t10308, %then2543 ], [ %t10309, %else2544 ]
  %t10311 = call i64 @rt_substring(i64 %a0, i64 %t10299, i64 %t10310)
  br label %merge2542
merge2542:
  %t10312 = phi i64 [ %a0, %then2540 ], [ %t10311, %merge2545 ]
  %t10313 = call i64 @rt_string_to_utf8(i64 %t10312)
  ret i64 %t10313
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->utf8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10314 = call i64 @rt_null_p(i64 2)
  %t10315 = icmp ne i64 %t10314, 1
  br i1 %t10315, label %then2546, label %else2547
then2546:
  br label %merge2548
else2547:
  %t10316 = call i64 @rt_car(i64 2)
  %t10317 = call i64 @rt_cdr(i64 2)
  %t10318 = call i64 @rt_pair_p(i64 %t10317)
  %t10319 = icmp ne i64 %t10318, 1
  br i1 %t10319, label %then2549, label %else2550
then2549:
  %t10320 = load i64, ptr @"scheme.base:cadr"
  call void @rt_check_callable(i64 %t10320)
  %t10321 = and i64 %t10320, -8
  %t10322 = inttoptr i64 %t10321 to ptr
  %t10323 = load i64, ptr %t10322
  %t10324 = inttoptr i64 %t10323 to ptr
  %t10325 = call fastcc i64%t10324(i64 %t10320, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2551
else2550:
  %t10326 = call i64 @rt_string_length(i64 %a0)
  br label %merge2551
merge2551:
  %t10327 = phi i64 [ %t10325, %then2549 ], [ %t10326, %else2550 ]
  %t10328 = call i64 @rt_substring(i64 %a0, i64 %t10316, i64 %t10327)
  br label %merge2548
merge2548:
  %t10329 = phi i64 [ %a0, %then2546 ], [ %t10328, %merge2551 ]
  %t10330 = call i64 @rt_string_to_utf8(i64 %t10329)
  ret i64 %t10330
}

define fastcc i64 @"scheme.base:code:utf8->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t10334 = icmp sge i64 %argc, 1
  br i1 %t10334, label %argok2553, label %arityerr2552
arityerr2552:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.701)
  unreachable
argok2553:
  %t10335 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t10335
  %t10336 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t10336
  %t10337 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t10337
  %t10338 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t10338
  %t10339 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t10339
  %t10340 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t10340
  %t10341 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t10341
  %t10342 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t10342
  %t10343 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t10344 = call i64 @rt_null_p(i64 %t10343)
  %t10345 = icmp ne i64 %t10344, 1
  br i1 %t10345, label %then2554, label %else2555
then2554:
  br label %merge2556
else2555:
  %t10346 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t10346)
  %t10347 = and i64 %t10346, -8
  %t10348 = inttoptr i64 %t10347 to ptr
  %t10349 = load i64, ptr %t10348
  %t10350 = inttoptr i64 %t10349 to ptr
  %t10351 = call ptr @rt_alloc_words(i64 1)
  %t10352 = getelementptr i64, ptr %t10351, i64 0
  store i64 %a0, ptr %t10352
  %t10353 = call i64 @rt_list_length(i64 %t10343)
  %t10354 = add i64 1, %t10353
  %t10355 = call ptr @rt_apply_argv(i64 1, ptr %t10351, i64 %t10343, i64 8)
  %t10367 = getelementptr i64, ptr %t10355, i64 0
  %t10359 = load i64, ptr %t10367
  %t10368 = getelementptr i64, ptr %t10355, i64 1
  %t10360 = load i64, ptr %t10368
  %t10369 = getelementptr i64, ptr %t10355, i64 2
  %t10361 = load i64, ptr %t10369
  %t10370 = getelementptr i64, ptr %t10355, i64 3
  %t10362 = load i64, ptr %t10370
  %t10371 = getelementptr i64, ptr %t10355, i64 4
  %t10363 = load i64, ptr %t10371
  %t10372 = getelementptr i64, ptr %t10355, i64 5
  %t10364 = load i64, ptr %t10372
  %t10373 = getelementptr i64, ptr %t10355, i64 6
  %t10365 = load i64, ptr %t10373
  %t10374 = getelementptr i64, ptr %t10355, i64 7
  %t10366 = load i64, ptr %t10374
  %t10356 = icmp sgt i64 %t10354, 8
  %t10357 = getelementptr i64, ptr %t10355, i64 8
  %t10358 = select i1 %t10356, ptr %t10357, ptr null
  %t10375 = call fastcc i64%t10350(i64 %t10346, i64 %t10354, i64 %t10359, i64 %t10360, i64 %t10361, i64 %t10362, i64 %t10363, i64 %t10364, i64 %t10365, i64 %t10366, ptr %t10358)
  br label %merge2556
merge2556:
  %t10376 = phi i64 [ %a0, %then2554 ], [ %t10375, %else2555 ]
  %t10377 = call i64 @rt_utf8_to_string(i64 %t10376)
  ret i64 %t10377
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cutf8->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10378 = call i64 @rt_null_p(i64 2)
  %t10379 = icmp ne i64 %t10378, 1
  br i1 %t10379, label %then2557, label %else2558
then2557:
  br label %merge2559
else2558:
  %t10380 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t10380)
  %t10381 = and i64 %t10380, -8
  %t10382 = inttoptr i64 %t10381 to ptr
  %t10383 = load i64, ptr %t10382
  %t10384 = inttoptr i64 %t10383 to ptr
  %t10385 = call ptr @rt_alloc_words(i64 1)
  %t10386 = getelementptr i64, ptr %t10385, i64 0
  store i64 %a0, ptr %t10386
  %t10387 = call i64 @rt_list_length(i64 2)
  %t10388 = add i64 1, %t10387
  %t10389 = call ptr @rt_apply_argv(i64 1, ptr %t10385, i64 2, i64 8)
  %t10401 = getelementptr i64, ptr %t10389, i64 0
  %t10393 = load i64, ptr %t10401
  %t10402 = getelementptr i64, ptr %t10389, i64 1
  %t10394 = load i64, ptr %t10402
  %t10403 = getelementptr i64, ptr %t10389, i64 2
  %t10395 = load i64, ptr %t10403
  %t10404 = getelementptr i64, ptr %t10389, i64 3
  %t10396 = load i64, ptr %t10404
  %t10405 = getelementptr i64, ptr %t10389, i64 4
  %t10397 = load i64, ptr %t10405
  %t10406 = getelementptr i64, ptr %t10389, i64 5
  %t10398 = load i64, ptr %t10406
  %t10407 = getelementptr i64, ptr %t10389, i64 6
  %t10399 = load i64, ptr %t10407
  %t10408 = getelementptr i64, ptr %t10389, i64 7
  %t10400 = load i64, ptr %t10408
  %t10390 = icmp sgt i64 %t10388, 8
  %t10391 = getelementptr i64, ptr %t10389, i64 8
  %t10392 = select i1 %t10390, ptr %t10391, ptr null
  %t10409 = call fastcc i64%t10384(i64 %t10380, i64 %t10388, i64 %t10393, i64 %t10394, i64 %t10395, i64 %t10396, i64 %t10397, i64 %t10398, i64 %t10399, i64 %t10400, ptr %t10392)
  br label %merge2559
merge2559:
  %t10410 = phi i64 [ %a0, %then2557 ], [ %t10409, %else2558 ]
  %t10411 = call i64 @rt_utf8_to_string(i64 %t10410)
  ret i64 %t10411
}

define fastcc i64 @"scheme.base:code:current-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t10418 = icmp sge i64 %argc, 0
  br i1 %t10418, label %argok2561, label %arityerr2560
arityerr2560:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.703)
  unreachable
argok2561:
  %t10419 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t10419
  %t10420 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t10420
  %t10421 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t10421
  %t10422 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t10422
  %t10423 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t10423
  %t10424 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t10424
  %t10425 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t10425
  %t10426 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t10426
  %t10427 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t10428 = call i64 @rt_null_p(i64 %t10427)
  %t10429 = icmp ne i64 %t10428, 1
  br i1 %t10429, label %then2562, label %else2563
then2562:
  %t10430 = load i64, ptr @"scheme.base:%stdout-port"
  %t10431 = call i64 @rt_not(i64 %t10430)
  %t10432 = icmp ne i64 %t10431, 1
  br i1 %t10432, label %then2564, label %else2565
then2564:
  %t10433 = load i64, ptr @"emit.internal:%make-port"
  %t10434 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t10433, i64 6, i64 0, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t10435 = call i64 @rt_root(i64 %t10434)
  store i64 %t10435, ptr @"scheme.base:%stdout-port"
  %t10436 = call i64 @rt_set_current_output(i64 0)
  br label %merge2566
else2565:
  br label %merge2566
merge2566:
  %t10437 = phi i64 [ %t10436, %then2564 ], [ 17, %else2565 ]
  %t10438 = load i64, ptr @"scheme.base:%stdout-port"
  ret i64 %t10438
else2563:
  %t10439 = call i64 @rt_car(i64 %t10427)
  %t10440 = call i64 @rt_root(i64 %t10439)
  store i64 %t10440, ptr @"scheme.base:%stdout-port"
  %t10441 = call i64 @rt_record_ref(i64 %t10439, i64 0)
  %t10442 = call i64 @rt_set_current_output(i64 %t10441)
  %t10443 = icmp ne i64 1, 1
  br i1 %t10443, label %then2567, label %else2568
then2567:
  ret i64 1
else2568:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10444 = call i64 @rt_null_p(i64 2)
  %t10445 = icmp ne i64 %t10444, 1
  br i1 %t10445, label %then2569, label %else2570
then2569:
  %t10446 = load i64, ptr @"scheme.base:%stdout-port"
  %t10447 = call i64 @rt_not(i64 %t10446)
  %t10448 = icmp ne i64 %t10447, 1
  br i1 %t10448, label %then2571, label %else2572
then2571:
  %t10449 = load i64, ptr @"emit.internal:%make-port"
  %t10450 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t10449, i64 6, i64 0, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t10451 = call i64 @rt_root(i64 %t10450)
  store i64 %t10451, ptr @"scheme.base:%stdout-port"
  %t10452 = call i64 @rt_set_current_output(i64 0)
  br label %merge2573
else2572:
  br label %merge2573
merge2573:
  %t10453 = phi i64 [ %t10452, %then2571 ], [ 17, %else2572 ]
  %t10454 = load i64, ptr @"scheme.base:%stdout-port"
  ret i64 %t10454
else2570:
  %t10455 = call i64 @rt_car(i64 2)
  %t10456 = call i64 @rt_root(i64 %t10455)
  store i64 %t10456, ptr @"scheme.base:%stdout-port"
  %t10457 = call i64 @rt_record_ref(i64 %t10455, i64 0)
  %t10458 = call i64 @rt_set_current_output(i64 %t10457)
  %t10459 = icmp ne i64 1, 1
  br i1 %t10459, label %then2574, label %else2575
then2574:
  ret i64 1
else2575:
  ret i64 17
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$ccurrent-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10460 = icmp ne i64 1, 1
  br i1 %t10460, label %then2576, label %else2577
then2576:
  %t10461 = load i64, ptr @"scheme.base:%stdout-port"
  %t10462 = call i64 @rt_not(i64 %t10461)
  %t10463 = icmp ne i64 %t10462, 1
  br i1 %t10463, label %then2578, label %else2579
then2578:
  %t10464 = load i64, ptr @"emit.internal:%make-port"
  %t10465 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t10464, i64 6, i64 0, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t10466 = call i64 @rt_root(i64 %t10465)
  store i64 %t10466, ptr @"scheme.base:%stdout-port"
  %t10467 = call i64 @rt_set_current_output(i64 0)
  br label %merge2580
else2579:
  br label %merge2580
merge2580:
  %t10468 = phi i64 [ %t10467, %then2578 ], [ 17, %else2579 ]
  %t10469 = load i64, ptr @"scheme.base:%stdout-port"
  ret i64 %t10469
else2577:
  %t10470 = call i64 @rt_root(i64 %a0)
  store i64 %t10470, ptr @"scheme.base:%stdout-port"
  %t10471 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t10472 = call i64 @rt_set_current_output(i64 %t10471)
  %t10473 = icmp ne i64 1, 1
  br i1 %t10473, label %then2581, label %else2582
then2581:
  ret i64 1
else2582:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:current-error-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t10477 = icmp sge i64 %argc, 0
  br i1 %t10477, label %argok2584, label %arityerr2583
arityerr2583:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.705)
  unreachable
argok2584:
  %t10478 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t10478
  %t10479 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t10479
  %t10480 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t10480
  %t10481 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t10481
  %t10482 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t10482
  %t10483 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t10483
  %t10484 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t10484
  %t10485 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t10485
  %t10486 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t10487 = call i64 @rt_null_p(i64 %t10486)
  %t10488 = icmp ne i64 %t10487, 1
  br i1 %t10488, label %then2585, label %else2586
then2585:
  %t10489 = load i64, ptr @"scheme.base:%stderr-port"
  %t10490 = call i64 @rt_not(i64 %t10489)
  %t10491 = icmp ne i64 %t10490, 1
  br i1 %t10491, label %then2587, label %else2588
then2587:
  %t10492 = load i64, ptr @"emit.internal:%make-port"
  %t10493 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t10492, i64 6, i64 8, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t10494 = call i64 @rt_root(i64 %t10493)
  store i64 %t10494, ptr @"scheme.base:%stderr-port"
  br label %merge2589
else2588:
  br label %merge2589
merge2589:
  %t10495 = phi i64 [ 17, %then2587 ], [ 17, %else2588 ]
  %t10496 = load i64, ptr @"scheme.base:%stderr-port"
  ret i64 %t10496
else2586:
  %t10497 = call i64 @rt_car(i64 %t10486)
  %t10498 = call i64 @rt_root(i64 %t10497)
  store i64 %t10498, ptr @"scheme.base:%stderr-port"
  %t10499 = icmp ne i64 1, 1
  br i1 %t10499, label %then2590, label %else2591
then2590:
  ret i64 1
else2591:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-error-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10500 = call i64 @rt_null_p(i64 2)
  %t10501 = icmp ne i64 %t10500, 1
  br i1 %t10501, label %then2592, label %else2593
then2592:
  %t10502 = load i64, ptr @"scheme.base:%stderr-port"
  %t10503 = call i64 @rt_not(i64 %t10502)
  %t10504 = icmp ne i64 %t10503, 1
  br i1 %t10504, label %then2594, label %else2595
then2594:
  %t10505 = load i64, ptr @"emit.internal:%make-port"
  %t10506 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t10505, i64 6, i64 8, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t10507 = call i64 @rt_root(i64 %t10506)
  store i64 %t10507, ptr @"scheme.base:%stderr-port"
  br label %merge2596
else2595:
  br label %merge2596
merge2596:
  %t10508 = phi i64 [ 17, %then2594 ], [ 17, %else2595 ]
  %t10509 = load i64, ptr @"scheme.base:%stderr-port"
  ret i64 %t10509
else2593:
  %t10510 = call i64 @rt_car(i64 2)
  %t10511 = call i64 @rt_root(i64 %t10510)
  store i64 %t10511, ptr @"scheme.base:%stderr-port"
  %t10512 = icmp ne i64 1, 1
  br i1 %t10512, label %then2597, label %else2598
then2597:
  ret i64 1
else2598:
  ret i64 17
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$ccurrent-error-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10513 = icmp ne i64 1, 1
  br i1 %t10513, label %then2599, label %else2600
then2599:
  %t10514 = load i64, ptr @"scheme.base:%stderr-port"
  %t10515 = call i64 @rt_not(i64 %t10514)
  %t10516 = icmp ne i64 %t10515, 1
  br i1 %t10516, label %then2601, label %else2602
then2601:
  %t10517 = load i64, ptr @"emit.internal:%make-port"
  %t10518 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t10517, i64 6, i64 8, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t10519 = call i64 @rt_root(i64 %t10518)
  store i64 %t10519, ptr @"scheme.base:%stderr-port"
  br label %merge2603
else2602:
  br label %merge2603
merge2603:
  %t10520 = phi i64 [ 17, %then2601 ], [ 17, %else2602 ]
  %t10521 = load i64, ptr @"scheme.base:%stderr-port"
  ret i64 %t10521
else2600:
  %t10522 = call i64 @rt_root(i64 %a0)
  store i64 %t10522, ptr @"scheme.base:%stderr-port"
  %t10523 = icmp ne i64 1, 1
  br i1 %t10523, label %then2604, label %else2605
then2604:
  ret i64 1
else2605:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:current-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t10527 = icmp sge i64 %argc, 0
  br i1 %t10527, label %argok2607, label %arityerr2606
arityerr2606:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.707)
  unreachable
argok2607:
  %t10528 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t10528
  %t10529 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t10529
  %t10530 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t10530
  %t10531 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t10531
  %t10532 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t10532
  %t10533 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t10533
  %t10534 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t10534
  %t10535 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t10535
  %t10536 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t10537 = call i64 @rt_null_p(i64 %t10536)
  %t10538 = icmp ne i64 %t10537, 1
  br i1 %t10538, label %then2608, label %else2609
then2608:
  %t10539 = load i64, ptr @"scheme.base:%stdin-port"
  %t10540 = call i64 @rt_not(i64 %t10539)
  %t10541 = icmp ne i64 %t10540, 1
  br i1 %t10541, label %then2610, label %else2611
then2610:
  %t10542 = load i64, ptr @"emit.internal:%make-port"
  %t10543 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t10542, i64 6, i64 1, i64 257, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t10544 = call i64 @rt_root(i64 %t10543)
  store i64 %t10544, ptr @"scheme.base:%stdin-port"
  br label %merge2612
else2611:
  br label %merge2612
merge2612:
  %t10545 = phi i64 [ 17, %then2610 ], [ 17, %else2611 ]
  %t10546 = load i64, ptr @"scheme.base:%stdin-port"
  ret i64 %t10546
else2609:
  %t10547 = call i64 @rt_car(i64 %t10536)
  %t10548 = call i64 @rt_root(i64 %t10547)
  store i64 %t10548, ptr @"scheme.base:%stdin-port"
  %t10549 = icmp ne i64 1, 1
  br i1 %t10549, label %then2613, label %else2614
then2613:
  ret i64 1
else2614:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10550 = call i64 @rt_null_p(i64 2)
  %t10551 = icmp ne i64 %t10550, 1
  br i1 %t10551, label %then2615, label %else2616
then2615:
  %t10552 = load i64, ptr @"scheme.base:%stdin-port"
  %t10553 = call i64 @rt_not(i64 %t10552)
  %t10554 = icmp ne i64 %t10553, 1
  br i1 %t10554, label %then2617, label %else2618
then2617:
  %t10555 = load i64, ptr @"emit.internal:%make-port"
  %t10556 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t10555, i64 6, i64 1, i64 257, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t10557 = call i64 @rt_root(i64 %t10556)
  store i64 %t10557, ptr @"scheme.base:%stdin-port"
  br label %merge2619
else2618:
  br label %merge2619
merge2619:
  %t10558 = phi i64 [ 17, %then2617 ], [ 17, %else2618 ]
  %t10559 = load i64, ptr @"scheme.base:%stdin-port"
  ret i64 %t10559
else2616:
  %t10560 = call i64 @rt_car(i64 2)
  %t10561 = call i64 @rt_root(i64 %t10560)
  store i64 %t10561, ptr @"scheme.base:%stdin-port"
  %t10562 = icmp ne i64 1, 1
  br i1 %t10562, label %then2620, label %else2621
then2620:
  ret i64 1
else2621:
  ret i64 17
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$ccurrent-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10563 = icmp ne i64 1, 1
  br i1 %t10563, label %then2622, label %else2623
then2622:
  %t10564 = load i64, ptr @"scheme.base:%stdin-port"
  %t10565 = call i64 @rt_not(i64 %t10564)
  %t10566 = icmp ne i64 %t10565, 1
  br i1 %t10566, label %then2624, label %else2625
then2624:
  %t10567 = load i64, ptr @"emit.internal:%make-port"
  %t10568 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t10567, i64 6, i64 1, i64 257, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t10569 = call i64 @rt_root(i64 %t10568)
  store i64 %t10569, ptr @"scheme.base:%stdin-port"
  br label %merge2626
else2625:
  br label %merge2626
merge2626:
  %t10570 = phi i64 [ 17, %then2624 ], [ 17, %else2625 ]
  %t10571 = load i64, ptr @"scheme.base:%stdin-port"
  ret i64 %t10571
else2623:
  %t10572 = call i64 @rt_root(i64 %a0)
  store i64 %t10572, ptr @"scheme.base:%stdin-port"
  %t10573 = icmp ne i64 1, 1
  br i1 %t10573, label %then2627, label %else2628
then2627:
  ret i64 1
else2628:
  ret i64 17
}

define fastcc i64 @"scheme.base:code_1449"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10577 = icmp eq i64 %argc, 0
  br i1 %t10577, label %argok2630, label %arityerr2629
arityerr2629:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok2630:
  %t10578 = icmp ne i64 1, 1
  br i1 %t10578, label %then2631, label %else2632
then2631:
  ret i64 1
else2632:
  ret i64 17
}

define fastcc i64 @"scheme.base:code_1451"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10579 = icmp eq i64 %argc, 0
  br i1 %t10579, label %argok2634, label %arityerr2633
arityerr2633:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok2634:
  %t10580 = and i64 %self, -8
  %t10581 = inttoptr i64 %t10580 to ptr
  %t10582 = getelementptr i64, ptr %t10581, i64 2
  %t10583 = load i64, ptr %t10582
  %t10584 = and i64 %self, -8
  %t10585 = inttoptr i64 %t10584 to ptr
  %t10586 = getelementptr i64, ptr %t10585, i64 1
  %t10587 = load i64, ptr %t10586
  call void @rt_check_callable(i64 %t10587)
  %t10588 = and i64 %t10587, -8
  %t10589 = inttoptr i64 %t10588 to ptr
  %t10590 = load i64, ptr %t10589
  %t10591 = inttoptr i64 %t10590 to ptr
  %t10592 = musttail call fastcc i64 %t10591(i64 %t10587, i64 1, i64 %t10583, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t10592
}

define fastcc i64 @"scheme.base:code_1453"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10593 = icmp eq i64 %argc, 0
  br i1 %t10593, label %argok2636, label %arityerr2635
arityerr2635:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok2636:
  %t10594 = and i64 %self, -8
  %t10595 = inttoptr i64 %t10594 to ptr
  %t10596 = getelementptr i64, ptr %t10595, i64 1
  %t10597 = load i64, ptr %t10596
  %t10598 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t10598)
  %t10599 = and i64 %t10598, -8
  %t10600 = inttoptr i64 %t10599 to ptr
  %t10601 = load i64, ptr %t10600
  %t10602 = inttoptr i64 %t10601 to ptr
  %t10603 = musttail call fastcc i64 %t10602(i64 %t10598, i64 1, i64 %t10597, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t10603
}

define fastcc i64 @"scheme.base:code:call-with-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10604 = icmp eq i64 %argc, 2
  br i1 %t10604, label %argok2638, label %arityerr2637
arityerr2637:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.709)
  unreachable
argok2638:
  %t10605 = ptrtoint ptr @"clo.scheme.base:code_1449" to i64
  %t10606 = or i64 %t10605, 4
  %t10607 = call ptr @rt_alloc_words(i64 3)
  %t10608 = ptrtoint ptr %t10607 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1451" to i64), ptr %t10607
  %t10609 = getelementptr i64, ptr %t10607, i64 1
  store i64 %a1, ptr %t10609
  %t10610 = getelementptr i64, ptr %t10607, i64 2
  store i64 %a0, ptr %t10610
  %t10611 = or i64 %t10608, 4
  %t10612 = call ptr @rt_alloc_words(i64 2)
  %t10613 = ptrtoint ptr %t10612 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1453" to i64), ptr %t10612
  %t10614 = getelementptr i64, ptr %t10612, i64 1
  store i64 %a0, ptr %t10614
  %t10615 = or i64 %t10613, 4
  %t10616 = load i64, ptr @"emit.internal:dynamic-wind"
  %t10617 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t10616, i64 3, i64 %t10606, i64 %t10611, i64 %t10615, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t10617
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
  %t2415 = ptrtoint ptr @"clo.scheme.base:code_642" to i64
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
  %t3288 = ptrtoint ptr @"clo.scheme.base:code:mut-check" to i64
  %t3289 = or i64 %t3288, 4
  %t3290 = call i64 @rt_root(i64 %t3289)
  store i64 %t3290, ptr @"scheme.base:mut-check"
  ret i64 17
}

define i64 @"scheme.base:__init_106"() {
entry:
  %t3306 = ptrtoint ptr @"clo.scheme.base:code:assv" to i64
  %t3307 = or i64 %t3306, 4
  %t3308 = call i64 @rt_root(i64 %t3307)
  store i64 %t3308, ptr @"scheme.base:assv"
  ret i64 17
}

define i64 @"scheme.base:__init_107"() {
entry:
  %t3335 = ptrtoint ptr @"clo.scheme.base:code:list-copy" to i64
  %t3336 = or i64 %t3335, 4
  %t3337 = call i64 @rt_root(i64 %t3336)
  store i64 %t3337, ptr @"scheme.base:list-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_108"() {
entry:
  %t3362 = ptrtoint ptr @"clo.scheme.base:code:boolean=?" to i64
  %t3363 = or i64 %t3362, 4
  %t3364 = call i64 @rt_root(i64 %t3363)
  store i64 %t3364, ptr @"scheme.base:boolean=?"
  ret i64 17
}

define i64 @"scheme.base:__init_109"() {
entry:
  %t3389 = ptrtoint ptr @"clo.scheme.base:code:symbol=?" to i64
  %t3390 = or i64 %t3389, 4
  %t3391 = call i64 @rt_root(i64 %t3390)
  store i64 %t3391, ptr @"scheme.base:symbol=?"
  ret i64 17
}

define i64 @"scheme.base:__init_110"() {
entry:
  %t3406 = ptrtoint ptr @"clo.scheme.base:code:eqv-chain?" to i64
  %t3407 = or i64 %t3406, 4
  %t3408 = call i64 @rt_root(i64 %t3407)
  store i64 %t3408, ptr @"scheme.base:eqv-chain?"
  ret i64 17
}

define i64 @"scheme.base:__init_111"() {
entry:
  %t3508 = ptrtoint ptr @"clo.scheme.base:code:str-cmp" to i64
  %t3509 = or i64 %t3508, 4
  %t3510 = call i64 @rt_root(i64 %t3509)
  store i64 %t3510, ptr @"scheme.base:str-cmp"
  ret i64 17
}

define i64 @"scheme.base:__init_112"() {
entry:
  %t3529 = ptrtoint ptr @"clo.scheme.base:code:str-chain?" to i64
  %t3530 = or i64 %t3529, 4
  %t3531 = call i64 @rt_root(i64 %t3530)
  store i64 %t3531, ptr @"scheme.base:str-chain?"
  ret i64 17
}

define i64 @"scheme.base:__init_113"() {
entry:
  %t3543 = ptrtoint ptr @"clo.scheme.base:code:str-chain-list?" to i64
  %t3544 = or i64 %t3543, 4
  %t3545 = call i64 @rt_root(i64 %t3544)
  store i64 %t3545, ptr @"scheme.base:str-chain-list?"
  ret i64 17
}

define i64 @"scheme.base:__init_114"() {
entry:
  %t3586 = ptrtoint ptr @"clo.scheme.base:code:string<?" to i64
  %t3587 = or i64 %t3586, 4
  %t3588 = call i64 @rt_root(i64 %t3587)
  store i64 %t3588, ptr @"scheme.base:string<?"
  ret i64 17
}

define i64 @"scheme.base:__init_115"() {
entry:
  %t3629 = ptrtoint ptr @"clo.scheme.base:code:string>?" to i64
  %t3630 = or i64 %t3629, 4
  %t3631 = call i64 @rt_root(i64 %t3630)
  store i64 %t3631, ptr @"scheme.base:string>?"
  ret i64 17
}

define i64 @"scheme.base:__init_116"() {
entry:
  %t3673 = ptrtoint ptr @"clo.scheme.base:code:string<=?" to i64
  %t3674 = or i64 %t3673, 4
  %t3675 = call i64 @rt_root(i64 %t3674)
  store i64 %t3675, ptr @"scheme.base:string<=?"
  ret i64 17
}

define i64 @"scheme.base:__init_117"() {
entry:
  %t3717 = ptrtoint ptr @"clo.scheme.base:code:string>=?" to i64
  %t3718 = or i64 %t3717, 4
  %t3719 = call i64 @rt_root(i64 %t3718)
  store i64 %t3719, ptr @"scheme.base:string>=?"
  ret i64 17
}

define i64 @"scheme.base:__init_118"() {
entry:
  %t3834 = ptrtoint ptr @"clo.scheme.base:code:vector->list" to i64
  %t3835 = or i64 %t3834, 4
  %t3836 = call i64 @rt_root(i64 %t3835)
  store i64 %t3836, ptr @"scheme.base:vector->list"
  ret i64 17
}

define i64 @"scheme.base:__init_119"() {
entry:
  %t3977 = ptrtoint ptr @"clo.scheme.base:code:vector-copy" to i64
  %t3978 = or i64 %t3977, 4
  %t3979 = call i64 @rt_root(i64 %t3978)
  store i64 %t3979, ptr @"scheme.base:vector-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_120"() {
entry:
  %t4114 = ptrtoint ptr @"clo.scheme.base:code:vector-append" to i64
  %t4115 = or i64 %t4114, 4
  %t4116 = call i64 @rt_root(i64 %t4115)
  store i64 %t4116, ptr @"scheme.base:vector-append"
  ret i64 17
}

define i64 @"scheme.base:__init_121"() {
entry:
  %t4137 = ptrtoint ptr @"clo.scheme.base:code:vec-total" to i64
  %t4138 = or i64 %t4137, 4
  %t4139 = call i64 @rt_root(i64 %t4138)
  store i64 %t4139, ptr @"scheme.base:vec-total"
  ret i64 17
}

define i64 @"scheme.base:__init_122"() {
entry:
  %t4261 = ptrtoint ptr @"clo.scheme.base:code:vector-fill!" to i64
  %t4262 = or i64 %t4261, 4
  %t4263 = call i64 @rt_root(i64 %t4262)
  store i64 %t4263, ptr @"scheme.base:vector-fill!"
  ret i64 17
}

define i64 @"scheme.base:__init_123"() {
entry:
  %t4600 = ptrtoint ptr @"clo.scheme.base:code:vector-copy!" to i64
  %t4601 = or i64 %t4600, 4
  %t4602 = call i64 @rt_root(i64 %t4601)
  store i64 %t4602, ptr @"scheme.base:vector-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_124"() {
entry:
  %t4790 = ptrtoint ptr @"clo.scheme.base:code:vector-map" to i64
  %t4791 = or i64 %t4790, 4
  %t4792 = call i64 @rt_root(i64 %t4791)
  store i64 %t4792, ptr @"scheme.base:vector-map"
  ret i64 17
}

define i64 @"scheme.base:__init_125"() {
entry:
  %t4958 = ptrtoint ptr @"clo.scheme.base:code:vector-for-each" to i64
  %t4959 = or i64 %t4958, 4
  %t4960 = call i64 @rt_root(i64 %t4959)
  store i64 %t4960, ptr @"scheme.base:vector-for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_126"() {
entry:
  %t4984 = ptrtoint ptr @"clo.scheme.base:code:vec-min-len" to i64
  %t4985 = or i64 %t4984, 4
  %t4986 = call i64 @rt_root(i64 %t4985)
  store i64 %t4986, ptr @"scheme.base:vec-min-len"
  ret i64 17
}

define i64 @"scheme.base:__init_127"() {
entry:
  %t5000 = ptrtoint ptr @"clo.scheme.base:code:vec-nth" to i64
  %t5001 = or i64 %t5000, 4
  %t5002 = call i64 @rt_root(i64 %t5001)
  store i64 %t5002, ptr @"scheme.base:vec-nth"
  ret i64 17
}

define i64 @"scheme.base:__init_128"() {
entry:
  %t5143 = ptrtoint ptr @"clo.scheme.base:code:string->vector" to i64
  %t5144 = or i64 %t5143, 4
  %t5145 = call i64 @rt_root(i64 %t5144)
  store i64 %t5145, ptr @"scheme.base:string->vector"
  ret i64 17
}

define i64 @"scheme.base:__init_129"() {
entry:
  %t5216 = ptrtoint ptr @"clo.scheme.base:code:vector->string" to i64
  %t5217 = or i64 %t5216, 4
  %t5218 = call i64 @rt_root(i64 %t5217)
  store i64 %t5218, ptr @"scheme.base:vector->string"
  ret i64 17
}

define i64 @"scheme.base:__init_130"() {
entry:
  %t5373 = ptrtoint ptr @"clo.scheme.base:code:string-map" to i64
  %t5374 = or i64 %t5373, 4
  %t5375 = call i64 @rt_root(i64 %t5374)
  store i64 %t5375, ptr @"scheme.base:string-map"
  ret i64 17
}

define i64 @"scheme.base:__init_131"() {
entry:
  %t5418 = ptrtoint ptr @"clo.scheme.base:code:str-map-call" to i64
  %t5419 = or i64 %t5418, 4
  %t5420 = call i64 @rt_root(i64 %t5419)
  store i64 %t5420, ptr @"scheme.base:str-map-call"
  ret i64 17
}

define i64 @"scheme.base:__init_132"() {
entry:
  %t5440 = ptrtoint ptr @"clo.scheme.base:code:str-map-piece" to i64
  %t5441 = or i64 %t5440, 4
  %t5442 = call i64 @rt_root(i64 %t5441)
  store i64 %t5442, ptr @"scheme.base:str-map-piece"
  ret i64 17
}

define i64 @"scheme.base:__init_133"() {
entry:
  %t5485 = ptrtoint ptr @"clo.scheme.base:code:str-map-rest" to i64
  %t5486 = or i64 %t5485, 4
  %t5487 = call i64 @rt_root(i64 %t5486)
  store i64 %t5487, ptr @"scheme.base:str-map-rest"
  ret i64 17
}

define i64 @"scheme.base:__init_134"() {
entry:
  %t5597 = ptrtoint ptr @"clo.scheme.base:code:str-concat-reverse" to i64
  %t5598 = or i64 %t5597, 4
  %t5599 = call i64 @rt_root(i64 %t5598)
  store i64 %t5599, ptr @"scheme.base:str-concat-reverse"
  ret i64 17
}

define i64 @"scheme.base:__init_135"() {
entry:
  %t5620 = ptrtoint ptr @"clo.scheme.base:code:str-total-length" to i64
  %t5621 = or i64 %t5620, 4
  %t5622 = call i64 @rt_root(i64 %t5621)
  store i64 %t5622, ptr @"scheme.base:str-total-length"
  ret i64 17
}

define i64 @"scheme.base:__init_136"() {
entry:
  %t5788 = ptrtoint ptr @"clo.scheme.base:code:string-for-each" to i64
  %t5789 = or i64 %t5788, 4
  %t5790 = call i64 @rt_root(i64 %t5789)
  store i64 %t5790, ptr @"scheme.base:string-for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_137"() {
entry:
  %t5814 = ptrtoint ptr @"clo.scheme.base:code:str-min-len" to i64
  %t5815 = or i64 %t5814, 4
  %t5816 = call i64 @rt_root(i64 %t5815)
  store i64 %t5816, ptr @"scheme.base:str-min-len"
  ret i64 17
}

define i64 @"scheme.base:__init_138"() {
entry:
  %t5830 = ptrtoint ptr @"clo.scheme.base:code:str-nth" to i64
  %t5831 = or i64 %t5830, 4
  %t5832 = call i64 @rt_root(i64 %t5831)
  store i64 %t5832, ptr @"scheme.base:str-nth"
  ret i64 17
}

define i64 @"scheme.base:__init_139"() {
entry:
  %t5954 = ptrtoint ptr @"clo.scheme.base:code:string-fill!" to i64
  %t5955 = or i64 %t5954, 4
  %t5956 = call i64 @rt_root(i64 %t5955)
  store i64 %t5956, ptr @"scheme.base:string-fill!"
  ret i64 17
}

define i64 @"scheme.base:__init_140"() {
entry:
  %t6293 = ptrtoint ptr @"clo.scheme.base:code:string-copy!" to i64
  %t6294 = or i64 %t6293, 4
  %t6295 = call i64 @rt_root(i64 %t6294)
  store i64 %t6295, ptr @"scheme.base:string-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_141"() {
entry:
  %t6436 = ptrtoint ptr @"clo.scheme.base:code:bytevector-copy" to i64
  %t6437 = or i64 %t6436, 4
  %t6438 = call i64 @rt_root(i64 %t6437)
  store i64 %t6438, ptr @"scheme.base:bytevector-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_142"() {
entry:
  %t6775 = ptrtoint ptr @"clo.scheme.base:code:bytevector-copy!" to i64
  %t6776 = or i64 %t6775, 4
  %t6777 = call i64 @rt_root(i64 %t6776)
  store i64 %t6777, ptr @"scheme.base:bytevector-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_143"() {
entry:
  %t6912 = ptrtoint ptr @"clo.scheme.base:code:bytevector-append" to i64
  %t6913 = or i64 %t6912, 4
  %t6914 = call i64 @rt_root(i64 %t6913)
  store i64 %t6914, ptr @"scheme.base:bytevector-append"
  ret i64 17
}

define i64 @"scheme.base:__init_144"() {
entry:
  %t6935 = ptrtoint ptr @"clo.scheme.base:code:bv-total" to i64
  %t6936 = or i64 %t6935, 4
  %t6937 = call i64 @rt_root(i64 %t6936)
  store i64 %t6937, ptr @"scheme.base:bv-total"
  ret i64 17
}

define i64 @"scheme.base:__init_145"() {
entry:
  %t6938 = call i64 @rt_root(i64 8000000)
  store i64 %t6938, ptr @"scheme.base:rat-max-denom"
  ret i64 17
}

define i64 @"scheme.base:__init_146"() {
entry:
  %t6987 = ptrtoint ptr @"clo.scheme.base:code:rationalize" to i64
  %t6988 = or i64 %t6987, 4
  %t6989 = call i64 @rt_root(i64 %t6988)
  store i64 %t6989, ptr @"scheme.base:rationalize"
  ret i64 17
}

define i64 @"scheme.base:__init_147"() {
entry:
  %t7108 = ptrtoint ptr @"clo.scheme.base:code:rat-exact" to i64
  %t7109 = or i64 %t7108, 4
  %t7110 = call i64 @rt_root(i64 %t7109)
  store i64 %t7110, ptr @"scheme.base:rat-exact"
  ret i64 17
}

define i64 @"scheme.base:__init_148"() {
entry:
  %t7112 = ptrtoint ptr @"clo.scheme.base:code:rat-ceil" to i64
  %t7113 = or i64 %t7112, 4
  %t7114 = call i64 @rt_root(i64 %t7113)
  store i64 %t7114, ptr @"scheme.base:rat-ceil"
  ret i64 17
}

define i64 @"scheme.base:__init_149"() {
entry:
  %t7116 = ptrtoint ptr @"clo.scheme.base:code:rat-floor" to i64
  %t7117 = or i64 %t7116, 4
  %t7118 = call i64 @rt_root(i64 %t7117)
  store i64 %t7118, ptr @"scheme.base:rat-floor"
  ret i64 17
}

define i64 @"scheme.base:__init_150"() {
entry:
  %t7239 = ptrtoint ptr @"clo.scheme.base:code:rat-inexact" to i64
  %t7240 = or i64 %t7239, 4
  %t7241 = call i64 @rt_root(i64 %t7240)
  store i64 %t7241, ptr @"scheme.base:rat-inexact"
  ret i64 17
}

define i64 @"scheme.base:__init_151"() {
entry:
  %t7267 = ptrtoint ptr @"clo.scheme.base:code:rat-num-in" to i64
  %t7268 = or i64 %t7267, 4
  %t7269 = call i64 @rt_root(i64 %t7268)
  store i64 %t7269, ptr @"scheme.base:rat-num-in"
  ret i64 17
}

define i64 @"scheme.base:__init_152"() {
entry:
  %t7295 = ptrtoint ptr @"clo.scheme.base:code:rat-ceil-flo" to i64
  %t7296 = or i64 %t7295, 4
  %t7297 = call i64 @rt_root(i64 %t7296)
  store i64 %t7297, ptr @"scheme.base:rat-ceil-flo"
  ret i64 17
}

define i64 @"scheme.base:__init_153"() {
entry:
  %t7324 = ptrtoint ptr @"clo.scheme.base:code:values" to i64
  %t7325 = or i64 %t7324, 4
  %t7326 = call i64 @rt_root(i64 %t7325)
  store i64 %t7326, ptr @"scheme.base:values"
  ret i64 17
}

define i64 @"scheme.base:__init_154"() {
entry:
  %t7368 = ptrtoint ptr @"clo.scheme.base:code:call-with-values" to i64
  %t7369 = or i64 %t7368, 4
  %t7370 = call i64 @rt_root(i64 %t7369)
  store i64 %t7370, ptr @"scheme.base:call-with-values"
  ret i64 17
}

define i64 @"scheme.base:__init_155"() {
entry:
  %t7765 = ptrtoint ptr @"clo.scheme.base:code:rd-report" to i64
  %t7766 = or i64 %t7765, 4
  %t7767 = call i64 @rt_root(i64 %t7766)
  store i64 %t7767, ptr @"scheme.base:rd-report"
  ret i64 17
}

define i64 @"scheme.base:__init_156"() {
entry:
  %t7772 = ptrtoint ptr @"clo.scheme.base:code:port?" to i64
  %t7773 = or i64 %t7772, 4
  %t7774 = call i64 @rt_root(i64 %t7773)
  store i64 %t7774, ptr @"scheme.base:port?"
  ret i64 17
}

define i64 @"scheme.base:__init_157"() {
entry:
  %t7784 = ptrtoint ptr @"clo.scheme.base:code:input-port?" to i64
  %t7785 = or i64 %t7784, 4
  %t7786 = call i64 @rt_root(i64 %t7785)
  store i64 %t7786, ptr @"scheme.base:input-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_158"() {
entry:
  %t7797 = ptrtoint ptr @"clo.scheme.base:code:output-port?" to i64
  %t7798 = or i64 %t7797, 4
  %t7799 = call i64 @rt_root(i64 %t7798)
  store i64 %t7799, ptr @"scheme.base:output-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_159"() {
entry:
  %t7810 = ptrtoint ptr @"clo.scheme.base:code:textual-port?" to i64
  %t7811 = or i64 %t7810, 4
  %t7812 = call i64 @rt_root(i64 %t7811)
  store i64 %t7812, ptr @"scheme.base:textual-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_160"() {
entry:
  %t7822 = ptrtoint ptr @"clo.scheme.base:code:binary-port?" to i64
  %t7823 = or i64 %t7822, 4
  %t7824 = call i64 @rt_root(i64 %t7823)
  store i64 %t7824, ptr @"scheme.base:binary-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_161"() {
entry:
  %t7835 = ptrtoint ptr @"clo.scheme.base:code:input-port-open?" to i64
  %t7836 = or i64 %t7835, 4
  %t7837 = call i64 @rt_root(i64 %t7836)
  store i64 %t7837, ptr @"scheme.base:input-port-open?"
  ret i64 17
}

define i64 @"scheme.base:__init_162"() {
entry:
  %t7848 = ptrtoint ptr @"clo.scheme.base:code:output-port-open?" to i64
  %t7849 = or i64 %t7848, 4
  %t7850 = call i64 @rt_root(i64 %t7849)
  store i64 %t7850, ptr @"scheme.base:output-port-open?"
  ret i64 17
}

define i64 @"scheme.base:__init_163"() {
entry:
  %t7888 = ptrtoint ptr @"clo.scheme.base:code:%check-input-port" to i64
  %t7889 = or i64 %t7888, 4
  %t7890 = call i64 @rt_root(i64 %t7889)
  store i64 %t7890, ptr @"scheme.base:%check-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_164"() {
entry:
  %t7909 = ptrtoint ptr @"clo.scheme.base:code:%input-port-arg1" to i64
  %t7910 = or i64 %t7909, 4
  %t7911 = call i64 @rt_root(i64 %t7910)
  store i64 %t7911, ptr @"scheme.base:%input-port-arg1"
  ret i64 17
}

define i64 @"scheme.base:__init_165"() {
entry:
  %t7939 = ptrtoint ptr @"clo.scheme.base:code:%check-output-port" to i64
  %t7940 = or i64 %t7939, 4
  %t7941 = call i64 @rt_root(i64 %t7940)
  store i64 %t7941, ptr @"scheme.base:%check-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_166"() {
entry:
  %t7945 = ptrtoint ptr @"clo.scheme.base:code:open-input-string" to i64
  %t7946 = or i64 %t7945, 4
  %t7947 = call i64 @rt_root(i64 %t7946)
  store i64 %t7947, ptr @"scheme.base:open-input-string"
  ret i64 17
}

define i64 @"scheme.base:__init_167"() {
entry:
  %t7968 = ptrtoint ptr @"clo.scheme.base:code:%port-at-eof?" to i64
  %t7969 = or i64 %t7968, 4
  %t7970 = call i64 @rt_root(i64 %t7969)
  store i64 %t7970, ptr @"scheme.base:%port-at-eof?"
  ret i64 17
}

define i64 @"scheme.base:__init_168"() {
entry:
  %t8134 = ptrtoint ptr @"clo.scheme.base:code:read-char" to i64
  %t8135 = or i64 %t8134, 4
  %t8136 = call i64 @rt_root(i64 %t8135)
  store i64 %t8136, ptr @"scheme.base:read-char"
  ret i64 17
}

define i64 @"scheme.base:__init_169"() {
entry:
  %t8273 = ptrtoint ptr @"clo.scheme.base:code:peek-char" to i64
  %t8274 = or i64 %t8273, 4
  %t8275 = call i64 @rt_root(i64 %t8274)
  store i64 %t8275, ptr @"scheme.base:peek-char"
  ret i64 17
}

define i64 @"scheme.base:__init_170"() {
entry:
  %t8525 = ptrtoint ptr @"clo.scheme.base:code:read-line" to i64
  %t8526 = or i64 %t8525, 4
  %t8527 = call i64 @rt_root(i64 %t8526)
  store i64 %t8527, ptr @"scheme.base:read-line"
  ret i64 17
}

define i64 @"scheme.base:__init_171"() {
entry:
  %t8745 = ptrtoint ptr @"clo.scheme.base:code:read-string" to i64
  %t8746 = or i64 %t8745, 4
  %t8747 = call i64 @rt_root(i64 %t8746)
  store i64 %t8747, ptr @"scheme.base:read-string"
  ret i64 17
}

define i64 @"scheme.base:__init_172"() {
entry:
  %t8766 = ptrtoint ptr @"clo.scheme.base:code:open-output-string" to i64
  %t8767 = or i64 %t8766, 4
  %t8768 = call i64 @rt_root(i64 %t8767)
  store i64 %t8768, ptr @"scheme.base:open-output-string"
  ret i64 17
}

define i64 @"scheme.base:__init_173"() {
entry:
  %t8807 = ptrtoint ptr @"clo.scheme.base:code:get-output-string" to i64
  %t8808 = or i64 %t8807, 4
  %t8809 = call i64 @rt_root(i64 %t8808)
  store i64 %t8809, ptr @"scheme.base:get-output-string"
  ret i64 17
}

define i64 @"scheme.base:__init_174"() {
entry:
  %t8908 = ptrtoint ptr @"clo.scheme.base:code:flush-output-port" to i64
  %t8909 = or i64 %t8908, 4
  %t8910 = call i64 @rt_root(i64 %t8909)
  store i64 %t8910, ptr @"scheme.base:flush-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_175"() {
entry:
  %t8952 = ptrtoint ptr @"clo.scheme.base:code:close-port" to i64
  %t8953 = or i64 %t8952, 4
  %t8954 = call i64 @rt_root(i64 %t8953)
  store i64 %t8954, ptr @"scheme.base:close-port"
  ret i64 17
}

define i64 @"scheme.base:__init_176"() {
entry:
  %t8981 = ptrtoint ptr @"clo.scheme.base:code:close-input-port" to i64
  %t8982 = or i64 %t8981, 4
  %t8983 = call i64 @rt_root(i64 %t8982)
  store i64 %t8983, ptr @"scheme.base:close-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_177"() {
entry:
  %t9010 = ptrtoint ptr @"clo.scheme.base:code:close-output-port" to i64
  %t9011 = or i64 %t9010, 4
  %t9012 = call i64 @rt_root(i64 %t9011)
  store i64 %t9012, ptr @"scheme.base:close-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_178"() {
entry:
  %t9113 = ptrtoint ptr @"clo.scheme.base:code:char-ready?" to i64
  %t9114 = or i64 %t9113, 4
  %t9115 = call i64 @rt_root(i64 %t9114)
  store i64 %t9115, ptr @"scheme.base:char-ready?"
  ret i64 17
}

define i64 @"scheme.base:__init_179"() {
entry:
  %t9146 = ptrtoint ptr @"clo.scheme.base:code:u8-ready?" to i64
  %t9147 = or i64 %t9146, 4
  %t9148 = call i64 @rt_root(i64 %t9147)
  store i64 %t9148, ptr @"scheme.base:u8-ready?"
  ret i64 17
}

define i64 @"scheme.base:__init_180"() {
entry:
  %t9198 = ptrtoint ptr @"clo.scheme.base:code:%check-binary-port" to i64
  %t9199 = or i64 %t9198, 4
  %t9200 = call i64 @rt_root(i64 %t9199)
  store i64 %t9200, ptr @"scheme.base:%check-binary-port"
  ret i64 17
}

define i64 @"scheme.base:__init_181"() {
entry:
  %t9218 = ptrtoint ptr @"clo.scheme.base:code:%binary-input-arg" to i64
  %t9219 = or i64 %t9218, 4
  %t9220 = call i64 @rt_root(i64 %t9219)
  store i64 %t9220, ptr @"scheme.base:%binary-input-arg"
  ret i64 17
}

define i64 @"scheme.base:__init_182"() {
entry:
  %t9238 = ptrtoint ptr @"clo.scheme.base:code:%binary-output-arg" to i64
  %t9239 = or i64 %t9238, 4
  %t9240 = call i64 @rt_root(i64 %t9239)
  store i64 %t9240, ptr @"scheme.base:%binary-output-arg"
  ret i64 17
}

define i64 @"scheme.base:__init_183"() {
entry:
  %t9352 = ptrtoint ptr @"clo.scheme.base:code:%byte-range" to i64
  %t9353 = or i64 %t9352, 4
  %t9354 = call i64 @rt_root(i64 %t9353)
  store i64 %t9354, ptr @"scheme.base:%byte-range"
  ret i64 17
}

define i64 @"scheme.base:__init_184"() {
entry:
  %t9378 = ptrtoint ptr @"clo.scheme.base:code:open-input-bytevector" to i64
  %t9379 = or i64 %t9378, 4
  %t9380 = call i64 @rt_root(i64 %t9379)
  store i64 %t9380, ptr @"scheme.base:open-input-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_185"() {
entry:
  %t9385 = ptrtoint ptr @"clo.scheme.base:code:open-output-bytevector" to i64
  %t9386 = or i64 %t9385, 4
  %t9387 = call i64 @rt_root(i64 %t9386)
  store i64 %t9387, ptr @"scheme.base:open-output-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_186"() {
entry:
  %t9423 = ptrtoint ptr @"clo.scheme.base:code:get-output-bytevector" to i64
  %t9424 = or i64 %t9423, 4
  %t9425 = call i64 @rt_root(i64 %t9424)
  store i64 %t9425, ptr @"scheme.base:get-output-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_187"() {
entry:
  %t9445 = ptrtoint ptr @"clo.scheme.base:code:%byte-at-eof?" to i64
  %t9446 = or i64 %t9445, 4
  %t9447 = call i64 @rt_root(i64 %t9446)
  store i64 %t9447, ptr @"scheme.base:%byte-at-eof?"
  ret i64 17
}

define i64 @"scheme.base:__init_188"() {
entry:
  %t9518 = ptrtoint ptr @"clo.scheme.base:code:read-u8" to i64
  %t9519 = or i64 %t9518, 4
  %t9520 = call i64 @rt_root(i64 %t9519)
  store i64 %t9520, ptr @"scheme.base:read-u8"
  ret i64 17
}

define i64 @"scheme.base:__init_189"() {
entry:
  %t9573 = ptrtoint ptr @"clo.scheme.base:code:peek-u8" to i64
  %t9574 = or i64 %t9573, 4
  %t9575 = call i64 @rt_root(i64 %t9574)
  store i64 %t9575, ptr @"scheme.base:peek-u8"
  ret i64 17
}

define i64 @"scheme.base:__init_190"() {
entry:
  %t9670 = ptrtoint ptr @"clo.scheme.base:code:read-bytevector" to i64
  %t9671 = or i64 %t9670, 4
  %t9672 = call i64 @rt_root(i64 %t9671)
  store i64 %t9672, ptr @"scheme.base:read-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_191"() {
entry:
  %t9883 = ptrtoint ptr @"clo.scheme.base:code:read-bytevector!" to i64
  %t9884 = or i64 %t9883, 4
  %t9885 = call i64 @rt_root(i64 %t9884)
  store i64 %t9885, ptr @"scheme.base:read-bytevector!"
  ret i64 17
}

define i64 @"scheme.base:__init_192"() {
entry:
  %t9930 = ptrtoint ptr @"clo.scheme.base:code:%byte-reserve!" to i64
  %t9931 = or i64 %t9930, 4
  %t9932 = call i64 @rt_root(i64 %t9931)
  store i64 %t9932, ptr @"scheme.base:%byte-reserve!"
  ret i64 17
}

define i64 @"scheme.base:__init_193"() {
entry:
  %t10115 = ptrtoint ptr @"clo.scheme.base:code:write-u8" to i64
  %t10116 = or i64 %t10115, 4
  %t10117 = call i64 @rt_root(i64 %t10116)
  store i64 %t10117, ptr @"scheme.base:write-u8"
  ret i64 17
}

define i64 @"scheme.base:__init_194"() {
entry:
  %t10260 = ptrtoint ptr @"clo.scheme.base:code:write-bytevector" to i64
  %t10261 = or i64 %t10260, 4
  %t10262 = call i64 @rt_root(i64 %t10261)
  store i64 %t10262, ptr @"scheme.base:write-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_195"() {
entry:
  %t10284 = ptrtoint ptr @"clo.scheme.base:code:%flush-binary-file" to i64
  %t10285 = or i64 %t10284, 4
  %t10286 = call i64 @rt_root(i64 %t10285)
  store i64 %t10286, ptr @"scheme.base:%flush-binary-file"
  ret i64 17
}

define i64 @"scheme.base:__init_196"() {
entry:
  %t10331 = ptrtoint ptr @"clo.scheme.base:code:string->utf8" to i64
  %t10332 = or i64 %t10331, 4
  %t10333 = call i64 @rt_root(i64 %t10332)
  store i64 %t10333, ptr @"scheme.base:string->utf8"
  ret i64 17
}

define i64 @"scheme.base:__init_197"() {
entry:
  %t10412 = ptrtoint ptr @"clo.scheme.base:code:utf8->string" to i64
  %t10413 = or i64 %t10412, 4
  %t10414 = call i64 @rt_root(i64 %t10413)
  store i64 %t10414, ptr @"scheme.base:utf8->string"
  ret i64 17
}

define i64 @"scheme.base:__init_198"() {
entry:
  %t10415 = call i64 @rt_root(i64 1)
  store i64 %t10415, ptr @"scheme.base:%stdout-port"
  ret i64 17
}

define i64 @"scheme.base:__init_199"() {
entry:
  %t10416 = call i64 @rt_root(i64 1)
  store i64 %t10416, ptr @"scheme.base:%stderr-port"
  ret i64 17
}

define i64 @"scheme.base:__init_200"() {
entry:
  %t10417 = call i64 @rt_root(i64 1)
  store i64 %t10417, ptr @"scheme.base:%stdin-port"
  ret i64 17
}

define i64 @"scheme.base:__init_201"() {
entry:
  %t10474 = ptrtoint ptr @"clo.scheme.base:code:current-output-port" to i64
  %t10475 = or i64 %t10474, 4
  %t10476 = call i64 @rt_root(i64 %t10475)
  store i64 %t10476, ptr @"scheme.base:current-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_202"() {
entry:
  %t10524 = ptrtoint ptr @"clo.scheme.base:code:current-error-port" to i64
  %t10525 = or i64 %t10524, 4
  %t10526 = call i64 @rt_root(i64 %t10525)
  store i64 %t10526, ptr @"scheme.base:current-error-port"
  ret i64 17
}

define i64 @"scheme.base:__init_203"() {
entry:
  %t10574 = ptrtoint ptr @"clo.scheme.base:code:current-input-port" to i64
  %t10575 = or i64 %t10574, 4
  %t10576 = call i64 @rt_root(i64 %t10575)
  store i64 %t10576, ptr @"scheme.base:current-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_204"() {
entry:
  %t10618 = ptrtoint ptr @"clo.scheme.base:code:call-with-port" to i64
  %t10619 = or i64 %t10618, 4
  %t10620 = call i64 @rt_root(i64 %t10619)
  store i64 %t10620, ptr @"scheme.base:call-with-port"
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
  call i64 @"scheme.base:__init_204"()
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

