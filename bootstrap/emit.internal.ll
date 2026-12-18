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
@"clo.emit.internal:code:list" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:list" to i64)], align 8
@.str.proc.2 = private unnamed_addr constant [5 x i8] c"caar\00"
@.proc.3 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.2, ptr null, i64 0 }
@"clo.emit.internal:code:caar" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:caar" to i64)], align 8
@.str.proc.4 = private unnamed_addr constant [5 x i8] c"cadr\00"
@.proc.5 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.4, ptr null, i64 0 }
@"clo.emit.internal:code:cadr" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:cadr" to i64)], align 8
@.str.proc.6 = private unnamed_addr constant [5 x i8] c"cdar\00"
@.proc.7 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.6, ptr null, i64 0 }
@"clo.emit.internal:code:cdar" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:cdar" to i64)], align 8
@.str.proc.8 = private unnamed_addr constant [5 x i8] c"cddr\00"
@.proc.9 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.8, ptr null, i64 0 }
@"clo.emit.internal:code:cddr" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:cddr" to i64)], align 8
@.str.proc.10 = private unnamed_addr constant [6 x i8] c"caaar\00"
@.proc.11 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.10, ptr null, i64 0 }
@"clo.emit.internal:code:caaar" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:caaar" to i64)], align 8
@.str.proc.12 = private unnamed_addr constant [6 x i8] c"caadr\00"
@.proc.13 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.12, ptr null, i64 0 }
@"clo.emit.internal:code:caadr" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:caadr" to i64)], align 8
@.str.proc.14 = private unnamed_addr constant [6 x i8] c"cadar\00"
@.proc.15 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.14, ptr null, i64 0 }
@"clo.emit.internal:code:cadar" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:cadar" to i64)], align 8
@.str.proc.16 = private unnamed_addr constant [6 x i8] c"caddr\00"
@.proc.17 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.16, ptr null, i64 0 }
@"clo.emit.internal:code:caddr" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:caddr" to i64)], align 8
@.str.proc.18 = private unnamed_addr constant [6 x i8] c"cdaar\00"
@.proc.19 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.18, ptr null, i64 0 }
@"clo.emit.internal:code:cdaar" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:cdaar" to i64)], align 8
@.str.proc.20 = private unnamed_addr constant [6 x i8] c"cdadr\00"
@.proc.21 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.20, ptr null, i64 0 }
@"clo.emit.internal:code:cdadr" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:cdadr" to i64)], align 8
@.str.proc.22 = private unnamed_addr constant [6 x i8] c"cddar\00"
@.proc.23 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.22, ptr null, i64 0 }
@"clo.emit.internal:code:cddar" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:cddar" to i64)], align 8
@.str.proc.24 = private unnamed_addr constant [6 x i8] c"cdddr\00"
@.proc.25 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.24, ptr null, i64 0 }
@"clo.emit.internal:code:cdddr" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:cdddr" to i64)], align 8
@.str.proc.26 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.27 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.26, ptr null, i64 0 }
@.str.proc.28 = private unnamed_addr constant [7 x i8] c"length\00"
@.proc.29 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.28, ptr null, i64 0 }
@"clo.emit.internal:code_485" = private constant [2 x i64] [i64 ptrtoint (ptr @"emit.internal:code_485" to i64), i64 ptrtoint (ptr getelementptr (i8, ptr @"clo.emit.internal:code_485", i64 4) to i64)], align 8
@"clo.emit.internal:code:length" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:length" to i64)], align 8
@.str.proc.30 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.31 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.30, ptr null, i64 0 }
@.str.proc.32 = private unnamed_addr constant [8 x i8] c"reverse\00"
@.proc.33 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.32, ptr null, i64 0 }
@"clo.emit.internal:code_492" = private constant [2 x i64] [i64 ptrtoint (ptr @"emit.internal:code_492" to i64), i64 ptrtoint (ptr getelementptr (i8, ptr @"clo.emit.internal:code_492", i64 4) to i64)], align 8
@"clo.emit.internal:code:reverse" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:reverse" to i64)], align 8
@.str.proc.34 = private unnamed_addr constant [7 x i8] c"filter\00"
@.proc.35 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.34, ptr null, i64 0 }
@"clo.emit.internal:code:filter" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:filter" to i64)], align 8
@.str.proc.36 = private unnamed_addr constant [11 x i8] c"fold-right\00"
@.proc.37 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.36, ptr null, i64 0 }
@"clo.emit.internal:code:fold-right" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:fold-right" to i64)], align 8
@.str.proc.38 = private unnamed_addr constant [7 x i8] c"cadddr\00"
@.proc.39 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.38, ptr null, i64 0 }
@"clo.emit.internal:code:cadddr" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:cadddr" to i64)], align 8
@.str.proc.40 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.41 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.40, ptr null, i64 0 }
@.str.proc.42 = private unnamed_addr constant [5 x i8] c"iota\00"
@.proc.43 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.42, ptr null, i64 0 }
@"clo.emit.internal:code:iota" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:iota" to i64)], align 8
@.str.proc.44 = private unnamed_addr constant [5 x i8] c"void\00"
@.proc.45 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.44, ptr null, i64 0 }
@"clo.emit.internal:code:void" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:void" to i64)], align 8
@.str.proc.46 = private unnamed_addr constant [16 x i8] c"%digit-in-radix\00"
@.proc.47 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.46, ptr null, i64 0 }
@"clo.emit.internal:code:%digit-in-radix" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:%digit-in-radix" to i64)], align 8
@.str.proc.48 = private unnamed_addr constant [14 x i8] c"%radix-digits\00"
@.proc.49 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.48, ptr null, i64 0 }
@"clo.emit.internal:code:%radix-digits" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:%radix-digits" to i64)], align 8
@.str.proc.50 = private unnamed_addr constant [13 x i8] c"%string->int\00"
@.proc.51 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.50, ptr null, i64 0 }
@"clo.emit.internal:code:%string->int" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:%string->int" to i64)], align 8
@.str.proc.52 = private unnamed_addr constant [11 x i8] c"%unwind-to\00"
@.proc.53 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.52, ptr null, i64 0 }
@"clo.emit.internal:code:%unwind-to" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:%unwind-to" to i64)], align 8
@.str.proc.54 = private unnamed_addr constant [12 x i8] c"unwind-all!\00"
@.proc.55 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.54, ptr null, i64 0 }
@"clo.emit.internal:code:unwind-all!" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:unwind-all!" to i64)], align 8
@.str.proc.56 = private unnamed_addr constant [13 x i8] c"dynamic-wind\00"
@.proc.57 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.56, ptr null, i64 0 }
@"clo.emit.internal:code:dynamic-wind" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:dynamic-wind" to i64)], align 8
@.str.proc.58 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.59 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.58, ptr null, i64 0 }
@.str.proc.60 = private unnamed_addr constant [13 x i8] c"list->vector\00"
@.proc.61 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.60, ptr null, i64 0 }
@"clo.emit.internal:code:list->vector" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:list->vector" to i64)], align 8
@.str.proc.62 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.63 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.62, ptr null, i64 0 }
@.str.proc.64 = private unnamed_addr constant [17 x i8] c"list->bytevector\00"
@.proc.65 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.64, ptr null, i64 0 }
@"clo.emit.internal:code:list->bytevector" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:list->bytevector" to i64)], align 8
@.str.proc.66 = private unnamed_addr constant [7 x i8] c"values\00"
@.proc.67 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.66, ptr null, i64 0 }
@"clo.emit.internal:code:values" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:values" to i64)], align 8
@.str.proc.68 = private unnamed_addr constant [17 x i8] c"call-with-values\00"
@.proc.69 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.68, ptr null, i64 0 }
@"clo.emit.internal:code:call-with-values" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:call-with-values" to i64)], align 8
@.str.proc.70 = private unnamed_addr constant [7 x i8] c"rd-ws?\00"
@.proc.71 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.70, ptr null, i64 0 }
@"clo.emit.internal:code:rd-ws?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-ws?" to i64)], align 8
@.str.proc.72 = private unnamed_addr constant [10 x i8] c"rd-digit?\00"
@.proc.73 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.72, ptr null, i64 0 }
@"clo.emit.internal:code:rd-digit?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-digit?" to i64)], align 8
@.str.proc.74 = private unnamed_addr constant [10 x i8] c"rd-delim?\00"
@.proc.75 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.74, ptr null, i64 0 }
@"clo.emit.internal:code:rd-delim?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-delim?" to i64)], align 8
@.str.proc.76 = private unnamed_addr constant [13 x i8] c"rd-fail-code\00"
@.proc.77 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.76, ptr null, i64 0 }
@"clo.emit.internal:code:rd-fail-code" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-fail-code" to i64)], align 8
@.str.proc.78 = private unnamed_addr constant [9 x i8] c"rd-fail?\00"
@.proc.79 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.78, ptr null, i64 0 }
@"clo.emit.internal:code:rd-fail?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-fail?" to i64)], align 8
@.str.proc.80 = private unnamed_addr constant [12 x i8] c"rd-fail-pos\00"
@.proc.81 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.80, ptr null, i64 0 }
@"clo.emit.internal:code:rd-fail-pos" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-fail-pos" to i64)], align 8
@.str.proc.82 = private unnamed_addr constant [8 x i8] c"rd-fail\00"
@.proc.83 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.82, ptr null, i64 0 }
@"clo.emit.internal:code:rd-fail" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-fail" to i64)], align 8
@.str.proc.84 = private unnamed_addr constant [9 x i8] c"rd-state\00"
@.proc.85 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.84, ptr null, i64 0 }
@"clo.emit.internal:code:rd-state" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-state" to i64)], align 8
@.str.proc.86 = private unnamed_addr constant [19 x i8] c"rd-state-from-cell\00"
@.proc.87 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.86, ptr null, i64 0 }
@"clo.emit.internal:code:rd-state-from-cell" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-state-from-cell" to i64)], align 8
@.str.proc.88 = private unnamed_addr constant [15 x i8] c"rd-state-child\00"
@.proc.89 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.88, ptr null, i64 0 }
@"clo.emit.internal:code:rd-state-child" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-state-child" to i64)], align 8
@.str.proc.90 = private unnamed_addr constant [9 x i8] c"rd-fold?\00"
@.proc.91 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.90, ptr null, i64 0 }
@"clo.emit.internal:code:rd-fold?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-fold?" to i64)], align 8
@.str.proc.92 = private unnamed_addr constant [13 x i8] c"rd-set-fold!\00"
@.proc.93 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.92, ptr null, i64 0 }
@"clo.emit.internal:code:rd-set-fold!" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-set-fold!" to i64)], align 8
@.str.proc.94 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.95 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.94, ptr null, i64 0 }
@.str.proc.96 = private unnamed_addr constant [13 x i8] c"rd-match-at?\00"
@.proc.97 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.96, ptr null, i64 0 }
@"clo.emit.internal:code:rd-match-at?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-match-at?" to i64)], align 8
@.str.proc.98 = private unnamed_addr constant [17 x i8] c"rd-directive-end\00"
@.proc.99 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.98, ptr null, i64 0 }
@"clo.emit.internal:code:rd-directive-end" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-directive-end" to i64)], align 8
@.str.proc.100 = private unnamed_addr constant [13 x i8] c"rd-skip-line\00"
@.proc.101 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.100, ptr null, i64 0 }
@"clo.emit.internal:code:rd-skip-line" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-skip-line" to i64)], align 8
@.str.proc.102 = private unnamed_addr constant [15 x i8] c"rd-block-open?\00"
@.proc.103 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.102, ptr null, i64 0 }
@"clo.emit.internal:code:rd-block-open?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-block-open?" to i64)], align 8
@.str.proc.104 = private unnamed_addr constant [14 x i8] c"rd-skip-block\00"
@.proc.105 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.104, ptr null, i64 0 }
@"clo.emit.internal:code:rd-skip-block" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-skip-block" to i64)], align 8
@.str.proc.106 = private unnamed_addr constant [11 x i8] c"rd-skip-ws\00"
@.proc.107 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.106, ptr null, i64 0 }
@.str.lit.108 = private unnamed_addr constant [12 x i8] c"#!fold-case\00"
@.str.obj.109 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 11, i64 11, ptr @.str.lit.108, ptr null }, align 8
@.str.lit.110 = private unnamed_addr constant [15 x i8] c"#!no-fold-case\00"
@.str.obj.111 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 14, i64 14, ptr @.str.lit.110, ptr null }, align 8
@"clo.emit.internal:code:rd-skip-ws" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-skip-ws" to i64)], align 8
@.str.proc.112 = private unnamed_addr constant [13 x i8] c"rd-token-end\00"
@.proc.113 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.112, ptr null, i64 0 }
@"clo.emit.internal:code:rd-token-end" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-token-end" to i64)], align 8
@.str.proc.114 = private unnamed_addr constant [15 x i8] c"rd-all-digits?\00"
@.proc.115 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.114, ptr null, i64 0 }
@"clo.emit.internal:code:rd-all-digits?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-all-digits?" to i64)], align 8
@.str.proc.116 = private unnamed_addr constant [12 x i8] c"rd-numeric?\00"
@.proc.117 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.116, ptr null, i64 0 }
@"clo.emit.internal:code:rd-numeric?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-numeric?" to i64)], align 8
@.str.proc.118 = private unnamed_addr constant [10 x i8] c"rd-digits\00"
@.proc.119 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.118, ptr null, i64 0 }
@"clo.emit.internal:code:rd-digits" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-digits" to i64)], align 8
@.str.proc.120 = private unnamed_addr constant [14 x i8] c"rd-digits-neg\00"
@.proc.121 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.120, ptr null, i64 0 }
@"clo.emit.internal:code:rd-digits-neg" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-digits-neg" to i64)], align 8
@.str.proc.122 = private unnamed_addr constant [13 x i8] c"rd-parse-int\00"
@.proc.123 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.122, ptr null, i64 0 }
@"clo.emit.internal:code:rd-parse-int" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-parse-int" to i64)], align 8
@.str.proc.124 = private unnamed_addr constant [12 x i8] c"rd-dotchar?\00"
@.proc.125 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.124, ptr null, i64 0 }
@"clo.emit.internal:code:rd-dotchar?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-dotchar?" to i64)], align 8
@.str.proc.126 = private unnamed_addr constant [13 x i8] c"rd-exp-char?\00"
@.proc.127 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.126, ptr null, i64 0 }
@"clo.emit.internal:code:rd-exp-char?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-exp-char?" to i64)], align 8
@.str.proc.128 = private unnamed_addr constant [14 x i8] c"rd-sign-char?\00"
@.proc.129 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.128, ptr null, i64 0 }
@"clo.emit.internal:code:rd-sign-char?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-sign-char?" to i64)], align 8
@.str.proc.130 = private unnamed_addr constant [15 x i8] c"rd-scan-digits\00"
@.proc.131 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.130, ptr null, i64 0 }
@"clo.emit.internal:code:rd-scan-digits" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-scan-digits" to i64)], align 8
@.str.proc.132 = private unnamed_addr constant [11 x i8] c"rd-flonum?\00"
@.proc.133 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.132, ptr null, i64 0 }
@"clo.emit.internal:code:rd-flonum?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-flonum?" to i64)], align 8
@.str.proc.134 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.135 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.134, ptr null, i64 0 }
@.str.proc.136 = private unnamed_addr constant [8 x i8] c"rd-ci=?\00"
@.proc.137 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.136, ptr null, i64 0 }
@"clo.emit.internal:code:rd-ci=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-ci=?" to i64)], align 8
@.str.proc.138 = private unnamed_addr constant [13 x i8] c"rd-nonfinite\00"
@.proc.139 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.138, ptr null, i64 0 }
@.str.lit.140 = private unnamed_addr constant [7 x i8] c"+inf.0\00"
@.str.obj.141 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 6, i64 6, ptr @.str.lit.140, ptr null }, align 8
@.str.lit.142 = private unnamed_addr constant [4 x i8] c"inf\00"
@.str.obj.143 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 3, i64 3, ptr @.str.lit.142, ptr null }, align 8
@.str.lit.144 = private unnamed_addr constant [7 x i8] c"-inf.0\00"
@.str.obj.145 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 6, i64 6, ptr @.str.lit.144, ptr null }, align 8
@.str.lit.146 = private unnamed_addr constant [5 x i8] c"-inf\00"
@.str.obj.147 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 4, i64 4, ptr @.str.lit.146, ptr null }, align 8
@.str.lit.148 = private unnamed_addr constant [7 x i8] c"+nan.0\00"
@.str.obj.149 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 6, i64 6, ptr @.str.lit.148, ptr null }, align 8
@.str.lit.150 = private unnamed_addr constant [4 x i8] c"nan\00"
@.str.obj.151 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 3, i64 3, ptr @.str.lit.150, ptr null }, align 8
@"clo.emit.internal:code:rd-nonfinite" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-nonfinite" to i64)], align 8
@.str.proc.152 = private unnamed_addr constant [16 x i8] c"rd-radix-letter\00"
@.proc.153 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.152, ptr null, i64 0 }
@"clo.emit.internal:code:rd-radix-letter" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-radix-letter" to i64)], align 8
@.str.proc.154 = private unnamed_addr constant [20 x i8] c"rd-exactness-letter\00"
@.proc.155 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.154, ptr null, i64 0 }
@"clo.emit.internal:code:rd-exactness-letter" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-exactness-letter" to i64)], align 8
@.str.proc.156 = private unnamed_addr constant [17 x i8] c"rd-scan-prefixes\00"
@.proc.157 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.156, ptr null, i64 0 }
@"clo.emit.internal:code:rd-scan-prefixes" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-scan-prefixes" to i64)], align 8
@.str.proc.158 = private unnamed_addr constant [14 x i8] c"rd-radix-scan\00"
@.proc.159 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.158, ptr null, i64 0 }
@"clo.emit.internal:code:rd-radix-scan" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-radix-scan" to i64)], align 8
@.str.proc.160 = private unnamed_addr constant [18 x i8] c"rd-rational-body?\00"
@.proc.161 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.160, ptr null, i64 0 }
@"clo.emit.internal:code:rd-rational-body?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-rational-body?" to i64)], align 8
@.str.proc.162 = private unnamed_addr constant [19 x i8] c"rd-exactness-apply\00"
@.proc.163 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.162, ptr null, i64 0 }
@.str.sym.164 = private unnamed_addr constant [12 x i8] c"rd-rational\00"
@.sym.slot.165 = private global i64 0, align 8
@"clo.emit.internal:code:rd-exactness-apply" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-exactness-apply" to i64)], align 8
@.str.proc.166 = private unnamed_addr constant [15 x i8] c"rd-body-number\00"
@.proc.167 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.166, ptr null, i64 0 }
@.str.sym.168 = private unnamed_addr constant [16 x i8] c"rd-not-a-number\00"
@.sym.slot.169 = private global i64 0, align 8
@.str.sym.170 = private unnamed_addr constant [14 x i8] c"rd-bad-number\00"
@.sym.slot.171 = private global i64 0, align 8
@"clo.emit.internal:code:rd-body-number" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-body-number" to i64)], align 8
@.str.proc.172 = private unnamed_addr constant [10 x i8] c"rd-number\00"
@.proc.173 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.172, ptr null, i64 0 }
@"clo.emit.internal:code:rd-number" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-number" to i64)], align 8
@.str.proc.174 = private unnamed_addr constant [17 x i8] c"rd-number-start?\00"
@.proc.175 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.174, ptr null, i64 0 }
@"clo.emit.internal:code:rd-number-start?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-number-start?" to i64)], align 8
@.str.proc.176 = private unnamed_addr constant [18 x i8] c"rd-number-reason?\00"
@.proc.177 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.176, ptr null, i64 0 }
@"clo.emit.internal:code:rd-number-reason?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-number-reason?" to i64)], align 8
@.str.proc.178 = private unnamed_addr constant [13 x i8] c"rd-fold-char\00"
@.proc.179 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.178, ptr null, i64 0 }
@"clo.emit.internal:code:rd-fold-char" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-fold-char" to i64)], align 8
@.str.proc.180 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.181 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.180, ptr null, i64 0 }
@.str.proc.182 = private unnamed_addr constant [14 x i8] c"rd-fold-token\00"
@.proc.183 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.182, ptr null, i64 0 }
@"clo.emit.internal:code:rd-fold-token" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-fold-token" to i64)], align 8
@.str.proc.184 = private unnamed_addr constant [8 x i8] c"rd-atom\00"
@.proc.185 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.184, ptr null, i64 0 }
@.str.sym.186 = private unnamed_addr constant [14 x i8] c"rd-unexpected\00"
@.sym.slot.187 = private global i64 0, align 8
@"clo.emit.internal:code:rd-atom" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-atom" to i64)], align 8
@.str.proc.188 = private unnamed_addr constant [12 x i8] c"rd-token-at\00"
@.proc.189 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.188, ptr null, i64 0 }
@.str.lit.190 = private unnamed_addr constant [1 x i8] c"\00"
@.str.obj.191 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 0, i64 0, ptr @.str.lit.190, ptr null }, align 8
@"clo.emit.internal:code:rd-token-at" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-token-at" to i64)], align 8
@.str.proc.192 = private unnamed_addr constant [13 x i8] c"rd-hex-digit\00"
@.proc.193 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.192, ptr null, i64 0 }
@"clo.emit.internal:code:rd-hex-digit" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-hex-digit" to i64)], align 8
@.str.proc.194 = private unnamed_addr constant [14 x i8] c"rd-hex-digit?\00"
@.proc.195 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.194, ptr null, i64 0 }
@"clo.emit.internal:code:rd-hex-digit?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-hex-digit?" to i64)], align 8
@.str.proc.196 = private unnamed_addr constant [7 x i8] c"rd-hex\00"
@.proc.197 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.196, ptr null, i64 0 }
@"clo.emit.internal:code:rd-hex" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-hex" to i64)], align 8
@.str.proc.198 = private unnamed_addr constant [11 x i8] c"rd-str-esc\00"
@.proc.199 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.198, ptr null, i64 0 }
@"clo.emit.internal:code:rd-str-esc" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-str-esc" to i64)], align 8
@.str.proc.200 = private unnamed_addr constant [13 x i8] c"rd-intraline\00"
@.proc.201 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.200, ptr null, i64 0 }
@"clo.emit.internal:code:rd-intraline" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-intraline" to i64)], align 8
@.str.proc.202 = private unnamed_addr constant [21 x i8] c"rd-line-continuation\00"
@.proc.203 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.202, ptr null, i64 0 }
@"clo.emit.internal:code:rd-line-continuation" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-line-continuation" to i64)], align 8
@.str.proc.204 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.205 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.204, ptr null, i64 0 }
@.str.sym.206 = private unnamed_addr constant [23 x i8] c"rd-unterminated-string\00"
@.sym.slot.207 = private global i64 0, align 8
@.str.proc.208 = private unnamed_addr constant [10 x i8] c"rd-string\00"
@.proc.209 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.208, ptr null, i64 0 }
@"clo.emit.internal:code:rd-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-string" to i64)], align 8
@.str.proc.210 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.211 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.210, ptr null, i64 0 }
@.str.proc.212 = private unnamed_addr constant [14 x i8] c"rd-label-find\00"
@.proc.213 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.212, ptr null, i64 0 }
@"clo.emit.internal:code:rd-label-find" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-label-find" to i64)], align 8
@.str.proc.214 = private unnamed_addr constant [14 x i8] c"rd-label-add!\00"
@.proc.215 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.214, ptr null, i64 0 }
@.str.sym.216 = private unnamed_addr constant [8 x i8] c"pending\00"
@.sym.slot.217 = private global i64 0, align 8
@"clo.emit.internal:code:rd-label-add!" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-label-add!" to i64)], align 8
@.str.proc.218 = private unnamed_addr constant [15 x i8] c"rd-placeholder\00"
@.proc.219 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.218, ptr null, i64 0 }
@"clo.emit.internal:code:rd-placeholder" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-placeholder" to i64)], align 8
@.str.proc.220 = private unnamed_addr constant [16 x i8] c"rd-placeholder?\00"
@.proc.221 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.220, ptr null, i64 0 }
@"clo.emit.internal:code:rd-placeholder?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-placeholder?" to i64)], align 8
@.str.proc.222 = private unnamed_addr constant [21 x i8] c"rd-placeholder-entry\00"
@.proc.223 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.222, ptr null, i64 0 }
@"clo.emit.internal:code:rd-placeholder-entry" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-placeholder-entry" to i64)], align 8
@.str.proc.224 = private unnamed_addr constant [9 x i8] c"rd-seen?\00"
@.proc.225 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.224, ptr null, i64 0 }
@"clo.emit.internal:code:rd-seen?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-seen?" to i64)], align 8
@.str.proc.226 = private unnamed_addr constant [14 x i8] c"rd-label-scan\00"
@.proc.227 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.226, ptr null, i64 0 }
@"clo.emit.internal:code:rd-label-scan" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-label-scan" to i64)], align 8
@.str.proc.228 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.229 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.228, ptr null, i64 0 }
@.str.proc.230 = private unnamed_addr constant [11 x i8] c"rd-resolve\00"
@.proc.231 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.230, ptr null, i64 0 }
@"clo.emit.internal:code:rd-resolve" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-resolve" to i64)], align 8
@.str.proc.232 = private unnamed_addr constant [10 x i8] c"rd-finish\00"
@.proc.233 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.232, ptr null, i64 0 }
@"clo.emit.internal:code:rd-finish" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-finish" to i64)], align 8
@.str.proc.234 = private unnamed_addr constant [9 x i8] c"rd-label\00"
@.proc.235 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.234, ptr null, i64 0 }
@.str.sym.236 = private unnamed_addr constant [9 x i8] c"rd-label\00"
@.sym.slot.237 = private global i64 0, align 8
@.str.sym.238 = private unnamed_addr constant [19 x i8] c"rd-label-duplicate\00"
@.sym.slot.239 = private global i64 0, align 8
@.str.sym.240 = private unnamed_addr constant [14 x i8] c"rd-label-self\00"
@.sym.slot.241 = private global i64 0, align 8
@.str.sym.242 = private unnamed_addr constant [5 x i8] c"done\00"
@.sym.slot.243 = private global i64 0, align 8
@.str.sym.244 = private unnamed_addr constant [20 x i8] c"rd-label-unresolved\00"
@.sym.slot.245 = private global i64 0, align 8
@"clo.emit.internal:code:rd-label" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-label" to i64)], align 8
@.str.proc.246 = private unnamed_addr constant [8 x i8] c"rd-hash\00"
@.proc.247 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.246, ptr null, i64 0 }
@.str.sym.248 = private unnamed_addr constant [7 x i8] c"rd-eof\00"
@.sym.slot.249 = private global i64 0, align 8
@.str.lit.250 = private unnamed_addr constant [2 x i8] c"t\00"
@.str.obj.251 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 1, i64 1, ptr @.str.lit.250, ptr null }, align 8
@.str.lit.252 = private unnamed_addr constant [5 x i8] c"true\00"
@.str.obj.253 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 4, i64 4, ptr @.str.lit.252, ptr null }, align 8
@.str.lit.254 = private unnamed_addr constant [2 x i8] c"f\00"
@.str.obj.255 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 1, i64 1, ptr @.str.lit.254, ptr null }, align 8
@.str.lit.256 = private unnamed_addr constant [6 x i8] c"false\00"
@.str.obj.257 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 5, i64 5, ptr @.str.lit.256, ptr null }, align 8
@.str.sym.258 = private unnamed_addr constant [14 x i8] c"rd-hash-token\00"
@.sym.slot.259 = private global i64 0, align 8
@"clo.emit.internal:code:rd-hash" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-hash" to i64)], align 8
@.str.proc.260 = private unnamed_addr constant [13 x i8] c"rd-char-name\00"
@.proc.261 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.260, ptr null, i64 0 }
@.str.lit.262 = private unnamed_addr constant [6 x i8] c"alarm\00"
@.str.obj.263 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 5, i64 5, ptr @.str.lit.262, ptr null }, align 8
@.str.lit.264 = private unnamed_addr constant [10 x i8] c"backspace\00"
@.str.obj.265 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 9, i64 9, ptr @.str.lit.264, ptr null }, align 8
@.str.lit.266 = private unnamed_addr constant [7 x i8] c"delete\00"
@.str.obj.267 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 6, i64 6, ptr @.str.lit.266, ptr null }, align 8
@.str.lit.268 = private unnamed_addr constant [7 x i8] c"escape\00"
@.str.obj.269 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 6, i64 6, ptr @.str.lit.268, ptr null }, align 8
@.str.lit.270 = private unnamed_addr constant [8 x i8] c"newline\00"
@.str.obj.271 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 7, i64 7, ptr @.str.lit.270, ptr null }, align 8
@.str.lit.272 = private unnamed_addr constant [5 x i8] c"null\00"
@.str.obj.273 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 4, i64 4, ptr @.str.lit.272, ptr null }, align 8
@.str.lit.274 = private unnamed_addr constant [7 x i8] c"return\00"
@.str.obj.275 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 6, i64 6, ptr @.str.lit.274, ptr null }, align 8
@.str.lit.276 = private unnamed_addr constant [6 x i8] c"space\00"
@.str.obj.277 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 5, i64 5, ptr @.str.lit.276, ptr null }, align 8
@.str.lit.278 = private unnamed_addr constant [4 x i8] c"tab\00"
@.str.obj.279 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 3, i64 3, ptr @.str.lit.278, ptr null }, align 8
@.str.lit.280 = private unnamed_addr constant [4 x i8] c"nul\00"
@.str.obj.281 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 3, i64 3, ptr @.str.lit.280, ptr null }, align 8
@.str.lit.282 = private unnamed_addr constant [8 x i8] c"altmode\00"
@.str.obj.283 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 7, i64 7, ptr @.str.lit.282, ptr null }, align 8
@.str.lit.284 = private unnamed_addr constant [4 x i8] c"esc\00"
@.str.obj.285 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 3, i64 3, ptr @.str.lit.284, ptr null }, align 8
@.str.lit.286 = private unnamed_addr constant [5 x i8] c"page\00"
@.str.obj.287 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 4, i64 4, ptr @.str.lit.286, ptr null }, align 8
@"clo.emit.internal:code:rd-char-name" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-char-name" to i64)], align 8
@.str.proc.288 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.289 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.288, ptr null, i64 0 }
@.str.proc.290 = private unnamed_addr constant [12 x i8] c"rd-char-hex\00"
@.proc.291 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.290, ptr null, i64 0 }
@"clo.emit.internal:code:rd-char-hex" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-char-hex" to i64)], align 8
@.str.proc.292 = private unnamed_addr constant [8 x i8] c"rd-char\00"
@.proc.293 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.292, ptr null, i64 0 }
@.str.sym.294 = private unnamed_addr constant [13 x i8] c"rd-char-name\00"
@.sym.slot.295 = private global i64 0, align 8
@"clo.emit.internal:code:rd-char" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-char" to i64)], align 8
@.str.proc.296 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.297 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.296, ptr null, i64 0 }
@.str.sym.298 = private unnamed_addr constant [7 x i8] c"rd-bar\00"
@.sym.slot.299 = private global i64 0, align 8
@.str.proc.300 = private unnamed_addr constant [7 x i8] c"rd-bar\00"
@.proc.301 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.300, ptr null, i64 0 }
@"clo.emit.internal:code:rd-bar" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-bar" to i64)], align 8
@.str.proc.302 = private unnamed_addr constant [9 x i8] c"rd-quote\00"
@.proc.303 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.302, ptr null, i64 0 }
@.str.sym.304 = private unnamed_addr constant [6 x i8] c"quote\00"
@.sym.slot.305 = private global i64 0, align 8
@"clo.emit.internal:code:rd-quote" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-quote" to i64)], align 8
@.str.proc.306 = private unnamed_addr constant [9 x i8] c"rd-quasi\00"
@.proc.307 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.306, ptr null, i64 0 }
@.str.sym.308 = private unnamed_addr constant [11 x i8] c"quasiquote\00"
@.sym.slot.309 = private global i64 0, align 8
@"clo.emit.internal:code:rd-quasi" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-quasi" to i64)], align 8
@.str.proc.310 = private unnamed_addr constant [11 x i8] c"rd-unquote\00"
@.proc.311 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.310, ptr null, i64 0 }
@.str.sym.312 = private unnamed_addr constant [17 x i8] c"unquote-splicing\00"
@.sym.slot.313 = private global i64 0, align 8
@.str.sym.314 = private unnamed_addr constant [8 x i8] c"unquote\00"
@.sym.slot.315 = private global i64 0, align 8
@"clo.emit.internal:code:rd-unquote" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-unquote" to i64)], align 8
@.str.proc.316 = private unnamed_addr constant [8 x i8] c"rd-dot?\00"
@.proc.317 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.316, ptr null, i64 0 }
@"clo.emit.internal:code:rd-dot?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-dot?" to i64)], align 8
@.str.proc.318 = private unnamed_addr constant [18 x i8] c"rd-append-reverse\00"
@.proc.319 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.318, ptr null, i64 0 }
@"clo.emit.internal:code:rd-append-reverse" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-append-reverse" to i64)], align 8
@.str.proc.320 = private unnamed_addr constant [18 x i8] c"rd-datum-comment?\00"
@.proc.321 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.320, ptr null, i64 0 }
@"clo.emit.internal:code:rd-datum-comment?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-datum-comment?" to i64)], align 8
@.str.proc.322 = private unnamed_addr constant [8 x i8] c"rd-list\00"
@.proc.323 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.322, ptr null, i64 0 }
@.str.sym.324 = private unnamed_addr constant [17 x i8] c"rd-block-comment\00"
@.sym.slot.325 = private global i64 0, align 8
@.str.sym.326 = private unnamed_addr constant [21 x i8] c"rd-unterminated-list\00"
@.sym.slot.327 = private global i64 0, align 8
@"clo.emit.internal:code:rd-list" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-list" to i64)], align 8
@.str.proc.328 = private unnamed_addr constant [14 x i8] c"rd-list-close\00"
@.proc.329 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.328, ptr null, i64 0 }
@"clo.emit.internal:code:rd-list-close" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-list-close" to i64)], align 8
@.str.proc.330 = private unnamed_addr constant [9 x i8] c"rd-datum\00"
@.proc.331 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.330, ptr null, i64 0 }
@"clo.emit.internal:code:rd-datum" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-datum" to i64)], align 8
@.str.proc.332 = private unnamed_addr constant [10 x i8] c"%port-rtd\00"
@.proc.333 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.332, ptr null, i64 0 }
@.str.lit.334 = private unnamed_addr constant [5 x i8] c"port\00"
@.str.obj.335 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 4, i64 4, ptr @.str.lit.334, ptr null }, align 8
@"clo.emit.internal:code:%port-rtd" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:%port-rtd" to i64)], align 8
@.str.proc.336 = private unnamed_addr constant [11 x i8] c"%make-port\00"
@.proc.337 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.336, ptr null, i64 0 }
@"clo.emit.internal:code:%make-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:%make-port" to i64)], align 8
@.str.proc.338 = private unnamed_addr constant [18 x i8] c"%make-binary-port\00"
@.proc.339 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.338, ptr null, i64 0 }
@"clo.emit.internal:code:%make-binary-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:%make-binary-port" to i64)], align 8
@.str.proc.340 = private unnamed_addr constant [10 x i8] c"%port-buf\00"
@.proc.341 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.340, ptr null, i64 0 }
@"clo.emit.internal:code:%port-buf" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:%port-buf" to i64)], align 8
@"emit.internal:__inited" = global i64 0
@"emit.internal:list" = global i64 0
@"emit.internal:caar" = global i64 0
@"emit.internal:cadr" = global i64 0
@"emit.internal:cdar" = global i64 0
@"emit.internal:cddr" = global i64 0
@"emit.internal:caaar" = global i64 0
@"emit.internal:caadr" = global i64 0
@"emit.internal:cadar" = global i64 0
@"emit.internal:caddr" = global i64 0
@"emit.internal:cdaar" = global i64 0
@"emit.internal:cdadr" = global i64 0
@"emit.internal:cddar" = global i64 0
@"emit.internal:cdddr" = global i64 0
@"emit.internal:length" = global i64 0
@"emit.internal:reverse" = global i64 0
@"emit.internal:filter" = global i64 0
@"emit.internal:fold-right" = global i64 0
@"emit.internal:cadddr" = global i64 0
@"emit.internal:iota" = global i64 0
@"emit.internal:void" = global i64 0
@"emit.internal:%digit-in-radix" = global i64 0
@"emit.internal:%radix-digits" = global i64 0
@"emit.internal:%string->int" = global i64 0
@"emit.internal:*winds*" = global i64 0
@"emit.internal:%unwind-to" = global i64 0
@"emit.internal:unwind-all!" = global i64 0
@"emit.internal:dynamic-wind" = global i64 0
@"emit.internal:list->vector" = global i64 0
@"emit.internal:list->bytevector" = global i64 0
@"emit.internal:values" = global i64 0
@"emit.internal:call-with-values" = global i64 0
@"emit.internal:rd-ws?" = global i64 0
@"emit.internal:rd-digit?" = global i64 0
@"emit.internal:rd-delim?" = global i64 0
@"emit.internal:rd-fail-code" = global i64 0
@"emit.internal:rd-fail?" = global i64 0
@"emit.internal:rd-fail-pos" = global i64 0
@"emit.internal:rd-fail" = global i64 0
@"emit.internal:rd-state" = global i64 0
@"emit.internal:rd-state-from-cell" = global i64 0
@"emit.internal:rd-state-child" = global i64 0
@"emit.internal:rd-fold?" = global i64 0
@"emit.internal:rd-set-fold!" = global i64 0
@"emit.internal:rd-match-at?" = global i64 0
@"emit.internal:rd-directive-end" = global i64 0
@"emit.internal:rd-skip-line" = global i64 0
@"emit.internal:rd-block-open?" = global i64 0
@"emit.internal:rd-skip-block" = global i64 0
@"emit.internal:rd-skip-ws" = global i64 0
@"emit.internal:rd-token-end" = global i64 0
@"emit.internal:rd-all-digits?" = global i64 0
@"emit.internal:rd-numeric?" = global i64 0
@"emit.internal:rd-digits" = global i64 0
@"emit.internal:rd-digits-neg" = global i64 0
@"emit.internal:rd-parse-int" = global i64 0
@"emit.internal:rd-dotchar?" = global i64 0
@"emit.internal:rd-exp-char?" = global i64 0
@"emit.internal:rd-sign-char?" = global i64 0
@"emit.internal:rd-scan-digits" = global i64 0
@"emit.internal:rd-flonum?" = global i64 0
@"emit.internal:rd-ci=?" = global i64 0
@"emit.internal:rd-nonfinite" = global i64 0
@"emit.internal:rd-radix-letter" = global i64 0
@"emit.internal:rd-exactness-letter" = global i64 0
@"emit.internal:rd-scan-prefixes" = global i64 0
@"emit.internal:rd-radix-scan" = global i64 0
@"emit.internal:rd-rational-body?" = global i64 0
@"emit.internal:rd-exactness-apply" = global i64 0
@"emit.internal:rd-body-number" = global i64 0
@"emit.internal:rd-number" = global i64 0
@"emit.internal:rd-number-start?" = global i64 0
@"emit.internal:rd-number-reason?" = global i64 0
@"emit.internal:rd-fold-char" = global i64 0
@"emit.internal:rd-fold-token" = global i64 0
@"emit.internal:rd-atom" = global i64 0
@"emit.internal:rd-token-at" = global i64 0
@"emit.internal:rd-hex-digit" = global i64 0
@"emit.internal:rd-hex-digit?" = global i64 0
@"emit.internal:rd-hex" = global i64 0
@"emit.internal:rd-str-esc" = global i64 0
@"emit.internal:rd-intraline" = global i64 0
@"emit.internal:rd-line-continuation" = global i64 0
@"emit.internal:rd-string" = global i64 0
@"emit.internal:rd-label-find" = global i64 0
@"emit.internal:rd-label-add!" = global i64 0
@"emit.internal:rd-placeholder" = global i64 0
@"emit.internal:rd-placeholder?" = global i64 0
@"emit.internal:rd-placeholder-entry" = global i64 0
@"emit.internal:rd-seen?" = global i64 0
@"emit.internal:rd-label-scan" = global i64 0
@"emit.internal:rd-resolve" = global i64 0
@"emit.internal:rd-finish" = global i64 0
@"emit.internal:rd-label" = global i64 0
@"emit.internal:rd-hash" = global i64 0
@"emit.internal:rd-char-name" = global i64 0
@"emit.internal:rd-char-hex" = global i64 0
@"emit.internal:rd-char" = global i64 0
@"emit.internal:rd-bar" = global i64 0
@"emit.internal:rd-quote" = global i64 0
@"emit.internal:rd-quasi" = global i64 0
@"emit.internal:rd-unquote" = global i64 0
@"emit.internal:rd-dot?" = global i64 0
@"emit.internal:rd-append-reverse" = global i64 0
@"emit.internal:rd-datum-comment?" = global i64 0
@"emit.internal:rd-list" = global i64 0
@"emit.internal:rd-list-close" = global i64 0
@"emit.internal:rd-datum" = global i64 0
@"emit.internal:%port-rtd-cell" = global i64 0
@"emit.internal:%port-rtd" = global i64 0
@"emit.internal:%make-port" = global i64 0
@"emit.internal:%make-binary-port" = global i64 0
@"emit.internal:%port-buf" = global i64 0
define fastcc i64 @"emit.internal:code:list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"min-entry:$emit.internal$ccode$clist"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  ret i64 2
}

define fastcc i64 @"emit.internal:code:caar"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"emit.internal:code:cadr"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"emit.internal:code:cdar"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"emit.internal:code:cddr"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"emit.internal:code:caaar"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t38 = icmp eq i64 %argc, 1
  br i1 %t38, label %argok12, label %arityerr11
arityerr11:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.11)
  unreachable
argok12:
  %t39 = load i64, ptr @"emit.internal:caar"
  call void @rt_check_callable(i64 %t39)
  %t40 = and i64 %t39, -8
  %t41 = inttoptr i64 %t40 to ptr
  %t42 = load i64, ptr %t41
  %t43 = inttoptr i64 %t42 to ptr
  %t44 = call fastcc i64%t43(i64 %t39, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t45 = call i64 @rt_car(i64 %t44)
  ret i64 %t45
}

define fastcc i64 @"emit.internal:code:caadr"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t49 = icmp eq i64 %argc, 1
  br i1 %t49, label %argok14, label %arityerr13
arityerr13:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.13)
  unreachable
argok14:
  %t50 = load i64, ptr @"emit.internal:cadr"
  call void @rt_check_callable(i64 %t50)
  %t51 = and i64 %t50, -8
  %t52 = inttoptr i64 %t51 to ptr
  %t53 = load i64, ptr %t52
  %t54 = inttoptr i64 %t53 to ptr
  %t55 = call fastcc i64%t54(i64 %t50, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t56 = call i64 @rt_car(i64 %t55)
  ret i64 %t56
}

define fastcc i64 @"emit.internal:code:cadar"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t60 = icmp eq i64 %argc, 1
  br i1 %t60, label %argok16, label %arityerr15
arityerr15:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.15)
  unreachable
argok16:
  %t61 = load i64, ptr @"emit.internal:cdar"
  call void @rt_check_callable(i64 %t61)
  %t62 = and i64 %t61, -8
  %t63 = inttoptr i64 %t62 to ptr
  %t64 = load i64, ptr %t63
  %t65 = inttoptr i64 %t64 to ptr
  %t66 = call fastcc i64%t65(i64 %t61, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t67 = call i64 @rt_car(i64 %t66)
  ret i64 %t67
}

define fastcc i64 @"emit.internal:code:caddr"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t71 = icmp eq i64 %argc, 1
  br i1 %t71, label %argok18, label %arityerr17
arityerr17:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.17)
  unreachable
argok18:
  %t72 = load i64, ptr @"emit.internal:cddr"
  call void @rt_check_callable(i64 %t72)
  %t73 = and i64 %t72, -8
  %t74 = inttoptr i64 %t73 to ptr
  %t75 = load i64, ptr %t74
  %t76 = inttoptr i64 %t75 to ptr
  %t77 = call fastcc i64%t76(i64 %t72, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t78 = call i64 @rt_car(i64 %t77)
  ret i64 %t78
}

define fastcc i64 @"emit.internal:code:cdaar"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t82 = icmp eq i64 %argc, 1
  br i1 %t82, label %argok20, label %arityerr19
arityerr19:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.19)
  unreachable
argok20:
  %t83 = load i64, ptr @"emit.internal:caar"
  call void @rt_check_callable(i64 %t83)
  %t84 = and i64 %t83, -8
  %t85 = inttoptr i64 %t84 to ptr
  %t86 = load i64, ptr %t85
  %t87 = inttoptr i64 %t86 to ptr
  %t88 = call fastcc i64%t87(i64 %t83, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t89 = call i64 @rt_cdr(i64 %t88)
  ret i64 %t89
}

define fastcc i64 @"emit.internal:code:cdadr"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t93 = icmp eq i64 %argc, 1
  br i1 %t93, label %argok22, label %arityerr21
arityerr21:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.21)
  unreachable
argok22:
  %t94 = load i64, ptr @"emit.internal:cadr"
  call void @rt_check_callable(i64 %t94)
  %t95 = and i64 %t94, -8
  %t96 = inttoptr i64 %t95 to ptr
  %t97 = load i64, ptr %t96
  %t98 = inttoptr i64 %t97 to ptr
  %t99 = call fastcc i64%t98(i64 %t94, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t100 = call i64 @rt_cdr(i64 %t99)
  ret i64 %t100
}

define fastcc i64 @"emit.internal:code:cddar"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t104 = icmp eq i64 %argc, 1
  br i1 %t104, label %argok24, label %arityerr23
arityerr23:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.23)
  unreachable
argok24:
  %t105 = load i64, ptr @"emit.internal:cdar"
  call void @rt_check_callable(i64 %t105)
  %t106 = and i64 %t105, -8
  %t107 = inttoptr i64 %t106 to ptr
  %t108 = load i64, ptr %t107
  %t109 = inttoptr i64 %t108 to ptr
  %t110 = call fastcc i64%t109(i64 %t105, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t111 = call i64 @rt_cdr(i64 %t110)
  ret i64 %t111
}

define fastcc i64 @"emit.internal:code:cdddr"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t115 = icmp eq i64 %argc, 1
  br i1 %t115, label %argok26, label %arityerr25
arityerr25:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.25)
  unreachable
argok26:
  %t116 = load i64, ptr @"emit.internal:cddr"
  call void @rt_check_callable(i64 %t116)
  %t117 = and i64 %t116, -8
  %t118 = inttoptr i64 %t117 to ptr
  %t119 = load i64, ptr %t118
  %t120 = inttoptr i64 %t119 to ptr
  %t121 = call fastcc i64%t120(i64 %t116, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t122 = call i64 @rt_cdr(i64 %t121)
  ret i64 %t122
}

define fastcc i64 @"emit.internal:code_485"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t126 = icmp eq i64 %argc, 2
  br i1 %t126, label %argok28, label %arityerr27
arityerr27:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.27)
  unreachable
argok28:
  %t127 = call i64 @rt_null_p(i64 %a0)
  %t128 = icmp ne i64 %t127, 1
  br i1 %t128, label %then29, label %else30
then29:
  ret i64 %a1
else30:
  %t129 = call i64 @rt_cdr(i64 %a0)
  %t130 = or i64 %a1, 8
  %t131 = and i64 %t130, 7
  %t132 = icmp eq i64 %t131, 0
  br i1 %t132, label %fixfast31, label %fixslow32
fixfast31:
  %t133 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t134 = extractvalue {i64, i1} %t133, 0
  %t135 = extractvalue {i64, i1} %t133, 1
  br i1 %t135, label %fixslow32, label %fixmerge33
fixslow32:
  %t136 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge33
fixmerge33:
  %t137 = phi i64 [ %t134, %fixfast31 ], [ %t136, %fixslow32 ]
  %t138 = musttail call fastcc i64 @"emit.internal:code_485"(i64 %self, i64 2, i64 %t129, i64 %t137, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t138
}

define fastcc i64 @"emit.internal:code:length"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t139 = icmp eq i64 %argc, 1
  br i1 %t139, label %argok35, label %arityerr34
arityerr34:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.29)
  unreachable
argok35:
  %t140 = ptrtoint ptr @"clo.emit.internal:code_485" to i64
  %t141 = or i64 %t140, 4
  %t142 = musttail call fastcc i64 @"emit.internal:code_485"(i64 %t141, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t142
}

define fastcc i64 @"emit.internal:code_492"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t146 = icmp eq i64 %argc, 2
  br i1 %t146, label %argok37, label %arityerr36
arityerr36:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.31)
  unreachable
argok37:
  %t147 = call i64 @rt_null_p(i64 %a0)
  %t148 = icmp ne i64 %t147, 1
  br i1 %t148, label %then38, label %else39
then38:
  ret i64 %a1
else39:
  %t149 = call i64 @rt_cdr(i64 %a0)
  %t150 = call i64 @rt_car(i64 %a0)
  %t151 = call i64 @rt_cons(i64 %t150, i64 %a1)
  %t152 = musttail call fastcc i64 @"emit.internal:code_492"(i64 %self, i64 2, i64 %t149, i64 %t151, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t152
}

define fastcc i64 @"emit.internal:code:reverse"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t153 = icmp eq i64 %argc, 1
  br i1 %t153, label %argok41, label %arityerr40
arityerr40:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.33)
  unreachable
argok41:
  %t154 = ptrtoint ptr @"clo.emit.internal:code_492" to i64
  %t155 = or i64 %t154, 4
  %t156 = musttail call fastcc i64 @"emit.internal:code_492"(i64 %t155, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t156
}

define fastcc i64 @"emit.internal:code:filter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t160 = icmp eq i64 %argc, 2
  br i1 %t160, label %argok43, label %arityerr42
arityerr42:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.35)
  unreachable
argok43:
  %t161 = call i64 @rt_null_p(i64 %a1)
  %t162 = icmp ne i64 %t161, 1
  br i1 %t162, label %then44, label %else45
then44:
  ret i64 2
else45:
  %t163 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t164 = and i64 %a0, -8
  %t165 = inttoptr i64 %t164 to ptr
  %t166 = load i64, ptr %t165
  %t167 = inttoptr i64 %t166 to ptr
  %t168 = call fastcc i64%t167(i64 %a0, i64 1, i64 %t163, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t169 = icmp ne i64 %t168, 1
  br i1 %t169, label %then46, label %else47
then46:
  %t170 = call i64 @rt_car(i64 %a1)
  %t171 = call i64 @rt_cdr(i64 %a1)
  %t172 = load i64, ptr @"emit.internal:filter"
  call void @rt_check_callable(i64 %t172)
  %t173 = and i64 %t172, -8
  %t174 = inttoptr i64 %t173 to ptr
  %t175 = load i64, ptr %t174
  %t176 = inttoptr i64 %t175 to ptr
  %t177 = call fastcc i64%t176(i64 %t172, i64 2, i64 %a0, i64 %t171, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t178 = call i64 @rt_cons(i64 %t170, i64 %t177)
  ret i64 %t178
else47:
  %t179 = call i64 @rt_cdr(i64 %a1)
  %t180 = load i64, ptr @"emit.internal:filter"
  call void @rt_check_callable(i64 %t180)
  %t181 = and i64 %t180, -8
  %t182 = inttoptr i64 %t181 to ptr
  %t183 = load i64, ptr %t182
  %t184 = inttoptr i64 %t183 to ptr
  %t185 = musttail call fastcc i64 %t184(i64 %t180, i64 2, i64 %a0, i64 %t179, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t185
}

define fastcc i64 @"emit.internal:code:fold-right"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t189 = icmp eq i64 %argc, 3
  br i1 %t189, label %argok49, label %arityerr48
arityerr48:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.37)
  unreachable
argok49:
  %t190 = call i64 @rt_null_p(i64 %a2)
  %t191 = icmp ne i64 %t190, 1
  br i1 %t191, label %then50, label %else51
then50:
  ret i64 %a1
else51:
  %t192 = call i64 @rt_car(i64 %a2)
  %t193 = call i64 @rt_cdr(i64 %a2)
  %t194 = load i64, ptr @"emit.internal:fold-right"
  call void @rt_check_callable(i64 %t194)
  %t195 = and i64 %t194, -8
  %t196 = inttoptr i64 %t195 to ptr
  %t197 = load i64, ptr %t196
  %t198 = inttoptr i64 %t197 to ptr
  %t199 = call fastcc i64%t198(i64 %t194, i64 3, i64 %a0, i64 %a1, i64 %t193, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  call void @rt_check_callable(i64 %a0)
  %t200 = and i64 %a0, -8
  %t201 = inttoptr i64 %t200 to ptr
  %t202 = load i64, ptr %t201
  %t203 = inttoptr i64 %t202 to ptr
  %t204 = musttail call fastcc i64 %t203(i64 %a0, i64 2, i64 %t192, i64 %t199, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t204
}

define fastcc i64 @"emit.internal:code:cadddr"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t208 = icmp eq i64 %argc, 1
  br i1 %t208, label %argok53, label %arityerr52
arityerr52:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.39)
  unreachable
argok53:
  %t209 = load i64, ptr @"emit.internal:cdddr"
  call void @rt_check_callable(i64 %t209)
  %t210 = and i64 %t209, -8
  %t211 = inttoptr i64 %t210 to ptr
  %t212 = load i64, ptr %t211
  %t213 = inttoptr i64 %t212 to ptr
  %t214 = call fastcc i64%t213(i64 %t209, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t215 = call i64 @rt_car(i64 %t214)
  ret i64 %t215
}

define fastcc i64 @"emit.internal:code_510"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t219 = icmp eq i64 %argc, 2
  br i1 %t219, label %argok55, label %arityerr54
arityerr54:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.41)
  unreachable
argok55:
  %t220 = and i64 %self, -8
  %t221 = inttoptr i64 %t220 to ptr
  %t222 = getelementptr i64, ptr %t221, i64 1
  %t223 = load i64, ptr %t222
  %t224 = or i64 %a0, %t223
  %t225 = and i64 %t224, 7
  %t226 = icmp eq i64 %t225, 0
  br i1 %t226, label %fixfast56, label %fixslow57
fixfast56:
  %t227 = icmp eq i64 %a0, %t223
  %t228 = select i1 %t227, i64 257, i64 1
  br label %fixmerge58
fixslow57:
  %t229 = call i64 @rt_num_eq(i64 %a0, i64 %t223)
  br label %fixmerge58
fixmerge58:
  %t230 = phi i64 [ %t228, %fixfast56 ], [ %t229, %fixslow57 ]
  %t231 = icmp ne i64 %t230, 1
  br i1 %t231, label %then59, label %else60
then59:
  %t232 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t232)
  %t233 = and i64 %t232, -8
  %t234 = inttoptr i64 %t233 to ptr
  %t235 = load i64, ptr %t234
  %t236 = inttoptr i64 %t235 to ptr
  %t237 = musttail call fastcc i64 %t236(i64 %t232, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t237
else60:
  %t238 = or i64 %a0, 8
  %t239 = and i64 %t238, 7
  %t240 = icmp eq i64 %t239, 0
  br i1 %t240, label %fixfast61, label %fixslow62
fixfast61:
  %t241 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t242 = extractvalue {i64, i1} %t241, 0
  %t243 = extractvalue {i64, i1} %t241, 1
  br i1 %t243, label %fixslow62, label %fixmerge63
fixslow62:
  %t244 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge63
fixmerge63:
  %t245 = phi i64 [ %t242, %fixfast61 ], [ %t244, %fixslow62 ]
  %t246 = call i64 @rt_cons(i64 %a0, i64 %a1)
  %t247 = musttail call fastcc i64 @"emit.internal:code_510"(i64 %self, i64 2, i64 %t245, i64 %t246, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t247
}

define fastcc i64 @"emit.internal:code:iota"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t248 = icmp eq i64 %argc, 1
  br i1 %t248, label %argok65, label %arityerr64
arityerr64:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.43)
  unreachable
argok65:
  %t249 = call ptr @rt_alloc_words(i64 3)
  %t250 = ptrtoint ptr %t249 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_510" to i64), ptr %t249
  %t251 = or i64 %t250, 4
  %t252 = getelementptr i64, ptr %t249, i64 1
  store i64 %a0, ptr %t252
  %t253 = getelementptr i64, ptr %t249, i64 2
  store i64 %t251, ptr %t253
  %t254 = musttail call fastcc i64 @"emit.internal:code_510"(i64 %t251, i64 2, i64 0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t254
}

define fastcc i64 @"emit.internal:code:void"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t258 = icmp eq i64 %argc, 0
  br i1 %t258, label %argok67, label %arityerr66
arityerr66:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.45)
  unreachable
argok67:
  %t259 = icmp ne i64 1, 1
  br i1 %t259, label %then68, label %else69
then68:
  ret i64 1
else69:
  ret i64 17
}

define fastcc i64 @"emit.internal:code:%digit-in-radix"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t263 = icmp eq i64 %argc, 2
  br i1 %t263, label %argok71, label %arityerr70
arityerr70:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.47)
  unreachable
argok71:
  %t264 = call i64 @rt_char_to_integer(i64 %a0)
  %t265 = or i64 376, %t264
  %t266 = and i64 %t265, 7
  %t267 = icmp eq i64 %t266, 0
  br i1 %t267, label %fixfast72, label %fixslow73
fixfast72:
  %t268 = icmp slt i64 376, %t264
  %t269 = select i1 %t268, i64 257, i64 1
  br label %fixmerge74
fixslow73:
  %t270 = call i64 @rt_lt(i64 376, i64 %t264)
  br label %fixmerge74
fixmerge74:
  %t271 = phi i64 [ %t269, %fixfast72 ], [ %t270, %fixslow73 ]
  %t272 = icmp ne i64 %t271, 1
  br i1 %t272, label %then75, label %else76
then75:
  %t273 = or i64 %t264, 464
  %t274 = and i64 %t273, 7
  %t275 = icmp eq i64 %t274, 0
  br i1 %t275, label %fixfast78, label %fixslow79
fixfast78:
  %t276 = icmp slt i64 %t264, 464
  %t277 = select i1 %t276, i64 257, i64 1
  br label %fixmerge80
fixslow79:
  %t278 = call i64 @rt_lt(i64 %t264, i64 464)
  br label %fixmerge80
fixmerge80:
  %t279 = phi i64 [ %t277, %fixfast78 ], [ %t278, %fixslow79 ]
  br label %merge77
else76:
  br label %merge77
merge77:
  %t280 = phi i64 [ %t279, %fixmerge80 ], [ 1, %else76 ]
  %t281 = icmp ne i64 %t280, 1
  br i1 %t281, label %then81, label %else82
then81:
  %t282 = or i64 %t264, 384
  %t283 = and i64 %t282, 7
  %t284 = icmp eq i64 %t283, 0
  br i1 %t284, label %fixfast84, label %fixslow85
fixfast84:
  %t285 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t264, i64 384)
  %t286 = extractvalue {i64, i1} %t285, 0
  %t287 = extractvalue {i64, i1} %t285, 1
  br i1 %t287, label %fixslow85, label %fixmerge86
fixslow85:
  %t288 = call i64 @rt_sub(i64 %t264, i64 384)
  br label %fixmerge86
fixmerge86:
  %t289 = phi i64 [ %t286, %fixfast84 ], [ %t288, %fixslow85 ]
  br label %merge83
else82:
  %t290 = or i64 768, %t264
  %t291 = and i64 %t290, 7
  %t292 = icmp eq i64 %t291, 0
  br i1 %t292, label %fixfast87, label %fixslow88
fixfast87:
  %t293 = icmp slt i64 768, %t264
  %t294 = select i1 %t293, i64 257, i64 1
  br label %fixmerge89
fixslow88:
  %t295 = call i64 @rt_lt(i64 768, i64 %t264)
  br label %fixmerge89
fixmerge89:
  %t296 = phi i64 [ %t294, %fixfast87 ], [ %t295, %fixslow88 ]
  %t297 = icmp ne i64 %t296, 1
  br i1 %t297, label %then90, label %else91
then90:
  %t298 = or i64 %t264, 984
  %t299 = and i64 %t298, 7
  %t300 = icmp eq i64 %t299, 0
  br i1 %t300, label %fixfast93, label %fixslow94
fixfast93:
  %t301 = icmp slt i64 %t264, 984
  %t302 = select i1 %t301, i64 257, i64 1
  br label %fixmerge95
fixslow94:
  %t303 = call i64 @rt_lt(i64 %t264, i64 984)
  br label %fixmerge95
fixmerge95:
  %t304 = phi i64 [ %t302, %fixfast93 ], [ %t303, %fixslow94 ]
  br label %merge92
else91:
  br label %merge92
merge92:
  %t305 = phi i64 [ %t304, %fixmerge95 ], [ 1, %else91 ]
  %t306 = icmp ne i64 %t305, 1
  br i1 %t306, label %then96, label %else97
then96:
  %t307 = or i64 %t264, 696
  %t308 = and i64 %t307, 7
  %t309 = icmp eq i64 %t308, 0
  br i1 %t309, label %fixfast99, label %fixslow100
fixfast99:
  %t310 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t264, i64 696)
  %t311 = extractvalue {i64, i1} %t310, 0
  %t312 = extractvalue {i64, i1} %t310, 1
  br i1 %t312, label %fixslow100, label %fixmerge101
fixslow100:
  %t313 = call i64 @rt_sub(i64 %t264, i64 696)
  br label %fixmerge101
fixmerge101:
  %t314 = phi i64 [ %t311, %fixfast99 ], [ %t313, %fixslow100 ]
  br label %merge98
else97:
  %t315 = or i64 512, %t264
  %t316 = and i64 %t315, 7
  %t317 = icmp eq i64 %t316, 0
  br i1 %t317, label %fixfast102, label %fixslow103
fixfast102:
  %t318 = icmp slt i64 512, %t264
  %t319 = select i1 %t318, i64 257, i64 1
  br label %fixmerge104
fixslow103:
  %t320 = call i64 @rt_lt(i64 512, i64 %t264)
  br label %fixmerge104
fixmerge104:
  %t321 = phi i64 [ %t319, %fixfast102 ], [ %t320, %fixslow103 ]
  %t322 = icmp ne i64 %t321, 1
  br i1 %t322, label %then105, label %else106
then105:
  %t323 = or i64 %t264, 728
  %t324 = and i64 %t323, 7
  %t325 = icmp eq i64 %t324, 0
  br i1 %t325, label %fixfast108, label %fixslow109
fixfast108:
  %t326 = icmp slt i64 %t264, 728
  %t327 = select i1 %t326, i64 257, i64 1
  br label %fixmerge110
fixslow109:
  %t328 = call i64 @rt_lt(i64 %t264, i64 728)
  br label %fixmerge110
fixmerge110:
  %t329 = phi i64 [ %t327, %fixfast108 ], [ %t328, %fixslow109 ]
  br label %merge107
else106:
  br label %merge107
merge107:
  %t330 = phi i64 [ %t329, %fixmerge110 ], [ 1, %else106 ]
  %t331 = icmp ne i64 %t330, 1
  br i1 %t331, label %then111, label %else112
then111:
  %t332 = or i64 %t264, 440
  %t333 = and i64 %t332, 7
  %t334 = icmp eq i64 %t333, 0
  br i1 %t334, label %fixfast114, label %fixslow115
fixfast114:
  %t335 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t264, i64 440)
  %t336 = extractvalue {i64, i1} %t335, 0
  %t337 = extractvalue {i64, i1} %t335, 1
  br i1 %t337, label %fixslow115, label %fixmerge116
fixslow115:
  %t338 = call i64 @rt_sub(i64 %t264, i64 440)
  br label %fixmerge116
fixmerge116:
  %t339 = phi i64 [ %t336, %fixfast114 ], [ %t338, %fixslow115 ]
  br label %merge113
else112:
  br label %merge113
merge113:
  %t340 = phi i64 [ %t339, %fixmerge116 ], [ 792, %else112 ]
  br label %merge98
merge98:
  %t341 = phi i64 [ %t314, %fixmerge101 ], [ %t340, %merge113 ]
  br label %merge83
merge83:
  %t342 = phi i64 [ %t289, %fixmerge86 ], [ %t341, %merge98 ]
  %t343 = or i64 %t342, %a1
  %t344 = and i64 %t343, 7
  %t345 = icmp eq i64 %t344, 0
  br i1 %t345, label %fixfast117, label %fixslow118
fixfast117:
  %t346 = icmp slt i64 %t342, %a1
  %t347 = select i1 %t346, i64 257, i64 1
  br label %fixmerge119
fixslow118:
  %t348 = call i64 @rt_lt(i64 %t342, i64 %a1)
  br label %fixmerge119
fixmerge119:
  %t349 = phi i64 [ %t347, %fixfast117 ], [ %t348, %fixslow118 ]
  %t350 = icmp ne i64 %t349, 1
  br i1 %t350, label %then120, label %else121
then120:
  ret i64 %t342
else121:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:%radix-digits"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t354 = icmp eq i64 %argc, 5
  br i1 %t354, label %argok123, label %arityerr122
arityerr122:
  call void @rt_arity_error(i64 5, i64 %argc, ptr @.proc.49)
  unreachable
argok123:
  %t355 = or i64 %a1, %a2
  %t356 = and i64 %t355, 7
  %t357 = icmp eq i64 %t356, 0
  br i1 %t357, label %fixfast124, label %fixslow125
fixfast124:
  %t358 = icmp slt i64 %a1, %a2
  %t359 = select i1 %t358, i64 257, i64 1
  br label %fixmerge126
fixslow125:
  %t360 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge126
fixmerge126:
  %t361 = phi i64 [ %t359, %fixfast124 ], [ %t360, %fixslow125 ]
  %t362 = icmp ne i64 %t361, 1
  br i1 %t362, label %then127, label %else128
then127:
  %t363 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t364 = load i64, ptr @"emit.internal:%digit-in-radix"
  call void @rt_check_callable(i64 %t364)
  %t365 = and i64 %t364, -8
  %t366 = inttoptr i64 %t365 to ptr
  %t367 = load i64, ptr %t366
  %t368 = inttoptr i64 %t367 to ptr
  %t369 = call fastcc i64%t368(i64 %t364, i64 2, i64 %t363, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t370 = icmp ne i64 %t369, 1
  br i1 %t370, label %then129, label %else130
then129:
  %t371 = or i64 %a1, 8
  %t372 = and i64 %t371, 7
  %t373 = icmp eq i64 %t372, 0
  br i1 %t373, label %fixfast131, label %fixslow132
fixfast131:
  %t374 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t375 = extractvalue {i64, i1} %t374, 0
  %t376 = extractvalue {i64, i1} %t374, 1
  br i1 %t376, label %fixslow132, label %fixmerge133
fixslow132:
  %t377 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge133
fixmerge133:
  %t378 = phi i64 [ %t375, %fixfast131 ], [ %t377, %fixslow132 ]
  %t379 = or i64 %a4, %a3
  %t380 = and i64 %t379, 7
  %t381 = icmp eq i64 %t380, 0
  br i1 %t381, label %fixfast134, label %fixslow135
fixfast134:
  %t382 = ashr i64 %a4, 3
  %t383 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t382, i64 %a3)
  %t384 = extractvalue {i64, i1} %t383, 0
  %t385 = extractvalue {i64, i1} %t383, 1
  br i1 %t385, label %fixslow135, label %fixmerge136
fixslow135:
  %t386 = call i64 @rt_mul(i64 %a4, i64 %a3)
  br label %fixmerge136
fixmerge136:
  %t387 = phi i64 [ %t384, %fixfast134 ], [ %t386, %fixslow135 ]
  %t388 = or i64 %t387, %t369
  %t389 = and i64 %t388, 7
  %t390 = icmp eq i64 %t389, 0
  br i1 %t390, label %fixfast137, label %fixslow138
fixfast137:
  %t391 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t387, i64 %t369)
  %t392 = extractvalue {i64, i1} %t391, 0
  %t393 = extractvalue {i64, i1} %t391, 1
  br i1 %t393, label %fixslow138, label %fixmerge139
fixslow138:
  %t394 = call i64 @rt_sub(i64 %t387, i64 %t369)
  br label %fixmerge139
fixmerge139:
  %t395 = phi i64 [ %t392, %fixfast137 ], [ %t394, %fixslow138 ]
  %t396 = load i64, ptr @"emit.internal:%radix-digits"
  call void @rt_check_callable(i64 %t396)
  %t397 = and i64 %t396, -8
  %t398 = inttoptr i64 %t397 to ptr
  %t399 = load i64, ptr %t398
  %t400 = inttoptr i64 %t399 to ptr
  %t401 = musttail call fastcc i64 %t400(i64 %t396, i64 5, i64 %a0, i64 %t378, i64 %a2, i64 %a3, i64 %t395, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t401
else130:
  ret i64 1
else128:
  ret i64 %a4
}

define fastcc i64 @"emit.internal:code:%string->int"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t405 = icmp eq i64 %argc, 2
  br i1 %t405, label %argok141, label %arityerr140
arityerr140:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.51)
  unreachable
argok141:
  %t406 = call i64 @rt_string_length(i64 %a0)
  %t407 = or i64 %t406, 0
  %t408 = and i64 %t407, 7
  %t409 = icmp eq i64 %t408, 0
  br i1 %t409, label %fixfast142, label %fixslow143
fixfast142:
  %t410 = icmp eq i64 %t406, 0
  %t411 = select i1 %t410, i64 257, i64 1
  br label %fixmerge144
fixslow143:
  %t412 = call i64 @rt_num_eq(i64 %t406, i64 0)
  br label %fixmerge144
fixmerge144:
  %t413 = phi i64 [ %t411, %fixfast142 ], [ %t412, %fixslow143 ]
  %t414 = icmp ne i64 %t413, 1
  br i1 %t414, label %then145, label %else146
then145:
  ret i64 1
else146:
  %t415 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t416 = call i64 @rt_char_to_integer(i64 %t415)
  %t417 = or i64 %t416, 360
  %t418 = and i64 %t417, 7
  %t419 = icmp eq i64 %t418, 0
  br i1 %t419, label %fixfast147, label %fixslow148
fixfast147:
  %t420 = icmp eq i64 %t416, 360
  %t421 = select i1 %t420, i64 257, i64 1
  br label %fixmerge149
fixslow148:
  %t422 = call i64 @rt_num_eq(i64 %t416, i64 360)
  br label %fixmerge149
fixmerge149:
  %t423 = phi i64 [ %t421, %fixfast147 ], [ %t422, %fixslow148 ]
  %t424 = icmp ne i64 %t423, 1
  br i1 %t424, label %then150, label %else151
then150:
  %t425 = or i64 8, %t406
  %t426 = and i64 %t425, 7
  %t427 = icmp eq i64 %t426, 0
  br i1 %t427, label %fixfast152, label %fixslow153
fixfast152:
  %t428 = icmp slt i64 8, %t406
  %t429 = select i1 %t428, i64 257, i64 1
  br label %fixmerge154
fixslow153:
  %t430 = call i64 @rt_lt(i64 8, i64 %t406)
  br label %fixmerge154
fixmerge154:
  %t431 = phi i64 [ %t429, %fixfast152 ], [ %t430, %fixslow153 ]
  %t432 = icmp ne i64 %t431, 1
  br i1 %t432, label %then155, label %else156
then155:
  %t433 = load i64, ptr @"emit.internal:%radix-digits"
  call void @rt_check_callable(i64 %t433)
  %t434 = and i64 %t433, -8
  %t435 = inttoptr i64 %t434 to ptr
  %t436 = load i64, ptr %t435
  %t437 = inttoptr i64 %t436 to ptr
  %t438 = musttail call fastcc i64 %t437(i64 %t433, i64 5, i64 %a0, i64 8, i64 %t406, i64 %a1, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t438
else156:
  ret i64 1
else151:
  %t439 = or i64 %t416, 344
  %t440 = and i64 %t439, 7
  %t441 = icmp eq i64 %t440, 0
  br i1 %t441, label %fixfast157, label %fixslow158
fixfast157:
  %t442 = icmp eq i64 %t416, 344
  %t443 = select i1 %t442, i64 257, i64 1
  br label %fixmerge159
fixslow158:
  %t444 = call i64 @rt_num_eq(i64 %t416, i64 344)
  br label %fixmerge159
fixmerge159:
  %t445 = phi i64 [ %t443, %fixfast157 ], [ %t444, %fixslow158 ]
  %t446 = icmp ne i64 %t445, 1
  br i1 %t446, label %then160, label %else161
then160:
  br label %merge162
else161:
  br label %merge162
merge162:
  %t447 = phi i64 [ 8, %then160 ], [ 0, %else161 ]
  %t448 = or i64 %t447, %t406
  %t449 = and i64 %t448, 7
  %t450 = icmp eq i64 %t449, 0
  br i1 %t450, label %fixfast163, label %fixslow164
fixfast163:
  %t451 = icmp slt i64 %t447, %t406
  %t452 = select i1 %t451, i64 257, i64 1
  br label %fixmerge165
fixslow164:
  %t453 = call i64 @rt_lt(i64 %t447, i64 %t406)
  br label %fixmerge165
fixmerge165:
  %t454 = phi i64 [ %t452, %fixfast163 ], [ %t453, %fixslow164 ]
  %t455 = icmp ne i64 %t454, 1
  br i1 %t455, label %then166, label %else167
then166:
  %t456 = load i64, ptr @"emit.internal:%radix-digits"
  call void @rt_check_callable(i64 %t456)
  %t457 = and i64 %t456, -8
  %t458 = inttoptr i64 %t457 to ptr
  %t459 = load i64, ptr %t458
  %t460 = inttoptr i64 %t459 to ptr
  %t461 = call fastcc i64%t460(i64 %t456, i64 5, i64 %a0, i64 %t447, i64 %t406, i64 %a1, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t462 = icmp ne i64 %t461, 1
  br i1 %t462, label %then168, label %else169
then168:
  %t463 = or i64 0, %t461
  %t464 = and i64 %t463, 7
  %t465 = icmp eq i64 %t464, 0
  br i1 %t465, label %fixfast170, label %fixslow171
fixfast170:
  %t466 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %t461)
  %t467 = extractvalue {i64, i1} %t466, 0
  %t468 = extractvalue {i64, i1} %t466, 1
  br i1 %t468, label %fixslow171, label %fixmerge172
fixslow171:
  %t469 = call i64 @rt_sub(i64 0, i64 %t461)
  br label %fixmerge172
fixmerge172:
  %t470 = phi i64 [ %t467, %fixfast170 ], [ %t469, %fixslow171 ]
  ret i64 %t470
else169:
  ret i64 1
else167:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:%unwind-to"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t475 = icmp eq i64 %argc, 1
  br i1 %t475, label %argok174, label %arityerr173
arityerr173:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.53)
  unreachable
argok174:
  %t476 = load i64, ptr @"emit.internal:*winds*"
  %t477 = call i64 @rt_eq_p(i64 %t476, i64 %a0)
  %t478 = icmp ne i64 %t477, 1
  br i1 %t478, label %then175, label %else176
then175:
  ret i64 257
else176:
  %t479 = load i64, ptr @"emit.internal:*winds*"
  %t480 = call i64 @rt_null_p(i64 %t479)
  %t481 = icmp ne i64 %t480, 1
  br i1 %t481, label %then177, label %else178
then177:
  ret i64 257
else178:
  %t482 = load i64, ptr @"emit.internal:*winds*"
  %t483 = call i64 @rt_car(i64 %t482)
  %t484 = load i64, ptr @"emit.internal:*winds*"
  %t485 = call i64 @rt_cdr(i64 %t484)
  %t486 = call i64 @rt_root(i64 %t485)
  store i64 %t486, ptr @"emit.internal:*winds*"
  %t487 = call i64 @rt_cdr(i64 %t483)
  call void @rt_check_callable(i64 %t487)
  %t488 = and i64 %t487, -8
  %t489 = inttoptr i64 %t488 to ptr
  %t490 = load i64, ptr %t489
  %t491 = inttoptr i64 %t490 to ptr
  %t492 = call fastcc i64%t491(i64 %t487, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t493 = load i64, ptr @"emit.internal:%unwind-to"
  call void @rt_check_callable(i64 %t493)
  %t494 = and i64 %t493, -8
  %t495 = inttoptr i64 %t494 to ptr
  %t496 = load i64, ptr %t495
  %t497 = inttoptr i64 %t496 to ptr
  %t498 = musttail call fastcc i64 %t497(i64 %t493, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t498
}

define fastcc i64 @"emit.internal:code:unwind-all!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t502 = icmp eq i64 %argc, 0
  br i1 %t502, label %argok180, label %arityerr179
arityerr179:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.55)
  unreachable
argok180:
  %t503 = load i64, ptr @"emit.internal:%unwind-to"
  call void @rt_check_callable(i64 %t503)
  %t504 = and i64 %t503, -8
  %t505 = inttoptr i64 %t504 to ptr
  %t506 = load i64, ptr %t505
  %t507 = inttoptr i64 %t506 to ptr
  %t508 = musttail call fastcc i64 %t507(i64 %t503, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t508
}

define fastcc i64 @"emit.internal:code_569"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t512 = icmp sge i64 %argc, 0
  br i1 %t512, label %argok182, label %arityerr181
arityerr181:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok182:
  %t513 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t513
  %t514 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t514
  %t515 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t515
  %t516 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t516
  %t517 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t517
  %t518 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t518
  %t519 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t519
  %t520 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t520
  %t521 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t522 = load i64, ptr @"emit.internal:*winds*"
  %t523 = call i64 @rt_cdr(i64 %t522)
  %t524 = call i64 @rt_root(i64 %t523)
  store i64 %t524, ptr @"emit.internal:*winds*"
  %t525 = and i64 %self, -8
  %t526 = inttoptr i64 %t525 to ptr
  %t527 = getelementptr i64, ptr %t526, i64 1
  %t528 = load i64, ptr %t527
  call void @rt_check_callable(i64 %t528)
  %t529 = and i64 %t528, -8
  %t530 = inttoptr i64 %t529 to ptr
  %t531 = load i64, ptr %t530
  %t532 = inttoptr i64 %t531 to ptr
  %t533 = call fastcc i64%t532(i64 %t528, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t534 = load i64, ptr @"emit.internal:values"
  call void @rt_check_callable(i64 %t534)
  %t535 = and i64 %t534, -8
  %t536 = inttoptr i64 %t535 to ptr
  %t537 = load i64, ptr %t536
  %t538 = inttoptr i64 %t537 to ptr
  %t539 = call i64 @rt_list_length(i64 %t521)
  %t540 = add i64 0, %t539
  %t541 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t521, i64 8)
  %t553 = getelementptr i64, ptr %t541, i64 0
  %t545 = load i64, ptr %t553
  %t554 = getelementptr i64, ptr %t541, i64 1
  %t546 = load i64, ptr %t554
  %t555 = getelementptr i64, ptr %t541, i64 2
  %t547 = load i64, ptr %t555
  %t556 = getelementptr i64, ptr %t541, i64 3
  %t548 = load i64, ptr %t556
  %t557 = getelementptr i64, ptr %t541, i64 4
  %t549 = load i64, ptr %t557
  %t558 = getelementptr i64, ptr %t541, i64 5
  %t550 = load i64, ptr %t558
  %t559 = getelementptr i64, ptr %t541, i64 6
  %t551 = load i64, ptr %t559
  %t560 = getelementptr i64, ptr %t541, i64 7
  %t552 = load i64, ptr %t560
  %t542 = icmp sgt i64 %t540, 8
  %t543 = getelementptr i64, ptr %t541, i64 8
  %t544 = select i1 %t542, ptr %t543, ptr null
  %t561 = musttail call fastcc i64 %t538(i64 %t534, i64 %t540, i64 %t545, i64 %t546, i64 %t547, i64 %t548, i64 %t549, i64 %t550, i64 %t551, i64 %t552, ptr %t544)
  ret i64 %t561
}

define fastcc i64 @"min-entry:$emit.internal$ccode_569"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t562 = load i64, ptr @"emit.internal:*winds*"
  %t563 = call i64 @rt_cdr(i64 %t562)
  %t564 = call i64 @rt_root(i64 %t563)
  store i64 %t564, ptr @"emit.internal:*winds*"
  %t565 = and i64 %self, -8
  %t566 = inttoptr i64 %t565 to ptr
  %t567 = getelementptr i64, ptr %t566, i64 1
  %t568 = load i64, ptr %t567
  call void @rt_check_callable(i64 %t568)
  %t569 = and i64 %t568, -8
  %t570 = inttoptr i64 %t569 to ptr
  %t571 = load i64, ptr %t570
  %t572 = inttoptr i64 %t571 to ptr
  %t573 = call fastcc i64%t572(i64 %t568, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t574 = load i64, ptr @"emit.internal:values"
  call void @rt_check_callable(i64 %t574)
  %t575 = and i64 %t574, -8
  %t576 = inttoptr i64 %t575 to ptr
  %t577 = load i64, ptr %t576
  %t578 = inttoptr i64 %t577 to ptr
  %t579 = call i64 @rt_list_length(i64 2)
  %t580 = add i64 0, %t579
  %t581 = call ptr @rt_apply_argv(i64 0, ptr null, i64 2, i64 8)
  %t593 = getelementptr i64, ptr %t581, i64 0
  %t585 = load i64, ptr %t593
  %t594 = getelementptr i64, ptr %t581, i64 1
  %t586 = load i64, ptr %t594
  %t595 = getelementptr i64, ptr %t581, i64 2
  %t587 = load i64, ptr %t595
  %t596 = getelementptr i64, ptr %t581, i64 3
  %t588 = load i64, ptr %t596
  %t597 = getelementptr i64, ptr %t581, i64 4
  %t589 = load i64, ptr %t597
  %t598 = getelementptr i64, ptr %t581, i64 5
  %t590 = load i64, ptr %t598
  %t599 = getelementptr i64, ptr %t581, i64 6
  %t591 = load i64, ptr %t599
  %t600 = getelementptr i64, ptr %t581, i64 7
  %t592 = load i64, ptr %t600
  %t582 = icmp sgt i64 %t580, 8
  %t583 = getelementptr i64, ptr %t581, i64 8
  %t584 = select i1 %t582, ptr %t583, ptr null
  %t601 = musttail call fastcc i64 %t578(i64 %t574, i64 %t580, i64 %t585, i64 %t586, i64 %t587, i64 %t588, i64 %t589, i64 %t590, i64 %t591, i64 %t592, ptr %t584)
  ret i64 %t601
}

define fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t602 = icmp eq i64 %argc, 3
  br i1 %t602, label %argok184, label %arityerr183
arityerr183:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.57)
  unreachable
argok184:
  call void @rt_check_callable(i64 %a0)
  %t603 = and i64 %a0, -8
  %t604 = inttoptr i64 %t603 to ptr
  %t605 = load i64, ptr %t604
  %t606 = inttoptr i64 %t605 to ptr
  %t607 = call fastcc i64%t606(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t608 = call i64 @rt_cons(i64 %a0, i64 %a2)
  %t609 = load i64, ptr @"emit.internal:*winds*"
  %t610 = call i64 @rt_cons(i64 %t608, i64 %t609)
  %t611 = call i64 @rt_root(i64 %t610)
  store i64 %t611, ptr @"emit.internal:*winds*"
  %t612 = call ptr @rt_alloc_words(i64 2)
  %t613 = ptrtoint ptr %t612 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_569" to i64), ptr %t612
  %t614 = getelementptr i64, ptr %t612, i64 1
  store i64 %a2, ptr %t614
  %t615 = or i64 %t613, 4
  %t616 = load i64, ptr @"emit.internal:call-with-values"
  call void @rt_check_callable(i64 %t616)
  %t617 = and i64 %t616, -8
  %t618 = inttoptr i64 %t617 to ptr
  %t619 = load i64, ptr %t618
  %t620 = inttoptr i64 %t619 to ptr
  %t621 = musttail call fastcc i64 %t620(i64 %t616, i64 2, i64 %a1, i64 %t615, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t621
}

define fastcc i64 @"emit.internal:code_577"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t625 = icmp eq i64 %argc, 2
  br i1 %t625, label %argok186, label %arityerr185
arityerr185:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.59)
  unreachable
argok186:
  %t626 = call i64 @rt_null_p(i64 %a0)
  %t627 = icmp ne i64 %t626, 1
  br i1 %t627, label %then187, label %else188
then187:
  %t628 = and i64 %self, -8
  %t629 = inttoptr i64 %t628 to ptr
  %t630 = getelementptr i64, ptr %t629, i64 1
  %t631 = load i64, ptr %t630
  ret i64 %t631
else188:
  %t632 = and i64 %self, -8
  %t633 = inttoptr i64 %t632 to ptr
  %t634 = getelementptr i64, ptr %t633, i64 1
  %t635 = load i64, ptr %t634
  %t636 = call i64 @rt_car(i64 %a0)
  %t637 = call i64 @rt_vector_set(i64 %t635, i64 %a1, i64 %t636)
  %t638 = call i64 @rt_cdr(i64 %a0)
  %t639 = or i64 %a1, 8
  %t640 = and i64 %t639, 7
  %t641 = icmp eq i64 %t640, 0
  br i1 %t641, label %fixfast189, label %fixslow190
fixfast189:
  %t642 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t643 = extractvalue {i64, i1} %t642, 0
  %t644 = extractvalue {i64, i1} %t642, 1
  br i1 %t644, label %fixslow190, label %fixmerge191
fixslow190:
  %t645 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge191
fixmerge191:
  %t646 = phi i64 [ %t643, %fixfast189 ], [ %t645, %fixslow190 ]
  %t647 = musttail call fastcc i64 @"emit.internal:code_577"(i64 %self, i64 2, i64 %t638, i64 %t646, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t647
}

define fastcc i64 @"emit.internal:code:list->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t648 = icmp eq i64 %argc, 1
  br i1 %t648, label %argok193, label %arityerr192
arityerr192:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.61)
  unreachable
argok193:
  %t649 = load i64, ptr @"emit.internal:length"
  call void @rt_check_callable(i64 %t649)
  %t650 = and i64 %t649, -8
  %t651 = inttoptr i64 %t650 to ptr
  %t652 = load i64, ptr %t651
  %t653 = inttoptr i64 %t652 to ptr
  %t654 = call fastcc i64%t653(i64 %t649, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t655 = call i64 @rt_make_vector(i64 %t654, i64 0)
  %t656 = call ptr @rt_alloc_words(i64 3)
  %t657 = ptrtoint ptr %t656 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_577" to i64), ptr %t656
  %t658 = or i64 %t657, 4
  %t659 = getelementptr i64, ptr %t656, i64 1
  store i64 %t655, ptr %t659
  %t660 = getelementptr i64, ptr %t656, i64 2
  store i64 %t658, ptr %t660
  %t661 = musttail call fastcc i64 @"emit.internal:code_577"(i64 %t658, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t661
}

define fastcc i64 @"emit.internal:code_585"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t665 = icmp eq i64 %argc, 2
  br i1 %t665, label %argok195, label %arityerr194
arityerr194:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.63)
  unreachable
argok195:
  %t666 = call i64 @rt_null_p(i64 %a0)
  %t667 = icmp ne i64 %t666, 1
  br i1 %t667, label %then196, label %else197
then196:
  %t668 = and i64 %self, -8
  %t669 = inttoptr i64 %t668 to ptr
  %t670 = getelementptr i64, ptr %t669, i64 1
  %t671 = load i64, ptr %t670
  ret i64 %t671
else197:
  %t672 = and i64 %self, -8
  %t673 = inttoptr i64 %t672 to ptr
  %t674 = getelementptr i64, ptr %t673, i64 1
  %t675 = load i64, ptr %t674
  %t676 = call i64 @rt_car(i64 %a0)
  %t677 = call i64 @rt_bytevector_u8_set(i64 %t675, i64 %a1, i64 %t676)
  %t678 = call i64 @rt_cdr(i64 %a0)
  %t679 = or i64 %a1, 8
  %t680 = and i64 %t679, 7
  %t681 = icmp eq i64 %t680, 0
  br i1 %t681, label %fixfast198, label %fixslow199
fixfast198:
  %t682 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t683 = extractvalue {i64, i1} %t682, 0
  %t684 = extractvalue {i64, i1} %t682, 1
  br i1 %t684, label %fixslow199, label %fixmerge200
fixslow199:
  %t685 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge200
fixmerge200:
  %t686 = phi i64 [ %t683, %fixfast198 ], [ %t685, %fixslow199 ]
  %t687 = musttail call fastcc i64 @"emit.internal:code_585"(i64 %self, i64 2, i64 %t678, i64 %t686, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t687
}

define fastcc i64 @"emit.internal:code:list->bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t688 = icmp eq i64 %argc, 1
  br i1 %t688, label %argok202, label %arityerr201
arityerr201:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.65)
  unreachable
argok202:
  %t689 = load i64, ptr @"emit.internal:length"
  call void @rt_check_callable(i64 %t689)
  %t690 = and i64 %t689, -8
  %t691 = inttoptr i64 %t690 to ptr
  %t692 = load i64, ptr %t691
  %t693 = inttoptr i64 %t692 to ptr
  %t694 = call fastcc i64%t693(i64 %t689, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t695 = call i64 @rt_make_bytevector(i64 %t694, i64 0)
  %t696 = call ptr @rt_alloc_words(i64 3)
  %t697 = ptrtoint ptr %t696 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_585" to i64), ptr %t696
  %t698 = or i64 %t697, 4
  %t699 = getelementptr i64, ptr %t696, i64 1
  store i64 %t695, ptr %t699
  %t700 = getelementptr i64, ptr %t696, i64 2
  store i64 %t698, ptr %t700
  %t701 = musttail call fastcc i64 @"emit.internal:code_585"(i64 %t698, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t701
}

define fastcc i64 @"emit.internal:code:values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t705 = icmp sge i64 %argc, 0
  br i1 %t705, label %argok204, label %arityerr203
arityerr203:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.67)
  unreachable
argok204:
  %t706 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t706
  %t707 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t707
  %t708 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t708
  %t709 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t709
  %t710 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t710
  %t711 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t711
  %t712 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t712
  %t713 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t713
  %t714 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t715 = call i64 @rt_pair_p(i64 %t714)
  %t716 = icmp ne i64 %t715, 1
  br i1 %t716, label %then205, label %else206
then205:
  %t717 = call i64 @rt_cdr(i64 %t714)
  %t718 = call i64 @rt_null_p(i64 %t717)
  br label %merge207
else206:
  br label %merge207
merge207:
  %t719 = phi i64 [ %t718, %then205 ], [ 1, %else206 ]
  %t720 = icmp ne i64 %t719, 1
  br i1 %t720, label %then208, label %else209
then208:
  %t721 = call i64 @rt_car(i64 %t714)
  ret i64 %t721
else209:
  %t722 = call i64 @rt_list_to_mv(i64 %t714)
  ret i64 %t722
}

define fastcc i64 @"min-entry:$emit.internal$ccode$cvalues"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t723 = call i64 @rt_pair_p(i64 2)
  %t724 = icmp ne i64 %t723, 1
  br i1 %t724, label %then210, label %else211
then210:
  %t725 = call i64 @rt_cdr(i64 2)
  %t726 = call i64 @rt_null_p(i64 %t725)
  br label %merge212
else211:
  br label %merge212
merge212:
  %t727 = phi i64 [ %t726, %then210 ], [ 1, %else211 ]
  %t728 = icmp ne i64 %t727, 1
  br i1 %t728, label %then213, label %else214
then213:
  %t729 = call i64 @rt_car(i64 2)
  ret i64 %t729
else214:
  %t730 = call i64 @rt_list_to_mv(i64 2)
  ret i64 %t730
}

define fastcc i64 @"emit.internal:code:call-with-values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t734 = icmp eq i64 %argc, 2
  br i1 %t734, label %argok216, label %arityerr215
arityerr215:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.69)
  unreachable
argok216:
  call void @rt_check_callable(i64 %a0)
  %t735 = and i64 %a0, -8
  %t736 = inttoptr i64 %t735 to ptr
  %t737 = load i64, ptr %t736
  %t738 = inttoptr i64 %t737 to ptr
  %t739 = call fastcc i64%t738(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t740 = call i64 @rt_mv_p(i64 %t739)
  %t741 = icmp ne i64 %t740, 1
  br i1 %t741, label %then217, label %else218
then217:
  %t742 = call i64 @rt_mv_to_list(i64 %t739)
  call void @rt_check_callable(i64 %a1)
  %t743 = and i64 %a1, -8
  %t744 = inttoptr i64 %t743 to ptr
  %t745 = load i64, ptr %t744
  %t746 = inttoptr i64 %t745 to ptr
  %t747 = call i64 @rt_list_length(i64 %t742)
  %t748 = add i64 0, %t747
  %t749 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t742, i64 8)
  %t761 = getelementptr i64, ptr %t749, i64 0
  %t753 = load i64, ptr %t761
  %t762 = getelementptr i64, ptr %t749, i64 1
  %t754 = load i64, ptr %t762
  %t763 = getelementptr i64, ptr %t749, i64 2
  %t755 = load i64, ptr %t763
  %t764 = getelementptr i64, ptr %t749, i64 3
  %t756 = load i64, ptr %t764
  %t765 = getelementptr i64, ptr %t749, i64 4
  %t757 = load i64, ptr %t765
  %t766 = getelementptr i64, ptr %t749, i64 5
  %t758 = load i64, ptr %t766
  %t767 = getelementptr i64, ptr %t749, i64 6
  %t759 = load i64, ptr %t767
  %t768 = getelementptr i64, ptr %t749, i64 7
  %t760 = load i64, ptr %t768
  %t750 = icmp sgt i64 %t748, 8
  %t751 = getelementptr i64, ptr %t749, i64 8
  %t752 = select i1 %t750, ptr %t751, ptr null
  %t769 = musttail call fastcc i64 %t746(i64 %a1, i64 %t748, i64 %t753, i64 %t754, i64 %t755, i64 %t756, i64 %t757, i64 %t758, i64 %t759, i64 %t760, ptr %t752)
  ret i64 %t769
else218:
  call void @rt_check_callable(i64 %a1)
  %t770 = and i64 %a1, -8
  %t771 = inttoptr i64 %t770 to ptr
  %t772 = load i64, ptr %t771
  %t773 = inttoptr i64 %t772 to ptr
  %t774 = musttail call fastcc i64 %t773(i64 %a1, i64 1, i64 %t739, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t774
}

define fastcc i64 @"emit.internal:code:rd-ws?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t778 = icmp eq i64 %argc, 1
  br i1 %t778, label %argok220, label %arityerr219
arityerr219:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.71)
  unreachable
argok220:
  %t779 = call i64 @rt_char_to_integer(i64 %a0)
  %t780 = or i64 %t779, 256
  %t781 = and i64 %t780, 7
  %t782 = icmp eq i64 %t781, 0
  br i1 %t782, label %fixfast221, label %fixslow222
fixfast221:
  %t783 = icmp eq i64 %t779, 256
  %t784 = select i1 %t783, i64 257, i64 1
  br label %fixmerge223
fixslow222:
  %t785 = call i64 @rt_num_eq(i64 %t779, i64 256)
  br label %fixmerge223
fixmerge223:
  %t786 = phi i64 [ %t784, %fixfast221 ], [ %t785, %fixslow222 ]
  %t787 = icmp ne i64 %t786, 1
  br i1 %t787, label %then224, label %else225
then224:
  ret i64 %t786
else225:
  %t788 = or i64 %t779, 72
  %t789 = and i64 %t788, 7
  %t790 = icmp eq i64 %t789, 0
  br i1 %t790, label %fixfast226, label %fixslow227
fixfast226:
  %t791 = icmp eq i64 %t779, 72
  %t792 = select i1 %t791, i64 257, i64 1
  br label %fixmerge228
fixslow227:
  %t793 = call i64 @rt_num_eq(i64 %t779, i64 72)
  br label %fixmerge228
fixmerge228:
  %t794 = phi i64 [ %t792, %fixfast226 ], [ %t793, %fixslow227 ]
  %t795 = icmp ne i64 %t794, 1
  br i1 %t795, label %then229, label %else230
then229:
  ret i64 %t794
else230:
  %t796 = or i64 %t779, 80
  %t797 = and i64 %t796, 7
  %t798 = icmp eq i64 %t797, 0
  br i1 %t798, label %fixfast231, label %fixslow232
fixfast231:
  %t799 = icmp eq i64 %t779, 80
  %t800 = select i1 %t799, i64 257, i64 1
  br label %fixmerge233
fixslow232:
  %t801 = call i64 @rt_num_eq(i64 %t779, i64 80)
  br label %fixmerge233
fixmerge233:
  %t802 = phi i64 [ %t800, %fixfast231 ], [ %t801, %fixslow232 ]
  %t803 = icmp ne i64 %t802, 1
  br i1 %t803, label %then234, label %else235
then234:
  ret i64 %t802
else235:
  %t804 = or i64 %t779, 104
  %t805 = and i64 %t804, 7
  %t806 = icmp eq i64 %t805, 0
  br i1 %t806, label %fixfast236, label %fixslow237
fixfast236:
  %t807 = icmp eq i64 %t779, 104
  %t808 = select i1 %t807, i64 257, i64 1
  br label %fixmerge238
fixslow237:
  %t809 = call i64 @rt_num_eq(i64 %t779, i64 104)
  br label %fixmerge238
fixmerge238:
  %t810 = phi i64 [ %t808, %fixfast236 ], [ %t809, %fixslow237 ]
  %t811 = icmp ne i64 %t810, 1
  br i1 %t811, label %then239, label %else240
then239:
  ret i64 %t810
else240:
  %t812 = or i64 %t779, 96
  %t813 = and i64 %t812, 7
  %t814 = icmp eq i64 %t813, 0
  br i1 %t814, label %fixfast241, label %fixslow242
fixfast241:
  %t815 = icmp eq i64 %t779, 96
  %t816 = select i1 %t815, i64 257, i64 1
  br label %fixmerge243
fixslow242:
  %t817 = call i64 @rt_num_eq(i64 %t779, i64 96)
  br label %fixmerge243
fixmerge243:
  %t818 = phi i64 [ %t816, %fixfast241 ], [ %t817, %fixslow242 ]
  %t819 = icmp ne i64 %t818, 1
  br i1 %t819, label %then244, label %else245
then244:
  ret i64 %t818
else245:
  %t820 = or i64 %t779, 88
  %t821 = and i64 %t820, 7
  %t822 = icmp eq i64 %t821, 0
  br i1 %t822, label %fixfast246, label %fixslow247
fixfast246:
  %t823 = icmp eq i64 %t779, 88
  %t824 = select i1 %t823, i64 257, i64 1
  br label %fixmerge248
fixslow247:
  %t825 = call i64 @rt_num_eq(i64 %t779, i64 88)
  br label %fixmerge248
fixmerge248:
  %t826 = phi i64 [ %t824, %fixfast246 ], [ %t825, %fixslow247 ]
  ret i64 %t826
}

define fastcc i64 @"emit.internal:code:rd-digit?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t830 = icmp eq i64 %argc, 1
  br i1 %t830, label %argok250, label %arityerr249
arityerr249:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.73)
  unreachable
argok250:
  %t831 = call i64 @rt_char_to_integer(i64 %a0)
  %t832 = or i64 376, %t831
  %t833 = and i64 %t832, 7
  %t834 = icmp eq i64 %t833, 0
  br i1 %t834, label %fixfast251, label %fixslow252
fixfast251:
  %t835 = icmp slt i64 376, %t831
  %t836 = select i1 %t835, i64 257, i64 1
  br label %fixmerge253
fixslow252:
  %t837 = call i64 @rt_lt(i64 376, i64 %t831)
  br label %fixmerge253
fixmerge253:
  %t838 = phi i64 [ %t836, %fixfast251 ], [ %t837, %fixslow252 ]
  %t839 = icmp ne i64 %t838, 1
  br i1 %t839, label %then254, label %else255
then254:
  %t840 = or i64 %t831, 464
  %t841 = and i64 %t840, 7
  %t842 = icmp eq i64 %t841, 0
  br i1 %t842, label %fixfast256, label %fixslow257
fixfast256:
  %t843 = icmp slt i64 %t831, 464
  %t844 = select i1 %t843, i64 257, i64 1
  br label %fixmerge258
fixslow257:
  %t845 = call i64 @rt_lt(i64 %t831, i64 464)
  br label %fixmerge258
fixmerge258:
  %t846 = phi i64 [ %t844, %fixfast256 ], [ %t845, %fixslow257 ]
  ret i64 %t846
else255:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-delim?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t850 = icmp eq i64 %argc, 1
  br i1 %t850, label %argok260, label %arityerr259
arityerr259:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.75)
  unreachable
argok260:
  %t851 = call i64 @rt_char_to_integer(i64 %a0)
  %t852 = load i64, ptr @"emit.internal:rd-ws?"
  call void @rt_check_callable(i64 %t852)
  %t853 = and i64 %t852, -8
  %t854 = inttoptr i64 %t853 to ptr
  %t855 = load i64, ptr %t854
  %t856 = inttoptr i64 %t855 to ptr
  %t857 = call fastcc i64%t856(i64 %t852, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t858 = icmp ne i64 %t857, 1
  br i1 %t858, label %then261, label %else262
then261:
  ret i64 %t857
else262:
  %t859 = or i64 %t851, 320
  %t860 = and i64 %t859, 7
  %t861 = icmp eq i64 %t860, 0
  br i1 %t861, label %fixfast263, label %fixslow264
fixfast263:
  %t862 = icmp eq i64 %t851, 320
  %t863 = select i1 %t862, i64 257, i64 1
  br label %fixmerge265
fixslow264:
  %t864 = call i64 @rt_num_eq(i64 %t851, i64 320)
  br label %fixmerge265
fixmerge265:
  %t865 = phi i64 [ %t863, %fixfast263 ], [ %t864, %fixslow264 ]
  %t866 = icmp ne i64 %t865, 1
  br i1 %t866, label %then266, label %else267
then266:
  ret i64 %t865
else267:
  %t867 = or i64 %t851, 328
  %t868 = and i64 %t867, 7
  %t869 = icmp eq i64 %t868, 0
  br i1 %t869, label %fixfast268, label %fixslow269
fixfast268:
  %t870 = icmp eq i64 %t851, 328
  %t871 = select i1 %t870, i64 257, i64 1
  br label %fixmerge270
fixslow269:
  %t872 = call i64 @rt_num_eq(i64 %t851, i64 328)
  br label %fixmerge270
fixmerge270:
  %t873 = phi i64 [ %t871, %fixfast268 ], [ %t872, %fixslow269 ]
  %t874 = icmp ne i64 %t873, 1
  br i1 %t874, label %then271, label %else272
then271:
  ret i64 %t873
else272:
  %t875 = or i64 %t851, 728
  %t876 = and i64 %t875, 7
  %t877 = icmp eq i64 %t876, 0
  br i1 %t877, label %fixfast273, label %fixslow274
fixfast273:
  %t878 = icmp eq i64 %t851, 728
  %t879 = select i1 %t878, i64 257, i64 1
  br label %fixmerge275
fixslow274:
  %t880 = call i64 @rt_num_eq(i64 %t851, i64 728)
  br label %fixmerge275
fixmerge275:
  %t881 = phi i64 [ %t879, %fixfast273 ], [ %t880, %fixslow274 ]
  %t882 = icmp ne i64 %t881, 1
  br i1 %t882, label %then276, label %else277
then276:
  ret i64 %t881
else277:
  %t883 = or i64 %t851, 744
  %t884 = and i64 %t883, 7
  %t885 = icmp eq i64 %t884, 0
  br i1 %t885, label %fixfast278, label %fixslow279
fixfast278:
  %t886 = icmp eq i64 %t851, 744
  %t887 = select i1 %t886, i64 257, i64 1
  br label %fixmerge280
fixslow279:
  %t888 = call i64 @rt_num_eq(i64 %t851, i64 744)
  br label %fixmerge280
fixmerge280:
  %t889 = phi i64 [ %t887, %fixfast278 ], [ %t888, %fixslow279 ]
  %t890 = icmp ne i64 %t889, 1
  br i1 %t890, label %then281, label %else282
then281:
  ret i64 %t889
else282:
  %t891 = or i64 %t851, 272
  %t892 = and i64 %t891, 7
  %t893 = icmp eq i64 %t892, 0
  br i1 %t893, label %fixfast283, label %fixslow284
fixfast283:
  %t894 = icmp eq i64 %t851, 272
  %t895 = select i1 %t894, i64 257, i64 1
  br label %fixmerge285
fixslow284:
  %t896 = call i64 @rt_num_eq(i64 %t851, i64 272)
  br label %fixmerge285
fixmerge285:
  %t897 = phi i64 [ %t895, %fixfast283 ], [ %t896, %fixslow284 ]
  %t898 = icmp ne i64 %t897, 1
  br i1 %t898, label %then286, label %else287
then286:
  ret i64 %t897
else287:
  %t899 = or i64 %t851, 472
  %t900 = and i64 %t899, 7
  %t901 = icmp eq i64 %t900, 0
  br i1 %t901, label %fixfast288, label %fixslow289
fixfast288:
  %t902 = icmp eq i64 %t851, 472
  %t903 = select i1 %t902, i64 257, i64 1
  br label %fixmerge290
fixslow289:
  %t904 = call i64 @rt_num_eq(i64 %t851, i64 472)
  br label %fixmerge290
fixmerge290:
  %t905 = phi i64 [ %t903, %fixfast288 ], [ %t904, %fixslow289 ]
  ret i64 %t905
}

define fastcc i64 @"emit.internal:code:rd-fail-code"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t909 = icmp eq i64 %argc, 1
  br i1 %t909, label %argok292, label %arityerr291
arityerr291:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.77)
  unreachable
argok292:
  %t910 = or i64 -24, %a0
  %t911 = and i64 %t910, 7
  %t912 = icmp eq i64 %t911, 0
  br i1 %t912, label %fixfast293, label %fixslow294
fixfast293:
  %t913 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 -24, i64 %a0)
  %t914 = extractvalue {i64, i1} %t913, 0
  %t915 = extractvalue {i64, i1} %t913, 1
  br i1 %t915, label %fixslow294, label %fixmerge295
fixslow294:
  %t916 = call i64 @rt_sub(i64 -24, i64 %a0)
  br label %fixmerge295
fixmerge295:
  %t917 = phi i64 [ %t914, %fixfast293 ], [ %t916, %fixslow294 ]
  ret i64 %t917
}

define fastcc i64 @"emit.internal:code:rd-fail?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t921 = icmp eq i64 %argc, 1
  br i1 %t921, label %argok297, label %arityerr296
arityerr296:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.79)
  unreachable
argok297:
  %t922 = or i64 %a0, 0
  %t923 = and i64 %t922, 7
  %t924 = icmp eq i64 %t923, 0
  br i1 %t924, label %fixfast298, label %fixslow299
fixfast298:
  %t925 = icmp slt i64 %a0, 0
  %t926 = select i1 %t925, i64 257, i64 1
  br label %fixmerge300
fixslow299:
  %t927 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge300
fixmerge300:
  %t928 = phi i64 [ %t926, %fixfast298 ], [ %t927, %fixslow299 ]
  ret i64 %t928
}

define fastcc i64 @"emit.internal:code:rd-fail-pos"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t932 = icmp eq i64 %argc, 1
  br i1 %t932, label %argok302, label %arityerr301
arityerr301:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.81)
  unreachable
argok302:
  %t933 = or i64 0, %a0
  %t934 = and i64 %t933, 7
  %t935 = icmp eq i64 %t934, 0
  br i1 %t935, label %fixfast303, label %fixslow304
fixfast303:
  %t936 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t937 = extractvalue {i64, i1} %t936, 0
  %t938 = extractvalue {i64, i1} %t936, 1
  br i1 %t938, label %fixslow304, label %fixmerge305
fixslow304:
  %t939 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge305
fixmerge305:
  %t940 = phi i64 [ %t937, %fixfast303 ], [ %t939, %fixslow304 ]
  %t941 = or i64 %t940, 24
  %t942 = and i64 %t941, 7
  %t943 = icmp eq i64 %t942, 0
  br i1 %t943, label %fixfast306, label %fixslow307
fixfast306:
  %t944 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t940, i64 24)
  %t945 = extractvalue {i64, i1} %t944, 0
  %t946 = extractvalue {i64, i1} %t944, 1
  br i1 %t946, label %fixslow307, label %fixmerge308
fixslow307:
  %t947 = call i64 @rt_sub(i64 %t940, i64 24)
  br label %fixmerge308
fixmerge308:
  %t948 = phi i64 [ %t945, %fixfast306 ], [ %t947, %fixslow307 ]
  ret i64 %t948
}

define fastcc i64 @"emit.internal:code:rd-fail"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t952 = icmp eq i64 %argc, 2
  br i1 %t952, label %argok310, label %arityerr309
arityerr309:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.83)
  unreachable
argok310:
  %t953 = load i64, ptr @"emit.internal:rd-fail-code"
  call void @rt_check_callable(i64 %t953)
  %t954 = and i64 %t953, -8
  %t955 = inttoptr i64 %t954 to ptr
  %t956 = load i64, ptr %t955
  %t957 = inttoptr i64 %t956 to ptr
  %t958 = call fastcc i64%t957(i64 %t953, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t959 = call i64 @rt_cons(i64 %a0, i64 %t958)
  ret i64 %t959
}

define fastcc i64 @"emit.internal:code:rd-state"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t963 = icmp eq i64 %argc, 1
  br i1 %t963, label %argok312, label %arityerr311
arityerr311:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.85)
  unreachable
argok312:
  %t964 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t964)
  %t965 = and i64 %t964, -8
  %t966 = inttoptr i64 %t965 to ptr
  %t967 = load i64, ptr %t966
  %t968 = inttoptr i64 %t967 to ptr
  %t969 = call fastcc i64%t968(i64 %t964, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t970 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t970)
  %t971 = and i64 %t970, -8
  %t972 = inttoptr i64 %t971 to ptr
  %t973 = load i64, ptr %t972
  %t974 = inttoptr i64 %t973 to ptr
  %t975 = call fastcc i64%t974(i64 %t970, i64 1, i64 %t969, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t976 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t976)
  %t977 = and i64 %t976, -8
  %t978 = inttoptr i64 %t977 to ptr
  %t979 = load i64, ptr %t978
  %t980 = inttoptr i64 %t979 to ptr
  %t981 = call fastcc i64%t980(i64 %t976, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t982 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t982)
  %t983 = and i64 %t982, -8
  %t984 = inttoptr i64 %t983 to ptr
  %t985 = load i64, ptr %t984
  %t986 = inttoptr i64 %t985 to ptr
  %t987 = call fastcc i64%t986(i64 %t982, i64 1, i64 %t981, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t988 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t988)
  %t989 = and i64 %t988, -8
  %t990 = inttoptr i64 %t989 to ptr
  %t991 = load i64, ptr %t990
  %t992 = inttoptr i64 %t991 to ptr
  %t993 = call fastcc i64%t992(i64 %t988, i64 3, i64 %t975, i64 2, i64 %t987, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t994 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t994)
  %t995 = and i64 %t994, -8
  %t996 = inttoptr i64 %t995 to ptr
  %t997 = load i64, ptr %t996
  %t998 = inttoptr i64 %t997 to ptr
  %t999 = musttail call fastcc i64 %t998(i64 %t994, i64 1, i64 %t993, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t999
}

define fastcc i64 @"emit.internal:code:rd-state-from-cell"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1003 = icmp eq i64 %argc, 1
  br i1 %t1003, label %argok314, label %arityerr313
arityerr313:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.87)
  unreachable
argok314:
  %t1004 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t1004)
  %t1005 = and i64 %t1004, -8
  %t1006 = inttoptr i64 %t1005 to ptr
  %t1007 = load i64, ptr %t1006
  %t1008 = inttoptr i64 %t1007 to ptr
  %t1009 = call fastcc i64%t1008(i64 %t1004, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1010 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t1010)
  %t1011 = and i64 %t1010, -8
  %t1012 = inttoptr i64 %t1011 to ptr
  %t1013 = load i64, ptr %t1012
  %t1014 = inttoptr i64 %t1013 to ptr
  %t1015 = call fastcc i64%t1014(i64 %t1010, i64 1, i64 %t1009, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1016 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t1016)
  %t1017 = and i64 %t1016, -8
  %t1018 = inttoptr i64 %t1017 to ptr
  %t1019 = load i64, ptr %t1018
  %t1020 = inttoptr i64 %t1019 to ptr
  %t1021 = call fastcc i64%t1020(i64 %t1016, i64 3, i64 %a0, i64 2, i64 %t1015, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1022 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t1022)
  %t1023 = and i64 %t1022, -8
  %t1024 = inttoptr i64 %t1023 to ptr
  %t1025 = load i64, ptr %t1024
  %t1026 = inttoptr i64 %t1025 to ptr
  %t1027 = musttail call fastcc i64 %t1026(i64 %t1022, i64 1, i64 %t1021, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1027
}

define fastcc i64 @"emit.internal:code:rd-state-child"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1031 = icmp eq i64 %argc, 1
  br i1 %t1031, label %argok316, label %arityerr315
arityerr315:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.89)
  unreachable
argok316:
  %t1032 = call i64 @rt_vector_ref(i64 %a0, i64 0)
  %t1033 = load i64, ptr @"emit.internal:rd-state-from-cell"
  call void @rt_check_callable(i64 %t1033)
  %t1034 = and i64 %t1033, -8
  %t1035 = inttoptr i64 %t1034 to ptr
  %t1036 = load i64, ptr %t1035
  %t1037 = inttoptr i64 %t1036 to ptr
  %t1038 = musttail call fastcc i64 %t1037(i64 %t1033, i64 1, i64 %t1032, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1038
}

define fastcc i64 @"emit.internal:code:rd-fold?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1042 = icmp eq i64 %argc, 1
  br i1 %t1042, label %argok318, label %arityerr317
arityerr317:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.91)
  unreachable
argok318:
  %t1043 = call i64 @rt_vector_ref(i64 %a0, i64 0)
  %t1044 = call i64 @rt_vector_ref(i64 %t1043, i64 0)
  ret i64 %t1044
}

define fastcc i64 @"emit.internal:code:rd-set-fold!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1048 = icmp eq i64 %argc, 2
  br i1 %t1048, label %argok320, label %arityerr319
arityerr319:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.93)
  unreachable
argok320:
  %t1049 = call i64 @rt_vector_ref(i64 %a0, i64 0)
  %t1050 = call i64 @rt_vector_set(i64 %t1049, i64 0, i64 %a1)
  ret i64 %t1050
}

define fastcc i64 @"emit.internal:code_677"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1054 = icmp eq i64 %argc, 1
  br i1 %t1054, label %argok322, label %arityerr321
arityerr321:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.95)
  unreachable
argok322:
  %t1055 = and i64 %self, -8
  %t1056 = inttoptr i64 %t1055 to ptr
  %t1057 = getelementptr i64, ptr %t1056, i64 1
  %t1058 = load i64, ptr %t1057
  %t1059 = or i64 %a0, %t1058
  %t1060 = and i64 %t1059, 7
  %t1061 = icmp eq i64 %t1060, 0
  br i1 %t1061, label %fixfast323, label %fixslow324
fixfast323:
  %t1062 = icmp eq i64 %a0, %t1058
  %t1063 = select i1 %t1062, i64 257, i64 1
  br label %fixmerge325
fixslow324:
  %t1064 = call i64 @rt_num_eq(i64 %a0, i64 %t1058)
  br label %fixmerge325
fixmerge325:
  %t1065 = phi i64 [ %t1063, %fixfast323 ], [ %t1064, %fixslow324 ]
  %t1066 = icmp ne i64 %t1065, 1
  br i1 %t1066, label %then326, label %else327
then326:
  ret i64 257
else327:
  %t1067 = and i64 %self, -8
  %t1068 = inttoptr i64 %t1067 to ptr
  %t1069 = getelementptr i64, ptr %t1068, i64 2
  %t1070 = load i64, ptr %t1069
  %t1071 = and i64 %self, -8
  %t1072 = inttoptr i64 %t1071 to ptr
  %t1073 = getelementptr i64, ptr %t1072, i64 3
  %t1074 = load i64, ptr %t1073
  %t1075 = or i64 %t1074, %a0
  %t1076 = and i64 %t1075, 7
  %t1077 = icmp eq i64 %t1076, 0
  br i1 %t1077, label %fixfast328, label %fixslow329
fixfast328:
  %t1078 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t1074, i64 %a0)
  %t1079 = extractvalue {i64, i1} %t1078, 0
  %t1080 = extractvalue {i64, i1} %t1078, 1
  br i1 %t1080, label %fixslow329, label %fixmerge330
fixslow329:
  %t1081 = call i64 @rt_add(i64 %t1074, i64 %a0)
  br label %fixmerge330
fixmerge330:
  %t1082 = phi i64 [ %t1079, %fixfast328 ], [ %t1081, %fixslow329 ]
  %t1083 = call i64 @rt_string_ref(i64 %t1070, i64 %t1082)
  %t1084 = call i64 @rt_char_to_integer(i64 %t1083)
  %t1085 = and i64 %self, -8
  %t1086 = inttoptr i64 %t1085 to ptr
  %t1087 = getelementptr i64, ptr %t1086, i64 4
  %t1088 = load i64, ptr %t1087
  %t1089 = call i64 @rt_string_ref(i64 %t1088, i64 %a0)
  %t1090 = call i64 @rt_char_to_integer(i64 %t1089)
  %t1091 = or i64 %t1084, %t1090
  %t1092 = and i64 %t1091, 7
  %t1093 = icmp eq i64 %t1092, 0
  br i1 %t1093, label %fixfast331, label %fixslow332
fixfast331:
  %t1094 = icmp eq i64 %t1084, %t1090
  %t1095 = select i1 %t1094, i64 257, i64 1
  br label %fixmerge333
fixslow332:
  %t1096 = call i64 @rt_num_eq(i64 %t1084, i64 %t1090)
  br label %fixmerge333
fixmerge333:
  %t1097 = phi i64 [ %t1095, %fixfast331 ], [ %t1096, %fixslow332 ]
  %t1098 = icmp ne i64 %t1097, 1
  br i1 %t1098, label %then334, label %else335
then334:
  %t1099 = or i64 %a0, 8
  %t1100 = and i64 %t1099, 7
  %t1101 = icmp eq i64 %t1100, 0
  br i1 %t1101, label %fixfast336, label %fixslow337
fixfast336:
  %t1102 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t1103 = extractvalue {i64, i1} %t1102, 0
  %t1104 = extractvalue {i64, i1} %t1102, 1
  br i1 %t1104, label %fixslow337, label %fixmerge338
fixslow337:
  %t1105 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge338
fixmerge338:
  %t1106 = phi i64 [ %t1103, %fixfast336 ], [ %t1105, %fixslow337 ]
  %t1107 = musttail call fastcc i64 @"emit.internal:code_677"(i64 %self, i64 1, i64 %t1106, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1107
else335:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-match-at?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1108 = icmp eq i64 %argc, 4
  br i1 %t1108, label %argok340, label %arityerr339
arityerr339:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.97)
  unreachable
argok340:
  %t1109 = call i64 @rt_string_length(i64 %a3)
  %t1110 = or i64 %a2, %t1109
  %t1111 = and i64 %t1110, 7
  %t1112 = icmp eq i64 %t1111, 0
  br i1 %t1112, label %fixfast341, label %fixslow342
fixfast341:
  %t1113 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 %t1109)
  %t1114 = extractvalue {i64, i1} %t1113, 0
  %t1115 = extractvalue {i64, i1} %t1113, 1
  br i1 %t1115, label %fixslow342, label %fixmerge343
fixslow342:
  %t1116 = call i64 @rt_add(i64 %a2, i64 %t1109)
  br label %fixmerge343
fixmerge343:
  %t1117 = phi i64 [ %t1114, %fixfast341 ], [ %t1116, %fixslow342 ]
  %t1118 = or i64 %t1117, %a1
  %t1119 = and i64 %t1118, 7
  %t1120 = icmp eq i64 %t1119, 0
  br i1 %t1120, label %fixfast344, label %fixslow345
fixfast344:
  %t1121 = icmp slt i64 %t1117, %a1
  %t1122 = select i1 %t1121, i64 257, i64 1
  br label %fixmerge346
fixslow345:
  %t1123 = call i64 @rt_lt(i64 %t1117, i64 %a1)
  br label %fixmerge346
fixmerge346:
  %t1124 = phi i64 [ %t1122, %fixfast344 ], [ %t1123, %fixslow345 ]
  %t1125 = icmp ne i64 %t1124, 1
  br i1 %t1125, label %then347, label %else348
then347:
  br label %merge349
else348:
  %t1126 = or i64 %t1117, %a1
  %t1127 = and i64 %t1126, 7
  %t1128 = icmp eq i64 %t1127, 0
  br i1 %t1128, label %fixfast350, label %fixslow351
fixfast350:
  %t1129 = icmp eq i64 %t1117, %a1
  %t1130 = select i1 %t1129, i64 257, i64 1
  br label %fixmerge352
fixslow351:
  %t1131 = call i64 @rt_num_eq(i64 %t1117, i64 %a1)
  br label %fixmerge352
fixmerge352:
  %t1132 = phi i64 [ %t1130, %fixfast350 ], [ %t1131, %fixslow351 ]
  br label %merge349
merge349:
  %t1133 = phi i64 [ 257, %then347 ], [ %t1132, %fixmerge352 ]
  %t1134 = icmp ne i64 %t1133, 1
  br i1 %t1134, label %then353, label %else354
then353:
  %t1135 = call ptr @rt_alloc_words(i64 6)
  %t1136 = ptrtoint ptr %t1135 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_677" to i64), ptr %t1135
  %t1137 = or i64 %t1136, 4
  %t1138 = getelementptr i64, ptr %t1135, i64 1
  store i64 %t1109, ptr %t1138
  %t1139 = getelementptr i64, ptr %t1135, i64 2
  store i64 %a0, ptr %t1139
  %t1140 = getelementptr i64, ptr %t1135, i64 3
  store i64 %a2, ptr %t1140
  %t1141 = getelementptr i64, ptr %t1135, i64 4
  store i64 %a3, ptr %t1141
  %t1142 = getelementptr i64, ptr %t1135, i64 5
  store i64 %t1137, ptr %t1142
  %t1143 = musttail call fastcc i64 @"emit.internal:code_677"(i64 %t1137, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1143
else354:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-directive-end"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1147 = icmp eq i64 %argc, 4
  br i1 %t1147, label %argok356, label %arityerr355
arityerr355:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.99)
  unreachable
argok356:
  %t1148 = call i64 @rt_string_length(i64 %a3)
  %t1149 = or i64 %a2, %t1148
  %t1150 = and i64 %t1149, 7
  %t1151 = icmp eq i64 %t1150, 0
  br i1 %t1151, label %fixfast357, label %fixslow358
fixfast357:
  %t1152 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 %t1148)
  %t1153 = extractvalue {i64, i1} %t1152, 0
  %t1154 = extractvalue {i64, i1} %t1152, 1
  br i1 %t1154, label %fixslow358, label %fixmerge359
fixslow358:
  %t1155 = call i64 @rt_add(i64 %a2, i64 %t1148)
  br label %fixmerge359
fixmerge359:
  %t1156 = phi i64 [ %t1153, %fixfast357 ], [ %t1155, %fixslow358 ]
  %t1157 = load i64, ptr @"emit.internal:rd-match-at?"
  call void @rt_check_callable(i64 %t1157)
  %t1158 = and i64 %t1157, -8
  %t1159 = inttoptr i64 %t1158 to ptr
  %t1160 = load i64, ptr %t1159
  %t1161 = inttoptr i64 %t1160 to ptr
  %t1162 = call fastcc i64%t1161(i64 %t1157, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1163 = icmp ne i64 %t1162, 1
  br i1 %t1163, label %then360, label %else361
then360:
  %t1164 = or i64 %t1156, %a1
  %t1165 = and i64 %t1164, 7
  %t1166 = icmp eq i64 %t1165, 0
  br i1 %t1166, label %fixfast362, label %fixslow363
fixfast362:
  %t1167 = icmp eq i64 %t1156, %a1
  %t1168 = select i1 %t1167, i64 257, i64 1
  br label %fixmerge364
fixslow363:
  %t1169 = call i64 @rt_num_eq(i64 %t1156, i64 %a1)
  br label %fixmerge364
fixmerge364:
  %t1170 = phi i64 [ %t1168, %fixfast362 ], [ %t1169, %fixslow363 ]
  %t1171 = icmp ne i64 %t1170, 1
  br i1 %t1171, label %then365, label %else366
then365:
  br label %merge367
else366:
  %t1172 = call i64 @rt_string_ref(i64 %a0, i64 %t1156)
  %t1173 = load i64, ptr @"emit.internal:rd-delim?"
  call void @rt_check_callable(i64 %t1173)
  %t1174 = and i64 %t1173, -8
  %t1175 = inttoptr i64 %t1174 to ptr
  %t1176 = load i64, ptr %t1175
  %t1177 = inttoptr i64 %t1176 to ptr
  %t1178 = call fastcc i64%t1177(i64 %t1173, i64 1, i64 %t1172, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge367
merge367:
  %t1179 = phi i64 [ %t1170, %then365 ], [ %t1178, %else366 ]
  %t1180 = icmp ne i64 %t1179, 1
  br i1 %t1180, label %then368, label %else369
then368:
  ret i64 %t1156
else369:
  ret i64 1
else361:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-skip-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1184 = icmp eq i64 %argc, 3
  br i1 %t1184, label %argok371, label %arityerr370
arityerr370:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.101)
  unreachable
argok371:
  %t1185 = or i64 %a2, %a1
  %t1186 = and i64 %t1185, 7
  %t1187 = icmp eq i64 %t1186, 0
  br i1 %t1187, label %fixfast372, label %fixslow373
fixfast372:
  %t1188 = icmp slt i64 %a2, %a1
  %t1189 = select i1 %t1188, i64 257, i64 1
  br label %fixmerge374
fixslow373:
  %t1190 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge374
fixmerge374:
  %t1191 = phi i64 [ %t1189, %fixfast372 ], [ %t1190, %fixslow373 ]
  %t1192 = icmp ne i64 %t1191, 1
  br i1 %t1192, label %then375, label %else376
then375:
  %t1193 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1194 = call i64 @rt_char_to_integer(i64 %t1193)
  %t1195 = or i64 %t1194, 80
  %t1196 = and i64 %t1195, 7
  %t1197 = icmp eq i64 %t1196, 0
  br i1 %t1197, label %fixfast377, label %fixslow378
fixfast377:
  %t1198 = icmp eq i64 %t1194, 80
  %t1199 = select i1 %t1198, i64 257, i64 1
  br label %fixmerge379
fixslow378:
  %t1200 = call i64 @rt_num_eq(i64 %t1194, i64 80)
  br label %fixmerge379
fixmerge379:
  %t1201 = phi i64 [ %t1199, %fixfast377 ], [ %t1200, %fixslow378 ]
  %t1202 = icmp ne i64 %t1201, 1
  br i1 %t1202, label %then380, label %else381
then380:
  %t1203 = or i64 %a2, 8
  %t1204 = and i64 %t1203, 7
  %t1205 = icmp eq i64 %t1204, 0
  br i1 %t1205, label %fixfast382, label %fixslow383
fixfast382:
  %t1206 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1207 = extractvalue {i64, i1} %t1206, 0
  %t1208 = extractvalue {i64, i1} %t1206, 1
  br i1 %t1208, label %fixslow383, label %fixmerge384
fixslow383:
  %t1209 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge384
fixmerge384:
  %t1210 = phi i64 [ %t1207, %fixfast382 ], [ %t1209, %fixslow383 ]
  ret i64 %t1210
else381:
  %t1211 = or i64 %a2, 8
  %t1212 = and i64 %t1211, 7
  %t1213 = icmp eq i64 %t1212, 0
  br i1 %t1213, label %fixfast385, label %fixslow386
fixfast385:
  %t1214 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1215 = extractvalue {i64, i1} %t1214, 0
  %t1216 = extractvalue {i64, i1} %t1214, 1
  br i1 %t1216, label %fixslow386, label %fixmerge387
fixslow386:
  %t1217 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge387
fixmerge387:
  %t1218 = phi i64 [ %t1215, %fixfast385 ], [ %t1217, %fixslow386 ]
  %t1219 = load i64, ptr @"emit.internal:rd-skip-line"
  call void @rt_check_callable(i64 %t1219)
  %t1220 = and i64 %t1219, -8
  %t1221 = inttoptr i64 %t1220 to ptr
  %t1222 = load i64, ptr %t1221
  %t1223 = inttoptr i64 %t1222 to ptr
  %t1224 = musttail call fastcc i64 %t1223(i64 %t1219, i64 3, i64 %a0, i64 %a1, i64 %t1218, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1224
else376:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-block-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1228 = icmp eq i64 %argc, 3
  br i1 %t1228, label %argok389, label %arityerr388
arityerr388:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.103)
  unreachable
argok389:
  %t1229 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1230 = call i64 @rt_char_to_integer(i64 %t1229)
  %t1231 = or i64 %t1230, 280
  %t1232 = and i64 %t1231, 7
  %t1233 = icmp eq i64 %t1232, 0
  br i1 %t1233, label %fixfast390, label %fixslow391
fixfast390:
  %t1234 = icmp eq i64 %t1230, 280
  %t1235 = select i1 %t1234, i64 257, i64 1
  br label %fixmerge392
fixslow391:
  %t1236 = call i64 @rt_num_eq(i64 %t1230, i64 280)
  br label %fixmerge392
fixmerge392:
  %t1237 = phi i64 [ %t1235, %fixfast390 ], [ %t1236, %fixslow391 ]
  %t1238 = icmp ne i64 %t1237, 1
  br i1 %t1238, label %then393, label %else394
then393:
  %t1239 = or i64 %a2, 8
  %t1240 = and i64 %t1239, 7
  %t1241 = icmp eq i64 %t1240, 0
  br i1 %t1241, label %fixfast395, label %fixslow396
fixfast395:
  %t1242 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1243 = extractvalue {i64, i1} %t1242, 0
  %t1244 = extractvalue {i64, i1} %t1242, 1
  br i1 %t1244, label %fixslow396, label %fixmerge397
fixslow396:
  %t1245 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge397
fixmerge397:
  %t1246 = phi i64 [ %t1243, %fixfast395 ], [ %t1245, %fixslow396 ]
  %t1247 = or i64 %t1246, %a1
  %t1248 = and i64 %t1247, 7
  %t1249 = icmp eq i64 %t1248, 0
  br i1 %t1249, label %fixfast398, label %fixslow399
fixfast398:
  %t1250 = icmp slt i64 %t1246, %a1
  %t1251 = select i1 %t1250, i64 257, i64 1
  br label %fixmerge400
fixslow399:
  %t1252 = call i64 @rt_lt(i64 %t1246, i64 %a1)
  br label %fixmerge400
fixmerge400:
  %t1253 = phi i64 [ %t1251, %fixfast398 ], [ %t1252, %fixslow399 ]
  %t1254 = icmp ne i64 %t1253, 1
  br i1 %t1254, label %then401, label %else402
then401:
  %t1255 = or i64 %a2, 8
  %t1256 = and i64 %t1255, 7
  %t1257 = icmp eq i64 %t1256, 0
  br i1 %t1257, label %fixfast403, label %fixslow404
fixfast403:
  %t1258 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1259 = extractvalue {i64, i1} %t1258, 0
  %t1260 = extractvalue {i64, i1} %t1258, 1
  br i1 %t1260, label %fixslow404, label %fixmerge405
fixslow404:
  %t1261 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge405
fixmerge405:
  %t1262 = phi i64 [ %t1259, %fixfast403 ], [ %t1261, %fixslow404 ]
  %t1263 = call i64 @rt_string_ref(i64 %a0, i64 %t1262)
  %t1264 = call i64 @rt_char_to_integer(i64 %t1263)
  %t1265 = or i64 %t1264, 992
  %t1266 = and i64 %t1265, 7
  %t1267 = icmp eq i64 %t1266, 0
  br i1 %t1267, label %fixfast406, label %fixslow407
fixfast406:
  %t1268 = icmp eq i64 %t1264, 992
  %t1269 = select i1 %t1268, i64 257, i64 1
  br label %fixmerge408
fixslow407:
  %t1270 = call i64 @rt_num_eq(i64 %t1264, i64 992)
  br label %fixmerge408
fixmerge408:
  %t1271 = phi i64 [ %t1269, %fixfast406 ], [ %t1270, %fixslow407 ]
  ret i64 %t1271
else402:
  ret i64 1
else394:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-skip-block"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1275 = icmp eq i64 %argc, 5
  br i1 %t1275, label %argok410, label %arityerr409
arityerr409:
  call void @rt_arity_error(i64 5, i64 %argc, ptr @.proc.105)
  unreachable
argok410:
  %t1276 = or i64 %a2, 8
  %t1277 = and i64 %t1276, 7
  %t1278 = icmp eq i64 %t1277, 0
  br i1 %t1278, label %fixfast411, label %fixslow412
fixfast411:
  %t1279 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1280 = extractvalue {i64, i1} %t1279, 0
  %t1281 = extractvalue {i64, i1} %t1279, 1
  br i1 %t1281, label %fixslow412, label %fixmerge413
fixslow412:
  %t1282 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge413
fixmerge413:
  %t1283 = phi i64 [ %t1280, %fixfast411 ], [ %t1282, %fixslow412 ]
  %t1284 = or i64 %t1283, %a1
  %t1285 = and i64 %t1284, 7
  %t1286 = icmp eq i64 %t1285, 0
  br i1 %t1286, label %fixfast414, label %fixslow415
fixfast414:
  %t1287 = icmp slt i64 %t1283, %a1
  %t1288 = select i1 %t1287, i64 257, i64 1
  br label %fixmerge416
fixslow415:
  %t1289 = call i64 @rt_lt(i64 %t1283, i64 %a1)
  br label %fixmerge416
fixmerge416:
  %t1290 = phi i64 [ %t1288, %fixfast414 ], [ %t1289, %fixslow415 ]
  %t1291 = icmp ne i64 %t1290, 1
  br i1 %t1291, label %then417, label %else418
then417:
  %t1292 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1293 = call i64 @rt_char_to_integer(i64 %t1292)
  %t1294 = or i64 %a2, 8
  %t1295 = and i64 %t1294, 7
  %t1296 = icmp eq i64 %t1295, 0
  br i1 %t1296, label %fixfast419, label %fixslow420
fixfast419:
  %t1297 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1298 = extractvalue {i64, i1} %t1297, 0
  %t1299 = extractvalue {i64, i1} %t1297, 1
  br i1 %t1299, label %fixslow420, label %fixmerge421
fixslow420:
  %t1300 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge421
fixmerge421:
  %t1301 = phi i64 [ %t1298, %fixfast419 ], [ %t1300, %fixslow420 ]
  %t1302 = call i64 @rt_string_ref(i64 %a0, i64 %t1301)
  %t1303 = call i64 @rt_char_to_integer(i64 %t1302)
  %t1304 = or i64 %t1293, 992
  %t1305 = and i64 %t1304, 7
  %t1306 = icmp eq i64 %t1305, 0
  br i1 %t1306, label %fixfast422, label %fixslow423
fixfast422:
  %t1307 = icmp eq i64 %t1293, 992
  %t1308 = select i1 %t1307, i64 257, i64 1
  br label %fixmerge424
fixslow423:
  %t1309 = call i64 @rt_num_eq(i64 %t1293, i64 992)
  br label %fixmerge424
fixmerge424:
  %t1310 = phi i64 [ %t1308, %fixfast422 ], [ %t1309, %fixslow423 ]
  %t1311 = icmp ne i64 %t1310, 1
  br i1 %t1311, label %then425, label %else426
then425:
  %t1312 = or i64 %t1303, 280
  %t1313 = and i64 %t1312, 7
  %t1314 = icmp eq i64 %t1313, 0
  br i1 %t1314, label %fixfast428, label %fixslow429
fixfast428:
  %t1315 = icmp eq i64 %t1303, 280
  %t1316 = select i1 %t1315, i64 257, i64 1
  br label %fixmerge430
fixslow429:
  %t1317 = call i64 @rt_num_eq(i64 %t1303, i64 280)
  br label %fixmerge430
fixmerge430:
  %t1318 = phi i64 [ %t1316, %fixfast428 ], [ %t1317, %fixslow429 ]
  br label %merge427
else426:
  br label %merge427
merge427:
  %t1319 = phi i64 [ %t1318, %fixmerge430 ], [ 1, %else426 ]
  %t1320 = icmp ne i64 %t1319, 1
  br i1 %t1320, label %then431, label %else432
then431:
  %t1321 = or i64 %a3, 8
  %t1322 = and i64 %t1321, 7
  %t1323 = icmp eq i64 %t1322, 0
  br i1 %t1323, label %fixfast433, label %fixslow434
fixfast433:
  %t1324 = icmp eq i64 %a3, 8
  %t1325 = select i1 %t1324, i64 257, i64 1
  br label %fixmerge435
fixslow434:
  %t1326 = call i64 @rt_num_eq(i64 %a3, i64 8)
  br label %fixmerge435
fixmerge435:
  %t1327 = phi i64 [ %t1325, %fixfast433 ], [ %t1326, %fixslow434 ]
  %t1328 = icmp ne i64 %t1327, 1
  br i1 %t1328, label %then436, label %else437
then436:
  %t1329 = or i64 %a2, 16
  %t1330 = and i64 %t1329, 7
  %t1331 = icmp eq i64 %t1330, 0
  br i1 %t1331, label %fixfast438, label %fixslow439
fixfast438:
  %t1332 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t1333 = extractvalue {i64, i1} %t1332, 0
  %t1334 = extractvalue {i64, i1} %t1332, 1
  br i1 %t1334, label %fixslow439, label %fixmerge440
fixslow439:
  %t1335 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge440
fixmerge440:
  %t1336 = phi i64 [ %t1333, %fixfast438 ], [ %t1335, %fixslow439 ]
  ret i64 %t1336
else437:
  %t1337 = or i64 %a2, 16
  %t1338 = and i64 %t1337, 7
  %t1339 = icmp eq i64 %t1338, 0
  br i1 %t1339, label %fixfast441, label %fixslow442
fixfast441:
  %t1340 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t1341 = extractvalue {i64, i1} %t1340, 0
  %t1342 = extractvalue {i64, i1} %t1340, 1
  br i1 %t1342, label %fixslow442, label %fixmerge443
fixslow442:
  %t1343 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge443
fixmerge443:
  %t1344 = phi i64 [ %t1341, %fixfast441 ], [ %t1343, %fixslow442 ]
  %t1345 = or i64 %a3, 8
  %t1346 = and i64 %t1345, 7
  %t1347 = icmp eq i64 %t1346, 0
  br i1 %t1347, label %fixfast444, label %fixslow445
fixfast444:
  %t1348 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a3, i64 8)
  %t1349 = extractvalue {i64, i1} %t1348, 0
  %t1350 = extractvalue {i64, i1} %t1348, 1
  br i1 %t1350, label %fixslow445, label %fixmerge446
fixslow445:
  %t1351 = call i64 @rt_sub(i64 %a3, i64 8)
  br label %fixmerge446
fixmerge446:
  %t1352 = phi i64 [ %t1349, %fixfast444 ], [ %t1351, %fixslow445 ]
  %t1353 = load i64, ptr @"emit.internal:rd-skip-block"
  call void @rt_check_callable(i64 %t1353)
  %t1354 = and i64 %t1353, -8
  %t1355 = inttoptr i64 %t1354 to ptr
  %t1356 = load i64, ptr %t1355
  %t1357 = inttoptr i64 %t1356 to ptr
  %t1358 = musttail call fastcc i64 %t1357(i64 %t1353, i64 5, i64 %a0, i64 %a1, i64 %t1344, i64 %t1352, i64 %a4, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1358
else432:
  %t1359 = or i64 %t1293, 280
  %t1360 = and i64 %t1359, 7
  %t1361 = icmp eq i64 %t1360, 0
  br i1 %t1361, label %fixfast447, label %fixslow448
fixfast447:
  %t1362 = icmp eq i64 %t1293, 280
  %t1363 = select i1 %t1362, i64 257, i64 1
  br label %fixmerge449
fixslow448:
  %t1364 = call i64 @rt_num_eq(i64 %t1293, i64 280)
  br label %fixmerge449
fixmerge449:
  %t1365 = phi i64 [ %t1363, %fixfast447 ], [ %t1364, %fixslow448 ]
  %t1366 = icmp ne i64 %t1365, 1
  br i1 %t1366, label %then450, label %else451
then450:
  %t1367 = or i64 %t1303, 992
  %t1368 = and i64 %t1367, 7
  %t1369 = icmp eq i64 %t1368, 0
  br i1 %t1369, label %fixfast453, label %fixslow454
fixfast453:
  %t1370 = icmp eq i64 %t1303, 992
  %t1371 = select i1 %t1370, i64 257, i64 1
  br label %fixmerge455
fixslow454:
  %t1372 = call i64 @rt_num_eq(i64 %t1303, i64 992)
  br label %fixmerge455
fixmerge455:
  %t1373 = phi i64 [ %t1371, %fixfast453 ], [ %t1372, %fixslow454 ]
  br label %merge452
else451:
  br label %merge452
merge452:
  %t1374 = phi i64 [ %t1373, %fixmerge455 ], [ 1, %else451 ]
  %t1375 = icmp ne i64 %t1374, 1
  br i1 %t1375, label %then456, label %else457
then456:
  %t1376 = or i64 %a2, 16
  %t1377 = and i64 %t1376, 7
  %t1378 = icmp eq i64 %t1377, 0
  br i1 %t1378, label %fixfast458, label %fixslow459
fixfast458:
  %t1379 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t1380 = extractvalue {i64, i1} %t1379, 0
  %t1381 = extractvalue {i64, i1} %t1379, 1
  br i1 %t1381, label %fixslow459, label %fixmerge460
fixslow459:
  %t1382 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge460
fixmerge460:
  %t1383 = phi i64 [ %t1380, %fixfast458 ], [ %t1382, %fixslow459 ]
  %t1384 = or i64 %a3, 8
  %t1385 = and i64 %t1384, 7
  %t1386 = icmp eq i64 %t1385, 0
  br i1 %t1386, label %fixfast461, label %fixslow462
fixfast461:
  %t1387 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a3, i64 8)
  %t1388 = extractvalue {i64, i1} %t1387, 0
  %t1389 = extractvalue {i64, i1} %t1387, 1
  br i1 %t1389, label %fixslow462, label %fixmerge463
fixslow462:
  %t1390 = call i64 @rt_add(i64 %a3, i64 8)
  br label %fixmerge463
fixmerge463:
  %t1391 = phi i64 [ %t1388, %fixfast461 ], [ %t1390, %fixslow462 ]
  %t1392 = load i64, ptr @"emit.internal:rd-skip-block"
  call void @rt_check_callable(i64 %t1392)
  %t1393 = and i64 %t1392, -8
  %t1394 = inttoptr i64 %t1393 to ptr
  %t1395 = load i64, ptr %t1394
  %t1396 = inttoptr i64 %t1395 to ptr
  %t1397 = musttail call fastcc i64 %t1396(i64 %t1392, i64 5, i64 %a0, i64 %a1, i64 %t1383, i64 %t1391, i64 %a4, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1397
else457:
  %t1398 = or i64 %a2, 8
  %t1399 = and i64 %t1398, 7
  %t1400 = icmp eq i64 %t1399, 0
  br i1 %t1400, label %fixfast464, label %fixslow465
fixfast464:
  %t1401 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1402 = extractvalue {i64, i1} %t1401, 0
  %t1403 = extractvalue {i64, i1} %t1401, 1
  br i1 %t1403, label %fixslow465, label %fixmerge466
fixslow465:
  %t1404 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge466
fixmerge466:
  %t1405 = phi i64 [ %t1402, %fixfast464 ], [ %t1404, %fixslow465 ]
  %t1406 = load i64, ptr @"emit.internal:rd-skip-block"
  call void @rt_check_callable(i64 %t1406)
  %t1407 = and i64 %t1406, -8
  %t1408 = inttoptr i64 %t1407 to ptr
  %t1409 = load i64, ptr %t1408
  %t1410 = inttoptr i64 %t1409 to ptr
  %t1411 = musttail call fastcc i64 %t1410(i64 %t1406, i64 5, i64 %a0, i64 %a1, i64 %t1405, i64 %a3, i64 %a4, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1411
else418:
  %t1412 = load i64, ptr @"emit.internal:rd-fail-code"
  call void @rt_check_callable(i64 %t1412)
  %t1413 = and i64 %t1412, -8
  %t1414 = inttoptr i64 %t1413 to ptr
  %t1415 = load i64, ptr %t1414
  %t1416 = inttoptr i64 %t1415 to ptr
  %t1417 = musttail call fastcc i64 %t1416(i64 %t1412, i64 1, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1417
}

define fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1421 = icmp eq i64 %argc, 4
  br i1 %t1421, label %argok468, label %arityerr467
arityerr467:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.107)
  unreachable
argok468:
  %t1422 = or i64 0, %a2
  %t1423 = and i64 %t1422, 7
  %t1424 = icmp eq i64 %t1423, 0
  br i1 %t1424, label %fixfast469, label %fixslow470
fixfast469:
  %t1425 = icmp slt i64 0, %a2
  %t1426 = select i1 %t1425, i64 257, i64 1
  br label %fixmerge471
fixslow470:
  %t1427 = call i64 @rt_lt(i64 0, i64 %a2)
  br label %fixmerge471
fixmerge471:
  %t1428 = phi i64 [ %t1426, %fixfast469 ], [ %t1427, %fixslow470 ]
  %t1429 = icmp ne i64 %t1428, 1
  br i1 %t1429, label %then472, label %else473
then472:
  br label %merge474
else473:
  %t1430 = or i64 0, %a2
  %t1431 = and i64 %t1430, 7
  %t1432 = icmp eq i64 %t1431, 0
  br i1 %t1432, label %fixfast475, label %fixslow476
fixfast475:
  %t1433 = icmp eq i64 0, %a2
  %t1434 = select i1 %t1433, i64 257, i64 1
  br label %fixmerge477
fixslow476:
  %t1435 = call i64 @rt_num_eq(i64 0, i64 %a2)
  br label %fixmerge477
fixmerge477:
  %t1436 = phi i64 [ %t1434, %fixfast475 ], [ %t1435, %fixslow476 ]
  br label %merge474
merge474:
  %t1437 = phi i64 [ 257, %then472 ], [ %t1436, %fixmerge477 ]
  %t1438 = icmp ne i64 %t1437, 1
  br i1 %t1438, label %then478, label %else479
then478:
  %t1439 = or i64 %a2, %a1
  %t1440 = and i64 %t1439, 7
  %t1441 = icmp eq i64 %t1440, 0
  br i1 %t1441, label %fixfast481, label %fixslow482
fixfast481:
  %t1442 = icmp slt i64 %a2, %a1
  %t1443 = select i1 %t1442, i64 257, i64 1
  br label %fixmerge483
fixslow482:
  %t1444 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge483
fixmerge483:
  %t1445 = phi i64 [ %t1443, %fixfast481 ], [ %t1444, %fixslow482 ]
  br label %merge480
else479:
  br label %merge480
merge480:
  %t1446 = phi i64 [ %t1445, %fixmerge483 ], [ 1, %else479 ]
  %t1447 = icmp ne i64 %t1446, 1
  br i1 %t1447, label %then484, label %else485
then484:
  %t1448 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1449 = load i64, ptr @"emit.internal:rd-ws?"
  call void @rt_check_callable(i64 %t1449)
  %t1450 = and i64 %t1449, -8
  %t1451 = inttoptr i64 %t1450 to ptr
  %t1452 = load i64, ptr %t1451
  %t1453 = inttoptr i64 %t1452 to ptr
  %t1454 = call fastcc i64%t1453(i64 %t1449, i64 1, i64 %t1448, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1455 = icmp ne i64 %t1454, 1
  br i1 %t1455, label %then486, label %else487
then486:
  %t1456 = or i64 %a2, 8
  %t1457 = and i64 %t1456, 7
  %t1458 = icmp eq i64 %t1457, 0
  br i1 %t1458, label %fixfast488, label %fixslow489
fixfast488:
  %t1459 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1460 = extractvalue {i64, i1} %t1459, 0
  %t1461 = extractvalue {i64, i1} %t1459, 1
  br i1 %t1461, label %fixslow489, label %fixmerge490
fixslow489:
  %t1462 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge490
fixmerge490:
  %t1463 = phi i64 [ %t1460, %fixfast488 ], [ %t1462, %fixslow489 ]
  %t1464 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1464)
  %t1465 = and i64 %t1464, -8
  %t1466 = inttoptr i64 %t1465 to ptr
  %t1467 = load i64, ptr %t1466
  %t1468 = inttoptr i64 %t1467 to ptr
  %t1469 = musttail call fastcc i64 %t1468(i64 %t1464, i64 4, i64 %a0, i64 %a1, i64 %t1463, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1469
else487:
  %t1470 = call i64 @rt_char_to_integer(i64 %t1448)
  %t1471 = or i64 %t1470, 472
  %t1472 = and i64 %t1471, 7
  %t1473 = icmp eq i64 %t1472, 0
  br i1 %t1473, label %fixfast491, label %fixslow492
fixfast491:
  %t1474 = icmp eq i64 %t1470, 472
  %t1475 = select i1 %t1474, i64 257, i64 1
  br label %fixmerge493
fixslow492:
  %t1476 = call i64 @rt_num_eq(i64 %t1470, i64 472)
  br label %fixmerge493
fixmerge493:
  %t1477 = phi i64 [ %t1475, %fixfast491 ], [ %t1476, %fixslow492 ]
  %t1478 = icmp ne i64 %t1477, 1
  br i1 %t1478, label %then494, label %else495
then494:
  %t1479 = or i64 %a2, 8
  %t1480 = and i64 %t1479, 7
  %t1481 = icmp eq i64 %t1480, 0
  br i1 %t1481, label %fixfast496, label %fixslow497
fixfast496:
  %t1482 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1483 = extractvalue {i64, i1} %t1482, 0
  %t1484 = extractvalue {i64, i1} %t1482, 1
  br i1 %t1484, label %fixslow497, label %fixmerge498
fixslow497:
  %t1485 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge498
fixmerge498:
  %t1486 = phi i64 [ %t1483, %fixfast496 ], [ %t1485, %fixslow497 ]
  %t1487 = load i64, ptr @"emit.internal:rd-skip-line"
  call void @rt_check_callable(i64 %t1487)
  %t1488 = and i64 %t1487, -8
  %t1489 = inttoptr i64 %t1488 to ptr
  %t1490 = load i64, ptr %t1489
  %t1491 = inttoptr i64 %t1490 to ptr
  %t1492 = call fastcc i64%t1491(i64 %t1487, i64 3, i64 %a0, i64 %a1, i64 %t1486, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1493 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1493)
  %t1494 = and i64 %t1493, -8
  %t1495 = inttoptr i64 %t1494 to ptr
  %t1496 = load i64, ptr %t1495
  %t1497 = inttoptr i64 %t1496 to ptr
  %t1498 = musttail call fastcc i64 %t1497(i64 %t1493, i64 4, i64 %a0, i64 %a1, i64 %t1492, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1498
else495:
  %t1499 = load i64, ptr @"emit.internal:rd-block-open?"
  call void @rt_check_callable(i64 %t1499)
  %t1500 = and i64 %t1499, -8
  %t1501 = inttoptr i64 %t1500 to ptr
  %t1502 = load i64, ptr %t1501
  %t1503 = inttoptr i64 %t1502 to ptr
  %t1504 = call fastcc i64%t1503(i64 %t1499, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1505 = icmp ne i64 %t1504, 1
  br i1 %t1505, label %then499, label %else500
then499:
  %t1506 = or i64 %a2, 16
  %t1507 = and i64 %t1506, 7
  %t1508 = icmp eq i64 %t1507, 0
  br i1 %t1508, label %fixfast501, label %fixslow502
fixfast501:
  %t1509 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t1510 = extractvalue {i64, i1} %t1509, 0
  %t1511 = extractvalue {i64, i1} %t1509, 1
  br i1 %t1511, label %fixslow502, label %fixmerge503
fixslow502:
  %t1512 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge503
fixmerge503:
  %t1513 = phi i64 [ %t1510, %fixfast501 ], [ %t1512, %fixslow502 ]
  %t1514 = load i64, ptr @"emit.internal:rd-skip-block"
  call void @rt_check_callable(i64 %t1514)
  %t1515 = and i64 %t1514, -8
  %t1516 = inttoptr i64 %t1515 to ptr
  %t1517 = load i64, ptr %t1516
  %t1518 = inttoptr i64 %t1517 to ptr
  %t1519 = call fastcc i64%t1518(i64 %t1514, i64 5, i64 %a0, i64 %a1, i64 %t1513, i64 8, i64 %a2, i64 0, i64 0, i64 0, ptr null)
  %t1520 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t1520)
  %t1521 = and i64 %t1520, -8
  %t1522 = inttoptr i64 %t1521 to ptr
  %t1523 = load i64, ptr %t1522
  %t1524 = inttoptr i64 %t1523 to ptr
  %t1525 = call fastcc i64%t1524(i64 %t1520, i64 1, i64 %t1519, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1526 = icmp ne i64 %t1525, 1
  br i1 %t1526, label %then504, label %else505
then504:
  ret i64 %t1519
else505:
  %t1527 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1527)
  %t1528 = and i64 %t1527, -8
  %t1529 = inttoptr i64 %t1528 to ptr
  %t1530 = load i64, ptr %t1529
  %t1531 = inttoptr i64 %t1530 to ptr
  %t1532 = musttail call fastcc i64 %t1531(i64 %t1527, i64 4, i64 %a0, i64 %a1, i64 %t1519, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1532
else500:
  %t1533 = ptrtoint ptr @.str.obj.109 to i64
  %t1534 = or i64 %t1533, 7
  %t1535 = load i64, ptr @"emit.internal:rd-directive-end"
  call void @rt_check_callable(i64 %t1535)
  %t1536 = and i64 %t1535, -8
  %t1537 = inttoptr i64 %t1536 to ptr
  %t1538 = load i64, ptr %t1537
  %t1539 = inttoptr i64 %t1538 to ptr
  %t1540 = call fastcc i64%t1539(i64 %t1535, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %t1534, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1541 = icmp ne i64 %t1540, 1
  br i1 %t1541, label %then506, label %else507
then506:
  %t1542 = load i64, ptr @"emit.internal:rd-set-fold!"
  call void @rt_check_callable(i64 %t1542)
  %t1543 = and i64 %t1542, -8
  %t1544 = inttoptr i64 %t1543 to ptr
  %t1545 = load i64, ptr %t1544
  %t1546 = inttoptr i64 %t1545 to ptr
  %t1547 = call fastcc i64%t1546(i64 %t1542, i64 2, i64 %a3, i64 257, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1548 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1548)
  %t1549 = and i64 %t1548, -8
  %t1550 = inttoptr i64 %t1549 to ptr
  %t1551 = load i64, ptr %t1550
  %t1552 = inttoptr i64 %t1551 to ptr
  %t1553 = musttail call fastcc i64 %t1552(i64 %t1548, i64 4, i64 %a0, i64 %a1, i64 %t1540, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1553
else507:
  %t1554 = ptrtoint ptr @.str.obj.111 to i64
  %t1555 = or i64 %t1554, 7
  %t1556 = load i64, ptr @"emit.internal:rd-directive-end"
  call void @rt_check_callable(i64 %t1556)
  %t1557 = and i64 %t1556, -8
  %t1558 = inttoptr i64 %t1557 to ptr
  %t1559 = load i64, ptr %t1558
  %t1560 = inttoptr i64 %t1559 to ptr
  %t1561 = call fastcc i64%t1560(i64 %t1556, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %t1555, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1562 = icmp ne i64 %t1561, 1
  br i1 %t1562, label %then508, label %else509
then508:
  %t1563 = load i64, ptr @"emit.internal:rd-set-fold!"
  call void @rt_check_callable(i64 %t1563)
  %t1564 = and i64 %t1563, -8
  %t1565 = inttoptr i64 %t1564 to ptr
  %t1566 = load i64, ptr %t1565
  %t1567 = inttoptr i64 %t1566 to ptr
  %t1568 = call fastcc i64%t1567(i64 %t1563, i64 2, i64 %a3, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1569 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1569)
  %t1570 = and i64 %t1569, -8
  %t1571 = inttoptr i64 %t1570 to ptr
  %t1572 = load i64, ptr %t1571
  %t1573 = inttoptr i64 %t1572 to ptr
  %t1574 = musttail call fastcc i64 %t1573(i64 %t1569, i64 4, i64 %a0, i64 %a1, i64 %t1561, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1574
else509:
  ret i64 %a2
else485:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-token-end"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1578 = icmp eq i64 %argc, 3
  br i1 %t1578, label %argok511, label %arityerr510
arityerr510:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.113)
  unreachable
argok511:
  %t1579 = or i64 %a2, %a1
  %t1580 = and i64 %t1579, 7
  %t1581 = icmp eq i64 %t1580, 0
  br i1 %t1581, label %fixfast512, label %fixslow513
fixfast512:
  %t1582 = icmp slt i64 %a2, %a1
  %t1583 = select i1 %t1582, i64 257, i64 1
  br label %fixmerge514
fixslow513:
  %t1584 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge514
fixmerge514:
  %t1585 = phi i64 [ %t1583, %fixfast512 ], [ %t1584, %fixslow513 ]
  %t1586 = icmp ne i64 %t1585, 1
  br i1 %t1586, label %then515, label %else516
then515:
  %t1587 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1588 = load i64, ptr @"emit.internal:rd-delim?"
  call void @rt_check_callable(i64 %t1588)
  %t1589 = and i64 %t1588, -8
  %t1590 = inttoptr i64 %t1589 to ptr
  %t1591 = load i64, ptr %t1590
  %t1592 = inttoptr i64 %t1591 to ptr
  %t1593 = call fastcc i64%t1592(i64 %t1588, i64 1, i64 %t1587, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1594 = icmp ne i64 %t1593, 1
  br i1 %t1594, label %then517, label %else518
then517:
  ret i64 %a2
else518:
  %t1595 = or i64 %a2, 8
  %t1596 = and i64 %t1595, 7
  %t1597 = icmp eq i64 %t1596, 0
  br i1 %t1597, label %fixfast519, label %fixslow520
fixfast519:
  %t1598 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1599 = extractvalue {i64, i1} %t1598, 0
  %t1600 = extractvalue {i64, i1} %t1598, 1
  br i1 %t1600, label %fixslow520, label %fixmerge521
fixslow520:
  %t1601 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge521
fixmerge521:
  %t1602 = phi i64 [ %t1599, %fixfast519 ], [ %t1601, %fixslow520 ]
  %t1603 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t1603)
  %t1604 = and i64 %t1603, -8
  %t1605 = inttoptr i64 %t1604 to ptr
  %t1606 = load i64, ptr %t1605
  %t1607 = inttoptr i64 %t1606 to ptr
  %t1608 = musttail call fastcc i64 %t1607(i64 %t1603, i64 3, i64 %a0, i64 %a1, i64 %t1602, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1608
else516:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-all-digits?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1612 = icmp eq i64 %argc, 3
  br i1 %t1612, label %argok523, label %arityerr522
arityerr522:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.115)
  unreachable
argok523:
  %t1613 = or i64 %a1, %a2
  %t1614 = and i64 %t1613, 7
  %t1615 = icmp eq i64 %t1614, 0
  br i1 %t1615, label %fixfast524, label %fixslow525
fixfast524:
  %t1616 = icmp slt i64 %a1, %a2
  %t1617 = select i1 %t1616, i64 257, i64 1
  br label %fixmerge526
fixslow525:
  %t1618 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge526
fixmerge526:
  %t1619 = phi i64 [ %t1617, %fixfast524 ], [ %t1618, %fixslow525 ]
  %t1620 = icmp ne i64 %t1619, 1
  br i1 %t1620, label %then527, label %else528
then527:
  %t1621 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t1622 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t1622)
  %t1623 = and i64 %t1622, -8
  %t1624 = inttoptr i64 %t1623 to ptr
  %t1625 = load i64, ptr %t1624
  %t1626 = inttoptr i64 %t1625 to ptr
  %t1627 = call fastcc i64%t1626(i64 %t1622, i64 1, i64 %t1621, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1628 = icmp ne i64 %t1627, 1
  br i1 %t1628, label %then529, label %else530
then529:
  %t1629 = or i64 %a1, 8
  %t1630 = and i64 %t1629, 7
  %t1631 = icmp eq i64 %t1630, 0
  br i1 %t1631, label %fixfast531, label %fixslow532
fixfast531:
  %t1632 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t1633 = extractvalue {i64, i1} %t1632, 0
  %t1634 = extractvalue {i64, i1} %t1632, 1
  br i1 %t1634, label %fixslow532, label %fixmerge533
fixslow532:
  %t1635 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge533
fixmerge533:
  %t1636 = phi i64 [ %t1633, %fixfast531 ], [ %t1635, %fixslow532 ]
  %t1637 = load i64, ptr @"emit.internal:rd-all-digits?"
  call void @rt_check_callable(i64 %t1637)
  %t1638 = and i64 %t1637, -8
  %t1639 = inttoptr i64 %t1638 to ptr
  %t1640 = load i64, ptr %t1639
  %t1641 = inttoptr i64 %t1640 to ptr
  %t1642 = musttail call fastcc i64 %t1641(i64 %t1637, i64 3, i64 %a0, i64 %t1636, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1642
else530:
  ret i64 1
else528:
  ret i64 257
}

define fastcc i64 @"emit.internal:code:rd-numeric?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1646 = icmp eq i64 %argc, 1
  br i1 %t1646, label %argok535, label %arityerr534
arityerr534:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.117)
  unreachable
argok535:
  %t1647 = call i64 @rt_string_length(i64 %a0)
  %t1648 = or i64 0, %t1647
  %t1649 = and i64 %t1648, 7
  %t1650 = icmp eq i64 %t1649, 0
  br i1 %t1650, label %fixfast536, label %fixslow537
fixfast536:
  %t1651 = icmp slt i64 0, %t1647
  %t1652 = select i1 %t1651, i64 257, i64 1
  br label %fixmerge538
fixslow537:
  %t1653 = call i64 @rt_lt(i64 0, i64 %t1647)
  br label %fixmerge538
fixmerge538:
  %t1654 = phi i64 [ %t1652, %fixfast536 ], [ %t1653, %fixslow537 ]
  %t1655 = icmp ne i64 %t1654, 1
  br i1 %t1655, label %then539, label %else540
then539:
  %t1656 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t1657 = call i64 @rt_char_to_integer(i64 %t1656)
  %t1658 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t1659 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t1659)
  %t1660 = and i64 %t1659, -8
  %t1661 = inttoptr i64 %t1660 to ptr
  %t1662 = load i64, ptr %t1661
  %t1663 = inttoptr i64 %t1662 to ptr
  %t1664 = call fastcc i64%t1663(i64 %t1659, i64 1, i64 %t1658, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1665 = icmp ne i64 %t1664, 1
  br i1 %t1665, label %then541, label %else542
then541:
  %t1666 = load i64, ptr @"emit.internal:rd-all-digits?"
  call void @rt_check_callable(i64 %t1666)
  %t1667 = and i64 %t1666, -8
  %t1668 = inttoptr i64 %t1667 to ptr
  %t1669 = load i64, ptr %t1668
  %t1670 = inttoptr i64 %t1669 to ptr
  %t1671 = musttail call fastcc i64 %t1670(i64 %t1666, i64 3, i64 %a0, i64 0, i64 %t1647, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1671
else542:
  %t1672 = or i64 %t1657, 360
  %t1673 = and i64 %t1672, 7
  %t1674 = icmp eq i64 %t1673, 0
  br i1 %t1674, label %fixfast543, label %fixslow544
fixfast543:
  %t1675 = icmp eq i64 %t1657, 360
  %t1676 = select i1 %t1675, i64 257, i64 1
  br label %fixmerge545
fixslow544:
  %t1677 = call i64 @rt_num_eq(i64 %t1657, i64 360)
  br label %fixmerge545
fixmerge545:
  %t1678 = phi i64 [ %t1676, %fixfast543 ], [ %t1677, %fixslow544 ]
  %t1679 = icmp ne i64 %t1678, 1
  br i1 %t1679, label %then546, label %else547
then546:
  br label %merge548
else547:
  %t1680 = or i64 %t1657, 344
  %t1681 = and i64 %t1680, 7
  %t1682 = icmp eq i64 %t1681, 0
  br i1 %t1682, label %fixfast549, label %fixslow550
fixfast549:
  %t1683 = icmp eq i64 %t1657, 344
  %t1684 = select i1 %t1683, i64 257, i64 1
  br label %fixmerge551
fixslow550:
  %t1685 = call i64 @rt_num_eq(i64 %t1657, i64 344)
  br label %fixmerge551
fixmerge551:
  %t1686 = phi i64 [ %t1684, %fixfast549 ], [ %t1685, %fixslow550 ]
  br label %merge548
merge548:
  %t1687 = phi i64 [ %t1678, %then546 ], [ %t1686, %fixmerge551 ]
  %t1688 = icmp ne i64 %t1687, 1
  br i1 %t1688, label %then552, label %else553
then552:
  %t1689 = or i64 8, %t1647
  %t1690 = and i64 %t1689, 7
  %t1691 = icmp eq i64 %t1690, 0
  br i1 %t1691, label %fixfast554, label %fixslow555
fixfast554:
  %t1692 = icmp slt i64 8, %t1647
  %t1693 = select i1 %t1692, i64 257, i64 1
  br label %fixmerge556
fixslow555:
  %t1694 = call i64 @rt_lt(i64 8, i64 %t1647)
  br label %fixmerge556
fixmerge556:
  %t1695 = phi i64 [ %t1693, %fixfast554 ], [ %t1694, %fixslow555 ]
  %t1696 = icmp ne i64 %t1695, 1
  br i1 %t1696, label %then557, label %else558
then557:
  %t1697 = load i64, ptr @"emit.internal:rd-all-digits?"
  call void @rt_check_callable(i64 %t1697)
  %t1698 = and i64 %t1697, -8
  %t1699 = inttoptr i64 %t1698 to ptr
  %t1700 = load i64, ptr %t1699
  %t1701 = inttoptr i64 %t1700 to ptr
  %t1702 = musttail call fastcc i64 %t1701(i64 %t1697, i64 3, i64 %a0, i64 8, i64 %t1647, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1702
else558:
  ret i64 1
else553:
  ret i64 1
else540:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-digits"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1706 = icmp eq i64 %argc, 4
  br i1 %t1706, label %argok560, label %arityerr559
arityerr559:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.119)
  unreachable
argok560:
  %t1707 = or i64 %a1, %a2
  %t1708 = and i64 %t1707, 7
  %t1709 = icmp eq i64 %t1708, 0
  br i1 %t1709, label %fixfast561, label %fixslow562
fixfast561:
  %t1710 = icmp slt i64 %a1, %a2
  %t1711 = select i1 %t1710, i64 257, i64 1
  br label %fixmerge563
fixslow562:
  %t1712 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge563
fixmerge563:
  %t1713 = phi i64 [ %t1711, %fixfast561 ], [ %t1712, %fixslow562 ]
  %t1714 = icmp ne i64 %t1713, 1
  br i1 %t1714, label %then564, label %else565
then564:
  %t1715 = or i64 %a1, 8
  %t1716 = and i64 %t1715, 7
  %t1717 = icmp eq i64 %t1716, 0
  br i1 %t1717, label %fixfast566, label %fixslow567
fixfast566:
  %t1718 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t1719 = extractvalue {i64, i1} %t1718, 0
  %t1720 = extractvalue {i64, i1} %t1718, 1
  br i1 %t1720, label %fixslow567, label %fixmerge568
fixslow567:
  %t1721 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge568
fixmerge568:
  %t1722 = phi i64 [ %t1719, %fixfast566 ], [ %t1721, %fixslow567 ]
  %t1723 = or i64 %a3, 80
  %t1724 = and i64 %t1723, 7
  %t1725 = icmp eq i64 %t1724, 0
  br i1 %t1725, label %fixfast569, label %fixslow570
fixfast569:
  %t1726 = ashr i64 %a3, 3
  %t1727 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1726, i64 80)
  %t1728 = extractvalue {i64, i1} %t1727, 0
  %t1729 = extractvalue {i64, i1} %t1727, 1
  br i1 %t1729, label %fixslow570, label %fixmerge571
fixslow570:
  %t1730 = call i64 @rt_mul(i64 %a3, i64 80)
  br label %fixmerge571
fixmerge571:
  %t1731 = phi i64 [ %t1728, %fixfast569 ], [ %t1730, %fixslow570 ]
  %t1732 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t1733 = call i64 @rt_char_to_integer(i64 %t1732)
  %t1734 = or i64 %t1733, 384
  %t1735 = and i64 %t1734, 7
  %t1736 = icmp eq i64 %t1735, 0
  br i1 %t1736, label %fixfast572, label %fixslow573
fixfast572:
  %t1737 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1733, i64 384)
  %t1738 = extractvalue {i64, i1} %t1737, 0
  %t1739 = extractvalue {i64, i1} %t1737, 1
  br i1 %t1739, label %fixslow573, label %fixmerge574
fixslow573:
  %t1740 = call i64 @rt_sub(i64 %t1733, i64 384)
  br label %fixmerge574
fixmerge574:
  %t1741 = phi i64 [ %t1738, %fixfast572 ], [ %t1740, %fixslow573 ]
  %t1742 = or i64 %t1731, %t1741
  %t1743 = and i64 %t1742, 7
  %t1744 = icmp eq i64 %t1743, 0
  br i1 %t1744, label %fixfast575, label %fixslow576
fixfast575:
  %t1745 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t1731, i64 %t1741)
  %t1746 = extractvalue {i64, i1} %t1745, 0
  %t1747 = extractvalue {i64, i1} %t1745, 1
  br i1 %t1747, label %fixslow576, label %fixmerge577
fixslow576:
  %t1748 = call i64 @rt_add(i64 %t1731, i64 %t1741)
  br label %fixmerge577
fixmerge577:
  %t1749 = phi i64 [ %t1746, %fixfast575 ], [ %t1748, %fixslow576 ]
  %t1750 = load i64, ptr @"emit.internal:rd-digits"
  call void @rt_check_callable(i64 %t1750)
  %t1751 = and i64 %t1750, -8
  %t1752 = inttoptr i64 %t1751 to ptr
  %t1753 = load i64, ptr %t1752
  %t1754 = inttoptr i64 %t1753 to ptr
  %t1755 = musttail call fastcc i64 %t1754(i64 %t1750, i64 4, i64 %a0, i64 %t1722, i64 %a2, i64 %t1749, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1755
else565:
  ret i64 %a3
}

define fastcc i64 @"emit.internal:code:rd-digits-neg"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1759 = icmp eq i64 %argc, 4
  br i1 %t1759, label %argok579, label %arityerr578
arityerr578:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.121)
  unreachable
argok579:
  %t1760 = or i64 %a1, %a2
  %t1761 = and i64 %t1760, 7
  %t1762 = icmp eq i64 %t1761, 0
  br i1 %t1762, label %fixfast580, label %fixslow581
fixfast580:
  %t1763 = icmp slt i64 %a1, %a2
  %t1764 = select i1 %t1763, i64 257, i64 1
  br label %fixmerge582
fixslow581:
  %t1765 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge582
fixmerge582:
  %t1766 = phi i64 [ %t1764, %fixfast580 ], [ %t1765, %fixslow581 ]
  %t1767 = icmp ne i64 %t1766, 1
  br i1 %t1767, label %then583, label %else584
then583:
  %t1768 = or i64 %a1, 8
  %t1769 = and i64 %t1768, 7
  %t1770 = icmp eq i64 %t1769, 0
  br i1 %t1770, label %fixfast585, label %fixslow586
fixfast585:
  %t1771 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t1772 = extractvalue {i64, i1} %t1771, 0
  %t1773 = extractvalue {i64, i1} %t1771, 1
  br i1 %t1773, label %fixslow586, label %fixmerge587
fixslow586:
  %t1774 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge587
fixmerge587:
  %t1775 = phi i64 [ %t1772, %fixfast585 ], [ %t1774, %fixslow586 ]
  %t1776 = or i64 %a3, 80
  %t1777 = and i64 %t1776, 7
  %t1778 = icmp eq i64 %t1777, 0
  br i1 %t1778, label %fixfast588, label %fixslow589
fixfast588:
  %t1779 = ashr i64 %a3, 3
  %t1780 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1779, i64 80)
  %t1781 = extractvalue {i64, i1} %t1780, 0
  %t1782 = extractvalue {i64, i1} %t1780, 1
  br i1 %t1782, label %fixslow589, label %fixmerge590
fixslow589:
  %t1783 = call i64 @rt_mul(i64 %a3, i64 80)
  br label %fixmerge590
fixmerge590:
  %t1784 = phi i64 [ %t1781, %fixfast588 ], [ %t1783, %fixslow589 ]
  %t1785 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t1786 = call i64 @rt_char_to_integer(i64 %t1785)
  %t1787 = or i64 %t1786, 384
  %t1788 = and i64 %t1787, 7
  %t1789 = icmp eq i64 %t1788, 0
  br i1 %t1789, label %fixfast591, label %fixslow592
fixfast591:
  %t1790 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1786, i64 384)
  %t1791 = extractvalue {i64, i1} %t1790, 0
  %t1792 = extractvalue {i64, i1} %t1790, 1
  br i1 %t1792, label %fixslow592, label %fixmerge593
fixslow592:
  %t1793 = call i64 @rt_sub(i64 %t1786, i64 384)
  br label %fixmerge593
fixmerge593:
  %t1794 = phi i64 [ %t1791, %fixfast591 ], [ %t1793, %fixslow592 ]
  %t1795 = or i64 %t1784, %t1794
  %t1796 = and i64 %t1795, 7
  %t1797 = icmp eq i64 %t1796, 0
  br i1 %t1797, label %fixfast594, label %fixslow595
fixfast594:
  %t1798 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1784, i64 %t1794)
  %t1799 = extractvalue {i64, i1} %t1798, 0
  %t1800 = extractvalue {i64, i1} %t1798, 1
  br i1 %t1800, label %fixslow595, label %fixmerge596
fixslow595:
  %t1801 = call i64 @rt_sub(i64 %t1784, i64 %t1794)
  br label %fixmerge596
fixmerge596:
  %t1802 = phi i64 [ %t1799, %fixfast594 ], [ %t1801, %fixslow595 ]
  %t1803 = load i64, ptr @"emit.internal:rd-digits-neg"
  call void @rt_check_callable(i64 %t1803)
  %t1804 = and i64 %t1803, -8
  %t1805 = inttoptr i64 %t1804 to ptr
  %t1806 = load i64, ptr %t1805
  %t1807 = inttoptr i64 %t1806 to ptr
  %t1808 = musttail call fastcc i64 %t1807(i64 %t1803, i64 4, i64 %a0, i64 %t1775, i64 %a2, i64 %t1802, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1808
else584:
  ret i64 %a3
}

define fastcc i64 @"emit.internal:code:rd-parse-int"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1812 = icmp eq i64 %argc, 1
  br i1 %t1812, label %argok598, label %arityerr597
arityerr597:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.123)
  unreachable
argok598:
  %t1813 = call i64 @rt_string_length(i64 %a0)
  %t1814 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t1815 = call i64 @rt_char_to_integer(i64 %t1814)
  %t1816 = or i64 %t1815, 360
  %t1817 = and i64 %t1816, 7
  %t1818 = icmp eq i64 %t1817, 0
  br i1 %t1818, label %fixfast599, label %fixslow600
fixfast599:
  %t1819 = icmp eq i64 %t1815, 360
  %t1820 = select i1 %t1819, i64 257, i64 1
  br label %fixmerge601
fixslow600:
  %t1821 = call i64 @rt_num_eq(i64 %t1815, i64 360)
  br label %fixmerge601
fixmerge601:
  %t1822 = phi i64 [ %t1820, %fixfast599 ], [ %t1821, %fixslow600 ]
  %t1823 = icmp ne i64 %t1822, 1
  br i1 %t1823, label %then602, label %else603
then602:
  %t1824 = load i64, ptr @"emit.internal:rd-digits-neg"
  call void @rt_check_callable(i64 %t1824)
  %t1825 = and i64 %t1824, -8
  %t1826 = inttoptr i64 %t1825 to ptr
  %t1827 = load i64, ptr %t1826
  %t1828 = inttoptr i64 %t1827 to ptr
  %t1829 = musttail call fastcc i64 %t1828(i64 %t1824, i64 4, i64 %a0, i64 8, i64 %t1813, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1829
else603:
  %t1830 = or i64 %t1815, 344
  %t1831 = and i64 %t1830, 7
  %t1832 = icmp eq i64 %t1831, 0
  br i1 %t1832, label %fixfast604, label %fixslow605
fixfast604:
  %t1833 = icmp eq i64 %t1815, 344
  %t1834 = select i1 %t1833, i64 257, i64 1
  br label %fixmerge606
fixslow605:
  %t1835 = call i64 @rt_num_eq(i64 %t1815, i64 344)
  br label %fixmerge606
fixmerge606:
  %t1836 = phi i64 [ %t1834, %fixfast604 ], [ %t1835, %fixslow605 ]
  %t1837 = icmp ne i64 %t1836, 1
  br i1 %t1837, label %then607, label %else608
then607:
  %t1838 = load i64, ptr @"emit.internal:rd-digits"
  call void @rt_check_callable(i64 %t1838)
  %t1839 = and i64 %t1838, -8
  %t1840 = inttoptr i64 %t1839 to ptr
  %t1841 = load i64, ptr %t1840
  %t1842 = inttoptr i64 %t1841 to ptr
  %t1843 = musttail call fastcc i64 %t1842(i64 %t1838, i64 4, i64 %a0, i64 8, i64 %t1813, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1843
else608:
  %t1844 = load i64, ptr @"emit.internal:rd-digits"
  call void @rt_check_callable(i64 %t1844)
  %t1845 = and i64 %t1844, -8
  %t1846 = inttoptr i64 %t1845 to ptr
  %t1847 = load i64, ptr %t1846
  %t1848 = inttoptr i64 %t1847 to ptr
  %t1849 = musttail call fastcc i64 %t1848(i64 %t1844, i64 4, i64 %a0, i64 0, i64 %t1813, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1849
}

define fastcc i64 @"emit.internal:code:rd-dotchar?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1853 = icmp eq i64 %argc, 1
  br i1 %t1853, label %argok610, label %arityerr609
arityerr609:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.125)
  unreachable
argok610:
  %t1854 = call i64 @rt_char_to_integer(i64 %a0)
  %t1855 = or i64 %t1854, 368
  %t1856 = and i64 %t1855, 7
  %t1857 = icmp eq i64 %t1856, 0
  br i1 %t1857, label %fixfast611, label %fixslow612
fixfast611:
  %t1858 = icmp eq i64 %t1854, 368
  %t1859 = select i1 %t1858, i64 257, i64 1
  br label %fixmerge613
fixslow612:
  %t1860 = call i64 @rt_num_eq(i64 %t1854, i64 368)
  br label %fixmerge613
fixmerge613:
  %t1861 = phi i64 [ %t1859, %fixfast611 ], [ %t1860, %fixslow612 ]
  ret i64 %t1861
}

define fastcc i64 @"emit.internal:code:rd-exp-char?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1865 = icmp eq i64 %argc, 1
  br i1 %t1865, label %argok615, label %arityerr614
arityerr614:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.127)
  unreachable
argok615:
  %t1866 = call i64 @rt_char_to_integer(i64 %a0)
  %t1867 = or i64 %t1866, 808
  %t1868 = and i64 %t1867, 7
  %t1869 = icmp eq i64 %t1868, 0
  br i1 %t1869, label %fixfast616, label %fixslow617
fixfast616:
  %t1870 = icmp eq i64 %t1866, 808
  %t1871 = select i1 %t1870, i64 257, i64 1
  br label %fixmerge618
fixslow617:
  %t1872 = call i64 @rt_num_eq(i64 %t1866, i64 808)
  br label %fixmerge618
fixmerge618:
  %t1873 = phi i64 [ %t1871, %fixfast616 ], [ %t1872, %fixslow617 ]
  %t1874 = icmp ne i64 %t1873, 1
  br i1 %t1874, label %then619, label %else620
then619:
  ret i64 %t1873
else620:
  %t1875 = or i64 %t1866, 552
  %t1876 = and i64 %t1875, 7
  %t1877 = icmp eq i64 %t1876, 0
  br i1 %t1877, label %fixfast621, label %fixslow622
fixfast621:
  %t1878 = icmp eq i64 %t1866, 552
  %t1879 = select i1 %t1878, i64 257, i64 1
  br label %fixmerge623
fixslow622:
  %t1880 = call i64 @rt_num_eq(i64 %t1866, i64 552)
  br label %fixmerge623
fixmerge623:
  %t1881 = phi i64 [ %t1879, %fixfast621 ], [ %t1880, %fixslow622 ]
  ret i64 %t1881
}

define fastcc i64 @"emit.internal:code:rd-sign-char?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1885 = icmp eq i64 %argc, 1
  br i1 %t1885, label %argok625, label %arityerr624
arityerr624:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.129)
  unreachable
argok625:
  %t1886 = call i64 @rt_char_to_integer(i64 %a0)
  %t1887 = or i64 %t1886, 344
  %t1888 = and i64 %t1887, 7
  %t1889 = icmp eq i64 %t1888, 0
  br i1 %t1889, label %fixfast626, label %fixslow627
fixfast626:
  %t1890 = icmp eq i64 %t1886, 344
  %t1891 = select i1 %t1890, i64 257, i64 1
  br label %fixmerge628
fixslow627:
  %t1892 = call i64 @rt_num_eq(i64 %t1886, i64 344)
  br label %fixmerge628
fixmerge628:
  %t1893 = phi i64 [ %t1891, %fixfast626 ], [ %t1892, %fixslow627 ]
  %t1894 = icmp ne i64 %t1893, 1
  br i1 %t1894, label %then629, label %else630
then629:
  ret i64 %t1893
else630:
  %t1895 = or i64 %t1886, 360
  %t1896 = and i64 %t1895, 7
  %t1897 = icmp eq i64 %t1896, 0
  br i1 %t1897, label %fixfast631, label %fixslow632
fixfast631:
  %t1898 = icmp eq i64 %t1886, 360
  %t1899 = select i1 %t1898, i64 257, i64 1
  br label %fixmerge633
fixslow632:
  %t1900 = call i64 @rt_num_eq(i64 %t1886, i64 360)
  br label %fixmerge633
fixmerge633:
  %t1901 = phi i64 [ %t1899, %fixfast631 ], [ %t1900, %fixslow632 ]
  ret i64 %t1901
}

define fastcc i64 @"emit.internal:code:rd-scan-digits"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1905 = icmp eq i64 %argc, 3
  br i1 %t1905, label %argok635, label %arityerr634
arityerr634:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.131)
  unreachable
argok635:
  %t1906 = or i64 %a1, %a2
  %t1907 = and i64 %t1906, 7
  %t1908 = icmp eq i64 %t1907, 0
  br i1 %t1908, label %fixfast636, label %fixslow637
fixfast636:
  %t1909 = icmp slt i64 %a1, %a2
  %t1910 = select i1 %t1909, i64 257, i64 1
  br label %fixmerge638
fixslow637:
  %t1911 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge638
fixmerge638:
  %t1912 = phi i64 [ %t1910, %fixfast636 ], [ %t1911, %fixslow637 ]
  %t1913 = icmp ne i64 %t1912, 1
  br i1 %t1913, label %then639, label %else640
then639:
  %t1914 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t1915 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t1915)
  %t1916 = and i64 %t1915, -8
  %t1917 = inttoptr i64 %t1916 to ptr
  %t1918 = load i64, ptr %t1917
  %t1919 = inttoptr i64 %t1918 to ptr
  %t1920 = call fastcc i64%t1919(i64 %t1915, i64 1, i64 %t1914, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge641
else640:
  br label %merge641
merge641:
  %t1921 = phi i64 [ %t1920, %then639 ], [ 1, %else640 ]
  %t1922 = icmp ne i64 %t1921, 1
  br i1 %t1922, label %then642, label %else643
then642:
  %t1923 = or i64 %a1, 8
  %t1924 = and i64 %t1923, 7
  %t1925 = icmp eq i64 %t1924, 0
  br i1 %t1925, label %fixfast644, label %fixslow645
fixfast644:
  %t1926 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t1927 = extractvalue {i64, i1} %t1926, 0
  %t1928 = extractvalue {i64, i1} %t1926, 1
  br i1 %t1928, label %fixslow645, label %fixmerge646
fixslow645:
  %t1929 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge646
fixmerge646:
  %t1930 = phi i64 [ %t1927, %fixfast644 ], [ %t1929, %fixslow645 ]
  %t1931 = load i64, ptr @"emit.internal:rd-scan-digits"
  call void @rt_check_callable(i64 %t1931)
  %t1932 = and i64 %t1931, -8
  %t1933 = inttoptr i64 %t1932 to ptr
  %t1934 = load i64, ptr %t1933
  %t1935 = inttoptr i64 %t1934 to ptr
  %t1936 = musttail call fastcc i64 %t1935(i64 %t1931, i64 3, i64 %a0, i64 %t1930, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1936
else643:
  ret i64 %a1
}

define fastcc i64 @"emit.internal:code:rd-flonum?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1940 = icmp eq i64 %argc, 1
  br i1 %t1940, label %argok648, label %arityerr647
arityerr647:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.133)
  unreachable
argok648:
  %t1941 = call i64 @rt_string_length(i64 %a0)
  %t1942 = or i64 0, %t1941
  %t1943 = and i64 %t1942, 7
  %t1944 = icmp eq i64 %t1943, 0
  br i1 %t1944, label %fixfast649, label %fixslow650
fixfast649:
  %t1945 = icmp slt i64 0, %t1941
  %t1946 = select i1 %t1945, i64 257, i64 1
  br label %fixmerge651
fixslow650:
  %t1947 = call i64 @rt_lt(i64 0, i64 %t1941)
  br label %fixmerge651
fixmerge651:
  %t1948 = phi i64 [ %t1946, %fixfast649 ], [ %t1947, %fixslow650 ]
  %t1949 = icmp ne i64 %t1948, 1
  br i1 %t1949, label %then652, label %else653
then652:
  %t1950 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t1951 = load i64, ptr @"emit.internal:rd-sign-char?"
  call void @rt_check_callable(i64 %t1951)
  %t1952 = and i64 %t1951, -8
  %t1953 = inttoptr i64 %t1952 to ptr
  %t1954 = load i64, ptr %t1953
  %t1955 = inttoptr i64 %t1954 to ptr
  %t1956 = call fastcc i64%t1955(i64 %t1951, i64 1, i64 %t1950, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1957 = icmp ne i64 %t1956, 1
  br i1 %t1957, label %then654, label %else655
then654:
  br label %merge656
else655:
  br label %merge656
merge656:
  %t1958 = phi i64 [ 8, %then654 ], [ 0, %else655 ]
  %t1959 = load i64, ptr @"emit.internal:rd-scan-digits"
  call void @rt_check_callable(i64 %t1959)
  %t1960 = and i64 %t1959, -8
  %t1961 = inttoptr i64 %t1960 to ptr
  %t1962 = load i64, ptr %t1961
  %t1963 = inttoptr i64 %t1962 to ptr
  %t1964 = call fastcc i64%t1963(i64 %t1959, i64 3, i64 %a0, i64 %t1958, i64 %t1941, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1965 = or i64 %t1964, %t1941
  %t1966 = and i64 %t1965, 7
  %t1967 = icmp eq i64 %t1966, 0
  br i1 %t1967, label %fixfast657, label %fixslow658
fixfast657:
  %t1968 = icmp slt i64 %t1964, %t1941
  %t1969 = select i1 %t1968, i64 257, i64 1
  br label %fixmerge659
fixslow658:
  %t1970 = call i64 @rt_lt(i64 %t1964, i64 %t1941)
  br label %fixmerge659
fixmerge659:
  %t1971 = phi i64 [ %t1969, %fixfast657 ], [ %t1970, %fixslow658 ]
  %t1972 = icmp ne i64 %t1971, 1
  br i1 %t1972, label %then660, label %else661
then660:
  %t1973 = call i64 @rt_string_ref(i64 %a0, i64 %t1964)
  %t1974 = load i64, ptr @"emit.internal:rd-dotchar?"
  call void @rt_check_callable(i64 %t1974)
  %t1975 = and i64 %t1974, -8
  %t1976 = inttoptr i64 %t1975 to ptr
  %t1977 = load i64, ptr %t1976
  %t1978 = inttoptr i64 %t1977 to ptr
  %t1979 = call fastcc i64%t1978(i64 %t1974, i64 1, i64 %t1973, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge662
else661:
  br label %merge662
merge662:
  %t1980 = phi i64 [ %t1979, %then660 ], [ 1, %else661 ]
  %t1981 = icmp ne i64 %t1980, 1
  br i1 %t1981, label %then663, label %else664
then663:
  %t1982 = or i64 %t1964, 8
  %t1983 = and i64 %t1982, 7
  %t1984 = icmp eq i64 %t1983, 0
  br i1 %t1984, label %fixfast666, label %fixslow667
fixfast666:
  %t1985 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t1964, i64 8)
  %t1986 = extractvalue {i64, i1} %t1985, 0
  %t1987 = extractvalue {i64, i1} %t1985, 1
  br i1 %t1987, label %fixslow667, label %fixmerge668
fixslow667:
  %t1988 = call i64 @rt_add(i64 %t1964, i64 8)
  br label %fixmerge668
fixmerge668:
  %t1989 = phi i64 [ %t1986, %fixfast666 ], [ %t1988, %fixslow667 ]
  br label %merge665
else664:
  br label %merge665
merge665:
  %t1990 = phi i64 [ %t1989, %fixmerge668 ], [ %t1964, %else664 ]
  %t1991 = or i64 %t1964, %t1990
  %t1992 = and i64 %t1991, 7
  %t1993 = icmp eq i64 %t1992, 0
  br i1 %t1993, label %fixfast669, label %fixslow670
fixfast669:
  %t1994 = icmp slt i64 %t1964, %t1990
  %t1995 = select i1 %t1994, i64 257, i64 1
  br label %fixmerge671
fixslow670:
  %t1996 = call i64 @rt_lt(i64 %t1964, i64 %t1990)
  br label %fixmerge671
fixmerge671:
  %t1997 = phi i64 [ %t1995, %fixfast669 ], [ %t1996, %fixslow670 ]
  %t1998 = load i64, ptr @"emit.internal:rd-scan-digits"
  call void @rt_check_callable(i64 %t1998)
  %t1999 = and i64 %t1998, -8
  %t2000 = inttoptr i64 %t1999 to ptr
  %t2001 = load i64, ptr %t2000
  %t2002 = inttoptr i64 %t2001 to ptr
  %t2003 = call fastcc i64%t2002(i64 %t1998, i64 3, i64 %a0, i64 %t1990, i64 %t1941, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2004 = or i64 %t1958, %t1964
  %t2005 = and i64 %t2004, 7
  %t2006 = icmp eq i64 %t2005, 0
  br i1 %t2006, label %fixfast672, label %fixslow673
fixfast672:
  %t2007 = icmp slt i64 %t1958, %t1964
  %t2008 = select i1 %t2007, i64 257, i64 1
  br label %fixmerge674
fixslow673:
  %t2009 = call i64 @rt_lt(i64 %t1958, i64 %t1964)
  br label %fixmerge674
fixmerge674:
  %t2010 = phi i64 [ %t2008, %fixfast672 ], [ %t2009, %fixslow673 ]
  %t2011 = icmp ne i64 %t2010, 1
  br i1 %t2011, label %then675, label %else676
then675:
  br label %merge677
else676:
  %t2012 = or i64 %t1990, %t2003
  %t2013 = and i64 %t2012, 7
  %t2014 = icmp eq i64 %t2013, 0
  br i1 %t2014, label %fixfast678, label %fixslow679
fixfast678:
  %t2015 = icmp slt i64 %t1990, %t2003
  %t2016 = select i1 %t2015, i64 257, i64 1
  br label %fixmerge680
fixslow679:
  %t2017 = call i64 @rt_lt(i64 %t1990, i64 %t2003)
  br label %fixmerge680
fixmerge680:
  %t2018 = phi i64 [ %t2016, %fixfast678 ], [ %t2017, %fixslow679 ]
  br label %merge677
merge677:
  %t2019 = phi i64 [ %t2010, %then675 ], [ %t2018, %fixmerge680 ]
  %t2020 = icmp ne i64 %t2019, 1
  br i1 %t2020, label %then681, label %else682
then681:
  %t2021 = or i64 %t2003, %t1941
  %t2022 = and i64 %t2021, 7
  %t2023 = icmp eq i64 %t2022, 0
  br i1 %t2023, label %fixfast683, label %fixslow684
fixfast683:
  %t2024 = icmp slt i64 %t2003, %t1941
  %t2025 = select i1 %t2024, i64 257, i64 1
  br label %fixmerge685
fixslow684:
  %t2026 = call i64 @rt_lt(i64 %t2003, i64 %t1941)
  br label %fixmerge685
fixmerge685:
  %t2027 = phi i64 [ %t2025, %fixfast683 ], [ %t2026, %fixslow684 ]
  %t2028 = icmp ne i64 %t2027, 1
  br i1 %t2028, label %then686, label %else687
then686:
  %t2029 = call i64 @rt_string_ref(i64 %a0, i64 %t2003)
  %t2030 = load i64, ptr @"emit.internal:rd-exp-char?"
  call void @rt_check_callable(i64 %t2030)
  %t2031 = and i64 %t2030, -8
  %t2032 = inttoptr i64 %t2031 to ptr
  %t2033 = load i64, ptr %t2032
  %t2034 = inttoptr i64 %t2033 to ptr
  %t2035 = call fastcc i64%t2034(i64 %t2030, i64 1, i64 %t2029, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge688
else687:
  br label %merge688
merge688:
  %t2036 = phi i64 [ %t2035, %then686 ], [ 1, %else687 ]
  %t2037 = icmp ne i64 %t2036, 1
  br i1 %t2037, label %then689, label %else690
then689:
  %t2038 = or i64 %t2003, 8
  %t2039 = and i64 %t2038, 7
  %t2040 = icmp eq i64 %t2039, 0
  br i1 %t2040, label %fixfast692, label %fixslow693
fixfast692:
  %t2041 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2003, i64 8)
  %t2042 = extractvalue {i64, i1} %t2041, 0
  %t2043 = extractvalue {i64, i1} %t2041, 1
  br i1 %t2043, label %fixslow693, label %fixmerge694
fixslow693:
  %t2044 = call i64 @rt_add(i64 %t2003, i64 8)
  br label %fixmerge694
fixmerge694:
  %t2045 = phi i64 [ %t2042, %fixfast692 ], [ %t2044, %fixslow693 ]
  %t2046 = or i64 %t2045, %t1941
  %t2047 = and i64 %t2046, 7
  %t2048 = icmp eq i64 %t2047, 0
  br i1 %t2048, label %fixfast695, label %fixslow696
fixfast695:
  %t2049 = icmp slt i64 %t2045, %t1941
  %t2050 = select i1 %t2049, i64 257, i64 1
  br label %fixmerge697
fixslow696:
  %t2051 = call i64 @rt_lt(i64 %t2045, i64 %t1941)
  br label %fixmerge697
fixmerge697:
  %t2052 = phi i64 [ %t2050, %fixfast695 ], [ %t2051, %fixslow696 ]
  %t2053 = icmp ne i64 %t2052, 1
  br i1 %t2053, label %then698, label %else699
then698:
  %t2054 = or i64 %t2003, 8
  %t2055 = and i64 %t2054, 7
  %t2056 = icmp eq i64 %t2055, 0
  br i1 %t2056, label %fixfast701, label %fixslow702
fixfast701:
  %t2057 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2003, i64 8)
  %t2058 = extractvalue {i64, i1} %t2057, 0
  %t2059 = extractvalue {i64, i1} %t2057, 1
  br i1 %t2059, label %fixslow702, label %fixmerge703
fixslow702:
  %t2060 = call i64 @rt_add(i64 %t2003, i64 8)
  br label %fixmerge703
fixmerge703:
  %t2061 = phi i64 [ %t2058, %fixfast701 ], [ %t2060, %fixslow702 ]
  %t2062 = call i64 @rt_string_ref(i64 %a0, i64 %t2061)
  %t2063 = load i64, ptr @"emit.internal:rd-sign-char?"
  call void @rt_check_callable(i64 %t2063)
  %t2064 = and i64 %t2063, -8
  %t2065 = inttoptr i64 %t2064 to ptr
  %t2066 = load i64, ptr %t2065
  %t2067 = inttoptr i64 %t2066 to ptr
  %t2068 = call fastcc i64%t2067(i64 %t2063, i64 1, i64 %t2062, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge700
else699:
  br label %merge700
merge700:
  %t2069 = phi i64 [ %t2068, %fixmerge703 ], [ 1, %else699 ]
  %t2070 = icmp ne i64 %t2069, 1
  br i1 %t2070, label %then704, label %else705
then704:
  %t2071 = or i64 %t2003, 16
  %t2072 = and i64 %t2071, 7
  %t2073 = icmp eq i64 %t2072, 0
  br i1 %t2073, label %fixfast707, label %fixslow708
fixfast707:
  %t2074 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2003, i64 16)
  %t2075 = extractvalue {i64, i1} %t2074, 0
  %t2076 = extractvalue {i64, i1} %t2074, 1
  br i1 %t2076, label %fixslow708, label %fixmerge709
fixslow708:
  %t2077 = call i64 @rt_add(i64 %t2003, i64 16)
  br label %fixmerge709
fixmerge709:
  %t2078 = phi i64 [ %t2075, %fixfast707 ], [ %t2077, %fixslow708 ]
  br label %merge706
else705:
  %t2079 = or i64 %t2003, 8
  %t2080 = and i64 %t2079, 7
  %t2081 = icmp eq i64 %t2080, 0
  br i1 %t2081, label %fixfast710, label %fixslow711
fixfast710:
  %t2082 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2003, i64 8)
  %t2083 = extractvalue {i64, i1} %t2082, 0
  %t2084 = extractvalue {i64, i1} %t2082, 1
  br i1 %t2084, label %fixslow711, label %fixmerge712
fixslow711:
  %t2085 = call i64 @rt_add(i64 %t2003, i64 8)
  br label %fixmerge712
fixmerge712:
  %t2086 = phi i64 [ %t2083, %fixfast710 ], [ %t2085, %fixslow711 ]
  br label %merge706
merge706:
  %t2087 = phi i64 [ %t2078, %fixmerge709 ], [ %t2086, %fixmerge712 ]
  %t2088 = load i64, ptr @"emit.internal:rd-scan-digits"
  call void @rt_check_callable(i64 %t2088)
  %t2089 = and i64 %t2088, -8
  %t2090 = inttoptr i64 %t2089 to ptr
  %t2091 = load i64, ptr %t2090
  %t2092 = inttoptr i64 %t2091 to ptr
  %t2093 = call fastcc i64%t2092(i64 %t2088, i64 3, i64 %a0, i64 %t2087, i64 %t1941, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2094 = or i64 %t2087, %t2093
  %t2095 = and i64 %t2094, 7
  %t2096 = icmp eq i64 %t2095, 0
  br i1 %t2096, label %fixfast713, label %fixslow714
fixfast713:
  %t2097 = icmp slt i64 %t2087, %t2093
  %t2098 = select i1 %t2097, i64 257, i64 1
  br label %fixmerge715
fixslow714:
  %t2099 = call i64 @rt_lt(i64 %t2087, i64 %t2093)
  br label %fixmerge715
fixmerge715:
  %t2100 = phi i64 [ %t2098, %fixfast713 ], [ %t2099, %fixslow714 ]
  %t2101 = icmp ne i64 %t2100, 1
  br i1 %t2101, label %then716, label %else717
then716:
  br label %merge718
else717:
  br label %merge718
merge718:
  %t2102 = phi i64 [ %t2093, %then716 ], [ -8, %else717 ]
  br label %merge691
else690:
  br label %merge691
merge691:
  %t2103 = phi i64 [ %t2102, %merge718 ], [ %t2003, %else690 ]
  %t2104 = or i64 -8, %t2103
  %t2105 = and i64 %t2104, 7
  %t2106 = icmp eq i64 %t2105, 0
  br i1 %t2106, label %fixfast719, label %fixslow720
fixfast719:
  %t2107 = icmp slt i64 -8, %t2103
  %t2108 = select i1 %t2107, i64 257, i64 1
  br label %fixmerge721
fixslow720:
  %t2109 = call i64 @rt_lt(i64 -8, i64 %t2103)
  br label %fixmerge721
fixmerge721:
  %t2110 = phi i64 [ %t2108, %fixfast719 ], [ %t2109, %fixslow720 ]
  %t2111 = icmp ne i64 %t2110, 1
  br i1 %t2111, label %then722, label %else723
then722:
  %t2112 = or i64 %t2103, %t1941
  %t2113 = and i64 %t2112, 7
  %t2114 = icmp eq i64 %t2113, 0
  br i1 %t2114, label %fixfast724, label %fixslow725
fixfast724:
  %t2115 = icmp eq i64 %t2103, %t1941
  %t2116 = select i1 %t2115, i64 257, i64 1
  br label %fixmerge726
fixslow725:
  %t2117 = call i64 @rt_num_eq(i64 %t2103, i64 %t1941)
  br label %fixmerge726
fixmerge726:
  %t2118 = phi i64 [ %t2116, %fixfast724 ], [ %t2117, %fixslow725 ]
  %t2119 = icmp ne i64 %t2118, 1
  br i1 %t2119, label %then727, label %else728
then727:
  %t2120 = icmp ne i64 %t1997, 1
  br i1 %t2120, label %then729, label %else730
then729:
  ret i64 %t1997
else730:
  %t2121 = or i64 %t2003, %t2103
  %t2122 = and i64 %t2121, 7
  %t2123 = icmp eq i64 %t2122, 0
  br i1 %t2123, label %fixfast731, label %fixslow732
fixfast731:
  %t2124 = icmp slt i64 %t2003, %t2103
  %t2125 = select i1 %t2124, i64 257, i64 1
  br label %fixmerge733
fixslow732:
  %t2126 = call i64 @rt_lt(i64 %t2003, i64 %t2103)
  br label %fixmerge733
fixmerge733:
  %t2127 = phi i64 [ %t2125, %fixfast731 ], [ %t2126, %fixslow732 ]
  ret i64 %t2127
else728:
  ret i64 1
else723:
  ret i64 1
else682:
  ret i64 1
else653:
  ret i64 1
}

define fastcc i64 @"emit.internal:code_863"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2131 = icmp eq i64 %argc, 1
  br i1 %t2131, label %argok735, label %arityerr734
arityerr734:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.135)
  unreachable
argok735:
  %t2132 = and i64 %self, -8
  %t2133 = inttoptr i64 %t2132 to ptr
  %t2134 = getelementptr i64, ptr %t2133, i64 1
  %t2135 = load i64, ptr %t2134
  %t2136 = or i64 %a0, %t2135
  %t2137 = and i64 %t2136, 7
  %t2138 = icmp eq i64 %t2137, 0
  br i1 %t2138, label %fixfast736, label %fixslow737
fixfast736:
  %t2139 = icmp slt i64 %a0, %t2135
  %t2140 = select i1 %t2139, i64 257, i64 1
  br label %fixmerge738
fixslow737:
  %t2141 = call i64 @rt_lt(i64 %a0, i64 %t2135)
  br label %fixmerge738
fixmerge738:
  %t2142 = phi i64 [ %t2140, %fixfast736 ], [ %t2141, %fixslow737 ]
  %t2143 = icmp ne i64 %t2142, 1
  br i1 %t2143, label %then739, label %else740
then739:
  %t2144 = and i64 %self, -8
  %t2145 = inttoptr i64 %t2144 to ptr
  %t2146 = getelementptr i64, ptr %t2145, i64 2
  %t2147 = load i64, ptr %t2146
  %t2148 = call i64 @rt_string_ref(i64 %t2147, i64 %a0)
  %t2149 = load i64, ptr @"emit.internal:rd-fold-char"
  call void @rt_check_callable(i64 %t2149)
  %t2150 = and i64 %t2149, -8
  %t2151 = inttoptr i64 %t2150 to ptr
  %t2152 = load i64, ptr %t2151
  %t2153 = inttoptr i64 %t2152 to ptr
  %t2154 = call fastcc i64%t2153(i64 %t2149, i64 1, i64 %t2148, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2155 = call i64 @rt_char_to_integer(i64 %t2154)
  %t2156 = and i64 %self, -8
  %t2157 = inttoptr i64 %t2156 to ptr
  %t2158 = getelementptr i64, ptr %t2157, i64 3
  %t2159 = load i64, ptr %t2158
  %t2160 = call i64 @rt_string_ref(i64 %t2159, i64 %a0)
  %t2161 = call i64 @rt_char_to_integer(i64 %t2160)
  %t2162 = or i64 %t2155, %t2161
  %t2163 = and i64 %t2162, 7
  %t2164 = icmp eq i64 %t2163, 0
  br i1 %t2164, label %fixfast741, label %fixslow742
fixfast741:
  %t2165 = icmp eq i64 %t2155, %t2161
  %t2166 = select i1 %t2165, i64 257, i64 1
  br label %fixmerge743
fixslow742:
  %t2167 = call i64 @rt_num_eq(i64 %t2155, i64 %t2161)
  br label %fixmerge743
fixmerge743:
  %t2168 = phi i64 [ %t2166, %fixfast741 ], [ %t2167, %fixslow742 ]
  %t2169 = icmp ne i64 %t2168, 1
  br i1 %t2169, label %then744, label %else745
then744:
  %t2170 = or i64 %a0, 8
  %t2171 = and i64 %t2170, 7
  %t2172 = icmp eq i64 %t2171, 0
  br i1 %t2172, label %fixfast746, label %fixslow747
fixfast746:
  %t2173 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t2174 = extractvalue {i64, i1} %t2173, 0
  %t2175 = extractvalue {i64, i1} %t2173, 1
  br i1 %t2175, label %fixslow747, label %fixmerge748
fixslow747:
  %t2176 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge748
fixmerge748:
  %t2177 = phi i64 [ %t2174, %fixfast746 ], [ %t2176, %fixslow747 ]
  %t2178 = musttail call fastcc i64 @"emit.internal:code_863"(i64 %self, i64 1, i64 %t2177, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2178
else745:
  ret i64 1
else740:
  ret i64 257
}

define fastcc i64 @"emit.internal:code:rd-ci=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2179 = icmp eq i64 %argc, 2
  br i1 %t2179, label %argok750, label %arityerr749
arityerr749:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.137)
  unreachable
argok750:
  %t2180 = call i64 @rt_string_length(i64 %a0)
  %t2181 = call i64 @rt_string_length(i64 %a1)
  %t2182 = or i64 %t2180, %t2181
  %t2183 = and i64 %t2182, 7
  %t2184 = icmp eq i64 %t2183, 0
  br i1 %t2184, label %fixfast751, label %fixslow752
fixfast751:
  %t2185 = icmp eq i64 %t2180, %t2181
  %t2186 = select i1 %t2185, i64 257, i64 1
  br label %fixmerge753
fixslow752:
  %t2187 = call i64 @rt_num_eq(i64 %t2180, i64 %t2181)
  br label %fixmerge753
fixmerge753:
  %t2188 = phi i64 [ %t2186, %fixfast751 ], [ %t2187, %fixslow752 ]
  %t2189 = icmp ne i64 %t2188, 1
  br i1 %t2189, label %then754, label %else755
then754:
  %t2190 = call ptr @rt_alloc_words(i64 5)
  %t2191 = ptrtoint ptr %t2190 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_863" to i64), ptr %t2190
  %t2192 = or i64 %t2191, 4
  %t2193 = getelementptr i64, ptr %t2190, i64 1
  store i64 %t2180, ptr %t2193
  %t2194 = getelementptr i64, ptr %t2190, i64 2
  store i64 %a0, ptr %t2194
  %t2195 = getelementptr i64, ptr %t2190, i64 3
  store i64 %a1, ptr %t2195
  %t2196 = getelementptr i64, ptr %t2190, i64 4
  store i64 %t2192, ptr %t2196
  %t2197 = musttail call fastcc i64 @"emit.internal:code_863"(i64 %t2192, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2197
else755:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-nonfinite"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2201 = icmp eq i64 %argc, 1
  br i1 %t2201, label %argok757, label %arityerr756
arityerr756:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.139)
  unreachable
argok757:
  %t2202 = ptrtoint ptr @.str.obj.141 to i64
  %t2203 = or i64 %t2202, 7
  %t2204 = load i64, ptr @"emit.internal:rd-ci=?"
  call void @rt_check_callable(i64 %t2204)
  %t2205 = and i64 %t2204, -8
  %t2206 = inttoptr i64 %t2205 to ptr
  %t2207 = load i64, ptr %t2206
  %t2208 = inttoptr i64 %t2207 to ptr
  %t2209 = call fastcc i64%t2208(i64 %t2204, i64 2, i64 %a0, i64 %t2203, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2210 = icmp ne i64 %t2209, 1
  br i1 %t2210, label %then758, label %else759
then758:
  %t2211 = ptrtoint ptr @.str.obj.143 to i64
  %t2212 = or i64 %t2211, 7
  %t2213 = call i64 @rt_string_to_flonum(i64 %t2212)
  ret i64 %t2213
else759:
  %t2214 = ptrtoint ptr @.str.obj.145 to i64
  %t2215 = or i64 %t2214, 7
  %t2216 = load i64, ptr @"emit.internal:rd-ci=?"
  call void @rt_check_callable(i64 %t2216)
  %t2217 = and i64 %t2216, -8
  %t2218 = inttoptr i64 %t2217 to ptr
  %t2219 = load i64, ptr %t2218
  %t2220 = inttoptr i64 %t2219 to ptr
  %t2221 = call fastcc i64%t2220(i64 %t2216, i64 2, i64 %a0, i64 %t2215, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2222 = icmp ne i64 %t2221, 1
  br i1 %t2222, label %then760, label %else761
then760:
  %t2223 = ptrtoint ptr @.str.obj.147 to i64
  %t2224 = or i64 %t2223, 7
  %t2225 = call i64 @rt_string_to_flonum(i64 %t2224)
  ret i64 %t2225
else761:
  %t2226 = ptrtoint ptr @.str.obj.149 to i64
  %t2227 = or i64 %t2226, 7
  %t2228 = load i64, ptr @"emit.internal:rd-ci=?"
  call void @rt_check_callable(i64 %t2228)
  %t2229 = and i64 %t2228, -8
  %t2230 = inttoptr i64 %t2229 to ptr
  %t2231 = load i64, ptr %t2230
  %t2232 = inttoptr i64 %t2231 to ptr
  %t2233 = call fastcc i64%t2232(i64 %t2228, i64 2, i64 %a0, i64 %t2227, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2234 = icmp ne i64 %t2233, 1
  br i1 %t2234, label %then762, label %else763
then762:
  %t2235 = ptrtoint ptr @.str.obj.151 to i64
  %t2236 = or i64 %t2235, 7
  %t2237 = call i64 @rt_string_to_flonum(i64 %t2236)
  ret i64 %t2237
else763:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-radix-letter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2241 = icmp eq i64 %argc, 1
  br i1 %t2241, label %argok765, label %arityerr764
arityerr764:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.153)
  unreachable
argok765:
  %t2242 = call i64 @rt_char_to_integer(i64 %a0)
  %t2243 = or i64 %t2242, 784
  %t2244 = and i64 %t2243, 7
  %t2245 = icmp eq i64 %t2244, 0
  br i1 %t2245, label %fixfast766, label %fixslow767
fixfast766:
  %t2246 = icmp eq i64 %t2242, 784
  %t2247 = select i1 %t2246, i64 257, i64 1
  br label %fixmerge768
fixslow767:
  %t2248 = call i64 @rt_num_eq(i64 %t2242, i64 784)
  br label %fixmerge768
fixmerge768:
  %t2249 = phi i64 [ %t2247, %fixfast766 ], [ %t2248, %fixslow767 ]
  %t2250 = icmp ne i64 %t2249, 1
  br i1 %t2250, label %then769, label %else770
then769:
  br label %merge771
else770:
  %t2251 = or i64 %t2242, 528
  %t2252 = and i64 %t2251, 7
  %t2253 = icmp eq i64 %t2252, 0
  br i1 %t2253, label %fixfast772, label %fixslow773
fixfast772:
  %t2254 = icmp eq i64 %t2242, 528
  %t2255 = select i1 %t2254, i64 257, i64 1
  br label %fixmerge774
fixslow773:
  %t2256 = call i64 @rt_num_eq(i64 %t2242, i64 528)
  br label %fixmerge774
fixmerge774:
  %t2257 = phi i64 [ %t2255, %fixfast772 ], [ %t2256, %fixslow773 ]
  br label %merge771
merge771:
  %t2258 = phi i64 [ %t2249, %then769 ], [ %t2257, %fixmerge774 ]
  %t2259 = icmp ne i64 %t2258, 1
  br i1 %t2259, label %then775, label %else776
then775:
  ret i64 16
else776:
  %t2260 = or i64 %t2242, 888
  %t2261 = and i64 %t2260, 7
  %t2262 = icmp eq i64 %t2261, 0
  br i1 %t2262, label %fixfast777, label %fixslow778
fixfast777:
  %t2263 = icmp eq i64 %t2242, 888
  %t2264 = select i1 %t2263, i64 257, i64 1
  br label %fixmerge779
fixslow778:
  %t2265 = call i64 @rt_num_eq(i64 %t2242, i64 888)
  br label %fixmerge779
fixmerge779:
  %t2266 = phi i64 [ %t2264, %fixfast777 ], [ %t2265, %fixslow778 ]
  %t2267 = icmp ne i64 %t2266, 1
  br i1 %t2267, label %then780, label %else781
then780:
  br label %merge782
else781:
  %t2268 = or i64 %t2242, 632
  %t2269 = and i64 %t2268, 7
  %t2270 = icmp eq i64 %t2269, 0
  br i1 %t2270, label %fixfast783, label %fixslow784
fixfast783:
  %t2271 = icmp eq i64 %t2242, 632
  %t2272 = select i1 %t2271, i64 257, i64 1
  br label %fixmerge785
fixslow784:
  %t2273 = call i64 @rt_num_eq(i64 %t2242, i64 632)
  br label %fixmerge785
fixmerge785:
  %t2274 = phi i64 [ %t2272, %fixfast783 ], [ %t2273, %fixslow784 ]
  br label %merge782
merge782:
  %t2275 = phi i64 [ %t2266, %then780 ], [ %t2274, %fixmerge785 ]
  %t2276 = icmp ne i64 %t2275, 1
  br i1 %t2276, label %then786, label %else787
then786:
  ret i64 64
else787:
  %t2277 = or i64 %t2242, 800
  %t2278 = and i64 %t2277, 7
  %t2279 = icmp eq i64 %t2278, 0
  br i1 %t2279, label %fixfast788, label %fixslow789
fixfast788:
  %t2280 = icmp eq i64 %t2242, 800
  %t2281 = select i1 %t2280, i64 257, i64 1
  br label %fixmerge790
fixslow789:
  %t2282 = call i64 @rt_num_eq(i64 %t2242, i64 800)
  br label %fixmerge790
fixmerge790:
  %t2283 = phi i64 [ %t2281, %fixfast788 ], [ %t2282, %fixslow789 ]
  %t2284 = icmp ne i64 %t2283, 1
  br i1 %t2284, label %then791, label %else792
then791:
  br label %merge793
else792:
  %t2285 = or i64 %t2242, 544
  %t2286 = and i64 %t2285, 7
  %t2287 = icmp eq i64 %t2286, 0
  br i1 %t2287, label %fixfast794, label %fixslow795
fixfast794:
  %t2288 = icmp eq i64 %t2242, 544
  %t2289 = select i1 %t2288, i64 257, i64 1
  br label %fixmerge796
fixslow795:
  %t2290 = call i64 @rt_num_eq(i64 %t2242, i64 544)
  br label %fixmerge796
fixmerge796:
  %t2291 = phi i64 [ %t2289, %fixfast794 ], [ %t2290, %fixslow795 ]
  br label %merge793
merge793:
  %t2292 = phi i64 [ %t2283, %then791 ], [ %t2291, %fixmerge796 ]
  %t2293 = icmp ne i64 %t2292, 1
  br i1 %t2293, label %then797, label %else798
then797:
  ret i64 80
else798:
  %t2294 = or i64 %t2242, 960
  %t2295 = and i64 %t2294, 7
  %t2296 = icmp eq i64 %t2295, 0
  br i1 %t2296, label %fixfast799, label %fixslow800
fixfast799:
  %t2297 = icmp eq i64 %t2242, 960
  %t2298 = select i1 %t2297, i64 257, i64 1
  br label %fixmerge801
fixslow800:
  %t2299 = call i64 @rt_num_eq(i64 %t2242, i64 960)
  br label %fixmerge801
fixmerge801:
  %t2300 = phi i64 [ %t2298, %fixfast799 ], [ %t2299, %fixslow800 ]
  %t2301 = icmp ne i64 %t2300, 1
  br i1 %t2301, label %then802, label %else803
then802:
  br label %merge804
else803:
  %t2302 = or i64 %t2242, 704
  %t2303 = and i64 %t2302, 7
  %t2304 = icmp eq i64 %t2303, 0
  br i1 %t2304, label %fixfast805, label %fixslow806
fixfast805:
  %t2305 = icmp eq i64 %t2242, 704
  %t2306 = select i1 %t2305, i64 257, i64 1
  br label %fixmerge807
fixslow806:
  %t2307 = call i64 @rt_num_eq(i64 %t2242, i64 704)
  br label %fixmerge807
fixmerge807:
  %t2308 = phi i64 [ %t2306, %fixfast805 ], [ %t2307, %fixslow806 ]
  br label %merge804
merge804:
  %t2309 = phi i64 [ %t2300, %then802 ], [ %t2308, %fixmerge807 ]
  %t2310 = icmp ne i64 %t2309, 1
  br i1 %t2310, label %then808, label %else809
then808:
  ret i64 128
else809:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-exactness-letter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2314 = icmp eq i64 %argc, 1
  br i1 %t2314, label %argok811, label %arityerr810
arityerr810:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.155)
  unreachable
argok811:
  %t2315 = call i64 @rt_char_to_integer(i64 %a0)
  %t2316 = or i64 %t2315, 808
  %t2317 = and i64 %t2316, 7
  %t2318 = icmp eq i64 %t2317, 0
  br i1 %t2318, label %fixfast812, label %fixslow813
fixfast812:
  %t2319 = icmp eq i64 %t2315, 808
  %t2320 = select i1 %t2319, i64 257, i64 1
  br label %fixmerge814
fixslow813:
  %t2321 = call i64 @rt_num_eq(i64 %t2315, i64 808)
  br label %fixmerge814
fixmerge814:
  %t2322 = phi i64 [ %t2320, %fixfast812 ], [ %t2321, %fixslow813 ]
  %t2323 = icmp ne i64 %t2322, 1
  br i1 %t2323, label %then815, label %else816
then815:
  br label %merge817
else816:
  %t2324 = or i64 %t2315, 552
  %t2325 = and i64 %t2324, 7
  %t2326 = icmp eq i64 %t2325, 0
  br i1 %t2326, label %fixfast818, label %fixslow819
fixfast818:
  %t2327 = icmp eq i64 %t2315, 552
  %t2328 = select i1 %t2327, i64 257, i64 1
  br label %fixmerge820
fixslow819:
  %t2329 = call i64 @rt_num_eq(i64 %t2315, i64 552)
  br label %fixmerge820
fixmerge820:
  %t2330 = phi i64 [ %t2328, %fixfast818 ], [ %t2329, %fixslow819 ]
  br label %merge817
merge817:
  %t2331 = phi i64 [ %t2322, %then815 ], [ %t2330, %fixmerge820 ]
  %t2332 = icmp ne i64 %t2331, 1
  br i1 %t2332, label %then821, label %else822
then821:
  ret i64 8
else822:
  %t2333 = or i64 %t2315, 840
  %t2334 = and i64 %t2333, 7
  %t2335 = icmp eq i64 %t2334, 0
  br i1 %t2335, label %fixfast823, label %fixslow824
fixfast823:
  %t2336 = icmp eq i64 %t2315, 840
  %t2337 = select i1 %t2336, i64 257, i64 1
  br label %fixmerge825
fixslow824:
  %t2338 = call i64 @rt_num_eq(i64 %t2315, i64 840)
  br label %fixmerge825
fixmerge825:
  %t2339 = phi i64 [ %t2337, %fixfast823 ], [ %t2338, %fixslow824 ]
  %t2340 = icmp ne i64 %t2339, 1
  br i1 %t2340, label %then826, label %else827
then826:
  br label %merge828
else827:
  %t2341 = or i64 %t2315, 584
  %t2342 = and i64 %t2341, 7
  %t2343 = icmp eq i64 %t2342, 0
  br i1 %t2343, label %fixfast829, label %fixslow830
fixfast829:
  %t2344 = icmp eq i64 %t2315, 584
  %t2345 = select i1 %t2344, i64 257, i64 1
  br label %fixmerge831
fixslow830:
  %t2346 = call i64 @rt_num_eq(i64 %t2315, i64 584)
  br label %fixmerge831
fixmerge831:
  %t2347 = phi i64 [ %t2345, %fixfast829 ], [ %t2346, %fixslow830 ]
  br label %merge828
merge828:
  %t2348 = phi i64 [ %t2339, %then826 ], [ %t2347, %fixmerge831 ]
  %t2349 = icmp ne i64 %t2348, 1
  br i1 %t2349, label %then832, label %else833
then832:
  ret i64 16
else833:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-scan-prefixes"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2353 = icmp eq i64 %argc, 5
  br i1 %t2353, label %argok835, label %arityerr834
arityerr834:
  call void @rt_arity_error(i64 5, i64 %argc, ptr @.proc.157)
  unreachable
argok835:
  %t2354 = or i64 %a2, %a1
  %t2355 = and i64 %t2354, 7
  %t2356 = icmp eq i64 %t2355, 0
  br i1 %t2356, label %fixfast836, label %fixslow837
fixfast836:
  %t2357 = icmp slt i64 %a2, %a1
  %t2358 = select i1 %t2357, i64 257, i64 1
  br label %fixmerge838
fixslow837:
  %t2359 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge838
fixmerge838:
  %t2360 = phi i64 [ %t2358, %fixfast836 ], [ %t2359, %fixslow837 ]
  %t2361 = icmp ne i64 %t2360, 1
  br i1 %t2361, label %then839, label %else840
then839:
  %t2362 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t2363 = call i64 @rt_char_to_integer(i64 %t2362)
  %t2364 = or i64 %t2363, 280
  %t2365 = and i64 %t2364, 7
  %t2366 = icmp eq i64 %t2365, 0
  br i1 %t2366, label %fixfast842, label %fixslow843
fixfast842:
  %t2367 = icmp eq i64 %t2363, 280
  %t2368 = select i1 %t2367, i64 257, i64 1
  br label %fixmerge844
fixslow843:
  %t2369 = call i64 @rt_num_eq(i64 %t2363, i64 280)
  br label %fixmerge844
fixmerge844:
  %t2370 = phi i64 [ %t2368, %fixfast842 ], [ %t2369, %fixslow843 ]
  br label %merge841
else840:
  br label %merge841
merge841:
  %t2371 = phi i64 [ %t2370, %fixmerge844 ], [ 1, %else840 ]
  %t2372 = icmp ne i64 %t2371, 1
  br i1 %t2372, label %then845, label %else846
then845:
  %t2373 = or i64 %a2, 8
  %t2374 = and i64 %t2373, 7
  %t2375 = icmp eq i64 %t2374, 0
  br i1 %t2375, label %fixfast847, label %fixslow848
fixfast847:
  %t2376 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2377 = extractvalue {i64, i1} %t2376, 0
  %t2378 = extractvalue {i64, i1} %t2376, 1
  br i1 %t2378, label %fixslow848, label %fixmerge849
fixslow848:
  %t2379 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge849
fixmerge849:
  %t2380 = phi i64 [ %t2377, %fixfast847 ], [ %t2379, %fixslow848 ]
  %t2381 = or i64 %t2380, %a1
  %t2382 = and i64 %t2381, 7
  %t2383 = icmp eq i64 %t2382, 0
  br i1 %t2383, label %fixfast850, label %fixslow851
fixfast850:
  %t2384 = icmp slt i64 %t2380, %a1
  %t2385 = select i1 %t2384, i64 257, i64 1
  br label %fixmerge852
fixslow851:
  %t2386 = call i64 @rt_lt(i64 %t2380, i64 %a1)
  br label %fixmerge852
fixmerge852:
  %t2387 = phi i64 [ %t2385, %fixfast850 ], [ %t2386, %fixslow851 ]
  %t2388 = icmp ne i64 %t2387, 1
  br i1 %t2388, label %then853, label %else854
then853:
  %t2389 = or i64 %a2, 8
  %t2390 = and i64 %t2389, 7
  %t2391 = icmp eq i64 %t2390, 0
  br i1 %t2391, label %fixfast855, label %fixslow856
fixfast855:
  %t2392 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2393 = extractvalue {i64, i1} %t2392, 0
  %t2394 = extractvalue {i64, i1} %t2392, 1
  br i1 %t2394, label %fixslow856, label %fixmerge857
fixslow856:
  %t2395 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge857
fixmerge857:
  %t2396 = phi i64 [ %t2393, %fixfast855 ], [ %t2395, %fixslow856 ]
  %t2397 = call i64 @rt_string_ref(i64 %a0, i64 %t2396)
  %t2398 = load i64, ptr @"emit.internal:rd-radix-letter"
  call void @rt_check_callable(i64 %t2398)
  %t2399 = and i64 %t2398, -8
  %t2400 = inttoptr i64 %t2399 to ptr
  %t2401 = load i64, ptr %t2400
  %t2402 = inttoptr i64 %t2401 to ptr
  %t2403 = call fastcc i64%t2402(i64 %t2398, i64 1, i64 %t2397, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2404 = icmp ne i64 %t2403, 1
  br i1 %t2404, label %then858, label %else859
then858:
  %t2405 = icmp ne i64 %a3, 1
  br i1 %t2405, label %then860, label %else861
then860:
  ret i64 1
else861:
  %t2406 = or i64 %a2, 16
  %t2407 = and i64 %t2406, 7
  %t2408 = icmp eq i64 %t2407, 0
  br i1 %t2408, label %fixfast862, label %fixslow863
fixfast862:
  %t2409 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t2410 = extractvalue {i64, i1} %t2409, 0
  %t2411 = extractvalue {i64, i1} %t2409, 1
  br i1 %t2411, label %fixslow863, label %fixmerge864
fixslow863:
  %t2412 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge864
fixmerge864:
  %t2413 = phi i64 [ %t2410, %fixfast862 ], [ %t2412, %fixslow863 ]
  %t2414 = load i64, ptr @"emit.internal:rd-scan-prefixes"
  call void @rt_check_callable(i64 %t2414)
  %t2415 = and i64 %t2414, -8
  %t2416 = inttoptr i64 %t2415 to ptr
  %t2417 = load i64, ptr %t2416
  %t2418 = inttoptr i64 %t2417 to ptr
  %t2419 = musttail call fastcc i64 %t2418(i64 %t2414, i64 5, i64 %a0, i64 %a1, i64 %t2413, i64 %t2403, i64 %a4, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2419
else859:
  %t2420 = or i64 %a2, 8
  %t2421 = and i64 %t2420, 7
  %t2422 = icmp eq i64 %t2421, 0
  br i1 %t2422, label %fixfast865, label %fixslow866
fixfast865:
  %t2423 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2424 = extractvalue {i64, i1} %t2423, 0
  %t2425 = extractvalue {i64, i1} %t2423, 1
  br i1 %t2425, label %fixslow866, label %fixmerge867
fixslow866:
  %t2426 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge867
fixmerge867:
  %t2427 = phi i64 [ %t2424, %fixfast865 ], [ %t2426, %fixslow866 ]
  %t2428 = call i64 @rt_string_ref(i64 %a0, i64 %t2427)
  %t2429 = load i64, ptr @"emit.internal:rd-exactness-letter"
  call void @rt_check_callable(i64 %t2429)
  %t2430 = and i64 %t2429, -8
  %t2431 = inttoptr i64 %t2430 to ptr
  %t2432 = load i64, ptr %t2431
  %t2433 = inttoptr i64 %t2432 to ptr
  %t2434 = call fastcc i64%t2433(i64 %t2429, i64 1, i64 %t2428, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2435 = icmp ne i64 %t2434, 1
  br i1 %t2435, label %then868, label %else869
then868:
  %t2436 = icmp ne i64 %a4, 1
  br i1 %t2436, label %then870, label %else871
then870:
  ret i64 1
else871:
  %t2437 = or i64 %a2, 16
  %t2438 = and i64 %t2437, 7
  %t2439 = icmp eq i64 %t2438, 0
  br i1 %t2439, label %fixfast872, label %fixslow873
fixfast872:
  %t2440 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t2441 = extractvalue {i64, i1} %t2440, 0
  %t2442 = extractvalue {i64, i1} %t2440, 1
  br i1 %t2442, label %fixslow873, label %fixmerge874
fixslow873:
  %t2443 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge874
fixmerge874:
  %t2444 = phi i64 [ %t2441, %fixfast872 ], [ %t2443, %fixslow873 ]
  %t2445 = load i64, ptr @"emit.internal:rd-scan-prefixes"
  call void @rt_check_callable(i64 %t2445)
  %t2446 = and i64 %t2445, -8
  %t2447 = inttoptr i64 %t2446 to ptr
  %t2448 = load i64, ptr %t2447
  %t2449 = inttoptr i64 %t2448 to ptr
  %t2450 = musttail call fastcc i64 %t2449(i64 %t2445, i64 5, i64 %a0, i64 %a1, i64 %t2444, i64 %a3, i64 %t2434, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2450
else869:
  ret i64 1
else854:
  ret i64 1
else846:
  %t2451 = call i64 @rt_cons(i64 %a4, i64 %a2)
  %t2452 = call i64 @rt_cons(i64 %a3, i64 %t2451)
  ret i64 %t2452
}

define fastcc i64 @"emit.internal:code:rd-radix-scan"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2456 = icmp eq i64 %argc, 4
  br i1 %t2456, label %argok876, label %arityerr875
arityerr875:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.159)
  unreachable
argok876:
  %t2457 = or i64 %a2, %a1
  %t2458 = and i64 %t2457, 7
  %t2459 = icmp eq i64 %t2458, 0
  br i1 %t2459, label %fixfast877, label %fixslow878
fixfast877:
  %t2460 = icmp slt i64 %a2, %a1
  %t2461 = select i1 %t2460, i64 257, i64 1
  br label %fixmerge879
fixslow878:
  %t2462 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge879
fixmerge879:
  %t2463 = phi i64 [ %t2461, %fixfast877 ], [ %t2462, %fixslow878 ]
  %t2464 = icmp ne i64 %t2463, 1
  br i1 %t2464, label %then880, label %else881
then880:
  %t2465 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t2466 = load i64, ptr @"emit.internal:%digit-in-radix"
  call void @rt_check_callable(i64 %t2466)
  %t2467 = and i64 %t2466, -8
  %t2468 = inttoptr i64 %t2467 to ptr
  %t2469 = load i64, ptr %t2468
  %t2470 = inttoptr i64 %t2469 to ptr
  %t2471 = call fastcc i64%t2470(i64 %t2466, i64 2, i64 %t2465, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge882
else881:
  br label %merge882
merge882:
  %t2472 = phi i64 [ %t2471, %then880 ], [ 1, %else881 ]
  %t2473 = icmp ne i64 %t2472, 1
  br i1 %t2473, label %then883, label %else884
then883:
  %t2474 = or i64 %a2, 8
  %t2475 = and i64 %t2474, 7
  %t2476 = icmp eq i64 %t2475, 0
  br i1 %t2476, label %fixfast885, label %fixslow886
fixfast885:
  %t2477 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2478 = extractvalue {i64, i1} %t2477, 0
  %t2479 = extractvalue {i64, i1} %t2477, 1
  br i1 %t2479, label %fixslow886, label %fixmerge887
fixslow886:
  %t2480 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge887
fixmerge887:
  %t2481 = phi i64 [ %t2478, %fixfast885 ], [ %t2480, %fixslow886 ]
  %t2482 = load i64, ptr @"emit.internal:rd-radix-scan"
  call void @rt_check_callable(i64 %t2482)
  %t2483 = and i64 %t2482, -8
  %t2484 = inttoptr i64 %t2483 to ptr
  %t2485 = load i64, ptr %t2484
  %t2486 = inttoptr i64 %t2485 to ptr
  %t2487 = musttail call fastcc i64 %t2486(i64 %t2482, i64 4, i64 %a0, i64 %a1, i64 %t2481, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2487
else884:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-rational-body?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2491 = icmp eq i64 %argc, 4
  br i1 %t2491, label %argok889, label %arityerr888
arityerr888:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.161)
  unreachable
argok889:
  %t2492 = or i64 %a2, %a1
  %t2493 = and i64 %t2492, 7
  %t2494 = icmp eq i64 %t2493, 0
  br i1 %t2494, label %fixfast890, label %fixslow891
fixfast890:
  %t2495 = icmp slt i64 %a2, %a1
  %t2496 = select i1 %t2495, i64 257, i64 1
  br label %fixmerge892
fixslow891:
  %t2497 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge892
fixmerge892:
  %t2498 = phi i64 [ %t2496, %fixfast890 ], [ %t2497, %fixslow891 ]
  %t2499 = icmp ne i64 %t2498, 1
  br i1 %t2499, label %then893, label %else894
then893:
  %t2500 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t2501 = load i64, ptr @"emit.internal:rd-sign-char?"
  call void @rt_check_callable(i64 %t2501)
  %t2502 = and i64 %t2501, -8
  %t2503 = inttoptr i64 %t2502 to ptr
  %t2504 = load i64, ptr %t2503
  %t2505 = inttoptr i64 %t2504 to ptr
  %t2506 = call fastcc i64%t2505(i64 %t2501, i64 1, i64 %t2500, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge895
else894:
  br label %merge895
merge895:
  %t2507 = phi i64 [ %t2506, %then893 ], [ 1, %else894 ]
  %t2508 = icmp ne i64 %t2507, 1
  br i1 %t2508, label %then896, label %else897
then896:
  %t2509 = or i64 %a2, 8
  %t2510 = and i64 %t2509, 7
  %t2511 = icmp eq i64 %t2510, 0
  br i1 %t2511, label %fixfast899, label %fixslow900
fixfast899:
  %t2512 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2513 = extractvalue {i64, i1} %t2512, 0
  %t2514 = extractvalue {i64, i1} %t2512, 1
  br i1 %t2514, label %fixslow900, label %fixmerge901
fixslow900:
  %t2515 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge901
fixmerge901:
  %t2516 = phi i64 [ %t2513, %fixfast899 ], [ %t2515, %fixslow900 ]
  br label %merge898
else897:
  br label %merge898
merge898:
  %t2517 = phi i64 [ %t2516, %fixmerge901 ], [ %a2, %else897 ]
  %t2518 = load i64, ptr @"emit.internal:rd-radix-scan"
  call void @rt_check_callable(i64 %t2518)
  %t2519 = and i64 %t2518, -8
  %t2520 = inttoptr i64 %t2519 to ptr
  %t2521 = load i64, ptr %t2520
  %t2522 = inttoptr i64 %t2521 to ptr
  %t2523 = call fastcc i64%t2522(i64 %t2518, i64 4, i64 %a0, i64 %a1, i64 %t2517, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2524 = or i64 %t2517, %t2523
  %t2525 = and i64 %t2524, 7
  %t2526 = icmp eq i64 %t2525, 0
  br i1 %t2526, label %fixfast902, label %fixslow903
fixfast902:
  %t2527 = icmp slt i64 %t2517, %t2523
  %t2528 = select i1 %t2527, i64 257, i64 1
  br label %fixmerge904
fixslow903:
  %t2529 = call i64 @rt_lt(i64 %t2517, i64 %t2523)
  br label %fixmerge904
fixmerge904:
  %t2530 = phi i64 [ %t2528, %fixfast902 ], [ %t2529, %fixslow903 ]
  %t2531 = icmp ne i64 %t2530, 1
  br i1 %t2531, label %then905, label %else906
then905:
  %t2532 = or i64 %t2523, %a1
  %t2533 = and i64 %t2532, 7
  %t2534 = icmp eq i64 %t2533, 0
  br i1 %t2534, label %fixfast907, label %fixslow908
fixfast907:
  %t2535 = icmp slt i64 %t2523, %a1
  %t2536 = select i1 %t2535, i64 257, i64 1
  br label %fixmerge909
fixslow908:
  %t2537 = call i64 @rt_lt(i64 %t2523, i64 %a1)
  br label %fixmerge909
fixmerge909:
  %t2538 = phi i64 [ %t2536, %fixfast907 ], [ %t2537, %fixslow908 ]
  %t2539 = icmp ne i64 %t2538, 1
  br i1 %t2539, label %then910, label %else911
then910:
  %t2540 = call i64 @rt_string_ref(i64 %a0, i64 %t2523)
  %t2541 = call i64 @rt_char_to_integer(i64 %t2540)
  %t2542 = or i64 %t2541, 376
  %t2543 = and i64 %t2542, 7
  %t2544 = icmp eq i64 %t2543, 0
  br i1 %t2544, label %fixfast912, label %fixslow913
fixfast912:
  %t2545 = icmp eq i64 %t2541, 376
  %t2546 = select i1 %t2545, i64 257, i64 1
  br label %fixmerge914
fixslow913:
  %t2547 = call i64 @rt_num_eq(i64 %t2541, i64 376)
  br label %fixmerge914
fixmerge914:
  %t2548 = phi i64 [ %t2546, %fixfast912 ], [ %t2547, %fixslow913 ]
  %t2549 = icmp ne i64 %t2548, 1
  br i1 %t2549, label %then915, label %else916
then915:
  %t2550 = or i64 %t2523, 8
  %t2551 = and i64 %t2550, 7
  %t2552 = icmp eq i64 %t2551, 0
  br i1 %t2552, label %fixfast917, label %fixslow918
fixfast917:
  %t2553 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2523, i64 8)
  %t2554 = extractvalue {i64, i1} %t2553, 0
  %t2555 = extractvalue {i64, i1} %t2553, 1
  br i1 %t2555, label %fixslow918, label %fixmerge919
fixslow918:
  %t2556 = call i64 @rt_add(i64 %t2523, i64 8)
  br label %fixmerge919
fixmerge919:
  %t2557 = phi i64 [ %t2554, %fixfast917 ], [ %t2556, %fixslow918 ]
  %t2558 = load i64, ptr @"emit.internal:rd-radix-scan"
  call void @rt_check_callable(i64 %t2558)
  %t2559 = and i64 %t2558, -8
  %t2560 = inttoptr i64 %t2559 to ptr
  %t2561 = load i64, ptr %t2560
  %t2562 = inttoptr i64 %t2561 to ptr
  %t2563 = call fastcc i64%t2562(i64 %t2558, i64 4, i64 %a0, i64 %a1, i64 %t2557, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2564 = or i64 %t2523, 8
  %t2565 = and i64 %t2564, 7
  %t2566 = icmp eq i64 %t2565, 0
  br i1 %t2566, label %fixfast920, label %fixslow921
fixfast920:
  %t2567 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2523, i64 8)
  %t2568 = extractvalue {i64, i1} %t2567, 0
  %t2569 = extractvalue {i64, i1} %t2567, 1
  br i1 %t2569, label %fixslow921, label %fixmerge922
fixslow921:
  %t2570 = call i64 @rt_add(i64 %t2523, i64 8)
  br label %fixmerge922
fixmerge922:
  %t2571 = phi i64 [ %t2568, %fixfast920 ], [ %t2570, %fixslow921 ]
  %t2572 = or i64 %t2571, %t2563
  %t2573 = and i64 %t2572, 7
  %t2574 = icmp eq i64 %t2573, 0
  br i1 %t2574, label %fixfast923, label %fixslow924
fixfast923:
  %t2575 = icmp slt i64 %t2571, %t2563
  %t2576 = select i1 %t2575, i64 257, i64 1
  br label %fixmerge925
fixslow924:
  %t2577 = call i64 @rt_lt(i64 %t2571, i64 %t2563)
  br label %fixmerge925
fixmerge925:
  %t2578 = phi i64 [ %t2576, %fixfast923 ], [ %t2577, %fixslow924 ]
  %t2579 = icmp ne i64 %t2578, 1
  br i1 %t2579, label %then926, label %else927
then926:
  %t2580 = or i64 %t2563, %a1
  %t2581 = and i64 %t2580, 7
  %t2582 = icmp eq i64 %t2581, 0
  br i1 %t2582, label %fixfast928, label %fixslow929
fixfast928:
  %t2583 = icmp eq i64 %t2563, %a1
  %t2584 = select i1 %t2583, i64 257, i64 1
  br label %fixmerge930
fixslow929:
  %t2585 = call i64 @rt_num_eq(i64 %t2563, i64 %a1)
  br label %fixmerge930
fixmerge930:
  %t2586 = phi i64 [ %t2584, %fixfast928 ], [ %t2585, %fixslow929 ]
  ret i64 %t2586
else927:
  ret i64 1
else916:
  ret i64 1
else911:
  ret i64 1
else906:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-exactness-apply"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2590 = icmp eq i64 %argc, 2
  br i1 %t2590, label %argok932, label %arityerr931
arityerr931:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.163)
  unreachable
argok932:
  %t2591 = call i64 @rt_not(i64 %a1)
  %t2592 = icmp ne i64 %t2591, 1
  br i1 %t2592, label %then933, label %else934
then933:
  ret i64 %a0
else934:
  %t2593 = or i64 %a1, 16
  %t2594 = and i64 %t2593, 7
  %t2595 = icmp eq i64 %t2594, 0
  br i1 %t2595, label %fixfast935, label %fixslow936
fixfast935:
  %t2596 = icmp eq i64 %a1, 16
  %t2597 = select i1 %t2596, i64 257, i64 1
  br label %fixmerge937
fixslow936:
  %t2598 = call i64 @rt_num_eq(i64 %a1, i64 16)
  br label %fixmerge937
fixmerge937:
  %t2599 = phi i64 [ %t2597, %fixfast935 ], [ %t2598, %fixslow936 ]
  %t2600 = icmp ne i64 %t2599, 1
  br i1 %t2600, label %then938, label %else939
then938:
  %t2601 = call i64 @rt_exact_to_inexact(i64 %a0)
  ret i64 %t2601
else939:
  %t2602 = call i64 @rt_exact_p(i64 %a0)
  %t2603 = icmp ne i64 %t2602, 1
  br i1 %t2603, label %then940, label %else941
then940:
  ret i64 %a0
else941:
  %t2604 = call i64 @rt_flo_truncate(i64 %a0)
  %t2605 = or i64 %a0, %t2604
  %t2606 = and i64 %t2605, 7
  %t2607 = icmp eq i64 %t2606, 0
  br i1 %t2607, label %fixfast942, label %fixslow943
fixfast942:
  %t2608 = icmp eq i64 %a0, %t2604
  %t2609 = select i1 %t2608, i64 257, i64 1
  br label %fixmerge944
fixslow943:
  %t2610 = call i64 @rt_num_eq(i64 %a0, i64 %t2604)
  br label %fixmerge944
fixmerge944:
  %t2611 = phi i64 [ %t2609, %fixfast942 ], [ %t2610, %fixslow943 ]
  %t2612 = icmp ne i64 %t2611, 1
  br i1 %t2612, label %then945, label %else946
then945:
  %t2613 = call i64 @rt_inexact_to_exact(i64 %a0)
  ret i64 %t2613
else946:
  %t2614 = load i64, ptr @.sym.slot.165
  %t2615 = icmp eq i64 %t2614, 0
  br i1 %t2615, label %intern947, label %interned948
intern947:
  %t2616 = call i64 @rt_intern(ptr @.str.sym.164)
  store i64 %t2616, ptr @.sym.slot.165
  br label %interned948
interned948:
  %t2617 = phi i64 [ %t2614, %else946 ], [ %t2616, %intern947 ]
  ret i64 %t2617
}

define fastcc i64 @"emit.internal:code:rd-body-number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2621 = icmp eq i64 %argc, 3
  br i1 %t2621, label %argok950, label %arityerr949
arityerr949:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.167)
  unreachable
argok950:
  %t2622 = or i64 %a1, 80
  %t2623 = and i64 %t2622, 7
  %t2624 = icmp eq i64 %t2623, 0
  br i1 %t2624, label %fixfast951, label %fixslow952
fixfast951:
  %t2625 = icmp eq i64 %a1, 80
  %t2626 = select i1 %t2625, i64 257, i64 1
  br label %fixmerge953
fixslow952:
  %t2627 = call i64 @rt_num_eq(i64 %a1, i64 80)
  br label %fixmerge953
fixmerge953:
  %t2628 = phi i64 [ %t2626, %fixfast951 ], [ %t2627, %fixslow952 ]
  %t2629 = icmp ne i64 %t2628, 1
  br i1 %t2629, label %then954, label %else955
then954:
  %t2630 = load i64, ptr @"emit.internal:rd-numeric?"
  call void @rt_check_callable(i64 %t2630)
  %t2631 = and i64 %t2630, -8
  %t2632 = inttoptr i64 %t2631 to ptr
  %t2633 = load i64, ptr %t2632
  %t2634 = inttoptr i64 %t2633 to ptr
  %t2635 = call fastcc i64%t2634(i64 %t2630, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2636 = icmp ne i64 %t2635, 1
  br i1 %t2636, label %then956, label %else957
then956:
  %t2637 = load i64, ptr @"emit.internal:rd-parse-int"
  call void @rt_check_callable(i64 %t2637)
  %t2638 = and i64 %t2637, -8
  %t2639 = inttoptr i64 %t2638 to ptr
  %t2640 = load i64, ptr %t2639
  %t2641 = inttoptr i64 %t2640 to ptr
  %t2642 = call fastcc i64%t2641(i64 %t2637, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2643 = load i64, ptr @"emit.internal:rd-exactness-apply"
  call void @rt_check_callable(i64 %t2643)
  %t2644 = and i64 %t2643, -8
  %t2645 = inttoptr i64 %t2644 to ptr
  %t2646 = load i64, ptr %t2645
  %t2647 = inttoptr i64 %t2646 to ptr
  %t2648 = musttail call fastcc i64 %t2647(i64 %t2643, i64 2, i64 %t2642, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2648
else957:
  %t2649 = load i64, ptr @"emit.internal:rd-flonum?"
  call void @rt_check_callable(i64 %t2649)
  %t2650 = and i64 %t2649, -8
  %t2651 = inttoptr i64 %t2650 to ptr
  %t2652 = load i64, ptr %t2651
  %t2653 = inttoptr i64 %t2652 to ptr
  %t2654 = call fastcc i64%t2653(i64 %t2649, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2655 = icmp ne i64 %t2654, 1
  br i1 %t2655, label %then958, label %else959
then958:
  %t2656 = call i64 @rt_string_to_flonum(i64 %a0)
  %t2657 = load i64, ptr @"emit.internal:rd-exactness-apply"
  call void @rt_check_callable(i64 %t2657)
  %t2658 = and i64 %t2657, -8
  %t2659 = inttoptr i64 %t2658 to ptr
  %t2660 = load i64, ptr %t2659
  %t2661 = inttoptr i64 %t2660 to ptr
  %t2662 = musttail call fastcc i64 %t2661(i64 %t2657, i64 2, i64 %t2656, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2662
else959:
  %t2663 = load i64, ptr @"emit.internal:rd-nonfinite"
  call void @rt_check_callable(i64 %t2663)
  %t2664 = and i64 %t2663, -8
  %t2665 = inttoptr i64 %t2664 to ptr
  %t2666 = load i64, ptr %t2665
  %t2667 = inttoptr i64 %t2666 to ptr
  %t2668 = call fastcc i64%t2667(i64 %t2663, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2669 = call i64 @rt_not(i64 %t2668)
  %t2670 = icmp ne i64 %t2669, 1
  br i1 %t2670, label %then960, label %else961
then960:
  %t2671 = load i64, ptr @.sym.slot.169
  %t2672 = icmp eq i64 %t2671, 0
  br i1 %t2672, label %intern962, label %interned963
intern962:
  %t2673 = call i64 @rt_intern(ptr @.str.sym.168)
  store i64 %t2673, ptr @.sym.slot.169
  br label %interned963
interned963:
  %t2674 = phi i64 [ %t2671, %then960 ], [ %t2673, %intern962 ]
  ret i64 %t2674
else961:
  %t2675 = icmp ne i64 %a2, 1
  br i1 %t2675, label %then964, label %else965
then964:
  %t2676 = or i64 %a2, 8
  %t2677 = and i64 %t2676, 7
  %t2678 = icmp eq i64 %t2677, 0
  br i1 %t2678, label %fixfast967, label %fixslow968
fixfast967:
  %t2679 = icmp eq i64 %a2, 8
  %t2680 = select i1 %t2679, i64 257, i64 1
  br label %fixmerge969
fixslow968:
  %t2681 = call i64 @rt_num_eq(i64 %a2, i64 8)
  br label %fixmerge969
fixmerge969:
  %t2682 = phi i64 [ %t2680, %fixfast967 ], [ %t2681, %fixslow968 ]
  br label %merge966
else965:
  br label %merge966
merge966:
  %t2683 = phi i64 [ %t2682, %fixmerge969 ], [ 1, %else965 ]
  %t2684 = icmp ne i64 %t2683, 1
  br i1 %t2684, label %then970, label %else971
then970:
  %t2685 = load i64, ptr @.sym.slot.171
  %t2686 = icmp eq i64 %t2685, 0
  br i1 %t2686, label %intern972, label %interned973
intern972:
  %t2687 = call i64 @rt_intern(ptr @.str.sym.170)
  store i64 %t2687, ptr @.sym.slot.171
  br label %interned973
interned973:
  %t2688 = phi i64 [ %t2685, %then970 ], [ %t2687, %intern972 ]
  ret i64 %t2688
else971:
  %t2689 = load i64, ptr @"emit.internal:rd-exactness-apply"
  call void @rt_check_callable(i64 %t2689)
  %t2690 = and i64 %t2689, -8
  %t2691 = inttoptr i64 %t2690 to ptr
  %t2692 = load i64, ptr %t2691
  %t2693 = inttoptr i64 %t2692 to ptr
  %t2694 = musttail call fastcc i64 %t2693(i64 %t2689, i64 2, i64 %t2668, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2694
else955:
  %t2695 = load i64, ptr @"emit.internal:%string->int"
  call void @rt_check_callable(i64 %t2695)
  %t2696 = and i64 %t2695, -8
  %t2697 = inttoptr i64 %t2696 to ptr
  %t2698 = load i64, ptr %t2697
  %t2699 = inttoptr i64 %t2698 to ptr
  %t2700 = call fastcc i64%t2699(i64 %t2695, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2701 = icmp ne i64 %t2700, 1
  br i1 %t2701, label %then974, label %else975
then974:
  %t2702 = load i64, ptr @"emit.internal:rd-exactness-apply"
  call void @rt_check_callable(i64 %t2702)
  %t2703 = and i64 %t2702, -8
  %t2704 = inttoptr i64 %t2703 to ptr
  %t2705 = load i64, ptr %t2704
  %t2706 = inttoptr i64 %t2705 to ptr
  %t2707 = musttail call fastcc i64 %t2706(i64 %t2702, i64 2, i64 %t2700, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2707
else975:
  %t2708 = load i64, ptr @.sym.slot.169
  %t2709 = icmp eq i64 %t2708, 0
  br i1 %t2709, label %intern976, label %interned977
intern976:
  %t2710 = call i64 @rt_intern(ptr @.str.sym.168)
  store i64 %t2710, ptr @.sym.slot.169
  br label %interned977
interned977:
  %t2711 = phi i64 [ %t2708, %else975 ], [ %t2710, %intern976 ]
  ret i64 %t2711
}

define fastcc i64 @"emit.internal:code:rd-number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2715 = icmp eq i64 %argc, 2
  br i1 %t2715, label %argok979, label %arityerr978
arityerr978:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.173)
  unreachable
argok979:
  %t2716 = call i64 @rt_string_length(i64 %a0)
  %t2717 = or i64 0, %t2716
  %t2718 = and i64 %t2717, 7
  %t2719 = icmp eq i64 %t2718, 0
  br i1 %t2719, label %fixfast980, label %fixslow981
fixfast980:
  %t2720 = icmp slt i64 0, %t2716
  %t2721 = select i1 %t2720, i64 257, i64 1
  br label %fixmerge982
fixslow981:
  %t2722 = call i64 @rt_lt(i64 0, i64 %t2716)
  br label %fixmerge982
fixmerge982:
  %t2723 = phi i64 [ %t2721, %fixfast980 ], [ %t2722, %fixslow981 ]
  %t2724 = icmp ne i64 %t2723, 1
  br i1 %t2724, label %then983, label %else984
then983:
  %t2725 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t2726 = call i64 @rt_char_to_integer(i64 %t2725)
  %t2727 = or i64 %t2726, 280
  %t2728 = and i64 %t2727, 7
  %t2729 = icmp eq i64 %t2728, 0
  br i1 %t2729, label %fixfast986, label %fixslow987
fixfast986:
  %t2730 = icmp eq i64 %t2726, 280
  %t2731 = select i1 %t2730, i64 257, i64 1
  br label %fixmerge988
fixslow987:
  %t2732 = call i64 @rt_num_eq(i64 %t2726, i64 280)
  br label %fixmerge988
fixmerge988:
  %t2733 = phi i64 [ %t2731, %fixfast986 ], [ %t2732, %fixslow987 ]
  br label %merge985
else984:
  br label %merge985
merge985:
  %t2734 = phi i64 [ %t2733, %fixmerge988 ], [ 1, %else984 ]
  %t2735 = icmp ne i64 %t2734, 1
  br i1 %t2735, label %then989, label %else990
then989:
  %t2736 = load i64, ptr @"emit.internal:rd-scan-prefixes"
  call void @rt_check_callable(i64 %t2736)
  %t2737 = and i64 %t2736, -8
  %t2738 = inttoptr i64 %t2737 to ptr
  %t2739 = load i64, ptr %t2738
  %t2740 = inttoptr i64 %t2739 to ptr
  %t2741 = call fastcc i64%t2740(i64 %t2736, i64 5, i64 %a0, i64 %t2716, i64 0, i64 1, i64 1, i64 0, i64 0, i64 0, ptr null)
  %t2742 = call i64 @rt_not(i64 %t2741)
  %t2743 = icmp ne i64 %t2742, 1
  br i1 %t2743, label %then991, label %else992
then991:
  %t2744 = load i64, ptr @.sym.slot.171
  %t2745 = icmp eq i64 %t2744, 0
  br i1 %t2745, label %intern993, label %interned994
intern993:
  %t2746 = call i64 @rt_intern(ptr @.str.sym.170)
  store i64 %t2746, ptr @.sym.slot.171
  br label %interned994
interned994:
  %t2747 = phi i64 [ %t2744, %then991 ], [ %t2746, %intern993 ]
  ret i64 %t2747
else992:
  %t2748 = call i64 @rt_car(i64 %t2741)
  %t2749 = icmp ne i64 %t2748, 1
  br i1 %t2749, label %then995, label %else996
then995:
  %t2750 = call i64 @rt_car(i64 %t2741)
  br label %merge997
else996:
  br label %merge997
merge997:
  %t2751 = phi i64 [ %t2750, %then995 ], [ %a1, %else996 ]
  %t2752 = load i64, ptr @"emit.internal:cadr"
  call void @rt_check_callable(i64 %t2752)
  %t2753 = and i64 %t2752, -8
  %t2754 = inttoptr i64 %t2753 to ptr
  %t2755 = load i64, ptr %t2754
  %t2756 = inttoptr i64 %t2755 to ptr
  %t2757 = call fastcc i64%t2756(i64 %t2752, i64 1, i64 %t2741, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2758 = load i64, ptr @"emit.internal:cddr"
  call void @rt_check_callable(i64 %t2758)
  %t2759 = and i64 %t2758, -8
  %t2760 = inttoptr i64 %t2759 to ptr
  %t2761 = load i64, ptr %t2760
  %t2762 = inttoptr i64 %t2761 to ptr
  %t2763 = call fastcc i64%t2762(i64 %t2758, i64 1, i64 %t2741, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2764 = call i64 @rt_substring(i64 %a0, i64 %t2763, i64 %t2716)
  %t2765 = load i64, ptr @"emit.internal:rd-body-number"
  call void @rt_check_callable(i64 %t2765)
  %t2766 = and i64 %t2765, -8
  %t2767 = inttoptr i64 %t2766 to ptr
  %t2768 = load i64, ptr %t2767
  %t2769 = inttoptr i64 %t2768 to ptr
  %t2770 = call fastcc i64%t2769(i64 %t2765, i64 3, i64 %t2764, i64 %t2751, i64 %t2757, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2771 = load i64, ptr @.sym.slot.169
  %t2772 = icmp eq i64 %t2771, 0
  br i1 %t2772, label %intern998, label %interned999
intern998:
  %t2773 = call i64 @rt_intern(ptr @.str.sym.168)
  store i64 %t2773, ptr @.sym.slot.169
  br label %interned999
interned999:
  %t2774 = phi i64 [ %t2771, %merge997 ], [ %t2773, %intern998 ]
  %t2775 = call i64 @rt_eq_p(i64 %t2770, i64 %t2774)
  %t2776 = icmp ne i64 %t2775, 1
  br i1 %t2776, label %then1000, label %else1001
then1000:
  %t2777 = load i64, ptr @"emit.internal:rd-rational-body?"
  call void @rt_check_callable(i64 %t2777)
  %t2778 = and i64 %t2777, -8
  %t2779 = inttoptr i64 %t2778 to ptr
  %t2780 = load i64, ptr %t2779
  %t2781 = inttoptr i64 %t2780 to ptr
  %t2782 = call fastcc i64%t2781(i64 %t2777, i64 4, i64 %a0, i64 %t2716, i64 %t2763, i64 %t2751, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2783 = icmp ne i64 %t2782, 1
  br i1 %t2783, label %then1002, label %else1003
then1002:
  %t2784 = load i64, ptr @.sym.slot.165
  %t2785 = icmp eq i64 %t2784, 0
  br i1 %t2785, label %intern1004, label %interned1005
intern1004:
  %t2786 = call i64 @rt_intern(ptr @.str.sym.164)
  store i64 %t2786, ptr @.sym.slot.165
  br label %interned1005
interned1005:
  %t2787 = phi i64 [ %t2784, %then1002 ], [ %t2786, %intern1004 ]
  ret i64 %t2787
else1003:
  %t2788 = load i64, ptr @.sym.slot.171
  %t2789 = icmp eq i64 %t2788, 0
  br i1 %t2789, label %intern1006, label %interned1007
intern1006:
  %t2790 = call i64 @rt_intern(ptr @.str.sym.170)
  store i64 %t2790, ptr @.sym.slot.171
  br label %interned1007
interned1007:
  %t2791 = phi i64 [ %t2788, %else1003 ], [ %t2790, %intern1006 ]
  ret i64 %t2791
else1001:
  ret i64 %t2770
else990:
  %t2792 = or i64 %a1, 80
  %t2793 = and i64 %t2792, 7
  %t2794 = icmp eq i64 %t2793, 0
  br i1 %t2794, label %fixfast1008, label %fixslow1009
fixfast1008:
  %t2795 = icmp eq i64 %a1, 80
  %t2796 = select i1 %t2795, i64 257, i64 1
  br label %fixmerge1010
fixslow1009:
  %t2797 = call i64 @rt_num_eq(i64 %a1, i64 80)
  br label %fixmerge1010
fixmerge1010:
  %t2798 = phi i64 [ %t2796, %fixfast1008 ], [ %t2797, %fixslow1009 ]
  %t2799 = icmp ne i64 %t2798, 1
  br i1 %t2799, label %then1011, label %else1012
then1011:
  %t2800 = or i64 0, %t2716
  %t2801 = and i64 %t2800, 7
  %t2802 = icmp eq i64 %t2801, 0
  br i1 %t2802, label %fixfast1014, label %fixslow1015
fixfast1014:
  %t2803 = icmp slt i64 0, %t2716
  %t2804 = select i1 %t2803, i64 257, i64 1
  br label %fixmerge1016
fixslow1015:
  %t2805 = call i64 @rt_lt(i64 0, i64 %t2716)
  br label %fixmerge1016
fixmerge1016:
  %t2806 = phi i64 [ %t2804, %fixfast1014 ], [ %t2805, %fixslow1015 ]
  %t2807 = icmp ne i64 %t2806, 1
  br i1 %t2807, label %then1017, label %else1018
then1017:
  %t2808 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t2809 = load i64, ptr @"emit.internal:rd-number-start?"
  call void @rt_check_callable(i64 %t2809)
  %t2810 = and i64 %t2809, -8
  %t2811 = inttoptr i64 %t2810 to ptr
  %t2812 = load i64, ptr %t2811
  %t2813 = inttoptr i64 %t2812 to ptr
  %t2814 = call fastcc i64%t2813(i64 %t2809, i64 1, i64 %t2808, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2815 = call i64 @rt_not(i64 %t2814)
  br label %merge1019
else1018:
  br label %merge1019
merge1019:
  %t2816 = phi i64 [ %t2815, %then1017 ], [ 1, %else1018 ]
  br label %merge1013
else1012:
  br label %merge1013
merge1013:
  %t2817 = phi i64 [ %t2816, %merge1019 ], [ 1, %else1012 ]
  %t2818 = icmp ne i64 %t2817, 1
  br i1 %t2818, label %then1020, label %else1021
then1020:
  %t2819 = load i64, ptr @.sym.slot.169
  %t2820 = icmp eq i64 %t2819, 0
  br i1 %t2820, label %intern1022, label %interned1023
intern1022:
  %t2821 = call i64 @rt_intern(ptr @.str.sym.168)
  store i64 %t2821, ptr @.sym.slot.169
  br label %interned1023
interned1023:
  %t2822 = phi i64 [ %t2819, %then1020 ], [ %t2821, %intern1022 ]
  ret i64 %t2822
else1021:
  %t2823 = load i64, ptr @"emit.internal:rd-body-number"
  call void @rt_check_callable(i64 %t2823)
  %t2824 = and i64 %t2823, -8
  %t2825 = inttoptr i64 %t2824 to ptr
  %t2826 = load i64, ptr %t2825
  %t2827 = inttoptr i64 %t2826 to ptr
  %t2828 = call fastcc i64%t2827(i64 %t2823, i64 3, i64 %a0, i64 %a1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2829 = load i64, ptr @.sym.slot.169
  %t2830 = icmp eq i64 %t2829, 0
  br i1 %t2830, label %intern1024, label %interned1025
intern1024:
  %t2831 = call i64 @rt_intern(ptr @.str.sym.168)
  store i64 %t2831, ptr @.sym.slot.169
  br label %interned1025
interned1025:
  %t2832 = phi i64 [ %t2829, %else1021 ], [ %t2831, %intern1024 ]
  %t2833 = call i64 @rt_eq_p(i64 %t2828, i64 %t2832)
  %t2834 = icmp ne i64 %t2833, 1
  br i1 %t2834, label %then1026, label %else1027
then1026:
  %t2835 = load i64, ptr @"emit.internal:rd-rational-body?"
  call void @rt_check_callable(i64 %t2835)
  %t2836 = and i64 %t2835, -8
  %t2837 = inttoptr i64 %t2836 to ptr
  %t2838 = load i64, ptr %t2837
  %t2839 = inttoptr i64 %t2838 to ptr
  %t2840 = call fastcc i64%t2839(i64 %t2835, i64 4, i64 %a0, i64 %t2716, i64 0, i64 %a1, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2841 = icmp ne i64 %t2840, 1
  br i1 %t2841, label %then1028, label %else1029
then1028:
  %t2842 = load i64, ptr @.sym.slot.165
  %t2843 = icmp eq i64 %t2842, 0
  br i1 %t2843, label %intern1030, label %interned1031
intern1030:
  %t2844 = call i64 @rt_intern(ptr @.str.sym.164)
  store i64 %t2844, ptr @.sym.slot.165
  br label %interned1031
interned1031:
  %t2845 = phi i64 [ %t2842, %then1028 ], [ %t2844, %intern1030 ]
  ret i64 %t2845
else1029:
  ret i64 %t2828
else1027:
  ret i64 %t2828
}

define fastcc i64 @"emit.internal:code:rd-number-start?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2849 = icmp eq i64 %argc, 1
  br i1 %t2849, label %argok1033, label %arityerr1032
arityerr1032:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.175)
  unreachable
argok1033:
  %t2850 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t2850)
  %t2851 = and i64 %t2850, -8
  %t2852 = inttoptr i64 %t2851 to ptr
  %t2853 = load i64, ptr %t2852
  %t2854 = inttoptr i64 %t2853 to ptr
  %t2855 = call fastcc i64%t2854(i64 %t2850, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2856 = icmp ne i64 %t2855, 1
  br i1 %t2856, label %then1034, label %else1035
then1034:
  ret i64 %t2855
else1035:
  %t2857 = call i64 @rt_char_to_integer(i64 %a0)
  %t2858 = or i64 %t2857, 344
  %t2859 = and i64 %t2858, 7
  %t2860 = icmp eq i64 %t2859, 0
  br i1 %t2860, label %fixfast1036, label %fixslow1037
fixfast1036:
  %t2861 = icmp eq i64 %t2857, 344
  %t2862 = select i1 %t2861, i64 257, i64 1
  br label %fixmerge1038
fixslow1037:
  %t2863 = call i64 @rt_num_eq(i64 %t2857, i64 344)
  br label %fixmerge1038
fixmerge1038:
  %t2864 = phi i64 [ %t2862, %fixfast1036 ], [ %t2863, %fixslow1037 ]
  %t2865 = icmp ne i64 %t2864, 1
  br i1 %t2865, label %then1039, label %else1040
then1039:
  ret i64 %t2864
else1040:
  %t2866 = or i64 %t2857, 360
  %t2867 = and i64 %t2866, 7
  %t2868 = icmp eq i64 %t2867, 0
  br i1 %t2868, label %fixfast1041, label %fixslow1042
fixfast1041:
  %t2869 = icmp eq i64 %t2857, 360
  %t2870 = select i1 %t2869, i64 257, i64 1
  br label %fixmerge1043
fixslow1042:
  %t2871 = call i64 @rt_num_eq(i64 %t2857, i64 360)
  br label %fixmerge1043
fixmerge1043:
  %t2872 = phi i64 [ %t2870, %fixfast1041 ], [ %t2871, %fixslow1042 ]
  %t2873 = icmp ne i64 %t2872, 1
  br i1 %t2873, label %then1044, label %else1045
then1044:
  ret i64 %t2872
else1045:
  %t2874 = or i64 %t2857, 368
  %t2875 = and i64 %t2874, 7
  %t2876 = icmp eq i64 %t2875, 0
  br i1 %t2876, label %fixfast1046, label %fixslow1047
fixfast1046:
  %t2877 = icmp eq i64 %t2857, 368
  %t2878 = select i1 %t2877, i64 257, i64 1
  br label %fixmerge1048
fixslow1047:
  %t2879 = call i64 @rt_num_eq(i64 %t2857, i64 368)
  br label %fixmerge1048
fixmerge1048:
  %t2880 = phi i64 [ %t2878, %fixfast1046 ], [ %t2879, %fixslow1047 ]
  ret i64 %t2880
}

define fastcc i64 @"emit.internal:code:rd-number-reason?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2884 = icmp eq i64 %argc, 1
  br i1 %t2884, label %argok1050, label %arityerr1049
arityerr1049:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.177)
  unreachable
argok1050:
  %t2885 = load i64, ptr @.sym.slot.165
  %t2886 = icmp eq i64 %t2885, 0
  br i1 %t2886, label %intern1051, label %interned1052
intern1051:
  %t2887 = call i64 @rt_intern(ptr @.str.sym.164)
  store i64 %t2887, ptr @.sym.slot.165
  br label %interned1052
interned1052:
  %t2888 = phi i64 [ %t2885, %argok1050 ], [ %t2887, %intern1051 ]
  %t2889 = call i64 @rt_eq_p(i64 %a0, i64 %t2888)
  %t2890 = icmp ne i64 %t2889, 1
  br i1 %t2890, label %then1053, label %else1054
then1053:
  ret i64 %t2889
else1054:
  %t2891 = load i64, ptr @.sym.slot.171
  %t2892 = icmp eq i64 %t2891, 0
  br i1 %t2892, label %intern1055, label %interned1056
intern1055:
  %t2893 = call i64 @rt_intern(ptr @.str.sym.170)
  store i64 %t2893, ptr @.sym.slot.171
  br label %interned1056
interned1056:
  %t2894 = phi i64 [ %t2891, %else1054 ], [ %t2893, %intern1055 ]
  %t2895 = call i64 @rt_eq_p(i64 %a0, i64 %t2894)
  ret i64 %t2895
}

define fastcc i64 @"emit.internal:code:rd-fold-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2899 = icmp eq i64 %argc, 1
  br i1 %t2899, label %argok1058, label %arityerr1057
arityerr1057:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.179)
  unreachable
argok1058:
  %t2900 = call i64 @rt_char_to_integer(i64 %a0)
  %t2901 = or i64 512, %t2900
  %t2902 = and i64 %t2901, 7
  %t2903 = icmp eq i64 %t2902, 0
  br i1 %t2903, label %fixfast1059, label %fixslow1060
fixfast1059:
  %t2904 = icmp slt i64 512, %t2900
  %t2905 = select i1 %t2904, i64 257, i64 1
  br label %fixmerge1061
fixslow1060:
  %t2906 = call i64 @rt_lt(i64 512, i64 %t2900)
  br label %fixmerge1061
fixmerge1061:
  %t2907 = phi i64 [ %t2905, %fixfast1059 ], [ %t2906, %fixslow1060 ]
  %t2908 = icmp ne i64 %t2907, 1
  br i1 %t2908, label %then1062, label %else1063
then1062:
  %t2909 = or i64 %t2900, 728
  %t2910 = and i64 %t2909, 7
  %t2911 = icmp eq i64 %t2910, 0
  br i1 %t2911, label %fixfast1065, label %fixslow1066
fixfast1065:
  %t2912 = icmp slt i64 %t2900, 728
  %t2913 = select i1 %t2912, i64 257, i64 1
  br label %fixmerge1067
fixslow1066:
  %t2914 = call i64 @rt_lt(i64 %t2900, i64 728)
  br label %fixmerge1067
fixmerge1067:
  %t2915 = phi i64 [ %t2913, %fixfast1065 ], [ %t2914, %fixslow1066 ]
  br label %merge1064
else1063:
  br label %merge1064
merge1064:
  %t2916 = phi i64 [ %t2915, %fixmerge1067 ], [ 1, %else1063 ]
  %t2917 = icmp ne i64 %t2916, 1
  br i1 %t2917, label %then1068, label %else1069
then1068:
  %t2918 = or i64 %t2900, 256
  %t2919 = and i64 %t2918, 7
  %t2920 = icmp eq i64 %t2919, 0
  br i1 %t2920, label %fixfast1070, label %fixslow1071
fixfast1070:
  %t2921 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2900, i64 256)
  %t2922 = extractvalue {i64, i1} %t2921, 0
  %t2923 = extractvalue {i64, i1} %t2921, 1
  br i1 %t2923, label %fixslow1071, label %fixmerge1072
fixslow1071:
  %t2924 = call i64 @rt_add(i64 %t2900, i64 256)
  br label %fixmerge1072
fixmerge1072:
  %t2925 = phi i64 [ %t2922, %fixfast1070 ], [ %t2924, %fixslow1071 ]
  %t2926 = call i64 @rt_integer_to_char(i64 %t2925)
  ret i64 %t2926
else1069:
  ret i64 %a0
}

define fastcc i64 @"emit.internal:code_1017"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2930 = icmp eq i64 %argc, 2
  br i1 %t2930, label %argok1074, label %arityerr1073
arityerr1073:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.181)
  unreachable
argok1074:
  %t2931 = and i64 %self, -8
  %t2932 = inttoptr i64 %t2931 to ptr
  %t2933 = getelementptr i64, ptr %t2932, i64 1
  %t2934 = load i64, ptr %t2933
  %t2935 = or i64 %a0, %t2934
  %t2936 = and i64 %t2935, 7
  %t2937 = icmp eq i64 %t2936, 0
  br i1 %t2937, label %fixfast1075, label %fixslow1076
fixfast1075:
  %t2938 = icmp eq i64 %a0, %t2934
  %t2939 = select i1 %t2938, i64 257, i64 1
  br label %fixmerge1077
fixslow1076:
  %t2940 = call i64 @rt_num_eq(i64 %a0, i64 %t2934)
  br label %fixmerge1077
fixmerge1077:
  %t2941 = phi i64 [ %t2939, %fixfast1075 ], [ %t2940, %fixslow1076 ]
  %t2942 = icmp ne i64 %t2941, 1
  br i1 %t2942, label %then1078, label %else1079
then1078:
  %t2943 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t2943)
  %t2944 = and i64 %t2943, -8
  %t2945 = inttoptr i64 %t2944 to ptr
  %t2946 = load i64, ptr %t2945
  %t2947 = inttoptr i64 %t2946 to ptr
  %t2948 = call fastcc i64%t2947(i64 %t2943, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2949 = call i64 @rt_list_to_string(i64 %t2948)
  ret i64 %t2949
else1079:
  %t2950 = or i64 %a0, 8
  %t2951 = and i64 %t2950, 7
  %t2952 = icmp eq i64 %t2951, 0
  br i1 %t2952, label %fixfast1080, label %fixslow1081
fixfast1080:
  %t2953 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t2954 = extractvalue {i64, i1} %t2953, 0
  %t2955 = extractvalue {i64, i1} %t2953, 1
  br i1 %t2955, label %fixslow1081, label %fixmerge1082
fixslow1081:
  %t2956 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1082
fixmerge1082:
  %t2957 = phi i64 [ %t2954, %fixfast1080 ], [ %t2956, %fixslow1081 ]
  %t2958 = and i64 %self, -8
  %t2959 = inttoptr i64 %t2958 to ptr
  %t2960 = getelementptr i64, ptr %t2959, i64 3
  %t2961 = load i64, ptr %t2960
  %t2962 = call i64 @rt_string_ref(i64 %t2961, i64 %a0)
  %t2963 = load i64, ptr @"emit.internal:rd-fold-char"
  call void @rt_check_callable(i64 %t2963)
  %t2964 = and i64 %t2963, -8
  %t2965 = inttoptr i64 %t2964 to ptr
  %t2966 = load i64, ptr %t2965
  %t2967 = inttoptr i64 %t2966 to ptr
  %t2968 = call fastcc i64%t2967(i64 %t2963, i64 1, i64 %t2962, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2969 = call i64 @rt_cons(i64 %t2968, i64 %a1)
  %t2970 = musttail call fastcc i64 @"emit.internal:code_1017"(i64 %self, i64 2, i64 %t2957, i64 %t2969, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2970
}

define fastcc i64 @"emit.internal:code:rd-fold-token"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2971 = icmp eq i64 %argc, 1
  br i1 %t2971, label %argok1084, label %arityerr1083
arityerr1083:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.183)
  unreachable
argok1084:
  %t2972 = call i64 @rt_string_length(i64 %a0)
  %t2973 = call ptr @rt_alloc_words(i64 4)
  %t2974 = ptrtoint ptr %t2973 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1017" to i64), ptr %t2973
  %t2975 = or i64 %t2974, 4
  %t2976 = getelementptr i64, ptr %t2973, i64 1
  store i64 %t2972, ptr %t2976
  %t2977 = getelementptr i64, ptr %t2973, i64 2
  store i64 %t2975, ptr %t2977
  %t2978 = getelementptr i64, ptr %t2973, i64 3
  store i64 %a0, ptr %t2978
  %t2979 = musttail call fastcc i64 @"emit.internal:code_1017"(i64 %t2975, i64 2, i64 0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2979
}

define fastcc i64 @"emit.internal:code:rd-atom"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2983 = icmp eq i64 %argc, 4
  br i1 %t2983, label %argok1086, label %arityerr1085
arityerr1085:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.185)
  unreachable
argok1086:
  %t2984 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t2984)
  %t2985 = and i64 %t2984, -8
  %t2986 = inttoptr i64 %t2985 to ptr
  %t2987 = load i64, ptr %t2986
  %t2988 = inttoptr i64 %t2987 to ptr
  %t2989 = call fastcc i64%t2988(i64 %t2984, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2990 = or i64 %a2, %t2989
  %t2991 = and i64 %t2990, 7
  %t2992 = icmp eq i64 %t2991, 0
  br i1 %t2992, label %fixfast1087, label %fixslow1088
fixfast1087:
  %t2993 = icmp eq i64 %a2, %t2989
  %t2994 = select i1 %t2993, i64 257, i64 1
  br label %fixmerge1089
fixslow1088:
  %t2995 = call i64 @rt_num_eq(i64 %a2, i64 %t2989)
  br label %fixmerge1089
fixmerge1089:
  %t2996 = phi i64 [ %t2994, %fixfast1087 ], [ %t2995, %fixslow1088 ]
  %t2997 = icmp ne i64 %t2996, 1
  br i1 %t2997, label %then1090, label %else1091
then1090:
  %t2998 = load i64, ptr @.sym.slot.187
  %t2999 = icmp eq i64 %t2998, 0
  br i1 %t2999, label %intern1092, label %interned1093
intern1092:
  %t3000 = call i64 @rt_intern(ptr @.str.sym.186)
  store i64 %t3000, ptr @.sym.slot.187
  br label %interned1093
interned1093:
  %t3001 = phi i64 [ %t2998, %then1090 ], [ %t3000, %intern1092 ]
  %t3002 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3002)
  %t3003 = and i64 %t3002, -8
  %t3004 = inttoptr i64 %t3003 to ptr
  %t3005 = load i64, ptr %t3004
  %t3006 = inttoptr i64 %t3005 to ptr
  %t3007 = musttail call fastcc i64 %t3006(i64 %t3002, i64 2, i64 %t3001, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3007
else1091:
  %t3008 = call i64 @rt_substring(i64 %a0, i64 %a2, i64 %t2989)
  %t3009 = load i64, ptr @"emit.internal:rd-number"
  call void @rt_check_callable(i64 %t3009)
  %t3010 = and i64 %t3009, -8
  %t3011 = inttoptr i64 %t3010 to ptr
  %t3012 = load i64, ptr %t3011
  %t3013 = inttoptr i64 %t3012 to ptr
  %t3014 = call fastcc i64%t3013(i64 %t3009, i64 2, i64 %t3008, i64 80, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3015 = load i64, ptr @.sym.slot.169
  %t3016 = icmp eq i64 %t3015, 0
  br i1 %t3016, label %intern1094, label %interned1095
intern1094:
  %t3017 = call i64 @rt_intern(ptr @.str.sym.168)
  store i64 %t3017, ptr @.sym.slot.169
  br label %interned1095
interned1095:
  %t3018 = phi i64 [ %t3015, %else1091 ], [ %t3017, %intern1094 ]
  %t3019 = call i64 @rt_eq_p(i64 %t3014, i64 %t3018)
  %t3020 = icmp ne i64 %t3019, 1
  br i1 %t3020, label %then1096, label %else1097
then1096:
  %t3021 = load i64, ptr @"emit.internal:rd-fold?"
  call void @rt_check_callable(i64 %t3021)
  %t3022 = and i64 %t3021, -8
  %t3023 = inttoptr i64 %t3022 to ptr
  %t3024 = load i64, ptr %t3023
  %t3025 = inttoptr i64 %t3024 to ptr
  %t3026 = call fastcc i64%t3025(i64 %t3021, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3027 = icmp ne i64 %t3026, 1
  br i1 %t3027, label %then1098, label %else1099
then1098:
  %t3028 = load i64, ptr @"emit.internal:rd-fold-token"
  call void @rt_check_callable(i64 %t3028)
  %t3029 = and i64 %t3028, -8
  %t3030 = inttoptr i64 %t3029 to ptr
  %t3031 = load i64, ptr %t3030
  %t3032 = inttoptr i64 %t3031 to ptr
  %t3033 = call fastcc i64%t3032(i64 %t3028, i64 1, i64 %t3008, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1100
else1099:
  br label %merge1100
merge1100:
  %t3034 = phi i64 [ %t3033, %then1098 ], [ %t3008, %else1099 ]
  %t3035 = call i64 @rt_string_to_symbol(i64 %t3034)
  %t3036 = call i64 @rt_cons(i64 %t3035, i64 %t2989)
  ret i64 %t3036
else1097:
  %t3037 = load i64, ptr @"emit.internal:rd-number-reason?"
  call void @rt_check_callable(i64 %t3037)
  %t3038 = and i64 %t3037, -8
  %t3039 = inttoptr i64 %t3038 to ptr
  %t3040 = load i64, ptr %t3039
  %t3041 = inttoptr i64 %t3040 to ptr
  %t3042 = call fastcc i64%t3041(i64 %t3037, i64 1, i64 %t3014, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3043 = icmp ne i64 %t3042, 1
  br i1 %t3043, label %then1101, label %else1102
then1101:
  %t3044 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3044)
  %t3045 = and i64 %t3044, -8
  %t3046 = inttoptr i64 %t3045 to ptr
  %t3047 = load i64, ptr %t3046
  %t3048 = inttoptr i64 %t3047 to ptr
  %t3049 = musttail call fastcc i64 %t3048(i64 %t3044, i64 2, i64 %t3014, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3049
else1102:
  %t3050 = call i64 @rt_cons(i64 %t3014, i64 %t2989)
  ret i64 %t3050
}

define fastcc i64 @"emit.internal:code:rd-token-at"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3054 = icmp eq i64 %argc, 3
  br i1 %t3054, label %argok1104, label %arityerr1103
arityerr1103:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.189)
  unreachable
argok1104:
  %t3055 = or i64 0, %a2
  %t3056 = and i64 %t3055, 7
  %t3057 = icmp eq i64 %t3056, 0
  br i1 %t3057, label %fixfast1105, label %fixslow1106
fixfast1105:
  %t3058 = icmp slt i64 0, %a2
  %t3059 = select i1 %t3058, i64 257, i64 1
  br label %fixmerge1107
fixslow1106:
  %t3060 = call i64 @rt_lt(i64 0, i64 %a2)
  br label %fixmerge1107
fixmerge1107:
  %t3061 = phi i64 [ %t3059, %fixfast1105 ], [ %t3060, %fixslow1106 ]
  %t3062 = icmp ne i64 %t3061, 1
  br i1 %t3062, label %then1108, label %else1109
then1108:
  br label %merge1110
else1109:
  %t3063 = or i64 0, %a2
  %t3064 = and i64 %t3063, 7
  %t3065 = icmp eq i64 %t3064, 0
  br i1 %t3065, label %fixfast1111, label %fixslow1112
fixfast1111:
  %t3066 = icmp eq i64 0, %a2
  %t3067 = select i1 %t3066, i64 257, i64 1
  br label %fixmerge1113
fixslow1112:
  %t3068 = call i64 @rt_num_eq(i64 0, i64 %a2)
  br label %fixmerge1113
fixmerge1113:
  %t3069 = phi i64 [ %t3067, %fixfast1111 ], [ %t3068, %fixslow1112 ]
  br label %merge1110
merge1110:
  %t3070 = phi i64 [ 257, %then1108 ], [ %t3069, %fixmerge1113 ]
  %t3071 = icmp ne i64 %t3070, 1
  br i1 %t3071, label %then1114, label %else1115
then1114:
  %t3072 = or i64 %a2, %a1
  %t3073 = and i64 %t3072, 7
  %t3074 = icmp eq i64 %t3073, 0
  br i1 %t3074, label %fixfast1117, label %fixslow1118
fixfast1117:
  %t3075 = icmp slt i64 %a2, %a1
  %t3076 = select i1 %t3075, i64 257, i64 1
  br label %fixmerge1119
fixslow1118:
  %t3077 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1119
fixmerge1119:
  %t3078 = phi i64 [ %t3076, %fixfast1117 ], [ %t3077, %fixslow1118 ]
  br label %merge1116
else1115:
  br label %merge1116
merge1116:
  %t3079 = phi i64 [ %t3078, %fixmerge1119 ], [ 1, %else1115 ]
  %t3080 = icmp ne i64 %t3079, 1
  br i1 %t3080, label %then1120, label %else1121
then1120:
  %t3081 = or i64 %a2, 8
  %t3082 = and i64 %t3081, 7
  %t3083 = icmp eq i64 %t3082, 0
  br i1 %t3083, label %fixfast1122, label %fixslow1123
fixfast1122:
  %t3084 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3085 = extractvalue {i64, i1} %t3084, 0
  %t3086 = extractvalue {i64, i1} %t3084, 1
  br i1 %t3086, label %fixslow1123, label %fixmerge1124
fixslow1123:
  %t3087 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1124
fixmerge1124:
  %t3088 = phi i64 [ %t3085, %fixfast1122 ], [ %t3087, %fixslow1123 ]
  %t3089 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t3089)
  %t3090 = and i64 %t3089, -8
  %t3091 = inttoptr i64 %t3090 to ptr
  %t3092 = load i64, ptr %t3091
  %t3093 = inttoptr i64 %t3092 to ptr
  %t3094 = call fastcc i64%t3093(i64 %t3089, i64 3, i64 %a0, i64 %a1, i64 %t3088, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3095 = call i64 @rt_substring(i64 %a0, i64 %a2, i64 %t3094)
  ret i64 %t3095
else1121:
  %t3096 = ptrtoint ptr @.str.obj.191 to i64
  %t3097 = or i64 %t3096, 7
  ret i64 %t3097
}

define fastcc i64 @"emit.internal:code:rd-hex-digit"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3101 = icmp eq i64 %argc, 1
  br i1 %t3101, label %argok1126, label %arityerr1125
arityerr1125:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.193)
  unreachable
argok1126:
  %t3102 = call i64 @rt_char_to_integer(i64 %a0)
  %t3103 = or i64 376, %t3102
  %t3104 = and i64 %t3103, 7
  %t3105 = icmp eq i64 %t3104, 0
  br i1 %t3105, label %fixfast1127, label %fixslow1128
fixfast1127:
  %t3106 = icmp slt i64 376, %t3102
  %t3107 = select i1 %t3106, i64 257, i64 1
  br label %fixmerge1129
fixslow1128:
  %t3108 = call i64 @rt_lt(i64 376, i64 %t3102)
  br label %fixmerge1129
fixmerge1129:
  %t3109 = phi i64 [ %t3107, %fixfast1127 ], [ %t3108, %fixslow1128 ]
  %t3110 = icmp ne i64 %t3109, 1
  br i1 %t3110, label %then1130, label %else1131
then1130:
  %t3111 = or i64 %t3102, 464
  %t3112 = and i64 %t3111, 7
  %t3113 = icmp eq i64 %t3112, 0
  br i1 %t3113, label %fixfast1133, label %fixslow1134
fixfast1133:
  %t3114 = icmp slt i64 %t3102, 464
  %t3115 = select i1 %t3114, i64 257, i64 1
  br label %fixmerge1135
fixslow1134:
  %t3116 = call i64 @rt_lt(i64 %t3102, i64 464)
  br label %fixmerge1135
fixmerge1135:
  %t3117 = phi i64 [ %t3115, %fixfast1133 ], [ %t3116, %fixslow1134 ]
  br label %merge1132
else1131:
  br label %merge1132
merge1132:
  %t3118 = phi i64 [ %t3117, %fixmerge1135 ], [ 1, %else1131 ]
  %t3119 = icmp ne i64 %t3118, 1
  br i1 %t3119, label %then1136, label %else1137
then1136:
  %t3120 = or i64 %t3102, 384
  %t3121 = and i64 %t3120, 7
  %t3122 = icmp eq i64 %t3121, 0
  br i1 %t3122, label %fixfast1138, label %fixslow1139
fixfast1138:
  %t3123 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3102, i64 384)
  %t3124 = extractvalue {i64, i1} %t3123, 0
  %t3125 = extractvalue {i64, i1} %t3123, 1
  br i1 %t3125, label %fixslow1139, label %fixmerge1140
fixslow1139:
  %t3126 = call i64 @rt_sub(i64 %t3102, i64 384)
  br label %fixmerge1140
fixmerge1140:
  %t3127 = phi i64 [ %t3124, %fixfast1138 ], [ %t3126, %fixslow1139 ]
  ret i64 %t3127
else1137:
  %t3128 = or i64 768, %t3102
  %t3129 = and i64 %t3128, 7
  %t3130 = icmp eq i64 %t3129, 0
  br i1 %t3130, label %fixfast1141, label %fixslow1142
fixfast1141:
  %t3131 = icmp slt i64 768, %t3102
  %t3132 = select i1 %t3131, i64 257, i64 1
  br label %fixmerge1143
fixslow1142:
  %t3133 = call i64 @rt_lt(i64 768, i64 %t3102)
  br label %fixmerge1143
fixmerge1143:
  %t3134 = phi i64 [ %t3132, %fixfast1141 ], [ %t3133, %fixslow1142 ]
  %t3135 = icmp ne i64 %t3134, 1
  br i1 %t3135, label %then1144, label %else1145
then1144:
  %t3136 = or i64 %t3102, 824
  %t3137 = and i64 %t3136, 7
  %t3138 = icmp eq i64 %t3137, 0
  br i1 %t3138, label %fixfast1147, label %fixslow1148
fixfast1147:
  %t3139 = icmp slt i64 %t3102, 824
  %t3140 = select i1 %t3139, i64 257, i64 1
  br label %fixmerge1149
fixslow1148:
  %t3141 = call i64 @rt_lt(i64 %t3102, i64 824)
  br label %fixmerge1149
fixmerge1149:
  %t3142 = phi i64 [ %t3140, %fixfast1147 ], [ %t3141, %fixslow1148 ]
  br label %merge1146
else1145:
  br label %merge1146
merge1146:
  %t3143 = phi i64 [ %t3142, %fixmerge1149 ], [ 1, %else1145 ]
  %t3144 = icmp ne i64 %t3143, 1
  br i1 %t3144, label %then1150, label %else1151
then1150:
  %t3145 = or i64 %t3102, 696
  %t3146 = and i64 %t3145, 7
  %t3147 = icmp eq i64 %t3146, 0
  br i1 %t3147, label %fixfast1152, label %fixslow1153
fixfast1152:
  %t3148 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3102, i64 696)
  %t3149 = extractvalue {i64, i1} %t3148, 0
  %t3150 = extractvalue {i64, i1} %t3148, 1
  br i1 %t3150, label %fixslow1153, label %fixmerge1154
fixslow1153:
  %t3151 = call i64 @rt_sub(i64 %t3102, i64 696)
  br label %fixmerge1154
fixmerge1154:
  %t3152 = phi i64 [ %t3149, %fixfast1152 ], [ %t3151, %fixslow1153 ]
  ret i64 %t3152
else1151:
  %t3153 = or i64 512, %t3102
  %t3154 = and i64 %t3153, 7
  %t3155 = icmp eq i64 %t3154, 0
  br i1 %t3155, label %fixfast1155, label %fixslow1156
fixfast1155:
  %t3156 = icmp slt i64 512, %t3102
  %t3157 = select i1 %t3156, i64 257, i64 1
  br label %fixmerge1157
fixslow1156:
  %t3158 = call i64 @rt_lt(i64 512, i64 %t3102)
  br label %fixmerge1157
fixmerge1157:
  %t3159 = phi i64 [ %t3157, %fixfast1155 ], [ %t3158, %fixslow1156 ]
  %t3160 = icmp ne i64 %t3159, 1
  br i1 %t3160, label %then1158, label %else1159
then1158:
  %t3161 = or i64 %t3102, 568
  %t3162 = and i64 %t3161, 7
  %t3163 = icmp eq i64 %t3162, 0
  br i1 %t3163, label %fixfast1161, label %fixslow1162
fixfast1161:
  %t3164 = icmp slt i64 %t3102, 568
  %t3165 = select i1 %t3164, i64 257, i64 1
  br label %fixmerge1163
fixslow1162:
  %t3166 = call i64 @rt_lt(i64 %t3102, i64 568)
  br label %fixmerge1163
fixmerge1163:
  %t3167 = phi i64 [ %t3165, %fixfast1161 ], [ %t3166, %fixslow1162 ]
  br label %merge1160
else1159:
  br label %merge1160
merge1160:
  %t3168 = phi i64 [ %t3167, %fixmerge1163 ], [ 1, %else1159 ]
  %t3169 = icmp ne i64 %t3168, 1
  br i1 %t3169, label %then1164, label %else1165
then1164:
  %t3170 = or i64 %t3102, 440
  %t3171 = and i64 %t3170, 7
  %t3172 = icmp eq i64 %t3171, 0
  br i1 %t3172, label %fixfast1166, label %fixslow1167
fixfast1166:
  %t3173 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3102, i64 440)
  %t3174 = extractvalue {i64, i1} %t3173, 0
  %t3175 = extractvalue {i64, i1} %t3173, 1
  br i1 %t3175, label %fixslow1167, label %fixmerge1168
fixslow1167:
  %t3176 = call i64 @rt_sub(i64 %t3102, i64 440)
  br label %fixmerge1168
fixmerge1168:
  %t3177 = phi i64 [ %t3174, %fixfast1166 ], [ %t3176, %fixslow1167 ]
  ret i64 %t3177
else1165:
  ret i64 0
}

define fastcc i64 @"emit.internal:code:rd-hex-digit?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3181 = icmp eq i64 %argc, 1
  br i1 %t3181, label %argok1170, label %arityerr1169
arityerr1169:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.195)
  unreachable
argok1170:
  %t3182 = call i64 @rt_char_to_integer(i64 %a0)
  %t3183 = or i64 376, %t3182
  %t3184 = and i64 %t3183, 7
  %t3185 = icmp eq i64 %t3184, 0
  br i1 %t3185, label %fixfast1171, label %fixslow1172
fixfast1171:
  %t3186 = icmp slt i64 376, %t3182
  %t3187 = select i1 %t3186, i64 257, i64 1
  br label %fixmerge1173
fixslow1172:
  %t3188 = call i64 @rt_lt(i64 376, i64 %t3182)
  br label %fixmerge1173
fixmerge1173:
  %t3189 = phi i64 [ %t3187, %fixfast1171 ], [ %t3188, %fixslow1172 ]
  %t3190 = icmp ne i64 %t3189, 1
  br i1 %t3190, label %then1174, label %else1175
then1174:
  %t3191 = or i64 %t3182, 464
  %t3192 = and i64 %t3191, 7
  %t3193 = icmp eq i64 %t3192, 0
  br i1 %t3193, label %fixfast1177, label %fixslow1178
fixfast1177:
  %t3194 = icmp slt i64 %t3182, 464
  %t3195 = select i1 %t3194, i64 257, i64 1
  br label %fixmerge1179
fixslow1178:
  %t3196 = call i64 @rt_lt(i64 %t3182, i64 464)
  br label %fixmerge1179
fixmerge1179:
  %t3197 = phi i64 [ %t3195, %fixfast1177 ], [ %t3196, %fixslow1178 ]
  br label %merge1176
else1175:
  br label %merge1176
merge1176:
  %t3198 = phi i64 [ %t3197, %fixmerge1179 ], [ 1, %else1175 ]
  %t3199 = icmp ne i64 %t3198, 1
  br i1 %t3199, label %then1180, label %else1181
then1180:
  ret i64 257
else1181:
  %t3200 = or i64 768, %t3182
  %t3201 = and i64 %t3200, 7
  %t3202 = icmp eq i64 %t3201, 0
  br i1 %t3202, label %fixfast1182, label %fixslow1183
fixfast1182:
  %t3203 = icmp slt i64 768, %t3182
  %t3204 = select i1 %t3203, i64 257, i64 1
  br label %fixmerge1184
fixslow1183:
  %t3205 = call i64 @rt_lt(i64 768, i64 %t3182)
  br label %fixmerge1184
fixmerge1184:
  %t3206 = phi i64 [ %t3204, %fixfast1182 ], [ %t3205, %fixslow1183 ]
  %t3207 = icmp ne i64 %t3206, 1
  br i1 %t3207, label %then1185, label %else1186
then1185:
  %t3208 = or i64 %t3182, 824
  %t3209 = and i64 %t3208, 7
  %t3210 = icmp eq i64 %t3209, 0
  br i1 %t3210, label %fixfast1188, label %fixslow1189
fixfast1188:
  %t3211 = icmp slt i64 %t3182, 824
  %t3212 = select i1 %t3211, i64 257, i64 1
  br label %fixmerge1190
fixslow1189:
  %t3213 = call i64 @rt_lt(i64 %t3182, i64 824)
  br label %fixmerge1190
fixmerge1190:
  %t3214 = phi i64 [ %t3212, %fixfast1188 ], [ %t3213, %fixslow1189 ]
  br label %merge1187
else1186:
  br label %merge1187
merge1187:
  %t3215 = phi i64 [ %t3214, %fixmerge1190 ], [ 1, %else1186 ]
  %t3216 = icmp ne i64 %t3215, 1
  br i1 %t3216, label %then1191, label %else1192
then1191:
  ret i64 257
else1192:
  %t3217 = or i64 512, %t3182
  %t3218 = and i64 %t3217, 7
  %t3219 = icmp eq i64 %t3218, 0
  br i1 %t3219, label %fixfast1193, label %fixslow1194
fixfast1193:
  %t3220 = icmp slt i64 512, %t3182
  %t3221 = select i1 %t3220, i64 257, i64 1
  br label %fixmerge1195
fixslow1194:
  %t3222 = call i64 @rt_lt(i64 512, i64 %t3182)
  br label %fixmerge1195
fixmerge1195:
  %t3223 = phi i64 [ %t3221, %fixfast1193 ], [ %t3222, %fixslow1194 ]
  %t3224 = icmp ne i64 %t3223, 1
  br i1 %t3224, label %then1196, label %else1197
then1196:
  %t3225 = or i64 %t3182, 568
  %t3226 = and i64 %t3225, 7
  %t3227 = icmp eq i64 %t3226, 0
  br i1 %t3227, label %fixfast1199, label %fixslow1200
fixfast1199:
  %t3228 = icmp slt i64 %t3182, 568
  %t3229 = select i1 %t3228, i64 257, i64 1
  br label %fixmerge1201
fixslow1200:
  %t3230 = call i64 @rt_lt(i64 %t3182, i64 568)
  br label %fixmerge1201
fixmerge1201:
  %t3231 = phi i64 [ %t3229, %fixfast1199 ], [ %t3230, %fixslow1200 ]
  br label %merge1198
else1197:
  br label %merge1198
merge1198:
  %t3232 = phi i64 [ %t3231, %fixmerge1201 ], [ 1, %else1197 ]
  %t3233 = icmp ne i64 %t3232, 1
  br i1 %t3233, label %then1202, label %else1203
then1202:
  ret i64 257
else1203:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-hex"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3237 = icmp eq i64 %argc, 4
  br i1 %t3237, label %argok1205, label %arityerr1204
arityerr1204:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.197)
  unreachable
argok1205:
  %t3238 = or i64 %a2, %a1
  %t3239 = and i64 %t3238, 7
  %t3240 = icmp eq i64 %t3239, 0
  br i1 %t3240, label %fixfast1206, label %fixslow1207
fixfast1206:
  %t3241 = icmp slt i64 %a2, %a1
  %t3242 = select i1 %t3241, i64 257, i64 1
  br label %fixmerge1208
fixslow1207:
  %t3243 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1208
fixmerge1208:
  %t3244 = phi i64 [ %t3242, %fixfast1206 ], [ %t3243, %fixslow1207 ]
  %t3245 = icmp ne i64 %t3244, 1
  br i1 %t3245, label %then1209, label %else1210
then1209:
  %t3246 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t3247 = call i64 @rt_char_to_integer(i64 %t3246)
  %t3248 = or i64 %t3247, 472
  %t3249 = and i64 %t3248, 7
  %t3250 = icmp eq i64 %t3249, 0
  br i1 %t3250, label %fixfast1211, label %fixslow1212
fixfast1211:
  %t3251 = icmp eq i64 %t3247, 472
  %t3252 = select i1 %t3251, i64 257, i64 1
  br label %fixmerge1213
fixslow1212:
  %t3253 = call i64 @rt_num_eq(i64 %t3247, i64 472)
  br label %fixmerge1213
fixmerge1213:
  %t3254 = phi i64 [ %t3252, %fixfast1211 ], [ %t3253, %fixslow1212 ]
  %t3255 = icmp ne i64 %t3254, 1
  br i1 %t3255, label %then1214, label %else1215
then1214:
  %t3256 = or i64 %a2, 8
  %t3257 = and i64 %t3256, 7
  %t3258 = icmp eq i64 %t3257, 0
  br i1 %t3258, label %fixfast1216, label %fixslow1217
fixfast1216:
  %t3259 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3260 = extractvalue {i64, i1} %t3259, 0
  %t3261 = extractvalue {i64, i1} %t3259, 1
  br i1 %t3261, label %fixslow1217, label %fixmerge1218
fixslow1217:
  %t3262 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1218
fixmerge1218:
  %t3263 = phi i64 [ %t3260, %fixfast1216 ], [ %t3262, %fixslow1217 ]
  %t3264 = call i64 @rt_cons(i64 %a3, i64 %t3263)
  ret i64 %t3264
else1215:
  %t3265 = or i64 %a2, 8
  %t3266 = and i64 %t3265, 7
  %t3267 = icmp eq i64 %t3266, 0
  br i1 %t3267, label %fixfast1219, label %fixslow1220
fixfast1219:
  %t3268 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3269 = extractvalue {i64, i1} %t3268, 0
  %t3270 = extractvalue {i64, i1} %t3268, 1
  br i1 %t3270, label %fixslow1220, label %fixmerge1221
fixslow1220:
  %t3271 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1221
fixmerge1221:
  %t3272 = phi i64 [ %t3269, %fixfast1219 ], [ %t3271, %fixslow1220 ]
  %t3273 = or i64 %a3, 128
  %t3274 = and i64 %t3273, 7
  %t3275 = icmp eq i64 %t3274, 0
  br i1 %t3275, label %fixfast1222, label %fixslow1223
fixfast1222:
  %t3276 = ashr i64 %a3, 3
  %t3277 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t3276, i64 128)
  %t3278 = extractvalue {i64, i1} %t3277, 0
  %t3279 = extractvalue {i64, i1} %t3277, 1
  br i1 %t3279, label %fixslow1223, label %fixmerge1224
fixslow1223:
  %t3280 = call i64 @rt_mul(i64 %a3, i64 128)
  br label %fixmerge1224
fixmerge1224:
  %t3281 = phi i64 [ %t3278, %fixfast1222 ], [ %t3280, %fixslow1223 ]
  %t3282 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t3283 = load i64, ptr @"emit.internal:rd-hex-digit"
  call void @rt_check_callable(i64 %t3283)
  %t3284 = and i64 %t3283, -8
  %t3285 = inttoptr i64 %t3284 to ptr
  %t3286 = load i64, ptr %t3285
  %t3287 = inttoptr i64 %t3286 to ptr
  %t3288 = call fastcc i64%t3287(i64 %t3283, i64 1, i64 %t3282, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3289 = or i64 %t3281, %t3288
  %t3290 = and i64 %t3289, 7
  %t3291 = icmp eq i64 %t3290, 0
  br i1 %t3291, label %fixfast1225, label %fixslow1226
fixfast1225:
  %t3292 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3281, i64 %t3288)
  %t3293 = extractvalue {i64, i1} %t3292, 0
  %t3294 = extractvalue {i64, i1} %t3292, 1
  br i1 %t3294, label %fixslow1226, label %fixmerge1227
fixslow1226:
  %t3295 = call i64 @rt_add(i64 %t3281, i64 %t3288)
  br label %fixmerge1227
fixmerge1227:
  %t3296 = phi i64 [ %t3293, %fixfast1225 ], [ %t3295, %fixslow1226 ]
  %t3297 = load i64, ptr @"emit.internal:rd-hex"
  call void @rt_check_callable(i64 %t3297)
  %t3298 = and i64 %t3297, -8
  %t3299 = inttoptr i64 %t3298 to ptr
  %t3300 = load i64, ptr %t3299
  %t3301 = inttoptr i64 %t3300 to ptr
  %t3302 = musttail call fastcc i64 %t3301(i64 %t3297, i64 4, i64 %a0, i64 %a1, i64 %t3272, i64 %t3296, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3302
else1210:
  %t3303 = call i64 @rt_cons(i64 %a3, i64 %a2)
  ret i64 %t3303
}

define fastcc i64 @"emit.internal:code:rd-str-esc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3307 = icmp eq i64 %argc, 1
  br i1 %t3307, label %argok1229, label %arityerr1228
arityerr1228:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.199)
  unreachable
argok1229:
  %t3308 = call i64 @rt_char_to_integer(i64 %a0)
  %t3309 = or i64 %t3308, 776
  %t3310 = and i64 %t3309, 7
  %t3311 = icmp eq i64 %t3310, 0
  br i1 %t3311, label %fixfast1230, label %fixslow1231
fixfast1230:
  %t3312 = icmp eq i64 %t3308, 776
  %t3313 = select i1 %t3312, i64 257, i64 1
  br label %fixmerge1232
fixslow1231:
  %t3314 = call i64 @rt_num_eq(i64 %t3308, i64 776)
  br label %fixmerge1232
fixmerge1232:
  %t3315 = phi i64 [ %t3313, %fixfast1230 ], [ %t3314, %fixslow1231 ]
  %t3316 = icmp ne i64 %t3315, 1
  br i1 %t3316, label %then1233, label %else1234
then1233:
  %t3317 = call i64 @rt_integer_to_char(i64 56)
  ret i64 %t3317
else1234:
  %t3318 = or i64 %t3308, 784
  %t3319 = and i64 %t3318, 7
  %t3320 = icmp eq i64 %t3319, 0
  br i1 %t3320, label %fixfast1235, label %fixslow1236
fixfast1235:
  %t3321 = icmp eq i64 %t3308, 784
  %t3322 = select i1 %t3321, i64 257, i64 1
  br label %fixmerge1237
fixslow1236:
  %t3323 = call i64 @rt_num_eq(i64 %t3308, i64 784)
  br label %fixmerge1237
fixmerge1237:
  %t3324 = phi i64 [ %t3322, %fixfast1235 ], [ %t3323, %fixslow1236 ]
  %t3325 = icmp ne i64 %t3324, 1
  br i1 %t3325, label %then1238, label %else1239
then1238:
  %t3326 = call i64 @rt_integer_to_char(i64 64)
  ret i64 %t3326
else1239:
  %t3327 = or i64 %t3308, 880
  %t3328 = and i64 %t3327, 7
  %t3329 = icmp eq i64 %t3328, 0
  br i1 %t3329, label %fixfast1240, label %fixslow1241
fixfast1240:
  %t3330 = icmp eq i64 %t3308, 880
  %t3331 = select i1 %t3330, i64 257, i64 1
  br label %fixmerge1242
fixslow1241:
  %t3332 = call i64 @rt_num_eq(i64 %t3308, i64 880)
  br label %fixmerge1242
fixmerge1242:
  %t3333 = phi i64 [ %t3331, %fixfast1240 ], [ %t3332, %fixslow1241 ]
  %t3334 = icmp ne i64 %t3333, 1
  br i1 %t3334, label %then1243, label %else1244
then1243:
  %t3335 = call i64 @rt_integer_to_char(i64 80)
  ret i64 %t3335
else1244:
  %t3336 = or i64 %t3308, 928
  %t3337 = and i64 %t3336, 7
  %t3338 = icmp eq i64 %t3337, 0
  br i1 %t3338, label %fixfast1245, label %fixslow1246
fixfast1245:
  %t3339 = icmp eq i64 %t3308, 928
  %t3340 = select i1 %t3339, i64 257, i64 1
  br label %fixmerge1247
fixslow1246:
  %t3341 = call i64 @rt_num_eq(i64 %t3308, i64 928)
  br label %fixmerge1247
fixmerge1247:
  %t3342 = phi i64 [ %t3340, %fixfast1245 ], [ %t3341, %fixslow1246 ]
  %t3343 = icmp ne i64 %t3342, 1
  br i1 %t3343, label %then1248, label %else1249
then1248:
  %t3344 = call i64 @rt_integer_to_char(i64 72)
  ret i64 %t3344
else1249:
  %t3345 = or i64 %t3308, 912
  %t3346 = and i64 %t3345, 7
  %t3347 = icmp eq i64 %t3346, 0
  br i1 %t3347, label %fixfast1250, label %fixslow1251
fixfast1250:
  %t3348 = icmp eq i64 %t3308, 912
  %t3349 = select i1 %t3348, i64 257, i64 1
  br label %fixmerge1252
fixslow1251:
  %t3350 = call i64 @rt_num_eq(i64 %t3308, i64 912)
  br label %fixmerge1252
fixmerge1252:
  %t3351 = phi i64 [ %t3349, %fixfast1250 ], [ %t3350, %fixslow1251 ]
  %t3352 = icmp ne i64 %t3351, 1
  br i1 %t3352, label %then1253, label %else1254
then1253:
  %t3353 = call i64 @rt_integer_to_char(i64 104)
  ret i64 %t3353
else1254:
  ret i64 %a0
}

define fastcc i64 @"emit.internal:code:rd-intraline"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3357 = icmp eq i64 %argc, 3
  br i1 %t3357, label %argok1256, label %arityerr1255
arityerr1255:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.201)
  unreachable
argok1256:
  %t3358 = or i64 %a2, %a1
  %t3359 = and i64 %t3358, 7
  %t3360 = icmp eq i64 %t3359, 0
  br i1 %t3360, label %fixfast1257, label %fixslow1258
fixfast1257:
  %t3361 = icmp slt i64 %a2, %a1
  %t3362 = select i1 %t3361, i64 257, i64 1
  br label %fixmerge1259
fixslow1258:
  %t3363 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1259
fixmerge1259:
  %t3364 = phi i64 [ %t3362, %fixfast1257 ], [ %t3363, %fixslow1258 ]
  %t3365 = icmp ne i64 %t3364, 1
  br i1 %t3365, label %then1260, label %else1261
then1260:
  %t3366 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t3367 = call i64 @rt_char_to_integer(i64 %t3366)
  %t3368 = or i64 %t3367, 256
  %t3369 = and i64 %t3368, 7
  %t3370 = icmp eq i64 %t3369, 0
  br i1 %t3370, label %fixfast1262, label %fixslow1263
fixfast1262:
  %t3371 = icmp eq i64 %t3367, 256
  %t3372 = select i1 %t3371, i64 257, i64 1
  br label %fixmerge1264
fixslow1263:
  %t3373 = call i64 @rt_num_eq(i64 %t3367, i64 256)
  br label %fixmerge1264
fixmerge1264:
  %t3374 = phi i64 [ %t3372, %fixfast1262 ], [ %t3373, %fixslow1263 ]
  %t3375 = icmp ne i64 %t3374, 1
  br i1 %t3375, label %then1265, label %else1266
then1265:
  br label %merge1267
else1266:
  %t3376 = or i64 %t3367, 72
  %t3377 = and i64 %t3376, 7
  %t3378 = icmp eq i64 %t3377, 0
  br i1 %t3378, label %fixfast1268, label %fixslow1269
fixfast1268:
  %t3379 = icmp eq i64 %t3367, 72
  %t3380 = select i1 %t3379, i64 257, i64 1
  br label %fixmerge1270
fixslow1269:
  %t3381 = call i64 @rt_num_eq(i64 %t3367, i64 72)
  br label %fixmerge1270
fixmerge1270:
  %t3382 = phi i64 [ %t3380, %fixfast1268 ], [ %t3381, %fixslow1269 ]
  br label %merge1267
merge1267:
  %t3383 = phi i64 [ 257, %then1265 ], [ %t3382, %fixmerge1270 ]
  %t3384 = icmp ne i64 %t3383, 1
  br i1 %t3384, label %then1271, label %else1272
then1271:
  %t3385 = or i64 %a2, 8
  %t3386 = and i64 %t3385, 7
  %t3387 = icmp eq i64 %t3386, 0
  br i1 %t3387, label %fixfast1273, label %fixslow1274
fixfast1273:
  %t3388 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3389 = extractvalue {i64, i1} %t3388, 0
  %t3390 = extractvalue {i64, i1} %t3388, 1
  br i1 %t3390, label %fixslow1274, label %fixmerge1275
fixslow1274:
  %t3391 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1275
fixmerge1275:
  %t3392 = phi i64 [ %t3389, %fixfast1273 ], [ %t3391, %fixslow1274 ]
  %t3393 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3393)
  %t3394 = and i64 %t3393, -8
  %t3395 = inttoptr i64 %t3394 to ptr
  %t3396 = load i64, ptr %t3395
  %t3397 = inttoptr i64 %t3396 to ptr
  %t3398 = musttail call fastcc i64 %t3397(i64 %t3393, i64 3, i64 %a0, i64 %a1, i64 %t3392, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3398
else1272:
  ret i64 %a2
else1261:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-line-continuation"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3402 = icmp eq i64 %argc, 3
  br i1 %t3402, label %argok1277, label %arityerr1276
arityerr1276:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.203)
  unreachable
argok1277:
  %t3403 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3403)
  %t3404 = and i64 %t3403, -8
  %t3405 = inttoptr i64 %t3404 to ptr
  %t3406 = load i64, ptr %t3405
  %t3407 = inttoptr i64 %t3406 to ptr
  %t3408 = call fastcc i64%t3407(i64 %t3403, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3409 = or i64 %t3408, %a1
  %t3410 = and i64 %t3409, 7
  %t3411 = icmp eq i64 %t3410, 0
  br i1 %t3411, label %fixfast1278, label %fixslow1279
fixfast1278:
  %t3412 = icmp slt i64 %t3408, %a1
  %t3413 = select i1 %t3412, i64 257, i64 1
  br label %fixmerge1280
fixslow1279:
  %t3414 = call i64 @rt_lt(i64 %t3408, i64 %a1)
  br label %fixmerge1280
fixmerge1280:
  %t3415 = phi i64 [ %t3413, %fixfast1278 ], [ %t3414, %fixslow1279 ]
  %t3416 = icmp ne i64 %t3415, 1
  br i1 %t3416, label %then1281, label %else1282
then1281:
  %t3417 = call i64 @rt_string_ref(i64 %a0, i64 %t3408)
  %t3418 = call i64 @rt_char_to_integer(i64 %t3417)
  %t3419 = or i64 %t3418, 80
  %t3420 = and i64 %t3419, 7
  %t3421 = icmp eq i64 %t3420, 0
  br i1 %t3421, label %fixfast1283, label %fixslow1284
fixfast1283:
  %t3422 = icmp eq i64 %t3418, 80
  %t3423 = select i1 %t3422, i64 257, i64 1
  br label %fixmerge1285
fixslow1284:
  %t3424 = call i64 @rt_num_eq(i64 %t3418, i64 80)
  br label %fixmerge1285
fixmerge1285:
  %t3425 = phi i64 [ %t3423, %fixfast1283 ], [ %t3424, %fixslow1284 ]
  %t3426 = icmp ne i64 %t3425, 1
  br i1 %t3426, label %then1286, label %else1287
then1286:
  %t3427 = or i64 %t3408, 8
  %t3428 = and i64 %t3427, 7
  %t3429 = icmp eq i64 %t3428, 0
  br i1 %t3429, label %fixfast1288, label %fixslow1289
fixfast1288:
  %t3430 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3408, i64 8)
  %t3431 = extractvalue {i64, i1} %t3430, 0
  %t3432 = extractvalue {i64, i1} %t3430, 1
  br i1 %t3432, label %fixslow1289, label %fixmerge1290
fixslow1289:
  %t3433 = call i64 @rt_add(i64 %t3408, i64 8)
  br label %fixmerge1290
fixmerge1290:
  %t3434 = phi i64 [ %t3431, %fixfast1288 ], [ %t3433, %fixslow1289 ]
  %t3435 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3435)
  %t3436 = and i64 %t3435, -8
  %t3437 = inttoptr i64 %t3436 to ptr
  %t3438 = load i64, ptr %t3437
  %t3439 = inttoptr i64 %t3438 to ptr
  %t3440 = musttail call fastcc i64 %t3439(i64 %t3435, i64 3, i64 %a0, i64 %a1, i64 %t3434, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3440
else1287:
  %t3441 = or i64 %t3418, 104
  %t3442 = and i64 %t3441, 7
  %t3443 = icmp eq i64 %t3442, 0
  br i1 %t3443, label %fixfast1291, label %fixslow1292
fixfast1291:
  %t3444 = icmp eq i64 %t3418, 104
  %t3445 = select i1 %t3444, i64 257, i64 1
  br label %fixmerge1293
fixslow1292:
  %t3446 = call i64 @rt_num_eq(i64 %t3418, i64 104)
  br label %fixmerge1293
fixmerge1293:
  %t3447 = phi i64 [ %t3445, %fixfast1291 ], [ %t3446, %fixslow1292 ]
  %t3448 = icmp ne i64 %t3447, 1
  br i1 %t3448, label %then1294, label %else1295
then1294:
  %t3449 = or i64 %t3408, 8
  %t3450 = and i64 %t3449, 7
  %t3451 = icmp eq i64 %t3450, 0
  br i1 %t3451, label %fixfast1296, label %fixslow1297
fixfast1296:
  %t3452 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3408, i64 8)
  %t3453 = extractvalue {i64, i1} %t3452, 0
  %t3454 = extractvalue {i64, i1} %t3452, 1
  br i1 %t3454, label %fixslow1297, label %fixmerge1298
fixslow1297:
  %t3455 = call i64 @rt_add(i64 %t3408, i64 8)
  br label %fixmerge1298
fixmerge1298:
  %t3456 = phi i64 [ %t3453, %fixfast1296 ], [ %t3455, %fixslow1297 ]
  %t3457 = or i64 %t3456, %a1
  %t3458 = and i64 %t3457, 7
  %t3459 = icmp eq i64 %t3458, 0
  br i1 %t3459, label %fixfast1299, label %fixslow1300
fixfast1299:
  %t3460 = icmp slt i64 %t3456, %a1
  %t3461 = select i1 %t3460, i64 257, i64 1
  br label %fixmerge1301
fixslow1300:
  %t3462 = call i64 @rt_lt(i64 %t3456, i64 %a1)
  br label %fixmerge1301
fixmerge1301:
  %t3463 = phi i64 [ %t3461, %fixfast1299 ], [ %t3462, %fixslow1300 ]
  %t3464 = icmp ne i64 %t3463, 1
  br i1 %t3464, label %then1302, label %else1303
then1302:
  %t3465 = or i64 %t3408, 8
  %t3466 = and i64 %t3465, 7
  %t3467 = icmp eq i64 %t3466, 0
  br i1 %t3467, label %fixfast1305, label %fixslow1306
fixfast1305:
  %t3468 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3408, i64 8)
  %t3469 = extractvalue {i64, i1} %t3468, 0
  %t3470 = extractvalue {i64, i1} %t3468, 1
  br i1 %t3470, label %fixslow1306, label %fixmerge1307
fixslow1306:
  %t3471 = call i64 @rt_add(i64 %t3408, i64 8)
  br label %fixmerge1307
fixmerge1307:
  %t3472 = phi i64 [ %t3469, %fixfast1305 ], [ %t3471, %fixslow1306 ]
  %t3473 = call i64 @rt_string_ref(i64 %a0, i64 %t3472)
  %t3474 = call i64 @rt_char_to_integer(i64 %t3473)
  %t3475 = or i64 %t3474, 80
  %t3476 = and i64 %t3475, 7
  %t3477 = icmp eq i64 %t3476, 0
  br i1 %t3477, label %fixfast1308, label %fixslow1309
fixfast1308:
  %t3478 = icmp eq i64 %t3474, 80
  %t3479 = select i1 %t3478, i64 257, i64 1
  br label %fixmerge1310
fixslow1309:
  %t3480 = call i64 @rt_num_eq(i64 %t3474, i64 80)
  br label %fixmerge1310
fixmerge1310:
  %t3481 = phi i64 [ %t3479, %fixfast1308 ], [ %t3480, %fixslow1309 ]
  %t3482 = icmp ne i64 %t3481, 1
  br i1 %t3482, label %then1311, label %else1312
then1311:
  %t3483 = or i64 %t3408, 16
  %t3484 = and i64 %t3483, 7
  %t3485 = icmp eq i64 %t3484, 0
  br i1 %t3485, label %fixfast1314, label %fixslow1315
fixfast1314:
  %t3486 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3408, i64 16)
  %t3487 = extractvalue {i64, i1} %t3486, 0
  %t3488 = extractvalue {i64, i1} %t3486, 1
  br i1 %t3488, label %fixslow1315, label %fixmerge1316
fixslow1315:
  %t3489 = call i64 @rt_add(i64 %t3408, i64 16)
  br label %fixmerge1316
fixmerge1316:
  %t3490 = phi i64 [ %t3487, %fixfast1314 ], [ %t3489, %fixslow1315 ]
  br label %merge1313
else1312:
  %t3491 = or i64 %t3408, 8
  %t3492 = and i64 %t3491, 7
  %t3493 = icmp eq i64 %t3492, 0
  br i1 %t3493, label %fixfast1317, label %fixslow1318
fixfast1317:
  %t3494 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3408, i64 8)
  %t3495 = extractvalue {i64, i1} %t3494, 0
  %t3496 = extractvalue {i64, i1} %t3494, 1
  br i1 %t3496, label %fixslow1318, label %fixmerge1319
fixslow1318:
  %t3497 = call i64 @rt_add(i64 %t3408, i64 8)
  br label %fixmerge1319
fixmerge1319:
  %t3498 = phi i64 [ %t3495, %fixfast1317 ], [ %t3497, %fixslow1318 ]
  br label %merge1313
merge1313:
  %t3499 = phi i64 [ %t3490, %fixmerge1316 ], [ %t3498, %fixmerge1319 ]
  br label %merge1304
else1303:
  %t3500 = or i64 %t3408, 8
  %t3501 = and i64 %t3500, 7
  %t3502 = icmp eq i64 %t3501, 0
  br i1 %t3502, label %fixfast1320, label %fixslow1321
fixfast1320:
  %t3503 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3408, i64 8)
  %t3504 = extractvalue {i64, i1} %t3503, 0
  %t3505 = extractvalue {i64, i1} %t3503, 1
  br i1 %t3505, label %fixslow1321, label %fixmerge1322
fixslow1321:
  %t3506 = call i64 @rt_add(i64 %t3408, i64 8)
  br label %fixmerge1322
fixmerge1322:
  %t3507 = phi i64 [ %t3504, %fixfast1320 ], [ %t3506, %fixslow1321 ]
  br label %merge1304
merge1304:
  %t3508 = phi i64 [ %t3499, %merge1313 ], [ %t3507, %fixmerge1322 ]
  %t3509 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3509)
  %t3510 = and i64 %t3509, -8
  %t3511 = inttoptr i64 %t3510 to ptr
  %t3512 = load i64, ptr %t3511
  %t3513 = inttoptr i64 %t3512 to ptr
  %t3514 = musttail call fastcc i64 %t3513(i64 %t3509, i64 3, i64 %a0, i64 %a1, i64 %t3508, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3514
else1295:
  ret i64 1
else1282:
  ret i64 1
}

define fastcc i64 @"emit.internal:code_1141"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3518 = icmp eq i64 %argc, 2
  br i1 %t3518, label %argok1324, label %arityerr1323
arityerr1323:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.205)
  unreachable
argok1324:
  %t3519 = and i64 %self, -8
  %t3520 = inttoptr i64 %t3519 to ptr
  %t3521 = getelementptr i64, ptr %t3520, i64 1
  %t3522 = load i64, ptr %t3521
  %t3523 = or i64 %a0, %t3522
  %t3524 = and i64 %t3523, 7
  %t3525 = icmp eq i64 %t3524, 0
  br i1 %t3525, label %fixfast1325, label %fixslow1326
fixfast1325:
  %t3526 = icmp slt i64 %a0, %t3522
  %t3527 = select i1 %t3526, i64 257, i64 1
  br label %fixmerge1327
fixslow1326:
  %t3528 = call i64 @rt_lt(i64 %a0, i64 %t3522)
  br label %fixmerge1327
fixmerge1327:
  %t3529 = phi i64 [ %t3527, %fixfast1325 ], [ %t3528, %fixslow1326 ]
  %t3530 = icmp ne i64 %t3529, 1
  br i1 %t3530, label %then1328, label %else1329
then1328:
  %t3531 = and i64 %self, -8
  %t3532 = inttoptr i64 %t3531 to ptr
  %t3533 = getelementptr i64, ptr %t3532, i64 2
  %t3534 = load i64, ptr %t3533
  %t3535 = call i64 @rt_string_ref(i64 %t3534, i64 %a0)
  %t3536 = call i64 @rt_char_to_integer(i64 %t3535)
  %t3537 = or i64 %t3536, 272
  %t3538 = and i64 %t3537, 7
  %t3539 = icmp eq i64 %t3538, 0
  br i1 %t3539, label %fixfast1330, label %fixslow1331
fixfast1330:
  %t3540 = icmp eq i64 %t3536, 272
  %t3541 = select i1 %t3540, i64 257, i64 1
  br label %fixmerge1332
fixslow1331:
  %t3542 = call i64 @rt_num_eq(i64 %t3536, i64 272)
  br label %fixmerge1332
fixmerge1332:
  %t3543 = phi i64 [ %t3541, %fixfast1330 ], [ %t3542, %fixslow1331 ]
  %t3544 = icmp ne i64 %t3543, 1
  br i1 %t3544, label %then1333, label %else1334
then1333:
  %t3545 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t3545)
  %t3546 = and i64 %t3545, -8
  %t3547 = inttoptr i64 %t3546 to ptr
  %t3548 = load i64, ptr %t3547
  %t3549 = inttoptr i64 %t3548 to ptr
  %t3550 = call fastcc i64%t3549(i64 %t3545, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3551 = call i64 @rt_list_to_string(i64 %t3550)
  %t3552 = or i64 %a0, 8
  %t3553 = and i64 %t3552, 7
  %t3554 = icmp eq i64 %t3553, 0
  br i1 %t3554, label %fixfast1335, label %fixslow1336
fixfast1335:
  %t3555 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3556 = extractvalue {i64, i1} %t3555, 0
  %t3557 = extractvalue {i64, i1} %t3555, 1
  br i1 %t3557, label %fixslow1336, label %fixmerge1337
fixslow1336:
  %t3558 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1337
fixmerge1337:
  %t3559 = phi i64 [ %t3556, %fixfast1335 ], [ %t3558, %fixslow1336 ]
  %t3560 = call i64 @rt_cons(i64 %t3551, i64 %t3559)
  ret i64 %t3560
else1334:
  %t3561 = or i64 %t3536, 736
  %t3562 = and i64 %t3561, 7
  %t3563 = icmp eq i64 %t3562, 0
  br i1 %t3563, label %fixfast1338, label %fixslow1339
fixfast1338:
  %t3564 = icmp eq i64 %t3536, 736
  %t3565 = select i1 %t3564, i64 257, i64 1
  br label %fixmerge1340
fixslow1339:
  %t3566 = call i64 @rt_num_eq(i64 %t3536, i64 736)
  br label %fixmerge1340
fixmerge1340:
  %t3567 = phi i64 [ %t3565, %fixfast1338 ], [ %t3566, %fixslow1339 ]
  %t3568 = icmp ne i64 %t3567, 1
  br i1 %t3568, label %then1341, label %else1342
then1341:
  %t3569 = and i64 %self, -8
  %t3570 = inttoptr i64 %t3569 to ptr
  %t3571 = getelementptr i64, ptr %t3570, i64 1
  %t3572 = load i64, ptr %t3571
  %t3573 = or i64 %a0, 8
  %t3574 = and i64 %t3573, 7
  %t3575 = icmp eq i64 %t3574, 0
  br i1 %t3575, label %fixfast1343, label %fixslow1344
fixfast1343:
  %t3576 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3577 = extractvalue {i64, i1} %t3576, 0
  %t3578 = extractvalue {i64, i1} %t3576, 1
  br i1 %t3578, label %fixslow1344, label %fixmerge1345
fixslow1344:
  %t3579 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1345
fixmerge1345:
  %t3580 = phi i64 [ %t3577, %fixfast1343 ], [ %t3579, %fixslow1344 ]
  %t3581 = or i64 %t3572, %t3580
  %t3582 = and i64 %t3581, 7
  %t3583 = icmp eq i64 %t3582, 0
  br i1 %t3583, label %fixfast1346, label %fixslow1347
fixfast1346:
  %t3584 = icmp slt i64 %t3572, %t3580
  %t3585 = select i1 %t3584, i64 257, i64 1
  br label %fixmerge1348
fixslow1347:
  %t3586 = call i64 @rt_lt(i64 %t3572, i64 %t3580)
  br label %fixmerge1348
fixmerge1348:
  %t3587 = phi i64 [ %t3585, %fixfast1346 ], [ %t3586, %fixslow1347 ]
  %t3588 = icmp ne i64 %t3587, 1
  br i1 %t3588, label %then1349, label %else1350
then1349:
  br label %merge1351
else1350:
  %t3589 = or i64 %t3572, %t3580
  %t3590 = and i64 %t3589, 7
  %t3591 = icmp eq i64 %t3590, 0
  br i1 %t3591, label %fixfast1352, label %fixslow1353
fixfast1352:
  %t3592 = icmp eq i64 %t3572, %t3580
  %t3593 = select i1 %t3592, i64 257, i64 1
  br label %fixmerge1354
fixslow1353:
  %t3594 = call i64 @rt_num_eq(i64 %t3572, i64 %t3580)
  br label %fixmerge1354
fixmerge1354:
  %t3595 = phi i64 [ %t3593, %fixfast1352 ], [ %t3594, %fixslow1353 ]
  br label %merge1351
merge1351:
  %t3596 = phi i64 [ 257, %then1349 ], [ %t3595, %fixmerge1354 ]
  %t3597 = icmp ne i64 %t3596, 1
  br i1 %t3597, label %then1355, label %else1356
then1355:
  %t3598 = load i64, ptr @.sym.slot.207
  %t3599 = icmp eq i64 %t3598, 0
  br i1 %t3599, label %intern1357, label %interned1358
intern1357:
  %t3600 = call i64 @rt_intern(ptr @.str.sym.206)
  store i64 %t3600, ptr @.sym.slot.207
  br label %interned1358
interned1358:
  %t3601 = phi i64 [ %t3598, %then1355 ], [ %t3600, %intern1357 ]
  %t3602 = and i64 %self, -8
  %t3603 = inttoptr i64 %t3602 to ptr
  %t3604 = getelementptr i64, ptr %t3603, i64 3
  %t3605 = load i64, ptr %t3604
  %t3606 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3606)
  %t3607 = and i64 %t3606, -8
  %t3608 = inttoptr i64 %t3607 to ptr
  %t3609 = load i64, ptr %t3608
  %t3610 = inttoptr i64 %t3609 to ptr
  %t3611 = musttail call fastcc i64 %t3610(i64 %t3606, i64 2, i64 %t3601, i64 %t3605, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3611
else1356:
  %t3612 = and i64 %self, -8
  %t3613 = inttoptr i64 %t3612 to ptr
  %t3614 = getelementptr i64, ptr %t3613, i64 2
  %t3615 = load i64, ptr %t3614
  %t3616 = or i64 %a0, 8
  %t3617 = and i64 %t3616, 7
  %t3618 = icmp eq i64 %t3617, 0
  br i1 %t3618, label %fixfast1359, label %fixslow1360
fixfast1359:
  %t3619 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3620 = extractvalue {i64, i1} %t3619, 0
  %t3621 = extractvalue {i64, i1} %t3619, 1
  br i1 %t3621, label %fixslow1360, label %fixmerge1361
fixslow1360:
  %t3622 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1361
fixmerge1361:
  %t3623 = phi i64 [ %t3620, %fixfast1359 ], [ %t3622, %fixslow1360 ]
  %t3624 = call i64 @rt_string_ref(i64 %t3615, i64 %t3623)
  %t3625 = and i64 %self, -8
  %t3626 = inttoptr i64 %t3625 to ptr
  %t3627 = getelementptr i64, ptr %t3626, i64 2
  %t3628 = load i64, ptr %t3627
  %t3629 = and i64 %self, -8
  %t3630 = inttoptr i64 %t3629 to ptr
  %t3631 = getelementptr i64, ptr %t3630, i64 1
  %t3632 = load i64, ptr %t3631
  %t3633 = or i64 %a0, 8
  %t3634 = and i64 %t3633, 7
  %t3635 = icmp eq i64 %t3634, 0
  br i1 %t3635, label %fixfast1362, label %fixslow1363
fixfast1362:
  %t3636 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3637 = extractvalue {i64, i1} %t3636, 0
  %t3638 = extractvalue {i64, i1} %t3636, 1
  br i1 %t3638, label %fixslow1363, label %fixmerge1364
fixslow1363:
  %t3639 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1364
fixmerge1364:
  %t3640 = phi i64 [ %t3637, %fixfast1362 ], [ %t3639, %fixslow1363 ]
  %t3641 = load i64, ptr @"emit.internal:rd-line-continuation"
  call void @rt_check_callable(i64 %t3641)
  %t3642 = and i64 %t3641, -8
  %t3643 = inttoptr i64 %t3642 to ptr
  %t3644 = load i64, ptr %t3643
  %t3645 = inttoptr i64 %t3644 to ptr
  %t3646 = call fastcc i64%t3645(i64 %t3641, i64 3, i64 %t3628, i64 %t3632, i64 %t3640, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3647 = icmp ne i64 %t3646, 1
  br i1 %t3647, label %then1365, label %else1366
then1365:
  %t3648 = musttail call fastcc i64 @"emit.internal:code_1141"(i64 %self, i64 2, i64 %t3646, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3648
else1366:
  %t3649 = call i64 @rt_char_to_integer(i64 %t3624)
  %t3650 = or i64 %t3649, 960
  %t3651 = and i64 %t3650, 7
  %t3652 = icmp eq i64 %t3651, 0
  br i1 %t3652, label %fixfast1367, label %fixslow1368
fixfast1367:
  %t3653 = icmp eq i64 %t3649, 960
  %t3654 = select i1 %t3653, i64 257, i64 1
  br label %fixmerge1369
fixslow1368:
  %t3655 = call i64 @rt_num_eq(i64 %t3649, i64 960)
  br label %fixmerge1369
fixmerge1369:
  %t3656 = phi i64 [ %t3654, %fixfast1367 ], [ %t3655, %fixslow1368 ]
  %t3657 = icmp ne i64 %t3656, 1
  br i1 %t3657, label %then1370, label %else1371
then1370:
  %t3658 = and i64 %self, -8
  %t3659 = inttoptr i64 %t3658 to ptr
  %t3660 = getelementptr i64, ptr %t3659, i64 2
  %t3661 = load i64, ptr %t3660
  %t3662 = and i64 %self, -8
  %t3663 = inttoptr i64 %t3662 to ptr
  %t3664 = getelementptr i64, ptr %t3663, i64 1
  %t3665 = load i64, ptr %t3664
  %t3666 = or i64 %a0, 16
  %t3667 = and i64 %t3666, 7
  %t3668 = icmp eq i64 %t3667, 0
  br i1 %t3668, label %fixfast1372, label %fixslow1373
fixfast1372:
  %t3669 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 16)
  %t3670 = extractvalue {i64, i1} %t3669, 0
  %t3671 = extractvalue {i64, i1} %t3669, 1
  br i1 %t3671, label %fixslow1373, label %fixmerge1374
fixslow1373:
  %t3672 = call i64 @rt_add(i64 %a0, i64 16)
  br label %fixmerge1374
fixmerge1374:
  %t3673 = phi i64 [ %t3670, %fixfast1372 ], [ %t3672, %fixslow1373 ]
  %t3674 = load i64, ptr @"emit.internal:rd-hex"
  call void @rt_check_callable(i64 %t3674)
  %t3675 = and i64 %t3674, -8
  %t3676 = inttoptr i64 %t3675 to ptr
  %t3677 = load i64, ptr %t3676
  %t3678 = inttoptr i64 %t3677 to ptr
  %t3679 = call fastcc i64%t3678(i64 %t3674, i64 4, i64 %t3661, i64 %t3665, i64 %t3673, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3680 = call i64 @rt_cdr(i64 %t3679)
  %t3681 = call i64 @rt_car(i64 %t3679)
  %t3682 = call i64 @rt_integer_to_char(i64 %t3681)
  %t3683 = call i64 @rt_cons(i64 %t3682, i64 %a1)
  %t3684 = musttail call fastcc i64 @"emit.internal:code_1141"(i64 %self, i64 2, i64 %t3680, i64 %t3683, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3684
else1371:
  %t3685 = or i64 %a0, 16
  %t3686 = and i64 %t3685, 7
  %t3687 = icmp eq i64 %t3686, 0
  br i1 %t3687, label %fixfast1375, label %fixslow1376
fixfast1375:
  %t3688 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 16)
  %t3689 = extractvalue {i64, i1} %t3688, 0
  %t3690 = extractvalue {i64, i1} %t3688, 1
  br i1 %t3690, label %fixslow1376, label %fixmerge1377
fixslow1376:
  %t3691 = call i64 @rt_add(i64 %a0, i64 16)
  br label %fixmerge1377
fixmerge1377:
  %t3692 = phi i64 [ %t3689, %fixfast1375 ], [ %t3691, %fixslow1376 ]
  %t3693 = load i64, ptr @"emit.internal:rd-str-esc"
  call void @rt_check_callable(i64 %t3693)
  %t3694 = and i64 %t3693, -8
  %t3695 = inttoptr i64 %t3694 to ptr
  %t3696 = load i64, ptr %t3695
  %t3697 = inttoptr i64 %t3696 to ptr
  %t3698 = call fastcc i64%t3697(i64 %t3693, i64 1, i64 %t3624, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3699 = call i64 @rt_cons(i64 %t3698, i64 %a1)
  %t3700 = musttail call fastcc i64 @"emit.internal:code_1141"(i64 %self, i64 2, i64 %t3692, i64 %t3699, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3700
else1342:
  %t3701 = or i64 %a0, 8
  %t3702 = and i64 %t3701, 7
  %t3703 = icmp eq i64 %t3702, 0
  br i1 %t3703, label %fixfast1378, label %fixslow1379
fixfast1378:
  %t3704 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3705 = extractvalue {i64, i1} %t3704, 0
  %t3706 = extractvalue {i64, i1} %t3704, 1
  br i1 %t3706, label %fixslow1379, label %fixmerge1380
fixslow1379:
  %t3707 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1380
fixmerge1380:
  %t3708 = phi i64 [ %t3705, %fixfast1378 ], [ %t3707, %fixslow1379 ]
  %t3709 = call i64 @rt_cons(i64 %t3535, i64 %a1)
  %t3710 = musttail call fastcc i64 @"emit.internal:code_1141"(i64 %self, i64 2, i64 %t3708, i64 %t3709, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3710
else1329:
  %t3711 = load i64, ptr @.sym.slot.207
  %t3712 = icmp eq i64 %t3711, 0
  br i1 %t3712, label %intern1381, label %interned1382
intern1381:
  %t3713 = call i64 @rt_intern(ptr @.str.sym.206)
  store i64 %t3713, ptr @.sym.slot.207
  br label %interned1382
interned1382:
  %t3714 = phi i64 [ %t3711, %else1329 ], [ %t3713, %intern1381 ]
  %t3715 = and i64 %self, -8
  %t3716 = inttoptr i64 %t3715 to ptr
  %t3717 = getelementptr i64, ptr %t3716, i64 3
  %t3718 = load i64, ptr %t3717
  %t3719 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3719)
  %t3720 = and i64 %t3719, -8
  %t3721 = inttoptr i64 %t3720 to ptr
  %t3722 = load i64, ptr %t3721
  %t3723 = inttoptr i64 %t3722 to ptr
  %t3724 = musttail call fastcc i64 %t3723(i64 %t3719, i64 2, i64 %t3714, i64 %t3718, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3724
}

define fastcc i64 @"emit.internal:code:rd-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3725 = icmp eq i64 %argc, 4
  br i1 %t3725, label %argok1384, label %arityerr1383
arityerr1383:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.209)
  unreachable
argok1384:
  %t3726 = call ptr @rt_alloc_words(i64 5)
  %t3727 = ptrtoint ptr %t3726 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1141" to i64), ptr %t3726
  %t3728 = or i64 %t3727, 4
  %t3729 = getelementptr i64, ptr %t3726, i64 1
  store i64 %a1, ptr %t3729
  %t3730 = getelementptr i64, ptr %t3726, i64 2
  store i64 %a0, ptr %t3730
  %t3731 = getelementptr i64, ptr %t3726, i64 3
  store i64 %a3, ptr %t3731
  %t3732 = getelementptr i64, ptr %t3726, i64 4
  store i64 %t3728, ptr %t3732
  %t3733 = musttail call fastcc i64 @"emit.internal:code_1141"(i64 %t3728, i64 2, i64 %a2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3733
}

define fastcc i64 @"emit.internal:code_1150"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3737 = icmp eq i64 %argc, 1
  br i1 %t3737, label %argok1386, label %arityerr1385
arityerr1385:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.211)
  unreachable
argok1386:
  %t3738 = call i64 @rt_null_p(i64 %a0)
  %t3739 = icmp ne i64 %t3738, 1
  br i1 %t3739, label %then1387, label %else1388
then1387:
  ret i64 1
else1388:
  %t3740 = and i64 %self, -8
  %t3741 = inttoptr i64 %t3740 to ptr
  %t3742 = getelementptr i64, ptr %t3741, i64 1
  %t3743 = load i64, ptr %t3742
  %t3744 = call i64 @rt_car(i64 %a0)
  %t3745 = call i64 @rt_car(i64 %t3744)
  %t3746 = or i64 %t3743, %t3745
  %t3747 = and i64 %t3746, 7
  %t3748 = icmp eq i64 %t3747, 0
  br i1 %t3748, label %fixfast1389, label %fixslow1390
fixfast1389:
  %t3749 = icmp eq i64 %t3743, %t3745
  %t3750 = select i1 %t3749, i64 257, i64 1
  br label %fixmerge1391
fixslow1390:
  %t3751 = call i64 @rt_num_eq(i64 %t3743, i64 %t3745)
  br label %fixmerge1391
fixmerge1391:
  %t3752 = phi i64 [ %t3750, %fixfast1389 ], [ %t3751, %fixslow1390 ]
  %t3753 = icmp ne i64 %t3752, 1
  br i1 %t3753, label %then1392, label %else1393
then1392:
  %t3754 = call i64 @rt_car(i64 %a0)
  ret i64 %t3754
else1393:
  %t3755 = call i64 @rt_cdr(i64 %a0)
  %t3756 = musttail call fastcc i64 @"emit.internal:code_1150"(i64 %self, i64 1, i64 %t3755, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3756
}

define fastcc i64 @"emit.internal:code:rd-label-find"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3757 = icmp eq i64 %argc, 2
  br i1 %t3757, label %argok1395, label %arityerr1394
arityerr1394:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.213)
  unreachable
argok1395:
  %t3758 = call ptr @rt_alloc_words(i64 3)
  %t3759 = ptrtoint ptr %t3758 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1150" to i64), ptr %t3758
  %t3760 = or i64 %t3759, 4
  %t3761 = getelementptr i64, ptr %t3758, i64 1
  store i64 %a1, ptr %t3761
  %t3762 = getelementptr i64, ptr %t3758, i64 2
  store i64 %t3760, ptr %t3762
  %t3763 = call i64 @rt_vector_ref(i64 %a0, i64 8)
  %t3764 = musttail call fastcc i64 @"emit.internal:code_1150"(i64 %t3760, i64 1, i64 %t3763, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3764
}

define fastcc i64 @"emit.internal:code:rd-label-add!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3768 = icmp eq i64 %argc, 2
  br i1 %t3768, label %argok1397, label %arityerr1396
arityerr1396:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.215)
  unreachable
argok1397:
  %t3769 = load i64, ptr @.sym.slot.217
  %t3770 = icmp eq i64 %t3769, 0
  br i1 %t3770, label %intern1398, label %interned1399
intern1398:
  %t3771 = call i64 @rt_intern(ptr @.str.sym.216)
  store i64 %t3771, ptr @.sym.slot.217
  br label %interned1399
interned1399:
  %t3772 = phi i64 [ %t3769, %argok1397 ], [ %t3771, %intern1398 ]
  %t3773 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t3773)
  %t3774 = and i64 %t3773, -8
  %t3775 = inttoptr i64 %t3774 to ptr
  %t3776 = load i64, ptr %t3775
  %t3777 = inttoptr i64 %t3776 to ptr
  %t3778 = call fastcc i64%t3777(i64 %t3773, i64 2, i64 %t3772, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3779 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t3779)
  %t3780 = and i64 %t3779, -8
  %t3781 = inttoptr i64 %t3780 to ptr
  %t3782 = load i64, ptr %t3781
  %t3783 = inttoptr i64 %t3782 to ptr
  %t3784 = call fastcc i64%t3783(i64 %t3779, i64 1, i64 %t3778, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3785 = call i64 @rt_cons(i64 %a1, i64 %t3784)
  %t3786 = call i64 @rt_vector_ref(i64 %a0, i64 8)
  %t3787 = call i64 @rt_cons(i64 %t3785, i64 %t3786)
  %t3788 = call i64 @rt_vector_set(i64 %a0, i64 8, i64 %t3787)
  ret i64 %t3785
}

define fastcc i64 @"emit.internal:code:rd-placeholder"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3792 = icmp eq i64 %argc, 2
  br i1 %t3792, label %argok1401, label %arityerr1400
arityerr1400:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.219)
  unreachable
argok1401:
  %t3793 = call i64 @rt_vector_ref(i64 %a0, i64 16)
  %t3794 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t3794)
  %t3795 = and i64 %t3794, -8
  %t3796 = inttoptr i64 %t3795 to ptr
  %t3797 = load i64, ptr %t3796
  %t3798 = inttoptr i64 %t3797 to ptr
  %t3799 = call fastcc i64%t3798(i64 %t3794, i64 2, i64 %t3793, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3800 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t3800)
  %t3801 = and i64 %t3800, -8
  %t3802 = inttoptr i64 %t3801 to ptr
  %t3803 = load i64, ptr %t3802
  %t3804 = inttoptr i64 %t3803 to ptr
  %t3805 = musttail call fastcc i64 %t3804(i64 %t3800, i64 1, i64 %t3799, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3805
}

define fastcc i64 @"emit.internal:code:rd-placeholder?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3809 = icmp eq i64 %argc, 2
  br i1 %t3809, label %argok1403, label %arityerr1402
arityerr1402:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.221)
  unreachable
argok1403:
  %t3810 = call i64 @rt_vector_p(i64 %a1)
  %t3811 = icmp ne i64 %t3810, 1
  br i1 %t3811, label %then1404, label %else1405
then1404:
  %t3812 = call i64 @rt_vector_length(i64 %a1)
  %t3813 = or i64 %t3812, 16
  %t3814 = and i64 %t3813, 7
  %t3815 = icmp eq i64 %t3814, 0
  br i1 %t3815, label %fixfast1406, label %fixslow1407
fixfast1406:
  %t3816 = icmp eq i64 %t3812, 16
  %t3817 = select i1 %t3816, i64 257, i64 1
  br label %fixmerge1408
fixslow1407:
  %t3818 = call i64 @rt_num_eq(i64 %t3812, i64 16)
  br label %fixmerge1408
fixmerge1408:
  %t3819 = phi i64 [ %t3817, %fixfast1406 ], [ %t3818, %fixslow1407 ]
  %t3820 = icmp ne i64 %t3819, 1
  br i1 %t3820, label %then1409, label %else1410
then1409:
  %t3821 = call i64 @rt_vector_ref(i64 %a1, i64 0)
  %t3822 = call i64 @rt_vector_ref(i64 %a0, i64 16)
  %t3823 = call i64 @rt_eq_p(i64 %t3821, i64 %t3822)
  ret i64 %t3823
else1410:
  ret i64 1
else1405:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-placeholder-entry"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3827 = icmp eq i64 %argc, 1
  br i1 %t3827, label %argok1412, label %arityerr1411
arityerr1411:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.223)
  unreachable
argok1412:
  %t3828 = call i64 @rt_vector_ref(i64 %a0, i64 8)
  ret i64 %t3828
}

define fastcc i64 @"emit.internal:code:rd-seen?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3832 = icmp eq i64 %argc, 2
  br i1 %t3832, label %argok1414, label %arityerr1413
arityerr1413:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.225)
  unreachable
argok1414:
  %t3833 = call i64 @rt_null_p(i64 %a1)
  %t3834 = icmp ne i64 %t3833, 1
  br i1 %t3834, label %then1415, label %else1416
then1415:
  ret i64 1
else1416:
  %t3835 = call i64 @rt_car(i64 %a1)
  %t3836 = call i64 @rt_eq_p(i64 %a0, i64 %t3835)
  %t3837 = icmp ne i64 %t3836, 1
  br i1 %t3837, label %then1417, label %else1418
then1417:
  ret i64 257
else1418:
  %t3838 = call i64 @rt_cdr(i64 %a1)
  %t3839 = load i64, ptr @"emit.internal:rd-seen?"
  call void @rt_check_callable(i64 %t3839)
  %t3840 = and i64 %t3839, -8
  %t3841 = inttoptr i64 %t3840 to ptr
  %t3842 = load i64, ptr %t3841
  %t3843 = inttoptr i64 %t3842 to ptr
  %t3844 = musttail call fastcc i64 %t3843(i64 %t3839, i64 2, i64 %a0, i64 %t3838, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3844
}

define fastcc i64 @"emit.internal:code:rd-label-scan"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3848 = icmp eq i64 %argc, 3
  br i1 %t3848, label %argok1420, label %arityerr1419
arityerr1419:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.227)
  unreachable
argok1420:
  %t3849 = or i64 %a2, %a1
  %t3850 = and i64 %t3849, 7
  %t3851 = icmp eq i64 %t3850, 0
  br i1 %t3851, label %fixfast1421, label %fixslow1422
fixfast1421:
  %t3852 = icmp slt i64 %a2, %a1
  %t3853 = select i1 %t3852, i64 257, i64 1
  br label %fixmerge1423
fixslow1422:
  %t3854 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1423
fixmerge1423:
  %t3855 = phi i64 [ %t3853, %fixfast1421 ], [ %t3854, %fixslow1422 ]
  %t3856 = icmp ne i64 %t3855, 1
  br i1 %t3856, label %then1424, label %else1425
then1424:
  %t3857 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t3858 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t3858)
  %t3859 = and i64 %t3858, -8
  %t3860 = inttoptr i64 %t3859 to ptr
  %t3861 = load i64, ptr %t3860
  %t3862 = inttoptr i64 %t3861 to ptr
  %t3863 = call fastcc i64%t3862(i64 %t3858, i64 1, i64 %t3857, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1426
else1425:
  br label %merge1426
merge1426:
  %t3864 = phi i64 [ %t3863, %then1424 ], [ 1, %else1425 ]
  %t3865 = icmp ne i64 %t3864, 1
  br i1 %t3865, label %then1427, label %else1428
then1427:
  %t3866 = or i64 %a2, 8
  %t3867 = and i64 %t3866, 7
  %t3868 = icmp eq i64 %t3867, 0
  br i1 %t3868, label %fixfast1429, label %fixslow1430
fixfast1429:
  %t3869 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3870 = extractvalue {i64, i1} %t3869, 0
  %t3871 = extractvalue {i64, i1} %t3869, 1
  br i1 %t3871, label %fixslow1430, label %fixmerge1431
fixslow1430:
  %t3872 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1431
fixmerge1431:
  %t3873 = phi i64 [ %t3870, %fixfast1429 ], [ %t3872, %fixslow1430 ]
  %t3874 = load i64, ptr @"emit.internal:rd-label-scan"
  call void @rt_check_callable(i64 %t3874)
  %t3875 = and i64 %t3874, -8
  %t3876 = inttoptr i64 %t3875 to ptr
  %t3877 = load i64, ptr %t3876
  %t3878 = inttoptr i64 %t3877 to ptr
  %t3879 = musttail call fastcc i64 %t3878(i64 %t3874, i64 3, i64 %a0, i64 %a1, i64 %t3873, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3879
else1428:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code_1191"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3883 = icmp eq i64 %argc, 1
  br i1 %t3883, label %argok1433, label %arityerr1432
arityerr1432:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.229)
  unreachable
argok1433:
  %t3884 = and i64 %self, -8
  %t3885 = inttoptr i64 %t3884 to ptr
  %t3886 = getelementptr i64, ptr %t3885, i64 1
  %t3887 = load i64, ptr %t3886
  %t3888 = or i64 %a0, %t3887
  %t3889 = and i64 %t3888, 7
  %t3890 = icmp eq i64 %t3889, 0
  br i1 %t3890, label %fixfast1434, label %fixslow1435
fixfast1434:
  %t3891 = icmp slt i64 %a0, %t3887
  %t3892 = select i1 %t3891, i64 257, i64 1
  br label %fixmerge1436
fixslow1435:
  %t3893 = call i64 @rt_lt(i64 %a0, i64 %t3887)
  br label %fixmerge1436
fixmerge1436:
  %t3894 = phi i64 [ %t3892, %fixfast1434 ], [ %t3893, %fixslow1435 ]
  %t3895 = icmp ne i64 %t3894, 1
  br i1 %t3895, label %then1437, label %else1438
then1437:
  %t3896 = and i64 %self, -8
  %t3897 = inttoptr i64 %t3896 to ptr
  %t3898 = getelementptr i64, ptr %t3897, i64 2
  %t3899 = load i64, ptr %t3898
  %t3900 = and i64 %self, -8
  %t3901 = inttoptr i64 %t3900 to ptr
  %t3902 = getelementptr i64, ptr %t3901, i64 3
  %t3903 = load i64, ptr %t3902
  %t3904 = and i64 %self, -8
  %t3905 = inttoptr i64 %t3904 to ptr
  %t3906 = getelementptr i64, ptr %t3905, i64 2
  %t3907 = load i64, ptr %t3906
  %t3908 = call i64 @rt_vector_ref(i64 %t3907, i64 %a0)
  %t3909 = and i64 %self, -8
  %t3910 = inttoptr i64 %t3909 to ptr
  %t3911 = getelementptr i64, ptr %t3910, i64 4
  %t3912 = load i64, ptr %t3911
  %t3913 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t3913)
  %t3914 = and i64 %t3913, -8
  %t3915 = inttoptr i64 %t3914 to ptr
  %t3916 = load i64, ptr %t3915
  %t3917 = inttoptr i64 %t3916 to ptr
  %t3918 = call fastcc i64%t3917(i64 %t3913, i64 3, i64 %t3903, i64 %t3908, i64 %t3912, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3919 = call i64 @rt_vector_set(i64 %t3899, i64 %a0, i64 %t3918)
  %t3920 = or i64 %a0, 8
  %t3921 = and i64 %t3920, 7
  %t3922 = icmp eq i64 %t3921, 0
  br i1 %t3922, label %fixfast1439, label %fixslow1440
fixfast1439:
  %t3923 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3924 = extractvalue {i64, i1} %t3923, 0
  %t3925 = extractvalue {i64, i1} %t3923, 1
  br i1 %t3925, label %fixslow1440, label %fixmerge1441
fixslow1440:
  %t3926 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1441
fixmerge1441:
  %t3927 = phi i64 [ %t3924, %fixfast1439 ], [ %t3926, %fixslow1440 ]
  %t3928 = musttail call fastcc i64 @"emit.internal:code_1191"(i64 %self, i64 1, i64 %t3927, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3928
else1438:
  %t3929 = and i64 %self, -8
  %t3930 = inttoptr i64 %t3929 to ptr
  %t3931 = getelementptr i64, ptr %t3930, i64 2
  %t3932 = load i64, ptr %t3931
  ret i64 %t3932
}

define fastcc i64 @"emit.internal:code:rd-resolve"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3933 = icmp eq i64 %argc, 3
  br i1 %t3933, label %argok1443, label %arityerr1442
arityerr1442:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.231)
  unreachable
argok1443:
  %t3934 = load i64, ptr @"emit.internal:rd-placeholder?"
  call void @rt_check_callable(i64 %t3934)
  %t3935 = and i64 %t3934, -8
  %t3936 = inttoptr i64 %t3935 to ptr
  %t3937 = load i64, ptr %t3936
  %t3938 = inttoptr i64 %t3937 to ptr
  %t3939 = call fastcc i64%t3938(i64 %t3934, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3940 = icmp ne i64 %t3939, 1
  br i1 %t3940, label %then1444, label %else1445
then1444:
  %t3941 = load i64, ptr @"emit.internal:rd-placeholder-entry"
  call void @rt_check_callable(i64 %t3941)
  %t3942 = and i64 %t3941, -8
  %t3943 = inttoptr i64 %t3942 to ptr
  %t3944 = load i64, ptr %t3943
  %t3945 = inttoptr i64 %t3944 to ptr
  %t3946 = call fastcc i64%t3945(i64 %t3941, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3947 = call i64 @rt_cdr(i64 %t3946)
  %t3948 = call i64 @rt_vector_ref(i64 %t3947, i64 8)
  %t3949 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t3949)
  %t3950 = and i64 %t3949, -8
  %t3951 = inttoptr i64 %t3950 to ptr
  %t3952 = load i64, ptr %t3951
  %t3953 = inttoptr i64 %t3952 to ptr
  %t3954 = musttail call fastcc i64 %t3953(i64 %t3949, i64 3, i64 %a0, i64 %t3948, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3954
else1445:
  %t3955 = call i64 @rt_pair_p(i64 %a1)
  %t3956 = icmp ne i64 %t3955, 1
  br i1 %t3956, label %then1446, label %else1447
then1446:
  %t3957 = load i64, ptr @"emit.internal:rd-seen?"
  call void @rt_check_callable(i64 %t3957)
  %t3958 = and i64 %t3957, -8
  %t3959 = inttoptr i64 %t3958 to ptr
  %t3960 = load i64, ptr %t3959
  %t3961 = inttoptr i64 %t3960 to ptr
  %t3962 = call fastcc i64%t3961(i64 %t3957, i64 2, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3963 = icmp ne i64 %t3962, 1
  br i1 %t3963, label %then1448, label %else1449
then1448:
  ret i64 %a1
else1449:
  %t3964 = call i64 @rt_cons(i64 %a1, i64 %a2)
  %t3965 = call i64 @rt_car(i64 %a1)
  %t3966 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t3966)
  %t3967 = and i64 %t3966, -8
  %t3968 = inttoptr i64 %t3967 to ptr
  %t3969 = load i64, ptr %t3968
  %t3970 = inttoptr i64 %t3969 to ptr
  %t3971 = call fastcc i64%t3970(i64 %t3966, i64 3, i64 %a0, i64 %t3965, i64 %t3964, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3972 = call i64 @rt_set_car(i64 %a1, i64 %t3971)
  %t3973 = call i64 @rt_cdr(i64 %a1)
  %t3974 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t3974)
  %t3975 = and i64 %t3974, -8
  %t3976 = inttoptr i64 %t3975 to ptr
  %t3977 = load i64, ptr %t3976
  %t3978 = inttoptr i64 %t3977 to ptr
  %t3979 = call fastcc i64%t3978(i64 %t3974, i64 3, i64 %a0, i64 %t3973, i64 %t3964, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3980 = call i64 @rt_set_cdr(i64 %a1, i64 %t3979)
  ret i64 %a1
else1447:
  %t3981 = call i64 @rt_vector_p(i64 %a1)
  %t3982 = icmp ne i64 %t3981, 1
  br i1 %t3982, label %then1450, label %else1451
then1450:
  %t3983 = load i64, ptr @"emit.internal:rd-seen?"
  call void @rt_check_callable(i64 %t3983)
  %t3984 = and i64 %t3983, -8
  %t3985 = inttoptr i64 %t3984 to ptr
  %t3986 = load i64, ptr %t3985
  %t3987 = inttoptr i64 %t3986 to ptr
  %t3988 = call fastcc i64%t3987(i64 %t3983, i64 2, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3989 = icmp ne i64 %t3988, 1
  br i1 %t3989, label %then1452, label %else1453
then1452:
  ret i64 %a1
else1453:
  %t3990 = call i64 @rt_cons(i64 %a1, i64 %a2)
  %t3991 = call i64 @rt_vector_length(i64 %a1)
  %t3992 = call ptr @rt_alloc_words(i64 6)
  %t3993 = ptrtoint ptr %t3992 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1191" to i64), ptr %t3992
  %t3994 = or i64 %t3993, 4
  %t3995 = getelementptr i64, ptr %t3992, i64 1
  store i64 %t3991, ptr %t3995
  %t3996 = getelementptr i64, ptr %t3992, i64 2
  store i64 %a1, ptr %t3996
  %t3997 = getelementptr i64, ptr %t3992, i64 3
  store i64 %a0, ptr %t3997
  %t3998 = getelementptr i64, ptr %t3992, i64 4
  store i64 %t3990, ptr %t3998
  %t3999 = getelementptr i64, ptr %t3992, i64 5
  store i64 %t3994, ptr %t3999
  %t4000 = musttail call fastcc i64 @"emit.internal:code_1191"(i64 %t3994, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4000
else1451:
  ret i64 %a1
}

define fastcc i64 @"emit.internal:code:rd-finish"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4004 = icmp eq i64 %argc, 2
  br i1 %t4004, label %argok1455, label %arityerr1454
arityerr1454:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.233)
  unreachable
argok1455:
  %t4005 = call i64 @rt_cdr(i64 %a1)
  %t4006 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4006)
  %t4007 = and i64 %t4006, -8
  %t4008 = inttoptr i64 %t4007 to ptr
  %t4009 = load i64, ptr %t4008
  %t4010 = inttoptr i64 %t4009 to ptr
  %t4011 = call fastcc i64%t4010(i64 %t4006, i64 1, i64 %t4005, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4012 = icmp ne i64 %t4011, 1
  br i1 %t4012, label %then1456, label %else1457
then1456:
  br label %merge1458
else1457:
  %t4013 = call i64 @rt_vector_ref(i64 %a0, i64 8)
  %t4014 = call i64 @rt_null_p(i64 %t4013)
  br label %merge1458
merge1458:
  %t4015 = phi i64 [ %t4011, %then1456 ], [ %t4014, %else1457 ]
  %t4016 = icmp ne i64 %t4015, 1
  br i1 %t4016, label %then1459, label %else1460
then1459:
  ret i64 %a1
else1460:
  %t4017 = call i64 @rt_car(i64 %a1)
  %t4018 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t4018)
  %t4019 = and i64 %t4018, -8
  %t4020 = inttoptr i64 %t4019 to ptr
  %t4021 = load i64, ptr %t4020
  %t4022 = inttoptr i64 %t4021 to ptr
  %t4023 = call fastcc i64%t4022(i64 %t4018, i64 3, i64 %a0, i64 %t4017, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4024 = call i64 @rt_cdr(i64 %a1)
  %t4025 = call i64 @rt_cons(i64 %t4023, i64 %t4024)
  ret i64 %t4025
}

define fastcc i64 @"emit.internal:code:rd-label"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4029 = icmp eq i64 %argc, 4
  br i1 %t4029, label %argok1462, label %arityerr1461
arityerr1461:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.235)
  unreachable
argok1462:
  %t4030 = load i64, ptr @"emit.internal:rd-label-scan"
  call void @rt_check_callable(i64 %t4030)
  %t4031 = and i64 %t4030, -8
  %t4032 = inttoptr i64 %t4031 to ptr
  %t4033 = load i64, ptr %t4032
  %t4034 = inttoptr i64 %t4033 to ptr
  %t4035 = call fastcc i64%t4034(i64 %t4030, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4036 = or i64 %a1, %t4035
  %t4037 = and i64 %t4036, 7
  %t4038 = icmp eq i64 %t4037, 0
  br i1 %t4038, label %fixfast1463, label %fixslow1464
fixfast1463:
  %t4039 = icmp slt i64 %a1, %t4035
  %t4040 = select i1 %t4039, i64 257, i64 1
  br label %fixmerge1465
fixslow1464:
  %t4041 = call i64 @rt_lt(i64 %a1, i64 %t4035)
  br label %fixmerge1465
fixmerge1465:
  %t4042 = phi i64 [ %t4040, %fixfast1463 ], [ %t4041, %fixslow1464 ]
  %t4043 = icmp ne i64 %t4042, 1
  br i1 %t4043, label %then1466, label %else1467
then1466:
  br label %merge1468
else1467:
  %t4044 = or i64 %t4035, %a1
  %t4045 = and i64 %t4044, 7
  %t4046 = icmp eq i64 %t4045, 0
  br i1 %t4046, label %fixfast1469, label %fixslow1470
fixfast1469:
  %t4047 = icmp eq i64 %t4035, %a1
  %t4048 = select i1 %t4047, i64 257, i64 1
  br label %fixmerge1471
fixslow1470:
  %t4049 = call i64 @rt_num_eq(i64 %t4035, i64 %a1)
  br label %fixmerge1471
fixmerge1471:
  %t4050 = phi i64 [ %t4048, %fixfast1469 ], [ %t4049, %fixslow1470 ]
  br label %merge1468
merge1468:
  %t4051 = phi i64 [ 257, %then1466 ], [ %t4050, %fixmerge1471 ]
  %t4052 = icmp ne i64 %t4051, 1
  br i1 %t4052, label %then1472, label %else1473
then1472:
  %t4053 = load i64, ptr @.sym.slot.237
  %t4054 = icmp eq i64 %t4053, 0
  br i1 %t4054, label %intern1474, label %interned1475
intern1474:
  %t4055 = call i64 @rt_intern(ptr @.str.sym.236)
  store i64 %t4055, ptr @.sym.slot.237
  br label %interned1475
interned1475:
  %t4056 = phi i64 [ %t4053, %then1472 ], [ %t4055, %intern1474 ]
  %t4057 = or i64 %a2, 8
  %t4058 = and i64 %t4057, 7
  %t4059 = icmp eq i64 %t4058, 0
  br i1 %t4059, label %fixfast1476, label %fixslow1477
fixfast1476:
  %t4060 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4061 = extractvalue {i64, i1} %t4060, 0
  %t4062 = extractvalue {i64, i1} %t4060, 1
  br i1 %t4062, label %fixslow1477, label %fixmerge1478
fixslow1477:
  %t4063 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1478
fixmerge1478:
  %t4064 = phi i64 [ %t4061, %fixfast1476 ], [ %t4063, %fixslow1477 ]
  %t4065 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4065)
  %t4066 = and i64 %t4065, -8
  %t4067 = inttoptr i64 %t4066 to ptr
  %t4068 = load i64, ptr %t4067
  %t4069 = inttoptr i64 %t4068 to ptr
  %t4070 = musttail call fastcc i64 %t4069(i64 %t4065, i64 2, i64 %t4056, i64 %t4064, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4070
else1473:
  %t4071 = load i64, ptr @"emit.internal:rd-digits"
  call void @rt_check_callable(i64 %t4071)
  %t4072 = and i64 %t4071, -8
  %t4073 = inttoptr i64 %t4072 to ptr
  %t4074 = load i64, ptr %t4073
  %t4075 = inttoptr i64 %t4074 to ptr
  %t4076 = call fastcc i64%t4075(i64 %t4071, i64 4, i64 %a0, i64 %a2, i64 %t4035, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4077 = call i64 @rt_string_ref(i64 %a0, i64 %t4035)
  %t4078 = call i64 @rt_char_to_integer(i64 %t4077)
  %t4079 = load i64, ptr @"emit.internal:rd-label-find"
  call void @rt_check_callable(i64 %t4079)
  %t4080 = and i64 %t4079, -8
  %t4081 = inttoptr i64 %t4080 to ptr
  %t4082 = load i64, ptr %t4081
  %t4083 = inttoptr i64 %t4082 to ptr
  %t4084 = call fastcc i64%t4083(i64 %t4079, i64 2, i64 %a3, i64 %t4076, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4085 = or i64 %t4078, 488
  %t4086 = and i64 %t4085, 7
  %t4087 = icmp eq i64 %t4086, 0
  br i1 %t4087, label %fixfast1479, label %fixslow1480
fixfast1479:
  %t4088 = icmp eq i64 %t4078, 488
  %t4089 = select i1 %t4088, i64 257, i64 1
  br label %fixmerge1481
fixslow1480:
  %t4090 = call i64 @rt_num_eq(i64 %t4078, i64 488)
  br label %fixmerge1481
fixmerge1481:
  %t4091 = phi i64 [ %t4089, %fixfast1479 ], [ %t4090, %fixslow1480 ]
  %t4092 = icmp ne i64 %t4091, 1
  br i1 %t4092, label %then1482, label %else1483
then1482:
  %t4093 = icmp ne i64 %t4084, 1
  br i1 %t4093, label %then1484, label %else1485
then1484:
  %t4094 = load i64, ptr @.sym.slot.239
  %t4095 = icmp eq i64 %t4094, 0
  br i1 %t4095, label %intern1486, label %interned1487
intern1486:
  %t4096 = call i64 @rt_intern(ptr @.str.sym.238)
  store i64 %t4096, ptr @.sym.slot.239
  br label %interned1487
interned1487:
  %t4097 = phi i64 [ %t4094, %then1484 ], [ %t4096, %intern1486 ]
  %t4098 = or i64 %a2, 8
  %t4099 = and i64 %t4098, 7
  %t4100 = icmp eq i64 %t4099, 0
  br i1 %t4100, label %fixfast1488, label %fixslow1489
fixfast1488:
  %t4101 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4102 = extractvalue {i64, i1} %t4101, 0
  %t4103 = extractvalue {i64, i1} %t4101, 1
  br i1 %t4103, label %fixslow1489, label %fixmerge1490
fixslow1489:
  %t4104 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1490
fixmerge1490:
  %t4105 = phi i64 [ %t4102, %fixfast1488 ], [ %t4104, %fixslow1489 ]
  %t4106 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4106)
  %t4107 = and i64 %t4106, -8
  %t4108 = inttoptr i64 %t4107 to ptr
  %t4109 = load i64, ptr %t4108
  %t4110 = inttoptr i64 %t4109 to ptr
  %t4111 = musttail call fastcc i64 %t4110(i64 %t4106, i64 2, i64 %t4097, i64 %t4105, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4111
else1485:
  %t4112 = load i64, ptr @"emit.internal:rd-label-add!"
  call void @rt_check_callable(i64 %t4112)
  %t4113 = and i64 %t4112, -8
  %t4114 = inttoptr i64 %t4113 to ptr
  %t4115 = load i64, ptr %t4114
  %t4116 = inttoptr i64 %t4115 to ptr
  %t4117 = call fastcc i64%t4116(i64 %t4112, i64 2, i64 %a3, i64 %t4076, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4118 = or i64 %t4035, 8
  %t4119 = and i64 %t4118, 7
  %t4120 = icmp eq i64 %t4119, 0
  br i1 %t4120, label %fixfast1491, label %fixslow1492
fixfast1491:
  %t4121 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4035, i64 8)
  %t4122 = extractvalue {i64, i1} %t4121, 0
  %t4123 = extractvalue {i64, i1} %t4121, 1
  br i1 %t4123, label %fixslow1492, label %fixmerge1493
fixslow1492:
  %t4124 = call i64 @rt_add(i64 %t4035, i64 8)
  br label %fixmerge1493
fixmerge1493:
  %t4125 = phi i64 [ %t4122, %fixfast1491 ], [ %t4124, %fixslow1492 ]
  %t4126 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4126)
  %t4127 = and i64 %t4126, -8
  %t4128 = inttoptr i64 %t4127 to ptr
  %t4129 = load i64, ptr %t4128
  %t4130 = inttoptr i64 %t4129 to ptr
  %t4131 = call fastcc i64%t4130(i64 %t4126, i64 4, i64 %a0, i64 %a1, i64 %t4125, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4132 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t4132)
  %t4133 = and i64 %t4132, -8
  %t4134 = inttoptr i64 %t4133 to ptr
  %t4135 = load i64, ptr %t4134
  %t4136 = inttoptr i64 %t4135 to ptr
  %t4137 = call fastcc i64%t4136(i64 %t4132, i64 4, i64 %a0, i64 %a1, i64 %t4131, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4138 = call i64 @rt_cdr(i64 %t4137)
  %t4139 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4139)
  %t4140 = and i64 %t4139, -8
  %t4141 = inttoptr i64 %t4140 to ptr
  %t4142 = load i64, ptr %t4141
  %t4143 = inttoptr i64 %t4142 to ptr
  %t4144 = call fastcc i64%t4143(i64 %t4139, i64 1, i64 %t4138, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4145 = icmp ne i64 %t4144, 1
  br i1 %t4145, label %then1494, label %else1495
then1494:
  ret i64 %t4137
else1495:
  %t4146 = call i64 @rt_car(i64 %t4137)
  %t4147 = call i64 @rt_cdr(i64 %t4117)
  %t4148 = load i64, ptr @"emit.internal:rd-placeholder?"
  call void @rt_check_callable(i64 %t4148)
  %t4149 = and i64 %t4148, -8
  %t4150 = inttoptr i64 %t4149 to ptr
  %t4151 = load i64, ptr %t4150
  %t4152 = inttoptr i64 %t4151 to ptr
  %t4153 = call fastcc i64%t4152(i64 %t4148, i64 2, i64 %a3, i64 %t4146, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4154 = icmp ne i64 %t4153, 1
  br i1 %t4154, label %then1496, label %else1497
then1496:
  %t4155 = load i64, ptr @"emit.internal:rd-placeholder-entry"
  call void @rt_check_callable(i64 %t4155)
  %t4156 = and i64 %t4155, -8
  %t4157 = inttoptr i64 %t4156 to ptr
  %t4158 = load i64, ptr %t4157
  %t4159 = inttoptr i64 %t4158 to ptr
  %t4160 = call fastcc i64%t4159(i64 %t4155, i64 1, i64 %t4146, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4161 = call i64 @rt_eq_p(i64 %t4160, i64 %t4117)
  br label %merge1498
else1497:
  br label %merge1498
merge1498:
  %t4162 = phi i64 [ %t4161, %then1496 ], [ 1, %else1497 ]
  %t4163 = icmp ne i64 %t4162, 1
  br i1 %t4163, label %then1499, label %else1500
then1499:
  %t4164 = load i64, ptr @.sym.slot.241
  %t4165 = icmp eq i64 %t4164, 0
  br i1 %t4165, label %intern1501, label %interned1502
intern1501:
  %t4166 = call i64 @rt_intern(ptr @.str.sym.240)
  store i64 %t4166, ptr @.sym.slot.241
  br label %interned1502
interned1502:
  %t4167 = phi i64 [ %t4164, %then1499 ], [ %t4166, %intern1501 ]
  %t4168 = or i64 %a2, 8
  %t4169 = and i64 %t4168, 7
  %t4170 = icmp eq i64 %t4169, 0
  br i1 %t4170, label %fixfast1503, label %fixslow1504
fixfast1503:
  %t4171 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4172 = extractvalue {i64, i1} %t4171, 0
  %t4173 = extractvalue {i64, i1} %t4171, 1
  br i1 %t4173, label %fixslow1504, label %fixmerge1505
fixslow1504:
  %t4174 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1505
fixmerge1505:
  %t4175 = phi i64 [ %t4172, %fixfast1503 ], [ %t4174, %fixslow1504 ]
  %t4176 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4176)
  %t4177 = and i64 %t4176, -8
  %t4178 = inttoptr i64 %t4177 to ptr
  %t4179 = load i64, ptr %t4178
  %t4180 = inttoptr i64 %t4179 to ptr
  %t4181 = musttail call fastcc i64 %t4180(i64 %t4176, i64 2, i64 %t4167, i64 %t4175, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4181
else1500:
  %t4182 = load i64, ptr @.sym.slot.243
  %t4183 = icmp eq i64 %t4182, 0
  br i1 %t4183, label %intern1506, label %interned1507
intern1506:
  %t4184 = call i64 @rt_intern(ptr @.str.sym.242)
  store i64 %t4184, ptr @.sym.slot.243
  br label %interned1507
interned1507:
  %t4185 = phi i64 [ %t4182, %else1500 ], [ %t4184, %intern1506 ]
  %t4186 = call i64 @rt_vector_set(i64 %t4147, i64 0, i64 %t4185)
  %t4187 = call i64 @rt_vector_set(i64 %t4147, i64 8, i64 %t4146)
  ret i64 %t4137
else1483:
  %t4188 = or i64 %t4078, 280
  %t4189 = and i64 %t4188, 7
  %t4190 = icmp eq i64 %t4189, 0
  br i1 %t4190, label %fixfast1508, label %fixslow1509
fixfast1508:
  %t4191 = icmp eq i64 %t4078, 280
  %t4192 = select i1 %t4191, i64 257, i64 1
  br label %fixmerge1510
fixslow1509:
  %t4193 = call i64 @rt_num_eq(i64 %t4078, i64 280)
  br label %fixmerge1510
fixmerge1510:
  %t4194 = phi i64 [ %t4192, %fixfast1508 ], [ %t4193, %fixslow1509 ]
  %t4195 = icmp ne i64 %t4194, 1
  br i1 %t4195, label %then1511, label %else1512
then1511:
  %t4196 = or i64 %t4035, 8
  %t4197 = and i64 %t4196, 7
  %t4198 = icmp eq i64 %t4197, 0
  br i1 %t4198, label %fixfast1513, label %fixslow1514
fixfast1513:
  %t4199 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4035, i64 8)
  %t4200 = extractvalue {i64, i1} %t4199, 0
  %t4201 = extractvalue {i64, i1} %t4199, 1
  br i1 %t4201, label %fixslow1514, label %fixmerge1515
fixslow1514:
  %t4202 = call i64 @rt_add(i64 %t4035, i64 8)
  br label %fixmerge1515
fixmerge1515:
  %t4203 = phi i64 [ %t4200, %fixfast1513 ], [ %t4202, %fixslow1514 ]
  %t4204 = or i64 %t4203, %a1
  %t4205 = and i64 %t4204, 7
  %t4206 = icmp eq i64 %t4205, 0
  br i1 %t4206, label %fixfast1516, label %fixslow1517
fixfast1516:
  %t4207 = icmp slt i64 %t4203, %a1
  %t4208 = select i1 %t4207, i64 257, i64 1
  br label %fixmerge1518
fixslow1517:
  %t4209 = call i64 @rt_lt(i64 %t4203, i64 %a1)
  br label %fixmerge1518
fixmerge1518:
  %t4210 = phi i64 [ %t4208, %fixfast1516 ], [ %t4209, %fixslow1517 ]
  %t4211 = icmp ne i64 %t4210, 1
  br i1 %t4211, label %then1519, label %else1520
then1519:
  %t4212 = or i64 %t4035, 8
  %t4213 = and i64 %t4212, 7
  %t4214 = icmp eq i64 %t4213, 0
  br i1 %t4214, label %fixfast1522, label %fixslow1523
fixfast1522:
  %t4215 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4035, i64 8)
  %t4216 = extractvalue {i64, i1} %t4215, 0
  %t4217 = extractvalue {i64, i1} %t4215, 1
  br i1 %t4217, label %fixslow1523, label %fixmerge1524
fixslow1523:
  %t4218 = call i64 @rt_add(i64 %t4035, i64 8)
  br label %fixmerge1524
fixmerge1524:
  %t4219 = phi i64 [ %t4216, %fixfast1522 ], [ %t4218, %fixslow1523 ]
  %t4220 = call i64 @rt_string_ref(i64 %a0, i64 %t4219)
  %t4221 = load i64, ptr @"emit.internal:rd-delim?"
  call void @rt_check_callable(i64 %t4221)
  %t4222 = and i64 %t4221, -8
  %t4223 = inttoptr i64 %t4222 to ptr
  %t4224 = load i64, ptr %t4223
  %t4225 = inttoptr i64 %t4224 to ptr
  %t4226 = call fastcc i64%t4225(i64 %t4221, i64 1, i64 %t4220, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4227 = call i64 @rt_not(i64 %t4226)
  br label %merge1521
else1520:
  br label %merge1521
merge1521:
  %t4228 = phi i64 [ %t4227, %fixmerge1524 ], [ 1, %else1520 ]
  %t4229 = icmp ne i64 %t4228, 1
  br i1 %t4229, label %then1525, label %else1526
then1525:
  %t4230 = load i64, ptr @.sym.slot.237
  %t4231 = icmp eq i64 %t4230, 0
  br i1 %t4231, label %intern1527, label %interned1528
intern1527:
  %t4232 = call i64 @rt_intern(ptr @.str.sym.236)
  store i64 %t4232, ptr @.sym.slot.237
  br label %interned1528
interned1528:
  %t4233 = phi i64 [ %t4230, %then1525 ], [ %t4232, %intern1527 ]
  %t4234 = or i64 %a2, 8
  %t4235 = and i64 %t4234, 7
  %t4236 = icmp eq i64 %t4235, 0
  br i1 %t4236, label %fixfast1529, label %fixslow1530
fixfast1529:
  %t4237 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4238 = extractvalue {i64, i1} %t4237, 0
  %t4239 = extractvalue {i64, i1} %t4237, 1
  br i1 %t4239, label %fixslow1530, label %fixmerge1531
fixslow1530:
  %t4240 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1531
fixmerge1531:
  %t4241 = phi i64 [ %t4238, %fixfast1529 ], [ %t4240, %fixslow1530 ]
  %t4242 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4242)
  %t4243 = and i64 %t4242, -8
  %t4244 = inttoptr i64 %t4243 to ptr
  %t4245 = load i64, ptr %t4244
  %t4246 = inttoptr i64 %t4245 to ptr
  %t4247 = musttail call fastcc i64 %t4246(i64 %t4242, i64 2, i64 %t4233, i64 %t4241, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4247
else1526:
  %t4248 = icmp ne i64 %t4084, 1
  br i1 %t4248, label %then1532, label %else1533
then1532:
  %t4249 = call i64 @rt_cdr(i64 %t4084)
  %t4250 = call i64 @rt_vector_ref(i64 %t4249, i64 0)
  %t4251 = load i64, ptr @.sym.slot.217
  %t4252 = icmp eq i64 %t4251, 0
  br i1 %t4252, label %intern1534, label %interned1535
intern1534:
  %t4253 = call i64 @rt_intern(ptr @.str.sym.216)
  store i64 %t4253, ptr @.sym.slot.217
  br label %interned1535
interned1535:
  %t4254 = phi i64 [ %t4251, %then1532 ], [ %t4253, %intern1534 ]
  %t4255 = call i64 @rt_eq_p(i64 %t4250, i64 %t4254)
  %t4256 = icmp ne i64 %t4255, 1
  br i1 %t4256, label %then1536, label %else1537
then1536:
  %t4257 = load i64, ptr @"emit.internal:rd-placeholder"
  call void @rt_check_callable(i64 %t4257)
  %t4258 = and i64 %t4257, -8
  %t4259 = inttoptr i64 %t4258 to ptr
  %t4260 = load i64, ptr %t4259
  %t4261 = inttoptr i64 %t4260 to ptr
  %t4262 = call fastcc i64%t4261(i64 %t4257, i64 2, i64 %a3, i64 %t4084, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4263 = or i64 %t4035, 8
  %t4264 = and i64 %t4263, 7
  %t4265 = icmp eq i64 %t4264, 0
  br i1 %t4265, label %fixfast1538, label %fixslow1539
fixfast1538:
  %t4266 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4035, i64 8)
  %t4267 = extractvalue {i64, i1} %t4266, 0
  %t4268 = extractvalue {i64, i1} %t4266, 1
  br i1 %t4268, label %fixslow1539, label %fixmerge1540
fixslow1539:
  %t4269 = call i64 @rt_add(i64 %t4035, i64 8)
  br label %fixmerge1540
fixmerge1540:
  %t4270 = phi i64 [ %t4267, %fixfast1538 ], [ %t4269, %fixslow1539 ]
  %t4271 = call i64 @rt_cons(i64 %t4262, i64 %t4270)
  ret i64 %t4271
else1537:
  %t4272 = call i64 @rt_vector_ref(i64 %t4249, i64 8)
  %t4273 = or i64 %t4035, 8
  %t4274 = and i64 %t4273, 7
  %t4275 = icmp eq i64 %t4274, 0
  br i1 %t4275, label %fixfast1541, label %fixslow1542
fixfast1541:
  %t4276 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4035, i64 8)
  %t4277 = extractvalue {i64, i1} %t4276, 0
  %t4278 = extractvalue {i64, i1} %t4276, 1
  br i1 %t4278, label %fixslow1542, label %fixmerge1543
fixslow1542:
  %t4279 = call i64 @rt_add(i64 %t4035, i64 8)
  br label %fixmerge1543
fixmerge1543:
  %t4280 = phi i64 [ %t4277, %fixfast1541 ], [ %t4279, %fixslow1542 ]
  %t4281 = call i64 @rt_cons(i64 %t4272, i64 %t4280)
  ret i64 %t4281
else1533:
  %t4282 = load i64, ptr @.sym.slot.245
  %t4283 = icmp eq i64 %t4282, 0
  br i1 %t4283, label %intern1544, label %interned1545
intern1544:
  %t4284 = call i64 @rt_intern(ptr @.str.sym.244)
  store i64 %t4284, ptr @.sym.slot.245
  br label %interned1545
interned1545:
  %t4285 = phi i64 [ %t4282, %else1533 ], [ %t4284, %intern1544 ]
  %t4286 = or i64 %a2, 8
  %t4287 = and i64 %t4286, 7
  %t4288 = icmp eq i64 %t4287, 0
  br i1 %t4288, label %fixfast1546, label %fixslow1547
fixfast1546:
  %t4289 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4290 = extractvalue {i64, i1} %t4289, 0
  %t4291 = extractvalue {i64, i1} %t4289, 1
  br i1 %t4291, label %fixslow1547, label %fixmerge1548
fixslow1547:
  %t4292 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1548
fixmerge1548:
  %t4293 = phi i64 [ %t4290, %fixfast1546 ], [ %t4292, %fixslow1547 ]
  %t4294 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4294)
  %t4295 = and i64 %t4294, -8
  %t4296 = inttoptr i64 %t4295 to ptr
  %t4297 = load i64, ptr %t4296
  %t4298 = inttoptr i64 %t4297 to ptr
  %t4299 = musttail call fastcc i64 %t4298(i64 %t4294, i64 2, i64 %t4285, i64 %t4293, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4299
else1512:
  %t4300 = load i64, ptr @.sym.slot.237
  %t4301 = icmp eq i64 %t4300, 0
  br i1 %t4301, label %intern1549, label %interned1550
intern1549:
  %t4302 = call i64 @rt_intern(ptr @.str.sym.236)
  store i64 %t4302, ptr @.sym.slot.237
  br label %interned1550
interned1550:
  %t4303 = phi i64 [ %t4300, %else1512 ], [ %t4302, %intern1549 ]
  %t4304 = or i64 %a2, 8
  %t4305 = and i64 %t4304, 7
  %t4306 = icmp eq i64 %t4305, 0
  br i1 %t4306, label %fixfast1551, label %fixslow1552
fixfast1551:
  %t4307 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4308 = extractvalue {i64, i1} %t4307, 0
  %t4309 = extractvalue {i64, i1} %t4307, 1
  br i1 %t4309, label %fixslow1552, label %fixmerge1553
fixslow1552:
  %t4310 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1553
fixmerge1553:
  %t4311 = phi i64 [ %t4308, %fixfast1551 ], [ %t4310, %fixslow1552 ]
  %t4312 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4312)
  %t4313 = and i64 %t4312, -8
  %t4314 = inttoptr i64 %t4313 to ptr
  %t4315 = load i64, ptr %t4314
  %t4316 = inttoptr i64 %t4315 to ptr
  %t4317 = musttail call fastcc i64 %t4316(i64 %t4312, i64 2, i64 %t4303, i64 %t4311, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4317
}

define fastcc i64 @"emit.internal:code:rd-hash"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4321 = icmp eq i64 %argc, 4
  br i1 %t4321, label %argok1555, label %arityerr1554
arityerr1554:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.247)
  unreachable
argok1555:
  %t4322 = or i64 %a1, %a2
  %t4323 = and i64 %t4322, 7
  %t4324 = icmp eq i64 %t4323, 0
  br i1 %t4324, label %fixfast1556, label %fixslow1557
fixfast1556:
  %t4325 = icmp slt i64 %a1, %a2
  %t4326 = select i1 %t4325, i64 257, i64 1
  br label %fixmerge1558
fixslow1557:
  %t4327 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge1558
fixmerge1558:
  %t4328 = phi i64 [ %t4326, %fixfast1556 ], [ %t4327, %fixslow1557 ]
  %t4329 = icmp ne i64 %t4328, 1
  br i1 %t4329, label %then1559, label %else1560
then1559:
  br label %merge1561
else1560:
  %t4330 = or i64 %a1, %a2
  %t4331 = and i64 %t4330, 7
  %t4332 = icmp eq i64 %t4331, 0
  br i1 %t4332, label %fixfast1562, label %fixslow1563
fixfast1562:
  %t4333 = icmp eq i64 %a1, %a2
  %t4334 = select i1 %t4333, i64 257, i64 1
  br label %fixmerge1564
fixslow1563:
  %t4335 = call i64 @rt_num_eq(i64 %a1, i64 %a2)
  br label %fixmerge1564
fixmerge1564:
  %t4336 = phi i64 [ %t4334, %fixfast1562 ], [ %t4335, %fixslow1563 ]
  br label %merge1561
merge1561:
  %t4337 = phi i64 [ 257, %then1559 ], [ %t4336, %fixmerge1564 ]
  %t4338 = icmp ne i64 %t4337, 1
  br i1 %t4338, label %then1565, label %else1566
then1565:
  %t4339 = load i64, ptr @.sym.slot.249
  %t4340 = icmp eq i64 %t4339, 0
  br i1 %t4340, label %intern1567, label %interned1568
intern1567:
  %t4341 = call i64 @rt_intern(ptr @.str.sym.248)
  store i64 %t4341, ptr @.sym.slot.249
  br label %interned1568
interned1568:
  %t4342 = phi i64 [ %t4339, %then1565 ], [ %t4341, %intern1567 ]
  %t4343 = or i64 %a2, 8
  %t4344 = and i64 %t4343, 7
  %t4345 = icmp eq i64 %t4344, 0
  br i1 %t4345, label %fixfast1569, label %fixslow1570
fixfast1569:
  %t4346 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4347 = extractvalue {i64, i1} %t4346, 0
  %t4348 = extractvalue {i64, i1} %t4346, 1
  br i1 %t4348, label %fixslow1570, label %fixmerge1571
fixslow1570:
  %t4349 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1571
fixmerge1571:
  %t4350 = phi i64 [ %t4347, %fixfast1569 ], [ %t4349, %fixslow1570 ]
  %t4351 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4351)
  %t4352 = and i64 %t4351, -8
  %t4353 = inttoptr i64 %t4352 to ptr
  %t4354 = load i64, ptr %t4353
  %t4355 = inttoptr i64 %t4354 to ptr
  %t4356 = musttail call fastcc i64 %t4355(i64 %t4351, i64 2, i64 %t4342, i64 %t4350, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4356
else1566:
  %t4357 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t4358 = call i64 @rt_char_to_integer(i64 %t4357)
  %t4359 = or i64 %t4358, 928
  %t4360 = and i64 %t4359, 7
  %t4361 = icmp eq i64 %t4360, 0
  br i1 %t4361, label %fixfast1572, label %fixslow1573
fixfast1572:
  %t4362 = icmp eq i64 %t4358, 928
  %t4363 = select i1 %t4362, i64 257, i64 1
  br label %fixmerge1574
fixslow1573:
  %t4364 = call i64 @rt_num_eq(i64 %t4358, i64 928)
  br label %fixmerge1574
fixmerge1574:
  %t4365 = phi i64 [ %t4363, %fixfast1572 ], [ %t4364, %fixslow1573 ]
  %t4366 = icmp ne i64 %t4365, 1
  br i1 %t4366, label %then1575, label %else1576
then1575:
  br label %merge1577
else1576:
  %t4367 = or i64 %t4358, 816
  %t4368 = and i64 %t4367, 7
  %t4369 = icmp eq i64 %t4368, 0
  br i1 %t4369, label %fixfast1578, label %fixslow1579
fixfast1578:
  %t4370 = icmp eq i64 %t4358, 816
  %t4371 = select i1 %t4370, i64 257, i64 1
  br label %fixmerge1580
fixslow1579:
  %t4372 = call i64 @rt_num_eq(i64 %t4358, i64 816)
  br label %fixmerge1580
fixmerge1580:
  %t4373 = phi i64 [ %t4371, %fixfast1578 ], [ %t4372, %fixslow1579 ]
  br label %merge1577
merge1577:
  %t4374 = phi i64 [ 257, %then1575 ], [ %t4373, %fixmerge1580 ]
  %t4375 = icmp ne i64 %t4374, 1
  br i1 %t4375, label %then1581, label %else1582
then1581:
  %t4376 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t4376)
  %t4377 = and i64 %t4376, -8
  %t4378 = inttoptr i64 %t4377 to ptr
  %t4379 = load i64, ptr %t4378
  %t4380 = inttoptr i64 %t4379 to ptr
  %t4381 = call fastcc i64%t4380(i64 %t4376, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4382 = call i64 @rt_substring(i64 %a0, i64 %a2, i64 %t4381)
  %t4383 = ptrtoint ptr @.str.obj.251 to i64
  %t4384 = or i64 %t4383, 7
  %t4385 = call i64 @rt_string_eq(i64 %t4382, i64 %t4384)
  %t4386 = icmp ne i64 %t4385, 1
  br i1 %t4386, label %then1583, label %else1584
then1583:
  %t4387 = or i64 %a2, 8
  %t4388 = and i64 %t4387, 7
  %t4389 = icmp eq i64 %t4388, 0
  br i1 %t4389, label %fixfast1585, label %fixslow1586
fixfast1585:
  %t4390 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4391 = extractvalue {i64, i1} %t4390, 0
  %t4392 = extractvalue {i64, i1} %t4390, 1
  br i1 %t4392, label %fixslow1586, label %fixmerge1587
fixslow1586:
  %t4393 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1587
fixmerge1587:
  %t4394 = phi i64 [ %t4391, %fixfast1585 ], [ %t4393, %fixslow1586 ]
  %t4395 = call i64 @rt_cons(i64 257, i64 %t4394)
  ret i64 %t4395
else1584:
  %t4396 = ptrtoint ptr @.str.obj.253 to i64
  %t4397 = or i64 %t4396, 7
  %t4398 = call i64 @rt_string_eq(i64 %t4382, i64 %t4397)
  %t4399 = icmp ne i64 %t4398, 1
  br i1 %t4399, label %then1588, label %else1589
then1588:
  %t4400 = or i64 %a2, 32
  %t4401 = and i64 %t4400, 7
  %t4402 = icmp eq i64 %t4401, 0
  br i1 %t4402, label %fixfast1590, label %fixslow1591
fixfast1590:
  %t4403 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 32)
  %t4404 = extractvalue {i64, i1} %t4403, 0
  %t4405 = extractvalue {i64, i1} %t4403, 1
  br i1 %t4405, label %fixslow1591, label %fixmerge1592
fixslow1591:
  %t4406 = call i64 @rt_add(i64 %a2, i64 32)
  br label %fixmerge1592
fixmerge1592:
  %t4407 = phi i64 [ %t4404, %fixfast1590 ], [ %t4406, %fixslow1591 ]
  %t4408 = call i64 @rt_cons(i64 257, i64 %t4407)
  ret i64 %t4408
else1589:
  %t4409 = ptrtoint ptr @.str.obj.255 to i64
  %t4410 = or i64 %t4409, 7
  %t4411 = call i64 @rt_string_eq(i64 %t4382, i64 %t4410)
  %t4412 = icmp ne i64 %t4411, 1
  br i1 %t4412, label %then1593, label %else1594
then1593:
  %t4413 = or i64 %a2, 8
  %t4414 = and i64 %t4413, 7
  %t4415 = icmp eq i64 %t4414, 0
  br i1 %t4415, label %fixfast1595, label %fixslow1596
fixfast1595:
  %t4416 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4417 = extractvalue {i64, i1} %t4416, 0
  %t4418 = extractvalue {i64, i1} %t4416, 1
  br i1 %t4418, label %fixslow1596, label %fixmerge1597
fixslow1596:
  %t4419 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1597
fixmerge1597:
  %t4420 = phi i64 [ %t4417, %fixfast1595 ], [ %t4419, %fixslow1596 ]
  %t4421 = call i64 @rt_cons(i64 1, i64 %t4420)
  ret i64 %t4421
else1594:
  %t4422 = ptrtoint ptr @.str.obj.257 to i64
  %t4423 = or i64 %t4422, 7
  %t4424 = call i64 @rt_string_eq(i64 %t4382, i64 %t4423)
  %t4425 = icmp ne i64 %t4424, 1
  br i1 %t4425, label %then1598, label %else1599
then1598:
  %t4426 = or i64 %a2, 40
  %t4427 = and i64 %t4426, 7
  %t4428 = icmp eq i64 %t4427, 0
  br i1 %t4428, label %fixfast1600, label %fixslow1601
fixfast1600:
  %t4429 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 40)
  %t4430 = extractvalue {i64, i1} %t4429, 0
  %t4431 = extractvalue {i64, i1} %t4429, 1
  br i1 %t4431, label %fixslow1601, label %fixmerge1602
fixslow1601:
  %t4432 = call i64 @rt_add(i64 %a2, i64 40)
  br label %fixmerge1602
fixmerge1602:
  %t4433 = phi i64 [ %t4430, %fixfast1600 ], [ %t4432, %fixslow1601 ]
  %t4434 = call i64 @rt_cons(i64 1, i64 %t4433)
  ret i64 %t4434
else1599:
  %t4435 = load i64, ptr @.sym.slot.259
  %t4436 = icmp eq i64 %t4435, 0
  br i1 %t4436, label %intern1603, label %interned1604
intern1603:
  %t4437 = call i64 @rt_intern(ptr @.str.sym.258)
  store i64 %t4437, ptr @.sym.slot.259
  br label %interned1604
interned1604:
  %t4438 = phi i64 [ %t4435, %else1599 ], [ %t4437, %intern1603 ]
  %t4439 = or i64 %a2, 8
  %t4440 = and i64 %t4439, 7
  %t4441 = icmp eq i64 %t4440, 0
  br i1 %t4441, label %fixfast1605, label %fixslow1606
fixfast1605:
  %t4442 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4443 = extractvalue {i64, i1} %t4442, 0
  %t4444 = extractvalue {i64, i1} %t4442, 1
  br i1 %t4444, label %fixslow1606, label %fixmerge1607
fixslow1606:
  %t4445 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1607
fixmerge1607:
  %t4446 = phi i64 [ %t4443, %fixfast1605 ], [ %t4445, %fixslow1606 ]
  %t4447 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4447)
  %t4448 = and i64 %t4447, -8
  %t4449 = inttoptr i64 %t4448 to ptr
  %t4450 = load i64, ptr %t4449
  %t4451 = inttoptr i64 %t4450 to ptr
  %t4452 = musttail call fastcc i64 %t4451(i64 %t4447, i64 2, i64 %t4438, i64 %t4446, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4452
else1582:
  %t4453 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t4454 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t4454)
  %t4455 = and i64 %t4454, -8
  %t4456 = inttoptr i64 %t4455 to ptr
  %t4457 = load i64, ptr %t4456
  %t4458 = inttoptr i64 %t4457 to ptr
  %t4459 = call fastcc i64%t4458(i64 %t4454, i64 1, i64 %t4453, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4460 = icmp ne i64 %t4459, 1
  br i1 %t4460, label %then1608, label %else1609
then1608:
  %t4461 = load i64, ptr @"emit.internal:rd-label"
  call void @rt_check_callable(i64 %t4461)
  %t4462 = and i64 %t4461, -8
  %t4463 = inttoptr i64 %t4462 to ptr
  %t4464 = load i64, ptr %t4463
  %t4465 = inttoptr i64 %t4464 to ptr
  %t4466 = musttail call fastcc i64 %t4465(i64 %t4461, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4466
else1609:
  %t4467 = or i64 %t4358, 736
  %t4468 = and i64 %t4467, 7
  %t4469 = icmp eq i64 %t4468, 0
  br i1 %t4469, label %fixfast1610, label %fixslow1611
fixfast1610:
  %t4470 = icmp eq i64 %t4358, 736
  %t4471 = select i1 %t4470, i64 257, i64 1
  br label %fixmerge1612
fixslow1611:
  %t4472 = call i64 @rt_num_eq(i64 %t4358, i64 736)
  br label %fixmerge1612
fixmerge1612:
  %t4473 = phi i64 [ %t4471, %fixfast1610 ], [ %t4472, %fixslow1611 ]
  %t4474 = icmp ne i64 %t4473, 1
  br i1 %t4474, label %then1613, label %else1614
then1613:
  %t4475 = load i64, ptr @"emit.internal:rd-char"
  call void @rt_check_callable(i64 %t4475)
  %t4476 = and i64 %t4475, -8
  %t4477 = inttoptr i64 %t4476 to ptr
  %t4478 = load i64, ptr %t4477
  %t4479 = inttoptr i64 %t4478 to ptr
  %t4480 = musttail call fastcc i64 %t4479(i64 %t4475, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4480
else1614:
  %t4481 = or i64 %t4358, 320
  %t4482 = and i64 %t4481, 7
  %t4483 = icmp eq i64 %t4482, 0
  br i1 %t4483, label %fixfast1615, label %fixslow1616
fixfast1615:
  %t4484 = icmp eq i64 %t4358, 320
  %t4485 = select i1 %t4484, i64 257, i64 1
  br label %fixmerge1617
fixslow1616:
  %t4486 = call i64 @rt_num_eq(i64 %t4358, i64 320)
  br label %fixmerge1617
fixmerge1617:
  %t4487 = phi i64 [ %t4485, %fixfast1615 ], [ %t4486, %fixslow1616 ]
  %t4488 = icmp ne i64 %t4487, 1
  br i1 %t4488, label %then1618, label %else1619
then1618:
  %t4489 = or i64 %a2, 8
  %t4490 = and i64 %t4489, 7
  %t4491 = icmp eq i64 %t4490, 0
  br i1 %t4491, label %fixfast1620, label %fixslow1621
fixfast1620:
  %t4492 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4493 = extractvalue {i64, i1} %t4492, 0
  %t4494 = extractvalue {i64, i1} %t4492, 1
  br i1 %t4494, label %fixslow1621, label %fixmerge1622
fixslow1621:
  %t4495 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1622
fixmerge1622:
  %t4496 = phi i64 [ %t4493, %fixfast1620 ], [ %t4495, %fixslow1621 ]
  %t4497 = or i64 %a2, 8
  %t4498 = and i64 %t4497, 7
  %t4499 = icmp eq i64 %t4498, 0
  br i1 %t4499, label %fixfast1623, label %fixslow1624
fixfast1623:
  %t4500 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4501 = extractvalue {i64, i1} %t4500, 0
  %t4502 = extractvalue {i64, i1} %t4500, 1
  br i1 %t4502, label %fixslow1624, label %fixmerge1625
fixslow1624:
  %t4503 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1625
fixmerge1625:
  %t4504 = phi i64 [ %t4501, %fixfast1623 ], [ %t4503, %fixslow1624 ]
  %t4505 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t4505)
  %t4506 = and i64 %t4505, -8
  %t4507 = inttoptr i64 %t4506 to ptr
  %t4508 = load i64, ptr %t4507
  %t4509 = inttoptr i64 %t4508 to ptr
  %t4510 = call fastcc i64%t4509(i64 %t4505, i64 6, i64 %a0, i64 %a1, i64 %t4496, i64 2, i64 %a3, i64 %t4504, i64 0, i64 0, ptr null)
  %t4511 = call i64 @rt_cdr(i64 %t4510)
  %t4512 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4512)
  %t4513 = and i64 %t4512, -8
  %t4514 = inttoptr i64 %t4513 to ptr
  %t4515 = load i64, ptr %t4514
  %t4516 = inttoptr i64 %t4515 to ptr
  %t4517 = call fastcc i64%t4516(i64 %t4512, i64 1, i64 %t4511, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4518 = icmp ne i64 %t4517, 1
  br i1 %t4518, label %then1626, label %else1627
then1626:
  ret i64 %t4510
else1627:
  %t4519 = call i64 @rt_car(i64 %t4510)
  %t4520 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t4520)
  %t4521 = and i64 %t4520, -8
  %t4522 = inttoptr i64 %t4521 to ptr
  %t4523 = load i64, ptr %t4522
  %t4524 = inttoptr i64 %t4523 to ptr
  %t4525 = call fastcc i64%t4524(i64 %t4520, i64 1, i64 %t4519, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4526 = call i64 @rt_cdr(i64 %t4510)
  %t4527 = call i64 @rt_cons(i64 %t4525, i64 %t4526)
  ret i64 %t4527
else1619:
  %t4528 = or i64 %t4358, 472
  %t4529 = and i64 %t4528, 7
  %t4530 = icmp eq i64 %t4529, 0
  br i1 %t4530, label %fixfast1628, label %fixslow1629
fixfast1628:
  %t4531 = icmp eq i64 %t4358, 472
  %t4532 = select i1 %t4531, i64 257, i64 1
  br label %fixmerge1630
fixslow1629:
  %t4533 = call i64 @rt_num_eq(i64 %t4358, i64 472)
  br label %fixmerge1630
fixmerge1630:
  %t4534 = phi i64 [ %t4532, %fixfast1628 ], [ %t4533, %fixslow1629 ]
  %t4535 = icmp ne i64 %t4534, 1
  br i1 %t4535, label %then1631, label %else1632
then1631:
  %t4536 = load i64, ptr @"emit.internal:rd-state-child"
  call void @rt_check_callable(i64 %t4536)
  %t4537 = and i64 %t4536, -8
  %t4538 = inttoptr i64 %t4537 to ptr
  %t4539 = load i64, ptr %t4538
  %t4540 = inttoptr i64 %t4539 to ptr
  %t4541 = call fastcc i64%t4540(i64 %t4536, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4542 = or i64 %a2, 8
  %t4543 = and i64 %t4542, 7
  %t4544 = icmp eq i64 %t4543, 0
  br i1 %t4544, label %fixfast1633, label %fixslow1634
fixfast1633:
  %t4545 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4546 = extractvalue {i64, i1} %t4545, 0
  %t4547 = extractvalue {i64, i1} %t4545, 1
  br i1 %t4547, label %fixslow1634, label %fixmerge1635
fixslow1634:
  %t4548 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1635
fixmerge1635:
  %t4549 = phi i64 [ %t4546, %fixfast1633 ], [ %t4548, %fixslow1634 ]
  %t4550 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4550)
  %t4551 = and i64 %t4550, -8
  %t4552 = inttoptr i64 %t4551 to ptr
  %t4553 = load i64, ptr %t4552
  %t4554 = inttoptr i64 %t4553 to ptr
  %t4555 = call fastcc i64%t4554(i64 %t4550, i64 4, i64 %a0, i64 %a1, i64 %t4549, i64 %t4541, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4556 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t4556)
  %t4557 = and i64 %t4556, -8
  %t4558 = inttoptr i64 %t4557 to ptr
  %t4559 = load i64, ptr %t4558
  %t4560 = inttoptr i64 %t4559 to ptr
  %t4561 = call fastcc i64%t4560(i64 %t4556, i64 4, i64 %a0, i64 %a1, i64 %t4555, i64 %t4541, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4562 = load i64, ptr @"emit.internal:rd-finish"
  call void @rt_check_callable(i64 %t4562)
  %t4563 = and i64 %t4562, -8
  %t4564 = inttoptr i64 %t4563 to ptr
  %t4565 = load i64, ptr %t4564
  %t4566 = inttoptr i64 %t4565 to ptr
  %t4567 = call fastcc i64%t4566(i64 %t4562, i64 2, i64 %t4541, i64 %t4561, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4568 = call i64 @rt_cdr(i64 %t4567)
  %t4569 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4569)
  %t4570 = and i64 %t4569, -8
  %t4571 = inttoptr i64 %t4570 to ptr
  %t4572 = load i64, ptr %t4571
  %t4573 = inttoptr i64 %t4572 to ptr
  %t4574 = call fastcc i64%t4573(i64 %t4569, i64 1, i64 %t4568, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4575 = icmp ne i64 %t4574, 1
  br i1 %t4575, label %then1636, label %else1637
then1636:
  ret i64 %t4567
else1637:
  %t4576 = call i64 @rt_cdr(i64 %t4567)
  %t4577 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4577)
  %t4578 = and i64 %t4577, -8
  %t4579 = inttoptr i64 %t4578 to ptr
  %t4580 = load i64, ptr %t4579
  %t4581 = inttoptr i64 %t4580 to ptr
  %t4582 = call fastcc i64%t4581(i64 %t4577, i64 4, i64 %a0, i64 %a1, i64 %t4576, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4583 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t4583)
  %t4584 = and i64 %t4583, -8
  %t4585 = inttoptr i64 %t4584 to ptr
  %t4586 = load i64, ptr %t4585
  %t4587 = inttoptr i64 %t4586 to ptr
  %t4588 = musttail call fastcc i64 %t4587(i64 %t4583, i64 4, i64 %a0, i64 %a1, i64 %t4582, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4588
else1632:
  %t4589 = or i64 %t4358, 936
  %t4590 = and i64 %t4589, 7
  %t4591 = icmp eq i64 %t4590, 0
  br i1 %t4591, label %fixfast1638, label %fixslow1639
fixfast1638:
  %t4592 = icmp eq i64 %t4358, 936
  %t4593 = select i1 %t4592, i64 257, i64 1
  br label %fixmerge1640
fixslow1639:
  %t4594 = call i64 @rt_num_eq(i64 %t4358, i64 936)
  br label %fixmerge1640
fixmerge1640:
  %t4595 = phi i64 [ %t4593, %fixfast1638 ], [ %t4594, %fixslow1639 ]
  %t4596 = icmp ne i64 %t4595, 1
  br i1 %t4596, label %then1641, label %else1642
then1641:
  %t4597 = or i64 %a2, 16
  %t4598 = and i64 %t4597, 7
  %t4599 = icmp eq i64 %t4598, 0
  br i1 %t4599, label %fixfast1644, label %fixslow1645
fixfast1644:
  %t4600 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t4601 = extractvalue {i64, i1} %t4600, 0
  %t4602 = extractvalue {i64, i1} %t4600, 1
  br i1 %t4602, label %fixslow1645, label %fixmerge1646
fixslow1645:
  %t4603 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge1646
fixmerge1646:
  %t4604 = phi i64 [ %t4601, %fixfast1644 ], [ %t4603, %fixslow1645 ]
  %t4605 = or i64 %t4604, %a1
  %t4606 = and i64 %t4605, 7
  %t4607 = icmp eq i64 %t4606, 0
  br i1 %t4607, label %fixfast1647, label %fixslow1648
fixfast1647:
  %t4608 = icmp slt i64 %t4604, %a1
  %t4609 = select i1 %t4608, i64 257, i64 1
  br label %fixmerge1649
fixslow1648:
  %t4610 = call i64 @rt_lt(i64 %t4604, i64 %a1)
  br label %fixmerge1649
fixmerge1649:
  %t4611 = phi i64 [ %t4609, %fixfast1647 ], [ %t4610, %fixslow1648 ]
  %t4612 = icmp ne i64 %t4611, 1
  br i1 %t4612, label %then1650, label %else1651
then1650:
  %t4613 = or i64 %a2, 8
  %t4614 = and i64 %t4613, 7
  %t4615 = icmp eq i64 %t4614, 0
  br i1 %t4615, label %fixfast1653, label %fixslow1654
fixfast1653:
  %t4616 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4617 = extractvalue {i64, i1} %t4616, 0
  %t4618 = extractvalue {i64, i1} %t4616, 1
  br i1 %t4618, label %fixslow1654, label %fixmerge1655
fixslow1654:
  %t4619 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1655
fixmerge1655:
  %t4620 = phi i64 [ %t4617, %fixfast1653 ], [ %t4619, %fixslow1654 ]
  %t4621 = call i64 @rt_string_ref(i64 %a0, i64 %t4620)
  %t4622 = call i64 @rt_char_to_integer(i64 %t4621)
  %t4623 = or i64 %t4622, 448
  %t4624 = and i64 %t4623, 7
  %t4625 = icmp eq i64 %t4624, 0
  br i1 %t4625, label %fixfast1656, label %fixslow1657
fixfast1656:
  %t4626 = icmp eq i64 %t4622, 448
  %t4627 = select i1 %t4626, i64 257, i64 1
  br label %fixmerge1658
fixslow1657:
  %t4628 = call i64 @rt_num_eq(i64 %t4622, i64 448)
  br label %fixmerge1658
fixmerge1658:
  %t4629 = phi i64 [ %t4627, %fixfast1656 ], [ %t4628, %fixslow1657 ]
  %t4630 = icmp ne i64 %t4629, 1
  br i1 %t4630, label %then1659, label %else1660
then1659:
  %t4631 = or i64 %a2, 16
  %t4632 = and i64 %t4631, 7
  %t4633 = icmp eq i64 %t4632, 0
  br i1 %t4633, label %fixfast1662, label %fixslow1663
fixfast1662:
  %t4634 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t4635 = extractvalue {i64, i1} %t4634, 0
  %t4636 = extractvalue {i64, i1} %t4634, 1
  br i1 %t4636, label %fixslow1663, label %fixmerge1664
fixslow1663:
  %t4637 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge1664
fixmerge1664:
  %t4638 = phi i64 [ %t4635, %fixfast1662 ], [ %t4637, %fixslow1663 ]
  %t4639 = call i64 @rt_string_ref(i64 %a0, i64 %t4638)
  %t4640 = call i64 @rt_char_to_integer(i64 %t4639)
  %t4641 = or i64 %t4640, 320
  %t4642 = and i64 %t4641, 7
  %t4643 = icmp eq i64 %t4642, 0
  br i1 %t4643, label %fixfast1665, label %fixslow1666
fixfast1665:
  %t4644 = icmp eq i64 %t4640, 320
  %t4645 = select i1 %t4644, i64 257, i64 1
  br label %fixmerge1667
fixslow1666:
  %t4646 = call i64 @rt_num_eq(i64 %t4640, i64 320)
  br label %fixmerge1667
fixmerge1667:
  %t4647 = phi i64 [ %t4645, %fixfast1665 ], [ %t4646, %fixslow1666 ]
  br label %merge1661
else1660:
  br label %merge1661
merge1661:
  %t4648 = phi i64 [ %t4647, %fixmerge1667 ], [ 1, %else1660 ]
  br label %merge1652
else1651:
  br label %merge1652
merge1652:
  %t4649 = phi i64 [ %t4648, %merge1661 ], [ 1, %else1651 ]
  br label %merge1643
else1642:
  br label %merge1643
merge1643:
  %t4650 = phi i64 [ %t4649, %merge1652 ], [ 1, %else1642 ]
  %t4651 = icmp ne i64 %t4650, 1
  br i1 %t4651, label %then1668, label %else1669
then1668:
  %t4652 = or i64 %a2, 24
  %t4653 = and i64 %t4652, 7
  %t4654 = icmp eq i64 %t4653, 0
  br i1 %t4654, label %fixfast1670, label %fixslow1671
fixfast1670:
  %t4655 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 24)
  %t4656 = extractvalue {i64, i1} %t4655, 0
  %t4657 = extractvalue {i64, i1} %t4655, 1
  br i1 %t4657, label %fixslow1671, label %fixmerge1672
fixslow1671:
  %t4658 = call i64 @rt_add(i64 %a2, i64 24)
  br label %fixmerge1672
fixmerge1672:
  %t4659 = phi i64 [ %t4656, %fixfast1670 ], [ %t4658, %fixslow1671 ]
  %t4660 = or i64 %a2, 8
  %t4661 = and i64 %t4660, 7
  %t4662 = icmp eq i64 %t4661, 0
  br i1 %t4662, label %fixfast1673, label %fixslow1674
fixfast1673:
  %t4663 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4664 = extractvalue {i64, i1} %t4663, 0
  %t4665 = extractvalue {i64, i1} %t4663, 1
  br i1 %t4665, label %fixslow1674, label %fixmerge1675
fixslow1674:
  %t4666 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1675
fixmerge1675:
  %t4667 = phi i64 [ %t4664, %fixfast1673 ], [ %t4666, %fixslow1674 ]
  %t4668 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t4668)
  %t4669 = and i64 %t4668, -8
  %t4670 = inttoptr i64 %t4669 to ptr
  %t4671 = load i64, ptr %t4670
  %t4672 = inttoptr i64 %t4671 to ptr
  %t4673 = call fastcc i64%t4672(i64 %t4668, i64 6, i64 %a0, i64 %a1, i64 %t4659, i64 2, i64 %a3, i64 %t4667, i64 0, i64 0, ptr null)
  %t4674 = call i64 @rt_cdr(i64 %t4673)
  %t4675 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4675)
  %t4676 = and i64 %t4675, -8
  %t4677 = inttoptr i64 %t4676 to ptr
  %t4678 = load i64, ptr %t4677
  %t4679 = inttoptr i64 %t4678 to ptr
  %t4680 = call fastcc i64%t4679(i64 %t4675, i64 1, i64 %t4674, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4681 = icmp ne i64 %t4680, 1
  br i1 %t4681, label %then1676, label %else1677
then1676:
  ret i64 %t4673
else1677:
  %t4682 = call i64 @rt_car(i64 %t4673)
  %t4683 = load i64, ptr @"emit.internal:list->bytevector"
  call void @rt_check_callable(i64 %t4683)
  %t4684 = and i64 %t4683, -8
  %t4685 = inttoptr i64 %t4684 to ptr
  %t4686 = load i64, ptr %t4685
  %t4687 = inttoptr i64 %t4686 to ptr
  %t4688 = call fastcc i64%t4687(i64 %t4683, i64 1, i64 %t4682, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4689 = call i64 @rt_cdr(i64 %t4673)
  %t4690 = call i64 @rt_cons(i64 %t4688, i64 %t4689)
  ret i64 %t4690
else1669:
  %t4691 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t4691)
  %t4692 = and i64 %t4691, -8
  %t4693 = inttoptr i64 %t4692 to ptr
  %t4694 = load i64, ptr %t4693
  %t4695 = inttoptr i64 %t4694 to ptr
  %t4696 = call fastcc i64%t4695(i64 %t4691, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4697 = or i64 %a2, 8
  %t4698 = and i64 %t4697, 7
  %t4699 = icmp eq i64 %t4698, 0
  br i1 %t4699, label %fixfast1678, label %fixslow1679
fixfast1678:
  %t4700 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4701 = extractvalue {i64, i1} %t4700, 0
  %t4702 = extractvalue {i64, i1} %t4700, 1
  br i1 %t4702, label %fixslow1679, label %fixmerge1680
fixslow1679:
  %t4703 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1680
fixmerge1680:
  %t4704 = phi i64 [ %t4701, %fixfast1678 ], [ %t4703, %fixslow1679 ]
  %t4705 = call i64 @rt_substring(i64 %a0, i64 %t4704, i64 %t4696)
  %t4706 = load i64, ptr @"emit.internal:rd-number"
  call void @rt_check_callable(i64 %t4706)
  %t4707 = and i64 %t4706, -8
  %t4708 = inttoptr i64 %t4707 to ptr
  %t4709 = load i64, ptr %t4708
  %t4710 = inttoptr i64 %t4709 to ptr
  %t4711 = call fastcc i64%t4710(i64 %t4706, i64 2, i64 %t4705, i64 80, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4712 = load i64, ptr @"emit.internal:rd-number-reason?"
  call void @rt_check_callable(i64 %t4712)
  %t4713 = and i64 %t4712, -8
  %t4714 = inttoptr i64 %t4713 to ptr
  %t4715 = load i64, ptr %t4714
  %t4716 = inttoptr i64 %t4715 to ptr
  %t4717 = call fastcc i64%t4716(i64 %t4712, i64 1, i64 %t4711, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4718 = icmp ne i64 %t4717, 1
  br i1 %t4718, label %then1681, label %else1682
then1681:
  %t4719 = or i64 %a2, 8
  %t4720 = and i64 %t4719, 7
  %t4721 = icmp eq i64 %t4720, 0
  br i1 %t4721, label %fixfast1683, label %fixslow1684
fixfast1683:
  %t4722 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4723 = extractvalue {i64, i1} %t4722, 0
  %t4724 = extractvalue {i64, i1} %t4722, 1
  br i1 %t4724, label %fixslow1684, label %fixmerge1685
fixslow1684:
  %t4725 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1685
fixmerge1685:
  %t4726 = phi i64 [ %t4723, %fixfast1683 ], [ %t4725, %fixslow1684 ]
  %t4727 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4727)
  %t4728 = and i64 %t4727, -8
  %t4729 = inttoptr i64 %t4728 to ptr
  %t4730 = load i64, ptr %t4729
  %t4731 = inttoptr i64 %t4730 to ptr
  %t4732 = musttail call fastcc i64 %t4731(i64 %t4727, i64 2, i64 %t4711, i64 %t4726, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4732
else1682:
  %t4733 = call i64 @rt_cons(i64 %t4711, i64 %t4696)
  ret i64 %t4733
}

define fastcc i64 @"emit.internal:code:rd-char-name"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4737 = icmp eq i64 %argc, 1
  br i1 %t4737, label %argok1687, label %arityerr1686
arityerr1686:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.261)
  unreachable
argok1687:
  %t4738 = ptrtoint ptr @.str.obj.263 to i64
  %t4739 = or i64 %t4738, 7
  %t4740 = call i64 @rt_string_eq(i64 %a0, i64 %t4739)
  %t4741 = icmp ne i64 %t4740, 1
  br i1 %t4741, label %then1688, label %else1689
then1688:
  %t4742 = call i64 @rt_integer_to_char(i64 56)
  ret i64 %t4742
else1689:
  %t4743 = ptrtoint ptr @.str.obj.265 to i64
  %t4744 = or i64 %t4743, 7
  %t4745 = call i64 @rt_string_eq(i64 %a0, i64 %t4744)
  %t4746 = icmp ne i64 %t4745, 1
  br i1 %t4746, label %then1690, label %else1691
then1690:
  %t4747 = call i64 @rt_integer_to_char(i64 64)
  ret i64 %t4747
else1691:
  %t4748 = ptrtoint ptr @.str.obj.267 to i64
  %t4749 = or i64 %t4748, 7
  %t4750 = call i64 @rt_string_eq(i64 %a0, i64 %t4749)
  %t4751 = icmp ne i64 %t4750, 1
  br i1 %t4751, label %then1692, label %else1693
then1692:
  %t4752 = call i64 @rt_integer_to_char(i64 1016)
  ret i64 %t4752
else1693:
  %t4753 = ptrtoint ptr @.str.obj.269 to i64
  %t4754 = or i64 %t4753, 7
  %t4755 = call i64 @rt_string_eq(i64 %a0, i64 %t4754)
  %t4756 = icmp ne i64 %t4755, 1
  br i1 %t4756, label %then1694, label %else1695
then1694:
  %t4757 = call i64 @rt_integer_to_char(i64 216)
  ret i64 %t4757
else1695:
  %t4758 = ptrtoint ptr @.str.obj.271 to i64
  %t4759 = or i64 %t4758, 7
  %t4760 = call i64 @rt_string_eq(i64 %a0, i64 %t4759)
  %t4761 = icmp ne i64 %t4760, 1
  br i1 %t4761, label %then1696, label %else1697
then1696:
  %t4762 = call i64 @rt_integer_to_char(i64 80)
  ret i64 %t4762
else1697:
  %t4763 = ptrtoint ptr @.str.obj.273 to i64
  %t4764 = or i64 %t4763, 7
  %t4765 = call i64 @rt_string_eq(i64 %a0, i64 %t4764)
  %t4766 = icmp ne i64 %t4765, 1
  br i1 %t4766, label %then1698, label %else1699
then1698:
  %t4767 = call i64 @rt_integer_to_char(i64 0)
  ret i64 %t4767
else1699:
  %t4768 = ptrtoint ptr @.str.obj.275 to i64
  %t4769 = or i64 %t4768, 7
  %t4770 = call i64 @rt_string_eq(i64 %a0, i64 %t4769)
  %t4771 = icmp ne i64 %t4770, 1
  br i1 %t4771, label %then1700, label %else1701
then1700:
  %t4772 = call i64 @rt_integer_to_char(i64 104)
  ret i64 %t4772
else1701:
  %t4773 = ptrtoint ptr @.str.obj.277 to i64
  %t4774 = or i64 %t4773, 7
  %t4775 = call i64 @rt_string_eq(i64 %a0, i64 %t4774)
  %t4776 = icmp ne i64 %t4775, 1
  br i1 %t4776, label %then1702, label %else1703
then1702:
  %t4777 = call i64 @rt_integer_to_char(i64 256)
  ret i64 %t4777
else1703:
  %t4778 = ptrtoint ptr @.str.obj.279 to i64
  %t4779 = or i64 %t4778, 7
  %t4780 = call i64 @rt_string_eq(i64 %a0, i64 %t4779)
  %t4781 = icmp ne i64 %t4780, 1
  br i1 %t4781, label %then1704, label %else1705
then1704:
  %t4782 = call i64 @rt_integer_to_char(i64 72)
  ret i64 %t4782
else1705:
  %t4783 = ptrtoint ptr @.str.obj.281 to i64
  %t4784 = or i64 %t4783, 7
  %t4785 = call i64 @rt_string_eq(i64 %a0, i64 %t4784)
  %t4786 = icmp ne i64 %t4785, 1
  br i1 %t4786, label %then1706, label %else1707
then1706:
  %t4787 = call i64 @rt_integer_to_char(i64 0)
  ret i64 %t4787
else1707:
  %t4788 = ptrtoint ptr @.str.obj.283 to i64
  %t4789 = or i64 %t4788, 7
  %t4790 = call i64 @rt_string_eq(i64 %a0, i64 %t4789)
  %t4791 = icmp ne i64 %t4790, 1
  br i1 %t4791, label %then1708, label %else1709
then1708:
  %t4792 = call i64 @rt_integer_to_char(i64 216)
  ret i64 %t4792
else1709:
  %t4793 = ptrtoint ptr @.str.obj.285 to i64
  %t4794 = or i64 %t4793, 7
  %t4795 = call i64 @rt_string_eq(i64 %a0, i64 %t4794)
  %t4796 = icmp ne i64 %t4795, 1
  br i1 %t4796, label %then1710, label %else1711
then1710:
  %t4797 = call i64 @rt_integer_to_char(i64 216)
  ret i64 %t4797
else1711:
  %t4798 = ptrtoint ptr @.str.obj.287 to i64
  %t4799 = or i64 %t4798, 7
  %t4800 = call i64 @rt_string_eq(i64 %a0, i64 %t4799)
  %t4801 = icmp ne i64 %t4800, 1
  br i1 %t4801, label %then1712, label %else1713
then1712:
  %t4802 = call i64 @rt_integer_to_char(i64 96)
  ret i64 %t4802
else1713:
  ret i64 1
}

define fastcc i64 @"emit.internal:code_1304"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4806 = icmp eq i64 %argc, 2
  br i1 %t4806, label %argok1715, label %arityerr1714
arityerr1714:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.289)
  unreachable
argok1715:
  %t4807 = and i64 %self, -8
  %t4808 = inttoptr i64 %t4807 to ptr
  %t4809 = getelementptr i64, ptr %t4808, i64 1
  %t4810 = load i64, ptr %t4809
  %t4811 = or i64 %a0, %t4810
  %t4812 = and i64 %t4811, 7
  %t4813 = icmp eq i64 %t4812, 0
  br i1 %t4813, label %fixfast1716, label %fixslow1717
fixfast1716:
  %t4814 = icmp slt i64 %a0, %t4810
  %t4815 = select i1 %t4814, i64 257, i64 1
  br label %fixmerge1718
fixslow1717:
  %t4816 = call i64 @rt_lt(i64 %a0, i64 %t4810)
  br label %fixmerge1718
fixmerge1718:
  %t4817 = phi i64 [ %t4815, %fixfast1716 ], [ %t4816, %fixslow1717 ]
  %t4818 = icmp ne i64 %t4817, 1
  br i1 %t4818, label %then1719, label %else1720
then1719:
  %t4819 = and i64 %self, -8
  %t4820 = inttoptr i64 %t4819 to ptr
  %t4821 = getelementptr i64, ptr %t4820, i64 2
  %t4822 = load i64, ptr %t4821
  %t4823 = call i64 @rt_string_ref(i64 %t4822, i64 %a0)
  %t4824 = load i64, ptr @"emit.internal:rd-hex-digit?"
  call void @rt_check_callable(i64 %t4824)
  %t4825 = and i64 %t4824, -8
  %t4826 = inttoptr i64 %t4825 to ptr
  %t4827 = load i64, ptr %t4826
  %t4828 = inttoptr i64 %t4827 to ptr
  %t4829 = call fastcc i64%t4828(i64 %t4824, i64 1, i64 %t4823, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4830 = icmp ne i64 %t4829, 1
  br i1 %t4830, label %then1721, label %else1722
then1721:
  %t4831 = or i64 %a0, 8
  %t4832 = and i64 %t4831, 7
  %t4833 = icmp eq i64 %t4832, 0
  br i1 %t4833, label %fixfast1723, label %fixslow1724
fixfast1723:
  %t4834 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4835 = extractvalue {i64, i1} %t4834, 0
  %t4836 = extractvalue {i64, i1} %t4834, 1
  br i1 %t4836, label %fixslow1724, label %fixmerge1725
fixslow1724:
  %t4837 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1725
fixmerge1725:
  %t4838 = phi i64 [ %t4835, %fixfast1723 ], [ %t4837, %fixslow1724 ]
  %t4839 = or i64 %a1, 128
  %t4840 = and i64 %t4839, 7
  %t4841 = icmp eq i64 %t4840, 0
  br i1 %t4841, label %fixfast1726, label %fixslow1727
fixfast1726:
  %t4842 = ashr i64 %a1, 3
  %t4843 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t4842, i64 128)
  %t4844 = extractvalue {i64, i1} %t4843, 0
  %t4845 = extractvalue {i64, i1} %t4843, 1
  br i1 %t4845, label %fixslow1727, label %fixmerge1728
fixslow1727:
  %t4846 = call i64 @rt_mul(i64 %a1, i64 128)
  br label %fixmerge1728
fixmerge1728:
  %t4847 = phi i64 [ %t4844, %fixfast1726 ], [ %t4846, %fixslow1727 ]
  %t4848 = load i64, ptr @"emit.internal:rd-hex-digit"
  call void @rt_check_callable(i64 %t4848)
  %t4849 = and i64 %t4848, -8
  %t4850 = inttoptr i64 %t4849 to ptr
  %t4851 = load i64, ptr %t4850
  %t4852 = inttoptr i64 %t4851 to ptr
  %t4853 = call fastcc i64%t4852(i64 %t4848, i64 1, i64 %t4823, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4854 = or i64 %t4847, %t4853
  %t4855 = and i64 %t4854, 7
  %t4856 = icmp eq i64 %t4855, 0
  br i1 %t4856, label %fixfast1729, label %fixslow1730
fixfast1729:
  %t4857 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4847, i64 %t4853)
  %t4858 = extractvalue {i64, i1} %t4857, 0
  %t4859 = extractvalue {i64, i1} %t4857, 1
  br i1 %t4859, label %fixslow1730, label %fixmerge1731
fixslow1730:
  %t4860 = call i64 @rt_add(i64 %t4847, i64 %t4853)
  br label %fixmerge1731
fixmerge1731:
  %t4861 = phi i64 [ %t4858, %fixfast1729 ], [ %t4860, %fixslow1730 ]
  %t4862 = musttail call fastcc i64 @"emit.internal:code_1304"(i64 %self, i64 2, i64 %t4838, i64 %t4861, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4862
else1722:
  ret i64 1
else1720:
  ret i64 %a1
}

define fastcc i64 @"emit.internal:code:rd-char-hex"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4863 = icmp eq i64 %argc, 1
  br i1 %t4863, label %argok1733, label %arityerr1732
arityerr1732:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.291)
  unreachable
argok1733:
  %t4864 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t4865 = call i64 @rt_char_to_integer(i64 %t4864)
  %t4866 = or i64 %t4865, 960
  %t4867 = and i64 %t4866, 7
  %t4868 = icmp eq i64 %t4867, 0
  br i1 %t4868, label %fixfast1734, label %fixslow1735
fixfast1734:
  %t4869 = icmp eq i64 %t4865, 960
  %t4870 = select i1 %t4869, i64 257, i64 1
  br label %fixmerge1736
fixslow1735:
  %t4871 = call i64 @rt_num_eq(i64 %t4865, i64 960)
  br label %fixmerge1736
fixmerge1736:
  %t4872 = phi i64 [ %t4870, %fixfast1734 ], [ %t4871, %fixslow1735 ]
  %t4873 = icmp ne i64 %t4872, 1
  br i1 %t4873, label %then1737, label %else1738
then1737:
  %t4874 = call i64 @rt_string_length(i64 %a0)
  %t4875 = call ptr @rt_alloc_words(i64 4)
  %t4876 = ptrtoint ptr %t4875 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1304" to i64), ptr %t4875
  %t4877 = or i64 %t4876, 4
  %t4878 = getelementptr i64, ptr %t4875, i64 1
  store i64 %t4874, ptr %t4878
  %t4879 = getelementptr i64, ptr %t4875, i64 2
  store i64 %a0, ptr %t4879
  %t4880 = getelementptr i64, ptr %t4875, i64 3
  store i64 %t4877, ptr %t4880
  %t4881 = musttail call fastcc i64 @"emit.internal:code_1304"(i64 %t4877, i64 2, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4881
else1738:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4885 = icmp eq i64 %argc, 4
  br i1 %t4885, label %argok1740, label %arityerr1739
arityerr1739:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.293)
  unreachable
argok1740:
  %t4886 = or i64 %a2, 8
  %t4887 = and i64 %t4886, 7
  %t4888 = icmp eq i64 %t4887, 0
  br i1 %t4888, label %fixfast1741, label %fixslow1742
fixfast1741:
  %t4889 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4890 = extractvalue {i64, i1} %t4889, 0
  %t4891 = extractvalue {i64, i1} %t4889, 1
  br i1 %t4891, label %fixslow1742, label %fixmerge1743
fixslow1742:
  %t4892 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1743
fixmerge1743:
  %t4893 = phi i64 [ %t4890, %fixfast1741 ], [ %t4892, %fixslow1742 ]
  %t4894 = or i64 %t4893, 8
  %t4895 = and i64 %t4894, 7
  %t4896 = icmp eq i64 %t4895, 0
  br i1 %t4896, label %fixfast1744, label %fixslow1745
fixfast1744:
  %t4897 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4893, i64 8)
  %t4898 = extractvalue {i64, i1} %t4897, 0
  %t4899 = extractvalue {i64, i1} %t4897, 1
  br i1 %t4899, label %fixslow1745, label %fixmerge1746
fixslow1745:
  %t4900 = call i64 @rt_add(i64 %t4893, i64 8)
  br label %fixmerge1746
fixmerge1746:
  %t4901 = phi i64 [ %t4898, %fixfast1744 ], [ %t4900, %fixslow1745 ]
  %t4902 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t4902)
  %t4903 = and i64 %t4902, -8
  %t4904 = inttoptr i64 %t4903 to ptr
  %t4905 = load i64, ptr %t4904
  %t4906 = inttoptr i64 %t4905 to ptr
  %t4907 = call fastcc i64%t4906(i64 %t4902, i64 3, i64 %a0, i64 %a1, i64 %t4901, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4908 = call i64 @rt_substring(i64 %a0, i64 %t4893, i64 %t4907)
  %t4909 = call i64 @rt_string_length(i64 %t4908)
  %t4910 = or i64 %t4909, 8
  %t4911 = and i64 %t4910, 7
  %t4912 = icmp eq i64 %t4911, 0
  br i1 %t4912, label %fixfast1747, label %fixslow1748
fixfast1747:
  %t4913 = icmp eq i64 %t4909, 8
  %t4914 = select i1 %t4913, i64 257, i64 1
  br label %fixmerge1749
fixslow1748:
  %t4915 = call i64 @rt_num_eq(i64 %t4909, i64 8)
  br label %fixmerge1749
fixmerge1749:
  %t4916 = phi i64 [ %t4914, %fixfast1747 ], [ %t4915, %fixslow1748 ]
  %t4917 = icmp ne i64 %t4916, 1
  br i1 %t4917, label %then1750, label %else1751
then1750:
  %t4918 = call i64 @rt_string_ref(i64 %a0, i64 %t4893)
  %t4919 = call i64 @rt_cons(i64 %t4918, i64 %t4907)
  ret i64 %t4919
else1751:
  %t4920 = load i64, ptr @"emit.internal:rd-fold?"
  call void @rt_check_callable(i64 %t4920)
  %t4921 = and i64 %t4920, -8
  %t4922 = inttoptr i64 %t4921 to ptr
  %t4923 = load i64, ptr %t4922
  %t4924 = inttoptr i64 %t4923 to ptr
  %t4925 = call fastcc i64%t4924(i64 %t4920, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4926 = icmp ne i64 %t4925, 1
  br i1 %t4926, label %then1752, label %else1753
then1752:
  %t4927 = load i64, ptr @"emit.internal:rd-fold-token"
  call void @rt_check_callable(i64 %t4927)
  %t4928 = and i64 %t4927, -8
  %t4929 = inttoptr i64 %t4928 to ptr
  %t4930 = load i64, ptr %t4929
  %t4931 = inttoptr i64 %t4930 to ptr
  %t4932 = call fastcc i64%t4931(i64 %t4927, i64 1, i64 %t4908, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1754
else1753:
  br label %merge1754
merge1754:
  %t4933 = phi i64 [ %t4932, %then1752 ], [ %t4908, %else1753 ]
  %t4934 = load i64, ptr @"emit.internal:rd-char-hex"
  call void @rt_check_callable(i64 %t4934)
  %t4935 = and i64 %t4934, -8
  %t4936 = inttoptr i64 %t4935 to ptr
  %t4937 = load i64, ptr %t4936
  %t4938 = inttoptr i64 %t4937 to ptr
  %t4939 = call fastcc i64%t4938(i64 %t4934, i64 1, i64 %t4933, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4940 = icmp ne i64 %t4939, 1
  br i1 %t4940, label %then1755, label %else1756
then1755:
  %t4941 = call i64 @rt_integer_to_char(i64 %t4939)
  %t4942 = call i64 @rt_cons(i64 %t4941, i64 %t4907)
  ret i64 %t4942
else1756:
  %t4943 = load i64, ptr @"emit.internal:rd-char-name"
  call void @rt_check_callable(i64 %t4943)
  %t4944 = and i64 %t4943, -8
  %t4945 = inttoptr i64 %t4944 to ptr
  %t4946 = load i64, ptr %t4945
  %t4947 = inttoptr i64 %t4946 to ptr
  %t4948 = call fastcc i64%t4947(i64 %t4943, i64 1, i64 %t4933, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4949 = icmp ne i64 %t4948, 1
  br i1 %t4949, label %then1757, label %else1758
then1757:
  %t4950 = call i64 @rt_cons(i64 %t4948, i64 %t4907)
  ret i64 %t4950
else1758:
  %t4951 = load i64, ptr @.sym.slot.295
  %t4952 = icmp eq i64 %t4951, 0
  br i1 %t4952, label %intern1759, label %interned1760
intern1759:
  %t4953 = call i64 @rt_intern(ptr @.str.sym.294)
  store i64 %t4953, ptr @.sym.slot.295
  br label %interned1760
interned1760:
  %t4954 = phi i64 [ %t4951, %else1758 ], [ %t4953, %intern1759 ]
  %t4955 = or i64 %a2, 8
  %t4956 = and i64 %t4955, 7
  %t4957 = icmp eq i64 %t4956, 0
  br i1 %t4957, label %fixfast1761, label %fixslow1762
fixfast1761:
  %t4958 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4959 = extractvalue {i64, i1} %t4958, 0
  %t4960 = extractvalue {i64, i1} %t4958, 1
  br i1 %t4960, label %fixslow1762, label %fixmerge1763
fixslow1762:
  %t4961 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1763
fixmerge1763:
  %t4962 = phi i64 [ %t4959, %fixfast1761 ], [ %t4961, %fixslow1762 ]
  %t4963 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4963)
  %t4964 = and i64 %t4963, -8
  %t4965 = inttoptr i64 %t4964 to ptr
  %t4966 = load i64, ptr %t4965
  %t4967 = inttoptr i64 %t4966 to ptr
  %t4968 = musttail call fastcc i64 %t4967(i64 %t4963, i64 2, i64 %t4954, i64 %t4962, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4968
}

define fastcc i64 @"emit.internal:code_1341"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4972 = icmp eq i64 %argc, 2
  br i1 %t4972, label %argok1765, label %arityerr1764
arityerr1764:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.297)
  unreachable
argok1765:
  %t4973 = and i64 %self, -8
  %t4974 = inttoptr i64 %t4973 to ptr
  %t4975 = getelementptr i64, ptr %t4974, i64 1
  %t4976 = load i64, ptr %t4975
  %t4977 = or i64 %a0, %t4976
  %t4978 = and i64 %t4977, 7
  %t4979 = icmp eq i64 %t4978, 0
  br i1 %t4979, label %fixfast1766, label %fixslow1767
fixfast1766:
  %t4980 = icmp slt i64 %a0, %t4976
  %t4981 = select i1 %t4980, i64 257, i64 1
  br label %fixmerge1768
fixslow1767:
  %t4982 = call i64 @rt_lt(i64 %a0, i64 %t4976)
  br label %fixmerge1768
fixmerge1768:
  %t4983 = phi i64 [ %t4981, %fixfast1766 ], [ %t4982, %fixslow1767 ]
  %t4984 = icmp ne i64 %t4983, 1
  br i1 %t4984, label %then1769, label %else1770
then1769:
  %t4985 = and i64 %self, -8
  %t4986 = inttoptr i64 %t4985 to ptr
  %t4987 = getelementptr i64, ptr %t4986, i64 2
  %t4988 = load i64, ptr %t4987
  %t4989 = call i64 @rt_string_ref(i64 %t4988, i64 %a0)
  %t4990 = call i64 @rt_char_to_integer(i64 %t4989)
  %t4991 = or i64 %t4990, 992
  %t4992 = and i64 %t4991, 7
  %t4993 = icmp eq i64 %t4992, 0
  br i1 %t4993, label %fixfast1771, label %fixslow1772
fixfast1771:
  %t4994 = icmp eq i64 %t4990, 992
  %t4995 = select i1 %t4994, i64 257, i64 1
  br label %fixmerge1773
fixslow1772:
  %t4996 = call i64 @rt_num_eq(i64 %t4990, i64 992)
  br label %fixmerge1773
fixmerge1773:
  %t4997 = phi i64 [ %t4995, %fixfast1771 ], [ %t4996, %fixslow1772 ]
  %t4998 = icmp ne i64 %t4997, 1
  br i1 %t4998, label %then1774, label %else1775
then1774:
  %t4999 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t4999)
  %t5000 = and i64 %t4999, -8
  %t5001 = inttoptr i64 %t5000 to ptr
  %t5002 = load i64, ptr %t5001
  %t5003 = inttoptr i64 %t5002 to ptr
  %t5004 = call fastcc i64%t5003(i64 %t4999, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5005 = call i64 @rt_list_to_string(i64 %t5004)
  %t5006 = call i64 @rt_string_to_symbol(i64 %t5005)
  %t5007 = or i64 %a0, 8
  %t5008 = and i64 %t5007, 7
  %t5009 = icmp eq i64 %t5008, 0
  br i1 %t5009, label %fixfast1776, label %fixslow1777
fixfast1776:
  %t5010 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5011 = extractvalue {i64, i1} %t5010, 0
  %t5012 = extractvalue {i64, i1} %t5010, 1
  br i1 %t5012, label %fixslow1777, label %fixmerge1778
fixslow1777:
  %t5013 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1778
fixmerge1778:
  %t5014 = phi i64 [ %t5011, %fixfast1776 ], [ %t5013, %fixslow1777 ]
  %t5015 = call i64 @rt_cons(i64 %t5006, i64 %t5014)
  ret i64 %t5015
else1775:
  %t5016 = or i64 %t4990, 736
  %t5017 = and i64 %t5016, 7
  %t5018 = icmp eq i64 %t5017, 0
  br i1 %t5018, label %fixfast1779, label %fixslow1780
fixfast1779:
  %t5019 = icmp eq i64 %t4990, 736
  %t5020 = select i1 %t5019, i64 257, i64 1
  br label %fixmerge1781
fixslow1780:
  %t5021 = call i64 @rt_num_eq(i64 %t4990, i64 736)
  br label %fixmerge1781
fixmerge1781:
  %t5022 = phi i64 [ %t5020, %fixfast1779 ], [ %t5021, %fixslow1780 ]
  %t5023 = icmp ne i64 %t5022, 1
  br i1 %t5023, label %then1782, label %else1783
then1782:
  %t5024 = or i64 %a0, 8
  %t5025 = and i64 %t5024, 7
  %t5026 = icmp eq i64 %t5025, 0
  br i1 %t5026, label %fixfast1785, label %fixslow1786
fixfast1785:
  %t5027 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5028 = extractvalue {i64, i1} %t5027, 0
  %t5029 = extractvalue {i64, i1} %t5027, 1
  br i1 %t5029, label %fixslow1786, label %fixmerge1787
fixslow1786:
  %t5030 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1787
fixmerge1787:
  %t5031 = phi i64 [ %t5028, %fixfast1785 ], [ %t5030, %fixslow1786 ]
  %t5032 = and i64 %self, -8
  %t5033 = inttoptr i64 %t5032 to ptr
  %t5034 = getelementptr i64, ptr %t5033, i64 1
  %t5035 = load i64, ptr %t5034
  %t5036 = or i64 %t5031, %t5035
  %t5037 = and i64 %t5036, 7
  %t5038 = icmp eq i64 %t5037, 0
  br i1 %t5038, label %fixfast1788, label %fixslow1789
fixfast1788:
  %t5039 = icmp slt i64 %t5031, %t5035
  %t5040 = select i1 %t5039, i64 257, i64 1
  br label %fixmerge1790
fixslow1789:
  %t5041 = call i64 @rt_lt(i64 %t5031, i64 %t5035)
  br label %fixmerge1790
fixmerge1790:
  %t5042 = phi i64 [ %t5040, %fixfast1788 ], [ %t5041, %fixslow1789 ]
  br label %merge1784
else1783:
  br label %merge1784
merge1784:
  %t5043 = phi i64 [ %t5042, %fixmerge1790 ], [ 1, %else1783 ]
  %t5044 = icmp ne i64 %t5043, 1
  br i1 %t5044, label %then1791, label %else1792
then1791:
  %t5045 = and i64 %self, -8
  %t5046 = inttoptr i64 %t5045 to ptr
  %t5047 = getelementptr i64, ptr %t5046, i64 2
  %t5048 = load i64, ptr %t5047
  %t5049 = or i64 %a0, 8
  %t5050 = and i64 %t5049, 7
  %t5051 = icmp eq i64 %t5050, 0
  br i1 %t5051, label %fixfast1793, label %fixslow1794
fixfast1793:
  %t5052 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5053 = extractvalue {i64, i1} %t5052, 0
  %t5054 = extractvalue {i64, i1} %t5052, 1
  br i1 %t5054, label %fixslow1794, label %fixmerge1795
fixslow1794:
  %t5055 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1795
fixmerge1795:
  %t5056 = phi i64 [ %t5053, %fixfast1793 ], [ %t5055, %fixslow1794 ]
  %t5057 = call i64 @rt_string_ref(i64 %t5048, i64 %t5056)
  %t5058 = call i64 @rt_char_to_integer(i64 %t5057)
  %t5059 = or i64 %t5058, 960
  %t5060 = and i64 %t5059, 7
  %t5061 = icmp eq i64 %t5060, 0
  br i1 %t5061, label %fixfast1796, label %fixslow1797
fixfast1796:
  %t5062 = icmp eq i64 %t5058, 960
  %t5063 = select i1 %t5062, i64 257, i64 1
  br label %fixmerge1798
fixslow1797:
  %t5064 = call i64 @rt_num_eq(i64 %t5058, i64 960)
  br label %fixmerge1798
fixmerge1798:
  %t5065 = phi i64 [ %t5063, %fixfast1796 ], [ %t5064, %fixslow1797 ]
  %t5066 = icmp ne i64 %t5065, 1
  br i1 %t5066, label %then1799, label %else1800
then1799:
  %t5067 = and i64 %self, -8
  %t5068 = inttoptr i64 %t5067 to ptr
  %t5069 = getelementptr i64, ptr %t5068, i64 2
  %t5070 = load i64, ptr %t5069
  %t5071 = and i64 %self, -8
  %t5072 = inttoptr i64 %t5071 to ptr
  %t5073 = getelementptr i64, ptr %t5072, i64 1
  %t5074 = load i64, ptr %t5073
  %t5075 = or i64 %a0, 16
  %t5076 = and i64 %t5075, 7
  %t5077 = icmp eq i64 %t5076, 0
  br i1 %t5077, label %fixfast1801, label %fixslow1802
fixfast1801:
  %t5078 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 16)
  %t5079 = extractvalue {i64, i1} %t5078, 0
  %t5080 = extractvalue {i64, i1} %t5078, 1
  br i1 %t5080, label %fixslow1802, label %fixmerge1803
fixslow1802:
  %t5081 = call i64 @rt_add(i64 %a0, i64 16)
  br label %fixmerge1803
fixmerge1803:
  %t5082 = phi i64 [ %t5079, %fixfast1801 ], [ %t5081, %fixslow1802 ]
  %t5083 = load i64, ptr @"emit.internal:rd-hex"
  call void @rt_check_callable(i64 %t5083)
  %t5084 = and i64 %t5083, -8
  %t5085 = inttoptr i64 %t5084 to ptr
  %t5086 = load i64, ptr %t5085
  %t5087 = inttoptr i64 %t5086 to ptr
  %t5088 = call fastcc i64%t5087(i64 %t5083, i64 4, i64 %t5070, i64 %t5074, i64 %t5082, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5089 = call i64 @rt_cdr(i64 %t5088)
  %t5090 = call i64 @rt_car(i64 %t5088)
  %t5091 = call i64 @rt_integer_to_char(i64 %t5090)
  %t5092 = call i64 @rt_cons(i64 %t5091, i64 %a1)
  %t5093 = musttail call fastcc i64 @"emit.internal:code_1341"(i64 %self, i64 2, i64 %t5089, i64 %t5092, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5093
else1800:
  %t5094 = or i64 %a0, 16
  %t5095 = and i64 %t5094, 7
  %t5096 = icmp eq i64 %t5095, 0
  br i1 %t5096, label %fixfast1804, label %fixslow1805
fixfast1804:
  %t5097 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 16)
  %t5098 = extractvalue {i64, i1} %t5097, 0
  %t5099 = extractvalue {i64, i1} %t5097, 1
  br i1 %t5099, label %fixslow1805, label %fixmerge1806
fixslow1805:
  %t5100 = call i64 @rt_add(i64 %a0, i64 16)
  br label %fixmerge1806
fixmerge1806:
  %t5101 = phi i64 [ %t5098, %fixfast1804 ], [ %t5100, %fixslow1805 ]
  %t5102 = load i64, ptr @"emit.internal:rd-str-esc"
  call void @rt_check_callable(i64 %t5102)
  %t5103 = and i64 %t5102, -8
  %t5104 = inttoptr i64 %t5103 to ptr
  %t5105 = load i64, ptr %t5104
  %t5106 = inttoptr i64 %t5105 to ptr
  %t5107 = call fastcc i64%t5106(i64 %t5102, i64 1, i64 %t5057, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5108 = call i64 @rt_cons(i64 %t5107, i64 %a1)
  %t5109 = musttail call fastcc i64 @"emit.internal:code_1341"(i64 %self, i64 2, i64 %t5101, i64 %t5108, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5109
else1792:
  %t5110 = or i64 %a0, 8
  %t5111 = and i64 %t5110, 7
  %t5112 = icmp eq i64 %t5111, 0
  br i1 %t5112, label %fixfast1807, label %fixslow1808
fixfast1807:
  %t5113 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5114 = extractvalue {i64, i1} %t5113, 0
  %t5115 = extractvalue {i64, i1} %t5113, 1
  br i1 %t5115, label %fixslow1808, label %fixmerge1809
fixslow1808:
  %t5116 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1809
fixmerge1809:
  %t5117 = phi i64 [ %t5114, %fixfast1807 ], [ %t5116, %fixslow1808 ]
  %t5118 = call i64 @rt_cons(i64 %t4989, i64 %a1)
  %t5119 = musttail call fastcc i64 @"emit.internal:code_1341"(i64 %self, i64 2, i64 %t5117, i64 %t5118, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5119
else1770:
  %t5120 = load i64, ptr @.sym.slot.299
  %t5121 = icmp eq i64 %t5120, 0
  br i1 %t5121, label %intern1810, label %interned1811
intern1810:
  %t5122 = call i64 @rt_intern(ptr @.str.sym.298)
  store i64 %t5122, ptr @.sym.slot.299
  br label %interned1811
interned1811:
  %t5123 = phi i64 [ %t5120, %else1770 ], [ %t5122, %intern1810 ]
  %t5124 = and i64 %self, -8
  %t5125 = inttoptr i64 %t5124 to ptr
  %t5126 = getelementptr i64, ptr %t5125, i64 4
  %t5127 = load i64, ptr %t5126
  %t5128 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5128)
  %t5129 = and i64 %t5128, -8
  %t5130 = inttoptr i64 %t5129 to ptr
  %t5131 = load i64, ptr %t5130
  %t5132 = inttoptr i64 %t5131 to ptr
  %t5133 = musttail call fastcc i64 %t5132(i64 %t5128, i64 2, i64 %t5123, i64 %t5127, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5133
}

define fastcc i64 @"emit.internal:code:rd-bar"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5134 = icmp eq i64 %argc, 4
  br i1 %t5134, label %argok1813, label %arityerr1812
arityerr1812:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.301)
  unreachable
argok1813:
  %t5135 = call ptr @rt_alloc_words(i64 5)
  %t5136 = ptrtoint ptr %t5135 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1341" to i64), ptr %t5135
  %t5137 = or i64 %t5136, 4
  %t5138 = getelementptr i64, ptr %t5135, i64 1
  store i64 %a1, ptr %t5138
  %t5139 = getelementptr i64, ptr %t5135, i64 2
  store i64 %a0, ptr %t5139
  %t5140 = getelementptr i64, ptr %t5135, i64 3
  store i64 %t5137, ptr %t5140
  %t5141 = getelementptr i64, ptr %t5135, i64 4
  store i64 %a3, ptr %t5141
  %t5142 = musttail call fastcc i64 @"emit.internal:code_1341"(i64 %t5137, i64 2, i64 %a2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5142
}

define fastcc i64 @"emit.internal:code:rd-quote"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5146 = icmp eq i64 %argc, 4
  br i1 %t5146, label %argok1815, label %arityerr1814
arityerr1814:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.303)
  unreachable
argok1815:
  %t5147 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5147)
  %t5148 = and i64 %t5147, -8
  %t5149 = inttoptr i64 %t5148 to ptr
  %t5150 = load i64, ptr %t5149
  %t5151 = inttoptr i64 %t5150 to ptr
  %t5152 = call fastcc i64%t5151(i64 %t5147, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5153 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5153)
  %t5154 = and i64 %t5153, -8
  %t5155 = inttoptr i64 %t5154 to ptr
  %t5156 = load i64, ptr %t5155
  %t5157 = inttoptr i64 %t5156 to ptr
  %t5158 = call fastcc i64%t5157(i64 %t5153, i64 4, i64 %a0, i64 %a1, i64 %t5152, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5159 = call i64 @rt_cdr(i64 %t5158)
  %t5160 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5160)
  %t5161 = and i64 %t5160, -8
  %t5162 = inttoptr i64 %t5161 to ptr
  %t5163 = load i64, ptr %t5162
  %t5164 = inttoptr i64 %t5163 to ptr
  %t5165 = call fastcc i64%t5164(i64 %t5160, i64 1, i64 %t5159, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5166 = icmp ne i64 %t5165, 1
  br i1 %t5166, label %then1816, label %else1817
then1816:
  ret i64 %t5158
else1817:
  %t5167 = load i64, ptr @.sym.slot.305
  %t5168 = icmp eq i64 %t5167, 0
  br i1 %t5168, label %intern1818, label %interned1819
intern1818:
  %t5169 = call i64 @rt_intern(ptr @.str.sym.304)
  store i64 %t5169, ptr @.sym.slot.305
  br label %interned1819
interned1819:
  %t5170 = phi i64 [ %t5167, %else1817 ], [ %t5169, %intern1818 ]
  %t5171 = call i64 @rt_car(i64 %t5158)
  %t5172 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5172)
  %t5173 = and i64 %t5172, -8
  %t5174 = inttoptr i64 %t5173 to ptr
  %t5175 = load i64, ptr %t5174
  %t5176 = inttoptr i64 %t5175 to ptr
  %t5177 = call fastcc i64%t5176(i64 %t5172, i64 2, i64 %t5170, i64 %t5171, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5178 = call i64 @rt_cdr(i64 %t5158)
  %t5179 = call i64 @rt_cons(i64 %t5177, i64 %t5178)
  ret i64 %t5179
}

define fastcc i64 @"emit.internal:code:rd-quasi"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5183 = icmp eq i64 %argc, 4
  br i1 %t5183, label %argok1821, label %arityerr1820
arityerr1820:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.307)
  unreachable
argok1821:
  %t5184 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5184)
  %t5185 = and i64 %t5184, -8
  %t5186 = inttoptr i64 %t5185 to ptr
  %t5187 = load i64, ptr %t5186
  %t5188 = inttoptr i64 %t5187 to ptr
  %t5189 = call fastcc i64%t5188(i64 %t5184, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5190 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5190)
  %t5191 = and i64 %t5190, -8
  %t5192 = inttoptr i64 %t5191 to ptr
  %t5193 = load i64, ptr %t5192
  %t5194 = inttoptr i64 %t5193 to ptr
  %t5195 = call fastcc i64%t5194(i64 %t5190, i64 4, i64 %a0, i64 %a1, i64 %t5189, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5196 = call i64 @rt_cdr(i64 %t5195)
  %t5197 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5197)
  %t5198 = and i64 %t5197, -8
  %t5199 = inttoptr i64 %t5198 to ptr
  %t5200 = load i64, ptr %t5199
  %t5201 = inttoptr i64 %t5200 to ptr
  %t5202 = call fastcc i64%t5201(i64 %t5197, i64 1, i64 %t5196, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5203 = icmp ne i64 %t5202, 1
  br i1 %t5203, label %then1822, label %else1823
then1822:
  ret i64 %t5195
else1823:
  %t5204 = load i64, ptr @.sym.slot.309
  %t5205 = icmp eq i64 %t5204, 0
  br i1 %t5205, label %intern1824, label %interned1825
intern1824:
  %t5206 = call i64 @rt_intern(ptr @.str.sym.308)
  store i64 %t5206, ptr @.sym.slot.309
  br label %interned1825
interned1825:
  %t5207 = phi i64 [ %t5204, %else1823 ], [ %t5206, %intern1824 ]
  %t5208 = call i64 @rt_car(i64 %t5195)
  %t5209 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5209)
  %t5210 = and i64 %t5209, -8
  %t5211 = inttoptr i64 %t5210 to ptr
  %t5212 = load i64, ptr %t5211
  %t5213 = inttoptr i64 %t5212 to ptr
  %t5214 = call fastcc i64%t5213(i64 %t5209, i64 2, i64 %t5207, i64 %t5208, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5215 = call i64 @rt_cdr(i64 %t5195)
  %t5216 = call i64 @rt_cons(i64 %t5214, i64 %t5215)
  ret i64 %t5216
}

define fastcc i64 @"emit.internal:code:rd-unquote"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5220 = icmp eq i64 %argc, 4
  br i1 %t5220, label %argok1827, label %arityerr1826
arityerr1826:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.311)
  unreachable
argok1827:
  %t5221 = or i64 %a2, %a1
  %t5222 = and i64 %t5221, 7
  %t5223 = icmp eq i64 %t5222, 0
  br i1 %t5223, label %fixfast1828, label %fixslow1829
fixfast1828:
  %t5224 = icmp slt i64 %a2, %a1
  %t5225 = select i1 %t5224, i64 257, i64 1
  br label %fixmerge1830
fixslow1829:
  %t5226 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1830
fixmerge1830:
  %t5227 = phi i64 [ %t5225, %fixfast1828 ], [ %t5226, %fixslow1829 ]
  %t5228 = icmp ne i64 %t5227, 1
  br i1 %t5228, label %then1831, label %else1832
then1831:
  %t5229 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t5230 = call i64 @rt_char_to_integer(i64 %t5229)
  %t5231 = or i64 %t5230, 512
  %t5232 = and i64 %t5231, 7
  %t5233 = icmp eq i64 %t5232, 0
  br i1 %t5233, label %fixfast1834, label %fixslow1835
fixfast1834:
  %t5234 = icmp eq i64 %t5230, 512
  %t5235 = select i1 %t5234, i64 257, i64 1
  br label %fixmerge1836
fixslow1835:
  %t5236 = call i64 @rt_num_eq(i64 %t5230, i64 512)
  br label %fixmerge1836
fixmerge1836:
  %t5237 = phi i64 [ %t5235, %fixfast1834 ], [ %t5236, %fixslow1835 ]
  br label %merge1833
else1832:
  br label %merge1833
merge1833:
  %t5238 = phi i64 [ %t5237, %fixmerge1836 ], [ 1, %else1832 ]
  %t5239 = icmp ne i64 %t5238, 1
  br i1 %t5239, label %then1837, label %else1838
then1837:
  %t5240 = or i64 %a2, 8
  %t5241 = and i64 %t5240, 7
  %t5242 = icmp eq i64 %t5241, 0
  br i1 %t5242, label %fixfast1839, label %fixslow1840
fixfast1839:
  %t5243 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5244 = extractvalue {i64, i1} %t5243, 0
  %t5245 = extractvalue {i64, i1} %t5243, 1
  br i1 %t5245, label %fixslow1840, label %fixmerge1841
fixslow1840:
  %t5246 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1841
fixmerge1841:
  %t5247 = phi i64 [ %t5244, %fixfast1839 ], [ %t5246, %fixslow1840 ]
  %t5248 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5248)
  %t5249 = and i64 %t5248, -8
  %t5250 = inttoptr i64 %t5249 to ptr
  %t5251 = load i64, ptr %t5250
  %t5252 = inttoptr i64 %t5251 to ptr
  %t5253 = call fastcc i64%t5252(i64 %t5248, i64 4, i64 %a0, i64 %a1, i64 %t5247, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5254 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5254)
  %t5255 = and i64 %t5254, -8
  %t5256 = inttoptr i64 %t5255 to ptr
  %t5257 = load i64, ptr %t5256
  %t5258 = inttoptr i64 %t5257 to ptr
  %t5259 = call fastcc i64%t5258(i64 %t5254, i64 4, i64 %a0, i64 %a1, i64 %t5253, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5260 = call i64 @rt_cdr(i64 %t5259)
  %t5261 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5261)
  %t5262 = and i64 %t5261, -8
  %t5263 = inttoptr i64 %t5262 to ptr
  %t5264 = load i64, ptr %t5263
  %t5265 = inttoptr i64 %t5264 to ptr
  %t5266 = call fastcc i64%t5265(i64 %t5261, i64 1, i64 %t5260, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5267 = icmp ne i64 %t5266, 1
  br i1 %t5267, label %then1842, label %else1843
then1842:
  ret i64 %t5259
else1843:
  %t5268 = load i64, ptr @.sym.slot.313
  %t5269 = icmp eq i64 %t5268, 0
  br i1 %t5269, label %intern1844, label %interned1845
intern1844:
  %t5270 = call i64 @rt_intern(ptr @.str.sym.312)
  store i64 %t5270, ptr @.sym.slot.313
  br label %interned1845
interned1845:
  %t5271 = phi i64 [ %t5268, %else1843 ], [ %t5270, %intern1844 ]
  %t5272 = call i64 @rt_car(i64 %t5259)
  %t5273 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5273)
  %t5274 = and i64 %t5273, -8
  %t5275 = inttoptr i64 %t5274 to ptr
  %t5276 = load i64, ptr %t5275
  %t5277 = inttoptr i64 %t5276 to ptr
  %t5278 = call fastcc i64%t5277(i64 %t5273, i64 2, i64 %t5271, i64 %t5272, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5279 = call i64 @rt_cdr(i64 %t5259)
  %t5280 = call i64 @rt_cons(i64 %t5278, i64 %t5279)
  ret i64 %t5280
else1838:
  %t5281 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5281)
  %t5282 = and i64 %t5281, -8
  %t5283 = inttoptr i64 %t5282 to ptr
  %t5284 = load i64, ptr %t5283
  %t5285 = inttoptr i64 %t5284 to ptr
  %t5286 = call fastcc i64%t5285(i64 %t5281, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5287 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5287)
  %t5288 = and i64 %t5287, -8
  %t5289 = inttoptr i64 %t5288 to ptr
  %t5290 = load i64, ptr %t5289
  %t5291 = inttoptr i64 %t5290 to ptr
  %t5292 = call fastcc i64%t5291(i64 %t5287, i64 4, i64 %a0, i64 %a1, i64 %t5286, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5293 = call i64 @rt_cdr(i64 %t5292)
  %t5294 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5294)
  %t5295 = and i64 %t5294, -8
  %t5296 = inttoptr i64 %t5295 to ptr
  %t5297 = load i64, ptr %t5296
  %t5298 = inttoptr i64 %t5297 to ptr
  %t5299 = call fastcc i64%t5298(i64 %t5294, i64 1, i64 %t5293, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5300 = icmp ne i64 %t5299, 1
  br i1 %t5300, label %then1846, label %else1847
then1846:
  ret i64 %t5292
else1847:
  %t5301 = load i64, ptr @.sym.slot.315
  %t5302 = icmp eq i64 %t5301, 0
  br i1 %t5302, label %intern1848, label %interned1849
intern1848:
  %t5303 = call i64 @rt_intern(ptr @.str.sym.314)
  store i64 %t5303, ptr @.sym.slot.315
  br label %interned1849
interned1849:
  %t5304 = phi i64 [ %t5301, %else1847 ], [ %t5303, %intern1848 ]
  %t5305 = call i64 @rt_car(i64 %t5292)
  %t5306 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5306)
  %t5307 = and i64 %t5306, -8
  %t5308 = inttoptr i64 %t5307 to ptr
  %t5309 = load i64, ptr %t5308
  %t5310 = inttoptr i64 %t5309 to ptr
  %t5311 = call fastcc i64%t5310(i64 %t5306, i64 2, i64 %t5304, i64 %t5305, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5312 = call i64 @rt_cdr(i64 %t5292)
  %t5313 = call i64 @rt_cons(i64 %t5311, i64 %t5312)
  ret i64 %t5313
}

define fastcc i64 @"emit.internal:code:rd-dot?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5317 = icmp eq i64 %argc, 3
  br i1 %t5317, label %argok1851, label %arityerr1850
arityerr1850:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.317)
  unreachable
argok1851:
  %t5318 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t5319 = call i64 @rt_char_to_integer(i64 %t5318)
  %t5320 = or i64 %t5319, 368
  %t5321 = and i64 %t5320, 7
  %t5322 = icmp eq i64 %t5321, 0
  br i1 %t5322, label %fixfast1852, label %fixslow1853
fixfast1852:
  %t5323 = icmp eq i64 %t5319, 368
  %t5324 = select i1 %t5323, i64 257, i64 1
  br label %fixmerge1854
fixslow1853:
  %t5325 = call i64 @rt_num_eq(i64 %t5319, i64 368)
  br label %fixmerge1854
fixmerge1854:
  %t5326 = phi i64 [ %t5324, %fixfast1852 ], [ %t5325, %fixslow1853 ]
  %t5327 = icmp ne i64 %t5326, 1
  br i1 %t5327, label %then1855, label %else1856
then1855:
  %t5328 = or i64 %a2, 8
  %t5329 = and i64 %t5328, 7
  %t5330 = icmp eq i64 %t5329, 0
  br i1 %t5330, label %fixfast1857, label %fixslow1858
fixfast1857:
  %t5331 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5332 = extractvalue {i64, i1} %t5331, 0
  %t5333 = extractvalue {i64, i1} %t5331, 1
  br i1 %t5333, label %fixslow1858, label %fixmerge1859
fixslow1858:
  %t5334 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1859
fixmerge1859:
  %t5335 = phi i64 [ %t5332, %fixfast1857 ], [ %t5334, %fixslow1858 ]
  %t5336 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t5336)
  %t5337 = and i64 %t5336, -8
  %t5338 = inttoptr i64 %t5337 to ptr
  %t5339 = load i64, ptr %t5338
  %t5340 = inttoptr i64 %t5339 to ptr
  %t5341 = call fastcc i64%t5340(i64 %t5336, i64 3, i64 %a0, i64 %a1, i64 %t5335, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5342 = or i64 %a2, 8
  %t5343 = and i64 %t5342, 7
  %t5344 = icmp eq i64 %t5343, 0
  br i1 %t5344, label %fixfast1860, label %fixslow1861
fixfast1860:
  %t5345 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5346 = extractvalue {i64, i1} %t5345, 0
  %t5347 = extractvalue {i64, i1} %t5345, 1
  br i1 %t5347, label %fixslow1861, label %fixmerge1862
fixslow1861:
  %t5348 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1862
fixmerge1862:
  %t5349 = phi i64 [ %t5346, %fixfast1860 ], [ %t5348, %fixslow1861 ]
  %t5350 = or i64 %t5341, %t5349
  %t5351 = and i64 %t5350, 7
  %t5352 = icmp eq i64 %t5351, 0
  br i1 %t5352, label %fixfast1863, label %fixslow1864
fixfast1863:
  %t5353 = icmp eq i64 %t5341, %t5349
  %t5354 = select i1 %t5353, i64 257, i64 1
  br label %fixmerge1865
fixslow1864:
  %t5355 = call i64 @rt_num_eq(i64 %t5341, i64 %t5349)
  br label %fixmerge1865
fixmerge1865:
  %t5356 = phi i64 [ %t5354, %fixfast1863 ], [ %t5355, %fixslow1864 ]
  ret i64 %t5356
else1856:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-append-reverse"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5360 = icmp eq i64 %argc, 2
  br i1 %t5360, label %argok1867, label %arityerr1866
arityerr1866:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.319)
  unreachable
argok1867:
  %t5361 = call i64 @rt_null_p(i64 %a0)
  %t5362 = icmp ne i64 %t5361, 1
  br i1 %t5362, label %then1868, label %else1869
then1868:
  ret i64 %a1
else1869:
  %t5363 = call i64 @rt_cdr(i64 %a0)
  %t5364 = call i64 @rt_car(i64 %a0)
  %t5365 = call i64 @rt_cons(i64 %t5364, i64 %a1)
  %t5366 = load i64, ptr @"emit.internal:rd-append-reverse"
  call void @rt_check_callable(i64 %t5366)
  %t5367 = and i64 %t5366, -8
  %t5368 = inttoptr i64 %t5367 to ptr
  %t5369 = load i64, ptr %t5368
  %t5370 = inttoptr i64 %t5369 to ptr
  %t5371 = musttail call fastcc i64 %t5370(i64 %t5366, i64 2, i64 %t5363, i64 %t5365, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5371
}

define fastcc i64 @"emit.internal:code:rd-datum-comment?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5375 = icmp eq i64 %argc, 3
  br i1 %t5375, label %argok1871, label %arityerr1870
arityerr1870:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.321)
  unreachable
argok1871:
  %t5376 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t5377 = call i64 @rt_char_to_integer(i64 %t5376)
  %t5378 = or i64 %t5377, 280
  %t5379 = and i64 %t5378, 7
  %t5380 = icmp eq i64 %t5379, 0
  br i1 %t5380, label %fixfast1872, label %fixslow1873
fixfast1872:
  %t5381 = icmp eq i64 %t5377, 280
  %t5382 = select i1 %t5381, i64 257, i64 1
  br label %fixmerge1874
fixslow1873:
  %t5383 = call i64 @rt_num_eq(i64 %t5377, i64 280)
  br label %fixmerge1874
fixmerge1874:
  %t5384 = phi i64 [ %t5382, %fixfast1872 ], [ %t5383, %fixslow1873 ]
  %t5385 = icmp ne i64 %t5384, 1
  br i1 %t5385, label %then1875, label %else1876
then1875:
  %t5386 = or i64 %a2, 8
  %t5387 = and i64 %t5386, 7
  %t5388 = icmp eq i64 %t5387, 0
  br i1 %t5388, label %fixfast1877, label %fixslow1878
fixfast1877:
  %t5389 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5390 = extractvalue {i64, i1} %t5389, 0
  %t5391 = extractvalue {i64, i1} %t5389, 1
  br i1 %t5391, label %fixslow1878, label %fixmerge1879
fixslow1878:
  %t5392 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1879
fixmerge1879:
  %t5393 = phi i64 [ %t5390, %fixfast1877 ], [ %t5392, %fixslow1878 ]
  %t5394 = or i64 %t5393, %a1
  %t5395 = and i64 %t5394, 7
  %t5396 = icmp eq i64 %t5395, 0
  br i1 %t5396, label %fixfast1880, label %fixslow1881
fixfast1880:
  %t5397 = icmp slt i64 %t5393, %a1
  %t5398 = select i1 %t5397, i64 257, i64 1
  br label %fixmerge1882
fixslow1881:
  %t5399 = call i64 @rt_lt(i64 %t5393, i64 %a1)
  br label %fixmerge1882
fixmerge1882:
  %t5400 = phi i64 [ %t5398, %fixfast1880 ], [ %t5399, %fixslow1881 ]
  %t5401 = icmp ne i64 %t5400, 1
  br i1 %t5401, label %then1883, label %else1884
then1883:
  %t5402 = or i64 %a2, 8
  %t5403 = and i64 %t5402, 7
  %t5404 = icmp eq i64 %t5403, 0
  br i1 %t5404, label %fixfast1885, label %fixslow1886
fixfast1885:
  %t5405 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5406 = extractvalue {i64, i1} %t5405, 0
  %t5407 = extractvalue {i64, i1} %t5405, 1
  br i1 %t5407, label %fixslow1886, label %fixmerge1887
fixslow1886:
  %t5408 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1887
fixmerge1887:
  %t5409 = phi i64 [ %t5406, %fixfast1885 ], [ %t5408, %fixslow1886 ]
  %t5410 = call i64 @rt_string_ref(i64 %a0, i64 %t5409)
  %t5411 = call i64 @rt_char_to_integer(i64 %t5410)
  %t5412 = or i64 %t5411, 472
  %t5413 = and i64 %t5412, 7
  %t5414 = icmp eq i64 %t5413, 0
  br i1 %t5414, label %fixfast1888, label %fixslow1889
fixfast1888:
  %t5415 = icmp eq i64 %t5411, 472
  %t5416 = select i1 %t5415, i64 257, i64 1
  br label %fixmerge1890
fixslow1889:
  %t5417 = call i64 @rt_num_eq(i64 %t5411, i64 472)
  br label %fixmerge1890
fixmerge1890:
  %t5418 = phi i64 [ %t5416, %fixfast1888 ], [ %t5417, %fixslow1889 ]
  ret i64 %t5418
else1884:
  ret i64 1
else1876:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5422 = icmp eq i64 %argc, 6
  br i1 %t5422, label %argok1892, label %arityerr1891
arityerr1891:
  call void @rt_arity_error(i64 6, i64 %argc, ptr @.proc.323)
  unreachable
argok1892:
  %t5423 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5423)
  %t5424 = and i64 %t5423, -8
  %t5425 = inttoptr i64 %t5424 to ptr
  %t5426 = load i64, ptr %t5425
  %t5427 = inttoptr i64 %t5426 to ptr
  %t5428 = call fastcc i64%t5427(i64 %t5423, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a4, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5429 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5429)
  %t5430 = and i64 %t5429, -8
  %t5431 = inttoptr i64 %t5430 to ptr
  %t5432 = load i64, ptr %t5431
  %t5433 = inttoptr i64 %t5432 to ptr
  %t5434 = call fastcc i64%t5433(i64 %t5429, i64 1, i64 %t5428, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5435 = icmp ne i64 %t5434, 1
  br i1 %t5435, label %then1893, label %else1894
then1893:
  %t5436 = load i64, ptr @.sym.slot.325
  %t5437 = icmp eq i64 %t5436, 0
  br i1 %t5437, label %intern1895, label %interned1896
intern1895:
  %t5438 = call i64 @rt_intern(ptr @.str.sym.324)
  store i64 %t5438, ptr @.sym.slot.325
  br label %interned1896
interned1896:
  %t5439 = phi i64 [ %t5436, %then1893 ], [ %t5438, %intern1895 ]
  %t5440 = call i64 @rt_cons(i64 %t5439, i64 %t5428)
  ret i64 %t5440
else1894:
  %t5441 = or i64 %t5428, %a1
  %t5442 = and i64 %t5441, 7
  %t5443 = icmp eq i64 %t5442, 0
  br i1 %t5443, label %fixfast1897, label %fixslow1898
fixfast1897:
  %t5444 = icmp slt i64 %t5428, %a1
  %t5445 = select i1 %t5444, i64 257, i64 1
  br label %fixmerge1899
fixslow1898:
  %t5446 = call i64 @rt_lt(i64 %t5428, i64 %a1)
  br label %fixmerge1899
fixmerge1899:
  %t5447 = phi i64 [ %t5445, %fixfast1897 ], [ %t5446, %fixslow1898 ]
  %t5448 = icmp ne i64 %t5447, 1
  br i1 %t5448, label %then1900, label %else1901
then1900:
  %t5449 = call i64 @rt_string_ref(i64 %a0, i64 %t5428)
  %t5450 = call i64 @rt_char_to_integer(i64 %t5449)
  %t5451 = or i64 %t5450, 328
  %t5452 = and i64 %t5451, 7
  %t5453 = icmp eq i64 %t5452, 0
  br i1 %t5453, label %fixfast1902, label %fixslow1903
fixfast1902:
  %t5454 = icmp eq i64 %t5450, 328
  %t5455 = select i1 %t5454, i64 257, i64 1
  br label %fixmerge1904
fixslow1903:
  %t5456 = call i64 @rt_num_eq(i64 %t5450, i64 328)
  br label %fixmerge1904
fixmerge1904:
  %t5457 = phi i64 [ %t5455, %fixfast1902 ], [ %t5456, %fixslow1903 ]
  %t5458 = icmp ne i64 %t5457, 1
  br i1 %t5458, label %then1905, label %else1906
then1905:
  br label %merge1907
else1906:
  %t5459 = or i64 %t5450, 744
  %t5460 = and i64 %t5459, 7
  %t5461 = icmp eq i64 %t5460, 0
  br i1 %t5461, label %fixfast1908, label %fixslow1909
fixfast1908:
  %t5462 = icmp eq i64 %t5450, 744
  %t5463 = select i1 %t5462, i64 257, i64 1
  br label %fixmerge1910
fixslow1909:
  %t5464 = call i64 @rt_num_eq(i64 %t5450, i64 744)
  br label %fixmerge1910
fixmerge1910:
  %t5465 = phi i64 [ %t5463, %fixfast1908 ], [ %t5464, %fixslow1909 ]
  br label %merge1907
merge1907:
  %t5466 = phi i64 [ %t5457, %then1905 ], [ %t5465, %fixmerge1910 ]
  %t5467 = icmp ne i64 %t5466, 1
  br i1 %t5467, label %then1911, label %else1912
then1911:
  %t5468 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t5468)
  %t5469 = and i64 %t5468, -8
  %t5470 = inttoptr i64 %t5469 to ptr
  %t5471 = load i64, ptr %t5470
  %t5472 = inttoptr i64 %t5471 to ptr
  %t5473 = call fastcc i64%t5472(i64 %t5468, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5474 = or i64 %t5428, 8
  %t5475 = and i64 %t5474, 7
  %t5476 = icmp eq i64 %t5475, 0
  br i1 %t5476, label %fixfast1913, label %fixslow1914
fixfast1913:
  %t5477 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5428, i64 8)
  %t5478 = extractvalue {i64, i1} %t5477, 0
  %t5479 = extractvalue {i64, i1} %t5477, 1
  br i1 %t5479, label %fixslow1914, label %fixmerge1915
fixslow1914:
  %t5480 = call i64 @rt_add(i64 %t5428, i64 8)
  br label %fixmerge1915
fixmerge1915:
  %t5481 = phi i64 [ %t5478, %fixfast1913 ], [ %t5480, %fixslow1914 ]
  %t5482 = call i64 @rt_cons(i64 %t5473, i64 %t5481)
  ret i64 %t5482
else1912:
  %t5483 = load i64, ptr @"emit.internal:rd-datum-comment?"
  call void @rt_check_callable(i64 %t5483)
  %t5484 = and i64 %t5483, -8
  %t5485 = inttoptr i64 %t5484 to ptr
  %t5486 = load i64, ptr %t5485
  %t5487 = inttoptr i64 %t5486 to ptr
  %t5488 = call fastcc i64%t5487(i64 %t5483, i64 3, i64 %a0, i64 %a1, i64 %t5428, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5489 = icmp ne i64 %t5488, 1
  br i1 %t5489, label %then1916, label %else1917
then1916:
  %t5490 = load i64, ptr @"emit.internal:rd-state-child"
  call void @rt_check_callable(i64 %t5490)
  %t5491 = and i64 %t5490, -8
  %t5492 = inttoptr i64 %t5491 to ptr
  %t5493 = load i64, ptr %t5492
  %t5494 = inttoptr i64 %t5493 to ptr
  %t5495 = call fastcc i64%t5494(i64 %t5490, i64 1, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5496 = or i64 %t5428, 16
  %t5497 = and i64 %t5496, 7
  %t5498 = icmp eq i64 %t5497, 0
  br i1 %t5498, label %fixfast1918, label %fixslow1919
fixfast1918:
  %t5499 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5428, i64 16)
  %t5500 = extractvalue {i64, i1} %t5499, 0
  %t5501 = extractvalue {i64, i1} %t5499, 1
  br i1 %t5501, label %fixslow1919, label %fixmerge1920
fixslow1919:
  %t5502 = call i64 @rt_add(i64 %t5428, i64 16)
  br label %fixmerge1920
fixmerge1920:
  %t5503 = phi i64 [ %t5500, %fixfast1918 ], [ %t5502, %fixslow1919 ]
  %t5504 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5504)
  %t5505 = and i64 %t5504, -8
  %t5506 = inttoptr i64 %t5505 to ptr
  %t5507 = load i64, ptr %t5506
  %t5508 = inttoptr i64 %t5507 to ptr
  %t5509 = call fastcc i64%t5508(i64 %t5504, i64 4, i64 %a0, i64 %a1, i64 %t5503, i64 %t5495, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5510 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5510)
  %t5511 = and i64 %t5510, -8
  %t5512 = inttoptr i64 %t5511 to ptr
  %t5513 = load i64, ptr %t5512
  %t5514 = inttoptr i64 %t5513 to ptr
  %t5515 = call fastcc i64%t5514(i64 %t5510, i64 4, i64 %a0, i64 %a1, i64 %t5509, i64 %t5495, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5516 = load i64, ptr @"emit.internal:rd-finish"
  call void @rt_check_callable(i64 %t5516)
  %t5517 = and i64 %t5516, -8
  %t5518 = inttoptr i64 %t5517 to ptr
  %t5519 = load i64, ptr %t5518
  %t5520 = inttoptr i64 %t5519 to ptr
  %t5521 = call fastcc i64%t5520(i64 %t5516, i64 2, i64 %t5495, i64 %t5515, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5522 = call i64 @rt_cdr(i64 %t5521)
  %t5523 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5523)
  %t5524 = and i64 %t5523, -8
  %t5525 = inttoptr i64 %t5524 to ptr
  %t5526 = load i64, ptr %t5525
  %t5527 = inttoptr i64 %t5526 to ptr
  %t5528 = call fastcc i64%t5527(i64 %t5523, i64 1, i64 %t5522, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5529 = icmp ne i64 %t5528, 1
  br i1 %t5529, label %then1921, label %else1922
then1921:
  ret i64 %t5521
else1922:
  %t5530 = call i64 @rt_cdr(i64 %t5521)
  %t5531 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t5531)
  %t5532 = and i64 %t5531, -8
  %t5533 = inttoptr i64 %t5532 to ptr
  %t5534 = load i64, ptr %t5533
  %t5535 = inttoptr i64 %t5534 to ptr
  %t5536 = musttail call fastcc i64 %t5535(i64 %t5531, i64 6, i64 %a0, i64 %a1, i64 %t5530, i64 %a3, i64 %a4, i64 %a5, i64 0, i64 0, ptr null)
  ret i64 %t5536
else1917:
  %t5537 = load i64, ptr @"emit.internal:rd-dot?"
  call void @rt_check_callable(i64 %t5537)
  %t5538 = and i64 %t5537, -8
  %t5539 = inttoptr i64 %t5538 to ptr
  %t5540 = load i64, ptr %t5539
  %t5541 = inttoptr i64 %t5540 to ptr
  %t5542 = call fastcc i64%t5541(i64 %t5537, i64 3, i64 %a0, i64 %a1, i64 %t5428, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5543 = icmp ne i64 %t5542, 1
  br i1 %t5543, label %then1923, label %else1924
then1923:
  %t5544 = call i64 @rt_null_p(i64 %a3)
  %t5545 = icmp ne i64 %t5544, 1
  br i1 %t5545, label %then1925, label %else1926
then1925:
  %t5546 = load i64, ptr @.sym.slot.187
  %t5547 = icmp eq i64 %t5546, 0
  br i1 %t5547, label %intern1927, label %interned1928
intern1927:
  %t5548 = call i64 @rt_intern(ptr @.str.sym.186)
  store i64 %t5548, ptr @.sym.slot.187
  br label %interned1928
interned1928:
  %t5549 = phi i64 [ %t5546, %then1925 ], [ %t5548, %intern1927 ]
  %t5550 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5550)
  %t5551 = and i64 %t5550, -8
  %t5552 = inttoptr i64 %t5551 to ptr
  %t5553 = load i64, ptr %t5552
  %t5554 = inttoptr i64 %t5553 to ptr
  %t5555 = musttail call fastcc i64 %t5554(i64 %t5550, i64 2, i64 %t5549, i64 %t5428, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5555
else1926:
  %t5556 = or i64 %t5428, 8
  %t5557 = and i64 %t5556, 7
  %t5558 = icmp eq i64 %t5557, 0
  br i1 %t5558, label %fixfast1929, label %fixslow1930
fixfast1929:
  %t5559 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5428, i64 8)
  %t5560 = extractvalue {i64, i1} %t5559, 0
  %t5561 = extractvalue {i64, i1} %t5559, 1
  br i1 %t5561, label %fixslow1930, label %fixmerge1931
fixslow1930:
  %t5562 = call i64 @rt_add(i64 %t5428, i64 8)
  br label %fixmerge1931
fixmerge1931:
  %t5563 = phi i64 [ %t5560, %fixfast1929 ], [ %t5562, %fixslow1930 ]
  %t5564 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5564)
  %t5565 = and i64 %t5564, -8
  %t5566 = inttoptr i64 %t5565 to ptr
  %t5567 = load i64, ptr %t5566
  %t5568 = inttoptr i64 %t5567 to ptr
  %t5569 = call fastcc i64%t5568(i64 %t5564, i64 4, i64 %a0, i64 %a1, i64 %t5563, i64 %a4, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5570 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5570)
  %t5571 = and i64 %t5570, -8
  %t5572 = inttoptr i64 %t5571 to ptr
  %t5573 = load i64, ptr %t5572
  %t5574 = inttoptr i64 %t5573 to ptr
  %t5575 = call fastcc i64%t5574(i64 %t5570, i64 4, i64 %a0, i64 %a1, i64 %t5569, i64 %a4, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5576 = call i64 @rt_cdr(i64 %t5575)
  %t5577 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5577)
  %t5578 = and i64 %t5577, -8
  %t5579 = inttoptr i64 %t5578 to ptr
  %t5580 = load i64, ptr %t5579
  %t5581 = inttoptr i64 %t5580 to ptr
  %t5582 = call fastcc i64%t5581(i64 %t5577, i64 1, i64 %t5576, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5583 = icmp ne i64 %t5582, 1
  br i1 %t5583, label %then1932, label %else1933
then1932:
  ret i64 %t5575
else1933:
  %t5584 = call i64 @rt_cdr(i64 %t5575)
  %t5585 = call i64 @rt_car(i64 %t5575)
  %t5586 = load i64, ptr @"emit.internal:rd-append-reverse"
  call void @rt_check_callable(i64 %t5586)
  %t5587 = and i64 %t5586, -8
  %t5588 = inttoptr i64 %t5587 to ptr
  %t5589 = load i64, ptr %t5588
  %t5590 = inttoptr i64 %t5589 to ptr
  %t5591 = call fastcc i64%t5590(i64 %t5586, i64 2, i64 %a3, i64 %t5585, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5592 = load i64, ptr @"emit.internal:rd-list-close"
  call void @rt_check_callable(i64 %t5592)
  %t5593 = and i64 %t5592, -8
  %t5594 = inttoptr i64 %t5593 to ptr
  %t5595 = load i64, ptr %t5594
  %t5596 = inttoptr i64 %t5595 to ptr
  %t5597 = musttail call fastcc i64 %t5596(i64 %t5592, i64 6, i64 %a0, i64 %a1, i64 %t5584, i64 %a4, i64 %a5, i64 %t5591, i64 0, i64 0, ptr null)
  ret i64 %t5597
else1924:
  %t5598 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5598)
  %t5599 = and i64 %t5598, -8
  %t5600 = inttoptr i64 %t5599 to ptr
  %t5601 = load i64, ptr %t5600
  %t5602 = inttoptr i64 %t5601 to ptr
  %t5603 = call fastcc i64%t5602(i64 %t5598, i64 4, i64 %a0, i64 %a1, i64 %t5428, i64 %a4, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5604 = call i64 @rt_cdr(i64 %t5603)
  %t5605 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5605)
  %t5606 = and i64 %t5605, -8
  %t5607 = inttoptr i64 %t5606 to ptr
  %t5608 = load i64, ptr %t5607
  %t5609 = inttoptr i64 %t5608 to ptr
  %t5610 = call fastcc i64%t5609(i64 %t5605, i64 1, i64 %t5604, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5611 = icmp ne i64 %t5610, 1
  br i1 %t5611, label %then1934, label %else1935
then1934:
  ret i64 %t5603
else1935:
  %t5612 = call i64 @rt_cdr(i64 %t5603)
  %t5613 = call i64 @rt_car(i64 %t5603)
  %t5614 = call i64 @rt_cons(i64 %t5613, i64 %a3)
  %t5615 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t5615)
  %t5616 = and i64 %t5615, -8
  %t5617 = inttoptr i64 %t5616 to ptr
  %t5618 = load i64, ptr %t5617
  %t5619 = inttoptr i64 %t5618 to ptr
  %t5620 = musttail call fastcc i64 %t5619(i64 %t5615, i64 6, i64 %a0, i64 %a1, i64 %t5612, i64 %t5614, i64 %a4, i64 %a5, i64 0, i64 0, ptr null)
  ret i64 %t5620
else1901:
  %t5621 = load i64, ptr @.sym.slot.327
  %t5622 = icmp eq i64 %t5621, 0
  br i1 %t5622, label %intern1936, label %interned1937
intern1936:
  %t5623 = call i64 @rt_intern(ptr @.str.sym.326)
  store i64 %t5623, ptr @.sym.slot.327
  br label %interned1937
interned1937:
  %t5624 = phi i64 [ %t5621, %else1901 ], [ %t5623, %intern1936 ]
  %t5625 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5625)
  %t5626 = and i64 %t5625, -8
  %t5627 = inttoptr i64 %t5626 to ptr
  %t5628 = load i64, ptr %t5627
  %t5629 = inttoptr i64 %t5628 to ptr
  %t5630 = musttail call fastcc i64 %t5629(i64 %t5625, i64 2, i64 %t5624, i64 %a5, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5630
}

define fastcc i64 @"emit.internal:code:rd-list-close"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5634 = icmp eq i64 %argc, 6
  br i1 %t5634, label %argok1939, label %arityerr1938
arityerr1938:
  call void @rt_arity_error(i64 6, i64 %argc, ptr @.proc.329)
  unreachable
argok1939:
  %t5635 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5635)
  %t5636 = and i64 %t5635, -8
  %t5637 = inttoptr i64 %t5636 to ptr
  %t5638 = load i64, ptr %t5637
  %t5639 = inttoptr i64 %t5638 to ptr
  %t5640 = call fastcc i64%t5639(i64 %t5635, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5641 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5641)
  %t5642 = and i64 %t5641, -8
  %t5643 = inttoptr i64 %t5642 to ptr
  %t5644 = load i64, ptr %t5643
  %t5645 = inttoptr i64 %t5644 to ptr
  %t5646 = call fastcc i64%t5645(i64 %t5641, i64 1, i64 %t5640, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5647 = icmp ne i64 %t5646, 1
  br i1 %t5647, label %then1940, label %else1941
then1940:
  %t5648 = load i64, ptr @.sym.slot.325
  %t5649 = icmp eq i64 %t5648, 0
  br i1 %t5649, label %intern1942, label %interned1943
intern1942:
  %t5650 = call i64 @rt_intern(ptr @.str.sym.324)
  store i64 %t5650, ptr @.sym.slot.325
  br label %interned1943
interned1943:
  %t5651 = phi i64 [ %t5648, %then1940 ], [ %t5650, %intern1942 ]
  %t5652 = call i64 @rt_cons(i64 %t5651, i64 %t5640)
  ret i64 %t5652
else1941:
  %t5653 = or i64 %a1, %t5640
  %t5654 = and i64 %t5653, 7
  %t5655 = icmp eq i64 %t5654, 0
  br i1 %t5655, label %fixfast1944, label %fixslow1945
fixfast1944:
  %t5656 = icmp slt i64 %a1, %t5640
  %t5657 = select i1 %t5656, i64 257, i64 1
  br label %fixmerge1946
fixslow1945:
  %t5658 = call i64 @rt_lt(i64 %a1, i64 %t5640)
  br label %fixmerge1946
fixmerge1946:
  %t5659 = phi i64 [ %t5657, %fixfast1944 ], [ %t5658, %fixslow1945 ]
  %t5660 = icmp ne i64 %t5659, 1
  br i1 %t5660, label %then1947, label %else1948
then1947:
  br label %merge1949
else1948:
  %t5661 = or i64 %a1, %t5640
  %t5662 = and i64 %t5661, 7
  %t5663 = icmp eq i64 %t5662, 0
  br i1 %t5663, label %fixfast1950, label %fixslow1951
fixfast1950:
  %t5664 = icmp eq i64 %a1, %t5640
  %t5665 = select i1 %t5664, i64 257, i64 1
  br label %fixmerge1952
fixslow1951:
  %t5666 = call i64 @rt_num_eq(i64 %a1, i64 %t5640)
  br label %fixmerge1952
fixmerge1952:
  %t5667 = phi i64 [ %t5665, %fixfast1950 ], [ %t5666, %fixslow1951 ]
  br label %merge1949
merge1949:
  %t5668 = phi i64 [ 257, %then1947 ], [ %t5667, %fixmerge1952 ]
  %t5669 = icmp ne i64 %t5668, 1
  br i1 %t5669, label %then1953, label %else1954
then1953:
  %t5670 = load i64, ptr @.sym.slot.327
  %t5671 = icmp eq i64 %t5670, 0
  br i1 %t5671, label %intern1955, label %interned1956
intern1955:
  %t5672 = call i64 @rt_intern(ptr @.str.sym.326)
  store i64 %t5672, ptr @.sym.slot.327
  br label %interned1956
interned1956:
  %t5673 = phi i64 [ %t5670, %then1953 ], [ %t5672, %intern1955 ]
  %t5674 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5674)
  %t5675 = and i64 %t5674, -8
  %t5676 = inttoptr i64 %t5675 to ptr
  %t5677 = load i64, ptr %t5676
  %t5678 = inttoptr i64 %t5677 to ptr
  %t5679 = musttail call fastcc i64 %t5678(i64 %t5674, i64 2, i64 %t5673, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5679
else1954:
  %t5680 = call i64 @rt_string_ref(i64 %a0, i64 %t5640)
  %t5681 = call i64 @rt_char_to_integer(i64 %t5680)
  %t5682 = or i64 %t5681, 328
  %t5683 = and i64 %t5682, 7
  %t5684 = icmp eq i64 %t5683, 0
  br i1 %t5684, label %fixfast1957, label %fixslow1958
fixfast1957:
  %t5685 = icmp eq i64 %t5681, 328
  %t5686 = select i1 %t5685, i64 257, i64 1
  br label %fixmerge1959
fixslow1958:
  %t5687 = call i64 @rt_num_eq(i64 %t5681, i64 328)
  br label %fixmerge1959
fixmerge1959:
  %t5688 = phi i64 [ %t5686, %fixfast1957 ], [ %t5687, %fixslow1958 ]
  %t5689 = icmp ne i64 %t5688, 1
  br i1 %t5689, label %then1960, label %else1961
then1960:
  br label %merge1962
else1961:
  %t5690 = or i64 %t5681, 744
  %t5691 = and i64 %t5690, 7
  %t5692 = icmp eq i64 %t5691, 0
  br i1 %t5692, label %fixfast1963, label %fixslow1964
fixfast1963:
  %t5693 = icmp eq i64 %t5681, 744
  %t5694 = select i1 %t5693, i64 257, i64 1
  br label %fixmerge1965
fixslow1964:
  %t5695 = call i64 @rt_num_eq(i64 %t5681, i64 744)
  br label %fixmerge1965
fixmerge1965:
  %t5696 = phi i64 [ %t5694, %fixfast1963 ], [ %t5695, %fixslow1964 ]
  br label %merge1962
merge1962:
  %t5697 = phi i64 [ %t5688, %then1960 ], [ %t5696, %fixmerge1965 ]
  %t5698 = icmp ne i64 %t5697, 1
  br i1 %t5698, label %then1966, label %else1967
then1966:
  %t5699 = or i64 %t5640, 8
  %t5700 = and i64 %t5699, 7
  %t5701 = icmp eq i64 %t5700, 0
  br i1 %t5701, label %fixfast1968, label %fixslow1969
fixfast1968:
  %t5702 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5640, i64 8)
  %t5703 = extractvalue {i64, i1} %t5702, 0
  %t5704 = extractvalue {i64, i1} %t5702, 1
  br i1 %t5704, label %fixslow1969, label %fixmerge1970
fixslow1969:
  %t5705 = call i64 @rt_add(i64 %t5640, i64 8)
  br label %fixmerge1970
fixmerge1970:
  %t5706 = phi i64 [ %t5703, %fixfast1968 ], [ %t5705, %fixslow1969 ]
  %t5707 = call i64 @rt_cons(i64 %a5, i64 %t5706)
  ret i64 %t5707
else1967:
  %t5708 = load i64, ptr @"emit.internal:rd-datum-comment?"
  call void @rt_check_callable(i64 %t5708)
  %t5709 = and i64 %t5708, -8
  %t5710 = inttoptr i64 %t5709 to ptr
  %t5711 = load i64, ptr %t5710
  %t5712 = inttoptr i64 %t5711 to ptr
  %t5713 = call fastcc i64%t5712(i64 %t5708, i64 3, i64 %a0, i64 %a1, i64 %t5640, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5714 = icmp ne i64 %t5713, 1
  br i1 %t5714, label %then1971, label %else1972
then1971:
  %t5715 = load i64, ptr @"emit.internal:rd-state-child"
  call void @rt_check_callable(i64 %t5715)
  %t5716 = and i64 %t5715, -8
  %t5717 = inttoptr i64 %t5716 to ptr
  %t5718 = load i64, ptr %t5717
  %t5719 = inttoptr i64 %t5718 to ptr
  %t5720 = call fastcc i64%t5719(i64 %t5715, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5721 = or i64 %t5640, 16
  %t5722 = and i64 %t5721, 7
  %t5723 = icmp eq i64 %t5722, 0
  br i1 %t5723, label %fixfast1973, label %fixslow1974
fixfast1973:
  %t5724 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5640, i64 16)
  %t5725 = extractvalue {i64, i1} %t5724, 0
  %t5726 = extractvalue {i64, i1} %t5724, 1
  br i1 %t5726, label %fixslow1974, label %fixmerge1975
fixslow1974:
  %t5727 = call i64 @rt_add(i64 %t5640, i64 16)
  br label %fixmerge1975
fixmerge1975:
  %t5728 = phi i64 [ %t5725, %fixfast1973 ], [ %t5727, %fixslow1974 ]
  %t5729 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5729)
  %t5730 = and i64 %t5729, -8
  %t5731 = inttoptr i64 %t5730 to ptr
  %t5732 = load i64, ptr %t5731
  %t5733 = inttoptr i64 %t5732 to ptr
  %t5734 = call fastcc i64%t5733(i64 %t5729, i64 4, i64 %a0, i64 %a1, i64 %t5728, i64 %t5720, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5735 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5735)
  %t5736 = and i64 %t5735, -8
  %t5737 = inttoptr i64 %t5736 to ptr
  %t5738 = load i64, ptr %t5737
  %t5739 = inttoptr i64 %t5738 to ptr
  %t5740 = call fastcc i64%t5739(i64 %t5735, i64 4, i64 %a0, i64 %a1, i64 %t5734, i64 %t5720, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5741 = load i64, ptr @"emit.internal:rd-finish"
  call void @rt_check_callable(i64 %t5741)
  %t5742 = and i64 %t5741, -8
  %t5743 = inttoptr i64 %t5742 to ptr
  %t5744 = load i64, ptr %t5743
  %t5745 = inttoptr i64 %t5744 to ptr
  %t5746 = call fastcc i64%t5745(i64 %t5741, i64 2, i64 %t5720, i64 %t5740, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5747 = call i64 @rt_cdr(i64 %t5746)
  %t5748 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5748)
  %t5749 = and i64 %t5748, -8
  %t5750 = inttoptr i64 %t5749 to ptr
  %t5751 = load i64, ptr %t5750
  %t5752 = inttoptr i64 %t5751 to ptr
  %t5753 = call fastcc i64%t5752(i64 %t5748, i64 1, i64 %t5747, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5754 = icmp ne i64 %t5753, 1
  br i1 %t5754, label %then1976, label %else1977
then1976:
  ret i64 %t5746
else1977:
  %t5755 = call i64 @rt_cdr(i64 %t5746)
  %t5756 = load i64, ptr @"emit.internal:rd-list-close"
  call void @rt_check_callable(i64 %t5756)
  %t5757 = and i64 %t5756, -8
  %t5758 = inttoptr i64 %t5757 to ptr
  %t5759 = load i64, ptr %t5758
  %t5760 = inttoptr i64 %t5759 to ptr
  %t5761 = musttail call fastcc i64 %t5760(i64 %t5756, i64 6, i64 %a0, i64 %a1, i64 %t5755, i64 %a3, i64 %a4, i64 %a5, i64 0, i64 0, ptr null)
  ret i64 %t5761
else1972:
  %t5762 = load i64, ptr @.sym.slot.187
  %t5763 = icmp eq i64 %t5762, 0
  br i1 %t5763, label %intern1978, label %interned1979
intern1978:
  %t5764 = call i64 @rt_intern(ptr @.str.sym.186)
  store i64 %t5764, ptr @.sym.slot.187
  br label %interned1979
interned1979:
  %t5765 = phi i64 [ %t5762, %else1972 ], [ %t5764, %intern1978 ]
  %t5766 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5766)
  %t5767 = and i64 %t5766, -8
  %t5768 = inttoptr i64 %t5767 to ptr
  %t5769 = load i64, ptr %t5768
  %t5770 = inttoptr i64 %t5769 to ptr
  %t5771 = musttail call fastcc i64 %t5770(i64 %t5766, i64 2, i64 %t5765, i64 %t5640, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5771
}

define fastcc i64 @"emit.internal:code:rd-datum"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5775 = icmp eq i64 %argc, 4
  br i1 %t5775, label %argok1981, label %arityerr1980
arityerr1980:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.331)
  unreachable
argok1981:
  %t5776 = or i64 0, %a2
  %t5777 = and i64 %t5776, 7
  %t5778 = icmp eq i64 %t5777, 0
  br i1 %t5778, label %fixfast1982, label %fixslow1983
fixfast1982:
  %t5779 = icmp slt i64 0, %a2
  %t5780 = select i1 %t5779, i64 257, i64 1
  br label %fixmerge1984
fixslow1983:
  %t5781 = call i64 @rt_lt(i64 0, i64 %a2)
  br label %fixmerge1984
fixmerge1984:
  %t5782 = phi i64 [ %t5780, %fixfast1982 ], [ %t5781, %fixslow1983 ]
  %t5783 = icmp ne i64 %t5782, 1
  br i1 %t5783, label %then1985, label %else1986
then1985:
  br label %merge1987
else1986:
  %t5784 = or i64 0, %a2
  %t5785 = and i64 %t5784, 7
  %t5786 = icmp eq i64 %t5785, 0
  br i1 %t5786, label %fixfast1988, label %fixslow1989
fixfast1988:
  %t5787 = icmp eq i64 0, %a2
  %t5788 = select i1 %t5787, i64 257, i64 1
  br label %fixmerge1990
fixslow1989:
  %t5789 = call i64 @rt_num_eq(i64 0, i64 %a2)
  br label %fixmerge1990
fixmerge1990:
  %t5790 = phi i64 [ %t5788, %fixfast1988 ], [ %t5789, %fixslow1989 ]
  br label %merge1987
merge1987:
  %t5791 = phi i64 [ 257, %then1985 ], [ %t5790, %fixmerge1990 ]
  %t5792 = icmp ne i64 %t5791, 1
  br i1 %t5792, label %then1991, label %else1992
then1991:
  %t5793 = or i64 %a2, %a1
  %t5794 = and i64 %t5793, 7
  %t5795 = icmp eq i64 %t5794, 0
  br i1 %t5795, label %fixfast1994, label %fixslow1995
fixfast1994:
  %t5796 = icmp slt i64 %a2, %a1
  %t5797 = select i1 %t5796, i64 257, i64 1
  br label %fixmerge1996
fixslow1995:
  %t5798 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1996
fixmerge1996:
  %t5799 = phi i64 [ %t5797, %fixfast1994 ], [ %t5798, %fixslow1995 ]
  br label %merge1993
else1992:
  br label %merge1993
merge1993:
  %t5800 = phi i64 [ %t5799, %fixmerge1996 ], [ 1, %else1992 ]
  %t5801 = icmp ne i64 %t5800, 1
  br i1 %t5801, label %then1997, label %else1998
then1997:
  %t5802 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t5803 = call i64 @rt_char_to_integer(i64 %t5802)
  %t5804 = or i64 %t5803, 320
  %t5805 = and i64 %t5804, 7
  %t5806 = icmp eq i64 %t5805, 0
  br i1 %t5806, label %fixfast1999, label %fixslow2000
fixfast1999:
  %t5807 = icmp eq i64 %t5803, 320
  %t5808 = select i1 %t5807, i64 257, i64 1
  br label %fixmerge2001
fixslow2000:
  %t5809 = call i64 @rt_num_eq(i64 %t5803, i64 320)
  br label %fixmerge2001
fixmerge2001:
  %t5810 = phi i64 [ %t5808, %fixfast1999 ], [ %t5809, %fixslow2000 ]
  %t5811 = icmp ne i64 %t5810, 1
  br i1 %t5811, label %then2002, label %else2003
then2002:
  %t5812 = or i64 %a2, 8
  %t5813 = and i64 %t5812, 7
  %t5814 = icmp eq i64 %t5813, 0
  br i1 %t5814, label %fixfast2004, label %fixslow2005
fixfast2004:
  %t5815 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5816 = extractvalue {i64, i1} %t5815, 0
  %t5817 = extractvalue {i64, i1} %t5815, 1
  br i1 %t5817, label %fixslow2005, label %fixmerge2006
fixslow2005:
  %t5818 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2006
fixmerge2006:
  %t5819 = phi i64 [ %t5816, %fixfast2004 ], [ %t5818, %fixslow2005 ]
  %t5820 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t5820)
  %t5821 = and i64 %t5820, -8
  %t5822 = inttoptr i64 %t5821 to ptr
  %t5823 = load i64, ptr %t5822
  %t5824 = inttoptr i64 %t5823 to ptr
  %t5825 = musttail call fastcc i64 %t5824(i64 %t5820, i64 6, i64 %a0, i64 %a1, i64 %t5819, i64 2, i64 %a3, i64 %a2, i64 0, i64 0, ptr null)
  ret i64 %t5825
else2003:
  %t5826 = or i64 %t5803, 728
  %t5827 = and i64 %t5826, 7
  %t5828 = icmp eq i64 %t5827, 0
  br i1 %t5828, label %fixfast2007, label %fixslow2008
fixfast2007:
  %t5829 = icmp eq i64 %t5803, 728
  %t5830 = select i1 %t5829, i64 257, i64 1
  br label %fixmerge2009
fixslow2008:
  %t5831 = call i64 @rt_num_eq(i64 %t5803, i64 728)
  br label %fixmerge2009
fixmerge2009:
  %t5832 = phi i64 [ %t5830, %fixfast2007 ], [ %t5831, %fixslow2008 ]
  %t5833 = icmp ne i64 %t5832, 1
  br i1 %t5833, label %then2010, label %else2011
then2010:
  %t5834 = or i64 %a2, 8
  %t5835 = and i64 %t5834, 7
  %t5836 = icmp eq i64 %t5835, 0
  br i1 %t5836, label %fixfast2012, label %fixslow2013
fixfast2012:
  %t5837 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5838 = extractvalue {i64, i1} %t5837, 0
  %t5839 = extractvalue {i64, i1} %t5837, 1
  br i1 %t5839, label %fixslow2013, label %fixmerge2014
fixslow2013:
  %t5840 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2014
fixmerge2014:
  %t5841 = phi i64 [ %t5838, %fixfast2012 ], [ %t5840, %fixslow2013 ]
  %t5842 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t5842)
  %t5843 = and i64 %t5842, -8
  %t5844 = inttoptr i64 %t5843 to ptr
  %t5845 = load i64, ptr %t5844
  %t5846 = inttoptr i64 %t5845 to ptr
  %t5847 = musttail call fastcc i64 %t5846(i64 %t5842, i64 6, i64 %a0, i64 %a1, i64 %t5841, i64 2, i64 %a3, i64 %a2, i64 0, i64 0, ptr null)
  ret i64 %t5847
else2011:
  %t5848 = or i64 %t5803, 312
  %t5849 = and i64 %t5848, 7
  %t5850 = icmp eq i64 %t5849, 0
  br i1 %t5850, label %fixfast2015, label %fixslow2016
fixfast2015:
  %t5851 = icmp eq i64 %t5803, 312
  %t5852 = select i1 %t5851, i64 257, i64 1
  br label %fixmerge2017
fixslow2016:
  %t5853 = call i64 @rt_num_eq(i64 %t5803, i64 312)
  br label %fixmerge2017
fixmerge2017:
  %t5854 = phi i64 [ %t5852, %fixfast2015 ], [ %t5853, %fixslow2016 ]
  %t5855 = icmp ne i64 %t5854, 1
  br i1 %t5855, label %then2018, label %else2019
then2018:
  %t5856 = or i64 %a2, 8
  %t5857 = and i64 %t5856, 7
  %t5858 = icmp eq i64 %t5857, 0
  br i1 %t5858, label %fixfast2020, label %fixslow2021
fixfast2020:
  %t5859 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5860 = extractvalue {i64, i1} %t5859, 0
  %t5861 = extractvalue {i64, i1} %t5859, 1
  br i1 %t5861, label %fixslow2021, label %fixmerge2022
fixslow2021:
  %t5862 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2022
fixmerge2022:
  %t5863 = phi i64 [ %t5860, %fixfast2020 ], [ %t5862, %fixslow2021 ]
  %t5864 = load i64, ptr @"emit.internal:rd-quote"
  call void @rt_check_callable(i64 %t5864)
  %t5865 = and i64 %t5864, -8
  %t5866 = inttoptr i64 %t5865 to ptr
  %t5867 = load i64, ptr %t5866
  %t5868 = inttoptr i64 %t5867 to ptr
  %t5869 = musttail call fastcc i64 %t5868(i64 %t5864, i64 4, i64 %a0, i64 %a1, i64 %t5863, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5869
else2019:
  %t5870 = or i64 %t5803, 768
  %t5871 = and i64 %t5870, 7
  %t5872 = icmp eq i64 %t5871, 0
  br i1 %t5872, label %fixfast2023, label %fixslow2024
fixfast2023:
  %t5873 = icmp eq i64 %t5803, 768
  %t5874 = select i1 %t5873, i64 257, i64 1
  br label %fixmerge2025
fixslow2024:
  %t5875 = call i64 @rt_num_eq(i64 %t5803, i64 768)
  br label %fixmerge2025
fixmerge2025:
  %t5876 = phi i64 [ %t5874, %fixfast2023 ], [ %t5875, %fixslow2024 ]
  %t5877 = icmp ne i64 %t5876, 1
  br i1 %t5877, label %then2026, label %else2027
then2026:
  %t5878 = or i64 %a2, 8
  %t5879 = and i64 %t5878, 7
  %t5880 = icmp eq i64 %t5879, 0
  br i1 %t5880, label %fixfast2028, label %fixslow2029
fixfast2028:
  %t5881 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5882 = extractvalue {i64, i1} %t5881, 0
  %t5883 = extractvalue {i64, i1} %t5881, 1
  br i1 %t5883, label %fixslow2029, label %fixmerge2030
fixslow2029:
  %t5884 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2030
fixmerge2030:
  %t5885 = phi i64 [ %t5882, %fixfast2028 ], [ %t5884, %fixslow2029 ]
  %t5886 = load i64, ptr @"emit.internal:rd-quasi"
  call void @rt_check_callable(i64 %t5886)
  %t5887 = and i64 %t5886, -8
  %t5888 = inttoptr i64 %t5887 to ptr
  %t5889 = load i64, ptr %t5888
  %t5890 = inttoptr i64 %t5889 to ptr
  %t5891 = musttail call fastcc i64 %t5890(i64 %t5886, i64 4, i64 %a0, i64 %a1, i64 %t5885, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5891
else2027:
  %t5892 = or i64 %t5803, 352
  %t5893 = and i64 %t5892, 7
  %t5894 = icmp eq i64 %t5893, 0
  br i1 %t5894, label %fixfast2031, label %fixslow2032
fixfast2031:
  %t5895 = icmp eq i64 %t5803, 352
  %t5896 = select i1 %t5895, i64 257, i64 1
  br label %fixmerge2033
fixslow2032:
  %t5897 = call i64 @rt_num_eq(i64 %t5803, i64 352)
  br label %fixmerge2033
fixmerge2033:
  %t5898 = phi i64 [ %t5896, %fixfast2031 ], [ %t5897, %fixslow2032 ]
  %t5899 = icmp ne i64 %t5898, 1
  br i1 %t5899, label %then2034, label %else2035
then2034:
  %t5900 = or i64 %a2, 8
  %t5901 = and i64 %t5900, 7
  %t5902 = icmp eq i64 %t5901, 0
  br i1 %t5902, label %fixfast2036, label %fixslow2037
fixfast2036:
  %t5903 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5904 = extractvalue {i64, i1} %t5903, 0
  %t5905 = extractvalue {i64, i1} %t5903, 1
  br i1 %t5905, label %fixslow2037, label %fixmerge2038
fixslow2037:
  %t5906 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2038
fixmerge2038:
  %t5907 = phi i64 [ %t5904, %fixfast2036 ], [ %t5906, %fixslow2037 ]
  %t5908 = load i64, ptr @"emit.internal:rd-unquote"
  call void @rt_check_callable(i64 %t5908)
  %t5909 = and i64 %t5908, -8
  %t5910 = inttoptr i64 %t5909 to ptr
  %t5911 = load i64, ptr %t5910
  %t5912 = inttoptr i64 %t5911 to ptr
  %t5913 = musttail call fastcc i64 %t5912(i64 %t5908, i64 4, i64 %a0, i64 %a1, i64 %t5907, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5913
else2035:
  %t5914 = or i64 %t5803, 272
  %t5915 = and i64 %t5914, 7
  %t5916 = icmp eq i64 %t5915, 0
  br i1 %t5916, label %fixfast2039, label %fixslow2040
fixfast2039:
  %t5917 = icmp eq i64 %t5803, 272
  %t5918 = select i1 %t5917, i64 257, i64 1
  br label %fixmerge2041
fixslow2040:
  %t5919 = call i64 @rt_num_eq(i64 %t5803, i64 272)
  br label %fixmerge2041
fixmerge2041:
  %t5920 = phi i64 [ %t5918, %fixfast2039 ], [ %t5919, %fixslow2040 ]
  %t5921 = icmp ne i64 %t5920, 1
  br i1 %t5921, label %then2042, label %else2043
then2042:
  %t5922 = or i64 %a2, 8
  %t5923 = and i64 %t5922, 7
  %t5924 = icmp eq i64 %t5923, 0
  br i1 %t5924, label %fixfast2044, label %fixslow2045
fixfast2044:
  %t5925 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5926 = extractvalue {i64, i1} %t5925, 0
  %t5927 = extractvalue {i64, i1} %t5925, 1
  br i1 %t5927, label %fixslow2045, label %fixmerge2046
fixslow2045:
  %t5928 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2046
fixmerge2046:
  %t5929 = phi i64 [ %t5926, %fixfast2044 ], [ %t5928, %fixslow2045 ]
  %t5930 = load i64, ptr @"emit.internal:rd-string"
  call void @rt_check_callable(i64 %t5930)
  %t5931 = and i64 %t5930, -8
  %t5932 = inttoptr i64 %t5931 to ptr
  %t5933 = load i64, ptr %t5932
  %t5934 = inttoptr i64 %t5933 to ptr
  %t5935 = musttail call fastcc i64 %t5934(i64 %t5930, i64 4, i64 %a0, i64 %a1, i64 %t5929, i64 %a2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5935
else2043:
  %t5936 = or i64 %t5803, 280
  %t5937 = and i64 %t5936, 7
  %t5938 = icmp eq i64 %t5937, 0
  br i1 %t5938, label %fixfast2047, label %fixslow2048
fixfast2047:
  %t5939 = icmp eq i64 %t5803, 280
  %t5940 = select i1 %t5939, i64 257, i64 1
  br label %fixmerge2049
fixslow2048:
  %t5941 = call i64 @rt_num_eq(i64 %t5803, i64 280)
  br label %fixmerge2049
fixmerge2049:
  %t5942 = phi i64 [ %t5940, %fixfast2047 ], [ %t5941, %fixslow2048 ]
  %t5943 = icmp ne i64 %t5942, 1
  br i1 %t5943, label %then2050, label %else2051
then2050:
  %t5944 = or i64 %a2, 8
  %t5945 = and i64 %t5944, 7
  %t5946 = icmp eq i64 %t5945, 0
  br i1 %t5946, label %fixfast2052, label %fixslow2053
fixfast2052:
  %t5947 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5948 = extractvalue {i64, i1} %t5947, 0
  %t5949 = extractvalue {i64, i1} %t5947, 1
  br i1 %t5949, label %fixslow2053, label %fixmerge2054
fixslow2053:
  %t5950 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2054
fixmerge2054:
  %t5951 = phi i64 [ %t5948, %fixfast2052 ], [ %t5950, %fixslow2053 ]
  %t5952 = load i64, ptr @"emit.internal:rd-hash"
  call void @rt_check_callable(i64 %t5952)
  %t5953 = and i64 %t5952, -8
  %t5954 = inttoptr i64 %t5953 to ptr
  %t5955 = load i64, ptr %t5954
  %t5956 = inttoptr i64 %t5955 to ptr
  %t5957 = musttail call fastcc i64 %t5956(i64 %t5952, i64 4, i64 %a0, i64 %a1, i64 %t5951, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5957
else2051:
  %t5958 = or i64 %t5803, 992
  %t5959 = and i64 %t5958, 7
  %t5960 = icmp eq i64 %t5959, 0
  br i1 %t5960, label %fixfast2055, label %fixslow2056
fixfast2055:
  %t5961 = icmp eq i64 %t5803, 992
  %t5962 = select i1 %t5961, i64 257, i64 1
  br label %fixmerge2057
fixslow2056:
  %t5963 = call i64 @rt_num_eq(i64 %t5803, i64 992)
  br label %fixmerge2057
fixmerge2057:
  %t5964 = phi i64 [ %t5962, %fixfast2055 ], [ %t5963, %fixslow2056 ]
  %t5965 = icmp ne i64 %t5964, 1
  br i1 %t5965, label %then2058, label %else2059
then2058:
  %t5966 = or i64 %a2, 8
  %t5967 = and i64 %t5966, 7
  %t5968 = icmp eq i64 %t5967, 0
  br i1 %t5968, label %fixfast2060, label %fixslow2061
fixfast2060:
  %t5969 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5970 = extractvalue {i64, i1} %t5969, 0
  %t5971 = extractvalue {i64, i1} %t5969, 1
  br i1 %t5971, label %fixslow2061, label %fixmerge2062
fixslow2061:
  %t5972 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2062
fixmerge2062:
  %t5973 = phi i64 [ %t5970, %fixfast2060 ], [ %t5972, %fixslow2061 ]
  %t5974 = load i64, ptr @"emit.internal:rd-bar"
  call void @rt_check_callable(i64 %t5974)
  %t5975 = and i64 %t5974, -8
  %t5976 = inttoptr i64 %t5975 to ptr
  %t5977 = load i64, ptr %t5976
  %t5978 = inttoptr i64 %t5977 to ptr
  %t5979 = musttail call fastcc i64 %t5978(i64 %t5974, i64 4, i64 %a0, i64 %a1, i64 %t5973, i64 %a2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5979
else2059:
  %t5980 = or i64 %t5803, 328
  %t5981 = and i64 %t5980, 7
  %t5982 = icmp eq i64 %t5981, 0
  br i1 %t5982, label %fixfast2063, label %fixslow2064
fixfast2063:
  %t5983 = icmp eq i64 %t5803, 328
  %t5984 = select i1 %t5983, i64 257, i64 1
  br label %fixmerge2065
fixslow2064:
  %t5985 = call i64 @rt_num_eq(i64 %t5803, i64 328)
  br label %fixmerge2065
fixmerge2065:
  %t5986 = phi i64 [ %t5984, %fixfast2063 ], [ %t5985, %fixslow2064 ]
  %t5987 = icmp ne i64 %t5986, 1
  br i1 %t5987, label %then2066, label %else2067
then2066:
  br label %merge2068
else2067:
  %t5988 = or i64 %t5803, 744
  %t5989 = and i64 %t5988, 7
  %t5990 = icmp eq i64 %t5989, 0
  br i1 %t5990, label %fixfast2069, label %fixslow2070
fixfast2069:
  %t5991 = icmp eq i64 %t5803, 744
  %t5992 = select i1 %t5991, i64 257, i64 1
  br label %fixmerge2071
fixslow2070:
  %t5993 = call i64 @rt_num_eq(i64 %t5803, i64 744)
  br label %fixmerge2071
fixmerge2071:
  %t5994 = phi i64 [ %t5992, %fixfast2069 ], [ %t5993, %fixslow2070 ]
  br label %merge2068
merge2068:
  %t5995 = phi i64 [ %t5986, %then2066 ], [ %t5994, %fixmerge2071 ]
  %t5996 = icmp ne i64 %t5995, 1
  br i1 %t5996, label %then2072, label %else2073
then2072:
  %t5997 = load i64, ptr @.sym.slot.187
  %t5998 = icmp eq i64 %t5997, 0
  br i1 %t5998, label %intern2074, label %interned2075
intern2074:
  %t5999 = call i64 @rt_intern(ptr @.str.sym.186)
  store i64 %t5999, ptr @.sym.slot.187
  br label %interned2075
interned2075:
  %t6000 = phi i64 [ %t5997, %then2072 ], [ %t5999, %intern2074 ]
  %t6001 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t6001)
  %t6002 = and i64 %t6001, -8
  %t6003 = inttoptr i64 %t6002 to ptr
  %t6004 = load i64, ptr %t6003
  %t6005 = inttoptr i64 %t6004 to ptr
  %t6006 = musttail call fastcc i64 %t6005(i64 %t6001, i64 2, i64 %t6000, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6006
else2073:
  %t6007 = load i64, ptr @"emit.internal:rd-dot?"
  call void @rt_check_callable(i64 %t6007)
  %t6008 = and i64 %t6007, -8
  %t6009 = inttoptr i64 %t6008 to ptr
  %t6010 = load i64, ptr %t6009
  %t6011 = inttoptr i64 %t6010 to ptr
  %t6012 = call fastcc i64%t6011(i64 %t6007, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6013 = icmp ne i64 %t6012, 1
  br i1 %t6013, label %then2076, label %else2077
then2076:
  %t6014 = load i64, ptr @.sym.slot.187
  %t6015 = icmp eq i64 %t6014, 0
  br i1 %t6015, label %intern2078, label %interned2079
intern2078:
  %t6016 = call i64 @rt_intern(ptr @.str.sym.186)
  store i64 %t6016, ptr @.sym.slot.187
  br label %interned2079
interned2079:
  %t6017 = phi i64 [ %t6014, %then2076 ], [ %t6016, %intern2078 ]
  %t6018 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t6018)
  %t6019 = and i64 %t6018, -8
  %t6020 = inttoptr i64 %t6019 to ptr
  %t6021 = load i64, ptr %t6020
  %t6022 = inttoptr i64 %t6021 to ptr
  %t6023 = musttail call fastcc i64 %t6022(i64 %t6018, i64 2, i64 %t6017, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6023
else2077:
  %t6024 = load i64, ptr @"emit.internal:rd-atom"
  call void @rt_check_callable(i64 %t6024)
  %t6025 = and i64 %t6024, -8
  %t6026 = inttoptr i64 %t6025 to ptr
  %t6027 = load i64, ptr %t6026
  %t6028 = inttoptr i64 %t6027 to ptr
  %t6029 = musttail call fastcc i64 %t6028(i64 %t6024, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6029
else1998:
  %t6030 = or i64 %a2, 0
  %t6031 = and i64 %t6030, 7
  %t6032 = icmp eq i64 %t6031, 0
  br i1 %t6032, label %fixfast2080, label %fixslow2081
fixfast2080:
  %t6033 = icmp slt i64 %a2, 0
  %t6034 = select i1 %t6033, i64 257, i64 1
  br label %fixmerge2082
fixslow2081:
  %t6035 = call i64 @rt_lt(i64 %a2, i64 0)
  br label %fixmerge2082
fixmerge2082:
  %t6036 = phi i64 [ %t6034, %fixfast2080 ], [ %t6035, %fixslow2081 ]
  %t6037 = icmp ne i64 %t6036, 1
  br i1 %t6037, label %then2083, label %else2084
then2083:
  %t6038 = load i64, ptr @.sym.slot.325
  %t6039 = icmp eq i64 %t6038, 0
  br i1 %t6039, label %intern2085, label %interned2086
intern2085:
  %t6040 = call i64 @rt_intern(ptr @.str.sym.324)
  store i64 %t6040, ptr @.sym.slot.325
  br label %interned2086
interned2086:
  %t6041 = phi i64 [ %t6038, %then2083 ], [ %t6040, %intern2085 ]
  %t6042 = call i64 @rt_cons(i64 %t6041, i64 %a2)
  ret i64 %t6042
else2084:
  %t6043 = load i64, ptr @.sym.slot.249
  %t6044 = icmp eq i64 %t6043, 0
  br i1 %t6044, label %intern2087, label %interned2088
intern2087:
  %t6045 = call i64 @rt_intern(ptr @.str.sym.248)
  store i64 %t6045, ptr @.sym.slot.249
  br label %interned2088
interned2088:
  %t6046 = phi i64 [ %t6043, %else2084 ], [ %t6045, %intern2087 ]
  %t6047 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t6047)
  %t6048 = and i64 %t6047, -8
  %t6049 = inttoptr i64 %t6048 to ptr
  %t6050 = load i64, ptr %t6049
  %t6051 = inttoptr i64 %t6050 to ptr
  %t6052 = musttail call fastcc i64 %t6051(i64 %t6047, i64 2, i64 %t6046, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6052
}

define fastcc i64 @"emit.internal:code:%port-rtd"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6057 = icmp eq i64 %argc, 0
  br i1 %t6057, label %argok2090, label %arityerr2089
arityerr2089:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.333)
  unreachable
argok2090:
  %t6058 = load i64, ptr @"emit.internal:%port-rtd-cell"
  %t6059 = icmp ne i64 %t6058, 1
  br i1 %t6059, label %then2091, label %else2092
then2091:
  %t6060 = load i64, ptr @"emit.internal:%port-rtd-cell"
  ret i64 %t6060
else2092:
  %t6061 = ptrtoint ptr @.str.obj.335 to i64
  %t6062 = or i64 %t6061, 7
  %t6063 = call i64 @rt_make_record_type(i64 %t6062)
  %t6064 = call i64 @rt_root(i64 %t6063)
  store i64 %t6064, ptr @"emit.internal:%port-rtd-cell"
  %t6065 = load i64, ptr @"emit.internal:%port-rtd-cell"
  ret i64 %t6065
}

define fastcc i64 @"emit.internal:code:%make-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6069 = icmp eq i64 %argc, 6
  br i1 %t6069, label %argok2094, label %arityerr2093
arityerr2093:
  call void @rt_arity_error(i64 6, i64 %argc, ptr @.proc.337)
  unreachable
argok2094:
  %t6070 = load i64, ptr @"emit.internal:%port-rtd"
  call void @rt_check_callable(i64 %t6070)
  %t6071 = and i64 %t6070, -8
  %t6072 = inttoptr i64 %t6071 to ptr
  %t6073 = load i64, ptr %t6072
  %t6074 = inttoptr i64 %t6073 to ptr
  %t6075 = call fastcc i64%t6074(i64 %t6070, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6076 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t6076)
  %t6077 = and i64 %t6076, -8
  %t6078 = inttoptr i64 %t6077 to ptr
  %t6079 = load i64, ptr %t6078
  %t6080 = inttoptr i64 %t6079 to ptr
  %t6081 = call fastcc i64%t6080(i64 %t6076, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6082 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t6082)
  %t6083 = and i64 %t6082, -8
  %t6084 = inttoptr i64 %t6083 to ptr
  %t6085 = load i64, ptr %t6084
  %t6086 = inttoptr i64 %t6085 to ptr
  %t6087 = call fastcc i64%t6086(i64 %t6082, i64 1, i64 %t6081, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6088 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t6088)
  %t6089 = and i64 %t6088, -8
  %t6090 = inttoptr i64 %t6089 to ptr
  %t6091 = load i64, ptr %t6090
  %t6092 = inttoptr i64 %t6091 to ptr
  %t6093 = call fastcc i64%t6092(i64 %t6088, i64 8, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %t6087, i64 1, ptr null)
  %t6094 = call i64 @rt_make_record(i64 %t6075, i64 %t6093)
  ret i64 %t6094
}

define fastcc i64 @"emit.internal:code:%make-binary-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6098 = icmp eq i64 %argc, 4
  br i1 %t6098, label %argok2096, label %arityerr2095
arityerr2095:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.339)
  unreachable
argok2096:
  %t6099 = load i64, ptr @"emit.internal:%port-rtd"
  call void @rt_check_callable(i64 %t6099)
  %t6100 = and i64 %t6099, -8
  %t6101 = inttoptr i64 %t6100 to ptr
  %t6102 = load i64, ptr %t6101
  %t6103 = inttoptr i64 %t6102 to ptr
  %t6104 = call fastcc i64%t6103(i64 %t6099, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6105 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t6105)
  %t6106 = and i64 %t6105, -8
  %t6107 = inttoptr i64 %t6106 to ptr
  %t6108 = load i64, ptr %t6107
  %t6109 = inttoptr i64 %t6108 to ptr
  %t6110 = call fastcc i64%t6109(i64 %t6105, i64 8, i64 1, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 1, i64 1, i64 257, ptr null)
  %t6111 = call i64 @rt_make_record(i64 %t6104, i64 %t6110)
  ret i64 %t6111
}

define fastcc i64 @"emit.internal:code:%port-buf"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6115 = icmp eq i64 %argc, 1
  br i1 %t6115, label %argok2098, label %arityerr2097
arityerr2097:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.341)
  unreachable
argok2098:
  %t6116 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t6117 = icmp ne i64 %t6116, 1
  br i1 %t6117, label %then2099, label %else2100
then2099:
  ret i64 %t6116
else2100:
  %t6118 = call i64 @rt_read_all_stdin()
  %t6119 = call i64 @rt_record_set(i64 %a0, i64 16, i64 %t6118)
  ret i64 %t6118
}

define i64 @"emit.internal:__init_1"() {
entry:
  %t11 = ptrtoint ptr @"clo.emit.internal:code:list" to i64
  %t12 = or i64 %t11, 4
  %t13 = call i64 @rt_root(i64 %t12)
  store i64 %t13, ptr @"emit.internal:list"
  ret i64 17
}

define i64 @"emit.internal:__init_2"() {
entry:
  %t17 = ptrtoint ptr @"clo.emit.internal:code:caar" to i64
  %t18 = or i64 %t17, 4
  %t19 = call i64 @rt_root(i64 %t18)
  store i64 %t19, ptr @"emit.internal:caar"
  ret i64 17
}

define i64 @"emit.internal:__init_3"() {
entry:
  %t23 = ptrtoint ptr @"clo.emit.internal:code:cadr" to i64
  %t24 = or i64 %t23, 4
  %t25 = call i64 @rt_root(i64 %t24)
  store i64 %t25, ptr @"emit.internal:cadr"
  ret i64 17
}

define i64 @"emit.internal:__init_4"() {
entry:
  %t29 = ptrtoint ptr @"clo.emit.internal:code:cdar" to i64
  %t30 = or i64 %t29, 4
  %t31 = call i64 @rt_root(i64 %t30)
  store i64 %t31, ptr @"emit.internal:cdar"
  ret i64 17
}

define i64 @"emit.internal:__init_5"() {
entry:
  %t35 = ptrtoint ptr @"clo.emit.internal:code:cddr" to i64
  %t36 = or i64 %t35, 4
  %t37 = call i64 @rt_root(i64 %t36)
  store i64 %t37, ptr @"emit.internal:cddr"
  ret i64 17
}

define i64 @"emit.internal:__init_6"() {
entry:
  %t46 = ptrtoint ptr @"clo.emit.internal:code:caaar" to i64
  %t47 = or i64 %t46, 4
  %t48 = call i64 @rt_root(i64 %t47)
  store i64 %t48, ptr @"emit.internal:caaar"
  ret i64 17
}

define i64 @"emit.internal:__init_7"() {
entry:
  %t57 = ptrtoint ptr @"clo.emit.internal:code:caadr" to i64
  %t58 = or i64 %t57, 4
  %t59 = call i64 @rt_root(i64 %t58)
  store i64 %t59, ptr @"emit.internal:caadr"
  ret i64 17
}

define i64 @"emit.internal:__init_8"() {
entry:
  %t68 = ptrtoint ptr @"clo.emit.internal:code:cadar" to i64
  %t69 = or i64 %t68, 4
  %t70 = call i64 @rt_root(i64 %t69)
  store i64 %t70, ptr @"emit.internal:cadar"
  ret i64 17
}

define i64 @"emit.internal:__init_9"() {
entry:
  %t79 = ptrtoint ptr @"clo.emit.internal:code:caddr" to i64
  %t80 = or i64 %t79, 4
  %t81 = call i64 @rt_root(i64 %t80)
  store i64 %t81, ptr @"emit.internal:caddr"
  ret i64 17
}

define i64 @"emit.internal:__init_10"() {
entry:
  %t90 = ptrtoint ptr @"clo.emit.internal:code:cdaar" to i64
  %t91 = or i64 %t90, 4
  %t92 = call i64 @rt_root(i64 %t91)
  store i64 %t92, ptr @"emit.internal:cdaar"
  ret i64 17
}

define i64 @"emit.internal:__init_11"() {
entry:
  %t101 = ptrtoint ptr @"clo.emit.internal:code:cdadr" to i64
  %t102 = or i64 %t101, 4
  %t103 = call i64 @rt_root(i64 %t102)
  store i64 %t103, ptr @"emit.internal:cdadr"
  ret i64 17
}

define i64 @"emit.internal:__init_12"() {
entry:
  %t112 = ptrtoint ptr @"clo.emit.internal:code:cddar" to i64
  %t113 = or i64 %t112, 4
  %t114 = call i64 @rt_root(i64 %t113)
  store i64 %t114, ptr @"emit.internal:cddar"
  ret i64 17
}

define i64 @"emit.internal:__init_13"() {
entry:
  %t123 = ptrtoint ptr @"clo.emit.internal:code:cdddr" to i64
  %t124 = or i64 %t123, 4
  %t125 = call i64 @rt_root(i64 %t124)
  store i64 %t125, ptr @"emit.internal:cdddr"
  ret i64 17
}

define i64 @"emit.internal:__init_14"() {
entry:
  %t143 = ptrtoint ptr @"clo.emit.internal:code:length" to i64
  %t144 = or i64 %t143, 4
  %t145 = call i64 @rt_root(i64 %t144)
  store i64 %t145, ptr @"emit.internal:length"
  ret i64 17
}

define i64 @"emit.internal:__init_15"() {
entry:
  %t157 = ptrtoint ptr @"clo.emit.internal:code:reverse" to i64
  %t158 = or i64 %t157, 4
  %t159 = call i64 @rt_root(i64 %t158)
  store i64 %t159, ptr @"emit.internal:reverse"
  ret i64 17
}

define i64 @"emit.internal:__init_16"() {
entry:
  %t186 = ptrtoint ptr @"clo.emit.internal:code:filter" to i64
  %t187 = or i64 %t186, 4
  %t188 = call i64 @rt_root(i64 %t187)
  store i64 %t188, ptr @"emit.internal:filter"
  ret i64 17
}

define i64 @"emit.internal:__init_17"() {
entry:
  %t205 = ptrtoint ptr @"clo.emit.internal:code:fold-right" to i64
  %t206 = or i64 %t205, 4
  %t207 = call i64 @rt_root(i64 %t206)
  store i64 %t207, ptr @"emit.internal:fold-right"
  ret i64 17
}

define i64 @"emit.internal:__init_18"() {
entry:
  %t216 = ptrtoint ptr @"clo.emit.internal:code:cadddr" to i64
  %t217 = or i64 %t216, 4
  %t218 = call i64 @rt_root(i64 %t217)
  store i64 %t218, ptr @"emit.internal:cadddr"
  ret i64 17
}

define i64 @"emit.internal:__init_19"() {
entry:
  %t255 = ptrtoint ptr @"clo.emit.internal:code:iota" to i64
  %t256 = or i64 %t255, 4
  %t257 = call i64 @rt_root(i64 %t256)
  store i64 %t257, ptr @"emit.internal:iota"
  ret i64 17
}

define i64 @"emit.internal:__init_20"() {
entry:
  %t260 = ptrtoint ptr @"clo.emit.internal:code:void" to i64
  %t261 = or i64 %t260, 4
  %t262 = call i64 @rt_root(i64 %t261)
  store i64 %t262, ptr @"emit.internal:void"
  ret i64 17
}

define i64 @"emit.internal:__init_21"() {
entry:
  %t351 = ptrtoint ptr @"clo.emit.internal:code:%digit-in-radix" to i64
  %t352 = or i64 %t351, 4
  %t353 = call i64 @rt_root(i64 %t352)
  store i64 %t353, ptr @"emit.internal:%digit-in-radix"
  ret i64 17
}

define i64 @"emit.internal:__init_22"() {
entry:
  %t402 = ptrtoint ptr @"clo.emit.internal:code:%radix-digits" to i64
  %t403 = or i64 %t402, 4
  %t404 = call i64 @rt_root(i64 %t403)
  store i64 %t404, ptr @"emit.internal:%radix-digits"
  ret i64 17
}

define i64 @"emit.internal:__init_23"() {
entry:
  %t471 = ptrtoint ptr @"clo.emit.internal:code:%string->int" to i64
  %t472 = or i64 %t471, 4
  %t473 = call i64 @rt_root(i64 %t472)
  store i64 %t473, ptr @"emit.internal:%string->int"
  ret i64 17
}

define i64 @"emit.internal:__init_24"() {
entry:
  %t474 = call i64 @rt_root(i64 2)
  store i64 %t474, ptr @"emit.internal:*winds*"
  ret i64 17
}

define i64 @"emit.internal:__init_25"() {
entry:
  %t499 = ptrtoint ptr @"clo.emit.internal:code:%unwind-to" to i64
  %t500 = or i64 %t499, 4
  %t501 = call i64 @rt_root(i64 %t500)
  store i64 %t501, ptr @"emit.internal:%unwind-to"
  ret i64 17
}

define i64 @"emit.internal:__init_26"() {
entry:
  %t509 = ptrtoint ptr @"clo.emit.internal:code:unwind-all!" to i64
  %t510 = or i64 %t509, 4
  %t511 = call i64 @rt_root(i64 %t510)
  store i64 %t511, ptr @"emit.internal:unwind-all!"
  ret i64 17
}

define i64 @"emit.internal:__init_27"() {
entry:
  %t622 = ptrtoint ptr @"clo.emit.internal:code:dynamic-wind" to i64
  %t623 = or i64 %t622, 4
  %t624 = call i64 @rt_root(i64 %t623)
  store i64 %t624, ptr @"emit.internal:dynamic-wind"
  ret i64 17
}

define i64 @"emit.internal:__init_28"() {
entry:
  %t662 = ptrtoint ptr @"clo.emit.internal:code:list->vector" to i64
  %t663 = or i64 %t662, 4
  %t664 = call i64 @rt_root(i64 %t663)
  store i64 %t664, ptr @"emit.internal:list->vector"
  ret i64 17
}

define i64 @"emit.internal:__init_29"() {
entry:
  %t702 = ptrtoint ptr @"clo.emit.internal:code:list->bytevector" to i64
  %t703 = or i64 %t702, 4
  %t704 = call i64 @rt_root(i64 %t703)
  store i64 %t704, ptr @"emit.internal:list->bytevector"
  ret i64 17
}

define i64 @"emit.internal:__init_30"() {
entry:
  %t731 = ptrtoint ptr @"clo.emit.internal:code:values" to i64
  %t732 = or i64 %t731, 4
  %t733 = call i64 @rt_root(i64 %t732)
  store i64 %t733, ptr @"emit.internal:values"
  ret i64 17
}

define i64 @"emit.internal:__init_31"() {
entry:
  %t775 = ptrtoint ptr @"clo.emit.internal:code:call-with-values" to i64
  %t776 = or i64 %t775, 4
  %t777 = call i64 @rt_root(i64 %t776)
  store i64 %t777, ptr @"emit.internal:call-with-values"
  ret i64 17
}

define i64 @"emit.internal:__init_32"() {
entry:
  %t827 = ptrtoint ptr @"clo.emit.internal:code:rd-ws?" to i64
  %t828 = or i64 %t827, 4
  %t829 = call i64 @rt_root(i64 %t828)
  store i64 %t829, ptr @"emit.internal:rd-ws?"
  ret i64 17
}

define i64 @"emit.internal:__init_33"() {
entry:
  %t847 = ptrtoint ptr @"clo.emit.internal:code:rd-digit?" to i64
  %t848 = or i64 %t847, 4
  %t849 = call i64 @rt_root(i64 %t848)
  store i64 %t849, ptr @"emit.internal:rd-digit?"
  ret i64 17
}

define i64 @"emit.internal:__init_34"() {
entry:
  %t906 = ptrtoint ptr @"clo.emit.internal:code:rd-delim?" to i64
  %t907 = or i64 %t906, 4
  %t908 = call i64 @rt_root(i64 %t907)
  store i64 %t908, ptr @"emit.internal:rd-delim?"
  ret i64 17
}

define i64 @"emit.internal:__init_35"() {
entry:
  %t918 = ptrtoint ptr @"clo.emit.internal:code:rd-fail-code" to i64
  %t919 = or i64 %t918, 4
  %t920 = call i64 @rt_root(i64 %t919)
  store i64 %t920, ptr @"emit.internal:rd-fail-code"
  ret i64 17
}

define i64 @"emit.internal:__init_36"() {
entry:
  %t929 = ptrtoint ptr @"clo.emit.internal:code:rd-fail?" to i64
  %t930 = or i64 %t929, 4
  %t931 = call i64 @rt_root(i64 %t930)
  store i64 %t931, ptr @"emit.internal:rd-fail?"
  ret i64 17
}

define i64 @"emit.internal:__init_37"() {
entry:
  %t949 = ptrtoint ptr @"clo.emit.internal:code:rd-fail-pos" to i64
  %t950 = or i64 %t949, 4
  %t951 = call i64 @rt_root(i64 %t950)
  store i64 %t951, ptr @"emit.internal:rd-fail-pos"
  ret i64 17
}

define i64 @"emit.internal:__init_38"() {
entry:
  %t960 = ptrtoint ptr @"clo.emit.internal:code:rd-fail" to i64
  %t961 = or i64 %t960, 4
  %t962 = call i64 @rt_root(i64 %t961)
  store i64 %t962, ptr @"emit.internal:rd-fail"
  ret i64 17
}

define i64 @"emit.internal:__init_39"() {
entry:
  %t1000 = ptrtoint ptr @"clo.emit.internal:code:rd-state" to i64
  %t1001 = or i64 %t1000, 4
  %t1002 = call i64 @rt_root(i64 %t1001)
  store i64 %t1002, ptr @"emit.internal:rd-state"
  ret i64 17
}

define i64 @"emit.internal:__init_40"() {
entry:
  %t1028 = ptrtoint ptr @"clo.emit.internal:code:rd-state-from-cell" to i64
  %t1029 = or i64 %t1028, 4
  %t1030 = call i64 @rt_root(i64 %t1029)
  store i64 %t1030, ptr @"emit.internal:rd-state-from-cell"
  ret i64 17
}

define i64 @"emit.internal:__init_41"() {
entry:
  %t1039 = ptrtoint ptr @"clo.emit.internal:code:rd-state-child" to i64
  %t1040 = or i64 %t1039, 4
  %t1041 = call i64 @rt_root(i64 %t1040)
  store i64 %t1041, ptr @"emit.internal:rd-state-child"
  ret i64 17
}

define i64 @"emit.internal:__init_42"() {
entry:
  %t1045 = ptrtoint ptr @"clo.emit.internal:code:rd-fold?" to i64
  %t1046 = or i64 %t1045, 4
  %t1047 = call i64 @rt_root(i64 %t1046)
  store i64 %t1047, ptr @"emit.internal:rd-fold?"
  ret i64 17
}

define i64 @"emit.internal:__init_43"() {
entry:
  %t1051 = ptrtoint ptr @"clo.emit.internal:code:rd-set-fold!" to i64
  %t1052 = or i64 %t1051, 4
  %t1053 = call i64 @rt_root(i64 %t1052)
  store i64 %t1053, ptr @"emit.internal:rd-set-fold!"
  ret i64 17
}

define i64 @"emit.internal:__init_44"() {
entry:
  %t1144 = ptrtoint ptr @"clo.emit.internal:code:rd-match-at?" to i64
  %t1145 = or i64 %t1144, 4
  %t1146 = call i64 @rt_root(i64 %t1145)
  store i64 %t1146, ptr @"emit.internal:rd-match-at?"
  ret i64 17
}

define i64 @"emit.internal:__init_45"() {
entry:
  %t1181 = ptrtoint ptr @"clo.emit.internal:code:rd-directive-end" to i64
  %t1182 = or i64 %t1181, 4
  %t1183 = call i64 @rt_root(i64 %t1182)
  store i64 %t1183, ptr @"emit.internal:rd-directive-end"
  ret i64 17
}

define i64 @"emit.internal:__init_46"() {
entry:
  %t1225 = ptrtoint ptr @"clo.emit.internal:code:rd-skip-line" to i64
  %t1226 = or i64 %t1225, 4
  %t1227 = call i64 @rt_root(i64 %t1226)
  store i64 %t1227, ptr @"emit.internal:rd-skip-line"
  ret i64 17
}

define i64 @"emit.internal:__init_47"() {
entry:
  %t1272 = ptrtoint ptr @"clo.emit.internal:code:rd-block-open?" to i64
  %t1273 = or i64 %t1272, 4
  %t1274 = call i64 @rt_root(i64 %t1273)
  store i64 %t1274, ptr @"emit.internal:rd-block-open?"
  ret i64 17
}

define i64 @"emit.internal:__init_48"() {
entry:
  %t1418 = ptrtoint ptr @"clo.emit.internal:code:rd-skip-block" to i64
  %t1419 = or i64 %t1418, 4
  %t1420 = call i64 @rt_root(i64 %t1419)
  store i64 %t1420, ptr @"emit.internal:rd-skip-block"
  ret i64 17
}

define i64 @"emit.internal:__init_49"() {
entry:
  %t1575 = ptrtoint ptr @"clo.emit.internal:code:rd-skip-ws" to i64
  %t1576 = or i64 %t1575, 4
  %t1577 = call i64 @rt_root(i64 %t1576)
  store i64 %t1577, ptr @"emit.internal:rd-skip-ws"
  ret i64 17
}

define i64 @"emit.internal:__init_50"() {
entry:
  %t1609 = ptrtoint ptr @"clo.emit.internal:code:rd-token-end" to i64
  %t1610 = or i64 %t1609, 4
  %t1611 = call i64 @rt_root(i64 %t1610)
  store i64 %t1611, ptr @"emit.internal:rd-token-end"
  ret i64 17
}

define i64 @"emit.internal:__init_51"() {
entry:
  %t1643 = ptrtoint ptr @"clo.emit.internal:code:rd-all-digits?" to i64
  %t1644 = or i64 %t1643, 4
  %t1645 = call i64 @rt_root(i64 %t1644)
  store i64 %t1645, ptr @"emit.internal:rd-all-digits?"
  ret i64 17
}

define i64 @"emit.internal:__init_52"() {
entry:
  %t1703 = ptrtoint ptr @"clo.emit.internal:code:rd-numeric?" to i64
  %t1704 = or i64 %t1703, 4
  %t1705 = call i64 @rt_root(i64 %t1704)
  store i64 %t1705, ptr @"emit.internal:rd-numeric?"
  ret i64 17
}

define i64 @"emit.internal:__init_53"() {
entry:
  %t1756 = ptrtoint ptr @"clo.emit.internal:code:rd-digits" to i64
  %t1757 = or i64 %t1756, 4
  %t1758 = call i64 @rt_root(i64 %t1757)
  store i64 %t1758, ptr @"emit.internal:rd-digits"
  ret i64 17
}

define i64 @"emit.internal:__init_54"() {
entry:
  %t1809 = ptrtoint ptr @"clo.emit.internal:code:rd-digits-neg" to i64
  %t1810 = or i64 %t1809, 4
  %t1811 = call i64 @rt_root(i64 %t1810)
  store i64 %t1811, ptr @"emit.internal:rd-digits-neg"
  ret i64 17
}

define i64 @"emit.internal:__init_55"() {
entry:
  %t1850 = ptrtoint ptr @"clo.emit.internal:code:rd-parse-int" to i64
  %t1851 = or i64 %t1850, 4
  %t1852 = call i64 @rt_root(i64 %t1851)
  store i64 %t1852, ptr @"emit.internal:rd-parse-int"
  ret i64 17
}

define i64 @"emit.internal:__init_56"() {
entry:
  %t1862 = ptrtoint ptr @"clo.emit.internal:code:rd-dotchar?" to i64
  %t1863 = or i64 %t1862, 4
  %t1864 = call i64 @rt_root(i64 %t1863)
  store i64 %t1864, ptr @"emit.internal:rd-dotchar?"
  ret i64 17
}

define i64 @"emit.internal:__init_57"() {
entry:
  %t1882 = ptrtoint ptr @"clo.emit.internal:code:rd-exp-char?" to i64
  %t1883 = or i64 %t1882, 4
  %t1884 = call i64 @rt_root(i64 %t1883)
  store i64 %t1884, ptr @"emit.internal:rd-exp-char?"
  ret i64 17
}

define i64 @"emit.internal:__init_58"() {
entry:
  %t1902 = ptrtoint ptr @"clo.emit.internal:code:rd-sign-char?" to i64
  %t1903 = or i64 %t1902, 4
  %t1904 = call i64 @rt_root(i64 %t1903)
  store i64 %t1904, ptr @"emit.internal:rd-sign-char?"
  ret i64 17
}

define i64 @"emit.internal:__init_59"() {
entry:
  %t1937 = ptrtoint ptr @"clo.emit.internal:code:rd-scan-digits" to i64
  %t1938 = or i64 %t1937, 4
  %t1939 = call i64 @rt_root(i64 %t1938)
  store i64 %t1939, ptr @"emit.internal:rd-scan-digits"
  ret i64 17
}

define i64 @"emit.internal:__init_60"() {
entry:
  %t2128 = ptrtoint ptr @"clo.emit.internal:code:rd-flonum?" to i64
  %t2129 = or i64 %t2128, 4
  %t2130 = call i64 @rt_root(i64 %t2129)
  store i64 %t2130, ptr @"emit.internal:rd-flonum?"
  ret i64 17
}

define i64 @"emit.internal:__init_61"() {
entry:
  %t2198 = ptrtoint ptr @"clo.emit.internal:code:rd-ci=?" to i64
  %t2199 = or i64 %t2198, 4
  %t2200 = call i64 @rt_root(i64 %t2199)
  store i64 %t2200, ptr @"emit.internal:rd-ci=?"
  ret i64 17
}

define i64 @"emit.internal:__init_62"() {
entry:
  %t2238 = ptrtoint ptr @"clo.emit.internal:code:rd-nonfinite" to i64
  %t2239 = or i64 %t2238, 4
  %t2240 = call i64 @rt_root(i64 %t2239)
  store i64 %t2240, ptr @"emit.internal:rd-nonfinite"
  ret i64 17
}

define i64 @"emit.internal:__init_63"() {
entry:
  %t2311 = ptrtoint ptr @"clo.emit.internal:code:rd-radix-letter" to i64
  %t2312 = or i64 %t2311, 4
  %t2313 = call i64 @rt_root(i64 %t2312)
  store i64 %t2313, ptr @"emit.internal:rd-radix-letter"
  ret i64 17
}

define i64 @"emit.internal:__init_64"() {
entry:
  %t2350 = ptrtoint ptr @"clo.emit.internal:code:rd-exactness-letter" to i64
  %t2351 = or i64 %t2350, 4
  %t2352 = call i64 @rt_root(i64 %t2351)
  store i64 %t2352, ptr @"emit.internal:rd-exactness-letter"
  ret i64 17
}

define i64 @"emit.internal:__init_65"() {
entry:
  %t2453 = ptrtoint ptr @"clo.emit.internal:code:rd-scan-prefixes" to i64
  %t2454 = or i64 %t2453, 4
  %t2455 = call i64 @rt_root(i64 %t2454)
  store i64 %t2455, ptr @"emit.internal:rd-scan-prefixes"
  ret i64 17
}

define i64 @"emit.internal:__init_66"() {
entry:
  %t2488 = ptrtoint ptr @"clo.emit.internal:code:rd-radix-scan" to i64
  %t2489 = or i64 %t2488, 4
  %t2490 = call i64 @rt_root(i64 %t2489)
  store i64 %t2490, ptr @"emit.internal:rd-radix-scan"
  ret i64 17
}

define i64 @"emit.internal:__init_67"() {
entry:
  %t2587 = ptrtoint ptr @"clo.emit.internal:code:rd-rational-body?" to i64
  %t2588 = or i64 %t2587, 4
  %t2589 = call i64 @rt_root(i64 %t2588)
  store i64 %t2589, ptr @"emit.internal:rd-rational-body?"
  ret i64 17
}

define i64 @"emit.internal:__init_68"() {
entry:
  %t2618 = ptrtoint ptr @"clo.emit.internal:code:rd-exactness-apply" to i64
  %t2619 = or i64 %t2618, 4
  %t2620 = call i64 @rt_root(i64 %t2619)
  store i64 %t2620, ptr @"emit.internal:rd-exactness-apply"
  ret i64 17
}

define i64 @"emit.internal:__init_69"() {
entry:
  %t2712 = ptrtoint ptr @"clo.emit.internal:code:rd-body-number" to i64
  %t2713 = or i64 %t2712, 4
  %t2714 = call i64 @rt_root(i64 %t2713)
  store i64 %t2714, ptr @"emit.internal:rd-body-number"
  ret i64 17
}

define i64 @"emit.internal:__init_70"() {
entry:
  %t2846 = ptrtoint ptr @"clo.emit.internal:code:rd-number" to i64
  %t2847 = or i64 %t2846, 4
  %t2848 = call i64 @rt_root(i64 %t2847)
  store i64 %t2848, ptr @"emit.internal:rd-number"
  ret i64 17
}

define i64 @"emit.internal:__init_71"() {
entry:
  %t2881 = ptrtoint ptr @"clo.emit.internal:code:rd-number-start?" to i64
  %t2882 = or i64 %t2881, 4
  %t2883 = call i64 @rt_root(i64 %t2882)
  store i64 %t2883, ptr @"emit.internal:rd-number-start?"
  ret i64 17
}

define i64 @"emit.internal:__init_72"() {
entry:
  %t2896 = ptrtoint ptr @"clo.emit.internal:code:rd-number-reason?" to i64
  %t2897 = or i64 %t2896, 4
  %t2898 = call i64 @rt_root(i64 %t2897)
  store i64 %t2898, ptr @"emit.internal:rd-number-reason?"
  ret i64 17
}

define i64 @"emit.internal:__init_73"() {
entry:
  %t2927 = ptrtoint ptr @"clo.emit.internal:code:rd-fold-char" to i64
  %t2928 = or i64 %t2927, 4
  %t2929 = call i64 @rt_root(i64 %t2928)
  store i64 %t2929, ptr @"emit.internal:rd-fold-char"
  ret i64 17
}

define i64 @"emit.internal:__init_74"() {
entry:
  %t2980 = ptrtoint ptr @"clo.emit.internal:code:rd-fold-token" to i64
  %t2981 = or i64 %t2980, 4
  %t2982 = call i64 @rt_root(i64 %t2981)
  store i64 %t2982, ptr @"emit.internal:rd-fold-token"
  ret i64 17
}

define i64 @"emit.internal:__init_75"() {
entry:
  %t3051 = ptrtoint ptr @"clo.emit.internal:code:rd-atom" to i64
  %t3052 = or i64 %t3051, 4
  %t3053 = call i64 @rt_root(i64 %t3052)
  store i64 %t3053, ptr @"emit.internal:rd-atom"
  ret i64 17
}

define i64 @"emit.internal:__init_76"() {
entry:
  %t3098 = ptrtoint ptr @"clo.emit.internal:code:rd-token-at" to i64
  %t3099 = or i64 %t3098, 4
  %t3100 = call i64 @rt_root(i64 %t3099)
  store i64 %t3100, ptr @"emit.internal:rd-token-at"
  ret i64 17
}

define i64 @"emit.internal:__init_77"() {
entry:
  %t3178 = ptrtoint ptr @"clo.emit.internal:code:rd-hex-digit" to i64
  %t3179 = or i64 %t3178, 4
  %t3180 = call i64 @rt_root(i64 %t3179)
  store i64 %t3180, ptr @"emit.internal:rd-hex-digit"
  ret i64 17
}

define i64 @"emit.internal:__init_78"() {
entry:
  %t3234 = ptrtoint ptr @"clo.emit.internal:code:rd-hex-digit?" to i64
  %t3235 = or i64 %t3234, 4
  %t3236 = call i64 @rt_root(i64 %t3235)
  store i64 %t3236, ptr @"emit.internal:rd-hex-digit?"
  ret i64 17
}

define i64 @"emit.internal:__init_79"() {
entry:
  %t3304 = ptrtoint ptr @"clo.emit.internal:code:rd-hex" to i64
  %t3305 = or i64 %t3304, 4
  %t3306 = call i64 @rt_root(i64 %t3305)
  store i64 %t3306, ptr @"emit.internal:rd-hex"
  ret i64 17
}

define i64 @"emit.internal:__init_80"() {
entry:
  %t3354 = ptrtoint ptr @"clo.emit.internal:code:rd-str-esc" to i64
  %t3355 = or i64 %t3354, 4
  %t3356 = call i64 @rt_root(i64 %t3355)
  store i64 %t3356, ptr @"emit.internal:rd-str-esc"
  ret i64 17
}

define i64 @"emit.internal:__init_81"() {
entry:
  %t3399 = ptrtoint ptr @"clo.emit.internal:code:rd-intraline" to i64
  %t3400 = or i64 %t3399, 4
  %t3401 = call i64 @rt_root(i64 %t3400)
  store i64 %t3401, ptr @"emit.internal:rd-intraline"
  ret i64 17
}

define i64 @"emit.internal:__init_82"() {
entry:
  %t3515 = ptrtoint ptr @"clo.emit.internal:code:rd-line-continuation" to i64
  %t3516 = or i64 %t3515, 4
  %t3517 = call i64 @rt_root(i64 %t3516)
  store i64 %t3517, ptr @"emit.internal:rd-line-continuation"
  ret i64 17
}

define i64 @"emit.internal:__init_83"() {
entry:
  %t3734 = ptrtoint ptr @"clo.emit.internal:code:rd-string" to i64
  %t3735 = or i64 %t3734, 4
  %t3736 = call i64 @rt_root(i64 %t3735)
  store i64 %t3736, ptr @"emit.internal:rd-string"
  ret i64 17
}

define i64 @"emit.internal:__init_84"() {
entry:
  %t3765 = ptrtoint ptr @"clo.emit.internal:code:rd-label-find" to i64
  %t3766 = or i64 %t3765, 4
  %t3767 = call i64 @rt_root(i64 %t3766)
  store i64 %t3767, ptr @"emit.internal:rd-label-find"
  ret i64 17
}

define i64 @"emit.internal:__init_85"() {
entry:
  %t3789 = ptrtoint ptr @"clo.emit.internal:code:rd-label-add!" to i64
  %t3790 = or i64 %t3789, 4
  %t3791 = call i64 @rt_root(i64 %t3790)
  store i64 %t3791, ptr @"emit.internal:rd-label-add!"
  ret i64 17
}

define i64 @"emit.internal:__init_86"() {
entry:
  %t3806 = ptrtoint ptr @"clo.emit.internal:code:rd-placeholder" to i64
  %t3807 = or i64 %t3806, 4
  %t3808 = call i64 @rt_root(i64 %t3807)
  store i64 %t3808, ptr @"emit.internal:rd-placeholder"
  ret i64 17
}

define i64 @"emit.internal:__init_87"() {
entry:
  %t3824 = ptrtoint ptr @"clo.emit.internal:code:rd-placeholder?" to i64
  %t3825 = or i64 %t3824, 4
  %t3826 = call i64 @rt_root(i64 %t3825)
  store i64 %t3826, ptr @"emit.internal:rd-placeholder?"
  ret i64 17
}

define i64 @"emit.internal:__init_88"() {
entry:
  %t3829 = ptrtoint ptr @"clo.emit.internal:code:rd-placeholder-entry" to i64
  %t3830 = or i64 %t3829, 4
  %t3831 = call i64 @rt_root(i64 %t3830)
  store i64 %t3831, ptr @"emit.internal:rd-placeholder-entry"
  ret i64 17
}

define i64 @"emit.internal:__init_89"() {
entry:
  %t3845 = ptrtoint ptr @"clo.emit.internal:code:rd-seen?" to i64
  %t3846 = or i64 %t3845, 4
  %t3847 = call i64 @rt_root(i64 %t3846)
  store i64 %t3847, ptr @"emit.internal:rd-seen?"
  ret i64 17
}

define i64 @"emit.internal:__init_90"() {
entry:
  %t3880 = ptrtoint ptr @"clo.emit.internal:code:rd-label-scan" to i64
  %t3881 = or i64 %t3880, 4
  %t3882 = call i64 @rt_root(i64 %t3881)
  store i64 %t3882, ptr @"emit.internal:rd-label-scan"
  ret i64 17
}

define i64 @"emit.internal:__init_91"() {
entry:
  %t4001 = ptrtoint ptr @"clo.emit.internal:code:rd-resolve" to i64
  %t4002 = or i64 %t4001, 4
  %t4003 = call i64 @rt_root(i64 %t4002)
  store i64 %t4003, ptr @"emit.internal:rd-resolve"
  ret i64 17
}

define i64 @"emit.internal:__init_92"() {
entry:
  %t4026 = ptrtoint ptr @"clo.emit.internal:code:rd-finish" to i64
  %t4027 = or i64 %t4026, 4
  %t4028 = call i64 @rt_root(i64 %t4027)
  store i64 %t4028, ptr @"emit.internal:rd-finish"
  ret i64 17
}

define i64 @"emit.internal:__init_93"() {
entry:
  %t4318 = ptrtoint ptr @"clo.emit.internal:code:rd-label" to i64
  %t4319 = or i64 %t4318, 4
  %t4320 = call i64 @rt_root(i64 %t4319)
  store i64 %t4320, ptr @"emit.internal:rd-label"
  ret i64 17
}

define i64 @"emit.internal:__init_94"() {
entry:
  %t4734 = ptrtoint ptr @"clo.emit.internal:code:rd-hash" to i64
  %t4735 = or i64 %t4734, 4
  %t4736 = call i64 @rt_root(i64 %t4735)
  store i64 %t4736, ptr @"emit.internal:rd-hash"
  ret i64 17
}

define i64 @"emit.internal:__init_95"() {
entry:
  %t4803 = ptrtoint ptr @"clo.emit.internal:code:rd-char-name" to i64
  %t4804 = or i64 %t4803, 4
  %t4805 = call i64 @rt_root(i64 %t4804)
  store i64 %t4805, ptr @"emit.internal:rd-char-name"
  ret i64 17
}

define i64 @"emit.internal:__init_96"() {
entry:
  %t4882 = ptrtoint ptr @"clo.emit.internal:code:rd-char-hex" to i64
  %t4883 = or i64 %t4882, 4
  %t4884 = call i64 @rt_root(i64 %t4883)
  store i64 %t4884, ptr @"emit.internal:rd-char-hex"
  ret i64 17
}

define i64 @"emit.internal:__init_97"() {
entry:
  %t4969 = ptrtoint ptr @"clo.emit.internal:code:rd-char" to i64
  %t4970 = or i64 %t4969, 4
  %t4971 = call i64 @rt_root(i64 %t4970)
  store i64 %t4971, ptr @"emit.internal:rd-char"
  ret i64 17
}

define i64 @"emit.internal:__init_98"() {
entry:
  %t5143 = ptrtoint ptr @"clo.emit.internal:code:rd-bar" to i64
  %t5144 = or i64 %t5143, 4
  %t5145 = call i64 @rt_root(i64 %t5144)
  store i64 %t5145, ptr @"emit.internal:rd-bar"
  ret i64 17
}

define i64 @"emit.internal:__init_99"() {
entry:
  %t5180 = ptrtoint ptr @"clo.emit.internal:code:rd-quote" to i64
  %t5181 = or i64 %t5180, 4
  %t5182 = call i64 @rt_root(i64 %t5181)
  store i64 %t5182, ptr @"emit.internal:rd-quote"
  ret i64 17
}

define i64 @"emit.internal:__init_100"() {
entry:
  %t5217 = ptrtoint ptr @"clo.emit.internal:code:rd-quasi" to i64
  %t5218 = or i64 %t5217, 4
  %t5219 = call i64 @rt_root(i64 %t5218)
  store i64 %t5219, ptr @"emit.internal:rd-quasi"
  ret i64 17
}

define i64 @"emit.internal:__init_101"() {
entry:
  %t5314 = ptrtoint ptr @"clo.emit.internal:code:rd-unquote" to i64
  %t5315 = or i64 %t5314, 4
  %t5316 = call i64 @rt_root(i64 %t5315)
  store i64 %t5316, ptr @"emit.internal:rd-unquote"
  ret i64 17
}

define i64 @"emit.internal:__init_102"() {
entry:
  %t5357 = ptrtoint ptr @"clo.emit.internal:code:rd-dot?" to i64
  %t5358 = or i64 %t5357, 4
  %t5359 = call i64 @rt_root(i64 %t5358)
  store i64 %t5359, ptr @"emit.internal:rd-dot?"
  ret i64 17
}

define i64 @"emit.internal:__init_103"() {
entry:
  %t5372 = ptrtoint ptr @"clo.emit.internal:code:rd-append-reverse" to i64
  %t5373 = or i64 %t5372, 4
  %t5374 = call i64 @rt_root(i64 %t5373)
  store i64 %t5374, ptr @"emit.internal:rd-append-reverse"
  ret i64 17
}

define i64 @"emit.internal:__init_104"() {
entry:
  %t5419 = ptrtoint ptr @"clo.emit.internal:code:rd-datum-comment?" to i64
  %t5420 = or i64 %t5419, 4
  %t5421 = call i64 @rt_root(i64 %t5420)
  store i64 %t5421, ptr @"emit.internal:rd-datum-comment?"
  ret i64 17
}

define i64 @"emit.internal:__init_105"() {
entry:
  %t5631 = ptrtoint ptr @"clo.emit.internal:code:rd-list" to i64
  %t5632 = or i64 %t5631, 4
  %t5633 = call i64 @rt_root(i64 %t5632)
  store i64 %t5633, ptr @"emit.internal:rd-list"
  ret i64 17
}

define i64 @"emit.internal:__init_106"() {
entry:
  %t5772 = ptrtoint ptr @"clo.emit.internal:code:rd-list-close" to i64
  %t5773 = or i64 %t5772, 4
  %t5774 = call i64 @rt_root(i64 %t5773)
  store i64 %t5774, ptr @"emit.internal:rd-list-close"
  ret i64 17
}

define i64 @"emit.internal:__init_107"() {
entry:
  %t6053 = ptrtoint ptr @"clo.emit.internal:code:rd-datum" to i64
  %t6054 = or i64 %t6053, 4
  %t6055 = call i64 @rt_root(i64 %t6054)
  store i64 %t6055, ptr @"emit.internal:rd-datum"
  ret i64 17
}

define i64 @"emit.internal:__init_108"() {
entry:
  %t6056 = call i64 @rt_root(i64 1)
  store i64 %t6056, ptr @"emit.internal:%port-rtd-cell"
  ret i64 17
}

define i64 @"emit.internal:__init_109"() {
entry:
  %t6066 = ptrtoint ptr @"clo.emit.internal:code:%port-rtd" to i64
  %t6067 = or i64 %t6066, 4
  %t6068 = call i64 @rt_root(i64 %t6067)
  store i64 %t6068, ptr @"emit.internal:%port-rtd"
  ret i64 17
}

define i64 @"emit.internal:__init_110"() {
entry:
  %t6095 = ptrtoint ptr @"clo.emit.internal:code:%make-port" to i64
  %t6096 = or i64 %t6095, 4
  %t6097 = call i64 @rt_root(i64 %t6096)
  store i64 %t6097, ptr @"emit.internal:%make-port"
  ret i64 17
}

define i64 @"emit.internal:__init_111"() {
entry:
  %t6112 = ptrtoint ptr @"clo.emit.internal:code:%make-binary-port" to i64
  %t6113 = or i64 %t6112, 4
  %t6114 = call i64 @rt_root(i64 %t6113)
  store i64 %t6114, ptr @"emit.internal:%make-binary-port"
  ret i64 17
}

define i64 @"emit.internal:__init_112"() {
entry:
  %t6120 = ptrtoint ptr @"clo.emit.internal:code:%port-buf" to i64
  %t6121 = or i64 %t6120, 4
  %t6122 = call i64 @rt_root(i64 %t6121)
  store i64 %t6122, ptr @"emit.internal:%port-buf"
  ret i64 17
}

define i64 @"emit.internal:__init"() {
entry:
  %f = load i64, ptr @"emit.internal:__inited"
  %c = icmp ne i64 %f, 0
  br i1 %c, label %already, label %run
already:
  ret i64 2
run:
  store i64 8, ptr @"emit.internal:__inited"
  call i64 @"emit.internal:__init_1"()
  call i64 @"emit.internal:__init_2"()
  call i64 @"emit.internal:__init_3"()
  call i64 @"emit.internal:__init_4"()
  call i64 @"emit.internal:__init_5"()
  call i64 @"emit.internal:__init_6"()
  call i64 @"emit.internal:__init_7"()
  call i64 @"emit.internal:__init_8"()
  call i64 @"emit.internal:__init_9"()
  call i64 @"emit.internal:__init_10"()
  call i64 @"emit.internal:__init_11"()
  call i64 @"emit.internal:__init_12"()
  call i64 @"emit.internal:__init_13"()
  call i64 @"emit.internal:__init_14"()
  call i64 @"emit.internal:__init_15"()
  call i64 @"emit.internal:__init_16"()
  call i64 @"emit.internal:__init_17"()
  call i64 @"emit.internal:__init_18"()
  call i64 @"emit.internal:__init_19"()
  call i64 @"emit.internal:__init_20"()
  call i64 @"emit.internal:__init_21"()
  call i64 @"emit.internal:__init_22"()
  call i64 @"emit.internal:__init_23"()
  call i64 @"emit.internal:__init_24"()
  call i64 @"emit.internal:__init_25"()
  call i64 @"emit.internal:__init_26"()
  call i64 @"emit.internal:__init_27"()
  call i64 @"emit.internal:__init_28"()
  call i64 @"emit.internal:__init_29"()
  call i64 @"emit.internal:__init_30"()
  call i64 @"emit.internal:__init_31"()
  call i64 @"emit.internal:__init_32"()
  call i64 @"emit.internal:__init_33"()
  call i64 @"emit.internal:__init_34"()
  call i64 @"emit.internal:__init_35"()
  call i64 @"emit.internal:__init_36"()
  call i64 @"emit.internal:__init_37"()
  call i64 @"emit.internal:__init_38"()
  call i64 @"emit.internal:__init_39"()
  call i64 @"emit.internal:__init_40"()
  call i64 @"emit.internal:__init_41"()
  call i64 @"emit.internal:__init_42"()
  call i64 @"emit.internal:__init_43"()
  call i64 @"emit.internal:__init_44"()
  call i64 @"emit.internal:__init_45"()
  call i64 @"emit.internal:__init_46"()
  call i64 @"emit.internal:__init_47"()
  call i64 @"emit.internal:__init_48"()
  call i64 @"emit.internal:__init_49"()
  call i64 @"emit.internal:__init_50"()
  call i64 @"emit.internal:__init_51"()
  call i64 @"emit.internal:__init_52"()
  call i64 @"emit.internal:__init_53"()
  call i64 @"emit.internal:__init_54"()
  call i64 @"emit.internal:__init_55"()
  call i64 @"emit.internal:__init_56"()
  call i64 @"emit.internal:__init_57"()
  call i64 @"emit.internal:__init_58"()
  call i64 @"emit.internal:__init_59"()
  call i64 @"emit.internal:__init_60"()
  call i64 @"emit.internal:__init_61"()
  call i64 @"emit.internal:__init_62"()
  call i64 @"emit.internal:__init_63"()
  call i64 @"emit.internal:__init_64"()
  call i64 @"emit.internal:__init_65"()
  call i64 @"emit.internal:__init_66"()
  call i64 @"emit.internal:__init_67"()
  call i64 @"emit.internal:__init_68"()
  call i64 @"emit.internal:__init_69"()
  call i64 @"emit.internal:__init_70"()
  call i64 @"emit.internal:__init_71"()
  call i64 @"emit.internal:__init_72"()
  call i64 @"emit.internal:__init_73"()
  call i64 @"emit.internal:__init_74"()
  call i64 @"emit.internal:__init_75"()
  call i64 @"emit.internal:__init_76"()
  call i64 @"emit.internal:__init_77"()
  call i64 @"emit.internal:__init_78"()
  call i64 @"emit.internal:__init_79"()
  call i64 @"emit.internal:__init_80"()
  call i64 @"emit.internal:__init_81"()
  call i64 @"emit.internal:__init_82"()
  call i64 @"emit.internal:__init_83"()
  call i64 @"emit.internal:__init_84"()
  call i64 @"emit.internal:__init_85"()
  call i64 @"emit.internal:__init_86"()
  call i64 @"emit.internal:__init_87"()
  call i64 @"emit.internal:__init_88"()
  call i64 @"emit.internal:__init_89"()
  call i64 @"emit.internal:__init_90"()
  call i64 @"emit.internal:__init_91"()
  call i64 @"emit.internal:__init_92"()
  call i64 @"emit.internal:__init_93"()
  call i64 @"emit.internal:__init_94"()
  call i64 @"emit.internal:__init_95"()
  call i64 @"emit.internal:__init_96"()
  call i64 @"emit.internal:__init_97"()
  call i64 @"emit.internal:__init_98"()
  call i64 @"emit.internal:__init_99"()
  call i64 @"emit.internal:__init_100"()
  call i64 @"emit.internal:__init_101"()
  call i64 @"emit.internal:__init_102"()
  call i64 @"emit.internal:__init_103"()
  call i64 @"emit.internal:__init_104"()
  call i64 @"emit.internal:__init_105"()
  call i64 @"emit.internal:__init_106"()
  call i64 @"emit.internal:__init_107"()
  call i64 @"emit.internal:__init_108"()
  call i64 @"emit.internal:__init_109"()
  call i64 @"emit.internal:__init_110"()
  call i64 @"emit.internal:__init_111"()
  call i64 @"emit.internal:__init_112"()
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

