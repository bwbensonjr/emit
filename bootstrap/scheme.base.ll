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
declare ptr @rt_literal_cache_new(i64)
@.emit.litcache.225 = private global ptr null, section "__DATA,__emit_literal,zerofill", align 8
@.str.sym.226 = private unnamed_addr constant [5 x i8] c"r7rs\00"
@.sym.slot.227 = private global i64 0, align 8
@.str.sym.228 = private unnamed_addr constant [5 x i8] c"emit\00"
@.sym.slot.229 = private global i64 0, align 8
@.str.sym.230 = private unnamed_addr constant [11 x i8] c"ieee-float\00"
@.sym.slot.231 = private global i64 0, align 8
@.str.sym.232 = private unnamed_addr constant [13 x i8] c"full-unicode\00"
@.sym.slot.233 = private global i64 0, align 8
@.str.sym.234 = private unnamed_addr constant [7 x i8] c"srfi-0\00"
@.sym.slot.235 = private global i64 0, align 8
@.str.sym.236 = private unnamed_addr constant [7 x i8] c"srfi-6\00"
@.sym.slot.237 = private global i64 0, align 8
@.str.sym.238 = private unnamed_addr constant [7 x i8] c"srfi-9\00"
@.sym.slot.239 = private global i64 0, align 8
@.str.sym.240 = private unnamed_addr constant [8 x i8] c"srfi-16\00"
@.sym.slot.241 = private global i64 0, align 8
@.str.sym.242 = private unnamed_addr constant [8 x i8] c"srfi-23\00"
@.sym.slot.243 = private global i64 0, align 8
@.str.sym.244 = private unnamed_addr constant [8 x i8] c"srfi-30\00"
@.sym.slot.245 = private global i64 0, align 8
@.str.sym.246 = private unnamed_addr constant [8 x i8] c"srfi-39\00"
@.sym.slot.247 = private global i64 0, align 8
@.str.sym.248 = private unnamed_addr constant [8 x i8] c"srfi-62\00"
@.sym.slot.249 = private global i64 0, align 8
@.str.sym.250 = private unnamed_addr constant [8 x i8] c"srfi-87\00"
@.sym.slot.251 = private global i64 0, align 8
@"clo.scheme.base:code:features" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:features" to i64)], align 8
@.str.proc.252 = private unnamed_addr constant [14 x i8] c"error-object?\00"
@.proc.253 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.252, ptr null, i64 0 }
@"clo.scheme.base:code:error-object?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:error-object?" to i64)], align 8
@.str.proc.254 = private unnamed_addr constant [21 x i8] c"error-object-message\00"
@.proc.255 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.254, ptr null, i64 0 }
@"clo.scheme.base:code:error-object-message" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:error-object-message" to i64)], align 8
@.str.proc.256 = private unnamed_addr constant [23 x i8] c"error-object-irritants\00"
@.proc.257 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.256, ptr null, i64 0 }
@"clo.scheme.base:code:error-object-irritants" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:error-object-irritants" to i64)], align 8
@.str.proc.258 = private unnamed_addr constant [12 x i8] c"read-error?\00"
@.proc.259 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.258, ptr null, i64 0 }
@"clo.scheme.base:code:read-error?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-error?" to i64)], align 8
@.str.proc.260 = private unnamed_addr constant [12 x i8] c"file-error?\00"
@.proc.261 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.260, ptr null, i64 0 }
@.str.sym.262 = private unnamed_addr constant [5 x i8] c"file\00"
@.sym.slot.263 = private global i64 0, align 8
@"clo.scheme.base:code:file-error?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:file-error?" to i64)], align 8
@.str.proc.264 = private unnamed_addr constant [15 x i8] c"make-parameter\00"
@.proc.265 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.264, ptr null, i64 0 }
@"clo.scheme.base:code_714" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_714" to i64)], align 8
@"clo.scheme.base:code_716" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_716" to i64)], align 8
@"clo.scheme.base:code:make-parameter" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:make-parameter" to i64)], align 8
@"clo.scheme.base:code_734" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_734" to i64)], align 8
@"clo.scheme.base:code_738" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_738" to i64)], align 8
@.str.proc.266 = private unnamed_addr constant [16 x i8] c"with-parameters\00"
@.proc.267 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.266, ptr null, i64 0 }
@"clo.scheme.base:code_730" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_730" to i64)], align 8
@"clo.scheme.base:code:with-parameters" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:with-parameters" to i64)], align 8
@.str.proc.268 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.269 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.268, ptr null, i64 0 }
@.str.proc.270 = private unnamed_addr constant [13 x i8] c"list->vector\00"
@.proc.271 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.270, ptr null, i64 0 }
@"clo.scheme.base:code:list->vector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:list->vector" to i64)], align 8
@.str.proc.272 = private unnamed_addr constant [7 x i8] c"vector\00"
@.proc.273 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.272, ptr null, i64 0 }
@"clo.scheme.base:code:vector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector" to i64)], align 8
@.str.proc.274 = private unnamed_addr constant [11 x i8] c"bytevector\00"
@.proc.275 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.274, ptr null, i64 0 }
@"clo.scheme.base:code:bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:bytevector" to i64)], align 8
@.str.proc.276 = private unnamed_addr constant [10 x i8] c"rng-start\00"
@.proc.277 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.276, ptr null, i64 0 }
@"clo.scheme.base:code:rng-start" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rng-start" to i64)], align 8
@.str.proc.278 = private unnamed_addr constant [8 x i8] c"rng-end\00"
@.proc.279 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.278, ptr null, i64 0 }
@"clo.scheme.base:code:rng-end" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rng-end" to i64)], align 8
@.str.proc.280 = private unnamed_addr constant [10 x i8] c"rng-check\00"
@.proc.281 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.280, ptr null, i64 0 }
@.str.lit.282 = private unnamed_addr constant [20 x i8] c"range out of bounds\00"
@.str.obj.283 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 19, i64 19, ptr @.str.lit.282, ptr null }, align 8
@"clo.scheme.base:code:rng-check" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rng-check" to i64)], align 8
@.str.proc.284 = private unnamed_addr constant [10 x i8] c"mut-check\00"
@.proc.285 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.284, ptr null, i64 0 }
@"clo.scheme.base:code:mut-check" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:mut-check" to i64)], align 8
@.str.proc.286 = private unnamed_addr constant [5 x i8] c"assv\00"
@.proc.287 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.286, ptr null, i64 0 }
@"clo.scheme.base:code:assv" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:assv" to i64)], align 8
@.str.proc.288 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.289 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.288, ptr null, i64 0 }
@.str.proc.290 = private unnamed_addr constant [10 x i8] c"list-copy\00"
@.proc.291 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.290, ptr null, i64 0 }
@"clo.scheme.base:code:list-copy" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:list-copy" to i64)], align 8
@.str.proc.292 = private unnamed_addr constant [10 x i8] c"boolean=?\00"
@.proc.293 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.292, ptr null, i64 0 }
@"clo.scheme.base:code:boolean=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:boolean=?" to i64)], align 8
@.str.proc.294 = private unnamed_addr constant [9 x i8] c"symbol=?\00"
@.proc.295 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.294, ptr null, i64 0 }
@"clo.scheme.base:code:symbol=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:symbol=?" to i64)], align 8
@.str.proc.296 = private unnamed_addr constant [11 x i8] c"eqv-chain?\00"
@.proc.297 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.296, ptr null, i64 0 }
@"clo.scheme.base:code:eqv-chain?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:eqv-chain?" to i64)], align 8
@.str.proc.298 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.299 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.298, ptr null, i64 0 }
@.str.proc.300 = private unnamed_addr constant [8 x i8] c"str-cmp\00"
@.proc.301 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.300, ptr null, i64 0 }
@"clo.scheme.base:code:str-cmp" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-cmp" to i64)], align 8
@.str.proc.302 = private unnamed_addr constant [11 x i8] c"str-chain?\00"
@.proc.303 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.302, ptr null, i64 0 }
@"clo.scheme.base:code:str-chain?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-chain?" to i64)], align 8
@.str.proc.304 = private unnamed_addr constant [16 x i8] c"str-chain-list?\00"
@.proc.305 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.304, ptr null, i64 0 }
@"clo.scheme.base:code:str-chain-list?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-chain-list?" to i64)], align 8
@.str.proc.306 = private unnamed_addr constant [9 x i8] c"string<?\00"
@.proc.307 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.306, ptr null, i64 0 }
@"clo.scheme.base:code_839" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_839" to i64)], align 8
@"clo.scheme.base:code:string<?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string<?" to i64)], align 8
@.str.proc.308 = private unnamed_addr constant [9 x i8] c"string>?\00"
@.proc.309 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.308, ptr null, i64 0 }
@"clo.scheme.base:code_847" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_847" to i64)], align 8
@"clo.scheme.base:code:string>?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string>?" to i64)], align 8
@.str.proc.310 = private unnamed_addr constant [10 x i8] c"string<=?\00"
@.proc.311 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.310, ptr null, i64 0 }
@"clo.scheme.base:code_855" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_855" to i64)], align 8
@"clo.scheme.base:code:string<=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string<=?" to i64)], align 8
@.str.proc.312 = private unnamed_addr constant [10 x i8] c"string>=?\00"
@.proc.313 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.312, ptr null, i64 0 }
@"clo.scheme.base:code_863" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code_863" to i64)], align 8
@"clo.scheme.base:code:string>=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string>=?" to i64)], align 8
@.str.proc.314 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.315 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.314, ptr null, i64 0 }
@.str.proc.316 = private unnamed_addr constant [13 x i8] c"vector->list\00"
@.proc.317 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.316, ptr null, i64 0 }
@.str.sym.318 = private unnamed_addr constant [13 x i8] c"vector->list\00"
@.sym.slot.319 = private global i64 0, align 8
@"clo.scheme.base:code:vector->list" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector->list" to i64)], align 8
@.str.proc.320 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.321 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.320, ptr null, i64 0 }
@.str.proc.322 = private unnamed_addr constant [12 x i8] c"vector-copy\00"
@.proc.323 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.322, ptr null, i64 0 }
@.str.sym.324 = private unnamed_addr constant [12 x i8] c"vector-copy\00"
@.sym.slot.325 = private global i64 0, align 8
@"clo.scheme.base:code:vector-copy" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-copy" to i64)], align 8
@.str.proc.326 = private unnamed_addr constant [6 x i8] c"inner\00"
@.proc.327 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.326, ptr null, i64 0 }
@.str.proc.328 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.329 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.328, ptr null, i64 0 }
@.str.proc.330 = private unnamed_addr constant [14 x i8] c"vector-append\00"
@.proc.331 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.330, ptr null, i64 0 }
@"clo.scheme.base:code:vector-append" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-append" to i64)], align 8
@.str.proc.332 = private unnamed_addr constant [10 x i8] c"vec-total\00"
@.proc.333 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.332, ptr null, i64 0 }
@"clo.scheme.base:code:vec-total" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vec-total" to i64)], align 8
@.str.proc.334 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.335 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.334, ptr null, i64 0 }
@.str.proc.336 = private unnamed_addr constant [13 x i8] c"vector-fill!\00"
@.proc.337 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.336, ptr null, i64 0 }
@.str.sym.338 = private unnamed_addr constant [13 x i8] c"vector-fill!\00"
@.sym.slot.339 = private global i64 0, align 8
@.str.lit.340 = private unnamed_addr constant [31 x i8] c"vector-fill!: immutable vector\00"
@.str.obj.341 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 30, i64 30, ptr @.str.lit.340, ptr null }, align 8
@"clo.scheme.base:code:vector-fill!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-fill!" to i64)], align 8
@.str.proc.342 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.343 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.342, ptr null, i64 0 }
@.str.proc.344 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.345 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.344, ptr null, i64 0 }
@.str.proc.346 = private unnamed_addr constant [13 x i8] c"vector-copy!\00"
@.proc.347 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.346, ptr null, i64 0 }
@.str.sym.348 = private unnamed_addr constant [13 x i8] c"vector-copy!\00"
@.sym.slot.349 = private global i64 0, align 8
@.str.lit.350 = private unnamed_addr constant [31 x i8] c"vector-copy!: immutable vector\00"
@.str.obj.351 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 30, i64 30, ptr @.str.lit.350, ptr null }, align 8
@"clo.scheme.base:code:vector-copy!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-copy!" to i64)], align 8
@.str.proc.352 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.353 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.352, ptr null, i64 0 }
@.str.proc.354 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.355 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.354, ptr null, i64 0 }
@.str.proc.356 = private unnamed_addr constant [11 x i8] c"vector-map\00"
@.proc.357 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.356, ptr null, i64 0 }
@"clo.scheme.base:code:vector-map" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-map" to i64)], align 8
@.str.proc.358 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.359 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.358, ptr null, i64 0 }
@.str.proc.360 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.361 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.360, ptr null, i64 0 }
@.str.proc.362 = private unnamed_addr constant [16 x i8] c"vector-for-each\00"
@.proc.363 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.362, ptr null, i64 0 }
@"clo.scheme.base:code:vector-for-each" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector-for-each" to i64)], align 8
@.str.proc.364 = private unnamed_addr constant [12 x i8] c"vec-min-len\00"
@.proc.365 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.364, ptr null, i64 0 }
@"clo.scheme.base:code:vec-min-len" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vec-min-len" to i64)], align 8
@.str.proc.366 = private unnamed_addr constant [8 x i8] c"vec-nth\00"
@.proc.367 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.366, ptr null, i64 0 }
@"clo.scheme.base:code:vec-nth" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vec-nth" to i64)], align 8
@.str.proc.368 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.369 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.368, ptr null, i64 0 }
@.str.proc.370 = private unnamed_addr constant [15 x i8] c"string->vector\00"
@.proc.371 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.370, ptr null, i64 0 }
@.str.sym.372 = private unnamed_addr constant [15 x i8] c"string->vector\00"
@.sym.slot.373 = private global i64 0, align 8
@"clo.scheme.base:code:string->vector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string->vector" to i64)], align 8
@.str.proc.374 = private unnamed_addr constant [15 x i8] c"vector->string\00"
@.proc.375 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.374, ptr null, i64 0 }
@.str.sym.376 = private unnamed_addr constant [15 x i8] c"vector->string\00"
@.sym.slot.377 = private global i64 0, align 8
@"clo.scheme.base:code:vector->string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:vector->string" to i64)], align 8
@.str.proc.378 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.379 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.378, ptr null, i64 0 }
@.str.proc.380 = private unnamed_addr constant [11 x i8] c"string-map\00"
@.proc.381 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.380, ptr null, i64 0 }
@"clo.scheme.base:code:string-map" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string-map" to i64)], align 8
@.str.proc.382 = private unnamed_addr constant [13 x i8] c"str-map-call\00"
@.proc.383 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.382, ptr null, i64 0 }
@"clo.scheme.base:code:str-map-call" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-map-call" to i64)], align 8
@.str.proc.384 = private unnamed_addr constant [14 x i8] c"str-map-piece\00"
@.proc.385 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.384, ptr null, i64 0 }
@.str.lit.386 = private unnamed_addr constant [65 x i8] c"string-map: procedure returned a non-character, non-string value\00"
@.str.obj.387 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 64, i64 64, ptr @.str.lit.386, ptr null }, align 8
@"clo.scheme.base:code:str-map-piece" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-map-piece" to i64)], align 8
@.str.proc.388 = private unnamed_addr constant [13 x i8] c"str-map-rest\00"
@.proc.389 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.388, ptr null, i64 0 }
@"clo.scheme.base:code:str-map-rest" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-map-rest" to i64)], align 8
@.str.proc.390 = private unnamed_addr constant [5 x i8] c"copy\00"
@.proc.391 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.390, ptr null, i64 0 }
@.str.proc.392 = private unnamed_addr constant [5 x i8] c"fill\00"
@.proc.393 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.392, ptr null, i64 0 }
@.str.proc.394 = private unnamed_addr constant [19 x i8] c"str-concat-reverse\00"
@.proc.395 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.394, ptr null, i64 0 }
@"clo.scheme.base:code:str-concat-reverse" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-concat-reverse" to i64)], align 8
@.str.proc.396 = private unnamed_addr constant [17 x i8] c"str-total-length\00"
@.proc.397 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.396, ptr null, i64 0 }
@"clo.scheme.base:code:str-total-length" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-total-length" to i64)], align 8
@.str.proc.398 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.399 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.398, ptr null, i64 0 }
@.str.proc.400 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.401 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.400, ptr null, i64 0 }
@.str.proc.402 = private unnamed_addr constant [16 x i8] c"string-for-each\00"
@.proc.403 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.402, ptr null, i64 0 }
@"clo.scheme.base:code:string-for-each" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string-for-each" to i64)], align 8
@.str.proc.404 = private unnamed_addr constant [12 x i8] c"str-min-len\00"
@.proc.405 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.404, ptr null, i64 0 }
@"clo.scheme.base:code:str-min-len" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-min-len" to i64)], align 8
@.str.proc.406 = private unnamed_addr constant [8 x i8] c"str-nth\00"
@.proc.407 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.406, ptr null, i64 0 }
@"clo.scheme.base:code:str-nth" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:str-nth" to i64)], align 8
@.str.proc.408 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.409 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.408, ptr null, i64 0 }
@.str.proc.410 = private unnamed_addr constant [13 x i8] c"string-fill!\00"
@.proc.411 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.410, ptr null, i64 0 }
@.str.sym.412 = private unnamed_addr constant [13 x i8] c"string-fill!\00"
@.sym.slot.413 = private global i64 0, align 8
@.str.lit.414 = private unnamed_addr constant [31 x i8] c"string-fill!: immutable string\00"
@.str.obj.415 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 30, i64 30, ptr @.str.lit.414, ptr null }, align 8
@"clo.scheme.base:code:string-fill!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string-fill!" to i64)], align 8
@.str.proc.416 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.417 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.416, ptr null, i64 0 }
@.str.proc.418 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.419 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.418, ptr null, i64 0 }
@.str.proc.420 = private unnamed_addr constant [13 x i8] c"string-copy!\00"
@.proc.421 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.420, ptr null, i64 0 }
@.str.sym.422 = private unnamed_addr constant [13 x i8] c"string-copy!\00"
@.sym.slot.423 = private global i64 0, align 8
@.str.lit.424 = private unnamed_addr constant [31 x i8] c"string-copy!: immutable string\00"
@.str.obj.425 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 30, i64 30, ptr @.str.lit.424, ptr null }, align 8
@"clo.scheme.base:code:string-copy!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string-copy!" to i64)], align 8
@.str.proc.426 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.427 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.426, ptr null, i64 0 }
@.str.proc.428 = private unnamed_addr constant [16 x i8] c"bytevector-copy\00"
@.proc.429 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.428, ptr null, i64 0 }
@.str.sym.430 = private unnamed_addr constant [16 x i8] c"bytevector-copy\00"
@.sym.slot.431 = private global i64 0, align 8
@"clo.scheme.base:code:bytevector-copy" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:bytevector-copy" to i64)], align 8
@.str.proc.432 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.433 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.432, ptr null, i64 0 }
@.str.proc.434 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.435 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.434, ptr null, i64 0 }
@.str.proc.436 = private unnamed_addr constant [17 x i8] c"bytevector-copy!\00"
@.proc.437 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.436, ptr null, i64 0 }
@.str.sym.438 = private unnamed_addr constant [17 x i8] c"bytevector-copy!\00"
@.sym.slot.439 = private global i64 0, align 8
@.str.lit.440 = private unnamed_addr constant [39 x i8] c"bytevector-copy!: immutable bytevector\00"
@.str.obj.441 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 38, i64 38, ptr @.str.lit.440, ptr null }, align 8
@"clo.scheme.base:code:bytevector-copy!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:bytevector-copy!" to i64)], align 8
@.str.proc.442 = private unnamed_addr constant [6 x i8] c"inner\00"
@.proc.443 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.442, ptr null, i64 0 }
@.str.proc.444 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.445 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.444, ptr null, i64 0 }
@.str.proc.446 = private unnamed_addr constant [18 x i8] c"bytevector-append\00"
@.proc.447 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.446, ptr null, i64 0 }
@"clo.scheme.base:code:bytevector-append" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:bytevector-append" to i64)], align 8
@.str.proc.448 = private unnamed_addr constant [9 x i8] c"bv-total\00"
@.proc.449 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.448, ptr null, i64 0 }
@"clo.scheme.base:code:bv-total" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:bv-total" to i64)], align 8
@.str.proc.450 = private unnamed_addr constant [12 x i8] c"rationalize\00"
@.proc.451 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.450, ptr null, i64 0 }
@"clo.scheme.base:code:rationalize" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rationalize" to i64)], align 8
@.str.proc.452 = private unnamed_addr constant [10 x i8] c"rat-exact\00"
@.proc.453 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.452, ptr null, i64 0 }
@.str.lit.454 = private unnamed_addr constant [70 x i8] c"rationalize: no exact rational in range (Emit has no exact rationals)\00"
@.str.obj.455 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 69, i64 69, ptr @.str.lit.454, ptr null }, align 8
@"clo.scheme.base:code:rat-exact" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-exact" to i64)], align 8
@.str.proc.456 = private unnamed_addr constant [9 x i8] c"rat-ceil\00"
@.proc.457 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.456, ptr null, i64 0 }
@"clo.scheme.base:code:rat-ceil" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-ceil" to i64)], align 8
@.str.proc.458 = private unnamed_addr constant [10 x i8] c"rat-floor\00"
@.proc.459 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.458, ptr null, i64 0 }
@"clo.scheme.base:code:rat-floor" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-floor" to i64)], align 8
@.str.proc.460 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.461 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.460, ptr null, i64 0 }
@.str.lit.462 = private unnamed_addr constant [60 x i8] c"rationalize: no rational found within the denominator limit\00"
@.str.obj.463 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 59, i64 59, ptr @.str.lit.462, ptr null }, align 8
@.str.proc.464 = private unnamed_addr constant [12 x i8] c"rat-inexact\00"
@.proc.465 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.464, ptr null, i64 0 }
@.flo.466 = private constant { i64, double } { i64 8, double 0.0 }, align 8
@"clo.scheme.base:code:rat-inexact" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-inexact" to i64)], align 8
@.str.proc.467 = private unnamed_addr constant [11 x i8] c"rat-num-in\00"
@.proc.468 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.467, ptr null, i64 0 }
@"clo.scheme.base:code:rat-num-in" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-num-in" to i64)], align 8
@.str.proc.469 = private unnamed_addr constant [13 x i8] c"rat-ceil-flo\00"
@.proc.470 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.469, ptr null, i64 0 }
@"clo.scheme.base:code:rat-ceil-flo" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rat-ceil-flo" to i64)], align 8
@.str.proc.471 = private unnamed_addr constant [7 x i8] c"values\00"
@.proc.472 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.471, ptr null, i64 0 }
@"clo.scheme.base:code:values" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:values" to i64)], align 8
@.str.proc.473 = private unnamed_addr constant [17 x i8] c"call-with-values\00"
@.proc.474 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.473, ptr null, i64 0 }
@"clo.scheme.base:code:call-with-values" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:call-with-values" to i64)], align 8
@.str.proc.475 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.476 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.475, ptr null, i64 0 }
@.str.lit.477 = private unnamed_addr constant [2 x i8] c":\00"
@.str.obj.478 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 1, i64 1, ptr @.str.lit.477, ptr null }, align 8
@.str.lit.479 = private unnamed_addr constant [9 x i8] c": read: \00"
@.str.obj.480 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 8, i64 8, ptr @.str.lit.479, ptr null }, align 8
@.str.proc.481 = private unnamed_addr constant [10 x i8] c"rd-report\00"
@.proc.482 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.481, ptr null, i64 0 }
@.str.sym.483 = private unnamed_addr constant [17 x i8] c"rd-block-comment\00"
@.sym.slot.484 = private global i64 0, align 8
@.str.lit.485 = private unnamed_addr constant [30 x i8] c"unterminated block comment #|\00"
@.str.obj.486 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 29, i64 29, ptr @.str.lit.485, ptr null }, align 8
@.str.lit.487 = private unnamed_addr constant [17 x i8] c" opened at index\00"
@.str.obj.488 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 16, i64 16, ptr @.str.lit.487, ptr null }, align 8
@.str.sym.489 = private unnamed_addr constant [7 x i8] c"rd-bar\00"
@.sym.slot.490 = private global i64 0, align 8
@.str.lit.491 = private unnamed_addr constant [26 x i8] c"unterminated |identifier|\00"
@.str.obj.492 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 25, i64 25, ptr @.str.lit.491, ptr null }, align 8
@.str.sym.493 = private unnamed_addr constant [21 x i8] c"rd-unterminated-list\00"
@.sym.slot.494 = private global i64 0, align 8
@.str.lit.495 = private unnamed_addr constant [14 x i8] c"unterminated \00"
@.str.obj.496 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 13, i64 13, ptr @.str.lit.495, ptr null }, align 8
@.str.lit.497 = private unnamed_addr constant [7 x i8] c"list [\00"
@.str.obj.498 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 6, i64 6, ptr @.str.lit.497, ptr null }, align 8
@.str.lit.499 = private unnamed_addr constant [16 x i8] c"bytevector #u8(\00"
@.str.obj.500 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 15, i64 15, ptr @.str.lit.499, ptr null }, align 8
@.str.lit.501 = private unnamed_addr constant [10 x i8] c"vector #(\00"
@.str.obj.502 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 9, i64 9, ptr @.str.lit.501, ptr null }, align 8
@.str.lit.503 = private unnamed_addr constant [7 x i8] c"list (\00"
@.str.obj.504 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 6, i64 6, ptr @.str.lit.503, ptr null }, align 8
@.str.sym.505 = private unnamed_addr constant [23 x i8] c"rd-unterminated-string\00"
@.sym.slot.506 = private global i64 0, align 8
@.str.lit.507 = private unnamed_addr constant [22 x i8] c"unterminated string \22\00"
@.str.obj.508 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 21, i64 21, ptr @.str.lit.507, ptr null }, align 8
@.str.sym.509 = private unnamed_addr constant [13 x i8] c"rd-char-name\00"
@.sym.slot.510 = private global i64 0, align 8
@.str.lit.511 = private unnamed_addr constant [23 x i8] c"unknown character name\00"
@.str.obj.512 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 22, i64 22, ptr @.str.lit.511, ptr null }, align 8
@.str.sym.513 = private unnamed_addr constant [14 x i8] c"rd-hash-token\00"
@.sym.slot.514 = private global i64 0, align 8
@.str.lit.515 = private unnamed_addr constant [45 x i8] c"not a boolean; write #t, #true, #f or #false\00"
@.str.obj.516 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 44, i64 44, ptr @.str.lit.515, ptr null }, align 8
@.str.sym.517 = private unnamed_addr constant [19 x i8] c"rd-label-duplicate\00"
@.sym.slot.518 = private global i64 0, align 8
@.str.lit.519 = private unnamed_addr constant [22 x i8] c"duplicate datum label\00"
@.str.obj.520 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 21, i64 21, ptr @.str.lit.519, ptr null }, align 8
@.str.sym.521 = private unnamed_addr constant [20 x i8] c"rd-label-unresolved\00"
@.sym.slot.522 = private global i64 0, align 8
@.str.lit.523 = private unnamed_addr constant [48 x i8] c"datum label reference has no earlier definition\00"
@.str.obj.524 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 47, i64 47, ptr @.str.lit.523, ptr null }, align 8
@.str.sym.525 = private unnamed_addr constant [14 x i8] c"rd-label-self\00"
@.sym.slot.526 = private global i64 0, align 8
@.str.lit.527 = private unnamed_addr constant [56 x i8] c"datum label cannot be defined as only its own reference\00"
@.str.obj.528 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 55, i64 55, ptr @.str.lit.527, ptr null }, align 8
@.str.sym.529 = private unnamed_addr constant [9 x i8] c"rd-label\00"
@.sym.slot.530 = private global i64 0, align 8
@.str.lit.531 = private unnamed_addr constant [22 x i8] c"malformed datum label\00"
@.str.obj.532 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 21, i64 21, ptr @.str.lit.531, ptr null }, align 8
@.str.sym.533 = private unnamed_addr constant [7 x i8] c"rd-eof\00"
@.sym.slot.534 = private global i64 0, align 8
@.str.lit.535 = private unnamed_addr constant [40 x i8] c"end of input where a datum was expected\00"
@.str.obj.536 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 39, i64 39, ptr @.str.lit.535, ptr null }, align 8
@.str.lit.537 = private unnamed_addr constant [11 x i8] c", at index\00"
@.str.obj.538 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 10, i64 10, ptr @.str.lit.537, ptr null }, align 8
@.str.sym.539 = private unnamed_addr constant [14 x i8] c"rd-unexpected\00"
@.sym.slot.540 = private global i64 0, align 8
@.str.lit.541 = private unnamed_addr constant [14 x i8] c"no datum here\00"
@.str.obj.542 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 13, i64 13, ptr @.str.lit.541, ptr null }, align 8
@.str.sym.543 = private unnamed_addr constant [12 x i8] c"rd-rational\00"
@.sym.slot.544 = private global i64 0, align 8
@.str.lit.545 = private unnamed_addr constant [57 x i8] c"rational literal syntax is not supported -- Emit has no \00"
@.str.obj.546 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 56, i64 56, ptr @.str.lit.545, ptr null }, align 8
@.str.lit.547 = private unnamed_addr constant [39 x i8] c"exact rationals; write 0.5, or (/ 1 2)\00"
@.str.obj.548 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 38, i64 38, ptr @.str.lit.547, ptr null }, align 8
@.str.lit.549 = private unnamed_addr constant [20 x i8] c"unrecognized syntax\00"
@.str.obj.550 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 19, i64 19, ptr @.str.lit.549, ptr null }, align 8
@"clo.scheme.base:code:rd-report" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:rd-report" to i64)], align 8
@.str.proc.551 = private unnamed_addr constant [6 x i8] c"port?\00"
@.proc.552 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.551, ptr null, i64 0 }
@"clo.scheme.base:code:port?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:port?" to i64)], align 8
@.str.proc.553 = private unnamed_addr constant [12 x i8] c"input-port?\00"
@.proc.554 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.553, ptr null, i64 0 }
@"clo.scheme.base:code:input-port?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:input-port?" to i64)], align 8
@.str.proc.555 = private unnamed_addr constant [13 x i8] c"output-port?\00"
@.proc.556 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.555, ptr null, i64 0 }
@"clo.scheme.base:code:output-port?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:output-port?" to i64)], align 8
@.str.proc.557 = private unnamed_addr constant [14 x i8] c"textual-port?\00"
@.proc.558 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.557, ptr null, i64 0 }
@"clo.scheme.base:code:textual-port?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:textual-port?" to i64)], align 8
@.str.proc.559 = private unnamed_addr constant [13 x i8] c"binary-port?\00"
@.proc.560 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.559, ptr null, i64 0 }
@"clo.scheme.base:code:binary-port?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:binary-port?" to i64)], align 8
@.str.proc.561 = private unnamed_addr constant [17 x i8] c"input-port-open?\00"
@.proc.562 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.561, ptr null, i64 0 }
@"clo.scheme.base:code:input-port-open?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:input-port-open?" to i64)], align 8
@.str.proc.563 = private unnamed_addr constant [18 x i8] c"output-port-open?\00"
@.proc.564 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.563, ptr null, i64 0 }
@"clo.scheme.base:code:output-port-open?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:output-port-open?" to i64)], align 8
@.str.proc.565 = private unnamed_addr constant [18 x i8] c"%check-input-port\00"
@.proc.566 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.565, ptr null, i64 0 }
@.str.lit.567 = private unnamed_addr constant [18 x i8] c"not an input port\00"
@.str.obj.568 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 17, i64 17, ptr @.str.lit.567, ptr null }, align 8
@.str.lit.569 = private unnamed_addr constant [15 x i8] c"port is closed\00"
@.str.obj.570 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 14, i64 14, ptr @.str.lit.569, ptr null }, align 8
@.str.lit.571 = private unnamed_addr constant [45 x i8] c"binary port where a textual port is required\00"
@.str.obj.572 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 44, i64 44, ptr @.str.lit.571, ptr null }, align 8
@"clo.scheme.base:code:%check-input-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%check-input-port" to i64)], align 8
@.str.proc.573 = private unnamed_addr constant [17 x i8] c"%input-port-arg1\00"
@.proc.574 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.573, ptr null, i64 0 }
@.str.lit.575 = private unnamed_addr constant [19 x i8] c"too many arguments\00"
@.str.obj.576 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 18, i64 18, ptr @.str.lit.575, ptr null }, align 8
@"clo.scheme.base:code:%input-port-arg1" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%input-port-arg1" to i64)], align 8
@.str.proc.577 = private unnamed_addr constant [19 x i8] c"%check-output-port\00"
@.proc.578 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.577, ptr null, i64 0 }
@.str.lit.579 = private unnamed_addr constant [19 x i8] c"not an output port\00"
@.str.obj.580 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 18, i64 18, ptr @.str.lit.579, ptr null }, align 8
@"clo.scheme.base:code:%check-output-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%check-output-port" to i64)], align 8
@.str.proc.581 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.582 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.581, ptr null, i64 0 }
@.str.proc.583 = private unnamed_addr constant [14 x i8] c"%stdin-source\00"
@.proc.584 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.583, ptr null, i64 0 }
@"clo.scheme.base:code:%stdin-source" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%stdin-source" to i64)], align 8
@.str.proc.585 = private unnamed_addr constant [18 x i8] c"open-input-string\00"
@.proc.586 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.585, ptr null, i64 0 }
@"clo.scheme.base:code:open-input-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:open-input-string" to i64)], align 8
@.str.proc.587 = private unnamed_addr constant [11 x i8] c"%port-has?\00"
@.proc.588 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.587, ptr null, i64 0 }
@"clo.scheme.base:code:%port-has?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%port-has?" to i64)], align 8
@.str.proc.589 = private unnamed_addr constant [14 x i8] c"%port-at-eof?\00"
@.proc.590 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.589, ptr null, i64 0 }
@"clo.scheme.base:code:%port-at-eof?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%port-at-eof?" to i64)], align 8
@.str.proc.591 = private unnamed_addr constant [10 x i8] c"read-char\00"
@.proc.592 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.591, ptr null, i64 0 }
@.str.sym.593 = private unnamed_addr constant [10 x i8] c"read-char\00"
@.sym.slot.594 = private global i64 0, align 8
@"clo.scheme.base:code:read-char" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-char" to i64)], align 8
@.str.proc.595 = private unnamed_addr constant [10 x i8] c"peek-char\00"
@.proc.596 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.595, ptr null, i64 0 }
@.str.sym.597 = private unnamed_addr constant [10 x i8] c"peek-char\00"
@.sym.slot.598 = private global i64 0, align 8
@"clo.scheme.base:code:peek-char" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:peek-char" to i64)], align 8
@.str.proc.599 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.600 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.599, ptr null, i64 0 }
@.str.proc.601 = private unnamed_addr constant [10 x i8] c"read-line\00"
@.proc.602 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.601, ptr null, i64 0 }
@.str.sym.603 = private unnamed_addr constant [10 x i8] c"read-line\00"
@.sym.slot.604 = private global i64 0, align 8
@"clo.scheme.base:code:read-line" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-line" to i64)], align 8
@.str.proc.605 = private unnamed_addr constant [12 x i8] c"read-string\00"
@.proc.606 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.605, ptr null, i64 0 }
@.str.sym.607 = private unnamed_addr constant [12 x i8] c"read-string\00"
@.sym.slot.608 = private global i64 0, align 8
@"clo.scheme.base:code:read-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-string" to i64)], align 8
@.str.proc.609 = private unnamed_addr constant [19 x i8] c"open-output-string\00"
@.proc.610 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.609, ptr null, i64 0 }
@.str.sym.611 = private unnamed_addr constant [19 x i8] c"open-output-string\00"
@.sym.slot.612 = private global i64 0, align 8
@.str.lit.613 = private unnamed_addr constant [34 x i8] c"cannot open an output string port\00"
@.str.obj.614 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 33, i64 33, ptr @.str.lit.613, ptr null }, align 8
@"clo.scheme.base:code:open-output-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:open-output-string" to i64)], align 8
@.str.proc.615 = private unnamed_addr constant [18 x i8] c"get-output-string\00"
@.proc.616 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.615, ptr null, i64 0 }
@.str.sym.617 = private unnamed_addr constant [18 x i8] c"get-output-string\00"
@.sym.slot.618 = private global i64 0, align 8
@.str.lit.619 = private unnamed_addr constant [18 x i8] c"not a string port\00"
@.str.obj.620 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 17, i64 17, ptr @.str.lit.619, ptr null }, align 8
@"clo.scheme.base:code:get-output-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:get-output-string" to i64)], align 8
@.str.proc.621 = private unnamed_addr constant [18 x i8] c"flush-output-port\00"
@.proc.622 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.621, ptr null, i64 0 }
@.str.sym.623 = private unnamed_addr constant [18 x i8] c"flush-output-port\00"
@.sym.slot.624 = private global i64 0, align 8
@"clo.scheme.base:code:flush-output-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:flush-output-port" to i64)], align 8
@.str.proc.625 = private unnamed_addr constant [11 x i8] c"close-port\00"
@.proc.626 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.625, ptr null, i64 0 }
@.str.sym.627 = private unnamed_addr constant [11 x i8] c"close-port\00"
@.sym.slot.628 = private global i64 0, align 8
@.str.lit.629 = private unnamed_addr constant [11 x i8] c"not a port\00"
@.str.obj.630 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 10, i64 10, ptr @.str.lit.629, ptr null }, align 8
@"clo.scheme.base:code:close-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:close-port" to i64)], align 8
@.str.proc.631 = private unnamed_addr constant [17 x i8] c"close-input-port\00"
@.proc.632 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.631, ptr null, i64 0 }
@.str.sym.633 = private unnamed_addr constant [17 x i8] c"close-input-port\00"
@.sym.slot.634 = private global i64 0, align 8
@"clo.scheme.base:code:close-input-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:close-input-port" to i64)], align 8
@.str.proc.635 = private unnamed_addr constant [18 x i8] c"close-output-port\00"
@.proc.636 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.635, ptr null, i64 0 }
@.str.sym.637 = private unnamed_addr constant [18 x i8] c"close-output-port\00"
@.sym.slot.638 = private global i64 0, align 8
@"clo.scheme.base:code:close-output-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:close-output-port" to i64)], align 8
@.str.proc.639 = private unnamed_addr constant [12 x i8] c"char-ready?\00"
@.proc.640 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.639, ptr null, i64 0 }
@.str.sym.641 = private unnamed_addr constant [12 x i8] c"char-ready?\00"
@.sym.slot.642 = private global i64 0, align 8
@"clo.scheme.base:code:char-ready?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:char-ready?" to i64)], align 8
@.str.proc.643 = private unnamed_addr constant [10 x i8] c"u8-ready?\00"
@.proc.644 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.643, ptr null, i64 0 }
@.str.sym.645 = private unnamed_addr constant [10 x i8] c"u8-ready?\00"
@.sym.slot.646 = private global i64 0, align 8
@"clo.scheme.base:code:u8-ready?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:u8-ready?" to i64)], align 8
@.str.proc.647 = private unnamed_addr constant [19 x i8] c"%check-binary-port\00"
@.proc.648 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.647, ptr null, i64 0 }
@.str.lit.649 = private unnamed_addr constant [45 x i8] c"textual port where a binary port is required\00"
@.str.obj.650 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 44, i64 44, ptr @.str.lit.649, ptr null }, align 8
@"clo.scheme.base:code:%check-binary-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%check-binary-port" to i64)], align 8
@.str.proc.651 = private unnamed_addr constant [18 x i8] c"%binary-input-arg\00"
@.proc.652 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.651, ptr null, i64 0 }
@"clo.scheme.base:code:%binary-input-arg" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%binary-input-arg" to i64)], align 8
@.str.proc.653 = private unnamed_addr constant [19 x i8] c"%binary-output-arg\00"
@.proc.654 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.653, ptr null, i64 0 }
@"clo.scheme.base:code:%binary-output-arg" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%binary-output-arg" to i64)], align 8
@.str.proc.655 = private unnamed_addr constant [12 x i8] c"%byte-range\00"
@.proc.656 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.655, ptr null, i64 0 }
@"clo.scheme.base:code:%byte-range" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%byte-range" to i64)], align 8
@.str.proc.657 = private unnamed_addr constant [22 x i8] c"open-input-bytevector\00"
@.proc.658 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.657, ptr null, i64 0 }
@.str.sym.659 = private unnamed_addr constant [22 x i8] c"open-input-bytevector\00"
@.sym.slot.660 = private global i64 0, align 8
@.str.lit.661 = private unnamed_addr constant [17 x i8] c"not a bytevector\00"
@.str.obj.662 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 16, i64 16, ptr @.str.lit.661, ptr null }, align 8
@"clo.scheme.base:code:open-input-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:open-input-bytevector" to i64)], align 8
@.str.proc.663 = private unnamed_addr constant [23 x i8] c"open-output-bytevector\00"
@.proc.664 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.663, ptr null, i64 0 }
@"clo.scheme.base:code:open-output-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:open-output-bytevector" to i64)], align 8
@.str.proc.665 = private unnamed_addr constant [22 x i8] c"get-output-bytevector\00"
@.proc.666 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.665, ptr null, i64 0 }
@.str.sym.667 = private unnamed_addr constant [22 x i8] c"get-output-bytevector\00"
@.sym.slot.668 = private global i64 0, align 8
@.str.lit.669 = private unnamed_addr constant [30 x i8] c"not an output bytevector port\00"
@.str.obj.670 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 29, i64 29, ptr @.str.lit.669, ptr null }, align 8
@"clo.scheme.base:code:get-output-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:get-output-bytevector" to i64)], align 8
@.str.proc.671 = private unnamed_addr constant [15 x i8] c"%byte-compact!\00"
@.proc.672 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.671, ptr null, i64 0 }
@"clo.scheme.base:code:%byte-compact!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%byte-compact!" to i64)], align 8
@.str.proc.673 = private unnamed_addr constant [11 x i8] c"%byte-has?\00"
@.proc.674 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.673, ptr null, i64 0 }
@"clo.scheme.base:code:%byte-has?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%byte-has?" to i64)], align 8
@.str.proc.675 = private unnamed_addr constant [14 x i8] c"%byte-at-eof?\00"
@.proc.676 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.675, ptr null, i64 0 }
@"clo.scheme.base:code:%byte-at-eof?" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%byte-at-eof?" to i64)], align 8
@.str.proc.677 = private unnamed_addr constant [8 x i8] c"read-u8\00"
@.proc.678 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.677, ptr null, i64 0 }
@.str.sym.679 = private unnamed_addr constant [8 x i8] c"read-u8\00"
@.sym.slot.680 = private global i64 0, align 8
@"clo.scheme.base:code:read-u8" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-u8" to i64)], align 8
@.str.proc.681 = private unnamed_addr constant [8 x i8] c"peek-u8\00"
@.proc.682 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.681, ptr null, i64 0 }
@.str.sym.683 = private unnamed_addr constant [8 x i8] c"peek-u8\00"
@.sym.slot.684 = private global i64 0, align 8
@"clo.scheme.base:code:peek-u8" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:peek-u8" to i64)], align 8
@.str.proc.685 = private unnamed_addr constant [16 x i8] c"read-bytevector\00"
@.proc.686 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.685, ptr null, i64 0 }
@.str.sym.687 = private unnamed_addr constant [16 x i8] c"read-bytevector\00"
@.sym.slot.688 = private global i64 0, align 8
@"clo.scheme.base:code:read-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-bytevector" to i64)], align 8
@.str.proc.689 = private unnamed_addr constant [17 x i8] c"read-bytevector!\00"
@.proc.690 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.689, ptr null, i64 0 }
@.str.sym.691 = private unnamed_addr constant [17 x i8] c"read-bytevector!\00"
@.sym.slot.692 = private global i64 0, align 8
@"clo.scheme.base:code:read-bytevector!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:read-bytevector!" to i64)], align 8
@.str.proc.693 = private unnamed_addr constant [15 x i8] c"%byte-reserve!\00"
@.proc.694 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.693, ptr null, i64 0 }
@"clo.scheme.base:code:%byte-reserve!" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%byte-reserve!" to i64)], align 8
@.str.proc.695 = private unnamed_addr constant [20 x i8] c"%binary-file-handle\00"
@.proc.696 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.695, ptr null, i64 0 }
@"clo.scheme.base:code:%binary-file-handle" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:%binary-file-handle" to i64)], align 8
@.str.proc.697 = private unnamed_addr constant [9 x i8] c"write-u8\00"
@.proc.698 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.697, ptr null, i64 0 }
@.str.sym.699 = private unnamed_addr constant [9 x i8] c"write-u8\00"
@.sym.slot.700 = private global i64 0, align 8
@.str.lit.701 = private unnamed_addr constant [11 x i8] c"not a byte\00"
@.str.obj.702 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 10, i64 10, ptr @.str.lit.701, ptr null }, align 8
@.str.lit.703 = private unnamed_addr constant [18 x i8] c"cannot write file\00"
@.str.obj.704 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 17, i64 17, ptr @.str.lit.703, ptr null }, align 8
@"clo.scheme.base:code:write-u8" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:write-u8" to i64)], align 8
@.str.proc.705 = private unnamed_addr constant [17 x i8] c"write-bytevector\00"
@.proc.706 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.705, ptr null, i64 0 }
@.str.sym.707 = private unnamed_addr constant [17 x i8] c"write-bytevector\00"
@.sym.slot.708 = private global i64 0, align 8
@"clo.scheme.base:code:write-bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:write-bytevector" to i64)], align 8
@.str.proc.709 = private unnamed_addr constant [13 x i8] c"string->utf8\00"
@.proc.710 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.709, ptr null, i64 0 }
@"clo.scheme.base:code:string->utf8" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:string->utf8" to i64)], align 8
@.str.proc.711 = private unnamed_addr constant [13 x i8] c"utf8->string\00"
@.proc.712 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.711, ptr null, i64 0 }
@"clo.scheme.base:code:utf8->string" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:utf8->string" to i64)], align 8
@.str.proc.713 = private unnamed_addr constant [20 x i8] c"current-output-port\00"
@.proc.714 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.713, ptr null, i64 0 }
@"clo.scheme.base:code:current-output-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:current-output-port" to i64)], align 8
@.str.proc.715 = private unnamed_addr constant [19 x i8] c"current-error-port\00"
@.proc.716 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.715, ptr null, i64 0 }
@"clo.scheme.base:code:current-error-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:current-error-port" to i64)], align 8
@.str.proc.717 = private unnamed_addr constant [19 x i8] c"current-input-port\00"
@.proc.718 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.717, ptr null, i64 0 }
@"clo.scheme.base:code:current-input-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"scheme.base:code:current-input-port" to i64)], align 8
@.str.proc.719 = private unnamed_addr constant [15 x i8] c"call-with-port\00"
@.proc.720 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.719, ptr null, i64 0 }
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
  %t145 = call fastcc i64 @"scheme.base:code:%append2"(i64 %t144, i64 2, i64 %t143, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t146 = call i64 @rt_cdr(i64 %a1)
  %t147 = musttail call fastcc i64 @"scheme.base:code_295"(i64 %self, i64 2, i64 %t145, i64 %t146, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t147
}

define fastcc i64 @"scheme.base:code:append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t148 = icmp sge i64 %argc, 0
  br i1 %t148, label %argok54, label %arityerr53
arityerr53:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.25)
  unreachable
argok54:
  %t149 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t149
  %t150 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t150
  %t151 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t151
  %t152 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t152
  %t153 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t153
  %t154 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t154
  %t155 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t155
  %t156 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t156
  %t157 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t158 = call i64 @rt_null_p(i64 %t157)
  %t159 = icmp ne i64 %t158, 1
  br i1 %t159, label %then55, label %else56
then55:
  ret i64 2
else56:
  %t160 = load i64, ptr @"scheme.base:reverse"
  call void @rt_check_callable(i64 %t160)
  %t161 = call fastcc i64 @"scheme.base:code:reverse"(i64 %t160, i64 1, i64 %t157, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t162 = ptrtoint ptr @"clo.scheme.base:code_295" to i64
  %t163 = or i64 %t162, 4
  %t164 = call i64 @rt_car(i64 %t161)
  %t165 = call i64 @rt_cdr(i64 %t161)
  %t166 = musttail call fastcc i64 @"scheme.base:code_295"(i64 %t163, i64 2, i64 %t164, i64 %t165, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t166
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cappend"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t167 = call i64 @rt_null_p(i64 2)
  %t168 = icmp ne i64 %t167, 1
  br i1 %t168, label %then57, label %else58
then57:
  ret i64 2
else58:
  %t169 = load i64, ptr @"scheme.base:reverse"
  call void @rt_check_callable(i64 %t169)
  %t170 = call fastcc i64 @"scheme.base:code:reverse"(i64 %t169, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t171 = ptrtoint ptr @"clo.scheme.base:code_295" to i64
  %t172 = or i64 %t171, 4
  %t173 = call i64 @rt_car(i64 %t170)
  %t174 = call i64 @rt_cdr(i64 %t170)
  %t175 = musttail call fastcc i64 @"scheme.base:code_295"(i64 %t172, i64 2, i64 %t173, i64 %t174, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t175
}

define fastcc i64 @"scheme.base:code:%map1"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t179 = icmp eq i64 %argc, 2
  br i1 %t179, label %argok60, label %arityerr59
arityerr59:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.27)
  unreachable
argok60:
  %t180 = call i64 @rt_null_p(i64 %a1)
  %t181 = icmp ne i64 %t180, 1
  br i1 %t181, label %then61, label %else62
then61:
  ret i64 2
else62:
  %t182 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t183 = and i64 %a0, -8
  %t184 = inttoptr i64 %t183 to ptr
  %t185 = load i64, ptr %t184
  %t186 = inttoptr i64 %t185 to ptr
  %t187 = call fastcc i64%t186(i64 %a0, i64 1, i64 %t182, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t188 = call i64 @rt_cdr(i64 %a1)
  %t189 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t189)
  %t190 = call fastcc i64 @"scheme.base:code:%map1"(i64 %t189, i64 2, i64 %a0, i64 %t188, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t191 = call i64 @rt_cons(i64 %t187, i64 %t190)
  ret i64 %t191
}

define fastcc i64 @"scheme.base:code:%any-null?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t195 = icmp eq i64 %argc, 1
  br i1 %t195, label %argok64, label %arityerr63
arityerr63:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.29)
  unreachable
argok64:
  %t196 = call i64 @rt_null_p(i64 %a0)
  %t197 = icmp ne i64 %t196, 1
  br i1 %t197, label %then65, label %else66
then65:
  ret i64 1
else66:
  %t198 = call i64 @rt_car(i64 %a0)
  %t199 = call i64 @rt_null_p(i64 %t198)
  %t200 = icmp ne i64 %t199, 1
  br i1 %t200, label %then67, label %else68
then67:
  ret i64 257
else68:
  %t201 = call i64 @rt_cdr(i64 %a0)
  %t202 = load i64, ptr @"scheme.base:%any-null?"
  call void @rt_check_callable(i64 %t202)
  %t203 = musttail call fastcc i64 @"scheme.base:code:%any-null?"(i64 %t202, i64 1, i64 %t201, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t203
}

define fastcc i64 @"scheme.base:code_307"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t207 = icmp eq i64 %argc, 1
  br i1 %t207, label %argok70, label %arityerr69
arityerr69:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok70:
  %t208 = call i64 @rt_car(i64 %a0)
  ret i64 %t208
}

define fastcc i64 @"scheme.base:code_309"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t209 = icmp eq i64 %argc, 1
  br i1 %t209, label %argok72, label %arityerr71
arityerr71:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok72:
  %t210 = call i64 @rt_cdr(i64 %a0)
  ret i64 %t210
}

define fastcc i64 @"scheme.base:code:%mapn"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t211 = icmp eq i64 %argc, 2
  br i1 %t211, label %argok74, label %arityerr73
arityerr73:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.31)
  unreachable
argok74:
  %t212 = load i64, ptr @"scheme.base:%any-null?"
  call void @rt_check_callable(i64 %t212)
  %t213 = call fastcc i64 @"scheme.base:code:%any-null?"(i64 %t212, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t214 = icmp ne i64 %t213, 1
  br i1 %t214, label %then75, label %else76
then75:
  ret i64 2
else76:
  %t215 = ptrtoint ptr @"clo.scheme.base:code_307" to i64
  %t216 = or i64 %t215, 4
  %t217 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t217)
  %t218 = call fastcc i64 @"scheme.base:code:%map1"(i64 %t217, i64 2, i64 %t216, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  call void @rt_check_callable(i64 %a0)
  %t219 = and i64 %a0, -8
  %t220 = inttoptr i64 %t219 to ptr
  %t221 = load i64, ptr %t220
  %t222 = inttoptr i64 %t221 to ptr
  %t223 = call i64 @rt_list_length(i64 %t218)
  %t224 = add i64 0, %t223
  %t225 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t218, i64 8)
  %t237 = getelementptr i64, ptr %t225, i64 0
  %t229 = load i64, ptr %t237
  %t238 = getelementptr i64, ptr %t225, i64 1
  %t230 = load i64, ptr %t238
  %t239 = getelementptr i64, ptr %t225, i64 2
  %t231 = load i64, ptr %t239
  %t240 = getelementptr i64, ptr %t225, i64 3
  %t232 = load i64, ptr %t240
  %t241 = getelementptr i64, ptr %t225, i64 4
  %t233 = load i64, ptr %t241
  %t242 = getelementptr i64, ptr %t225, i64 5
  %t234 = load i64, ptr %t242
  %t243 = getelementptr i64, ptr %t225, i64 6
  %t235 = load i64, ptr %t243
  %t244 = getelementptr i64, ptr %t225, i64 7
  %t236 = load i64, ptr %t244
  %t226 = icmp sgt i64 %t224, 8
  %t227 = getelementptr i64, ptr %t225, i64 8
  %t228 = select i1 %t226, ptr %t227, ptr null
  %t245 = call fastcc i64%t222(i64 %a0, i64 %t224, i64 %t229, i64 %t230, i64 %t231, i64 %t232, i64 %t233, i64 %t234, i64 %t235, i64 %t236, ptr %t228)
  %t246 = ptrtoint ptr @"clo.scheme.base:code_309" to i64
  %t247 = or i64 %t246, 4
  %t248 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t248)
  %t249 = call fastcc i64 @"scheme.base:code:%map1"(i64 %t248, i64 2, i64 %t247, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t250 = load i64, ptr @"scheme.base:%mapn"
  call void @rt_check_callable(i64 %t250)
  %t251 = call fastcc i64 @"scheme.base:code:%mapn"(i64 %t250, i64 2, i64 %a0, i64 %t249, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t252 = call i64 @rt_cons(i64 %t245, i64 %t251)
  ret i64 %t252
}

define fastcc i64 @"scheme.base:code:map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t256 = icmp sge i64 %argc, 2
  br i1 %t256, label %argok78, label %arityerr77
arityerr77:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.33)
  unreachable
argok78:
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
  br i1 %t267, label %then79, label %else80
then79:
  %t268 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t268)
  %t269 = musttail call fastcc i64 @"scheme.base:code:%map1"(i64 %t268, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t269
else80:
  %t270 = call i64 @rt_cons(i64 %a1, i64 %t265)
  %t271 = load i64, ptr @"scheme.base:%mapn"
  call void @rt_check_callable(i64 %t271)
  %t272 = musttail call fastcc i64 @"scheme.base:code:%mapn"(i64 %t271, i64 2, i64 %a0, i64 %t270, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t272
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmap"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t273 = call i64 @rt_null_p(i64 2)
  %t274 = icmp ne i64 %t273, 1
  br i1 %t274, label %then81, label %else82
then81:
  %t275 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t275)
  %t276 = musttail call fastcc i64 @"scheme.base:code:%map1"(i64 %t275, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t276
else82:
  %t277 = call i64 @rt_cons(i64 %a1, i64 2)
  %t278 = load i64, ptr @"scheme.base:%mapn"
  call void @rt_check_callable(i64 %t278)
  %t279 = musttail call fastcc i64 @"scheme.base:code:%mapn"(i64 %t278, i64 2, i64 %a0, i64 %t277, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t279
}

define fastcc i64 @"scheme.base:code:memq"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t283 = icmp eq i64 %argc, 2
  br i1 %t283, label %argok84, label %arityerr83
arityerr83:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.35)
  unreachable
argok84:
  %t284 = call i64 @rt_null_p(i64 %a1)
  %t285 = icmp ne i64 %t284, 1
  br i1 %t285, label %then85, label %else86
then85:
  ret i64 1
else86:
  %t286 = call i64 @rt_car(i64 %a1)
  %t287 = call i64 @rt_eq_p(i64 %a0, i64 %t286)
  %t288 = icmp ne i64 %t287, 1
  br i1 %t288, label %then87, label %else88
then87:
  ret i64 %a1
else88:
  %t289 = call i64 @rt_cdr(i64 %a1)
  %t290 = load i64, ptr @"scheme.base:memq"
  call void @rt_check_callable(i64 %t290)
  %t291 = musttail call fastcc i64 @"scheme.base:code:memq"(i64 %t290, i64 2, i64 %a0, i64 %t289, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t291
}

define fastcc i64 @"scheme.base:code:memv"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t295 = icmp eq i64 %argc, 2
  br i1 %t295, label %argok90, label %arityerr89
arityerr89:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.37)
  unreachable
argok90:
  %t296 = call i64 @rt_null_p(i64 %a1)
  %t297 = icmp ne i64 %t296, 1
  br i1 %t297, label %then91, label %else92
then91:
  ret i64 1
else92:
  %t298 = call i64 @rt_car(i64 %a1)
  %t299 = call i64 @rt_eqv_p(i64 %a0, i64 %t298)
  %t300 = icmp ne i64 %t299, 1
  br i1 %t300, label %then93, label %else94
then93:
  ret i64 %a1
else94:
  %t301 = call i64 @rt_cdr(i64 %a1)
  %t302 = load i64, ptr @"scheme.base:memv"
  call void @rt_check_callable(i64 %t302)
  %t303 = musttail call fastcc i64 @"scheme.base:code:memv"(i64 %t302, i64 2, i64 %a0, i64 %t301, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t303
}

define fastcc i64 @"scheme.base:code:assq"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t307 = icmp eq i64 %argc, 2
  br i1 %t307, label %argok96, label %arityerr95
arityerr95:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.39)
  unreachable
argok96:
  %t308 = call i64 @rt_null_p(i64 %a1)
  %t309 = icmp ne i64 %t308, 1
  br i1 %t309, label %then97, label %else98
then97:
  ret i64 1
else98:
  %t310 = call i64 @rt_car(i64 %a1)
  %t311 = call i64 @rt_car(i64 %t310)
  %t312 = call i64 @rt_eq_p(i64 %a0, i64 %t311)
  %t313 = icmp ne i64 %t312, 1
  br i1 %t313, label %then99, label %else100
then99:
  %t314 = call i64 @rt_car(i64 %a1)
  ret i64 %t314
else100:
  %t315 = call i64 @rt_cdr(i64 %a1)
  %t316 = load i64, ptr @"scheme.base:assq"
  call void @rt_check_callable(i64 %t316)
  %t317 = musttail call fastcc i64 @"scheme.base:code:assq"(i64 %t316, i64 2, i64 %a0, i64 %t315, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t317
}

define fastcc i64 @"scheme.base:code:member"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t321 = icmp sge i64 %argc, 2
  br i1 %t321, label %argok102, label %arityerr101
arityerr101:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.41)
  unreachable
argok102:
  %t322 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t322
  %t323 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t323
  %t324 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t324
  %t325 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t325
  %t326 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t326
  %t327 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t327
  %t328 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t328
  %t329 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t329
  %t330 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t331 = call i64 @rt_null_p(i64 %t330)
  %t332 = icmp ne i64 %t331, 1
  br i1 %t332, label %then103, label %else104
then103:
  %t333 = call i64 @rt_null_p(i64 %a1)
  %t334 = icmp ne i64 %t333, 1
  br i1 %t334, label %then105, label %else106
then105:
  ret i64 1
else106:
  %t335 = call i64 @rt_car(i64 %a1)
  %t336 = call i64 @rt_equal(i64 %a0, i64 %t335)
  %t337 = icmp ne i64 %t336, 1
  br i1 %t337, label %then107, label %else108
then107:
  ret i64 %a1
else108:
  %t338 = call i64 @rt_cdr(i64 %a1)
  %t339 = load i64, ptr @"scheme.base:member"
  call void @rt_check_callable(i64 %t339)
  %t340 = and i64 %t339, -8
  %t341 = inttoptr i64 %t340 to ptr
  %t342 = load i64, ptr %t341
  %t343 = inttoptr i64 %t342 to ptr
  %t344 = musttail call fastcc i64 %t343(i64 %t339, i64 2, i64 %a0, i64 %t338, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t344
else104:
  %t345 = call i64 @rt_car(i64 %t330)
  %t346 = load i64, ptr @"scheme.base:member-by"
  call void @rt_check_callable(i64 %t346)
  %t347 = musttail call fastcc i64 @"scheme.base:code:member-by"(i64 %t346, i64 3, i64 %a0, i64 %a1, i64 %t345, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t347
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmember"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t348 = call i64 @rt_null_p(i64 2)
  %t349 = icmp ne i64 %t348, 1
  br i1 %t349, label %then109, label %else110
then109:
  %t350 = call i64 @rt_null_p(i64 %a1)
  %t351 = icmp ne i64 %t350, 1
  br i1 %t351, label %then111, label %else112
then111:
  ret i64 1
else112:
  %t352 = call i64 @rt_car(i64 %a1)
  %t353 = call i64 @rt_equal(i64 %a0, i64 %t352)
  %t354 = icmp ne i64 %t353, 1
  br i1 %t354, label %then113, label %else114
then113:
  ret i64 %a1
else114:
  %t355 = call i64 @rt_cdr(i64 %a1)
  %t356 = load i64, ptr @"scheme.base:member"
  call void @rt_check_callable(i64 %t356)
  %t357 = and i64 %t356, -8
  %t358 = inttoptr i64 %t357 to ptr
  %t359 = load i64, ptr %t358
  %t360 = inttoptr i64 %t359 to ptr
  %t361 = musttail call fastcc i64 %t360(i64 %t356, i64 2, i64 %a0, i64 %t355, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t361
else110:
  %t362 = call i64 @rt_car(i64 2)
  %t363 = load i64, ptr @"scheme.base:member-by"
  call void @rt_check_callable(i64 %t363)
  %t364 = musttail call fastcc i64 @"scheme.base:code:member-by"(i64 %t363, i64 3, i64 %a0, i64 %a1, i64 %t362, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t364
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cmember"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t365 = icmp ne i64 1, 1
  br i1 %t365, label %then115, label %else116
then115:
  %t366 = call i64 @rt_null_p(i64 %a1)
  %t367 = icmp ne i64 %t366, 1
  br i1 %t367, label %then117, label %else118
then117:
  ret i64 1
else118:
  %t368 = call i64 @rt_car(i64 %a1)
  %t369 = call i64 @rt_equal(i64 %a0, i64 %t368)
  %t370 = icmp ne i64 %t369, 1
  br i1 %t370, label %then119, label %else120
then119:
  ret i64 %a1
else120:
  %t371 = call i64 @rt_cdr(i64 %a1)
  %t372 = load i64, ptr @"scheme.base:member"
  call void @rt_check_callable(i64 %t372)
  %t373 = and i64 %t372, -8
  %t374 = inttoptr i64 %t373 to ptr
  %t375 = load i64, ptr %t374
  %t376 = inttoptr i64 %t375 to ptr
  %t377 = musttail call fastcc i64 %t376(i64 %t372, i64 2, i64 %a0, i64 %t371, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t377
else116:
  %t378 = load i64, ptr @"scheme.base:member-by"
  call void @rt_check_callable(i64 %t378)
  %t379 = musttail call fastcc i64 @"scheme.base:code:member-by"(i64 %t378, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t379
}

define fastcc i64 @"scheme.base:code:member-by"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t383 = icmp eq i64 %argc, 3
  br i1 %t383, label %argok122, label %arityerr121
arityerr121:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.43)
  unreachable
argok122:
  %t384 = call i64 @rt_null_p(i64 %a1)
  %t385 = icmp ne i64 %t384, 1
  br i1 %t385, label %then123, label %else124
then123:
  ret i64 1
else124:
  %t386 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a2)
  %t387 = and i64 %a2, -8
  %t388 = inttoptr i64 %t387 to ptr
  %t389 = load i64, ptr %t388
  %t390 = inttoptr i64 %t389 to ptr
  %t391 = call fastcc i64%t390(i64 %a2, i64 2, i64 %a0, i64 %t386, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t392 = icmp ne i64 %t391, 1
  br i1 %t392, label %then125, label %else126
then125:
  ret i64 %a1
else126:
  %t393 = call i64 @rt_cdr(i64 %a1)
  %t394 = load i64, ptr @"scheme.base:member-by"
  call void @rt_check_callable(i64 %t394)
  %t395 = musttail call fastcc i64 @"scheme.base:code:member-by"(i64 %t394, i64 3, i64 %a0, i64 %t393, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t395
}

define fastcc i64 @"scheme.base:code:assoc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t399 = icmp sge i64 %argc, 2
  br i1 %t399, label %argok128, label %arityerr127
arityerr127:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.45)
  unreachable
argok128:
  %t400 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t400
  %t401 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t401
  %t402 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t402
  %t403 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t403
  %t404 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t404
  %t405 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t405
  %t406 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t406
  %t407 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t407
  %t408 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t409 = call i64 @rt_null_p(i64 %t408)
  %t410 = icmp ne i64 %t409, 1
  br i1 %t410, label %then129, label %else130
then129:
  %t411 = call i64 @rt_null_p(i64 %a1)
  %t412 = icmp ne i64 %t411, 1
  br i1 %t412, label %then131, label %else132
then131:
  ret i64 1
else132:
  %t413 = call i64 @rt_car(i64 %a1)
  %t414 = call i64 @rt_car(i64 %t413)
  %t415 = call i64 @rt_equal(i64 %a0, i64 %t414)
  %t416 = icmp ne i64 %t415, 1
  br i1 %t416, label %then133, label %else134
then133:
  %t417 = call i64 @rt_car(i64 %a1)
  ret i64 %t417
else134:
  %t418 = call i64 @rt_cdr(i64 %a1)
  %t419 = load i64, ptr @"scheme.base:assoc"
  call void @rt_check_callable(i64 %t419)
  %t420 = and i64 %t419, -8
  %t421 = inttoptr i64 %t420 to ptr
  %t422 = load i64, ptr %t421
  %t423 = inttoptr i64 %t422 to ptr
  %t424 = musttail call fastcc i64 %t423(i64 %t419, i64 2, i64 %a0, i64 %t418, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t424
else130:
  %t425 = call i64 @rt_car(i64 %t408)
  %t426 = load i64, ptr @"scheme.base:assoc-by"
  call void @rt_check_callable(i64 %t426)
  %t427 = musttail call fastcc i64 @"scheme.base:code:assoc-by"(i64 %t426, i64 3, i64 %a0, i64 %a1, i64 %t425, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t427
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cassoc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t428 = call i64 @rt_null_p(i64 2)
  %t429 = icmp ne i64 %t428, 1
  br i1 %t429, label %then135, label %else136
then135:
  %t430 = call i64 @rt_null_p(i64 %a1)
  %t431 = icmp ne i64 %t430, 1
  br i1 %t431, label %then137, label %else138
then137:
  ret i64 1
else138:
  %t432 = call i64 @rt_car(i64 %a1)
  %t433 = call i64 @rt_car(i64 %t432)
  %t434 = call i64 @rt_equal(i64 %a0, i64 %t433)
  %t435 = icmp ne i64 %t434, 1
  br i1 %t435, label %then139, label %else140
then139:
  %t436 = call i64 @rt_car(i64 %a1)
  ret i64 %t436
else140:
  %t437 = call i64 @rt_cdr(i64 %a1)
  %t438 = load i64, ptr @"scheme.base:assoc"
  call void @rt_check_callable(i64 %t438)
  %t439 = and i64 %t438, -8
  %t440 = inttoptr i64 %t439 to ptr
  %t441 = load i64, ptr %t440
  %t442 = inttoptr i64 %t441 to ptr
  %t443 = musttail call fastcc i64 %t442(i64 %t438, i64 2, i64 %a0, i64 %t437, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t443
else136:
  %t444 = call i64 @rt_car(i64 2)
  %t445 = load i64, ptr @"scheme.base:assoc-by"
  call void @rt_check_callable(i64 %t445)
  %t446 = musttail call fastcc i64 @"scheme.base:code:assoc-by"(i64 %t445, i64 3, i64 %a0, i64 %a1, i64 %t444, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t446
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cassoc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t447 = icmp ne i64 1, 1
  br i1 %t447, label %then141, label %else142
then141:
  %t448 = call i64 @rt_null_p(i64 %a1)
  %t449 = icmp ne i64 %t448, 1
  br i1 %t449, label %then143, label %else144
then143:
  ret i64 1
else144:
  %t450 = call i64 @rt_car(i64 %a1)
  %t451 = call i64 @rt_car(i64 %t450)
  %t452 = call i64 @rt_equal(i64 %a0, i64 %t451)
  %t453 = icmp ne i64 %t452, 1
  br i1 %t453, label %then145, label %else146
then145:
  %t454 = call i64 @rt_car(i64 %a1)
  ret i64 %t454
else146:
  %t455 = call i64 @rt_cdr(i64 %a1)
  %t456 = load i64, ptr @"scheme.base:assoc"
  call void @rt_check_callable(i64 %t456)
  %t457 = and i64 %t456, -8
  %t458 = inttoptr i64 %t457 to ptr
  %t459 = load i64, ptr %t458
  %t460 = inttoptr i64 %t459 to ptr
  %t461 = musttail call fastcc i64 %t460(i64 %t456, i64 2, i64 %a0, i64 %t455, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t461
else142:
  %t462 = load i64, ptr @"scheme.base:assoc-by"
  call void @rt_check_callable(i64 %t462)
  %t463 = musttail call fastcc i64 @"scheme.base:code:assoc-by"(i64 %t462, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t463
}

define fastcc i64 @"scheme.base:code:assoc-by"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t467 = icmp eq i64 %argc, 3
  br i1 %t467, label %argok148, label %arityerr147
arityerr147:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.47)
  unreachable
argok148:
  %t468 = call i64 @rt_null_p(i64 %a1)
  %t469 = icmp ne i64 %t468, 1
  br i1 %t469, label %then149, label %else150
then149:
  ret i64 1
else150:
  %t470 = call i64 @rt_car(i64 %a1)
  %t471 = call i64 @rt_car(i64 %t470)
  call void @rt_check_callable(i64 %a2)
  %t472 = and i64 %a2, -8
  %t473 = inttoptr i64 %t472 to ptr
  %t474 = load i64, ptr %t473
  %t475 = inttoptr i64 %t474 to ptr
  %t476 = call fastcc i64%t475(i64 %a2, i64 2, i64 %a0, i64 %t471, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t477 = icmp ne i64 %t476, 1
  br i1 %t477, label %then151, label %else152
then151:
  %t478 = call i64 @rt_car(i64 %a1)
  ret i64 %t478
else152:
  %t479 = call i64 @rt_cdr(i64 %a1)
  %t480 = load i64, ptr @"scheme.base:assoc-by"
  call void @rt_check_callable(i64 %t480)
  %t481 = musttail call fastcc i64 @"scheme.base:code:assoc-by"(i64 %t480, i64 3, i64 %a0, i64 %t479, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t481
}

define fastcc i64 @"scheme.base:code:%for-each1"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t485 = icmp eq i64 %argc, 2
  br i1 %t485, label %argok154, label %arityerr153
arityerr153:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.49)
  unreachable
argok154:
  %t486 = call i64 @rt_null_p(i64 %a1)
  %t487 = icmp ne i64 %t486, 1
  br i1 %t487, label %then155, label %else156
then155:
  %t488 = icmp ne i64 1, 1
  br i1 %t488, label %then157, label %else158
then157:
  ret i64 1
else158:
  ret i64 17
else156:
  %t489 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t490 = and i64 %a0, -8
  %t491 = inttoptr i64 %t490 to ptr
  %t492 = load i64, ptr %t491
  %t493 = inttoptr i64 %t492 to ptr
  %t494 = call fastcc i64%t493(i64 %a0, i64 1, i64 %t489, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t495 = call i64 @rt_cdr(i64 %a1)
  %t496 = load i64, ptr @"scheme.base:%for-each1"
  call void @rt_check_callable(i64 %t496)
  %t497 = musttail call fastcc i64 @"scheme.base:code:%for-each1"(i64 %t496, i64 2, i64 %a0, i64 %t495, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t497
}

define fastcc i64 @"scheme.base:code_354"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t501 = icmp eq i64 %argc, 1
  br i1 %t501, label %argok160, label %arityerr159
arityerr159:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok160:
  %t502 = call i64 @rt_car(i64 %a0)
  ret i64 %t502
}

define fastcc i64 @"scheme.base:code_356"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t503 = icmp eq i64 %argc, 1
  br i1 %t503, label %argok162, label %arityerr161
arityerr161:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok162:
  %t504 = call i64 @rt_cdr(i64 %a0)
  ret i64 %t504
}

define fastcc i64 @"scheme.base:code:%for-eachn"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t505 = icmp eq i64 %argc, 2
  br i1 %t505, label %argok164, label %arityerr163
arityerr163:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.51)
  unreachable
argok164:
  %t506 = load i64, ptr @"scheme.base:%any-null?"
  call void @rt_check_callable(i64 %t506)
  %t507 = call fastcc i64 @"scheme.base:code:%any-null?"(i64 %t506, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t508 = icmp ne i64 %t507, 1
  br i1 %t508, label %then165, label %else166
then165:
  %t509 = icmp ne i64 1, 1
  br i1 %t509, label %then167, label %else168
then167:
  ret i64 1
else168:
  ret i64 17
else166:
  %t510 = ptrtoint ptr @"clo.scheme.base:code_354" to i64
  %t511 = or i64 %t510, 4
  %t512 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t512)
  %t513 = call fastcc i64 @"scheme.base:code:%map1"(i64 %t512, i64 2, i64 %t511, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  call void @rt_check_callable(i64 %a0)
  %t514 = and i64 %a0, -8
  %t515 = inttoptr i64 %t514 to ptr
  %t516 = load i64, ptr %t515
  %t517 = inttoptr i64 %t516 to ptr
  %t518 = call i64 @rt_list_length(i64 %t513)
  %t519 = add i64 0, %t518
  %t520 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t513, i64 8)
  %t532 = getelementptr i64, ptr %t520, i64 0
  %t524 = load i64, ptr %t532
  %t533 = getelementptr i64, ptr %t520, i64 1
  %t525 = load i64, ptr %t533
  %t534 = getelementptr i64, ptr %t520, i64 2
  %t526 = load i64, ptr %t534
  %t535 = getelementptr i64, ptr %t520, i64 3
  %t527 = load i64, ptr %t535
  %t536 = getelementptr i64, ptr %t520, i64 4
  %t528 = load i64, ptr %t536
  %t537 = getelementptr i64, ptr %t520, i64 5
  %t529 = load i64, ptr %t537
  %t538 = getelementptr i64, ptr %t520, i64 6
  %t530 = load i64, ptr %t538
  %t539 = getelementptr i64, ptr %t520, i64 7
  %t531 = load i64, ptr %t539
  %t521 = icmp sgt i64 %t519, 8
  %t522 = getelementptr i64, ptr %t520, i64 8
  %t523 = select i1 %t521, ptr %t522, ptr null
  %t540 = call fastcc i64%t517(i64 %a0, i64 %t519, i64 %t524, i64 %t525, i64 %t526, i64 %t527, i64 %t528, i64 %t529, i64 %t530, i64 %t531, ptr %t523)
  %t541 = ptrtoint ptr @"clo.scheme.base:code_356" to i64
  %t542 = or i64 %t541, 4
  %t543 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t543)
  %t544 = call fastcc i64 @"scheme.base:code:%map1"(i64 %t543, i64 2, i64 %t542, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t545 = load i64, ptr @"scheme.base:%for-eachn"
  call void @rt_check_callable(i64 %t545)
  %t546 = musttail call fastcc i64 @"scheme.base:code:%for-eachn"(i64 %t545, i64 2, i64 %a0, i64 %t544, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t546
}

define fastcc i64 @"scheme.base:code:for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t550 = icmp sge i64 %argc, 2
  br i1 %t550, label %argok170, label %arityerr169
arityerr169:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.53)
  unreachable
argok170:
  %t551 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t551
  %t552 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t552
  %t553 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t553
  %t554 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t554
  %t555 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t555
  %t556 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t556
  %t557 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t557
  %t558 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t558
  %t559 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t560 = call i64 @rt_null_p(i64 %t559)
  %t561 = icmp ne i64 %t560, 1
  br i1 %t561, label %then171, label %else172
then171:
  %t562 = load i64, ptr @"scheme.base:%for-each1"
  call void @rt_check_callable(i64 %t562)
  %t563 = musttail call fastcc i64 @"scheme.base:code:%for-each1"(i64 %t562, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t563
else172:
  %t564 = call i64 @rt_cons(i64 %a1, i64 %t559)
  %t565 = load i64, ptr @"scheme.base:%for-eachn"
  call void @rt_check_callable(i64 %t565)
  %t566 = musttail call fastcc i64 @"scheme.base:code:%for-eachn"(i64 %t565, i64 2, i64 %a0, i64 %t564, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t566
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cfor-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t567 = call i64 @rt_null_p(i64 2)
  %t568 = icmp ne i64 %t567, 1
  br i1 %t568, label %then173, label %else174
then173:
  %t569 = load i64, ptr @"scheme.base:%for-each1"
  call void @rt_check_callable(i64 %t569)
  %t570 = musttail call fastcc i64 @"scheme.base:code:%for-each1"(i64 %t569, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t570
else174:
  %t571 = call i64 @rt_cons(i64 %a1, i64 2)
  %t572 = load i64, ptr @"scheme.base:%for-eachn"
  call void @rt_check_callable(i64 %t572)
  %t573 = musttail call fastcc i64 @"scheme.base:code:%for-eachn"(i64 %t572, i64 2, i64 %a0, i64 %t571, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t573
}

define fastcc i64 @"scheme.base:code_372"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t577 = icmp eq i64 %argc, 2
  br i1 %t577, label %argok176, label %arityerr175
arityerr175:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.55)
  unreachable
argok176:
  %t578 = call i64 @rt_null_p(i64 %a1)
  %t579 = icmp ne i64 %t578, 1
  br i1 %t579, label %then177, label %else178
then177:
  ret i64 257
else178:
  %t580 = call i64 @rt_pair_p(i64 %a1)
  %t581 = call i64 @rt_not(i64 %t580)
  %t582 = icmp ne i64 %t581, 1
  br i1 %t582, label %then179, label %else180
then179:
  ret i64 1
else180:
  %t583 = call i64 @rt_cdr(i64 %a1)
  %t584 = call i64 @rt_null_p(i64 %t583)
  %t585 = icmp ne i64 %t584, 1
  br i1 %t585, label %then181, label %else182
then181:
  ret i64 257
else182:
  %t586 = call i64 @rt_pair_p(i64 %t583)
  %t587 = call i64 @rt_not(i64 %t586)
  %t588 = icmp ne i64 %t587, 1
  br i1 %t588, label %then183, label %else184
then183:
  ret i64 1
else184:
  %t589 = call i64 @rt_cdr(i64 %a0)
  %t590 = call i64 @rt_cdr(i64 %t583)
  %t591 = call i64 @rt_eq_p(i64 %t589, i64 %t590)
  %t592 = icmp ne i64 %t591, 1
  br i1 %t592, label %then185, label %else186
then185:
  ret i64 1
else186:
  %t593 = musttail call fastcc i64 @"scheme.base:code_372"(i64 %self, i64 2, i64 %t589, i64 %t590, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t593
}

define fastcc i64 @"scheme.base:code:list?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t594 = icmp eq i64 %argc, 1
  br i1 %t594, label %argok188, label %arityerr187
arityerr187:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.57)
  unreachable
argok188:
  %t595 = ptrtoint ptr @"clo.scheme.base:code_372" to i64
  %t596 = or i64 %t595, 4
  %t597 = musttail call fastcc i64 @"scheme.base:code_372"(i64 %t596, i64 2, i64 %a0, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t597
}

define fastcc i64 @"scheme.base:code:zero?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t601 = icmp eq i64 %argc, 1
  br i1 %t601, label %argok190, label %arityerr189
arityerr189:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.59)
  unreachable
argok190:
  %t602 = or i64 %a0, 0
  %t603 = and i64 %t602, 7
  %t604 = icmp eq i64 %t603, 0
  br i1 %t604, label %fixfast191, label %fixslow192
fixfast191:
  %t605 = icmp eq i64 %a0, 0
  %t606 = select i1 %t605, i64 257, i64 1
  br label %fixmerge193
fixslow192:
  %t607 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge193
fixmerge193:
  %t608 = phi i64 [ %t606, %fixfast191 ], [ %t607, %fixslow192 ]
  ret i64 %t608
}

define fastcc i64 @"scheme.base:code:list-tail"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t612 = icmp eq i64 %argc, 2
  br i1 %t612, label %argok195, label %arityerr194
arityerr194:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.61)
  unreachable
argok195:
  %t613 = load i64, ptr @"scheme.base:zero?"
  call void @rt_check_callable(i64 %t613)
  %t614 = call fastcc i64 @"scheme.base:code:zero?"(i64 %t613, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t615 = icmp ne i64 %t614, 1
  br i1 %t615, label %then196, label %else197
then196:
  ret i64 %a0
else197:
  %t616 = call i64 @rt_cdr(i64 %a0)
  %t617 = or i64 %a1, 8
  %t618 = and i64 %t617, 7
  %t619 = icmp eq i64 %t618, 0
  br i1 %t619, label %fixfast198, label %fixslow199
fixfast198:
  %t620 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a1, i64 8)
  %t621 = extractvalue {i64, i1} %t620, 0
  %t622 = extractvalue {i64, i1} %t620, 1
  br i1 %t622, label %fixslow199, label %fixmerge200
fixslow199:
  %t623 = call i64 @rt_sub(i64 %a1, i64 8)
  br label %fixmerge200
fixmerge200:
  %t624 = phi i64 [ %t621, %fixfast198 ], [ %t623, %fixslow199 ]
  %t625 = load i64, ptr @"scheme.base:list-tail"
  call void @rt_check_callable(i64 %t625)
  %t626 = musttail call fastcc i64 @"scheme.base:code:list-tail"(i64 %t625, i64 2, i64 %t616, i64 %t624, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t626
}

define fastcc i64 @"scheme.base:code:list-ref"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t630 = icmp eq i64 %argc, 2
  br i1 %t630, label %argok202, label %arityerr201
arityerr201:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.63)
  unreachable
argok202:
  %t631 = load i64, ptr @"scheme.base:list-tail"
  call void @rt_check_callable(i64 %t631)
  %t632 = call fastcc i64 @"scheme.base:code:list-tail"(i64 %t631, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t633 = call i64 @rt_car(i64 %t632)
  ret i64 %t633
}

define fastcc i64 @"scheme.base:code:list-set!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t637 = icmp eq i64 %argc, 3
  br i1 %t637, label %argok204, label %arityerr203
arityerr203:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.65)
  unreachable
argok204:
  %t638 = load i64, ptr @"scheme.base:list-tail"
  call void @rt_check_callable(i64 %t638)
  %t639 = call fastcc i64 @"scheme.base:code:list-tail"(i64 %t638, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t640 = call i64 @rt_set_car(i64 %t639, i64 %a2)
  ret i64 %t640
}

define fastcc i64 @"scheme.base:code_395"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t644 = icmp eq i64 %argc, 2
  br i1 %t644, label %argok206, label %arityerr205
arityerr205:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.67)
  unreachable
argok206:
  %t645 = load i64, ptr @"scheme.base:zero?"
  call void @rt_check_callable(i64 %t645)
  %t646 = call fastcc i64 @"scheme.base:code:zero?"(i64 %t645, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t647 = icmp ne i64 %t646, 1
  br i1 %t647, label %then207, label %else208
then207:
  ret i64 %a1
else208:
  %t648 = or i64 %a0, 8
  %t649 = and i64 %t648, 7
  %t650 = icmp eq i64 %t649, 0
  br i1 %t650, label %fixfast209, label %fixslow210
fixfast209:
  %t651 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t652 = extractvalue {i64, i1} %t651, 0
  %t653 = extractvalue {i64, i1} %t651, 1
  br i1 %t653, label %fixslow210, label %fixmerge211
fixslow210:
  %t654 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge211
fixmerge211:
  %t655 = phi i64 [ %t652, %fixfast209 ], [ %t654, %fixslow210 ]
  %t656 = and i64 %self, -8
  %t657 = inttoptr i64 %t656 to ptr
  %t658 = getelementptr i64, ptr %t657, i64 2
  %t659 = load i64, ptr %t658
  %t660 = call i64 @rt_cons(i64 %t659, i64 %a1)
  %t661 = musttail call fastcc i64 @"scheme.base:code_395"(i64 %self, i64 2, i64 %t655, i64 %t660, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t661
}

define fastcc i64 @"scheme.base:code:make-list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t662 = icmp sge i64 %argc, 1
  br i1 %t662, label %argok213, label %arityerr212
arityerr212:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.69)
  unreachable
argok213:
  %t663 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t663
  %t664 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t664
  %t665 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t665
  %t666 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t666
  %t667 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t667
  %t668 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t668
  %t669 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t669
  %t670 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t670
  %t671 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t672 = call i64 @rt_pair_p(i64 %t671)
  %t673 = icmp ne i64 %t672, 1
  br i1 %t673, label %then214, label %else215
then214:
  %t674 = call i64 @rt_car(i64 %t671)
  br label %merge216
else215:
  br label %merge216
merge216:
  %t675 = phi i64 [ %t674, %then214 ], [ 0, %else215 ]
  %t676 = call ptr @rt_alloc_words(i64 3)
  %t677 = ptrtoint ptr %t676 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_395" to i64), ptr %t676
  %t678 = or i64 %t677, 4
  %t679 = getelementptr i64, ptr %t676, i64 1
  store i64 %t678, ptr %t679
  %t680 = getelementptr i64, ptr %t676, i64 2
  store i64 %t675, ptr %t680
  %t681 = musttail call fastcc i64 @"scheme.base:code_395"(i64 %t678, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t681
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmake-list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t682 = call i64 @rt_pair_p(i64 2)
  %t683 = icmp ne i64 %t682, 1
  br i1 %t683, label %then217, label %else218
then217:
  %t684 = call i64 @rt_car(i64 2)
  br label %merge219
else218:
  br label %merge219
merge219:
  %t685 = phi i64 [ %t684, %then217 ], [ 0, %else218 ]
  %t686 = call ptr @rt_alloc_words(i64 3)
  %t687 = ptrtoint ptr %t686 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_395" to i64), ptr %t686
  %t688 = or i64 %t687, 4
  %t689 = getelementptr i64, ptr %t686, i64 1
  store i64 %t688, ptr %t689
  %t690 = getelementptr i64, ptr %t686, i64 2
  store i64 %t685, ptr %t690
  %t691 = musttail call fastcc i64 @"scheme.base:code_395"(i64 %t688, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t691
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cmake-list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t692 = icmp ne i64 257, 1
  br i1 %t692, label %then220, label %else221
then220:
  br label %merge222
else221:
  br label %merge222
merge222:
  %t693 = phi i64 [ %a1, %then220 ], [ 0, %else221 ]
  %t694 = call ptr @rt_alloc_words(i64 3)
  %t695 = ptrtoint ptr %t694 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_395" to i64), ptr %t694
  %t696 = or i64 %t695, 4
  %t697 = getelementptr i64, ptr %t694, i64 1
  store i64 %t696, ptr %t697
  %t698 = getelementptr i64, ptr %t694, i64 2
  store i64 %t693, ptr %t698
  %t699 = musttail call fastcc i64 @"scheme.base:code_395"(i64 %t696, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t699
}

define fastcc i64 @"scheme.base:code:%minmax-fold"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t703 = icmp eq i64 %argc, 4
  br i1 %t703, label %argok224, label %arityerr223
arityerr223:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.71)
  unreachable
argok224:
  %t704 = call i64 @rt_null_p(i64 %a1)
  %t705 = icmp ne i64 %t704, 1
  br i1 %t705, label %then225, label %else226
then225:
  %t706 = icmp ne i64 %a3, 1
  br i1 %t706, label %then227, label %else228
then227:
  %t707 = call i64 @rt_exact_to_inexact(i64 %a2)
  ret i64 %t707
else228:
  ret i64 %a2
else226:
  %t708 = call i64 @rt_cdr(i64 %a1)
  %t709 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t710 = and i64 %a0, -8
  %t711 = inttoptr i64 %t710 to ptr
  %t712 = load i64, ptr %t711
  %t713 = inttoptr i64 %t712 to ptr
  %t714 = call fastcc i64%t713(i64 %a0, i64 2, i64 %a2, i64 %t709, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t715 = icmp ne i64 %a3, 1
  br i1 %t715, label %then229, label %else230
then229:
  br label %merge231
else230:
  %t716 = call i64 @rt_car(i64 %a1)
  %t717 = call i64 @rt_inexact_p(i64 %t716)
  br label %merge231
merge231:
  %t718 = phi i64 [ 257, %then229 ], [ %t717, %else230 ]
  %t719 = load i64, ptr @"scheme.base:%minmax-fold"
  call void @rt_check_callable(i64 %t719)
  %t720 = musttail call fastcc i64 @"scheme.base:code:%minmax-fold"(i64 %t719, i64 4, i64 %a0, i64 %t708, i64 %t714, i64 %t718, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t720
}

define fastcc i64 @"scheme.base:code:%minmax"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t724 = icmp eq i64 %argc, 3
  br i1 %t724, label %argok233, label %arityerr232
arityerr232:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.73)
  unreachable
argok233:
  %t725 = call i64 @rt_inexact_p(i64 %a1)
  %t726 = load i64, ptr @"scheme.base:%minmax-fold"
  call void @rt_check_callable(i64 %t726)
  %t727 = musttail call fastcc i64 @"scheme.base:code:%minmax-fold"(i64 %t726, i64 4, i64 %a0, i64 %a2, i64 %a1, i64 %t725, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t727
}

define fastcc i64 @"scheme.base:code_413"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t731 = icmp eq i64 %argc, 2
  br i1 %t731, label %argok235, label %arityerr234
arityerr234:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok235:
  %t732 = or i64 %a0, %a1
  %t733 = and i64 %t732, 7
  %t734 = icmp eq i64 %t733, 0
  br i1 %t734, label %fixfast236, label %fixslow237
fixfast236:
  %t735 = icmp slt i64 %a0, %a1
  %t736 = select i1 %t735, i64 257, i64 1
  br label %fixmerge238
fixslow237:
  %t737 = call i64 @rt_lt(i64 %a0, i64 %a1)
  br label %fixmerge238
fixmerge238:
  %t738 = phi i64 [ %t736, %fixfast236 ], [ %t737, %fixslow237 ]
  %t739 = icmp ne i64 %t738, 1
  br i1 %t739, label %then239, label %else240
then239:
  ret i64 %a1
else240:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:max"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t740 = icmp sge i64 %argc, 1
  br i1 %t740, label %argok242, label %arityerr241
arityerr241:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.75)
  unreachable
argok242:
  %t741 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t741
  %t742 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t742
  %t743 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t743
  %t744 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t744
  %t745 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t745
  %t746 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t746
  %t747 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t747
  %t748 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t748
  %t749 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t750 = ptrtoint ptr @"clo.scheme.base:code_413" to i64
  %t751 = or i64 %t750, 4
  %t752 = load i64, ptr @"scheme.base:%minmax"
  call void @rt_check_callable(i64 %t752)
  %t753 = musttail call fastcc i64 @"scheme.base:code:%minmax"(i64 %t752, i64 3, i64 %t751, i64 %a0, i64 %t749, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t753
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmax"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t754 = ptrtoint ptr @"clo.scheme.base:code_413" to i64
  %t755 = or i64 %t754, 4
  %t756 = load i64, ptr @"scheme.base:%minmax"
  call void @rt_check_callable(i64 %t756)
  %t757 = musttail call fastcc i64 @"scheme.base:code:%minmax"(i64 %t756, i64 3, i64 %t755, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t757
}

define fastcc i64 @"scheme.base:code_422"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t761 = icmp eq i64 %argc, 2
  br i1 %t761, label %argok244, label %arityerr243
arityerr243:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok244:
  %t762 = or i64 %a1, %a0
  %t763 = and i64 %t762, 7
  %t764 = icmp eq i64 %t763, 0
  br i1 %t764, label %fixfast245, label %fixslow246
fixfast245:
  %t765 = icmp slt i64 %a1, %a0
  %t766 = select i1 %t765, i64 257, i64 1
  br label %fixmerge247
fixslow246:
  %t767 = call i64 @rt_lt(i64 %a1, i64 %a0)
  br label %fixmerge247
fixmerge247:
  %t768 = phi i64 [ %t766, %fixfast245 ], [ %t767, %fixslow246 ]
  %t769 = icmp ne i64 %t768, 1
  br i1 %t769, label %then248, label %else249
then248:
  ret i64 %a1
else249:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:min"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t770 = icmp sge i64 %argc, 1
  br i1 %t770, label %argok251, label %arityerr250
arityerr250:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.77)
  unreachable
argok251:
  %t771 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t771
  %t772 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t772
  %t773 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t773
  %t774 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t774
  %t775 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t775
  %t776 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t776
  %t777 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t777
  %t778 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t778
  %t779 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t780 = ptrtoint ptr @"clo.scheme.base:code_422" to i64
  %t781 = or i64 %t780, 4
  %t782 = load i64, ptr @"scheme.base:%minmax"
  call void @rt_check_callable(i64 %t782)
  %t783 = musttail call fastcc i64 @"scheme.base:code:%minmax"(i64 %t782, i64 3, i64 %t781, i64 %a0, i64 %t779, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t783
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmin"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t784 = ptrtoint ptr @"clo.scheme.base:code_422" to i64
  %t785 = or i64 %t784, 4
  %t786 = load i64, ptr @"scheme.base:%minmax"
  call void @rt_check_callable(i64 %t786)
  %t787 = musttail call fastcc i64 @"scheme.base:code:%minmax"(i64 %t786, i64 3, i64 %t785, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t787
}

define fastcc i64 @"scheme.base:code:complex?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t791 = icmp eq i64 %argc, 1
  br i1 %t791, label %argok253, label %arityerr252
arityerr252:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.79)
  unreachable
argok253:
  %t792 = call i64 @rt_number_p(i64 %a0)
  ret i64 %t792
}

define fastcc i64 @"scheme.base:code:exact-integer?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t796 = icmp eq i64 %argc, 1
  br i1 %t796, label %argok255, label %arityerr254
arityerr254:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.81)
  unreachable
argok255:
  %t797 = call i64 @rt_exact_p(i64 %a0)
  %t798 = icmp ne i64 %t797, 1
  br i1 %t798, label %then256, label %else257
then256:
  %t799 = call i64 @rt_integer_p(i64 %a0)
  ret i64 %t799
else257:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:rational?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t803 = icmp eq i64 %argc, 1
  br i1 %t803, label %argok259, label %arityerr258
arityerr258:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.83)
  unreachable
argok259:
  %t804 = call i64 @rt_number_p(i64 %a0)
  %t805 = icmp ne i64 %t804, 1
  br i1 %t805, label %then260, label %else261
then260:
  %t806 = call i64 @rt_finite_p(i64 %a0)
  ret i64 %t806
else261:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:positive?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t810 = icmp eq i64 %argc, 1
  br i1 %t810, label %argok263, label %arityerr262
arityerr262:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.85)
  unreachable
argok263:
  %t811 = or i64 0, %a0
  %t812 = and i64 %t811, 7
  %t813 = icmp eq i64 %t812, 0
  br i1 %t813, label %fixfast264, label %fixslow265
fixfast264:
  %t814 = icmp slt i64 0, %a0
  %t815 = select i1 %t814, i64 257, i64 1
  br label %fixmerge266
fixslow265:
  %t816 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge266
fixmerge266:
  %t817 = phi i64 [ %t815, %fixfast264 ], [ %t816, %fixslow265 ]
  ret i64 %t817
}

define fastcc i64 @"scheme.base:code:negative?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t821 = icmp eq i64 %argc, 1
  br i1 %t821, label %argok268, label %arityerr267
arityerr267:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.87)
  unreachable
argok268:
  %t822 = or i64 %a0, 0
  %t823 = and i64 %t822, 7
  %t824 = icmp eq i64 %t823, 0
  br i1 %t824, label %fixfast269, label %fixslow270
fixfast269:
  %t825 = icmp slt i64 %a0, 0
  %t826 = select i1 %t825, i64 257, i64 1
  br label %fixmerge271
fixslow270:
  %t827 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge271
fixmerge271:
  %t828 = phi i64 [ %t826, %fixfast269 ], [ %t827, %fixslow270 ]
  ret i64 %t828
}

define fastcc i64 @"scheme.base:code:even?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t832 = icmp eq i64 %argc, 1
  br i1 %t832, label %argok273, label %arityerr272
arityerr272:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.89)
  unreachable
argok273:
  %t833 = call i64 @rt_remainder(i64 %a0, i64 16)
  %t834 = or i64 0, %t833
  %t835 = and i64 %t834, 7
  %t836 = icmp eq i64 %t835, 0
  br i1 %t836, label %fixfast274, label %fixslow275
fixfast274:
  %t837 = icmp eq i64 0, %t833
  %t838 = select i1 %t837, i64 257, i64 1
  br label %fixmerge276
fixslow275:
  %t839 = call i64 @rt_num_eq(i64 0, i64 %t833)
  br label %fixmerge276
fixmerge276:
  %t840 = phi i64 [ %t838, %fixfast274 ], [ %t839, %fixslow275 ]
  ret i64 %t840
}

define fastcc i64 @"scheme.base:code:odd?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t844 = icmp eq i64 %argc, 1
  br i1 %t844, label %argok278, label %arityerr277
arityerr277:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.91)
  unreachable
argok278:
  %t845 = call i64 @rt_remainder(i64 %a0, i64 16)
  %t846 = or i64 0, %t845
  %t847 = and i64 %t846, 7
  %t848 = icmp eq i64 %t847, 0
  br i1 %t848, label %fixfast279, label %fixslow280
fixfast279:
  %t849 = icmp eq i64 0, %t845
  %t850 = select i1 %t849, i64 257, i64 1
  br label %fixmerge281
fixslow280:
  %t851 = call i64 @rt_num_eq(i64 0, i64 %t845)
  br label %fixmerge281
fixmerge281:
  %t852 = phi i64 [ %t850, %fixfast279 ], [ %t851, %fixslow280 ]
  %t853 = icmp ne i64 %t852, 1
  br i1 %t853, label %then282, label %else283
then282:
  ret i64 1
else283:
  ret i64 257
}

define fastcc i64 @"scheme.base:code:abs"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t857 = icmp eq i64 %argc, 1
  br i1 %t857, label %argok285, label %arityerr284
arityerr284:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.93)
  unreachable
argok285:
  %t858 = or i64 %a0, 0
  %t859 = and i64 %t858, 7
  %t860 = icmp eq i64 %t859, 0
  br i1 %t860, label %fixfast286, label %fixslow287
fixfast286:
  %t861 = icmp slt i64 %a0, 0
  %t862 = select i1 %t861, i64 257, i64 1
  br label %fixmerge288
fixslow287:
  %t863 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge288
fixmerge288:
  %t864 = phi i64 [ %t862, %fixfast286 ], [ %t863, %fixslow287 ]
  %t865 = icmp ne i64 %t864, 1
  br i1 %t865, label %then289, label %else290
then289:
  %t866 = or i64 0, %a0
  %t867 = and i64 %t866, 7
  %t868 = icmp eq i64 %t867, 0
  br i1 %t868, label %fixfast291, label %fixslow292
fixfast291:
  %t869 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t870 = extractvalue {i64, i1} %t869, 0
  %t871 = extractvalue {i64, i1} %t869, 1
  br i1 %t871, label %fixslow292, label %fixmerge293
fixslow292:
  %t872 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge293
fixmerge293:
  %t873 = phi i64 [ %t870, %fixfast291 ], [ %t872, %fixslow292 ]
  ret i64 %t873
else290:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:square"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t877 = icmp eq i64 %argc, 1
  br i1 %t877, label %argok295, label %arityerr294
arityerr294:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.95)
  unreachable
argok295:
  %t878 = or i64 %a0, %a0
  %t879 = and i64 %t878, 7
  %t880 = icmp eq i64 %t879, 0
  br i1 %t880, label %fixfast296, label %fixslow297
fixfast296:
  %t881 = ashr i64 %a0, 3
  %t882 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t881, i64 %a0)
  %t883 = extractvalue {i64, i1} %t882, 0
  %t884 = extractvalue {i64, i1} %t882, 1
  br i1 %t884, label %fixslow297, label %fixmerge298
fixslow297:
  %t885 = call i64 @rt_mul(i64 %a0, i64 %a0)
  br label %fixmerge298
fixmerge298:
  %t886 = phi i64 [ %t883, %fixfast296 ], [ %t885, %fixslow297 ]
  ret i64 %t886
}

define fastcc i64 @"scheme.base:code:%gcd2"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t890 = icmp eq i64 %argc, 2
  br i1 %t890, label %argok300, label %arityerr299
arityerr299:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.97)
  unreachable
argok300:
  %t891 = or i64 %a1, 0
  %t892 = and i64 %t891, 7
  %t893 = icmp eq i64 %t892, 0
  br i1 %t893, label %fixfast301, label %fixslow302
fixfast301:
  %t894 = icmp eq i64 %a1, 0
  %t895 = select i1 %t894, i64 257, i64 1
  br label %fixmerge303
fixslow302:
  %t896 = call i64 @rt_num_eq(i64 %a1, i64 0)
  br label %fixmerge303
fixmerge303:
  %t897 = phi i64 [ %t895, %fixfast301 ], [ %t896, %fixslow302 ]
  %t898 = icmp ne i64 %t897, 1
  br i1 %t898, label %then304, label %else305
then304:
  ret i64 %a0
else305:
  %t899 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  %t900 = load i64, ptr @"scheme.base:%gcd2"
  call void @rt_check_callable(i64 %t900)
  %t901 = musttail call fastcc i64 @"scheme.base:code:%gcd2"(i64 %t900, i64 2, i64 %a1, i64 %t899, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t901
}

define fastcc i64 @"scheme.base:code:%gcd-fold"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t905 = icmp eq i64 %argc, 2
  br i1 %t905, label %argok307, label %arityerr306
arityerr306:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.99)
  unreachable
argok307:
  %t906 = call i64 @rt_null_p(i64 %a0)
  %t907 = icmp ne i64 %t906, 1
  br i1 %t907, label %then308, label %else309
then308:
  ret i64 %a1
else309:
  %t908 = call i64 @rt_cdr(i64 %a0)
  %t909 = call i64 @rt_car(i64 %a0)
  %t910 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t910)
  %t911 = call fastcc i64 @"scheme.base:code:abs"(i64 %t910, i64 1, i64 %t909, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t912 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t912)
  %t913 = call fastcc i64 @"scheme.base:code:abs"(i64 %t912, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t914 = load i64, ptr @"scheme.base:%gcd2"
  call void @rt_check_callable(i64 %t914)
  %t915 = call fastcc i64 @"scheme.base:code:%gcd2"(i64 %t914, i64 2, i64 %t911, i64 %t913, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t916 = load i64, ptr @"scheme.base:%gcd-fold"
  call void @rt_check_callable(i64 %t916)
  %t917 = musttail call fastcc i64 @"scheme.base:code:%gcd-fold"(i64 %t916, i64 2, i64 %t908, i64 %t915, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t917
}

define fastcc i64 @"scheme.base:code:%lcm-fold"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t921 = icmp eq i64 %argc, 2
  br i1 %t921, label %argok311, label %arityerr310
arityerr310:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.101)
  unreachable
argok311:
  %t922 = call i64 @rt_null_p(i64 %a0)
  %t923 = icmp ne i64 %t922, 1
  br i1 %t923, label %then312, label %else313
then312:
  ret i64 %a1
else313:
  %t924 = call i64 @rt_car(i64 %a0)
  %t925 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t925)
  %t926 = call fastcc i64 @"scheme.base:code:abs"(i64 %t925, i64 1, i64 %t924, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t927 = or i64 %t926, 0
  %t928 = and i64 %t927, 7
  %t929 = icmp eq i64 %t928, 0
  br i1 %t929, label %fixfast314, label %fixslow315
fixfast314:
  %t930 = icmp eq i64 %t926, 0
  %t931 = select i1 %t930, i64 257, i64 1
  br label %fixmerge316
fixslow315:
  %t932 = call i64 @rt_num_eq(i64 %t926, i64 0)
  br label %fixmerge316
fixmerge316:
  %t933 = phi i64 [ %t931, %fixfast314 ], [ %t932, %fixslow315 ]
  %t934 = icmp ne i64 %t933, 1
  br i1 %t934, label %then317, label %else318
then317:
  ret i64 0
else318:
  %t935 = call i64 @rt_cdr(i64 %a0)
  %t936 = or i64 %a1, %t926
  %t937 = and i64 %t936, 7
  %t938 = icmp eq i64 %t937, 0
  br i1 %t938, label %fixfast319, label %fixslow320
fixfast319:
  %t939 = ashr i64 %a1, 3
  %t940 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t939, i64 %t926)
  %t941 = extractvalue {i64, i1} %t940, 0
  %t942 = extractvalue {i64, i1} %t940, 1
  br i1 %t942, label %fixslow320, label %fixmerge321
fixslow320:
  %t943 = call i64 @rt_mul(i64 %a1, i64 %t926)
  br label %fixmerge321
fixmerge321:
  %t944 = phi i64 [ %t941, %fixfast319 ], [ %t943, %fixslow320 ]
  %t945 = load i64, ptr @"scheme.base:%gcd2"
  call void @rt_check_callable(i64 %t945)
  %t946 = call fastcc i64 @"scheme.base:code:%gcd2"(i64 %t945, i64 2, i64 %a1, i64 %t926, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t947 = call i64 @rt_quotient(i64 %t944, i64 %t946)
  %t948 = load i64, ptr @"scheme.base:%lcm-fold"
  call void @rt_check_callable(i64 %t948)
  %t949 = musttail call fastcc i64 @"scheme.base:code:%lcm-fold"(i64 %t948, i64 2, i64 %t935, i64 %t947, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t949
}

define fastcc i64 @"scheme.base:code:gcd"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t953 = icmp sge i64 %argc, 0
  br i1 %t953, label %argok323, label %arityerr322
arityerr322:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.103)
  unreachable
argok323:
  %t954 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t954
  %t955 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t955
  %t956 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t956
  %t957 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t957
  %t958 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t958
  %t959 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t959
  %t960 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t960
  %t961 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t961
  %t962 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t963 = load i64, ptr @"scheme.base:%gcd-fold"
  call void @rt_check_callable(i64 %t963)
  %t964 = musttail call fastcc i64 @"scheme.base:code:%gcd-fold"(i64 %t963, i64 2, i64 %t962, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t964
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cgcd"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t965 = load i64, ptr @"scheme.base:%gcd-fold"
  call void @rt_check_callable(i64 %t965)
  %t966 = musttail call fastcc i64 @"scheme.base:code:%gcd-fold"(i64 %t965, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t966
}

define fastcc i64 @"scheme.base:code:lcm"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t970 = icmp sge i64 %argc, 0
  br i1 %t970, label %argok325, label %arityerr324
arityerr324:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.105)
  unreachable
argok325:
  %t971 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t971
  %t972 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t972
  %t973 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t973
  %t974 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t974
  %t975 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t975
  %t976 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t976
  %t977 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t977
  %t978 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t978
  %t979 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t980 = load i64, ptr @"scheme.base:%lcm-fold"
  call void @rt_check_callable(i64 %t980)
  %t981 = musttail call fastcc i64 @"scheme.base:code:%lcm-fold"(i64 %t980, i64 2, i64 %t979, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t981
}

define fastcc i64 @"min-entry:$scheme.base$ccode$clcm"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t982 = load i64, ptr @"scheme.base:%lcm-fold"
  call void @rt_check_callable(i64 %t982)
  %t983 = musttail call fastcc i64 @"scheme.base:code:%lcm-fold"(i64 %t982, i64 2, i64 2, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t983
}

define fastcc i64 @"scheme.base:code:%expt-exact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t987 = icmp eq i64 %argc, 3
  br i1 %t987, label %argok327, label %arityerr326
arityerr326:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.107)
  unreachable
argok327:
  %t988 = or i64 %a1, 0
  %t989 = and i64 %t988, 7
  %t990 = icmp eq i64 %t989, 0
  br i1 %t990, label %fixfast328, label %fixslow329
fixfast328:
  %t991 = icmp eq i64 %a1, 0
  %t992 = select i1 %t991, i64 257, i64 1
  br label %fixmerge330
fixslow329:
  %t993 = call i64 @rt_num_eq(i64 %a1, i64 0)
  br label %fixmerge330
fixmerge330:
  %t994 = phi i64 [ %t992, %fixfast328 ], [ %t993, %fixslow329 ]
  %t995 = icmp ne i64 %t994, 1
  br i1 %t995, label %then331, label %else332
then331:
  ret i64 %a2
else332:
  %t996 = load i64, ptr @"scheme.base:odd?"
  call void @rt_check_callable(i64 %t996)
  %t997 = call fastcc i64 @"scheme.base:code:odd?"(i64 %t996, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t998 = icmp ne i64 %t997, 1
  br i1 %t998, label %then333, label %else334
then333:
  %t999 = or i64 %a2, %a0
  %t1000 = and i64 %t999, 7
  %t1001 = icmp eq i64 %t1000, 0
  br i1 %t1001, label %fixfast336, label %fixslow337
fixfast336:
  %t1002 = ashr i64 %a2, 3
  %t1003 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1002, i64 %a0)
  %t1004 = extractvalue {i64, i1} %t1003, 0
  %t1005 = extractvalue {i64, i1} %t1003, 1
  br i1 %t1005, label %fixslow337, label %fixmerge338
fixslow337:
  %t1006 = call i64 @rt_mul(i64 %a2, i64 %a0)
  br label %fixmerge338
fixmerge338:
  %t1007 = phi i64 [ %t1004, %fixfast336 ], [ %t1006, %fixslow337 ]
  br label %merge335
else334:
  br label %merge335
merge335:
  %t1008 = phi i64 [ %t1007, %fixmerge338 ], [ %a2, %else334 ]
  %t1009 = call i64 @rt_quotient(i64 %a1, i64 16)
  %t1010 = or i64 %t1009, 0
  %t1011 = and i64 %t1010, 7
  %t1012 = icmp eq i64 %t1011, 0
  br i1 %t1012, label %fixfast339, label %fixslow340
fixfast339:
  %t1013 = icmp eq i64 %t1009, 0
  %t1014 = select i1 %t1013, i64 257, i64 1
  br label %fixmerge341
fixslow340:
  %t1015 = call i64 @rt_num_eq(i64 %t1009, i64 0)
  br label %fixmerge341
fixmerge341:
  %t1016 = phi i64 [ %t1014, %fixfast339 ], [ %t1015, %fixslow340 ]
  %t1017 = icmp ne i64 %t1016, 1
  br i1 %t1017, label %then342, label %else343
then342:
  ret i64 %t1008
else343:
  %t1018 = or i64 %a0, %a0
  %t1019 = and i64 %t1018, 7
  %t1020 = icmp eq i64 %t1019, 0
  br i1 %t1020, label %fixfast344, label %fixslow345
fixfast344:
  %t1021 = ashr i64 %a0, 3
  %t1022 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1021, i64 %a0)
  %t1023 = extractvalue {i64, i1} %t1022, 0
  %t1024 = extractvalue {i64, i1} %t1022, 1
  br i1 %t1024, label %fixslow345, label %fixmerge346
fixslow345:
  %t1025 = call i64 @rt_mul(i64 %a0, i64 %a0)
  br label %fixmerge346
fixmerge346:
  %t1026 = phi i64 [ %t1023, %fixfast344 ], [ %t1025, %fixslow345 ]
  %t1027 = load i64, ptr @"scheme.base:%expt-exact"
  call void @rt_check_callable(i64 %t1027)
  %t1028 = musttail call fastcc i64 @"scheme.base:code:%expt-exact"(i64 %t1027, i64 3, i64 %t1026, i64 %t1009, i64 %t1008, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1028
}

define fastcc i64 @"scheme.base:code:expt"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1032 = icmp eq i64 %argc, 2
  br i1 %t1032, label %argok348, label %arityerr347
arityerr347:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.109)
  unreachable
argok348:
  %t1033 = call i64 @rt_exact_p(i64 %a1)
  %t1034 = icmp ne i64 %t1033, 1
  br i1 %t1034, label %then349, label %else350
then349:
  %t1035 = or i64 %a1, 0
  %t1036 = and i64 %t1035, 7
  %t1037 = icmp eq i64 %t1036, 0
  br i1 %t1037, label %fixfast351, label %fixslow352
fixfast351:
  %t1038 = icmp slt i64 %a1, 0
  %t1039 = select i1 %t1038, i64 257, i64 1
  br label %fixmerge353
fixslow352:
  %t1040 = call i64 @rt_lt(i64 %a1, i64 0)
  br label %fixmerge353
fixmerge353:
  %t1041 = phi i64 [ %t1039, %fixfast351 ], [ %t1040, %fixslow352 ]
  %t1042 = icmp ne i64 %t1041, 1
  br i1 %t1042, label %then354, label %else355
then354:
  %t1043 = call i64 @rt_pow(i64 %a0, i64 %a1)
  ret i64 %t1043
else355:
  %t1044 = call i64 @rt_exact_p(i64 %a0)
  %t1045 = icmp ne i64 %t1044, 1
  br i1 %t1045, label %then356, label %else357
then356:
  %t1046 = load i64, ptr @"scheme.base:%expt-exact"
  call void @rt_check_callable(i64 %t1046)
  %t1047 = musttail call fastcc i64 @"scheme.base:code:%expt-exact"(i64 %t1046, i64 3, i64 %a0, i64 %a1, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1047
else357:
  %t1048 = ptrtoint ptr @.flo.110 to i64
  %t1049 = or i64 %t1048, 7
  %t1050 = load i64, ptr @"scheme.base:%expt-exact"
  call void @rt_check_callable(i64 %t1050)
  %t1051 = musttail call fastcc i64 @"scheme.base:code:%expt-exact"(i64 %t1050, i64 3, i64 %a0, i64 %a1, i64 %t1049, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1051
else350:
  %t1052 = call i64 @rt_pow(i64 %a0, i64 %a1)
  ret i64 %t1052
}

define fastcc i64 @"scheme.base:code:%isqrt-loop"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1056 = icmp eq i64 %argc, 2
  br i1 %t1056, label %argok359, label %arityerr358
arityerr358:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.112)
  unreachable
argok359:
  %t1057 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  %t1058 = or i64 %a1, %t1057
  %t1059 = and i64 %t1058, 7
  %t1060 = icmp eq i64 %t1059, 0
  br i1 %t1060, label %fixfast360, label %fixslow361
fixfast360:
  %t1061 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t1057)
  %t1062 = extractvalue {i64, i1} %t1061, 0
  %t1063 = extractvalue {i64, i1} %t1061, 1
  br i1 %t1063, label %fixslow361, label %fixmerge362
fixslow361:
  %t1064 = call i64 @rt_add(i64 %a1, i64 %t1057)
  br label %fixmerge362
fixmerge362:
  %t1065 = phi i64 [ %t1062, %fixfast360 ], [ %t1064, %fixslow361 ]
  %t1066 = call i64 @rt_quotient(i64 %t1065, i64 16)
  %t1067 = or i64 %t1066, %a1
  %t1068 = and i64 %t1067, 7
  %t1069 = icmp eq i64 %t1068, 0
  br i1 %t1069, label %fixfast363, label %fixslow364
fixfast363:
  %t1070 = icmp slt i64 %t1066, %a1
  %t1071 = select i1 %t1070, i64 257, i64 1
  br label %fixmerge365
fixslow364:
  %t1072 = call i64 @rt_lt(i64 %t1066, i64 %a1)
  br label %fixmerge365
fixmerge365:
  %t1073 = phi i64 [ %t1071, %fixfast363 ], [ %t1072, %fixslow364 ]
  %t1074 = icmp ne i64 %t1073, 1
  br i1 %t1074, label %then366, label %else367
then366:
  %t1075 = load i64, ptr @"scheme.base:%isqrt-loop"
  call void @rt_check_callable(i64 %t1075)
  %t1076 = musttail call fastcc i64 @"scheme.base:code:%isqrt-loop"(i64 %t1075, i64 2, i64 %a0, i64 %t1066, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1076
else367:
  ret i64 %a1
}

define fastcc i64 @"scheme.base:code:%isqrt"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1080 = icmp eq i64 %argc, 1
  br i1 %t1080, label %argok369, label %arityerr368
arityerr368:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.114)
  unreachable
argok369:
  %t1081 = or i64 %a0, 0
  %t1082 = and i64 %t1081, 7
  %t1083 = icmp eq i64 %t1082, 0
  br i1 %t1083, label %fixfast370, label %fixslow371
fixfast370:
  %t1084 = icmp eq i64 %a0, 0
  %t1085 = select i1 %t1084, i64 257, i64 1
  br label %fixmerge372
fixslow371:
  %t1086 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge372
fixmerge372:
  %t1087 = phi i64 [ %t1085, %fixfast370 ], [ %t1086, %fixslow371 ]
  %t1088 = icmp ne i64 %t1087, 1
  br i1 %t1088, label %then373, label %else374
then373:
  ret i64 0
else374:
  %t1089 = load i64, ptr @"scheme.base:%isqrt-loop"
  call void @rt_check_callable(i64 %t1089)
  %t1090 = musttail call fastcc i64 @"scheme.base:code:%isqrt-loop"(i64 %t1089, i64 2, i64 %a0, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1090
}

define fastcc i64 @"scheme.base:code:exact-integer-sqrt"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1094 = icmp eq i64 %argc, 1
  br i1 %t1094, label %argok376, label %arityerr375
arityerr375:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.116)
  unreachable
argok376:
  %t1095 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t1095)
  %t1096 = call fastcc i64 @"scheme.base:code:exact-integer?"(i64 %t1095, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1097 = icmp ne i64 %t1096, 1
  br i1 %t1097, label %then377, label %else378
then377:
  %t1098 = or i64 0, %a0
  %t1099 = and i64 %t1098, 7
  %t1100 = icmp eq i64 %t1099, 0
  br i1 %t1100, label %fixfast380, label %fixslow381
fixfast380:
  %t1101 = icmp slt i64 0, %a0
  %t1102 = select i1 %t1101, i64 257, i64 1
  br label %fixmerge382
fixslow381:
  %t1103 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge382
fixmerge382:
  %t1104 = phi i64 [ %t1102, %fixfast380 ], [ %t1103, %fixslow381 ]
  %t1105 = icmp ne i64 %t1104, 1
  br i1 %t1105, label %then383, label %else384
then383:
  br label %merge385
else384:
  %t1106 = or i64 %a0, 0
  %t1107 = and i64 %t1106, 7
  %t1108 = icmp eq i64 %t1107, 0
  br i1 %t1108, label %fixfast386, label %fixslow387
fixfast386:
  %t1109 = icmp eq i64 %a0, 0
  %t1110 = select i1 %t1109, i64 257, i64 1
  br label %fixmerge388
fixslow387:
  %t1111 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge388
fixmerge388:
  %t1112 = phi i64 [ %t1110, %fixfast386 ], [ %t1111, %fixslow387 ]
  br label %merge385
merge385:
  %t1113 = phi i64 [ 257, %then383 ], [ %t1112, %fixmerge388 ]
  br label %merge379
else378:
  br label %merge379
merge379:
  %t1114 = phi i64 [ %t1113, %merge385 ], [ 1, %else378 ]
  %t1115 = icmp ne i64 %t1114, 1
  br i1 %t1115, label %then389, label %else390
then389:
  %t1116 = load i64, ptr @"scheme.base:%isqrt"
  call void @rt_check_callable(i64 %t1116)
  %t1117 = call fastcc i64 @"scheme.base:code:%isqrt"(i64 %t1116, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1118 = or i64 %t1117, %t1117
  %t1119 = and i64 %t1118, 7
  %t1120 = icmp eq i64 %t1119, 0
  br i1 %t1120, label %fixfast391, label %fixslow392
fixfast391:
  %t1121 = ashr i64 %t1117, 3
  %t1122 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1121, i64 %t1117)
  %t1123 = extractvalue {i64, i1} %t1122, 0
  %t1124 = extractvalue {i64, i1} %t1122, 1
  br i1 %t1124, label %fixslow392, label %fixmerge393
fixslow392:
  %t1125 = call i64 @rt_mul(i64 %t1117, i64 %t1117)
  br label %fixmerge393
fixmerge393:
  %t1126 = phi i64 [ %t1123, %fixfast391 ], [ %t1125, %fixslow392 ]
  %t1127 = or i64 %a0, %t1126
  %t1128 = and i64 %t1127, 7
  %t1129 = icmp eq i64 %t1128, 0
  br i1 %t1129, label %fixfast394, label %fixslow395
fixfast394:
  %t1130 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t1126)
  %t1131 = extractvalue {i64, i1} %t1130, 0
  %t1132 = extractvalue {i64, i1} %t1130, 1
  br i1 %t1132, label %fixslow395, label %fixmerge396
fixslow395:
  %t1133 = call i64 @rt_sub(i64 %a0, i64 %t1126)
  br label %fixmerge396
fixmerge396:
  %t1134 = phi i64 [ %t1131, %fixfast394 ], [ %t1133, %fixslow395 ]
  %t1135 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t1135)
  %t1136 = and i64 %t1135, -8
  %t1137 = inttoptr i64 %t1136 to ptr
  %t1138 = load i64, ptr %t1137
  %t1139 = inttoptr i64 %t1138 to ptr
  %t1140 = musttail call fastcc i64 %t1139(i64 %t1135, i64 2, i64 %t1117, i64 %t1134, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1140
else390:
  %t1141 = ptrtoint ptr @.str.obj.118 to i64
  %t1142 = or i64 %t1141, 7
  %t1143 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1143)
  %t1144 = and i64 %t1143, -8
  %t1145 = inttoptr i64 %t1144 to ptr
  %t1146 = load i64, ptr %t1145
  %t1147 = inttoptr i64 %t1146 to ptr
  %t1148 = musttail call fastcc i64 %t1147(i64 %t1143, i64 2, i64 %t1142, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1148
}

define fastcc i64 @"scheme.base:code:floor"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1152 = icmp eq i64 %argc, 1
  br i1 %t1152, label %argok398, label %arityerr397
arityerr397:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.120)
  unreachable
argok398:
  %t1153 = call i64 @rt_exact_p(i64 %a0)
  %t1154 = icmp ne i64 %t1153, 1
  br i1 %t1154, label %then399, label %else400
then399:
  ret i64 %a0
else400:
  %t1155 = call i64 @rt_flo_floor(i64 %a0)
  ret i64 %t1155
}

define fastcc i64 @"scheme.base:code:ceiling"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1159 = icmp eq i64 %argc, 1
  br i1 %t1159, label %argok402, label %arityerr401
arityerr401:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.122)
  unreachable
argok402:
  %t1160 = call i64 @rt_exact_p(i64 %a0)
  %t1161 = icmp ne i64 %t1160, 1
  br i1 %t1161, label %then403, label %else404
then403:
  ret i64 %a0
else404:
  %t1162 = call i64 @rt_flo_ceiling(i64 %a0)
  ret i64 %t1162
}

define fastcc i64 @"scheme.base:code:truncate"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1166 = icmp eq i64 %argc, 1
  br i1 %t1166, label %argok406, label %arityerr405
arityerr405:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.124)
  unreachable
argok406:
  %t1167 = call i64 @rt_exact_p(i64 %a0)
  %t1168 = icmp ne i64 %t1167, 1
  br i1 %t1168, label %then407, label %else408
then407:
  ret i64 %a0
else408:
  %t1169 = call i64 @rt_flo_truncate(i64 %a0)
  ret i64 %t1169
}

define fastcc i64 @"scheme.base:code:round"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1173 = icmp eq i64 %argc, 1
  br i1 %t1173, label %argok410, label %arityerr409
arityerr409:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.126)
  unreachable
argok410:
  %t1174 = call i64 @rt_exact_p(i64 %a0)
  %t1175 = icmp ne i64 %t1174, 1
  br i1 %t1175, label %then411, label %else412
then411:
  ret i64 %a0
else412:
  %t1176 = call i64 @rt_flo_round(i64 %a0)
  ret i64 %t1176
}

define fastcc i64 @"scheme.base:code:truncate-quotient"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1180 = icmp eq i64 %argc, 2
  br i1 %t1180, label %argok414, label %arityerr413
arityerr413:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.128)
  unreachable
argok414:
  %t1181 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  ret i64 %t1181
}

define fastcc i64 @"scheme.base:code:truncate-remainder"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1185 = icmp eq i64 %argc, 2
  br i1 %t1185, label %argok416, label %arityerr415
arityerr415:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.130)
  unreachable
argok416:
  %t1186 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  ret i64 %t1186
}

define fastcc i64 @"scheme.base:code:floor-remainder"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1190 = icmp eq i64 %argc, 2
  br i1 %t1190, label %argok418, label %arityerr417
arityerr417:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.132)
  unreachable
argok418:
  %t1191 = call i64 @rt_modulo(i64 %a0, i64 %a1)
  ret i64 %t1191
}

define fastcc i64 @"scheme.base:code:floor-quotient"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1195 = icmp eq i64 %argc, 2
  br i1 %t1195, label %argok420, label %arityerr419
arityerr419:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.134)
  unreachable
argok420:
  %t1196 = call i64 @rt_modulo(i64 %a0, i64 %a1)
  %t1197 = or i64 %a0, %t1196
  %t1198 = and i64 %t1197, 7
  %t1199 = icmp eq i64 %t1198, 0
  br i1 %t1199, label %fixfast421, label %fixslow422
fixfast421:
  %t1200 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t1196)
  %t1201 = extractvalue {i64, i1} %t1200, 0
  %t1202 = extractvalue {i64, i1} %t1200, 1
  br i1 %t1202, label %fixslow422, label %fixmerge423
fixslow422:
  %t1203 = call i64 @rt_sub(i64 %a0, i64 %t1196)
  br label %fixmerge423
fixmerge423:
  %t1204 = phi i64 [ %t1201, %fixfast421 ], [ %t1203, %fixslow422 ]
  %t1205 = call i64 @rt_quotient(i64 %t1204, i64 %a1)
  ret i64 %t1205
}

define fastcc i64 @"scheme.base:code:truncate/"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1209 = icmp eq i64 %argc, 2
  br i1 %t1209, label %argok425, label %arityerr424
arityerr424:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.136)
  unreachable
argok425:
  %t1210 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  %t1211 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  %t1212 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t1212)
  %t1213 = and i64 %t1212, -8
  %t1214 = inttoptr i64 %t1213 to ptr
  %t1215 = load i64, ptr %t1214
  %t1216 = inttoptr i64 %t1215 to ptr
  %t1217 = musttail call fastcc i64 %t1216(i64 %t1212, i64 2, i64 %t1210, i64 %t1211, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1217
}

define fastcc i64 @"scheme.base:code:floor/"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1221 = icmp eq i64 %argc, 2
  br i1 %t1221, label %argok427, label %arityerr426
arityerr426:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.138)
  unreachable
argok427:
  %t1222 = load i64, ptr @"scheme.base:floor-quotient"
  call void @rt_check_callable(i64 %t1222)
  %t1223 = call fastcc i64 @"scheme.base:code:floor-quotient"(i64 %t1222, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1224 = call i64 @rt_modulo(i64 %a0, i64 %a1)
  %t1225 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t1225)
  %t1226 = and i64 %t1225, -8
  %t1227 = inttoptr i64 %t1226 to ptr
  %t1228 = load i64, ptr %t1227
  %t1229 = inttoptr i64 %t1228 to ptr
  %t1230 = musttail call fastcc i64 %t1229(i64 %t1225, i64 2, i64 %t1223, i64 %t1224, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1230
}

define fastcc i64 @"scheme.base:code:numerator"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1234 = icmp eq i64 %argc, 1
  br i1 %t1234, label %argok429, label %arityerr428
arityerr428:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.140)
  unreachable
argok429:
  %t1235 = call i64 @rt_integer_p(i64 %a0)
  %t1236 = icmp ne i64 %t1235, 1
  br i1 %t1236, label %then430, label %else431
then430:
  ret i64 %a0
else431:
  %t1237 = ptrtoint ptr @.str.obj.142 to i64
  %t1238 = or i64 %t1237, 7
  %t1239 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1239)
  %t1240 = and i64 %t1239, -8
  %t1241 = inttoptr i64 %t1240 to ptr
  %t1242 = load i64, ptr %t1241
  %t1243 = inttoptr i64 %t1242 to ptr
  %t1244 = musttail call fastcc i64 %t1243(i64 %t1239, i64 2, i64 %t1238, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1244
}

define fastcc i64 @"scheme.base:code:denominator"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1248 = icmp eq i64 %argc, 1
  br i1 %t1248, label %argok433, label %arityerr432
arityerr432:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.144)
  unreachable
argok433:
  %t1249 = call i64 @rt_integer_p(i64 %a0)
  %t1250 = icmp ne i64 %t1249, 1
  br i1 %t1250, label %then434, label %else435
then434:
  %t1251 = call i64 @rt_exact_p(i64 %a0)
  %t1252 = icmp ne i64 %t1251, 1
  br i1 %t1252, label %then436, label %else437
then436:
  ret i64 8
else437:
  %t1253 = ptrtoint ptr @.flo.110 to i64
  %t1254 = or i64 %t1253, 7
  ret i64 %t1254
else435:
  %t1255 = ptrtoint ptr @.str.obj.146 to i64
  %t1256 = or i64 %t1255, 7
  %t1257 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1257)
  %t1258 = and i64 %t1257, -8
  %t1259 = inttoptr i64 %t1258 to ptr
  %t1260 = load i64, ptr %t1259
  %t1261 = inttoptr i64 %t1260 to ptr
  %t1262 = musttail call fastcc i64 %t1261(i64 %t1257, i64 2, i64 %t1256, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1262
}

define fastcc i64 @"scheme.base:code:inexact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1266 = icmp eq i64 %argc, 1
  br i1 %t1266, label %argok439, label %arityerr438
arityerr438:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.148)
  unreachable
argok439:
  %t1267 = call i64 @rt_exact_to_inexact(i64 %a0)
  ret i64 %t1267
}

define fastcc i64 @"scheme.base:code:exact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1271 = icmp eq i64 %argc, 1
  br i1 %t1271, label %argok441, label %arityerr440
arityerr440:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.150)
  unreachable
argok441:
  %t1272 = call i64 @rt_inexact_to_exact(i64 %a0)
  ret i64 %t1272
}

define fastcc i64 @"scheme.base:code:string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1276 = icmp sge i64 %argc, 0
  br i1 %t1276, label %argok443, label %arityerr442
arityerr442:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.152)
  unreachable
argok443:
  %t1277 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1277
  %t1278 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1278
  %t1279 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1279
  %t1280 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1280
  %t1281 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1281
  %t1282 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1282
  %t1283 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1283
  %t1284 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1284
  %t1285 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t1286 = call i64 @rt_list_to_string(i64 %t1285)
  ret i64 %t1286
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1287 = call i64 @rt_list_to_string(i64 2)
  ret i64 %t1287
}

define fastcc i64 @"scheme.base:code:%str-concat"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1291 = icmp eq i64 %argc, 1
  br i1 %t1291, label %argok445, label %arityerr444
arityerr444:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.154)
  unreachable
argok445:
  %t1292 = call i64 @rt_null_p(i64 %a0)
  %t1293 = icmp ne i64 %t1292, 1
  br i1 %t1293, label %then446, label %else447
then446:
  %t1294 = ptrtoint ptr @.str.obj.156 to i64
  %t1295 = or i64 %t1294, 7
  ret i64 %t1295
else447:
  %t1296 = call i64 @rt_car(i64 %a0)
  %t1297 = call i64 @rt_cdr(i64 %a0)
  %t1298 = load i64, ptr @"scheme.base:%str-concat"
  call void @rt_check_callable(i64 %t1298)
  %t1299 = call fastcc i64 @"scheme.base:code:%str-concat"(i64 %t1298, i64 1, i64 %t1297, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1300 = call i64 @rt_string_append(i64 %t1296, i64 %t1299)
  ret i64 %t1300
}

define fastcc i64 @"scheme.base:code:chr-cmp"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1304 = icmp eq i64 %argc, 4
  br i1 %t1304, label %argok449, label %arityerr448
arityerr448:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.158)
  unreachable
argok449:
  %t1305 = call i64 @rt_char_to_integer(i64 %a1)
  %t1306 = call i64 @rt_char_to_integer(i64 %a2)
  call void @rt_check_callable(i64 %a0)
  %t1307 = and i64 %a0, -8
  %t1308 = inttoptr i64 %t1307 to ptr
  %t1309 = load i64, ptr %t1308
  %t1310 = inttoptr i64 %t1309 to ptr
  %t1311 = call fastcc i64%t1310(i64 %a0, i64 2, i64 %t1305, i64 %t1306, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1312 = icmp ne i64 %t1311, 1
  br i1 %t1312, label %then450, label %else451
then450:
  %t1313 = call i64 @rt_null_p(i64 %a3)
  %t1314 = icmp ne i64 %t1313, 1
  br i1 %t1314, label %then452, label %else453
then452:
  ret i64 257
else453:
  %t1315 = call i64 @rt_car(i64 %a3)
  %t1316 = call i64 @rt_cdr(i64 %a3)
  %t1317 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1317)
  %t1318 = musttail call fastcc i64 @"scheme.base:code:chr-cmp"(i64 %t1317, i64 4, i64 %a0, i64 %a2, i64 %t1315, i64 %t1316, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1318
else451:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_551"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1322 = icmp eq i64 %argc, 2
  br i1 %t1322, label %argok455, label %arityerr454
arityerr454:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok455:
  %t1323 = or i64 %a0, %a1
  %t1324 = and i64 %t1323, 7
  %t1325 = icmp eq i64 %t1324, 0
  br i1 %t1325, label %fixfast456, label %fixslow457
fixfast456:
  %t1326 = icmp eq i64 %a0, %a1
  %t1327 = select i1 %t1326, i64 257, i64 1
  br label %fixmerge458
fixslow457:
  %t1328 = call i64 @rt_num_eq(i64 %a0, i64 %a1)
  br label %fixmerge458
fixmerge458:
  %t1329 = phi i64 [ %t1327, %fixfast456 ], [ %t1328, %fixslow457 ]
  ret i64 %t1329
}

define fastcc i64 @"scheme.base:code:char=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1330 = icmp sge i64 %argc, 2
  br i1 %t1330, label %argok460, label %arityerr459
arityerr459:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.160)
  unreachable
argok460:
  %t1331 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1331
  %t1332 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1332
  %t1333 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1333
  %t1334 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1334
  %t1335 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1335
  %t1336 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1336
  %t1337 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1337
  %t1338 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1338
  %t1339 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t1340 = ptrtoint ptr @"clo.scheme.base:code_551" to i64
  %t1341 = or i64 %t1340, 4
  %t1342 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1342)
  %t1343 = musttail call fastcc i64 @"scheme.base:code:chr-cmp"(i64 %t1342, i64 4, i64 %t1341, i64 %a0, i64 %a1, i64 %t1339, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1343
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1344 = ptrtoint ptr @"clo.scheme.base:code_551" to i64
  %t1345 = or i64 %t1344, 4
  %t1346 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1346)
  %t1347 = musttail call fastcc i64 @"scheme.base:code:chr-cmp"(i64 %t1346, i64 4, i64 %t1345, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1347
}

define fastcc i64 @"scheme.base:code_561"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1351 = icmp eq i64 %argc, 2
  br i1 %t1351, label %argok462, label %arityerr461
arityerr461:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok462:
  %t1352 = or i64 %a0, %a1
  %t1353 = and i64 %t1352, 7
  %t1354 = icmp eq i64 %t1353, 0
  br i1 %t1354, label %fixfast463, label %fixslow464
fixfast463:
  %t1355 = icmp slt i64 %a0, %a1
  %t1356 = select i1 %t1355, i64 257, i64 1
  br label %fixmerge465
fixslow464:
  %t1357 = call i64 @rt_lt(i64 %a0, i64 %a1)
  br label %fixmerge465
fixmerge465:
  %t1358 = phi i64 [ %t1356, %fixfast463 ], [ %t1357, %fixslow464 ]
  ret i64 %t1358
}

define fastcc i64 @"scheme.base:code:char<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1359 = icmp sge i64 %argc, 2
  br i1 %t1359, label %argok467, label %arityerr466
arityerr466:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.162)
  unreachable
argok467:
  %t1360 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1360
  %t1361 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1361
  %t1362 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1362
  %t1363 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1363
  %t1364 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1364
  %t1365 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1365
  %t1366 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1366
  %t1367 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1367
  %t1368 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t1369 = ptrtoint ptr @"clo.scheme.base:code_561" to i64
  %t1370 = or i64 %t1369, 4
  %t1371 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1371)
  %t1372 = musttail call fastcc i64 @"scheme.base:code:chr-cmp"(i64 %t1371, i64 4, i64 %t1370, i64 %a0, i64 %a1, i64 %t1368, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1372
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1373 = ptrtoint ptr @"clo.scheme.base:code_561" to i64
  %t1374 = or i64 %t1373, 4
  %t1375 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1375)
  %t1376 = musttail call fastcc i64 @"scheme.base:code:chr-cmp"(i64 %t1375, i64 4, i64 %t1374, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1376
}

define fastcc i64 @"scheme.base:code_571"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1380 = icmp eq i64 %argc, 2
  br i1 %t1380, label %argok469, label %arityerr468
arityerr468:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok469:
  %t1381 = or i64 %a1, %a0
  %t1382 = and i64 %t1381, 7
  %t1383 = icmp eq i64 %t1382, 0
  br i1 %t1383, label %fixfast470, label %fixslow471
fixfast470:
  %t1384 = icmp slt i64 %a1, %a0
  %t1385 = select i1 %t1384, i64 257, i64 1
  br label %fixmerge472
fixslow471:
  %t1386 = call i64 @rt_lt(i64 %a1, i64 %a0)
  br label %fixmerge472
fixmerge472:
  %t1387 = phi i64 [ %t1385, %fixfast470 ], [ %t1386, %fixslow471 ]
  ret i64 %t1387
}

define fastcc i64 @"scheme.base:code:char>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1388 = icmp sge i64 %argc, 2
  br i1 %t1388, label %argok474, label %arityerr473
arityerr473:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.164)
  unreachable
argok474:
  %t1389 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1389
  %t1390 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1390
  %t1391 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1391
  %t1392 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1392
  %t1393 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1393
  %t1394 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1394
  %t1395 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1395
  %t1396 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1396
  %t1397 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t1398 = ptrtoint ptr @"clo.scheme.base:code_571" to i64
  %t1399 = or i64 %t1398, 4
  %t1400 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1400)
  %t1401 = musttail call fastcc i64 @"scheme.base:code:chr-cmp"(i64 %t1400, i64 4, i64 %t1399, i64 %a0, i64 %a1, i64 %t1397, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1401
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1402 = ptrtoint ptr @"clo.scheme.base:code_571" to i64
  %t1403 = or i64 %t1402, 4
  %t1404 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1404)
  %t1405 = musttail call fastcc i64 @"scheme.base:code:chr-cmp"(i64 %t1404, i64 4, i64 %t1403, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1405
}

define fastcc i64 @"scheme.base:code_581"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1409 = icmp eq i64 %argc, 2
  br i1 %t1409, label %argok476, label %arityerr475
arityerr475:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok476:
  %t1410 = or i64 %a0, %a1
  %t1411 = and i64 %t1410, 7
  %t1412 = icmp eq i64 %t1411, 0
  br i1 %t1412, label %fixfast477, label %fixslow478
fixfast477:
  %t1413 = icmp slt i64 %a0, %a1
  %t1414 = select i1 %t1413, i64 257, i64 1
  br label %fixmerge479
fixslow478:
  %t1415 = call i64 @rt_lt(i64 %a0, i64 %a1)
  br label %fixmerge479
fixmerge479:
  %t1416 = phi i64 [ %t1414, %fixfast477 ], [ %t1415, %fixslow478 ]
  %t1417 = icmp ne i64 %t1416, 1
  br i1 %t1417, label %then480, label %else481
then480:
  ret i64 257
else481:
  %t1418 = or i64 %a0, %a1
  %t1419 = and i64 %t1418, 7
  %t1420 = icmp eq i64 %t1419, 0
  br i1 %t1420, label %fixfast482, label %fixslow483
fixfast482:
  %t1421 = icmp eq i64 %a0, %a1
  %t1422 = select i1 %t1421, i64 257, i64 1
  br label %fixmerge484
fixslow483:
  %t1423 = call i64 @rt_num_eq(i64 %a0, i64 %a1)
  br label %fixmerge484
fixmerge484:
  %t1424 = phi i64 [ %t1422, %fixfast482 ], [ %t1423, %fixslow483 ]
  ret i64 %t1424
}

define fastcc i64 @"scheme.base:code:char<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1425 = icmp sge i64 %argc, 2
  br i1 %t1425, label %argok486, label %arityerr485
arityerr485:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.166)
  unreachable
argok486:
  %t1426 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1426
  %t1427 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1427
  %t1428 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1428
  %t1429 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1429
  %t1430 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1430
  %t1431 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1431
  %t1432 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1432
  %t1433 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1433
  %t1434 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t1435 = ptrtoint ptr @"clo.scheme.base:code_581" to i64
  %t1436 = or i64 %t1435, 4
  %t1437 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1437)
  %t1438 = musttail call fastcc i64 @"scheme.base:code:chr-cmp"(i64 %t1437, i64 4, i64 %t1436, i64 %a0, i64 %a1, i64 %t1434, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1438
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1439 = ptrtoint ptr @"clo.scheme.base:code_581" to i64
  %t1440 = or i64 %t1439, 4
  %t1441 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1441)
  %t1442 = musttail call fastcc i64 @"scheme.base:code:chr-cmp"(i64 %t1441, i64 4, i64 %t1440, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1442
}

define fastcc i64 @"scheme.base:code_591"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1446 = icmp eq i64 %argc, 2
  br i1 %t1446, label %argok488, label %arityerr487
arityerr487:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok488:
  %t1447 = or i64 %a1, %a0
  %t1448 = and i64 %t1447, 7
  %t1449 = icmp eq i64 %t1448, 0
  br i1 %t1449, label %fixfast489, label %fixslow490
fixfast489:
  %t1450 = icmp slt i64 %a1, %a0
  %t1451 = select i1 %t1450, i64 257, i64 1
  br label %fixmerge491
fixslow490:
  %t1452 = call i64 @rt_lt(i64 %a1, i64 %a0)
  br label %fixmerge491
fixmerge491:
  %t1453 = phi i64 [ %t1451, %fixfast489 ], [ %t1452, %fixslow490 ]
  %t1454 = icmp ne i64 %t1453, 1
  br i1 %t1454, label %then492, label %else493
then492:
  ret i64 257
else493:
  %t1455 = or i64 %a0, %a1
  %t1456 = and i64 %t1455, 7
  %t1457 = icmp eq i64 %t1456, 0
  br i1 %t1457, label %fixfast494, label %fixslow495
fixfast494:
  %t1458 = icmp eq i64 %a0, %a1
  %t1459 = select i1 %t1458, i64 257, i64 1
  br label %fixmerge496
fixslow495:
  %t1460 = call i64 @rt_num_eq(i64 %a0, i64 %a1)
  br label %fixmerge496
fixmerge496:
  %t1461 = phi i64 [ %t1459, %fixfast494 ], [ %t1460, %fixslow495 ]
  ret i64 %t1461
}

define fastcc i64 @"scheme.base:code:char>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1462 = icmp sge i64 %argc, 2
  br i1 %t1462, label %argok498, label %arityerr497
arityerr497:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.168)
  unreachable
argok498:
  %t1463 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1463
  %t1464 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1464
  %t1465 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1465
  %t1466 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1466
  %t1467 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1467
  %t1468 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1468
  %t1469 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1469
  %t1470 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1470
  %t1471 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t1472 = ptrtoint ptr @"clo.scheme.base:code_591" to i64
  %t1473 = or i64 %t1472, 4
  %t1474 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1474)
  %t1475 = musttail call fastcc i64 @"scheme.base:code:chr-cmp"(i64 %t1474, i64 4, i64 %t1473, i64 %a0, i64 %a1, i64 %t1471, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1475
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1476 = ptrtoint ptr @"clo.scheme.base:code_591" to i64
  %t1477 = or i64 %t1476, 4
  %t1478 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1478)
  %t1479 = musttail call fastcc i64 @"scheme.base:code:chr-cmp"(i64 %t1478, i64 4, i64 %t1477, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1479
}

define fastcc i64 @"scheme.base:code_604"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1483 = icmp eq i64 %argc, 2
  br i1 %t1483, label %argok500, label %arityerr499
arityerr499:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.170)
  unreachable
argok500:
  %t1484 = and i64 %self, -8
  %t1485 = inttoptr i64 %t1484 to ptr
  %t1486 = getelementptr i64, ptr %t1485, i64 1
  %t1487 = load i64, ptr %t1486
  %t1488 = or i64 %a0, %t1487
  %t1489 = and i64 %t1488, 7
  %t1490 = icmp eq i64 %t1489, 0
  br i1 %t1490, label %fixfast501, label %fixslow502
fixfast501:
  %t1491 = icmp slt i64 %a0, %t1487
  %t1492 = select i1 %t1491, i64 257, i64 1
  br label %fixmerge503
fixslow502:
  %t1493 = call i64 @rt_lt(i64 %a0, i64 %t1487)
  br label %fixmerge503
fixmerge503:
  %t1494 = phi i64 [ %t1492, %fixfast501 ], [ %t1493, %fixslow502 ]
  %t1495 = icmp ne i64 %t1494, 1
  br i1 %t1495, label %then504, label %else505
then504:
  ret i64 %a1
else505:
  %t1496 = or i64 %a0, 8
  %t1497 = and i64 %t1496, 7
  %t1498 = icmp eq i64 %t1497, 0
  br i1 %t1498, label %fixfast506, label %fixslow507
fixfast506:
  %t1499 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t1500 = extractvalue {i64, i1} %t1499, 0
  %t1501 = extractvalue {i64, i1} %t1499, 1
  br i1 %t1501, label %fixslow507, label %fixmerge508
fixslow507:
  %t1502 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge508
fixmerge508:
  %t1503 = phi i64 [ %t1500, %fixfast506 ], [ %t1502, %fixslow507 ]
  %t1504 = and i64 %self, -8
  %t1505 = inttoptr i64 %t1504 to ptr
  %t1506 = getelementptr i64, ptr %t1505, i64 3
  %t1507 = load i64, ptr %t1506
  %t1508 = call i64 @rt_string_ref(i64 %t1507, i64 %a0)
  %t1509 = call i64 @rt_cons(i64 %t1508, i64 %a1)
  %t1510 = musttail call fastcc i64 @"scheme.base:code_604"(i64 %self, i64 2, i64 %t1503, i64 %t1509, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1510
}

define fastcc i64 @"scheme.base:code:string->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1511 = icmp sge i64 %argc, 1
  br i1 %t1511, label %argok510, label %arityerr509
arityerr509:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.172)
  unreachable
argok510:
  %t1512 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1512
  %t1513 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1513
  %t1514 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1514
  %t1515 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1515
  %t1516 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1516
  %t1517 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1517
  %t1518 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1518
  %t1519 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1519
  %t1520 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t1521 = call i64 @rt_string_length(i64 %a0)
  %t1522 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t1522)
  %t1523 = call fastcc i64 @"scheme.base:code:rng-start"(i64 %t1522, i64 1, i64 %t1520, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1524 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t1524)
  %t1525 = call fastcc i64 @"scheme.base:code:rng-end"(i64 %t1524, i64 2, i64 %t1520, i64 %t1521, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1526 = load i64, ptr @.sym.slot.174
  %t1527 = icmp eq i64 %t1526, 0
  br i1 %t1527, label %intern511, label %interned512
intern511:
  %t1528 = call i64 @rt_intern(ptr @.str.sym.173)
  store i64 %t1528, ptr @.sym.slot.174
  br label %interned512
interned512:
  %t1529 = phi i64 [ %t1526, %argok510 ], [ %t1528, %intern511 ]
  %t1530 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t1530)
  %t1531 = call fastcc i64 @"scheme.base:code:rng-check"(i64 %t1530, i64 4, i64 %t1529, i64 %t1523, i64 %t1525, i64 %t1521, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1532 = call ptr @rt_alloc_words(i64 4)
  %t1533 = ptrtoint ptr %t1532 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_604" to i64), ptr %t1532
  %t1534 = or i64 %t1533, 4
  %t1535 = getelementptr i64, ptr %t1532, i64 1
  store i64 %t1523, ptr %t1535
  %t1536 = getelementptr i64, ptr %t1532, i64 2
  store i64 %t1534, ptr %t1536
  %t1537 = getelementptr i64, ptr %t1532, i64 3
  store i64 %a0, ptr %t1537
  %t1538 = or i64 %t1525, 8
  %t1539 = and i64 %t1538, 7
  %t1540 = icmp eq i64 %t1539, 0
  br i1 %t1540, label %fixfast513, label %fixslow514
fixfast513:
  %t1541 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1525, i64 8)
  %t1542 = extractvalue {i64, i1} %t1541, 0
  %t1543 = extractvalue {i64, i1} %t1541, 1
  br i1 %t1543, label %fixslow514, label %fixmerge515
fixslow514:
  %t1544 = call i64 @rt_sub(i64 %t1525, i64 8)
  br label %fixmerge515
fixmerge515:
  %t1545 = phi i64 [ %t1542, %fixfast513 ], [ %t1544, %fixslow514 ]
  %t1546 = musttail call fastcc i64 @"scheme.base:code_604"(i64 %t1534, i64 2, i64 %t1545, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1546
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1547 = call i64 @rt_string_length(i64 %a0)
  %t1548 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t1548)
  %t1549 = call fastcc i64 @"scheme.base:code:rng-start"(i64 %t1548, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1550 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t1550)
  %t1551 = call fastcc i64 @"scheme.base:code:rng-end"(i64 %t1550, i64 2, i64 2, i64 %t1547, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1552 = load i64, ptr @.sym.slot.174
  %t1553 = icmp eq i64 %t1552, 0
  br i1 %t1553, label %intern516, label %interned517
intern516:
  %t1554 = call i64 @rt_intern(ptr @.str.sym.173)
  store i64 %t1554, ptr @.sym.slot.174
  br label %interned517
interned517:
  %t1555 = phi i64 [ %t1552, %entry ], [ %t1554, %intern516 ]
  %t1556 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t1556)
  %t1557 = call fastcc i64 @"scheme.base:code:rng-check"(i64 %t1556, i64 4, i64 %t1555, i64 %t1549, i64 %t1551, i64 %t1547, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1558 = call ptr @rt_alloc_words(i64 4)
  %t1559 = ptrtoint ptr %t1558 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_604" to i64), ptr %t1558
  %t1560 = or i64 %t1559, 4
  %t1561 = getelementptr i64, ptr %t1558, i64 1
  store i64 %t1549, ptr %t1561
  %t1562 = getelementptr i64, ptr %t1558, i64 2
  store i64 %t1560, ptr %t1562
  %t1563 = getelementptr i64, ptr %t1558, i64 3
  store i64 %a0, ptr %t1563
  %t1564 = or i64 %t1551, 8
  %t1565 = and i64 %t1564, 7
  %t1566 = icmp eq i64 %t1565, 0
  br i1 %t1566, label %fixfast518, label %fixslow519
fixfast518:
  %t1567 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1551, i64 8)
  %t1568 = extractvalue {i64, i1} %t1567, 0
  %t1569 = extractvalue {i64, i1} %t1567, 1
  br i1 %t1569, label %fixslow519, label %fixmerge520
fixslow519:
  %t1570 = call i64 @rt_sub(i64 %t1551, i64 8)
  br label %fixmerge520
fixmerge520:
  %t1571 = phi i64 [ %t1568, %fixfast518 ], [ %t1570, %fixslow519 ]
  %t1572 = musttail call fastcc i64 @"scheme.base:code_604"(i64 %t1560, i64 2, i64 %t1571, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1572
}

define fastcc i64 @"scheme.base:code:ns-digits"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1576 = icmp eq i64 %argc, 2
  br i1 %t1576, label %argok522, label %arityerr521
arityerr521:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.176)
  unreachable
argok522:
  %t1577 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t1577)
  %t1578 = musttail call fastcc i64 @"scheme.base:code:ns-digits-radix"(i64 %t1577, i64 3, i64 %a0, i64 80, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1578
}

define fastcc i64 @"scheme.base:code:%ns-digit-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1582 = icmp eq i64 %argc, 1
  br i1 %t1582, label %argok524, label %arityerr523
arityerr523:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.178)
  unreachable
argok524:
  %t1583 = or i64 %a0, 80
  %t1584 = and i64 %t1583, 7
  %t1585 = icmp eq i64 %t1584, 0
  br i1 %t1585, label %fixfast525, label %fixslow526
fixfast525:
  %t1586 = icmp slt i64 %a0, 80
  %t1587 = select i1 %t1586, i64 257, i64 1
  br label %fixmerge527
fixslow526:
  %t1588 = call i64 @rt_lt(i64 %a0, i64 80)
  br label %fixmerge527
fixmerge527:
  %t1589 = phi i64 [ %t1587, %fixfast525 ], [ %t1588, %fixslow526 ]
  %t1590 = icmp ne i64 %t1589, 1
  br i1 %t1590, label %then528, label %else529
then528:
  %t1591 = or i64 384, %a0
  %t1592 = and i64 %t1591, 7
  %t1593 = icmp eq i64 %t1592, 0
  br i1 %t1593, label %fixfast530, label %fixslow531
fixfast530:
  %t1594 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 384, i64 %a0)
  %t1595 = extractvalue {i64, i1} %t1594, 0
  %t1596 = extractvalue {i64, i1} %t1594, 1
  br i1 %t1596, label %fixslow531, label %fixmerge532
fixslow531:
  %t1597 = call i64 @rt_add(i64 384, i64 %a0)
  br label %fixmerge532
fixmerge532:
  %t1598 = phi i64 [ %t1595, %fixfast530 ], [ %t1597, %fixslow531 ]
  %t1599 = call i64 @rt_integer_to_char(i64 %t1598)
  ret i64 %t1599
else529:
  %t1600 = or i64 696, %a0
  %t1601 = and i64 %t1600, 7
  %t1602 = icmp eq i64 %t1601, 0
  br i1 %t1602, label %fixfast533, label %fixslow534
fixfast533:
  %t1603 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 696, i64 %a0)
  %t1604 = extractvalue {i64, i1} %t1603, 0
  %t1605 = extractvalue {i64, i1} %t1603, 1
  br i1 %t1605, label %fixslow534, label %fixmerge535
fixslow534:
  %t1606 = call i64 @rt_add(i64 696, i64 %a0)
  br label %fixmerge535
fixmerge535:
  %t1607 = phi i64 [ %t1604, %fixfast533 ], [ %t1606, %fixslow534 ]
  %t1608 = call i64 @rt_integer_to_char(i64 %t1607)
  ret i64 %t1608
}

define fastcc i64 @"scheme.base:code:ns-digits-radix"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1612 = icmp eq i64 %argc, 3
  br i1 %t1612, label %argok537, label %arityerr536
arityerr536:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.180)
  unreachable
argok537:
  %t1613 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  %t1614 = or i64 0, %t1613
  %t1615 = and i64 %t1614, 7
  %t1616 = icmp eq i64 %t1615, 0
  br i1 %t1616, label %fixfast538, label %fixslow539
fixfast538:
  %t1617 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %t1613)
  %t1618 = extractvalue {i64, i1} %t1617, 0
  %t1619 = extractvalue {i64, i1} %t1617, 1
  br i1 %t1619, label %fixslow539, label %fixmerge540
fixslow539:
  %t1620 = call i64 @rt_sub(i64 0, i64 %t1613)
  br label %fixmerge540
fixmerge540:
  %t1621 = phi i64 [ %t1618, %fixfast538 ], [ %t1620, %fixslow539 ]
  %t1622 = load i64, ptr @"scheme.base:%ns-digit-char"
  call void @rt_check_callable(i64 %t1622)
  %t1623 = call fastcc i64 @"scheme.base:code:%ns-digit-char"(i64 %t1622, i64 1, i64 %t1621, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1624 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  %t1625 = or i64 %t1624, 0
  %t1626 = and i64 %t1625, 7
  %t1627 = icmp eq i64 %t1626, 0
  br i1 %t1627, label %fixfast541, label %fixslow542
fixfast541:
  %t1628 = icmp eq i64 %t1624, 0
  %t1629 = select i1 %t1628, i64 257, i64 1
  br label %fixmerge543
fixslow542:
  %t1630 = call i64 @rt_num_eq(i64 %t1624, i64 0)
  br label %fixmerge543
fixmerge543:
  %t1631 = phi i64 [ %t1629, %fixfast541 ], [ %t1630, %fixslow542 ]
  %t1632 = icmp ne i64 %t1631, 1
  br i1 %t1632, label %then544, label %else545
then544:
  %t1633 = call i64 @rt_cons(i64 %t1623, i64 %a2)
  ret i64 %t1633
else545:
  %t1634 = call i64 @rt_cons(i64 %t1623, i64 %a2)
  %t1635 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t1635)
  %t1636 = musttail call fastcc i64 @"scheme.base:code:ns-digits-radix"(i64 %t1635, i64 3, i64 %t1624, i64 %a1, i64 %t1634, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1636
}

define fastcc i64 @"scheme.base:code:%radix-ok?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1640 = icmp eq i64 %argc, 1
  br i1 %t1640, label %argok547, label %arityerr546
arityerr546:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.182)
  unreachable
argok547:
  %t1641 = or i64 %a0, 80
  %t1642 = and i64 %t1641, 7
  %t1643 = icmp eq i64 %t1642, 0
  br i1 %t1643, label %fixfast548, label %fixslow549
fixfast548:
  %t1644 = icmp eq i64 %a0, 80
  %t1645 = select i1 %t1644, i64 257, i64 1
  br label %fixmerge550
fixslow549:
  %t1646 = call i64 @rt_num_eq(i64 %a0, i64 80)
  br label %fixmerge550
fixmerge550:
  %t1647 = phi i64 [ %t1645, %fixfast548 ], [ %t1646, %fixslow549 ]
  %t1648 = icmp ne i64 %t1647, 1
  br i1 %t1648, label %then551, label %else552
then551:
  ret i64 257
else552:
  %t1649 = or i64 %a0, 128
  %t1650 = and i64 %t1649, 7
  %t1651 = icmp eq i64 %t1650, 0
  br i1 %t1651, label %fixfast553, label %fixslow554
fixfast553:
  %t1652 = icmp eq i64 %a0, 128
  %t1653 = select i1 %t1652, i64 257, i64 1
  br label %fixmerge555
fixslow554:
  %t1654 = call i64 @rt_num_eq(i64 %a0, i64 128)
  br label %fixmerge555
fixmerge555:
  %t1655 = phi i64 [ %t1653, %fixfast553 ], [ %t1654, %fixslow554 ]
  %t1656 = icmp ne i64 %t1655, 1
  br i1 %t1656, label %then556, label %else557
then556:
  ret i64 257
else557:
  %t1657 = or i64 %a0, 64
  %t1658 = and i64 %t1657, 7
  %t1659 = icmp eq i64 %t1658, 0
  br i1 %t1659, label %fixfast558, label %fixslow559
fixfast558:
  %t1660 = icmp eq i64 %a0, 64
  %t1661 = select i1 %t1660, i64 257, i64 1
  br label %fixmerge560
fixslow559:
  %t1662 = call i64 @rt_num_eq(i64 %a0, i64 64)
  br label %fixmerge560
fixmerge560:
  %t1663 = phi i64 [ %t1661, %fixfast558 ], [ %t1662, %fixslow559 ]
  %t1664 = icmp ne i64 %t1663, 1
  br i1 %t1664, label %then561, label %else562
then561:
  ret i64 257
else562:
  %t1665 = or i64 %a0, 16
  %t1666 = and i64 %t1665, 7
  %t1667 = icmp eq i64 %t1666, 0
  br i1 %t1667, label %fixfast563, label %fixslow564
fixfast563:
  %t1668 = icmp eq i64 %a0, 16
  %t1669 = select i1 %t1668, i64 257, i64 1
  br label %fixmerge565
fixslow564:
  %t1670 = call i64 @rt_num_eq(i64 %a0, i64 16)
  br label %fixmerge565
fixmerge565:
  %t1671 = phi i64 [ %t1669, %fixfast563 ], [ %t1670, %fixslow564 ]
  ret i64 %t1671
}

define fastcc i64 @"scheme.base:code:number->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1675 = icmp sge i64 %argc, 1
  br i1 %t1675, label %argok567, label %arityerr566
arityerr566:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.184)
  unreachable
argok567:
  %t1676 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1676
  %t1677 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1677
  %t1678 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1678
  %t1679 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1679
  %t1680 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1680
  %t1681 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1681
  %t1682 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1682
  %t1683 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1683
  %t1684 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t1685 = call i64 @rt_null_p(i64 %t1684)
  %t1686 = icmp ne i64 %t1685, 1
  br i1 %t1686, label %then568, label %else569
then568:
  br label %merge570
else569:
  %t1687 = call i64 @rt_car(i64 %t1684)
  br label %merge570
merge570:
  %t1688 = phi i64 [ 80, %then568 ], [ %t1687, %else569 ]
  %t1689 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t1689)
  %t1690 = call fastcc i64 @"scheme.base:code:%radix-ok?"(i64 %t1689, i64 1, i64 %t1688, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1691 = icmp ne i64 %t1690, 1
  br i1 %t1691, label %then571, label %else572
then571:
  %t1692 = call i64 @rt_exact_p(i64 %a0)
  %t1693 = icmp ne i64 %t1692, 1
  br i1 %t1693, label %then573, label %else574
then573:
  %t1694 = or i64 %a0, 0
  %t1695 = and i64 %t1694, 7
  %t1696 = icmp eq i64 %t1695, 0
  br i1 %t1696, label %fixfast575, label %fixslow576
fixfast575:
  %t1697 = icmp eq i64 %a0, 0
  %t1698 = select i1 %t1697, i64 257, i64 1
  br label %fixmerge577
fixslow576:
  %t1699 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge577
fixmerge577:
  %t1700 = phi i64 [ %t1698, %fixfast575 ], [ %t1699, %fixslow576 ]
  %t1701 = icmp ne i64 %t1700, 1
  br i1 %t1701, label %then578, label %else579
then578:
  %t1702 = ptrtoint ptr @.str.obj.186 to i64
  %t1703 = or i64 %t1702, 7
  %t1704 = call i64 @rt_string_copy(i64 %t1703)
  ret i64 %t1704
else579:
  %t1705 = or i64 %a0, 0
  %t1706 = and i64 %t1705, 7
  %t1707 = icmp eq i64 %t1706, 0
  br i1 %t1707, label %fixfast580, label %fixslow581
fixfast580:
  %t1708 = icmp slt i64 %a0, 0
  %t1709 = select i1 %t1708, i64 257, i64 1
  br label %fixmerge582
fixslow581:
  %t1710 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge582
fixmerge582:
  %t1711 = phi i64 [ %t1709, %fixfast580 ], [ %t1710, %fixslow581 ]
  %t1712 = icmp ne i64 %t1711, 1
  br i1 %t1712, label %then583, label %else584
then583:
  %t1713 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t1713)
  %t1714 = call fastcc i64 @"scheme.base:code:ns-digits-radix"(i64 %t1713, i64 3, i64 %a0, i64 %t1688, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1715 = call i64 @rt_cons(i64 11529, i64 %t1714)
  %t1716 = call i64 @rt_list_to_string(i64 %t1715)
  ret i64 %t1716
else584:
  %t1717 = or i64 0, %a0
  %t1718 = and i64 %t1717, 7
  %t1719 = icmp eq i64 %t1718, 0
  br i1 %t1719, label %fixfast585, label %fixslow586
fixfast585:
  %t1720 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t1721 = extractvalue {i64, i1} %t1720, 0
  %t1722 = extractvalue {i64, i1} %t1720, 1
  br i1 %t1722, label %fixslow586, label %fixmerge587
fixslow586:
  %t1723 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge587
fixmerge587:
  %t1724 = phi i64 [ %t1721, %fixfast585 ], [ %t1723, %fixslow586 ]
  %t1725 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t1725)
  %t1726 = call fastcc i64 @"scheme.base:code:ns-digits-radix"(i64 %t1725, i64 3, i64 %t1724, i64 %t1688, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1727 = call i64 @rt_list_to_string(i64 %t1726)
  ret i64 %t1727
else574:
  %t1728 = or i64 %t1688, 80
  %t1729 = and i64 %t1728, 7
  %t1730 = icmp eq i64 %t1729, 0
  br i1 %t1730, label %fixfast588, label %fixslow589
fixfast588:
  %t1731 = icmp eq i64 %t1688, 80
  %t1732 = select i1 %t1731, i64 257, i64 1
  br label %fixmerge590
fixslow589:
  %t1733 = call i64 @rt_num_eq(i64 %t1688, i64 80)
  br label %fixmerge590
fixmerge590:
  %t1734 = phi i64 [ %t1732, %fixfast588 ], [ %t1733, %fixslow589 ]
  %t1735 = icmp ne i64 %t1734, 1
  br i1 %t1735, label %then591, label %else592
then591:
  %t1736 = call i64 @rt_flonum_to_string(i64 %a0)
  ret i64 %t1736
else592:
  %t1737 = ptrtoint ptr @.str.obj.188 to i64
  %t1738 = or i64 %t1737, 7
  %t1739 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1739)
  %t1740 = and i64 %t1739, -8
  %t1741 = inttoptr i64 %t1740 to ptr
  %t1742 = load i64, ptr %t1741
  %t1743 = inttoptr i64 %t1742 to ptr
  %t1744 = musttail call fastcc i64 %t1743(i64 %t1739, i64 2, i64 %t1738, i64 %t1688, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1744
else572:
  %t1745 = ptrtoint ptr @.str.obj.190 to i64
  %t1746 = or i64 %t1745, 7
  %t1747 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1747)
  %t1748 = and i64 %t1747, -8
  %t1749 = inttoptr i64 %t1748 to ptr
  %t1750 = load i64, ptr %t1749
  %t1751 = inttoptr i64 %t1750 to ptr
  %t1752 = musttail call fastcc i64 %t1751(i64 %t1747, i64 2, i64 %t1746, i64 %t1688, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1752
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cnumber->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1753 = call i64 @rt_null_p(i64 2)
  %t1754 = icmp ne i64 %t1753, 1
  br i1 %t1754, label %then593, label %else594
then593:
  br label %merge595
else594:
  %t1755 = call i64 @rt_car(i64 2)
  br label %merge595
merge595:
  %t1756 = phi i64 [ 80, %then593 ], [ %t1755, %else594 ]
  %t1757 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t1757)
  %t1758 = call fastcc i64 @"scheme.base:code:%radix-ok?"(i64 %t1757, i64 1, i64 %t1756, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1759 = icmp ne i64 %t1758, 1
  br i1 %t1759, label %then596, label %else597
then596:
  %t1760 = call i64 @rt_exact_p(i64 %a0)
  %t1761 = icmp ne i64 %t1760, 1
  br i1 %t1761, label %then598, label %else599
then598:
  %t1762 = or i64 %a0, 0
  %t1763 = and i64 %t1762, 7
  %t1764 = icmp eq i64 %t1763, 0
  br i1 %t1764, label %fixfast600, label %fixslow601
fixfast600:
  %t1765 = icmp eq i64 %a0, 0
  %t1766 = select i1 %t1765, i64 257, i64 1
  br label %fixmerge602
fixslow601:
  %t1767 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge602
fixmerge602:
  %t1768 = phi i64 [ %t1766, %fixfast600 ], [ %t1767, %fixslow601 ]
  %t1769 = icmp ne i64 %t1768, 1
  br i1 %t1769, label %then603, label %else604
then603:
  %t1770 = ptrtoint ptr @.str.obj.186 to i64
  %t1771 = or i64 %t1770, 7
  %t1772 = call i64 @rt_string_copy(i64 %t1771)
  ret i64 %t1772
else604:
  %t1773 = or i64 %a0, 0
  %t1774 = and i64 %t1773, 7
  %t1775 = icmp eq i64 %t1774, 0
  br i1 %t1775, label %fixfast605, label %fixslow606
fixfast605:
  %t1776 = icmp slt i64 %a0, 0
  %t1777 = select i1 %t1776, i64 257, i64 1
  br label %fixmerge607
fixslow606:
  %t1778 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge607
fixmerge607:
  %t1779 = phi i64 [ %t1777, %fixfast605 ], [ %t1778, %fixslow606 ]
  %t1780 = icmp ne i64 %t1779, 1
  br i1 %t1780, label %then608, label %else609
then608:
  %t1781 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t1781)
  %t1782 = call fastcc i64 @"scheme.base:code:ns-digits-radix"(i64 %t1781, i64 3, i64 %a0, i64 %t1756, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1783 = call i64 @rt_cons(i64 11529, i64 %t1782)
  %t1784 = call i64 @rt_list_to_string(i64 %t1783)
  ret i64 %t1784
else609:
  %t1785 = or i64 0, %a0
  %t1786 = and i64 %t1785, 7
  %t1787 = icmp eq i64 %t1786, 0
  br i1 %t1787, label %fixfast610, label %fixslow611
fixfast610:
  %t1788 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t1789 = extractvalue {i64, i1} %t1788, 0
  %t1790 = extractvalue {i64, i1} %t1788, 1
  br i1 %t1790, label %fixslow611, label %fixmerge612
fixslow611:
  %t1791 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge612
fixmerge612:
  %t1792 = phi i64 [ %t1789, %fixfast610 ], [ %t1791, %fixslow611 ]
  %t1793 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t1793)
  %t1794 = call fastcc i64 @"scheme.base:code:ns-digits-radix"(i64 %t1793, i64 3, i64 %t1792, i64 %t1756, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1795 = call i64 @rt_list_to_string(i64 %t1794)
  ret i64 %t1795
else599:
  %t1796 = or i64 %t1756, 80
  %t1797 = and i64 %t1796, 7
  %t1798 = icmp eq i64 %t1797, 0
  br i1 %t1798, label %fixfast613, label %fixslow614
fixfast613:
  %t1799 = icmp eq i64 %t1756, 80
  %t1800 = select i1 %t1799, i64 257, i64 1
  br label %fixmerge615
fixslow614:
  %t1801 = call i64 @rt_num_eq(i64 %t1756, i64 80)
  br label %fixmerge615
fixmerge615:
  %t1802 = phi i64 [ %t1800, %fixfast613 ], [ %t1801, %fixslow614 ]
  %t1803 = icmp ne i64 %t1802, 1
  br i1 %t1803, label %then616, label %else617
then616:
  %t1804 = call i64 @rt_flonum_to_string(i64 %a0)
  ret i64 %t1804
else617:
  %t1805 = ptrtoint ptr @.str.obj.188 to i64
  %t1806 = or i64 %t1805, 7
  %t1807 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1807)
  %t1808 = and i64 %t1807, -8
  %t1809 = inttoptr i64 %t1808 to ptr
  %t1810 = load i64, ptr %t1809
  %t1811 = inttoptr i64 %t1810 to ptr
  %t1812 = musttail call fastcc i64 %t1811(i64 %t1807, i64 2, i64 %t1806, i64 %t1756, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1812
else597:
  %t1813 = ptrtoint ptr @.str.obj.190 to i64
  %t1814 = or i64 %t1813, 7
  %t1815 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1815)
  %t1816 = and i64 %t1815, -8
  %t1817 = inttoptr i64 %t1816 to ptr
  %t1818 = load i64, ptr %t1817
  %t1819 = inttoptr i64 %t1818 to ptr
  %t1820 = musttail call fastcc i64 %t1819(i64 %t1815, i64 2, i64 %t1814, i64 %t1756, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1820
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cnumber->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1821 = icmp ne i64 1, 1
  br i1 %t1821, label %then618, label %else619
then618:
  br label %merge620
else619:
  br label %merge620
merge620:
  %t1822 = phi i64 [ 80, %then618 ], [ %a1, %else619 ]
  %t1823 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t1823)
  %t1824 = call fastcc i64 @"scheme.base:code:%radix-ok?"(i64 %t1823, i64 1, i64 %t1822, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1825 = icmp ne i64 %t1824, 1
  br i1 %t1825, label %then621, label %else622
then621:
  %t1826 = call i64 @rt_exact_p(i64 %a0)
  %t1827 = icmp ne i64 %t1826, 1
  br i1 %t1827, label %then623, label %else624
then623:
  %t1828 = or i64 %a0, 0
  %t1829 = and i64 %t1828, 7
  %t1830 = icmp eq i64 %t1829, 0
  br i1 %t1830, label %fixfast625, label %fixslow626
fixfast625:
  %t1831 = icmp eq i64 %a0, 0
  %t1832 = select i1 %t1831, i64 257, i64 1
  br label %fixmerge627
fixslow626:
  %t1833 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge627
fixmerge627:
  %t1834 = phi i64 [ %t1832, %fixfast625 ], [ %t1833, %fixslow626 ]
  %t1835 = icmp ne i64 %t1834, 1
  br i1 %t1835, label %then628, label %else629
then628:
  %t1836 = ptrtoint ptr @.str.obj.186 to i64
  %t1837 = or i64 %t1836, 7
  %t1838 = call i64 @rt_string_copy(i64 %t1837)
  ret i64 %t1838
else629:
  %t1839 = or i64 %a0, 0
  %t1840 = and i64 %t1839, 7
  %t1841 = icmp eq i64 %t1840, 0
  br i1 %t1841, label %fixfast630, label %fixslow631
fixfast630:
  %t1842 = icmp slt i64 %a0, 0
  %t1843 = select i1 %t1842, i64 257, i64 1
  br label %fixmerge632
fixslow631:
  %t1844 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge632
fixmerge632:
  %t1845 = phi i64 [ %t1843, %fixfast630 ], [ %t1844, %fixslow631 ]
  %t1846 = icmp ne i64 %t1845, 1
  br i1 %t1846, label %then633, label %else634
then633:
  %t1847 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t1847)
  %t1848 = call fastcc i64 @"scheme.base:code:ns-digits-radix"(i64 %t1847, i64 3, i64 %a0, i64 %t1822, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1849 = call i64 @rt_cons(i64 11529, i64 %t1848)
  %t1850 = call i64 @rt_list_to_string(i64 %t1849)
  ret i64 %t1850
else634:
  %t1851 = or i64 0, %a0
  %t1852 = and i64 %t1851, 7
  %t1853 = icmp eq i64 %t1852, 0
  br i1 %t1853, label %fixfast635, label %fixslow636
fixfast635:
  %t1854 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t1855 = extractvalue {i64, i1} %t1854, 0
  %t1856 = extractvalue {i64, i1} %t1854, 1
  br i1 %t1856, label %fixslow636, label %fixmerge637
fixslow636:
  %t1857 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge637
fixmerge637:
  %t1858 = phi i64 [ %t1855, %fixfast635 ], [ %t1857, %fixslow636 ]
  %t1859 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t1859)
  %t1860 = call fastcc i64 @"scheme.base:code:ns-digits-radix"(i64 %t1859, i64 3, i64 %t1858, i64 %t1822, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1861 = call i64 @rt_list_to_string(i64 %t1860)
  ret i64 %t1861
else624:
  %t1862 = or i64 %t1822, 80
  %t1863 = and i64 %t1862, 7
  %t1864 = icmp eq i64 %t1863, 0
  br i1 %t1864, label %fixfast638, label %fixslow639
fixfast638:
  %t1865 = icmp eq i64 %t1822, 80
  %t1866 = select i1 %t1865, i64 257, i64 1
  br label %fixmerge640
fixslow639:
  %t1867 = call i64 @rt_num_eq(i64 %t1822, i64 80)
  br label %fixmerge640
fixmerge640:
  %t1868 = phi i64 [ %t1866, %fixfast638 ], [ %t1867, %fixslow639 ]
  %t1869 = icmp ne i64 %t1868, 1
  br i1 %t1869, label %then641, label %else642
then641:
  %t1870 = call i64 @rt_flonum_to_string(i64 %a0)
  ret i64 %t1870
else642:
  %t1871 = ptrtoint ptr @.str.obj.188 to i64
  %t1872 = or i64 %t1871, 7
  %t1873 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1873)
  %t1874 = and i64 %t1873, -8
  %t1875 = inttoptr i64 %t1874 to ptr
  %t1876 = load i64, ptr %t1875
  %t1877 = inttoptr i64 %t1876 to ptr
  %t1878 = musttail call fastcc i64 %t1877(i64 %t1873, i64 2, i64 %t1872, i64 %t1822, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1878
else622:
  %t1879 = ptrtoint ptr @.str.obj.190 to i64
  %t1880 = or i64 %t1879, 7
  %t1881 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1881)
  %t1882 = and i64 %t1881, -8
  %t1883 = inttoptr i64 %t1882 to ptr
  %t1884 = load i64, ptr %t1883
  %t1885 = inttoptr i64 %t1884 to ptr
  %t1886 = musttail call fastcc i64 %t1885(i64 %t1881, i64 2, i64 %t1880, i64 %t1822, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1886
}

define fastcc i64 @"scheme.base:code:string->number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1890 = icmp sge i64 %argc, 1
  br i1 %t1890, label %argok644, label %arityerr643
arityerr643:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.192)
  unreachable
argok644:
  %t1891 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1891
  %t1892 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1892
  %t1893 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1893
  %t1894 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1894
  %t1895 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1895
  %t1896 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1896
  %t1897 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1897
  %t1898 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1898
  %t1899 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t1900 = call i64 @rt_null_p(i64 %t1899)
  %t1901 = icmp ne i64 %t1900, 1
  br i1 %t1901, label %then645, label %else646
then645:
  br label %merge647
else646:
  %t1902 = call i64 @rt_car(i64 %t1899)
  br label %merge647
merge647:
  %t1903 = phi i64 [ 80, %then645 ], [ %t1902, %else646 ]
  %t1904 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t1904)
  %t1905 = call fastcc i64 @"scheme.base:code:%radix-ok?"(i64 %t1904, i64 1, i64 %t1903, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1906 = icmp ne i64 %t1905, 1
  br i1 %t1906, label %then648, label %else649
then648:
  %t1907 = load i64, ptr @"emit.internal:rd-number"
  %t1908 = call fastcc i64 @"emit.internal:code:rd-number"(i64 %t1907, i64 2, i64 %a0, i64 %t1903, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1909 = call i64 @rt_symbol_p(i64 %t1908)
  %t1910 = icmp ne i64 %t1909, 1
  br i1 %t1910, label %then650, label %else651
then650:
  ret i64 1
else651:
  ret i64 %t1908
else649:
  %t1911 = ptrtoint ptr @.str.obj.194 to i64
  %t1912 = or i64 %t1911, 7
  %t1913 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1913)
  %t1914 = and i64 %t1913, -8
  %t1915 = inttoptr i64 %t1914 to ptr
  %t1916 = load i64, ptr %t1915
  %t1917 = inttoptr i64 %t1916 to ptr
  %t1918 = musttail call fastcc i64 %t1917(i64 %t1913, i64 2, i64 %t1912, i64 %t1903, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1918
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1919 = call i64 @rt_null_p(i64 2)
  %t1920 = icmp ne i64 %t1919, 1
  br i1 %t1920, label %then652, label %else653
then652:
  br label %merge654
else653:
  %t1921 = call i64 @rt_car(i64 2)
  br label %merge654
merge654:
  %t1922 = phi i64 [ 80, %then652 ], [ %t1921, %else653 ]
  %t1923 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t1923)
  %t1924 = call fastcc i64 @"scheme.base:code:%radix-ok?"(i64 %t1923, i64 1, i64 %t1922, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1925 = icmp ne i64 %t1924, 1
  br i1 %t1925, label %then655, label %else656
then655:
  %t1926 = load i64, ptr @"emit.internal:rd-number"
  %t1927 = call fastcc i64 @"emit.internal:code:rd-number"(i64 %t1926, i64 2, i64 %a0, i64 %t1922, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1928 = call i64 @rt_symbol_p(i64 %t1927)
  %t1929 = icmp ne i64 %t1928, 1
  br i1 %t1929, label %then657, label %else658
then657:
  ret i64 1
else658:
  ret i64 %t1927
else656:
  %t1930 = ptrtoint ptr @.str.obj.194 to i64
  %t1931 = or i64 %t1930, 7
  %t1932 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1932)
  %t1933 = and i64 %t1932, -8
  %t1934 = inttoptr i64 %t1933 to ptr
  %t1935 = load i64, ptr %t1934
  %t1936 = inttoptr i64 %t1935 to ptr
  %t1937 = musttail call fastcc i64 %t1936(i64 %t1932, i64 2, i64 %t1931, i64 %t1922, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1937
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cstring->number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1938 = icmp ne i64 1, 1
  br i1 %t1938, label %then659, label %else660
then659:
  br label %merge661
else660:
  br label %merge661
merge661:
  %t1939 = phi i64 [ 80, %then659 ], [ %a1, %else660 ]
  %t1940 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t1940)
  %t1941 = call fastcc i64 @"scheme.base:code:%radix-ok?"(i64 %t1940, i64 1, i64 %t1939, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1942 = icmp ne i64 %t1941, 1
  br i1 %t1942, label %then662, label %else663
then662:
  %t1943 = load i64, ptr @"emit.internal:rd-number"
  %t1944 = call fastcc i64 @"emit.internal:code:rd-number"(i64 %t1943, i64 2, i64 %a0, i64 %t1939, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1945 = call i64 @rt_symbol_p(i64 %t1944)
  %t1946 = icmp ne i64 %t1945, 1
  br i1 %t1946, label %then664, label %else665
then664:
  ret i64 1
else665:
  ret i64 %t1944
else663:
  %t1947 = ptrtoint ptr @.str.obj.194 to i64
  %t1948 = or i64 %t1947, 7
  %t1949 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1949)
  %t1950 = and i64 %t1949, -8
  %t1951 = inttoptr i64 %t1950 to ptr
  %t1952 = load i64, ptr %t1951
  %t1953 = inttoptr i64 %t1952 to ptr
  %t1954 = musttail call fastcc i64 %t1953(i64 %t1949, i64 2, i64 %t1948, i64 %t1939, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1954
}

define fastcc i64 @"scheme.base:code:%raise-kinded"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1958 = icmp eq i64 %argc, 3
  br i1 %t1958, label %argok667, label %arityerr666
arityerr666:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.196)
  unreachable
argok667:
  %t1959 = call i64 @rt_string_p(i64 %a1)
  %t1960 = icmp ne i64 %t1959, 1
  br i1 %t1960, label %then668, label %else669
then668:
  %t1961 = call i64 @rt_make_error_object_kind(i64 %a1, i64 %a2, i64 %a0)
  %t1962 = load i64, ptr @"scheme.base:raise"
  call void @rt_check_callable(i64 %t1962)
  %t1963 = musttail call fastcc i64 @"scheme.base:code:raise"(i64 %t1962, i64 1, i64 %t1961, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1963
else669:
  %t1964 = call i64 @rt_symbol_to_string(i64 %a1)
  %t1965 = ptrtoint ptr @.str.obj.198 to i64
  %t1966 = or i64 %t1965, 7
  %t1967 = call i64 @rt_car(i64 %a2)
  %t1968 = call i64 @rt_string_append(i64 %t1966, i64 %t1967)
  %t1969 = call i64 @rt_string_append(i64 %t1964, i64 %t1968)
  %t1970 = call i64 @rt_cdr(i64 %a2)
  %t1971 = call i64 @rt_make_error_object_kind(i64 %t1969, i64 %t1970, i64 %a0)
  %t1972 = load i64, ptr @"scheme.base:raise"
  call void @rt_check_callable(i64 %t1972)
  %t1973 = musttail call fastcc i64 @"scheme.base:code:raise"(i64 %t1972, i64 1, i64 %t1971, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1973
}

define fastcc i64 @"scheme.base:code:error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t1977 = icmp sge i64 %argc, 1
  br i1 %t1977, label %argok671, label %arityerr670
arityerr670:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.200)
  unreachable
argok671:
  %t1978 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t1978
  %t1979 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t1979
  %t1980 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t1980
  %t1981 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t1981
  %t1982 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t1982
  %t1983 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t1983
  %t1984 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t1984
  %t1985 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t1985
  %t1986 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t1987 = load i64, ptr @.sym.slot.202
  %t1988 = icmp eq i64 %t1987, 0
  br i1 %t1988, label %intern672, label %interned673
intern672:
  %t1989 = call i64 @rt_intern(ptr @.str.sym.201)
  store i64 %t1989, ptr @.sym.slot.202
  br label %interned673
interned673:
  %t1990 = phi i64 [ %t1987, %argok671 ], [ %t1989, %intern672 ]
  %t1991 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t1991)
  %t1992 = musttail call fastcc i64 @"scheme.base:code:%raise-kinded"(i64 %t1991, i64 3, i64 %t1990, i64 %a0, i64 %t1986, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1992
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cerror"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1993 = load i64, ptr @.sym.slot.202
  %t1994 = icmp eq i64 %t1993, 0
  br i1 %t1994, label %intern674, label %interned675
intern674:
  %t1995 = call i64 @rt_intern(ptr @.str.sym.201)
  store i64 %t1995, ptr @.sym.slot.202
  br label %interned675
interned675:
  %t1996 = phi i64 [ %t1993, %entry ], [ %t1995, %intern674 ]
  %t1997 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t1997)
  %t1998 = musttail call fastcc i64 @"scheme.base:code:%raise-kinded"(i64 %t1997, i64 3, i64 %t1996, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1998
}

define fastcc i64 @"scheme.base:code:%read-error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2002 = icmp sge i64 %argc, 1
  br i1 %t2002, label %argok677, label %arityerr676
arityerr676:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.204)
  unreachable
argok677:
  %t2003 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2003
  %t2004 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2004
  %t2005 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2005
  %t2006 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2006
  %t2007 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2007
  %t2008 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2008
  %t2009 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2009
  %t2010 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2010
  %t2011 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t2012 = load i64, ptr @.sym.slot.206
  %t2013 = icmp eq i64 %t2012, 0
  br i1 %t2013, label %intern678, label %interned679
intern678:
  %t2014 = call i64 @rt_intern(ptr @.str.sym.205)
  store i64 %t2014, ptr @.sym.slot.206
  br label %interned679
interned679:
  %t2015 = phi i64 [ %t2012, %argok677 ], [ %t2014, %intern678 ]
  %t2016 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2016)
  %t2017 = musttail call fastcc i64 @"scheme.base:code:%raise-kinded"(i64 %t2016, i64 3, i64 %t2015, i64 %a0, i64 %t2011, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2017
}

define fastcc i64 @"min-entry:$scheme.base$ccode$c%read-error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2018 = load i64, ptr @.sym.slot.206
  %t2019 = icmp eq i64 %t2018, 0
  br i1 %t2019, label %intern680, label %interned681
intern680:
  %t2020 = call i64 @rt_intern(ptr @.str.sym.205)
  store i64 %t2020, ptr @.sym.slot.206
  br label %interned681
interned681:
  %t2021 = phi i64 [ %t2018, %entry ], [ %t2020, %intern680 ]
  %t2022 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2022)
  %t2023 = musttail call fastcc i64 @"scheme.base:code:%raise-kinded"(i64 %t2022, i64 3, i64 %t2021, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2023
}

define fastcc i64 @"scheme.base:code_656"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2027 = icmp eq i64 %argc, 0
  br i1 %t2027, label %argok683, label %arityerr682
arityerr682:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok683:
  %t2028 = call i64 @rt_trap_object()
  %t2029 = load i64, ptr @"scheme.base:raise"
  call void @rt_check_callable(i64 %t2029)
  %t2030 = musttail call fastcc i64 @"scheme.base:code:raise"(i64 %t2029, i64 1, i64 %t2028, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2030
}

define fastcc i64 @"scheme.base:code_665"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2035 = icmp sge i64 %argc, 0
  br i1 %t2035, label %argok685, label %arityerr684
arityerr684:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok685:
  %t2036 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2036
  %t2037 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2037
  %t2038 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2038
  %t2039 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2039
  %t2040 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2040
  %t2041 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2041
  %t2042 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2042
  %t2043 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2043
  %t2044 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t2045 = and i64 %self, -8
  %t2046 = inttoptr i64 %t2045 to ptr
  %t2047 = getelementptr i64, ptr %t2046, i64 1
  %t2048 = load i64, ptr %t2047
  %t2049 = call i64 @rt_escape_live_p(i64 %t2048)
  %t2050 = icmp ne i64 %t2049, 1
  br i1 %t2050, label %then686, label %else687
then686:
  %t2051 = and i64 %self, -8
  %t2052 = inttoptr i64 %t2051 to ptr
  %t2053 = getelementptr i64, ptr %t2052, i64 2
  %t2054 = load i64, ptr %t2053
  %t2055 = load i64, ptr @"emit.internal:%unwind-to"
  %t2056 = call fastcc i64 @"emit.internal:code:%unwind-to"(i64 %t2055, i64 1, i64 %t2054, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2057 = and i64 %self, -8
  %t2058 = inttoptr i64 %t2057 to ptr
  %t2059 = getelementptr i64, ptr %t2058, i64 1
  %t2060 = load i64, ptr %t2059
  %t2061 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t2061)
  %t2062 = and i64 %t2061, -8
  %t2063 = inttoptr i64 %t2062 to ptr
  %t2064 = load i64, ptr %t2063
  %t2065 = inttoptr i64 %t2064 to ptr
  %t2066 = call i64 @rt_list_length(i64 %t2044)
  %t2067 = add i64 0, %t2066
  %t2068 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t2044, i64 8)
  %t2080 = getelementptr i64, ptr %t2068, i64 0
  %t2072 = load i64, ptr %t2080
  %t2081 = getelementptr i64, ptr %t2068, i64 1
  %t2073 = load i64, ptr %t2081
  %t2082 = getelementptr i64, ptr %t2068, i64 2
  %t2074 = load i64, ptr %t2082
  %t2083 = getelementptr i64, ptr %t2068, i64 3
  %t2075 = load i64, ptr %t2083
  %t2084 = getelementptr i64, ptr %t2068, i64 4
  %t2076 = load i64, ptr %t2084
  %t2085 = getelementptr i64, ptr %t2068, i64 5
  %t2077 = load i64, ptr %t2085
  %t2086 = getelementptr i64, ptr %t2068, i64 6
  %t2078 = load i64, ptr %t2086
  %t2087 = getelementptr i64, ptr %t2068, i64 7
  %t2079 = load i64, ptr %t2087
  %t2069 = icmp sgt i64 %t2067, 8
  %t2070 = getelementptr i64, ptr %t2068, i64 8
  %t2071 = select i1 %t2069, ptr %t2070, ptr null
  %t2088 = call fastcc i64%t2065(i64 %t2061, i64 %t2067, i64 %t2072, i64 %t2073, i64 %t2074, i64 %t2075, i64 %t2076, i64 %t2077, i64 %t2078, i64 %t2079, ptr %t2071)
  %t2089 = call i64 @rt_escape_to(i64 %t2060, i64 %t2088)
  br label %merge688
else687:
  br label %merge688
merge688:
  %t2090 = phi i64 [ %t2089, %then686 ], [ 1, %else687 ]
  %t2091 = load i64, ptr @.sym.slot.208
  %t2092 = icmp eq i64 %t2091, 0
  br i1 %t2092, label %intern689, label %interned690
intern689:
  %t2093 = call i64 @rt_intern(ptr @.str.sym.207)
  store i64 %t2093, ptr @.sym.slot.208
  br label %interned690
interned690:
  %t2094 = phi i64 [ %t2091, %merge688 ], [ %t2093, %intern689 ]
  %t2095 = ptrtoint ptr @.str.obj.210 to i64
  %t2096 = or i64 %t2095, 7
  %t2097 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2097)
  %t2098 = and i64 %t2097, -8
  %t2099 = inttoptr i64 %t2098 to ptr
  %t2100 = load i64, ptr %t2099
  %t2101 = inttoptr i64 %t2100 to ptr
  %t2102 = musttail call fastcc i64 %t2101(i64 %t2097, i64 2, i64 %t2094, i64 %t2096, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2102
}

define fastcc i64 @"min-entry:$scheme.base$ccode_665"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2103 = and i64 %self, -8
  %t2104 = inttoptr i64 %t2103 to ptr
  %t2105 = getelementptr i64, ptr %t2104, i64 1
  %t2106 = load i64, ptr %t2105
  %t2107 = call i64 @rt_escape_live_p(i64 %t2106)
  %t2108 = icmp ne i64 %t2107, 1
  br i1 %t2108, label %then691, label %else692
then691:
  %t2109 = and i64 %self, -8
  %t2110 = inttoptr i64 %t2109 to ptr
  %t2111 = getelementptr i64, ptr %t2110, i64 2
  %t2112 = load i64, ptr %t2111
  %t2113 = load i64, ptr @"emit.internal:%unwind-to"
  %t2114 = call fastcc i64 @"emit.internal:code:%unwind-to"(i64 %t2113, i64 1, i64 %t2112, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2115 = and i64 %self, -8
  %t2116 = inttoptr i64 %t2115 to ptr
  %t2117 = getelementptr i64, ptr %t2116, i64 1
  %t2118 = load i64, ptr %t2117
  %t2119 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t2119)
  %t2120 = and i64 %t2119, -8
  %t2121 = inttoptr i64 %t2120 to ptr
  %t2122 = load i64, ptr %t2121
  %t2123 = inttoptr i64 %t2122 to ptr
  %t2124 = call i64 @rt_list_length(i64 2)
  %t2125 = add i64 0, %t2124
  %t2126 = call ptr @rt_apply_argv(i64 0, ptr null, i64 2, i64 8)
  %t2138 = getelementptr i64, ptr %t2126, i64 0
  %t2130 = load i64, ptr %t2138
  %t2139 = getelementptr i64, ptr %t2126, i64 1
  %t2131 = load i64, ptr %t2139
  %t2140 = getelementptr i64, ptr %t2126, i64 2
  %t2132 = load i64, ptr %t2140
  %t2141 = getelementptr i64, ptr %t2126, i64 3
  %t2133 = load i64, ptr %t2141
  %t2142 = getelementptr i64, ptr %t2126, i64 4
  %t2134 = load i64, ptr %t2142
  %t2143 = getelementptr i64, ptr %t2126, i64 5
  %t2135 = load i64, ptr %t2143
  %t2144 = getelementptr i64, ptr %t2126, i64 6
  %t2136 = load i64, ptr %t2144
  %t2145 = getelementptr i64, ptr %t2126, i64 7
  %t2137 = load i64, ptr %t2145
  %t2127 = icmp sgt i64 %t2125, 8
  %t2128 = getelementptr i64, ptr %t2126, i64 8
  %t2129 = select i1 %t2127, ptr %t2128, ptr null
  %t2146 = call fastcc i64%t2123(i64 %t2119, i64 %t2125, i64 %t2130, i64 %t2131, i64 %t2132, i64 %t2133, i64 %t2134, i64 %t2135, i64 %t2136, i64 %t2137, ptr %t2129)
  %t2147 = call i64 @rt_escape_to(i64 %t2118, i64 %t2146)
  br label %merge693
else692:
  br label %merge693
merge693:
  %t2148 = phi i64 [ %t2147, %then691 ], [ 1, %else692 ]
  %t2149 = load i64, ptr @.sym.slot.208
  %t2150 = icmp eq i64 %t2149, 0
  br i1 %t2150, label %intern694, label %interned695
intern694:
  %t2151 = call i64 @rt_intern(ptr @.str.sym.207)
  store i64 %t2151, ptr @.sym.slot.208
  br label %interned695
interned695:
  %t2152 = phi i64 [ %t2149, %merge693 ], [ %t2151, %intern694 ]
  %t2153 = ptrtoint ptr @.str.obj.210 to i64
  %t2154 = or i64 %t2153, 7
  %t2155 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2155)
  %t2156 = and i64 %t2155, -8
  %t2157 = inttoptr i64 %t2156 to ptr
  %t2158 = load i64, ptr %t2157
  %t2159 = inttoptr i64 %t2158 to ptr
  %t2160 = musttail call fastcc i64 %t2159(i64 %t2155, i64 2, i64 %t2152, i64 %t2154, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2160
}

define fastcc i64 @"scheme.base:code_663"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2161 = icmp eq i64 %argc, 0
  br i1 %t2161, label %argok697, label %arityerr696
arityerr696:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok697:
  %t2162 = call i64 @rt_escape_frame()
  %t2163 = and i64 %self, -8
  %t2164 = inttoptr i64 %t2163 to ptr
  %t2165 = getelementptr i64, ptr %t2164, i64 2
  %t2166 = load i64, ptr %t2165
  %t2167 = call ptr @rt_alloc_words(i64 3)
  %t2168 = ptrtoint ptr %t2167 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_665" to i64), ptr %t2167
  %t2169 = getelementptr i64, ptr %t2167, i64 1
  store i64 %t2162, ptr %t2169
  %t2170 = getelementptr i64, ptr %t2167, i64 2
  store i64 %t2166, ptr %t2170
  %t2171 = or i64 %t2168, 4
  %t2172 = and i64 %self, -8
  %t2173 = inttoptr i64 %t2172 to ptr
  %t2174 = getelementptr i64, ptr %t2173, i64 1
  %t2175 = load i64, ptr %t2174
  call void @rt_check_callable(i64 %t2175)
  %t2176 = and i64 %t2175, -8
  %t2177 = inttoptr i64 %t2176 to ptr
  %t2178 = load i64, ptr %t2177
  %t2179 = inttoptr i64 %t2178 to ptr
  %t2180 = musttail call fastcc i64 %t2179(i64 %t2175, i64 1, i64 %t2171, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2180
}

define fastcc i64 @"scheme.base:code:call-with-current-continuation"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2181 = icmp eq i64 %argc, 1
  br i1 %t2181, label %argok699, label %arityerr698
arityerr698:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.212)
  unreachable
argok699:
  %t2182 = load i64, ptr @"emit.internal:*winds*"
  %t2183 = call ptr @rt_alloc_words(i64 3)
  %t2184 = ptrtoint ptr %t2183 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_663" to i64), ptr %t2183
  %t2185 = getelementptr i64, ptr %t2183, i64 1
  store i64 %a0, ptr %t2185
  %t2186 = getelementptr i64, ptr %t2183, i64 2
  store i64 %t2182, ptr %t2186
  %t2187 = or i64 %t2184, 4
  %t2188 = call i64 @rt_run_guarded(ptr @__apply0, i64 %t2187)
  %t2189 = call i64 @rt_cdr(i64 %t2188)
  ret i64 %t2189
}

define fastcc i64 @"scheme.base:code:call/cc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2193 = icmp eq i64 %argc, 1
  br i1 %t2193, label %argok701, label %arityerr700
arityerr700:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.214)
  unreachable
argok701:
  %t2194 = load i64, ptr @"scheme.base:call-with-current-continuation"
  call void @rt_check_callable(i64 %t2194)
  %t2195 = musttail call fastcc i64 @"scheme.base:code:call-with-current-continuation"(i64 %t2194, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2195
}

define fastcc i64 @"scheme.base:code_673"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2199 = icmp eq i64 %argc, 0
  br i1 %t2199, label %argok703, label %arityerr702
arityerr702:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok703:
  %t2200 = and i64 %self, -8
  %t2201 = inttoptr i64 %t2200 to ptr
  %t2202 = getelementptr i64, ptr %t2201, i64 1
  %t2203 = load i64, ptr %t2202
  %t2204 = and i64 %self, -8
  %t2205 = inttoptr i64 %t2204 to ptr
  %t2206 = getelementptr i64, ptr %t2205, i64 2
  %t2207 = load i64, ptr %t2206
  %t2208 = call i64 @rt_cons(i64 %t2203, i64 %t2207)
  %t2209 = call i64 @rt_root_slot(ptr @"scheme.base:*handlers*", i64 %t2208)
  store i64 %t2209, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code_675"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2210 = icmp eq i64 %argc, 0
  br i1 %t2210, label %argok705, label %arityerr704
arityerr704:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok705:
  %t2211 = and i64 %self, -8
  %t2212 = inttoptr i64 %t2211 to ptr
  %t2213 = getelementptr i64, ptr %t2212, i64 1
  %t2214 = load i64, ptr %t2213
  %t2215 = call i64 @rt_root_slot(ptr @"scheme.base:*handlers*", i64 %t2214)
  store i64 %t2215, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code:with-exception-handler"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2216 = icmp eq i64 %argc, 2
  br i1 %t2216, label %argok707, label %arityerr706
arityerr706:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.216)
  unreachable
argok707:
  %t2217 = load i64, ptr @"scheme.base:*handlers*"
  %t2218 = call ptr @rt_alloc_words(i64 3)
  %t2219 = ptrtoint ptr %t2218 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_673" to i64), ptr %t2218
  %t2220 = getelementptr i64, ptr %t2218, i64 1
  store i64 %a0, ptr %t2220
  %t2221 = getelementptr i64, ptr %t2218, i64 2
  store i64 %t2217, ptr %t2221
  %t2222 = or i64 %t2219, 4
  %t2223 = call ptr @rt_alloc_words(i64 2)
  %t2224 = ptrtoint ptr %t2223 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_675" to i64), ptr %t2223
  %t2225 = getelementptr i64, ptr %t2223, i64 1
  store i64 %t2217, ptr %t2225
  %t2226 = or i64 %t2224, 4
  %t2227 = load i64, ptr @"emit.internal:dynamic-wind"
  %t2228 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t2227, i64 3, i64 %t2222, i64 %a1, i64 %t2226, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2228
}

define fastcc i64 @"scheme.base:code:raise"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2232 = icmp eq i64 %argc, 1
  br i1 %t2232, label %argok709, label %arityerr708
arityerr708:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.218)
  unreachable
argok709:
  %t2233 = load i64, ptr @"scheme.base:*handlers*"
  %t2234 = call i64 @rt_null_p(i64 %t2233)
  %t2235 = icmp ne i64 %t2234, 1
  br i1 %t2235, label %then710, label %else711
then710:
  %t2236 = call i64 @rt_raise(i64 %a0)
  ret i64 %t2236
else711:
  %t2237 = load i64, ptr @"scheme.base:*handlers*"
  %t2238 = call i64 @rt_car(i64 %t2237)
  %t2239 = load i64, ptr @"scheme.base:*handlers*"
  %t2240 = load i64, ptr @"scheme.base:*handlers*"
  %t2241 = call i64 @rt_cdr(i64 %t2240)
  %t2242 = call i64 @rt_root_slot(ptr @"scheme.base:*handlers*", i64 %t2241)
  store i64 %t2242, ptr @"scheme.base:*handlers*"
  call void @rt_check_callable(i64 %t2238)
  %t2243 = and i64 %t2238, -8
  %t2244 = inttoptr i64 %t2243 to ptr
  %t2245 = load i64, ptr %t2244
  %t2246 = inttoptr i64 %t2245 to ptr
  %t2247 = call fastcc i64%t2246(i64 %t2238, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2248 = load i64, ptr @"scheme.base:*handlers*"
  %t2249 = call i64 @rt_null_p(i64 %t2248)
  %t2250 = icmp ne i64 %t2249, 1
  br i1 %t2250, label %then712, label %else713
then712:
  %t2251 = call i64 @rt_root_slot(ptr @"scheme.base:*handlers*", i64 %t2239)
  store i64 %t2251, ptr @"scheme.base:*handlers*"
  %t2252 = call i64 @rt_raise(i64 %a0)
  ret i64 %t2252
else713:
  %t2253 = ptrtoint ptr @.str.obj.220 to i64
  %t2254 = or i64 %t2253, 7
  %t2255 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2255)
  %t2256 = and i64 %t2255, -8
  %t2257 = inttoptr i64 %t2256 to ptr
  %t2258 = load i64, ptr %t2257
  %t2259 = inttoptr i64 %t2258 to ptr
  %t2260 = musttail call fastcc i64 %t2259(i64 %t2255, i64 2, i64 %t2254, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2260
}

define fastcc i64 @"scheme.base:code_685"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2264 = icmp eq i64 %argc, 0
  br i1 %t2264, label %argok715, label %arityerr714
arityerr714:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok715:
  %t2265 = and i64 %self, -8
  %t2266 = inttoptr i64 %t2265 to ptr
  %t2267 = getelementptr i64, ptr %t2266, i64 1
  %t2268 = load i64, ptr %t2267
  %t2269 = call i64 @rt_cdr(i64 %t2268)
  %t2270 = call i64 @rt_root_slot(ptr @"scheme.base:*handlers*", i64 %t2269)
  store i64 %t2270, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code_687"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2271 = icmp eq i64 %argc, 0
  br i1 %t2271, label %argok717, label %arityerr716
arityerr716:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok717:
  %t2272 = and i64 %self, -8
  %t2273 = inttoptr i64 %t2272 to ptr
  %t2274 = getelementptr i64, ptr %t2273, i64 2
  %t2275 = load i64, ptr %t2274
  %t2276 = and i64 %self, -8
  %t2277 = inttoptr i64 %t2276 to ptr
  %t2278 = getelementptr i64, ptr %t2277, i64 1
  %t2279 = load i64, ptr %t2278
  call void @rt_check_callable(i64 %t2279)
  %t2280 = and i64 %t2279, -8
  %t2281 = inttoptr i64 %t2280 to ptr
  %t2282 = load i64, ptr %t2281
  %t2283 = inttoptr i64 %t2282 to ptr
  %t2284 = musttail call fastcc i64 %t2283(i64 %t2279, i64 1, i64 %t2275, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2284
}

define fastcc i64 @"scheme.base:code_689"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2285 = icmp eq i64 %argc, 0
  br i1 %t2285, label %argok719, label %arityerr718
arityerr718:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok719:
  %t2286 = and i64 %self, -8
  %t2287 = inttoptr i64 %t2286 to ptr
  %t2288 = getelementptr i64, ptr %t2287, i64 1
  %t2289 = load i64, ptr %t2288
  %t2290 = call i64 @rt_root_slot(ptr @"scheme.base:*handlers*", i64 %t2289)
  store i64 %t2290, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code:raise-continuable"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2291 = icmp eq i64 %argc, 1
  br i1 %t2291, label %argok721, label %arityerr720
arityerr720:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.222)
  unreachable
argok721:
  %t2292 = load i64, ptr @"scheme.base:*handlers*"
  %t2293 = call i64 @rt_null_p(i64 %t2292)
  %t2294 = icmp ne i64 %t2293, 1
  br i1 %t2294, label %then722, label %else723
then722:
  %t2295 = call i64 @rt_raise(i64 %a0)
  ret i64 %t2295
else723:
  %t2296 = load i64, ptr @"scheme.base:*handlers*"
  %t2297 = call i64 @rt_car(i64 %t2296)
  %t2298 = load i64, ptr @"scheme.base:*handlers*"
  %t2299 = call ptr @rt_alloc_words(i64 2)
  %t2300 = ptrtoint ptr %t2299 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_685" to i64), ptr %t2299
  %t2301 = getelementptr i64, ptr %t2299, i64 1
  store i64 %t2298, ptr %t2301
  %t2302 = or i64 %t2300, 4
  %t2303 = call ptr @rt_alloc_words(i64 3)
  %t2304 = ptrtoint ptr %t2303 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_687" to i64), ptr %t2303
  %t2305 = getelementptr i64, ptr %t2303, i64 1
  store i64 %t2297, ptr %t2305
  %t2306 = getelementptr i64, ptr %t2303, i64 2
  store i64 %a0, ptr %t2306
  %t2307 = or i64 %t2304, 4
  %t2308 = call ptr @rt_alloc_words(i64 2)
  %t2309 = ptrtoint ptr %t2308 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_689" to i64), ptr %t2308
  %t2310 = getelementptr i64, ptr %t2308, i64 1
  store i64 %t2298, ptr %t2310
  %t2311 = or i64 %t2309, 4
  %t2312 = load i64, ptr @"emit.internal:dynamic-wind"
  %t2313 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t2312, i64 3, i64 %t2302, i64 %t2307, i64 %t2311, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2313
}

define fastcc i64 @"scheme.base:code:features"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2317 = icmp eq i64 %argc, 0
  br i1 %t2317, label %argok725, label %arityerr724
arityerr724:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.224)
  unreachable
argok725:
  %t2318 = load ptr, ptr @.emit.litcache.225
  %t2319 = icmp eq ptr %t2318, null
  br i1 %t2319, label %literal.init726, label %literal.ready727
literal.init726:
  %t2320 = call i64 @rt_cons(i64 17, i64 17)
  %t2321 = load i64, ptr @.sym.slot.227
  %t2322 = icmp eq i64 %t2321, 0
  br i1 %t2322, label %intern728, label %interned729
intern728:
  %t2323 = call i64 @rt_intern(ptr @.str.sym.226)
  store i64 %t2323, ptr @.sym.slot.227
  br label %interned729
interned729:
  %t2324 = phi i64 [ %t2321, %literal.init726 ], [ %t2323, %intern728 ]
  %t2325 = call i64 @rt_set_car(i64 %t2320, i64 %t2324)
  %t2326 = call i64 @rt_cons(i64 17, i64 17)
  %t2327 = load i64, ptr @.sym.slot.229
  %t2328 = icmp eq i64 %t2327, 0
  br i1 %t2328, label %intern730, label %interned731
intern730:
  %t2329 = call i64 @rt_intern(ptr @.str.sym.228)
  store i64 %t2329, ptr @.sym.slot.229
  br label %interned731
interned731:
  %t2330 = phi i64 [ %t2327, %interned729 ], [ %t2329, %intern730 ]
  %t2331 = call i64 @rt_set_car(i64 %t2326, i64 %t2330)
  %t2332 = call i64 @rt_cons(i64 17, i64 17)
  %t2333 = load i64, ptr @.sym.slot.231
  %t2334 = icmp eq i64 %t2333, 0
  br i1 %t2334, label %intern732, label %interned733
intern732:
  %t2335 = call i64 @rt_intern(ptr @.str.sym.230)
  store i64 %t2335, ptr @.sym.slot.231
  br label %interned733
interned733:
  %t2336 = phi i64 [ %t2333, %interned731 ], [ %t2335, %intern732 ]
  %t2337 = call i64 @rt_set_car(i64 %t2332, i64 %t2336)
  %t2338 = call i64 @rt_cons(i64 17, i64 17)
  %t2339 = load i64, ptr @.sym.slot.233
  %t2340 = icmp eq i64 %t2339, 0
  br i1 %t2340, label %intern734, label %interned735
intern734:
  %t2341 = call i64 @rt_intern(ptr @.str.sym.232)
  store i64 %t2341, ptr @.sym.slot.233
  br label %interned735
interned735:
  %t2342 = phi i64 [ %t2339, %interned733 ], [ %t2341, %intern734 ]
  %t2343 = call i64 @rt_set_car(i64 %t2338, i64 %t2342)
  %t2344 = call i64 @rt_cons(i64 17, i64 17)
  %t2345 = load i64, ptr @.sym.slot.235
  %t2346 = icmp eq i64 %t2345, 0
  br i1 %t2346, label %intern736, label %interned737
intern736:
  %t2347 = call i64 @rt_intern(ptr @.str.sym.234)
  store i64 %t2347, ptr @.sym.slot.235
  br label %interned737
interned737:
  %t2348 = phi i64 [ %t2345, %interned735 ], [ %t2347, %intern736 ]
  %t2349 = call i64 @rt_set_car(i64 %t2344, i64 %t2348)
  %t2350 = call i64 @rt_cons(i64 17, i64 17)
  %t2351 = load i64, ptr @.sym.slot.237
  %t2352 = icmp eq i64 %t2351, 0
  br i1 %t2352, label %intern738, label %interned739
intern738:
  %t2353 = call i64 @rt_intern(ptr @.str.sym.236)
  store i64 %t2353, ptr @.sym.slot.237
  br label %interned739
interned739:
  %t2354 = phi i64 [ %t2351, %interned737 ], [ %t2353, %intern738 ]
  %t2355 = call i64 @rt_set_car(i64 %t2350, i64 %t2354)
  %t2356 = call i64 @rt_cons(i64 17, i64 17)
  %t2357 = load i64, ptr @.sym.slot.239
  %t2358 = icmp eq i64 %t2357, 0
  br i1 %t2358, label %intern740, label %interned741
intern740:
  %t2359 = call i64 @rt_intern(ptr @.str.sym.238)
  store i64 %t2359, ptr @.sym.slot.239
  br label %interned741
interned741:
  %t2360 = phi i64 [ %t2357, %interned739 ], [ %t2359, %intern740 ]
  %t2361 = call i64 @rt_set_car(i64 %t2356, i64 %t2360)
  %t2362 = call i64 @rt_cons(i64 17, i64 17)
  %t2363 = load i64, ptr @.sym.slot.241
  %t2364 = icmp eq i64 %t2363, 0
  br i1 %t2364, label %intern742, label %interned743
intern742:
  %t2365 = call i64 @rt_intern(ptr @.str.sym.240)
  store i64 %t2365, ptr @.sym.slot.241
  br label %interned743
interned743:
  %t2366 = phi i64 [ %t2363, %interned741 ], [ %t2365, %intern742 ]
  %t2367 = call i64 @rt_set_car(i64 %t2362, i64 %t2366)
  %t2368 = call i64 @rt_cons(i64 17, i64 17)
  %t2369 = load i64, ptr @.sym.slot.243
  %t2370 = icmp eq i64 %t2369, 0
  br i1 %t2370, label %intern744, label %interned745
intern744:
  %t2371 = call i64 @rt_intern(ptr @.str.sym.242)
  store i64 %t2371, ptr @.sym.slot.243
  br label %interned745
interned745:
  %t2372 = phi i64 [ %t2369, %interned743 ], [ %t2371, %intern744 ]
  %t2373 = call i64 @rt_set_car(i64 %t2368, i64 %t2372)
  %t2374 = call i64 @rt_cons(i64 17, i64 17)
  %t2375 = load i64, ptr @.sym.slot.245
  %t2376 = icmp eq i64 %t2375, 0
  br i1 %t2376, label %intern746, label %interned747
intern746:
  %t2377 = call i64 @rt_intern(ptr @.str.sym.244)
  store i64 %t2377, ptr @.sym.slot.245
  br label %interned747
interned747:
  %t2378 = phi i64 [ %t2375, %interned745 ], [ %t2377, %intern746 ]
  %t2379 = call i64 @rt_set_car(i64 %t2374, i64 %t2378)
  %t2380 = call i64 @rt_cons(i64 17, i64 17)
  %t2381 = load i64, ptr @.sym.slot.247
  %t2382 = icmp eq i64 %t2381, 0
  br i1 %t2382, label %intern748, label %interned749
intern748:
  %t2383 = call i64 @rt_intern(ptr @.str.sym.246)
  store i64 %t2383, ptr @.sym.slot.247
  br label %interned749
interned749:
  %t2384 = phi i64 [ %t2381, %interned747 ], [ %t2383, %intern748 ]
  %t2385 = call i64 @rt_set_car(i64 %t2380, i64 %t2384)
  %t2386 = call i64 @rt_cons(i64 17, i64 17)
  %t2387 = load i64, ptr @.sym.slot.249
  %t2388 = icmp eq i64 %t2387, 0
  br i1 %t2388, label %intern750, label %interned751
intern750:
  %t2389 = call i64 @rt_intern(ptr @.str.sym.248)
  store i64 %t2389, ptr @.sym.slot.249
  br label %interned751
interned751:
  %t2390 = phi i64 [ %t2387, %interned749 ], [ %t2389, %intern750 ]
  %t2391 = call i64 @rt_set_car(i64 %t2386, i64 %t2390)
  %t2392 = call i64 @rt_cons(i64 17, i64 17)
  %t2393 = load i64, ptr @.sym.slot.251
  %t2394 = icmp eq i64 %t2393, 0
  br i1 %t2394, label %intern752, label %interned753
intern752:
  %t2395 = call i64 @rt_intern(ptr @.str.sym.250)
  store i64 %t2395, ptr @.sym.slot.251
  br label %interned753
interned753:
  %t2396 = phi i64 [ %t2393, %interned751 ], [ %t2395, %intern752 ]
  %t2397 = call i64 @rt_set_car(i64 %t2392, i64 %t2396)
  %t2398 = call i64 @rt_set_cdr(i64 %t2392, i64 2)
  %t2399 = call i64 @rt_set_cdr(i64 %t2386, i64 %t2392)
  %t2400 = call i64 @rt_set_cdr(i64 %t2380, i64 %t2386)
  %t2401 = call i64 @rt_set_cdr(i64 %t2374, i64 %t2380)
  %t2402 = call i64 @rt_set_cdr(i64 %t2368, i64 %t2374)
  %t2403 = call i64 @rt_set_cdr(i64 %t2362, i64 %t2368)
  %t2404 = call i64 @rt_set_cdr(i64 %t2356, i64 %t2362)
  %t2405 = call i64 @rt_set_cdr(i64 %t2350, i64 %t2356)
  %t2406 = call i64 @rt_set_cdr(i64 %t2344, i64 %t2350)
  %t2407 = call i64 @rt_set_cdr(i64 %t2338, i64 %t2344)
  %t2408 = call i64 @rt_set_cdr(i64 %t2332, i64 %t2338)
  %t2409 = call i64 @rt_set_cdr(i64 %t2326, i64 %t2332)
  %t2410 = call i64 @rt_set_cdr(i64 %t2320, i64 %t2326)
  %t2411 = call ptr @rt_literal_cache_new(i64 %t2320)
  store ptr %t2411, ptr @.emit.litcache.225
  br label %literal.ready727
literal.ready727:
  %t2412 = phi ptr [ %t2318, %argok725 ], [ %t2411, %interned753 ]
  %t2413 = load i64, ptr %t2412
  %t2414 = call i64 @rt_platform_features()
  %t2415 = load i64, ptr @"scheme.base:append"
  call void @rt_check_callable(i64 %t2415)
  %t2416 = and i64 %t2415, -8
  %t2417 = inttoptr i64 %t2416 to ptr
  %t2418 = load i64, ptr %t2417
  %t2419 = inttoptr i64 %t2418 to ptr
  %t2420 = musttail call fastcc i64 %t2419(i64 %t2415, i64 2, i64 %t2413, i64 %t2414, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2420
}

define fastcc i64 @"scheme.base:code:error-object?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2424 = icmp eq i64 %argc, 1
  br i1 %t2424, label %argok755, label %arityerr754
arityerr754:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.253)
  unreachable
argok755:
  %t2425 = call i64 @rt_error_object_p(i64 %a0)
  ret i64 %t2425
}

define fastcc i64 @"scheme.base:code:error-object-message"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2429 = icmp eq i64 %argc, 1
  br i1 %t2429, label %argok757, label %arityerr756
arityerr756:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.255)
  unreachable
argok757:
  %t2430 = call i64 @rt_error_object_message(i64 %a0)
  ret i64 %t2430
}

define fastcc i64 @"scheme.base:code:error-object-irritants"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2434 = icmp eq i64 %argc, 1
  br i1 %t2434, label %argok759, label %arityerr758
arityerr758:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.257)
  unreachable
argok759:
  %t2435 = call i64 @rt_error_object_irritants(i64 %a0)
  ret i64 %t2435
}

define fastcc i64 @"scheme.base:code:read-error?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2439 = icmp eq i64 %argc, 1
  br i1 %t2439, label %argok761, label %arityerr760
arityerr760:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.259)
  unreachable
argok761:
  %t2440 = call i64 @rt_error_object_p(i64 %a0)
  %t2441 = icmp ne i64 %t2440, 1
  br i1 %t2441, label %then762, label %else763
then762:
  %t2442 = call i64 @rt_error_object_kind(i64 %a0)
  %t2443 = load i64, ptr @.sym.slot.206
  %t2444 = icmp eq i64 %t2443, 0
  br i1 %t2444, label %intern764, label %interned765
intern764:
  %t2445 = call i64 @rt_intern(ptr @.str.sym.205)
  store i64 %t2445, ptr @.sym.slot.206
  br label %interned765
interned765:
  %t2446 = phi i64 [ %t2443, %then762 ], [ %t2445, %intern764 ]
  %t2447 = call i64 @rt_eq_p(i64 %t2442, i64 %t2446)
  ret i64 %t2447
else763:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:file-error?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2451 = icmp eq i64 %argc, 1
  br i1 %t2451, label %argok767, label %arityerr766
arityerr766:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.261)
  unreachable
argok767:
  %t2452 = call i64 @rt_error_object_p(i64 %a0)
  %t2453 = icmp ne i64 %t2452, 1
  br i1 %t2453, label %then768, label %else769
then768:
  %t2454 = call i64 @rt_error_object_kind(i64 %a0)
  %t2455 = load i64, ptr @.sym.slot.263
  %t2456 = icmp eq i64 %t2455, 0
  br i1 %t2456, label %intern770, label %interned771
intern770:
  %t2457 = call i64 @rt_intern(ptr @.str.sym.262)
  store i64 %t2457, ptr @.sym.slot.263
  br label %interned771
interned771:
  %t2458 = phi i64 [ %t2455, %then768 ], [ %t2457, %intern770 ]
  %t2459 = call i64 @rt_eq_p(i64 %t2454, i64 %t2458)
  ret i64 %t2459
else769:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_714"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2463 = icmp eq i64 %argc, 1
  br i1 %t2463, label %argok773, label %arityerr772
arityerr772:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok773:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_716"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2464 = icmp eq i64 %argc, 1
  br i1 %t2464, label %argok775, label %arityerr774
arityerr774:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok775:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_718"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2465 = icmp sge i64 %argc, 0
  br i1 %t2465, label %argok777, label %arityerr776
arityerr776:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok777:
  %t2466 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2466
  %t2467 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2467
  %t2468 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2468
  %t2469 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2469
  %t2470 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2470
  %t2471 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2471
  %t2472 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2472
  %t2473 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2473
  %t2474 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t2475 = call i64 @rt_null_p(i64 %t2474)
  %t2476 = icmp ne i64 %t2475, 1
  br i1 %t2476, label %then778, label %else779
then778:
  %t2477 = and i64 %self, -8
  %t2478 = inttoptr i64 %t2477 to ptr
  %t2479 = getelementptr i64, ptr %t2478, i64 1
  %t2480 = load i64, ptr %t2479
  %t2481 = call i64 @rt_vector_ref(i64 %t2480, i64 0)
  ret i64 %t2481
else779:
  %t2482 = call i64 @rt_cdr(i64 %t2474)
  %t2483 = call i64 @rt_null_p(i64 %t2482)
  %t2484 = icmp ne i64 %t2483, 1
  br i1 %t2484, label %then780, label %else781
then780:
  %t2485 = and i64 %self, -8
  %t2486 = inttoptr i64 %t2485 to ptr
  %t2487 = getelementptr i64, ptr %t2486, i64 1
  %t2488 = load i64, ptr %t2487
  %t2489 = call i64 @rt_car(i64 %t2474)
  %t2490 = and i64 %self, -8
  %t2491 = inttoptr i64 %t2490 to ptr
  %t2492 = getelementptr i64, ptr %t2491, i64 2
  %t2493 = load i64, ptr %t2492
  call void @rt_check_callable(i64 %t2493)
  %t2494 = and i64 %t2493, -8
  %t2495 = inttoptr i64 %t2494 to ptr
  %t2496 = load i64, ptr %t2495
  %t2497 = inttoptr i64 %t2496 to ptr
  %t2498 = call fastcc i64%t2497(i64 %t2493, i64 1, i64 %t2489, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2499 = call i64 @rt_vector_set(i64 %t2488, i64 0, i64 %t2498)
  ret i64 %t2499
else781:
  %t2500 = and i64 %self, -8
  %t2501 = inttoptr i64 %t2500 to ptr
  %t2502 = getelementptr i64, ptr %t2501, i64 1
  %t2503 = load i64, ptr %t2502
  %t2504 = call i64 @rt_car(i64 %t2474)
  %t2505 = call i64 @rt_vector_set(i64 %t2503, i64 0, i64 %t2504)
  ret i64 %t2505
}

define fastcc i64 @"min-entry:$scheme.base$ccode_718"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2506 = call i64 @rt_null_p(i64 2)
  %t2507 = icmp ne i64 %t2506, 1
  br i1 %t2507, label %then782, label %else783
then782:
  %t2508 = and i64 %self, -8
  %t2509 = inttoptr i64 %t2508 to ptr
  %t2510 = getelementptr i64, ptr %t2509, i64 1
  %t2511 = load i64, ptr %t2510
  %t2512 = call i64 @rt_vector_ref(i64 %t2511, i64 0)
  ret i64 %t2512
else783:
  %t2513 = call i64 @rt_cdr(i64 2)
  %t2514 = call i64 @rt_null_p(i64 %t2513)
  %t2515 = icmp ne i64 %t2514, 1
  br i1 %t2515, label %then784, label %else785
then784:
  %t2516 = and i64 %self, -8
  %t2517 = inttoptr i64 %t2516 to ptr
  %t2518 = getelementptr i64, ptr %t2517, i64 1
  %t2519 = load i64, ptr %t2518
  %t2520 = call i64 @rt_car(i64 2)
  %t2521 = and i64 %self, -8
  %t2522 = inttoptr i64 %t2521 to ptr
  %t2523 = getelementptr i64, ptr %t2522, i64 2
  %t2524 = load i64, ptr %t2523
  call void @rt_check_callable(i64 %t2524)
  %t2525 = and i64 %t2524, -8
  %t2526 = inttoptr i64 %t2525 to ptr
  %t2527 = load i64, ptr %t2526
  %t2528 = inttoptr i64 %t2527 to ptr
  %t2529 = call fastcc i64%t2528(i64 %t2524, i64 1, i64 %t2520, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2530 = call i64 @rt_vector_set(i64 %t2519, i64 0, i64 %t2529)
  ret i64 %t2530
else785:
  %t2531 = and i64 %self, -8
  %t2532 = inttoptr i64 %t2531 to ptr
  %t2533 = getelementptr i64, ptr %t2532, i64 1
  %t2534 = load i64, ptr %t2533
  %t2535 = call i64 @rt_car(i64 2)
  %t2536 = call i64 @rt_vector_set(i64 %t2534, i64 0, i64 %t2535)
  ret i64 %t2536
}

define fastcc i64 @"opt-entry:$scheme.base$ccode_718"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2537 = icmp ne i64 1, 1
  br i1 %t2537, label %then786, label %else787
then786:
  %t2538 = and i64 %self, -8
  %t2539 = inttoptr i64 %t2538 to ptr
  %t2540 = getelementptr i64, ptr %t2539, i64 1
  %t2541 = load i64, ptr %t2540
  %t2542 = call i64 @rt_vector_ref(i64 %t2541, i64 0)
  ret i64 %t2542
else787:
  %t2543 = call i64 @rt_null_p(i64 2)
  %t2544 = icmp ne i64 %t2543, 1
  br i1 %t2544, label %then788, label %else789
then788:
  %t2545 = and i64 %self, -8
  %t2546 = inttoptr i64 %t2545 to ptr
  %t2547 = getelementptr i64, ptr %t2546, i64 1
  %t2548 = load i64, ptr %t2547
  %t2549 = and i64 %self, -8
  %t2550 = inttoptr i64 %t2549 to ptr
  %t2551 = getelementptr i64, ptr %t2550, i64 2
  %t2552 = load i64, ptr %t2551
  call void @rt_check_callable(i64 %t2552)
  %t2553 = and i64 %t2552, -8
  %t2554 = inttoptr i64 %t2553 to ptr
  %t2555 = load i64, ptr %t2554
  %t2556 = inttoptr i64 %t2555 to ptr
  %t2557 = call fastcc i64%t2556(i64 %t2552, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2558 = call i64 @rt_vector_set(i64 %t2548, i64 0, i64 %t2557)
  ret i64 %t2558
else789:
  %t2559 = and i64 %self, -8
  %t2560 = inttoptr i64 %t2559 to ptr
  %t2561 = getelementptr i64, ptr %t2560, i64 1
  %t2562 = load i64, ptr %t2561
  %t2563 = call i64 @rt_vector_set(i64 %t2562, i64 0, i64 %a0)
  ret i64 %t2563
}

define fastcc i64 @"scheme.base:code:make-parameter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2564 = icmp sge i64 %argc, 1
  br i1 %t2564, label %argok791, label %arityerr790
arityerr790:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.265)
  unreachable
argok791:
  %t2565 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2565
  %t2566 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2566
  %t2567 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2567
  %t2568 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2568
  %t2569 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2569
  %t2570 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2570
  %t2571 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2571
  %t2572 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2572
  %t2573 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t2574 = call i64 @rt_null_p(i64 %t2573)
  %t2575 = icmp ne i64 %t2574, 1
  br i1 %t2575, label %then792, label %else793
then792:
  %t2576 = ptrtoint ptr @"clo.scheme.base:code_714" to i64
  %t2577 = or i64 %t2576, 4
  br label %merge794
else793:
  %t2578 = call i64 @rt_car(i64 %t2573)
  br label %merge794
merge794:
  %t2579 = phi i64 [ %t2577, %then792 ], [ %t2578, %else793 ]
  %t2580 = call i64 @rt_make_vector(i64 8, i64 0)
  %t2581 = call i64 @rt_null_p(i64 %t2573)
  %t2582 = icmp ne i64 %t2581, 1
  br i1 %t2582, label %then795, label %else796
then795:
  %t2583 = ptrtoint ptr @"clo.scheme.base:code_716" to i64
  %t2584 = or i64 %t2583, 4
  br label %merge797
else796:
  %t2585 = call i64 @rt_car(i64 %t2573)
  br label %merge797
merge797:
  %t2586 = phi i64 [ %t2584, %then795 ], [ %t2585, %else796 ]
  call void @rt_check_callable(i64 %t2586)
  %t2587 = and i64 %t2586, -8
  %t2588 = inttoptr i64 %t2587 to ptr
  %t2589 = load i64, ptr %t2588
  %t2590 = inttoptr i64 %t2589 to ptr
  %t2591 = call fastcc i64%t2590(i64 %t2586, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2592 = call i64 @rt_vector_set(i64 %t2580, i64 0, i64 %t2591)
  %t2593 = call ptr @rt_alloc_words(i64 3)
  %t2594 = ptrtoint ptr %t2593 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_718" to i64), ptr %t2593
  %t2595 = getelementptr i64, ptr %t2593, i64 1
  store i64 %t2580, ptr %t2595
  %t2596 = getelementptr i64, ptr %t2593, i64 2
  store i64 %t2579, ptr %t2596
  %t2597 = or i64 %t2594, 4
  ret i64 %t2597
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmake-parameter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2598 = call i64 @rt_null_p(i64 2)
  %t2599 = icmp ne i64 %t2598, 1
  br i1 %t2599, label %then798, label %else799
then798:
  %t2600 = ptrtoint ptr @"clo.scheme.base:code_714" to i64
  %t2601 = or i64 %t2600, 4
  br label %merge800
else799:
  %t2602 = call i64 @rt_car(i64 2)
  br label %merge800
merge800:
  %t2603 = phi i64 [ %t2601, %then798 ], [ %t2602, %else799 ]
  %t2604 = call i64 @rt_make_vector(i64 8, i64 0)
  %t2605 = call i64 @rt_null_p(i64 2)
  %t2606 = icmp ne i64 %t2605, 1
  br i1 %t2606, label %then801, label %else802
then801:
  %t2607 = ptrtoint ptr @"clo.scheme.base:code_716" to i64
  %t2608 = or i64 %t2607, 4
  br label %merge803
else802:
  %t2609 = call i64 @rt_car(i64 2)
  br label %merge803
merge803:
  %t2610 = phi i64 [ %t2608, %then801 ], [ %t2609, %else802 ]
  call void @rt_check_callable(i64 %t2610)
  %t2611 = and i64 %t2610, -8
  %t2612 = inttoptr i64 %t2611 to ptr
  %t2613 = load i64, ptr %t2612
  %t2614 = inttoptr i64 %t2613 to ptr
  %t2615 = call fastcc i64%t2614(i64 %t2610, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2616 = call i64 @rt_vector_set(i64 %t2604, i64 0, i64 %t2615)
  %t2617 = call ptr @rt_alloc_words(i64 3)
  %t2618 = ptrtoint ptr %t2617 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_718" to i64), ptr %t2617
  %t2619 = getelementptr i64, ptr %t2617, i64 1
  store i64 %t2604, ptr %t2619
  %t2620 = getelementptr i64, ptr %t2617, i64 2
  store i64 %t2603, ptr %t2620
  %t2621 = or i64 %t2618, 4
  ret i64 %t2621
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cmake-parameter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2622 = icmp ne i64 1, 1
  br i1 %t2622, label %then804, label %else805
then804:
  %t2623 = ptrtoint ptr @"clo.scheme.base:code_714" to i64
  %t2624 = or i64 %t2623, 4
  br label %merge806
else805:
  br label %merge806
merge806:
  %t2625 = phi i64 [ %t2624, %then804 ], [ %a1, %else805 ]
  %t2626 = call i64 @rt_make_vector(i64 8, i64 0)
  %t2627 = icmp ne i64 1, 1
  br i1 %t2627, label %then807, label %else808
then807:
  %t2628 = ptrtoint ptr @"clo.scheme.base:code_716" to i64
  %t2629 = or i64 %t2628, 4
  br label %merge809
else808:
  br label %merge809
merge809:
  %t2630 = phi i64 [ %t2629, %then807 ], [ %a1, %else808 ]
  call void @rt_check_callable(i64 %t2630)
  %t2631 = and i64 %t2630, -8
  %t2632 = inttoptr i64 %t2631 to ptr
  %t2633 = load i64, ptr %t2632
  %t2634 = inttoptr i64 %t2633 to ptr
  %t2635 = call fastcc i64%t2634(i64 %t2630, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2636 = call i64 @rt_vector_set(i64 %t2626, i64 0, i64 %t2635)
  %t2637 = call ptr @rt_alloc_words(i64 3)
  %t2638 = ptrtoint ptr %t2637 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_718" to i64), ptr %t2637
  %t2639 = getelementptr i64, ptr %t2637, i64 1
  store i64 %t2626, ptr %t2639
  %t2640 = getelementptr i64, ptr %t2637, i64 2
  store i64 %t2625, ptr %t2640
  %t2641 = or i64 %t2638, 4
  ret i64 %t2641
}

define fastcc i64 @"scheme.base:code_730"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2645 = icmp eq i64 %argc, 1
  br i1 %t2645, label %argok811, label %arityerr810
arityerr810:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok811:
  call void @rt_check_callable(i64 %a0)
  %t2646 = and i64 %a0, -8
  %t2647 = inttoptr i64 %t2646 to ptr
  %t2648 = load i64, ptr %t2647
  %t2649 = inttoptr i64 %t2648 to ptr
  %t2650 = musttail call fastcc i64 %t2649(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2650
}

define fastcc i64 @"scheme.base:code_734"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2651 = icmp eq i64 %argc, 2
  br i1 %t2651, label %argok813, label %arityerr812
arityerr812:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok813:
  call void @rt_check_callable(i64 %a0)
  %t2652 = and i64 %a0, -8
  %t2653 = inttoptr i64 %t2652 to ptr
  %t2654 = load i64, ptr %t2653
  %t2655 = inttoptr i64 %t2654 to ptr
  %t2656 = musttail call fastcc i64 %t2655(i64 %a0, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2656
}

define fastcc i64 @"scheme.base:code_732"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2657 = icmp eq i64 %argc, 0
  br i1 %t2657, label %argok815, label %arityerr814
arityerr814:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok815:
  %t2658 = ptrtoint ptr @"clo.scheme.base:code_734" to i64
  %t2659 = or i64 %t2658, 4
  %t2660 = and i64 %self, -8
  %t2661 = inttoptr i64 %t2660 to ptr
  %t2662 = getelementptr i64, ptr %t2661, i64 1
  %t2663 = load i64, ptr %t2662
  %t2664 = and i64 %self, -8
  %t2665 = inttoptr i64 %t2664 to ptr
  %t2666 = getelementptr i64, ptr %t2665, i64 2
  %t2667 = load i64, ptr %t2666
  %t2668 = load i64, ptr @"scheme.base:for-each"
  call void @rt_check_callable(i64 %t2668)
  %t2669 = and i64 %t2668, -8
  %t2670 = inttoptr i64 %t2669 to ptr
  %t2671 = load i64, ptr %t2670
  %t2672 = inttoptr i64 %t2671 to ptr
  %t2673 = musttail call fastcc i64 %t2672(i64 %t2668, i64 3, i64 %t2659, i64 %t2663, i64 %t2667, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2673
}

define fastcc i64 @"scheme.base:code_738"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2674 = icmp eq i64 %argc, 2
  br i1 %t2674, label %argok817, label %arityerr816
arityerr816:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok817:
  call void @rt_check_callable(i64 %a0)
  %t2675 = and i64 %a0, -8
  %t2676 = inttoptr i64 %t2675 to ptr
  %t2677 = load i64, ptr %t2676
  %t2678 = inttoptr i64 %t2677 to ptr
  %t2679 = musttail call fastcc i64 %t2678(i64 %a0, i64 2, i64 %a1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2679
}

define fastcc i64 @"scheme.base:code_736"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2680 = icmp eq i64 %argc, 0
  br i1 %t2680, label %argok819, label %arityerr818
arityerr818:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok819:
  %t2681 = ptrtoint ptr @"clo.scheme.base:code_738" to i64
  %t2682 = or i64 %t2681, 4
  %t2683 = and i64 %self, -8
  %t2684 = inttoptr i64 %t2683 to ptr
  %t2685 = getelementptr i64, ptr %t2684, i64 1
  %t2686 = load i64, ptr %t2685
  %t2687 = and i64 %self, -8
  %t2688 = inttoptr i64 %t2687 to ptr
  %t2689 = getelementptr i64, ptr %t2688, i64 2
  %t2690 = load i64, ptr %t2689
  %t2691 = load i64, ptr @"scheme.base:for-each"
  call void @rt_check_callable(i64 %t2691)
  %t2692 = and i64 %t2691, -8
  %t2693 = inttoptr i64 %t2692 to ptr
  %t2694 = load i64, ptr %t2693
  %t2695 = inttoptr i64 %t2694 to ptr
  %t2696 = musttail call fastcc i64 %t2695(i64 %t2691, i64 3, i64 %t2682, i64 %t2686, i64 %t2690, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2696
}

define fastcc i64 @"scheme.base:code:with-parameters"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2697 = icmp eq i64 %argc, 3
  br i1 %t2697, label %argok821, label %arityerr820
arityerr820:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.267)
  unreachable
argok821:
  %t2698 = ptrtoint ptr @"clo.scheme.base:code_730" to i64
  %t2699 = or i64 %t2698, 4
  %t2700 = load i64, ptr @"scheme.base:map"
  call void @rt_check_callable(i64 %t2700)
  %t2701 = and i64 %t2700, -8
  %t2702 = inttoptr i64 %t2701 to ptr
  %t2703 = load i64, ptr %t2702
  %t2704 = inttoptr i64 %t2703 to ptr
  %t2705 = call fastcc i64%t2704(i64 %t2700, i64 2, i64 %t2699, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2706 = call ptr @rt_alloc_words(i64 3)
  %t2707 = ptrtoint ptr %t2706 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_732" to i64), ptr %t2706
  %t2708 = getelementptr i64, ptr %t2706, i64 1
  store i64 %a0, ptr %t2708
  %t2709 = getelementptr i64, ptr %t2706, i64 2
  store i64 %a1, ptr %t2709
  %t2710 = or i64 %t2707, 4
  %t2711 = call ptr @rt_alloc_words(i64 3)
  %t2712 = ptrtoint ptr %t2711 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_736" to i64), ptr %t2711
  %t2713 = getelementptr i64, ptr %t2711, i64 1
  store i64 %a0, ptr %t2713
  %t2714 = getelementptr i64, ptr %t2711, i64 2
  store i64 %t2705, ptr %t2714
  %t2715 = or i64 %t2712, 4
  %t2716 = load i64, ptr @"emit.internal:dynamic-wind"
  %t2717 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t2716, i64 3, i64 %t2710, i64 %a2, i64 %t2715, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2717
}

define fastcc i64 @"scheme.base:code_746"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2721 = icmp eq i64 %argc, 2
  br i1 %t2721, label %argok823, label %arityerr822
arityerr822:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.269)
  unreachable
argok823:
  %t2722 = call i64 @rt_null_p(i64 %a0)
  %t2723 = icmp ne i64 %t2722, 1
  br i1 %t2723, label %then824, label %else825
then824:
  %t2724 = and i64 %self, -8
  %t2725 = inttoptr i64 %t2724 to ptr
  %t2726 = getelementptr i64, ptr %t2725, i64 1
  %t2727 = load i64, ptr %t2726
  ret i64 %t2727
else825:
  %t2728 = and i64 %self, -8
  %t2729 = inttoptr i64 %t2728 to ptr
  %t2730 = getelementptr i64, ptr %t2729, i64 1
  %t2731 = load i64, ptr %t2730
  %t2732 = call i64 @rt_car(i64 %a0)
  %t2733 = call i64 @rt_vector_set(i64 %t2731, i64 %a1, i64 %t2732)
  %t2734 = call i64 @rt_cdr(i64 %a0)
  %t2735 = or i64 %a1, 8
  %t2736 = and i64 %t2735, 7
  %t2737 = icmp eq i64 %t2736, 0
  br i1 %t2737, label %fixfast826, label %fixslow827
fixfast826:
  %t2738 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t2739 = extractvalue {i64, i1} %t2738, 0
  %t2740 = extractvalue {i64, i1} %t2738, 1
  br i1 %t2740, label %fixslow827, label %fixmerge828
fixslow827:
  %t2741 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge828
fixmerge828:
  %t2742 = phi i64 [ %t2739, %fixfast826 ], [ %t2741, %fixslow827 ]
  %t2743 = musttail call fastcc i64 @"scheme.base:code_746"(i64 %self, i64 2, i64 %t2734, i64 %t2742, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2743
}

define fastcc i64 @"scheme.base:code:list->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2744 = icmp eq i64 %argc, 1
  br i1 %t2744, label %argok830, label %arityerr829
arityerr829:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.271)
  unreachable
argok830:
  %t2745 = load i64, ptr @"scheme.base:length"
  call void @rt_check_callable(i64 %t2745)
  %t2746 = call fastcc i64 @"scheme.base:code:length"(i64 %t2745, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2747 = call i64 @rt_make_vector(i64 %t2746, i64 0)
  %t2748 = call ptr @rt_alloc_words(i64 3)
  %t2749 = ptrtoint ptr %t2748 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_746" to i64), ptr %t2748
  %t2750 = or i64 %t2749, 4
  %t2751 = getelementptr i64, ptr %t2748, i64 1
  store i64 %t2747, ptr %t2751
  %t2752 = getelementptr i64, ptr %t2748, i64 2
  store i64 %t2750, ptr %t2752
  %t2753 = musttail call fastcc i64 @"scheme.base:code_746"(i64 %t2750, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2753
}

define fastcc i64 @"scheme.base:code:vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2757 = icmp sge i64 %argc, 0
  br i1 %t2757, label %argok832, label %arityerr831
arityerr831:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.273)
  unreachable
argok832:
  %t2758 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2758
  %t2759 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2759
  %t2760 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2760
  %t2761 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2761
  %t2762 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2762
  %t2763 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2763
  %t2764 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2764
  %t2765 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2765
  %t2766 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t2767 = load i64, ptr @"scheme.base:list->vector"
  call void @rt_check_callable(i64 %t2767)
  %t2768 = musttail call fastcc i64 @"scheme.base:code:list->vector"(i64 %t2767, i64 1, i64 %t2766, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2768
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2769 = load i64, ptr @"scheme.base:list->vector"
  call void @rt_check_callable(i64 %t2769)
  %t2770 = musttail call fastcc i64 @"scheme.base:code:list->vector"(i64 %t2769, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2770
}

define fastcc i64 @"scheme.base:code:bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2774 = icmp sge i64 %argc, 0
  br i1 %t2774, label %argok834, label %arityerr833
arityerr833:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.275)
  unreachable
argok834:
  %t2775 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2775
  %t2776 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2776
  %t2777 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2777
  %t2778 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2778
  %t2779 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2779
  %t2780 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2780
  %t2781 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2781
  %t2782 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2782
  %t2783 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t2784 = load i64, ptr @"emit.internal:list->bytevector"
  %t2785 = musttail call fastcc i64 @"emit.internal:code:list->bytevector"(i64 %t2784, i64 1, i64 %t2783, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2785
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2786 = load i64, ptr @"emit.internal:list->bytevector"
  %t2787 = musttail call fastcc i64 @"emit.internal:code:list->bytevector"(i64 %t2786, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2787
}

define fastcc i64 @"scheme.base:code:rng-start"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2791 = icmp eq i64 %argc, 1
  br i1 %t2791, label %argok836, label %arityerr835
arityerr835:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.277)
  unreachable
argok836:
  %t2792 = call i64 @rt_pair_p(i64 %a0)
  %t2793 = icmp ne i64 %t2792, 1
  br i1 %t2793, label %then837, label %else838
then837:
  %t2794 = call i64 @rt_car(i64 %a0)
  ret i64 %t2794
else838:
  ret i64 0
}

define fastcc i64 @"scheme.base:code:rng-end"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2798 = icmp eq i64 %argc, 2
  br i1 %t2798, label %argok840, label %arityerr839
arityerr839:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.279)
  unreachable
argok840:
  %t2799 = call i64 @rt_pair_p(i64 %a0)
  %t2800 = icmp ne i64 %t2799, 1
  br i1 %t2800, label %then841, label %else842
then841:
  %t2801 = call i64 @rt_cdr(i64 %a0)
  %t2802 = call i64 @rt_pair_p(i64 %t2801)
  br label %merge843
else842:
  br label %merge843
merge843:
  %t2803 = phi i64 [ %t2802, %then841 ], [ 1, %else842 ]
  %t2804 = icmp ne i64 %t2803, 1
  br i1 %t2804, label %then844, label %else845
then844:
  %t2805 = call i64 @rt_cdr(i64 %a0)
  %t2806 = call i64 @rt_car(i64 %t2805)
  ret i64 %t2806
else845:
  ret i64 %a1
}

define fastcc i64 @"scheme.base:code:rng-check"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2810 = icmp eq i64 %argc, 4
  br i1 %t2810, label %argok847, label %arityerr846
arityerr846:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.281)
  unreachable
argok847:
  %t2811 = or i64 0, %a1
  %t2812 = and i64 %t2811, 7
  %t2813 = icmp eq i64 %t2812, 0
  br i1 %t2813, label %fixfast848, label %fixslow849
fixfast848:
  %t2814 = icmp slt i64 0, %a1
  %t2815 = select i1 %t2814, i64 257, i64 1
  br label %fixmerge850
fixslow849:
  %t2816 = call i64 @rt_lt(i64 0, i64 %a1)
  br label %fixmerge850
fixmerge850:
  %t2817 = phi i64 [ %t2815, %fixfast848 ], [ %t2816, %fixslow849 ]
  %t2818 = icmp ne i64 %t2817, 1
  br i1 %t2818, label %then851, label %else852
then851:
  br label %merge853
else852:
  %t2819 = or i64 0, %a1
  %t2820 = and i64 %t2819, 7
  %t2821 = icmp eq i64 %t2820, 0
  br i1 %t2821, label %fixfast854, label %fixslow855
fixfast854:
  %t2822 = icmp eq i64 0, %a1
  %t2823 = select i1 %t2822, i64 257, i64 1
  br label %fixmerge856
fixslow855:
  %t2824 = call i64 @rt_num_eq(i64 0, i64 %a1)
  br label %fixmerge856
fixmerge856:
  %t2825 = phi i64 [ %t2823, %fixfast854 ], [ %t2824, %fixslow855 ]
  br label %merge853
merge853:
  %t2826 = phi i64 [ 257, %then851 ], [ %t2825, %fixmerge856 ]
  %t2827 = icmp ne i64 %t2826, 1
  br i1 %t2827, label %then857, label %else858
then857:
  %t2828 = or i64 %a1, %a2
  %t2829 = and i64 %t2828, 7
  %t2830 = icmp eq i64 %t2829, 0
  br i1 %t2830, label %fixfast860, label %fixslow861
fixfast860:
  %t2831 = icmp slt i64 %a1, %a2
  %t2832 = select i1 %t2831, i64 257, i64 1
  br label %fixmerge862
fixslow861:
  %t2833 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge862
fixmerge862:
  %t2834 = phi i64 [ %t2832, %fixfast860 ], [ %t2833, %fixslow861 ]
  %t2835 = icmp ne i64 %t2834, 1
  br i1 %t2835, label %then863, label %else864
then863:
  br label %merge865
else864:
  %t2836 = or i64 %a1, %a2
  %t2837 = and i64 %t2836, 7
  %t2838 = icmp eq i64 %t2837, 0
  br i1 %t2838, label %fixfast866, label %fixslow867
fixfast866:
  %t2839 = icmp eq i64 %a1, %a2
  %t2840 = select i1 %t2839, i64 257, i64 1
  br label %fixmerge868
fixslow867:
  %t2841 = call i64 @rt_num_eq(i64 %a1, i64 %a2)
  br label %fixmerge868
fixmerge868:
  %t2842 = phi i64 [ %t2840, %fixfast866 ], [ %t2841, %fixslow867 ]
  br label %merge865
merge865:
  %t2843 = phi i64 [ 257, %then863 ], [ %t2842, %fixmerge868 ]
  %t2844 = icmp ne i64 %t2843, 1
  br i1 %t2844, label %then869, label %else870
then869:
  %t2845 = or i64 %a2, %a3
  %t2846 = and i64 %t2845, 7
  %t2847 = icmp eq i64 %t2846, 0
  br i1 %t2847, label %fixfast872, label %fixslow873
fixfast872:
  %t2848 = icmp slt i64 %a2, %a3
  %t2849 = select i1 %t2848, i64 257, i64 1
  br label %fixmerge874
fixslow873:
  %t2850 = call i64 @rt_lt(i64 %a2, i64 %a3)
  br label %fixmerge874
fixmerge874:
  %t2851 = phi i64 [ %t2849, %fixfast872 ], [ %t2850, %fixslow873 ]
  %t2852 = icmp ne i64 %t2851, 1
  br i1 %t2852, label %then875, label %else876
then875:
  br label %merge877
else876:
  %t2853 = or i64 %a2, %a3
  %t2854 = and i64 %t2853, 7
  %t2855 = icmp eq i64 %t2854, 0
  br i1 %t2855, label %fixfast878, label %fixslow879
fixfast878:
  %t2856 = icmp eq i64 %a2, %a3
  %t2857 = select i1 %t2856, i64 257, i64 1
  br label %fixmerge880
fixslow879:
  %t2858 = call i64 @rt_num_eq(i64 %a2, i64 %a3)
  br label %fixmerge880
fixmerge880:
  %t2859 = phi i64 [ %t2857, %fixfast878 ], [ %t2858, %fixslow879 ]
  br label %merge877
merge877:
  %t2860 = phi i64 [ 257, %then875 ], [ %t2859, %fixmerge880 ]
  br label %merge871
else870:
  br label %merge871
merge871:
  %t2861 = phi i64 [ %t2860, %merge877 ], [ 1, %else870 ]
  br label %merge859
else858:
  br label %merge859
merge859:
  %t2862 = phi i64 [ %t2861, %merge871 ], [ 1, %else858 ]
  %t2863 = icmp ne i64 %t2862, 1
  br i1 %t2863, label %then881, label %else882
then881:
  ret i64 257
else882:
  %t2864 = ptrtoint ptr @.str.obj.283 to i64
  %t2865 = or i64 %t2864, 7
  %t2866 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2866)
  %t2867 = and i64 %t2866, -8
  %t2868 = inttoptr i64 %t2867 to ptr
  %t2869 = load i64, ptr %t2868
  %t2870 = inttoptr i64 %t2869 to ptr
  %t2871 = musttail call fastcc i64 %t2870(i64 %t2866, i64 5, i64 %t2865, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2871
}

define fastcc i64 @"scheme.base:code:mut-check"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2875 = icmp eq i64 %argc, 4
  br i1 %t2875, label %argok884, label %arityerr883
arityerr883:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.285)
  unreachable
argok884:
  %t2876 = or i64 %a2, %a3
  %t2877 = and i64 %t2876, 7
  %t2878 = icmp eq i64 %t2877, 0
  br i1 %t2878, label %fixfast885, label %fixslow886
fixfast885:
  %t2879 = icmp eq i64 %a2, %a3
  %t2880 = select i1 %t2879, i64 257, i64 1
  br label %fixmerge887
fixslow886:
  %t2881 = call i64 @rt_num_eq(i64 %a2, i64 %a3)
  br label %fixmerge887
fixmerge887:
  %t2882 = phi i64 [ %t2880, %fixfast885 ], [ %t2881, %fixslow886 ]
  %t2883 = icmp ne i64 %t2882, 1
  br i1 %t2883, label %then888, label %else889
then888:
  br label %merge890
else889:
  %t2884 = call i64 @rt_mutable_p(i64 %a1)
  br label %merge890
merge890:
  %t2885 = phi i64 [ %t2882, %then888 ], [ %t2884, %else889 ]
  %t2886 = icmp ne i64 %t2885, 1
  br i1 %t2886, label %then891, label %else892
then891:
  ret i64 257
else892:
  %t2887 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2887)
  %t2888 = and i64 %t2887, -8
  %t2889 = inttoptr i64 %t2888 to ptr
  %t2890 = load i64, ptr %t2889
  %t2891 = inttoptr i64 %t2890 to ptr
  %t2892 = musttail call fastcc i64 %t2891(i64 %t2887, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2892
}

define fastcc i64 @"scheme.base:code:assv"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2896 = icmp eq i64 %argc, 2
  br i1 %t2896, label %argok894, label %arityerr893
arityerr893:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.287)
  unreachable
argok894:
  %t2897 = call i64 @rt_null_p(i64 %a1)
  %t2898 = icmp ne i64 %t2897, 1
  br i1 %t2898, label %then895, label %else896
then895:
  ret i64 1
else896:
  %t2899 = call i64 @rt_car(i64 %a1)
  %t2900 = call i64 @rt_car(i64 %t2899)
  %t2901 = call i64 @rt_eqv_p(i64 %a0, i64 %t2900)
  %t2902 = icmp ne i64 %t2901, 1
  br i1 %t2902, label %then897, label %else898
then897:
  %t2903 = call i64 @rt_car(i64 %a1)
  ret i64 %t2903
else898:
  %t2904 = call i64 @rt_cdr(i64 %a1)
  %t2905 = load i64, ptr @"scheme.base:assv"
  call void @rt_check_callable(i64 %t2905)
  %t2906 = musttail call fastcc i64 @"scheme.base:code:assv"(i64 %t2905, i64 2, i64 %a0, i64 %t2904, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2906
}

define fastcc i64 @"scheme.base:code_788"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2910 = icmp eq i64 %argc, 2
  br i1 %t2910, label %argok900, label %arityerr899
arityerr899:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.289)
  unreachable
argok900:
  %t2911 = call i64 @rt_pair_p(i64 %a1)
  %t2912 = icmp ne i64 %t2911, 1
  br i1 %t2912, label %then901, label %else902
then901:
  %t2913 = call i64 @rt_car(i64 %a1)
  %t2914 = call i64 @rt_cdr(i64 %a1)
  %t2915 = call i64 @rt_cons(i64 %t2913, i64 %t2914)
  %t2916 = call i64 @rt_set_cdr(i64 %a0, i64 %t2915)
  %t2917 = call i64 @rt_cdr(i64 %a1)
  %t2918 = musttail call fastcc i64 @"scheme.base:code_788"(i64 %self, i64 2, i64 %t2915, i64 %t2917, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2918
else902:
  %t2919 = and i64 %self, -8
  %t2920 = inttoptr i64 %t2919 to ptr
  %t2921 = getelementptr i64, ptr %t2920, i64 2
  %t2922 = load i64, ptr %t2921
  ret i64 %t2922
}

define fastcc i64 @"scheme.base:code:list-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2923 = icmp eq i64 %argc, 1
  br i1 %t2923, label %argok904, label %arityerr903
arityerr903:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.291)
  unreachable
argok904:
  %t2924 = call i64 @rt_pair_p(i64 %a0)
  %t2925 = icmp ne i64 %t2924, 1
  br i1 %t2925, label %then905, label %else906
then905:
  %t2926 = call i64 @rt_car(i64 %a0)
  %t2927 = call i64 @rt_cdr(i64 %a0)
  %t2928 = call i64 @rt_cons(i64 %t2926, i64 %t2927)
  %t2929 = call ptr @rt_alloc_words(i64 3)
  %t2930 = ptrtoint ptr %t2929 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_788" to i64), ptr %t2929
  %t2931 = or i64 %t2930, 4
  %t2932 = getelementptr i64, ptr %t2929, i64 1
  store i64 %t2931, ptr %t2932
  %t2933 = getelementptr i64, ptr %t2929, i64 2
  store i64 %t2928, ptr %t2933
  %t2934 = call i64 @rt_cdr(i64 %a0)
  %t2935 = musttail call fastcc i64 @"scheme.base:code_788"(i64 %t2931, i64 2, i64 %t2928, i64 %t2934, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2935
else906:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:boolean=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2939 = icmp sge i64 %argc, 2
  br i1 %t2939, label %argok908, label %arityerr907
arityerr907:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.293)
  unreachable
argok908:
  %t2940 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2940
  %t2941 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2941
  %t2942 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2942
  %t2943 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2943
  %t2944 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2944
  %t2945 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2945
  %t2946 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2946
  %t2947 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2947
  %t2948 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t2949 = call i64 @rt_cons(i64 %a1, i64 %t2948)
  %t2950 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t2950)
  %t2951 = musttail call fastcc i64 @"scheme.base:code:eqv-chain?"(i64 %t2950, i64 2, i64 %a0, i64 %t2949, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2951
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cboolean=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2952 = call i64 @rt_cons(i64 %a1, i64 2)
  %t2953 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t2953)
  %t2954 = musttail call fastcc i64 @"scheme.base:code:eqv-chain?"(i64 %t2953, i64 2, i64 %a0, i64 %t2952, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2954
}

define fastcc i64 @"scheme.base:code:symbol=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t2958 = icmp sge i64 %argc, 2
  br i1 %t2958, label %argok910, label %arityerr909
arityerr909:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.295)
  unreachable
argok910:
  %t2959 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t2959
  %t2960 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t2960
  %t2961 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t2961
  %t2962 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t2962
  %t2963 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t2963
  %t2964 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t2964
  %t2965 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t2965
  %t2966 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t2966
  %t2967 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t2968 = call i64 @rt_cons(i64 %a1, i64 %t2967)
  %t2969 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t2969)
  %t2970 = musttail call fastcc i64 @"scheme.base:code:eqv-chain?"(i64 %t2969, i64 2, i64 %a0, i64 %t2968, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2970
}

define fastcc i64 @"min-entry:$scheme.base$ccode$csymbol=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2971 = call i64 @rt_cons(i64 %a1, i64 2)
  %t2972 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t2972)
  %t2973 = musttail call fastcc i64 @"scheme.base:code:eqv-chain?"(i64 %t2972, i64 2, i64 %a0, i64 %t2971, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2973
}

define fastcc i64 @"scheme.base:code:eqv-chain?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2977 = icmp eq i64 %argc, 2
  br i1 %t2977, label %argok912, label %arityerr911
arityerr911:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.297)
  unreachable
argok912:
  %t2978 = call i64 @rt_null_p(i64 %a1)
  %t2979 = icmp ne i64 %t2978, 1
  br i1 %t2979, label %then913, label %else914
then913:
  ret i64 257
else914:
  %t2980 = call i64 @rt_car(i64 %a1)
  %t2981 = call i64 @rt_eqv_p(i64 %a0, i64 %t2980)
  %t2982 = icmp ne i64 %t2981, 1
  br i1 %t2982, label %then915, label %else916
then915:
  %t2983 = call i64 @rt_car(i64 %a1)
  %t2984 = call i64 @rt_cdr(i64 %a1)
  %t2985 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t2985)
  %t2986 = musttail call fastcc i64 @"scheme.base:code:eqv-chain?"(i64 %t2985, i64 2, i64 %t2983, i64 %t2984, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2986
else916:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_824"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2990 = icmp eq i64 %argc, 1
  br i1 %t2990, label %argok918, label %arityerr917
arityerr917:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.299)
  unreachable
argok918:
  %t2991 = and i64 %self, -8
  %t2992 = inttoptr i64 %t2991 to ptr
  %t2993 = getelementptr i64, ptr %t2992, i64 1
  %t2994 = load i64, ptr %t2993
  %t2995 = or i64 %a0, %t2994
  %t2996 = and i64 %t2995, 7
  %t2997 = icmp eq i64 %t2996, 0
  br i1 %t2997, label %fixfast919, label %fixslow920
fixfast919:
  %t2998 = icmp eq i64 %a0, %t2994
  %t2999 = select i1 %t2998, i64 257, i64 1
  br label %fixmerge921
fixslow920:
  %t3000 = call i64 @rt_num_eq(i64 %a0, i64 %t2994)
  br label %fixmerge921
fixmerge921:
  %t3001 = phi i64 [ %t2999, %fixfast919 ], [ %t3000, %fixslow920 ]
  %t3002 = icmp ne i64 %t3001, 1
  br i1 %t3002, label %then922, label %else923
then922:
  %t3003 = and i64 %self, -8
  %t3004 = inttoptr i64 %t3003 to ptr
  %t3005 = getelementptr i64, ptr %t3004, i64 2
  %t3006 = load i64, ptr %t3005
  %t3007 = or i64 %a0, %t3006
  %t3008 = and i64 %t3007, 7
  %t3009 = icmp eq i64 %t3008, 0
  br i1 %t3009, label %fixfast925, label %fixslow926
fixfast925:
  %t3010 = icmp eq i64 %a0, %t3006
  %t3011 = select i1 %t3010, i64 257, i64 1
  br label %fixmerge927
fixslow926:
  %t3012 = call i64 @rt_num_eq(i64 %a0, i64 %t3006)
  br label %fixmerge927
fixmerge927:
  %t3013 = phi i64 [ %t3011, %fixfast925 ], [ %t3012, %fixslow926 ]
  br label %merge924
else923:
  br label %merge924
merge924:
  %t3014 = phi i64 [ %t3013, %fixmerge927 ], [ 1, %else923 ]
  %t3015 = icmp ne i64 %t3014, 1
  br i1 %t3015, label %then928, label %else929
then928:
  ret i64 0
else929:
  %t3016 = and i64 %self, -8
  %t3017 = inttoptr i64 %t3016 to ptr
  %t3018 = getelementptr i64, ptr %t3017, i64 1
  %t3019 = load i64, ptr %t3018
  %t3020 = or i64 %a0, %t3019
  %t3021 = and i64 %t3020, 7
  %t3022 = icmp eq i64 %t3021, 0
  br i1 %t3022, label %fixfast930, label %fixslow931
fixfast930:
  %t3023 = icmp eq i64 %a0, %t3019
  %t3024 = select i1 %t3023, i64 257, i64 1
  br label %fixmerge932
fixslow931:
  %t3025 = call i64 @rt_num_eq(i64 %a0, i64 %t3019)
  br label %fixmerge932
fixmerge932:
  %t3026 = phi i64 [ %t3024, %fixfast930 ], [ %t3025, %fixslow931 ]
  %t3027 = icmp ne i64 %t3026, 1
  br i1 %t3027, label %then933, label %else934
then933:
  ret i64 -8
else934:
  %t3028 = and i64 %self, -8
  %t3029 = inttoptr i64 %t3028 to ptr
  %t3030 = getelementptr i64, ptr %t3029, i64 2
  %t3031 = load i64, ptr %t3030
  %t3032 = or i64 %a0, %t3031
  %t3033 = and i64 %t3032, 7
  %t3034 = icmp eq i64 %t3033, 0
  br i1 %t3034, label %fixfast935, label %fixslow936
fixfast935:
  %t3035 = icmp eq i64 %a0, %t3031
  %t3036 = select i1 %t3035, i64 257, i64 1
  br label %fixmerge937
fixslow936:
  %t3037 = call i64 @rt_num_eq(i64 %a0, i64 %t3031)
  br label %fixmerge937
fixmerge937:
  %t3038 = phi i64 [ %t3036, %fixfast935 ], [ %t3037, %fixslow936 ]
  %t3039 = icmp ne i64 %t3038, 1
  br i1 %t3039, label %then938, label %else939
then938:
  ret i64 8
else939:
  %t3040 = and i64 %self, -8
  %t3041 = inttoptr i64 %t3040 to ptr
  %t3042 = getelementptr i64, ptr %t3041, i64 3
  %t3043 = load i64, ptr %t3042
  %t3044 = call i64 @rt_string_ref(i64 %t3043, i64 %a0)
  %t3045 = call i64 @rt_char_to_integer(i64 %t3044)
  %t3046 = and i64 %self, -8
  %t3047 = inttoptr i64 %t3046 to ptr
  %t3048 = getelementptr i64, ptr %t3047, i64 4
  %t3049 = load i64, ptr %t3048
  %t3050 = call i64 @rt_string_ref(i64 %t3049, i64 %a0)
  %t3051 = call i64 @rt_char_to_integer(i64 %t3050)
  %t3052 = or i64 %t3045, %t3051
  %t3053 = and i64 %t3052, 7
  %t3054 = icmp eq i64 %t3053, 0
  br i1 %t3054, label %fixfast940, label %fixslow941
fixfast940:
  %t3055 = icmp slt i64 %t3045, %t3051
  %t3056 = select i1 %t3055, i64 257, i64 1
  br label %fixmerge942
fixslow941:
  %t3057 = call i64 @rt_lt(i64 %t3045, i64 %t3051)
  br label %fixmerge942
fixmerge942:
  %t3058 = phi i64 [ %t3056, %fixfast940 ], [ %t3057, %fixslow941 ]
  %t3059 = icmp ne i64 %t3058, 1
  br i1 %t3059, label %then943, label %else944
then943:
  ret i64 -8
else944:
  %t3060 = or i64 %t3051, %t3045
  %t3061 = and i64 %t3060, 7
  %t3062 = icmp eq i64 %t3061, 0
  br i1 %t3062, label %fixfast945, label %fixslow946
fixfast945:
  %t3063 = icmp slt i64 %t3051, %t3045
  %t3064 = select i1 %t3063, i64 257, i64 1
  br label %fixmerge947
fixslow946:
  %t3065 = call i64 @rt_lt(i64 %t3051, i64 %t3045)
  br label %fixmerge947
fixmerge947:
  %t3066 = phi i64 [ %t3064, %fixfast945 ], [ %t3065, %fixslow946 ]
  %t3067 = icmp ne i64 %t3066, 1
  br i1 %t3067, label %then948, label %else949
then948:
  ret i64 8
else949:
  %t3068 = or i64 %a0, 8
  %t3069 = and i64 %t3068, 7
  %t3070 = icmp eq i64 %t3069, 0
  br i1 %t3070, label %fixfast950, label %fixslow951
fixfast950:
  %t3071 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3072 = extractvalue {i64, i1} %t3071, 0
  %t3073 = extractvalue {i64, i1} %t3071, 1
  br i1 %t3073, label %fixslow951, label %fixmerge952
fixslow951:
  %t3074 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge952
fixmerge952:
  %t3075 = phi i64 [ %t3072, %fixfast950 ], [ %t3074, %fixslow951 ]
  %t3076 = musttail call fastcc i64 @"scheme.base:code_824"(i64 %self, i64 1, i64 %t3075, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3076
}

define fastcc i64 @"scheme.base:code:str-cmp"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3077 = icmp eq i64 %argc, 2
  br i1 %t3077, label %argok954, label %arityerr953
arityerr953:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.301)
  unreachable
argok954:
  %t3078 = call i64 @rt_string_length(i64 %a0)
  %t3079 = call i64 @rt_string_length(i64 %a1)
  %t3080 = call ptr @rt_alloc_words(i64 6)
  %t3081 = ptrtoint ptr %t3080 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_824" to i64), ptr %t3080
  %t3082 = or i64 %t3081, 4
  %t3083 = getelementptr i64, ptr %t3080, i64 1
  store i64 %t3078, ptr %t3083
  %t3084 = getelementptr i64, ptr %t3080, i64 2
  store i64 %t3079, ptr %t3084
  %t3085 = getelementptr i64, ptr %t3080, i64 3
  store i64 %a0, ptr %t3085
  %t3086 = getelementptr i64, ptr %t3080, i64 4
  store i64 %a1, ptr %t3086
  %t3087 = getelementptr i64, ptr %t3080, i64 5
  store i64 %t3082, ptr %t3087
  %t3088 = musttail call fastcc i64 @"scheme.base:code_824"(i64 %t3082, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3088
}

define fastcc i64 @"scheme.base:code:str-chain?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3092 = icmp eq i64 %argc, 3
  br i1 %t3092, label %argok956, label %arityerr955
arityerr955:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.303)
  unreachable
argok956:
  %t3093 = call i64 @rt_null_p(i64 %a2)
  %t3094 = icmp ne i64 %t3093, 1
  br i1 %t3094, label %then957, label %else958
then957:
  ret i64 257
else958:
  %t3095 = call i64 @rt_car(i64 %a2)
  call void @rt_check_callable(i64 %a0)
  %t3096 = and i64 %a0, -8
  %t3097 = inttoptr i64 %t3096 to ptr
  %t3098 = load i64, ptr %t3097
  %t3099 = inttoptr i64 %t3098 to ptr
  %t3100 = call fastcc i64%t3099(i64 %a0, i64 2, i64 %a1, i64 %t3095, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3101 = icmp ne i64 %t3100, 1
  br i1 %t3101, label %then959, label %else960
then959:
  %t3102 = call i64 @rt_car(i64 %a2)
  %t3103 = call i64 @rt_cdr(i64 %a2)
  %t3104 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3104)
  %t3105 = musttail call fastcc i64 @"scheme.base:code:str-chain?"(i64 %t3104, i64 3, i64 %a0, i64 %t3102, i64 %t3103, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3105
else960:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:str-chain-list?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3109 = icmp eq i64 %argc, 2
  br i1 %t3109, label %argok962, label %arityerr961
arityerr961:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.305)
  unreachable
argok962:
  %t3110 = call i64 @rt_null_p(i64 %a1)
  %t3111 = icmp ne i64 %t3110, 1
  br i1 %t3111, label %then963, label %else964
then963:
  ret i64 257
else964:
  %t3112 = call i64 @rt_car(i64 %a1)
  %t3113 = call i64 @rt_cdr(i64 %a1)
  %t3114 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3114)
  %t3115 = musttail call fastcc i64 @"scheme.base:code:str-chain?"(i64 %t3114, i64 3, i64 %a0, i64 %t3112, i64 %t3113, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3115
}

define fastcc i64 @"scheme.base:code_839"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3119 = icmp eq i64 %argc, 2
  br i1 %t3119, label %argok966, label %arityerr965
arityerr965:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok966:
  %t3120 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3120)
  %t3121 = call fastcc i64 @"scheme.base:code:str-cmp"(i64 %t3120, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3122 = or i64 %t3121, 0
  %t3123 = and i64 %t3122, 7
  %t3124 = icmp eq i64 %t3123, 0
  br i1 %t3124, label %fixfast967, label %fixslow968
fixfast967:
  %t3125 = icmp slt i64 %t3121, 0
  %t3126 = select i1 %t3125, i64 257, i64 1
  br label %fixmerge969
fixslow968:
  %t3127 = call i64 @rt_lt(i64 %t3121, i64 0)
  br label %fixmerge969
fixmerge969:
  %t3128 = phi i64 [ %t3126, %fixfast967 ], [ %t3127, %fixslow968 ]
  ret i64 %t3128
}

define fastcc i64 @"scheme.base:code:string<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3129 = icmp sge i64 %argc, 0
  br i1 %t3129, label %argok971, label %arityerr970
arityerr970:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.307)
  unreachable
argok971:
  %t3130 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3130
  %t3131 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3131
  %t3132 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3132
  %t3133 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3133
  %t3134 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3134
  %t3135 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3135
  %t3136 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3136
  %t3137 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3137
  %t3138 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3139 = ptrtoint ptr @"clo.scheme.base:code_839" to i64
  %t3140 = or i64 %t3139, 4
  %t3141 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3141)
  %t3142 = musttail call fastcc i64 @"scheme.base:code:str-chain-list?"(i64 %t3141, i64 2, i64 %t3140, i64 %t3138, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3142
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3143 = ptrtoint ptr @"clo.scheme.base:code_839" to i64
  %t3144 = or i64 %t3143, 4
  %t3145 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3145)
  %t3146 = musttail call fastcc i64 @"scheme.base:code:str-chain-list?"(i64 %t3145, i64 2, i64 %t3144, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3146
}

define fastcc i64 @"scheme.base:code_847"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3150 = icmp eq i64 %argc, 2
  br i1 %t3150, label %argok973, label %arityerr972
arityerr972:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok973:
  %t3151 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3151)
  %t3152 = call fastcc i64 @"scheme.base:code:str-cmp"(i64 %t3151, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3153 = or i64 0, %t3152
  %t3154 = and i64 %t3153, 7
  %t3155 = icmp eq i64 %t3154, 0
  br i1 %t3155, label %fixfast974, label %fixslow975
fixfast974:
  %t3156 = icmp slt i64 0, %t3152
  %t3157 = select i1 %t3156, i64 257, i64 1
  br label %fixmerge976
fixslow975:
  %t3158 = call i64 @rt_lt(i64 0, i64 %t3152)
  br label %fixmerge976
fixmerge976:
  %t3159 = phi i64 [ %t3157, %fixfast974 ], [ %t3158, %fixslow975 ]
  ret i64 %t3159
}

define fastcc i64 @"scheme.base:code:string>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3160 = icmp sge i64 %argc, 0
  br i1 %t3160, label %argok978, label %arityerr977
arityerr977:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.309)
  unreachable
argok978:
  %t3161 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3161
  %t3162 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3162
  %t3163 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3163
  %t3164 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3164
  %t3165 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3165
  %t3166 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3166
  %t3167 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3167
  %t3168 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3168
  %t3169 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3170 = ptrtoint ptr @"clo.scheme.base:code_847" to i64
  %t3171 = or i64 %t3170, 4
  %t3172 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3172)
  %t3173 = musttail call fastcc i64 @"scheme.base:code:str-chain-list?"(i64 %t3172, i64 2, i64 %t3171, i64 %t3169, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3173
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3174 = ptrtoint ptr @"clo.scheme.base:code_847" to i64
  %t3175 = or i64 %t3174, 4
  %t3176 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3176)
  %t3177 = musttail call fastcc i64 @"scheme.base:code:str-chain-list?"(i64 %t3176, i64 2, i64 %t3175, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3177
}

define fastcc i64 @"scheme.base:code_855"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3181 = icmp eq i64 %argc, 2
  br i1 %t3181, label %argok980, label %arityerr979
arityerr979:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok980:
  %t3182 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3182)
  %t3183 = call fastcc i64 @"scheme.base:code:str-cmp"(i64 %t3182, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3184 = or i64 0, %t3183
  %t3185 = and i64 %t3184, 7
  %t3186 = icmp eq i64 %t3185, 0
  br i1 %t3186, label %fixfast981, label %fixslow982
fixfast981:
  %t3187 = icmp slt i64 0, %t3183
  %t3188 = select i1 %t3187, i64 257, i64 1
  br label %fixmerge983
fixslow982:
  %t3189 = call i64 @rt_lt(i64 0, i64 %t3183)
  br label %fixmerge983
fixmerge983:
  %t3190 = phi i64 [ %t3188, %fixfast981 ], [ %t3189, %fixslow982 ]
  %t3191 = call i64 @rt_not(i64 %t3190)
  ret i64 %t3191
}

define fastcc i64 @"scheme.base:code:string<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3192 = icmp sge i64 %argc, 0
  br i1 %t3192, label %argok985, label %arityerr984
arityerr984:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.311)
  unreachable
argok985:
  %t3193 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3193
  %t3194 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3194
  %t3195 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3195
  %t3196 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3196
  %t3197 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3197
  %t3198 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3198
  %t3199 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3199
  %t3200 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3200
  %t3201 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3202 = ptrtoint ptr @"clo.scheme.base:code_855" to i64
  %t3203 = or i64 %t3202, 4
  %t3204 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3204)
  %t3205 = musttail call fastcc i64 @"scheme.base:code:str-chain-list?"(i64 %t3204, i64 2, i64 %t3203, i64 %t3201, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3205
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3206 = ptrtoint ptr @"clo.scheme.base:code_855" to i64
  %t3207 = or i64 %t3206, 4
  %t3208 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3208)
  %t3209 = musttail call fastcc i64 @"scheme.base:code:str-chain-list?"(i64 %t3208, i64 2, i64 %t3207, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3209
}

define fastcc i64 @"scheme.base:code_863"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3213 = icmp eq i64 %argc, 2
  br i1 %t3213, label %argok987, label %arityerr986
arityerr986:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok987:
  %t3214 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3214)
  %t3215 = call fastcc i64 @"scheme.base:code:str-cmp"(i64 %t3214, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3216 = or i64 %t3215, 0
  %t3217 = and i64 %t3216, 7
  %t3218 = icmp eq i64 %t3217, 0
  br i1 %t3218, label %fixfast988, label %fixslow989
fixfast988:
  %t3219 = icmp slt i64 %t3215, 0
  %t3220 = select i1 %t3219, i64 257, i64 1
  br label %fixmerge990
fixslow989:
  %t3221 = call i64 @rt_lt(i64 %t3215, i64 0)
  br label %fixmerge990
fixmerge990:
  %t3222 = phi i64 [ %t3220, %fixfast988 ], [ %t3221, %fixslow989 ]
  %t3223 = call i64 @rt_not(i64 %t3222)
  ret i64 %t3223
}

define fastcc i64 @"scheme.base:code:string>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3224 = icmp sge i64 %argc, 0
  br i1 %t3224, label %argok992, label %arityerr991
arityerr991:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.313)
  unreachable
argok992:
  %t3225 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3225
  %t3226 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3226
  %t3227 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3227
  %t3228 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3228
  %t3229 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3229
  %t3230 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3230
  %t3231 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3231
  %t3232 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3232
  %t3233 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3234 = ptrtoint ptr @"clo.scheme.base:code_863" to i64
  %t3235 = or i64 %t3234, 4
  %t3236 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3236)
  %t3237 = musttail call fastcc i64 @"scheme.base:code:str-chain-list?"(i64 %t3236, i64 2, i64 %t3235, i64 %t3233, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3237
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3238 = ptrtoint ptr @"clo.scheme.base:code_863" to i64
  %t3239 = or i64 %t3238, 4
  %t3240 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3240)
  %t3241 = musttail call fastcc i64 @"scheme.base:code:str-chain-list?"(i64 %t3240, i64 2, i64 %t3239, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3241
}

define fastcc i64 @"scheme.base:code_876"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3245 = icmp eq i64 %argc, 2
  br i1 %t3245, label %argok994, label %arityerr993
arityerr993:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.315)
  unreachable
argok994:
  %t3246 = and i64 %self, -8
  %t3247 = inttoptr i64 %t3246 to ptr
  %t3248 = getelementptr i64, ptr %t3247, i64 1
  %t3249 = load i64, ptr %t3248
  %t3250 = or i64 %a0, %t3249
  %t3251 = and i64 %t3250, 7
  %t3252 = icmp eq i64 %t3251, 0
  br i1 %t3252, label %fixfast995, label %fixslow996
fixfast995:
  %t3253 = icmp slt i64 %a0, %t3249
  %t3254 = select i1 %t3253, i64 257, i64 1
  br label %fixmerge997
fixslow996:
  %t3255 = call i64 @rt_lt(i64 %a0, i64 %t3249)
  br label %fixmerge997
fixmerge997:
  %t3256 = phi i64 [ %t3254, %fixfast995 ], [ %t3255, %fixslow996 ]
  %t3257 = icmp ne i64 %t3256, 1
  br i1 %t3257, label %then998, label %else999
then998:
  ret i64 %a1
else999:
  %t3258 = or i64 %a0, 8
  %t3259 = and i64 %t3258, 7
  %t3260 = icmp eq i64 %t3259, 0
  br i1 %t3260, label %fixfast1000, label %fixslow1001
fixfast1000:
  %t3261 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t3262 = extractvalue {i64, i1} %t3261, 0
  %t3263 = extractvalue {i64, i1} %t3261, 1
  br i1 %t3263, label %fixslow1001, label %fixmerge1002
fixslow1001:
  %t3264 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1002
fixmerge1002:
  %t3265 = phi i64 [ %t3262, %fixfast1000 ], [ %t3264, %fixslow1001 ]
  %t3266 = and i64 %self, -8
  %t3267 = inttoptr i64 %t3266 to ptr
  %t3268 = getelementptr i64, ptr %t3267, i64 3
  %t3269 = load i64, ptr %t3268
  %t3270 = call i64 @rt_vector_ref(i64 %t3269, i64 %a0)
  %t3271 = call i64 @rt_cons(i64 %t3270, i64 %a1)
  %t3272 = musttail call fastcc i64 @"scheme.base:code_876"(i64 %self, i64 2, i64 %t3265, i64 %t3271, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3272
}

define fastcc i64 @"scheme.base:code:vector->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3273 = icmp sge i64 %argc, 1
  br i1 %t3273, label %argok1004, label %arityerr1003
arityerr1003:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.317)
  unreachable
argok1004:
  %t3274 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3274
  %t3275 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3275
  %t3276 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3276
  %t3277 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3277
  %t3278 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3278
  %t3279 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3279
  %t3280 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3280
  %t3281 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3281
  %t3282 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t3283 = call i64 @rt_vector_length(i64 %a0)
  %t3284 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3284)
  %t3285 = call fastcc i64 @"scheme.base:code:rng-start"(i64 %t3284, i64 1, i64 %t3282, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3286 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3286)
  %t3287 = call fastcc i64 @"scheme.base:code:rng-end"(i64 %t3286, i64 2, i64 %t3282, i64 %t3283, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3288 = load i64, ptr @.sym.slot.319
  %t3289 = icmp eq i64 %t3288, 0
  br i1 %t3289, label %intern1005, label %interned1006
intern1005:
  %t3290 = call i64 @rt_intern(ptr @.str.sym.318)
  store i64 %t3290, ptr @.sym.slot.319
  br label %interned1006
interned1006:
  %t3291 = phi i64 [ %t3288, %argok1004 ], [ %t3290, %intern1005 ]
  %t3292 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3292)
  %t3293 = call fastcc i64 @"scheme.base:code:rng-check"(i64 %t3292, i64 4, i64 %t3291, i64 %t3285, i64 %t3287, i64 %t3283, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3294 = call ptr @rt_alloc_words(i64 4)
  %t3295 = ptrtoint ptr %t3294 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_876" to i64), ptr %t3294
  %t3296 = or i64 %t3295, 4
  %t3297 = getelementptr i64, ptr %t3294, i64 1
  store i64 %t3285, ptr %t3297
  %t3298 = getelementptr i64, ptr %t3294, i64 2
  store i64 %t3296, ptr %t3298
  %t3299 = getelementptr i64, ptr %t3294, i64 3
  store i64 %a0, ptr %t3299
  %t3300 = or i64 %t3287, 8
  %t3301 = and i64 %t3300, 7
  %t3302 = icmp eq i64 %t3301, 0
  br i1 %t3302, label %fixfast1007, label %fixslow1008
fixfast1007:
  %t3303 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3287, i64 8)
  %t3304 = extractvalue {i64, i1} %t3303, 0
  %t3305 = extractvalue {i64, i1} %t3303, 1
  br i1 %t3305, label %fixslow1008, label %fixmerge1009
fixslow1008:
  %t3306 = call i64 @rt_sub(i64 %t3287, i64 8)
  br label %fixmerge1009
fixmerge1009:
  %t3307 = phi i64 [ %t3304, %fixfast1007 ], [ %t3306, %fixslow1008 ]
  %t3308 = musttail call fastcc i64 @"scheme.base:code_876"(i64 %t3296, i64 2, i64 %t3307, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3308
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3309 = call i64 @rt_vector_length(i64 %a0)
  %t3310 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3310)
  %t3311 = call fastcc i64 @"scheme.base:code:rng-start"(i64 %t3310, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3312 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3312)
  %t3313 = call fastcc i64 @"scheme.base:code:rng-end"(i64 %t3312, i64 2, i64 2, i64 %t3309, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3314 = load i64, ptr @.sym.slot.319
  %t3315 = icmp eq i64 %t3314, 0
  br i1 %t3315, label %intern1010, label %interned1011
intern1010:
  %t3316 = call i64 @rt_intern(ptr @.str.sym.318)
  store i64 %t3316, ptr @.sym.slot.319
  br label %interned1011
interned1011:
  %t3317 = phi i64 [ %t3314, %entry ], [ %t3316, %intern1010 ]
  %t3318 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3318)
  %t3319 = call fastcc i64 @"scheme.base:code:rng-check"(i64 %t3318, i64 4, i64 %t3317, i64 %t3311, i64 %t3313, i64 %t3309, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3320 = call ptr @rt_alloc_words(i64 4)
  %t3321 = ptrtoint ptr %t3320 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_876" to i64), ptr %t3320
  %t3322 = or i64 %t3321, 4
  %t3323 = getelementptr i64, ptr %t3320, i64 1
  store i64 %t3311, ptr %t3323
  %t3324 = getelementptr i64, ptr %t3320, i64 2
  store i64 %t3322, ptr %t3324
  %t3325 = getelementptr i64, ptr %t3320, i64 3
  store i64 %a0, ptr %t3325
  %t3326 = or i64 %t3313, 8
  %t3327 = and i64 %t3326, 7
  %t3328 = icmp eq i64 %t3327, 0
  br i1 %t3328, label %fixfast1012, label %fixslow1013
fixfast1012:
  %t3329 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3313, i64 8)
  %t3330 = extractvalue {i64, i1} %t3329, 0
  %t3331 = extractvalue {i64, i1} %t3329, 1
  br i1 %t3331, label %fixslow1013, label %fixmerge1014
fixslow1013:
  %t3332 = call i64 @rt_sub(i64 %t3313, i64 8)
  br label %fixmerge1014
fixmerge1014:
  %t3333 = phi i64 [ %t3330, %fixfast1012 ], [ %t3332, %fixslow1013 ]
  %t3334 = musttail call fastcc i64 @"scheme.base:code_876"(i64 %t3322, i64 2, i64 %t3333, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3334
}

define fastcc i64 @"scheme.base:code_889"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3338 = icmp eq i64 %argc, 1
  br i1 %t3338, label %argok1016, label %arityerr1015
arityerr1015:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.321)
  unreachable
argok1016:
  %t3339 = and i64 %self, -8
  %t3340 = inttoptr i64 %t3339 to ptr
  %t3341 = getelementptr i64, ptr %t3340, i64 1
  %t3342 = load i64, ptr %t3341
  %t3343 = or i64 %a0, %t3342
  %t3344 = and i64 %t3343, 7
  %t3345 = icmp eq i64 %t3344, 0
  br i1 %t3345, label %fixfast1017, label %fixslow1018
fixfast1017:
  %t3346 = icmp eq i64 %a0, %t3342
  %t3347 = select i1 %t3346, i64 257, i64 1
  br label %fixmerge1019
fixslow1018:
  %t3348 = call i64 @rt_num_eq(i64 %a0, i64 %t3342)
  br label %fixmerge1019
fixmerge1019:
  %t3349 = phi i64 [ %t3347, %fixfast1017 ], [ %t3348, %fixslow1018 ]
  %t3350 = icmp ne i64 %t3349, 1
  br i1 %t3350, label %then1020, label %else1021
then1020:
  %t3351 = and i64 %self, -8
  %t3352 = inttoptr i64 %t3351 to ptr
  %t3353 = getelementptr i64, ptr %t3352, i64 2
  %t3354 = load i64, ptr %t3353
  ret i64 %t3354
else1021:
  %t3355 = and i64 %self, -8
  %t3356 = inttoptr i64 %t3355 to ptr
  %t3357 = getelementptr i64, ptr %t3356, i64 2
  %t3358 = load i64, ptr %t3357
  %t3359 = and i64 %self, -8
  %t3360 = inttoptr i64 %t3359 to ptr
  %t3361 = getelementptr i64, ptr %t3360, i64 3
  %t3362 = load i64, ptr %t3361
  %t3363 = or i64 %a0, %t3362
  %t3364 = and i64 %t3363, 7
  %t3365 = icmp eq i64 %t3364, 0
  br i1 %t3365, label %fixfast1022, label %fixslow1023
fixfast1022:
  %t3366 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t3362)
  %t3367 = extractvalue {i64, i1} %t3366, 0
  %t3368 = extractvalue {i64, i1} %t3366, 1
  br i1 %t3368, label %fixslow1023, label %fixmerge1024
fixslow1023:
  %t3369 = call i64 @rt_sub(i64 %a0, i64 %t3362)
  br label %fixmerge1024
fixmerge1024:
  %t3370 = phi i64 [ %t3367, %fixfast1022 ], [ %t3369, %fixslow1023 ]
  %t3371 = and i64 %self, -8
  %t3372 = inttoptr i64 %t3371 to ptr
  %t3373 = getelementptr i64, ptr %t3372, i64 4
  %t3374 = load i64, ptr %t3373
  %t3375 = call i64 @rt_vector_ref(i64 %t3374, i64 %a0)
  %t3376 = call i64 @rt_vector_set(i64 %t3358, i64 %t3370, i64 %t3375)
  %t3377 = or i64 %a0, 8
  %t3378 = and i64 %t3377, 7
  %t3379 = icmp eq i64 %t3378, 0
  br i1 %t3379, label %fixfast1025, label %fixslow1026
fixfast1025:
  %t3380 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3381 = extractvalue {i64, i1} %t3380, 0
  %t3382 = extractvalue {i64, i1} %t3380, 1
  br i1 %t3382, label %fixslow1026, label %fixmerge1027
fixslow1026:
  %t3383 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1027
fixmerge1027:
  %t3384 = phi i64 [ %t3381, %fixfast1025 ], [ %t3383, %fixslow1026 ]
  %t3385 = musttail call fastcc i64 @"scheme.base:code_889"(i64 %self, i64 1, i64 %t3384, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3385
}

define fastcc i64 @"scheme.base:code:vector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3386 = icmp sge i64 %argc, 1
  br i1 %t3386, label %argok1029, label %arityerr1028
arityerr1028:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.323)
  unreachable
argok1029:
  %t3387 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3387
  %t3388 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3388
  %t3389 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3389
  %t3390 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3390
  %t3391 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3391
  %t3392 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3392
  %t3393 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3393
  %t3394 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3394
  %t3395 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t3396 = call i64 @rt_vector_length(i64 %a0)
  %t3397 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3397)
  %t3398 = call fastcc i64 @"scheme.base:code:rng-start"(i64 %t3397, i64 1, i64 %t3395, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3399 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3399)
  %t3400 = call fastcc i64 @"scheme.base:code:rng-end"(i64 %t3399, i64 2, i64 %t3395, i64 %t3396, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3401 = load i64, ptr @.sym.slot.325
  %t3402 = icmp eq i64 %t3401, 0
  br i1 %t3402, label %intern1030, label %interned1031
intern1030:
  %t3403 = call i64 @rt_intern(ptr @.str.sym.324)
  store i64 %t3403, ptr @.sym.slot.325
  br label %interned1031
interned1031:
  %t3404 = phi i64 [ %t3401, %argok1029 ], [ %t3403, %intern1030 ]
  %t3405 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3405)
  %t3406 = call fastcc i64 @"scheme.base:code:rng-check"(i64 %t3405, i64 4, i64 %t3404, i64 %t3398, i64 %t3400, i64 %t3396, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3407 = or i64 %t3400, %t3398
  %t3408 = and i64 %t3407, 7
  %t3409 = icmp eq i64 %t3408, 0
  br i1 %t3409, label %fixfast1032, label %fixslow1033
fixfast1032:
  %t3410 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3400, i64 %t3398)
  %t3411 = extractvalue {i64, i1} %t3410, 0
  %t3412 = extractvalue {i64, i1} %t3410, 1
  br i1 %t3412, label %fixslow1033, label %fixmerge1034
fixslow1033:
  %t3413 = call i64 @rt_sub(i64 %t3400, i64 %t3398)
  br label %fixmerge1034
fixmerge1034:
  %t3414 = phi i64 [ %t3411, %fixfast1032 ], [ %t3413, %fixslow1033 ]
  %t3415 = call i64 @rt_make_vector(i64 %t3414, i64 0)
  %t3416 = call ptr @rt_alloc_words(i64 6)
  %t3417 = ptrtoint ptr %t3416 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_889" to i64), ptr %t3416
  %t3418 = or i64 %t3417, 4
  %t3419 = getelementptr i64, ptr %t3416, i64 1
  store i64 %t3400, ptr %t3419
  %t3420 = getelementptr i64, ptr %t3416, i64 2
  store i64 %t3415, ptr %t3420
  %t3421 = getelementptr i64, ptr %t3416, i64 3
  store i64 %t3398, ptr %t3421
  %t3422 = getelementptr i64, ptr %t3416, i64 4
  store i64 %a0, ptr %t3422
  %t3423 = getelementptr i64, ptr %t3416, i64 5
  store i64 %t3418, ptr %t3423
  %t3424 = musttail call fastcc i64 @"scheme.base:code_889"(i64 %t3418, i64 1, i64 %t3398, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3424
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3425 = call i64 @rt_vector_length(i64 %a0)
  %t3426 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3426)
  %t3427 = call fastcc i64 @"scheme.base:code:rng-start"(i64 %t3426, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3428 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3428)
  %t3429 = call fastcc i64 @"scheme.base:code:rng-end"(i64 %t3428, i64 2, i64 2, i64 %t3425, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3430 = load i64, ptr @.sym.slot.325
  %t3431 = icmp eq i64 %t3430, 0
  br i1 %t3431, label %intern1035, label %interned1036
intern1035:
  %t3432 = call i64 @rt_intern(ptr @.str.sym.324)
  store i64 %t3432, ptr @.sym.slot.325
  br label %interned1036
interned1036:
  %t3433 = phi i64 [ %t3430, %entry ], [ %t3432, %intern1035 ]
  %t3434 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3434)
  %t3435 = call fastcc i64 @"scheme.base:code:rng-check"(i64 %t3434, i64 4, i64 %t3433, i64 %t3427, i64 %t3429, i64 %t3425, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3436 = or i64 %t3429, %t3427
  %t3437 = and i64 %t3436, 7
  %t3438 = icmp eq i64 %t3437, 0
  br i1 %t3438, label %fixfast1037, label %fixslow1038
fixfast1037:
  %t3439 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3429, i64 %t3427)
  %t3440 = extractvalue {i64, i1} %t3439, 0
  %t3441 = extractvalue {i64, i1} %t3439, 1
  br i1 %t3441, label %fixslow1038, label %fixmerge1039
fixslow1038:
  %t3442 = call i64 @rt_sub(i64 %t3429, i64 %t3427)
  br label %fixmerge1039
fixmerge1039:
  %t3443 = phi i64 [ %t3440, %fixfast1037 ], [ %t3442, %fixslow1038 ]
  %t3444 = call i64 @rt_make_vector(i64 %t3443, i64 0)
  %t3445 = call ptr @rt_alloc_words(i64 6)
  %t3446 = ptrtoint ptr %t3445 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_889" to i64), ptr %t3445
  %t3447 = or i64 %t3446, 4
  %t3448 = getelementptr i64, ptr %t3445, i64 1
  store i64 %t3429, ptr %t3448
  %t3449 = getelementptr i64, ptr %t3445, i64 2
  store i64 %t3444, ptr %t3449
  %t3450 = getelementptr i64, ptr %t3445, i64 3
  store i64 %t3427, ptr %t3450
  %t3451 = getelementptr i64, ptr %t3445, i64 4
  store i64 %a0, ptr %t3451
  %t3452 = getelementptr i64, ptr %t3445, i64 5
  store i64 %t3447, ptr %t3452
  %t3453 = musttail call fastcc i64 @"scheme.base:code_889"(i64 %t3447, i64 1, i64 %t3427, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3453
}

define fastcc i64 @"scheme.base:code_905"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3457 = icmp eq i64 %argc, 1
  br i1 %t3457, label %argok1041, label %arityerr1040
arityerr1040:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.327)
  unreachable
argok1041:
  %t3458 = and i64 %self, -8
  %t3459 = inttoptr i64 %t3458 to ptr
  %t3460 = getelementptr i64, ptr %t3459, i64 1
  %t3461 = load i64, ptr %t3460
  %t3462 = or i64 %a0, %t3461
  %t3463 = and i64 %t3462, 7
  %t3464 = icmp eq i64 %t3463, 0
  br i1 %t3464, label %fixfast1042, label %fixslow1043
fixfast1042:
  %t3465 = icmp eq i64 %a0, %t3461
  %t3466 = select i1 %t3465, i64 257, i64 1
  br label %fixmerge1044
fixslow1043:
  %t3467 = call i64 @rt_num_eq(i64 %a0, i64 %t3461)
  br label %fixmerge1044
fixmerge1044:
  %t3468 = phi i64 [ %t3466, %fixfast1042 ], [ %t3467, %fixslow1043 ]
  %t3469 = icmp ne i64 %t3468, 1
  br i1 %t3469, label %then1045, label %else1046
then1045:
  %t3470 = and i64 %self, -8
  %t3471 = inttoptr i64 %t3470 to ptr
  %t3472 = getelementptr i64, ptr %t3471, i64 3
  %t3473 = load i64, ptr %t3472
  %t3474 = call i64 @rt_cdr(i64 %t3473)
  %t3475 = and i64 %self, -8
  %t3476 = inttoptr i64 %t3475 to ptr
  %t3477 = getelementptr i64, ptr %t3476, i64 4
  %t3478 = load i64, ptr %t3477
  %t3479 = and i64 %self, -8
  %t3480 = inttoptr i64 %t3479 to ptr
  %t3481 = getelementptr i64, ptr %t3480, i64 1
  %t3482 = load i64, ptr %t3481
  %t3483 = or i64 %t3478, %t3482
  %t3484 = and i64 %t3483, 7
  %t3485 = icmp eq i64 %t3484, 0
  br i1 %t3485, label %fixfast1047, label %fixslow1048
fixfast1047:
  %t3486 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3478, i64 %t3482)
  %t3487 = extractvalue {i64, i1} %t3486, 0
  %t3488 = extractvalue {i64, i1} %t3486, 1
  br i1 %t3488, label %fixslow1048, label %fixmerge1049
fixslow1048:
  %t3489 = call i64 @rt_add(i64 %t3478, i64 %t3482)
  br label %fixmerge1049
fixmerge1049:
  %t3490 = phi i64 [ %t3487, %fixfast1047 ], [ %t3489, %fixslow1048 ]
  %t3491 = and i64 %self, -8
  %t3492 = inttoptr i64 %t3491 to ptr
  %t3493 = getelementptr i64, ptr %t3492, i64 2
  %t3494 = load i64, ptr %t3493
  %t3495 = musttail call fastcc i64 @"scheme.base:code_903"(i64 %t3494, i64 2, i64 %t3474, i64 %t3490, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3495
else1046:
  %t3496 = and i64 %self, -8
  %t3497 = inttoptr i64 %t3496 to ptr
  %t3498 = getelementptr i64, ptr %t3497, i64 5
  %t3499 = load i64, ptr %t3498
  %t3500 = and i64 %self, -8
  %t3501 = inttoptr i64 %t3500 to ptr
  %t3502 = getelementptr i64, ptr %t3501, i64 4
  %t3503 = load i64, ptr %t3502
  %t3504 = or i64 %t3503, %a0
  %t3505 = and i64 %t3504, 7
  %t3506 = icmp eq i64 %t3505, 0
  br i1 %t3506, label %fixfast1050, label %fixslow1051
fixfast1050:
  %t3507 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3503, i64 %a0)
  %t3508 = extractvalue {i64, i1} %t3507, 0
  %t3509 = extractvalue {i64, i1} %t3507, 1
  br i1 %t3509, label %fixslow1051, label %fixmerge1052
fixslow1051:
  %t3510 = call i64 @rt_add(i64 %t3503, i64 %a0)
  br label %fixmerge1052
fixmerge1052:
  %t3511 = phi i64 [ %t3508, %fixfast1050 ], [ %t3510, %fixslow1051 ]
  %t3512 = and i64 %self, -8
  %t3513 = inttoptr i64 %t3512 to ptr
  %t3514 = getelementptr i64, ptr %t3513, i64 6
  %t3515 = load i64, ptr %t3514
  %t3516 = call i64 @rt_vector_ref(i64 %t3515, i64 %a0)
  %t3517 = call i64 @rt_vector_set(i64 %t3499, i64 %t3511, i64 %t3516)
  %t3518 = or i64 %a0, 8
  %t3519 = and i64 %t3518, 7
  %t3520 = icmp eq i64 %t3519, 0
  br i1 %t3520, label %fixfast1053, label %fixslow1054
fixfast1053:
  %t3521 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3522 = extractvalue {i64, i1} %t3521, 0
  %t3523 = extractvalue {i64, i1} %t3521, 1
  br i1 %t3523, label %fixslow1054, label %fixmerge1055
fixslow1054:
  %t3524 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1055
fixmerge1055:
  %t3525 = phi i64 [ %t3522, %fixfast1053 ], [ %t3524, %fixslow1054 ]
  %t3526 = musttail call fastcc i64 @"scheme.base:code_905"(i64 %self, i64 1, i64 %t3525, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3526
}

define fastcc i64 @"scheme.base:code_903"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3527 = icmp eq i64 %argc, 2
  br i1 %t3527, label %argok1057, label %arityerr1056
arityerr1056:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.329)
  unreachable
argok1057:
  %t3528 = call i64 @rt_null_p(i64 %a0)
  %t3529 = icmp ne i64 %t3528, 1
  br i1 %t3529, label %then1058, label %else1059
then1058:
  %t3530 = and i64 %self, -8
  %t3531 = inttoptr i64 %t3530 to ptr
  %t3532 = getelementptr i64, ptr %t3531, i64 1
  %t3533 = load i64, ptr %t3532
  ret i64 %t3533
else1059:
  %t3534 = call i64 @rt_car(i64 %a0)
  %t3535 = call i64 @rt_vector_length(i64 %t3534)
  %t3536 = call ptr @rt_alloc_words(i64 8)
  %t3537 = ptrtoint ptr %t3536 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_905" to i64), ptr %t3536
  %t3538 = or i64 %t3537, 4
  %t3539 = getelementptr i64, ptr %t3536, i64 1
  store i64 %t3535, ptr %t3539
  %t3540 = and i64 %self, -8
  %t3541 = inttoptr i64 %t3540 to ptr
  %t3542 = getelementptr i64, ptr %t3541, i64 2
  %t3543 = load i64, ptr %t3542
  %t3544 = getelementptr i64, ptr %t3536, i64 2
  store i64 %t3543, ptr %t3544
  %t3545 = getelementptr i64, ptr %t3536, i64 3
  store i64 %a0, ptr %t3545
  %t3546 = getelementptr i64, ptr %t3536, i64 4
  store i64 %a1, ptr %t3546
  %t3547 = and i64 %self, -8
  %t3548 = inttoptr i64 %t3547 to ptr
  %t3549 = getelementptr i64, ptr %t3548, i64 1
  %t3550 = load i64, ptr %t3549
  %t3551 = getelementptr i64, ptr %t3536, i64 5
  store i64 %t3550, ptr %t3551
  %t3552 = getelementptr i64, ptr %t3536, i64 6
  store i64 %t3534, ptr %t3552
  %t3553 = getelementptr i64, ptr %t3536, i64 7
  store i64 %t3538, ptr %t3553
  %t3554 = musttail call fastcc i64 @"scheme.base:code_905"(i64 %t3538, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3554
}

define fastcc i64 @"scheme.base:code:vector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3555 = icmp sge i64 %argc, 0
  br i1 %t3555, label %argok1061, label %arityerr1060
arityerr1060:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.331)
  unreachable
argok1061:
  %t3556 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3556
  %t3557 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3557
  %t3558 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3558
  %t3559 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3559
  %t3560 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3560
  %t3561 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3561
  %t3562 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3562
  %t3563 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3563
  %t3564 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t3565 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t3565)
  %t3566 = call fastcc i64 @"scheme.base:code:vec-total"(i64 %t3565, i64 1, i64 %t3564, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3567 = call i64 @rt_make_vector(i64 %t3566, i64 0)
  %t3568 = call ptr @rt_alloc_words(i64 3)
  %t3569 = ptrtoint ptr %t3568 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_903" to i64), ptr %t3568
  %t3570 = or i64 %t3569, 4
  %t3571 = getelementptr i64, ptr %t3568, i64 1
  store i64 %t3567, ptr %t3571
  %t3572 = getelementptr i64, ptr %t3568, i64 2
  store i64 %t3570, ptr %t3572
  %t3573 = musttail call fastcc i64 @"scheme.base:code_903"(i64 %t3570, i64 2, i64 %t3564, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3573
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3574 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t3574)
  %t3575 = call fastcc i64 @"scheme.base:code:vec-total"(i64 %t3574, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3576 = call i64 @rt_make_vector(i64 %t3575, i64 0)
  %t3577 = call ptr @rt_alloc_words(i64 3)
  %t3578 = ptrtoint ptr %t3577 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_903" to i64), ptr %t3577
  %t3579 = or i64 %t3578, 4
  %t3580 = getelementptr i64, ptr %t3577, i64 1
  store i64 %t3576, ptr %t3580
  %t3581 = getelementptr i64, ptr %t3577, i64 2
  store i64 %t3579, ptr %t3581
  %t3582 = musttail call fastcc i64 @"scheme.base:code_903"(i64 %t3579, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3582
}

define fastcc i64 @"scheme.base:code:vec-total"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3586 = icmp eq i64 %argc, 1
  br i1 %t3586, label %argok1063, label %arityerr1062
arityerr1062:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.333)
  unreachable
argok1063:
  %t3587 = call i64 @rt_null_p(i64 %a0)
  %t3588 = icmp ne i64 %t3587, 1
  br i1 %t3588, label %then1064, label %else1065
then1064:
  ret i64 0
else1065:
  %t3589 = call i64 @rt_car(i64 %a0)
  %t3590 = call i64 @rt_vector_length(i64 %t3589)
  %t3591 = call i64 @rt_cdr(i64 %a0)
  %t3592 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t3592)
  %t3593 = call fastcc i64 @"scheme.base:code:vec-total"(i64 %t3592, i64 1, i64 %t3591, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3594 = or i64 %t3590, %t3593
  %t3595 = and i64 %t3594, 7
  %t3596 = icmp eq i64 %t3595, 0
  br i1 %t3596, label %fixfast1066, label %fixslow1067
fixfast1066:
  %t3597 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3590, i64 %t3593)
  %t3598 = extractvalue {i64, i1} %t3597, 0
  %t3599 = extractvalue {i64, i1} %t3597, 1
  br i1 %t3599, label %fixslow1067, label %fixmerge1068
fixslow1067:
  %t3600 = call i64 @rt_add(i64 %t3590, i64 %t3593)
  br label %fixmerge1068
fixmerge1068:
  %t3601 = phi i64 [ %t3598, %fixfast1066 ], [ %t3600, %fixslow1067 ]
  ret i64 %t3601
}

define fastcc i64 @"scheme.base:code_920"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3605 = icmp eq i64 %argc, 1
  br i1 %t3605, label %argok1070, label %arityerr1069
arityerr1069:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.335)
  unreachable
argok1070:
  %t3606 = and i64 %self, -8
  %t3607 = inttoptr i64 %t3606 to ptr
  %t3608 = getelementptr i64, ptr %t3607, i64 1
  %t3609 = load i64, ptr %t3608
  %t3610 = or i64 %a0, %t3609
  %t3611 = and i64 %t3610, 7
  %t3612 = icmp eq i64 %t3611, 0
  br i1 %t3612, label %fixfast1071, label %fixslow1072
fixfast1071:
  %t3613 = icmp eq i64 %a0, %t3609
  %t3614 = select i1 %t3613, i64 257, i64 1
  br label %fixmerge1073
fixslow1072:
  %t3615 = call i64 @rt_num_eq(i64 %a0, i64 %t3609)
  br label %fixmerge1073
fixmerge1073:
  %t3616 = phi i64 [ %t3614, %fixfast1071 ], [ %t3615, %fixslow1072 ]
  %t3617 = icmp ne i64 %t3616, 1
  br i1 %t3617, label %then1074, label %else1075
then1074:
  %t3618 = load i64, ptr @"emit.internal:void"
  %t3619 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t3618, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3619
else1075:
  %t3620 = and i64 %self, -8
  %t3621 = inttoptr i64 %t3620 to ptr
  %t3622 = getelementptr i64, ptr %t3621, i64 2
  %t3623 = load i64, ptr %t3622
  %t3624 = and i64 %self, -8
  %t3625 = inttoptr i64 %t3624 to ptr
  %t3626 = getelementptr i64, ptr %t3625, i64 3
  %t3627 = load i64, ptr %t3626
  %t3628 = call i64 @rt_vector_set(i64 %t3623, i64 %a0, i64 %t3627)
  %t3629 = or i64 %a0, 8
  %t3630 = and i64 %t3629, 7
  %t3631 = icmp eq i64 %t3630, 0
  br i1 %t3631, label %fixfast1076, label %fixslow1077
fixfast1076:
  %t3632 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3633 = extractvalue {i64, i1} %t3632, 0
  %t3634 = extractvalue {i64, i1} %t3632, 1
  br i1 %t3634, label %fixslow1077, label %fixmerge1078
fixslow1077:
  %t3635 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1078
fixmerge1078:
  %t3636 = phi i64 [ %t3633, %fixfast1076 ], [ %t3635, %fixslow1077 ]
  %t3637 = musttail call fastcc i64 @"scheme.base:code_920"(i64 %self, i64 1, i64 %t3636, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3637
}

define fastcc i64 @"scheme.base:code:vector-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3638 = icmp sge i64 %argc, 2
  br i1 %t3638, label %argok1080, label %arityerr1079
arityerr1079:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.337)
  unreachable
argok1080:
  %t3639 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3639
  %t3640 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3640
  %t3641 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3641
  %t3642 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3642
  %t3643 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3643
  %t3644 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3644
  %t3645 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3645
  %t3646 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3646
  %t3647 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t3648 = call i64 @rt_vector_length(i64 %a0)
  %t3649 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3649)
  %t3650 = call fastcc i64 @"scheme.base:code:rng-start"(i64 %t3649, i64 1, i64 %t3647, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3651 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3651)
  %t3652 = call fastcc i64 @"scheme.base:code:rng-end"(i64 %t3651, i64 2, i64 %t3647, i64 %t3648, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3653 = load i64, ptr @.sym.slot.339
  %t3654 = icmp eq i64 %t3653, 0
  br i1 %t3654, label %intern1081, label %interned1082
intern1081:
  %t3655 = call i64 @rt_intern(ptr @.str.sym.338)
  store i64 %t3655, ptr @.sym.slot.339
  br label %interned1082
interned1082:
  %t3656 = phi i64 [ %t3653, %argok1080 ], [ %t3655, %intern1081 ]
  %t3657 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3657)
  %t3658 = call fastcc i64 @"scheme.base:code:rng-check"(i64 %t3657, i64 4, i64 %t3656, i64 %t3650, i64 %t3652, i64 %t3648, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3659 = ptrtoint ptr @.str.obj.341 to i64
  %t3660 = or i64 %t3659, 7
  %t3661 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t3661)
  %t3662 = call fastcc i64 @"scheme.base:code:mut-check"(i64 %t3661, i64 4, i64 %t3660, i64 %a0, i64 %t3650, i64 %t3652, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3663 = call ptr @rt_alloc_words(i64 5)
  %t3664 = ptrtoint ptr %t3663 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_920" to i64), ptr %t3663
  %t3665 = or i64 %t3664, 4
  %t3666 = getelementptr i64, ptr %t3663, i64 1
  store i64 %t3652, ptr %t3666
  %t3667 = getelementptr i64, ptr %t3663, i64 2
  store i64 %a0, ptr %t3667
  %t3668 = getelementptr i64, ptr %t3663, i64 3
  store i64 %a1, ptr %t3668
  %t3669 = getelementptr i64, ptr %t3663, i64 4
  store i64 %t3665, ptr %t3669
  %t3670 = musttail call fastcc i64 @"scheme.base:code_920"(i64 %t3665, i64 1, i64 %t3650, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3670
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3671 = call i64 @rt_vector_length(i64 %a0)
  %t3672 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3672)
  %t3673 = call fastcc i64 @"scheme.base:code:rng-start"(i64 %t3672, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3674 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3674)
  %t3675 = call fastcc i64 @"scheme.base:code:rng-end"(i64 %t3674, i64 2, i64 2, i64 %t3671, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3676 = load i64, ptr @.sym.slot.339
  %t3677 = icmp eq i64 %t3676, 0
  br i1 %t3677, label %intern1083, label %interned1084
intern1083:
  %t3678 = call i64 @rt_intern(ptr @.str.sym.338)
  store i64 %t3678, ptr @.sym.slot.339
  br label %interned1084
interned1084:
  %t3679 = phi i64 [ %t3676, %entry ], [ %t3678, %intern1083 ]
  %t3680 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3680)
  %t3681 = call fastcc i64 @"scheme.base:code:rng-check"(i64 %t3680, i64 4, i64 %t3679, i64 %t3673, i64 %t3675, i64 %t3671, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3682 = ptrtoint ptr @.str.obj.341 to i64
  %t3683 = or i64 %t3682, 7
  %t3684 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t3684)
  %t3685 = call fastcc i64 @"scheme.base:code:mut-check"(i64 %t3684, i64 4, i64 %t3683, i64 %a0, i64 %t3673, i64 %t3675, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3686 = call ptr @rt_alloc_words(i64 5)
  %t3687 = ptrtoint ptr %t3686 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_920" to i64), ptr %t3686
  %t3688 = or i64 %t3687, 4
  %t3689 = getelementptr i64, ptr %t3686, i64 1
  store i64 %t3675, ptr %t3689
  %t3690 = getelementptr i64, ptr %t3686, i64 2
  store i64 %a0, ptr %t3690
  %t3691 = getelementptr i64, ptr %t3686, i64 3
  store i64 %a1, ptr %t3691
  %t3692 = getelementptr i64, ptr %t3686, i64 4
  store i64 %t3688, ptr %t3692
  %t3693 = musttail call fastcc i64 @"scheme.base:code_920"(i64 %t3688, i64 1, i64 %t3673, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3693
}

define fastcc i64 @"scheme.base:code_940"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3697 = icmp eq i64 %argc, 1
  br i1 %t3697, label %argok1086, label %arityerr1085
arityerr1085:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.343)
  unreachable
argok1086:
  %t3698 = or i64 %a0, 0
  %t3699 = and i64 %t3698, 7
  %t3700 = icmp eq i64 %t3699, 0
  br i1 %t3700, label %fixfast1087, label %fixslow1088
fixfast1087:
  %t3701 = icmp slt i64 %a0, 0
  %t3702 = select i1 %t3701, i64 257, i64 1
  br label %fixmerge1089
fixslow1088:
  %t3703 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1089
fixmerge1089:
  %t3704 = phi i64 [ %t3702, %fixfast1087 ], [ %t3703, %fixslow1088 ]
  %t3705 = icmp ne i64 %t3704, 1
  br i1 %t3705, label %then1090, label %else1091
then1090:
  %t3706 = load i64, ptr @"emit.internal:void"
  %t3707 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t3706, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3707
else1091:
  %t3708 = and i64 %self, -8
  %t3709 = inttoptr i64 %t3708 to ptr
  %t3710 = getelementptr i64, ptr %t3709, i64 1
  %t3711 = load i64, ptr %t3710
  %t3712 = and i64 %self, -8
  %t3713 = inttoptr i64 %t3712 to ptr
  %t3714 = getelementptr i64, ptr %t3713, i64 2
  %t3715 = load i64, ptr %t3714
  %t3716 = or i64 %t3715, %a0
  %t3717 = and i64 %t3716, 7
  %t3718 = icmp eq i64 %t3717, 0
  br i1 %t3718, label %fixfast1092, label %fixslow1093
fixfast1092:
  %t3719 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3715, i64 %a0)
  %t3720 = extractvalue {i64, i1} %t3719, 0
  %t3721 = extractvalue {i64, i1} %t3719, 1
  br i1 %t3721, label %fixslow1093, label %fixmerge1094
fixslow1093:
  %t3722 = call i64 @rt_add(i64 %t3715, i64 %a0)
  br label %fixmerge1094
fixmerge1094:
  %t3723 = phi i64 [ %t3720, %fixfast1092 ], [ %t3722, %fixslow1093 ]
  %t3724 = and i64 %self, -8
  %t3725 = inttoptr i64 %t3724 to ptr
  %t3726 = getelementptr i64, ptr %t3725, i64 3
  %t3727 = load i64, ptr %t3726
  %t3728 = and i64 %self, -8
  %t3729 = inttoptr i64 %t3728 to ptr
  %t3730 = getelementptr i64, ptr %t3729, i64 4
  %t3731 = load i64, ptr %t3730
  %t3732 = or i64 %t3731, %a0
  %t3733 = and i64 %t3732, 7
  %t3734 = icmp eq i64 %t3733, 0
  br i1 %t3734, label %fixfast1095, label %fixslow1096
fixfast1095:
  %t3735 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3731, i64 %a0)
  %t3736 = extractvalue {i64, i1} %t3735, 0
  %t3737 = extractvalue {i64, i1} %t3735, 1
  br i1 %t3737, label %fixslow1096, label %fixmerge1097
fixslow1096:
  %t3738 = call i64 @rt_add(i64 %t3731, i64 %a0)
  br label %fixmerge1097
fixmerge1097:
  %t3739 = phi i64 [ %t3736, %fixfast1095 ], [ %t3738, %fixslow1096 ]
  %t3740 = call i64 @rt_vector_ref(i64 %t3727, i64 %t3739)
  %t3741 = call i64 @rt_vector_set(i64 %t3711, i64 %t3723, i64 %t3740)
  %t3742 = or i64 %a0, 8
  %t3743 = and i64 %t3742, 7
  %t3744 = icmp eq i64 %t3743, 0
  br i1 %t3744, label %fixfast1098, label %fixslow1099
fixfast1098:
  %t3745 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t3746 = extractvalue {i64, i1} %t3745, 0
  %t3747 = extractvalue {i64, i1} %t3745, 1
  br i1 %t3747, label %fixslow1099, label %fixmerge1100
fixslow1099:
  %t3748 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1100
fixmerge1100:
  %t3749 = phi i64 [ %t3746, %fixfast1098 ], [ %t3748, %fixslow1099 ]
  %t3750 = musttail call fastcc i64 @"scheme.base:code_940"(i64 %self, i64 1, i64 %t3749, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3750
}

define fastcc i64 @"scheme.base:code_942"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3751 = icmp eq i64 %argc, 1
  br i1 %t3751, label %argok1102, label %arityerr1101
arityerr1101:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.345)
  unreachable
argok1102:
  %t3752 = and i64 %self, -8
  %t3753 = inttoptr i64 %t3752 to ptr
  %t3754 = getelementptr i64, ptr %t3753, i64 1
  %t3755 = load i64, ptr %t3754
  %t3756 = and i64 %self, -8
  %t3757 = inttoptr i64 %t3756 to ptr
  %t3758 = getelementptr i64, ptr %t3757, i64 2
  %t3759 = load i64, ptr %t3758
  %t3760 = or i64 %t3755, %t3759
  %t3761 = and i64 %t3760, 7
  %t3762 = icmp eq i64 %t3761, 0
  br i1 %t3762, label %fixfast1103, label %fixslow1104
fixfast1103:
  %t3763 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3755, i64 %t3759)
  %t3764 = extractvalue {i64, i1} %t3763, 0
  %t3765 = extractvalue {i64, i1} %t3763, 1
  br i1 %t3765, label %fixslow1104, label %fixmerge1105
fixslow1104:
  %t3766 = call i64 @rt_sub(i64 %t3755, i64 %t3759)
  br label %fixmerge1105
fixmerge1105:
  %t3767 = phi i64 [ %t3764, %fixfast1103 ], [ %t3766, %fixslow1104 ]
  %t3768 = or i64 %a0, %t3767
  %t3769 = and i64 %t3768, 7
  %t3770 = icmp eq i64 %t3769, 0
  br i1 %t3770, label %fixfast1106, label %fixslow1107
fixfast1106:
  %t3771 = icmp eq i64 %a0, %t3767
  %t3772 = select i1 %t3771, i64 257, i64 1
  br label %fixmerge1108
fixslow1107:
  %t3773 = call i64 @rt_num_eq(i64 %a0, i64 %t3767)
  br label %fixmerge1108
fixmerge1108:
  %t3774 = phi i64 [ %t3772, %fixfast1106 ], [ %t3773, %fixslow1107 ]
  %t3775 = icmp ne i64 %t3774, 1
  br i1 %t3775, label %then1109, label %else1110
then1109:
  %t3776 = load i64, ptr @"emit.internal:void"
  %t3777 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t3776, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3777
else1110:
  %t3778 = and i64 %self, -8
  %t3779 = inttoptr i64 %t3778 to ptr
  %t3780 = getelementptr i64, ptr %t3779, i64 3
  %t3781 = load i64, ptr %t3780
  %t3782 = and i64 %self, -8
  %t3783 = inttoptr i64 %t3782 to ptr
  %t3784 = getelementptr i64, ptr %t3783, i64 4
  %t3785 = load i64, ptr %t3784
  %t3786 = or i64 %t3785, %a0
  %t3787 = and i64 %t3786, 7
  %t3788 = icmp eq i64 %t3787, 0
  br i1 %t3788, label %fixfast1111, label %fixslow1112
fixfast1111:
  %t3789 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3785, i64 %a0)
  %t3790 = extractvalue {i64, i1} %t3789, 0
  %t3791 = extractvalue {i64, i1} %t3789, 1
  br i1 %t3791, label %fixslow1112, label %fixmerge1113
fixslow1112:
  %t3792 = call i64 @rt_add(i64 %t3785, i64 %a0)
  br label %fixmerge1113
fixmerge1113:
  %t3793 = phi i64 [ %t3790, %fixfast1111 ], [ %t3792, %fixslow1112 ]
  %t3794 = and i64 %self, -8
  %t3795 = inttoptr i64 %t3794 to ptr
  %t3796 = getelementptr i64, ptr %t3795, i64 5
  %t3797 = load i64, ptr %t3796
  %t3798 = and i64 %self, -8
  %t3799 = inttoptr i64 %t3798 to ptr
  %t3800 = getelementptr i64, ptr %t3799, i64 2
  %t3801 = load i64, ptr %t3800
  %t3802 = or i64 %t3801, %a0
  %t3803 = and i64 %t3802, 7
  %t3804 = icmp eq i64 %t3803, 0
  br i1 %t3804, label %fixfast1114, label %fixslow1115
fixfast1114:
  %t3805 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3801, i64 %a0)
  %t3806 = extractvalue {i64, i1} %t3805, 0
  %t3807 = extractvalue {i64, i1} %t3805, 1
  br i1 %t3807, label %fixslow1115, label %fixmerge1116
fixslow1115:
  %t3808 = call i64 @rt_add(i64 %t3801, i64 %a0)
  br label %fixmerge1116
fixmerge1116:
  %t3809 = phi i64 [ %t3806, %fixfast1114 ], [ %t3808, %fixslow1115 ]
  %t3810 = call i64 @rt_vector_ref(i64 %t3797, i64 %t3809)
  %t3811 = call i64 @rt_vector_set(i64 %t3781, i64 %t3793, i64 %t3810)
  %t3812 = or i64 %a0, 8
  %t3813 = and i64 %t3812, 7
  %t3814 = icmp eq i64 %t3813, 0
  br i1 %t3814, label %fixfast1117, label %fixslow1118
fixfast1117:
  %t3815 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3816 = extractvalue {i64, i1} %t3815, 0
  %t3817 = extractvalue {i64, i1} %t3815, 1
  br i1 %t3817, label %fixslow1118, label %fixmerge1119
fixslow1118:
  %t3818 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1119
fixmerge1119:
  %t3819 = phi i64 [ %t3816, %fixfast1117 ], [ %t3818, %fixslow1118 ]
  %t3820 = musttail call fastcc i64 @"scheme.base:code_942"(i64 %self, i64 1, i64 %t3819, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3820
}

define fastcc i64 @"scheme.base:code:vector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t3821 = icmp sge i64 %argc, 3
  br i1 %t3821, label %argok1121, label %arityerr1120
arityerr1120:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.347)
  unreachable
argok1121:
  %t3822 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t3822
  %t3823 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t3823
  %t3824 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t3824
  %t3825 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t3825
  %t3826 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t3826
  %t3827 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t3827
  %t3828 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t3828
  %t3829 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t3829
  %t3830 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %restspill, ptr %overflow)
  %t3831 = call i64 @rt_vector_length(i64 %a2)
  %t3832 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3832)
  %t3833 = call fastcc i64 @"scheme.base:code:rng-start"(i64 %t3832, i64 1, i64 %t3830, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3834 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3834)
  %t3835 = call fastcc i64 @"scheme.base:code:rng-end"(i64 %t3834, i64 2, i64 %t3830, i64 %t3831, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3836 = load i64, ptr @.sym.slot.349
  %t3837 = icmp eq i64 %t3836, 0
  br i1 %t3837, label %intern1122, label %interned1123
intern1122:
  %t3838 = call i64 @rt_intern(ptr @.str.sym.348)
  store i64 %t3838, ptr @.sym.slot.349
  br label %interned1123
interned1123:
  %t3839 = phi i64 [ %t3836, %argok1121 ], [ %t3838, %intern1122 ]
  %t3840 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3840)
  %t3841 = call fastcc i64 @"scheme.base:code:rng-check"(i64 %t3840, i64 4, i64 %t3839, i64 %t3833, i64 %t3835, i64 %t3831, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3842 = load i64, ptr @.sym.slot.349
  %t3843 = icmp eq i64 %t3842, 0
  br i1 %t3843, label %intern1124, label %interned1125
intern1124:
  %t3844 = call i64 @rt_intern(ptr @.str.sym.348)
  store i64 %t3844, ptr @.sym.slot.349
  br label %interned1125
interned1125:
  %t3845 = phi i64 [ %t3842, %interned1123 ], [ %t3844, %intern1124 ]
  %t3846 = or i64 %t3835, %t3833
  %t3847 = and i64 %t3846, 7
  %t3848 = icmp eq i64 %t3847, 0
  br i1 %t3848, label %fixfast1126, label %fixslow1127
fixfast1126:
  %t3849 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3835, i64 %t3833)
  %t3850 = extractvalue {i64, i1} %t3849, 0
  %t3851 = extractvalue {i64, i1} %t3849, 1
  br i1 %t3851, label %fixslow1127, label %fixmerge1128
fixslow1127:
  %t3852 = call i64 @rt_sub(i64 %t3835, i64 %t3833)
  br label %fixmerge1128
fixmerge1128:
  %t3853 = phi i64 [ %t3850, %fixfast1126 ], [ %t3852, %fixslow1127 ]
  %t3854 = or i64 %a1, %t3853
  %t3855 = and i64 %t3854, 7
  %t3856 = icmp eq i64 %t3855, 0
  br i1 %t3856, label %fixfast1129, label %fixslow1130
fixfast1129:
  %t3857 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t3853)
  %t3858 = extractvalue {i64, i1} %t3857, 0
  %t3859 = extractvalue {i64, i1} %t3857, 1
  br i1 %t3859, label %fixslow1130, label %fixmerge1131
fixslow1130:
  %t3860 = call i64 @rt_add(i64 %a1, i64 %t3853)
  br label %fixmerge1131
fixmerge1131:
  %t3861 = phi i64 [ %t3858, %fixfast1129 ], [ %t3860, %fixslow1130 ]
  %t3862 = call i64 @rt_vector_length(i64 %a0)
  %t3863 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3863)
  %t3864 = call fastcc i64 @"scheme.base:code:rng-check"(i64 %t3863, i64 4, i64 %t3845, i64 %a1, i64 %t3861, i64 %t3862, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3865 = ptrtoint ptr @.str.obj.351 to i64
  %t3866 = or i64 %t3865, 7
  %t3867 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t3867)
  %t3868 = call fastcc i64 @"scheme.base:code:mut-check"(i64 %t3867, i64 4, i64 %t3866, i64 %a0, i64 %t3833, i64 %t3835, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3869 = or i64 %t3833, %a1
  %t3870 = and i64 %t3869, 7
  %t3871 = icmp eq i64 %t3870, 0
  br i1 %t3871, label %fixfast1132, label %fixslow1133
fixfast1132:
  %t3872 = icmp slt i64 %t3833, %a1
  %t3873 = select i1 %t3872, i64 257, i64 1
  br label %fixmerge1134
fixslow1133:
  %t3874 = call i64 @rt_lt(i64 %t3833, i64 %a1)
  br label %fixmerge1134
fixmerge1134:
  %t3875 = phi i64 [ %t3873, %fixfast1132 ], [ %t3874, %fixslow1133 ]
  %t3876 = icmp ne i64 %t3875, 1
  br i1 %t3876, label %then1135, label %else1136
then1135:
  %t3877 = call ptr @rt_alloc_words(i64 6)
  %t3878 = ptrtoint ptr %t3877 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_940" to i64), ptr %t3877
  %t3879 = or i64 %t3878, 4
  %t3880 = getelementptr i64, ptr %t3877, i64 1
  store i64 %a0, ptr %t3880
  %t3881 = getelementptr i64, ptr %t3877, i64 2
  store i64 %a1, ptr %t3881
  %t3882 = getelementptr i64, ptr %t3877, i64 3
  store i64 %a2, ptr %t3882
  %t3883 = getelementptr i64, ptr %t3877, i64 4
  store i64 %t3833, ptr %t3883
  %t3884 = getelementptr i64, ptr %t3877, i64 5
  store i64 %t3879, ptr %t3884
  %t3885 = or i64 %t3835, %t3833
  %t3886 = and i64 %t3885, 7
  %t3887 = icmp eq i64 %t3886, 0
  br i1 %t3887, label %fixfast1137, label %fixslow1138
fixfast1137:
  %t3888 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3835, i64 %t3833)
  %t3889 = extractvalue {i64, i1} %t3888, 0
  %t3890 = extractvalue {i64, i1} %t3888, 1
  br i1 %t3890, label %fixslow1138, label %fixmerge1139
fixslow1138:
  %t3891 = call i64 @rt_sub(i64 %t3835, i64 %t3833)
  br label %fixmerge1139
fixmerge1139:
  %t3892 = phi i64 [ %t3889, %fixfast1137 ], [ %t3891, %fixslow1138 ]
  %t3893 = or i64 %t3892, 8
  %t3894 = and i64 %t3893, 7
  %t3895 = icmp eq i64 %t3894, 0
  br i1 %t3895, label %fixfast1140, label %fixslow1141
fixfast1140:
  %t3896 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3892, i64 8)
  %t3897 = extractvalue {i64, i1} %t3896, 0
  %t3898 = extractvalue {i64, i1} %t3896, 1
  br i1 %t3898, label %fixslow1141, label %fixmerge1142
fixslow1141:
  %t3899 = call i64 @rt_sub(i64 %t3892, i64 8)
  br label %fixmerge1142
fixmerge1142:
  %t3900 = phi i64 [ %t3897, %fixfast1140 ], [ %t3899, %fixslow1141 ]
  %t3901 = musttail call fastcc i64 @"scheme.base:code_940"(i64 %t3879, i64 1, i64 %t3900, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3901
else1136:
  %t3902 = call ptr @rt_alloc_words(i64 7)
  %t3903 = ptrtoint ptr %t3902 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_942" to i64), ptr %t3902
  %t3904 = or i64 %t3903, 4
  %t3905 = getelementptr i64, ptr %t3902, i64 1
  store i64 %t3835, ptr %t3905
  %t3906 = getelementptr i64, ptr %t3902, i64 2
  store i64 %t3833, ptr %t3906
  %t3907 = getelementptr i64, ptr %t3902, i64 3
  store i64 %a0, ptr %t3907
  %t3908 = getelementptr i64, ptr %t3902, i64 4
  store i64 %a1, ptr %t3908
  %t3909 = getelementptr i64, ptr %t3902, i64 5
  store i64 %a2, ptr %t3909
  %t3910 = getelementptr i64, ptr %t3902, i64 6
  store i64 %t3904, ptr %t3910
  %t3911 = musttail call fastcc i64 @"scheme.base:code_942"(i64 %t3904, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3911
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3912 = call i64 @rt_vector_length(i64 %a2)
  %t3913 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3913)
  %t3914 = call fastcc i64 @"scheme.base:code:rng-start"(i64 %t3913, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3915 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3915)
  %t3916 = call fastcc i64 @"scheme.base:code:rng-end"(i64 %t3915, i64 2, i64 2, i64 %t3912, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3917 = load i64, ptr @.sym.slot.349
  %t3918 = icmp eq i64 %t3917, 0
  br i1 %t3918, label %intern1143, label %interned1144
intern1143:
  %t3919 = call i64 @rt_intern(ptr @.str.sym.348)
  store i64 %t3919, ptr @.sym.slot.349
  br label %interned1144
interned1144:
  %t3920 = phi i64 [ %t3917, %entry ], [ %t3919, %intern1143 ]
  %t3921 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3921)
  %t3922 = call fastcc i64 @"scheme.base:code:rng-check"(i64 %t3921, i64 4, i64 %t3920, i64 %t3914, i64 %t3916, i64 %t3912, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3923 = load i64, ptr @.sym.slot.349
  %t3924 = icmp eq i64 %t3923, 0
  br i1 %t3924, label %intern1145, label %interned1146
intern1145:
  %t3925 = call i64 @rt_intern(ptr @.str.sym.348)
  store i64 %t3925, ptr @.sym.slot.349
  br label %interned1146
interned1146:
  %t3926 = phi i64 [ %t3923, %interned1144 ], [ %t3925, %intern1145 ]
  %t3927 = or i64 %t3916, %t3914
  %t3928 = and i64 %t3927, 7
  %t3929 = icmp eq i64 %t3928, 0
  br i1 %t3929, label %fixfast1147, label %fixslow1148
fixfast1147:
  %t3930 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3916, i64 %t3914)
  %t3931 = extractvalue {i64, i1} %t3930, 0
  %t3932 = extractvalue {i64, i1} %t3930, 1
  br i1 %t3932, label %fixslow1148, label %fixmerge1149
fixslow1148:
  %t3933 = call i64 @rt_sub(i64 %t3916, i64 %t3914)
  br label %fixmerge1149
fixmerge1149:
  %t3934 = phi i64 [ %t3931, %fixfast1147 ], [ %t3933, %fixslow1148 ]
  %t3935 = or i64 %a1, %t3934
  %t3936 = and i64 %t3935, 7
  %t3937 = icmp eq i64 %t3936, 0
  br i1 %t3937, label %fixfast1150, label %fixslow1151
fixfast1150:
  %t3938 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t3934)
  %t3939 = extractvalue {i64, i1} %t3938, 0
  %t3940 = extractvalue {i64, i1} %t3938, 1
  br i1 %t3940, label %fixslow1151, label %fixmerge1152
fixslow1151:
  %t3941 = call i64 @rt_add(i64 %a1, i64 %t3934)
  br label %fixmerge1152
fixmerge1152:
  %t3942 = phi i64 [ %t3939, %fixfast1150 ], [ %t3941, %fixslow1151 ]
  %t3943 = call i64 @rt_vector_length(i64 %a0)
  %t3944 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3944)
  %t3945 = call fastcc i64 @"scheme.base:code:rng-check"(i64 %t3944, i64 4, i64 %t3926, i64 %a1, i64 %t3942, i64 %t3943, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3946 = ptrtoint ptr @.str.obj.351 to i64
  %t3947 = or i64 %t3946, 7
  %t3948 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t3948)
  %t3949 = call fastcc i64 @"scheme.base:code:mut-check"(i64 %t3948, i64 4, i64 %t3947, i64 %a0, i64 %t3914, i64 %t3916, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3950 = or i64 %t3914, %a1
  %t3951 = and i64 %t3950, 7
  %t3952 = icmp eq i64 %t3951, 0
  br i1 %t3952, label %fixfast1153, label %fixslow1154
fixfast1153:
  %t3953 = icmp slt i64 %t3914, %a1
  %t3954 = select i1 %t3953, i64 257, i64 1
  br label %fixmerge1155
fixslow1154:
  %t3955 = call i64 @rt_lt(i64 %t3914, i64 %a1)
  br label %fixmerge1155
fixmerge1155:
  %t3956 = phi i64 [ %t3954, %fixfast1153 ], [ %t3955, %fixslow1154 ]
  %t3957 = icmp ne i64 %t3956, 1
  br i1 %t3957, label %then1156, label %else1157
then1156:
  %t3958 = call ptr @rt_alloc_words(i64 6)
  %t3959 = ptrtoint ptr %t3958 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_940" to i64), ptr %t3958
  %t3960 = or i64 %t3959, 4
  %t3961 = getelementptr i64, ptr %t3958, i64 1
  store i64 %a0, ptr %t3961
  %t3962 = getelementptr i64, ptr %t3958, i64 2
  store i64 %a1, ptr %t3962
  %t3963 = getelementptr i64, ptr %t3958, i64 3
  store i64 %a2, ptr %t3963
  %t3964 = getelementptr i64, ptr %t3958, i64 4
  store i64 %t3914, ptr %t3964
  %t3965 = getelementptr i64, ptr %t3958, i64 5
  store i64 %t3960, ptr %t3965
  %t3966 = or i64 %t3916, %t3914
  %t3967 = and i64 %t3966, 7
  %t3968 = icmp eq i64 %t3967, 0
  br i1 %t3968, label %fixfast1158, label %fixslow1159
fixfast1158:
  %t3969 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3916, i64 %t3914)
  %t3970 = extractvalue {i64, i1} %t3969, 0
  %t3971 = extractvalue {i64, i1} %t3969, 1
  br i1 %t3971, label %fixslow1159, label %fixmerge1160
fixslow1159:
  %t3972 = call i64 @rt_sub(i64 %t3916, i64 %t3914)
  br label %fixmerge1160
fixmerge1160:
  %t3973 = phi i64 [ %t3970, %fixfast1158 ], [ %t3972, %fixslow1159 ]
  %t3974 = or i64 %t3973, 8
  %t3975 = and i64 %t3974, 7
  %t3976 = icmp eq i64 %t3975, 0
  br i1 %t3976, label %fixfast1161, label %fixslow1162
fixfast1161:
  %t3977 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3973, i64 8)
  %t3978 = extractvalue {i64, i1} %t3977, 0
  %t3979 = extractvalue {i64, i1} %t3977, 1
  br i1 %t3979, label %fixslow1162, label %fixmerge1163
fixslow1162:
  %t3980 = call i64 @rt_sub(i64 %t3973, i64 8)
  br label %fixmerge1163
fixmerge1163:
  %t3981 = phi i64 [ %t3978, %fixfast1161 ], [ %t3980, %fixslow1162 ]
  %t3982 = musttail call fastcc i64 @"scheme.base:code_940"(i64 %t3960, i64 1, i64 %t3981, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3982
else1157:
  %t3983 = call ptr @rt_alloc_words(i64 7)
  %t3984 = ptrtoint ptr %t3983 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_942" to i64), ptr %t3983
  %t3985 = or i64 %t3984, 4
  %t3986 = getelementptr i64, ptr %t3983, i64 1
  store i64 %t3916, ptr %t3986
  %t3987 = getelementptr i64, ptr %t3983, i64 2
  store i64 %t3914, ptr %t3987
  %t3988 = getelementptr i64, ptr %t3983, i64 3
  store i64 %a0, ptr %t3988
  %t3989 = getelementptr i64, ptr %t3983, i64 4
  store i64 %a1, ptr %t3989
  %t3990 = getelementptr i64, ptr %t3983, i64 5
  store i64 %a2, ptr %t3990
  %t3991 = getelementptr i64, ptr %t3983, i64 6
  store i64 %t3985, ptr %t3991
  %t3992 = musttail call fastcc i64 @"scheme.base:code_942"(i64 %t3985, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3992
}

define fastcc i64 @"scheme.base:code_961"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3996 = icmp eq i64 %argc, 1
  br i1 %t3996, label %argok1165, label %arityerr1164
arityerr1164:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.353)
  unreachable
argok1165:
  %t3997 = and i64 %self, -8
  %t3998 = inttoptr i64 %t3997 to ptr
  %t3999 = getelementptr i64, ptr %t3998, i64 1
  %t4000 = load i64, ptr %t3999
  %t4001 = or i64 %a0, %t4000
  %t4002 = and i64 %t4001, 7
  %t4003 = icmp eq i64 %t4002, 0
  br i1 %t4003, label %fixfast1166, label %fixslow1167
fixfast1166:
  %t4004 = icmp eq i64 %a0, %t4000
  %t4005 = select i1 %t4004, i64 257, i64 1
  br label %fixmerge1168
fixslow1167:
  %t4006 = call i64 @rt_num_eq(i64 %a0, i64 %t4000)
  br label %fixmerge1168
fixmerge1168:
  %t4007 = phi i64 [ %t4005, %fixfast1166 ], [ %t4006, %fixslow1167 ]
  %t4008 = icmp ne i64 %t4007, 1
  br i1 %t4008, label %then1169, label %else1170
then1169:
  %t4009 = and i64 %self, -8
  %t4010 = inttoptr i64 %t4009 to ptr
  %t4011 = getelementptr i64, ptr %t4010, i64 2
  %t4012 = load i64, ptr %t4011
  ret i64 %t4012
else1170:
  %t4013 = and i64 %self, -8
  %t4014 = inttoptr i64 %t4013 to ptr
  %t4015 = getelementptr i64, ptr %t4014, i64 2
  %t4016 = load i64, ptr %t4015
  %t4017 = and i64 %self, -8
  %t4018 = inttoptr i64 %t4017 to ptr
  %t4019 = getelementptr i64, ptr %t4018, i64 4
  %t4020 = load i64, ptr %t4019
  %t4021 = call i64 @rt_vector_ref(i64 %t4020, i64 %a0)
  %t4022 = and i64 %self, -8
  %t4023 = inttoptr i64 %t4022 to ptr
  %t4024 = getelementptr i64, ptr %t4023, i64 3
  %t4025 = load i64, ptr %t4024
  call void @rt_check_callable(i64 %t4025)
  %t4026 = and i64 %t4025, -8
  %t4027 = inttoptr i64 %t4026 to ptr
  %t4028 = load i64, ptr %t4027
  %t4029 = inttoptr i64 %t4028 to ptr
  %t4030 = call fastcc i64%t4029(i64 %t4025, i64 1, i64 %t4021, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4031 = call i64 @rt_vector_set(i64 %t4016, i64 %a0, i64 %t4030)
  %t4032 = or i64 %a0, 8
  %t4033 = and i64 %t4032, 7
  %t4034 = icmp eq i64 %t4033, 0
  br i1 %t4034, label %fixfast1171, label %fixslow1172
fixfast1171:
  %t4035 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4036 = extractvalue {i64, i1} %t4035, 0
  %t4037 = extractvalue {i64, i1} %t4035, 1
  br i1 %t4037, label %fixslow1172, label %fixmerge1173
fixslow1172:
  %t4038 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1173
fixmerge1173:
  %t4039 = phi i64 [ %t4036, %fixfast1171 ], [ %t4038, %fixslow1172 ]
  %t4040 = musttail call fastcc i64 @"scheme.base:code_961"(i64 %self, i64 1, i64 %t4039, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4040
}

define fastcc i64 @"scheme.base:code_963"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4041 = icmp eq i64 %argc, 1
  br i1 %t4041, label %argok1175, label %arityerr1174
arityerr1174:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.355)
  unreachable
argok1175:
  %t4042 = and i64 %self, -8
  %t4043 = inttoptr i64 %t4042 to ptr
  %t4044 = getelementptr i64, ptr %t4043, i64 1
  %t4045 = load i64, ptr %t4044
  %t4046 = or i64 %a0, %t4045
  %t4047 = and i64 %t4046, 7
  %t4048 = icmp eq i64 %t4047, 0
  br i1 %t4048, label %fixfast1176, label %fixslow1177
fixfast1176:
  %t4049 = icmp eq i64 %a0, %t4045
  %t4050 = select i1 %t4049, i64 257, i64 1
  br label %fixmerge1178
fixslow1177:
  %t4051 = call i64 @rt_num_eq(i64 %a0, i64 %t4045)
  br label %fixmerge1178
fixmerge1178:
  %t4052 = phi i64 [ %t4050, %fixfast1176 ], [ %t4051, %fixslow1177 ]
  %t4053 = icmp ne i64 %t4052, 1
  br i1 %t4053, label %then1179, label %else1180
then1179:
  %t4054 = and i64 %self, -8
  %t4055 = inttoptr i64 %t4054 to ptr
  %t4056 = getelementptr i64, ptr %t4055, i64 2
  %t4057 = load i64, ptr %t4056
  ret i64 %t4057
else1180:
  %t4058 = and i64 %self, -8
  %t4059 = inttoptr i64 %t4058 to ptr
  %t4060 = getelementptr i64, ptr %t4059, i64 2
  %t4061 = load i64, ptr %t4060
  %t4062 = and i64 %self, -8
  %t4063 = inttoptr i64 %t4062 to ptr
  %t4064 = getelementptr i64, ptr %t4063, i64 4
  %t4065 = load i64, ptr %t4064
  %t4066 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4066)
  %t4067 = call fastcc i64 @"scheme.base:code:vec-nth"(i64 %t4066, i64 2, i64 %t4065, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4068 = and i64 %self, -8
  %t4069 = inttoptr i64 %t4068 to ptr
  %t4070 = getelementptr i64, ptr %t4069, i64 3
  %t4071 = load i64, ptr %t4070
  call void @rt_check_callable(i64 %t4071)
  %t4072 = and i64 %t4071, -8
  %t4073 = inttoptr i64 %t4072 to ptr
  %t4074 = load i64, ptr %t4073
  %t4075 = inttoptr i64 %t4074 to ptr
  %t4076 = call i64 @rt_list_length(i64 %t4067)
  %t4077 = add i64 0, %t4076
  %t4078 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t4067, i64 8)
  %t4090 = getelementptr i64, ptr %t4078, i64 0
  %t4082 = load i64, ptr %t4090
  %t4091 = getelementptr i64, ptr %t4078, i64 1
  %t4083 = load i64, ptr %t4091
  %t4092 = getelementptr i64, ptr %t4078, i64 2
  %t4084 = load i64, ptr %t4092
  %t4093 = getelementptr i64, ptr %t4078, i64 3
  %t4085 = load i64, ptr %t4093
  %t4094 = getelementptr i64, ptr %t4078, i64 4
  %t4086 = load i64, ptr %t4094
  %t4095 = getelementptr i64, ptr %t4078, i64 5
  %t4087 = load i64, ptr %t4095
  %t4096 = getelementptr i64, ptr %t4078, i64 6
  %t4088 = load i64, ptr %t4096
  %t4097 = getelementptr i64, ptr %t4078, i64 7
  %t4089 = load i64, ptr %t4097
  %t4079 = icmp sgt i64 %t4077, 8
  %t4080 = getelementptr i64, ptr %t4078, i64 8
  %t4081 = select i1 %t4079, ptr %t4080, ptr null
  %t4098 = call fastcc i64%t4075(i64 %t4071, i64 %t4077, i64 %t4082, i64 %t4083, i64 %t4084, i64 %t4085, i64 %t4086, i64 %t4087, i64 %t4088, i64 %t4089, ptr %t4081)
  %t4099 = call i64 @rt_vector_set(i64 %t4061, i64 %a0, i64 %t4098)
  %t4100 = or i64 %a0, 8
  %t4101 = and i64 %t4100, 7
  %t4102 = icmp eq i64 %t4101, 0
  br i1 %t4102, label %fixfast1181, label %fixslow1182
fixfast1181:
  %t4103 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4104 = extractvalue {i64, i1} %t4103, 0
  %t4105 = extractvalue {i64, i1} %t4103, 1
  br i1 %t4105, label %fixslow1182, label %fixmerge1183
fixslow1182:
  %t4106 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1183
fixmerge1183:
  %t4107 = phi i64 [ %t4104, %fixfast1181 ], [ %t4106, %fixslow1182 ]
  %t4108 = musttail call fastcc i64 @"scheme.base:code_963"(i64 %self, i64 1, i64 %t4107, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4108
}

define fastcc i64 @"scheme.base:code:vector-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4109 = icmp sge i64 %argc, 2
  br i1 %t4109, label %argok1185, label %arityerr1184
arityerr1184:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.357)
  unreachable
argok1185:
  %t4110 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4110
  %t4111 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4111
  %t4112 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4112
  %t4113 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4113
  %t4114 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4114
  %t4115 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4115
  %t4116 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4116
  %t4117 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4117
  %t4118 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t4119 = call i64 @rt_null_p(i64 %t4118)
  %t4120 = icmp ne i64 %t4119, 1
  br i1 %t4120, label %then1186, label %else1187
then1186:
  %t4121 = call i64 @rt_vector_length(i64 %a1)
  %t4122 = call i64 @rt_make_vector(i64 %t4121, i64 0)
  %t4123 = call ptr @rt_alloc_words(i64 6)
  %t4124 = ptrtoint ptr %t4123 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_961" to i64), ptr %t4123
  %t4125 = or i64 %t4124, 4
  %t4126 = getelementptr i64, ptr %t4123, i64 1
  store i64 %t4121, ptr %t4126
  %t4127 = getelementptr i64, ptr %t4123, i64 2
  store i64 %t4122, ptr %t4127
  %t4128 = getelementptr i64, ptr %t4123, i64 3
  store i64 %a0, ptr %t4128
  %t4129 = getelementptr i64, ptr %t4123, i64 4
  store i64 %a1, ptr %t4129
  %t4130 = getelementptr i64, ptr %t4123, i64 5
  store i64 %t4125, ptr %t4130
  %t4131 = musttail call fastcc i64 @"scheme.base:code_961"(i64 %t4125, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4131
else1187:
  %t4132 = call i64 @rt_cons(i64 %a1, i64 %t4118)
  %t4133 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4133)
  %t4134 = call fastcc i64 @"scheme.base:code:vec-min-len"(i64 %t4133, i64 1, i64 %t4132, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4135 = call i64 @rt_make_vector(i64 %t4134, i64 0)
  %t4136 = call ptr @rt_alloc_words(i64 6)
  %t4137 = ptrtoint ptr %t4136 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_963" to i64), ptr %t4136
  %t4138 = or i64 %t4137, 4
  %t4139 = getelementptr i64, ptr %t4136, i64 1
  store i64 %t4134, ptr %t4139
  %t4140 = getelementptr i64, ptr %t4136, i64 2
  store i64 %t4135, ptr %t4140
  %t4141 = getelementptr i64, ptr %t4136, i64 3
  store i64 %a0, ptr %t4141
  %t4142 = getelementptr i64, ptr %t4136, i64 4
  store i64 %t4132, ptr %t4142
  %t4143 = getelementptr i64, ptr %t4136, i64 5
  store i64 %t4138, ptr %t4143
  %t4144 = musttail call fastcc i64 @"scheme.base:code_963"(i64 %t4138, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4144
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4145 = call i64 @rt_null_p(i64 2)
  %t4146 = icmp ne i64 %t4145, 1
  br i1 %t4146, label %then1188, label %else1189
then1188:
  %t4147 = call i64 @rt_vector_length(i64 %a1)
  %t4148 = call i64 @rt_make_vector(i64 %t4147, i64 0)
  %t4149 = call ptr @rt_alloc_words(i64 6)
  %t4150 = ptrtoint ptr %t4149 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_961" to i64), ptr %t4149
  %t4151 = or i64 %t4150, 4
  %t4152 = getelementptr i64, ptr %t4149, i64 1
  store i64 %t4147, ptr %t4152
  %t4153 = getelementptr i64, ptr %t4149, i64 2
  store i64 %t4148, ptr %t4153
  %t4154 = getelementptr i64, ptr %t4149, i64 3
  store i64 %a0, ptr %t4154
  %t4155 = getelementptr i64, ptr %t4149, i64 4
  store i64 %a1, ptr %t4155
  %t4156 = getelementptr i64, ptr %t4149, i64 5
  store i64 %t4151, ptr %t4156
  %t4157 = musttail call fastcc i64 @"scheme.base:code_961"(i64 %t4151, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4157
else1189:
  %t4158 = call i64 @rt_cons(i64 %a1, i64 2)
  %t4159 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4159)
  %t4160 = call fastcc i64 @"scheme.base:code:vec-min-len"(i64 %t4159, i64 1, i64 %t4158, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4161 = call i64 @rt_make_vector(i64 %t4160, i64 0)
  %t4162 = call ptr @rt_alloc_words(i64 6)
  %t4163 = ptrtoint ptr %t4162 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_963" to i64), ptr %t4162
  %t4164 = or i64 %t4163, 4
  %t4165 = getelementptr i64, ptr %t4162, i64 1
  store i64 %t4160, ptr %t4165
  %t4166 = getelementptr i64, ptr %t4162, i64 2
  store i64 %t4161, ptr %t4166
  %t4167 = getelementptr i64, ptr %t4162, i64 3
  store i64 %a0, ptr %t4167
  %t4168 = getelementptr i64, ptr %t4162, i64 4
  store i64 %t4158, ptr %t4168
  %t4169 = getelementptr i64, ptr %t4162, i64 5
  store i64 %t4164, ptr %t4169
  %t4170 = musttail call fastcc i64 @"scheme.base:code_963"(i64 %t4164, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4170
}

define fastcc i64 @"scheme.base:code_980"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4174 = icmp eq i64 %argc, 1
  br i1 %t4174, label %argok1191, label %arityerr1190
arityerr1190:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.359)
  unreachable
argok1191:
  %t4175 = and i64 %self, -8
  %t4176 = inttoptr i64 %t4175 to ptr
  %t4177 = getelementptr i64, ptr %t4176, i64 1
  %t4178 = load i64, ptr %t4177
  %t4179 = or i64 %a0, %t4178
  %t4180 = and i64 %t4179, 7
  %t4181 = icmp eq i64 %t4180, 0
  br i1 %t4181, label %fixfast1192, label %fixslow1193
fixfast1192:
  %t4182 = icmp eq i64 %a0, %t4178
  %t4183 = select i1 %t4182, i64 257, i64 1
  br label %fixmerge1194
fixslow1193:
  %t4184 = call i64 @rt_num_eq(i64 %a0, i64 %t4178)
  br label %fixmerge1194
fixmerge1194:
  %t4185 = phi i64 [ %t4183, %fixfast1192 ], [ %t4184, %fixslow1193 ]
  %t4186 = icmp ne i64 %t4185, 1
  br i1 %t4186, label %then1195, label %else1196
then1195:
  %t4187 = load i64, ptr @"emit.internal:void"
  %t4188 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4187, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4188
else1196:
  %t4189 = and i64 %self, -8
  %t4190 = inttoptr i64 %t4189 to ptr
  %t4191 = getelementptr i64, ptr %t4190, i64 3
  %t4192 = load i64, ptr %t4191
  %t4193 = call i64 @rt_vector_ref(i64 %t4192, i64 %a0)
  %t4194 = and i64 %self, -8
  %t4195 = inttoptr i64 %t4194 to ptr
  %t4196 = getelementptr i64, ptr %t4195, i64 2
  %t4197 = load i64, ptr %t4196
  call void @rt_check_callable(i64 %t4197)
  %t4198 = and i64 %t4197, -8
  %t4199 = inttoptr i64 %t4198 to ptr
  %t4200 = load i64, ptr %t4199
  %t4201 = inttoptr i64 %t4200 to ptr
  %t4202 = call fastcc i64%t4201(i64 %t4197, i64 1, i64 %t4193, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4203 = or i64 %a0, 8
  %t4204 = and i64 %t4203, 7
  %t4205 = icmp eq i64 %t4204, 0
  br i1 %t4205, label %fixfast1197, label %fixslow1198
fixfast1197:
  %t4206 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4207 = extractvalue {i64, i1} %t4206, 0
  %t4208 = extractvalue {i64, i1} %t4206, 1
  br i1 %t4208, label %fixslow1198, label %fixmerge1199
fixslow1198:
  %t4209 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1199
fixmerge1199:
  %t4210 = phi i64 [ %t4207, %fixfast1197 ], [ %t4209, %fixslow1198 ]
  %t4211 = musttail call fastcc i64 @"scheme.base:code_980"(i64 %self, i64 1, i64 %t4210, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4211
}

define fastcc i64 @"scheme.base:code_982"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4212 = icmp eq i64 %argc, 1
  br i1 %t4212, label %argok1201, label %arityerr1200
arityerr1200:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.361)
  unreachable
argok1201:
  %t4213 = and i64 %self, -8
  %t4214 = inttoptr i64 %t4213 to ptr
  %t4215 = getelementptr i64, ptr %t4214, i64 1
  %t4216 = load i64, ptr %t4215
  %t4217 = or i64 %a0, %t4216
  %t4218 = and i64 %t4217, 7
  %t4219 = icmp eq i64 %t4218, 0
  br i1 %t4219, label %fixfast1202, label %fixslow1203
fixfast1202:
  %t4220 = icmp eq i64 %a0, %t4216
  %t4221 = select i1 %t4220, i64 257, i64 1
  br label %fixmerge1204
fixslow1203:
  %t4222 = call i64 @rt_num_eq(i64 %a0, i64 %t4216)
  br label %fixmerge1204
fixmerge1204:
  %t4223 = phi i64 [ %t4221, %fixfast1202 ], [ %t4222, %fixslow1203 ]
  %t4224 = icmp ne i64 %t4223, 1
  br i1 %t4224, label %then1205, label %else1206
then1205:
  %t4225 = load i64, ptr @"emit.internal:void"
  %t4226 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4225, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4226
else1206:
  %t4227 = and i64 %self, -8
  %t4228 = inttoptr i64 %t4227 to ptr
  %t4229 = getelementptr i64, ptr %t4228, i64 3
  %t4230 = load i64, ptr %t4229
  %t4231 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4231)
  %t4232 = call fastcc i64 @"scheme.base:code:vec-nth"(i64 %t4231, i64 2, i64 %t4230, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4233 = and i64 %self, -8
  %t4234 = inttoptr i64 %t4233 to ptr
  %t4235 = getelementptr i64, ptr %t4234, i64 2
  %t4236 = load i64, ptr %t4235
  call void @rt_check_callable(i64 %t4236)
  %t4237 = and i64 %t4236, -8
  %t4238 = inttoptr i64 %t4237 to ptr
  %t4239 = load i64, ptr %t4238
  %t4240 = inttoptr i64 %t4239 to ptr
  %t4241 = call i64 @rt_list_length(i64 %t4232)
  %t4242 = add i64 0, %t4241
  %t4243 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t4232, i64 8)
  %t4255 = getelementptr i64, ptr %t4243, i64 0
  %t4247 = load i64, ptr %t4255
  %t4256 = getelementptr i64, ptr %t4243, i64 1
  %t4248 = load i64, ptr %t4256
  %t4257 = getelementptr i64, ptr %t4243, i64 2
  %t4249 = load i64, ptr %t4257
  %t4258 = getelementptr i64, ptr %t4243, i64 3
  %t4250 = load i64, ptr %t4258
  %t4259 = getelementptr i64, ptr %t4243, i64 4
  %t4251 = load i64, ptr %t4259
  %t4260 = getelementptr i64, ptr %t4243, i64 5
  %t4252 = load i64, ptr %t4260
  %t4261 = getelementptr i64, ptr %t4243, i64 6
  %t4253 = load i64, ptr %t4261
  %t4262 = getelementptr i64, ptr %t4243, i64 7
  %t4254 = load i64, ptr %t4262
  %t4244 = icmp sgt i64 %t4242, 8
  %t4245 = getelementptr i64, ptr %t4243, i64 8
  %t4246 = select i1 %t4244, ptr %t4245, ptr null
  %t4263 = call fastcc i64%t4240(i64 %t4236, i64 %t4242, i64 %t4247, i64 %t4248, i64 %t4249, i64 %t4250, i64 %t4251, i64 %t4252, i64 %t4253, i64 %t4254, ptr %t4246)
  %t4264 = or i64 %a0, 8
  %t4265 = and i64 %t4264, 7
  %t4266 = icmp eq i64 %t4265, 0
  br i1 %t4266, label %fixfast1207, label %fixslow1208
fixfast1207:
  %t4267 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4268 = extractvalue {i64, i1} %t4267, 0
  %t4269 = extractvalue {i64, i1} %t4267, 1
  br i1 %t4269, label %fixslow1208, label %fixmerge1209
fixslow1208:
  %t4270 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1209
fixmerge1209:
  %t4271 = phi i64 [ %t4268, %fixfast1207 ], [ %t4270, %fixslow1208 ]
  %t4272 = musttail call fastcc i64 @"scheme.base:code_982"(i64 %self, i64 1, i64 %t4271, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4272
}

define fastcc i64 @"scheme.base:code:vector-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4273 = icmp sge i64 %argc, 2
  br i1 %t4273, label %argok1211, label %arityerr1210
arityerr1210:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.363)
  unreachable
argok1211:
  %t4274 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4274
  %t4275 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4275
  %t4276 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4276
  %t4277 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4277
  %t4278 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4278
  %t4279 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4279
  %t4280 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4280
  %t4281 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4281
  %t4282 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t4283 = call i64 @rt_null_p(i64 %t4282)
  %t4284 = icmp ne i64 %t4283, 1
  br i1 %t4284, label %then1212, label %else1213
then1212:
  %t4285 = call i64 @rt_vector_length(i64 %a1)
  %t4286 = call ptr @rt_alloc_words(i64 5)
  %t4287 = ptrtoint ptr %t4286 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_980" to i64), ptr %t4286
  %t4288 = or i64 %t4287, 4
  %t4289 = getelementptr i64, ptr %t4286, i64 1
  store i64 %t4285, ptr %t4289
  %t4290 = getelementptr i64, ptr %t4286, i64 2
  store i64 %a0, ptr %t4290
  %t4291 = getelementptr i64, ptr %t4286, i64 3
  store i64 %a1, ptr %t4291
  %t4292 = getelementptr i64, ptr %t4286, i64 4
  store i64 %t4288, ptr %t4292
  %t4293 = musttail call fastcc i64 @"scheme.base:code_980"(i64 %t4288, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4293
else1213:
  %t4294 = call i64 @rt_cons(i64 %a1, i64 %t4282)
  %t4295 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4295)
  %t4296 = call fastcc i64 @"scheme.base:code:vec-min-len"(i64 %t4295, i64 1, i64 %t4294, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4297 = call ptr @rt_alloc_words(i64 5)
  %t4298 = ptrtoint ptr %t4297 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_982" to i64), ptr %t4297
  %t4299 = or i64 %t4298, 4
  %t4300 = getelementptr i64, ptr %t4297, i64 1
  store i64 %t4296, ptr %t4300
  %t4301 = getelementptr i64, ptr %t4297, i64 2
  store i64 %a0, ptr %t4301
  %t4302 = getelementptr i64, ptr %t4297, i64 3
  store i64 %t4294, ptr %t4302
  %t4303 = getelementptr i64, ptr %t4297, i64 4
  store i64 %t4299, ptr %t4303
  %t4304 = musttail call fastcc i64 @"scheme.base:code_982"(i64 %t4299, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4304
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4305 = call i64 @rt_null_p(i64 2)
  %t4306 = icmp ne i64 %t4305, 1
  br i1 %t4306, label %then1214, label %else1215
then1214:
  %t4307 = call i64 @rt_vector_length(i64 %a1)
  %t4308 = call ptr @rt_alloc_words(i64 5)
  %t4309 = ptrtoint ptr %t4308 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_980" to i64), ptr %t4308
  %t4310 = or i64 %t4309, 4
  %t4311 = getelementptr i64, ptr %t4308, i64 1
  store i64 %t4307, ptr %t4311
  %t4312 = getelementptr i64, ptr %t4308, i64 2
  store i64 %a0, ptr %t4312
  %t4313 = getelementptr i64, ptr %t4308, i64 3
  store i64 %a1, ptr %t4313
  %t4314 = getelementptr i64, ptr %t4308, i64 4
  store i64 %t4310, ptr %t4314
  %t4315 = musttail call fastcc i64 @"scheme.base:code_980"(i64 %t4310, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4315
else1215:
  %t4316 = call i64 @rt_cons(i64 %a1, i64 2)
  %t4317 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4317)
  %t4318 = call fastcc i64 @"scheme.base:code:vec-min-len"(i64 %t4317, i64 1, i64 %t4316, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4319 = call ptr @rt_alloc_words(i64 5)
  %t4320 = ptrtoint ptr %t4319 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_982" to i64), ptr %t4319
  %t4321 = or i64 %t4320, 4
  %t4322 = getelementptr i64, ptr %t4319, i64 1
  store i64 %t4318, ptr %t4322
  %t4323 = getelementptr i64, ptr %t4319, i64 2
  store i64 %a0, ptr %t4323
  %t4324 = getelementptr i64, ptr %t4319, i64 3
  store i64 %t4316, ptr %t4324
  %t4325 = getelementptr i64, ptr %t4319, i64 4
  store i64 %t4321, ptr %t4325
  %t4326 = musttail call fastcc i64 @"scheme.base:code_982"(i64 %t4321, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4326
}

define fastcc i64 @"scheme.base:code:vec-min-len"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4330 = icmp eq i64 %argc, 1
  br i1 %t4330, label %argok1217, label %arityerr1216
arityerr1216:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.365)
  unreachable
argok1217:
  %t4331 = call i64 @rt_cdr(i64 %a0)
  %t4332 = call i64 @rt_null_p(i64 %t4331)
  %t4333 = icmp ne i64 %t4332, 1
  br i1 %t4333, label %then1218, label %else1219
then1218:
  %t4334 = call i64 @rt_car(i64 %a0)
  %t4335 = call i64 @rt_vector_length(i64 %t4334)
  ret i64 %t4335
else1219:
  %t4336 = call i64 @rt_car(i64 %a0)
  %t4337 = call i64 @rt_vector_length(i64 %t4336)
  %t4338 = call i64 @rt_cdr(i64 %a0)
  %t4339 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4339)
  %t4340 = call fastcc i64 @"scheme.base:code:vec-min-len"(i64 %t4339, i64 1, i64 %t4338, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4341 = or i64 %t4337, %t4340
  %t4342 = and i64 %t4341, 7
  %t4343 = icmp eq i64 %t4342, 0
  br i1 %t4343, label %fixfast1220, label %fixslow1221
fixfast1220:
  %t4344 = icmp slt i64 %t4337, %t4340
  %t4345 = select i1 %t4344, i64 257, i64 1
  br label %fixmerge1222
fixslow1221:
  %t4346 = call i64 @rt_lt(i64 %t4337, i64 %t4340)
  br label %fixmerge1222
fixmerge1222:
  %t4347 = phi i64 [ %t4345, %fixfast1220 ], [ %t4346, %fixslow1221 ]
  %t4348 = icmp ne i64 %t4347, 1
  br i1 %t4348, label %then1223, label %else1224
then1223:
  ret i64 %t4337
else1224:
  ret i64 %t4340
}

define fastcc i64 @"scheme.base:code:vec-nth"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4352 = icmp eq i64 %argc, 2
  br i1 %t4352, label %argok1226, label %arityerr1225
arityerr1225:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.367)
  unreachable
argok1226:
  %t4353 = call i64 @rt_null_p(i64 %a0)
  %t4354 = icmp ne i64 %t4353, 1
  br i1 %t4354, label %then1227, label %else1228
then1227:
  ret i64 2
else1228:
  %t4355 = call i64 @rt_car(i64 %a0)
  %t4356 = call i64 @rt_vector_ref(i64 %t4355, i64 %a1)
  %t4357 = call i64 @rt_cdr(i64 %a0)
  %t4358 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4358)
  %t4359 = call fastcc i64 @"scheme.base:code:vec-nth"(i64 %t4358, i64 2, i64 %t4357, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4360 = call i64 @rt_cons(i64 %t4356, i64 %t4359)
  ret i64 %t4360
}

define fastcc i64 @"scheme.base:code_1004"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4364 = icmp eq i64 %argc, 1
  br i1 %t4364, label %argok1230, label %arityerr1229
arityerr1229:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.369)
  unreachable
argok1230:
  %t4365 = and i64 %self, -8
  %t4366 = inttoptr i64 %t4365 to ptr
  %t4367 = getelementptr i64, ptr %t4366, i64 1
  %t4368 = load i64, ptr %t4367
  %t4369 = or i64 %a0, %t4368
  %t4370 = and i64 %t4369, 7
  %t4371 = icmp eq i64 %t4370, 0
  br i1 %t4371, label %fixfast1231, label %fixslow1232
fixfast1231:
  %t4372 = icmp eq i64 %a0, %t4368
  %t4373 = select i1 %t4372, i64 257, i64 1
  br label %fixmerge1233
fixslow1232:
  %t4374 = call i64 @rt_num_eq(i64 %a0, i64 %t4368)
  br label %fixmerge1233
fixmerge1233:
  %t4375 = phi i64 [ %t4373, %fixfast1231 ], [ %t4374, %fixslow1232 ]
  %t4376 = icmp ne i64 %t4375, 1
  br i1 %t4376, label %then1234, label %else1235
then1234:
  %t4377 = and i64 %self, -8
  %t4378 = inttoptr i64 %t4377 to ptr
  %t4379 = getelementptr i64, ptr %t4378, i64 2
  %t4380 = load i64, ptr %t4379
  ret i64 %t4380
else1235:
  %t4381 = and i64 %self, -8
  %t4382 = inttoptr i64 %t4381 to ptr
  %t4383 = getelementptr i64, ptr %t4382, i64 2
  %t4384 = load i64, ptr %t4383
  %t4385 = and i64 %self, -8
  %t4386 = inttoptr i64 %t4385 to ptr
  %t4387 = getelementptr i64, ptr %t4386, i64 3
  %t4388 = load i64, ptr %t4387
  %t4389 = or i64 %a0, %t4388
  %t4390 = and i64 %t4389, 7
  %t4391 = icmp eq i64 %t4390, 0
  br i1 %t4391, label %fixfast1236, label %fixslow1237
fixfast1236:
  %t4392 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t4388)
  %t4393 = extractvalue {i64, i1} %t4392, 0
  %t4394 = extractvalue {i64, i1} %t4392, 1
  br i1 %t4394, label %fixslow1237, label %fixmerge1238
fixslow1237:
  %t4395 = call i64 @rt_sub(i64 %a0, i64 %t4388)
  br label %fixmerge1238
fixmerge1238:
  %t4396 = phi i64 [ %t4393, %fixfast1236 ], [ %t4395, %fixslow1237 ]
  %t4397 = and i64 %self, -8
  %t4398 = inttoptr i64 %t4397 to ptr
  %t4399 = getelementptr i64, ptr %t4398, i64 4
  %t4400 = load i64, ptr %t4399
  %t4401 = call i64 @rt_string_ref(i64 %t4400, i64 %a0)
  %t4402 = call i64 @rt_vector_set(i64 %t4384, i64 %t4396, i64 %t4401)
  %t4403 = or i64 %a0, 8
  %t4404 = and i64 %t4403, 7
  %t4405 = icmp eq i64 %t4404, 0
  br i1 %t4405, label %fixfast1239, label %fixslow1240
fixfast1239:
  %t4406 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4407 = extractvalue {i64, i1} %t4406, 0
  %t4408 = extractvalue {i64, i1} %t4406, 1
  br i1 %t4408, label %fixslow1240, label %fixmerge1241
fixslow1240:
  %t4409 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1241
fixmerge1241:
  %t4410 = phi i64 [ %t4407, %fixfast1239 ], [ %t4409, %fixslow1240 ]
  %t4411 = musttail call fastcc i64 @"scheme.base:code_1004"(i64 %self, i64 1, i64 %t4410, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4411
}

define fastcc i64 @"scheme.base:code:string->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4412 = icmp sge i64 %argc, 1
  br i1 %t4412, label %argok1243, label %arityerr1242
arityerr1242:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.371)
  unreachable
argok1243:
  %t4413 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4413
  %t4414 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4414
  %t4415 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4415
  %t4416 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4416
  %t4417 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4417
  %t4418 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4418
  %t4419 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4419
  %t4420 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4420
  %t4421 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t4422 = call i64 @rt_string_length(i64 %a0)
  %t4423 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4423)
  %t4424 = call fastcc i64 @"scheme.base:code:rng-start"(i64 %t4423, i64 1, i64 %t4421, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4425 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4425)
  %t4426 = call fastcc i64 @"scheme.base:code:rng-end"(i64 %t4425, i64 2, i64 %t4421, i64 %t4422, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4427 = load i64, ptr @.sym.slot.373
  %t4428 = icmp eq i64 %t4427, 0
  br i1 %t4428, label %intern1244, label %interned1245
intern1244:
  %t4429 = call i64 @rt_intern(ptr @.str.sym.372)
  store i64 %t4429, ptr @.sym.slot.373
  br label %interned1245
interned1245:
  %t4430 = phi i64 [ %t4427, %argok1243 ], [ %t4429, %intern1244 ]
  %t4431 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4431)
  %t4432 = call fastcc i64 @"scheme.base:code:rng-check"(i64 %t4431, i64 4, i64 %t4430, i64 %t4424, i64 %t4426, i64 %t4422, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4433 = or i64 %t4426, %t4424
  %t4434 = and i64 %t4433, 7
  %t4435 = icmp eq i64 %t4434, 0
  br i1 %t4435, label %fixfast1246, label %fixslow1247
fixfast1246:
  %t4436 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4426, i64 %t4424)
  %t4437 = extractvalue {i64, i1} %t4436, 0
  %t4438 = extractvalue {i64, i1} %t4436, 1
  br i1 %t4438, label %fixslow1247, label %fixmerge1248
fixslow1247:
  %t4439 = call i64 @rt_sub(i64 %t4426, i64 %t4424)
  br label %fixmerge1248
fixmerge1248:
  %t4440 = phi i64 [ %t4437, %fixfast1246 ], [ %t4439, %fixslow1247 ]
  %t4441 = call i64 @rt_make_vector(i64 %t4440, i64 0)
  %t4442 = call ptr @rt_alloc_words(i64 6)
  %t4443 = ptrtoint ptr %t4442 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1004" to i64), ptr %t4442
  %t4444 = or i64 %t4443, 4
  %t4445 = getelementptr i64, ptr %t4442, i64 1
  store i64 %t4426, ptr %t4445
  %t4446 = getelementptr i64, ptr %t4442, i64 2
  store i64 %t4441, ptr %t4446
  %t4447 = getelementptr i64, ptr %t4442, i64 3
  store i64 %t4424, ptr %t4447
  %t4448 = getelementptr i64, ptr %t4442, i64 4
  store i64 %a0, ptr %t4448
  %t4449 = getelementptr i64, ptr %t4442, i64 5
  store i64 %t4444, ptr %t4449
  %t4450 = musttail call fastcc i64 @"scheme.base:code_1004"(i64 %t4444, i64 1, i64 %t4424, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4450
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4451 = call i64 @rt_string_length(i64 %a0)
  %t4452 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4452)
  %t4453 = call fastcc i64 @"scheme.base:code:rng-start"(i64 %t4452, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4454 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4454)
  %t4455 = call fastcc i64 @"scheme.base:code:rng-end"(i64 %t4454, i64 2, i64 2, i64 %t4451, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4456 = load i64, ptr @.sym.slot.373
  %t4457 = icmp eq i64 %t4456, 0
  br i1 %t4457, label %intern1249, label %interned1250
intern1249:
  %t4458 = call i64 @rt_intern(ptr @.str.sym.372)
  store i64 %t4458, ptr @.sym.slot.373
  br label %interned1250
interned1250:
  %t4459 = phi i64 [ %t4456, %entry ], [ %t4458, %intern1249 ]
  %t4460 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4460)
  %t4461 = call fastcc i64 @"scheme.base:code:rng-check"(i64 %t4460, i64 4, i64 %t4459, i64 %t4453, i64 %t4455, i64 %t4451, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4462 = or i64 %t4455, %t4453
  %t4463 = and i64 %t4462, 7
  %t4464 = icmp eq i64 %t4463, 0
  br i1 %t4464, label %fixfast1251, label %fixslow1252
fixfast1251:
  %t4465 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4455, i64 %t4453)
  %t4466 = extractvalue {i64, i1} %t4465, 0
  %t4467 = extractvalue {i64, i1} %t4465, 1
  br i1 %t4467, label %fixslow1252, label %fixmerge1253
fixslow1252:
  %t4468 = call i64 @rt_sub(i64 %t4455, i64 %t4453)
  br label %fixmerge1253
fixmerge1253:
  %t4469 = phi i64 [ %t4466, %fixfast1251 ], [ %t4468, %fixslow1252 ]
  %t4470 = call i64 @rt_make_vector(i64 %t4469, i64 0)
  %t4471 = call ptr @rt_alloc_words(i64 6)
  %t4472 = ptrtoint ptr %t4471 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1004" to i64), ptr %t4471
  %t4473 = or i64 %t4472, 4
  %t4474 = getelementptr i64, ptr %t4471, i64 1
  store i64 %t4455, ptr %t4474
  %t4475 = getelementptr i64, ptr %t4471, i64 2
  store i64 %t4470, ptr %t4475
  %t4476 = getelementptr i64, ptr %t4471, i64 3
  store i64 %t4453, ptr %t4476
  %t4477 = getelementptr i64, ptr %t4471, i64 4
  store i64 %a0, ptr %t4477
  %t4478 = getelementptr i64, ptr %t4471, i64 5
  store i64 %t4473, ptr %t4478
  %t4479 = musttail call fastcc i64 @"scheme.base:code_1004"(i64 %t4473, i64 1, i64 %t4453, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4479
}

define fastcc i64 @"scheme.base:code:vector->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4483 = icmp sge i64 %argc, 1
  br i1 %t4483, label %argok1255, label %arityerr1254
arityerr1254:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.375)
  unreachable
argok1255:
  %t4484 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4484
  %t4485 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4485
  %t4486 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4486
  %t4487 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4487
  %t4488 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4488
  %t4489 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4489
  %t4490 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4490
  %t4491 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4491
  %t4492 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t4493 = call i64 @rt_vector_length(i64 %a0)
  %t4494 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4494)
  %t4495 = call fastcc i64 @"scheme.base:code:rng-start"(i64 %t4494, i64 1, i64 %t4492, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4496 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4496)
  %t4497 = call fastcc i64 @"scheme.base:code:rng-end"(i64 %t4496, i64 2, i64 %t4492, i64 %t4493, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4498 = load i64, ptr @.sym.slot.377
  %t4499 = icmp eq i64 %t4498, 0
  br i1 %t4499, label %intern1256, label %interned1257
intern1256:
  %t4500 = call i64 @rt_intern(ptr @.str.sym.376)
  store i64 %t4500, ptr @.sym.slot.377
  br label %interned1257
interned1257:
  %t4501 = phi i64 [ %t4498, %argok1255 ], [ %t4500, %intern1256 ]
  %t4502 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4502)
  %t4503 = call fastcc i64 @"scheme.base:code:rng-check"(i64 %t4502, i64 4, i64 %t4501, i64 %t4495, i64 %t4497, i64 %t4493, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4504 = load i64, ptr @"scheme.base:vector->list"
  call void @rt_check_callable(i64 %t4504)
  %t4505 = and i64 %t4504, -8
  %t4506 = inttoptr i64 %t4505 to ptr
  %t4507 = load i64, ptr %t4506
  %t4508 = inttoptr i64 %t4507 to ptr
  %t4509 = call fastcc i64%t4508(i64 %t4504, i64 3, i64 %a0, i64 %t4495, i64 %t4497, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4510 = call i64 @rt_list_to_string(i64 %t4509)
  ret i64 %t4510
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4511 = call i64 @rt_vector_length(i64 %a0)
  %t4512 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4512)
  %t4513 = call fastcc i64 @"scheme.base:code:rng-start"(i64 %t4512, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4514 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4514)
  %t4515 = call fastcc i64 @"scheme.base:code:rng-end"(i64 %t4514, i64 2, i64 2, i64 %t4511, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4516 = load i64, ptr @.sym.slot.377
  %t4517 = icmp eq i64 %t4516, 0
  br i1 %t4517, label %intern1258, label %interned1259
intern1258:
  %t4518 = call i64 @rt_intern(ptr @.str.sym.376)
  store i64 %t4518, ptr @.sym.slot.377
  br label %interned1259
interned1259:
  %t4519 = phi i64 [ %t4516, %entry ], [ %t4518, %intern1258 ]
  %t4520 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4520)
  %t4521 = call fastcc i64 @"scheme.base:code:rng-check"(i64 %t4520, i64 4, i64 %t4519, i64 %t4513, i64 %t4515, i64 %t4511, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4522 = load i64, ptr @"scheme.base:vector->list"
  call void @rt_check_callable(i64 %t4522)
  %t4523 = and i64 %t4522, -8
  %t4524 = inttoptr i64 %t4523 to ptr
  %t4525 = load i64, ptr %t4524
  %t4526 = inttoptr i64 %t4525 to ptr
  %t4527 = call fastcc i64%t4526(i64 %t4522, i64 3, i64 %a0, i64 %t4513, i64 %t4515, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4528 = call i64 @rt_list_to_string(i64 %t4527)
  ret i64 %t4528
}

define fastcc i64 @"scheme.base:code_1024"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4532 = icmp eq i64 %argc, 1
  br i1 %t4532, label %argok1261, label %arityerr1260
arityerr1260:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.379)
  unreachable
argok1261:
  %t4533 = and i64 %self, -8
  %t4534 = inttoptr i64 %t4533 to ptr
  %t4535 = getelementptr i64, ptr %t4534, i64 1
  %t4536 = load i64, ptr %t4535
  %t4537 = or i64 %a0, %t4536
  %t4538 = and i64 %t4537, 7
  %t4539 = icmp eq i64 %t4538, 0
  br i1 %t4539, label %fixfast1262, label %fixslow1263
fixfast1262:
  %t4540 = icmp eq i64 %a0, %t4536
  %t4541 = select i1 %t4540, i64 257, i64 1
  br label %fixmerge1264
fixslow1263:
  %t4542 = call i64 @rt_num_eq(i64 %a0, i64 %t4536)
  br label %fixmerge1264
fixmerge1264:
  %t4543 = phi i64 [ %t4541, %fixfast1262 ], [ %t4542, %fixslow1263 ]
  %t4544 = icmp ne i64 %t4543, 1
  br i1 %t4544, label %then1265, label %else1266
then1265:
  %t4545 = and i64 %self, -8
  %t4546 = inttoptr i64 %t4545 to ptr
  %t4547 = getelementptr i64, ptr %t4546, i64 2
  %t4548 = load i64, ptr %t4547
  ret i64 %t4548
else1266:
  %t4549 = and i64 %self, -8
  %t4550 = inttoptr i64 %t4549 to ptr
  %t4551 = getelementptr i64, ptr %t4550, i64 3
  %t4552 = load i64, ptr %t4551
  %t4553 = and i64 %self, -8
  %t4554 = inttoptr i64 %t4553 to ptr
  %t4555 = getelementptr i64, ptr %t4554, i64 4
  %t4556 = load i64, ptr %t4555
  %t4557 = and i64 %self, -8
  %t4558 = inttoptr i64 %t4557 to ptr
  %t4559 = getelementptr i64, ptr %t4558, i64 5
  %t4560 = load i64, ptr %t4559
  %t4561 = and i64 %self, -8
  %t4562 = inttoptr i64 %t4561 to ptr
  %t4563 = getelementptr i64, ptr %t4562, i64 6
  %t4564 = load i64, ptr %t4563
  %t4565 = load i64, ptr @"scheme.base:str-map-call"
  call void @rt_check_callable(i64 %t4565)
  %t4566 = call fastcc i64 @"scheme.base:code:str-map-call"(i64 %t4565, i64 5, i64 %t4552, i64 %t4556, i64 %t4560, i64 %t4564, i64 %a0, i64 0, i64 0, i64 0, ptr null)
  %t4567 = call i64 @rt_char_p(i64 %t4566)
  %t4568 = icmp ne i64 %t4567, 1
  br i1 %t4568, label %then1267, label %else1268
then1267:
  %t4569 = and i64 %self, -8
  %t4570 = inttoptr i64 %t4569 to ptr
  %t4571 = getelementptr i64, ptr %t4570, i64 2
  %t4572 = load i64, ptr %t4571
  %t4573 = call i64 @rt_string_set(i64 %t4572, i64 %a0, i64 %t4566)
  %t4574 = or i64 %a0, 8
  %t4575 = and i64 %t4574, 7
  %t4576 = icmp eq i64 %t4575, 0
  br i1 %t4576, label %fixfast1269, label %fixslow1270
fixfast1269:
  %t4577 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4578 = extractvalue {i64, i1} %t4577, 0
  %t4579 = extractvalue {i64, i1} %t4577, 1
  br i1 %t4579, label %fixslow1270, label %fixmerge1271
fixslow1270:
  %t4580 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1271
fixmerge1271:
  %t4581 = phi i64 [ %t4578, %fixfast1269 ], [ %t4580, %fixslow1270 ]
  %t4582 = musttail call fastcc i64 @"scheme.base:code_1024"(i64 %self, i64 1, i64 %t4581, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4582
else1268:
  %t4583 = and i64 %self, -8
  %t4584 = inttoptr i64 %t4583 to ptr
  %t4585 = getelementptr i64, ptr %t4584, i64 3
  %t4586 = load i64, ptr %t4585
  %t4587 = and i64 %self, -8
  %t4588 = inttoptr i64 %t4587 to ptr
  %t4589 = getelementptr i64, ptr %t4588, i64 4
  %t4590 = load i64, ptr %t4589
  %t4591 = and i64 %self, -8
  %t4592 = inttoptr i64 %t4591 to ptr
  %t4593 = getelementptr i64, ptr %t4592, i64 5
  %t4594 = load i64, ptr %t4593
  %t4595 = and i64 %self, -8
  %t4596 = inttoptr i64 %t4595 to ptr
  %t4597 = getelementptr i64, ptr %t4596, i64 6
  %t4598 = load i64, ptr %t4597
  %t4599 = and i64 %self, -8
  %t4600 = inttoptr i64 %t4599 to ptr
  %t4601 = getelementptr i64, ptr %t4600, i64 1
  %t4602 = load i64, ptr %t4601
  %t4603 = or i64 %a0, 8
  %t4604 = and i64 %t4603, 7
  %t4605 = icmp eq i64 %t4604, 0
  br i1 %t4605, label %fixfast1272, label %fixslow1273
fixfast1272:
  %t4606 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4607 = extractvalue {i64, i1} %t4606, 0
  %t4608 = extractvalue {i64, i1} %t4606, 1
  br i1 %t4608, label %fixslow1273, label %fixmerge1274
fixslow1273:
  %t4609 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1274
fixmerge1274:
  %t4610 = phi i64 [ %t4607, %fixfast1272 ], [ %t4609, %fixslow1273 ]
  %t4611 = load i64, ptr @"scheme.base:str-map-piece"
  call void @rt_check_callable(i64 %t4611)
  %t4612 = call fastcc i64 @"scheme.base:code:str-map-piece"(i64 %t4611, i64 1, i64 %t4566, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4613 = and i64 %self, -8
  %t4614 = inttoptr i64 %t4613 to ptr
  %t4615 = getelementptr i64, ptr %t4614, i64 2
  %t4616 = load i64, ptr %t4615
  %t4617 = call i64 @rt_substring(i64 %t4616, i64 0, i64 %a0)
  %t4618 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t4618)
  %t4619 = and i64 %t4618, -8
  %t4620 = inttoptr i64 %t4619 to ptr
  %t4621 = load i64, ptr %t4620
  %t4622 = inttoptr i64 %t4621 to ptr
  %t4623 = call fastcc i64%t4622(i64 %t4618, i64 2, i64 %t4612, i64 %t4617, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4624 = load i64, ptr @"scheme.base:str-map-rest"
  call void @rt_check_callable(i64 %t4624)
  %t4625 = musttail call fastcc i64 @"scheme.base:code:str-map-rest"(i64 %t4624, i64 7, i64 %t4586, i64 %t4590, i64 %t4594, i64 %t4598, i64 %t4602, i64 %t4610, i64 %t4623, i64 0, ptr null)
  ret i64 %t4625
}

define fastcc i64 @"scheme.base:code:string-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4626 = icmp sge i64 %argc, 2
  br i1 %t4626, label %argok1276, label %arityerr1275
arityerr1275:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.381)
  unreachable
argok1276:
  %t4627 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4627
  %t4628 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4628
  %t4629 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4629
  %t4630 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4630
  %t4631 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4631
  %t4632 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4632
  %t4633 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4633
  %t4634 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4634
  %t4635 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t4636 = call i64 @rt_cons(i64 %a1, i64 %t4635)
  %t4637 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t4637)
  %t4638 = call fastcc i64 @"scheme.base:code:str-min-len"(i64 %t4637, i64 1, i64 %t4636, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4639 = call i64 @rt_make_string_fill(i64 %t4638, i64 8201)
  %t4640 = call ptr @rt_alloc_words(i64 8)
  %t4641 = ptrtoint ptr %t4640 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1024" to i64), ptr %t4640
  %t4642 = or i64 %t4641, 4
  %t4643 = getelementptr i64, ptr %t4640, i64 1
  store i64 %t4638, ptr %t4643
  %t4644 = getelementptr i64, ptr %t4640, i64 2
  store i64 %t4639, ptr %t4644
  %t4645 = getelementptr i64, ptr %t4640, i64 3
  store i64 %a0, ptr %t4645
  %t4646 = getelementptr i64, ptr %t4640, i64 4
  store i64 %a1, ptr %t4646
  %t4647 = getelementptr i64, ptr %t4640, i64 5
  store i64 %t4635, ptr %t4647
  %t4648 = getelementptr i64, ptr %t4640, i64 6
  store i64 %t4636, ptr %t4648
  %t4649 = getelementptr i64, ptr %t4640, i64 7
  store i64 %t4642, ptr %t4649
  %t4650 = musttail call fastcc i64 @"scheme.base:code_1024"(i64 %t4642, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4650
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4651 = call i64 @rt_cons(i64 %a1, i64 2)
  %t4652 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t4652)
  %t4653 = call fastcc i64 @"scheme.base:code:str-min-len"(i64 %t4652, i64 1, i64 %t4651, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4654 = call i64 @rt_make_string_fill(i64 %t4653, i64 8201)
  %t4655 = call ptr @rt_alloc_words(i64 8)
  %t4656 = ptrtoint ptr %t4655 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1024" to i64), ptr %t4655
  %t4657 = or i64 %t4656, 4
  %t4658 = getelementptr i64, ptr %t4655, i64 1
  store i64 %t4653, ptr %t4658
  %t4659 = getelementptr i64, ptr %t4655, i64 2
  store i64 %t4654, ptr %t4659
  %t4660 = getelementptr i64, ptr %t4655, i64 3
  store i64 %a0, ptr %t4660
  %t4661 = getelementptr i64, ptr %t4655, i64 4
  store i64 %a1, ptr %t4661
  %t4662 = getelementptr i64, ptr %t4655, i64 5
  store i64 2, ptr %t4662
  %t4663 = getelementptr i64, ptr %t4655, i64 6
  store i64 %t4651, ptr %t4663
  %t4664 = getelementptr i64, ptr %t4655, i64 7
  store i64 %t4657, ptr %t4664
  %t4665 = musttail call fastcc i64 @"scheme.base:code_1024"(i64 %t4657, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4665
}

define fastcc i64 @"scheme.base:code:str-map-call"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4669 = icmp eq i64 %argc, 5
  br i1 %t4669, label %argok1278, label %arityerr1277
arityerr1277:
  call void @rt_arity_error(i64 5, i64 %argc, ptr @.proc.383)
  unreachable
argok1278:
  %t4670 = call i64 @rt_null_p(i64 %a2)
  %t4671 = icmp ne i64 %t4670, 1
  br i1 %t4671, label %then1279, label %else1280
then1279:
  %t4672 = call i64 @rt_string_ref(i64 %a1, i64 %a4)
  call void @rt_check_callable(i64 %a0)
  %t4673 = and i64 %a0, -8
  %t4674 = inttoptr i64 %t4673 to ptr
  %t4675 = load i64, ptr %t4674
  %t4676 = inttoptr i64 %t4675 to ptr
  %t4677 = musttail call fastcc i64 %t4676(i64 %a0, i64 1, i64 %t4672, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4677
else1280:
  %t4678 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t4678)
  %t4679 = call fastcc i64 @"scheme.base:code:str-nth"(i64 %t4678, i64 2, i64 %a3, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  call void @rt_check_callable(i64 %a0)
  %t4680 = and i64 %a0, -8
  %t4681 = inttoptr i64 %t4680 to ptr
  %t4682 = load i64, ptr %t4681
  %t4683 = inttoptr i64 %t4682 to ptr
  %t4684 = call i64 @rt_list_length(i64 %t4679)
  %t4685 = add i64 0, %t4684
  %t4686 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t4679, i64 8)
  %t4698 = getelementptr i64, ptr %t4686, i64 0
  %t4690 = load i64, ptr %t4698
  %t4699 = getelementptr i64, ptr %t4686, i64 1
  %t4691 = load i64, ptr %t4699
  %t4700 = getelementptr i64, ptr %t4686, i64 2
  %t4692 = load i64, ptr %t4700
  %t4701 = getelementptr i64, ptr %t4686, i64 3
  %t4693 = load i64, ptr %t4701
  %t4702 = getelementptr i64, ptr %t4686, i64 4
  %t4694 = load i64, ptr %t4702
  %t4703 = getelementptr i64, ptr %t4686, i64 5
  %t4695 = load i64, ptr %t4703
  %t4704 = getelementptr i64, ptr %t4686, i64 6
  %t4696 = load i64, ptr %t4704
  %t4705 = getelementptr i64, ptr %t4686, i64 7
  %t4697 = load i64, ptr %t4705
  %t4687 = icmp sgt i64 %t4685, 8
  %t4688 = getelementptr i64, ptr %t4686, i64 8
  %t4689 = select i1 %t4687, ptr %t4688, ptr null
  %t4706 = musttail call fastcc i64 %t4683(i64 %a0, i64 %t4685, i64 %t4690, i64 %t4691, i64 %t4692, i64 %t4693, i64 %t4694, i64 %t4695, i64 %t4696, i64 %t4697, ptr %t4689)
  ret i64 %t4706
}

define fastcc i64 @"scheme.base:code:str-map-piece"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4710 = icmp eq i64 %argc, 1
  br i1 %t4710, label %argok1282, label %arityerr1281
arityerr1281:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.385)
  unreachable
argok1282:
  %t4711 = call i64 @rt_char_p(i64 %a0)
  %t4712 = icmp ne i64 %t4711, 1
  br i1 %t4712, label %then1283, label %else1284
then1283:
  %t4713 = load i64, ptr @"scheme.base:string"
  call void @rt_check_callable(i64 %t4713)
  %t4714 = and i64 %t4713, -8
  %t4715 = inttoptr i64 %t4714 to ptr
  %t4716 = load i64, ptr %t4715
  %t4717 = inttoptr i64 %t4716 to ptr
  %t4718 = musttail call fastcc i64 %t4717(i64 %t4713, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4718
else1284:
  %t4719 = call i64 @rt_string_p(i64 %a0)
  %t4720 = icmp ne i64 %t4719, 1
  br i1 %t4720, label %then1285, label %else1286
then1285:
  ret i64 %a0
else1286:
  %t4721 = ptrtoint ptr @.str.obj.387 to i64
  %t4722 = or i64 %t4721, 7
  %t4723 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t4723)
  %t4724 = and i64 %t4723, -8
  %t4725 = inttoptr i64 %t4724 to ptr
  %t4726 = load i64, ptr %t4725
  %t4727 = inttoptr i64 %t4726 to ptr
  %t4728 = musttail call fastcc i64 %t4727(i64 %t4723, i64 2, i64 %t4722, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4728
}

define fastcc i64 @"scheme.base:code:str-map-rest"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4732 = icmp eq i64 %argc, 7
  br i1 %t4732, label %argok1288, label %arityerr1287
arityerr1287:
  call void @rt_arity_error(i64 7, i64 %argc, ptr @.proc.389)
  unreachable
argok1288:
  %t4733 = or i64 %a5, %a4
  %t4734 = and i64 %t4733, 7
  %t4735 = icmp eq i64 %t4734, 0
  br i1 %t4735, label %fixfast1289, label %fixslow1290
fixfast1289:
  %t4736 = icmp eq i64 %a5, %a4
  %t4737 = select i1 %t4736, i64 257, i64 1
  br label %fixmerge1291
fixslow1290:
  %t4738 = call i64 @rt_num_eq(i64 %a5, i64 %a4)
  br label %fixmerge1291
fixmerge1291:
  %t4739 = phi i64 [ %t4737, %fixfast1289 ], [ %t4738, %fixslow1290 ]
  %t4740 = icmp ne i64 %t4739, 1
  br i1 %t4740, label %then1292, label %else1293
then1292:
  %t4741 = load i64, ptr @"scheme.base:str-concat-reverse"
  call void @rt_check_callable(i64 %t4741)
  %t4742 = musttail call fastcc i64 @"scheme.base:code:str-concat-reverse"(i64 %t4741, i64 1, i64 %a6, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4742
else1293:
  %t4743 = or i64 %a5, 8
  %t4744 = and i64 %t4743, 7
  %t4745 = icmp eq i64 %t4744, 0
  br i1 %t4745, label %fixfast1294, label %fixslow1295
fixfast1294:
  %t4746 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a5, i64 8)
  %t4747 = extractvalue {i64, i1} %t4746, 0
  %t4748 = extractvalue {i64, i1} %t4746, 1
  br i1 %t4748, label %fixslow1295, label %fixmerge1296
fixslow1295:
  %t4749 = call i64 @rt_add(i64 %a5, i64 8)
  br label %fixmerge1296
fixmerge1296:
  %t4750 = phi i64 [ %t4747, %fixfast1294 ], [ %t4749, %fixslow1295 ]
  %t4751 = load i64, ptr @"scheme.base:str-map-call"
  call void @rt_check_callable(i64 %t4751)
  %t4752 = call fastcc i64 @"scheme.base:code:str-map-call"(i64 %t4751, i64 5, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a5, i64 0, i64 0, i64 0, ptr null)
  %t4753 = load i64, ptr @"scheme.base:str-map-piece"
  call void @rt_check_callable(i64 %t4753)
  %t4754 = call fastcc i64 @"scheme.base:code:str-map-piece"(i64 %t4753, i64 1, i64 %t4752, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4755 = call i64 @rt_cons(i64 %t4754, i64 %a6)
  %t4756 = load i64, ptr @"scheme.base:str-map-rest"
  call void @rt_check_callable(i64 %t4756)
  %t4757 = musttail call fastcc i64 @"scheme.base:code:str-map-rest"(i64 %t4756, i64 7, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %t4750, i64 %t4755, i64 0, ptr null)
  ret i64 %t4757
}

define fastcc i64 @"scheme.base:code_1059"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4761 = icmp eq i64 %argc, 1
  br i1 %t4761, label %argok1298, label %arityerr1297
arityerr1297:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.391)
  unreachable
argok1298:
  %t4762 = and i64 %self, -8
  %t4763 = inttoptr i64 %t4762 to ptr
  %t4764 = getelementptr i64, ptr %t4763, i64 1
  %t4765 = load i64, ptr %t4764
  %t4766 = or i64 %a0, %t4765
  %t4767 = and i64 %t4766, 7
  %t4768 = icmp eq i64 %t4767, 0
  br i1 %t4768, label %fixfast1299, label %fixslow1300
fixfast1299:
  %t4769 = icmp eq i64 %a0, %t4765
  %t4770 = select i1 %t4769, i64 257, i64 1
  br label %fixmerge1301
fixslow1300:
  %t4771 = call i64 @rt_num_eq(i64 %a0, i64 %t4765)
  br label %fixmerge1301
fixmerge1301:
  %t4772 = phi i64 [ %t4770, %fixfast1299 ], [ %t4771, %fixslow1300 ]
  %t4773 = icmp ne i64 %t4772, 1
  br i1 %t4773, label %then1302, label %else1303
then1302:
  %t4774 = and i64 %self, -8
  %t4775 = inttoptr i64 %t4774 to ptr
  %t4776 = getelementptr i64, ptr %t4775, i64 3
  %t4777 = load i64, ptr %t4776
  %t4778 = call i64 @rt_cdr(i64 %t4777)
  %t4779 = and i64 %self, -8
  %t4780 = inttoptr i64 %t4779 to ptr
  %t4781 = getelementptr i64, ptr %t4780, i64 4
  %t4782 = load i64, ptr %t4781
  %t4783 = and i64 %self, -8
  %t4784 = inttoptr i64 %t4783 to ptr
  %t4785 = getelementptr i64, ptr %t4784, i64 2
  %t4786 = load i64, ptr %t4785
  %t4787 = musttail call fastcc i64 @"scheme.base:code_1057"(i64 %t4786, i64 2, i64 %t4778, i64 %t4782, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4787
else1303:
  %t4788 = and i64 %self, -8
  %t4789 = inttoptr i64 %t4788 to ptr
  %t4790 = getelementptr i64, ptr %t4789, i64 5
  %t4791 = load i64, ptr %t4790
  %t4792 = and i64 %self, -8
  %t4793 = inttoptr i64 %t4792 to ptr
  %t4794 = getelementptr i64, ptr %t4793, i64 4
  %t4795 = load i64, ptr %t4794
  %t4796 = or i64 %t4795, %a0
  %t4797 = and i64 %t4796, 7
  %t4798 = icmp eq i64 %t4797, 0
  br i1 %t4798, label %fixfast1304, label %fixslow1305
fixfast1304:
  %t4799 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4795, i64 %a0)
  %t4800 = extractvalue {i64, i1} %t4799, 0
  %t4801 = extractvalue {i64, i1} %t4799, 1
  br i1 %t4801, label %fixslow1305, label %fixmerge1306
fixslow1305:
  %t4802 = call i64 @rt_add(i64 %t4795, i64 %a0)
  br label %fixmerge1306
fixmerge1306:
  %t4803 = phi i64 [ %t4800, %fixfast1304 ], [ %t4802, %fixslow1305 ]
  %t4804 = and i64 %self, -8
  %t4805 = inttoptr i64 %t4804 to ptr
  %t4806 = getelementptr i64, ptr %t4805, i64 6
  %t4807 = load i64, ptr %t4806
  %t4808 = call i64 @rt_string_ref(i64 %t4807, i64 %a0)
  %t4809 = call i64 @rt_string_set(i64 %t4791, i64 %t4803, i64 %t4808)
  %t4810 = or i64 %a0, 8
  %t4811 = and i64 %t4810, 7
  %t4812 = icmp eq i64 %t4811, 0
  br i1 %t4812, label %fixfast1307, label %fixslow1308
fixfast1307:
  %t4813 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4814 = extractvalue {i64, i1} %t4813, 0
  %t4815 = extractvalue {i64, i1} %t4813, 1
  br i1 %t4815, label %fixslow1308, label %fixmerge1309
fixslow1308:
  %t4816 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1309
fixmerge1309:
  %t4817 = phi i64 [ %t4814, %fixfast1307 ], [ %t4816, %fixslow1308 ]
  %t4818 = musttail call fastcc i64 @"scheme.base:code_1059"(i64 %self, i64 1, i64 %t4817, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4818
}

define fastcc i64 @"scheme.base:code_1057"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4819 = icmp eq i64 %argc, 2
  br i1 %t4819, label %argok1311, label %arityerr1310
arityerr1310:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.393)
  unreachable
argok1311:
  %t4820 = call i64 @rt_null_p(i64 %a0)
  %t4821 = icmp ne i64 %t4820, 1
  br i1 %t4821, label %then1312, label %else1313
then1312:
  %t4822 = and i64 %self, -8
  %t4823 = inttoptr i64 %t4822 to ptr
  %t4824 = getelementptr i64, ptr %t4823, i64 1
  %t4825 = load i64, ptr %t4824
  ret i64 %t4825
else1313:
  %t4826 = call i64 @rt_car(i64 %a0)
  %t4827 = call i64 @rt_string_length(i64 %t4826)
  %t4828 = or i64 %a1, %t4827
  %t4829 = and i64 %t4828, 7
  %t4830 = icmp eq i64 %t4829, 0
  br i1 %t4830, label %fixfast1314, label %fixslow1315
fixfast1314:
  %t4831 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a1, i64 %t4827)
  %t4832 = extractvalue {i64, i1} %t4831, 0
  %t4833 = extractvalue {i64, i1} %t4831, 1
  br i1 %t4833, label %fixslow1315, label %fixmerge1316
fixslow1315:
  %t4834 = call i64 @rt_sub(i64 %a1, i64 %t4827)
  br label %fixmerge1316
fixmerge1316:
  %t4835 = phi i64 [ %t4832, %fixfast1314 ], [ %t4834, %fixslow1315 ]
  %t4836 = call ptr @rt_alloc_words(i64 8)
  %t4837 = ptrtoint ptr %t4836 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1059" to i64), ptr %t4836
  %t4838 = or i64 %t4837, 4
  %t4839 = getelementptr i64, ptr %t4836, i64 1
  store i64 %t4827, ptr %t4839
  %t4840 = and i64 %self, -8
  %t4841 = inttoptr i64 %t4840 to ptr
  %t4842 = getelementptr i64, ptr %t4841, i64 2
  %t4843 = load i64, ptr %t4842
  %t4844 = getelementptr i64, ptr %t4836, i64 2
  store i64 %t4843, ptr %t4844
  %t4845 = getelementptr i64, ptr %t4836, i64 3
  store i64 %a0, ptr %t4845
  %t4846 = getelementptr i64, ptr %t4836, i64 4
  store i64 %t4835, ptr %t4846
  %t4847 = and i64 %self, -8
  %t4848 = inttoptr i64 %t4847 to ptr
  %t4849 = getelementptr i64, ptr %t4848, i64 1
  %t4850 = load i64, ptr %t4849
  %t4851 = getelementptr i64, ptr %t4836, i64 5
  store i64 %t4850, ptr %t4851
  %t4852 = getelementptr i64, ptr %t4836, i64 6
  store i64 %t4826, ptr %t4852
  %t4853 = getelementptr i64, ptr %t4836, i64 7
  store i64 %t4838, ptr %t4853
  %t4854 = musttail call fastcc i64 @"scheme.base:code_1059"(i64 %t4838, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4854
}

define fastcc i64 @"scheme.base:code:str-concat-reverse"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4855 = icmp eq i64 %argc, 1
  br i1 %t4855, label %argok1318, label %arityerr1317
arityerr1317:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.395)
  unreachable
argok1318:
  %t4856 = load i64, ptr @"scheme.base:str-total-length"
  call void @rt_check_callable(i64 %t4856)
  %t4857 = call fastcc i64 @"scheme.base:code:str-total-length"(i64 %t4856, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4858 = call i64 @rt_make_string_fill(i64 %t4857, i64 8201)
  %t4859 = call ptr @rt_alloc_words(i64 3)
  %t4860 = ptrtoint ptr %t4859 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1057" to i64), ptr %t4859
  %t4861 = or i64 %t4860, 4
  %t4862 = getelementptr i64, ptr %t4859, i64 1
  store i64 %t4858, ptr %t4862
  %t4863 = getelementptr i64, ptr %t4859, i64 2
  store i64 %t4861, ptr %t4863
  %t4864 = call i64 @rt_string_length(i64 %t4858)
  %t4865 = musttail call fastcc i64 @"scheme.base:code_1057"(i64 %t4861, i64 2, i64 %a0, i64 %t4864, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4865
}

define fastcc i64 @"scheme.base:code:str-total-length"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4869 = icmp eq i64 %argc, 2
  br i1 %t4869, label %argok1320, label %arityerr1319
arityerr1319:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.397)
  unreachable
argok1320:
  %t4870 = call i64 @rt_null_p(i64 %a0)
  %t4871 = icmp ne i64 %t4870, 1
  br i1 %t4871, label %then1321, label %else1322
then1321:
  ret i64 %a1
else1322:
  %t4872 = call i64 @rt_cdr(i64 %a0)
  %t4873 = call i64 @rt_car(i64 %a0)
  %t4874 = call i64 @rt_string_length(i64 %t4873)
  %t4875 = or i64 %a1, %t4874
  %t4876 = and i64 %t4875, 7
  %t4877 = icmp eq i64 %t4876, 0
  br i1 %t4877, label %fixfast1323, label %fixslow1324
fixfast1323:
  %t4878 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t4874)
  %t4879 = extractvalue {i64, i1} %t4878, 0
  %t4880 = extractvalue {i64, i1} %t4878, 1
  br i1 %t4880, label %fixslow1324, label %fixmerge1325
fixslow1324:
  %t4881 = call i64 @rt_add(i64 %a1, i64 %t4874)
  br label %fixmerge1325
fixmerge1325:
  %t4882 = phi i64 [ %t4879, %fixfast1323 ], [ %t4881, %fixslow1324 ]
  %t4883 = load i64, ptr @"scheme.base:str-total-length"
  call void @rt_check_callable(i64 %t4883)
  %t4884 = musttail call fastcc i64 @"scheme.base:code:str-total-length"(i64 %t4883, i64 2, i64 %t4872, i64 %t4882, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4884
}

define fastcc i64 @"scheme.base:code_1079"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4888 = icmp eq i64 %argc, 1
  br i1 %t4888, label %argok1327, label %arityerr1326
arityerr1326:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.399)
  unreachable
argok1327:
  %t4889 = and i64 %self, -8
  %t4890 = inttoptr i64 %t4889 to ptr
  %t4891 = getelementptr i64, ptr %t4890, i64 1
  %t4892 = load i64, ptr %t4891
  %t4893 = or i64 %a0, %t4892
  %t4894 = and i64 %t4893, 7
  %t4895 = icmp eq i64 %t4894, 0
  br i1 %t4895, label %fixfast1328, label %fixslow1329
fixfast1328:
  %t4896 = icmp eq i64 %a0, %t4892
  %t4897 = select i1 %t4896, i64 257, i64 1
  br label %fixmerge1330
fixslow1329:
  %t4898 = call i64 @rt_num_eq(i64 %a0, i64 %t4892)
  br label %fixmerge1330
fixmerge1330:
  %t4899 = phi i64 [ %t4897, %fixfast1328 ], [ %t4898, %fixslow1329 ]
  %t4900 = icmp ne i64 %t4899, 1
  br i1 %t4900, label %then1331, label %else1332
then1331:
  %t4901 = load i64, ptr @"emit.internal:void"
  %t4902 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4901, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4902
else1332:
  %t4903 = and i64 %self, -8
  %t4904 = inttoptr i64 %t4903 to ptr
  %t4905 = getelementptr i64, ptr %t4904, i64 3
  %t4906 = load i64, ptr %t4905
  %t4907 = call i64 @rt_string_ref(i64 %t4906, i64 %a0)
  %t4908 = and i64 %self, -8
  %t4909 = inttoptr i64 %t4908 to ptr
  %t4910 = getelementptr i64, ptr %t4909, i64 2
  %t4911 = load i64, ptr %t4910
  call void @rt_check_callable(i64 %t4911)
  %t4912 = and i64 %t4911, -8
  %t4913 = inttoptr i64 %t4912 to ptr
  %t4914 = load i64, ptr %t4913
  %t4915 = inttoptr i64 %t4914 to ptr
  %t4916 = call fastcc i64%t4915(i64 %t4911, i64 1, i64 %t4907, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4917 = or i64 %a0, 8
  %t4918 = and i64 %t4917, 7
  %t4919 = icmp eq i64 %t4918, 0
  br i1 %t4919, label %fixfast1333, label %fixslow1334
fixfast1333:
  %t4920 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4921 = extractvalue {i64, i1} %t4920, 0
  %t4922 = extractvalue {i64, i1} %t4920, 1
  br i1 %t4922, label %fixslow1334, label %fixmerge1335
fixslow1334:
  %t4923 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1335
fixmerge1335:
  %t4924 = phi i64 [ %t4921, %fixfast1333 ], [ %t4923, %fixslow1334 ]
  %t4925 = musttail call fastcc i64 @"scheme.base:code_1079"(i64 %self, i64 1, i64 %t4924, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4925
}

define fastcc i64 @"scheme.base:code_1081"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4926 = icmp eq i64 %argc, 1
  br i1 %t4926, label %argok1337, label %arityerr1336
arityerr1336:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.401)
  unreachable
argok1337:
  %t4927 = and i64 %self, -8
  %t4928 = inttoptr i64 %t4927 to ptr
  %t4929 = getelementptr i64, ptr %t4928, i64 1
  %t4930 = load i64, ptr %t4929
  %t4931 = or i64 %a0, %t4930
  %t4932 = and i64 %t4931, 7
  %t4933 = icmp eq i64 %t4932, 0
  br i1 %t4933, label %fixfast1338, label %fixslow1339
fixfast1338:
  %t4934 = icmp eq i64 %a0, %t4930
  %t4935 = select i1 %t4934, i64 257, i64 1
  br label %fixmerge1340
fixslow1339:
  %t4936 = call i64 @rt_num_eq(i64 %a0, i64 %t4930)
  br label %fixmerge1340
fixmerge1340:
  %t4937 = phi i64 [ %t4935, %fixfast1338 ], [ %t4936, %fixslow1339 ]
  %t4938 = icmp ne i64 %t4937, 1
  br i1 %t4938, label %then1341, label %else1342
then1341:
  %t4939 = load i64, ptr @"emit.internal:void"
  %t4940 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4939, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4940
else1342:
  %t4941 = and i64 %self, -8
  %t4942 = inttoptr i64 %t4941 to ptr
  %t4943 = getelementptr i64, ptr %t4942, i64 3
  %t4944 = load i64, ptr %t4943
  %t4945 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t4945)
  %t4946 = call fastcc i64 @"scheme.base:code:str-nth"(i64 %t4945, i64 2, i64 %t4944, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4947 = and i64 %self, -8
  %t4948 = inttoptr i64 %t4947 to ptr
  %t4949 = getelementptr i64, ptr %t4948, i64 2
  %t4950 = load i64, ptr %t4949
  call void @rt_check_callable(i64 %t4950)
  %t4951 = and i64 %t4950, -8
  %t4952 = inttoptr i64 %t4951 to ptr
  %t4953 = load i64, ptr %t4952
  %t4954 = inttoptr i64 %t4953 to ptr
  %t4955 = call i64 @rt_list_length(i64 %t4946)
  %t4956 = add i64 0, %t4955
  %t4957 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t4946, i64 8)
  %t4969 = getelementptr i64, ptr %t4957, i64 0
  %t4961 = load i64, ptr %t4969
  %t4970 = getelementptr i64, ptr %t4957, i64 1
  %t4962 = load i64, ptr %t4970
  %t4971 = getelementptr i64, ptr %t4957, i64 2
  %t4963 = load i64, ptr %t4971
  %t4972 = getelementptr i64, ptr %t4957, i64 3
  %t4964 = load i64, ptr %t4972
  %t4973 = getelementptr i64, ptr %t4957, i64 4
  %t4965 = load i64, ptr %t4973
  %t4974 = getelementptr i64, ptr %t4957, i64 5
  %t4966 = load i64, ptr %t4974
  %t4975 = getelementptr i64, ptr %t4957, i64 6
  %t4967 = load i64, ptr %t4975
  %t4976 = getelementptr i64, ptr %t4957, i64 7
  %t4968 = load i64, ptr %t4976
  %t4958 = icmp sgt i64 %t4956, 8
  %t4959 = getelementptr i64, ptr %t4957, i64 8
  %t4960 = select i1 %t4958, ptr %t4959, ptr null
  %t4977 = call fastcc i64%t4954(i64 %t4950, i64 %t4956, i64 %t4961, i64 %t4962, i64 %t4963, i64 %t4964, i64 %t4965, i64 %t4966, i64 %t4967, i64 %t4968, ptr %t4960)
  %t4978 = or i64 %a0, 8
  %t4979 = and i64 %t4978, 7
  %t4980 = icmp eq i64 %t4979, 0
  br i1 %t4980, label %fixfast1343, label %fixslow1344
fixfast1343:
  %t4981 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4982 = extractvalue {i64, i1} %t4981, 0
  %t4983 = extractvalue {i64, i1} %t4981, 1
  br i1 %t4983, label %fixslow1344, label %fixmerge1345
fixslow1344:
  %t4984 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1345
fixmerge1345:
  %t4985 = phi i64 [ %t4982, %fixfast1343 ], [ %t4984, %fixslow1344 ]
  %t4986 = musttail call fastcc i64 @"scheme.base:code_1081"(i64 %self, i64 1, i64 %t4985, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4986
}

define fastcc i64 @"scheme.base:code:string-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t4987 = icmp sge i64 %argc, 2
  br i1 %t4987, label %argok1347, label %arityerr1346
arityerr1346:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.403)
  unreachable
argok1347:
  %t4988 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t4988
  %t4989 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t4989
  %t4990 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t4990
  %t4991 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t4991
  %t4992 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t4992
  %t4993 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t4993
  %t4994 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t4994
  %t4995 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t4995
  %t4996 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t4997 = call i64 @rt_null_p(i64 %t4996)
  %t4998 = icmp ne i64 %t4997, 1
  br i1 %t4998, label %then1348, label %else1349
then1348:
  %t4999 = call i64 @rt_string_length(i64 %a1)
  %t5000 = call ptr @rt_alloc_words(i64 5)
  %t5001 = ptrtoint ptr %t5000 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1079" to i64), ptr %t5000
  %t5002 = or i64 %t5001, 4
  %t5003 = getelementptr i64, ptr %t5000, i64 1
  store i64 %t4999, ptr %t5003
  %t5004 = getelementptr i64, ptr %t5000, i64 2
  store i64 %a0, ptr %t5004
  %t5005 = getelementptr i64, ptr %t5000, i64 3
  store i64 %a1, ptr %t5005
  %t5006 = getelementptr i64, ptr %t5000, i64 4
  store i64 %t5002, ptr %t5006
  %t5007 = musttail call fastcc i64 @"scheme.base:code_1079"(i64 %t5002, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5007
else1349:
  %t5008 = call i64 @rt_cons(i64 %a1, i64 %t4996)
  %t5009 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5009)
  %t5010 = call fastcc i64 @"scheme.base:code:str-min-len"(i64 %t5009, i64 1, i64 %t5008, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5011 = call ptr @rt_alloc_words(i64 5)
  %t5012 = ptrtoint ptr %t5011 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1081" to i64), ptr %t5011
  %t5013 = or i64 %t5012, 4
  %t5014 = getelementptr i64, ptr %t5011, i64 1
  store i64 %t5010, ptr %t5014
  %t5015 = getelementptr i64, ptr %t5011, i64 2
  store i64 %a0, ptr %t5015
  %t5016 = getelementptr i64, ptr %t5011, i64 3
  store i64 %t5008, ptr %t5016
  %t5017 = getelementptr i64, ptr %t5011, i64 4
  store i64 %t5013, ptr %t5017
  %t5018 = musttail call fastcc i64 @"scheme.base:code_1081"(i64 %t5013, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5018
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5019 = call i64 @rt_null_p(i64 2)
  %t5020 = icmp ne i64 %t5019, 1
  br i1 %t5020, label %then1350, label %else1351
then1350:
  %t5021 = call i64 @rt_string_length(i64 %a1)
  %t5022 = call ptr @rt_alloc_words(i64 5)
  %t5023 = ptrtoint ptr %t5022 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1079" to i64), ptr %t5022
  %t5024 = or i64 %t5023, 4
  %t5025 = getelementptr i64, ptr %t5022, i64 1
  store i64 %t5021, ptr %t5025
  %t5026 = getelementptr i64, ptr %t5022, i64 2
  store i64 %a0, ptr %t5026
  %t5027 = getelementptr i64, ptr %t5022, i64 3
  store i64 %a1, ptr %t5027
  %t5028 = getelementptr i64, ptr %t5022, i64 4
  store i64 %t5024, ptr %t5028
  %t5029 = musttail call fastcc i64 @"scheme.base:code_1079"(i64 %t5024, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5029
else1351:
  %t5030 = call i64 @rt_cons(i64 %a1, i64 2)
  %t5031 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5031)
  %t5032 = call fastcc i64 @"scheme.base:code:str-min-len"(i64 %t5031, i64 1, i64 %t5030, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5033 = call ptr @rt_alloc_words(i64 5)
  %t5034 = ptrtoint ptr %t5033 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1081" to i64), ptr %t5033
  %t5035 = or i64 %t5034, 4
  %t5036 = getelementptr i64, ptr %t5033, i64 1
  store i64 %t5032, ptr %t5036
  %t5037 = getelementptr i64, ptr %t5033, i64 2
  store i64 %a0, ptr %t5037
  %t5038 = getelementptr i64, ptr %t5033, i64 3
  store i64 %t5030, ptr %t5038
  %t5039 = getelementptr i64, ptr %t5033, i64 4
  store i64 %t5035, ptr %t5039
  %t5040 = musttail call fastcc i64 @"scheme.base:code_1081"(i64 %t5035, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5040
}

define fastcc i64 @"scheme.base:code:str-min-len"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5044 = icmp eq i64 %argc, 1
  br i1 %t5044, label %argok1353, label %arityerr1352
arityerr1352:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.405)
  unreachable
argok1353:
  %t5045 = call i64 @rt_cdr(i64 %a0)
  %t5046 = call i64 @rt_null_p(i64 %t5045)
  %t5047 = icmp ne i64 %t5046, 1
  br i1 %t5047, label %then1354, label %else1355
then1354:
  %t5048 = call i64 @rt_car(i64 %a0)
  %t5049 = call i64 @rt_string_length(i64 %t5048)
  ret i64 %t5049
else1355:
  %t5050 = call i64 @rt_car(i64 %a0)
  %t5051 = call i64 @rt_string_length(i64 %t5050)
  %t5052 = call i64 @rt_cdr(i64 %a0)
  %t5053 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5053)
  %t5054 = call fastcc i64 @"scheme.base:code:str-min-len"(i64 %t5053, i64 1, i64 %t5052, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5055 = or i64 %t5051, %t5054
  %t5056 = and i64 %t5055, 7
  %t5057 = icmp eq i64 %t5056, 0
  br i1 %t5057, label %fixfast1356, label %fixslow1357
fixfast1356:
  %t5058 = icmp slt i64 %t5051, %t5054
  %t5059 = select i1 %t5058, i64 257, i64 1
  br label %fixmerge1358
fixslow1357:
  %t5060 = call i64 @rt_lt(i64 %t5051, i64 %t5054)
  br label %fixmerge1358
fixmerge1358:
  %t5061 = phi i64 [ %t5059, %fixfast1356 ], [ %t5060, %fixslow1357 ]
  %t5062 = icmp ne i64 %t5061, 1
  br i1 %t5062, label %then1359, label %else1360
then1359:
  ret i64 %t5051
else1360:
  ret i64 %t5054
}

define fastcc i64 @"scheme.base:code:str-nth"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5066 = icmp eq i64 %argc, 2
  br i1 %t5066, label %argok1362, label %arityerr1361
arityerr1361:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.407)
  unreachable
argok1362:
  %t5067 = call i64 @rt_null_p(i64 %a0)
  %t5068 = icmp ne i64 %t5067, 1
  br i1 %t5068, label %then1363, label %else1364
then1363:
  ret i64 2
else1364:
  %t5069 = call i64 @rt_car(i64 %a0)
  %t5070 = call i64 @rt_string_ref(i64 %t5069, i64 %a1)
  %t5071 = call i64 @rt_cdr(i64 %a0)
  %t5072 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5072)
  %t5073 = call fastcc i64 @"scheme.base:code:str-nth"(i64 %t5072, i64 2, i64 %t5071, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5074 = call i64 @rt_cons(i64 %t5070, i64 %t5073)
  ret i64 %t5074
}

define fastcc i64 @"scheme.base:code_1103"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5078 = icmp eq i64 %argc, 1
  br i1 %t5078, label %argok1366, label %arityerr1365
arityerr1365:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.409)
  unreachable
argok1366:
  %t5079 = and i64 %self, -8
  %t5080 = inttoptr i64 %t5079 to ptr
  %t5081 = getelementptr i64, ptr %t5080, i64 1
  %t5082 = load i64, ptr %t5081
  %t5083 = or i64 %a0, %t5082
  %t5084 = and i64 %t5083, 7
  %t5085 = icmp eq i64 %t5084, 0
  br i1 %t5085, label %fixfast1367, label %fixslow1368
fixfast1367:
  %t5086 = icmp eq i64 %a0, %t5082
  %t5087 = select i1 %t5086, i64 257, i64 1
  br label %fixmerge1369
fixslow1368:
  %t5088 = call i64 @rt_num_eq(i64 %a0, i64 %t5082)
  br label %fixmerge1369
fixmerge1369:
  %t5089 = phi i64 [ %t5087, %fixfast1367 ], [ %t5088, %fixslow1368 ]
  %t5090 = icmp ne i64 %t5089, 1
  br i1 %t5090, label %then1370, label %else1371
then1370:
  %t5091 = load i64, ptr @"emit.internal:void"
  %t5092 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5091, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5092
else1371:
  %t5093 = and i64 %self, -8
  %t5094 = inttoptr i64 %t5093 to ptr
  %t5095 = getelementptr i64, ptr %t5094, i64 2
  %t5096 = load i64, ptr %t5095
  %t5097 = and i64 %self, -8
  %t5098 = inttoptr i64 %t5097 to ptr
  %t5099 = getelementptr i64, ptr %t5098, i64 3
  %t5100 = load i64, ptr %t5099
  %t5101 = call i64 @rt_string_set(i64 %t5096, i64 %a0, i64 %t5100)
  %t5102 = or i64 %a0, 8
  %t5103 = and i64 %t5102, 7
  %t5104 = icmp eq i64 %t5103, 0
  br i1 %t5104, label %fixfast1372, label %fixslow1373
fixfast1372:
  %t5105 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5106 = extractvalue {i64, i1} %t5105, 0
  %t5107 = extractvalue {i64, i1} %t5105, 1
  br i1 %t5107, label %fixslow1373, label %fixmerge1374
fixslow1373:
  %t5108 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1374
fixmerge1374:
  %t5109 = phi i64 [ %t5106, %fixfast1372 ], [ %t5108, %fixslow1373 ]
  %t5110 = musttail call fastcc i64 @"scheme.base:code_1103"(i64 %self, i64 1, i64 %t5109, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5110
}

define fastcc i64 @"scheme.base:code:string-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t5111 = icmp sge i64 %argc, 2
  br i1 %t5111, label %argok1376, label %arityerr1375
arityerr1375:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.411)
  unreachable
argok1376:
  %t5112 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t5112
  %t5113 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t5113
  %t5114 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t5114
  %t5115 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t5115
  %t5116 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t5116
  %t5117 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t5117
  %t5118 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t5118
  %t5119 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t5119
  %t5120 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %restspill, ptr %overflow)
  %t5121 = call i64 @rt_string_length(i64 %a0)
  %t5122 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5122)
  %t5123 = call fastcc i64 @"scheme.base:code:rng-start"(i64 %t5122, i64 1, i64 %t5120, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5124 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5124)
  %t5125 = call fastcc i64 @"scheme.base:code:rng-end"(i64 %t5124, i64 2, i64 %t5120, i64 %t5121, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5126 = load i64, ptr @.sym.slot.413
  %t5127 = icmp eq i64 %t5126, 0
  br i1 %t5127, label %intern1377, label %interned1378
intern1377:
  %t5128 = call i64 @rt_intern(ptr @.str.sym.412)
  store i64 %t5128, ptr @.sym.slot.413
  br label %interned1378
interned1378:
  %t5129 = phi i64 [ %t5126, %argok1376 ], [ %t5128, %intern1377 ]
  %t5130 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5130)
  %t5131 = call fastcc i64 @"scheme.base:code:rng-check"(i64 %t5130, i64 4, i64 %t5129, i64 %t5123, i64 %t5125, i64 %t5121, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5132 = ptrtoint ptr @.str.obj.415 to i64
  %t5133 = or i64 %t5132, 7
  %t5134 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t5134)
  %t5135 = call fastcc i64 @"scheme.base:code:mut-check"(i64 %t5134, i64 4, i64 %t5133, i64 %a0, i64 %t5123, i64 %t5125, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5136 = call ptr @rt_alloc_words(i64 5)
  %t5137 = ptrtoint ptr %t5136 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1103" to i64), ptr %t5136
  %t5138 = or i64 %t5137, 4
  %t5139 = getelementptr i64, ptr %t5136, i64 1
  store i64 %t5125, ptr %t5139
  %t5140 = getelementptr i64, ptr %t5136, i64 2
  store i64 %a0, ptr %t5140
  %t5141 = getelementptr i64, ptr %t5136, i64 3
  store i64 %a1, ptr %t5141
  %t5142 = getelementptr i64, ptr %t5136, i64 4
  store i64 %t5138, ptr %t5142
  %t5143 = musttail call fastcc i64 @"scheme.base:code_1103"(i64 %t5138, i64 1, i64 %t5123, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5143
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5144 = call i64 @rt_string_length(i64 %a0)
  %t5145 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5145)
  %t5146 = call fastcc i64 @"scheme.base:code:rng-start"(i64 %t5145, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5147 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5147)
  %t5148 = call fastcc i64 @"scheme.base:code:rng-end"(i64 %t5147, i64 2, i64 2, i64 %t5144, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5149 = load i64, ptr @.sym.slot.413
  %t5150 = icmp eq i64 %t5149, 0
  br i1 %t5150, label %intern1379, label %interned1380
intern1379:
  %t5151 = call i64 @rt_intern(ptr @.str.sym.412)
  store i64 %t5151, ptr @.sym.slot.413
  br label %interned1380
interned1380:
  %t5152 = phi i64 [ %t5149, %entry ], [ %t5151, %intern1379 ]
  %t5153 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5153)
  %t5154 = call fastcc i64 @"scheme.base:code:rng-check"(i64 %t5153, i64 4, i64 %t5152, i64 %t5146, i64 %t5148, i64 %t5144, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5155 = ptrtoint ptr @.str.obj.415 to i64
  %t5156 = or i64 %t5155, 7
  %t5157 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t5157)
  %t5158 = call fastcc i64 @"scheme.base:code:mut-check"(i64 %t5157, i64 4, i64 %t5156, i64 %a0, i64 %t5146, i64 %t5148, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5159 = call ptr @rt_alloc_words(i64 5)
  %t5160 = ptrtoint ptr %t5159 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1103" to i64), ptr %t5159
  %t5161 = or i64 %t5160, 4
  %t5162 = getelementptr i64, ptr %t5159, i64 1
  store i64 %t5148, ptr %t5162
  %t5163 = getelementptr i64, ptr %t5159, i64 2
  store i64 %a0, ptr %t5163
  %t5164 = getelementptr i64, ptr %t5159, i64 3
  store i64 %a1, ptr %t5164
  %t5165 = getelementptr i64, ptr %t5159, i64 4
  store i64 %t5161, ptr %t5165
  %t5166 = musttail call fastcc i64 @"scheme.base:code_1103"(i64 %t5161, i64 1, i64 %t5146, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5166
}

define fastcc i64 @"scheme.base:code_1123"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5170 = icmp eq i64 %argc, 1
  br i1 %t5170, label %argok1382, label %arityerr1381
arityerr1381:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.417)
  unreachable
argok1382:
  %t5171 = or i64 %a0, 0
  %t5172 = and i64 %t5171, 7
  %t5173 = icmp eq i64 %t5172, 0
  br i1 %t5173, label %fixfast1383, label %fixslow1384
fixfast1383:
  %t5174 = icmp slt i64 %a0, 0
  %t5175 = select i1 %t5174, i64 257, i64 1
  br label %fixmerge1385
fixslow1384:
  %t5176 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1385
fixmerge1385:
  %t5177 = phi i64 [ %t5175, %fixfast1383 ], [ %t5176, %fixslow1384 ]
  %t5178 = icmp ne i64 %t5177, 1
  br i1 %t5178, label %then1386, label %else1387
then1386:
  %t5179 = load i64, ptr @"emit.internal:void"
  %t5180 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5179, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5180
else1387:
  %t5181 = and i64 %self, -8
  %t5182 = inttoptr i64 %t5181 to ptr
  %t5183 = getelementptr i64, ptr %t5182, i64 1
  %t5184 = load i64, ptr %t5183
  %t5185 = and i64 %self, -8
  %t5186 = inttoptr i64 %t5185 to ptr
  %t5187 = getelementptr i64, ptr %t5186, i64 2
  %t5188 = load i64, ptr %t5187
  %t5189 = or i64 %t5188, %a0
  %t5190 = and i64 %t5189, 7
  %t5191 = icmp eq i64 %t5190, 0
  br i1 %t5191, label %fixfast1388, label %fixslow1389
fixfast1388:
  %t5192 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5188, i64 %a0)
  %t5193 = extractvalue {i64, i1} %t5192, 0
  %t5194 = extractvalue {i64, i1} %t5192, 1
  br i1 %t5194, label %fixslow1389, label %fixmerge1390
fixslow1389:
  %t5195 = call i64 @rt_add(i64 %t5188, i64 %a0)
  br label %fixmerge1390
fixmerge1390:
  %t5196 = phi i64 [ %t5193, %fixfast1388 ], [ %t5195, %fixslow1389 ]
  %t5197 = and i64 %self, -8
  %t5198 = inttoptr i64 %t5197 to ptr
  %t5199 = getelementptr i64, ptr %t5198, i64 3
  %t5200 = load i64, ptr %t5199
  %t5201 = and i64 %self, -8
  %t5202 = inttoptr i64 %t5201 to ptr
  %t5203 = getelementptr i64, ptr %t5202, i64 4
  %t5204 = load i64, ptr %t5203
  %t5205 = or i64 %t5204, %a0
  %t5206 = and i64 %t5205, 7
  %t5207 = icmp eq i64 %t5206, 0
  br i1 %t5207, label %fixfast1391, label %fixslow1392
fixfast1391:
  %t5208 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5204, i64 %a0)
  %t5209 = extractvalue {i64, i1} %t5208, 0
  %t5210 = extractvalue {i64, i1} %t5208, 1
  br i1 %t5210, label %fixslow1392, label %fixmerge1393
fixslow1392:
  %t5211 = call i64 @rt_add(i64 %t5204, i64 %a0)
  br label %fixmerge1393
fixmerge1393:
  %t5212 = phi i64 [ %t5209, %fixfast1391 ], [ %t5211, %fixslow1392 ]
  %t5213 = call i64 @rt_string_ref(i64 %t5200, i64 %t5212)
  %t5214 = call i64 @rt_string_set(i64 %t5184, i64 %t5196, i64 %t5213)
  %t5215 = or i64 %a0, 8
  %t5216 = and i64 %t5215, 7
  %t5217 = icmp eq i64 %t5216, 0
  br i1 %t5217, label %fixfast1394, label %fixslow1395
fixfast1394:
  %t5218 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t5219 = extractvalue {i64, i1} %t5218, 0
  %t5220 = extractvalue {i64, i1} %t5218, 1
  br i1 %t5220, label %fixslow1395, label %fixmerge1396
fixslow1395:
  %t5221 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1396
fixmerge1396:
  %t5222 = phi i64 [ %t5219, %fixfast1394 ], [ %t5221, %fixslow1395 ]
  %t5223 = musttail call fastcc i64 @"scheme.base:code_1123"(i64 %self, i64 1, i64 %t5222, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5223
}

define fastcc i64 @"scheme.base:code_1125"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5224 = icmp eq i64 %argc, 1
  br i1 %t5224, label %argok1398, label %arityerr1397
arityerr1397:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.419)
  unreachable
argok1398:
  %t5225 = and i64 %self, -8
  %t5226 = inttoptr i64 %t5225 to ptr
  %t5227 = getelementptr i64, ptr %t5226, i64 1
  %t5228 = load i64, ptr %t5227
  %t5229 = and i64 %self, -8
  %t5230 = inttoptr i64 %t5229 to ptr
  %t5231 = getelementptr i64, ptr %t5230, i64 2
  %t5232 = load i64, ptr %t5231
  %t5233 = or i64 %t5228, %t5232
  %t5234 = and i64 %t5233, 7
  %t5235 = icmp eq i64 %t5234, 0
  br i1 %t5235, label %fixfast1399, label %fixslow1400
fixfast1399:
  %t5236 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5228, i64 %t5232)
  %t5237 = extractvalue {i64, i1} %t5236, 0
  %t5238 = extractvalue {i64, i1} %t5236, 1
  br i1 %t5238, label %fixslow1400, label %fixmerge1401
fixslow1400:
  %t5239 = call i64 @rt_sub(i64 %t5228, i64 %t5232)
  br label %fixmerge1401
fixmerge1401:
  %t5240 = phi i64 [ %t5237, %fixfast1399 ], [ %t5239, %fixslow1400 ]
  %t5241 = or i64 %a0, %t5240
  %t5242 = and i64 %t5241, 7
  %t5243 = icmp eq i64 %t5242, 0
  br i1 %t5243, label %fixfast1402, label %fixslow1403
fixfast1402:
  %t5244 = icmp eq i64 %a0, %t5240
  %t5245 = select i1 %t5244, i64 257, i64 1
  br label %fixmerge1404
fixslow1403:
  %t5246 = call i64 @rt_num_eq(i64 %a0, i64 %t5240)
  br label %fixmerge1404
fixmerge1404:
  %t5247 = phi i64 [ %t5245, %fixfast1402 ], [ %t5246, %fixslow1403 ]
  %t5248 = icmp ne i64 %t5247, 1
  br i1 %t5248, label %then1405, label %else1406
then1405:
  %t5249 = load i64, ptr @"emit.internal:void"
  %t5250 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5249, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5250
else1406:
  %t5251 = and i64 %self, -8
  %t5252 = inttoptr i64 %t5251 to ptr
  %t5253 = getelementptr i64, ptr %t5252, i64 3
  %t5254 = load i64, ptr %t5253
  %t5255 = and i64 %self, -8
  %t5256 = inttoptr i64 %t5255 to ptr
  %t5257 = getelementptr i64, ptr %t5256, i64 4
  %t5258 = load i64, ptr %t5257
  %t5259 = or i64 %t5258, %a0
  %t5260 = and i64 %t5259, 7
  %t5261 = icmp eq i64 %t5260, 0
  br i1 %t5261, label %fixfast1407, label %fixslow1408
fixfast1407:
  %t5262 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5258, i64 %a0)
  %t5263 = extractvalue {i64, i1} %t5262, 0
  %t5264 = extractvalue {i64, i1} %t5262, 1
  br i1 %t5264, label %fixslow1408, label %fixmerge1409
fixslow1408:
  %t5265 = call i64 @rt_add(i64 %t5258, i64 %a0)
  br label %fixmerge1409
fixmerge1409:
  %t5266 = phi i64 [ %t5263, %fixfast1407 ], [ %t5265, %fixslow1408 ]
  %t5267 = and i64 %self, -8
  %t5268 = inttoptr i64 %t5267 to ptr
  %t5269 = getelementptr i64, ptr %t5268, i64 5
  %t5270 = load i64, ptr %t5269
  %t5271 = and i64 %self, -8
  %t5272 = inttoptr i64 %t5271 to ptr
  %t5273 = getelementptr i64, ptr %t5272, i64 2
  %t5274 = load i64, ptr %t5273
  %t5275 = or i64 %t5274, %a0
  %t5276 = and i64 %t5275, 7
  %t5277 = icmp eq i64 %t5276, 0
  br i1 %t5277, label %fixfast1410, label %fixslow1411
fixfast1410:
  %t5278 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5274, i64 %a0)
  %t5279 = extractvalue {i64, i1} %t5278, 0
  %t5280 = extractvalue {i64, i1} %t5278, 1
  br i1 %t5280, label %fixslow1411, label %fixmerge1412
fixslow1411:
  %t5281 = call i64 @rt_add(i64 %t5274, i64 %a0)
  br label %fixmerge1412
fixmerge1412:
  %t5282 = phi i64 [ %t5279, %fixfast1410 ], [ %t5281, %fixslow1411 ]
  %t5283 = call i64 @rt_string_ref(i64 %t5270, i64 %t5282)
  %t5284 = call i64 @rt_string_set(i64 %t5254, i64 %t5266, i64 %t5283)
  %t5285 = or i64 %a0, 8
  %t5286 = and i64 %t5285, 7
  %t5287 = icmp eq i64 %t5286, 0
  br i1 %t5287, label %fixfast1413, label %fixslow1414
fixfast1413:
  %t5288 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5289 = extractvalue {i64, i1} %t5288, 0
  %t5290 = extractvalue {i64, i1} %t5288, 1
  br i1 %t5290, label %fixslow1414, label %fixmerge1415
fixslow1414:
  %t5291 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1415
fixmerge1415:
  %t5292 = phi i64 [ %t5289, %fixfast1413 ], [ %t5291, %fixslow1414 ]
  %t5293 = musttail call fastcc i64 @"scheme.base:code_1125"(i64 %self, i64 1, i64 %t5292, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5293
}

define fastcc i64 @"scheme.base:code:string-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t5294 = icmp sge i64 %argc, 3
  br i1 %t5294, label %argok1417, label %arityerr1416
arityerr1416:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.421)
  unreachable
argok1417:
  %t5295 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t5295
  %t5296 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t5296
  %t5297 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t5297
  %t5298 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t5298
  %t5299 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t5299
  %t5300 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t5300
  %t5301 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t5301
  %t5302 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t5302
  %t5303 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %restspill, ptr %overflow)
  %t5304 = call i64 @rt_string_length(i64 %a2)
  %t5305 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5305)
  %t5306 = call fastcc i64 @"scheme.base:code:rng-start"(i64 %t5305, i64 1, i64 %t5303, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5307 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5307)
  %t5308 = call fastcc i64 @"scheme.base:code:rng-end"(i64 %t5307, i64 2, i64 %t5303, i64 %t5304, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5309 = load i64, ptr @.sym.slot.423
  %t5310 = icmp eq i64 %t5309, 0
  br i1 %t5310, label %intern1418, label %interned1419
intern1418:
  %t5311 = call i64 @rt_intern(ptr @.str.sym.422)
  store i64 %t5311, ptr @.sym.slot.423
  br label %interned1419
interned1419:
  %t5312 = phi i64 [ %t5309, %argok1417 ], [ %t5311, %intern1418 ]
  %t5313 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5313)
  %t5314 = call fastcc i64 @"scheme.base:code:rng-check"(i64 %t5313, i64 4, i64 %t5312, i64 %t5306, i64 %t5308, i64 %t5304, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5315 = load i64, ptr @.sym.slot.423
  %t5316 = icmp eq i64 %t5315, 0
  br i1 %t5316, label %intern1420, label %interned1421
intern1420:
  %t5317 = call i64 @rt_intern(ptr @.str.sym.422)
  store i64 %t5317, ptr @.sym.slot.423
  br label %interned1421
interned1421:
  %t5318 = phi i64 [ %t5315, %interned1419 ], [ %t5317, %intern1420 ]
  %t5319 = or i64 %t5308, %t5306
  %t5320 = and i64 %t5319, 7
  %t5321 = icmp eq i64 %t5320, 0
  br i1 %t5321, label %fixfast1422, label %fixslow1423
fixfast1422:
  %t5322 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5308, i64 %t5306)
  %t5323 = extractvalue {i64, i1} %t5322, 0
  %t5324 = extractvalue {i64, i1} %t5322, 1
  br i1 %t5324, label %fixslow1423, label %fixmerge1424
fixslow1423:
  %t5325 = call i64 @rt_sub(i64 %t5308, i64 %t5306)
  br label %fixmerge1424
fixmerge1424:
  %t5326 = phi i64 [ %t5323, %fixfast1422 ], [ %t5325, %fixslow1423 ]
  %t5327 = or i64 %a1, %t5326
  %t5328 = and i64 %t5327, 7
  %t5329 = icmp eq i64 %t5328, 0
  br i1 %t5329, label %fixfast1425, label %fixslow1426
fixfast1425:
  %t5330 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t5326)
  %t5331 = extractvalue {i64, i1} %t5330, 0
  %t5332 = extractvalue {i64, i1} %t5330, 1
  br i1 %t5332, label %fixslow1426, label %fixmerge1427
fixslow1426:
  %t5333 = call i64 @rt_add(i64 %a1, i64 %t5326)
  br label %fixmerge1427
fixmerge1427:
  %t5334 = phi i64 [ %t5331, %fixfast1425 ], [ %t5333, %fixslow1426 ]
  %t5335 = call i64 @rt_string_length(i64 %a0)
  %t5336 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5336)
  %t5337 = call fastcc i64 @"scheme.base:code:rng-check"(i64 %t5336, i64 4, i64 %t5318, i64 %a1, i64 %t5334, i64 %t5335, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5338 = ptrtoint ptr @.str.obj.425 to i64
  %t5339 = or i64 %t5338, 7
  %t5340 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t5340)
  %t5341 = call fastcc i64 @"scheme.base:code:mut-check"(i64 %t5340, i64 4, i64 %t5339, i64 %a0, i64 %t5306, i64 %t5308, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5342 = or i64 %t5306, %a1
  %t5343 = and i64 %t5342, 7
  %t5344 = icmp eq i64 %t5343, 0
  br i1 %t5344, label %fixfast1428, label %fixslow1429
fixfast1428:
  %t5345 = icmp slt i64 %t5306, %a1
  %t5346 = select i1 %t5345, i64 257, i64 1
  br label %fixmerge1430
fixslow1429:
  %t5347 = call i64 @rt_lt(i64 %t5306, i64 %a1)
  br label %fixmerge1430
fixmerge1430:
  %t5348 = phi i64 [ %t5346, %fixfast1428 ], [ %t5347, %fixslow1429 ]
  %t5349 = icmp ne i64 %t5348, 1
  br i1 %t5349, label %then1431, label %else1432
then1431:
  %t5350 = call ptr @rt_alloc_words(i64 6)
  %t5351 = ptrtoint ptr %t5350 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1123" to i64), ptr %t5350
  %t5352 = or i64 %t5351, 4
  %t5353 = getelementptr i64, ptr %t5350, i64 1
  store i64 %a0, ptr %t5353
  %t5354 = getelementptr i64, ptr %t5350, i64 2
  store i64 %a1, ptr %t5354
  %t5355 = getelementptr i64, ptr %t5350, i64 3
  store i64 %a2, ptr %t5355
  %t5356 = getelementptr i64, ptr %t5350, i64 4
  store i64 %t5306, ptr %t5356
  %t5357 = getelementptr i64, ptr %t5350, i64 5
  store i64 %t5352, ptr %t5357
  %t5358 = or i64 %t5308, %t5306
  %t5359 = and i64 %t5358, 7
  %t5360 = icmp eq i64 %t5359, 0
  br i1 %t5360, label %fixfast1433, label %fixslow1434
fixfast1433:
  %t5361 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5308, i64 %t5306)
  %t5362 = extractvalue {i64, i1} %t5361, 0
  %t5363 = extractvalue {i64, i1} %t5361, 1
  br i1 %t5363, label %fixslow1434, label %fixmerge1435
fixslow1434:
  %t5364 = call i64 @rt_sub(i64 %t5308, i64 %t5306)
  br label %fixmerge1435
fixmerge1435:
  %t5365 = phi i64 [ %t5362, %fixfast1433 ], [ %t5364, %fixslow1434 ]
  %t5366 = or i64 %t5365, 8
  %t5367 = and i64 %t5366, 7
  %t5368 = icmp eq i64 %t5367, 0
  br i1 %t5368, label %fixfast1436, label %fixslow1437
fixfast1436:
  %t5369 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5365, i64 8)
  %t5370 = extractvalue {i64, i1} %t5369, 0
  %t5371 = extractvalue {i64, i1} %t5369, 1
  br i1 %t5371, label %fixslow1437, label %fixmerge1438
fixslow1437:
  %t5372 = call i64 @rt_sub(i64 %t5365, i64 8)
  br label %fixmerge1438
fixmerge1438:
  %t5373 = phi i64 [ %t5370, %fixfast1436 ], [ %t5372, %fixslow1437 ]
  %t5374 = musttail call fastcc i64 @"scheme.base:code_1123"(i64 %t5352, i64 1, i64 %t5373, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5374
else1432:
  %t5375 = call ptr @rt_alloc_words(i64 7)
  %t5376 = ptrtoint ptr %t5375 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1125" to i64), ptr %t5375
  %t5377 = or i64 %t5376, 4
  %t5378 = getelementptr i64, ptr %t5375, i64 1
  store i64 %t5308, ptr %t5378
  %t5379 = getelementptr i64, ptr %t5375, i64 2
  store i64 %t5306, ptr %t5379
  %t5380 = getelementptr i64, ptr %t5375, i64 3
  store i64 %a0, ptr %t5380
  %t5381 = getelementptr i64, ptr %t5375, i64 4
  store i64 %a1, ptr %t5381
  %t5382 = getelementptr i64, ptr %t5375, i64 5
  store i64 %a2, ptr %t5382
  %t5383 = getelementptr i64, ptr %t5375, i64 6
  store i64 %t5377, ptr %t5383
  %t5384 = musttail call fastcc i64 @"scheme.base:code_1125"(i64 %t5377, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5384
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5385 = call i64 @rt_string_length(i64 %a2)
  %t5386 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5386)
  %t5387 = call fastcc i64 @"scheme.base:code:rng-start"(i64 %t5386, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5388 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5388)
  %t5389 = call fastcc i64 @"scheme.base:code:rng-end"(i64 %t5388, i64 2, i64 2, i64 %t5385, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5390 = load i64, ptr @.sym.slot.423
  %t5391 = icmp eq i64 %t5390, 0
  br i1 %t5391, label %intern1439, label %interned1440
intern1439:
  %t5392 = call i64 @rt_intern(ptr @.str.sym.422)
  store i64 %t5392, ptr @.sym.slot.423
  br label %interned1440
interned1440:
  %t5393 = phi i64 [ %t5390, %entry ], [ %t5392, %intern1439 ]
  %t5394 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5394)
  %t5395 = call fastcc i64 @"scheme.base:code:rng-check"(i64 %t5394, i64 4, i64 %t5393, i64 %t5387, i64 %t5389, i64 %t5385, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5396 = load i64, ptr @.sym.slot.423
  %t5397 = icmp eq i64 %t5396, 0
  br i1 %t5397, label %intern1441, label %interned1442
intern1441:
  %t5398 = call i64 @rt_intern(ptr @.str.sym.422)
  store i64 %t5398, ptr @.sym.slot.423
  br label %interned1442
interned1442:
  %t5399 = phi i64 [ %t5396, %interned1440 ], [ %t5398, %intern1441 ]
  %t5400 = or i64 %t5389, %t5387
  %t5401 = and i64 %t5400, 7
  %t5402 = icmp eq i64 %t5401, 0
  br i1 %t5402, label %fixfast1443, label %fixslow1444
fixfast1443:
  %t5403 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5389, i64 %t5387)
  %t5404 = extractvalue {i64, i1} %t5403, 0
  %t5405 = extractvalue {i64, i1} %t5403, 1
  br i1 %t5405, label %fixslow1444, label %fixmerge1445
fixslow1444:
  %t5406 = call i64 @rt_sub(i64 %t5389, i64 %t5387)
  br label %fixmerge1445
fixmerge1445:
  %t5407 = phi i64 [ %t5404, %fixfast1443 ], [ %t5406, %fixslow1444 ]
  %t5408 = or i64 %a1, %t5407
  %t5409 = and i64 %t5408, 7
  %t5410 = icmp eq i64 %t5409, 0
  br i1 %t5410, label %fixfast1446, label %fixslow1447
fixfast1446:
  %t5411 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t5407)
  %t5412 = extractvalue {i64, i1} %t5411, 0
  %t5413 = extractvalue {i64, i1} %t5411, 1
  br i1 %t5413, label %fixslow1447, label %fixmerge1448
fixslow1447:
  %t5414 = call i64 @rt_add(i64 %a1, i64 %t5407)
  br label %fixmerge1448
fixmerge1448:
  %t5415 = phi i64 [ %t5412, %fixfast1446 ], [ %t5414, %fixslow1447 ]
  %t5416 = call i64 @rt_string_length(i64 %a0)
  %t5417 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5417)
  %t5418 = call fastcc i64 @"scheme.base:code:rng-check"(i64 %t5417, i64 4, i64 %t5399, i64 %a1, i64 %t5415, i64 %t5416, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5419 = ptrtoint ptr @.str.obj.425 to i64
  %t5420 = or i64 %t5419, 7
  %t5421 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t5421)
  %t5422 = call fastcc i64 @"scheme.base:code:mut-check"(i64 %t5421, i64 4, i64 %t5420, i64 %a0, i64 %t5387, i64 %t5389, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5423 = or i64 %t5387, %a1
  %t5424 = and i64 %t5423, 7
  %t5425 = icmp eq i64 %t5424, 0
  br i1 %t5425, label %fixfast1449, label %fixslow1450
fixfast1449:
  %t5426 = icmp slt i64 %t5387, %a1
  %t5427 = select i1 %t5426, i64 257, i64 1
  br label %fixmerge1451
fixslow1450:
  %t5428 = call i64 @rt_lt(i64 %t5387, i64 %a1)
  br label %fixmerge1451
fixmerge1451:
  %t5429 = phi i64 [ %t5427, %fixfast1449 ], [ %t5428, %fixslow1450 ]
  %t5430 = icmp ne i64 %t5429, 1
  br i1 %t5430, label %then1452, label %else1453
then1452:
  %t5431 = call ptr @rt_alloc_words(i64 6)
  %t5432 = ptrtoint ptr %t5431 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1123" to i64), ptr %t5431
  %t5433 = or i64 %t5432, 4
  %t5434 = getelementptr i64, ptr %t5431, i64 1
  store i64 %a0, ptr %t5434
  %t5435 = getelementptr i64, ptr %t5431, i64 2
  store i64 %a1, ptr %t5435
  %t5436 = getelementptr i64, ptr %t5431, i64 3
  store i64 %a2, ptr %t5436
  %t5437 = getelementptr i64, ptr %t5431, i64 4
  store i64 %t5387, ptr %t5437
  %t5438 = getelementptr i64, ptr %t5431, i64 5
  store i64 %t5433, ptr %t5438
  %t5439 = or i64 %t5389, %t5387
  %t5440 = and i64 %t5439, 7
  %t5441 = icmp eq i64 %t5440, 0
  br i1 %t5441, label %fixfast1454, label %fixslow1455
fixfast1454:
  %t5442 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5389, i64 %t5387)
  %t5443 = extractvalue {i64, i1} %t5442, 0
  %t5444 = extractvalue {i64, i1} %t5442, 1
  br i1 %t5444, label %fixslow1455, label %fixmerge1456
fixslow1455:
  %t5445 = call i64 @rt_sub(i64 %t5389, i64 %t5387)
  br label %fixmerge1456
fixmerge1456:
  %t5446 = phi i64 [ %t5443, %fixfast1454 ], [ %t5445, %fixslow1455 ]
  %t5447 = or i64 %t5446, 8
  %t5448 = and i64 %t5447, 7
  %t5449 = icmp eq i64 %t5448, 0
  br i1 %t5449, label %fixfast1457, label %fixslow1458
fixfast1457:
  %t5450 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5446, i64 8)
  %t5451 = extractvalue {i64, i1} %t5450, 0
  %t5452 = extractvalue {i64, i1} %t5450, 1
  br i1 %t5452, label %fixslow1458, label %fixmerge1459
fixslow1458:
  %t5453 = call i64 @rt_sub(i64 %t5446, i64 8)
  br label %fixmerge1459
fixmerge1459:
  %t5454 = phi i64 [ %t5451, %fixfast1457 ], [ %t5453, %fixslow1458 ]
  %t5455 = musttail call fastcc i64 @"scheme.base:code_1123"(i64 %t5433, i64 1, i64 %t5454, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5455
else1453:
  %t5456 = call ptr @rt_alloc_words(i64 7)
  %t5457 = ptrtoint ptr %t5456 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1125" to i64), ptr %t5456
  %t5458 = or i64 %t5457, 4
  %t5459 = getelementptr i64, ptr %t5456, i64 1
  store i64 %t5389, ptr %t5459
  %t5460 = getelementptr i64, ptr %t5456, i64 2
  store i64 %t5387, ptr %t5460
  %t5461 = getelementptr i64, ptr %t5456, i64 3
  store i64 %a0, ptr %t5461
  %t5462 = getelementptr i64, ptr %t5456, i64 4
  store i64 %a1, ptr %t5462
  %t5463 = getelementptr i64, ptr %t5456, i64 5
  store i64 %a2, ptr %t5463
  %t5464 = getelementptr i64, ptr %t5456, i64 6
  store i64 %t5458, ptr %t5464
  %t5465 = musttail call fastcc i64 @"scheme.base:code_1125"(i64 %t5458, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5465
}

define fastcc i64 @"scheme.base:code_1138"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5469 = icmp eq i64 %argc, 1
  br i1 %t5469, label %argok1461, label %arityerr1460
arityerr1460:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.427)
  unreachable
argok1461:
  %t5470 = and i64 %self, -8
  %t5471 = inttoptr i64 %t5470 to ptr
  %t5472 = getelementptr i64, ptr %t5471, i64 1
  %t5473 = load i64, ptr %t5472
  %t5474 = or i64 %a0, %t5473
  %t5475 = and i64 %t5474, 7
  %t5476 = icmp eq i64 %t5475, 0
  br i1 %t5476, label %fixfast1462, label %fixslow1463
fixfast1462:
  %t5477 = icmp eq i64 %a0, %t5473
  %t5478 = select i1 %t5477, i64 257, i64 1
  br label %fixmerge1464
fixslow1463:
  %t5479 = call i64 @rt_num_eq(i64 %a0, i64 %t5473)
  br label %fixmerge1464
fixmerge1464:
  %t5480 = phi i64 [ %t5478, %fixfast1462 ], [ %t5479, %fixslow1463 ]
  %t5481 = icmp ne i64 %t5480, 1
  br i1 %t5481, label %then1465, label %else1466
then1465:
  %t5482 = and i64 %self, -8
  %t5483 = inttoptr i64 %t5482 to ptr
  %t5484 = getelementptr i64, ptr %t5483, i64 2
  %t5485 = load i64, ptr %t5484
  ret i64 %t5485
else1466:
  %t5486 = and i64 %self, -8
  %t5487 = inttoptr i64 %t5486 to ptr
  %t5488 = getelementptr i64, ptr %t5487, i64 2
  %t5489 = load i64, ptr %t5488
  %t5490 = and i64 %self, -8
  %t5491 = inttoptr i64 %t5490 to ptr
  %t5492 = getelementptr i64, ptr %t5491, i64 3
  %t5493 = load i64, ptr %t5492
  %t5494 = or i64 %a0, %t5493
  %t5495 = and i64 %t5494, 7
  %t5496 = icmp eq i64 %t5495, 0
  br i1 %t5496, label %fixfast1467, label %fixslow1468
fixfast1467:
  %t5497 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t5493)
  %t5498 = extractvalue {i64, i1} %t5497, 0
  %t5499 = extractvalue {i64, i1} %t5497, 1
  br i1 %t5499, label %fixslow1468, label %fixmerge1469
fixslow1468:
  %t5500 = call i64 @rt_sub(i64 %a0, i64 %t5493)
  br label %fixmerge1469
fixmerge1469:
  %t5501 = phi i64 [ %t5498, %fixfast1467 ], [ %t5500, %fixslow1468 ]
  %t5502 = and i64 %self, -8
  %t5503 = inttoptr i64 %t5502 to ptr
  %t5504 = getelementptr i64, ptr %t5503, i64 4
  %t5505 = load i64, ptr %t5504
  %t5506 = call i64 @rt_bytevector_u8_ref(i64 %t5505, i64 %a0)
  %t5507 = call i64 @rt_bytevector_u8_set(i64 %t5489, i64 %t5501, i64 %t5506)
  %t5508 = or i64 %a0, 8
  %t5509 = and i64 %t5508, 7
  %t5510 = icmp eq i64 %t5509, 0
  br i1 %t5510, label %fixfast1470, label %fixslow1471
fixfast1470:
  %t5511 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5512 = extractvalue {i64, i1} %t5511, 0
  %t5513 = extractvalue {i64, i1} %t5511, 1
  br i1 %t5513, label %fixslow1471, label %fixmerge1472
fixslow1471:
  %t5514 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1472
fixmerge1472:
  %t5515 = phi i64 [ %t5512, %fixfast1470 ], [ %t5514, %fixslow1471 ]
  %t5516 = musttail call fastcc i64 @"scheme.base:code_1138"(i64 %self, i64 1, i64 %t5515, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5516
}

define fastcc i64 @"scheme.base:code:bytevector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t5517 = icmp sge i64 %argc, 1
  br i1 %t5517, label %argok1474, label %arityerr1473
arityerr1473:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.429)
  unreachable
argok1474:
  %t5518 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t5518
  %t5519 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t5519
  %t5520 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t5520
  %t5521 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t5521
  %t5522 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t5522
  %t5523 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t5523
  %t5524 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t5524
  %t5525 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t5525
  %t5526 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t5527 = call i64 @rt_bytevector_length(i64 %a0)
  %t5528 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5528)
  %t5529 = call fastcc i64 @"scheme.base:code:rng-start"(i64 %t5528, i64 1, i64 %t5526, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5530 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5530)
  %t5531 = call fastcc i64 @"scheme.base:code:rng-end"(i64 %t5530, i64 2, i64 %t5526, i64 %t5527, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5532 = load i64, ptr @.sym.slot.431
  %t5533 = icmp eq i64 %t5532, 0
  br i1 %t5533, label %intern1475, label %interned1476
intern1475:
  %t5534 = call i64 @rt_intern(ptr @.str.sym.430)
  store i64 %t5534, ptr @.sym.slot.431
  br label %interned1476
interned1476:
  %t5535 = phi i64 [ %t5532, %argok1474 ], [ %t5534, %intern1475 ]
  %t5536 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5536)
  %t5537 = call fastcc i64 @"scheme.base:code:rng-check"(i64 %t5536, i64 4, i64 %t5535, i64 %t5529, i64 %t5531, i64 %t5527, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5538 = or i64 %t5531, %t5529
  %t5539 = and i64 %t5538, 7
  %t5540 = icmp eq i64 %t5539, 0
  br i1 %t5540, label %fixfast1477, label %fixslow1478
fixfast1477:
  %t5541 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5531, i64 %t5529)
  %t5542 = extractvalue {i64, i1} %t5541, 0
  %t5543 = extractvalue {i64, i1} %t5541, 1
  br i1 %t5543, label %fixslow1478, label %fixmerge1479
fixslow1478:
  %t5544 = call i64 @rt_sub(i64 %t5531, i64 %t5529)
  br label %fixmerge1479
fixmerge1479:
  %t5545 = phi i64 [ %t5542, %fixfast1477 ], [ %t5544, %fixslow1478 ]
  %t5546 = call i64 @rt_make_bytevector(i64 %t5545, i64 0)
  %t5547 = call ptr @rt_alloc_words(i64 6)
  %t5548 = ptrtoint ptr %t5547 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1138" to i64), ptr %t5547
  %t5549 = or i64 %t5548, 4
  %t5550 = getelementptr i64, ptr %t5547, i64 1
  store i64 %t5531, ptr %t5550
  %t5551 = getelementptr i64, ptr %t5547, i64 2
  store i64 %t5546, ptr %t5551
  %t5552 = getelementptr i64, ptr %t5547, i64 3
  store i64 %t5529, ptr %t5552
  %t5553 = getelementptr i64, ptr %t5547, i64 4
  store i64 %a0, ptr %t5553
  %t5554 = getelementptr i64, ptr %t5547, i64 5
  store i64 %t5549, ptr %t5554
  %t5555 = musttail call fastcc i64 @"scheme.base:code_1138"(i64 %t5549, i64 1, i64 %t5529, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5555
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5556 = call i64 @rt_bytevector_length(i64 %a0)
  %t5557 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5557)
  %t5558 = call fastcc i64 @"scheme.base:code:rng-start"(i64 %t5557, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5559 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5559)
  %t5560 = call fastcc i64 @"scheme.base:code:rng-end"(i64 %t5559, i64 2, i64 2, i64 %t5556, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5561 = load i64, ptr @.sym.slot.431
  %t5562 = icmp eq i64 %t5561, 0
  br i1 %t5562, label %intern1480, label %interned1481
intern1480:
  %t5563 = call i64 @rt_intern(ptr @.str.sym.430)
  store i64 %t5563, ptr @.sym.slot.431
  br label %interned1481
interned1481:
  %t5564 = phi i64 [ %t5561, %entry ], [ %t5563, %intern1480 ]
  %t5565 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5565)
  %t5566 = call fastcc i64 @"scheme.base:code:rng-check"(i64 %t5565, i64 4, i64 %t5564, i64 %t5558, i64 %t5560, i64 %t5556, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5567 = or i64 %t5560, %t5558
  %t5568 = and i64 %t5567, 7
  %t5569 = icmp eq i64 %t5568, 0
  br i1 %t5569, label %fixfast1482, label %fixslow1483
fixfast1482:
  %t5570 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5560, i64 %t5558)
  %t5571 = extractvalue {i64, i1} %t5570, 0
  %t5572 = extractvalue {i64, i1} %t5570, 1
  br i1 %t5572, label %fixslow1483, label %fixmerge1484
fixslow1483:
  %t5573 = call i64 @rt_sub(i64 %t5560, i64 %t5558)
  br label %fixmerge1484
fixmerge1484:
  %t5574 = phi i64 [ %t5571, %fixfast1482 ], [ %t5573, %fixslow1483 ]
  %t5575 = call i64 @rt_make_bytevector(i64 %t5574, i64 0)
  %t5576 = call ptr @rt_alloc_words(i64 6)
  %t5577 = ptrtoint ptr %t5576 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1138" to i64), ptr %t5576
  %t5578 = or i64 %t5577, 4
  %t5579 = getelementptr i64, ptr %t5576, i64 1
  store i64 %t5560, ptr %t5579
  %t5580 = getelementptr i64, ptr %t5576, i64 2
  store i64 %t5575, ptr %t5580
  %t5581 = getelementptr i64, ptr %t5576, i64 3
  store i64 %t5558, ptr %t5581
  %t5582 = getelementptr i64, ptr %t5576, i64 4
  store i64 %a0, ptr %t5582
  %t5583 = getelementptr i64, ptr %t5576, i64 5
  store i64 %t5578, ptr %t5583
  %t5584 = musttail call fastcc i64 @"scheme.base:code_1138"(i64 %t5578, i64 1, i64 %t5558, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5584
}

define fastcc i64 @"scheme.base:code_1158"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5588 = icmp eq i64 %argc, 1
  br i1 %t5588, label %argok1486, label %arityerr1485
arityerr1485:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.433)
  unreachable
argok1486:
  %t5589 = or i64 %a0, 0
  %t5590 = and i64 %t5589, 7
  %t5591 = icmp eq i64 %t5590, 0
  br i1 %t5591, label %fixfast1487, label %fixslow1488
fixfast1487:
  %t5592 = icmp slt i64 %a0, 0
  %t5593 = select i1 %t5592, i64 257, i64 1
  br label %fixmerge1489
fixslow1488:
  %t5594 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1489
fixmerge1489:
  %t5595 = phi i64 [ %t5593, %fixfast1487 ], [ %t5594, %fixslow1488 ]
  %t5596 = icmp ne i64 %t5595, 1
  br i1 %t5596, label %then1490, label %else1491
then1490:
  %t5597 = load i64, ptr @"emit.internal:void"
  %t5598 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5597, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5598
else1491:
  %t5599 = and i64 %self, -8
  %t5600 = inttoptr i64 %t5599 to ptr
  %t5601 = getelementptr i64, ptr %t5600, i64 1
  %t5602 = load i64, ptr %t5601
  %t5603 = and i64 %self, -8
  %t5604 = inttoptr i64 %t5603 to ptr
  %t5605 = getelementptr i64, ptr %t5604, i64 2
  %t5606 = load i64, ptr %t5605
  %t5607 = or i64 %t5606, %a0
  %t5608 = and i64 %t5607, 7
  %t5609 = icmp eq i64 %t5608, 0
  br i1 %t5609, label %fixfast1492, label %fixslow1493
fixfast1492:
  %t5610 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5606, i64 %a0)
  %t5611 = extractvalue {i64, i1} %t5610, 0
  %t5612 = extractvalue {i64, i1} %t5610, 1
  br i1 %t5612, label %fixslow1493, label %fixmerge1494
fixslow1493:
  %t5613 = call i64 @rt_add(i64 %t5606, i64 %a0)
  br label %fixmerge1494
fixmerge1494:
  %t5614 = phi i64 [ %t5611, %fixfast1492 ], [ %t5613, %fixslow1493 ]
  %t5615 = and i64 %self, -8
  %t5616 = inttoptr i64 %t5615 to ptr
  %t5617 = getelementptr i64, ptr %t5616, i64 3
  %t5618 = load i64, ptr %t5617
  %t5619 = and i64 %self, -8
  %t5620 = inttoptr i64 %t5619 to ptr
  %t5621 = getelementptr i64, ptr %t5620, i64 4
  %t5622 = load i64, ptr %t5621
  %t5623 = or i64 %t5622, %a0
  %t5624 = and i64 %t5623, 7
  %t5625 = icmp eq i64 %t5624, 0
  br i1 %t5625, label %fixfast1495, label %fixslow1496
fixfast1495:
  %t5626 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5622, i64 %a0)
  %t5627 = extractvalue {i64, i1} %t5626, 0
  %t5628 = extractvalue {i64, i1} %t5626, 1
  br i1 %t5628, label %fixslow1496, label %fixmerge1497
fixslow1496:
  %t5629 = call i64 @rt_add(i64 %t5622, i64 %a0)
  br label %fixmerge1497
fixmerge1497:
  %t5630 = phi i64 [ %t5627, %fixfast1495 ], [ %t5629, %fixslow1496 ]
  %t5631 = call i64 @rt_bytevector_u8_ref(i64 %t5618, i64 %t5630)
  %t5632 = call i64 @rt_bytevector_u8_set(i64 %t5602, i64 %t5614, i64 %t5631)
  %t5633 = or i64 %a0, 8
  %t5634 = and i64 %t5633, 7
  %t5635 = icmp eq i64 %t5634, 0
  br i1 %t5635, label %fixfast1498, label %fixslow1499
fixfast1498:
  %t5636 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t5637 = extractvalue {i64, i1} %t5636, 0
  %t5638 = extractvalue {i64, i1} %t5636, 1
  br i1 %t5638, label %fixslow1499, label %fixmerge1500
fixslow1499:
  %t5639 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1500
fixmerge1500:
  %t5640 = phi i64 [ %t5637, %fixfast1498 ], [ %t5639, %fixslow1499 ]
  %t5641 = musttail call fastcc i64 @"scheme.base:code_1158"(i64 %self, i64 1, i64 %t5640, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5641
}

define fastcc i64 @"scheme.base:code_1160"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5642 = icmp eq i64 %argc, 1
  br i1 %t5642, label %argok1502, label %arityerr1501
arityerr1501:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.435)
  unreachable
argok1502:
  %t5643 = and i64 %self, -8
  %t5644 = inttoptr i64 %t5643 to ptr
  %t5645 = getelementptr i64, ptr %t5644, i64 1
  %t5646 = load i64, ptr %t5645
  %t5647 = and i64 %self, -8
  %t5648 = inttoptr i64 %t5647 to ptr
  %t5649 = getelementptr i64, ptr %t5648, i64 2
  %t5650 = load i64, ptr %t5649
  %t5651 = or i64 %t5646, %t5650
  %t5652 = and i64 %t5651, 7
  %t5653 = icmp eq i64 %t5652, 0
  br i1 %t5653, label %fixfast1503, label %fixslow1504
fixfast1503:
  %t5654 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5646, i64 %t5650)
  %t5655 = extractvalue {i64, i1} %t5654, 0
  %t5656 = extractvalue {i64, i1} %t5654, 1
  br i1 %t5656, label %fixslow1504, label %fixmerge1505
fixslow1504:
  %t5657 = call i64 @rt_sub(i64 %t5646, i64 %t5650)
  br label %fixmerge1505
fixmerge1505:
  %t5658 = phi i64 [ %t5655, %fixfast1503 ], [ %t5657, %fixslow1504 ]
  %t5659 = or i64 %a0, %t5658
  %t5660 = and i64 %t5659, 7
  %t5661 = icmp eq i64 %t5660, 0
  br i1 %t5661, label %fixfast1506, label %fixslow1507
fixfast1506:
  %t5662 = icmp eq i64 %a0, %t5658
  %t5663 = select i1 %t5662, i64 257, i64 1
  br label %fixmerge1508
fixslow1507:
  %t5664 = call i64 @rt_num_eq(i64 %a0, i64 %t5658)
  br label %fixmerge1508
fixmerge1508:
  %t5665 = phi i64 [ %t5663, %fixfast1506 ], [ %t5664, %fixslow1507 ]
  %t5666 = icmp ne i64 %t5665, 1
  br i1 %t5666, label %then1509, label %else1510
then1509:
  %t5667 = load i64, ptr @"emit.internal:void"
  %t5668 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5667, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5668
else1510:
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
  br i1 %t5679, label %fixfast1511, label %fixslow1512
fixfast1511:
  %t5680 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5676, i64 %a0)
  %t5681 = extractvalue {i64, i1} %t5680, 0
  %t5682 = extractvalue {i64, i1} %t5680, 1
  br i1 %t5682, label %fixslow1512, label %fixmerge1513
fixslow1512:
  %t5683 = call i64 @rt_add(i64 %t5676, i64 %a0)
  br label %fixmerge1513
fixmerge1513:
  %t5684 = phi i64 [ %t5681, %fixfast1511 ], [ %t5683, %fixslow1512 ]
  %t5685 = and i64 %self, -8
  %t5686 = inttoptr i64 %t5685 to ptr
  %t5687 = getelementptr i64, ptr %t5686, i64 5
  %t5688 = load i64, ptr %t5687
  %t5689 = and i64 %self, -8
  %t5690 = inttoptr i64 %t5689 to ptr
  %t5691 = getelementptr i64, ptr %t5690, i64 2
  %t5692 = load i64, ptr %t5691
  %t5693 = or i64 %t5692, %a0
  %t5694 = and i64 %t5693, 7
  %t5695 = icmp eq i64 %t5694, 0
  br i1 %t5695, label %fixfast1514, label %fixslow1515
fixfast1514:
  %t5696 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5692, i64 %a0)
  %t5697 = extractvalue {i64, i1} %t5696, 0
  %t5698 = extractvalue {i64, i1} %t5696, 1
  br i1 %t5698, label %fixslow1515, label %fixmerge1516
fixslow1515:
  %t5699 = call i64 @rt_add(i64 %t5692, i64 %a0)
  br label %fixmerge1516
fixmerge1516:
  %t5700 = phi i64 [ %t5697, %fixfast1514 ], [ %t5699, %fixslow1515 ]
  %t5701 = call i64 @rt_bytevector_u8_ref(i64 %t5688, i64 %t5700)
  %t5702 = call i64 @rt_bytevector_u8_set(i64 %t5672, i64 %t5684, i64 %t5701)
  %t5703 = or i64 %a0, 8
  %t5704 = and i64 %t5703, 7
  %t5705 = icmp eq i64 %t5704, 0
  br i1 %t5705, label %fixfast1517, label %fixslow1518
fixfast1517:
  %t5706 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5707 = extractvalue {i64, i1} %t5706, 0
  %t5708 = extractvalue {i64, i1} %t5706, 1
  br i1 %t5708, label %fixslow1518, label %fixmerge1519
fixslow1518:
  %t5709 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1519
fixmerge1519:
  %t5710 = phi i64 [ %t5707, %fixfast1517 ], [ %t5709, %fixslow1518 ]
  %t5711 = musttail call fastcc i64 @"scheme.base:code_1160"(i64 %self, i64 1, i64 %t5710, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5711
}

define fastcc i64 @"scheme.base:code:bytevector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t5712 = icmp sge i64 %argc, 3
  br i1 %t5712, label %argok1521, label %arityerr1520
arityerr1520:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.437)
  unreachable
argok1521:
  %t5713 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t5713
  %t5714 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t5714
  %t5715 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t5715
  %t5716 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t5716
  %t5717 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t5717
  %t5718 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t5718
  %t5719 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t5719
  %t5720 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t5720
  %t5721 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %restspill, ptr %overflow)
  %t5722 = call i64 @rt_bytevector_length(i64 %a2)
  %t5723 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5723)
  %t5724 = call fastcc i64 @"scheme.base:code:rng-start"(i64 %t5723, i64 1, i64 %t5721, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5725 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5725)
  %t5726 = call fastcc i64 @"scheme.base:code:rng-end"(i64 %t5725, i64 2, i64 %t5721, i64 %t5722, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5727 = load i64, ptr @.sym.slot.439
  %t5728 = icmp eq i64 %t5727, 0
  br i1 %t5728, label %intern1522, label %interned1523
intern1522:
  %t5729 = call i64 @rt_intern(ptr @.str.sym.438)
  store i64 %t5729, ptr @.sym.slot.439
  br label %interned1523
interned1523:
  %t5730 = phi i64 [ %t5727, %argok1521 ], [ %t5729, %intern1522 ]
  %t5731 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5731)
  %t5732 = call fastcc i64 @"scheme.base:code:rng-check"(i64 %t5731, i64 4, i64 %t5730, i64 %t5724, i64 %t5726, i64 %t5722, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5733 = load i64, ptr @.sym.slot.439
  %t5734 = icmp eq i64 %t5733, 0
  br i1 %t5734, label %intern1524, label %interned1525
intern1524:
  %t5735 = call i64 @rt_intern(ptr @.str.sym.438)
  store i64 %t5735, ptr @.sym.slot.439
  br label %interned1525
interned1525:
  %t5736 = phi i64 [ %t5733, %interned1523 ], [ %t5735, %intern1524 ]
  %t5737 = or i64 %t5726, %t5724
  %t5738 = and i64 %t5737, 7
  %t5739 = icmp eq i64 %t5738, 0
  br i1 %t5739, label %fixfast1526, label %fixslow1527
fixfast1526:
  %t5740 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5726, i64 %t5724)
  %t5741 = extractvalue {i64, i1} %t5740, 0
  %t5742 = extractvalue {i64, i1} %t5740, 1
  br i1 %t5742, label %fixslow1527, label %fixmerge1528
fixslow1527:
  %t5743 = call i64 @rt_sub(i64 %t5726, i64 %t5724)
  br label %fixmerge1528
fixmerge1528:
  %t5744 = phi i64 [ %t5741, %fixfast1526 ], [ %t5743, %fixslow1527 ]
  %t5745 = or i64 %a1, %t5744
  %t5746 = and i64 %t5745, 7
  %t5747 = icmp eq i64 %t5746, 0
  br i1 %t5747, label %fixfast1529, label %fixslow1530
fixfast1529:
  %t5748 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t5744)
  %t5749 = extractvalue {i64, i1} %t5748, 0
  %t5750 = extractvalue {i64, i1} %t5748, 1
  br i1 %t5750, label %fixslow1530, label %fixmerge1531
fixslow1530:
  %t5751 = call i64 @rt_add(i64 %a1, i64 %t5744)
  br label %fixmerge1531
fixmerge1531:
  %t5752 = phi i64 [ %t5749, %fixfast1529 ], [ %t5751, %fixslow1530 ]
  %t5753 = call i64 @rt_bytevector_length(i64 %a0)
  %t5754 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5754)
  %t5755 = call fastcc i64 @"scheme.base:code:rng-check"(i64 %t5754, i64 4, i64 %t5736, i64 %a1, i64 %t5752, i64 %t5753, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5756 = ptrtoint ptr @.str.obj.441 to i64
  %t5757 = or i64 %t5756, 7
  %t5758 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t5758)
  %t5759 = call fastcc i64 @"scheme.base:code:mut-check"(i64 %t5758, i64 4, i64 %t5757, i64 %a0, i64 %t5724, i64 %t5726, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5760 = or i64 %t5724, %a1
  %t5761 = and i64 %t5760, 7
  %t5762 = icmp eq i64 %t5761, 0
  br i1 %t5762, label %fixfast1532, label %fixslow1533
fixfast1532:
  %t5763 = icmp slt i64 %t5724, %a1
  %t5764 = select i1 %t5763, i64 257, i64 1
  br label %fixmerge1534
fixslow1533:
  %t5765 = call i64 @rt_lt(i64 %t5724, i64 %a1)
  br label %fixmerge1534
fixmerge1534:
  %t5766 = phi i64 [ %t5764, %fixfast1532 ], [ %t5765, %fixslow1533 ]
  %t5767 = icmp ne i64 %t5766, 1
  br i1 %t5767, label %then1535, label %else1536
then1535:
  %t5768 = call ptr @rt_alloc_words(i64 6)
  %t5769 = ptrtoint ptr %t5768 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1158" to i64), ptr %t5768
  %t5770 = or i64 %t5769, 4
  %t5771 = getelementptr i64, ptr %t5768, i64 1
  store i64 %a0, ptr %t5771
  %t5772 = getelementptr i64, ptr %t5768, i64 2
  store i64 %a1, ptr %t5772
  %t5773 = getelementptr i64, ptr %t5768, i64 3
  store i64 %a2, ptr %t5773
  %t5774 = getelementptr i64, ptr %t5768, i64 4
  store i64 %t5724, ptr %t5774
  %t5775 = getelementptr i64, ptr %t5768, i64 5
  store i64 %t5770, ptr %t5775
  %t5776 = or i64 %t5726, %t5724
  %t5777 = and i64 %t5776, 7
  %t5778 = icmp eq i64 %t5777, 0
  br i1 %t5778, label %fixfast1537, label %fixslow1538
fixfast1537:
  %t5779 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5726, i64 %t5724)
  %t5780 = extractvalue {i64, i1} %t5779, 0
  %t5781 = extractvalue {i64, i1} %t5779, 1
  br i1 %t5781, label %fixslow1538, label %fixmerge1539
fixslow1538:
  %t5782 = call i64 @rt_sub(i64 %t5726, i64 %t5724)
  br label %fixmerge1539
fixmerge1539:
  %t5783 = phi i64 [ %t5780, %fixfast1537 ], [ %t5782, %fixslow1538 ]
  %t5784 = or i64 %t5783, 8
  %t5785 = and i64 %t5784, 7
  %t5786 = icmp eq i64 %t5785, 0
  br i1 %t5786, label %fixfast1540, label %fixslow1541
fixfast1540:
  %t5787 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5783, i64 8)
  %t5788 = extractvalue {i64, i1} %t5787, 0
  %t5789 = extractvalue {i64, i1} %t5787, 1
  br i1 %t5789, label %fixslow1541, label %fixmerge1542
fixslow1541:
  %t5790 = call i64 @rt_sub(i64 %t5783, i64 8)
  br label %fixmerge1542
fixmerge1542:
  %t5791 = phi i64 [ %t5788, %fixfast1540 ], [ %t5790, %fixslow1541 ]
  %t5792 = musttail call fastcc i64 @"scheme.base:code_1158"(i64 %t5770, i64 1, i64 %t5791, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5792
else1536:
  %t5793 = call ptr @rt_alloc_words(i64 7)
  %t5794 = ptrtoint ptr %t5793 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1160" to i64), ptr %t5793
  %t5795 = or i64 %t5794, 4
  %t5796 = getelementptr i64, ptr %t5793, i64 1
  store i64 %t5726, ptr %t5796
  %t5797 = getelementptr i64, ptr %t5793, i64 2
  store i64 %t5724, ptr %t5797
  %t5798 = getelementptr i64, ptr %t5793, i64 3
  store i64 %a0, ptr %t5798
  %t5799 = getelementptr i64, ptr %t5793, i64 4
  store i64 %a1, ptr %t5799
  %t5800 = getelementptr i64, ptr %t5793, i64 5
  store i64 %a2, ptr %t5800
  %t5801 = getelementptr i64, ptr %t5793, i64 6
  store i64 %t5795, ptr %t5801
  %t5802 = musttail call fastcc i64 @"scheme.base:code_1160"(i64 %t5795, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5802
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5803 = call i64 @rt_bytevector_length(i64 %a2)
  %t5804 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5804)
  %t5805 = call fastcc i64 @"scheme.base:code:rng-start"(i64 %t5804, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5806 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5806)
  %t5807 = call fastcc i64 @"scheme.base:code:rng-end"(i64 %t5806, i64 2, i64 2, i64 %t5803, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5808 = load i64, ptr @.sym.slot.439
  %t5809 = icmp eq i64 %t5808, 0
  br i1 %t5809, label %intern1543, label %interned1544
intern1543:
  %t5810 = call i64 @rt_intern(ptr @.str.sym.438)
  store i64 %t5810, ptr @.sym.slot.439
  br label %interned1544
interned1544:
  %t5811 = phi i64 [ %t5808, %entry ], [ %t5810, %intern1543 ]
  %t5812 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5812)
  %t5813 = call fastcc i64 @"scheme.base:code:rng-check"(i64 %t5812, i64 4, i64 %t5811, i64 %t5805, i64 %t5807, i64 %t5803, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5814 = load i64, ptr @.sym.slot.439
  %t5815 = icmp eq i64 %t5814, 0
  br i1 %t5815, label %intern1545, label %interned1546
intern1545:
  %t5816 = call i64 @rt_intern(ptr @.str.sym.438)
  store i64 %t5816, ptr @.sym.slot.439
  br label %interned1546
interned1546:
  %t5817 = phi i64 [ %t5814, %interned1544 ], [ %t5816, %intern1545 ]
  %t5818 = or i64 %t5807, %t5805
  %t5819 = and i64 %t5818, 7
  %t5820 = icmp eq i64 %t5819, 0
  br i1 %t5820, label %fixfast1547, label %fixslow1548
fixfast1547:
  %t5821 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5807, i64 %t5805)
  %t5822 = extractvalue {i64, i1} %t5821, 0
  %t5823 = extractvalue {i64, i1} %t5821, 1
  br i1 %t5823, label %fixslow1548, label %fixmerge1549
fixslow1548:
  %t5824 = call i64 @rt_sub(i64 %t5807, i64 %t5805)
  br label %fixmerge1549
fixmerge1549:
  %t5825 = phi i64 [ %t5822, %fixfast1547 ], [ %t5824, %fixslow1548 ]
  %t5826 = or i64 %a1, %t5825
  %t5827 = and i64 %t5826, 7
  %t5828 = icmp eq i64 %t5827, 0
  br i1 %t5828, label %fixfast1550, label %fixslow1551
fixfast1550:
  %t5829 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t5825)
  %t5830 = extractvalue {i64, i1} %t5829, 0
  %t5831 = extractvalue {i64, i1} %t5829, 1
  br i1 %t5831, label %fixslow1551, label %fixmerge1552
fixslow1551:
  %t5832 = call i64 @rt_add(i64 %a1, i64 %t5825)
  br label %fixmerge1552
fixmerge1552:
  %t5833 = phi i64 [ %t5830, %fixfast1550 ], [ %t5832, %fixslow1551 ]
  %t5834 = call i64 @rt_bytevector_length(i64 %a0)
  %t5835 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5835)
  %t5836 = call fastcc i64 @"scheme.base:code:rng-check"(i64 %t5835, i64 4, i64 %t5817, i64 %a1, i64 %t5833, i64 %t5834, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5837 = ptrtoint ptr @.str.obj.441 to i64
  %t5838 = or i64 %t5837, 7
  %t5839 = load i64, ptr @"scheme.base:mut-check"
  call void @rt_check_callable(i64 %t5839)
  %t5840 = call fastcc i64 @"scheme.base:code:mut-check"(i64 %t5839, i64 4, i64 %t5838, i64 %a0, i64 %t5805, i64 %t5807, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5841 = or i64 %t5805, %a1
  %t5842 = and i64 %t5841, 7
  %t5843 = icmp eq i64 %t5842, 0
  br i1 %t5843, label %fixfast1553, label %fixslow1554
fixfast1553:
  %t5844 = icmp slt i64 %t5805, %a1
  %t5845 = select i1 %t5844, i64 257, i64 1
  br label %fixmerge1555
fixslow1554:
  %t5846 = call i64 @rt_lt(i64 %t5805, i64 %a1)
  br label %fixmerge1555
fixmerge1555:
  %t5847 = phi i64 [ %t5845, %fixfast1553 ], [ %t5846, %fixslow1554 ]
  %t5848 = icmp ne i64 %t5847, 1
  br i1 %t5848, label %then1556, label %else1557
then1556:
  %t5849 = call ptr @rt_alloc_words(i64 6)
  %t5850 = ptrtoint ptr %t5849 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1158" to i64), ptr %t5849
  %t5851 = or i64 %t5850, 4
  %t5852 = getelementptr i64, ptr %t5849, i64 1
  store i64 %a0, ptr %t5852
  %t5853 = getelementptr i64, ptr %t5849, i64 2
  store i64 %a1, ptr %t5853
  %t5854 = getelementptr i64, ptr %t5849, i64 3
  store i64 %a2, ptr %t5854
  %t5855 = getelementptr i64, ptr %t5849, i64 4
  store i64 %t5805, ptr %t5855
  %t5856 = getelementptr i64, ptr %t5849, i64 5
  store i64 %t5851, ptr %t5856
  %t5857 = or i64 %t5807, %t5805
  %t5858 = and i64 %t5857, 7
  %t5859 = icmp eq i64 %t5858, 0
  br i1 %t5859, label %fixfast1558, label %fixslow1559
fixfast1558:
  %t5860 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5807, i64 %t5805)
  %t5861 = extractvalue {i64, i1} %t5860, 0
  %t5862 = extractvalue {i64, i1} %t5860, 1
  br i1 %t5862, label %fixslow1559, label %fixmerge1560
fixslow1559:
  %t5863 = call i64 @rt_sub(i64 %t5807, i64 %t5805)
  br label %fixmerge1560
fixmerge1560:
  %t5864 = phi i64 [ %t5861, %fixfast1558 ], [ %t5863, %fixslow1559 ]
  %t5865 = or i64 %t5864, 8
  %t5866 = and i64 %t5865, 7
  %t5867 = icmp eq i64 %t5866, 0
  br i1 %t5867, label %fixfast1561, label %fixslow1562
fixfast1561:
  %t5868 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5864, i64 8)
  %t5869 = extractvalue {i64, i1} %t5868, 0
  %t5870 = extractvalue {i64, i1} %t5868, 1
  br i1 %t5870, label %fixslow1562, label %fixmerge1563
fixslow1562:
  %t5871 = call i64 @rt_sub(i64 %t5864, i64 8)
  br label %fixmerge1563
fixmerge1563:
  %t5872 = phi i64 [ %t5869, %fixfast1561 ], [ %t5871, %fixslow1562 ]
  %t5873 = musttail call fastcc i64 @"scheme.base:code_1158"(i64 %t5851, i64 1, i64 %t5872, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5873
else1557:
  %t5874 = call ptr @rt_alloc_words(i64 7)
  %t5875 = ptrtoint ptr %t5874 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1160" to i64), ptr %t5874
  %t5876 = or i64 %t5875, 4
  %t5877 = getelementptr i64, ptr %t5874, i64 1
  store i64 %t5807, ptr %t5877
  %t5878 = getelementptr i64, ptr %t5874, i64 2
  store i64 %t5805, ptr %t5878
  %t5879 = getelementptr i64, ptr %t5874, i64 3
  store i64 %a0, ptr %t5879
  %t5880 = getelementptr i64, ptr %t5874, i64 4
  store i64 %a1, ptr %t5880
  %t5881 = getelementptr i64, ptr %t5874, i64 5
  store i64 %a2, ptr %t5881
  %t5882 = getelementptr i64, ptr %t5874, i64 6
  store i64 %t5876, ptr %t5882
  %t5883 = musttail call fastcc i64 @"scheme.base:code_1160"(i64 %t5876, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5883
}

define fastcc i64 @"scheme.base:code_1176"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5887 = icmp eq i64 %argc, 1
  br i1 %t5887, label %argok1565, label %arityerr1564
arityerr1564:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.443)
  unreachable
argok1565:
  %t5888 = and i64 %self, -8
  %t5889 = inttoptr i64 %t5888 to ptr
  %t5890 = getelementptr i64, ptr %t5889, i64 1
  %t5891 = load i64, ptr %t5890
  %t5892 = or i64 %a0, %t5891
  %t5893 = and i64 %t5892, 7
  %t5894 = icmp eq i64 %t5893, 0
  br i1 %t5894, label %fixfast1566, label %fixslow1567
fixfast1566:
  %t5895 = icmp eq i64 %a0, %t5891
  %t5896 = select i1 %t5895, i64 257, i64 1
  br label %fixmerge1568
fixslow1567:
  %t5897 = call i64 @rt_num_eq(i64 %a0, i64 %t5891)
  br label %fixmerge1568
fixmerge1568:
  %t5898 = phi i64 [ %t5896, %fixfast1566 ], [ %t5897, %fixslow1567 ]
  %t5899 = icmp ne i64 %t5898, 1
  br i1 %t5899, label %then1569, label %else1570
then1569:
  %t5900 = and i64 %self, -8
  %t5901 = inttoptr i64 %t5900 to ptr
  %t5902 = getelementptr i64, ptr %t5901, i64 3
  %t5903 = load i64, ptr %t5902
  %t5904 = call i64 @rt_cdr(i64 %t5903)
  %t5905 = and i64 %self, -8
  %t5906 = inttoptr i64 %t5905 to ptr
  %t5907 = getelementptr i64, ptr %t5906, i64 4
  %t5908 = load i64, ptr %t5907
  %t5909 = and i64 %self, -8
  %t5910 = inttoptr i64 %t5909 to ptr
  %t5911 = getelementptr i64, ptr %t5910, i64 1
  %t5912 = load i64, ptr %t5911
  %t5913 = or i64 %t5908, %t5912
  %t5914 = and i64 %t5913, 7
  %t5915 = icmp eq i64 %t5914, 0
  br i1 %t5915, label %fixfast1571, label %fixslow1572
fixfast1571:
  %t5916 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5908, i64 %t5912)
  %t5917 = extractvalue {i64, i1} %t5916, 0
  %t5918 = extractvalue {i64, i1} %t5916, 1
  br i1 %t5918, label %fixslow1572, label %fixmerge1573
fixslow1572:
  %t5919 = call i64 @rt_add(i64 %t5908, i64 %t5912)
  br label %fixmerge1573
fixmerge1573:
  %t5920 = phi i64 [ %t5917, %fixfast1571 ], [ %t5919, %fixslow1572 ]
  %t5921 = and i64 %self, -8
  %t5922 = inttoptr i64 %t5921 to ptr
  %t5923 = getelementptr i64, ptr %t5922, i64 2
  %t5924 = load i64, ptr %t5923
  %t5925 = musttail call fastcc i64 @"scheme.base:code_1174"(i64 %t5924, i64 2, i64 %t5904, i64 %t5920, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5925
else1570:
  %t5926 = and i64 %self, -8
  %t5927 = inttoptr i64 %t5926 to ptr
  %t5928 = getelementptr i64, ptr %t5927, i64 5
  %t5929 = load i64, ptr %t5928
  %t5930 = and i64 %self, -8
  %t5931 = inttoptr i64 %t5930 to ptr
  %t5932 = getelementptr i64, ptr %t5931, i64 4
  %t5933 = load i64, ptr %t5932
  %t5934 = or i64 %t5933, %a0
  %t5935 = and i64 %t5934, 7
  %t5936 = icmp eq i64 %t5935, 0
  br i1 %t5936, label %fixfast1574, label %fixslow1575
fixfast1574:
  %t5937 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5933, i64 %a0)
  %t5938 = extractvalue {i64, i1} %t5937, 0
  %t5939 = extractvalue {i64, i1} %t5937, 1
  br i1 %t5939, label %fixslow1575, label %fixmerge1576
fixslow1575:
  %t5940 = call i64 @rt_add(i64 %t5933, i64 %a0)
  br label %fixmerge1576
fixmerge1576:
  %t5941 = phi i64 [ %t5938, %fixfast1574 ], [ %t5940, %fixslow1575 ]
  %t5942 = and i64 %self, -8
  %t5943 = inttoptr i64 %t5942 to ptr
  %t5944 = getelementptr i64, ptr %t5943, i64 6
  %t5945 = load i64, ptr %t5944
  %t5946 = call i64 @rt_bytevector_u8_ref(i64 %t5945, i64 %a0)
  %t5947 = call i64 @rt_bytevector_u8_set(i64 %t5929, i64 %t5941, i64 %t5946)
  %t5948 = or i64 %a0, 8
  %t5949 = and i64 %t5948, 7
  %t5950 = icmp eq i64 %t5949, 0
  br i1 %t5950, label %fixfast1577, label %fixslow1578
fixfast1577:
  %t5951 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5952 = extractvalue {i64, i1} %t5951, 0
  %t5953 = extractvalue {i64, i1} %t5951, 1
  br i1 %t5953, label %fixslow1578, label %fixmerge1579
fixslow1578:
  %t5954 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1579
fixmerge1579:
  %t5955 = phi i64 [ %t5952, %fixfast1577 ], [ %t5954, %fixslow1578 ]
  %t5956 = musttail call fastcc i64 @"scheme.base:code_1176"(i64 %self, i64 1, i64 %t5955, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5956
}

define fastcc i64 @"scheme.base:code_1174"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5957 = icmp eq i64 %argc, 2
  br i1 %t5957, label %argok1581, label %arityerr1580
arityerr1580:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.445)
  unreachable
argok1581:
  %t5958 = call i64 @rt_null_p(i64 %a0)
  %t5959 = icmp ne i64 %t5958, 1
  br i1 %t5959, label %then1582, label %else1583
then1582:
  %t5960 = and i64 %self, -8
  %t5961 = inttoptr i64 %t5960 to ptr
  %t5962 = getelementptr i64, ptr %t5961, i64 1
  %t5963 = load i64, ptr %t5962
  ret i64 %t5963
else1583:
  %t5964 = call i64 @rt_car(i64 %a0)
  %t5965 = call i64 @rt_bytevector_length(i64 %t5964)
  %t5966 = call ptr @rt_alloc_words(i64 8)
  %t5967 = ptrtoint ptr %t5966 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1176" to i64), ptr %t5966
  %t5968 = or i64 %t5967, 4
  %t5969 = getelementptr i64, ptr %t5966, i64 1
  store i64 %t5965, ptr %t5969
  %t5970 = and i64 %self, -8
  %t5971 = inttoptr i64 %t5970 to ptr
  %t5972 = getelementptr i64, ptr %t5971, i64 2
  %t5973 = load i64, ptr %t5972
  %t5974 = getelementptr i64, ptr %t5966, i64 2
  store i64 %t5973, ptr %t5974
  %t5975 = getelementptr i64, ptr %t5966, i64 3
  store i64 %a0, ptr %t5975
  %t5976 = getelementptr i64, ptr %t5966, i64 4
  store i64 %a1, ptr %t5976
  %t5977 = and i64 %self, -8
  %t5978 = inttoptr i64 %t5977 to ptr
  %t5979 = getelementptr i64, ptr %t5978, i64 1
  %t5980 = load i64, ptr %t5979
  %t5981 = getelementptr i64, ptr %t5966, i64 5
  store i64 %t5980, ptr %t5981
  %t5982 = getelementptr i64, ptr %t5966, i64 6
  store i64 %t5964, ptr %t5982
  %t5983 = getelementptr i64, ptr %t5966, i64 7
  store i64 %t5968, ptr %t5983
  %t5984 = musttail call fastcc i64 @"scheme.base:code_1176"(i64 %t5968, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5984
}

define fastcc i64 @"scheme.base:code:bytevector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t5985 = icmp sge i64 %argc, 0
  br i1 %t5985, label %argok1585, label %arityerr1584
arityerr1584:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.447)
  unreachable
argok1585:
  %t5986 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t5986
  %t5987 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t5987
  %t5988 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t5988
  %t5989 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t5989
  %t5990 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t5990
  %t5991 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t5991
  %t5992 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t5992
  %t5993 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t5993
  %t5994 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t5995 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t5995)
  %t5996 = call fastcc i64 @"scheme.base:code:bv-total"(i64 %t5995, i64 1, i64 %t5994, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5997 = call i64 @rt_make_bytevector(i64 %t5996, i64 0)
  %t5998 = call ptr @rt_alloc_words(i64 3)
  %t5999 = ptrtoint ptr %t5998 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1174" to i64), ptr %t5998
  %t6000 = or i64 %t5999, 4
  %t6001 = getelementptr i64, ptr %t5998, i64 1
  store i64 %t5997, ptr %t6001
  %t6002 = getelementptr i64, ptr %t5998, i64 2
  store i64 %t6000, ptr %t6002
  %t6003 = musttail call fastcc i64 @"scheme.base:code_1174"(i64 %t6000, i64 2, i64 %t5994, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6003
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6004 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6004)
  %t6005 = call fastcc i64 @"scheme.base:code:bv-total"(i64 %t6004, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6006 = call i64 @rt_make_bytevector(i64 %t6005, i64 0)
  %t6007 = call ptr @rt_alloc_words(i64 3)
  %t6008 = ptrtoint ptr %t6007 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1174" to i64), ptr %t6007
  %t6009 = or i64 %t6008, 4
  %t6010 = getelementptr i64, ptr %t6007, i64 1
  store i64 %t6006, ptr %t6010
  %t6011 = getelementptr i64, ptr %t6007, i64 2
  store i64 %t6009, ptr %t6011
  %t6012 = musttail call fastcc i64 @"scheme.base:code_1174"(i64 %t6009, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6012
}

define fastcc i64 @"scheme.base:code:bv-total"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6016 = icmp eq i64 %argc, 1
  br i1 %t6016, label %argok1587, label %arityerr1586
arityerr1586:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.449)
  unreachable
argok1587:
  %t6017 = call i64 @rt_null_p(i64 %a0)
  %t6018 = icmp ne i64 %t6017, 1
  br i1 %t6018, label %then1588, label %else1589
then1588:
  ret i64 0
else1589:
  %t6019 = call i64 @rt_car(i64 %a0)
  %t6020 = call i64 @rt_bytevector_length(i64 %t6019)
  %t6021 = call i64 @rt_cdr(i64 %a0)
  %t6022 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6022)
  %t6023 = call fastcc i64 @"scheme.base:code:bv-total"(i64 %t6022, i64 1, i64 %t6021, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6024 = or i64 %t6020, %t6023
  %t6025 = and i64 %t6024, 7
  %t6026 = icmp eq i64 %t6025, 0
  br i1 %t6026, label %fixfast1590, label %fixslow1591
fixfast1590:
  %t6027 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6020, i64 %t6023)
  %t6028 = extractvalue {i64, i1} %t6027, 0
  %t6029 = extractvalue {i64, i1} %t6027, 1
  br i1 %t6029, label %fixslow1591, label %fixmerge1592
fixslow1591:
  %t6030 = call i64 @rt_add(i64 %t6020, i64 %t6023)
  br label %fixmerge1592
fixmerge1592:
  %t6031 = phi i64 [ %t6028, %fixfast1590 ], [ %t6030, %fixslow1591 ]
  ret i64 %t6031
}

define fastcc i64 @"scheme.base:code:rationalize"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6036 = icmp eq i64 %argc, 2
  br i1 %t6036, label %argok1594, label %arityerr1593
arityerr1593:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.451)
  unreachable
argok1594:
  %t6037 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t6037)
  %t6038 = call fastcc i64 @"scheme.base:code:abs"(i64 %t6037, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6039 = or i64 %a0, %t6038
  %t6040 = and i64 %t6039, 7
  %t6041 = icmp eq i64 %t6040, 0
  br i1 %t6041, label %fixfast1595, label %fixslow1596
fixfast1595:
  %t6042 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t6038)
  %t6043 = extractvalue {i64, i1} %t6042, 0
  %t6044 = extractvalue {i64, i1} %t6042, 1
  br i1 %t6044, label %fixslow1596, label %fixmerge1597
fixslow1596:
  %t6045 = call i64 @rt_sub(i64 %a0, i64 %t6038)
  br label %fixmerge1597
fixmerge1597:
  %t6046 = phi i64 [ %t6043, %fixfast1595 ], [ %t6045, %fixslow1596 ]
  %t6047 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t6047)
  %t6048 = call fastcc i64 @"scheme.base:code:abs"(i64 %t6047, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6049 = or i64 %a0, %t6048
  %t6050 = and i64 %t6049, 7
  %t6051 = icmp eq i64 %t6050, 0
  br i1 %t6051, label %fixfast1598, label %fixslow1599
fixfast1598:
  %t6052 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 %t6048)
  %t6053 = extractvalue {i64, i1} %t6052, 0
  %t6054 = extractvalue {i64, i1} %t6052, 1
  br i1 %t6054, label %fixslow1599, label %fixmerge1600
fixslow1599:
  %t6055 = call i64 @rt_add(i64 %a0, i64 %t6048)
  br label %fixmerge1600
fixmerge1600:
  %t6056 = phi i64 [ %t6053, %fixfast1598 ], [ %t6055, %fixslow1599 ]
  %t6057 = call i64 @rt_exact_p(i64 %a0)
  %t6058 = icmp ne i64 %t6057, 1
  br i1 %t6058, label %then1601, label %else1602
then1601:
  %t6059 = call i64 @rt_exact_p(i64 %a1)
  br label %merge1603
else1602:
  br label %merge1603
merge1603:
  %t6060 = phi i64 [ %t6059, %then1601 ], [ 1, %else1602 ]
  %t6061 = icmp ne i64 %t6060, 1
  br i1 %t6061, label %then1604, label %else1605
then1604:
  %t6062 = load i64, ptr @"scheme.base:rat-exact"
  call void @rt_check_callable(i64 %t6062)
  %t6063 = musttail call fastcc i64 @"scheme.base:code:rat-exact"(i64 %t6062, i64 2, i64 %t6046, i64 %t6056, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6063
else1605:
  %t6064 = call i64 @rt_exact_to_inexact(i64 %t6046)
  %t6065 = call i64 @rt_exact_to_inexact(i64 %t6056)
  %t6066 = load i64, ptr @"scheme.base:rat-inexact"
  call void @rt_check_callable(i64 %t6066)
  %t6067 = musttail call fastcc i64 @"scheme.base:code:rat-inexact"(i64 %t6066, i64 2, i64 %t6064, i64 %t6065, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6067
}

define fastcc i64 @"scheme.base:code:rat-exact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6071 = icmp eq i64 %argc, 2
  br i1 %t6071, label %argok1607, label %arityerr1606
arityerr1606:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.453)
  unreachable
argok1607:
  %t6072 = or i64 %a0, 0
  %t6073 = and i64 %t6072, 7
  %t6074 = icmp eq i64 %t6073, 0
  br i1 %t6074, label %fixfast1608, label %fixslow1609
fixfast1608:
  %t6075 = icmp slt i64 %a0, 0
  %t6076 = select i1 %t6075, i64 257, i64 1
  br label %fixmerge1610
fixslow1609:
  %t6077 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1610
fixmerge1610:
  %t6078 = phi i64 [ %t6076, %fixfast1608 ], [ %t6077, %fixslow1609 ]
  %t6079 = icmp ne i64 %t6078, 1
  br i1 %t6079, label %then1611, label %else1612
then1611:
  br label %merge1613
else1612:
  %t6080 = or i64 %a0, 0
  %t6081 = and i64 %t6080, 7
  %t6082 = icmp eq i64 %t6081, 0
  br i1 %t6082, label %fixfast1614, label %fixslow1615
fixfast1614:
  %t6083 = icmp eq i64 %a0, 0
  %t6084 = select i1 %t6083, i64 257, i64 1
  br label %fixmerge1616
fixslow1615:
  %t6085 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge1616
fixmerge1616:
  %t6086 = phi i64 [ %t6084, %fixfast1614 ], [ %t6085, %fixslow1615 ]
  br label %merge1613
merge1613:
  %t6087 = phi i64 [ 257, %then1611 ], [ %t6086, %fixmerge1616 ]
  %t6088 = icmp ne i64 %t6087, 1
  br i1 %t6088, label %then1617, label %else1618
then1617:
  %t6089 = or i64 0, %a1
  %t6090 = and i64 %t6089, 7
  %t6091 = icmp eq i64 %t6090, 0
  br i1 %t6091, label %fixfast1620, label %fixslow1621
fixfast1620:
  %t6092 = icmp slt i64 0, %a1
  %t6093 = select i1 %t6092, i64 257, i64 1
  br label %fixmerge1622
fixslow1621:
  %t6094 = call i64 @rt_lt(i64 0, i64 %a1)
  br label %fixmerge1622
fixmerge1622:
  %t6095 = phi i64 [ %t6093, %fixfast1620 ], [ %t6094, %fixslow1621 ]
  %t6096 = icmp ne i64 %t6095, 1
  br i1 %t6096, label %then1623, label %else1624
then1623:
  br label %merge1625
else1624:
  %t6097 = or i64 0, %a1
  %t6098 = and i64 %t6097, 7
  %t6099 = icmp eq i64 %t6098, 0
  br i1 %t6099, label %fixfast1626, label %fixslow1627
fixfast1626:
  %t6100 = icmp eq i64 0, %a1
  %t6101 = select i1 %t6100, i64 257, i64 1
  br label %fixmerge1628
fixslow1627:
  %t6102 = call i64 @rt_num_eq(i64 0, i64 %a1)
  br label %fixmerge1628
fixmerge1628:
  %t6103 = phi i64 [ %t6101, %fixfast1626 ], [ %t6102, %fixslow1627 ]
  br label %merge1625
merge1625:
  %t6104 = phi i64 [ 257, %then1623 ], [ %t6103, %fixmerge1628 ]
  br label %merge1619
else1618:
  br label %merge1619
merge1619:
  %t6105 = phi i64 [ %t6104, %merge1625 ], [ 1, %else1618 ]
  %t6106 = icmp ne i64 %t6105, 1
  br i1 %t6106, label %then1629, label %else1630
then1629:
  ret i64 0
else1630:
  %t6107 = or i64 0, %a0
  %t6108 = and i64 %t6107, 7
  %t6109 = icmp eq i64 %t6108, 0
  br i1 %t6109, label %fixfast1631, label %fixslow1632
fixfast1631:
  %t6110 = icmp slt i64 0, %a0
  %t6111 = select i1 %t6110, i64 257, i64 1
  br label %fixmerge1633
fixslow1632:
  %t6112 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge1633
fixmerge1633:
  %t6113 = phi i64 [ %t6111, %fixfast1631 ], [ %t6112, %fixslow1632 ]
  %t6114 = icmp ne i64 %t6113, 1
  br i1 %t6114, label %then1634, label %else1635
then1634:
  %t6115 = load i64, ptr @"scheme.base:rat-ceil"
  call void @rt_check_callable(i64 %t6115)
  %t6116 = call fastcc i64 @"scheme.base:code:rat-ceil"(i64 %t6115, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6117 = or i64 %t6116, %a1
  %t6118 = and i64 %t6117, 7
  %t6119 = icmp eq i64 %t6118, 0
  br i1 %t6119, label %fixfast1636, label %fixslow1637
fixfast1636:
  %t6120 = icmp slt i64 %t6116, %a1
  %t6121 = select i1 %t6120, i64 257, i64 1
  br label %fixmerge1638
fixslow1637:
  %t6122 = call i64 @rt_lt(i64 %t6116, i64 %a1)
  br label %fixmerge1638
fixmerge1638:
  %t6123 = phi i64 [ %t6121, %fixfast1636 ], [ %t6122, %fixslow1637 ]
  %t6124 = icmp ne i64 %t6123, 1
  br i1 %t6124, label %then1639, label %else1640
then1639:
  br label %merge1641
else1640:
  %t6125 = or i64 %t6116, %a1
  %t6126 = and i64 %t6125, 7
  %t6127 = icmp eq i64 %t6126, 0
  br i1 %t6127, label %fixfast1642, label %fixslow1643
fixfast1642:
  %t6128 = icmp eq i64 %t6116, %a1
  %t6129 = select i1 %t6128, i64 257, i64 1
  br label %fixmerge1644
fixslow1643:
  %t6130 = call i64 @rt_num_eq(i64 %t6116, i64 %a1)
  br label %fixmerge1644
fixmerge1644:
  %t6131 = phi i64 [ %t6129, %fixfast1642 ], [ %t6130, %fixslow1643 ]
  br label %merge1641
merge1641:
  %t6132 = phi i64 [ 257, %then1639 ], [ %t6131, %fixmerge1644 ]
  %t6133 = icmp ne i64 %t6132, 1
  br i1 %t6133, label %then1645, label %else1646
then1645:
  %t6134 = load i64, ptr @"scheme.base:rat-ceil"
  call void @rt_check_callable(i64 %t6134)
  %t6135 = musttail call fastcc i64 @"scheme.base:code:rat-ceil"(i64 %t6134, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6135
else1646:
  %t6136 = ptrtoint ptr @.str.obj.455 to i64
  %t6137 = or i64 %t6136, 7
  %t6138 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t6138)
  %t6139 = and i64 %t6138, -8
  %t6140 = inttoptr i64 %t6139 to ptr
  %t6141 = load i64, ptr %t6140
  %t6142 = inttoptr i64 %t6141 to ptr
  %t6143 = musttail call fastcc i64 %t6142(i64 %t6138, i64 3, i64 %t6137, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6143
else1635:
  %t6144 = load i64, ptr @"scheme.base:rat-floor"
  call void @rt_check_callable(i64 %t6144)
  %t6145 = call fastcc i64 @"scheme.base:code:rat-floor"(i64 %t6144, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6146 = or i64 %a0, %t6145
  %t6147 = and i64 %t6146, 7
  %t6148 = icmp eq i64 %t6147, 0
  br i1 %t6148, label %fixfast1647, label %fixslow1648
fixfast1647:
  %t6149 = icmp slt i64 %a0, %t6145
  %t6150 = select i1 %t6149, i64 257, i64 1
  br label %fixmerge1649
fixslow1648:
  %t6151 = call i64 @rt_lt(i64 %a0, i64 %t6145)
  br label %fixmerge1649
fixmerge1649:
  %t6152 = phi i64 [ %t6150, %fixfast1647 ], [ %t6151, %fixslow1648 ]
  %t6153 = icmp ne i64 %t6152, 1
  br i1 %t6153, label %then1650, label %else1651
then1650:
  br label %merge1652
else1651:
  %t6154 = or i64 %a0, %t6145
  %t6155 = and i64 %t6154, 7
  %t6156 = icmp eq i64 %t6155, 0
  br i1 %t6156, label %fixfast1653, label %fixslow1654
fixfast1653:
  %t6157 = icmp eq i64 %a0, %t6145
  %t6158 = select i1 %t6157, i64 257, i64 1
  br label %fixmerge1655
fixslow1654:
  %t6159 = call i64 @rt_num_eq(i64 %a0, i64 %t6145)
  br label %fixmerge1655
fixmerge1655:
  %t6160 = phi i64 [ %t6158, %fixfast1653 ], [ %t6159, %fixslow1654 ]
  br label %merge1652
merge1652:
  %t6161 = phi i64 [ 257, %then1650 ], [ %t6160, %fixmerge1655 ]
  %t6162 = icmp ne i64 %t6161, 1
  br i1 %t6162, label %then1656, label %else1657
then1656:
  %t6163 = load i64, ptr @"scheme.base:rat-floor"
  call void @rt_check_callable(i64 %t6163)
  %t6164 = musttail call fastcc i64 @"scheme.base:code:rat-floor"(i64 %t6163, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6164
else1657:
  %t6165 = ptrtoint ptr @.str.obj.455 to i64
  %t6166 = or i64 %t6165, 7
  %t6167 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t6167)
  %t6168 = and i64 %t6167, -8
  %t6169 = inttoptr i64 %t6168 to ptr
  %t6170 = load i64, ptr %t6169
  %t6171 = inttoptr i64 %t6170 to ptr
  %t6172 = musttail call fastcc i64 %t6171(i64 %t6167, i64 3, i64 %t6166, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6172
}

define fastcc i64 @"scheme.base:code:rat-ceil"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6176 = icmp eq i64 %argc, 1
  br i1 %t6176, label %argok1659, label %arityerr1658
arityerr1658:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.457)
  unreachable
argok1659:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:rat-floor"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6180 = icmp eq i64 %argc, 1
  br i1 %t6180, label %argok1661, label %arityerr1660
arityerr1660:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.459)
  unreachable
argok1661:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_1214"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6184 = icmp eq i64 %argc, 1
  br i1 %t6184, label %argok1663, label %arityerr1662
arityerr1662:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.461)
  unreachable
argok1663:
  %t6185 = load i64, ptr @"scheme.base:rat-max-denom"
  %t6186 = or i64 %t6185, %a0
  %t6187 = and i64 %t6186, 7
  %t6188 = icmp eq i64 %t6187, 0
  br i1 %t6188, label %fixfast1664, label %fixslow1665
fixfast1664:
  %t6189 = icmp slt i64 %t6185, %a0
  %t6190 = select i1 %t6189, i64 257, i64 1
  br label %fixmerge1666
fixslow1665:
  %t6191 = call i64 @rt_lt(i64 %t6185, i64 %a0)
  br label %fixmerge1666
fixmerge1666:
  %t6192 = phi i64 [ %t6190, %fixfast1664 ], [ %t6191, %fixslow1665 ]
  %t6193 = icmp ne i64 %t6192, 1
  br i1 %t6193, label %then1667, label %else1668
then1667:
  %t6194 = ptrtoint ptr @.str.obj.463 to i64
  %t6195 = or i64 %t6194, 7
  %t6196 = and i64 %self, -8
  %t6197 = inttoptr i64 %t6196 to ptr
  %t6198 = getelementptr i64, ptr %t6197, i64 1
  %t6199 = load i64, ptr %t6198
  %t6200 = and i64 %self, -8
  %t6201 = inttoptr i64 %t6200 to ptr
  %t6202 = getelementptr i64, ptr %t6201, i64 2
  %t6203 = load i64, ptr %t6202
  %t6204 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t6204)
  %t6205 = and i64 %t6204, -8
  %t6206 = inttoptr i64 %t6205 to ptr
  %t6207 = load i64, ptr %t6206
  %t6208 = inttoptr i64 %t6207 to ptr
  %t6209 = musttail call fastcc i64 %t6208(i64 %t6204, i64 3, i64 %t6195, i64 %t6199, i64 %t6203, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6209
else1668:
  %t6210 = and i64 %self, -8
  %t6211 = inttoptr i64 %t6210 to ptr
  %t6212 = getelementptr i64, ptr %t6211, i64 1
  %t6213 = load i64, ptr %t6212
  %t6214 = or i64 %t6213, %a0
  %t6215 = and i64 %t6214, 7
  %t6216 = icmp eq i64 %t6215, 0
  br i1 %t6216, label %fixfast1669, label %fixslow1670
fixfast1669:
  %t6217 = ashr i64 %t6213, 3
  %t6218 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t6217, i64 %a0)
  %t6219 = extractvalue {i64, i1} %t6218, 0
  %t6220 = extractvalue {i64, i1} %t6218, 1
  br i1 %t6220, label %fixslow1670, label %fixmerge1671
fixslow1670:
  %t6221 = call i64 @rt_mul(i64 %t6213, i64 %a0)
  br label %fixmerge1671
fixmerge1671:
  %t6222 = phi i64 [ %t6219, %fixfast1669 ], [ %t6221, %fixslow1670 ]
  %t6223 = and i64 %self, -8
  %t6224 = inttoptr i64 %t6223 to ptr
  %t6225 = getelementptr i64, ptr %t6224, i64 2
  %t6226 = load i64, ptr %t6225
  %t6227 = or i64 %t6226, %a0
  %t6228 = and i64 %t6227, 7
  %t6229 = icmp eq i64 %t6228, 0
  br i1 %t6229, label %fixfast1672, label %fixslow1673
fixfast1672:
  %t6230 = ashr i64 %t6226, 3
  %t6231 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t6230, i64 %a0)
  %t6232 = extractvalue {i64, i1} %t6231, 0
  %t6233 = extractvalue {i64, i1} %t6231, 1
  br i1 %t6233, label %fixslow1673, label %fixmerge1674
fixslow1673:
  %t6234 = call i64 @rt_mul(i64 %t6226, i64 %a0)
  br label %fixmerge1674
fixmerge1674:
  %t6235 = phi i64 [ %t6232, %fixfast1672 ], [ %t6234, %fixslow1673 ]
  %t6236 = load i64, ptr @"scheme.base:rat-num-in"
  call void @rt_check_callable(i64 %t6236)
  %t6237 = call fastcc i64 @"scheme.base:code:rat-num-in"(i64 %t6236, i64 2, i64 %t6222, i64 %t6235, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6238 = icmp ne i64 %t6237, 1
  br i1 %t6238, label %then1675, label %else1676
then1675:
  %t6239 = call i64 @rt_exact_to_inexact(i64 %t6237)
  %t6240 = call i64 @rt_exact_to_inexact(i64 %a0)
  %t6241 = call i64 @rt_div(i64 %t6239, i64 %t6240)
  ret i64 %t6241
else1676:
  %t6242 = or i64 %a0, 8
  %t6243 = and i64 %t6242, 7
  %t6244 = icmp eq i64 %t6243, 0
  br i1 %t6244, label %fixfast1677, label %fixslow1678
fixfast1677:
  %t6245 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6246 = extractvalue {i64, i1} %t6245, 0
  %t6247 = extractvalue {i64, i1} %t6245, 1
  br i1 %t6247, label %fixslow1678, label %fixmerge1679
fixslow1678:
  %t6248 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1679
fixmerge1679:
  %t6249 = phi i64 [ %t6246, %fixfast1677 ], [ %t6248, %fixslow1678 ]
  %t6250 = musttail call fastcc i64 @"scheme.base:code_1214"(i64 %self, i64 1, i64 %t6249, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6250
}

define fastcc i64 @"scheme.base:code:rat-inexact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6251 = icmp eq i64 %argc, 2
  br i1 %t6251, label %argok1681, label %arityerr1680
arityerr1680:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.465)
  unreachable
argok1681:
  %t6252 = ptrtoint ptr @.flo.466 to i64
  %t6253 = or i64 %t6252, 7
  %t6254 = or i64 %a0, %t6253
  %t6255 = and i64 %t6254, 7
  %t6256 = icmp eq i64 %t6255, 0
  br i1 %t6256, label %fixfast1682, label %fixslow1683
fixfast1682:
  %t6257 = icmp slt i64 %a0, %t6253
  %t6258 = select i1 %t6257, i64 257, i64 1
  br label %fixmerge1684
fixslow1683:
  %t6259 = call i64 @rt_lt(i64 %a0, i64 %t6253)
  br label %fixmerge1684
fixmerge1684:
  %t6260 = phi i64 [ %t6258, %fixfast1682 ], [ %t6259, %fixslow1683 ]
  %t6261 = icmp ne i64 %t6260, 1
  br i1 %t6261, label %then1685, label %else1686
then1685:
  br label %merge1687
else1686:
  %t6262 = or i64 %a0, %t6253
  %t6263 = and i64 %t6262, 7
  %t6264 = icmp eq i64 %t6263, 0
  br i1 %t6264, label %fixfast1688, label %fixslow1689
fixfast1688:
  %t6265 = icmp eq i64 %a0, %t6253
  %t6266 = select i1 %t6265, i64 257, i64 1
  br label %fixmerge1690
fixslow1689:
  %t6267 = call i64 @rt_num_eq(i64 %a0, i64 %t6253)
  br label %fixmerge1690
fixmerge1690:
  %t6268 = phi i64 [ %t6266, %fixfast1688 ], [ %t6267, %fixslow1689 ]
  br label %merge1687
merge1687:
  %t6269 = phi i64 [ 257, %then1685 ], [ %t6268, %fixmerge1690 ]
  %t6270 = icmp ne i64 %t6269, 1
  br i1 %t6270, label %then1691, label %else1692
then1691:
  %t6271 = ptrtoint ptr @.flo.466 to i64
  %t6272 = or i64 %t6271, 7
  %t6273 = or i64 %t6272, %a1
  %t6274 = and i64 %t6273, 7
  %t6275 = icmp eq i64 %t6274, 0
  br i1 %t6275, label %fixfast1694, label %fixslow1695
fixfast1694:
  %t6276 = icmp slt i64 %t6272, %a1
  %t6277 = select i1 %t6276, i64 257, i64 1
  br label %fixmerge1696
fixslow1695:
  %t6278 = call i64 @rt_lt(i64 %t6272, i64 %a1)
  br label %fixmerge1696
fixmerge1696:
  %t6279 = phi i64 [ %t6277, %fixfast1694 ], [ %t6278, %fixslow1695 ]
  %t6280 = icmp ne i64 %t6279, 1
  br i1 %t6280, label %then1697, label %else1698
then1697:
  br label %merge1699
else1698:
  %t6281 = or i64 %t6272, %a1
  %t6282 = and i64 %t6281, 7
  %t6283 = icmp eq i64 %t6282, 0
  br i1 %t6283, label %fixfast1700, label %fixslow1701
fixfast1700:
  %t6284 = icmp eq i64 %t6272, %a1
  %t6285 = select i1 %t6284, i64 257, i64 1
  br label %fixmerge1702
fixslow1701:
  %t6286 = call i64 @rt_num_eq(i64 %t6272, i64 %a1)
  br label %fixmerge1702
fixmerge1702:
  %t6287 = phi i64 [ %t6285, %fixfast1700 ], [ %t6286, %fixslow1701 ]
  br label %merge1699
merge1699:
  %t6288 = phi i64 [ 257, %then1697 ], [ %t6287, %fixmerge1702 ]
  br label %merge1693
else1692:
  br label %merge1693
merge1693:
  %t6289 = phi i64 [ %t6288, %merge1699 ], [ 1, %else1692 ]
  %t6290 = icmp ne i64 %t6289, 1
  br i1 %t6290, label %then1703, label %else1704
then1703:
  %t6291 = ptrtoint ptr @.flo.466 to i64
  %t6292 = or i64 %t6291, 7
  ret i64 %t6292
else1704:
  %t6293 = call ptr @rt_alloc_words(i64 4)
  %t6294 = ptrtoint ptr %t6293 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1214" to i64), ptr %t6293
  %t6295 = or i64 %t6294, 4
  %t6296 = getelementptr i64, ptr %t6293, i64 1
  store i64 %a0, ptr %t6296
  %t6297 = getelementptr i64, ptr %t6293, i64 2
  store i64 %a1, ptr %t6297
  %t6298 = getelementptr i64, ptr %t6293, i64 3
  store i64 %t6295, ptr %t6298
  %t6299 = musttail call fastcc i64 @"scheme.base:code_1214"(i64 %t6295, i64 1, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6299
}

define fastcc i64 @"scheme.base:code:rat-num-in"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6303 = icmp eq i64 %argc, 2
  br i1 %t6303, label %argok1706, label %arityerr1705
arityerr1705:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.468)
  unreachable
argok1706:
  %t6304 = load i64, ptr @"scheme.base:rat-ceil-flo"
  call void @rt_check_callable(i64 %t6304)
  %t6305 = call fastcc i64 @"scheme.base:code:rat-ceil-flo"(i64 %t6304, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6306 = call i64 @rt_exact_to_inexact(i64 %t6305)
  %t6307 = or i64 %t6306, %a1
  %t6308 = and i64 %t6307, 7
  %t6309 = icmp eq i64 %t6308, 0
  br i1 %t6309, label %fixfast1707, label %fixslow1708
fixfast1707:
  %t6310 = icmp slt i64 %t6306, %a1
  %t6311 = select i1 %t6310, i64 257, i64 1
  br label %fixmerge1709
fixslow1708:
  %t6312 = call i64 @rt_lt(i64 %t6306, i64 %a1)
  br label %fixmerge1709
fixmerge1709:
  %t6313 = phi i64 [ %t6311, %fixfast1707 ], [ %t6312, %fixslow1708 ]
  %t6314 = icmp ne i64 %t6313, 1
  br i1 %t6314, label %then1710, label %else1711
then1710:
  br label %merge1712
else1711:
  %t6315 = or i64 %t6306, %a1
  %t6316 = and i64 %t6315, 7
  %t6317 = icmp eq i64 %t6316, 0
  br i1 %t6317, label %fixfast1713, label %fixslow1714
fixfast1713:
  %t6318 = icmp eq i64 %t6306, %a1
  %t6319 = select i1 %t6318, i64 257, i64 1
  br label %fixmerge1715
fixslow1714:
  %t6320 = call i64 @rt_num_eq(i64 %t6306, i64 %a1)
  br label %fixmerge1715
fixmerge1715:
  %t6321 = phi i64 [ %t6319, %fixfast1713 ], [ %t6320, %fixslow1714 ]
  br label %merge1712
merge1712:
  %t6322 = phi i64 [ 257, %then1710 ], [ %t6321, %fixmerge1715 ]
  %t6323 = icmp ne i64 %t6322, 1
  br i1 %t6323, label %then1716, label %else1717
then1716:
  ret i64 %t6305
else1717:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:rat-ceil-flo"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6327 = icmp eq i64 %argc, 1
  br i1 %t6327, label %argok1719, label %arityerr1718
arityerr1718:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.470)
  unreachable
argok1719:
  %t6328 = load i64, ptr @"scheme.base:floor"
  call void @rt_check_callable(i64 %t6328)
  %t6329 = call fastcc i64 @"scheme.base:code:floor"(i64 %t6328, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6330 = call i64 @rt_inexact_to_exact(i64 %t6329)
  %t6331 = call i64 @rt_exact_to_inexact(i64 %t6330)
  %t6332 = or i64 %t6331, %a0
  %t6333 = and i64 %t6332, 7
  %t6334 = icmp eq i64 %t6333, 0
  br i1 %t6334, label %fixfast1720, label %fixslow1721
fixfast1720:
  %t6335 = icmp slt i64 %t6331, %a0
  %t6336 = select i1 %t6335, i64 257, i64 1
  br label %fixmerge1722
fixslow1721:
  %t6337 = call i64 @rt_lt(i64 %t6331, i64 %a0)
  br label %fixmerge1722
fixmerge1722:
  %t6338 = phi i64 [ %t6336, %fixfast1720 ], [ %t6337, %fixslow1721 ]
  %t6339 = icmp ne i64 %t6338, 1
  br i1 %t6339, label %then1723, label %else1724
then1723:
  %t6340 = or i64 %t6330, 8
  %t6341 = and i64 %t6340, 7
  %t6342 = icmp eq i64 %t6341, 0
  br i1 %t6342, label %fixfast1725, label %fixslow1726
fixfast1725:
  %t6343 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6330, i64 8)
  %t6344 = extractvalue {i64, i1} %t6343, 0
  %t6345 = extractvalue {i64, i1} %t6343, 1
  br i1 %t6345, label %fixslow1726, label %fixmerge1727
fixslow1726:
  %t6346 = call i64 @rt_add(i64 %t6330, i64 8)
  br label %fixmerge1727
fixmerge1727:
  %t6347 = phi i64 [ %t6344, %fixfast1725 ], [ %t6346, %fixslow1726 ]
  ret i64 %t6347
else1724:
  ret i64 %t6330
}

define fastcc i64 @"scheme.base:code:values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t6351 = icmp sge i64 %argc, 0
  br i1 %t6351, label %argok1729, label %arityerr1728
arityerr1728:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.472)
  unreachable
argok1729:
  %t6352 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t6352
  %t6353 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t6353
  %t6354 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t6354
  %t6355 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t6355
  %t6356 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t6356
  %t6357 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t6357
  %t6358 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t6358
  %t6359 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t6359
  %t6360 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t6361 = call i64 @rt_pair_p(i64 %t6360)
  %t6362 = icmp ne i64 %t6361, 1
  br i1 %t6362, label %then1730, label %else1731
then1730:
  %t6363 = call i64 @rt_cdr(i64 %t6360)
  %t6364 = call i64 @rt_null_p(i64 %t6363)
  br label %merge1732
else1731:
  br label %merge1732
merge1732:
  %t6365 = phi i64 [ %t6364, %then1730 ], [ 1, %else1731 ]
  %t6366 = icmp ne i64 %t6365, 1
  br i1 %t6366, label %then1733, label %else1734
then1733:
  %t6367 = call i64 @rt_car(i64 %t6360)
  ret i64 %t6367
else1734:
  %t6368 = call i64 @rt_list_to_mv(i64 %t6360)
  ret i64 %t6368
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvalues"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6369 = call i64 @rt_pair_p(i64 2)
  %t6370 = icmp ne i64 %t6369, 1
  br i1 %t6370, label %then1735, label %else1736
then1735:
  %t6371 = call i64 @rt_cdr(i64 2)
  %t6372 = call i64 @rt_null_p(i64 %t6371)
  br label %merge1737
else1736:
  br label %merge1737
merge1737:
  %t6373 = phi i64 [ %t6372, %then1735 ], [ 1, %else1736 ]
  %t6374 = icmp ne i64 %t6373, 1
  br i1 %t6374, label %then1738, label %else1739
then1738:
  %t6375 = call i64 @rt_car(i64 2)
  ret i64 %t6375
else1739:
  %t6376 = call i64 @rt_list_to_mv(i64 2)
  ret i64 %t6376
}

define fastcc i64 @"scheme.base:code:call-with-values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6380 = icmp eq i64 %argc, 2
  br i1 %t6380, label %argok1741, label %arityerr1740
arityerr1740:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.474)
  unreachable
argok1741:
  call void @rt_check_callable(i64 %a0)
  %t6381 = and i64 %a0, -8
  %t6382 = inttoptr i64 %t6381 to ptr
  %t6383 = load i64, ptr %t6382
  %t6384 = inttoptr i64 %t6383 to ptr
  %t6385 = call fastcc i64%t6384(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6386 = call i64 @rt_mv_p(i64 %t6385)
  %t6387 = icmp ne i64 %t6386, 1
  br i1 %t6387, label %then1742, label %else1743
then1742:
  %t6388 = call i64 @rt_mv_to_list(i64 %t6385)
  call void @rt_check_callable(i64 %a1)
  %t6389 = and i64 %a1, -8
  %t6390 = inttoptr i64 %t6389 to ptr
  %t6391 = load i64, ptr %t6390
  %t6392 = inttoptr i64 %t6391 to ptr
  %t6393 = call i64 @rt_list_length(i64 %t6388)
  %t6394 = add i64 0, %t6393
  %t6395 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t6388, i64 8)
  %t6407 = getelementptr i64, ptr %t6395, i64 0
  %t6399 = load i64, ptr %t6407
  %t6408 = getelementptr i64, ptr %t6395, i64 1
  %t6400 = load i64, ptr %t6408
  %t6409 = getelementptr i64, ptr %t6395, i64 2
  %t6401 = load i64, ptr %t6409
  %t6410 = getelementptr i64, ptr %t6395, i64 3
  %t6402 = load i64, ptr %t6410
  %t6411 = getelementptr i64, ptr %t6395, i64 4
  %t6403 = load i64, ptr %t6411
  %t6412 = getelementptr i64, ptr %t6395, i64 5
  %t6404 = load i64, ptr %t6412
  %t6413 = getelementptr i64, ptr %t6395, i64 6
  %t6405 = load i64, ptr %t6413
  %t6414 = getelementptr i64, ptr %t6395, i64 7
  %t6406 = load i64, ptr %t6414
  %t6396 = icmp sgt i64 %t6394, 8
  %t6397 = getelementptr i64, ptr %t6395, i64 8
  %t6398 = select i1 %t6396, ptr %t6397, ptr null
  %t6415 = musttail call fastcc i64 %t6392(i64 %a1, i64 %t6394, i64 %t6399, i64 %t6400, i64 %t6401, i64 %t6402, i64 %t6403, i64 %t6404, i64 %t6405, i64 %t6406, ptr %t6398)
  ret i64 %t6415
else1743:
  call void @rt_check_callable(i64 %a1)
  %t6416 = and i64 %a1, -8
  %t6417 = inttoptr i64 %t6416 to ptr
  %t6418 = load i64, ptr %t6417
  %t6419 = inttoptr i64 %t6418 to ptr
  %t6420 = musttail call fastcc i64 %t6419(i64 %a1, i64 1, i64 %t6385, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6420
}

define fastcc i64 @"scheme.base:code_1287"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6424 = icmp eq i64 %argc, 3
  br i1 %t6424, label %argok1745, label %arityerr1744
arityerr1744:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.476)
  unreachable
argok1745:
  %t6425 = call i64 @rt_flonum_p(i64 %a1)
  %t6426 = icmp ne i64 %t6425, 1
  br i1 %t6426, label %loopinit1746, label %loopgeneric1748
loopinit1746:
  %t6431 = and i64 %a1, -8
  %t6432 = inttoptr i64 %t6431 to ptr
  %t6433 = getelementptr i64, ptr %t6432, i64 1
  %t6434 = load double, ptr %t6433
  br label %floloop1747
floloop1747:
  %t6427 = phi i64 [ %a0, %loopinit1746 ], [ %t6525, %fixmerge1783 ], [ %t6562, %fixmerge1786 ]
  %t6428 = phi double [ %t6434, %loopinit1746 ], [ %t6546, %fixmerge1783 ], [ %t6428, %fixmerge1786 ]
  %t6429 = phi i64 [ %a1, %loopinit1746 ], [ 0, %fixmerge1783 ], [ %t6429, %fixmerge1786 ]
  %t6430 = phi i64 [ %a2, %loopinit1746 ], [ %t6554, %fixmerge1783 ], [ %t6430, %fixmerge1786 ]
  %t6435 = and i64 %self, -8
  %t6436 = inttoptr i64 %t6435 to ptr
  %t6437 = getelementptr i64, ptr %t6436, i64 1
  %t6438 = load i64, ptr %t6437
  %t6439 = or i64 %t6438, %t6427
  %t6440 = and i64 %t6439, 7
  %t6441 = icmp eq i64 %t6440, 0
  br i1 %t6441, label %fixfast1749, label %fixslow1750
fixfast1749:
  %t6442 = icmp slt i64 %t6438, %t6427
  %t6443 = select i1 %t6442, i64 257, i64 1
  br label %fixmerge1751
fixslow1750:
  %t6444 = call i64 @rt_lt(i64 %t6438, i64 %t6427)
  br label %fixmerge1751
fixmerge1751:
  %t6445 = phi i64 [ %t6443, %fixfast1749 ], [ %t6444, %fixslow1750 ]
  %t6446 = icmp ne i64 %t6445, 1
  br i1 %t6446, label %then1752, label %else1753
then1752:
  br label %merge1754
else1753:
  %t6447 = or i64 %t6427, %t6438
  %t6448 = and i64 %t6447, 7
  %t6449 = icmp eq i64 %t6448, 0
  br i1 %t6449, label %fixfast1755, label %fixslow1756
fixfast1755:
  %t6450 = icmp eq i64 %t6427, %t6438
  %t6451 = select i1 %t6450, i64 257, i64 1
  br label %fixmerge1757
fixslow1756:
  %t6452 = call i64 @rt_num_eq(i64 %t6427, i64 %t6438)
  br label %fixmerge1757
fixmerge1757:
  %t6453 = phi i64 [ %t6451, %fixfast1755 ], [ %t6452, %fixslow1756 ]
  br label %merge1754
merge1754:
  %t6454 = phi i64 [ 257, %then1752 ], [ %t6453, %fixmerge1757 ]
  %t6455 = icmp ne i64 %t6454, 1
  br i1 %t6455, label %then1758, label %else1759
then1758:
  %t6456 = icmp eq i64 %t6429, 0
  br i1 %t6456, label %loopbox1760, label %loopboxed1761
loopbox1760:
  %t6457 = call i64 @rt_make_flonum(double %t6428)
  br label %loopboxed1761
loopboxed1761:
  %t6458 = phi i64 [ %t6429, %then1758 ], [ %t6457, %loopbox1760 ]
  %t6459 = and i64 %self, -8
  %t6460 = inttoptr i64 %t6459 to ptr
  %t6461 = getelementptr i64, ptr %t6460, i64 2
  %t6462 = load i64, ptr %t6461
  %t6463 = ptrtoint ptr @.str.obj.478 to i64
  %t6464 = or i64 %t6463, 7
  %t6465 = call i64 @rt_string_append(i64 %t6462, i64 %t6464)
  %t6466 = load i64, ptr @"scheme.base:number->string"
  call void @rt_check_callable(i64 %t6466)
  %t6467 = and i64 %t6466, -8
  %t6468 = inttoptr i64 %t6467 to ptr
  %t6469 = load i64, ptr %t6468
  %t6470 = inttoptr i64 %t6469 to ptr
  %t6471 = call fastcc i64%t6470(i64 %t6466, i64 1, i64 %t6458, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6472 = call i64 @rt_string_append(i64 %t6465, i64 %t6471)
  %t6473 = ptrtoint ptr @.str.obj.478 to i64
  %t6474 = or i64 %t6473, 7
  %t6475 = call i64 @rt_string_append(i64 %t6472, i64 %t6474)
  %t6476 = and i64 %self, -8
  %t6477 = inttoptr i64 %t6476 to ptr
  %t6478 = getelementptr i64, ptr %t6477, i64 1
  %t6479 = load i64, ptr %t6478
  %t6480 = or i64 %t6479, %t6430
  %t6481 = and i64 %t6480, 7
  %t6482 = icmp eq i64 %t6481, 0
  br i1 %t6482, label %fixfast1762, label %fixslow1763
fixfast1762:
  %t6483 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6479, i64 %t6430)
  %t6484 = extractvalue {i64, i1} %t6483, 0
  %t6485 = extractvalue {i64, i1} %t6483, 1
  br i1 %t6485, label %fixslow1763, label %fixmerge1764
fixslow1763:
  %t6486 = call i64 @rt_sub(i64 %t6479, i64 %t6430)
  br label %fixmerge1764
fixmerge1764:
  %t6487 = phi i64 [ %t6484, %fixfast1762 ], [ %t6486, %fixslow1763 ]
  %t6488 = or i64 %t6487, 8
  %t6489 = and i64 %t6488, 7
  %t6490 = icmp eq i64 %t6489, 0
  br i1 %t6490, label %fixfast1765, label %fixslow1766
fixfast1765:
  %t6491 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6487, i64 8)
  %t6492 = extractvalue {i64, i1} %t6491, 0
  %t6493 = extractvalue {i64, i1} %t6491, 1
  br i1 %t6493, label %fixslow1766, label %fixmerge1767
fixslow1766:
  %t6494 = call i64 @rt_add(i64 %t6487, i64 8)
  br label %fixmerge1767
fixmerge1767:
  %t6495 = phi i64 [ %t6492, %fixfast1765 ], [ %t6494, %fixslow1766 ]
  %t6496 = load i64, ptr @"scheme.base:number->string"
  call void @rt_check_callable(i64 %t6496)
  %t6497 = and i64 %t6496, -8
  %t6498 = inttoptr i64 %t6497 to ptr
  %t6499 = load i64, ptr %t6498
  %t6500 = inttoptr i64 %t6499 to ptr
  %t6501 = call fastcc i64%t6500(i64 %t6496, i64 1, i64 %t6495, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6502 = call i64 @rt_string_append(i64 %t6475, i64 %t6501)
  %t6503 = ptrtoint ptr @.str.obj.480 to i64
  %t6504 = or i64 %t6503, 7
  %t6505 = call i64 @rt_string_append(i64 %t6502, i64 %t6504)
  ret i64 %t6505
else1759:
  %t6506 = and i64 %self, -8
  %t6507 = inttoptr i64 %t6506 to ptr
  %t6508 = getelementptr i64, ptr %t6507, i64 3
  %t6509 = load i64, ptr %t6508
  %t6510 = call i64 @rt_string_ref(i64 %t6509, i64 %t6427)
  %t6511 = load i64, ptr @"scheme.base:char=?"
  call void @rt_check_callable(i64 %t6511)
  %t6512 = and i64 %t6511, -8
  %t6513 = inttoptr i64 %t6512 to ptr
  %t6514 = load i64, ptr %t6513
  %t6515 = inttoptr i64 %t6514 to ptr
  %t6516 = call fastcc i64%t6515(i64 %t6511, i64 2, i64 %t6510, i64 2569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6517 = icmp ne i64 %t6516, 1
  br i1 %t6517, label %then1768, label %else1769
then1768:
  %t6518 = or i64 %t6427, 8
  %t6519 = and i64 %t6518, 7
  %t6520 = icmp eq i64 %t6519, 0
  br i1 %t6520, label %fixfast1770, label %fixslow1771
fixfast1770:
  %t6521 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6427, i64 8)
  %t6522 = extractvalue {i64, i1} %t6521, 0
  %t6523 = extractvalue {i64, i1} %t6521, 1
  br i1 %t6523, label %fixslow1771, label %fixmerge1772
fixslow1771:
  %t6524 = call i64 @rt_add(i64 %t6427, i64 8)
  br label %fixmerge1772
fixmerge1772:
  %t6525 = phi i64 [ %t6522, %fixfast1770 ], [ %t6524, %fixslow1771 ]
  %t6526 = call i64 @rt_flonum_p(i64 8)
  %t6527 = icmp ne i64 %t6526, 1
  br i1 %t6527, label %loopoperandflo1773, label %loopoperandtag1774
loopoperandflo1773:
  %t6528 = and i64 8, -8
  %t6529 = inttoptr i64 %t6528 to ptr
  %t6530 = getelementptr i64, ptr %t6529, i64 1
  %t6531 = load double, ptr %t6530
  br label %looparith1777
loopoperandtag1774:
  %t6532 = and i64 8, 7
  %t6533 = icmp eq i64 %t6532, 0
  br i1 %t6533, label %loopoperandfix1775, label %loopoperandslow1776
loopoperandfix1775:
  %t6534 = ashr i64 8, 3
  %t6535 = sitofp i64 %t6534 to double
  br label %looparith1777
looparith1777:
  %t6536 = phi double [ %t6531, %loopoperandflo1773 ], [ %t6535, %loopoperandfix1775 ]
  %t6537 = fadd double %t6428, %t6536
  br label %looparithdone1778
loopoperandslow1776:
  %t6538 = icmp eq i64 %t6429, 0
  br i1 %t6538, label %loopbox1779, label %loopboxed1780
loopbox1779:
  %t6539 = call i64 @rt_make_flonum(double %t6428)
  br label %loopboxed1780
loopboxed1780:
  %t6540 = phi i64 [ %t6429, %loopoperandslow1776 ], [ %t6539, %loopbox1779 ]
  %t6541 = call i64 @rt_add(i64 %t6540, i64 8)
  %t6542 = and i64 %t6541, -8
  %t6543 = inttoptr i64 %t6542 to ptr
  %t6544 = getelementptr i64, ptr %t6543, i64 1
  %t6545 = load double, ptr %t6544
  br label %looparithdone1778
looparithdone1778:
  %t6546 = phi double [ %t6537, %looparith1777 ], [ %t6545, %loopboxed1780 ]
  %t6547 = or i64 %t6427, 8
  %t6548 = and i64 %t6547, 7
  %t6549 = icmp eq i64 %t6548, 0
  br i1 %t6549, label %fixfast1781, label %fixslow1782
fixfast1781:
  %t6550 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6427, i64 8)
  %t6551 = extractvalue {i64, i1} %t6550, 0
  %t6552 = extractvalue {i64, i1} %t6550, 1
  br i1 %t6552, label %fixslow1782, label %fixmerge1783
fixslow1782:
  %t6553 = call i64 @rt_add(i64 %t6427, i64 8)
  br label %fixmerge1783
fixmerge1783:
  %t6554 = phi i64 [ %t6551, %fixfast1781 ], [ %t6553, %fixslow1782 ]
  br label %floloop1747
else1769:
  %t6555 = or i64 %t6427, 8
  %t6556 = and i64 %t6555, 7
  %t6557 = icmp eq i64 %t6556, 0
  br i1 %t6557, label %fixfast1784, label %fixslow1785
fixfast1784:
  %t6558 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6427, i64 8)
  %t6559 = extractvalue {i64, i1} %t6558, 0
  %t6560 = extractvalue {i64, i1} %t6558, 1
  br i1 %t6560, label %fixslow1785, label %fixmerge1786
fixslow1785:
  %t6561 = call i64 @rt_add(i64 %t6427, i64 8)
  br label %fixmerge1786
fixmerge1786:
  %t6562 = phi i64 [ %t6559, %fixfast1784 ], [ %t6561, %fixslow1785 ]
  br label %floloop1747
loopgeneric1748:
  %t6563 = and i64 %self, -8
  %t6564 = inttoptr i64 %t6563 to ptr
  %t6565 = getelementptr i64, ptr %t6564, i64 1
  %t6566 = load i64, ptr %t6565
  %t6567 = or i64 %t6566, %a0
  %t6568 = and i64 %t6567, 7
  %t6569 = icmp eq i64 %t6568, 0
  br i1 %t6569, label %fixfast1787, label %fixslow1788
fixfast1787:
  %t6570 = icmp slt i64 %t6566, %a0
  %t6571 = select i1 %t6570, i64 257, i64 1
  br label %fixmerge1789
fixslow1788:
  %t6572 = call i64 @rt_lt(i64 %t6566, i64 %a0)
  br label %fixmerge1789
fixmerge1789:
  %t6573 = phi i64 [ %t6571, %fixfast1787 ], [ %t6572, %fixslow1788 ]
  %t6574 = icmp ne i64 %t6573, 1
  br i1 %t6574, label %then1790, label %else1791
then1790:
  br label %merge1792
else1791:
  %t6575 = or i64 %a0, %t6566
  %t6576 = and i64 %t6575, 7
  %t6577 = icmp eq i64 %t6576, 0
  br i1 %t6577, label %fixfast1793, label %fixslow1794
fixfast1793:
  %t6578 = icmp eq i64 %a0, %t6566
  %t6579 = select i1 %t6578, i64 257, i64 1
  br label %fixmerge1795
fixslow1794:
  %t6580 = call i64 @rt_num_eq(i64 %a0, i64 %t6566)
  br label %fixmerge1795
fixmerge1795:
  %t6581 = phi i64 [ %t6579, %fixfast1793 ], [ %t6580, %fixslow1794 ]
  br label %merge1792
merge1792:
  %t6582 = phi i64 [ 257, %then1790 ], [ %t6581, %fixmerge1795 ]
  %t6583 = icmp ne i64 %t6582, 1
  br i1 %t6583, label %then1796, label %else1797
then1796:
  %t6584 = and i64 %self, -8
  %t6585 = inttoptr i64 %t6584 to ptr
  %t6586 = getelementptr i64, ptr %t6585, i64 2
  %t6587 = load i64, ptr %t6586
  %t6588 = ptrtoint ptr @.str.obj.478 to i64
  %t6589 = or i64 %t6588, 7
  %t6590 = call i64 @rt_string_append(i64 %t6587, i64 %t6589)
  %t6591 = load i64, ptr @"scheme.base:number->string"
  call void @rt_check_callable(i64 %t6591)
  %t6592 = and i64 %t6591, -8
  %t6593 = inttoptr i64 %t6592 to ptr
  %t6594 = load i64, ptr %t6593
  %t6595 = inttoptr i64 %t6594 to ptr
  %t6596 = call fastcc i64%t6595(i64 %t6591, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6597 = call i64 @rt_string_append(i64 %t6590, i64 %t6596)
  %t6598 = ptrtoint ptr @.str.obj.478 to i64
  %t6599 = or i64 %t6598, 7
  %t6600 = call i64 @rt_string_append(i64 %t6597, i64 %t6599)
  %t6601 = and i64 %self, -8
  %t6602 = inttoptr i64 %t6601 to ptr
  %t6603 = getelementptr i64, ptr %t6602, i64 1
  %t6604 = load i64, ptr %t6603
  %t6605 = or i64 %t6604, %a2
  %t6606 = and i64 %t6605, 7
  %t6607 = icmp eq i64 %t6606, 0
  br i1 %t6607, label %fixfast1798, label %fixslow1799
fixfast1798:
  %t6608 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6604, i64 %a2)
  %t6609 = extractvalue {i64, i1} %t6608, 0
  %t6610 = extractvalue {i64, i1} %t6608, 1
  br i1 %t6610, label %fixslow1799, label %fixmerge1800
fixslow1799:
  %t6611 = call i64 @rt_sub(i64 %t6604, i64 %a2)
  br label %fixmerge1800
fixmerge1800:
  %t6612 = phi i64 [ %t6609, %fixfast1798 ], [ %t6611, %fixslow1799 ]
  %t6613 = or i64 %t6612, 8
  %t6614 = and i64 %t6613, 7
  %t6615 = icmp eq i64 %t6614, 0
  br i1 %t6615, label %fixfast1801, label %fixslow1802
fixfast1801:
  %t6616 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6612, i64 8)
  %t6617 = extractvalue {i64, i1} %t6616, 0
  %t6618 = extractvalue {i64, i1} %t6616, 1
  br i1 %t6618, label %fixslow1802, label %fixmerge1803
fixslow1802:
  %t6619 = call i64 @rt_add(i64 %t6612, i64 8)
  br label %fixmerge1803
fixmerge1803:
  %t6620 = phi i64 [ %t6617, %fixfast1801 ], [ %t6619, %fixslow1802 ]
  %t6621 = load i64, ptr @"scheme.base:number->string"
  call void @rt_check_callable(i64 %t6621)
  %t6622 = and i64 %t6621, -8
  %t6623 = inttoptr i64 %t6622 to ptr
  %t6624 = load i64, ptr %t6623
  %t6625 = inttoptr i64 %t6624 to ptr
  %t6626 = call fastcc i64%t6625(i64 %t6621, i64 1, i64 %t6620, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6627 = call i64 @rt_string_append(i64 %t6600, i64 %t6626)
  %t6628 = ptrtoint ptr @.str.obj.480 to i64
  %t6629 = or i64 %t6628, 7
  %t6630 = call i64 @rt_string_append(i64 %t6627, i64 %t6629)
  ret i64 %t6630
else1797:
  %t6631 = and i64 %self, -8
  %t6632 = inttoptr i64 %t6631 to ptr
  %t6633 = getelementptr i64, ptr %t6632, i64 3
  %t6634 = load i64, ptr %t6633
  %t6635 = call i64 @rt_string_ref(i64 %t6634, i64 %a0)
  %t6636 = load i64, ptr @"scheme.base:char=?"
  call void @rt_check_callable(i64 %t6636)
  %t6637 = and i64 %t6636, -8
  %t6638 = inttoptr i64 %t6637 to ptr
  %t6639 = load i64, ptr %t6638
  %t6640 = inttoptr i64 %t6639 to ptr
  %t6641 = call fastcc i64%t6640(i64 %t6636, i64 2, i64 %t6635, i64 2569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6642 = icmp ne i64 %t6641, 1
  br i1 %t6642, label %then1804, label %else1805
then1804:
  %t6643 = or i64 %a0, 8
  %t6644 = and i64 %t6643, 7
  %t6645 = icmp eq i64 %t6644, 0
  br i1 %t6645, label %fixfast1806, label %fixslow1807
fixfast1806:
  %t6646 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6647 = extractvalue {i64, i1} %t6646, 0
  %t6648 = extractvalue {i64, i1} %t6646, 1
  br i1 %t6648, label %fixslow1807, label %fixmerge1808
fixslow1807:
  %t6649 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1808
fixmerge1808:
  %t6650 = phi i64 [ %t6647, %fixfast1806 ], [ %t6649, %fixslow1807 ]
  %t6651 = or i64 %a1, 8
  %t6652 = and i64 %t6651, 7
  %t6653 = icmp eq i64 %t6652, 0
  br i1 %t6653, label %fixfast1809, label %fixslow1810
fixfast1809:
  %t6654 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t6655 = extractvalue {i64, i1} %t6654, 0
  %t6656 = extractvalue {i64, i1} %t6654, 1
  br i1 %t6656, label %fixslow1810, label %fixmerge1811
fixslow1810:
  %t6657 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge1811
fixmerge1811:
  %t6658 = phi i64 [ %t6655, %fixfast1809 ], [ %t6657, %fixslow1810 ]
  %t6659 = or i64 %a0, 8
  %t6660 = and i64 %t6659, 7
  %t6661 = icmp eq i64 %t6660, 0
  br i1 %t6661, label %fixfast1812, label %fixslow1813
fixfast1812:
  %t6662 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6663 = extractvalue {i64, i1} %t6662, 0
  %t6664 = extractvalue {i64, i1} %t6662, 1
  br i1 %t6664, label %fixslow1813, label %fixmerge1814
fixslow1813:
  %t6665 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1814
fixmerge1814:
  %t6666 = phi i64 [ %t6663, %fixfast1812 ], [ %t6665, %fixslow1813 ]
  %t6667 = musttail call fastcc i64 @"scheme.base:code_1287"(i64 %self, i64 3, i64 %t6650, i64 %t6658, i64 %t6666, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6667
else1805:
  %t6668 = or i64 %a0, 8
  %t6669 = and i64 %t6668, 7
  %t6670 = icmp eq i64 %t6669, 0
  br i1 %t6670, label %fixfast1815, label %fixslow1816
fixfast1815:
  %t6671 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6672 = extractvalue {i64, i1} %t6671, 0
  %t6673 = extractvalue {i64, i1} %t6671, 1
  br i1 %t6673, label %fixslow1816, label %fixmerge1817
fixslow1816:
  %t6674 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1817
fixmerge1817:
  %t6675 = phi i64 [ %t6672, %fixfast1815 ], [ %t6674, %fixslow1816 ]
  %t6676 = musttail call fastcc i64 @"scheme.base:code_1287"(i64 %self, i64 3, i64 %t6675, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6676
}

define fastcc i64 @"scheme.base:code:rd-report"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6677 = icmp eq i64 %argc, 4
  br i1 %t6677, label %argok1819, label %arityerr1818
arityerr1818:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.482)
  unreachable
argok1819:
  %t6678 = call i64 @rt_car(i64 %a2)
  %t6679 = call i64 @rt_cdr(i64 %a2)
  %t6680 = load i64, ptr @"emit.internal:rd-fail-pos"
  %t6681 = call fastcc i64 @"emit.internal:code:rd-fail-pos"(i64 %t6680, i64 1, i64 %t6679, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6682 = load i64, ptr @.sym.slot.484
  %t6683 = icmp eq i64 %t6682, 0
  br i1 %t6683, label %intern1820, label %interned1821
intern1820:
  %t6684 = call i64 @rt_intern(ptr @.str.sym.483)
  store i64 %t6684, ptr @.sym.slot.484
  br label %interned1821
interned1821:
  %t6685 = phi i64 [ %t6682, %argok1819 ], [ %t6684, %intern1820 ]
  %t6686 = call i64 @rt_eq_p(i64 %t6678, i64 %t6685)
  %t6687 = icmp ne i64 %t6686, 1
  br i1 %t6687, label %then1822, label %else1823
then1822:
  %t6688 = ptrtoint ptr @.str.obj.486 to i64
  %t6689 = or i64 %t6688, 7
  %t6690 = ptrtoint ptr @.str.obj.488 to i64
  %t6691 = or i64 %t6690, 7
  %t6692 = call i64 @rt_cons(i64 %t6689, i64 %t6691)
  br label %merge1824
else1823:
  %t6693 = load i64, ptr @.sym.slot.490
  %t6694 = icmp eq i64 %t6693, 0
  br i1 %t6694, label %intern1825, label %interned1826
intern1825:
  %t6695 = call i64 @rt_intern(ptr @.str.sym.489)
  store i64 %t6695, ptr @.sym.slot.490
  br label %interned1826
interned1826:
  %t6696 = phi i64 [ %t6693, %else1823 ], [ %t6695, %intern1825 ]
  %t6697 = call i64 @rt_eq_p(i64 %t6678, i64 %t6696)
  %t6698 = icmp ne i64 %t6697, 1
  br i1 %t6698, label %then1827, label %else1828
then1827:
  %t6699 = ptrtoint ptr @.str.obj.492 to i64
  %t6700 = or i64 %t6699, 7
  %t6701 = ptrtoint ptr @.str.obj.488 to i64
  %t6702 = or i64 %t6701, 7
  %t6703 = call i64 @rt_cons(i64 %t6700, i64 %t6702)
  br label %merge1829
else1828:
  %t6704 = load i64, ptr @.sym.slot.494
  %t6705 = icmp eq i64 %t6704, 0
  br i1 %t6705, label %intern1830, label %interned1831
intern1830:
  %t6706 = call i64 @rt_intern(ptr @.str.sym.493)
  store i64 %t6706, ptr @.sym.slot.494
  br label %interned1831
interned1831:
  %t6707 = phi i64 [ %t6704, %else1828 ], [ %t6706, %intern1830 ]
  %t6708 = call i64 @rt_eq_p(i64 %t6678, i64 %t6707)
  %t6709 = icmp ne i64 %t6708, 1
  br i1 %t6709, label %then1832, label %else1833
then1832:
  %t6710 = ptrtoint ptr @.str.obj.496 to i64
  %t6711 = or i64 %t6710, 7
  %t6712 = call i64 @rt_string_ref(i64 %a0, i64 %t6681)
  %t6713 = call i64 @rt_char_to_integer(i64 %t6712)
  %t6714 = or i64 %t6713, 728
  %t6715 = and i64 %t6714, 7
  %t6716 = icmp eq i64 %t6715, 0
  br i1 %t6716, label %fixfast1835, label %fixslow1836
fixfast1835:
  %t6717 = icmp eq i64 %t6713, 728
  %t6718 = select i1 %t6717, i64 257, i64 1
  br label %fixmerge1837
fixslow1836:
  %t6719 = call i64 @rt_num_eq(i64 %t6713, i64 728)
  br label %fixmerge1837
fixmerge1837:
  %t6720 = phi i64 [ %t6718, %fixfast1835 ], [ %t6719, %fixslow1836 ]
  %t6721 = icmp ne i64 %t6720, 1
  br i1 %t6721, label %then1838, label %else1839
then1838:
  %t6722 = ptrtoint ptr @.str.obj.498 to i64
  %t6723 = or i64 %t6722, 7
  br label %merge1840
else1839:
  %t6724 = or i64 %t6713, 280
  %t6725 = and i64 %t6724, 7
  %t6726 = icmp eq i64 %t6725, 0
  br i1 %t6726, label %fixfast1841, label %fixslow1842
fixfast1841:
  %t6727 = icmp eq i64 %t6713, 280
  %t6728 = select i1 %t6727, i64 257, i64 1
  br label %fixmerge1843
fixslow1842:
  %t6729 = call i64 @rt_num_eq(i64 %t6713, i64 280)
  br label %fixmerge1843
fixmerge1843:
  %t6730 = phi i64 [ %t6728, %fixfast1841 ], [ %t6729, %fixslow1842 ]
  %t6731 = icmp ne i64 %t6730, 1
  br i1 %t6731, label %then1844, label %else1845
then1844:
  %t6732 = or i64 %t6681, 8
  %t6733 = and i64 %t6732, 7
  %t6734 = icmp eq i64 %t6733, 0
  br i1 %t6734, label %fixfast1847, label %fixslow1848
fixfast1847:
  %t6735 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6681, i64 8)
  %t6736 = extractvalue {i64, i1} %t6735, 0
  %t6737 = extractvalue {i64, i1} %t6735, 1
  br i1 %t6737, label %fixslow1848, label %fixmerge1849
fixslow1848:
  %t6738 = call i64 @rt_add(i64 %t6681, i64 8)
  br label %fixmerge1849
fixmerge1849:
  %t6739 = phi i64 [ %t6736, %fixfast1847 ], [ %t6738, %fixslow1848 ]
  %t6740 = or i64 %t6739, %a1
  %t6741 = and i64 %t6740, 7
  %t6742 = icmp eq i64 %t6741, 0
  br i1 %t6742, label %fixfast1850, label %fixslow1851
fixfast1850:
  %t6743 = icmp slt i64 %t6739, %a1
  %t6744 = select i1 %t6743, i64 257, i64 1
  br label %fixmerge1852
fixslow1851:
  %t6745 = call i64 @rt_lt(i64 %t6739, i64 %a1)
  br label %fixmerge1852
fixmerge1852:
  %t6746 = phi i64 [ %t6744, %fixfast1850 ], [ %t6745, %fixslow1851 ]
  %t6747 = icmp ne i64 %t6746, 1
  br i1 %t6747, label %then1853, label %else1854
then1853:
  %t6748 = or i64 %t6681, 8
  %t6749 = and i64 %t6748, 7
  %t6750 = icmp eq i64 %t6749, 0
  br i1 %t6750, label %fixfast1856, label %fixslow1857
fixfast1856:
  %t6751 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6681, i64 8)
  %t6752 = extractvalue {i64, i1} %t6751, 0
  %t6753 = extractvalue {i64, i1} %t6751, 1
  br i1 %t6753, label %fixslow1857, label %fixmerge1858
fixslow1857:
  %t6754 = call i64 @rt_add(i64 %t6681, i64 8)
  br label %fixmerge1858
fixmerge1858:
  %t6755 = phi i64 [ %t6752, %fixfast1856 ], [ %t6754, %fixslow1857 ]
  %t6756 = call i64 @rt_string_ref(i64 %a0, i64 %t6755)
  %t6757 = call i64 @rt_char_to_integer(i64 %t6756)
  %t6758 = or i64 %t6757, 936
  %t6759 = and i64 %t6758, 7
  %t6760 = icmp eq i64 %t6759, 0
  br i1 %t6760, label %fixfast1859, label %fixslow1860
fixfast1859:
  %t6761 = icmp eq i64 %t6757, 936
  %t6762 = select i1 %t6761, i64 257, i64 1
  br label %fixmerge1861
fixslow1860:
  %t6763 = call i64 @rt_num_eq(i64 %t6757, i64 936)
  br label %fixmerge1861
fixmerge1861:
  %t6764 = phi i64 [ %t6762, %fixfast1859 ], [ %t6763, %fixslow1860 ]
  br label %merge1855
else1854:
  br label %merge1855
merge1855:
  %t6765 = phi i64 [ %t6764, %fixmerge1861 ], [ 1, %else1854 ]
  br label %merge1846
else1845:
  br label %merge1846
merge1846:
  %t6766 = phi i64 [ %t6765, %merge1855 ], [ 1, %else1845 ]
  %t6767 = icmp ne i64 %t6766, 1
  br i1 %t6767, label %then1862, label %else1863
then1862:
  %t6768 = ptrtoint ptr @.str.obj.500 to i64
  %t6769 = or i64 %t6768, 7
  br label %merge1864
else1863:
  %t6770 = or i64 %t6713, 280
  %t6771 = and i64 %t6770, 7
  %t6772 = icmp eq i64 %t6771, 0
  br i1 %t6772, label %fixfast1865, label %fixslow1866
fixfast1865:
  %t6773 = icmp eq i64 %t6713, 280
  %t6774 = select i1 %t6773, i64 257, i64 1
  br label %fixmerge1867
fixslow1866:
  %t6775 = call i64 @rt_num_eq(i64 %t6713, i64 280)
  br label %fixmerge1867
fixmerge1867:
  %t6776 = phi i64 [ %t6774, %fixfast1865 ], [ %t6775, %fixslow1866 ]
  %t6777 = icmp ne i64 %t6776, 1
  br i1 %t6777, label %then1868, label %else1869
then1868:
  %t6778 = ptrtoint ptr @.str.obj.502 to i64
  %t6779 = or i64 %t6778, 7
  br label %merge1870
else1869:
  %t6780 = ptrtoint ptr @.str.obj.504 to i64
  %t6781 = or i64 %t6780, 7
  br label %merge1870
merge1870:
  %t6782 = phi i64 [ %t6779, %then1868 ], [ %t6781, %else1869 ]
  br label %merge1864
merge1864:
  %t6783 = phi i64 [ %t6769, %then1862 ], [ %t6782, %merge1870 ]
  br label %merge1840
merge1840:
  %t6784 = phi i64 [ %t6723, %then1838 ], [ %t6783, %merge1864 ]
  %t6785 = call i64 @rt_string_append(i64 %t6711, i64 %t6784)
  %t6786 = ptrtoint ptr @.str.obj.488 to i64
  %t6787 = or i64 %t6786, 7
  %t6788 = call i64 @rt_cons(i64 %t6785, i64 %t6787)
  br label %merge1834
else1833:
  %t6789 = load i64, ptr @.sym.slot.506
  %t6790 = icmp eq i64 %t6789, 0
  br i1 %t6790, label %intern1871, label %interned1872
intern1871:
  %t6791 = call i64 @rt_intern(ptr @.str.sym.505)
  store i64 %t6791, ptr @.sym.slot.506
  br label %interned1872
interned1872:
  %t6792 = phi i64 [ %t6789, %else1833 ], [ %t6791, %intern1871 ]
  %t6793 = call i64 @rt_eq_p(i64 %t6678, i64 %t6792)
  %t6794 = icmp ne i64 %t6793, 1
  br i1 %t6794, label %then1873, label %else1874
then1873:
  %t6795 = ptrtoint ptr @.str.obj.508 to i64
  %t6796 = or i64 %t6795, 7
  %t6797 = ptrtoint ptr @.str.obj.488 to i64
  %t6798 = or i64 %t6797, 7
  %t6799 = call i64 @rt_cons(i64 %t6796, i64 %t6798)
  br label %merge1875
else1874:
  %t6800 = load i64, ptr @.sym.slot.510
  %t6801 = icmp eq i64 %t6800, 0
  br i1 %t6801, label %intern1876, label %interned1877
intern1876:
  %t6802 = call i64 @rt_intern(ptr @.str.sym.509)
  store i64 %t6802, ptr @.sym.slot.510
  br label %interned1877
interned1877:
  %t6803 = phi i64 [ %t6800, %else1874 ], [ %t6802, %intern1876 ]
  %t6804 = call i64 @rt_eq_p(i64 %t6678, i64 %t6803)
  %t6805 = icmp ne i64 %t6804, 1
  br i1 %t6805, label %then1878, label %else1879
then1878:
  %t6806 = ptrtoint ptr @.str.obj.512 to i64
  %t6807 = or i64 %t6806, 7
  %t6808 = call i64 @rt_cons(i64 %t6807, i64 1)
  br label %merge1880
else1879:
  %t6809 = load i64, ptr @.sym.slot.514
  %t6810 = icmp eq i64 %t6809, 0
  br i1 %t6810, label %intern1881, label %interned1882
intern1881:
  %t6811 = call i64 @rt_intern(ptr @.str.sym.513)
  store i64 %t6811, ptr @.sym.slot.514
  br label %interned1882
interned1882:
  %t6812 = phi i64 [ %t6809, %else1879 ], [ %t6811, %intern1881 ]
  %t6813 = call i64 @rt_eq_p(i64 %t6678, i64 %t6812)
  %t6814 = icmp ne i64 %t6813, 1
  br i1 %t6814, label %then1883, label %else1884
then1883:
  %t6815 = ptrtoint ptr @.str.obj.516 to i64
  %t6816 = or i64 %t6815, 7
  %t6817 = call i64 @rt_cons(i64 %t6816, i64 1)
  br label %merge1885
else1884:
  %t6818 = load i64, ptr @.sym.slot.518
  %t6819 = icmp eq i64 %t6818, 0
  br i1 %t6819, label %intern1886, label %interned1887
intern1886:
  %t6820 = call i64 @rt_intern(ptr @.str.sym.517)
  store i64 %t6820, ptr @.sym.slot.518
  br label %interned1887
interned1887:
  %t6821 = phi i64 [ %t6818, %else1884 ], [ %t6820, %intern1886 ]
  %t6822 = call i64 @rt_eq_p(i64 %t6678, i64 %t6821)
  %t6823 = icmp ne i64 %t6822, 1
  br i1 %t6823, label %then1888, label %else1889
then1888:
  %t6824 = ptrtoint ptr @.str.obj.520 to i64
  %t6825 = or i64 %t6824, 7
  %t6826 = call i64 @rt_cons(i64 %t6825, i64 1)
  br label %merge1890
else1889:
  %t6827 = load i64, ptr @.sym.slot.522
  %t6828 = icmp eq i64 %t6827, 0
  br i1 %t6828, label %intern1891, label %interned1892
intern1891:
  %t6829 = call i64 @rt_intern(ptr @.str.sym.521)
  store i64 %t6829, ptr @.sym.slot.522
  br label %interned1892
interned1892:
  %t6830 = phi i64 [ %t6827, %else1889 ], [ %t6829, %intern1891 ]
  %t6831 = call i64 @rt_eq_p(i64 %t6678, i64 %t6830)
  %t6832 = icmp ne i64 %t6831, 1
  br i1 %t6832, label %then1893, label %else1894
then1893:
  %t6833 = ptrtoint ptr @.str.obj.524 to i64
  %t6834 = or i64 %t6833, 7
  %t6835 = call i64 @rt_cons(i64 %t6834, i64 1)
  br label %merge1895
else1894:
  %t6836 = load i64, ptr @.sym.slot.526
  %t6837 = icmp eq i64 %t6836, 0
  br i1 %t6837, label %intern1896, label %interned1897
intern1896:
  %t6838 = call i64 @rt_intern(ptr @.str.sym.525)
  store i64 %t6838, ptr @.sym.slot.526
  br label %interned1897
interned1897:
  %t6839 = phi i64 [ %t6836, %else1894 ], [ %t6838, %intern1896 ]
  %t6840 = call i64 @rt_eq_p(i64 %t6678, i64 %t6839)
  %t6841 = icmp ne i64 %t6840, 1
  br i1 %t6841, label %then1898, label %else1899
then1898:
  %t6842 = ptrtoint ptr @.str.obj.528 to i64
  %t6843 = or i64 %t6842, 7
  %t6844 = call i64 @rt_cons(i64 %t6843, i64 1)
  br label %merge1900
else1899:
  %t6845 = load i64, ptr @.sym.slot.530
  %t6846 = icmp eq i64 %t6845, 0
  br i1 %t6846, label %intern1901, label %interned1902
intern1901:
  %t6847 = call i64 @rt_intern(ptr @.str.sym.529)
  store i64 %t6847, ptr @.sym.slot.530
  br label %interned1902
interned1902:
  %t6848 = phi i64 [ %t6845, %else1899 ], [ %t6847, %intern1901 ]
  %t6849 = call i64 @rt_eq_p(i64 %t6678, i64 %t6848)
  %t6850 = icmp ne i64 %t6849, 1
  br i1 %t6850, label %then1903, label %else1904
then1903:
  %t6851 = ptrtoint ptr @.str.obj.532 to i64
  %t6852 = or i64 %t6851, 7
  %t6853 = call i64 @rt_cons(i64 %t6852, i64 1)
  br label %merge1905
else1904:
  %t6854 = load i64, ptr @.sym.slot.534
  %t6855 = icmp eq i64 %t6854, 0
  br i1 %t6855, label %intern1906, label %interned1907
intern1906:
  %t6856 = call i64 @rt_intern(ptr @.str.sym.533)
  store i64 %t6856, ptr @.sym.slot.534
  br label %interned1907
interned1907:
  %t6857 = phi i64 [ %t6854, %else1904 ], [ %t6856, %intern1906 ]
  %t6858 = call i64 @rt_eq_p(i64 %t6678, i64 %t6857)
  %t6859 = icmp ne i64 %t6858, 1
  br i1 %t6859, label %then1908, label %else1909
then1908:
  %t6860 = ptrtoint ptr @.str.obj.536 to i64
  %t6861 = or i64 %t6860, 7
  %t6862 = ptrtoint ptr @.str.obj.538 to i64
  %t6863 = or i64 %t6862, 7
  %t6864 = call i64 @rt_cons(i64 %t6861, i64 %t6863)
  br label %merge1910
else1909:
  %t6865 = load i64, ptr @.sym.slot.540
  %t6866 = icmp eq i64 %t6865, 0
  br i1 %t6866, label %intern1911, label %interned1912
intern1911:
  %t6867 = call i64 @rt_intern(ptr @.str.sym.539)
  store i64 %t6867, ptr @.sym.slot.540
  br label %interned1912
interned1912:
  %t6868 = phi i64 [ %t6865, %else1909 ], [ %t6867, %intern1911 ]
  %t6869 = call i64 @rt_eq_p(i64 %t6678, i64 %t6868)
  %t6870 = icmp ne i64 %t6869, 1
  br i1 %t6870, label %then1913, label %else1914
then1913:
  %t6871 = ptrtoint ptr @.str.obj.542 to i64
  %t6872 = or i64 %t6871, 7
  %t6873 = ptrtoint ptr @.str.obj.538 to i64
  %t6874 = or i64 %t6873, 7
  %t6875 = call i64 @rt_cons(i64 %t6872, i64 %t6874)
  br label %merge1915
else1914:
  %t6876 = load i64, ptr @.sym.slot.544
  %t6877 = icmp eq i64 %t6876, 0
  br i1 %t6877, label %intern1916, label %interned1917
intern1916:
  %t6878 = call i64 @rt_intern(ptr @.str.sym.543)
  store i64 %t6878, ptr @.sym.slot.544
  br label %interned1917
interned1917:
  %t6879 = phi i64 [ %t6876, %else1914 ], [ %t6878, %intern1916 ]
  %t6880 = call i64 @rt_eq_p(i64 %t6678, i64 %t6879)
  %t6881 = icmp ne i64 %t6880, 1
  br i1 %t6881, label %then1918, label %else1919
then1918:
  %t6882 = ptrtoint ptr @.str.obj.546 to i64
  %t6883 = or i64 %t6882, 7
  %t6884 = ptrtoint ptr @.str.obj.548 to i64
  %t6885 = or i64 %t6884, 7
  %t6886 = call i64 @rt_string_append(i64 %t6883, i64 %t6885)
  %t6887 = call i64 @rt_cons(i64 %t6886, i64 1)
  br label %merge1920
else1919:
  %t6888 = ptrtoint ptr @.str.obj.550 to i64
  %t6889 = or i64 %t6888, 7
  %t6890 = call i64 @rt_cons(i64 %t6889, i64 1)
  br label %merge1920
merge1920:
  %t6891 = phi i64 [ %t6887, %then1918 ], [ %t6890, %else1919 ]
  br label %merge1915
merge1915:
  %t6892 = phi i64 [ %t6875, %then1913 ], [ %t6891, %merge1920 ]
  br label %merge1910
merge1910:
  %t6893 = phi i64 [ %t6864, %then1908 ], [ %t6892, %merge1915 ]
  br label %merge1905
merge1905:
  %t6894 = phi i64 [ %t6853, %then1903 ], [ %t6893, %merge1910 ]
  br label %merge1900
merge1900:
  %t6895 = phi i64 [ %t6844, %then1898 ], [ %t6894, %merge1905 ]
  br label %merge1895
merge1895:
  %t6896 = phi i64 [ %t6835, %then1893 ], [ %t6895, %merge1900 ]
  br label %merge1890
merge1890:
  %t6897 = phi i64 [ %t6826, %then1888 ], [ %t6896, %merge1895 ]
  br label %merge1885
merge1885:
  %t6898 = phi i64 [ %t6817, %then1883 ], [ %t6897, %merge1890 ]
  br label %merge1880
merge1880:
  %t6899 = phi i64 [ %t6808, %then1878 ], [ %t6898, %merge1885 ]
  br label %merge1875
merge1875:
  %t6900 = phi i64 [ %t6799, %then1873 ], [ %t6899, %merge1880 ]
  br label %merge1834
merge1834:
  %t6901 = phi i64 [ %t6788, %merge1840 ], [ %t6900, %merge1875 ]
  br label %merge1829
merge1829:
  %t6902 = phi i64 [ %t6703, %then1827 ], [ %t6901, %merge1834 ]
  br label %merge1824
merge1824:
  %t6903 = phi i64 [ %t6692, %then1822 ], [ %t6902, %merge1829 ]
  %t6904 = call i64 @rt_car(i64 %t6903)
  %t6905 = call i64 @rt_cdr(i64 %t6903)
  %t6906 = icmp ne i64 %a3, 1
  br i1 %t6906, label %then1921, label %else1922
then1921:
  %t6907 = call ptr @rt_alloc_words(i64 5)
  %t6908 = ptrtoint ptr %t6907 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1287" to i64), ptr %t6907
  %t6909 = or i64 %t6908, 4
  %t6910 = getelementptr i64, ptr %t6907, i64 1
  store i64 %t6681, ptr %t6910
  %t6911 = getelementptr i64, ptr %t6907, i64 2
  store i64 %a3, ptr %t6911
  %t6912 = getelementptr i64, ptr %t6907, i64 3
  store i64 %a0, ptr %t6912
  %t6913 = getelementptr i64, ptr %t6907, i64 4
  store i64 %t6909, ptr %t6913
  %t6914 = call fastcc i64 @"scheme.base:code_1287"(i64 %t6909, i64 3, i64 0, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6915 = icmp ne i64 %t6905, 1
  br i1 %t6915, label %then1923, label %else1924
then1923:
  %t6916 = call i64 @rt_string_append(i64 %t6914, i64 %t6904)
  %t6917 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t6917)
  %t6918 = and i64 %t6917, -8
  %t6919 = inttoptr i64 %t6918 to ptr
  %t6920 = load i64, ptr %t6919
  %t6921 = inttoptr i64 %t6920 to ptr
  %t6922 = musttail call fastcc i64 %t6921(i64 %t6917, i64 1, i64 %t6916, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6922
else1924:
  %t6923 = call i64 @rt_string_append(i64 %t6914, i64 %t6904)
  %t6924 = load i64, ptr @"emit.internal:rd-token-at"
  %t6925 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t6924, i64 3, i64 %a0, i64 %a1, i64 %t6681, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6926 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t6926)
  %t6927 = and i64 %t6926, -8
  %t6928 = inttoptr i64 %t6927 to ptr
  %t6929 = load i64, ptr %t6928
  %t6930 = inttoptr i64 %t6929 to ptr
  %t6931 = musttail call fastcc i64 %t6930(i64 %t6926, i64 2, i64 %t6923, i64 %t6925, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6931
else1922:
  %t6932 = icmp ne i64 %t6905, 1
  br i1 %t6932, label %then1925, label %else1926
then1925:
  %t6933 = load i64, ptr @.sym.slot.206
  %t6934 = icmp eq i64 %t6933, 0
  br i1 %t6934, label %intern1927, label %interned1928
intern1927:
  %t6935 = call i64 @rt_intern(ptr @.str.sym.205)
  store i64 %t6935, ptr @.sym.slot.206
  br label %interned1928
interned1928:
  %t6936 = phi i64 [ %t6933, %then1925 ], [ %t6935, %intern1927 ]
  %t6937 = call i64 @rt_string_append(i64 %t6904, i64 %t6905)
  %t6938 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t6938)
  %t6939 = and i64 %t6938, -8
  %t6940 = inttoptr i64 %t6939 to ptr
  %t6941 = load i64, ptr %t6940
  %t6942 = inttoptr i64 %t6941 to ptr
  %t6943 = musttail call fastcc i64 %t6942(i64 %t6938, i64 3, i64 %t6936, i64 %t6937, i64 %t6681, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6943
else1926:
  %t6944 = load i64, ptr @.sym.slot.206
  %t6945 = icmp eq i64 %t6944, 0
  br i1 %t6945, label %intern1929, label %interned1930
intern1929:
  %t6946 = call i64 @rt_intern(ptr @.str.sym.205)
  store i64 %t6946, ptr @.sym.slot.206
  br label %interned1930
interned1930:
  %t6947 = phi i64 [ %t6944, %else1926 ], [ %t6946, %intern1929 ]
  %t6948 = load i64, ptr @"emit.internal:rd-token-at"
  %t6949 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t6948, i64 3, i64 %a0, i64 %a1, i64 %t6681, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6950 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t6950)
  %t6951 = and i64 %t6950, -8
  %t6952 = inttoptr i64 %t6951 to ptr
  %t6953 = load i64, ptr %t6952
  %t6954 = inttoptr i64 %t6953 to ptr
  %t6955 = musttail call fastcc i64 %t6954(i64 %t6950, i64 3, i64 %t6947, i64 %t6904, i64 %t6949, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6955
}

define fastcc i64 @"scheme.base:code:port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6959 = icmp eq i64 %argc, 1
  br i1 %t6959, label %argok1932, label %arityerr1931
arityerr1931:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.552)
  unreachable
argok1932:
  %t6960 = load i64, ptr @"emit.internal:%port-rtd"
  %t6961 = call fastcc i64 @"emit.internal:code:%port-rtd"(i64 %t6960, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6962 = call i64 @rt_record_of_type_p(i64 %a0, i64 %t6961)
  ret i64 %t6962
}

define fastcc i64 @"scheme.base:code:input-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6966 = icmp eq i64 %argc, 1
  br i1 %t6966, label %argok1934, label %arityerr1933
arityerr1933:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.554)
  unreachable
argok1934:
  %t6967 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t6967)
  %t6968 = call fastcc i64 @"scheme.base:code:port?"(i64 %t6967, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6969 = icmp ne i64 %t6968, 1
  br i1 %t6969, label %then1935, label %else1936
then1935:
  %t6970 = call i64 @rt_record_ref(i64 %a0, i64 8)
  ret i64 %t6970
else1936:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:output-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6974 = icmp eq i64 %argc, 1
  br i1 %t6974, label %argok1938, label %arityerr1937
arityerr1937:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.556)
  unreachable
argok1938:
  %t6975 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t6975)
  %t6976 = call fastcc i64 @"scheme.base:code:port?"(i64 %t6975, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6977 = icmp ne i64 %t6976, 1
  br i1 %t6977, label %then1939, label %else1940
then1939:
  %t6978 = call i64 @rt_record_ref(i64 %a0, i64 8)
  %t6979 = call i64 @rt_not(i64 %t6978)
  ret i64 %t6979
else1940:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:textual-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6983 = icmp eq i64 %argc, 1
  br i1 %t6983, label %argok1942, label %arityerr1941
arityerr1941:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.558)
  unreachable
argok1942:
  %t6984 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t6984)
  %t6985 = call fastcc i64 @"scheme.base:code:port?"(i64 %t6984, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6986 = icmp ne i64 %t6985, 1
  br i1 %t6986, label %then1943, label %else1944
then1943:
  %t6987 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t6988 = call i64 @rt_not(i64 %t6987)
  ret i64 %t6988
else1944:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:binary-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6992 = icmp eq i64 %argc, 1
  br i1 %t6992, label %argok1946, label %arityerr1945
arityerr1945:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.560)
  unreachable
argok1946:
  %t6993 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t6993)
  %t6994 = call fastcc i64 @"scheme.base:code:port?"(i64 %t6993, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6995 = icmp ne i64 %t6994, 1
  br i1 %t6995, label %then1947, label %else1948
then1947:
  %t6996 = call i64 @rt_record_ref(i64 %a0, i64 56)
  ret i64 %t6996
else1948:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:input-port-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7000 = icmp eq i64 %argc, 1
  br i1 %t7000, label %argok1950, label %arityerr1949
arityerr1949:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.562)
  unreachable
argok1950:
  %t7001 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t7001)
  %t7002 = call fastcc i64 @"scheme.base:code:input-port?"(i64 %t7001, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7003 = icmp ne i64 %t7002, 1
  br i1 %t7003, label %then1951, label %else1952
then1951:
  %t7004 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t7005 = call i64 @rt_not(i64 %t7004)
  ret i64 %t7005
else1952:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:output-port-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7009 = icmp eq i64 %argc, 1
  br i1 %t7009, label %argok1954, label %arityerr1953
arityerr1953:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.564)
  unreachable
argok1954:
  %t7010 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t7010)
  %t7011 = call fastcc i64 @"scheme.base:code:output-port?"(i64 %t7010, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7012 = icmp ne i64 %t7011, 1
  br i1 %t7012, label %then1955, label %else1956
then1955:
  %t7013 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t7014 = call i64 @rt_not(i64 %t7013)
  ret i64 %t7014
else1956:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:%check-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7018 = icmp eq i64 %argc, 2
  br i1 %t7018, label %argok1958, label %arityerr1957
arityerr1957:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.566)
  unreachable
argok1958:
  %t7019 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t7019)
  %t7020 = call fastcc i64 @"scheme.base:code:input-port?"(i64 %t7019, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7021 = call i64 @rt_not(i64 %t7020)
  %t7022 = icmp ne i64 %t7021, 1
  br i1 %t7022, label %then1959, label %else1960
then1959:
  %t7023 = ptrtoint ptr @.str.obj.568 to i64
  %t7024 = or i64 %t7023, 7
  %t7025 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7025)
  %t7026 = and i64 %t7025, -8
  %t7027 = inttoptr i64 %t7026 to ptr
  %t7028 = load i64, ptr %t7027
  %t7029 = inttoptr i64 %t7028 to ptr
  %t7030 = musttail call fastcc i64 %t7029(i64 %t7025, i64 3, i64 %a1, i64 %t7024, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7030
else1960:
  %t7031 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t7032 = icmp ne i64 %t7031, 1
  br i1 %t7032, label %then1961, label %else1962
then1961:
  %t7033 = ptrtoint ptr @.str.obj.570 to i64
  %t7034 = or i64 %t7033, 7
  %t7035 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7035)
  %t7036 = and i64 %t7035, -8
  %t7037 = inttoptr i64 %t7036 to ptr
  %t7038 = load i64, ptr %t7037
  %t7039 = inttoptr i64 %t7038 to ptr
  %t7040 = musttail call fastcc i64 %t7039(i64 %t7035, i64 3, i64 %a1, i64 %t7034, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7040
else1962:
  %t7041 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t7042 = icmp ne i64 %t7041, 1
  br i1 %t7042, label %then1963, label %else1964
then1963:
  %t7043 = ptrtoint ptr @.str.obj.572 to i64
  %t7044 = or i64 %t7043, 7
  %t7045 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7045)
  %t7046 = and i64 %t7045, -8
  %t7047 = inttoptr i64 %t7046 to ptr
  %t7048 = load i64, ptr %t7047
  %t7049 = inttoptr i64 %t7048 to ptr
  %t7050 = musttail call fastcc i64 %t7049(i64 %t7045, i64 3, i64 %a1, i64 %t7044, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7050
else1964:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:%input-port-arg1"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7054 = icmp eq i64 %argc, 3
  br i1 %t7054, label %argok1966, label %arityerr1965
arityerr1965:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.574)
  unreachable
argok1966:
  %t7055 = call i64 @rt_null_p(i64 %a1)
  %t7056 = icmp ne i64 %t7055, 1
  br i1 %t7056, label %then1967, label %else1968
then1967:
  %t7057 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t7057)
  %t7058 = musttail call fastcc i64 @"scheme.base:code:%check-input-port"(i64 %t7057, i64 2, i64 %a0, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7058
else1968:
  %t7059 = ptrtoint ptr @.str.obj.576 to i64
  %t7060 = or i64 %t7059, 7
  %t7061 = call i64 @rt_cons(i64 %a0, i64 %a1)
  %t7062 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7062)
  %t7063 = and i64 %t7062, -8
  %t7064 = inttoptr i64 %t7063 to ptr
  %t7065 = load i64, ptr %t7064
  %t7066 = inttoptr i64 %t7065 to ptr
  %t7067 = musttail call fastcc i64 %t7066(i64 %t7062, i64 3, i64 %a2, i64 %t7060, i64 %t7061, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7067
}

define fastcc i64 @"scheme.base:code:%check-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7071 = icmp eq i64 %argc, 2
  br i1 %t7071, label %argok1970, label %arityerr1969
arityerr1969:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.578)
  unreachable
argok1970:
  %t7072 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t7072)
  %t7073 = call fastcc i64 @"scheme.base:code:output-port?"(i64 %t7072, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7074 = call i64 @rt_not(i64 %t7073)
  %t7075 = icmp ne i64 %t7074, 1
  br i1 %t7075, label %then1971, label %else1972
then1971:
  %t7076 = ptrtoint ptr @.str.obj.580 to i64
  %t7077 = or i64 %t7076, 7
  %t7078 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7078)
  %t7079 = and i64 %t7078, -8
  %t7080 = inttoptr i64 %t7079 to ptr
  %t7081 = load i64, ptr %t7080
  %t7082 = inttoptr i64 %t7081 to ptr
  %t7083 = musttail call fastcc i64 %t7082(i64 %t7078, i64 3, i64 %a1, i64 %t7077, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7083
else1972:
  %t7084 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t7085 = icmp ne i64 %t7084, 1
  br i1 %t7085, label %then1973, label %else1974
then1973:
  %t7086 = ptrtoint ptr @.str.obj.570 to i64
  %t7087 = or i64 %t7086, 7
  %t7088 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7088)
  %t7089 = and i64 %t7088, -8
  %t7090 = inttoptr i64 %t7089 to ptr
  %t7091 = load i64, ptr %t7090
  %t7092 = inttoptr i64 %t7091 to ptr
  %t7093 = musttail call fastcc i64 %t7092(i64 %t7088, i64 3, i64 %a1, i64 %t7087, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7093
else1974:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_1323"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7097 = icmp eq i64 %argc, 0
  br i1 %t7097, label %argok1976, label %arityerr1975
arityerr1975:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.582)
  unreachable
argok1976:
  %t7098 = and i64 %self, -8
  %t7099 = inttoptr i64 %t7098 to ptr
  %t7100 = getelementptr i64, ptr %t7099, i64 1
  %t7101 = load i64, ptr %t7100
  %t7102 = call i64 @rt_record_ref(i64 %t7101, i64 16)
  %t7103 = and i64 %self, -8
  %t7104 = inttoptr i64 %t7103 to ptr
  %t7105 = getelementptr i64, ptr %t7104, i64 2
  %t7106 = load i64, ptr %t7105
  %t7107 = call i64 @rt_string_length(i64 %t7102)
  %t7108 = or i64 %t7106, %t7107
  %t7109 = and i64 %t7108, 7
  %t7110 = icmp eq i64 %t7109, 0
  br i1 %t7110, label %fixfast1977, label %fixslow1978
fixfast1977:
  %t7111 = icmp slt i64 %t7106, %t7107
  %t7112 = select i1 %t7111, i64 257, i64 1
  br label %fixmerge1979
fixslow1978:
  %t7113 = call i64 @rt_lt(i64 %t7106, i64 %t7107)
  br label %fixmerge1979
fixmerge1979:
  %t7114 = phi i64 [ %t7112, %fixfast1977 ], [ %t7113, %fixslow1978 ]
  %t7115 = icmp ne i64 %t7114, 1
  br i1 %t7115, label %then1980, label %else1981
then1980:
  ret i64 %t7102
else1981:
  %t7116 = and i64 %self, -8
  %t7117 = inttoptr i64 %t7116 to ptr
  %t7118 = getelementptr i64, ptr %t7117, i64 1
  %t7119 = load i64, ptr %t7118
  %t7120 = call i64 @rt_stdin_refill(i64 %t7119)
  %t7121 = icmp ne i64 %t7120, 1
  br i1 %t7121, label %then1982, label %else1983
then1982:
  %t7122 = and i64 %self, -8
  %t7123 = inttoptr i64 %t7122 to ptr
  %t7124 = getelementptr i64, ptr %t7123, i64 1
  %t7125 = load i64, ptr %t7124
  %t7126 = call i64 @rt_record_set(i64 %t7125, i64 16, i64 %t7120)
  %t7127 = musttail call fastcc i64 @"scheme.base:code_1323"(i64 %self, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7127
else1983:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_1321"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7128 = icmp eq i64 %argc, 1
  br i1 %t7128, label %argok1985, label %arityerr1984
arityerr1984:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok1985:
  %t7129 = call ptr @rt_alloc_words(i64 4)
  %t7130 = ptrtoint ptr %t7129 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1323" to i64), ptr %t7129
  %t7131 = or i64 %t7130, 4
  %t7132 = and i64 %self, -8
  %t7133 = inttoptr i64 %t7132 to ptr
  %t7134 = getelementptr i64, ptr %t7133, i64 1
  %t7135 = load i64, ptr %t7134
  %t7136 = getelementptr i64, ptr %t7129, i64 1
  store i64 %t7135, ptr %t7136
  %t7137 = getelementptr i64, ptr %t7129, i64 2
  store i64 %a0, ptr %t7137
  %t7138 = getelementptr i64, ptr %t7129, i64 3
  store i64 %t7131, ptr %t7138
  %t7139 = musttail call fastcc i64 @"scheme.base:code_1323"(i64 %t7131, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7139
}

define fastcc i64 @"scheme.base:code:%stdin-source"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7140 = icmp eq i64 %argc, 1
  br i1 %t7140, label %argok1987, label %arityerr1986
arityerr1986:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.584)
  unreachable
argok1987:
  %t7141 = call ptr @rt_alloc_words(i64 2)
  %t7142 = ptrtoint ptr %t7141 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1321" to i64), ptr %t7141
  %t7143 = getelementptr i64, ptr %t7141, i64 1
  store i64 %a0, ptr %t7143
  %t7144 = or i64 %t7142, 4
  ret i64 %t7144
}

define fastcc i64 @"scheme.base:code:open-input-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7148 = icmp eq i64 %argc, 1
  br i1 %t7148, label %argok1989, label %arityerr1988
arityerr1988:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.586)
  unreachable
argok1989:
  %t7149 = load i64, ptr @"emit.internal:%make-port"
  %t7150 = musttail call fastcc i64 @"emit.internal:code:%make-port"(i64 %t7149, i64 6, i64 1, i64 257, i64 %a0, i64 0, i64 257, i64 1, i64 0, i64 0, ptr null)
  ret i64 %t7150
}

define fastcc i64 @"scheme.base:code:%port-has?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7154 = icmp eq i64 %argc, 2
  br i1 %t7154, label %argok1991, label %arityerr1990
arityerr1990:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.588)
  unreachable
argok1991:
  %t7155 = load i64, ptr @"emit.internal:%port-buf"
  %t7156 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7155, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7157 = call i64 @rt_string_length(i64 %t7156)
  %t7158 = or i64 %a1, %t7157
  %t7159 = and i64 %t7158, 7
  %t7160 = icmp eq i64 %t7159, 0
  br i1 %t7160, label %fixfast1992, label %fixslow1993
fixfast1992:
  %t7161 = icmp slt i64 %a1, %t7157
  %t7162 = select i1 %t7161, i64 257, i64 1
  br label %fixmerge1994
fixslow1993:
  %t7163 = call i64 @rt_lt(i64 %a1, i64 %t7157)
  br label %fixmerge1994
fixmerge1994:
  %t7164 = phi i64 [ %t7162, %fixfast1992 ], [ %t7163, %fixslow1993 ]
  %t7165 = icmp ne i64 %t7164, 1
  br i1 %t7165, label %then1995, label %else1996
then1995:
  ret i64 %t7164
else1996:
  %t7166 = load i64, ptr @"emit.internal:%port-more"
  %t7167 = call fastcc i64 @"emit.internal:code:%port-more"(i64 %t7166, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7168 = icmp ne i64 %t7167, 1
  br i1 %t7168, label %then1997, label %else1998
then1997:
  call void @rt_check_callable(i64 %t7167)
  %t7169 = and i64 %t7167, -8
  %t7170 = inttoptr i64 %t7169 to ptr
  %t7171 = load i64, ptr %t7170
  %t7172 = inttoptr i64 %t7171 to ptr
  %t7173 = call fastcc i64%t7172(i64 %t7167, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7174 = icmp ne i64 %t7173, 1
  br i1 %t7174, label %then1999, label %else2000
then1999:
  ret i64 257
else2000:
  ret i64 1
else1998:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:%port-at-eof?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7178 = icmp eq i64 %argc, 1
  br i1 %t7178, label %argok2002, label %arityerr2001
arityerr2001:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.590)
  unreachable
argok2002:
  %t7179 = load i64, ptr @"emit.internal:%port-compact!"
  %t7180 = call fastcc i64 @"emit.internal:code:%port-compact!"(i64 %t7179, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7181 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t7182 = load i64, ptr @"emit.internal:%port-buf"
  %t7183 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7182, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7184 = call i64 @rt_string_length(i64 %t7183)
  %t7185 = or i64 %t7181, %t7184
  %t7186 = and i64 %t7185, 7
  %t7187 = icmp eq i64 %t7186, 0
  br i1 %t7187, label %fixfast2003, label %fixslow2004
fixfast2003:
  %t7188 = icmp slt i64 %t7181, %t7184
  %t7189 = select i1 %t7188, i64 257, i64 1
  br label %fixmerge2005
fixslow2004:
  %t7190 = call i64 @rt_lt(i64 %t7181, i64 %t7184)
  br label %fixmerge2005
fixmerge2005:
  %t7191 = phi i64 [ %t7189, %fixfast2003 ], [ %t7190, %fixslow2004 ]
  %t7192 = icmp ne i64 %t7191, 1
  br i1 %t7192, label %then2006, label %else2007
then2006:
  ret i64 1
else2007:
  %t7193 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t7194 = load i64, ptr @"scheme.base:%port-has?"
  call void @rt_check_callable(i64 %t7194)
  %t7195 = call fastcc i64 @"scheme.base:code:%port-has?"(i64 %t7194, i64 2, i64 %a0, i64 %t7193, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7196 = call i64 @rt_not(i64 %t7195)
  ret i64 %t7196
}

define fastcc i64 @"scheme.base:code:read-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t7200 = icmp sge i64 %argc, 0
  br i1 %t7200, label %argok2009, label %arityerr2008
arityerr2008:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.592)
  unreachable
argok2009:
  %t7201 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t7201
  %t7202 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t7202
  %t7203 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t7203
  %t7204 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t7204
  %t7205 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t7205
  %t7206 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t7206
  %t7207 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t7207
  %t7208 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t7208
  %t7209 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t7210 = call i64 @rt_null_p(i64 %t7209)
  %t7211 = icmp ne i64 %t7210, 1
  br i1 %t7211, label %then2010, label %else2011
then2010:
  %t7212 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t7212)
  %t7213 = and i64 %t7212, -8
  %t7214 = inttoptr i64 %t7213 to ptr
  %t7215 = load i64, ptr %t7214
  %t7216 = inttoptr i64 %t7215 to ptr
  %t7217 = call fastcc i64%t7216(i64 %t7212, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7218 = load i64, ptr @.sym.slot.594
  %t7219 = icmp eq i64 %t7218, 0
  br i1 %t7219, label %intern2013, label %interned2014
intern2013:
  %t7220 = call i64 @rt_intern(ptr @.str.sym.593)
  store i64 %t7220, ptr @.sym.slot.594
  br label %interned2014
interned2014:
  %t7221 = phi i64 [ %t7218, %then2010 ], [ %t7220, %intern2013 ]
  %t7222 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t7222)
  %t7223 = call fastcc i64 @"scheme.base:code:%check-input-port"(i64 %t7222, i64 2, i64 %t7217, i64 %t7221, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2012
else2011:
  %t7224 = call i64 @rt_car(i64 %t7209)
  %t7225 = call i64 @rt_cdr(i64 %t7209)
  %t7226 = load i64, ptr @.sym.slot.594
  %t7227 = icmp eq i64 %t7226, 0
  br i1 %t7227, label %intern2015, label %interned2016
intern2015:
  %t7228 = call i64 @rt_intern(ptr @.str.sym.593)
  store i64 %t7228, ptr @.sym.slot.594
  br label %interned2016
interned2016:
  %t7229 = phi i64 [ %t7226, %else2011 ], [ %t7228, %intern2015 ]
  %t7230 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t7230)
  %t7231 = call fastcc i64 @"scheme.base:code:%input-port-arg1"(i64 %t7230, i64 3, i64 %t7224, i64 %t7225, i64 %t7229, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2012
merge2012:
  %t7232 = phi i64 [ %t7223, %interned2014 ], [ %t7231, %interned2016 ]
  %t7233 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7233)
  %t7234 = call fastcc i64 @"scheme.base:code:%port-at-eof?"(i64 %t7233, i64 1, i64 %t7232, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7235 = icmp ne i64 %t7234, 1
  br i1 %t7235, label %then2017, label %else2018
then2017:
  %t7236 = call i64 @rt_eof_object()
  ret i64 %t7236
else2018:
  %t7237 = call i64 @rt_record_ref(i64 %t7232, i64 24)
  %t7238 = or i64 %t7237, 8
  %t7239 = and i64 %t7238, 7
  %t7240 = icmp eq i64 %t7239, 0
  br i1 %t7240, label %fixfast2019, label %fixslow2020
fixfast2019:
  %t7241 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7237, i64 8)
  %t7242 = extractvalue {i64, i1} %t7241, 0
  %t7243 = extractvalue {i64, i1} %t7241, 1
  br i1 %t7243, label %fixslow2020, label %fixmerge2021
fixslow2020:
  %t7244 = call i64 @rt_add(i64 %t7237, i64 8)
  br label %fixmerge2021
fixmerge2021:
  %t7245 = phi i64 [ %t7242, %fixfast2019 ], [ %t7244, %fixslow2020 ]
  %t7246 = call i64 @rt_record_set(i64 %t7232, i64 24, i64 %t7245)
  %t7247 = load i64, ptr @"emit.internal:%port-buf"
  %t7248 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7247, i64 1, i64 %t7232, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7249 = call i64 @rt_string_ref(i64 %t7248, i64 %t7237)
  ret i64 %t7249
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7250 = call i64 @rt_null_p(i64 2)
  %t7251 = icmp ne i64 %t7250, 1
  br i1 %t7251, label %then2022, label %else2023
then2022:
  %t7252 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t7252)
  %t7253 = and i64 %t7252, -8
  %t7254 = inttoptr i64 %t7253 to ptr
  %t7255 = load i64, ptr %t7254
  %t7256 = inttoptr i64 %t7255 to ptr
  %t7257 = call fastcc i64%t7256(i64 %t7252, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7258 = load i64, ptr @.sym.slot.594
  %t7259 = icmp eq i64 %t7258, 0
  br i1 %t7259, label %intern2025, label %interned2026
intern2025:
  %t7260 = call i64 @rt_intern(ptr @.str.sym.593)
  store i64 %t7260, ptr @.sym.slot.594
  br label %interned2026
interned2026:
  %t7261 = phi i64 [ %t7258, %then2022 ], [ %t7260, %intern2025 ]
  %t7262 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t7262)
  %t7263 = call fastcc i64 @"scheme.base:code:%check-input-port"(i64 %t7262, i64 2, i64 %t7257, i64 %t7261, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2024
else2023:
  %t7264 = call i64 @rt_car(i64 2)
  %t7265 = call i64 @rt_cdr(i64 2)
  %t7266 = load i64, ptr @.sym.slot.594
  %t7267 = icmp eq i64 %t7266, 0
  br i1 %t7267, label %intern2027, label %interned2028
intern2027:
  %t7268 = call i64 @rt_intern(ptr @.str.sym.593)
  store i64 %t7268, ptr @.sym.slot.594
  br label %interned2028
interned2028:
  %t7269 = phi i64 [ %t7266, %else2023 ], [ %t7268, %intern2027 ]
  %t7270 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t7270)
  %t7271 = call fastcc i64 @"scheme.base:code:%input-port-arg1"(i64 %t7270, i64 3, i64 %t7264, i64 %t7265, i64 %t7269, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2024
merge2024:
  %t7272 = phi i64 [ %t7263, %interned2026 ], [ %t7271, %interned2028 ]
  %t7273 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7273)
  %t7274 = call fastcc i64 @"scheme.base:code:%port-at-eof?"(i64 %t7273, i64 1, i64 %t7272, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7275 = icmp ne i64 %t7274, 1
  br i1 %t7275, label %then2029, label %else2030
then2029:
  %t7276 = call i64 @rt_eof_object()
  ret i64 %t7276
else2030:
  %t7277 = call i64 @rt_record_ref(i64 %t7272, i64 24)
  %t7278 = or i64 %t7277, 8
  %t7279 = and i64 %t7278, 7
  %t7280 = icmp eq i64 %t7279, 0
  br i1 %t7280, label %fixfast2031, label %fixslow2032
fixfast2031:
  %t7281 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7277, i64 8)
  %t7282 = extractvalue {i64, i1} %t7281, 0
  %t7283 = extractvalue {i64, i1} %t7281, 1
  br i1 %t7283, label %fixslow2032, label %fixmerge2033
fixslow2032:
  %t7284 = call i64 @rt_add(i64 %t7277, i64 8)
  br label %fixmerge2033
fixmerge2033:
  %t7285 = phi i64 [ %t7282, %fixfast2031 ], [ %t7284, %fixslow2032 ]
  %t7286 = call i64 @rt_record_set(i64 %t7272, i64 24, i64 %t7285)
  %t7287 = load i64, ptr @"emit.internal:%port-buf"
  %t7288 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7287, i64 1, i64 %t7272, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7289 = call i64 @rt_string_ref(i64 %t7288, i64 %t7277)
  ret i64 %t7289
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cread-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7290 = icmp ne i64 1, 1
  br i1 %t7290, label %then2034, label %else2035
then2034:
  %t7291 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t7291)
  %t7292 = and i64 %t7291, -8
  %t7293 = inttoptr i64 %t7292 to ptr
  %t7294 = load i64, ptr %t7293
  %t7295 = inttoptr i64 %t7294 to ptr
  %t7296 = call fastcc i64%t7295(i64 %t7291, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7297 = load i64, ptr @.sym.slot.594
  %t7298 = icmp eq i64 %t7297, 0
  br i1 %t7298, label %intern2037, label %interned2038
intern2037:
  %t7299 = call i64 @rt_intern(ptr @.str.sym.593)
  store i64 %t7299, ptr @.sym.slot.594
  br label %interned2038
interned2038:
  %t7300 = phi i64 [ %t7297, %then2034 ], [ %t7299, %intern2037 ]
  %t7301 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t7301)
  %t7302 = call fastcc i64 @"scheme.base:code:%check-input-port"(i64 %t7301, i64 2, i64 %t7296, i64 %t7300, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2036
else2035:
  %t7303 = load i64, ptr @.sym.slot.594
  %t7304 = icmp eq i64 %t7303, 0
  br i1 %t7304, label %intern2039, label %interned2040
intern2039:
  %t7305 = call i64 @rt_intern(ptr @.str.sym.593)
  store i64 %t7305, ptr @.sym.slot.594
  br label %interned2040
interned2040:
  %t7306 = phi i64 [ %t7303, %else2035 ], [ %t7305, %intern2039 ]
  %t7307 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t7307)
  %t7308 = call fastcc i64 @"scheme.base:code:%input-port-arg1"(i64 %t7307, i64 3, i64 %a0, i64 2, i64 %t7306, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2036
merge2036:
  %t7309 = phi i64 [ %t7302, %interned2038 ], [ %t7308, %interned2040 ]
  %t7310 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7310)
  %t7311 = call fastcc i64 @"scheme.base:code:%port-at-eof?"(i64 %t7310, i64 1, i64 %t7309, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7312 = icmp ne i64 %t7311, 1
  br i1 %t7312, label %then2041, label %else2042
then2041:
  %t7313 = call i64 @rt_eof_object()
  ret i64 %t7313
else2042:
  %t7314 = call i64 @rt_record_ref(i64 %t7309, i64 24)
  %t7315 = or i64 %t7314, 8
  %t7316 = and i64 %t7315, 7
  %t7317 = icmp eq i64 %t7316, 0
  br i1 %t7317, label %fixfast2043, label %fixslow2044
fixfast2043:
  %t7318 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7314, i64 8)
  %t7319 = extractvalue {i64, i1} %t7318, 0
  %t7320 = extractvalue {i64, i1} %t7318, 1
  br i1 %t7320, label %fixslow2044, label %fixmerge2045
fixslow2044:
  %t7321 = call i64 @rt_add(i64 %t7314, i64 8)
  br label %fixmerge2045
fixmerge2045:
  %t7322 = phi i64 [ %t7319, %fixfast2043 ], [ %t7321, %fixslow2044 ]
  %t7323 = call i64 @rt_record_set(i64 %t7309, i64 24, i64 %t7322)
  %t7324 = load i64, ptr @"emit.internal:%port-buf"
  %t7325 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7324, i64 1, i64 %t7309, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7326 = call i64 @rt_string_ref(i64 %t7325, i64 %t7314)
  ret i64 %t7326
}

define fastcc i64 @"scheme.base:code:peek-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t7330 = icmp sge i64 %argc, 0
  br i1 %t7330, label %argok2047, label %arityerr2046
arityerr2046:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.596)
  unreachable
argok2047:
  %t7331 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t7331
  %t7332 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t7332
  %t7333 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t7333
  %t7334 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t7334
  %t7335 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t7335
  %t7336 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t7336
  %t7337 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t7337
  %t7338 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t7338
  %t7339 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t7340 = call i64 @rt_null_p(i64 %t7339)
  %t7341 = icmp ne i64 %t7340, 1
  br i1 %t7341, label %then2048, label %else2049
then2048:
  %t7342 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t7342)
  %t7343 = and i64 %t7342, -8
  %t7344 = inttoptr i64 %t7343 to ptr
  %t7345 = load i64, ptr %t7344
  %t7346 = inttoptr i64 %t7345 to ptr
  %t7347 = call fastcc i64%t7346(i64 %t7342, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7348 = load i64, ptr @.sym.slot.598
  %t7349 = icmp eq i64 %t7348, 0
  br i1 %t7349, label %intern2051, label %interned2052
intern2051:
  %t7350 = call i64 @rt_intern(ptr @.str.sym.597)
  store i64 %t7350, ptr @.sym.slot.598
  br label %interned2052
interned2052:
  %t7351 = phi i64 [ %t7348, %then2048 ], [ %t7350, %intern2051 ]
  %t7352 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t7352)
  %t7353 = call fastcc i64 @"scheme.base:code:%check-input-port"(i64 %t7352, i64 2, i64 %t7347, i64 %t7351, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2050
else2049:
  %t7354 = call i64 @rt_car(i64 %t7339)
  %t7355 = call i64 @rt_cdr(i64 %t7339)
  %t7356 = load i64, ptr @.sym.slot.598
  %t7357 = icmp eq i64 %t7356, 0
  br i1 %t7357, label %intern2053, label %interned2054
intern2053:
  %t7358 = call i64 @rt_intern(ptr @.str.sym.597)
  store i64 %t7358, ptr @.sym.slot.598
  br label %interned2054
interned2054:
  %t7359 = phi i64 [ %t7356, %else2049 ], [ %t7358, %intern2053 ]
  %t7360 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t7360)
  %t7361 = call fastcc i64 @"scheme.base:code:%input-port-arg1"(i64 %t7360, i64 3, i64 %t7354, i64 %t7355, i64 %t7359, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2050
merge2050:
  %t7362 = phi i64 [ %t7353, %interned2052 ], [ %t7361, %interned2054 ]
  %t7363 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7363)
  %t7364 = call fastcc i64 @"scheme.base:code:%port-at-eof?"(i64 %t7363, i64 1, i64 %t7362, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7365 = icmp ne i64 %t7364, 1
  br i1 %t7365, label %then2055, label %else2056
then2055:
  %t7366 = call i64 @rt_eof_object()
  ret i64 %t7366
else2056:
  %t7367 = load i64, ptr @"emit.internal:%port-buf"
  %t7368 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7367, i64 1, i64 %t7362, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7369 = call i64 @rt_record_ref(i64 %t7362, i64 24)
  %t7370 = call i64 @rt_string_ref(i64 %t7368, i64 %t7369)
  ret i64 %t7370
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cpeek-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7371 = call i64 @rt_null_p(i64 2)
  %t7372 = icmp ne i64 %t7371, 1
  br i1 %t7372, label %then2057, label %else2058
then2057:
  %t7373 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t7373)
  %t7374 = and i64 %t7373, -8
  %t7375 = inttoptr i64 %t7374 to ptr
  %t7376 = load i64, ptr %t7375
  %t7377 = inttoptr i64 %t7376 to ptr
  %t7378 = call fastcc i64%t7377(i64 %t7373, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7379 = load i64, ptr @.sym.slot.598
  %t7380 = icmp eq i64 %t7379, 0
  br i1 %t7380, label %intern2060, label %interned2061
intern2060:
  %t7381 = call i64 @rt_intern(ptr @.str.sym.597)
  store i64 %t7381, ptr @.sym.slot.598
  br label %interned2061
interned2061:
  %t7382 = phi i64 [ %t7379, %then2057 ], [ %t7381, %intern2060 ]
  %t7383 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t7383)
  %t7384 = call fastcc i64 @"scheme.base:code:%check-input-port"(i64 %t7383, i64 2, i64 %t7378, i64 %t7382, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2059
else2058:
  %t7385 = call i64 @rt_car(i64 2)
  %t7386 = call i64 @rt_cdr(i64 2)
  %t7387 = load i64, ptr @.sym.slot.598
  %t7388 = icmp eq i64 %t7387, 0
  br i1 %t7388, label %intern2062, label %interned2063
intern2062:
  %t7389 = call i64 @rt_intern(ptr @.str.sym.597)
  store i64 %t7389, ptr @.sym.slot.598
  br label %interned2063
interned2063:
  %t7390 = phi i64 [ %t7387, %else2058 ], [ %t7389, %intern2062 ]
  %t7391 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t7391)
  %t7392 = call fastcc i64 @"scheme.base:code:%input-port-arg1"(i64 %t7391, i64 3, i64 %t7385, i64 %t7386, i64 %t7390, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2059
merge2059:
  %t7393 = phi i64 [ %t7384, %interned2061 ], [ %t7392, %interned2063 ]
  %t7394 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7394)
  %t7395 = call fastcc i64 @"scheme.base:code:%port-at-eof?"(i64 %t7394, i64 1, i64 %t7393, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7396 = icmp ne i64 %t7395, 1
  br i1 %t7396, label %then2064, label %else2065
then2064:
  %t7397 = call i64 @rt_eof_object()
  ret i64 %t7397
else2065:
  %t7398 = load i64, ptr @"emit.internal:%port-buf"
  %t7399 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7398, i64 1, i64 %t7393, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7400 = call i64 @rt_record_ref(i64 %t7393, i64 24)
  %t7401 = call i64 @rt_string_ref(i64 %t7399, i64 %t7400)
  ret i64 %t7401
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cpeek-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7402 = icmp ne i64 1, 1
  br i1 %t7402, label %then2066, label %else2067
then2066:
  %t7403 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t7403)
  %t7404 = and i64 %t7403, -8
  %t7405 = inttoptr i64 %t7404 to ptr
  %t7406 = load i64, ptr %t7405
  %t7407 = inttoptr i64 %t7406 to ptr
  %t7408 = call fastcc i64%t7407(i64 %t7403, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7409 = load i64, ptr @.sym.slot.598
  %t7410 = icmp eq i64 %t7409, 0
  br i1 %t7410, label %intern2069, label %interned2070
intern2069:
  %t7411 = call i64 @rt_intern(ptr @.str.sym.597)
  store i64 %t7411, ptr @.sym.slot.598
  br label %interned2070
interned2070:
  %t7412 = phi i64 [ %t7409, %then2066 ], [ %t7411, %intern2069 ]
  %t7413 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t7413)
  %t7414 = call fastcc i64 @"scheme.base:code:%check-input-port"(i64 %t7413, i64 2, i64 %t7408, i64 %t7412, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2068
else2067:
  %t7415 = load i64, ptr @.sym.slot.598
  %t7416 = icmp eq i64 %t7415, 0
  br i1 %t7416, label %intern2071, label %interned2072
intern2071:
  %t7417 = call i64 @rt_intern(ptr @.str.sym.597)
  store i64 %t7417, ptr @.sym.slot.598
  br label %interned2072
interned2072:
  %t7418 = phi i64 [ %t7415, %else2067 ], [ %t7417, %intern2071 ]
  %t7419 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t7419)
  %t7420 = call fastcc i64 @"scheme.base:code:%input-port-arg1"(i64 %t7419, i64 3, i64 %a0, i64 2, i64 %t7418, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2068
merge2068:
  %t7421 = phi i64 [ %t7414, %interned2070 ], [ %t7420, %interned2072 ]
  %t7422 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7422)
  %t7423 = call fastcc i64 @"scheme.base:code:%port-at-eof?"(i64 %t7422, i64 1, i64 %t7421, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7424 = icmp ne i64 %t7423, 1
  br i1 %t7424, label %then2073, label %else2074
then2073:
  %t7425 = call i64 @rt_eof_object()
  ret i64 %t7425
else2074:
  %t7426 = load i64, ptr @"emit.internal:%port-buf"
  %t7427 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7426, i64 1, i64 %t7421, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7428 = call i64 @rt_record_ref(i64 %t7421, i64 24)
  %t7429 = call i64 @rt_string_ref(i64 %t7427, i64 %t7428)
  ret i64 %t7429
}

define fastcc i64 @"scheme.base:code_1354"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7433 = icmp eq i64 %argc, 2
  br i1 %t7433, label %argok2076, label %arityerr2075
arityerr2075:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.600)
  unreachable
argok2076:
  %t7434 = call i64 @rt_string_length(i64 %a0)
  %t7435 = or i64 %a1, %t7434
  %t7436 = and i64 %t7435, 7
  %t7437 = icmp eq i64 %t7436, 0
  br i1 %t7437, label %fixfast2077, label %fixslow2078
fixfast2077:
  %t7438 = icmp slt i64 %a1, %t7434
  %t7439 = select i1 %t7438, i64 257, i64 1
  br label %fixmerge2079
fixslow2078:
  %t7440 = call i64 @rt_lt(i64 %a1, i64 %t7434)
  br label %fixmerge2079
fixmerge2079:
  %t7441 = phi i64 [ %t7439, %fixfast2077 ], [ %t7440, %fixslow2078 ]
  %t7442 = icmp ne i64 %t7441, 1
  br i1 %t7442, label %then2080, label %else2081
then2080:
  %t7443 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t7444 = load i64, ptr @"scheme.base:char=?"
  call void @rt_check_callable(i64 %t7444)
  %t7445 = and i64 %t7444, -8
  %t7446 = inttoptr i64 %t7445 to ptr
  %t7447 = load i64, ptr %t7446
  %t7448 = inttoptr i64 %t7447 to ptr
  %t7449 = call fastcc i64%t7448(i64 %t7444, i64 2, i64 %t7443, i64 2569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7450 = icmp ne i64 %t7449, 1
  br i1 %t7450, label %then2082, label %else2083
then2082:
  %t7451 = and i64 %self, -8
  %t7452 = inttoptr i64 %t7451 to ptr
  %t7453 = getelementptr i64, ptr %t7452, i64 1
  %t7454 = load i64, ptr %t7453
  %t7455 = or i64 %a1, 8
  %t7456 = and i64 %t7455, 7
  %t7457 = icmp eq i64 %t7456, 0
  br i1 %t7457, label %fixfast2084, label %fixslow2085
fixfast2084:
  %t7458 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t7459 = extractvalue {i64, i1} %t7458, 0
  %t7460 = extractvalue {i64, i1} %t7458, 1
  br i1 %t7460, label %fixslow2085, label %fixmerge2086
fixslow2085:
  %t7461 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge2086
fixmerge2086:
  %t7462 = phi i64 [ %t7459, %fixfast2084 ], [ %t7461, %fixslow2085 ]
  %t7463 = call i64 @rt_record_set(i64 %t7454, i64 24, i64 %t7462)
  %t7464 = and i64 %self, -8
  %t7465 = inttoptr i64 %t7464 to ptr
  %t7466 = getelementptr i64, ptr %t7465, i64 2
  %t7467 = load i64, ptr %t7466
  %t7468 = call i64 @rt_substring(i64 %a0, i64 %t7467, i64 %a1)
  ret i64 %t7468
else2083:
  %t7469 = or i64 %a1, 8
  %t7470 = and i64 %t7469, 7
  %t7471 = icmp eq i64 %t7470, 0
  br i1 %t7471, label %fixfast2087, label %fixslow2088
fixfast2087:
  %t7472 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t7473 = extractvalue {i64, i1} %t7472, 0
  %t7474 = extractvalue {i64, i1} %t7472, 1
  br i1 %t7474, label %fixslow2088, label %fixmerge2089
fixslow2088:
  %t7475 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge2089
fixmerge2089:
  %t7476 = phi i64 [ %t7473, %fixfast2087 ], [ %t7475, %fixslow2088 ]
  %t7477 = musttail call fastcc i64 @"scheme.base:code_1354"(i64 %self, i64 2, i64 %a0, i64 %t7476, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7477
else2081:
  %t7478 = and i64 %self, -8
  %t7479 = inttoptr i64 %t7478 to ptr
  %t7480 = getelementptr i64, ptr %t7479, i64 1
  %t7481 = load i64, ptr %t7480
  %t7482 = load i64, ptr @"scheme.base:%port-has?"
  call void @rt_check_callable(i64 %t7482)
  %t7483 = call fastcc i64 @"scheme.base:code:%port-has?"(i64 %t7482, i64 2, i64 %t7481, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7484 = icmp ne i64 %t7483, 1
  br i1 %t7484, label %then2090, label %else2091
then2090:
  %t7485 = and i64 %self, -8
  %t7486 = inttoptr i64 %t7485 to ptr
  %t7487 = getelementptr i64, ptr %t7486, i64 1
  %t7488 = load i64, ptr %t7487
  %t7489 = load i64, ptr @"emit.internal:%port-buf"
  %t7490 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7489, i64 1, i64 %t7488, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7491 = musttail call fastcc i64 @"scheme.base:code_1354"(i64 %self, i64 2, i64 %t7490, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7491
else2091:
  %t7492 = and i64 %self, -8
  %t7493 = inttoptr i64 %t7492 to ptr
  %t7494 = getelementptr i64, ptr %t7493, i64 1
  %t7495 = load i64, ptr %t7494
  %t7496 = call i64 @rt_record_set(i64 %t7495, i64 24, i64 %a1)
  %t7497 = and i64 %self, -8
  %t7498 = inttoptr i64 %t7497 to ptr
  %t7499 = getelementptr i64, ptr %t7498, i64 2
  %t7500 = load i64, ptr %t7499
  %t7501 = call i64 @rt_substring(i64 %a0, i64 %t7500, i64 %a1)
  ret i64 %t7501
}

define fastcc i64 @"scheme.base:code:read-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t7502 = icmp sge i64 %argc, 0
  br i1 %t7502, label %argok2093, label %arityerr2092
arityerr2092:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.602)
  unreachable
argok2093:
  %t7503 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t7503
  %t7504 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t7504
  %t7505 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t7505
  %t7506 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t7506
  %t7507 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t7507
  %t7508 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t7508
  %t7509 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t7509
  %t7510 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t7510
  %t7511 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t7512 = call i64 @rt_null_p(i64 %t7511)
  %t7513 = icmp ne i64 %t7512, 1
  br i1 %t7513, label %then2094, label %else2095
then2094:
  %t7514 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t7514)
  %t7515 = and i64 %t7514, -8
  %t7516 = inttoptr i64 %t7515 to ptr
  %t7517 = load i64, ptr %t7516
  %t7518 = inttoptr i64 %t7517 to ptr
  %t7519 = call fastcc i64%t7518(i64 %t7514, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7520 = load i64, ptr @.sym.slot.604
  %t7521 = icmp eq i64 %t7520, 0
  br i1 %t7521, label %intern2097, label %interned2098
intern2097:
  %t7522 = call i64 @rt_intern(ptr @.str.sym.603)
  store i64 %t7522, ptr @.sym.slot.604
  br label %interned2098
interned2098:
  %t7523 = phi i64 [ %t7520, %then2094 ], [ %t7522, %intern2097 ]
  %t7524 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t7524)
  %t7525 = call fastcc i64 @"scheme.base:code:%check-input-port"(i64 %t7524, i64 2, i64 %t7519, i64 %t7523, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2096
else2095:
  %t7526 = call i64 @rt_car(i64 %t7511)
  %t7527 = call i64 @rt_cdr(i64 %t7511)
  %t7528 = load i64, ptr @.sym.slot.604
  %t7529 = icmp eq i64 %t7528, 0
  br i1 %t7529, label %intern2099, label %interned2100
intern2099:
  %t7530 = call i64 @rt_intern(ptr @.str.sym.603)
  store i64 %t7530, ptr @.sym.slot.604
  br label %interned2100
interned2100:
  %t7531 = phi i64 [ %t7528, %else2095 ], [ %t7530, %intern2099 ]
  %t7532 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t7532)
  %t7533 = call fastcc i64 @"scheme.base:code:%input-port-arg1"(i64 %t7532, i64 3, i64 %t7526, i64 %t7527, i64 %t7531, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2096
merge2096:
  %t7534 = phi i64 [ %t7525, %interned2098 ], [ %t7533, %interned2100 ]
  %t7535 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7535)
  %t7536 = call fastcc i64 @"scheme.base:code:%port-at-eof?"(i64 %t7535, i64 1, i64 %t7534, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7537 = icmp ne i64 %t7536, 1
  br i1 %t7537, label %then2101, label %else2102
then2101:
  %t7538 = call i64 @rt_eof_object()
  ret i64 %t7538
else2102:
  %t7539 = call i64 @rt_record_ref(i64 %t7534, i64 24)
  %t7540 = call ptr @rt_alloc_words(i64 4)
  %t7541 = ptrtoint ptr %t7540 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1354" to i64), ptr %t7540
  %t7542 = or i64 %t7541, 4
  %t7543 = getelementptr i64, ptr %t7540, i64 1
  store i64 %t7534, ptr %t7543
  %t7544 = getelementptr i64, ptr %t7540, i64 2
  store i64 %t7539, ptr %t7544
  %t7545 = getelementptr i64, ptr %t7540, i64 3
  store i64 %t7542, ptr %t7545
  %t7546 = load i64, ptr @"emit.internal:%port-buf"
  %t7547 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7546, i64 1, i64 %t7534, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7548 = musttail call fastcc i64 @"scheme.base:code_1354"(i64 %t7542, i64 2, i64 %t7547, i64 %t7539, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7548
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7549 = call i64 @rt_null_p(i64 2)
  %t7550 = icmp ne i64 %t7549, 1
  br i1 %t7550, label %then2103, label %else2104
then2103:
  %t7551 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t7551)
  %t7552 = and i64 %t7551, -8
  %t7553 = inttoptr i64 %t7552 to ptr
  %t7554 = load i64, ptr %t7553
  %t7555 = inttoptr i64 %t7554 to ptr
  %t7556 = call fastcc i64%t7555(i64 %t7551, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7557 = load i64, ptr @.sym.slot.604
  %t7558 = icmp eq i64 %t7557, 0
  br i1 %t7558, label %intern2106, label %interned2107
intern2106:
  %t7559 = call i64 @rt_intern(ptr @.str.sym.603)
  store i64 %t7559, ptr @.sym.slot.604
  br label %interned2107
interned2107:
  %t7560 = phi i64 [ %t7557, %then2103 ], [ %t7559, %intern2106 ]
  %t7561 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t7561)
  %t7562 = call fastcc i64 @"scheme.base:code:%check-input-port"(i64 %t7561, i64 2, i64 %t7556, i64 %t7560, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2105
else2104:
  %t7563 = call i64 @rt_car(i64 2)
  %t7564 = call i64 @rt_cdr(i64 2)
  %t7565 = load i64, ptr @.sym.slot.604
  %t7566 = icmp eq i64 %t7565, 0
  br i1 %t7566, label %intern2108, label %interned2109
intern2108:
  %t7567 = call i64 @rt_intern(ptr @.str.sym.603)
  store i64 %t7567, ptr @.sym.slot.604
  br label %interned2109
interned2109:
  %t7568 = phi i64 [ %t7565, %else2104 ], [ %t7567, %intern2108 ]
  %t7569 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t7569)
  %t7570 = call fastcc i64 @"scheme.base:code:%input-port-arg1"(i64 %t7569, i64 3, i64 %t7563, i64 %t7564, i64 %t7568, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2105
merge2105:
  %t7571 = phi i64 [ %t7562, %interned2107 ], [ %t7570, %interned2109 ]
  %t7572 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7572)
  %t7573 = call fastcc i64 @"scheme.base:code:%port-at-eof?"(i64 %t7572, i64 1, i64 %t7571, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7574 = icmp ne i64 %t7573, 1
  br i1 %t7574, label %then2110, label %else2111
then2110:
  %t7575 = call i64 @rt_eof_object()
  ret i64 %t7575
else2111:
  %t7576 = call i64 @rt_record_ref(i64 %t7571, i64 24)
  %t7577 = call ptr @rt_alloc_words(i64 4)
  %t7578 = ptrtoint ptr %t7577 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1354" to i64), ptr %t7577
  %t7579 = or i64 %t7578, 4
  %t7580 = getelementptr i64, ptr %t7577, i64 1
  store i64 %t7571, ptr %t7580
  %t7581 = getelementptr i64, ptr %t7577, i64 2
  store i64 %t7576, ptr %t7581
  %t7582 = getelementptr i64, ptr %t7577, i64 3
  store i64 %t7579, ptr %t7582
  %t7583 = load i64, ptr @"emit.internal:%port-buf"
  %t7584 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7583, i64 1, i64 %t7571, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7585 = musttail call fastcc i64 @"scheme.base:code_1354"(i64 %t7579, i64 2, i64 %t7584, i64 %t7576, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7585
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cread-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7586 = icmp ne i64 1, 1
  br i1 %t7586, label %then2112, label %else2113
then2112:
  %t7587 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t7587)
  %t7588 = and i64 %t7587, -8
  %t7589 = inttoptr i64 %t7588 to ptr
  %t7590 = load i64, ptr %t7589
  %t7591 = inttoptr i64 %t7590 to ptr
  %t7592 = call fastcc i64%t7591(i64 %t7587, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7593 = load i64, ptr @.sym.slot.604
  %t7594 = icmp eq i64 %t7593, 0
  br i1 %t7594, label %intern2115, label %interned2116
intern2115:
  %t7595 = call i64 @rt_intern(ptr @.str.sym.603)
  store i64 %t7595, ptr @.sym.slot.604
  br label %interned2116
interned2116:
  %t7596 = phi i64 [ %t7593, %then2112 ], [ %t7595, %intern2115 ]
  %t7597 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t7597)
  %t7598 = call fastcc i64 @"scheme.base:code:%check-input-port"(i64 %t7597, i64 2, i64 %t7592, i64 %t7596, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2114
else2113:
  %t7599 = load i64, ptr @.sym.slot.604
  %t7600 = icmp eq i64 %t7599, 0
  br i1 %t7600, label %intern2117, label %interned2118
intern2117:
  %t7601 = call i64 @rt_intern(ptr @.str.sym.603)
  store i64 %t7601, ptr @.sym.slot.604
  br label %interned2118
interned2118:
  %t7602 = phi i64 [ %t7599, %else2113 ], [ %t7601, %intern2117 ]
  %t7603 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t7603)
  %t7604 = call fastcc i64 @"scheme.base:code:%input-port-arg1"(i64 %t7603, i64 3, i64 %a0, i64 2, i64 %t7602, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2114
merge2114:
  %t7605 = phi i64 [ %t7598, %interned2116 ], [ %t7604, %interned2118 ]
  %t7606 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7606)
  %t7607 = call fastcc i64 @"scheme.base:code:%port-at-eof?"(i64 %t7606, i64 1, i64 %t7605, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7608 = icmp ne i64 %t7607, 1
  br i1 %t7608, label %then2119, label %else2120
then2119:
  %t7609 = call i64 @rt_eof_object()
  ret i64 %t7609
else2120:
  %t7610 = call i64 @rt_record_ref(i64 %t7605, i64 24)
  %t7611 = call ptr @rt_alloc_words(i64 4)
  %t7612 = ptrtoint ptr %t7611 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1354" to i64), ptr %t7611
  %t7613 = or i64 %t7612, 4
  %t7614 = getelementptr i64, ptr %t7611, i64 1
  store i64 %t7605, ptr %t7614
  %t7615 = getelementptr i64, ptr %t7611, i64 2
  store i64 %t7610, ptr %t7615
  %t7616 = getelementptr i64, ptr %t7611, i64 3
  store i64 %t7613, ptr %t7616
  %t7617 = load i64, ptr @"emit.internal:%port-buf"
  %t7618 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7617, i64 1, i64 %t7605, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7619 = musttail call fastcc i64 @"scheme.base:code_1354"(i64 %t7613, i64 2, i64 %t7618, i64 %t7610, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7619
}

define fastcc i64 @"scheme.base:code:read-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t7623 = icmp sge i64 %argc, 1
  br i1 %t7623, label %argok2122, label %arityerr2121
arityerr2121:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.606)
  unreachable
argok2122:
  %t7624 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t7624
  %t7625 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t7625
  %t7626 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t7626
  %t7627 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t7627
  %t7628 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t7628
  %t7629 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t7629
  %t7630 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t7630
  %t7631 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t7631
  %t7632 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t7633 = call i64 @rt_null_p(i64 %t7632)
  %t7634 = icmp ne i64 %t7633, 1
  br i1 %t7634, label %then2123, label %else2124
then2123:
  %t7635 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t7635)
  %t7636 = and i64 %t7635, -8
  %t7637 = inttoptr i64 %t7636 to ptr
  %t7638 = load i64, ptr %t7637
  %t7639 = inttoptr i64 %t7638 to ptr
  %t7640 = call fastcc i64%t7639(i64 %t7635, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7641 = load i64, ptr @.sym.slot.608
  %t7642 = icmp eq i64 %t7641, 0
  br i1 %t7642, label %intern2126, label %interned2127
intern2126:
  %t7643 = call i64 @rt_intern(ptr @.str.sym.607)
  store i64 %t7643, ptr @.sym.slot.608
  br label %interned2127
interned2127:
  %t7644 = phi i64 [ %t7641, %then2123 ], [ %t7643, %intern2126 ]
  %t7645 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t7645)
  %t7646 = call fastcc i64 @"scheme.base:code:%check-input-port"(i64 %t7645, i64 2, i64 %t7640, i64 %t7644, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2125
else2124:
  %t7647 = call i64 @rt_car(i64 %t7632)
  %t7648 = call i64 @rt_cdr(i64 %t7632)
  %t7649 = load i64, ptr @.sym.slot.608
  %t7650 = icmp eq i64 %t7649, 0
  br i1 %t7650, label %intern2128, label %interned2129
intern2128:
  %t7651 = call i64 @rt_intern(ptr @.str.sym.607)
  store i64 %t7651, ptr @.sym.slot.608
  br label %interned2129
interned2129:
  %t7652 = phi i64 [ %t7649, %else2124 ], [ %t7651, %intern2128 ]
  %t7653 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t7653)
  %t7654 = call fastcc i64 @"scheme.base:code:%input-port-arg1"(i64 %t7653, i64 3, i64 %t7647, i64 %t7648, i64 %t7652, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2125
merge2125:
  %t7655 = phi i64 [ %t7646, %interned2127 ], [ %t7654, %interned2129 ]
  %t7656 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7656)
  %t7657 = call fastcc i64 @"scheme.base:code:%port-at-eof?"(i64 %t7656, i64 1, i64 %t7655, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7658 = icmp ne i64 %t7657, 1
  br i1 %t7658, label %then2130, label %else2131
then2130:
  %t7659 = call i64 @rt_eof_object()
  ret i64 %t7659
else2131:
  %t7660 = call i64 @rt_record_ref(i64 %t7655, i64 24)
  %t7661 = or i64 %t7660, %a0
  %t7662 = and i64 %t7661, 7
  %t7663 = icmp eq i64 %t7662, 0
  br i1 %t7663, label %fixfast2132, label %fixslow2133
fixfast2132:
  %t7664 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7660, i64 %a0)
  %t7665 = extractvalue {i64, i1} %t7664, 0
  %t7666 = extractvalue {i64, i1} %t7664, 1
  br i1 %t7666, label %fixslow2133, label %fixmerge2134
fixslow2133:
  %t7667 = call i64 @rt_add(i64 %t7660, i64 %a0)
  br label %fixmerge2134
fixmerge2134:
  %t7668 = phi i64 [ %t7665, %fixfast2132 ], [ %t7667, %fixslow2133 ]
  %t7669 = or i64 %t7668, 8
  %t7670 = and i64 %t7669, 7
  %t7671 = icmp eq i64 %t7670, 0
  br i1 %t7671, label %fixfast2135, label %fixslow2136
fixfast2135:
  %t7672 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t7668, i64 8)
  %t7673 = extractvalue {i64, i1} %t7672, 0
  %t7674 = extractvalue {i64, i1} %t7672, 1
  br i1 %t7674, label %fixslow2136, label %fixmerge2137
fixslow2136:
  %t7675 = call i64 @rt_sub(i64 %t7668, i64 8)
  br label %fixmerge2137
fixmerge2137:
  %t7676 = phi i64 [ %t7673, %fixfast2135 ], [ %t7675, %fixslow2136 ]
  %t7677 = load i64, ptr @"scheme.base:%port-has?"
  call void @rt_check_callable(i64 %t7677)
  %t7678 = call fastcc i64 @"scheme.base:code:%port-has?"(i64 %t7677, i64 2, i64 %t7655, i64 %t7676, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7679 = load i64, ptr @"emit.internal:%port-buf"
  %t7680 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7679, i64 1, i64 %t7655, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7681 = call i64 @rt_string_length(i64 %t7680)
  %t7682 = or i64 %t7660, %a0
  %t7683 = and i64 %t7682, 7
  %t7684 = icmp eq i64 %t7683, 0
  br i1 %t7684, label %fixfast2138, label %fixslow2139
fixfast2138:
  %t7685 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7660, i64 %a0)
  %t7686 = extractvalue {i64, i1} %t7685, 0
  %t7687 = extractvalue {i64, i1} %t7685, 1
  br i1 %t7687, label %fixslow2139, label %fixmerge2140
fixslow2139:
  %t7688 = call i64 @rt_add(i64 %t7660, i64 %a0)
  br label %fixmerge2140
fixmerge2140:
  %t7689 = phi i64 [ %t7686, %fixfast2138 ], [ %t7688, %fixslow2139 ]
  %t7690 = or i64 %t7681, %t7689
  %t7691 = and i64 %t7690, 7
  %t7692 = icmp eq i64 %t7691, 0
  br i1 %t7692, label %fixfast2141, label %fixslow2142
fixfast2141:
  %t7693 = icmp slt i64 %t7681, %t7689
  %t7694 = select i1 %t7693, i64 257, i64 1
  br label %fixmerge2143
fixslow2142:
  %t7695 = call i64 @rt_lt(i64 %t7681, i64 %t7689)
  br label %fixmerge2143
fixmerge2143:
  %t7696 = phi i64 [ %t7694, %fixfast2141 ], [ %t7695, %fixslow2142 ]
  %t7697 = icmp ne i64 %t7696, 1
  br i1 %t7697, label %then2144, label %else2145
then2144:
  br label %merge2146
else2145:
  %t7698 = or i64 %t7660, %a0
  %t7699 = and i64 %t7698, 7
  %t7700 = icmp eq i64 %t7699, 0
  br i1 %t7700, label %fixfast2147, label %fixslow2148
fixfast2147:
  %t7701 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7660, i64 %a0)
  %t7702 = extractvalue {i64, i1} %t7701, 0
  %t7703 = extractvalue {i64, i1} %t7701, 1
  br i1 %t7703, label %fixslow2148, label %fixmerge2149
fixslow2148:
  %t7704 = call i64 @rt_add(i64 %t7660, i64 %a0)
  br label %fixmerge2149
fixmerge2149:
  %t7705 = phi i64 [ %t7702, %fixfast2147 ], [ %t7704, %fixslow2148 ]
  br label %merge2146
merge2146:
  %t7706 = phi i64 [ %t7681, %then2144 ], [ %t7705, %fixmerge2149 ]
  %t7707 = call i64 @rt_record_set(i64 %t7655, i64 24, i64 %t7706)
  %t7708 = call i64 @rt_substring(i64 %t7680, i64 %t7660, i64 %t7706)
  ret i64 %t7708
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7709 = call i64 @rt_null_p(i64 2)
  %t7710 = icmp ne i64 %t7709, 1
  br i1 %t7710, label %then2150, label %else2151
then2150:
  %t7711 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t7711)
  %t7712 = and i64 %t7711, -8
  %t7713 = inttoptr i64 %t7712 to ptr
  %t7714 = load i64, ptr %t7713
  %t7715 = inttoptr i64 %t7714 to ptr
  %t7716 = call fastcc i64%t7715(i64 %t7711, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7717 = load i64, ptr @.sym.slot.608
  %t7718 = icmp eq i64 %t7717, 0
  br i1 %t7718, label %intern2153, label %interned2154
intern2153:
  %t7719 = call i64 @rt_intern(ptr @.str.sym.607)
  store i64 %t7719, ptr @.sym.slot.608
  br label %interned2154
interned2154:
  %t7720 = phi i64 [ %t7717, %then2150 ], [ %t7719, %intern2153 ]
  %t7721 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t7721)
  %t7722 = call fastcc i64 @"scheme.base:code:%check-input-port"(i64 %t7721, i64 2, i64 %t7716, i64 %t7720, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2152
else2151:
  %t7723 = call i64 @rt_car(i64 2)
  %t7724 = call i64 @rt_cdr(i64 2)
  %t7725 = load i64, ptr @.sym.slot.608
  %t7726 = icmp eq i64 %t7725, 0
  br i1 %t7726, label %intern2155, label %interned2156
intern2155:
  %t7727 = call i64 @rt_intern(ptr @.str.sym.607)
  store i64 %t7727, ptr @.sym.slot.608
  br label %interned2156
interned2156:
  %t7728 = phi i64 [ %t7725, %else2151 ], [ %t7727, %intern2155 ]
  %t7729 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t7729)
  %t7730 = call fastcc i64 @"scheme.base:code:%input-port-arg1"(i64 %t7729, i64 3, i64 %t7723, i64 %t7724, i64 %t7728, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2152
merge2152:
  %t7731 = phi i64 [ %t7722, %interned2154 ], [ %t7730, %interned2156 ]
  %t7732 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7732)
  %t7733 = call fastcc i64 @"scheme.base:code:%port-at-eof?"(i64 %t7732, i64 1, i64 %t7731, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7734 = icmp ne i64 %t7733, 1
  br i1 %t7734, label %then2157, label %else2158
then2157:
  %t7735 = call i64 @rt_eof_object()
  ret i64 %t7735
else2158:
  %t7736 = call i64 @rt_record_ref(i64 %t7731, i64 24)
  %t7737 = or i64 %t7736, %a0
  %t7738 = and i64 %t7737, 7
  %t7739 = icmp eq i64 %t7738, 0
  br i1 %t7739, label %fixfast2159, label %fixslow2160
fixfast2159:
  %t7740 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7736, i64 %a0)
  %t7741 = extractvalue {i64, i1} %t7740, 0
  %t7742 = extractvalue {i64, i1} %t7740, 1
  br i1 %t7742, label %fixslow2160, label %fixmerge2161
fixslow2160:
  %t7743 = call i64 @rt_add(i64 %t7736, i64 %a0)
  br label %fixmerge2161
fixmerge2161:
  %t7744 = phi i64 [ %t7741, %fixfast2159 ], [ %t7743, %fixslow2160 ]
  %t7745 = or i64 %t7744, 8
  %t7746 = and i64 %t7745, 7
  %t7747 = icmp eq i64 %t7746, 0
  br i1 %t7747, label %fixfast2162, label %fixslow2163
fixfast2162:
  %t7748 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t7744, i64 8)
  %t7749 = extractvalue {i64, i1} %t7748, 0
  %t7750 = extractvalue {i64, i1} %t7748, 1
  br i1 %t7750, label %fixslow2163, label %fixmerge2164
fixslow2163:
  %t7751 = call i64 @rt_sub(i64 %t7744, i64 8)
  br label %fixmerge2164
fixmerge2164:
  %t7752 = phi i64 [ %t7749, %fixfast2162 ], [ %t7751, %fixslow2163 ]
  %t7753 = load i64, ptr @"scheme.base:%port-has?"
  call void @rt_check_callable(i64 %t7753)
  %t7754 = call fastcc i64 @"scheme.base:code:%port-has?"(i64 %t7753, i64 2, i64 %t7731, i64 %t7752, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7755 = load i64, ptr @"emit.internal:%port-buf"
  %t7756 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7755, i64 1, i64 %t7731, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7757 = call i64 @rt_string_length(i64 %t7756)
  %t7758 = or i64 %t7736, %a0
  %t7759 = and i64 %t7758, 7
  %t7760 = icmp eq i64 %t7759, 0
  br i1 %t7760, label %fixfast2165, label %fixslow2166
fixfast2165:
  %t7761 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7736, i64 %a0)
  %t7762 = extractvalue {i64, i1} %t7761, 0
  %t7763 = extractvalue {i64, i1} %t7761, 1
  br i1 %t7763, label %fixslow2166, label %fixmerge2167
fixslow2166:
  %t7764 = call i64 @rt_add(i64 %t7736, i64 %a0)
  br label %fixmerge2167
fixmerge2167:
  %t7765 = phi i64 [ %t7762, %fixfast2165 ], [ %t7764, %fixslow2166 ]
  %t7766 = or i64 %t7757, %t7765
  %t7767 = and i64 %t7766, 7
  %t7768 = icmp eq i64 %t7767, 0
  br i1 %t7768, label %fixfast2168, label %fixslow2169
fixfast2168:
  %t7769 = icmp slt i64 %t7757, %t7765
  %t7770 = select i1 %t7769, i64 257, i64 1
  br label %fixmerge2170
fixslow2169:
  %t7771 = call i64 @rt_lt(i64 %t7757, i64 %t7765)
  br label %fixmerge2170
fixmerge2170:
  %t7772 = phi i64 [ %t7770, %fixfast2168 ], [ %t7771, %fixslow2169 ]
  %t7773 = icmp ne i64 %t7772, 1
  br i1 %t7773, label %then2171, label %else2172
then2171:
  br label %merge2173
else2172:
  %t7774 = or i64 %t7736, %a0
  %t7775 = and i64 %t7774, 7
  %t7776 = icmp eq i64 %t7775, 0
  br i1 %t7776, label %fixfast2174, label %fixslow2175
fixfast2174:
  %t7777 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7736, i64 %a0)
  %t7778 = extractvalue {i64, i1} %t7777, 0
  %t7779 = extractvalue {i64, i1} %t7777, 1
  br i1 %t7779, label %fixslow2175, label %fixmerge2176
fixslow2175:
  %t7780 = call i64 @rt_add(i64 %t7736, i64 %a0)
  br label %fixmerge2176
fixmerge2176:
  %t7781 = phi i64 [ %t7778, %fixfast2174 ], [ %t7780, %fixslow2175 ]
  br label %merge2173
merge2173:
  %t7782 = phi i64 [ %t7757, %then2171 ], [ %t7781, %fixmerge2176 ]
  %t7783 = call i64 @rt_record_set(i64 %t7731, i64 24, i64 %t7782)
  %t7784 = call i64 @rt_substring(i64 %t7756, i64 %t7736, i64 %t7782)
  ret i64 %t7784
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cread-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7785 = icmp ne i64 1, 1
  br i1 %t7785, label %then2177, label %else2178
then2177:
  %t7786 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t7786)
  %t7787 = and i64 %t7786, -8
  %t7788 = inttoptr i64 %t7787 to ptr
  %t7789 = load i64, ptr %t7788
  %t7790 = inttoptr i64 %t7789 to ptr
  %t7791 = call fastcc i64%t7790(i64 %t7786, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7792 = load i64, ptr @.sym.slot.608
  %t7793 = icmp eq i64 %t7792, 0
  br i1 %t7793, label %intern2180, label %interned2181
intern2180:
  %t7794 = call i64 @rt_intern(ptr @.str.sym.607)
  store i64 %t7794, ptr @.sym.slot.608
  br label %interned2181
interned2181:
  %t7795 = phi i64 [ %t7792, %then2177 ], [ %t7794, %intern2180 ]
  %t7796 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t7796)
  %t7797 = call fastcc i64 @"scheme.base:code:%check-input-port"(i64 %t7796, i64 2, i64 %t7791, i64 %t7795, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2179
else2178:
  %t7798 = load i64, ptr @.sym.slot.608
  %t7799 = icmp eq i64 %t7798, 0
  br i1 %t7799, label %intern2182, label %interned2183
intern2182:
  %t7800 = call i64 @rt_intern(ptr @.str.sym.607)
  store i64 %t7800, ptr @.sym.slot.608
  br label %interned2183
interned2183:
  %t7801 = phi i64 [ %t7798, %else2178 ], [ %t7800, %intern2182 ]
  %t7802 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t7802)
  %t7803 = call fastcc i64 @"scheme.base:code:%input-port-arg1"(i64 %t7802, i64 3, i64 %a1, i64 2, i64 %t7801, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2179
merge2179:
  %t7804 = phi i64 [ %t7797, %interned2181 ], [ %t7803, %interned2183 ]
  %t7805 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7805)
  %t7806 = call fastcc i64 @"scheme.base:code:%port-at-eof?"(i64 %t7805, i64 1, i64 %t7804, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7807 = icmp ne i64 %t7806, 1
  br i1 %t7807, label %then2184, label %else2185
then2184:
  %t7808 = call i64 @rt_eof_object()
  ret i64 %t7808
else2185:
  %t7809 = call i64 @rt_record_ref(i64 %t7804, i64 24)
  %t7810 = or i64 %t7809, %a0
  %t7811 = and i64 %t7810, 7
  %t7812 = icmp eq i64 %t7811, 0
  br i1 %t7812, label %fixfast2186, label %fixslow2187
fixfast2186:
  %t7813 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7809, i64 %a0)
  %t7814 = extractvalue {i64, i1} %t7813, 0
  %t7815 = extractvalue {i64, i1} %t7813, 1
  br i1 %t7815, label %fixslow2187, label %fixmerge2188
fixslow2187:
  %t7816 = call i64 @rt_add(i64 %t7809, i64 %a0)
  br label %fixmerge2188
fixmerge2188:
  %t7817 = phi i64 [ %t7814, %fixfast2186 ], [ %t7816, %fixslow2187 ]
  %t7818 = or i64 %t7817, 8
  %t7819 = and i64 %t7818, 7
  %t7820 = icmp eq i64 %t7819, 0
  br i1 %t7820, label %fixfast2189, label %fixslow2190
fixfast2189:
  %t7821 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t7817, i64 8)
  %t7822 = extractvalue {i64, i1} %t7821, 0
  %t7823 = extractvalue {i64, i1} %t7821, 1
  br i1 %t7823, label %fixslow2190, label %fixmerge2191
fixslow2190:
  %t7824 = call i64 @rt_sub(i64 %t7817, i64 8)
  br label %fixmerge2191
fixmerge2191:
  %t7825 = phi i64 [ %t7822, %fixfast2189 ], [ %t7824, %fixslow2190 ]
  %t7826 = load i64, ptr @"scheme.base:%port-has?"
  call void @rt_check_callable(i64 %t7826)
  %t7827 = call fastcc i64 @"scheme.base:code:%port-has?"(i64 %t7826, i64 2, i64 %t7804, i64 %t7825, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7828 = load i64, ptr @"emit.internal:%port-buf"
  %t7829 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7828, i64 1, i64 %t7804, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7830 = call i64 @rt_string_length(i64 %t7829)
  %t7831 = or i64 %t7809, %a0
  %t7832 = and i64 %t7831, 7
  %t7833 = icmp eq i64 %t7832, 0
  br i1 %t7833, label %fixfast2192, label %fixslow2193
fixfast2192:
  %t7834 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7809, i64 %a0)
  %t7835 = extractvalue {i64, i1} %t7834, 0
  %t7836 = extractvalue {i64, i1} %t7834, 1
  br i1 %t7836, label %fixslow2193, label %fixmerge2194
fixslow2193:
  %t7837 = call i64 @rt_add(i64 %t7809, i64 %a0)
  br label %fixmerge2194
fixmerge2194:
  %t7838 = phi i64 [ %t7835, %fixfast2192 ], [ %t7837, %fixslow2193 ]
  %t7839 = or i64 %t7830, %t7838
  %t7840 = and i64 %t7839, 7
  %t7841 = icmp eq i64 %t7840, 0
  br i1 %t7841, label %fixfast2195, label %fixslow2196
fixfast2195:
  %t7842 = icmp slt i64 %t7830, %t7838
  %t7843 = select i1 %t7842, i64 257, i64 1
  br label %fixmerge2197
fixslow2196:
  %t7844 = call i64 @rt_lt(i64 %t7830, i64 %t7838)
  br label %fixmerge2197
fixmerge2197:
  %t7845 = phi i64 [ %t7843, %fixfast2195 ], [ %t7844, %fixslow2196 ]
  %t7846 = icmp ne i64 %t7845, 1
  br i1 %t7846, label %then2198, label %else2199
then2198:
  br label %merge2200
else2199:
  %t7847 = or i64 %t7809, %a0
  %t7848 = and i64 %t7847, 7
  %t7849 = icmp eq i64 %t7848, 0
  br i1 %t7849, label %fixfast2201, label %fixslow2202
fixfast2201:
  %t7850 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7809, i64 %a0)
  %t7851 = extractvalue {i64, i1} %t7850, 0
  %t7852 = extractvalue {i64, i1} %t7850, 1
  br i1 %t7852, label %fixslow2202, label %fixmerge2203
fixslow2202:
  %t7853 = call i64 @rt_add(i64 %t7809, i64 %a0)
  br label %fixmerge2203
fixmerge2203:
  %t7854 = phi i64 [ %t7851, %fixfast2201 ], [ %t7853, %fixslow2202 ]
  br label %merge2200
merge2200:
  %t7855 = phi i64 [ %t7830, %then2198 ], [ %t7854, %fixmerge2203 ]
  %t7856 = call i64 @rt_record_set(i64 %t7804, i64 24, i64 %t7855)
  %t7857 = call i64 @rt_substring(i64 %t7829, i64 %t7809, i64 %t7855)
  ret i64 %t7857
}

define fastcc i64 @"scheme.base:code:open-output-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7861 = icmp eq i64 %argc, 0
  br i1 %t7861, label %argok2205, label %arityerr2204
arityerr2204:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.610)
  unreachable
argok2205:
  %t7862 = call i64 @rt_port_open_output_string()
  %t7863 = icmp ne i64 %t7862, 1
  br i1 %t7863, label %then2206, label %else2207
then2206:
  %t7864 = call i64 @rt_port_output_storage(i64 %t7862)
  %t7865 = load i64, ptr @"emit.internal:%make-port"
  %t7866 = musttail call fastcc i64 @"emit.internal:code:%make-port"(i64 %t7865, i64 6, i64 %t7862, i64 1, i64 %t7864, i64 0, i64 257, i64 1, i64 0, i64 0, ptr null)
  ret i64 %t7866
else2207:
  %t7867 = load i64, ptr @.sym.slot.612
  %t7868 = icmp eq i64 %t7867, 0
  br i1 %t7868, label %intern2208, label %interned2209
intern2208:
  %t7869 = call i64 @rt_intern(ptr @.str.sym.611)
  store i64 %t7869, ptr @.sym.slot.612
  br label %interned2209
interned2209:
  %t7870 = phi i64 [ %t7867, %else2207 ], [ %t7869, %intern2208 ]
  %t7871 = ptrtoint ptr @.str.obj.614 to i64
  %t7872 = or i64 %t7871, 7
  %t7873 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7873)
  %t7874 = and i64 %t7873, -8
  %t7875 = inttoptr i64 %t7874 to ptr
  %t7876 = load i64, ptr %t7875
  %t7877 = inttoptr i64 %t7876 to ptr
  %t7878 = musttail call fastcc i64 %t7877(i64 %t7873, i64 2, i64 %t7870, i64 %t7872, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7878
}

define fastcc i64 @"scheme.base:code:get-output-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7882 = icmp eq i64 %argc, 1
  br i1 %t7882, label %argok2211, label %arityerr2210
arityerr2210:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.616)
  unreachable
argok2211:
  %t7883 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t7883)
  %t7884 = call fastcc i64 @"scheme.base:code:output-port?"(i64 %t7883, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7885 = call i64 @rt_not(i64 %t7884)
  %t7886 = icmp ne i64 %t7885, 1
  br i1 %t7886, label %then2212, label %else2213
then2212:
  %t7887 = load i64, ptr @.sym.slot.618
  %t7888 = icmp eq i64 %t7887, 0
  br i1 %t7888, label %intern2214, label %interned2215
intern2214:
  %t7889 = call i64 @rt_intern(ptr @.str.sym.617)
  store i64 %t7889, ptr @.sym.slot.618
  br label %interned2215
interned2215:
  %t7890 = phi i64 [ %t7887, %then2212 ], [ %t7889, %intern2214 ]
  %t7891 = ptrtoint ptr @.str.obj.580 to i64
  %t7892 = or i64 %t7891, 7
  %t7893 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7893)
  %t7894 = and i64 %t7893, -8
  %t7895 = inttoptr i64 %t7894 to ptr
  %t7896 = load i64, ptr %t7895
  %t7897 = inttoptr i64 %t7896 to ptr
  %t7898 = musttail call fastcc i64 %t7897(i64 %t7893, i64 3, i64 %t7890, i64 %t7892, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7898
else2213:
  %t7899 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t7900 = call i64 @rt_not(i64 %t7899)
  %t7901 = icmp ne i64 %t7900, 1
  br i1 %t7901, label %then2216, label %else2217
then2216:
  %t7902 = load i64, ptr @.sym.slot.618
  %t7903 = icmp eq i64 %t7902, 0
  br i1 %t7903, label %intern2218, label %interned2219
intern2218:
  %t7904 = call i64 @rt_intern(ptr @.str.sym.617)
  store i64 %t7904, ptr @.sym.slot.618
  br label %interned2219
interned2219:
  %t7905 = phi i64 [ %t7902, %then2216 ], [ %t7904, %intern2218 ]
  %t7906 = ptrtoint ptr @.str.obj.620 to i64
  %t7907 = or i64 %t7906, 7
  %t7908 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7908)
  %t7909 = and i64 %t7908, -8
  %t7910 = inttoptr i64 %t7909 to ptr
  %t7911 = load i64, ptr %t7910
  %t7912 = inttoptr i64 %t7911 to ptr
  %t7913 = musttail call fastcc i64 %t7912(i64 %t7908, i64 3, i64 %t7905, i64 %t7907, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7913
else2217:
  %t7914 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t7915 = call i64 @rt_port_get_output_string(i64 %t7914)
  ret i64 %t7915
}

define fastcc i64 @"scheme.base:code:flush-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t7919 = icmp sge i64 %argc, 0
  br i1 %t7919, label %argok2221, label %arityerr2220
arityerr2220:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.622)
  unreachable
argok2221:
  %t7920 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t7920
  %t7921 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t7921
  %t7922 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t7922
  %t7923 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t7923
  %t7924 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t7924
  %t7925 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t7925
  %t7926 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t7926
  %t7927 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t7927
  %t7928 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t7929 = call i64 @rt_null_p(i64 %t7928)
  %t7930 = icmp ne i64 %t7929, 1
  br i1 %t7930, label %then2222, label %else2223
then2222:
  %t7931 = load i64, ptr @"scheme.base:current-output-port"
  call void @rt_check_callable(i64 %t7931)
  %t7932 = and i64 %t7931, -8
  %t7933 = inttoptr i64 %t7932 to ptr
  %t7934 = load i64, ptr %t7933
  %t7935 = inttoptr i64 %t7934 to ptr
  %t7936 = call fastcc i64%t7935(i64 %t7931, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2224
else2223:
  %t7937 = call i64 @rt_car(i64 %t7928)
  br label %merge2224
merge2224:
  %t7938 = phi i64 [ %t7936, %then2222 ], [ %t7937, %else2223 ]
  %t7939 = load i64, ptr @.sym.slot.624
  %t7940 = icmp eq i64 %t7939, 0
  br i1 %t7940, label %intern2225, label %interned2226
intern2225:
  %t7941 = call i64 @rt_intern(ptr @.str.sym.623)
  store i64 %t7941, ptr @.sym.slot.624
  br label %interned2226
interned2226:
  %t7942 = phi i64 [ %t7939, %merge2224 ], [ %t7941, %intern2225 ]
  %t7943 = load i64, ptr @"scheme.base:%check-output-port"
  call void @rt_check_callable(i64 %t7943)
  %t7944 = call fastcc i64 @"scheme.base:code:%check-output-port"(i64 %t7943, i64 2, i64 %t7938, i64 %t7942, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7945 = call i64 @rt_record_ref(i64 %t7944, i64 56)
  %t7946 = icmp ne i64 %t7945, 1
  br i1 %t7946, label %then2227, label %else2228
then2227:
  %t7947 = load i64, ptr @"scheme.base:%binary-file-handle"
  call void @rt_check_callable(i64 %t7947)
  %t7948 = call fastcc i64 @"scheme.base:code:%binary-file-handle"(i64 %t7947, i64 1, i64 %t7944, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7949 = icmp ne i64 %t7948, 1
  br i1 %t7949, label %then2229, label %else2230
then2229:
  %t7950 = call i64 @rt_port_flush(i64 %t7948)
  ret i64 %t7950
else2230:
  ret i64 17
else2228:
  %t7951 = call i64 @rt_record_ref(i64 %t7944, i64 0)
  %t7952 = call i64 @rt_port_flush(i64 %t7951)
  ret i64 %t7952
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cflush-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7953 = call i64 @rt_null_p(i64 2)
  %t7954 = icmp ne i64 %t7953, 1
  br i1 %t7954, label %then2231, label %else2232
then2231:
  %t7955 = load i64, ptr @"scheme.base:current-output-port"
  call void @rt_check_callable(i64 %t7955)
  %t7956 = and i64 %t7955, -8
  %t7957 = inttoptr i64 %t7956 to ptr
  %t7958 = load i64, ptr %t7957
  %t7959 = inttoptr i64 %t7958 to ptr
  %t7960 = call fastcc i64%t7959(i64 %t7955, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2233
else2232:
  %t7961 = call i64 @rt_car(i64 2)
  br label %merge2233
merge2233:
  %t7962 = phi i64 [ %t7960, %then2231 ], [ %t7961, %else2232 ]
  %t7963 = load i64, ptr @.sym.slot.624
  %t7964 = icmp eq i64 %t7963, 0
  br i1 %t7964, label %intern2234, label %interned2235
intern2234:
  %t7965 = call i64 @rt_intern(ptr @.str.sym.623)
  store i64 %t7965, ptr @.sym.slot.624
  br label %interned2235
interned2235:
  %t7966 = phi i64 [ %t7963, %merge2233 ], [ %t7965, %intern2234 ]
  %t7967 = load i64, ptr @"scheme.base:%check-output-port"
  call void @rt_check_callable(i64 %t7967)
  %t7968 = call fastcc i64 @"scheme.base:code:%check-output-port"(i64 %t7967, i64 2, i64 %t7962, i64 %t7966, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7969 = call i64 @rt_record_ref(i64 %t7968, i64 56)
  %t7970 = icmp ne i64 %t7969, 1
  br i1 %t7970, label %then2236, label %else2237
then2236:
  %t7971 = load i64, ptr @"scheme.base:%binary-file-handle"
  call void @rt_check_callable(i64 %t7971)
  %t7972 = call fastcc i64 @"scheme.base:code:%binary-file-handle"(i64 %t7971, i64 1, i64 %t7968, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7973 = icmp ne i64 %t7972, 1
  br i1 %t7973, label %then2238, label %else2239
then2238:
  %t7974 = call i64 @rt_port_flush(i64 %t7972)
  ret i64 %t7974
else2239:
  ret i64 17
else2237:
  %t7975 = call i64 @rt_record_ref(i64 %t7968, i64 0)
  %t7976 = call i64 @rt_port_flush(i64 %t7975)
  ret i64 %t7976
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cflush-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7977 = icmp ne i64 1, 1
  br i1 %t7977, label %then2240, label %else2241
then2240:
  %t7978 = load i64, ptr @"scheme.base:current-output-port"
  call void @rt_check_callable(i64 %t7978)
  %t7979 = and i64 %t7978, -8
  %t7980 = inttoptr i64 %t7979 to ptr
  %t7981 = load i64, ptr %t7980
  %t7982 = inttoptr i64 %t7981 to ptr
  %t7983 = call fastcc i64%t7982(i64 %t7978, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2242
else2241:
  br label %merge2242
merge2242:
  %t7984 = phi i64 [ %t7983, %then2240 ], [ %a0, %else2241 ]
  %t7985 = load i64, ptr @.sym.slot.624
  %t7986 = icmp eq i64 %t7985, 0
  br i1 %t7986, label %intern2243, label %interned2244
intern2243:
  %t7987 = call i64 @rt_intern(ptr @.str.sym.623)
  store i64 %t7987, ptr @.sym.slot.624
  br label %interned2244
interned2244:
  %t7988 = phi i64 [ %t7985, %merge2242 ], [ %t7987, %intern2243 ]
  %t7989 = load i64, ptr @"scheme.base:%check-output-port"
  call void @rt_check_callable(i64 %t7989)
  %t7990 = call fastcc i64 @"scheme.base:code:%check-output-port"(i64 %t7989, i64 2, i64 %t7984, i64 %t7988, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7991 = call i64 @rt_record_ref(i64 %t7990, i64 56)
  %t7992 = icmp ne i64 %t7991, 1
  br i1 %t7992, label %then2245, label %else2246
then2245:
  %t7993 = load i64, ptr @"scheme.base:%binary-file-handle"
  call void @rt_check_callable(i64 %t7993)
  %t7994 = call fastcc i64 @"scheme.base:code:%binary-file-handle"(i64 %t7993, i64 1, i64 %t7990, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7995 = icmp ne i64 %t7994, 1
  br i1 %t7995, label %then2247, label %else2248
then2247:
  %t7996 = call i64 @rt_port_flush(i64 %t7994)
  ret i64 %t7996
else2248:
  ret i64 17
else2246:
  %t7997 = call i64 @rt_record_ref(i64 %t7990, i64 0)
  %t7998 = call i64 @rt_port_flush(i64 %t7997)
  ret i64 %t7998
}

define fastcc i64 @"scheme.base:code:close-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8002 = icmp eq i64 %argc, 1
  br i1 %t8002, label %argok2250, label %arityerr2249
arityerr2249:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.626)
  unreachable
argok2250:
  %t8003 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t8003)
  %t8004 = call fastcc i64 @"scheme.base:code:port?"(i64 %t8003, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8005 = call i64 @rt_not(i64 %t8004)
  %t8006 = icmp ne i64 %t8005, 1
  br i1 %t8006, label %then2251, label %else2252
then2251:
  %t8007 = load i64, ptr @.sym.slot.628
  %t8008 = icmp eq i64 %t8007, 0
  br i1 %t8008, label %intern2253, label %interned2254
intern2253:
  %t8009 = call i64 @rt_intern(ptr @.str.sym.627)
  store i64 %t8009, ptr @.sym.slot.628
  br label %interned2254
interned2254:
  %t8010 = phi i64 [ %t8007, %then2251 ], [ %t8009, %intern2253 ]
  %t8011 = ptrtoint ptr @.str.obj.630 to i64
  %t8012 = or i64 %t8011, 7
  %t8013 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8013)
  %t8014 = and i64 %t8013, -8
  %t8015 = inttoptr i64 %t8014 to ptr
  %t8016 = load i64, ptr %t8015
  %t8017 = inttoptr i64 %t8016 to ptr
  %t8018 = musttail call fastcc i64 %t8017(i64 %t8013, i64 3, i64 %t8010, i64 %t8012, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8018
else2252:
  %t8019 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8020 = icmp ne i64 %t8019, 1
  br i1 %t8020, label %then2255, label %else2256
then2255:
  %t8021 = icmp ne i64 1, 1
  br i1 %t8021, label %then2257, label %else2258
then2257:
  ret i64 1
else2258:
  ret i64 17
else2256:
  %t8022 = call i64 @rt_record_ref(i64 %a0, i64 8)
  %t8023 = call i64 @rt_not(i64 %t8022)
  %t8024 = icmp ne i64 %t8023, 1
  br i1 %t8024, label %then2259, label %else2260
then2259:
  %t8025 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t8026 = icmp ne i64 %t8025, 1
  br i1 %t8026, label %then2262, label %else2263
then2262:
  %t8027 = load i64, ptr @"scheme.base:%binary-file-handle"
  call void @rt_check_callable(i64 %t8027)
  %t8028 = call fastcc i64 @"scheme.base:code:%binary-file-handle"(i64 %t8027, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8029 = icmp ne i64 %t8028, 1
  br i1 %t8029, label %then2265, label %else2266
then2265:
  %t8030 = call i64 @rt_port_close(i64 %t8028)
  br label %merge2267
else2266:
  br label %merge2267
merge2267:
  %t8031 = phi i64 [ %t8030, %then2265 ], [ 17, %else2266 ]
  br label %merge2264
else2263:
  %t8032 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t8033 = call i64 @rt_port_close(i64 %t8032)
  br label %merge2264
merge2264:
  %t8034 = phi i64 [ %t8031, %merge2267 ], [ %t8033, %else2263 ]
  br label %merge2261
else2260:
  %t8035 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t8036 = call i64 @rt_pair_p(i64 %t8035)
  %t8037 = icmp ne i64 %t8036, 1
  br i1 %t8037, label %then2268, label %else2269
then2268:
  %t8038 = call i64 @rt_cdr(i64 %t8035)
  %t8039 = call i64 @rt_input_close(i64 %t8038)
  br label %merge2270
else2269:
  br label %merge2270
merge2270:
  %t8040 = phi i64 [ %t8039, %then2268 ], [ 17, %else2269 ]
  br label %merge2261
merge2261:
  %t8041 = phi i64 [ %t8034, %merge2264 ], [ %t8040, %merge2270 ]
  %t8042 = call i64 @rt_record_set(i64 %a0, i64 40, i64 257)
  %t8043 = icmp ne i64 1, 1
  br i1 %t8043, label %then2271, label %else2272
then2271:
  ret i64 1
else2272:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:close-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8047 = icmp eq i64 %argc, 1
  br i1 %t8047, label %argok2274, label %arityerr2273
arityerr2273:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.632)
  unreachable
argok2274:
  %t8048 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t8048)
  %t8049 = call fastcc i64 @"scheme.base:code:input-port?"(i64 %t8048, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8050 = icmp ne i64 %t8049, 1
  br i1 %t8050, label %then2275, label %else2276
then2275:
  %t8051 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t8051)
  %t8052 = musttail call fastcc i64 @"scheme.base:code:close-port"(i64 %t8051, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8052
else2276:
  %t8053 = load i64, ptr @.sym.slot.634
  %t8054 = icmp eq i64 %t8053, 0
  br i1 %t8054, label %intern2277, label %interned2278
intern2277:
  %t8055 = call i64 @rt_intern(ptr @.str.sym.633)
  store i64 %t8055, ptr @.sym.slot.634
  br label %interned2278
interned2278:
  %t8056 = phi i64 [ %t8053, %else2276 ], [ %t8055, %intern2277 ]
  %t8057 = ptrtoint ptr @.str.obj.568 to i64
  %t8058 = or i64 %t8057, 7
  %t8059 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8059)
  %t8060 = and i64 %t8059, -8
  %t8061 = inttoptr i64 %t8060 to ptr
  %t8062 = load i64, ptr %t8061
  %t8063 = inttoptr i64 %t8062 to ptr
  %t8064 = musttail call fastcc i64 %t8063(i64 %t8059, i64 3, i64 %t8056, i64 %t8058, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8064
}

define fastcc i64 @"scheme.base:code:close-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8068 = icmp eq i64 %argc, 1
  br i1 %t8068, label %argok2280, label %arityerr2279
arityerr2279:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.636)
  unreachable
argok2280:
  %t8069 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8069)
  %t8070 = call fastcc i64 @"scheme.base:code:output-port?"(i64 %t8069, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8071 = icmp ne i64 %t8070, 1
  br i1 %t8071, label %then2281, label %else2282
then2281:
  %t8072 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t8072)
  %t8073 = musttail call fastcc i64 @"scheme.base:code:close-port"(i64 %t8072, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8073
else2282:
  %t8074 = load i64, ptr @.sym.slot.638
  %t8075 = icmp eq i64 %t8074, 0
  br i1 %t8075, label %intern2283, label %interned2284
intern2283:
  %t8076 = call i64 @rt_intern(ptr @.str.sym.637)
  store i64 %t8076, ptr @.sym.slot.638
  br label %interned2284
interned2284:
  %t8077 = phi i64 [ %t8074, %else2282 ], [ %t8076, %intern2283 ]
  %t8078 = ptrtoint ptr @.str.obj.580 to i64
  %t8079 = or i64 %t8078, 7
  %t8080 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8080)
  %t8081 = and i64 %t8080, -8
  %t8082 = inttoptr i64 %t8081 to ptr
  %t8083 = load i64, ptr %t8082
  %t8084 = inttoptr i64 %t8083 to ptr
  %t8085 = musttail call fastcc i64 %t8084(i64 %t8080, i64 3, i64 %t8077, i64 %t8079, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8085
}

define fastcc i64 @"scheme.base:code:char-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8089 = icmp sge i64 %argc, 0
  br i1 %t8089, label %argok2286, label %arityerr2285
arityerr2285:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.640)
  unreachable
argok2286:
  %t8090 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8090
  %t8091 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8091
  %t8092 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8092
  %t8093 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8093
  %t8094 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8094
  %t8095 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8095
  %t8096 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8096
  %t8097 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8097
  %t8098 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t8099 = call i64 @rt_null_p(i64 %t8098)
  %t8100 = icmp ne i64 %t8099, 1
  br i1 %t8100, label %then2287, label %else2288
then2287:
  %t8101 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8101)
  %t8102 = and i64 %t8101, -8
  %t8103 = inttoptr i64 %t8102 to ptr
  %t8104 = load i64, ptr %t8103
  %t8105 = inttoptr i64 %t8104 to ptr
  %t8106 = call fastcc i64%t8105(i64 %t8101, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8107 = load i64, ptr @.sym.slot.642
  %t8108 = icmp eq i64 %t8107, 0
  br i1 %t8108, label %intern2290, label %interned2291
intern2290:
  %t8109 = call i64 @rt_intern(ptr @.str.sym.641)
  store i64 %t8109, ptr @.sym.slot.642
  br label %interned2291
interned2291:
  %t8110 = phi i64 [ %t8107, %then2287 ], [ %t8109, %intern2290 ]
  %t8111 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8111)
  %t8112 = call fastcc i64 @"scheme.base:code:%check-input-port"(i64 %t8111, i64 2, i64 %t8106, i64 %t8110, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2289
else2288:
  %t8113 = call i64 @rt_car(i64 %t8098)
  %t8114 = call i64 @rt_cdr(i64 %t8098)
  %t8115 = load i64, ptr @.sym.slot.642
  %t8116 = icmp eq i64 %t8115, 0
  br i1 %t8116, label %intern2292, label %interned2293
intern2292:
  %t8117 = call i64 @rt_intern(ptr @.str.sym.641)
  store i64 %t8117, ptr @.sym.slot.642
  br label %interned2293
interned2293:
  %t8118 = phi i64 [ %t8115, %else2288 ], [ %t8117, %intern2292 ]
  %t8119 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8119)
  %t8120 = call fastcc i64 @"scheme.base:code:%input-port-arg1"(i64 %t8119, i64 3, i64 %t8113, i64 %t8114, i64 %t8118, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2289
merge2289:
  %t8121 = phi i64 [ %t8112, %interned2291 ], [ %t8120, %interned2293 ]
  %t8122 = call i64 @rt_record_ref(i64 %t8121, i64 24)
  %t8123 = load i64, ptr @"emit.internal:%port-buf"
  %t8124 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8123, i64 1, i64 %t8121, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8125 = call i64 @rt_string_length(i64 %t8124)
  %t8126 = or i64 %t8122, %t8125
  %t8127 = and i64 %t8126, 7
  %t8128 = icmp eq i64 %t8127, 0
  br i1 %t8128, label %fixfast2294, label %fixslow2295
fixfast2294:
  %t8129 = icmp slt i64 %t8122, %t8125
  %t8130 = select i1 %t8129, i64 257, i64 1
  br label %fixmerge2296
fixslow2295:
  %t8131 = call i64 @rt_lt(i64 %t8122, i64 %t8125)
  br label %fixmerge2296
fixmerge2296:
  %t8132 = phi i64 [ %t8130, %fixfast2294 ], [ %t8131, %fixslow2295 ]
  %t8133 = icmp ne i64 %t8132, 1
  br i1 %t8133, label %then2297, label %else2298
then2297:
  ret i64 %t8132
else2298:
  %t8134 = load i64, ptr @"emit.internal:%port-more"
  %t8135 = call fastcc i64 @"emit.internal:code:%port-more"(i64 %t8134, i64 1, i64 %t8121, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8136 = call i64 @rt_not(i64 %t8135)
  %t8137 = icmp ne i64 %t8136, 1
  br i1 %t8137, label %then2299, label %else2300
then2299:
  ret i64 %t8136
else2300:
  %t8138 = call i64 @rt_record_ref(i64 %t8121, i64 32)
  %t8139 = call i64 @rt_cdr(i64 %t8138)
  %t8140 = call i64 @rt_input_ready(i64 %t8139)
  ret i64 %t8140
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8141 = call i64 @rt_null_p(i64 2)
  %t8142 = icmp ne i64 %t8141, 1
  br i1 %t8142, label %then2301, label %else2302
then2301:
  %t8143 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8143)
  %t8144 = and i64 %t8143, -8
  %t8145 = inttoptr i64 %t8144 to ptr
  %t8146 = load i64, ptr %t8145
  %t8147 = inttoptr i64 %t8146 to ptr
  %t8148 = call fastcc i64%t8147(i64 %t8143, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8149 = load i64, ptr @.sym.slot.642
  %t8150 = icmp eq i64 %t8149, 0
  br i1 %t8150, label %intern2304, label %interned2305
intern2304:
  %t8151 = call i64 @rt_intern(ptr @.str.sym.641)
  store i64 %t8151, ptr @.sym.slot.642
  br label %interned2305
interned2305:
  %t8152 = phi i64 [ %t8149, %then2301 ], [ %t8151, %intern2304 ]
  %t8153 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8153)
  %t8154 = call fastcc i64 @"scheme.base:code:%check-input-port"(i64 %t8153, i64 2, i64 %t8148, i64 %t8152, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2303
else2302:
  %t8155 = call i64 @rt_car(i64 2)
  %t8156 = call i64 @rt_cdr(i64 2)
  %t8157 = load i64, ptr @.sym.slot.642
  %t8158 = icmp eq i64 %t8157, 0
  br i1 %t8158, label %intern2306, label %interned2307
intern2306:
  %t8159 = call i64 @rt_intern(ptr @.str.sym.641)
  store i64 %t8159, ptr @.sym.slot.642
  br label %interned2307
interned2307:
  %t8160 = phi i64 [ %t8157, %else2302 ], [ %t8159, %intern2306 ]
  %t8161 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8161)
  %t8162 = call fastcc i64 @"scheme.base:code:%input-port-arg1"(i64 %t8161, i64 3, i64 %t8155, i64 %t8156, i64 %t8160, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2303
merge2303:
  %t8163 = phi i64 [ %t8154, %interned2305 ], [ %t8162, %interned2307 ]
  %t8164 = call i64 @rt_record_ref(i64 %t8163, i64 24)
  %t8165 = load i64, ptr @"emit.internal:%port-buf"
  %t8166 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8165, i64 1, i64 %t8163, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8167 = call i64 @rt_string_length(i64 %t8166)
  %t8168 = or i64 %t8164, %t8167
  %t8169 = and i64 %t8168, 7
  %t8170 = icmp eq i64 %t8169, 0
  br i1 %t8170, label %fixfast2308, label %fixslow2309
fixfast2308:
  %t8171 = icmp slt i64 %t8164, %t8167
  %t8172 = select i1 %t8171, i64 257, i64 1
  br label %fixmerge2310
fixslow2309:
  %t8173 = call i64 @rt_lt(i64 %t8164, i64 %t8167)
  br label %fixmerge2310
fixmerge2310:
  %t8174 = phi i64 [ %t8172, %fixfast2308 ], [ %t8173, %fixslow2309 ]
  %t8175 = icmp ne i64 %t8174, 1
  br i1 %t8175, label %then2311, label %else2312
then2311:
  ret i64 %t8174
else2312:
  %t8176 = load i64, ptr @"emit.internal:%port-more"
  %t8177 = call fastcc i64 @"emit.internal:code:%port-more"(i64 %t8176, i64 1, i64 %t8163, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8178 = call i64 @rt_not(i64 %t8177)
  %t8179 = icmp ne i64 %t8178, 1
  br i1 %t8179, label %then2313, label %else2314
then2313:
  ret i64 %t8178
else2314:
  %t8180 = call i64 @rt_record_ref(i64 %t8163, i64 32)
  %t8181 = call i64 @rt_cdr(i64 %t8180)
  %t8182 = call i64 @rt_input_ready(i64 %t8181)
  ret i64 %t8182
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$cchar-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8183 = icmp ne i64 1, 1
  br i1 %t8183, label %then2315, label %else2316
then2315:
  %t8184 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8184)
  %t8185 = and i64 %t8184, -8
  %t8186 = inttoptr i64 %t8185 to ptr
  %t8187 = load i64, ptr %t8186
  %t8188 = inttoptr i64 %t8187 to ptr
  %t8189 = call fastcc i64%t8188(i64 %t8184, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8190 = load i64, ptr @.sym.slot.642
  %t8191 = icmp eq i64 %t8190, 0
  br i1 %t8191, label %intern2318, label %interned2319
intern2318:
  %t8192 = call i64 @rt_intern(ptr @.str.sym.641)
  store i64 %t8192, ptr @.sym.slot.642
  br label %interned2319
interned2319:
  %t8193 = phi i64 [ %t8190, %then2315 ], [ %t8192, %intern2318 ]
  %t8194 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8194)
  %t8195 = call fastcc i64 @"scheme.base:code:%check-input-port"(i64 %t8194, i64 2, i64 %t8189, i64 %t8193, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2317
else2316:
  %t8196 = load i64, ptr @.sym.slot.642
  %t8197 = icmp eq i64 %t8196, 0
  br i1 %t8197, label %intern2320, label %interned2321
intern2320:
  %t8198 = call i64 @rt_intern(ptr @.str.sym.641)
  store i64 %t8198, ptr @.sym.slot.642
  br label %interned2321
interned2321:
  %t8199 = phi i64 [ %t8196, %else2316 ], [ %t8198, %intern2320 ]
  %t8200 = load i64, ptr @"scheme.base:%input-port-arg1"
  call void @rt_check_callable(i64 %t8200)
  %t8201 = call fastcc i64 @"scheme.base:code:%input-port-arg1"(i64 %t8200, i64 3, i64 %a0, i64 2, i64 %t8199, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2317
merge2317:
  %t8202 = phi i64 [ %t8195, %interned2319 ], [ %t8201, %interned2321 ]
  %t8203 = call i64 @rt_record_ref(i64 %t8202, i64 24)
  %t8204 = load i64, ptr @"emit.internal:%port-buf"
  %t8205 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8204, i64 1, i64 %t8202, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8206 = call i64 @rt_string_length(i64 %t8205)
  %t8207 = or i64 %t8203, %t8206
  %t8208 = and i64 %t8207, 7
  %t8209 = icmp eq i64 %t8208, 0
  br i1 %t8209, label %fixfast2322, label %fixslow2323
fixfast2322:
  %t8210 = icmp slt i64 %t8203, %t8206
  %t8211 = select i1 %t8210, i64 257, i64 1
  br label %fixmerge2324
fixslow2323:
  %t8212 = call i64 @rt_lt(i64 %t8203, i64 %t8206)
  br label %fixmerge2324
fixmerge2324:
  %t8213 = phi i64 [ %t8211, %fixfast2322 ], [ %t8212, %fixslow2323 ]
  %t8214 = icmp ne i64 %t8213, 1
  br i1 %t8214, label %then2325, label %else2326
then2325:
  ret i64 %t8213
else2326:
  %t8215 = load i64, ptr @"emit.internal:%port-more"
  %t8216 = call fastcc i64 @"emit.internal:code:%port-more"(i64 %t8215, i64 1, i64 %t8202, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8217 = call i64 @rt_not(i64 %t8216)
  %t8218 = icmp ne i64 %t8217, 1
  br i1 %t8218, label %then2327, label %else2328
then2327:
  ret i64 %t8217
else2328:
  %t8219 = call i64 @rt_record_ref(i64 %t8202, i64 32)
  %t8220 = call i64 @rt_cdr(i64 %t8219)
  %t8221 = call i64 @rt_input_ready(i64 %t8220)
  ret i64 %t8221
}

define fastcc i64 @"scheme.base:code:u8-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8225 = icmp sge i64 %argc, 0
  br i1 %t8225, label %argok2330, label %arityerr2329
arityerr2329:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.644)
  unreachable
argok2330:
  %t8226 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8226
  %t8227 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8227
  %t8228 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8228
  %t8229 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8229
  %t8230 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8230
  %t8231 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8231
  %t8232 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8232
  %t8233 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8233
  %t8234 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t8235 = load i64, ptr @.sym.slot.646
  %t8236 = icmp eq i64 %t8235, 0
  br i1 %t8236, label %intern2331, label %interned2332
intern2331:
  %t8237 = call i64 @rt_intern(ptr @.str.sym.645)
  store i64 %t8237, ptr @.sym.slot.646
  br label %interned2332
interned2332:
  %t8238 = phi i64 [ %t8235, %argok2330 ], [ %t8237, %intern2331 ]
  %t8239 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8239)
  %t8240 = call fastcc i64 @"scheme.base:code:%binary-input-arg"(i64 %t8239, i64 2, i64 %t8234, i64 %t8238, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8241 = call i64 @rt_record_ref(i64 %t8240, i64 24)
  %t8242 = call i64 @rt_record_ref(i64 %t8240, i64 16)
  %t8243 = call i64 @rt_bytevector_length(i64 %t8242)
  %t8244 = or i64 %t8241, %t8243
  %t8245 = and i64 %t8244, 7
  %t8246 = icmp eq i64 %t8245, 0
  br i1 %t8246, label %fixfast2333, label %fixslow2334
fixfast2333:
  %t8247 = icmp slt i64 %t8241, %t8243
  %t8248 = select i1 %t8247, i64 257, i64 1
  br label %fixmerge2335
fixslow2334:
  %t8249 = call i64 @rt_lt(i64 %t8241, i64 %t8243)
  br label %fixmerge2335
fixmerge2335:
  %t8250 = phi i64 [ %t8248, %fixfast2333 ], [ %t8249, %fixslow2334 ]
  %t8251 = icmp ne i64 %t8250, 1
  br i1 %t8251, label %then2336, label %else2337
then2336:
  ret i64 %t8250
else2337:
  %t8252 = call i64 @rt_record_ref(i64 %t8240, i64 32)
  %t8253 = call i64 @rt_pair_p(i64 %t8252)
  %t8254 = call i64 @rt_not(i64 %t8253)
  %t8255 = icmp ne i64 %t8254, 1
  br i1 %t8255, label %then2338, label %else2339
then2338:
  ret i64 %t8254
else2339:
  %t8256 = call i64 @rt_record_ref(i64 %t8240, i64 32)
  %t8257 = call i64 @rt_cdr(i64 %t8256)
  %t8258 = call i64 @rt_input_ready(i64 %t8257)
  ret i64 %t8258
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cu8-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8259 = load i64, ptr @.sym.slot.646
  %t8260 = icmp eq i64 %t8259, 0
  br i1 %t8260, label %intern2340, label %interned2341
intern2340:
  %t8261 = call i64 @rt_intern(ptr @.str.sym.645)
  store i64 %t8261, ptr @.sym.slot.646
  br label %interned2341
interned2341:
  %t8262 = phi i64 [ %t8259, %entry ], [ %t8261, %intern2340 ]
  %t8263 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8263)
  %t8264 = call fastcc i64 @"scheme.base:code:%binary-input-arg"(i64 %t8263, i64 2, i64 2, i64 %t8262, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8265 = call i64 @rt_record_ref(i64 %t8264, i64 24)
  %t8266 = call i64 @rt_record_ref(i64 %t8264, i64 16)
  %t8267 = call i64 @rt_bytevector_length(i64 %t8266)
  %t8268 = or i64 %t8265, %t8267
  %t8269 = and i64 %t8268, 7
  %t8270 = icmp eq i64 %t8269, 0
  br i1 %t8270, label %fixfast2342, label %fixslow2343
fixfast2342:
  %t8271 = icmp slt i64 %t8265, %t8267
  %t8272 = select i1 %t8271, i64 257, i64 1
  br label %fixmerge2344
fixslow2343:
  %t8273 = call i64 @rt_lt(i64 %t8265, i64 %t8267)
  br label %fixmerge2344
fixmerge2344:
  %t8274 = phi i64 [ %t8272, %fixfast2342 ], [ %t8273, %fixslow2343 ]
  %t8275 = icmp ne i64 %t8274, 1
  br i1 %t8275, label %then2345, label %else2346
then2345:
  ret i64 %t8274
else2346:
  %t8276 = call i64 @rt_record_ref(i64 %t8264, i64 32)
  %t8277 = call i64 @rt_pair_p(i64 %t8276)
  %t8278 = call i64 @rt_not(i64 %t8277)
  %t8279 = icmp ne i64 %t8278, 1
  br i1 %t8279, label %then2347, label %else2348
then2347:
  ret i64 %t8278
else2348:
  %t8280 = call i64 @rt_record_ref(i64 %t8264, i64 32)
  %t8281 = call i64 @rt_cdr(i64 %t8280)
  %t8282 = call i64 @rt_input_ready(i64 %t8281)
  ret i64 %t8282
}

define fastcc i64 @"scheme.base:code:%check-binary-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8286 = icmp eq i64 %argc, 3
  br i1 %t8286, label %argok2350, label %arityerr2349
arityerr2349:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.648)
  unreachable
argok2350:
  %t8287 = icmp ne i64 %a1, 1
  br i1 %t8287, label %then2351, label %else2352
then2351:
  %t8288 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t8288)
  %t8289 = call fastcc i64 @"scheme.base:code:input-port?"(i64 %t8288, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2353
else2352:
  %t8290 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8290)
  %t8291 = call fastcc i64 @"scheme.base:code:output-port?"(i64 %t8290, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2353
merge2353:
  %t8292 = phi i64 [ %t8289, %then2351 ], [ %t8291, %else2352 ]
  %t8293 = call i64 @rt_not(i64 %t8292)
  %t8294 = icmp ne i64 %t8293, 1
  br i1 %t8294, label %then2354, label %else2355
then2354:
  %t8295 = icmp ne i64 %a1, 1
  br i1 %t8295, label %then2356, label %else2357
then2356:
  %t8296 = ptrtoint ptr @.str.obj.568 to i64
  %t8297 = or i64 %t8296, 7
  br label %merge2358
else2357:
  %t8298 = ptrtoint ptr @.str.obj.580 to i64
  %t8299 = or i64 %t8298, 7
  br label %merge2358
merge2358:
  %t8300 = phi i64 [ %t8297, %then2356 ], [ %t8299, %else2357 ]
  %t8301 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8301)
  %t8302 = and i64 %t8301, -8
  %t8303 = inttoptr i64 %t8302 to ptr
  %t8304 = load i64, ptr %t8303
  %t8305 = inttoptr i64 %t8304 to ptr
  %t8306 = musttail call fastcc i64 %t8305(i64 %t8301, i64 3, i64 %a2, i64 %t8300, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8306
else2355:
  %t8307 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8308 = icmp ne i64 %t8307, 1
  br i1 %t8308, label %then2359, label %else2360
then2359:
  %t8309 = ptrtoint ptr @.str.obj.570 to i64
  %t8310 = or i64 %t8309, 7
  %t8311 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8311)
  %t8312 = and i64 %t8311, -8
  %t8313 = inttoptr i64 %t8312 to ptr
  %t8314 = load i64, ptr %t8313
  %t8315 = inttoptr i64 %t8314 to ptr
  %t8316 = musttail call fastcc i64 %t8315(i64 %t8311, i64 3, i64 %a2, i64 %t8310, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8316
else2360:
  %t8317 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t8318 = icmp ne i64 %t8317, 1
  br i1 %t8318, label %then2361, label %else2362
then2361:
  ret i64 %a0
else2362:
  %t8319 = ptrtoint ptr @.str.obj.650 to i64
  %t8320 = or i64 %t8319, 7
  %t8321 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8321)
  %t8322 = and i64 %t8321, -8
  %t8323 = inttoptr i64 %t8322 to ptr
  %t8324 = load i64, ptr %t8323
  %t8325 = inttoptr i64 %t8324 to ptr
  %t8326 = musttail call fastcc i64 %t8325(i64 %t8321, i64 3, i64 %a2, i64 %t8320, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8326
}

define fastcc i64 @"scheme.base:code:%binary-input-arg"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8330 = icmp eq i64 %argc, 2
  br i1 %t8330, label %argok2364, label %arityerr2363
arityerr2363:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.652)
  unreachable
argok2364:
  %t8331 = call i64 @rt_null_p(i64 %a0)
  %t8332 = icmp ne i64 %t8331, 1
  br i1 %t8332, label %then2365, label %else2366
then2365:
  %t8333 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8333)
  %t8334 = and i64 %t8333, -8
  %t8335 = inttoptr i64 %t8334 to ptr
  %t8336 = load i64, ptr %t8335
  %t8337 = inttoptr i64 %t8336 to ptr
  %t8338 = call fastcc i64%t8337(i64 %t8333, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2367
else2366:
  %t8339 = call i64 @rt_car(i64 %a0)
  br label %merge2367
merge2367:
  %t8340 = phi i64 [ %t8338, %then2365 ], [ %t8339, %else2366 ]
  %t8341 = load i64, ptr @"scheme.base:%check-binary-port"
  call void @rt_check_callable(i64 %t8341)
  %t8342 = musttail call fastcc i64 @"scheme.base:code:%check-binary-port"(i64 %t8341, i64 3, i64 %t8340, i64 257, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8342
}

define fastcc i64 @"scheme.base:code:%binary-output-arg"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8346 = icmp eq i64 %argc, 2
  br i1 %t8346, label %argok2369, label %arityerr2368
arityerr2368:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.654)
  unreachable
argok2369:
  %t8347 = call i64 @rt_null_p(i64 %a0)
  %t8348 = icmp ne i64 %t8347, 1
  br i1 %t8348, label %then2370, label %else2371
then2370:
  %t8349 = load i64, ptr @"scheme.base:current-output-port"
  call void @rt_check_callable(i64 %t8349)
  %t8350 = and i64 %t8349, -8
  %t8351 = inttoptr i64 %t8350 to ptr
  %t8352 = load i64, ptr %t8351
  %t8353 = inttoptr i64 %t8352 to ptr
  %t8354 = call fastcc i64%t8353(i64 %t8349, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2372
else2371:
  %t8355 = call i64 @rt_car(i64 %a0)
  br label %merge2372
merge2372:
  %t8356 = phi i64 [ %t8354, %then2370 ], [ %t8355, %else2371 ]
  %t8357 = load i64, ptr @"scheme.base:%check-binary-port"
  call void @rt_check_callable(i64 %t8357)
  %t8358 = musttail call fastcc i64 @"scheme.base:code:%check-binary-port"(i64 %t8357, i64 3, i64 %t8356, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8358
}

define fastcc i64 @"scheme.base:code:%byte-range"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8362 = icmp eq i64 %argc, 3
  br i1 %t8362, label %argok2374, label %arityerr2373
arityerr2373:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.656)
  unreachable
argok2374:
  %t8363 = call i64 @rt_bytevector_length(i64 %a1)
  %t8364 = call i64 @rt_pair_p(i64 %a2)
  %t8365 = icmp ne i64 %t8364, 1
  br i1 %t8365, label %then2375, label %else2376
then2375:
  %t8366 = call i64 @rt_cdr(i64 %a2)
  %t8367 = call i64 @rt_pair_p(i64 %t8366)
  br label %merge2377
else2376:
  br label %merge2377
merge2377:
  %t8368 = phi i64 [ %t8367, %then2375 ], [ 1, %else2376 ]
  %t8369 = icmp ne i64 %t8368, 1
  br i1 %t8369, label %then2378, label %else2379
then2378:
  %t8370 = load i64, ptr @"scheme.base:cadr"
  call void @rt_check_callable(i64 %t8370)
  %t8371 = call fastcc i64 @"scheme.base:code:cadr"(i64 %t8370, i64 1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2380
else2379:
  br label %merge2380
merge2380:
  %t8372 = phi i64 [ %t8371, %then2378 ], [ 0, %else2379 ]
  %t8373 = call i64 @rt_pair_p(i64 %a2)
  %t8374 = icmp ne i64 %t8373, 1
  br i1 %t8374, label %then2381, label %else2382
then2381:
  %t8375 = call i64 @rt_cdr(i64 %a2)
  %t8376 = call i64 @rt_pair_p(i64 %t8375)
  %t8377 = icmp ne i64 %t8376, 1
  br i1 %t8377, label %then2384, label %else2385
then2384:
  %t8378 = load i64, ptr @"scheme.base:cddr"
  call void @rt_check_callable(i64 %t8378)
  %t8379 = call fastcc i64 @"scheme.base:code:cddr"(i64 %t8378, i64 1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8380 = call i64 @rt_pair_p(i64 %t8379)
  br label %merge2386
else2385:
  br label %merge2386
merge2386:
  %t8381 = phi i64 [ %t8380, %then2384 ], [ 1, %else2385 ]
  br label %merge2383
else2382:
  br label %merge2383
merge2383:
  %t8382 = phi i64 [ %t8381, %merge2386 ], [ 1, %else2382 ]
  %t8383 = icmp ne i64 %t8382, 1
  br i1 %t8383, label %then2387, label %else2388
then2387:
  %t8384 = load i64, ptr @"emit.internal:caddr"
  %t8385 = call fastcc i64 @"emit.internal:code:caddr"(i64 %t8384, i64 1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2389
else2388:
  br label %merge2389
merge2389:
  %t8386 = phi i64 [ %t8385, %then2387 ], [ %t8363, %else2388 ]
  %t8387 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t8387)
  %t8388 = call fastcc i64 @"scheme.base:code:exact-integer?"(i64 %t8387, i64 1, i64 %t8372, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8389 = icmp ne i64 %t8388, 1
  br i1 %t8389, label %then2390, label %else2391
then2390:
  %t8390 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t8390)
  %t8391 = call fastcc i64 @"scheme.base:code:exact-integer?"(i64 %t8390, i64 1, i64 %t8386, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8392 = icmp ne i64 %t8391, 1
  br i1 %t8392, label %then2393, label %else2394
then2393:
  %t8393 = or i64 0, %t8372
  %t8394 = and i64 %t8393, 7
  %t8395 = icmp eq i64 %t8394, 0
  br i1 %t8395, label %fixfast2396, label %fixslow2397
fixfast2396:
  %t8396 = icmp slt i64 0, %t8372
  %t8397 = select i1 %t8396, i64 257, i64 1
  br label %fixmerge2398
fixslow2397:
  %t8398 = call i64 @rt_lt(i64 0, i64 %t8372)
  br label %fixmerge2398
fixmerge2398:
  %t8399 = phi i64 [ %t8397, %fixfast2396 ], [ %t8398, %fixslow2397 ]
  %t8400 = icmp ne i64 %t8399, 1
  br i1 %t8400, label %then2399, label %else2400
then2399:
  br label %merge2401
else2400:
  %t8401 = or i64 0, %t8372
  %t8402 = and i64 %t8401, 7
  %t8403 = icmp eq i64 %t8402, 0
  br i1 %t8403, label %fixfast2402, label %fixslow2403
fixfast2402:
  %t8404 = icmp eq i64 0, %t8372
  %t8405 = select i1 %t8404, i64 257, i64 1
  br label %fixmerge2404
fixslow2403:
  %t8406 = call i64 @rt_num_eq(i64 0, i64 %t8372)
  br label %fixmerge2404
fixmerge2404:
  %t8407 = phi i64 [ %t8405, %fixfast2402 ], [ %t8406, %fixslow2403 ]
  br label %merge2401
merge2401:
  %t8408 = phi i64 [ 257, %then2399 ], [ %t8407, %fixmerge2404 ]
  %t8409 = icmp ne i64 %t8408, 1
  br i1 %t8409, label %then2405, label %else2406
then2405:
  %t8410 = or i64 %t8372, %t8386
  %t8411 = and i64 %t8410, 7
  %t8412 = icmp eq i64 %t8411, 0
  br i1 %t8412, label %fixfast2408, label %fixslow2409
fixfast2408:
  %t8413 = icmp slt i64 %t8372, %t8386
  %t8414 = select i1 %t8413, i64 257, i64 1
  br label %fixmerge2410
fixslow2409:
  %t8415 = call i64 @rt_lt(i64 %t8372, i64 %t8386)
  br label %fixmerge2410
fixmerge2410:
  %t8416 = phi i64 [ %t8414, %fixfast2408 ], [ %t8415, %fixslow2409 ]
  %t8417 = icmp ne i64 %t8416, 1
  br i1 %t8417, label %then2411, label %else2412
then2411:
  br label %merge2413
else2412:
  %t8418 = or i64 %t8372, %t8386
  %t8419 = and i64 %t8418, 7
  %t8420 = icmp eq i64 %t8419, 0
  br i1 %t8420, label %fixfast2414, label %fixslow2415
fixfast2414:
  %t8421 = icmp eq i64 %t8372, %t8386
  %t8422 = select i1 %t8421, i64 257, i64 1
  br label %fixmerge2416
fixslow2415:
  %t8423 = call i64 @rt_num_eq(i64 %t8372, i64 %t8386)
  br label %fixmerge2416
fixmerge2416:
  %t8424 = phi i64 [ %t8422, %fixfast2414 ], [ %t8423, %fixslow2415 ]
  br label %merge2413
merge2413:
  %t8425 = phi i64 [ 257, %then2411 ], [ %t8424, %fixmerge2416 ]
  %t8426 = icmp ne i64 %t8425, 1
  br i1 %t8426, label %then2417, label %else2418
then2417:
  %t8427 = or i64 %t8386, %t8363
  %t8428 = and i64 %t8427, 7
  %t8429 = icmp eq i64 %t8428, 0
  br i1 %t8429, label %fixfast2420, label %fixslow2421
fixfast2420:
  %t8430 = icmp slt i64 %t8386, %t8363
  %t8431 = select i1 %t8430, i64 257, i64 1
  br label %fixmerge2422
fixslow2421:
  %t8432 = call i64 @rt_lt(i64 %t8386, i64 %t8363)
  br label %fixmerge2422
fixmerge2422:
  %t8433 = phi i64 [ %t8431, %fixfast2420 ], [ %t8432, %fixslow2421 ]
  %t8434 = icmp ne i64 %t8433, 1
  br i1 %t8434, label %then2423, label %else2424
then2423:
  br label %merge2425
else2424:
  %t8435 = or i64 %t8386, %t8363
  %t8436 = and i64 %t8435, 7
  %t8437 = icmp eq i64 %t8436, 0
  br i1 %t8437, label %fixfast2426, label %fixslow2427
fixfast2426:
  %t8438 = icmp eq i64 %t8386, %t8363
  %t8439 = select i1 %t8438, i64 257, i64 1
  br label %fixmerge2428
fixslow2427:
  %t8440 = call i64 @rt_num_eq(i64 %t8386, i64 %t8363)
  br label %fixmerge2428
fixmerge2428:
  %t8441 = phi i64 [ %t8439, %fixfast2426 ], [ %t8440, %fixslow2427 ]
  br label %merge2425
merge2425:
  %t8442 = phi i64 [ 257, %then2423 ], [ %t8441, %fixmerge2428 ]
  br label %merge2419
else2418:
  br label %merge2419
merge2419:
  %t8443 = phi i64 [ %t8442, %merge2425 ], [ 1, %else2418 ]
  br label %merge2407
else2406:
  br label %merge2407
merge2407:
  %t8444 = phi i64 [ %t8443, %merge2419 ], [ 1, %else2406 ]
  br label %merge2395
else2394:
  br label %merge2395
merge2395:
  %t8445 = phi i64 [ %t8444, %merge2407 ], [ 1, %else2394 ]
  br label %merge2392
else2391:
  br label %merge2392
merge2392:
  %t8446 = phi i64 [ %t8445, %merge2395 ], [ 1, %else2391 ]
  %t8447 = icmp ne i64 %t8446, 1
  br i1 %t8447, label %then2429, label %else2430
then2429:
  %t8448 = call i64 @rt_cons(i64 %t8372, i64 %t8386)
  ret i64 %t8448
else2430:
  %t8449 = ptrtoint ptr @.str.obj.283 to i64
  %t8450 = or i64 %t8449, 7
  %t8451 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8451)
  %t8452 = and i64 %t8451, -8
  %t8453 = inttoptr i64 %t8452 to ptr
  %t8454 = load i64, ptr %t8453
  %t8455 = inttoptr i64 %t8454 to ptr
  %t8456 = musttail call fastcc i64 %t8455(i64 %t8451, i64 5, i64 %a0, i64 %t8450, i64 %t8372, i64 %t8386, i64 %t8363, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8456
}

define fastcc i64 @"scheme.base:code:open-input-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8460 = icmp eq i64 %argc, 1
  br i1 %t8460, label %argok2432, label %arityerr2431
arityerr2431:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.658)
  unreachable
argok2432:
  %t8461 = call i64 @rt_bytevector_p(i64 %a0)
  %t8462 = icmp ne i64 %t8461, 1
  br i1 %t8462, label %then2433, label %else2434
then2433:
  %t8463 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t8463)
  %t8464 = and i64 %t8463, -8
  %t8465 = inttoptr i64 %t8464 to ptr
  %t8466 = load i64, ptr %t8465
  %t8467 = inttoptr i64 %t8466 to ptr
  %t8468 = call fastcc i64%t8467(i64 %t8463, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8469 = load i64, ptr @"emit.internal:%make-binary-port"
  %t8470 = musttail call fastcc i64 @"emit.internal:code:%make-binary-port"(i64 %t8469, i64 4, i64 257, i64 %t8468, i64 0, i64 257, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8470
else2434:
  %t8471 = load i64, ptr @.sym.slot.660
  %t8472 = icmp eq i64 %t8471, 0
  br i1 %t8472, label %intern2435, label %interned2436
intern2435:
  %t8473 = call i64 @rt_intern(ptr @.str.sym.659)
  store i64 %t8473, ptr @.sym.slot.660
  br label %interned2436
interned2436:
  %t8474 = phi i64 [ %t8471, %else2434 ], [ %t8473, %intern2435 ]
  %t8475 = ptrtoint ptr @.str.obj.662 to i64
  %t8476 = or i64 %t8475, 7
  %t8477 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8477)
  %t8478 = and i64 %t8477, -8
  %t8479 = inttoptr i64 %t8478 to ptr
  %t8480 = load i64, ptr %t8479
  %t8481 = inttoptr i64 %t8480 to ptr
  %t8482 = musttail call fastcc i64 %t8481(i64 %t8477, i64 3, i64 %t8474, i64 %t8476, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8482
}

define fastcc i64 @"scheme.base:code:open-output-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8486 = icmp eq i64 %argc, 0
  br i1 %t8486, label %argok2438, label %arityerr2437
arityerr2437:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.664)
  unreachable
argok2438:
  %t8487 = call i64 @rt_make_bytevector(i64 128, i64 0)
  %t8488 = load i64, ptr @"emit.internal:%make-binary-port"
  %t8489 = musttail call fastcc i64 @"emit.internal:code:%make-binary-port"(i64 %t8488, i64 4, i64 1, i64 %t8487, i64 0, i64 257, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8489
}

define fastcc i64 @"scheme.base:code:get-output-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8493 = icmp eq i64 %argc, 1
  br i1 %t8493, label %argok2440, label %arityerr2439
arityerr2439:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.666)
  unreachable
argok2440:
  %t8494 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8494)
  %t8495 = call fastcc i64 @"scheme.base:code:output-port?"(i64 %t8494, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8496 = icmp ne i64 %t8495, 1
  br i1 %t8496, label %then2441, label %else2442
then2441:
  %t8497 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t8498 = icmp ne i64 %t8497, 1
  br i1 %t8498, label %then2444, label %else2445
then2444:
  %t8499 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t8500 = call i64 @rt_eq_p(i64 %t8499, i64 257)
  br label %merge2446
else2445:
  br label %merge2446
merge2446:
  %t8501 = phi i64 [ %t8500, %then2444 ], [ 1, %else2445 ]
  br label %merge2443
else2442:
  br label %merge2443
merge2443:
  %t8502 = phi i64 [ %t8501, %merge2446 ], [ 1, %else2442 ]
  %t8503 = icmp ne i64 %t8502, 1
  br i1 %t8503, label %then2447, label %else2448
then2447:
  %t8504 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t8505 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t8506 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t8506)
  %t8507 = and i64 %t8506, -8
  %t8508 = inttoptr i64 %t8507 to ptr
  %t8509 = load i64, ptr %t8508
  %t8510 = inttoptr i64 %t8509 to ptr
  %t8511 = musttail call fastcc i64 %t8510(i64 %t8506, i64 3, i64 %t8504, i64 0, i64 %t8505, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8511
else2448:
  %t8512 = load i64, ptr @.sym.slot.668
  %t8513 = icmp eq i64 %t8512, 0
  br i1 %t8513, label %intern2449, label %interned2450
intern2449:
  %t8514 = call i64 @rt_intern(ptr @.str.sym.667)
  store i64 %t8514, ptr @.sym.slot.668
  br label %interned2450
interned2450:
  %t8515 = phi i64 [ %t8512, %else2448 ], [ %t8514, %intern2449 ]
  %t8516 = ptrtoint ptr @.str.obj.670 to i64
  %t8517 = or i64 %t8516, 7
  %t8518 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8518)
  %t8519 = and i64 %t8518, -8
  %t8520 = inttoptr i64 %t8519 to ptr
  %t8521 = load i64, ptr %t8520
  %t8522 = inttoptr i64 %t8521 to ptr
  %t8523 = musttail call fastcc i64 %t8522(i64 %t8518, i64 3, i64 %t8515, i64 %t8517, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8523
}

define fastcc i64 @"scheme.base:code:%byte-compact!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8527 = icmp eq i64 %argc, 1
  br i1 %t8527, label %argok2452, label %arityerr2451
arityerr2451:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.672)
  unreachable
argok2452:
  %t8528 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t8529 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t8530 = call i64 @rt_pair_p(i64 %t8529)
  %t8531 = icmp ne i64 %t8530, 1
  br i1 %t8531, label %then2453, label %else2454
then2453:
  %t8532 = or i64 32768, %t8528
  %t8533 = and i64 %t8532, 7
  %t8534 = icmp eq i64 %t8533, 0
  br i1 %t8534, label %fixfast2456, label %fixslow2457
fixfast2456:
  %t8535 = icmp slt i64 32768, %t8528
  %t8536 = select i1 %t8535, i64 257, i64 1
  br label %fixmerge2458
fixslow2457:
  %t8537 = call i64 @rt_lt(i64 32768, i64 %t8528)
  br label %fixmerge2458
fixmerge2458:
  %t8538 = phi i64 [ %t8536, %fixfast2456 ], [ %t8537, %fixslow2457 ]
  %t8539 = icmp ne i64 %t8538, 1
  br i1 %t8539, label %then2459, label %else2460
then2459:
  br label %merge2461
else2460:
  %t8540 = or i64 32768, %t8528
  %t8541 = and i64 %t8540, 7
  %t8542 = icmp eq i64 %t8541, 0
  br i1 %t8542, label %fixfast2462, label %fixslow2463
fixfast2462:
  %t8543 = icmp eq i64 32768, %t8528
  %t8544 = select i1 %t8543, i64 257, i64 1
  br label %fixmerge2464
fixslow2463:
  %t8545 = call i64 @rt_num_eq(i64 32768, i64 %t8528)
  br label %fixmerge2464
fixmerge2464:
  %t8546 = phi i64 [ %t8544, %fixfast2462 ], [ %t8545, %fixslow2463 ]
  br label %merge2461
merge2461:
  %t8547 = phi i64 [ 257, %then2459 ], [ %t8546, %fixmerge2464 ]
  br label %merge2455
else2454:
  br label %merge2455
merge2455:
  %t8548 = phi i64 [ %t8547, %merge2461 ], [ 1, %else2454 ]
  %t8549 = icmp ne i64 %t8548, 1
  br i1 %t8549, label %then2465, label %else2466
then2465:
  %t8550 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t8551 = call i64 @rt_bytevector_length(i64 %t8550)
  %t8552 = or i64 %t8551, %t8528
  %t8553 = and i64 %t8552, 7
  %t8554 = icmp eq i64 %t8553, 0
  br i1 %t8554, label %fixfast2467, label %fixslow2468
fixfast2467:
  %t8555 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t8551, i64 %t8528)
  %t8556 = extractvalue {i64, i1} %t8555, 0
  %t8557 = extractvalue {i64, i1} %t8555, 1
  br i1 %t8557, label %fixslow2468, label %fixmerge2469
fixslow2468:
  %t8558 = call i64 @rt_sub(i64 %t8551, i64 %t8528)
  br label %fixmerge2469
fixmerge2469:
  %t8559 = phi i64 [ %t8556, %fixfast2467 ], [ %t8558, %fixslow2468 ]
  %t8560 = or i64 64, %t8559
  %t8561 = and i64 %t8560, 7
  %t8562 = icmp eq i64 %t8561, 0
  br i1 %t8562, label %fixfast2470, label %fixslow2471
fixfast2470:
  %t8563 = ashr i64 64, 3
  %t8564 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t8563, i64 %t8559)
  %t8565 = extractvalue {i64, i1} %t8564, 0
  %t8566 = extractvalue {i64, i1} %t8564, 1
  br i1 %t8566, label %fixslow2471, label %fixmerge2472
fixslow2471:
  %t8567 = call i64 @rt_mul(i64 64, i64 %t8559)
  br label %fixmerge2472
fixmerge2472:
  %t8568 = phi i64 [ %t8565, %fixfast2470 ], [ %t8567, %fixslow2471 ]
  %t8569 = or i64 %t8568, %t8551
  %t8570 = and i64 %t8569, 7
  %t8571 = icmp eq i64 %t8570, 0
  br i1 %t8571, label %fixfast2473, label %fixslow2474
fixfast2473:
  %t8572 = icmp slt i64 %t8568, %t8551
  %t8573 = select i1 %t8572, i64 257, i64 1
  br label %fixmerge2475
fixslow2474:
  %t8574 = call i64 @rt_lt(i64 %t8568, i64 %t8551)
  br label %fixmerge2475
fixmerge2475:
  %t8575 = phi i64 [ %t8573, %fixfast2473 ], [ %t8574, %fixslow2474 ]
  %t8576 = icmp ne i64 %t8575, 1
  br i1 %t8576, label %then2476, label %else2477
then2476:
  br label %merge2478
else2477:
  %t8577 = or i64 %t8568, %t8551
  %t8578 = and i64 %t8577, 7
  %t8579 = icmp eq i64 %t8578, 0
  br i1 %t8579, label %fixfast2479, label %fixslow2480
fixfast2479:
  %t8580 = icmp eq i64 %t8568, %t8551
  %t8581 = select i1 %t8580, i64 257, i64 1
  br label %fixmerge2481
fixslow2480:
  %t8582 = call i64 @rt_num_eq(i64 %t8568, i64 %t8551)
  br label %fixmerge2481
fixmerge2481:
  %t8583 = phi i64 [ %t8581, %fixfast2479 ], [ %t8582, %fixslow2480 ]
  br label %merge2478
merge2478:
  %t8584 = phi i64 [ 257, %then2476 ], [ %t8583, %fixmerge2481 ]
  %t8585 = icmp ne i64 %t8584, 1
  br i1 %t8585, label %then2482, label %else2483
then2482:
  %t8586 = call i64 @rt_cdr(i64 %t8529)
  %t8587 = call i64 @rt_input_drop(i64 %t8586, i64 %t8528)
  %t8588 = call i64 @rt_record_set(i64 %a0, i64 16, i64 %t8587)
  %t8589 = call i64 @rt_record_set(i64 %a0, i64 24, i64 0)
  ret i64 %t8589
else2483:
  ret i64 17
else2466:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:%byte-has?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8593 = icmp eq i64 %argc, 2
  br i1 %t8593, label %argok2485, label %arityerr2484
arityerr2484:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.674)
  unreachable
argok2485:
  %t8594 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t8595 = call i64 @rt_bytevector_length(i64 %t8594)
  %t8596 = or i64 %a1, %t8595
  %t8597 = and i64 %t8596, 7
  %t8598 = icmp eq i64 %t8597, 0
  br i1 %t8598, label %fixfast2486, label %fixslow2487
fixfast2486:
  %t8599 = icmp slt i64 %a1, %t8595
  %t8600 = select i1 %t8599, i64 257, i64 1
  br label %fixmerge2488
fixslow2487:
  %t8601 = call i64 @rt_lt(i64 %a1, i64 %t8595)
  br label %fixmerge2488
fixmerge2488:
  %t8602 = phi i64 [ %t8600, %fixfast2486 ], [ %t8601, %fixslow2487 ]
  %t8603 = icmp ne i64 %t8602, 1
  br i1 %t8603, label %then2489, label %else2490
then2489:
  ret i64 %t8602
else2490:
  %t8604 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t8605 = call i64 @rt_pair_p(i64 %t8604)
  %t8606 = icmp ne i64 %t8605, 1
  br i1 %t8606, label %then2491, label %else2492
then2491:
  %t8607 = call i64 @rt_car(i64 %t8604)
  call void @rt_check_callable(i64 %t8607)
  %t8608 = and i64 %t8607, -8
  %t8609 = inttoptr i64 %t8608 to ptr
  %t8610 = load i64, ptr %t8609
  %t8611 = inttoptr i64 %t8610 to ptr
  %t8612 = call fastcc i64%t8611(i64 %t8607, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8613 = icmp ne i64 %t8612, 1
  br i1 %t8613, label %then2493, label %else2494
then2493:
  ret i64 257
else2494:
  ret i64 1
else2492:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:%byte-at-eof?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8617 = icmp eq i64 %argc, 1
  br i1 %t8617, label %argok2496, label %arityerr2495
arityerr2495:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.676)
  unreachable
argok2496:
  %t8618 = load i64, ptr @"scheme.base:%byte-compact!"
  call void @rt_check_callable(i64 %t8618)
  %t8619 = call fastcc i64 @"scheme.base:code:%byte-compact!"(i64 %t8618, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8620 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t8621 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t8622 = call i64 @rt_bytevector_length(i64 %t8621)
  %t8623 = or i64 %t8620, %t8622
  %t8624 = and i64 %t8623, 7
  %t8625 = icmp eq i64 %t8624, 0
  br i1 %t8625, label %fixfast2497, label %fixslow2498
fixfast2497:
  %t8626 = icmp slt i64 %t8620, %t8622
  %t8627 = select i1 %t8626, i64 257, i64 1
  br label %fixmerge2499
fixslow2498:
  %t8628 = call i64 @rt_lt(i64 %t8620, i64 %t8622)
  br label %fixmerge2499
fixmerge2499:
  %t8629 = phi i64 [ %t8627, %fixfast2497 ], [ %t8628, %fixslow2498 ]
  %t8630 = icmp ne i64 %t8629, 1
  br i1 %t8630, label %then2500, label %else2501
then2500:
  ret i64 1
else2501:
  %t8631 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t8632 = load i64, ptr @"scheme.base:%byte-has?"
  call void @rt_check_callable(i64 %t8632)
  %t8633 = call fastcc i64 @"scheme.base:code:%byte-has?"(i64 %t8632, i64 2, i64 %a0, i64 %t8631, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8634 = call i64 @rt_not(i64 %t8633)
  ret i64 %t8634
}

define fastcc i64 @"scheme.base:code:read-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8638 = icmp sge i64 %argc, 0
  br i1 %t8638, label %argok2503, label %arityerr2502
arityerr2502:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.678)
  unreachable
argok2503:
  %t8639 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8639
  %t8640 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8640
  %t8641 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8641
  %t8642 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8642
  %t8643 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8643
  %t8644 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8644
  %t8645 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8645
  %t8646 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8646
  %t8647 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t8648 = load i64, ptr @.sym.slot.680
  %t8649 = icmp eq i64 %t8648, 0
  br i1 %t8649, label %intern2504, label %interned2505
intern2504:
  %t8650 = call i64 @rt_intern(ptr @.str.sym.679)
  store i64 %t8650, ptr @.sym.slot.680
  br label %interned2505
interned2505:
  %t8651 = phi i64 [ %t8648, %argok2503 ], [ %t8650, %intern2504 ]
  %t8652 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8652)
  %t8653 = call fastcc i64 @"scheme.base:code:%binary-input-arg"(i64 %t8652, i64 2, i64 %t8647, i64 %t8651, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8654 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8654)
  %t8655 = call fastcc i64 @"scheme.base:code:%byte-at-eof?"(i64 %t8654, i64 1, i64 %t8653, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8656 = icmp ne i64 %t8655, 1
  br i1 %t8656, label %then2506, label %else2507
then2506:
  %t8657 = call i64 @rt_eof_object()
  ret i64 %t8657
else2507:
  %t8658 = call i64 @rt_record_ref(i64 %t8653, i64 24)
  %t8659 = or i64 %t8658, 8
  %t8660 = and i64 %t8659, 7
  %t8661 = icmp eq i64 %t8660, 0
  br i1 %t8661, label %fixfast2508, label %fixslow2509
fixfast2508:
  %t8662 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8658, i64 8)
  %t8663 = extractvalue {i64, i1} %t8662, 0
  %t8664 = extractvalue {i64, i1} %t8662, 1
  br i1 %t8664, label %fixslow2509, label %fixmerge2510
fixslow2509:
  %t8665 = call i64 @rt_add(i64 %t8658, i64 8)
  br label %fixmerge2510
fixmerge2510:
  %t8666 = phi i64 [ %t8663, %fixfast2508 ], [ %t8665, %fixslow2509 ]
  %t8667 = call i64 @rt_record_set(i64 %t8653, i64 24, i64 %t8666)
  %t8668 = call i64 @rt_record_ref(i64 %t8653, i64 16)
  %t8669 = call i64 @rt_bytevector_u8_ref(i64 %t8668, i64 %t8658)
  ret i64 %t8669
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8670 = load i64, ptr @.sym.slot.680
  %t8671 = icmp eq i64 %t8670, 0
  br i1 %t8671, label %intern2511, label %interned2512
intern2511:
  %t8672 = call i64 @rt_intern(ptr @.str.sym.679)
  store i64 %t8672, ptr @.sym.slot.680
  br label %interned2512
interned2512:
  %t8673 = phi i64 [ %t8670, %entry ], [ %t8672, %intern2511 ]
  %t8674 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8674)
  %t8675 = call fastcc i64 @"scheme.base:code:%binary-input-arg"(i64 %t8674, i64 2, i64 2, i64 %t8673, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8676 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8676)
  %t8677 = call fastcc i64 @"scheme.base:code:%byte-at-eof?"(i64 %t8676, i64 1, i64 %t8675, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8678 = icmp ne i64 %t8677, 1
  br i1 %t8678, label %then2513, label %else2514
then2513:
  %t8679 = call i64 @rt_eof_object()
  ret i64 %t8679
else2514:
  %t8680 = call i64 @rt_record_ref(i64 %t8675, i64 24)
  %t8681 = or i64 %t8680, 8
  %t8682 = and i64 %t8681, 7
  %t8683 = icmp eq i64 %t8682, 0
  br i1 %t8683, label %fixfast2515, label %fixslow2516
fixfast2515:
  %t8684 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8680, i64 8)
  %t8685 = extractvalue {i64, i1} %t8684, 0
  %t8686 = extractvalue {i64, i1} %t8684, 1
  br i1 %t8686, label %fixslow2516, label %fixmerge2517
fixslow2516:
  %t8687 = call i64 @rt_add(i64 %t8680, i64 8)
  br label %fixmerge2517
fixmerge2517:
  %t8688 = phi i64 [ %t8685, %fixfast2515 ], [ %t8687, %fixslow2516 ]
  %t8689 = call i64 @rt_record_set(i64 %t8675, i64 24, i64 %t8688)
  %t8690 = call i64 @rt_record_ref(i64 %t8675, i64 16)
  %t8691 = call i64 @rt_bytevector_u8_ref(i64 %t8690, i64 %t8680)
  ret i64 %t8691
}

define fastcc i64 @"scheme.base:code:peek-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8695 = icmp sge i64 %argc, 0
  br i1 %t8695, label %argok2519, label %arityerr2518
arityerr2518:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.682)
  unreachable
argok2519:
  %t8696 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8696
  %t8697 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8697
  %t8698 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8698
  %t8699 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8699
  %t8700 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8700
  %t8701 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8701
  %t8702 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8702
  %t8703 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8703
  %t8704 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t8705 = load i64, ptr @.sym.slot.684
  %t8706 = icmp eq i64 %t8705, 0
  br i1 %t8706, label %intern2520, label %interned2521
intern2520:
  %t8707 = call i64 @rt_intern(ptr @.str.sym.683)
  store i64 %t8707, ptr @.sym.slot.684
  br label %interned2521
interned2521:
  %t8708 = phi i64 [ %t8705, %argok2519 ], [ %t8707, %intern2520 ]
  %t8709 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8709)
  %t8710 = call fastcc i64 @"scheme.base:code:%binary-input-arg"(i64 %t8709, i64 2, i64 %t8704, i64 %t8708, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8711 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8711)
  %t8712 = call fastcc i64 @"scheme.base:code:%byte-at-eof?"(i64 %t8711, i64 1, i64 %t8710, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8713 = icmp ne i64 %t8712, 1
  br i1 %t8713, label %then2522, label %else2523
then2522:
  %t8714 = call i64 @rt_eof_object()
  ret i64 %t8714
else2523:
  %t8715 = call i64 @rt_record_ref(i64 %t8710, i64 16)
  %t8716 = call i64 @rt_record_ref(i64 %t8710, i64 24)
  %t8717 = call i64 @rt_bytevector_u8_ref(i64 %t8715, i64 %t8716)
  ret i64 %t8717
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cpeek-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8718 = load i64, ptr @.sym.slot.684
  %t8719 = icmp eq i64 %t8718, 0
  br i1 %t8719, label %intern2524, label %interned2525
intern2524:
  %t8720 = call i64 @rt_intern(ptr @.str.sym.683)
  store i64 %t8720, ptr @.sym.slot.684
  br label %interned2525
interned2525:
  %t8721 = phi i64 [ %t8718, %entry ], [ %t8720, %intern2524 ]
  %t8722 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8722)
  %t8723 = call fastcc i64 @"scheme.base:code:%binary-input-arg"(i64 %t8722, i64 2, i64 2, i64 %t8721, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8724 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8724)
  %t8725 = call fastcc i64 @"scheme.base:code:%byte-at-eof?"(i64 %t8724, i64 1, i64 %t8723, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8726 = icmp ne i64 %t8725, 1
  br i1 %t8726, label %then2526, label %else2527
then2526:
  %t8727 = call i64 @rt_eof_object()
  ret i64 %t8727
else2527:
  %t8728 = call i64 @rt_record_ref(i64 %t8723, i64 16)
  %t8729 = call i64 @rt_record_ref(i64 %t8723, i64 24)
  %t8730 = call i64 @rt_bytevector_u8_ref(i64 %t8728, i64 %t8729)
  ret i64 %t8730
}

define fastcc i64 @"scheme.base:code:read-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8734 = icmp sge i64 %argc, 1
  br i1 %t8734, label %argok2529, label %arityerr2528
arityerr2528:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.686)
  unreachable
argok2529:
  %t8735 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8735
  %t8736 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8736
  %t8737 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8737
  %t8738 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8738
  %t8739 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8739
  %t8740 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8740
  %t8741 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8741
  %t8742 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8742
  %t8743 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t8744 = load i64, ptr @.sym.slot.688
  %t8745 = icmp eq i64 %t8744, 0
  br i1 %t8745, label %intern2530, label %interned2531
intern2530:
  %t8746 = call i64 @rt_intern(ptr @.str.sym.687)
  store i64 %t8746, ptr @.sym.slot.688
  br label %interned2531
interned2531:
  %t8747 = phi i64 [ %t8744, %argok2529 ], [ %t8746, %intern2530 ]
  %t8748 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8748)
  %t8749 = call fastcc i64 @"scheme.base:code:%binary-input-arg"(i64 %t8748, i64 2, i64 %t8743, i64 %t8747, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8750 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8750)
  %t8751 = call fastcc i64 @"scheme.base:code:%byte-at-eof?"(i64 %t8750, i64 1, i64 %t8749, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8752 = icmp ne i64 %t8751, 1
  br i1 %t8752, label %then2532, label %else2533
then2532:
  %t8753 = call i64 @rt_eof_object()
  ret i64 %t8753
else2533:
  %t8754 = call i64 @rt_record_ref(i64 %t8749, i64 24)
  %t8755 = or i64 %t8754, %a0
  %t8756 = and i64 %t8755, 7
  %t8757 = icmp eq i64 %t8756, 0
  br i1 %t8757, label %fixfast2534, label %fixslow2535
fixfast2534:
  %t8758 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8754, i64 %a0)
  %t8759 = extractvalue {i64, i1} %t8758, 0
  %t8760 = extractvalue {i64, i1} %t8758, 1
  br i1 %t8760, label %fixslow2535, label %fixmerge2536
fixslow2535:
  %t8761 = call i64 @rt_add(i64 %t8754, i64 %a0)
  br label %fixmerge2536
fixmerge2536:
  %t8762 = phi i64 [ %t8759, %fixfast2534 ], [ %t8761, %fixslow2535 ]
  %t8763 = or i64 %t8762, 8
  %t8764 = and i64 %t8763, 7
  %t8765 = icmp eq i64 %t8764, 0
  br i1 %t8765, label %fixfast2537, label %fixslow2538
fixfast2537:
  %t8766 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t8762, i64 8)
  %t8767 = extractvalue {i64, i1} %t8766, 0
  %t8768 = extractvalue {i64, i1} %t8766, 1
  br i1 %t8768, label %fixslow2538, label %fixmerge2539
fixslow2538:
  %t8769 = call i64 @rt_sub(i64 %t8762, i64 8)
  br label %fixmerge2539
fixmerge2539:
  %t8770 = phi i64 [ %t8767, %fixfast2537 ], [ %t8769, %fixslow2538 ]
  %t8771 = load i64, ptr @"scheme.base:%byte-has?"
  call void @rt_check_callable(i64 %t8771)
  %t8772 = call fastcc i64 @"scheme.base:code:%byte-has?"(i64 %t8771, i64 2, i64 %t8749, i64 %t8770, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8773 = call i64 @rt_record_ref(i64 %t8749, i64 16)
  %t8774 = or i64 %t8754, %a0
  %t8775 = and i64 %t8774, 7
  %t8776 = icmp eq i64 %t8775, 0
  br i1 %t8776, label %fixfast2540, label %fixslow2541
fixfast2540:
  %t8777 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8754, i64 %a0)
  %t8778 = extractvalue {i64, i1} %t8777, 0
  %t8779 = extractvalue {i64, i1} %t8777, 1
  br i1 %t8779, label %fixslow2541, label %fixmerge2542
fixslow2541:
  %t8780 = call i64 @rt_add(i64 %t8754, i64 %a0)
  br label %fixmerge2542
fixmerge2542:
  %t8781 = phi i64 [ %t8778, %fixfast2540 ], [ %t8780, %fixslow2541 ]
  %t8782 = call i64 @rt_bytevector_length(i64 %t8773)
  %t8783 = load i64, ptr @"scheme.base:min"
  call void @rt_check_callable(i64 %t8783)
  %t8784 = and i64 %t8783, -8
  %t8785 = inttoptr i64 %t8784 to ptr
  %t8786 = load i64, ptr %t8785
  %t8787 = inttoptr i64 %t8786 to ptr
  %t8788 = call fastcc i64%t8787(i64 %t8783, i64 2, i64 %t8781, i64 %t8782, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8789 = call i64 @rt_record_set(i64 %t8749, i64 24, i64 %t8788)
  %t8790 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t8790)
  %t8791 = and i64 %t8790, -8
  %t8792 = inttoptr i64 %t8791 to ptr
  %t8793 = load i64, ptr %t8792
  %t8794 = inttoptr i64 %t8793 to ptr
  %t8795 = musttail call fastcc i64 %t8794(i64 %t8790, i64 3, i64 %t8773, i64 %t8754, i64 %t8788, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8795
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8796 = load i64, ptr @.sym.slot.688
  %t8797 = icmp eq i64 %t8796, 0
  br i1 %t8797, label %intern2543, label %interned2544
intern2543:
  %t8798 = call i64 @rt_intern(ptr @.str.sym.687)
  store i64 %t8798, ptr @.sym.slot.688
  br label %interned2544
interned2544:
  %t8799 = phi i64 [ %t8796, %entry ], [ %t8798, %intern2543 ]
  %t8800 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8800)
  %t8801 = call fastcc i64 @"scheme.base:code:%binary-input-arg"(i64 %t8800, i64 2, i64 2, i64 %t8799, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8802 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8802)
  %t8803 = call fastcc i64 @"scheme.base:code:%byte-at-eof?"(i64 %t8802, i64 1, i64 %t8801, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8804 = icmp ne i64 %t8803, 1
  br i1 %t8804, label %then2545, label %else2546
then2545:
  %t8805 = call i64 @rt_eof_object()
  ret i64 %t8805
else2546:
  %t8806 = call i64 @rt_record_ref(i64 %t8801, i64 24)
  %t8807 = or i64 %t8806, %a0
  %t8808 = and i64 %t8807, 7
  %t8809 = icmp eq i64 %t8808, 0
  br i1 %t8809, label %fixfast2547, label %fixslow2548
fixfast2547:
  %t8810 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8806, i64 %a0)
  %t8811 = extractvalue {i64, i1} %t8810, 0
  %t8812 = extractvalue {i64, i1} %t8810, 1
  br i1 %t8812, label %fixslow2548, label %fixmerge2549
fixslow2548:
  %t8813 = call i64 @rt_add(i64 %t8806, i64 %a0)
  br label %fixmerge2549
fixmerge2549:
  %t8814 = phi i64 [ %t8811, %fixfast2547 ], [ %t8813, %fixslow2548 ]
  %t8815 = or i64 %t8814, 8
  %t8816 = and i64 %t8815, 7
  %t8817 = icmp eq i64 %t8816, 0
  br i1 %t8817, label %fixfast2550, label %fixslow2551
fixfast2550:
  %t8818 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t8814, i64 8)
  %t8819 = extractvalue {i64, i1} %t8818, 0
  %t8820 = extractvalue {i64, i1} %t8818, 1
  br i1 %t8820, label %fixslow2551, label %fixmerge2552
fixslow2551:
  %t8821 = call i64 @rt_sub(i64 %t8814, i64 8)
  br label %fixmerge2552
fixmerge2552:
  %t8822 = phi i64 [ %t8819, %fixfast2550 ], [ %t8821, %fixslow2551 ]
  %t8823 = load i64, ptr @"scheme.base:%byte-has?"
  call void @rt_check_callable(i64 %t8823)
  %t8824 = call fastcc i64 @"scheme.base:code:%byte-has?"(i64 %t8823, i64 2, i64 %t8801, i64 %t8822, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8825 = call i64 @rt_record_ref(i64 %t8801, i64 16)
  %t8826 = or i64 %t8806, %a0
  %t8827 = and i64 %t8826, 7
  %t8828 = icmp eq i64 %t8827, 0
  br i1 %t8828, label %fixfast2553, label %fixslow2554
fixfast2553:
  %t8829 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8806, i64 %a0)
  %t8830 = extractvalue {i64, i1} %t8829, 0
  %t8831 = extractvalue {i64, i1} %t8829, 1
  br i1 %t8831, label %fixslow2554, label %fixmerge2555
fixslow2554:
  %t8832 = call i64 @rt_add(i64 %t8806, i64 %a0)
  br label %fixmerge2555
fixmerge2555:
  %t8833 = phi i64 [ %t8830, %fixfast2553 ], [ %t8832, %fixslow2554 ]
  %t8834 = call i64 @rt_bytevector_length(i64 %t8825)
  %t8835 = load i64, ptr @"scheme.base:min"
  call void @rt_check_callable(i64 %t8835)
  %t8836 = and i64 %t8835, -8
  %t8837 = inttoptr i64 %t8836 to ptr
  %t8838 = load i64, ptr %t8837
  %t8839 = inttoptr i64 %t8838 to ptr
  %t8840 = call fastcc i64%t8839(i64 %t8835, i64 2, i64 %t8833, i64 %t8834, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8841 = call i64 @rt_record_set(i64 %t8801, i64 24, i64 %t8840)
  %t8842 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t8842)
  %t8843 = and i64 %t8842, -8
  %t8844 = inttoptr i64 %t8843 to ptr
  %t8845 = load i64, ptr %t8844
  %t8846 = inttoptr i64 %t8845 to ptr
  %t8847 = musttail call fastcc i64 %t8846(i64 %t8842, i64 3, i64 %t8825, i64 %t8806, i64 %t8840, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8847
}

define fastcc i64 @"scheme.base:code:read-bytevector!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t8851 = icmp sge i64 %argc, 1
  br i1 %t8851, label %argok2557, label %arityerr2556
arityerr2556:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.690)
  unreachable
argok2557:
  %t8852 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t8852
  %t8853 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t8853
  %t8854 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t8854
  %t8855 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t8855
  %t8856 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t8856
  %t8857 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t8857
  %t8858 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t8858
  %t8859 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t8859
  %t8860 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t8861 = call i64 @rt_pair_p(i64 %t8860)
  %t8862 = icmp ne i64 %t8861, 1
  br i1 %t8862, label %then2558, label %else2559
then2558:
  %t8863 = call i64 @rt_car(i64 %t8860)
  %t8864 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t8864)
  %t8865 = and i64 %t8864, -8
  %t8866 = inttoptr i64 %t8865 to ptr
  %t8867 = load i64, ptr %t8866
  %t8868 = inttoptr i64 %t8867 to ptr
  %t8869 = call fastcc i64%t8868(i64 %t8864, i64 1, i64 %t8863, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2560
else2559:
  br label %merge2560
merge2560:
  %t8870 = phi i64 [ %t8869, %then2558 ], [ 2, %else2559 ]
  %t8871 = load i64, ptr @.sym.slot.692
  %t8872 = icmp eq i64 %t8871, 0
  br i1 %t8872, label %intern2561, label %interned2562
intern2561:
  %t8873 = call i64 @rt_intern(ptr @.str.sym.691)
  store i64 %t8873, ptr @.sym.slot.692
  br label %interned2562
interned2562:
  %t8874 = phi i64 [ %t8871, %merge2560 ], [ %t8873, %intern2561 ]
  %t8875 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8875)
  %t8876 = call fastcc i64 @"scheme.base:code:%binary-input-arg"(i64 %t8875, i64 2, i64 %t8870, i64 %t8874, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8877 = load i64, ptr @.sym.slot.692
  %t8878 = icmp eq i64 %t8877, 0
  br i1 %t8878, label %intern2563, label %interned2564
intern2563:
  %t8879 = call i64 @rt_intern(ptr @.str.sym.691)
  store i64 %t8879, ptr @.sym.slot.692
  br label %interned2564
interned2564:
  %t8880 = phi i64 [ %t8877, %interned2562 ], [ %t8879, %intern2563 ]
  %t8881 = load i64, ptr @"scheme.base:%byte-range"
  call void @rt_check_callable(i64 %t8881)
  %t8882 = call fastcc i64 @"scheme.base:code:%byte-range"(i64 %t8881, i64 3, i64 %t8880, i64 %a0, i64 %t8860, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8883 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8883)
  %t8884 = call fastcc i64 @"scheme.base:code:%byte-at-eof?"(i64 %t8883, i64 1, i64 %t8876, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8885 = icmp ne i64 %t8884, 1
  br i1 %t8885, label %then2565, label %else2566
then2565:
  %t8886 = call i64 @rt_car(i64 %t8882)
  %t8887 = call i64 @rt_cdr(i64 %t8882)
  %t8888 = or i64 %t8886, %t8887
  %t8889 = and i64 %t8888, 7
  %t8890 = icmp eq i64 %t8889, 0
  br i1 %t8890, label %fixfast2568, label %fixslow2569
fixfast2568:
  %t8891 = icmp slt i64 %t8886, %t8887
  %t8892 = select i1 %t8891, i64 257, i64 1
  br label %fixmerge2570
fixslow2569:
  %t8893 = call i64 @rt_lt(i64 %t8886, i64 %t8887)
  br label %fixmerge2570
fixmerge2570:
  %t8894 = phi i64 [ %t8892, %fixfast2568 ], [ %t8893, %fixslow2569 ]
  br label %merge2567
else2566:
  br label %merge2567
merge2567:
  %t8895 = phi i64 [ %t8894, %fixmerge2570 ], [ 1, %else2566 ]
  %t8896 = icmp ne i64 %t8895, 1
  br i1 %t8896, label %then2571, label %else2572
then2571:
  %t8897 = call i64 @rt_eof_object()
  ret i64 %t8897
else2572:
  %t8898 = call i64 @rt_record_ref(i64 %t8876, i64 24)
  %t8899 = call i64 @rt_cdr(i64 %t8882)
  %t8900 = call i64 @rt_car(i64 %t8882)
  %t8901 = or i64 %t8899, %t8900
  %t8902 = and i64 %t8901, 7
  %t8903 = icmp eq i64 %t8902, 0
  br i1 %t8903, label %fixfast2573, label %fixslow2574
fixfast2573:
  %t8904 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t8899, i64 %t8900)
  %t8905 = extractvalue {i64, i1} %t8904, 0
  %t8906 = extractvalue {i64, i1} %t8904, 1
  br i1 %t8906, label %fixslow2574, label %fixmerge2575
fixslow2574:
  %t8907 = call i64 @rt_sub(i64 %t8899, i64 %t8900)
  br label %fixmerge2575
fixmerge2575:
  %t8908 = phi i64 [ %t8905, %fixfast2573 ], [ %t8907, %fixslow2574 ]
  %t8909 = or i64 %t8898, %t8908
  %t8910 = and i64 %t8909, 7
  %t8911 = icmp eq i64 %t8910, 0
  br i1 %t8911, label %fixfast2576, label %fixslow2577
fixfast2576:
  %t8912 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8898, i64 %t8908)
  %t8913 = extractvalue {i64, i1} %t8912, 0
  %t8914 = extractvalue {i64, i1} %t8912, 1
  br i1 %t8914, label %fixslow2577, label %fixmerge2578
fixslow2577:
  %t8915 = call i64 @rt_add(i64 %t8898, i64 %t8908)
  br label %fixmerge2578
fixmerge2578:
  %t8916 = phi i64 [ %t8913, %fixfast2576 ], [ %t8915, %fixslow2577 ]
  %t8917 = or i64 %t8916, 8
  %t8918 = and i64 %t8917, 7
  %t8919 = icmp eq i64 %t8918, 0
  br i1 %t8919, label %fixfast2579, label %fixslow2580
fixfast2579:
  %t8920 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t8916, i64 8)
  %t8921 = extractvalue {i64, i1} %t8920, 0
  %t8922 = extractvalue {i64, i1} %t8920, 1
  br i1 %t8922, label %fixslow2580, label %fixmerge2581
fixslow2580:
  %t8923 = call i64 @rt_sub(i64 %t8916, i64 8)
  br label %fixmerge2581
fixmerge2581:
  %t8924 = phi i64 [ %t8921, %fixfast2579 ], [ %t8923, %fixslow2580 ]
  %t8925 = load i64, ptr @"scheme.base:%byte-has?"
  call void @rt_check_callable(i64 %t8925)
  %t8926 = call fastcc i64 @"scheme.base:code:%byte-has?"(i64 %t8925, i64 2, i64 %t8876, i64 %t8924, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8927 = call i64 @rt_record_ref(i64 %t8876, i64 16)
  %t8928 = call i64 @rt_bytevector_length(i64 %t8927)
  %t8929 = or i64 %t8928, %t8898
  %t8930 = and i64 %t8929, 7
  %t8931 = icmp eq i64 %t8930, 0
  br i1 %t8931, label %fixfast2582, label %fixslow2583
fixfast2582:
  %t8932 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t8928, i64 %t8898)
  %t8933 = extractvalue {i64, i1} %t8932, 0
  %t8934 = extractvalue {i64, i1} %t8932, 1
  br i1 %t8934, label %fixslow2583, label %fixmerge2584
fixslow2583:
  %t8935 = call i64 @rt_sub(i64 %t8928, i64 %t8898)
  br label %fixmerge2584
fixmerge2584:
  %t8936 = phi i64 [ %t8933, %fixfast2582 ], [ %t8935, %fixslow2583 ]
  %t8937 = load i64, ptr @"scheme.base:min"
  call void @rt_check_callable(i64 %t8937)
  %t8938 = and i64 %t8937, -8
  %t8939 = inttoptr i64 %t8938 to ptr
  %t8940 = load i64, ptr %t8939
  %t8941 = inttoptr i64 %t8940 to ptr
  %t8942 = call fastcc i64%t8941(i64 %t8937, i64 2, i64 %t8908, i64 %t8936, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8943 = call i64 @rt_car(i64 %t8882)
  %t8944 = or i64 %t8898, %t8942
  %t8945 = and i64 %t8944, 7
  %t8946 = icmp eq i64 %t8945, 0
  br i1 %t8946, label %fixfast2585, label %fixslow2586
fixfast2585:
  %t8947 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8898, i64 %t8942)
  %t8948 = extractvalue {i64, i1} %t8947, 0
  %t8949 = extractvalue {i64, i1} %t8947, 1
  br i1 %t8949, label %fixslow2586, label %fixmerge2587
fixslow2586:
  %t8950 = call i64 @rt_add(i64 %t8898, i64 %t8942)
  br label %fixmerge2587
fixmerge2587:
  %t8951 = phi i64 [ %t8948, %fixfast2585 ], [ %t8950, %fixslow2586 ]
  %t8952 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t8952)
  %t8953 = and i64 %t8952, -8
  %t8954 = inttoptr i64 %t8953 to ptr
  %t8955 = load i64, ptr %t8954
  %t8956 = inttoptr i64 %t8955 to ptr
  %t8957 = call fastcc i64%t8956(i64 %t8952, i64 5, i64 %a0, i64 %t8943, i64 %t8927, i64 %t8898, i64 %t8951, i64 0, i64 0, i64 0, ptr null)
  %t8958 = or i64 %t8898, %t8942
  %t8959 = and i64 %t8958, 7
  %t8960 = icmp eq i64 %t8959, 0
  br i1 %t8960, label %fixfast2588, label %fixslow2589
fixfast2588:
  %t8961 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8898, i64 %t8942)
  %t8962 = extractvalue {i64, i1} %t8961, 0
  %t8963 = extractvalue {i64, i1} %t8961, 1
  br i1 %t8963, label %fixslow2589, label %fixmerge2590
fixslow2589:
  %t8964 = call i64 @rt_add(i64 %t8898, i64 %t8942)
  br label %fixmerge2590
fixmerge2590:
  %t8965 = phi i64 [ %t8962, %fixfast2588 ], [ %t8964, %fixslow2589 ]
  %t8966 = call i64 @rt_record_set(i64 %t8876, i64 24, i64 %t8965)
  ret i64 %t8942
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-bytevector!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8967 = call i64 @rt_pair_p(i64 2)
  %t8968 = icmp ne i64 %t8967, 1
  br i1 %t8968, label %then2591, label %else2592
then2591:
  %t8969 = call i64 @rt_car(i64 2)
  %t8970 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t8970)
  %t8971 = and i64 %t8970, -8
  %t8972 = inttoptr i64 %t8971 to ptr
  %t8973 = load i64, ptr %t8972
  %t8974 = inttoptr i64 %t8973 to ptr
  %t8975 = call fastcc i64%t8974(i64 %t8970, i64 1, i64 %t8969, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2593
else2592:
  br label %merge2593
merge2593:
  %t8976 = phi i64 [ %t8975, %then2591 ], [ 2, %else2592 ]
  %t8977 = load i64, ptr @.sym.slot.692
  %t8978 = icmp eq i64 %t8977, 0
  br i1 %t8978, label %intern2594, label %interned2595
intern2594:
  %t8979 = call i64 @rt_intern(ptr @.str.sym.691)
  store i64 %t8979, ptr @.sym.slot.692
  br label %interned2595
interned2595:
  %t8980 = phi i64 [ %t8977, %merge2593 ], [ %t8979, %intern2594 ]
  %t8981 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8981)
  %t8982 = call fastcc i64 @"scheme.base:code:%binary-input-arg"(i64 %t8981, i64 2, i64 %t8976, i64 %t8980, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8983 = load i64, ptr @.sym.slot.692
  %t8984 = icmp eq i64 %t8983, 0
  br i1 %t8984, label %intern2596, label %interned2597
intern2596:
  %t8985 = call i64 @rt_intern(ptr @.str.sym.691)
  store i64 %t8985, ptr @.sym.slot.692
  br label %interned2597
interned2597:
  %t8986 = phi i64 [ %t8983, %interned2595 ], [ %t8985, %intern2596 ]
  %t8987 = load i64, ptr @"scheme.base:%byte-range"
  call void @rt_check_callable(i64 %t8987)
  %t8988 = call fastcc i64 @"scheme.base:code:%byte-range"(i64 %t8987, i64 3, i64 %t8986, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8989 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8989)
  %t8990 = call fastcc i64 @"scheme.base:code:%byte-at-eof?"(i64 %t8989, i64 1, i64 %t8982, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8991 = icmp ne i64 %t8990, 1
  br i1 %t8991, label %then2598, label %else2599
then2598:
  %t8992 = call i64 @rt_car(i64 %t8988)
  %t8993 = call i64 @rt_cdr(i64 %t8988)
  %t8994 = or i64 %t8992, %t8993
  %t8995 = and i64 %t8994, 7
  %t8996 = icmp eq i64 %t8995, 0
  br i1 %t8996, label %fixfast2601, label %fixslow2602
fixfast2601:
  %t8997 = icmp slt i64 %t8992, %t8993
  %t8998 = select i1 %t8997, i64 257, i64 1
  br label %fixmerge2603
fixslow2602:
  %t8999 = call i64 @rt_lt(i64 %t8992, i64 %t8993)
  br label %fixmerge2603
fixmerge2603:
  %t9000 = phi i64 [ %t8998, %fixfast2601 ], [ %t8999, %fixslow2602 ]
  br label %merge2600
else2599:
  br label %merge2600
merge2600:
  %t9001 = phi i64 [ %t9000, %fixmerge2603 ], [ 1, %else2599 ]
  %t9002 = icmp ne i64 %t9001, 1
  br i1 %t9002, label %then2604, label %else2605
then2604:
  %t9003 = call i64 @rt_eof_object()
  ret i64 %t9003
else2605:
  %t9004 = call i64 @rt_record_ref(i64 %t8982, i64 24)
  %t9005 = call i64 @rt_cdr(i64 %t8988)
  %t9006 = call i64 @rt_car(i64 %t8988)
  %t9007 = or i64 %t9005, %t9006
  %t9008 = and i64 %t9007, 7
  %t9009 = icmp eq i64 %t9008, 0
  br i1 %t9009, label %fixfast2606, label %fixslow2607
fixfast2606:
  %t9010 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t9005, i64 %t9006)
  %t9011 = extractvalue {i64, i1} %t9010, 0
  %t9012 = extractvalue {i64, i1} %t9010, 1
  br i1 %t9012, label %fixslow2607, label %fixmerge2608
fixslow2607:
  %t9013 = call i64 @rt_sub(i64 %t9005, i64 %t9006)
  br label %fixmerge2608
fixmerge2608:
  %t9014 = phi i64 [ %t9011, %fixfast2606 ], [ %t9013, %fixslow2607 ]
  %t9015 = or i64 %t9004, %t9014
  %t9016 = and i64 %t9015, 7
  %t9017 = icmp eq i64 %t9016, 0
  br i1 %t9017, label %fixfast2609, label %fixslow2610
fixfast2609:
  %t9018 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9004, i64 %t9014)
  %t9019 = extractvalue {i64, i1} %t9018, 0
  %t9020 = extractvalue {i64, i1} %t9018, 1
  br i1 %t9020, label %fixslow2610, label %fixmerge2611
fixslow2610:
  %t9021 = call i64 @rt_add(i64 %t9004, i64 %t9014)
  br label %fixmerge2611
fixmerge2611:
  %t9022 = phi i64 [ %t9019, %fixfast2609 ], [ %t9021, %fixslow2610 ]
  %t9023 = or i64 %t9022, 8
  %t9024 = and i64 %t9023, 7
  %t9025 = icmp eq i64 %t9024, 0
  br i1 %t9025, label %fixfast2612, label %fixslow2613
fixfast2612:
  %t9026 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t9022, i64 8)
  %t9027 = extractvalue {i64, i1} %t9026, 0
  %t9028 = extractvalue {i64, i1} %t9026, 1
  br i1 %t9028, label %fixslow2613, label %fixmerge2614
fixslow2613:
  %t9029 = call i64 @rt_sub(i64 %t9022, i64 8)
  br label %fixmerge2614
fixmerge2614:
  %t9030 = phi i64 [ %t9027, %fixfast2612 ], [ %t9029, %fixslow2613 ]
  %t9031 = load i64, ptr @"scheme.base:%byte-has?"
  call void @rt_check_callable(i64 %t9031)
  %t9032 = call fastcc i64 @"scheme.base:code:%byte-has?"(i64 %t9031, i64 2, i64 %t8982, i64 %t9030, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9033 = call i64 @rt_record_ref(i64 %t8982, i64 16)
  %t9034 = call i64 @rt_bytevector_length(i64 %t9033)
  %t9035 = or i64 %t9034, %t9004
  %t9036 = and i64 %t9035, 7
  %t9037 = icmp eq i64 %t9036, 0
  br i1 %t9037, label %fixfast2615, label %fixslow2616
fixfast2615:
  %t9038 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t9034, i64 %t9004)
  %t9039 = extractvalue {i64, i1} %t9038, 0
  %t9040 = extractvalue {i64, i1} %t9038, 1
  br i1 %t9040, label %fixslow2616, label %fixmerge2617
fixslow2616:
  %t9041 = call i64 @rt_sub(i64 %t9034, i64 %t9004)
  br label %fixmerge2617
fixmerge2617:
  %t9042 = phi i64 [ %t9039, %fixfast2615 ], [ %t9041, %fixslow2616 ]
  %t9043 = load i64, ptr @"scheme.base:min"
  call void @rt_check_callable(i64 %t9043)
  %t9044 = and i64 %t9043, -8
  %t9045 = inttoptr i64 %t9044 to ptr
  %t9046 = load i64, ptr %t9045
  %t9047 = inttoptr i64 %t9046 to ptr
  %t9048 = call fastcc i64%t9047(i64 %t9043, i64 2, i64 %t9014, i64 %t9042, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9049 = call i64 @rt_car(i64 %t8988)
  %t9050 = or i64 %t9004, %t9048
  %t9051 = and i64 %t9050, 7
  %t9052 = icmp eq i64 %t9051, 0
  br i1 %t9052, label %fixfast2618, label %fixslow2619
fixfast2618:
  %t9053 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9004, i64 %t9048)
  %t9054 = extractvalue {i64, i1} %t9053, 0
  %t9055 = extractvalue {i64, i1} %t9053, 1
  br i1 %t9055, label %fixslow2619, label %fixmerge2620
fixslow2619:
  %t9056 = call i64 @rt_add(i64 %t9004, i64 %t9048)
  br label %fixmerge2620
fixmerge2620:
  %t9057 = phi i64 [ %t9054, %fixfast2618 ], [ %t9056, %fixslow2619 ]
  %t9058 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t9058)
  %t9059 = and i64 %t9058, -8
  %t9060 = inttoptr i64 %t9059 to ptr
  %t9061 = load i64, ptr %t9060
  %t9062 = inttoptr i64 %t9061 to ptr
  %t9063 = call fastcc i64%t9062(i64 %t9058, i64 5, i64 %a0, i64 %t9049, i64 %t9033, i64 %t9004, i64 %t9057, i64 0, i64 0, i64 0, ptr null)
  %t9064 = or i64 %t9004, %t9048
  %t9065 = and i64 %t9064, 7
  %t9066 = icmp eq i64 %t9065, 0
  br i1 %t9066, label %fixfast2621, label %fixslow2622
fixfast2621:
  %t9067 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9004, i64 %t9048)
  %t9068 = extractvalue {i64, i1} %t9067, 0
  %t9069 = extractvalue {i64, i1} %t9067, 1
  br i1 %t9069, label %fixslow2622, label %fixmerge2623
fixslow2622:
  %t9070 = call i64 @rt_add(i64 %t9004, i64 %t9048)
  br label %fixmerge2623
fixmerge2623:
  %t9071 = phi i64 [ %t9068, %fixfast2621 ], [ %t9070, %fixslow2622 ]
  %t9072 = call i64 @rt_record_set(i64 %t8982, i64 24, i64 %t9071)
  ret i64 %t9048
}

define fastcc i64 @"scheme.base:code:%byte-reserve!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9076 = icmp eq i64 %argc, 2
  br i1 %t9076, label %argok2625, label %arityerr2624
arityerr2624:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.694)
  unreachable
argok2625:
  %t9077 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t9078 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t9079 = or i64 %t9078, %a1
  %t9080 = and i64 %t9079, 7
  %t9081 = icmp eq i64 %t9080, 0
  br i1 %t9081, label %fixfast2626, label %fixslow2627
fixfast2626:
  %t9082 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9078, i64 %a1)
  %t9083 = extractvalue {i64, i1} %t9082, 0
  %t9084 = extractvalue {i64, i1} %t9082, 1
  br i1 %t9084, label %fixslow2627, label %fixmerge2628
fixslow2627:
  %t9085 = call i64 @rt_add(i64 %t9078, i64 %a1)
  br label %fixmerge2628
fixmerge2628:
  %t9086 = phi i64 [ %t9083, %fixfast2626 ], [ %t9085, %fixslow2627 ]
  %t9087 = call i64 @rt_bytevector_length(i64 %t9077)
  %t9088 = or i64 %t9087, %t9086
  %t9089 = and i64 %t9088, 7
  %t9090 = icmp eq i64 %t9089, 0
  br i1 %t9090, label %fixfast2629, label %fixslow2630
fixfast2629:
  %t9091 = icmp slt i64 %t9087, %t9086
  %t9092 = select i1 %t9091, i64 257, i64 1
  br label %fixmerge2631
fixslow2630:
  %t9093 = call i64 @rt_lt(i64 %t9087, i64 %t9086)
  br label %fixmerge2631
fixmerge2631:
  %t9094 = phi i64 [ %t9092, %fixfast2629 ], [ %t9093, %fixslow2630 ]
  %t9095 = icmp ne i64 %t9094, 1
  br i1 %t9095, label %then2632, label %else2633
then2632:
  %t9096 = call i64 @rt_bytevector_length(i64 %t9077)
  %t9097 = or i64 16, %t9096
  %t9098 = and i64 %t9097, 7
  %t9099 = icmp eq i64 %t9098, 0
  br i1 %t9099, label %fixfast2634, label %fixslow2635
fixfast2634:
  %t9100 = ashr i64 16, 3
  %t9101 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t9100, i64 %t9096)
  %t9102 = extractvalue {i64, i1} %t9101, 0
  %t9103 = extractvalue {i64, i1} %t9101, 1
  br i1 %t9103, label %fixslow2635, label %fixmerge2636
fixslow2635:
  %t9104 = call i64 @rt_mul(i64 16, i64 %t9096)
  br label %fixmerge2636
fixmerge2636:
  %t9105 = phi i64 [ %t9102, %fixfast2634 ], [ %t9104, %fixslow2635 ]
  %t9106 = load i64, ptr @"scheme.base:max"
  call void @rt_check_callable(i64 %t9106)
  %t9107 = and i64 %t9106, -8
  %t9108 = inttoptr i64 %t9107 to ptr
  %t9109 = load i64, ptr %t9108
  %t9110 = inttoptr i64 %t9109 to ptr
  %t9111 = call fastcc i64%t9110(i64 %t9106, i64 2, i64 %t9086, i64 %t9105, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9112 = call i64 @rt_make_bytevector(i64 %t9111, i64 0)
  %t9113 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t9113)
  %t9114 = and i64 %t9113, -8
  %t9115 = inttoptr i64 %t9114 to ptr
  %t9116 = load i64, ptr %t9115
  %t9117 = inttoptr i64 %t9116 to ptr
  %t9118 = call fastcc i64%t9117(i64 %t9113, i64 5, i64 %t9112, i64 0, i64 %t9077, i64 0, i64 %t9078, i64 0, i64 0, i64 0, ptr null)
  %t9119 = call i64 @rt_record_set(i64 %a0, i64 16, i64 %t9112)
  ret i64 %t9119
else2633:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:%binary-file-handle"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9123 = icmp eq i64 %argc, 1
  br i1 %t9123, label %argok2638, label %arityerr2637
arityerr2637:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.696)
  unreachable
argok2638:
  %t9124 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t9125 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t9125)
  %t9126 = call fastcc i64 @"scheme.base:code:exact-integer?"(i64 %t9125, i64 1, i64 %t9124, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9127 = icmp ne i64 %t9126, 1
  br i1 %t9127, label %then2639, label %else2640
then2639:
  ret i64 %t9124
else2640:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:write-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9131 = icmp sge i64 %argc, 1
  br i1 %t9131, label %argok2642, label %arityerr2641
arityerr2641:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.698)
  unreachable
argok2642:
  %t9132 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9132
  %t9133 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9133
  %t9134 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9134
  %t9135 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9135
  %t9136 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9136
  %t9137 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9137
  %t9138 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9138
  %t9139 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9139
  %t9140 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t9141 = load i64, ptr @.sym.slot.700
  %t9142 = icmp eq i64 %t9141, 0
  br i1 %t9142, label %intern2643, label %interned2644
intern2643:
  %t9143 = call i64 @rt_intern(ptr @.str.sym.699)
  store i64 %t9143, ptr @.sym.slot.700
  br label %interned2644
interned2644:
  %t9144 = phi i64 [ %t9141, %argok2642 ], [ %t9143, %intern2643 ]
  %t9145 = load i64, ptr @"scheme.base:%binary-output-arg"
  call void @rt_check_callable(i64 %t9145)
  %t9146 = call fastcc i64 @"scheme.base:code:%binary-output-arg"(i64 %t9145, i64 2, i64 %t9140, i64 %t9144, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9147 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t9147)
  %t9148 = call fastcc i64 @"scheme.base:code:exact-integer?"(i64 %t9147, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9149 = icmp ne i64 %t9148, 1
  br i1 %t9149, label %then2645, label %else2646
then2645:
  %t9150 = or i64 0, %a0
  %t9151 = and i64 %t9150, 7
  %t9152 = icmp eq i64 %t9151, 0
  br i1 %t9152, label %fixfast2648, label %fixslow2649
fixfast2648:
  %t9153 = icmp slt i64 0, %a0
  %t9154 = select i1 %t9153, i64 257, i64 1
  br label %fixmerge2650
fixslow2649:
  %t9155 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge2650
fixmerge2650:
  %t9156 = phi i64 [ %t9154, %fixfast2648 ], [ %t9155, %fixslow2649 ]
  %t9157 = icmp ne i64 %t9156, 1
  br i1 %t9157, label %then2651, label %else2652
then2651:
  br label %merge2653
else2652:
  %t9158 = or i64 0, %a0
  %t9159 = and i64 %t9158, 7
  %t9160 = icmp eq i64 %t9159, 0
  br i1 %t9160, label %fixfast2654, label %fixslow2655
fixfast2654:
  %t9161 = icmp eq i64 0, %a0
  %t9162 = select i1 %t9161, i64 257, i64 1
  br label %fixmerge2656
fixslow2655:
  %t9163 = call i64 @rt_num_eq(i64 0, i64 %a0)
  br label %fixmerge2656
fixmerge2656:
  %t9164 = phi i64 [ %t9162, %fixfast2654 ], [ %t9163, %fixslow2655 ]
  br label %merge2653
merge2653:
  %t9165 = phi i64 [ 257, %then2651 ], [ %t9164, %fixmerge2656 ]
  %t9166 = icmp ne i64 %t9165, 1
  br i1 %t9166, label %then2657, label %else2658
then2657:
  %t9167 = or i64 %a0, 2040
  %t9168 = and i64 %t9167, 7
  %t9169 = icmp eq i64 %t9168, 0
  br i1 %t9169, label %fixfast2660, label %fixslow2661
fixfast2660:
  %t9170 = icmp slt i64 %a0, 2040
  %t9171 = select i1 %t9170, i64 257, i64 1
  br label %fixmerge2662
fixslow2661:
  %t9172 = call i64 @rt_lt(i64 %a0, i64 2040)
  br label %fixmerge2662
fixmerge2662:
  %t9173 = phi i64 [ %t9171, %fixfast2660 ], [ %t9172, %fixslow2661 ]
  %t9174 = icmp ne i64 %t9173, 1
  br i1 %t9174, label %then2663, label %else2664
then2663:
  br label %merge2665
else2664:
  %t9175 = or i64 %a0, 2040
  %t9176 = and i64 %t9175, 7
  %t9177 = icmp eq i64 %t9176, 0
  br i1 %t9177, label %fixfast2666, label %fixslow2667
fixfast2666:
  %t9178 = icmp eq i64 %a0, 2040
  %t9179 = select i1 %t9178, i64 257, i64 1
  br label %fixmerge2668
fixslow2667:
  %t9180 = call i64 @rt_num_eq(i64 %a0, i64 2040)
  br label %fixmerge2668
fixmerge2668:
  %t9181 = phi i64 [ %t9179, %fixfast2666 ], [ %t9180, %fixslow2667 ]
  br label %merge2665
merge2665:
  %t9182 = phi i64 [ 257, %then2663 ], [ %t9181, %fixmerge2668 ]
  br label %merge2659
else2658:
  br label %merge2659
merge2659:
  %t9183 = phi i64 [ %t9182, %merge2665 ], [ 1, %else2658 ]
  br label %merge2647
else2646:
  br label %merge2647
merge2647:
  %t9184 = phi i64 [ %t9183, %merge2659 ], [ 1, %else2646 ]
  %t9185 = call i64 @rt_not(i64 %t9184)
  %t9186 = icmp ne i64 %t9185, 1
  br i1 %t9186, label %then2669, label %else2670
then2669:
  %t9187 = load i64, ptr @.sym.slot.700
  %t9188 = icmp eq i64 %t9187, 0
  br i1 %t9188, label %intern2672, label %interned2673
intern2672:
  %t9189 = call i64 @rt_intern(ptr @.str.sym.699)
  store i64 %t9189, ptr @.sym.slot.700
  br label %interned2673
interned2673:
  %t9190 = phi i64 [ %t9187, %then2669 ], [ %t9189, %intern2672 ]
  %t9191 = ptrtoint ptr @.str.obj.702 to i64
  %t9192 = or i64 %t9191, 7
  %t9193 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9193)
  %t9194 = and i64 %t9193, -8
  %t9195 = inttoptr i64 %t9194 to ptr
  %t9196 = load i64, ptr %t9195
  %t9197 = inttoptr i64 %t9196 to ptr
  %t9198 = call fastcc i64%t9197(i64 %t9193, i64 3, i64 %t9190, i64 %t9192, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2671
else2670:
  br label %merge2671
merge2671:
  %t9199 = phi i64 [ %t9198, %interned2673 ], [ 17, %else2670 ]
  %t9200 = load i64, ptr @"scheme.base:%binary-file-handle"
  call void @rt_check_callable(i64 %t9200)
  %t9201 = call fastcc i64 @"scheme.base:code:%binary-file-handle"(i64 %t9200, i64 1, i64 %t9146, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9202 = icmp ne i64 %t9201, 1
  br i1 %t9202, label %then2674, label %else2675
then2674:
  %t9203 = call i64 @rt_port_write_u8(i64 %t9201, i64 %a0)
  %t9204 = call i64 @rt_not(i64 %t9203)
  %t9205 = icmp ne i64 %t9204, 1
  br i1 %t9205, label %then2676, label %else2677
then2676:
  %t9206 = load i64, ptr @.sym.slot.263
  %t9207 = icmp eq i64 %t9206, 0
  br i1 %t9207, label %intern2678, label %interned2679
intern2678:
  %t9208 = call i64 @rt_intern(ptr @.str.sym.262)
  store i64 %t9208, ptr @.sym.slot.263
  br label %interned2679
interned2679:
  %t9209 = phi i64 [ %t9206, %then2676 ], [ %t9208, %intern2678 ]
  %t9210 = load i64, ptr @.sym.slot.700
  %t9211 = icmp eq i64 %t9210, 0
  br i1 %t9211, label %intern2680, label %interned2681
intern2680:
  %t9212 = call i64 @rt_intern(ptr @.str.sym.699)
  store i64 %t9212, ptr @.sym.slot.700
  br label %interned2681
interned2681:
  %t9213 = phi i64 [ %t9210, %interned2679 ], [ %t9212, %intern2680 ]
  %t9214 = ptrtoint ptr @.str.obj.704 to i64
  %t9215 = or i64 %t9214, 7
  %t9216 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t9216)
  %t9217 = and i64 %t9216, -8
  %t9218 = inttoptr i64 %t9217 to ptr
  %t9219 = load i64, ptr %t9218
  %t9220 = inttoptr i64 %t9219 to ptr
  %t9221 = call fastcc i64%t9220(i64 %t9216, i64 2, i64 %t9215, i64 %t9146, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9222 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t9222)
  %t9223 = musttail call fastcc i64 @"scheme.base:code:%raise-kinded"(i64 %t9222, i64 3, i64 %t9209, i64 %t9213, i64 %t9221, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9223
else2677:
  ret i64 17
else2675:
  %t9224 = load i64, ptr @"scheme.base:%byte-reserve!"
  call void @rt_check_callable(i64 %t9224)
  %t9225 = call fastcc i64 @"scheme.base:code:%byte-reserve!"(i64 %t9224, i64 2, i64 %t9146, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9226 = call i64 @rt_record_ref(i64 %t9146, i64 16)
  %t9227 = call i64 @rt_record_ref(i64 %t9146, i64 24)
  %t9228 = call i64 @rt_bytevector_u8_set(i64 %t9226, i64 %t9227, i64 %a0)
  %t9229 = call i64 @rt_record_ref(i64 %t9146, i64 24)
  %t9230 = or i64 %t9229, 8
  %t9231 = and i64 %t9230, 7
  %t9232 = icmp eq i64 %t9231, 0
  br i1 %t9232, label %fixfast2682, label %fixslow2683
fixfast2682:
  %t9233 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9229, i64 8)
  %t9234 = extractvalue {i64, i1} %t9233, 0
  %t9235 = extractvalue {i64, i1} %t9233, 1
  br i1 %t9235, label %fixslow2683, label %fixmerge2684
fixslow2683:
  %t9236 = call i64 @rt_add(i64 %t9229, i64 8)
  br label %fixmerge2684
fixmerge2684:
  %t9237 = phi i64 [ %t9234, %fixfast2682 ], [ %t9236, %fixslow2683 ]
  %t9238 = call i64 @rt_record_set(i64 %t9146, i64 24, i64 %t9237)
  ret i64 %t9238
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cwrite-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9239 = load i64, ptr @.sym.slot.700
  %t9240 = icmp eq i64 %t9239, 0
  br i1 %t9240, label %intern2685, label %interned2686
intern2685:
  %t9241 = call i64 @rt_intern(ptr @.str.sym.699)
  store i64 %t9241, ptr @.sym.slot.700
  br label %interned2686
interned2686:
  %t9242 = phi i64 [ %t9239, %entry ], [ %t9241, %intern2685 ]
  %t9243 = load i64, ptr @"scheme.base:%binary-output-arg"
  call void @rt_check_callable(i64 %t9243)
  %t9244 = call fastcc i64 @"scheme.base:code:%binary-output-arg"(i64 %t9243, i64 2, i64 2, i64 %t9242, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9245 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t9245)
  %t9246 = call fastcc i64 @"scheme.base:code:exact-integer?"(i64 %t9245, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9247 = icmp ne i64 %t9246, 1
  br i1 %t9247, label %then2687, label %else2688
then2687:
  %t9248 = or i64 0, %a0
  %t9249 = and i64 %t9248, 7
  %t9250 = icmp eq i64 %t9249, 0
  br i1 %t9250, label %fixfast2690, label %fixslow2691
fixfast2690:
  %t9251 = icmp slt i64 0, %a0
  %t9252 = select i1 %t9251, i64 257, i64 1
  br label %fixmerge2692
fixslow2691:
  %t9253 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge2692
fixmerge2692:
  %t9254 = phi i64 [ %t9252, %fixfast2690 ], [ %t9253, %fixslow2691 ]
  %t9255 = icmp ne i64 %t9254, 1
  br i1 %t9255, label %then2693, label %else2694
then2693:
  br label %merge2695
else2694:
  %t9256 = or i64 0, %a0
  %t9257 = and i64 %t9256, 7
  %t9258 = icmp eq i64 %t9257, 0
  br i1 %t9258, label %fixfast2696, label %fixslow2697
fixfast2696:
  %t9259 = icmp eq i64 0, %a0
  %t9260 = select i1 %t9259, i64 257, i64 1
  br label %fixmerge2698
fixslow2697:
  %t9261 = call i64 @rt_num_eq(i64 0, i64 %a0)
  br label %fixmerge2698
fixmerge2698:
  %t9262 = phi i64 [ %t9260, %fixfast2696 ], [ %t9261, %fixslow2697 ]
  br label %merge2695
merge2695:
  %t9263 = phi i64 [ 257, %then2693 ], [ %t9262, %fixmerge2698 ]
  %t9264 = icmp ne i64 %t9263, 1
  br i1 %t9264, label %then2699, label %else2700
then2699:
  %t9265 = or i64 %a0, 2040
  %t9266 = and i64 %t9265, 7
  %t9267 = icmp eq i64 %t9266, 0
  br i1 %t9267, label %fixfast2702, label %fixslow2703
fixfast2702:
  %t9268 = icmp slt i64 %a0, 2040
  %t9269 = select i1 %t9268, i64 257, i64 1
  br label %fixmerge2704
fixslow2703:
  %t9270 = call i64 @rt_lt(i64 %a0, i64 2040)
  br label %fixmerge2704
fixmerge2704:
  %t9271 = phi i64 [ %t9269, %fixfast2702 ], [ %t9270, %fixslow2703 ]
  %t9272 = icmp ne i64 %t9271, 1
  br i1 %t9272, label %then2705, label %else2706
then2705:
  br label %merge2707
else2706:
  %t9273 = or i64 %a0, 2040
  %t9274 = and i64 %t9273, 7
  %t9275 = icmp eq i64 %t9274, 0
  br i1 %t9275, label %fixfast2708, label %fixslow2709
fixfast2708:
  %t9276 = icmp eq i64 %a0, 2040
  %t9277 = select i1 %t9276, i64 257, i64 1
  br label %fixmerge2710
fixslow2709:
  %t9278 = call i64 @rt_num_eq(i64 %a0, i64 2040)
  br label %fixmerge2710
fixmerge2710:
  %t9279 = phi i64 [ %t9277, %fixfast2708 ], [ %t9278, %fixslow2709 ]
  br label %merge2707
merge2707:
  %t9280 = phi i64 [ 257, %then2705 ], [ %t9279, %fixmerge2710 ]
  br label %merge2701
else2700:
  br label %merge2701
merge2701:
  %t9281 = phi i64 [ %t9280, %merge2707 ], [ 1, %else2700 ]
  br label %merge2689
else2688:
  br label %merge2689
merge2689:
  %t9282 = phi i64 [ %t9281, %merge2701 ], [ 1, %else2688 ]
  %t9283 = call i64 @rt_not(i64 %t9282)
  %t9284 = icmp ne i64 %t9283, 1
  br i1 %t9284, label %then2711, label %else2712
then2711:
  %t9285 = load i64, ptr @.sym.slot.700
  %t9286 = icmp eq i64 %t9285, 0
  br i1 %t9286, label %intern2714, label %interned2715
intern2714:
  %t9287 = call i64 @rt_intern(ptr @.str.sym.699)
  store i64 %t9287, ptr @.sym.slot.700
  br label %interned2715
interned2715:
  %t9288 = phi i64 [ %t9285, %then2711 ], [ %t9287, %intern2714 ]
  %t9289 = ptrtoint ptr @.str.obj.702 to i64
  %t9290 = or i64 %t9289, 7
  %t9291 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9291)
  %t9292 = and i64 %t9291, -8
  %t9293 = inttoptr i64 %t9292 to ptr
  %t9294 = load i64, ptr %t9293
  %t9295 = inttoptr i64 %t9294 to ptr
  %t9296 = call fastcc i64%t9295(i64 %t9291, i64 3, i64 %t9288, i64 %t9290, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2713
else2712:
  br label %merge2713
merge2713:
  %t9297 = phi i64 [ %t9296, %interned2715 ], [ 17, %else2712 ]
  %t9298 = load i64, ptr @"scheme.base:%binary-file-handle"
  call void @rt_check_callable(i64 %t9298)
  %t9299 = call fastcc i64 @"scheme.base:code:%binary-file-handle"(i64 %t9298, i64 1, i64 %t9244, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9300 = icmp ne i64 %t9299, 1
  br i1 %t9300, label %then2716, label %else2717
then2716:
  %t9301 = call i64 @rt_port_write_u8(i64 %t9299, i64 %a0)
  %t9302 = call i64 @rt_not(i64 %t9301)
  %t9303 = icmp ne i64 %t9302, 1
  br i1 %t9303, label %then2718, label %else2719
then2718:
  %t9304 = load i64, ptr @.sym.slot.263
  %t9305 = icmp eq i64 %t9304, 0
  br i1 %t9305, label %intern2720, label %interned2721
intern2720:
  %t9306 = call i64 @rt_intern(ptr @.str.sym.262)
  store i64 %t9306, ptr @.sym.slot.263
  br label %interned2721
interned2721:
  %t9307 = phi i64 [ %t9304, %then2718 ], [ %t9306, %intern2720 ]
  %t9308 = load i64, ptr @.sym.slot.700
  %t9309 = icmp eq i64 %t9308, 0
  br i1 %t9309, label %intern2722, label %interned2723
intern2722:
  %t9310 = call i64 @rt_intern(ptr @.str.sym.699)
  store i64 %t9310, ptr @.sym.slot.700
  br label %interned2723
interned2723:
  %t9311 = phi i64 [ %t9308, %interned2721 ], [ %t9310, %intern2722 ]
  %t9312 = ptrtoint ptr @.str.obj.704 to i64
  %t9313 = or i64 %t9312, 7
  %t9314 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t9314)
  %t9315 = and i64 %t9314, -8
  %t9316 = inttoptr i64 %t9315 to ptr
  %t9317 = load i64, ptr %t9316
  %t9318 = inttoptr i64 %t9317 to ptr
  %t9319 = call fastcc i64%t9318(i64 %t9314, i64 2, i64 %t9313, i64 %t9244, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9320 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t9320)
  %t9321 = musttail call fastcc i64 @"scheme.base:code:%raise-kinded"(i64 %t9320, i64 3, i64 %t9307, i64 %t9311, i64 %t9319, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9321
else2719:
  ret i64 17
else2717:
  %t9322 = load i64, ptr @"scheme.base:%byte-reserve!"
  call void @rt_check_callable(i64 %t9322)
  %t9323 = call fastcc i64 @"scheme.base:code:%byte-reserve!"(i64 %t9322, i64 2, i64 %t9244, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9324 = call i64 @rt_record_ref(i64 %t9244, i64 16)
  %t9325 = call i64 @rt_record_ref(i64 %t9244, i64 24)
  %t9326 = call i64 @rt_bytevector_u8_set(i64 %t9324, i64 %t9325, i64 %a0)
  %t9327 = call i64 @rt_record_ref(i64 %t9244, i64 24)
  %t9328 = or i64 %t9327, 8
  %t9329 = and i64 %t9328, 7
  %t9330 = icmp eq i64 %t9329, 0
  br i1 %t9330, label %fixfast2724, label %fixslow2725
fixfast2724:
  %t9331 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9327, i64 8)
  %t9332 = extractvalue {i64, i1} %t9331, 0
  %t9333 = extractvalue {i64, i1} %t9331, 1
  br i1 %t9333, label %fixslow2725, label %fixmerge2726
fixslow2725:
  %t9334 = call i64 @rt_add(i64 %t9327, i64 8)
  br label %fixmerge2726
fixmerge2726:
  %t9335 = phi i64 [ %t9332, %fixfast2724 ], [ %t9334, %fixslow2725 ]
  %t9336 = call i64 @rt_record_set(i64 %t9244, i64 24, i64 %t9335)
  ret i64 %t9336
}

define fastcc i64 @"scheme.base:code:write-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9340 = icmp sge i64 %argc, 1
  br i1 %t9340, label %argok2728, label %arityerr2727
arityerr2727:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.706)
  unreachable
argok2728:
  %t9341 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9341
  %t9342 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9342
  %t9343 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9343
  %t9344 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9344
  %t9345 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9345
  %t9346 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9346
  %t9347 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9347
  %t9348 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9348
  %t9349 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t9350 = call i64 @rt_pair_p(i64 %t9349)
  %t9351 = icmp ne i64 %t9350, 1
  br i1 %t9351, label %then2729, label %else2730
then2729:
  %t9352 = call i64 @rt_car(i64 %t9349)
  %t9353 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t9353)
  %t9354 = and i64 %t9353, -8
  %t9355 = inttoptr i64 %t9354 to ptr
  %t9356 = load i64, ptr %t9355
  %t9357 = inttoptr i64 %t9356 to ptr
  %t9358 = call fastcc i64%t9357(i64 %t9353, i64 1, i64 %t9352, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2731
else2730:
  br label %merge2731
merge2731:
  %t9359 = phi i64 [ %t9358, %then2729 ], [ 2, %else2730 ]
  %t9360 = load i64, ptr @.sym.slot.708
  %t9361 = icmp eq i64 %t9360, 0
  br i1 %t9361, label %intern2732, label %interned2733
intern2732:
  %t9362 = call i64 @rt_intern(ptr @.str.sym.707)
  store i64 %t9362, ptr @.sym.slot.708
  br label %interned2733
interned2733:
  %t9363 = phi i64 [ %t9360, %merge2731 ], [ %t9362, %intern2732 ]
  %t9364 = load i64, ptr @"scheme.base:%binary-output-arg"
  call void @rt_check_callable(i64 %t9364)
  %t9365 = call fastcc i64 @"scheme.base:code:%binary-output-arg"(i64 %t9364, i64 2, i64 %t9359, i64 %t9363, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9366 = load i64, ptr @.sym.slot.708
  %t9367 = icmp eq i64 %t9366, 0
  br i1 %t9367, label %intern2734, label %interned2735
intern2734:
  %t9368 = call i64 @rt_intern(ptr @.str.sym.707)
  store i64 %t9368, ptr @.sym.slot.708
  br label %interned2735
interned2735:
  %t9369 = phi i64 [ %t9366, %interned2733 ], [ %t9368, %intern2734 ]
  %t9370 = load i64, ptr @"scheme.base:%byte-range"
  call void @rt_check_callable(i64 %t9370)
  %t9371 = call fastcc i64 @"scheme.base:code:%byte-range"(i64 %t9370, i64 3, i64 %t9369, i64 %a0, i64 %t9349, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9372 = load i64, ptr @"scheme.base:%binary-file-handle"
  call void @rt_check_callable(i64 %t9372)
  %t9373 = call fastcc i64 @"scheme.base:code:%binary-file-handle"(i64 %t9372, i64 1, i64 %t9365, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9374 = icmp ne i64 %t9373, 1
  br i1 %t9374, label %then2736, label %else2737
then2736:
  %t9375 = call i64 @rt_car(i64 %t9371)
  %t9376 = call i64 @rt_cdr(i64 %t9371)
  %t9377 = call i64 @rt_port_write_bytes(i64 %t9373, i64 %a0, i64 %t9375, i64 %t9376)
  %t9378 = call i64 @rt_not(i64 %t9377)
  %t9379 = icmp ne i64 %t9378, 1
  br i1 %t9379, label %then2738, label %else2739
then2738:
  %t9380 = load i64, ptr @.sym.slot.263
  %t9381 = icmp eq i64 %t9380, 0
  br i1 %t9381, label %intern2740, label %interned2741
intern2740:
  %t9382 = call i64 @rt_intern(ptr @.str.sym.262)
  store i64 %t9382, ptr @.sym.slot.263
  br label %interned2741
interned2741:
  %t9383 = phi i64 [ %t9380, %then2738 ], [ %t9382, %intern2740 ]
  %t9384 = load i64, ptr @.sym.slot.708
  %t9385 = icmp eq i64 %t9384, 0
  br i1 %t9385, label %intern2742, label %interned2743
intern2742:
  %t9386 = call i64 @rt_intern(ptr @.str.sym.707)
  store i64 %t9386, ptr @.sym.slot.708
  br label %interned2743
interned2743:
  %t9387 = phi i64 [ %t9384, %interned2741 ], [ %t9386, %intern2742 ]
  %t9388 = ptrtoint ptr @.str.obj.704 to i64
  %t9389 = or i64 %t9388, 7
  %t9390 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t9390)
  %t9391 = and i64 %t9390, -8
  %t9392 = inttoptr i64 %t9391 to ptr
  %t9393 = load i64, ptr %t9392
  %t9394 = inttoptr i64 %t9393 to ptr
  %t9395 = call fastcc i64%t9394(i64 %t9390, i64 2, i64 %t9389, i64 %t9365, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9396 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t9396)
  %t9397 = musttail call fastcc i64 @"scheme.base:code:%raise-kinded"(i64 %t9396, i64 3, i64 %t9383, i64 %t9387, i64 %t9395, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9397
else2739:
  ret i64 17
else2737:
  %t9398 = call i64 @rt_cdr(i64 %t9371)
  %t9399 = call i64 @rt_car(i64 %t9371)
  %t9400 = or i64 %t9398, %t9399
  %t9401 = and i64 %t9400, 7
  %t9402 = icmp eq i64 %t9401, 0
  br i1 %t9402, label %fixfast2744, label %fixslow2745
fixfast2744:
  %t9403 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t9398, i64 %t9399)
  %t9404 = extractvalue {i64, i1} %t9403, 0
  %t9405 = extractvalue {i64, i1} %t9403, 1
  br i1 %t9405, label %fixslow2745, label %fixmerge2746
fixslow2745:
  %t9406 = call i64 @rt_sub(i64 %t9398, i64 %t9399)
  br label %fixmerge2746
fixmerge2746:
  %t9407 = phi i64 [ %t9404, %fixfast2744 ], [ %t9406, %fixslow2745 ]
  %t9408 = load i64, ptr @"scheme.base:%byte-reserve!"
  call void @rt_check_callable(i64 %t9408)
  %t9409 = call fastcc i64 @"scheme.base:code:%byte-reserve!"(i64 %t9408, i64 2, i64 %t9365, i64 %t9407, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9410 = call i64 @rt_record_ref(i64 %t9365, i64 16)
  %t9411 = call i64 @rt_record_ref(i64 %t9365, i64 24)
  %t9412 = call i64 @rt_car(i64 %t9371)
  %t9413 = call i64 @rt_cdr(i64 %t9371)
  %t9414 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t9414)
  %t9415 = and i64 %t9414, -8
  %t9416 = inttoptr i64 %t9415 to ptr
  %t9417 = load i64, ptr %t9416
  %t9418 = inttoptr i64 %t9417 to ptr
  %t9419 = call fastcc i64%t9418(i64 %t9414, i64 5, i64 %t9410, i64 %t9411, i64 %a0, i64 %t9412, i64 %t9413, i64 0, i64 0, i64 0, ptr null)
  %t9420 = call i64 @rt_record_ref(i64 %t9365, i64 24)
  %t9421 = or i64 %t9420, %t9407
  %t9422 = and i64 %t9421, 7
  %t9423 = icmp eq i64 %t9422, 0
  br i1 %t9423, label %fixfast2747, label %fixslow2748
fixfast2747:
  %t9424 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9420, i64 %t9407)
  %t9425 = extractvalue {i64, i1} %t9424, 0
  %t9426 = extractvalue {i64, i1} %t9424, 1
  br i1 %t9426, label %fixslow2748, label %fixmerge2749
fixslow2748:
  %t9427 = call i64 @rt_add(i64 %t9420, i64 %t9407)
  br label %fixmerge2749
fixmerge2749:
  %t9428 = phi i64 [ %t9425, %fixfast2747 ], [ %t9427, %fixslow2748 ]
  %t9429 = call i64 @rt_record_set(i64 %t9365, i64 24, i64 %t9428)
  ret i64 %t9429
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cwrite-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9430 = call i64 @rt_pair_p(i64 2)
  %t9431 = icmp ne i64 %t9430, 1
  br i1 %t9431, label %then2750, label %else2751
then2750:
  %t9432 = call i64 @rt_car(i64 2)
  %t9433 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t9433)
  %t9434 = and i64 %t9433, -8
  %t9435 = inttoptr i64 %t9434 to ptr
  %t9436 = load i64, ptr %t9435
  %t9437 = inttoptr i64 %t9436 to ptr
  %t9438 = call fastcc i64%t9437(i64 %t9433, i64 1, i64 %t9432, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2752
else2751:
  br label %merge2752
merge2752:
  %t9439 = phi i64 [ %t9438, %then2750 ], [ 2, %else2751 ]
  %t9440 = load i64, ptr @.sym.slot.708
  %t9441 = icmp eq i64 %t9440, 0
  br i1 %t9441, label %intern2753, label %interned2754
intern2753:
  %t9442 = call i64 @rt_intern(ptr @.str.sym.707)
  store i64 %t9442, ptr @.sym.slot.708
  br label %interned2754
interned2754:
  %t9443 = phi i64 [ %t9440, %merge2752 ], [ %t9442, %intern2753 ]
  %t9444 = load i64, ptr @"scheme.base:%binary-output-arg"
  call void @rt_check_callable(i64 %t9444)
  %t9445 = call fastcc i64 @"scheme.base:code:%binary-output-arg"(i64 %t9444, i64 2, i64 %t9439, i64 %t9443, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9446 = load i64, ptr @.sym.slot.708
  %t9447 = icmp eq i64 %t9446, 0
  br i1 %t9447, label %intern2755, label %interned2756
intern2755:
  %t9448 = call i64 @rt_intern(ptr @.str.sym.707)
  store i64 %t9448, ptr @.sym.slot.708
  br label %interned2756
interned2756:
  %t9449 = phi i64 [ %t9446, %interned2754 ], [ %t9448, %intern2755 ]
  %t9450 = load i64, ptr @"scheme.base:%byte-range"
  call void @rt_check_callable(i64 %t9450)
  %t9451 = call fastcc i64 @"scheme.base:code:%byte-range"(i64 %t9450, i64 3, i64 %t9449, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9452 = load i64, ptr @"scheme.base:%binary-file-handle"
  call void @rt_check_callable(i64 %t9452)
  %t9453 = call fastcc i64 @"scheme.base:code:%binary-file-handle"(i64 %t9452, i64 1, i64 %t9445, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9454 = icmp ne i64 %t9453, 1
  br i1 %t9454, label %then2757, label %else2758
then2757:
  %t9455 = call i64 @rt_car(i64 %t9451)
  %t9456 = call i64 @rt_cdr(i64 %t9451)
  %t9457 = call i64 @rt_port_write_bytes(i64 %t9453, i64 %a0, i64 %t9455, i64 %t9456)
  %t9458 = call i64 @rt_not(i64 %t9457)
  %t9459 = icmp ne i64 %t9458, 1
  br i1 %t9459, label %then2759, label %else2760
then2759:
  %t9460 = load i64, ptr @.sym.slot.263
  %t9461 = icmp eq i64 %t9460, 0
  br i1 %t9461, label %intern2761, label %interned2762
intern2761:
  %t9462 = call i64 @rt_intern(ptr @.str.sym.262)
  store i64 %t9462, ptr @.sym.slot.263
  br label %interned2762
interned2762:
  %t9463 = phi i64 [ %t9460, %then2759 ], [ %t9462, %intern2761 ]
  %t9464 = load i64, ptr @.sym.slot.708
  %t9465 = icmp eq i64 %t9464, 0
  br i1 %t9465, label %intern2763, label %interned2764
intern2763:
  %t9466 = call i64 @rt_intern(ptr @.str.sym.707)
  store i64 %t9466, ptr @.sym.slot.708
  br label %interned2764
interned2764:
  %t9467 = phi i64 [ %t9464, %interned2762 ], [ %t9466, %intern2763 ]
  %t9468 = ptrtoint ptr @.str.obj.704 to i64
  %t9469 = or i64 %t9468, 7
  %t9470 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t9470)
  %t9471 = and i64 %t9470, -8
  %t9472 = inttoptr i64 %t9471 to ptr
  %t9473 = load i64, ptr %t9472
  %t9474 = inttoptr i64 %t9473 to ptr
  %t9475 = call fastcc i64%t9474(i64 %t9470, i64 2, i64 %t9469, i64 %t9445, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9476 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t9476)
  %t9477 = musttail call fastcc i64 @"scheme.base:code:%raise-kinded"(i64 %t9476, i64 3, i64 %t9463, i64 %t9467, i64 %t9475, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9477
else2760:
  ret i64 17
else2758:
  %t9478 = call i64 @rt_cdr(i64 %t9451)
  %t9479 = call i64 @rt_car(i64 %t9451)
  %t9480 = or i64 %t9478, %t9479
  %t9481 = and i64 %t9480, 7
  %t9482 = icmp eq i64 %t9481, 0
  br i1 %t9482, label %fixfast2765, label %fixslow2766
fixfast2765:
  %t9483 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t9478, i64 %t9479)
  %t9484 = extractvalue {i64, i1} %t9483, 0
  %t9485 = extractvalue {i64, i1} %t9483, 1
  br i1 %t9485, label %fixslow2766, label %fixmerge2767
fixslow2766:
  %t9486 = call i64 @rt_sub(i64 %t9478, i64 %t9479)
  br label %fixmerge2767
fixmerge2767:
  %t9487 = phi i64 [ %t9484, %fixfast2765 ], [ %t9486, %fixslow2766 ]
  %t9488 = load i64, ptr @"scheme.base:%byte-reserve!"
  call void @rt_check_callable(i64 %t9488)
  %t9489 = call fastcc i64 @"scheme.base:code:%byte-reserve!"(i64 %t9488, i64 2, i64 %t9445, i64 %t9487, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9490 = call i64 @rt_record_ref(i64 %t9445, i64 16)
  %t9491 = call i64 @rt_record_ref(i64 %t9445, i64 24)
  %t9492 = call i64 @rt_car(i64 %t9451)
  %t9493 = call i64 @rt_cdr(i64 %t9451)
  %t9494 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t9494)
  %t9495 = and i64 %t9494, -8
  %t9496 = inttoptr i64 %t9495 to ptr
  %t9497 = load i64, ptr %t9496
  %t9498 = inttoptr i64 %t9497 to ptr
  %t9499 = call fastcc i64%t9498(i64 %t9494, i64 5, i64 %t9490, i64 %t9491, i64 %a0, i64 %t9492, i64 %t9493, i64 0, i64 0, i64 0, ptr null)
  %t9500 = call i64 @rt_record_ref(i64 %t9445, i64 24)
  %t9501 = or i64 %t9500, %t9487
  %t9502 = and i64 %t9501, 7
  %t9503 = icmp eq i64 %t9502, 0
  br i1 %t9503, label %fixfast2768, label %fixslow2769
fixfast2768:
  %t9504 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9500, i64 %t9487)
  %t9505 = extractvalue {i64, i1} %t9504, 0
  %t9506 = extractvalue {i64, i1} %t9504, 1
  br i1 %t9506, label %fixslow2769, label %fixmerge2770
fixslow2769:
  %t9507 = call i64 @rt_add(i64 %t9500, i64 %t9487)
  br label %fixmerge2770
fixmerge2770:
  %t9508 = phi i64 [ %t9505, %fixfast2768 ], [ %t9507, %fixslow2769 ]
  %t9509 = call i64 @rt_record_set(i64 %t9445, i64 24, i64 %t9508)
  ret i64 %t9509
}

define fastcc i64 @"scheme.base:code:string->utf8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9513 = icmp sge i64 %argc, 1
  br i1 %t9513, label %argok2772, label %arityerr2771
arityerr2771:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.710)
  unreachable
argok2772:
  %t9514 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9514
  %t9515 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9515
  %t9516 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9516
  %t9517 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9517
  %t9518 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9518
  %t9519 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9519
  %t9520 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9520
  %t9521 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9521
  %t9522 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t9523 = call i64 @rt_null_p(i64 %t9522)
  %t9524 = icmp ne i64 %t9523, 1
  br i1 %t9524, label %then2773, label %else2774
then2773:
  br label %merge2775
else2774:
  %t9525 = call i64 @rt_car(i64 %t9522)
  %t9526 = call i64 @rt_cdr(i64 %t9522)
  %t9527 = call i64 @rt_pair_p(i64 %t9526)
  %t9528 = icmp ne i64 %t9527, 1
  br i1 %t9528, label %then2776, label %else2777
then2776:
  %t9529 = load i64, ptr @"scheme.base:cadr"
  call void @rt_check_callable(i64 %t9529)
  %t9530 = call fastcc i64 @"scheme.base:code:cadr"(i64 %t9529, i64 1, i64 %t9522, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2778
else2777:
  %t9531 = call i64 @rt_string_length(i64 %a0)
  br label %merge2778
merge2778:
  %t9532 = phi i64 [ %t9530, %then2776 ], [ %t9531, %else2777 ]
  %t9533 = call i64 @rt_substring(i64 %a0, i64 %t9525, i64 %t9532)
  br label %merge2775
merge2775:
  %t9534 = phi i64 [ %a0, %then2773 ], [ %t9533, %merge2778 ]
  %t9535 = call i64 @rt_string_to_utf8(i64 %t9534)
  ret i64 %t9535
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->utf8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9536 = call i64 @rt_null_p(i64 2)
  %t9537 = icmp ne i64 %t9536, 1
  br i1 %t9537, label %then2779, label %else2780
then2779:
  br label %merge2781
else2780:
  %t9538 = call i64 @rt_car(i64 2)
  %t9539 = call i64 @rt_cdr(i64 2)
  %t9540 = call i64 @rt_pair_p(i64 %t9539)
  %t9541 = icmp ne i64 %t9540, 1
  br i1 %t9541, label %then2782, label %else2783
then2782:
  %t9542 = load i64, ptr @"scheme.base:cadr"
  call void @rt_check_callable(i64 %t9542)
  %t9543 = call fastcc i64 @"scheme.base:code:cadr"(i64 %t9542, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2784
else2783:
  %t9544 = call i64 @rt_string_length(i64 %a0)
  br label %merge2784
merge2784:
  %t9545 = phi i64 [ %t9543, %then2782 ], [ %t9544, %else2783 ]
  %t9546 = call i64 @rt_substring(i64 %a0, i64 %t9538, i64 %t9545)
  br label %merge2781
merge2781:
  %t9547 = phi i64 [ %a0, %then2779 ], [ %t9546, %merge2784 ]
  %t9548 = call i64 @rt_string_to_utf8(i64 %t9547)
  ret i64 %t9548
}

define fastcc i64 @"scheme.base:code:utf8->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9552 = icmp sge i64 %argc, 1
  br i1 %t9552, label %argok2786, label %arityerr2785
arityerr2785:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.712)
  unreachable
argok2786:
  %t9553 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9553
  %t9554 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9554
  %t9555 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9555
  %t9556 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9556
  %t9557 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9557
  %t9558 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9558
  %t9559 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9559
  %t9560 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9560
  %t9561 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t9562 = call i64 @rt_null_p(i64 %t9561)
  %t9563 = icmp ne i64 %t9562, 1
  br i1 %t9563, label %then2787, label %else2788
then2787:
  br label %merge2789
else2788:
  %t9564 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t9564)
  %t9565 = and i64 %t9564, -8
  %t9566 = inttoptr i64 %t9565 to ptr
  %t9567 = load i64, ptr %t9566
  %t9568 = inttoptr i64 %t9567 to ptr
  %t9569 = call ptr @rt_alloc_words(i64 1)
  %t9570 = getelementptr i64, ptr %t9569, i64 0
  store i64 %a0, ptr %t9570
  %t9571 = call i64 @rt_list_length(i64 %t9561)
  %t9572 = add i64 1, %t9571
  %t9573 = call ptr @rt_apply_argv(i64 1, ptr %t9569, i64 %t9561, i64 8)
  %t9585 = getelementptr i64, ptr %t9573, i64 0
  %t9577 = load i64, ptr %t9585
  %t9586 = getelementptr i64, ptr %t9573, i64 1
  %t9578 = load i64, ptr %t9586
  %t9587 = getelementptr i64, ptr %t9573, i64 2
  %t9579 = load i64, ptr %t9587
  %t9588 = getelementptr i64, ptr %t9573, i64 3
  %t9580 = load i64, ptr %t9588
  %t9589 = getelementptr i64, ptr %t9573, i64 4
  %t9581 = load i64, ptr %t9589
  %t9590 = getelementptr i64, ptr %t9573, i64 5
  %t9582 = load i64, ptr %t9590
  %t9591 = getelementptr i64, ptr %t9573, i64 6
  %t9583 = load i64, ptr %t9591
  %t9592 = getelementptr i64, ptr %t9573, i64 7
  %t9584 = load i64, ptr %t9592
  %t9574 = icmp sgt i64 %t9572, 8
  %t9575 = getelementptr i64, ptr %t9573, i64 8
  %t9576 = select i1 %t9574, ptr %t9575, ptr null
  %t9593 = call fastcc i64%t9568(i64 %t9564, i64 %t9572, i64 %t9577, i64 %t9578, i64 %t9579, i64 %t9580, i64 %t9581, i64 %t9582, i64 %t9583, i64 %t9584, ptr %t9576)
  br label %merge2789
merge2789:
  %t9594 = phi i64 [ %a0, %then2787 ], [ %t9593, %else2788 ]
  %t9595 = call i64 @rt_utf8_to_string(i64 %t9594)
  ret i64 %t9595
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cutf8->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9596 = call i64 @rt_null_p(i64 2)
  %t9597 = icmp ne i64 %t9596, 1
  br i1 %t9597, label %then2790, label %else2791
then2790:
  br label %merge2792
else2791:
  %t9598 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t9598)
  %t9599 = and i64 %t9598, -8
  %t9600 = inttoptr i64 %t9599 to ptr
  %t9601 = load i64, ptr %t9600
  %t9602 = inttoptr i64 %t9601 to ptr
  %t9603 = call ptr @rt_alloc_words(i64 1)
  %t9604 = getelementptr i64, ptr %t9603, i64 0
  store i64 %a0, ptr %t9604
  %t9605 = call i64 @rt_list_length(i64 2)
  %t9606 = add i64 1, %t9605
  %t9607 = call ptr @rt_apply_argv(i64 1, ptr %t9603, i64 2, i64 8)
  %t9619 = getelementptr i64, ptr %t9607, i64 0
  %t9611 = load i64, ptr %t9619
  %t9620 = getelementptr i64, ptr %t9607, i64 1
  %t9612 = load i64, ptr %t9620
  %t9621 = getelementptr i64, ptr %t9607, i64 2
  %t9613 = load i64, ptr %t9621
  %t9622 = getelementptr i64, ptr %t9607, i64 3
  %t9614 = load i64, ptr %t9622
  %t9623 = getelementptr i64, ptr %t9607, i64 4
  %t9615 = load i64, ptr %t9623
  %t9624 = getelementptr i64, ptr %t9607, i64 5
  %t9616 = load i64, ptr %t9624
  %t9625 = getelementptr i64, ptr %t9607, i64 6
  %t9617 = load i64, ptr %t9625
  %t9626 = getelementptr i64, ptr %t9607, i64 7
  %t9618 = load i64, ptr %t9626
  %t9608 = icmp sgt i64 %t9606, 8
  %t9609 = getelementptr i64, ptr %t9607, i64 8
  %t9610 = select i1 %t9608, ptr %t9609, ptr null
  %t9627 = call fastcc i64%t9602(i64 %t9598, i64 %t9606, i64 %t9611, i64 %t9612, i64 %t9613, i64 %t9614, i64 %t9615, i64 %t9616, i64 %t9617, i64 %t9618, ptr %t9610)
  br label %merge2792
merge2792:
  %t9628 = phi i64 [ %a0, %then2790 ], [ %t9627, %else2791 ]
  %t9629 = call i64 @rt_utf8_to_string(i64 %t9628)
  ret i64 %t9629
}

define fastcc i64 @"scheme.base:code:current-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9636 = icmp sge i64 %argc, 0
  br i1 %t9636, label %argok2794, label %arityerr2793
arityerr2793:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.714)
  unreachable
argok2794:
  %t9637 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9637
  %t9638 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9638
  %t9639 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9639
  %t9640 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9640
  %t9641 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9641
  %t9642 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9642
  %t9643 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9643
  %t9644 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9644
  %t9645 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t9646 = call i64 @rt_null_p(i64 %t9645)
  %t9647 = icmp ne i64 %t9646, 1
  br i1 %t9647, label %then2795, label %else2796
then2795:
  %t9648 = load i64, ptr @"scheme.base:%stdout-port"
  %t9649 = call i64 @rt_not(i64 %t9648)
  %t9650 = icmp ne i64 %t9649, 1
  br i1 %t9650, label %then2797, label %else2798
then2797:
  %t9651 = load i64, ptr @"emit.internal:%make-port"
  %t9652 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9651, i64 6, i64 0, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9653 = call i64 @rt_root_slot(ptr @"scheme.base:%stdout-port", i64 %t9652)
  store i64 %t9653, ptr @"scheme.base:%stdout-port"
  %t9654 = call i64 @rt_set_current_output(i64 0)
  br label %merge2799
else2798:
  br label %merge2799
merge2799:
  %t9655 = phi i64 [ %t9654, %then2797 ], [ 17, %else2798 ]
  %t9656 = load i64, ptr @"scheme.base:%stdout-port"
  ret i64 %t9656
else2796:
  %t9657 = call i64 @rt_car(i64 %t9645)
  %t9658 = call i64 @rt_root_slot(ptr @"scheme.base:%stdout-port", i64 %t9657)
  store i64 %t9658, ptr @"scheme.base:%stdout-port"
  %t9659 = call i64 @rt_record_ref(i64 %t9657, i64 0)
  %t9660 = call i64 @rt_set_current_output(i64 %t9659)
  %t9661 = icmp ne i64 1, 1
  br i1 %t9661, label %then2800, label %else2801
then2800:
  ret i64 1
else2801:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9662 = call i64 @rt_null_p(i64 2)
  %t9663 = icmp ne i64 %t9662, 1
  br i1 %t9663, label %then2802, label %else2803
then2802:
  %t9664 = load i64, ptr @"scheme.base:%stdout-port"
  %t9665 = call i64 @rt_not(i64 %t9664)
  %t9666 = icmp ne i64 %t9665, 1
  br i1 %t9666, label %then2804, label %else2805
then2804:
  %t9667 = load i64, ptr @"emit.internal:%make-port"
  %t9668 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9667, i64 6, i64 0, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9669 = call i64 @rt_root_slot(ptr @"scheme.base:%stdout-port", i64 %t9668)
  store i64 %t9669, ptr @"scheme.base:%stdout-port"
  %t9670 = call i64 @rt_set_current_output(i64 0)
  br label %merge2806
else2805:
  br label %merge2806
merge2806:
  %t9671 = phi i64 [ %t9670, %then2804 ], [ 17, %else2805 ]
  %t9672 = load i64, ptr @"scheme.base:%stdout-port"
  ret i64 %t9672
else2803:
  %t9673 = call i64 @rt_car(i64 2)
  %t9674 = call i64 @rt_root_slot(ptr @"scheme.base:%stdout-port", i64 %t9673)
  store i64 %t9674, ptr @"scheme.base:%stdout-port"
  %t9675 = call i64 @rt_record_ref(i64 %t9673, i64 0)
  %t9676 = call i64 @rt_set_current_output(i64 %t9675)
  %t9677 = icmp ne i64 1, 1
  br i1 %t9677, label %then2807, label %else2808
then2807:
  ret i64 1
else2808:
  ret i64 17
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$ccurrent-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9678 = icmp ne i64 1, 1
  br i1 %t9678, label %then2809, label %else2810
then2809:
  %t9679 = load i64, ptr @"scheme.base:%stdout-port"
  %t9680 = call i64 @rt_not(i64 %t9679)
  %t9681 = icmp ne i64 %t9680, 1
  br i1 %t9681, label %then2811, label %else2812
then2811:
  %t9682 = load i64, ptr @"emit.internal:%make-port"
  %t9683 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9682, i64 6, i64 0, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9684 = call i64 @rt_root_slot(ptr @"scheme.base:%stdout-port", i64 %t9683)
  store i64 %t9684, ptr @"scheme.base:%stdout-port"
  %t9685 = call i64 @rt_set_current_output(i64 0)
  br label %merge2813
else2812:
  br label %merge2813
merge2813:
  %t9686 = phi i64 [ %t9685, %then2811 ], [ 17, %else2812 ]
  %t9687 = load i64, ptr @"scheme.base:%stdout-port"
  ret i64 %t9687
else2810:
  %t9688 = call i64 @rt_root_slot(ptr @"scheme.base:%stdout-port", i64 %a0)
  store i64 %t9688, ptr @"scheme.base:%stdout-port"
  %t9689 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t9690 = call i64 @rt_set_current_output(i64 %t9689)
  %t9691 = icmp ne i64 1, 1
  br i1 %t9691, label %then2814, label %else2815
then2814:
  ret i64 1
else2815:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:current-error-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9695 = icmp sge i64 %argc, 0
  br i1 %t9695, label %argok2817, label %arityerr2816
arityerr2816:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.716)
  unreachable
argok2817:
  %t9696 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9696
  %t9697 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9697
  %t9698 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9698
  %t9699 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9699
  %t9700 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9700
  %t9701 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9701
  %t9702 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9702
  %t9703 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9703
  %t9704 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t9705 = call i64 @rt_null_p(i64 %t9704)
  %t9706 = icmp ne i64 %t9705, 1
  br i1 %t9706, label %then2818, label %else2819
then2818:
  %t9707 = load i64, ptr @"scheme.base:%stderr-port"
  %t9708 = call i64 @rt_not(i64 %t9707)
  %t9709 = icmp ne i64 %t9708, 1
  br i1 %t9709, label %then2820, label %else2821
then2820:
  %t9710 = load i64, ptr @"emit.internal:%make-port"
  %t9711 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9710, i64 6, i64 8, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9712 = call i64 @rt_root_slot(ptr @"scheme.base:%stderr-port", i64 %t9711)
  store i64 %t9712, ptr @"scheme.base:%stderr-port"
  br label %merge2822
else2821:
  br label %merge2822
merge2822:
  %t9713 = phi i64 [ 17, %then2820 ], [ 17, %else2821 ]
  %t9714 = load i64, ptr @"scheme.base:%stderr-port"
  ret i64 %t9714
else2819:
  %t9715 = call i64 @rt_car(i64 %t9704)
  %t9716 = call i64 @rt_root_slot(ptr @"scheme.base:%stderr-port", i64 %t9715)
  store i64 %t9716, ptr @"scheme.base:%stderr-port"
  %t9717 = icmp ne i64 1, 1
  br i1 %t9717, label %then2823, label %else2824
then2823:
  ret i64 1
else2824:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-error-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9718 = call i64 @rt_null_p(i64 2)
  %t9719 = icmp ne i64 %t9718, 1
  br i1 %t9719, label %then2825, label %else2826
then2825:
  %t9720 = load i64, ptr @"scheme.base:%stderr-port"
  %t9721 = call i64 @rt_not(i64 %t9720)
  %t9722 = icmp ne i64 %t9721, 1
  br i1 %t9722, label %then2827, label %else2828
then2827:
  %t9723 = load i64, ptr @"emit.internal:%make-port"
  %t9724 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9723, i64 6, i64 8, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9725 = call i64 @rt_root_slot(ptr @"scheme.base:%stderr-port", i64 %t9724)
  store i64 %t9725, ptr @"scheme.base:%stderr-port"
  br label %merge2829
else2828:
  br label %merge2829
merge2829:
  %t9726 = phi i64 [ 17, %then2827 ], [ 17, %else2828 ]
  %t9727 = load i64, ptr @"scheme.base:%stderr-port"
  ret i64 %t9727
else2826:
  %t9728 = call i64 @rt_car(i64 2)
  %t9729 = call i64 @rt_root_slot(ptr @"scheme.base:%stderr-port", i64 %t9728)
  store i64 %t9729, ptr @"scheme.base:%stderr-port"
  %t9730 = icmp ne i64 1, 1
  br i1 %t9730, label %then2830, label %else2831
then2830:
  ret i64 1
else2831:
  ret i64 17
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$ccurrent-error-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9731 = icmp ne i64 1, 1
  br i1 %t9731, label %then2832, label %else2833
then2832:
  %t9732 = load i64, ptr @"scheme.base:%stderr-port"
  %t9733 = call i64 @rt_not(i64 %t9732)
  %t9734 = icmp ne i64 %t9733, 1
  br i1 %t9734, label %then2834, label %else2835
then2834:
  %t9735 = load i64, ptr @"emit.internal:%make-port"
  %t9736 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9735, i64 6, i64 8, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9737 = call i64 @rt_root_slot(ptr @"scheme.base:%stderr-port", i64 %t9736)
  store i64 %t9737, ptr @"scheme.base:%stderr-port"
  br label %merge2836
else2835:
  br label %merge2836
merge2836:
  %t9738 = phi i64 [ 17, %then2834 ], [ 17, %else2835 ]
  %t9739 = load i64, ptr @"scheme.base:%stderr-port"
  ret i64 %t9739
else2833:
  %t9740 = call i64 @rt_root_slot(ptr @"scheme.base:%stderr-port", i64 %a0)
  store i64 %t9740, ptr @"scheme.base:%stderr-port"
  %t9741 = icmp ne i64 1, 1
  br i1 %t9741, label %then2837, label %else2838
then2837:
  ret i64 1
else2838:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:current-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t9745 = icmp sge i64 %argc, 0
  br i1 %t9745, label %argok2840, label %arityerr2839
arityerr2839:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.718)
  unreachable
argok2840:
  %t9746 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t9746
  %t9747 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t9747
  %t9748 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t9748
  %t9749 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t9749
  %t9750 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t9750
  %t9751 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t9751
  %t9752 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t9752
  %t9753 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t9753
  %t9754 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t9755 = call i64 @rt_null_p(i64 %t9754)
  %t9756 = icmp ne i64 %t9755, 1
  br i1 %t9756, label %then2841, label %else2842
then2841:
  %t9757 = load i64, ptr @"scheme.base:%stdin-port"
  %t9758 = call i64 @rt_not(i64 %t9757)
  %t9759 = icmp ne i64 %t9758, 1
  br i1 %t9759, label %then2843, label %else2844
then2843:
  %t9760 = ptrtoint ptr @.str.obj.156 to i64
  %t9761 = or i64 %t9760, 7
  %t9762 = load i64, ptr @"emit.internal:%make-port"
  %t9763 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9762, i64 6, i64 1, i64 257, i64 %t9761, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9764 = load i64, ptr @"scheme.base:%stdin-source"
  call void @rt_check_callable(i64 %t9764)
  %t9765 = call fastcc i64 @"scheme.base:code:%stdin-source"(i64 %t9764, i64 1, i64 %t9763, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9766 = call i64 @rt_cons(i64 %t9765, i64 1)
  %t9767 = call i64 @rt_record_set(i64 %t9763, i64 32, i64 %t9766)
  %t9768 = call i64 @rt_root_slot(ptr @"scheme.base:%stdin-port", i64 %t9763)
  store i64 %t9768, ptr @"scheme.base:%stdin-port"
  br label %merge2845
else2844:
  br label %merge2845
merge2845:
  %t9769 = phi i64 [ 17, %then2843 ], [ 17, %else2844 ]
  %t9770 = load i64, ptr @"scheme.base:%stdin-port"
  ret i64 %t9770
else2842:
  %t9771 = call i64 @rt_car(i64 %t9754)
  %t9772 = call i64 @rt_root_slot(ptr @"scheme.base:%stdin-port", i64 %t9771)
  store i64 %t9772, ptr @"scheme.base:%stdin-port"
  %t9773 = icmp ne i64 1, 1
  br i1 %t9773, label %then2846, label %else2847
then2846:
  ret i64 1
else2847:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9774 = call i64 @rt_null_p(i64 2)
  %t9775 = icmp ne i64 %t9774, 1
  br i1 %t9775, label %then2848, label %else2849
then2848:
  %t9776 = load i64, ptr @"scheme.base:%stdin-port"
  %t9777 = call i64 @rt_not(i64 %t9776)
  %t9778 = icmp ne i64 %t9777, 1
  br i1 %t9778, label %then2850, label %else2851
then2850:
  %t9779 = ptrtoint ptr @.str.obj.156 to i64
  %t9780 = or i64 %t9779, 7
  %t9781 = load i64, ptr @"emit.internal:%make-port"
  %t9782 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9781, i64 6, i64 1, i64 257, i64 %t9780, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9783 = load i64, ptr @"scheme.base:%stdin-source"
  call void @rt_check_callable(i64 %t9783)
  %t9784 = call fastcc i64 @"scheme.base:code:%stdin-source"(i64 %t9783, i64 1, i64 %t9782, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9785 = call i64 @rt_cons(i64 %t9784, i64 1)
  %t9786 = call i64 @rt_record_set(i64 %t9782, i64 32, i64 %t9785)
  %t9787 = call i64 @rt_root_slot(ptr @"scheme.base:%stdin-port", i64 %t9782)
  store i64 %t9787, ptr @"scheme.base:%stdin-port"
  br label %merge2852
else2851:
  br label %merge2852
merge2852:
  %t9788 = phi i64 [ 17, %then2850 ], [ 17, %else2851 ]
  %t9789 = load i64, ptr @"scheme.base:%stdin-port"
  ret i64 %t9789
else2849:
  %t9790 = call i64 @rt_car(i64 2)
  %t9791 = call i64 @rt_root_slot(ptr @"scheme.base:%stdin-port", i64 %t9790)
  store i64 %t9791, ptr @"scheme.base:%stdin-port"
  %t9792 = icmp ne i64 1, 1
  br i1 %t9792, label %then2853, label %else2854
then2853:
  ret i64 1
else2854:
  ret i64 17
}

define fastcc i64 @"opt-entry:$scheme.base$ccode$ccurrent-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9793 = icmp ne i64 1, 1
  br i1 %t9793, label %then2855, label %else2856
then2855:
  %t9794 = load i64, ptr @"scheme.base:%stdin-port"
  %t9795 = call i64 @rt_not(i64 %t9794)
  %t9796 = icmp ne i64 %t9795, 1
  br i1 %t9796, label %then2857, label %else2858
then2857:
  %t9797 = ptrtoint ptr @.str.obj.156 to i64
  %t9798 = or i64 %t9797, 7
  %t9799 = load i64, ptr @"emit.internal:%make-port"
  %t9800 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9799, i64 6, i64 1, i64 257, i64 %t9798, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9801 = load i64, ptr @"scheme.base:%stdin-source"
  call void @rt_check_callable(i64 %t9801)
  %t9802 = call fastcc i64 @"scheme.base:code:%stdin-source"(i64 %t9801, i64 1, i64 %t9800, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9803 = call i64 @rt_cons(i64 %t9802, i64 1)
  %t9804 = call i64 @rt_record_set(i64 %t9800, i64 32, i64 %t9803)
  %t9805 = call i64 @rt_root_slot(ptr @"scheme.base:%stdin-port", i64 %t9800)
  store i64 %t9805, ptr @"scheme.base:%stdin-port"
  br label %merge2859
else2858:
  br label %merge2859
merge2859:
  %t9806 = phi i64 [ 17, %then2857 ], [ 17, %else2858 ]
  %t9807 = load i64, ptr @"scheme.base:%stdin-port"
  ret i64 %t9807
else2856:
  %t9808 = call i64 @rt_root_slot(ptr @"scheme.base:%stdin-port", i64 %a0)
  store i64 %t9808, ptr @"scheme.base:%stdin-port"
  %t9809 = icmp ne i64 1, 1
  br i1 %t9809, label %then2860, label %else2861
then2860:
  ret i64 1
else2861:
  ret i64 17
}

define fastcc i64 @"scheme.base:code_1513"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9813 = icmp eq i64 %argc, 0
  br i1 %t9813, label %argok2863, label %arityerr2862
arityerr2862:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok2863:
  %t9814 = icmp ne i64 1, 1
  br i1 %t9814, label %then2864, label %else2865
then2864:
  ret i64 1
else2865:
  ret i64 17
}

define fastcc i64 @"scheme.base:code_1515"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9815 = icmp eq i64 %argc, 0
  br i1 %t9815, label %argok2867, label %arityerr2866
arityerr2866:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok2867:
  %t9816 = and i64 %self, -8
  %t9817 = inttoptr i64 %t9816 to ptr
  %t9818 = getelementptr i64, ptr %t9817, i64 2
  %t9819 = load i64, ptr %t9818
  %t9820 = and i64 %self, -8
  %t9821 = inttoptr i64 %t9820 to ptr
  %t9822 = getelementptr i64, ptr %t9821, i64 1
  %t9823 = load i64, ptr %t9822
  call void @rt_check_callable(i64 %t9823)
  %t9824 = and i64 %t9823, -8
  %t9825 = inttoptr i64 %t9824 to ptr
  %t9826 = load i64, ptr %t9825
  %t9827 = inttoptr i64 %t9826 to ptr
  %t9828 = musttail call fastcc i64 %t9827(i64 %t9823, i64 1, i64 %t9819, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9828
}

define fastcc i64 @"scheme.base:code_1517"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9829 = icmp eq i64 %argc, 0
  br i1 %t9829, label %argok2869, label %arityerr2868
arityerr2868:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok2869:
  %t9830 = and i64 %self, -8
  %t9831 = inttoptr i64 %t9830 to ptr
  %t9832 = getelementptr i64, ptr %t9831, i64 1
  %t9833 = load i64, ptr %t9832
  %t9834 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t9834)
  %t9835 = musttail call fastcc i64 @"scheme.base:code:close-port"(i64 %t9834, i64 1, i64 %t9833, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9835
}

define fastcc i64 @"scheme.base:code:call-with-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9836 = icmp eq i64 %argc, 2
  br i1 %t9836, label %argok2871, label %arityerr2870
arityerr2870:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.720)
  unreachable
argok2871:
  %t9837 = ptrtoint ptr @"clo.scheme.base:code_1513" to i64
  %t9838 = or i64 %t9837, 4
  %t9839 = call ptr @rt_alloc_words(i64 3)
  %t9840 = ptrtoint ptr %t9839 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1515" to i64), ptr %t9839
  %t9841 = getelementptr i64, ptr %t9839, i64 1
  store i64 %a1, ptr %t9841
  %t9842 = getelementptr i64, ptr %t9839, i64 2
  store i64 %a0, ptr %t9842
  %t9843 = or i64 %t9840, 4
  %t9844 = call ptr @rt_alloc_words(i64 2)
  %t9845 = ptrtoint ptr %t9844 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1517" to i64), ptr %t9844
  %t9846 = getelementptr i64, ptr %t9844, i64 1
  store i64 %a0, ptr %t9846
  %t9847 = or i64 %t9845, 4
  %t9848 = load i64, ptr @"emit.internal:dynamic-wind"
  %t9849 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t9848, i64 3, i64 %t9838, i64 %t9843, i64 %t9847, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9849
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
  %t176 = ptrtoint ptr @"clo.scheme.base:code:append" to i64
  %t177 = or i64 %t176, 4
  %t178 = call i64 @rt_root_slot(ptr @"scheme.base:append", i64 %t177)
  store i64 %t178, ptr @"scheme.base:append"
  ret i64 17
}

define i64 @"scheme.base:__init_10"() {
entry:
  %t192 = ptrtoint ptr @"clo.scheme.base:code:%map1" to i64
  %t193 = or i64 %t192, 4
  %t194 = call i64 @rt_root_slot(ptr @"scheme.base:%map1", i64 %t193)
  store i64 %t194, ptr @"scheme.base:%map1"
  ret i64 17
}

define i64 @"scheme.base:__init_11"() {
entry:
  %t204 = ptrtoint ptr @"clo.scheme.base:code:%any-null?" to i64
  %t205 = or i64 %t204, 4
  %t206 = call i64 @rt_root_slot(ptr @"scheme.base:%any-null?", i64 %t205)
  store i64 %t206, ptr @"scheme.base:%any-null?"
  ret i64 17
}

define i64 @"scheme.base:__init_12"() {
entry:
  %t253 = ptrtoint ptr @"clo.scheme.base:code:%mapn" to i64
  %t254 = or i64 %t253, 4
  %t255 = call i64 @rt_root_slot(ptr @"scheme.base:%mapn", i64 %t254)
  store i64 %t255, ptr @"scheme.base:%mapn"
  ret i64 17
}

define i64 @"scheme.base:__init_13"() {
entry:
  %t280 = ptrtoint ptr @"clo.scheme.base:code:map" to i64
  %t281 = or i64 %t280, 4
  %t282 = call i64 @rt_root_slot(ptr @"scheme.base:map", i64 %t281)
  store i64 %t282, ptr @"scheme.base:map"
  ret i64 17
}

define i64 @"scheme.base:__init_14"() {
entry:
  %t292 = ptrtoint ptr @"clo.scheme.base:code:memq" to i64
  %t293 = or i64 %t292, 4
  %t294 = call i64 @rt_root_slot(ptr @"scheme.base:memq", i64 %t293)
  store i64 %t294, ptr @"scheme.base:memq"
  ret i64 17
}

define i64 @"scheme.base:__init_15"() {
entry:
  %t304 = ptrtoint ptr @"clo.scheme.base:code:memv" to i64
  %t305 = or i64 %t304, 4
  %t306 = call i64 @rt_root_slot(ptr @"scheme.base:memv", i64 %t305)
  store i64 %t306, ptr @"scheme.base:memv"
  ret i64 17
}

define i64 @"scheme.base:__init_16"() {
entry:
  %t318 = ptrtoint ptr @"clo.scheme.base:code:assq" to i64
  %t319 = or i64 %t318, 4
  %t320 = call i64 @rt_root_slot(ptr @"scheme.base:assq", i64 %t319)
  store i64 %t320, ptr @"scheme.base:assq"
  ret i64 17
}

define i64 @"scheme.base:__init_17"() {
entry:
  %t380 = ptrtoint ptr @"clo.scheme.base:code:member" to i64
  %t381 = or i64 %t380, 4
  %t382 = call i64 @rt_root_slot(ptr @"scheme.base:member", i64 %t381)
  store i64 %t382, ptr @"scheme.base:member"
  ret i64 17
}

define i64 @"scheme.base:__init_18"() {
entry:
  %t396 = ptrtoint ptr @"clo.scheme.base:code:member-by" to i64
  %t397 = or i64 %t396, 4
  %t398 = call i64 @rt_root_slot(ptr @"scheme.base:member-by", i64 %t397)
  store i64 %t398, ptr @"scheme.base:member-by"
  ret i64 17
}

define i64 @"scheme.base:__init_19"() {
entry:
  %t464 = ptrtoint ptr @"clo.scheme.base:code:assoc" to i64
  %t465 = or i64 %t464, 4
  %t466 = call i64 @rt_root_slot(ptr @"scheme.base:assoc", i64 %t465)
  store i64 %t466, ptr @"scheme.base:assoc"
  ret i64 17
}

define i64 @"scheme.base:__init_20"() {
entry:
  %t482 = ptrtoint ptr @"clo.scheme.base:code:assoc-by" to i64
  %t483 = or i64 %t482, 4
  %t484 = call i64 @rt_root_slot(ptr @"scheme.base:assoc-by", i64 %t483)
  store i64 %t484, ptr @"scheme.base:assoc-by"
  ret i64 17
}

define i64 @"scheme.base:__init_21"() {
entry:
  %t498 = ptrtoint ptr @"clo.scheme.base:code:%for-each1" to i64
  %t499 = or i64 %t498, 4
  %t500 = call i64 @rt_root_slot(ptr @"scheme.base:%for-each1", i64 %t499)
  store i64 %t500, ptr @"scheme.base:%for-each1"
  ret i64 17
}

define i64 @"scheme.base:__init_22"() {
entry:
  %t547 = ptrtoint ptr @"clo.scheme.base:code:%for-eachn" to i64
  %t548 = or i64 %t547, 4
  %t549 = call i64 @rt_root_slot(ptr @"scheme.base:%for-eachn", i64 %t548)
  store i64 %t549, ptr @"scheme.base:%for-eachn"
  ret i64 17
}

define i64 @"scheme.base:__init_23"() {
entry:
  %t574 = ptrtoint ptr @"clo.scheme.base:code:for-each" to i64
  %t575 = or i64 %t574, 4
  %t576 = call i64 @rt_root_slot(ptr @"scheme.base:for-each", i64 %t575)
  store i64 %t576, ptr @"scheme.base:for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_24"() {
entry:
  %t598 = ptrtoint ptr @"clo.scheme.base:code:list?" to i64
  %t599 = or i64 %t598, 4
  %t600 = call i64 @rt_root_slot(ptr @"scheme.base:list?", i64 %t599)
  store i64 %t600, ptr @"scheme.base:list?"
  ret i64 17
}

define i64 @"scheme.base:__init_25"() {
entry:
  %t609 = ptrtoint ptr @"clo.scheme.base:code:zero?" to i64
  %t610 = or i64 %t609, 4
  %t611 = call i64 @rt_root_slot(ptr @"scheme.base:zero?", i64 %t610)
  store i64 %t611, ptr @"scheme.base:zero?"
  ret i64 17
}

define i64 @"scheme.base:__init_26"() {
entry:
  %t627 = ptrtoint ptr @"clo.scheme.base:code:list-tail" to i64
  %t628 = or i64 %t627, 4
  %t629 = call i64 @rt_root_slot(ptr @"scheme.base:list-tail", i64 %t628)
  store i64 %t629, ptr @"scheme.base:list-tail"
  ret i64 17
}

define i64 @"scheme.base:__init_27"() {
entry:
  %t634 = ptrtoint ptr @"clo.scheme.base:code:list-ref" to i64
  %t635 = or i64 %t634, 4
  %t636 = call i64 @rt_root_slot(ptr @"scheme.base:list-ref", i64 %t635)
  store i64 %t636, ptr @"scheme.base:list-ref"
  ret i64 17
}

define i64 @"scheme.base:__init_28"() {
entry:
  %t641 = ptrtoint ptr @"clo.scheme.base:code:list-set!" to i64
  %t642 = or i64 %t641, 4
  %t643 = call i64 @rt_root_slot(ptr @"scheme.base:list-set!", i64 %t642)
  store i64 %t643, ptr @"scheme.base:list-set!"
  ret i64 17
}

define i64 @"scheme.base:__init_29"() {
entry:
  %t700 = ptrtoint ptr @"clo.scheme.base:code:make-list" to i64
  %t701 = or i64 %t700, 4
  %t702 = call i64 @rt_root_slot(ptr @"scheme.base:make-list", i64 %t701)
  store i64 %t702, ptr @"scheme.base:make-list"
  ret i64 17
}

define i64 @"scheme.base:__init_30"() {
entry:
  %t721 = ptrtoint ptr @"clo.scheme.base:code:%minmax-fold" to i64
  %t722 = or i64 %t721, 4
  %t723 = call i64 @rt_root_slot(ptr @"scheme.base:%minmax-fold", i64 %t722)
  store i64 %t723, ptr @"scheme.base:%minmax-fold"
  ret i64 17
}

define i64 @"scheme.base:__init_31"() {
entry:
  %t728 = ptrtoint ptr @"clo.scheme.base:code:%minmax" to i64
  %t729 = or i64 %t728, 4
  %t730 = call i64 @rt_root_slot(ptr @"scheme.base:%minmax", i64 %t729)
  store i64 %t730, ptr @"scheme.base:%minmax"
  ret i64 17
}

define i64 @"scheme.base:__init_32"() {
entry:
  %t758 = ptrtoint ptr @"clo.scheme.base:code:max" to i64
  %t759 = or i64 %t758, 4
  %t760 = call i64 @rt_root_slot(ptr @"scheme.base:max", i64 %t759)
  store i64 %t760, ptr @"scheme.base:max"
  ret i64 17
}

define i64 @"scheme.base:__init_33"() {
entry:
  %t788 = ptrtoint ptr @"clo.scheme.base:code:min" to i64
  %t789 = or i64 %t788, 4
  %t790 = call i64 @rt_root_slot(ptr @"scheme.base:min", i64 %t789)
  store i64 %t790, ptr @"scheme.base:min"
  ret i64 17
}

define i64 @"scheme.base:__init_34"() {
entry:
  %t793 = ptrtoint ptr @"clo.scheme.base:code:complex?" to i64
  %t794 = or i64 %t793, 4
  %t795 = call i64 @rt_root_slot(ptr @"scheme.base:complex?", i64 %t794)
  store i64 %t795, ptr @"scheme.base:complex?"
  ret i64 17
}

define i64 @"scheme.base:__init_35"() {
entry:
  %t800 = ptrtoint ptr @"clo.scheme.base:code:exact-integer?" to i64
  %t801 = or i64 %t800, 4
  %t802 = call i64 @rt_root_slot(ptr @"scheme.base:exact-integer?", i64 %t801)
  store i64 %t802, ptr @"scheme.base:exact-integer?"
  ret i64 17
}

define i64 @"scheme.base:__init_36"() {
entry:
  %t807 = ptrtoint ptr @"clo.scheme.base:code:rational?" to i64
  %t808 = or i64 %t807, 4
  %t809 = call i64 @rt_root_slot(ptr @"scheme.base:rational?", i64 %t808)
  store i64 %t809, ptr @"scheme.base:rational?"
  ret i64 17
}

define i64 @"scheme.base:__init_37"() {
entry:
  %t818 = ptrtoint ptr @"clo.scheme.base:code:positive?" to i64
  %t819 = or i64 %t818, 4
  %t820 = call i64 @rt_root_slot(ptr @"scheme.base:positive?", i64 %t819)
  store i64 %t820, ptr @"scheme.base:positive?"
  ret i64 17
}

define i64 @"scheme.base:__init_38"() {
entry:
  %t829 = ptrtoint ptr @"clo.scheme.base:code:negative?" to i64
  %t830 = or i64 %t829, 4
  %t831 = call i64 @rt_root_slot(ptr @"scheme.base:negative?", i64 %t830)
  store i64 %t831, ptr @"scheme.base:negative?"
  ret i64 17
}

define i64 @"scheme.base:__init_39"() {
entry:
  %t841 = ptrtoint ptr @"clo.scheme.base:code:even?" to i64
  %t842 = or i64 %t841, 4
  %t843 = call i64 @rt_root_slot(ptr @"scheme.base:even?", i64 %t842)
  store i64 %t843, ptr @"scheme.base:even?"
  ret i64 17
}

define i64 @"scheme.base:__init_40"() {
entry:
  %t854 = ptrtoint ptr @"clo.scheme.base:code:odd?" to i64
  %t855 = or i64 %t854, 4
  %t856 = call i64 @rt_root_slot(ptr @"scheme.base:odd?", i64 %t855)
  store i64 %t856, ptr @"scheme.base:odd?"
  ret i64 17
}

define i64 @"scheme.base:__init_41"() {
entry:
  %t874 = ptrtoint ptr @"clo.scheme.base:code:abs" to i64
  %t875 = or i64 %t874, 4
  %t876 = call i64 @rt_root_slot(ptr @"scheme.base:abs", i64 %t875)
  store i64 %t876, ptr @"scheme.base:abs"
  ret i64 17
}

define i64 @"scheme.base:__init_42"() {
entry:
  %t887 = ptrtoint ptr @"clo.scheme.base:code:square" to i64
  %t888 = or i64 %t887, 4
  %t889 = call i64 @rt_root_slot(ptr @"scheme.base:square", i64 %t888)
  store i64 %t889, ptr @"scheme.base:square"
  ret i64 17
}

define i64 @"scheme.base:__init_43"() {
entry:
  %t902 = ptrtoint ptr @"clo.scheme.base:code:%gcd2" to i64
  %t903 = or i64 %t902, 4
  %t904 = call i64 @rt_root_slot(ptr @"scheme.base:%gcd2", i64 %t903)
  store i64 %t904, ptr @"scheme.base:%gcd2"
  ret i64 17
}

define i64 @"scheme.base:__init_44"() {
entry:
  %t918 = ptrtoint ptr @"clo.scheme.base:code:%gcd-fold" to i64
  %t919 = or i64 %t918, 4
  %t920 = call i64 @rt_root_slot(ptr @"scheme.base:%gcd-fold", i64 %t919)
  store i64 %t920, ptr @"scheme.base:%gcd-fold"
  ret i64 17
}

define i64 @"scheme.base:__init_45"() {
entry:
  %t950 = ptrtoint ptr @"clo.scheme.base:code:%lcm-fold" to i64
  %t951 = or i64 %t950, 4
  %t952 = call i64 @rt_root_slot(ptr @"scheme.base:%lcm-fold", i64 %t951)
  store i64 %t952, ptr @"scheme.base:%lcm-fold"
  ret i64 17
}

define i64 @"scheme.base:__init_46"() {
entry:
  %t967 = ptrtoint ptr @"clo.scheme.base:code:gcd" to i64
  %t968 = or i64 %t967, 4
  %t969 = call i64 @rt_root_slot(ptr @"scheme.base:gcd", i64 %t968)
  store i64 %t969, ptr @"scheme.base:gcd"
  ret i64 17
}

define i64 @"scheme.base:__init_47"() {
entry:
  %t984 = ptrtoint ptr @"clo.scheme.base:code:lcm" to i64
  %t985 = or i64 %t984, 4
  %t986 = call i64 @rt_root_slot(ptr @"scheme.base:lcm", i64 %t985)
  store i64 %t986, ptr @"scheme.base:lcm"
  ret i64 17
}

define i64 @"scheme.base:__init_48"() {
entry:
  %t1029 = ptrtoint ptr @"clo.scheme.base:code:%expt-exact" to i64
  %t1030 = or i64 %t1029, 4
  %t1031 = call i64 @rt_root_slot(ptr @"scheme.base:%expt-exact", i64 %t1030)
  store i64 %t1031, ptr @"scheme.base:%expt-exact"
  ret i64 17
}

define i64 @"scheme.base:__init_49"() {
entry:
  %t1053 = ptrtoint ptr @"clo.scheme.base:code:expt" to i64
  %t1054 = or i64 %t1053, 4
  %t1055 = call i64 @rt_root_slot(ptr @"scheme.base:expt", i64 %t1054)
  store i64 %t1055, ptr @"scheme.base:expt"
  ret i64 17
}

define i64 @"scheme.base:__init_50"() {
entry:
  %t1077 = ptrtoint ptr @"clo.scheme.base:code:%isqrt-loop" to i64
  %t1078 = or i64 %t1077, 4
  %t1079 = call i64 @rt_root_slot(ptr @"scheme.base:%isqrt-loop", i64 %t1078)
  store i64 %t1079, ptr @"scheme.base:%isqrt-loop"
  ret i64 17
}

define i64 @"scheme.base:__init_51"() {
entry:
  %t1091 = ptrtoint ptr @"clo.scheme.base:code:%isqrt" to i64
  %t1092 = or i64 %t1091, 4
  %t1093 = call i64 @rt_root_slot(ptr @"scheme.base:%isqrt", i64 %t1092)
  store i64 %t1093, ptr @"scheme.base:%isqrt"
  ret i64 17
}

define i64 @"scheme.base:__init_52"() {
entry:
  %t1149 = ptrtoint ptr @"clo.scheme.base:code:exact-integer-sqrt" to i64
  %t1150 = or i64 %t1149, 4
  %t1151 = call i64 @rt_root_slot(ptr @"scheme.base:exact-integer-sqrt", i64 %t1150)
  store i64 %t1151, ptr @"scheme.base:exact-integer-sqrt"
  ret i64 17
}

define i64 @"scheme.base:__init_53"() {
entry:
  %t1156 = ptrtoint ptr @"clo.scheme.base:code:floor" to i64
  %t1157 = or i64 %t1156, 4
  %t1158 = call i64 @rt_root_slot(ptr @"scheme.base:floor", i64 %t1157)
  store i64 %t1158, ptr @"scheme.base:floor"
  ret i64 17
}

define i64 @"scheme.base:__init_54"() {
entry:
  %t1163 = ptrtoint ptr @"clo.scheme.base:code:ceiling" to i64
  %t1164 = or i64 %t1163, 4
  %t1165 = call i64 @rt_root_slot(ptr @"scheme.base:ceiling", i64 %t1164)
  store i64 %t1165, ptr @"scheme.base:ceiling"
  ret i64 17
}

define i64 @"scheme.base:__init_55"() {
entry:
  %t1170 = ptrtoint ptr @"clo.scheme.base:code:truncate" to i64
  %t1171 = or i64 %t1170, 4
  %t1172 = call i64 @rt_root_slot(ptr @"scheme.base:truncate", i64 %t1171)
  store i64 %t1172, ptr @"scheme.base:truncate"
  ret i64 17
}

define i64 @"scheme.base:__init_56"() {
entry:
  %t1177 = ptrtoint ptr @"clo.scheme.base:code:round" to i64
  %t1178 = or i64 %t1177, 4
  %t1179 = call i64 @rt_root_slot(ptr @"scheme.base:round", i64 %t1178)
  store i64 %t1179, ptr @"scheme.base:round"
  ret i64 17
}

define i64 @"scheme.base:__init_57"() {
entry:
  %t1182 = ptrtoint ptr @"clo.scheme.base:code:truncate-quotient" to i64
  %t1183 = or i64 %t1182, 4
  %t1184 = call i64 @rt_root_slot(ptr @"scheme.base:truncate-quotient", i64 %t1183)
  store i64 %t1184, ptr @"scheme.base:truncate-quotient"
  ret i64 17
}

define i64 @"scheme.base:__init_58"() {
entry:
  %t1187 = ptrtoint ptr @"clo.scheme.base:code:truncate-remainder" to i64
  %t1188 = or i64 %t1187, 4
  %t1189 = call i64 @rt_root_slot(ptr @"scheme.base:truncate-remainder", i64 %t1188)
  store i64 %t1189, ptr @"scheme.base:truncate-remainder"
  ret i64 17
}

define i64 @"scheme.base:__init_59"() {
entry:
  %t1192 = ptrtoint ptr @"clo.scheme.base:code:floor-remainder" to i64
  %t1193 = or i64 %t1192, 4
  %t1194 = call i64 @rt_root_slot(ptr @"scheme.base:floor-remainder", i64 %t1193)
  store i64 %t1194, ptr @"scheme.base:floor-remainder"
  ret i64 17
}

define i64 @"scheme.base:__init_60"() {
entry:
  %t1206 = ptrtoint ptr @"clo.scheme.base:code:floor-quotient" to i64
  %t1207 = or i64 %t1206, 4
  %t1208 = call i64 @rt_root_slot(ptr @"scheme.base:floor-quotient", i64 %t1207)
  store i64 %t1208, ptr @"scheme.base:floor-quotient"
  ret i64 17
}

define i64 @"scheme.base:__init_61"() {
entry:
  %t1218 = ptrtoint ptr @"clo.scheme.base:code:truncate/" to i64
  %t1219 = or i64 %t1218, 4
  %t1220 = call i64 @rt_root_slot(ptr @"scheme.base:truncate/", i64 %t1219)
  store i64 %t1220, ptr @"scheme.base:truncate/"
  ret i64 17
}

define i64 @"scheme.base:__init_62"() {
entry:
  %t1231 = ptrtoint ptr @"clo.scheme.base:code:floor/" to i64
  %t1232 = or i64 %t1231, 4
  %t1233 = call i64 @rt_root_slot(ptr @"scheme.base:floor/", i64 %t1232)
  store i64 %t1233, ptr @"scheme.base:floor/"
  ret i64 17
}

define i64 @"scheme.base:__init_63"() {
entry:
  %t1245 = ptrtoint ptr @"clo.scheme.base:code:numerator" to i64
  %t1246 = or i64 %t1245, 4
  %t1247 = call i64 @rt_root_slot(ptr @"scheme.base:numerator", i64 %t1246)
  store i64 %t1247, ptr @"scheme.base:numerator"
  ret i64 17
}

define i64 @"scheme.base:__init_64"() {
entry:
  %t1263 = ptrtoint ptr @"clo.scheme.base:code:denominator" to i64
  %t1264 = or i64 %t1263, 4
  %t1265 = call i64 @rt_root_slot(ptr @"scheme.base:denominator", i64 %t1264)
  store i64 %t1265, ptr @"scheme.base:denominator"
  ret i64 17
}

define i64 @"scheme.base:__init_65"() {
entry:
  %t1268 = ptrtoint ptr @"clo.scheme.base:code:inexact" to i64
  %t1269 = or i64 %t1268, 4
  %t1270 = call i64 @rt_root_slot(ptr @"scheme.base:inexact", i64 %t1269)
  store i64 %t1270, ptr @"scheme.base:inexact"
  ret i64 17
}

define i64 @"scheme.base:__init_66"() {
entry:
  %t1273 = ptrtoint ptr @"clo.scheme.base:code:exact" to i64
  %t1274 = or i64 %t1273, 4
  %t1275 = call i64 @rt_root_slot(ptr @"scheme.base:exact", i64 %t1274)
  store i64 %t1275, ptr @"scheme.base:exact"
  ret i64 17
}

define i64 @"scheme.base:__init_67"() {
entry:
  %t1288 = ptrtoint ptr @"clo.scheme.base:code:string" to i64
  %t1289 = or i64 %t1288, 4
  %t1290 = call i64 @rt_root_slot(ptr @"scheme.base:string", i64 %t1289)
  store i64 %t1290, ptr @"scheme.base:string"
  ret i64 17
}

define i64 @"scheme.base:__init_68"() {
entry:
  %t1301 = ptrtoint ptr @"clo.scheme.base:code:%str-concat" to i64
  %t1302 = or i64 %t1301, 4
  %t1303 = call i64 @rt_root_slot(ptr @"scheme.base:%str-concat", i64 %t1302)
  store i64 %t1303, ptr @"scheme.base:%str-concat"
  ret i64 17
}

define i64 @"scheme.base:__init_69"() {
entry:
  %t1319 = ptrtoint ptr @"clo.scheme.base:code:chr-cmp" to i64
  %t1320 = or i64 %t1319, 4
  %t1321 = call i64 @rt_root_slot(ptr @"scheme.base:chr-cmp", i64 %t1320)
  store i64 %t1321, ptr @"scheme.base:chr-cmp"
  ret i64 17
}

define i64 @"scheme.base:__init_70"() {
entry:
  %t1348 = ptrtoint ptr @"clo.scheme.base:code:char=?" to i64
  %t1349 = or i64 %t1348, 4
  %t1350 = call i64 @rt_root_slot(ptr @"scheme.base:char=?", i64 %t1349)
  store i64 %t1350, ptr @"scheme.base:char=?"
  ret i64 17
}

define i64 @"scheme.base:__init_71"() {
entry:
  %t1377 = ptrtoint ptr @"clo.scheme.base:code:char<?" to i64
  %t1378 = or i64 %t1377, 4
  %t1379 = call i64 @rt_root_slot(ptr @"scheme.base:char<?", i64 %t1378)
  store i64 %t1379, ptr @"scheme.base:char<?"
  ret i64 17
}

define i64 @"scheme.base:__init_72"() {
entry:
  %t1406 = ptrtoint ptr @"clo.scheme.base:code:char>?" to i64
  %t1407 = or i64 %t1406, 4
  %t1408 = call i64 @rt_root_slot(ptr @"scheme.base:char>?", i64 %t1407)
  store i64 %t1408, ptr @"scheme.base:char>?"
  ret i64 17
}

define i64 @"scheme.base:__init_73"() {
entry:
  %t1443 = ptrtoint ptr @"clo.scheme.base:code:char<=?" to i64
  %t1444 = or i64 %t1443, 4
  %t1445 = call i64 @rt_root_slot(ptr @"scheme.base:char<=?", i64 %t1444)
  store i64 %t1445, ptr @"scheme.base:char<=?"
  ret i64 17
}

define i64 @"scheme.base:__init_74"() {
entry:
  %t1480 = ptrtoint ptr @"clo.scheme.base:code:char>=?" to i64
  %t1481 = or i64 %t1480, 4
  %t1482 = call i64 @rt_root_slot(ptr @"scheme.base:char>=?", i64 %t1481)
  store i64 %t1482, ptr @"scheme.base:char>=?"
  ret i64 17
}

define i64 @"scheme.base:__init_75"() {
entry:
  %t1573 = ptrtoint ptr @"clo.scheme.base:code:string->list" to i64
  %t1574 = or i64 %t1573, 4
  %t1575 = call i64 @rt_root_slot(ptr @"scheme.base:string->list", i64 %t1574)
  store i64 %t1575, ptr @"scheme.base:string->list"
  ret i64 17
}

define i64 @"scheme.base:__init_76"() {
entry:
  %t1579 = ptrtoint ptr @"clo.scheme.base:code:ns-digits" to i64
  %t1580 = or i64 %t1579, 4
  %t1581 = call i64 @rt_root_slot(ptr @"scheme.base:ns-digits", i64 %t1580)
  store i64 %t1581, ptr @"scheme.base:ns-digits"
  ret i64 17
}

define i64 @"scheme.base:__init_77"() {
entry:
  %t1609 = ptrtoint ptr @"clo.scheme.base:code:%ns-digit-char" to i64
  %t1610 = or i64 %t1609, 4
  %t1611 = call i64 @rt_root_slot(ptr @"scheme.base:%ns-digit-char", i64 %t1610)
  store i64 %t1611, ptr @"scheme.base:%ns-digit-char"
  ret i64 17
}

define i64 @"scheme.base:__init_78"() {
entry:
  %t1637 = ptrtoint ptr @"clo.scheme.base:code:ns-digits-radix" to i64
  %t1638 = or i64 %t1637, 4
  %t1639 = call i64 @rt_root_slot(ptr @"scheme.base:ns-digits-radix", i64 %t1638)
  store i64 %t1639, ptr @"scheme.base:ns-digits-radix"
  ret i64 17
}

define i64 @"scheme.base:__init_79"() {
entry:
  %t1672 = ptrtoint ptr @"clo.scheme.base:code:%radix-ok?" to i64
  %t1673 = or i64 %t1672, 4
  %t1674 = call i64 @rt_root_slot(ptr @"scheme.base:%radix-ok?", i64 %t1673)
  store i64 %t1674, ptr @"scheme.base:%radix-ok?"
  ret i64 17
}

define i64 @"scheme.base:__init_80"() {
entry:
  %t1887 = ptrtoint ptr @"clo.scheme.base:code:number->string" to i64
  %t1888 = or i64 %t1887, 4
  %t1889 = call i64 @rt_root_slot(ptr @"scheme.base:number->string", i64 %t1888)
  store i64 %t1889, ptr @"scheme.base:number->string"
  ret i64 17
}

define i64 @"scheme.base:__init_81"() {
entry:
  %t1955 = ptrtoint ptr @"clo.scheme.base:code:string->number" to i64
  %t1956 = or i64 %t1955, 4
  %t1957 = call i64 @rt_root_slot(ptr @"scheme.base:string->number", i64 %t1956)
  store i64 %t1957, ptr @"scheme.base:string->number"
  ret i64 17
}

define i64 @"scheme.base:__init_82"() {
entry:
  %t1974 = ptrtoint ptr @"clo.scheme.base:code:%raise-kinded" to i64
  %t1975 = or i64 %t1974, 4
  %t1976 = call i64 @rt_root_slot(ptr @"scheme.base:%raise-kinded", i64 %t1975)
  store i64 %t1976, ptr @"scheme.base:%raise-kinded"
  ret i64 17
}

define i64 @"scheme.base:__init_83"() {
entry:
  %t1999 = ptrtoint ptr @"clo.scheme.base:code:error" to i64
  %t2000 = or i64 %t1999, 4
  %t2001 = call i64 @rt_root_slot(ptr @"scheme.base:error", i64 %t2000)
  store i64 %t2001, ptr @"scheme.base:error"
  ret i64 17
}

define i64 @"scheme.base:__init_84"() {
entry:
  %t2024 = ptrtoint ptr @"clo.scheme.base:code:%read-error" to i64
  %t2025 = or i64 %t2024, 4
  %t2026 = call i64 @rt_root_slot(ptr @"scheme.base:%read-error", i64 %t2025)
  store i64 %t2026, ptr @"scheme.base:%read-error"
  ret i64 17
}

define i64 @"scheme.base:__init_85"() {
entry:
  %t2031 = ptrtoint ptr @"clo.scheme.base:code_656" to i64
  %t2032 = or i64 %t2031, 4
  %t2033 = call i64 @rt_set_trap_raiser(ptr @__apply0, i64 %t2032)
  %t2034 = call i64 @rt_root_slot(ptr @"scheme.base:*handlers*", i64 2)
  store i64 %t2034, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define i64 @"scheme.base:__init_86"() {
entry:
  %t2190 = ptrtoint ptr @"clo.scheme.base:code:call-with-current-continuation" to i64
  %t2191 = or i64 %t2190, 4
  %t2192 = call i64 @rt_root_slot(ptr @"scheme.base:call-with-current-continuation", i64 %t2191)
  store i64 %t2192, ptr @"scheme.base:call-with-current-continuation"
  ret i64 17
}

define i64 @"scheme.base:__init_87"() {
entry:
  %t2196 = ptrtoint ptr @"clo.scheme.base:code:call/cc" to i64
  %t2197 = or i64 %t2196, 4
  %t2198 = call i64 @rt_root_slot(ptr @"scheme.base:call/cc", i64 %t2197)
  store i64 %t2198, ptr @"scheme.base:call/cc"
  ret i64 17
}

define i64 @"scheme.base:__init_88"() {
entry:
  %t2229 = ptrtoint ptr @"clo.scheme.base:code:with-exception-handler" to i64
  %t2230 = or i64 %t2229, 4
  %t2231 = call i64 @rt_root_slot(ptr @"scheme.base:with-exception-handler", i64 %t2230)
  store i64 %t2231, ptr @"scheme.base:with-exception-handler"
  ret i64 17
}

define i64 @"scheme.base:__init_89"() {
entry:
  %t2261 = ptrtoint ptr @"clo.scheme.base:code:raise" to i64
  %t2262 = or i64 %t2261, 4
  %t2263 = call i64 @rt_root_slot(ptr @"scheme.base:raise", i64 %t2262)
  store i64 %t2263, ptr @"scheme.base:raise"
  ret i64 17
}

define i64 @"scheme.base:__init_90"() {
entry:
  %t2314 = ptrtoint ptr @"clo.scheme.base:code:raise-continuable" to i64
  %t2315 = or i64 %t2314, 4
  %t2316 = call i64 @rt_root_slot(ptr @"scheme.base:raise-continuable", i64 %t2315)
  store i64 %t2316, ptr @"scheme.base:raise-continuable"
  ret i64 17
}

define i64 @"scheme.base:__init_91"() {
entry:
  %t2421 = ptrtoint ptr @"clo.scheme.base:code:features" to i64
  %t2422 = or i64 %t2421, 4
  %t2423 = call i64 @rt_root_slot(ptr @"scheme.base:features", i64 %t2422)
  store i64 %t2423, ptr @"scheme.base:features"
  ret i64 17
}

define i64 @"scheme.base:__init_92"() {
entry:
  %t2426 = ptrtoint ptr @"clo.scheme.base:code:error-object?" to i64
  %t2427 = or i64 %t2426, 4
  %t2428 = call i64 @rt_root_slot(ptr @"scheme.base:error-object?", i64 %t2427)
  store i64 %t2428, ptr @"scheme.base:error-object?"
  ret i64 17
}

define i64 @"scheme.base:__init_93"() {
entry:
  %t2431 = ptrtoint ptr @"clo.scheme.base:code:error-object-message" to i64
  %t2432 = or i64 %t2431, 4
  %t2433 = call i64 @rt_root_slot(ptr @"scheme.base:error-object-message", i64 %t2432)
  store i64 %t2433, ptr @"scheme.base:error-object-message"
  ret i64 17
}

define i64 @"scheme.base:__init_94"() {
entry:
  %t2436 = ptrtoint ptr @"clo.scheme.base:code:error-object-irritants" to i64
  %t2437 = or i64 %t2436, 4
  %t2438 = call i64 @rt_root_slot(ptr @"scheme.base:error-object-irritants", i64 %t2437)
  store i64 %t2438, ptr @"scheme.base:error-object-irritants"
  ret i64 17
}

define i64 @"scheme.base:__init_95"() {
entry:
  %t2448 = ptrtoint ptr @"clo.scheme.base:code:read-error?" to i64
  %t2449 = or i64 %t2448, 4
  %t2450 = call i64 @rt_root_slot(ptr @"scheme.base:read-error?", i64 %t2449)
  store i64 %t2450, ptr @"scheme.base:read-error?"
  ret i64 17
}

define i64 @"scheme.base:__init_96"() {
entry:
  %t2460 = ptrtoint ptr @"clo.scheme.base:code:file-error?" to i64
  %t2461 = or i64 %t2460, 4
  %t2462 = call i64 @rt_root_slot(ptr @"scheme.base:file-error?", i64 %t2461)
  store i64 %t2462, ptr @"scheme.base:file-error?"
  ret i64 17
}

define i64 @"scheme.base:__init_97"() {
entry:
  %t2642 = ptrtoint ptr @"clo.scheme.base:code:make-parameter" to i64
  %t2643 = or i64 %t2642, 4
  %t2644 = call i64 @rt_root_slot(ptr @"scheme.base:make-parameter", i64 %t2643)
  store i64 %t2644, ptr @"scheme.base:make-parameter"
  ret i64 17
}

define i64 @"scheme.base:__init_98"() {
entry:
  %t2718 = ptrtoint ptr @"clo.scheme.base:code:with-parameters" to i64
  %t2719 = or i64 %t2718, 4
  %t2720 = call i64 @rt_root_slot(ptr @"scheme.base:with-parameters", i64 %t2719)
  store i64 %t2720, ptr @"scheme.base:with-parameters"
  ret i64 17
}

define i64 @"scheme.base:__init_99"() {
entry:
  %t2754 = ptrtoint ptr @"clo.scheme.base:code:list->vector" to i64
  %t2755 = or i64 %t2754, 4
  %t2756 = call i64 @rt_root_slot(ptr @"scheme.base:list->vector", i64 %t2755)
  store i64 %t2756, ptr @"scheme.base:list->vector"
  ret i64 17
}

define i64 @"scheme.base:__init_100"() {
entry:
  %t2771 = ptrtoint ptr @"clo.scheme.base:code:vector" to i64
  %t2772 = or i64 %t2771, 4
  %t2773 = call i64 @rt_root_slot(ptr @"scheme.base:vector", i64 %t2772)
  store i64 %t2773, ptr @"scheme.base:vector"
  ret i64 17
}

define i64 @"scheme.base:__init_101"() {
entry:
  %t2788 = ptrtoint ptr @"clo.scheme.base:code:bytevector" to i64
  %t2789 = or i64 %t2788, 4
  %t2790 = call i64 @rt_root_slot(ptr @"scheme.base:bytevector", i64 %t2789)
  store i64 %t2790, ptr @"scheme.base:bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_102"() {
entry:
  %t2795 = ptrtoint ptr @"clo.scheme.base:code:rng-start" to i64
  %t2796 = or i64 %t2795, 4
  %t2797 = call i64 @rt_root_slot(ptr @"scheme.base:rng-start", i64 %t2796)
  store i64 %t2797, ptr @"scheme.base:rng-start"
  ret i64 17
}

define i64 @"scheme.base:__init_103"() {
entry:
  %t2807 = ptrtoint ptr @"clo.scheme.base:code:rng-end" to i64
  %t2808 = or i64 %t2807, 4
  %t2809 = call i64 @rt_root_slot(ptr @"scheme.base:rng-end", i64 %t2808)
  store i64 %t2809, ptr @"scheme.base:rng-end"
  ret i64 17
}

define i64 @"scheme.base:__init_104"() {
entry:
  %t2872 = ptrtoint ptr @"clo.scheme.base:code:rng-check" to i64
  %t2873 = or i64 %t2872, 4
  %t2874 = call i64 @rt_root_slot(ptr @"scheme.base:rng-check", i64 %t2873)
  store i64 %t2874, ptr @"scheme.base:rng-check"
  ret i64 17
}

define i64 @"scheme.base:__init_105"() {
entry:
  %t2893 = ptrtoint ptr @"clo.scheme.base:code:mut-check" to i64
  %t2894 = or i64 %t2893, 4
  %t2895 = call i64 @rt_root_slot(ptr @"scheme.base:mut-check", i64 %t2894)
  store i64 %t2895, ptr @"scheme.base:mut-check"
  ret i64 17
}

define i64 @"scheme.base:__init_106"() {
entry:
  %t2907 = ptrtoint ptr @"clo.scheme.base:code:assv" to i64
  %t2908 = or i64 %t2907, 4
  %t2909 = call i64 @rt_root_slot(ptr @"scheme.base:assv", i64 %t2908)
  store i64 %t2909, ptr @"scheme.base:assv"
  ret i64 17
}

define i64 @"scheme.base:__init_107"() {
entry:
  %t2936 = ptrtoint ptr @"clo.scheme.base:code:list-copy" to i64
  %t2937 = or i64 %t2936, 4
  %t2938 = call i64 @rt_root_slot(ptr @"scheme.base:list-copy", i64 %t2937)
  store i64 %t2938, ptr @"scheme.base:list-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_108"() {
entry:
  %t2955 = ptrtoint ptr @"clo.scheme.base:code:boolean=?" to i64
  %t2956 = or i64 %t2955, 4
  %t2957 = call i64 @rt_root_slot(ptr @"scheme.base:boolean=?", i64 %t2956)
  store i64 %t2957, ptr @"scheme.base:boolean=?"
  ret i64 17
}

define i64 @"scheme.base:__init_109"() {
entry:
  %t2974 = ptrtoint ptr @"clo.scheme.base:code:symbol=?" to i64
  %t2975 = or i64 %t2974, 4
  %t2976 = call i64 @rt_root_slot(ptr @"scheme.base:symbol=?", i64 %t2975)
  store i64 %t2976, ptr @"scheme.base:symbol=?"
  ret i64 17
}

define i64 @"scheme.base:__init_110"() {
entry:
  %t2987 = ptrtoint ptr @"clo.scheme.base:code:eqv-chain?" to i64
  %t2988 = or i64 %t2987, 4
  %t2989 = call i64 @rt_root_slot(ptr @"scheme.base:eqv-chain?", i64 %t2988)
  store i64 %t2989, ptr @"scheme.base:eqv-chain?"
  ret i64 17
}

define i64 @"scheme.base:__init_111"() {
entry:
  %t3089 = ptrtoint ptr @"clo.scheme.base:code:str-cmp" to i64
  %t3090 = or i64 %t3089, 4
  %t3091 = call i64 @rt_root_slot(ptr @"scheme.base:str-cmp", i64 %t3090)
  store i64 %t3091, ptr @"scheme.base:str-cmp"
  ret i64 17
}

define i64 @"scheme.base:__init_112"() {
entry:
  %t3106 = ptrtoint ptr @"clo.scheme.base:code:str-chain?" to i64
  %t3107 = or i64 %t3106, 4
  %t3108 = call i64 @rt_root_slot(ptr @"scheme.base:str-chain?", i64 %t3107)
  store i64 %t3108, ptr @"scheme.base:str-chain?"
  ret i64 17
}

define i64 @"scheme.base:__init_113"() {
entry:
  %t3116 = ptrtoint ptr @"clo.scheme.base:code:str-chain-list?" to i64
  %t3117 = or i64 %t3116, 4
  %t3118 = call i64 @rt_root_slot(ptr @"scheme.base:str-chain-list?", i64 %t3117)
  store i64 %t3118, ptr @"scheme.base:str-chain-list?"
  ret i64 17
}

define i64 @"scheme.base:__init_114"() {
entry:
  %t3147 = ptrtoint ptr @"clo.scheme.base:code:string<?" to i64
  %t3148 = or i64 %t3147, 4
  %t3149 = call i64 @rt_root_slot(ptr @"scheme.base:string<?", i64 %t3148)
  store i64 %t3149, ptr @"scheme.base:string<?"
  ret i64 17
}

define i64 @"scheme.base:__init_115"() {
entry:
  %t3178 = ptrtoint ptr @"clo.scheme.base:code:string>?" to i64
  %t3179 = or i64 %t3178, 4
  %t3180 = call i64 @rt_root_slot(ptr @"scheme.base:string>?", i64 %t3179)
  store i64 %t3180, ptr @"scheme.base:string>?"
  ret i64 17
}

define i64 @"scheme.base:__init_116"() {
entry:
  %t3210 = ptrtoint ptr @"clo.scheme.base:code:string<=?" to i64
  %t3211 = or i64 %t3210, 4
  %t3212 = call i64 @rt_root_slot(ptr @"scheme.base:string<=?", i64 %t3211)
  store i64 %t3212, ptr @"scheme.base:string<=?"
  ret i64 17
}

define i64 @"scheme.base:__init_117"() {
entry:
  %t3242 = ptrtoint ptr @"clo.scheme.base:code:string>=?" to i64
  %t3243 = or i64 %t3242, 4
  %t3244 = call i64 @rt_root_slot(ptr @"scheme.base:string>=?", i64 %t3243)
  store i64 %t3244, ptr @"scheme.base:string>=?"
  ret i64 17
}

define i64 @"scheme.base:__init_118"() {
entry:
  %t3335 = ptrtoint ptr @"clo.scheme.base:code:vector->list" to i64
  %t3336 = or i64 %t3335, 4
  %t3337 = call i64 @rt_root_slot(ptr @"scheme.base:vector->list", i64 %t3336)
  store i64 %t3337, ptr @"scheme.base:vector->list"
  ret i64 17
}

define i64 @"scheme.base:__init_119"() {
entry:
  %t3454 = ptrtoint ptr @"clo.scheme.base:code:vector-copy" to i64
  %t3455 = or i64 %t3454, 4
  %t3456 = call i64 @rt_root_slot(ptr @"scheme.base:vector-copy", i64 %t3455)
  store i64 %t3456, ptr @"scheme.base:vector-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_120"() {
entry:
  %t3583 = ptrtoint ptr @"clo.scheme.base:code:vector-append" to i64
  %t3584 = or i64 %t3583, 4
  %t3585 = call i64 @rt_root_slot(ptr @"scheme.base:vector-append", i64 %t3584)
  store i64 %t3585, ptr @"scheme.base:vector-append"
  ret i64 17
}

define i64 @"scheme.base:__init_121"() {
entry:
  %t3602 = ptrtoint ptr @"clo.scheme.base:code:vec-total" to i64
  %t3603 = or i64 %t3602, 4
  %t3604 = call i64 @rt_root_slot(ptr @"scheme.base:vec-total", i64 %t3603)
  store i64 %t3604, ptr @"scheme.base:vec-total"
  ret i64 17
}

define i64 @"scheme.base:__init_122"() {
entry:
  %t3694 = ptrtoint ptr @"clo.scheme.base:code:vector-fill!" to i64
  %t3695 = or i64 %t3694, 4
  %t3696 = call i64 @rt_root_slot(ptr @"scheme.base:vector-fill!", i64 %t3695)
  store i64 %t3696, ptr @"scheme.base:vector-fill!"
  ret i64 17
}

define i64 @"scheme.base:__init_123"() {
entry:
  %t3993 = ptrtoint ptr @"clo.scheme.base:code:vector-copy!" to i64
  %t3994 = or i64 %t3993, 4
  %t3995 = call i64 @rt_root_slot(ptr @"scheme.base:vector-copy!", i64 %t3994)
  store i64 %t3995, ptr @"scheme.base:vector-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_124"() {
entry:
  %t4171 = ptrtoint ptr @"clo.scheme.base:code:vector-map" to i64
  %t4172 = or i64 %t4171, 4
  %t4173 = call i64 @rt_root_slot(ptr @"scheme.base:vector-map", i64 %t4172)
  store i64 %t4173, ptr @"scheme.base:vector-map"
  ret i64 17
}

define i64 @"scheme.base:__init_125"() {
entry:
  %t4327 = ptrtoint ptr @"clo.scheme.base:code:vector-for-each" to i64
  %t4328 = or i64 %t4327, 4
  %t4329 = call i64 @rt_root_slot(ptr @"scheme.base:vector-for-each", i64 %t4328)
  store i64 %t4329, ptr @"scheme.base:vector-for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_126"() {
entry:
  %t4349 = ptrtoint ptr @"clo.scheme.base:code:vec-min-len" to i64
  %t4350 = or i64 %t4349, 4
  %t4351 = call i64 @rt_root_slot(ptr @"scheme.base:vec-min-len", i64 %t4350)
  store i64 %t4351, ptr @"scheme.base:vec-min-len"
  ret i64 17
}

define i64 @"scheme.base:__init_127"() {
entry:
  %t4361 = ptrtoint ptr @"clo.scheme.base:code:vec-nth" to i64
  %t4362 = or i64 %t4361, 4
  %t4363 = call i64 @rt_root_slot(ptr @"scheme.base:vec-nth", i64 %t4362)
  store i64 %t4363, ptr @"scheme.base:vec-nth"
  ret i64 17
}

define i64 @"scheme.base:__init_128"() {
entry:
  %t4480 = ptrtoint ptr @"clo.scheme.base:code:string->vector" to i64
  %t4481 = or i64 %t4480, 4
  %t4482 = call i64 @rt_root_slot(ptr @"scheme.base:string->vector", i64 %t4481)
  store i64 %t4482, ptr @"scheme.base:string->vector"
  ret i64 17
}

define i64 @"scheme.base:__init_129"() {
entry:
  %t4529 = ptrtoint ptr @"clo.scheme.base:code:vector->string" to i64
  %t4530 = or i64 %t4529, 4
  %t4531 = call i64 @rt_root_slot(ptr @"scheme.base:vector->string", i64 %t4530)
  store i64 %t4531, ptr @"scheme.base:vector->string"
  ret i64 17
}

define i64 @"scheme.base:__init_130"() {
entry:
  %t4666 = ptrtoint ptr @"clo.scheme.base:code:string-map" to i64
  %t4667 = or i64 %t4666, 4
  %t4668 = call i64 @rt_root_slot(ptr @"scheme.base:string-map", i64 %t4667)
  store i64 %t4668, ptr @"scheme.base:string-map"
  ret i64 17
}

define i64 @"scheme.base:__init_131"() {
entry:
  %t4707 = ptrtoint ptr @"clo.scheme.base:code:str-map-call" to i64
  %t4708 = or i64 %t4707, 4
  %t4709 = call i64 @rt_root_slot(ptr @"scheme.base:str-map-call", i64 %t4708)
  store i64 %t4709, ptr @"scheme.base:str-map-call"
  ret i64 17
}

define i64 @"scheme.base:__init_132"() {
entry:
  %t4729 = ptrtoint ptr @"clo.scheme.base:code:str-map-piece" to i64
  %t4730 = or i64 %t4729, 4
  %t4731 = call i64 @rt_root_slot(ptr @"scheme.base:str-map-piece", i64 %t4730)
  store i64 %t4731, ptr @"scheme.base:str-map-piece"
  ret i64 17
}

define i64 @"scheme.base:__init_133"() {
entry:
  %t4758 = ptrtoint ptr @"clo.scheme.base:code:str-map-rest" to i64
  %t4759 = or i64 %t4758, 4
  %t4760 = call i64 @rt_root_slot(ptr @"scheme.base:str-map-rest", i64 %t4759)
  store i64 %t4760, ptr @"scheme.base:str-map-rest"
  ret i64 17
}

define i64 @"scheme.base:__init_134"() {
entry:
  %t4866 = ptrtoint ptr @"clo.scheme.base:code:str-concat-reverse" to i64
  %t4867 = or i64 %t4866, 4
  %t4868 = call i64 @rt_root_slot(ptr @"scheme.base:str-concat-reverse", i64 %t4867)
  store i64 %t4868, ptr @"scheme.base:str-concat-reverse"
  ret i64 17
}

define i64 @"scheme.base:__init_135"() {
entry:
  %t4885 = ptrtoint ptr @"clo.scheme.base:code:str-total-length" to i64
  %t4886 = or i64 %t4885, 4
  %t4887 = call i64 @rt_root_slot(ptr @"scheme.base:str-total-length", i64 %t4886)
  store i64 %t4887, ptr @"scheme.base:str-total-length"
  ret i64 17
}

define i64 @"scheme.base:__init_136"() {
entry:
  %t5041 = ptrtoint ptr @"clo.scheme.base:code:string-for-each" to i64
  %t5042 = or i64 %t5041, 4
  %t5043 = call i64 @rt_root_slot(ptr @"scheme.base:string-for-each", i64 %t5042)
  store i64 %t5043, ptr @"scheme.base:string-for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_137"() {
entry:
  %t5063 = ptrtoint ptr @"clo.scheme.base:code:str-min-len" to i64
  %t5064 = or i64 %t5063, 4
  %t5065 = call i64 @rt_root_slot(ptr @"scheme.base:str-min-len", i64 %t5064)
  store i64 %t5065, ptr @"scheme.base:str-min-len"
  ret i64 17
}

define i64 @"scheme.base:__init_138"() {
entry:
  %t5075 = ptrtoint ptr @"clo.scheme.base:code:str-nth" to i64
  %t5076 = or i64 %t5075, 4
  %t5077 = call i64 @rt_root_slot(ptr @"scheme.base:str-nth", i64 %t5076)
  store i64 %t5077, ptr @"scheme.base:str-nth"
  ret i64 17
}

define i64 @"scheme.base:__init_139"() {
entry:
  %t5167 = ptrtoint ptr @"clo.scheme.base:code:string-fill!" to i64
  %t5168 = or i64 %t5167, 4
  %t5169 = call i64 @rt_root_slot(ptr @"scheme.base:string-fill!", i64 %t5168)
  store i64 %t5169, ptr @"scheme.base:string-fill!"
  ret i64 17
}

define i64 @"scheme.base:__init_140"() {
entry:
  %t5466 = ptrtoint ptr @"clo.scheme.base:code:string-copy!" to i64
  %t5467 = or i64 %t5466, 4
  %t5468 = call i64 @rt_root_slot(ptr @"scheme.base:string-copy!", i64 %t5467)
  store i64 %t5468, ptr @"scheme.base:string-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_141"() {
entry:
  %t5585 = ptrtoint ptr @"clo.scheme.base:code:bytevector-copy" to i64
  %t5586 = or i64 %t5585, 4
  %t5587 = call i64 @rt_root_slot(ptr @"scheme.base:bytevector-copy", i64 %t5586)
  store i64 %t5587, ptr @"scheme.base:bytevector-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_142"() {
entry:
  %t5884 = ptrtoint ptr @"clo.scheme.base:code:bytevector-copy!" to i64
  %t5885 = or i64 %t5884, 4
  %t5886 = call i64 @rt_root_slot(ptr @"scheme.base:bytevector-copy!", i64 %t5885)
  store i64 %t5886, ptr @"scheme.base:bytevector-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_143"() {
entry:
  %t6013 = ptrtoint ptr @"clo.scheme.base:code:bytevector-append" to i64
  %t6014 = or i64 %t6013, 4
  %t6015 = call i64 @rt_root_slot(ptr @"scheme.base:bytevector-append", i64 %t6014)
  store i64 %t6015, ptr @"scheme.base:bytevector-append"
  ret i64 17
}

define i64 @"scheme.base:__init_144"() {
entry:
  %t6032 = ptrtoint ptr @"clo.scheme.base:code:bv-total" to i64
  %t6033 = or i64 %t6032, 4
  %t6034 = call i64 @rt_root_slot(ptr @"scheme.base:bv-total", i64 %t6033)
  store i64 %t6034, ptr @"scheme.base:bv-total"
  ret i64 17
}

define i64 @"scheme.base:__init_145"() {
entry:
  %t6035 = call i64 @rt_root_slot(ptr @"scheme.base:rat-max-denom", i64 8000000)
  store i64 %t6035, ptr @"scheme.base:rat-max-denom"
  ret i64 17
}

define i64 @"scheme.base:__init_146"() {
entry:
  %t6068 = ptrtoint ptr @"clo.scheme.base:code:rationalize" to i64
  %t6069 = or i64 %t6068, 4
  %t6070 = call i64 @rt_root_slot(ptr @"scheme.base:rationalize", i64 %t6069)
  store i64 %t6070, ptr @"scheme.base:rationalize"
  ret i64 17
}

define i64 @"scheme.base:__init_147"() {
entry:
  %t6173 = ptrtoint ptr @"clo.scheme.base:code:rat-exact" to i64
  %t6174 = or i64 %t6173, 4
  %t6175 = call i64 @rt_root_slot(ptr @"scheme.base:rat-exact", i64 %t6174)
  store i64 %t6175, ptr @"scheme.base:rat-exact"
  ret i64 17
}

define i64 @"scheme.base:__init_148"() {
entry:
  %t6177 = ptrtoint ptr @"clo.scheme.base:code:rat-ceil" to i64
  %t6178 = or i64 %t6177, 4
  %t6179 = call i64 @rt_root_slot(ptr @"scheme.base:rat-ceil", i64 %t6178)
  store i64 %t6179, ptr @"scheme.base:rat-ceil"
  ret i64 17
}

define i64 @"scheme.base:__init_149"() {
entry:
  %t6181 = ptrtoint ptr @"clo.scheme.base:code:rat-floor" to i64
  %t6182 = or i64 %t6181, 4
  %t6183 = call i64 @rt_root_slot(ptr @"scheme.base:rat-floor", i64 %t6182)
  store i64 %t6183, ptr @"scheme.base:rat-floor"
  ret i64 17
}

define i64 @"scheme.base:__init_150"() {
entry:
  %t6300 = ptrtoint ptr @"clo.scheme.base:code:rat-inexact" to i64
  %t6301 = or i64 %t6300, 4
  %t6302 = call i64 @rt_root_slot(ptr @"scheme.base:rat-inexact", i64 %t6301)
  store i64 %t6302, ptr @"scheme.base:rat-inexact"
  ret i64 17
}

define i64 @"scheme.base:__init_151"() {
entry:
  %t6324 = ptrtoint ptr @"clo.scheme.base:code:rat-num-in" to i64
  %t6325 = or i64 %t6324, 4
  %t6326 = call i64 @rt_root_slot(ptr @"scheme.base:rat-num-in", i64 %t6325)
  store i64 %t6326, ptr @"scheme.base:rat-num-in"
  ret i64 17
}

define i64 @"scheme.base:__init_152"() {
entry:
  %t6348 = ptrtoint ptr @"clo.scheme.base:code:rat-ceil-flo" to i64
  %t6349 = or i64 %t6348, 4
  %t6350 = call i64 @rt_root_slot(ptr @"scheme.base:rat-ceil-flo", i64 %t6349)
  store i64 %t6350, ptr @"scheme.base:rat-ceil-flo"
  ret i64 17
}

define i64 @"scheme.base:__init_153"() {
entry:
  %t6377 = ptrtoint ptr @"clo.scheme.base:code:values" to i64
  %t6378 = or i64 %t6377, 4
  %t6379 = call i64 @rt_root_slot(ptr @"scheme.base:values", i64 %t6378)
  store i64 %t6379, ptr @"scheme.base:values"
  ret i64 17
}

define i64 @"scheme.base:__init_154"() {
entry:
  %t6421 = ptrtoint ptr @"clo.scheme.base:code:call-with-values" to i64
  %t6422 = or i64 %t6421, 4
  %t6423 = call i64 @rt_root_slot(ptr @"scheme.base:call-with-values", i64 %t6422)
  store i64 %t6423, ptr @"scheme.base:call-with-values"
  ret i64 17
}

define i64 @"scheme.base:__init_155"() {
entry:
  %t6956 = ptrtoint ptr @"clo.scheme.base:code:rd-report" to i64
  %t6957 = or i64 %t6956, 4
  %t6958 = call i64 @rt_root_slot(ptr @"scheme.base:rd-report", i64 %t6957)
  store i64 %t6958, ptr @"scheme.base:rd-report"
  ret i64 17
}

define i64 @"scheme.base:__init_156"() {
entry:
  %t6963 = ptrtoint ptr @"clo.scheme.base:code:port?" to i64
  %t6964 = or i64 %t6963, 4
  %t6965 = call i64 @rt_root_slot(ptr @"scheme.base:port?", i64 %t6964)
  store i64 %t6965, ptr @"scheme.base:port?"
  ret i64 17
}

define i64 @"scheme.base:__init_157"() {
entry:
  %t6971 = ptrtoint ptr @"clo.scheme.base:code:input-port?" to i64
  %t6972 = or i64 %t6971, 4
  %t6973 = call i64 @rt_root_slot(ptr @"scheme.base:input-port?", i64 %t6972)
  store i64 %t6973, ptr @"scheme.base:input-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_158"() {
entry:
  %t6980 = ptrtoint ptr @"clo.scheme.base:code:output-port?" to i64
  %t6981 = or i64 %t6980, 4
  %t6982 = call i64 @rt_root_slot(ptr @"scheme.base:output-port?", i64 %t6981)
  store i64 %t6982, ptr @"scheme.base:output-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_159"() {
entry:
  %t6989 = ptrtoint ptr @"clo.scheme.base:code:textual-port?" to i64
  %t6990 = or i64 %t6989, 4
  %t6991 = call i64 @rt_root_slot(ptr @"scheme.base:textual-port?", i64 %t6990)
  store i64 %t6991, ptr @"scheme.base:textual-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_160"() {
entry:
  %t6997 = ptrtoint ptr @"clo.scheme.base:code:binary-port?" to i64
  %t6998 = or i64 %t6997, 4
  %t6999 = call i64 @rt_root_slot(ptr @"scheme.base:binary-port?", i64 %t6998)
  store i64 %t6999, ptr @"scheme.base:binary-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_161"() {
entry:
  %t7006 = ptrtoint ptr @"clo.scheme.base:code:input-port-open?" to i64
  %t7007 = or i64 %t7006, 4
  %t7008 = call i64 @rt_root_slot(ptr @"scheme.base:input-port-open?", i64 %t7007)
  store i64 %t7008, ptr @"scheme.base:input-port-open?"
  ret i64 17
}

define i64 @"scheme.base:__init_162"() {
entry:
  %t7015 = ptrtoint ptr @"clo.scheme.base:code:output-port-open?" to i64
  %t7016 = or i64 %t7015, 4
  %t7017 = call i64 @rt_root_slot(ptr @"scheme.base:output-port-open?", i64 %t7016)
  store i64 %t7017, ptr @"scheme.base:output-port-open?"
  ret i64 17
}

define i64 @"scheme.base:__init_163"() {
entry:
  %t7051 = ptrtoint ptr @"clo.scheme.base:code:%check-input-port" to i64
  %t7052 = or i64 %t7051, 4
  %t7053 = call i64 @rt_root_slot(ptr @"scheme.base:%check-input-port", i64 %t7052)
  store i64 %t7053, ptr @"scheme.base:%check-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_164"() {
entry:
  %t7068 = ptrtoint ptr @"clo.scheme.base:code:%input-port-arg1" to i64
  %t7069 = or i64 %t7068, 4
  %t7070 = call i64 @rt_root_slot(ptr @"scheme.base:%input-port-arg1", i64 %t7069)
  store i64 %t7070, ptr @"scheme.base:%input-port-arg1"
  ret i64 17
}

define i64 @"scheme.base:__init_165"() {
entry:
  %t7094 = ptrtoint ptr @"clo.scheme.base:code:%check-output-port" to i64
  %t7095 = or i64 %t7094, 4
  %t7096 = call i64 @rt_root_slot(ptr @"scheme.base:%check-output-port", i64 %t7095)
  store i64 %t7096, ptr @"scheme.base:%check-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_166"() {
entry:
  %t7145 = ptrtoint ptr @"clo.scheme.base:code:%stdin-source" to i64
  %t7146 = or i64 %t7145, 4
  %t7147 = call i64 @rt_root_slot(ptr @"scheme.base:%stdin-source", i64 %t7146)
  store i64 %t7147, ptr @"scheme.base:%stdin-source"
  ret i64 17
}

define i64 @"scheme.base:__init_167"() {
entry:
  %t7151 = ptrtoint ptr @"clo.scheme.base:code:open-input-string" to i64
  %t7152 = or i64 %t7151, 4
  %t7153 = call i64 @rt_root_slot(ptr @"scheme.base:open-input-string", i64 %t7152)
  store i64 %t7153, ptr @"scheme.base:open-input-string"
  ret i64 17
}

define i64 @"scheme.base:__init_168"() {
entry:
  %t7175 = ptrtoint ptr @"clo.scheme.base:code:%port-has?" to i64
  %t7176 = or i64 %t7175, 4
  %t7177 = call i64 @rt_root_slot(ptr @"scheme.base:%port-has?", i64 %t7176)
  store i64 %t7177, ptr @"scheme.base:%port-has?"
  ret i64 17
}

define i64 @"scheme.base:__init_169"() {
entry:
  %t7197 = ptrtoint ptr @"clo.scheme.base:code:%port-at-eof?" to i64
  %t7198 = or i64 %t7197, 4
  %t7199 = call i64 @rt_root_slot(ptr @"scheme.base:%port-at-eof?", i64 %t7198)
  store i64 %t7199, ptr @"scheme.base:%port-at-eof?"
  ret i64 17
}

define i64 @"scheme.base:__init_170"() {
entry:
  %t7327 = ptrtoint ptr @"clo.scheme.base:code:read-char" to i64
  %t7328 = or i64 %t7327, 4
  %t7329 = call i64 @rt_root_slot(ptr @"scheme.base:read-char", i64 %t7328)
  store i64 %t7329, ptr @"scheme.base:read-char"
  ret i64 17
}

define i64 @"scheme.base:__init_171"() {
entry:
  %t7430 = ptrtoint ptr @"clo.scheme.base:code:peek-char" to i64
  %t7431 = or i64 %t7430, 4
  %t7432 = call i64 @rt_root_slot(ptr @"scheme.base:peek-char", i64 %t7431)
  store i64 %t7432, ptr @"scheme.base:peek-char"
  ret i64 17
}

define i64 @"scheme.base:__init_172"() {
entry:
  %t7620 = ptrtoint ptr @"clo.scheme.base:code:read-line" to i64
  %t7621 = or i64 %t7620, 4
  %t7622 = call i64 @rt_root_slot(ptr @"scheme.base:read-line", i64 %t7621)
  store i64 %t7622, ptr @"scheme.base:read-line"
  ret i64 17
}

define i64 @"scheme.base:__init_173"() {
entry:
  %t7858 = ptrtoint ptr @"clo.scheme.base:code:read-string" to i64
  %t7859 = or i64 %t7858, 4
  %t7860 = call i64 @rt_root_slot(ptr @"scheme.base:read-string", i64 %t7859)
  store i64 %t7860, ptr @"scheme.base:read-string"
  ret i64 17
}

define i64 @"scheme.base:__init_174"() {
entry:
  %t7879 = ptrtoint ptr @"clo.scheme.base:code:open-output-string" to i64
  %t7880 = or i64 %t7879, 4
  %t7881 = call i64 @rt_root_slot(ptr @"scheme.base:open-output-string", i64 %t7880)
  store i64 %t7881, ptr @"scheme.base:open-output-string"
  ret i64 17
}

define i64 @"scheme.base:__init_175"() {
entry:
  %t7916 = ptrtoint ptr @"clo.scheme.base:code:get-output-string" to i64
  %t7917 = or i64 %t7916, 4
  %t7918 = call i64 @rt_root_slot(ptr @"scheme.base:get-output-string", i64 %t7917)
  store i64 %t7918, ptr @"scheme.base:get-output-string"
  ret i64 17
}

define i64 @"scheme.base:__init_176"() {
entry:
  %t7999 = ptrtoint ptr @"clo.scheme.base:code:flush-output-port" to i64
  %t8000 = or i64 %t7999, 4
  %t8001 = call i64 @rt_root_slot(ptr @"scheme.base:flush-output-port", i64 %t8000)
  store i64 %t8001, ptr @"scheme.base:flush-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_177"() {
entry:
  %t8044 = ptrtoint ptr @"clo.scheme.base:code:close-port" to i64
  %t8045 = or i64 %t8044, 4
  %t8046 = call i64 @rt_root_slot(ptr @"scheme.base:close-port", i64 %t8045)
  store i64 %t8046, ptr @"scheme.base:close-port"
  ret i64 17
}

define i64 @"scheme.base:__init_178"() {
entry:
  %t8065 = ptrtoint ptr @"clo.scheme.base:code:close-input-port" to i64
  %t8066 = or i64 %t8065, 4
  %t8067 = call i64 @rt_root_slot(ptr @"scheme.base:close-input-port", i64 %t8066)
  store i64 %t8067, ptr @"scheme.base:close-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_179"() {
entry:
  %t8086 = ptrtoint ptr @"clo.scheme.base:code:close-output-port" to i64
  %t8087 = or i64 %t8086, 4
  %t8088 = call i64 @rt_root_slot(ptr @"scheme.base:close-output-port", i64 %t8087)
  store i64 %t8088, ptr @"scheme.base:close-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_180"() {
entry:
  %t8222 = ptrtoint ptr @"clo.scheme.base:code:char-ready?" to i64
  %t8223 = or i64 %t8222, 4
  %t8224 = call i64 @rt_root_slot(ptr @"scheme.base:char-ready?", i64 %t8223)
  store i64 %t8224, ptr @"scheme.base:char-ready?"
  ret i64 17
}

define i64 @"scheme.base:__init_181"() {
entry:
  %t8283 = ptrtoint ptr @"clo.scheme.base:code:u8-ready?" to i64
  %t8284 = or i64 %t8283, 4
  %t8285 = call i64 @rt_root_slot(ptr @"scheme.base:u8-ready?", i64 %t8284)
  store i64 %t8285, ptr @"scheme.base:u8-ready?"
  ret i64 17
}

define i64 @"scheme.base:__init_182"() {
entry:
  %t8327 = ptrtoint ptr @"clo.scheme.base:code:%check-binary-port" to i64
  %t8328 = or i64 %t8327, 4
  %t8329 = call i64 @rt_root_slot(ptr @"scheme.base:%check-binary-port", i64 %t8328)
  store i64 %t8329, ptr @"scheme.base:%check-binary-port"
  ret i64 17
}

define i64 @"scheme.base:__init_183"() {
entry:
  %t8343 = ptrtoint ptr @"clo.scheme.base:code:%binary-input-arg" to i64
  %t8344 = or i64 %t8343, 4
  %t8345 = call i64 @rt_root_slot(ptr @"scheme.base:%binary-input-arg", i64 %t8344)
  store i64 %t8345, ptr @"scheme.base:%binary-input-arg"
  ret i64 17
}

define i64 @"scheme.base:__init_184"() {
entry:
  %t8359 = ptrtoint ptr @"clo.scheme.base:code:%binary-output-arg" to i64
  %t8360 = or i64 %t8359, 4
  %t8361 = call i64 @rt_root_slot(ptr @"scheme.base:%binary-output-arg", i64 %t8360)
  store i64 %t8361, ptr @"scheme.base:%binary-output-arg"
  ret i64 17
}

define i64 @"scheme.base:__init_185"() {
entry:
  %t8457 = ptrtoint ptr @"clo.scheme.base:code:%byte-range" to i64
  %t8458 = or i64 %t8457, 4
  %t8459 = call i64 @rt_root_slot(ptr @"scheme.base:%byte-range", i64 %t8458)
  store i64 %t8459, ptr @"scheme.base:%byte-range"
  ret i64 17
}

define i64 @"scheme.base:__init_186"() {
entry:
  %t8483 = ptrtoint ptr @"clo.scheme.base:code:open-input-bytevector" to i64
  %t8484 = or i64 %t8483, 4
  %t8485 = call i64 @rt_root_slot(ptr @"scheme.base:open-input-bytevector", i64 %t8484)
  store i64 %t8485, ptr @"scheme.base:open-input-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_187"() {
entry:
  %t8490 = ptrtoint ptr @"clo.scheme.base:code:open-output-bytevector" to i64
  %t8491 = or i64 %t8490, 4
  %t8492 = call i64 @rt_root_slot(ptr @"scheme.base:open-output-bytevector", i64 %t8491)
  store i64 %t8492, ptr @"scheme.base:open-output-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_188"() {
entry:
  %t8524 = ptrtoint ptr @"clo.scheme.base:code:get-output-bytevector" to i64
  %t8525 = or i64 %t8524, 4
  %t8526 = call i64 @rt_root_slot(ptr @"scheme.base:get-output-bytevector", i64 %t8525)
  store i64 %t8526, ptr @"scheme.base:get-output-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_189"() {
entry:
  %t8590 = ptrtoint ptr @"clo.scheme.base:code:%byte-compact!" to i64
  %t8591 = or i64 %t8590, 4
  %t8592 = call i64 @rt_root_slot(ptr @"scheme.base:%byte-compact!", i64 %t8591)
  store i64 %t8592, ptr @"scheme.base:%byte-compact!"
  ret i64 17
}

define i64 @"scheme.base:__init_190"() {
entry:
  %t8614 = ptrtoint ptr @"clo.scheme.base:code:%byte-has?" to i64
  %t8615 = or i64 %t8614, 4
  %t8616 = call i64 @rt_root_slot(ptr @"scheme.base:%byte-has?", i64 %t8615)
  store i64 %t8616, ptr @"scheme.base:%byte-has?"
  ret i64 17
}

define i64 @"scheme.base:__init_191"() {
entry:
  %t8635 = ptrtoint ptr @"clo.scheme.base:code:%byte-at-eof?" to i64
  %t8636 = or i64 %t8635, 4
  %t8637 = call i64 @rt_root_slot(ptr @"scheme.base:%byte-at-eof?", i64 %t8636)
  store i64 %t8637, ptr @"scheme.base:%byte-at-eof?"
  ret i64 17
}

define i64 @"scheme.base:__init_192"() {
entry:
  %t8692 = ptrtoint ptr @"clo.scheme.base:code:read-u8" to i64
  %t8693 = or i64 %t8692, 4
  %t8694 = call i64 @rt_root_slot(ptr @"scheme.base:read-u8", i64 %t8693)
  store i64 %t8694, ptr @"scheme.base:read-u8"
  ret i64 17
}

define i64 @"scheme.base:__init_193"() {
entry:
  %t8731 = ptrtoint ptr @"clo.scheme.base:code:peek-u8" to i64
  %t8732 = or i64 %t8731, 4
  %t8733 = call i64 @rt_root_slot(ptr @"scheme.base:peek-u8", i64 %t8732)
  store i64 %t8733, ptr @"scheme.base:peek-u8"
  ret i64 17
}

define i64 @"scheme.base:__init_194"() {
entry:
  %t8848 = ptrtoint ptr @"clo.scheme.base:code:read-bytevector" to i64
  %t8849 = or i64 %t8848, 4
  %t8850 = call i64 @rt_root_slot(ptr @"scheme.base:read-bytevector", i64 %t8849)
  store i64 %t8850, ptr @"scheme.base:read-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_195"() {
entry:
  %t9073 = ptrtoint ptr @"clo.scheme.base:code:read-bytevector!" to i64
  %t9074 = or i64 %t9073, 4
  %t9075 = call i64 @rt_root_slot(ptr @"scheme.base:read-bytevector!", i64 %t9074)
  store i64 %t9075, ptr @"scheme.base:read-bytevector!"
  ret i64 17
}

define i64 @"scheme.base:__init_196"() {
entry:
  %t9120 = ptrtoint ptr @"clo.scheme.base:code:%byte-reserve!" to i64
  %t9121 = or i64 %t9120, 4
  %t9122 = call i64 @rt_root_slot(ptr @"scheme.base:%byte-reserve!", i64 %t9121)
  store i64 %t9122, ptr @"scheme.base:%byte-reserve!"
  ret i64 17
}

define i64 @"scheme.base:__init_197"() {
entry:
  %t9128 = ptrtoint ptr @"clo.scheme.base:code:%binary-file-handle" to i64
  %t9129 = or i64 %t9128, 4
  %t9130 = call i64 @rt_root_slot(ptr @"scheme.base:%binary-file-handle", i64 %t9129)
  store i64 %t9130, ptr @"scheme.base:%binary-file-handle"
  ret i64 17
}

define i64 @"scheme.base:__init_198"() {
entry:
  %t9337 = ptrtoint ptr @"clo.scheme.base:code:write-u8" to i64
  %t9338 = or i64 %t9337, 4
  %t9339 = call i64 @rt_root_slot(ptr @"scheme.base:write-u8", i64 %t9338)
  store i64 %t9339, ptr @"scheme.base:write-u8"
  ret i64 17
}

define i64 @"scheme.base:__init_199"() {
entry:
  %t9510 = ptrtoint ptr @"clo.scheme.base:code:write-bytevector" to i64
  %t9511 = or i64 %t9510, 4
  %t9512 = call i64 @rt_root_slot(ptr @"scheme.base:write-bytevector", i64 %t9511)
  store i64 %t9512, ptr @"scheme.base:write-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_200"() {
entry:
  %t9549 = ptrtoint ptr @"clo.scheme.base:code:string->utf8" to i64
  %t9550 = or i64 %t9549, 4
  %t9551 = call i64 @rt_root_slot(ptr @"scheme.base:string->utf8", i64 %t9550)
  store i64 %t9551, ptr @"scheme.base:string->utf8"
  ret i64 17
}

define i64 @"scheme.base:__init_201"() {
entry:
  %t9630 = ptrtoint ptr @"clo.scheme.base:code:utf8->string" to i64
  %t9631 = or i64 %t9630, 4
  %t9632 = call i64 @rt_root_slot(ptr @"scheme.base:utf8->string", i64 %t9631)
  store i64 %t9632, ptr @"scheme.base:utf8->string"
  ret i64 17
}

define i64 @"scheme.base:__init_202"() {
entry:
  %t9633 = call i64 @rt_root_slot(ptr @"scheme.base:%stdout-port", i64 1)
  store i64 %t9633, ptr @"scheme.base:%stdout-port"
  ret i64 17
}

define i64 @"scheme.base:__init_203"() {
entry:
  %t9634 = call i64 @rt_root_slot(ptr @"scheme.base:%stderr-port", i64 1)
  store i64 %t9634, ptr @"scheme.base:%stderr-port"
  ret i64 17
}

define i64 @"scheme.base:__init_204"() {
entry:
  %t9635 = call i64 @rt_root_slot(ptr @"scheme.base:%stdin-port", i64 1)
  store i64 %t9635, ptr @"scheme.base:%stdin-port"
  ret i64 17
}

define i64 @"scheme.base:__init_205"() {
entry:
  %t9692 = ptrtoint ptr @"clo.scheme.base:code:current-output-port" to i64
  %t9693 = or i64 %t9692, 4
  %t9694 = call i64 @rt_root_slot(ptr @"scheme.base:current-output-port", i64 %t9693)
  store i64 %t9694, ptr @"scheme.base:current-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_206"() {
entry:
  %t9742 = ptrtoint ptr @"clo.scheme.base:code:current-error-port" to i64
  %t9743 = or i64 %t9742, 4
  %t9744 = call i64 @rt_root_slot(ptr @"scheme.base:current-error-port", i64 %t9743)
  store i64 %t9744, ptr @"scheme.base:current-error-port"
  ret i64 17
}

define i64 @"scheme.base:__init_207"() {
entry:
  %t9810 = ptrtoint ptr @"clo.scheme.base:code:current-input-port" to i64
  %t9811 = or i64 %t9810, 4
  %t9812 = call i64 @rt_root_slot(ptr @"scheme.base:current-input-port", i64 %t9811)
  store i64 %t9812, ptr @"scheme.base:current-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_208"() {
entry:
  %t9850 = ptrtoint ptr @"clo.scheme.base:code:call-with-port" to i64
  %t9851 = or i64 %t9850, 4
  %t9852 = call i64 @rt_root_slot(ptr @"scheme.base:call-with-port", i64 %t9851)
  store i64 %t9852, ptr @"scheme.base:call-with-port"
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

