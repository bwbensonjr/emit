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
declare i64 @rt_port_write_u8(i64, i64)
declare i64 @rt_port_write_bytes(i64, i64, i64, i64)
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
declare i64 @rt_stdin_refill(i64)
declare i64 @rt_stdin_drop(i64)
declare i64 @rt_stdin_ready()
declare i64 @rt_file_source_open(i64, i64)
declare i64 @rt_input_refill(i64)
declare i64 @rt_input_drop(i64, i64)
declare i64 @rt_input_ready(i64)
declare i64 @rt_input_close(i64)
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
declare i64 @rt_root_slot(ptr, i64)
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
@"clo.scheme.base:code_270" = private constant [2 x i64] [i64 ptrtoint (ptr @"scheme.base:code_270" to i64), i64 ptrtoint (ptr getelementptr (i8, ptr @"clo.scheme.base:code_270", i64 4) to i64)], align 8
@"clo.scheme.base:code:length" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:length" to i64)], align 8
@.str.proc.14 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.15 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.14, ptr null, i64 0 }
@.str.proc.16 = private unnamed_addr constant [8 x i8] c"reverse\00"
@.proc.17 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.16, ptr null, i64 0 }
@"clo.scheme.base:code_277" = private constant [2 x i64] [i64 ptrtoint (ptr @"scheme.base:code_277" to i64), i64 ptrtoint (ptr getelementptr (i8, ptr @"clo.scheme.base:code_277", i64 4) to i64)], align 8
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
@"clo.scheme.base:code_295" = private constant [2 x i64] [i64 ptrtoint (ptr @"scheme.base:code_295" to i64), i64 ptrtoint (ptr getelementptr (i8, ptr @"clo.scheme.base:code_295", i64 4) to i64)], align 8
@"clo.scheme.base:code:append" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:append" to i64)], align 8
@.str.proc.26 = private unnamed_addr constant [6 x i8] c"%map1\00"
@.proc.27 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.26, ptr null, i64 0 }
@"clo.scheme.base:code:%map1" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%map1" to i64)], align 8
@.str.proc.28 = private unnamed_addr constant [11 x i8] c"%any-null?\00"
@.proc.29 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.28, ptr null, i64 0 }
@"clo.scheme.base:code:%any-null?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%any-null?" to i64)], align 8
@.str.proc.30 = private unnamed_addr constant [6 x i8] c"%mapn\00"
@.proc.31 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.30, ptr null, i64 0 }
@"clo.scheme.base:code_307" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_307" to i64)], align 8
@"clo.scheme.base:code_309" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_309" to i64)], align 8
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
@"clo.scheme.base:code_354" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_354" to i64)], align 8
@"clo.scheme.base:code_356" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_356" to i64)], align 8
@"clo.scheme.base:code:%for-eachn" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%for-eachn" to i64)], align 8
@.str.proc.52 = private unnamed_addr constant [9 x i8] c"for-each\00"
@.proc.53 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.52, ptr null, i64 0 }
@"clo.scheme.base:code:for-each" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:for-each" to i64)], align 8
@.str.proc.54 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.55 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.54, ptr null, i64 0 }
@.str.proc.56 = private unnamed_addr constant [6 x i8] c"list?\00"
@.proc.57 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.56, ptr null, i64 0 }
@"clo.scheme.base:code_372" = private constant [2 x i64] [i64 ptrtoint (ptr @"scheme.base:code_372" to i64), i64 ptrtoint (ptr getelementptr (i8, ptr @"clo.scheme.base:code_372", i64 4) to i64)], align 8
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
@"clo.scheme.base:code_413" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_413" to i64)], align 8
@"clo.scheme.base:code:max" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:max" to i64)], align 8
@.str.proc.76 = private unnamed_addr constant [4 x i8] c"min\00"
@.proc.77 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.76, ptr null, i64 0 }
@"clo.scheme.base:code_422" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_422" to i64)], align 8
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
@"clo.scheme.base:code_551" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_551" to i64)], align 8
@"clo.scheme.base:code:char=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:char=?" to i64)], align 8
@.str.proc.161 = private unnamed_addr constant [7 x i8] c"char<?\00"
@.proc.162 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.161, ptr null, i64 0 }
@"clo.scheme.base:code_561" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_561" to i64)], align 8
@"clo.scheme.base:code:char<?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:char<?" to i64)], align 8
@.str.proc.163 = private unnamed_addr constant [7 x i8] c"char>?\00"
@.proc.164 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.163, ptr null, i64 0 }
@"clo.scheme.base:code_571" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_571" to i64)], align 8
@"clo.scheme.base:code:char>?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:char>?" to i64)], align 8
@.str.proc.165 = private unnamed_addr constant [8 x i8] c"char<=?\00"
@.proc.166 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.165, ptr null, i64 0 }
@"clo.scheme.base:code_581" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_581" to i64)], align 8
@"clo.scheme.base:code:char<=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:char<=?" to i64)], align 8
@.str.proc.167 = private unnamed_addr constant [8 x i8] c"char>=?\00"
@.proc.168 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.167, ptr null, i64 0 }
@"clo.scheme.base:code_591" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_591" to i64)], align 8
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
@"clo.scheme.base:code_656" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_656" to i64)], align 8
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
@"clo.scheme.base:code_714" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_714" to i64)], align 8
@"clo.scheme.base:code_716" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_716" to i64)], align 8
@"clo.scheme.base:code:make-parameter" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:make-parameter" to i64)], align 8
@"clo.scheme.base:code_734" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_734" to i64)], align 8
@"clo.scheme.base:code_738" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_738" to i64)], align 8
@.str.proc.265 = private unnamed_addr constant [16 x i8] c"with-parameters\00"
@.proc.266 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.265, ptr null, i64 0 }
@"clo.scheme.base:code_730" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_730" to i64)], align 8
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
@"clo.scheme.base:code_839" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_839" to i64)], align 8
@"clo.scheme.base:code:string<?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string<?" to i64)], align 8
@.str.proc.307 = private unnamed_addr constant [9 x i8] c"string>?\00"
@.proc.308 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.307, ptr null, i64 0 }
@"clo.scheme.base:code_847" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_847" to i64)], align 8
@"clo.scheme.base:code:string>?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string>?" to i64)], align 8
@.str.proc.309 = private unnamed_addr constant [10 x i8] c"string<=?\00"
@.proc.310 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.309, ptr null, i64 0 }
@"clo.scheme.base:code_855" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_855" to i64)], align 8
@"clo.scheme.base:code:string<=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string<=?" to i64)], align 8
@.str.proc.311 = private unnamed_addr constant [10 x i8] c"string>=?\00"
@.proc.312 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.311, ptr null, i64 0 }
@"clo.scheme.base:code_863" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_863" to i64)], align 8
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
@.str.proc.580 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.581 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.580, ptr null, i64 0 }
@.str.proc.582 = private unnamed_addr constant [14 x i8] c"%stdin-source\00"
@.proc.583 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.582, ptr null, i64 0 }
@"clo.scheme.base:code:%stdin-source" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%stdin-source" to i64)], align 8
@.str.proc.584 = private unnamed_addr constant [18 x i8] c"open-input-string\00"
@.proc.585 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.584, ptr null, i64 0 }
@"clo.scheme.base:code:open-input-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:open-input-string" to i64)], align 8
@.str.proc.586 = private unnamed_addr constant [11 x i8] c"%port-has?\00"
@.proc.587 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.586, ptr null, i64 0 }
@"clo.scheme.base:code:%port-has?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%port-has?" to i64)], align 8
@.str.proc.588 = private unnamed_addr constant [14 x i8] c"%port-at-eof?\00"
@.proc.589 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.588, ptr null, i64 0 }
@"clo.scheme.base:code:%port-at-eof?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%port-at-eof?" to i64)], align 8
@.str.proc.590 = private unnamed_addr constant [10 x i8] c"read-char\00"
@.proc.591 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.590, ptr null, i64 0 }
@.str.sym.592 = private unnamed_addr constant [10 x i8] c"read-char\00"
@.sym.slot.593 = private global i64 0, align 8
@"clo.scheme.base:code:read-char" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-char" to i64)], align 8
@.str.proc.594 = private unnamed_addr constant [10 x i8] c"peek-char\00"
@.proc.595 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.594, ptr null, i64 0 }
@.str.sym.596 = private unnamed_addr constant [10 x i8] c"peek-char\00"
@.sym.slot.597 = private global i64 0, align 8
@"clo.scheme.base:code:peek-char" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:peek-char" to i64)], align 8
@.str.proc.598 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.599 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.598, ptr null, i64 0 }
@.str.proc.600 = private unnamed_addr constant [10 x i8] c"read-line\00"
@.proc.601 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.600, ptr null, i64 0 }
@.str.sym.602 = private unnamed_addr constant [10 x i8] c"read-line\00"
@.sym.slot.603 = private global i64 0, align 8
@"clo.scheme.base:code:read-line" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-line" to i64)], align 8
@.str.proc.604 = private unnamed_addr constant [12 x i8] c"read-string\00"
@.proc.605 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.604, ptr null, i64 0 }
@.str.sym.606 = private unnamed_addr constant [12 x i8] c"read-string\00"
@.sym.slot.607 = private global i64 0, align 8
@"clo.scheme.base:code:read-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-string" to i64)], align 8
@.str.proc.608 = private unnamed_addr constant [19 x i8] c"open-output-string\00"
@.proc.609 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.608, ptr null, i64 0 }
@.str.sym.610 = private unnamed_addr constant [19 x i8] c"open-output-string\00"
@.sym.slot.611 = private global i64 0, align 8
@.str.lit.612 = private unnamed_addr constant [34 x i8] c"cannot open an output string port\00"
@.str.obj.613 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 33, i64 33, ptr @.str.lit.612, ptr null }, align 8
@"clo.scheme.base:code:open-output-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:open-output-string" to i64)], align 8
@.str.proc.614 = private unnamed_addr constant [18 x i8] c"get-output-string\00"
@.proc.615 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.614, ptr null, i64 0 }
@.str.sym.616 = private unnamed_addr constant [18 x i8] c"get-output-string\00"
@.sym.slot.617 = private global i64 0, align 8
@.str.lit.618 = private unnamed_addr constant [18 x i8] c"not a string port\00"
@.str.obj.619 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 17, i64 17, ptr @.str.lit.618, ptr null }, align 8
@"clo.scheme.base:code:get-output-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:get-output-string" to i64)], align 8
@.str.proc.620 = private unnamed_addr constant [18 x i8] c"flush-output-port\00"
@.proc.621 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.620, ptr null, i64 0 }
@.str.sym.622 = private unnamed_addr constant [18 x i8] c"flush-output-port\00"
@.sym.slot.623 = private global i64 0, align 8
@"clo.scheme.base:code:flush-output-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:flush-output-port" to i64)], align 8
@.str.proc.624 = private unnamed_addr constant [11 x i8] c"close-port\00"
@.proc.625 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.624, ptr null, i64 0 }
@.str.sym.626 = private unnamed_addr constant [11 x i8] c"close-port\00"
@.sym.slot.627 = private global i64 0, align 8
@.str.lit.628 = private unnamed_addr constant [11 x i8] c"not a port\00"
@.str.obj.629 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 10, i64 10, ptr @.str.lit.628, ptr null }, align 8
@"clo.scheme.base:code:close-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:close-port" to i64)], align 8
@.str.proc.630 = private unnamed_addr constant [17 x i8] c"close-input-port\00"
@.proc.631 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.630, ptr null, i64 0 }
@.str.sym.632 = private unnamed_addr constant [17 x i8] c"close-input-port\00"
@.sym.slot.633 = private global i64 0, align 8
@"clo.scheme.base:code:close-input-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:close-input-port" to i64)], align 8
@.str.proc.634 = private unnamed_addr constant [18 x i8] c"close-output-port\00"
@.proc.635 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.634, ptr null, i64 0 }
@.str.sym.636 = private unnamed_addr constant [18 x i8] c"close-output-port\00"
@.sym.slot.637 = private global i64 0, align 8
@"clo.scheme.base:code:close-output-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:close-output-port" to i64)], align 8
@.str.proc.638 = private unnamed_addr constant [12 x i8] c"char-ready?\00"
@.proc.639 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.638, ptr null, i64 0 }
@.str.sym.640 = private unnamed_addr constant [12 x i8] c"char-ready?\00"
@.sym.slot.641 = private global i64 0, align 8
@"clo.scheme.base:code:char-ready?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:char-ready?" to i64)], align 8
@.str.proc.642 = private unnamed_addr constant [10 x i8] c"u8-ready?\00"
@.proc.643 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.642, ptr null, i64 0 }
@.str.sym.644 = private unnamed_addr constant [10 x i8] c"u8-ready?\00"
@.sym.slot.645 = private global i64 0, align 8
@"clo.scheme.base:code:u8-ready?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:u8-ready?" to i64)], align 8
@.str.proc.646 = private unnamed_addr constant [19 x i8] c"%check-binary-port\00"
@.proc.647 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.646, ptr null, i64 0 }
@.str.lit.648 = private unnamed_addr constant [45 x i8] c"textual port where a binary port is required\00"
@.str.obj.649 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 44, i64 44, ptr @.str.lit.648, ptr null }, align 8
@"clo.scheme.base:code:%check-binary-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%check-binary-port" to i64)], align 8
@.str.proc.650 = private unnamed_addr constant [18 x i8] c"%binary-input-arg\00"
@.proc.651 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.650, ptr null, i64 0 }
@"clo.scheme.base:code:%binary-input-arg" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%binary-input-arg" to i64)], align 8
@.str.proc.652 = private unnamed_addr constant [19 x i8] c"%binary-output-arg\00"
@.proc.653 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.652, ptr null, i64 0 }
@"clo.scheme.base:code:%binary-output-arg" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%binary-output-arg" to i64)], align 8
@.str.proc.654 = private unnamed_addr constant [12 x i8] c"%byte-range\00"
@.proc.655 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.654, ptr null, i64 0 }
@"clo.scheme.base:code:%byte-range" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%byte-range" to i64)], align 8
@.str.proc.656 = private unnamed_addr constant [22 x i8] c"open-input-bytevector\00"
@.proc.657 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.656, ptr null, i64 0 }
@.str.sym.658 = private unnamed_addr constant [22 x i8] c"open-input-bytevector\00"
@.sym.slot.659 = private global i64 0, align 8
@.str.lit.660 = private unnamed_addr constant [17 x i8] c"not a bytevector\00"
@.str.obj.661 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 16, i64 16, ptr @.str.lit.660, ptr null }, align 8
@"clo.scheme.base:code:open-input-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:open-input-bytevector" to i64)], align 8
@.str.proc.662 = private unnamed_addr constant [23 x i8] c"open-output-bytevector\00"
@.proc.663 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.662, ptr null, i64 0 }
@"clo.scheme.base:code:open-output-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:open-output-bytevector" to i64)], align 8
@.str.proc.664 = private unnamed_addr constant [22 x i8] c"get-output-bytevector\00"
@.proc.665 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.664, ptr null, i64 0 }
@.str.sym.666 = private unnamed_addr constant [22 x i8] c"get-output-bytevector\00"
@.sym.slot.667 = private global i64 0, align 8
@.str.lit.668 = private unnamed_addr constant [30 x i8] c"not an output bytevector port\00"
@.str.obj.669 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 29, i64 29, ptr @.str.lit.668, ptr null }, align 8
@"clo.scheme.base:code:get-output-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:get-output-bytevector" to i64)], align 8
@.str.proc.670 = private unnamed_addr constant [15 x i8] c"%byte-compact!\00"
@.proc.671 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.670, ptr null, i64 0 }
@"clo.scheme.base:code:%byte-compact!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%byte-compact!" to i64)], align 8
@.str.proc.672 = private unnamed_addr constant [11 x i8] c"%byte-has?\00"
@.proc.673 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.672, ptr null, i64 0 }
@"clo.scheme.base:code:%byte-has?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%byte-has?" to i64)], align 8
@.str.proc.674 = private unnamed_addr constant [14 x i8] c"%byte-at-eof?\00"
@.proc.675 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.674, ptr null, i64 0 }
@"clo.scheme.base:code:%byte-at-eof?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%byte-at-eof?" to i64)], align 8
@.str.proc.676 = private unnamed_addr constant [8 x i8] c"read-u8\00"
@.proc.677 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.676, ptr null, i64 0 }
@.str.sym.678 = private unnamed_addr constant [8 x i8] c"read-u8\00"
@.sym.slot.679 = private global i64 0, align 8
@"clo.scheme.base:code:read-u8" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-u8" to i64)], align 8
@.str.proc.680 = private unnamed_addr constant [8 x i8] c"peek-u8\00"
@.proc.681 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.680, ptr null, i64 0 }
@.str.sym.682 = private unnamed_addr constant [8 x i8] c"peek-u8\00"
@.sym.slot.683 = private global i64 0, align 8
@"clo.scheme.base:code:peek-u8" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:peek-u8" to i64)], align 8
@.str.proc.684 = private unnamed_addr constant [16 x i8] c"read-bytevector\00"
@.proc.685 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.684, ptr null, i64 0 }
@.str.sym.686 = private unnamed_addr constant [16 x i8] c"read-bytevector\00"
@.sym.slot.687 = private global i64 0, align 8
@"clo.scheme.base:code:read-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-bytevector" to i64)], align 8
@.str.proc.688 = private unnamed_addr constant [17 x i8] c"read-bytevector!\00"
@.proc.689 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.688, ptr null, i64 0 }
@.str.sym.690 = private unnamed_addr constant [17 x i8] c"read-bytevector!\00"
@.sym.slot.691 = private global i64 0, align 8
@"clo.scheme.base:code:read-bytevector!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-bytevector!" to i64)], align 8
@.str.proc.692 = private unnamed_addr constant [15 x i8] c"%byte-reserve!\00"
@.proc.693 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.692, ptr null, i64 0 }
@"clo.scheme.base:code:%byte-reserve!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%byte-reserve!" to i64)], align 8
@.str.proc.694 = private unnamed_addr constant [20 x i8] c"%binary-file-handle\00"
@.proc.695 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.694, ptr null, i64 0 }
@"clo.scheme.base:code:%binary-file-handle" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%binary-file-handle" to i64)], align 8
@.str.proc.696 = private unnamed_addr constant [9 x i8] c"write-u8\00"
@.proc.697 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.696, ptr null, i64 0 }
@.str.sym.698 = private unnamed_addr constant [9 x i8] c"write-u8\00"
@.sym.slot.699 = private global i64 0, align 8
@.str.lit.700 = private unnamed_addr constant [11 x i8] c"not a byte\00"
@.str.obj.701 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 10, i64 10, ptr @.str.lit.700, ptr null }, align 8
@.str.lit.702 = private unnamed_addr constant [18 x i8] c"cannot write file\00"
@.str.obj.703 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 17, i64 17, ptr @.str.lit.702, ptr null }, align 8
@"clo.scheme.base:code:write-u8" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:write-u8" to i64)], align 8
@.str.proc.704 = private unnamed_addr constant [17 x i8] c"write-bytevector\00"
@.proc.705 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.704, ptr null, i64 0 }
@.str.sym.706 = private unnamed_addr constant [17 x i8] c"write-bytevector\00"
@.sym.slot.707 = private global i64 0, align 8
@"clo.scheme.base:code:write-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:write-bytevector" to i64)], align 8
@.str.proc.708 = private unnamed_addr constant [13 x i8] c"string->utf8\00"
@.proc.709 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.708, ptr null, i64 0 }
@"clo.scheme.base:code:string->utf8" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string->utf8" to i64)], align 8
@.str.proc.710 = private unnamed_addr constant [13 x i8] c"utf8->string\00"
@.proc.711 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.710, ptr null, i64 0 }
@"clo.scheme.base:code:utf8->string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:utf8->string" to i64)], align 8
@.str.proc.712 = private unnamed_addr constant [20 x i8] c"current-output-port\00"
@.proc.713 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.712, ptr null, i64 0 }
@"clo.scheme.base:code:current-output-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:current-output-port" to i64)], align 8
@.str.proc.714 = private unnamed_addr constant [19 x i8] c"current-error-port\00"
@.proc.715 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.714, ptr null, i64 0 }
@"clo.scheme.base:code:current-error-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:current-error-port" to i64)], align 8
@.str.proc.716 = private unnamed_addr constant [19 x i8] c"current-input-port\00"
@.proc.717 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.716, ptr null, i64 0 }
@"clo.scheme.base:code:current-input-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:current-input-port" to i64)], align 8
@.str.proc.718 = private unnamed_addr constant [15 x i8] c"call-with-port\00"
@.proc.719 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.718, ptr null, i64 0 }
@"clo.scheme.base:code_1513" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_1513" to i64)], align 8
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
@"emit.internal:%port-more" = external global i64
@"emit.internal:%port-compact!" = external global i64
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
declare fastcc i64 @"emit.internal:code:%port-more"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:%port-compact!"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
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
@"scheme.base:%stdin-source" = global i64 0
@"scheme.base:open-input-string" = global i64 0
@"scheme.base:%port-has?" = global i64 0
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
@"scheme.base:%byte-compact!" = global i64 0
@"scheme.base:%byte-has?" = global i64 0
@"scheme.base:%byte-at-eof?" = global i64 0
@"scheme.base:read-u8" = global i64 0
@"scheme.base:peek-u8" = global i64 0
@"scheme.base:read-bytevector" = global i64 0
@"scheme.base:read-bytevector!" = global i64 0
@"scheme.base:%byte-reserve!" = global i64 0
@"scheme.base:%binary-file-handle" = global i64 0
@"scheme.base:write-u8" = global i64 0
@"scheme.base:write-bytevector" = global i64 0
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

define fastcc i64 @"scheme.base:code_270"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t38 = icmp eq i64 %argc, 2
  br i1 %t38, label %argok12, label %arityerr11
arityerr11:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.11)
  unreachable
argok12:
  %t39 = call i64 @rt_flonum_p(i64 %a1)
  %t40 = icmp ne i64 %t39, 1
  br i1 %t40, label %loopinit13, label %loopgeneric15
loopinit13:
  %t44 = and i64 %a1, -8
  %t45 = inttoptr i64 %t44 to ptr
  %t46 = getelementptr i64, ptr %t45, i64 1
  %t47 = load double, ptr %t46
  br label %floloop14
floloop14:
  %t41 = phi i64 [ %a0, %loopinit13 ], [ %t53, %looparithdone25 ]
  %t42 = phi double [ %t47, %loopinit13 ], [ %t74, %looparithdone25 ]
  %t43 = phi i64 [ %a1, %loopinit13 ], [ 0, %looparithdone25 ]
  %t48 = call i64 @rt_null_p(i64 %t41)
  %t49 = icmp ne i64 %t48, 1
  br i1 %t49, label %then16, label %else17
then16:
  %t50 = icmp eq i64 %t43, 0
  br i1 %t50, label %loopbox18, label %loopboxed19
loopbox18:
  %t51 = call i64 @rt_make_flonum(double %t42)
  br label %loopboxed19
loopboxed19:
  %t52 = phi i64 [ %t43, %then16 ], [ %t51, %loopbox18 ]
  ret i64 %t52
else17:
  %t53 = call i64 @rt_cdr(i64 %t41)
  %t54 = call i64 @rt_flonum_p(i64 8)
  %t55 = icmp ne i64 %t54, 1
  br i1 %t55, label %loopoperandflo20, label %loopoperandtag21
loopoperandflo20:
  %t56 = and i64 8, -8
  %t57 = inttoptr i64 %t56 to ptr
  %t58 = getelementptr i64, ptr %t57, i64 1
  %t59 = load double, ptr %t58
  br label %looparith24
loopoperandtag21:
  %t60 = and i64 8, 7
  %t61 = icmp eq i64 %t60, 0
  br i1 %t61, label %loopoperandfix22, label %loopoperandslow23
loopoperandfix22:
  %t62 = ashr i64 8, 3
  %t63 = sitofp i64 %t62 to double
  br label %looparith24
looparith24:
  %t64 = phi double [ %t59, %loopoperandflo20 ], [ %t63, %loopoperandfix22 ]
  %t65 = fadd double %t42, %t64
  br label %looparithdone25
loopoperandslow23:
  %t66 = icmp eq i64 %t43, 0
  br i1 %t66, label %loopbox26, label %loopboxed27
loopbox26:
  %t67 = call i64 @rt_make_flonum(double %t42)
  br label %loopboxed27
loopboxed27:
  %t68 = phi i64 [ %t43, %loopoperandslow23 ], [ %t67, %loopbox26 ]
  %t69 = call i64 @rt_add(i64 %t68, i64 8)
  %t70 = and i64 %t69, -8
  %t71 = inttoptr i64 %t70 to ptr
  %t72 = getelementptr i64, ptr %t71, i64 1
  %t73 = load double, ptr %t72
  br label %looparithdone25
looparithdone25:
  %t74 = phi double [ %t65, %looparith24 ], [ %t73, %loopboxed27 ]
  br label %floloop14
loopgeneric15:
  %t75 = call i64 @rt_null_p(i64 %a0)
  %t76 = icmp ne i64 %t75, 1
  br i1 %t76, label %then28, label %else29
then28:
  ret i64 %a1
else29:
  %t77 = call i64 @rt_cdr(i64 %a0)
  %t78 = or i64 %a1, 8
  %t79 = and i64 %t78, 7
  %t80 = icmp eq i64 %t79, 0
  br i1 %t80, label %fixfast30, label %fixslow31
fixfast30:
  %t81 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t82 = extractvalue {i64, i1} %t81, 0
  %t83 = extractvalue {i64, i1} %t81, 1
  br i1 %t83, label %fixslow31, label %fixmerge32
fixslow31:
  %t84 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge32
fixmerge32:
  %t85 = phi i64 [ %t82, %fixfast30 ], [ %t84, %fixslow31 ]
  %t86 = musttail call fastcc i64 @"scheme.base:code_270"(i64 %self, i64 2, i64 %t77, i64 %t85, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t86
}

define fastcc i64 @"scheme.base:code:length"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t87 = icmp eq i64 %argc, 1
  br i1 %t87, label %argok34, label %arityerr33
arityerr33:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.13)
  unreachable
argok34:
  %t88 = ptrtoint ptr @"clo.scheme.base:code_270" to i64
  %t89 = or i64 %t88, 4
  %t90 = musttail call fastcc i64 @"scheme.base:code_270"(i64 %t89, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t90
}

define fastcc i64 @"scheme.base:code_277"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t94 = icmp eq i64 %argc, 2
  br i1 %t94, label %argok36, label %arityerr35
arityerr35:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.15)
  unreachable
argok36:
  %t95 = call i64 @rt_null_p(i64 %a0)
  %t96 = icmp ne i64 %t95, 1
  br i1 %t96, label %then37, label %else38
then37:
  ret i64 %a1
else38:
  %t97 = call i64 @rt_cdr(i64 %a0)
  %t98 = call i64 @rt_car(i64 %a0)
  %t99 = call i64 @rt_cons(i64 %t98, i64 %a1)
  %t100 = musttail call fastcc i64 @"scheme.base:code_277"(i64 %self, i64 2, i64 %t97, i64 %t99, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t100
}

define fastcc i64 @"scheme.base:code:reverse"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t101 = icmp eq i64 %argc, 1
  br i1 %t101, label %argok40, label %arityerr39
arityerr39:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.17)
  unreachable
argok40:
  %t102 = ptrtoint ptr @"clo.scheme.base:code_277" to i64
  %t103 = or i64 %t102, 4
  %t104 = musttail call fastcc i64 @"scheme.base:code_277"(i64 %t103, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t104
}

define fastcc i64 @"scheme.base:code_287"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t108 = icmp eq i64 %argc, 2
  br i1 %t108, label %argok42, label %arityerr41
arityerr41:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.19)
  unreachable
argok42:
  %t109 = call i64 @rt_null_p(i64 %a1)
  %t110 = icmp ne i64 %t109, 1
  br i1 %t110, label %then43, label %else44
then43:
  %t111 = and i64 %self, -8
  %t112 = inttoptr i64 %t111 to ptr
  %t113 = getelementptr i64, ptr %t112, i64 1
  %t114 = load i64, ptr %t113
  ret i64 %t114
else44:
  %t115 = call i64 @rt_car(i64 %a1)
  %t116 = and i64 %self, -8
  %t117 = inttoptr i64 %t116 to ptr
  %t118 = getelementptr i64, ptr %t117, i64 2
  %t119 = load i64, ptr %t118
  %t120 = call i64 @rt_cons(i64 %t115, i64 %t119)
  %t121 = call i64 @rt_set_cdr(i64 %a0, i64 %t120)
  %t122 = call i64 @rt_cdr(i64 %a1)
  %t123 = musttail call fastcc i64 @"scheme.base:code_287"(i64 %self, i64 2, i64 %t120, i64 %t122, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t123
}

define fastcc i64 @"scheme.base:code:%append2"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t124 = icmp eq i64 %argc, 2
  br i1 %t124, label %argok46, label %arityerr45
arityerr45:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.21)
  unreachable
argok46:
  %t125 = call i64 @rt_null_p(i64 %a0)
  %t126 = icmp ne i64 %t125, 1
  br i1 %t126, label %then47, label %else48
then47:
  ret i64 %a1
else48:
  %t127 = call i64 @rt_car(i64 %a0)
  %t128 = call i64 @rt_cons(i64 %t127, i64 %a1)
  %t129 = call ptr @rt_alloc_words(i64 4)
  %t130 = ptrtoint ptr %t129 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_287" to i64), ptr %t129
  %t131 = or i64 %t130, 4
  %t132 = getelementptr i64, ptr %t129, i64 1
  store i64 %t128, ptr %t132
  %t133 = getelementptr i64, ptr %t129, i64 2
  store i64 %a1, ptr %t133
  %t134 = getelementptr i64, ptr %t129, i64 3
  store i64 %t131, ptr %t134
  %t135 = call i64 @rt_cdr(i64 %a0)
  %t136 = musttail call fastcc i64 @"scheme.base:code_287"(i64 %t131, i64 2, i64 %t128, i64 %t135, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t136
}

define fastcc i64 @"scheme.base:code_295"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t140 = icmp eq i64 %argc, 2
  br i1 %t140, label %argok50, label %arityerr49
arityerr49:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.23)
  unreachable
argok50:
  %t141 = call i64 @rt_null_p(i64 %a1)
  %t142 = icmp ne i64 %t141, 1
  br i1 %t142, label %then51, label %else52
then51:
  ret i64 %a0
else52:
  %t143 = call i64 @rt_car(i64 %a1)
  %t144 = load i64, ptr @"scheme.base:%append2"
  call void @rt_check_callable(i64 %t144)
  %t145 = and i64 %t144, -8
  %t146 = inttoptr i64 %t145 to ptr
  %t147 = load i64, ptr %t146
  %t148 = inttoptr i64 %t147 to ptr
  %t149 = call fastcc i64%t148(i64 %t144, i64 2, i64 %t143, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t150 = call i64 @rt_cdr(i64 %a1)
  %t151 = musttail call fastcc i64 @"scheme.base:code_295"(i64 %self, i64 2, i64 %t149, i64 %t150, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t151
}

define fastcc i64 @"scheme.base:code:append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t152 = icmp sge i64 %argc, 0
  br i1 %t152, label %argok54, label %arityerr53
arityerr53:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.25)
  unreachable
argok54:
  %t153 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t153
  %t154 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t154
  %t155 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t155
  %t156 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t156
  %t157 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t157
  %t158 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t158
  %t159 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t159
  %t160 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t160
  %t161 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t162 = call i64 @rt_null_p(i64 %t161)
  %t163 = icmp ne i64 %t162, 1
  br i1 %t163, label %then55, label %else56
then55:
  ret i64 2
else56:
  %t164 = load i64, ptr @"scheme.base:reverse"
  call void @rt_check_callable(i64 %t164)
  %t165 = and i64 %t164, -8
  %t166 = inttoptr i64 %t165 to ptr
  %t167 = load i64, ptr %t166
  %t168 = inttoptr i64 %t167 to ptr
  %t169 = call fastcc i64%t168(i64 %t164, i64 1, i64 %t161, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t170 = ptrtoint ptr @"clo.scheme.base:code_295" to i64
  %t171 = or i64 %t170, 4
  %t172 = call i64 @rt_car(i64 %t169)
  %t173 = call i64 @rt_cdr(i64 %t169)
  %t174 = musttail call fastcc i64 @"scheme.base:code_295"(i64 %t171, i64 2, i64 %t172, i64 %t173, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t174
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cappend"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t175 = call i64 @rt_null_p(i64 2)
  %t176 = icmp ne i64 %t175, 1
  br i1 %t176, label %then57, label %else58
then57:
  ret i64 2
else58:
  %t177 = load i64, ptr @"scheme.base:reverse"
  call void @rt_check_callable(i64 %t177)
  %t178 = and i64 %t177, -8
  %t179 = inttoptr i64 %t178 to ptr
  %t180 = load i64, ptr %t179
  %t181 = inttoptr i64 %t180 to ptr
  %t182 = call fastcc i64%t181(i64 %t177, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t183 = ptrtoint ptr @"clo.scheme.base:code_295" to i64
  %t184 = or i64 %t183, 4
  %t185 = call i64 @rt_car(i64 %t182)
  %t186 = call i64 @rt_cdr(i64 %t182)
  %t187 = musttail call fastcc i64 @"scheme.base:code_295"(i64 %t184, i64 2, i64 %t185, i64 %t186, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t187
}

define fastcc i64 @"scheme.base:code:%map1"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t191 = icmp eq i64 %argc, 2
  br i1 %t191, label %argok60, label %arityerr59
arityerr59:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.27)
  unreachable
argok60:
  %t192 = call i64 @rt_null_p(i64 %a1)
  %t193 = icmp ne i64 %t192, 1
  br i1 %t193, label %then61, label %else62
then61:
  ret i64 2
else62:
  %t194 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t195 = and i64 %a0, -8
  %t196 = inttoptr i64 %t195 to ptr
  %t197 = load i64, ptr %t196
  %t198 = inttoptr i64 %t197 to ptr
  %t199 = call fastcc i64%t198(i64 %a0, i64 1, i64 %t194, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t200 = call i64 @rt_cdr(i64 %a1)
  %t201 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t201)
  %t202 = and i64 %t201, -8
  %t203 = inttoptr i64 %t202 to ptr
  %t204 = load i64, ptr %t203
  %t205 = inttoptr i64 %t204 to ptr
  %t206 = call fastcc i64%t205(i64 %t201, i64 2, i64 %a0, i64 %t200, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t207 = call i64 @rt_cons(i64 %t199, i64 %t206)
  ret i64 %t207
}

define fastcc i64 @"scheme.base:code:%any-null?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t211 = icmp eq i64 %argc, 1
  br i1 %t211, label %argok64, label %arityerr63
arityerr63:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.29)
  unreachable
argok64:
  %t212 = call i64 @rt_null_p(i64 %a0)
  %t213 = icmp ne i64 %t212, 1
  br i1 %t213, label %then65, label %else66
then65:
  ret i64 1
else66:
  %t214 = call i64 @rt_car(i64 %a0)
  %t215 = call i64 @rt_null_p(i64 %t214)
  %t216 = icmp ne i64 %t215, 1
  br i1 %t216, label %then67, label %else68
then67:
  ret i64 257
else68:
  %t217 = call i64 @rt_cdr(i64 %a0)
  %t218 = load i64, ptr @"scheme.base:%any-null?"
  call void @rt_check_callable(i64 %t218)
  %t219 = and i64 %t218, -8
  %t220 = inttoptr i64 %t219 to ptr
  %t221 = load i64, ptr %t220
  %t222 = inttoptr i64 %t221 to ptr
  %t223 = musttail call fastcc i64 %t222(i64 %t218, i64 1, i64 %t217, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t223
}

define fastcc i64 @"scheme.base:code_307"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t227 = icmp eq i64 %argc, 1
  br i1 %t227, label %argok70, label %arityerr69
arityerr69:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok70:
  %t228 = call i64 @rt_car(i64 %a0)
  ret i64 %t228
}

define fastcc i64 @"scheme.base:code_309"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t229 = icmp eq i64 %argc, 1
  br i1 %t229, label %argok72, label %arityerr71
arityerr71:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok72:
  %t230 = call i64 @rt_cdr(i64 %a0)
  ret i64 %t230
}

define fastcc i64 @"scheme.base:code:%mapn"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t231 = icmp eq i64 %argc, 2
  br i1 %t231, label %argok74, label %arityerr73
arityerr73:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.31)
  unreachable
argok74:
  %t232 = load i64, ptr @"scheme.base:%any-null?"
  call void @rt_check_callable(i64 %t232)
  %t233 = and i64 %t232, -8
  %t234 = inttoptr i64 %t233 to ptr
  %t235 = load i64, ptr %t234
  %t236 = inttoptr i64 %t235 to ptr
  %t237 = call fastcc i64%t236(i64 %t232, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t238 = icmp ne i64 %t237, 1
  br i1 %t238, label %then75, label %else76
then75:
  ret i64 2
else76:
  %t239 = ptrtoint ptr @"clo.scheme.base:code_307" to i64
  %t240 = or i64 %t239, 4
  %t241 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t241)
  %t242 = and i64 %t241, -8
  %t243 = inttoptr i64 %t242 to ptr
  %t244 = load i64, ptr %t243
  %t245 = inttoptr i64 %t244 to ptr
  %t246 = call fastcc i64%t245(i64 %t241, i64 2, i64 %t240, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  call void @rt_check_callable(i64 %a0)
  %t247 = and i64 %a0, -8
  %t248 = inttoptr i64 %t247 to ptr
  %t249 = load i64, ptr %t248
  %t250 = inttoptr i64 %t249 to ptr
  %t251 = call i64 @rt_list_length(i64 %t246)
  %t252 = add i64 0, %t251
  %t253 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t246, i64 8)
  %t265 = getelementptr i64, ptr %t253, i64 0
  %t257 = load i64, ptr %t265
  %t266 = getelementptr i64, ptr %t253, i64 1
  %t258 = load i64, ptr %t266
  %t267 = getelementptr i64, ptr %t253, i64 2
  %t259 = load i64, ptr %t267
  %t268 = getelementptr i64, ptr %t253, i64 3
  %t260 = load i64, ptr %t268
  %t269 = getelementptr i64, ptr %t253, i64 4
  %t261 = load i64, ptr %t269
  %t270 = getelementptr i64, ptr %t253, i64 5
  %t262 = load i64, ptr %t270
  %t271 = getelementptr i64, ptr %t253, i64 6
  %t263 = load i64, ptr %t271
  %t272 = getelementptr i64, ptr %t253, i64 7
  %t264 = load i64, ptr %t272
  %t254 = icmp sgt i64 %t252, 8
  %t255 = getelementptr i64, ptr %t253, i64 8
  %t256 = select i1 %t254, ptr %t255, ptr null
  %t273 = call fastcc i64%t250(i64 %a0, i64 %t252, i64 %t257, i64 %t258, i64 %t259, i64 %t260, i64 %t261, i64 %t262, i64 %t263, i64 %t264, ptr %t256)
  %t274 = ptrtoint ptr @"clo.scheme.base:code_309" to i64
  %t275 = or i64 %t274, 4
  %t276 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t276)
  %t277 = and i64 %t276, -8
  %t278 = inttoptr i64 %t277 to ptr
  %t279 = load i64, ptr %t278
  %t280 = inttoptr i64 %t279 to ptr
  %t281 = call fastcc i64%t280(i64 %t276, i64 2, i64 %t275, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t282 = load i64, ptr @"scheme.base:%mapn"
  call void @rt_check_callable(i64 %t282)
  %t283 = and i64 %t282, -8
  %t284 = inttoptr i64 %t283 to ptr
  %t285 = load i64, ptr %t284
  %t286 = inttoptr i64 %t285 to ptr
  %t287 = call fastcc i64%t286(i64 %t282, i64 2, i64 %a0, i64 %t281, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t288 = call i64 @rt_cons(i64 %t273, i64 %t287)
  ret i64 %t288
}

define fastcc i64 @"scheme.base:code:map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t292 = icmp sge i64 %argc, 2
  br i1 %t292, label %argok78, label %arityerr77
arityerr77:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.33)
  unreachable
argok78:
  %t293 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t293
  %t294 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t294
  %t295 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t295
  %t296 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t296
  %t297 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t297
  %t298 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t298
  %t299 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t299
  %t300 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t300
  %t301 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t302 = call i64 @rt_null_p(i64 %t301)
  %t303 = icmp ne i64 %t302, 1
  br i1 %t303, label %then79, label %else80
then79:
  %t304 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t304)
  %t305 = and i64 %t304, -8
  %t306 = inttoptr i64 %t305 to ptr
  %t307 = load i64, ptr %t306
  %t308 = inttoptr i64 %t307 to ptr
  %t309 = musttail call fastcc i64 %t308(i64 %t304, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t309
else80:
  %t310 = call i64 @rt_cons(i64 %a1, i64 %t301)
  %t311 = load i64, ptr @"scheme.base:%mapn"
  call void @rt_check_callable(i64 %t311)
  %t312 = and i64 %t311, -8
  %t313 = inttoptr i64 %t312 to ptr
  %t314 = load i64, ptr %t313
  %t315 = inttoptr i64 %t314 to ptr
  %t316 = musttail call fastcc i64 %t315(i64 %t311, i64 2, i64 %a0, i64 %t310, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t316
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmap"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t317 = call i64 @rt_null_p(i64 2)
  %t318 = icmp ne i64 %t317, 1
  br i1 %t318, label %then81, label %else82
then81:
  %t319 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t319)
  %t320 = and i64 %t319, -8
  %t321 = inttoptr i64 %t320 to ptr
  %t322 = load i64, ptr %t321
  %t323 = inttoptr i64 %t322 to ptr
  %t324 = musttail call fastcc i64 %t323(i64 %t319, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t324
else82:
  %t325 = call i64 @rt_cons(i64 %a1, i64 2)
  %t326 = load i64, ptr @"scheme.base:%mapn"
  call void @rt_check_callable(i64 %t326)
  %t327 = and i64 %t326, -8
  %t328 = inttoptr i64 %t327 to ptr
  %t329 = load i64, ptr %t328
  %t330 = inttoptr i64 %t329 to ptr
  %t331 = musttail call fastcc i64 %t330(i64 %t326, i64 2, i64 %a0, i64 %t325, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t331
}

define fastcc i64 @"scheme.base:code:memq"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t335 = icmp eq i64 %argc, 2
  br i1 %t335, label %argok84, label %arityerr83
arityerr83:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.35)
  unreachable
argok84:
  %t336 = call i64 @rt_null_p(i64 %a1)
  %t337 = icmp ne i64 %t336, 1
  br i1 %t337, label %then85, label %else86
then85:
  ret i64 1
else86:
  %t338 = call i64 @rt_car(i64 %a1)
  %t339 = call i64 @rt_eq_p(i64 %a0, i64 %t338)
  %t340 = icmp ne i64 %t339, 1
  br i1 %t340, label %then87, label %else88
then87:
  ret i64 %a1
else88:
  %t341 = call i64 @rt_cdr(i64 %a1)
  %t342 = load i64, ptr @"scheme.base:memq"
  call void @rt_check_callable(i64 %t342)
  %t343 = and i64 %t342, -8
  %t344 = inttoptr i64 %t343 to ptr
  %t345 = load i64, ptr %t344
  %t346 = inttoptr i64 %t345 to ptr
  %t347 = musttail call fastcc i64 %t346(i64 %t342, i64 2, i64 %a0, i64 %t341, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t347
}

define fastcc i64 @"scheme.base:code:memv"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t351 = icmp eq i64 %argc, 2
  br i1 %t351, label %argok90, label %arityerr89
arityerr89:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.37)
  unreachable
argok90:
  %t352 = call i64 @rt_null_p(i64 %a1)
  %t353 = icmp ne i64 %t352, 1
  br i1 %t353, label %then91, label %else92
then91:
  ret i64 1
else92:
  %t354 = call i64 @rt_car(i64 %a1)
  %t355 = call i64 @rt_eqv_p(i64 %a0, i64 %t354)
  %t356 = icmp ne i64 %t355, 1
  br i1 %t356, label %then93, label %else94
then93:
  ret i64 %a1
else94:
  %t357 = call i64 @rt_cdr(i64 %a1)
  %t358 = load i64, ptr @"scheme.base:memv"
  call void @rt_check_callable(i64 %t358)
  %t359 = and i64 %t358, -8
  %t360 = inttoptr i64 %t359 to ptr
  %t361 = load i64, ptr %t360
  %t362 = inttoptr i64 %t361 to ptr
  %t363 = musttail call fastcc i64 %t362(i64 %t358, i64 2, i64 %a0, i64 %t357, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t363
}

define fastcc i64 @"scheme.base:code:assq"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t367 = icmp eq i64 %argc, 2
  br i1 %t367, label %argok96, label %arityerr95
arityerr95:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.39)
  unreachable
argok96:
  %t368 = call i64 @rt_null_p(i64 %a1)
  %t369 = icmp ne i64 %t368, 1
  br i1 %t369, label %then97, label %else98
then97:
  ret i64 1
else98:
  %t370 = call i64 @rt_car(i64 %a1)
  %t371 = call i64 @rt_car(i64 %t370)
  %t372 = call i64 @rt_eq_p(i64 %a0, i64 %t371)
  %t373 = icmp ne i64 %t372, 1
  br i1 %t373, label %then99, label %else100
then99:
  %t374 = call i64 @rt_car(i64 %a1)
  ret i64 %t374
else100:
  %t375 = call i64 @rt_cdr(i64 %a1)
  %t376 = load i64, ptr @"scheme.base:assq"
  call void @rt_check_callable(i64 %t376)
  %t377 = and i64 %t376, -8
  %t378 = inttoptr i64 %t377 to ptr
  %t379 = load i64, ptr %t378
  %t380 = inttoptr i64 %t379 to ptr
  %t381 = musttail call fastcc i64 %t380(i64 %t376, i64 2, i64 %a0, i64 %t375, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t381
}

define fastcc i64 @"scheme.base:code:member"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t385 = icmp sge i64 %argc, 2
  br i1 %t385, label %argok102, label %arityerr101
arityerr101:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.41)
  unreachable
argok102:
  %t386 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t386
  %t387 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t387
  %t388 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t388
  %t389 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t389
  %t390 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t390
  %t391 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t391
  %t392 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t392
  %t393 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t393
  %t394 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t395 = call i64 @rt_null_p(i64 %t394)
  %t396 = icmp ne i64 %t395, 1
  br i1 %t396, label %then103, label %else104
then103:
  %t397 = call i64 @rt_null_p(i64 %a1)
  %t398 = icmp ne i64 %t397, 1
  br i1 %t398, label %then105, label %else106
then105:
  ret i64 1
else106:
  %t399 = call i64 @rt_car(i64 %a1)
  %t400 = call i64 @rt_equal(i64 %a0, i64 %t399)
  %t401 = icmp ne i64 %t400, 1
  br i1 %t401, label %then107, label %else108
then107:
  ret i64 %a1
else108:
  %t402 = call i64 @rt_cdr(i64 %a1)
  %t403 = load i64, ptr @"scheme.base:member"
  call void @rt_check_callable(i64 %t403)
  %t404 = and i64 %t403, -8
  %t405 = inttoptr i64 %t404 to ptr
  %t406 = load i64, ptr %t405
  %t407 = inttoptr i64 %t406 to ptr
  %t408 = musttail call fastcc i64 %t407(i64 %t403, i64 2, i64 %a0, i64 %t402, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t408
else104:
  %t409 = call i64 @rt_car(i64 %t394)
  %t410 = load i64, ptr @"scheme.base:member-by"
  call void @rt_check_callable(i64 %t410)
  %t411 = and i64 %t410, -8
  %t412 = inttoptr i64 %t411 to ptr
  %t413 = load i64, ptr %t412
  %t414 = inttoptr i64 %t413 to ptr
  %t415 = musttail call fastcc i64 %t414(i64 %t410, i64 3, i64 %a0, i64 %a1, i64 %t409, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t415
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmember"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t416 = call i64 @rt_null_p(i64 2)
  %t417 = icmp ne i64 %t416, 1
  br i1 %t417, label %then109, label %else110
then109:
  %t418 = call i64 @rt_null_p(i64 %a1)
  %t419 = icmp ne i64 %t418, 1
  br i1 %t419, label %then111, label %else112
then111:
  ret i64 1
else112:
  %t420 = call i64 @rt_car(i64 %a1)
  %t421 = call i64 @rt_equal(i64 %a0, i64 %t420)
  %t422 = icmp ne i64 %t421, 1
  br i1 %t422, label %then113, label %else114
then113:
  ret i64 %a1
else114:
  %t423 = call i64 @rt_cdr(i64 %a1)
  %t424 = load i64, ptr @"scheme.base:member"
  call void @rt_check_callable(i64 %t424)
  %t425 = and i64 %t424, -8
  %t426 = inttoptr i64 %t425 to ptr
  %t427 = load i64, ptr %t426
  %t428 = inttoptr i64 %t427 to ptr
  %t429 = musttail call fastcc i64 %t428(i64 %t424, i64 2, i64 %a0, i64 %t423, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t429
else110:
  %t430 = call i64 @rt_car(i64 2)
  %t431 = load i64, ptr @"scheme.base:member-by"
  call void @rt_check_callable(i64 %t431)
  %t432 = and i64 %t431, -8
  %t433 = inttoptr i64 %t432 to ptr
  %t434 = load i64, ptr %t433
  %t435 = inttoptr i64 %t434 to ptr
  %t436 = musttail call fastcc i64 %t435(i64 %t431, i64 3, i64 %a0, i64 %a1, i64 %t430, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t436
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cmember"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t437 = icmp ne i64 1, 1
  br i1 %t437, label %then115, label %else116
then115:
  %t438 = call i64 @rt_null_p(i64 %a1)
  %t439 = icmp ne i64 %t438, 1
  br i1 %t439, label %then117, label %else118
then117:
  ret i64 1
else118:
  %t440 = call i64 @rt_car(i64 %a1)
  %t441 = call i64 @rt_equal(i64 %a0, i64 %t440)
  %t442 = icmp ne i64 %t441, 1
  br i1 %t442, label %then119, label %else120
then119:
  ret i64 %a1
else120:
  %t443 = call i64 @rt_cdr(i64 %a1)
  %t444 = load i64, ptr @"scheme.base:member"
  call void @rt_check_callable(i64 %t444)
  %t445 = and i64 %t444, -8
  %t446 = inttoptr i64 %t445 to ptr
  %t447 = load i64, ptr %t446
  %t448 = inttoptr i64 %t447 to ptr
  %t449 = musttail call fastcc i64 %t448(i64 %t444, i64 2, i64 %a0, i64 %t443, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t449
else116:
  %t450 = load i64, ptr @"scheme.base:member-by"
  call void @rt_check_callable(i64 %t450)
  %t451 = and i64 %t450, -8
  %t452 = inttoptr i64 %t451 to ptr
  %t453 = load i64, ptr %t452
  %t454 = inttoptr i64 %t453 to ptr
  %t455 = musttail call fastcc i64 %t454(i64 %t450, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t455
}

define fastcc i64 @"scheme.base:code:member-by"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t459 = icmp eq i64 %argc, 3
  br i1 %t459, label %argok122, label %arityerr121
arityerr121:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.43)
  unreachable
argok122:
  %t460 = call i64 @rt_null_p(i64 %a1)
  %t461 = icmp ne i64 %t460, 1
  br i1 %t461, label %then123, label %else124
then123:
  ret i64 1
else124:
  %t462 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a2)
  %t463 = and i64 %a2, -8
  %t464 = inttoptr i64 %t463 to ptr
  %t465 = load i64, ptr %t464
  %t466 = inttoptr i64 %t465 to ptr
  %t467 = call fastcc i64%t466(i64 %a2, i64 2, i64 %a0, i64 %t462, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t468 = icmp ne i64 %t467, 1
  br i1 %t468, label %then125, label %else126
then125:
  ret i64 %a1
else126:
  %t469 = call i64 @rt_cdr(i64 %a1)
  %t470 = load i64, ptr @"scheme.base:member-by"
  call void @rt_check_callable(i64 %t470)
  %t471 = and i64 %t470, -8
  %t472 = inttoptr i64 %t471 to ptr
  %t473 = load i64, ptr %t472
  %t474 = inttoptr i64 %t473 to ptr
  %t475 = musttail call fastcc i64 %t474(i64 %t470, i64 3, i64 %a0, i64 %t469, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t475
}

define fastcc i64 @"scheme.base:code:assoc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t479 = icmp sge i64 %argc, 2
  br i1 %t479, label %argok128, label %arityerr127
arityerr127:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.45)
  unreachable
argok128:
  %t480 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t480
  %t481 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t481
  %t482 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t482
  %t483 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t483
  %t484 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t484
  %t485 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t485
  %t486 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t486
  %t487 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t487
  %t488 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t489 = call i64 @rt_null_p(i64 %t488)
  %t490 = icmp ne i64 %t489, 1
  br i1 %t490, label %then129, label %else130
then129:
  %t491 = call i64 @rt_null_p(i64 %a1)
  %t492 = icmp ne i64 %t491, 1
  br i1 %t492, label %then131, label %else132
then131:
  ret i64 1
else132:
  %t493 = call i64 @rt_car(i64 %a1)
  %t494 = call i64 @rt_car(i64 %t493)
  %t495 = call i64 @rt_equal(i64 %a0, i64 %t494)
  %t496 = icmp ne i64 %t495, 1
  br i1 %t496, label %then133, label %else134
then133:
  %t497 = call i64 @rt_car(i64 %a1)
  ret i64 %t497
else134:
  %t498 = call i64 @rt_cdr(i64 %a1)
  %t499 = load i64, ptr @"scheme.base:assoc"
  call void @rt_check_callable(i64 %t499)
  %t500 = and i64 %t499, -8
  %t501 = inttoptr i64 %t500 to ptr
  %t502 = load i64, ptr %t501
  %t503 = inttoptr i64 %t502 to ptr
  %t504 = musttail call fastcc i64 %t503(i64 %t499, i64 2, i64 %a0, i64 %t498, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t504
else130:
  %t505 = call i64 @rt_car(i64 %t488)
  %t506 = load i64, ptr @"scheme.base:assoc-by"
  call void @rt_check_callable(i64 %t506)
  %t507 = and i64 %t506, -8
  %t508 = inttoptr i64 %t507 to ptr
  %t509 = load i64, ptr %t508
  %t510 = inttoptr i64 %t509 to ptr
  %t511 = musttail call fastcc i64 %t510(i64 %t506, i64 3, i64 %a0, i64 %a1, i64 %t505, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t511
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cassoc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t512 = call i64 @rt_null_p(i64 2)
  %t513 = icmp ne i64 %t512, 1
  br i1 %t513, label %then135, label %else136
then135:
  %t514 = call i64 @rt_null_p(i64 %a1)
  %t515 = icmp ne i64 %t514, 1
  br i1 %t515, label %then137, label %else138
then137:
  ret i64 1
else138:
  %t516 = call i64 @rt_car(i64 %a1)
  %t517 = call i64 @rt_car(i64 %t516)
  %t518 = call i64 @rt_equal(i64 %a0, i64 %t517)
  %t519 = icmp ne i64 %t518, 1
  br i1 %t519, label %then139, label %else140
then139:
  %t520 = call i64 @rt_car(i64 %a1)
  ret i64 %t520
else140:
  %t521 = call i64 @rt_cdr(i64 %a1)
  %t522 = load i64, ptr @"scheme.base:assoc"
  call void @rt_check_callable(i64 %t522)
  %t523 = and i64 %t522, -8
  %t524 = inttoptr i64 %t523 to ptr
  %t525 = load i64, ptr %t524
  %t526 = inttoptr i64 %t525 to ptr
  %t527 = musttail call fastcc i64 %t526(i64 %t522, i64 2, i64 %a0, i64 %t521, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t527
else136:
  %t528 = call i64 @rt_car(i64 2)
  %t529 = load i64, ptr @"scheme.base:assoc-by"
  call void @rt_check_callable(i64 %t529)
  %t530 = and i64 %t529, -8
  %t531 = inttoptr i64 %t530 to ptr
  %t532 = load i64, ptr %t531
  %t533 = inttoptr i64 %t532 to ptr
  %t534 = musttail call fastcc i64 %t533(i64 %t529, i64 3, i64 %a0, i64 %a1, i64 %t528, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t534
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cassoc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t535 = icmp ne i64 1, 1
  br i1 %t535, label %then141, label %else142
then141:
  %t536 = call i64 @rt_null_p(i64 %a1)
  %t537 = icmp ne i64 %t536, 1
  br i1 %t537, label %then143, label %else144
then143:
  ret i64 1
else144:
  %t538 = call i64 @rt_car(i64 %a1)
  %t539 = call i64 @rt_car(i64 %t538)
  %t540 = call i64 @rt_equal(i64 %a0, i64 %t539)
  %t541 = icmp ne i64 %t540, 1
  br i1 %t541, label %then145, label %else146
then145:
  %t542 = call i64 @rt_car(i64 %a1)
  ret i64 %t542
else146:
  %t543 = call i64 @rt_cdr(i64 %a1)
  %t544 = load i64, ptr @"scheme.base:assoc"
  call void @rt_check_callable(i64 %t544)
  %t545 = and i64 %t544, -8
  %t546 = inttoptr i64 %t545 to ptr
  %t547 = load i64, ptr %t546
  %t548 = inttoptr i64 %t547 to ptr
  %t549 = musttail call fastcc i64 %t548(i64 %t544, i64 2, i64 %a0, i64 %t543, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t549
else142:
  %t550 = load i64, ptr @"scheme.base:assoc-by"
  call void @rt_check_callable(i64 %t550)
  %t551 = and i64 %t550, -8
  %t552 = inttoptr i64 %t551 to ptr
  %t553 = load i64, ptr %t552
  %t554 = inttoptr i64 %t553 to ptr
  %t555 = musttail call fastcc i64 %t554(i64 %t550, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t555
}

define fastcc i64 @"scheme.base:code:assoc-by"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t559 = icmp eq i64 %argc, 3
  br i1 %t559, label %argok148, label %arityerr147
arityerr147:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.47)
  unreachable
argok148:
  %t560 = call i64 @rt_null_p(i64 %a1)
  %t561 = icmp ne i64 %t560, 1
  br i1 %t561, label %then149, label %else150
then149:
  ret i64 1
else150:
  %t562 = call i64 @rt_car(i64 %a1)
  %t563 = call i64 @rt_car(i64 %t562)
  call void @rt_check_callable(i64 %a2)
  %t564 = and i64 %a2, -8
  %t565 = inttoptr i64 %t564 to ptr
  %t566 = load i64, ptr %t565
  %t567 = inttoptr i64 %t566 to ptr
  %t568 = call fastcc i64%t567(i64 %a2, i64 2, i64 %a0, i64 %t563, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t569 = icmp ne i64 %t568, 1
  br i1 %t569, label %then151, label %else152
then151:
  %t570 = call i64 @rt_car(i64 %a1)
  ret i64 %t570
else152:
  %t571 = call i64 @rt_cdr(i64 %a1)
  %t572 = load i64, ptr @"scheme.base:assoc-by"
  call void @rt_check_callable(i64 %t572)
  %t573 = and i64 %t572, -8
  %t574 = inttoptr i64 %t573 to ptr
  %t575 = load i64, ptr %t574
  %t576 = inttoptr i64 %t575 to ptr
  %t577 = musttail call fastcc i64 %t576(i64 %t572, i64 3, i64 %a0, i64 %t571, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t577
}

define fastcc i64 @"scheme.base:code:%for-each1"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t581 = icmp eq i64 %argc, 2
  br i1 %t581, label %argok154, label %arityerr153
arityerr153:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.49)
  unreachable
argok154:
  %t582 = call i64 @rt_null_p(i64 %a1)
  %t583 = icmp ne i64 %t582, 1
  br i1 %t583, label %then155, label %else156
then155:
  %t584 = icmp ne i64 1, 1
  br i1 %t584, label %then157, label %else158
then157:
  ret i64 1
else158:
  ret i64 17
else156:
  %t585 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t586 = and i64 %a0, -8
  %t587 = inttoptr i64 %t586 to ptr
  %t588 = load i64, ptr %t587
  %t589 = inttoptr i64 %t588 to ptr
  %t590 = call fastcc i64%t589(i64 %a0, i64 1, i64 %t585, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t591 = call i64 @rt_cdr(i64 %a1)
  %t592 = load i64, ptr @"scheme.base:%for-each1"
  call void @rt_check_callable(i64 %t592)
  %t593 = and i64 %t592, -8
  %t594 = inttoptr i64 %t593 to ptr
  %t595 = load i64, ptr %t594
  %t596 = inttoptr i64 %t595 to ptr
  %t597 = musttail call fastcc i64 %t596(i64 %t592, i64 2, i64 %a0, i64 %t591, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t597
}

define fastcc i64 @"scheme.base:code_354"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t601 = icmp eq i64 %argc, 1
  br i1 %t601, label %argok160, label %arityerr159
arityerr159:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok160:
  %t602 = call i64 @rt_car(i64 %a0)
  ret i64 %t602
}

define fastcc i64 @"scheme.base:code_356"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t603 = icmp eq i64 %argc, 1
  br i1 %t603, label %argok162, label %arityerr161
arityerr161:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok162:
  %t604 = call i64 @rt_cdr(i64 %a0)
  ret i64 %t604
}

define fastcc i64 @"scheme.base:code:%for-eachn"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t605 = icmp eq i64 %argc, 2
  br i1 %t605, label %argok164, label %arityerr163
arityerr163:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.51)
  unreachable
argok164:
  %t606 = load i64, ptr @"scheme.base:%any-null?"
  call void @rt_check_callable(i64 %t606)
  %t607 = and i64 %t606, -8
  %t608 = inttoptr i64 %t607 to ptr
  %t609 = load i64, ptr %t608
  %t610 = inttoptr i64 %t609 to ptr
  %t611 = call fastcc i64%t610(i64 %t606, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t612 = icmp ne i64 %t611, 1
  br i1 %t612, label %then165, label %else166
then165:
  %t613 = icmp ne i64 1, 1
  br i1 %t613, label %then167, label %else168
then167:
  ret i64 1
else168:
  ret i64 17
else166:
  %t614 = ptrtoint ptr @"clo.scheme.base:code_354" to i64
  %t615 = or i64 %t614, 4
  %t616 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t616)
  %t617 = and i64 %t616, -8
  %t618 = inttoptr i64 %t617 to ptr
  %t619 = load i64, ptr %t618
  %t620 = inttoptr i64 %t619 to ptr
  %t621 = call fastcc i64%t620(i64 %t616, i64 2, i64 %t615, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  call void @rt_check_callable(i64 %a0)
  %t622 = and i64 %a0, -8
  %t623 = inttoptr i64 %t622 to ptr
  %t624 = load i64, ptr %t623
  %t625 = inttoptr i64 %t624 to ptr
  %t626 = call i64 @rt_list_length(i64 %t621)
  %t627 = add i64 0, %t626
  %t628 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t621, i64 8)
  %t640 = getelementptr i64, ptr %t628, i64 0
  %t632 = load i64, ptr %t640
  %t641 = getelementptr i64, ptr %t628, i64 1
  %t633 = load i64, ptr %t641
  %t642 = getelementptr i64, ptr %t628, i64 2
  %t634 = load i64, ptr %t642
  %t643 = getelementptr i64, ptr %t628, i64 3
  %t635 = load i64, ptr %t643
  %t644 = getelementptr i64, ptr %t628, i64 4
  %t636 = load i64, ptr %t644
  %t645 = getelementptr i64, ptr %t628, i64 5
  %t637 = load i64, ptr %t645
  %t646 = getelementptr i64, ptr %t628, i64 6
  %t638 = load i64, ptr %t646
  %t647 = getelementptr i64, ptr %t628, i64 7
  %t639 = load i64, ptr %t647
  %t629 = icmp sgt i64 %t627, 8
  %t630 = getelementptr i64, ptr %t628, i64 8
  %t631 = select i1 %t629, ptr %t630, ptr null
  %t648 = call fastcc i64%t625(i64 %a0, i64 %t627, i64 %t632, i64 %t633, i64 %t634, i64 %t635, i64 %t636, i64 %t637, i64 %t638, i64 %t639, ptr %t631)
  %t649 = ptrtoint ptr @"clo.scheme.base:code_356" to i64
  %t650 = or i64 %t649, 4
  %t651 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t651)
  %t652 = and i64 %t651, -8
  %t653 = inttoptr i64 %t652 to ptr
  %t654 = load i64, ptr %t653
  %t655 = inttoptr i64 %t654 to ptr
  %t656 = call fastcc i64%t655(i64 %t651, i64 2, i64 %t650, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t657 = load i64, ptr @"scheme.base:%for-eachn"
  call void @rt_check_callable(i64 %t657)
  %t658 = and i64 %t657, -8
  %t659 = inttoptr i64 %t658 to ptr
  %t660 = load i64, ptr %t659
  %t661 = inttoptr i64 %t660 to ptr
  %t662 = musttail call fastcc i64 %t661(i64 %t657, i64 2, i64 %a0, i64 %t656, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t662
}

define fastcc i64 @"scheme.base:code:for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t666 = icmp sge i64 %argc, 2
  br i1 %t666, label %argok170, label %arityerr169
arityerr169:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.53)
  unreachable
argok170:
  %t667 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t667
  %t668 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t668
  %t669 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t669
  %t670 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t670
  %t671 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t671
  %t672 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t672
  %t673 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t673
  %t674 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t674
  %t675 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t676 = call i64 @rt_null_p(i64 %t675)
  %t677 = icmp ne i64 %t676, 1
  br i1 %t677, label %then171, label %else172
then171:
  %t678 = load i64, ptr @"scheme.base:%for-each1"
  call void @rt_check_callable(i64 %t678)
  %t679 = and i64 %t678, -8
  %t680 = inttoptr i64 %t679 to ptr
  %t681 = load i64, ptr %t680
  %t682 = inttoptr i64 %t681 to ptr
  %t683 = musttail call fastcc i64 %t682(i64 %t678, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t683
else172:
  %t684 = call i64 @rt_cons(i64 %a1, i64 %t675)
  %t685 = load i64, ptr @"scheme.base:%for-eachn"
  call void @rt_check_callable(i64 %t685)
  %t686 = and i64 %t685, -8
  %t687 = inttoptr i64 %t686 to ptr
  %t688 = load i64, ptr %t687
  %t689 = inttoptr i64 %t688 to ptr
  %t690 = musttail call fastcc i64 %t689(i64 %t685, i64 2, i64 %a0, i64 %t684, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t690
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cfor-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t691 = call i64 @rt_null_p(i64 2)
  %t692 = icmp ne i64 %t691, 1
  br i1 %t692, label %then173, label %else174
then173:
  %t693 = load i64, ptr @"scheme.base:%for-each1"
  call void @rt_check_callable(i64 %t693)
  %t694 = and i64 %t693, -8
  %t695 = inttoptr i64 %t694 to ptr
  %t696 = load i64, ptr %t695
  %t697 = inttoptr i64 %t696 to ptr
  %t698 = musttail call fastcc i64 %t697(i64 %t693, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t698
else174:
  %t699 = call i64 @rt_cons(i64 %a1, i64 2)
  %t700 = load i64, ptr @"scheme.base:%for-eachn"
  call void @rt_check_callable(i64 %t700)
  %t701 = and i64 %t700, -8
  %t702 = inttoptr i64 %t701 to ptr
  %t703 = load i64, ptr %t702
  %t704 = inttoptr i64 %t703 to ptr
  %t705 = musttail call fastcc i64 %t704(i64 %t700, i64 2, i64 %a0, i64 %t699, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t705
}

define fastcc i64 @"scheme.base:code_372"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t709 = icmp eq i64 %argc, 2
  br i1 %t709, label %argok176, label %arityerr175
arityerr175:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.55)
  unreachable
argok176:
  %t710 = call i64 @rt_null_p(i64 %a1)
  %t711 = icmp ne i64 %t710, 1
  br i1 %t711, label %then177, label %else178
then177:
  ret i64 257
else178:
  %t712 = call i64 @rt_pair_p(i64 %a1)
  %t713 = call i64 @rt_not(i64 %t712)
  %t714 = icmp ne i64 %t713, 1
  br i1 %t714, label %then179, label %else180
then179:
  ret i64 1
else180:
  %t715 = call i64 @rt_cdr(i64 %a1)
  %t716 = call i64 @rt_null_p(i64 %t715)
  %t717 = icmp ne i64 %t716, 1
  br i1 %t717, label %then181, label %else182
then181:
  ret i64 257
else182:
  %t718 = call i64 @rt_pair_p(i64 %t715)
  %t719 = call i64 @rt_not(i64 %t718)
  %t720 = icmp ne i64 %t719, 1
  br i1 %t720, label %then183, label %else184
then183:
  ret i64 1
else184:
  %t721 = call i64 @rt_cdr(i64 %a0)
  %t722 = call i64 @rt_cdr(i64 %t715)
  %t723 = call i64 @rt_eq_p(i64 %t721, i64 %t722)
  %t724 = icmp ne i64 %t723, 1
  br i1 %t724, label %then185, label %else186
then185:
  ret i64 1
else186:
  %t725 = musttail call fastcc i64 @"scheme.base:code_372"(i64 %self, i64 2, i64 %t721, i64 %t722, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t725
}

define fastcc i64 @"scheme.base:code:list?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t726 = icmp eq i64 %argc, 1
  br i1 %t726, label %argok188, label %arityerr187
arityerr187:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.57)
  unreachable
argok188:
  %t727 = ptrtoint ptr @"clo.scheme.base:code_372" to i64
  %t728 = or i64 %t727, 4
  %t729 = musttail call fastcc i64 @"scheme.base:code_372"(i64 %t728, i64 2, i64 %a0, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t729
}

define fastcc i64 @"scheme.base:code:zero?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t733 = icmp eq i64 %argc, 1
  br i1 %t733, label %argok190, label %arityerr189
arityerr189:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.59)
  unreachable
argok190:
  %t734 = or i64 %a0, 0
  %t735 = and i64 %t734, 7
  %t736 = icmp eq i64 %t735, 0
  br i1 %t736, label %fixfast191, label %fixslow192
fixfast191:
  %t737 = icmp eq i64 %a0, 0
  %t738 = select i1 %t737, i64 257, i64 1
  br label %fixmerge193
fixslow192:
  %t739 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge193
fixmerge193:
  %t740 = phi i64 [ %t738, %fixfast191 ], [ %t739, %fixslow192 ]
  ret i64 %t740
}

define fastcc i64 @"scheme.base:code:list-tail"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t744 = icmp eq i64 %argc, 2
  br i1 %t744, label %argok195, label %arityerr194
arityerr194:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.61)
  unreachable
argok195:
  %t745 = load i64, ptr @"scheme.base:zero?"
  call void @rt_check_callable(i64 %t745)
  %t746 = and i64 %t745, -8
  %t747 = inttoptr i64 %t746 to ptr
  %t748 = load i64, ptr %t747
  %t749 = inttoptr i64 %t748 to ptr
  %t750 = call fastcc i64%t749(i64 %t745, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t751 = icmp ne i64 %t750, 1
  br i1 %t751, label %then196, label %else197
then196:
  ret i64 %a0
else197:
  %t752 = call i64 @rt_cdr(i64 %a0)
  %t753 = or i64 %a1, 8
  %t754 = and i64 %t753, 7
  %t755 = icmp eq i64 %t754, 0
  br i1 %t755, label %fixfast198, label %fixslow199
fixfast198:
  %t756 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a1, i64 8)
  %t757 = extractvalue {i64, i1} %t756, 0
  %t758 = extractvalue {i64, i1} %t756, 1
  br i1 %t758, label %fixslow199, label %fixmerge200
fixslow199:
  %t759 = call i64 @rt_sub(i64 %a1, i64 8)
  br label %fixmerge200
fixmerge200:
  %t760 = phi i64 [ %t757, %fixfast198 ], [ %t759, %fixslow199 ]
  %t761 = load i64, ptr @"scheme.base:list-tail"
  call void @rt_check_callable(i64 %t761)
  %t762 = and i64 %t761, -8
  %t763 = inttoptr i64 %t762 to ptr
  %t764 = load i64, ptr %t763
  %t765 = inttoptr i64 %t764 to ptr
  %t766 = musttail call fastcc i64 %t765(i64 %t761, i64 2, i64 %t752, i64 %t760, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t766
}

define fastcc i64 @"scheme.base:code:list-ref"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t770 = icmp eq i64 %argc, 2
  br i1 %t770, label %argok202, label %arityerr201
arityerr201:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.63)
  unreachable
argok202:
  %t771 = load i64, ptr @"scheme.base:list-tail"
  call void @rt_check_callable(i64 %t771)
  %t772 = and i64 %t771, -8
  %t773 = inttoptr i64 %t772 to ptr
  %t774 = load i64, ptr %t773
  %t775 = inttoptr i64 %t774 to ptr
  %t776 = call fastcc i64%t775(i64 %t771, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t777 = call i64 @rt_car(i64 %t776)
  ret i64 %t777
}

define fastcc i64 @"scheme.base:code:list-set!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t781 = icmp eq i64 %argc, 3
  br i1 %t781, label %argok204, label %arityerr203
arityerr203:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.65)
  unreachable
argok204:
  %t782 = load i64, ptr @"scheme.base:list-tail"
  call void @rt_check_callable(i64 %t782)
  %t783 = and i64 %t782, -8
  %t784 = inttoptr i64 %t783 to ptr
  %t785 = load i64, ptr %t784
  %t786 = inttoptr i64 %t785 to ptr
  %t787 = call fastcc i64%t786(i64 %t782, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t788 = call i64 @rt_set_car(i64 %t787, i64 %a2)
  ret i64 %t788
}

define fastcc i64 @"scheme.base:code_395"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t792 = icmp eq i64 %argc, 2
  br i1 %t792, label %argok206, label %arityerr205
arityerr205:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.67)
  unreachable
argok206:
  %t793 = load i64, ptr @"scheme.base:zero?"
  call void @rt_check_callable(i64 %t793)
  %t794 = and i64 %t793, -8
  %t795 = inttoptr i64 %t794 to ptr
  %t796 = load i64, ptr %t795
  %t797 = inttoptr i64 %t796 to ptr
  %t798 = call fastcc i64%t797(i64 %t793, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t799 = icmp ne i64 %t798, 1
  br i1 %t799, label %then207, label %else208
then207:
  ret i64 %a1
else208:
  %t800 = or i64 %a0, 8
  %t801 = and i64 %t800, 7
  %t802 = icmp eq i64 %t801, 0
  br i1 %t802, label %fixfast209, label %fixslow210
fixfast209:
  %t803 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t804 = extractvalue {i64, i1} %t803, 0
  %t805 = extractvalue {i64, i1} %t803, 1
  br i1 %t805, label %fixslow210, label %fixmerge211
fixslow210:
  %t806 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge211
fixmerge211:
  %t807 = phi i64 [ %t804, %fixfast209 ], [ %t806, %fixslow210 ]
  %t808 = and i64 %self, -8
  %t809 = inttoptr i64 %t808 to ptr
  %t810 = getelementptr i64, ptr %t809, i64 2
  %t811 = load i64, ptr %t810
  %t812 = call i64 @rt_cons(i64 %t811, i64 %a1)
  %t813 = musttail call fastcc i64 @"scheme.base:code_395"(i64 %self, i64 2, i64 %t807, i64 %t812, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t813
}

define fastcc i64 @"scheme.base:code:make-list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t814 = icmp sge i64 %argc, 1
  br i1 %t814, label %argok213, label %arityerr212
arityerr212:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.69)
  unreachable
argok213:
  %t815 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t815
  %t816 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t816
  %t817 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t817
  %t818 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t818
  %t819 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t819
  %t820 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t820
  %t821 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t821
  %t822 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t822
  %t823 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t824 = call i64 @rt_pair_p(i64 %t823)
  %t825 = icmp ne i64 %t824, 1
  br i1 %t825, label %then214, label %else215
then214:
  %t826 = call i64 @rt_car(i64 %t823)
  br label %merge216
else215:
  br label %merge216
merge216:
  %t827 = phi i64 [ %t826, %then214 ], [ 0, %else215 ]
  %t828 = call ptr @rt_alloc_words(i64 3)
  %t829 = ptrtoint ptr %t828 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_395" to i64), ptr %t828
  %t830 = or i64 %t829, 4
  %t831 = getelementptr i64, ptr %t828, i64 1
  store i64 %t830, ptr %t831
  %t832 = getelementptr i64, ptr %t828, i64 2
  store i64 %t827, ptr %t832
  %t833 = musttail call fastcc i64 @"scheme.base:code_395"(i64 %t830, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t833
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmake-list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t834 = call i64 @rt_pair_p(i64 2)
  %t835 = icmp ne i64 %t834, 1
  br i1 %t835, label %then217, label %else218
then217:
  %t836 = call i64 @rt_car(i64 2)
  br label %merge219
else218:
  br label %merge219
merge219:
  %t837 = phi i64 [ %t836, %then217 ], [ 0, %else218 ]
  %t838 = call ptr @rt_alloc_words(i64 3)
  %t839 = ptrtoint ptr %t838 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_395" to i64), ptr %t838
  %t840 = or i64 %t839, 4
  %t841 = getelementptr i64, ptr %t838, i64 1
  store i64 %t840, ptr %t841
  %t842 = getelementptr i64, ptr %t838, i64 2
  store i64 %t837, ptr %t842
  %t843 = musttail call fastcc i64 @"scheme.base:code_395"(i64 %t840, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t843
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cmake-list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t844 = icmp ne i64 257, 1
  br i1 %t844, label %then220, label %else221
then220:
  br label %merge222
else221:
  br label %merge222
merge222:
  %t845 = phi i64 [ %a1, %then220 ], [ 0, %else221 ]
  %t846 = call ptr @rt_alloc_words(i64 3)
  %t847 = ptrtoint ptr %t846 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_395" to i64), ptr %t846
  %t848 = or i64 %t847, 4
  %t849 = getelementptr i64, ptr %t846, i64 1
  store i64 %t848, ptr %t849
  %t850 = getelementptr i64, ptr %t846, i64 2
  store i64 %t845, ptr %t850
  %t851 = musttail call fastcc i64 @"scheme.base:code_395"(i64 %t848, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t851
}

define fastcc i64 @"scheme.base:code:%minmax-fold"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t855 = icmp eq i64 %argc, 4
  br i1 %t855, label %argok224, label %arityerr223
arityerr223:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.71)
  unreachable
argok224:
  %t856 = call i64 @rt_null_p(i64 %a1)
  %t857 = icmp ne i64 %t856, 1
  br i1 %t857, label %then225, label %else226
then225:
  %t858 = icmp ne i64 %a3, 1
  br i1 %t858, label %then227, label %else228
then227:
  %t859 = call i64 @rt_exact_to_inexact(i64 %a2)
  ret i64 %t859
else228:
  ret i64 %a2
else226:
  %t860 = call i64 @rt_cdr(i64 %a1)
  %t861 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t862 = and i64 %a0, -8
  %t863 = inttoptr i64 %t862 to ptr
  %t864 = load i64, ptr %t863
  %t865 = inttoptr i64 %t864 to ptr
  %t866 = call fastcc i64%t865(i64 %a0, i64 2, i64 %a2, i64 %t861, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t867 = icmp ne i64 %a3, 1
  br i1 %t867, label %then229, label %else230
then229:
  br label %merge231
else230:
  %t868 = call i64 @rt_car(i64 %a1)
  %t869 = call i64 @rt_inexact_p(i64 %t868)
  br label %merge231
merge231:
  %t870 = phi i64 [ 257, %then229 ], [ %t869, %else230 ]
  %t871 = load i64, ptr @"scheme.base:%minmax-fold"
  call void @rt_check_callable(i64 %t871)
  %t872 = and i64 %t871, -8
  %t873 = inttoptr i64 %t872 to ptr
  %t874 = load i64, ptr %t873
  %t875 = inttoptr i64 %t874 to ptr
  %t876 = musttail call fastcc i64 %t875(i64 %t871, i64 4, i64 %a0, i64 %t860, i64 %t866, i64 %t870, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t876
}

define fastcc i64 @"scheme.base:code:%minmax"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t880 = icmp eq i64 %argc, 3
  br i1 %t880, label %argok233, label %arityerr232
arityerr232:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.73)
  unreachable
argok233:
  %t881 = call i64 @rt_inexact_p(i64 %a1)
  %t882 = load i64, ptr @"scheme.base:%minmax-fold"
  call void @rt_check_callable(i64 %t882)
  %t883 = and i64 %t882, -8
  %t884 = inttoptr i64 %t883 to ptr
  %t885 = load i64, ptr %t884
  %t886 = inttoptr i64 %t885 to ptr
  %t887 = musttail call fastcc i64 %t886(i64 %t882, i64 4, i64 %a0, i64 %a2, i64 %a1, i64 %t881, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t887
}

define fastcc i64 @"scheme.base:code_413"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t891 = icmp eq i64 %argc, 2
  br i1 %t891, label %argok235, label %arityerr234
arityerr234:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok235:
  %t892 = or i64 %a0, %a1
  %t893 = and i64 %t892, 7
  %t894 = icmp eq i64 %t893, 0
  br i1 %t894, label %fixfast236, label %fixslow237
fixfast236:
  %t895 = icmp slt i64 %a0, %a1
  %t896 = select i1 %t895, i64 257, i64 1
  br label %fixmerge238
fixslow237:
  %t897 = call i64 @rt_lt(i64 %a0, i64 %a1)
  br label %fixmerge238
fixmerge238:
  %t898 = phi i64 [ %t896, %fixfast236 ], [ %t897, %fixslow237 ]
  %t899 = icmp ne i64 %t898, 1
  br i1 %t899, label %then239, label %else240
then239:
  ret i64 %a1
else240:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:max"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t900 = icmp sge i64 %argc, 1
  br i1 %t900, label %argok242, label %arityerr241
arityerr241:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.75)
  unreachable
argok242:
  %t901 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t901
  %t902 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t902
  %t903 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t903
  %t904 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t904
  %t905 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t905
  %t906 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t906
  %t907 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t907
  %t908 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t908
  %t909 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t910 = ptrtoint ptr @"clo.scheme.base:code_413" to i64
  %t911 = or i64 %t910, 4
  %t912 = load i64, ptr @"scheme.base:%minmax"
  call void @rt_check_callable(i64 %t912)
  %t913 = and i64 %t912, -8
  %t914 = inttoptr i64 %t913 to ptr
  %t915 = load i64, ptr %t914
  %t916 = inttoptr i64 %t915 to ptr
  %t917 = musttail call fastcc i64 %t916(i64 %t912, i64 3, i64 %t911, i64 %a0, i64 %t909, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t917
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmax"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t918 = ptrtoint ptr @"clo.scheme.base:code_413" to i64
  %t919 = or i64 %t918, 4
  %t920 = load i64, ptr @"scheme.base:%minmax"
  call void @rt_check_callable(i64 %t920)
  %t921 = and i64 %t920, -8
  %t922 = inttoptr i64 %t921 to ptr
  %t923 = load i64, ptr %t922
  %t924 = inttoptr i64 %t923 to ptr
  %t925 = musttail call fastcc i64 %t924(i64 %t920, i64 3, i64 %t919, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t925
}

define fastcc i64 @"scheme.base:code_422"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t929 = icmp eq i64 %argc, 2
  br i1 %t929, label %argok244, label %arityerr243
arityerr243:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok244:
  %t930 = or i64 %a1, %a0
  %t931 = and i64 %t930, 7
  %t932 = icmp eq i64 %t931, 0
  br i1 %t932, label %fixfast245, label %fixslow246
fixfast245:
  %t933 = icmp slt i64 %a1, %a0
  %t934 = select i1 %t933, i64 257, i64 1
  br label %fixmerge247
fixslow246:
  %t935 = call i64 @rt_lt(i64 %a1, i64 %a0)
  br label %fixmerge247
fixmerge247:
  %t936 = phi i64 [ %t934, %fixfast245 ], [ %t935, %fixslow246 ]
  %t937 = icmp ne i64 %t936, 1
  br i1 %t937, label %then248, label %else249
then248:
  ret i64 %a1
else249:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:min"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t938 = icmp sge i64 %argc, 1
  br i1 %t938, label %argok251, label %arityerr250
arityerr250:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.77)
  unreachable
argok251:
  %t939 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t939
  %t940 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t940
  %t941 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t941
  %t942 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t942
  %t943 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t943
  %t944 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t944
  %t945 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t945
  %t946 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t946
  %t947 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t948 = ptrtoint ptr @"clo.scheme.base:code_422" to i64
  %t949 = or i64 %t948, 4
  %t950 = load i64, ptr @"scheme.base:%minmax"
  call void @rt_check_callable(i64 %t950)
  %t951 = and i64 %t950, -8
  %t952 = inttoptr i64 %t951 to ptr
  %t953 = load i64, ptr %t952
  %t954 = inttoptr i64 %t953 to ptr
  %t955 = musttail call fastcc i64 %t954(i64 %t950, i64 3, i64 %t949, i64 %a0, i64 %t947, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t955
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmin"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t956 = ptrtoint ptr @"clo.scheme.base:code_422" to i64
  %t957 = or i64 %t956, 4
  %t958 = load i64, ptr @"scheme.base:%minmax"
  call void @rt_check_callable(i64 %t958)
  %t959 = and i64 %t958, -8
  %t960 = inttoptr i64 %t959 to ptr
  %t961 = load i64, ptr %t960
  %t962 = inttoptr i64 %t961 to ptr
  %t963 = musttail call fastcc i64 %t962(i64 %t958, i64 3, i64 %t957, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t963
}

define fastcc i64 @"scheme.base:code:complex?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t967 = icmp eq i64 %argc, 1
  br i1 %t967, label %argok253, label %arityerr252
arityerr252:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.79)
  unreachable
argok253:
  %t968 = call i64 @rt_number_p(i64 %a0)
  ret i64 %t968
}

define fastcc i64 @"scheme.base:code:exact-integer?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t972 = icmp eq i64 %argc, 1
  br i1 %t972, label %argok255, label %arityerr254
arityerr254:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.81)
  unreachable
argok255:
  %t973 = call i64 @rt_exact_p(i64 %a0)
  %t974 = icmp ne i64 %t973, 1
  br i1 %t974, label %then256, label %else257
then256:
  %t975 = call i64 @rt_integer_p(i64 %a0)
  ret i64 %t975
else257:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:rational?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t979 = icmp eq i64 %argc, 1
  br i1 %t979, label %argok259, label %arityerr258
arityerr258:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.83)
  unreachable
argok259:
  %t980 = call i64 @rt_number_p(i64 %a0)
  %t981 = icmp ne i64 %t980, 1
  br i1 %t981, label %then260, label %else261
then260:
  %t982 = call i64 @rt_finite_p(i64 %a0)
  ret i64 %t982
else261:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:positive?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t986 = icmp eq i64 %argc, 1
  br i1 %t986, label %argok263, label %arityerr262
arityerr262:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.85)
  unreachable
argok263:
  %t987 = or i64 0, %a0
  %t988 = and i64 %t987, 7
  %t989 = icmp eq i64 %t988, 0
  br i1 %t989, label %fixfast264, label %fixslow265
fixfast264:
  %t990 = icmp slt i64 0, %a0
  %t991 = select i1 %t990, i64 257, i64 1
  br label %fixmerge266
fixslow265:
  %t992 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge266
fixmerge266:
  %t993 = phi i64 [ %t991, %fixfast264 ], [ %t992, %fixslow265 ]
  ret i64 %t993
}

define fastcc i64 @"scheme.base:code:negative?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t997 = icmp eq i64 %argc, 1
  br i1 %t997, label %argok268, label %arityerr267
arityerr267:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.87)
  unreachable
argok268:
  %t998 = or i64 %a0, 0
  %t999 = and i64 %t998, 7
  %t1000 = icmp eq i64 %t999, 0
  br i1 %t1000, label %fixfast269, label %fixslow270
fixfast269:
  %t1001 = icmp slt i64 %a0, 0
  %t1002 = select i1 %t1001, i64 257, i64 1
  br label %fixmerge271
fixslow270:
  %t1003 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge271
fixmerge271:
  %t1004 = phi i64 [ %t1002, %fixfast269 ], [ %t1003, %fixslow270 ]
  ret i64 %t1004
}

define fastcc i64 @"scheme.base:code:even?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1008 = icmp eq i64 %argc, 1
  br i1 %t1008, label %argok273, label %arityerr272
arityerr272:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.89)
  unreachable
argok273:
  %t1009 = call i64 @rt_remainder(i64 %a0, i64 16)
  %t1010 = or i64 0, %t1009
  %t1011 = and i64 %t1010, 7
  %t1012 = icmp eq i64 %t1011, 0
  br i1 %t1012, label %fixfast274, label %fixslow275
fixfast274:
  %t1013 = icmp eq i64 0, %t1009
  %t1014 = select i1 %t1013, i64 257, i64 1
  br label %fixmerge276
fixslow275:
  %t1015 = call i64 @rt_num_eq(i64 0, i64 %t1009)
  br label %fixmerge276
fixmerge276:
  %t1016 = phi i64 [ %t1014, %fixfast274 ], [ %t1015, %fixslow275 ]
  ret i64 %t1016
}

define fastcc i64 @"scheme.base:code:odd?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1020 = icmp eq i64 %argc, 1
  br i1 %t1020, label %argok278, label %arityerr277
arityerr277:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.91)
  unreachable
argok278:
  %t1021 = call i64 @rt_remainder(i64 %a0, i64 16)
  %t1022 = or i64 0, %t1021
  %t1023 = and i64 %t1022, 7
  %t1024 = icmp eq i64 %t1023, 0
  br i1 %t1024, label %fixfast279, label %fixslow280
fixfast279:
  %t1025 = icmp eq i64 0, %t1021
  %t1026 = select i1 %t1025, i64 257, i64 1
  br label %fixmerge281
fixslow280:
  %t1027 = call i64 @rt_num_eq(i64 0, i64 %t1021)
  br label %fixmerge281
fixmerge281:
  %t1028 = phi i64 [ %t1026, %fixfast279 ], [ %t1027, %fixslow280 ]
  %t1029 = icmp ne i64 %t1028, 1
  br i1 %t1029, label %then282, label %else283
then282:
  ret i64 1
else283:
  ret i64 257
}

define fastcc i64 @"scheme.base:code:abs"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1033 = icmp eq i64 %argc, 1
  br i1 %t1033, label %argok285, label %arityerr284
arityerr284:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.93)
  unreachable
argok285:
  %t1034 = or i64 %a0, 0
  %t1035 = and i64 %t1034, 7
  %t1036 = icmp eq i64 %t1035, 0
  br i1 %t1036, label %fixfast286, label %fixslow287
fixfast286:
  %t1037 = icmp slt i64 %a0, 0
  %t1038 = select i1 %t1037, i64 257, i64 1
  br label %fixmerge288
fixslow287:
  %t1039 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge288
fixmerge288:
  %t1040 = phi i64 [ %t1038, %fixfast286 ], [ %t1039, %fixslow287 ]
  %t1041 = icmp ne i64 %t1040, 1
  br i1 %t1041, label %then289, label %else290
then289:
  %t1042 = or i64 0, %a0
  %t1043 = and i64 %t1042, 7
  %t1044 = icmp eq i64 %t1043, 0
  br i1 %t1044, label %fixfast291, label %fixslow292
fixfast291:
  %t1045 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t1046 = extractvalue {i64, i1} %t1045, 0
  %t1047 = extractvalue {i64, i1} %t1045, 1
  br i1 %t1047, label %fixslow292, label %fixmerge293
fixslow292:
  %t1048 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge293
fixmerge293:
  %t1049 = phi i64 [ %t1046, %fixfast291 ], [ %t1048, %fixslow292 ]
  ret i64 %t1049
else290:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:square"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1053 = icmp eq i64 %argc, 1
  br i1 %t1053, label %argok295, label %arityerr294
arityerr294:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.95)
  unreachable
argok295:
  %t1054 = or i64 %a0, %a0
  %t1055 = and i64 %t1054, 7
  %t1056 = icmp eq i64 %t1055, 0
  br i1 %t1056, label %fixfast296, label %fixslow297
fixfast296:
  %t1057 = ashr i64 %a0, 3
  %t1058 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1057, i64 %a0)
  %t1059 = extractvalue {i64, i1} %t1058, 0
  %t1060 = extractvalue {i64, i1} %t1058, 1
  br i1 %t1060, label %fixslow297, label %fixmerge298
fixslow297:
  %t1061 = call i64 @rt_mul(i64 %a0, i64 %a0)
  br label %fixmerge298
fixmerge298:
  %t1062 = phi i64 [ %t1059, %fixfast296 ], [ %t1061, %fixslow297 ]
  ret i64 %t1062
}

define fastcc i64 @"scheme.base:code:%gcd2"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1066 = icmp eq i64 %argc, 2
  br i1 %t1066, label %argok300, label %arityerr299
arityerr299:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.97)
  unreachable
argok300:
  %t1067 = or i64 %a1, 0
  %t1068 = and i64 %t1067, 7
  %t1069 = icmp eq i64 %t1068, 0
  br i1 %t1069, label %fixfast301, label %fixslow302
fixfast301:
  %t1070 = icmp eq i64 %a1, 0
  %t1071 = select i1 %t1070, i64 257, i64 1
  br label %fixmerge303
fixslow302:
  %t1072 = call i64 @rt_num_eq(i64 %a1, i64 0)
  br label %fixmerge303
fixmerge303:
  %t1073 = phi i64 [ %t1071, %fixfast301 ], [ %t1072, %fixslow302 ]
  %t1074 = icmp ne i64 %t1073, 1
  br i1 %t1074, label %then304, label %else305
then304:
  ret i64 %a0
else305:
  %t1075 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  %t1076 = load i64, ptr @"scheme.base:%gcd2"
  call void @rt_check_callable(i64 %t1076)
  %t1077 = and i64 %t1076, -8
  %t1078 = inttoptr i64 %t1077 to ptr
  %t1079 = load i64, ptr %t1078
  %t1080 = inttoptr i64 %t1079 to ptr
  %t1081 = musttail call fastcc i64 %t1080(i64 %t1076, i64 2, i64 %a1, i64 %t1075, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1081
}

define fastcc i64 @"scheme.base:code:%gcd-fold"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1085 = icmp eq i64 %argc, 2
  br i1 %t1085, label %argok307, label %arityerr306
arityerr306:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.99)
  unreachable
argok307:
  %t1086 = call i64 @rt_null_p(i64 %a0)
  %t1087 = icmp ne i64 %t1086, 1
  br i1 %t1087, label %then308, label %else309
then308:
  ret i64 %a1
else309:
  %t1088 = call i64 @rt_cdr(i64 %a0)
  %t1089 = call i64 @rt_car(i64 %a0)
  %t1090 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t1090)
  %t1091 = and i64 %t1090, -8
  %t1092 = inttoptr i64 %t1091 to ptr
  %t1093 = load i64, ptr %t1092
  %t1094 = inttoptr i64 %t1093 to ptr
  %t1095 = call fastcc i64%t1094(i64 %t1090, i64 1, i64 %t1089, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1096 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t1096)
  %t1097 = and i64 %t1096, -8
  %t1098 = inttoptr i64 %t1097 to ptr
  %t1099 = load i64, ptr %t1098
  %t1100 = inttoptr i64 %t1099 to ptr
  %t1101 = call fastcc i64%t1100(i64 %t1096, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1102 = load i64, ptr @"scheme.base:%gcd2"
  call void @rt_check_callable(i64 %t1102)
  %t1103 = and i64 %t1102, -8
  %t1104 = inttoptr i64 %t1103 to ptr
  %t1105 = load i64, ptr %t1104
  %t1106 = inttoptr i64 %t1105 to ptr
  %t1107 = call fastcc i64%t1106(i64 %t1102, i64 2, i64 %t1095, i64 %t1101, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1108 = load i64, ptr @"scheme.base:%gcd-fold"
  call void @rt_check_callable(i64 %t1108)
  %t1109 = and i64 %t1108, -8
  %t1110 = inttoptr i64 %t1109 to ptr
  %t1111 = load i64, ptr %t1110
  %t1112 = inttoptr i64 %t1111 to ptr
  %t1113 = musttail call fastcc i64 %t1112(i64 %t1108, i64 2, i64 %t1088, i64 %t1107, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1113
}

define fastcc i64 @"scheme.base:code:%lcm-fold"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1117 = icmp eq i64 %argc, 2
  br i1 %t1117, label %argok311, label %arityerr310
arityerr310:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.101)
  unreachable
argok311:
  %t1118 = call i64 @rt_null_p(i64 %a0)
  %t1119 = icmp ne i64 %t1118, 1
  br i1 %t1119, label %then312, label %else313
then312:
  ret i64 %a1
else313:
  %t1120 = call i64 @rt_car(i64 %a0)
  %t1121 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t1121)
  %t1122 = and i64 %t1121, -8
  %t1123 = inttoptr i64 %t1122 to ptr
  %t1124 = load i64, ptr %t1123
  %t1125 = inttoptr i64 %t1124 to ptr
  %t1126 = call fastcc i64%t1125(i64 %t1121, i64 1, i64 %t1120, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1127 = or i64 %t1126, 0
  %t1128 = and i64 %t1127, 7
  %t1129 = icmp eq i64 %t1128, 0
  br i1 %t1129, label %fixfast314, label %fixslow315
fixfast314:
  %t1130 = icmp eq i64 %t1126, 0
  %t1131 = select i1 %t1130, i64 257, i64 1
  br label %fixmerge316
fixslow315:
  %t1132 = call i64 @rt_num_eq(i64 %t1126, i64 0)
  br label %fixmerge316
fixmerge316:
  %t1133 = phi i64 [ %t1131, %fixfast314 ], [ %t1132, %fixslow315 ]
  %t1134 = icmp ne i64 %t1133, 1
  br i1 %t1134, label %then317, label %else318
then317:
  ret i64 0
else318:
  %t1135 = call i64 @rt_cdr(i64 %a0)
  %t1136 = or i64 %a1, %t1126
  %t1137 = and i64 %t1136, 7
  %t1138 = icmp eq i64 %t1137, 0
  br i1 %t1138, label %fixfast319, label %fixslow320
fixfast319:
  %t1139 = ashr i64 %a1, 3
  %t1140 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1139, i64 %t1126)
  %t1141 = extractvalue {i64, i1} %t1140, 0
  %t1142 = extractvalue {i64, i1} %t1140, 1
  br i1 %t1142, label %fixslow320, label %fixmerge321
fixslow320:
  %t1143 = call i64 @rt_mul(i64 %a1, i64 %t1126)
  br label %fixmerge321
fixmerge321:
  %t1144 = phi i64 [ %t1141, %fixfast319 ], [ %t1143, %fixslow320 ]
  %t1145 = load i64, ptr @"scheme.base:%gcd2"
  call void @rt_check_callable(i64 %t1145)
  %t1146 = and i64 %t1145, -8
  %t1147 = inttoptr i64 %t1146 to ptr
  %t1148 = load i64, ptr %t1147
  %t1149 = inttoptr i64 %t1148 to ptr
  %t1150 = call fastcc i64%t1149(i64 %t1145, i64 2, i64 %a1, i64 %t1126, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1151 = call i64 @rt_quotient(i64 %t1144, i64 %t1150)
  %t1152 = load i64, ptr @"scheme.base:%lcm-fold"
  call void @rt_check_callable(i64 %t1152)
  %t1153 = and i64 %t1152, -8
  %t1154 = inttoptr i64 %t1153 to ptr
  %t1155 = load i64, ptr %t1154
  %t1156 = inttoptr i64 %t1155 to ptr
  %t1157 = musttail call fastcc i64 %t1156(i64 %t1152, i64 2, i64 %t1135, i64 %t1151, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1157
}

define fastcc i64 @"scheme.base:code:gcd"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1161 = icmp sge i64 %argc, 0
  br i1 %t1161, label %argok323, label %arityerr322
arityerr322:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.103)
  unreachable
argok323:
  %t1162 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1162
  %t1163 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1163
  %t1164 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1164
  %t1165 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1165
  %t1166 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1166
  %t1167 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1167
  %t1168 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1168
  %t1169 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1169
  %t1170 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t1171 = load i64, ptr @"scheme.base:%gcd-fold"
  call void @rt_check_callable(i64 %t1171)
  %t1172 = and i64 %t1171, -8
  %t1173 = inttoptr i64 %t1172 to ptr
  %t1174 = load i64, ptr %t1173
  %t1175 = inttoptr i64 %t1174 to ptr
  %t1176 = musttail call fastcc i64 %t1175(i64 %t1171, i64 2, i64 %t1170, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1176
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cgcd"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1177 = load i64, ptr @"scheme.base:%gcd-fold"
  call void @rt_check_callable(i64 %t1177)
  %t1178 = and i64 %t1177, -8
  %t1179 = inttoptr i64 %t1178 to ptr
  %t1180 = load i64, ptr %t1179
  %t1181 = inttoptr i64 %t1180 to ptr
  %t1182 = musttail call fastcc i64 %t1181(i64 %t1177, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1182
}

define fastcc i64 @"scheme.base:code:lcm"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1186 = icmp sge i64 %argc, 0
  br i1 %t1186, label %argok325, label %arityerr324
arityerr324:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.105)
  unreachable
argok325:
  %t1187 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1187
  %t1188 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1188
  %t1189 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1189
  %t1190 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1190
  %t1191 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1191
  %t1192 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1192
  %t1193 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1193
  %t1194 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1194
  %t1195 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t1196 = load i64, ptr @"scheme.base:%lcm-fold"
  call void @rt_check_callable(i64 %t1196)
  %t1197 = and i64 %t1196, -8
  %t1198 = inttoptr i64 %t1197 to ptr
  %t1199 = load i64, ptr %t1198
  %t1200 = inttoptr i64 %t1199 to ptr
  %t1201 = musttail call fastcc i64 %t1200(i64 %t1196, i64 2, i64 %t1195, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1201
}

define fastcc i64 @"min-entry:$scheme.base$ccode$clcm"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1202 = load i64, ptr @"scheme.base:%lcm-fold"
  call void @rt_check_callable(i64 %t1202)
  %t1203 = and i64 %t1202, -8
  %t1204 = inttoptr i64 %t1203 to ptr
  %t1205 = load i64, ptr %t1204
  %t1206 = inttoptr i64 %t1205 to ptr
  %t1207 = musttail call fastcc i64 %t1206(i64 %t1202, i64 2, i64 2, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1207
}

define fastcc i64 @"scheme.base:code:%expt-exact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1211 = icmp eq i64 %argc, 3
  br i1 %t1211, label %argok327, label %arityerr326
arityerr326:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.107)
  unreachable
argok327:
  %t1212 = or i64 %a1, 0
  %t1213 = and i64 %t1212, 7
  %t1214 = icmp eq i64 %t1213, 0
  br i1 %t1214, label %fixfast328, label %fixslow329
fixfast328:
  %t1215 = icmp eq i64 %a1, 0
  %t1216 = select i1 %t1215, i64 257, i64 1
  br label %fixmerge330
fixslow329:
  %t1217 = call i64 @rt_num_eq(i64 %a1, i64 0)
  br label %fixmerge330
fixmerge330:
  %t1218 = phi i64 [ %t1216, %fixfast328 ], [ %t1217, %fixslow329 ]
  %t1219 = icmp ne i64 %t1218, 1
  br i1 %t1219, label %then331, label %else332
then331:
  ret i64 %a2
else332:
  %t1220 = load i64, ptr @"scheme.base:odd?"
  call void @rt_check_callable(i64 %t1220)
  %t1221 = and i64 %t1220, -8
  %t1222 = inttoptr i64 %t1221 to ptr
  %t1223 = load i64, ptr %t1222
  %t1224 = inttoptr i64 %t1223 to ptr
  %t1225 = call fastcc i64%t1224(i64 %t1220, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1226 = icmp ne i64 %t1225, 1
  br i1 %t1226, label %then333, label %else334
then333:
  %t1227 = or i64 %a2, %a0
  %t1228 = and i64 %t1227, 7
  %t1229 = icmp eq i64 %t1228, 0
  br i1 %t1229, label %fixfast336, label %fixslow337
fixfast336:
  %t1230 = ashr i64 %a2, 3
  %t1231 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1230, i64 %a0)
  %t1232 = extractvalue {i64, i1} %t1231, 0
  %t1233 = extractvalue {i64, i1} %t1231, 1
  br i1 %t1233, label %fixslow337, label %fixmerge338
fixslow337:
  %t1234 = call i64 @rt_mul(i64 %a2, i64 %a0)
  br label %fixmerge338
fixmerge338:
  %t1235 = phi i64 [ %t1232, %fixfast336 ], [ %t1234, %fixslow337 ]
  br label %merge335
else334:
  br label %merge335
merge335:
  %t1236 = phi i64 [ %t1235, %fixmerge338 ], [ %a2, %else334 ]
  %t1237 = call i64 @rt_quotient(i64 %a1, i64 16)
  %t1238 = or i64 %t1237, 0
  %t1239 = and i64 %t1238, 7
  %t1240 = icmp eq i64 %t1239, 0
  br i1 %t1240, label %fixfast339, label %fixslow340
fixfast339:
  %t1241 = icmp eq i64 %t1237, 0
  %t1242 = select i1 %t1241, i64 257, i64 1
  br label %fixmerge341
fixslow340:
  %t1243 = call i64 @rt_num_eq(i64 %t1237, i64 0)
  br label %fixmerge341
fixmerge341:
  %t1244 = phi i64 [ %t1242, %fixfast339 ], [ %t1243, %fixslow340 ]
  %t1245 = icmp ne i64 %t1244, 1
  br i1 %t1245, label %then342, label %else343
then342:
  ret i64 %t1236
else343:
  %t1246 = or i64 %a0, %a0
  %t1247 = and i64 %t1246, 7
  %t1248 = icmp eq i64 %t1247, 0
  br i1 %t1248, label %fixfast344, label %fixslow345
fixfast344:
  %t1249 = ashr i64 %a0, 3
  %t1250 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1249, i64 %a0)
  %t1251 = extractvalue {i64, i1} %t1250, 0
  %t1252 = extractvalue {i64, i1} %t1250, 1
  br i1 %t1252, label %fixslow345, label %fixmerge346
fixslow345:
  %t1253 = call i64 @rt_mul(i64 %a0, i64 %a0)
  br label %fixmerge346
fixmerge346:
  %t1254 = phi i64 [ %t1251, %fixfast344 ], [ %t1253, %fixslow345 ]
  %t1255 = load i64, ptr @"scheme.base:%expt-exact"
  call void @rt_check_callable(i64 %t1255)
  %t1256 = and i64 %t1255, -8
  %t1257 = inttoptr i64 %t1256 to ptr
  %t1258 = load i64, ptr %t1257
  %t1259 = inttoptr i64 %t1258 to ptr
  %t1260 = musttail call fastcc i64 %t1259(i64 %t1255, i64 3, i64 %t1254, i64 %t1237, i64 %t1236, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1260
}

define fastcc i64 @"scheme.base:code:expt"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1264 = icmp eq i64 %argc, 2
  br i1 %t1264, label %argok348, label %arityerr347
arityerr347:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.109)
  unreachable
argok348:
  %t1265 = call i64 @rt_exact_p(i64 %a1)
  %t1266 = icmp ne i64 %t1265, 1
  br i1 %t1266, label %then349, label %else350
then349:
  %t1267 = or i64 %a1, 0
  %t1268 = and i64 %t1267, 7
  %t1269 = icmp eq i64 %t1268, 0
  br i1 %t1269, label %fixfast351, label %fixslow352
fixfast351:
  %t1270 = icmp slt i64 %a1, 0
  %t1271 = select i1 %t1270, i64 257, i64 1
  br label %fixmerge353
fixslow352:
  %t1272 = call i64 @rt_lt(i64 %a1, i64 0)
  br label %fixmerge353
fixmerge353:
  %t1273 = phi i64 [ %t1271, %fixfast351 ], [ %t1272, %fixslow352 ]
  %t1274 = icmp ne i64 %t1273, 1
  br i1 %t1274, label %then354, label %else355
then354:
  %t1275 = call i64 @rt_pow(i64 %a0, i64 %a1)
  ret i64 %t1275
else355:
  %t1276 = call i64 @rt_exact_p(i64 %a0)
  %t1277 = icmp ne i64 %t1276, 1
  br i1 %t1277, label %then356, label %else357
then356:
  %t1278 = load i64, ptr @"scheme.base:%expt-exact"
  call void @rt_check_callable(i64 %t1278)
  %t1279 = and i64 %t1278, -8
  %t1280 = inttoptr i64 %t1279 to ptr
  %t1281 = load i64, ptr %t1280
  %t1282 = inttoptr i64 %t1281 to ptr
  %t1283 = musttail call fastcc i64 %t1282(i64 %t1278, i64 3, i64 %a0, i64 %a1, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1283
else357:
  %t1284 = ptrtoint ptr @.flo.110 to i64
  %t1285 = or i64 %t1284, 7
  %t1286 = load i64, ptr @"scheme.base:%expt-exact"
  call void @rt_check_callable(i64 %t1286)
  %t1287 = and i64 %t1286, -8
  %t1288 = inttoptr i64 %t1287 to ptr
  %t1289 = load i64, ptr %t1288
  %t1290 = inttoptr i64 %t1289 to ptr
  %t1291 = musttail call fastcc i64 %t1290(i64 %t1286, i64 3, i64 %a0, i64 %a1, i64 %t1285, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1291
else350:
  %t1292 = call i64 @rt_pow(i64 %a0, i64 %a1)
  ret i64 %t1292
}

define fastcc i64 @"scheme.base:code:%isqrt-loop"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1296 = icmp eq i64 %argc, 2
  br i1 %t1296, label %argok359, label %arityerr358
arityerr358:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.112)
  unreachable
argok359:
  %t1297 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  %t1298 = or i64 %a1, %t1297
  %t1299 = and i64 %t1298, 7
  %t1300 = icmp eq i64 %t1299, 0
  br i1 %t1300, label %fixfast360, label %fixslow361
fixfast360:
  %t1301 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t1297)
  %t1302 = extractvalue {i64, i1} %t1301, 0
  %t1303 = extractvalue {i64, i1} %t1301, 1
  br i1 %t1303, label %fixslow361, label %fixmerge362
fixslow361:
  %t1304 = call i64 @rt_add(i64 %a1, i64 %t1297)
  br label %fixmerge362
fixmerge362:
  %t1305 = phi i64 [ %t1302, %fixfast360 ], [ %t1304, %fixslow361 ]
  %t1306 = call i64 @rt_quotient(i64 %t1305, i64 16)
  %t1307 = or i64 %t1306, %a1
  %t1308 = and i64 %t1307, 7
  %t1309 = icmp eq i64 %t1308, 0
  br i1 %t1309, label %fixfast363, label %fixslow364
fixfast363:
  %t1310 = icmp slt i64 %t1306, %a1
  %t1311 = select i1 %t1310, i64 257, i64 1
  br label %fixmerge365
fixslow364:
  %t1312 = call i64 @rt_lt(i64 %t1306, i64 %a1)
  br label %fixmerge365
fixmerge365:
  %t1313 = phi i64 [ %t1311, %fixfast363 ], [ %t1312, %fixslow364 ]
  %t1314 = icmp ne i64 %t1313, 1
  br i1 %t1314, label %then366, label %else367
then366:
  %t1315 = load i64, ptr @"scheme.base:%isqrt-loop"
  call void @rt_check_callable(i64 %t1315)
  %t1316 = and i64 %t1315, -8
  %t1317 = inttoptr i64 %t1316 to ptr
  %t1318 = load i64, ptr %t1317
  %t1319 = inttoptr i64 %t1318 to ptr
  %t1320 = musttail call fastcc i64 %t1319(i64 %t1315, i64 2, i64 %a0, i64 %t1306, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1320
else367:
  ret i64 %a1
}

define fastcc i64 @"scheme.base:code:%isqrt"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1324 = icmp eq i64 %argc, 1
  br i1 %t1324, label %argok369, label %arityerr368
arityerr368:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.114)
  unreachable
argok369:
  %t1325 = or i64 %a0, 0
  %t1326 = and i64 %t1325, 7
  %t1327 = icmp eq i64 %t1326, 0
  br i1 %t1327, label %fixfast370, label %fixslow371
fixfast370:
  %t1328 = icmp eq i64 %a0, 0
  %t1329 = select i1 %t1328, i64 257, i64 1
  br label %fixmerge372
fixslow371:
  %t1330 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge372
fixmerge372:
  %t1331 = phi i64 [ %t1329, %fixfast370 ], [ %t1330, %fixslow371 ]
  %t1332 = icmp ne i64 %t1331, 1
  br i1 %t1332, label %then373, label %else374
then373:
  ret i64 0
else374:
  %t1333 = load i64, ptr @"scheme.base:%isqrt-loop"
  call void @rt_check_callable(i64 %t1333)
  %t1334 = and i64 %t1333, -8
  %t1335 = inttoptr i64 %t1334 to ptr
  %t1336 = load i64, ptr %t1335
  %t1337 = inttoptr i64 %t1336 to ptr
  %t1338 = musttail call fastcc i64 %t1337(i64 %t1333, i64 2, i64 %a0, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1338
}

define fastcc i64 @"scheme.base:code:exact-integer-sqrt"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1342 = icmp eq i64 %argc, 1
  br i1 %t1342, label %argok376, label %arityerr375
arityerr375:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.116)
  unreachable
argok376:
  %t1343 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t1343)
  %t1344 = and i64 %t1343, -8
  %t1345 = inttoptr i64 %t1344 to ptr
  %t1346 = load i64, ptr %t1345
  %t1347 = inttoptr i64 %t1346 to ptr
  %t1348 = call fastcc i64%t1347(i64 %t1343, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1349 = icmp ne i64 %t1348, 1
  br i1 %t1349, label %then377, label %else378
then377:
  %t1350 = or i64 0, %a0
  %t1351 = and i64 %t1350, 7
  %t1352 = icmp eq i64 %t1351, 0
  br i1 %t1352, label %fixfast380, label %fixslow381
fixfast380:
  %t1353 = icmp slt i64 0, %a0
  %t1354 = select i1 %t1353, i64 257, i64 1
  br label %fixmerge382
fixslow381:
  %t1355 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge382
fixmerge382:
  %t1356 = phi i64 [ %t1354, %fixfast380 ], [ %t1355, %fixslow381 ]
  %t1357 = icmp ne i64 %t1356, 1
  br i1 %t1357, label %then383, label %else384
then383:
  br label %merge385
else384:
  %t1358 = or i64 %a0, 0
  %t1359 = and i64 %t1358, 7
  %t1360 = icmp eq i64 %t1359, 0
  br i1 %t1360, label %fixfast386, label %fixslow387
fixfast386:
  %t1361 = icmp eq i64 %a0, 0
  %t1362 = select i1 %t1361, i64 257, i64 1
  br label %fixmerge388
fixslow387:
  %t1363 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge388
fixmerge388:
  %t1364 = phi i64 [ %t1362, %fixfast386 ], [ %t1363, %fixslow387 ]
  br label %merge385
merge385:
  %t1365 = phi i64 [ 257, %then383 ], [ %t1364, %fixmerge388 ]
  br label %merge379
else378:
  br label %merge379
merge379:
  %t1366 = phi i64 [ %t1365, %merge385 ], [ 1, %else378 ]
  %t1367 = icmp ne i64 %t1366, 1
  br i1 %t1367, label %then389, label %else390
then389:
  %t1368 = load i64, ptr @"scheme.base:%isqrt"
  call void @rt_check_callable(i64 %t1368)
  %t1369 = and i64 %t1368, -8
  %t1370 = inttoptr i64 %t1369 to ptr
  %t1371 = load i64, ptr %t1370
  %t1372 = inttoptr i64 %t1371 to ptr
  %t1373 = call fastcc i64%t1372(i64 %t1368, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1374 = or i64 %t1373, %t1373
  %t1375 = and i64 %t1374, 7
  %t1376 = icmp eq i64 %t1375, 0
  br i1 %t1376, label %fixfast391, label %fixslow392
fixfast391:
  %t1377 = ashr i64 %t1373, 3
  %t1378 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1377, i64 %t1373)
  %t1379 = extractvalue {i64, i1} %t1378, 0
  %t1380 = extractvalue {i64, i1} %t1378, 1
  br i1 %t1380, label %fixslow392, label %fixmerge393
fixslow392:
  %t1381 = call i64 @rt_mul(i64 %t1373, i64 %t1373)
  br label %fixmerge393
fixmerge393:
  %t1382 = phi i64 [ %t1379, %fixfast391 ], [ %t1381, %fixslow392 ]
  %t1383 = or i64 %a0, %t1382
  %t1384 = and i64 %t1383, 7
  %t1385 = icmp eq i64 %t1384, 0
  br i1 %t1385, label %fixfast394, label %fixslow395
fixfast394:
  %t1386 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t1382)
  %t1387 = extractvalue {i64, i1} %t1386, 0
  %t1388 = extractvalue {i64, i1} %t1386, 1
  br i1 %t1388, label %fixslow395, label %fixmerge396
fixslow395:
  %t1389 = call i64 @rt_sub(i64 %a0, i64 %t1382)
  br label %fixmerge396
fixmerge396:
  %t1390 = phi i64 [ %t1387, %fixfast394 ], [ %t1389, %fixslow395 ]
  %t1391 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t1391)
  %t1392 = and i64 %t1391, -8
  %t1393 = inttoptr i64 %t1392 to ptr
  %t1394 = load i64, ptr %t1393
  %t1395 = inttoptr i64 %t1394 to ptr
  %t1396 = musttail call fastcc i64 %t1395(i64 %t1391, i64 2, i64 %t1373, i64 %t1390, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1396
else390:
  %t1397 = ptrtoint ptr @.str.obj.118 to i64
  %t1398 = or i64 %t1397, 7
  %t1399 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1399)
  %t1400 = and i64 %t1399, -8
  %t1401 = inttoptr i64 %t1400 to ptr
  %t1402 = load i64, ptr %t1401
  %t1403 = inttoptr i64 %t1402 to ptr
  %t1404 = musttail call fastcc i64 %t1403(i64 %t1399, i64 2, i64 %t1398, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1404
}

define fastcc i64 @"scheme.base:code:floor"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1408 = icmp eq i64 %argc, 1
  br i1 %t1408, label %argok398, label %arityerr397
arityerr397:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.120)
  unreachable
argok398:
  %t1409 = call i64 @rt_exact_p(i64 %a0)
  %t1410 = icmp ne i64 %t1409, 1
  br i1 %t1410, label %then399, label %else400
then399:
  ret i64 %a0
else400:
  %t1411 = call i64 @rt_flo_floor(i64 %a0)
  ret i64 %t1411
}

define fastcc i64 @"scheme.base:code:ceiling"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1415 = icmp eq i64 %argc, 1
  br i1 %t1415, label %argok402, label %arityerr401
arityerr401:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.122)
  unreachable
argok402:
  %t1416 = call i64 @rt_exact_p(i64 %a0)
  %t1417 = icmp ne i64 %t1416, 1
  br i1 %t1417, label %then403, label %else404
then403:
  ret i64 %a0
else404:
  %t1418 = call i64 @rt_flo_ceiling(i64 %a0)
  ret i64 %t1418
}

define fastcc i64 @"scheme.base:code:truncate"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1422 = icmp eq i64 %argc, 1
  br i1 %t1422, label %argok406, label %arityerr405
arityerr405:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.124)
  unreachable
argok406:
  %t1423 = call i64 @rt_exact_p(i64 %a0)
  %t1424 = icmp ne i64 %t1423, 1
  br i1 %t1424, label %then407, label %else408
then407:
  ret i64 %a0
else408:
  %t1425 = call i64 @rt_flo_truncate(i64 %a0)
  ret i64 %t1425
}

define fastcc i64 @"scheme.base:code:round"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1429 = icmp eq i64 %argc, 1
  br i1 %t1429, label %argok410, label %arityerr409
arityerr409:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.126)
  unreachable
argok410:
  %t1430 = call i64 @rt_exact_p(i64 %a0)
  %t1431 = icmp ne i64 %t1430, 1
  br i1 %t1431, label %then411, label %else412
then411:
  ret i64 %a0
else412:
  %t1432 = call i64 @rt_flo_round(i64 %a0)
  ret i64 %t1432
}

define fastcc i64 @"scheme.base:code:truncate-quotient"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1436 = icmp eq i64 %argc, 2
  br i1 %t1436, label %argok414, label %arityerr413
arityerr413:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.128)
  unreachable
argok414:
  %t1437 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  ret i64 %t1437
}

define fastcc i64 @"scheme.base:code:truncate-remainder"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1441 = icmp eq i64 %argc, 2
  br i1 %t1441, label %argok416, label %arityerr415
arityerr415:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.130)
  unreachable
argok416:
  %t1442 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  ret i64 %t1442
}

define fastcc i64 @"scheme.base:code:floor-remainder"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1446 = icmp eq i64 %argc, 2
  br i1 %t1446, label %argok418, label %arityerr417
arityerr417:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.132)
  unreachable
argok418:
  %t1447 = call i64 @rt_modulo(i64 %a0, i64 %a1)
  ret i64 %t1447
}

define fastcc i64 @"scheme.base:code:floor-quotient"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1451 = icmp eq i64 %argc, 2
  br i1 %t1451, label %argok420, label %arityerr419
arityerr419:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.134)
  unreachable
argok420:
  %t1452 = call i64 @rt_modulo(i64 %a0, i64 %a1)
  %t1453 = or i64 %a0, %t1452
  %t1454 = and i64 %t1453, 7
  %t1455 = icmp eq i64 %t1454, 0
  br i1 %t1455, label %fixfast421, label %fixslow422
fixfast421:
  %t1456 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t1452)
  %t1457 = extractvalue {i64, i1} %t1456, 0
  %t1458 = extractvalue {i64, i1} %t1456, 1
  br i1 %t1458, label %fixslow422, label %fixmerge423
fixslow422:
  %t1459 = call i64 @rt_sub(i64 %a0, i64 %t1452)
  br label %fixmerge423
fixmerge423:
  %t1460 = phi i64 [ %t1457, %fixfast421 ], [ %t1459, %fixslow422 ]
  %t1461 = call i64 @rt_quotient(i64 %t1460, i64 %a1)
  ret i64 %t1461
}

define fastcc i64 @"scheme.base:code:truncate/"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1465 = icmp eq i64 %argc, 2
  br i1 %t1465, label %argok425, label %arityerr424
arityerr424:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.136)
  unreachable
argok425:
  %t1466 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  %t1467 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  %t1468 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t1468)
  %t1469 = and i64 %t1468, -8
  %t1470 = inttoptr i64 %t1469 to ptr
  %t1471 = load i64, ptr %t1470
  %t1472 = inttoptr i64 %t1471 to ptr
  %t1473 = musttail call fastcc i64 %t1472(i64 %t1468, i64 2, i64 %t1466, i64 %t1467, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1473
}

define fastcc i64 @"scheme.base:code:floor/"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1477 = icmp eq i64 %argc, 2
  br i1 %t1477, label %argok427, label %arityerr426
arityerr426:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.138)
  unreachable
argok427:
  %t1478 = load i64, ptr @"scheme.base:floor-quotient"
  call void @rt_check_callable(i64 %t1478)
  %t1479 = and i64 %t1478, -8
  %t1480 = inttoptr i64 %t1479 to ptr
  %t1481 = load i64, ptr %t1480
  %t1482 = inttoptr i64 %t1481 to ptr
  %t1483 = call fastcc i64%t1482(i64 %t1478, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1484 = call i64 @rt_modulo(i64 %a0, i64 %a1)
  %t1485 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t1485)
  %t1486 = and i64 %t1485, -8
  %t1487 = inttoptr i64 %t1486 to ptr
  %t1488 = load i64, ptr %t1487
  %t1489 = inttoptr i64 %t1488 to ptr
  %t1490 = musttail call fastcc i64 %t1489(i64 %t1485, i64 2, i64 %t1483, i64 %t1484, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1490
}

define fastcc i64 @"scheme.base:code:numerator"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1494 = icmp eq i64 %argc, 1
  br i1 %t1494, label %argok429, label %arityerr428
arityerr428:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.140)
  unreachable
argok429:
  %t1495 = call i64 @rt_integer_p(i64 %a0)
  %t1496 = icmp ne i64 %t1495, 1
  br i1 %t1496, label %then430, label %else431
then430:
  ret i64 %a0
else431:
  %t1497 = ptrtoint ptr @.str.obj.142 to i64
  %t1498 = or i64 %t1497, 7
  %t1499 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1499)
  %t1500 = and i64 %t1499, -8
  %t1501 = inttoptr i64 %t1500 to ptr
  %t1502 = load i64, ptr %t1501
  %t1503 = inttoptr i64 %t1502 to ptr
  %t1504 = musttail call fastcc i64 %t1503(i64 %t1499, i64 2, i64 %t1498, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1504
}

define fastcc i64 @"scheme.base:code:denominator"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1508 = icmp eq i64 %argc, 1
  br i1 %t1508, label %argok433, label %arityerr432
arityerr432:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.144)
  unreachable
argok433:
  %t1509 = call i64 @rt_integer_p(i64 %a0)
  %t1510 = icmp ne i64 %t1509, 1
  br i1 %t1510, label %then434, label %else435
then434:
  %t1511 = call i64 @rt_exact_p(i64 %a0)
  %t1512 = icmp ne i64 %t1511, 1
  br i1 %t1512, label %then436, label %else437
then436:
  ret i64 8
else437:
  %t1513 = ptrtoint ptr @.flo.110 to i64
  %t1514 = or i64 %t1513, 7
  ret i64 %t1514
else435:
  %t1515 = ptrtoint ptr @.str.obj.146 to i64
  %t1516 = or i64 %t1515, 7
  %t1517 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1517)
  %t1518 = and i64 %t1517, -8
  %t1519 = inttoptr i64 %t1518 to ptr
  %t1520 = load i64, ptr %t1519
  %t1521 = inttoptr i64 %t1520 to ptr
  %t1522 = musttail call fastcc i64 %t1521(i64 %t1517, i64 2, i64 %t1516, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1522
}

define fastcc i64 @"scheme.base:code:inexact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1526 = icmp eq i64 %argc, 1
  br i1 %t1526, label %argok439, label %arityerr438
arityerr438:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.148)
  unreachable
argok439:
  %t1527 = call i64 @rt_exact_to_inexact(i64 %a0)
  ret i64 %t1527
}

define fastcc i64 @"scheme.base:code:exact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1531 = icmp eq i64 %argc, 1
  br i1 %t1531, label %argok441, label %arityerr440
arityerr440:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.150)
  unreachable
argok441:
  %t1532 = call i64 @rt_inexact_to_exact(i64 %a0)
  ret i64 %t1532
}

define fastcc i64 @"scheme.base:code:string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1536 = icmp sge i64 %argc, 0
  br i1 %t1536, label %argok443, label %arityerr442
arityerr442:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.152)
  unreachable
argok443:
  %t1537 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1537
  %t1538 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1538
  %t1539 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1539
  %t1540 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1540
  %t1541 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1541
  %t1542 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1542
  %t1543 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1543
  %t1544 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1544
  %t1545 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t1546 = call i64 @rt_list_to_string(i64 %t1545)
  ret i64 %t1546
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1547 = call i64 @rt_list_to_string(i64 2)
  ret i64 %t1547
}

define fastcc i64 @"scheme.base:code:%str-concat"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1551 = icmp eq i64 %argc, 1
  br i1 %t1551, label %argok445, label %arityerr444
arityerr444:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.154)
  unreachable
argok445:
  %t1552 = call i64 @rt_null_p(i64 %a0)
  %t1553 = icmp ne i64 %t1552, 1
  br i1 %t1553, label %then446, label %else447
then446:
  %t1554 = ptrtoint ptr @.str.obj.156 to i64
  %t1555 = or i64 %t1554, 7
  ret i64 %t1555
else447:
  %t1556 = call i64 @rt_car(i64 %a0)
  %t1557 = call i64 @rt_cdr(i64 %a0)
  %t1558 = load i64, ptr @"scheme.base:%str-concat"
  call void @rt_check_callable(i64 %t1558)
  %t1559 = and i64 %t1558, -8
  %t1560 = inttoptr i64 %t1559 to ptr
  %t1561 = load i64, ptr %t1560
  %t1562 = inttoptr i64 %t1561 to ptr
  %t1563 = call fastcc i64%t1562(i64 %t1558, i64 1, i64 %t1557, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1564 = call i64 @rt_string_append(i64 %t1556, i64 %t1563)
  ret i64 %t1564
}

define fastcc i64 @"scheme.base:code:chr-cmp"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1568 = icmp eq i64 %argc, 4
  br i1 %t1568, label %argok449, label %arityerr448
arityerr448:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.158)
  unreachable
argok449:
  %t1569 = call i64 @rt_char_to_integer(i64 %a1)
  %t1570 = call i64 @rt_char_to_integer(i64 %a2)
  call void @rt_check_callable(i64 %a0)
  %t1571 = and i64 %a0, -8
  %t1572 = inttoptr i64 %t1571 to ptr
  %t1573 = load i64, ptr %t1572
  %t1574 = inttoptr i64 %t1573 to ptr
  %t1575 = call fastcc i64%t1574(i64 %a0, i64 2, i64 %t1569, i64 %t1570, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1576 = icmp ne i64 %t1575, 1
  br i1 %t1576, label %then450, label %else451
then450:
  %t1577 = call i64 @rt_null_p(i64 %a3)
  %t1578 = icmp ne i64 %t1577, 1
  br i1 %t1578, label %then452, label %else453
then452:
  ret i64 257
else453:
  %t1579 = call i64 @rt_car(i64 %a3)
  %t1580 = call i64 @rt_cdr(i64 %a3)
  %t1581 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1581)
  %t1582 = and i64 %t1581, -8
  %t1583 = inttoptr i64 %t1582 to ptr
  %t1584 = load i64, ptr %t1583
  %t1585 = inttoptr i64 %t1584 to ptr
  %t1586 = musttail call fastcc i64 %t1585(i64 %t1581, i64 4, i64 %a0, i64 %a2, i64 %t1579, i64 %t1580, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1586
else451:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_551"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1590 = icmp eq i64 %argc, 2
  br i1 %t1590, label %argok455, label %arityerr454
arityerr454:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok455:
  %t1591 = or i64 %a0, %a1
  %t1592 = and i64 %t1591, 7
  %t1593 = icmp eq i64 %t1592, 0
  br i1 %t1593, label %fixfast456, label %fixslow457
fixfast456:
  %t1594 = icmp eq i64 %a0, %a1
  %t1595 = select i1 %t1594, i64 257, i64 1
  br label %fixmerge458
fixslow457:
  %t1596 = call i64 @rt_num_eq(i64 %a0, i64 %a1)
  br label %fixmerge458
fixmerge458:
  %t1597 = phi i64 [ %t1595, %fixfast456 ], [ %t1596, %fixslow457 ]
  ret i64 %t1597
}

define fastcc i64 @"scheme.base:code:char=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1598 = icmp sge i64 %argc, 2
  br i1 %t1598, label %argok460, label %arityerr459
arityerr459:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.160)
  unreachable
argok460:
  %t1599 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1599
  %t1600 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1600
  %t1601 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1601
  %t1602 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1602
  %t1603 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1603
  %t1604 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1604
  %t1605 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1605
  %t1606 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1606
  %t1607 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t1608 = ptrtoint ptr @"clo.scheme.base:code_551" to i64
  %t1609 = or i64 %t1608, 4
  %t1610 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1610)
  %t1611 = and i64 %t1610, -8
  %t1612 = inttoptr i64 %t1611 to ptr
  %t1613 = load i64, ptr %t1612
  %t1614 = inttoptr i64 %t1613 to ptr
  %t1615 = musttail call fastcc i64 %t1614(i64 %t1610, i64 4, i64 %t1609, i64 %a0, i64 %a1, i64 %t1607, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1615
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1616 = ptrtoint ptr @"clo.scheme.base:code_551" to i64
  %t1617 = or i64 %t1616, 4
  %t1618 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1618)
  %t1619 = and i64 %t1618, -8
  %t1620 = inttoptr i64 %t1619 to ptr
  %t1621 = load i64, ptr %t1620
  %t1622 = inttoptr i64 %t1621 to ptr
  %t1623 = musttail call fastcc i64 %t1622(i64 %t1618, i64 4, i64 %t1617, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1623
}

define fastcc i64 @"scheme.base:code_561"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1627 = icmp eq i64 %argc, 2
  br i1 %t1627, label %argok462, label %arityerr461
arityerr461:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok462:
  %t1628 = or i64 %a0, %a1
  %t1629 = and i64 %t1628, 7
  %t1630 = icmp eq i64 %t1629, 0
  br i1 %t1630, label %fixfast463, label %fixslow464
fixfast463:
  %t1631 = icmp slt i64 %a0, %a1
  %t1632 = select i1 %t1631, i64 257, i64 1
  br label %fixmerge465
fixslow464:
  %t1633 = call i64 @rt_lt(i64 %a0, i64 %a1)
  br label %fixmerge465
fixmerge465:
  %t1634 = phi i64 [ %t1632, %fixfast463 ], [ %t1633, %fixslow464 ]
  ret i64 %t1634
}

define fastcc i64 @"scheme.base:code:char<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1635 = icmp sge i64 %argc, 2
  br i1 %t1635, label %argok467, label %arityerr466
arityerr466:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.162)
  unreachable
argok467:
  %t1636 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1636
  %t1637 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1637
  %t1638 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1638
  %t1639 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1639
  %t1640 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1640
  %t1641 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1641
  %t1642 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1642
  %t1643 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1643
  %t1644 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t1645 = ptrtoint ptr @"clo.scheme.base:code_561" to i64
  %t1646 = or i64 %t1645, 4
  %t1647 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1647)
  %t1648 = and i64 %t1647, -8
  %t1649 = inttoptr i64 %t1648 to ptr
  %t1650 = load i64, ptr %t1649
  %t1651 = inttoptr i64 %t1650 to ptr
  %t1652 = musttail call fastcc i64 %t1651(i64 %t1647, i64 4, i64 %t1646, i64 %a0, i64 %a1, i64 %t1644, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1652
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1653 = ptrtoint ptr @"clo.scheme.base:code_561" to i64
  %t1654 = or i64 %t1653, 4
  %t1655 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1655)
  %t1656 = and i64 %t1655, -8
  %t1657 = inttoptr i64 %t1656 to ptr
  %t1658 = load i64, ptr %t1657
  %t1659 = inttoptr i64 %t1658 to ptr
  %t1660 = musttail call fastcc i64 %t1659(i64 %t1655, i64 4, i64 %t1654, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1660
}

define fastcc i64 @"scheme.base:code_571"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1664 = icmp eq i64 %argc, 2
  br i1 %t1664, label %argok469, label %arityerr468
arityerr468:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok469:
  %t1665 = or i64 %a1, %a0
  %t1666 = and i64 %t1665, 7
  %t1667 = icmp eq i64 %t1666, 0
  br i1 %t1667, label %fixfast470, label %fixslow471
fixfast470:
  %t1668 = icmp slt i64 %a1, %a0
  %t1669 = select i1 %t1668, i64 257, i64 1
  br label %fixmerge472
fixslow471:
  %t1670 = call i64 @rt_lt(i64 %a1, i64 %a0)
  br label %fixmerge472
fixmerge472:
  %t1671 = phi i64 [ %t1669, %fixfast470 ], [ %t1670, %fixslow471 ]
  ret i64 %t1671
}

define fastcc i64 @"scheme.base:code:char>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1672 = icmp sge i64 %argc, 2
  br i1 %t1672, label %argok474, label %arityerr473
arityerr473:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.164)
  unreachable
argok474:
  %t1673 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1673
  %t1674 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1674
  %t1675 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1675
  %t1676 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1676
  %t1677 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1677
  %t1678 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1678
  %t1679 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1679
  %t1680 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1680
  %t1681 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t1682 = ptrtoint ptr @"clo.scheme.base:code_571" to i64
  %t1683 = or i64 %t1682, 4
  %t1684 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1684)
  %t1685 = and i64 %t1684, -8
  %t1686 = inttoptr i64 %t1685 to ptr
  %t1687 = load i64, ptr %t1686
  %t1688 = inttoptr i64 %t1687 to ptr
  %t1689 = musttail call fastcc i64 %t1688(i64 %t1684, i64 4, i64 %t1683, i64 %a0, i64 %a1, i64 %t1681, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1689
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1690 = ptrtoint ptr @"clo.scheme.base:code_571" to i64
  %t1691 = or i64 %t1690, 4
  %t1692 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1692)
  %t1693 = and i64 %t1692, -8
  %t1694 = inttoptr i64 %t1693 to ptr
  %t1695 = load i64, ptr %t1694
  %t1696 = inttoptr i64 %t1695 to ptr
  %t1697 = musttail call fastcc i64 %t1696(i64 %t1692, i64 4, i64 %t1691, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1697
}

define fastcc i64 @"scheme.base:code_581"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1701 = icmp eq i64 %argc, 2
  br i1 %t1701, label %argok476, label %arityerr475
arityerr475:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok476:
  %t1702 = or i64 %a0, %a1
  %t1703 = and i64 %t1702, 7
  %t1704 = icmp eq i64 %t1703, 0
  br i1 %t1704, label %fixfast477, label %fixslow478
fixfast477:
  %t1705 = icmp slt i64 %a0, %a1
  %t1706 = select i1 %t1705, i64 257, i64 1
  br label %fixmerge479
fixslow478:
  %t1707 = call i64 @rt_lt(i64 %a0, i64 %a1)
  br label %fixmerge479
fixmerge479:
  %t1708 = phi i64 [ %t1706, %fixfast477 ], [ %t1707, %fixslow478 ]
  %t1709 = icmp ne i64 %t1708, 1
  br i1 %t1709, label %then480, label %else481
then480:
  ret i64 257
else481:
  %t1710 = or i64 %a0, %a1
  %t1711 = and i64 %t1710, 7
  %t1712 = icmp eq i64 %t1711, 0
  br i1 %t1712, label %fixfast482, label %fixslow483
fixfast482:
  %t1713 = icmp eq i64 %a0, %a1
  %t1714 = select i1 %t1713, i64 257, i64 1
  br label %fixmerge484
fixslow483:
  %t1715 = call i64 @rt_num_eq(i64 %a0, i64 %a1)
  br label %fixmerge484
fixmerge484:
  %t1716 = phi i64 [ %t1714, %fixfast482 ], [ %t1715, %fixslow483 ]
  ret i64 %t1716
}

define fastcc i64 @"scheme.base:code:char<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1717 = icmp sge i64 %argc, 2
  br i1 %t1717, label %argok486, label %arityerr485
arityerr485:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.166)
  unreachable
argok486:
  %t1718 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1718
  %t1719 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1719
  %t1720 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1720
  %t1721 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1721
  %t1722 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1722
  %t1723 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1723
  %t1724 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1724
  %t1725 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1725
  %t1726 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t1727 = ptrtoint ptr @"clo.scheme.base:code_581" to i64
  %t1728 = or i64 %t1727, 4
  %t1729 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1729)
  %t1730 = and i64 %t1729, -8
  %t1731 = inttoptr i64 %t1730 to ptr
  %t1732 = load i64, ptr %t1731
  %t1733 = inttoptr i64 %t1732 to ptr
  %t1734 = musttail call fastcc i64 %t1733(i64 %t1729, i64 4, i64 %t1728, i64 %a0, i64 %a1, i64 %t1726, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1734
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1735 = ptrtoint ptr @"clo.scheme.base:code_581" to i64
  %t1736 = or i64 %t1735, 4
  %t1737 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1737)
  %t1738 = and i64 %t1737, -8
  %t1739 = inttoptr i64 %t1738 to ptr
  %t1740 = load i64, ptr %t1739
  %t1741 = inttoptr i64 %t1740 to ptr
  %t1742 = musttail call fastcc i64 %t1741(i64 %t1737, i64 4, i64 %t1736, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1742
}

define fastcc i64 @"scheme.base:code_591"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1746 = icmp eq i64 %argc, 2
  br i1 %t1746, label %argok488, label %arityerr487
arityerr487:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok488:
  %t1747 = or i64 %a1, %a0
  %t1748 = and i64 %t1747, 7
  %t1749 = icmp eq i64 %t1748, 0
  br i1 %t1749, label %fixfast489, label %fixslow490
fixfast489:
  %t1750 = icmp slt i64 %a1, %a0
  %t1751 = select i1 %t1750, i64 257, i64 1
  br label %fixmerge491
fixslow490:
  %t1752 = call i64 @rt_lt(i64 %a1, i64 %a0)
  br label %fixmerge491
fixmerge491:
  %t1753 = phi i64 [ %t1751, %fixfast489 ], [ %t1752, %fixslow490 ]
  %t1754 = icmp ne i64 %t1753, 1
  br i1 %t1754, label %then492, label %else493
then492:
  ret i64 257
else493:
  %t1755 = or i64 %a0, %a1
  %t1756 = and i64 %t1755, 7
  %t1757 = icmp eq i64 %t1756, 0
  br i1 %t1757, label %fixfast494, label %fixslow495
fixfast494:
  %t1758 = icmp eq i64 %a0, %a1
  %t1759 = select i1 %t1758, i64 257, i64 1
  br label %fixmerge496
fixslow495:
  %t1760 = call i64 @rt_num_eq(i64 %a0, i64 %a1)
  br label %fixmerge496
fixmerge496:
  %t1761 = phi i64 [ %t1759, %fixfast494 ], [ %t1760, %fixslow495 ]
  ret i64 %t1761
}

define fastcc i64 @"scheme.base:code:char>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1762 = icmp sge i64 %argc, 2
  br i1 %t1762, label %argok498, label %arityerr497
arityerr497:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.168)
  unreachable
argok498:
  %t1763 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1763
  %t1764 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1764
  %t1765 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1765
  %t1766 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1766
  %t1767 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1767
  %t1768 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1768
  %t1769 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1769
  %t1770 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1770
  %t1771 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t1772 = ptrtoint ptr @"clo.scheme.base:code_591" to i64
  %t1773 = or i64 %t1772, 4
  %t1774 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1774)
  %t1775 = and i64 %t1774, -8
  %t1776 = inttoptr i64 %t1775 to ptr
  %t1777 = load i64, ptr %t1776
  %t1778 = inttoptr i64 %t1777 to ptr
  %t1779 = musttail call fastcc i64 %t1778(i64 %t1774, i64 4, i64 %t1773, i64 %a0, i64 %a1, i64 %t1771, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1779
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1780 = ptrtoint ptr @"clo.scheme.base:code_591" to i64
  %t1781 = or i64 %t1780, 4
  %t1782 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1782)
  %t1783 = and i64 %t1782, -8
  %t1784 = inttoptr i64 %t1783 to ptr
  %t1785 = load i64, ptr %t1784
  %t1786 = inttoptr i64 %t1785 to ptr
  %t1787 = musttail call fastcc i64 %t1786(i64 %t1782, i64 4, i64 %t1781, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1787
}

define fastcc i64 @"scheme.base:code_604"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1791 = icmp eq i64 %argc, 2
  br i1 %t1791, label %argok500, label %arityerr499
arityerr499:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.170)
  unreachable
argok500:
  %t1792 = and i64 %self, -8
  %t1793 = inttoptr i64 %t1792 to ptr
  %t1794 = getelementptr i64, ptr %t1793, i64 1
  %t1795 = load i64, ptr %t1794
  %t1796 = or i64 %a0, %t1795
  %t1797 = and i64 %t1796, 7
  %t1798 = icmp eq i64 %t1797, 0
  br i1 %t1798, label %fixfast501, label %fixslow502
fixfast501:
  %t1799 = icmp slt i64 %a0, %t1795
  %t1800 = select i1 %t1799, i64 257, i64 1
  br label %fixmerge503
fixslow502:
  %t1801 = call i64 @rt_lt(i64 %a0, i64 %t1795)
  br label %fixmerge503
fixmerge503:
  %t1802 = phi i64 [ %t1800, %fixfast501 ], [ %t1801, %fixslow502 ]
  %t1803 = icmp ne i64 %t1802, 1
  br i1 %t1803, label %then504, label %else505
then504:
  ret i64 %a1
else505:
  %t1804 = or i64 %a0, 8
  %t1805 = and i64 %t1804, 7
  %t1806 = icmp eq i64 %t1805, 0
  br i1 %t1806, label %fixfast506, label %fixslow507
fixfast506:
  %t1807 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t1808 = extractvalue {i64, i1} %t1807, 0
  %t1809 = extractvalue {i64, i1} %t1807, 1
  br i1 %t1809, label %fixslow507, label %fixmerge508
fixslow507:
  %t1810 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge508
fixmerge508:
  %t1811 = phi i64 [ %t1808, %fixfast506 ], [ %t1810, %fixslow507 ]
  %t1812 = and i64 %self, -8
  %t1813 = inttoptr i64 %t1812 to ptr
  %t1814 = getelementptr i64, ptr %t1813, i64 3
  %t1815 = load i64, ptr %t1814
  %t1816 = call i64 @rt_string_ref(i64 %t1815, i64 %a0)
  %t1817 = call i64 @rt_cons(i64 %t1816, i64 %a1)
  %t1818 = musttail call fastcc i64 @"scheme.base:code_604"(i64 %self, i64 2, i64 %t1811, i64 %t1817, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1818
}

define fastcc i64 @"scheme.base:code:string->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1819 = icmp sge i64 %argc, 1
  br i1 %t1819, label %argok510, label %arityerr509
arityerr509:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.172)
  unreachable
argok510:
  %t1820 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1820
  %t1821 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1821
  %t1822 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1822
  %t1823 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1823
  %t1824 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1824
  %t1825 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1825
  %t1826 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1826
  %t1827 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1827
  %t1828 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t1829 = call i64 @rt_string_length(i64 %a0)
  %t1830 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t1830)
  %t1831 = and i64 %t1830, -8
  %t1832 = inttoptr i64 %t1831 to ptr
  %t1833 = load i64, ptr %t1832
  %t1834 = inttoptr i64 %t1833 to ptr
  %t1835 = call fastcc i64%t1834(i64 %t1830, i64 1, i64 %t1828, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1836 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t1836)
  %t1837 = and i64 %t1836, -8
  %t1838 = inttoptr i64 %t1837 to ptr
  %t1839 = load i64, ptr %t1838
  %t1840 = inttoptr i64 %t1839 to ptr
  %t1841 = call fastcc i64%t1840(i64 %t1836, i64 2, i64 %t1828, i64 %t1829, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1842 = load i64, ptr @.sym.slot.174
  %t1843 = icmp eq i64 %t1842, 0
  br i1 %t1843, label %intern511, label %interned512
intern511:
  %t1844 = call i64 @rt_intern(ptr @.str.sym.173)
  store i64 %t1844, ptr @.sym.slot.174
  br label %interned512
interned512:
  %t1845 = phi i64 [ %t1842, %argok510 ], [ %t1844, %intern511 ]
  %t1846 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t1846)
  %t1847 = and i64 %t1846, -8
  %t1848 = inttoptr i64 %t1847 to ptr
  %t1849 = load i64, ptr %t1848
  %t1850 = inttoptr i64 %t1849 to ptr
  %t1851 = call fastcc i64%t1850(i64 %t1846, i64 4, i64 %t1845, i64 %t1835, i64 %t1841, i64 %t1829, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1852 = call ptr @rt_alloc_words(i64 4)
  %t1853 = ptrtoint ptr %t1852 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_604" to i64), ptr %t1852
  %t1854 = or i64 %t1853, 4
  %t1855 = getelementptr i64, ptr %t1852, i64 1
  store i64 %t1835, ptr %t1855
  %t1856 = getelementptr i64, ptr %t1852, i64 2
  store i64 %t1854, ptr %t1856
  %t1857 = getelementptr i64, ptr %t1852, i64 3
  store i64 %a0, ptr %t1857
  %t1858 = or i64 %t1841, 8
  %t1859 = and i64 %t1858, 7
  %t1860 = icmp eq i64 %t1859, 0
  br i1 %t1860, label %fixfast513, label %fixslow514
fixfast513:
  %t1861 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1841, i64 8)
  %t1862 = extractvalue {i64, i1} %t1861, 0
  %t1863 = extractvalue {i64, i1} %t1861, 1
  br i1 %t1863, label %fixslow514, label %fixmerge515
fixslow514:
  %t1864 = call i64 @rt_sub(i64 %t1841, i64 8)
  br label %fixmerge515
fixmerge515:
  %t1865 = phi i64 [ %t1862, %fixfast513 ], [ %t1864, %fixslow514 ]
  %t1866 = musttail call fastcc i64 @"scheme.base:code_604"(i64 %t1854, i64 2, i64 %t1865, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1866
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1867 = call i64 @rt_string_length(i64 %a0)
  %t1868 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t1868)
  %t1869 = and i64 %t1868, -8
  %t1870 = inttoptr i64 %t1869 to ptr
  %t1871 = load i64, ptr %t1870
  %t1872 = inttoptr i64 %t1871 to ptr
  %t1873 = call fastcc i64%t1872(i64 %t1868, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1874 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t1874)
  %t1875 = and i64 %t1874, -8
  %t1876 = inttoptr i64 %t1875 to ptr
  %t1877 = load i64, ptr %t1876
  %t1878 = inttoptr i64 %t1877 to ptr
  %t1879 = call fastcc i64%t1878(i64 %t1874, i64 2, i64 2, i64 %t1867, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1880 = load i64, ptr @.sym.slot.174
  %t1881 = icmp eq i64 %t1880, 0
  br i1 %t1881, label %intern516, label %interned517
intern516:
  %t1882 = call i64 @rt_intern(ptr @.str.sym.173)
  store i64 %t1882, ptr @.sym.slot.174
  br label %interned517
interned517:
  %t1883 = phi i64 [ %t1880, %entry ], [ %t1882, %intern516 ]
  %t1884 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t1884)
  %t1885 = and i64 %t1884, -8
  %t1886 = inttoptr i64 %t1885 to ptr
  %t1887 = load i64, ptr %t1886
  %t1888 = inttoptr i64 %t1887 to ptr
  %t1889 = call fastcc i64%t1888(i64 %t1884, i64 4, i64 %t1883, i64 %t1873, i64 %t1879, i64 %t1867, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1890 = call ptr @rt_alloc_words(i64 4)
  %t1891 = ptrtoint ptr %t1890 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_604" to i64), ptr %t1890
  %t1892 = or i64 %t1891, 4
  %t1893 = getelementptr i64, ptr %t1890, i64 1
  store i64 %t1873, ptr %t1893
  %t1894 = getelementptr i64, ptr %t1890, i64 2
  store i64 %t1892, ptr %t1894
  %t1895 = getelementptr i64, ptr %t1890, i64 3
  store i64 %a0, ptr %t1895
  %t1896 = or i64 %t1879, 8
  %t1897 = and i64 %t1896, 7
  %t1898 = icmp eq i64 %t1897, 0
  br i1 %t1898, label %fixfast518, label %fixslow519
fixfast518:
  %t1899 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1879, i64 8)
  %t1900 = extractvalue {i64, i1} %t1899, 0
  %t1901 = extractvalue {i64, i1} %t1899, 1
  br i1 %t1901, label %fixslow519, label %fixmerge520
fixslow519:
  %t1902 = call i64 @rt_sub(i64 %t1879, i64 8)
  br label %fixmerge520
fixmerge520:
  %t1903 = phi i64 [ %t1900, %fixfast518 ], [ %t1902, %fixslow519 ]
  %t1904 = musttail call fastcc i64 @"scheme.base:code_604"(i64 %t1892, i64 2, i64 %t1903, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1904
}

define fastcc i64 @"scheme.base:code:ns-digits"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1908 = icmp eq i64 %argc, 2
  br i1 %t1908, label %argok522, label %arityerr521
arityerr521:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.176)
  unreachable
argok522:
  %t1909 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t1909)
  %t1910 = and i64 %t1909, -8
  %t1911 = inttoptr i64 %t1910 to ptr
  %t1912 = load i64, ptr %t1911
  %t1913 = inttoptr i64 %t1912 to ptr
  %t1914 = musttail call fastcc i64 %t1913(i64 %t1909, i64 3, i64 %a0, i64 80, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1914
}

define fastcc i64 @"scheme.base:code:%ns-digit-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1918 = icmp eq i64 %argc, 1
  br i1 %t1918, label %argok524, label %arityerr523
arityerr523:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.178)
  unreachable
argok524:
  %t1919 = or i64 %a0, 80
  %t1920 = and i64 %t1919, 7
  %t1921 = icmp eq i64 %t1920, 0
  br i1 %t1921, label %fixfast525, label %fixslow526
fixfast525:
  %t1922 = icmp slt i64 %a0, 80
  %t1923 = select i1 %t1922, i64 257, i64 1
  br label %fixmerge527
fixslow526:
  %t1924 = call i64 @rt_lt(i64 %a0, i64 80)
  br label %fixmerge527
fixmerge527:
  %t1925 = phi i64 [ %t1923, %fixfast525 ], [ %t1924, %fixslow526 ]
  %t1926 = icmp ne i64 %t1925, 1
  br i1 %t1926, label %then528, label %else529
then528:
  %t1927 = or i64 384, %a0
  %t1928 = and i64 %t1927, 7
  %t1929 = icmp eq i64 %t1928, 0
  br i1 %t1929, label %fixfast530, label %fixslow531
fixfast530:
  %t1930 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 384, i64 %a0)
  %t1931 = extractvalue {i64, i1} %t1930, 0
  %t1932 = extractvalue {i64, i1} %t1930, 1
  br i1 %t1932, label %fixslow531, label %fixmerge532
fixslow531:
  %t1933 = call i64 @rt_add(i64 384, i64 %a0)
  br label %fixmerge532
fixmerge532:
  %t1934 = phi i64 [ %t1931, %fixfast530 ], [ %t1933, %fixslow531 ]
  %t1935 = call i64 @rt_integer_to_char(i64 %t1934)
  ret i64 %t1935
else529:
  %t1936 = or i64 696, %a0
  %t1937 = and i64 %t1936, 7
  %t1938 = icmp eq i64 %t1937, 0
  br i1 %t1938, label %fixfast533, label %fixslow534
fixfast533:
  %t1939 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 696, i64 %a0)
  %t1940 = extractvalue {i64, i1} %t1939, 0
  %t1941 = extractvalue {i64, i1} %t1939, 1
  br i1 %t1941, label %fixslow534, label %fixmerge535
fixslow534:
  %t1942 = call i64 @rt_add(i64 696, i64 %a0)
  br label %fixmerge535
fixmerge535:
  %t1943 = phi i64 [ %t1940, %fixfast533 ], [ %t1942, %fixslow534 ]
  %t1944 = call i64 @rt_integer_to_char(i64 %t1943)
  ret i64 %t1944
}

define fastcc i64 @"scheme.base:code:ns-digits-radix"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1948 = icmp eq i64 %argc, 3
  br i1 %t1948, label %argok537, label %arityerr536
arityerr536:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.180)
  unreachable
argok537:
  %t1949 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  %t1950 = or i64 0, %t1949
  %t1951 = and i64 %t1950, 7
  %t1952 = icmp eq i64 %t1951, 0
  br i1 %t1952, label %fixfast538, label %fixslow539
fixfast538:
  %t1953 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %t1949)
  %t1954 = extractvalue {i64, i1} %t1953, 0
  %t1955 = extractvalue {i64, i1} %t1953, 1
  br i1 %t1955, label %fixslow539, label %fixmerge540
fixslow539:
  %t1956 = call i64 @rt_sub(i64 0, i64 %t1949)
  br label %fixmerge540
fixmerge540:
  %t1957 = phi i64 [ %t1954, %fixfast538 ], [ %t1956, %fixslow539 ]
  %t1958 = load i64, ptr @"scheme.base:%ns-digit-char"
  call void @rt_check_callable(i64 %t1958)
  %t1959 = and i64 %t1958, -8
  %t1960 = inttoptr i64 %t1959 to ptr
  %t1961 = load i64, ptr %t1960
  %t1962 = inttoptr i64 %t1961 to ptr
  %t1963 = call fastcc i64%t1962(i64 %t1958, i64 1, i64 %t1957, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1964 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  %t1965 = or i64 %t1964, 0
  %t1966 = and i64 %t1965, 7
  %t1967 = icmp eq i64 %t1966, 0
  br i1 %t1967, label %fixfast541, label %fixslow542
fixfast541:
  %t1968 = icmp eq i64 %t1964, 0
  %t1969 = select i1 %t1968, i64 257, i64 1
  br label %fixmerge543
fixslow542:
  %t1970 = call i64 @rt_num_eq(i64 %t1964, i64 0)
  br label %fixmerge543
fixmerge543:
  %t1971 = phi i64 [ %t1969, %fixfast541 ], [ %t1970, %fixslow542 ]
  %t1972 = icmp ne i64 %t1971, 1
  br i1 %t1972, label %then544, label %else545
then544:
  %t1973 = call i64 @rt_cons(i64 %t1963, i64 %a2)
  ret i64 %t1973
else545:
  %t1974 = call i64 @rt_cons(i64 %t1963, i64 %a2)
  %t1975 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t1975)
  %t1976 = and i64 %t1975, -8
  %t1977 = inttoptr i64 %t1976 to ptr
  %t1978 = load i64, ptr %t1977
  %t1979 = inttoptr i64 %t1978 to ptr
  %t1980 = musttail call fastcc i64 %t1979(i64 %t1975, i64 3, i64 %t1964, i64 %a1, i64 %t1974, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1980
}

define fastcc i64 @"scheme.base:code:%radix-ok?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1984 = icmp eq i64 %argc, 1
  br i1 %t1984, label %argok547, label %arityerr546
arityerr546:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.182)
  unreachable
argok547:
  %t1985 = or i64 %a0, 80
  %t1986 = and i64 %t1985, 7
  %t1987 = icmp eq i64 %t1986, 0
  br i1 %t1987, label %fixfast548, label %fixslow549
fixfast548:
  %t1988 = icmp eq i64 %a0, 80
  %t1989 = select i1 %t1988, i64 257, i64 1
  br label %fixmerge550
fixslow549:
  %t1990 = call i64 @rt_num_eq(i64 %a0, i64 80)
  br label %fixmerge550
fixmerge550:
  %t1991 = phi i64 [ %t1989, %fixfast548 ], [ %t1990, %fixslow549 ]
  %t1992 = icmp ne i64 %t1991, 1
  br i1 %t1992, label %then551, label %else552
then551:
  ret i64 257
else552:
  %t1993 = or i64 %a0, 128
  %t1994 = and i64 %t1993, 7
  %t1995 = icmp eq i64 %t1994, 0
  br i1 %t1995, label %fixfast553, label %fixslow554
fixfast553:
  %t1996 = icmp eq i64 %a0, 128
  %t1997 = select i1 %t1996, i64 257, i64 1
  br label %fixmerge555
fixslow554:
  %t1998 = call i64 @rt_num_eq(i64 %a0, i64 128)
  br label %fixmerge555
fixmerge555:
  %t1999 = phi i64 [ %t1997, %fixfast553 ], [ %t1998, %fixslow554 ]
  %t2000 = icmp ne i64 %t1999, 1
  br i1 %t2000, label %then556, label %else557
then556:
  ret i64 257
else557:
  %t2001 = or i64 %a0, 64
  %t2002 = and i64 %t2001, 7
  %t2003 = icmp eq i64 %t2002, 0
  br i1 %t2003, label %fixfast558, label %fixslow559
fixfast558:
  %t2004 = icmp eq i64 %a0, 64
  %t2005 = select i1 %t2004, i64 257, i64 1
  br label %fixmerge560
fixslow559:
  %t2006 = call i64 @rt_num_eq(i64 %a0, i64 64)
  br label %fixmerge560
fixmerge560:
  %t2007 = phi i64 [ %t2005, %fixfast558 ], [ %t2006, %fixslow559 ]
  %t2008 = icmp ne i64 %t2007, 1
  br i1 %t2008, label %then561, label %else562
then561:
  ret i64 257
else562:
  %t2009 = or i64 %a0, 16
  %t2010 = and i64 %t2009, 7
  %t2011 = icmp eq i64 %t2010, 0
  br i1 %t2011, label %fixfast563, label %fixslow564
fixfast563:
  %t2012 = icmp eq i64 %a0, 16
  %t2013 = select i1 %t2012, i64 257, i64 1
  br label %fixmerge565
fixslow564:
  %t2014 = call i64 @rt_num_eq(i64 %a0, i64 16)
  br label %fixmerge565
fixmerge565:
  %t2015 = phi i64 [ %t2013, %fixfast563 ], [ %t2014, %fixslow564 ]
  ret i64 %t2015
}

define fastcc i64 @"scheme.base:code:number->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2019 = icmp sge i64 %argc, 1
  br i1 %t2019, label %argok567, label %arityerr566
arityerr566:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.184)
  unreachable
argok567:
  %t2020 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2020
  %t2021 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2021
  %t2022 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2022
  %t2023 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2023
  %t2024 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2024
  %t2025 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2025
  %t2026 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2026
  %t2027 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2027
  %t2028 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t2029 = call i64 @rt_null_p(i64 %t2028)
  %t2030 = icmp ne i64 %t2029, 1
  br i1 %t2030, label %then568, label %else569
then568:
  br label %merge570
else569:
  %t2031 = call i64 @rt_car(i64 %t2028)
  br label %merge570
merge570:
  %t2032 = phi i64 [ 80, %then568 ], [ %t2031, %else569 ]
  %t2033 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2033)
  %t2034 = and i64 %t2033, -8
  %t2035 = inttoptr i64 %t2034 to ptr
  %t2036 = load i64, ptr %t2035
  %t2037 = inttoptr i64 %t2036 to ptr
  %t2038 = call fastcc i64%t2037(i64 %t2033, i64 1, i64 %t2032, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2039 = icmp ne i64 %t2038, 1
  br i1 %t2039, label %then571, label %else572
then571:
  %t2040 = call i64 @rt_exact_p(i64 %a0)
  %t2041 = icmp ne i64 %t2040, 1
  br i1 %t2041, label %then573, label %else574
then573:
  %t2042 = or i64 %a0, 0
  %t2043 = and i64 %t2042, 7
  %t2044 = icmp eq i64 %t2043, 0
  br i1 %t2044, label %fixfast575, label %fixslow576
fixfast575:
  %t2045 = icmp eq i64 %a0, 0
  %t2046 = select i1 %t2045, i64 257, i64 1
  br label %fixmerge577
fixslow576:
  %t2047 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge577
fixmerge577:
  %t2048 = phi i64 [ %t2046, %fixfast575 ], [ %t2047, %fixslow576 ]
  %t2049 = icmp ne i64 %t2048, 1
  br i1 %t2049, label %then578, label %else579
then578:
  %t2050 = ptrtoint ptr @.str.obj.186 to i64
  %t2051 = or i64 %t2050, 7
  %t2052 = call i64 @rt_string_copy(i64 %t2051)
  ret i64 %t2052
else579:
  %t2053 = or i64 %a0, 0
  %t2054 = and i64 %t2053, 7
  %t2055 = icmp eq i64 %t2054, 0
  br i1 %t2055, label %fixfast580, label %fixslow581
fixfast580:
  %t2056 = icmp slt i64 %a0, 0
  %t2057 = select i1 %t2056, i64 257, i64 1
  br label %fixmerge582
fixslow581:
  %t2058 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge582
fixmerge582:
  %t2059 = phi i64 [ %t2057, %fixfast580 ], [ %t2058, %fixslow581 ]
  %t2060 = icmp ne i64 %t2059, 1
  br i1 %t2060, label %then583, label %else584
then583:
  %t2061 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2061)
  %t2062 = and i64 %t2061, -8
  %t2063 = inttoptr i64 %t2062 to ptr
  %t2064 = load i64, ptr %t2063
  %t2065 = inttoptr i64 %t2064 to ptr
  %t2066 = call fastcc i64%t2065(i64 %t2061, i64 3, i64 %a0, i64 %t2032, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2067 = call i64 @rt_cons(i64 11529, i64 %t2066)
  %t2068 = call i64 @rt_list_to_string(i64 %t2067)
  ret i64 %t2068
else584:
  %t2069 = or i64 0, %a0
  %t2070 = and i64 %t2069, 7
  %t2071 = icmp eq i64 %t2070, 0
  br i1 %t2071, label %fixfast585, label %fixslow586
fixfast585:
  %t2072 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t2073 = extractvalue {i64, i1} %t2072, 0
  %t2074 = extractvalue {i64, i1} %t2072, 1
  br i1 %t2074, label %fixslow586, label %fixmerge587
fixslow586:
  %t2075 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge587
fixmerge587:
  %t2076 = phi i64 [ %t2073, %fixfast585 ], [ %t2075, %fixslow586 ]
  %t2077 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2077)
  %t2078 = and i64 %t2077, -8
  %t2079 = inttoptr i64 %t2078 to ptr
  %t2080 = load i64, ptr %t2079
  %t2081 = inttoptr i64 %t2080 to ptr
  %t2082 = call fastcc i64%t2081(i64 %t2077, i64 3, i64 %t2076, i64 %t2032, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2083 = call i64 @rt_list_to_string(i64 %t2082)
  ret i64 %t2083
else574:
  %t2084 = or i64 %t2032, 80
  %t2085 = and i64 %t2084, 7
  %t2086 = icmp eq i64 %t2085, 0
  br i1 %t2086, label %fixfast588, label %fixslow589
fixfast588:
  %t2087 = icmp eq i64 %t2032, 80
  %t2088 = select i1 %t2087, i64 257, i64 1
  br label %fixmerge590
fixslow589:
  %t2089 = call i64 @rt_num_eq(i64 %t2032, i64 80)
  br label %fixmerge590
fixmerge590:
  %t2090 = phi i64 [ %t2088, %fixfast588 ], [ %t2089, %fixslow589 ]
  %t2091 = icmp ne i64 %t2090, 1
  br i1 %t2091, label %then591, label %else592
then591:
  %t2092 = call i64 @rt_flonum_to_string(i64 %a0)
  ret i64 %t2092
else592:
  %t2093 = ptrtoint ptr @.str.obj.188 to i64
  %t2094 = or i64 %t2093, 7
  %t2095 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2095)
  %t2096 = and i64 %t2095, -8
  %t2097 = inttoptr i64 %t2096 to ptr
  %t2098 = load i64, ptr %t2097
  %t2099 = inttoptr i64 %t2098 to ptr
  %t2100 = musttail call fastcc i64 %t2099(i64 %t2095, i64 2, i64 %t2094, i64 %t2032, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2100
else572:
  %t2101 = ptrtoint ptr @.str.obj.190 to i64
  %t2102 = or i64 %t2101, 7
  %t2103 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2103)
  %t2104 = and i64 %t2103, -8
  %t2105 = inttoptr i64 %t2104 to ptr
  %t2106 = load i64, ptr %t2105
  %t2107 = inttoptr i64 %t2106 to ptr
  %t2108 = musttail call fastcc i64 %t2107(i64 %t2103, i64 2, i64 %t2102, i64 %t2032, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2108
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cnumber->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2109 = call i64 @rt_null_p(i64 2)
  %t2110 = icmp ne i64 %t2109, 1
  br i1 %t2110, label %then593, label %else594
then593:
  br label %merge595
else594:
  %t2111 = call i64 @rt_car(i64 2)
  br label %merge595
merge595:
  %t2112 = phi i64 [ 80, %then593 ], [ %t2111, %else594 ]
  %t2113 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2113)
  %t2114 = and i64 %t2113, -8
  %t2115 = inttoptr i64 %t2114 to ptr
  %t2116 = load i64, ptr %t2115
  %t2117 = inttoptr i64 %t2116 to ptr
  %t2118 = call fastcc i64%t2117(i64 %t2113, i64 1, i64 %t2112, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2119 = icmp ne i64 %t2118, 1
  br i1 %t2119, label %then596, label %else597
then596:
  %t2120 = call i64 @rt_exact_p(i64 %a0)
  %t2121 = icmp ne i64 %t2120, 1
  br i1 %t2121, label %then598, label %else599
then598:
  %t2122 = or i64 %a0, 0
  %t2123 = and i64 %t2122, 7
  %t2124 = icmp eq i64 %t2123, 0
  br i1 %t2124, label %fixfast600, label %fixslow601
fixfast600:
  %t2125 = icmp eq i64 %a0, 0
  %t2126 = select i1 %t2125, i64 257, i64 1
  br label %fixmerge602
fixslow601:
  %t2127 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge602
fixmerge602:
  %t2128 = phi i64 [ %t2126, %fixfast600 ], [ %t2127, %fixslow601 ]
  %t2129 = icmp ne i64 %t2128, 1
  br i1 %t2129, label %then603, label %else604
then603:
  %t2130 = ptrtoint ptr @.str.obj.186 to i64
  %t2131 = or i64 %t2130, 7
  %t2132 = call i64 @rt_string_copy(i64 %t2131)
  ret i64 %t2132
else604:
  %t2133 = or i64 %a0, 0
  %t2134 = and i64 %t2133, 7
  %t2135 = icmp eq i64 %t2134, 0
  br i1 %t2135, label %fixfast605, label %fixslow606
fixfast605:
  %t2136 = icmp slt i64 %a0, 0
  %t2137 = select i1 %t2136, i64 257, i64 1
  br label %fixmerge607
fixslow606:
  %t2138 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge607
fixmerge607:
  %t2139 = phi i64 [ %t2137, %fixfast605 ], [ %t2138, %fixslow606 ]
  %t2140 = icmp ne i64 %t2139, 1
  br i1 %t2140, label %then608, label %else609
then608:
  %t2141 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2141)
  %t2142 = and i64 %t2141, -8
  %t2143 = inttoptr i64 %t2142 to ptr
  %t2144 = load i64, ptr %t2143
  %t2145 = inttoptr i64 %t2144 to ptr
  %t2146 = call fastcc i64%t2145(i64 %t2141, i64 3, i64 %a0, i64 %t2112, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2147 = call i64 @rt_cons(i64 11529, i64 %t2146)
  %t2148 = call i64 @rt_list_to_string(i64 %t2147)
  ret i64 %t2148
else609:
  %t2149 = or i64 0, %a0
  %t2150 = and i64 %t2149, 7
  %t2151 = icmp eq i64 %t2150, 0
  br i1 %t2151, label %fixfast610, label %fixslow611
fixfast610:
  %t2152 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t2153 = extractvalue {i64, i1} %t2152, 0
  %t2154 = extractvalue {i64, i1} %t2152, 1
  br i1 %t2154, label %fixslow611, label %fixmerge612
fixslow611:
  %t2155 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge612
fixmerge612:
  %t2156 = phi i64 [ %t2153, %fixfast610 ], [ %t2155, %fixslow611 ]
  %t2157 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2157)
  %t2158 = and i64 %t2157, -8
  %t2159 = inttoptr i64 %t2158 to ptr
  %t2160 = load i64, ptr %t2159
  %t2161 = inttoptr i64 %t2160 to ptr
  %t2162 = call fastcc i64%t2161(i64 %t2157, i64 3, i64 %t2156, i64 %t2112, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2163 = call i64 @rt_list_to_string(i64 %t2162)
  ret i64 %t2163
else599:
  %t2164 = or i64 %t2112, 80
  %t2165 = and i64 %t2164, 7
  %t2166 = icmp eq i64 %t2165, 0
  br i1 %t2166, label %fixfast613, label %fixslow614
fixfast613:
  %t2167 = icmp eq i64 %t2112, 80
  %t2168 = select i1 %t2167, i64 257, i64 1
  br label %fixmerge615
fixslow614:
  %t2169 = call i64 @rt_num_eq(i64 %t2112, i64 80)
  br label %fixmerge615
fixmerge615:
  %t2170 = phi i64 [ %t2168, %fixfast613 ], [ %t2169, %fixslow614 ]
  %t2171 = icmp ne i64 %t2170, 1
  br i1 %t2171, label %then616, label %else617
then616:
  %t2172 = call i64 @rt_flonum_to_string(i64 %a0)
  ret i64 %t2172
else617:
  %t2173 = ptrtoint ptr @.str.obj.188 to i64
  %t2174 = or i64 %t2173, 7
  %t2175 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2175)
  %t2176 = and i64 %t2175, -8
  %t2177 = inttoptr i64 %t2176 to ptr
  %t2178 = load i64, ptr %t2177
  %t2179 = inttoptr i64 %t2178 to ptr
  %t2180 = musttail call fastcc i64 %t2179(i64 %t2175, i64 2, i64 %t2174, i64 %t2112, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2180
else597:
  %t2181 = ptrtoint ptr @.str.obj.190 to i64
  %t2182 = or i64 %t2181, 7
  %t2183 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2183)
  %t2184 = and i64 %t2183, -8
  %t2185 = inttoptr i64 %t2184 to ptr
  %t2186 = load i64, ptr %t2185
  %t2187 = inttoptr i64 %t2186 to ptr
  %t2188 = musttail call fastcc i64 %t2187(i64 %t2183, i64 2, i64 %t2182, i64 %t2112, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2188
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cnumber->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2189 = icmp ne i64 1, 1
  br i1 %t2189, label %then618, label %else619
then618:
  br label %merge620
else619:
  br label %merge620
merge620:
  %t2190 = phi i64 [ 80, %then618 ], [ %a1, %else619 ]
  %t2191 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2191)
  %t2192 = and i64 %t2191, -8
  %t2193 = inttoptr i64 %t2192 to ptr
  %t2194 = load i64, ptr %t2193
  %t2195 = inttoptr i64 %t2194 to ptr
  %t2196 = call fastcc i64%t2195(i64 %t2191, i64 1, i64 %t2190, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2197 = icmp ne i64 %t2196, 1
  br i1 %t2197, label %then621, label %else622
then621:
  %t2198 = call i64 @rt_exact_p(i64 %a0)
  %t2199 = icmp ne i64 %t2198, 1
  br i1 %t2199, label %then623, label %else624
then623:
  %t2200 = or i64 %a0, 0
  %t2201 = and i64 %t2200, 7
  %t2202 = icmp eq i64 %t2201, 0
  br i1 %t2202, label %fixfast625, label %fixslow626
fixfast625:
  %t2203 = icmp eq i64 %a0, 0
  %t2204 = select i1 %t2203, i64 257, i64 1
  br label %fixmerge627
fixslow626:
  %t2205 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge627
fixmerge627:
  %t2206 = phi i64 [ %t2204, %fixfast625 ], [ %t2205, %fixslow626 ]
  %t2207 = icmp ne i64 %t2206, 1
  br i1 %t2207, label %then628, label %else629
then628:
  %t2208 = ptrtoint ptr @.str.obj.186 to i64
  %t2209 = or i64 %t2208, 7
  %t2210 = call i64 @rt_string_copy(i64 %t2209)
  ret i64 %t2210
else629:
  %t2211 = or i64 %a0, 0
  %t2212 = and i64 %t2211, 7
  %t2213 = icmp eq i64 %t2212, 0
  br i1 %t2213, label %fixfast630, label %fixslow631
fixfast630:
  %t2214 = icmp slt i64 %a0, 0
  %t2215 = select i1 %t2214, i64 257, i64 1
  br label %fixmerge632
fixslow631:
  %t2216 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge632
fixmerge632:
  %t2217 = phi i64 [ %t2215, %fixfast630 ], [ %t2216, %fixslow631 ]
  %t2218 = icmp ne i64 %t2217, 1
  br i1 %t2218, label %then633, label %else634
then633:
  %t2219 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2219)
  %t2220 = and i64 %t2219, -8
  %t2221 = inttoptr i64 %t2220 to ptr
  %t2222 = load i64, ptr %t2221
  %t2223 = inttoptr i64 %t2222 to ptr
  %t2224 = call fastcc i64%t2223(i64 %t2219, i64 3, i64 %a0, i64 %t2190, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2225 = call i64 @rt_cons(i64 11529, i64 %t2224)
  %t2226 = call i64 @rt_list_to_string(i64 %t2225)
  ret i64 %t2226
else634:
  %t2227 = or i64 0, %a0
  %t2228 = and i64 %t2227, 7
  %t2229 = icmp eq i64 %t2228, 0
  br i1 %t2229, label %fixfast635, label %fixslow636
fixfast635:
  %t2230 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t2231 = extractvalue {i64, i1} %t2230, 0
  %t2232 = extractvalue {i64, i1} %t2230, 1
  br i1 %t2232, label %fixslow636, label %fixmerge637
fixslow636:
  %t2233 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge637
fixmerge637:
  %t2234 = phi i64 [ %t2231, %fixfast635 ], [ %t2233, %fixslow636 ]
  %t2235 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2235)
  %t2236 = and i64 %t2235, -8
  %t2237 = inttoptr i64 %t2236 to ptr
  %t2238 = load i64, ptr %t2237
  %t2239 = inttoptr i64 %t2238 to ptr
  %t2240 = call fastcc i64%t2239(i64 %t2235, i64 3, i64 %t2234, i64 %t2190, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2241 = call i64 @rt_list_to_string(i64 %t2240)
  ret i64 %t2241
else624:
  %t2242 = or i64 %t2190, 80
  %t2243 = and i64 %t2242, 7
  %t2244 = icmp eq i64 %t2243, 0
  br i1 %t2244, label %fixfast638, label %fixslow639
fixfast638:
  %t2245 = icmp eq i64 %t2190, 80
  %t2246 = select i1 %t2245, i64 257, i64 1
  br label %fixmerge640
fixslow639:
  %t2247 = call i64 @rt_num_eq(i64 %t2190, i64 80)
  br label %fixmerge640
fixmerge640:
  %t2248 = phi i64 [ %t2246, %fixfast638 ], [ %t2247, %fixslow639 ]
  %t2249 = icmp ne i64 %t2248, 1
  br i1 %t2249, label %then641, label %else642
then641:
  %t2250 = call i64 @rt_flonum_to_string(i64 %a0)
  ret i64 %t2250
else642:
  %t2251 = ptrtoint ptr @.str.obj.188 to i64
  %t2252 = or i64 %t2251, 7
  %t2253 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2253)
  %t2254 = and i64 %t2253, -8
  %t2255 = inttoptr i64 %t2254 to ptr
  %t2256 = load i64, ptr %t2255
  %t2257 = inttoptr i64 %t2256 to ptr
  %t2258 = musttail call fastcc i64 %t2257(i64 %t2253, i64 2, i64 %t2252, i64 %t2190, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2258
else622:
  %t2259 = ptrtoint ptr @.str.obj.190 to i64
  %t2260 = or i64 %t2259, 7
  %t2261 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2261)
  %t2262 = and i64 %t2261, -8
  %t2263 = inttoptr i64 %t2262 to ptr
  %t2264 = load i64, ptr %t2263
  %t2265 = inttoptr i64 %t2264 to ptr
  %t2266 = musttail call fastcc i64 %t2265(i64 %t2261, i64 2, i64 %t2260, i64 %t2190, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2266
}

define fastcc i64 @"scheme.base:code:string->number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2270 = icmp sge i64 %argc, 1
  br i1 %t2270, label %argok644, label %arityerr643
arityerr643:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.192)
  unreachable
argok644:
  %t2271 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2271
  %t2272 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2272
  %t2273 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2273
  %t2274 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2274
  %t2275 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2275
  %t2276 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2276
  %t2277 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2277
  %t2278 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2278
  %t2279 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t2280 = call i64 @rt_null_p(i64 %t2279)
  %t2281 = icmp ne i64 %t2280, 1
  br i1 %t2281, label %then645, label %else646
then645:
  br label %merge647
else646:
  %t2282 = call i64 @rt_car(i64 %t2279)
  br label %merge647
merge647:
  %t2283 = phi i64 [ 80, %then645 ], [ %t2282, %else646 ]
  %t2284 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2284)
  %t2285 = and i64 %t2284, -8
  %t2286 = inttoptr i64 %t2285 to ptr
  %t2287 = load i64, ptr %t2286
  %t2288 = inttoptr i64 %t2287 to ptr
  %t2289 = call fastcc i64%t2288(i64 %t2284, i64 1, i64 %t2283, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2290 = icmp ne i64 %t2289, 1
  br i1 %t2290, label %then648, label %else649
then648:
  %t2291 = load i64, ptr @"emit.internal:rd-number"
  %t2292 = call fastcc i64 @"emit.internal:code:rd-number"(i64 %t2291, i64 2, i64 %a0, i64 %t2283, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2293 = call i64 @rt_symbol_p(i64 %t2292)
  %t2294 = icmp ne i64 %t2293, 1
  br i1 %t2294, label %then650, label %else651
then650:
  ret i64 1
else651:
  ret i64 %t2292
else649:
  %t2295 = ptrtoint ptr @.str.obj.194 to i64
  %t2296 = or i64 %t2295, 7
  %t2297 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2297)
  %t2298 = and i64 %t2297, -8
  %t2299 = inttoptr i64 %t2298 to ptr
  %t2300 = load i64, ptr %t2299
  %t2301 = inttoptr i64 %t2300 to ptr
  %t2302 = musttail call fastcc i64 %t2301(i64 %t2297, i64 2, i64 %t2296, i64 %t2283, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2302
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2303 = call i64 @rt_null_p(i64 2)
  %t2304 = icmp ne i64 %t2303, 1
  br i1 %t2304, label %then652, label %else653
then652:
  br label %merge654
else653:
  %t2305 = call i64 @rt_car(i64 2)
  br label %merge654
merge654:
  %t2306 = phi i64 [ 80, %then652 ], [ %t2305, %else653 ]
  %t2307 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2307)
  %t2308 = and i64 %t2307, -8
  %t2309 = inttoptr i64 %t2308 to ptr
  %t2310 = load i64, ptr %t2309
  %t2311 = inttoptr i64 %t2310 to ptr
  %t2312 = call fastcc i64%t2311(i64 %t2307, i64 1, i64 %t2306, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2313 = icmp ne i64 %t2312, 1
  br i1 %t2313, label %then655, label %else656
then655:
  %t2314 = load i64, ptr @"emit.internal:rd-number"
  %t2315 = call fastcc i64 @"emit.internal:code:rd-number"(i64 %t2314, i64 2, i64 %a0, i64 %t2306, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2316 = call i64 @rt_symbol_p(i64 %t2315)
  %t2317 = icmp ne i64 %t2316, 1
  br i1 %t2317, label %then657, label %else658
then657:
  ret i64 1
else658:
  ret i64 %t2315
else656:
  %t2318 = ptrtoint ptr @.str.obj.194 to i64
  %t2319 = or i64 %t2318, 7
  %t2320 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2320)
  %t2321 = and i64 %t2320, -8
  %t2322 = inttoptr i64 %t2321 to ptr
  %t2323 = load i64, ptr %t2322
  %t2324 = inttoptr i64 %t2323 to ptr
  %t2325 = musttail call fastcc i64 %t2324(i64 %t2320, i64 2, i64 %t2319, i64 %t2306, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2325
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cstring->number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2326 = icmp ne i64 1, 1
  br i1 %t2326, label %then659, label %else660
then659:
  br label %merge661
else660:
  br label %merge661
merge661:
  %t2327 = phi i64 [ 80, %then659 ], [ %a1, %else660 ]
  %t2328 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2328)
  %t2329 = and i64 %t2328, -8
  %t2330 = inttoptr i64 %t2329 to ptr
  %t2331 = load i64, ptr %t2330
  %t2332 = inttoptr i64 %t2331 to ptr
  %t2333 = call fastcc i64%t2332(i64 %t2328, i64 1, i64 %t2327, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2334 = icmp ne i64 %t2333, 1
  br i1 %t2334, label %then662, label %else663
then662:
  %t2335 = load i64, ptr @"emit.internal:rd-number"
  %t2336 = call fastcc i64 @"emit.internal:code:rd-number"(i64 %t2335, i64 2, i64 %a0, i64 %t2327, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2337 = call i64 @rt_symbol_p(i64 %t2336)
  %t2338 = icmp ne i64 %t2337, 1
  br i1 %t2338, label %then664, label %else665
then664:
  ret i64 1
else665:
  ret i64 %t2336
else663:
  %t2339 = ptrtoint ptr @.str.obj.194 to i64
  %t2340 = or i64 %t2339, 7
  %t2341 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2341)
  %t2342 = and i64 %t2341, -8
  %t2343 = inttoptr i64 %t2342 to ptr
  %t2344 = load i64, ptr %t2343
  %t2345 = inttoptr i64 %t2344 to ptr
  %t2346 = musttail call fastcc i64 %t2345(i64 %t2341, i64 2, i64 %t2340, i64 %t2327, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2346
}

define fastcc i64 @"scheme.base:code:%raise-kinded"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2350 = icmp eq i64 %argc, 3
  br i1 %t2350, label %argok667, label %arityerr666
arityerr666:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.196)
  unreachable
argok667:
  %t2351 = call i64 @rt_string_p(i64 %a1)
  %t2352 = icmp ne i64 %t2351, 1
  br i1 %t2352, label %then668, label %else669
then668:
  %t2353 = call i64 @rt_make_error_object_kind(i64 %a1, i64 %a2, i64 %a0)
  %t2354 = load i64, ptr @"scheme.base:raise"
  call void @rt_check_callable(i64 %t2354)
  %t2355 = and i64 %t2354, -8
  %t2356 = inttoptr i64 %t2355 to ptr
  %t2357 = load i64, ptr %t2356
  %t2358 = inttoptr i64 %t2357 to ptr
  %t2359 = musttail call fastcc i64 %t2358(i64 %t2354, i64 1, i64 %t2353, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2359
else669:
  %t2360 = call i64 @rt_symbol_to_string(i64 %a1)
  %t2361 = ptrtoint ptr @.str.obj.198 to i64
  %t2362 = or i64 %t2361, 7
  %t2363 = call i64 @rt_car(i64 %a2)
  %t2364 = call i64 @rt_string_append(i64 %t2362, i64 %t2363)
  %t2365 = call i64 @rt_string_append(i64 %t2360, i64 %t2364)
  %t2366 = call i64 @rt_cdr(i64 %a2)
  %t2367 = call i64 @rt_make_error_object_kind(i64 %t2365, i64 %t2366, i64 %a0)
  %t2368 = load i64, ptr @"scheme.base:raise"
  call void @rt_check_callable(i64 %t2368)
  %t2369 = and i64 %t2368, -8
  %t2370 = inttoptr i64 %t2369 to ptr
  %t2371 = load i64, ptr %t2370
  %t2372 = inttoptr i64 %t2371 to ptr
  %t2373 = musttail call fastcc i64 %t2372(i64 %t2368, i64 1, i64 %t2367, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2373
}

define fastcc i64 @"scheme.base:code:error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2377 = icmp sge i64 %argc, 1
  br i1 %t2377, label %argok671, label %arityerr670
arityerr670:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.200)
  unreachable
argok671:
  %t2378 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2378
  %t2379 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2379
  %t2380 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2380
  %t2381 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2381
  %t2382 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2382
  %t2383 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2383
  %t2384 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2384
  %t2385 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2385
  %t2386 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t2387 = load i64, ptr @.sym.slot.202
  %t2388 = icmp eq i64 %t2387, 0
  br i1 %t2388, label %intern672, label %interned673
intern672:
  %t2389 = call i64 @rt_intern(ptr @.str.sym.201)
  store i64 %t2389, ptr @.sym.slot.202
  br label %interned673
interned673:
  %t2390 = phi i64 [ %t2387, %argok671 ], [ %t2389, %intern672 ]
  %t2391 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2391)
  %t2392 = and i64 %t2391, -8
  %t2393 = inttoptr i64 %t2392 to ptr
  %t2394 = load i64, ptr %t2393
  %t2395 = inttoptr i64 %t2394 to ptr
  %t2396 = musttail call fastcc i64 %t2395(i64 %t2391, i64 3, i64 %t2390, i64 %a0, i64 %t2386, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2396
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cerror"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2397 = load i64, ptr @.sym.slot.202
  %t2398 = icmp eq i64 %t2397, 0
  br i1 %t2398, label %intern674, label %interned675
intern674:
  %t2399 = call i64 @rt_intern(ptr @.str.sym.201)
  store i64 %t2399, ptr @.sym.slot.202
  br label %interned675
interned675:
  %t2400 = phi i64 [ %t2397, %entry ], [ %t2399, %intern674 ]
  %t2401 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2401)
  %t2402 = and i64 %t2401, -8
  %t2403 = inttoptr i64 %t2402 to ptr
  %t2404 = load i64, ptr %t2403
  %t2405 = inttoptr i64 %t2404 to ptr
  %t2406 = musttail call fastcc i64 %t2405(i64 %t2401, i64 3, i64 %t2400, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2406
}

define fastcc i64 @"scheme.base:code:%read-error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2410 = icmp sge i64 %argc, 1
  br i1 %t2410, label %argok677, label %arityerr676
arityerr676:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.204)
  unreachable
argok677:
  %t2411 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2411
  %t2412 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2412
  %t2413 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2413
  %t2414 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2414
  %t2415 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2415
  %t2416 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2416
  %t2417 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2417
  %t2418 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2418
  %t2419 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t2420 = load i64, ptr @.sym.slot.206
  %t2421 = icmp eq i64 %t2420, 0
  br i1 %t2421, label %intern678, label %interned679
intern678:
  %t2422 = call i64 @rt_intern(ptr @.str.sym.205)
  store i64 %t2422, ptr @.sym.slot.206
  br label %interned679
interned679:
  %t2423 = phi i64 [ %t2420, %argok677 ], [ %t2422, %intern678 ]
  %t2424 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2424)
  %t2425 = and i64 %t2424, -8
  %t2426 = inttoptr i64 %t2425 to ptr
  %t2427 = load i64, ptr %t2426
  %t2428 = inttoptr i64 %t2427 to ptr
  %t2429 = musttail call fastcc i64 %t2428(i64 %t2424, i64 3, i64 %t2423, i64 %a0, i64 %t2419, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2429
}

define fastcc i64 @"min-entry:$scheme.base$ccode$c%read-error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2430 = load i64, ptr @.sym.slot.206
  %t2431 = icmp eq i64 %t2430, 0
  br i1 %t2431, label %intern680, label %interned681
intern680:
  %t2432 = call i64 @rt_intern(ptr @.str.sym.205)
  store i64 %t2432, ptr @.sym.slot.206
  br label %interned681
interned681:
  %t2433 = phi i64 [ %t2430, %entry ], [ %t2432, %intern680 ]
  %t2434 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2434)
  %t2435 = and i64 %t2434, -8
  %t2436 = inttoptr i64 %t2435 to ptr
  %t2437 = load i64, ptr %t2436
  %t2438 = inttoptr i64 %t2437 to ptr
  %t2439 = musttail call fastcc i64 %t2438(i64 %t2434, i64 3, i64 %t2433, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2439
}

define fastcc i64 @"scheme.base:code_656"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2443 = icmp eq i64 %argc, 0
  br i1 %t2443, label %argok683, label %arityerr682
arityerr682:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok683:
  %t2444 = call i64 @rt_trap_object()
  %t2445 = load i64, ptr @"scheme.base:raise"
  call void @rt_check_callable(i64 %t2445)
  %t2446 = and i64 %t2445, -8
  %t2447 = inttoptr i64 %t2446 to ptr
  %t2448 = load i64, ptr %t2447
  %t2449 = inttoptr i64 %t2448 to ptr
  %t2450 = musttail call fastcc i64 %t2449(i64 %t2445, i64 1, i64 %t2444, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2450
}

define fastcc i64 @"scheme.base:code_665"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2455 = icmp sge i64 %argc, 0
  br i1 %t2455, label %argok685, label %arityerr684
arityerr684:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok685:
  %t2456 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2456
  %t2457 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2457
  %t2458 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2458
  %t2459 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2459
  %t2460 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2460
  %t2461 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2461
  %t2462 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2462
  %t2463 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2463
  %t2464 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t2465 = and i64 %self, -8
  %t2466 = inttoptr i64 %t2465 to ptr
  %t2467 = getelementptr i64, ptr %t2466, i64 1
  %t2468 = load i64, ptr %t2467
  %t2469 = call i64 @rt_escape_live_p(i64 %t2468)
  %t2470 = icmp ne i64 %t2469, 1
  br i1 %t2470, label %then686, label %else687
then686:
  %t2471 = and i64 %self, -8
  %t2472 = inttoptr i64 %t2471 to ptr
  %t2473 = getelementptr i64, ptr %t2472, i64 2
  %t2474 = load i64, ptr %t2473
  %t2475 = load i64, ptr @"emit.internal:%unwind-to"
  %t2476 = call fastcc i64 @"emit.internal:code:%unwind-to"(i64 %t2475, i64 1, i64 %t2474, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2477 = and i64 %self, -8
  %t2478 = inttoptr i64 %t2477 to ptr
  %t2479 = getelementptr i64, ptr %t2478, i64 1
  %t2480 = load i64, ptr %t2479
  %t2481 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t2481)
  %t2482 = and i64 %t2481, -8
  %t2483 = inttoptr i64 %t2482 to ptr
  %t2484 = load i64, ptr %t2483
  %t2485 = inttoptr i64 %t2484 to ptr
  %t2486 = call i64 @rt_list_length(i64 %t2464)
  %t2487 = add i64 0, %t2486
  %t2488 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t2464, i64 8)
  %t2500 = getelementptr i64, ptr %t2488, i64 0
  %t2492 = load i64, ptr %t2500
  %t2501 = getelementptr i64, ptr %t2488, i64 1
  %t2493 = load i64, ptr %t2501
  %t2502 = getelementptr i64, ptr %t2488, i64 2
  %t2494 = load i64, ptr %t2502
  %t2503 = getelementptr i64, ptr %t2488, i64 3
  %t2495 = load i64, ptr %t2503
  %t2504 = getelementptr i64, ptr %t2488, i64 4
  %t2496 = load i64, ptr %t2504
  %t2505 = getelementptr i64, ptr %t2488, i64 5
  %t2497 = load i64, ptr %t2505
  %t2506 = getelementptr i64, ptr %t2488, i64 6
  %t2498 = load i64, ptr %t2506
  %t2507 = getelementptr i64, ptr %t2488, i64 7
  %t2499 = load i64, ptr %t2507
  %t2489 = icmp sgt i64 %t2487, 8
  %t2490 = getelementptr i64, ptr %t2488, i64 8
  %t2491 = select i1 %t2489, ptr %t2490, ptr null
  %t2508 = call fastcc i64%t2485(i64 %t2481, i64 %t2487, i64 %t2492, i64 %t2493, i64 %t2494, i64 %t2495, i64 %t2496, i64 %t2497, i64 %t2498, i64 %t2499, ptr %t2491)
  %t2509 = call i64 @rt_escape_to(i64 %t2480, i64 %t2508)
  br label %merge688
else687:
  br label %merge688
merge688:
  %t2510 = phi i64 [ %t2509, %then686 ], [ 1, %else687 ]
  %t2511 = load i64, ptr @.sym.slot.208
  %t2512 = icmp eq i64 %t2511, 0
  br i1 %t2512, label %intern689, label %interned690
intern689:
  %t2513 = call i64 @rt_intern(ptr @.str.sym.207)
  store i64 %t2513, ptr @.sym.slot.208
  br label %interned690
interned690:
  %t2514 = phi i64 [ %t2511, %merge688 ], [ %t2513, %intern689 ]
  %t2515 = ptrtoint ptr @.str.obj.210 to i64
  %t2516 = or i64 %t2515, 7
  %t2517 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2517)
  %t2518 = and i64 %t2517, -8
  %t2519 = inttoptr i64 %t2518 to ptr
  %t2520 = load i64, ptr %t2519
  %t2521 = inttoptr i64 %t2520 to ptr
  %t2522 = musttail call fastcc i64 %t2521(i64 %t2517, i64 2, i64 %t2514, i64 %t2516, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2522
}

define fastcc i64 @"min-entry:$scheme.base$ccode_665"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2523 = and i64 %self, -8
  %t2524 = inttoptr i64 %t2523 to ptr
  %t2525 = getelementptr i64, ptr %t2524, i64 1
  %t2526 = load i64, ptr %t2525
  %t2527 = call i64 @rt_escape_live_p(i64 %t2526)
  %t2528 = icmp ne i64 %t2527, 1
  br i1 %t2528, label %then691, label %else692
then691:
  %t2529 = and i64 %self, -8
  %t2530 = inttoptr i64 %t2529 to ptr
  %t2531 = getelementptr i64, ptr %t2530, i64 2
  %t2532 = load i64, ptr %t2531
  %t2533 = load i64, ptr @"emit.internal:%unwind-to"
  %t2534 = call fastcc i64 @"emit.internal:code:%unwind-to"(i64 %t2533, i64 1, i64 %t2532, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2535 = and i64 %self, -8
  %t2536 = inttoptr i64 %t2535 to ptr
  %t2537 = getelementptr i64, ptr %t2536, i64 1
  %t2538 = load i64, ptr %t2537
  %t2539 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t2539)
  %t2540 = and i64 %t2539, -8
  %t2541 = inttoptr i64 %t2540 to ptr
  %t2542 = load i64, ptr %t2541
  %t2543 = inttoptr i64 %t2542 to ptr
  %t2544 = call i64 @rt_list_length(i64 2)
  %t2545 = add i64 0, %t2544
  %t2546 = call ptr @rt_apply_argv(i64 0, ptr null, i64 2, i64 8)
  %t2558 = getelementptr i64, ptr %t2546, i64 0
  %t2550 = load i64, ptr %t2558
  %t2559 = getelementptr i64, ptr %t2546, i64 1
  %t2551 = load i64, ptr %t2559
  %t2560 = getelementptr i64, ptr %t2546, i64 2
  %t2552 = load i64, ptr %t2560
  %t2561 = getelementptr i64, ptr %t2546, i64 3
  %t2553 = load i64, ptr %t2561
  %t2562 = getelementptr i64, ptr %t2546, i64 4
  %t2554 = load i64, ptr %t2562
  %t2563 = getelementptr i64, ptr %t2546, i64 5
  %t2555 = load i64, ptr %t2563
  %t2564 = getelementptr i64, ptr %t2546, i64 6
  %t2556 = load i64, ptr %t2564
  %t2565 = getelementptr i64, ptr %t2546, i64 7
  %t2557 = load i64, ptr %t2565
  %t2547 = icmp sgt i64 %t2545, 8
  %t2548 = getelementptr i64, ptr %t2546, i64 8
  %t2549 = select i1 %t2547, ptr %t2548, ptr null
  %t2566 = call fastcc i64%t2543(i64 %t2539, i64 %t2545, i64 %t2550, i64 %t2551, i64 %t2552, i64 %t2553, i64 %t2554, i64 %t2555, i64 %t2556, i64 %t2557, ptr %t2549)
  %t2567 = call i64 @rt_escape_to(i64 %t2538, i64 %t2566)
  br label %merge693
else692:
  br label %merge693
merge693:
  %t2568 = phi i64 [ %t2567, %then691 ], [ 1, %else692 ]
  %t2569 = load i64, ptr @.sym.slot.208
  %t2570 = icmp eq i64 %t2569, 0
  br i1 %t2570, label %intern694, label %interned695
intern694:
  %t2571 = call i64 @rt_intern(ptr @.str.sym.207)
  store i64 %t2571, ptr @.sym.slot.208
  br label %interned695
interned695:
  %t2572 = phi i64 [ %t2569, %merge693 ], [ %t2571, %intern694 ]
  %t2573 = ptrtoint ptr @.str.obj.210 to i64
  %t2574 = or i64 %t2573, 7
  %t2575 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2575)
  %t2576 = and i64 %t2575, -8
  %t2577 = inttoptr i64 %t2576 to ptr
  %t2578 = load i64, ptr %t2577
  %t2579 = inttoptr i64 %t2578 to ptr
  %t2580 = musttail call fastcc i64 %t2579(i64 %t2575, i64 2, i64 %t2572, i64 %t2574, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2580
}

define fastcc i64 @"scheme.base:code_663"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2581 = icmp eq i64 %argc, 0
  br i1 %t2581, label %argok697, label %arityerr696
arityerr696:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok697:
  %t2582 = call i64 @rt_escape_frame()
  %t2583 = and i64 %self, -8
  %t2584 = inttoptr i64 %t2583 to ptr
  %t2585 = getelementptr i64, ptr %t2584, i64 2
  %t2586 = load i64, ptr %t2585
  %t2587 = call ptr @rt_alloc_words(i64 3)
  %t2588 = ptrtoint ptr %t2587 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_665" to i64), ptr %t2587
  %t2589 = getelementptr i64, ptr %t2587, i64 1
  store i64 %t2582, ptr %t2589
  %t2590 = getelementptr i64, ptr %t2587, i64 2
  store i64 %t2586, ptr %t2590
  %t2591 = or i64 %t2588, 4
  %t2592 = and i64 %self, -8
  %t2593 = inttoptr i64 %t2592 to ptr
  %t2594 = getelementptr i64, ptr %t2593, i64 1
  %t2595 = load i64, ptr %t2594
  call void @rt_check_callable(i64 %t2595)
  %t2596 = and i64 %t2595, -8
  %t2597 = inttoptr i64 %t2596 to ptr
  %t2598 = load i64, ptr %t2597
  %t2599 = inttoptr i64 %t2598 to ptr
  %t2600 = musttail call fastcc i64 %t2599(i64 %t2595, i64 1, i64 %t2591, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2600
}

define fastcc i64 @"scheme.base:code:call-with-current-continuation"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2601 = icmp eq i64 %argc, 1
  br i1 %t2601, label %argok699, label %arityerr698
arityerr698:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.212)
  unreachable
argok699:
  %t2602 = load i64, ptr @"emit.internal:*winds*"
  %t2603 = call ptr @rt_alloc_words(i64 3)
  %t2604 = ptrtoint ptr %t2603 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_663" to i64), ptr %t2603
  %t2605 = getelementptr i64, ptr %t2603, i64 1
  store i64 %a0, ptr %t2605
  %t2606 = getelementptr i64, ptr %t2603, i64 2
  store i64 %t2602, ptr %t2606
  %t2607 = or i64 %t2604, 4
  %t2608 = call i64 @rt_run_guarded(ptr @__apply0, i64 %t2607)
  %t2609 = call i64 @rt_cdr(i64 %t2608)
  ret i64 %t2609
}

define fastcc i64 @"scheme.base:code:call/cc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2613 = icmp eq i64 %argc, 1
  br i1 %t2613, label %argok701, label %arityerr700
arityerr700:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.214)
  unreachable
argok701:
  %t2614 = load i64, ptr @"scheme.base:call-with-current-continuation"
  call void @rt_check_callable(i64 %t2614)
  %t2615 = and i64 %t2614, -8
  %t2616 = inttoptr i64 %t2615 to ptr
  %t2617 = load i64, ptr %t2616
  %t2618 = inttoptr i64 %t2617 to ptr
  %t2619 = musttail call fastcc i64 %t2618(i64 %t2614, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2619
}

define fastcc i64 @"scheme.base:code_673"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2623 = icmp eq i64 %argc, 0
  br i1 %t2623, label %argok703, label %arityerr702
arityerr702:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok703:
  %t2624 = and i64 %self, -8
  %t2625 = inttoptr i64 %t2624 to ptr
  %t2626 = getelementptr i64, ptr %t2625, i64 1
  %t2627 = load i64, ptr %t2626
  %t2628 = and i64 %self, -8
  %t2629 = inttoptr i64 %t2628 to ptr
  %t2630 = getelementptr i64, ptr %t2629, i64 2
  %t2631 = load i64, ptr %t2630
  %t2632 = call i64 @rt_cons(i64 %t2627, i64 %t2631)
  %t2633 = call i64 @rt_root_slot(ptr @"scheme.base:*handlers*", i64 %t2632)
  store i64 %t2633, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code_675"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2634 = icmp eq i64 %argc, 0
  br i1 %t2634, label %argok705, label %arityerr704
arityerr704:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok705:
  %t2635 = and i64 %self, -8
  %t2636 = inttoptr i64 %t2635 to ptr
  %t2637 = getelementptr i64, ptr %t2636, i64 1
  %t2638 = load i64, ptr %t2637
  %t2639 = call i64 @rt_root_slot(ptr @"scheme.base:*handlers*", i64 %t2638)
  store i64 %t2639, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code:with-exception-handler"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2640 = icmp eq i64 %argc, 2
  br i1 %t2640, label %argok707, label %arityerr706
arityerr706:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.216)
  unreachable
argok707:
  %t2641 = load i64, ptr @"scheme.base:*handlers*"
  %t2642 = call ptr @rt_alloc_words(i64 3)
  %t2643 = ptrtoint ptr %t2642 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_673" to i64), ptr %t2642
  %t2644 = getelementptr i64, ptr %t2642, i64 1
  store i64 %a0, ptr %t2644
  %t2645 = getelementptr i64, ptr %t2642, i64 2
  store i64 %t2641, ptr %t2645
  %t2646 = or i64 %t2643, 4
  %t2647 = call ptr @rt_alloc_words(i64 2)
  %t2648 = ptrtoint ptr %t2647 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_675" to i64), ptr %t2647
  %t2649 = getelementptr i64, ptr %t2647, i64 1
  store i64 %t2641, ptr %t2649
  %t2650 = or i64 %t2648, 4
  %t2651 = load i64, ptr @"emit.internal:dynamic-wind"
  %t2652 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t2651, i64 3, i64 %t2646, i64 %a1, i64 %t2650, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2652
}

define fastcc i64 @"scheme.base:code:raise"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2656 = icmp eq i64 %argc, 1
  br i1 %t2656, label %argok709, label %arityerr708
arityerr708:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.218)
  unreachable
argok709:
  %t2657 = load i64, ptr @"scheme.base:*handlers*"
  %t2658 = call i64 @rt_null_p(i64 %t2657)
  %t2659 = icmp ne i64 %t2658, 1
  br i1 %t2659, label %then710, label %else711
then710:
  %t2660 = call i64 @rt_raise(i64 %a0)
  ret i64 %t2660
else711:
  %t2661 = load i64, ptr @"scheme.base:*handlers*"
  %t2662 = call i64 @rt_car(i64 %t2661)
  %t2663 = load i64, ptr @"scheme.base:*handlers*"
  %t2664 = load i64, ptr @"scheme.base:*handlers*"
  %t2665 = call i64 @rt_cdr(i64 %t2664)
  %t2666 = call i64 @rt_root_slot(ptr @"scheme.base:*handlers*", i64 %t2665)
  store i64 %t2666, ptr @"scheme.base:*handlers*"
  call void @rt_check_callable(i64 %t2662)
  %t2667 = and i64 %t2662, -8
  %t2668 = inttoptr i64 %t2667 to ptr
  %t2669 = load i64, ptr %t2668
  %t2670 = inttoptr i64 %t2669 to ptr
  %t2671 = call fastcc i64%t2670(i64 %t2662, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2672 = load i64, ptr @"scheme.base:*handlers*"
  %t2673 = call i64 @rt_null_p(i64 %t2672)
  %t2674 = icmp ne i64 %t2673, 1
  br i1 %t2674, label %then712, label %else713
then712:
  %t2675 = call i64 @rt_root_slot(ptr @"scheme.base:*handlers*", i64 %t2663)
  store i64 %t2675, ptr @"scheme.base:*handlers*"
  %t2676 = call i64 @rt_raise(i64 %a0)
  ret i64 %t2676
else713:
  %t2677 = ptrtoint ptr @.str.obj.220 to i64
  %t2678 = or i64 %t2677, 7
  %t2679 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2679)
  %t2680 = and i64 %t2679, -8
  %t2681 = inttoptr i64 %t2680 to ptr
  %t2682 = load i64, ptr %t2681
  %t2683 = inttoptr i64 %t2682 to ptr
  %t2684 = musttail call fastcc i64 %t2683(i64 %t2679, i64 2, i64 %t2678, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2684
}

define fastcc i64 @"scheme.base:code_685"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2688 = icmp eq i64 %argc, 0
  br i1 %t2688, label %argok715, label %arityerr714
arityerr714:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok715:
  %t2689 = and i64 %self, -8
  %t2690 = inttoptr i64 %t2689 to ptr
  %t2691 = getelementptr i64, ptr %t2690, i64 1
  %t2692 = load i64, ptr %t2691
  %t2693 = call i64 @rt_cdr(i64 %t2692)
  %t2694 = call i64 @rt_root_slot(ptr @"scheme.base:*handlers*", i64 %t2693)
  store i64 %t2694, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code_687"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2695 = icmp eq i64 %argc, 0
  br i1 %t2695, label %argok717, label %arityerr716
arityerr716:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok717:
  %t2696 = and i64 %self, -8
  %t2697 = inttoptr i64 %t2696 to ptr
  %t2698 = getelementptr i64, ptr %t2697, i64 2
  %t2699 = load i64, ptr %t2698
  %t2700 = and i64 %self, -8
  %t2701 = inttoptr i64 %t2700 to ptr
  %t2702 = getelementptr i64, ptr %t2701, i64 1
  %t2703 = load i64, ptr %t2702
  call void @rt_check_callable(i64 %t2703)
  %t2704 = and i64 %t2703, -8
  %t2705 = inttoptr i64 %t2704 to ptr
  %t2706 = load i64, ptr %t2705
  %t2707 = inttoptr i64 %t2706 to ptr
  %t2708 = musttail call fastcc i64 %t2707(i64 %t2703, i64 1, i64 %t2699, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2708
}

define fastcc i64 @"scheme.base:code_689"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2709 = icmp eq i64 %argc, 0
  br i1 %t2709, label %argok719, label %arityerr718
arityerr718:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok719:
  %t2710 = and i64 %self, -8
  %t2711 = inttoptr i64 %t2710 to ptr
  %t2712 = getelementptr i64, ptr %t2711, i64 1
  %t2713 = load i64, ptr %t2712
  %t2714 = call i64 @rt_root_slot(ptr @"scheme.base:*handlers*", i64 %t2713)
  store i64 %t2714, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code:raise-continuable"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2715 = icmp eq i64 %argc, 1
  br i1 %t2715, label %argok721, label %arityerr720
arityerr720:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.222)
  unreachable
argok721:
  %t2716 = load i64, ptr @"scheme.base:*handlers*"
  %t2717 = call i64 @rt_null_p(i64 %t2716)
  %t2718 = icmp ne i64 %t2717, 1
  br i1 %t2718, label %then722, label %else723
then722:
  %t2719 = call i64 @rt_raise(i64 %a0)
  ret i64 %t2719
else723:
  %t2720 = load i64, ptr @"scheme.base:*handlers*"
  %t2721 = call i64 @rt_car(i64 %t2720)
  %t2722 = load i64, ptr @"scheme.base:*handlers*"
  %t2723 = call ptr @rt_alloc_words(i64 2)
  %t2724 = ptrtoint ptr %t2723 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_685" to i64), ptr %t2723
  %t2725 = getelementptr i64, ptr %t2723, i64 1
  store i64 %t2722, ptr %t2725
  %t2726 = or i64 %t2724, 4
  %t2727 = call ptr @rt_alloc_words(i64 3)
  %t2728 = ptrtoint ptr %t2727 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_687" to i64), ptr %t2727
  %t2729 = getelementptr i64, ptr %t2727, i64 1
  store i64 %t2721, ptr %t2729
  %t2730 = getelementptr i64, ptr %t2727, i64 2
  store i64 %a0, ptr %t2730
  %t2731 = or i64 %t2728, 4
  %t2732 = call ptr @rt_alloc_words(i64 2)
  %t2733 = ptrtoint ptr %t2732 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_689" to i64), ptr %t2732
  %t2734 = getelementptr i64, ptr %t2732, i64 1
  store i64 %t2722, ptr %t2734
  %t2735 = or i64 %t2733, 4
  %t2736 = load i64, ptr @"emit.internal:dynamic-wind"
  %t2737 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t2736, i64 3, i64 %t2726, i64 %t2731, i64 %t2735, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2737
}

define fastcc i64 @"scheme.base:code:features"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2741 = icmp eq i64 %argc, 0
  br i1 %t2741, label %argok725, label %arityerr724
arityerr724:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.224)
  unreachable
argok725:
  %t2742 = call i64 @rt_cons(i64 17, i64 17)
  %t2743 = load i64, ptr @.sym.slot.226
  %t2744 = icmp eq i64 %t2743, 0
  br i1 %t2744, label %intern726, label %interned727
intern726:
  %t2745 = call i64 @rt_intern(ptr @.str.sym.225)
  store i64 %t2745, ptr @.sym.slot.226
  br label %interned727
interned727:
  %t2746 = phi i64 [ %t2743, %argok725 ], [ %t2745, %intern726 ]
  %t2747 = call i64 @rt_set_car(i64 %t2742, i64 %t2746)
  %t2748 = call i64 @rt_cons(i64 17, i64 17)
  %t2749 = load i64, ptr @.sym.slot.228
  %t2750 = icmp eq i64 %t2749, 0
  br i1 %t2750, label %intern728, label %interned729
intern728:
  %t2751 = call i64 @rt_intern(ptr @.str.sym.227)
  store i64 %t2751, ptr @.sym.slot.228
  br label %interned729
interned729:
  %t2752 = phi i64 [ %t2749, %interned727 ], [ %t2751, %intern728 ]
  %t2753 = call i64 @rt_set_car(i64 %t2748, i64 %t2752)
  %t2754 = call i64 @rt_cons(i64 17, i64 17)
  %t2755 = load i64, ptr @.sym.slot.230
  %t2756 = icmp eq i64 %t2755, 0
  br i1 %t2756, label %intern730, label %interned731
intern730:
  %t2757 = call i64 @rt_intern(ptr @.str.sym.229)
  store i64 %t2757, ptr @.sym.slot.230
  br label %interned731
interned731:
  %t2758 = phi i64 [ %t2755, %interned729 ], [ %t2757, %intern730 ]
  %t2759 = call i64 @rt_set_car(i64 %t2754, i64 %t2758)
  %t2760 = call i64 @rt_cons(i64 17, i64 17)
  %t2761 = load i64, ptr @.sym.slot.232
  %t2762 = icmp eq i64 %t2761, 0
  br i1 %t2762, label %intern732, label %interned733
intern732:
  %t2763 = call i64 @rt_intern(ptr @.str.sym.231)
  store i64 %t2763, ptr @.sym.slot.232
  br label %interned733
interned733:
  %t2764 = phi i64 [ %t2761, %interned731 ], [ %t2763, %intern732 ]
  %t2765 = call i64 @rt_set_car(i64 %t2760, i64 %t2764)
  %t2766 = call i64 @rt_cons(i64 17, i64 17)
  %t2767 = load i64, ptr @.sym.slot.234
  %t2768 = icmp eq i64 %t2767, 0
  br i1 %t2768, label %intern734, label %interned735
intern734:
  %t2769 = call i64 @rt_intern(ptr @.str.sym.233)
  store i64 %t2769, ptr @.sym.slot.234
  br label %interned735
interned735:
  %t2770 = phi i64 [ %t2767, %interned733 ], [ %t2769, %intern734 ]
  %t2771 = call i64 @rt_set_car(i64 %t2766, i64 %t2770)
  %t2772 = call i64 @rt_cons(i64 17, i64 17)
  %t2773 = load i64, ptr @.sym.slot.236
  %t2774 = icmp eq i64 %t2773, 0
  br i1 %t2774, label %intern736, label %interned737
intern736:
  %t2775 = call i64 @rt_intern(ptr @.str.sym.235)
  store i64 %t2775, ptr @.sym.slot.236
  br label %interned737
interned737:
  %t2776 = phi i64 [ %t2773, %interned735 ], [ %t2775, %intern736 ]
  %t2777 = call i64 @rt_set_car(i64 %t2772, i64 %t2776)
  %t2778 = call i64 @rt_cons(i64 17, i64 17)
  %t2779 = load i64, ptr @.sym.slot.238
  %t2780 = icmp eq i64 %t2779, 0
  br i1 %t2780, label %intern738, label %interned739
intern738:
  %t2781 = call i64 @rt_intern(ptr @.str.sym.237)
  store i64 %t2781, ptr @.sym.slot.238
  br label %interned739
interned739:
  %t2782 = phi i64 [ %t2779, %interned737 ], [ %t2781, %intern738 ]
  %t2783 = call i64 @rt_set_car(i64 %t2778, i64 %t2782)
  %t2784 = call i64 @rt_cons(i64 17, i64 17)
  %t2785 = load i64, ptr @.sym.slot.240
  %t2786 = icmp eq i64 %t2785, 0
  br i1 %t2786, label %intern740, label %interned741
intern740:
  %t2787 = call i64 @rt_intern(ptr @.str.sym.239)
  store i64 %t2787, ptr @.sym.slot.240
  br label %interned741
interned741:
  %t2788 = phi i64 [ %t2785, %interned739 ], [ %t2787, %intern740 ]
  %t2789 = call i64 @rt_set_car(i64 %t2784, i64 %t2788)
  %t2790 = call i64 @rt_cons(i64 17, i64 17)
  %t2791 = load i64, ptr @.sym.slot.242
  %t2792 = icmp eq i64 %t2791, 0
  br i1 %t2792, label %intern742, label %interned743
intern742:
  %t2793 = call i64 @rt_intern(ptr @.str.sym.241)
  store i64 %t2793, ptr @.sym.slot.242
  br label %interned743
interned743:
  %t2794 = phi i64 [ %t2791, %interned741 ], [ %t2793, %intern742 ]
  %t2795 = call i64 @rt_set_car(i64 %t2790, i64 %t2794)
  %t2796 = call i64 @rt_cons(i64 17, i64 17)
  %t2797 = load i64, ptr @.sym.slot.244
  %t2798 = icmp eq i64 %t2797, 0
  br i1 %t2798, label %intern744, label %interned745
intern744:
  %t2799 = call i64 @rt_intern(ptr @.str.sym.243)
  store i64 %t2799, ptr @.sym.slot.244
  br label %interned745
interned745:
  %t2800 = phi i64 [ %t2797, %interned743 ], [ %t2799, %intern744 ]
  %t2801 = call i64 @rt_set_car(i64 %t2796, i64 %t2800)
  %t2802 = call i64 @rt_cons(i64 17, i64 17)
  %t2803 = load i64, ptr @.sym.slot.246
  %t2804 = icmp eq i64 %t2803, 0
  br i1 %t2804, label %intern746, label %interned747
intern746:
  %t2805 = call i64 @rt_intern(ptr @.str.sym.245)
  store i64 %t2805, ptr @.sym.slot.246
  br label %interned747
interned747:
  %t2806 = phi i64 [ %t2803, %interned745 ], [ %t2805, %intern746 ]
  %t2807 = call i64 @rt_set_car(i64 %t2802, i64 %t2806)
  %t2808 = call i64 @rt_cons(i64 17, i64 17)
  %t2809 = load i64, ptr @.sym.slot.248
  %t2810 = icmp eq i64 %t2809, 0
  br i1 %t2810, label %intern748, label %interned749
intern748:
  %t2811 = call i64 @rt_intern(ptr @.str.sym.247)
  store i64 %t2811, ptr @.sym.slot.248
  br label %interned749
interned749:
  %t2812 = phi i64 [ %t2809, %interned747 ], [ %t2811, %intern748 ]
  %t2813 = call i64 @rt_set_car(i64 %t2808, i64 %t2812)
  %t2814 = call i64 @rt_cons(i64 17, i64 17)
  %t2815 = load i64, ptr @.sym.slot.250
  %t2816 = icmp eq i64 %t2815, 0
  br i1 %t2816, label %intern750, label %interned751
intern750:
  %t2817 = call i64 @rt_intern(ptr @.str.sym.249)
  store i64 %t2817, ptr @.sym.slot.250
  br label %interned751
interned751:
  %t2818 = phi i64 [ %t2815, %interned749 ], [ %t2817, %intern750 ]
  %t2819 = call i64 @rt_set_car(i64 %t2814, i64 %t2818)
  %t2820 = call i64 @rt_set_cdr(i64 %t2814, i64 2)
  %t2821 = call i64 @rt_set_cdr(i64 %t2808, i64 %t2814)
  %t2822 = call i64 @rt_set_cdr(i64 %t2802, i64 %t2808)
  %t2823 = call i64 @rt_set_cdr(i64 %t2796, i64 %t2802)
  %t2824 = call i64 @rt_set_cdr(i64 %t2790, i64 %t2796)
  %t2825 = call i64 @rt_set_cdr(i64 %t2784, i64 %t2790)
  %t2826 = call i64 @rt_set_cdr(i64 %t2778, i64 %t2784)
  %t2827 = call i64 @rt_set_cdr(i64 %t2772, i64 %t2778)
  %t2828 = call i64 @rt_set_cdr(i64 %t2766, i64 %t2772)
  %t2829 = call i64 @rt_set_cdr(i64 %t2760, i64 %t2766)
  %t2830 = call i64 @rt_set_cdr(i64 %t2754, i64 %t2760)
  %t2831 = call i64 @rt_set_cdr(i64 %t2748, i64 %t2754)
  %t2832 = call i64 @rt_set_cdr(i64 %t2742, i64 %t2748)
  %t2833 = call i64 @rt_platform_features()
  %t2834 = load i64, ptr @"scheme.base:append"
  call void @rt_check_callable(i64 %t2834)
  %t2835 = and i64 %t2834, -8
  %t2836 = inttoptr i64 %t2835 to ptr
  %t2837 = load i64, ptr %t2836
  %t2838 = inttoptr i64 %t2837 to ptr
  %t2839 = musttail call fastcc i64 %t2838(i64 %t2834, i64 2, i64 %t2742, i64 %t2833, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2839
}

define fastcc i64 @"scheme.base:code:error-object?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2843 = icmp eq i64 %argc, 1
  br i1 %t2843, label %argok753, label %arityerr752
arityerr752:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.252)
  unreachable
argok753:
  %t2844 = call i64 @rt_error_object_p(i64 %a0)
  ret i64 %t2844
}

define fastcc i64 @"scheme.base:code:error-object-message"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2848 = icmp eq i64 %argc, 1
  br i1 %t2848, label %argok755, label %arityerr754
arityerr754:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.254)
  unreachable
argok755:
  %t2849 = call i64 @rt_error_object_message(i64 %a0)
  ret i64 %t2849
}

define fastcc i64 @"scheme.base:code:error-object-irritants"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2853 = icmp eq i64 %argc, 1
  br i1 %t2853, label %argok757, label %arityerr756
arityerr756:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.256)
  unreachable
argok757:
  %t2854 = call i64 @rt_error_object_irritants(i64 %a0)
  ret i64 %t2854
}

define fastcc i64 @"scheme.base:code:read-error?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2858 = icmp eq i64 %argc, 1
  br i1 %t2858, label %argok759, label %arityerr758
arityerr758:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.258)
  unreachable
argok759:
  %t2859 = call i64 @rt_error_object_p(i64 %a0)
  %t2860 = icmp ne i64 %t2859, 1
  br i1 %t2860, label %then760, label %else761
then760:
  %t2861 = call i64 @rt_error_object_kind(i64 %a0)
  %t2862 = load i64, ptr @.sym.slot.206
  %t2863 = icmp eq i64 %t2862, 0
  br i1 %t2863, label %intern762, label %interned763
intern762:
  %t2864 = call i64 @rt_intern(ptr @.str.sym.205)
  store i64 %t2864, ptr @.sym.slot.206
  br label %interned763
interned763:
  %t2865 = phi i64 [ %t2862, %then760 ], [ %t2864, %intern762 ]
  %t2866 = call i64 @rt_eq_p(i64 %t2861, i64 %t2865)
  ret i64 %t2866
else761:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:file-error?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2870 = icmp eq i64 %argc, 1
  br i1 %t2870, label %argok765, label %arityerr764
arityerr764:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.260)
  unreachable
argok765:
  %t2871 = call i64 @rt_error_object_p(i64 %a0)
  %t2872 = icmp ne i64 %t2871, 1
  br i1 %t2872, label %then766, label %else767
then766:
  %t2873 = call i64 @rt_error_object_kind(i64 %a0)
  %t2874 = load i64, ptr @.sym.slot.262
  %t2875 = icmp eq i64 %t2874, 0
  br i1 %t2875, label %intern768, label %interned769
intern768:
  %t2876 = call i64 @rt_intern(ptr @.str.sym.261)
  store i64 %t2876, ptr @.sym.slot.262
  br label %interned769
interned769:
  %t2877 = phi i64 [ %t2874, %then766 ], [ %t2876, %intern768 ]
  %t2878 = call i64 @rt_eq_p(i64 %t2873, i64 %t2877)
  ret i64 %t2878
else767:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_714"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2882 = icmp eq i64 %argc, 1
  br i1 %t2882, label %argok771, label %arityerr770
arityerr770:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok771:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_716"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2883 = icmp eq i64 %argc, 1
  br i1 %t2883, label %argok773, label %arityerr772
arityerr772:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok773:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_718"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2884 = icmp sge i64 %argc, 0
  br i1 %t2884, label %argok775, label %arityerr774
arityerr774:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok775:
  %t2885 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2885
  %t2886 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2886
  %t2887 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2887
  %t2888 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2888
  %t2889 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2889
  %t2890 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2890
  %t2891 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2891
  %t2892 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2892
  %t2893 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t2894 = call i64 @rt_null_p(i64 %t2893)
  %t2895 = icmp ne i64 %t2894, 1
  br i1 %t2895, label %then776, label %else777
then776:
  %t2896 = and i64 %self, -8
  %t2897 = inttoptr i64 %t2896 to ptr
  %t2898 = getelementptr i64, ptr %t2897, i64 1
  %t2899 = load i64, ptr %t2898
  %t2900 = call i64 @rt_vector_ref(i64 %t2899, i64 0)
  ret i64 %t2900
else777:
  %t2901 = call i64 @rt_cdr(i64 %t2893)
  %t2902 = call i64 @rt_null_p(i64 %t2901)
  %t2903 = icmp ne i64 %t2902, 1
  br i1 %t2903, label %then778, label %else779
then778:
  %t2904 = and i64 %self, -8
  %t2905 = inttoptr i64 %t2904 to ptr
  %t2906 = getelementptr i64, ptr %t2905, i64 1
  %t2907 = load i64, ptr %t2906
  %t2908 = call i64 @rt_car(i64 %t2893)
  %t2909 = and i64 %self, -8
  %t2910 = inttoptr i64 %t2909 to ptr
  %t2911 = getelementptr i64, ptr %t2910, i64 2
  %t2912 = load i64, ptr %t2911
  call void @rt_check_callable(i64 %t2912)
  %t2913 = and i64 %t2912, -8
  %t2914 = inttoptr i64 %t2913 to ptr
  %t2915 = load i64, ptr %t2914
  %t2916 = inttoptr i64 %t2915 to ptr
  %t2917 = call fastcc i64%t2916(i64 %t2912, i64 1, i64 %t2908, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2918 = call i64 @rt_vector_set(i64 %t2907, i64 0, i64 %t2917)
  ret i64 %t2918
else779:
  %t2919 = and i64 %self, -8
  %t2920 = inttoptr i64 %t2919 to ptr
  %t2921 = getelementptr i64, ptr %t2920, i64 1
  %t2922 = load i64, ptr %t2921
  %t2923 = call i64 @rt_car(i64 %t2893)
  %t2924 = call i64 @rt_vector_set(i64 %t2922, i64 0, i64 %t2923)
  ret i64 %t2924
}

define fastcc i64 @"min-entry:$scheme.base$ccode_718"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2925 = call i64 @rt_null_p(i64 2)
  %t2926 = icmp ne i64 %t2925, 1
  br i1 %t2926, label %then780, label %else781
then780:
  %t2927 = and i64 %self, -8
  %t2928 = inttoptr i64 %t2927 to ptr
  %t2929 = getelementptr i64, ptr %t2928, i64 1
  %t2930 = load i64, ptr %t2929
  %t2931 = call i64 @rt_vector_ref(i64 %t2930, i64 0)
  ret i64 %t2931
else781:
  %t2932 = call i64 @rt_cdr(i64 2)
  %t2933 = call i64 @rt_null_p(i64 %t2932)
  %t2934 = icmp ne i64 %t2933, 1
  br i1 %t2934, label %then782, label %else783
then782:
  %t2935 = and i64 %self, -8
  %t2936 = inttoptr i64 %t2935 to ptr
  %t2937 = getelementptr i64, ptr %t2936, i64 1
  %t2938 = load i64, ptr %t2937
  %t2939 = call i64 @rt_car(i64 2)
  %t2940 = and i64 %self, -8
  %t2941 = inttoptr i64 %t2940 to ptr
  %t2942 = getelementptr i64, ptr %t2941, i64 2
  %t2943 = load i64, ptr %t2942
  call void @rt_check_callable(i64 %t2943)
  %t2944 = and i64 %t2943, -8
  %t2945 = inttoptr i64 %t2944 to ptr
  %t2946 = load i64, ptr %t2945
  %t2947 = inttoptr i64 %t2946 to ptr
  %t2948 = call fastcc i64%t2947(i64 %t2943, i64 1, i64 %t2939, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2949 = call i64 @rt_vector_set(i64 %t2938, i64 0, i64 %t2948)
  ret i64 %t2949
else783:
  %t2950 = and i64 %self, -8
  %t2951 = inttoptr i64 %t2950 to ptr
  %t2952 = getelementptr i64, ptr %t2951, i64 1
  %t2953 = load i64, ptr %t2952
  %t2954 = call i64 @rt_car(i64 2)
  %t2955 = call i64 @rt_vector_set(i64 %t2953, i64 0, i64 %t2954)
  ret i64 %t2955
}

define fastcc i64 @"opt-entry:$scheme.base$ccode_718"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2956 = icmp ne i64 1, 1
  br i1 %t2956, label %then784, label %else785
then784:
  %t2957 = and i64 %self, -8
  %t2958 = inttoptr i64 %t2957 to ptr
  %t2959 = getelementptr i64, ptr %t2958, i64 1
  %t2960 = load i64, ptr %t2959
  %t2961 = call i64 @rt_vector_ref(i64 %t2960, i64 0)
  ret i64 %t2961
else785:
  %t2962 = call i64 @rt_null_p(i64 2)
  %t2963 = icmp ne i64 %t2962, 1
  br i1 %t2963, label %then786, label %else787
then786:
  %t2964 = and i64 %self, -8
  %t2965 = inttoptr i64 %t2964 to ptr
  %t2966 = getelementptr i64, ptr %t2965, i64 1
  %t2967 = load i64, ptr %t2966
  %t2968 = and i64 %self, -8
  %t2969 = inttoptr i64 %t2968 to ptr
  %t2970 = getelementptr i64, ptr %t2969, i64 2
  %t2971 = load i64, ptr %t2970
  call void @rt_check_callable(i64 %t2971)
  %t2972 = and i64 %t2971, -8
  %t2973 = inttoptr i64 %t2972 to ptr
  %t2974 = load i64, ptr %t2973
  %t2975 = inttoptr i64 %t2974 to ptr
  %t2976 = call fastcc i64%t2975(i64 %t2971, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2977 = call i64 @rt_vector_set(i64 %t2967, i64 0, i64 %t2976)
  ret i64 %t2977
else787:
  %t2978 = and i64 %self, -8
  %t2979 = inttoptr i64 %t2978 to ptr
  %t2980 = getelementptr i64, ptr %t2979, i64 1
  %t2981 = load i64, ptr %t2980
  %t2982 = call i64 @rt_vector_set(i64 %t2981, i64 0, i64 %a0)
  ret i64 %t2982
}

define fastcc i64 @"scheme.base:code:make-parameter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2983 = icmp sge i64 %argc, 1
  br i1 %t2983, label %argok789, label %arityerr788
arityerr788:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.264)
  unreachable
argok789:
  %t2984 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2984
  %t2985 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2985
  %t2986 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2986
  %t2987 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2987
  %t2988 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2988
  %t2989 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2989
  %t2990 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2990
  %t2991 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2991
  %t2992 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t2993 = call i64 @rt_null_p(i64 %t2992)
  %t2994 = icmp ne i64 %t2993, 1
  br i1 %t2994, label %then790, label %else791
then790:
  %t2995 = ptrtoint ptr @"clo.scheme.base:code_714" to i64
  %t2996 = or i64 %t2995, 4
  br label %merge792
else791:
  %t2997 = call i64 @rt_car(i64 %t2992)
  br label %merge792
merge792:
  %t2998 = phi i64 [ %t2996, %then790 ], [ %t2997, %else791 ]
  %t2999 = call i64 @rt_make_vector(i64 8, i64 0)
  %t3000 = call i64 @rt_null_p(i64 %t2992)
  %t3001 = icmp ne i64 %t3000, 1
  br i1 %t3001, label %then793, label %else794
then793:
  %t3002 = ptrtoint ptr @"clo.scheme.base:code_716" to i64
  %t3003 = or i64 %t3002, 4
  br label %merge795
else794:
  %t3004 = call i64 @rt_car(i64 %t2992)
  br label %merge795
merge795:
  %t3005 = phi i64 [ %t3003, %then793 ], [ %t3004, %else794 ]
  call void @rt_check_callable(i64 %t3005)
  %t3006 = and i64 %t3005, -8
  %t3007 = inttoptr i64 %t3006 to ptr
  %t3008 = load i64, ptr %t3007
  %t3009 = inttoptr i64 %t3008 to ptr
  %t3010 = call fastcc i64%t3009(i64 %t3005, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3011 = call i64 @rt_vector_set(i64 %t2999, i64 0, i64 %t3010)
  %t3012 = call ptr @rt_alloc_words(i64 3)
  %t3013 = ptrtoint ptr %t3012 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_718" to i64), ptr %t3012
  %t3014 = getelementptr i64, ptr %t3012, i64 1
  store i64 %t2999, ptr %t3014
  %t3015 = getelementptr i64, ptr %t3012, i64 2
  store i64 %t2998, ptr %t3015
  %t3016 = or i64 %t3013, 4
  ret i64 %t3016
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmake-parameter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3017 = call i64 @rt_null_p(i64 2)
  %t3018 = icmp ne i64 %t3017, 1
  br i1 %t3018, label %then796, label %else797
then796:
  %t3019 = ptrtoint ptr @"clo.scheme.base:code_714" to i64
  %t3020 = or i64 %t3019, 4
  br label %merge798
else797:
  %t3021 = call i64 @rt_car(i64 2)
  br label %merge798
merge798:
  %t3022 = phi i64 [ %t3020, %then796 ], [ %t3021, %else797 ]
  %t3023 = call i64 @rt_make_vector(i64 8, i64 0)
  %t3024 = call i64 @rt_null_p(i64 2)
  %t3025 = icmp ne i64 %t3024, 1
  br i1 %t3025, label %then799, label %else800
then799:
  %t3026 = ptrtoint ptr @"clo.scheme.base:code_716" to i64
  %t3027 = or i64 %t3026, 4
  br label %merge801
else800:
  %t3028 = call i64 @rt_car(i64 2)
  br label %merge801
merge801:
  %t3029 = phi i64 [ %t3027, %then799 ], [ %t3028, %else800 ]
  call void @rt_check_callable(i64 %t3029)
  %t3030 = and i64 %t3029, -8
  %t3031 = inttoptr i64 %t3030 to ptr
  %t3032 = load i64, ptr %t3031
  %t3033 = inttoptr i64 %t3032 to ptr
  %t3034 = call fastcc i64%t3033(i64 %t3029, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3035 = call i64 @rt_vector_set(i64 %t3023, i64 0, i64 %t3034)
  %t3036 = call ptr @rt_alloc_words(i64 3)
  %t3037 = ptrtoint ptr %t3036 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_718" to i64), ptr %t3036
  %t3038 = getelementptr i64, ptr %t3036, i64 1
  store i64 %t3023, ptr %t3038
  %t3039 = getelementptr i64, ptr %t3036, i64 2
  store i64 %t3022, ptr %t3039
  %t3040 = or i64 %t3037, 4
  ret i64 %t3040
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cmake-parameter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3041 = icmp ne i64 1, 1
  br i1 %t3041, label %then802, label %else803
then802:
  %t3042 = ptrtoint ptr @"clo.scheme.base:code_714" to i64
  %t3043 = or i64 %t3042, 4
  br label %merge804
else803:
  br label %merge804
merge804:
  %t3044 = phi i64 [ %t3043, %then802 ], [ %a1, %else803 ]
  %t3045 = call i64 @rt_make_vector(i64 8, i64 0)
  %t3046 = icmp ne i64 1, 1
  br i1 %t3046, label %then805, label %else806
then805:
  %t3047 = ptrtoint ptr @"clo.scheme.base:code_716" to i64
  %t3048 = or i64 %t3047, 4
  br label %merge807
else806:
  br label %merge807
merge807:
  %t3049 = phi i64 [ %t3048, %then805 ], [ %a1, %else806 ]
  call void @rt_check_callable(i64 %t3049)
  %t3050 = and i64 %t3049, -8
  %t3051 = inttoptr i64 %t3050 to ptr
  %t3052 = load i64, ptr %t3051
  %t3053 = inttoptr i64 %t3052 to ptr
  %t3054 = call fastcc i64%t3053(i64 %t3049, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3055 = call i64 @rt_vector_set(i64 %t3045, i64 0, i64 %t3054)
  %t3056 = call ptr @rt_alloc_words(i64 3)
  %t3057 = ptrtoint ptr %t3056 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_718" to i64), ptr %t3056
  %t3058 = getelementptr i64, ptr %t3056, i64 1
  store i64 %t3045, ptr %t3058
  %t3059 = getelementptr i64, ptr %t3056, i64 2
  store i64 %t3044, ptr %t3059
  %t3060 = or i64 %t3057, 4
  ret i64 %t3060
}

define fastcc i64 @"scheme.base:code_730"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3064 = icmp eq i64 %argc, 1
  br i1 %t3064, label %argok809, label %arityerr808
arityerr808:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok809:
  call void @rt_check_callable(i64 %a0)
  %t3065 = and i64 %a0, -8
  %t3066 = inttoptr i64 %t3065 to ptr
  %t3067 = load i64, ptr %t3066
  %t3068 = inttoptr i64 %t3067 to ptr
  %t3069 = musttail call fastcc i64 %t3068(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3069
}

define fastcc i64 @"scheme.base:code_734"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3070 = icmp eq i64 %argc, 2
  br i1 %t3070, label %argok811, label %arityerr810
arityerr810:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok811:
  call void @rt_check_callable(i64 %a0)
  %t3071 = and i64 %a0, -8
  %t3072 = inttoptr i64 %t3071 to ptr
  %t3073 = load i64, ptr %t3072
  %t3074 = inttoptr i64 %t3073 to ptr
  %t3075 = musttail call fastcc i64 %t3074(i64 %a0, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3075
}

define fastcc i64 @"scheme.base:code_732"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3076 = icmp eq i64 %argc, 0
  br i1 %t3076, label %argok813, label %arityerr812
arityerr812:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok813:
  %t3077 = ptrtoint ptr @"clo.scheme.base:code_734" to i64
  %t3078 = or i64 %t3077, 4
  %t3079 = and i64 %self, -8
  %t3080 = inttoptr i64 %t3079 to ptr
  %t3081 = getelementptr i64, ptr %t3080, i64 1
  %t3082 = load i64, ptr %t3081
  %t3083 = and i64 %self, -8
  %t3084 = inttoptr i64 %t3083 to ptr
  %t3085 = getelementptr i64, ptr %t3084, i64 2
  %t3086 = load i64, ptr %t3085
  %t3087 = load i64, ptr @"scheme.base:for-each"
  call void @rt_check_callable(i64 %t3087)
  %t3088 = and i64 %t3087, -8
  %t3089 = inttoptr i64 %t3088 to ptr
  %t3090 = load i64, ptr %t3089
  %t3091 = inttoptr i64 %t3090 to ptr
  %t3092 = musttail call fastcc i64 %t3091(i64 %t3087, i64 3, i64 %t3078, i64 %t3082, i64 %t3086, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3092
}

define fastcc i64 @"scheme.base:code_738"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3093 = icmp eq i64 %argc, 2
  br i1 %t3093, label %argok815, label %arityerr814
arityerr814:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok815:
  call void @rt_check_callable(i64 %a0)
  %t3094 = and i64 %a0, -8
  %t3095 = inttoptr i64 %t3094 to ptr
  %t3096 = load i64, ptr %t3095
  %t3097 = inttoptr i64 %t3096 to ptr
  %t3098 = musttail call fastcc i64 %t3097(i64 %a0, i64 2, i64 %a1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3098
}

define fastcc i64 @"scheme.base:code_736"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3099 = icmp eq i64 %argc, 0
  br i1 %t3099, label %argok817, label %arityerr816
arityerr816:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok817:
  %t3100 = ptrtoint ptr @"clo.scheme.base:code_738" to i64
  %t3101 = or i64 %t3100, 4
  %t3102 = and i64 %self, -8
  %t3103 = inttoptr i64 %t3102 to ptr
  %t3104 = getelementptr i64, ptr %t3103, i64 1
  %t3105 = load i64, ptr %t3104
  %t3106 = and i64 %self, -8
  %t3107 = inttoptr i64 %t3106 to ptr
  %t3108 = getelementptr i64, ptr %t3107, i64 2
  %t3109 = load i64, ptr %t3108
  %t3110 = load i64, ptr @"scheme.base:for-each"
  call void @rt_check_callable(i64 %t3110)
  %t3111 = and i64 %t3110, -8
  %t3112 = inttoptr i64 %t3111 to ptr
  %t3113 = load i64, ptr %t3112
  %t3114 = inttoptr i64 %t3113 to ptr
  %t3115 = musttail call fastcc i64 %t3114(i64 %t3110, i64 3, i64 %t3101, i64 %t3105, i64 %t3109, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3115
}

define fastcc i64 @"scheme.base:code:with-parameters"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3116 = icmp eq i64 %argc, 3
  br i1 %t3116, label %argok819, label %arityerr818
arityerr818:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.266)
  unreachable
argok819:
  %t3117 = ptrtoint ptr @"clo.scheme.base:code_730" to i64
  %t3118 = or i64 %t3117, 4
  %t3119 = load i64, ptr @"scheme.base:map"
  call void @rt_check_callable(i64 %t3119)
  %t3120 = and i64 %t3119, -8
  %t3121 = inttoptr i64 %t3120 to ptr
  %t3122 = load i64, ptr %t3121
  %t3123 = inttoptr i64 %t3122 to ptr
  %t3124 = call fastcc i64%t3123(i64 %t3119, i64 2, i64 %t3118, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3125 = call ptr @rt_alloc_words(i64 3)
  %t3126 = ptrtoint ptr %t3125 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_732" to i64), ptr %t3125
  %t3127 = getelementptr i64, ptr %t3125, i64 1
  store i64 %a0, ptr %t3127
  %t3128 = getelementptr i64, ptr %t3125, i64 2
  store i64 %a1, ptr %t3128
  %t3129 = or i64 %t3126, 4
  %t3130 = call ptr @rt_alloc_words(i64 3)
  %t3131 = ptrtoint ptr %t3130 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_736" to i64), ptr %t3130
  %t3132 = getelementptr i64, ptr %t3130, i64 1
  store i64 %a0, ptr %t3132
  %t3133 = getelementptr i64, ptr %t3130, i64 2
  store i64 %t3124, ptr %t3133
  %t3134 = or i64 %t3131, 4
  %t3135 = load i64, ptr @"emit.internal:dynamic-wind"
  %t3136 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t3135, i64 3, i64 %t3129, i64 %a2, i64 %t3134, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3136
}

define fastcc i64 @"scheme.base:code_746"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3140 = icmp eq i64 %argc, 2
  br i1 %t3140, label %argok821, label %arityerr820
arityerr820:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.268)
  unreachable
argok821:
  %t3141 = call i64 @rt_null_p(i64 %a0)
  %t3142 = icmp ne i64 %t3141, 1
  br i1 %t3142, label %then822, label %else823
then822:
  %t3143 = and i64 %self, -8
  %t3144 = inttoptr i64 %t3143 to ptr
  %t3145 = getelementptr i64, ptr %t3144, i64 1
  %t3146 = load i64, ptr %t3145
  ret i64 %t3146
else823:
  %t3147 = and i64 %self, -8
  %t3148 = inttoptr i64 %t3147 to ptr
  %t3149 = getelementptr i64, ptr %t3148, i64 1
  %t3150 = load i64, ptr %t3149
  %t3151 = call i64 @rt_car(i64 %a0)
  %t3152 = call i64 @rt_vector_set(i64 %t3150, i64 %a1, i64 %t3151)
  %t3153 = call i64 @rt_cdr(i64 %a0)
  %t3154 = or i64 %a1, 8
  %t3155 = and i64 %t3154, 7
  %t3156 = icmp eq i64 %t3155, 0
  br i1 %t3156, label %fixfast824, label %fixslow825
fixfast824:
  %t3157 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t3158 = extractvalue {i64, i1} %t3157, 0
  %t3159 = extractvalue {i64, i1} %t3157, 1
  br i1 %t3159, label %fixslow825, label %fixmerge826
fixslow825:
  %t3160 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge826
fixmerge826:
  %t3161 = phi i64 [ %t3158, %fixfast824 ], [ %t3160, %fixslow825 ]
  %t3162 = musttail call fastcc i64 @"scheme.base:code_746"(i64 %self, i64 2, i64 %t3153, i64 %t3161, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3162
}

define fastcc i64 @"scheme.base:code:list->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3163 = icmp eq i64 %argc, 1
  br i1 %t3163, label %argok828, label %arityerr827
arityerr827:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.270)
  unreachable
argok828:
  %t3164 = load i64, ptr @"scheme.base:length"
  call void @rt_check_callable(i64 %t3164)
  %t3165 = and i64 %t3164, -8
  %t3166 = inttoptr i64 %t3165 to ptr
  %t3167 = load i64, ptr %t3166
  %t3168 = inttoptr i64 %t3167 to ptr
  %t3169 = call fastcc i64%t3168(i64 %t3164, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3170 = call i64 @rt_make_vector(i64 %t3169, i64 0)
  %t3171 = call ptr @rt_alloc_words(i64 3)
  %t3172 = ptrtoint ptr %t3171 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_746" to i64), ptr %t3171
  %t3173 = or i64 %t3172, 4
  %t3174 = getelementptr i64, ptr %t3171, i64 1
  store i64 %t3170, ptr %t3174
  %t3175 = getelementptr i64, ptr %t3171, i64 2
  store i64 %t3173, ptr %t3175
  %t3176 = musttail call fastcc i64 @"scheme.base:code_746"(i64 %t3173, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3176
}

define fastcc i64 @"scheme.base:code:vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3180 = icmp sge i64 %argc, 0
  br i1 %t3180, label %argok830, label %arityerr829
arityerr829:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.272)
  unreachable
argok830:
  %t3181 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3181
  %t3182 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3182
  %t3183 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3183
  %t3184 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3184
  %t3185 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3185
  %t3186 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3186
  %t3187 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3187
  %t3188 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3188
  %t3189 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3190 = load i64, ptr @"scheme.base:list->vector"
  call void @rt_check_callable(i64 %t3190)
  %t3191 = and i64 %t3190, -8
  %t3192 = inttoptr i64 %t3191 to ptr
  %t3193 = load i64, ptr %t3192
  %t3194 = inttoptr i64 %t3193 to ptr
  %t3195 = musttail call fastcc i64 %t3194(i64 %t3190, i64 1, i64 %t3189, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3195
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3196 = load i64, ptr @"scheme.base:list->vector"
  call void @rt_check_callable(i64 %t3196)
  %t3197 = and i64 %t3196, -8
  %t3198 = inttoptr i64 %t3197 to ptr
  %t3199 = load i64, ptr %t3198
  %t3200 = inttoptr i64 %t3199 to ptr
  %t3201 = musttail call fastcc i64 %t3200(i64 %t3196, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3201
}

define fastcc i64 @"scheme.base:code:bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3205 = icmp sge i64 %argc, 0
  br i1 %t3205, label %argok832, label %arityerr831
arityerr831:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.274)
  unreachable
argok832:
  %t3206 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3206
  %t3207 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3207
  %t3208 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3208
  %t3209 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3209
  %t3210 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3210
  %t3211 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3211
  %t3212 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3212
  %t3213 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3213
  %t3214 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3215 = load i64, ptr @"emit.internal:list->bytevector"
  %t3216 = musttail call fastcc i64 @"emit.internal:code:list->bytevector"(i64 %t3215, i64 1, i64 %t3214, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3216
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3217 = load i64, ptr @"emit.internal:list->bytevector"
  %t3218 = musttail call fastcc i64 @"emit.internal:code:list->bytevector"(i64 %t3217, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3218
}

define fastcc i64 @"scheme.base:code:rng-start"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3222 = icmp eq i64 %argc, 1
  br i1 %t3222, label %argok834, label %arityerr833
arityerr833:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.276)
  unreachable
argok834:
  %t3223 = call i64 @rt_pair_p(i64 %a0)
  %t3224 = icmp ne i64 %t3223, 1
  br i1 %t3224, label %then835, label %else836
then835:
  %t3225 = call i64 @rt_car(i64 %a0)
  ret i64 %t3225
else836:
  ret i64 0
}

define fastcc i64 @"scheme.base:code:rng-end"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3229 = icmp eq i64 %argc, 2
  br i1 %t3229, label %argok838, label %arityerr837
arityerr837:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.278)
  unreachable
argok838:
  %t3230 = call i64 @rt_pair_p(i64 %a0)
  %t3231 = icmp ne i64 %t3230, 1
  br i1 %t3231, label %then839, label %else840
then839:
  %t3232 = call i64 @rt_cdr(i64 %a0)
  %t3233 = call i64 @rt_pair_p(i64 %t3232)
  br label %merge841
else840:
  br label %merge841
merge841:
  %t3234 = phi i64 [ %t3233, %then839 ], [ 1, %else840 ]
  %t3235 = icmp ne i64 %t3234, 1
  br i1 %t3235, label %then842, label %else843
then842:
  %t3236 = call i64 @rt_cdr(i64 %a0)
  %t3237 = call i64 @rt_car(i64 %t3236)
  ret i64 %t3237
else843:
  ret i64 %a1
}

define fastcc i64 @"scheme.base:code:rng-check"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3241 = icmp eq i64 %argc, 4
  br i1 %t3241, label %argok845, label %arityerr844
arityerr844:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.280)
  unreachable
argok845:
  %t3242 = or i64 0, %a1
  %t3243 = and i64 %t3242, 7
  %t3244 = icmp eq i64 %t3243, 0
  br i1 %t3244, label %fixfast846, label %fixslow847
fixfast846:
  %t3245 = icmp slt i64 0, %a1
  %t3246 = select i1 %t3245, i64 257, i64 1
  br label %fixmerge848
fixslow847:
  %t3247 = call i64 @rt_lt(i64 0, i64 %a1)
  br label %fixmerge848
fixmerge848:
  %t3248 = phi i64 [ %t3246, %fixfast846 ], [ %t3247, %fixslow847 ]
  %t3249 = icmp ne i64 %t3248, 1
  br i1 %t3249, label %then849, label %else850
then849:
  br label %merge851
else850:
  %t3250 = or i64 0, %a1
  %t3251 = and i64 %t3250, 7
  %t3252 = icmp eq i64 %t3251, 0
  br i1 %t3252, label %fixfast852, label %fixslow853
fixfast852:
  %t3253 = icmp eq i64 0, %a1
  %t3254 = select i1 %t3253, i64 257, i64 1
  br label %fixmerge854
fixslow853:
  %t3255 = call i64 @rt_num_eq(i64 0, i64 %a1)
  br label %fixmerge854
fixmerge854:
  %t3256 = phi i64 [ %t3254, %fixfast852 ], [ %t3255, %fixslow853 ]
  br label %merge851
merge851:
  %t3257 = phi i64 [ 257, %then849 ], [ %t3256, %fixmerge854 ]
  %t3258 = icmp ne i64 %t3257, 1
  br i1 %t3258, label %then855, label %else856
then855:
  %t3259 = or i64 %a1, %a2
  %t3260 = and i64 %t3259, 7
  %t3261 = icmp eq i64 %t3260, 0
  br i1 %t3261, label %fixfast858, label %fixslow859
fixfast858:
  %t3262 = icmp slt i64 %a1, %a2
  %t3263 = select i1 %t3262, i64 257, i64 1
  br label %fixmerge860
fixslow859:
  %t3264 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge860
fixmerge860:
  %t3265 = phi i64 [ %t3263, %fixfast858 ], [ %t3264, %fixslow859 ]
  %t3266 = icmp ne i64 %t3265, 1
  br i1 %t3266, label %then861, label %else862
then861:
  br label %merge863
else862:
  %t3267 = or i64 %a1, %a2
  %t3268 = and i64 %t3267, 7
  %t3269 = icmp eq i64 %t3268, 0
  br i1 %t3269, label %fixfast864, label %fixslow865
fixfast864:
  %t3270 = icmp eq i64 %a1, %a2
  %t3271 = select i1 %t3270, i64 257, i64 1
  br label %fixmerge866
fixslow865:
  %t3272 = call i64 @rt_num_eq(i64 %a1, i64 %a2)
  br label %fixmerge866
fixmerge866:
  %t3273 = phi i64 [ %t3271, %fixfast864 ], [ %t3272, %fixslow865 ]
  br label %merge863
merge863:
  %t3274 = phi i64 [ 257, %then861 ], [ %t3273, %fixmerge866 ]
  %t3275 = icmp ne i64 %t3274, 1
  br i1 %t3275, label %then867, label %else868
then867:
  %t3276 = or i64 %a2, %a3
  %t3277 = and i64 %t3276, 7
  %t3278 = icmp eq i64 %t3277, 0
  br i1 %t3278, label %fixfast870, label %fixslow871
fixfast870:
  %t3279 = icmp slt i64 %a2, %a3
  %t3280 = select i1 %t3279, i64 257, i64 1
  br label %fixmerge872
fixslow871:
  %t3281 = call i64 @rt_lt(i64 %a2, i64 %a3)
  br label %fixmerge872
fixmerge872:
  %t3282 = phi i64 [ %t3280, %fixfast870 ], [ %t3281, %fixslow871 ]
  %t3283 = icmp ne i64 %t3282, 1
  br i1 %t3283, label %then873, label %else874
then873:
  br label %merge875
else874:
  %t3284 = or i64 %a2, %a3
  %t3285 = and i64 %t3284, 7
  %t3286 = icmp eq i64 %t3285, 0
  br i1 %t3286, label %fixfast876, label %fixslow877
fixfast876:
  %t3287 = icmp eq i64 %a2, %a3
  %t3288 = select i1 %t3287, i64 257, i64 1
  br label %fixmerge878
fixslow877:
  %t3289 = call i64 @rt_num_eq(i64 %a2, i64 %a3)
  br label %fixmerge878
fixmerge878:
  %t3290 = phi i64 [ %t3288, %fixfast876 ], [ %t3289, %fixslow877 ]
  br label %merge875
merge875:
  %t3291 = phi i64 [ 257, %then873 ], [ %t3290, %fixmerge878 ]
  br label %merge869
else868:
  br label %merge869
merge869:
  %t3292 = phi i64 [ %t3291, %merge875 ], [ 1, %else868 ]
  br label %merge857
else856:
  br label %merge857
merge857:
  %t3293 = phi i64 [ %t3292, %merge869 ], [ 1, %else856 ]
  %t3294 = icmp ne i64 %t3293, 1
  br i1 %t3294, label %then879, label %else880
then879:
  ret i64 257
else880:
  %t3295 = ptrtoint ptr @.str.obj.282 to i64
  %t3296 = or i64 %t3295, 7
  %t3297 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t3297)
  %t3298 = and i64 %t3297, -8
  %t3299 = inttoptr i64 %t3298 to ptr
  %t3300 = load i64, ptr %t3299
  %t3301 = inttoptr i64 %t3300 to ptr
  %t3302 = musttail call fastcc i64 %t3301(i64 %t3297, i64 5, i64 %t3296, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3302
}

define fastcc i64 @"scheme.base:code:mut-check"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3306 = icmp eq i64 %argc, 4
  br i1 %t3306, label %argok882, label %arityerr881
arityerr881:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.284)
  unreachable
argok882:
  %t3307 = or i64 %a2, %a3
  %t3308 = and i64 %t3307, 7
  %t3309 = icmp eq i64 %t3308, 0
  br i1 %t3309, label %fixfast883, label %fixslow884
fixfast883:
  %t3310 = icmp eq i64 %a2, %a3
  %t3311 = select i1 %t3310, i64 257, i64 1
  br label %fixmerge885
fixslow884:
  %t3312 = call i64 @rt_num_eq(i64 %a2, i64 %a3)
  br label %fixmerge885
fixmerge885:
  %t3313 = phi i64 [ %t3311, %fixfast883 ], [ %t3312, %fixslow884 ]
  %t3314 = icmp ne i64 %t3313, 1
  br i1 %t3314, label %then886, label %else887
then886:
  br label %merge888
else887:
  %t3315 = call i64 @rt_mutable_p(i64 %a1)
  br label %merge888
merge888:
  %t3316 = phi i64 [ %t3313, %then886 ], [ %t3315, %else887 ]
  %t3317 = icmp ne i64 %t3316, 1
  br i1 %t3317, label %then889, label %else890
then889:
  ret i64 257
else890:
  %t3318 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t3318)
  %t3319 = and i64 %t3318, -8
  %t3320 = inttoptr i64 %t3319 to ptr
  %t3321 = load i64, ptr %t3320
  %t3322 = inttoptr i64 %t3321 to ptr
  %t3323 = musttail call fastcc i64 %t3322(i64 %t3318, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3323
}

define fastcc i64 @"scheme.base:code:assv"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3327 = icmp eq i64 %argc, 2
  br i1 %t3327, label %argok892, label %arityerr891
arityerr891:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.286)
  unreachable
argok892:
  %t3328 = call i64 @rt_null_p(i64 %a1)
  %t3329 = icmp ne i64 %t3328, 1
  br i1 %t3329, label %then893, label %else894
then893:
  ret i64 1
else894:
  %t3330 = call i64 @rt_car(i64 %a1)
  %t3331 = call i64 @rt_car(i64 %t3330)
  %t3332 = call i64 @rt_eqv_p(i64 %a0, i64 %t3331)
  %t3333 = icmp ne i64 %t3332, 1
  br i1 %t3333, label %then895, label %else896
then895:
  %t3334 = call i64 @rt_car(i64 %a1)
  ret i64 %t3334
else896:
  %t3335 = call i64 @rt_cdr(i64 %a1)
  %t3336 = load i64, ptr @"scheme.base:assv"
  call void @rt_check_callable(i64 %t3336)
  %t3337 = and i64 %t3336, -8
  %t3338 = inttoptr i64 %t3337 to ptr
  %t3339 = load i64, ptr %t3338
  %t3340 = inttoptr i64 %t3339 to ptr
  %t3341 = musttail call fastcc i64 %t3340(i64 %t3336, i64 2, i64 %a0, i64 %t3335, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3341
}

define fastcc i64 @"scheme.base:code_788"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3345 = icmp eq i64 %argc, 2
  br i1 %t3345, label %argok898, label %arityerr897
arityerr897:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.288)
  unreachable
argok898:
  %t3346 = call i64 @rt_pair_p(i64 %a1)
  %t3347 = icmp ne i64 %t3346, 1
  br i1 %t3347, label %then899, label %else900
then899:
  %t3348 = call i64 @rt_car(i64 %a1)
  %t3349 = call i64 @rt_cdr(i64 %a1)
  %t3350 = call i64 @rt_cons(i64 %t3348, i64 %t3349)
  %t3351 = call i64 @rt_set_cdr(i64 %a0, i64 %t3350)
  %t3352 = call i64 @rt_cdr(i64 %a1)
  %t3353 = musttail call fastcc i64 @"scheme.base:code_788"(i64 %self, i64 2, i64 %t3350, i64 %t3352, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3353
else900:
  %t3354 = and i64 %self, -8
  %t3355 = inttoptr i64 %t3354 to ptr
  %t3356 = getelementptr i64, ptr %t3355, i64 2
  %t3357 = load i64, ptr %t3356
  ret i64 %t3357
}

define fastcc i64 @"scheme.base:code:list-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3358 = icmp eq i64 %argc, 1
  br i1 %t3358, label %argok902, label %arityerr901
arityerr901:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.290)
  unreachable
argok902:
  %t3359 = call i64 @rt_pair_p(i64 %a0)
  %t3360 = icmp ne i64 %t3359, 1
  br i1 %t3360, label %then903, label %else904
then903:
  %t3361 = call i64 @rt_car(i64 %a0)
  %t3362 = call i64 @rt_cdr(i64 %a0)
  %t3363 = call i64 @rt_cons(i64 %t3361, i64 %t3362)
  %t3364 = call ptr @rt_alloc_words(i64 3)
  %t3365 = ptrtoint ptr %t3364 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_788" to i64), ptr %t3364
  %t3366 = or i64 %t3365, 4
  %t3367 = getelementptr i64, ptr %t3364, i64 1
  store i64 %t3366, ptr %t3367
  %t3368 = getelementptr i64, ptr %t3364, i64 2
  store i64 %t3363, ptr %t3368
  %t3369 = call i64 @rt_cdr(i64 %a0)
  %t3370 = musttail call fastcc i64 @"scheme.base:code_788"(i64 %t3366, i64 2, i64 %t3363, i64 %t3369, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3370
else904:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:boolean=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3374 = icmp sge i64 %argc, 2
  br i1 %t3374, label %argok906, label %arityerr905
arityerr905:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.292)
  unreachable
argok906:
  %t3375 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3375
  %t3376 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3376
  %t3377 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3377
  %t3378 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3378
  %t3379 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3379
  %t3380 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3380
  %t3381 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3381
  %t3382 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3382
  %t3383 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t3384 = call i64 @rt_cons(i64 %a1, i64 %t3383)
  %t3385 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3385)
  %t3386 = and i64 %t3385, -8
  %t3387 = inttoptr i64 %t3386 to ptr
  %t3388 = load i64, ptr %t3387
  %t3389 = inttoptr i64 %t3388 to ptr
  %t3390 = musttail call fastcc i64 %t3389(i64 %t3385, i64 2, i64 %a0, i64 %t3384, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3390
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cboolean=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3391 = call i64 @rt_cons(i64 %a1, i64 2)
  %t3392 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3392)
  %t3393 = and i64 %t3392, -8
  %t3394 = inttoptr i64 %t3393 to ptr
  %t3395 = load i64, ptr %t3394
  %t3396 = inttoptr i64 %t3395 to ptr
  %t3397 = musttail call fastcc i64 %t3396(i64 %t3392, i64 2, i64 %a0, i64 %t3391, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3397
}

define fastcc i64 @"scheme.base:code:symbol=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3401 = icmp sge i64 %argc, 2
  br i1 %t3401, label %argok908, label %arityerr907
arityerr907:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.294)
  unreachable
argok908:
  %t3402 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3402
  %t3403 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3403
  %t3404 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3404
  %t3405 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3405
  %t3406 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3406
  %t3407 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3407
  %t3408 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3408
  %t3409 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3409
  %t3410 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t3411 = call i64 @rt_cons(i64 %a1, i64 %t3410)
  %t3412 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3412)
  %t3413 = and i64 %t3412, -8
  %t3414 = inttoptr i64 %t3413 to ptr
  %t3415 = load i64, ptr %t3414
  %t3416 = inttoptr i64 %t3415 to ptr
  %t3417 = musttail call fastcc i64 %t3416(i64 %t3412, i64 2, i64 %a0, i64 %t3411, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3417
}

define fastcc i64 @"min-entry:$scheme.base$ccode$csymbol=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3418 = call i64 @rt_cons(i64 %a1, i64 2)
  %t3419 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3419)
  %t3420 = and i64 %t3419, -8
  %t3421 = inttoptr i64 %t3420 to ptr
  %t3422 = load i64, ptr %t3421
  %t3423 = inttoptr i64 %t3422 to ptr
  %t3424 = musttail call fastcc i64 %t3423(i64 %t3419, i64 2, i64 %a0, i64 %t3418, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3424
}

define fastcc i64 @"scheme.base:code:eqv-chain?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3428 = icmp eq i64 %argc, 2
  br i1 %t3428, label %argok910, label %arityerr909
arityerr909:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.296)
  unreachable
argok910:
  %t3429 = call i64 @rt_null_p(i64 %a1)
  %t3430 = icmp ne i64 %t3429, 1
  br i1 %t3430, label %then911, label %else912
then911:
  ret i64 257
else912:
  %t3431 = call i64 @rt_car(i64 %a1)
  %t3432 = call i64 @rt_eqv_p(i64 %a0, i64 %t3431)
  %t3433 = icmp ne i64 %t3432, 1
  br i1 %t3433, label %then913, label %else914
then913:
  %t3434 = call i64 @rt_car(i64 %a1)
  %t3435 = call i64 @rt_cdr(i64 %a1)
  %t3436 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3436)
  %t3437 = and i64 %t3436, -8
  %t3438 = inttoptr i64 %t3437 to ptr
  %t3439 = load i64, ptr %t3438
  %t3440 = inttoptr i64 %t3439 to ptr
  %t3441 = musttail call fastcc i64 %t3440(i64 %t3436, i64 2, i64 %t3434, i64 %t3435, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3441
else914:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_824"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3445 = icmp eq i64 %argc, 1
  br i1 %t3445, label %argok916, label %arityerr915
arityerr915:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.298)
  unreachable
argok916:
  %t3446 = and i64 %self, -8
  %t3447 = inttoptr i64 %t3446 to ptr
  %t3448 = getelementptr i64, ptr %t3447, i64 1
  %t3449 = load i64, ptr %t3448
  %t3450 = or i64 %a0, %t3449
  %t3451 = and i64 %t3450, 7
  %t3452 = icmp eq i64 %t3451, 0
  br i1 %t3452, label %fixfast917, label %fixslow918
fixfast917:
  %t3453 = icmp eq i64 %a0, %t3449
  %t3454 = select i1 %t3453, i64 257, i64 1
  br label %fixmerge919
fixslow918:
  %t3455 = call i64 @rt_num_eq(i64 %a0, i64 %t3449)
  br label %fixmerge919
fixmerge919:
  %t3456 = phi i64 [ %t3454, %fixfast917 ], [ %t3455, %fixslow918 ]
  %t3457 = icmp ne i64 %t3456, 1
  br i1 %t3457, label %then920, label %else921
then920:
  %t3458 = and i64 %self, -8
  %t3459 = inttoptr i64 %t3458 to ptr
  %t3460 = getelementptr i64, ptr %t3459, i64 2
  %t3461 = load i64, ptr %t3460
  %t3462 = or i64 %a0, %t3461
  %t3463 = and i64 %t3462, 7
  %t3464 = icmp eq i64 %t3463, 0
  br i1 %t3464, label %fixfast923, label %fixslow924
fixfast923:
  %t3465 = icmp eq i64 %a0, %t3461
  %t3466 = select i1 %t3465, i64 257, i64 1
  br label %fixmerge925
fixslow924:
  %t3467 = call i64 @rt_num_eq(i64 %a0, i64 %t3461)
  br label %fixmerge925
fixmerge925:
  %t3468 = phi i64 [ %t3466, %fixfast923 ], [ %t3467, %fixslow924 ]
  br label %merge922
else921:
  br label %merge922
merge922:
  %t3469 = phi i64 [ %t3468, %fixmerge925 ], [ 1, %else921 ]
  %t3470 = icmp ne i64 %t3469, 1
  br i1 %t3470, label %then926, label %else927
then926:
  ret i64 0
else927:
  %t3471 = and i64 %self, -8
  %t3472 = inttoptr i64 %t3471 to ptr
  %t3473 = getelementptr i64, ptr %t3472, i64 1
  %t3474 = load i64, ptr %t3473
  %t3475 = or i64 %a0, %t3474
  %t3476 = and i64 %t3475, 7
  %t3477 = icmp eq i64 %t3476, 0
  br i1 %t3477, label %fixfast928, label %fixslow929
fixfast928:
  %t3478 = icmp eq i64 %a0, %t3474
  %t3479 = select i1 %t3478, i64 257, i64 1
  br label %fixmerge930
fixslow929:
  %t3480 = call i64 @rt_num_eq(i64 %a0, i64 %t3474)
  br label %fixmerge930
fixmerge930:
  %t3481 = phi i64 [ %t3479, %fixfast928 ], [ %t3480, %fixslow929 ]
  %t3482 = icmp ne i64 %t3481, 1
  br i1 %t3482, label %then931, label %else932
then931:
  ret i64 -8
else932:
  %t3483 = and i64 %self, -8
  %t3484 = inttoptr i64 %t3483 to ptr
  %t3485 = getelementptr i64, ptr %t3484, i64 2
  %t3486 = load i64, ptr %t3485
  %t3487 = or i64 %a0, %t3486
  %t3488 = and i64 %t3487, 7
  %t3489 = icmp eq i64 %t3488, 0
  br i1 %t3489, label %fixfast933, label %fixslow934
fixfast933:
  %t3490 = icmp eq i64 %a0, %t3486
  %t3491 = select i1 %t3490, i64 257, i64 1
  br label %fixmerge935
fixslow934:
  %t3492 = call i64 @rt_num_eq(i64 %a0, i64 %t3486)
  br label %fixmerge935
fixmerge935:
  %t3493 = phi i64 [ %t3491, %fixfast933 ], [ %t3492, %fixslow934 ]
  %t3494 = icmp ne i64 %t3493, 1
  br i1 %t3494, label %then936, label %else937
then936:
  ret i64 8
else937:
  %t3495 = and i64 %self, -8
  %t3496 = inttoptr i64 %t3495 to ptr
  %t3497 = getelementptr i64, ptr %t3496, i64 3
  %t3498 = load i64, ptr %t3497
  %t3499 = call i64 @rt_string_ref(i64 %t3498, i64 %a0)
  %t3500 = call i64 @rt_char_to_integer(i64 %t3499)
  %t3501 = and i64 %self, -8
  %t3502 = inttoptr i64 %t3501 to ptr
  %t3503 = getelementptr i64, ptr %t3502, i64 4
  %t3504 = load i64, ptr %t3503
  %t3505 = call i64 @rt_string_ref(i64 %t3504, i64 %a0)
  %t3506 = call i64 @rt_char_to_integer(i64 %t3505)
  %t3507 = or i64 %t3500, %t3506
  %t3508 = and i64 %t3507, 7
  %t3509 = icmp eq i64 %t3508, 0
  br i1 %t3509, label %fixfast938, label %fixslow939
fixfast938:
  %t3510 = icmp slt i64 %t3500, %t3506
  %t3511 = select i1 %t3510, i64 257, i64 1
  br label %fixmerge940
fixslow939:
  %t3512 = call i64 @rt_lt(i64 %t3500, i64 %t3506)
  br label %fixmerge940
fixmerge940:
  %t3513 = phi i64 [ %t3511, %fixfast938 ], [ %t3512, %fixslow939 ]
  %t3514 = icmp ne i64 %t3513, 1
  br i1 %t3514, label %then941, label %else942
then941:
  ret i64 -8
else942:
  %t3515 = or i64 %t3506, %t3500
  %t3516 = and i64 %t3515, 7
  %t3517 = icmp eq i64 %t3516, 0
  br i1 %t3517, label %fixfast943, label %fixslow944
fixfast943:
  %t3518 = icmp slt i64 %t3506, %t3500
  %t3519 = select i1 %t3518, i64 257, i64 1
  br label %fixmerge945
fixslow944:
  %t3520 = call i64 @rt_lt(i64 %t3506, i64 %t3500)
  br label %fixmerge945
fixmerge945:
  %t3521 = phi i64 [ %t3519, %fixfast943 ], [ %t3520, %fixslow944 ]
  %t3522 = icmp ne i64 %t3521, 1
  br i1 %t3522, label %then946, label %else947
then946:
  ret i64 8
else947:
  %t3523 = or i64 %a0, 8
  %t3524 = and i64 %t3523, 7
  %t3525 = icmp eq i64 %t3524, 0
  br i1 %t3525, label %fixfast948, label %fixslow949
fixfast948:
  %t3526 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3527 = extractvalue {i64, i1} %t3526, 0
  %t3528 = extractvalue {i64, i1} %t3526, 1
  br i1 %t3528, label %fixslow949, label %fixmerge950
fixslow949:
  %t3529 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge950
fixmerge950:
  %t3530 = phi i64 [ %t3527, %fixfast948 ], [ %t3529, %fixslow949 ]
  %t3531 = musttail call fastcc i64 @"scheme.base:code_824"(i64 %self, i64 1, i64 %t3530, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3531
}

define fastcc i64 @"scheme.base:code:str-cmp"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3532 = icmp eq i64 %argc, 2
  br i1 %t3532, label %argok952, label %arityerr951
arityerr951:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.300)
  unreachable
argok952:
  %t3533 = call i64 @rt_string_length(i64 %a0)
  %t3534 = call i64 @rt_string_length(i64 %a1)
  %t3535 = call ptr @rt_alloc_words(i64 6)
  %t3536 = ptrtoint ptr %t3535 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_824" to i64), ptr %t3535
  %t3537 = or i64 %t3536, 4
  %t3538 = getelementptr i64, ptr %t3535, i64 1
  store i64 %t3533, ptr %t3538
  %t3539 = getelementptr i64, ptr %t3535, i64 2
  store i64 %t3534, ptr %t3539
  %t3540 = getelementptr i64, ptr %t3535, i64 3
  store i64 %a0, ptr %t3540
  %t3541 = getelementptr i64, ptr %t3535, i64 4
  store i64 %a1, ptr %t3541
  %t3542 = getelementptr i64, ptr %t3535, i64 5
  store i64 %t3537, ptr %t3542
  %t3543 = musttail call fastcc i64 @"scheme.base:code_824"(i64 %t3537, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3543
}

define fastcc i64 @"scheme.base:code:str-chain?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3547 = icmp eq i64 %argc, 3
  br i1 %t3547, label %argok954, label %arityerr953
arityerr953:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.302)
  unreachable
argok954:
  %t3548 = call i64 @rt_null_p(i64 %a2)
  %t3549 = icmp ne i64 %t3548, 1
  br i1 %t3549, label %then955, label %else956
then955:
  ret i64 257
else956:
  %t3550 = call i64 @rt_car(i64 %a2)
  call void @rt_check_callable(i64 %a0)
  %t3551 = and i64 %a0, -8
  %t3552 = inttoptr i64 %t3551 to ptr
  %t3553 = load i64, ptr %t3552
  %t3554 = inttoptr i64 %t3553 to ptr
  %t3555 = call fastcc i64%t3554(i64 %a0, i64 2, i64 %a1, i64 %t3550, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3556 = icmp ne i64 %t3555, 1
  br i1 %t3556, label %then957, label %else958
then957:
  %t3557 = call i64 @rt_car(i64 %a2)
  %t3558 = call i64 @rt_cdr(i64 %a2)
  %t3559 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3559)
  %t3560 = and i64 %t3559, -8
  %t3561 = inttoptr i64 %t3560 to ptr
  %t3562 = load i64, ptr %t3561
  %t3563 = inttoptr i64 %t3562 to ptr
  %t3564 = musttail call fastcc i64 %t3563(i64 %t3559, i64 3, i64 %a0, i64 %t3557, i64 %t3558, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3564
else958:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:str-chain-list?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3568 = icmp eq i64 %argc, 2
  br i1 %t3568, label %argok960, label %arityerr959
arityerr959:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.304)
  unreachable
argok960:
  %t3569 = call i64 @rt_null_p(i64 %a1)
  %t3570 = icmp ne i64 %t3569, 1
  br i1 %t3570, label %then961, label %else962
then961:
  ret i64 257
else962:
  %t3571 = call i64 @rt_car(i64 %a1)
  %t3572 = call i64 @rt_cdr(i64 %a1)
  %t3573 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3573)
  %t3574 = and i64 %t3573, -8
  %t3575 = inttoptr i64 %t3574 to ptr
  %t3576 = load i64, ptr %t3575
  %t3577 = inttoptr i64 %t3576 to ptr
  %t3578 = musttail call fastcc i64 %t3577(i64 %t3573, i64 3, i64 %a0, i64 %t3571, i64 %t3572, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3578
}

define fastcc i64 @"scheme.base:code_839"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3582 = icmp eq i64 %argc, 2
  br i1 %t3582, label %argok964, label %arityerr963
arityerr963:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok964:
  %t3583 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3583)
  %t3584 = and i64 %t3583, -8
  %t3585 = inttoptr i64 %t3584 to ptr
  %t3586 = load i64, ptr %t3585
  %t3587 = inttoptr i64 %t3586 to ptr
  %t3588 = call fastcc i64%t3587(i64 %t3583, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3589 = or i64 %t3588, 0
  %t3590 = and i64 %t3589, 7
  %t3591 = icmp eq i64 %t3590, 0
  br i1 %t3591, label %fixfast965, label %fixslow966
fixfast965:
  %t3592 = icmp slt i64 %t3588, 0
  %t3593 = select i1 %t3592, i64 257, i64 1
  br label %fixmerge967
fixslow966:
  %t3594 = call i64 @rt_lt(i64 %t3588, i64 0)
  br label %fixmerge967
fixmerge967:
  %t3595 = phi i64 [ %t3593, %fixfast965 ], [ %t3594, %fixslow966 ]
  ret i64 %t3595
}

define fastcc i64 @"scheme.base:code:string<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3596 = icmp sge i64 %argc, 0
  br i1 %t3596, label %argok969, label %arityerr968
arityerr968:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.306)
  unreachable
argok969:
  %t3597 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3597
  %t3598 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3598
  %t3599 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3599
  %t3600 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3600
  %t3601 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3601
  %t3602 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3602
  %t3603 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3603
  %t3604 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3604
  %t3605 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3606 = ptrtoint ptr @"clo.scheme.base:code_839" to i64
  %t3607 = or i64 %t3606, 4
  %t3608 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3608)
  %t3609 = and i64 %t3608, -8
  %t3610 = inttoptr i64 %t3609 to ptr
  %t3611 = load i64, ptr %t3610
  %t3612 = inttoptr i64 %t3611 to ptr
  %t3613 = musttail call fastcc i64 %t3612(i64 %t3608, i64 2, i64 %t3607, i64 %t3605, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3613
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3614 = ptrtoint ptr @"clo.scheme.base:code_839" to i64
  %t3615 = or i64 %t3614, 4
  %t3616 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3616)
  %t3617 = and i64 %t3616, -8
  %t3618 = inttoptr i64 %t3617 to ptr
  %t3619 = load i64, ptr %t3618
  %t3620 = inttoptr i64 %t3619 to ptr
  %t3621 = musttail call fastcc i64 %t3620(i64 %t3616, i64 2, i64 %t3615, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3621
}

define fastcc i64 @"scheme.base:code_847"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3625 = icmp eq i64 %argc, 2
  br i1 %t3625, label %argok971, label %arityerr970
arityerr970:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok971:
  %t3626 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3626)
  %t3627 = and i64 %t3626, -8
  %t3628 = inttoptr i64 %t3627 to ptr
  %t3629 = load i64, ptr %t3628
  %t3630 = inttoptr i64 %t3629 to ptr
  %t3631 = call fastcc i64%t3630(i64 %t3626, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3632 = or i64 0, %t3631
  %t3633 = and i64 %t3632, 7
  %t3634 = icmp eq i64 %t3633, 0
  br i1 %t3634, label %fixfast972, label %fixslow973
fixfast972:
  %t3635 = icmp slt i64 0, %t3631
  %t3636 = select i1 %t3635, i64 257, i64 1
  br label %fixmerge974
fixslow973:
  %t3637 = call i64 @rt_lt(i64 0, i64 %t3631)
  br label %fixmerge974
fixmerge974:
  %t3638 = phi i64 [ %t3636, %fixfast972 ], [ %t3637, %fixslow973 ]
  ret i64 %t3638
}

define fastcc i64 @"scheme.base:code:string>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3639 = icmp sge i64 %argc, 0
  br i1 %t3639, label %argok976, label %arityerr975
arityerr975:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.308)
  unreachable
argok976:
  %t3640 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3640
  %t3641 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3641
  %t3642 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3642
  %t3643 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3643
  %t3644 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3644
  %t3645 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3645
  %t3646 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3646
  %t3647 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3647
  %t3648 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3649 = ptrtoint ptr @"clo.scheme.base:code_847" to i64
  %t3650 = or i64 %t3649, 4
  %t3651 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3651)
  %t3652 = and i64 %t3651, -8
  %t3653 = inttoptr i64 %t3652 to ptr
  %t3654 = load i64, ptr %t3653
  %t3655 = inttoptr i64 %t3654 to ptr
  %t3656 = musttail call fastcc i64 %t3655(i64 %t3651, i64 2, i64 %t3650, i64 %t3648, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3656
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3657 = ptrtoint ptr @"clo.scheme.base:code_847" to i64
  %t3658 = or i64 %t3657, 4
  %t3659 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3659)
  %t3660 = and i64 %t3659, -8
  %t3661 = inttoptr i64 %t3660 to ptr
  %t3662 = load i64, ptr %t3661
  %t3663 = inttoptr i64 %t3662 to ptr
  %t3664 = musttail call fastcc i64 %t3663(i64 %t3659, i64 2, i64 %t3658, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3664
}

define fastcc i64 @"scheme.base:code_855"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3668 = icmp eq i64 %argc, 2
  br i1 %t3668, label %argok978, label %arityerr977
arityerr977:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok978:
  %t3669 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3669)
  %t3670 = and i64 %t3669, -8
  %t3671 = inttoptr i64 %t3670 to ptr
  %t3672 = load i64, ptr %t3671
  %t3673 = inttoptr i64 %t3672 to ptr
  %t3674 = call fastcc i64%t3673(i64 %t3669, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3675 = or i64 0, %t3674
  %t3676 = and i64 %t3675, 7
  %t3677 = icmp eq i64 %t3676, 0
  br i1 %t3677, label %fixfast979, label %fixslow980
fixfast979:
  %t3678 = icmp slt i64 0, %t3674
  %t3679 = select i1 %t3678, i64 257, i64 1
  br label %fixmerge981
fixslow980:
  %t3680 = call i64 @rt_lt(i64 0, i64 %t3674)
  br label %fixmerge981
fixmerge981:
  %t3681 = phi i64 [ %t3679, %fixfast979 ], [ %t3680, %fixslow980 ]
  %t3682 = call i64 @rt_not(i64 %t3681)
  ret i64 %t3682
}

define fastcc i64 @"scheme.base:code:string<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3683 = icmp sge i64 %argc, 0
  br i1 %t3683, label %argok983, label %arityerr982
arityerr982:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.310)
  unreachable
argok983:
  %t3684 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3684
  %t3685 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3685
  %t3686 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3686
  %t3687 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3687
  %t3688 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3688
  %t3689 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3689
  %t3690 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3690
  %t3691 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3691
  %t3692 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3693 = ptrtoint ptr @"clo.scheme.base:code_855" to i64
  %t3694 = or i64 %t3693, 4
  %t3695 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3695)
  %t3696 = and i64 %t3695, -8
  %t3697 = inttoptr i64 %t3696 to ptr
  %t3698 = load i64, ptr %t3697
  %t3699 = inttoptr i64 %t3698 to ptr
  %t3700 = musttail call fastcc i64 %t3699(i64 %t3695, i64 2, i64 %t3694, i64 %t3692, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3700
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3701 = ptrtoint ptr @"clo.scheme.base:code_855" to i64
  %t3702 = or i64 %t3701, 4
  %t3703 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3703)
  %t3704 = and i64 %t3703, -8
  %t3705 = inttoptr i64 %t3704 to ptr
  %t3706 = load i64, ptr %t3705
  %t3707 = inttoptr i64 %t3706 to ptr
  %t3708 = musttail call fastcc i64 %t3707(i64 %t3703, i64 2, i64 %t3702, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3708
}

define fastcc i64 @"scheme.base:code_863"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3712 = icmp eq i64 %argc, 2
  br i1 %t3712, label %argok985, label %arityerr984
arityerr984:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok985:
  %t3713 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3713)
  %t3714 = and i64 %t3713, -8
  %t3715 = inttoptr i64 %t3714 to ptr
  %t3716 = load i64, ptr %t3715
  %t3717 = inttoptr i64 %t3716 to ptr
  %t3718 = call fastcc i64%t3717(i64 %t3713, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3719 = or i64 %t3718, 0
  %t3720 = and i64 %t3719, 7
  %t3721 = icmp eq i64 %t3720, 0
  br i1 %t3721, label %fixfast986, label %fixslow987
fixfast986:
  %t3722 = icmp slt i64 %t3718, 0
  %t3723 = select i1 %t3722, i64 257, i64 1
  br label %fixmerge988
fixslow987:
  %t3724 = call i64 @rt_lt(i64 %t3718, i64 0)
  br label %fixmerge988
fixmerge988:
  %t3725 = phi i64 [ %t3723, %fixfast986 ], [ %t3724, %fixslow987 ]
  %t3726 = call i64 @rt_not(i64 %t3725)
  ret i64 %t3726
}

define fastcc i64 @"scheme.base:code:string>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3727 = icmp sge i64 %argc, 0
  br i1 %t3727, label %argok990, label %arityerr989
arityerr989:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.312)
  unreachable
argok990:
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
  %t3736 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3737 = ptrtoint ptr @"clo.scheme.base:code_863" to i64
  %t3738 = or i64 %t3737, 4
  %t3739 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3739)
  %t3740 = and i64 %t3739, -8
  %t3741 = inttoptr i64 %t3740 to ptr
  %t3742 = load i64, ptr %t3741
  %t3743 = inttoptr i64 %t3742 to ptr
  %t3744 = musttail call fastcc i64 %t3743(i64 %t3739, i64 2, i64 %t3738, i64 %t3736, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3744
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3745 = ptrtoint ptr @"clo.scheme.base:code_863" to i64
  %t3746 = or i64 %t3745, 4
  %t3747 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3747)
  %t3748 = and i64 %t3747, -8
  %t3749 = inttoptr i64 %t3748 to ptr
  %t3750 = load i64, ptr %t3749
  %t3751 = inttoptr i64 %t3750 to ptr
  %t3752 = musttail call fastcc i64 %t3751(i64 %t3747, i64 2, i64 %t3746, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3752
}

define fastcc i64 @"scheme.base:code_876"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3756 = icmp eq i64 %argc, 2
  br i1 %t3756, label %argok992, label %arityerr991
arityerr991:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.314)
  unreachable
argok992:
  %t3757 = and i64 %self, -8
  %t3758 = inttoptr i64 %t3757 to ptr
  %t3759 = getelementptr i64, ptr %t3758, i64 1
  %t3760 = load i64, ptr %t3759
  %t3761 = or i64 %a0, %t3760
  %t3762 = and i64 %t3761, 7
  %t3763 = icmp eq i64 %t3762, 0
  br i1 %t3763, label %fixfast993, label %fixslow994
fixfast993:
  %t3764 = icmp slt i64 %a0, %t3760
  %t3765 = select i1 %t3764, i64 257, i64 1
  br label %fixmerge995
fixslow994:
  %t3766 = call i64 @rt_lt(i64 %a0, i64 %t3760)
  br label %fixmerge995
fixmerge995:
  %t3767 = phi i64 [ %t3765, %fixfast993 ], [ %t3766, %fixslow994 ]
  %t3768 = icmp ne i64 %t3767, 1
  br i1 %t3768, label %then996, label %else997
then996:
  ret i64 %a1
else997:
  %t3769 = or i64 %a0, 8
  %t3770 = and i64 %t3769, 7
  %t3771 = icmp eq i64 %t3770, 0
  br i1 %t3771, label %fixfast998, label %fixslow999
fixfast998:
  %t3772 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t3773 = extractvalue {i64, i1} %t3772, 0
  %t3774 = extractvalue {i64, i1} %t3772, 1
  br i1 %t3774, label %fixslow999, label %fixmerge1000
fixslow999:
  %t3775 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1000
fixmerge1000:
  %t3776 = phi i64 [ %t3773, %fixfast998 ], [ %t3775, %fixslow999 ]
  %t3777 = and i64 %self, -8
  %t3778 = inttoptr i64 %t3777 to ptr
  %t3779 = getelementptr i64, ptr %t3778, i64 3
  %t3780 = load i64, ptr %t3779
  %t3781 = call i64 @rt_vector_ref(i64 %t3780, i64 %a0)
  %t3782 = call i64 @rt_cons(i64 %t3781, i64 %a1)
  %t3783 = musttail call fastcc i64 @"scheme.base:code_876"(i64 %self, i64 2, i64 %t3776, i64 %t3782, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3783
}

define fastcc i64 @"scheme.base:code:vector->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3784 = icmp sge i64 %argc, 1
  br i1 %t3784, label %argok1002, label %arityerr1001
arityerr1001:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.316)
  unreachable
argok1002:
  %t3785 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3785
  %t3786 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3786
  %t3787 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3787
  %t3788 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3788
  %t3789 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3789
  %t3790 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3790
  %t3791 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3791
  %t3792 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3792
  %t3793 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t3794 = call i64 @rt_vector_length(i64 %a0)
  %t3795 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3795)
  %t3796 = and i64 %t3795, -8
  %t3797 = inttoptr i64 %t3796 to ptr
  %t3798 = load i64, ptr %t3797
  %t3799 = inttoptr i64 %t3798 to ptr
  %t3800 = call fastcc i64%t3799(i64 %t3795, i64 1, i64 %t3793, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3801 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3801)
  %t3802 = and i64 %t3801, -8
  %t3803 = inttoptr i64 %t3802 to ptr
  %t3804 = load i64, ptr %t3803
  %t3805 = inttoptr i64 %t3804 to ptr
  %t3806 = call fastcc i64%t3805(i64 %t3801, i64 2, i64 %t3793, i64 %t3794, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3807 = load i64, ptr @.sym.slot.318
  %t3808 = icmp eq i64 %t3807, 0
  br i1 %t3808, label %intern1003, label %interned1004
intern1003:
  %t3809 = call i64 @rt_intern(ptr @.str.sym.317)
  store i64 %t3809, ptr @.sym.slot.318
  br label %interned1004
interned1004:
  %t3810 = phi i64 [ %t3807, %argok1002 ], [ %t3809, %intern1003 ]
  %t3811 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3811)
  %t3812 = and i64 %t3811, -8
  %t3813 = inttoptr i64 %t3812 to ptr
  %t3814 = load i64, ptr %t3813
  %t3815 = inttoptr i64 %t3814 to ptr
  %t3816 = call fastcc i64%t3815(i64 %t3811, i64 4, i64 %t3810, i64 %t3800, i64 %t3806, i64 %t3794, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3817 = call ptr @rt_alloc_words(i64 4)
  %t3818 = ptrtoint ptr %t3817 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_876" to i64), ptr %t3817
  %t3819 = or i64 %t3818, 4
  %t3820 = getelementptr i64, ptr %t3817, i64 1
  store i64 %t3800, ptr %t3820
  %t3821 = getelementptr i64, ptr %t3817, i64 2
  store i64 %t3819, ptr %t3821
  %t3822 = getelementptr i64, ptr %t3817, i64 3
  store i64 %a0, ptr %t3822
  %t3823 = or i64 %t3806, 8
  %t3824 = and i64 %t3823, 7
  %t3825 = icmp eq i64 %t3824, 0
  br i1 %t3825, label %fixfast1005, label %fixslow1006
fixfast1005:
  %t3826 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3806, i64 8)
  %t3827 = extractvalue {i64, i1} %t3826, 0
  %t3828 = extractvalue {i64, i1} %t3826, 1
  br i1 %t3828, label %fixslow1006, label %fixmerge1007
fixslow1006:
  %t3829 = call i64 @rt_sub(i64 %t3806, i64 8)
  br label %fixmerge1007
fixmerge1007:
  %t3830 = phi i64 [ %t3827, %fixfast1005 ], [ %t3829, %fixslow1006 ]
  %t3831 = musttail call fastcc i64 @"scheme.base:code_876"(i64 %t3819, i64 2, i64 %t3830, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3831
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3832 = call i64 @rt_vector_length(i64 %a0)
  %t3833 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3833)
  %t3834 = and i64 %t3833, -8
  %t3835 = inttoptr i64 %t3834 to ptr
  %t3836 = load i64, ptr %t3835
  %t3837 = inttoptr i64 %t3836 to ptr
  %t3838 = call fastcc i64%t3837(i64 %t3833, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3839 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3839)
  %t3840 = and i64 %t3839, -8
  %t3841 = inttoptr i64 %t3840 to ptr
  %t3842 = load i64, ptr %t3841
  %t3843 = inttoptr i64 %t3842 to ptr
  %t3844 = call fastcc i64%t3843(i64 %t3839, i64 2, i64 2, i64 %t3832, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3845 = load i64, ptr @.sym.slot.318
  %t3846 = icmp eq i64 %t3845, 0
  br i1 %t3846, label %intern1008, label %interned1009
intern1008:
  %t3847 = call i64 @rt_intern(ptr @.str.sym.317)
  store i64 %t3847, ptr @.sym.slot.318
  br label %interned1009
interned1009:
  %t3848 = phi i64 [ %t3845, %entry ], [ %t3847, %intern1008 ]
  %t3849 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3849)
  %t3850 = and i64 %t3849, -8
  %t3851 = inttoptr i64 %t3850 to ptr
  %t3852 = load i64, ptr %t3851
  %t3853 = inttoptr i64 %t3852 to ptr
  %t3854 = call fastcc i64%t3853(i64 %t3849, i64 4, i64 %t3848, i64 %t3838, i64 %t3844, i64 %t3832, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3855 = call ptr @rt_alloc_words(i64 4)
  %t3856 = ptrtoint ptr %t3855 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_876" to i64), ptr %t3855
  %t3857 = or i64 %t3856, 4
  %t3858 = getelementptr i64, ptr %t3855, i64 1
  store i64 %t3838, ptr %t3858
  %t3859 = getelementptr i64, ptr %t3855, i64 2
  store i64 %t3857, ptr %t3859
  %t3860 = getelementptr i64, ptr %t3855, i64 3
  store i64 %a0, ptr %t3860
  %t3861 = or i64 %t3844, 8
  %t3862 = and i64 %t3861, 7
  %t3863 = icmp eq i64 %t3862, 0
  br i1 %t3863, label %fixfast1010, label %fixslow1011
fixfast1010:
  %t3864 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3844, i64 8)
  %t3865 = extractvalue {i64, i1} %t3864, 0
  %t3866 = extractvalue {i64, i1} %t3864, 1
  br i1 %t3866, label %fixslow1011, label %fixmerge1012
fixslow1011:
  %t3867 = call i64 @rt_sub(i64 %t3844, i64 8)
  br label %fixmerge1012
fixmerge1012:
  %t3868 = phi i64 [ %t3865, %fixfast1010 ], [ %t3867, %fixslow1011 ]
  %t3869 = musttail call fastcc i64 @"scheme.base:code_876"(i64 %t3857, i64 2, i64 %t3868, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3869
}

define fastcc i64 @"scheme.base:code_889"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3873 = icmp eq i64 %argc, 1
  br i1 %t3873, label %argok1014, label %arityerr1013
arityerr1013:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.320)
  unreachable
argok1014:
  %t3874 = and i64 %self, -8
  %t3875 = inttoptr i64 %t3874 to ptr
  %t3876 = getelementptr i64, ptr %t3875, i64 1
  %t3877 = load i64, ptr %t3876
  %t3878 = or i64 %a0, %t3877
  %t3879 = and i64 %t3878, 7
  %t3880 = icmp eq i64 %t3879, 0
  br i1 %t3880, label %fixfast1015, label %fixslow1016
fixfast1015:
  %t3881 = icmp eq i64 %a0, %t3877
  %t3882 = select i1 %t3881, i64 257, i64 1
  br label %fixmerge1017
fixslow1016:
  %t3883 = call i64 @rt_num_eq(i64 %a0, i64 %t3877)
  br label %fixmerge1017
fixmerge1017:
  %t3884 = phi i64 [ %t3882, %fixfast1015 ], [ %t3883, %fixslow1016 ]
  %t3885 = icmp ne i64 %t3884, 1
  br i1 %t3885, label %then1018, label %else1019
then1018:
  %t3886 = and i64 %self, -8
  %t3887 = inttoptr i64 %t3886 to ptr
  %t3888 = getelementptr i64, ptr %t3887, i64 2
  %t3889 = load i64, ptr %t3888
  ret i64 %t3889
else1019:
  %t3890 = and i64 %self, -8
  %t3891 = inttoptr i64 %t3890 to ptr
  %t3892 = getelementptr i64, ptr %t3891, i64 2
  %t3893 = load i64, ptr %t3892
  %t3894 = and i64 %self, -8
  %t3895 = inttoptr i64 %t3894 to ptr
  %t3896 = getelementptr i64, ptr %t3895, i64 3
  %t3897 = load i64, ptr %t3896
  %t3898 = or i64 %a0, %t3897
  %t3899 = and i64 %t3898, 7
  %t3900 = icmp eq i64 %t3899, 0
  br i1 %t3900, label %fixfast1020, label %fixslow1021
fixfast1020:
  %t3901 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t3897)
  %t3902 = extractvalue {i64, i1} %t3901, 0
  %t3903 = extractvalue {i64, i1} %t3901, 1
  br i1 %t3903, label %fixslow1021, label %fixmerge1022
fixslow1021:
  %t3904 = call i64 @rt_sub(i64 %a0, i64 %t3897)
  br label %fixmerge1022
fixmerge1022:
  %t3905 = phi i64 [ %t3902, %fixfast1020 ], [ %t3904, %fixslow1021 ]
  %t3906 = and i64 %self, -8
  %t3907 = inttoptr i64 %t3906 to ptr
  %t3908 = getelementptr i64, ptr %t3907, i64 4
  %t3909 = load i64, ptr %t3908
  %t3910 = call i64 @rt_vector_ref(i64 %t3909, i64 %a0)
  %t3911 = call i64 @rt_vector_set(i64 %t3893, i64 %t3905, i64 %t3910)
  %t3912 = or i64 %a0, 8
  %t3913 = and i64 %t3912, 7
  %t3914 = icmp eq i64 %t3913, 0
  br i1 %t3914, label %fixfast1023, label %fixslow1024
fixfast1023:
  %t3915 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3916 = extractvalue {i64, i1} %t3915, 0
  %t3917 = extractvalue {i64, i1} %t3915, 1
  br i1 %t3917, label %fixslow1024, label %fixmerge1025
fixslow1024:
  %t3918 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1025
fixmerge1025:
  %t3919 = phi i64 [ %t3916, %fixfast1023 ], [ %t3918, %fixslow1024 ]
  %t3920 = musttail call fastcc i64 @"scheme.base:code_889"(i64 %self, i64 1, i64 %t3919, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3920
}

define fastcc i64 @"scheme.base:code:vector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3921 = icmp sge i64 %argc, 1
  br i1 %t3921, label %argok1027, label %arityerr1026
arityerr1026:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.322)
  unreachable
argok1027:
  %t3922 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3922
  %t3923 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3923
  %t3924 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3924
  %t3925 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3925
  %t3926 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3926
  %t3927 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3927
  %t3928 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3928
  %t3929 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3929
  %t3930 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t3931 = call i64 @rt_vector_length(i64 %a0)
  %t3932 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3932)
  %t3933 = and i64 %t3932, -8
  %t3934 = inttoptr i64 %t3933 to ptr
  %t3935 = load i64, ptr %t3934
  %t3936 = inttoptr i64 %t3935 to ptr
  %t3937 = call fastcc i64%t3936(i64 %t3932, i64 1, i64 %t3930, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3938 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3938)
  %t3939 = and i64 %t3938, -8
  %t3940 = inttoptr i64 %t3939 to ptr
  %t3941 = load i64, ptr %t3940
  %t3942 = inttoptr i64 %t3941 to ptr
  %t3943 = call fastcc i64%t3942(i64 %t3938, i64 2, i64 %t3930, i64 %t3931, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3944 = load i64, ptr @.sym.slot.324
  %t3945 = icmp eq i64 %t3944, 0
  br i1 %t3945, label %intern1028, label %interned1029
intern1028:
  %t3946 = call i64 @rt_intern(ptr @.str.sym.323)
  store i64 %t3946, ptr @.sym.slot.324
  br label %interned1029
interned1029:
  %t3947 = phi i64 [ %t3944, %argok1027 ], [ %t3946, %intern1028 ]
  %t3948 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3948)
  %t3949 = and i64 %t3948, -8
  %t3950 = inttoptr i64 %t3949 to ptr
  %t3951 = load i64, ptr %t3950
  %t3952 = inttoptr i64 %t3951 to ptr
  %t3953 = call fastcc i64%t3952(i64 %t3948, i64 4, i64 %t3947, i64 %t3937, i64 %t3943, i64 %t3931, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3954 = or i64 %t3943, %t3937
  %t3955 = and i64 %t3954, 7
  %t3956 = icmp eq i64 %t3955, 0
  br i1 %t3956, label %fixfast1030, label %fixslow1031
fixfast1030:
  %t3957 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3943, i64 %t3937)
  %t3958 = extractvalue {i64, i1} %t3957, 0
  %t3959 = extractvalue {i64, i1} %t3957, 1
  br i1 %t3959, label %fixslow1031, label %fixmerge1032
fixslow1031:
  %t3960 = call i64 @rt_sub(i64 %t3943, i64 %t3937)
  br label %fixmerge1032
fixmerge1032:
  %t3961 = phi i64 [ %t3958, %fixfast1030 ], [ %t3960, %fixslow1031 ]
  %t3962 = call i64 @rt_make_vector(i64 %t3961, i64 0)
  %t3963 = call ptr @rt_alloc_words(i64 6)
  %t3964 = ptrtoint ptr %t3963 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_889" to i64), ptr %t3963
  %t3965 = or i64 %t3964, 4
  %t3966 = getelementptr i64, ptr %t3963, i64 1
  store i64 %t3943, ptr %t3966
  %t3967 = getelementptr i64, ptr %t3963, i64 2
  store i64 %t3962, ptr %t3967
  %t3968 = getelementptr i64, ptr %t3963, i64 3
  store i64 %t3937, ptr %t3968
  %t3969 = getelementptr i64, ptr %t3963, i64 4
  store i64 %a0, ptr %t3969
  %t3970 = getelementptr i64, ptr %t3963, i64 5
  store i64 %t3965, ptr %t3970
  %t3971 = musttail call fastcc i64 @"scheme.base:code_889"(i64 %t3965, i64 1, i64 %t3937, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3971
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3972 = call i64 @rt_vector_length(i64 %a0)
  %t3973 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3973)
  %t3974 = and i64 %t3973, -8
  %t3975 = inttoptr i64 %t3974 to ptr
  %t3976 = load i64, ptr %t3975
  %t3977 = inttoptr i64 %t3976 to ptr
  %t3978 = call fastcc i64%t3977(i64 %t3973, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3979 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3979)
  %t3980 = and i64 %t3979, -8
  %t3981 = inttoptr i64 %t3980 to ptr
  %t3982 = load i64, ptr %t3981
  %t3983 = inttoptr i64 %t3982 to ptr
  %t3984 = call fastcc i64%t3983(i64 %t3979, i64 2, i64 2, i64 %t3972, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3985 = load i64, ptr @.sym.slot.324
  %t3986 = icmp eq i64 %t3985, 0
  br i1 %t3986, label %intern1033, label %interned1034
intern1033:
  %t3987 = call i64 @rt_intern(ptr @.str.sym.323)
  store i64 %t3987, ptr @.sym.slot.324
  br label %interned1034
interned1034:
  %t3988 = phi i64 [ %t3985, %entry ], [ %t3987, %intern1033 ]
  %t3989 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3989)
  %t3990 = and i64 %t3989, -8
  %t3991 = inttoptr i64 %t3990 to ptr
  %t3992 = load i64, ptr %t3991
  %t3993 = inttoptr i64 %t3992 to ptr
  %t3994 = call fastcc i64%t3993(i64 %t3989, i64 4, i64 %t3988, i64 %t3978, i64 %t3984, i64 %t3972, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3995 = or i64 %t3984, %t3978
  %t3996 = and i64 %t3995, 7
  %t3997 = icmp eq i64 %t3996, 0
  br i1 %t3997, label %fixfast1035, label %fixslow1036
fixfast1035:
  %t3998 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3984, i64 %t3978)
  %t3999 = extractvalue {i64, i1} %t3998, 0
  %t4000 = extractvalue {i64, i1} %t3998, 1
  br i1 %t4000, label %fixslow1036, label %fixmerge1037
fixslow1036:
  %t4001 = call i64 @rt_sub(i64 %t3984, i64 %t3978)
  br label %fixmerge1037
fixmerge1037:
  %t4002 = phi i64 [ %t3999, %fixfast1035 ], [ %t4001, %fixslow1036 ]
  %t4003 = call i64 @rt_make_vector(i64 %t4002, i64 0)
  %t4004 = call ptr @rt_alloc_words(i64 6)
  %t4005 = ptrtoint ptr %t4004 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_889" to i64), ptr %t4004
  %t4006 = or i64 %t4005, 4
  %t4007 = getelementptr i64, ptr %t4004, i64 1
  store i64 %t3984, ptr %t4007
  %t4008 = getelementptr i64, ptr %t4004, i64 2
  store i64 %t4003, ptr %t4008
  %t4009 = getelementptr i64, ptr %t4004, i64 3
  store i64 %t3978, ptr %t4009
  %t4010 = getelementptr i64, ptr %t4004, i64 4
  store i64 %a0, ptr %t4010
  %t4011 = getelementptr i64, ptr %t4004, i64 5
  store i64 %t4006, ptr %t4011
  %t4012 = musttail call fastcc i64 @"scheme.base:code_889"(i64 %t4006, i64 1, i64 %t3978, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4012
}

define fastcc i64 @"scheme.base:code_905"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4016 = icmp eq i64 %argc, 1
  br i1 %t4016, label %argok1039, label %arityerr1038
arityerr1038:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.326)
  unreachable
argok1039:
  %t4017 = and i64 %self, -8
  %t4018 = inttoptr i64 %t4017 to ptr
  %t4019 = getelementptr i64, ptr %t4018, i64 1
  %t4020 = load i64, ptr %t4019
  %t4021 = or i64 %a0, %t4020
  %t4022 = and i64 %t4021, 7
  %t4023 = icmp eq i64 %t4022, 0
  br i1 %t4023, label %fixfast1040, label %fixslow1041
fixfast1040:
  %t4024 = icmp eq i64 %a0, %t4020
  %t4025 = select i1 %t4024, i64 257, i64 1
  br label %fixmerge1042
fixslow1041:
  %t4026 = call i64 @rt_num_eq(i64 %a0, i64 %t4020)
  br label %fixmerge1042
fixmerge1042:
  %t4027 = phi i64 [ %t4025, %fixfast1040 ], [ %t4026, %fixslow1041 ]
  %t4028 = icmp ne i64 %t4027, 1
  br i1 %t4028, label %then1043, label %else1044
then1043:
  %t4029 = and i64 %self, -8
  %t4030 = inttoptr i64 %t4029 to ptr
  %t4031 = getelementptr i64, ptr %t4030, i64 3
  %t4032 = load i64, ptr %t4031
  %t4033 = call i64 @rt_cdr(i64 %t4032)
  %t4034 = and i64 %self, -8
  %t4035 = inttoptr i64 %t4034 to ptr
  %t4036 = getelementptr i64, ptr %t4035, i64 4
  %t4037 = load i64, ptr %t4036
  %t4038 = and i64 %self, -8
  %t4039 = inttoptr i64 %t4038 to ptr
  %t4040 = getelementptr i64, ptr %t4039, i64 1
  %t4041 = load i64, ptr %t4040
  %t4042 = or i64 %t4037, %t4041
  %t4043 = and i64 %t4042, 7
  %t4044 = icmp eq i64 %t4043, 0
  br i1 %t4044, label %fixfast1045, label %fixslow1046
fixfast1045:
  %t4045 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4037, i64 %t4041)
  %t4046 = extractvalue {i64, i1} %t4045, 0
  %t4047 = extractvalue {i64, i1} %t4045, 1
  br i1 %t4047, label %fixslow1046, label %fixmerge1047
fixslow1046:
  %t4048 = call i64 @rt_add(i64 %t4037, i64 %t4041)
  br label %fixmerge1047
fixmerge1047:
  %t4049 = phi i64 [ %t4046, %fixfast1045 ], [ %t4048, %fixslow1046 ]
  %t4050 = and i64 %self, -8
  %t4051 = inttoptr i64 %t4050 to ptr
  %t4052 = getelementptr i64, ptr %t4051, i64 2
  %t4053 = load i64, ptr %t4052
  %t4054 = musttail call fastcc i64 @"scheme.base:code_903"(i64 %t4053, i64 2, i64 %t4033, i64 %t4049, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4054
else1044:
  %t4055 = and i64 %self, -8
  %t4056 = inttoptr i64 %t4055 to ptr
  %t4057 = getelementptr i64, ptr %t4056, i64 5
  %t4058 = load i64, ptr %t4057
  %t4059 = and i64 %self, -8
  %t4060 = inttoptr i64 %t4059 to ptr
  %t4061 = getelementptr i64, ptr %t4060, i64 4
  %t4062 = load i64, ptr %t4061
  %t4063 = or i64 %t4062, %a0
  %t4064 = and i64 %t4063, 7
  %t4065 = icmp eq i64 %t4064, 0
  br i1 %t4065, label %fixfast1048, label %fixslow1049
fixfast1048:
  %t4066 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4062, i64 %a0)
  %t4067 = extractvalue {i64, i1} %t4066, 0
  %t4068 = extractvalue {i64, i1} %t4066, 1
  br i1 %t4068, label %fixslow1049, label %fixmerge1050
fixslow1049:
  %t4069 = call i64 @rt_add(i64 %t4062, i64 %a0)
  br label %fixmerge1050
fixmerge1050:
  %t4070 = phi i64 [ %t4067, %fixfast1048 ], [ %t4069, %fixslow1049 ]
  %t4071 = and i64 %self, -8
  %t4072 = inttoptr i64 %t4071 to ptr
  %t4073 = getelementptr i64, ptr %t4072, i64 6
  %t4074 = load i64, ptr %t4073
  %t4075 = call i64 @rt_vector_ref(i64 %t4074, i64 %a0)
  %t4076 = call i64 @rt_vector_set(i64 %t4058, i64 %t4070, i64 %t4075)
  %t4077 = or i64 %a0, 8
  %t4078 = and i64 %t4077, 7
  %t4079 = icmp eq i64 %t4078, 0
  br i1 %t4079, label %fixfast1051, label %fixslow1052
fixfast1051:
  %t4080 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4081 = extractvalue {i64, i1} %t4080, 0
  %t4082 = extractvalue {i64, i1} %t4080, 1
  br i1 %t4082, label %fixslow1052, label %fixmerge1053
fixslow1052:
  %t4083 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1053
fixmerge1053:
  %t4084 = phi i64 [ %t4081, %fixfast1051 ], [ %t4083, %fixslow1052 ]
  %t4085 = musttail call fastcc i64 @"scheme.base:code_905"(i64 %self, i64 1, i64 %t4084, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4085
}

define fastcc i64 @"scheme.base:code_903"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4086 = icmp eq i64 %argc, 2
  br i1 %t4086, label %argok1055, label %arityerr1054
arityerr1054:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.328)
  unreachable
argok1055:
  %t4087 = call i64 @rt_null_p(i64 %a0)
  %t4088 = icmp ne i64 %t4087, 1
  br i1 %t4088, label %then1056, label %else1057
then1056:
  %t4089 = and i64 %self, -8
  %t4090 = inttoptr i64 %t4089 to ptr
  %t4091 = getelementptr i64, ptr %t4090, i64 1
  %t4092 = load i64, ptr %t4091
  ret i64 %t4092
else1057:
  %t4093 = call i64 @rt_car(i64 %a0)
  %t4094 = call i64 @rt_vector_length(i64 %t4093)
  %t4095 = call ptr @rt_alloc_words(i64 8)
  %t4096 = ptrtoint ptr %t4095 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_905" to i64), ptr %t4095
  %t4097 = or i64 %t4096, 4
  %t4098 = getelementptr i64, ptr %t4095, i64 1
  store i64 %t4094, ptr %t4098
  %t4099 = and i64 %self, -8
  %t4100 = inttoptr i64 %t4099 to ptr
  %t4101 = getelementptr i64, ptr %t4100, i64 2
  %t4102 = load i64, ptr %t4101
  %t4103 = getelementptr i64, ptr %t4095, i64 2
  store i64 %t4102, ptr %t4103
  %t4104 = getelementptr i64, ptr %t4095, i64 3
  store i64 %a0, ptr %t4104
  %t4105 = getelementptr i64, ptr %t4095, i64 4
  store i64 %a1, ptr %t4105
  %t4106 = and i64 %self, -8
  %t4107 = inttoptr i64 %t4106 to ptr
  %t4108 = getelementptr i64, ptr %t4107, i64 1
  %t4109 = load i64, ptr %t4108
  %t4110 = getelementptr i64, ptr %t4095, i64 5
  store i64 %t4109, ptr %t4110
  %t4111 = getelementptr i64, ptr %t4095, i64 6
  store i64 %t4093, ptr %t4111
  %t4112 = getelementptr i64, ptr %t4095, i64 7
  store i64 %t4097, ptr %t4112
  %t4113 = musttail call fastcc i64 @"scheme.base:code_905"(i64 %t4097, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4113
}

define fastcc i64 @"scheme.base:code:vector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4114 = icmp sge i64 %argc, 0
  br i1 %t4114, label %argok1059, label %arityerr1058
arityerr1058:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.330)
  unreachable
argok1059:
  %t4115 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4115
  %t4116 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4116
  %t4117 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4117
  %t4118 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4118
  %t4119 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4119
  %t4120 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4120
  %t4121 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4121
  %t4122 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4122
  %t4123 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t4124 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t4124)
  %t4125 = and i64 %t4124, -8
  %t4126 = inttoptr i64 %t4125 to ptr
  %t4127 = load i64, ptr %t4126
  %t4128 = inttoptr i64 %t4127 to ptr
  %t4129 = call fastcc i64%t4128(i64 %t4124, i64 1, i64 %t4123, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4130 = call i64 @rt_make_vector(i64 %t4129, i64 0)
  %t4131 = call ptr @rt_alloc_words(i64 3)
  %t4132 = ptrtoint ptr %t4131 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_903" to i64), ptr %t4131
  %t4133 = or i64 %t4132, 4
  %t4134 = getelementptr i64, ptr %t4131, i64 1
  store i64 %t4130, ptr %t4134
  %t4135 = getelementptr i64, ptr %t4131, i64 2
  store i64 %t4133, ptr %t4135
  %t4136 = musttail call fastcc i64 @"scheme.base:code_903"(i64 %t4133, i64 2, i64 %t4123, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4136
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4137 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t4137)
  %t4138 = and i64 %t4137, -8
  %t4139 = inttoptr i64 %t4138 to ptr
  %t4140 = load i64, ptr %t4139
  %t4141 = inttoptr i64 %t4140 to ptr
  %t4142 = call fastcc i64%t4141(i64 %t4137, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4143 = call i64 @rt_make_vector(i64 %t4142, i64 0)
  %t4144 = call ptr @rt_alloc_words(i64 3)
  %t4145 = ptrtoint ptr %t4144 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_903" to i64), ptr %t4144
  %t4146 = or i64 %t4145, 4
  %t4147 = getelementptr i64, ptr %t4144, i64 1
  store i64 %t4143, ptr %t4147
  %t4148 = getelementptr i64, ptr %t4144, i64 2
  store i64 %t4146, ptr %t4148
  %t4149 = musttail call fastcc i64 @"scheme.base:code_903"(i64 %t4146, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4149
}

define fastcc i64 @"scheme.base:code:vec-total"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4153 = icmp eq i64 %argc, 1
  br i1 %t4153, label %argok1061, label %arityerr1060
arityerr1060:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.332)
  unreachable
argok1061:
  %t4154 = call i64 @rt_null_p(i64 %a0)
  %t4155 = icmp ne i64 %t4154, 1
  br i1 %t4155, label %then1062, label %else1063
then1062:
  ret i64 0
else1063:
  %t4156 = call i64 @rt_car(i64 %a0)
  %t4157 = call i64 @rt_vector_length(i64 %t4156)
  %t4158 = call i64 @rt_cdr(i64 %a0)
  %t4159 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t4159)
  %t4160 = and i64 %t4159, -8
  %t4161 = inttoptr i64 %t4160 to ptr
  %t4162 = load i64, ptr %t4161
  %t4163 = inttoptr i64 %t4162 to ptr
  %t4164 = call fastcc i64%t4163(i64 %t4159, i64 1, i64 %t4158, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4165 = or i64 %t4157, %t4164
  %t4166 = and i64 %t4165, 7
  %t4167 = icmp eq i64 %t4166, 0
  br i1 %t4167, label %fixfast1064, label %fixslow1065
fixfast1064:
  %t4168 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4157, i64 %t4164)
  %t4169 = extractvalue {i64, i1} %t4168, 0
  %t4170 = extractvalue {i64, i1} %t4168, 1
  br i1 %t4170, label %fixslow1065, label %fixmerge1066
fixslow1065:
  %t4171 = call i64 @rt_add(i64 %t4157, i64 %t4164)
  br label %fixmerge1066
fixmerge1066:
  %t4172 = phi i64 [ %t4169, %fixfast1064 ], [ %t4171, %fixslow1065 ]
  ret i64 %t4172
}

define fastcc i64 @"scheme.base:code_920"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4176 = icmp eq i64 %argc, 1
  br i1 %t4176, label %argok1068, label %arityerr1067
arityerr1067:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.334)
  unreachable
argok1068:
  %t4177 = and i64 %self, -8
  %t4178 = inttoptr i64 %t4177 to ptr
  %t4179 = getelementptr i64, ptr %t4178, i64 1
  %t4180 = load i64, ptr %t4179
  %t4181 = or i64 %a0, %t4180
  %t4182 = and i64 %t4181, 7
  %t4183 = icmp eq i64 %t4182, 0
  br i1 %t4183, label %fixfast1069, label %fixslow1070
fixfast1069:
  %t4184 = icmp eq i64 %a0, %t4180
  %t4185 = select i1 %t4184, i64 257, i64 1
  br label %fixmerge1071
fixslow1070:
  %t4186 = call i64 @rt_num_eq(i64 %a0, i64 %t4180)
  br label %fixmerge1071
fixmerge1071:
  %t4187 = phi i64 [ %t4185, %fixfast1069 ], [ %t4186, %fixslow1070 ]
  %t4188 = icmp ne i64 %t4187, 1
  br i1 %t4188, label %then1072, label %else1073
then1072:
  %t4189 = load i64, ptr @"emit.internal:void"
  %t4190 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4189, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4190
else1073:
  %t4191 = and i64 %self, -8
  %t4192 = inttoptr i64 %t4191 to ptr
  %t4193 = getelementptr i64, ptr %t4192, i64 2
  %t4194 = load i64, ptr %t4193
  %t4195 = and i64 %self, -8
  %t4196 = inttoptr i64 %t4195 to ptr
  %t4197 = getelementptr i64, ptr %t4196, i64 3
  %t4198 = load i64, ptr %t4197
  %t4199 = call i64 @rt_vector_set(i64 %t4194, i64 %a0, i64 %t4198)
  %t4200 = or i64 %a0, 8
  %t4201 = and i64 %t4200, 7
  %t4202 = icmp eq i64 %t4201, 0
  br i1 %t4202, label %fixfast1074, label %fixslow1075
fixfast1074:
  %t4203 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4204 = extractvalue {i64, i1} %t4203, 0
  %t4205 = extractvalue {i64, i1} %t4203, 1
  br i1 %t4205, label %fixslow1075, label %fixmerge1076
fixslow1075:
  %t4206 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1076
fixmerge1076:
  %t4207 = phi i64 [ %t4204, %fixfast1074 ], [ %t4206, %fixslow1075 ]
  %t4208 = musttail call fastcc i64 @"scheme.base:code_920"(i64 %self, i64 1, i64 %t4207, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4208
}

define fastcc i64 @"scheme.base:code:vector-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4209 = icmp sge i64 %argc, 2
  br i1 %t4209, label %argok1078, label %arityerr1077
arityerr1077:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.336)
  unreachable
argok1078:
  %t4210 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4210
  %t4211 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4211
  %t4212 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4212
  %t4213 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4213
  %t4214 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4214
  %t4215 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4215
  %t4216 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4216
  %t4217 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4217
  %t4218 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t4219 = call i64 @rt_vector_length(i64 %a0)
  %t4220 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4220)
  %t4221 = and i64 %t4220, -8
  %t4222 = inttoptr i64 %t4221 to ptr
  %t4223 = load i64, ptr %t4222
  %t4224 = inttoptr i64 %t4223 to ptr
  %t4225 = call fastcc i64%t4224(i64 %t4220, i64 1, i64 %t4218, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4226 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4226)
  %t4227 = and i64 %t4226, -8
  %t4228 = inttoptr i64 %t4227 to ptr
  %t4229 = load i64, ptr %t4228
  %t4230 = inttoptr i64 %t4229 to ptr
  %t4231 = call fastcc i64%t4230(i64 %t4226, i64 2, i64 %t4218, i64 %t4219, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4232 = load i64, ptr @.sym.slot.338
  %t4233 = icmp eq i64 %t4232, 0
  br i1 %t4233, label %intern1079, label %interned1080
intern1079:
  %t4234 = call i64 @rt_intern(ptr @.str.sym.337)
  store i64 %t4234, ptr @.sym.slot.338
  br label %interned1080
interned1080:
  %t4235 = phi i64 [ %t4232, %argok1078 ], [ %t4234, %intern1079 ]
  %t4236 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4236)
  %t4237 = and i64 %t4236, -8
  %t4238 = inttoptr i64 %t4237 to ptr
  %t4239 = load i64, ptr %t4238
  %t4240 = inttoptr i64 %t4239 to ptr
  %t4241 = call fastcc i64%t4240(i64 %t4236, i64 4, i64 %t4235, i64 %t4225, i64 %t4231, i64 %t4219, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4242 = ptrtoint ptr @.str.obj.340 to i64
  %t4243 = or i64 %t4242, 7
  %t4244 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t4244)
  %t4245 = and i64 %t4244, -8
  %t4246 = inttoptr i64 %t4245 to ptr
  %t4247 = load i64, ptr %t4246
  %t4248 = inttoptr i64 %t4247 to ptr
  %t4249 = call fastcc i64%t4248(i64 %t4244, i64 4, i64 %t4243, i64 %a0, i64 %t4225, i64 %t4231, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4250 = call ptr @rt_alloc_words(i64 5)
  %t4251 = ptrtoint ptr %t4250 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_920" to i64), ptr %t4250
  %t4252 = or i64 %t4251, 4
  %t4253 = getelementptr i64, ptr %t4250, i64 1
  store i64 %t4231, ptr %t4253
  %t4254 = getelementptr i64, ptr %t4250, i64 2
  store i64 %a0, ptr %t4254
  %t4255 = getelementptr i64, ptr %t4250, i64 3
  store i64 %a1, ptr %t4255
  %t4256 = getelementptr i64, ptr %t4250, i64 4
  store i64 %t4252, ptr %t4256
  %t4257 = musttail call fastcc i64 @"scheme.base:code_920"(i64 %t4252, i64 1, i64 %t4225, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4257
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4258 = call i64 @rt_vector_length(i64 %a0)
  %t4259 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4259)
  %t4260 = and i64 %t4259, -8
  %t4261 = inttoptr i64 %t4260 to ptr
  %t4262 = load i64, ptr %t4261
  %t4263 = inttoptr i64 %t4262 to ptr
  %t4264 = call fastcc i64%t4263(i64 %t4259, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4265 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4265)
  %t4266 = and i64 %t4265, -8
  %t4267 = inttoptr i64 %t4266 to ptr
  %t4268 = load i64, ptr %t4267
  %t4269 = inttoptr i64 %t4268 to ptr
  %t4270 = call fastcc i64%t4269(i64 %t4265, i64 2, i64 2, i64 %t4258, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4271 = load i64, ptr @.sym.slot.338
  %t4272 = icmp eq i64 %t4271, 0
  br i1 %t4272, label %intern1081, label %interned1082
intern1081:
  %t4273 = call i64 @rt_intern(ptr @.str.sym.337)
  store i64 %t4273, ptr @.sym.slot.338
  br label %interned1082
interned1082:
  %t4274 = phi i64 [ %t4271, %entry ], [ %t4273, %intern1081 ]
  %t4275 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4275)
  %t4276 = and i64 %t4275, -8
  %t4277 = inttoptr i64 %t4276 to ptr
  %t4278 = load i64, ptr %t4277
  %t4279 = inttoptr i64 %t4278 to ptr
  %t4280 = call fastcc i64%t4279(i64 %t4275, i64 4, i64 %t4274, i64 %t4264, i64 %t4270, i64 %t4258, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4281 = ptrtoint ptr @.str.obj.340 to i64
  %t4282 = or i64 %t4281, 7
  %t4283 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t4283)
  %t4284 = and i64 %t4283, -8
  %t4285 = inttoptr i64 %t4284 to ptr
  %t4286 = load i64, ptr %t4285
  %t4287 = inttoptr i64 %t4286 to ptr
  %t4288 = call fastcc i64%t4287(i64 %t4283, i64 4, i64 %t4282, i64 %a0, i64 %t4264, i64 %t4270, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4289 = call ptr @rt_alloc_words(i64 5)
  %t4290 = ptrtoint ptr %t4289 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_920" to i64), ptr %t4289
  %t4291 = or i64 %t4290, 4
  %t4292 = getelementptr i64, ptr %t4289, i64 1
  store i64 %t4270, ptr %t4292
  %t4293 = getelementptr i64, ptr %t4289, i64 2
  store i64 %a0, ptr %t4293
  %t4294 = getelementptr i64, ptr %t4289, i64 3
  store i64 %a1, ptr %t4294
  %t4295 = getelementptr i64, ptr %t4289, i64 4
  store i64 %t4291, ptr %t4295
  %t4296 = musttail call fastcc i64 @"scheme.base:code_920"(i64 %t4291, i64 1, i64 %t4264, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4296
}

define fastcc i64 @"scheme.base:code_940"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4300 = icmp eq i64 %argc, 1
  br i1 %t4300, label %argok1084, label %arityerr1083
arityerr1083:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.342)
  unreachable
argok1084:
  %t4301 = or i64 %a0, 0
  %t4302 = and i64 %t4301, 7
  %t4303 = icmp eq i64 %t4302, 0
  br i1 %t4303, label %fixfast1085, label %fixslow1086
fixfast1085:
  %t4304 = icmp slt i64 %a0, 0
  %t4305 = select i1 %t4304, i64 257, i64 1
  br label %fixmerge1087
fixslow1086:
  %t4306 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1087
fixmerge1087:
  %t4307 = phi i64 [ %t4305, %fixfast1085 ], [ %t4306, %fixslow1086 ]
  %t4308 = icmp ne i64 %t4307, 1
  br i1 %t4308, label %then1088, label %else1089
then1088:
  %t4309 = load i64, ptr @"emit.internal:void"
  %t4310 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4309, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4310
else1089:
  %t4311 = and i64 %self, -8
  %t4312 = inttoptr i64 %t4311 to ptr
  %t4313 = getelementptr i64, ptr %t4312, i64 1
  %t4314 = load i64, ptr %t4313
  %t4315 = and i64 %self, -8
  %t4316 = inttoptr i64 %t4315 to ptr
  %t4317 = getelementptr i64, ptr %t4316, i64 2
  %t4318 = load i64, ptr %t4317
  %t4319 = or i64 %t4318, %a0
  %t4320 = and i64 %t4319, 7
  %t4321 = icmp eq i64 %t4320, 0
  br i1 %t4321, label %fixfast1090, label %fixslow1091
fixfast1090:
  %t4322 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4318, i64 %a0)
  %t4323 = extractvalue {i64, i1} %t4322, 0
  %t4324 = extractvalue {i64, i1} %t4322, 1
  br i1 %t4324, label %fixslow1091, label %fixmerge1092
fixslow1091:
  %t4325 = call i64 @rt_add(i64 %t4318, i64 %a0)
  br label %fixmerge1092
fixmerge1092:
  %t4326 = phi i64 [ %t4323, %fixfast1090 ], [ %t4325, %fixslow1091 ]
  %t4327 = and i64 %self, -8
  %t4328 = inttoptr i64 %t4327 to ptr
  %t4329 = getelementptr i64, ptr %t4328, i64 3
  %t4330 = load i64, ptr %t4329
  %t4331 = and i64 %self, -8
  %t4332 = inttoptr i64 %t4331 to ptr
  %t4333 = getelementptr i64, ptr %t4332, i64 4
  %t4334 = load i64, ptr %t4333
  %t4335 = or i64 %t4334, %a0
  %t4336 = and i64 %t4335, 7
  %t4337 = icmp eq i64 %t4336, 0
  br i1 %t4337, label %fixfast1093, label %fixslow1094
fixfast1093:
  %t4338 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4334, i64 %a0)
  %t4339 = extractvalue {i64, i1} %t4338, 0
  %t4340 = extractvalue {i64, i1} %t4338, 1
  br i1 %t4340, label %fixslow1094, label %fixmerge1095
fixslow1094:
  %t4341 = call i64 @rt_add(i64 %t4334, i64 %a0)
  br label %fixmerge1095
fixmerge1095:
  %t4342 = phi i64 [ %t4339, %fixfast1093 ], [ %t4341, %fixslow1094 ]
  %t4343 = call i64 @rt_vector_ref(i64 %t4330, i64 %t4342)
  %t4344 = call i64 @rt_vector_set(i64 %t4314, i64 %t4326, i64 %t4343)
  %t4345 = or i64 %a0, 8
  %t4346 = and i64 %t4345, 7
  %t4347 = icmp eq i64 %t4346, 0
  br i1 %t4347, label %fixfast1096, label %fixslow1097
fixfast1096:
  %t4348 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t4349 = extractvalue {i64, i1} %t4348, 0
  %t4350 = extractvalue {i64, i1} %t4348, 1
  br i1 %t4350, label %fixslow1097, label %fixmerge1098
fixslow1097:
  %t4351 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1098
fixmerge1098:
  %t4352 = phi i64 [ %t4349, %fixfast1096 ], [ %t4351, %fixslow1097 ]
  %t4353 = musttail call fastcc i64 @"scheme.base:code_940"(i64 %self, i64 1, i64 %t4352, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4353
}

define fastcc i64 @"scheme.base:code_942"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4354 = icmp eq i64 %argc, 1
  br i1 %t4354, label %argok1100, label %arityerr1099
arityerr1099:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.344)
  unreachable
argok1100:
  %t4355 = and i64 %self, -8
  %t4356 = inttoptr i64 %t4355 to ptr
  %t4357 = getelementptr i64, ptr %t4356, i64 1
  %t4358 = load i64, ptr %t4357
  %t4359 = and i64 %self, -8
  %t4360 = inttoptr i64 %t4359 to ptr
  %t4361 = getelementptr i64, ptr %t4360, i64 2
  %t4362 = load i64, ptr %t4361
  %t4363 = or i64 %t4358, %t4362
  %t4364 = and i64 %t4363, 7
  %t4365 = icmp eq i64 %t4364, 0
  br i1 %t4365, label %fixfast1101, label %fixslow1102
fixfast1101:
  %t4366 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4358, i64 %t4362)
  %t4367 = extractvalue {i64, i1} %t4366, 0
  %t4368 = extractvalue {i64, i1} %t4366, 1
  br i1 %t4368, label %fixslow1102, label %fixmerge1103
fixslow1102:
  %t4369 = call i64 @rt_sub(i64 %t4358, i64 %t4362)
  br label %fixmerge1103
fixmerge1103:
  %t4370 = phi i64 [ %t4367, %fixfast1101 ], [ %t4369, %fixslow1102 ]
  %t4371 = or i64 %a0, %t4370
  %t4372 = and i64 %t4371, 7
  %t4373 = icmp eq i64 %t4372, 0
  br i1 %t4373, label %fixfast1104, label %fixslow1105
fixfast1104:
  %t4374 = icmp eq i64 %a0, %t4370
  %t4375 = select i1 %t4374, i64 257, i64 1
  br label %fixmerge1106
fixslow1105:
  %t4376 = call i64 @rt_num_eq(i64 %a0, i64 %t4370)
  br label %fixmerge1106
fixmerge1106:
  %t4377 = phi i64 [ %t4375, %fixfast1104 ], [ %t4376, %fixslow1105 ]
  %t4378 = icmp ne i64 %t4377, 1
  br i1 %t4378, label %then1107, label %else1108
then1107:
  %t4379 = load i64, ptr @"emit.internal:void"
  %t4380 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4379, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4380
else1108:
  %t4381 = and i64 %self, -8
  %t4382 = inttoptr i64 %t4381 to ptr
  %t4383 = getelementptr i64, ptr %t4382, i64 3
  %t4384 = load i64, ptr %t4383
  %t4385 = and i64 %self, -8
  %t4386 = inttoptr i64 %t4385 to ptr
  %t4387 = getelementptr i64, ptr %t4386, i64 4
  %t4388 = load i64, ptr %t4387
  %t4389 = or i64 %t4388, %a0
  %t4390 = and i64 %t4389, 7
  %t4391 = icmp eq i64 %t4390, 0
  br i1 %t4391, label %fixfast1109, label %fixslow1110
fixfast1109:
  %t4392 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4388, i64 %a0)
  %t4393 = extractvalue {i64, i1} %t4392, 0
  %t4394 = extractvalue {i64, i1} %t4392, 1
  br i1 %t4394, label %fixslow1110, label %fixmerge1111
fixslow1110:
  %t4395 = call i64 @rt_add(i64 %t4388, i64 %a0)
  br label %fixmerge1111
fixmerge1111:
  %t4396 = phi i64 [ %t4393, %fixfast1109 ], [ %t4395, %fixslow1110 ]
  %t4397 = and i64 %self, -8
  %t4398 = inttoptr i64 %t4397 to ptr
  %t4399 = getelementptr i64, ptr %t4398, i64 5
  %t4400 = load i64, ptr %t4399
  %t4401 = and i64 %self, -8
  %t4402 = inttoptr i64 %t4401 to ptr
  %t4403 = getelementptr i64, ptr %t4402, i64 2
  %t4404 = load i64, ptr %t4403
  %t4405 = or i64 %t4404, %a0
  %t4406 = and i64 %t4405, 7
  %t4407 = icmp eq i64 %t4406, 0
  br i1 %t4407, label %fixfast1112, label %fixslow1113
fixfast1112:
  %t4408 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4404, i64 %a0)
  %t4409 = extractvalue {i64, i1} %t4408, 0
  %t4410 = extractvalue {i64, i1} %t4408, 1
  br i1 %t4410, label %fixslow1113, label %fixmerge1114
fixslow1113:
  %t4411 = call i64 @rt_add(i64 %t4404, i64 %a0)
  br label %fixmerge1114
fixmerge1114:
  %t4412 = phi i64 [ %t4409, %fixfast1112 ], [ %t4411, %fixslow1113 ]
  %t4413 = call i64 @rt_vector_ref(i64 %t4400, i64 %t4412)
  %t4414 = call i64 @rt_vector_set(i64 %t4384, i64 %t4396, i64 %t4413)
  %t4415 = or i64 %a0, 8
  %t4416 = and i64 %t4415, 7
  %t4417 = icmp eq i64 %t4416, 0
  br i1 %t4417, label %fixfast1115, label %fixslow1116
fixfast1115:
  %t4418 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4419 = extractvalue {i64, i1} %t4418, 0
  %t4420 = extractvalue {i64, i1} %t4418, 1
  br i1 %t4420, label %fixslow1116, label %fixmerge1117
fixslow1116:
  %t4421 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1117
fixmerge1117:
  %t4422 = phi i64 [ %t4419, %fixfast1115 ], [ %t4421, %fixslow1116 ]
  %t4423 = musttail call fastcc i64 @"scheme.base:code_942"(i64 %self, i64 1, i64 %t4422, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4423
}

define fastcc i64 @"scheme.base:code:vector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4424 = icmp sge i64 %argc, 3
  br i1 %t4424, label %argok1119, label %arityerr1118
arityerr1118:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.346)
  unreachable
argok1119:
  %t4425 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4425
  %t4426 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4426
  %t4427 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4427
  %t4428 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4428
  %t4429 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4429
  %t4430 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4430
  %t4431 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4431
  %t4432 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4432
  %t4433 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %restspill, ptr %overflow)
  %t4434 = call i64 @rt_vector_length(i64 %a2)
  %t4435 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4435)
  %t4436 = and i64 %t4435, -8
  %t4437 = inttoptr i64 %t4436 to ptr
  %t4438 = load i64, ptr %t4437
  %t4439 = inttoptr i64 %t4438 to ptr
  %t4440 = call fastcc i64%t4439(i64 %t4435, i64 1, i64 %t4433, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4441 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4441)
  %t4442 = and i64 %t4441, -8
  %t4443 = inttoptr i64 %t4442 to ptr
  %t4444 = load i64, ptr %t4443
  %t4445 = inttoptr i64 %t4444 to ptr
  %t4446 = call fastcc i64%t4445(i64 %t4441, i64 2, i64 %t4433, i64 %t4434, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4447 = load i64, ptr @.sym.slot.348
  %t4448 = icmp eq i64 %t4447, 0
  br i1 %t4448, label %intern1120, label %interned1121
intern1120:
  %t4449 = call i64 @rt_intern(ptr @.str.sym.347)
  store i64 %t4449, ptr @.sym.slot.348
  br label %interned1121
interned1121:
  %t4450 = phi i64 [ %t4447, %argok1119 ], [ %t4449, %intern1120 ]
  %t4451 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4451)
  %t4452 = and i64 %t4451, -8
  %t4453 = inttoptr i64 %t4452 to ptr
  %t4454 = load i64, ptr %t4453
  %t4455 = inttoptr i64 %t4454 to ptr
  %t4456 = call fastcc i64%t4455(i64 %t4451, i64 4, i64 %t4450, i64 %t4440, i64 %t4446, i64 %t4434, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4457 = load i64, ptr @.sym.slot.348
  %t4458 = icmp eq i64 %t4457, 0
  br i1 %t4458, label %intern1122, label %interned1123
intern1122:
  %t4459 = call i64 @rt_intern(ptr @.str.sym.347)
  store i64 %t4459, ptr @.sym.slot.348
  br label %interned1123
interned1123:
  %t4460 = phi i64 [ %t4457, %interned1121 ], [ %t4459, %intern1122 ]
  %t4461 = or i64 %t4446, %t4440
  %t4462 = and i64 %t4461, 7
  %t4463 = icmp eq i64 %t4462, 0
  br i1 %t4463, label %fixfast1124, label %fixslow1125
fixfast1124:
  %t4464 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4446, i64 %t4440)
  %t4465 = extractvalue {i64, i1} %t4464, 0
  %t4466 = extractvalue {i64, i1} %t4464, 1
  br i1 %t4466, label %fixslow1125, label %fixmerge1126
fixslow1125:
  %t4467 = call i64 @rt_sub(i64 %t4446, i64 %t4440)
  br label %fixmerge1126
fixmerge1126:
  %t4468 = phi i64 [ %t4465, %fixfast1124 ], [ %t4467, %fixslow1125 ]
  %t4469 = or i64 %a1, %t4468
  %t4470 = and i64 %t4469, 7
  %t4471 = icmp eq i64 %t4470, 0
  br i1 %t4471, label %fixfast1127, label %fixslow1128
fixfast1127:
  %t4472 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t4468)
  %t4473 = extractvalue {i64, i1} %t4472, 0
  %t4474 = extractvalue {i64, i1} %t4472, 1
  br i1 %t4474, label %fixslow1128, label %fixmerge1129
fixslow1128:
  %t4475 = call i64 @rt_add(i64 %a1, i64 %t4468)
  br label %fixmerge1129
fixmerge1129:
  %t4476 = phi i64 [ %t4473, %fixfast1127 ], [ %t4475, %fixslow1128 ]
  %t4477 = call i64 @rt_vector_length(i64 %a0)
  %t4478 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4478)
  %t4479 = and i64 %t4478, -8
  %t4480 = inttoptr i64 %t4479 to ptr
  %t4481 = load i64, ptr %t4480
  %t4482 = inttoptr i64 %t4481 to ptr
  %t4483 = call fastcc i64%t4482(i64 %t4478, i64 4, i64 %t4460, i64 %a1, i64 %t4476, i64 %t4477, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4484 = ptrtoint ptr @.str.obj.350 to i64
  %t4485 = or i64 %t4484, 7
  %t4486 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t4486)
  %t4487 = and i64 %t4486, -8
  %t4488 = inttoptr i64 %t4487 to ptr
  %t4489 = load i64, ptr %t4488
  %t4490 = inttoptr i64 %t4489 to ptr
  %t4491 = call fastcc i64%t4490(i64 %t4486, i64 4, i64 %t4485, i64 %a0, i64 %t4440, i64 %t4446, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4492 = or i64 %t4440, %a1
  %t4493 = and i64 %t4492, 7
  %t4494 = icmp eq i64 %t4493, 0
  br i1 %t4494, label %fixfast1130, label %fixslow1131
fixfast1130:
  %t4495 = icmp slt i64 %t4440, %a1
  %t4496 = select i1 %t4495, i64 257, i64 1
  br label %fixmerge1132
fixslow1131:
  %t4497 = call i64 @rt_lt(i64 %t4440, i64 %a1)
  br label %fixmerge1132
fixmerge1132:
  %t4498 = phi i64 [ %t4496, %fixfast1130 ], [ %t4497, %fixslow1131 ]
  %t4499 = icmp ne i64 %t4498, 1
  br i1 %t4499, label %then1133, label %else1134
then1133:
  %t4500 = call ptr @rt_alloc_words(i64 6)
  %t4501 = ptrtoint ptr %t4500 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_940" to i64), ptr %t4500
  %t4502 = or i64 %t4501, 4
  %t4503 = getelementptr i64, ptr %t4500, i64 1
  store i64 %a0, ptr %t4503
  %t4504 = getelementptr i64, ptr %t4500, i64 2
  store i64 %a1, ptr %t4504
  %t4505 = getelementptr i64, ptr %t4500, i64 3
  store i64 %a2, ptr %t4505
  %t4506 = getelementptr i64, ptr %t4500, i64 4
  store i64 %t4440, ptr %t4506
  %t4507 = getelementptr i64, ptr %t4500, i64 5
  store i64 %t4502, ptr %t4507
  %t4508 = or i64 %t4446, %t4440
  %t4509 = and i64 %t4508, 7
  %t4510 = icmp eq i64 %t4509, 0
  br i1 %t4510, label %fixfast1135, label %fixslow1136
fixfast1135:
  %t4511 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4446, i64 %t4440)
  %t4512 = extractvalue {i64, i1} %t4511, 0
  %t4513 = extractvalue {i64, i1} %t4511, 1
  br i1 %t4513, label %fixslow1136, label %fixmerge1137
fixslow1136:
  %t4514 = call i64 @rt_sub(i64 %t4446, i64 %t4440)
  br label %fixmerge1137
fixmerge1137:
  %t4515 = phi i64 [ %t4512, %fixfast1135 ], [ %t4514, %fixslow1136 ]
  %t4516 = or i64 %t4515, 8
  %t4517 = and i64 %t4516, 7
  %t4518 = icmp eq i64 %t4517, 0
  br i1 %t4518, label %fixfast1138, label %fixslow1139
fixfast1138:
  %t4519 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4515, i64 8)
  %t4520 = extractvalue {i64, i1} %t4519, 0
  %t4521 = extractvalue {i64, i1} %t4519, 1
  br i1 %t4521, label %fixslow1139, label %fixmerge1140
fixslow1139:
  %t4522 = call i64 @rt_sub(i64 %t4515, i64 8)
  br label %fixmerge1140
fixmerge1140:
  %t4523 = phi i64 [ %t4520, %fixfast1138 ], [ %t4522, %fixslow1139 ]
  %t4524 = musttail call fastcc i64 @"scheme.base:code_940"(i64 %t4502, i64 1, i64 %t4523, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4524
else1134:
  %t4525 = call ptr @rt_alloc_words(i64 7)
  %t4526 = ptrtoint ptr %t4525 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_942" to i64), ptr %t4525
  %t4527 = or i64 %t4526, 4
  %t4528 = getelementptr i64, ptr %t4525, i64 1
  store i64 %t4446, ptr %t4528
  %t4529 = getelementptr i64, ptr %t4525, i64 2
  store i64 %t4440, ptr %t4529
  %t4530 = getelementptr i64, ptr %t4525, i64 3
  store i64 %a0, ptr %t4530
  %t4531 = getelementptr i64, ptr %t4525, i64 4
  store i64 %a1, ptr %t4531
  %t4532 = getelementptr i64, ptr %t4525, i64 5
  store i64 %a2, ptr %t4532
  %t4533 = getelementptr i64, ptr %t4525, i64 6
  store i64 %t4527, ptr %t4533
  %t4534 = musttail call fastcc i64 @"scheme.base:code_942"(i64 %t4527, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4534
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4535 = call i64 @rt_vector_length(i64 %a2)
  %t4536 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4536)
  %t4537 = and i64 %t4536, -8
  %t4538 = inttoptr i64 %t4537 to ptr
  %t4539 = load i64, ptr %t4538
  %t4540 = inttoptr i64 %t4539 to ptr
  %t4541 = call fastcc i64%t4540(i64 %t4536, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4542 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4542)
  %t4543 = and i64 %t4542, -8
  %t4544 = inttoptr i64 %t4543 to ptr
  %t4545 = load i64, ptr %t4544
  %t4546 = inttoptr i64 %t4545 to ptr
  %t4547 = call fastcc i64%t4546(i64 %t4542, i64 2, i64 2, i64 %t4535, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4548 = load i64, ptr @.sym.slot.348
  %t4549 = icmp eq i64 %t4548, 0
  br i1 %t4549, label %intern1141, label %interned1142
intern1141:
  %t4550 = call i64 @rt_intern(ptr @.str.sym.347)
  store i64 %t4550, ptr @.sym.slot.348
  br label %interned1142
interned1142:
  %t4551 = phi i64 [ %t4548, %entry ], [ %t4550, %intern1141 ]
  %t4552 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4552)
  %t4553 = and i64 %t4552, -8
  %t4554 = inttoptr i64 %t4553 to ptr
  %t4555 = load i64, ptr %t4554
  %t4556 = inttoptr i64 %t4555 to ptr
  %t4557 = call fastcc i64%t4556(i64 %t4552, i64 4, i64 %t4551, i64 %t4541, i64 %t4547, i64 %t4535, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4558 = load i64, ptr @.sym.slot.348
  %t4559 = icmp eq i64 %t4558, 0
  br i1 %t4559, label %intern1143, label %interned1144
intern1143:
  %t4560 = call i64 @rt_intern(ptr @.str.sym.347)
  store i64 %t4560, ptr @.sym.slot.348
  br label %interned1144
interned1144:
  %t4561 = phi i64 [ %t4558, %interned1142 ], [ %t4560, %intern1143 ]
  %t4562 = or i64 %t4547, %t4541
  %t4563 = and i64 %t4562, 7
  %t4564 = icmp eq i64 %t4563, 0
  br i1 %t4564, label %fixfast1145, label %fixslow1146
fixfast1145:
  %t4565 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4547, i64 %t4541)
  %t4566 = extractvalue {i64, i1} %t4565, 0
  %t4567 = extractvalue {i64, i1} %t4565, 1
  br i1 %t4567, label %fixslow1146, label %fixmerge1147
fixslow1146:
  %t4568 = call i64 @rt_sub(i64 %t4547, i64 %t4541)
  br label %fixmerge1147
fixmerge1147:
  %t4569 = phi i64 [ %t4566, %fixfast1145 ], [ %t4568, %fixslow1146 ]
  %t4570 = or i64 %a1, %t4569
  %t4571 = and i64 %t4570, 7
  %t4572 = icmp eq i64 %t4571, 0
  br i1 %t4572, label %fixfast1148, label %fixslow1149
fixfast1148:
  %t4573 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t4569)
  %t4574 = extractvalue {i64, i1} %t4573, 0
  %t4575 = extractvalue {i64, i1} %t4573, 1
  br i1 %t4575, label %fixslow1149, label %fixmerge1150
fixslow1149:
  %t4576 = call i64 @rt_add(i64 %a1, i64 %t4569)
  br label %fixmerge1150
fixmerge1150:
  %t4577 = phi i64 [ %t4574, %fixfast1148 ], [ %t4576, %fixslow1149 ]
  %t4578 = call i64 @rt_vector_length(i64 %a0)
  %t4579 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4579)
  %t4580 = and i64 %t4579, -8
  %t4581 = inttoptr i64 %t4580 to ptr
  %t4582 = load i64, ptr %t4581
  %t4583 = inttoptr i64 %t4582 to ptr
  %t4584 = call fastcc i64%t4583(i64 %t4579, i64 4, i64 %t4561, i64 %a1, i64 %t4577, i64 %t4578, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4585 = ptrtoint ptr @.str.obj.350 to i64
  %t4586 = or i64 %t4585, 7
  %t4587 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t4587)
  %t4588 = and i64 %t4587, -8
  %t4589 = inttoptr i64 %t4588 to ptr
  %t4590 = load i64, ptr %t4589
  %t4591 = inttoptr i64 %t4590 to ptr
  %t4592 = call fastcc i64%t4591(i64 %t4587, i64 4, i64 %t4586, i64 %a0, i64 %t4541, i64 %t4547, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4593 = or i64 %t4541, %a1
  %t4594 = and i64 %t4593, 7
  %t4595 = icmp eq i64 %t4594, 0
  br i1 %t4595, label %fixfast1151, label %fixslow1152
fixfast1151:
  %t4596 = icmp slt i64 %t4541, %a1
  %t4597 = select i1 %t4596, i64 257, i64 1
  br label %fixmerge1153
fixslow1152:
  %t4598 = call i64 @rt_lt(i64 %t4541, i64 %a1)
  br label %fixmerge1153
fixmerge1153:
  %t4599 = phi i64 [ %t4597, %fixfast1151 ], [ %t4598, %fixslow1152 ]
  %t4600 = icmp ne i64 %t4599, 1
  br i1 %t4600, label %then1154, label %else1155
then1154:
  %t4601 = call ptr @rt_alloc_words(i64 6)
  %t4602 = ptrtoint ptr %t4601 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_940" to i64), ptr %t4601
  %t4603 = or i64 %t4602, 4
  %t4604 = getelementptr i64, ptr %t4601, i64 1
  store i64 %a0, ptr %t4604
  %t4605 = getelementptr i64, ptr %t4601, i64 2
  store i64 %a1, ptr %t4605
  %t4606 = getelementptr i64, ptr %t4601, i64 3
  store i64 %a2, ptr %t4606
  %t4607 = getelementptr i64, ptr %t4601, i64 4
  store i64 %t4541, ptr %t4607
  %t4608 = getelementptr i64, ptr %t4601, i64 5
  store i64 %t4603, ptr %t4608
  %t4609 = or i64 %t4547, %t4541
  %t4610 = and i64 %t4609, 7
  %t4611 = icmp eq i64 %t4610, 0
  br i1 %t4611, label %fixfast1156, label %fixslow1157
fixfast1156:
  %t4612 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4547, i64 %t4541)
  %t4613 = extractvalue {i64, i1} %t4612, 0
  %t4614 = extractvalue {i64, i1} %t4612, 1
  br i1 %t4614, label %fixslow1157, label %fixmerge1158
fixslow1157:
  %t4615 = call i64 @rt_sub(i64 %t4547, i64 %t4541)
  br label %fixmerge1158
fixmerge1158:
  %t4616 = phi i64 [ %t4613, %fixfast1156 ], [ %t4615, %fixslow1157 ]
  %t4617 = or i64 %t4616, 8
  %t4618 = and i64 %t4617, 7
  %t4619 = icmp eq i64 %t4618, 0
  br i1 %t4619, label %fixfast1159, label %fixslow1160
fixfast1159:
  %t4620 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4616, i64 8)
  %t4621 = extractvalue {i64, i1} %t4620, 0
  %t4622 = extractvalue {i64, i1} %t4620, 1
  br i1 %t4622, label %fixslow1160, label %fixmerge1161
fixslow1160:
  %t4623 = call i64 @rt_sub(i64 %t4616, i64 8)
  br label %fixmerge1161
fixmerge1161:
  %t4624 = phi i64 [ %t4621, %fixfast1159 ], [ %t4623, %fixslow1160 ]
  %t4625 = musttail call fastcc i64 @"scheme.base:code_940"(i64 %t4603, i64 1, i64 %t4624, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4625
else1155:
  %t4626 = call ptr @rt_alloc_words(i64 7)
  %t4627 = ptrtoint ptr %t4626 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_942" to i64), ptr %t4626
  %t4628 = or i64 %t4627, 4
  %t4629 = getelementptr i64, ptr %t4626, i64 1
  store i64 %t4547, ptr %t4629
  %t4630 = getelementptr i64, ptr %t4626, i64 2
  store i64 %t4541, ptr %t4630
  %t4631 = getelementptr i64, ptr %t4626, i64 3
  store i64 %a0, ptr %t4631
  %t4632 = getelementptr i64, ptr %t4626, i64 4
  store i64 %a1, ptr %t4632
  %t4633 = getelementptr i64, ptr %t4626, i64 5
  store i64 %a2, ptr %t4633
  %t4634 = getelementptr i64, ptr %t4626, i64 6
  store i64 %t4628, ptr %t4634
  %t4635 = musttail call fastcc i64 @"scheme.base:code_942"(i64 %t4628, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4635
}

define fastcc i64 @"scheme.base:code_961"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4639 = icmp eq i64 %argc, 1
  br i1 %t4639, label %argok1163, label %arityerr1162
arityerr1162:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.352)
  unreachable
argok1163:
  %t4640 = and i64 %self, -8
  %t4641 = inttoptr i64 %t4640 to ptr
  %t4642 = getelementptr i64, ptr %t4641, i64 1
  %t4643 = load i64, ptr %t4642
  %t4644 = or i64 %a0, %t4643
  %t4645 = and i64 %t4644, 7
  %t4646 = icmp eq i64 %t4645, 0
  br i1 %t4646, label %fixfast1164, label %fixslow1165
fixfast1164:
  %t4647 = icmp eq i64 %a0, %t4643
  %t4648 = select i1 %t4647, i64 257, i64 1
  br label %fixmerge1166
fixslow1165:
  %t4649 = call i64 @rt_num_eq(i64 %a0, i64 %t4643)
  br label %fixmerge1166
fixmerge1166:
  %t4650 = phi i64 [ %t4648, %fixfast1164 ], [ %t4649, %fixslow1165 ]
  %t4651 = icmp ne i64 %t4650, 1
  br i1 %t4651, label %then1167, label %else1168
then1167:
  %t4652 = and i64 %self, -8
  %t4653 = inttoptr i64 %t4652 to ptr
  %t4654 = getelementptr i64, ptr %t4653, i64 2
  %t4655 = load i64, ptr %t4654
  ret i64 %t4655
else1168:
  %t4656 = and i64 %self, -8
  %t4657 = inttoptr i64 %t4656 to ptr
  %t4658 = getelementptr i64, ptr %t4657, i64 2
  %t4659 = load i64, ptr %t4658
  %t4660 = and i64 %self, -8
  %t4661 = inttoptr i64 %t4660 to ptr
  %t4662 = getelementptr i64, ptr %t4661, i64 4
  %t4663 = load i64, ptr %t4662
  %t4664 = call i64 @rt_vector_ref(i64 %t4663, i64 %a0)
  %t4665 = and i64 %self, -8
  %t4666 = inttoptr i64 %t4665 to ptr
  %t4667 = getelementptr i64, ptr %t4666, i64 3
  %t4668 = load i64, ptr %t4667
  call void @rt_check_callable(i64 %t4668)
  %t4669 = and i64 %t4668, -8
  %t4670 = inttoptr i64 %t4669 to ptr
  %t4671 = load i64, ptr %t4670
  %t4672 = inttoptr i64 %t4671 to ptr
  %t4673 = call fastcc i64%t4672(i64 %t4668, i64 1, i64 %t4664, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4674 = call i64 @rt_vector_set(i64 %t4659, i64 %a0, i64 %t4673)
  %t4675 = or i64 %a0, 8
  %t4676 = and i64 %t4675, 7
  %t4677 = icmp eq i64 %t4676, 0
  br i1 %t4677, label %fixfast1169, label %fixslow1170
fixfast1169:
  %t4678 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4679 = extractvalue {i64, i1} %t4678, 0
  %t4680 = extractvalue {i64, i1} %t4678, 1
  br i1 %t4680, label %fixslow1170, label %fixmerge1171
fixslow1170:
  %t4681 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1171
fixmerge1171:
  %t4682 = phi i64 [ %t4679, %fixfast1169 ], [ %t4681, %fixslow1170 ]
  %t4683 = musttail call fastcc i64 @"scheme.base:code_961"(i64 %self, i64 1, i64 %t4682, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4683
}

define fastcc i64 @"scheme.base:code_963"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4684 = icmp eq i64 %argc, 1
  br i1 %t4684, label %argok1173, label %arityerr1172
arityerr1172:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.354)
  unreachable
argok1173:
  %t4685 = and i64 %self, -8
  %t4686 = inttoptr i64 %t4685 to ptr
  %t4687 = getelementptr i64, ptr %t4686, i64 1
  %t4688 = load i64, ptr %t4687
  %t4689 = or i64 %a0, %t4688
  %t4690 = and i64 %t4689, 7
  %t4691 = icmp eq i64 %t4690, 0
  br i1 %t4691, label %fixfast1174, label %fixslow1175
fixfast1174:
  %t4692 = icmp eq i64 %a0, %t4688
  %t4693 = select i1 %t4692, i64 257, i64 1
  br label %fixmerge1176
fixslow1175:
  %t4694 = call i64 @rt_num_eq(i64 %a0, i64 %t4688)
  br label %fixmerge1176
fixmerge1176:
  %t4695 = phi i64 [ %t4693, %fixfast1174 ], [ %t4694, %fixslow1175 ]
  %t4696 = icmp ne i64 %t4695, 1
  br i1 %t4696, label %then1177, label %else1178
then1177:
  %t4697 = and i64 %self, -8
  %t4698 = inttoptr i64 %t4697 to ptr
  %t4699 = getelementptr i64, ptr %t4698, i64 2
  %t4700 = load i64, ptr %t4699
  ret i64 %t4700
else1178:
  %t4701 = and i64 %self, -8
  %t4702 = inttoptr i64 %t4701 to ptr
  %t4703 = getelementptr i64, ptr %t4702, i64 2
  %t4704 = load i64, ptr %t4703
  %t4705 = and i64 %self, -8
  %t4706 = inttoptr i64 %t4705 to ptr
  %t4707 = getelementptr i64, ptr %t4706, i64 4
  %t4708 = load i64, ptr %t4707
  %t4709 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4709)
  %t4710 = and i64 %t4709, -8
  %t4711 = inttoptr i64 %t4710 to ptr
  %t4712 = load i64, ptr %t4711
  %t4713 = inttoptr i64 %t4712 to ptr
  %t4714 = call fastcc i64%t4713(i64 %t4709, i64 2, i64 %t4708, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4715 = and i64 %self, -8
  %t4716 = inttoptr i64 %t4715 to ptr
  %t4717 = getelementptr i64, ptr %t4716, i64 3
  %t4718 = load i64, ptr %t4717
  call void @rt_check_callable(i64 %t4718)
  %t4719 = and i64 %t4718, -8
  %t4720 = inttoptr i64 %t4719 to ptr
  %t4721 = load i64, ptr %t4720
  %t4722 = inttoptr i64 %t4721 to ptr
  %t4723 = call i64 @rt_list_length(i64 %t4714)
  %t4724 = add i64 0, %t4723
  %t4725 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t4714, i64 8)
  %t4737 = getelementptr i64, ptr %t4725, i64 0
  %t4729 = load i64, ptr %t4737
  %t4738 = getelementptr i64, ptr %t4725, i64 1
  %t4730 = load i64, ptr %t4738
  %t4739 = getelementptr i64, ptr %t4725, i64 2
  %t4731 = load i64, ptr %t4739
  %t4740 = getelementptr i64, ptr %t4725, i64 3
  %t4732 = load i64, ptr %t4740
  %t4741 = getelementptr i64, ptr %t4725, i64 4
  %t4733 = load i64, ptr %t4741
  %t4742 = getelementptr i64, ptr %t4725, i64 5
  %t4734 = load i64, ptr %t4742
  %t4743 = getelementptr i64, ptr %t4725, i64 6
  %t4735 = load i64, ptr %t4743
  %t4744 = getelementptr i64, ptr %t4725, i64 7
  %t4736 = load i64, ptr %t4744
  %t4726 = icmp sgt i64 %t4724, 8
  %t4727 = getelementptr i64, ptr %t4725, i64 8
  %t4728 = select i1 %t4726, ptr %t4727, ptr null
  %t4745 = call fastcc i64%t4722(i64 %t4718, i64 %t4724, i64 %t4729, i64 %t4730, i64 %t4731, i64 %t4732, i64 %t4733, i64 %t4734, i64 %t4735, i64 %t4736, ptr %t4728)
  %t4746 = call i64 @rt_vector_set(i64 %t4704, i64 %a0, i64 %t4745)
  %t4747 = or i64 %a0, 8
  %t4748 = and i64 %t4747, 7
  %t4749 = icmp eq i64 %t4748, 0
  br i1 %t4749, label %fixfast1179, label %fixslow1180
fixfast1179:
  %t4750 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4751 = extractvalue {i64, i1} %t4750, 0
  %t4752 = extractvalue {i64, i1} %t4750, 1
  br i1 %t4752, label %fixslow1180, label %fixmerge1181
fixslow1180:
  %t4753 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1181
fixmerge1181:
  %t4754 = phi i64 [ %t4751, %fixfast1179 ], [ %t4753, %fixslow1180 ]
  %t4755 = musttail call fastcc i64 @"scheme.base:code_963"(i64 %self, i64 1, i64 %t4754, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4755
}

define fastcc i64 @"scheme.base:code:vector-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4756 = icmp sge i64 %argc, 2
  br i1 %t4756, label %argok1183, label %arityerr1182
arityerr1182:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.356)
  unreachable
argok1183:
  %t4757 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4757
  %t4758 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4758
  %t4759 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4759
  %t4760 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4760
  %t4761 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4761
  %t4762 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4762
  %t4763 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4763
  %t4764 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4764
  %t4765 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t4766 = call i64 @rt_null_p(i64 %t4765)
  %t4767 = icmp ne i64 %t4766, 1
  br i1 %t4767, label %then1184, label %else1185
then1184:
  %t4768 = call i64 @rt_vector_length(i64 %a1)
  %t4769 = call i64 @rt_make_vector(i64 %t4768, i64 0)
  %t4770 = call ptr @rt_alloc_words(i64 6)
  %t4771 = ptrtoint ptr %t4770 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_961" to i64), ptr %t4770
  %t4772 = or i64 %t4771, 4
  %t4773 = getelementptr i64, ptr %t4770, i64 1
  store i64 %t4768, ptr %t4773
  %t4774 = getelementptr i64, ptr %t4770, i64 2
  store i64 %t4769, ptr %t4774
  %t4775 = getelementptr i64, ptr %t4770, i64 3
  store i64 %a0, ptr %t4775
  %t4776 = getelementptr i64, ptr %t4770, i64 4
  store i64 %a1, ptr %t4776
  %t4777 = getelementptr i64, ptr %t4770, i64 5
  store i64 %t4772, ptr %t4777
  %t4778 = musttail call fastcc i64 @"scheme.base:code_961"(i64 %t4772, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4778
else1185:
  %t4779 = call i64 @rt_cons(i64 %a1, i64 %t4765)
  %t4780 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4780)
  %t4781 = and i64 %t4780, -8
  %t4782 = inttoptr i64 %t4781 to ptr
  %t4783 = load i64, ptr %t4782
  %t4784 = inttoptr i64 %t4783 to ptr
  %t4785 = call fastcc i64%t4784(i64 %t4780, i64 1, i64 %t4779, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4786 = call i64 @rt_make_vector(i64 %t4785, i64 0)
  %t4787 = call ptr @rt_alloc_words(i64 6)
  %t4788 = ptrtoint ptr %t4787 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_963" to i64), ptr %t4787
  %t4789 = or i64 %t4788, 4
  %t4790 = getelementptr i64, ptr %t4787, i64 1
  store i64 %t4785, ptr %t4790
  %t4791 = getelementptr i64, ptr %t4787, i64 2
  store i64 %t4786, ptr %t4791
  %t4792 = getelementptr i64, ptr %t4787, i64 3
  store i64 %a0, ptr %t4792
  %t4793 = getelementptr i64, ptr %t4787, i64 4
  store i64 %t4779, ptr %t4793
  %t4794 = getelementptr i64, ptr %t4787, i64 5
  store i64 %t4789, ptr %t4794
  %t4795 = musttail call fastcc i64 @"scheme.base:code_963"(i64 %t4789, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4795
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4796 = call i64 @rt_null_p(i64 2)
  %t4797 = icmp ne i64 %t4796, 1
  br i1 %t4797, label %then1186, label %else1187
then1186:
  %t4798 = call i64 @rt_vector_length(i64 %a1)
  %t4799 = call i64 @rt_make_vector(i64 %t4798, i64 0)
  %t4800 = call ptr @rt_alloc_words(i64 6)
  %t4801 = ptrtoint ptr %t4800 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_961" to i64), ptr %t4800
  %t4802 = or i64 %t4801, 4
  %t4803 = getelementptr i64, ptr %t4800, i64 1
  store i64 %t4798, ptr %t4803
  %t4804 = getelementptr i64, ptr %t4800, i64 2
  store i64 %t4799, ptr %t4804
  %t4805 = getelementptr i64, ptr %t4800, i64 3
  store i64 %a0, ptr %t4805
  %t4806 = getelementptr i64, ptr %t4800, i64 4
  store i64 %a1, ptr %t4806
  %t4807 = getelementptr i64, ptr %t4800, i64 5
  store i64 %t4802, ptr %t4807
  %t4808 = musttail call fastcc i64 @"scheme.base:code_961"(i64 %t4802, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4808
else1187:
  %t4809 = call i64 @rt_cons(i64 %a1, i64 2)
  %t4810 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4810)
  %t4811 = and i64 %t4810, -8
  %t4812 = inttoptr i64 %t4811 to ptr
  %t4813 = load i64, ptr %t4812
  %t4814 = inttoptr i64 %t4813 to ptr
  %t4815 = call fastcc i64%t4814(i64 %t4810, i64 1, i64 %t4809, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4816 = call i64 @rt_make_vector(i64 %t4815, i64 0)
  %t4817 = call ptr @rt_alloc_words(i64 6)
  %t4818 = ptrtoint ptr %t4817 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_963" to i64), ptr %t4817
  %t4819 = or i64 %t4818, 4
  %t4820 = getelementptr i64, ptr %t4817, i64 1
  store i64 %t4815, ptr %t4820
  %t4821 = getelementptr i64, ptr %t4817, i64 2
  store i64 %t4816, ptr %t4821
  %t4822 = getelementptr i64, ptr %t4817, i64 3
  store i64 %a0, ptr %t4822
  %t4823 = getelementptr i64, ptr %t4817, i64 4
  store i64 %t4809, ptr %t4823
  %t4824 = getelementptr i64, ptr %t4817, i64 5
  store i64 %t4819, ptr %t4824
  %t4825 = musttail call fastcc i64 @"scheme.base:code_963"(i64 %t4819, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4825
}

define fastcc i64 @"scheme.base:code_980"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4829 = icmp eq i64 %argc, 1
  br i1 %t4829, label %argok1189, label %arityerr1188
arityerr1188:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.358)
  unreachable
argok1189:
  %t4830 = and i64 %self, -8
  %t4831 = inttoptr i64 %t4830 to ptr
  %t4832 = getelementptr i64, ptr %t4831, i64 1
  %t4833 = load i64, ptr %t4832
  %t4834 = or i64 %a0, %t4833
  %t4835 = and i64 %t4834, 7
  %t4836 = icmp eq i64 %t4835, 0
  br i1 %t4836, label %fixfast1190, label %fixslow1191
fixfast1190:
  %t4837 = icmp eq i64 %a0, %t4833
  %t4838 = select i1 %t4837, i64 257, i64 1
  br label %fixmerge1192
fixslow1191:
  %t4839 = call i64 @rt_num_eq(i64 %a0, i64 %t4833)
  br label %fixmerge1192
fixmerge1192:
  %t4840 = phi i64 [ %t4838, %fixfast1190 ], [ %t4839, %fixslow1191 ]
  %t4841 = icmp ne i64 %t4840, 1
  br i1 %t4841, label %then1193, label %else1194
then1193:
  %t4842 = load i64, ptr @"emit.internal:void"
  %t4843 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4842, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4843
else1194:
  %t4844 = and i64 %self, -8
  %t4845 = inttoptr i64 %t4844 to ptr
  %t4846 = getelementptr i64, ptr %t4845, i64 3
  %t4847 = load i64, ptr %t4846
  %t4848 = call i64 @rt_vector_ref(i64 %t4847, i64 %a0)
  %t4849 = and i64 %self, -8
  %t4850 = inttoptr i64 %t4849 to ptr
  %t4851 = getelementptr i64, ptr %t4850, i64 2
  %t4852 = load i64, ptr %t4851
  call void @rt_check_callable(i64 %t4852)
  %t4853 = and i64 %t4852, -8
  %t4854 = inttoptr i64 %t4853 to ptr
  %t4855 = load i64, ptr %t4854
  %t4856 = inttoptr i64 %t4855 to ptr
  %t4857 = call fastcc i64%t4856(i64 %t4852, i64 1, i64 %t4848, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4858 = or i64 %a0, 8
  %t4859 = and i64 %t4858, 7
  %t4860 = icmp eq i64 %t4859, 0
  br i1 %t4860, label %fixfast1195, label %fixslow1196
fixfast1195:
  %t4861 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4862 = extractvalue {i64, i1} %t4861, 0
  %t4863 = extractvalue {i64, i1} %t4861, 1
  br i1 %t4863, label %fixslow1196, label %fixmerge1197
fixslow1196:
  %t4864 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1197
fixmerge1197:
  %t4865 = phi i64 [ %t4862, %fixfast1195 ], [ %t4864, %fixslow1196 ]
  %t4866 = musttail call fastcc i64 @"scheme.base:code_980"(i64 %self, i64 1, i64 %t4865, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4866
}

define fastcc i64 @"scheme.base:code_982"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4867 = icmp eq i64 %argc, 1
  br i1 %t4867, label %argok1199, label %arityerr1198
arityerr1198:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.360)
  unreachable
argok1199:
  %t4868 = and i64 %self, -8
  %t4869 = inttoptr i64 %t4868 to ptr
  %t4870 = getelementptr i64, ptr %t4869, i64 1
  %t4871 = load i64, ptr %t4870
  %t4872 = or i64 %a0, %t4871
  %t4873 = and i64 %t4872, 7
  %t4874 = icmp eq i64 %t4873, 0
  br i1 %t4874, label %fixfast1200, label %fixslow1201
fixfast1200:
  %t4875 = icmp eq i64 %a0, %t4871
  %t4876 = select i1 %t4875, i64 257, i64 1
  br label %fixmerge1202
fixslow1201:
  %t4877 = call i64 @rt_num_eq(i64 %a0, i64 %t4871)
  br label %fixmerge1202
fixmerge1202:
  %t4878 = phi i64 [ %t4876, %fixfast1200 ], [ %t4877, %fixslow1201 ]
  %t4879 = icmp ne i64 %t4878, 1
  br i1 %t4879, label %then1203, label %else1204
then1203:
  %t4880 = load i64, ptr @"emit.internal:void"
  %t4881 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4880, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4881
else1204:
  %t4882 = and i64 %self, -8
  %t4883 = inttoptr i64 %t4882 to ptr
  %t4884 = getelementptr i64, ptr %t4883, i64 3
  %t4885 = load i64, ptr %t4884
  %t4886 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4886)
  %t4887 = and i64 %t4886, -8
  %t4888 = inttoptr i64 %t4887 to ptr
  %t4889 = load i64, ptr %t4888
  %t4890 = inttoptr i64 %t4889 to ptr
  %t4891 = call fastcc i64%t4890(i64 %t4886, i64 2, i64 %t4885, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4892 = and i64 %self, -8
  %t4893 = inttoptr i64 %t4892 to ptr
  %t4894 = getelementptr i64, ptr %t4893, i64 2
  %t4895 = load i64, ptr %t4894
  call void @rt_check_callable(i64 %t4895)
  %t4896 = and i64 %t4895, -8
  %t4897 = inttoptr i64 %t4896 to ptr
  %t4898 = load i64, ptr %t4897
  %t4899 = inttoptr i64 %t4898 to ptr
  %t4900 = call i64 @rt_list_length(i64 %t4891)
  %t4901 = add i64 0, %t4900
  %t4902 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t4891, i64 8)
  %t4914 = getelementptr i64, ptr %t4902, i64 0
  %t4906 = load i64, ptr %t4914
  %t4915 = getelementptr i64, ptr %t4902, i64 1
  %t4907 = load i64, ptr %t4915
  %t4916 = getelementptr i64, ptr %t4902, i64 2
  %t4908 = load i64, ptr %t4916
  %t4917 = getelementptr i64, ptr %t4902, i64 3
  %t4909 = load i64, ptr %t4917
  %t4918 = getelementptr i64, ptr %t4902, i64 4
  %t4910 = load i64, ptr %t4918
  %t4919 = getelementptr i64, ptr %t4902, i64 5
  %t4911 = load i64, ptr %t4919
  %t4920 = getelementptr i64, ptr %t4902, i64 6
  %t4912 = load i64, ptr %t4920
  %t4921 = getelementptr i64, ptr %t4902, i64 7
  %t4913 = load i64, ptr %t4921
  %t4903 = icmp sgt i64 %t4901, 8
  %t4904 = getelementptr i64, ptr %t4902, i64 8
  %t4905 = select i1 %t4903, ptr %t4904, ptr null
  %t4922 = call fastcc i64%t4899(i64 %t4895, i64 %t4901, i64 %t4906, i64 %t4907, i64 %t4908, i64 %t4909, i64 %t4910, i64 %t4911, i64 %t4912, i64 %t4913, ptr %t4905)
  %t4923 = or i64 %a0, 8
  %t4924 = and i64 %t4923, 7
  %t4925 = icmp eq i64 %t4924, 0
  br i1 %t4925, label %fixfast1205, label %fixslow1206
fixfast1205:
  %t4926 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4927 = extractvalue {i64, i1} %t4926, 0
  %t4928 = extractvalue {i64, i1} %t4926, 1
  br i1 %t4928, label %fixslow1206, label %fixmerge1207
fixslow1206:
  %t4929 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1207
fixmerge1207:
  %t4930 = phi i64 [ %t4927, %fixfast1205 ], [ %t4929, %fixslow1206 ]
  %t4931 = musttail call fastcc i64 @"scheme.base:code_982"(i64 %self, i64 1, i64 %t4930, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4931
}

define fastcc i64 @"scheme.base:code:vector-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4932 = icmp sge i64 %argc, 2
  br i1 %t4932, label %argok1209, label %arityerr1208
arityerr1208:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.362)
  unreachable
argok1209:
  %t4933 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4933
  %t4934 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4934
  %t4935 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4935
  %t4936 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4936
  %t4937 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4937
  %t4938 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4938
  %t4939 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4939
  %t4940 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4940
  %t4941 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t4942 = call i64 @rt_null_p(i64 %t4941)
  %t4943 = icmp ne i64 %t4942, 1
  br i1 %t4943, label %then1210, label %else1211
then1210:
  %t4944 = call i64 @rt_vector_length(i64 %a1)
  %t4945 = call ptr @rt_alloc_words(i64 5)
  %t4946 = ptrtoint ptr %t4945 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_980" to i64), ptr %t4945
  %t4947 = or i64 %t4946, 4
  %t4948 = getelementptr i64, ptr %t4945, i64 1
  store i64 %t4944, ptr %t4948
  %t4949 = getelementptr i64, ptr %t4945, i64 2
  store i64 %a0, ptr %t4949
  %t4950 = getelementptr i64, ptr %t4945, i64 3
  store i64 %a1, ptr %t4950
  %t4951 = getelementptr i64, ptr %t4945, i64 4
  store i64 %t4947, ptr %t4951
  %t4952 = musttail call fastcc i64 @"scheme.base:code_980"(i64 %t4947, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4952
else1211:
  %t4953 = call i64 @rt_cons(i64 %a1, i64 %t4941)
  %t4954 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4954)
  %t4955 = and i64 %t4954, -8
  %t4956 = inttoptr i64 %t4955 to ptr
  %t4957 = load i64, ptr %t4956
  %t4958 = inttoptr i64 %t4957 to ptr
  %t4959 = call fastcc i64%t4958(i64 %t4954, i64 1, i64 %t4953, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4960 = call ptr @rt_alloc_words(i64 5)
  %t4961 = ptrtoint ptr %t4960 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_982" to i64), ptr %t4960
  %t4962 = or i64 %t4961, 4
  %t4963 = getelementptr i64, ptr %t4960, i64 1
  store i64 %t4959, ptr %t4963
  %t4964 = getelementptr i64, ptr %t4960, i64 2
  store i64 %a0, ptr %t4964
  %t4965 = getelementptr i64, ptr %t4960, i64 3
  store i64 %t4953, ptr %t4965
  %t4966 = getelementptr i64, ptr %t4960, i64 4
  store i64 %t4962, ptr %t4966
  %t4967 = musttail call fastcc i64 @"scheme.base:code_982"(i64 %t4962, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4967
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4968 = call i64 @rt_null_p(i64 2)
  %t4969 = icmp ne i64 %t4968, 1
  br i1 %t4969, label %then1212, label %else1213
then1212:
  %t4970 = call i64 @rt_vector_length(i64 %a1)
  %t4971 = call ptr @rt_alloc_words(i64 5)
  %t4972 = ptrtoint ptr %t4971 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_980" to i64), ptr %t4971
  %t4973 = or i64 %t4972, 4
  %t4974 = getelementptr i64, ptr %t4971, i64 1
  store i64 %t4970, ptr %t4974
  %t4975 = getelementptr i64, ptr %t4971, i64 2
  store i64 %a0, ptr %t4975
  %t4976 = getelementptr i64, ptr %t4971, i64 3
  store i64 %a1, ptr %t4976
  %t4977 = getelementptr i64, ptr %t4971, i64 4
  store i64 %t4973, ptr %t4977
  %t4978 = musttail call fastcc i64 @"scheme.base:code_980"(i64 %t4973, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4978
else1213:
  %t4979 = call i64 @rt_cons(i64 %a1, i64 2)
  %t4980 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4980)
  %t4981 = and i64 %t4980, -8
  %t4982 = inttoptr i64 %t4981 to ptr
  %t4983 = load i64, ptr %t4982
  %t4984 = inttoptr i64 %t4983 to ptr
  %t4985 = call fastcc i64%t4984(i64 %t4980, i64 1, i64 %t4979, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4986 = call ptr @rt_alloc_words(i64 5)
  %t4987 = ptrtoint ptr %t4986 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_982" to i64), ptr %t4986
  %t4988 = or i64 %t4987, 4
  %t4989 = getelementptr i64, ptr %t4986, i64 1
  store i64 %t4985, ptr %t4989
  %t4990 = getelementptr i64, ptr %t4986, i64 2
  store i64 %a0, ptr %t4990
  %t4991 = getelementptr i64, ptr %t4986, i64 3
  store i64 %t4979, ptr %t4991
  %t4992 = getelementptr i64, ptr %t4986, i64 4
  store i64 %t4988, ptr %t4992
  %t4993 = musttail call fastcc i64 @"scheme.base:code_982"(i64 %t4988, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4993
}

define fastcc i64 @"scheme.base:code:vec-min-len"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4997 = icmp eq i64 %argc, 1
  br i1 %t4997, label %argok1215, label %arityerr1214
arityerr1214:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.364)
  unreachable
argok1215:
  %t4998 = call i64 @rt_cdr(i64 %a0)
  %t4999 = call i64 @rt_null_p(i64 %t4998)
  %t5000 = icmp ne i64 %t4999, 1
  br i1 %t5000, label %then1216, label %else1217
then1216:
  %t5001 = call i64 @rt_car(i64 %a0)
  %t5002 = call i64 @rt_vector_length(i64 %t5001)
  ret i64 %t5002
else1217:
  %t5003 = call i64 @rt_car(i64 %a0)
  %t5004 = call i64 @rt_vector_length(i64 %t5003)
  %t5005 = call i64 @rt_cdr(i64 %a0)
  %t5006 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t5006)
  %t5007 = and i64 %t5006, -8
  %t5008 = inttoptr i64 %t5007 to ptr
  %t5009 = load i64, ptr %t5008
  %t5010 = inttoptr i64 %t5009 to ptr
  %t5011 = call fastcc i64%t5010(i64 %t5006, i64 1, i64 %t5005, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5012 = or i64 %t5004, %t5011
  %t5013 = and i64 %t5012, 7
  %t5014 = icmp eq i64 %t5013, 0
  br i1 %t5014, label %fixfast1218, label %fixslow1219
fixfast1218:
  %t5015 = icmp slt i64 %t5004, %t5011
  %t5016 = select i1 %t5015, i64 257, i64 1
  br label %fixmerge1220
fixslow1219:
  %t5017 = call i64 @rt_lt(i64 %t5004, i64 %t5011)
  br label %fixmerge1220
fixmerge1220:
  %t5018 = phi i64 [ %t5016, %fixfast1218 ], [ %t5017, %fixslow1219 ]
  %t5019 = icmp ne i64 %t5018, 1
  br i1 %t5019, label %then1221, label %else1222
then1221:
  ret i64 %t5004
else1222:
  ret i64 %t5011
}

define fastcc i64 @"scheme.base:code:vec-nth"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5023 = icmp eq i64 %argc, 2
  br i1 %t5023, label %argok1224, label %arityerr1223
arityerr1223:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.366)
  unreachable
argok1224:
  %t5024 = call i64 @rt_null_p(i64 %a0)
  %t5025 = icmp ne i64 %t5024, 1
  br i1 %t5025, label %then1225, label %else1226
then1225:
  ret i64 2
else1226:
  %t5026 = call i64 @rt_car(i64 %a0)
  %t5027 = call i64 @rt_vector_ref(i64 %t5026, i64 %a1)
  %t5028 = call i64 @rt_cdr(i64 %a0)
  %t5029 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t5029)
  %t5030 = and i64 %t5029, -8
  %t5031 = inttoptr i64 %t5030 to ptr
  %t5032 = load i64, ptr %t5031
  %t5033 = inttoptr i64 %t5032 to ptr
  %t5034 = call fastcc i64%t5033(i64 %t5029, i64 2, i64 %t5028, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5035 = call i64 @rt_cons(i64 %t5027, i64 %t5034)
  ret i64 %t5035
}

define fastcc i64 @"scheme.base:code_1004"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5039 = icmp eq i64 %argc, 1
  br i1 %t5039, label %argok1228, label %arityerr1227
arityerr1227:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.368)
  unreachable
argok1228:
  %t5040 = and i64 %self, -8
  %t5041 = inttoptr i64 %t5040 to ptr
  %t5042 = getelementptr i64, ptr %t5041, i64 1
  %t5043 = load i64, ptr %t5042
  %t5044 = or i64 %a0, %t5043
  %t5045 = and i64 %t5044, 7
  %t5046 = icmp eq i64 %t5045, 0
  br i1 %t5046, label %fixfast1229, label %fixslow1230
fixfast1229:
  %t5047 = icmp eq i64 %a0, %t5043
  %t5048 = select i1 %t5047, i64 257, i64 1
  br label %fixmerge1231
fixslow1230:
  %t5049 = call i64 @rt_num_eq(i64 %a0, i64 %t5043)
  br label %fixmerge1231
fixmerge1231:
  %t5050 = phi i64 [ %t5048, %fixfast1229 ], [ %t5049, %fixslow1230 ]
  %t5051 = icmp ne i64 %t5050, 1
  br i1 %t5051, label %then1232, label %else1233
then1232:
  %t5052 = and i64 %self, -8
  %t5053 = inttoptr i64 %t5052 to ptr
  %t5054 = getelementptr i64, ptr %t5053, i64 2
  %t5055 = load i64, ptr %t5054
  ret i64 %t5055
else1233:
  %t5056 = and i64 %self, -8
  %t5057 = inttoptr i64 %t5056 to ptr
  %t5058 = getelementptr i64, ptr %t5057, i64 2
  %t5059 = load i64, ptr %t5058
  %t5060 = and i64 %self, -8
  %t5061 = inttoptr i64 %t5060 to ptr
  %t5062 = getelementptr i64, ptr %t5061, i64 3
  %t5063 = load i64, ptr %t5062
  %t5064 = or i64 %a0, %t5063
  %t5065 = and i64 %t5064, 7
  %t5066 = icmp eq i64 %t5065, 0
  br i1 %t5066, label %fixfast1234, label %fixslow1235
fixfast1234:
  %t5067 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t5063)
  %t5068 = extractvalue {i64, i1} %t5067, 0
  %t5069 = extractvalue {i64, i1} %t5067, 1
  br i1 %t5069, label %fixslow1235, label %fixmerge1236
fixslow1235:
  %t5070 = call i64 @rt_sub(i64 %a0, i64 %t5063)
  br label %fixmerge1236
fixmerge1236:
  %t5071 = phi i64 [ %t5068, %fixfast1234 ], [ %t5070, %fixslow1235 ]
  %t5072 = and i64 %self, -8
  %t5073 = inttoptr i64 %t5072 to ptr
  %t5074 = getelementptr i64, ptr %t5073, i64 4
  %t5075 = load i64, ptr %t5074
  %t5076 = call i64 @rt_string_ref(i64 %t5075, i64 %a0)
  %t5077 = call i64 @rt_vector_set(i64 %t5059, i64 %t5071, i64 %t5076)
  %t5078 = or i64 %a0, 8
  %t5079 = and i64 %t5078, 7
  %t5080 = icmp eq i64 %t5079, 0
  br i1 %t5080, label %fixfast1237, label %fixslow1238
fixfast1237:
  %t5081 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5082 = extractvalue {i64, i1} %t5081, 0
  %t5083 = extractvalue {i64, i1} %t5081, 1
  br i1 %t5083, label %fixslow1238, label %fixmerge1239
fixslow1238:
  %t5084 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1239
fixmerge1239:
  %t5085 = phi i64 [ %t5082, %fixfast1237 ], [ %t5084, %fixslow1238 ]
  %t5086 = musttail call fastcc i64 @"scheme.base:code_1004"(i64 %self, i64 1, i64 %t5085, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5086
}

define fastcc i64 @"scheme.base:code:string->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t5087 = icmp sge i64 %argc, 1
  br i1 %t5087, label %argok1241, label %arityerr1240
arityerr1240:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.370)
  unreachable
argok1241:
  %t5088 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t5088
  %t5089 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t5089
  %t5090 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t5090
  %t5091 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t5091
  %t5092 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t5092
  %t5093 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t5093
  %t5094 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t5094
  %t5095 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t5095
  %t5096 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t5097 = call i64 @rt_string_length(i64 %a0)
  %t5098 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5098)
  %t5099 = and i64 %t5098, -8
  %t5100 = inttoptr i64 %t5099 to ptr
  %t5101 = load i64, ptr %t5100
  %t5102 = inttoptr i64 %t5101 to ptr
  %t5103 = call fastcc i64%t5102(i64 %t5098, i64 1, i64 %t5096, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5104 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5104)
  %t5105 = and i64 %t5104, -8
  %t5106 = inttoptr i64 %t5105 to ptr
  %t5107 = load i64, ptr %t5106
  %t5108 = inttoptr i64 %t5107 to ptr
  %t5109 = call fastcc i64%t5108(i64 %t5104, i64 2, i64 %t5096, i64 %t5097, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5110 = load i64, ptr @.sym.slot.372
  %t5111 = icmp eq i64 %t5110, 0
  br i1 %t5111, label %intern1242, label %interned1243
intern1242:
  %t5112 = call i64 @rt_intern(ptr @.str.sym.371)
  store i64 %t5112, ptr @.sym.slot.372
  br label %interned1243
interned1243:
  %t5113 = phi i64 [ %t5110, %argok1241 ], [ %t5112, %intern1242 ]
  %t5114 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5114)
  %t5115 = and i64 %t5114, -8
  %t5116 = inttoptr i64 %t5115 to ptr
  %t5117 = load i64, ptr %t5116
  %t5118 = inttoptr i64 %t5117 to ptr
  %t5119 = call fastcc i64%t5118(i64 %t5114, i64 4, i64 %t5113, i64 %t5103, i64 %t5109, i64 %t5097, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5120 = or i64 %t5109, %t5103
  %t5121 = and i64 %t5120, 7
  %t5122 = icmp eq i64 %t5121, 0
  br i1 %t5122, label %fixfast1244, label %fixslow1245
fixfast1244:
  %t5123 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5109, i64 %t5103)
  %t5124 = extractvalue {i64, i1} %t5123, 0
  %t5125 = extractvalue {i64, i1} %t5123, 1
  br i1 %t5125, label %fixslow1245, label %fixmerge1246
fixslow1245:
  %t5126 = call i64 @rt_sub(i64 %t5109, i64 %t5103)
  br label %fixmerge1246
fixmerge1246:
  %t5127 = phi i64 [ %t5124, %fixfast1244 ], [ %t5126, %fixslow1245 ]
  %t5128 = call i64 @rt_make_vector(i64 %t5127, i64 0)
  %t5129 = call ptr @rt_alloc_words(i64 6)
  %t5130 = ptrtoint ptr %t5129 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1004" to i64), ptr %t5129
  %t5131 = or i64 %t5130, 4
  %t5132 = getelementptr i64, ptr %t5129, i64 1
  store i64 %t5109, ptr %t5132
  %t5133 = getelementptr i64, ptr %t5129, i64 2
  store i64 %t5128, ptr %t5133
  %t5134 = getelementptr i64, ptr %t5129, i64 3
  store i64 %t5103, ptr %t5134
  %t5135 = getelementptr i64, ptr %t5129, i64 4
  store i64 %a0, ptr %t5135
  %t5136 = getelementptr i64, ptr %t5129, i64 5
  store i64 %t5131, ptr %t5136
  %t5137 = musttail call fastcc i64 @"scheme.base:code_1004"(i64 %t5131, i64 1, i64 %t5103, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5137
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5138 = call i64 @rt_string_length(i64 %a0)
  %t5139 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5139)
  %t5140 = and i64 %t5139, -8
  %t5141 = inttoptr i64 %t5140 to ptr
  %t5142 = load i64, ptr %t5141
  %t5143 = inttoptr i64 %t5142 to ptr
  %t5144 = call fastcc i64%t5143(i64 %t5139, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5145 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5145)
  %t5146 = and i64 %t5145, -8
  %t5147 = inttoptr i64 %t5146 to ptr
  %t5148 = load i64, ptr %t5147
  %t5149 = inttoptr i64 %t5148 to ptr
  %t5150 = call fastcc i64%t5149(i64 %t5145, i64 2, i64 2, i64 %t5138, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5151 = load i64, ptr @.sym.slot.372
  %t5152 = icmp eq i64 %t5151, 0
  br i1 %t5152, label %intern1247, label %interned1248
intern1247:
  %t5153 = call i64 @rt_intern(ptr @.str.sym.371)
  store i64 %t5153, ptr @.sym.slot.372
  br label %interned1248
interned1248:
  %t5154 = phi i64 [ %t5151, %entry ], [ %t5153, %intern1247 ]
  %t5155 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5155)
  %t5156 = and i64 %t5155, -8
  %t5157 = inttoptr i64 %t5156 to ptr
  %t5158 = load i64, ptr %t5157
  %t5159 = inttoptr i64 %t5158 to ptr
  %t5160 = call fastcc i64%t5159(i64 %t5155, i64 4, i64 %t5154, i64 %t5144, i64 %t5150, i64 %t5138, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5161 = or i64 %t5150, %t5144
  %t5162 = and i64 %t5161, 7
  %t5163 = icmp eq i64 %t5162, 0
  br i1 %t5163, label %fixfast1249, label %fixslow1250
fixfast1249:
  %t5164 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5150, i64 %t5144)
  %t5165 = extractvalue {i64, i1} %t5164, 0
  %t5166 = extractvalue {i64, i1} %t5164, 1
  br i1 %t5166, label %fixslow1250, label %fixmerge1251
fixslow1250:
  %t5167 = call i64 @rt_sub(i64 %t5150, i64 %t5144)
  br label %fixmerge1251
fixmerge1251:
  %t5168 = phi i64 [ %t5165, %fixfast1249 ], [ %t5167, %fixslow1250 ]
  %t5169 = call i64 @rt_make_vector(i64 %t5168, i64 0)
  %t5170 = call ptr @rt_alloc_words(i64 6)
  %t5171 = ptrtoint ptr %t5170 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1004" to i64), ptr %t5170
  %t5172 = or i64 %t5171, 4
  %t5173 = getelementptr i64, ptr %t5170, i64 1
  store i64 %t5150, ptr %t5173
  %t5174 = getelementptr i64, ptr %t5170, i64 2
  store i64 %t5169, ptr %t5174
  %t5175 = getelementptr i64, ptr %t5170, i64 3
  store i64 %t5144, ptr %t5175
  %t5176 = getelementptr i64, ptr %t5170, i64 4
  store i64 %a0, ptr %t5176
  %t5177 = getelementptr i64, ptr %t5170, i64 5
  store i64 %t5172, ptr %t5177
  %t5178 = musttail call fastcc i64 @"scheme.base:code_1004"(i64 %t5172, i64 1, i64 %t5144, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5178
}

define fastcc i64 @"scheme.base:code:vector->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t5182 = icmp sge i64 %argc, 1
  br i1 %t5182, label %argok1253, label %arityerr1252
arityerr1252:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.374)
  unreachable
argok1253:
  %t5183 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t5183
  %t5184 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t5184
  %t5185 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t5185
  %t5186 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t5186
  %t5187 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t5187
  %t5188 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t5188
  %t5189 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t5189
  %t5190 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t5190
  %t5191 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t5192 = call i64 @rt_vector_length(i64 %a0)
  %t5193 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5193)
  %t5194 = and i64 %t5193, -8
  %t5195 = inttoptr i64 %t5194 to ptr
  %t5196 = load i64, ptr %t5195
  %t5197 = inttoptr i64 %t5196 to ptr
  %t5198 = call fastcc i64%t5197(i64 %t5193, i64 1, i64 %t5191, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5199 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5199)
  %t5200 = and i64 %t5199, -8
  %t5201 = inttoptr i64 %t5200 to ptr
  %t5202 = load i64, ptr %t5201
  %t5203 = inttoptr i64 %t5202 to ptr
  %t5204 = call fastcc i64%t5203(i64 %t5199, i64 2, i64 %t5191, i64 %t5192, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5205 = load i64, ptr @.sym.slot.376
  %t5206 = icmp eq i64 %t5205, 0
  br i1 %t5206, label %intern1254, label %interned1255
intern1254:
  %t5207 = call i64 @rt_intern(ptr @.str.sym.375)
  store i64 %t5207, ptr @.sym.slot.376
  br label %interned1255
interned1255:
  %t5208 = phi i64 [ %t5205, %argok1253 ], [ %t5207, %intern1254 ]
  %t5209 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5209)
  %t5210 = and i64 %t5209, -8
  %t5211 = inttoptr i64 %t5210 to ptr
  %t5212 = load i64, ptr %t5211
  %t5213 = inttoptr i64 %t5212 to ptr
  %t5214 = call fastcc i64%t5213(i64 %t5209, i64 4, i64 %t5208, i64 %t5198, i64 %t5204, i64 %t5192, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5215 = load i64, ptr @"scheme.base:vector->list"
  call void @rt_check_callable(i64 %t5215)
  %t5216 = and i64 %t5215, -8
  %t5217 = inttoptr i64 %t5216 to ptr
  %t5218 = load i64, ptr %t5217
  %t5219 = inttoptr i64 %t5218 to ptr
  %t5220 = call fastcc i64%t5219(i64 %t5215, i64 3, i64 %a0, i64 %t5198, i64 %t5204, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5221 = call i64 @rt_list_to_string(i64 %t5220)
  ret i64 %t5221
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5222 = call i64 @rt_vector_length(i64 %a0)
  %t5223 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5223)
  %t5224 = and i64 %t5223, -8
  %t5225 = inttoptr i64 %t5224 to ptr
  %t5226 = load i64, ptr %t5225
  %t5227 = inttoptr i64 %t5226 to ptr
  %t5228 = call fastcc i64%t5227(i64 %t5223, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5229 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5229)
  %t5230 = and i64 %t5229, -8
  %t5231 = inttoptr i64 %t5230 to ptr
  %t5232 = load i64, ptr %t5231
  %t5233 = inttoptr i64 %t5232 to ptr
  %t5234 = call fastcc i64%t5233(i64 %t5229, i64 2, i64 2, i64 %t5222, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5235 = load i64, ptr @.sym.slot.376
  %t5236 = icmp eq i64 %t5235, 0
  br i1 %t5236, label %intern1256, label %interned1257
intern1256:
  %t5237 = call i64 @rt_intern(ptr @.str.sym.375)
  store i64 %t5237, ptr @.sym.slot.376
  br label %interned1257
interned1257:
  %t5238 = phi i64 [ %t5235, %entry ], [ %t5237, %intern1256 ]
  %t5239 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5239)
  %t5240 = and i64 %t5239, -8
  %t5241 = inttoptr i64 %t5240 to ptr
  %t5242 = load i64, ptr %t5241
  %t5243 = inttoptr i64 %t5242 to ptr
  %t5244 = call fastcc i64%t5243(i64 %t5239, i64 4, i64 %t5238, i64 %t5228, i64 %t5234, i64 %t5222, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5245 = load i64, ptr @"scheme.base:vector->list"
  call void @rt_check_callable(i64 %t5245)
  %t5246 = and i64 %t5245, -8
  %t5247 = inttoptr i64 %t5246 to ptr
  %t5248 = load i64, ptr %t5247
  %t5249 = inttoptr i64 %t5248 to ptr
  %t5250 = call fastcc i64%t5249(i64 %t5245, i64 3, i64 %a0, i64 %t5228, i64 %t5234, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5251 = call i64 @rt_list_to_string(i64 %t5250)
  ret i64 %t5251
}

define fastcc i64 @"scheme.base:code_1024"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5255 = icmp eq i64 %argc, 1
  br i1 %t5255, label %argok1259, label %arityerr1258
arityerr1258:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.378)
  unreachable
argok1259:
  %t5256 = and i64 %self, -8
  %t5257 = inttoptr i64 %t5256 to ptr
  %t5258 = getelementptr i64, ptr %t5257, i64 1
  %t5259 = load i64, ptr %t5258
  %t5260 = or i64 %a0, %t5259
  %t5261 = and i64 %t5260, 7
  %t5262 = icmp eq i64 %t5261, 0
  br i1 %t5262, label %fixfast1260, label %fixslow1261
fixfast1260:
  %t5263 = icmp eq i64 %a0, %t5259
  %t5264 = select i1 %t5263, i64 257, i64 1
  br label %fixmerge1262
fixslow1261:
  %t5265 = call i64 @rt_num_eq(i64 %a0, i64 %t5259)
  br label %fixmerge1262
fixmerge1262:
  %t5266 = phi i64 [ %t5264, %fixfast1260 ], [ %t5265, %fixslow1261 ]
  %t5267 = icmp ne i64 %t5266, 1
  br i1 %t5267, label %then1263, label %else1264
then1263:
  %t5268 = and i64 %self, -8
  %t5269 = inttoptr i64 %t5268 to ptr
  %t5270 = getelementptr i64, ptr %t5269, i64 2
  %t5271 = load i64, ptr %t5270
  ret i64 %t5271
else1264:
  %t5272 = and i64 %self, -8
  %t5273 = inttoptr i64 %t5272 to ptr
  %t5274 = getelementptr i64, ptr %t5273, i64 3
  %t5275 = load i64, ptr %t5274
  %t5276 = and i64 %self, -8
  %t5277 = inttoptr i64 %t5276 to ptr
  %t5278 = getelementptr i64, ptr %t5277, i64 4
  %t5279 = load i64, ptr %t5278
  %t5280 = and i64 %self, -8
  %t5281 = inttoptr i64 %t5280 to ptr
  %t5282 = getelementptr i64, ptr %t5281, i64 5
  %t5283 = load i64, ptr %t5282
  %t5284 = and i64 %self, -8
  %t5285 = inttoptr i64 %t5284 to ptr
  %t5286 = getelementptr i64, ptr %t5285, i64 6
  %t5287 = load i64, ptr %t5286
  %t5288 = load i64, ptr @"scheme.base:str-map-call"
  call void @rt_check_callable(i64 %t5288)
  %t5289 = and i64 %t5288, -8
  %t5290 = inttoptr i64 %t5289 to ptr
  %t5291 = load i64, ptr %t5290
  %t5292 = inttoptr i64 %t5291 to ptr
  %t5293 = call fastcc i64%t5292(i64 %t5288, i64 5, i64 %t5275, i64 %t5279, i64 %t5283, i64 %t5287, i64 %a0, i64 0, i64 0, i64 0, ptr null)
  %t5294 = call i64 @rt_char_p(i64 %t5293)
  %t5295 = icmp ne i64 %t5294, 1
  br i1 %t5295, label %then1265, label %else1266
then1265:
  %t5296 = and i64 %self, -8
  %t5297 = inttoptr i64 %t5296 to ptr
  %t5298 = getelementptr i64, ptr %t5297, i64 2
  %t5299 = load i64, ptr %t5298
  %t5300 = call i64 @rt_string_set(i64 %t5299, i64 %a0, i64 %t5293)
  %t5301 = or i64 %a0, 8
  %t5302 = and i64 %t5301, 7
  %t5303 = icmp eq i64 %t5302, 0
  br i1 %t5303, label %fixfast1267, label %fixslow1268
fixfast1267:
  %t5304 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5305 = extractvalue {i64, i1} %t5304, 0
  %t5306 = extractvalue {i64, i1} %t5304, 1
  br i1 %t5306, label %fixslow1268, label %fixmerge1269
fixslow1268:
  %t5307 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1269
fixmerge1269:
  %t5308 = phi i64 [ %t5305, %fixfast1267 ], [ %t5307, %fixslow1268 ]
  %t5309 = musttail call fastcc i64 @"scheme.base:code_1024"(i64 %self, i64 1, i64 %t5308, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5309
else1266:
  %t5310 = and i64 %self, -8
  %t5311 = inttoptr i64 %t5310 to ptr
  %t5312 = getelementptr i64, ptr %t5311, i64 3
  %t5313 = load i64, ptr %t5312
  %t5314 = and i64 %self, -8
  %t5315 = inttoptr i64 %t5314 to ptr
  %t5316 = getelementptr i64, ptr %t5315, i64 4
  %t5317 = load i64, ptr %t5316
  %t5318 = and i64 %self, -8
  %t5319 = inttoptr i64 %t5318 to ptr
  %t5320 = getelementptr i64, ptr %t5319, i64 5
  %t5321 = load i64, ptr %t5320
  %t5322 = and i64 %self, -8
  %t5323 = inttoptr i64 %t5322 to ptr
  %t5324 = getelementptr i64, ptr %t5323, i64 6
  %t5325 = load i64, ptr %t5324
  %t5326 = and i64 %self, -8
  %t5327 = inttoptr i64 %t5326 to ptr
  %t5328 = getelementptr i64, ptr %t5327, i64 1
  %t5329 = load i64, ptr %t5328
  %t5330 = or i64 %a0, 8
  %t5331 = and i64 %t5330, 7
  %t5332 = icmp eq i64 %t5331, 0
  br i1 %t5332, label %fixfast1270, label %fixslow1271
fixfast1270:
  %t5333 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5334 = extractvalue {i64, i1} %t5333, 0
  %t5335 = extractvalue {i64, i1} %t5333, 1
  br i1 %t5335, label %fixslow1271, label %fixmerge1272
fixslow1271:
  %t5336 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1272
fixmerge1272:
  %t5337 = phi i64 [ %t5334, %fixfast1270 ], [ %t5336, %fixslow1271 ]
  %t5338 = load i64, ptr @"scheme.base:str-map-piece"
  call void @rt_check_callable(i64 %t5338)
  %t5339 = and i64 %t5338, -8
  %t5340 = inttoptr i64 %t5339 to ptr
  %t5341 = load i64, ptr %t5340
  %t5342 = inttoptr i64 %t5341 to ptr
  %t5343 = call fastcc i64%t5342(i64 %t5338, i64 1, i64 %t5293, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5344 = and i64 %self, -8
  %t5345 = inttoptr i64 %t5344 to ptr
  %t5346 = getelementptr i64, ptr %t5345, i64 2
  %t5347 = load i64, ptr %t5346
  %t5348 = call i64 @rt_substring(i64 %t5347, i64 0, i64 %a0)
  %t5349 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t5349)
  %t5350 = and i64 %t5349, -8
  %t5351 = inttoptr i64 %t5350 to ptr
  %t5352 = load i64, ptr %t5351
  %t5353 = inttoptr i64 %t5352 to ptr
  %t5354 = call fastcc i64%t5353(i64 %t5349, i64 2, i64 %t5343, i64 %t5348, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5355 = load i64, ptr @"scheme.base:str-map-rest"
  call void @rt_check_callable(i64 %t5355)
  %t5356 = and i64 %t5355, -8
  %t5357 = inttoptr i64 %t5356 to ptr
  %t5358 = load i64, ptr %t5357
  %t5359 = inttoptr i64 %t5358 to ptr
  %t5360 = musttail call fastcc i64 %t5359(i64 %t5355, i64 7, i64 %t5313, i64 %t5317, i64 %t5321, i64 %t5325, i64 %t5329, i64 %t5337, i64 %t5354, i64 0, ptr null)
  ret i64 %t5360
}

define fastcc i64 @"scheme.base:code:string-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t5361 = icmp sge i64 %argc, 2
  br i1 %t5361, label %argok1274, label %arityerr1273
arityerr1273:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.380)
  unreachable
argok1274:
  %t5362 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t5362
  %t5363 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t5363
  %t5364 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t5364
  %t5365 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t5365
  %t5366 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t5366
  %t5367 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t5367
  %t5368 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t5368
  %t5369 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t5369
  %t5370 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t5371 = call i64 @rt_cons(i64 %a1, i64 %t5370)
  %t5372 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5372)
  %t5373 = and i64 %t5372, -8
  %t5374 = inttoptr i64 %t5373 to ptr
  %t5375 = load i64, ptr %t5374
  %t5376 = inttoptr i64 %t5375 to ptr
  %t5377 = call fastcc i64%t5376(i64 %t5372, i64 1, i64 %t5371, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5378 = call i64 @rt_make_string_fill(i64 %t5377, i64 8201)
  %t5379 = call ptr @rt_alloc_words(i64 8)
  %t5380 = ptrtoint ptr %t5379 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1024" to i64), ptr %t5379
  %t5381 = or i64 %t5380, 4
  %t5382 = getelementptr i64, ptr %t5379, i64 1
  store i64 %t5377, ptr %t5382
  %t5383 = getelementptr i64, ptr %t5379, i64 2
  store i64 %t5378, ptr %t5383
  %t5384 = getelementptr i64, ptr %t5379, i64 3
  store i64 %a0, ptr %t5384
  %t5385 = getelementptr i64, ptr %t5379, i64 4
  store i64 %a1, ptr %t5385
  %t5386 = getelementptr i64, ptr %t5379, i64 5
  store i64 %t5370, ptr %t5386
  %t5387 = getelementptr i64, ptr %t5379, i64 6
  store i64 %t5371, ptr %t5387
  %t5388 = getelementptr i64, ptr %t5379, i64 7
  store i64 %t5381, ptr %t5388
  %t5389 = musttail call fastcc i64 @"scheme.base:code_1024"(i64 %t5381, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5389
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5390 = call i64 @rt_cons(i64 %a1, i64 2)
  %t5391 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5391)
  %t5392 = and i64 %t5391, -8
  %t5393 = inttoptr i64 %t5392 to ptr
  %t5394 = load i64, ptr %t5393
  %t5395 = inttoptr i64 %t5394 to ptr
  %t5396 = call fastcc i64%t5395(i64 %t5391, i64 1, i64 %t5390, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5397 = call i64 @rt_make_string_fill(i64 %t5396, i64 8201)
  %t5398 = call ptr @rt_alloc_words(i64 8)
  %t5399 = ptrtoint ptr %t5398 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1024" to i64), ptr %t5398
  %t5400 = or i64 %t5399, 4
  %t5401 = getelementptr i64, ptr %t5398, i64 1
  store i64 %t5396, ptr %t5401
  %t5402 = getelementptr i64, ptr %t5398, i64 2
  store i64 %t5397, ptr %t5402
  %t5403 = getelementptr i64, ptr %t5398, i64 3
  store i64 %a0, ptr %t5403
  %t5404 = getelementptr i64, ptr %t5398, i64 4
  store i64 %a1, ptr %t5404
  %t5405 = getelementptr i64, ptr %t5398, i64 5
  store i64 2, ptr %t5405
  %t5406 = getelementptr i64, ptr %t5398, i64 6
  store i64 %t5390, ptr %t5406
  %t5407 = getelementptr i64, ptr %t5398, i64 7
  store i64 %t5400, ptr %t5407
  %t5408 = musttail call fastcc i64 @"scheme.base:code_1024"(i64 %t5400, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5408
}

define fastcc i64 @"scheme.base:code:str-map-call"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5412 = icmp eq i64 %argc, 5
  br i1 %t5412, label %argok1276, label %arityerr1275
arityerr1275:
  call void @rt_arity_error(i64 5, i64 %argc, ptr @.proc.382)
  unreachable
argok1276:
  %t5413 = call i64 @rt_null_p(i64 %a2)
  %t5414 = icmp ne i64 %t5413, 1
  br i1 %t5414, label %then1277, label %else1278
then1277:
  %t5415 = call i64 @rt_string_ref(i64 %a1, i64 %a4)
  call void @rt_check_callable(i64 %a0)
  %t5416 = and i64 %a0, -8
  %t5417 = inttoptr i64 %t5416 to ptr
  %t5418 = load i64, ptr %t5417
  %t5419 = inttoptr i64 %t5418 to ptr
  %t5420 = musttail call fastcc i64 %t5419(i64 %a0, i64 1, i64 %t5415, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5420
else1278:
  %t5421 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5421)
  %t5422 = and i64 %t5421, -8
  %t5423 = inttoptr i64 %t5422 to ptr
  %t5424 = load i64, ptr %t5423
  %t5425 = inttoptr i64 %t5424 to ptr
  %t5426 = call fastcc i64%t5425(i64 %t5421, i64 2, i64 %a3, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  call void @rt_check_callable(i64 %a0)
  %t5427 = and i64 %a0, -8
  %t5428 = inttoptr i64 %t5427 to ptr
  %t5429 = load i64, ptr %t5428
  %t5430 = inttoptr i64 %t5429 to ptr
  %t5431 = call i64 @rt_list_length(i64 %t5426)
  %t5432 = add i64 0, %t5431
  %t5433 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t5426, i64 8)
  %t5445 = getelementptr i64, ptr %t5433, i64 0
  %t5437 = load i64, ptr %t5445
  %t5446 = getelementptr i64, ptr %t5433, i64 1
  %t5438 = load i64, ptr %t5446
  %t5447 = getelementptr i64, ptr %t5433, i64 2
  %t5439 = load i64, ptr %t5447
  %t5448 = getelementptr i64, ptr %t5433, i64 3
  %t5440 = load i64, ptr %t5448
  %t5449 = getelementptr i64, ptr %t5433, i64 4
  %t5441 = load i64, ptr %t5449
  %t5450 = getelementptr i64, ptr %t5433, i64 5
  %t5442 = load i64, ptr %t5450
  %t5451 = getelementptr i64, ptr %t5433, i64 6
  %t5443 = load i64, ptr %t5451
  %t5452 = getelementptr i64, ptr %t5433, i64 7
  %t5444 = load i64, ptr %t5452
  %t5434 = icmp sgt i64 %t5432, 8
  %t5435 = getelementptr i64, ptr %t5433, i64 8
  %t5436 = select i1 %t5434, ptr %t5435, ptr null
  %t5453 = musttail call fastcc i64 %t5430(i64 %a0, i64 %t5432, i64 %t5437, i64 %t5438, i64 %t5439, i64 %t5440, i64 %t5441, i64 %t5442, i64 %t5443, i64 %t5444, ptr %t5436)
  ret i64 %t5453
}

define fastcc i64 @"scheme.base:code:str-map-piece"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5457 = icmp eq i64 %argc, 1
  br i1 %t5457, label %argok1280, label %arityerr1279
arityerr1279:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.384)
  unreachable
argok1280:
  %t5458 = call i64 @rt_char_p(i64 %a0)
  %t5459 = icmp ne i64 %t5458, 1
  br i1 %t5459, label %then1281, label %else1282
then1281:
  %t5460 = load i64, ptr @"scheme.base:string"
  call void @rt_check_callable(i64 %t5460)
  %t5461 = and i64 %t5460, -8
  %t5462 = inttoptr i64 %t5461 to ptr
  %t5463 = load i64, ptr %t5462
  %t5464 = inttoptr i64 %t5463 to ptr
  %t5465 = musttail call fastcc i64 %t5464(i64 %t5460, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5465
else1282:
  %t5466 = call i64 @rt_string_p(i64 %a0)
  %t5467 = icmp ne i64 %t5466, 1
  br i1 %t5467, label %then1283, label %else1284
then1283:
  ret i64 %a0
else1284:
  %t5468 = ptrtoint ptr @.str.obj.386 to i64
  %t5469 = or i64 %t5468, 7
  %t5470 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t5470)
  %t5471 = and i64 %t5470, -8
  %t5472 = inttoptr i64 %t5471 to ptr
  %t5473 = load i64, ptr %t5472
  %t5474 = inttoptr i64 %t5473 to ptr
  %t5475 = musttail call fastcc i64 %t5474(i64 %t5470, i64 2, i64 %t5469, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5475
}

define fastcc i64 @"scheme.base:code:str-map-rest"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5479 = icmp eq i64 %argc, 7
  br i1 %t5479, label %argok1286, label %arityerr1285
arityerr1285:
  call void @rt_arity_error(i64 7, i64 %argc, ptr @.proc.388)
  unreachable
argok1286:
  %t5480 = or i64 %a5, %a4
  %t5481 = and i64 %t5480, 7
  %t5482 = icmp eq i64 %t5481, 0
  br i1 %t5482, label %fixfast1287, label %fixslow1288
fixfast1287:
  %t5483 = icmp eq i64 %a5, %a4
  %t5484 = select i1 %t5483, i64 257, i64 1
  br label %fixmerge1289
fixslow1288:
  %t5485 = call i64 @rt_num_eq(i64 %a5, i64 %a4)
  br label %fixmerge1289
fixmerge1289:
  %t5486 = phi i64 [ %t5484, %fixfast1287 ], [ %t5485, %fixslow1288 ]
  %t5487 = icmp ne i64 %t5486, 1
  br i1 %t5487, label %then1290, label %else1291
then1290:
  %t5488 = load i64, ptr @"scheme.base:str-concat-reverse"
  call void @rt_check_callable(i64 %t5488)
  %t5489 = and i64 %t5488, -8
  %t5490 = inttoptr i64 %t5489 to ptr
  %t5491 = load i64, ptr %t5490
  %t5492 = inttoptr i64 %t5491 to ptr
  %t5493 = musttail call fastcc i64 %t5492(i64 %t5488, i64 1, i64 %a6, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5493
else1291:
  %t5494 = or i64 %a5, 8
  %t5495 = and i64 %t5494, 7
  %t5496 = icmp eq i64 %t5495, 0
  br i1 %t5496, label %fixfast1292, label %fixslow1293
fixfast1292:
  %t5497 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a5, i64 8)
  %t5498 = extractvalue {i64, i1} %t5497, 0
  %t5499 = extractvalue {i64, i1} %t5497, 1
  br i1 %t5499, label %fixslow1293, label %fixmerge1294
fixslow1293:
  %t5500 = call i64 @rt_add(i64 %a5, i64 8)
  br label %fixmerge1294
fixmerge1294:
  %t5501 = phi i64 [ %t5498, %fixfast1292 ], [ %t5500, %fixslow1293 ]
  %t5502 = load i64, ptr @"scheme.base:str-map-call"
  call void @rt_check_callable(i64 %t5502)
  %t5503 = and i64 %t5502, -8
  %t5504 = inttoptr i64 %t5503 to ptr
  %t5505 = load i64, ptr %t5504
  %t5506 = inttoptr i64 %t5505 to ptr
  %t5507 = call fastcc i64%t5506(i64 %t5502, i64 5, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a5, i64 0, i64 0, i64 0, ptr null)
  %t5508 = load i64, ptr @"scheme.base:str-map-piece"
  call void @rt_check_callable(i64 %t5508)
  %t5509 = and i64 %t5508, -8
  %t5510 = inttoptr i64 %t5509 to ptr
  %t5511 = load i64, ptr %t5510
  %t5512 = inttoptr i64 %t5511 to ptr
  %t5513 = call fastcc i64%t5512(i64 %t5508, i64 1, i64 %t5507, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5514 = call i64 @rt_cons(i64 %t5513, i64 %a6)
  %t5515 = load i64, ptr @"scheme.base:str-map-rest"
  call void @rt_check_callable(i64 %t5515)
  %t5516 = and i64 %t5515, -8
  %t5517 = inttoptr i64 %t5516 to ptr
  %t5518 = load i64, ptr %t5517
  %t5519 = inttoptr i64 %t5518 to ptr
  %t5520 = musttail call fastcc i64 %t5519(i64 %t5515, i64 7, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %t5501, i64 %t5514, i64 0, ptr null)
  ret i64 %t5520
}

define fastcc i64 @"scheme.base:code_1059"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5524 = icmp eq i64 %argc, 1
  br i1 %t5524, label %argok1296, label %arityerr1295
arityerr1295:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.390)
  unreachable
argok1296:
  %t5525 = and i64 %self, -8
  %t5526 = inttoptr i64 %t5525 to ptr
  %t5527 = getelementptr i64, ptr %t5526, i64 1
  %t5528 = load i64, ptr %t5527
  %t5529 = or i64 %a0, %t5528
  %t5530 = and i64 %t5529, 7
  %t5531 = icmp eq i64 %t5530, 0
  br i1 %t5531, label %fixfast1297, label %fixslow1298
fixfast1297:
  %t5532 = icmp eq i64 %a0, %t5528
  %t5533 = select i1 %t5532, i64 257, i64 1
  br label %fixmerge1299
fixslow1298:
  %t5534 = call i64 @rt_num_eq(i64 %a0, i64 %t5528)
  br label %fixmerge1299
fixmerge1299:
  %t5535 = phi i64 [ %t5533, %fixfast1297 ], [ %t5534, %fixslow1298 ]
  %t5536 = icmp ne i64 %t5535, 1
  br i1 %t5536, label %then1300, label %else1301
then1300:
  %t5537 = and i64 %self, -8
  %t5538 = inttoptr i64 %t5537 to ptr
  %t5539 = getelementptr i64, ptr %t5538, i64 3
  %t5540 = load i64, ptr %t5539
  %t5541 = call i64 @rt_cdr(i64 %t5540)
  %t5542 = and i64 %self, -8
  %t5543 = inttoptr i64 %t5542 to ptr
  %t5544 = getelementptr i64, ptr %t5543, i64 4
  %t5545 = load i64, ptr %t5544
  %t5546 = and i64 %self, -8
  %t5547 = inttoptr i64 %t5546 to ptr
  %t5548 = getelementptr i64, ptr %t5547, i64 2
  %t5549 = load i64, ptr %t5548
  %t5550 = musttail call fastcc i64 @"scheme.base:code_1057"(i64 %t5549, i64 2, i64 %t5541, i64 %t5545, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5550
else1301:
  %t5551 = and i64 %self, -8
  %t5552 = inttoptr i64 %t5551 to ptr
  %t5553 = getelementptr i64, ptr %t5552, i64 5
  %t5554 = load i64, ptr %t5553
  %t5555 = and i64 %self, -8
  %t5556 = inttoptr i64 %t5555 to ptr
  %t5557 = getelementptr i64, ptr %t5556, i64 4
  %t5558 = load i64, ptr %t5557
  %t5559 = or i64 %t5558, %a0
  %t5560 = and i64 %t5559, 7
  %t5561 = icmp eq i64 %t5560, 0
  br i1 %t5561, label %fixfast1302, label %fixslow1303
fixfast1302:
  %t5562 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5558, i64 %a0)
  %t5563 = extractvalue {i64, i1} %t5562, 0
  %t5564 = extractvalue {i64, i1} %t5562, 1
  br i1 %t5564, label %fixslow1303, label %fixmerge1304
fixslow1303:
  %t5565 = call i64 @rt_add(i64 %t5558, i64 %a0)
  br label %fixmerge1304
fixmerge1304:
  %t5566 = phi i64 [ %t5563, %fixfast1302 ], [ %t5565, %fixslow1303 ]
  %t5567 = and i64 %self, -8
  %t5568 = inttoptr i64 %t5567 to ptr
  %t5569 = getelementptr i64, ptr %t5568, i64 6
  %t5570 = load i64, ptr %t5569
  %t5571 = call i64 @rt_string_ref(i64 %t5570, i64 %a0)
  %t5572 = call i64 @rt_string_set(i64 %t5554, i64 %t5566, i64 %t5571)
  %t5573 = or i64 %a0, 8
  %t5574 = and i64 %t5573, 7
  %t5575 = icmp eq i64 %t5574, 0
  br i1 %t5575, label %fixfast1305, label %fixslow1306
fixfast1305:
  %t5576 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5577 = extractvalue {i64, i1} %t5576, 0
  %t5578 = extractvalue {i64, i1} %t5576, 1
  br i1 %t5578, label %fixslow1306, label %fixmerge1307
fixslow1306:
  %t5579 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1307
fixmerge1307:
  %t5580 = phi i64 [ %t5577, %fixfast1305 ], [ %t5579, %fixslow1306 ]
  %t5581 = musttail call fastcc i64 @"scheme.base:code_1059"(i64 %self, i64 1, i64 %t5580, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5581
}

define fastcc i64 @"scheme.base:code_1057"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5582 = icmp eq i64 %argc, 2
  br i1 %t5582, label %argok1309, label %arityerr1308
arityerr1308:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.392)
  unreachable
argok1309:
  %t5583 = call i64 @rt_null_p(i64 %a0)
  %t5584 = icmp ne i64 %t5583, 1
  br i1 %t5584, label %then1310, label %else1311
then1310:
  %t5585 = and i64 %self, -8
  %t5586 = inttoptr i64 %t5585 to ptr
  %t5587 = getelementptr i64, ptr %t5586, i64 1
  %t5588 = load i64, ptr %t5587
  ret i64 %t5588
else1311:
  %t5589 = call i64 @rt_car(i64 %a0)
  %t5590 = call i64 @rt_string_length(i64 %t5589)
  %t5591 = or i64 %a1, %t5590
  %t5592 = and i64 %t5591, 7
  %t5593 = icmp eq i64 %t5592, 0
  br i1 %t5593, label %fixfast1312, label %fixslow1313
fixfast1312:
  %t5594 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a1, i64 %t5590)
  %t5595 = extractvalue {i64, i1} %t5594, 0
  %t5596 = extractvalue {i64, i1} %t5594, 1
  br i1 %t5596, label %fixslow1313, label %fixmerge1314
fixslow1313:
  %t5597 = call i64 @rt_sub(i64 %a1, i64 %t5590)
  br label %fixmerge1314
fixmerge1314:
  %t5598 = phi i64 [ %t5595, %fixfast1312 ], [ %t5597, %fixslow1313 ]
  %t5599 = call ptr @rt_alloc_words(i64 8)
  %t5600 = ptrtoint ptr %t5599 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1059" to i64), ptr %t5599
  %t5601 = or i64 %t5600, 4
  %t5602 = getelementptr i64, ptr %t5599, i64 1
  store i64 %t5590, ptr %t5602
  %t5603 = and i64 %self, -8
  %t5604 = inttoptr i64 %t5603 to ptr
  %t5605 = getelementptr i64, ptr %t5604, i64 2
  %t5606 = load i64, ptr %t5605
  %t5607 = getelementptr i64, ptr %t5599, i64 2
  store i64 %t5606, ptr %t5607
  %t5608 = getelementptr i64, ptr %t5599, i64 3
  store i64 %a0, ptr %t5608
  %t5609 = getelementptr i64, ptr %t5599, i64 4
  store i64 %t5598, ptr %t5609
  %t5610 = and i64 %self, -8
  %t5611 = inttoptr i64 %t5610 to ptr
  %t5612 = getelementptr i64, ptr %t5611, i64 1
  %t5613 = load i64, ptr %t5612
  %t5614 = getelementptr i64, ptr %t5599, i64 5
  store i64 %t5613, ptr %t5614
  %t5615 = getelementptr i64, ptr %t5599, i64 6
  store i64 %t5589, ptr %t5615
  %t5616 = getelementptr i64, ptr %t5599, i64 7
  store i64 %t5601, ptr %t5616
  %t5617 = musttail call fastcc i64 @"scheme.base:code_1059"(i64 %t5601, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5617
}

define fastcc i64 @"scheme.base:code:str-concat-reverse"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5618 = icmp eq i64 %argc, 1
  br i1 %t5618, label %argok1316, label %arityerr1315
arityerr1315:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.394)
  unreachable
argok1316:
  %t5619 = load i64, ptr @"scheme.base:str-total-length"
  call void @rt_check_callable(i64 %t5619)
  %t5620 = and i64 %t5619, -8
  %t5621 = inttoptr i64 %t5620 to ptr
  %t5622 = load i64, ptr %t5621
  %t5623 = inttoptr i64 %t5622 to ptr
  %t5624 = call fastcc i64%t5623(i64 %t5619, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5625 = call i64 @rt_make_string_fill(i64 %t5624, i64 8201)
  %t5626 = call ptr @rt_alloc_words(i64 3)
  %t5627 = ptrtoint ptr %t5626 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1057" to i64), ptr %t5626
  %t5628 = or i64 %t5627, 4
  %t5629 = getelementptr i64, ptr %t5626, i64 1
  store i64 %t5625, ptr %t5629
  %t5630 = getelementptr i64, ptr %t5626, i64 2
  store i64 %t5628, ptr %t5630
  %t5631 = call i64 @rt_string_length(i64 %t5625)
  %t5632 = musttail call fastcc i64 @"scheme.base:code_1057"(i64 %t5628, i64 2, i64 %a0, i64 %t5631, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5632
}

define fastcc i64 @"scheme.base:code:str-total-length"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5636 = icmp eq i64 %argc, 2
  br i1 %t5636, label %argok1318, label %arityerr1317
arityerr1317:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.396)
  unreachable
argok1318:
  %t5637 = call i64 @rt_null_p(i64 %a0)
  %t5638 = icmp ne i64 %t5637, 1
  br i1 %t5638, label %then1319, label %else1320
then1319:
  ret i64 %a1
else1320:
  %t5639 = call i64 @rt_cdr(i64 %a0)
  %t5640 = call i64 @rt_car(i64 %a0)
  %t5641 = call i64 @rt_string_length(i64 %t5640)
  %t5642 = or i64 %a1, %t5641
  %t5643 = and i64 %t5642, 7
  %t5644 = icmp eq i64 %t5643, 0
  br i1 %t5644, label %fixfast1321, label %fixslow1322
fixfast1321:
  %t5645 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t5641)
  %t5646 = extractvalue {i64, i1} %t5645, 0
  %t5647 = extractvalue {i64, i1} %t5645, 1
  br i1 %t5647, label %fixslow1322, label %fixmerge1323
fixslow1322:
  %t5648 = call i64 @rt_add(i64 %a1, i64 %t5641)
  br label %fixmerge1323
fixmerge1323:
  %t5649 = phi i64 [ %t5646, %fixfast1321 ], [ %t5648, %fixslow1322 ]
  %t5650 = load i64, ptr @"scheme.base:str-total-length"
  call void @rt_check_callable(i64 %t5650)
  %t5651 = and i64 %t5650, -8
  %t5652 = inttoptr i64 %t5651 to ptr
  %t5653 = load i64, ptr %t5652
  %t5654 = inttoptr i64 %t5653 to ptr
  %t5655 = musttail call fastcc i64 %t5654(i64 %t5650, i64 2, i64 %t5639, i64 %t5649, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5655
}

define fastcc i64 @"scheme.base:code_1079"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5659 = icmp eq i64 %argc, 1
  br i1 %t5659, label %argok1325, label %arityerr1324
arityerr1324:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.398)
  unreachable
argok1325:
  %t5660 = and i64 %self, -8
  %t5661 = inttoptr i64 %t5660 to ptr
  %t5662 = getelementptr i64, ptr %t5661, i64 1
  %t5663 = load i64, ptr %t5662
  %t5664 = or i64 %a0, %t5663
  %t5665 = and i64 %t5664, 7
  %t5666 = icmp eq i64 %t5665, 0
  br i1 %t5666, label %fixfast1326, label %fixslow1327
fixfast1326:
  %t5667 = icmp eq i64 %a0, %t5663
  %t5668 = select i1 %t5667, i64 257, i64 1
  br label %fixmerge1328
fixslow1327:
  %t5669 = call i64 @rt_num_eq(i64 %a0, i64 %t5663)
  br label %fixmerge1328
fixmerge1328:
  %t5670 = phi i64 [ %t5668, %fixfast1326 ], [ %t5669, %fixslow1327 ]
  %t5671 = icmp ne i64 %t5670, 1
  br i1 %t5671, label %then1329, label %else1330
then1329:
  %t5672 = load i64, ptr @"emit.internal:void"
  %t5673 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5672, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5673
else1330:
  %t5674 = and i64 %self, -8
  %t5675 = inttoptr i64 %t5674 to ptr
  %t5676 = getelementptr i64, ptr %t5675, i64 3
  %t5677 = load i64, ptr %t5676
  %t5678 = call i64 @rt_string_ref(i64 %t5677, i64 %a0)
  %t5679 = and i64 %self, -8
  %t5680 = inttoptr i64 %t5679 to ptr
  %t5681 = getelementptr i64, ptr %t5680, i64 2
  %t5682 = load i64, ptr %t5681
  call void @rt_check_callable(i64 %t5682)
  %t5683 = and i64 %t5682, -8
  %t5684 = inttoptr i64 %t5683 to ptr
  %t5685 = load i64, ptr %t5684
  %t5686 = inttoptr i64 %t5685 to ptr
  %t5687 = call fastcc i64%t5686(i64 %t5682, i64 1, i64 %t5678, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5688 = or i64 %a0, 8
  %t5689 = and i64 %t5688, 7
  %t5690 = icmp eq i64 %t5689, 0
  br i1 %t5690, label %fixfast1331, label %fixslow1332
fixfast1331:
  %t5691 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5692 = extractvalue {i64, i1} %t5691, 0
  %t5693 = extractvalue {i64, i1} %t5691, 1
  br i1 %t5693, label %fixslow1332, label %fixmerge1333
fixslow1332:
  %t5694 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1333
fixmerge1333:
  %t5695 = phi i64 [ %t5692, %fixfast1331 ], [ %t5694, %fixslow1332 ]
  %t5696 = musttail call fastcc i64 @"scheme.base:code_1079"(i64 %self, i64 1, i64 %t5695, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5696
}

define fastcc i64 @"scheme.base:code_1081"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5697 = icmp eq i64 %argc, 1
  br i1 %t5697, label %argok1335, label %arityerr1334
arityerr1334:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.400)
  unreachable
argok1335:
  %t5698 = and i64 %self, -8
  %t5699 = inttoptr i64 %t5698 to ptr
  %t5700 = getelementptr i64, ptr %t5699, i64 1
  %t5701 = load i64, ptr %t5700
  %t5702 = or i64 %a0, %t5701
  %t5703 = and i64 %t5702, 7
  %t5704 = icmp eq i64 %t5703, 0
  br i1 %t5704, label %fixfast1336, label %fixslow1337
fixfast1336:
  %t5705 = icmp eq i64 %a0, %t5701
  %t5706 = select i1 %t5705, i64 257, i64 1
  br label %fixmerge1338
fixslow1337:
  %t5707 = call i64 @rt_num_eq(i64 %a0, i64 %t5701)
  br label %fixmerge1338
fixmerge1338:
  %t5708 = phi i64 [ %t5706, %fixfast1336 ], [ %t5707, %fixslow1337 ]
  %t5709 = icmp ne i64 %t5708, 1
  br i1 %t5709, label %then1339, label %else1340
then1339:
  %t5710 = load i64, ptr @"emit.internal:void"
  %t5711 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5710, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5711
else1340:
  %t5712 = and i64 %self, -8
  %t5713 = inttoptr i64 %t5712 to ptr
  %t5714 = getelementptr i64, ptr %t5713, i64 3
  %t5715 = load i64, ptr %t5714
  %t5716 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5716)
  %t5717 = and i64 %t5716, -8
  %t5718 = inttoptr i64 %t5717 to ptr
  %t5719 = load i64, ptr %t5718
  %t5720 = inttoptr i64 %t5719 to ptr
  %t5721 = call fastcc i64%t5720(i64 %t5716, i64 2, i64 %t5715, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5722 = and i64 %self, -8
  %t5723 = inttoptr i64 %t5722 to ptr
  %t5724 = getelementptr i64, ptr %t5723, i64 2
  %t5725 = load i64, ptr %t5724
  call void @rt_check_callable(i64 %t5725)
  %t5726 = and i64 %t5725, -8
  %t5727 = inttoptr i64 %t5726 to ptr
  %t5728 = load i64, ptr %t5727
  %t5729 = inttoptr i64 %t5728 to ptr
  %t5730 = call i64 @rt_list_length(i64 %t5721)
  %t5731 = add i64 0, %t5730
  %t5732 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t5721, i64 8)
  %t5744 = getelementptr i64, ptr %t5732, i64 0
  %t5736 = load i64, ptr %t5744
  %t5745 = getelementptr i64, ptr %t5732, i64 1
  %t5737 = load i64, ptr %t5745
  %t5746 = getelementptr i64, ptr %t5732, i64 2
  %t5738 = load i64, ptr %t5746
  %t5747 = getelementptr i64, ptr %t5732, i64 3
  %t5739 = load i64, ptr %t5747
  %t5748 = getelementptr i64, ptr %t5732, i64 4
  %t5740 = load i64, ptr %t5748
  %t5749 = getelementptr i64, ptr %t5732, i64 5
  %t5741 = load i64, ptr %t5749
  %t5750 = getelementptr i64, ptr %t5732, i64 6
  %t5742 = load i64, ptr %t5750
  %t5751 = getelementptr i64, ptr %t5732, i64 7
  %t5743 = load i64, ptr %t5751
  %t5733 = icmp sgt i64 %t5731, 8
  %t5734 = getelementptr i64, ptr %t5732, i64 8
  %t5735 = select i1 %t5733, ptr %t5734, ptr null
  %t5752 = call fastcc i64%t5729(i64 %t5725, i64 %t5731, i64 %t5736, i64 %t5737, i64 %t5738, i64 %t5739, i64 %t5740, i64 %t5741, i64 %t5742, i64 %t5743, ptr %t5735)
  %t5753 = or i64 %a0, 8
  %t5754 = and i64 %t5753, 7
  %t5755 = icmp eq i64 %t5754, 0
  br i1 %t5755, label %fixfast1341, label %fixslow1342
fixfast1341:
  %t5756 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5757 = extractvalue {i64, i1} %t5756, 0
  %t5758 = extractvalue {i64, i1} %t5756, 1
  br i1 %t5758, label %fixslow1342, label %fixmerge1343
fixslow1342:
  %t5759 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1343
fixmerge1343:
  %t5760 = phi i64 [ %t5757, %fixfast1341 ], [ %t5759, %fixslow1342 ]
  %t5761 = musttail call fastcc i64 @"scheme.base:code_1081"(i64 %self, i64 1, i64 %t5760, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5761
}

define fastcc i64 @"scheme.base:code:string-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t5762 = icmp sge i64 %argc, 2
  br i1 %t5762, label %argok1345, label %arityerr1344
arityerr1344:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.402)
  unreachable
argok1345:
  %t5763 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t5763
  %t5764 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t5764
  %t5765 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t5765
  %t5766 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t5766
  %t5767 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t5767
  %t5768 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t5768
  %t5769 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t5769
  %t5770 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t5770
  %t5771 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t5772 = call i64 @rt_null_p(i64 %t5771)
  %t5773 = icmp ne i64 %t5772, 1
  br i1 %t5773, label %then1346, label %else1347
then1346:
  %t5774 = call i64 @rt_string_length(i64 %a1)
  %t5775 = call ptr @rt_alloc_words(i64 5)
  %t5776 = ptrtoint ptr %t5775 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1079" to i64), ptr %t5775
  %t5777 = or i64 %t5776, 4
  %t5778 = getelementptr i64, ptr %t5775, i64 1
  store i64 %t5774, ptr %t5778
  %t5779 = getelementptr i64, ptr %t5775, i64 2
  store i64 %a0, ptr %t5779
  %t5780 = getelementptr i64, ptr %t5775, i64 3
  store i64 %a1, ptr %t5780
  %t5781 = getelementptr i64, ptr %t5775, i64 4
  store i64 %t5777, ptr %t5781
  %t5782 = musttail call fastcc i64 @"scheme.base:code_1079"(i64 %t5777, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5782
else1347:
  %t5783 = call i64 @rt_cons(i64 %a1, i64 %t5771)
  %t5784 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5784)
  %t5785 = and i64 %t5784, -8
  %t5786 = inttoptr i64 %t5785 to ptr
  %t5787 = load i64, ptr %t5786
  %t5788 = inttoptr i64 %t5787 to ptr
  %t5789 = call fastcc i64%t5788(i64 %t5784, i64 1, i64 %t5783, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5790 = call ptr @rt_alloc_words(i64 5)
  %t5791 = ptrtoint ptr %t5790 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1081" to i64), ptr %t5790
  %t5792 = or i64 %t5791, 4
  %t5793 = getelementptr i64, ptr %t5790, i64 1
  store i64 %t5789, ptr %t5793
  %t5794 = getelementptr i64, ptr %t5790, i64 2
  store i64 %a0, ptr %t5794
  %t5795 = getelementptr i64, ptr %t5790, i64 3
  store i64 %t5783, ptr %t5795
  %t5796 = getelementptr i64, ptr %t5790, i64 4
  store i64 %t5792, ptr %t5796
  %t5797 = musttail call fastcc i64 @"scheme.base:code_1081"(i64 %t5792, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5797
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5798 = call i64 @rt_null_p(i64 2)
  %t5799 = icmp ne i64 %t5798, 1
  br i1 %t5799, label %then1348, label %else1349
then1348:
  %t5800 = call i64 @rt_string_length(i64 %a1)
  %t5801 = call ptr @rt_alloc_words(i64 5)
  %t5802 = ptrtoint ptr %t5801 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1079" to i64), ptr %t5801
  %t5803 = or i64 %t5802, 4
  %t5804 = getelementptr i64, ptr %t5801, i64 1
  store i64 %t5800, ptr %t5804
  %t5805 = getelementptr i64, ptr %t5801, i64 2
  store i64 %a0, ptr %t5805
  %t5806 = getelementptr i64, ptr %t5801, i64 3
  store i64 %a1, ptr %t5806
  %t5807 = getelementptr i64, ptr %t5801, i64 4
  store i64 %t5803, ptr %t5807
  %t5808 = musttail call fastcc i64 @"scheme.base:code_1079"(i64 %t5803, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5808
else1349:
  %t5809 = call i64 @rt_cons(i64 %a1, i64 2)
  %t5810 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5810)
  %t5811 = and i64 %t5810, -8
  %t5812 = inttoptr i64 %t5811 to ptr
  %t5813 = load i64, ptr %t5812
  %t5814 = inttoptr i64 %t5813 to ptr
  %t5815 = call fastcc i64%t5814(i64 %t5810, i64 1, i64 %t5809, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5816 = call ptr @rt_alloc_words(i64 5)
  %t5817 = ptrtoint ptr %t5816 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1081" to i64), ptr %t5816
  %t5818 = or i64 %t5817, 4
  %t5819 = getelementptr i64, ptr %t5816, i64 1
  store i64 %t5815, ptr %t5819
  %t5820 = getelementptr i64, ptr %t5816, i64 2
  store i64 %a0, ptr %t5820
  %t5821 = getelementptr i64, ptr %t5816, i64 3
  store i64 %t5809, ptr %t5821
  %t5822 = getelementptr i64, ptr %t5816, i64 4
  store i64 %t5818, ptr %t5822
  %t5823 = musttail call fastcc i64 @"scheme.base:code_1081"(i64 %t5818, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5823
}

define fastcc i64 @"scheme.base:code:str-min-len"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5827 = icmp eq i64 %argc, 1
  br i1 %t5827, label %argok1351, label %arityerr1350
arityerr1350:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.404)
  unreachable
argok1351:
  %t5828 = call i64 @rt_cdr(i64 %a0)
  %t5829 = call i64 @rt_null_p(i64 %t5828)
  %t5830 = icmp ne i64 %t5829, 1
  br i1 %t5830, label %then1352, label %else1353
then1352:
  %t5831 = call i64 @rt_car(i64 %a0)
  %t5832 = call i64 @rt_string_length(i64 %t5831)
  ret i64 %t5832
else1353:
  %t5833 = call i64 @rt_car(i64 %a0)
  %t5834 = call i64 @rt_string_length(i64 %t5833)
  %t5835 = call i64 @rt_cdr(i64 %a0)
  %t5836 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5836)
  %t5837 = and i64 %t5836, -8
  %t5838 = inttoptr i64 %t5837 to ptr
  %t5839 = load i64, ptr %t5838
  %t5840 = inttoptr i64 %t5839 to ptr
  %t5841 = call fastcc i64%t5840(i64 %t5836, i64 1, i64 %t5835, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5842 = or i64 %t5834, %t5841
  %t5843 = and i64 %t5842, 7
  %t5844 = icmp eq i64 %t5843, 0
  br i1 %t5844, label %fixfast1354, label %fixslow1355
fixfast1354:
  %t5845 = icmp slt i64 %t5834, %t5841
  %t5846 = select i1 %t5845, i64 257, i64 1
  br label %fixmerge1356
fixslow1355:
  %t5847 = call i64 @rt_lt(i64 %t5834, i64 %t5841)
  br label %fixmerge1356
fixmerge1356:
  %t5848 = phi i64 [ %t5846, %fixfast1354 ], [ %t5847, %fixslow1355 ]
  %t5849 = icmp ne i64 %t5848, 1
  br i1 %t5849, label %then1357, label %else1358
then1357:
  ret i64 %t5834
else1358:
  ret i64 %t5841
}

define fastcc i64 @"scheme.base:code:str-nth"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5853 = icmp eq i64 %argc, 2
  br i1 %t5853, label %argok1360, label %arityerr1359
arityerr1359:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.406)
  unreachable
argok1360:
  %t5854 = call i64 @rt_null_p(i64 %a0)
  %t5855 = icmp ne i64 %t5854, 1
  br i1 %t5855, label %then1361, label %else1362
then1361:
  ret i64 2
else1362:
  %t5856 = call i64 @rt_car(i64 %a0)
  %t5857 = call i64 @rt_string_ref(i64 %t5856, i64 %a1)
  %t5858 = call i64 @rt_cdr(i64 %a0)
  %t5859 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5859)
  %t5860 = and i64 %t5859, -8
  %t5861 = inttoptr i64 %t5860 to ptr
  %t5862 = load i64, ptr %t5861
  %t5863 = inttoptr i64 %t5862 to ptr
  %t5864 = call fastcc i64%t5863(i64 %t5859, i64 2, i64 %t5858, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5865 = call i64 @rt_cons(i64 %t5857, i64 %t5864)
  ret i64 %t5865
}

define fastcc i64 @"scheme.base:code_1103"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5869 = icmp eq i64 %argc, 1
  br i1 %t5869, label %argok1364, label %arityerr1363
arityerr1363:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.408)
  unreachable
argok1364:
  %t5870 = and i64 %self, -8
  %t5871 = inttoptr i64 %t5870 to ptr
  %t5872 = getelementptr i64, ptr %t5871, i64 1
  %t5873 = load i64, ptr %t5872
  %t5874 = or i64 %a0, %t5873
  %t5875 = and i64 %t5874, 7
  %t5876 = icmp eq i64 %t5875, 0
  br i1 %t5876, label %fixfast1365, label %fixslow1366
fixfast1365:
  %t5877 = icmp eq i64 %a0, %t5873
  %t5878 = select i1 %t5877, i64 257, i64 1
  br label %fixmerge1367
fixslow1366:
  %t5879 = call i64 @rt_num_eq(i64 %a0, i64 %t5873)
  br label %fixmerge1367
fixmerge1367:
  %t5880 = phi i64 [ %t5878, %fixfast1365 ], [ %t5879, %fixslow1366 ]
  %t5881 = icmp ne i64 %t5880, 1
  br i1 %t5881, label %then1368, label %else1369
then1368:
  %t5882 = load i64, ptr @"emit.internal:void"
  %t5883 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5882, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5883
else1369:
  %t5884 = and i64 %self, -8
  %t5885 = inttoptr i64 %t5884 to ptr
  %t5886 = getelementptr i64, ptr %t5885, i64 2
  %t5887 = load i64, ptr %t5886
  %t5888 = and i64 %self, -8
  %t5889 = inttoptr i64 %t5888 to ptr
  %t5890 = getelementptr i64, ptr %t5889, i64 3
  %t5891 = load i64, ptr %t5890
  %t5892 = call i64 @rt_string_set(i64 %t5887, i64 %a0, i64 %t5891)
  %t5893 = or i64 %a0, 8
  %t5894 = and i64 %t5893, 7
  %t5895 = icmp eq i64 %t5894, 0
  br i1 %t5895, label %fixfast1370, label %fixslow1371
fixfast1370:
  %t5896 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5897 = extractvalue {i64, i1} %t5896, 0
  %t5898 = extractvalue {i64, i1} %t5896, 1
  br i1 %t5898, label %fixslow1371, label %fixmerge1372
fixslow1371:
  %t5899 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1372
fixmerge1372:
  %t5900 = phi i64 [ %t5897, %fixfast1370 ], [ %t5899, %fixslow1371 ]
  %t5901 = musttail call fastcc i64 @"scheme.base:code_1103"(i64 %self, i64 1, i64 %t5900, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5901
}

define fastcc i64 @"scheme.base:code:string-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t5902 = icmp sge i64 %argc, 2
  br i1 %t5902, label %argok1374, label %arityerr1373
arityerr1373:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.410)
  unreachable
argok1374:
  %t5903 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t5903
  %t5904 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t5904
  %t5905 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t5905
  %t5906 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t5906
  %t5907 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t5907
  %t5908 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t5908
  %t5909 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t5909
  %t5910 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t5910
  %t5911 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t5912 = call i64 @rt_string_length(i64 %a0)
  %t5913 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5913)
  %t5914 = and i64 %t5913, -8
  %t5915 = inttoptr i64 %t5914 to ptr
  %t5916 = load i64, ptr %t5915
  %t5917 = inttoptr i64 %t5916 to ptr
  %t5918 = call fastcc i64%t5917(i64 %t5913, i64 1, i64 %t5911, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5919 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5919)
  %t5920 = and i64 %t5919, -8
  %t5921 = inttoptr i64 %t5920 to ptr
  %t5922 = load i64, ptr %t5921
  %t5923 = inttoptr i64 %t5922 to ptr
  %t5924 = call fastcc i64%t5923(i64 %t5919, i64 2, i64 %t5911, i64 %t5912, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5925 = load i64, ptr @.sym.slot.412
  %t5926 = icmp eq i64 %t5925, 0
  br i1 %t5926, label %intern1375, label %interned1376
intern1375:
  %t5927 = call i64 @rt_intern(ptr @.str.sym.411)
  store i64 %t5927, ptr @.sym.slot.412
  br label %interned1376
interned1376:
  %t5928 = phi i64 [ %t5925, %argok1374 ], [ %t5927, %intern1375 ]
  %t5929 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5929)
  %t5930 = and i64 %t5929, -8
  %t5931 = inttoptr i64 %t5930 to ptr
  %t5932 = load i64, ptr %t5931
  %t5933 = inttoptr i64 %t5932 to ptr
  %t5934 = call fastcc i64%t5933(i64 %t5929, i64 4, i64 %t5928, i64 %t5918, i64 %t5924, i64 %t5912, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5935 = ptrtoint ptr @.str.obj.414 to i64
  %t5936 = or i64 %t5935, 7
  %t5937 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t5937)
  %t5938 = and i64 %t5937, -8
  %t5939 = inttoptr i64 %t5938 to ptr
  %t5940 = load i64, ptr %t5939
  %t5941 = inttoptr i64 %t5940 to ptr
  %t5942 = call fastcc i64%t5941(i64 %t5937, i64 4, i64 %t5936, i64 %a0, i64 %t5918, i64 %t5924, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5943 = call ptr @rt_alloc_words(i64 5)
  %t5944 = ptrtoint ptr %t5943 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1103" to i64), ptr %t5943
  %t5945 = or i64 %t5944, 4
  %t5946 = getelementptr i64, ptr %t5943, i64 1
  store i64 %t5924, ptr %t5946
  %t5947 = getelementptr i64, ptr %t5943, i64 2
  store i64 %a0, ptr %t5947
  %t5948 = getelementptr i64, ptr %t5943, i64 3
  store i64 %a1, ptr %t5948
  %t5949 = getelementptr i64, ptr %t5943, i64 4
  store i64 %t5945, ptr %t5949
  %t5950 = musttail call fastcc i64 @"scheme.base:code_1103"(i64 %t5945, i64 1, i64 %t5918, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5950
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5951 = call i64 @rt_string_length(i64 %a0)
  %t5952 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5952)
  %t5953 = and i64 %t5952, -8
  %t5954 = inttoptr i64 %t5953 to ptr
  %t5955 = load i64, ptr %t5954
  %t5956 = inttoptr i64 %t5955 to ptr
  %t5957 = call fastcc i64%t5956(i64 %t5952, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5958 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5958)
  %t5959 = and i64 %t5958, -8
  %t5960 = inttoptr i64 %t5959 to ptr
  %t5961 = load i64, ptr %t5960
  %t5962 = inttoptr i64 %t5961 to ptr
  %t5963 = call fastcc i64%t5962(i64 %t5958, i64 2, i64 2, i64 %t5951, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5964 = load i64, ptr @.sym.slot.412
  %t5965 = icmp eq i64 %t5964, 0
  br i1 %t5965, label %intern1377, label %interned1378
intern1377:
  %t5966 = call i64 @rt_intern(ptr @.str.sym.411)
  store i64 %t5966, ptr @.sym.slot.412
  br label %interned1378
interned1378:
  %t5967 = phi i64 [ %t5964, %entry ], [ %t5966, %intern1377 ]
  %t5968 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5968)
  %t5969 = and i64 %t5968, -8
  %t5970 = inttoptr i64 %t5969 to ptr
  %t5971 = load i64, ptr %t5970
  %t5972 = inttoptr i64 %t5971 to ptr
  %t5973 = call fastcc i64%t5972(i64 %t5968, i64 4, i64 %t5967, i64 %t5957, i64 %t5963, i64 %t5951, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5974 = ptrtoint ptr @.str.obj.414 to i64
  %t5975 = or i64 %t5974, 7
  %t5976 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t5976)
  %t5977 = and i64 %t5976, -8
  %t5978 = inttoptr i64 %t5977 to ptr
  %t5979 = load i64, ptr %t5978
  %t5980 = inttoptr i64 %t5979 to ptr
  %t5981 = call fastcc i64%t5980(i64 %t5976, i64 4, i64 %t5975, i64 %a0, i64 %t5957, i64 %t5963, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5982 = call ptr @rt_alloc_words(i64 5)
  %t5983 = ptrtoint ptr %t5982 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1103" to i64), ptr %t5982
  %t5984 = or i64 %t5983, 4
  %t5985 = getelementptr i64, ptr %t5982, i64 1
  store i64 %t5963, ptr %t5985
  %t5986 = getelementptr i64, ptr %t5982, i64 2
  store i64 %a0, ptr %t5986
  %t5987 = getelementptr i64, ptr %t5982, i64 3
  store i64 %a1, ptr %t5987
  %t5988 = getelementptr i64, ptr %t5982, i64 4
  store i64 %t5984, ptr %t5988
  %t5989 = musttail call fastcc i64 @"scheme.base:code_1103"(i64 %t5984, i64 1, i64 %t5957, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5989
}

define fastcc i64 @"scheme.base:code_1123"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5993 = icmp eq i64 %argc, 1
  br i1 %t5993, label %argok1380, label %arityerr1379
arityerr1379:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.416)
  unreachable
argok1380:
  %t5994 = or i64 %a0, 0
  %t5995 = and i64 %t5994, 7
  %t5996 = icmp eq i64 %t5995, 0
  br i1 %t5996, label %fixfast1381, label %fixslow1382
fixfast1381:
  %t5997 = icmp slt i64 %a0, 0
  %t5998 = select i1 %t5997, i64 257, i64 1
  br label %fixmerge1383
fixslow1382:
  %t5999 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1383
fixmerge1383:
  %t6000 = phi i64 [ %t5998, %fixfast1381 ], [ %t5999, %fixslow1382 ]
  %t6001 = icmp ne i64 %t6000, 1
  br i1 %t6001, label %then1384, label %else1385
then1384:
  %t6002 = load i64, ptr @"emit.internal:void"
  %t6003 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t6002, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6003
else1385:
  %t6004 = and i64 %self, -8
  %t6005 = inttoptr i64 %t6004 to ptr
  %t6006 = getelementptr i64, ptr %t6005, i64 1
  %t6007 = load i64, ptr %t6006
  %t6008 = and i64 %self, -8
  %t6009 = inttoptr i64 %t6008 to ptr
  %t6010 = getelementptr i64, ptr %t6009, i64 2
  %t6011 = load i64, ptr %t6010
  %t6012 = or i64 %t6011, %a0
  %t6013 = and i64 %t6012, 7
  %t6014 = icmp eq i64 %t6013, 0
  br i1 %t6014, label %fixfast1386, label %fixslow1387
fixfast1386:
  %t6015 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6011, i64 %a0)
  %t6016 = extractvalue {i64, i1} %t6015, 0
  %t6017 = extractvalue {i64, i1} %t6015, 1
  br i1 %t6017, label %fixslow1387, label %fixmerge1388
fixslow1387:
  %t6018 = call i64 @rt_add(i64 %t6011, i64 %a0)
  br label %fixmerge1388
fixmerge1388:
  %t6019 = phi i64 [ %t6016, %fixfast1386 ], [ %t6018, %fixslow1387 ]
  %t6020 = and i64 %self, -8
  %t6021 = inttoptr i64 %t6020 to ptr
  %t6022 = getelementptr i64, ptr %t6021, i64 3
  %t6023 = load i64, ptr %t6022
  %t6024 = and i64 %self, -8
  %t6025 = inttoptr i64 %t6024 to ptr
  %t6026 = getelementptr i64, ptr %t6025, i64 4
  %t6027 = load i64, ptr %t6026
  %t6028 = or i64 %t6027, %a0
  %t6029 = and i64 %t6028, 7
  %t6030 = icmp eq i64 %t6029, 0
  br i1 %t6030, label %fixfast1389, label %fixslow1390
fixfast1389:
  %t6031 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6027, i64 %a0)
  %t6032 = extractvalue {i64, i1} %t6031, 0
  %t6033 = extractvalue {i64, i1} %t6031, 1
  br i1 %t6033, label %fixslow1390, label %fixmerge1391
fixslow1390:
  %t6034 = call i64 @rt_add(i64 %t6027, i64 %a0)
  br label %fixmerge1391
fixmerge1391:
  %t6035 = phi i64 [ %t6032, %fixfast1389 ], [ %t6034, %fixslow1390 ]
  %t6036 = call i64 @rt_string_ref(i64 %t6023, i64 %t6035)
  %t6037 = call i64 @rt_string_set(i64 %t6007, i64 %t6019, i64 %t6036)
  %t6038 = or i64 %a0, 8
  %t6039 = and i64 %t6038, 7
  %t6040 = icmp eq i64 %t6039, 0
  br i1 %t6040, label %fixfast1392, label %fixslow1393
fixfast1392:
  %t6041 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t6042 = extractvalue {i64, i1} %t6041, 0
  %t6043 = extractvalue {i64, i1} %t6041, 1
  br i1 %t6043, label %fixslow1393, label %fixmerge1394
fixslow1393:
  %t6044 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1394
fixmerge1394:
  %t6045 = phi i64 [ %t6042, %fixfast1392 ], [ %t6044, %fixslow1393 ]
  %t6046 = musttail call fastcc i64 @"scheme.base:code_1123"(i64 %self, i64 1, i64 %t6045, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6046
}

define fastcc i64 @"scheme.base:code_1125"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6047 = icmp eq i64 %argc, 1
  br i1 %t6047, label %argok1396, label %arityerr1395
arityerr1395:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.418)
  unreachable
argok1396:
  %t6048 = and i64 %self, -8
  %t6049 = inttoptr i64 %t6048 to ptr
  %t6050 = getelementptr i64, ptr %t6049, i64 1
  %t6051 = load i64, ptr %t6050
  %t6052 = and i64 %self, -8
  %t6053 = inttoptr i64 %t6052 to ptr
  %t6054 = getelementptr i64, ptr %t6053, i64 2
  %t6055 = load i64, ptr %t6054
  %t6056 = or i64 %t6051, %t6055
  %t6057 = and i64 %t6056, 7
  %t6058 = icmp eq i64 %t6057, 0
  br i1 %t6058, label %fixfast1397, label %fixslow1398
fixfast1397:
  %t6059 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6051, i64 %t6055)
  %t6060 = extractvalue {i64, i1} %t6059, 0
  %t6061 = extractvalue {i64, i1} %t6059, 1
  br i1 %t6061, label %fixslow1398, label %fixmerge1399
fixslow1398:
  %t6062 = call i64 @rt_sub(i64 %t6051, i64 %t6055)
  br label %fixmerge1399
fixmerge1399:
  %t6063 = phi i64 [ %t6060, %fixfast1397 ], [ %t6062, %fixslow1398 ]
  %t6064 = or i64 %a0, %t6063
  %t6065 = and i64 %t6064, 7
  %t6066 = icmp eq i64 %t6065, 0
  br i1 %t6066, label %fixfast1400, label %fixslow1401
fixfast1400:
  %t6067 = icmp eq i64 %a0, %t6063
  %t6068 = select i1 %t6067, i64 257, i64 1
  br label %fixmerge1402
fixslow1401:
  %t6069 = call i64 @rt_num_eq(i64 %a0, i64 %t6063)
  br label %fixmerge1402
fixmerge1402:
  %t6070 = phi i64 [ %t6068, %fixfast1400 ], [ %t6069, %fixslow1401 ]
  %t6071 = icmp ne i64 %t6070, 1
  br i1 %t6071, label %then1403, label %else1404
then1403:
  %t6072 = load i64, ptr @"emit.internal:void"
  %t6073 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t6072, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6073
else1404:
  %t6074 = and i64 %self, -8
  %t6075 = inttoptr i64 %t6074 to ptr
  %t6076 = getelementptr i64, ptr %t6075, i64 3
  %t6077 = load i64, ptr %t6076
  %t6078 = and i64 %self, -8
  %t6079 = inttoptr i64 %t6078 to ptr
  %t6080 = getelementptr i64, ptr %t6079, i64 4
  %t6081 = load i64, ptr %t6080
  %t6082 = or i64 %t6081, %a0
  %t6083 = and i64 %t6082, 7
  %t6084 = icmp eq i64 %t6083, 0
  br i1 %t6084, label %fixfast1405, label %fixslow1406
fixfast1405:
  %t6085 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6081, i64 %a0)
  %t6086 = extractvalue {i64, i1} %t6085, 0
  %t6087 = extractvalue {i64, i1} %t6085, 1
  br i1 %t6087, label %fixslow1406, label %fixmerge1407
fixslow1406:
  %t6088 = call i64 @rt_add(i64 %t6081, i64 %a0)
  br label %fixmerge1407
fixmerge1407:
  %t6089 = phi i64 [ %t6086, %fixfast1405 ], [ %t6088, %fixslow1406 ]
  %t6090 = and i64 %self, -8
  %t6091 = inttoptr i64 %t6090 to ptr
  %t6092 = getelementptr i64, ptr %t6091, i64 5
  %t6093 = load i64, ptr %t6092
  %t6094 = and i64 %self, -8
  %t6095 = inttoptr i64 %t6094 to ptr
  %t6096 = getelementptr i64, ptr %t6095, i64 2
  %t6097 = load i64, ptr %t6096
  %t6098 = or i64 %t6097, %a0
  %t6099 = and i64 %t6098, 7
  %t6100 = icmp eq i64 %t6099, 0
  br i1 %t6100, label %fixfast1408, label %fixslow1409
fixfast1408:
  %t6101 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6097, i64 %a0)
  %t6102 = extractvalue {i64, i1} %t6101, 0
  %t6103 = extractvalue {i64, i1} %t6101, 1
  br i1 %t6103, label %fixslow1409, label %fixmerge1410
fixslow1409:
  %t6104 = call i64 @rt_add(i64 %t6097, i64 %a0)
  br label %fixmerge1410
fixmerge1410:
  %t6105 = phi i64 [ %t6102, %fixfast1408 ], [ %t6104, %fixslow1409 ]
  %t6106 = call i64 @rt_string_ref(i64 %t6093, i64 %t6105)
  %t6107 = call i64 @rt_string_set(i64 %t6077, i64 %t6089, i64 %t6106)
  %t6108 = or i64 %a0, 8
  %t6109 = and i64 %t6108, 7
  %t6110 = icmp eq i64 %t6109, 0
  br i1 %t6110, label %fixfast1411, label %fixslow1412
fixfast1411:
  %t6111 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6112 = extractvalue {i64, i1} %t6111, 0
  %t6113 = extractvalue {i64, i1} %t6111, 1
  br i1 %t6113, label %fixslow1412, label %fixmerge1413
fixslow1412:
  %t6114 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1413
fixmerge1413:
  %t6115 = phi i64 [ %t6112, %fixfast1411 ], [ %t6114, %fixslow1412 ]
  %t6116 = musttail call fastcc i64 @"scheme.base:code_1125"(i64 %self, i64 1, i64 %t6115, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6116
}

define fastcc i64 @"scheme.base:code:string-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t6117 = icmp sge i64 %argc, 3
  br i1 %t6117, label %argok1415, label %arityerr1414
arityerr1414:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.420)
  unreachable
argok1415:
  %t6118 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t6118
  %t6119 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t6119
  %t6120 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t6120
  %t6121 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t6121
  %t6122 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t6122
  %t6123 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t6123
  %t6124 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t6124
  %t6125 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t6125
  %t6126 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %restspill, ptr %overflow)
  %t6127 = call i64 @rt_string_length(i64 %a2)
  %t6128 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6128)
  %t6129 = and i64 %t6128, -8
  %t6130 = inttoptr i64 %t6129 to ptr
  %t6131 = load i64, ptr %t6130
  %t6132 = inttoptr i64 %t6131 to ptr
  %t6133 = call fastcc i64%t6132(i64 %t6128, i64 1, i64 %t6126, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6134 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6134)
  %t6135 = and i64 %t6134, -8
  %t6136 = inttoptr i64 %t6135 to ptr
  %t6137 = load i64, ptr %t6136
  %t6138 = inttoptr i64 %t6137 to ptr
  %t6139 = call fastcc i64%t6138(i64 %t6134, i64 2, i64 %t6126, i64 %t6127, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6140 = load i64, ptr @.sym.slot.422
  %t6141 = icmp eq i64 %t6140, 0
  br i1 %t6141, label %intern1416, label %interned1417
intern1416:
  %t6142 = call i64 @rt_intern(ptr @.str.sym.421)
  store i64 %t6142, ptr @.sym.slot.422
  br label %interned1417
interned1417:
  %t6143 = phi i64 [ %t6140, %argok1415 ], [ %t6142, %intern1416 ]
  %t6144 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6144)
  %t6145 = and i64 %t6144, -8
  %t6146 = inttoptr i64 %t6145 to ptr
  %t6147 = load i64, ptr %t6146
  %t6148 = inttoptr i64 %t6147 to ptr
  %t6149 = call fastcc i64%t6148(i64 %t6144, i64 4, i64 %t6143, i64 %t6133, i64 %t6139, i64 %t6127, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6150 = load i64, ptr @.sym.slot.422
  %t6151 = icmp eq i64 %t6150, 0
  br i1 %t6151, label %intern1418, label %interned1419
intern1418:
  %t6152 = call i64 @rt_intern(ptr @.str.sym.421)
  store i64 %t6152, ptr @.sym.slot.422
  br label %interned1419
interned1419:
  %t6153 = phi i64 [ %t6150, %interned1417 ], [ %t6152, %intern1418 ]
  %t6154 = or i64 %t6139, %t6133
  %t6155 = and i64 %t6154, 7
  %t6156 = icmp eq i64 %t6155, 0
  br i1 %t6156, label %fixfast1420, label %fixslow1421
fixfast1420:
  %t6157 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6139, i64 %t6133)
  %t6158 = extractvalue {i64, i1} %t6157, 0
  %t6159 = extractvalue {i64, i1} %t6157, 1
  br i1 %t6159, label %fixslow1421, label %fixmerge1422
fixslow1421:
  %t6160 = call i64 @rt_sub(i64 %t6139, i64 %t6133)
  br label %fixmerge1422
fixmerge1422:
  %t6161 = phi i64 [ %t6158, %fixfast1420 ], [ %t6160, %fixslow1421 ]
  %t6162 = or i64 %a1, %t6161
  %t6163 = and i64 %t6162, 7
  %t6164 = icmp eq i64 %t6163, 0
  br i1 %t6164, label %fixfast1423, label %fixslow1424
fixfast1423:
  %t6165 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6161)
  %t6166 = extractvalue {i64, i1} %t6165, 0
  %t6167 = extractvalue {i64, i1} %t6165, 1
  br i1 %t6167, label %fixslow1424, label %fixmerge1425
fixslow1424:
  %t6168 = call i64 @rt_add(i64 %a1, i64 %t6161)
  br label %fixmerge1425
fixmerge1425:
  %t6169 = phi i64 [ %t6166, %fixfast1423 ], [ %t6168, %fixslow1424 ]
  %t6170 = call i64 @rt_string_length(i64 %a0)
  %t6171 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6171)
  %t6172 = and i64 %t6171, -8
  %t6173 = inttoptr i64 %t6172 to ptr
  %t6174 = load i64, ptr %t6173
  %t6175 = inttoptr i64 %t6174 to ptr
  %t6176 = call fastcc i64%t6175(i64 %t6171, i64 4, i64 %t6153, i64 %a1, i64 %t6169, i64 %t6170, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6177 = ptrtoint ptr @.str.obj.424 to i64
  %t6178 = or i64 %t6177, 7
  %t6179 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t6179)
  %t6180 = and i64 %t6179, -8
  %t6181 = inttoptr i64 %t6180 to ptr
  %t6182 = load i64, ptr %t6181
  %t6183 = inttoptr i64 %t6182 to ptr
  %t6184 = call fastcc i64%t6183(i64 %t6179, i64 4, i64 %t6178, i64 %a0, i64 %t6133, i64 %t6139, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6185 = or i64 %t6133, %a1
  %t6186 = and i64 %t6185, 7
  %t6187 = icmp eq i64 %t6186, 0
  br i1 %t6187, label %fixfast1426, label %fixslow1427
fixfast1426:
  %t6188 = icmp slt i64 %t6133, %a1
  %t6189 = select i1 %t6188, i64 257, i64 1
  br label %fixmerge1428
fixslow1427:
  %t6190 = call i64 @rt_lt(i64 %t6133, i64 %a1)
  br label %fixmerge1428
fixmerge1428:
  %t6191 = phi i64 [ %t6189, %fixfast1426 ], [ %t6190, %fixslow1427 ]
  %t6192 = icmp ne i64 %t6191, 1
  br i1 %t6192, label %then1429, label %else1430
then1429:
  %t6193 = call ptr @rt_alloc_words(i64 6)
  %t6194 = ptrtoint ptr %t6193 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1123" to i64), ptr %t6193
  %t6195 = or i64 %t6194, 4
  %t6196 = getelementptr i64, ptr %t6193, i64 1
  store i64 %a0, ptr %t6196
  %t6197 = getelementptr i64, ptr %t6193, i64 2
  store i64 %a1, ptr %t6197
  %t6198 = getelementptr i64, ptr %t6193, i64 3
  store i64 %a2, ptr %t6198
  %t6199 = getelementptr i64, ptr %t6193, i64 4
  store i64 %t6133, ptr %t6199
  %t6200 = getelementptr i64, ptr %t6193, i64 5
  store i64 %t6195, ptr %t6200
  %t6201 = or i64 %t6139, %t6133
  %t6202 = and i64 %t6201, 7
  %t6203 = icmp eq i64 %t6202, 0
  br i1 %t6203, label %fixfast1431, label %fixslow1432
fixfast1431:
  %t6204 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6139, i64 %t6133)
  %t6205 = extractvalue {i64, i1} %t6204, 0
  %t6206 = extractvalue {i64, i1} %t6204, 1
  br i1 %t6206, label %fixslow1432, label %fixmerge1433
fixslow1432:
  %t6207 = call i64 @rt_sub(i64 %t6139, i64 %t6133)
  br label %fixmerge1433
fixmerge1433:
  %t6208 = phi i64 [ %t6205, %fixfast1431 ], [ %t6207, %fixslow1432 ]
  %t6209 = or i64 %t6208, 8
  %t6210 = and i64 %t6209, 7
  %t6211 = icmp eq i64 %t6210, 0
  br i1 %t6211, label %fixfast1434, label %fixslow1435
fixfast1434:
  %t6212 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6208, i64 8)
  %t6213 = extractvalue {i64, i1} %t6212, 0
  %t6214 = extractvalue {i64, i1} %t6212, 1
  br i1 %t6214, label %fixslow1435, label %fixmerge1436
fixslow1435:
  %t6215 = call i64 @rt_sub(i64 %t6208, i64 8)
  br label %fixmerge1436
fixmerge1436:
  %t6216 = phi i64 [ %t6213, %fixfast1434 ], [ %t6215, %fixslow1435 ]
  %t6217 = musttail call fastcc i64 @"scheme.base:code_1123"(i64 %t6195, i64 1, i64 %t6216, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6217
else1430:
  %t6218 = call ptr @rt_alloc_words(i64 7)
  %t6219 = ptrtoint ptr %t6218 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1125" to i64), ptr %t6218
  %t6220 = or i64 %t6219, 4
  %t6221 = getelementptr i64, ptr %t6218, i64 1
  store i64 %t6139, ptr %t6221
  %t6222 = getelementptr i64, ptr %t6218, i64 2
  store i64 %t6133, ptr %t6222
  %t6223 = getelementptr i64, ptr %t6218, i64 3
  store i64 %a0, ptr %t6223
  %t6224 = getelementptr i64, ptr %t6218, i64 4
  store i64 %a1, ptr %t6224
  %t6225 = getelementptr i64, ptr %t6218, i64 5
  store i64 %a2, ptr %t6225
  %t6226 = getelementptr i64, ptr %t6218, i64 6
  store i64 %t6220, ptr %t6226
  %t6227 = musttail call fastcc i64 @"scheme.base:code_1125"(i64 %t6220, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6227
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6228 = call i64 @rt_string_length(i64 %a2)
  %t6229 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6229)
  %t6230 = and i64 %t6229, -8
  %t6231 = inttoptr i64 %t6230 to ptr
  %t6232 = load i64, ptr %t6231
  %t6233 = inttoptr i64 %t6232 to ptr
  %t6234 = call fastcc i64%t6233(i64 %t6229, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6235 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6235)
  %t6236 = and i64 %t6235, -8
  %t6237 = inttoptr i64 %t6236 to ptr
  %t6238 = load i64, ptr %t6237
  %t6239 = inttoptr i64 %t6238 to ptr
  %t6240 = call fastcc i64%t6239(i64 %t6235, i64 2, i64 2, i64 %t6228, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6241 = load i64, ptr @.sym.slot.422
  %t6242 = icmp eq i64 %t6241, 0
  br i1 %t6242, label %intern1437, label %interned1438
intern1437:
  %t6243 = call i64 @rt_intern(ptr @.str.sym.421)
  store i64 %t6243, ptr @.sym.slot.422
  br label %interned1438
interned1438:
  %t6244 = phi i64 [ %t6241, %entry ], [ %t6243, %intern1437 ]
  %t6245 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6245)
  %t6246 = and i64 %t6245, -8
  %t6247 = inttoptr i64 %t6246 to ptr
  %t6248 = load i64, ptr %t6247
  %t6249 = inttoptr i64 %t6248 to ptr
  %t6250 = call fastcc i64%t6249(i64 %t6245, i64 4, i64 %t6244, i64 %t6234, i64 %t6240, i64 %t6228, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6251 = load i64, ptr @.sym.slot.422
  %t6252 = icmp eq i64 %t6251, 0
  br i1 %t6252, label %intern1439, label %interned1440
intern1439:
  %t6253 = call i64 @rt_intern(ptr @.str.sym.421)
  store i64 %t6253, ptr @.sym.slot.422
  br label %interned1440
interned1440:
  %t6254 = phi i64 [ %t6251, %interned1438 ], [ %t6253, %intern1439 ]
  %t6255 = or i64 %t6240, %t6234
  %t6256 = and i64 %t6255, 7
  %t6257 = icmp eq i64 %t6256, 0
  br i1 %t6257, label %fixfast1441, label %fixslow1442
fixfast1441:
  %t6258 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6240, i64 %t6234)
  %t6259 = extractvalue {i64, i1} %t6258, 0
  %t6260 = extractvalue {i64, i1} %t6258, 1
  br i1 %t6260, label %fixslow1442, label %fixmerge1443
fixslow1442:
  %t6261 = call i64 @rt_sub(i64 %t6240, i64 %t6234)
  br label %fixmerge1443
fixmerge1443:
  %t6262 = phi i64 [ %t6259, %fixfast1441 ], [ %t6261, %fixslow1442 ]
  %t6263 = or i64 %a1, %t6262
  %t6264 = and i64 %t6263, 7
  %t6265 = icmp eq i64 %t6264, 0
  br i1 %t6265, label %fixfast1444, label %fixslow1445
fixfast1444:
  %t6266 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6262)
  %t6267 = extractvalue {i64, i1} %t6266, 0
  %t6268 = extractvalue {i64, i1} %t6266, 1
  br i1 %t6268, label %fixslow1445, label %fixmerge1446
fixslow1445:
  %t6269 = call i64 @rt_add(i64 %a1, i64 %t6262)
  br label %fixmerge1446
fixmerge1446:
  %t6270 = phi i64 [ %t6267, %fixfast1444 ], [ %t6269, %fixslow1445 ]
  %t6271 = call i64 @rt_string_length(i64 %a0)
  %t6272 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6272)
  %t6273 = and i64 %t6272, -8
  %t6274 = inttoptr i64 %t6273 to ptr
  %t6275 = load i64, ptr %t6274
  %t6276 = inttoptr i64 %t6275 to ptr
  %t6277 = call fastcc i64%t6276(i64 %t6272, i64 4, i64 %t6254, i64 %a1, i64 %t6270, i64 %t6271, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6278 = ptrtoint ptr @.str.obj.424 to i64
  %t6279 = or i64 %t6278, 7
  %t6280 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t6280)
  %t6281 = and i64 %t6280, -8
  %t6282 = inttoptr i64 %t6281 to ptr
  %t6283 = load i64, ptr %t6282
  %t6284 = inttoptr i64 %t6283 to ptr
  %t6285 = call fastcc i64%t6284(i64 %t6280, i64 4, i64 %t6279, i64 %a0, i64 %t6234, i64 %t6240, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6286 = or i64 %t6234, %a1
  %t6287 = and i64 %t6286, 7
  %t6288 = icmp eq i64 %t6287, 0
  br i1 %t6288, label %fixfast1447, label %fixslow1448
fixfast1447:
  %t6289 = icmp slt i64 %t6234, %a1
  %t6290 = select i1 %t6289, i64 257, i64 1
  br label %fixmerge1449
fixslow1448:
  %t6291 = call i64 @rt_lt(i64 %t6234, i64 %a1)
  br label %fixmerge1449
fixmerge1449:
  %t6292 = phi i64 [ %t6290, %fixfast1447 ], [ %t6291, %fixslow1448 ]
  %t6293 = icmp ne i64 %t6292, 1
  br i1 %t6293, label %then1450, label %else1451
then1450:
  %t6294 = call ptr @rt_alloc_words(i64 6)
  %t6295 = ptrtoint ptr %t6294 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1123" to i64), ptr %t6294
  %t6296 = or i64 %t6295, 4
  %t6297 = getelementptr i64, ptr %t6294, i64 1
  store i64 %a0, ptr %t6297
  %t6298 = getelementptr i64, ptr %t6294, i64 2
  store i64 %a1, ptr %t6298
  %t6299 = getelementptr i64, ptr %t6294, i64 3
  store i64 %a2, ptr %t6299
  %t6300 = getelementptr i64, ptr %t6294, i64 4
  store i64 %t6234, ptr %t6300
  %t6301 = getelementptr i64, ptr %t6294, i64 5
  store i64 %t6296, ptr %t6301
  %t6302 = or i64 %t6240, %t6234
  %t6303 = and i64 %t6302, 7
  %t6304 = icmp eq i64 %t6303, 0
  br i1 %t6304, label %fixfast1452, label %fixslow1453
fixfast1452:
  %t6305 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6240, i64 %t6234)
  %t6306 = extractvalue {i64, i1} %t6305, 0
  %t6307 = extractvalue {i64, i1} %t6305, 1
  br i1 %t6307, label %fixslow1453, label %fixmerge1454
fixslow1453:
  %t6308 = call i64 @rt_sub(i64 %t6240, i64 %t6234)
  br label %fixmerge1454
fixmerge1454:
  %t6309 = phi i64 [ %t6306, %fixfast1452 ], [ %t6308, %fixslow1453 ]
  %t6310 = or i64 %t6309, 8
  %t6311 = and i64 %t6310, 7
  %t6312 = icmp eq i64 %t6311, 0
  br i1 %t6312, label %fixfast1455, label %fixslow1456
fixfast1455:
  %t6313 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6309, i64 8)
  %t6314 = extractvalue {i64, i1} %t6313, 0
  %t6315 = extractvalue {i64, i1} %t6313, 1
  br i1 %t6315, label %fixslow1456, label %fixmerge1457
fixslow1456:
  %t6316 = call i64 @rt_sub(i64 %t6309, i64 8)
  br label %fixmerge1457
fixmerge1457:
  %t6317 = phi i64 [ %t6314, %fixfast1455 ], [ %t6316, %fixslow1456 ]
  %t6318 = musttail call fastcc i64 @"scheme.base:code_1123"(i64 %t6296, i64 1, i64 %t6317, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6318
else1451:
  %t6319 = call ptr @rt_alloc_words(i64 7)
  %t6320 = ptrtoint ptr %t6319 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1125" to i64), ptr %t6319
  %t6321 = or i64 %t6320, 4
  %t6322 = getelementptr i64, ptr %t6319, i64 1
  store i64 %t6240, ptr %t6322
  %t6323 = getelementptr i64, ptr %t6319, i64 2
  store i64 %t6234, ptr %t6323
  %t6324 = getelementptr i64, ptr %t6319, i64 3
  store i64 %a0, ptr %t6324
  %t6325 = getelementptr i64, ptr %t6319, i64 4
  store i64 %a1, ptr %t6325
  %t6326 = getelementptr i64, ptr %t6319, i64 5
  store i64 %a2, ptr %t6326
  %t6327 = getelementptr i64, ptr %t6319, i64 6
  store i64 %t6321, ptr %t6327
  %t6328 = musttail call fastcc i64 @"scheme.base:code_1125"(i64 %t6321, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6328
}

define fastcc i64 @"scheme.base:code_1138"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6332 = icmp eq i64 %argc, 1
  br i1 %t6332, label %argok1459, label %arityerr1458
arityerr1458:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.426)
  unreachable
argok1459:
  %t6333 = and i64 %self, -8
  %t6334 = inttoptr i64 %t6333 to ptr
  %t6335 = getelementptr i64, ptr %t6334, i64 1
  %t6336 = load i64, ptr %t6335
  %t6337 = or i64 %a0, %t6336
  %t6338 = and i64 %t6337, 7
  %t6339 = icmp eq i64 %t6338, 0
  br i1 %t6339, label %fixfast1460, label %fixslow1461
fixfast1460:
  %t6340 = icmp eq i64 %a0, %t6336
  %t6341 = select i1 %t6340, i64 257, i64 1
  br label %fixmerge1462
fixslow1461:
  %t6342 = call i64 @rt_num_eq(i64 %a0, i64 %t6336)
  br label %fixmerge1462
fixmerge1462:
  %t6343 = phi i64 [ %t6341, %fixfast1460 ], [ %t6342, %fixslow1461 ]
  %t6344 = icmp ne i64 %t6343, 1
  br i1 %t6344, label %then1463, label %else1464
then1463:
  %t6345 = and i64 %self, -8
  %t6346 = inttoptr i64 %t6345 to ptr
  %t6347 = getelementptr i64, ptr %t6346, i64 2
  %t6348 = load i64, ptr %t6347
  ret i64 %t6348
else1464:
  %t6349 = and i64 %self, -8
  %t6350 = inttoptr i64 %t6349 to ptr
  %t6351 = getelementptr i64, ptr %t6350, i64 2
  %t6352 = load i64, ptr %t6351
  %t6353 = and i64 %self, -8
  %t6354 = inttoptr i64 %t6353 to ptr
  %t6355 = getelementptr i64, ptr %t6354, i64 3
  %t6356 = load i64, ptr %t6355
  %t6357 = or i64 %a0, %t6356
  %t6358 = and i64 %t6357, 7
  %t6359 = icmp eq i64 %t6358, 0
  br i1 %t6359, label %fixfast1465, label %fixslow1466
fixfast1465:
  %t6360 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t6356)
  %t6361 = extractvalue {i64, i1} %t6360, 0
  %t6362 = extractvalue {i64, i1} %t6360, 1
  br i1 %t6362, label %fixslow1466, label %fixmerge1467
fixslow1466:
  %t6363 = call i64 @rt_sub(i64 %a0, i64 %t6356)
  br label %fixmerge1467
fixmerge1467:
  %t6364 = phi i64 [ %t6361, %fixfast1465 ], [ %t6363, %fixslow1466 ]
  %t6365 = and i64 %self, -8
  %t6366 = inttoptr i64 %t6365 to ptr
  %t6367 = getelementptr i64, ptr %t6366, i64 4
  %t6368 = load i64, ptr %t6367
  %t6369 = call i64 @rt_bytevector_u8_ref(i64 %t6368, i64 %a0)
  %t6370 = call i64 @rt_bytevector_u8_set(i64 %t6352, i64 %t6364, i64 %t6369)
  %t6371 = or i64 %a0, 8
  %t6372 = and i64 %t6371, 7
  %t6373 = icmp eq i64 %t6372, 0
  br i1 %t6373, label %fixfast1468, label %fixslow1469
fixfast1468:
  %t6374 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6375 = extractvalue {i64, i1} %t6374, 0
  %t6376 = extractvalue {i64, i1} %t6374, 1
  br i1 %t6376, label %fixslow1469, label %fixmerge1470
fixslow1469:
  %t6377 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1470
fixmerge1470:
  %t6378 = phi i64 [ %t6375, %fixfast1468 ], [ %t6377, %fixslow1469 ]
  %t6379 = musttail call fastcc i64 @"scheme.base:code_1138"(i64 %self, i64 1, i64 %t6378, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6379
}

define fastcc i64 @"scheme.base:code:bytevector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t6380 = icmp sge i64 %argc, 1
  br i1 %t6380, label %argok1472, label %arityerr1471
arityerr1471:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.428)
  unreachable
argok1472:
  %t6381 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t6381
  %t6382 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t6382
  %t6383 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t6383
  %t6384 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t6384
  %t6385 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t6385
  %t6386 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t6386
  %t6387 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t6387
  %t6388 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t6388
  %t6389 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t6390 = call i64 @rt_bytevector_length(i64 %a0)
  %t6391 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6391)
  %t6392 = and i64 %t6391, -8
  %t6393 = inttoptr i64 %t6392 to ptr
  %t6394 = load i64, ptr %t6393
  %t6395 = inttoptr i64 %t6394 to ptr
  %t6396 = call fastcc i64%t6395(i64 %t6391, i64 1, i64 %t6389, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6397 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6397)
  %t6398 = and i64 %t6397, -8
  %t6399 = inttoptr i64 %t6398 to ptr
  %t6400 = load i64, ptr %t6399
  %t6401 = inttoptr i64 %t6400 to ptr
  %t6402 = call fastcc i64%t6401(i64 %t6397, i64 2, i64 %t6389, i64 %t6390, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6403 = load i64, ptr @.sym.slot.430
  %t6404 = icmp eq i64 %t6403, 0
  br i1 %t6404, label %intern1473, label %interned1474
intern1473:
  %t6405 = call i64 @rt_intern(ptr @.str.sym.429)
  store i64 %t6405, ptr @.sym.slot.430
  br label %interned1474
interned1474:
  %t6406 = phi i64 [ %t6403, %argok1472 ], [ %t6405, %intern1473 ]
  %t6407 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6407)
  %t6408 = and i64 %t6407, -8
  %t6409 = inttoptr i64 %t6408 to ptr
  %t6410 = load i64, ptr %t6409
  %t6411 = inttoptr i64 %t6410 to ptr
  %t6412 = call fastcc i64%t6411(i64 %t6407, i64 4, i64 %t6406, i64 %t6396, i64 %t6402, i64 %t6390, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6413 = or i64 %t6402, %t6396
  %t6414 = and i64 %t6413, 7
  %t6415 = icmp eq i64 %t6414, 0
  br i1 %t6415, label %fixfast1475, label %fixslow1476
fixfast1475:
  %t6416 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6402, i64 %t6396)
  %t6417 = extractvalue {i64, i1} %t6416, 0
  %t6418 = extractvalue {i64, i1} %t6416, 1
  br i1 %t6418, label %fixslow1476, label %fixmerge1477
fixslow1476:
  %t6419 = call i64 @rt_sub(i64 %t6402, i64 %t6396)
  br label %fixmerge1477
fixmerge1477:
  %t6420 = phi i64 [ %t6417, %fixfast1475 ], [ %t6419, %fixslow1476 ]
  %t6421 = call i64 @rt_make_bytevector(i64 %t6420, i64 0)
  %t6422 = call ptr @rt_alloc_words(i64 6)
  %t6423 = ptrtoint ptr %t6422 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1138" to i64), ptr %t6422
  %t6424 = or i64 %t6423, 4
  %t6425 = getelementptr i64, ptr %t6422, i64 1
  store i64 %t6402, ptr %t6425
  %t6426 = getelementptr i64, ptr %t6422, i64 2
  store i64 %t6421, ptr %t6426
  %t6427 = getelementptr i64, ptr %t6422, i64 3
  store i64 %t6396, ptr %t6427
  %t6428 = getelementptr i64, ptr %t6422, i64 4
  store i64 %a0, ptr %t6428
  %t6429 = getelementptr i64, ptr %t6422, i64 5
  store i64 %t6424, ptr %t6429
  %t6430 = musttail call fastcc i64 @"scheme.base:code_1138"(i64 %t6424, i64 1, i64 %t6396, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6430
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6431 = call i64 @rt_bytevector_length(i64 %a0)
  %t6432 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6432)
  %t6433 = and i64 %t6432, -8
  %t6434 = inttoptr i64 %t6433 to ptr
  %t6435 = load i64, ptr %t6434
  %t6436 = inttoptr i64 %t6435 to ptr
  %t6437 = call fastcc i64%t6436(i64 %t6432, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6438 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6438)
  %t6439 = and i64 %t6438, -8
  %t6440 = inttoptr i64 %t6439 to ptr
  %t6441 = load i64, ptr %t6440
  %t6442 = inttoptr i64 %t6441 to ptr
  %t6443 = call fastcc i64%t6442(i64 %t6438, i64 2, i64 2, i64 %t6431, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6444 = load i64, ptr @.sym.slot.430
  %t6445 = icmp eq i64 %t6444, 0
  br i1 %t6445, label %intern1478, label %interned1479
intern1478:
  %t6446 = call i64 @rt_intern(ptr @.str.sym.429)
  store i64 %t6446, ptr @.sym.slot.430
  br label %interned1479
interned1479:
  %t6447 = phi i64 [ %t6444, %entry ], [ %t6446, %intern1478 ]
  %t6448 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6448)
  %t6449 = and i64 %t6448, -8
  %t6450 = inttoptr i64 %t6449 to ptr
  %t6451 = load i64, ptr %t6450
  %t6452 = inttoptr i64 %t6451 to ptr
  %t6453 = call fastcc i64%t6452(i64 %t6448, i64 4, i64 %t6447, i64 %t6437, i64 %t6443, i64 %t6431, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6454 = or i64 %t6443, %t6437
  %t6455 = and i64 %t6454, 7
  %t6456 = icmp eq i64 %t6455, 0
  br i1 %t6456, label %fixfast1480, label %fixslow1481
fixfast1480:
  %t6457 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6443, i64 %t6437)
  %t6458 = extractvalue {i64, i1} %t6457, 0
  %t6459 = extractvalue {i64, i1} %t6457, 1
  br i1 %t6459, label %fixslow1481, label %fixmerge1482
fixslow1481:
  %t6460 = call i64 @rt_sub(i64 %t6443, i64 %t6437)
  br label %fixmerge1482
fixmerge1482:
  %t6461 = phi i64 [ %t6458, %fixfast1480 ], [ %t6460, %fixslow1481 ]
  %t6462 = call i64 @rt_make_bytevector(i64 %t6461, i64 0)
  %t6463 = call ptr @rt_alloc_words(i64 6)
  %t6464 = ptrtoint ptr %t6463 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1138" to i64), ptr %t6463
  %t6465 = or i64 %t6464, 4
  %t6466 = getelementptr i64, ptr %t6463, i64 1
  store i64 %t6443, ptr %t6466
  %t6467 = getelementptr i64, ptr %t6463, i64 2
  store i64 %t6462, ptr %t6467
  %t6468 = getelementptr i64, ptr %t6463, i64 3
  store i64 %t6437, ptr %t6468
  %t6469 = getelementptr i64, ptr %t6463, i64 4
  store i64 %a0, ptr %t6469
  %t6470 = getelementptr i64, ptr %t6463, i64 5
  store i64 %t6465, ptr %t6470
  %t6471 = musttail call fastcc i64 @"scheme.base:code_1138"(i64 %t6465, i64 1, i64 %t6437, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6471
}

define fastcc i64 @"scheme.base:code_1158"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6475 = icmp eq i64 %argc, 1
  br i1 %t6475, label %argok1484, label %arityerr1483
arityerr1483:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.432)
  unreachable
argok1484:
  %t6476 = or i64 %a0, 0
  %t6477 = and i64 %t6476, 7
  %t6478 = icmp eq i64 %t6477, 0
  br i1 %t6478, label %fixfast1485, label %fixslow1486
fixfast1485:
  %t6479 = icmp slt i64 %a0, 0
  %t6480 = select i1 %t6479, i64 257, i64 1
  br label %fixmerge1487
fixslow1486:
  %t6481 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1487
fixmerge1487:
  %t6482 = phi i64 [ %t6480, %fixfast1485 ], [ %t6481, %fixslow1486 ]
  %t6483 = icmp ne i64 %t6482, 1
  br i1 %t6483, label %then1488, label %else1489
then1488:
  %t6484 = load i64, ptr @"emit.internal:void"
  %t6485 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t6484, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6485
else1489:
  %t6486 = and i64 %self, -8
  %t6487 = inttoptr i64 %t6486 to ptr
  %t6488 = getelementptr i64, ptr %t6487, i64 1
  %t6489 = load i64, ptr %t6488
  %t6490 = and i64 %self, -8
  %t6491 = inttoptr i64 %t6490 to ptr
  %t6492 = getelementptr i64, ptr %t6491, i64 2
  %t6493 = load i64, ptr %t6492
  %t6494 = or i64 %t6493, %a0
  %t6495 = and i64 %t6494, 7
  %t6496 = icmp eq i64 %t6495, 0
  br i1 %t6496, label %fixfast1490, label %fixslow1491
fixfast1490:
  %t6497 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6493, i64 %a0)
  %t6498 = extractvalue {i64, i1} %t6497, 0
  %t6499 = extractvalue {i64, i1} %t6497, 1
  br i1 %t6499, label %fixslow1491, label %fixmerge1492
fixslow1491:
  %t6500 = call i64 @rt_add(i64 %t6493, i64 %a0)
  br label %fixmerge1492
fixmerge1492:
  %t6501 = phi i64 [ %t6498, %fixfast1490 ], [ %t6500, %fixslow1491 ]
  %t6502 = and i64 %self, -8
  %t6503 = inttoptr i64 %t6502 to ptr
  %t6504 = getelementptr i64, ptr %t6503, i64 3
  %t6505 = load i64, ptr %t6504
  %t6506 = and i64 %self, -8
  %t6507 = inttoptr i64 %t6506 to ptr
  %t6508 = getelementptr i64, ptr %t6507, i64 4
  %t6509 = load i64, ptr %t6508
  %t6510 = or i64 %t6509, %a0
  %t6511 = and i64 %t6510, 7
  %t6512 = icmp eq i64 %t6511, 0
  br i1 %t6512, label %fixfast1493, label %fixslow1494
fixfast1493:
  %t6513 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6509, i64 %a0)
  %t6514 = extractvalue {i64, i1} %t6513, 0
  %t6515 = extractvalue {i64, i1} %t6513, 1
  br i1 %t6515, label %fixslow1494, label %fixmerge1495
fixslow1494:
  %t6516 = call i64 @rt_add(i64 %t6509, i64 %a0)
  br label %fixmerge1495
fixmerge1495:
  %t6517 = phi i64 [ %t6514, %fixfast1493 ], [ %t6516, %fixslow1494 ]
  %t6518 = call i64 @rt_bytevector_u8_ref(i64 %t6505, i64 %t6517)
  %t6519 = call i64 @rt_bytevector_u8_set(i64 %t6489, i64 %t6501, i64 %t6518)
  %t6520 = or i64 %a0, 8
  %t6521 = and i64 %t6520, 7
  %t6522 = icmp eq i64 %t6521, 0
  br i1 %t6522, label %fixfast1496, label %fixslow1497
fixfast1496:
  %t6523 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t6524 = extractvalue {i64, i1} %t6523, 0
  %t6525 = extractvalue {i64, i1} %t6523, 1
  br i1 %t6525, label %fixslow1497, label %fixmerge1498
fixslow1497:
  %t6526 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1498
fixmerge1498:
  %t6527 = phi i64 [ %t6524, %fixfast1496 ], [ %t6526, %fixslow1497 ]
  %t6528 = musttail call fastcc i64 @"scheme.base:code_1158"(i64 %self, i64 1, i64 %t6527, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6528
}

define fastcc i64 @"scheme.base:code_1160"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6529 = icmp eq i64 %argc, 1
  br i1 %t6529, label %argok1500, label %arityerr1499
arityerr1499:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.434)
  unreachable
argok1500:
  %t6530 = and i64 %self, -8
  %t6531 = inttoptr i64 %t6530 to ptr
  %t6532 = getelementptr i64, ptr %t6531, i64 1
  %t6533 = load i64, ptr %t6532
  %t6534 = and i64 %self, -8
  %t6535 = inttoptr i64 %t6534 to ptr
  %t6536 = getelementptr i64, ptr %t6535, i64 2
  %t6537 = load i64, ptr %t6536
  %t6538 = or i64 %t6533, %t6537
  %t6539 = and i64 %t6538, 7
  %t6540 = icmp eq i64 %t6539, 0
  br i1 %t6540, label %fixfast1501, label %fixslow1502
fixfast1501:
  %t6541 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6533, i64 %t6537)
  %t6542 = extractvalue {i64, i1} %t6541, 0
  %t6543 = extractvalue {i64, i1} %t6541, 1
  br i1 %t6543, label %fixslow1502, label %fixmerge1503
fixslow1502:
  %t6544 = call i64 @rt_sub(i64 %t6533, i64 %t6537)
  br label %fixmerge1503
fixmerge1503:
  %t6545 = phi i64 [ %t6542, %fixfast1501 ], [ %t6544, %fixslow1502 ]
  %t6546 = or i64 %a0, %t6545
  %t6547 = and i64 %t6546, 7
  %t6548 = icmp eq i64 %t6547, 0
  br i1 %t6548, label %fixfast1504, label %fixslow1505
fixfast1504:
  %t6549 = icmp eq i64 %a0, %t6545
  %t6550 = select i1 %t6549, i64 257, i64 1
  br label %fixmerge1506
fixslow1505:
  %t6551 = call i64 @rt_num_eq(i64 %a0, i64 %t6545)
  br label %fixmerge1506
fixmerge1506:
  %t6552 = phi i64 [ %t6550, %fixfast1504 ], [ %t6551, %fixslow1505 ]
  %t6553 = icmp ne i64 %t6552, 1
  br i1 %t6553, label %then1507, label %else1508
then1507:
  %t6554 = load i64, ptr @"emit.internal:void"
  %t6555 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t6554, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6555
else1508:
  %t6556 = and i64 %self, -8
  %t6557 = inttoptr i64 %t6556 to ptr
  %t6558 = getelementptr i64, ptr %t6557, i64 3
  %t6559 = load i64, ptr %t6558
  %t6560 = and i64 %self, -8
  %t6561 = inttoptr i64 %t6560 to ptr
  %t6562 = getelementptr i64, ptr %t6561, i64 4
  %t6563 = load i64, ptr %t6562
  %t6564 = or i64 %t6563, %a0
  %t6565 = and i64 %t6564, 7
  %t6566 = icmp eq i64 %t6565, 0
  br i1 %t6566, label %fixfast1509, label %fixslow1510
fixfast1509:
  %t6567 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6563, i64 %a0)
  %t6568 = extractvalue {i64, i1} %t6567, 0
  %t6569 = extractvalue {i64, i1} %t6567, 1
  br i1 %t6569, label %fixslow1510, label %fixmerge1511
fixslow1510:
  %t6570 = call i64 @rt_add(i64 %t6563, i64 %a0)
  br label %fixmerge1511
fixmerge1511:
  %t6571 = phi i64 [ %t6568, %fixfast1509 ], [ %t6570, %fixslow1510 ]
  %t6572 = and i64 %self, -8
  %t6573 = inttoptr i64 %t6572 to ptr
  %t6574 = getelementptr i64, ptr %t6573, i64 5
  %t6575 = load i64, ptr %t6574
  %t6576 = and i64 %self, -8
  %t6577 = inttoptr i64 %t6576 to ptr
  %t6578 = getelementptr i64, ptr %t6577, i64 2
  %t6579 = load i64, ptr %t6578
  %t6580 = or i64 %t6579, %a0
  %t6581 = and i64 %t6580, 7
  %t6582 = icmp eq i64 %t6581, 0
  br i1 %t6582, label %fixfast1512, label %fixslow1513
fixfast1512:
  %t6583 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6579, i64 %a0)
  %t6584 = extractvalue {i64, i1} %t6583, 0
  %t6585 = extractvalue {i64, i1} %t6583, 1
  br i1 %t6585, label %fixslow1513, label %fixmerge1514
fixslow1513:
  %t6586 = call i64 @rt_add(i64 %t6579, i64 %a0)
  br label %fixmerge1514
fixmerge1514:
  %t6587 = phi i64 [ %t6584, %fixfast1512 ], [ %t6586, %fixslow1513 ]
  %t6588 = call i64 @rt_bytevector_u8_ref(i64 %t6575, i64 %t6587)
  %t6589 = call i64 @rt_bytevector_u8_set(i64 %t6559, i64 %t6571, i64 %t6588)
  %t6590 = or i64 %a0, 8
  %t6591 = and i64 %t6590, 7
  %t6592 = icmp eq i64 %t6591, 0
  br i1 %t6592, label %fixfast1515, label %fixslow1516
fixfast1515:
  %t6593 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6594 = extractvalue {i64, i1} %t6593, 0
  %t6595 = extractvalue {i64, i1} %t6593, 1
  br i1 %t6595, label %fixslow1516, label %fixmerge1517
fixslow1516:
  %t6596 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1517
fixmerge1517:
  %t6597 = phi i64 [ %t6594, %fixfast1515 ], [ %t6596, %fixslow1516 ]
  %t6598 = musttail call fastcc i64 @"scheme.base:code_1160"(i64 %self, i64 1, i64 %t6597, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6598
}

define fastcc i64 @"scheme.base:code:bytevector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t6599 = icmp sge i64 %argc, 3
  br i1 %t6599, label %argok1519, label %arityerr1518
arityerr1518:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.436)
  unreachable
argok1519:
  %t6600 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t6600
  %t6601 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t6601
  %t6602 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t6602
  %t6603 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t6603
  %t6604 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t6604
  %t6605 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t6605
  %t6606 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t6606
  %t6607 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t6607
  %t6608 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %restspill, ptr %overflow)
  %t6609 = call i64 @rt_bytevector_length(i64 %a2)
  %t6610 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6610)
  %t6611 = and i64 %t6610, -8
  %t6612 = inttoptr i64 %t6611 to ptr
  %t6613 = load i64, ptr %t6612
  %t6614 = inttoptr i64 %t6613 to ptr
  %t6615 = call fastcc i64%t6614(i64 %t6610, i64 1, i64 %t6608, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6616 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6616)
  %t6617 = and i64 %t6616, -8
  %t6618 = inttoptr i64 %t6617 to ptr
  %t6619 = load i64, ptr %t6618
  %t6620 = inttoptr i64 %t6619 to ptr
  %t6621 = call fastcc i64%t6620(i64 %t6616, i64 2, i64 %t6608, i64 %t6609, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6622 = load i64, ptr @.sym.slot.438
  %t6623 = icmp eq i64 %t6622, 0
  br i1 %t6623, label %intern1520, label %interned1521
intern1520:
  %t6624 = call i64 @rt_intern(ptr @.str.sym.437)
  store i64 %t6624, ptr @.sym.slot.438
  br label %interned1521
interned1521:
  %t6625 = phi i64 [ %t6622, %argok1519 ], [ %t6624, %intern1520 ]
  %t6626 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6626)
  %t6627 = and i64 %t6626, -8
  %t6628 = inttoptr i64 %t6627 to ptr
  %t6629 = load i64, ptr %t6628
  %t6630 = inttoptr i64 %t6629 to ptr
  %t6631 = call fastcc i64%t6630(i64 %t6626, i64 4, i64 %t6625, i64 %t6615, i64 %t6621, i64 %t6609, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6632 = load i64, ptr @.sym.slot.438
  %t6633 = icmp eq i64 %t6632, 0
  br i1 %t6633, label %intern1522, label %interned1523
intern1522:
  %t6634 = call i64 @rt_intern(ptr @.str.sym.437)
  store i64 %t6634, ptr @.sym.slot.438
  br label %interned1523
interned1523:
  %t6635 = phi i64 [ %t6632, %interned1521 ], [ %t6634, %intern1522 ]
  %t6636 = or i64 %t6621, %t6615
  %t6637 = and i64 %t6636, 7
  %t6638 = icmp eq i64 %t6637, 0
  br i1 %t6638, label %fixfast1524, label %fixslow1525
fixfast1524:
  %t6639 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6621, i64 %t6615)
  %t6640 = extractvalue {i64, i1} %t6639, 0
  %t6641 = extractvalue {i64, i1} %t6639, 1
  br i1 %t6641, label %fixslow1525, label %fixmerge1526
fixslow1525:
  %t6642 = call i64 @rt_sub(i64 %t6621, i64 %t6615)
  br label %fixmerge1526
fixmerge1526:
  %t6643 = phi i64 [ %t6640, %fixfast1524 ], [ %t6642, %fixslow1525 ]
  %t6644 = or i64 %a1, %t6643
  %t6645 = and i64 %t6644, 7
  %t6646 = icmp eq i64 %t6645, 0
  br i1 %t6646, label %fixfast1527, label %fixslow1528
fixfast1527:
  %t6647 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6643)
  %t6648 = extractvalue {i64, i1} %t6647, 0
  %t6649 = extractvalue {i64, i1} %t6647, 1
  br i1 %t6649, label %fixslow1528, label %fixmerge1529
fixslow1528:
  %t6650 = call i64 @rt_add(i64 %a1, i64 %t6643)
  br label %fixmerge1529
fixmerge1529:
  %t6651 = phi i64 [ %t6648, %fixfast1527 ], [ %t6650, %fixslow1528 ]
  %t6652 = call i64 @rt_bytevector_length(i64 %a0)
  %t6653 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6653)
  %t6654 = and i64 %t6653, -8
  %t6655 = inttoptr i64 %t6654 to ptr
  %t6656 = load i64, ptr %t6655
  %t6657 = inttoptr i64 %t6656 to ptr
  %t6658 = call fastcc i64%t6657(i64 %t6653, i64 4, i64 %t6635, i64 %a1, i64 %t6651, i64 %t6652, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6659 = ptrtoint ptr @.str.obj.440 to i64
  %t6660 = or i64 %t6659, 7
  %t6661 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t6661)
  %t6662 = and i64 %t6661, -8
  %t6663 = inttoptr i64 %t6662 to ptr
  %t6664 = load i64, ptr %t6663
  %t6665 = inttoptr i64 %t6664 to ptr
  %t6666 = call fastcc i64%t6665(i64 %t6661, i64 4, i64 %t6660, i64 %a0, i64 %t6615, i64 %t6621, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6667 = or i64 %t6615, %a1
  %t6668 = and i64 %t6667, 7
  %t6669 = icmp eq i64 %t6668, 0
  br i1 %t6669, label %fixfast1530, label %fixslow1531
fixfast1530:
  %t6670 = icmp slt i64 %t6615, %a1
  %t6671 = select i1 %t6670, i64 257, i64 1
  br label %fixmerge1532
fixslow1531:
  %t6672 = call i64 @rt_lt(i64 %t6615, i64 %a1)
  br label %fixmerge1532
fixmerge1532:
  %t6673 = phi i64 [ %t6671, %fixfast1530 ], [ %t6672, %fixslow1531 ]
  %t6674 = icmp ne i64 %t6673, 1
  br i1 %t6674, label %then1533, label %else1534
then1533:
  %t6675 = call ptr @rt_alloc_words(i64 6)
  %t6676 = ptrtoint ptr %t6675 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1158" to i64), ptr %t6675
  %t6677 = or i64 %t6676, 4
  %t6678 = getelementptr i64, ptr %t6675, i64 1
  store i64 %a0, ptr %t6678
  %t6679 = getelementptr i64, ptr %t6675, i64 2
  store i64 %a1, ptr %t6679
  %t6680 = getelementptr i64, ptr %t6675, i64 3
  store i64 %a2, ptr %t6680
  %t6681 = getelementptr i64, ptr %t6675, i64 4
  store i64 %t6615, ptr %t6681
  %t6682 = getelementptr i64, ptr %t6675, i64 5
  store i64 %t6677, ptr %t6682
  %t6683 = or i64 %t6621, %t6615
  %t6684 = and i64 %t6683, 7
  %t6685 = icmp eq i64 %t6684, 0
  br i1 %t6685, label %fixfast1535, label %fixslow1536
fixfast1535:
  %t6686 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6621, i64 %t6615)
  %t6687 = extractvalue {i64, i1} %t6686, 0
  %t6688 = extractvalue {i64, i1} %t6686, 1
  br i1 %t6688, label %fixslow1536, label %fixmerge1537
fixslow1536:
  %t6689 = call i64 @rt_sub(i64 %t6621, i64 %t6615)
  br label %fixmerge1537
fixmerge1537:
  %t6690 = phi i64 [ %t6687, %fixfast1535 ], [ %t6689, %fixslow1536 ]
  %t6691 = or i64 %t6690, 8
  %t6692 = and i64 %t6691, 7
  %t6693 = icmp eq i64 %t6692, 0
  br i1 %t6693, label %fixfast1538, label %fixslow1539
fixfast1538:
  %t6694 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6690, i64 8)
  %t6695 = extractvalue {i64, i1} %t6694, 0
  %t6696 = extractvalue {i64, i1} %t6694, 1
  br i1 %t6696, label %fixslow1539, label %fixmerge1540
fixslow1539:
  %t6697 = call i64 @rt_sub(i64 %t6690, i64 8)
  br label %fixmerge1540
fixmerge1540:
  %t6698 = phi i64 [ %t6695, %fixfast1538 ], [ %t6697, %fixslow1539 ]
  %t6699 = musttail call fastcc i64 @"scheme.base:code_1158"(i64 %t6677, i64 1, i64 %t6698, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6699
else1534:
  %t6700 = call ptr @rt_alloc_words(i64 7)
  %t6701 = ptrtoint ptr %t6700 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1160" to i64), ptr %t6700
  %t6702 = or i64 %t6701, 4
  %t6703 = getelementptr i64, ptr %t6700, i64 1
  store i64 %t6621, ptr %t6703
  %t6704 = getelementptr i64, ptr %t6700, i64 2
  store i64 %t6615, ptr %t6704
  %t6705 = getelementptr i64, ptr %t6700, i64 3
  store i64 %a0, ptr %t6705
  %t6706 = getelementptr i64, ptr %t6700, i64 4
  store i64 %a1, ptr %t6706
  %t6707 = getelementptr i64, ptr %t6700, i64 5
  store i64 %a2, ptr %t6707
  %t6708 = getelementptr i64, ptr %t6700, i64 6
  store i64 %t6702, ptr %t6708
  %t6709 = musttail call fastcc i64 @"scheme.base:code_1160"(i64 %t6702, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6709
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6710 = call i64 @rt_bytevector_length(i64 %a2)
  %t6711 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6711)
  %t6712 = and i64 %t6711, -8
  %t6713 = inttoptr i64 %t6712 to ptr
  %t6714 = load i64, ptr %t6713
  %t6715 = inttoptr i64 %t6714 to ptr
  %t6716 = call fastcc i64%t6715(i64 %t6711, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6717 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6717)
  %t6718 = and i64 %t6717, -8
  %t6719 = inttoptr i64 %t6718 to ptr
  %t6720 = load i64, ptr %t6719
  %t6721 = inttoptr i64 %t6720 to ptr
  %t6722 = call fastcc i64%t6721(i64 %t6717, i64 2, i64 2, i64 %t6710, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6723 = load i64, ptr @.sym.slot.438
  %t6724 = icmp eq i64 %t6723, 0
  br i1 %t6724, label %intern1541, label %interned1542
intern1541:
  %t6725 = call i64 @rt_intern(ptr @.str.sym.437)
  store i64 %t6725, ptr @.sym.slot.438
  br label %interned1542
interned1542:
  %t6726 = phi i64 [ %t6723, %entry ], [ %t6725, %intern1541 ]
  %t6727 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6727)
  %t6728 = and i64 %t6727, -8
  %t6729 = inttoptr i64 %t6728 to ptr
  %t6730 = load i64, ptr %t6729
  %t6731 = inttoptr i64 %t6730 to ptr
  %t6732 = call fastcc i64%t6731(i64 %t6727, i64 4, i64 %t6726, i64 %t6716, i64 %t6722, i64 %t6710, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6733 = load i64, ptr @.sym.slot.438
  %t6734 = icmp eq i64 %t6733, 0
  br i1 %t6734, label %intern1543, label %interned1544
intern1543:
  %t6735 = call i64 @rt_intern(ptr @.str.sym.437)
  store i64 %t6735, ptr @.sym.slot.438
  br label %interned1544
interned1544:
  %t6736 = phi i64 [ %t6733, %interned1542 ], [ %t6735, %intern1543 ]
  %t6737 = or i64 %t6722, %t6716
  %t6738 = and i64 %t6737, 7
  %t6739 = icmp eq i64 %t6738, 0
  br i1 %t6739, label %fixfast1545, label %fixslow1546
fixfast1545:
  %t6740 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6722, i64 %t6716)
  %t6741 = extractvalue {i64, i1} %t6740, 0
  %t6742 = extractvalue {i64, i1} %t6740, 1
  br i1 %t6742, label %fixslow1546, label %fixmerge1547
fixslow1546:
  %t6743 = call i64 @rt_sub(i64 %t6722, i64 %t6716)
  br label %fixmerge1547
fixmerge1547:
  %t6744 = phi i64 [ %t6741, %fixfast1545 ], [ %t6743, %fixslow1546 ]
  %t6745 = or i64 %a1, %t6744
  %t6746 = and i64 %t6745, 7
  %t6747 = icmp eq i64 %t6746, 0
  br i1 %t6747, label %fixfast1548, label %fixslow1549
fixfast1548:
  %t6748 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6744)
  %t6749 = extractvalue {i64, i1} %t6748, 0
  %t6750 = extractvalue {i64, i1} %t6748, 1
  br i1 %t6750, label %fixslow1549, label %fixmerge1550
fixslow1549:
  %t6751 = call i64 @rt_add(i64 %a1, i64 %t6744)
  br label %fixmerge1550
fixmerge1550:
  %t6752 = phi i64 [ %t6749, %fixfast1548 ], [ %t6751, %fixslow1549 ]
  %t6753 = call i64 @rt_bytevector_length(i64 %a0)
  %t6754 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6754)
  %t6755 = and i64 %t6754, -8
  %t6756 = inttoptr i64 %t6755 to ptr
  %t6757 = load i64, ptr %t6756
  %t6758 = inttoptr i64 %t6757 to ptr
  %t6759 = call fastcc i64%t6758(i64 %t6754, i64 4, i64 %t6736, i64 %a1, i64 %t6752, i64 %t6753, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6760 = ptrtoint ptr @.str.obj.440 to i64
  %t6761 = or i64 %t6760, 7
  %t6762 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t6762)
  %t6763 = and i64 %t6762, -8
  %t6764 = inttoptr i64 %t6763 to ptr
  %t6765 = load i64, ptr %t6764
  %t6766 = inttoptr i64 %t6765 to ptr
  %t6767 = call fastcc i64%t6766(i64 %t6762, i64 4, i64 %t6761, i64 %a0, i64 %t6716, i64 %t6722, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6768 = or i64 %t6716, %a1
  %t6769 = and i64 %t6768, 7
  %t6770 = icmp eq i64 %t6769, 0
  br i1 %t6770, label %fixfast1551, label %fixslow1552
fixfast1551:
  %t6771 = icmp slt i64 %t6716, %a1
  %t6772 = select i1 %t6771, i64 257, i64 1
  br label %fixmerge1553
fixslow1552:
  %t6773 = call i64 @rt_lt(i64 %t6716, i64 %a1)
  br label %fixmerge1553
fixmerge1553:
  %t6774 = phi i64 [ %t6772, %fixfast1551 ], [ %t6773, %fixslow1552 ]
  %t6775 = icmp ne i64 %t6774, 1
  br i1 %t6775, label %then1554, label %else1555
then1554:
  %t6776 = call ptr @rt_alloc_words(i64 6)
  %t6777 = ptrtoint ptr %t6776 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1158" to i64), ptr %t6776
  %t6778 = or i64 %t6777, 4
  %t6779 = getelementptr i64, ptr %t6776, i64 1
  store i64 %a0, ptr %t6779
  %t6780 = getelementptr i64, ptr %t6776, i64 2
  store i64 %a1, ptr %t6780
  %t6781 = getelementptr i64, ptr %t6776, i64 3
  store i64 %a2, ptr %t6781
  %t6782 = getelementptr i64, ptr %t6776, i64 4
  store i64 %t6716, ptr %t6782
  %t6783 = getelementptr i64, ptr %t6776, i64 5
  store i64 %t6778, ptr %t6783
  %t6784 = or i64 %t6722, %t6716
  %t6785 = and i64 %t6784, 7
  %t6786 = icmp eq i64 %t6785, 0
  br i1 %t6786, label %fixfast1556, label %fixslow1557
fixfast1556:
  %t6787 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6722, i64 %t6716)
  %t6788 = extractvalue {i64, i1} %t6787, 0
  %t6789 = extractvalue {i64, i1} %t6787, 1
  br i1 %t6789, label %fixslow1557, label %fixmerge1558
fixslow1557:
  %t6790 = call i64 @rt_sub(i64 %t6722, i64 %t6716)
  br label %fixmerge1558
fixmerge1558:
  %t6791 = phi i64 [ %t6788, %fixfast1556 ], [ %t6790, %fixslow1557 ]
  %t6792 = or i64 %t6791, 8
  %t6793 = and i64 %t6792, 7
  %t6794 = icmp eq i64 %t6793, 0
  br i1 %t6794, label %fixfast1559, label %fixslow1560
fixfast1559:
  %t6795 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6791, i64 8)
  %t6796 = extractvalue {i64, i1} %t6795, 0
  %t6797 = extractvalue {i64, i1} %t6795, 1
  br i1 %t6797, label %fixslow1560, label %fixmerge1561
fixslow1560:
  %t6798 = call i64 @rt_sub(i64 %t6791, i64 8)
  br label %fixmerge1561
fixmerge1561:
  %t6799 = phi i64 [ %t6796, %fixfast1559 ], [ %t6798, %fixslow1560 ]
  %t6800 = musttail call fastcc i64 @"scheme.base:code_1158"(i64 %t6778, i64 1, i64 %t6799, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6800
else1555:
  %t6801 = call ptr @rt_alloc_words(i64 7)
  %t6802 = ptrtoint ptr %t6801 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1160" to i64), ptr %t6801
  %t6803 = or i64 %t6802, 4
  %t6804 = getelementptr i64, ptr %t6801, i64 1
  store i64 %t6722, ptr %t6804
  %t6805 = getelementptr i64, ptr %t6801, i64 2
  store i64 %t6716, ptr %t6805
  %t6806 = getelementptr i64, ptr %t6801, i64 3
  store i64 %a0, ptr %t6806
  %t6807 = getelementptr i64, ptr %t6801, i64 4
  store i64 %a1, ptr %t6807
  %t6808 = getelementptr i64, ptr %t6801, i64 5
  store i64 %a2, ptr %t6808
  %t6809 = getelementptr i64, ptr %t6801, i64 6
  store i64 %t6803, ptr %t6809
  %t6810 = musttail call fastcc i64 @"scheme.base:code_1160"(i64 %t6803, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6810
}

define fastcc i64 @"scheme.base:code_1176"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6814 = icmp eq i64 %argc, 1
  br i1 %t6814, label %argok1563, label %arityerr1562
arityerr1562:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.442)
  unreachable
argok1563:
  %t6815 = and i64 %self, -8
  %t6816 = inttoptr i64 %t6815 to ptr
  %t6817 = getelementptr i64, ptr %t6816, i64 1
  %t6818 = load i64, ptr %t6817
  %t6819 = or i64 %a0, %t6818
  %t6820 = and i64 %t6819, 7
  %t6821 = icmp eq i64 %t6820, 0
  br i1 %t6821, label %fixfast1564, label %fixslow1565
fixfast1564:
  %t6822 = icmp eq i64 %a0, %t6818
  %t6823 = select i1 %t6822, i64 257, i64 1
  br label %fixmerge1566
fixslow1565:
  %t6824 = call i64 @rt_num_eq(i64 %a0, i64 %t6818)
  br label %fixmerge1566
fixmerge1566:
  %t6825 = phi i64 [ %t6823, %fixfast1564 ], [ %t6824, %fixslow1565 ]
  %t6826 = icmp ne i64 %t6825, 1
  br i1 %t6826, label %then1567, label %else1568
then1567:
  %t6827 = and i64 %self, -8
  %t6828 = inttoptr i64 %t6827 to ptr
  %t6829 = getelementptr i64, ptr %t6828, i64 3
  %t6830 = load i64, ptr %t6829
  %t6831 = call i64 @rt_cdr(i64 %t6830)
  %t6832 = and i64 %self, -8
  %t6833 = inttoptr i64 %t6832 to ptr
  %t6834 = getelementptr i64, ptr %t6833, i64 4
  %t6835 = load i64, ptr %t6834
  %t6836 = and i64 %self, -8
  %t6837 = inttoptr i64 %t6836 to ptr
  %t6838 = getelementptr i64, ptr %t6837, i64 1
  %t6839 = load i64, ptr %t6838
  %t6840 = or i64 %t6835, %t6839
  %t6841 = and i64 %t6840, 7
  %t6842 = icmp eq i64 %t6841, 0
  br i1 %t6842, label %fixfast1569, label %fixslow1570
fixfast1569:
  %t6843 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6835, i64 %t6839)
  %t6844 = extractvalue {i64, i1} %t6843, 0
  %t6845 = extractvalue {i64, i1} %t6843, 1
  br i1 %t6845, label %fixslow1570, label %fixmerge1571
fixslow1570:
  %t6846 = call i64 @rt_add(i64 %t6835, i64 %t6839)
  br label %fixmerge1571
fixmerge1571:
  %t6847 = phi i64 [ %t6844, %fixfast1569 ], [ %t6846, %fixslow1570 ]
  %t6848 = and i64 %self, -8
  %t6849 = inttoptr i64 %t6848 to ptr
  %t6850 = getelementptr i64, ptr %t6849, i64 2
  %t6851 = load i64, ptr %t6850
  %t6852 = musttail call fastcc i64 @"scheme.base:code_1174"(i64 %t6851, i64 2, i64 %t6831, i64 %t6847, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6852
else1568:
  %t6853 = and i64 %self, -8
  %t6854 = inttoptr i64 %t6853 to ptr
  %t6855 = getelementptr i64, ptr %t6854, i64 5
  %t6856 = load i64, ptr %t6855
  %t6857 = and i64 %self, -8
  %t6858 = inttoptr i64 %t6857 to ptr
  %t6859 = getelementptr i64, ptr %t6858, i64 4
  %t6860 = load i64, ptr %t6859
  %t6861 = or i64 %t6860, %a0
  %t6862 = and i64 %t6861, 7
  %t6863 = icmp eq i64 %t6862, 0
  br i1 %t6863, label %fixfast1572, label %fixslow1573
fixfast1572:
  %t6864 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6860, i64 %a0)
  %t6865 = extractvalue {i64, i1} %t6864, 0
  %t6866 = extractvalue {i64, i1} %t6864, 1
  br i1 %t6866, label %fixslow1573, label %fixmerge1574
fixslow1573:
  %t6867 = call i64 @rt_add(i64 %t6860, i64 %a0)
  br label %fixmerge1574
fixmerge1574:
  %t6868 = phi i64 [ %t6865, %fixfast1572 ], [ %t6867, %fixslow1573 ]
  %t6869 = and i64 %self, -8
  %t6870 = inttoptr i64 %t6869 to ptr
  %t6871 = getelementptr i64, ptr %t6870, i64 6
  %t6872 = load i64, ptr %t6871
  %t6873 = call i64 @rt_bytevector_u8_ref(i64 %t6872, i64 %a0)
  %t6874 = call i64 @rt_bytevector_u8_set(i64 %t6856, i64 %t6868, i64 %t6873)
  %t6875 = or i64 %a0, 8
  %t6876 = and i64 %t6875, 7
  %t6877 = icmp eq i64 %t6876, 0
  br i1 %t6877, label %fixfast1575, label %fixslow1576
fixfast1575:
  %t6878 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6879 = extractvalue {i64, i1} %t6878, 0
  %t6880 = extractvalue {i64, i1} %t6878, 1
  br i1 %t6880, label %fixslow1576, label %fixmerge1577
fixslow1576:
  %t6881 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1577
fixmerge1577:
  %t6882 = phi i64 [ %t6879, %fixfast1575 ], [ %t6881, %fixslow1576 ]
  %t6883 = musttail call fastcc i64 @"scheme.base:code_1176"(i64 %self, i64 1, i64 %t6882, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6883
}

define fastcc i64 @"scheme.base:code_1174"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6884 = icmp eq i64 %argc, 2
  br i1 %t6884, label %argok1579, label %arityerr1578
arityerr1578:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.444)
  unreachable
argok1579:
  %t6885 = call i64 @rt_null_p(i64 %a0)
  %t6886 = icmp ne i64 %t6885, 1
  br i1 %t6886, label %then1580, label %else1581
then1580:
  %t6887 = and i64 %self, -8
  %t6888 = inttoptr i64 %t6887 to ptr
  %t6889 = getelementptr i64, ptr %t6888, i64 1
  %t6890 = load i64, ptr %t6889
  ret i64 %t6890
else1581:
  %t6891 = call i64 @rt_car(i64 %a0)
  %t6892 = call i64 @rt_bytevector_length(i64 %t6891)
  %t6893 = call ptr @rt_alloc_words(i64 8)
  %t6894 = ptrtoint ptr %t6893 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1176" to i64), ptr %t6893
  %t6895 = or i64 %t6894, 4
  %t6896 = getelementptr i64, ptr %t6893, i64 1
  store i64 %t6892, ptr %t6896
  %t6897 = and i64 %self, -8
  %t6898 = inttoptr i64 %t6897 to ptr
  %t6899 = getelementptr i64, ptr %t6898, i64 2
  %t6900 = load i64, ptr %t6899
  %t6901 = getelementptr i64, ptr %t6893, i64 2
  store i64 %t6900, ptr %t6901
  %t6902 = getelementptr i64, ptr %t6893, i64 3
  store i64 %a0, ptr %t6902
  %t6903 = getelementptr i64, ptr %t6893, i64 4
  store i64 %a1, ptr %t6903
  %t6904 = and i64 %self, -8
  %t6905 = inttoptr i64 %t6904 to ptr
  %t6906 = getelementptr i64, ptr %t6905, i64 1
  %t6907 = load i64, ptr %t6906
  %t6908 = getelementptr i64, ptr %t6893, i64 5
  store i64 %t6907, ptr %t6908
  %t6909 = getelementptr i64, ptr %t6893, i64 6
  store i64 %t6891, ptr %t6909
  %t6910 = getelementptr i64, ptr %t6893, i64 7
  store i64 %t6895, ptr %t6910
  %t6911 = musttail call fastcc i64 @"scheme.base:code_1176"(i64 %t6895, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6911
}

define fastcc i64 @"scheme.base:code:bytevector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t6912 = icmp sge i64 %argc, 0
  br i1 %t6912, label %argok1583, label %arityerr1582
arityerr1582:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.446)
  unreachable
argok1583:
  %t6913 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t6913
  %t6914 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t6914
  %t6915 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t6915
  %t6916 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t6916
  %t6917 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t6917
  %t6918 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t6918
  %t6919 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t6919
  %t6920 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t6920
  %t6921 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t6922 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6922)
  %t6923 = and i64 %t6922, -8
  %t6924 = inttoptr i64 %t6923 to ptr
  %t6925 = load i64, ptr %t6924
  %t6926 = inttoptr i64 %t6925 to ptr
  %t6927 = call fastcc i64%t6926(i64 %t6922, i64 1, i64 %t6921, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6928 = call i64 @rt_make_bytevector(i64 %t6927, i64 0)
  %t6929 = call ptr @rt_alloc_words(i64 3)
  %t6930 = ptrtoint ptr %t6929 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1174" to i64), ptr %t6929
  %t6931 = or i64 %t6930, 4
  %t6932 = getelementptr i64, ptr %t6929, i64 1
  store i64 %t6928, ptr %t6932
  %t6933 = getelementptr i64, ptr %t6929, i64 2
  store i64 %t6931, ptr %t6933
  %t6934 = musttail call fastcc i64 @"scheme.base:code_1174"(i64 %t6931, i64 2, i64 %t6921, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6934
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6935 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6935)
  %t6936 = and i64 %t6935, -8
  %t6937 = inttoptr i64 %t6936 to ptr
  %t6938 = load i64, ptr %t6937
  %t6939 = inttoptr i64 %t6938 to ptr
  %t6940 = call fastcc i64%t6939(i64 %t6935, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6941 = call i64 @rt_make_bytevector(i64 %t6940, i64 0)
  %t6942 = call ptr @rt_alloc_words(i64 3)
  %t6943 = ptrtoint ptr %t6942 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1174" to i64), ptr %t6942
  %t6944 = or i64 %t6943, 4
  %t6945 = getelementptr i64, ptr %t6942, i64 1
  store i64 %t6941, ptr %t6945
  %t6946 = getelementptr i64, ptr %t6942, i64 2
  store i64 %t6944, ptr %t6946
  %t6947 = musttail call fastcc i64 @"scheme.base:code_1174"(i64 %t6944, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6947
}

define fastcc i64 @"scheme.base:code:bv-total"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6951 = icmp eq i64 %argc, 1
  br i1 %t6951, label %argok1585, label %arityerr1584
arityerr1584:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.448)
  unreachable
argok1585:
  %t6952 = call i64 @rt_null_p(i64 %a0)
  %t6953 = icmp ne i64 %t6952, 1
  br i1 %t6953, label %then1586, label %else1587
then1586:
  ret i64 0
else1587:
  %t6954 = call i64 @rt_car(i64 %a0)
  %t6955 = call i64 @rt_bytevector_length(i64 %t6954)
  %t6956 = call i64 @rt_cdr(i64 %a0)
  %t6957 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6957)
  %t6958 = and i64 %t6957, -8
  %t6959 = inttoptr i64 %t6958 to ptr
  %t6960 = load i64, ptr %t6959
  %t6961 = inttoptr i64 %t6960 to ptr
  %t6962 = call fastcc i64%t6961(i64 %t6957, i64 1, i64 %t6956, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6963 = or i64 %t6955, %t6962
  %t6964 = and i64 %t6963, 7
  %t6965 = icmp eq i64 %t6964, 0
  br i1 %t6965, label %fixfast1588, label %fixslow1589
fixfast1588:
  %t6966 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6955, i64 %t6962)
  %t6967 = extractvalue {i64, i1} %t6966, 0
  %t6968 = extractvalue {i64, i1} %t6966, 1
  br i1 %t6968, label %fixslow1589, label %fixmerge1590
fixslow1589:
  %t6969 = call i64 @rt_add(i64 %t6955, i64 %t6962)
  br label %fixmerge1590
fixmerge1590:
  %t6970 = phi i64 [ %t6967, %fixfast1588 ], [ %t6969, %fixslow1589 ]
  ret i64 %t6970
}

define fastcc i64 @"scheme.base:code:rationalize"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6975 = icmp eq i64 %argc, 2
  br i1 %t6975, label %argok1592, label %arityerr1591
arityerr1591:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.450)
  unreachable
argok1592:
  %t6976 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t6976)
  %t6977 = and i64 %t6976, -8
  %t6978 = inttoptr i64 %t6977 to ptr
  %t6979 = load i64, ptr %t6978
  %t6980 = inttoptr i64 %t6979 to ptr
  %t6981 = call fastcc i64%t6980(i64 %t6976, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6982 = or i64 %a0, %t6981
  %t6983 = and i64 %t6982, 7
  %t6984 = icmp eq i64 %t6983, 0
  br i1 %t6984, label %fixfast1593, label %fixslow1594
fixfast1593:
  %t6985 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t6981)
  %t6986 = extractvalue {i64, i1} %t6985, 0
  %t6987 = extractvalue {i64, i1} %t6985, 1
  br i1 %t6987, label %fixslow1594, label %fixmerge1595
fixslow1594:
  %t6988 = call i64 @rt_sub(i64 %a0, i64 %t6981)
  br label %fixmerge1595
fixmerge1595:
  %t6989 = phi i64 [ %t6986, %fixfast1593 ], [ %t6988, %fixslow1594 ]
  %t6990 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t6990)
  %t6991 = and i64 %t6990, -8
  %t6992 = inttoptr i64 %t6991 to ptr
  %t6993 = load i64, ptr %t6992
  %t6994 = inttoptr i64 %t6993 to ptr
  %t6995 = call fastcc i64%t6994(i64 %t6990, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6996 = or i64 %a0, %t6995
  %t6997 = and i64 %t6996, 7
  %t6998 = icmp eq i64 %t6997, 0
  br i1 %t6998, label %fixfast1596, label %fixslow1597
fixfast1596:
  %t6999 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 %t6995)
  %t7000 = extractvalue {i64, i1} %t6999, 0
  %t7001 = extractvalue {i64, i1} %t6999, 1
  br i1 %t7001, label %fixslow1597, label %fixmerge1598
fixslow1597:
  %t7002 = call i64 @rt_add(i64 %a0, i64 %t6995)
  br label %fixmerge1598
fixmerge1598:
  %t7003 = phi i64 [ %t7000, %fixfast1596 ], [ %t7002, %fixslow1597 ]
  %t7004 = call i64 @rt_exact_p(i64 %a0)
  %t7005 = icmp ne i64 %t7004, 1
  br i1 %t7005, label %then1599, label %else1600
then1599:
  %t7006 = call i64 @rt_exact_p(i64 %a1)
  br label %merge1601
else1600:
  br label %merge1601
merge1601:
  %t7007 = phi i64 [ %t7006, %then1599 ], [ 1, %else1600 ]
  %t7008 = icmp ne i64 %t7007, 1
  br i1 %t7008, label %then1602, label %else1603
then1602:
  %t7009 = load i64, ptr @"scheme.base:rat-exact"
  call void @rt_check_callable(i64 %t7009)
  %t7010 = and i64 %t7009, -8
  %t7011 = inttoptr i64 %t7010 to ptr
  %t7012 = load i64, ptr %t7011
  %t7013 = inttoptr i64 %t7012 to ptr
  %t7014 = musttail call fastcc i64 %t7013(i64 %t7009, i64 2, i64 %t6989, i64 %t7003, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7014
else1603:
  %t7015 = call i64 @rt_exact_to_inexact(i64 %t6989)
  %t7016 = call i64 @rt_exact_to_inexact(i64 %t7003)
  %t7017 = load i64, ptr @"scheme.base:rat-inexact"
  call void @rt_check_callable(i64 %t7017)
  %t7018 = and i64 %t7017, -8
  %t7019 = inttoptr i64 %t7018 to ptr
  %t7020 = load i64, ptr %t7019
  %t7021 = inttoptr i64 %t7020 to ptr
  %t7022 = musttail call fastcc i64 %t7021(i64 %t7017, i64 2, i64 %t7015, i64 %t7016, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7022
}

define fastcc i64 @"scheme.base:code:rat-exact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7026 = icmp eq i64 %argc, 2
  br i1 %t7026, label %argok1605, label %arityerr1604
arityerr1604:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.452)
  unreachable
argok1605:
  %t7027 = or i64 %a0, 0
  %t7028 = and i64 %t7027, 7
  %t7029 = icmp eq i64 %t7028, 0
  br i1 %t7029, label %fixfast1606, label %fixslow1607
fixfast1606:
  %t7030 = icmp slt i64 %a0, 0
  %t7031 = select i1 %t7030, i64 257, i64 1
  br label %fixmerge1608
fixslow1607:
  %t7032 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1608
fixmerge1608:
  %t7033 = phi i64 [ %t7031, %fixfast1606 ], [ %t7032, %fixslow1607 ]
  %t7034 = icmp ne i64 %t7033, 1
  br i1 %t7034, label %then1609, label %else1610
then1609:
  br label %merge1611
else1610:
  %t7035 = or i64 %a0, 0
  %t7036 = and i64 %t7035, 7
  %t7037 = icmp eq i64 %t7036, 0
  br i1 %t7037, label %fixfast1612, label %fixslow1613
fixfast1612:
  %t7038 = icmp eq i64 %a0, 0
  %t7039 = select i1 %t7038, i64 257, i64 1
  br label %fixmerge1614
fixslow1613:
  %t7040 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge1614
fixmerge1614:
  %t7041 = phi i64 [ %t7039, %fixfast1612 ], [ %t7040, %fixslow1613 ]
  br label %merge1611
merge1611:
  %t7042 = phi i64 [ 257, %then1609 ], [ %t7041, %fixmerge1614 ]
  %t7043 = icmp ne i64 %t7042, 1
  br i1 %t7043, label %then1615, label %else1616
then1615:
  %t7044 = or i64 0, %a1
  %t7045 = and i64 %t7044, 7
  %t7046 = icmp eq i64 %t7045, 0
  br i1 %t7046, label %fixfast1618, label %fixslow1619
fixfast1618:
  %t7047 = icmp slt i64 0, %a1
  %t7048 = select i1 %t7047, i64 257, i64 1
  br label %fixmerge1620
fixslow1619:
  %t7049 = call i64 @rt_lt(i64 0, i64 %a1)
  br label %fixmerge1620
fixmerge1620:
  %t7050 = phi i64 [ %t7048, %fixfast1618 ], [ %t7049, %fixslow1619 ]
  %t7051 = icmp ne i64 %t7050, 1
  br i1 %t7051, label %then1621, label %else1622
then1621:
  br label %merge1623
else1622:
  %t7052 = or i64 0, %a1
  %t7053 = and i64 %t7052, 7
  %t7054 = icmp eq i64 %t7053, 0
  br i1 %t7054, label %fixfast1624, label %fixslow1625
fixfast1624:
  %t7055 = icmp eq i64 0, %a1
  %t7056 = select i1 %t7055, i64 257, i64 1
  br label %fixmerge1626
fixslow1625:
  %t7057 = call i64 @rt_num_eq(i64 0, i64 %a1)
  br label %fixmerge1626
fixmerge1626:
  %t7058 = phi i64 [ %t7056, %fixfast1624 ], [ %t7057, %fixslow1625 ]
  br label %merge1623
merge1623:
  %t7059 = phi i64 [ 257, %then1621 ], [ %t7058, %fixmerge1626 ]
  br label %merge1617
else1616:
  br label %merge1617
merge1617:
  %t7060 = phi i64 [ %t7059, %merge1623 ], [ 1, %else1616 ]
  %t7061 = icmp ne i64 %t7060, 1
  br i1 %t7061, label %then1627, label %else1628
then1627:
  ret i64 0
else1628:
  %t7062 = or i64 0, %a0
  %t7063 = and i64 %t7062, 7
  %t7064 = icmp eq i64 %t7063, 0
  br i1 %t7064, label %fixfast1629, label %fixslow1630
fixfast1629:
  %t7065 = icmp slt i64 0, %a0
  %t7066 = select i1 %t7065, i64 257, i64 1
  br label %fixmerge1631
fixslow1630:
  %t7067 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge1631
fixmerge1631:
  %t7068 = phi i64 [ %t7066, %fixfast1629 ], [ %t7067, %fixslow1630 ]
  %t7069 = icmp ne i64 %t7068, 1
  br i1 %t7069, label %then1632, label %else1633
then1632:
  %t7070 = load i64, ptr @"scheme.base:rat-ceil"
  call void @rt_check_callable(i64 %t7070)
  %t7071 = and i64 %t7070, -8
  %t7072 = inttoptr i64 %t7071 to ptr
  %t7073 = load i64, ptr %t7072
  %t7074 = inttoptr i64 %t7073 to ptr
  %t7075 = call fastcc i64%t7074(i64 %t7070, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7076 = or i64 %t7075, %a1
  %t7077 = and i64 %t7076, 7
  %t7078 = icmp eq i64 %t7077, 0
  br i1 %t7078, label %fixfast1634, label %fixslow1635
fixfast1634:
  %t7079 = icmp slt i64 %t7075, %a1
  %t7080 = select i1 %t7079, i64 257, i64 1
  br label %fixmerge1636
fixslow1635:
  %t7081 = call i64 @rt_lt(i64 %t7075, i64 %a1)
  br label %fixmerge1636
fixmerge1636:
  %t7082 = phi i64 [ %t7080, %fixfast1634 ], [ %t7081, %fixslow1635 ]
  %t7083 = icmp ne i64 %t7082, 1
  br i1 %t7083, label %then1637, label %else1638
then1637:
  br label %merge1639
else1638:
  %t7084 = or i64 %t7075, %a1
  %t7085 = and i64 %t7084, 7
  %t7086 = icmp eq i64 %t7085, 0
  br i1 %t7086, label %fixfast1640, label %fixslow1641
fixfast1640:
  %t7087 = icmp eq i64 %t7075, %a1
  %t7088 = select i1 %t7087, i64 257, i64 1
  br label %fixmerge1642
fixslow1641:
  %t7089 = call i64 @rt_num_eq(i64 %t7075, i64 %a1)
  br label %fixmerge1642
fixmerge1642:
  %t7090 = phi i64 [ %t7088, %fixfast1640 ], [ %t7089, %fixslow1641 ]
  br label %merge1639
merge1639:
  %t7091 = phi i64 [ 257, %then1637 ], [ %t7090, %fixmerge1642 ]
  %t7092 = icmp ne i64 %t7091, 1
  br i1 %t7092, label %then1643, label %else1644
then1643:
  %t7093 = load i64, ptr @"scheme.base:rat-ceil"
  call void @rt_check_callable(i64 %t7093)
  %t7094 = and i64 %t7093, -8
  %t7095 = inttoptr i64 %t7094 to ptr
  %t7096 = load i64, ptr %t7095
  %t7097 = inttoptr i64 %t7096 to ptr
  %t7098 = musttail call fastcc i64 %t7097(i64 %t7093, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7098
else1644:
  %t7099 = ptrtoint ptr @.str.obj.454 to i64
  %t7100 = or i64 %t7099, 7
  %t7101 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7101)
  %t7102 = and i64 %t7101, -8
  %t7103 = inttoptr i64 %t7102 to ptr
  %t7104 = load i64, ptr %t7103
  %t7105 = inttoptr i64 %t7104 to ptr
  %t7106 = musttail call fastcc i64 %t7105(i64 %t7101, i64 3, i64 %t7100, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7106
else1633:
  %t7107 = load i64, ptr @"scheme.base:rat-floor"
  call void @rt_check_callable(i64 %t7107)
  %t7108 = and i64 %t7107, -8
  %t7109 = inttoptr i64 %t7108 to ptr
  %t7110 = load i64, ptr %t7109
  %t7111 = inttoptr i64 %t7110 to ptr
  %t7112 = call fastcc i64%t7111(i64 %t7107, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7113 = or i64 %a0, %t7112
  %t7114 = and i64 %t7113, 7
  %t7115 = icmp eq i64 %t7114, 0
  br i1 %t7115, label %fixfast1645, label %fixslow1646
fixfast1645:
  %t7116 = icmp slt i64 %a0, %t7112
  %t7117 = select i1 %t7116, i64 257, i64 1
  br label %fixmerge1647
fixslow1646:
  %t7118 = call i64 @rt_lt(i64 %a0, i64 %t7112)
  br label %fixmerge1647
fixmerge1647:
  %t7119 = phi i64 [ %t7117, %fixfast1645 ], [ %t7118, %fixslow1646 ]
  %t7120 = icmp ne i64 %t7119, 1
  br i1 %t7120, label %then1648, label %else1649
then1648:
  br label %merge1650
else1649:
  %t7121 = or i64 %a0, %t7112
  %t7122 = and i64 %t7121, 7
  %t7123 = icmp eq i64 %t7122, 0
  br i1 %t7123, label %fixfast1651, label %fixslow1652
fixfast1651:
  %t7124 = icmp eq i64 %a0, %t7112
  %t7125 = select i1 %t7124, i64 257, i64 1
  br label %fixmerge1653
fixslow1652:
  %t7126 = call i64 @rt_num_eq(i64 %a0, i64 %t7112)
  br label %fixmerge1653
fixmerge1653:
  %t7127 = phi i64 [ %t7125, %fixfast1651 ], [ %t7126, %fixslow1652 ]
  br label %merge1650
merge1650:
  %t7128 = phi i64 [ 257, %then1648 ], [ %t7127, %fixmerge1653 ]
  %t7129 = icmp ne i64 %t7128, 1
  br i1 %t7129, label %then1654, label %else1655
then1654:
  %t7130 = load i64, ptr @"scheme.base:rat-floor"
  call void @rt_check_callable(i64 %t7130)
  %t7131 = and i64 %t7130, -8
  %t7132 = inttoptr i64 %t7131 to ptr
  %t7133 = load i64, ptr %t7132
  %t7134 = inttoptr i64 %t7133 to ptr
  %t7135 = musttail call fastcc i64 %t7134(i64 %t7130, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7135
else1655:
  %t7136 = ptrtoint ptr @.str.obj.454 to i64
  %t7137 = or i64 %t7136, 7
  %t7138 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7138)
  %t7139 = and i64 %t7138, -8
  %t7140 = inttoptr i64 %t7139 to ptr
  %t7141 = load i64, ptr %t7140
  %t7142 = inttoptr i64 %t7141 to ptr
  %t7143 = musttail call fastcc i64 %t7142(i64 %t7138, i64 3, i64 %t7137, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7143
}

define fastcc i64 @"scheme.base:code:rat-ceil"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7147 = icmp eq i64 %argc, 1
  br i1 %t7147, label %argok1657, label %arityerr1656
arityerr1656:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.456)
  unreachable
argok1657:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:rat-floor"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7151 = icmp eq i64 %argc, 1
  br i1 %t7151, label %argok1659, label %arityerr1658
arityerr1658:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.458)
  unreachable
argok1659:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_1214"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7155 = icmp eq i64 %argc, 1
  br i1 %t7155, label %argok1661, label %arityerr1660
arityerr1660:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.460)
  unreachable
argok1661:
  %t7156 = load i64, ptr @"scheme.base:rat-max-denom"
  %t7157 = or i64 %t7156, %a0
  %t7158 = and i64 %t7157, 7
  %t7159 = icmp eq i64 %t7158, 0
  br i1 %t7159, label %fixfast1662, label %fixslow1663
fixfast1662:
  %t7160 = icmp slt i64 %t7156, %a0
  %t7161 = select i1 %t7160, i64 257, i64 1
  br label %fixmerge1664
fixslow1663:
  %t7162 = call i64 @rt_lt(i64 %t7156, i64 %a0)
  br label %fixmerge1664
fixmerge1664:
  %t7163 = phi i64 [ %t7161, %fixfast1662 ], [ %t7162, %fixslow1663 ]
  %t7164 = icmp ne i64 %t7163, 1
  br i1 %t7164, label %then1665, label %else1666
then1665:
  %t7165 = ptrtoint ptr @.str.obj.462 to i64
  %t7166 = or i64 %t7165, 7
  %t7167 = and i64 %self, -8
  %t7168 = inttoptr i64 %t7167 to ptr
  %t7169 = getelementptr i64, ptr %t7168, i64 1
  %t7170 = load i64, ptr %t7169
  %t7171 = and i64 %self, -8
  %t7172 = inttoptr i64 %t7171 to ptr
  %t7173 = getelementptr i64, ptr %t7172, i64 2
  %t7174 = load i64, ptr %t7173
  %t7175 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7175)
  %t7176 = and i64 %t7175, -8
  %t7177 = inttoptr i64 %t7176 to ptr
  %t7178 = load i64, ptr %t7177
  %t7179 = inttoptr i64 %t7178 to ptr
  %t7180 = musttail call fastcc i64 %t7179(i64 %t7175, i64 3, i64 %t7166, i64 %t7170, i64 %t7174, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7180
else1666:
  %t7181 = and i64 %self, -8
  %t7182 = inttoptr i64 %t7181 to ptr
  %t7183 = getelementptr i64, ptr %t7182, i64 1
  %t7184 = load i64, ptr %t7183
  %t7185 = or i64 %t7184, %a0
  %t7186 = and i64 %t7185, 7
  %t7187 = icmp eq i64 %t7186, 0
  br i1 %t7187, label %fixfast1667, label %fixslow1668
fixfast1667:
  %t7188 = ashr i64 %t7184, 3
  %t7189 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t7188, i64 %a0)
  %t7190 = extractvalue {i64, i1} %t7189, 0
  %t7191 = extractvalue {i64, i1} %t7189, 1
  br i1 %t7191, label %fixslow1668, label %fixmerge1669
fixslow1668:
  %t7192 = call i64 @rt_mul(i64 %t7184, i64 %a0)
  br label %fixmerge1669
fixmerge1669:
  %t7193 = phi i64 [ %t7190, %fixfast1667 ], [ %t7192, %fixslow1668 ]
  %t7194 = and i64 %self, -8
  %t7195 = inttoptr i64 %t7194 to ptr
  %t7196 = getelementptr i64, ptr %t7195, i64 2
  %t7197 = load i64, ptr %t7196
  %t7198 = or i64 %t7197, %a0
  %t7199 = and i64 %t7198, 7
  %t7200 = icmp eq i64 %t7199, 0
  br i1 %t7200, label %fixfast1670, label %fixslow1671
fixfast1670:
  %t7201 = ashr i64 %t7197, 3
  %t7202 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t7201, i64 %a0)
  %t7203 = extractvalue {i64, i1} %t7202, 0
  %t7204 = extractvalue {i64, i1} %t7202, 1
  br i1 %t7204, label %fixslow1671, label %fixmerge1672
fixslow1671:
  %t7205 = call i64 @rt_mul(i64 %t7197, i64 %a0)
  br label %fixmerge1672
fixmerge1672:
  %t7206 = phi i64 [ %t7203, %fixfast1670 ], [ %t7205, %fixslow1671 ]
  %t7207 = load i64, ptr @"scheme.base:rat-num-in"
  call void @rt_check_callable(i64 %t7207)
  %t7208 = and i64 %t7207, -8
  %t7209 = inttoptr i64 %t7208 to ptr
  %t7210 = load i64, ptr %t7209
  %t7211 = inttoptr i64 %t7210 to ptr
  %t7212 = call fastcc i64%t7211(i64 %t7207, i64 2, i64 %t7193, i64 %t7206, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7213 = icmp ne i64 %t7212, 1
  br i1 %t7213, label %then1673, label %else1674
then1673:
  %t7214 = call i64 @rt_exact_to_inexact(i64 %t7212)
  %t7215 = call i64 @rt_exact_to_inexact(i64 %a0)
  %t7216 = call i64 @rt_div(i64 %t7214, i64 %t7215)
  ret i64 %t7216
else1674:
  %t7217 = or i64 %a0, 8
  %t7218 = and i64 %t7217, 7
  %t7219 = icmp eq i64 %t7218, 0
  br i1 %t7219, label %fixfast1675, label %fixslow1676
fixfast1675:
  %t7220 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7221 = extractvalue {i64, i1} %t7220, 0
  %t7222 = extractvalue {i64, i1} %t7220, 1
  br i1 %t7222, label %fixslow1676, label %fixmerge1677
fixslow1676:
  %t7223 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1677
fixmerge1677:
  %t7224 = phi i64 [ %t7221, %fixfast1675 ], [ %t7223, %fixslow1676 ]
  %t7225 = musttail call fastcc i64 @"scheme.base:code_1214"(i64 %self, i64 1, i64 %t7224, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7225
}

define fastcc i64 @"scheme.base:code:rat-inexact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7226 = icmp eq i64 %argc, 2
  br i1 %t7226, label %argok1679, label %arityerr1678
arityerr1678:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.464)
  unreachable
argok1679:
  %t7227 = ptrtoint ptr @.flo.465 to i64
  %t7228 = or i64 %t7227, 7
  %t7229 = or i64 %a0, %t7228
  %t7230 = and i64 %t7229, 7
  %t7231 = icmp eq i64 %t7230, 0
  br i1 %t7231, label %fixfast1680, label %fixslow1681
fixfast1680:
  %t7232 = icmp slt i64 %a0, %t7228
  %t7233 = select i1 %t7232, i64 257, i64 1
  br label %fixmerge1682
fixslow1681:
  %t7234 = call i64 @rt_lt(i64 %a0, i64 %t7228)
  br label %fixmerge1682
fixmerge1682:
  %t7235 = phi i64 [ %t7233, %fixfast1680 ], [ %t7234, %fixslow1681 ]
  %t7236 = icmp ne i64 %t7235, 1
  br i1 %t7236, label %then1683, label %else1684
then1683:
  br label %merge1685
else1684:
  %t7237 = or i64 %a0, %t7228
  %t7238 = and i64 %t7237, 7
  %t7239 = icmp eq i64 %t7238, 0
  br i1 %t7239, label %fixfast1686, label %fixslow1687
fixfast1686:
  %t7240 = icmp eq i64 %a0, %t7228
  %t7241 = select i1 %t7240, i64 257, i64 1
  br label %fixmerge1688
fixslow1687:
  %t7242 = call i64 @rt_num_eq(i64 %a0, i64 %t7228)
  br label %fixmerge1688
fixmerge1688:
  %t7243 = phi i64 [ %t7241, %fixfast1686 ], [ %t7242, %fixslow1687 ]
  br label %merge1685
merge1685:
  %t7244 = phi i64 [ 257, %then1683 ], [ %t7243, %fixmerge1688 ]
  %t7245 = icmp ne i64 %t7244, 1
  br i1 %t7245, label %then1689, label %else1690
then1689:
  %t7246 = ptrtoint ptr @.flo.465 to i64
  %t7247 = or i64 %t7246, 7
  %t7248 = or i64 %t7247, %a1
  %t7249 = and i64 %t7248, 7
  %t7250 = icmp eq i64 %t7249, 0
  br i1 %t7250, label %fixfast1692, label %fixslow1693
fixfast1692:
  %t7251 = icmp slt i64 %t7247, %a1
  %t7252 = select i1 %t7251, i64 257, i64 1
  br label %fixmerge1694
fixslow1693:
  %t7253 = call i64 @rt_lt(i64 %t7247, i64 %a1)
  br label %fixmerge1694
fixmerge1694:
  %t7254 = phi i64 [ %t7252, %fixfast1692 ], [ %t7253, %fixslow1693 ]
  %t7255 = icmp ne i64 %t7254, 1
  br i1 %t7255, label %then1695, label %else1696
then1695:
  br label %merge1697
else1696:
  %t7256 = or i64 %t7247, %a1
  %t7257 = and i64 %t7256, 7
  %t7258 = icmp eq i64 %t7257, 0
  br i1 %t7258, label %fixfast1698, label %fixslow1699
fixfast1698:
  %t7259 = icmp eq i64 %t7247, %a1
  %t7260 = select i1 %t7259, i64 257, i64 1
  br label %fixmerge1700
fixslow1699:
  %t7261 = call i64 @rt_num_eq(i64 %t7247, i64 %a1)
  br label %fixmerge1700
fixmerge1700:
  %t7262 = phi i64 [ %t7260, %fixfast1698 ], [ %t7261, %fixslow1699 ]
  br label %merge1697
merge1697:
  %t7263 = phi i64 [ 257, %then1695 ], [ %t7262, %fixmerge1700 ]
  br label %merge1691
else1690:
  br label %merge1691
merge1691:
  %t7264 = phi i64 [ %t7263, %merge1697 ], [ 1, %else1690 ]
  %t7265 = icmp ne i64 %t7264, 1
  br i1 %t7265, label %then1701, label %else1702
then1701:
  %t7266 = ptrtoint ptr @.flo.465 to i64
  %t7267 = or i64 %t7266, 7
  ret i64 %t7267
else1702:
  %t7268 = call ptr @rt_alloc_words(i64 4)
  %t7269 = ptrtoint ptr %t7268 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1214" to i64), ptr %t7268
  %t7270 = or i64 %t7269, 4
  %t7271 = getelementptr i64, ptr %t7268, i64 1
  store i64 %a0, ptr %t7271
  %t7272 = getelementptr i64, ptr %t7268, i64 2
  store i64 %a1, ptr %t7272
  %t7273 = getelementptr i64, ptr %t7268, i64 3
  store i64 %t7270, ptr %t7273
  %t7274 = musttail call fastcc i64 @"scheme.base:code_1214"(i64 %t7270, i64 1, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7274
}

define fastcc i64 @"scheme.base:code:rat-num-in"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7278 = icmp eq i64 %argc, 2
  br i1 %t7278, label %argok1704, label %arityerr1703
arityerr1703:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.467)
  unreachable
argok1704:
  %t7279 = load i64, ptr @"scheme.base:rat-ceil-flo"
  call void @rt_check_callable(i64 %t7279)
  %t7280 = and i64 %t7279, -8
  %t7281 = inttoptr i64 %t7280 to ptr
  %t7282 = load i64, ptr %t7281
  %t7283 = inttoptr i64 %t7282 to ptr
  %t7284 = call fastcc i64%t7283(i64 %t7279, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7285 = call i64 @rt_exact_to_inexact(i64 %t7284)
  %t7286 = or i64 %t7285, %a1
  %t7287 = and i64 %t7286, 7
  %t7288 = icmp eq i64 %t7287, 0
  br i1 %t7288, label %fixfast1705, label %fixslow1706
fixfast1705:
  %t7289 = icmp slt i64 %t7285, %a1
  %t7290 = select i1 %t7289, i64 257, i64 1
  br label %fixmerge1707
fixslow1706:
  %t7291 = call i64 @rt_lt(i64 %t7285, i64 %a1)
  br label %fixmerge1707
fixmerge1707:
  %t7292 = phi i64 [ %t7290, %fixfast1705 ], [ %t7291, %fixslow1706 ]
  %t7293 = icmp ne i64 %t7292, 1
  br i1 %t7293, label %then1708, label %else1709
then1708:
  br label %merge1710
else1709:
  %t7294 = or i64 %t7285, %a1
  %t7295 = and i64 %t7294, 7
  %t7296 = icmp eq i64 %t7295, 0
  br i1 %t7296, label %fixfast1711, label %fixslow1712
fixfast1711:
  %t7297 = icmp eq i64 %t7285, %a1
  %t7298 = select i1 %t7297, i64 257, i64 1
  br label %fixmerge1713
fixslow1712:
  %t7299 = call i64 @rt_num_eq(i64 %t7285, i64 %a1)
  br label %fixmerge1713
fixmerge1713:
  %t7300 = phi i64 [ %t7298, %fixfast1711 ], [ %t7299, %fixslow1712 ]
  br label %merge1710
merge1710:
  %t7301 = phi i64 [ 257, %then1708 ], [ %t7300, %fixmerge1713 ]
  %t7302 = icmp ne i64 %t7301, 1
  br i1 %t7302, label %then1714, label %else1715
then1714:
  ret i64 %t7284
else1715:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:rat-ceil-flo"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7306 = icmp eq i64 %argc, 1
  br i1 %t7306, label %argok1717, label %arityerr1716
arityerr1716:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.469)
  unreachable
argok1717:
  %t7307 = load i64, ptr @"scheme.base:floor"
  call void @rt_check_callable(i64 %t7307)
  %t7308 = and i64 %t7307, -8
  %t7309 = inttoptr i64 %t7308 to ptr
  %t7310 = load i64, ptr %t7309
  %t7311 = inttoptr i64 %t7310 to ptr
  %t7312 = call fastcc i64%t7311(i64 %t7307, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7313 = call i64 @rt_inexact_to_exact(i64 %t7312)
  %t7314 = call i64 @rt_exact_to_inexact(i64 %t7313)
  %t7315 = or i64 %t7314, %a0
  %t7316 = and i64 %t7315, 7
  %t7317 = icmp eq i64 %t7316, 0
  br i1 %t7317, label %fixfast1718, label %fixslow1719
fixfast1718:
  %t7318 = icmp slt i64 %t7314, %a0
  %t7319 = select i1 %t7318, i64 257, i64 1
  br label %fixmerge1720
fixslow1719:
  %t7320 = call i64 @rt_lt(i64 %t7314, i64 %a0)
  br label %fixmerge1720
fixmerge1720:
  %t7321 = phi i64 [ %t7319, %fixfast1718 ], [ %t7320, %fixslow1719 ]
  %t7322 = icmp ne i64 %t7321, 1
  br i1 %t7322, label %then1721, label %else1722
then1721:
  %t7323 = or i64 %t7313, 8
  %t7324 = and i64 %t7323, 7
  %t7325 = icmp eq i64 %t7324, 0
  br i1 %t7325, label %fixfast1723, label %fixslow1724
fixfast1723:
  %t7326 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7313, i64 8)
  %t7327 = extractvalue {i64, i1} %t7326, 0
  %t7328 = extractvalue {i64, i1} %t7326, 1
  br i1 %t7328, label %fixslow1724, label %fixmerge1725
fixslow1724:
  %t7329 = call i64 @rt_add(i64 %t7313, i64 8)
  br label %fixmerge1725
fixmerge1725:
  %t7330 = phi i64 [ %t7327, %fixfast1723 ], [ %t7329, %fixslow1724 ]
  ret i64 %t7330
else1722:
  ret i64 %t7313
}

define fastcc i64 @"scheme.base:code:values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t7334 = icmp sge i64 %argc, 0
  br i1 %t7334, label %argok1727, label %arityerr1726
arityerr1726:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.471)
  unreachable
argok1727:
  %t7335 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t7335
  %t7336 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t7336
  %t7337 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t7337
  %t7338 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t7338
  %t7339 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t7339
  %t7340 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t7340
  %t7341 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t7341
  %t7342 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t7342
  %t7343 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t7344 = call i64 @rt_pair_p(i64 %t7343)
  %t7345 = icmp ne i64 %t7344, 1
  br i1 %t7345, label %then1728, label %else1729
then1728:
  %t7346 = call i64 @rt_cdr(i64 %t7343)
  %t7347 = call i64 @rt_null_p(i64 %t7346)
  br label %merge1730
else1729:
  br label %merge1730
merge1730:
  %t7348 = phi i64 [ %t7347, %then1728 ], [ 1, %else1729 ]
  %t7349 = icmp ne i64 %t7348, 1
  br i1 %t7349, label %then1731, label %else1732
then1731:
  %t7350 = call i64 @rt_car(i64 %t7343)
  ret i64 %t7350
else1732:
  %t7351 = call i64 @rt_list_to_mv(i64 %t7343)
  ret i64 %t7351
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvalues"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7352 = call i64 @rt_pair_p(i64 2)
  %t7353 = icmp ne i64 %t7352, 1
  br i1 %t7353, label %then1733, label %else1734
then1733:
  %t7354 = call i64 @rt_cdr(i64 2)
  %t7355 = call i64 @rt_null_p(i64 %t7354)
  br label %merge1735
else1734:
  br label %merge1735
merge1735:
  %t7356 = phi i64 [ %t7355, %then1733 ], [ 1, %else1734 ]
  %t7357 = icmp ne i64 %t7356, 1
  br i1 %t7357, label %then1736, label %else1737
then1736:
  %t7358 = call i64 @rt_car(i64 2)
  ret i64 %t7358
else1737:
  %t7359 = call i64 @rt_list_to_mv(i64 2)
  ret i64 %t7359
}

define fastcc i64 @"scheme.base:code:call-with-values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7363 = icmp eq i64 %argc, 2
  br i1 %t7363, label %argok1739, label %arityerr1738
arityerr1738:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.473)
  unreachable
argok1739:
  call void @rt_check_callable(i64 %a0)
  %t7364 = and i64 %a0, -8
  %t7365 = inttoptr i64 %t7364 to ptr
  %t7366 = load i64, ptr %t7365
  %t7367 = inttoptr i64 %t7366 to ptr
  %t7368 = call fastcc i64%t7367(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7369 = call i64 @rt_mv_p(i64 %t7368)
  %t7370 = icmp ne i64 %t7369, 1
  br i1 %t7370, label %then1740, label %else1741
then1740:
  %t7371 = call i64 @rt_mv_to_list(i64 %t7368)
  call void @rt_check_callable(i64 %a1)
  %t7372 = and i64 %a1, -8
  %t7373 = inttoptr i64 %t7372 to ptr
  %t7374 = load i64, ptr %t7373
  %t7375 = inttoptr i64 %t7374 to ptr
  %t7376 = call i64 @rt_list_length(i64 %t7371)
  %t7377 = add i64 0, %t7376
  %t7378 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t7371, i64 8)
  %t7390 = getelementptr i64, ptr %t7378, i64 0
  %t7382 = load i64, ptr %t7390
  %t7391 = getelementptr i64, ptr %t7378, i64 1
  %t7383 = load i64, ptr %t7391
  %t7392 = getelementptr i64, ptr %t7378, i64 2
  %t7384 = load i64, ptr %t7392
  %t7393 = getelementptr i64, ptr %t7378, i64 3
  %t7385 = load i64, ptr %t7393
  %t7394 = getelementptr i64, ptr %t7378, i64 4
  %t7386 = load i64, ptr %t7394
  %t7395 = getelementptr i64, ptr %t7378, i64 5
  %t7387 = load i64, ptr %t7395
  %t7396 = getelementptr i64, ptr %t7378, i64 6
  %t7388 = load i64, ptr %t7396
  %t7397 = getelementptr i64, ptr %t7378, i64 7
  %t7389 = load i64, ptr %t7397
  %t7379 = icmp sgt i64 %t7377, 8
  %t7380 = getelementptr i64, ptr %t7378, i64 8
  %t7381 = select i1 %t7379, ptr %t7380, ptr null
  %t7398 = musttail call fastcc i64 %t7375(i64 %a1, i64 %t7377, i64 %t7382, i64 %t7383, i64 %t7384, i64 %t7385, i64 %t7386, i64 %t7387, i64 %t7388, i64 %t7389, ptr %t7381)
  ret i64 %t7398
else1741:
  call void @rt_check_callable(i64 %a1)
  %t7399 = and i64 %a1, -8
  %t7400 = inttoptr i64 %t7399 to ptr
  %t7401 = load i64, ptr %t7400
  %t7402 = inttoptr i64 %t7401 to ptr
  %t7403 = musttail call fastcc i64 %t7402(i64 %a1, i64 1, i64 %t7368, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7403
}

define fastcc i64 @"scheme.base:code_1287"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7407 = icmp eq i64 %argc, 3
  br i1 %t7407, label %argok1743, label %arityerr1742
arityerr1742:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.475)
  unreachable
argok1743:
  %t7408 = call i64 @rt_flonum_p(i64 %a1)
  %t7409 = icmp ne i64 %t7408, 1
  br i1 %t7409, label %loopinit1744, label %loopgeneric1746
loopinit1744:
  %t7414 = and i64 %a1, -8
  %t7415 = inttoptr i64 %t7414 to ptr
  %t7416 = getelementptr i64, ptr %t7415, i64 1
  %t7417 = load double, ptr %t7416
  br label %floloop1745
floloop1745:
  %t7410 = phi i64 [ %a0, %loopinit1744 ], [ %t7508, %fixmerge1781 ], [ %t7545, %fixmerge1784 ]
  %t7411 = phi double [ %t7417, %loopinit1744 ], [ %t7529, %fixmerge1781 ], [ %t7411, %fixmerge1784 ]
  %t7412 = phi i64 [ %a1, %loopinit1744 ], [ 0, %fixmerge1781 ], [ %t7412, %fixmerge1784 ]
  %t7413 = phi i64 [ %a2, %loopinit1744 ], [ %t7537, %fixmerge1781 ], [ %t7413, %fixmerge1784 ]
  %t7418 = and i64 %self, -8
  %t7419 = inttoptr i64 %t7418 to ptr
  %t7420 = getelementptr i64, ptr %t7419, i64 1
  %t7421 = load i64, ptr %t7420
  %t7422 = or i64 %t7421, %t7410
  %t7423 = and i64 %t7422, 7
  %t7424 = icmp eq i64 %t7423, 0
  br i1 %t7424, label %fixfast1747, label %fixslow1748
fixfast1747:
  %t7425 = icmp slt i64 %t7421, %t7410
  %t7426 = select i1 %t7425, i64 257, i64 1
  br label %fixmerge1749
fixslow1748:
  %t7427 = call i64 @rt_lt(i64 %t7421, i64 %t7410)
  br label %fixmerge1749
fixmerge1749:
  %t7428 = phi i64 [ %t7426, %fixfast1747 ], [ %t7427, %fixslow1748 ]
  %t7429 = icmp ne i64 %t7428, 1
  br i1 %t7429, label %then1750, label %else1751
then1750:
  br label %merge1752
else1751:
  %t7430 = or i64 %t7410, %t7421
  %t7431 = and i64 %t7430, 7
  %t7432 = icmp eq i64 %t7431, 0
  br i1 %t7432, label %fixfast1753, label %fixslow1754
fixfast1753:
  %t7433 = icmp eq i64 %t7410, %t7421
  %t7434 = select i1 %t7433, i64 257, i64 1
  br label %fixmerge1755
fixslow1754:
  %t7435 = call i64 @rt_num_eq(i64 %t7410, i64 %t7421)
  br label %fixmerge1755
fixmerge1755:
  %t7436 = phi i64 [ %t7434, %fixfast1753 ], [ %t7435, %fixslow1754 ]
  br label %merge1752
merge1752:
  %t7437 = phi i64 [ 257, %then1750 ], [ %t7436, %fixmerge1755 ]
  %t7438 = icmp ne i64 %t7437, 1
  br i1 %t7438, label %then1756, label %else1757
then1756:
  %t7439 = icmp eq i64 %t7412, 0
  br i1 %t7439, label %loopbox1758, label %loopboxed1759
loopbox1758:
  %t7440 = call i64 @rt_make_flonum(double %t7411)
  br label %loopboxed1759
loopboxed1759:
  %t7441 = phi i64 [ %t7412, %then1756 ], [ %t7440, %loopbox1758 ]
  %t7442 = and i64 %self, -8
  %t7443 = inttoptr i64 %t7442 to ptr
  %t7444 = getelementptr i64, ptr %t7443, i64 2
  %t7445 = load i64, ptr %t7444
  %t7446 = ptrtoint ptr @.str.obj.477 to i64
  %t7447 = or i64 %t7446, 7
  %t7448 = call i64 @rt_string_append(i64 %t7445, i64 %t7447)
  %t7449 = load i64, ptr @"scheme.base:number->string"
  call void @rt_check_callable(i64 %t7449)
  %t7450 = and i64 %t7449, -8
  %t7451 = inttoptr i64 %t7450 to ptr
  %t7452 = load i64, ptr %t7451
  %t7453 = inttoptr i64 %t7452 to ptr
  %t7454 = call fastcc i64%t7453(i64 %t7449, i64 1, i64 %t7441, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7455 = call i64 @rt_string_append(i64 %t7448, i64 %t7454)
  %t7456 = ptrtoint ptr @.str.obj.477 to i64
  %t7457 = or i64 %t7456, 7
  %t7458 = call i64 @rt_string_append(i64 %t7455, i64 %t7457)
  %t7459 = and i64 %self, -8
  %t7460 = inttoptr i64 %t7459 to ptr
  %t7461 = getelementptr i64, ptr %t7460, i64 1
  %t7462 = load i64, ptr %t7461
  %t7463 = or i64 %t7462, %t7413
  %t7464 = and i64 %t7463, 7
  %t7465 = icmp eq i64 %t7464, 0
  br i1 %t7465, label %fixfast1760, label %fixslow1761
fixfast1760:
  %t7466 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t7462, i64 %t7413)
  %t7467 = extractvalue {i64, i1} %t7466, 0
  %t7468 = extractvalue {i64, i1} %t7466, 1
  br i1 %t7468, label %fixslow1761, label %fixmerge1762
fixslow1761:
  %t7469 = call i64 @rt_sub(i64 %t7462, i64 %t7413)
  br label %fixmerge1762
fixmerge1762:
  %t7470 = phi i64 [ %t7467, %fixfast1760 ], [ %t7469, %fixslow1761 ]
  %t7471 = or i64 %t7470, 8
  %t7472 = and i64 %t7471, 7
  %t7473 = icmp eq i64 %t7472, 0
  br i1 %t7473, label %fixfast1763, label %fixslow1764
fixfast1763:
  %t7474 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7470, i64 8)
  %t7475 = extractvalue {i64, i1} %t7474, 0
  %t7476 = extractvalue {i64, i1} %t7474, 1
  br i1 %t7476, label %fixslow1764, label %fixmerge1765
fixslow1764:
  %t7477 = call i64 @rt_add(i64 %t7470, i64 8)
  br label %fixmerge1765
fixmerge1765:
  %t7478 = phi i64 [ %t7475, %fixfast1763 ], [ %t7477, %fixslow1764 ]
  %t7479 = load i64, ptr @"scheme.base:number->string"
  call void @rt_check_callable(i64 %t7479)
  %t7480 = and i64 %t7479, -8
  %t7481 = inttoptr i64 %t7480 to ptr
  %t7482 = load i64, ptr %t7481
  %t7483 = inttoptr i64 %t7482 to ptr
  %t7484 = call fastcc i64%t7483(i64 %t7479, i64 1, i64 %t7478, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7485 = call i64 @rt_string_append(i64 %t7458, i64 %t7484)
  %t7486 = ptrtoint ptr @.str.obj.479 to i64
  %t7487 = or i64 %t7486, 7
  %t7488 = call i64 @rt_string_append(i64 %t7485, i64 %t7487)
  ret i64 %t7488
else1757:
  %t7489 = and i64 %self, -8
  %t7490 = inttoptr i64 %t7489 to ptr
  %t7491 = getelementptr i64, ptr %t7490, i64 3
  %t7492 = load i64, ptr %t7491
  %t7493 = call i64 @rt_string_ref(i64 %t7492, i64 %t7410)
  %t7494 = load i64, ptr @"scheme.base:char=?"
  call void @rt_check_callable(i64 %t7494)
  %t7495 = and i64 %t7494, -8
  %t7496 = inttoptr i64 %t7495 to ptr
  %t7497 = load i64, ptr %t7496
  %t7498 = inttoptr i64 %t7497 to ptr
  %t7499 = call fastcc i64%t7498(i64 %t7494, i64 2, i64 %t7493, i64 2569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7500 = icmp ne i64 %t7499, 1
  br i1 %t7500, label %then1766, label %else1767
then1766:
  %t7501 = or i64 %t7410, 8
  %t7502 = and i64 %t7501, 7
  %t7503 = icmp eq i64 %t7502, 0
  br i1 %t7503, label %fixfast1768, label %fixslow1769
fixfast1768:
  %t7504 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7410, i64 8)
  %t7505 = extractvalue {i64, i1} %t7504, 0
  %t7506 = extractvalue {i64, i1} %t7504, 1
  br i1 %t7506, label %fixslow1769, label %fixmerge1770
fixslow1769:
  %t7507 = call i64 @rt_add(i64 %t7410, i64 8)
  br label %fixmerge1770
fixmerge1770:
  %t7508 = phi i64 [ %t7505, %fixfast1768 ], [ %t7507, %fixslow1769 ]
  %t7509 = call i64 @rt_flonum_p(i64 8)
  %t7510 = icmp ne i64 %t7509, 1
  br i1 %t7510, label %loopoperandflo1771, label %loopoperandtag1772
loopoperandflo1771:
  %t7511 = and i64 8, -8
  %t7512 = inttoptr i64 %t7511 to ptr
  %t7513 = getelementptr i64, ptr %t7512, i64 1
  %t7514 = load double, ptr %t7513
  br label %looparith1775
loopoperandtag1772:
  %t7515 = and i64 8, 7
  %t7516 = icmp eq i64 %t7515, 0
  br i1 %t7516, label %loopoperandfix1773, label %loopoperandslow1774
loopoperandfix1773:
  %t7517 = ashr i64 8, 3
  %t7518 = sitofp i64 %t7517 to double
  br label %looparith1775
looparith1775:
  %t7519 = phi double [ %t7514, %loopoperandflo1771 ], [ %t7518, %loopoperandfix1773 ]
  %t7520 = fadd double %t7411, %t7519
  br label %looparithdone1776
loopoperandslow1774:
  %t7521 = icmp eq i64 %t7412, 0
  br i1 %t7521, label %loopbox1777, label %loopboxed1778
loopbox1777:
  %t7522 = call i64 @rt_make_flonum(double %t7411)
  br label %loopboxed1778
loopboxed1778:
  %t7523 = phi i64 [ %t7412, %loopoperandslow1774 ], [ %t7522, %loopbox1777 ]
  %t7524 = call i64 @rt_add(i64 %t7523, i64 8)
  %t7525 = and i64 %t7524, -8
  %t7526 = inttoptr i64 %t7525 to ptr
  %t7527 = getelementptr i64, ptr %t7526, i64 1
  %t7528 = load double, ptr %t7527
  br label %looparithdone1776
looparithdone1776:
  %t7529 = phi double [ %t7520, %looparith1775 ], [ %t7528, %loopboxed1778 ]
  %t7530 = or i64 %t7410, 8
  %t7531 = and i64 %t7530, 7
  %t7532 = icmp eq i64 %t7531, 0
  br i1 %t7532, label %fixfast1779, label %fixslow1780
fixfast1779:
  %t7533 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7410, i64 8)
  %t7534 = extractvalue {i64, i1} %t7533, 0
  %t7535 = extractvalue {i64, i1} %t7533, 1
  br i1 %t7535, label %fixslow1780, label %fixmerge1781
fixslow1780:
  %t7536 = call i64 @rt_add(i64 %t7410, i64 8)
  br label %fixmerge1781
fixmerge1781:
  %t7537 = phi i64 [ %t7534, %fixfast1779 ], [ %t7536, %fixslow1780 ]
  br label %floloop1745
else1767:
  %t7538 = or i64 %t7410, 8
  %t7539 = and i64 %t7538, 7
  %t7540 = icmp eq i64 %t7539, 0
  br i1 %t7540, label %fixfast1782, label %fixslow1783
fixfast1782:
  %t7541 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7410, i64 8)
  %t7542 = extractvalue {i64, i1} %t7541, 0
  %t7543 = extractvalue {i64, i1} %t7541, 1
  br i1 %t7543, label %fixslow1783, label %fixmerge1784
fixslow1783:
  %t7544 = call i64 @rt_add(i64 %t7410, i64 8)
  br label %fixmerge1784
fixmerge1784:
  %t7545 = phi i64 [ %t7542, %fixfast1782 ], [ %t7544, %fixslow1783 ]
  br label %floloop1745
loopgeneric1746:
  %t7546 = and i64 %self, -8
  %t7547 = inttoptr i64 %t7546 to ptr
  %t7548 = getelementptr i64, ptr %t7547, i64 1
  %t7549 = load i64, ptr %t7548
  %t7550 = or i64 %t7549, %a0
  %t7551 = and i64 %t7550, 7
  %t7552 = icmp eq i64 %t7551, 0
  br i1 %t7552, label %fixfast1785, label %fixslow1786
fixfast1785:
  %t7553 = icmp slt i64 %t7549, %a0
  %t7554 = select i1 %t7553, i64 257, i64 1
  br label %fixmerge1787
fixslow1786:
  %t7555 = call i64 @rt_lt(i64 %t7549, i64 %a0)
  br label %fixmerge1787
fixmerge1787:
  %t7556 = phi i64 [ %t7554, %fixfast1785 ], [ %t7555, %fixslow1786 ]
  %t7557 = icmp ne i64 %t7556, 1
  br i1 %t7557, label %then1788, label %else1789
then1788:
  br label %merge1790
else1789:
  %t7558 = or i64 %a0, %t7549
  %t7559 = and i64 %t7558, 7
  %t7560 = icmp eq i64 %t7559, 0
  br i1 %t7560, label %fixfast1791, label %fixslow1792
fixfast1791:
  %t7561 = icmp eq i64 %a0, %t7549
  %t7562 = select i1 %t7561, i64 257, i64 1
  br label %fixmerge1793
fixslow1792:
  %t7563 = call i64 @rt_num_eq(i64 %a0, i64 %t7549)
  br label %fixmerge1793
fixmerge1793:
  %t7564 = phi i64 [ %t7562, %fixfast1791 ], [ %t7563, %fixslow1792 ]
  br label %merge1790
merge1790:
  %t7565 = phi i64 [ 257, %then1788 ], [ %t7564, %fixmerge1793 ]
  %t7566 = icmp ne i64 %t7565, 1
  br i1 %t7566, label %then1794, label %else1795
then1794:
  %t7567 = and i64 %self, -8
  %t7568 = inttoptr i64 %t7567 to ptr
  %t7569 = getelementptr i64, ptr %t7568, i64 2
  %t7570 = load i64, ptr %t7569
  %t7571 = ptrtoint ptr @.str.obj.477 to i64
  %t7572 = or i64 %t7571, 7
  %t7573 = call i64 @rt_string_append(i64 %t7570, i64 %t7572)
  %t7574 = load i64, ptr @"scheme.base:number->string"
  call void @rt_check_callable(i64 %t7574)
  %t7575 = and i64 %t7574, -8
  %t7576 = inttoptr i64 %t7575 to ptr
  %t7577 = load i64, ptr %t7576
  %t7578 = inttoptr i64 %t7577 to ptr
  %t7579 = call fastcc i64%t7578(i64 %t7574, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7580 = call i64 @rt_string_append(i64 %t7573, i64 %t7579)
  %t7581 = ptrtoint ptr @.str.obj.477 to i64
  %t7582 = or i64 %t7581, 7
  %t7583 = call i64 @rt_string_append(i64 %t7580, i64 %t7582)
  %t7584 = and i64 %self, -8
  %t7585 = inttoptr i64 %t7584 to ptr
  %t7586 = getelementptr i64, ptr %t7585, i64 1
  %t7587 = load i64, ptr %t7586
  %t7588 = or i64 %t7587, %a2
  %t7589 = and i64 %t7588, 7
  %t7590 = icmp eq i64 %t7589, 0
  br i1 %t7590, label %fixfast1796, label %fixslow1797
fixfast1796:
  %t7591 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t7587, i64 %a2)
  %t7592 = extractvalue {i64, i1} %t7591, 0
  %t7593 = extractvalue {i64, i1} %t7591, 1
  br i1 %t7593, label %fixslow1797, label %fixmerge1798
fixslow1797:
  %t7594 = call i64 @rt_sub(i64 %t7587, i64 %a2)
  br label %fixmerge1798
fixmerge1798:
  %t7595 = phi i64 [ %t7592, %fixfast1796 ], [ %t7594, %fixslow1797 ]
  %t7596 = or i64 %t7595, 8
  %t7597 = and i64 %t7596, 7
  %t7598 = icmp eq i64 %t7597, 0
  br i1 %t7598, label %fixfast1799, label %fixslow1800
fixfast1799:
  %t7599 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7595, i64 8)
  %t7600 = extractvalue {i64, i1} %t7599, 0
  %t7601 = extractvalue {i64, i1} %t7599, 1
  br i1 %t7601, label %fixslow1800, label %fixmerge1801
fixslow1800:
  %t7602 = call i64 @rt_add(i64 %t7595, i64 8)
  br label %fixmerge1801
fixmerge1801:
  %t7603 = phi i64 [ %t7600, %fixfast1799 ], [ %t7602, %fixslow1800 ]
  %t7604 = load i64, ptr @"scheme.base:number->string"
  call void @rt_check_callable(i64 %t7604)
  %t7605 = and i64 %t7604, -8
  %t7606 = inttoptr i64 %t7605 to ptr
  %t7607 = load i64, ptr %t7606
  %t7608 = inttoptr i64 %t7607 to ptr
  %t7609 = call fastcc i64%t7608(i64 %t7604, i64 1, i64 %t7603, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7610 = call i64 @rt_string_append(i64 %t7583, i64 %t7609)
  %t7611 = ptrtoint ptr @.str.obj.479 to i64
  %t7612 = or i64 %t7611, 7
  %t7613 = call i64 @rt_string_append(i64 %t7610, i64 %t7612)
  ret i64 %t7613
else1795:
  %t7614 = and i64 %self, -8
  %t7615 = inttoptr i64 %t7614 to ptr
  %t7616 = getelementptr i64, ptr %t7615, i64 3
  %t7617 = load i64, ptr %t7616
  %t7618 = call i64 @rt_string_ref(i64 %t7617, i64 %a0)
  %t7619 = load i64, ptr @"scheme.base:char=?"
  call void @rt_check_callable(i64 %t7619)
  %t7620 = and i64 %t7619, -8
  %t7621 = inttoptr i64 %t7620 to ptr
  %t7622 = load i64, ptr %t7621
  %t7623 = inttoptr i64 %t7622 to ptr
  %t7624 = call fastcc i64%t7623(i64 %t7619, i64 2, i64 %t7618, i64 2569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7625 = icmp ne i64 %t7624, 1
  br i1 %t7625, label %then1802, label %else1803
then1802:
  %t7626 = or i64 %a0, 8
  %t7627 = and i64 %t7626, 7
  %t7628 = icmp eq i64 %t7627, 0
  br i1 %t7628, label %fixfast1804, label %fixslow1805
fixfast1804:
  %t7629 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7630 = extractvalue {i64, i1} %t7629, 0
  %t7631 = extractvalue {i64, i1} %t7629, 1
  br i1 %t7631, label %fixslow1805, label %fixmerge1806
fixslow1805:
  %t7632 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1806
fixmerge1806:
  %t7633 = phi i64 [ %t7630, %fixfast1804 ], [ %t7632, %fixslow1805 ]
  %t7634 = or i64 %a1, 8
  %t7635 = and i64 %t7634, 7
  %t7636 = icmp eq i64 %t7635, 0
  br i1 %t7636, label %fixfast1807, label %fixslow1808
fixfast1807:
  %t7637 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t7638 = extractvalue {i64, i1} %t7637, 0
  %t7639 = extractvalue {i64, i1} %t7637, 1
  br i1 %t7639, label %fixslow1808, label %fixmerge1809
fixslow1808:
  %t7640 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge1809
fixmerge1809:
  %t7641 = phi i64 [ %t7638, %fixfast1807 ], [ %t7640, %fixslow1808 ]
  %t7642 = or i64 %a0, 8
  %t7643 = and i64 %t7642, 7
  %t7644 = icmp eq i64 %t7643, 0
  br i1 %t7644, label %fixfast1810, label %fixslow1811
fixfast1810:
  %t7645 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7646 = extractvalue {i64, i1} %t7645, 0
  %t7647 = extractvalue {i64, i1} %t7645, 1
  br i1 %t7647, label %fixslow1811, label %fixmerge1812
fixslow1811:
  %t7648 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1812
fixmerge1812:
  %t7649 = phi i64 [ %t7646, %fixfast1810 ], [ %t7648, %fixslow1811 ]
  %t7650 = musttail call fastcc i64 @"scheme.base:code_1287"(i64 %self, i64 3, i64 %t7633, i64 %t7641, i64 %t7649, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7650
else1803:
  %t7651 = or i64 %a0, 8
  %t7652 = and i64 %t7651, 7
  %t7653 = icmp eq i64 %t7652, 0
  br i1 %t7653, label %fixfast1813, label %fixslow1814
fixfast1813:
  %t7654 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7655 = extractvalue {i64, i1} %t7654, 0
  %t7656 = extractvalue {i64, i1} %t7654, 1
  br i1 %t7656, label %fixslow1814, label %fixmerge1815
fixslow1814:
  %t7657 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1815
fixmerge1815:
  %t7658 = phi i64 [ %t7655, %fixfast1813 ], [ %t7657, %fixslow1814 ]
  %t7659 = musttail call fastcc i64 @"scheme.base:code_1287"(i64 %self, i64 3, i64 %t7658, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7659
}

define fastcc i64 @"scheme.base:code:rd-report"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7660 = icmp eq i64 %argc, 4
  br i1 %t7660, label %argok1817, label %arityerr1816
arityerr1816:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.481)
  unreachable
argok1817:
  %t7661 = call i64 @rt_car(i64 %a2)
  %t7662 = call i64 @rt_cdr(i64 %a2)
  %t7663 = load i64, ptr @"emit.internal:rd-fail-pos"
  %t7664 = call fastcc i64 @"emit.internal:code:rd-fail-pos"(i64 %t7663, i64 1, i64 %t7662, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7665 = load i64, ptr @.sym.slot.483
  %t7666 = icmp eq i64 %t7665, 0
  br i1 %t7666, label %intern1818, label %interned1819
intern1818:
  %t7667 = call i64 @rt_intern(ptr @.str.sym.482)
  store i64 %t7667, ptr @.sym.slot.483
  br label %interned1819
interned1819:
  %t7668 = phi i64 [ %t7665, %argok1817 ], [ %t7667, %intern1818 ]
  %t7669 = call i64 @rt_eq_p(i64 %t7661, i64 %t7668)
  %t7670 = icmp ne i64 %t7669, 1
  br i1 %t7670, label %then1820, label %else1821
then1820:
  %t7671 = ptrtoint ptr @.str.obj.485 to i64
  %t7672 = or i64 %t7671, 7
  %t7673 = ptrtoint ptr @.str.obj.487 to i64
  %t7674 = or i64 %t7673, 7
  %t7675 = call i64 @rt_cons(i64 %t7672, i64 %t7674)
  br label %merge1822
else1821:
  %t7676 = load i64, ptr @.sym.slot.489
  %t7677 = icmp eq i64 %t7676, 0
  br i1 %t7677, label %intern1823, label %interned1824
intern1823:
  %t7678 = call i64 @rt_intern(ptr @.str.sym.488)
  store i64 %t7678, ptr @.sym.slot.489
  br label %interned1824
interned1824:
  %t7679 = phi i64 [ %t7676, %else1821 ], [ %t7678, %intern1823 ]
  %t7680 = call i64 @rt_eq_p(i64 %t7661, i64 %t7679)
  %t7681 = icmp ne i64 %t7680, 1
  br i1 %t7681, label %then1825, label %else1826
then1825:
  %t7682 = ptrtoint ptr @.str.obj.491 to i64
  %t7683 = or i64 %t7682, 7
  %t7684 = ptrtoint ptr @.str.obj.487 to i64
  %t7685 = or i64 %t7684, 7
  %t7686 = call i64 @rt_cons(i64 %t7683, i64 %t7685)
  br label %merge1827
else1826:
  %t7687 = load i64, ptr @.sym.slot.493
  %t7688 = icmp eq i64 %t7687, 0
  br i1 %t7688, label %intern1828, label %interned1829
intern1828:
  %t7689 = call i64 @rt_intern(ptr @.str.sym.492)
  store i64 %t7689, ptr @.sym.slot.493
  br label %interned1829
interned1829:
  %t7690 = phi i64 [ %t7687, %else1826 ], [ %t7689, %intern1828 ]
  %t7691 = call i64 @rt_eq_p(i64 %t7661, i64 %t7690)
  %t7692 = icmp ne i64 %t7691, 1
  br i1 %t7692, label %then1830, label %else1831
then1830:
  %t7693 = ptrtoint ptr @.str.obj.495 to i64
  %t7694 = or i64 %t7693, 7
  %t7695 = call i64 @rt_string_ref(i64 %a0, i64 %t7664)
  %t7696 = call i64 @rt_char_to_integer(i64 %t7695)
  %t7697 = or i64 %t7696, 728
  %t7698 = and i64 %t7697, 7
  %t7699 = icmp eq i64 %t7698, 0
  br i1 %t7699, label %fixfast1833, label %fixslow1834
fixfast1833:
  %t7700 = icmp eq i64 %t7696, 728
  %t7701 = select i1 %t7700, i64 257, i64 1
  br label %fixmerge1835
fixslow1834:
  %t7702 = call i64 @rt_num_eq(i64 %t7696, i64 728)
  br label %fixmerge1835
fixmerge1835:
  %t7703 = phi i64 [ %t7701, %fixfast1833 ], [ %t7702, %fixslow1834 ]
  %t7704 = icmp ne i64 %t7703, 1
  br i1 %t7704, label %then1836, label %else1837
then1836:
  %t7705 = ptrtoint ptr @.str.obj.497 to i64
  %t7706 = or i64 %t7705, 7
  br label %merge1838
else1837:
  %t7707 = or i64 %t7696, 280
  %t7708 = and i64 %t7707, 7
  %t7709 = icmp eq i64 %t7708, 0
  br i1 %t7709, label %fixfast1839, label %fixslow1840
fixfast1839:
  %t7710 = icmp eq i64 %t7696, 280
  %t7711 = select i1 %t7710, i64 257, i64 1
  br label %fixmerge1841
fixslow1840:
  %t7712 = call i64 @rt_num_eq(i64 %t7696, i64 280)
  br label %fixmerge1841
fixmerge1841:
  %t7713 = phi i64 [ %t7711, %fixfast1839 ], [ %t7712, %fixslow1840 ]
  %t7714 = icmp ne i64 %t7713, 1
  br i1 %t7714, label %then1842, label %else1843
then1842:
  %t7715 = or i64 %t7664, 8
  %t7716 = and i64 %t7715, 7
  %t7717 = icmp eq i64 %t7716, 0
  br i1 %t7717, label %fixfast1845, label %fixslow1846
fixfast1845:
  %t7718 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7664, i64 8)
  %t7719 = extractvalue {i64, i1} %t7718, 0
  %t7720 = extractvalue {i64, i1} %t7718, 1
  br i1 %t7720, label %fixslow1846, label %fixmerge1847
fixslow1846:
  %t7721 = call i64 @rt_add(i64 %t7664, i64 8)
  br label %fixmerge1847
fixmerge1847:
  %t7722 = phi i64 [ %t7719, %fixfast1845 ], [ %t7721, %fixslow1846 ]
  %t7723 = or i64 %t7722, %a1
  %t7724 = and i64 %t7723, 7
  %t7725 = icmp eq i64 %t7724, 0
  br i1 %t7725, label %fixfast1848, label %fixslow1849
fixfast1848:
  %t7726 = icmp slt i64 %t7722, %a1
  %t7727 = select i1 %t7726, i64 257, i64 1
  br label %fixmerge1850
fixslow1849:
  %t7728 = call i64 @rt_lt(i64 %t7722, i64 %a1)
  br label %fixmerge1850
fixmerge1850:
  %t7729 = phi i64 [ %t7727, %fixfast1848 ], [ %t7728, %fixslow1849 ]
  %t7730 = icmp ne i64 %t7729, 1
  br i1 %t7730, label %then1851, label %else1852
then1851:
  %t7731 = or i64 %t7664, 8
  %t7732 = and i64 %t7731, 7
  %t7733 = icmp eq i64 %t7732, 0
  br i1 %t7733, label %fixfast1854, label %fixslow1855
fixfast1854:
  %t7734 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7664, i64 8)
  %t7735 = extractvalue {i64, i1} %t7734, 0
  %t7736 = extractvalue {i64, i1} %t7734, 1
  br i1 %t7736, label %fixslow1855, label %fixmerge1856
fixslow1855:
  %t7737 = call i64 @rt_add(i64 %t7664, i64 8)
  br label %fixmerge1856
fixmerge1856:
  %t7738 = phi i64 [ %t7735, %fixfast1854 ], [ %t7737, %fixslow1855 ]
  %t7739 = call i64 @rt_string_ref(i64 %a0, i64 %t7738)
  %t7740 = call i64 @rt_char_to_integer(i64 %t7739)
  %t7741 = or i64 %t7740, 936
  %t7742 = and i64 %t7741, 7
  %t7743 = icmp eq i64 %t7742, 0
  br i1 %t7743, label %fixfast1857, label %fixslow1858
fixfast1857:
  %t7744 = icmp eq i64 %t7740, 936
  %t7745 = select i1 %t7744, i64 257, i64 1
  br label %fixmerge1859
fixslow1858:
  %t7746 = call i64 @rt_num_eq(i64 %t7740, i64 936)
  br label %fixmerge1859
fixmerge1859:
  %t7747 = phi i64 [ %t7745, %fixfast1857 ], [ %t7746, %fixslow1858 ]
  br label %merge1853
else1852:
  br label %merge1853
merge1853:
  %t7748 = phi i64 [ %t7747, %fixmerge1859 ], [ 1, %else1852 ]
  br label %merge1844
else1843:
  br label %merge1844
merge1844:
  %t7749 = phi i64 [ %t7748, %merge1853 ], [ 1, %else1843 ]
  %t7750 = icmp ne i64 %t7749, 1
  br i1 %t7750, label %then1860, label %else1861
then1860:
  %t7751 = ptrtoint ptr @.str.obj.499 to i64
  %t7752 = or i64 %t7751, 7
  br label %merge1862
else1861:
  %t7753 = or i64 %t7696, 280
  %t7754 = and i64 %t7753, 7
  %t7755 = icmp eq i64 %t7754, 0
  br i1 %t7755, label %fixfast1863, label %fixslow1864
fixfast1863:
  %t7756 = icmp eq i64 %t7696, 280
  %t7757 = select i1 %t7756, i64 257, i64 1
  br label %fixmerge1865
fixslow1864:
  %t7758 = call i64 @rt_num_eq(i64 %t7696, i64 280)
  br label %fixmerge1865
fixmerge1865:
  %t7759 = phi i64 [ %t7757, %fixfast1863 ], [ %t7758, %fixslow1864 ]
  %t7760 = icmp ne i64 %t7759, 1
  br i1 %t7760, label %then1866, label %else1867
then1866:
  %t7761 = ptrtoint ptr @.str.obj.501 to i64
  %t7762 = or i64 %t7761, 7
  br label %merge1868
else1867:
  %t7763 = ptrtoint ptr @.str.obj.503 to i64
  %t7764 = or i64 %t7763, 7
  br label %merge1868
merge1868:
  %t7765 = phi i64 [ %t7762, %then1866 ], [ %t7764, %else1867 ]
  br label %merge1862
merge1862:
  %t7766 = phi i64 [ %t7752, %then1860 ], [ %t7765, %merge1868 ]
  br label %merge1838
merge1838:
  %t7767 = phi i64 [ %t7706, %then1836 ], [ %t7766, %merge1862 ]
  %t7768 = call i64 @rt_string_append(i64 %t7694, i64 %t7767)
  %t7769 = ptrtoint ptr @.str.obj.487 to i64
  %t7770 = or i64 %t7769, 7
  %t7771 = call i64 @rt_cons(i64 %t7768, i64 %t7770)
  br label %merge1832
else1831:
  %t7772 = load i64, ptr @.sym.slot.505
  %t7773 = icmp eq i64 %t7772, 0
  br i1 %t7773, label %intern1869, label %interned1870
intern1869:
  %t7774 = call i64 @rt_intern(ptr @.str.sym.504)
  store i64 %t7774, ptr @.sym.slot.505
  br label %interned1870
interned1870:
  %t7775 = phi i64 [ %t7772, %else1831 ], [ %t7774, %intern1869 ]
  %t7776 = call i64 @rt_eq_p(i64 %t7661, i64 %t7775)
  %t7777 = icmp ne i64 %t7776, 1
  br i1 %t7777, label %then1871, label %else1872
then1871:
  %t7778 = ptrtoint ptr @.str.obj.507 to i64
  %t7779 = or i64 %t7778, 7
  %t7780 = ptrtoint ptr @.str.obj.487 to i64
  %t7781 = or i64 %t7780, 7
  %t7782 = call i64 @rt_cons(i64 %t7779, i64 %t7781)
  br label %merge1873
else1872:
  %t7783 = load i64, ptr @.sym.slot.509
  %t7784 = icmp eq i64 %t7783, 0
  br i1 %t7784, label %intern1874, label %interned1875
intern1874:
  %t7785 = call i64 @rt_intern(ptr @.str.sym.508)
  store i64 %t7785, ptr @.sym.slot.509
  br label %interned1875
interned1875:
  %t7786 = phi i64 [ %t7783, %else1872 ], [ %t7785, %intern1874 ]
  %t7787 = call i64 @rt_eq_p(i64 %t7661, i64 %t7786)
  %t7788 = icmp ne i64 %t7787, 1
  br i1 %t7788, label %then1876, label %else1877
then1876:
  %t7789 = ptrtoint ptr @.str.obj.511 to i64
  %t7790 = or i64 %t7789, 7
  %t7791 = call i64 @rt_cons(i64 %t7790, i64 1)
  br label %merge1878
else1877:
  %t7792 = load i64, ptr @.sym.slot.513
  %t7793 = icmp eq i64 %t7792, 0
  br i1 %t7793, label %intern1879, label %interned1880
intern1879:
  %t7794 = call i64 @rt_intern(ptr @.str.sym.512)
  store i64 %t7794, ptr @.sym.slot.513
  br label %interned1880
interned1880:
  %t7795 = phi i64 [ %t7792, %else1877 ], [ %t7794, %intern1879 ]
  %t7796 = call i64 @rt_eq_p(i64 %t7661, i64 %t7795)
  %t7797 = icmp ne i64 %t7796, 1
  br i1 %t7797, label %then1881, label %else1882
then1881:
  %t7798 = ptrtoint ptr @.str.obj.515 to i64
  %t7799 = or i64 %t7798, 7
  %t7800 = call i64 @rt_cons(i64 %t7799, i64 1)
  br label %merge1883
else1882:
  %t7801 = load i64, ptr @.sym.slot.517
  %t7802 = icmp eq i64 %t7801, 0
  br i1 %t7802, label %intern1884, label %interned1885
intern1884:
  %t7803 = call i64 @rt_intern(ptr @.str.sym.516)
  store i64 %t7803, ptr @.sym.slot.517
  br label %interned1885
interned1885:
  %t7804 = phi i64 [ %t7801, %else1882 ], [ %t7803, %intern1884 ]
  %t7805 = call i64 @rt_eq_p(i64 %t7661, i64 %t7804)
  %t7806 = icmp ne i64 %t7805, 1
  br i1 %t7806, label %then1886, label %else1887
then1886:
  %t7807 = ptrtoint ptr @.str.obj.519 to i64
  %t7808 = or i64 %t7807, 7
  %t7809 = call i64 @rt_cons(i64 %t7808, i64 1)
  br label %merge1888
else1887:
  %t7810 = load i64, ptr @.sym.slot.521
  %t7811 = icmp eq i64 %t7810, 0
  br i1 %t7811, label %intern1889, label %interned1890
intern1889:
  %t7812 = call i64 @rt_intern(ptr @.str.sym.520)
  store i64 %t7812, ptr @.sym.slot.521
  br label %interned1890
interned1890:
  %t7813 = phi i64 [ %t7810, %else1887 ], [ %t7812, %intern1889 ]
  %t7814 = call i64 @rt_eq_p(i64 %t7661, i64 %t7813)
  %t7815 = icmp ne i64 %t7814, 1
  br i1 %t7815, label %then1891, label %else1892
then1891:
  %t7816 = ptrtoint ptr @.str.obj.523 to i64
  %t7817 = or i64 %t7816, 7
  %t7818 = call i64 @rt_cons(i64 %t7817, i64 1)
  br label %merge1893
else1892:
  %t7819 = load i64, ptr @.sym.slot.525
  %t7820 = icmp eq i64 %t7819, 0
  br i1 %t7820, label %intern1894, label %interned1895
intern1894:
  %t7821 = call i64 @rt_intern(ptr @.str.sym.524)
  store i64 %t7821, ptr @.sym.slot.525
  br label %interned1895
interned1895:
  %t7822 = phi i64 [ %t7819, %else1892 ], [ %t7821, %intern1894 ]
  %t7823 = call i64 @rt_eq_p(i64 %t7661, i64 %t7822)
  %t7824 = icmp ne i64 %t7823, 1
  br i1 %t7824, label %then1896, label %else1897
then1896:
  %t7825 = ptrtoint ptr @.str.obj.527 to i64
  %t7826 = or i64 %t7825, 7
  %t7827 = call i64 @rt_cons(i64 %t7826, i64 1)
  br label %merge1898
else1897:
  %t7828 = load i64, ptr @.sym.slot.529
  %t7829 = icmp eq i64 %t7828, 0
  br i1 %t7829, label %intern1899, label %interned1900
intern1899:
  %t7830 = call i64 @rt_intern(ptr @.str.sym.528)
  store i64 %t7830, ptr @.sym.slot.529
  br label %interned1900
interned1900:
  %t7831 = phi i64 [ %t7828, %else1897 ], [ %t7830, %intern1899 ]
  %t7832 = call i64 @rt_eq_p(i64 %t7661, i64 %t7831)
  %t7833 = icmp ne i64 %t7832, 1
  br i1 %t7833, label %then1901, label %else1902
then1901:
  %t7834 = ptrtoint ptr @.str.obj.531 to i64
  %t7835 = or i64 %t7834, 7
  %t7836 = call i64 @rt_cons(i64 %t7835, i64 1)
  br label %merge1903
else1902:
  %t7837 = load i64, ptr @.sym.slot.533
  %t7838 = icmp eq i64 %t7837, 0
  br i1 %t7838, label %intern1904, label %interned1905
intern1904:
  %t7839 = call i64 @rt_intern(ptr @.str.sym.532)
  store i64 %t7839, ptr @.sym.slot.533
  br label %interned1905
interned1905:
  %t7840 = phi i64 [ %t7837, %else1902 ], [ %t7839, %intern1904 ]
  %t7841 = call i64 @rt_eq_p(i64 %t7661, i64 %t7840)
  %t7842 = icmp ne i64 %t7841, 1
  br i1 %t7842, label %then1906, label %else1907
then1906:
  %t7843 = ptrtoint ptr @.str.obj.535 to i64
  %t7844 = or i64 %t7843, 7
  %t7845 = ptrtoint ptr @.str.obj.537 to i64
  %t7846 = or i64 %t7845, 7
  %t7847 = call i64 @rt_cons(i64 %t7844, i64 %t7846)
  br label %merge1908
else1907:
  %t7848 = load i64, ptr @.sym.slot.539
  %t7849 = icmp eq i64 %t7848, 0
  br i1 %t7849, label %intern1909, label %interned1910
intern1909:
  %t7850 = call i64 @rt_intern(ptr @.str.sym.538)
  store i64 %t7850, ptr @.sym.slot.539
  br label %interned1910
interned1910:
  %t7851 = phi i64 [ %t7848, %else1907 ], [ %t7850, %intern1909 ]
  %t7852 = call i64 @rt_eq_p(i64 %t7661, i64 %t7851)
  %t7853 = icmp ne i64 %t7852, 1
  br i1 %t7853, label %then1911, label %else1912
then1911:
  %t7854 = ptrtoint ptr @.str.obj.541 to i64
  %t7855 = or i64 %t7854, 7
  %t7856 = ptrtoint ptr @.str.obj.537 to i64
  %t7857 = or i64 %t7856, 7
  %t7858 = call i64 @rt_cons(i64 %t7855, i64 %t7857)
  br label %merge1913
else1912:
  %t7859 = load i64, ptr @.sym.slot.543
  %t7860 = icmp eq i64 %t7859, 0
  br i1 %t7860, label %intern1914, label %interned1915
intern1914:
  %t7861 = call i64 @rt_intern(ptr @.str.sym.542)
  store i64 %t7861, ptr @.sym.slot.543
  br label %interned1915
interned1915:
  %t7862 = phi i64 [ %t7859, %else1912 ], [ %t7861, %intern1914 ]
  %t7863 = call i64 @rt_eq_p(i64 %t7661, i64 %t7862)
  %t7864 = icmp ne i64 %t7863, 1
  br i1 %t7864, label %then1916, label %else1917
then1916:
  %t7865 = ptrtoint ptr @.str.obj.545 to i64
  %t7866 = or i64 %t7865, 7
  %t7867 = ptrtoint ptr @.str.obj.547 to i64
  %t7868 = or i64 %t7867, 7
  %t7869 = call i64 @rt_string_append(i64 %t7866, i64 %t7868)
  %t7870 = call i64 @rt_cons(i64 %t7869, i64 1)
  br label %merge1918
else1917:
  %t7871 = ptrtoint ptr @.str.obj.549 to i64
  %t7872 = or i64 %t7871, 7
  %t7873 = call i64 @rt_cons(i64 %t7872, i64 1)
  br label %merge1918
merge1918:
  %t7874 = phi i64 [ %t7870, %then1916 ], [ %t7873, %else1917 ]
  br label %merge1913
merge1913:
  %t7875 = phi i64 [ %t7858, %then1911 ], [ %t7874, %merge1918 ]
  br label %merge1908
merge1908:
  %t7876 = phi i64 [ %t7847, %then1906 ], [ %t7875, %merge1913 ]
  br label %merge1903
merge1903:
  %t7877 = phi i64 [ %t7836, %then1901 ], [ %t7876, %merge1908 ]
  br label %merge1898
merge1898:
  %t7878 = phi i64 [ %t7827, %then1896 ], [ %t7877, %merge1903 ]
  br label %merge1893
merge1893:
  %t7879 = phi i64 [ %t7818, %then1891 ], [ %t7878, %merge1898 ]
  br label %merge1888
merge1888:
  %t7880 = phi i64 [ %t7809, %then1886 ], [ %t7879, %merge1893 ]
  br label %merge1883
merge1883:
  %t7881 = phi i64 [ %t7800, %then1881 ], [ %t7880, %merge1888 ]
  br label %merge1878
merge1878:
  %t7882 = phi i64 [ %t7791, %then1876 ], [ %t7881, %merge1883 ]
  br label %merge1873
merge1873:
  %t7883 = phi i64 [ %t7782, %then1871 ], [ %t7882, %merge1878 ]
  br label %merge1832
merge1832:
  %t7884 = phi i64 [ %t7771, %merge1838 ], [ %t7883, %merge1873 ]
  br label %merge1827
merge1827:
  %t7885 = phi i64 [ %t7686, %then1825 ], [ %t7884, %merge1832 ]
  br label %merge1822
merge1822:
  %t7886 = phi i64 [ %t7675, %then1820 ], [ %t7885, %merge1827 ]
  %t7887 = call i64 @rt_car(i64 %t7886)
  %t7888 = call i64 @rt_cdr(i64 %t7886)
  %t7889 = icmp ne i64 %a3, 1
  br i1 %t7889, label %then1919, label %else1920
then1919:
  %t7890 = call ptr @rt_alloc_words(i64 5)
  %t7891 = ptrtoint ptr %t7890 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1287" to i64), ptr %t7890
  %t7892 = or i64 %t7891, 4
  %t7893 = getelementptr i64, ptr %t7890, i64 1
  store i64 %t7664, ptr %t7893
  %t7894 = getelementptr i64, ptr %t7890, i64 2
  store i64 %a3, ptr %t7894
  %t7895 = getelementptr i64, ptr %t7890, i64 3
  store i64 %a0, ptr %t7895
  %t7896 = getelementptr i64, ptr %t7890, i64 4
  store i64 %t7892, ptr %t7896
  %t7897 = call fastcc i64 @"scheme.base:code_1287"(i64 %t7892, i64 3, i64 0, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7898 = icmp ne i64 %t7888, 1
  br i1 %t7898, label %then1921, label %else1922
then1921:
  %t7899 = call i64 @rt_string_append(i64 %t7897, i64 %t7887)
  %t7900 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7900)
  %t7901 = and i64 %t7900, -8
  %t7902 = inttoptr i64 %t7901 to ptr
  %t7903 = load i64, ptr %t7902
  %t7904 = inttoptr i64 %t7903 to ptr
  %t7905 = musttail call fastcc i64 %t7904(i64 %t7900, i64 1, i64 %t7899, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7905
else1922:
  %t7906 = call i64 @rt_string_append(i64 %t7897, i64 %t7887)
  %t7907 = load i64, ptr @"emit.internal:rd-token-at"
  %t7908 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t7907, i64 3, i64 %a0, i64 %a1, i64 %t7664, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7909 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7909)
  %t7910 = and i64 %t7909, -8
  %t7911 = inttoptr i64 %t7910 to ptr
  %t7912 = load i64, ptr %t7911
  %t7913 = inttoptr i64 %t7912 to ptr
  %t7914 = musttail call fastcc i64 %t7913(i64 %t7909, i64 2, i64 %t7906, i64 %t7908, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7914
else1920:
  %t7915 = icmp ne i64 %t7888, 1
  br i1 %t7915, label %then1923, label %else1924
then1923:
  %t7916 = load i64, ptr @.sym.slot.206
  %t7917 = icmp eq i64 %t7916, 0
  br i1 %t7917, label %intern1925, label %interned1926
intern1925:
  %t7918 = call i64 @rt_intern(ptr @.str.sym.205)
  store i64 %t7918, ptr @.sym.slot.206
  br label %interned1926
interned1926:
  %t7919 = phi i64 [ %t7916, %then1923 ], [ %t7918, %intern1925 ]
  %t7920 = call i64 @rt_string_append(i64 %t7887, i64 %t7888)
  %t7921 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7921)
  %t7922 = and i64 %t7921, -8
  %t7923 = inttoptr i64 %t7922 to ptr
  %t7924 = load i64, ptr %t7923
  %t7925 = inttoptr i64 %t7924 to ptr
  %t7926 = musttail call fastcc i64 %t7925(i64 %t7921, i64 3, i64 %t7919, i64 %t7920, i64 %t7664, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7926
else1924:
  %t7927 = load i64, ptr @.sym.slot.206
  %t7928 = icmp eq i64 %t7927, 0
  br i1 %t7928, label %intern1927, label %interned1928
intern1927:
  %t7929 = call i64 @rt_intern(ptr @.str.sym.205)
  store i64 %t7929, ptr @.sym.slot.206
  br label %interned1928
interned1928:
  %t7930 = phi i64 [ %t7927, %else1924 ], [ %t7929, %intern1927 ]
  %t7931 = load i64, ptr @"emit.internal:rd-token-at"
  %t7932 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t7931, i64 3, i64 %a0, i64 %a1, i64 %t7664, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7933 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7933)
  %t7934 = and i64 %t7933, -8
  %t7935 = inttoptr i64 %t7934 to ptr
  %t7936 = load i64, ptr %t7935
  %t7937 = inttoptr i64 %t7936 to ptr
  %t7938 = musttail call fastcc i64 %t7937(i64 %t7933, i64 3, i64 %t7930, i64 %t7887, i64 %t7932, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7938
}

define fastcc i64 @"scheme.base:code:port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7942 = icmp eq i64 %argc, 1
  br i1 %t7942, label %argok1930, label %arityerr1929
arityerr1929:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.551)
  unreachable
argok1930:
  %t7943 = load i64, ptr @"emit.internal:%port-rtd"
  %t7944 = call fastcc i64 @"emit.internal:code:%port-rtd"(i64 %t7943, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7945 = call i64 @rt_record_of_type_p(i64 %a0, i64 %t7944)
  ret i64 %t7945
}

define fastcc i64 @"scheme.base:code:input-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7949 = icmp eq i64 %argc, 1
  br i1 %t7949, label %argok1932, label %arityerr1931
arityerr1931:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.553)
  unreachable
argok1932:
  %t7950 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t7950)
  %t7951 = and i64 %t7950, -8
  %t7952 = inttoptr i64 %t7951 to ptr
  %t7953 = load i64, ptr %t7952
  %t7954 = inttoptr i64 %t7953 to ptr
  %t7955 = call fastcc i64%t7954(i64 %t7950, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7956 = icmp ne i64 %t7955, 1
  br i1 %t7956, label %then1933, label %else1934
then1933:
  %t7957 = call i64 @rt_record_ref(i64 %a0, i64 8)
  ret i64 %t7957
else1934:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:output-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7961 = icmp eq i64 %argc, 1
  br i1 %t7961, label %argok1936, label %arityerr1935
arityerr1935:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.555)
  unreachable
argok1936:
  %t7962 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t7962)
  %t7963 = and i64 %t7962, -8
  %t7964 = inttoptr i64 %t7963 to ptr
  %t7965 = load i64, ptr %t7964
  %t7966 = inttoptr i64 %t7965 to ptr
  %t7967 = call fastcc i64%t7966(i64 %t7962, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7968 = icmp ne i64 %t7967, 1
  br i1 %t7968, label %then1937, label %else1938
then1937:
  %t7969 = call i64 @rt_record_ref(i64 %a0, i64 8)
  %t7970 = call i64 @rt_not(i64 %t7969)
  ret i64 %t7970
else1938:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:textual-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7974 = icmp eq i64 %argc, 1
  br i1 %t7974, label %argok1940, label %arityerr1939
arityerr1939:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.557)
  unreachable
argok1940:
  %t7975 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t7975)
  %t7976 = and i64 %t7975, -8
  %t7977 = inttoptr i64 %t7976 to ptr
  %t7978 = load i64, ptr %t7977
  %t7979 = inttoptr i64 %t7978 to ptr
  %t7980 = call fastcc i64%t7979(i64 %t7975, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7981 = icmp ne i64 %t7980, 1
  br i1 %t7981, label %then1941, label %else1942
then1941:
  %t7982 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t7983 = call i64 @rt_not(i64 %t7982)
  ret i64 %t7983
else1942:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:binary-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7987 = icmp eq i64 %argc, 1
  br i1 %t7987, label %argok1944, label %arityerr1943
arityerr1943:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.559)
  unreachable
argok1944:
  %t7988 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t7988)
  %t7989 = and i64 %t7988, -8
  %t7990 = inttoptr i64 %t7989 to ptr
  %t7991 = load i64, ptr %t7990
  %t7992 = inttoptr i64 %t7991 to ptr
  %t7993 = call fastcc i64%t7992(i64 %t7988, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7994 = icmp ne i64 %t7993, 1
  br i1 %t7994, label %then1945, label %else1946
then1945:
  %t7995 = call i64 @rt_record_ref(i64 %a0, i64 56)
  ret i64 %t7995
else1946:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:input-port-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7999 = icmp eq i64 %argc, 1
  br i1 %t7999, label %argok1948, label %arityerr1947
arityerr1947:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.561)
  unreachable
argok1948:
  %t8000 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t8000)
  %t8001 = and i64 %t8000, -8
  %t8002 = inttoptr i64 %t8001 to ptr
  %t8003 = load i64, ptr %t8002
  %t8004 = inttoptr i64 %t8003 to ptr
  %t8005 = call fastcc i64%t8004(i64 %t8000, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8006 = icmp ne i64 %t8005, 1
  br i1 %t8006, label %then1949, label %else1950
then1949:
  %t8007 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8008 = call i64 @rt_not(i64 %t8007)
  ret i64 %t8008
else1950:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:output-port-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8012 = icmp eq i64 %argc, 1
  br i1 %t8012, label %argok1952, label %arityerr1951
arityerr1951:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.563)
  unreachable
argok1952:
  %t8013 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8013)
  %t8014 = and i64 %t8013, -8
  %t8015 = inttoptr i64 %t8014 to ptr
  %t8016 = load i64, ptr %t8015
  %t8017 = inttoptr i64 %t8016 to ptr
  %t8018 = call fastcc i64%t8017(i64 %t8013, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8019 = icmp ne i64 %t8018, 1
  br i1 %t8019, label %then1953, label %else1954
then1953:
  %t8020 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8021 = call i64 @rt_not(i64 %t8020)
  ret i64 %t8021
else1954:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:%check-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8025 = icmp eq i64 %argc, 2
  br i1 %t8025, label %argok1956, label %arityerr1955
arityerr1955:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.565)
  unreachable
argok1956:
  %t8026 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t8026)
  %t8027 = and i64 %t8026, -8
  %t8028 = inttoptr i64 %t8027 to ptr
  %t8029 = load i64, ptr %t8028
  %t8030 = inttoptr i64 %t8029 to ptr
  %t8031 = call fastcc i64%t8030(i64 %t8026, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8032 = call i64 @rt_not(i64 %t8031)
  %t8033 = icmp ne i64 %t8032, 1
  br i1 %t8033, label %then1957, label %else1958
then1957:
  %t8034 = ptrtoint ptr @.str.obj.567 to i64
  %t8035 = or i64 %t8034, 7
  %t8036 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8036)
  %t8037 = and i64 %t8036, -8
  %t8038 = inttoptr i64 %t8037 to ptr
  %t8039 = load i64, ptr %t8038
  %t8040 = inttoptr i64 %t8039 to ptr
  %t8041 = musttail call fastcc i64 %t8040(i64 %t8036, i64 3, i64 %a1, i64 %t8035, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8041
else1958:
  %t8042 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8043 = icmp ne i64 %t8042, 1
  br i1 %t8043, label %then1959, label %else1960
then1959:
  %t8044 = ptrtoint ptr @.str.obj.569 to i64
  %t8045 = or i64 %t8044, 7
  %t8046 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8046)
  %t8047 = and i64 %t8046, -8
  %t8048 = inttoptr i64 %t8047 to ptr
  %t8049 = load i64, ptr %t8048
  %t8050 = inttoptr i64 %t8049 to ptr
  %t8051 = musttail call fastcc i64 %t8050(i64 %t8046, i64 3, i64 %a1, i64 %t8045, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8051
else1960:
  %t8052 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t8053 = icmp ne i64 %t8052, 1
  br i1 %t8053, label %then1961, label %else1962
then1961:
  %t8054 = ptrtoint ptr @.str.obj.571 to i64
  %t8055 = or i64 %t8054, 7
  %t8056 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8056)
  %t8057 = and i64 %t8056, -8
  %t8058 = inttoptr i64 %t8057 to ptr
  %t8059 = load i64, ptr %t8058
  %t8060 = inttoptr i64 %t8059 to ptr
  %t8061 = musttail call fastcc i64 %t8060(i64 %t8056, i64 3, i64 %a1, i64 %t8055, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8061
else1962:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:%input-port-arg1"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8065 = icmp eq i64 %argc, 3
  br i1 %t8065, label %argok1964, label %arityerr1963
arityerr1963:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.573)
  unreachable
argok1964:
  %t8066 = call i64 @rt_null_p(i64 %a1)
  %t8067 = icmp ne i64 %t8066, 1
  br i1 %t8067, label %then1965, label %else1966
then1965:
  %t8068 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8068)
  %t8069 = and i64 %t8068, -8
  %t8070 = inttoptr i64 %t8069 to ptr
  %t8071 = load i64, ptr %t8070
  %t8072 = inttoptr i64 %t8071 to ptr
  %t8073 = musttail call fastcc i64 %t8072(i64 %t8068, i64 2, i64 %a0, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8073
else1966:
  %t8074 = ptrtoint ptr @.str.obj.575 to i64
  %t8075 = or i64 %t8074, 7
  %t8076 = call i64 @rt_cons(i64 %a0, i64 %a1)
  %t8077 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8077)
  %t8078 = and i64 %t8077, -8
  %t8079 = inttoptr i64 %t8078 to ptr
  %t8080 = load i64, ptr %t8079
  %t8081 = inttoptr i64 %t8080 to ptr
  %t8082 = musttail call fastcc i64 %t8081(i64 %t8077, i64 3, i64 %a2, i64 %t8075, i64 %t8076, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8082
}

define fastcc i64 @"scheme.base:code:%check-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8086 = icmp eq i64 %argc, 2
  br i1 %t8086, label %argok1968, label %arityerr1967
arityerr1967:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.577)
  unreachable
argok1968:
  %t8087 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8087)
  %t8088 = and i64 %t8087, -8
  %t8089 = inttoptr i64 %t8088 to ptr
  %t8090 = load i64, ptr %t8089
  %t8091 = inttoptr i64 %t8090 to ptr
  %t8092 = call fastcc i64%t8091(i64 %t8087, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8093 = call i64 @rt_not(i64 %t8092)
  %t8094 = icmp ne i64 %t8093, 1
  br i1 %t8094, label %then1969, label %else1970
then1969:
  %t8095 = ptrtoint ptr @.str.obj.579 to i64
  %t8096 = or i64 %t8095, 7
  %t8097 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8097)
  %t8098 = and i64 %t8097, -8
  %t8099 = inttoptr i64 %t8098 to ptr
  %t8100 = load i64, ptr %t8099
  %t8101 = inttoptr i64 %t8100 to ptr
  %t8102 = musttail call fastcc i64 %t8101(i64 %t8097, i64 3, i64 %a1, i64 %t8096, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8102
else1970:
  %t8103 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8104 = icmp ne i64 %t8103, 1
  br i1 %t8104, label %then1971, label %else1972
then1971:
  %t8105 = ptrtoint ptr @.str.obj.569 to i64
  %t8106 = or i64 %t8105, 7
  %t8107 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8107)
  %t8108 = and i64 %t8107, -8
  %t8109 = inttoptr i64 %t8108 to ptr
  %t8110 = load i64, ptr %t8109
  %t8111 = inttoptr i64 %t8110 to ptr
  %t8112 = musttail call fastcc i64 %t8111(i64 %t8107, i64 3, i64 %a1, i64 %t8106, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8112
else1972:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_1323"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8116 = icmp eq i64 %argc, 0
  br i1 %t8116, label %argok1974, label %arityerr1973
arityerr1973:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.581)
  unreachable
argok1974:
  %t8117 = and i64 %self, -8
  %t8118 = inttoptr i64 %t8117 to ptr
  %t8119 = getelementptr i64, ptr %t8118, i64 1
  %t8120 = load i64, ptr %t8119
  %t8121 = call i64 @rt_record_ref(i64 %t8120, i64 16)
  %t8122 = and i64 %self, -8
  %t8123 = inttoptr i64 %t8122 to ptr
  %t8124 = getelementptr i64, ptr %t8123, i64 2
  %t8125 = load i64, ptr %t8124
  %t8126 = call i64 @rt_string_length(i64 %t8121)
  %t8127 = or i64 %t8125, %t8126
  %t8128 = and i64 %t8127, 7
  %t8129 = icmp eq i64 %t8128, 0
  br i1 %t8129, label %fixfast1975, label %fixslow1976
fixfast1975:
  %t8130 = icmp slt i64 %t8125, %t8126
  %t8131 = select i1 %t8130, i64 257, i64 1
  br label %fixmerge1977
fixslow1976:
  %t8132 = call i64 @rt_lt(i64 %t8125, i64 %t8126)
  br label %fixmerge1977
fixmerge1977:
  %t8133 = phi i64 [ %t8131, %fixfast1975 ], [ %t8132, %fixslow1976 ]
  %t8134 = icmp ne i64 %t8133, 1
  br i1 %t8134, label %then1978, label %else1979
then1978:
  ret i64 %t8121
else1979:
  %t8135 = and i64 %self, -8
  %t8136 = inttoptr i64 %t8135 to ptr
  %t8137 = getelementptr i64, ptr %t8136, i64 1
  %t8138 = load i64, ptr %t8137
  %t8139 = call i64 @rt_stdin_refill(i64 %t8138)
  %t8140 = icmp ne i64 %t8139, 1
  br i1 %t8140, label %then1980, label %else1981
then1980:
  %t8141 = and i64 %self, -8
  %t8142 = inttoptr i64 %t8141 to ptr
  %t8143 = getelementptr i64, ptr %t8142, i64 1
  %t8144 = load i64, ptr %t8143
  %t8145 = call i64 @rt_record_set(i64 %t8144, i64 16, i64 %t8139)
  %t8146 = musttail call fastcc i64 @"scheme.base:code_1323"(i64 %self, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8146
else1981:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_1321"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8147 = icmp eq i64 %argc, 1
  br i1 %t8147, label %argok1983, label %arityerr1982
arityerr1982:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok1983:
  %t8148 = call ptr @rt_alloc_words(i64 4)
  %t8149 = ptrtoint ptr %t8148 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1323" to i64), ptr %t8148
  %t8150 = or i64 %t8149, 4
  %t8151 = and i64 %self, -8
  %t8152 = inttoptr i64 %t8151 to ptr
  %t8153 = getelementptr i64, ptr %t8152, i64 1
  %t8154 = load i64, ptr %t8153
  %t8155 = getelementptr i64, ptr %t8148, i64 1
  store i64 %t8154, ptr %t8155
  %t8156 = getelementptr i64, ptr %t8148, i64 2
  store i64 %a0, ptr %t8156
  %t8157 = getelementptr i64, ptr %t8148, i64 3
  store i64 %t8150, ptr %t8157
  %t8158 = musttail call fastcc i64 @"scheme.base:code_1323"(i64 %t8150, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8158
}

define fastcc i64 @"scheme.base:code:%stdin-source"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8159 = icmp eq i64 %argc, 1
  br i1 %t8159, label %argok1985, label %arityerr1984
arityerr1984:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.583)
  unreachable
argok1985:
  %t8160 = call ptr @rt_alloc_words(i64 2)
  %t8161 = ptrtoint ptr %t8160 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1321" to i64), ptr %t8160
  %t8162 = getelementptr i64, ptr %t8160, i64 1
  store i64 %a0, ptr %t8162
  %t8163 = or i64 %t8161, 4
  ret i64 %t8163
}

define fastcc i64 @"scheme.base:code:open-input-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8167 = icmp eq i64 %argc, 1
  br i1 %t8167, label %argok1987, label %arityerr1986
arityerr1986:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.585)
  unreachable
argok1987:
  %t8168 = load i64, ptr @"emit.internal:%make-port"
  %t8169 = musttail call fastcc i64 @"emit.internal:code:%make-port"(i64 %t8168, i64 6, i64 1, i64 257, i64 %a0, i64 0, i64 257, i64 1, i64 0, i64 0, ptr null)
  ret i64 %t8169
}

define fastcc i64 @"scheme.base:code:%port-has?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8173 = icmp eq i64 %argc, 2
  br i1 %t8173, label %argok1989, label %arityerr1988
arityerr1988:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.587)
  unreachable
argok1989:
  %t8174 = load i64, ptr @"emit.internal:%port-buf"
  %t8175 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8174, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8176 = call i64 @rt_string_length(i64 %t8175)
  %t8177 = or i64 %a1, %t8176
  %t8178 = and i64 %t8177, 7
  %t8179 = icmp eq i64 %t8178, 0
  br i1 %t8179, label %fixfast1990, label %fixslow1991
fixfast1990:
  %t8180 = icmp slt i64 %a1, %t8176
  %t8181 = select i1 %t8180, i64 257, i64 1
  br label %fixmerge1992
fixslow1991:
  %t8182 = call i64 @rt_lt(i64 %a1, i64 %t8176)
  br label %fixmerge1992
fixmerge1992:
  %t8183 = phi i64 [ %t8181, %fixfast1990 ], [ %t8182, %fixslow1991 ]
  %t8184 = icmp ne i64 %t8183, 1
  br i1 %t8184, label %then1993, label %else1994
then1993:
  ret i64 %t8183
else1994:
  %t8185 = load i64, ptr @"emit.internal:%port-more"
  %t8186 = call fastcc i64 @"emit.internal:code:%port-more"(i64 %t8185, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8187 = icmp ne i64 %t8186, 1
  br i1 %t8187, label %then1995, label %else1996
then1995:
  call void @rt_check_callable(i64 %t8186)
  %t8188 = and i64 %t8186, -8
  %t8189 = inttoptr i64 %t8188 to ptr
  %t8190 = load i64, ptr %t8189
  %t8191 = inttoptr i64 %t8190 to ptr
  %t8192 = call fastcc i64%t8191(i64 %t8186, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8193 = icmp ne i64 %t8192, 1
  br i1 %t8193, label %then1997, label %else1998
then1997:
  ret i64 257
else1998:
  ret i64 1
else1996:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:%port-at-eof?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8197 = icmp eq i64 %argc, 1
  br i1 %t8197, label %argok2000, label %arityerr1999
arityerr1999:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.589)
  unreachable
argok2000:
  %t8198 = load i64, ptr @"emit.internal:%port-compact!"
  %t8199 = call fastcc i64 @"emit.internal:code:%port-compact!"(i64 %t8198, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8200 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t8201 = load i64, ptr @"emit.internal:%port-buf"
  %t8202 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8201, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8203 = call i64 @rt_string_length(i64 %t8202)
  %t8204 = or i64 %t8200, %t8203
  %t8205 = and i64 %t8204, 7
  %t8206 = icmp eq i64 %t8205, 0
  br i1 %t8206, label %fixfast2001, label %fixslow2002
fixfast2001:
  %t8207 = icmp slt i64 %t8200, %t8203
  %t8208 = select i1 %t8207, i64 257, i64 1
  br label %fixmerge2003
fixslow2002:
  %t8209 = call i64 @rt_lt(i64 %t8200, i64 %t8203)
  br label %fixmerge2003
fixmerge2003:
  %t8210 = phi i64 [ %t8208, %fixfast2001 ], [ %t8209, %fixslow2002 ]
  %t8211 = icmp ne i64 %t8210, 1
  br i1 %t8211, label %then2004, label %else2005
then2004:
  ret i64 1
else2005:
  %t8212 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t8213 = load i64, ptr @"scheme.base:%port-has?"
  call void @rt_check_callable(i64 %t8213)
  %t8214 = and i64 %t8213, -8
  %t8215 = inttoptr i64 %t8214 to ptr
  %t8216 = load i64, ptr %t8215
  %t8217 = inttoptr i64 %t8216 to ptr
  %t8218 = call fastcc i64%t8217(i64 %t8213, i64 2, i64 %a0, i64 %t8212, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8219 = call i64 @rt_not(i64 %t8218)
  ret i64 %t8219
}

define fastcc i64 @"scheme.base:code:read-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8223 = icmp sge i64 %argc, 0
  br i1 %t8223, label %argok2007, label %arityerr2006
arityerr2006:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.591)
  unreachable
argok2007:
  %t8224 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8224
  %t8225 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8225
  %t8226 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8226
  %t8227 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8227
  %t8228 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8228
  %t8229 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8229
  %t8230 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8230
  %t8231 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8231
  %t8232 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t8233 = call i64 @rt_null_p(i64 %t8232)
  %t8234 = icmp ne i64 %t8233, 1
  br i1 %t8234, label %then2008, label %else2009
then2008:
  %t8235 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8235)
  %t8236 = and i64 %t8235, -8
  %t8237 = inttoptr i64 %t8236 to ptr
  %t8238 = load i64, ptr %t8237
  %t8239 = inttoptr i64 %t8238 to ptr
  %t8240 = call fastcc i64%t8239(i64 %t8235, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8241 = load i64, ptr @.sym.slot.593
  %t8242 = icmp eq i64 %t8241, 0
  br i1 %t8242, label %intern2011, label %interned2012
intern2011:
  %t8243 = call i64 @rt_intern(ptr @.str.sym.592)
  store i64 %t8243, ptr @.sym.slot.593
  br label %interned2012
interned2012:
  %t8244 = phi i64 [ %t8241, %then2008 ], [ %t8243, %intern2011 ]
  %t8245 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8245)
  %t8246 = and i64 %t8245, -8
  %t8247 = inttoptr i64 %t8246 to ptr
  %t8248 = load i64, ptr %t8247
  %t8249 = inttoptr i64 %t8248 to ptr
  %t8250 = call fastcc i64%t8249(i64 %t8245, i64 2, i64 %t8240, i64 %t8244, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2010
else2009:
  %t8251 = call i64 @rt_car(i64 %t8232)
  %t8252 = call i64 @rt_cdr(i64 %t8232)
  %t8253 = load i64, ptr @.sym.slot.593
  %t8254 = icmp eq i64 %t8253, 0
  br i1 %t8254, label %intern2013, label %interned2014
intern2013:
  %t8255 = call i64 @rt_intern(ptr @.str.sym.592)
  store i64 %t8255, ptr @.sym.slot.593
  br label %interned2014
interned2014:
  %t8256 = phi i64 [ %t8253, %else2009 ], [ %t8255, %intern2013 ]
  %t8257 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8257)
  %t8258 = and i64 %t8257, -8
  %t8259 = inttoptr i64 %t8258 to ptr
  %t8260 = load i64, ptr %t8259
  %t8261 = inttoptr i64 %t8260 to ptr
  %t8262 = call fastcc i64%t8261(i64 %t8257, i64 3, i64 %t8251, i64 %t8252, i64 %t8256, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2010
merge2010:
  %t8263 = phi i64 [ %t8250, %interned2012 ], [ %t8262, %interned2014 ]
  %t8264 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8264)
  %t8265 = and i64 %t8264, -8
  %t8266 = inttoptr i64 %t8265 to ptr
  %t8267 = load i64, ptr %t8266
  %t8268 = inttoptr i64 %t8267 to ptr
  %t8269 = call fastcc i64%t8268(i64 %t8264, i64 1, i64 %t8263, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8270 = icmp ne i64 %t8269, 1
  br i1 %t8270, label %then2015, label %else2016
then2015:
  %t8271 = call i64 @rt_eof_object()
  ret i64 %t8271
else2016:
  %t8272 = call i64 @rt_record_ref(i64 %t8263, i64 24)
  %t8273 = or i64 %t8272, 8
  %t8274 = and i64 %t8273, 7
  %t8275 = icmp eq i64 %t8274, 0
  br i1 %t8275, label %fixfast2017, label %fixslow2018
fixfast2017:
  %t8276 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8272, i64 8)
  %t8277 = extractvalue {i64, i1} %t8276, 0
  %t8278 = extractvalue {i64, i1} %t8276, 1
  br i1 %t8278, label %fixslow2018, label %fixmerge2019
fixslow2018:
  %t8279 = call i64 @rt_add(i64 %t8272, i64 8)
  br label %fixmerge2019
fixmerge2019:
  %t8280 = phi i64 [ %t8277, %fixfast2017 ], [ %t8279, %fixslow2018 ]
  %t8281 = call i64 @rt_record_set(i64 %t8263, i64 24, i64 %t8280)
  %t8282 = load i64, ptr @"emit.internal:%port-buf"
  %t8283 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8282, i64 1, i64 %t8263, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8284 = call i64 @rt_string_ref(i64 %t8283, i64 %t8272)
  ret i64 %t8284
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8285 = call i64 @rt_null_p(i64 2)
  %t8286 = icmp ne i64 %t8285, 1
  br i1 %t8286, label %then2020, label %else2021
then2020:
  %t8287 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8287)
  %t8288 = and i64 %t8287, -8
  %t8289 = inttoptr i64 %t8288 to ptr
  %t8290 = load i64, ptr %t8289
  %t8291 = inttoptr i64 %t8290 to ptr
  %t8292 = call fastcc i64%t8291(i64 %t8287, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8293 = load i64, ptr @.sym.slot.593
  %t8294 = icmp eq i64 %t8293, 0
  br i1 %t8294, label %intern2023, label %interned2024
intern2023:
  %t8295 = call i64 @rt_intern(ptr @.str.sym.592)
  store i64 %t8295, ptr @.sym.slot.593
  br label %interned2024
interned2024:
  %t8296 = phi i64 [ %t8293, %then2020 ], [ %t8295, %intern2023 ]
  %t8297 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8297)
  %t8298 = and i64 %t8297, -8
  %t8299 = inttoptr i64 %t8298 to ptr
  %t8300 = load i64, ptr %t8299
  %t8301 = inttoptr i64 %t8300 to ptr
  %t8302 = call fastcc i64%t8301(i64 %t8297, i64 2, i64 %t8292, i64 %t8296, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2022
else2021:
  %t8303 = call i64 @rt_car(i64 2)
  %t8304 = call i64 @rt_cdr(i64 2)
  %t8305 = load i64, ptr @.sym.slot.593
  %t8306 = icmp eq i64 %t8305, 0
  br i1 %t8306, label %intern2025, label %interned2026
intern2025:
  %t8307 = call i64 @rt_intern(ptr @.str.sym.592)
  store i64 %t8307, ptr @.sym.slot.593
  br label %interned2026
interned2026:
  %t8308 = phi i64 [ %t8305, %else2021 ], [ %t8307, %intern2025 ]
  %t8309 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8309)
  %t8310 = and i64 %t8309, -8
  %t8311 = inttoptr i64 %t8310 to ptr
  %t8312 = load i64, ptr %t8311
  %t8313 = inttoptr i64 %t8312 to ptr
  %t8314 = call fastcc i64%t8313(i64 %t8309, i64 3, i64 %t8303, i64 %t8304, i64 %t8308, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2022
merge2022:
  %t8315 = phi i64 [ %t8302, %interned2024 ], [ %t8314, %interned2026 ]
  %t8316 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8316)
  %t8317 = and i64 %t8316, -8
  %t8318 = inttoptr i64 %t8317 to ptr
  %t8319 = load i64, ptr %t8318
  %t8320 = inttoptr i64 %t8319 to ptr
  %t8321 = call fastcc i64%t8320(i64 %t8316, i64 1, i64 %t8315, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8322 = icmp ne i64 %t8321, 1
  br i1 %t8322, label %then2027, label %else2028
then2027:
  %t8323 = call i64 @rt_eof_object()
  ret i64 %t8323
else2028:
  %t8324 = call i64 @rt_record_ref(i64 %t8315, i64 24)
  %t8325 = or i64 %t8324, 8
  %t8326 = and i64 %t8325, 7
  %t8327 = icmp eq i64 %t8326, 0
  br i1 %t8327, label %fixfast2029, label %fixslow2030
fixfast2029:
  %t8328 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8324, i64 8)
  %t8329 = extractvalue {i64, i1} %t8328, 0
  %t8330 = extractvalue {i64, i1} %t8328, 1
  br i1 %t8330, label %fixslow2030, label %fixmerge2031
fixslow2030:
  %t8331 = call i64 @rt_add(i64 %t8324, i64 8)
  br label %fixmerge2031
fixmerge2031:
  %t8332 = phi i64 [ %t8329, %fixfast2029 ], [ %t8331, %fixslow2030 ]
  %t8333 = call i64 @rt_record_set(i64 %t8315, i64 24, i64 %t8332)
  %t8334 = load i64, ptr @"emit.internal:%port-buf"
  %t8335 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8334, i64 1, i64 %t8315, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8336 = call i64 @rt_string_ref(i64 %t8335, i64 %t8324)
  ret i64 %t8336
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cread-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8337 = icmp ne i64 1, 1
  br i1 %t8337, label %then2032, label %else2033
then2032:
  %t8338 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8338)
  %t8339 = and i64 %t8338, -8
  %t8340 = inttoptr i64 %t8339 to ptr
  %t8341 = load i64, ptr %t8340
  %t8342 = inttoptr i64 %t8341 to ptr
  %t8343 = call fastcc i64%t8342(i64 %t8338, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8344 = load i64, ptr @.sym.slot.593
  %t8345 = icmp eq i64 %t8344, 0
  br i1 %t8345, label %intern2035, label %interned2036
intern2035:
  %t8346 = call i64 @rt_intern(ptr @.str.sym.592)
  store i64 %t8346, ptr @.sym.slot.593
  br label %interned2036
interned2036:
  %t8347 = phi i64 [ %t8344, %then2032 ], [ %t8346, %intern2035 ]
  %t8348 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8348)
  %t8349 = and i64 %t8348, -8
  %t8350 = inttoptr i64 %t8349 to ptr
  %t8351 = load i64, ptr %t8350
  %t8352 = inttoptr i64 %t8351 to ptr
  %t8353 = call fastcc i64%t8352(i64 %t8348, i64 2, i64 %t8343, i64 %t8347, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2034
else2033:
  %t8354 = load i64, ptr @.sym.slot.593
  %t8355 = icmp eq i64 %t8354, 0
  br i1 %t8355, label %intern2037, label %interned2038
intern2037:
  %t8356 = call i64 @rt_intern(ptr @.str.sym.592)
  store i64 %t8356, ptr @.sym.slot.593
  br label %interned2038
interned2038:
  %t8357 = phi i64 [ %t8354, %else2033 ], [ %t8356, %intern2037 ]
  %t8358 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8358)
  %t8359 = and i64 %t8358, -8
  %t8360 = inttoptr i64 %t8359 to ptr
  %t8361 = load i64, ptr %t8360
  %t8362 = inttoptr i64 %t8361 to ptr
  %t8363 = call fastcc i64%t8362(i64 %t8358, i64 3, i64 %a0, i64 2, i64 %t8357, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2034
merge2034:
  %t8364 = phi i64 [ %t8353, %interned2036 ], [ %t8363, %interned2038 ]
  %t8365 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8365)
  %t8366 = and i64 %t8365, -8
  %t8367 = inttoptr i64 %t8366 to ptr
  %t8368 = load i64, ptr %t8367
  %t8369 = inttoptr i64 %t8368 to ptr
  %t8370 = call fastcc i64%t8369(i64 %t8365, i64 1, i64 %t8364, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8371 = icmp ne i64 %t8370, 1
  br i1 %t8371, label %then2039, label %else2040
then2039:
  %t8372 = call i64 @rt_eof_object()
  ret i64 %t8372
else2040:
  %t8373 = call i64 @rt_record_ref(i64 %t8364, i64 24)
  %t8374 = or i64 %t8373, 8
  %t8375 = and i64 %t8374, 7
  %t8376 = icmp eq i64 %t8375, 0
  br i1 %t8376, label %fixfast2041, label %fixslow2042
fixfast2041:
  %t8377 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8373, i64 8)
  %t8378 = extractvalue {i64, i1} %t8377, 0
  %t8379 = extractvalue {i64, i1} %t8377, 1
  br i1 %t8379, label %fixslow2042, label %fixmerge2043
fixslow2042:
  %t8380 = call i64 @rt_add(i64 %t8373, i64 8)
  br label %fixmerge2043
fixmerge2043:
  %t8381 = phi i64 [ %t8378, %fixfast2041 ], [ %t8380, %fixslow2042 ]
  %t8382 = call i64 @rt_record_set(i64 %t8364, i64 24, i64 %t8381)
  %t8383 = load i64, ptr @"emit.internal:%port-buf"
  %t8384 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8383, i64 1, i64 %t8364, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8385 = call i64 @rt_string_ref(i64 %t8384, i64 %t8373)
  ret i64 %t8385
}

define fastcc i64 @"scheme.base:code:peek-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8389 = icmp sge i64 %argc, 0
  br i1 %t8389, label %argok2045, label %arityerr2044
arityerr2044:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.595)
  unreachable
argok2045:
  %t8390 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8390
  %t8391 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8391
  %t8392 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8392
  %t8393 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8393
  %t8394 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8394
  %t8395 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8395
  %t8396 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8396
  %t8397 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8397
  %t8398 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t8399 = call i64 @rt_null_p(i64 %t8398)
  %t8400 = icmp ne i64 %t8399, 1
  br i1 %t8400, label %then2046, label %else2047
then2046:
  %t8401 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8401)
  %t8402 = and i64 %t8401, -8
  %t8403 = inttoptr i64 %t8402 to ptr
  %t8404 = load i64, ptr %t8403
  %t8405 = inttoptr i64 %t8404 to ptr
  %t8406 = call fastcc i64%t8405(i64 %t8401, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8407 = load i64, ptr @.sym.slot.597
  %t8408 = icmp eq i64 %t8407, 0
  br i1 %t8408, label %intern2049, label %interned2050
intern2049:
  %t8409 = call i64 @rt_intern(ptr @.str.sym.596)
  store i64 %t8409, ptr @.sym.slot.597
  br label %interned2050
interned2050:
  %t8410 = phi i64 [ %t8407, %then2046 ], [ %t8409, %intern2049 ]
  %t8411 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8411)
  %t8412 = and i64 %t8411, -8
  %t8413 = inttoptr i64 %t8412 to ptr
  %t8414 = load i64, ptr %t8413
  %t8415 = inttoptr i64 %t8414 to ptr
  %t8416 = call fastcc i64%t8415(i64 %t8411, i64 2, i64 %t8406, i64 %t8410, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2048
else2047:
  %t8417 = call i64 @rt_car(i64 %t8398)
  %t8418 = call i64 @rt_cdr(i64 %t8398)
  %t8419 = load i64, ptr @.sym.slot.597
  %t8420 = icmp eq i64 %t8419, 0
  br i1 %t8420, label %intern2051, label %interned2052
intern2051:
  %t8421 = call i64 @rt_intern(ptr @.str.sym.596)
  store i64 %t8421, ptr @.sym.slot.597
  br label %interned2052
interned2052:
  %t8422 = phi i64 [ %t8419, %else2047 ], [ %t8421, %intern2051 ]
  %t8423 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8423)
  %t8424 = and i64 %t8423, -8
  %t8425 = inttoptr i64 %t8424 to ptr
  %t8426 = load i64, ptr %t8425
  %t8427 = inttoptr i64 %t8426 to ptr
  %t8428 = call fastcc i64%t8427(i64 %t8423, i64 3, i64 %t8417, i64 %t8418, i64 %t8422, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2048
merge2048:
  %t8429 = phi i64 [ %t8416, %interned2050 ], [ %t8428, %interned2052 ]
  %t8430 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8430)
  %t8431 = and i64 %t8430, -8
  %t8432 = inttoptr i64 %t8431 to ptr
  %t8433 = load i64, ptr %t8432
  %t8434 = inttoptr i64 %t8433 to ptr
  %t8435 = call fastcc i64%t8434(i64 %t8430, i64 1, i64 %t8429, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8436 = icmp ne i64 %t8435, 1
  br i1 %t8436, label %then2053, label %else2054
then2053:
  %t8437 = call i64 @rt_eof_object()
  ret i64 %t8437
else2054:
  %t8438 = load i64, ptr @"emit.internal:%port-buf"
  %t8439 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8438, i64 1, i64 %t8429, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8440 = call i64 @rt_record_ref(i64 %t8429, i64 24)
  %t8441 = call i64 @rt_string_ref(i64 %t8439, i64 %t8440)
  ret i64 %t8441
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cpeek-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8442 = call i64 @rt_null_p(i64 2)
  %t8443 = icmp ne i64 %t8442, 1
  br i1 %t8443, label %then2055, label %else2056
then2055:
  %t8444 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8444)
  %t8445 = and i64 %t8444, -8
  %t8446 = inttoptr i64 %t8445 to ptr
  %t8447 = load i64, ptr %t8446
  %t8448 = inttoptr i64 %t8447 to ptr
  %t8449 = call fastcc i64%t8448(i64 %t8444, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8450 = load i64, ptr @.sym.slot.597
  %t8451 = icmp eq i64 %t8450, 0
  br i1 %t8451, label %intern2058, label %interned2059
intern2058:
  %t8452 = call i64 @rt_intern(ptr @.str.sym.596)
  store i64 %t8452, ptr @.sym.slot.597
  br label %interned2059
interned2059:
  %t8453 = phi i64 [ %t8450, %then2055 ], [ %t8452, %intern2058 ]
  %t8454 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8454)
  %t8455 = and i64 %t8454, -8
  %t8456 = inttoptr i64 %t8455 to ptr
  %t8457 = load i64, ptr %t8456
  %t8458 = inttoptr i64 %t8457 to ptr
  %t8459 = call fastcc i64%t8458(i64 %t8454, i64 2, i64 %t8449, i64 %t8453, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2057
else2056:
  %t8460 = call i64 @rt_car(i64 2)
  %t8461 = call i64 @rt_cdr(i64 2)
  %t8462 = load i64, ptr @.sym.slot.597
  %t8463 = icmp eq i64 %t8462, 0
  br i1 %t8463, label %intern2060, label %interned2061
intern2060:
  %t8464 = call i64 @rt_intern(ptr @.str.sym.596)
  store i64 %t8464, ptr @.sym.slot.597
  br label %interned2061
interned2061:
  %t8465 = phi i64 [ %t8462, %else2056 ], [ %t8464, %intern2060 ]
  %t8466 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8466)
  %t8467 = and i64 %t8466, -8
  %t8468 = inttoptr i64 %t8467 to ptr
  %t8469 = load i64, ptr %t8468
  %t8470 = inttoptr i64 %t8469 to ptr
  %t8471 = call fastcc i64%t8470(i64 %t8466, i64 3, i64 %t8460, i64 %t8461, i64 %t8465, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2057
merge2057:
  %t8472 = phi i64 [ %t8459, %interned2059 ], [ %t8471, %interned2061 ]
  %t8473 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8473)
  %t8474 = and i64 %t8473, -8
  %t8475 = inttoptr i64 %t8474 to ptr
  %t8476 = load i64, ptr %t8475
  %t8477 = inttoptr i64 %t8476 to ptr
  %t8478 = call fastcc i64%t8477(i64 %t8473, i64 1, i64 %t8472, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8479 = icmp ne i64 %t8478, 1
  br i1 %t8479, label %then2062, label %else2063
then2062:
  %t8480 = call i64 @rt_eof_object()
  ret i64 %t8480
else2063:
  %t8481 = load i64, ptr @"emit.internal:%port-buf"
  %t8482 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8481, i64 1, i64 %t8472, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8483 = call i64 @rt_record_ref(i64 %t8472, i64 24)
  %t8484 = call i64 @rt_string_ref(i64 %t8482, i64 %t8483)
  ret i64 %t8484
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cpeek-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8485 = icmp ne i64 1, 1
  br i1 %t8485, label %then2064, label %else2065
then2064:
  %t8486 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8486)
  %t8487 = and i64 %t8486, -8
  %t8488 = inttoptr i64 %t8487 to ptr
  %t8489 = load i64, ptr %t8488
  %t8490 = inttoptr i64 %t8489 to ptr
  %t8491 = call fastcc i64%t8490(i64 %t8486, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8492 = load i64, ptr @.sym.slot.597
  %t8493 = icmp eq i64 %t8492, 0
  br i1 %t8493, label %intern2067, label %interned2068
intern2067:
  %t8494 = call i64 @rt_intern(ptr @.str.sym.596)
  store i64 %t8494, ptr @.sym.slot.597
  br label %interned2068
interned2068:
  %t8495 = phi i64 [ %t8492, %then2064 ], [ %t8494, %intern2067 ]
  %t8496 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8496)
  %t8497 = and i64 %t8496, -8
  %t8498 = inttoptr i64 %t8497 to ptr
  %t8499 = load i64, ptr %t8498
  %t8500 = inttoptr i64 %t8499 to ptr
  %t8501 = call fastcc i64%t8500(i64 %t8496, i64 2, i64 %t8491, i64 %t8495, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2066
else2065:
  %t8502 = load i64, ptr @.sym.slot.597
  %t8503 = icmp eq i64 %t8502, 0
  br i1 %t8503, label %intern2069, label %interned2070
intern2069:
  %t8504 = call i64 @rt_intern(ptr @.str.sym.596)
  store i64 %t8504, ptr @.sym.slot.597
  br label %interned2070
interned2070:
  %t8505 = phi i64 [ %t8502, %else2065 ], [ %t8504, %intern2069 ]
  %t8506 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8506)
  %t8507 = and i64 %t8506, -8
  %t8508 = inttoptr i64 %t8507 to ptr
  %t8509 = load i64, ptr %t8508
  %t8510 = inttoptr i64 %t8509 to ptr
  %t8511 = call fastcc i64%t8510(i64 %t8506, i64 3, i64 %a0, i64 2, i64 %t8505, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2066
merge2066:
  %t8512 = phi i64 [ %t8501, %interned2068 ], [ %t8511, %interned2070 ]
  %t8513 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8513)
  %t8514 = and i64 %t8513, -8
  %t8515 = inttoptr i64 %t8514 to ptr
  %t8516 = load i64, ptr %t8515
  %t8517 = inttoptr i64 %t8516 to ptr
  %t8518 = call fastcc i64%t8517(i64 %t8513, i64 1, i64 %t8512, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8519 = icmp ne i64 %t8518, 1
  br i1 %t8519, label %then2071, label %else2072
then2071:
  %t8520 = call i64 @rt_eof_object()
  ret i64 %t8520
else2072:
  %t8521 = load i64, ptr @"emit.internal:%port-buf"
  %t8522 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8521, i64 1, i64 %t8512, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8523 = call i64 @rt_record_ref(i64 %t8512, i64 24)
  %t8524 = call i64 @rt_string_ref(i64 %t8522, i64 %t8523)
  ret i64 %t8524
}

define fastcc i64 @"scheme.base:code_1354"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8528 = icmp eq i64 %argc, 2
  br i1 %t8528, label %argok2074, label %arityerr2073
arityerr2073:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.599)
  unreachable
argok2074:
  %t8529 = call i64 @rt_string_length(i64 %a0)
  %t8530 = or i64 %a1, %t8529
  %t8531 = and i64 %t8530, 7
  %t8532 = icmp eq i64 %t8531, 0
  br i1 %t8532, label %fixfast2075, label %fixslow2076
fixfast2075:
  %t8533 = icmp slt i64 %a1, %t8529
  %t8534 = select i1 %t8533, i64 257, i64 1
  br label %fixmerge2077
fixslow2076:
  %t8535 = call i64 @rt_lt(i64 %a1, i64 %t8529)
  br label %fixmerge2077
fixmerge2077:
  %t8536 = phi i64 [ %t8534, %fixfast2075 ], [ %t8535, %fixslow2076 ]
  %t8537 = icmp ne i64 %t8536, 1
  br i1 %t8537, label %then2078, label %else2079
then2078:
  %t8538 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t8539 = load i64, ptr @"scheme.base:char=?"
  call void @rt_check_callable(i64 %t8539)
  %t8540 = and i64 %t8539, -8
  %t8541 = inttoptr i64 %t8540 to ptr
  %t8542 = load i64, ptr %t8541
  %t8543 = inttoptr i64 %t8542 to ptr
  %t8544 = call fastcc i64%t8543(i64 %t8539, i64 2, i64 %t8538, i64 2569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8545 = icmp ne i64 %t8544, 1
  br i1 %t8545, label %then2080, label %else2081
then2080:
  %t8546 = and i64 %self, -8
  %t8547 = inttoptr i64 %t8546 to ptr
  %t8548 = getelementptr i64, ptr %t8547, i64 1
  %t8549 = load i64, ptr %t8548
  %t8550 = or i64 %a1, 8
  %t8551 = and i64 %t8550, 7
  %t8552 = icmp eq i64 %t8551, 0
  br i1 %t8552, label %fixfast2082, label %fixslow2083
fixfast2082:
  %t8553 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t8554 = extractvalue {i64, i1} %t8553, 0
  %t8555 = extractvalue {i64, i1} %t8553, 1
  br i1 %t8555, label %fixslow2083, label %fixmerge2084
fixslow2083:
  %t8556 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge2084
fixmerge2084:
  %t8557 = phi i64 [ %t8554, %fixfast2082 ], [ %t8556, %fixslow2083 ]
  %t8558 = call i64 @rt_record_set(i64 %t8549, i64 24, i64 %t8557)
  %t8559 = and i64 %self, -8
  %t8560 = inttoptr i64 %t8559 to ptr
  %t8561 = getelementptr i64, ptr %t8560, i64 2
  %t8562 = load i64, ptr %t8561
  %t8563 = call i64 @rt_substring(i64 %a0, i64 %t8562, i64 %a1)
  ret i64 %t8563
else2081:
  %t8564 = or i64 %a1, 8
  %t8565 = and i64 %t8564, 7
  %t8566 = icmp eq i64 %t8565, 0
  br i1 %t8566, label %fixfast2085, label %fixslow2086
fixfast2085:
  %t8567 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t8568 = extractvalue {i64, i1} %t8567, 0
  %t8569 = extractvalue {i64, i1} %t8567, 1
  br i1 %t8569, label %fixslow2086, label %fixmerge2087
fixslow2086:
  %t8570 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge2087
fixmerge2087:
  %t8571 = phi i64 [ %t8568, %fixfast2085 ], [ %t8570, %fixslow2086 ]
  %t8572 = musttail call fastcc i64 @"scheme.base:code_1354"(i64 %self, i64 2, i64 %a0, i64 %t8571, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8572
else2079:
  %t8573 = and i64 %self, -8
  %t8574 = inttoptr i64 %t8573 to ptr
  %t8575 = getelementptr i64, ptr %t8574, i64 1
  %t8576 = load i64, ptr %t8575
  %t8577 = load i64, ptr @"scheme.base:%port-has?"
  call void @rt_check_callable(i64 %t8577)
  %t8578 = and i64 %t8577, -8
  %t8579 = inttoptr i64 %t8578 to ptr
  %t8580 = load i64, ptr %t8579
  %t8581 = inttoptr i64 %t8580 to ptr
  %t8582 = call fastcc i64%t8581(i64 %t8577, i64 2, i64 %t8576, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8583 = icmp ne i64 %t8582, 1
  br i1 %t8583, label %then2088, label %else2089
then2088:
  %t8584 = and i64 %self, -8
  %t8585 = inttoptr i64 %t8584 to ptr
  %t8586 = getelementptr i64, ptr %t8585, i64 1
  %t8587 = load i64, ptr %t8586
  %t8588 = load i64, ptr @"emit.internal:%port-buf"
  %t8589 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8588, i64 1, i64 %t8587, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8590 = musttail call fastcc i64 @"scheme.base:code_1354"(i64 %self, i64 2, i64 %t8589, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8590
else2089:
  %t8591 = and i64 %self, -8
  %t8592 = inttoptr i64 %t8591 to ptr
  %t8593 = getelementptr i64, ptr %t8592, i64 1
  %t8594 = load i64, ptr %t8593
  %t8595 = call i64 @rt_record_set(i64 %t8594, i64 24, i64 %a1)
  %t8596 = and i64 %self, -8
  %t8597 = inttoptr i64 %t8596 to ptr
  %t8598 = getelementptr i64, ptr %t8597, i64 2
  %t8599 = load i64, ptr %t8598
  %t8600 = call i64 @rt_substring(i64 %a0, i64 %t8599, i64 %a1)
  ret i64 %t8600
}

define fastcc i64 @"scheme.base:code:read-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8601 = icmp sge i64 %argc, 0
  br i1 %t8601, label %argok2091, label %arityerr2090
arityerr2090:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.601)
  unreachable
argok2091:
  %t8602 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8602
  %t8603 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8603
  %t8604 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8604
  %t8605 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8605
  %t8606 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8606
  %t8607 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8607
  %t8608 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8608
  %t8609 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8609
  %t8610 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t8611 = call i64 @rt_null_p(i64 %t8610)
  %t8612 = icmp ne i64 %t8611, 1
  br i1 %t8612, label %then2092, label %else2093
then2092:
  %t8613 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8613)
  %t8614 = and i64 %t8613, -8
  %t8615 = inttoptr i64 %t8614 to ptr
  %t8616 = load i64, ptr %t8615
  %t8617 = inttoptr i64 %t8616 to ptr
  %t8618 = call fastcc i64%t8617(i64 %t8613, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8619 = load i64, ptr @.sym.slot.603
  %t8620 = icmp eq i64 %t8619, 0
  br i1 %t8620, label %intern2095, label %interned2096
intern2095:
  %t8621 = call i64 @rt_intern(ptr @.str.sym.602)
  store i64 %t8621, ptr @.sym.slot.603
  br label %interned2096
interned2096:
  %t8622 = phi i64 [ %t8619, %then2092 ], [ %t8621, %intern2095 ]
  %t8623 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8623)
  %t8624 = and i64 %t8623, -8
  %t8625 = inttoptr i64 %t8624 to ptr
  %t8626 = load i64, ptr %t8625
  %t8627 = inttoptr i64 %t8626 to ptr
  %t8628 = call fastcc i64%t8627(i64 %t8623, i64 2, i64 %t8618, i64 %t8622, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2094
else2093:
  %t8629 = call i64 @rt_car(i64 %t8610)
  %t8630 = call i64 @rt_cdr(i64 %t8610)
  %t8631 = load i64, ptr @.sym.slot.603
  %t8632 = icmp eq i64 %t8631, 0
  br i1 %t8632, label %intern2097, label %interned2098
intern2097:
  %t8633 = call i64 @rt_intern(ptr @.str.sym.602)
  store i64 %t8633, ptr @.sym.slot.603
  br label %interned2098
interned2098:
  %t8634 = phi i64 [ %t8631, %else2093 ], [ %t8633, %intern2097 ]
  %t8635 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8635)
  %t8636 = and i64 %t8635, -8
  %t8637 = inttoptr i64 %t8636 to ptr
  %t8638 = load i64, ptr %t8637
  %t8639 = inttoptr i64 %t8638 to ptr
  %t8640 = call fastcc i64%t8639(i64 %t8635, i64 3, i64 %t8629, i64 %t8630, i64 %t8634, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2094
merge2094:
  %t8641 = phi i64 [ %t8628, %interned2096 ], [ %t8640, %interned2098 ]
  %t8642 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8642)
  %t8643 = and i64 %t8642, -8
  %t8644 = inttoptr i64 %t8643 to ptr
  %t8645 = load i64, ptr %t8644
  %t8646 = inttoptr i64 %t8645 to ptr
  %t8647 = call fastcc i64%t8646(i64 %t8642, i64 1, i64 %t8641, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8648 = icmp ne i64 %t8647, 1
  br i1 %t8648, label %then2099, label %else2100
then2099:
  %t8649 = call i64 @rt_eof_object()
  ret i64 %t8649
else2100:
  %t8650 = call i64 @rt_record_ref(i64 %t8641, i64 24)
  %t8651 = call ptr @rt_alloc_words(i64 4)
  %t8652 = ptrtoint ptr %t8651 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1354" to i64), ptr %t8651
  %t8653 = or i64 %t8652, 4
  %t8654 = getelementptr i64, ptr %t8651, i64 1
  store i64 %t8641, ptr %t8654
  %t8655 = getelementptr i64, ptr %t8651, i64 2
  store i64 %t8650, ptr %t8655
  %t8656 = getelementptr i64, ptr %t8651, i64 3
  store i64 %t8653, ptr %t8656
  %t8657 = load i64, ptr @"emit.internal:%port-buf"
  %t8658 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8657, i64 1, i64 %t8641, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8659 = musttail call fastcc i64 @"scheme.base:code_1354"(i64 %t8653, i64 2, i64 %t8658, i64 %t8650, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8659
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8660 = call i64 @rt_null_p(i64 2)
  %t8661 = icmp ne i64 %t8660, 1
  br i1 %t8661, label %then2101, label %else2102
then2101:
  %t8662 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8662)
  %t8663 = and i64 %t8662, -8
  %t8664 = inttoptr i64 %t8663 to ptr
  %t8665 = load i64, ptr %t8664
  %t8666 = inttoptr i64 %t8665 to ptr
  %t8667 = call fastcc i64%t8666(i64 %t8662, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8668 = load i64, ptr @.sym.slot.603
  %t8669 = icmp eq i64 %t8668, 0
  br i1 %t8669, label %intern2104, label %interned2105
intern2104:
  %t8670 = call i64 @rt_intern(ptr @.str.sym.602)
  store i64 %t8670, ptr @.sym.slot.603
  br label %interned2105
interned2105:
  %t8671 = phi i64 [ %t8668, %then2101 ], [ %t8670, %intern2104 ]
  %t8672 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8672)
  %t8673 = and i64 %t8672, -8
  %t8674 = inttoptr i64 %t8673 to ptr
  %t8675 = load i64, ptr %t8674
  %t8676 = inttoptr i64 %t8675 to ptr
  %t8677 = call fastcc i64%t8676(i64 %t8672, i64 2, i64 %t8667, i64 %t8671, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2103
else2102:
  %t8678 = call i64 @rt_car(i64 2)
  %t8679 = call i64 @rt_cdr(i64 2)
  %t8680 = load i64, ptr @.sym.slot.603
  %t8681 = icmp eq i64 %t8680, 0
  br i1 %t8681, label %intern2106, label %interned2107
intern2106:
  %t8682 = call i64 @rt_intern(ptr @.str.sym.602)
  store i64 %t8682, ptr @.sym.slot.603
  br label %interned2107
interned2107:
  %t8683 = phi i64 [ %t8680, %else2102 ], [ %t8682, %intern2106 ]
  %t8684 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8684)
  %t8685 = and i64 %t8684, -8
  %t8686 = inttoptr i64 %t8685 to ptr
  %t8687 = load i64, ptr %t8686
  %t8688 = inttoptr i64 %t8687 to ptr
  %t8689 = call fastcc i64%t8688(i64 %t8684, i64 3, i64 %t8678, i64 %t8679, i64 %t8683, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2103
merge2103:
  %t8690 = phi i64 [ %t8677, %interned2105 ], [ %t8689, %interned2107 ]
  %t8691 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8691)
  %t8692 = and i64 %t8691, -8
  %t8693 = inttoptr i64 %t8692 to ptr
  %t8694 = load i64, ptr %t8693
  %t8695 = inttoptr i64 %t8694 to ptr
  %t8696 = call fastcc i64%t8695(i64 %t8691, i64 1, i64 %t8690, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8697 = icmp ne i64 %t8696, 1
  br i1 %t8697, label %then2108, label %else2109
then2108:
  %t8698 = call i64 @rt_eof_object()
  ret i64 %t8698
else2109:
  %t8699 = call i64 @rt_record_ref(i64 %t8690, i64 24)
  %t8700 = call ptr @rt_alloc_words(i64 4)
  %t8701 = ptrtoint ptr %t8700 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1354" to i64), ptr %t8700
  %t8702 = or i64 %t8701, 4
  %t8703 = getelementptr i64, ptr %t8700, i64 1
  store i64 %t8690, ptr %t8703
  %t8704 = getelementptr i64, ptr %t8700, i64 2
  store i64 %t8699, ptr %t8704
  %t8705 = getelementptr i64, ptr %t8700, i64 3
  store i64 %t8702, ptr %t8705
  %t8706 = load i64, ptr @"emit.internal:%port-buf"
  %t8707 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8706, i64 1, i64 %t8690, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8708 = musttail call fastcc i64 @"scheme.base:code_1354"(i64 %t8702, i64 2, i64 %t8707, i64 %t8699, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8708
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cread-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8709 = icmp ne i64 1, 1
  br i1 %t8709, label %then2110, label %else2111
then2110:
  %t8710 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8710)
  %t8711 = and i64 %t8710, -8
  %t8712 = inttoptr i64 %t8711 to ptr
  %t8713 = load i64, ptr %t8712
  %t8714 = inttoptr i64 %t8713 to ptr
  %t8715 = call fastcc i64%t8714(i64 %t8710, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8716 = load i64, ptr @.sym.slot.603
  %t8717 = icmp eq i64 %t8716, 0
  br i1 %t8717, label %intern2113, label %interned2114
intern2113:
  %t8718 = call i64 @rt_intern(ptr @.str.sym.602)
  store i64 %t8718, ptr @.sym.slot.603
  br label %interned2114
interned2114:
  %t8719 = phi i64 [ %t8716, %then2110 ], [ %t8718, %intern2113 ]
  %t8720 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8720)
  %t8721 = and i64 %t8720, -8
  %t8722 = inttoptr i64 %t8721 to ptr
  %t8723 = load i64, ptr %t8722
  %t8724 = inttoptr i64 %t8723 to ptr
  %t8725 = call fastcc i64%t8724(i64 %t8720, i64 2, i64 %t8715, i64 %t8719, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2112
else2111:
  %t8726 = load i64, ptr @.sym.slot.603
  %t8727 = icmp eq i64 %t8726, 0
  br i1 %t8727, label %intern2115, label %interned2116
intern2115:
  %t8728 = call i64 @rt_intern(ptr @.str.sym.602)
  store i64 %t8728, ptr @.sym.slot.603
  br label %interned2116
interned2116:
  %t8729 = phi i64 [ %t8726, %else2111 ], [ %t8728, %intern2115 ]
  %t8730 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8730)
  %t8731 = and i64 %t8730, -8
  %t8732 = inttoptr i64 %t8731 to ptr
  %t8733 = load i64, ptr %t8732
  %t8734 = inttoptr i64 %t8733 to ptr
  %t8735 = call fastcc i64%t8734(i64 %t8730, i64 3, i64 %a0, i64 2, i64 %t8729, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2112
merge2112:
  %t8736 = phi i64 [ %t8725, %interned2114 ], [ %t8735, %interned2116 ]
  %t8737 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8737)
  %t8738 = and i64 %t8737, -8
  %t8739 = inttoptr i64 %t8738 to ptr
  %t8740 = load i64, ptr %t8739
  %t8741 = inttoptr i64 %t8740 to ptr
  %t8742 = call fastcc i64%t8741(i64 %t8737, i64 1, i64 %t8736, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8743 = icmp ne i64 %t8742, 1
  br i1 %t8743, label %then2117, label %else2118
then2117:
  %t8744 = call i64 @rt_eof_object()
  ret i64 %t8744
else2118:
  %t8745 = call i64 @rt_record_ref(i64 %t8736, i64 24)
  %t8746 = call ptr @rt_alloc_words(i64 4)
  %t8747 = ptrtoint ptr %t8746 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1354" to i64), ptr %t8746
  %t8748 = or i64 %t8747, 4
  %t8749 = getelementptr i64, ptr %t8746, i64 1
  store i64 %t8736, ptr %t8749
  %t8750 = getelementptr i64, ptr %t8746, i64 2
  store i64 %t8745, ptr %t8750
  %t8751 = getelementptr i64, ptr %t8746, i64 3
  store i64 %t8748, ptr %t8751
  %t8752 = load i64, ptr @"emit.internal:%port-buf"
  %t8753 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8752, i64 1, i64 %t8736, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8754 = musttail call fastcc i64 @"scheme.base:code_1354"(i64 %t8748, i64 2, i64 %t8753, i64 %t8745, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8754
}

define fastcc i64 @"scheme.base:code:read-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8758 = icmp sge i64 %argc, 1
  br i1 %t8758, label %argok2120, label %arityerr2119
arityerr2119:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.605)
  unreachable
argok2120:
  %t8759 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8759
  %t8760 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8760
  %t8761 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8761
  %t8762 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8762
  %t8763 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8763
  %t8764 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8764
  %t8765 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8765
  %t8766 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8766
  %t8767 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t8768 = call i64 @rt_null_p(i64 %t8767)
  %t8769 = icmp ne i64 %t8768, 1
  br i1 %t8769, label %then2121, label %else2122
then2121:
  %t8770 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8770)
  %t8771 = and i64 %t8770, -8
  %t8772 = inttoptr i64 %t8771 to ptr
  %t8773 = load i64, ptr %t8772
  %t8774 = inttoptr i64 %t8773 to ptr
  %t8775 = call fastcc i64%t8774(i64 %t8770, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8776 = load i64, ptr @.sym.slot.607
  %t8777 = icmp eq i64 %t8776, 0
  br i1 %t8777, label %intern2124, label %interned2125
intern2124:
  %t8778 = call i64 @rt_intern(ptr @.str.sym.606)
  store i64 %t8778, ptr @.sym.slot.607
  br label %interned2125
interned2125:
  %t8779 = phi i64 [ %t8776, %then2121 ], [ %t8778, %intern2124 ]
  %t8780 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8780)
  %t8781 = and i64 %t8780, -8
  %t8782 = inttoptr i64 %t8781 to ptr
  %t8783 = load i64, ptr %t8782
  %t8784 = inttoptr i64 %t8783 to ptr
  %t8785 = call fastcc i64%t8784(i64 %t8780, i64 2, i64 %t8775, i64 %t8779, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2123
else2122:
  %t8786 = call i64 @rt_car(i64 %t8767)
  %t8787 = call i64 @rt_cdr(i64 %t8767)
  %t8788 = load i64, ptr @.sym.slot.607
  %t8789 = icmp eq i64 %t8788, 0
  br i1 %t8789, label %intern2126, label %interned2127
intern2126:
  %t8790 = call i64 @rt_intern(ptr @.str.sym.606)
  store i64 %t8790, ptr @.sym.slot.607
  br label %interned2127
interned2127:
  %t8791 = phi i64 [ %t8788, %else2122 ], [ %t8790, %intern2126 ]
  %t8792 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8792)
  %t8793 = and i64 %t8792, -8
  %t8794 = inttoptr i64 %t8793 to ptr
  %t8795 = load i64, ptr %t8794
  %t8796 = inttoptr i64 %t8795 to ptr
  %t8797 = call fastcc i64%t8796(i64 %t8792, i64 3, i64 %t8786, i64 %t8787, i64 %t8791, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2123
merge2123:
  %t8798 = phi i64 [ %t8785, %interned2125 ], [ %t8797, %interned2127 ]
  %t8799 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8799)
  %t8800 = and i64 %t8799, -8
  %t8801 = inttoptr i64 %t8800 to ptr
  %t8802 = load i64, ptr %t8801
  %t8803 = inttoptr i64 %t8802 to ptr
  %t8804 = call fastcc i64%t8803(i64 %t8799, i64 1, i64 %t8798, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8805 = icmp ne i64 %t8804, 1
  br i1 %t8805, label %then2128, label %else2129
then2128:
  %t8806 = call i64 @rt_eof_object()
  ret i64 %t8806
else2129:
  %t8807 = call i64 @rt_record_ref(i64 %t8798, i64 24)
  %t8808 = or i64 %t8807, %a0
  %t8809 = and i64 %t8808, 7
  %t8810 = icmp eq i64 %t8809, 0
  br i1 %t8810, label %fixfast2130, label %fixslow2131
fixfast2130:
  %t8811 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8807, i64 %a0)
  %t8812 = extractvalue {i64, i1} %t8811, 0
  %t8813 = extractvalue {i64, i1} %t8811, 1
  br i1 %t8813, label %fixslow2131, label %fixmerge2132
fixslow2131:
  %t8814 = call i64 @rt_add(i64 %t8807, i64 %a0)
  br label %fixmerge2132
fixmerge2132:
  %t8815 = phi i64 [ %t8812, %fixfast2130 ], [ %t8814, %fixslow2131 ]
  %t8816 = or i64 %t8815, 8
  %t8817 = and i64 %t8816, 7
  %t8818 = icmp eq i64 %t8817, 0
  br i1 %t8818, label %fixfast2133, label %fixslow2134
fixfast2133:
  %t8819 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t8815, i64 8)
  %t8820 = extractvalue {i64, i1} %t8819, 0
  %t8821 = extractvalue {i64, i1} %t8819, 1
  br i1 %t8821, label %fixslow2134, label %fixmerge2135
fixslow2134:
  %t8822 = call i64 @rt_sub(i64 %t8815, i64 8)
  br label %fixmerge2135
fixmerge2135:
  %t8823 = phi i64 [ %t8820, %fixfast2133 ], [ %t8822, %fixslow2134 ]
  %t8824 = load i64, ptr @"scheme.base:%port-has?"
  call void @rt_check_callable(i64 %t8824)
  %t8825 = and i64 %t8824, -8
  %t8826 = inttoptr i64 %t8825 to ptr
  %t8827 = load i64, ptr %t8826
  %t8828 = inttoptr i64 %t8827 to ptr
  %t8829 = call fastcc i64%t8828(i64 %t8824, i64 2, i64 %t8798, i64 %t8823, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8830 = load i64, ptr @"emit.internal:%port-buf"
  %t8831 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8830, i64 1, i64 %t8798, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8832 = call i64 @rt_string_length(i64 %t8831)
  %t8833 = or i64 %t8807, %a0
  %t8834 = and i64 %t8833, 7
  %t8835 = icmp eq i64 %t8834, 0
  br i1 %t8835, label %fixfast2136, label %fixslow2137
fixfast2136:
  %t8836 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8807, i64 %a0)
  %t8837 = extractvalue {i64, i1} %t8836, 0
  %t8838 = extractvalue {i64, i1} %t8836, 1
  br i1 %t8838, label %fixslow2137, label %fixmerge2138
fixslow2137:
  %t8839 = call i64 @rt_add(i64 %t8807, i64 %a0)
  br label %fixmerge2138
fixmerge2138:
  %t8840 = phi i64 [ %t8837, %fixfast2136 ], [ %t8839, %fixslow2137 ]
  %t8841 = or i64 %t8832, %t8840
  %t8842 = and i64 %t8841, 7
  %t8843 = icmp eq i64 %t8842, 0
  br i1 %t8843, label %fixfast2139, label %fixslow2140
fixfast2139:
  %t8844 = icmp slt i64 %t8832, %t8840
  %t8845 = select i1 %t8844, i64 257, i64 1
  br label %fixmerge2141
fixslow2140:
  %t8846 = call i64 @rt_lt(i64 %t8832, i64 %t8840)
  br label %fixmerge2141
fixmerge2141:
  %t8847 = phi i64 [ %t8845, %fixfast2139 ], [ %t8846, %fixslow2140 ]
  %t8848 = icmp ne i64 %t8847, 1
  br i1 %t8848, label %then2142, label %else2143
then2142:
  br label %merge2144
else2143:
  %t8849 = or i64 %t8807, %a0
  %t8850 = and i64 %t8849, 7
  %t8851 = icmp eq i64 %t8850, 0
  br i1 %t8851, label %fixfast2145, label %fixslow2146
fixfast2145:
  %t8852 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8807, i64 %a0)
  %t8853 = extractvalue {i64, i1} %t8852, 0
  %t8854 = extractvalue {i64, i1} %t8852, 1
  br i1 %t8854, label %fixslow2146, label %fixmerge2147
fixslow2146:
  %t8855 = call i64 @rt_add(i64 %t8807, i64 %a0)
  br label %fixmerge2147
fixmerge2147:
  %t8856 = phi i64 [ %t8853, %fixfast2145 ], [ %t8855, %fixslow2146 ]
  br label %merge2144
merge2144:
  %t8857 = phi i64 [ %t8832, %then2142 ], [ %t8856, %fixmerge2147 ]
  %t8858 = call i64 @rt_record_set(i64 %t8798, i64 24, i64 %t8857)
  %t8859 = call i64 @rt_substring(i64 %t8831, i64 %t8807, i64 %t8857)
  ret i64 %t8859
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8860 = call i64 @rt_null_p(i64 2)
  %t8861 = icmp ne i64 %t8860, 1
  br i1 %t8861, label %then2148, label %else2149
then2148:
  %t8862 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8862)
  %t8863 = and i64 %t8862, -8
  %t8864 = inttoptr i64 %t8863 to ptr
  %t8865 = load i64, ptr %t8864
  %t8866 = inttoptr i64 %t8865 to ptr
  %t8867 = call fastcc i64%t8866(i64 %t8862, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8868 = load i64, ptr @.sym.slot.607
  %t8869 = icmp eq i64 %t8868, 0
  br i1 %t8869, label %intern2151, label %interned2152
intern2151:
  %t8870 = call i64 @rt_intern(ptr @.str.sym.606)
  store i64 %t8870, ptr @.sym.slot.607
  br label %interned2152
interned2152:
  %t8871 = phi i64 [ %t8868, %then2148 ], [ %t8870, %intern2151 ]
  %t8872 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8872)
  %t8873 = and i64 %t8872, -8
  %t8874 = inttoptr i64 %t8873 to ptr
  %t8875 = load i64, ptr %t8874
  %t8876 = inttoptr i64 %t8875 to ptr
  %t8877 = call fastcc i64%t8876(i64 %t8872, i64 2, i64 %t8867, i64 %t8871, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2150
else2149:
  %t8878 = call i64 @rt_car(i64 2)
  %t8879 = call i64 @rt_cdr(i64 2)
  %t8880 = load i64, ptr @.sym.slot.607
  %t8881 = icmp eq i64 %t8880, 0
  br i1 %t8881, label %intern2153, label %interned2154
intern2153:
  %t8882 = call i64 @rt_intern(ptr @.str.sym.606)
  store i64 %t8882, ptr @.sym.slot.607
  br label %interned2154
interned2154:
  %t8883 = phi i64 [ %t8880, %else2149 ], [ %t8882, %intern2153 ]
  %t8884 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8884)
  %t8885 = and i64 %t8884, -8
  %t8886 = inttoptr i64 %t8885 to ptr
  %t8887 = load i64, ptr %t8886
  %t8888 = inttoptr i64 %t8887 to ptr
  %t8889 = call fastcc i64%t8888(i64 %t8884, i64 3, i64 %t8878, i64 %t8879, i64 %t8883, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2150
merge2150:
  %t8890 = phi i64 [ %t8877, %interned2152 ], [ %t8889, %interned2154 ]
  %t8891 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8891)
  %t8892 = and i64 %t8891, -8
  %t8893 = inttoptr i64 %t8892 to ptr
  %t8894 = load i64, ptr %t8893
  %t8895 = inttoptr i64 %t8894 to ptr
  %t8896 = call fastcc i64%t8895(i64 %t8891, i64 1, i64 %t8890, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8897 = icmp ne i64 %t8896, 1
  br i1 %t8897, label %then2155, label %else2156
then2155:
  %t8898 = call i64 @rt_eof_object()
  ret i64 %t8898
else2156:
  %t8899 = call i64 @rt_record_ref(i64 %t8890, i64 24)
  %t8900 = or i64 %t8899, %a0
  %t8901 = and i64 %t8900, 7
  %t8902 = icmp eq i64 %t8901, 0
  br i1 %t8902, label %fixfast2157, label %fixslow2158
fixfast2157:
  %t8903 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8899, i64 %a0)
  %t8904 = extractvalue {i64, i1} %t8903, 0
  %t8905 = extractvalue {i64, i1} %t8903, 1
  br i1 %t8905, label %fixslow2158, label %fixmerge2159
fixslow2158:
  %t8906 = call i64 @rt_add(i64 %t8899, i64 %a0)
  br label %fixmerge2159
fixmerge2159:
  %t8907 = phi i64 [ %t8904, %fixfast2157 ], [ %t8906, %fixslow2158 ]
  %t8908 = or i64 %t8907, 8
  %t8909 = and i64 %t8908, 7
  %t8910 = icmp eq i64 %t8909, 0
  br i1 %t8910, label %fixfast2160, label %fixslow2161
fixfast2160:
  %t8911 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t8907, i64 8)
  %t8912 = extractvalue {i64, i1} %t8911, 0
  %t8913 = extractvalue {i64, i1} %t8911, 1
  br i1 %t8913, label %fixslow2161, label %fixmerge2162
fixslow2161:
  %t8914 = call i64 @rt_sub(i64 %t8907, i64 8)
  br label %fixmerge2162
fixmerge2162:
  %t8915 = phi i64 [ %t8912, %fixfast2160 ], [ %t8914, %fixslow2161 ]
  %t8916 = load i64, ptr @"scheme.base:%port-has?"
  call void @rt_check_callable(i64 %t8916)
  %t8917 = and i64 %t8916, -8
  %t8918 = inttoptr i64 %t8917 to ptr
  %t8919 = load i64, ptr %t8918
  %t8920 = inttoptr i64 %t8919 to ptr
  %t8921 = call fastcc i64%t8920(i64 %t8916, i64 2, i64 %t8890, i64 %t8915, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8922 = load i64, ptr @"emit.internal:%port-buf"
  %t8923 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8922, i64 1, i64 %t8890, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8924 = call i64 @rt_string_length(i64 %t8923)
  %t8925 = or i64 %t8899, %a0
  %t8926 = and i64 %t8925, 7
  %t8927 = icmp eq i64 %t8926, 0
  br i1 %t8927, label %fixfast2163, label %fixslow2164
fixfast2163:
  %t8928 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8899, i64 %a0)
  %t8929 = extractvalue {i64, i1} %t8928, 0
  %t8930 = extractvalue {i64, i1} %t8928, 1
  br i1 %t8930, label %fixslow2164, label %fixmerge2165
fixslow2164:
  %t8931 = call i64 @rt_add(i64 %t8899, i64 %a0)
  br label %fixmerge2165
fixmerge2165:
  %t8932 = phi i64 [ %t8929, %fixfast2163 ], [ %t8931, %fixslow2164 ]
  %t8933 = or i64 %t8924, %t8932
  %t8934 = and i64 %t8933, 7
  %t8935 = icmp eq i64 %t8934, 0
  br i1 %t8935, label %fixfast2166, label %fixslow2167
fixfast2166:
  %t8936 = icmp slt i64 %t8924, %t8932
  %t8937 = select i1 %t8936, i64 257, i64 1
  br label %fixmerge2168
fixslow2167:
  %t8938 = call i64 @rt_lt(i64 %t8924, i64 %t8932)
  br label %fixmerge2168
fixmerge2168:
  %t8939 = phi i64 [ %t8937, %fixfast2166 ], [ %t8938, %fixslow2167 ]
  %t8940 = icmp ne i64 %t8939, 1
  br i1 %t8940, label %then2169, label %else2170
then2169:
  br label %merge2171
else2170:
  %t8941 = or i64 %t8899, %a0
  %t8942 = and i64 %t8941, 7
  %t8943 = icmp eq i64 %t8942, 0
  br i1 %t8943, label %fixfast2172, label %fixslow2173
fixfast2172:
  %t8944 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8899, i64 %a0)
  %t8945 = extractvalue {i64, i1} %t8944, 0
  %t8946 = extractvalue {i64, i1} %t8944, 1
  br i1 %t8946, label %fixslow2173, label %fixmerge2174
fixslow2173:
  %t8947 = call i64 @rt_add(i64 %t8899, i64 %a0)
  br label %fixmerge2174
fixmerge2174:
  %t8948 = phi i64 [ %t8945, %fixfast2172 ], [ %t8947, %fixslow2173 ]
  br label %merge2171
merge2171:
  %t8949 = phi i64 [ %t8924, %then2169 ], [ %t8948, %fixmerge2174 ]
  %t8950 = call i64 @rt_record_set(i64 %t8890, i64 24, i64 %t8949)
  %t8951 = call i64 @rt_substring(i64 %t8923, i64 %t8899, i64 %t8949)
  ret i64 %t8951
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cread-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8952 = icmp ne i64 1, 1
  br i1 %t8952, label %then2175, label %else2176
then2175:
  %t8953 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8953)
  %t8954 = and i64 %t8953, -8
  %t8955 = inttoptr i64 %t8954 to ptr
  %t8956 = load i64, ptr %t8955
  %t8957 = inttoptr i64 %t8956 to ptr
  %t8958 = call fastcc i64%t8957(i64 %t8953, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8959 = load i64, ptr @.sym.slot.607
  %t8960 = icmp eq i64 %t8959, 0
  br i1 %t8960, label %intern2178, label %interned2179
intern2178:
  %t8961 = call i64 @rt_intern(ptr @.str.sym.606)
  store i64 %t8961, ptr @.sym.slot.607
  br label %interned2179
interned2179:
  %t8962 = phi i64 [ %t8959, %then2175 ], [ %t8961, %intern2178 ]
  %t8963 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8963)
  %t8964 = and i64 %t8963, -8
  %t8965 = inttoptr i64 %t8964 to ptr
  %t8966 = load i64, ptr %t8965
  %t8967 = inttoptr i64 %t8966 to ptr
  %t8968 = call fastcc i64%t8967(i64 %t8963, i64 2, i64 %t8958, i64 %t8962, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2177
else2176:
  %t8969 = load i64, ptr @.sym.slot.607
  %t8970 = icmp eq i64 %t8969, 0
  br i1 %t8970, label %intern2180, label %interned2181
intern2180:
  %t8971 = call i64 @rt_intern(ptr @.str.sym.606)
  store i64 %t8971, ptr @.sym.slot.607
  br label %interned2181
interned2181:
  %t8972 = phi i64 [ %t8969, %else2176 ], [ %t8971, %intern2180 ]
  %t8973 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8973)
  %t8974 = and i64 %t8973, -8
  %t8975 = inttoptr i64 %t8974 to ptr
  %t8976 = load i64, ptr %t8975
  %t8977 = inttoptr i64 %t8976 to ptr
  %t8978 = call fastcc i64%t8977(i64 %t8973, i64 3, i64 %a1, i64 2, i64 %t8972, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2177
merge2177:
  %t8979 = phi i64 [ %t8968, %interned2179 ], [ %t8978, %interned2181 ]
  %t8980 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8980)
  %t8981 = and i64 %t8980, -8
  %t8982 = inttoptr i64 %t8981 to ptr
  %t8983 = load i64, ptr %t8982
  %t8984 = inttoptr i64 %t8983 to ptr
  %t8985 = call fastcc i64%t8984(i64 %t8980, i64 1, i64 %t8979, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8986 = icmp ne i64 %t8985, 1
  br i1 %t8986, label %then2182, label %else2183
then2182:
  %t8987 = call i64 @rt_eof_object()
  ret i64 %t8987
else2183:
  %t8988 = call i64 @rt_record_ref(i64 %t8979, i64 24)
  %t8989 = or i64 %t8988, %a0
  %t8990 = and i64 %t8989, 7
  %t8991 = icmp eq i64 %t8990, 0
  br i1 %t8991, label %fixfast2184, label %fixslow2185
fixfast2184:
  %t8992 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8988, i64 %a0)
  %t8993 = extractvalue {i64, i1} %t8992, 0
  %t8994 = extractvalue {i64, i1} %t8992, 1
  br i1 %t8994, label %fixslow2185, label %fixmerge2186
fixslow2185:
  %t8995 = call i64 @rt_add(i64 %t8988, i64 %a0)
  br label %fixmerge2186
fixmerge2186:
  %t8996 = phi i64 [ %t8993, %fixfast2184 ], [ %t8995, %fixslow2185 ]
  %t8997 = or i64 %t8996, 8
  %t8998 = and i64 %t8997, 7
  %t8999 = icmp eq i64 %t8998, 0
  br i1 %t8999, label %fixfast2187, label %fixslow2188
fixfast2187:
  %t9000 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t8996, i64 8)
  %t9001 = extractvalue {i64, i1} %t9000, 0
  %t9002 = extractvalue {i64, i1} %t9000, 1
  br i1 %t9002, label %fixslow2188, label %fixmerge2189
fixslow2188:
  %t9003 = call i64 @rt_sub(i64 %t8996, i64 8)
  br label %fixmerge2189
fixmerge2189:
  %t9004 = phi i64 [ %t9001, %fixfast2187 ], [ %t9003, %fixslow2188 ]
  %t9005 = load i64, ptr @"scheme.base:%port-has?"
  call void @rt_check_callable(i64 %t9005)
  %t9006 = and i64 %t9005, -8
  %t9007 = inttoptr i64 %t9006 to ptr
  %t9008 = load i64, ptr %t9007
  %t9009 = inttoptr i64 %t9008 to ptr
  %t9010 = call fastcc i64%t9009(i64 %t9005, i64 2, i64 %t8979, i64 %t9004, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9011 = load i64, ptr @"emit.internal:%port-buf"
  %t9012 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t9011, i64 1, i64 %t8979, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9013 = call i64 @rt_string_length(i64 %t9012)
  %t9014 = or i64 %t8988, %a0
  %t9015 = and i64 %t9014, 7
  %t9016 = icmp eq i64 %t9015, 0
  br i1 %t9016, label %fixfast2190, label %fixslow2191
fixfast2190:
  %t9017 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8988, i64 %a0)
  %t9018 = extractvalue {i64, i1} %t9017, 0
  %t9019 = extractvalue {i64, i1} %t9017, 1
  br i1 %t9019, label %fixslow2191, label %fixmerge2192
fixslow2191:
  %t9020 = call i64 @rt_add(i64 %t8988, i64 %a0)
  br label %fixmerge2192
fixmerge2192:
  %t9021 = phi i64 [ %t9018, %fixfast2190 ], [ %t9020, %fixslow2191 ]
  %t9022 = or i64 %t9013, %t9021
  %t9023 = and i64 %t9022, 7
  %t9024 = icmp eq i64 %t9023, 0
  br i1 %t9024, label %fixfast2193, label %fixslow2194
fixfast2193:
  %t9025 = icmp slt i64 %t9013, %t9021
  %t9026 = select i1 %t9025, i64 257, i64 1
  br label %fixmerge2195
fixslow2194:
  %t9027 = call i64 @rt_lt(i64 %t9013, i64 %t9021)
  br label %fixmerge2195
fixmerge2195:
  %t9028 = phi i64 [ %t9026, %fixfast2193 ], [ %t9027, %fixslow2194 ]
  %t9029 = icmp ne i64 %t9028, 1
  br i1 %t9029, label %then2196, label %else2197
then2196:
  br label %merge2198
else2197:
  %t9030 = or i64 %t8988, %a0
  %t9031 = and i64 %t9030, 7
  %t9032 = icmp eq i64 %t9031, 0
  br i1 %t9032, label %fixfast2199, label %fixslow2200
fixfast2199:
  %t9033 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8988, i64 %a0)
  %t9034 = extractvalue {i64, i1} %t9033, 0
  %t9035 = extractvalue {i64, i1} %t9033, 1
  br i1 %t9035, label %fixslow2200, label %fixmerge2201
fixslow2200:
  %t9036 = call i64 @rt_add(i64 %t8988, i64 %a0)
  br label %fixmerge2201
fixmerge2201:
  %t9037 = phi i64 [ %t9034, %fixfast2199 ], [ %t9036, %fixslow2200 ]
  br label %merge2198
merge2198:
  %t9038 = phi i64 [ %t9013, %then2196 ], [ %t9037, %fixmerge2201 ]
  %t9039 = call i64 @rt_record_set(i64 %t8979, i64 24, i64 %t9038)
  %t9040 = call i64 @rt_substring(i64 %t9012, i64 %t8988, i64 %t9038)
  ret i64 %t9040
}

define fastcc i64 @"scheme.base:code:open-output-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9044 = icmp eq i64 %argc, 0
  br i1 %t9044, label %argok2203, label %arityerr2202
arityerr2202:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.609)
  unreachable
argok2203:
  %t9045 = call i64 @rt_port_open_output_string()
  %t9046 = icmp ne i64 %t9045, 1
  br i1 %t9046, label %then2204, label %else2205
then2204:
  %t9047 = call i64 @rt_port_output_storage(i64 %t9045)
  %t9048 = load i64, ptr @"emit.internal:%make-port"
  %t9049 = musttail call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9048, i64 6, i64 %t9045, i64 1, i64 %t9047, i64 0, i64 257, i64 1, i64 0, i64 0, ptr null)
  ret i64 %t9049
else2205:
  %t9050 = load i64, ptr @.sym.slot.611
  %t9051 = icmp eq i64 %t9050, 0
  br i1 %t9051, label %intern2206, label %interned2207
intern2206:
  %t9052 = call i64 @rt_intern(ptr @.str.sym.610)
  store i64 %t9052, ptr @.sym.slot.611
  br label %interned2207
interned2207:
  %t9053 = phi i64 [ %t9050, %else2205 ], [ %t9052, %intern2206 ]
  %t9054 = ptrtoint ptr @.str.obj.613 to i64
  %t9055 = or i64 %t9054, 7
  %t9056 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9056)
  %t9057 = and i64 %t9056, -8
  %t9058 = inttoptr i64 %t9057 to ptr
  %t9059 = load i64, ptr %t9058
  %t9060 = inttoptr i64 %t9059 to ptr
  %t9061 = musttail call fastcc i64 %t9060(i64 %t9056, i64 2, i64 %t9053, i64 %t9055, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9061
}

define fastcc i64 @"scheme.base:code:get-output-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9065 = icmp eq i64 %argc, 1
  br i1 %t9065, label %argok2209, label %arityerr2208
arityerr2208:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.615)
  unreachable
argok2209:
  %t9066 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t9066)
  %t9067 = and i64 %t9066, -8
  %t9068 = inttoptr i64 %t9067 to ptr
  %t9069 = load i64, ptr %t9068
  %t9070 = inttoptr i64 %t9069 to ptr
  %t9071 = call fastcc i64%t9070(i64 %t9066, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9072 = call i64 @rt_not(i64 %t9071)
  %t9073 = icmp ne i64 %t9072, 1
  br i1 %t9073, label %then2210, label %else2211
then2210:
  %t9074 = load i64, ptr @.sym.slot.617
  %t9075 = icmp eq i64 %t9074, 0
  br i1 %t9075, label %intern2212, label %interned2213
intern2212:
  %t9076 = call i64 @rt_intern(ptr @.str.sym.616)
  store i64 %t9076, ptr @.sym.slot.617
  br label %interned2213
interned2213:
  %t9077 = phi i64 [ %t9074, %then2210 ], [ %t9076, %intern2212 ]
  %t9078 = ptrtoint ptr @.str.obj.579 to i64
  %t9079 = or i64 %t9078, 7
  %t9080 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9080)
  %t9081 = and i64 %t9080, -8
  %t9082 = inttoptr i64 %t9081 to ptr
  %t9083 = load i64, ptr %t9082
  %t9084 = inttoptr i64 %t9083 to ptr
  %t9085 = musttail call fastcc i64 %t9084(i64 %t9080, i64 3, i64 %t9077, i64 %t9079, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9085
else2211:
  %t9086 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t9087 = call i64 @rt_not(i64 %t9086)
  %t9088 = icmp ne i64 %t9087, 1
  br i1 %t9088, label %then2214, label %else2215
then2214:
  %t9089 = load i64, ptr @.sym.slot.617
  %t9090 = icmp eq i64 %t9089, 0
  br i1 %t9090, label %intern2216, label %interned2217
intern2216:
  %t9091 = call i64 @rt_intern(ptr @.str.sym.616)
  store i64 %t9091, ptr @.sym.slot.617
  br label %interned2217
interned2217:
  %t9092 = phi i64 [ %t9089, %then2214 ], [ %t9091, %intern2216 ]
  %t9093 = ptrtoint ptr @.str.obj.619 to i64
  %t9094 = or i64 %t9093, 7
  %t9095 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9095)
  %t9096 = and i64 %t9095, -8
  %t9097 = inttoptr i64 %t9096 to ptr
  %t9098 = load i64, ptr %t9097
  %t9099 = inttoptr i64 %t9098 to ptr
  %t9100 = musttail call fastcc i64 %t9099(i64 %t9095, i64 3, i64 %t9092, i64 %t9094, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9100
else2215:
  %t9101 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t9102 = call i64 @rt_port_get_output_string(i64 %t9101)
  ret i64 %t9102
}

define fastcc i64 @"scheme.base:code:flush-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9106 = icmp sge i64 %argc, 0
  br i1 %t9106, label %argok2219, label %arityerr2218
arityerr2218:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.621)
  unreachable
argok2219:
  %t9107 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9107
  %t9108 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9108
  %t9109 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9109
  %t9110 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9110
  %t9111 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9111
  %t9112 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9112
  %t9113 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9113
  %t9114 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9114
  %t9115 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t9116 = call i64 @rt_null_p(i64 %t9115)
  %t9117 = icmp ne i64 %t9116, 1
  br i1 %t9117, label %then2220, label %else2221
then2220:
  %t9118 = load i64, ptr @"scheme.base:current-output-port"
  call void @rt_check_callable(i64 %t9118)
  %t9119 = and i64 %t9118, -8
  %t9120 = inttoptr i64 %t9119 to ptr
  %t9121 = load i64, ptr %t9120
  %t9122 = inttoptr i64 %t9121 to ptr
  %t9123 = call fastcc i64%t9122(i64 %t9118, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2222
else2221:
  %t9124 = call i64 @rt_car(i64 %t9115)
  br label %merge2222
merge2222:
  %t9125 = phi i64 [ %t9123, %then2220 ], [ %t9124, %else2221 ]
  %t9126 = load i64, ptr @.sym.slot.623
  %t9127 = icmp eq i64 %t9126, 0
  br i1 %t9127, label %intern2223, label %interned2224
intern2223:
  %t9128 = call i64 @rt_intern(ptr @.str.sym.622)
  store i64 %t9128, ptr @.sym.slot.623
  br label %interned2224
interned2224:
  %t9129 = phi i64 [ %t9126, %merge2222 ], [ %t9128, %intern2223 ]
  %t9130 = load i64, ptr @"scheme.base:%check-output-port"
  call void @rt_check_callable(i64 %t9130)
  %t9131 = and i64 %t9130, -8
  %t9132 = inttoptr i64 %t9131 to ptr
  %t9133 = load i64, ptr %t9132
  %t9134 = inttoptr i64 %t9133 to ptr
  %t9135 = call fastcc i64%t9134(i64 %t9130, i64 2, i64 %t9125, i64 %t9129, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9136 = call i64 @rt_record_ref(i64 %t9135, i64 56)
  %t9137 = icmp ne i64 %t9136, 1
  br i1 %t9137, label %then2225, label %else2226
then2225:
  %t9138 = load i64, ptr @"scheme.base:%binary-file-handle"
  call void @rt_check_callable(i64 %t9138)
  %t9139 = and i64 %t9138, -8
  %t9140 = inttoptr i64 %t9139 to ptr
  %t9141 = load i64, ptr %t9140
  %t9142 = inttoptr i64 %t9141 to ptr
  %t9143 = call fastcc i64%t9142(i64 %t9138, i64 1, i64 %t9135, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9144 = icmp ne i64 %t9143, 1
  br i1 %t9144, label %then2227, label %else2228
then2227:
  %t9145 = call i64 @rt_port_flush(i64 %t9143)
  ret i64 %t9145
else2228:
  ret i64 17
else2226:
  %t9146 = call i64 @rt_record_ref(i64 %t9135, i64 0)
  %t9147 = call i64 @rt_port_flush(i64 %t9146)
  ret i64 %t9147
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cflush-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9148 = call i64 @rt_null_p(i64 2)
  %t9149 = icmp ne i64 %t9148, 1
  br i1 %t9149, label %then2229, label %else2230
then2229:
  %t9150 = load i64, ptr @"scheme.base:current-output-port"
  call void @rt_check_callable(i64 %t9150)
  %t9151 = and i64 %t9150, -8
  %t9152 = inttoptr i64 %t9151 to ptr
  %t9153 = load i64, ptr %t9152
  %t9154 = inttoptr i64 %t9153 to ptr
  %t9155 = call fastcc i64%t9154(i64 %t9150, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2231
else2230:
  %t9156 = call i64 @rt_car(i64 2)
  br label %merge2231
merge2231:
  %t9157 = phi i64 [ %t9155, %then2229 ], [ %t9156, %else2230 ]
  %t9158 = load i64, ptr @.sym.slot.623
  %t9159 = icmp eq i64 %t9158, 0
  br i1 %t9159, label %intern2232, label %interned2233
intern2232:
  %t9160 = call i64 @rt_intern(ptr @.str.sym.622)
  store i64 %t9160, ptr @.sym.slot.623
  br label %interned2233
interned2233:
  %t9161 = phi i64 [ %t9158, %merge2231 ], [ %t9160, %intern2232 ]
  %t9162 = load i64, ptr @"scheme.base:%check-output-port"
  call void @rt_check_callable(i64 %t9162)
  %t9163 = and i64 %t9162, -8
  %t9164 = inttoptr i64 %t9163 to ptr
  %t9165 = load i64, ptr %t9164
  %t9166 = inttoptr i64 %t9165 to ptr
  %t9167 = call fastcc i64%t9166(i64 %t9162, i64 2, i64 %t9157, i64 %t9161, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9168 = call i64 @rt_record_ref(i64 %t9167, i64 56)
  %t9169 = icmp ne i64 %t9168, 1
  br i1 %t9169, label %then2234, label %else2235
then2234:
  %t9170 = load i64, ptr @"scheme.base:%binary-file-handle"
  call void @rt_check_callable(i64 %t9170)
  %t9171 = and i64 %t9170, -8
  %t9172 = inttoptr i64 %t9171 to ptr
  %t9173 = load i64, ptr %t9172
  %t9174 = inttoptr i64 %t9173 to ptr
  %t9175 = call fastcc i64%t9174(i64 %t9170, i64 1, i64 %t9167, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9176 = icmp ne i64 %t9175, 1
  br i1 %t9176, label %then2236, label %else2237
then2236:
  %t9177 = call i64 @rt_port_flush(i64 %t9175)
  ret i64 %t9177
else2237:
  ret i64 17
else2235:
  %t9178 = call i64 @rt_record_ref(i64 %t9167, i64 0)
  %t9179 = call i64 @rt_port_flush(i64 %t9178)
  ret i64 %t9179
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cflush-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9180 = icmp ne i64 1, 1
  br i1 %t9180, label %then2238, label %else2239
then2238:
  %t9181 = load i64, ptr @"scheme.base:current-output-port"
  call void @rt_check_callable(i64 %t9181)
  %t9182 = and i64 %t9181, -8
  %t9183 = inttoptr i64 %t9182 to ptr
  %t9184 = load i64, ptr %t9183
  %t9185 = inttoptr i64 %t9184 to ptr
  %t9186 = call fastcc i64%t9185(i64 %t9181, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2240
else2239:
  br label %merge2240
merge2240:
  %t9187 = phi i64 [ %t9186, %then2238 ], [ %a0, %else2239 ]
  %t9188 = load i64, ptr @.sym.slot.623
  %t9189 = icmp eq i64 %t9188, 0
  br i1 %t9189, label %intern2241, label %interned2242
intern2241:
  %t9190 = call i64 @rt_intern(ptr @.str.sym.622)
  store i64 %t9190, ptr @.sym.slot.623
  br label %interned2242
interned2242:
  %t9191 = phi i64 [ %t9188, %merge2240 ], [ %t9190, %intern2241 ]
  %t9192 = load i64, ptr @"scheme.base:%check-output-port"
  call void @rt_check_callable(i64 %t9192)
  %t9193 = and i64 %t9192, -8
  %t9194 = inttoptr i64 %t9193 to ptr
  %t9195 = load i64, ptr %t9194
  %t9196 = inttoptr i64 %t9195 to ptr
  %t9197 = call fastcc i64%t9196(i64 %t9192, i64 2, i64 %t9187, i64 %t9191, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9198 = call i64 @rt_record_ref(i64 %t9197, i64 56)
  %t9199 = icmp ne i64 %t9198, 1
  br i1 %t9199, label %then2243, label %else2244
then2243:
  %t9200 = load i64, ptr @"scheme.base:%binary-file-handle"
  call void @rt_check_callable(i64 %t9200)
  %t9201 = and i64 %t9200, -8
  %t9202 = inttoptr i64 %t9201 to ptr
  %t9203 = load i64, ptr %t9202
  %t9204 = inttoptr i64 %t9203 to ptr
  %t9205 = call fastcc i64%t9204(i64 %t9200, i64 1, i64 %t9197, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9206 = icmp ne i64 %t9205, 1
  br i1 %t9206, label %then2245, label %else2246
then2245:
  %t9207 = call i64 @rt_port_flush(i64 %t9205)
  ret i64 %t9207
else2246:
  ret i64 17
else2244:
  %t9208 = call i64 @rt_record_ref(i64 %t9197, i64 0)
  %t9209 = call i64 @rt_port_flush(i64 %t9208)
  ret i64 %t9209
}

define fastcc i64 @"scheme.base:code:close-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9213 = icmp eq i64 %argc, 1
  br i1 %t9213, label %argok2248, label %arityerr2247
arityerr2247:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.625)
  unreachable
argok2248:
  %t9214 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t9214)
  %t9215 = and i64 %t9214, -8
  %t9216 = inttoptr i64 %t9215 to ptr
  %t9217 = load i64, ptr %t9216
  %t9218 = inttoptr i64 %t9217 to ptr
  %t9219 = call fastcc i64%t9218(i64 %t9214, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9220 = call i64 @rt_not(i64 %t9219)
  %t9221 = icmp ne i64 %t9220, 1
  br i1 %t9221, label %then2249, label %else2250
then2249:
  %t9222 = load i64, ptr @.sym.slot.627
  %t9223 = icmp eq i64 %t9222, 0
  br i1 %t9223, label %intern2251, label %interned2252
intern2251:
  %t9224 = call i64 @rt_intern(ptr @.str.sym.626)
  store i64 %t9224, ptr @.sym.slot.627
  br label %interned2252
interned2252:
  %t9225 = phi i64 [ %t9222, %then2249 ], [ %t9224, %intern2251 ]
  %t9226 = ptrtoint ptr @.str.obj.629 to i64
  %t9227 = or i64 %t9226, 7
  %t9228 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9228)
  %t9229 = and i64 %t9228, -8
  %t9230 = inttoptr i64 %t9229 to ptr
  %t9231 = load i64, ptr %t9230
  %t9232 = inttoptr i64 %t9231 to ptr
  %t9233 = musttail call fastcc i64 %t9232(i64 %t9228, i64 3, i64 %t9225, i64 %t9227, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9233
else2250:
  %t9234 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t9235 = icmp ne i64 %t9234, 1
  br i1 %t9235, label %then2253, label %else2254
then2253:
  %t9236 = icmp ne i64 1, 1
  br i1 %t9236, label %then2255, label %else2256
then2255:
  ret i64 1
else2256:
  ret i64 17
else2254:
  %t9237 = call i64 @rt_record_ref(i64 %a0, i64 8)
  %t9238 = call i64 @rt_not(i64 %t9237)
  %t9239 = icmp ne i64 %t9238, 1
  br i1 %t9239, label %then2257, label %else2258
then2257:
  %t9240 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t9241 = icmp ne i64 %t9240, 1
  br i1 %t9241, label %then2260, label %else2261
then2260:
  %t9242 = load i64, ptr @"scheme.base:%binary-file-handle"
  call void @rt_check_callable(i64 %t9242)
  %t9243 = and i64 %t9242, -8
  %t9244 = inttoptr i64 %t9243 to ptr
  %t9245 = load i64, ptr %t9244
  %t9246 = inttoptr i64 %t9245 to ptr
  %t9247 = call fastcc i64%t9246(i64 %t9242, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9248 = icmp ne i64 %t9247, 1
  br i1 %t9248, label %then2263, label %else2264
then2263:
  %t9249 = call i64 @rt_port_close(i64 %t9247)
  br label %merge2265
else2264:
  br label %merge2265
merge2265:
  %t9250 = phi i64 [ %t9249, %then2263 ], [ 17, %else2264 ]
  br label %merge2262
else2261:
  %t9251 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t9252 = call i64 @rt_port_close(i64 %t9251)
  br label %merge2262
merge2262:
  %t9253 = phi i64 [ %t9250, %merge2265 ], [ %t9252, %else2261 ]
  br label %merge2259
else2258:
  %t9254 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t9255 = call i64 @rt_pair_p(i64 %t9254)
  %t9256 = icmp ne i64 %t9255, 1
  br i1 %t9256, label %then2266, label %else2267
then2266:
  %t9257 = call i64 @rt_cdr(i64 %t9254)
  %t9258 = call i64 @rt_input_close(i64 %t9257)
  br label %merge2268
else2267:
  br label %merge2268
merge2268:
  %t9259 = phi i64 [ %t9258, %then2266 ], [ 17, %else2267 ]
  br label %merge2259
merge2259:
  %t9260 = phi i64 [ %t9253, %merge2262 ], [ %t9259, %merge2268 ]
  %t9261 = call i64 @rt_record_set(i64 %a0, i64 40, i64 257)
  %t9262 = icmp ne i64 1, 1
  br i1 %t9262, label %then2269, label %else2270
then2269:
  ret i64 1
else2270:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:close-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9266 = icmp eq i64 %argc, 1
  br i1 %t9266, label %argok2272, label %arityerr2271
arityerr2271:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.631)
  unreachable
argok2272:
  %t9267 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t9267)
  %t9268 = and i64 %t9267, -8
  %t9269 = inttoptr i64 %t9268 to ptr
  %t9270 = load i64, ptr %t9269
  %t9271 = inttoptr i64 %t9270 to ptr
  %t9272 = call fastcc i64%t9271(i64 %t9267, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9273 = icmp ne i64 %t9272, 1
  br i1 %t9273, label %then2273, label %else2274
then2273:
  %t9274 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t9274)
  %t9275 = and i64 %t9274, -8
  %t9276 = inttoptr i64 %t9275 to ptr
  %t9277 = load i64, ptr %t9276
  %t9278 = inttoptr i64 %t9277 to ptr
  %t9279 = musttail call fastcc i64 %t9278(i64 %t9274, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9279
else2274:
  %t9280 = load i64, ptr @.sym.slot.633
  %t9281 = icmp eq i64 %t9280, 0
  br i1 %t9281, label %intern2275, label %interned2276
intern2275:
  %t9282 = call i64 @rt_intern(ptr @.str.sym.632)
  store i64 %t9282, ptr @.sym.slot.633
  br label %interned2276
interned2276:
  %t9283 = phi i64 [ %t9280, %else2274 ], [ %t9282, %intern2275 ]
  %t9284 = ptrtoint ptr @.str.obj.567 to i64
  %t9285 = or i64 %t9284, 7
  %t9286 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9286)
  %t9287 = and i64 %t9286, -8
  %t9288 = inttoptr i64 %t9287 to ptr
  %t9289 = load i64, ptr %t9288
  %t9290 = inttoptr i64 %t9289 to ptr
  %t9291 = musttail call fastcc i64 %t9290(i64 %t9286, i64 3, i64 %t9283, i64 %t9285, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9291
}

define fastcc i64 @"scheme.base:code:close-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9295 = icmp eq i64 %argc, 1
  br i1 %t9295, label %argok2278, label %arityerr2277
arityerr2277:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.635)
  unreachable
argok2278:
  %t9296 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t9296)
  %t9297 = and i64 %t9296, -8
  %t9298 = inttoptr i64 %t9297 to ptr
  %t9299 = load i64, ptr %t9298
  %t9300 = inttoptr i64 %t9299 to ptr
  %t9301 = call fastcc i64%t9300(i64 %t9296, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9302 = icmp ne i64 %t9301, 1
  br i1 %t9302, label %then2279, label %else2280
then2279:
  %t9303 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t9303)
  %t9304 = and i64 %t9303, -8
  %t9305 = inttoptr i64 %t9304 to ptr
  %t9306 = load i64, ptr %t9305
  %t9307 = inttoptr i64 %t9306 to ptr
  %t9308 = musttail call fastcc i64 %t9307(i64 %t9303, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9308
else2280:
  %t9309 = load i64, ptr @.sym.slot.637
  %t9310 = icmp eq i64 %t9309, 0
  br i1 %t9310, label %intern2281, label %interned2282
intern2281:
  %t9311 = call i64 @rt_intern(ptr @.str.sym.636)
  store i64 %t9311, ptr @.sym.slot.637
  br label %interned2282
interned2282:
  %t9312 = phi i64 [ %t9309, %else2280 ], [ %t9311, %intern2281 ]
  %t9313 = ptrtoint ptr @.str.obj.579 to i64
  %t9314 = or i64 %t9313, 7
  %t9315 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9315)
  %t9316 = and i64 %t9315, -8
  %t9317 = inttoptr i64 %t9316 to ptr
  %t9318 = load i64, ptr %t9317
  %t9319 = inttoptr i64 %t9318 to ptr
  %t9320 = musttail call fastcc i64 %t9319(i64 %t9315, i64 3, i64 %t9312, i64 %t9314, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9320
}

define fastcc i64 @"scheme.base:code:char-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9324 = icmp sge i64 %argc, 0
  br i1 %t9324, label %argok2284, label %arityerr2283
arityerr2283:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.639)
  unreachable
argok2284:
  %t9325 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9325
  %t9326 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9326
  %t9327 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9327
  %t9328 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9328
  %t9329 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9329
  %t9330 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9330
  %t9331 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9331
  %t9332 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9332
  %t9333 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t9334 = call i64 @rt_null_p(i64 %t9333)
  %t9335 = icmp ne i64 %t9334, 1
  br i1 %t9335, label %then2285, label %else2286
then2285:
  %t9336 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t9336)
  %t9337 = and i64 %t9336, -8
  %t9338 = inttoptr i64 %t9337 to ptr
  %t9339 = load i64, ptr %t9338
  %t9340 = inttoptr i64 %t9339 to ptr
  %t9341 = call fastcc i64%t9340(i64 %t9336, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9342 = load i64, ptr @.sym.slot.641
  %t9343 = icmp eq i64 %t9342, 0
  br i1 %t9343, label %intern2288, label %interned2289
intern2288:
  %t9344 = call i64 @rt_intern(ptr @.str.sym.640)
  store i64 %t9344, ptr @.sym.slot.641
  br label %interned2289
interned2289:
  %t9345 = phi i64 [ %t9342, %then2285 ], [ %t9344, %intern2288 ]
  %t9346 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t9346)
  %t9347 = and i64 %t9346, -8
  %t9348 = inttoptr i64 %t9347 to ptr
  %t9349 = load i64, ptr %t9348
  %t9350 = inttoptr i64 %t9349 to ptr
  %t9351 = call fastcc i64%t9350(i64 %t9346, i64 2, i64 %t9341, i64 %t9345, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2287
else2286:
  %t9352 = call i64 @rt_car(i64 %t9333)
  %t9353 = call i64 @rt_cdr(i64 %t9333)
  %t9354 = load i64, ptr @.sym.slot.641
  %t9355 = icmp eq i64 %t9354, 0
  br i1 %t9355, label %intern2290, label %interned2291
intern2290:
  %t9356 = call i64 @rt_intern(ptr @.str.sym.640)
  store i64 %t9356, ptr @.sym.slot.641
  br label %interned2291
interned2291:
  %t9357 = phi i64 [ %t9354, %else2286 ], [ %t9356, %intern2290 ]
  %t9358 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t9358)
  %t9359 = and i64 %t9358, -8
  %t9360 = inttoptr i64 %t9359 to ptr
  %t9361 = load i64, ptr %t9360
  %t9362 = inttoptr i64 %t9361 to ptr
  %t9363 = call fastcc i64%t9362(i64 %t9358, i64 3, i64 %t9352, i64 %t9353, i64 %t9357, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2287
merge2287:
  %t9364 = phi i64 [ %t9351, %interned2289 ], [ %t9363, %interned2291 ]
  %t9365 = call i64 @rt_record_ref(i64 %t9364, i64 24)
  %t9366 = load i64, ptr @"emit.internal:%port-buf"
  %t9367 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t9366, i64 1, i64 %t9364, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9368 = call i64 @rt_string_length(i64 %t9367)
  %t9369 = or i64 %t9365, %t9368
  %t9370 = and i64 %t9369, 7
  %t9371 = icmp eq i64 %t9370, 0
  br i1 %t9371, label %fixfast2292, label %fixslow2293
fixfast2292:
  %t9372 = icmp slt i64 %t9365, %t9368
  %t9373 = select i1 %t9372, i64 257, i64 1
  br label %fixmerge2294
fixslow2293:
  %t9374 = call i64 @rt_lt(i64 %t9365, i64 %t9368)
  br label %fixmerge2294
fixmerge2294:
  %t9375 = phi i64 [ %t9373, %fixfast2292 ], [ %t9374, %fixslow2293 ]
  %t9376 = icmp ne i64 %t9375, 1
  br i1 %t9376, label %then2295, label %else2296
then2295:
  ret i64 %t9375
else2296:
  %t9377 = load i64, ptr @"emit.internal:%port-more"
  %t9378 = call fastcc i64 @"emit.internal:code:%port-more"(i64 %t9377, i64 1, i64 %t9364, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9379 = call i64 @rt_not(i64 %t9378)
  %t9380 = icmp ne i64 %t9379, 1
  br i1 %t9380, label %then2297, label %else2298
then2297:
  ret i64 %t9379
else2298:
  %t9381 = call i64 @rt_record_ref(i64 %t9364, i64 32)
  %t9382 = call i64 @rt_cdr(i64 %t9381)
  %t9383 = call i64 @rt_input_ready(i64 %t9382)
  ret i64 %t9383
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9384 = call i64 @rt_null_p(i64 2)
  %t9385 = icmp ne i64 %t9384, 1
  br i1 %t9385, label %then2299, label %else2300
then2299:
  %t9386 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t9386)
  %t9387 = and i64 %t9386, -8
  %t9388 = inttoptr i64 %t9387 to ptr
  %t9389 = load i64, ptr %t9388
  %t9390 = inttoptr i64 %t9389 to ptr
  %t9391 = call fastcc i64%t9390(i64 %t9386, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9392 = load i64, ptr @.sym.slot.641
  %t9393 = icmp eq i64 %t9392, 0
  br i1 %t9393, label %intern2302, label %interned2303
intern2302:
  %t9394 = call i64 @rt_intern(ptr @.str.sym.640)
  store i64 %t9394, ptr @.sym.slot.641
  br label %interned2303
interned2303:
  %t9395 = phi i64 [ %t9392, %then2299 ], [ %t9394, %intern2302 ]
  %t9396 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t9396)
  %t9397 = and i64 %t9396, -8
  %t9398 = inttoptr i64 %t9397 to ptr
  %t9399 = load i64, ptr %t9398
  %t9400 = inttoptr i64 %t9399 to ptr
  %t9401 = call fastcc i64%t9400(i64 %t9396, i64 2, i64 %t9391, i64 %t9395, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2301
else2300:
  %t9402 = call i64 @rt_car(i64 2)
  %t9403 = call i64 @rt_cdr(i64 2)
  %t9404 = load i64, ptr @.sym.slot.641
  %t9405 = icmp eq i64 %t9404, 0
  br i1 %t9405, label %intern2304, label %interned2305
intern2304:
  %t9406 = call i64 @rt_intern(ptr @.str.sym.640)
  store i64 %t9406, ptr @.sym.slot.641
  br label %interned2305
interned2305:
  %t9407 = phi i64 [ %t9404, %else2300 ], [ %t9406, %intern2304 ]
  %t9408 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t9408)
  %t9409 = and i64 %t9408, -8
  %t9410 = inttoptr i64 %t9409 to ptr
  %t9411 = load i64, ptr %t9410
  %t9412 = inttoptr i64 %t9411 to ptr
  %t9413 = call fastcc i64%t9412(i64 %t9408, i64 3, i64 %t9402, i64 %t9403, i64 %t9407, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2301
merge2301:
  %t9414 = phi i64 [ %t9401, %interned2303 ], [ %t9413, %interned2305 ]
  %t9415 = call i64 @rt_record_ref(i64 %t9414, i64 24)
  %t9416 = load i64, ptr @"emit.internal:%port-buf"
  %t9417 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t9416, i64 1, i64 %t9414, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9418 = call i64 @rt_string_length(i64 %t9417)
  %t9419 = or i64 %t9415, %t9418
  %t9420 = and i64 %t9419, 7
  %t9421 = icmp eq i64 %t9420, 0
  br i1 %t9421, label %fixfast2306, label %fixslow2307
fixfast2306:
  %t9422 = icmp slt i64 %t9415, %t9418
  %t9423 = select i1 %t9422, i64 257, i64 1
  br label %fixmerge2308
fixslow2307:
  %t9424 = call i64 @rt_lt(i64 %t9415, i64 %t9418)
  br label %fixmerge2308
fixmerge2308:
  %t9425 = phi i64 [ %t9423, %fixfast2306 ], [ %t9424, %fixslow2307 ]
  %t9426 = icmp ne i64 %t9425, 1
  br i1 %t9426, label %then2309, label %else2310
then2309:
  ret i64 %t9425
else2310:
  %t9427 = load i64, ptr @"emit.internal:%port-more"
  %t9428 = call fastcc i64 @"emit.internal:code:%port-more"(i64 %t9427, i64 1, i64 %t9414, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9429 = call i64 @rt_not(i64 %t9428)
  %t9430 = icmp ne i64 %t9429, 1
  br i1 %t9430, label %then2311, label %else2312
then2311:
  ret i64 %t9429
else2312:
  %t9431 = call i64 @rt_record_ref(i64 %t9414, i64 32)
  %t9432 = call i64 @rt_cdr(i64 %t9431)
  %t9433 = call i64 @rt_input_ready(i64 %t9432)
  ret i64 %t9433
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cchar-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9434 = icmp ne i64 1, 1
  br i1 %t9434, label %then2313, label %else2314
then2313:
  %t9435 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t9435)
  %t9436 = and i64 %t9435, -8
  %t9437 = inttoptr i64 %t9436 to ptr
  %t9438 = load i64, ptr %t9437
  %t9439 = inttoptr i64 %t9438 to ptr
  %t9440 = call fastcc i64%t9439(i64 %t9435, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9441 = load i64, ptr @.sym.slot.641
  %t9442 = icmp eq i64 %t9441, 0
  br i1 %t9442, label %intern2316, label %interned2317
intern2316:
  %t9443 = call i64 @rt_intern(ptr @.str.sym.640)
  store i64 %t9443, ptr @.sym.slot.641
  br label %interned2317
interned2317:
  %t9444 = phi i64 [ %t9441, %then2313 ], [ %t9443, %intern2316 ]
  %t9445 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t9445)
  %t9446 = and i64 %t9445, -8
  %t9447 = inttoptr i64 %t9446 to ptr
  %t9448 = load i64, ptr %t9447
  %t9449 = inttoptr i64 %t9448 to ptr
  %t9450 = call fastcc i64%t9449(i64 %t9445, i64 2, i64 %t9440, i64 %t9444, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2315
else2314:
  %t9451 = load i64, ptr @.sym.slot.641
  %t9452 = icmp eq i64 %t9451, 0
  br i1 %t9452, label %intern2318, label %interned2319
intern2318:
  %t9453 = call i64 @rt_intern(ptr @.str.sym.640)
  store i64 %t9453, ptr @.sym.slot.641
  br label %interned2319
interned2319:
  %t9454 = phi i64 [ %t9451, %else2314 ], [ %t9453, %intern2318 ]
  %t9455 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t9455)
  %t9456 = and i64 %t9455, -8
  %t9457 = inttoptr i64 %t9456 to ptr
  %t9458 = load i64, ptr %t9457
  %t9459 = inttoptr i64 %t9458 to ptr
  %t9460 = call fastcc i64%t9459(i64 %t9455, i64 3, i64 %a0, i64 2, i64 %t9454, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2315
merge2315:
  %t9461 = phi i64 [ %t9450, %interned2317 ], [ %t9460, %interned2319 ]
  %t9462 = call i64 @rt_record_ref(i64 %t9461, i64 24)
  %t9463 = load i64, ptr @"emit.internal:%port-buf"
  %t9464 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t9463, i64 1, i64 %t9461, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9465 = call i64 @rt_string_length(i64 %t9464)
  %t9466 = or i64 %t9462, %t9465
  %t9467 = and i64 %t9466, 7
  %t9468 = icmp eq i64 %t9467, 0
  br i1 %t9468, label %fixfast2320, label %fixslow2321
fixfast2320:
  %t9469 = icmp slt i64 %t9462, %t9465
  %t9470 = select i1 %t9469, i64 257, i64 1
  br label %fixmerge2322
fixslow2321:
  %t9471 = call i64 @rt_lt(i64 %t9462, i64 %t9465)
  br label %fixmerge2322
fixmerge2322:
  %t9472 = phi i64 [ %t9470, %fixfast2320 ], [ %t9471, %fixslow2321 ]
  %t9473 = icmp ne i64 %t9472, 1
  br i1 %t9473, label %then2323, label %else2324
then2323:
  ret i64 %t9472
else2324:
  %t9474 = load i64, ptr @"emit.internal:%port-more"
  %t9475 = call fastcc i64 @"emit.internal:code:%port-more"(i64 %t9474, i64 1, i64 %t9461, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9476 = call i64 @rt_not(i64 %t9475)
  %t9477 = icmp ne i64 %t9476, 1
  br i1 %t9477, label %then2325, label %else2326
then2325:
  ret i64 %t9476
else2326:
  %t9478 = call i64 @rt_record_ref(i64 %t9461, i64 32)
  %t9479 = call i64 @rt_cdr(i64 %t9478)
  %t9480 = call i64 @rt_input_ready(i64 %t9479)
  ret i64 %t9480
}

define fastcc i64 @"scheme.base:code:u8-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9484 = icmp sge i64 %argc, 0
  br i1 %t9484, label %argok2328, label %arityerr2327
arityerr2327:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.643)
  unreachable
argok2328:
  %t9485 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9485
  %t9486 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9486
  %t9487 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9487
  %t9488 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9488
  %t9489 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9489
  %t9490 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9490
  %t9491 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9491
  %t9492 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9492
  %t9493 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t9494 = load i64, ptr @.sym.slot.645
  %t9495 = icmp eq i64 %t9494, 0
  br i1 %t9495, label %intern2329, label %interned2330
intern2329:
  %t9496 = call i64 @rt_intern(ptr @.str.sym.644)
  store i64 %t9496, ptr @.sym.slot.645
  br label %interned2330
interned2330:
  %t9497 = phi i64 [ %t9494, %argok2328 ], [ %t9496, %intern2329 ]
  %t9498 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t9498)
  %t9499 = and i64 %t9498, -8
  %t9500 = inttoptr i64 %t9499 to ptr
  %t9501 = load i64, ptr %t9500
  %t9502 = inttoptr i64 %t9501 to ptr
  %t9503 = call fastcc i64%t9502(i64 %t9498, i64 2, i64 %t9493, i64 %t9497, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9504 = call i64 @rt_record_ref(i64 %t9503, i64 24)
  %t9505 = call i64 @rt_record_ref(i64 %t9503, i64 16)
  %t9506 = call i64 @rt_bytevector_length(i64 %t9505)
  %t9507 = or i64 %t9504, %t9506
  %t9508 = and i64 %t9507, 7
  %t9509 = icmp eq i64 %t9508, 0
  br i1 %t9509, label %fixfast2331, label %fixslow2332
fixfast2331:
  %t9510 = icmp slt i64 %t9504, %t9506
  %t9511 = select i1 %t9510, i64 257, i64 1
  br label %fixmerge2333
fixslow2332:
  %t9512 = call i64 @rt_lt(i64 %t9504, i64 %t9506)
  br label %fixmerge2333
fixmerge2333:
  %t9513 = phi i64 [ %t9511, %fixfast2331 ], [ %t9512, %fixslow2332 ]
  %t9514 = icmp ne i64 %t9513, 1
  br i1 %t9514, label %then2334, label %else2335
then2334:
  ret i64 %t9513
else2335:
  %t9515 = call i64 @rt_record_ref(i64 %t9503, i64 32)
  %t9516 = call i64 @rt_pair_p(i64 %t9515)
  %t9517 = call i64 @rt_not(i64 %t9516)
  %t9518 = icmp ne i64 %t9517, 1
  br i1 %t9518, label %then2336, label %else2337
then2336:
  ret i64 %t9517
else2337:
  %t9519 = call i64 @rt_record_ref(i64 %t9503, i64 32)
  %t9520 = call i64 @rt_cdr(i64 %t9519)
  %t9521 = call i64 @rt_input_ready(i64 %t9520)
  ret i64 %t9521
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cu8-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9522 = load i64, ptr @.sym.slot.645
  %t9523 = icmp eq i64 %t9522, 0
  br i1 %t9523, label %intern2338, label %interned2339
intern2338:
  %t9524 = call i64 @rt_intern(ptr @.str.sym.644)
  store i64 %t9524, ptr @.sym.slot.645
  br label %interned2339
interned2339:
  %t9525 = phi i64 [ %t9522, %entry ], [ %t9524, %intern2338 ]
  %t9526 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t9526)
  %t9527 = and i64 %t9526, -8
  %t9528 = inttoptr i64 %t9527 to ptr
  %t9529 = load i64, ptr %t9528
  %t9530 = inttoptr i64 %t9529 to ptr
  %t9531 = call fastcc i64%t9530(i64 %t9526, i64 2, i64 2, i64 %t9525, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9532 = call i64 @rt_record_ref(i64 %t9531, i64 24)
  %t9533 = call i64 @rt_record_ref(i64 %t9531, i64 16)
  %t9534 = call i64 @rt_bytevector_length(i64 %t9533)
  %t9535 = or i64 %t9532, %t9534
  %t9536 = and i64 %t9535, 7
  %t9537 = icmp eq i64 %t9536, 0
  br i1 %t9537, label %fixfast2340, label %fixslow2341
fixfast2340:
  %t9538 = icmp slt i64 %t9532, %t9534
  %t9539 = select i1 %t9538, i64 257, i64 1
  br label %fixmerge2342
fixslow2341:
  %t9540 = call i64 @rt_lt(i64 %t9532, i64 %t9534)
  br label %fixmerge2342
fixmerge2342:
  %t9541 = phi i64 [ %t9539, %fixfast2340 ], [ %t9540, %fixslow2341 ]
  %t9542 = icmp ne i64 %t9541, 1
  br i1 %t9542, label %then2343, label %else2344
then2343:
  ret i64 %t9541
else2344:
  %t9543 = call i64 @rt_record_ref(i64 %t9531, i64 32)
  %t9544 = call i64 @rt_pair_p(i64 %t9543)
  %t9545 = call i64 @rt_not(i64 %t9544)
  %t9546 = icmp ne i64 %t9545, 1
  br i1 %t9546, label %then2345, label %else2346
then2345:
  ret i64 %t9545
else2346:
  %t9547 = call i64 @rt_record_ref(i64 %t9531, i64 32)
  %t9548 = call i64 @rt_cdr(i64 %t9547)
  %t9549 = call i64 @rt_input_ready(i64 %t9548)
  ret i64 %t9549
}

define fastcc i64 @"scheme.base:code:%check-binary-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9553 = icmp eq i64 %argc, 3
  br i1 %t9553, label %argok2348, label %arityerr2347
arityerr2347:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.647)
  unreachable
argok2348:
  %t9554 = icmp ne i64 %a1, 1
  br i1 %t9554, label %then2349, label %else2350
then2349:
  %t9555 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t9555)
  %t9556 = and i64 %t9555, -8
  %t9557 = inttoptr i64 %t9556 to ptr
  %t9558 = load i64, ptr %t9557
  %t9559 = inttoptr i64 %t9558 to ptr
  %t9560 = call fastcc i64%t9559(i64 %t9555, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2351
else2350:
  %t9561 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t9561)
  %t9562 = and i64 %t9561, -8
  %t9563 = inttoptr i64 %t9562 to ptr
  %t9564 = load i64, ptr %t9563
  %t9565 = inttoptr i64 %t9564 to ptr
  %t9566 = call fastcc i64%t9565(i64 %t9561, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2351
merge2351:
  %t9567 = phi i64 [ %t9560, %then2349 ], [ %t9566, %else2350 ]
  %t9568 = call i64 @rt_not(i64 %t9567)
  %t9569 = icmp ne i64 %t9568, 1
  br i1 %t9569, label %then2352, label %else2353
then2352:
  %t9570 = icmp ne i64 %a1, 1
  br i1 %t9570, label %then2354, label %else2355
then2354:
  %t9571 = ptrtoint ptr @.str.obj.567 to i64
  %t9572 = or i64 %t9571, 7
  br label %merge2356
else2355:
  %t9573 = ptrtoint ptr @.str.obj.579 to i64
  %t9574 = or i64 %t9573, 7
  br label %merge2356
merge2356:
  %t9575 = phi i64 [ %t9572, %then2354 ], [ %t9574, %else2355 ]
  %t9576 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9576)
  %t9577 = and i64 %t9576, -8
  %t9578 = inttoptr i64 %t9577 to ptr
  %t9579 = load i64, ptr %t9578
  %t9580 = inttoptr i64 %t9579 to ptr
  %t9581 = musttail call fastcc i64 %t9580(i64 %t9576, i64 3, i64 %a2, i64 %t9575, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9581
else2353:
  %t9582 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t9583 = icmp ne i64 %t9582, 1
  br i1 %t9583, label %then2357, label %else2358
then2357:
  %t9584 = ptrtoint ptr @.str.obj.569 to i64
  %t9585 = or i64 %t9584, 7
  %t9586 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9586)
  %t9587 = and i64 %t9586, -8
  %t9588 = inttoptr i64 %t9587 to ptr
  %t9589 = load i64, ptr %t9588
  %t9590 = inttoptr i64 %t9589 to ptr
  %t9591 = musttail call fastcc i64 %t9590(i64 %t9586, i64 3, i64 %a2, i64 %t9585, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9591
else2358:
  %t9592 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t9593 = icmp ne i64 %t9592, 1
  br i1 %t9593, label %then2359, label %else2360
then2359:
  ret i64 %a0
else2360:
  %t9594 = ptrtoint ptr @.str.obj.649 to i64
  %t9595 = or i64 %t9594, 7
  %t9596 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9596)
  %t9597 = and i64 %t9596, -8
  %t9598 = inttoptr i64 %t9597 to ptr
  %t9599 = load i64, ptr %t9598
  %t9600 = inttoptr i64 %t9599 to ptr
  %t9601 = musttail call fastcc i64 %t9600(i64 %t9596, i64 3, i64 %a2, i64 %t9595, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9601
}

define fastcc i64 @"scheme.base:code:%binary-input-arg"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9605 = icmp eq i64 %argc, 2
  br i1 %t9605, label %argok2362, label %arityerr2361
arityerr2361:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.651)
  unreachable
argok2362:
  %t9606 = call i64 @rt_null_p(i64 %a0)
  %t9607 = icmp ne i64 %t9606, 1
  br i1 %t9607, label %then2363, label %else2364
then2363:
  %t9608 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t9608)
  %t9609 = and i64 %t9608, -8
  %t9610 = inttoptr i64 %t9609 to ptr
  %t9611 = load i64, ptr %t9610
  %t9612 = inttoptr i64 %t9611 to ptr
  %t9613 = call fastcc i64%t9612(i64 %t9608, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2365
else2364:
  %t9614 = call i64 @rt_car(i64 %a0)
  br label %merge2365
merge2365:
  %t9615 = phi i64 [ %t9613, %then2363 ], [ %t9614, %else2364 ]
  %t9616 = load i64, ptr @"scheme.base:%check-binary-port"
  call void @rt_check_callable(i64 %t9616)
  %t9617 = and i64 %t9616, -8
  %t9618 = inttoptr i64 %t9617 to ptr
  %t9619 = load i64, ptr %t9618
  %t9620 = inttoptr i64 %t9619 to ptr
  %t9621 = musttail call fastcc i64 %t9620(i64 %t9616, i64 3, i64 %t9615, i64 257, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9621
}

define fastcc i64 @"scheme.base:code:%binary-output-arg"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9625 = icmp eq i64 %argc, 2
  br i1 %t9625, label %argok2367, label %arityerr2366
arityerr2366:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.653)
  unreachable
argok2367:
  %t9626 = call i64 @rt_null_p(i64 %a0)
  %t9627 = icmp ne i64 %t9626, 1
  br i1 %t9627, label %then2368, label %else2369
then2368:
  %t9628 = load i64, ptr @"scheme.base:current-output-port"
  call void @rt_check_callable(i64 %t9628)
  %t9629 = and i64 %t9628, -8
  %t9630 = inttoptr i64 %t9629 to ptr
  %t9631 = load i64, ptr %t9630
  %t9632 = inttoptr i64 %t9631 to ptr
  %t9633 = call fastcc i64%t9632(i64 %t9628, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2370
else2369:
  %t9634 = call i64 @rt_car(i64 %a0)
  br label %merge2370
merge2370:
  %t9635 = phi i64 [ %t9633, %then2368 ], [ %t9634, %else2369 ]
  %t9636 = load i64, ptr @"scheme.base:%check-binary-port"
  call void @rt_check_callable(i64 %t9636)
  %t9637 = and i64 %t9636, -8
  %t9638 = inttoptr i64 %t9637 to ptr
  %t9639 = load i64, ptr %t9638
  %t9640 = inttoptr i64 %t9639 to ptr
  %t9641 = musttail call fastcc i64 %t9640(i64 %t9636, i64 3, i64 %t9635, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9641
}

define fastcc i64 @"scheme.base:code:%byte-range"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9645 = icmp eq i64 %argc, 3
  br i1 %t9645, label %argok2372, label %arityerr2371
arityerr2371:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.655)
  unreachable
argok2372:
  %t9646 = call i64 @rt_bytevector_length(i64 %a1)
  %t9647 = call i64 @rt_pair_p(i64 %a2)
  %t9648 = icmp ne i64 %t9647, 1
  br i1 %t9648, label %then2373, label %else2374
then2373:
  %t9649 = call i64 @rt_cdr(i64 %a2)
  %t9650 = call i64 @rt_pair_p(i64 %t9649)
  br label %merge2375
else2374:
  br label %merge2375
merge2375:
  %t9651 = phi i64 [ %t9650, %then2373 ], [ 1, %else2374 ]
  %t9652 = icmp ne i64 %t9651, 1
  br i1 %t9652, label %then2376, label %else2377
then2376:
  %t9653 = load i64, ptr @"scheme.base:cadr"
  call void @rt_check_callable(i64 %t9653)
  %t9654 = and i64 %t9653, -8
  %t9655 = inttoptr i64 %t9654 to ptr
  %t9656 = load i64, ptr %t9655
  %t9657 = inttoptr i64 %t9656 to ptr
  %t9658 = call fastcc i64%t9657(i64 %t9653, i64 1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2378
else2377:
  br label %merge2378
merge2378:
  %t9659 = phi i64 [ %t9658, %then2376 ], [ 0, %else2377 ]
  %t9660 = call i64 @rt_pair_p(i64 %a2)
  %t9661 = icmp ne i64 %t9660, 1
  br i1 %t9661, label %then2379, label %else2380
then2379:
  %t9662 = call i64 @rt_cdr(i64 %a2)
  %t9663 = call i64 @rt_pair_p(i64 %t9662)
  %t9664 = icmp ne i64 %t9663, 1
  br i1 %t9664, label %then2382, label %else2383
then2382:
  %t9665 = load i64, ptr @"scheme.base:cddr"
  call void @rt_check_callable(i64 %t9665)
  %t9666 = and i64 %t9665, -8
  %t9667 = inttoptr i64 %t9666 to ptr
  %t9668 = load i64, ptr %t9667
  %t9669 = inttoptr i64 %t9668 to ptr
  %t9670 = call fastcc i64%t9669(i64 %t9665, i64 1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9671 = call i64 @rt_pair_p(i64 %t9670)
  br label %merge2384
else2383:
  br label %merge2384
merge2384:
  %t9672 = phi i64 [ %t9671, %then2382 ], [ 1, %else2383 ]
  br label %merge2381
else2380:
  br label %merge2381
merge2381:
  %t9673 = phi i64 [ %t9672, %merge2384 ], [ 1, %else2380 ]
  %t9674 = icmp ne i64 %t9673, 1
  br i1 %t9674, label %then2385, label %else2386
then2385:
  %t9675 = load i64, ptr @"emit.internal:caddr"
  %t9676 = call fastcc i64 @"emit.internal:code:caddr"(i64 %t9675, i64 1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2387
else2386:
  br label %merge2387
merge2387:
  %t9677 = phi i64 [ %t9676, %then2385 ], [ %t9646, %else2386 ]
  %t9678 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t9678)
  %t9679 = and i64 %t9678, -8
  %t9680 = inttoptr i64 %t9679 to ptr
  %t9681 = load i64, ptr %t9680
  %t9682 = inttoptr i64 %t9681 to ptr
  %t9683 = call fastcc i64%t9682(i64 %t9678, i64 1, i64 %t9659, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9684 = icmp ne i64 %t9683, 1
  br i1 %t9684, label %then2388, label %else2389
then2388:
  %t9685 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t9685)
  %t9686 = and i64 %t9685, -8
  %t9687 = inttoptr i64 %t9686 to ptr
  %t9688 = load i64, ptr %t9687
  %t9689 = inttoptr i64 %t9688 to ptr
  %t9690 = call fastcc i64%t9689(i64 %t9685, i64 1, i64 %t9677, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9691 = icmp ne i64 %t9690, 1
  br i1 %t9691, label %then2391, label %else2392
then2391:
  %t9692 = or i64 0, %t9659
  %t9693 = and i64 %t9692, 7
  %t9694 = icmp eq i64 %t9693, 0
  br i1 %t9694, label %fixfast2394, label %fixslow2395
fixfast2394:
  %t9695 = icmp slt i64 0, %t9659
  %t9696 = select i1 %t9695, i64 257, i64 1
  br label %fixmerge2396
fixslow2395:
  %t9697 = call i64 @rt_lt(i64 0, i64 %t9659)
  br label %fixmerge2396
fixmerge2396:
  %t9698 = phi i64 [ %t9696, %fixfast2394 ], [ %t9697, %fixslow2395 ]
  %t9699 = icmp ne i64 %t9698, 1
  br i1 %t9699, label %then2397, label %else2398
then2397:
  br label %merge2399
else2398:
  %t9700 = or i64 0, %t9659
  %t9701 = and i64 %t9700, 7
  %t9702 = icmp eq i64 %t9701, 0
  br i1 %t9702, label %fixfast2400, label %fixslow2401
fixfast2400:
  %t9703 = icmp eq i64 0, %t9659
  %t9704 = select i1 %t9703, i64 257, i64 1
  br label %fixmerge2402
fixslow2401:
  %t9705 = call i64 @rt_num_eq(i64 0, i64 %t9659)
  br label %fixmerge2402
fixmerge2402:
  %t9706 = phi i64 [ %t9704, %fixfast2400 ], [ %t9705, %fixslow2401 ]
  br label %merge2399
merge2399:
  %t9707 = phi i64 [ 257, %then2397 ], [ %t9706, %fixmerge2402 ]
  %t9708 = icmp ne i64 %t9707, 1
  br i1 %t9708, label %then2403, label %else2404
then2403:
  %t9709 = or i64 %t9659, %t9677
  %t9710 = and i64 %t9709, 7
  %t9711 = icmp eq i64 %t9710, 0
  br i1 %t9711, label %fixfast2406, label %fixslow2407
fixfast2406:
  %t9712 = icmp slt i64 %t9659, %t9677
  %t9713 = select i1 %t9712, i64 257, i64 1
  br label %fixmerge2408
fixslow2407:
  %t9714 = call i64 @rt_lt(i64 %t9659, i64 %t9677)
  br label %fixmerge2408
fixmerge2408:
  %t9715 = phi i64 [ %t9713, %fixfast2406 ], [ %t9714, %fixslow2407 ]
  %t9716 = icmp ne i64 %t9715, 1
  br i1 %t9716, label %then2409, label %else2410
then2409:
  br label %merge2411
else2410:
  %t9717 = or i64 %t9659, %t9677
  %t9718 = and i64 %t9717, 7
  %t9719 = icmp eq i64 %t9718, 0
  br i1 %t9719, label %fixfast2412, label %fixslow2413
fixfast2412:
  %t9720 = icmp eq i64 %t9659, %t9677
  %t9721 = select i1 %t9720, i64 257, i64 1
  br label %fixmerge2414
fixslow2413:
  %t9722 = call i64 @rt_num_eq(i64 %t9659, i64 %t9677)
  br label %fixmerge2414
fixmerge2414:
  %t9723 = phi i64 [ %t9721, %fixfast2412 ], [ %t9722, %fixslow2413 ]
  br label %merge2411
merge2411:
  %t9724 = phi i64 [ 257, %then2409 ], [ %t9723, %fixmerge2414 ]
  %t9725 = icmp ne i64 %t9724, 1
  br i1 %t9725, label %then2415, label %else2416
then2415:
  %t9726 = or i64 %t9677, %t9646
  %t9727 = and i64 %t9726, 7
  %t9728 = icmp eq i64 %t9727, 0
  br i1 %t9728, label %fixfast2418, label %fixslow2419
fixfast2418:
  %t9729 = icmp slt i64 %t9677, %t9646
  %t9730 = select i1 %t9729, i64 257, i64 1
  br label %fixmerge2420
fixslow2419:
  %t9731 = call i64 @rt_lt(i64 %t9677, i64 %t9646)
  br label %fixmerge2420
fixmerge2420:
  %t9732 = phi i64 [ %t9730, %fixfast2418 ], [ %t9731, %fixslow2419 ]
  %t9733 = icmp ne i64 %t9732, 1
  br i1 %t9733, label %then2421, label %else2422
then2421:
  br label %merge2423
else2422:
  %t9734 = or i64 %t9677, %t9646
  %t9735 = and i64 %t9734, 7
  %t9736 = icmp eq i64 %t9735, 0
  br i1 %t9736, label %fixfast2424, label %fixslow2425
fixfast2424:
  %t9737 = icmp eq i64 %t9677, %t9646
  %t9738 = select i1 %t9737, i64 257, i64 1
  br label %fixmerge2426
fixslow2425:
  %t9739 = call i64 @rt_num_eq(i64 %t9677, i64 %t9646)
  br label %fixmerge2426
fixmerge2426:
  %t9740 = phi i64 [ %t9738, %fixfast2424 ], [ %t9739, %fixslow2425 ]
  br label %merge2423
merge2423:
  %t9741 = phi i64 [ 257, %then2421 ], [ %t9740, %fixmerge2426 ]
  br label %merge2417
else2416:
  br label %merge2417
merge2417:
  %t9742 = phi i64 [ %t9741, %merge2423 ], [ 1, %else2416 ]
  br label %merge2405
else2404:
  br label %merge2405
merge2405:
  %t9743 = phi i64 [ %t9742, %merge2417 ], [ 1, %else2404 ]
  br label %merge2393
else2392:
  br label %merge2393
merge2393:
  %t9744 = phi i64 [ %t9743, %merge2405 ], [ 1, %else2392 ]
  br label %merge2390
else2389:
  br label %merge2390
merge2390:
  %t9745 = phi i64 [ %t9744, %merge2393 ], [ 1, %else2389 ]
  %t9746 = icmp ne i64 %t9745, 1
  br i1 %t9746, label %then2427, label %else2428
then2427:
  %t9747 = call i64 @rt_cons(i64 %t9659, i64 %t9677)
  ret i64 %t9747
else2428:
  %t9748 = ptrtoint ptr @.str.obj.282 to i64
  %t9749 = or i64 %t9748, 7
  %t9750 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9750)
  %t9751 = and i64 %t9750, -8
  %t9752 = inttoptr i64 %t9751 to ptr
  %t9753 = load i64, ptr %t9752
  %t9754 = inttoptr i64 %t9753 to ptr
  %t9755 = musttail call fastcc i64 %t9754(i64 %t9750, i64 5, i64 %a0, i64 %t9749, i64 %t9659, i64 %t9677, i64 %t9646, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9755
}

define fastcc i64 @"scheme.base:code:open-input-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9759 = icmp eq i64 %argc, 1
  br i1 %t9759, label %argok2430, label %arityerr2429
arityerr2429:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.657)
  unreachable
argok2430:
  %t9760 = call i64 @rt_bytevector_p(i64 %a0)
  %t9761 = icmp ne i64 %t9760, 1
  br i1 %t9761, label %then2431, label %else2432
then2431:
  %t9762 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t9762)
  %t9763 = and i64 %t9762, -8
  %t9764 = inttoptr i64 %t9763 to ptr
  %t9765 = load i64, ptr %t9764
  %t9766 = inttoptr i64 %t9765 to ptr
  %t9767 = call fastcc i64%t9766(i64 %t9762, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9768 = load i64, ptr @"emit.internal:%make-binary-port"
  %t9769 = musttail call fastcc i64 @"emit.internal:code:%make-binary-port"(i64 %t9768, i64 4, i64 257, i64 %t9767, i64 0, i64 257, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9769
else2432:
  %t9770 = load i64, ptr @.sym.slot.659
  %t9771 = icmp eq i64 %t9770, 0
  br i1 %t9771, label %intern2433, label %interned2434
intern2433:
  %t9772 = call i64 @rt_intern(ptr @.str.sym.658)
  store i64 %t9772, ptr @.sym.slot.659
  br label %interned2434
interned2434:
  %t9773 = phi i64 [ %t9770, %else2432 ], [ %t9772, %intern2433 ]
  %t9774 = ptrtoint ptr @.str.obj.661 to i64
  %t9775 = or i64 %t9774, 7
  %t9776 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9776)
  %t9777 = and i64 %t9776, -8
  %t9778 = inttoptr i64 %t9777 to ptr
  %t9779 = load i64, ptr %t9778
  %t9780 = inttoptr i64 %t9779 to ptr
  %t9781 = musttail call fastcc i64 %t9780(i64 %t9776, i64 3, i64 %t9773, i64 %t9775, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9781
}

define fastcc i64 @"scheme.base:code:open-output-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9785 = icmp eq i64 %argc, 0
  br i1 %t9785, label %argok2436, label %arityerr2435
arityerr2435:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.663)
  unreachable
argok2436:
  %t9786 = call i64 @rt_make_bytevector(i64 128, i64 0)
  %t9787 = load i64, ptr @"emit.internal:%make-binary-port"
  %t9788 = musttail call fastcc i64 @"emit.internal:code:%make-binary-port"(i64 %t9787, i64 4, i64 1, i64 %t9786, i64 0, i64 257, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9788
}

define fastcc i64 @"scheme.base:code:get-output-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9792 = icmp eq i64 %argc, 1
  br i1 %t9792, label %argok2438, label %arityerr2437
arityerr2437:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.665)
  unreachable
argok2438:
  %t9793 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t9793)
  %t9794 = and i64 %t9793, -8
  %t9795 = inttoptr i64 %t9794 to ptr
  %t9796 = load i64, ptr %t9795
  %t9797 = inttoptr i64 %t9796 to ptr
  %t9798 = call fastcc i64%t9797(i64 %t9793, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9799 = icmp ne i64 %t9798, 1
  br i1 %t9799, label %then2439, label %else2440
then2439:
  %t9800 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t9801 = icmp ne i64 %t9800, 1
  br i1 %t9801, label %then2442, label %else2443
then2442:
  %t9802 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t9803 = call i64 @rt_eq_p(i64 %t9802, i64 257)
  br label %merge2444
else2443:
  br label %merge2444
merge2444:
  %t9804 = phi i64 [ %t9803, %then2442 ], [ 1, %else2443 ]
  br label %merge2441
else2440:
  br label %merge2441
merge2441:
  %t9805 = phi i64 [ %t9804, %merge2444 ], [ 1, %else2440 ]
  %t9806 = icmp ne i64 %t9805, 1
  br i1 %t9806, label %then2445, label %else2446
then2445:
  %t9807 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t9808 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t9809 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t9809)
  %t9810 = and i64 %t9809, -8
  %t9811 = inttoptr i64 %t9810 to ptr
  %t9812 = load i64, ptr %t9811
  %t9813 = inttoptr i64 %t9812 to ptr
  %t9814 = musttail call fastcc i64 %t9813(i64 %t9809, i64 3, i64 %t9807, i64 0, i64 %t9808, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9814
else2446:
  %t9815 = load i64, ptr @.sym.slot.667
  %t9816 = icmp eq i64 %t9815, 0
  br i1 %t9816, label %intern2447, label %interned2448
intern2447:
  %t9817 = call i64 @rt_intern(ptr @.str.sym.666)
  store i64 %t9817, ptr @.sym.slot.667
  br label %interned2448
interned2448:
  %t9818 = phi i64 [ %t9815, %else2446 ], [ %t9817, %intern2447 ]
  %t9819 = ptrtoint ptr @.str.obj.669 to i64
  %t9820 = or i64 %t9819, 7
  %t9821 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9821)
  %t9822 = and i64 %t9821, -8
  %t9823 = inttoptr i64 %t9822 to ptr
  %t9824 = load i64, ptr %t9823
  %t9825 = inttoptr i64 %t9824 to ptr
  %t9826 = musttail call fastcc i64 %t9825(i64 %t9821, i64 3, i64 %t9818, i64 %t9820, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9826
}

define fastcc i64 @"scheme.base:code:%byte-compact!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9830 = icmp eq i64 %argc, 1
  br i1 %t9830, label %argok2450, label %arityerr2449
arityerr2449:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.671)
  unreachable
argok2450:
  %t9831 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t9832 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t9833 = call i64 @rt_pair_p(i64 %t9832)
  %t9834 = icmp ne i64 %t9833, 1
  br i1 %t9834, label %then2451, label %else2452
then2451:
  %t9835 = or i64 32768, %t9831
  %t9836 = and i64 %t9835, 7
  %t9837 = icmp eq i64 %t9836, 0
  br i1 %t9837, label %fixfast2454, label %fixslow2455
fixfast2454:
  %t9838 = icmp slt i64 32768, %t9831
  %t9839 = select i1 %t9838, i64 257, i64 1
  br label %fixmerge2456
fixslow2455:
  %t9840 = call i64 @rt_lt(i64 32768, i64 %t9831)
  br label %fixmerge2456
fixmerge2456:
  %t9841 = phi i64 [ %t9839, %fixfast2454 ], [ %t9840, %fixslow2455 ]
  %t9842 = icmp ne i64 %t9841, 1
  br i1 %t9842, label %then2457, label %else2458
then2457:
  br label %merge2459
else2458:
  %t9843 = or i64 32768, %t9831
  %t9844 = and i64 %t9843, 7
  %t9845 = icmp eq i64 %t9844, 0
  br i1 %t9845, label %fixfast2460, label %fixslow2461
fixfast2460:
  %t9846 = icmp eq i64 32768, %t9831
  %t9847 = select i1 %t9846, i64 257, i64 1
  br label %fixmerge2462
fixslow2461:
  %t9848 = call i64 @rt_num_eq(i64 32768, i64 %t9831)
  br label %fixmerge2462
fixmerge2462:
  %t9849 = phi i64 [ %t9847, %fixfast2460 ], [ %t9848, %fixslow2461 ]
  br label %merge2459
merge2459:
  %t9850 = phi i64 [ 257, %then2457 ], [ %t9849, %fixmerge2462 ]
  br label %merge2453
else2452:
  br label %merge2453
merge2453:
  %t9851 = phi i64 [ %t9850, %merge2459 ], [ 1, %else2452 ]
  %t9852 = icmp ne i64 %t9851, 1
  br i1 %t9852, label %then2463, label %else2464
then2463:
  %t9853 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t9854 = call i64 @rt_bytevector_length(i64 %t9853)
  %t9855 = or i64 %t9854, %t9831
  %t9856 = and i64 %t9855, 7
  %t9857 = icmp eq i64 %t9856, 0
  br i1 %t9857, label %fixfast2465, label %fixslow2466
fixfast2465:
  %t9858 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t9854, i64 %t9831)
  %t9859 = extractvalue {i64, i1} %t9858, 0
  %t9860 = extractvalue {i64, i1} %t9858, 1
  br i1 %t9860, label %fixslow2466, label %fixmerge2467
fixslow2466:
  %t9861 = call i64 @rt_sub(i64 %t9854, i64 %t9831)
  br label %fixmerge2467
fixmerge2467:
  %t9862 = phi i64 [ %t9859, %fixfast2465 ], [ %t9861, %fixslow2466 ]
  %t9863 = or i64 64, %t9862
  %t9864 = and i64 %t9863, 7
  %t9865 = icmp eq i64 %t9864, 0
  br i1 %t9865, label %fixfast2468, label %fixslow2469
fixfast2468:
  %t9866 = ashr i64 64, 3
  %t9867 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t9866, i64 %t9862)
  %t9868 = extractvalue {i64, i1} %t9867, 0
  %t9869 = extractvalue {i64, i1} %t9867, 1
  br i1 %t9869, label %fixslow2469, label %fixmerge2470
fixslow2469:
  %t9870 = call i64 @rt_mul(i64 64, i64 %t9862)
  br label %fixmerge2470
fixmerge2470:
  %t9871 = phi i64 [ %t9868, %fixfast2468 ], [ %t9870, %fixslow2469 ]
  %t9872 = or i64 %t9871, %t9854
  %t9873 = and i64 %t9872, 7
  %t9874 = icmp eq i64 %t9873, 0
  br i1 %t9874, label %fixfast2471, label %fixslow2472
fixfast2471:
  %t9875 = icmp slt i64 %t9871, %t9854
  %t9876 = select i1 %t9875, i64 257, i64 1
  br label %fixmerge2473
fixslow2472:
  %t9877 = call i64 @rt_lt(i64 %t9871, i64 %t9854)
  br label %fixmerge2473
fixmerge2473:
  %t9878 = phi i64 [ %t9876, %fixfast2471 ], [ %t9877, %fixslow2472 ]
  %t9879 = icmp ne i64 %t9878, 1
  br i1 %t9879, label %then2474, label %else2475
then2474:
  br label %merge2476
else2475:
  %t9880 = or i64 %t9871, %t9854
  %t9881 = and i64 %t9880, 7
  %t9882 = icmp eq i64 %t9881, 0
  br i1 %t9882, label %fixfast2477, label %fixslow2478
fixfast2477:
  %t9883 = icmp eq i64 %t9871, %t9854
  %t9884 = select i1 %t9883, i64 257, i64 1
  br label %fixmerge2479
fixslow2478:
  %t9885 = call i64 @rt_num_eq(i64 %t9871, i64 %t9854)
  br label %fixmerge2479
fixmerge2479:
  %t9886 = phi i64 [ %t9884, %fixfast2477 ], [ %t9885, %fixslow2478 ]
  br label %merge2476
merge2476:
  %t9887 = phi i64 [ 257, %then2474 ], [ %t9886, %fixmerge2479 ]
  %t9888 = icmp ne i64 %t9887, 1
  br i1 %t9888, label %then2480, label %else2481
then2480:
  %t9889 = call i64 @rt_cdr(i64 %t9832)
  %t9890 = call i64 @rt_input_drop(i64 %t9889, i64 %t9831)
  %t9891 = call i64 @rt_record_set(i64 %a0, i64 16, i64 %t9890)
  %t9892 = call i64 @rt_record_set(i64 %a0, i64 24, i64 0)
  ret i64 %t9892
else2481:
  ret i64 17
else2464:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:%byte-has?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9896 = icmp eq i64 %argc, 2
  br i1 %t9896, label %argok2483, label %arityerr2482
arityerr2482:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.673)
  unreachable
argok2483:
  %t9897 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t9898 = call i64 @rt_bytevector_length(i64 %t9897)
  %t9899 = or i64 %a1, %t9898
  %t9900 = and i64 %t9899, 7
  %t9901 = icmp eq i64 %t9900, 0
  br i1 %t9901, label %fixfast2484, label %fixslow2485
fixfast2484:
  %t9902 = icmp slt i64 %a1, %t9898
  %t9903 = select i1 %t9902, i64 257, i64 1
  br label %fixmerge2486
fixslow2485:
  %t9904 = call i64 @rt_lt(i64 %a1, i64 %t9898)
  br label %fixmerge2486
fixmerge2486:
  %t9905 = phi i64 [ %t9903, %fixfast2484 ], [ %t9904, %fixslow2485 ]
  %t9906 = icmp ne i64 %t9905, 1
  br i1 %t9906, label %then2487, label %else2488
then2487:
  ret i64 %t9905
else2488:
  %t9907 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t9908 = call i64 @rt_pair_p(i64 %t9907)
  %t9909 = icmp ne i64 %t9908, 1
  br i1 %t9909, label %then2489, label %else2490
then2489:
  %t9910 = call i64 @rt_car(i64 %t9907)
  call void @rt_check_callable(i64 %t9910)
  %t9911 = and i64 %t9910, -8
  %t9912 = inttoptr i64 %t9911 to ptr
  %t9913 = load i64, ptr %t9912
  %t9914 = inttoptr i64 %t9913 to ptr
  %t9915 = call fastcc i64%t9914(i64 %t9910, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9916 = icmp ne i64 %t9915, 1
  br i1 %t9916, label %then2491, label %else2492
then2491:
  ret i64 257
else2492:
  ret i64 1
else2490:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:%byte-at-eof?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9920 = icmp eq i64 %argc, 1
  br i1 %t9920, label %argok2494, label %arityerr2493
arityerr2493:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.675)
  unreachable
argok2494:
  %t9921 = load i64, ptr @"scheme.base:%byte-compact!"
  call void @rt_check_callable(i64 %t9921)
  %t9922 = and i64 %t9921, -8
  %t9923 = inttoptr i64 %t9922 to ptr
  %t9924 = load i64, ptr %t9923
  %t9925 = inttoptr i64 %t9924 to ptr
  %t9926 = call fastcc i64%t9925(i64 %t9921, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9927 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t9928 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t9929 = call i64 @rt_bytevector_length(i64 %t9928)
  %t9930 = or i64 %t9927, %t9929
  %t9931 = and i64 %t9930, 7
  %t9932 = icmp eq i64 %t9931, 0
  br i1 %t9932, label %fixfast2495, label %fixslow2496
fixfast2495:
  %t9933 = icmp slt i64 %t9927, %t9929
  %t9934 = select i1 %t9933, i64 257, i64 1
  br label %fixmerge2497
fixslow2496:
  %t9935 = call i64 @rt_lt(i64 %t9927, i64 %t9929)
  br label %fixmerge2497
fixmerge2497:
  %t9936 = phi i64 [ %t9934, %fixfast2495 ], [ %t9935, %fixslow2496 ]
  %t9937 = icmp ne i64 %t9936, 1
  br i1 %t9937, label %then2498, label %else2499
then2498:
  ret i64 1
else2499:
  %t9938 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t9939 = load i64, ptr @"scheme.base:%byte-has?"
  call void @rt_check_callable(i64 %t9939)
  %t9940 = and i64 %t9939, -8
  %t9941 = inttoptr i64 %t9940 to ptr
  %t9942 = load i64, ptr %t9941
  %t9943 = inttoptr i64 %t9942 to ptr
  %t9944 = call fastcc i64%t9943(i64 %t9939, i64 2, i64 %a0, i64 %t9938, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9945 = call i64 @rt_not(i64 %t9944)
  ret i64 %t9945
}

define fastcc i64 @"scheme.base:code:read-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9949 = icmp sge i64 %argc, 0
  br i1 %t9949, label %argok2501, label %arityerr2500
arityerr2500:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.677)
  unreachable
argok2501:
  %t9950 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9950
  %t9951 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9951
  %t9952 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9952
  %t9953 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9953
  %t9954 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9954
  %t9955 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9955
  %t9956 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9956
  %t9957 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9957
  %t9958 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t9959 = load i64, ptr @.sym.slot.679
  %t9960 = icmp eq i64 %t9959, 0
  br i1 %t9960, label %intern2502, label %interned2503
intern2502:
  %t9961 = call i64 @rt_intern(ptr @.str.sym.678)
  store i64 %t9961, ptr @.sym.slot.679
  br label %interned2503
interned2503:
  %t9962 = phi i64 [ %t9959, %argok2501 ], [ %t9961, %intern2502 ]
  %t9963 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t9963)
  %t9964 = and i64 %t9963, -8
  %t9965 = inttoptr i64 %t9964 to ptr
  %t9966 = load i64, ptr %t9965
  %t9967 = inttoptr i64 %t9966 to ptr
  %t9968 = call fastcc i64%t9967(i64 %t9963, i64 2, i64 %t9958, i64 %t9962, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9969 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t9969)
  %t9970 = and i64 %t9969, -8
  %t9971 = inttoptr i64 %t9970 to ptr
  %t9972 = load i64, ptr %t9971
  %t9973 = inttoptr i64 %t9972 to ptr
  %t9974 = call fastcc i64%t9973(i64 %t9969, i64 1, i64 %t9968, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9975 = icmp ne i64 %t9974, 1
  br i1 %t9975, label %then2504, label %else2505
then2504:
  %t9976 = call i64 @rt_eof_object()
  ret i64 %t9976
else2505:
  %t9977 = call i64 @rt_record_ref(i64 %t9968, i64 24)
  %t9978 = or i64 %t9977, 8
  %t9979 = and i64 %t9978, 7
  %t9980 = icmp eq i64 %t9979, 0
  br i1 %t9980, label %fixfast2506, label %fixslow2507
fixfast2506:
  %t9981 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9977, i64 8)
  %t9982 = extractvalue {i64, i1} %t9981, 0
  %t9983 = extractvalue {i64, i1} %t9981, 1
  br i1 %t9983, label %fixslow2507, label %fixmerge2508
fixslow2507:
  %t9984 = call i64 @rt_add(i64 %t9977, i64 8)
  br label %fixmerge2508
fixmerge2508:
  %t9985 = phi i64 [ %t9982, %fixfast2506 ], [ %t9984, %fixslow2507 ]
  %t9986 = call i64 @rt_record_set(i64 %t9968, i64 24, i64 %t9985)
  %t9987 = call i64 @rt_record_ref(i64 %t9968, i64 16)
  %t9988 = call i64 @rt_bytevector_u8_ref(i64 %t9987, i64 %t9977)
  ret i64 %t9988
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9989 = load i64, ptr @.sym.slot.679
  %t9990 = icmp eq i64 %t9989, 0
  br i1 %t9990, label %intern2509, label %interned2510
intern2509:
  %t9991 = call i64 @rt_intern(ptr @.str.sym.678)
  store i64 %t9991, ptr @.sym.slot.679
  br label %interned2510
interned2510:
  %t9992 = phi i64 [ %t9989, %entry ], [ %t9991, %intern2509 ]
  %t9993 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t9993)
  %t9994 = and i64 %t9993, -8
  %t9995 = inttoptr i64 %t9994 to ptr
  %t9996 = load i64, ptr %t9995
  %t9997 = inttoptr i64 %t9996 to ptr
  %t9998 = call fastcc i64%t9997(i64 %t9993, i64 2, i64 2, i64 %t9992, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9999 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t9999)
  %t10000 = and i64 %t9999, -8
  %t10001 = inttoptr i64 %t10000 to ptr
  %t10002 = load i64, ptr %t10001
  %t10003 = inttoptr i64 %t10002 to ptr
  %t10004 = call fastcc i64%t10003(i64 %t9999, i64 1, i64 %t9998, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10005 = icmp ne i64 %t10004, 1
  br i1 %t10005, label %then2511, label %else2512
then2511:
  %t10006 = call i64 @rt_eof_object()
  ret i64 %t10006
else2512:
  %t10007 = call i64 @rt_record_ref(i64 %t9998, i64 24)
  %t10008 = or i64 %t10007, 8
  %t10009 = and i64 %t10008, 7
  %t10010 = icmp eq i64 %t10009, 0
  br i1 %t10010, label %fixfast2513, label %fixslow2514
fixfast2513:
  %t10011 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t10007, i64 8)
  %t10012 = extractvalue {i64, i1} %t10011, 0
  %t10013 = extractvalue {i64, i1} %t10011, 1
  br i1 %t10013, label %fixslow2514, label %fixmerge2515
fixslow2514:
  %t10014 = call i64 @rt_add(i64 %t10007, i64 8)
  br label %fixmerge2515
fixmerge2515:
  %t10015 = phi i64 [ %t10012, %fixfast2513 ], [ %t10014, %fixslow2514 ]
  %t10016 = call i64 @rt_record_set(i64 %t9998, i64 24, i64 %t10015)
  %t10017 = call i64 @rt_record_ref(i64 %t9998, i64 16)
  %t10018 = call i64 @rt_bytevector_u8_ref(i64 %t10017, i64 %t10007)
  ret i64 %t10018
}

define fastcc i64 @"scheme.base:code:peek-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t10022 = icmp sge i64 %argc, 0
  br i1 %t10022, label %argok2517, label %arityerr2516
arityerr2516:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.681)
  unreachable
argok2517:
  %t10023 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t10023
  %t10024 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t10024
  %t10025 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t10025
  %t10026 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t10026
  %t10027 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t10027
  %t10028 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t10028
  %t10029 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t10029
  %t10030 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t10030
  %t10031 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t10032 = load i64, ptr @.sym.slot.683
  %t10033 = icmp eq i64 %t10032, 0
  br i1 %t10033, label %intern2518, label %interned2519
intern2518:
  %t10034 = call i64 @rt_intern(ptr @.str.sym.682)
  store i64 %t10034, ptr @.sym.slot.683
  br label %interned2519
interned2519:
  %t10035 = phi i64 [ %t10032, %argok2517 ], [ %t10034, %intern2518 ]
  %t10036 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t10036)
  %t10037 = and i64 %t10036, -8
  %t10038 = inttoptr i64 %t10037 to ptr
  %t10039 = load i64, ptr %t10038
  %t10040 = inttoptr i64 %t10039 to ptr
  %t10041 = call fastcc i64%t10040(i64 %t10036, i64 2, i64 %t10031, i64 %t10035, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10042 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t10042)
  %t10043 = and i64 %t10042, -8
  %t10044 = inttoptr i64 %t10043 to ptr
  %t10045 = load i64, ptr %t10044
  %t10046 = inttoptr i64 %t10045 to ptr
  %t10047 = call fastcc i64%t10046(i64 %t10042, i64 1, i64 %t10041, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10048 = icmp ne i64 %t10047, 1
  br i1 %t10048, label %then2520, label %else2521
then2520:
  %t10049 = call i64 @rt_eof_object()
  ret i64 %t10049
else2521:
  %t10050 = call i64 @rt_record_ref(i64 %t10041, i64 16)
  %t10051 = call i64 @rt_record_ref(i64 %t10041, i64 24)
  %t10052 = call i64 @rt_bytevector_u8_ref(i64 %t10050, i64 %t10051)
  ret i64 %t10052
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cpeek-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10053 = load i64, ptr @.sym.slot.683
  %t10054 = icmp eq i64 %t10053, 0
  br i1 %t10054, label %intern2522, label %interned2523
intern2522:
  %t10055 = call i64 @rt_intern(ptr @.str.sym.682)
  store i64 %t10055, ptr @.sym.slot.683
  br label %interned2523
interned2523:
  %t10056 = phi i64 [ %t10053, %entry ], [ %t10055, %intern2522 ]
  %t10057 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t10057)
  %t10058 = and i64 %t10057, -8
  %t10059 = inttoptr i64 %t10058 to ptr
  %t10060 = load i64, ptr %t10059
  %t10061 = inttoptr i64 %t10060 to ptr
  %t10062 = call fastcc i64%t10061(i64 %t10057, i64 2, i64 2, i64 %t10056, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10063 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t10063)
  %t10064 = and i64 %t10063, -8
  %t10065 = inttoptr i64 %t10064 to ptr
  %t10066 = load i64, ptr %t10065
  %t10067 = inttoptr i64 %t10066 to ptr
  %t10068 = call fastcc i64%t10067(i64 %t10063, i64 1, i64 %t10062, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10069 = icmp ne i64 %t10068, 1
  br i1 %t10069, label %then2524, label %else2525
then2524:
  %t10070 = call i64 @rt_eof_object()
  ret i64 %t10070
else2525:
  %t10071 = call i64 @rt_record_ref(i64 %t10062, i64 16)
  %t10072 = call i64 @rt_record_ref(i64 %t10062, i64 24)
  %t10073 = call i64 @rt_bytevector_u8_ref(i64 %t10071, i64 %t10072)
  ret i64 %t10073
}

define fastcc i64 @"scheme.base:code:read-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t10077 = icmp sge i64 %argc, 1
  br i1 %t10077, label %argok2527, label %arityerr2526
arityerr2526:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.685)
  unreachable
argok2527:
  %t10078 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t10078
  %t10079 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t10079
  %t10080 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t10080
  %t10081 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t10081
  %t10082 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t10082
  %t10083 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t10083
  %t10084 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t10084
  %t10085 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t10085
  %t10086 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t10087 = load i64, ptr @.sym.slot.687
  %t10088 = icmp eq i64 %t10087, 0
  br i1 %t10088, label %intern2528, label %interned2529
intern2528:
  %t10089 = call i64 @rt_intern(ptr @.str.sym.686)
  store i64 %t10089, ptr @.sym.slot.687
  br label %interned2529
interned2529:
  %t10090 = phi i64 [ %t10087, %argok2527 ], [ %t10089, %intern2528 ]
  %t10091 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t10091)
  %t10092 = and i64 %t10091, -8
  %t10093 = inttoptr i64 %t10092 to ptr
  %t10094 = load i64, ptr %t10093
  %t10095 = inttoptr i64 %t10094 to ptr
  %t10096 = call fastcc i64%t10095(i64 %t10091, i64 2, i64 %t10086, i64 %t10090, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10097 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t10097)
  %t10098 = and i64 %t10097, -8
  %t10099 = inttoptr i64 %t10098 to ptr
  %t10100 = load i64, ptr %t10099
  %t10101 = inttoptr i64 %t10100 to ptr
  %t10102 = call fastcc i64%t10101(i64 %t10097, i64 1, i64 %t10096, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10103 = icmp ne i64 %t10102, 1
  br i1 %t10103, label %then2530, label %else2531
then2530:
  %t10104 = call i64 @rt_eof_object()
  ret i64 %t10104
else2531:
  %t10105 = call i64 @rt_record_ref(i64 %t10096, i64 24)
  %t10106 = or i64 %t10105, %a0
  %t10107 = and i64 %t10106, 7
  %t10108 = icmp eq i64 %t10107, 0
  br i1 %t10108, label %fixfast2532, label %fixslow2533
fixfast2532:
  %t10109 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t10105, i64 %a0)
  %t10110 = extractvalue {i64, i1} %t10109, 0
  %t10111 = extractvalue {i64, i1} %t10109, 1
  br i1 %t10111, label %fixslow2533, label %fixmerge2534
fixslow2533:
  %t10112 = call i64 @rt_add(i64 %t10105, i64 %a0)
  br label %fixmerge2534
fixmerge2534:
  %t10113 = phi i64 [ %t10110, %fixfast2532 ], [ %t10112, %fixslow2533 ]
  %t10114 = or i64 %t10113, 8
  %t10115 = and i64 %t10114, 7
  %t10116 = icmp eq i64 %t10115, 0
  br i1 %t10116, label %fixfast2535, label %fixslow2536
fixfast2535:
  %t10117 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t10113, i64 8)
  %t10118 = extractvalue {i64, i1} %t10117, 0
  %t10119 = extractvalue {i64, i1} %t10117, 1
  br i1 %t10119, label %fixslow2536, label %fixmerge2537
fixslow2536:
  %t10120 = call i64 @rt_sub(i64 %t10113, i64 8)
  br label %fixmerge2537
fixmerge2537:
  %t10121 = phi i64 [ %t10118, %fixfast2535 ], [ %t10120, %fixslow2536 ]
  %t10122 = load i64, ptr @"scheme.base:%byte-has?"
  call void @rt_check_callable(i64 %t10122)
  %t10123 = and i64 %t10122, -8
  %t10124 = inttoptr i64 %t10123 to ptr
  %t10125 = load i64, ptr %t10124
  %t10126 = inttoptr i64 %t10125 to ptr
  %t10127 = call fastcc i64%t10126(i64 %t10122, i64 2, i64 %t10096, i64 %t10121, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10128 = call i64 @rt_record_ref(i64 %t10096, i64 16)
  %t10129 = or i64 %t10105, %a0
  %t10130 = and i64 %t10129, 7
  %t10131 = icmp eq i64 %t10130, 0
  br i1 %t10131, label %fixfast2538, label %fixslow2539
fixfast2538:
  %t10132 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t10105, i64 %a0)
  %t10133 = extractvalue {i64, i1} %t10132, 0
  %t10134 = extractvalue {i64, i1} %t10132, 1
  br i1 %t10134, label %fixslow2539, label %fixmerge2540
fixslow2539:
  %t10135 = call i64 @rt_add(i64 %t10105, i64 %a0)
  br label %fixmerge2540
fixmerge2540:
  %t10136 = phi i64 [ %t10133, %fixfast2538 ], [ %t10135, %fixslow2539 ]
  %t10137 = call i64 @rt_bytevector_length(i64 %t10128)
  %t10138 = load i64, ptr @"scheme.base:min"
  call void @rt_check_callable(i64 %t10138)
  %t10139 = and i64 %t10138, -8
  %t10140 = inttoptr i64 %t10139 to ptr
  %t10141 = load i64, ptr %t10140
  %t10142 = inttoptr i64 %t10141 to ptr
  %t10143 = call fastcc i64%t10142(i64 %t10138, i64 2, i64 %t10136, i64 %t10137, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10144 = call i64 @rt_record_set(i64 %t10096, i64 24, i64 %t10143)
  %t10145 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t10145)
  %t10146 = and i64 %t10145, -8
  %t10147 = inttoptr i64 %t10146 to ptr
  %t10148 = load i64, ptr %t10147
  %t10149 = inttoptr i64 %t10148 to ptr
  %t10150 = musttail call fastcc i64 %t10149(i64 %t10145, i64 3, i64 %t10128, i64 %t10105, i64 %t10143, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t10150
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10151 = load i64, ptr @.sym.slot.687
  %t10152 = icmp eq i64 %t10151, 0
  br i1 %t10152, label %intern2541, label %interned2542
intern2541:
  %t10153 = call i64 @rt_intern(ptr @.str.sym.686)
  store i64 %t10153, ptr @.sym.slot.687
  br label %interned2542
interned2542:
  %t10154 = phi i64 [ %t10151, %entry ], [ %t10153, %intern2541 ]
  %t10155 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t10155)
  %t10156 = and i64 %t10155, -8
  %t10157 = inttoptr i64 %t10156 to ptr
  %t10158 = load i64, ptr %t10157
  %t10159 = inttoptr i64 %t10158 to ptr
  %t10160 = call fastcc i64%t10159(i64 %t10155, i64 2, i64 2, i64 %t10154, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10161 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t10161)
  %t10162 = and i64 %t10161, -8
  %t10163 = inttoptr i64 %t10162 to ptr
  %t10164 = load i64, ptr %t10163
  %t10165 = inttoptr i64 %t10164 to ptr
  %t10166 = call fastcc i64%t10165(i64 %t10161, i64 1, i64 %t10160, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10167 = icmp ne i64 %t10166, 1
  br i1 %t10167, label %then2543, label %else2544
then2543:
  %t10168 = call i64 @rt_eof_object()
  ret i64 %t10168
else2544:
  %t10169 = call i64 @rt_record_ref(i64 %t10160, i64 24)
  %t10170 = or i64 %t10169, %a0
  %t10171 = and i64 %t10170, 7
  %t10172 = icmp eq i64 %t10171, 0
  br i1 %t10172, label %fixfast2545, label %fixslow2546
fixfast2545:
  %t10173 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t10169, i64 %a0)
  %t10174 = extractvalue {i64, i1} %t10173, 0
  %t10175 = extractvalue {i64, i1} %t10173, 1
  br i1 %t10175, label %fixslow2546, label %fixmerge2547
fixslow2546:
  %t10176 = call i64 @rt_add(i64 %t10169, i64 %a0)
  br label %fixmerge2547
fixmerge2547:
  %t10177 = phi i64 [ %t10174, %fixfast2545 ], [ %t10176, %fixslow2546 ]
  %t10178 = or i64 %t10177, 8
  %t10179 = and i64 %t10178, 7
  %t10180 = icmp eq i64 %t10179, 0
  br i1 %t10180, label %fixfast2548, label %fixslow2549
fixfast2548:
  %t10181 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t10177, i64 8)
  %t10182 = extractvalue {i64, i1} %t10181, 0
  %t10183 = extractvalue {i64, i1} %t10181, 1
  br i1 %t10183, label %fixslow2549, label %fixmerge2550
fixslow2549:
  %t10184 = call i64 @rt_sub(i64 %t10177, i64 8)
  br label %fixmerge2550
fixmerge2550:
  %t10185 = phi i64 [ %t10182, %fixfast2548 ], [ %t10184, %fixslow2549 ]
  %t10186 = load i64, ptr @"scheme.base:%byte-has?"
  call void @rt_check_callable(i64 %t10186)
  %t10187 = and i64 %t10186, -8
  %t10188 = inttoptr i64 %t10187 to ptr
  %t10189 = load i64, ptr %t10188
  %t10190 = inttoptr i64 %t10189 to ptr
  %t10191 = call fastcc i64%t10190(i64 %t10186, i64 2, i64 %t10160, i64 %t10185, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10192 = call i64 @rt_record_ref(i64 %t10160, i64 16)
  %t10193 = or i64 %t10169, %a0
  %t10194 = and i64 %t10193, 7
  %t10195 = icmp eq i64 %t10194, 0
  br i1 %t10195, label %fixfast2551, label %fixslow2552
fixfast2551:
  %t10196 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t10169, i64 %a0)
  %t10197 = extractvalue {i64, i1} %t10196, 0
  %t10198 = extractvalue {i64, i1} %t10196, 1
  br i1 %t10198, label %fixslow2552, label %fixmerge2553
fixslow2552:
  %t10199 = call i64 @rt_add(i64 %t10169, i64 %a0)
  br label %fixmerge2553
fixmerge2553:
  %t10200 = phi i64 [ %t10197, %fixfast2551 ], [ %t10199, %fixslow2552 ]
  %t10201 = call i64 @rt_bytevector_length(i64 %t10192)
  %t10202 = load i64, ptr @"scheme.base:min"
  call void @rt_check_callable(i64 %t10202)
  %t10203 = and i64 %t10202, -8
  %t10204 = inttoptr i64 %t10203 to ptr
  %t10205 = load i64, ptr %t10204
  %t10206 = inttoptr i64 %t10205 to ptr
  %t10207 = call fastcc i64%t10206(i64 %t10202, i64 2, i64 %t10200, i64 %t10201, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10208 = call i64 @rt_record_set(i64 %t10160, i64 24, i64 %t10207)
  %t10209 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t10209)
  %t10210 = and i64 %t10209, -8
  %t10211 = inttoptr i64 %t10210 to ptr
  %t10212 = load i64, ptr %t10211
  %t10213 = inttoptr i64 %t10212 to ptr
  %t10214 = musttail call fastcc i64 %t10213(i64 %t10209, i64 3, i64 %t10192, i64 %t10169, i64 %t10207, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t10214
}

define fastcc i64 @"scheme.base:code:read-bytevector!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t10218 = icmp sge i64 %argc, 1
  br i1 %t10218, label %argok2555, label %arityerr2554
arityerr2554:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.689)
  unreachable
argok2555:
  %t10219 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t10219
  %t10220 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t10220
  %t10221 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t10221
  %t10222 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t10222
  %t10223 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t10223
  %t10224 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t10224
  %t10225 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t10225
  %t10226 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t10226
  %t10227 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t10228 = call i64 @rt_pair_p(i64 %t10227)
  %t10229 = icmp ne i64 %t10228, 1
  br i1 %t10229, label %then2556, label %else2557
then2556:
  %t10230 = call i64 @rt_car(i64 %t10227)
  %t10231 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t10231)
  %t10232 = and i64 %t10231, -8
  %t10233 = inttoptr i64 %t10232 to ptr
  %t10234 = load i64, ptr %t10233
  %t10235 = inttoptr i64 %t10234 to ptr
  %t10236 = call fastcc i64%t10235(i64 %t10231, i64 1, i64 %t10230, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2558
else2557:
  br label %merge2558
merge2558:
  %t10237 = phi i64 [ %t10236, %then2556 ], [ 2, %else2557 ]
  %t10238 = load i64, ptr @.sym.slot.691
  %t10239 = icmp eq i64 %t10238, 0
  br i1 %t10239, label %intern2559, label %interned2560
intern2559:
  %t10240 = call i64 @rt_intern(ptr @.str.sym.690)
  store i64 %t10240, ptr @.sym.slot.691
  br label %interned2560
interned2560:
  %t10241 = phi i64 [ %t10238, %merge2558 ], [ %t10240, %intern2559 ]
  %t10242 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t10242)
  %t10243 = and i64 %t10242, -8
  %t10244 = inttoptr i64 %t10243 to ptr
  %t10245 = load i64, ptr %t10244
  %t10246 = inttoptr i64 %t10245 to ptr
  %t10247 = call fastcc i64%t10246(i64 %t10242, i64 2, i64 %t10237, i64 %t10241, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10248 = load i64, ptr @.sym.slot.691
  %t10249 = icmp eq i64 %t10248, 0
  br i1 %t10249, label %intern2561, label %interned2562
intern2561:
  %t10250 = call i64 @rt_intern(ptr @.str.sym.690)
  store i64 %t10250, ptr @.sym.slot.691
  br label %interned2562
interned2562:
  %t10251 = phi i64 [ %t10248, %interned2560 ], [ %t10250, %intern2561 ]
  %t10252 = load i64, ptr @"scheme.base:%byte-range"
  call void @rt_check_callable(i64 %t10252)
  %t10253 = and i64 %t10252, -8
  %t10254 = inttoptr i64 %t10253 to ptr
  %t10255 = load i64, ptr %t10254
  %t10256 = inttoptr i64 %t10255 to ptr
  %t10257 = call fastcc i64%t10256(i64 %t10252, i64 3, i64 %t10251, i64 %a0, i64 %t10227, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10258 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t10258)
  %t10259 = and i64 %t10258, -8
  %t10260 = inttoptr i64 %t10259 to ptr
  %t10261 = load i64, ptr %t10260
  %t10262 = inttoptr i64 %t10261 to ptr
  %t10263 = call fastcc i64%t10262(i64 %t10258, i64 1, i64 %t10247, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10264 = icmp ne i64 %t10263, 1
  br i1 %t10264, label %then2563, label %else2564
then2563:
  %t10265 = call i64 @rt_car(i64 %t10257)
  %t10266 = call i64 @rt_cdr(i64 %t10257)
  %t10267 = or i64 %t10265, %t10266
  %t10268 = and i64 %t10267, 7
  %t10269 = icmp eq i64 %t10268, 0
  br i1 %t10269, label %fixfast2566, label %fixslow2567
fixfast2566:
  %t10270 = icmp slt i64 %t10265, %t10266
  %t10271 = select i1 %t10270, i64 257, i64 1
  br label %fixmerge2568
fixslow2567:
  %t10272 = call i64 @rt_lt(i64 %t10265, i64 %t10266)
  br label %fixmerge2568
fixmerge2568:
  %t10273 = phi i64 [ %t10271, %fixfast2566 ], [ %t10272, %fixslow2567 ]
  br label %merge2565
else2564:
  br label %merge2565
merge2565:
  %t10274 = phi i64 [ %t10273, %fixmerge2568 ], [ 1, %else2564 ]
  %t10275 = icmp ne i64 %t10274, 1
  br i1 %t10275, label %then2569, label %else2570
then2569:
  %t10276 = call i64 @rt_eof_object()
  ret i64 %t10276
else2570:
  %t10277 = call i64 @rt_record_ref(i64 %t10247, i64 24)
  %t10278 = call i64 @rt_cdr(i64 %t10257)
  %t10279 = call i64 @rt_car(i64 %t10257)
  %t10280 = or i64 %t10278, %t10279
  %t10281 = and i64 %t10280, 7
  %t10282 = icmp eq i64 %t10281, 0
  br i1 %t10282, label %fixfast2571, label %fixslow2572
fixfast2571:
  %t10283 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t10278, i64 %t10279)
  %t10284 = extractvalue {i64, i1} %t10283, 0
  %t10285 = extractvalue {i64, i1} %t10283, 1
  br i1 %t10285, label %fixslow2572, label %fixmerge2573
fixslow2572:
  %t10286 = call i64 @rt_sub(i64 %t10278, i64 %t10279)
  br label %fixmerge2573
fixmerge2573:
  %t10287 = phi i64 [ %t10284, %fixfast2571 ], [ %t10286, %fixslow2572 ]
  %t10288 = or i64 %t10277, %t10287
  %t10289 = and i64 %t10288, 7
  %t10290 = icmp eq i64 %t10289, 0
  br i1 %t10290, label %fixfast2574, label %fixslow2575
fixfast2574:
  %t10291 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t10277, i64 %t10287)
  %t10292 = extractvalue {i64, i1} %t10291, 0
  %t10293 = extractvalue {i64, i1} %t10291, 1
  br i1 %t10293, label %fixslow2575, label %fixmerge2576
fixslow2575:
  %t10294 = call i64 @rt_add(i64 %t10277, i64 %t10287)
  br label %fixmerge2576
fixmerge2576:
  %t10295 = phi i64 [ %t10292, %fixfast2574 ], [ %t10294, %fixslow2575 ]
  %t10296 = or i64 %t10295, 8
  %t10297 = and i64 %t10296, 7
  %t10298 = icmp eq i64 %t10297, 0
  br i1 %t10298, label %fixfast2577, label %fixslow2578
fixfast2577:
  %t10299 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t10295, i64 8)
  %t10300 = extractvalue {i64, i1} %t10299, 0
  %t10301 = extractvalue {i64, i1} %t10299, 1
  br i1 %t10301, label %fixslow2578, label %fixmerge2579
fixslow2578:
  %t10302 = call i64 @rt_sub(i64 %t10295, i64 8)
  br label %fixmerge2579
fixmerge2579:
  %t10303 = phi i64 [ %t10300, %fixfast2577 ], [ %t10302, %fixslow2578 ]
  %t10304 = load i64, ptr @"scheme.base:%byte-has?"
  call void @rt_check_callable(i64 %t10304)
  %t10305 = and i64 %t10304, -8
  %t10306 = inttoptr i64 %t10305 to ptr
  %t10307 = load i64, ptr %t10306
  %t10308 = inttoptr i64 %t10307 to ptr
  %t10309 = call fastcc i64%t10308(i64 %t10304, i64 2, i64 %t10247, i64 %t10303, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10310 = call i64 @rt_record_ref(i64 %t10247, i64 16)
  %t10311 = call i64 @rt_bytevector_length(i64 %t10310)
  %t10312 = or i64 %t10311, %t10277
  %t10313 = and i64 %t10312, 7
  %t10314 = icmp eq i64 %t10313, 0
  br i1 %t10314, label %fixfast2580, label %fixslow2581
fixfast2580:
  %t10315 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t10311, i64 %t10277)
  %t10316 = extractvalue {i64, i1} %t10315, 0
  %t10317 = extractvalue {i64, i1} %t10315, 1
  br i1 %t10317, label %fixslow2581, label %fixmerge2582
fixslow2581:
  %t10318 = call i64 @rt_sub(i64 %t10311, i64 %t10277)
  br label %fixmerge2582
fixmerge2582:
  %t10319 = phi i64 [ %t10316, %fixfast2580 ], [ %t10318, %fixslow2581 ]
  %t10320 = load i64, ptr @"scheme.base:min"
  call void @rt_check_callable(i64 %t10320)
  %t10321 = and i64 %t10320, -8
  %t10322 = inttoptr i64 %t10321 to ptr
  %t10323 = load i64, ptr %t10322
  %t10324 = inttoptr i64 %t10323 to ptr
  %t10325 = call fastcc i64%t10324(i64 %t10320, i64 2, i64 %t10287, i64 %t10319, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10326 = call i64 @rt_car(i64 %t10257)
  %t10327 = or i64 %t10277, %t10325
  %t10328 = and i64 %t10327, 7
  %t10329 = icmp eq i64 %t10328, 0
  br i1 %t10329, label %fixfast2583, label %fixslow2584
fixfast2583:
  %t10330 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t10277, i64 %t10325)
  %t10331 = extractvalue {i64, i1} %t10330, 0
  %t10332 = extractvalue {i64, i1} %t10330, 1
  br i1 %t10332, label %fixslow2584, label %fixmerge2585
fixslow2584:
  %t10333 = call i64 @rt_add(i64 %t10277, i64 %t10325)
  br label %fixmerge2585
fixmerge2585:
  %t10334 = phi i64 [ %t10331, %fixfast2583 ], [ %t10333, %fixslow2584 ]
  %t10335 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t10335)
  %t10336 = and i64 %t10335, -8
  %t10337 = inttoptr i64 %t10336 to ptr
  %t10338 = load i64, ptr %t10337
  %t10339 = inttoptr i64 %t10338 to ptr
  %t10340 = call fastcc i64%t10339(i64 %t10335, i64 5, i64 %a0, i64 %t10326, i64 %t10310, i64 %t10277, i64 %t10334, i64 0, i64 0, i64 0, ptr null)
  %t10341 = or i64 %t10277, %t10325
  %t10342 = and i64 %t10341, 7
  %t10343 = icmp eq i64 %t10342, 0
  br i1 %t10343, label %fixfast2586, label %fixslow2587
fixfast2586:
  %t10344 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t10277, i64 %t10325)
  %t10345 = extractvalue {i64, i1} %t10344, 0
  %t10346 = extractvalue {i64, i1} %t10344, 1
  br i1 %t10346, label %fixslow2587, label %fixmerge2588
fixslow2587:
  %t10347 = call i64 @rt_add(i64 %t10277, i64 %t10325)
  br label %fixmerge2588
fixmerge2588:
  %t10348 = phi i64 [ %t10345, %fixfast2586 ], [ %t10347, %fixslow2587 ]
  %t10349 = call i64 @rt_record_set(i64 %t10247, i64 24, i64 %t10348)
  ret i64 %t10325
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-bytevector!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10350 = call i64 @rt_pair_p(i64 2)
  %t10351 = icmp ne i64 %t10350, 1
  br i1 %t10351, label %then2589, label %else2590
then2589:
  %t10352 = call i64 @rt_car(i64 2)
  %t10353 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t10353)
  %t10354 = and i64 %t10353, -8
  %t10355 = inttoptr i64 %t10354 to ptr
  %t10356 = load i64, ptr %t10355
  %t10357 = inttoptr i64 %t10356 to ptr
  %t10358 = call fastcc i64%t10357(i64 %t10353, i64 1, i64 %t10352, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2591
else2590:
  br label %merge2591
merge2591:
  %t10359 = phi i64 [ %t10358, %then2589 ], [ 2, %else2590 ]
  %t10360 = load i64, ptr @.sym.slot.691
  %t10361 = icmp eq i64 %t10360, 0
  br i1 %t10361, label %intern2592, label %interned2593
intern2592:
  %t10362 = call i64 @rt_intern(ptr @.str.sym.690)
  store i64 %t10362, ptr @.sym.slot.691
  br label %interned2593
interned2593:
  %t10363 = phi i64 [ %t10360, %merge2591 ], [ %t10362, %intern2592 ]
  %t10364 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t10364)
  %t10365 = and i64 %t10364, -8
  %t10366 = inttoptr i64 %t10365 to ptr
  %t10367 = load i64, ptr %t10366
  %t10368 = inttoptr i64 %t10367 to ptr
  %t10369 = call fastcc i64%t10368(i64 %t10364, i64 2, i64 %t10359, i64 %t10363, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10370 = load i64, ptr @.sym.slot.691
  %t10371 = icmp eq i64 %t10370, 0
  br i1 %t10371, label %intern2594, label %interned2595
intern2594:
  %t10372 = call i64 @rt_intern(ptr @.str.sym.690)
  store i64 %t10372, ptr @.sym.slot.691
  br label %interned2595
interned2595:
  %t10373 = phi i64 [ %t10370, %interned2593 ], [ %t10372, %intern2594 ]
  %t10374 = load i64, ptr @"scheme.base:%byte-range"
  call void @rt_check_callable(i64 %t10374)
  %t10375 = and i64 %t10374, -8
  %t10376 = inttoptr i64 %t10375 to ptr
  %t10377 = load i64, ptr %t10376
  %t10378 = inttoptr i64 %t10377 to ptr
  %t10379 = call fastcc i64%t10378(i64 %t10374, i64 3, i64 %t10373, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10380 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t10380)
  %t10381 = and i64 %t10380, -8
  %t10382 = inttoptr i64 %t10381 to ptr
  %t10383 = load i64, ptr %t10382
  %t10384 = inttoptr i64 %t10383 to ptr
  %t10385 = call fastcc i64%t10384(i64 %t10380, i64 1, i64 %t10369, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10386 = icmp ne i64 %t10385, 1
  br i1 %t10386, label %then2596, label %else2597
then2596:
  %t10387 = call i64 @rt_car(i64 %t10379)
  %t10388 = call i64 @rt_cdr(i64 %t10379)
  %t10389 = or i64 %t10387, %t10388
  %t10390 = and i64 %t10389, 7
  %t10391 = icmp eq i64 %t10390, 0
  br i1 %t10391, label %fixfast2599, label %fixslow2600
fixfast2599:
  %t10392 = icmp slt i64 %t10387, %t10388
  %t10393 = select i1 %t10392, i64 257, i64 1
  br label %fixmerge2601
fixslow2600:
  %t10394 = call i64 @rt_lt(i64 %t10387, i64 %t10388)
  br label %fixmerge2601
fixmerge2601:
  %t10395 = phi i64 [ %t10393, %fixfast2599 ], [ %t10394, %fixslow2600 ]
  br label %merge2598
else2597:
  br label %merge2598
merge2598:
  %t10396 = phi i64 [ %t10395, %fixmerge2601 ], [ 1, %else2597 ]
  %t10397 = icmp ne i64 %t10396, 1
  br i1 %t10397, label %then2602, label %else2603
then2602:
  %t10398 = call i64 @rt_eof_object()
  ret i64 %t10398
else2603:
  %t10399 = call i64 @rt_record_ref(i64 %t10369, i64 24)
  %t10400 = call i64 @rt_cdr(i64 %t10379)
  %t10401 = call i64 @rt_car(i64 %t10379)
  %t10402 = or i64 %t10400, %t10401
  %t10403 = and i64 %t10402, 7
  %t10404 = icmp eq i64 %t10403, 0
  br i1 %t10404, label %fixfast2604, label %fixslow2605
fixfast2604:
  %t10405 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t10400, i64 %t10401)
  %t10406 = extractvalue {i64, i1} %t10405, 0
  %t10407 = extractvalue {i64, i1} %t10405, 1
  br i1 %t10407, label %fixslow2605, label %fixmerge2606
fixslow2605:
  %t10408 = call i64 @rt_sub(i64 %t10400, i64 %t10401)
  br label %fixmerge2606
fixmerge2606:
  %t10409 = phi i64 [ %t10406, %fixfast2604 ], [ %t10408, %fixslow2605 ]
  %t10410 = or i64 %t10399, %t10409
  %t10411 = and i64 %t10410, 7
  %t10412 = icmp eq i64 %t10411, 0
  br i1 %t10412, label %fixfast2607, label %fixslow2608
fixfast2607:
  %t10413 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t10399, i64 %t10409)
  %t10414 = extractvalue {i64, i1} %t10413, 0
  %t10415 = extractvalue {i64, i1} %t10413, 1
  br i1 %t10415, label %fixslow2608, label %fixmerge2609
fixslow2608:
  %t10416 = call i64 @rt_add(i64 %t10399, i64 %t10409)
  br label %fixmerge2609
fixmerge2609:
  %t10417 = phi i64 [ %t10414, %fixfast2607 ], [ %t10416, %fixslow2608 ]
  %t10418 = or i64 %t10417, 8
  %t10419 = and i64 %t10418, 7
  %t10420 = icmp eq i64 %t10419, 0
  br i1 %t10420, label %fixfast2610, label %fixslow2611
fixfast2610:
  %t10421 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t10417, i64 8)
  %t10422 = extractvalue {i64, i1} %t10421, 0
  %t10423 = extractvalue {i64, i1} %t10421, 1
  br i1 %t10423, label %fixslow2611, label %fixmerge2612
fixslow2611:
  %t10424 = call i64 @rt_sub(i64 %t10417, i64 8)
  br label %fixmerge2612
fixmerge2612:
  %t10425 = phi i64 [ %t10422, %fixfast2610 ], [ %t10424, %fixslow2611 ]
  %t10426 = load i64, ptr @"scheme.base:%byte-has?"
  call void @rt_check_callable(i64 %t10426)
  %t10427 = and i64 %t10426, -8
  %t10428 = inttoptr i64 %t10427 to ptr
  %t10429 = load i64, ptr %t10428
  %t10430 = inttoptr i64 %t10429 to ptr
  %t10431 = call fastcc i64%t10430(i64 %t10426, i64 2, i64 %t10369, i64 %t10425, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10432 = call i64 @rt_record_ref(i64 %t10369, i64 16)
  %t10433 = call i64 @rt_bytevector_length(i64 %t10432)
  %t10434 = or i64 %t10433, %t10399
  %t10435 = and i64 %t10434, 7
  %t10436 = icmp eq i64 %t10435, 0
  br i1 %t10436, label %fixfast2613, label %fixslow2614
fixfast2613:
  %t10437 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t10433, i64 %t10399)
  %t10438 = extractvalue {i64, i1} %t10437, 0
  %t10439 = extractvalue {i64, i1} %t10437, 1
  br i1 %t10439, label %fixslow2614, label %fixmerge2615
fixslow2614:
  %t10440 = call i64 @rt_sub(i64 %t10433, i64 %t10399)
  br label %fixmerge2615
fixmerge2615:
  %t10441 = phi i64 [ %t10438, %fixfast2613 ], [ %t10440, %fixslow2614 ]
  %t10442 = load i64, ptr @"scheme.base:min"
  call void @rt_check_callable(i64 %t10442)
  %t10443 = and i64 %t10442, -8
  %t10444 = inttoptr i64 %t10443 to ptr
  %t10445 = load i64, ptr %t10444
  %t10446 = inttoptr i64 %t10445 to ptr
  %t10447 = call fastcc i64%t10446(i64 %t10442, i64 2, i64 %t10409, i64 %t10441, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10448 = call i64 @rt_car(i64 %t10379)
  %t10449 = or i64 %t10399, %t10447
  %t10450 = and i64 %t10449, 7
  %t10451 = icmp eq i64 %t10450, 0
  br i1 %t10451, label %fixfast2616, label %fixslow2617
fixfast2616:
  %t10452 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t10399, i64 %t10447)
  %t10453 = extractvalue {i64, i1} %t10452, 0
  %t10454 = extractvalue {i64, i1} %t10452, 1
  br i1 %t10454, label %fixslow2617, label %fixmerge2618
fixslow2617:
  %t10455 = call i64 @rt_add(i64 %t10399, i64 %t10447)
  br label %fixmerge2618
fixmerge2618:
  %t10456 = phi i64 [ %t10453, %fixfast2616 ], [ %t10455, %fixslow2617 ]
  %t10457 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t10457)
  %t10458 = and i64 %t10457, -8
  %t10459 = inttoptr i64 %t10458 to ptr
  %t10460 = load i64, ptr %t10459
  %t10461 = inttoptr i64 %t10460 to ptr
  %t10462 = call fastcc i64%t10461(i64 %t10457, i64 5, i64 %a0, i64 %t10448, i64 %t10432, i64 %t10399, i64 %t10456, i64 0, i64 0, i64 0, ptr null)
  %t10463 = or i64 %t10399, %t10447
  %t10464 = and i64 %t10463, 7
  %t10465 = icmp eq i64 %t10464, 0
  br i1 %t10465, label %fixfast2619, label %fixslow2620
fixfast2619:
  %t10466 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t10399, i64 %t10447)
  %t10467 = extractvalue {i64, i1} %t10466, 0
  %t10468 = extractvalue {i64, i1} %t10466, 1
  br i1 %t10468, label %fixslow2620, label %fixmerge2621
fixslow2620:
  %t10469 = call i64 @rt_add(i64 %t10399, i64 %t10447)
  br label %fixmerge2621
fixmerge2621:
  %t10470 = phi i64 [ %t10467, %fixfast2619 ], [ %t10469, %fixslow2620 ]
  %t10471 = call i64 @rt_record_set(i64 %t10369, i64 24, i64 %t10470)
  ret i64 %t10447
}

define fastcc i64 @"scheme.base:code:%byte-reserve!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10475 = icmp eq i64 %argc, 2
  br i1 %t10475, label %argok2623, label %arityerr2622
arityerr2622:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.693)
  unreachable
argok2623:
  %t10476 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t10477 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t10478 = or i64 %t10477, %a1
  %t10479 = and i64 %t10478, 7
  %t10480 = icmp eq i64 %t10479, 0
  br i1 %t10480, label %fixfast2624, label %fixslow2625
fixfast2624:
  %t10481 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t10477, i64 %a1)
  %t10482 = extractvalue {i64, i1} %t10481, 0
  %t10483 = extractvalue {i64, i1} %t10481, 1
  br i1 %t10483, label %fixslow2625, label %fixmerge2626
fixslow2625:
  %t10484 = call i64 @rt_add(i64 %t10477, i64 %a1)
  br label %fixmerge2626
fixmerge2626:
  %t10485 = phi i64 [ %t10482, %fixfast2624 ], [ %t10484, %fixslow2625 ]
  %t10486 = call i64 @rt_bytevector_length(i64 %t10476)
  %t10487 = or i64 %t10486, %t10485
  %t10488 = and i64 %t10487, 7
  %t10489 = icmp eq i64 %t10488, 0
  br i1 %t10489, label %fixfast2627, label %fixslow2628
fixfast2627:
  %t10490 = icmp slt i64 %t10486, %t10485
  %t10491 = select i1 %t10490, i64 257, i64 1
  br label %fixmerge2629
fixslow2628:
  %t10492 = call i64 @rt_lt(i64 %t10486, i64 %t10485)
  br label %fixmerge2629
fixmerge2629:
  %t10493 = phi i64 [ %t10491, %fixfast2627 ], [ %t10492, %fixslow2628 ]
  %t10494 = icmp ne i64 %t10493, 1
  br i1 %t10494, label %then2630, label %else2631
then2630:
  %t10495 = call i64 @rt_bytevector_length(i64 %t10476)
  %t10496 = or i64 16, %t10495
  %t10497 = and i64 %t10496, 7
  %t10498 = icmp eq i64 %t10497, 0
  br i1 %t10498, label %fixfast2632, label %fixslow2633
fixfast2632:
  %t10499 = ashr i64 16, 3
  %t10500 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t10499, i64 %t10495)
  %t10501 = extractvalue {i64, i1} %t10500, 0
  %t10502 = extractvalue {i64, i1} %t10500, 1
  br i1 %t10502, label %fixslow2633, label %fixmerge2634
fixslow2633:
  %t10503 = call i64 @rt_mul(i64 16, i64 %t10495)
  br label %fixmerge2634
fixmerge2634:
  %t10504 = phi i64 [ %t10501, %fixfast2632 ], [ %t10503, %fixslow2633 ]
  %t10505 = load i64, ptr @"scheme.base:max"
  call void @rt_check_callable(i64 %t10505)
  %t10506 = and i64 %t10505, -8
  %t10507 = inttoptr i64 %t10506 to ptr
  %t10508 = load i64, ptr %t10507
  %t10509 = inttoptr i64 %t10508 to ptr
  %t10510 = call fastcc i64%t10509(i64 %t10505, i64 2, i64 %t10485, i64 %t10504, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10511 = call i64 @rt_make_bytevector(i64 %t10510, i64 0)
  %t10512 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t10512)
  %t10513 = and i64 %t10512, -8
  %t10514 = inttoptr i64 %t10513 to ptr
  %t10515 = load i64, ptr %t10514
  %t10516 = inttoptr i64 %t10515 to ptr
  %t10517 = call fastcc i64%t10516(i64 %t10512, i64 5, i64 %t10511, i64 0, i64 %t10476, i64 0, i64 %t10477, i64 0, i64 0, i64 0, ptr null)
  %t10518 = call i64 @rt_record_set(i64 %a0, i64 16, i64 %t10511)
  ret i64 %t10518
else2631:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:%binary-file-handle"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10522 = icmp eq i64 %argc, 1
  br i1 %t10522, label %argok2636, label %arityerr2635
arityerr2635:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.695)
  unreachable
argok2636:
  %t10523 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t10524 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t10524)
  %t10525 = and i64 %t10524, -8
  %t10526 = inttoptr i64 %t10525 to ptr
  %t10527 = load i64, ptr %t10526
  %t10528 = inttoptr i64 %t10527 to ptr
  %t10529 = call fastcc i64%t10528(i64 %t10524, i64 1, i64 %t10523, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10530 = icmp ne i64 %t10529, 1
  br i1 %t10530, label %then2637, label %else2638
then2637:
  ret i64 %t10523
else2638:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:write-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t10534 = icmp sge i64 %argc, 1
  br i1 %t10534, label %argok2640, label %arityerr2639
arityerr2639:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.697)
  unreachable
argok2640:
  %t10535 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t10535
  %t10536 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t10536
  %t10537 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t10537
  %t10538 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t10538
  %t10539 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t10539
  %t10540 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t10540
  %t10541 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t10541
  %t10542 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t10542
  %t10543 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t10544 = load i64, ptr @.sym.slot.699
  %t10545 = icmp eq i64 %t10544, 0
  br i1 %t10545, label %intern2641, label %interned2642
intern2641:
  %t10546 = call i64 @rt_intern(ptr @.str.sym.698)
  store i64 %t10546, ptr @.sym.slot.699
  br label %interned2642
interned2642:
  %t10547 = phi i64 [ %t10544, %argok2640 ], [ %t10546, %intern2641 ]
  %t10548 = load i64, ptr @"scheme.base:%binary-output-arg"
  call void @rt_check_callable(i64 %t10548)
  %t10549 = and i64 %t10548, -8
  %t10550 = inttoptr i64 %t10549 to ptr
  %t10551 = load i64, ptr %t10550
  %t10552 = inttoptr i64 %t10551 to ptr
  %t10553 = call fastcc i64%t10552(i64 %t10548, i64 2, i64 %t10543, i64 %t10547, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10554 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t10554)
  %t10555 = and i64 %t10554, -8
  %t10556 = inttoptr i64 %t10555 to ptr
  %t10557 = load i64, ptr %t10556
  %t10558 = inttoptr i64 %t10557 to ptr
  %t10559 = call fastcc i64%t10558(i64 %t10554, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10560 = icmp ne i64 %t10559, 1
  br i1 %t10560, label %then2643, label %else2644
then2643:
  %t10561 = or i64 0, %a0
  %t10562 = and i64 %t10561, 7
  %t10563 = icmp eq i64 %t10562, 0
  br i1 %t10563, label %fixfast2646, label %fixslow2647
fixfast2646:
  %t10564 = icmp slt i64 0, %a0
  %t10565 = select i1 %t10564, i64 257, i64 1
  br label %fixmerge2648
fixslow2647:
  %t10566 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge2648
fixmerge2648:
  %t10567 = phi i64 [ %t10565, %fixfast2646 ], [ %t10566, %fixslow2647 ]
  %t10568 = icmp ne i64 %t10567, 1
  br i1 %t10568, label %then2649, label %else2650
then2649:
  br label %merge2651
else2650:
  %t10569 = or i64 0, %a0
  %t10570 = and i64 %t10569, 7
  %t10571 = icmp eq i64 %t10570, 0
  br i1 %t10571, label %fixfast2652, label %fixslow2653
fixfast2652:
  %t10572 = icmp eq i64 0, %a0
  %t10573 = select i1 %t10572, i64 257, i64 1
  br label %fixmerge2654
fixslow2653:
  %t10574 = call i64 @rt_num_eq(i64 0, i64 %a0)
  br label %fixmerge2654
fixmerge2654:
  %t10575 = phi i64 [ %t10573, %fixfast2652 ], [ %t10574, %fixslow2653 ]
  br label %merge2651
merge2651:
  %t10576 = phi i64 [ 257, %then2649 ], [ %t10575, %fixmerge2654 ]
  %t10577 = icmp ne i64 %t10576, 1
  br i1 %t10577, label %then2655, label %else2656
then2655:
  %t10578 = or i64 %a0, 2040
  %t10579 = and i64 %t10578, 7
  %t10580 = icmp eq i64 %t10579, 0
  br i1 %t10580, label %fixfast2658, label %fixslow2659
fixfast2658:
  %t10581 = icmp slt i64 %a0, 2040
  %t10582 = select i1 %t10581, i64 257, i64 1
  br label %fixmerge2660
fixslow2659:
  %t10583 = call i64 @rt_lt(i64 %a0, i64 2040)
  br label %fixmerge2660
fixmerge2660:
  %t10584 = phi i64 [ %t10582, %fixfast2658 ], [ %t10583, %fixslow2659 ]
  %t10585 = icmp ne i64 %t10584, 1
  br i1 %t10585, label %then2661, label %else2662
then2661:
  br label %merge2663
else2662:
  %t10586 = or i64 %a0, 2040
  %t10587 = and i64 %t10586, 7
  %t10588 = icmp eq i64 %t10587, 0
  br i1 %t10588, label %fixfast2664, label %fixslow2665
fixfast2664:
  %t10589 = icmp eq i64 %a0, 2040
  %t10590 = select i1 %t10589, i64 257, i64 1
  br label %fixmerge2666
fixslow2665:
  %t10591 = call i64 @rt_num_eq(i64 %a0, i64 2040)
  br label %fixmerge2666
fixmerge2666:
  %t10592 = phi i64 [ %t10590, %fixfast2664 ], [ %t10591, %fixslow2665 ]
  br label %merge2663
merge2663:
  %t10593 = phi i64 [ 257, %then2661 ], [ %t10592, %fixmerge2666 ]
  br label %merge2657
else2656:
  br label %merge2657
merge2657:
  %t10594 = phi i64 [ %t10593, %merge2663 ], [ 1, %else2656 ]
  br label %merge2645
else2644:
  br label %merge2645
merge2645:
  %t10595 = phi i64 [ %t10594, %merge2657 ], [ 1, %else2644 ]
  %t10596 = call i64 @rt_not(i64 %t10595)
  %t10597 = icmp ne i64 %t10596, 1
  br i1 %t10597, label %then2667, label %else2668
then2667:
  %t10598 = load i64, ptr @.sym.slot.699
  %t10599 = icmp eq i64 %t10598, 0
  br i1 %t10599, label %intern2670, label %interned2671
intern2670:
  %t10600 = call i64 @rt_intern(ptr @.str.sym.698)
  store i64 %t10600, ptr @.sym.slot.699
  br label %interned2671
interned2671:
  %t10601 = phi i64 [ %t10598, %then2667 ], [ %t10600, %intern2670 ]
  %t10602 = ptrtoint ptr @.str.obj.701 to i64
  %t10603 = or i64 %t10602, 7
  %t10604 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t10604)
  %t10605 = and i64 %t10604, -8
  %t10606 = inttoptr i64 %t10605 to ptr
  %t10607 = load i64, ptr %t10606
  %t10608 = inttoptr i64 %t10607 to ptr
  %t10609 = call fastcc i64%t10608(i64 %t10604, i64 3, i64 %t10601, i64 %t10603, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2669
else2668:
  br label %merge2669
merge2669:
  %t10610 = phi i64 [ %t10609, %interned2671 ], [ 17, %else2668 ]
  %t10611 = load i64, ptr @"scheme.base:%binary-file-handle"
  call void @rt_check_callable(i64 %t10611)
  %t10612 = and i64 %t10611, -8
  %t10613 = inttoptr i64 %t10612 to ptr
  %t10614 = load i64, ptr %t10613
  %t10615 = inttoptr i64 %t10614 to ptr
  %t10616 = call fastcc i64%t10615(i64 %t10611, i64 1, i64 %t10553, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10617 = icmp ne i64 %t10616, 1
  br i1 %t10617, label %then2672, label %else2673
then2672:
  %t10618 = call i64 @rt_port_write_u8(i64 %t10616, i64 %a0)
  %t10619 = call i64 @rt_not(i64 %t10618)
  %t10620 = icmp ne i64 %t10619, 1
  br i1 %t10620, label %then2674, label %else2675
then2674:
  %t10621 = load i64, ptr @.sym.slot.262
  %t10622 = icmp eq i64 %t10621, 0
  br i1 %t10622, label %intern2676, label %interned2677
intern2676:
  %t10623 = call i64 @rt_intern(ptr @.str.sym.261)
  store i64 %t10623, ptr @.sym.slot.262
  br label %interned2677
interned2677:
  %t10624 = phi i64 [ %t10621, %then2674 ], [ %t10623, %intern2676 ]
  %t10625 = load i64, ptr @.sym.slot.699
  %t10626 = icmp eq i64 %t10625, 0
  br i1 %t10626, label %intern2678, label %interned2679
intern2678:
  %t10627 = call i64 @rt_intern(ptr @.str.sym.698)
  store i64 %t10627, ptr @.sym.slot.699
  br label %interned2679
interned2679:
  %t10628 = phi i64 [ %t10625, %interned2677 ], [ %t10627, %intern2678 ]
  %t10629 = ptrtoint ptr @.str.obj.703 to i64
  %t10630 = or i64 %t10629, 7
  %t10631 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t10631)
  %t10632 = and i64 %t10631, -8
  %t10633 = inttoptr i64 %t10632 to ptr
  %t10634 = load i64, ptr %t10633
  %t10635 = inttoptr i64 %t10634 to ptr
  %t10636 = call fastcc i64%t10635(i64 %t10631, i64 2, i64 %t10630, i64 %t10553, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10637 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t10637)
  %t10638 = and i64 %t10637, -8
  %t10639 = inttoptr i64 %t10638 to ptr
  %t10640 = load i64, ptr %t10639
  %t10641 = inttoptr i64 %t10640 to ptr
  %t10642 = musttail call fastcc i64 %t10641(i64 %t10637, i64 3, i64 %t10624, i64 %t10628, i64 %t10636, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t10642
else2675:
  ret i64 17
else2673:
  %t10643 = load i64, ptr @"scheme.base:%byte-reserve!"
  call void @rt_check_callable(i64 %t10643)
  %t10644 = and i64 %t10643, -8
  %t10645 = inttoptr i64 %t10644 to ptr
  %t10646 = load i64, ptr %t10645
  %t10647 = inttoptr i64 %t10646 to ptr
  %t10648 = call fastcc i64%t10647(i64 %t10643, i64 2, i64 %t10553, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10649 = call i64 @rt_record_ref(i64 %t10553, i64 16)
  %t10650 = call i64 @rt_record_ref(i64 %t10553, i64 24)
  %t10651 = call i64 @rt_bytevector_u8_set(i64 %t10649, i64 %t10650, i64 %a0)
  %t10652 = call i64 @rt_record_ref(i64 %t10553, i64 24)
  %t10653 = or i64 %t10652, 8
  %t10654 = and i64 %t10653, 7
  %t10655 = icmp eq i64 %t10654, 0
  br i1 %t10655, label %fixfast2680, label %fixslow2681
fixfast2680:
  %t10656 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t10652, i64 8)
  %t10657 = extractvalue {i64, i1} %t10656, 0
  %t10658 = extractvalue {i64, i1} %t10656, 1
  br i1 %t10658, label %fixslow2681, label %fixmerge2682
fixslow2681:
  %t10659 = call i64 @rt_add(i64 %t10652, i64 8)
  br label %fixmerge2682
fixmerge2682:
  %t10660 = phi i64 [ %t10657, %fixfast2680 ], [ %t10659, %fixslow2681 ]
  %t10661 = call i64 @rt_record_set(i64 %t10553, i64 24, i64 %t10660)
  ret i64 %t10661
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cwrite-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10662 = load i64, ptr @.sym.slot.699
  %t10663 = icmp eq i64 %t10662, 0
  br i1 %t10663, label %intern2683, label %interned2684
intern2683:
  %t10664 = call i64 @rt_intern(ptr @.str.sym.698)
  store i64 %t10664, ptr @.sym.slot.699
  br label %interned2684
interned2684:
  %t10665 = phi i64 [ %t10662, %entry ], [ %t10664, %intern2683 ]
  %t10666 = load i64, ptr @"scheme.base:%binary-output-arg"
  call void @rt_check_callable(i64 %t10666)
  %t10667 = and i64 %t10666, -8
  %t10668 = inttoptr i64 %t10667 to ptr
  %t10669 = load i64, ptr %t10668
  %t10670 = inttoptr i64 %t10669 to ptr
  %t10671 = call fastcc i64%t10670(i64 %t10666, i64 2, i64 2, i64 %t10665, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10672 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t10672)
  %t10673 = and i64 %t10672, -8
  %t10674 = inttoptr i64 %t10673 to ptr
  %t10675 = load i64, ptr %t10674
  %t10676 = inttoptr i64 %t10675 to ptr
  %t10677 = call fastcc i64%t10676(i64 %t10672, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10678 = icmp ne i64 %t10677, 1
  br i1 %t10678, label %then2685, label %else2686
then2685:
  %t10679 = or i64 0, %a0
  %t10680 = and i64 %t10679, 7
  %t10681 = icmp eq i64 %t10680, 0
  br i1 %t10681, label %fixfast2688, label %fixslow2689
fixfast2688:
  %t10682 = icmp slt i64 0, %a0
  %t10683 = select i1 %t10682, i64 257, i64 1
  br label %fixmerge2690
fixslow2689:
  %t10684 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge2690
fixmerge2690:
  %t10685 = phi i64 [ %t10683, %fixfast2688 ], [ %t10684, %fixslow2689 ]
  %t10686 = icmp ne i64 %t10685, 1
  br i1 %t10686, label %then2691, label %else2692
then2691:
  br label %merge2693
else2692:
  %t10687 = or i64 0, %a0
  %t10688 = and i64 %t10687, 7
  %t10689 = icmp eq i64 %t10688, 0
  br i1 %t10689, label %fixfast2694, label %fixslow2695
fixfast2694:
  %t10690 = icmp eq i64 0, %a0
  %t10691 = select i1 %t10690, i64 257, i64 1
  br label %fixmerge2696
fixslow2695:
  %t10692 = call i64 @rt_num_eq(i64 0, i64 %a0)
  br label %fixmerge2696
fixmerge2696:
  %t10693 = phi i64 [ %t10691, %fixfast2694 ], [ %t10692, %fixslow2695 ]
  br label %merge2693
merge2693:
  %t10694 = phi i64 [ 257, %then2691 ], [ %t10693, %fixmerge2696 ]
  %t10695 = icmp ne i64 %t10694, 1
  br i1 %t10695, label %then2697, label %else2698
then2697:
  %t10696 = or i64 %a0, 2040
  %t10697 = and i64 %t10696, 7
  %t10698 = icmp eq i64 %t10697, 0
  br i1 %t10698, label %fixfast2700, label %fixslow2701
fixfast2700:
  %t10699 = icmp slt i64 %a0, 2040
  %t10700 = select i1 %t10699, i64 257, i64 1
  br label %fixmerge2702
fixslow2701:
  %t10701 = call i64 @rt_lt(i64 %a0, i64 2040)
  br label %fixmerge2702
fixmerge2702:
  %t10702 = phi i64 [ %t10700, %fixfast2700 ], [ %t10701, %fixslow2701 ]
  %t10703 = icmp ne i64 %t10702, 1
  br i1 %t10703, label %then2703, label %else2704
then2703:
  br label %merge2705
else2704:
  %t10704 = or i64 %a0, 2040
  %t10705 = and i64 %t10704, 7
  %t10706 = icmp eq i64 %t10705, 0
  br i1 %t10706, label %fixfast2706, label %fixslow2707
fixfast2706:
  %t10707 = icmp eq i64 %a0, 2040
  %t10708 = select i1 %t10707, i64 257, i64 1
  br label %fixmerge2708
fixslow2707:
  %t10709 = call i64 @rt_num_eq(i64 %a0, i64 2040)
  br label %fixmerge2708
fixmerge2708:
  %t10710 = phi i64 [ %t10708, %fixfast2706 ], [ %t10709, %fixslow2707 ]
  br label %merge2705
merge2705:
  %t10711 = phi i64 [ 257, %then2703 ], [ %t10710, %fixmerge2708 ]
  br label %merge2699
else2698:
  br label %merge2699
merge2699:
  %t10712 = phi i64 [ %t10711, %merge2705 ], [ 1, %else2698 ]
  br label %merge2687
else2686:
  br label %merge2687
merge2687:
  %t10713 = phi i64 [ %t10712, %merge2699 ], [ 1, %else2686 ]
  %t10714 = call i64 @rt_not(i64 %t10713)
  %t10715 = icmp ne i64 %t10714, 1
  br i1 %t10715, label %then2709, label %else2710
then2709:
  %t10716 = load i64, ptr @.sym.slot.699
  %t10717 = icmp eq i64 %t10716, 0
  br i1 %t10717, label %intern2712, label %interned2713
intern2712:
  %t10718 = call i64 @rt_intern(ptr @.str.sym.698)
  store i64 %t10718, ptr @.sym.slot.699
  br label %interned2713
interned2713:
  %t10719 = phi i64 [ %t10716, %then2709 ], [ %t10718, %intern2712 ]
  %t10720 = ptrtoint ptr @.str.obj.701 to i64
  %t10721 = or i64 %t10720, 7
  %t10722 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t10722)
  %t10723 = and i64 %t10722, -8
  %t10724 = inttoptr i64 %t10723 to ptr
  %t10725 = load i64, ptr %t10724
  %t10726 = inttoptr i64 %t10725 to ptr
  %t10727 = call fastcc i64%t10726(i64 %t10722, i64 3, i64 %t10719, i64 %t10721, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2711
else2710:
  br label %merge2711
merge2711:
  %t10728 = phi i64 [ %t10727, %interned2713 ], [ 17, %else2710 ]
  %t10729 = load i64, ptr @"scheme.base:%binary-file-handle"
  call void @rt_check_callable(i64 %t10729)
  %t10730 = and i64 %t10729, -8
  %t10731 = inttoptr i64 %t10730 to ptr
  %t10732 = load i64, ptr %t10731
  %t10733 = inttoptr i64 %t10732 to ptr
  %t10734 = call fastcc i64%t10733(i64 %t10729, i64 1, i64 %t10671, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10735 = icmp ne i64 %t10734, 1
  br i1 %t10735, label %then2714, label %else2715
then2714:
  %t10736 = call i64 @rt_port_write_u8(i64 %t10734, i64 %a0)
  %t10737 = call i64 @rt_not(i64 %t10736)
  %t10738 = icmp ne i64 %t10737, 1
  br i1 %t10738, label %then2716, label %else2717
then2716:
  %t10739 = load i64, ptr @.sym.slot.262
  %t10740 = icmp eq i64 %t10739, 0
  br i1 %t10740, label %intern2718, label %interned2719
intern2718:
  %t10741 = call i64 @rt_intern(ptr @.str.sym.261)
  store i64 %t10741, ptr @.sym.slot.262
  br label %interned2719
interned2719:
  %t10742 = phi i64 [ %t10739, %then2716 ], [ %t10741, %intern2718 ]
  %t10743 = load i64, ptr @.sym.slot.699
  %t10744 = icmp eq i64 %t10743, 0
  br i1 %t10744, label %intern2720, label %interned2721
intern2720:
  %t10745 = call i64 @rt_intern(ptr @.str.sym.698)
  store i64 %t10745, ptr @.sym.slot.699
  br label %interned2721
interned2721:
  %t10746 = phi i64 [ %t10743, %interned2719 ], [ %t10745, %intern2720 ]
  %t10747 = ptrtoint ptr @.str.obj.703 to i64
  %t10748 = or i64 %t10747, 7
  %t10749 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t10749)
  %t10750 = and i64 %t10749, -8
  %t10751 = inttoptr i64 %t10750 to ptr
  %t10752 = load i64, ptr %t10751
  %t10753 = inttoptr i64 %t10752 to ptr
  %t10754 = call fastcc i64%t10753(i64 %t10749, i64 2, i64 %t10748, i64 %t10671, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10755 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t10755)
  %t10756 = and i64 %t10755, -8
  %t10757 = inttoptr i64 %t10756 to ptr
  %t10758 = load i64, ptr %t10757
  %t10759 = inttoptr i64 %t10758 to ptr
  %t10760 = musttail call fastcc i64 %t10759(i64 %t10755, i64 3, i64 %t10742, i64 %t10746, i64 %t10754, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t10760
else2717:
  ret i64 17
else2715:
  %t10761 = load i64, ptr @"scheme.base:%byte-reserve!"
  call void @rt_check_callable(i64 %t10761)
  %t10762 = and i64 %t10761, -8
  %t10763 = inttoptr i64 %t10762 to ptr
  %t10764 = load i64, ptr %t10763
  %t10765 = inttoptr i64 %t10764 to ptr
  %t10766 = call fastcc i64%t10765(i64 %t10761, i64 2, i64 %t10671, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10767 = call i64 @rt_record_ref(i64 %t10671, i64 16)
  %t10768 = call i64 @rt_record_ref(i64 %t10671, i64 24)
  %t10769 = call i64 @rt_bytevector_u8_set(i64 %t10767, i64 %t10768, i64 %a0)
  %t10770 = call i64 @rt_record_ref(i64 %t10671, i64 24)
  %t10771 = or i64 %t10770, 8
  %t10772 = and i64 %t10771, 7
  %t10773 = icmp eq i64 %t10772, 0
  br i1 %t10773, label %fixfast2722, label %fixslow2723
fixfast2722:
  %t10774 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t10770, i64 8)
  %t10775 = extractvalue {i64, i1} %t10774, 0
  %t10776 = extractvalue {i64, i1} %t10774, 1
  br i1 %t10776, label %fixslow2723, label %fixmerge2724
fixslow2723:
  %t10777 = call i64 @rt_add(i64 %t10770, i64 8)
  br label %fixmerge2724
fixmerge2724:
  %t10778 = phi i64 [ %t10775, %fixfast2722 ], [ %t10777, %fixslow2723 ]
  %t10779 = call i64 @rt_record_set(i64 %t10671, i64 24, i64 %t10778)
  ret i64 %t10779
}

define fastcc i64 @"scheme.base:code:write-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t10783 = icmp sge i64 %argc, 1
  br i1 %t10783, label %argok2726, label %arityerr2725
arityerr2725:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.705)
  unreachable
argok2726:
  %t10784 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t10784
  %t10785 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t10785
  %t10786 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t10786
  %t10787 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t10787
  %t10788 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t10788
  %t10789 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t10789
  %t10790 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t10790
  %t10791 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t10791
  %t10792 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t10793 = call i64 @rt_pair_p(i64 %t10792)
  %t10794 = icmp ne i64 %t10793, 1
  br i1 %t10794, label %then2727, label %else2728
then2727:
  %t10795 = call i64 @rt_car(i64 %t10792)
  %t10796 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t10796)
  %t10797 = and i64 %t10796, -8
  %t10798 = inttoptr i64 %t10797 to ptr
  %t10799 = load i64, ptr %t10798
  %t10800 = inttoptr i64 %t10799 to ptr
  %t10801 = call fastcc i64%t10800(i64 %t10796, i64 1, i64 %t10795, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2729
else2728:
  br label %merge2729
merge2729:
  %t10802 = phi i64 [ %t10801, %then2727 ], [ 2, %else2728 ]
  %t10803 = load i64, ptr @.sym.slot.707
  %t10804 = icmp eq i64 %t10803, 0
  br i1 %t10804, label %intern2730, label %interned2731
intern2730:
  %t10805 = call i64 @rt_intern(ptr @.str.sym.706)
  store i64 %t10805, ptr @.sym.slot.707
  br label %interned2731
interned2731:
  %t10806 = phi i64 [ %t10803, %merge2729 ], [ %t10805, %intern2730 ]
  %t10807 = load i64, ptr @"scheme.base:%binary-output-arg"
  call void @rt_check_callable(i64 %t10807)
  %t10808 = and i64 %t10807, -8
  %t10809 = inttoptr i64 %t10808 to ptr
  %t10810 = load i64, ptr %t10809
  %t10811 = inttoptr i64 %t10810 to ptr
  %t10812 = call fastcc i64%t10811(i64 %t10807, i64 2, i64 %t10802, i64 %t10806, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10813 = load i64, ptr @.sym.slot.707
  %t10814 = icmp eq i64 %t10813, 0
  br i1 %t10814, label %intern2732, label %interned2733
intern2732:
  %t10815 = call i64 @rt_intern(ptr @.str.sym.706)
  store i64 %t10815, ptr @.sym.slot.707
  br label %interned2733
interned2733:
  %t10816 = phi i64 [ %t10813, %interned2731 ], [ %t10815, %intern2732 ]
  %t10817 = load i64, ptr @"scheme.base:%byte-range"
  call void @rt_check_callable(i64 %t10817)
  %t10818 = and i64 %t10817, -8
  %t10819 = inttoptr i64 %t10818 to ptr
  %t10820 = load i64, ptr %t10819
  %t10821 = inttoptr i64 %t10820 to ptr
  %t10822 = call fastcc i64%t10821(i64 %t10817, i64 3, i64 %t10816, i64 %a0, i64 %t10792, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10823 = load i64, ptr @"scheme.base:%binary-file-handle"
  call void @rt_check_callable(i64 %t10823)
  %t10824 = and i64 %t10823, -8
  %t10825 = inttoptr i64 %t10824 to ptr
  %t10826 = load i64, ptr %t10825
  %t10827 = inttoptr i64 %t10826 to ptr
  %t10828 = call fastcc i64%t10827(i64 %t10823, i64 1, i64 %t10812, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10829 = icmp ne i64 %t10828, 1
  br i1 %t10829, label %then2734, label %else2735
then2734:
  %t10830 = call i64 @rt_car(i64 %t10822)
  %t10831 = call i64 @rt_cdr(i64 %t10822)
  %t10832 = call i64 @rt_port_write_bytes(i64 %t10828, i64 %a0, i64 %t10830, i64 %t10831)
  %t10833 = call i64 @rt_not(i64 %t10832)
  %t10834 = icmp ne i64 %t10833, 1
  br i1 %t10834, label %then2736, label %else2737
then2736:
  %t10835 = load i64, ptr @.sym.slot.262
  %t10836 = icmp eq i64 %t10835, 0
  br i1 %t10836, label %intern2738, label %interned2739
intern2738:
  %t10837 = call i64 @rt_intern(ptr @.str.sym.261)
  store i64 %t10837, ptr @.sym.slot.262
  br label %interned2739
interned2739:
  %t10838 = phi i64 [ %t10835, %then2736 ], [ %t10837, %intern2738 ]
  %t10839 = load i64, ptr @.sym.slot.707
  %t10840 = icmp eq i64 %t10839, 0
  br i1 %t10840, label %intern2740, label %interned2741
intern2740:
  %t10841 = call i64 @rt_intern(ptr @.str.sym.706)
  store i64 %t10841, ptr @.sym.slot.707
  br label %interned2741
interned2741:
  %t10842 = phi i64 [ %t10839, %interned2739 ], [ %t10841, %intern2740 ]
  %t10843 = ptrtoint ptr @.str.obj.703 to i64
  %t10844 = or i64 %t10843, 7
  %t10845 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t10845)
  %t10846 = and i64 %t10845, -8
  %t10847 = inttoptr i64 %t10846 to ptr
  %t10848 = load i64, ptr %t10847
  %t10849 = inttoptr i64 %t10848 to ptr
  %t10850 = call fastcc i64%t10849(i64 %t10845, i64 2, i64 %t10844, i64 %t10812, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10851 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t10851)
  %t10852 = and i64 %t10851, -8
  %t10853 = inttoptr i64 %t10852 to ptr
  %t10854 = load i64, ptr %t10853
  %t10855 = inttoptr i64 %t10854 to ptr
  %t10856 = musttail call fastcc i64 %t10855(i64 %t10851, i64 3, i64 %t10838, i64 %t10842, i64 %t10850, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t10856
else2737:
  ret i64 17
else2735:
  %t10857 = call i64 @rt_cdr(i64 %t10822)
  %t10858 = call i64 @rt_car(i64 %t10822)
  %t10859 = or i64 %t10857, %t10858
  %t10860 = and i64 %t10859, 7
  %t10861 = icmp eq i64 %t10860, 0
  br i1 %t10861, label %fixfast2742, label %fixslow2743
fixfast2742:
  %t10862 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t10857, i64 %t10858)
  %t10863 = extractvalue {i64, i1} %t10862, 0
  %t10864 = extractvalue {i64, i1} %t10862, 1
  br i1 %t10864, label %fixslow2743, label %fixmerge2744
fixslow2743:
  %t10865 = call i64 @rt_sub(i64 %t10857, i64 %t10858)
  br label %fixmerge2744
fixmerge2744:
  %t10866 = phi i64 [ %t10863, %fixfast2742 ], [ %t10865, %fixslow2743 ]
  %t10867 = load i64, ptr @"scheme.base:%byte-reserve!"
  call void @rt_check_callable(i64 %t10867)
  %t10868 = and i64 %t10867, -8
  %t10869 = inttoptr i64 %t10868 to ptr
  %t10870 = load i64, ptr %t10869
  %t10871 = inttoptr i64 %t10870 to ptr
  %t10872 = call fastcc i64%t10871(i64 %t10867, i64 2, i64 %t10812, i64 %t10866, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10873 = call i64 @rt_record_ref(i64 %t10812, i64 16)
  %t10874 = call i64 @rt_record_ref(i64 %t10812, i64 24)
  %t10875 = call i64 @rt_car(i64 %t10822)
  %t10876 = call i64 @rt_cdr(i64 %t10822)
  %t10877 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t10877)
  %t10878 = and i64 %t10877, -8
  %t10879 = inttoptr i64 %t10878 to ptr
  %t10880 = load i64, ptr %t10879
  %t10881 = inttoptr i64 %t10880 to ptr
  %t10882 = call fastcc i64%t10881(i64 %t10877, i64 5, i64 %t10873, i64 %t10874, i64 %a0, i64 %t10875, i64 %t10876, i64 0, i64 0, i64 0, ptr null)
  %t10883 = call i64 @rt_record_ref(i64 %t10812, i64 24)
  %t10884 = or i64 %t10883, %t10866
  %t10885 = and i64 %t10884, 7
  %t10886 = icmp eq i64 %t10885, 0
  br i1 %t10886, label %fixfast2745, label %fixslow2746
fixfast2745:
  %t10887 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t10883, i64 %t10866)
  %t10888 = extractvalue {i64, i1} %t10887, 0
  %t10889 = extractvalue {i64, i1} %t10887, 1
  br i1 %t10889, label %fixslow2746, label %fixmerge2747
fixslow2746:
  %t10890 = call i64 @rt_add(i64 %t10883, i64 %t10866)
  br label %fixmerge2747
fixmerge2747:
  %t10891 = phi i64 [ %t10888, %fixfast2745 ], [ %t10890, %fixslow2746 ]
  %t10892 = call i64 @rt_record_set(i64 %t10812, i64 24, i64 %t10891)
  ret i64 %t10892
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cwrite-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t10893 = call i64 @rt_pair_p(i64 2)
  %t10894 = icmp ne i64 %t10893, 1
  br i1 %t10894, label %then2748, label %else2749
then2748:
  %t10895 = call i64 @rt_car(i64 2)
  %t10896 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t10896)
  %t10897 = and i64 %t10896, -8
  %t10898 = inttoptr i64 %t10897 to ptr
  %t10899 = load i64, ptr %t10898
  %t10900 = inttoptr i64 %t10899 to ptr
  %t10901 = call fastcc i64%t10900(i64 %t10896, i64 1, i64 %t10895, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2750
else2749:
  br label %merge2750
merge2750:
  %t10902 = phi i64 [ %t10901, %then2748 ], [ 2, %else2749 ]
  %t10903 = load i64, ptr @.sym.slot.707
  %t10904 = icmp eq i64 %t10903, 0
  br i1 %t10904, label %intern2751, label %interned2752
intern2751:
  %t10905 = call i64 @rt_intern(ptr @.str.sym.706)
  store i64 %t10905, ptr @.sym.slot.707
  br label %interned2752
interned2752:
  %t10906 = phi i64 [ %t10903, %merge2750 ], [ %t10905, %intern2751 ]
  %t10907 = load i64, ptr @"scheme.base:%binary-output-arg"
  call void @rt_check_callable(i64 %t10907)
  %t10908 = and i64 %t10907, -8
  %t10909 = inttoptr i64 %t10908 to ptr
  %t10910 = load i64, ptr %t10909
  %t10911 = inttoptr i64 %t10910 to ptr
  %t10912 = call fastcc i64%t10911(i64 %t10907, i64 2, i64 %t10902, i64 %t10906, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10913 = load i64, ptr @.sym.slot.707
  %t10914 = icmp eq i64 %t10913, 0
  br i1 %t10914, label %intern2753, label %interned2754
intern2753:
  %t10915 = call i64 @rt_intern(ptr @.str.sym.706)
  store i64 %t10915, ptr @.sym.slot.707
  br label %interned2754
interned2754:
  %t10916 = phi i64 [ %t10913, %interned2752 ], [ %t10915, %intern2753 ]
  %t10917 = load i64, ptr @"scheme.base:%byte-range"
  call void @rt_check_callable(i64 %t10917)
  %t10918 = and i64 %t10917, -8
  %t10919 = inttoptr i64 %t10918 to ptr
  %t10920 = load i64, ptr %t10919
  %t10921 = inttoptr i64 %t10920 to ptr
  %t10922 = call fastcc i64%t10921(i64 %t10917, i64 3, i64 %t10916, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10923 = load i64, ptr @"scheme.base:%binary-file-handle"
  call void @rt_check_callable(i64 %t10923)
  %t10924 = and i64 %t10923, -8
  %t10925 = inttoptr i64 %t10924 to ptr
  %t10926 = load i64, ptr %t10925
  %t10927 = inttoptr i64 %t10926 to ptr
  %t10928 = call fastcc i64%t10927(i64 %t10923, i64 1, i64 %t10912, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10929 = icmp ne i64 %t10928, 1
  br i1 %t10929, label %then2755, label %else2756
then2755:
  %t10930 = call i64 @rt_car(i64 %t10922)
  %t10931 = call i64 @rt_cdr(i64 %t10922)
  %t10932 = call i64 @rt_port_write_bytes(i64 %t10928, i64 %a0, i64 %t10930, i64 %t10931)
  %t10933 = call i64 @rt_not(i64 %t10932)
  %t10934 = icmp ne i64 %t10933, 1
  br i1 %t10934, label %then2757, label %else2758
then2757:
  %t10935 = load i64, ptr @.sym.slot.262
  %t10936 = icmp eq i64 %t10935, 0
  br i1 %t10936, label %intern2759, label %interned2760
intern2759:
  %t10937 = call i64 @rt_intern(ptr @.str.sym.261)
  store i64 %t10937, ptr @.sym.slot.262
  br label %interned2760
interned2760:
  %t10938 = phi i64 [ %t10935, %then2757 ], [ %t10937, %intern2759 ]
  %t10939 = load i64, ptr @.sym.slot.707
  %t10940 = icmp eq i64 %t10939, 0
  br i1 %t10940, label %intern2761, label %interned2762
intern2761:
  %t10941 = call i64 @rt_intern(ptr @.str.sym.706)
  store i64 %t10941, ptr @.sym.slot.707
  br label %interned2762
interned2762:
  %t10942 = phi i64 [ %t10939, %interned2760 ], [ %t10941, %intern2761 ]
  %t10943 = ptrtoint ptr @.str.obj.703 to i64
  %t10944 = or i64 %t10943, 7
  %t10945 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t10945)
  %t10946 = and i64 %t10945, -8
  %t10947 = inttoptr i64 %t10946 to ptr
  %t10948 = load i64, ptr %t10947
  %t10949 = inttoptr i64 %t10948 to ptr
  %t10950 = call fastcc i64%t10949(i64 %t10945, i64 2, i64 %t10944, i64 %t10912, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10951 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t10951)
  %t10952 = and i64 %t10951, -8
  %t10953 = inttoptr i64 %t10952 to ptr
  %t10954 = load i64, ptr %t10953
  %t10955 = inttoptr i64 %t10954 to ptr
  %t10956 = musttail call fastcc i64 %t10955(i64 %t10951, i64 3, i64 %t10938, i64 %t10942, i64 %t10950, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t10956
else2758:
  ret i64 17
else2756:
  %t10957 = call i64 @rt_cdr(i64 %t10922)
  %t10958 = call i64 @rt_car(i64 %t10922)
  %t10959 = or i64 %t10957, %t10958
  %t10960 = and i64 %t10959, 7
  %t10961 = icmp eq i64 %t10960, 0
  br i1 %t10961, label %fixfast2763, label %fixslow2764
fixfast2763:
  %t10962 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t10957, i64 %t10958)
  %t10963 = extractvalue {i64, i1} %t10962, 0
  %t10964 = extractvalue {i64, i1} %t10962, 1
  br i1 %t10964, label %fixslow2764, label %fixmerge2765
fixslow2764:
  %t10965 = call i64 @rt_sub(i64 %t10957, i64 %t10958)
  br label %fixmerge2765
fixmerge2765:
  %t10966 = phi i64 [ %t10963, %fixfast2763 ], [ %t10965, %fixslow2764 ]
  %t10967 = load i64, ptr @"scheme.base:%byte-reserve!"
  call void @rt_check_callable(i64 %t10967)
  %t10968 = and i64 %t10967, -8
  %t10969 = inttoptr i64 %t10968 to ptr
  %t10970 = load i64, ptr %t10969
  %t10971 = inttoptr i64 %t10970 to ptr
  %t10972 = call fastcc i64%t10971(i64 %t10967, i64 2, i64 %t10912, i64 %t10966, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10973 = call i64 @rt_record_ref(i64 %t10912, i64 16)
  %t10974 = call i64 @rt_record_ref(i64 %t10912, i64 24)
  %t10975 = call i64 @rt_car(i64 %t10922)
  %t10976 = call i64 @rt_cdr(i64 %t10922)
  %t10977 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t10977)
  %t10978 = and i64 %t10977, -8
  %t10979 = inttoptr i64 %t10978 to ptr
  %t10980 = load i64, ptr %t10979
  %t10981 = inttoptr i64 %t10980 to ptr
  %t10982 = call fastcc i64%t10981(i64 %t10977, i64 5, i64 %t10973, i64 %t10974, i64 %a0, i64 %t10975, i64 %t10976, i64 0, i64 0, i64 0, ptr null)
  %t10983 = call i64 @rt_record_ref(i64 %t10912, i64 24)
  %t10984 = or i64 %t10983, %t10966
  %t10985 = and i64 %t10984, 7
  %t10986 = icmp eq i64 %t10985, 0
  br i1 %t10986, label %fixfast2766, label %fixslow2767
fixfast2766:
  %t10987 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t10983, i64 %t10966)
  %t10988 = extractvalue {i64, i1} %t10987, 0
  %t10989 = extractvalue {i64, i1} %t10987, 1
  br i1 %t10989, label %fixslow2767, label %fixmerge2768
fixslow2767:
  %t10990 = call i64 @rt_add(i64 %t10983, i64 %t10966)
  br label %fixmerge2768
fixmerge2768:
  %t10991 = phi i64 [ %t10988, %fixfast2766 ], [ %t10990, %fixslow2767 ]
  %t10992 = call i64 @rt_record_set(i64 %t10912, i64 24, i64 %t10991)
  ret i64 %t10992
}

define fastcc i64 @"scheme.base:code:string->utf8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t10996 = icmp sge i64 %argc, 1
  br i1 %t10996, label %argok2770, label %arityerr2769
arityerr2769:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.709)
  unreachable
argok2770:
  %t10997 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t10997
  %t10998 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t10998
  %t10999 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t10999
  %t11000 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t11000
  %t11001 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t11001
  %t11002 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t11002
  %t11003 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t11003
  %t11004 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t11004
  %t11005 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t11006 = call i64 @rt_null_p(i64 %t11005)
  %t11007 = icmp ne i64 %t11006, 1
  br i1 %t11007, label %then2771, label %else2772
then2771:
  br label %merge2773
else2772:
  %t11008 = call i64 @rt_car(i64 %t11005)
  %t11009 = call i64 @rt_cdr(i64 %t11005)
  %t11010 = call i64 @rt_pair_p(i64 %t11009)
  %t11011 = icmp ne i64 %t11010, 1
  br i1 %t11011, label %then2774, label %else2775
then2774:
  %t11012 = load i64, ptr @"scheme.base:cadr"
  call void @rt_check_callable(i64 %t11012)
  %t11013 = and i64 %t11012, -8
  %t11014 = inttoptr i64 %t11013 to ptr
  %t11015 = load i64, ptr %t11014
  %t11016 = inttoptr i64 %t11015 to ptr
  %t11017 = call fastcc i64%t11016(i64 %t11012, i64 1, i64 %t11005, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2776
else2775:
  %t11018 = call i64 @rt_string_length(i64 %a0)
  br label %merge2776
merge2776:
  %t11019 = phi i64 [ %t11017, %then2774 ], [ %t11018, %else2775 ]
  %t11020 = call i64 @rt_substring(i64 %a0, i64 %t11008, i64 %t11019)
  br label %merge2773
merge2773:
  %t11021 = phi i64 [ %a0, %then2771 ], [ %t11020, %merge2776 ]
  %t11022 = call i64 @rt_string_to_utf8(i64 %t11021)
  ret i64 %t11022
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->utf8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t11023 = call i64 @rt_null_p(i64 2)
  %t11024 = icmp ne i64 %t11023, 1
  br i1 %t11024, label %then2777, label %else2778
then2777:
  br label %merge2779
else2778:
  %t11025 = call i64 @rt_car(i64 2)
  %t11026 = call i64 @rt_cdr(i64 2)
  %t11027 = call i64 @rt_pair_p(i64 %t11026)
  %t11028 = icmp ne i64 %t11027, 1
  br i1 %t11028, label %then2780, label %else2781
then2780:
  %t11029 = load i64, ptr @"scheme.base:cadr"
  call void @rt_check_callable(i64 %t11029)
  %t11030 = and i64 %t11029, -8
  %t11031 = inttoptr i64 %t11030 to ptr
  %t11032 = load i64, ptr %t11031
  %t11033 = inttoptr i64 %t11032 to ptr
  %t11034 = call fastcc i64%t11033(i64 %t11029, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2782
else2781:
  %t11035 = call i64 @rt_string_length(i64 %a0)
  br label %merge2782
merge2782:
  %t11036 = phi i64 [ %t11034, %then2780 ], [ %t11035, %else2781 ]
  %t11037 = call i64 @rt_substring(i64 %a0, i64 %t11025, i64 %t11036)
  br label %merge2779
merge2779:
  %t11038 = phi i64 [ %a0, %then2777 ], [ %t11037, %merge2782 ]
  %t11039 = call i64 @rt_string_to_utf8(i64 %t11038)
  ret i64 %t11039
}

define fastcc i64 @"scheme.base:code:utf8->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t11043 = icmp sge i64 %argc, 1
  br i1 %t11043, label %argok2784, label %arityerr2783
arityerr2783:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.711)
  unreachable
argok2784:
  %t11044 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t11044
  %t11045 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t11045
  %t11046 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t11046
  %t11047 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t11047
  %t11048 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t11048
  %t11049 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t11049
  %t11050 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t11050
  %t11051 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t11051
  %t11052 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t11053 = call i64 @rt_null_p(i64 %t11052)
  %t11054 = icmp ne i64 %t11053, 1
  br i1 %t11054, label %then2785, label %else2786
then2785:
  br label %merge2787
else2786:
  %t11055 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t11055)
  %t11056 = and i64 %t11055, -8
  %t11057 = inttoptr i64 %t11056 to ptr
  %t11058 = load i64, ptr %t11057
  %t11059 = inttoptr i64 %t11058 to ptr
  %t11060 = call ptr @rt_alloc_words(i64 1)
  %t11061 = getelementptr i64, ptr %t11060, i64 0
  store i64 %a0, ptr %t11061
  %t11062 = call i64 @rt_list_length(i64 %t11052)
  %t11063 = add i64 1, %t11062
  %t11064 = call ptr @rt_apply_argv(i64 1, ptr %t11060, i64 %t11052, i64 8)
  %t11076 = getelementptr i64, ptr %t11064, i64 0
  %t11068 = load i64, ptr %t11076
  %t11077 = getelementptr i64, ptr %t11064, i64 1
  %t11069 = load i64, ptr %t11077
  %t11078 = getelementptr i64, ptr %t11064, i64 2
  %t11070 = load i64, ptr %t11078
  %t11079 = getelementptr i64, ptr %t11064, i64 3
  %t11071 = load i64, ptr %t11079
  %t11080 = getelementptr i64, ptr %t11064, i64 4
  %t11072 = load i64, ptr %t11080
  %t11081 = getelementptr i64, ptr %t11064, i64 5
  %t11073 = load i64, ptr %t11081
  %t11082 = getelementptr i64, ptr %t11064, i64 6
  %t11074 = load i64, ptr %t11082
  %t11083 = getelementptr i64, ptr %t11064, i64 7
  %t11075 = load i64, ptr %t11083
  %t11065 = icmp sgt i64 %t11063, 8
  %t11066 = getelementptr i64, ptr %t11064, i64 8
  %t11067 = select i1 %t11065, ptr %t11066, ptr null
  %t11084 = call fastcc i64%t11059(i64 %t11055, i64 %t11063, i64 %t11068, i64 %t11069, i64 %t11070, i64 %t11071, i64 %t11072, i64 %t11073, i64 %t11074, i64 %t11075, ptr %t11067)
  br label %merge2787
merge2787:
  %t11085 = phi i64 [ %a0, %then2785 ], [ %t11084, %else2786 ]
  %t11086 = call i64 @rt_utf8_to_string(i64 %t11085)
  ret i64 %t11086
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cutf8->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t11087 = call i64 @rt_null_p(i64 2)
  %t11088 = icmp ne i64 %t11087, 1
  br i1 %t11088, label %then2788, label %else2789
then2788:
  br label %merge2790
else2789:
  %t11089 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t11089)
  %t11090 = and i64 %t11089, -8
  %t11091 = inttoptr i64 %t11090 to ptr
  %t11092 = load i64, ptr %t11091
  %t11093 = inttoptr i64 %t11092 to ptr
  %t11094 = call ptr @rt_alloc_words(i64 1)
  %t11095 = getelementptr i64, ptr %t11094, i64 0
  store i64 %a0, ptr %t11095
  %t11096 = call i64 @rt_list_length(i64 2)
  %t11097 = add i64 1, %t11096
  %t11098 = call ptr @rt_apply_argv(i64 1, ptr %t11094, i64 2, i64 8)
  %t11110 = getelementptr i64, ptr %t11098, i64 0
  %t11102 = load i64, ptr %t11110
  %t11111 = getelementptr i64, ptr %t11098, i64 1
  %t11103 = load i64, ptr %t11111
  %t11112 = getelementptr i64, ptr %t11098, i64 2
  %t11104 = load i64, ptr %t11112
  %t11113 = getelementptr i64, ptr %t11098, i64 3
  %t11105 = load i64, ptr %t11113
  %t11114 = getelementptr i64, ptr %t11098, i64 4
  %t11106 = load i64, ptr %t11114
  %t11115 = getelementptr i64, ptr %t11098, i64 5
  %t11107 = load i64, ptr %t11115
  %t11116 = getelementptr i64, ptr %t11098, i64 6
  %t11108 = load i64, ptr %t11116
  %t11117 = getelementptr i64, ptr %t11098, i64 7
  %t11109 = load i64, ptr %t11117
  %t11099 = icmp sgt i64 %t11097, 8
  %t11100 = getelementptr i64, ptr %t11098, i64 8
  %t11101 = select i1 %t11099, ptr %t11100, ptr null
  %t11118 = call fastcc i64%t11093(i64 %t11089, i64 %t11097, i64 %t11102, i64 %t11103, i64 %t11104, i64 %t11105, i64 %t11106, i64 %t11107, i64 %t11108, i64 %t11109, ptr %t11101)
  br label %merge2790
merge2790:
  %t11119 = phi i64 [ %a0, %then2788 ], [ %t11118, %else2789 ]
  %t11120 = call i64 @rt_utf8_to_string(i64 %t11119)
  ret i64 %t11120
}

define fastcc i64 @"scheme.base:code:current-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t11127 = icmp sge i64 %argc, 0
  br i1 %t11127, label %argok2792, label %arityerr2791
arityerr2791:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.713)
  unreachable
argok2792:
  %t11128 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t11128
  %t11129 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t11129
  %t11130 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t11130
  %t11131 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t11131
  %t11132 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t11132
  %t11133 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t11133
  %t11134 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t11134
  %t11135 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t11135
  %t11136 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t11137 = call i64 @rt_null_p(i64 %t11136)
  %t11138 = icmp ne i64 %t11137, 1
  br i1 %t11138, label %then2793, label %else2794
then2793:
  %t11139 = load i64, ptr @"scheme.base:%stdout-port"
  %t11140 = call i64 @rt_not(i64 %t11139)
  %t11141 = icmp ne i64 %t11140, 1
  br i1 %t11141, label %then2795, label %else2796
then2795:
  %t11142 = load i64, ptr @"emit.internal:%make-port"
  %t11143 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t11142, i64 6, i64 0, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t11144 = call i64 @rt_root_slot(ptr @"scheme.base:%stdout-port", i64 %t11143)
  store i64 %t11144, ptr @"scheme.base:%stdout-port"
  %t11145 = call i64 @rt_set_current_output(i64 0)
  br label %merge2797
else2796:
  br label %merge2797
merge2797:
  %t11146 = phi i64 [ %t11145, %then2795 ], [ 17, %else2796 ]
  %t11147 = load i64, ptr @"scheme.base:%stdout-port"
  ret i64 %t11147
else2794:
  %t11148 = call i64 @rt_car(i64 %t11136)
  %t11149 = call i64 @rt_root_slot(ptr @"scheme.base:%stdout-port", i64 %t11148)
  store i64 %t11149, ptr @"scheme.base:%stdout-port"
  %t11150 = call i64 @rt_record_ref(i64 %t11148, i64 0)
  %t11151 = call i64 @rt_set_current_output(i64 %t11150)
  %t11152 = icmp ne i64 1, 1
  br i1 %t11152, label %then2798, label %else2799
then2798:
  ret i64 1
else2799:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t11153 = call i64 @rt_null_p(i64 2)
  %t11154 = icmp ne i64 %t11153, 1
  br i1 %t11154, label %then2800, label %else2801
then2800:
  %t11155 = load i64, ptr @"scheme.base:%stdout-port"
  %t11156 = call i64 @rt_not(i64 %t11155)
  %t11157 = icmp ne i64 %t11156, 1
  br i1 %t11157, label %then2802, label %else2803
then2802:
  %t11158 = load i64, ptr @"emit.internal:%make-port"
  %t11159 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t11158, i64 6, i64 0, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t11160 = call i64 @rt_root_slot(ptr @"scheme.base:%stdout-port", i64 %t11159)
  store i64 %t11160, ptr @"scheme.base:%stdout-port"
  %t11161 = call i64 @rt_set_current_output(i64 0)
  br label %merge2804
else2803:
  br label %merge2804
merge2804:
  %t11162 = phi i64 [ %t11161, %then2802 ], [ 17, %else2803 ]
  %t11163 = load i64, ptr @"scheme.base:%stdout-port"
  ret i64 %t11163
else2801:
  %t11164 = call i64 @rt_car(i64 2)
  %t11165 = call i64 @rt_root_slot(ptr @"scheme.base:%stdout-port", i64 %t11164)
  store i64 %t11165, ptr @"scheme.base:%stdout-port"
  %t11166 = call i64 @rt_record_ref(i64 %t11164, i64 0)
  %t11167 = call i64 @rt_set_current_output(i64 %t11166)
  %t11168 = icmp ne i64 1, 1
  br i1 %t11168, label %then2805, label %else2806
then2805:
  ret i64 1
else2806:
  ret i64 17
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$ccurrent-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t11169 = icmp ne i64 1, 1
  br i1 %t11169, label %then2807, label %else2808
then2807:
  %t11170 = load i64, ptr @"scheme.base:%stdout-port"
  %t11171 = call i64 @rt_not(i64 %t11170)
  %t11172 = icmp ne i64 %t11171, 1
  br i1 %t11172, label %then2809, label %else2810
then2809:
  %t11173 = load i64, ptr @"emit.internal:%make-port"
  %t11174 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t11173, i64 6, i64 0, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t11175 = call i64 @rt_root_slot(ptr @"scheme.base:%stdout-port", i64 %t11174)
  store i64 %t11175, ptr @"scheme.base:%stdout-port"
  %t11176 = call i64 @rt_set_current_output(i64 0)
  br label %merge2811
else2810:
  br label %merge2811
merge2811:
  %t11177 = phi i64 [ %t11176, %then2809 ], [ 17, %else2810 ]
  %t11178 = load i64, ptr @"scheme.base:%stdout-port"
  ret i64 %t11178
else2808:
  %t11179 = call i64 @rt_root_slot(ptr @"scheme.base:%stdout-port", i64 %a0)
  store i64 %t11179, ptr @"scheme.base:%stdout-port"
  %t11180 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t11181 = call i64 @rt_set_current_output(i64 %t11180)
  %t11182 = icmp ne i64 1, 1
  br i1 %t11182, label %then2812, label %else2813
then2812:
  ret i64 1
else2813:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:current-error-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t11186 = icmp sge i64 %argc, 0
  br i1 %t11186, label %argok2815, label %arityerr2814
arityerr2814:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.715)
  unreachable
argok2815:
  %t11187 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t11187
  %t11188 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t11188
  %t11189 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t11189
  %t11190 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t11190
  %t11191 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t11191
  %t11192 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t11192
  %t11193 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t11193
  %t11194 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t11194
  %t11195 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t11196 = call i64 @rt_null_p(i64 %t11195)
  %t11197 = icmp ne i64 %t11196, 1
  br i1 %t11197, label %then2816, label %else2817
then2816:
  %t11198 = load i64, ptr @"scheme.base:%stderr-port"
  %t11199 = call i64 @rt_not(i64 %t11198)
  %t11200 = icmp ne i64 %t11199, 1
  br i1 %t11200, label %then2818, label %else2819
then2818:
  %t11201 = load i64, ptr @"emit.internal:%make-port"
  %t11202 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t11201, i64 6, i64 8, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t11203 = call i64 @rt_root_slot(ptr @"scheme.base:%stderr-port", i64 %t11202)
  store i64 %t11203, ptr @"scheme.base:%stderr-port"
  br label %merge2820
else2819:
  br label %merge2820
merge2820:
  %t11204 = phi i64 [ 17, %then2818 ], [ 17, %else2819 ]
  %t11205 = load i64, ptr @"scheme.base:%stderr-port"
  ret i64 %t11205
else2817:
  %t11206 = call i64 @rt_car(i64 %t11195)
  %t11207 = call i64 @rt_root_slot(ptr @"scheme.base:%stderr-port", i64 %t11206)
  store i64 %t11207, ptr @"scheme.base:%stderr-port"
  %t11208 = icmp ne i64 1, 1
  br i1 %t11208, label %then2821, label %else2822
then2821:
  ret i64 1
else2822:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-error-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t11209 = call i64 @rt_null_p(i64 2)
  %t11210 = icmp ne i64 %t11209, 1
  br i1 %t11210, label %then2823, label %else2824
then2823:
  %t11211 = load i64, ptr @"scheme.base:%stderr-port"
  %t11212 = call i64 @rt_not(i64 %t11211)
  %t11213 = icmp ne i64 %t11212, 1
  br i1 %t11213, label %then2825, label %else2826
then2825:
  %t11214 = load i64, ptr @"emit.internal:%make-port"
  %t11215 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t11214, i64 6, i64 8, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t11216 = call i64 @rt_root_slot(ptr @"scheme.base:%stderr-port", i64 %t11215)
  store i64 %t11216, ptr @"scheme.base:%stderr-port"
  br label %merge2827
else2826:
  br label %merge2827
merge2827:
  %t11217 = phi i64 [ 17, %then2825 ], [ 17, %else2826 ]
  %t11218 = load i64, ptr @"scheme.base:%stderr-port"
  ret i64 %t11218
else2824:
  %t11219 = call i64 @rt_car(i64 2)
  %t11220 = call i64 @rt_root_slot(ptr @"scheme.base:%stderr-port", i64 %t11219)
  store i64 %t11220, ptr @"scheme.base:%stderr-port"
  %t11221 = icmp ne i64 1, 1
  br i1 %t11221, label %then2828, label %else2829
then2828:
  ret i64 1
else2829:
  ret i64 17
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$ccurrent-error-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t11222 = icmp ne i64 1, 1
  br i1 %t11222, label %then2830, label %else2831
then2830:
  %t11223 = load i64, ptr @"scheme.base:%stderr-port"
  %t11224 = call i64 @rt_not(i64 %t11223)
  %t11225 = icmp ne i64 %t11224, 1
  br i1 %t11225, label %then2832, label %else2833
then2832:
  %t11226 = load i64, ptr @"emit.internal:%make-port"
  %t11227 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t11226, i64 6, i64 8, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t11228 = call i64 @rt_root_slot(ptr @"scheme.base:%stderr-port", i64 %t11227)
  store i64 %t11228, ptr @"scheme.base:%stderr-port"
  br label %merge2834
else2833:
  br label %merge2834
merge2834:
  %t11229 = phi i64 [ 17, %then2832 ], [ 17, %else2833 ]
  %t11230 = load i64, ptr @"scheme.base:%stderr-port"
  ret i64 %t11230
else2831:
  %t11231 = call i64 @rt_root_slot(ptr @"scheme.base:%stderr-port", i64 %a0)
  store i64 %t11231, ptr @"scheme.base:%stderr-port"
  %t11232 = icmp ne i64 1, 1
  br i1 %t11232, label %then2835, label %else2836
then2835:
  ret i64 1
else2836:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:current-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t11236 = icmp sge i64 %argc, 0
  br i1 %t11236, label %argok2838, label %arityerr2837
arityerr2837:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.717)
  unreachable
argok2838:
  %t11237 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t11237
  %t11238 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t11238
  %t11239 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t11239
  %t11240 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t11240
  %t11241 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t11241
  %t11242 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t11242
  %t11243 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t11243
  %t11244 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t11244
  %t11245 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t11246 = call i64 @rt_null_p(i64 %t11245)
  %t11247 = icmp ne i64 %t11246, 1
  br i1 %t11247, label %then2839, label %else2840
then2839:
  %t11248 = load i64, ptr @"scheme.base:%stdin-port"
  %t11249 = call i64 @rt_not(i64 %t11248)
  %t11250 = icmp ne i64 %t11249, 1
  br i1 %t11250, label %then2841, label %else2842
then2841:
  %t11251 = ptrtoint ptr @.str.obj.156 to i64
  %t11252 = or i64 %t11251, 7
  %t11253 = load i64, ptr @"emit.internal:%make-port"
  %t11254 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t11253, i64 6, i64 1, i64 257, i64 %t11252, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t11255 = load i64, ptr @"scheme.base:%stdin-source"
  call void @rt_check_callable(i64 %t11255)
  %t11256 = and i64 %t11255, -8
  %t11257 = inttoptr i64 %t11256 to ptr
  %t11258 = load i64, ptr %t11257
  %t11259 = inttoptr i64 %t11258 to ptr
  %t11260 = call fastcc i64%t11259(i64 %t11255, i64 1, i64 %t11254, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t11261 = call i64 @rt_cons(i64 %t11260, i64 1)
  %t11262 = call i64 @rt_record_set(i64 %t11254, i64 32, i64 %t11261)
  %t11263 = call i64 @rt_root_slot(ptr @"scheme.base:%stdin-port", i64 %t11254)
  store i64 %t11263, ptr @"scheme.base:%stdin-port"
  br label %merge2843
else2842:
  br label %merge2843
merge2843:
  %t11264 = phi i64 [ 17, %then2841 ], [ 17, %else2842 ]
  %t11265 = load i64, ptr @"scheme.base:%stdin-port"
  ret i64 %t11265
else2840:
  %t11266 = call i64 @rt_car(i64 %t11245)
  %t11267 = call i64 @rt_root_slot(ptr @"scheme.base:%stdin-port", i64 %t11266)
  store i64 %t11267, ptr @"scheme.base:%stdin-port"
  %t11268 = icmp ne i64 1, 1
  br i1 %t11268, label %then2844, label %else2845
then2844:
  ret i64 1
else2845:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t11269 = call i64 @rt_null_p(i64 2)
  %t11270 = icmp ne i64 %t11269, 1
  br i1 %t11270, label %then2846, label %else2847
then2846:
  %t11271 = load i64, ptr @"scheme.base:%stdin-port"
  %t11272 = call i64 @rt_not(i64 %t11271)
  %t11273 = icmp ne i64 %t11272, 1
  br i1 %t11273, label %then2848, label %else2849
then2848:
  %t11274 = ptrtoint ptr @.str.obj.156 to i64
  %t11275 = or i64 %t11274, 7
  %t11276 = load i64, ptr @"emit.internal:%make-port"
  %t11277 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t11276, i64 6, i64 1, i64 257, i64 %t11275, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t11278 = load i64, ptr @"scheme.base:%stdin-source"
  call void @rt_check_callable(i64 %t11278)
  %t11279 = and i64 %t11278, -8
  %t11280 = inttoptr i64 %t11279 to ptr
  %t11281 = load i64, ptr %t11280
  %t11282 = inttoptr i64 %t11281 to ptr
  %t11283 = call fastcc i64%t11282(i64 %t11278, i64 1, i64 %t11277, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t11284 = call i64 @rt_cons(i64 %t11283, i64 1)
  %t11285 = call i64 @rt_record_set(i64 %t11277, i64 32, i64 %t11284)
  %t11286 = call i64 @rt_root_slot(ptr @"scheme.base:%stdin-port", i64 %t11277)
  store i64 %t11286, ptr @"scheme.base:%stdin-port"
  br label %merge2850
else2849:
  br label %merge2850
merge2850:
  %t11287 = phi i64 [ 17, %then2848 ], [ 17, %else2849 ]
  %t11288 = load i64, ptr @"scheme.base:%stdin-port"
  ret i64 %t11288
else2847:
  %t11289 = call i64 @rt_car(i64 2)
  %t11290 = call i64 @rt_root_slot(ptr @"scheme.base:%stdin-port", i64 %t11289)
  store i64 %t11290, ptr @"scheme.base:%stdin-port"
  %t11291 = icmp ne i64 1, 1
  br i1 %t11291, label %then2851, label %else2852
then2851:
  ret i64 1
else2852:
  ret i64 17
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$ccurrent-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t11292 = icmp ne i64 1, 1
  br i1 %t11292, label %then2853, label %else2854
then2853:
  %t11293 = load i64, ptr @"scheme.base:%stdin-port"
  %t11294 = call i64 @rt_not(i64 %t11293)
  %t11295 = icmp ne i64 %t11294, 1
  br i1 %t11295, label %then2855, label %else2856
then2855:
  %t11296 = ptrtoint ptr @.str.obj.156 to i64
  %t11297 = or i64 %t11296, 7
  %t11298 = load i64, ptr @"emit.internal:%make-port"
  %t11299 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t11298, i64 6, i64 1, i64 257, i64 %t11297, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t11300 = load i64, ptr @"scheme.base:%stdin-source"
  call void @rt_check_callable(i64 %t11300)
  %t11301 = and i64 %t11300, -8
  %t11302 = inttoptr i64 %t11301 to ptr
  %t11303 = load i64, ptr %t11302
  %t11304 = inttoptr i64 %t11303 to ptr
  %t11305 = call fastcc i64%t11304(i64 %t11300, i64 1, i64 %t11299, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t11306 = call i64 @rt_cons(i64 %t11305, i64 1)
  %t11307 = call i64 @rt_record_set(i64 %t11299, i64 32, i64 %t11306)
  %t11308 = call i64 @rt_root_slot(ptr @"scheme.base:%stdin-port", i64 %t11299)
  store i64 %t11308, ptr @"scheme.base:%stdin-port"
  br label %merge2857
else2856:
  br label %merge2857
merge2857:
  %t11309 = phi i64 [ 17, %then2855 ], [ 17, %else2856 ]
  %t11310 = load i64, ptr @"scheme.base:%stdin-port"
  ret i64 %t11310
else2854:
  %t11311 = call i64 @rt_root_slot(ptr @"scheme.base:%stdin-port", i64 %a0)
  store i64 %t11311, ptr @"scheme.base:%stdin-port"
  %t11312 = icmp ne i64 1, 1
  br i1 %t11312, label %then2858, label %else2859
then2858:
  ret i64 1
else2859:
  ret i64 17
}

define fastcc i64 @"scheme.base:code_1513"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t11316 = icmp eq i64 %argc, 0
  br i1 %t11316, label %argok2861, label %arityerr2860
arityerr2860:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok2861:
  %t11317 = icmp ne i64 1, 1
  br i1 %t11317, label %then2862, label %else2863
then2862:
  ret i64 1
else2863:
  ret i64 17
}

define fastcc i64 @"scheme.base:code_1515"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t11318 = icmp eq i64 %argc, 0
  br i1 %t11318, label %argok2865, label %arityerr2864
arityerr2864:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok2865:
  %t11319 = and i64 %self, -8
  %t11320 = inttoptr i64 %t11319 to ptr
  %t11321 = getelementptr i64, ptr %t11320, i64 2
  %t11322 = load i64, ptr %t11321
  %t11323 = and i64 %self, -8
  %t11324 = inttoptr i64 %t11323 to ptr
  %t11325 = getelementptr i64, ptr %t11324, i64 1
  %t11326 = load i64, ptr %t11325
  call void @rt_check_callable(i64 %t11326)
  %t11327 = and i64 %t11326, -8
  %t11328 = inttoptr i64 %t11327 to ptr
  %t11329 = load i64, ptr %t11328
  %t11330 = inttoptr i64 %t11329 to ptr
  %t11331 = musttail call fastcc i64 %t11330(i64 %t11326, i64 1, i64 %t11322, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t11331
}

define fastcc i64 @"scheme.base:code_1517"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t11332 = icmp eq i64 %argc, 0
  br i1 %t11332, label %argok2867, label %arityerr2866
arityerr2866:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok2867:
  %t11333 = and i64 %self, -8
  %t11334 = inttoptr i64 %t11333 to ptr
  %t11335 = getelementptr i64, ptr %t11334, i64 1
  %t11336 = load i64, ptr %t11335
  %t11337 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t11337)
  %t11338 = and i64 %t11337, -8
  %t11339 = inttoptr i64 %t11338 to ptr
  %t11340 = load i64, ptr %t11339
  %t11341 = inttoptr i64 %t11340 to ptr
  %t11342 = musttail call fastcc i64 %t11341(i64 %t11337, i64 1, i64 %t11336, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t11342
}

define fastcc i64 @"scheme.base:code:call-with-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t11343 = icmp eq i64 %argc, 2
  br i1 %t11343, label %argok2869, label %arityerr2868
arityerr2868:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.719)
  unreachable
argok2869:
  %t11344 = ptrtoint ptr @"clo.scheme.base:code_1513" to i64
  %t11345 = or i64 %t11344, 4
  %t11346 = call ptr @rt_alloc_words(i64 3)
  %t11347 = ptrtoint ptr %t11346 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1515" to i64), ptr %t11346
  %t11348 = getelementptr i64, ptr %t11346, i64 1
  store i64 %a1, ptr %t11348
  %t11349 = getelementptr i64, ptr %t11346, i64 2
  store i64 %a0, ptr %t11349
  %t11350 = or i64 %t11347, 4
  %t11351 = call ptr @rt_alloc_words(i64 2)
  %t11352 = ptrtoint ptr %t11351 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1517" to i64), ptr %t11351
  %t11353 = getelementptr i64, ptr %t11351, i64 1
  store i64 %a0, ptr %t11353
  %t11354 = or i64 %t11352, 4
  %t11355 = load i64, ptr @"emit.internal:dynamic-wind"
  %t11356 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t11355, i64 3, i64 %t11345, i64 %t11350, i64 %t11354, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t11356
}

define i64 @"scheme.base:__init_1"() {
entry:
  %t11 = ptrtoint ptr @"clo.scheme.base:code:list" to i64
  %t12 = or i64 %t11, 4
  %t13 = call i64 @rt_root_slot(ptr @"scheme.base:list", i64 %t12)
  store i64 %t13, ptr @"scheme.base:list"
  ret i64 17
}

define i64 @"scheme.base:__init_2"() {
entry:
  %t17 = ptrtoint ptr @"clo.scheme.base:code:caar" to i64
  %t18 = or i64 %t17, 4
  %t19 = call i64 @rt_root_slot(ptr @"scheme.base:caar", i64 %t18)
  store i64 %t19, ptr @"scheme.base:caar"
  ret i64 17
}

define i64 @"scheme.base:__init_3"() {
entry:
  %t23 = ptrtoint ptr @"clo.scheme.base:code:cadr" to i64
  %t24 = or i64 %t23, 4
  %t25 = call i64 @rt_root_slot(ptr @"scheme.base:cadr", i64 %t24)
  store i64 %t25, ptr @"scheme.base:cadr"
  ret i64 17
}

define i64 @"scheme.base:__init_4"() {
entry:
  %t29 = ptrtoint ptr @"clo.scheme.base:code:cdar" to i64
  %t30 = or i64 %t29, 4
  %t31 = call i64 @rt_root_slot(ptr @"scheme.base:cdar", i64 %t30)
  store i64 %t31, ptr @"scheme.base:cdar"
  ret i64 17
}

define i64 @"scheme.base:__init_5"() {
entry:
  %t35 = ptrtoint ptr @"clo.scheme.base:code:cddr" to i64
  %t36 = or i64 %t35, 4
  %t37 = call i64 @rt_root_slot(ptr @"scheme.base:cddr", i64 %t36)
  store i64 %t37, ptr @"scheme.base:cddr"
  ret i64 17
}

define i64 @"scheme.base:__init_6"() {
entry:
  %t91 = ptrtoint ptr @"clo.scheme.base:code:length" to i64
  %t92 = or i64 %t91, 4
  %t93 = call i64 @rt_root_slot(ptr @"scheme.base:length", i64 %t92)
  store i64 %t93, ptr @"scheme.base:length"
  ret i64 17
}

define i64 @"scheme.base:__init_7"() {
entry:
  %t105 = ptrtoint ptr @"clo.scheme.base:code:reverse" to i64
  %t106 = or i64 %t105, 4
  %t107 = call i64 @rt_root_slot(ptr @"scheme.base:reverse", i64 %t106)
  store i64 %t107, ptr @"scheme.base:reverse"
  ret i64 17
}

define i64 @"scheme.base:__init_8"() {
entry:
  %t137 = ptrtoint ptr @"clo.scheme.base:code:%append2" to i64
  %t138 = or i64 %t137, 4
  %t139 = call i64 @rt_root_slot(ptr @"scheme.base:%append2", i64 %t138)
  store i64 %t139, ptr @"scheme.base:%append2"
  ret i64 17
}

define i64 @"scheme.base:__init_9"() {
entry:
  %t188 = ptrtoint ptr @"clo.scheme.base:code:append" to i64
  %t189 = or i64 %t188, 4
  %t190 = call i64 @rt_root_slot(ptr @"scheme.base:append", i64 %t189)
  store i64 %t190, ptr @"scheme.base:append"
  ret i64 17
}

define i64 @"scheme.base:__init_10"() {
entry:
  %t208 = ptrtoint ptr @"clo.scheme.base:code:%map1" to i64
  %t209 = or i64 %t208, 4
  %t210 = call i64 @rt_root_slot(ptr @"scheme.base:%map1", i64 %t209)
  store i64 %t210, ptr @"scheme.base:%map1"
  ret i64 17
}

define i64 @"scheme.base:__init_11"() {
entry:
  %t224 = ptrtoint ptr @"clo.scheme.base:code:%any-null?" to i64
  %t225 = or i64 %t224, 4
  %t226 = call i64 @rt_root_slot(ptr @"scheme.base:%any-null?", i64 %t225)
  store i64 %t226, ptr @"scheme.base:%any-null?"
  ret i64 17
}

define i64 @"scheme.base:__init_12"() {
entry:
  %t289 = ptrtoint ptr @"clo.scheme.base:code:%mapn" to i64
  %t290 = or i64 %t289, 4
  %t291 = call i64 @rt_root_slot(ptr @"scheme.base:%mapn", i64 %t290)
  store i64 %t291, ptr @"scheme.base:%mapn"
  ret i64 17
}

define i64 @"scheme.base:__init_13"() {
entry:
  %t332 = ptrtoint ptr @"clo.scheme.base:code:map" to i64
  %t333 = or i64 %t332, 4
  %t334 = call i64 @rt_root_slot(ptr @"scheme.base:map", i64 %t333)
  store i64 %t334, ptr @"scheme.base:map"
  ret i64 17
}

define i64 @"scheme.base:__init_14"() {
entry:
  %t348 = ptrtoint ptr @"clo.scheme.base:code:memq" to i64
  %t349 = or i64 %t348, 4
  %t350 = call i64 @rt_root_slot(ptr @"scheme.base:memq", i64 %t349)
  store i64 %t350, ptr @"scheme.base:memq"
  ret i64 17
}

define i64 @"scheme.base:__init_15"() {
entry:
  %t364 = ptrtoint ptr @"clo.scheme.base:code:memv" to i64
  %t365 = or i64 %t364, 4
  %t366 = call i64 @rt_root_slot(ptr @"scheme.base:memv", i64 %t365)
  store i64 %t366, ptr @"scheme.base:memv"
  ret i64 17
}

define i64 @"scheme.base:__init_16"() {
entry:
  %t382 = ptrtoint ptr @"clo.scheme.base:code:assq" to i64
  %t383 = or i64 %t382, 4
  %t384 = call i64 @rt_root_slot(ptr @"scheme.base:assq", i64 %t383)
  store i64 %t384, ptr @"scheme.base:assq"
  ret i64 17
}

define i64 @"scheme.base:__init_17"() {
entry:
  %t456 = ptrtoint ptr @"clo.scheme.base:code:member" to i64
  %t457 = or i64 %t456, 4
  %t458 = call i64 @rt_root_slot(ptr @"scheme.base:member", i64 %t457)
  store i64 %t458, ptr @"scheme.base:member"
  ret i64 17
}

define i64 @"scheme.base:__init_18"() {
entry:
  %t476 = ptrtoint ptr @"clo.scheme.base:code:member-by" to i64
  %t477 = or i64 %t476, 4
  %t478 = call i64 @rt_root_slot(ptr @"scheme.base:member-by", i64 %t477)
  store i64 %t478, ptr @"scheme.base:member-by"
  ret i64 17
}

define i64 @"scheme.base:__init_19"() {
entry:
  %t556 = ptrtoint ptr @"clo.scheme.base:code:assoc" to i64
  %t557 = or i64 %t556, 4
  %t558 = call i64 @rt_root_slot(ptr @"scheme.base:assoc", i64 %t557)
  store i64 %t558, ptr @"scheme.base:assoc"
  ret i64 17
}

define i64 @"scheme.base:__init_20"() {
entry:
  %t578 = ptrtoint ptr @"clo.scheme.base:code:assoc-by" to i64
  %t579 = or i64 %t578, 4
  %t580 = call i64 @rt_root_slot(ptr @"scheme.base:assoc-by", i64 %t579)
  store i64 %t580, ptr @"scheme.base:assoc-by"
  ret i64 17
}

define i64 @"scheme.base:__init_21"() {
entry:
  %t598 = ptrtoint ptr @"clo.scheme.base:code:%for-each1" to i64
  %t599 = or i64 %t598, 4
  %t600 = call i64 @rt_root_slot(ptr @"scheme.base:%for-each1", i64 %t599)
  store i64 %t600, ptr @"scheme.base:%for-each1"
  ret i64 17
}

define i64 @"scheme.base:__init_22"() {
entry:
  %t663 = ptrtoint ptr @"clo.scheme.base:code:%for-eachn" to i64
  %t664 = or i64 %t663, 4
  %t665 = call i64 @rt_root_slot(ptr @"scheme.base:%for-eachn", i64 %t664)
  store i64 %t665, ptr @"scheme.base:%for-eachn"
  ret i64 17
}

define i64 @"scheme.base:__init_23"() {
entry:
  %t706 = ptrtoint ptr @"clo.scheme.base:code:for-each" to i64
  %t707 = or i64 %t706, 4
  %t708 = call i64 @rt_root_slot(ptr @"scheme.base:for-each", i64 %t707)
  store i64 %t708, ptr @"scheme.base:for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_24"() {
entry:
  %t730 = ptrtoint ptr @"clo.scheme.base:code:list?" to i64
  %t731 = or i64 %t730, 4
  %t732 = call i64 @rt_root_slot(ptr @"scheme.base:list?", i64 %t731)
  store i64 %t732, ptr @"scheme.base:list?"
  ret i64 17
}

define i64 @"scheme.base:__init_25"() {
entry:
  %t741 = ptrtoint ptr @"clo.scheme.base:code:zero?" to i64
  %t742 = or i64 %t741, 4
  %t743 = call i64 @rt_root_slot(ptr @"scheme.base:zero?", i64 %t742)
  store i64 %t743, ptr @"scheme.base:zero?"
  ret i64 17
}

define i64 @"scheme.base:__init_26"() {
entry:
  %t767 = ptrtoint ptr @"clo.scheme.base:code:list-tail" to i64
  %t768 = or i64 %t767, 4
  %t769 = call i64 @rt_root_slot(ptr @"scheme.base:list-tail", i64 %t768)
  store i64 %t769, ptr @"scheme.base:list-tail"
  ret i64 17
}

define i64 @"scheme.base:__init_27"() {
entry:
  %t778 = ptrtoint ptr @"clo.scheme.base:code:list-ref" to i64
  %t779 = or i64 %t778, 4
  %t780 = call i64 @rt_root_slot(ptr @"scheme.base:list-ref", i64 %t779)
  store i64 %t780, ptr @"scheme.base:list-ref"
  ret i64 17
}

define i64 @"scheme.base:__init_28"() {
entry:
  %t789 = ptrtoint ptr @"clo.scheme.base:code:list-set!" to i64
  %t790 = or i64 %t789, 4
  %t791 = call i64 @rt_root_slot(ptr @"scheme.base:list-set!", i64 %t790)
  store i64 %t791, ptr @"scheme.base:list-set!"
  ret i64 17
}

define i64 @"scheme.base:__init_29"() {
entry:
  %t852 = ptrtoint ptr @"clo.scheme.base:code:make-list" to i64
  %t853 = or i64 %t852, 4
  %t854 = call i64 @rt_root_slot(ptr @"scheme.base:make-list", i64 %t853)
  store i64 %t854, ptr @"scheme.base:make-list"
  ret i64 17
}

define i64 @"scheme.base:__init_30"() {
entry:
  %t877 = ptrtoint ptr @"clo.scheme.base:code:%minmax-fold" to i64
  %t878 = or i64 %t877, 4
  %t879 = call i64 @rt_root_slot(ptr @"scheme.base:%minmax-fold", i64 %t878)
  store i64 %t879, ptr @"scheme.base:%minmax-fold"
  ret i64 17
}

define i64 @"scheme.base:__init_31"() {
entry:
  %t888 = ptrtoint ptr @"clo.scheme.base:code:%minmax" to i64
  %t889 = or i64 %t888, 4
  %t890 = call i64 @rt_root_slot(ptr @"scheme.base:%minmax", i64 %t889)
  store i64 %t890, ptr @"scheme.base:%minmax"
  ret i64 17
}

define i64 @"scheme.base:__init_32"() {
entry:
  %t926 = ptrtoint ptr @"clo.scheme.base:code:max" to i64
  %t927 = or i64 %t926, 4
  %t928 = call i64 @rt_root_slot(ptr @"scheme.base:max", i64 %t927)
  store i64 %t928, ptr @"scheme.base:max"
  ret i64 17
}

define i64 @"scheme.base:__init_33"() {
entry:
  %t964 = ptrtoint ptr @"clo.scheme.base:code:min" to i64
  %t965 = or i64 %t964, 4
  %t966 = call i64 @rt_root_slot(ptr @"scheme.base:min", i64 %t965)
  store i64 %t966, ptr @"scheme.base:min"
  ret i64 17
}

define i64 @"scheme.base:__init_34"() {
entry:
  %t969 = ptrtoint ptr @"clo.scheme.base:code:complex?" to i64
  %t970 = or i64 %t969, 4
  %t971 = call i64 @rt_root_slot(ptr @"scheme.base:complex?", i64 %t970)
  store i64 %t971, ptr @"scheme.base:complex?"
  ret i64 17
}

define i64 @"scheme.base:__init_35"() {
entry:
  %t976 = ptrtoint ptr @"clo.scheme.base:code:exact-integer?" to i64
  %t977 = or i64 %t976, 4
  %t978 = call i64 @rt_root_slot(ptr @"scheme.base:exact-integer?", i64 %t977)
  store i64 %t978, ptr @"scheme.base:exact-integer?"
  ret i64 17
}

define i64 @"scheme.base:__init_36"() {
entry:
  %t983 = ptrtoint ptr @"clo.scheme.base:code:rational?" to i64
  %t984 = or i64 %t983, 4
  %t985 = call i64 @rt_root_slot(ptr @"scheme.base:rational?", i64 %t984)
  store i64 %t985, ptr @"scheme.base:rational?"
  ret i64 17
}

define i64 @"scheme.base:__init_37"() {
entry:
  %t994 = ptrtoint ptr @"clo.scheme.base:code:positive?" to i64
  %t995 = or i64 %t994, 4
  %t996 = call i64 @rt_root_slot(ptr @"scheme.base:positive?", i64 %t995)
  store i64 %t996, ptr @"scheme.base:positive?"
  ret i64 17
}

define i64 @"scheme.base:__init_38"() {
entry:
  %t1005 = ptrtoint ptr @"clo.scheme.base:code:negative?" to i64
  %t1006 = or i64 %t1005, 4
  %t1007 = call i64 @rt_root_slot(ptr @"scheme.base:negative?", i64 %t1006)
  store i64 %t1007, ptr @"scheme.base:negative?"
  ret i64 17
}

define i64 @"scheme.base:__init_39"() {
entry:
  %t1017 = ptrtoint ptr @"clo.scheme.base:code:even?" to i64
  %t1018 = or i64 %t1017, 4
  %t1019 = call i64 @rt_root_slot(ptr @"scheme.base:even?", i64 %t1018)
  store i64 %t1019, ptr @"scheme.base:even?"
  ret i64 17
}

define i64 @"scheme.base:__init_40"() {
entry:
  %t1030 = ptrtoint ptr @"clo.scheme.base:code:odd?" to i64
  %t1031 = or i64 %t1030, 4
  %t1032 = call i64 @rt_root_slot(ptr @"scheme.base:odd?", i64 %t1031)
  store i64 %t1032, ptr @"scheme.base:odd?"
  ret i64 17
}

define i64 @"scheme.base:__init_41"() {
entry:
  %t1050 = ptrtoint ptr @"clo.scheme.base:code:abs" to i64
  %t1051 = or i64 %t1050, 4
  %t1052 = call i64 @rt_root_slot(ptr @"scheme.base:abs", i64 %t1051)
  store i64 %t1052, ptr @"scheme.base:abs"
  ret i64 17
}

define i64 @"scheme.base:__init_42"() {
entry:
  %t1063 = ptrtoint ptr @"clo.scheme.base:code:square" to i64
  %t1064 = or i64 %t1063, 4
  %t1065 = call i64 @rt_root_slot(ptr @"scheme.base:square", i64 %t1064)
  store i64 %t1065, ptr @"scheme.base:square"
  ret i64 17
}

define i64 @"scheme.base:__init_43"() {
entry:
  %t1082 = ptrtoint ptr @"clo.scheme.base:code:%gcd2" to i64
  %t1083 = or i64 %t1082, 4
  %t1084 = call i64 @rt_root_slot(ptr @"scheme.base:%gcd2", i64 %t1083)
  store i64 %t1084, ptr @"scheme.base:%gcd2"
  ret i64 17
}

define i64 @"scheme.base:__init_44"() {
entry:
  %t1114 = ptrtoint ptr @"clo.scheme.base:code:%gcd-fold" to i64
  %t1115 = or i64 %t1114, 4
  %t1116 = call i64 @rt_root_slot(ptr @"scheme.base:%gcd-fold", i64 %t1115)
  store i64 %t1116, ptr @"scheme.base:%gcd-fold"
  ret i64 17
}

define i64 @"scheme.base:__init_45"() {
entry:
  %t1158 = ptrtoint ptr @"clo.scheme.base:code:%lcm-fold" to i64
  %t1159 = or i64 %t1158, 4
  %t1160 = call i64 @rt_root_slot(ptr @"scheme.base:%lcm-fold", i64 %t1159)
  store i64 %t1160, ptr @"scheme.base:%lcm-fold"
  ret i64 17
}

define i64 @"scheme.base:__init_46"() {
entry:
  %t1183 = ptrtoint ptr @"clo.scheme.base:code:gcd" to i64
  %t1184 = or i64 %t1183, 4
  %t1185 = call i64 @rt_root_slot(ptr @"scheme.base:gcd", i64 %t1184)
  store i64 %t1185, ptr @"scheme.base:gcd"
  ret i64 17
}

define i64 @"scheme.base:__init_47"() {
entry:
  %t1208 = ptrtoint ptr @"clo.scheme.base:code:lcm" to i64
  %t1209 = or i64 %t1208, 4
  %t1210 = call i64 @rt_root_slot(ptr @"scheme.base:lcm", i64 %t1209)
  store i64 %t1210, ptr @"scheme.base:lcm"
  ret i64 17
}

define i64 @"scheme.base:__init_48"() {
entry:
  %t1261 = ptrtoint ptr @"clo.scheme.base:code:%expt-exact" to i64
  %t1262 = or i64 %t1261, 4
  %t1263 = call i64 @rt_root_slot(ptr @"scheme.base:%expt-exact", i64 %t1262)
  store i64 %t1263, ptr @"scheme.base:%expt-exact"
  ret i64 17
}

define i64 @"scheme.base:__init_49"() {
entry:
  %t1293 = ptrtoint ptr @"clo.scheme.base:code:expt" to i64
  %t1294 = or i64 %t1293, 4
  %t1295 = call i64 @rt_root_slot(ptr @"scheme.base:expt", i64 %t1294)
  store i64 %t1295, ptr @"scheme.base:expt"
  ret i64 17
}

define i64 @"scheme.base:__init_50"() {
entry:
  %t1321 = ptrtoint ptr @"clo.scheme.base:code:%isqrt-loop" to i64
  %t1322 = or i64 %t1321, 4
  %t1323 = call i64 @rt_root_slot(ptr @"scheme.base:%isqrt-loop", i64 %t1322)
  store i64 %t1323, ptr @"scheme.base:%isqrt-loop"
  ret i64 17
}

define i64 @"scheme.base:__init_51"() {
entry:
  %t1339 = ptrtoint ptr @"clo.scheme.base:code:%isqrt" to i64
  %t1340 = or i64 %t1339, 4
  %t1341 = call i64 @rt_root_slot(ptr @"scheme.base:%isqrt", i64 %t1340)
  store i64 %t1341, ptr @"scheme.base:%isqrt"
  ret i64 17
}

define i64 @"scheme.base:__init_52"() {
entry:
  %t1405 = ptrtoint ptr @"clo.scheme.base:code:exact-integer-sqrt" to i64
  %t1406 = or i64 %t1405, 4
  %t1407 = call i64 @rt_root_slot(ptr @"scheme.base:exact-integer-sqrt", i64 %t1406)
  store i64 %t1407, ptr @"scheme.base:exact-integer-sqrt"
  ret i64 17
}

define i64 @"scheme.base:__init_53"() {
entry:
  %t1412 = ptrtoint ptr @"clo.scheme.base:code:floor" to i64
  %t1413 = or i64 %t1412, 4
  %t1414 = call i64 @rt_root_slot(ptr @"scheme.base:floor", i64 %t1413)
  store i64 %t1414, ptr @"scheme.base:floor"
  ret i64 17
}

define i64 @"scheme.base:__init_54"() {
entry:
  %t1419 = ptrtoint ptr @"clo.scheme.base:code:ceiling" to i64
  %t1420 = or i64 %t1419, 4
  %t1421 = call i64 @rt_root_slot(ptr @"scheme.base:ceiling", i64 %t1420)
  store i64 %t1421, ptr @"scheme.base:ceiling"
  ret i64 17
}

define i64 @"scheme.base:__init_55"() {
entry:
  %t1426 = ptrtoint ptr @"clo.scheme.base:code:truncate" to i64
  %t1427 = or i64 %t1426, 4
  %t1428 = call i64 @rt_root_slot(ptr @"scheme.base:truncate", i64 %t1427)
  store i64 %t1428, ptr @"scheme.base:truncate"
  ret i64 17
}

define i64 @"scheme.base:__init_56"() {
entry:
  %t1433 = ptrtoint ptr @"clo.scheme.base:code:round" to i64
  %t1434 = or i64 %t1433, 4
  %t1435 = call i64 @rt_root_slot(ptr @"scheme.base:round", i64 %t1434)
  store i64 %t1435, ptr @"scheme.base:round"
  ret i64 17
}

define i64 @"scheme.base:__init_57"() {
entry:
  %t1438 = ptrtoint ptr @"clo.scheme.base:code:truncate-quotient" to i64
  %t1439 = or i64 %t1438, 4
  %t1440 = call i64 @rt_root_slot(ptr @"scheme.base:truncate-quotient", i64 %t1439)
  store i64 %t1440, ptr @"scheme.base:truncate-quotient"
  ret i64 17
}

define i64 @"scheme.base:__init_58"() {
entry:
  %t1443 = ptrtoint ptr @"clo.scheme.base:code:truncate-remainder" to i64
  %t1444 = or i64 %t1443, 4
  %t1445 = call i64 @rt_root_slot(ptr @"scheme.base:truncate-remainder", i64 %t1444)
  store i64 %t1445, ptr @"scheme.base:truncate-remainder"
  ret i64 17
}

define i64 @"scheme.base:__init_59"() {
entry:
  %t1448 = ptrtoint ptr @"clo.scheme.base:code:floor-remainder" to i64
  %t1449 = or i64 %t1448, 4
  %t1450 = call i64 @rt_root_slot(ptr @"scheme.base:floor-remainder", i64 %t1449)
  store i64 %t1450, ptr @"scheme.base:floor-remainder"
  ret i64 17
}

define i64 @"scheme.base:__init_60"() {
entry:
  %t1462 = ptrtoint ptr @"clo.scheme.base:code:floor-quotient" to i64
  %t1463 = or i64 %t1462, 4
  %t1464 = call i64 @rt_root_slot(ptr @"scheme.base:floor-quotient", i64 %t1463)
  store i64 %t1464, ptr @"scheme.base:floor-quotient"
  ret i64 17
}

define i64 @"scheme.base:__init_61"() {
entry:
  %t1474 = ptrtoint ptr @"clo.scheme.base:code:truncate/" to i64
  %t1475 = or i64 %t1474, 4
  %t1476 = call i64 @rt_root_slot(ptr @"scheme.base:truncate/", i64 %t1475)
  store i64 %t1476, ptr @"scheme.base:truncate/"
  ret i64 17
}

define i64 @"scheme.base:__init_62"() {
entry:
  %t1491 = ptrtoint ptr @"clo.scheme.base:code:floor/" to i64
  %t1492 = or i64 %t1491, 4
  %t1493 = call i64 @rt_root_slot(ptr @"scheme.base:floor/", i64 %t1492)
  store i64 %t1493, ptr @"scheme.base:floor/"
  ret i64 17
}

define i64 @"scheme.base:__init_63"() {
entry:
  %t1505 = ptrtoint ptr @"clo.scheme.base:code:numerator" to i64
  %t1506 = or i64 %t1505, 4
  %t1507 = call i64 @rt_root_slot(ptr @"scheme.base:numerator", i64 %t1506)
  store i64 %t1507, ptr @"scheme.base:numerator"
  ret i64 17
}

define i64 @"scheme.base:__init_64"() {
entry:
  %t1523 = ptrtoint ptr @"clo.scheme.base:code:denominator" to i64
  %t1524 = or i64 %t1523, 4
  %t1525 = call i64 @rt_root_slot(ptr @"scheme.base:denominator", i64 %t1524)
  store i64 %t1525, ptr @"scheme.base:denominator"
  ret i64 17
}

define i64 @"scheme.base:__init_65"() {
entry:
  %t1528 = ptrtoint ptr @"clo.scheme.base:code:inexact" to i64
  %t1529 = or i64 %t1528, 4
  %t1530 = call i64 @rt_root_slot(ptr @"scheme.base:inexact", i64 %t1529)
  store i64 %t1530, ptr @"scheme.base:inexact"
  ret i64 17
}

define i64 @"scheme.base:__init_66"() {
entry:
  %t1533 = ptrtoint ptr @"clo.scheme.base:code:exact" to i64
  %t1534 = or i64 %t1533, 4
  %t1535 = call i64 @rt_root_slot(ptr @"scheme.base:exact", i64 %t1534)
  store i64 %t1535, ptr @"scheme.base:exact"
  ret i64 17
}

define i64 @"scheme.base:__init_67"() {
entry:
  %t1548 = ptrtoint ptr @"clo.scheme.base:code:string" to i64
  %t1549 = or i64 %t1548, 4
  %t1550 = call i64 @rt_root_slot(ptr @"scheme.base:string", i64 %t1549)
  store i64 %t1550, ptr @"scheme.base:string"
  ret i64 17
}

define i64 @"scheme.base:__init_68"() {
entry:
  %t1565 = ptrtoint ptr @"clo.scheme.base:code:%str-concat" to i64
  %t1566 = or i64 %t1565, 4
  %t1567 = call i64 @rt_root_slot(ptr @"scheme.base:%str-concat", i64 %t1566)
  store i64 %t1567, ptr @"scheme.base:%str-concat"
  ret i64 17
}

define i64 @"scheme.base:__init_69"() {
entry:
  %t1587 = ptrtoint ptr @"clo.scheme.base:code:chr-cmp" to i64
  %t1588 = or i64 %t1587, 4
  %t1589 = call i64 @rt_root_slot(ptr @"scheme.base:chr-cmp", i64 %t1588)
  store i64 %t1589, ptr @"scheme.base:chr-cmp"
  ret i64 17
}

define i64 @"scheme.base:__init_70"() {
entry:
  %t1624 = ptrtoint ptr @"clo.scheme.base:code:char=?" to i64
  %t1625 = or i64 %t1624, 4
  %t1626 = call i64 @rt_root_slot(ptr @"scheme.base:char=?", i64 %t1625)
  store i64 %t1626, ptr @"scheme.base:char=?"
  ret i64 17
}

define i64 @"scheme.base:__init_71"() {
entry:
  %t1661 = ptrtoint ptr @"clo.scheme.base:code:char<?" to i64
  %t1662 = or i64 %t1661, 4
  %t1663 = call i64 @rt_root_slot(ptr @"scheme.base:char<?", i64 %t1662)
  store i64 %t1663, ptr @"scheme.base:char<?"
  ret i64 17
}

define i64 @"scheme.base:__init_72"() {
entry:
  %t1698 = ptrtoint ptr @"clo.scheme.base:code:char>?" to i64
  %t1699 = or i64 %t1698, 4
  %t1700 = call i64 @rt_root_slot(ptr @"scheme.base:char>?", i64 %t1699)
  store i64 %t1700, ptr @"scheme.base:char>?"
  ret i64 17
}

define i64 @"scheme.base:__init_73"() {
entry:
  %t1743 = ptrtoint ptr @"clo.scheme.base:code:char<=?" to i64
  %t1744 = or i64 %t1743, 4
  %t1745 = call i64 @rt_root_slot(ptr @"scheme.base:char<=?", i64 %t1744)
  store i64 %t1745, ptr @"scheme.base:char<=?"
  ret i64 17
}

define i64 @"scheme.base:__init_74"() {
entry:
  %t1788 = ptrtoint ptr @"clo.scheme.base:code:char>=?" to i64
  %t1789 = or i64 %t1788, 4
  %t1790 = call i64 @rt_root_slot(ptr @"scheme.base:char>=?", i64 %t1789)
  store i64 %t1790, ptr @"scheme.base:char>=?"
  ret i64 17
}

define i64 @"scheme.base:__init_75"() {
entry:
  %t1905 = ptrtoint ptr @"clo.scheme.base:code:string->list" to i64
  %t1906 = or i64 %t1905, 4
  %t1907 = call i64 @rt_root_slot(ptr @"scheme.base:string->list", i64 %t1906)
  store i64 %t1907, ptr @"scheme.base:string->list"
  ret i64 17
}

define i64 @"scheme.base:__init_76"() {
entry:
  %t1915 = ptrtoint ptr @"clo.scheme.base:code:ns-digits" to i64
  %t1916 = or i64 %t1915, 4
  %t1917 = call i64 @rt_root_slot(ptr @"scheme.base:ns-digits", i64 %t1916)
  store i64 %t1917, ptr @"scheme.base:ns-digits"
  ret i64 17
}

define i64 @"scheme.base:__init_77"() {
entry:
  %t1945 = ptrtoint ptr @"clo.scheme.base:code:%ns-digit-char" to i64
  %t1946 = or i64 %t1945, 4
  %t1947 = call i64 @rt_root_slot(ptr @"scheme.base:%ns-digit-char", i64 %t1946)
  store i64 %t1947, ptr @"scheme.base:%ns-digit-char"
  ret i64 17
}

define i64 @"scheme.base:__init_78"() {
entry:
  %t1981 = ptrtoint ptr @"clo.scheme.base:code:ns-digits-radix" to i64
  %t1982 = or i64 %t1981, 4
  %t1983 = call i64 @rt_root_slot(ptr @"scheme.base:ns-digits-radix", i64 %t1982)
  store i64 %t1983, ptr @"scheme.base:ns-digits-radix"
  ret i64 17
}

define i64 @"scheme.base:__init_79"() {
entry:
  %t2016 = ptrtoint ptr @"clo.scheme.base:code:%radix-ok?" to i64
  %t2017 = or i64 %t2016, 4
  %t2018 = call i64 @rt_root_slot(ptr @"scheme.base:%radix-ok?", i64 %t2017)
  store i64 %t2018, ptr @"scheme.base:%radix-ok?"
  ret i64 17
}

define i64 @"scheme.base:__init_80"() {
entry:
  %t2267 = ptrtoint ptr @"clo.scheme.base:code:number->string" to i64
  %t2268 = or i64 %t2267, 4
  %t2269 = call i64 @rt_root_slot(ptr @"scheme.base:number->string", i64 %t2268)
  store i64 %t2269, ptr @"scheme.base:number->string"
  ret i64 17
}

define i64 @"scheme.base:__init_81"() {
entry:
  %t2347 = ptrtoint ptr @"clo.scheme.base:code:string->number" to i64
  %t2348 = or i64 %t2347, 4
  %t2349 = call i64 @rt_root_slot(ptr @"scheme.base:string->number", i64 %t2348)
  store i64 %t2349, ptr @"scheme.base:string->number"
  ret i64 17
}

define i64 @"scheme.base:__init_82"() {
entry:
  %t2374 = ptrtoint ptr @"clo.scheme.base:code:%raise-kinded" to i64
  %t2375 = or i64 %t2374, 4
  %t2376 = call i64 @rt_root_slot(ptr @"scheme.base:%raise-kinded", i64 %t2375)
  store i64 %t2376, ptr @"scheme.base:%raise-kinded"
  ret i64 17
}

define i64 @"scheme.base:__init_83"() {
entry:
  %t2407 = ptrtoint ptr @"clo.scheme.base:code:error" to i64
  %t2408 = or i64 %t2407, 4
  %t2409 = call i64 @rt_root_slot(ptr @"scheme.base:error", i64 %t2408)
  store i64 %t2409, ptr @"scheme.base:error"
  ret i64 17
}

define i64 @"scheme.base:__init_84"() {
entry:
  %t2440 = ptrtoint ptr @"clo.scheme.base:code:%read-error" to i64
  %t2441 = or i64 %t2440, 4
  %t2442 = call i64 @rt_root_slot(ptr @"scheme.base:%read-error", i64 %t2441)
  store i64 %t2442, ptr @"scheme.base:%read-error"
  ret i64 17
}

define i64 @"scheme.base:__init_85"() {
entry:
  %t2451 = ptrtoint ptr @"clo.scheme.base:code_656" to i64
  %t2452 = or i64 %t2451, 4
  %t2453 = call i64 @rt_set_trap_raiser(ptr @__apply0, i64 %t2452)
  %t2454 = call i64 @rt_root_slot(ptr @"scheme.base:*handlers*", i64 2)
  store i64 %t2454, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define i64 @"scheme.base:__init_86"() {
entry:
  %t2610 = ptrtoint ptr @"clo.scheme.base:code:call-with-current-continuation" to i64
  %t2611 = or i64 %t2610, 4
  %t2612 = call i64 @rt_root_slot(ptr @"scheme.base:call-with-current-continuation", i64 %t2611)
  store i64 %t2612, ptr @"scheme.base:call-with-current-continuation"
  ret i64 17
}

define i64 @"scheme.base:__init_87"() {
entry:
  %t2620 = ptrtoint ptr @"clo.scheme.base:code:call/cc" to i64
  %t2621 = or i64 %t2620, 4
  %t2622 = call i64 @rt_root_slot(ptr @"scheme.base:call/cc", i64 %t2621)
  store i64 %t2622, ptr @"scheme.base:call/cc"
  ret i64 17
}

define i64 @"scheme.base:__init_88"() {
entry:
  %t2653 = ptrtoint ptr @"clo.scheme.base:code:with-exception-handler" to i64
  %t2654 = or i64 %t2653, 4
  %t2655 = call i64 @rt_root_slot(ptr @"scheme.base:with-exception-handler", i64 %t2654)
  store i64 %t2655, ptr @"scheme.base:with-exception-handler"
  ret i64 17
}

define i64 @"scheme.base:__init_89"() {
entry:
  %t2685 = ptrtoint ptr @"clo.scheme.base:code:raise" to i64
  %t2686 = or i64 %t2685, 4
  %t2687 = call i64 @rt_root_slot(ptr @"scheme.base:raise", i64 %t2686)
  store i64 %t2687, ptr @"scheme.base:raise"
  ret i64 17
}

define i64 @"scheme.base:__init_90"() {
entry:
  %t2738 = ptrtoint ptr @"clo.scheme.base:code:raise-continuable" to i64
  %t2739 = or i64 %t2738, 4
  %t2740 = call i64 @rt_root_slot(ptr @"scheme.base:raise-continuable", i64 %t2739)
  store i64 %t2740, ptr @"scheme.base:raise-continuable"
  ret i64 17
}

define i64 @"scheme.base:__init_91"() {
entry:
  %t2840 = ptrtoint ptr @"clo.scheme.base:code:features" to i64
  %t2841 = or i64 %t2840, 4
  %t2842 = call i64 @rt_root_slot(ptr @"scheme.base:features", i64 %t2841)
  store i64 %t2842, ptr @"scheme.base:features"
  ret i64 17
}

define i64 @"scheme.base:__init_92"() {
entry:
  %t2845 = ptrtoint ptr @"clo.scheme.base:code:error-object?" to i64
  %t2846 = or i64 %t2845, 4
  %t2847 = call i64 @rt_root_slot(ptr @"scheme.base:error-object?", i64 %t2846)
  store i64 %t2847, ptr @"scheme.base:error-object?"
  ret i64 17
}

define i64 @"scheme.base:__init_93"() {
entry:
  %t2850 = ptrtoint ptr @"clo.scheme.base:code:error-object-message" to i64
  %t2851 = or i64 %t2850, 4
  %t2852 = call i64 @rt_root_slot(ptr @"scheme.base:error-object-message", i64 %t2851)
  store i64 %t2852, ptr @"scheme.base:error-object-message"
  ret i64 17
}

define i64 @"scheme.base:__init_94"() {
entry:
  %t2855 = ptrtoint ptr @"clo.scheme.base:code:error-object-irritants" to i64
  %t2856 = or i64 %t2855, 4
  %t2857 = call i64 @rt_root_slot(ptr @"scheme.base:error-object-irritants", i64 %t2856)
  store i64 %t2857, ptr @"scheme.base:error-object-irritants"
  ret i64 17
}

define i64 @"scheme.base:__init_95"() {
entry:
  %t2867 = ptrtoint ptr @"clo.scheme.base:code:read-error?" to i64
  %t2868 = or i64 %t2867, 4
  %t2869 = call i64 @rt_root_slot(ptr @"scheme.base:read-error?", i64 %t2868)
  store i64 %t2869, ptr @"scheme.base:read-error?"
  ret i64 17
}

define i64 @"scheme.base:__init_96"() {
entry:
  %t2879 = ptrtoint ptr @"clo.scheme.base:code:file-error?" to i64
  %t2880 = or i64 %t2879, 4
  %t2881 = call i64 @rt_root_slot(ptr @"scheme.base:file-error?", i64 %t2880)
  store i64 %t2881, ptr @"scheme.base:file-error?"
  ret i64 17
}

define i64 @"scheme.base:__init_97"() {
entry:
  %t3061 = ptrtoint ptr @"clo.scheme.base:code:make-parameter" to i64
  %t3062 = or i64 %t3061, 4
  %t3063 = call i64 @rt_root_slot(ptr @"scheme.base:make-parameter", i64 %t3062)
  store i64 %t3063, ptr @"scheme.base:make-parameter"
  ret i64 17
}

define i64 @"scheme.base:__init_98"() {
entry:
  %t3137 = ptrtoint ptr @"clo.scheme.base:code:with-parameters" to i64
  %t3138 = or i64 %t3137, 4
  %t3139 = call i64 @rt_root_slot(ptr @"scheme.base:with-parameters", i64 %t3138)
  store i64 %t3139, ptr @"scheme.base:with-parameters"
  ret i64 17
}

define i64 @"scheme.base:__init_99"() {
entry:
  %t3177 = ptrtoint ptr @"clo.scheme.base:code:list->vector" to i64
  %t3178 = or i64 %t3177, 4
  %t3179 = call i64 @rt_root_slot(ptr @"scheme.base:list->vector", i64 %t3178)
  store i64 %t3179, ptr @"scheme.base:list->vector"
  ret i64 17
}

define i64 @"scheme.base:__init_100"() {
entry:
  %t3202 = ptrtoint ptr @"clo.scheme.base:code:vector" to i64
  %t3203 = or i64 %t3202, 4
  %t3204 = call i64 @rt_root_slot(ptr @"scheme.base:vector", i64 %t3203)
  store i64 %t3204, ptr @"scheme.base:vector"
  ret i64 17
}

define i64 @"scheme.base:__init_101"() {
entry:
  %t3219 = ptrtoint ptr @"clo.scheme.base:code:bytevector" to i64
  %t3220 = or i64 %t3219, 4
  %t3221 = call i64 @rt_root_slot(ptr @"scheme.base:bytevector", i64 %t3220)
  store i64 %t3221, ptr @"scheme.base:bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_102"() {
entry:
  %t3226 = ptrtoint ptr @"clo.scheme.base:code:rng-start" to i64
  %t3227 = or i64 %t3226, 4
  %t3228 = call i64 @rt_root_slot(ptr @"scheme.base:rng-start", i64 %t3227)
  store i64 %t3228, ptr @"scheme.base:rng-start"
  ret i64 17
}

define i64 @"scheme.base:__init_103"() {
entry:
  %t3238 = ptrtoint ptr @"clo.scheme.base:code:rng-end" to i64
  %t3239 = or i64 %t3238, 4
  %t3240 = call i64 @rt_root_slot(ptr @"scheme.base:rng-end", i64 %t3239)
  store i64 %t3240, ptr @"scheme.base:rng-end"
  ret i64 17
}

define i64 @"scheme.base:__init_104"() {
entry:
  %t3303 = ptrtoint ptr @"clo.scheme.base:code:rng-check" to i64
  %t3304 = or i64 %t3303, 4
  %t3305 = call i64 @rt_root_slot(ptr @"scheme.base:rng-check", i64 %t3304)
  store i64 %t3305, ptr @"scheme.base:rng-check"
  ret i64 17
}

define i64 @"scheme.base:__init_105"() {
entry:
  %t3324 = ptrtoint ptr @"clo.scheme.base:code:mut-check" to i64
  %t3325 = or i64 %t3324, 4
  %t3326 = call i64 @rt_root_slot(ptr @"scheme.base:mut-check", i64 %t3325)
  store i64 %t3326, ptr @"scheme.base:mut-check"
  ret i64 17
}

define i64 @"scheme.base:__init_106"() {
entry:
  %t3342 = ptrtoint ptr @"clo.scheme.base:code:assv" to i64
  %t3343 = or i64 %t3342, 4
  %t3344 = call i64 @rt_root_slot(ptr @"scheme.base:assv", i64 %t3343)
  store i64 %t3344, ptr @"scheme.base:assv"
  ret i64 17
}

define i64 @"scheme.base:__init_107"() {
entry:
  %t3371 = ptrtoint ptr @"clo.scheme.base:code:list-copy" to i64
  %t3372 = or i64 %t3371, 4
  %t3373 = call i64 @rt_root_slot(ptr @"scheme.base:list-copy", i64 %t3372)
  store i64 %t3373, ptr @"scheme.base:list-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_108"() {
entry:
  %t3398 = ptrtoint ptr @"clo.scheme.base:code:boolean=?" to i64
  %t3399 = or i64 %t3398, 4
  %t3400 = call i64 @rt_root_slot(ptr @"scheme.base:boolean=?", i64 %t3399)
  store i64 %t3400, ptr @"scheme.base:boolean=?"
  ret i64 17
}

define i64 @"scheme.base:__init_109"() {
entry:
  %t3425 = ptrtoint ptr @"clo.scheme.base:code:symbol=?" to i64
  %t3426 = or i64 %t3425, 4
  %t3427 = call i64 @rt_root_slot(ptr @"scheme.base:symbol=?", i64 %t3426)
  store i64 %t3427, ptr @"scheme.base:symbol=?"
  ret i64 17
}

define i64 @"scheme.base:__init_110"() {
entry:
  %t3442 = ptrtoint ptr @"clo.scheme.base:code:eqv-chain?" to i64
  %t3443 = or i64 %t3442, 4
  %t3444 = call i64 @rt_root_slot(ptr @"scheme.base:eqv-chain?", i64 %t3443)
  store i64 %t3444, ptr @"scheme.base:eqv-chain?"
  ret i64 17
}

define i64 @"scheme.base:__init_111"() {
entry:
  %t3544 = ptrtoint ptr @"clo.scheme.base:code:str-cmp" to i64
  %t3545 = or i64 %t3544, 4
  %t3546 = call i64 @rt_root_slot(ptr @"scheme.base:str-cmp", i64 %t3545)
  store i64 %t3546, ptr @"scheme.base:str-cmp"
  ret i64 17
}

define i64 @"scheme.base:__init_112"() {
entry:
  %t3565 = ptrtoint ptr @"clo.scheme.base:code:str-chain?" to i64
  %t3566 = or i64 %t3565, 4
  %t3567 = call i64 @rt_root_slot(ptr @"scheme.base:str-chain?", i64 %t3566)
  store i64 %t3567, ptr @"scheme.base:str-chain?"
  ret i64 17
}

define i64 @"scheme.base:__init_113"() {
entry:
  %t3579 = ptrtoint ptr @"clo.scheme.base:code:str-chain-list?" to i64
  %t3580 = or i64 %t3579, 4
  %t3581 = call i64 @rt_root_slot(ptr @"scheme.base:str-chain-list?", i64 %t3580)
  store i64 %t3581, ptr @"scheme.base:str-chain-list?"
  ret i64 17
}

define i64 @"scheme.base:__init_114"() {
entry:
  %t3622 = ptrtoint ptr @"clo.scheme.base:code:string<?" to i64
  %t3623 = or i64 %t3622, 4
  %t3624 = call i64 @rt_root_slot(ptr @"scheme.base:string<?", i64 %t3623)
  store i64 %t3624, ptr @"scheme.base:string<?"
  ret i64 17
}

define i64 @"scheme.base:__init_115"() {
entry:
  %t3665 = ptrtoint ptr @"clo.scheme.base:code:string>?" to i64
  %t3666 = or i64 %t3665, 4
  %t3667 = call i64 @rt_root_slot(ptr @"scheme.base:string>?", i64 %t3666)
  store i64 %t3667, ptr @"scheme.base:string>?"
  ret i64 17
}

define i64 @"scheme.base:__init_116"() {
entry:
  %t3709 = ptrtoint ptr @"clo.scheme.base:code:string<=?" to i64
  %t3710 = or i64 %t3709, 4
  %t3711 = call i64 @rt_root_slot(ptr @"scheme.base:string<=?", i64 %t3710)
  store i64 %t3711, ptr @"scheme.base:string<=?"
  ret i64 17
}

define i64 @"scheme.base:__init_117"() {
entry:
  %t3753 = ptrtoint ptr @"clo.scheme.base:code:string>=?" to i64
  %t3754 = or i64 %t3753, 4
  %t3755 = call i64 @rt_root_slot(ptr @"scheme.base:string>=?", i64 %t3754)
  store i64 %t3755, ptr @"scheme.base:string>=?"
  ret i64 17
}

define i64 @"scheme.base:__init_118"() {
entry:
  %t3870 = ptrtoint ptr @"clo.scheme.base:code:vector->list" to i64
  %t3871 = or i64 %t3870, 4
  %t3872 = call i64 @rt_root_slot(ptr @"scheme.base:vector->list", i64 %t3871)
  store i64 %t3872, ptr @"scheme.base:vector->list"
  ret i64 17
}

define i64 @"scheme.base:__init_119"() {
entry:
  %t4013 = ptrtoint ptr @"clo.scheme.base:code:vector-copy" to i64
  %t4014 = or i64 %t4013, 4
  %t4015 = call i64 @rt_root_slot(ptr @"scheme.base:vector-copy", i64 %t4014)
  store i64 %t4015, ptr @"scheme.base:vector-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_120"() {
entry:
  %t4150 = ptrtoint ptr @"clo.scheme.base:code:vector-append" to i64
  %t4151 = or i64 %t4150, 4
  %t4152 = call i64 @rt_root_slot(ptr @"scheme.base:vector-append", i64 %t4151)
  store i64 %t4152, ptr @"scheme.base:vector-append"
  ret i64 17
}

define i64 @"scheme.base:__init_121"() {
entry:
  %t4173 = ptrtoint ptr @"clo.scheme.base:code:vec-total" to i64
  %t4174 = or i64 %t4173, 4
  %t4175 = call i64 @rt_root_slot(ptr @"scheme.base:vec-total", i64 %t4174)
  store i64 %t4175, ptr @"scheme.base:vec-total"
  ret i64 17
}

define i64 @"scheme.base:__init_122"() {
entry:
  %t4297 = ptrtoint ptr @"clo.scheme.base:code:vector-fill!" to i64
  %t4298 = or i64 %t4297, 4
  %t4299 = call i64 @rt_root_slot(ptr @"scheme.base:vector-fill!", i64 %t4298)
  store i64 %t4299, ptr @"scheme.base:vector-fill!"
  ret i64 17
}

define i64 @"scheme.base:__init_123"() {
entry:
  %t4636 = ptrtoint ptr @"clo.scheme.base:code:vector-copy!" to i64
  %t4637 = or i64 %t4636, 4
  %t4638 = call i64 @rt_root_slot(ptr @"scheme.base:vector-copy!", i64 %t4637)
  store i64 %t4638, ptr @"scheme.base:vector-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_124"() {
entry:
  %t4826 = ptrtoint ptr @"clo.scheme.base:code:vector-map" to i64
  %t4827 = or i64 %t4826, 4
  %t4828 = call i64 @rt_root_slot(ptr @"scheme.base:vector-map", i64 %t4827)
  store i64 %t4828, ptr @"scheme.base:vector-map"
  ret i64 17
}

define i64 @"scheme.base:__init_125"() {
entry:
  %t4994 = ptrtoint ptr @"clo.scheme.base:code:vector-for-each" to i64
  %t4995 = or i64 %t4994, 4
  %t4996 = call i64 @rt_root_slot(ptr @"scheme.base:vector-for-each", i64 %t4995)
  store i64 %t4996, ptr @"scheme.base:vector-for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_126"() {
entry:
  %t5020 = ptrtoint ptr @"clo.scheme.base:code:vec-min-len" to i64
  %t5021 = or i64 %t5020, 4
  %t5022 = call i64 @rt_root_slot(ptr @"scheme.base:vec-min-len", i64 %t5021)
  store i64 %t5022, ptr @"scheme.base:vec-min-len"
  ret i64 17
}

define i64 @"scheme.base:__init_127"() {
entry:
  %t5036 = ptrtoint ptr @"clo.scheme.base:code:vec-nth" to i64
  %t5037 = or i64 %t5036, 4
  %t5038 = call i64 @rt_root_slot(ptr @"scheme.base:vec-nth", i64 %t5037)
  store i64 %t5038, ptr @"scheme.base:vec-nth"
  ret i64 17
}

define i64 @"scheme.base:__init_128"() {
entry:
  %t5179 = ptrtoint ptr @"clo.scheme.base:code:string->vector" to i64
  %t5180 = or i64 %t5179, 4
  %t5181 = call i64 @rt_root_slot(ptr @"scheme.base:string->vector", i64 %t5180)
  store i64 %t5181, ptr @"scheme.base:string->vector"
  ret i64 17
}

define i64 @"scheme.base:__init_129"() {
entry:
  %t5252 = ptrtoint ptr @"clo.scheme.base:code:vector->string" to i64
  %t5253 = or i64 %t5252, 4
  %t5254 = call i64 @rt_root_slot(ptr @"scheme.base:vector->string", i64 %t5253)
  store i64 %t5254, ptr @"scheme.base:vector->string"
  ret i64 17
}

define i64 @"scheme.base:__init_130"() {
entry:
  %t5409 = ptrtoint ptr @"clo.scheme.base:code:string-map" to i64
  %t5410 = or i64 %t5409, 4
  %t5411 = call i64 @rt_root_slot(ptr @"scheme.base:string-map", i64 %t5410)
  store i64 %t5411, ptr @"scheme.base:string-map"
  ret i64 17
}

define i64 @"scheme.base:__init_131"() {
entry:
  %t5454 = ptrtoint ptr @"clo.scheme.base:code:str-map-call" to i64
  %t5455 = or i64 %t5454, 4
  %t5456 = call i64 @rt_root_slot(ptr @"scheme.base:str-map-call", i64 %t5455)
  store i64 %t5456, ptr @"scheme.base:str-map-call"
  ret i64 17
}

define i64 @"scheme.base:__init_132"() {
entry:
  %t5476 = ptrtoint ptr @"clo.scheme.base:code:str-map-piece" to i64
  %t5477 = or i64 %t5476, 4
  %t5478 = call i64 @rt_root_slot(ptr @"scheme.base:str-map-piece", i64 %t5477)
  store i64 %t5478, ptr @"scheme.base:str-map-piece"
  ret i64 17
}

define i64 @"scheme.base:__init_133"() {
entry:
  %t5521 = ptrtoint ptr @"clo.scheme.base:code:str-map-rest" to i64
  %t5522 = or i64 %t5521, 4
  %t5523 = call i64 @rt_root_slot(ptr @"scheme.base:str-map-rest", i64 %t5522)
  store i64 %t5523, ptr @"scheme.base:str-map-rest"
  ret i64 17
}

define i64 @"scheme.base:__init_134"() {
entry:
  %t5633 = ptrtoint ptr @"clo.scheme.base:code:str-concat-reverse" to i64
  %t5634 = or i64 %t5633, 4
  %t5635 = call i64 @rt_root_slot(ptr @"scheme.base:str-concat-reverse", i64 %t5634)
  store i64 %t5635, ptr @"scheme.base:str-concat-reverse"
  ret i64 17
}

define i64 @"scheme.base:__init_135"() {
entry:
  %t5656 = ptrtoint ptr @"clo.scheme.base:code:str-total-length" to i64
  %t5657 = or i64 %t5656, 4
  %t5658 = call i64 @rt_root_slot(ptr @"scheme.base:str-total-length", i64 %t5657)
  store i64 %t5658, ptr @"scheme.base:str-total-length"
  ret i64 17
}

define i64 @"scheme.base:__init_136"() {
entry:
  %t5824 = ptrtoint ptr @"clo.scheme.base:code:string-for-each" to i64
  %t5825 = or i64 %t5824, 4
  %t5826 = call i64 @rt_root_slot(ptr @"scheme.base:string-for-each", i64 %t5825)
  store i64 %t5826, ptr @"scheme.base:string-for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_137"() {
entry:
  %t5850 = ptrtoint ptr @"clo.scheme.base:code:str-min-len" to i64
  %t5851 = or i64 %t5850, 4
  %t5852 = call i64 @rt_root_slot(ptr @"scheme.base:str-min-len", i64 %t5851)
  store i64 %t5852, ptr @"scheme.base:str-min-len"
  ret i64 17
}

define i64 @"scheme.base:__init_138"() {
entry:
  %t5866 = ptrtoint ptr @"clo.scheme.base:code:str-nth" to i64
  %t5867 = or i64 %t5866, 4
  %t5868 = call i64 @rt_root_slot(ptr @"scheme.base:str-nth", i64 %t5867)
  store i64 %t5868, ptr @"scheme.base:str-nth"
  ret i64 17
}

define i64 @"scheme.base:__init_139"() {
entry:
  %t5990 = ptrtoint ptr @"clo.scheme.base:code:string-fill!" to i64
  %t5991 = or i64 %t5990, 4
  %t5992 = call i64 @rt_root_slot(ptr @"scheme.base:string-fill!", i64 %t5991)
  store i64 %t5992, ptr @"scheme.base:string-fill!"
  ret i64 17
}

define i64 @"scheme.base:__init_140"() {
entry:
  %t6329 = ptrtoint ptr @"clo.scheme.base:code:string-copy!" to i64
  %t6330 = or i64 %t6329, 4
  %t6331 = call i64 @rt_root_slot(ptr @"scheme.base:string-copy!", i64 %t6330)
  store i64 %t6331, ptr @"scheme.base:string-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_141"() {
entry:
  %t6472 = ptrtoint ptr @"clo.scheme.base:code:bytevector-copy" to i64
  %t6473 = or i64 %t6472, 4
  %t6474 = call i64 @rt_root_slot(ptr @"scheme.base:bytevector-copy", i64 %t6473)
  store i64 %t6474, ptr @"scheme.base:bytevector-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_142"() {
entry:
  %t6811 = ptrtoint ptr @"clo.scheme.base:code:bytevector-copy!" to i64
  %t6812 = or i64 %t6811, 4
  %t6813 = call i64 @rt_root_slot(ptr @"scheme.base:bytevector-copy!", i64 %t6812)
  store i64 %t6813, ptr @"scheme.base:bytevector-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_143"() {
entry:
  %t6948 = ptrtoint ptr @"clo.scheme.base:code:bytevector-append" to i64
  %t6949 = or i64 %t6948, 4
  %t6950 = call i64 @rt_root_slot(ptr @"scheme.base:bytevector-append", i64 %t6949)
  store i64 %t6950, ptr @"scheme.base:bytevector-append"
  ret i64 17
}

define i64 @"scheme.base:__init_144"() {
entry:
  %t6971 = ptrtoint ptr @"clo.scheme.base:code:bv-total" to i64
  %t6972 = or i64 %t6971, 4
  %t6973 = call i64 @rt_root_slot(ptr @"scheme.base:bv-total", i64 %t6972)
  store i64 %t6973, ptr @"scheme.base:bv-total"
  ret i64 17
}

define i64 @"scheme.base:__init_145"() {
entry:
  %t6974 = call i64 @rt_root_slot(ptr @"scheme.base:rat-max-denom", i64 8000000)
  store i64 %t6974, ptr @"scheme.base:rat-max-denom"
  ret i64 17
}

define i64 @"scheme.base:__init_146"() {
entry:
  %t7023 = ptrtoint ptr @"clo.scheme.base:code:rationalize" to i64
  %t7024 = or i64 %t7023, 4
  %t7025 = call i64 @rt_root_slot(ptr @"scheme.base:rationalize", i64 %t7024)
  store i64 %t7025, ptr @"scheme.base:rationalize"
  ret i64 17
}

define i64 @"scheme.base:__init_147"() {
entry:
  %t7144 = ptrtoint ptr @"clo.scheme.base:code:rat-exact" to i64
  %t7145 = or i64 %t7144, 4
  %t7146 = call i64 @rt_root_slot(ptr @"scheme.base:rat-exact", i64 %t7145)
  store i64 %t7146, ptr @"scheme.base:rat-exact"
  ret i64 17
}

define i64 @"scheme.base:__init_148"() {
entry:
  %t7148 = ptrtoint ptr @"clo.scheme.base:code:rat-ceil" to i64
  %t7149 = or i64 %t7148, 4
  %t7150 = call i64 @rt_root_slot(ptr @"scheme.base:rat-ceil", i64 %t7149)
  store i64 %t7150, ptr @"scheme.base:rat-ceil"
  ret i64 17
}

define i64 @"scheme.base:__init_149"() {
entry:
  %t7152 = ptrtoint ptr @"clo.scheme.base:code:rat-floor" to i64
  %t7153 = or i64 %t7152, 4
  %t7154 = call i64 @rt_root_slot(ptr @"scheme.base:rat-floor", i64 %t7153)
  store i64 %t7154, ptr @"scheme.base:rat-floor"
  ret i64 17
}

define i64 @"scheme.base:__init_150"() {
entry:
  %t7275 = ptrtoint ptr @"clo.scheme.base:code:rat-inexact" to i64
  %t7276 = or i64 %t7275, 4
  %t7277 = call i64 @rt_root_slot(ptr @"scheme.base:rat-inexact", i64 %t7276)
  store i64 %t7277, ptr @"scheme.base:rat-inexact"
  ret i64 17
}

define i64 @"scheme.base:__init_151"() {
entry:
  %t7303 = ptrtoint ptr @"clo.scheme.base:code:rat-num-in" to i64
  %t7304 = or i64 %t7303, 4
  %t7305 = call i64 @rt_root_slot(ptr @"scheme.base:rat-num-in", i64 %t7304)
  store i64 %t7305, ptr @"scheme.base:rat-num-in"
  ret i64 17
}

define i64 @"scheme.base:__init_152"() {
entry:
  %t7331 = ptrtoint ptr @"clo.scheme.base:code:rat-ceil-flo" to i64
  %t7332 = or i64 %t7331, 4
  %t7333 = call i64 @rt_root_slot(ptr @"scheme.base:rat-ceil-flo", i64 %t7332)
  store i64 %t7333, ptr @"scheme.base:rat-ceil-flo"
  ret i64 17
}

define i64 @"scheme.base:__init_153"() {
entry:
  %t7360 = ptrtoint ptr @"clo.scheme.base:code:values" to i64
  %t7361 = or i64 %t7360, 4
  %t7362 = call i64 @rt_root_slot(ptr @"scheme.base:values", i64 %t7361)
  store i64 %t7362, ptr @"scheme.base:values"
  ret i64 17
}

define i64 @"scheme.base:__init_154"() {
entry:
  %t7404 = ptrtoint ptr @"clo.scheme.base:code:call-with-values" to i64
  %t7405 = or i64 %t7404, 4
  %t7406 = call i64 @rt_root_slot(ptr @"scheme.base:call-with-values", i64 %t7405)
  store i64 %t7406, ptr @"scheme.base:call-with-values"
  ret i64 17
}

define i64 @"scheme.base:__init_155"() {
entry:
  %t7939 = ptrtoint ptr @"clo.scheme.base:code:rd-report" to i64
  %t7940 = or i64 %t7939, 4
  %t7941 = call i64 @rt_root_slot(ptr @"scheme.base:rd-report", i64 %t7940)
  store i64 %t7941, ptr @"scheme.base:rd-report"
  ret i64 17
}

define i64 @"scheme.base:__init_156"() {
entry:
  %t7946 = ptrtoint ptr @"clo.scheme.base:code:port?" to i64
  %t7947 = or i64 %t7946, 4
  %t7948 = call i64 @rt_root_slot(ptr @"scheme.base:port?", i64 %t7947)
  store i64 %t7948, ptr @"scheme.base:port?"
  ret i64 17
}

define i64 @"scheme.base:__init_157"() {
entry:
  %t7958 = ptrtoint ptr @"clo.scheme.base:code:input-port?" to i64
  %t7959 = or i64 %t7958, 4
  %t7960 = call i64 @rt_root_slot(ptr @"scheme.base:input-port?", i64 %t7959)
  store i64 %t7960, ptr @"scheme.base:input-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_158"() {
entry:
  %t7971 = ptrtoint ptr @"clo.scheme.base:code:output-port?" to i64
  %t7972 = or i64 %t7971, 4
  %t7973 = call i64 @rt_root_slot(ptr @"scheme.base:output-port?", i64 %t7972)
  store i64 %t7973, ptr @"scheme.base:output-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_159"() {
entry:
  %t7984 = ptrtoint ptr @"clo.scheme.base:code:textual-port?" to i64
  %t7985 = or i64 %t7984, 4
  %t7986 = call i64 @rt_root_slot(ptr @"scheme.base:textual-port?", i64 %t7985)
  store i64 %t7986, ptr @"scheme.base:textual-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_160"() {
entry:
  %t7996 = ptrtoint ptr @"clo.scheme.base:code:binary-port?" to i64
  %t7997 = or i64 %t7996, 4
  %t7998 = call i64 @rt_root_slot(ptr @"scheme.base:binary-port?", i64 %t7997)
  store i64 %t7998, ptr @"scheme.base:binary-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_161"() {
entry:
  %t8009 = ptrtoint ptr @"clo.scheme.base:code:input-port-open?" to i64
  %t8010 = or i64 %t8009, 4
  %t8011 = call i64 @rt_root_slot(ptr @"scheme.base:input-port-open?", i64 %t8010)
  store i64 %t8011, ptr @"scheme.base:input-port-open?"
  ret i64 17
}

define i64 @"scheme.base:__init_162"() {
entry:
  %t8022 = ptrtoint ptr @"clo.scheme.base:code:output-port-open?" to i64
  %t8023 = or i64 %t8022, 4
  %t8024 = call i64 @rt_root_slot(ptr @"scheme.base:output-port-open?", i64 %t8023)
  store i64 %t8024, ptr @"scheme.base:output-port-open?"
  ret i64 17
}

define i64 @"scheme.base:__init_163"() {
entry:
  %t8062 = ptrtoint ptr @"clo.scheme.base:code:%check-input-port" to i64
  %t8063 = or i64 %t8062, 4
  %t8064 = call i64 @rt_root_slot(ptr @"scheme.base:%check-input-port", i64 %t8063)
  store i64 %t8064, ptr @"scheme.base:%check-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_164"() {
entry:
  %t8083 = ptrtoint ptr @"clo.scheme.base:code:%input-port-arg1" to i64
  %t8084 = or i64 %t8083, 4
  %t8085 = call i64 @rt_root_slot(ptr @"scheme.base:%input-port-arg1", i64 %t8084)
  store i64 %t8085, ptr @"scheme.base:%input-port-arg1"
  ret i64 17
}

define i64 @"scheme.base:__init_165"() {
entry:
  %t8113 = ptrtoint ptr @"clo.scheme.base:code:%check-output-port" to i64
  %t8114 = or i64 %t8113, 4
  %t8115 = call i64 @rt_root_slot(ptr @"scheme.base:%check-output-port", i64 %t8114)
  store i64 %t8115, ptr @"scheme.base:%check-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_166"() {
entry:
  %t8164 = ptrtoint ptr @"clo.scheme.base:code:%stdin-source" to i64
  %t8165 = or i64 %t8164, 4
  %t8166 = call i64 @rt_root_slot(ptr @"scheme.base:%stdin-source", i64 %t8165)
  store i64 %t8166, ptr @"scheme.base:%stdin-source"
  ret i64 17
}

define i64 @"scheme.base:__init_167"() {
entry:
  %t8170 = ptrtoint ptr @"clo.scheme.base:code:open-input-string" to i64
  %t8171 = or i64 %t8170, 4
  %t8172 = call i64 @rt_root_slot(ptr @"scheme.base:open-input-string", i64 %t8171)
  store i64 %t8172, ptr @"scheme.base:open-input-string"
  ret i64 17
}

define i64 @"scheme.base:__init_168"() {
entry:
  %t8194 = ptrtoint ptr @"clo.scheme.base:code:%port-has?" to i64
  %t8195 = or i64 %t8194, 4
  %t8196 = call i64 @rt_root_slot(ptr @"scheme.base:%port-has?", i64 %t8195)
  store i64 %t8196, ptr @"scheme.base:%port-has?"
  ret i64 17
}

define i64 @"scheme.base:__init_169"() {
entry:
  %t8220 = ptrtoint ptr @"clo.scheme.base:code:%port-at-eof?" to i64
  %t8221 = or i64 %t8220, 4
  %t8222 = call i64 @rt_root_slot(ptr @"scheme.base:%port-at-eof?", i64 %t8221)
  store i64 %t8222, ptr @"scheme.base:%port-at-eof?"
  ret i64 17
}

define i64 @"scheme.base:__init_170"() {
entry:
  %t8386 = ptrtoint ptr @"clo.scheme.base:code:read-char" to i64
  %t8387 = or i64 %t8386, 4
  %t8388 = call i64 @rt_root_slot(ptr @"scheme.base:read-char", i64 %t8387)
  store i64 %t8388, ptr @"scheme.base:read-char"
  ret i64 17
}

define i64 @"scheme.base:__init_171"() {
entry:
  %t8525 = ptrtoint ptr @"clo.scheme.base:code:peek-char" to i64
  %t8526 = or i64 %t8525, 4
  %t8527 = call i64 @rt_root_slot(ptr @"scheme.base:peek-char", i64 %t8526)
  store i64 %t8527, ptr @"scheme.base:peek-char"
  ret i64 17
}

define i64 @"scheme.base:__init_172"() {
entry:
  %t8755 = ptrtoint ptr @"clo.scheme.base:code:read-line" to i64
  %t8756 = or i64 %t8755, 4
  %t8757 = call i64 @rt_root_slot(ptr @"scheme.base:read-line", i64 %t8756)
  store i64 %t8757, ptr @"scheme.base:read-line"
  ret i64 17
}

define i64 @"scheme.base:__init_173"() {
entry:
  %t9041 = ptrtoint ptr @"clo.scheme.base:code:read-string" to i64
  %t9042 = or i64 %t9041, 4
  %t9043 = call i64 @rt_root_slot(ptr @"scheme.base:read-string", i64 %t9042)
  store i64 %t9043, ptr @"scheme.base:read-string"
  ret i64 17
}

define i64 @"scheme.base:__init_174"() {
entry:
  %t9062 = ptrtoint ptr @"clo.scheme.base:code:open-output-string" to i64
  %t9063 = or i64 %t9062, 4
  %t9064 = call i64 @rt_root_slot(ptr @"scheme.base:open-output-string", i64 %t9063)
  store i64 %t9064, ptr @"scheme.base:open-output-string"
  ret i64 17
}

define i64 @"scheme.base:__init_175"() {
entry:
  %t9103 = ptrtoint ptr @"clo.scheme.base:code:get-output-string" to i64
  %t9104 = or i64 %t9103, 4
  %t9105 = call i64 @rt_root_slot(ptr @"scheme.base:get-output-string", i64 %t9104)
  store i64 %t9105, ptr @"scheme.base:get-output-string"
  ret i64 17
}

define i64 @"scheme.base:__init_176"() {
entry:
  %t9210 = ptrtoint ptr @"clo.scheme.base:code:flush-output-port" to i64
  %t9211 = or i64 %t9210, 4
  %t9212 = call i64 @rt_root_slot(ptr @"scheme.base:flush-output-port", i64 %t9211)
  store i64 %t9212, ptr @"scheme.base:flush-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_177"() {
entry:
  %t9263 = ptrtoint ptr @"clo.scheme.base:code:close-port" to i64
  %t9264 = or i64 %t9263, 4
  %t9265 = call i64 @rt_root_slot(ptr @"scheme.base:close-port", i64 %t9264)
  store i64 %t9265, ptr @"scheme.base:close-port"
  ret i64 17
}

define i64 @"scheme.base:__init_178"() {
entry:
  %t9292 = ptrtoint ptr @"clo.scheme.base:code:close-input-port" to i64
  %t9293 = or i64 %t9292, 4
  %t9294 = call i64 @rt_root_slot(ptr @"scheme.base:close-input-port", i64 %t9293)
  store i64 %t9294, ptr @"scheme.base:close-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_179"() {
entry:
  %t9321 = ptrtoint ptr @"clo.scheme.base:code:close-output-port" to i64
  %t9322 = or i64 %t9321, 4
  %t9323 = call i64 @rt_root_slot(ptr @"scheme.base:close-output-port", i64 %t9322)
  store i64 %t9323, ptr @"scheme.base:close-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_180"() {
entry:
  %t9481 = ptrtoint ptr @"clo.scheme.base:code:char-ready?" to i64
  %t9482 = or i64 %t9481, 4
  %t9483 = call i64 @rt_root_slot(ptr @"scheme.base:char-ready?", i64 %t9482)
  store i64 %t9483, ptr @"scheme.base:char-ready?"
  ret i64 17
}

define i64 @"scheme.base:__init_181"() {
entry:
  %t9550 = ptrtoint ptr @"clo.scheme.base:code:u8-ready?" to i64
  %t9551 = or i64 %t9550, 4
  %t9552 = call i64 @rt_root_slot(ptr @"scheme.base:u8-ready?", i64 %t9551)
  store i64 %t9552, ptr @"scheme.base:u8-ready?"
  ret i64 17
}

define i64 @"scheme.base:__init_182"() {
entry:
  %t9602 = ptrtoint ptr @"clo.scheme.base:code:%check-binary-port" to i64
  %t9603 = or i64 %t9602, 4
  %t9604 = call i64 @rt_root_slot(ptr @"scheme.base:%check-binary-port", i64 %t9603)
  store i64 %t9604, ptr @"scheme.base:%check-binary-port"
  ret i64 17
}

define i64 @"scheme.base:__init_183"() {
entry:
  %t9622 = ptrtoint ptr @"clo.scheme.base:code:%binary-input-arg" to i64
  %t9623 = or i64 %t9622, 4
  %t9624 = call i64 @rt_root_slot(ptr @"scheme.base:%binary-input-arg", i64 %t9623)
  store i64 %t9624, ptr @"scheme.base:%binary-input-arg"
  ret i64 17
}

define i64 @"scheme.base:__init_184"() {
entry:
  %t9642 = ptrtoint ptr @"clo.scheme.base:code:%binary-output-arg" to i64
  %t9643 = or i64 %t9642, 4
  %t9644 = call i64 @rt_root_slot(ptr @"scheme.base:%binary-output-arg", i64 %t9643)
  store i64 %t9644, ptr @"scheme.base:%binary-output-arg"
  ret i64 17
}

define i64 @"scheme.base:__init_185"() {
entry:
  %t9756 = ptrtoint ptr @"clo.scheme.base:code:%byte-range" to i64
  %t9757 = or i64 %t9756, 4
  %t9758 = call i64 @rt_root_slot(ptr @"scheme.base:%byte-range", i64 %t9757)
  store i64 %t9758, ptr @"scheme.base:%byte-range"
  ret i64 17
}

define i64 @"scheme.base:__init_186"() {
entry:
  %t9782 = ptrtoint ptr @"clo.scheme.base:code:open-input-bytevector" to i64
  %t9783 = or i64 %t9782, 4
  %t9784 = call i64 @rt_root_slot(ptr @"scheme.base:open-input-bytevector", i64 %t9783)
  store i64 %t9784, ptr @"scheme.base:open-input-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_187"() {
entry:
  %t9789 = ptrtoint ptr @"clo.scheme.base:code:open-output-bytevector" to i64
  %t9790 = or i64 %t9789, 4
  %t9791 = call i64 @rt_root_slot(ptr @"scheme.base:open-output-bytevector", i64 %t9790)
  store i64 %t9791, ptr @"scheme.base:open-output-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_188"() {
entry:
  %t9827 = ptrtoint ptr @"clo.scheme.base:code:get-output-bytevector" to i64
  %t9828 = or i64 %t9827, 4
  %t9829 = call i64 @rt_root_slot(ptr @"scheme.base:get-output-bytevector", i64 %t9828)
  store i64 %t9829, ptr @"scheme.base:get-output-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_189"() {
entry:
  %t9893 = ptrtoint ptr @"clo.scheme.base:code:%byte-compact!" to i64
  %t9894 = or i64 %t9893, 4
  %t9895 = call i64 @rt_root_slot(ptr @"scheme.base:%byte-compact!", i64 %t9894)
  store i64 %t9895, ptr @"scheme.base:%byte-compact!"
  ret i64 17
}

define i64 @"scheme.base:__init_190"() {
entry:
  %t9917 = ptrtoint ptr @"clo.scheme.base:code:%byte-has?" to i64
  %t9918 = or i64 %t9917, 4
  %t9919 = call i64 @rt_root_slot(ptr @"scheme.base:%byte-has?", i64 %t9918)
  store i64 %t9919, ptr @"scheme.base:%byte-has?"
  ret i64 17
}

define i64 @"scheme.base:__init_191"() {
entry:
  %t9946 = ptrtoint ptr @"clo.scheme.base:code:%byte-at-eof?" to i64
  %t9947 = or i64 %t9946, 4
  %t9948 = call i64 @rt_root_slot(ptr @"scheme.base:%byte-at-eof?", i64 %t9947)
  store i64 %t9948, ptr @"scheme.base:%byte-at-eof?"
  ret i64 17
}

define i64 @"scheme.base:__init_192"() {
entry:
  %t10019 = ptrtoint ptr @"clo.scheme.base:code:read-u8" to i64
  %t10020 = or i64 %t10019, 4
  %t10021 = call i64 @rt_root_slot(ptr @"scheme.base:read-u8", i64 %t10020)
  store i64 %t10021, ptr @"scheme.base:read-u8"
  ret i64 17
}

define i64 @"scheme.base:__init_193"() {
entry:
  %t10074 = ptrtoint ptr @"clo.scheme.base:code:peek-u8" to i64
  %t10075 = or i64 %t10074, 4
  %t10076 = call i64 @rt_root_slot(ptr @"scheme.base:peek-u8", i64 %t10075)
  store i64 %t10076, ptr @"scheme.base:peek-u8"
  ret i64 17
}

define i64 @"scheme.base:__init_194"() {
entry:
  %t10215 = ptrtoint ptr @"clo.scheme.base:code:read-bytevector" to i64
  %t10216 = or i64 %t10215, 4
  %t10217 = call i64 @rt_root_slot(ptr @"scheme.base:read-bytevector", i64 %t10216)
  store i64 %t10217, ptr @"scheme.base:read-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_195"() {
entry:
  %t10472 = ptrtoint ptr @"clo.scheme.base:code:read-bytevector!" to i64
  %t10473 = or i64 %t10472, 4
  %t10474 = call i64 @rt_root_slot(ptr @"scheme.base:read-bytevector!", i64 %t10473)
  store i64 %t10474, ptr @"scheme.base:read-bytevector!"
  ret i64 17
}

define i64 @"scheme.base:__init_196"() {
entry:
  %t10519 = ptrtoint ptr @"clo.scheme.base:code:%byte-reserve!" to i64
  %t10520 = or i64 %t10519, 4
  %t10521 = call i64 @rt_root_slot(ptr @"scheme.base:%byte-reserve!", i64 %t10520)
  store i64 %t10521, ptr @"scheme.base:%byte-reserve!"
  ret i64 17
}

define i64 @"scheme.base:__init_197"() {
entry:
  %t10531 = ptrtoint ptr @"clo.scheme.base:code:%binary-file-handle" to i64
  %t10532 = or i64 %t10531, 4
  %t10533 = call i64 @rt_root_slot(ptr @"scheme.base:%binary-file-handle", i64 %t10532)
  store i64 %t10533, ptr @"scheme.base:%binary-file-handle"
  ret i64 17
}

define i64 @"scheme.base:__init_198"() {
entry:
  %t10780 = ptrtoint ptr @"clo.scheme.base:code:write-u8" to i64
  %t10781 = or i64 %t10780, 4
  %t10782 = call i64 @rt_root_slot(ptr @"scheme.base:write-u8", i64 %t10781)
  store i64 %t10782, ptr @"scheme.base:write-u8"
  ret i64 17
}

define i64 @"scheme.base:__init_199"() {
entry:
  %t10993 = ptrtoint ptr @"clo.scheme.base:code:write-bytevector" to i64
  %t10994 = or i64 %t10993, 4
  %t10995 = call i64 @rt_root_slot(ptr @"scheme.base:write-bytevector", i64 %t10994)
  store i64 %t10995, ptr @"scheme.base:write-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_200"() {
entry:
  %t11040 = ptrtoint ptr @"clo.scheme.base:code:string->utf8" to i64
  %t11041 = or i64 %t11040, 4
  %t11042 = call i64 @rt_root_slot(ptr @"scheme.base:string->utf8", i64 %t11041)
  store i64 %t11042, ptr @"scheme.base:string->utf8"
  ret i64 17
}

define i64 @"scheme.base:__init_201"() {
entry:
  %t11121 = ptrtoint ptr @"clo.scheme.base:code:utf8->string" to i64
  %t11122 = or i64 %t11121, 4
  %t11123 = call i64 @rt_root_slot(ptr @"scheme.base:utf8->string", i64 %t11122)
  store i64 %t11123, ptr @"scheme.base:utf8->string"
  ret i64 17
}

define i64 @"scheme.base:__init_202"() {
entry:
  %t11124 = call i64 @rt_root_slot(ptr @"scheme.base:%stdout-port", i64 1)
  store i64 %t11124, ptr @"scheme.base:%stdout-port"
  ret i64 17
}

define i64 @"scheme.base:__init_203"() {
entry:
  %t11125 = call i64 @rt_root_slot(ptr @"scheme.base:%stderr-port", i64 1)
  store i64 %t11125, ptr @"scheme.base:%stderr-port"
  ret i64 17
}

define i64 @"scheme.base:__init_204"() {
entry:
  %t11126 = call i64 @rt_root_slot(ptr @"scheme.base:%stdin-port", i64 1)
  store i64 %t11126, ptr @"scheme.base:%stdin-port"
  ret i64 17
}

define i64 @"scheme.base:__init_205"() {
entry:
  %t11183 = ptrtoint ptr @"clo.scheme.base:code:current-output-port" to i64
  %t11184 = or i64 %t11183, 4
  %t11185 = call i64 @rt_root_slot(ptr @"scheme.base:current-output-port", i64 %t11184)
  store i64 %t11185, ptr @"scheme.base:current-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_206"() {
entry:
  %t11233 = ptrtoint ptr @"clo.scheme.base:code:current-error-port" to i64
  %t11234 = or i64 %t11233, 4
  %t11235 = call i64 @rt_root_slot(ptr @"scheme.base:current-error-port", i64 %t11234)
  store i64 %t11235, ptr @"scheme.base:current-error-port"
  ret i64 17
}

define i64 @"scheme.base:__init_207"() {
entry:
  %t11313 = ptrtoint ptr @"clo.scheme.base:code:current-input-port" to i64
  %t11314 = or i64 %t11313, 4
  %t11315 = call i64 @rt_root_slot(ptr @"scheme.base:current-input-port", i64 %t11314)
  store i64 %t11315, ptr @"scheme.base:current-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_208"() {
entry:
  %t11357 = ptrtoint ptr @"clo.scheme.base:code:call-with-port" to i64
  %t11358 = or i64 %t11357, 4
  %t11359 = call i64 @rt_root_slot(ptr @"scheme.base:call-with-port", i64 %t11358)
  store i64 %t11359, ptr @"scheme.base:call-with-port"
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
  call i64 @"scheme.base:__init_205"()
  call i64 @"scheme.base:__init_206"()
  call i64 @"scheme.base:__init_207"()
  call i64 @"scheme.base:__init_208"()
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

