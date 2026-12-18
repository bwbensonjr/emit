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
@"clo.emit.internal:code_475" = private constant [2 x i64] [i64 ptrtoint (ptr @"emit.internal:code_475" to i64), i64 ptrtoint (ptr getelementptr (i8, ptr @"clo.emit.internal:code_475", i64 4) to i64)], align 8
@"clo.emit.internal:code:length" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:length" to i64)], align 8
@.str.proc.30 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.31 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.30, ptr null, i64 0 }
@.str.proc.32 = private unnamed_addr constant [8 x i8] c"reverse\00"
@.proc.33 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.32, ptr null, i64 0 }
@"clo.emit.internal:code_482" = private constant [2 x i64] [i64 ptrtoint (ptr @"emit.internal:code_482" to i64), i64 ptrtoint (ptr getelementptr (i8, ptr @"clo.emit.internal:code_482", i64 4) to i64)], align 8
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
@.str.lit.109 = private unnamed_addr constant [15 x i8] c"#!no-fold-case\00"
@"clo.emit.internal:code:rd-skip-ws" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-skip-ws" to i64)], align 8
@.str.proc.110 = private unnamed_addr constant [13 x i8] c"rd-token-end\00"
@.proc.111 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.110, ptr null, i64 0 }
@"clo.emit.internal:code:rd-token-end" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-token-end" to i64)], align 8
@.str.proc.112 = private unnamed_addr constant [15 x i8] c"rd-all-digits?\00"
@.proc.113 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.112, ptr null, i64 0 }
@"clo.emit.internal:code:rd-all-digits?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-all-digits?" to i64)], align 8
@.str.proc.114 = private unnamed_addr constant [12 x i8] c"rd-numeric?\00"
@.proc.115 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.114, ptr null, i64 0 }
@"clo.emit.internal:code:rd-numeric?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-numeric?" to i64)], align 8
@.str.proc.116 = private unnamed_addr constant [10 x i8] c"rd-digits\00"
@.proc.117 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.116, ptr null, i64 0 }
@"clo.emit.internal:code:rd-digits" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-digits" to i64)], align 8
@.str.proc.118 = private unnamed_addr constant [14 x i8] c"rd-digits-neg\00"
@.proc.119 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.118, ptr null, i64 0 }
@"clo.emit.internal:code:rd-digits-neg" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-digits-neg" to i64)], align 8
@.str.proc.120 = private unnamed_addr constant [13 x i8] c"rd-parse-int\00"
@.proc.121 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.120, ptr null, i64 0 }
@"clo.emit.internal:code:rd-parse-int" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-parse-int" to i64)], align 8
@.str.proc.122 = private unnamed_addr constant [12 x i8] c"rd-dotchar?\00"
@.proc.123 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.122, ptr null, i64 0 }
@"clo.emit.internal:code:rd-dotchar?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-dotchar?" to i64)], align 8
@.str.proc.124 = private unnamed_addr constant [13 x i8] c"rd-exp-char?\00"
@.proc.125 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.124, ptr null, i64 0 }
@"clo.emit.internal:code:rd-exp-char?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-exp-char?" to i64)], align 8
@.str.proc.126 = private unnamed_addr constant [14 x i8] c"rd-sign-char?\00"
@.proc.127 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.126, ptr null, i64 0 }
@"clo.emit.internal:code:rd-sign-char?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-sign-char?" to i64)], align 8
@.str.proc.128 = private unnamed_addr constant [15 x i8] c"rd-scan-digits\00"
@.proc.129 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.128, ptr null, i64 0 }
@"clo.emit.internal:code:rd-scan-digits" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-scan-digits" to i64)], align 8
@.str.proc.130 = private unnamed_addr constant [11 x i8] c"rd-flonum?\00"
@.proc.131 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.130, ptr null, i64 0 }
@"clo.emit.internal:code:rd-flonum?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-flonum?" to i64)], align 8
@.str.proc.132 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.133 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.132, ptr null, i64 0 }
@.str.proc.134 = private unnamed_addr constant [8 x i8] c"rd-ci=?\00"
@.proc.135 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.134, ptr null, i64 0 }
@"clo.emit.internal:code:rd-ci=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-ci=?" to i64)], align 8
@.str.proc.136 = private unnamed_addr constant [13 x i8] c"rd-nonfinite\00"
@.proc.137 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.136, ptr null, i64 0 }
@.str.lit.138 = private unnamed_addr constant [7 x i8] c"+inf.0\00"
@.str.lit.139 = private unnamed_addr constant [4 x i8] c"inf\00"
@.str.lit.140 = private unnamed_addr constant [7 x i8] c"-inf.0\00"
@.str.lit.141 = private unnamed_addr constant [5 x i8] c"-inf\00"
@.str.lit.142 = private unnamed_addr constant [7 x i8] c"+nan.0\00"
@.str.lit.143 = private unnamed_addr constant [4 x i8] c"nan\00"
@"clo.emit.internal:code:rd-nonfinite" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-nonfinite" to i64)], align 8
@.str.proc.144 = private unnamed_addr constant [16 x i8] c"rd-radix-letter\00"
@.proc.145 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.144, ptr null, i64 0 }
@"clo.emit.internal:code:rd-radix-letter" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-radix-letter" to i64)], align 8
@.str.proc.146 = private unnamed_addr constant [20 x i8] c"rd-exactness-letter\00"
@.proc.147 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.146, ptr null, i64 0 }
@"clo.emit.internal:code:rd-exactness-letter" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-exactness-letter" to i64)], align 8
@.str.proc.148 = private unnamed_addr constant [17 x i8] c"rd-scan-prefixes\00"
@.proc.149 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.148, ptr null, i64 0 }
@"clo.emit.internal:code:rd-scan-prefixes" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-scan-prefixes" to i64)], align 8
@.str.proc.150 = private unnamed_addr constant [14 x i8] c"rd-radix-scan\00"
@.proc.151 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.150, ptr null, i64 0 }
@"clo.emit.internal:code:rd-radix-scan" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-radix-scan" to i64)], align 8
@.str.proc.152 = private unnamed_addr constant [18 x i8] c"rd-rational-body?\00"
@.proc.153 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.152, ptr null, i64 0 }
@"clo.emit.internal:code:rd-rational-body?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-rational-body?" to i64)], align 8
@.str.proc.154 = private unnamed_addr constant [19 x i8] c"rd-exactness-apply\00"
@.proc.155 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.154, ptr null, i64 0 }
@.str.sym.156 = private unnamed_addr constant [12 x i8] c"rd-rational\00"
@.sym.slot.157 = private global i64 0, align 8
@"clo.emit.internal:code:rd-exactness-apply" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-exactness-apply" to i64)], align 8
@.str.proc.158 = private unnamed_addr constant [15 x i8] c"rd-body-number\00"
@.proc.159 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.158, ptr null, i64 0 }
@.str.sym.160 = private unnamed_addr constant [16 x i8] c"rd-not-a-number\00"
@.sym.slot.161 = private global i64 0, align 8
@.str.sym.162 = private unnamed_addr constant [14 x i8] c"rd-bad-number\00"
@.sym.slot.163 = private global i64 0, align 8
@"clo.emit.internal:code:rd-body-number" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-body-number" to i64)], align 8
@.str.proc.164 = private unnamed_addr constant [10 x i8] c"rd-number\00"
@.proc.165 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.164, ptr null, i64 0 }
@"clo.emit.internal:code:rd-number" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-number" to i64)], align 8
@.str.proc.166 = private unnamed_addr constant [18 x i8] c"rd-number-reason?\00"
@.proc.167 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.166, ptr null, i64 0 }
@"clo.emit.internal:code:rd-number-reason?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-number-reason?" to i64)], align 8
@.str.proc.168 = private unnamed_addr constant [13 x i8] c"rd-fold-char\00"
@.proc.169 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.168, ptr null, i64 0 }
@"clo.emit.internal:code:rd-fold-char" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-fold-char" to i64)], align 8
@.str.proc.170 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.171 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.170, ptr null, i64 0 }
@.str.proc.172 = private unnamed_addr constant [14 x i8] c"rd-fold-token\00"
@.proc.173 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.172, ptr null, i64 0 }
@"clo.emit.internal:code:rd-fold-token" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-fold-token" to i64)], align 8
@.str.proc.174 = private unnamed_addr constant [8 x i8] c"rd-atom\00"
@.proc.175 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.174, ptr null, i64 0 }
@.str.sym.176 = private unnamed_addr constant [14 x i8] c"rd-unexpected\00"
@.sym.slot.177 = private global i64 0, align 8
@"clo.emit.internal:code:rd-atom" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-atom" to i64)], align 8
@.str.proc.178 = private unnamed_addr constant [12 x i8] c"rd-token-at\00"
@.proc.179 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.178, ptr null, i64 0 }
@.str.lit.180 = private unnamed_addr constant [1 x i8] c"\00"
@"clo.emit.internal:code:rd-token-at" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-token-at" to i64)], align 8
@.str.proc.181 = private unnamed_addr constant [13 x i8] c"rd-hex-digit\00"
@.proc.182 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.181, ptr null, i64 0 }
@"clo.emit.internal:code:rd-hex-digit" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-hex-digit" to i64)], align 8
@.str.proc.183 = private unnamed_addr constant [14 x i8] c"rd-hex-digit?\00"
@.proc.184 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.183, ptr null, i64 0 }
@"clo.emit.internal:code:rd-hex-digit?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-hex-digit?" to i64)], align 8
@.str.proc.185 = private unnamed_addr constant [7 x i8] c"rd-hex\00"
@.proc.186 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.185, ptr null, i64 0 }
@"clo.emit.internal:code:rd-hex" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-hex" to i64)], align 8
@.str.proc.187 = private unnamed_addr constant [11 x i8] c"rd-str-esc\00"
@.proc.188 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.187, ptr null, i64 0 }
@"clo.emit.internal:code:rd-str-esc" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-str-esc" to i64)], align 8
@.str.proc.189 = private unnamed_addr constant [13 x i8] c"rd-intraline\00"
@.proc.190 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.189, ptr null, i64 0 }
@"clo.emit.internal:code:rd-intraline" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-intraline" to i64)], align 8
@.str.proc.191 = private unnamed_addr constant [21 x i8] c"rd-line-continuation\00"
@.proc.192 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.191, ptr null, i64 0 }
@"clo.emit.internal:code:rd-line-continuation" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-line-continuation" to i64)], align 8
@.str.proc.193 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.194 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.193, ptr null, i64 0 }
@.str.sym.195 = private unnamed_addr constant [23 x i8] c"rd-unterminated-string\00"
@.sym.slot.196 = private global i64 0, align 8
@.str.proc.197 = private unnamed_addr constant [10 x i8] c"rd-string\00"
@.proc.198 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.197, ptr null, i64 0 }
@"clo.emit.internal:code:rd-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-string" to i64)], align 8
@.str.proc.199 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.200 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.199, ptr null, i64 0 }
@.str.proc.201 = private unnamed_addr constant [14 x i8] c"rd-label-find\00"
@.proc.202 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.201, ptr null, i64 0 }
@"clo.emit.internal:code:rd-label-find" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-label-find" to i64)], align 8
@.str.proc.203 = private unnamed_addr constant [14 x i8] c"rd-label-add!\00"
@.proc.204 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.203, ptr null, i64 0 }
@.str.sym.205 = private unnamed_addr constant [8 x i8] c"pending\00"
@.sym.slot.206 = private global i64 0, align 8
@"clo.emit.internal:code:rd-label-add!" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-label-add!" to i64)], align 8
@.str.proc.207 = private unnamed_addr constant [15 x i8] c"rd-placeholder\00"
@.proc.208 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.207, ptr null, i64 0 }
@"clo.emit.internal:code:rd-placeholder" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-placeholder" to i64)], align 8
@.str.proc.209 = private unnamed_addr constant [16 x i8] c"rd-placeholder?\00"
@.proc.210 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.209, ptr null, i64 0 }
@"clo.emit.internal:code:rd-placeholder?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-placeholder?" to i64)], align 8
@.str.proc.211 = private unnamed_addr constant [21 x i8] c"rd-placeholder-entry\00"
@.proc.212 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.211, ptr null, i64 0 }
@"clo.emit.internal:code:rd-placeholder-entry" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-placeholder-entry" to i64)], align 8
@.str.proc.213 = private unnamed_addr constant [9 x i8] c"rd-seen?\00"
@.proc.214 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.213, ptr null, i64 0 }
@"clo.emit.internal:code:rd-seen?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-seen?" to i64)], align 8
@.str.proc.215 = private unnamed_addr constant [14 x i8] c"rd-label-scan\00"
@.proc.216 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.215, ptr null, i64 0 }
@"clo.emit.internal:code:rd-label-scan" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-label-scan" to i64)], align 8
@.str.proc.217 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.218 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.217, ptr null, i64 0 }
@.str.proc.219 = private unnamed_addr constant [11 x i8] c"rd-resolve\00"
@.proc.220 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.219, ptr null, i64 0 }
@"clo.emit.internal:code:rd-resolve" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-resolve" to i64)], align 8
@.str.proc.221 = private unnamed_addr constant [10 x i8] c"rd-finish\00"
@.proc.222 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.221, ptr null, i64 0 }
@"clo.emit.internal:code:rd-finish" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-finish" to i64)], align 8
@.str.proc.223 = private unnamed_addr constant [9 x i8] c"rd-label\00"
@.proc.224 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.223, ptr null, i64 0 }
@.str.sym.225 = private unnamed_addr constant [9 x i8] c"rd-label\00"
@.sym.slot.226 = private global i64 0, align 8
@.str.sym.227 = private unnamed_addr constant [19 x i8] c"rd-label-duplicate\00"
@.sym.slot.228 = private global i64 0, align 8
@.str.sym.229 = private unnamed_addr constant [14 x i8] c"rd-label-self\00"
@.sym.slot.230 = private global i64 0, align 8
@.str.sym.231 = private unnamed_addr constant [5 x i8] c"done\00"
@.sym.slot.232 = private global i64 0, align 8
@.str.sym.233 = private unnamed_addr constant [20 x i8] c"rd-label-unresolved\00"
@.sym.slot.234 = private global i64 0, align 8
@"clo.emit.internal:code:rd-label" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-label" to i64)], align 8
@.str.proc.235 = private unnamed_addr constant [8 x i8] c"rd-hash\00"
@.proc.236 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.235, ptr null, i64 0 }
@.str.sym.237 = private unnamed_addr constant [7 x i8] c"rd-eof\00"
@.sym.slot.238 = private global i64 0, align 8
@.str.lit.239 = private unnamed_addr constant [2 x i8] c"t\00"
@.str.lit.240 = private unnamed_addr constant [5 x i8] c"true\00"
@.str.lit.241 = private unnamed_addr constant [2 x i8] c"f\00"
@.str.lit.242 = private unnamed_addr constant [6 x i8] c"false\00"
@.str.sym.243 = private unnamed_addr constant [14 x i8] c"rd-hash-token\00"
@.sym.slot.244 = private global i64 0, align 8
@"clo.emit.internal:code:rd-hash" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-hash" to i64)], align 8
@.str.proc.245 = private unnamed_addr constant [13 x i8] c"rd-char-name\00"
@.proc.246 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.245, ptr null, i64 0 }
@.str.lit.247 = private unnamed_addr constant [6 x i8] c"alarm\00"
@.str.lit.248 = private unnamed_addr constant [10 x i8] c"backspace\00"
@.str.lit.249 = private unnamed_addr constant [7 x i8] c"delete\00"
@.str.lit.250 = private unnamed_addr constant [7 x i8] c"escape\00"
@.str.lit.251 = private unnamed_addr constant [8 x i8] c"newline\00"
@.str.lit.252 = private unnamed_addr constant [5 x i8] c"null\00"
@.str.lit.253 = private unnamed_addr constant [7 x i8] c"return\00"
@.str.lit.254 = private unnamed_addr constant [6 x i8] c"space\00"
@.str.lit.255 = private unnamed_addr constant [4 x i8] c"tab\00"
@.str.lit.256 = private unnamed_addr constant [4 x i8] c"nul\00"
@.str.lit.257 = private unnamed_addr constant [8 x i8] c"altmode\00"
@.str.lit.258 = private unnamed_addr constant [4 x i8] c"esc\00"
@.str.lit.259 = private unnamed_addr constant [5 x i8] c"page\00"
@"clo.emit.internal:code:rd-char-name" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-char-name" to i64)], align 8
@.str.proc.260 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.261 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.260, ptr null, i64 0 }
@.str.proc.262 = private unnamed_addr constant [12 x i8] c"rd-char-hex\00"
@.proc.263 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.262, ptr null, i64 0 }
@"clo.emit.internal:code:rd-char-hex" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-char-hex" to i64)], align 8
@.str.proc.264 = private unnamed_addr constant [8 x i8] c"rd-char\00"
@.proc.265 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.264, ptr null, i64 0 }
@.str.sym.266 = private unnamed_addr constant [13 x i8] c"rd-char-name\00"
@.sym.slot.267 = private global i64 0, align 8
@"clo.emit.internal:code:rd-char" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-char" to i64)], align 8
@.str.proc.268 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.269 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.268, ptr null, i64 0 }
@.str.sym.270 = private unnamed_addr constant [7 x i8] c"rd-bar\00"
@.sym.slot.271 = private global i64 0, align 8
@.str.proc.272 = private unnamed_addr constant [7 x i8] c"rd-bar\00"
@.proc.273 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.272, ptr null, i64 0 }
@"clo.emit.internal:code:rd-bar" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-bar" to i64)], align 8
@.str.proc.274 = private unnamed_addr constant [9 x i8] c"rd-quote\00"
@.proc.275 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.274, ptr null, i64 0 }
@.str.sym.276 = private unnamed_addr constant [6 x i8] c"quote\00"
@.sym.slot.277 = private global i64 0, align 8
@"clo.emit.internal:code:rd-quote" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-quote" to i64)], align 8
@.str.proc.278 = private unnamed_addr constant [9 x i8] c"rd-quasi\00"
@.proc.279 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.278, ptr null, i64 0 }
@.str.sym.280 = private unnamed_addr constant [11 x i8] c"quasiquote\00"
@.sym.slot.281 = private global i64 0, align 8
@"clo.emit.internal:code:rd-quasi" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-quasi" to i64)], align 8
@.str.proc.282 = private unnamed_addr constant [11 x i8] c"rd-unquote\00"
@.proc.283 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.282, ptr null, i64 0 }
@.str.sym.284 = private unnamed_addr constant [17 x i8] c"unquote-splicing\00"
@.sym.slot.285 = private global i64 0, align 8
@.str.sym.286 = private unnamed_addr constant [8 x i8] c"unquote\00"
@.sym.slot.287 = private global i64 0, align 8
@"clo.emit.internal:code:rd-unquote" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-unquote" to i64)], align 8
@.str.proc.288 = private unnamed_addr constant [8 x i8] c"rd-dot?\00"
@.proc.289 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.288, ptr null, i64 0 }
@"clo.emit.internal:code:rd-dot?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-dot?" to i64)], align 8
@.str.proc.290 = private unnamed_addr constant [18 x i8] c"rd-append-reverse\00"
@.proc.291 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.290, ptr null, i64 0 }
@"clo.emit.internal:code:rd-append-reverse" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-append-reverse" to i64)], align 8
@.str.proc.292 = private unnamed_addr constant [18 x i8] c"rd-datum-comment?\00"
@.proc.293 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.292, ptr null, i64 0 }
@"clo.emit.internal:code:rd-datum-comment?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-datum-comment?" to i64)], align 8
@.str.proc.294 = private unnamed_addr constant [8 x i8] c"rd-list\00"
@.proc.295 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.294, ptr null, i64 0 }
@.str.sym.296 = private unnamed_addr constant [17 x i8] c"rd-block-comment\00"
@.sym.slot.297 = private global i64 0, align 8
@.str.sym.298 = private unnamed_addr constant [21 x i8] c"rd-unterminated-list\00"
@.sym.slot.299 = private global i64 0, align 8
@"clo.emit.internal:code:rd-list" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-list" to i64)], align 8
@.str.proc.300 = private unnamed_addr constant [14 x i8] c"rd-list-close\00"
@.proc.301 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.300, ptr null, i64 0 }
@"clo.emit.internal:code:rd-list-close" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-list-close" to i64)], align 8
@.str.proc.302 = private unnamed_addr constant [9 x i8] c"rd-datum\00"
@.proc.303 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.302, ptr null, i64 0 }
@"clo.emit.internal:code:rd-datum" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-datum" to i64)], align 8
@.str.proc.304 = private unnamed_addr constant [10 x i8] c"%port-rtd\00"
@.proc.305 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.304, ptr null, i64 0 }
@.str.lit.306 = private unnamed_addr constant [5 x i8] c"port\00"
@"clo.emit.internal:code:%port-rtd" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:%port-rtd" to i64)], align 8
@.str.proc.307 = private unnamed_addr constant [11 x i8] c"%make-port\00"
@.proc.308 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.307, ptr null, i64 0 }
@"clo.emit.internal:code:%make-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:%make-port" to i64)], align 8
@.str.proc.309 = private unnamed_addr constant [18 x i8] c"%make-binary-port\00"
@.proc.310 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.309, ptr null, i64 0 }
@"clo.emit.internal:code:%make-binary-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:%make-binary-port" to i64)], align 8
@.str.proc.311 = private unnamed_addr constant [10 x i8] c"%port-buf\00"
@.proc.312 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.311, ptr null, i64 0 }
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

define fastcc i64 @"emit.internal:code_475"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t138 = musttail call fastcc i64 @"emit.internal:code_475"(i64 %self, i64 2, i64 %t129, i64 %t137, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  %t140 = ptrtoint ptr @"clo.emit.internal:code_475" to i64
  %t141 = or i64 %t140, 4
  %t142 = musttail call fastcc i64 @"emit.internal:code_475"(i64 %t141, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t142
}

define fastcc i64 @"emit.internal:code_482"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t152 = musttail call fastcc i64 @"emit.internal:code_482"(i64 %self, i64 2, i64 %t149, i64 %t151, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  %t154 = ptrtoint ptr @"clo.emit.internal:code_482" to i64
  %t155 = or i64 %t154, 4
  %t156 = musttail call fastcc i64 @"emit.internal:code_482"(i64 %t155, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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

define fastcc i64 @"emit.internal:code_500"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t247 = musttail call fastcc i64 @"emit.internal:code_500"(i64 %self, i64 2, i64 %t245, i64 %t246, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"emit.internal:code_500" to i64), ptr %t249
  %t251 = or i64 %t250, 4
  %t252 = getelementptr i64, ptr %t249, i64 1
  store i64 %a0, ptr %t252
  %t253 = getelementptr i64, ptr %t249, i64 2
  store i64 %t251, ptr %t253
  %t254 = musttail call fastcc i64 @"emit.internal:code_500"(i64 %t251, i64 2, i64 0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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

define fastcc i64 @"emit.internal:code_559"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"min-entry:$emit.internal$ccode_559"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  store i64 ptrtoint (ptr @"emit.internal:code_559" to i64), ptr %t612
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

define fastcc i64 @"emit.internal:code_567"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t647 = musttail call fastcc i64 @"emit.internal:code_567"(i64 %self, i64 2, i64 %t638, i64 %t646, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"emit.internal:code_567" to i64), ptr %t656
  %t658 = or i64 %t657, 4
  %t659 = getelementptr i64, ptr %t656, i64 1
  store i64 %t655, ptr %t659
  %t660 = getelementptr i64, ptr %t656, i64 2
  store i64 %t658, ptr %t660
  %t661 = musttail call fastcc i64 @"emit.internal:code_567"(i64 %t658, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t661
}

define fastcc i64 @"emit.internal:code_575"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t687 = musttail call fastcc i64 @"emit.internal:code_575"(i64 %self, i64 2, i64 %t678, i64 %t686, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"emit.internal:code_575" to i64), ptr %t696
  %t698 = or i64 %t697, 4
  %t699 = getelementptr i64, ptr %t696, i64 1
  store i64 %t695, ptr %t699
  %t700 = getelementptr i64, ptr %t696, i64 2
  store i64 %t698, ptr %t700
  %t701 = musttail call fastcc i64 @"emit.internal:code_575"(i64 %t698, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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

define fastcc i64 @"emit.internal:code_667"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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
  %t1107 = musttail call fastcc i64 @"emit.internal:code_667"(i64 %self, i64 1, i64 %t1106, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"emit.internal:code_667" to i64), ptr %t1135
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
  %t1143 = musttail call fastcc i64 @"emit.internal:code_667"(i64 %t1137, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  %t1533 = call i64 @rt_make_string(ptr @.str.lit.108, i64 11)
  %t1534 = load i64, ptr @"emit.internal:rd-directive-end"
  call void @rt_check_callable(i64 %t1534)
  %t1535 = and i64 %t1534, -8
  %t1536 = inttoptr i64 %t1535 to ptr
  %t1537 = load i64, ptr %t1536
  %t1538 = inttoptr i64 %t1537 to ptr
  %t1539 = call fastcc i64%t1538(i64 %t1534, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %t1533, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1540 = icmp ne i64 %t1539, 1
  br i1 %t1540, label %then506, label %else507
then506:
  %t1541 = load i64, ptr @"emit.internal:rd-set-fold!"
  call void @rt_check_callable(i64 %t1541)
  %t1542 = and i64 %t1541, -8
  %t1543 = inttoptr i64 %t1542 to ptr
  %t1544 = load i64, ptr %t1543
  %t1545 = inttoptr i64 %t1544 to ptr
  %t1546 = call fastcc i64%t1545(i64 %t1541, i64 2, i64 %a3, i64 257, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1547 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1547)
  %t1548 = and i64 %t1547, -8
  %t1549 = inttoptr i64 %t1548 to ptr
  %t1550 = load i64, ptr %t1549
  %t1551 = inttoptr i64 %t1550 to ptr
  %t1552 = musttail call fastcc i64 %t1551(i64 %t1547, i64 4, i64 %a0, i64 %a1, i64 %t1539, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1552
else507:
  %t1553 = call i64 @rt_make_string(ptr @.str.lit.109, i64 14)
  %t1554 = load i64, ptr @"emit.internal:rd-directive-end"
  call void @rt_check_callable(i64 %t1554)
  %t1555 = and i64 %t1554, -8
  %t1556 = inttoptr i64 %t1555 to ptr
  %t1557 = load i64, ptr %t1556
  %t1558 = inttoptr i64 %t1557 to ptr
  %t1559 = call fastcc i64%t1558(i64 %t1554, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %t1553, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1560 = icmp ne i64 %t1559, 1
  br i1 %t1560, label %then508, label %else509
then508:
  %t1561 = load i64, ptr @"emit.internal:rd-set-fold!"
  call void @rt_check_callable(i64 %t1561)
  %t1562 = and i64 %t1561, -8
  %t1563 = inttoptr i64 %t1562 to ptr
  %t1564 = load i64, ptr %t1563
  %t1565 = inttoptr i64 %t1564 to ptr
  %t1566 = call fastcc i64%t1565(i64 %t1561, i64 2, i64 %a3, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1567 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1567)
  %t1568 = and i64 %t1567, -8
  %t1569 = inttoptr i64 %t1568 to ptr
  %t1570 = load i64, ptr %t1569
  %t1571 = inttoptr i64 %t1570 to ptr
  %t1572 = musttail call fastcc i64 %t1571(i64 %t1567, i64 4, i64 %a0, i64 %a1, i64 %t1559, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1572
else509:
  ret i64 %a2
else485:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-token-end"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1576 = icmp eq i64 %argc, 3
  br i1 %t1576, label %argok511, label %arityerr510
arityerr510:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.111)
  unreachable
argok511:
  %t1577 = or i64 %a2, %a1
  %t1578 = and i64 %t1577, 7
  %t1579 = icmp eq i64 %t1578, 0
  br i1 %t1579, label %fixfast512, label %fixslow513
fixfast512:
  %t1580 = icmp slt i64 %a2, %a1
  %t1581 = select i1 %t1580, i64 257, i64 1
  br label %fixmerge514
fixslow513:
  %t1582 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge514
fixmerge514:
  %t1583 = phi i64 [ %t1581, %fixfast512 ], [ %t1582, %fixslow513 ]
  %t1584 = icmp ne i64 %t1583, 1
  br i1 %t1584, label %then515, label %else516
then515:
  %t1585 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1586 = load i64, ptr @"emit.internal:rd-delim?"
  call void @rt_check_callable(i64 %t1586)
  %t1587 = and i64 %t1586, -8
  %t1588 = inttoptr i64 %t1587 to ptr
  %t1589 = load i64, ptr %t1588
  %t1590 = inttoptr i64 %t1589 to ptr
  %t1591 = call fastcc i64%t1590(i64 %t1586, i64 1, i64 %t1585, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1592 = icmp ne i64 %t1591, 1
  br i1 %t1592, label %then517, label %else518
then517:
  ret i64 %a2
else518:
  %t1593 = or i64 %a2, 8
  %t1594 = and i64 %t1593, 7
  %t1595 = icmp eq i64 %t1594, 0
  br i1 %t1595, label %fixfast519, label %fixslow520
fixfast519:
  %t1596 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1597 = extractvalue {i64, i1} %t1596, 0
  %t1598 = extractvalue {i64, i1} %t1596, 1
  br i1 %t1598, label %fixslow520, label %fixmerge521
fixslow520:
  %t1599 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge521
fixmerge521:
  %t1600 = phi i64 [ %t1597, %fixfast519 ], [ %t1599, %fixslow520 ]
  %t1601 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t1601)
  %t1602 = and i64 %t1601, -8
  %t1603 = inttoptr i64 %t1602 to ptr
  %t1604 = load i64, ptr %t1603
  %t1605 = inttoptr i64 %t1604 to ptr
  %t1606 = musttail call fastcc i64 %t1605(i64 %t1601, i64 3, i64 %a0, i64 %a1, i64 %t1600, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1606
else516:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-all-digits?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1610 = icmp eq i64 %argc, 3
  br i1 %t1610, label %argok523, label %arityerr522
arityerr522:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.113)
  unreachable
argok523:
  %t1611 = or i64 %a1, %a2
  %t1612 = and i64 %t1611, 7
  %t1613 = icmp eq i64 %t1612, 0
  br i1 %t1613, label %fixfast524, label %fixslow525
fixfast524:
  %t1614 = icmp slt i64 %a1, %a2
  %t1615 = select i1 %t1614, i64 257, i64 1
  br label %fixmerge526
fixslow525:
  %t1616 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge526
fixmerge526:
  %t1617 = phi i64 [ %t1615, %fixfast524 ], [ %t1616, %fixslow525 ]
  %t1618 = icmp ne i64 %t1617, 1
  br i1 %t1618, label %then527, label %else528
then527:
  %t1619 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t1620 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t1620)
  %t1621 = and i64 %t1620, -8
  %t1622 = inttoptr i64 %t1621 to ptr
  %t1623 = load i64, ptr %t1622
  %t1624 = inttoptr i64 %t1623 to ptr
  %t1625 = call fastcc i64%t1624(i64 %t1620, i64 1, i64 %t1619, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1626 = icmp ne i64 %t1625, 1
  br i1 %t1626, label %then529, label %else530
then529:
  %t1627 = or i64 %a1, 8
  %t1628 = and i64 %t1627, 7
  %t1629 = icmp eq i64 %t1628, 0
  br i1 %t1629, label %fixfast531, label %fixslow532
fixfast531:
  %t1630 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t1631 = extractvalue {i64, i1} %t1630, 0
  %t1632 = extractvalue {i64, i1} %t1630, 1
  br i1 %t1632, label %fixslow532, label %fixmerge533
fixslow532:
  %t1633 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge533
fixmerge533:
  %t1634 = phi i64 [ %t1631, %fixfast531 ], [ %t1633, %fixslow532 ]
  %t1635 = load i64, ptr @"emit.internal:rd-all-digits?"
  call void @rt_check_callable(i64 %t1635)
  %t1636 = and i64 %t1635, -8
  %t1637 = inttoptr i64 %t1636 to ptr
  %t1638 = load i64, ptr %t1637
  %t1639 = inttoptr i64 %t1638 to ptr
  %t1640 = musttail call fastcc i64 %t1639(i64 %t1635, i64 3, i64 %a0, i64 %t1634, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1640
else530:
  ret i64 1
else528:
  ret i64 257
}

define fastcc i64 @"emit.internal:code:rd-numeric?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1644 = icmp eq i64 %argc, 1
  br i1 %t1644, label %argok535, label %arityerr534
arityerr534:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.115)
  unreachable
argok535:
  %t1645 = call i64 @rt_string_length(i64 %a0)
  %t1646 = or i64 0, %t1645
  %t1647 = and i64 %t1646, 7
  %t1648 = icmp eq i64 %t1647, 0
  br i1 %t1648, label %fixfast536, label %fixslow537
fixfast536:
  %t1649 = icmp slt i64 0, %t1645
  %t1650 = select i1 %t1649, i64 257, i64 1
  br label %fixmerge538
fixslow537:
  %t1651 = call i64 @rt_lt(i64 0, i64 %t1645)
  br label %fixmerge538
fixmerge538:
  %t1652 = phi i64 [ %t1650, %fixfast536 ], [ %t1651, %fixslow537 ]
  %t1653 = icmp ne i64 %t1652, 1
  br i1 %t1653, label %then539, label %else540
then539:
  %t1654 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t1655 = call i64 @rt_char_to_integer(i64 %t1654)
  %t1656 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t1657 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t1657)
  %t1658 = and i64 %t1657, -8
  %t1659 = inttoptr i64 %t1658 to ptr
  %t1660 = load i64, ptr %t1659
  %t1661 = inttoptr i64 %t1660 to ptr
  %t1662 = call fastcc i64%t1661(i64 %t1657, i64 1, i64 %t1656, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1663 = icmp ne i64 %t1662, 1
  br i1 %t1663, label %then541, label %else542
then541:
  %t1664 = load i64, ptr @"emit.internal:rd-all-digits?"
  call void @rt_check_callable(i64 %t1664)
  %t1665 = and i64 %t1664, -8
  %t1666 = inttoptr i64 %t1665 to ptr
  %t1667 = load i64, ptr %t1666
  %t1668 = inttoptr i64 %t1667 to ptr
  %t1669 = musttail call fastcc i64 %t1668(i64 %t1664, i64 3, i64 %a0, i64 0, i64 %t1645, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1669
else542:
  %t1670 = or i64 %t1655, 360
  %t1671 = and i64 %t1670, 7
  %t1672 = icmp eq i64 %t1671, 0
  br i1 %t1672, label %fixfast543, label %fixslow544
fixfast543:
  %t1673 = icmp eq i64 %t1655, 360
  %t1674 = select i1 %t1673, i64 257, i64 1
  br label %fixmerge545
fixslow544:
  %t1675 = call i64 @rt_num_eq(i64 %t1655, i64 360)
  br label %fixmerge545
fixmerge545:
  %t1676 = phi i64 [ %t1674, %fixfast543 ], [ %t1675, %fixslow544 ]
  %t1677 = icmp ne i64 %t1676, 1
  br i1 %t1677, label %then546, label %else547
then546:
  br label %merge548
else547:
  %t1678 = or i64 %t1655, 344
  %t1679 = and i64 %t1678, 7
  %t1680 = icmp eq i64 %t1679, 0
  br i1 %t1680, label %fixfast549, label %fixslow550
fixfast549:
  %t1681 = icmp eq i64 %t1655, 344
  %t1682 = select i1 %t1681, i64 257, i64 1
  br label %fixmerge551
fixslow550:
  %t1683 = call i64 @rt_num_eq(i64 %t1655, i64 344)
  br label %fixmerge551
fixmerge551:
  %t1684 = phi i64 [ %t1682, %fixfast549 ], [ %t1683, %fixslow550 ]
  br label %merge548
merge548:
  %t1685 = phi i64 [ %t1676, %then546 ], [ %t1684, %fixmerge551 ]
  %t1686 = icmp ne i64 %t1685, 1
  br i1 %t1686, label %then552, label %else553
then552:
  %t1687 = or i64 8, %t1645
  %t1688 = and i64 %t1687, 7
  %t1689 = icmp eq i64 %t1688, 0
  br i1 %t1689, label %fixfast554, label %fixslow555
fixfast554:
  %t1690 = icmp slt i64 8, %t1645
  %t1691 = select i1 %t1690, i64 257, i64 1
  br label %fixmerge556
fixslow555:
  %t1692 = call i64 @rt_lt(i64 8, i64 %t1645)
  br label %fixmerge556
fixmerge556:
  %t1693 = phi i64 [ %t1691, %fixfast554 ], [ %t1692, %fixslow555 ]
  %t1694 = icmp ne i64 %t1693, 1
  br i1 %t1694, label %then557, label %else558
then557:
  %t1695 = load i64, ptr @"emit.internal:rd-all-digits?"
  call void @rt_check_callable(i64 %t1695)
  %t1696 = and i64 %t1695, -8
  %t1697 = inttoptr i64 %t1696 to ptr
  %t1698 = load i64, ptr %t1697
  %t1699 = inttoptr i64 %t1698 to ptr
  %t1700 = musttail call fastcc i64 %t1699(i64 %t1695, i64 3, i64 %a0, i64 8, i64 %t1645, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1700
else558:
  ret i64 1
else553:
  ret i64 1
else540:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-digits"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1704 = icmp eq i64 %argc, 4
  br i1 %t1704, label %argok560, label %arityerr559
arityerr559:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.117)
  unreachable
argok560:
  %t1705 = or i64 %a1, %a2
  %t1706 = and i64 %t1705, 7
  %t1707 = icmp eq i64 %t1706, 0
  br i1 %t1707, label %fixfast561, label %fixslow562
fixfast561:
  %t1708 = icmp slt i64 %a1, %a2
  %t1709 = select i1 %t1708, i64 257, i64 1
  br label %fixmerge563
fixslow562:
  %t1710 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge563
fixmerge563:
  %t1711 = phi i64 [ %t1709, %fixfast561 ], [ %t1710, %fixslow562 ]
  %t1712 = icmp ne i64 %t1711, 1
  br i1 %t1712, label %then564, label %else565
then564:
  %t1713 = or i64 %a1, 8
  %t1714 = and i64 %t1713, 7
  %t1715 = icmp eq i64 %t1714, 0
  br i1 %t1715, label %fixfast566, label %fixslow567
fixfast566:
  %t1716 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t1717 = extractvalue {i64, i1} %t1716, 0
  %t1718 = extractvalue {i64, i1} %t1716, 1
  br i1 %t1718, label %fixslow567, label %fixmerge568
fixslow567:
  %t1719 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge568
fixmerge568:
  %t1720 = phi i64 [ %t1717, %fixfast566 ], [ %t1719, %fixslow567 ]
  %t1721 = or i64 %a3, 80
  %t1722 = and i64 %t1721, 7
  %t1723 = icmp eq i64 %t1722, 0
  br i1 %t1723, label %fixfast569, label %fixslow570
fixfast569:
  %t1724 = ashr i64 %a3, 3
  %t1725 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1724, i64 80)
  %t1726 = extractvalue {i64, i1} %t1725, 0
  %t1727 = extractvalue {i64, i1} %t1725, 1
  br i1 %t1727, label %fixslow570, label %fixmerge571
fixslow570:
  %t1728 = call i64 @rt_mul(i64 %a3, i64 80)
  br label %fixmerge571
fixmerge571:
  %t1729 = phi i64 [ %t1726, %fixfast569 ], [ %t1728, %fixslow570 ]
  %t1730 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t1731 = call i64 @rt_char_to_integer(i64 %t1730)
  %t1732 = or i64 %t1731, 384
  %t1733 = and i64 %t1732, 7
  %t1734 = icmp eq i64 %t1733, 0
  br i1 %t1734, label %fixfast572, label %fixslow573
fixfast572:
  %t1735 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1731, i64 384)
  %t1736 = extractvalue {i64, i1} %t1735, 0
  %t1737 = extractvalue {i64, i1} %t1735, 1
  br i1 %t1737, label %fixslow573, label %fixmerge574
fixslow573:
  %t1738 = call i64 @rt_sub(i64 %t1731, i64 384)
  br label %fixmerge574
fixmerge574:
  %t1739 = phi i64 [ %t1736, %fixfast572 ], [ %t1738, %fixslow573 ]
  %t1740 = or i64 %t1729, %t1739
  %t1741 = and i64 %t1740, 7
  %t1742 = icmp eq i64 %t1741, 0
  br i1 %t1742, label %fixfast575, label %fixslow576
fixfast575:
  %t1743 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t1729, i64 %t1739)
  %t1744 = extractvalue {i64, i1} %t1743, 0
  %t1745 = extractvalue {i64, i1} %t1743, 1
  br i1 %t1745, label %fixslow576, label %fixmerge577
fixslow576:
  %t1746 = call i64 @rt_add(i64 %t1729, i64 %t1739)
  br label %fixmerge577
fixmerge577:
  %t1747 = phi i64 [ %t1744, %fixfast575 ], [ %t1746, %fixslow576 ]
  %t1748 = load i64, ptr @"emit.internal:rd-digits"
  call void @rt_check_callable(i64 %t1748)
  %t1749 = and i64 %t1748, -8
  %t1750 = inttoptr i64 %t1749 to ptr
  %t1751 = load i64, ptr %t1750
  %t1752 = inttoptr i64 %t1751 to ptr
  %t1753 = musttail call fastcc i64 %t1752(i64 %t1748, i64 4, i64 %a0, i64 %t1720, i64 %a2, i64 %t1747, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1753
else565:
  ret i64 %a3
}

define fastcc i64 @"emit.internal:code:rd-digits-neg"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1757 = icmp eq i64 %argc, 4
  br i1 %t1757, label %argok579, label %arityerr578
arityerr578:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.119)
  unreachable
argok579:
  %t1758 = or i64 %a1, %a2
  %t1759 = and i64 %t1758, 7
  %t1760 = icmp eq i64 %t1759, 0
  br i1 %t1760, label %fixfast580, label %fixslow581
fixfast580:
  %t1761 = icmp slt i64 %a1, %a2
  %t1762 = select i1 %t1761, i64 257, i64 1
  br label %fixmerge582
fixslow581:
  %t1763 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge582
fixmerge582:
  %t1764 = phi i64 [ %t1762, %fixfast580 ], [ %t1763, %fixslow581 ]
  %t1765 = icmp ne i64 %t1764, 1
  br i1 %t1765, label %then583, label %else584
then583:
  %t1766 = or i64 %a1, 8
  %t1767 = and i64 %t1766, 7
  %t1768 = icmp eq i64 %t1767, 0
  br i1 %t1768, label %fixfast585, label %fixslow586
fixfast585:
  %t1769 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t1770 = extractvalue {i64, i1} %t1769, 0
  %t1771 = extractvalue {i64, i1} %t1769, 1
  br i1 %t1771, label %fixslow586, label %fixmerge587
fixslow586:
  %t1772 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge587
fixmerge587:
  %t1773 = phi i64 [ %t1770, %fixfast585 ], [ %t1772, %fixslow586 ]
  %t1774 = or i64 %a3, 80
  %t1775 = and i64 %t1774, 7
  %t1776 = icmp eq i64 %t1775, 0
  br i1 %t1776, label %fixfast588, label %fixslow589
fixfast588:
  %t1777 = ashr i64 %a3, 3
  %t1778 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1777, i64 80)
  %t1779 = extractvalue {i64, i1} %t1778, 0
  %t1780 = extractvalue {i64, i1} %t1778, 1
  br i1 %t1780, label %fixslow589, label %fixmerge590
fixslow589:
  %t1781 = call i64 @rt_mul(i64 %a3, i64 80)
  br label %fixmerge590
fixmerge590:
  %t1782 = phi i64 [ %t1779, %fixfast588 ], [ %t1781, %fixslow589 ]
  %t1783 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t1784 = call i64 @rt_char_to_integer(i64 %t1783)
  %t1785 = or i64 %t1784, 384
  %t1786 = and i64 %t1785, 7
  %t1787 = icmp eq i64 %t1786, 0
  br i1 %t1787, label %fixfast591, label %fixslow592
fixfast591:
  %t1788 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1784, i64 384)
  %t1789 = extractvalue {i64, i1} %t1788, 0
  %t1790 = extractvalue {i64, i1} %t1788, 1
  br i1 %t1790, label %fixslow592, label %fixmerge593
fixslow592:
  %t1791 = call i64 @rt_sub(i64 %t1784, i64 384)
  br label %fixmerge593
fixmerge593:
  %t1792 = phi i64 [ %t1789, %fixfast591 ], [ %t1791, %fixslow592 ]
  %t1793 = or i64 %t1782, %t1792
  %t1794 = and i64 %t1793, 7
  %t1795 = icmp eq i64 %t1794, 0
  br i1 %t1795, label %fixfast594, label %fixslow595
fixfast594:
  %t1796 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1782, i64 %t1792)
  %t1797 = extractvalue {i64, i1} %t1796, 0
  %t1798 = extractvalue {i64, i1} %t1796, 1
  br i1 %t1798, label %fixslow595, label %fixmerge596
fixslow595:
  %t1799 = call i64 @rt_sub(i64 %t1782, i64 %t1792)
  br label %fixmerge596
fixmerge596:
  %t1800 = phi i64 [ %t1797, %fixfast594 ], [ %t1799, %fixslow595 ]
  %t1801 = load i64, ptr @"emit.internal:rd-digits-neg"
  call void @rt_check_callable(i64 %t1801)
  %t1802 = and i64 %t1801, -8
  %t1803 = inttoptr i64 %t1802 to ptr
  %t1804 = load i64, ptr %t1803
  %t1805 = inttoptr i64 %t1804 to ptr
  %t1806 = musttail call fastcc i64 %t1805(i64 %t1801, i64 4, i64 %a0, i64 %t1773, i64 %a2, i64 %t1800, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1806
else584:
  ret i64 %a3
}

define fastcc i64 @"emit.internal:code:rd-parse-int"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1810 = icmp eq i64 %argc, 1
  br i1 %t1810, label %argok598, label %arityerr597
arityerr597:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.121)
  unreachable
argok598:
  %t1811 = call i64 @rt_string_length(i64 %a0)
  %t1812 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t1813 = call i64 @rt_char_to_integer(i64 %t1812)
  %t1814 = or i64 %t1813, 360
  %t1815 = and i64 %t1814, 7
  %t1816 = icmp eq i64 %t1815, 0
  br i1 %t1816, label %fixfast599, label %fixslow600
fixfast599:
  %t1817 = icmp eq i64 %t1813, 360
  %t1818 = select i1 %t1817, i64 257, i64 1
  br label %fixmerge601
fixslow600:
  %t1819 = call i64 @rt_num_eq(i64 %t1813, i64 360)
  br label %fixmerge601
fixmerge601:
  %t1820 = phi i64 [ %t1818, %fixfast599 ], [ %t1819, %fixslow600 ]
  %t1821 = icmp ne i64 %t1820, 1
  br i1 %t1821, label %then602, label %else603
then602:
  %t1822 = load i64, ptr @"emit.internal:rd-digits-neg"
  call void @rt_check_callable(i64 %t1822)
  %t1823 = and i64 %t1822, -8
  %t1824 = inttoptr i64 %t1823 to ptr
  %t1825 = load i64, ptr %t1824
  %t1826 = inttoptr i64 %t1825 to ptr
  %t1827 = musttail call fastcc i64 %t1826(i64 %t1822, i64 4, i64 %a0, i64 8, i64 %t1811, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1827
else603:
  %t1828 = or i64 %t1813, 344
  %t1829 = and i64 %t1828, 7
  %t1830 = icmp eq i64 %t1829, 0
  br i1 %t1830, label %fixfast604, label %fixslow605
fixfast604:
  %t1831 = icmp eq i64 %t1813, 344
  %t1832 = select i1 %t1831, i64 257, i64 1
  br label %fixmerge606
fixslow605:
  %t1833 = call i64 @rt_num_eq(i64 %t1813, i64 344)
  br label %fixmerge606
fixmerge606:
  %t1834 = phi i64 [ %t1832, %fixfast604 ], [ %t1833, %fixslow605 ]
  %t1835 = icmp ne i64 %t1834, 1
  br i1 %t1835, label %then607, label %else608
then607:
  %t1836 = load i64, ptr @"emit.internal:rd-digits"
  call void @rt_check_callable(i64 %t1836)
  %t1837 = and i64 %t1836, -8
  %t1838 = inttoptr i64 %t1837 to ptr
  %t1839 = load i64, ptr %t1838
  %t1840 = inttoptr i64 %t1839 to ptr
  %t1841 = musttail call fastcc i64 %t1840(i64 %t1836, i64 4, i64 %a0, i64 8, i64 %t1811, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1841
else608:
  %t1842 = load i64, ptr @"emit.internal:rd-digits"
  call void @rt_check_callable(i64 %t1842)
  %t1843 = and i64 %t1842, -8
  %t1844 = inttoptr i64 %t1843 to ptr
  %t1845 = load i64, ptr %t1844
  %t1846 = inttoptr i64 %t1845 to ptr
  %t1847 = musttail call fastcc i64 %t1846(i64 %t1842, i64 4, i64 %a0, i64 0, i64 %t1811, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1847
}

define fastcc i64 @"emit.internal:code:rd-dotchar?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1851 = icmp eq i64 %argc, 1
  br i1 %t1851, label %argok610, label %arityerr609
arityerr609:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.123)
  unreachable
argok610:
  %t1852 = call i64 @rt_char_to_integer(i64 %a0)
  %t1853 = or i64 %t1852, 368
  %t1854 = and i64 %t1853, 7
  %t1855 = icmp eq i64 %t1854, 0
  br i1 %t1855, label %fixfast611, label %fixslow612
fixfast611:
  %t1856 = icmp eq i64 %t1852, 368
  %t1857 = select i1 %t1856, i64 257, i64 1
  br label %fixmerge613
fixslow612:
  %t1858 = call i64 @rt_num_eq(i64 %t1852, i64 368)
  br label %fixmerge613
fixmerge613:
  %t1859 = phi i64 [ %t1857, %fixfast611 ], [ %t1858, %fixslow612 ]
  ret i64 %t1859
}

define fastcc i64 @"emit.internal:code:rd-exp-char?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1863 = icmp eq i64 %argc, 1
  br i1 %t1863, label %argok615, label %arityerr614
arityerr614:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.125)
  unreachable
argok615:
  %t1864 = call i64 @rt_char_to_integer(i64 %a0)
  %t1865 = or i64 %t1864, 808
  %t1866 = and i64 %t1865, 7
  %t1867 = icmp eq i64 %t1866, 0
  br i1 %t1867, label %fixfast616, label %fixslow617
fixfast616:
  %t1868 = icmp eq i64 %t1864, 808
  %t1869 = select i1 %t1868, i64 257, i64 1
  br label %fixmerge618
fixslow617:
  %t1870 = call i64 @rt_num_eq(i64 %t1864, i64 808)
  br label %fixmerge618
fixmerge618:
  %t1871 = phi i64 [ %t1869, %fixfast616 ], [ %t1870, %fixslow617 ]
  %t1872 = icmp ne i64 %t1871, 1
  br i1 %t1872, label %then619, label %else620
then619:
  ret i64 %t1871
else620:
  %t1873 = or i64 %t1864, 552
  %t1874 = and i64 %t1873, 7
  %t1875 = icmp eq i64 %t1874, 0
  br i1 %t1875, label %fixfast621, label %fixslow622
fixfast621:
  %t1876 = icmp eq i64 %t1864, 552
  %t1877 = select i1 %t1876, i64 257, i64 1
  br label %fixmerge623
fixslow622:
  %t1878 = call i64 @rt_num_eq(i64 %t1864, i64 552)
  br label %fixmerge623
fixmerge623:
  %t1879 = phi i64 [ %t1877, %fixfast621 ], [ %t1878, %fixslow622 ]
  ret i64 %t1879
}

define fastcc i64 @"emit.internal:code:rd-sign-char?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1883 = icmp eq i64 %argc, 1
  br i1 %t1883, label %argok625, label %arityerr624
arityerr624:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.127)
  unreachable
argok625:
  %t1884 = call i64 @rt_char_to_integer(i64 %a0)
  %t1885 = or i64 %t1884, 344
  %t1886 = and i64 %t1885, 7
  %t1887 = icmp eq i64 %t1886, 0
  br i1 %t1887, label %fixfast626, label %fixslow627
fixfast626:
  %t1888 = icmp eq i64 %t1884, 344
  %t1889 = select i1 %t1888, i64 257, i64 1
  br label %fixmerge628
fixslow627:
  %t1890 = call i64 @rt_num_eq(i64 %t1884, i64 344)
  br label %fixmerge628
fixmerge628:
  %t1891 = phi i64 [ %t1889, %fixfast626 ], [ %t1890, %fixslow627 ]
  %t1892 = icmp ne i64 %t1891, 1
  br i1 %t1892, label %then629, label %else630
then629:
  ret i64 %t1891
else630:
  %t1893 = or i64 %t1884, 360
  %t1894 = and i64 %t1893, 7
  %t1895 = icmp eq i64 %t1894, 0
  br i1 %t1895, label %fixfast631, label %fixslow632
fixfast631:
  %t1896 = icmp eq i64 %t1884, 360
  %t1897 = select i1 %t1896, i64 257, i64 1
  br label %fixmerge633
fixslow632:
  %t1898 = call i64 @rt_num_eq(i64 %t1884, i64 360)
  br label %fixmerge633
fixmerge633:
  %t1899 = phi i64 [ %t1897, %fixfast631 ], [ %t1898, %fixslow632 ]
  ret i64 %t1899
}

define fastcc i64 @"emit.internal:code:rd-scan-digits"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1903 = icmp eq i64 %argc, 3
  br i1 %t1903, label %argok635, label %arityerr634
arityerr634:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.129)
  unreachable
argok635:
  %t1904 = or i64 %a1, %a2
  %t1905 = and i64 %t1904, 7
  %t1906 = icmp eq i64 %t1905, 0
  br i1 %t1906, label %fixfast636, label %fixslow637
fixfast636:
  %t1907 = icmp slt i64 %a1, %a2
  %t1908 = select i1 %t1907, i64 257, i64 1
  br label %fixmerge638
fixslow637:
  %t1909 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge638
fixmerge638:
  %t1910 = phi i64 [ %t1908, %fixfast636 ], [ %t1909, %fixslow637 ]
  %t1911 = icmp ne i64 %t1910, 1
  br i1 %t1911, label %then639, label %else640
then639:
  %t1912 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t1913 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t1913)
  %t1914 = and i64 %t1913, -8
  %t1915 = inttoptr i64 %t1914 to ptr
  %t1916 = load i64, ptr %t1915
  %t1917 = inttoptr i64 %t1916 to ptr
  %t1918 = call fastcc i64%t1917(i64 %t1913, i64 1, i64 %t1912, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge641
else640:
  br label %merge641
merge641:
  %t1919 = phi i64 [ %t1918, %then639 ], [ 1, %else640 ]
  %t1920 = icmp ne i64 %t1919, 1
  br i1 %t1920, label %then642, label %else643
then642:
  %t1921 = or i64 %a1, 8
  %t1922 = and i64 %t1921, 7
  %t1923 = icmp eq i64 %t1922, 0
  br i1 %t1923, label %fixfast644, label %fixslow645
fixfast644:
  %t1924 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t1925 = extractvalue {i64, i1} %t1924, 0
  %t1926 = extractvalue {i64, i1} %t1924, 1
  br i1 %t1926, label %fixslow645, label %fixmerge646
fixslow645:
  %t1927 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge646
fixmerge646:
  %t1928 = phi i64 [ %t1925, %fixfast644 ], [ %t1927, %fixslow645 ]
  %t1929 = load i64, ptr @"emit.internal:rd-scan-digits"
  call void @rt_check_callable(i64 %t1929)
  %t1930 = and i64 %t1929, -8
  %t1931 = inttoptr i64 %t1930 to ptr
  %t1932 = load i64, ptr %t1931
  %t1933 = inttoptr i64 %t1932 to ptr
  %t1934 = musttail call fastcc i64 %t1933(i64 %t1929, i64 3, i64 %a0, i64 %t1928, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1934
else643:
  ret i64 %a1
}

define fastcc i64 @"emit.internal:code:rd-flonum?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1938 = icmp eq i64 %argc, 1
  br i1 %t1938, label %argok648, label %arityerr647
arityerr647:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.131)
  unreachable
argok648:
  %t1939 = call i64 @rt_string_length(i64 %a0)
  %t1940 = or i64 0, %t1939
  %t1941 = and i64 %t1940, 7
  %t1942 = icmp eq i64 %t1941, 0
  br i1 %t1942, label %fixfast649, label %fixslow650
fixfast649:
  %t1943 = icmp slt i64 0, %t1939
  %t1944 = select i1 %t1943, i64 257, i64 1
  br label %fixmerge651
fixslow650:
  %t1945 = call i64 @rt_lt(i64 0, i64 %t1939)
  br label %fixmerge651
fixmerge651:
  %t1946 = phi i64 [ %t1944, %fixfast649 ], [ %t1945, %fixslow650 ]
  %t1947 = icmp ne i64 %t1946, 1
  br i1 %t1947, label %then652, label %else653
then652:
  %t1948 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t1949 = load i64, ptr @"emit.internal:rd-sign-char?"
  call void @rt_check_callable(i64 %t1949)
  %t1950 = and i64 %t1949, -8
  %t1951 = inttoptr i64 %t1950 to ptr
  %t1952 = load i64, ptr %t1951
  %t1953 = inttoptr i64 %t1952 to ptr
  %t1954 = call fastcc i64%t1953(i64 %t1949, i64 1, i64 %t1948, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1955 = icmp ne i64 %t1954, 1
  br i1 %t1955, label %then654, label %else655
then654:
  br label %merge656
else655:
  br label %merge656
merge656:
  %t1956 = phi i64 [ 8, %then654 ], [ 0, %else655 ]
  %t1957 = load i64, ptr @"emit.internal:rd-scan-digits"
  call void @rt_check_callable(i64 %t1957)
  %t1958 = and i64 %t1957, -8
  %t1959 = inttoptr i64 %t1958 to ptr
  %t1960 = load i64, ptr %t1959
  %t1961 = inttoptr i64 %t1960 to ptr
  %t1962 = call fastcc i64%t1961(i64 %t1957, i64 3, i64 %a0, i64 %t1956, i64 %t1939, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1963 = or i64 %t1962, %t1939
  %t1964 = and i64 %t1963, 7
  %t1965 = icmp eq i64 %t1964, 0
  br i1 %t1965, label %fixfast657, label %fixslow658
fixfast657:
  %t1966 = icmp slt i64 %t1962, %t1939
  %t1967 = select i1 %t1966, i64 257, i64 1
  br label %fixmerge659
fixslow658:
  %t1968 = call i64 @rt_lt(i64 %t1962, i64 %t1939)
  br label %fixmerge659
fixmerge659:
  %t1969 = phi i64 [ %t1967, %fixfast657 ], [ %t1968, %fixslow658 ]
  %t1970 = icmp ne i64 %t1969, 1
  br i1 %t1970, label %then660, label %else661
then660:
  %t1971 = call i64 @rt_string_ref(i64 %a0, i64 %t1962)
  %t1972 = load i64, ptr @"emit.internal:rd-dotchar?"
  call void @rt_check_callable(i64 %t1972)
  %t1973 = and i64 %t1972, -8
  %t1974 = inttoptr i64 %t1973 to ptr
  %t1975 = load i64, ptr %t1974
  %t1976 = inttoptr i64 %t1975 to ptr
  %t1977 = call fastcc i64%t1976(i64 %t1972, i64 1, i64 %t1971, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge662
else661:
  br label %merge662
merge662:
  %t1978 = phi i64 [ %t1977, %then660 ], [ 1, %else661 ]
  %t1979 = icmp ne i64 %t1978, 1
  br i1 %t1979, label %then663, label %else664
then663:
  %t1980 = or i64 %t1962, 8
  %t1981 = and i64 %t1980, 7
  %t1982 = icmp eq i64 %t1981, 0
  br i1 %t1982, label %fixfast666, label %fixslow667
fixfast666:
  %t1983 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t1962, i64 8)
  %t1984 = extractvalue {i64, i1} %t1983, 0
  %t1985 = extractvalue {i64, i1} %t1983, 1
  br i1 %t1985, label %fixslow667, label %fixmerge668
fixslow667:
  %t1986 = call i64 @rt_add(i64 %t1962, i64 8)
  br label %fixmerge668
fixmerge668:
  %t1987 = phi i64 [ %t1984, %fixfast666 ], [ %t1986, %fixslow667 ]
  br label %merge665
else664:
  br label %merge665
merge665:
  %t1988 = phi i64 [ %t1987, %fixmerge668 ], [ %t1962, %else664 ]
  %t1989 = or i64 %t1962, %t1988
  %t1990 = and i64 %t1989, 7
  %t1991 = icmp eq i64 %t1990, 0
  br i1 %t1991, label %fixfast669, label %fixslow670
fixfast669:
  %t1992 = icmp slt i64 %t1962, %t1988
  %t1993 = select i1 %t1992, i64 257, i64 1
  br label %fixmerge671
fixslow670:
  %t1994 = call i64 @rt_lt(i64 %t1962, i64 %t1988)
  br label %fixmerge671
fixmerge671:
  %t1995 = phi i64 [ %t1993, %fixfast669 ], [ %t1994, %fixslow670 ]
  %t1996 = load i64, ptr @"emit.internal:rd-scan-digits"
  call void @rt_check_callable(i64 %t1996)
  %t1997 = and i64 %t1996, -8
  %t1998 = inttoptr i64 %t1997 to ptr
  %t1999 = load i64, ptr %t1998
  %t2000 = inttoptr i64 %t1999 to ptr
  %t2001 = call fastcc i64%t2000(i64 %t1996, i64 3, i64 %a0, i64 %t1988, i64 %t1939, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2002 = or i64 %t1956, %t1962
  %t2003 = and i64 %t2002, 7
  %t2004 = icmp eq i64 %t2003, 0
  br i1 %t2004, label %fixfast672, label %fixslow673
fixfast672:
  %t2005 = icmp slt i64 %t1956, %t1962
  %t2006 = select i1 %t2005, i64 257, i64 1
  br label %fixmerge674
fixslow673:
  %t2007 = call i64 @rt_lt(i64 %t1956, i64 %t1962)
  br label %fixmerge674
fixmerge674:
  %t2008 = phi i64 [ %t2006, %fixfast672 ], [ %t2007, %fixslow673 ]
  %t2009 = icmp ne i64 %t2008, 1
  br i1 %t2009, label %then675, label %else676
then675:
  br label %merge677
else676:
  %t2010 = or i64 %t1988, %t2001
  %t2011 = and i64 %t2010, 7
  %t2012 = icmp eq i64 %t2011, 0
  br i1 %t2012, label %fixfast678, label %fixslow679
fixfast678:
  %t2013 = icmp slt i64 %t1988, %t2001
  %t2014 = select i1 %t2013, i64 257, i64 1
  br label %fixmerge680
fixslow679:
  %t2015 = call i64 @rt_lt(i64 %t1988, i64 %t2001)
  br label %fixmerge680
fixmerge680:
  %t2016 = phi i64 [ %t2014, %fixfast678 ], [ %t2015, %fixslow679 ]
  br label %merge677
merge677:
  %t2017 = phi i64 [ %t2008, %then675 ], [ %t2016, %fixmerge680 ]
  %t2018 = icmp ne i64 %t2017, 1
  br i1 %t2018, label %then681, label %else682
then681:
  %t2019 = or i64 %t2001, %t1939
  %t2020 = and i64 %t2019, 7
  %t2021 = icmp eq i64 %t2020, 0
  br i1 %t2021, label %fixfast683, label %fixslow684
fixfast683:
  %t2022 = icmp slt i64 %t2001, %t1939
  %t2023 = select i1 %t2022, i64 257, i64 1
  br label %fixmerge685
fixslow684:
  %t2024 = call i64 @rt_lt(i64 %t2001, i64 %t1939)
  br label %fixmerge685
fixmerge685:
  %t2025 = phi i64 [ %t2023, %fixfast683 ], [ %t2024, %fixslow684 ]
  %t2026 = icmp ne i64 %t2025, 1
  br i1 %t2026, label %then686, label %else687
then686:
  %t2027 = call i64 @rt_string_ref(i64 %a0, i64 %t2001)
  %t2028 = load i64, ptr @"emit.internal:rd-exp-char?"
  call void @rt_check_callable(i64 %t2028)
  %t2029 = and i64 %t2028, -8
  %t2030 = inttoptr i64 %t2029 to ptr
  %t2031 = load i64, ptr %t2030
  %t2032 = inttoptr i64 %t2031 to ptr
  %t2033 = call fastcc i64%t2032(i64 %t2028, i64 1, i64 %t2027, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge688
else687:
  br label %merge688
merge688:
  %t2034 = phi i64 [ %t2033, %then686 ], [ 1, %else687 ]
  %t2035 = icmp ne i64 %t2034, 1
  br i1 %t2035, label %then689, label %else690
then689:
  %t2036 = or i64 %t2001, 8
  %t2037 = and i64 %t2036, 7
  %t2038 = icmp eq i64 %t2037, 0
  br i1 %t2038, label %fixfast692, label %fixslow693
fixfast692:
  %t2039 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2001, i64 8)
  %t2040 = extractvalue {i64, i1} %t2039, 0
  %t2041 = extractvalue {i64, i1} %t2039, 1
  br i1 %t2041, label %fixslow693, label %fixmerge694
fixslow693:
  %t2042 = call i64 @rt_add(i64 %t2001, i64 8)
  br label %fixmerge694
fixmerge694:
  %t2043 = phi i64 [ %t2040, %fixfast692 ], [ %t2042, %fixslow693 ]
  %t2044 = or i64 %t2043, %t1939
  %t2045 = and i64 %t2044, 7
  %t2046 = icmp eq i64 %t2045, 0
  br i1 %t2046, label %fixfast695, label %fixslow696
fixfast695:
  %t2047 = icmp slt i64 %t2043, %t1939
  %t2048 = select i1 %t2047, i64 257, i64 1
  br label %fixmerge697
fixslow696:
  %t2049 = call i64 @rt_lt(i64 %t2043, i64 %t1939)
  br label %fixmerge697
fixmerge697:
  %t2050 = phi i64 [ %t2048, %fixfast695 ], [ %t2049, %fixslow696 ]
  %t2051 = icmp ne i64 %t2050, 1
  br i1 %t2051, label %then698, label %else699
then698:
  %t2052 = or i64 %t2001, 8
  %t2053 = and i64 %t2052, 7
  %t2054 = icmp eq i64 %t2053, 0
  br i1 %t2054, label %fixfast701, label %fixslow702
fixfast701:
  %t2055 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2001, i64 8)
  %t2056 = extractvalue {i64, i1} %t2055, 0
  %t2057 = extractvalue {i64, i1} %t2055, 1
  br i1 %t2057, label %fixslow702, label %fixmerge703
fixslow702:
  %t2058 = call i64 @rt_add(i64 %t2001, i64 8)
  br label %fixmerge703
fixmerge703:
  %t2059 = phi i64 [ %t2056, %fixfast701 ], [ %t2058, %fixslow702 ]
  %t2060 = call i64 @rt_string_ref(i64 %a0, i64 %t2059)
  %t2061 = load i64, ptr @"emit.internal:rd-sign-char?"
  call void @rt_check_callable(i64 %t2061)
  %t2062 = and i64 %t2061, -8
  %t2063 = inttoptr i64 %t2062 to ptr
  %t2064 = load i64, ptr %t2063
  %t2065 = inttoptr i64 %t2064 to ptr
  %t2066 = call fastcc i64%t2065(i64 %t2061, i64 1, i64 %t2060, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge700
else699:
  br label %merge700
merge700:
  %t2067 = phi i64 [ %t2066, %fixmerge703 ], [ 1, %else699 ]
  %t2068 = icmp ne i64 %t2067, 1
  br i1 %t2068, label %then704, label %else705
then704:
  %t2069 = or i64 %t2001, 16
  %t2070 = and i64 %t2069, 7
  %t2071 = icmp eq i64 %t2070, 0
  br i1 %t2071, label %fixfast707, label %fixslow708
fixfast707:
  %t2072 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2001, i64 16)
  %t2073 = extractvalue {i64, i1} %t2072, 0
  %t2074 = extractvalue {i64, i1} %t2072, 1
  br i1 %t2074, label %fixslow708, label %fixmerge709
fixslow708:
  %t2075 = call i64 @rt_add(i64 %t2001, i64 16)
  br label %fixmerge709
fixmerge709:
  %t2076 = phi i64 [ %t2073, %fixfast707 ], [ %t2075, %fixslow708 ]
  br label %merge706
else705:
  %t2077 = or i64 %t2001, 8
  %t2078 = and i64 %t2077, 7
  %t2079 = icmp eq i64 %t2078, 0
  br i1 %t2079, label %fixfast710, label %fixslow711
fixfast710:
  %t2080 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2001, i64 8)
  %t2081 = extractvalue {i64, i1} %t2080, 0
  %t2082 = extractvalue {i64, i1} %t2080, 1
  br i1 %t2082, label %fixslow711, label %fixmerge712
fixslow711:
  %t2083 = call i64 @rt_add(i64 %t2001, i64 8)
  br label %fixmerge712
fixmerge712:
  %t2084 = phi i64 [ %t2081, %fixfast710 ], [ %t2083, %fixslow711 ]
  br label %merge706
merge706:
  %t2085 = phi i64 [ %t2076, %fixmerge709 ], [ %t2084, %fixmerge712 ]
  %t2086 = load i64, ptr @"emit.internal:rd-scan-digits"
  call void @rt_check_callable(i64 %t2086)
  %t2087 = and i64 %t2086, -8
  %t2088 = inttoptr i64 %t2087 to ptr
  %t2089 = load i64, ptr %t2088
  %t2090 = inttoptr i64 %t2089 to ptr
  %t2091 = call fastcc i64%t2090(i64 %t2086, i64 3, i64 %a0, i64 %t2085, i64 %t1939, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2092 = or i64 %t2085, %t2091
  %t2093 = and i64 %t2092, 7
  %t2094 = icmp eq i64 %t2093, 0
  br i1 %t2094, label %fixfast713, label %fixslow714
fixfast713:
  %t2095 = icmp slt i64 %t2085, %t2091
  %t2096 = select i1 %t2095, i64 257, i64 1
  br label %fixmerge715
fixslow714:
  %t2097 = call i64 @rt_lt(i64 %t2085, i64 %t2091)
  br label %fixmerge715
fixmerge715:
  %t2098 = phi i64 [ %t2096, %fixfast713 ], [ %t2097, %fixslow714 ]
  %t2099 = icmp ne i64 %t2098, 1
  br i1 %t2099, label %then716, label %else717
then716:
  br label %merge718
else717:
  br label %merge718
merge718:
  %t2100 = phi i64 [ %t2091, %then716 ], [ -8, %else717 ]
  br label %merge691
else690:
  br label %merge691
merge691:
  %t2101 = phi i64 [ %t2100, %merge718 ], [ %t2001, %else690 ]
  %t2102 = or i64 -8, %t2101
  %t2103 = and i64 %t2102, 7
  %t2104 = icmp eq i64 %t2103, 0
  br i1 %t2104, label %fixfast719, label %fixslow720
fixfast719:
  %t2105 = icmp slt i64 -8, %t2101
  %t2106 = select i1 %t2105, i64 257, i64 1
  br label %fixmerge721
fixslow720:
  %t2107 = call i64 @rt_lt(i64 -8, i64 %t2101)
  br label %fixmerge721
fixmerge721:
  %t2108 = phi i64 [ %t2106, %fixfast719 ], [ %t2107, %fixslow720 ]
  %t2109 = icmp ne i64 %t2108, 1
  br i1 %t2109, label %then722, label %else723
then722:
  %t2110 = or i64 %t2101, %t1939
  %t2111 = and i64 %t2110, 7
  %t2112 = icmp eq i64 %t2111, 0
  br i1 %t2112, label %fixfast724, label %fixslow725
fixfast724:
  %t2113 = icmp eq i64 %t2101, %t1939
  %t2114 = select i1 %t2113, i64 257, i64 1
  br label %fixmerge726
fixslow725:
  %t2115 = call i64 @rt_num_eq(i64 %t2101, i64 %t1939)
  br label %fixmerge726
fixmerge726:
  %t2116 = phi i64 [ %t2114, %fixfast724 ], [ %t2115, %fixslow725 ]
  %t2117 = icmp ne i64 %t2116, 1
  br i1 %t2117, label %then727, label %else728
then727:
  %t2118 = icmp ne i64 %t1995, 1
  br i1 %t2118, label %then729, label %else730
then729:
  ret i64 %t1995
else730:
  %t2119 = or i64 %t2001, %t2101
  %t2120 = and i64 %t2119, 7
  %t2121 = icmp eq i64 %t2120, 0
  br i1 %t2121, label %fixfast731, label %fixslow732
fixfast731:
  %t2122 = icmp slt i64 %t2001, %t2101
  %t2123 = select i1 %t2122, i64 257, i64 1
  br label %fixmerge733
fixslow732:
  %t2124 = call i64 @rt_lt(i64 %t2001, i64 %t2101)
  br label %fixmerge733
fixmerge733:
  %t2125 = phi i64 [ %t2123, %fixfast731 ], [ %t2124, %fixslow732 ]
  ret i64 %t2125
else728:
  ret i64 1
else723:
  ret i64 1
else682:
  ret i64 1
else653:
  ret i64 1
}

define fastcc i64 @"emit.internal:code_853"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2129 = icmp eq i64 %argc, 1
  br i1 %t2129, label %argok735, label %arityerr734
arityerr734:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.133)
  unreachable
argok735:
  %t2130 = and i64 %self, -8
  %t2131 = inttoptr i64 %t2130 to ptr
  %t2132 = getelementptr i64, ptr %t2131, i64 1
  %t2133 = load i64, ptr %t2132
  %t2134 = or i64 %a0, %t2133
  %t2135 = and i64 %t2134, 7
  %t2136 = icmp eq i64 %t2135, 0
  br i1 %t2136, label %fixfast736, label %fixslow737
fixfast736:
  %t2137 = icmp slt i64 %a0, %t2133
  %t2138 = select i1 %t2137, i64 257, i64 1
  br label %fixmerge738
fixslow737:
  %t2139 = call i64 @rt_lt(i64 %a0, i64 %t2133)
  br label %fixmerge738
fixmerge738:
  %t2140 = phi i64 [ %t2138, %fixfast736 ], [ %t2139, %fixslow737 ]
  %t2141 = icmp ne i64 %t2140, 1
  br i1 %t2141, label %then739, label %else740
then739:
  %t2142 = and i64 %self, -8
  %t2143 = inttoptr i64 %t2142 to ptr
  %t2144 = getelementptr i64, ptr %t2143, i64 2
  %t2145 = load i64, ptr %t2144
  %t2146 = call i64 @rt_string_ref(i64 %t2145, i64 %a0)
  %t2147 = load i64, ptr @"emit.internal:rd-fold-char"
  call void @rt_check_callable(i64 %t2147)
  %t2148 = and i64 %t2147, -8
  %t2149 = inttoptr i64 %t2148 to ptr
  %t2150 = load i64, ptr %t2149
  %t2151 = inttoptr i64 %t2150 to ptr
  %t2152 = call fastcc i64%t2151(i64 %t2147, i64 1, i64 %t2146, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2153 = call i64 @rt_char_to_integer(i64 %t2152)
  %t2154 = and i64 %self, -8
  %t2155 = inttoptr i64 %t2154 to ptr
  %t2156 = getelementptr i64, ptr %t2155, i64 3
  %t2157 = load i64, ptr %t2156
  %t2158 = call i64 @rt_string_ref(i64 %t2157, i64 %a0)
  %t2159 = call i64 @rt_char_to_integer(i64 %t2158)
  %t2160 = or i64 %t2153, %t2159
  %t2161 = and i64 %t2160, 7
  %t2162 = icmp eq i64 %t2161, 0
  br i1 %t2162, label %fixfast741, label %fixslow742
fixfast741:
  %t2163 = icmp eq i64 %t2153, %t2159
  %t2164 = select i1 %t2163, i64 257, i64 1
  br label %fixmerge743
fixslow742:
  %t2165 = call i64 @rt_num_eq(i64 %t2153, i64 %t2159)
  br label %fixmerge743
fixmerge743:
  %t2166 = phi i64 [ %t2164, %fixfast741 ], [ %t2165, %fixslow742 ]
  %t2167 = icmp ne i64 %t2166, 1
  br i1 %t2167, label %then744, label %else745
then744:
  %t2168 = or i64 %a0, 8
  %t2169 = and i64 %t2168, 7
  %t2170 = icmp eq i64 %t2169, 0
  br i1 %t2170, label %fixfast746, label %fixslow747
fixfast746:
  %t2171 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t2172 = extractvalue {i64, i1} %t2171, 0
  %t2173 = extractvalue {i64, i1} %t2171, 1
  br i1 %t2173, label %fixslow747, label %fixmerge748
fixslow747:
  %t2174 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge748
fixmerge748:
  %t2175 = phi i64 [ %t2172, %fixfast746 ], [ %t2174, %fixslow747 ]
  %t2176 = musttail call fastcc i64 @"emit.internal:code_853"(i64 %self, i64 1, i64 %t2175, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2176
else745:
  ret i64 1
else740:
  ret i64 257
}

define fastcc i64 @"emit.internal:code:rd-ci=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2177 = icmp eq i64 %argc, 2
  br i1 %t2177, label %argok750, label %arityerr749
arityerr749:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.135)
  unreachable
argok750:
  %t2178 = call i64 @rt_string_length(i64 %a0)
  %t2179 = call i64 @rt_string_length(i64 %a1)
  %t2180 = or i64 %t2178, %t2179
  %t2181 = and i64 %t2180, 7
  %t2182 = icmp eq i64 %t2181, 0
  br i1 %t2182, label %fixfast751, label %fixslow752
fixfast751:
  %t2183 = icmp eq i64 %t2178, %t2179
  %t2184 = select i1 %t2183, i64 257, i64 1
  br label %fixmerge753
fixslow752:
  %t2185 = call i64 @rt_num_eq(i64 %t2178, i64 %t2179)
  br label %fixmerge753
fixmerge753:
  %t2186 = phi i64 [ %t2184, %fixfast751 ], [ %t2185, %fixslow752 ]
  %t2187 = icmp ne i64 %t2186, 1
  br i1 %t2187, label %then754, label %else755
then754:
  %t2188 = call ptr @rt_alloc_words(i64 5)
  %t2189 = ptrtoint ptr %t2188 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_853" to i64), ptr %t2188
  %t2190 = or i64 %t2189, 4
  %t2191 = getelementptr i64, ptr %t2188, i64 1
  store i64 %t2178, ptr %t2191
  %t2192 = getelementptr i64, ptr %t2188, i64 2
  store i64 %a0, ptr %t2192
  %t2193 = getelementptr i64, ptr %t2188, i64 3
  store i64 %a1, ptr %t2193
  %t2194 = getelementptr i64, ptr %t2188, i64 4
  store i64 %t2190, ptr %t2194
  %t2195 = musttail call fastcc i64 @"emit.internal:code_853"(i64 %t2190, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2195
else755:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-nonfinite"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2199 = icmp eq i64 %argc, 1
  br i1 %t2199, label %argok757, label %arityerr756
arityerr756:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.137)
  unreachable
argok757:
  %t2200 = call i64 @rt_make_string(ptr @.str.lit.138, i64 6)
  %t2201 = load i64, ptr @"emit.internal:rd-ci=?"
  call void @rt_check_callable(i64 %t2201)
  %t2202 = and i64 %t2201, -8
  %t2203 = inttoptr i64 %t2202 to ptr
  %t2204 = load i64, ptr %t2203
  %t2205 = inttoptr i64 %t2204 to ptr
  %t2206 = call fastcc i64%t2205(i64 %t2201, i64 2, i64 %a0, i64 %t2200, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2207 = icmp ne i64 %t2206, 1
  br i1 %t2207, label %then758, label %else759
then758:
  %t2208 = call i64 @rt_make_string(ptr @.str.lit.139, i64 3)
  %t2209 = call i64 @rt_string_to_flonum(i64 %t2208)
  ret i64 %t2209
else759:
  %t2210 = call i64 @rt_make_string(ptr @.str.lit.140, i64 6)
  %t2211 = load i64, ptr @"emit.internal:rd-ci=?"
  call void @rt_check_callable(i64 %t2211)
  %t2212 = and i64 %t2211, -8
  %t2213 = inttoptr i64 %t2212 to ptr
  %t2214 = load i64, ptr %t2213
  %t2215 = inttoptr i64 %t2214 to ptr
  %t2216 = call fastcc i64%t2215(i64 %t2211, i64 2, i64 %a0, i64 %t2210, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2217 = icmp ne i64 %t2216, 1
  br i1 %t2217, label %then760, label %else761
then760:
  %t2218 = call i64 @rt_make_string(ptr @.str.lit.141, i64 4)
  %t2219 = call i64 @rt_string_to_flonum(i64 %t2218)
  ret i64 %t2219
else761:
  %t2220 = call i64 @rt_make_string(ptr @.str.lit.142, i64 6)
  %t2221 = load i64, ptr @"emit.internal:rd-ci=?"
  call void @rt_check_callable(i64 %t2221)
  %t2222 = and i64 %t2221, -8
  %t2223 = inttoptr i64 %t2222 to ptr
  %t2224 = load i64, ptr %t2223
  %t2225 = inttoptr i64 %t2224 to ptr
  %t2226 = call fastcc i64%t2225(i64 %t2221, i64 2, i64 %a0, i64 %t2220, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2227 = icmp ne i64 %t2226, 1
  br i1 %t2227, label %then762, label %else763
then762:
  %t2228 = call i64 @rt_make_string(ptr @.str.lit.143, i64 3)
  %t2229 = call i64 @rt_string_to_flonum(i64 %t2228)
  ret i64 %t2229
else763:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-radix-letter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2233 = icmp eq i64 %argc, 1
  br i1 %t2233, label %argok765, label %arityerr764
arityerr764:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.145)
  unreachable
argok765:
  %t2234 = call i64 @rt_char_to_integer(i64 %a0)
  %t2235 = or i64 %t2234, 784
  %t2236 = and i64 %t2235, 7
  %t2237 = icmp eq i64 %t2236, 0
  br i1 %t2237, label %fixfast766, label %fixslow767
fixfast766:
  %t2238 = icmp eq i64 %t2234, 784
  %t2239 = select i1 %t2238, i64 257, i64 1
  br label %fixmerge768
fixslow767:
  %t2240 = call i64 @rt_num_eq(i64 %t2234, i64 784)
  br label %fixmerge768
fixmerge768:
  %t2241 = phi i64 [ %t2239, %fixfast766 ], [ %t2240, %fixslow767 ]
  %t2242 = icmp ne i64 %t2241, 1
  br i1 %t2242, label %then769, label %else770
then769:
  br label %merge771
else770:
  %t2243 = or i64 %t2234, 528
  %t2244 = and i64 %t2243, 7
  %t2245 = icmp eq i64 %t2244, 0
  br i1 %t2245, label %fixfast772, label %fixslow773
fixfast772:
  %t2246 = icmp eq i64 %t2234, 528
  %t2247 = select i1 %t2246, i64 257, i64 1
  br label %fixmerge774
fixslow773:
  %t2248 = call i64 @rt_num_eq(i64 %t2234, i64 528)
  br label %fixmerge774
fixmerge774:
  %t2249 = phi i64 [ %t2247, %fixfast772 ], [ %t2248, %fixslow773 ]
  br label %merge771
merge771:
  %t2250 = phi i64 [ %t2241, %then769 ], [ %t2249, %fixmerge774 ]
  %t2251 = icmp ne i64 %t2250, 1
  br i1 %t2251, label %then775, label %else776
then775:
  ret i64 16
else776:
  %t2252 = or i64 %t2234, 888
  %t2253 = and i64 %t2252, 7
  %t2254 = icmp eq i64 %t2253, 0
  br i1 %t2254, label %fixfast777, label %fixslow778
fixfast777:
  %t2255 = icmp eq i64 %t2234, 888
  %t2256 = select i1 %t2255, i64 257, i64 1
  br label %fixmerge779
fixslow778:
  %t2257 = call i64 @rt_num_eq(i64 %t2234, i64 888)
  br label %fixmerge779
fixmerge779:
  %t2258 = phi i64 [ %t2256, %fixfast777 ], [ %t2257, %fixslow778 ]
  %t2259 = icmp ne i64 %t2258, 1
  br i1 %t2259, label %then780, label %else781
then780:
  br label %merge782
else781:
  %t2260 = or i64 %t2234, 632
  %t2261 = and i64 %t2260, 7
  %t2262 = icmp eq i64 %t2261, 0
  br i1 %t2262, label %fixfast783, label %fixslow784
fixfast783:
  %t2263 = icmp eq i64 %t2234, 632
  %t2264 = select i1 %t2263, i64 257, i64 1
  br label %fixmerge785
fixslow784:
  %t2265 = call i64 @rt_num_eq(i64 %t2234, i64 632)
  br label %fixmerge785
fixmerge785:
  %t2266 = phi i64 [ %t2264, %fixfast783 ], [ %t2265, %fixslow784 ]
  br label %merge782
merge782:
  %t2267 = phi i64 [ %t2258, %then780 ], [ %t2266, %fixmerge785 ]
  %t2268 = icmp ne i64 %t2267, 1
  br i1 %t2268, label %then786, label %else787
then786:
  ret i64 64
else787:
  %t2269 = or i64 %t2234, 800
  %t2270 = and i64 %t2269, 7
  %t2271 = icmp eq i64 %t2270, 0
  br i1 %t2271, label %fixfast788, label %fixslow789
fixfast788:
  %t2272 = icmp eq i64 %t2234, 800
  %t2273 = select i1 %t2272, i64 257, i64 1
  br label %fixmerge790
fixslow789:
  %t2274 = call i64 @rt_num_eq(i64 %t2234, i64 800)
  br label %fixmerge790
fixmerge790:
  %t2275 = phi i64 [ %t2273, %fixfast788 ], [ %t2274, %fixslow789 ]
  %t2276 = icmp ne i64 %t2275, 1
  br i1 %t2276, label %then791, label %else792
then791:
  br label %merge793
else792:
  %t2277 = or i64 %t2234, 544
  %t2278 = and i64 %t2277, 7
  %t2279 = icmp eq i64 %t2278, 0
  br i1 %t2279, label %fixfast794, label %fixslow795
fixfast794:
  %t2280 = icmp eq i64 %t2234, 544
  %t2281 = select i1 %t2280, i64 257, i64 1
  br label %fixmerge796
fixslow795:
  %t2282 = call i64 @rt_num_eq(i64 %t2234, i64 544)
  br label %fixmerge796
fixmerge796:
  %t2283 = phi i64 [ %t2281, %fixfast794 ], [ %t2282, %fixslow795 ]
  br label %merge793
merge793:
  %t2284 = phi i64 [ %t2275, %then791 ], [ %t2283, %fixmerge796 ]
  %t2285 = icmp ne i64 %t2284, 1
  br i1 %t2285, label %then797, label %else798
then797:
  ret i64 80
else798:
  %t2286 = or i64 %t2234, 960
  %t2287 = and i64 %t2286, 7
  %t2288 = icmp eq i64 %t2287, 0
  br i1 %t2288, label %fixfast799, label %fixslow800
fixfast799:
  %t2289 = icmp eq i64 %t2234, 960
  %t2290 = select i1 %t2289, i64 257, i64 1
  br label %fixmerge801
fixslow800:
  %t2291 = call i64 @rt_num_eq(i64 %t2234, i64 960)
  br label %fixmerge801
fixmerge801:
  %t2292 = phi i64 [ %t2290, %fixfast799 ], [ %t2291, %fixslow800 ]
  %t2293 = icmp ne i64 %t2292, 1
  br i1 %t2293, label %then802, label %else803
then802:
  br label %merge804
else803:
  %t2294 = or i64 %t2234, 704
  %t2295 = and i64 %t2294, 7
  %t2296 = icmp eq i64 %t2295, 0
  br i1 %t2296, label %fixfast805, label %fixslow806
fixfast805:
  %t2297 = icmp eq i64 %t2234, 704
  %t2298 = select i1 %t2297, i64 257, i64 1
  br label %fixmerge807
fixslow806:
  %t2299 = call i64 @rt_num_eq(i64 %t2234, i64 704)
  br label %fixmerge807
fixmerge807:
  %t2300 = phi i64 [ %t2298, %fixfast805 ], [ %t2299, %fixslow806 ]
  br label %merge804
merge804:
  %t2301 = phi i64 [ %t2292, %then802 ], [ %t2300, %fixmerge807 ]
  %t2302 = icmp ne i64 %t2301, 1
  br i1 %t2302, label %then808, label %else809
then808:
  ret i64 128
else809:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-exactness-letter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2306 = icmp eq i64 %argc, 1
  br i1 %t2306, label %argok811, label %arityerr810
arityerr810:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.147)
  unreachable
argok811:
  %t2307 = call i64 @rt_char_to_integer(i64 %a0)
  %t2308 = or i64 %t2307, 808
  %t2309 = and i64 %t2308, 7
  %t2310 = icmp eq i64 %t2309, 0
  br i1 %t2310, label %fixfast812, label %fixslow813
fixfast812:
  %t2311 = icmp eq i64 %t2307, 808
  %t2312 = select i1 %t2311, i64 257, i64 1
  br label %fixmerge814
fixslow813:
  %t2313 = call i64 @rt_num_eq(i64 %t2307, i64 808)
  br label %fixmerge814
fixmerge814:
  %t2314 = phi i64 [ %t2312, %fixfast812 ], [ %t2313, %fixslow813 ]
  %t2315 = icmp ne i64 %t2314, 1
  br i1 %t2315, label %then815, label %else816
then815:
  br label %merge817
else816:
  %t2316 = or i64 %t2307, 552
  %t2317 = and i64 %t2316, 7
  %t2318 = icmp eq i64 %t2317, 0
  br i1 %t2318, label %fixfast818, label %fixslow819
fixfast818:
  %t2319 = icmp eq i64 %t2307, 552
  %t2320 = select i1 %t2319, i64 257, i64 1
  br label %fixmerge820
fixslow819:
  %t2321 = call i64 @rt_num_eq(i64 %t2307, i64 552)
  br label %fixmerge820
fixmerge820:
  %t2322 = phi i64 [ %t2320, %fixfast818 ], [ %t2321, %fixslow819 ]
  br label %merge817
merge817:
  %t2323 = phi i64 [ %t2314, %then815 ], [ %t2322, %fixmerge820 ]
  %t2324 = icmp ne i64 %t2323, 1
  br i1 %t2324, label %then821, label %else822
then821:
  ret i64 8
else822:
  %t2325 = or i64 %t2307, 840
  %t2326 = and i64 %t2325, 7
  %t2327 = icmp eq i64 %t2326, 0
  br i1 %t2327, label %fixfast823, label %fixslow824
fixfast823:
  %t2328 = icmp eq i64 %t2307, 840
  %t2329 = select i1 %t2328, i64 257, i64 1
  br label %fixmerge825
fixslow824:
  %t2330 = call i64 @rt_num_eq(i64 %t2307, i64 840)
  br label %fixmerge825
fixmerge825:
  %t2331 = phi i64 [ %t2329, %fixfast823 ], [ %t2330, %fixslow824 ]
  %t2332 = icmp ne i64 %t2331, 1
  br i1 %t2332, label %then826, label %else827
then826:
  br label %merge828
else827:
  %t2333 = or i64 %t2307, 584
  %t2334 = and i64 %t2333, 7
  %t2335 = icmp eq i64 %t2334, 0
  br i1 %t2335, label %fixfast829, label %fixslow830
fixfast829:
  %t2336 = icmp eq i64 %t2307, 584
  %t2337 = select i1 %t2336, i64 257, i64 1
  br label %fixmerge831
fixslow830:
  %t2338 = call i64 @rt_num_eq(i64 %t2307, i64 584)
  br label %fixmerge831
fixmerge831:
  %t2339 = phi i64 [ %t2337, %fixfast829 ], [ %t2338, %fixslow830 ]
  br label %merge828
merge828:
  %t2340 = phi i64 [ %t2331, %then826 ], [ %t2339, %fixmerge831 ]
  %t2341 = icmp ne i64 %t2340, 1
  br i1 %t2341, label %then832, label %else833
then832:
  ret i64 16
else833:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-scan-prefixes"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2345 = icmp eq i64 %argc, 5
  br i1 %t2345, label %argok835, label %arityerr834
arityerr834:
  call void @rt_arity_error(i64 5, i64 %argc, ptr @.proc.149)
  unreachable
argok835:
  %t2346 = or i64 %a2, %a1
  %t2347 = and i64 %t2346, 7
  %t2348 = icmp eq i64 %t2347, 0
  br i1 %t2348, label %fixfast836, label %fixslow837
fixfast836:
  %t2349 = icmp slt i64 %a2, %a1
  %t2350 = select i1 %t2349, i64 257, i64 1
  br label %fixmerge838
fixslow837:
  %t2351 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge838
fixmerge838:
  %t2352 = phi i64 [ %t2350, %fixfast836 ], [ %t2351, %fixslow837 ]
  %t2353 = icmp ne i64 %t2352, 1
  br i1 %t2353, label %then839, label %else840
then839:
  %t2354 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t2355 = call i64 @rt_char_to_integer(i64 %t2354)
  %t2356 = or i64 %t2355, 280
  %t2357 = and i64 %t2356, 7
  %t2358 = icmp eq i64 %t2357, 0
  br i1 %t2358, label %fixfast842, label %fixslow843
fixfast842:
  %t2359 = icmp eq i64 %t2355, 280
  %t2360 = select i1 %t2359, i64 257, i64 1
  br label %fixmerge844
fixslow843:
  %t2361 = call i64 @rt_num_eq(i64 %t2355, i64 280)
  br label %fixmerge844
fixmerge844:
  %t2362 = phi i64 [ %t2360, %fixfast842 ], [ %t2361, %fixslow843 ]
  br label %merge841
else840:
  br label %merge841
merge841:
  %t2363 = phi i64 [ %t2362, %fixmerge844 ], [ 1, %else840 ]
  %t2364 = icmp ne i64 %t2363, 1
  br i1 %t2364, label %then845, label %else846
then845:
  %t2365 = or i64 %a2, 8
  %t2366 = and i64 %t2365, 7
  %t2367 = icmp eq i64 %t2366, 0
  br i1 %t2367, label %fixfast847, label %fixslow848
fixfast847:
  %t2368 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2369 = extractvalue {i64, i1} %t2368, 0
  %t2370 = extractvalue {i64, i1} %t2368, 1
  br i1 %t2370, label %fixslow848, label %fixmerge849
fixslow848:
  %t2371 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge849
fixmerge849:
  %t2372 = phi i64 [ %t2369, %fixfast847 ], [ %t2371, %fixslow848 ]
  %t2373 = or i64 %t2372, %a1
  %t2374 = and i64 %t2373, 7
  %t2375 = icmp eq i64 %t2374, 0
  br i1 %t2375, label %fixfast850, label %fixslow851
fixfast850:
  %t2376 = icmp slt i64 %t2372, %a1
  %t2377 = select i1 %t2376, i64 257, i64 1
  br label %fixmerge852
fixslow851:
  %t2378 = call i64 @rt_lt(i64 %t2372, i64 %a1)
  br label %fixmerge852
fixmerge852:
  %t2379 = phi i64 [ %t2377, %fixfast850 ], [ %t2378, %fixslow851 ]
  %t2380 = icmp ne i64 %t2379, 1
  br i1 %t2380, label %then853, label %else854
then853:
  %t2381 = or i64 %a2, 8
  %t2382 = and i64 %t2381, 7
  %t2383 = icmp eq i64 %t2382, 0
  br i1 %t2383, label %fixfast855, label %fixslow856
fixfast855:
  %t2384 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2385 = extractvalue {i64, i1} %t2384, 0
  %t2386 = extractvalue {i64, i1} %t2384, 1
  br i1 %t2386, label %fixslow856, label %fixmerge857
fixslow856:
  %t2387 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge857
fixmerge857:
  %t2388 = phi i64 [ %t2385, %fixfast855 ], [ %t2387, %fixslow856 ]
  %t2389 = call i64 @rt_string_ref(i64 %a0, i64 %t2388)
  %t2390 = load i64, ptr @"emit.internal:rd-radix-letter"
  call void @rt_check_callable(i64 %t2390)
  %t2391 = and i64 %t2390, -8
  %t2392 = inttoptr i64 %t2391 to ptr
  %t2393 = load i64, ptr %t2392
  %t2394 = inttoptr i64 %t2393 to ptr
  %t2395 = call fastcc i64%t2394(i64 %t2390, i64 1, i64 %t2389, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2396 = icmp ne i64 %t2395, 1
  br i1 %t2396, label %then858, label %else859
then858:
  %t2397 = icmp ne i64 %a3, 1
  br i1 %t2397, label %then860, label %else861
then860:
  ret i64 1
else861:
  %t2398 = or i64 %a2, 16
  %t2399 = and i64 %t2398, 7
  %t2400 = icmp eq i64 %t2399, 0
  br i1 %t2400, label %fixfast862, label %fixslow863
fixfast862:
  %t2401 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t2402 = extractvalue {i64, i1} %t2401, 0
  %t2403 = extractvalue {i64, i1} %t2401, 1
  br i1 %t2403, label %fixslow863, label %fixmerge864
fixslow863:
  %t2404 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge864
fixmerge864:
  %t2405 = phi i64 [ %t2402, %fixfast862 ], [ %t2404, %fixslow863 ]
  %t2406 = load i64, ptr @"emit.internal:rd-scan-prefixes"
  call void @rt_check_callable(i64 %t2406)
  %t2407 = and i64 %t2406, -8
  %t2408 = inttoptr i64 %t2407 to ptr
  %t2409 = load i64, ptr %t2408
  %t2410 = inttoptr i64 %t2409 to ptr
  %t2411 = musttail call fastcc i64 %t2410(i64 %t2406, i64 5, i64 %a0, i64 %a1, i64 %t2405, i64 %t2395, i64 %a4, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2411
else859:
  %t2412 = or i64 %a2, 8
  %t2413 = and i64 %t2412, 7
  %t2414 = icmp eq i64 %t2413, 0
  br i1 %t2414, label %fixfast865, label %fixslow866
fixfast865:
  %t2415 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2416 = extractvalue {i64, i1} %t2415, 0
  %t2417 = extractvalue {i64, i1} %t2415, 1
  br i1 %t2417, label %fixslow866, label %fixmerge867
fixslow866:
  %t2418 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge867
fixmerge867:
  %t2419 = phi i64 [ %t2416, %fixfast865 ], [ %t2418, %fixslow866 ]
  %t2420 = call i64 @rt_string_ref(i64 %a0, i64 %t2419)
  %t2421 = load i64, ptr @"emit.internal:rd-exactness-letter"
  call void @rt_check_callable(i64 %t2421)
  %t2422 = and i64 %t2421, -8
  %t2423 = inttoptr i64 %t2422 to ptr
  %t2424 = load i64, ptr %t2423
  %t2425 = inttoptr i64 %t2424 to ptr
  %t2426 = call fastcc i64%t2425(i64 %t2421, i64 1, i64 %t2420, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2427 = icmp ne i64 %t2426, 1
  br i1 %t2427, label %then868, label %else869
then868:
  %t2428 = icmp ne i64 %a4, 1
  br i1 %t2428, label %then870, label %else871
then870:
  ret i64 1
else871:
  %t2429 = or i64 %a2, 16
  %t2430 = and i64 %t2429, 7
  %t2431 = icmp eq i64 %t2430, 0
  br i1 %t2431, label %fixfast872, label %fixslow873
fixfast872:
  %t2432 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t2433 = extractvalue {i64, i1} %t2432, 0
  %t2434 = extractvalue {i64, i1} %t2432, 1
  br i1 %t2434, label %fixslow873, label %fixmerge874
fixslow873:
  %t2435 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge874
fixmerge874:
  %t2436 = phi i64 [ %t2433, %fixfast872 ], [ %t2435, %fixslow873 ]
  %t2437 = load i64, ptr @"emit.internal:rd-scan-prefixes"
  call void @rt_check_callable(i64 %t2437)
  %t2438 = and i64 %t2437, -8
  %t2439 = inttoptr i64 %t2438 to ptr
  %t2440 = load i64, ptr %t2439
  %t2441 = inttoptr i64 %t2440 to ptr
  %t2442 = musttail call fastcc i64 %t2441(i64 %t2437, i64 5, i64 %a0, i64 %a1, i64 %t2436, i64 %a3, i64 %t2426, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2442
else869:
  ret i64 1
else854:
  ret i64 1
else846:
  %t2443 = call i64 @rt_cons(i64 %a4, i64 %a2)
  %t2444 = call i64 @rt_cons(i64 %a3, i64 %t2443)
  ret i64 %t2444
}

define fastcc i64 @"emit.internal:code:rd-radix-scan"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2448 = icmp eq i64 %argc, 4
  br i1 %t2448, label %argok876, label %arityerr875
arityerr875:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.151)
  unreachable
argok876:
  %t2449 = or i64 %a2, %a1
  %t2450 = and i64 %t2449, 7
  %t2451 = icmp eq i64 %t2450, 0
  br i1 %t2451, label %fixfast877, label %fixslow878
fixfast877:
  %t2452 = icmp slt i64 %a2, %a1
  %t2453 = select i1 %t2452, i64 257, i64 1
  br label %fixmerge879
fixslow878:
  %t2454 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge879
fixmerge879:
  %t2455 = phi i64 [ %t2453, %fixfast877 ], [ %t2454, %fixslow878 ]
  %t2456 = icmp ne i64 %t2455, 1
  br i1 %t2456, label %then880, label %else881
then880:
  %t2457 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t2458 = load i64, ptr @"emit.internal:%digit-in-radix"
  call void @rt_check_callable(i64 %t2458)
  %t2459 = and i64 %t2458, -8
  %t2460 = inttoptr i64 %t2459 to ptr
  %t2461 = load i64, ptr %t2460
  %t2462 = inttoptr i64 %t2461 to ptr
  %t2463 = call fastcc i64%t2462(i64 %t2458, i64 2, i64 %t2457, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge882
else881:
  br label %merge882
merge882:
  %t2464 = phi i64 [ %t2463, %then880 ], [ 1, %else881 ]
  %t2465 = icmp ne i64 %t2464, 1
  br i1 %t2465, label %then883, label %else884
then883:
  %t2466 = or i64 %a2, 8
  %t2467 = and i64 %t2466, 7
  %t2468 = icmp eq i64 %t2467, 0
  br i1 %t2468, label %fixfast885, label %fixslow886
fixfast885:
  %t2469 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2470 = extractvalue {i64, i1} %t2469, 0
  %t2471 = extractvalue {i64, i1} %t2469, 1
  br i1 %t2471, label %fixslow886, label %fixmerge887
fixslow886:
  %t2472 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge887
fixmerge887:
  %t2473 = phi i64 [ %t2470, %fixfast885 ], [ %t2472, %fixslow886 ]
  %t2474 = load i64, ptr @"emit.internal:rd-radix-scan"
  call void @rt_check_callable(i64 %t2474)
  %t2475 = and i64 %t2474, -8
  %t2476 = inttoptr i64 %t2475 to ptr
  %t2477 = load i64, ptr %t2476
  %t2478 = inttoptr i64 %t2477 to ptr
  %t2479 = musttail call fastcc i64 %t2478(i64 %t2474, i64 4, i64 %a0, i64 %a1, i64 %t2473, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2479
else884:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-rational-body?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2483 = icmp eq i64 %argc, 4
  br i1 %t2483, label %argok889, label %arityerr888
arityerr888:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.153)
  unreachable
argok889:
  %t2484 = or i64 %a2, %a1
  %t2485 = and i64 %t2484, 7
  %t2486 = icmp eq i64 %t2485, 0
  br i1 %t2486, label %fixfast890, label %fixslow891
fixfast890:
  %t2487 = icmp slt i64 %a2, %a1
  %t2488 = select i1 %t2487, i64 257, i64 1
  br label %fixmerge892
fixslow891:
  %t2489 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge892
fixmerge892:
  %t2490 = phi i64 [ %t2488, %fixfast890 ], [ %t2489, %fixslow891 ]
  %t2491 = icmp ne i64 %t2490, 1
  br i1 %t2491, label %then893, label %else894
then893:
  %t2492 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t2493 = load i64, ptr @"emit.internal:rd-sign-char?"
  call void @rt_check_callable(i64 %t2493)
  %t2494 = and i64 %t2493, -8
  %t2495 = inttoptr i64 %t2494 to ptr
  %t2496 = load i64, ptr %t2495
  %t2497 = inttoptr i64 %t2496 to ptr
  %t2498 = call fastcc i64%t2497(i64 %t2493, i64 1, i64 %t2492, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge895
else894:
  br label %merge895
merge895:
  %t2499 = phi i64 [ %t2498, %then893 ], [ 1, %else894 ]
  %t2500 = icmp ne i64 %t2499, 1
  br i1 %t2500, label %then896, label %else897
then896:
  %t2501 = or i64 %a2, 8
  %t2502 = and i64 %t2501, 7
  %t2503 = icmp eq i64 %t2502, 0
  br i1 %t2503, label %fixfast899, label %fixslow900
fixfast899:
  %t2504 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2505 = extractvalue {i64, i1} %t2504, 0
  %t2506 = extractvalue {i64, i1} %t2504, 1
  br i1 %t2506, label %fixslow900, label %fixmerge901
fixslow900:
  %t2507 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge901
fixmerge901:
  %t2508 = phi i64 [ %t2505, %fixfast899 ], [ %t2507, %fixslow900 ]
  br label %merge898
else897:
  br label %merge898
merge898:
  %t2509 = phi i64 [ %t2508, %fixmerge901 ], [ %a2, %else897 ]
  %t2510 = load i64, ptr @"emit.internal:rd-radix-scan"
  call void @rt_check_callable(i64 %t2510)
  %t2511 = and i64 %t2510, -8
  %t2512 = inttoptr i64 %t2511 to ptr
  %t2513 = load i64, ptr %t2512
  %t2514 = inttoptr i64 %t2513 to ptr
  %t2515 = call fastcc i64%t2514(i64 %t2510, i64 4, i64 %a0, i64 %a1, i64 %t2509, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2516 = or i64 %t2509, %t2515
  %t2517 = and i64 %t2516, 7
  %t2518 = icmp eq i64 %t2517, 0
  br i1 %t2518, label %fixfast902, label %fixslow903
fixfast902:
  %t2519 = icmp slt i64 %t2509, %t2515
  %t2520 = select i1 %t2519, i64 257, i64 1
  br label %fixmerge904
fixslow903:
  %t2521 = call i64 @rt_lt(i64 %t2509, i64 %t2515)
  br label %fixmerge904
fixmerge904:
  %t2522 = phi i64 [ %t2520, %fixfast902 ], [ %t2521, %fixslow903 ]
  %t2523 = icmp ne i64 %t2522, 1
  br i1 %t2523, label %then905, label %else906
then905:
  %t2524 = or i64 %t2515, %a1
  %t2525 = and i64 %t2524, 7
  %t2526 = icmp eq i64 %t2525, 0
  br i1 %t2526, label %fixfast907, label %fixslow908
fixfast907:
  %t2527 = icmp slt i64 %t2515, %a1
  %t2528 = select i1 %t2527, i64 257, i64 1
  br label %fixmerge909
fixslow908:
  %t2529 = call i64 @rt_lt(i64 %t2515, i64 %a1)
  br label %fixmerge909
fixmerge909:
  %t2530 = phi i64 [ %t2528, %fixfast907 ], [ %t2529, %fixslow908 ]
  %t2531 = icmp ne i64 %t2530, 1
  br i1 %t2531, label %then910, label %else911
then910:
  %t2532 = call i64 @rt_string_ref(i64 %a0, i64 %t2515)
  %t2533 = call i64 @rt_char_to_integer(i64 %t2532)
  %t2534 = or i64 %t2533, 376
  %t2535 = and i64 %t2534, 7
  %t2536 = icmp eq i64 %t2535, 0
  br i1 %t2536, label %fixfast912, label %fixslow913
fixfast912:
  %t2537 = icmp eq i64 %t2533, 376
  %t2538 = select i1 %t2537, i64 257, i64 1
  br label %fixmerge914
fixslow913:
  %t2539 = call i64 @rt_num_eq(i64 %t2533, i64 376)
  br label %fixmerge914
fixmerge914:
  %t2540 = phi i64 [ %t2538, %fixfast912 ], [ %t2539, %fixslow913 ]
  %t2541 = icmp ne i64 %t2540, 1
  br i1 %t2541, label %then915, label %else916
then915:
  %t2542 = or i64 %t2515, 8
  %t2543 = and i64 %t2542, 7
  %t2544 = icmp eq i64 %t2543, 0
  br i1 %t2544, label %fixfast917, label %fixslow918
fixfast917:
  %t2545 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2515, i64 8)
  %t2546 = extractvalue {i64, i1} %t2545, 0
  %t2547 = extractvalue {i64, i1} %t2545, 1
  br i1 %t2547, label %fixslow918, label %fixmerge919
fixslow918:
  %t2548 = call i64 @rt_add(i64 %t2515, i64 8)
  br label %fixmerge919
fixmerge919:
  %t2549 = phi i64 [ %t2546, %fixfast917 ], [ %t2548, %fixslow918 ]
  %t2550 = load i64, ptr @"emit.internal:rd-radix-scan"
  call void @rt_check_callable(i64 %t2550)
  %t2551 = and i64 %t2550, -8
  %t2552 = inttoptr i64 %t2551 to ptr
  %t2553 = load i64, ptr %t2552
  %t2554 = inttoptr i64 %t2553 to ptr
  %t2555 = call fastcc i64%t2554(i64 %t2550, i64 4, i64 %a0, i64 %a1, i64 %t2549, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2556 = or i64 %t2515, 8
  %t2557 = and i64 %t2556, 7
  %t2558 = icmp eq i64 %t2557, 0
  br i1 %t2558, label %fixfast920, label %fixslow921
fixfast920:
  %t2559 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2515, i64 8)
  %t2560 = extractvalue {i64, i1} %t2559, 0
  %t2561 = extractvalue {i64, i1} %t2559, 1
  br i1 %t2561, label %fixslow921, label %fixmerge922
fixslow921:
  %t2562 = call i64 @rt_add(i64 %t2515, i64 8)
  br label %fixmerge922
fixmerge922:
  %t2563 = phi i64 [ %t2560, %fixfast920 ], [ %t2562, %fixslow921 ]
  %t2564 = or i64 %t2563, %t2555
  %t2565 = and i64 %t2564, 7
  %t2566 = icmp eq i64 %t2565, 0
  br i1 %t2566, label %fixfast923, label %fixslow924
fixfast923:
  %t2567 = icmp slt i64 %t2563, %t2555
  %t2568 = select i1 %t2567, i64 257, i64 1
  br label %fixmerge925
fixslow924:
  %t2569 = call i64 @rt_lt(i64 %t2563, i64 %t2555)
  br label %fixmerge925
fixmerge925:
  %t2570 = phi i64 [ %t2568, %fixfast923 ], [ %t2569, %fixslow924 ]
  %t2571 = icmp ne i64 %t2570, 1
  br i1 %t2571, label %then926, label %else927
then926:
  %t2572 = or i64 %t2555, %a1
  %t2573 = and i64 %t2572, 7
  %t2574 = icmp eq i64 %t2573, 0
  br i1 %t2574, label %fixfast928, label %fixslow929
fixfast928:
  %t2575 = icmp eq i64 %t2555, %a1
  %t2576 = select i1 %t2575, i64 257, i64 1
  br label %fixmerge930
fixslow929:
  %t2577 = call i64 @rt_num_eq(i64 %t2555, i64 %a1)
  br label %fixmerge930
fixmerge930:
  %t2578 = phi i64 [ %t2576, %fixfast928 ], [ %t2577, %fixslow929 ]
  ret i64 %t2578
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
  %t2582 = icmp eq i64 %argc, 2
  br i1 %t2582, label %argok932, label %arityerr931
arityerr931:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.155)
  unreachable
argok932:
  %t2583 = call i64 @rt_not(i64 %a1)
  %t2584 = icmp ne i64 %t2583, 1
  br i1 %t2584, label %then933, label %else934
then933:
  ret i64 %a0
else934:
  %t2585 = or i64 %a1, 16
  %t2586 = and i64 %t2585, 7
  %t2587 = icmp eq i64 %t2586, 0
  br i1 %t2587, label %fixfast935, label %fixslow936
fixfast935:
  %t2588 = icmp eq i64 %a1, 16
  %t2589 = select i1 %t2588, i64 257, i64 1
  br label %fixmerge937
fixslow936:
  %t2590 = call i64 @rt_num_eq(i64 %a1, i64 16)
  br label %fixmerge937
fixmerge937:
  %t2591 = phi i64 [ %t2589, %fixfast935 ], [ %t2590, %fixslow936 ]
  %t2592 = icmp ne i64 %t2591, 1
  br i1 %t2592, label %then938, label %else939
then938:
  %t2593 = call i64 @rt_exact_to_inexact(i64 %a0)
  ret i64 %t2593
else939:
  %t2594 = call i64 @rt_exact_p(i64 %a0)
  %t2595 = icmp ne i64 %t2594, 1
  br i1 %t2595, label %then940, label %else941
then940:
  ret i64 %a0
else941:
  %t2596 = call i64 @rt_flo_truncate(i64 %a0)
  %t2597 = or i64 %a0, %t2596
  %t2598 = and i64 %t2597, 7
  %t2599 = icmp eq i64 %t2598, 0
  br i1 %t2599, label %fixfast942, label %fixslow943
fixfast942:
  %t2600 = icmp eq i64 %a0, %t2596
  %t2601 = select i1 %t2600, i64 257, i64 1
  br label %fixmerge944
fixslow943:
  %t2602 = call i64 @rt_num_eq(i64 %a0, i64 %t2596)
  br label %fixmerge944
fixmerge944:
  %t2603 = phi i64 [ %t2601, %fixfast942 ], [ %t2602, %fixslow943 ]
  %t2604 = icmp ne i64 %t2603, 1
  br i1 %t2604, label %then945, label %else946
then945:
  %t2605 = call i64 @rt_inexact_to_exact(i64 %a0)
  ret i64 %t2605
else946:
  %t2606 = load i64, ptr @.sym.slot.157
  %t2607 = icmp eq i64 %t2606, 0
  br i1 %t2607, label %intern947, label %interned948
intern947:
  %t2608 = call i64 @rt_intern(ptr @.str.sym.156)
  store i64 %t2608, ptr @.sym.slot.157
  br label %interned948
interned948:
  %t2609 = phi i64 [ %t2606, %else946 ], [ %t2608, %intern947 ]
  ret i64 %t2609
}

define fastcc i64 @"emit.internal:code:rd-body-number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2613 = icmp eq i64 %argc, 3
  br i1 %t2613, label %argok950, label %arityerr949
arityerr949:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.159)
  unreachable
argok950:
  %t2614 = or i64 %a1, 80
  %t2615 = and i64 %t2614, 7
  %t2616 = icmp eq i64 %t2615, 0
  br i1 %t2616, label %fixfast951, label %fixslow952
fixfast951:
  %t2617 = icmp eq i64 %a1, 80
  %t2618 = select i1 %t2617, i64 257, i64 1
  br label %fixmerge953
fixslow952:
  %t2619 = call i64 @rt_num_eq(i64 %a1, i64 80)
  br label %fixmerge953
fixmerge953:
  %t2620 = phi i64 [ %t2618, %fixfast951 ], [ %t2619, %fixslow952 ]
  %t2621 = icmp ne i64 %t2620, 1
  br i1 %t2621, label %then954, label %else955
then954:
  %t2622 = load i64, ptr @"emit.internal:rd-numeric?"
  call void @rt_check_callable(i64 %t2622)
  %t2623 = and i64 %t2622, -8
  %t2624 = inttoptr i64 %t2623 to ptr
  %t2625 = load i64, ptr %t2624
  %t2626 = inttoptr i64 %t2625 to ptr
  %t2627 = call fastcc i64%t2626(i64 %t2622, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2628 = icmp ne i64 %t2627, 1
  br i1 %t2628, label %then956, label %else957
then956:
  %t2629 = load i64, ptr @"emit.internal:rd-parse-int"
  call void @rt_check_callable(i64 %t2629)
  %t2630 = and i64 %t2629, -8
  %t2631 = inttoptr i64 %t2630 to ptr
  %t2632 = load i64, ptr %t2631
  %t2633 = inttoptr i64 %t2632 to ptr
  %t2634 = call fastcc i64%t2633(i64 %t2629, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2635 = load i64, ptr @"emit.internal:rd-exactness-apply"
  call void @rt_check_callable(i64 %t2635)
  %t2636 = and i64 %t2635, -8
  %t2637 = inttoptr i64 %t2636 to ptr
  %t2638 = load i64, ptr %t2637
  %t2639 = inttoptr i64 %t2638 to ptr
  %t2640 = musttail call fastcc i64 %t2639(i64 %t2635, i64 2, i64 %t2634, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2640
else957:
  %t2641 = load i64, ptr @"emit.internal:rd-flonum?"
  call void @rt_check_callable(i64 %t2641)
  %t2642 = and i64 %t2641, -8
  %t2643 = inttoptr i64 %t2642 to ptr
  %t2644 = load i64, ptr %t2643
  %t2645 = inttoptr i64 %t2644 to ptr
  %t2646 = call fastcc i64%t2645(i64 %t2641, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2647 = icmp ne i64 %t2646, 1
  br i1 %t2647, label %then958, label %else959
then958:
  %t2648 = call i64 @rt_string_to_flonum(i64 %a0)
  %t2649 = load i64, ptr @"emit.internal:rd-exactness-apply"
  call void @rt_check_callable(i64 %t2649)
  %t2650 = and i64 %t2649, -8
  %t2651 = inttoptr i64 %t2650 to ptr
  %t2652 = load i64, ptr %t2651
  %t2653 = inttoptr i64 %t2652 to ptr
  %t2654 = musttail call fastcc i64 %t2653(i64 %t2649, i64 2, i64 %t2648, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2654
else959:
  %t2655 = load i64, ptr @"emit.internal:rd-nonfinite"
  call void @rt_check_callable(i64 %t2655)
  %t2656 = and i64 %t2655, -8
  %t2657 = inttoptr i64 %t2656 to ptr
  %t2658 = load i64, ptr %t2657
  %t2659 = inttoptr i64 %t2658 to ptr
  %t2660 = call fastcc i64%t2659(i64 %t2655, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2661 = call i64 @rt_not(i64 %t2660)
  %t2662 = icmp ne i64 %t2661, 1
  br i1 %t2662, label %then960, label %else961
then960:
  %t2663 = load i64, ptr @.sym.slot.161
  %t2664 = icmp eq i64 %t2663, 0
  br i1 %t2664, label %intern962, label %interned963
intern962:
  %t2665 = call i64 @rt_intern(ptr @.str.sym.160)
  store i64 %t2665, ptr @.sym.slot.161
  br label %interned963
interned963:
  %t2666 = phi i64 [ %t2663, %then960 ], [ %t2665, %intern962 ]
  ret i64 %t2666
else961:
  %t2667 = icmp ne i64 %a2, 1
  br i1 %t2667, label %then964, label %else965
then964:
  %t2668 = or i64 %a2, 8
  %t2669 = and i64 %t2668, 7
  %t2670 = icmp eq i64 %t2669, 0
  br i1 %t2670, label %fixfast967, label %fixslow968
fixfast967:
  %t2671 = icmp eq i64 %a2, 8
  %t2672 = select i1 %t2671, i64 257, i64 1
  br label %fixmerge969
fixslow968:
  %t2673 = call i64 @rt_num_eq(i64 %a2, i64 8)
  br label %fixmerge969
fixmerge969:
  %t2674 = phi i64 [ %t2672, %fixfast967 ], [ %t2673, %fixslow968 ]
  br label %merge966
else965:
  br label %merge966
merge966:
  %t2675 = phi i64 [ %t2674, %fixmerge969 ], [ 1, %else965 ]
  %t2676 = icmp ne i64 %t2675, 1
  br i1 %t2676, label %then970, label %else971
then970:
  %t2677 = load i64, ptr @.sym.slot.163
  %t2678 = icmp eq i64 %t2677, 0
  br i1 %t2678, label %intern972, label %interned973
intern972:
  %t2679 = call i64 @rt_intern(ptr @.str.sym.162)
  store i64 %t2679, ptr @.sym.slot.163
  br label %interned973
interned973:
  %t2680 = phi i64 [ %t2677, %then970 ], [ %t2679, %intern972 ]
  ret i64 %t2680
else971:
  %t2681 = load i64, ptr @"emit.internal:rd-exactness-apply"
  call void @rt_check_callable(i64 %t2681)
  %t2682 = and i64 %t2681, -8
  %t2683 = inttoptr i64 %t2682 to ptr
  %t2684 = load i64, ptr %t2683
  %t2685 = inttoptr i64 %t2684 to ptr
  %t2686 = musttail call fastcc i64 %t2685(i64 %t2681, i64 2, i64 %t2660, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2686
else955:
  %t2687 = load i64, ptr @"emit.internal:%string->int"
  call void @rt_check_callable(i64 %t2687)
  %t2688 = and i64 %t2687, -8
  %t2689 = inttoptr i64 %t2688 to ptr
  %t2690 = load i64, ptr %t2689
  %t2691 = inttoptr i64 %t2690 to ptr
  %t2692 = call fastcc i64%t2691(i64 %t2687, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2693 = icmp ne i64 %t2692, 1
  br i1 %t2693, label %then974, label %else975
then974:
  %t2694 = load i64, ptr @"emit.internal:rd-exactness-apply"
  call void @rt_check_callable(i64 %t2694)
  %t2695 = and i64 %t2694, -8
  %t2696 = inttoptr i64 %t2695 to ptr
  %t2697 = load i64, ptr %t2696
  %t2698 = inttoptr i64 %t2697 to ptr
  %t2699 = musttail call fastcc i64 %t2698(i64 %t2694, i64 2, i64 %t2692, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2699
else975:
  %t2700 = load i64, ptr @.sym.slot.161
  %t2701 = icmp eq i64 %t2700, 0
  br i1 %t2701, label %intern976, label %interned977
intern976:
  %t2702 = call i64 @rt_intern(ptr @.str.sym.160)
  store i64 %t2702, ptr @.sym.slot.161
  br label %interned977
interned977:
  %t2703 = phi i64 [ %t2700, %else975 ], [ %t2702, %intern976 ]
  ret i64 %t2703
}

define fastcc i64 @"emit.internal:code:rd-number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2707 = icmp eq i64 %argc, 2
  br i1 %t2707, label %argok979, label %arityerr978
arityerr978:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.165)
  unreachable
argok979:
  %t2708 = call i64 @rt_string_length(i64 %a0)
  %t2709 = or i64 0, %t2708
  %t2710 = and i64 %t2709, 7
  %t2711 = icmp eq i64 %t2710, 0
  br i1 %t2711, label %fixfast980, label %fixslow981
fixfast980:
  %t2712 = icmp slt i64 0, %t2708
  %t2713 = select i1 %t2712, i64 257, i64 1
  br label %fixmerge982
fixslow981:
  %t2714 = call i64 @rt_lt(i64 0, i64 %t2708)
  br label %fixmerge982
fixmerge982:
  %t2715 = phi i64 [ %t2713, %fixfast980 ], [ %t2714, %fixslow981 ]
  %t2716 = icmp ne i64 %t2715, 1
  br i1 %t2716, label %then983, label %else984
then983:
  %t2717 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t2718 = call i64 @rt_char_to_integer(i64 %t2717)
  %t2719 = or i64 %t2718, 280
  %t2720 = and i64 %t2719, 7
  %t2721 = icmp eq i64 %t2720, 0
  br i1 %t2721, label %fixfast986, label %fixslow987
fixfast986:
  %t2722 = icmp eq i64 %t2718, 280
  %t2723 = select i1 %t2722, i64 257, i64 1
  br label %fixmerge988
fixslow987:
  %t2724 = call i64 @rt_num_eq(i64 %t2718, i64 280)
  br label %fixmerge988
fixmerge988:
  %t2725 = phi i64 [ %t2723, %fixfast986 ], [ %t2724, %fixslow987 ]
  br label %merge985
else984:
  br label %merge985
merge985:
  %t2726 = phi i64 [ %t2725, %fixmerge988 ], [ 1, %else984 ]
  %t2727 = icmp ne i64 %t2726, 1
  br i1 %t2727, label %then989, label %else990
then989:
  %t2728 = load i64, ptr @"emit.internal:rd-scan-prefixes"
  call void @rt_check_callable(i64 %t2728)
  %t2729 = and i64 %t2728, -8
  %t2730 = inttoptr i64 %t2729 to ptr
  %t2731 = load i64, ptr %t2730
  %t2732 = inttoptr i64 %t2731 to ptr
  %t2733 = call fastcc i64%t2732(i64 %t2728, i64 5, i64 %a0, i64 %t2708, i64 0, i64 1, i64 1, i64 0, i64 0, i64 0, ptr null)
  %t2734 = call i64 @rt_not(i64 %t2733)
  %t2735 = icmp ne i64 %t2734, 1
  br i1 %t2735, label %then991, label %else992
then991:
  %t2736 = load i64, ptr @.sym.slot.163
  %t2737 = icmp eq i64 %t2736, 0
  br i1 %t2737, label %intern993, label %interned994
intern993:
  %t2738 = call i64 @rt_intern(ptr @.str.sym.162)
  store i64 %t2738, ptr @.sym.slot.163
  br label %interned994
interned994:
  %t2739 = phi i64 [ %t2736, %then991 ], [ %t2738, %intern993 ]
  ret i64 %t2739
else992:
  %t2740 = call i64 @rt_car(i64 %t2733)
  %t2741 = icmp ne i64 %t2740, 1
  br i1 %t2741, label %then995, label %else996
then995:
  %t2742 = call i64 @rt_car(i64 %t2733)
  br label %merge997
else996:
  br label %merge997
merge997:
  %t2743 = phi i64 [ %t2742, %then995 ], [ %a1, %else996 ]
  %t2744 = load i64, ptr @"emit.internal:cadr"
  call void @rt_check_callable(i64 %t2744)
  %t2745 = and i64 %t2744, -8
  %t2746 = inttoptr i64 %t2745 to ptr
  %t2747 = load i64, ptr %t2746
  %t2748 = inttoptr i64 %t2747 to ptr
  %t2749 = call fastcc i64%t2748(i64 %t2744, i64 1, i64 %t2733, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2750 = load i64, ptr @"emit.internal:cddr"
  call void @rt_check_callable(i64 %t2750)
  %t2751 = and i64 %t2750, -8
  %t2752 = inttoptr i64 %t2751 to ptr
  %t2753 = load i64, ptr %t2752
  %t2754 = inttoptr i64 %t2753 to ptr
  %t2755 = call fastcc i64%t2754(i64 %t2750, i64 1, i64 %t2733, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2756 = call i64 @rt_substring(i64 %a0, i64 %t2755, i64 %t2708)
  %t2757 = load i64, ptr @"emit.internal:rd-body-number"
  call void @rt_check_callable(i64 %t2757)
  %t2758 = and i64 %t2757, -8
  %t2759 = inttoptr i64 %t2758 to ptr
  %t2760 = load i64, ptr %t2759
  %t2761 = inttoptr i64 %t2760 to ptr
  %t2762 = call fastcc i64%t2761(i64 %t2757, i64 3, i64 %t2756, i64 %t2743, i64 %t2749, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2763 = load i64, ptr @.sym.slot.161
  %t2764 = icmp eq i64 %t2763, 0
  br i1 %t2764, label %intern998, label %interned999
intern998:
  %t2765 = call i64 @rt_intern(ptr @.str.sym.160)
  store i64 %t2765, ptr @.sym.slot.161
  br label %interned999
interned999:
  %t2766 = phi i64 [ %t2763, %merge997 ], [ %t2765, %intern998 ]
  %t2767 = call i64 @rt_eq_p(i64 %t2762, i64 %t2766)
  %t2768 = icmp ne i64 %t2767, 1
  br i1 %t2768, label %then1000, label %else1001
then1000:
  %t2769 = load i64, ptr @"emit.internal:rd-rational-body?"
  call void @rt_check_callable(i64 %t2769)
  %t2770 = and i64 %t2769, -8
  %t2771 = inttoptr i64 %t2770 to ptr
  %t2772 = load i64, ptr %t2771
  %t2773 = inttoptr i64 %t2772 to ptr
  %t2774 = call fastcc i64%t2773(i64 %t2769, i64 4, i64 %a0, i64 %t2708, i64 %t2755, i64 %t2743, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2775 = icmp ne i64 %t2774, 1
  br i1 %t2775, label %then1002, label %else1003
then1002:
  %t2776 = load i64, ptr @.sym.slot.157
  %t2777 = icmp eq i64 %t2776, 0
  br i1 %t2777, label %intern1004, label %interned1005
intern1004:
  %t2778 = call i64 @rt_intern(ptr @.str.sym.156)
  store i64 %t2778, ptr @.sym.slot.157
  br label %interned1005
interned1005:
  %t2779 = phi i64 [ %t2776, %then1002 ], [ %t2778, %intern1004 ]
  ret i64 %t2779
else1003:
  %t2780 = load i64, ptr @.sym.slot.163
  %t2781 = icmp eq i64 %t2780, 0
  br i1 %t2781, label %intern1006, label %interned1007
intern1006:
  %t2782 = call i64 @rt_intern(ptr @.str.sym.162)
  store i64 %t2782, ptr @.sym.slot.163
  br label %interned1007
interned1007:
  %t2783 = phi i64 [ %t2780, %else1003 ], [ %t2782, %intern1006 ]
  ret i64 %t2783
else1001:
  ret i64 %t2762
else990:
  %t2784 = load i64, ptr @"emit.internal:rd-body-number"
  call void @rt_check_callable(i64 %t2784)
  %t2785 = and i64 %t2784, -8
  %t2786 = inttoptr i64 %t2785 to ptr
  %t2787 = load i64, ptr %t2786
  %t2788 = inttoptr i64 %t2787 to ptr
  %t2789 = call fastcc i64%t2788(i64 %t2784, i64 3, i64 %a0, i64 %a1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2790 = load i64, ptr @.sym.slot.161
  %t2791 = icmp eq i64 %t2790, 0
  br i1 %t2791, label %intern1008, label %interned1009
intern1008:
  %t2792 = call i64 @rt_intern(ptr @.str.sym.160)
  store i64 %t2792, ptr @.sym.slot.161
  br label %interned1009
interned1009:
  %t2793 = phi i64 [ %t2790, %else990 ], [ %t2792, %intern1008 ]
  %t2794 = call i64 @rt_eq_p(i64 %t2789, i64 %t2793)
  %t2795 = icmp ne i64 %t2794, 1
  br i1 %t2795, label %then1010, label %else1011
then1010:
  %t2796 = load i64, ptr @"emit.internal:rd-rational-body?"
  call void @rt_check_callable(i64 %t2796)
  %t2797 = and i64 %t2796, -8
  %t2798 = inttoptr i64 %t2797 to ptr
  %t2799 = load i64, ptr %t2798
  %t2800 = inttoptr i64 %t2799 to ptr
  %t2801 = call fastcc i64%t2800(i64 %t2796, i64 4, i64 %a0, i64 %t2708, i64 0, i64 %a1, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2802 = icmp ne i64 %t2801, 1
  br i1 %t2802, label %then1012, label %else1013
then1012:
  %t2803 = load i64, ptr @.sym.slot.157
  %t2804 = icmp eq i64 %t2803, 0
  br i1 %t2804, label %intern1014, label %interned1015
intern1014:
  %t2805 = call i64 @rt_intern(ptr @.str.sym.156)
  store i64 %t2805, ptr @.sym.slot.157
  br label %interned1015
interned1015:
  %t2806 = phi i64 [ %t2803, %then1012 ], [ %t2805, %intern1014 ]
  ret i64 %t2806
else1013:
  ret i64 %t2789
else1011:
  ret i64 %t2789
}

define fastcc i64 @"emit.internal:code:rd-number-reason?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2810 = icmp eq i64 %argc, 1
  br i1 %t2810, label %argok1017, label %arityerr1016
arityerr1016:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.167)
  unreachable
argok1017:
  %t2811 = load i64, ptr @.sym.slot.157
  %t2812 = icmp eq i64 %t2811, 0
  br i1 %t2812, label %intern1018, label %interned1019
intern1018:
  %t2813 = call i64 @rt_intern(ptr @.str.sym.156)
  store i64 %t2813, ptr @.sym.slot.157
  br label %interned1019
interned1019:
  %t2814 = phi i64 [ %t2811, %argok1017 ], [ %t2813, %intern1018 ]
  %t2815 = call i64 @rt_eq_p(i64 %a0, i64 %t2814)
  %t2816 = icmp ne i64 %t2815, 1
  br i1 %t2816, label %then1020, label %else1021
then1020:
  ret i64 %t2815
else1021:
  %t2817 = load i64, ptr @.sym.slot.163
  %t2818 = icmp eq i64 %t2817, 0
  br i1 %t2818, label %intern1022, label %interned1023
intern1022:
  %t2819 = call i64 @rt_intern(ptr @.str.sym.162)
  store i64 %t2819, ptr @.sym.slot.163
  br label %interned1023
interned1023:
  %t2820 = phi i64 [ %t2817, %else1021 ], [ %t2819, %intern1022 ]
  %t2821 = call i64 @rt_eq_p(i64 %a0, i64 %t2820)
  ret i64 %t2821
}

define fastcc i64 @"emit.internal:code:rd-fold-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2825 = icmp eq i64 %argc, 1
  br i1 %t2825, label %argok1025, label %arityerr1024
arityerr1024:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.169)
  unreachable
argok1025:
  %t2826 = call i64 @rt_char_to_integer(i64 %a0)
  %t2827 = or i64 512, %t2826
  %t2828 = and i64 %t2827, 7
  %t2829 = icmp eq i64 %t2828, 0
  br i1 %t2829, label %fixfast1026, label %fixslow1027
fixfast1026:
  %t2830 = icmp slt i64 512, %t2826
  %t2831 = select i1 %t2830, i64 257, i64 1
  br label %fixmerge1028
fixslow1027:
  %t2832 = call i64 @rt_lt(i64 512, i64 %t2826)
  br label %fixmerge1028
fixmerge1028:
  %t2833 = phi i64 [ %t2831, %fixfast1026 ], [ %t2832, %fixslow1027 ]
  %t2834 = icmp ne i64 %t2833, 1
  br i1 %t2834, label %then1029, label %else1030
then1029:
  %t2835 = or i64 %t2826, 728
  %t2836 = and i64 %t2835, 7
  %t2837 = icmp eq i64 %t2836, 0
  br i1 %t2837, label %fixfast1032, label %fixslow1033
fixfast1032:
  %t2838 = icmp slt i64 %t2826, 728
  %t2839 = select i1 %t2838, i64 257, i64 1
  br label %fixmerge1034
fixslow1033:
  %t2840 = call i64 @rt_lt(i64 %t2826, i64 728)
  br label %fixmerge1034
fixmerge1034:
  %t2841 = phi i64 [ %t2839, %fixfast1032 ], [ %t2840, %fixslow1033 ]
  br label %merge1031
else1030:
  br label %merge1031
merge1031:
  %t2842 = phi i64 [ %t2841, %fixmerge1034 ], [ 1, %else1030 ]
  %t2843 = icmp ne i64 %t2842, 1
  br i1 %t2843, label %then1035, label %else1036
then1035:
  %t2844 = or i64 %t2826, 256
  %t2845 = and i64 %t2844, 7
  %t2846 = icmp eq i64 %t2845, 0
  br i1 %t2846, label %fixfast1037, label %fixslow1038
fixfast1037:
  %t2847 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2826, i64 256)
  %t2848 = extractvalue {i64, i1} %t2847, 0
  %t2849 = extractvalue {i64, i1} %t2847, 1
  br i1 %t2849, label %fixslow1038, label %fixmerge1039
fixslow1038:
  %t2850 = call i64 @rt_add(i64 %t2826, i64 256)
  br label %fixmerge1039
fixmerge1039:
  %t2851 = phi i64 [ %t2848, %fixfast1037 ], [ %t2850, %fixslow1038 ]
  %t2852 = call i64 @rt_integer_to_char(i64 %t2851)
  ret i64 %t2852
else1036:
  ret i64 %a0
}

define fastcc i64 @"emit.internal:code_991"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2856 = icmp eq i64 %argc, 2
  br i1 %t2856, label %argok1041, label %arityerr1040
arityerr1040:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.171)
  unreachable
argok1041:
  %t2857 = and i64 %self, -8
  %t2858 = inttoptr i64 %t2857 to ptr
  %t2859 = getelementptr i64, ptr %t2858, i64 1
  %t2860 = load i64, ptr %t2859
  %t2861 = or i64 %a0, %t2860
  %t2862 = and i64 %t2861, 7
  %t2863 = icmp eq i64 %t2862, 0
  br i1 %t2863, label %fixfast1042, label %fixslow1043
fixfast1042:
  %t2864 = icmp eq i64 %a0, %t2860
  %t2865 = select i1 %t2864, i64 257, i64 1
  br label %fixmerge1044
fixslow1043:
  %t2866 = call i64 @rt_num_eq(i64 %a0, i64 %t2860)
  br label %fixmerge1044
fixmerge1044:
  %t2867 = phi i64 [ %t2865, %fixfast1042 ], [ %t2866, %fixslow1043 ]
  %t2868 = icmp ne i64 %t2867, 1
  br i1 %t2868, label %then1045, label %else1046
then1045:
  %t2869 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t2869)
  %t2870 = and i64 %t2869, -8
  %t2871 = inttoptr i64 %t2870 to ptr
  %t2872 = load i64, ptr %t2871
  %t2873 = inttoptr i64 %t2872 to ptr
  %t2874 = call fastcc i64%t2873(i64 %t2869, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2875 = call i64 @rt_list_to_string(i64 %t2874)
  ret i64 %t2875
else1046:
  %t2876 = or i64 %a0, 8
  %t2877 = and i64 %t2876, 7
  %t2878 = icmp eq i64 %t2877, 0
  br i1 %t2878, label %fixfast1047, label %fixslow1048
fixfast1047:
  %t2879 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t2880 = extractvalue {i64, i1} %t2879, 0
  %t2881 = extractvalue {i64, i1} %t2879, 1
  br i1 %t2881, label %fixslow1048, label %fixmerge1049
fixslow1048:
  %t2882 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1049
fixmerge1049:
  %t2883 = phi i64 [ %t2880, %fixfast1047 ], [ %t2882, %fixslow1048 ]
  %t2884 = and i64 %self, -8
  %t2885 = inttoptr i64 %t2884 to ptr
  %t2886 = getelementptr i64, ptr %t2885, i64 3
  %t2887 = load i64, ptr %t2886
  %t2888 = call i64 @rt_string_ref(i64 %t2887, i64 %a0)
  %t2889 = load i64, ptr @"emit.internal:rd-fold-char"
  call void @rt_check_callable(i64 %t2889)
  %t2890 = and i64 %t2889, -8
  %t2891 = inttoptr i64 %t2890 to ptr
  %t2892 = load i64, ptr %t2891
  %t2893 = inttoptr i64 %t2892 to ptr
  %t2894 = call fastcc i64%t2893(i64 %t2889, i64 1, i64 %t2888, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2895 = call i64 @rt_cons(i64 %t2894, i64 %a1)
  %t2896 = musttail call fastcc i64 @"emit.internal:code_991"(i64 %self, i64 2, i64 %t2883, i64 %t2895, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2896
}

define fastcc i64 @"emit.internal:code:rd-fold-token"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2897 = icmp eq i64 %argc, 1
  br i1 %t2897, label %argok1051, label %arityerr1050
arityerr1050:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.173)
  unreachable
argok1051:
  %t2898 = call i64 @rt_string_length(i64 %a0)
  %t2899 = call ptr @rt_alloc_words(i64 4)
  %t2900 = ptrtoint ptr %t2899 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_991" to i64), ptr %t2899
  %t2901 = or i64 %t2900, 4
  %t2902 = getelementptr i64, ptr %t2899, i64 1
  store i64 %t2898, ptr %t2902
  %t2903 = getelementptr i64, ptr %t2899, i64 2
  store i64 %t2901, ptr %t2903
  %t2904 = getelementptr i64, ptr %t2899, i64 3
  store i64 %a0, ptr %t2904
  %t2905 = musttail call fastcc i64 @"emit.internal:code_991"(i64 %t2901, i64 2, i64 0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2905
}

define fastcc i64 @"emit.internal:code:rd-atom"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2909 = icmp eq i64 %argc, 4
  br i1 %t2909, label %argok1053, label %arityerr1052
arityerr1052:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.175)
  unreachable
argok1053:
  %t2910 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t2910)
  %t2911 = and i64 %t2910, -8
  %t2912 = inttoptr i64 %t2911 to ptr
  %t2913 = load i64, ptr %t2912
  %t2914 = inttoptr i64 %t2913 to ptr
  %t2915 = call fastcc i64%t2914(i64 %t2910, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2916 = or i64 %a2, %t2915
  %t2917 = and i64 %t2916, 7
  %t2918 = icmp eq i64 %t2917, 0
  br i1 %t2918, label %fixfast1054, label %fixslow1055
fixfast1054:
  %t2919 = icmp eq i64 %a2, %t2915
  %t2920 = select i1 %t2919, i64 257, i64 1
  br label %fixmerge1056
fixslow1055:
  %t2921 = call i64 @rt_num_eq(i64 %a2, i64 %t2915)
  br label %fixmerge1056
fixmerge1056:
  %t2922 = phi i64 [ %t2920, %fixfast1054 ], [ %t2921, %fixslow1055 ]
  %t2923 = icmp ne i64 %t2922, 1
  br i1 %t2923, label %then1057, label %else1058
then1057:
  %t2924 = load i64, ptr @.sym.slot.177
  %t2925 = icmp eq i64 %t2924, 0
  br i1 %t2925, label %intern1059, label %interned1060
intern1059:
  %t2926 = call i64 @rt_intern(ptr @.str.sym.176)
  store i64 %t2926, ptr @.sym.slot.177
  br label %interned1060
interned1060:
  %t2927 = phi i64 [ %t2924, %then1057 ], [ %t2926, %intern1059 ]
  %t2928 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t2928)
  %t2929 = and i64 %t2928, -8
  %t2930 = inttoptr i64 %t2929 to ptr
  %t2931 = load i64, ptr %t2930
  %t2932 = inttoptr i64 %t2931 to ptr
  %t2933 = musttail call fastcc i64 %t2932(i64 %t2928, i64 2, i64 %t2927, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2933
else1058:
  %t2934 = call i64 @rt_substring(i64 %a0, i64 %a2, i64 %t2915)
  %t2935 = load i64, ptr @"emit.internal:rd-number"
  call void @rt_check_callable(i64 %t2935)
  %t2936 = and i64 %t2935, -8
  %t2937 = inttoptr i64 %t2936 to ptr
  %t2938 = load i64, ptr %t2937
  %t2939 = inttoptr i64 %t2938 to ptr
  %t2940 = call fastcc i64%t2939(i64 %t2935, i64 2, i64 %t2934, i64 80, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2941 = load i64, ptr @.sym.slot.161
  %t2942 = icmp eq i64 %t2941, 0
  br i1 %t2942, label %intern1061, label %interned1062
intern1061:
  %t2943 = call i64 @rt_intern(ptr @.str.sym.160)
  store i64 %t2943, ptr @.sym.slot.161
  br label %interned1062
interned1062:
  %t2944 = phi i64 [ %t2941, %else1058 ], [ %t2943, %intern1061 ]
  %t2945 = call i64 @rt_eq_p(i64 %t2940, i64 %t2944)
  %t2946 = icmp ne i64 %t2945, 1
  br i1 %t2946, label %then1063, label %else1064
then1063:
  %t2947 = load i64, ptr @"emit.internal:rd-fold?"
  call void @rt_check_callable(i64 %t2947)
  %t2948 = and i64 %t2947, -8
  %t2949 = inttoptr i64 %t2948 to ptr
  %t2950 = load i64, ptr %t2949
  %t2951 = inttoptr i64 %t2950 to ptr
  %t2952 = call fastcc i64%t2951(i64 %t2947, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2953 = icmp ne i64 %t2952, 1
  br i1 %t2953, label %then1065, label %else1066
then1065:
  %t2954 = load i64, ptr @"emit.internal:rd-fold-token"
  call void @rt_check_callable(i64 %t2954)
  %t2955 = and i64 %t2954, -8
  %t2956 = inttoptr i64 %t2955 to ptr
  %t2957 = load i64, ptr %t2956
  %t2958 = inttoptr i64 %t2957 to ptr
  %t2959 = call fastcc i64%t2958(i64 %t2954, i64 1, i64 %t2934, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1067
else1066:
  br label %merge1067
merge1067:
  %t2960 = phi i64 [ %t2959, %then1065 ], [ %t2934, %else1066 ]
  %t2961 = call i64 @rt_string_to_symbol(i64 %t2960)
  %t2962 = call i64 @rt_cons(i64 %t2961, i64 %t2915)
  ret i64 %t2962
else1064:
  %t2963 = load i64, ptr @"emit.internal:rd-number-reason?"
  call void @rt_check_callable(i64 %t2963)
  %t2964 = and i64 %t2963, -8
  %t2965 = inttoptr i64 %t2964 to ptr
  %t2966 = load i64, ptr %t2965
  %t2967 = inttoptr i64 %t2966 to ptr
  %t2968 = call fastcc i64%t2967(i64 %t2963, i64 1, i64 %t2940, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2969 = icmp ne i64 %t2968, 1
  br i1 %t2969, label %then1068, label %else1069
then1068:
  %t2970 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t2970)
  %t2971 = and i64 %t2970, -8
  %t2972 = inttoptr i64 %t2971 to ptr
  %t2973 = load i64, ptr %t2972
  %t2974 = inttoptr i64 %t2973 to ptr
  %t2975 = musttail call fastcc i64 %t2974(i64 %t2970, i64 2, i64 %t2940, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2975
else1069:
  %t2976 = call i64 @rt_cons(i64 %t2940, i64 %t2915)
  ret i64 %t2976
}

define fastcc i64 @"emit.internal:code:rd-token-at"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2980 = icmp eq i64 %argc, 3
  br i1 %t2980, label %argok1071, label %arityerr1070
arityerr1070:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.179)
  unreachable
argok1071:
  %t2981 = or i64 0, %a2
  %t2982 = and i64 %t2981, 7
  %t2983 = icmp eq i64 %t2982, 0
  br i1 %t2983, label %fixfast1072, label %fixslow1073
fixfast1072:
  %t2984 = icmp slt i64 0, %a2
  %t2985 = select i1 %t2984, i64 257, i64 1
  br label %fixmerge1074
fixslow1073:
  %t2986 = call i64 @rt_lt(i64 0, i64 %a2)
  br label %fixmerge1074
fixmerge1074:
  %t2987 = phi i64 [ %t2985, %fixfast1072 ], [ %t2986, %fixslow1073 ]
  %t2988 = icmp ne i64 %t2987, 1
  br i1 %t2988, label %then1075, label %else1076
then1075:
  br label %merge1077
else1076:
  %t2989 = or i64 0, %a2
  %t2990 = and i64 %t2989, 7
  %t2991 = icmp eq i64 %t2990, 0
  br i1 %t2991, label %fixfast1078, label %fixslow1079
fixfast1078:
  %t2992 = icmp eq i64 0, %a2
  %t2993 = select i1 %t2992, i64 257, i64 1
  br label %fixmerge1080
fixslow1079:
  %t2994 = call i64 @rt_num_eq(i64 0, i64 %a2)
  br label %fixmerge1080
fixmerge1080:
  %t2995 = phi i64 [ %t2993, %fixfast1078 ], [ %t2994, %fixslow1079 ]
  br label %merge1077
merge1077:
  %t2996 = phi i64 [ 257, %then1075 ], [ %t2995, %fixmerge1080 ]
  %t2997 = icmp ne i64 %t2996, 1
  br i1 %t2997, label %then1081, label %else1082
then1081:
  %t2998 = or i64 %a2, %a1
  %t2999 = and i64 %t2998, 7
  %t3000 = icmp eq i64 %t2999, 0
  br i1 %t3000, label %fixfast1084, label %fixslow1085
fixfast1084:
  %t3001 = icmp slt i64 %a2, %a1
  %t3002 = select i1 %t3001, i64 257, i64 1
  br label %fixmerge1086
fixslow1085:
  %t3003 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1086
fixmerge1086:
  %t3004 = phi i64 [ %t3002, %fixfast1084 ], [ %t3003, %fixslow1085 ]
  br label %merge1083
else1082:
  br label %merge1083
merge1083:
  %t3005 = phi i64 [ %t3004, %fixmerge1086 ], [ 1, %else1082 ]
  %t3006 = icmp ne i64 %t3005, 1
  br i1 %t3006, label %then1087, label %else1088
then1087:
  %t3007 = or i64 %a2, 8
  %t3008 = and i64 %t3007, 7
  %t3009 = icmp eq i64 %t3008, 0
  br i1 %t3009, label %fixfast1089, label %fixslow1090
fixfast1089:
  %t3010 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3011 = extractvalue {i64, i1} %t3010, 0
  %t3012 = extractvalue {i64, i1} %t3010, 1
  br i1 %t3012, label %fixslow1090, label %fixmerge1091
fixslow1090:
  %t3013 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1091
fixmerge1091:
  %t3014 = phi i64 [ %t3011, %fixfast1089 ], [ %t3013, %fixslow1090 ]
  %t3015 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t3015)
  %t3016 = and i64 %t3015, -8
  %t3017 = inttoptr i64 %t3016 to ptr
  %t3018 = load i64, ptr %t3017
  %t3019 = inttoptr i64 %t3018 to ptr
  %t3020 = call fastcc i64%t3019(i64 %t3015, i64 3, i64 %a0, i64 %a1, i64 %t3014, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3021 = call i64 @rt_substring(i64 %a0, i64 %a2, i64 %t3020)
  ret i64 %t3021
else1088:
  %t3022 = call i64 @rt_make_string(ptr @.str.lit.180, i64 0)
  ret i64 %t3022
}

define fastcc i64 @"emit.internal:code:rd-hex-digit"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3026 = icmp eq i64 %argc, 1
  br i1 %t3026, label %argok1093, label %arityerr1092
arityerr1092:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.182)
  unreachable
argok1093:
  %t3027 = call i64 @rt_char_to_integer(i64 %a0)
  %t3028 = or i64 376, %t3027
  %t3029 = and i64 %t3028, 7
  %t3030 = icmp eq i64 %t3029, 0
  br i1 %t3030, label %fixfast1094, label %fixslow1095
fixfast1094:
  %t3031 = icmp slt i64 376, %t3027
  %t3032 = select i1 %t3031, i64 257, i64 1
  br label %fixmerge1096
fixslow1095:
  %t3033 = call i64 @rt_lt(i64 376, i64 %t3027)
  br label %fixmerge1096
fixmerge1096:
  %t3034 = phi i64 [ %t3032, %fixfast1094 ], [ %t3033, %fixslow1095 ]
  %t3035 = icmp ne i64 %t3034, 1
  br i1 %t3035, label %then1097, label %else1098
then1097:
  %t3036 = or i64 %t3027, 464
  %t3037 = and i64 %t3036, 7
  %t3038 = icmp eq i64 %t3037, 0
  br i1 %t3038, label %fixfast1100, label %fixslow1101
fixfast1100:
  %t3039 = icmp slt i64 %t3027, 464
  %t3040 = select i1 %t3039, i64 257, i64 1
  br label %fixmerge1102
fixslow1101:
  %t3041 = call i64 @rt_lt(i64 %t3027, i64 464)
  br label %fixmerge1102
fixmerge1102:
  %t3042 = phi i64 [ %t3040, %fixfast1100 ], [ %t3041, %fixslow1101 ]
  br label %merge1099
else1098:
  br label %merge1099
merge1099:
  %t3043 = phi i64 [ %t3042, %fixmerge1102 ], [ 1, %else1098 ]
  %t3044 = icmp ne i64 %t3043, 1
  br i1 %t3044, label %then1103, label %else1104
then1103:
  %t3045 = or i64 %t3027, 384
  %t3046 = and i64 %t3045, 7
  %t3047 = icmp eq i64 %t3046, 0
  br i1 %t3047, label %fixfast1105, label %fixslow1106
fixfast1105:
  %t3048 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3027, i64 384)
  %t3049 = extractvalue {i64, i1} %t3048, 0
  %t3050 = extractvalue {i64, i1} %t3048, 1
  br i1 %t3050, label %fixslow1106, label %fixmerge1107
fixslow1106:
  %t3051 = call i64 @rt_sub(i64 %t3027, i64 384)
  br label %fixmerge1107
fixmerge1107:
  %t3052 = phi i64 [ %t3049, %fixfast1105 ], [ %t3051, %fixslow1106 ]
  ret i64 %t3052
else1104:
  %t3053 = or i64 768, %t3027
  %t3054 = and i64 %t3053, 7
  %t3055 = icmp eq i64 %t3054, 0
  br i1 %t3055, label %fixfast1108, label %fixslow1109
fixfast1108:
  %t3056 = icmp slt i64 768, %t3027
  %t3057 = select i1 %t3056, i64 257, i64 1
  br label %fixmerge1110
fixslow1109:
  %t3058 = call i64 @rt_lt(i64 768, i64 %t3027)
  br label %fixmerge1110
fixmerge1110:
  %t3059 = phi i64 [ %t3057, %fixfast1108 ], [ %t3058, %fixslow1109 ]
  %t3060 = icmp ne i64 %t3059, 1
  br i1 %t3060, label %then1111, label %else1112
then1111:
  %t3061 = or i64 %t3027, 824
  %t3062 = and i64 %t3061, 7
  %t3063 = icmp eq i64 %t3062, 0
  br i1 %t3063, label %fixfast1114, label %fixslow1115
fixfast1114:
  %t3064 = icmp slt i64 %t3027, 824
  %t3065 = select i1 %t3064, i64 257, i64 1
  br label %fixmerge1116
fixslow1115:
  %t3066 = call i64 @rt_lt(i64 %t3027, i64 824)
  br label %fixmerge1116
fixmerge1116:
  %t3067 = phi i64 [ %t3065, %fixfast1114 ], [ %t3066, %fixslow1115 ]
  br label %merge1113
else1112:
  br label %merge1113
merge1113:
  %t3068 = phi i64 [ %t3067, %fixmerge1116 ], [ 1, %else1112 ]
  %t3069 = icmp ne i64 %t3068, 1
  br i1 %t3069, label %then1117, label %else1118
then1117:
  %t3070 = or i64 %t3027, 696
  %t3071 = and i64 %t3070, 7
  %t3072 = icmp eq i64 %t3071, 0
  br i1 %t3072, label %fixfast1119, label %fixslow1120
fixfast1119:
  %t3073 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3027, i64 696)
  %t3074 = extractvalue {i64, i1} %t3073, 0
  %t3075 = extractvalue {i64, i1} %t3073, 1
  br i1 %t3075, label %fixslow1120, label %fixmerge1121
fixslow1120:
  %t3076 = call i64 @rt_sub(i64 %t3027, i64 696)
  br label %fixmerge1121
fixmerge1121:
  %t3077 = phi i64 [ %t3074, %fixfast1119 ], [ %t3076, %fixslow1120 ]
  ret i64 %t3077
else1118:
  %t3078 = or i64 512, %t3027
  %t3079 = and i64 %t3078, 7
  %t3080 = icmp eq i64 %t3079, 0
  br i1 %t3080, label %fixfast1122, label %fixslow1123
fixfast1122:
  %t3081 = icmp slt i64 512, %t3027
  %t3082 = select i1 %t3081, i64 257, i64 1
  br label %fixmerge1124
fixslow1123:
  %t3083 = call i64 @rt_lt(i64 512, i64 %t3027)
  br label %fixmerge1124
fixmerge1124:
  %t3084 = phi i64 [ %t3082, %fixfast1122 ], [ %t3083, %fixslow1123 ]
  %t3085 = icmp ne i64 %t3084, 1
  br i1 %t3085, label %then1125, label %else1126
then1125:
  %t3086 = or i64 %t3027, 568
  %t3087 = and i64 %t3086, 7
  %t3088 = icmp eq i64 %t3087, 0
  br i1 %t3088, label %fixfast1128, label %fixslow1129
fixfast1128:
  %t3089 = icmp slt i64 %t3027, 568
  %t3090 = select i1 %t3089, i64 257, i64 1
  br label %fixmerge1130
fixslow1129:
  %t3091 = call i64 @rt_lt(i64 %t3027, i64 568)
  br label %fixmerge1130
fixmerge1130:
  %t3092 = phi i64 [ %t3090, %fixfast1128 ], [ %t3091, %fixslow1129 ]
  br label %merge1127
else1126:
  br label %merge1127
merge1127:
  %t3093 = phi i64 [ %t3092, %fixmerge1130 ], [ 1, %else1126 ]
  %t3094 = icmp ne i64 %t3093, 1
  br i1 %t3094, label %then1131, label %else1132
then1131:
  %t3095 = or i64 %t3027, 440
  %t3096 = and i64 %t3095, 7
  %t3097 = icmp eq i64 %t3096, 0
  br i1 %t3097, label %fixfast1133, label %fixslow1134
fixfast1133:
  %t3098 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3027, i64 440)
  %t3099 = extractvalue {i64, i1} %t3098, 0
  %t3100 = extractvalue {i64, i1} %t3098, 1
  br i1 %t3100, label %fixslow1134, label %fixmerge1135
fixslow1134:
  %t3101 = call i64 @rt_sub(i64 %t3027, i64 440)
  br label %fixmerge1135
fixmerge1135:
  %t3102 = phi i64 [ %t3099, %fixfast1133 ], [ %t3101, %fixslow1134 ]
  ret i64 %t3102
else1132:
  ret i64 0
}

define fastcc i64 @"emit.internal:code:rd-hex-digit?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3106 = icmp eq i64 %argc, 1
  br i1 %t3106, label %argok1137, label %arityerr1136
arityerr1136:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.184)
  unreachable
argok1137:
  %t3107 = call i64 @rt_char_to_integer(i64 %a0)
  %t3108 = or i64 376, %t3107
  %t3109 = and i64 %t3108, 7
  %t3110 = icmp eq i64 %t3109, 0
  br i1 %t3110, label %fixfast1138, label %fixslow1139
fixfast1138:
  %t3111 = icmp slt i64 376, %t3107
  %t3112 = select i1 %t3111, i64 257, i64 1
  br label %fixmerge1140
fixslow1139:
  %t3113 = call i64 @rt_lt(i64 376, i64 %t3107)
  br label %fixmerge1140
fixmerge1140:
  %t3114 = phi i64 [ %t3112, %fixfast1138 ], [ %t3113, %fixslow1139 ]
  %t3115 = icmp ne i64 %t3114, 1
  br i1 %t3115, label %then1141, label %else1142
then1141:
  %t3116 = or i64 %t3107, 464
  %t3117 = and i64 %t3116, 7
  %t3118 = icmp eq i64 %t3117, 0
  br i1 %t3118, label %fixfast1144, label %fixslow1145
fixfast1144:
  %t3119 = icmp slt i64 %t3107, 464
  %t3120 = select i1 %t3119, i64 257, i64 1
  br label %fixmerge1146
fixslow1145:
  %t3121 = call i64 @rt_lt(i64 %t3107, i64 464)
  br label %fixmerge1146
fixmerge1146:
  %t3122 = phi i64 [ %t3120, %fixfast1144 ], [ %t3121, %fixslow1145 ]
  br label %merge1143
else1142:
  br label %merge1143
merge1143:
  %t3123 = phi i64 [ %t3122, %fixmerge1146 ], [ 1, %else1142 ]
  %t3124 = icmp ne i64 %t3123, 1
  br i1 %t3124, label %then1147, label %else1148
then1147:
  ret i64 257
else1148:
  %t3125 = or i64 768, %t3107
  %t3126 = and i64 %t3125, 7
  %t3127 = icmp eq i64 %t3126, 0
  br i1 %t3127, label %fixfast1149, label %fixslow1150
fixfast1149:
  %t3128 = icmp slt i64 768, %t3107
  %t3129 = select i1 %t3128, i64 257, i64 1
  br label %fixmerge1151
fixslow1150:
  %t3130 = call i64 @rt_lt(i64 768, i64 %t3107)
  br label %fixmerge1151
fixmerge1151:
  %t3131 = phi i64 [ %t3129, %fixfast1149 ], [ %t3130, %fixslow1150 ]
  %t3132 = icmp ne i64 %t3131, 1
  br i1 %t3132, label %then1152, label %else1153
then1152:
  %t3133 = or i64 %t3107, 824
  %t3134 = and i64 %t3133, 7
  %t3135 = icmp eq i64 %t3134, 0
  br i1 %t3135, label %fixfast1155, label %fixslow1156
fixfast1155:
  %t3136 = icmp slt i64 %t3107, 824
  %t3137 = select i1 %t3136, i64 257, i64 1
  br label %fixmerge1157
fixslow1156:
  %t3138 = call i64 @rt_lt(i64 %t3107, i64 824)
  br label %fixmerge1157
fixmerge1157:
  %t3139 = phi i64 [ %t3137, %fixfast1155 ], [ %t3138, %fixslow1156 ]
  br label %merge1154
else1153:
  br label %merge1154
merge1154:
  %t3140 = phi i64 [ %t3139, %fixmerge1157 ], [ 1, %else1153 ]
  %t3141 = icmp ne i64 %t3140, 1
  br i1 %t3141, label %then1158, label %else1159
then1158:
  ret i64 257
else1159:
  %t3142 = or i64 512, %t3107
  %t3143 = and i64 %t3142, 7
  %t3144 = icmp eq i64 %t3143, 0
  br i1 %t3144, label %fixfast1160, label %fixslow1161
fixfast1160:
  %t3145 = icmp slt i64 512, %t3107
  %t3146 = select i1 %t3145, i64 257, i64 1
  br label %fixmerge1162
fixslow1161:
  %t3147 = call i64 @rt_lt(i64 512, i64 %t3107)
  br label %fixmerge1162
fixmerge1162:
  %t3148 = phi i64 [ %t3146, %fixfast1160 ], [ %t3147, %fixslow1161 ]
  %t3149 = icmp ne i64 %t3148, 1
  br i1 %t3149, label %then1163, label %else1164
then1163:
  %t3150 = or i64 %t3107, 568
  %t3151 = and i64 %t3150, 7
  %t3152 = icmp eq i64 %t3151, 0
  br i1 %t3152, label %fixfast1166, label %fixslow1167
fixfast1166:
  %t3153 = icmp slt i64 %t3107, 568
  %t3154 = select i1 %t3153, i64 257, i64 1
  br label %fixmerge1168
fixslow1167:
  %t3155 = call i64 @rt_lt(i64 %t3107, i64 568)
  br label %fixmerge1168
fixmerge1168:
  %t3156 = phi i64 [ %t3154, %fixfast1166 ], [ %t3155, %fixslow1167 ]
  br label %merge1165
else1164:
  br label %merge1165
merge1165:
  %t3157 = phi i64 [ %t3156, %fixmerge1168 ], [ 1, %else1164 ]
  %t3158 = icmp ne i64 %t3157, 1
  br i1 %t3158, label %then1169, label %else1170
then1169:
  ret i64 257
else1170:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-hex"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3162 = icmp eq i64 %argc, 4
  br i1 %t3162, label %argok1172, label %arityerr1171
arityerr1171:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.186)
  unreachable
argok1172:
  %t3163 = or i64 %a2, %a1
  %t3164 = and i64 %t3163, 7
  %t3165 = icmp eq i64 %t3164, 0
  br i1 %t3165, label %fixfast1173, label %fixslow1174
fixfast1173:
  %t3166 = icmp slt i64 %a2, %a1
  %t3167 = select i1 %t3166, i64 257, i64 1
  br label %fixmerge1175
fixslow1174:
  %t3168 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1175
fixmerge1175:
  %t3169 = phi i64 [ %t3167, %fixfast1173 ], [ %t3168, %fixslow1174 ]
  %t3170 = icmp ne i64 %t3169, 1
  br i1 %t3170, label %then1176, label %else1177
then1176:
  %t3171 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t3172 = call i64 @rt_char_to_integer(i64 %t3171)
  %t3173 = or i64 %t3172, 472
  %t3174 = and i64 %t3173, 7
  %t3175 = icmp eq i64 %t3174, 0
  br i1 %t3175, label %fixfast1178, label %fixslow1179
fixfast1178:
  %t3176 = icmp eq i64 %t3172, 472
  %t3177 = select i1 %t3176, i64 257, i64 1
  br label %fixmerge1180
fixslow1179:
  %t3178 = call i64 @rt_num_eq(i64 %t3172, i64 472)
  br label %fixmerge1180
fixmerge1180:
  %t3179 = phi i64 [ %t3177, %fixfast1178 ], [ %t3178, %fixslow1179 ]
  %t3180 = icmp ne i64 %t3179, 1
  br i1 %t3180, label %then1181, label %else1182
then1181:
  %t3181 = or i64 %a2, 8
  %t3182 = and i64 %t3181, 7
  %t3183 = icmp eq i64 %t3182, 0
  br i1 %t3183, label %fixfast1183, label %fixslow1184
fixfast1183:
  %t3184 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3185 = extractvalue {i64, i1} %t3184, 0
  %t3186 = extractvalue {i64, i1} %t3184, 1
  br i1 %t3186, label %fixslow1184, label %fixmerge1185
fixslow1184:
  %t3187 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1185
fixmerge1185:
  %t3188 = phi i64 [ %t3185, %fixfast1183 ], [ %t3187, %fixslow1184 ]
  %t3189 = call i64 @rt_cons(i64 %a3, i64 %t3188)
  ret i64 %t3189
else1182:
  %t3190 = or i64 %a2, 8
  %t3191 = and i64 %t3190, 7
  %t3192 = icmp eq i64 %t3191, 0
  br i1 %t3192, label %fixfast1186, label %fixslow1187
fixfast1186:
  %t3193 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3194 = extractvalue {i64, i1} %t3193, 0
  %t3195 = extractvalue {i64, i1} %t3193, 1
  br i1 %t3195, label %fixslow1187, label %fixmerge1188
fixslow1187:
  %t3196 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1188
fixmerge1188:
  %t3197 = phi i64 [ %t3194, %fixfast1186 ], [ %t3196, %fixslow1187 ]
  %t3198 = or i64 %a3, 128
  %t3199 = and i64 %t3198, 7
  %t3200 = icmp eq i64 %t3199, 0
  br i1 %t3200, label %fixfast1189, label %fixslow1190
fixfast1189:
  %t3201 = ashr i64 %a3, 3
  %t3202 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t3201, i64 128)
  %t3203 = extractvalue {i64, i1} %t3202, 0
  %t3204 = extractvalue {i64, i1} %t3202, 1
  br i1 %t3204, label %fixslow1190, label %fixmerge1191
fixslow1190:
  %t3205 = call i64 @rt_mul(i64 %a3, i64 128)
  br label %fixmerge1191
fixmerge1191:
  %t3206 = phi i64 [ %t3203, %fixfast1189 ], [ %t3205, %fixslow1190 ]
  %t3207 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t3208 = load i64, ptr @"emit.internal:rd-hex-digit"
  call void @rt_check_callable(i64 %t3208)
  %t3209 = and i64 %t3208, -8
  %t3210 = inttoptr i64 %t3209 to ptr
  %t3211 = load i64, ptr %t3210
  %t3212 = inttoptr i64 %t3211 to ptr
  %t3213 = call fastcc i64%t3212(i64 %t3208, i64 1, i64 %t3207, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3214 = or i64 %t3206, %t3213
  %t3215 = and i64 %t3214, 7
  %t3216 = icmp eq i64 %t3215, 0
  br i1 %t3216, label %fixfast1192, label %fixslow1193
fixfast1192:
  %t3217 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3206, i64 %t3213)
  %t3218 = extractvalue {i64, i1} %t3217, 0
  %t3219 = extractvalue {i64, i1} %t3217, 1
  br i1 %t3219, label %fixslow1193, label %fixmerge1194
fixslow1193:
  %t3220 = call i64 @rt_add(i64 %t3206, i64 %t3213)
  br label %fixmerge1194
fixmerge1194:
  %t3221 = phi i64 [ %t3218, %fixfast1192 ], [ %t3220, %fixslow1193 ]
  %t3222 = load i64, ptr @"emit.internal:rd-hex"
  call void @rt_check_callable(i64 %t3222)
  %t3223 = and i64 %t3222, -8
  %t3224 = inttoptr i64 %t3223 to ptr
  %t3225 = load i64, ptr %t3224
  %t3226 = inttoptr i64 %t3225 to ptr
  %t3227 = musttail call fastcc i64 %t3226(i64 %t3222, i64 4, i64 %a0, i64 %a1, i64 %t3197, i64 %t3221, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3227
else1177:
  %t3228 = call i64 @rt_cons(i64 %a3, i64 %a2)
  ret i64 %t3228
}

define fastcc i64 @"emit.internal:code:rd-str-esc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3232 = icmp eq i64 %argc, 1
  br i1 %t3232, label %argok1196, label %arityerr1195
arityerr1195:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.188)
  unreachable
argok1196:
  %t3233 = call i64 @rt_char_to_integer(i64 %a0)
  %t3234 = or i64 %t3233, 776
  %t3235 = and i64 %t3234, 7
  %t3236 = icmp eq i64 %t3235, 0
  br i1 %t3236, label %fixfast1197, label %fixslow1198
fixfast1197:
  %t3237 = icmp eq i64 %t3233, 776
  %t3238 = select i1 %t3237, i64 257, i64 1
  br label %fixmerge1199
fixslow1198:
  %t3239 = call i64 @rt_num_eq(i64 %t3233, i64 776)
  br label %fixmerge1199
fixmerge1199:
  %t3240 = phi i64 [ %t3238, %fixfast1197 ], [ %t3239, %fixslow1198 ]
  %t3241 = icmp ne i64 %t3240, 1
  br i1 %t3241, label %then1200, label %else1201
then1200:
  %t3242 = call i64 @rt_integer_to_char(i64 56)
  ret i64 %t3242
else1201:
  %t3243 = or i64 %t3233, 784
  %t3244 = and i64 %t3243, 7
  %t3245 = icmp eq i64 %t3244, 0
  br i1 %t3245, label %fixfast1202, label %fixslow1203
fixfast1202:
  %t3246 = icmp eq i64 %t3233, 784
  %t3247 = select i1 %t3246, i64 257, i64 1
  br label %fixmerge1204
fixslow1203:
  %t3248 = call i64 @rt_num_eq(i64 %t3233, i64 784)
  br label %fixmerge1204
fixmerge1204:
  %t3249 = phi i64 [ %t3247, %fixfast1202 ], [ %t3248, %fixslow1203 ]
  %t3250 = icmp ne i64 %t3249, 1
  br i1 %t3250, label %then1205, label %else1206
then1205:
  %t3251 = call i64 @rt_integer_to_char(i64 64)
  ret i64 %t3251
else1206:
  %t3252 = or i64 %t3233, 880
  %t3253 = and i64 %t3252, 7
  %t3254 = icmp eq i64 %t3253, 0
  br i1 %t3254, label %fixfast1207, label %fixslow1208
fixfast1207:
  %t3255 = icmp eq i64 %t3233, 880
  %t3256 = select i1 %t3255, i64 257, i64 1
  br label %fixmerge1209
fixslow1208:
  %t3257 = call i64 @rt_num_eq(i64 %t3233, i64 880)
  br label %fixmerge1209
fixmerge1209:
  %t3258 = phi i64 [ %t3256, %fixfast1207 ], [ %t3257, %fixslow1208 ]
  %t3259 = icmp ne i64 %t3258, 1
  br i1 %t3259, label %then1210, label %else1211
then1210:
  %t3260 = call i64 @rt_integer_to_char(i64 80)
  ret i64 %t3260
else1211:
  %t3261 = or i64 %t3233, 928
  %t3262 = and i64 %t3261, 7
  %t3263 = icmp eq i64 %t3262, 0
  br i1 %t3263, label %fixfast1212, label %fixslow1213
fixfast1212:
  %t3264 = icmp eq i64 %t3233, 928
  %t3265 = select i1 %t3264, i64 257, i64 1
  br label %fixmerge1214
fixslow1213:
  %t3266 = call i64 @rt_num_eq(i64 %t3233, i64 928)
  br label %fixmerge1214
fixmerge1214:
  %t3267 = phi i64 [ %t3265, %fixfast1212 ], [ %t3266, %fixslow1213 ]
  %t3268 = icmp ne i64 %t3267, 1
  br i1 %t3268, label %then1215, label %else1216
then1215:
  %t3269 = call i64 @rt_integer_to_char(i64 72)
  ret i64 %t3269
else1216:
  %t3270 = or i64 %t3233, 912
  %t3271 = and i64 %t3270, 7
  %t3272 = icmp eq i64 %t3271, 0
  br i1 %t3272, label %fixfast1217, label %fixslow1218
fixfast1217:
  %t3273 = icmp eq i64 %t3233, 912
  %t3274 = select i1 %t3273, i64 257, i64 1
  br label %fixmerge1219
fixslow1218:
  %t3275 = call i64 @rt_num_eq(i64 %t3233, i64 912)
  br label %fixmerge1219
fixmerge1219:
  %t3276 = phi i64 [ %t3274, %fixfast1217 ], [ %t3275, %fixslow1218 ]
  %t3277 = icmp ne i64 %t3276, 1
  br i1 %t3277, label %then1220, label %else1221
then1220:
  %t3278 = call i64 @rt_integer_to_char(i64 104)
  ret i64 %t3278
else1221:
  ret i64 %a0
}

define fastcc i64 @"emit.internal:code:rd-intraline"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3282 = icmp eq i64 %argc, 3
  br i1 %t3282, label %argok1223, label %arityerr1222
arityerr1222:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.190)
  unreachable
argok1223:
  %t3283 = or i64 %a2, %a1
  %t3284 = and i64 %t3283, 7
  %t3285 = icmp eq i64 %t3284, 0
  br i1 %t3285, label %fixfast1224, label %fixslow1225
fixfast1224:
  %t3286 = icmp slt i64 %a2, %a1
  %t3287 = select i1 %t3286, i64 257, i64 1
  br label %fixmerge1226
fixslow1225:
  %t3288 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1226
fixmerge1226:
  %t3289 = phi i64 [ %t3287, %fixfast1224 ], [ %t3288, %fixslow1225 ]
  %t3290 = icmp ne i64 %t3289, 1
  br i1 %t3290, label %then1227, label %else1228
then1227:
  %t3291 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t3292 = call i64 @rt_char_to_integer(i64 %t3291)
  %t3293 = or i64 %t3292, 256
  %t3294 = and i64 %t3293, 7
  %t3295 = icmp eq i64 %t3294, 0
  br i1 %t3295, label %fixfast1229, label %fixslow1230
fixfast1229:
  %t3296 = icmp eq i64 %t3292, 256
  %t3297 = select i1 %t3296, i64 257, i64 1
  br label %fixmerge1231
fixslow1230:
  %t3298 = call i64 @rt_num_eq(i64 %t3292, i64 256)
  br label %fixmerge1231
fixmerge1231:
  %t3299 = phi i64 [ %t3297, %fixfast1229 ], [ %t3298, %fixslow1230 ]
  %t3300 = icmp ne i64 %t3299, 1
  br i1 %t3300, label %then1232, label %else1233
then1232:
  br label %merge1234
else1233:
  %t3301 = or i64 %t3292, 72
  %t3302 = and i64 %t3301, 7
  %t3303 = icmp eq i64 %t3302, 0
  br i1 %t3303, label %fixfast1235, label %fixslow1236
fixfast1235:
  %t3304 = icmp eq i64 %t3292, 72
  %t3305 = select i1 %t3304, i64 257, i64 1
  br label %fixmerge1237
fixslow1236:
  %t3306 = call i64 @rt_num_eq(i64 %t3292, i64 72)
  br label %fixmerge1237
fixmerge1237:
  %t3307 = phi i64 [ %t3305, %fixfast1235 ], [ %t3306, %fixslow1236 ]
  br label %merge1234
merge1234:
  %t3308 = phi i64 [ 257, %then1232 ], [ %t3307, %fixmerge1237 ]
  %t3309 = icmp ne i64 %t3308, 1
  br i1 %t3309, label %then1238, label %else1239
then1238:
  %t3310 = or i64 %a2, 8
  %t3311 = and i64 %t3310, 7
  %t3312 = icmp eq i64 %t3311, 0
  br i1 %t3312, label %fixfast1240, label %fixslow1241
fixfast1240:
  %t3313 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3314 = extractvalue {i64, i1} %t3313, 0
  %t3315 = extractvalue {i64, i1} %t3313, 1
  br i1 %t3315, label %fixslow1241, label %fixmerge1242
fixslow1241:
  %t3316 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1242
fixmerge1242:
  %t3317 = phi i64 [ %t3314, %fixfast1240 ], [ %t3316, %fixslow1241 ]
  %t3318 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3318)
  %t3319 = and i64 %t3318, -8
  %t3320 = inttoptr i64 %t3319 to ptr
  %t3321 = load i64, ptr %t3320
  %t3322 = inttoptr i64 %t3321 to ptr
  %t3323 = musttail call fastcc i64 %t3322(i64 %t3318, i64 3, i64 %a0, i64 %a1, i64 %t3317, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3323
else1239:
  ret i64 %a2
else1228:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-line-continuation"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3327 = icmp eq i64 %argc, 3
  br i1 %t3327, label %argok1244, label %arityerr1243
arityerr1243:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.192)
  unreachable
argok1244:
  %t3328 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3328)
  %t3329 = and i64 %t3328, -8
  %t3330 = inttoptr i64 %t3329 to ptr
  %t3331 = load i64, ptr %t3330
  %t3332 = inttoptr i64 %t3331 to ptr
  %t3333 = call fastcc i64%t3332(i64 %t3328, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3334 = or i64 %t3333, %a1
  %t3335 = and i64 %t3334, 7
  %t3336 = icmp eq i64 %t3335, 0
  br i1 %t3336, label %fixfast1245, label %fixslow1246
fixfast1245:
  %t3337 = icmp slt i64 %t3333, %a1
  %t3338 = select i1 %t3337, i64 257, i64 1
  br label %fixmerge1247
fixslow1246:
  %t3339 = call i64 @rt_lt(i64 %t3333, i64 %a1)
  br label %fixmerge1247
fixmerge1247:
  %t3340 = phi i64 [ %t3338, %fixfast1245 ], [ %t3339, %fixslow1246 ]
  %t3341 = icmp ne i64 %t3340, 1
  br i1 %t3341, label %then1248, label %else1249
then1248:
  %t3342 = call i64 @rt_string_ref(i64 %a0, i64 %t3333)
  %t3343 = call i64 @rt_char_to_integer(i64 %t3342)
  %t3344 = or i64 %t3343, 80
  %t3345 = and i64 %t3344, 7
  %t3346 = icmp eq i64 %t3345, 0
  br i1 %t3346, label %fixfast1250, label %fixslow1251
fixfast1250:
  %t3347 = icmp eq i64 %t3343, 80
  %t3348 = select i1 %t3347, i64 257, i64 1
  br label %fixmerge1252
fixslow1251:
  %t3349 = call i64 @rt_num_eq(i64 %t3343, i64 80)
  br label %fixmerge1252
fixmerge1252:
  %t3350 = phi i64 [ %t3348, %fixfast1250 ], [ %t3349, %fixslow1251 ]
  %t3351 = icmp ne i64 %t3350, 1
  br i1 %t3351, label %then1253, label %else1254
then1253:
  %t3352 = or i64 %t3333, 8
  %t3353 = and i64 %t3352, 7
  %t3354 = icmp eq i64 %t3353, 0
  br i1 %t3354, label %fixfast1255, label %fixslow1256
fixfast1255:
  %t3355 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3333, i64 8)
  %t3356 = extractvalue {i64, i1} %t3355, 0
  %t3357 = extractvalue {i64, i1} %t3355, 1
  br i1 %t3357, label %fixslow1256, label %fixmerge1257
fixslow1256:
  %t3358 = call i64 @rt_add(i64 %t3333, i64 8)
  br label %fixmerge1257
fixmerge1257:
  %t3359 = phi i64 [ %t3356, %fixfast1255 ], [ %t3358, %fixslow1256 ]
  %t3360 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3360)
  %t3361 = and i64 %t3360, -8
  %t3362 = inttoptr i64 %t3361 to ptr
  %t3363 = load i64, ptr %t3362
  %t3364 = inttoptr i64 %t3363 to ptr
  %t3365 = musttail call fastcc i64 %t3364(i64 %t3360, i64 3, i64 %a0, i64 %a1, i64 %t3359, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3365
else1254:
  %t3366 = or i64 %t3343, 104
  %t3367 = and i64 %t3366, 7
  %t3368 = icmp eq i64 %t3367, 0
  br i1 %t3368, label %fixfast1258, label %fixslow1259
fixfast1258:
  %t3369 = icmp eq i64 %t3343, 104
  %t3370 = select i1 %t3369, i64 257, i64 1
  br label %fixmerge1260
fixslow1259:
  %t3371 = call i64 @rt_num_eq(i64 %t3343, i64 104)
  br label %fixmerge1260
fixmerge1260:
  %t3372 = phi i64 [ %t3370, %fixfast1258 ], [ %t3371, %fixslow1259 ]
  %t3373 = icmp ne i64 %t3372, 1
  br i1 %t3373, label %then1261, label %else1262
then1261:
  %t3374 = or i64 %t3333, 8
  %t3375 = and i64 %t3374, 7
  %t3376 = icmp eq i64 %t3375, 0
  br i1 %t3376, label %fixfast1263, label %fixslow1264
fixfast1263:
  %t3377 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3333, i64 8)
  %t3378 = extractvalue {i64, i1} %t3377, 0
  %t3379 = extractvalue {i64, i1} %t3377, 1
  br i1 %t3379, label %fixslow1264, label %fixmerge1265
fixslow1264:
  %t3380 = call i64 @rt_add(i64 %t3333, i64 8)
  br label %fixmerge1265
fixmerge1265:
  %t3381 = phi i64 [ %t3378, %fixfast1263 ], [ %t3380, %fixslow1264 ]
  %t3382 = or i64 %t3381, %a1
  %t3383 = and i64 %t3382, 7
  %t3384 = icmp eq i64 %t3383, 0
  br i1 %t3384, label %fixfast1266, label %fixslow1267
fixfast1266:
  %t3385 = icmp slt i64 %t3381, %a1
  %t3386 = select i1 %t3385, i64 257, i64 1
  br label %fixmerge1268
fixslow1267:
  %t3387 = call i64 @rt_lt(i64 %t3381, i64 %a1)
  br label %fixmerge1268
fixmerge1268:
  %t3388 = phi i64 [ %t3386, %fixfast1266 ], [ %t3387, %fixslow1267 ]
  %t3389 = icmp ne i64 %t3388, 1
  br i1 %t3389, label %then1269, label %else1270
then1269:
  %t3390 = or i64 %t3333, 8
  %t3391 = and i64 %t3390, 7
  %t3392 = icmp eq i64 %t3391, 0
  br i1 %t3392, label %fixfast1272, label %fixslow1273
fixfast1272:
  %t3393 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3333, i64 8)
  %t3394 = extractvalue {i64, i1} %t3393, 0
  %t3395 = extractvalue {i64, i1} %t3393, 1
  br i1 %t3395, label %fixslow1273, label %fixmerge1274
fixslow1273:
  %t3396 = call i64 @rt_add(i64 %t3333, i64 8)
  br label %fixmerge1274
fixmerge1274:
  %t3397 = phi i64 [ %t3394, %fixfast1272 ], [ %t3396, %fixslow1273 ]
  %t3398 = call i64 @rt_string_ref(i64 %a0, i64 %t3397)
  %t3399 = call i64 @rt_char_to_integer(i64 %t3398)
  %t3400 = or i64 %t3399, 80
  %t3401 = and i64 %t3400, 7
  %t3402 = icmp eq i64 %t3401, 0
  br i1 %t3402, label %fixfast1275, label %fixslow1276
fixfast1275:
  %t3403 = icmp eq i64 %t3399, 80
  %t3404 = select i1 %t3403, i64 257, i64 1
  br label %fixmerge1277
fixslow1276:
  %t3405 = call i64 @rt_num_eq(i64 %t3399, i64 80)
  br label %fixmerge1277
fixmerge1277:
  %t3406 = phi i64 [ %t3404, %fixfast1275 ], [ %t3405, %fixslow1276 ]
  %t3407 = icmp ne i64 %t3406, 1
  br i1 %t3407, label %then1278, label %else1279
then1278:
  %t3408 = or i64 %t3333, 16
  %t3409 = and i64 %t3408, 7
  %t3410 = icmp eq i64 %t3409, 0
  br i1 %t3410, label %fixfast1281, label %fixslow1282
fixfast1281:
  %t3411 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3333, i64 16)
  %t3412 = extractvalue {i64, i1} %t3411, 0
  %t3413 = extractvalue {i64, i1} %t3411, 1
  br i1 %t3413, label %fixslow1282, label %fixmerge1283
fixslow1282:
  %t3414 = call i64 @rt_add(i64 %t3333, i64 16)
  br label %fixmerge1283
fixmerge1283:
  %t3415 = phi i64 [ %t3412, %fixfast1281 ], [ %t3414, %fixslow1282 ]
  br label %merge1280
else1279:
  %t3416 = or i64 %t3333, 8
  %t3417 = and i64 %t3416, 7
  %t3418 = icmp eq i64 %t3417, 0
  br i1 %t3418, label %fixfast1284, label %fixslow1285
fixfast1284:
  %t3419 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3333, i64 8)
  %t3420 = extractvalue {i64, i1} %t3419, 0
  %t3421 = extractvalue {i64, i1} %t3419, 1
  br i1 %t3421, label %fixslow1285, label %fixmerge1286
fixslow1285:
  %t3422 = call i64 @rt_add(i64 %t3333, i64 8)
  br label %fixmerge1286
fixmerge1286:
  %t3423 = phi i64 [ %t3420, %fixfast1284 ], [ %t3422, %fixslow1285 ]
  br label %merge1280
merge1280:
  %t3424 = phi i64 [ %t3415, %fixmerge1283 ], [ %t3423, %fixmerge1286 ]
  br label %merge1271
else1270:
  %t3425 = or i64 %t3333, 8
  %t3426 = and i64 %t3425, 7
  %t3427 = icmp eq i64 %t3426, 0
  br i1 %t3427, label %fixfast1287, label %fixslow1288
fixfast1287:
  %t3428 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3333, i64 8)
  %t3429 = extractvalue {i64, i1} %t3428, 0
  %t3430 = extractvalue {i64, i1} %t3428, 1
  br i1 %t3430, label %fixslow1288, label %fixmerge1289
fixslow1288:
  %t3431 = call i64 @rt_add(i64 %t3333, i64 8)
  br label %fixmerge1289
fixmerge1289:
  %t3432 = phi i64 [ %t3429, %fixfast1287 ], [ %t3431, %fixslow1288 ]
  br label %merge1271
merge1271:
  %t3433 = phi i64 [ %t3424, %merge1280 ], [ %t3432, %fixmerge1289 ]
  %t3434 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3434)
  %t3435 = and i64 %t3434, -8
  %t3436 = inttoptr i64 %t3435 to ptr
  %t3437 = load i64, ptr %t3436
  %t3438 = inttoptr i64 %t3437 to ptr
  %t3439 = musttail call fastcc i64 %t3438(i64 %t3434, i64 3, i64 %a0, i64 %a1, i64 %t3433, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3439
else1262:
  ret i64 1
else1249:
  ret i64 1
}

define fastcc i64 @"emit.internal:code_1115"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3443 = icmp eq i64 %argc, 2
  br i1 %t3443, label %argok1291, label %arityerr1290
arityerr1290:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.194)
  unreachable
argok1291:
  %t3444 = and i64 %self, -8
  %t3445 = inttoptr i64 %t3444 to ptr
  %t3446 = getelementptr i64, ptr %t3445, i64 1
  %t3447 = load i64, ptr %t3446
  %t3448 = or i64 %a0, %t3447
  %t3449 = and i64 %t3448, 7
  %t3450 = icmp eq i64 %t3449, 0
  br i1 %t3450, label %fixfast1292, label %fixslow1293
fixfast1292:
  %t3451 = icmp slt i64 %a0, %t3447
  %t3452 = select i1 %t3451, i64 257, i64 1
  br label %fixmerge1294
fixslow1293:
  %t3453 = call i64 @rt_lt(i64 %a0, i64 %t3447)
  br label %fixmerge1294
fixmerge1294:
  %t3454 = phi i64 [ %t3452, %fixfast1292 ], [ %t3453, %fixslow1293 ]
  %t3455 = icmp ne i64 %t3454, 1
  br i1 %t3455, label %then1295, label %else1296
then1295:
  %t3456 = and i64 %self, -8
  %t3457 = inttoptr i64 %t3456 to ptr
  %t3458 = getelementptr i64, ptr %t3457, i64 2
  %t3459 = load i64, ptr %t3458
  %t3460 = call i64 @rt_string_ref(i64 %t3459, i64 %a0)
  %t3461 = call i64 @rt_char_to_integer(i64 %t3460)
  %t3462 = or i64 %t3461, 272
  %t3463 = and i64 %t3462, 7
  %t3464 = icmp eq i64 %t3463, 0
  br i1 %t3464, label %fixfast1297, label %fixslow1298
fixfast1297:
  %t3465 = icmp eq i64 %t3461, 272
  %t3466 = select i1 %t3465, i64 257, i64 1
  br label %fixmerge1299
fixslow1298:
  %t3467 = call i64 @rt_num_eq(i64 %t3461, i64 272)
  br label %fixmerge1299
fixmerge1299:
  %t3468 = phi i64 [ %t3466, %fixfast1297 ], [ %t3467, %fixslow1298 ]
  %t3469 = icmp ne i64 %t3468, 1
  br i1 %t3469, label %then1300, label %else1301
then1300:
  %t3470 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t3470)
  %t3471 = and i64 %t3470, -8
  %t3472 = inttoptr i64 %t3471 to ptr
  %t3473 = load i64, ptr %t3472
  %t3474 = inttoptr i64 %t3473 to ptr
  %t3475 = call fastcc i64%t3474(i64 %t3470, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3476 = call i64 @rt_list_to_string(i64 %t3475)
  %t3477 = or i64 %a0, 8
  %t3478 = and i64 %t3477, 7
  %t3479 = icmp eq i64 %t3478, 0
  br i1 %t3479, label %fixfast1302, label %fixslow1303
fixfast1302:
  %t3480 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3481 = extractvalue {i64, i1} %t3480, 0
  %t3482 = extractvalue {i64, i1} %t3480, 1
  br i1 %t3482, label %fixslow1303, label %fixmerge1304
fixslow1303:
  %t3483 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1304
fixmerge1304:
  %t3484 = phi i64 [ %t3481, %fixfast1302 ], [ %t3483, %fixslow1303 ]
  %t3485 = call i64 @rt_cons(i64 %t3476, i64 %t3484)
  ret i64 %t3485
else1301:
  %t3486 = or i64 %t3461, 736
  %t3487 = and i64 %t3486, 7
  %t3488 = icmp eq i64 %t3487, 0
  br i1 %t3488, label %fixfast1305, label %fixslow1306
fixfast1305:
  %t3489 = icmp eq i64 %t3461, 736
  %t3490 = select i1 %t3489, i64 257, i64 1
  br label %fixmerge1307
fixslow1306:
  %t3491 = call i64 @rt_num_eq(i64 %t3461, i64 736)
  br label %fixmerge1307
fixmerge1307:
  %t3492 = phi i64 [ %t3490, %fixfast1305 ], [ %t3491, %fixslow1306 ]
  %t3493 = icmp ne i64 %t3492, 1
  br i1 %t3493, label %then1308, label %else1309
then1308:
  %t3494 = and i64 %self, -8
  %t3495 = inttoptr i64 %t3494 to ptr
  %t3496 = getelementptr i64, ptr %t3495, i64 1
  %t3497 = load i64, ptr %t3496
  %t3498 = or i64 %a0, 8
  %t3499 = and i64 %t3498, 7
  %t3500 = icmp eq i64 %t3499, 0
  br i1 %t3500, label %fixfast1310, label %fixslow1311
fixfast1310:
  %t3501 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3502 = extractvalue {i64, i1} %t3501, 0
  %t3503 = extractvalue {i64, i1} %t3501, 1
  br i1 %t3503, label %fixslow1311, label %fixmerge1312
fixslow1311:
  %t3504 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1312
fixmerge1312:
  %t3505 = phi i64 [ %t3502, %fixfast1310 ], [ %t3504, %fixslow1311 ]
  %t3506 = or i64 %t3497, %t3505
  %t3507 = and i64 %t3506, 7
  %t3508 = icmp eq i64 %t3507, 0
  br i1 %t3508, label %fixfast1313, label %fixslow1314
fixfast1313:
  %t3509 = icmp slt i64 %t3497, %t3505
  %t3510 = select i1 %t3509, i64 257, i64 1
  br label %fixmerge1315
fixslow1314:
  %t3511 = call i64 @rt_lt(i64 %t3497, i64 %t3505)
  br label %fixmerge1315
fixmerge1315:
  %t3512 = phi i64 [ %t3510, %fixfast1313 ], [ %t3511, %fixslow1314 ]
  %t3513 = icmp ne i64 %t3512, 1
  br i1 %t3513, label %then1316, label %else1317
then1316:
  br label %merge1318
else1317:
  %t3514 = or i64 %t3497, %t3505
  %t3515 = and i64 %t3514, 7
  %t3516 = icmp eq i64 %t3515, 0
  br i1 %t3516, label %fixfast1319, label %fixslow1320
fixfast1319:
  %t3517 = icmp eq i64 %t3497, %t3505
  %t3518 = select i1 %t3517, i64 257, i64 1
  br label %fixmerge1321
fixslow1320:
  %t3519 = call i64 @rt_num_eq(i64 %t3497, i64 %t3505)
  br label %fixmerge1321
fixmerge1321:
  %t3520 = phi i64 [ %t3518, %fixfast1319 ], [ %t3519, %fixslow1320 ]
  br label %merge1318
merge1318:
  %t3521 = phi i64 [ 257, %then1316 ], [ %t3520, %fixmerge1321 ]
  %t3522 = icmp ne i64 %t3521, 1
  br i1 %t3522, label %then1322, label %else1323
then1322:
  %t3523 = load i64, ptr @.sym.slot.196
  %t3524 = icmp eq i64 %t3523, 0
  br i1 %t3524, label %intern1324, label %interned1325
intern1324:
  %t3525 = call i64 @rt_intern(ptr @.str.sym.195)
  store i64 %t3525, ptr @.sym.slot.196
  br label %interned1325
interned1325:
  %t3526 = phi i64 [ %t3523, %then1322 ], [ %t3525, %intern1324 ]
  %t3527 = and i64 %self, -8
  %t3528 = inttoptr i64 %t3527 to ptr
  %t3529 = getelementptr i64, ptr %t3528, i64 3
  %t3530 = load i64, ptr %t3529
  %t3531 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3531)
  %t3532 = and i64 %t3531, -8
  %t3533 = inttoptr i64 %t3532 to ptr
  %t3534 = load i64, ptr %t3533
  %t3535 = inttoptr i64 %t3534 to ptr
  %t3536 = musttail call fastcc i64 %t3535(i64 %t3531, i64 2, i64 %t3526, i64 %t3530, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3536
else1323:
  %t3537 = and i64 %self, -8
  %t3538 = inttoptr i64 %t3537 to ptr
  %t3539 = getelementptr i64, ptr %t3538, i64 2
  %t3540 = load i64, ptr %t3539
  %t3541 = or i64 %a0, 8
  %t3542 = and i64 %t3541, 7
  %t3543 = icmp eq i64 %t3542, 0
  br i1 %t3543, label %fixfast1326, label %fixslow1327
fixfast1326:
  %t3544 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3545 = extractvalue {i64, i1} %t3544, 0
  %t3546 = extractvalue {i64, i1} %t3544, 1
  br i1 %t3546, label %fixslow1327, label %fixmerge1328
fixslow1327:
  %t3547 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1328
fixmerge1328:
  %t3548 = phi i64 [ %t3545, %fixfast1326 ], [ %t3547, %fixslow1327 ]
  %t3549 = call i64 @rt_string_ref(i64 %t3540, i64 %t3548)
  %t3550 = and i64 %self, -8
  %t3551 = inttoptr i64 %t3550 to ptr
  %t3552 = getelementptr i64, ptr %t3551, i64 2
  %t3553 = load i64, ptr %t3552
  %t3554 = and i64 %self, -8
  %t3555 = inttoptr i64 %t3554 to ptr
  %t3556 = getelementptr i64, ptr %t3555, i64 1
  %t3557 = load i64, ptr %t3556
  %t3558 = or i64 %a0, 8
  %t3559 = and i64 %t3558, 7
  %t3560 = icmp eq i64 %t3559, 0
  br i1 %t3560, label %fixfast1329, label %fixslow1330
fixfast1329:
  %t3561 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3562 = extractvalue {i64, i1} %t3561, 0
  %t3563 = extractvalue {i64, i1} %t3561, 1
  br i1 %t3563, label %fixslow1330, label %fixmerge1331
fixslow1330:
  %t3564 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1331
fixmerge1331:
  %t3565 = phi i64 [ %t3562, %fixfast1329 ], [ %t3564, %fixslow1330 ]
  %t3566 = load i64, ptr @"emit.internal:rd-line-continuation"
  call void @rt_check_callable(i64 %t3566)
  %t3567 = and i64 %t3566, -8
  %t3568 = inttoptr i64 %t3567 to ptr
  %t3569 = load i64, ptr %t3568
  %t3570 = inttoptr i64 %t3569 to ptr
  %t3571 = call fastcc i64%t3570(i64 %t3566, i64 3, i64 %t3553, i64 %t3557, i64 %t3565, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3572 = icmp ne i64 %t3571, 1
  br i1 %t3572, label %then1332, label %else1333
then1332:
  %t3573 = musttail call fastcc i64 @"emit.internal:code_1115"(i64 %self, i64 2, i64 %t3571, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3573
else1333:
  %t3574 = call i64 @rt_char_to_integer(i64 %t3549)
  %t3575 = or i64 %t3574, 960
  %t3576 = and i64 %t3575, 7
  %t3577 = icmp eq i64 %t3576, 0
  br i1 %t3577, label %fixfast1334, label %fixslow1335
fixfast1334:
  %t3578 = icmp eq i64 %t3574, 960
  %t3579 = select i1 %t3578, i64 257, i64 1
  br label %fixmerge1336
fixslow1335:
  %t3580 = call i64 @rt_num_eq(i64 %t3574, i64 960)
  br label %fixmerge1336
fixmerge1336:
  %t3581 = phi i64 [ %t3579, %fixfast1334 ], [ %t3580, %fixslow1335 ]
  %t3582 = icmp ne i64 %t3581, 1
  br i1 %t3582, label %then1337, label %else1338
then1337:
  %t3583 = and i64 %self, -8
  %t3584 = inttoptr i64 %t3583 to ptr
  %t3585 = getelementptr i64, ptr %t3584, i64 2
  %t3586 = load i64, ptr %t3585
  %t3587 = and i64 %self, -8
  %t3588 = inttoptr i64 %t3587 to ptr
  %t3589 = getelementptr i64, ptr %t3588, i64 1
  %t3590 = load i64, ptr %t3589
  %t3591 = or i64 %a0, 16
  %t3592 = and i64 %t3591, 7
  %t3593 = icmp eq i64 %t3592, 0
  br i1 %t3593, label %fixfast1339, label %fixslow1340
fixfast1339:
  %t3594 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 16)
  %t3595 = extractvalue {i64, i1} %t3594, 0
  %t3596 = extractvalue {i64, i1} %t3594, 1
  br i1 %t3596, label %fixslow1340, label %fixmerge1341
fixslow1340:
  %t3597 = call i64 @rt_add(i64 %a0, i64 16)
  br label %fixmerge1341
fixmerge1341:
  %t3598 = phi i64 [ %t3595, %fixfast1339 ], [ %t3597, %fixslow1340 ]
  %t3599 = load i64, ptr @"emit.internal:rd-hex"
  call void @rt_check_callable(i64 %t3599)
  %t3600 = and i64 %t3599, -8
  %t3601 = inttoptr i64 %t3600 to ptr
  %t3602 = load i64, ptr %t3601
  %t3603 = inttoptr i64 %t3602 to ptr
  %t3604 = call fastcc i64%t3603(i64 %t3599, i64 4, i64 %t3586, i64 %t3590, i64 %t3598, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3605 = call i64 @rt_cdr(i64 %t3604)
  %t3606 = call i64 @rt_car(i64 %t3604)
  %t3607 = call i64 @rt_integer_to_char(i64 %t3606)
  %t3608 = call i64 @rt_cons(i64 %t3607, i64 %a1)
  %t3609 = musttail call fastcc i64 @"emit.internal:code_1115"(i64 %self, i64 2, i64 %t3605, i64 %t3608, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3609
else1338:
  %t3610 = or i64 %a0, 16
  %t3611 = and i64 %t3610, 7
  %t3612 = icmp eq i64 %t3611, 0
  br i1 %t3612, label %fixfast1342, label %fixslow1343
fixfast1342:
  %t3613 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 16)
  %t3614 = extractvalue {i64, i1} %t3613, 0
  %t3615 = extractvalue {i64, i1} %t3613, 1
  br i1 %t3615, label %fixslow1343, label %fixmerge1344
fixslow1343:
  %t3616 = call i64 @rt_add(i64 %a0, i64 16)
  br label %fixmerge1344
fixmerge1344:
  %t3617 = phi i64 [ %t3614, %fixfast1342 ], [ %t3616, %fixslow1343 ]
  %t3618 = load i64, ptr @"emit.internal:rd-str-esc"
  call void @rt_check_callable(i64 %t3618)
  %t3619 = and i64 %t3618, -8
  %t3620 = inttoptr i64 %t3619 to ptr
  %t3621 = load i64, ptr %t3620
  %t3622 = inttoptr i64 %t3621 to ptr
  %t3623 = call fastcc i64%t3622(i64 %t3618, i64 1, i64 %t3549, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3624 = call i64 @rt_cons(i64 %t3623, i64 %a1)
  %t3625 = musttail call fastcc i64 @"emit.internal:code_1115"(i64 %self, i64 2, i64 %t3617, i64 %t3624, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3625
else1309:
  %t3626 = or i64 %a0, 8
  %t3627 = and i64 %t3626, 7
  %t3628 = icmp eq i64 %t3627, 0
  br i1 %t3628, label %fixfast1345, label %fixslow1346
fixfast1345:
  %t3629 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3630 = extractvalue {i64, i1} %t3629, 0
  %t3631 = extractvalue {i64, i1} %t3629, 1
  br i1 %t3631, label %fixslow1346, label %fixmerge1347
fixslow1346:
  %t3632 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1347
fixmerge1347:
  %t3633 = phi i64 [ %t3630, %fixfast1345 ], [ %t3632, %fixslow1346 ]
  %t3634 = call i64 @rt_cons(i64 %t3460, i64 %a1)
  %t3635 = musttail call fastcc i64 @"emit.internal:code_1115"(i64 %self, i64 2, i64 %t3633, i64 %t3634, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3635
else1296:
  %t3636 = load i64, ptr @.sym.slot.196
  %t3637 = icmp eq i64 %t3636, 0
  br i1 %t3637, label %intern1348, label %interned1349
intern1348:
  %t3638 = call i64 @rt_intern(ptr @.str.sym.195)
  store i64 %t3638, ptr @.sym.slot.196
  br label %interned1349
interned1349:
  %t3639 = phi i64 [ %t3636, %else1296 ], [ %t3638, %intern1348 ]
  %t3640 = and i64 %self, -8
  %t3641 = inttoptr i64 %t3640 to ptr
  %t3642 = getelementptr i64, ptr %t3641, i64 3
  %t3643 = load i64, ptr %t3642
  %t3644 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3644)
  %t3645 = and i64 %t3644, -8
  %t3646 = inttoptr i64 %t3645 to ptr
  %t3647 = load i64, ptr %t3646
  %t3648 = inttoptr i64 %t3647 to ptr
  %t3649 = musttail call fastcc i64 %t3648(i64 %t3644, i64 2, i64 %t3639, i64 %t3643, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3649
}

define fastcc i64 @"emit.internal:code:rd-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3650 = icmp eq i64 %argc, 4
  br i1 %t3650, label %argok1351, label %arityerr1350
arityerr1350:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.198)
  unreachable
argok1351:
  %t3651 = call ptr @rt_alloc_words(i64 5)
  %t3652 = ptrtoint ptr %t3651 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1115" to i64), ptr %t3651
  %t3653 = or i64 %t3652, 4
  %t3654 = getelementptr i64, ptr %t3651, i64 1
  store i64 %a1, ptr %t3654
  %t3655 = getelementptr i64, ptr %t3651, i64 2
  store i64 %a0, ptr %t3655
  %t3656 = getelementptr i64, ptr %t3651, i64 3
  store i64 %a3, ptr %t3656
  %t3657 = getelementptr i64, ptr %t3651, i64 4
  store i64 %t3653, ptr %t3657
  %t3658 = musttail call fastcc i64 @"emit.internal:code_1115"(i64 %t3653, i64 2, i64 %a2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3658
}

define fastcc i64 @"emit.internal:code_1124"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3662 = icmp eq i64 %argc, 1
  br i1 %t3662, label %argok1353, label %arityerr1352
arityerr1352:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.200)
  unreachable
argok1353:
  %t3663 = call i64 @rt_null_p(i64 %a0)
  %t3664 = icmp ne i64 %t3663, 1
  br i1 %t3664, label %then1354, label %else1355
then1354:
  ret i64 1
else1355:
  %t3665 = and i64 %self, -8
  %t3666 = inttoptr i64 %t3665 to ptr
  %t3667 = getelementptr i64, ptr %t3666, i64 1
  %t3668 = load i64, ptr %t3667
  %t3669 = call i64 @rt_car(i64 %a0)
  %t3670 = call i64 @rt_car(i64 %t3669)
  %t3671 = or i64 %t3668, %t3670
  %t3672 = and i64 %t3671, 7
  %t3673 = icmp eq i64 %t3672, 0
  br i1 %t3673, label %fixfast1356, label %fixslow1357
fixfast1356:
  %t3674 = icmp eq i64 %t3668, %t3670
  %t3675 = select i1 %t3674, i64 257, i64 1
  br label %fixmerge1358
fixslow1357:
  %t3676 = call i64 @rt_num_eq(i64 %t3668, i64 %t3670)
  br label %fixmerge1358
fixmerge1358:
  %t3677 = phi i64 [ %t3675, %fixfast1356 ], [ %t3676, %fixslow1357 ]
  %t3678 = icmp ne i64 %t3677, 1
  br i1 %t3678, label %then1359, label %else1360
then1359:
  %t3679 = call i64 @rt_car(i64 %a0)
  ret i64 %t3679
else1360:
  %t3680 = call i64 @rt_cdr(i64 %a0)
  %t3681 = musttail call fastcc i64 @"emit.internal:code_1124"(i64 %self, i64 1, i64 %t3680, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3681
}

define fastcc i64 @"emit.internal:code:rd-label-find"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3682 = icmp eq i64 %argc, 2
  br i1 %t3682, label %argok1362, label %arityerr1361
arityerr1361:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.202)
  unreachable
argok1362:
  %t3683 = call ptr @rt_alloc_words(i64 3)
  %t3684 = ptrtoint ptr %t3683 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1124" to i64), ptr %t3683
  %t3685 = or i64 %t3684, 4
  %t3686 = getelementptr i64, ptr %t3683, i64 1
  store i64 %a1, ptr %t3686
  %t3687 = getelementptr i64, ptr %t3683, i64 2
  store i64 %t3685, ptr %t3687
  %t3688 = call i64 @rt_vector_ref(i64 %a0, i64 8)
  %t3689 = musttail call fastcc i64 @"emit.internal:code_1124"(i64 %t3685, i64 1, i64 %t3688, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3689
}

define fastcc i64 @"emit.internal:code:rd-label-add!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3693 = icmp eq i64 %argc, 2
  br i1 %t3693, label %argok1364, label %arityerr1363
arityerr1363:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.204)
  unreachable
argok1364:
  %t3694 = load i64, ptr @.sym.slot.206
  %t3695 = icmp eq i64 %t3694, 0
  br i1 %t3695, label %intern1365, label %interned1366
intern1365:
  %t3696 = call i64 @rt_intern(ptr @.str.sym.205)
  store i64 %t3696, ptr @.sym.slot.206
  br label %interned1366
interned1366:
  %t3697 = phi i64 [ %t3694, %argok1364 ], [ %t3696, %intern1365 ]
  %t3698 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t3698)
  %t3699 = and i64 %t3698, -8
  %t3700 = inttoptr i64 %t3699 to ptr
  %t3701 = load i64, ptr %t3700
  %t3702 = inttoptr i64 %t3701 to ptr
  %t3703 = call fastcc i64%t3702(i64 %t3698, i64 2, i64 %t3697, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3704 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t3704)
  %t3705 = and i64 %t3704, -8
  %t3706 = inttoptr i64 %t3705 to ptr
  %t3707 = load i64, ptr %t3706
  %t3708 = inttoptr i64 %t3707 to ptr
  %t3709 = call fastcc i64%t3708(i64 %t3704, i64 1, i64 %t3703, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3710 = call i64 @rt_cons(i64 %a1, i64 %t3709)
  %t3711 = call i64 @rt_vector_ref(i64 %a0, i64 8)
  %t3712 = call i64 @rt_cons(i64 %t3710, i64 %t3711)
  %t3713 = call i64 @rt_vector_set(i64 %a0, i64 8, i64 %t3712)
  ret i64 %t3710
}

define fastcc i64 @"emit.internal:code:rd-placeholder"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3717 = icmp eq i64 %argc, 2
  br i1 %t3717, label %argok1368, label %arityerr1367
arityerr1367:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.208)
  unreachable
argok1368:
  %t3718 = call i64 @rt_vector_ref(i64 %a0, i64 16)
  %t3719 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t3719)
  %t3720 = and i64 %t3719, -8
  %t3721 = inttoptr i64 %t3720 to ptr
  %t3722 = load i64, ptr %t3721
  %t3723 = inttoptr i64 %t3722 to ptr
  %t3724 = call fastcc i64%t3723(i64 %t3719, i64 2, i64 %t3718, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3725 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t3725)
  %t3726 = and i64 %t3725, -8
  %t3727 = inttoptr i64 %t3726 to ptr
  %t3728 = load i64, ptr %t3727
  %t3729 = inttoptr i64 %t3728 to ptr
  %t3730 = musttail call fastcc i64 %t3729(i64 %t3725, i64 1, i64 %t3724, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3730
}

define fastcc i64 @"emit.internal:code:rd-placeholder?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3734 = icmp eq i64 %argc, 2
  br i1 %t3734, label %argok1370, label %arityerr1369
arityerr1369:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.210)
  unreachable
argok1370:
  %t3735 = call i64 @rt_vector_p(i64 %a1)
  %t3736 = icmp ne i64 %t3735, 1
  br i1 %t3736, label %then1371, label %else1372
then1371:
  %t3737 = call i64 @rt_vector_length(i64 %a1)
  %t3738 = or i64 %t3737, 16
  %t3739 = and i64 %t3738, 7
  %t3740 = icmp eq i64 %t3739, 0
  br i1 %t3740, label %fixfast1373, label %fixslow1374
fixfast1373:
  %t3741 = icmp eq i64 %t3737, 16
  %t3742 = select i1 %t3741, i64 257, i64 1
  br label %fixmerge1375
fixslow1374:
  %t3743 = call i64 @rt_num_eq(i64 %t3737, i64 16)
  br label %fixmerge1375
fixmerge1375:
  %t3744 = phi i64 [ %t3742, %fixfast1373 ], [ %t3743, %fixslow1374 ]
  %t3745 = icmp ne i64 %t3744, 1
  br i1 %t3745, label %then1376, label %else1377
then1376:
  %t3746 = call i64 @rt_vector_ref(i64 %a1, i64 0)
  %t3747 = call i64 @rt_vector_ref(i64 %a0, i64 16)
  %t3748 = call i64 @rt_eq_p(i64 %t3746, i64 %t3747)
  ret i64 %t3748
else1377:
  ret i64 1
else1372:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-placeholder-entry"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3752 = icmp eq i64 %argc, 1
  br i1 %t3752, label %argok1379, label %arityerr1378
arityerr1378:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.212)
  unreachable
argok1379:
  %t3753 = call i64 @rt_vector_ref(i64 %a0, i64 8)
  ret i64 %t3753
}

define fastcc i64 @"emit.internal:code:rd-seen?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3757 = icmp eq i64 %argc, 2
  br i1 %t3757, label %argok1381, label %arityerr1380
arityerr1380:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.214)
  unreachable
argok1381:
  %t3758 = call i64 @rt_null_p(i64 %a1)
  %t3759 = icmp ne i64 %t3758, 1
  br i1 %t3759, label %then1382, label %else1383
then1382:
  ret i64 1
else1383:
  %t3760 = call i64 @rt_car(i64 %a1)
  %t3761 = call i64 @rt_eq_p(i64 %a0, i64 %t3760)
  %t3762 = icmp ne i64 %t3761, 1
  br i1 %t3762, label %then1384, label %else1385
then1384:
  ret i64 257
else1385:
  %t3763 = call i64 @rt_cdr(i64 %a1)
  %t3764 = load i64, ptr @"emit.internal:rd-seen?"
  call void @rt_check_callable(i64 %t3764)
  %t3765 = and i64 %t3764, -8
  %t3766 = inttoptr i64 %t3765 to ptr
  %t3767 = load i64, ptr %t3766
  %t3768 = inttoptr i64 %t3767 to ptr
  %t3769 = musttail call fastcc i64 %t3768(i64 %t3764, i64 2, i64 %a0, i64 %t3763, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3769
}

define fastcc i64 @"emit.internal:code:rd-label-scan"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3773 = icmp eq i64 %argc, 3
  br i1 %t3773, label %argok1387, label %arityerr1386
arityerr1386:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.216)
  unreachable
argok1387:
  %t3774 = or i64 %a2, %a1
  %t3775 = and i64 %t3774, 7
  %t3776 = icmp eq i64 %t3775, 0
  br i1 %t3776, label %fixfast1388, label %fixslow1389
fixfast1388:
  %t3777 = icmp slt i64 %a2, %a1
  %t3778 = select i1 %t3777, i64 257, i64 1
  br label %fixmerge1390
fixslow1389:
  %t3779 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1390
fixmerge1390:
  %t3780 = phi i64 [ %t3778, %fixfast1388 ], [ %t3779, %fixslow1389 ]
  %t3781 = icmp ne i64 %t3780, 1
  br i1 %t3781, label %then1391, label %else1392
then1391:
  %t3782 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t3783 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t3783)
  %t3784 = and i64 %t3783, -8
  %t3785 = inttoptr i64 %t3784 to ptr
  %t3786 = load i64, ptr %t3785
  %t3787 = inttoptr i64 %t3786 to ptr
  %t3788 = call fastcc i64%t3787(i64 %t3783, i64 1, i64 %t3782, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1393
else1392:
  br label %merge1393
merge1393:
  %t3789 = phi i64 [ %t3788, %then1391 ], [ 1, %else1392 ]
  %t3790 = icmp ne i64 %t3789, 1
  br i1 %t3790, label %then1394, label %else1395
then1394:
  %t3791 = or i64 %a2, 8
  %t3792 = and i64 %t3791, 7
  %t3793 = icmp eq i64 %t3792, 0
  br i1 %t3793, label %fixfast1396, label %fixslow1397
fixfast1396:
  %t3794 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3795 = extractvalue {i64, i1} %t3794, 0
  %t3796 = extractvalue {i64, i1} %t3794, 1
  br i1 %t3796, label %fixslow1397, label %fixmerge1398
fixslow1397:
  %t3797 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1398
fixmerge1398:
  %t3798 = phi i64 [ %t3795, %fixfast1396 ], [ %t3797, %fixslow1397 ]
  %t3799 = load i64, ptr @"emit.internal:rd-label-scan"
  call void @rt_check_callable(i64 %t3799)
  %t3800 = and i64 %t3799, -8
  %t3801 = inttoptr i64 %t3800 to ptr
  %t3802 = load i64, ptr %t3801
  %t3803 = inttoptr i64 %t3802 to ptr
  %t3804 = musttail call fastcc i64 %t3803(i64 %t3799, i64 3, i64 %a0, i64 %a1, i64 %t3798, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3804
else1395:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code_1165"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3808 = icmp eq i64 %argc, 1
  br i1 %t3808, label %argok1400, label %arityerr1399
arityerr1399:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.218)
  unreachable
argok1400:
  %t3809 = and i64 %self, -8
  %t3810 = inttoptr i64 %t3809 to ptr
  %t3811 = getelementptr i64, ptr %t3810, i64 1
  %t3812 = load i64, ptr %t3811
  %t3813 = or i64 %a0, %t3812
  %t3814 = and i64 %t3813, 7
  %t3815 = icmp eq i64 %t3814, 0
  br i1 %t3815, label %fixfast1401, label %fixslow1402
fixfast1401:
  %t3816 = icmp slt i64 %a0, %t3812
  %t3817 = select i1 %t3816, i64 257, i64 1
  br label %fixmerge1403
fixslow1402:
  %t3818 = call i64 @rt_lt(i64 %a0, i64 %t3812)
  br label %fixmerge1403
fixmerge1403:
  %t3819 = phi i64 [ %t3817, %fixfast1401 ], [ %t3818, %fixslow1402 ]
  %t3820 = icmp ne i64 %t3819, 1
  br i1 %t3820, label %then1404, label %else1405
then1404:
  %t3821 = and i64 %self, -8
  %t3822 = inttoptr i64 %t3821 to ptr
  %t3823 = getelementptr i64, ptr %t3822, i64 2
  %t3824 = load i64, ptr %t3823
  %t3825 = and i64 %self, -8
  %t3826 = inttoptr i64 %t3825 to ptr
  %t3827 = getelementptr i64, ptr %t3826, i64 3
  %t3828 = load i64, ptr %t3827
  %t3829 = and i64 %self, -8
  %t3830 = inttoptr i64 %t3829 to ptr
  %t3831 = getelementptr i64, ptr %t3830, i64 2
  %t3832 = load i64, ptr %t3831
  %t3833 = call i64 @rt_vector_ref(i64 %t3832, i64 %a0)
  %t3834 = and i64 %self, -8
  %t3835 = inttoptr i64 %t3834 to ptr
  %t3836 = getelementptr i64, ptr %t3835, i64 4
  %t3837 = load i64, ptr %t3836
  %t3838 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t3838)
  %t3839 = and i64 %t3838, -8
  %t3840 = inttoptr i64 %t3839 to ptr
  %t3841 = load i64, ptr %t3840
  %t3842 = inttoptr i64 %t3841 to ptr
  %t3843 = call fastcc i64%t3842(i64 %t3838, i64 3, i64 %t3828, i64 %t3833, i64 %t3837, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3844 = call i64 @rt_vector_set(i64 %t3824, i64 %a0, i64 %t3843)
  %t3845 = or i64 %a0, 8
  %t3846 = and i64 %t3845, 7
  %t3847 = icmp eq i64 %t3846, 0
  br i1 %t3847, label %fixfast1406, label %fixslow1407
fixfast1406:
  %t3848 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3849 = extractvalue {i64, i1} %t3848, 0
  %t3850 = extractvalue {i64, i1} %t3848, 1
  br i1 %t3850, label %fixslow1407, label %fixmerge1408
fixslow1407:
  %t3851 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1408
fixmerge1408:
  %t3852 = phi i64 [ %t3849, %fixfast1406 ], [ %t3851, %fixslow1407 ]
  %t3853 = musttail call fastcc i64 @"emit.internal:code_1165"(i64 %self, i64 1, i64 %t3852, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3853
else1405:
  %t3854 = and i64 %self, -8
  %t3855 = inttoptr i64 %t3854 to ptr
  %t3856 = getelementptr i64, ptr %t3855, i64 2
  %t3857 = load i64, ptr %t3856
  ret i64 %t3857
}

define fastcc i64 @"emit.internal:code:rd-resolve"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3858 = icmp eq i64 %argc, 3
  br i1 %t3858, label %argok1410, label %arityerr1409
arityerr1409:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.220)
  unreachable
argok1410:
  %t3859 = load i64, ptr @"emit.internal:rd-placeholder?"
  call void @rt_check_callable(i64 %t3859)
  %t3860 = and i64 %t3859, -8
  %t3861 = inttoptr i64 %t3860 to ptr
  %t3862 = load i64, ptr %t3861
  %t3863 = inttoptr i64 %t3862 to ptr
  %t3864 = call fastcc i64%t3863(i64 %t3859, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3865 = icmp ne i64 %t3864, 1
  br i1 %t3865, label %then1411, label %else1412
then1411:
  %t3866 = load i64, ptr @"emit.internal:rd-placeholder-entry"
  call void @rt_check_callable(i64 %t3866)
  %t3867 = and i64 %t3866, -8
  %t3868 = inttoptr i64 %t3867 to ptr
  %t3869 = load i64, ptr %t3868
  %t3870 = inttoptr i64 %t3869 to ptr
  %t3871 = call fastcc i64%t3870(i64 %t3866, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3872 = call i64 @rt_cdr(i64 %t3871)
  %t3873 = call i64 @rt_vector_ref(i64 %t3872, i64 8)
  %t3874 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t3874)
  %t3875 = and i64 %t3874, -8
  %t3876 = inttoptr i64 %t3875 to ptr
  %t3877 = load i64, ptr %t3876
  %t3878 = inttoptr i64 %t3877 to ptr
  %t3879 = musttail call fastcc i64 %t3878(i64 %t3874, i64 3, i64 %a0, i64 %t3873, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3879
else1412:
  %t3880 = call i64 @rt_pair_p(i64 %a1)
  %t3881 = icmp ne i64 %t3880, 1
  br i1 %t3881, label %then1413, label %else1414
then1413:
  %t3882 = load i64, ptr @"emit.internal:rd-seen?"
  call void @rt_check_callable(i64 %t3882)
  %t3883 = and i64 %t3882, -8
  %t3884 = inttoptr i64 %t3883 to ptr
  %t3885 = load i64, ptr %t3884
  %t3886 = inttoptr i64 %t3885 to ptr
  %t3887 = call fastcc i64%t3886(i64 %t3882, i64 2, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3888 = icmp ne i64 %t3887, 1
  br i1 %t3888, label %then1415, label %else1416
then1415:
  ret i64 %a1
else1416:
  %t3889 = call i64 @rt_cons(i64 %a1, i64 %a2)
  %t3890 = call i64 @rt_car(i64 %a1)
  %t3891 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t3891)
  %t3892 = and i64 %t3891, -8
  %t3893 = inttoptr i64 %t3892 to ptr
  %t3894 = load i64, ptr %t3893
  %t3895 = inttoptr i64 %t3894 to ptr
  %t3896 = call fastcc i64%t3895(i64 %t3891, i64 3, i64 %a0, i64 %t3890, i64 %t3889, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3897 = call i64 @rt_set_car(i64 %a1, i64 %t3896)
  %t3898 = call i64 @rt_cdr(i64 %a1)
  %t3899 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t3899)
  %t3900 = and i64 %t3899, -8
  %t3901 = inttoptr i64 %t3900 to ptr
  %t3902 = load i64, ptr %t3901
  %t3903 = inttoptr i64 %t3902 to ptr
  %t3904 = call fastcc i64%t3903(i64 %t3899, i64 3, i64 %a0, i64 %t3898, i64 %t3889, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3905 = call i64 @rt_set_cdr(i64 %a1, i64 %t3904)
  ret i64 %a1
else1414:
  %t3906 = call i64 @rt_vector_p(i64 %a1)
  %t3907 = icmp ne i64 %t3906, 1
  br i1 %t3907, label %then1417, label %else1418
then1417:
  %t3908 = load i64, ptr @"emit.internal:rd-seen?"
  call void @rt_check_callable(i64 %t3908)
  %t3909 = and i64 %t3908, -8
  %t3910 = inttoptr i64 %t3909 to ptr
  %t3911 = load i64, ptr %t3910
  %t3912 = inttoptr i64 %t3911 to ptr
  %t3913 = call fastcc i64%t3912(i64 %t3908, i64 2, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3914 = icmp ne i64 %t3913, 1
  br i1 %t3914, label %then1419, label %else1420
then1419:
  ret i64 %a1
else1420:
  %t3915 = call i64 @rt_cons(i64 %a1, i64 %a2)
  %t3916 = call i64 @rt_vector_length(i64 %a1)
  %t3917 = call ptr @rt_alloc_words(i64 6)
  %t3918 = ptrtoint ptr %t3917 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1165" to i64), ptr %t3917
  %t3919 = or i64 %t3918, 4
  %t3920 = getelementptr i64, ptr %t3917, i64 1
  store i64 %t3916, ptr %t3920
  %t3921 = getelementptr i64, ptr %t3917, i64 2
  store i64 %a1, ptr %t3921
  %t3922 = getelementptr i64, ptr %t3917, i64 3
  store i64 %a0, ptr %t3922
  %t3923 = getelementptr i64, ptr %t3917, i64 4
  store i64 %t3915, ptr %t3923
  %t3924 = getelementptr i64, ptr %t3917, i64 5
  store i64 %t3919, ptr %t3924
  %t3925 = musttail call fastcc i64 @"emit.internal:code_1165"(i64 %t3919, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3925
else1418:
  ret i64 %a1
}

define fastcc i64 @"emit.internal:code:rd-finish"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3929 = icmp eq i64 %argc, 2
  br i1 %t3929, label %argok1422, label %arityerr1421
arityerr1421:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.222)
  unreachable
argok1422:
  %t3930 = call i64 @rt_cdr(i64 %a1)
  %t3931 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t3931)
  %t3932 = and i64 %t3931, -8
  %t3933 = inttoptr i64 %t3932 to ptr
  %t3934 = load i64, ptr %t3933
  %t3935 = inttoptr i64 %t3934 to ptr
  %t3936 = call fastcc i64%t3935(i64 %t3931, i64 1, i64 %t3930, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3937 = icmp ne i64 %t3936, 1
  br i1 %t3937, label %then1423, label %else1424
then1423:
  ret i64 %a1
else1424:
  %t3938 = call i64 @rt_car(i64 %a1)
  %t3939 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t3939)
  %t3940 = and i64 %t3939, -8
  %t3941 = inttoptr i64 %t3940 to ptr
  %t3942 = load i64, ptr %t3941
  %t3943 = inttoptr i64 %t3942 to ptr
  %t3944 = call fastcc i64%t3943(i64 %t3939, i64 3, i64 %a0, i64 %t3938, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3945 = call i64 @rt_cdr(i64 %a1)
  %t3946 = call i64 @rt_cons(i64 %t3944, i64 %t3945)
  ret i64 %t3946
}

define fastcc i64 @"emit.internal:code:rd-label"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3950 = icmp eq i64 %argc, 4
  br i1 %t3950, label %argok1426, label %arityerr1425
arityerr1425:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.224)
  unreachable
argok1426:
  %t3951 = load i64, ptr @"emit.internal:rd-label-scan"
  call void @rt_check_callable(i64 %t3951)
  %t3952 = and i64 %t3951, -8
  %t3953 = inttoptr i64 %t3952 to ptr
  %t3954 = load i64, ptr %t3953
  %t3955 = inttoptr i64 %t3954 to ptr
  %t3956 = call fastcc i64%t3955(i64 %t3951, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3957 = or i64 %a1, %t3956
  %t3958 = and i64 %t3957, 7
  %t3959 = icmp eq i64 %t3958, 0
  br i1 %t3959, label %fixfast1427, label %fixslow1428
fixfast1427:
  %t3960 = icmp slt i64 %a1, %t3956
  %t3961 = select i1 %t3960, i64 257, i64 1
  br label %fixmerge1429
fixslow1428:
  %t3962 = call i64 @rt_lt(i64 %a1, i64 %t3956)
  br label %fixmerge1429
fixmerge1429:
  %t3963 = phi i64 [ %t3961, %fixfast1427 ], [ %t3962, %fixslow1428 ]
  %t3964 = icmp ne i64 %t3963, 1
  br i1 %t3964, label %then1430, label %else1431
then1430:
  br label %merge1432
else1431:
  %t3965 = or i64 %t3956, %a1
  %t3966 = and i64 %t3965, 7
  %t3967 = icmp eq i64 %t3966, 0
  br i1 %t3967, label %fixfast1433, label %fixslow1434
fixfast1433:
  %t3968 = icmp eq i64 %t3956, %a1
  %t3969 = select i1 %t3968, i64 257, i64 1
  br label %fixmerge1435
fixslow1434:
  %t3970 = call i64 @rt_num_eq(i64 %t3956, i64 %a1)
  br label %fixmerge1435
fixmerge1435:
  %t3971 = phi i64 [ %t3969, %fixfast1433 ], [ %t3970, %fixslow1434 ]
  br label %merge1432
merge1432:
  %t3972 = phi i64 [ 257, %then1430 ], [ %t3971, %fixmerge1435 ]
  %t3973 = icmp ne i64 %t3972, 1
  br i1 %t3973, label %then1436, label %else1437
then1436:
  %t3974 = load i64, ptr @.sym.slot.226
  %t3975 = icmp eq i64 %t3974, 0
  br i1 %t3975, label %intern1438, label %interned1439
intern1438:
  %t3976 = call i64 @rt_intern(ptr @.str.sym.225)
  store i64 %t3976, ptr @.sym.slot.226
  br label %interned1439
interned1439:
  %t3977 = phi i64 [ %t3974, %then1436 ], [ %t3976, %intern1438 ]
  %t3978 = or i64 %a2, 8
  %t3979 = and i64 %t3978, 7
  %t3980 = icmp eq i64 %t3979, 0
  br i1 %t3980, label %fixfast1440, label %fixslow1441
fixfast1440:
  %t3981 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t3982 = extractvalue {i64, i1} %t3981, 0
  %t3983 = extractvalue {i64, i1} %t3981, 1
  br i1 %t3983, label %fixslow1441, label %fixmerge1442
fixslow1441:
  %t3984 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1442
fixmerge1442:
  %t3985 = phi i64 [ %t3982, %fixfast1440 ], [ %t3984, %fixslow1441 ]
  %t3986 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3986)
  %t3987 = and i64 %t3986, -8
  %t3988 = inttoptr i64 %t3987 to ptr
  %t3989 = load i64, ptr %t3988
  %t3990 = inttoptr i64 %t3989 to ptr
  %t3991 = musttail call fastcc i64 %t3990(i64 %t3986, i64 2, i64 %t3977, i64 %t3985, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3991
else1437:
  %t3992 = load i64, ptr @"emit.internal:rd-digits"
  call void @rt_check_callable(i64 %t3992)
  %t3993 = and i64 %t3992, -8
  %t3994 = inttoptr i64 %t3993 to ptr
  %t3995 = load i64, ptr %t3994
  %t3996 = inttoptr i64 %t3995 to ptr
  %t3997 = call fastcc i64%t3996(i64 %t3992, i64 4, i64 %a0, i64 %a2, i64 %t3956, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3998 = call i64 @rt_string_ref(i64 %a0, i64 %t3956)
  %t3999 = call i64 @rt_char_to_integer(i64 %t3998)
  %t4000 = load i64, ptr @"emit.internal:rd-label-find"
  call void @rt_check_callable(i64 %t4000)
  %t4001 = and i64 %t4000, -8
  %t4002 = inttoptr i64 %t4001 to ptr
  %t4003 = load i64, ptr %t4002
  %t4004 = inttoptr i64 %t4003 to ptr
  %t4005 = call fastcc i64%t4004(i64 %t4000, i64 2, i64 %a3, i64 %t3997, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4006 = or i64 %t3999, 488
  %t4007 = and i64 %t4006, 7
  %t4008 = icmp eq i64 %t4007, 0
  br i1 %t4008, label %fixfast1443, label %fixslow1444
fixfast1443:
  %t4009 = icmp eq i64 %t3999, 488
  %t4010 = select i1 %t4009, i64 257, i64 1
  br label %fixmerge1445
fixslow1444:
  %t4011 = call i64 @rt_num_eq(i64 %t3999, i64 488)
  br label %fixmerge1445
fixmerge1445:
  %t4012 = phi i64 [ %t4010, %fixfast1443 ], [ %t4011, %fixslow1444 ]
  %t4013 = icmp ne i64 %t4012, 1
  br i1 %t4013, label %then1446, label %else1447
then1446:
  %t4014 = icmp ne i64 %t4005, 1
  br i1 %t4014, label %then1448, label %else1449
then1448:
  %t4015 = load i64, ptr @.sym.slot.228
  %t4016 = icmp eq i64 %t4015, 0
  br i1 %t4016, label %intern1450, label %interned1451
intern1450:
  %t4017 = call i64 @rt_intern(ptr @.str.sym.227)
  store i64 %t4017, ptr @.sym.slot.228
  br label %interned1451
interned1451:
  %t4018 = phi i64 [ %t4015, %then1448 ], [ %t4017, %intern1450 ]
  %t4019 = or i64 %a2, 8
  %t4020 = and i64 %t4019, 7
  %t4021 = icmp eq i64 %t4020, 0
  br i1 %t4021, label %fixfast1452, label %fixslow1453
fixfast1452:
  %t4022 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4023 = extractvalue {i64, i1} %t4022, 0
  %t4024 = extractvalue {i64, i1} %t4022, 1
  br i1 %t4024, label %fixslow1453, label %fixmerge1454
fixslow1453:
  %t4025 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1454
fixmerge1454:
  %t4026 = phi i64 [ %t4023, %fixfast1452 ], [ %t4025, %fixslow1453 ]
  %t4027 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4027)
  %t4028 = and i64 %t4027, -8
  %t4029 = inttoptr i64 %t4028 to ptr
  %t4030 = load i64, ptr %t4029
  %t4031 = inttoptr i64 %t4030 to ptr
  %t4032 = musttail call fastcc i64 %t4031(i64 %t4027, i64 2, i64 %t4018, i64 %t4026, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4032
else1449:
  %t4033 = load i64, ptr @"emit.internal:rd-label-add!"
  call void @rt_check_callable(i64 %t4033)
  %t4034 = and i64 %t4033, -8
  %t4035 = inttoptr i64 %t4034 to ptr
  %t4036 = load i64, ptr %t4035
  %t4037 = inttoptr i64 %t4036 to ptr
  %t4038 = call fastcc i64%t4037(i64 %t4033, i64 2, i64 %a3, i64 %t3997, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4039 = or i64 %t3956, 8
  %t4040 = and i64 %t4039, 7
  %t4041 = icmp eq i64 %t4040, 0
  br i1 %t4041, label %fixfast1455, label %fixslow1456
fixfast1455:
  %t4042 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3956, i64 8)
  %t4043 = extractvalue {i64, i1} %t4042, 0
  %t4044 = extractvalue {i64, i1} %t4042, 1
  br i1 %t4044, label %fixslow1456, label %fixmerge1457
fixslow1456:
  %t4045 = call i64 @rt_add(i64 %t3956, i64 8)
  br label %fixmerge1457
fixmerge1457:
  %t4046 = phi i64 [ %t4043, %fixfast1455 ], [ %t4045, %fixslow1456 ]
  %t4047 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4047)
  %t4048 = and i64 %t4047, -8
  %t4049 = inttoptr i64 %t4048 to ptr
  %t4050 = load i64, ptr %t4049
  %t4051 = inttoptr i64 %t4050 to ptr
  %t4052 = call fastcc i64%t4051(i64 %t4047, i64 4, i64 %a0, i64 %a1, i64 %t4046, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4053 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t4053)
  %t4054 = and i64 %t4053, -8
  %t4055 = inttoptr i64 %t4054 to ptr
  %t4056 = load i64, ptr %t4055
  %t4057 = inttoptr i64 %t4056 to ptr
  %t4058 = call fastcc i64%t4057(i64 %t4053, i64 4, i64 %a0, i64 %a1, i64 %t4052, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4059 = call i64 @rt_cdr(i64 %t4058)
  %t4060 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4060)
  %t4061 = and i64 %t4060, -8
  %t4062 = inttoptr i64 %t4061 to ptr
  %t4063 = load i64, ptr %t4062
  %t4064 = inttoptr i64 %t4063 to ptr
  %t4065 = call fastcc i64%t4064(i64 %t4060, i64 1, i64 %t4059, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4066 = icmp ne i64 %t4065, 1
  br i1 %t4066, label %then1458, label %else1459
then1458:
  ret i64 %t4058
else1459:
  %t4067 = call i64 @rt_car(i64 %t4058)
  %t4068 = call i64 @rt_cdr(i64 %t4038)
  %t4069 = load i64, ptr @"emit.internal:rd-placeholder?"
  call void @rt_check_callable(i64 %t4069)
  %t4070 = and i64 %t4069, -8
  %t4071 = inttoptr i64 %t4070 to ptr
  %t4072 = load i64, ptr %t4071
  %t4073 = inttoptr i64 %t4072 to ptr
  %t4074 = call fastcc i64%t4073(i64 %t4069, i64 2, i64 %a3, i64 %t4067, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4075 = icmp ne i64 %t4074, 1
  br i1 %t4075, label %then1460, label %else1461
then1460:
  %t4076 = load i64, ptr @"emit.internal:rd-placeholder-entry"
  call void @rt_check_callable(i64 %t4076)
  %t4077 = and i64 %t4076, -8
  %t4078 = inttoptr i64 %t4077 to ptr
  %t4079 = load i64, ptr %t4078
  %t4080 = inttoptr i64 %t4079 to ptr
  %t4081 = call fastcc i64%t4080(i64 %t4076, i64 1, i64 %t4067, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4082 = call i64 @rt_eq_p(i64 %t4081, i64 %t4038)
  br label %merge1462
else1461:
  br label %merge1462
merge1462:
  %t4083 = phi i64 [ %t4082, %then1460 ], [ 1, %else1461 ]
  %t4084 = icmp ne i64 %t4083, 1
  br i1 %t4084, label %then1463, label %else1464
then1463:
  %t4085 = load i64, ptr @.sym.slot.230
  %t4086 = icmp eq i64 %t4085, 0
  br i1 %t4086, label %intern1465, label %interned1466
intern1465:
  %t4087 = call i64 @rt_intern(ptr @.str.sym.229)
  store i64 %t4087, ptr @.sym.slot.230
  br label %interned1466
interned1466:
  %t4088 = phi i64 [ %t4085, %then1463 ], [ %t4087, %intern1465 ]
  %t4089 = or i64 %a2, 8
  %t4090 = and i64 %t4089, 7
  %t4091 = icmp eq i64 %t4090, 0
  br i1 %t4091, label %fixfast1467, label %fixslow1468
fixfast1467:
  %t4092 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4093 = extractvalue {i64, i1} %t4092, 0
  %t4094 = extractvalue {i64, i1} %t4092, 1
  br i1 %t4094, label %fixslow1468, label %fixmerge1469
fixslow1468:
  %t4095 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1469
fixmerge1469:
  %t4096 = phi i64 [ %t4093, %fixfast1467 ], [ %t4095, %fixslow1468 ]
  %t4097 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4097)
  %t4098 = and i64 %t4097, -8
  %t4099 = inttoptr i64 %t4098 to ptr
  %t4100 = load i64, ptr %t4099
  %t4101 = inttoptr i64 %t4100 to ptr
  %t4102 = musttail call fastcc i64 %t4101(i64 %t4097, i64 2, i64 %t4088, i64 %t4096, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4102
else1464:
  %t4103 = load i64, ptr @.sym.slot.232
  %t4104 = icmp eq i64 %t4103, 0
  br i1 %t4104, label %intern1470, label %interned1471
intern1470:
  %t4105 = call i64 @rt_intern(ptr @.str.sym.231)
  store i64 %t4105, ptr @.sym.slot.232
  br label %interned1471
interned1471:
  %t4106 = phi i64 [ %t4103, %else1464 ], [ %t4105, %intern1470 ]
  %t4107 = call i64 @rt_vector_set(i64 %t4068, i64 0, i64 %t4106)
  %t4108 = call i64 @rt_vector_set(i64 %t4068, i64 8, i64 %t4067)
  ret i64 %t4058
else1447:
  %t4109 = or i64 %t3999, 280
  %t4110 = and i64 %t4109, 7
  %t4111 = icmp eq i64 %t4110, 0
  br i1 %t4111, label %fixfast1472, label %fixslow1473
fixfast1472:
  %t4112 = icmp eq i64 %t3999, 280
  %t4113 = select i1 %t4112, i64 257, i64 1
  br label %fixmerge1474
fixslow1473:
  %t4114 = call i64 @rt_num_eq(i64 %t3999, i64 280)
  br label %fixmerge1474
fixmerge1474:
  %t4115 = phi i64 [ %t4113, %fixfast1472 ], [ %t4114, %fixslow1473 ]
  %t4116 = icmp ne i64 %t4115, 1
  br i1 %t4116, label %then1475, label %else1476
then1475:
  %t4117 = or i64 %t3956, 8
  %t4118 = and i64 %t4117, 7
  %t4119 = icmp eq i64 %t4118, 0
  br i1 %t4119, label %fixfast1477, label %fixslow1478
fixfast1477:
  %t4120 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3956, i64 8)
  %t4121 = extractvalue {i64, i1} %t4120, 0
  %t4122 = extractvalue {i64, i1} %t4120, 1
  br i1 %t4122, label %fixslow1478, label %fixmerge1479
fixslow1478:
  %t4123 = call i64 @rt_add(i64 %t3956, i64 8)
  br label %fixmerge1479
fixmerge1479:
  %t4124 = phi i64 [ %t4121, %fixfast1477 ], [ %t4123, %fixslow1478 ]
  %t4125 = or i64 %t4124, %a1
  %t4126 = and i64 %t4125, 7
  %t4127 = icmp eq i64 %t4126, 0
  br i1 %t4127, label %fixfast1480, label %fixslow1481
fixfast1480:
  %t4128 = icmp slt i64 %t4124, %a1
  %t4129 = select i1 %t4128, i64 257, i64 1
  br label %fixmerge1482
fixslow1481:
  %t4130 = call i64 @rt_lt(i64 %t4124, i64 %a1)
  br label %fixmerge1482
fixmerge1482:
  %t4131 = phi i64 [ %t4129, %fixfast1480 ], [ %t4130, %fixslow1481 ]
  %t4132 = icmp ne i64 %t4131, 1
  br i1 %t4132, label %then1483, label %else1484
then1483:
  %t4133 = or i64 %t3956, 8
  %t4134 = and i64 %t4133, 7
  %t4135 = icmp eq i64 %t4134, 0
  br i1 %t4135, label %fixfast1486, label %fixslow1487
fixfast1486:
  %t4136 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3956, i64 8)
  %t4137 = extractvalue {i64, i1} %t4136, 0
  %t4138 = extractvalue {i64, i1} %t4136, 1
  br i1 %t4138, label %fixslow1487, label %fixmerge1488
fixslow1487:
  %t4139 = call i64 @rt_add(i64 %t3956, i64 8)
  br label %fixmerge1488
fixmerge1488:
  %t4140 = phi i64 [ %t4137, %fixfast1486 ], [ %t4139, %fixslow1487 ]
  %t4141 = call i64 @rt_string_ref(i64 %a0, i64 %t4140)
  %t4142 = load i64, ptr @"emit.internal:rd-delim?"
  call void @rt_check_callable(i64 %t4142)
  %t4143 = and i64 %t4142, -8
  %t4144 = inttoptr i64 %t4143 to ptr
  %t4145 = load i64, ptr %t4144
  %t4146 = inttoptr i64 %t4145 to ptr
  %t4147 = call fastcc i64%t4146(i64 %t4142, i64 1, i64 %t4141, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4148 = call i64 @rt_not(i64 %t4147)
  br label %merge1485
else1484:
  br label %merge1485
merge1485:
  %t4149 = phi i64 [ %t4148, %fixmerge1488 ], [ 1, %else1484 ]
  %t4150 = icmp ne i64 %t4149, 1
  br i1 %t4150, label %then1489, label %else1490
then1489:
  %t4151 = load i64, ptr @.sym.slot.226
  %t4152 = icmp eq i64 %t4151, 0
  br i1 %t4152, label %intern1491, label %interned1492
intern1491:
  %t4153 = call i64 @rt_intern(ptr @.str.sym.225)
  store i64 %t4153, ptr @.sym.slot.226
  br label %interned1492
interned1492:
  %t4154 = phi i64 [ %t4151, %then1489 ], [ %t4153, %intern1491 ]
  %t4155 = or i64 %a2, 8
  %t4156 = and i64 %t4155, 7
  %t4157 = icmp eq i64 %t4156, 0
  br i1 %t4157, label %fixfast1493, label %fixslow1494
fixfast1493:
  %t4158 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4159 = extractvalue {i64, i1} %t4158, 0
  %t4160 = extractvalue {i64, i1} %t4158, 1
  br i1 %t4160, label %fixslow1494, label %fixmerge1495
fixslow1494:
  %t4161 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1495
fixmerge1495:
  %t4162 = phi i64 [ %t4159, %fixfast1493 ], [ %t4161, %fixslow1494 ]
  %t4163 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4163)
  %t4164 = and i64 %t4163, -8
  %t4165 = inttoptr i64 %t4164 to ptr
  %t4166 = load i64, ptr %t4165
  %t4167 = inttoptr i64 %t4166 to ptr
  %t4168 = musttail call fastcc i64 %t4167(i64 %t4163, i64 2, i64 %t4154, i64 %t4162, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4168
else1490:
  %t4169 = icmp ne i64 %t4005, 1
  br i1 %t4169, label %then1496, label %else1497
then1496:
  %t4170 = call i64 @rt_cdr(i64 %t4005)
  %t4171 = call i64 @rt_vector_ref(i64 %t4170, i64 0)
  %t4172 = load i64, ptr @.sym.slot.206
  %t4173 = icmp eq i64 %t4172, 0
  br i1 %t4173, label %intern1498, label %interned1499
intern1498:
  %t4174 = call i64 @rt_intern(ptr @.str.sym.205)
  store i64 %t4174, ptr @.sym.slot.206
  br label %interned1499
interned1499:
  %t4175 = phi i64 [ %t4172, %then1496 ], [ %t4174, %intern1498 ]
  %t4176 = call i64 @rt_eq_p(i64 %t4171, i64 %t4175)
  %t4177 = icmp ne i64 %t4176, 1
  br i1 %t4177, label %then1500, label %else1501
then1500:
  %t4178 = load i64, ptr @"emit.internal:rd-placeholder"
  call void @rt_check_callable(i64 %t4178)
  %t4179 = and i64 %t4178, -8
  %t4180 = inttoptr i64 %t4179 to ptr
  %t4181 = load i64, ptr %t4180
  %t4182 = inttoptr i64 %t4181 to ptr
  %t4183 = call fastcc i64%t4182(i64 %t4178, i64 2, i64 %a3, i64 %t4005, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4184 = or i64 %t3956, 8
  %t4185 = and i64 %t4184, 7
  %t4186 = icmp eq i64 %t4185, 0
  br i1 %t4186, label %fixfast1502, label %fixslow1503
fixfast1502:
  %t4187 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3956, i64 8)
  %t4188 = extractvalue {i64, i1} %t4187, 0
  %t4189 = extractvalue {i64, i1} %t4187, 1
  br i1 %t4189, label %fixslow1503, label %fixmerge1504
fixslow1503:
  %t4190 = call i64 @rt_add(i64 %t3956, i64 8)
  br label %fixmerge1504
fixmerge1504:
  %t4191 = phi i64 [ %t4188, %fixfast1502 ], [ %t4190, %fixslow1503 ]
  %t4192 = call i64 @rt_cons(i64 %t4183, i64 %t4191)
  ret i64 %t4192
else1501:
  %t4193 = call i64 @rt_vector_ref(i64 %t4170, i64 8)
  %t4194 = or i64 %t3956, 8
  %t4195 = and i64 %t4194, 7
  %t4196 = icmp eq i64 %t4195, 0
  br i1 %t4196, label %fixfast1505, label %fixslow1506
fixfast1505:
  %t4197 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3956, i64 8)
  %t4198 = extractvalue {i64, i1} %t4197, 0
  %t4199 = extractvalue {i64, i1} %t4197, 1
  br i1 %t4199, label %fixslow1506, label %fixmerge1507
fixslow1506:
  %t4200 = call i64 @rt_add(i64 %t3956, i64 8)
  br label %fixmerge1507
fixmerge1507:
  %t4201 = phi i64 [ %t4198, %fixfast1505 ], [ %t4200, %fixslow1506 ]
  %t4202 = call i64 @rt_cons(i64 %t4193, i64 %t4201)
  ret i64 %t4202
else1497:
  %t4203 = load i64, ptr @.sym.slot.234
  %t4204 = icmp eq i64 %t4203, 0
  br i1 %t4204, label %intern1508, label %interned1509
intern1508:
  %t4205 = call i64 @rt_intern(ptr @.str.sym.233)
  store i64 %t4205, ptr @.sym.slot.234
  br label %interned1509
interned1509:
  %t4206 = phi i64 [ %t4203, %else1497 ], [ %t4205, %intern1508 ]
  %t4207 = or i64 %a2, 8
  %t4208 = and i64 %t4207, 7
  %t4209 = icmp eq i64 %t4208, 0
  br i1 %t4209, label %fixfast1510, label %fixslow1511
fixfast1510:
  %t4210 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4211 = extractvalue {i64, i1} %t4210, 0
  %t4212 = extractvalue {i64, i1} %t4210, 1
  br i1 %t4212, label %fixslow1511, label %fixmerge1512
fixslow1511:
  %t4213 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1512
fixmerge1512:
  %t4214 = phi i64 [ %t4211, %fixfast1510 ], [ %t4213, %fixslow1511 ]
  %t4215 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4215)
  %t4216 = and i64 %t4215, -8
  %t4217 = inttoptr i64 %t4216 to ptr
  %t4218 = load i64, ptr %t4217
  %t4219 = inttoptr i64 %t4218 to ptr
  %t4220 = musttail call fastcc i64 %t4219(i64 %t4215, i64 2, i64 %t4206, i64 %t4214, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4220
else1476:
  %t4221 = load i64, ptr @.sym.slot.226
  %t4222 = icmp eq i64 %t4221, 0
  br i1 %t4222, label %intern1513, label %interned1514
intern1513:
  %t4223 = call i64 @rt_intern(ptr @.str.sym.225)
  store i64 %t4223, ptr @.sym.slot.226
  br label %interned1514
interned1514:
  %t4224 = phi i64 [ %t4221, %else1476 ], [ %t4223, %intern1513 ]
  %t4225 = or i64 %a2, 8
  %t4226 = and i64 %t4225, 7
  %t4227 = icmp eq i64 %t4226, 0
  br i1 %t4227, label %fixfast1515, label %fixslow1516
fixfast1515:
  %t4228 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4229 = extractvalue {i64, i1} %t4228, 0
  %t4230 = extractvalue {i64, i1} %t4228, 1
  br i1 %t4230, label %fixslow1516, label %fixmerge1517
fixslow1516:
  %t4231 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1517
fixmerge1517:
  %t4232 = phi i64 [ %t4229, %fixfast1515 ], [ %t4231, %fixslow1516 ]
  %t4233 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4233)
  %t4234 = and i64 %t4233, -8
  %t4235 = inttoptr i64 %t4234 to ptr
  %t4236 = load i64, ptr %t4235
  %t4237 = inttoptr i64 %t4236 to ptr
  %t4238 = musttail call fastcc i64 %t4237(i64 %t4233, i64 2, i64 %t4224, i64 %t4232, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4238
}

define fastcc i64 @"emit.internal:code:rd-hash"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4242 = icmp eq i64 %argc, 4
  br i1 %t4242, label %argok1519, label %arityerr1518
arityerr1518:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.236)
  unreachable
argok1519:
  %t4243 = or i64 %a1, %a2
  %t4244 = and i64 %t4243, 7
  %t4245 = icmp eq i64 %t4244, 0
  br i1 %t4245, label %fixfast1520, label %fixslow1521
fixfast1520:
  %t4246 = icmp slt i64 %a1, %a2
  %t4247 = select i1 %t4246, i64 257, i64 1
  br label %fixmerge1522
fixslow1521:
  %t4248 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge1522
fixmerge1522:
  %t4249 = phi i64 [ %t4247, %fixfast1520 ], [ %t4248, %fixslow1521 ]
  %t4250 = icmp ne i64 %t4249, 1
  br i1 %t4250, label %then1523, label %else1524
then1523:
  br label %merge1525
else1524:
  %t4251 = or i64 %a1, %a2
  %t4252 = and i64 %t4251, 7
  %t4253 = icmp eq i64 %t4252, 0
  br i1 %t4253, label %fixfast1526, label %fixslow1527
fixfast1526:
  %t4254 = icmp eq i64 %a1, %a2
  %t4255 = select i1 %t4254, i64 257, i64 1
  br label %fixmerge1528
fixslow1527:
  %t4256 = call i64 @rt_num_eq(i64 %a1, i64 %a2)
  br label %fixmerge1528
fixmerge1528:
  %t4257 = phi i64 [ %t4255, %fixfast1526 ], [ %t4256, %fixslow1527 ]
  br label %merge1525
merge1525:
  %t4258 = phi i64 [ 257, %then1523 ], [ %t4257, %fixmerge1528 ]
  %t4259 = icmp ne i64 %t4258, 1
  br i1 %t4259, label %then1529, label %else1530
then1529:
  %t4260 = load i64, ptr @.sym.slot.238
  %t4261 = icmp eq i64 %t4260, 0
  br i1 %t4261, label %intern1531, label %interned1532
intern1531:
  %t4262 = call i64 @rt_intern(ptr @.str.sym.237)
  store i64 %t4262, ptr @.sym.slot.238
  br label %interned1532
interned1532:
  %t4263 = phi i64 [ %t4260, %then1529 ], [ %t4262, %intern1531 ]
  %t4264 = or i64 %a2, 8
  %t4265 = and i64 %t4264, 7
  %t4266 = icmp eq i64 %t4265, 0
  br i1 %t4266, label %fixfast1533, label %fixslow1534
fixfast1533:
  %t4267 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4268 = extractvalue {i64, i1} %t4267, 0
  %t4269 = extractvalue {i64, i1} %t4267, 1
  br i1 %t4269, label %fixslow1534, label %fixmerge1535
fixslow1534:
  %t4270 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1535
fixmerge1535:
  %t4271 = phi i64 [ %t4268, %fixfast1533 ], [ %t4270, %fixslow1534 ]
  %t4272 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4272)
  %t4273 = and i64 %t4272, -8
  %t4274 = inttoptr i64 %t4273 to ptr
  %t4275 = load i64, ptr %t4274
  %t4276 = inttoptr i64 %t4275 to ptr
  %t4277 = musttail call fastcc i64 %t4276(i64 %t4272, i64 2, i64 %t4263, i64 %t4271, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4277
else1530:
  %t4278 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t4279 = call i64 @rt_char_to_integer(i64 %t4278)
  %t4280 = or i64 %t4279, 928
  %t4281 = and i64 %t4280, 7
  %t4282 = icmp eq i64 %t4281, 0
  br i1 %t4282, label %fixfast1536, label %fixslow1537
fixfast1536:
  %t4283 = icmp eq i64 %t4279, 928
  %t4284 = select i1 %t4283, i64 257, i64 1
  br label %fixmerge1538
fixslow1537:
  %t4285 = call i64 @rt_num_eq(i64 %t4279, i64 928)
  br label %fixmerge1538
fixmerge1538:
  %t4286 = phi i64 [ %t4284, %fixfast1536 ], [ %t4285, %fixslow1537 ]
  %t4287 = icmp ne i64 %t4286, 1
  br i1 %t4287, label %then1539, label %else1540
then1539:
  br label %merge1541
else1540:
  %t4288 = or i64 %t4279, 816
  %t4289 = and i64 %t4288, 7
  %t4290 = icmp eq i64 %t4289, 0
  br i1 %t4290, label %fixfast1542, label %fixslow1543
fixfast1542:
  %t4291 = icmp eq i64 %t4279, 816
  %t4292 = select i1 %t4291, i64 257, i64 1
  br label %fixmerge1544
fixslow1543:
  %t4293 = call i64 @rt_num_eq(i64 %t4279, i64 816)
  br label %fixmerge1544
fixmerge1544:
  %t4294 = phi i64 [ %t4292, %fixfast1542 ], [ %t4293, %fixslow1543 ]
  br label %merge1541
merge1541:
  %t4295 = phi i64 [ 257, %then1539 ], [ %t4294, %fixmerge1544 ]
  %t4296 = icmp ne i64 %t4295, 1
  br i1 %t4296, label %then1545, label %else1546
then1545:
  %t4297 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t4297)
  %t4298 = and i64 %t4297, -8
  %t4299 = inttoptr i64 %t4298 to ptr
  %t4300 = load i64, ptr %t4299
  %t4301 = inttoptr i64 %t4300 to ptr
  %t4302 = call fastcc i64%t4301(i64 %t4297, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4303 = call i64 @rt_substring(i64 %a0, i64 %a2, i64 %t4302)
  %t4304 = call i64 @rt_make_string(ptr @.str.lit.239, i64 1)
  %t4305 = call i64 @rt_string_eq(i64 %t4303, i64 %t4304)
  %t4306 = icmp ne i64 %t4305, 1
  br i1 %t4306, label %then1547, label %else1548
then1547:
  %t4307 = or i64 %a2, 8
  %t4308 = and i64 %t4307, 7
  %t4309 = icmp eq i64 %t4308, 0
  br i1 %t4309, label %fixfast1549, label %fixslow1550
fixfast1549:
  %t4310 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4311 = extractvalue {i64, i1} %t4310, 0
  %t4312 = extractvalue {i64, i1} %t4310, 1
  br i1 %t4312, label %fixslow1550, label %fixmerge1551
fixslow1550:
  %t4313 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1551
fixmerge1551:
  %t4314 = phi i64 [ %t4311, %fixfast1549 ], [ %t4313, %fixslow1550 ]
  %t4315 = call i64 @rt_cons(i64 257, i64 %t4314)
  ret i64 %t4315
else1548:
  %t4316 = call i64 @rt_make_string(ptr @.str.lit.240, i64 4)
  %t4317 = call i64 @rt_string_eq(i64 %t4303, i64 %t4316)
  %t4318 = icmp ne i64 %t4317, 1
  br i1 %t4318, label %then1552, label %else1553
then1552:
  %t4319 = or i64 %a2, 32
  %t4320 = and i64 %t4319, 7
  %t4321 = icmp eq i64 %t4320, 0
  br i1 %t4321, label %fixfast1554, label %fixslow1555
fixfast1554:
  %t4322 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 32)
  %t4323 = extractvalue {i64, i1} %t4322, 0
  %t4324 = extractvalue {i64, i1} %t4322, 1
  br i1 %t4324, label %fixslow1555, label %fixmerge1556
fixslow1555:
  %t4325 = call i64 @rt_add(i64 %a2, i64 32)
  br label %fixmerge1556
fixmerge1556:
  %t4326 = phi i64 [ %t4323, %fixfast1554 ], [ %t4325, %fixslow1555 ]
  %t4327 = call i64 @rt_cons(i64 257, i64 %t4326)
  ret i64 %t4327
else1553:
  %t4328 = call i64 @rt_make_string(ptr @.str.lit.241, i64 1)
  %t4329 = call i64 @rt_string_eq(i64 %t4303, i64 %t4328)
  %t4330 = icmp ne i64 %t4329, 1
  br i1 %t4330, label %then1557, label %else1558
then1557:
  %t4331 = or i64 %a2, 8
  %t4332 = and i64 %t4331, 7
  %t4333 = icmp eq i64 %t4332, 0
  br i1 %t4333, label %fixfast1559, label %fixslow1560
fixfast1559:
  %t4334 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4335 = extractvalue {i64, i1} %t4334, 0
  %t4336 = extractvalue {i64, i1} %t4334, 1
  br i1 %t4336, label %fixslow1560, label %fixmerge1561
fixslow1560:
  %t4337 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1561
fixmerge1561:
  %t4338 = phi i64 [ %t4335, %fixfast1559 ], [ %t4337, %fixslow1560 ]
  %t4339 = call i64 @rt_cons(i64 1, i64 %t4338)
  ret i64 %t4339
else1558:
  %t4340 = call i64 @rt_make_string(ptr @.str.lit.242, i64 5)
  %t4341 = call i64 @rt_string_eq(i64 %t4303, i64 %t4340)
  %t4342 = icmp ne i64 %t4341, 1
  br i1 %t4342, label %then1562, label %else1563
then1562:
  %t4343 = or i64 %a2, 40
  %t4344 = and i64 %t4343, 7
  %t4345 = icmp eq i64 %t4344, 0
  br i1 %t4345, label %fixfast1564, label %fixslow1565
fixfast1564:
  %t4346 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 40)
  %t4347 = extractvalue {i64, i1} %t4346, 0
  %t4348 = extractvalue {i64, i1} %t4346, 1
  br i1 %t4348, label %fixslow1565, label %fixmerge1566
fixslow1565:
  %t4349 = call i64 @rt_add(i64 %a2, i64 40)
  br label %fixmerge1566
fixmerge1566:
  %t4350 = phi i64 [ %t4347, %fixfast1564 ], [ %t4349, %fixslow1565 ]
  %t4351 = call i64 @rt_cons(i64 1, i64 %t4350)
  ret i64 %t4351
else1563:
  %t4352 = load i64, ptr @.sym.slot.244
  %t4353 = icmp eq i64 %t4352, 0
  br i1 %t4353, label %intern1567, label %interned1568
intern1567:
  %t4354 = call i64 @rt_intern(ptr @.str.sym.243)
  store i64 %t4354, ptr @.sym.slot.244
  br label %interned1568
interned1568:
  %t4355 = phi i64 [ %t4352, %else1563 ], [ %t4354, %intern1567 ]
  %t4356 = or i64 %a2, 8
  %t4357 = and i64 %t4356, 7
  %t4358 = icmp eq i64 %t4357, 0
  br i1 %t4358, label %fixfast1569, label %fixslow1570
fixfast1569:
  %t4359 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4360 = extractvalue {i64, i1} %t4359, 0
  %t4361 = extractvalue {i64, i1} %t4359, 1
  br i1 %t4361, label %fixslow1570, label %fixmerge1571
fixslow1570:
  %t4362 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1571
fixmerge1571:
  %t4363 = phi i64 [ %t4360, %fixfast1569 ], [ %t4362, %fixslow1570 ]
  %t4364 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4364)
  %t4365 = and i64 %t4364, -8
  %t4366 = inttoptr i64 %t4365 to ptr
  %t4367 = load i64, ptr %t4366
  %t4368 = inttoptr i64 %t4367 to ptr
  %t4369 = musttail call fastcc i64 %t4368(i64 %t4364, i64 2, i64 %t4355, i64 %t4363, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4369
else1546:
  %t4370 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t4371 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t4371)
  %t4372 = and i64 %t4371, -8
  %t4373 = inttoptr i64 %t4372 to ptr
  %t4374 = load i64, ptr %t4373
  %t4375 = inttoptr i64 %t4374 to ptr
  %t4376 = call fastcc i64%t4375(i64 %t4371, i64 1, i64 %t4370, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4377 = icmp ne i64 %t4376, 1
  br i1 %t4377, label %then1572, label %else1573
then1572:
  %t4378 = load i64, ptr @"emit.internal:rd-label"
  call void @rt_check_callable(i64 %t4378)
  %t4379 = and i64 %t4378, -8
  %t4380 = inttoptr i64 %t4379 to ptr
  %t4381 = load i64, ptr %t4380
  %t4382 = inttoptr i64 %t4381 to ptr
  %t4383 = musttail call fastcc i64 %t4382(i64 %t4378, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4383
else1573:
  %t4384 = or i64 %t4279, 736
  %t4385 = and i64 %t4384, 7
  %t4386 = icmp eq i64 %t4385, 0
  br i1 %t4386, label %fixfast1574, label %fixslow1575
fixfast1574:
  %t4387 = icmp eq i64 %t4279, 736
  %t4388 = select i1 %t4387, i64 257, i64 1
  br label %fixmerge1576
fixslow1575:
  %t4389 = call i64 @rt_num_eq(i64 %t4279, i64 736)
  br label %fixmerge1576
fixmerge1576:
  %t4390 = phi i64 [ %t4388, %fixfast1574 ], [ %t4389, %fixslow1575 ]
  %t4391 = icmp ne i64 %t4390, 1
  br i1 %t4391, label %then1577, label %else1578
then1577:
  %t4392 = load i64, ptr @"emit.internal:rd-char"
  call void @rt_check_callable(i64 %t4392)
  %t4393 = and i64 %t4392, -8
  %t4394 = inttoptr i64 %t4393 to ptr
  %t4395 = load i64, ptr %t4394
  %t4396 = inttoptr i64 %t4395 to ptr
  %t4397 = musttail call fastcc i64 %t4396(i64 %t4392, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4397
else1578:
  %t4398 = or i64 %t4279, 320
  %t4399 = and i64 %t4398, 7
  %t4400 = icmp eq i64 %t4399, 0
  br i1 %t4400, label %fixfast1579, label %fixslow1580
fixfast1579:
  %t4401 = icmp eq i64 %t4279, 320
  %t4402 = select i1 %t4401, i64 257, i64 1
  br label %fixmerge1581
fixslow1580:
  %t4403 = call i64 @rt_num_eq(i64 %t4279, i64 320)
  br label %fixmerge1581
fixmerge1581:
  %t4404 = phi i64 [ %t4402, %fixfast1579 ], [ %t4403, %fixslow1580 ]
  %t4405 = icmp ne i64 %t4404, 1
  br i1 %t4405, label %then1582, label %else1583
then1582:
  %t4406 = or i64 %a2, 8
  %t4407 = and i64 %t4406, 7
  %t4408 = icmp eq i64 %t4407, 0
  br i1 %t4408, label %fixfast1584, label %fixslow1585
fixfast1584:
  %t4409 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4410 = extractvalue {i64, i1} %t4409, 0
  %t4411 = extractvalue {i64, i1} %t4409, 1
  br i1 %t4411, label %fixslow1585, label %fixmerge1586
fixslow1585:
  %t4412 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1586
fixmerge1586:
  %t4413 = phi i64 [ %t4410, %fixfast1584 ], [ %t4412, %fixslow1585 ]
  %t4414 = or i64 %a2, 8
  %t4415 = and i64 %t4414, 7
  %t4416 = icmp eq i64 %t4415, 0
  br i1 %t4416, label %fixfast1587, label %fixslow1588
fixfast1587:
  %t4417 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4418 = extractvalue {i64, i1} %t4417, 0
  %t4419 = extractvalue {i64, i1} %t4417, 1
  br i1 %t4419, label %fixslow1588, label %fixmerge1589
fixslow1588:
  %t4420 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1589
fixmerge1589:
  %t4421 = phi i64 [ %t4418, %fixfast1587 ], [ %t4420, %fixslow1588 ]
  %t4422 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t4422)
  %t4423 = and i64 %t4422, -8
  %t4424 = inttoptr i64 %t4423 to ptr
  %t4425 = load i64, ptr %t4424
  %t4426 = inttoptr i64 %t4425 to ptr
  %t4427 = call fastcc i64%t4426(i64 %t4422, i64 6, i64 %a0, i64 %a1, i64 %t4413, i64 2, i64 %a3, i64 %t4421, i64 0, i64 0, ptr null)
  %t4428 = call i64 @rt_cdr(i64 %t4427)
  %t4429 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4429)
  %t4430 = and i64 %t4429, -8
  %t4431 = inttoptr i64 %t4430 to ptr
  %t4432 = load i64, ptr %t4431
  %t4433 = inttoptr i64 %t4432 to ptr
  %t4434 = call fastcc i64%t4433(i64 %t4429, i64 1, i64 %t4428, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4435 = icmp ne i64 %t4434, 1
  br i1 %t4435, label %then1590, label %else1591
then1590:
  ret i64 %t4427
else1591:
  %t4436 = call i64 @rt_car(i64 %t4427)
  %t4437 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t4437)
  %t4438 = and i64 %t4437, -8
  %t4439 = inttoptr i64 %t4438 to ptr
  %t4440 = load i64, ptr %t4439
  %t4441 = inttoptr i64 %t4440 to ptr
  %t4442 = call fastcc i64%t4441(i64 %t4437, i64 1, i64 %t4436, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4443 = call i64 @rt_cdr(i64 %t4427)
  %t4444 = call i64 @rt_cons(i64 %t4442, i64 %t4443)
  ret i64 %t4444
else1583:
  %t4445 = or i64 %t4279, 472
  %t4446 = and i64 %t4445, 7
  %t4447 = icmp eq i64 %t4446, 0
  br i1 %t4447, label %fixfast1592, label %fixslow1593
fixfast1592:
  %t4448 = icmp eq i64 %t4279, 472
  %t4449 = select i1 %t4448, i64 257, i64 1
  br label %fixmerge1594
fixslow1593:
  %t4450 = call i64 @rt_num_eq(i64 %t4279, i64 472)
  br label %fixmerge1594
fixmerge1594:
  %t4451 = phi i64 [ %t4449, %fixfast1592 ], [ %t4450, %fixslow1593 ]
  %t4452 = icmp ne i64 %t4451, 1
  br i1 %t4452, label %then1595, label %else1596
then1595:
  %t4453 = load i64, ptr @"emit.internal:rd-state-child"
  call void @rt_check_callable(i64 %t4453)
  %t4454 = and i64 %t4453, -8
  %t4455 = inttoptr i64 %t4454 to ptr
  %t4456 = load i64, ptr %t4455
  %t4457 = inttoptr i64 %t4456 to ptr
  %t4458 = call fastcc i64%t4457(i64 %t4453, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4459 = or i64 %a2, 8
  %t4460 = and i64 %t4459, 7
  %t4461 = icmp eq i64 %t4460, 0
  br i1 %t4461, label %fixfast1597, label %fixslow1598
fixfast1597:
  %t4462 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4463 = extractvalue {i64, i1} %t4462, 0
  %t4464 = extractvalue {i64, i1} %t4462, 1
  br i1 %t4464, label %fixslow1598, label %fixmerge1599
fixslow1598:
  %t4465 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1599
fixmerge1599:
  %t4466 = phi i64 [ %t4463, %fixfast1597 ], [ %t4465, %fixslow1598 ]
  %t4467 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4467)
  %t4468 = and i64 %t4467, -8
  %t4469 = inttoptr i64 %t4468 to ptr
  %t4470 = load i64, ptr %t4469
  %t4471 = inttoptr i64 %t4470 to ptr
  %t4472 = call fastcc i64%t4471(i64 %t4467, i64 4, i64 %a0, i64 %a1, i64 %t4466, i64 %t4458, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4473 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t4473)
  %t4474 = and i64 %t4473, -8
  %t4475 = inttoptr i64 %t4474 to ptr
  %t4476 = load i64, ptr %t4475
  %t4477 = inttoptr i64 %t4476 to ptr
  %t4478 = call fastcc i64%t4477(i64 %t4473, i64 4, i64 %a0, i64 %a1, i64 %t4472, i64 %t4458, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4479 = load i64, ptr @"emit.internal:rd-finish"
  call void @rt_check_callable(i64 %t4479)
  %t4480 = and i64 %t4479, -8
  %t4481 = inttoptr i64 %t4480 to ptr
  %t4482 = load i64, ptr %t4481
  %t4483 = inttoptr i64 %t4482 to ptr
  %t4484 = call fastcc i64%t4483(i64 %t4479, i64 2, i64 %t4458, i64 %t4478, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4485 = call i64 @rt_cdr(i64 %t4484)
  %t4486 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4486)
  %t4487 = and i64 %t4486, -8
  %t4488 = inttoptr i64 %t4487 to ptr
  %t4489 = load i64, ptr %t4488
  %t4490 = inttoptr i64 %t4489 to ptr
  %t4491 = call fastcc i64%t4490(i64 %t4486, i64 1, i64 %t4485, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4492 = icmp ne i64 %t4491, 1
  br i1 %t4492, label %then1600, label %else1601
then1600:
  ret i64 %t4484
else1601:
  %t4493 = call i64 @rt_cdr(i64 %t4484)
  %t4494 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4494)
  %t4495 = and i64 %t4494, -8
  %t4496 = inttoptr i64 %t4495 to ptr
  %t4497 = load i64, ptr %t4496
  %t4498 = inttoptr i64 %t4497 to ptr
  %t4499 = call fastcc i64%t4498(i64 %t4494, i64 4, i64 %a0, i64 %a1, i64 %t4493, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4500 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t4500)
  %t4501 = and i64 %t4500, -8
  %t4502 = inttoptr i64 %t4501 to ptr
  %t4503 = load i64, ptr %t4502
  %t4504 = inttoptr i64 %t4503 to ptr
  %t4505 = musttail call fastcc i64 %t4504(i64 %t4500, i64 4, i64 %a0, i64 %a1, i64 %t4499, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4505
else1596:
  %t4506 = or i64 %t4279, 936
  %t4507 = and i64 %t4506, 7
  %t4508 = icmp eq i64 %t4507, 0
  br i1 %t4508, label %fixfast1602, label %fixslow1603
fixfast1602:
  %t4509 = icmp eq i64 %t4279, 936
  %t4510 = select i1 %t4509, i64 257, i64 1
  br label %fixmerge1604
fixslow1603:
  %t4511 = call i64 @rt_num_eq(i64 %t4279, i64 936)
  br label %fixmerge1604
fixmerge1604:
  %t4512 = phi i64 [ %t4510, %fixfast1602 ], [ %t4511, %fixslow1603 ]
  %t4513 = icmp ne i64 %t4512, 1
  br i1 %t4513, label %then1605, label %else1606
then1605:
  %t4514 = or i64 %a2, 16
  %t4515 = and i64 %t4514, 7
  %t4516 = icmp eq i64 %t4515, 0
  br i1 %t4516, label %fixfast1608, label %fixslow1609
fixfast1608:
  %t4517 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t4518 = extractvalue {i64, i1} %t4517, 0
  %t4519 = extractvalue {i64, i1} %t4517, 1
  br i1 %t4519, label %fixslow1609, label %fixmerge1610
fixslow1609:
  %t4520 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge1610
fixmerge1610:
  %t4521 = phi i64 [ %t4518, %fixfast1608 ], [ %t4520, %fixslow1609 ]
  %t4522 = or i64 %t4521, %a1
  %t4523 = and i64 %t4522, 7
  %t4524 = icmp eq i64 %t4523, 0
  br i1 %t4524, label %fixfast1611, label %fixslow1612
fixfast1611:
  %t4525 = icmp slt i64 %t4521, %a1
  %t4526 = select i1 %t4525, i64 257, i64 1
  br label %fixmerge1613
fixslow1612:
  %t4527 = call i64 @rt_lt(i64 %t4521, i64 %a1)
  br label %fixmerge1613
fixmerge1613:
  %t4528 = phi i64 [ %t4526, %fixfast1611 ], [ %t4527, %fixslow1612 ]
  %t4529 = icmp ne i64 %t4528, 1
  br i1 %t4529, label %then1614, label %else1615
then1614:
  %t4530 = or i64 %a2, 8
  %t4531 = and i64 %t4530, 7
  %t4532 = icmp eq i64 %t4531, 0
  br i1 %t4532, label %fixfast1617, label %fixslow1618
fixfast1617:
  %t4533 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4534 = extractvalue {i64, i1} %t4533, 0
  %t4535 = extractvalue {i64, i1} %t4533, 1
  br i1 %t4535, label %fixslow1618, label %fixmerge1619
fixslow1618:
  %t4536 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1619
fixmerge1619:
  %t4537 = phi i64 [ %t4534, %fixfast1617 ], [ %t4536, %fixslow1618 ]
  %t4538 = call i64 @rt_string_ref(i64 %a0, i64 %t4537)
  %t4539 = call i64 @rt_char_to_integer(i64 %t4538)
  %t4540 = or i64 %t4539, 448
  %t4541 = and i64 %t4540, 7
  %t4542 = icmp eq i64 %t4541, 0
  br i1 %t4542, label %fixfast1620, label %fixslow1621
fixfast1620:
  %t4543 = icmp eq i64 %t4539, 448
  %t4544 = select i1 %t4543, i64 257, i64 1
  br label %fixmerge1622
fixslow1621:
  %t4545 = call i64 @rt_num_eq(i64 %t4539, i64 448)
  br label %fixmerge1622
fixmerge1622:
  %t4546 = phi i64 [ %t4544, %fixfast1620 ], [ %t4545, %fixslow1621 ]
  %t4547 = icmp ne i64 %t4546, 1
  br i1 %t4547, label %then1623, label %else1624
then1623:
  %t4548 = or i64 %a2, 16
  %t4549 = and i64 %t4548, 7
  %t4550 = icmp eq i64 %t4549, 0
  br i1 %t4550, label %fixfast1626, label %fixslow1627
fixfast1626:
  %t4551 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t4552 = extractvalue {i64, i1} %t4551, 0
  %t4553 = extractvalue {i64, i1} %t4551, 1
  br i1 %t4553, label %fixslow1627, label %fixmerge1628
fixslow1627:
  %t4554 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge1628
fixmerge1628:
  %t4555 = phi i64 [ %t4552, %fixfast1626 ], [ %t4554, %fixslow1627 ]
  %t4556 = call i64 @rt_string_ref(i64 %a0, i64 %t4555)
  %t4557 = call i64 @rt_char_to_integer(i64 %t4556)
  %t4558 = or i64 %t4557, 320
  %t4559 = and i64 %t4558, 7
  %t4560 = icmp eq i64 %t4559, 0
  br i1 %t4560, label %fixfast1629, label %fixslow1630
fixfast1629:
  %t4561 = icmp eq i64 %t4557, 320
  %t4562 = select i1 %t4561, i64 257, i64 1
  br label %fixmerge1631
fixslow1630:
  %t4563 = call i64 @rt_num_eq(i64 %t4557, i64 320)
  br label %fixmerge1631
fixmerge1631:
  %t4564 = phi i64 [ %t4562, %fixfast1629 ], [ %t4563, %fixslow1630 ]
  br label %merge1625
else1624:
  br label %merge1625
merge1625:
  %t4565 = phi i64 [ %t4564, %fixmerge1631 ], [ 1, %else1624 ]
  br label %merge1616
else1615:
  br label %merge1616
merge1616:
  %t4566 = phi i64 [ %t4565, %merge1625 ], [ 1, %else1615 ]
  br label %merge1607
else1606:
  br label %merge1607
merge1607:
  %t4567 = phi i64 [ %t4566, %merge1616 ], [ 1, %else1606 ]
  %t4568 = icmp ne i64 %t4567, 1
  br i1 %t4568, label %then1632, label %else1633
then1632:
  %t4569 = or i64 %a2, 24
  %t4570 = and i64 %t4569, 7
  %t4571 = icmp eq i64 %t4570, 0
  br i1 %t4571, label %fixfast1634, label %fixslow1635
fixfast1634:
  %t4572 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 24)
  %t4573 = extractvalue {i64, i1} %t4572, 0
  %t4574 = extractvalue {i64, i1} %t4572, 1
  br i1 %t4574, label %fixslow1635, label %fixmerge1636
fixslow1635:
  %t4575 = call i64 @rt_add(i64 %a2, i64 24)
  br label %fixmerge1636
fixmerge1636:
  %t4576 = phi i64 [ %t4573, %fixfast1634 ], [ %t4575, %fixslow1635 ]
  %t4577 = or i64 %a2, 8
  %t4578 = and i64 %t4577, 7
  %t4579 = icmp eq i64 %t4578, 0
  br i1 %t4579, label %fixfast1637, label %fixslow1638
fixfast1637:
  %t4580 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4581 = extractvalue {i64, i1} %t4580, 0
  %t4582 = extractvalue {i64, i1} %t4580, 1
  br i1 %t4582, label %fixslow1638, label %fixmerge1639
fixslow1638:
  %t4583 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1639
fixmerge1639:
  %t4584 = phi i64 [ %t4581, %fixfast1637 ], [ %t4583, %fixslow1638 ]
  %t4585 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t4585)
  %t4586 = and i64 %t4585, -8
  %t4587 = inttoptr i64 %t4586 to ptr
  %t4588 = load i64, ptr %t4587
  %t4589 = inttoptr i64 %t4588 to ptr
  %t4590 = call fastcc i64%t4589(i64 %t4585, i64 6, i64 %a0, i64 %a1, i64 %t4576, i64 2, i64 %a3, i64 %t4584, i64 0, i64 0, ptr null)
  %t4591 = call i64 @rt_cdr(i64 %t4590)
  %t4592 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4592)
  %t4593 = and i64 %t4592, -8
  %t4594 = inttoptr i64 %t4593 to ptr
  %t4595 = load i64, ptr %t4594
  %t4596 = inttoptr i64 %t4595 to ptr
  %t4597 = call fastcc i64%t4596(i64 %t4592, i64 1, i64 %t4591, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4598 = icmp ne i64 %t4597, 1
  br i1 %t4598, label %then1640, label %else1641
then1640:
  ret i64 %t4590
else1641:
  %t4599 = call i64 @rt_car(i64 %t4590)
  %t4600 = load i64, ptr @"emit.internal:list->bytevector"
  call void @rt_check_callable(i64 %t4600)
  %t4601 = and i64 %t4600, -8
  %t4602 = inttoptr i64 %t4601 to ptr
  %t4603 = load i64, ptr %t4602
  %t4604 = inttoptr i64 %t4603 to ptr
  %t4605 = call fastcc i64%t4604(i64 %t4600, i64 1, i64 %t4599, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4606 = call i64 @rt_cdr(i64 %t4590)
  %t4607 = call i64 @rt_cons(i64 %t4605, i64 %t4606)
  ret i64 %t4607
else1633:
  %t4608 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t4608)
  %t4609 = and i64 %t4608, -8
  %t4610 = inttoptr i64 %t4609 to ptr
  %t4611 = load i64, ptr %t4610
  %t4612 = inttoptr i64 %t4611 to ptr
  %t4613 = call fastcc i64%t4612(i64 %t4608, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4614 = or i64 %a2, 8
  %t4615 = and i64 %t4614, 7
  %t4616 = icmp eq i64 %t4615, 0
  br i1 %t4616, label %fixfast1642, label %fixslow1643
fixfast1642:
  %t4617 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4618 = extractvalue {i64, i1} %t4617, 0
  %t4619 = extractvalue {i64, i1} %t4617, 1
  br i1 %t4619, label %fixslow1643, label %fixmerge1644
fixslow1643:
  %t4620 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1644
fixmerge1644:
  %t4621 = phi i64 [ %t4618, %fixfast1642 ], [ %t4620, %fixslow1643 ]
  %t4622 = call i64 @rt_substring(i64 %a0, i64 %t4621, i64 %t4613)
  %t4623 = load i64, ptr @"emit.internal:rd-number"
  call void @rt_check_callable(i64 %t4623)
  %t4624 = and i64 %t4623, -8
  %t4625 = inttoptr i64 %t4624 to ptr
  %t4626 = load i64, ptr %t4625
  %t4627 = inttoptr i64 %t4626 to ptr
  %t4628 = call fastcc i64%t4627(i64 %t4623, i64 2, i64 %t4622, i64 80, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4629 = load i64, ptr @"emit.internal:rd-number-reason?"
  call void @rt_check_callable(i64 %t4629)
  %t4630 = and i64 %t4629, -8
  %t4631 = inttoptr i64 %t4630 to ptr
  %t4632 = load i64, ptr %t4631
  %t4633 = inttoptr i64 %t4632 to ptr
  %t4634 = call fastcc i64%t4633(i64 %t4629, i64 1, i64 %t4628, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4635 = icmp ne i64 %t4634, 1
  br i1 %t4635, label %then1645, label %else1646
then1645:
  %t4636 = or i64 %a2, 8
  %t4637 = and i64 %t4636, 7
  %t4638 = icmp eq i64 %t4637, 0
  br i1 %t4638, label %fixfast1647, label %fixslow1648
fixfast1647:
  %t4639 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4640 = extractvalue {i64, i1} %t4639, 0
  %t4641 = extractvalue {i64, i1} %t4639, 1
  br i1 %t4641, label %fixslow1648, label %fixmerge1649
fixslow1648:
  %t4642 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1649
fixmerge1649:
  %t4643 = phi i64 [ %t4640, %fixfast1647 ], [ %t4642, %fixslow1648 ]
  %t4644 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4644)
  %t4645 = and i64 %t4644, -8
  %t4646 = inttoptr i64 %t4645 to ptr
  %t4647 = load i64, ptr %t4646
  %t4648 = inttoptr i64 %t4647 to ptr
  %t4649 = musttail call fastcc i64 %t4648(i64 %t4644, i64 2, i64 %t4628, i64 %t4643, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4649
else1646:
  %t4650 = call i64 @rt_cons(i64 %t4628, i64 %t4613)
  ret i64 %t4650
}

define fastcc i64 @"emit.internal:code:rd-char-name"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4654 = icmp eq i64 %argc, 1
  br i1 %t4654, label %argok1651, label %arityerr1650
arityerr1650:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.246)
  unreachable
argok1651:
  %t4655 = call i64 @rt_make_string(ptr @.str.lit.247, i64 5)
  %t4656 = call i64 @rt_string_eq(i64 %a0, i64 %t4655)
  %t4657 = icmp ne i64 %t4656, 1
  br i1 %t4657, label %then1652, label %else1653
then1652:
  %t4658 = call i64 @rt_integer_to_char(i64 56)
  ret i64 %t4658
else1653:
  %t4659 = call i64 @rt_make_string(ptr @.str.lit.248, i64 9)
  %t4660 = call i64 @rt_string_eq(i64 %a0, i64 %t4659)
  %t4661 = icmp ne i64 %t4660, 1
  br i1 %t4661, label %then1654, label %else1655
then1654:
  %t4662 = call i64 @rt_integer_to_char(i64 64)
  ret i64 %t4662
else1655:
  %t4663 = call i64 @rt_make_string(ptr @.str.lit.249, i64 6)
  %t4664 = call i64 @rt_string_eq(i64 %a0, i64 %t4663)
  %t4665 = icmp ne i64 %t4664, 1
  br i1 %t4665, label %then1656, label %else1657
then1656:
  %t4666 = call i64 @rt_integer_to_char(i64 1016)
  ret i64 %t4666
else1657:
  %t4667 = call i64 @rt_make_string(ptr @.str.lit.250, i64 6)
  %t4668 = call i64 @rt_string_eq(i64 %a0, i64 %t4667)
  %t4669 = icmp ne i64 %t4668, 1
  br i1 %t4669, label %then1658, label %else1659
then1658:
  %t4670 = call i64 @rt_integer_to_char(i64 216)
  ret i64 %t4670
else1659:
  %t4671 = call i64 @rt_make_string(ptr @.str.lit.251, i64 7)
  %t4672 = call i64 @rt_string_eq(i64 %a0, i64 %t4671)
  %t4673 = icmp ne i64 %t4672, 1
  br i1 %t4673, label %then1660, label %else1661
then1660:
  %t4674 = call i64 @rt_integer_to_char(i64 80)
  ret i64 %t4674
else1661:
  %t4675 = call i64 @rt_make_string(ptr @.str.lit.252, i64 4)
  %t4676 = call i64 @rt_string_eq(i64 %a0, i64 %t4675)
  %t4677 = icmp ne i64 %t4676, 1
  br i1 %t4677, label %then1662, label %else1663
then1662:
  %t4678 = call i64 @rt_integer_to_char(i64 0)
  ret i64 %t4678
else1663:
  %t4679 = call i64 @rt_make_string(ptr @.str.lit.253, i64 6)
  %t4680 = call i64 @rt_string_eq(i64 %a0, i64 %t4679)
  %t4681 = icmp ne i64 %t4680, 1
  br i1 %t4681, label %then1664, label %else1665
then1664:
  %t4682 = call i64 @rt_integer_to_char(i64 104)
  ret i64 %t4682
else1665:
  %t4683 = call i64 @rt_make_string(ptr @.str.lit.254, i64 5)
  %t4684 = call i64 @rt_string_eq(i64 %a0, i64 %t4683)
  %t4685 = icmp ne i64 %t4684, 1
  br i1 %t4685, label %then1666, label %else1667
then1666:
  %t4686 = call i64 @rt_integer_to_char(i64 256)
  ret i64 %t4686
else1667:
  %t4687 = call i64 @rt_make_string(ptr @.str.lit.255, i64 3)
  %t4688 = call i64 @rt_string_eq(i64 %a0, i64 %t4687)
  %t4689 = icmp ne i64 %t4688, 1
  br i1 %t4689, label %then1668, label %else1669
then1668:
  %t4690 = call i64 @rt_integer_to_char(i64 72)
  ret i64 %t4690
else1669:
  %t4691 = call i64 @rt_make_string(ptr @.str.lit.256, i64 3)
  %t4692 = call i64 @rt_string_eq(i64 %a0, i64 %t4691)
  %t4693 = icmp ne i64 %t4692, 1
  br i1 %t4693, label %then1670, label %else1671
then1670:
  %t4694 = call i64 @rt_integer_to_char(i64 0)
  ret i64 %t4694
else1671:
  %t4695 = call i64 @rt_make_string(ptr @.str.lit.257, i64 7)
  %t4696 = call i64 @rt_string_eq(i64 %a0, i64 %t4695)
  %t4697 = icmp ne i64 %t4696, 1
  br i1 %t4697, label %then1672, label %else1673
then1672:
  %t4698 = call i64 @rt_integer_to_char(i64 216)
  ret i64 %t4698
else1673:
  %t4699 = call i64 @rt_make_string(ptr @.str.lit.258, i64 3)
  %t4700 = call i64 @rt_string_eq(i64 %a0, i64 %t4699)
  %t4701 = icmp ne i64 %t4700, 1
  br i1 %t4701, label %then1674, label %else1675
then1674:
  %t4702 = call i64 @rt_integer_to_char(i64 216)
  ret i64 %t4702
else1675:
  %t4703 = call i64 @rt_make_string(ptr @.str.lit.259, i64 4)
  %t4704 = call i64 @rt_string_eq(i64 %a0, i64 %t4703)
  %t4705 = icmp ne i64 %t4704, 1
  br i1 %t4705, label %then1676, label %else1677
then1676:
  %t4706 = call i64 @rt_integer_to_char(i64 96)
  ret i64 %t4706
else1677:
  ret i64 1
}

define fastcc i64 @"emit.internal:code_1277"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4710 = icmp eq i64 %argc, 2
  br i1 %t4710, label %argok1679, label %arityerr1678
arityerr1678:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.261)
  unreachable
argok1679:
  %t4711 = and i64 %self, -8
  %t4712 = inttoptr i64 %t4711 to ptr
  %t4713 = getelementptr i64, ptr %t4712, i64 1
  %t4714 = load i64, ptr %t4713
  %t4715 = or i64 %a0, %t4714
  %t4716 = and i64 %t4715, 7
  %t4717 = icmp eq i64 %t4716, 0
  br i1 %t4717, label %fixfast1680, label %fixslow1681
fixfast1680:
  %t4718 = icmp slt i64 %a0, %t4714
  %t4719 = select i1 %t4718, i64 257, i64 1
  br label %fixmerge1682
fixslow1681:
  %t4720 = call i64 @rt_lt(i64 %a0, i64 %t4714)
  br label %fixmerge1682
fixmerge1682:
  %t4721 = phi i64 [ %t4719, %fixfast1680 ], [ %t4720, %fixslow1681 ]
  %t4722 = icmp ne i64 %t4721, 1
  br i1 %t4722, label %then1683, label %else1684
then1683:
  %t4723 = and i64 %self, -8
  %t4724 = inttoptr i64 %t4723 to ptr
  %t4725 = getelementptr i64, ptr %t4724, i64 2
  %t4726 = load i64, ptr %t4725
  %t4727 = call i64 @rt_string_ref(i64 %t4726, i64 %a0)
  %t4728 = load i64, ptr @"emit.internal:rd-hex-digit?"
  call void @rt_check_callable(i64 %t4728)
  %t4729 = and i64 %t4728, -8
  %t4730 = inttoptr i64 %t4729 to ptr
  %t4731 = load i64, ptr %t4730
  %t4732 = inttoptr i64 %t4731 to ptr
  %t4733 = call fastcc i64%t4732(i64 %t4728, i64 1, i64 %t4727, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4734 = icmp ne i64 %t4733, 1
  br i1 %t4734, label %then1685, label %else1686
then1685:
  %t4735 = or i64 %a0, 8
  %t4736 = and i64 %t4735, 7
  %t4737 = icmp eq i64 %t4736, 0
  br i1 %t4737, label %fixfast1687, label %fixslow1688
fixfast1687:
  %t4738 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4739 = extractvalue {i64, i1} %t4738, 0
  %t4740 = extractvalue {i64, i1} %t4738, 1
  br i1 %t4740, label %fixslow1688, label %fixmerge1689
fixslow1688:
  %t4741 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1689
fixmerge1689:
  %t4742 = phi i64 [ %t4739, %fixfast1687 ], [ %t4741, %fixslow1688 ]
  %t4743 = or i64 %a1, 128
  %t4744 = and i64 %t4743, 7
  %t4745 = icmp eq i64 %t4744, 0
  br i1 %t4745, label %fixfast1690, label %fixslow1691
fixfast1690:
  %t4746 = ashr i64 %a1, 3
  %t4747 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t4746, i64 128)
  %t4748 = extractvalue {i64, i1} %t4747, 0
  %t4749 = extractvalue {i64, i1} %t4747, 1
  br i1 %t4749, label %fixslow1691, label %fixmerge1692
fixslow1691:
  %t4750 = call i64 @rt_mul(i64 %a1, i64 128)
  br label %fixmerge1692
fixmerge1692:
  %t4751 = phi i64 [ %t4748, %fixfast1690 ], [ %t4750, %fixslow1691 ]
  %t4752 = load i64, ptr @"emit.internal:rd-hex-digit"
  call void @rt_check_callable(i64 %t4752)
  %t4753 = and i64 %t4752, -8
  %t4754 = inttoptr i64 %t4753 to ptr
  %t4755 = load i64, ptr %t4754
  %t4756 = inttoptr i64 %t4755 to ptr
  %t4757 = call fastcc i64%t4756(i64 %t4752, i64 1, i64 %t4727, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4758 = or i64 %t4751, %t4757
  %t4759 = and i64 %t4758, 7
  %t4760 = icmp eq i64 %t4759, 0
  br i1 %t4760, label %fixfast1693, label %fixslow1694
fixfast1693:
  %t4761 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4751, i64 %t4757)
  %t4762 = extractvalue {i64, i1} %t4761, 0
  %t4763 = extractvalue {i64, i1} %t4761, 1
  br i1 %t4763, label %fixslow1694, label %fixmerge1695
fixslow1694:
  %t4764 = call i64 @rt_add(i64 %t4751, i64 %t4757)
  br label %fixmerge1695
fixmerge1695:
  %t4765 = phi i64 [ %t4762, %fixfast1693 ], [ %t4764, %fixslow1694 ]
  %t4766 = musttail call fastcc i64 @"emit.internal:code_1277"(i64 %self, i64 2, i64 %t4742, i64 %t4765, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4766
else1686:
  ret i64 1
else1684:
  ret i64 %a1
}

define fastcc i64 @"emit.internal:code:rd-char-hex"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4767 = icmp eq i64 %argc, 1
  br i1 %t4767, label %argok1697, label %arityerr1696
arityerr1696:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.263)
  unreachable
argok1697:
  %t4768 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t4769 = call i64 @rt_char_to_integer(i64 %t4768)
  %t4770 = or i64 %t4769, 960
  %t4771 = and i64 %t4770, 7
  %t4772 = icmp eq i64 %t4771, 0
  br i1 %t4772, label %fixfast1698, label %fixslow1699
fixfast1698:
  %t4773 = icmp eq i64 %t4769, 960
  %t4774 = select i1 %t4773, i64 257, i64 1
  br label %fixmerge1700
fixslow1699:
  %t4775 = call i64 @rt_num_eq(i64 %t4769, i64 960)
  br label %fixmerge1700
fixmerge1700:
  %t4776 = phi i64 [ %t4774, %fixfast1698 ], [ %t4775, %fixslow1699 ]
  %t4777 = icmp ne i64 %t4776, 1
  br i1 %t4777, label %then1701, label %else1702
then1701:
  %t4778 = call i64 @rt_string_length(i64 %a0)
  %t4779 = call ptr @rt_alloc_words(i64 4)
  %t4780 = ptrtoint ptr %t4779 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1277" to i64), ptr %t4779
  %t4781 = or i64 %t4780, 4
  %t4782 = getelementptr i64, ptr %t4779, i64 1
  store i64 %t4778, ptr %t4782
  %t4783 = getelementptr i64, ptr %t4779, i64 2
  store i64 %a0, ptr %t4783
  %t4784 = getelementptr i64, ptr %t4779, i64 3
  store i64 %t4781, ptr %t4784
  %t4785 = musttail call fastcc i64 @"emit.internal:code_1277"(i64 %t4781, i64 2, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4785
else1702:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4789 = icmp eq i64 %argc, 4
  br i1 %t4789, label %argok1704, label %arityerr1703
arityerr1703:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.265)
  unreachable
argok1704:
  %t4790 = or i64 %a2, 8
  %t4791 = and i64 %t4790, 7
  %t4792 = icmp eq i64 %t4791, 0
  br i1 %t4792, label %fixfast1705, label %fixslow1706
fixfast1705:
  %t4793 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4794 = extractvalue {i64, i1} %t4793, 0
  %t4795 = extractvalue {i64, i1} %t4793, 1
  br i1 %t4795, label %fixslow1706, label %fixmerge1707
fixslow1706:
  %t4796 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1707
fixmerge1707:
  %t4797 = phi i64 [ %t4794, %fixfast1705 ], [ %t4796, %fixslow1706 ]
  %t4798 = or i64 %t4797, 8
  %t4799 = and i64 %t4798, 7
  %t4800 = icmp eq i64 %t4799, 0
  br i1 %t4800, label %fixfast1708, label %fixslow1709
fixfast1708:
  %t4801 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4797, i64 8)
  %t4802 = extractvalue {i64, i1} %t4801, 0
  %t4803 = extractvalue {i64, i1} %t4801, 1
  br i1 %t4803, label %fixslow1709, label %fixmerge1710
fixslow1709:
  %t4804 = call i64 @rt_add(i64 %t4797, i64 8)
  br label %fixmerge1710
fixmerge1710:
  %t4805 = phi i64 [ %t4802, %fixfast1708 ], [ %t4804, %fixslow1709 ]
  %t4806 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t4806)
  %t4807 = and i64 %t4806, -8
  %t4808 = inttoptr i64 %t4807 to ptr
  %t4809 = load i64, ptr %t4808
  %t4810 = inttoptr i64 %t4809 to ptr
  %t4811 = call fastcc i64%t4810(i64 %t4806, i64 3, i64 %a0, i64 %a1, i64 %t4805, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4812 = call i64 @rt_substring(i64 %a0, i64 %t4797, i64 %t4811)
  %t4813 = call i64 @rt_string_length(i64 %t4812)
  %t4814 = or i64 %t4813, 8
  %t4815 = and i64 %t4814, 7
  %t4816 = icmp eq i64 %t4815, 0
  br i1 %t4816, label %fixfast1711, label %fixslow1712
fixfast1711:
  %t4817 = icmp eq i64 %t4813, 8
  %t4818 = select i1 %t4817, i64 257, i64 1
  br label %fixmerge1713
fixslow1712:
  %t4819 = call i64 @rt_num_eq(i64 %t4813, i64 8)
  br label %fixmerge1713
fixmerge1713:
  %t4820 = phi i64 [ %t4818, %fixfast1711 ], [ %t4819, %fixslow1712 ]
  %t4821 = icmp ne i64 %t4820, 1
  br i1 %t4821, label %then1714, label %else1715
then1714:
  %t4822 = call i64 @rt_string_ref(i64 %a0, i64 %t4797)
  %t4823 = call i64 @rt_cons(i64 %t4822, i64 %t4811)
  ret i64 %t4823
else1715:
  %t4824 = load i64, ptr @"emit.internal:rd-fold?"
  call void @rt_check_callable(i64 %t4824)
  %t4825 = and i64 %t4824, -8
  %t4826 = inttoptr i64 %t4825 to ptr
  %t4827 = load i64, ptr %t4826
  %t4828 = inttoptr i64 %t4827 to ptr
  %t4829 = call fastcc i64%t4828(i64 %t4824, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4830 = icmp ne i64 %t4829, 1
  br i1 %t4830, label %then1716, label %else1717
then1716:
  %t4831 = load i64, ptr @"emit.internal:rd-fold-token"
  call void @rt_check_callable(i64 %t4831)
  %t4832 = and i64 %t4831, -8
  %t4833 = inttoptr i64 %t4832 to ptr
  %t4834 = load i64, ptr %t4833
  %t4835 = inttoptr i64 %t4834 to ptr
  %t4836 = call fastcc i64%t4835(i64 %t4831, i64 1, i64 %t4812, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1718
else1717:
  br label %merge1718
merge1718:
  %t4837 = phi i64 [ %t4836, %then1716 ], [ %t4812, %else1717 ]
  %t4838 = load i64, ptr @"emit.internal:rd-char-hex"
  call void @rt_check_callable(i64 %t4838)
  %t4839 = and i64 %t4838, -8
  %t4840 = inttoptr i64 %t4839 to ptr
  %t4841 = load i64, ptr %t4840
  %t4842 = inttoptr i64 %t4841 to ptr
  %t4843 = call fastcc i64%t4842(i64 %t4838, i64 1, i64 %t4837, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4844 = icmp ne i64 %t4843, 1
  br i1 %t4844, label %then1719, label %else1720
then1719:
  %t4845 = call i64 @rt_integer_to_char(i64 %t4843)
  %t4846 = call i64 @rt_cons(i64 %t4845, i64 %t4811)
  ret i64 %t4846
else1720:
  %t4847 = load i64, ptr @"emit.internal:rd-char-name"
  call void @rt_check_callable(i64 %t4847)
  %t4848 = and i64 %t4847, -8
  %t4849 = inttoptr i64 %t4848 to ptr
  %t4850 = load i64, ptr %t4849
  %t4851 = inttoptr i64 %t4850 to ptr
  %t4852 = call fastcc i64%t4851(i64 %t4847, i64 1, i64 %t4837, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4853 = icmp ne i64 %t4852, 1
  br i1 %t4853, label %then1721, label %else1722
then1721:
  %t4854 = call i64 @rt_cons(i64 %t4852, i64 %t4811)
  ret i64 %t4854
else1722:
  %t4855 = load i64, ptr @.sym.slot.267
  %t4856 = icmp eq i64 %t4855, 0
  br i1 %t4856, label %intern1723, label %interned1724
intern1723:
  %t4857 = call i64 @rt_intern(ptr @.str.sym.266)
  store i64 %t4857, ptr @.sym.slot.267
  br label %interned1724
interned1724:
  %t4858 = phi i64 [ %t4855, %else1722 ], [ %t4857, %intern1723 ]
  %t4859 = or i64 %a2, 8
  %t4860 = and i64 %t4859, 7
  %t4861 = icmp eq i64 %t4860, 0
  br i1 %t4861, label %fixfast1725, label %fixslow1726
fixfast1725:
  %t4862 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4863 = extractvalue {i64, i1} %t4862, 0
  %t4864 = extractvalue {i64, i1} %t4862, 1
  br i1 %t4864, label %fixslow1726, label %fixmerge1727
fixslow1726:
  %t4865 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1727
fixmerge1727:
  %t4866 = phi i64 [ %t4863, %fixfast1725 ], [ %t4865, %fixslow1726 ]
  %t4867 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4867)
  %t4868 = and i64 %t4867, -8
  %t4869 = inttoptr i64 %t4868 to ptr
  %t4870 = load i64, ptr %t4869
  %t4871 = inttoptr i64 %t4870 to ptr
  %t4872 = musttail call fastcc i64 %t4871(i64 %t4867, i64 2, i64 %t4858, i64 %t4866, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4872
}

define fastcc i64 @"emit.internal:code_1314"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4876 = icmp eq i64 %argc, 2
  br i1 %t4876, label %argok1729, label %arityerr1728
arityerr1728:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.269)
  unreachable
argok1729:
  %t4877 = and i64 %self, -8
  %t4878 = inttoptr i64 %t4877 to ptr
  %t4879 = getelementptr i64, ptr %t4878, i64 1
  %t4880 = load i64, ptr %t4879
  %t4881 = or i64 %a0, %t4880
  %t4882 = and i64 %t4881, 7
  %t4883 = icmp eq i64 %t4882, 0
  br i1 %t4883, label %fixfast1730, label %fixslow1731
fixfast1730:
  %t4884 = icmp slt i64 %a0, %t4880
  %t4885 = select i1 %t4884, i64 257, i64 1
  br label %fixmerge1732
fixslow1731:
  %t4886 = call i64 @rt_lt(i64 %a0, i64 %t4880)
  br label %fixmerge1732
fixmerge1732:
  %t4887 = phi i64 [ %t4885, %fixfast1730 ], [ %t4886, %fixslow1731 ]
  %t4888 = icmp ne i64 %t4887, 1
  br i1 %t4888, label %then1733, label %else1734
then1733:
  %t4889 = and i64 %self, -8
  %t4890 = inttoptr i64 %t4889 to ptr
  %t4891 = getelementptr i64, ptr %t4890, i64 2
  %t4892 = load i64, ptr %t4891
  %t4893 = call i64 @rt_string_ref(i64 %t4892, i64 %a0)
  %t4894 = call i64 @rt_char_to_integer(i64 %t4893)
  %t4895 = or i64 %t4894, 992
  %t4896 = and i64 %t4895, 7
  %t4897 = icmp eq i64 %t4896, 0
  br i1 %t4897, label %fixfast1735, label %fixslow1736
fixfast1735:
  %t4898 = icmp eq i64 %t4894, 992
  %t4899 = select i1 %t4898, i64 257, i64 1
  br label %fixmerge1737
fixslow1736:
  %t4900 = call i64 @rt_num_eq(i64 %t4894, i64 992)
  br label %fixmerge1737
fixmerge1737:
  %t4901 = phi i64 [ %t4899, %fixfast1735 ], [ %t4900, %fixslow1736 ]
  %t4902 = icmp ne i64 %t4901, 1
  br i1 %t4902, label %then1738, label %else1739
then1738:
  %t4903 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t4903)
  %t4904 = and i64 %t4903, -8
  %t4905 = inttoptr i64 %t4904 to ptr
  %t4906 = load i64, ptr %t4905
  %t4907 = inttoptr i64 %t4906 to ptr
  %t4908 = call fastcc i64%t4907(i64 %t4903, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4909 = call i64 @rt_list_to_string(i64 %t4908)
  %t4910 = call i64 @rt_string_to_symbol(i64 %t4909)
  %t4911 = or i64 %a0, 8
  %t4912 = and i64 %t4911, 7
  %t4913 = icmp eq i64 %t4912, 0
  br i1 %t4913, label %fixfast1740, label %fixslow1741
fixfast1740:
  %t4914 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4915 = extractvalue {i64, i1} %t4914, 0
  %t4916 = extractvalue {i64, i1} %t4914, 1
  br i1 %t4916, label %fixslow1741, label %fixmerge1742
fixslow1741:
  %t4917 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1742
fixmerge1742:
  %t4918 = phi i64 [ %t4915, %fixfast1740 ], [ %t4917, %fixslow1741 ]
  %t4919 = call i64 @rt_cons(i64 %t4910, i64 %t4918)
  ret i64 %t4919
else1739:
  %t4920 = or i64 %t4894, 736
  %t4921 = and i64 %t4920, 7
  %t4922 = icmp eq i64 %t4921, 0
  br i1 %t4922, label %fixfast1743, label %fixslow1744
fixfast1743:
  %t4923 = icmp eq i64 %t4894, 736
  %t4924 = select i1 %t4923, i64 257, i64 1
  br label %fixmerge1745
fixslow1744:
  %t4925 = call i64 @rt_num_eq(i64 %t4894, i64 736)
  br label %fixmerge1745
fixmerge1745:
  %t4926 = phi i64 [ %t4924, %fixfast1743 ], [ %t4925, %fixslow1744 ]
  %t4927 = icmp ne i64 %t4926, 1
  br i1 %t4927, label %then1746, label %else1747
then1746:
  %t4928 = or i64 %a0, 8
  %t4929 = and i64 %t4928, 7
  %t4930 = icmp eq i64 %t4929, 0
  br i1 %t4930, label %fixfast1749, label %fixslow1750
fixfast1749:
  %t4931 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4932 = extractvalue {i64, i1} %t4931, 0
  %t4933 = extractvalue {i64, i1} %t4931, 1
  br i1 %t4933, label %fixslow1750, label %fixmerge1751
fixslow1750:
  %t4934 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1751
fixmerge1751:
  %t4935 = phi i64 [ %t4932, %fixfast1749 ], [ %t4934, %fixslow1750 ]
  %t4936 = and i64 %self, -8
  %t4937 = inttoptr i64 %t4936 to ptr
  %t4938 = getelementptr i64, ptr %t4937, i64 1
  %t4939 = load i64, ptr %t4938
  %t4940 = or i64 %t4935, %t4939
  %t4941 = and i64 %t4940, 7
  %t4942 = icmp eq i64 %t4941, 0
  br i1 %t4942, label %fixfast1752, label %fixslow1753
fixfast1752:
  %t4943 = icmp slt i64 %t4935, %t4939
  %t4944 = select i1 %t4943, i64 257, i64 1
  br label %fixmerge1754
fixslow1753:
  %t4945 = call i64 @rt_lt(i64 %t4935, i64 %t4939)
  br label %fixmerge1754
fixmerge1754:
  %t4946 = phi i64 [ %t4944, %fixfast1752 ], [ %t4945, %fixslow1753 ]
  br label %merge1748
else1747:
  br label %merge1748
merge1748:
  %t4947 = phi i64 [ %t4946, %fixmerge1754 ], [ 1, %else1747 ]
  %t4948 = icmp ne i64 %t4947, 1
  br i1 %t4948, label %then1755, label %else1756
then1755:
  %t4949 = and i64 %self, -8
  %t4950 = inttoptr i64 %t4949 to ptr
  %t4951 = getelementptr i64, ptr %t4950, i64 2
  %t4952 = load i64, ptr %t4951
  %t4953 = or i64 %a0, 8
  %t4954 = and i64 %t4953, 7
  %t4955 = icmp eq i64 %t4954, 0
  br i1 %t4955, label %fixfast1757, label %fixslow1758
fixfast1757:
  %t4956 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4957 = extractvalue {i64, i1} %t4956, 0
  %t4958 = extractvalue {i64, i1} %t4956, 1
  br i1 %t4958, label %fixslow1758, label %fixmerge1759
fixslow1758:
  %t4959 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1759
fixmerge1759:
  %t4960 = phi i64 [ %t4957, %fixfast1757 ], [ %t4959, %fixslow1758 ]
  %t4961 = call i64 @rt_string_ref(i64 %t4952, i64 %t4960)
  %t4962 = call i64 @rt_char_to_integer(i64 %t4961)
  %t4963 = or i64 %t4962, 960
  %t4964 = and i64 %t4963, 7
  %t4965 = icmp eq i64 %t4964, 0
  br i1 %t4965, label %fixfast1760, label %fixslow1761
fixfast1760:
  %t4966 = icmp eq i64 %t4962, 960
  %t4967 = select i1 %t4966, i64 257, i64 1
  br label %fixmerge1762
fixslow1761:
  %t4968 = call i64 @rt_num_eq(i64 %t4962, i64 960)
  br label %fixmerge1762
fixmerge1762:
  %t4969 = phi i64 [ %t4967, %fixfast1760 ], [ %t4968, %fixslow1761 ]
  %t4970 = icmp ne i64 %t4969, 1
  br i1 %t4970, label %then1763, label %else1764
then1763:
  %t4971 = and i64 %self, -8
  %t4972 = inttoptr i64 %t4971 to ptr
  %t4973 = getelementptr i64, ptr %t4972, i64 2
  %t4974 = load i64, ptr %t4973
  %t4975 = and i64 %self, -8
  %t4976 = inttoptr i64 %t4975 to ptr
  %t4977 = getelementptr i64, ptr %t4976, i64 1
  %t4978 = load i64, ptr %t4977
  %t4979 = or i64 %a0, 16
  %t4980 = and i64 %t4979, 7
  %t4981 = icmp eq i64 %t4980, 0
  br i1 %t4981, label %fixfast1765, label %fixslow1766
fixfast1765:
  %t4982 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 16)
  %t4983 = extractvalue {i64, i1} %t4982, 0
  %t4984 = extractvalue {i64, i1} %t4982, 1
  br i1 %t4984, label %fixslow1766, label %fixmerge1767
fixslow1766:
  %t4985 = call i64 @rt_add(i64 %a0, i64 16)
  br label %fixmerge1767
fixmerge1767:
  %t4986 = phi i64 [ %t4983, %fixfast1765 ], [ %t4985, %fixslow1766 ]
  %t4987 = load i64, ptr @"emit.internal:rd-hex"
  call void @rt_check_callable(i64 %t4987)
  %t4988 = and i64 %t4987, -8
  %t4989 = inttoptr i64 %t4988 to ptr
  %t4990 = load i64, ptr %t4989
  %t4991 = inttoptr i64 %t4990 to ptr
  %t4992 = call fastcc i64%t4991(i64 %t4987, i64 4, i64 %t4974, i64 %t4978, i64 %t4986, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4993 = call i64 @rt_cdr(i64 %t4992)
  %t4994 = call i64 @rt_car(i64 %t4992)
  %t4995 = call i64 @rt_integer_to_char(i64 %t4994)
  %t4996 = call i64 @rt_cons(i64 %t4995, i64 %a1)
  %t4997 = musttail call fastcc i64 @"emit.internal:code_1314"(i64 %self, i64 2, i64 %t4993, i64 %t4996, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4997
else1764:
  %t4998 = or i64 %a0, 16
  %t4999 = and i64 %t4998, 7
  %t5000 = icmp eq i64 %t4999, 0
  br i1 %t5000, label %fixfast1768, label %fixslow1769
fixfast1768:
  %t5001 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 16)
  %t5002 = extractvalue {i64, i1} %t5001, 0
  %t5003 = extractvalue {i64, i1} %t5001, 1
  br i1 %t5003, label %fixslow1769, label %fixmerge1770
fixslow1769:
  %t5004 = call i64 @rt_add(i64 %a0, i64 16)
  br label %fixmerge1770
fixmerge1770:
  %t5005 = phi i64 [ %t5002, %fixfast1768 ], [ %t5004, %fixslow1769 ]
  %t5006 = load i64, ptr @"emit.internal:rd-str-esc"
  call void @rt_check_callable(i64 %t5006)
  %t5007 = and i64 %t5006, -8
  %t5008 = inttoptr i64 %t5007 to ptr
  %t5009 = load i64, ptr %t5008
  %t5010 = inttoptr i64 %t5009 to ptr
  %t5011 = call fastcc i64%t5010(i64 %t5006, i64 1, i64 %t4961, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5012 = call i64 @rt_cons(i64 %t5011, i64 %a1)
  %t5013 = musttail call fastcc i64 @"emit.internal:code_1314"(i64 %self, i64 2, i64 %t5005, i64 %t5012, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5013
else1756:
  %t5014 = or i64 %a0, 8
  %t5015 = and i64 %t5014, 7
  %t5016 = icmp eq i64 %t5015, 0
  br i1 %t5016, label %fixfast1771, label %fixslow1772
fixfast1771:
  %t5017 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5018 = extractvalue {i64, i1} %t5017, 0
  %t5019 = extractvalue {i64, i1} %t5017, 1
  br i1 %t5019, label %fixslow1772, label %fixmerge1773
fixslow1772:
  %t5020 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1773
fixmerge1773:
  %t5021 = phi i64 [ %t5018, %fixfast1771 ], [ %t5020, %fixslow1772 ]
  %t5022 = call i64 @rt_cons(i64 %t4893, i64 %a1)
  %t5023 = musttail call fastcc i64 @"emit.internal:code_1314"(i64 %self, i64 2, i64 %t5021, i64 %t5022, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5023
else1734:
  %t5024 = load i64, ptr @.sym.slot.271
  %t5025 = icmp eq i64 %t5024, 0
  br i1 %t5025, label %intern1774, label %interned1775
intern1774:
  %t5026 = call i64 @rt_intern(ptr @.str.sym.270)
  store i64 %t5026, ptr @.sym.slot.271
  br label %interned1775
interned1775:
  %t5027 = phi i64 [ %t5024, %else1734 ], [ %t5026, %intern1774 ]
  %t5028 = and i64 %self, -8
  %t5029 = inttoptr i64 %t5028 to ptr
  %t5030 = getelementptr i64, ptr %t5029, i64 4
  %t5031 = load i64, ptr %t5030
  %t5032 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5032)
  %t5033 = and i64 %t5032, -8
  %t5034 = inttoptr i64 %t5033 to ptr
  %t5035 = load i64, ptr %t5034
  %t5036 = inttoptr i64 %t5035 to ptr
  %t5037 = musttail call fastcc i64 %t5036(i64 %t5032, i64 2, i64 %t5027, i64 %t5031, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5037
}

define fastcc i64 @"emit.internal:code:rd-bar"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5038 = icmp eq i64 %argc, 4
  br i1 %t5038, label %argok1777, label %arityerr1776
arityerr1776:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.273)
  unreachable
argok1777:
  %t5039 = call ptr @rt_alloc_words(i64 5)
  %t5040 = ptrtoint ptr %t5039 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1314" to i64), ptr %t5039
  %t5041 = or i64 %t5040, 4
  %t5042 = getelementptr i64, ptr %t5039, i64 1
  store i64 %a1, ptr %t5042
  %t5043 = getelementptr i64, ptr %t5039, i64 2
  store i64 %a0, ptr %t5043
  %t5044 = getelementptr i64, ptr %t5039, i64 3
  store i64 %t5041, ptr %t5044
  %t5045 = getelementptr i64, ptr %t5039, i64 4
  store i64 %a3, ptr %t5045
  %t5046 = musttail call fastcc i64 @"emit.internal:code_1314"(i64 %t5041, i64 2, i64 %a2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5046
}

define fastcc i64 @"emit.internal:code:rd-quote"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5050 = icmp eq i64 %argc, 4
  br i1 %t5050, label %argok1779, label %arityerr1778
arityerr1778:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.275)
  unreachable
argok1779:
  %t5051 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5051)
  %t5052 = and i64 %t5051, -8
  %t5053 = inttoptr i64 %t5052 to ptr
  %t5054 = load i64, ptr %t5053
  %t5055 = inttoptr i64 %t5054 to ptr
  %t5056 = call fastcc i64%t5055(i64 %t5051, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5057 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5057)
  %t5058 = and i64 %t5057, -8
  %t5059 = inttoptr i64 %t5058 to ptr
  %t5060 = load i64, ptr %t5059
  %t5061 = inttoptr i64 %t5060 to ptr
  %t5062 = call fastcc i64%t5061(i64 %t5057, i64 4, i64 %a0, i64 %a1, i64 %t5056, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5063 = call i64 @rt_cdr(i64 %t5062)
  %t5064 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5064)
  %t5065 = and i64 %t5064, -8
  %t5066 = inttoptr i64 %t5065 to ptr
  %t5067 = load i64, ptr %t5066
  %t5068 = inttoptr i64 %t5067 to ptr
  %t5069 = call fastcc i64%t5068(i64 %t5064, i64 1, i64 %t5063, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5070 = icmp ne i64 %t5069, 1
  br i1 %t5070, label %then1780, label %else1781
then1780:
  ret i64 %t5062
else1781:
  %t5071 = load i64, ptr @.sym.slot.277
  %t5072 = icmp eq i64 %t5071, 0
  br i1 %t5072, label %intern1782, label %interned1783
intern1782:
  %t5073 = call i64 @rt_intern(ptr @.str.sym.276)
  store i64 %t5073, ptr @.sym.slot.277
  br label %interned1783
interned1783:
  %t5074 = phi i64 [ %t5071, %else1781 ], [ %t5073, %intern1782 ]
  %t5075 = call i64 @rt_car(i64 %t5062)
  %t5076 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5076)
  %t5077 = and i64 %t5076, -8
  %t5078 = inttoptr i64 %t5077 to ptr
  %t5079 = load i64, ptr %t5078
  %t5080 = inttoptr i64 %t5079 to ptr
  %t5081 = call fastcc i64%t5080(i64 %t5076, i64 2, i64 %t5074, i64 %t5075, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5082 = call i64 @rt_cdr(i64 %t5062)
  %t5083 = call i64 @rt_cons(i64 %t5081, i64 %t5082)
  ret i64 %t5083
}

define fastcc i64 @"emit.internal:code:rd-quasi"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5087 = icmp eq i64 %argc, 4
  br i1 %t5087, label %argok1785, label %arityerr1784
arityerr1784:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.279)
  unreachable
argok1785:
  %t5088 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5088)
  %t5089 = and i64 %t5088, -8
  %t5090 = inttoptr i64 %t5089 to ptr
  %t5091 = load i64, ptr %t5090
  %t5092 = inttoptr i64 %t5091 to ptr
  %t5093 = call fastcc i64%t5092(i64 %t5088, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5094 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5094)
  %t5095 = and i64 %t5094, -8
  %t5096 = inttoptr i64 %t5095 to ptr
  %t5097 = load i64, ptr %t5096
  %t5098 = inttoptr i64 %t5097 to ptr
  %t5099 = call fastcc i64%t5098(i64 %t5094, i64 4, i64 %a0, i64 %a1, i64 %t5093, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5100 = call i64 @rt_cdr(i64 %t5099)
  %t5101 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5101)
  %t5102 = and i64 %t5101, -8
  %t5103 = inttoptr i64 %t5102 to ptr
  %t5104 = load i64, ptr %t5103
  %t5105 = inttoptr i64 %t5104 to ptr
  %t5106 = call fastcc i64%t5105(i64 %t5101, i64 1, i64 %t5100, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5107 = icmp ne i64 %t5106, 1
  br i1 %t5107, label %then1786, label %else1787
then1786:
  ret i64 %t5099
else1787:
  %t5108 = load i64, ptr @.sym.slot.281
  %t5109 = icmp eq i64 %t5108, 0
  br i1 %t5109, label %intern1788, label %interned1789
intern1788:
  %t5110 = call i64 @rt_intern(ptr @.str.sym.280)
  store i64 %t5110, ptr @.sym.slot.281
  br label %interned1789
interned1789:
  %t5111 = phi i64 [ %t5108, %else1787 ], [ %t5110, %intern1788 ]
  %t5112 = call i64 @rt_car(i64 %t5099)
  %t5113 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5113)
  %t5114 = and i64 %t5113, -8
  %t5115 = inttoptr i64 %t5114 to ptr
  %t5116 = load i64, ptr %t5115
  %t5117 = inttoptr i64 %t5116 to ptr
  %t5118 = call fastcc i64%t5117(i64 %t5113, i64 2, i64 %t5111, i64 %t5112, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5119 = call i64 @rt_cdr(i64 %t5099)
  %t5120 = call i64 @rt_cons(i64 %t5118, i64 %t5119)
  ret i64 %t5120
}

define fastcc i64 @"emit.internal:code:rd-unquote"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5124 = icmp eq i64 %argc, 4
  br i1 %t5124, label %argok1791, label %arityerr1790
arityerr1790:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.283)
  unreachable
argok1791:
  %t5125 = or i64 %a2, %a1
  %t5126 = and i64 %t5125, 7
  %t5127 = icmp eq i64 %t5126, 0
  br i1 %t5127, label %fixfast1792, label %fixslow1793
fixfast1792:
  %t5128 = icmp slt i64 %a2, %a1
  %t5129 = select i1 %t5128, i64 257, i64 1
  br label %fixmerge1794
fixslow1793:
  %t5130 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1794
fixmerge1794:
  %t5131 = phi i64 [ %t5129, %fixfast1792 ], [ %t5130, %fixslow1793 ]
  %t5132 = icmp ne i64 %t5131, 1
  br i1 %t5132, label %then1795, label %else1796
then1795:
  %t5133 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t5134 = call i64 @rt_char_to_integer(i64 %t5133)
  %t5135 = or i64 %t5134, 512
  %t5136 = and i64 %t5135, 7
  %t5137 = icmp eq i64 %t5136, 0
  br i1 %t5137, label %fixfast1798, label %fixslow1799
fixfast1798:
  %t5138 = icmp eq i64 %t5134, 512
  %t5139 = select i1 %t5138, i64 257, i64 1
  br label %fixmerge1800
fixslow1799:
  %t5140 = call i64 @rt_num_eq(i64 %t5134, i64 512)
  br label %fixmerge1800
fixmerge1800:
  %t5141 = phi i64 [ %t5139, %fixfast1798 ], [ %t5140, %fixslow1799 ]
  br label %merge1797
else1796:
  br label %merge1797
merge1797:
  %t5142 = phi i64 [ %t5141, %fixmerge1800 ], [ 1, %else1796 ]
  %t5143 = icmp ne i64 %t5142, 1
  br i1 %t5143, label %then1801, label %else1802
then1801:
  %t5144 = or i64 %a2, 8
  %t5145 = and i64 %t5144, 7
  %t5146 = icmp eq i64 %t5145, 0
  br i1 %t5146, label %fixfast1803, label %fixslow1804
fixfast1803:
  %t5147 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5148 = extractvalue {i64, i1} %t5147, 0
  %t5149 = extractvalue {i64, i1} %t5147, 1
  br i1 %t5149, label %fixslow1804, label %fixmerge1805
fixslow1804:
  %t5150 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1805
fixmerge1805:
  %t5151 = phi i64 [ %t5148, %fixfast1803 ], [ %t5150, %fixslow1804 ]
  %t5152 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5152)
  %t5153 = and i64 %t5152, -8
  %t5154 = inttoptr i64 %t5153 to ptr
  %t5155 = load i64, ptr %t5154
  %t5156 = inttoptr i64 %t5155 to ptr
  %t5157 = call fastcc i64%t5156(i64 %t5152, i64 4, i64 %a0, i64 %a1, i64 %t5151, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5158 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5158)
  %t5159 = and i64 %t5158, -8
  %t5160 = inttoptr i64 %t5159 to ptr
  %t5161 = load i64, ptr %t5160
  %t5162 = inttoptr i64 %t5161 to ptr
  %t5163 = call fastcc i64%t5162(i64 %t5158, i64 4, i64 %a0, i64 %a1, i64 %t5157, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5164 = call i64 @rt_cdr(i64 %t5163)
  %t5165 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5165)
  %t5166 = and i64 %t5165, -8
  %t5167 = inttoptr i64 %t5166 to ptr
  %t5168 = load i64, ptr %t5167
  %t5169 = inttoptr i64 %t5168 to ptr
  %t5170 = call fastcc i64%t5169(i64 %t5165, i64 1, i64 %t5164, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5171 = icmp ne i64 %t5170, 1
  br i1 %t5171, label %then1806, label %else1807
then1806:
  ret i64 %t5163
else1807:
  %t5172 = load i64, ptr @.sym.slot.285
  %t5173 = icmp eq i64 %t5172, 0
  br i1 %t5173, label %intern1808, label %interned1809
intern1808:
  %t5174 = call i64 @rt_intern(ptr @.str.sym.284)
  store i64 %t5174, ptr @.sym.slot.285
  br label %interned1809
interned1809:
  %t5175 = phi i64 [ %t5172, %else1807 ], [ %t5174, %intern1808 ]
  %t5176 = call i64 @rt_car(i64 %t5163)
  %t5177 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5177)
  %t5178 = and i64 %t5177, -8
  %t5179 = inttoptr i64 %t5178 to ptr
  %t5180 = load i64, ptr %t5179
  %t5181 = inttoptr i64 %t5180 to ptr
  %t5182 = call fastcc i64%t5181(i64 %t5177, i64 2, i64 %t5175, i64 %t5176, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5183 = call i64 @rt_cdr(i64 %t5163)
  %t5184 = call i64 @rt_cons(i64 %t5182, i64 %t5183)
  ret i64 %t5184
else1802:
  %t5185 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5185)
  %t5186 = and i64 %t5185, -8
  %t5187 = inttoptr i64 %t5186 to ptr
  %t5188 = load i64, ptr %t5187
  %t5189 = inttoptr i64 %t5188 to ptr
  %t5190 = call fastcc i64%t5189(i64 %t5185, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5191 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5191)
  %t5192 = and i64 %t5191, -8
  %t5193 = inttoptr i64 %t5192 to ptr
  %t5194 = load i64, ptr %t5193
  %t5195 = inttoptr i64 %t5194 to ptr
  %t5196 = call fastcc i64%t5195(i64 %t5191, i64 4, i64 %a0, i64 %a1, i64 %t5190, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5197 = call i64 @rt_cdr(i64 %t5196)
  %t5198 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5198)
  %t5199 = and i64 %t5198, -8
  %t5200 = inttoptr i64 %t5199 to ptr
  %t5201 = load i64, ptr %t5200
  %t5202 = inttoptr i64 %t5201 to ptr
  %t5203 = call fastcc i64%t5202(i64 %t5198, i64 1, i64 %t5197, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5204 = icmp ne i64 %t5203, 1
  br i1 %t5204, label %then1810, label %else1811
then1810:
  ret i64 %t5196
else1811:
  %t5205 = load i64, ptr @.sym.slot.287
  %t5206 = icmp eq i64 %t5205, 0
  br i1 %t5206, label %intern1812, label %interned1813
intern1812:
  %t5207 = call i64 @rt_intern(ptr @.str.sym.286)
  store i64 %t5207, ptr @.sym.slot.287
  br label %interned1813
interned1813:
  %t5208 = phi i64 [ %t5205, %else1811 ], [ %t5207, %intern1812 ]
  %t5209 = call i64 @rt_car(i64 %t5196)
  %t5210 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5210)
  %t5211 = and i64 %t5210, -8
  %t5212 = inttoptr i64 %t5211 to ptr
  %t5213 = load i64, ptr %t5212
  %t5214 = inttoptr i64 %t5213 to ptr
  %t5215 = call fastcc i64%t5214(i64 %t5210, i64 2, i64 %t5208, i64 %t5209, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5216 = call i64 @rt_cdr(i64 %t5196)
  %t5217 = call i64 @rt_cons(i64 %t5215, i64 %t5216)
  ret i64 %t5217
}

define fastcc i64 @"emit.internal:code:rd-dot?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5221 = icmp eq i64 %argc, 3
  br i1 %t5221, label %argok1815, label %arityerr1814
arityerr1814:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.289)
  unreachable
argok1815:
  %t5222 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t5223 = call i64 @rt_char_to_integer(i64 %t5222)
  %t5224 = or i64 %t5223, 368
  %t5225 = and i64 %t5224, 7
  %t5226 = icmp eq i64 %t5225, 0
  br i1 %t5226, label %fixfast1816, label %fixslow1817
fixfast1816:
  %t5227 = icmp eq i64 %t5223, 368
  %t5228 = select i1 %t5227, i64 257, i64 1
  br label %fixmerge1818
fixslow1817:
  %t5229 = call i64 @rt_num_eq(i64 %t5223, i64 368)
  br label %fixmerge1818
fixmerge1818:
  %t5230 = phi i64 [ %t5228, %fixfast1816 ], [ %t5229, %fixslow1817 ]
  %t5231 = icmp ne i64 %t5230, 1
  br i1 %t5231, label %then1819, label %else1820
then1819:
  %t5232 = or i64 %a2, 8
  %t5233 = and i64 %t5232, 7
  %t5234 = icmp eq i64 %t5233, 0
  br i1 %t5234, label %fixfast1821, label %fixslow1822
fixfast1821:
  %t5235 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5236 = extractvalue {i64, i1} %t5235, 0
  %t5237 = extractvalue {i64, i1} %t5235, 1
  br i1 %t5237, label %fixslow1822, label %fixmerge1823
fixslow1822:
  %t5238 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1823
fixmerge1823:
  %t5239 = phi i64 [ %t5236, %fixfast1821 ], [ %t5238, %fixslow1822 ]
  %t5240 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t5240)
  %t5241 = and i64 %t5240, -8
  %t5242 = inttoptr i64 %t5241 to ptr
  %t5243 = load i64, ptr %t5242
  %t5244 = inttoptr i64 %t5243 to ptr
  %t5245 = call fastcc i64%t5244(i64 %t5240, i64 3, i64 %a0, i64 %a1, i64 %t5239, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5246 = or i64 %a2, 8
  %t5247 = and i64 %t5246, 7
  %t5248 = icmp eq i64 %t5247, 0
  br i1 %t5248, label %fixfast1824, label %fixslow1825
fixfast1824:
  %t5249 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5250 = extractvalue {i64, i1} %t5249, 0
  %t5251 = extractvalue {i64, i1} %t5249, 1
  br i1 %t5251, label %fixslow1825, label %fixmerge1826
fixslow1825:
  %t5252 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1826
fixmerge1826:
  %t5253 = phi i64 [ %t5250, %fixfast1824 ], [ %t5252, %fixslow1825 ]
  %t5254 = or i64 %t5245, %t5253
  %t5255 = and i64 %t5254, 7
  %t5256 = icmp eq i64 %t5255, 0
  br i1 %t5256, label %fixfast1827, label %fixslow1828
fixfast1827:
  %t5257 = icmp eq i64 %t5245, %t5253
  %t5258 = select i1 %t5257, i64 257, i64 1
  br label %fixmerge1829
fixslow1828:
  %t5259 = call i64 @rt_num_eq(i64 %t5245, i64 %t5253)
  br label %fixmerge1829
fixmerge1829:
  %t5260 = phi i64 [ %t5258, %fixfast1827 ], [ %t5259, %fixslow1828 ]
  ret i64 %t5260
else1820:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-append-reverse"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5264 = icmp eq i64 %argc, 2
  br i1 %t5264, label %argok1831, label %arityerr1830
arityerr1830:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.291)
  unreachable
argok1831:
  %t5265 = call i64 @rt_null_p(i64 %a0)
  %t5266 = icmp ne i64 %t5265, 1
  br i1 %t5266, label %then1832, label %else1833
then1832:
  ret i64 %a1
else1833:
  %t5267 = call i64 @rt_cdr(i64 %a0)
  %t5268 = call i64 @rt_car(i64 %a0)
  %t5269 = call i64 @rt_cons(i64 %t5268, i64 %a1)
  %t5270 = load i64, ptr @"emit.internal:rd-append-reverse"
  call void @rt_check_callable(i64 %t5270)
  %t5271 = and i64 %t5270, -8
  %t5272 = inttoptr i64 %t5271 to ptr
  %t5273 = load i64, ptr %t5272
  %t5274 = inttoptr i64 %t5273 to ptr
  %t5275 = musttail call fastcc i64 %t5274(i64 %t5270, i64 2, i64 %t5267, i64 %t5269, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5275
}

define fastcc i64 @"emit.internal:code:rd-datum-comment?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5279 = icmp eq i64 %argc, 3
  br i1 %t5279, label %argok1835, label %arityerr1834
arityerr1834:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.293)
  unreachable
argok1835:
  %t5280 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t5281 = call i64 @rt_char_to_integer(i64 %t5280)
  %t5282 = or i64 %t5281, 280
  %t5283 = and i64 %t5282, 7
  %t5284 = icmp eq i64 %t5283, 0
  br i1 %t5284, label %fixfast1836, label %fixslow1837
fixfast1836:
  %t5285 = icmp eq i64 %t5281, 280
  %t5286 = select i1 %t5285, i64 257, i64 1
  br label %fixmerge1838
fixslow1837:
  %t5287 = call i64 @rt_num_eq(i64 %t5281, i64 280)
  br label %fixmerge1838
fixmerge1838:
  %t5288 = phi i64 [ %t5286, %fixfast1836 ], [ %t5287, %fixslow1837 ]
  %t5289 = icmp ne i64 %t5288, 1
  br i1 %t5289, label %then1839, label %else1840
then1839:
  %t5290 = or i64 %a2, 8
  %t5291 = and i64 %t5290, 7
  %t5292 = icmp eq i64 %t5291, 0
  br i1 %t5292, label %fixfast1841, label %fixslow1842
fixfast1841:
  %t5293 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5294 = extractvalue {i64, i1} %t5293, 0
  %t5295 = extractvalue {i64, i1} %t5293, 1
  br i1 %t5295, label %fixslow1842, label %fixmerge1843
fixslow1842:
  %t5296 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1843
fixmerge1843:
  %t5297 = phi i64 [ %t5294, %fixfast1841 ], [ %t5296, %fixslow1842 ]
  %t5298 = or i64 %t5297, %a1
  %t5299 = and i64 %t5298, 7
  %t5300 = icmp eq i64 %t5299, 0
  br i1 %t5300, label %fixfast1844, label %fixslow1845
fixfast1844:
  %t5301 = icmp slt i64 %t5297, %a1
  %t5302 = select i1 %t5301, i64 257, i64 1
  br label %fixmerge1846
fixslow1845:
  %t5303 = call i64 @rt_lt(i64 %t5297, i64 %a1)
  br label %fixmerge1846
fixmerge1846:
  %t5304 = phi i64 [ %t5302, %fixfast1844 ], [ %t5303, %fixslow1845 ]
  %t5305 = icmp ne i64 %t5304, 1
  br i1 %t5305, label %then1847, label %else1848
then1847:
  %t5306 = or i64 %a2, 8
  %t5307 = and i64 %t5306, 7
  %t5308 = icmp eq i64 %t5307, 0
  br i1 %t5308, label %fixfast1849, label %fixslow1850
fixfast1849:
  %t5309 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5310 = extractvalue {i64, i1} %t5309, 0
  %t5311 = extractvalue {i64, i1} %t5309, 1
  br i1 %t5311, label %fixslow1850, label %fixmerge1851
fixslow1850:
  %t5312 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1851
fixmerge1851:
  %t5313 = phi i64 [ %t5310, %fixfast1849 ], [ %t5312, %fixslow1850 ]
  %t5314 = call i64 @rt_string_ref(i64 %a0, i64 %t5313)
  %t5315 = call i64 @rt_char_to_integer(i64 %t5314)
  %t5316 = or i64 %t5315, 472
  %t5317 = and i64 %t5316, 7
  %t5318 = icmp eq i64 %t5317, 0
  br i1 %t5318, label %fixfast1852, label %fixslow1853
fixfast1852:
  %t5319 = icmp eq i64 %t5315, 472
  %t5320 = select i1 %t5319, i64 257, i64 1
  br label %fixmerge1854
fixslow1853:
  %t5321 = call i64 @rt_num_eq(i64 %t5315, i64 472)
  br label %fixmerge1854
fixmerge1854:
  %t5322 = phi i64 [ %t5320, %fixfast1852 ], [ %t5321, %fixslow1853 ]
  ret i64 %t5322
else1848:
  ret i64 1
else1840:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5326 = icmp eq i64 %argc, 6
  br i1 %t5326, label %argok1856, label %arityerr1855
arityerr1855:
  call void @rt_arity_error(i64 6, i64 %argc, ptr @.proc.295)
  unreachable
argok1856:
  %t5327 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5327)
  %t5328 = and i64 %t5327, -8
  %t5329 = inttoptr i64 %t5328 to ptr
  %t5330 = load i64, ptr %t5329
  %t5331 = inttoptr i64 %t5330 to ptr
  %t5332 = call fastcc i64%t5331(i64 %t5327, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a4, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5333 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5333)
  %t5334 = and i64 %t5333, -8
  %t5335 = inttoptr i64 %t5334 to ptr
  %t5336 = load i64, ptr %t5335
  %t5337 = inttoptr i64 %t5336 to ptr
  %t5338 = call fastcc i64%t5337(i64 %t5333, i64 1, i64 %t5332, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5339 = icmp ne i64 %t5338, 1
  br i1 %t5339, label %then1857, label %else1858
then1857:
  %t5340 = load i64, ptr @.sym.slot.297
  %t5341 = icmp eq i64 %t5340, 0
  br i1 %t5341, label %intern1859, label %interned1860
intern1859:
  %t5342 = call i64 @rt_intern(ptr @.str.sym.296)
  store i64 %t5342, ptr @.sym.slot.297
  br label %interned1860
interned1860:
  %t5343 = phi i64 [ %t5340, %then1857 ], [ %t5342, %intern1859 ]
  %t5344 = call i64 @rt_cons(i64 %t5343, i64 %t5332)
  ret i64 %t5344
else1858:
  %t5345 = or i64 %t5332, %a1
  %t5346 = and i64 %t5345, 7
  %t5347 = icmp eq i64 %t5346, 0
  br i1 %t5347, label %fixfast1861, label %fixslow1862
fixfast1861:
  %t5348 = icmp slt i64 %t5332, %a1
  %t5349 = select i1 %t5348, i64 257, i64 1
  br label %fixmerge1863
fixslow1862:
  %t5350 = call i64 @rt_lt(i64 %t5332, i64 %a1)
  br label %fixmerge1863
fixmerge1863:
  %t5351 = phi i64 [ %t5349, %fixfast1861 ], [ %t5350, %fixslow1862 ]
  %t5352 = icmp ne i64 %t5351, 1
  br i1 %t5352, label %then1864, label %else1865
then1864:
  %t5353 = call i64 @rt_string_ref(i64 %a0, i64 %t5332)
  %t5354 = call i64 @rt_char_to_integer(i64 %t5353)
  %t5355 = or i64 %t5354, 328
  %t5356 = and i64 %t5355, 7
  %t5357 = icmp eq i64 %t5356, 0
  br i1 %t5357, label %fixfast1866, label %fixslow1867
fixfast1866:
  %t5358 = icmp eq i64 %t5354, 328
  %t5359 = select i1 %t5358, i64 257, i64 1
  br label %fixmerge1868
fixslow1867:
  %t5360 = call i64 @rt_num_eq(i64 %t5354, i64 328)
  br label %fixmerge1868
fixmerge1868:
  %t5361 = phi i64 [ %t5359, %fixfast1866 ], [ %t5360, %fixslow1867 ]
  %t5362 = icmp ne i64 %t5361, 1
  br i1 %t5362, label %then1869, label %else1870
then1869:
  br label %merge1871
else1870:
  %t5363 = or i64 %t5354, 744
  %t5364 = and i64 %t5363, 7
  %t5365 = icmp eq i64 %t5364, 0
  br i1 %t5365, label %fixfast1872, label %fixslow1873
fixfast1872:
  %t5366 = icmp eq i64 %t5354, 744
  %t5367 = select i1 %t5366, i64 257, i64 1
  br label %fixmerge1874
fixslow1873:
  %t5368 = call i64 @rt_num_eq(i64 %t5354, i64 744)
  br label %fixmerge1874
fixmerge1874:
  %t5369 = phi i64 [ %t5367, %fixfast1872 ], [ %t5368, %fixslow1873 ]
  br label %merge1871
merge1871:
  %t5370 = phi i64 [ %t5361, %then1869 ], [ %t5369, %fixmerge1874 ]
  %t5371 = icmp ne i64 %t5370, 1
  br i1 %t5371, label %then1875, label %else1876
then1875:
  %t5372 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t5372)
  %t5373 = and i64 %t5372, -8
  %t5374 = inttoptr i64 %t5373 to ptr
  %t5375 = load i64, ptr %t5374
  %t5376 = inttoptr i64 %t5375 to ptr
  %t5377 = call fastcc i64%t5376(i64 %t5372, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5378 = or i64 %t5332, 8
  %t5379 = and i64 %t5378, 7
  %t5380 = icmp eq i64 %t5379, 0
  br i1 %t5380, label %fixfast1877, label %fixslow1878
fixfast1877:
  %t5381 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5332, i64 8)
  %t5382 = extractvalue {i64, i1} %t5381, 0
  %t5383 = extractvalue {i64, i1} %t5381, 1
  br i1 %t5383, label %fixslow1878, label %fixmerge1879
fixslow1878:
  %t5384 = call i64 @rt_add(i64 %t5332, i64 8)
  br label %fixmerge1879
fixmerge1879:
  %t5385 = phi i64 [ %t5382, %fixfast1877 ], [ %t5384, %fixslow1878 ]
  %t5386 = call i64 @rt_cons(i64 %t5377, i64 %t5385)
  ret i64 %t5386
else1876:
  %t5387 = load i64, ptr @"emit.internal:rd-datum-comment?"
  call void @rt_check_callable(i64 %t5387)
  %t5388 = and i64 %t5387, -8
  %t5389 = inttoptr i64 %t5388 to ptr
  %t5390 = load i64, ptr %t5389
  %t5391 = inttoptr i64 %t5390 to ptr
  %t5392 = call fastcc i64%t5391(i64 %t5387, i64 3, i64 %a0, i64 %a1, i64 %t5332, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5393 = icmp ne i64 %t5392, 1
  br i1 %t5393, label %then1880, label %else1881
then1880:
  %t5394 = load i64, ptr @"emit.internal:rd-state-child"
  call void @rt_check_callable(i64 %t5394)
  %t5395 = and i64 %t5394, -8
  %t5396 = inttoptr i64 %t5395 to ptr
  %t5397 = load i64, ptr %t5396
  %t5398 = inttoptr i64 %t5397 to ptr
  %t5399 = call fastcc i64%t5398(i64 %t5394, i64 1, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5400 = or i64 %t5332, 16
  %t5401 = and i64 %t5400, 7
  %t5402 = icmp eq i64 %t5401, 0
  br i1 %t5402, label %fixfast1882, label %fixslow1883
fixfast1882:
  %t5403 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5332, i64 16)
  %t5404 = extractvalue {i64, i1} %t5403, 0
  %t5405 = extractvalue {i64, i1} %t5403, 1
  br i1 %t5405, label %fixslow1883, label %fixmerge1884
fixslow1883:
  %t5406 = call i64 @rt_add(i64 %t5332, i64 16)
  br label %fixmerge1884
fixmerge1884:
  %t5407 = phi i64 [ %t5404, %fixfast1882 ], [ %t5406, %fixslow1883 ]
  %t5408 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5408)
  %t5409 = and i64 %t5408, -8
  %t5410 = inttoptr i64 %t5409 to ptr
  %t5411 = load i64, ptr %t5410
  %t5412 = inttoptr i64 %t5411 to ptr
  %t5413 = call fastcc i64%t5412(i64 %t5408, i64 4, i64 %a0, i64 %a1, i64 %t5407, i64 %t5399, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5414 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5414)
  %t5415 = and i64 %t5414, -8
  %t5416 = inttoptr i64 %t5415 to ptr
  %t5417 = load i64, ptr %t5416
  %t5418 = inttoptr i64 %t5417 to ptr
  %t5419 = call fastcc i64%t5418(i64 %t5414, i64 4, i64 %a0, i64 %a1, i64 %t5413, i64 %t5399, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5420 = load i64, ptr @"emit.internal:rd-finish"
  call void @rt_check_callable(i64 %t5420)
  %t5421 = and i64 %t5420, -8
  %t5422 = inttoptr i64 %t5421 to ptr
  %t5423 = load i64, ptr %t5422
  %t5424 = inttoptr i64 %t5423 to ptr
  %t5425 = call fastcc i64%t5424(i64 %t5420, i64 2, i64 %t5399, i64 %t5419, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5426 = call i64 @rt_cdr(i64 %t5425)
  %t5427 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5427)
  %t5428 = and i64 %t5427, -8
  %t5429 = inttoptr i64 %t5428 to ptr
  %t5430 = load i64, ptr %t5429
  %t5431 = inttoptr i64 %t5430 to ptr
  %t5432 = call fastcc i64%t5431(i64 %t5427, i64 1, i64 %t5426, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5433 = icmp ne i64 %t5432, 1
  br i1 %t5433, label %then1885, label %else1886
then1885:
  ret i64 %t5425
else1886:
  %t5434 = call i64 @rt_cdr(i64 %t5425)
  %t5435 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t5435)
  %t5436 = and i64 %t5435, -8
  %t5437 = inttoptr i64 %t5436 to ptr
  %t5438 = load i64, ptr %t5437
  %t5439 = inttoptr i64 %t5438 to ptr
  %t5440 = musttail call fastcc i64 %t5439(i64 %t5435, i64 6, i64 %a0, i64 %a1, i64 %t5434, i64 %a3, i64 %a4, i64 %a5, i64 0, i64 0, ptr null)
  ret i64 %t5440
else1881:
  %t5441 = load i64, ptr @"emit.internal:rd-dot?"
  call void @rt_check_callable(i64 %t5441)
  %t5442 = and i64 %t5441, -8
  %t5443 = inttoptr i64 %t5442 to ptr
  %t5444 = load i64, ptr %t5443
  %t5445 = inttoptr i64 %t5444 to ptr
  %t5446 = call fastcc i64%t5445(i64 %t5441, i64 3, i64 %a0, i64 %a1, i64 %t5332, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5447 = icmp ne i64 %t5446, 1
  br i1 %t5447, label %then1887, label %else1888
then1887:
  %t5448 = call i64 @rt_null_p(i64 %a3)
  %t5449 = icmp ne i64 %t5448, 1
  br i1 %t5449, label %then1889, label %else1890
then1889:
  %t5450 = load i64, ptr @.sym.slot.177
  %t5451 = icmp eq i64 %t5450, 0
  br i1 %t5451, label %intern1891, label %interned1892
intern1891:
  %t5452 = call i64 @rt_intern(ptr @.str.sym.176)
  store i64 %t5452, ptr @.sym.slot.177
  br label %interned1892
interned1892:
  %t5453 = phi i64 [ %t5450, %then1889 ], [ %t5452, %intern1891 ]
  %t5454 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5454)
  %t5455 = and i64 %t5454, -8
  %t5456 = inttoptr i64 %t5455 to ptr
  %t5457 = load i64, ptr %t5456
  %t5458 = inttoptr i64 %t5457 to ptr
  %t5459 = musttail call fastcc i64 %t5458(i64 %t5454, i64 2, i64 %t5453, i64 %t5332, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5459
else1890:
  %t5460 = or i64 %t5332, 8
  %t5461 = and i64 %t5460, 7
  %t5462 = icmp eq i64 %t5461, 0
  br i1 %t5462, label %fixfast1893, label %fixslow1894
fixfast1893:
  %t5463 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5332, i64 8)
  %t5464 = extractvalue {i64, i1} %t5463, 0
  %t5465 = extractvalue {i64, i1} %t5463, 1
  br i1 %t5465, label %fixslow1894, label %fixmerge1895
fixslow1894:
  %t5466 = call i64 @rt_add(i64 %t5332, i64 8)
  br label %fixmerge1895
fixmerge1895:
  %t5467 = phi i64 [ %t5464, %fixfast1893 ], [ %t5466, %fixslow1894 ]
  %t5468 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5468)
  %t5469 = and i64 %t5468, -8
  %t5470 = inttoptr i64 %t5469 to ptr
  %t5471 = load i64, ptr %t5470
  %t5472 = inttoptr i64 %t5471 to ptr
  %t5473 = call fastcc i64%t5472(i64 %t5468, i64 4, i64 %a0, i64 %a1, i64 %t5467, i64 %a4, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5474 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5474)
  %t5475 = and i64 %t5474, -8
  %t5476 = inttoptr i64 %t5475 to ptr
  %t5477 = load i64, ptr %t5476
  %t5478 = inttoptr i64 %t5477 to ptr
  %t5479 = call fastcc i64%t5478(i64 %t5474, i64 4, i64 %a0, i64 %a1, i64 %t5473, i64 %a4, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5480 = call i64 @rt_cdr(i64 %t5479)
  %t5481 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5481)
  %t5482 = and i64 %t5481, -8
  %t5483 = inttoptr i64 %t5482 to ptr
  %t5484 = load i64, ptr %t5483
  %t5485 = inttoptr i64 %t5484 to ptr
  %t5486 = call fastcc i64%t5485(i64 %t5481, i64 1, i64 %t5480, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5487 = icmp ne i64 %t5486, 1
  br i1 %t5487, label %then1896, label %else1897
then1896:
  ret i64 %t5479
else1897:
  %t5488 = call i64 @rt_cdr(i64 %t5479)
  %t5489 = call i64 @rt_car(i64 %t5479)
  %t5490 = load i64, ptr @"emit.internal:rd-append-reverse"
  call void @rt_check_callable(i64 %t5490)
  %t5491 = and i64 %t5490, -8
  %t5492 = inttoptr i64 %t5491 to ptr
  %t5493 = load i64, ptr %t5492
  %t5494 = inttoptr i64 %t5493 to ptr
  %t5495 = call fastcc i64%t5494(i64 %t5490, i64 2, i64 %a3, i64 %t5489, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5496 = load i64, ptr @"emit.internal:rd-list-close"
  call void @rt_check_callable(i64 %t5496)
  %t5497 = and i64 %t5496, -8
  %t5498 = inttoptr i64 %t5497 to ptr
  %t5499 = load i64, ptr %t5498
  %t5500 = inttoptr i64 %t5499 to ptr
  %t5501 = musttail call fastcc i64 %t5500(i64 %t5496, i64 6, i64 %a0, i64 %a1, i64 %t5488, i64 %a4, i64 %a5, i64 %t5495, i64 0, i64 0, ptr null)
  ret i64 %t5501
else1888:
  %t5502 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5502)
  %t5503 = and i64 %t5502, -8
  %t5504 = inttoptr i64 %t5503 to ptr
  %t5505 = load i64, ptr %t5504
  %t5506 = inttoptr i64 %t5505 to ptr
  %t5507 = call fastcc i64%t5506(i64 %t5502, i64 4, i64 %a0, i64 %a1, i64 %t5332, i64 %a4, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5508 = call i64 @rt_cdr(i64 %t5507)
  %t5509 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5509)
  %t5510 = and i64 %t5509, -8
  %t5511 = inttoptr i64 %t5510 to ptr
  %t5512 = load i64, ptr %t5511
  %t5513 = inttoptr i64 %t5512 to ptr
  %t5514 = call fastcc i64%t5513(i64 %t5509, i64 1, i64 %t5508, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5515 = icmp ne i64 %t5514, 1
  br i1 %t5515, label %then1898, label %else1899
then1898:
  ret i64 %t5507
else1899:
  %t5516 = call i64 @rt_cdr(i64 %t5507)
  %t5517 = call i64 @rt_car(i64 %t5507)
  %t5518 = call i64 @rt_cons(i64 %t5517, i64 %a3)
  %t5519 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t5519)
  %t5520 = and i64 %t5519, -8
  %t5521 = inttoptr i64 %t5520 to ptr
  %t5522 = load i64, ptr %t5521
  %t5523 = inttoptr i64 %t5522 to ptr
  %t5524 = musttail call fastcc i64 %t5523(i64 %t5519, i64 6, i64 %a0, i64 %a1, i64 %t5516, i64 %t5518, i64 %a4, i64 %a5, i64 0, i64 0, ptr null)
  ret i64 %t5524
else1865:
  %t5525 = load i64, ptr @.sym.slot.299
  %t5526 = icmp eq i64 %t5525, 0
  br i1 %t5526, label %intern1900, label %interned1901
intern1900:
  %t5527 = call i64 @rt_intern(ptr @.str.sym.298)
  store i64 %t5527, ptr @.sym.slot.299
  br label %interned1901
interned1901:
  %t5528 = phi i64 [ %t5525, %else1865 ], [ %t5527, %intern1900 ]
  %t5529 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5529)
  %t5530 = and i64 %t5529, -8
  %t5531 = inttoptr i64 %t5530 to ptr
  %t5532 = load i64, ptr %t5531
  %t5533 = inttoptr i64 %t5532 to ptr
  %t5534 = musttail call fastcc i64 %t5533(i64 %t5529, i64 2, i64 %t5528, i64 %a5, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5534
}

define fastcc i64 @"emit.internal:code:rd-list-close"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5538 = icmp eq i64 %argc, 6
  br i1 %t5538, label %argok1903, label %arityerr1902
arityerr1902:
  call void @rt_arity_error(i64 6, i64 %argc, ptr @.proc.301)
  unreachable
argok1903:
  %t5539 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5539)
  %t5540 = and i64 %t5539, -8
  %t5541 = inttoptr i64 %t5540 to ptr
  %t5542 = load i64, ptr %t5541
  %t5543 = inttoptr i64 %t5542 to ptr
  %t5544 = call fastcc i64%t5543(i64 %t5539, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5545 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5545)
  %t5546 = and i64 %t5545, -8
  %t5547 = inttoptr i64 %t5546 to ptr
  %t5548 = load i64, ptr %t5547
  %t5549 = inttoptr i64 %t5548 to ptr
  %t5550 = call fastcc i64%t5549(i64 %t5545, i64 1, i64 %t5544, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5551 = icmp ne i64 %t5550, 1
  br i1 %t5551, label %then1904, label %else1905
then1904:
  %t5552 = load i64, ptr @.sym.slot.297
  %t5553 = icmp eq i64 %t5552, 0
  br i1 %t5553, label %intern1906, label %interned1907
intern1906:
  %t5554 = call i64 @rt_intern(ptr @.str.sym.296)
  store i64 %t5554, ptr @.sym.slot.297
  br label %interned1907
interned1907:
  %t5555 = phi i64 [ %t5552, %then1904 ], [ %t5554, %intern1906 ]
  %t5556 = call i64 @rt_cons(i64 %t5555, i64 %t5544)
  ret i64 %t5556
else1905:
  %t5557 = or i64 %a1, %t5544
  %t5558 = and i64 %t5557, 7
  %t5559 = icmp eq i64 %t5558, 0
  br i1 %t5559, label %fixfast1908, label %fixslow1909
fixfast1908:
  %t5560 = icmp slt i64 %a1, %t5544
  %t5561 = select i1 %t5560, i64 257, i64 1
  br label %fixmerge1910
fixslow1909:
  %t5562 = call i64 @rt_lt(i64 %a1, i64 %t5544)
  br label %fixmerge1910
fixmerge1910:
  %t5563 = phi i64 [ %t5561, %fixfast1908 ], [ %t5562, %fixslow1909 ]
  %t5564 = icmp ne i64 %t5563, 1
  br i1 %t5564, label %then1911, label %else1912
then1911:
  br label %merge1913
else1912:
  %t5565 = or i64 %a1, %t5544
  %t5566 = and i64 %t5565, 7
  %t5567 = icmp eq i64 %t5566, 0
  br i1 %t5567, label %fixfast1914, label %fixslow1915
fixfast1914:
  %t5568 = icmp eq i64 %a1, %t5544
  %t5569 = select i1 %t5568, i64 257, i64 1
  br label %fixmerge1916
fixslow1915:
  %t5570 = call i64 @rt_num_eq(i64 %a1, i64 %t5544)
  br label %fixmerge1916
fixmerge1916:
  %t5571 = phi i64 [ %t5569, %fixfast1914 ], [ %t5570, %fixslow1915 ]
  br label %merge1913
merge1913:
  %t5572 = phi i64 [ 257, %then1911 ], [ %t5571, %fixmerge1916 ]
  %t5573 = icmp ne i64 %t5572, 1
  br i1 %t5573, label %then1917, label %else1918
then1917:
  %t5574 = load i64, ptr @.sym.slot.299
  %t5575 = icmp eq i64 %t5574, 0
  br i1 %t5575, label %intern1919, label %interned1920
intern1919:
  %t5576 = call i64 @rt_intern(ptr @.str.sym.298)
  store i64 %t5576, ptr @.sym.slot.299
  br label %interned1920
interned1920:
  %t5577 = phi i64 [ %t5574, %then1917 ], [ %t5576, %intern1919 ]
  %t5578 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5578)
  %t5579 = and i64 %t5578, -8
  %t5580 = inttoptr i64 %t5579 to ptr
  %t5581 = load i64, ptr %t5580
  %t5582 = inttoptr i64 %t5581 to ptr
  %t5583 = musttail call fastcc i64 %t5582(i64 %t5578, i64 2, i64 %t5577, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5583
else1918:
  %t5584 = call i64 @rt_string_ref(i64 %a0, i64 %t5544)
  %t5585 = call i64 @rt_char_to_integer(i64 %t5584)
  %t5586 = or i64 %t5585, 328
  %t5587 = and i64 %t5586, 7
  %t5588 = icmp eq i64 %t5587, 0
  br i1 %t5588, label %fixfast1921, label %fixslow1922
fixfast1921:
  %t5589 = icmp eq i64 %t5585, 328
  %t5590 = select i1 %t5589, i64 257, i64 1
  br label %fixmerge1923
fixslow1922:
  %t5591 = call i64 @rt_num_eq(i64 %t5585, i64 328)
  br label %fixmerge1923
fixmerge1923:
  %t5592 = phi i64 [ %t5590, %fixfast1921 ], [ %t5591, %fixslow1922 ]
  %t5593 = icmp ne i64 %t5592, 1
  br i1 %t5593, label %then1924, label %else1925
then1924:
  br label %merge1926
else1925:
  %t5594 = or i64 %t5585, 744
  %t5595 = and i64 %t5594, 7
  %t5596 = icmp eq i64 %t5595, 0
  br i1 %t5596, label %fixfast1927, label %fixslow1928
fixfast1927:
  %t5597 = icmp eq i64 %t5585, 744
  %t5598 = select i1 %t5597, i64 257, i64 1
  br label %fixmerge1929
fixslow1928:
  %t5599 = call i64 @rt_num_eq(i64 %t5585, i64 744)
  br label %fixmerge1929
fixmerge1929:
  %t5600 = phi i64 [ %t5598, %fixfast1927 ], [ %t5599, %fixslow1928 ]
  br label %merge1926
merge1926:
  %t5601 = phi i64 [ %t5592, %then1924 ], [ %t5600, %fixmerge1929 ]
  %t5602 = icmp ne i64 %t5601, 1
  br i1 %t5602, label %then1930, label %else1931
then1930:
  %t5603 = or i64 %t5544, 8
  %t5604 = and i64 %t5603, 7
  %t5605 = icmp eq i64 %t5604, 0
  br i1 %t5605, label %fixfast1932, label %fixslow1933
fixfast1932:
  %t5606 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5544, i64 8)
  %t5607 = extractvalue {i64, i1} %t5606, 0
  %t5608 = extractvalue {i64, i1} %t5606, 1
  br i1 %t5608, label %fixslow1933, label %fixmerge1934
fixslow1933:
  %t5609 = call i64 @rt_add(i64 %t5544, i64 8)
  br label %fixmerge1934
fixmerge1934:
  %t5610 = phi i64 [ %t5607, %fixfast1932 ], [ %t5609, %fixslow1933 ]
  %t5611 = call i64 @rt_cons(i64 %a5, i64 %t5610)
  ret i64 %t5611
else1931:
  %t5612 = load i64, ptr @"emit.internal:rd-datum-comment?"
  call void @rt_check_callable(i64 %t5612)
  %t5613 = and i64 %t5612, -8
  %t5614 = inttoptr i64 %t5613 to ptr
  %t5615 = load i64, ptr %t5614
  %t5616 = inttoptr i64 %t5615 to ptr
  %t5617 = call fastcc i64%t5616(i64 %t5612, i64 3, i64 %a0, i64 %a1, i64 %t5544, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5618 = icmp ne i64 %t5617, 1
  br i1 %t5618, label %then1935, label %else1936
then1935:
  %t5619 = load i64, ptr @"emit.internal:rd-state-child"
  call void @rt_check_callable(i64 %t5619)
  %t5620 = and i64 %t5619, -8
  %t5621 = inttoptr i64 %t5620 to ptr
  %t5622 = load i64, ptr %t5621
  %t5623 = inttoptr i64 %t5622 to ptr
  %t5624 = call fastcc i64%t5623(i64 %t5619, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5625 = or i64 %t5544, 16
  %t5626 = and i64 %t5625, 7
  %t5627 = icmp eq i64 %t5626, 0
  br i1 %t5627, label %fixfast1937, label %fixslow1938
fixfast1937:
  %t5628 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5544, i64 16)
  %t5629 = extractvalue {i64, i1} %t5628, 0
  %t5630 = extractvalue {i64, i1} %t5628, 1
  br i1 %t5630, label %fixslow1938, label %fixmerge1939
fixslow1938:
  %t5631 = call i64 @rt_add(i64 %t5544, i64 16)
  br label %fixmerge1939
fixmerge1939:
  %t5632 = phi i64 [ %t5629, %fixfast1937 ], [ %t5631, %fixslow1938 ]
  %t5633 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5633)
  %t5634 = and i64 %t5633, -8
  %t5635 = inttoptr i64 %t5634 to ptr
  %t5636 = load i64, ptr %t5635
  %t5637 = inttoptr i64 %t5636 to ptr
  %t5638 = call fastcc i64%t5637(i64 %t5633, i64 4, i64 %a0, i64 %a1, i64 %t5632, i64 %t5624, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5639 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5639)
  %t5640 = and i64 %t5639, -8
  %t5641 = inttoptr i64 %t5640 to ptr
  %t5642 = load i64, ptr %t5641
  %t5643 = inttoptr i64 %t5642 to ptr
  %t5644 = call fastcc i64%t5643(i64 %t5639, i64 4, i64 %a0, i64 %a1, i64 %t5638, i64 %t5624, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5645 = load i64, ptr @"emit.internal:rd-finish"
  call void @rt_check_callable(i64 %t5645)
  %t5646 = and i64 %t5645, -8
  %t5647 = inttoptr i64 %t5646 to ptr
  %t5648 = load i64, ptr %t5647
  %t5649 = inttoptr i64 %t5648 to ptr
  %t5650 = call fastcc i64%t5649(i64 %t5645, i64 2, i64 %t5624, i64 %t5644, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5651 = call i64 @rt_cdr(i64 %t5650)
  %t5652 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5652)
  %t5653 = and i64 %t5652, -8
  %t5654 = inttoptr i64 %t5653 to ptr
  %t5655 = load i64, ptr %t5654
  %t5656 = inttoptr i64 %t5655 to ptr
  %t5657 = call fastcc i64%t5656(i64 %t5652, i64 1, i64 %t5651, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5658 = icmp ne i64 %t5657, 1
  br i1 %t5658, label %then1940, label %else1941
then1940:
  ret i64 %t5650
else1941:
  %t5659 = call i64 @rt_cdr(i64 %t5650)
  %t5660 = load i64, ptr @"emit.internal:rd-list-close"
  call void @rt_check_callable(i64 %t5660)
  %t5661 = and i64 %t5660, -8
  %t5662 = inttoptr i64 %t5661 to ptr
  %t5663 = load i64, ptr %t5662
  %t5664 = inttoptr i64 %t5663 to ptr
  %t5665 = musttail call fastcc i64 %t5664(i64 %t5660, i64 6, i64 %a0, i64 %a1, i64 %t5659, i64 %a3, i64 %a4, i64 %a5, i64 0, i64 0, ptr null)
  ret i64 %t5665
else1936:
  %t5666 = load i64, ptr @.sym.slot.177
  %t5667 = icmp eq i64 %t5666, 0
  br i1 %t5667, label %intern1942, label %interned1943
intern1942:
  %t5668 = call i64 @rt_intern(ptr @.str.sym.176)
  store i64 %t5668, ptr @.sym.slot.177
  br label %interned1943
interned1943:
  %t5669 = phi i64 [ %t5666, %else1936 ], [ %t5668, %intern1942 ]
  %t5670 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5670)
  %t5671 = and i64 %t5670, -8
  %t5672 = inttoptr i64 %t5671 to ptr
  %t5673 = load i64, ptr %t5672
  %t5674 = inttoptr i64 %t5673 to ptr
  %t5675 = musttail call fastcc i64 %t5674(i64 %t5670, i64 2, i64 %t5669, i64 %t5544, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5675
}

define fastcc i64 @"emit.internal:code:rd-datum"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5679 = icmp eq i64 %argc, 4
  br i1 %t5679, label %argok1945, label %arityerr1944
arityerr1944:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.303)
  unreachable
argok1945:
  %t5680 = or i64 0, %a2
  %t5681 = and i64 %t5680, 7
  %t5682 = icmp eq i64 %t5681, 0
  br i1 %t5682, label %fixfast1946, label %fixslow1947
fixfast1946:
  %t5683 = icmp slt i64 0, %a2
  %t5684 = select i1 %t5683, i64 257, i64 1
  br label %fixmerge1948
fixslow1947:
  %t5685 = call i64 @rt_lt(i64 0, i64 %a2)
  br label %fixmerge1948
fixmerge1948:
  %t5686 = phi i64 [ %t5684, %fixfast1946 ], [ %t5685, %fixslow1947 ]
  %t5687 = icmp ne i64 %t5686, 1
  br i1 %t5687, label %then1949, label %else1950
then1949:
  br label %merge1951
else1950:
  %t5688 = or i64 0, %a2
  %t5689 = and i64 %t5688, 7
  %t5690 = icmp eq i64 %t5689, 0
  br i1 %t5690, label %fixfast1952, label %fixslow1953
fixfast1952:
  %t5691 = icmp eq i64 0, %a2
  %t5692 = select i1 %t5691, i64 257, i64 1
  br label %fixmerge1954
fixslow1953:
  %t5693 = call i64 @rt_num_eq(i64 0, i64 %a2)
  br label %fixmerge1954
fixmerge1954:
  %t5694 = phi i64 [ %t5692, %fixfast1952 ], [ %t5693, %fixslow1953 ]
  br label %merge1951
merge1951:
  %t5695 = phi i64 [ 257, %then1949 ], [ %t5694, %fixmerge1954 ]
  %t5696 = icmp ne i64 %t5695, 1
  br i1 %t5696, label %then1955, label %else1956
then1955:
  %t5697 = or i64 %a2, %a1
  %t5698 = and i64 %t5697, 7
  %t5699 = icmp eq i64 %t5698, 0
  br i1 %t5699, label %fixfast1958, label %fixslow1959
fixfast1958:
  %t5700 = icmp slt i64 %a2, %a1
  %t5701 = select i1 %t5700, i64 257, i64 1
  br label %fixmerge1960
fixslow1959:
  %t5702 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1960
fixmerge1960:
  %t5703 = phi i64 [ %t5701, %fixfast1958 ], [ %t5702, %fixslow1959 ]
  br label %merge1957
else1956:
  br label %merge1957
merge1957:
  %t5704 = phi i64 [ %t5703, %fixmerge1960 ], [ 1, %else1956 ]
  %t5705 = icmp ne i64 %t5704, 1
  br i1 %t5705, label %then1961, label %else1962
then1961:
  %t5706 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t5707 = call i64 @rt_char_to_integer(i64 %t5706)
  %t5708 = or i64 %t5707, 320
  %t5709 = and i64 %t5708, 7
  %t5710 = icmp eq i64 %t5709, 0
  br i1 %t5710, label %fixfast1963, label %fixslow1964
fixfast1963:
  %t5711 = icmp eq i64 %t5707, 320
  %t5712 = select i1 %t5711, i64 257, i64 1
  br label %fixmerge1965
fixslow1964:
  %t5713 = call i64 @rt_num_eq(i64 %t5707, i64 320)
  br label %fixmerge1965
fixmerge1965:
  %t5714 = phi i64 [ %t5712, %fixfast1963 ], [ %t5713, %fixslow1964 ]
  %t5715 = icmp ne i64 %t5714, 1
  br i1 %t5715, label %then1966, label %else1967
then1966:
  %t5716 = or i64 %a2, 8
  %t5717 = and i64 %t5716, 7
  %t5718 = icmp eq i64 %t5717, 0
  br i1 %t5718, label %fixfast1968, label %fixslow1969
fixfast1968:
  %t5719 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5720 = extractvalue {i64, i1} %t5719, 0
  %t5721 = extractvalue {i64, i1} %t5719, 1
  br i1 %t5721, label %fixslow1969, label %fixmerge1970
fixslow1969:
  %t5722 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1970
fixmerge1970:
  %t5723 = phi i64 [ %t5720, %fixfast1968 ], [ %t5722, %fixslow1969 ]
  %t5724 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t5724)
  %t5725 = and i64 %t5724, -8
  %t5726 = inttoptr i64 %t5725 to ptr
  %t5727 = load i64, ptr %t5726
  %t5728 = inttoptr i64 %t5727 to ptr
  %t5729 = musttail call fastcc i64 %t5728(i64 %t5724, i64 6, i64 %a0, i64 %a1, i64 %t5723, i64 2, i64 %a3, i64 %a2, i64 0, i64 0, ptr null)
  ret i64 %t5729
else1967:
  %t5730 = or i64 %t5707, 728
  %t5731 = and i64 %t5730, 7
  %t5732 = icmp eq i64 %t5731, 0
  br i1 %t5732, label %fixfast1971, label %fixslow1972
fixfast1971:
  %t5733 = icmp eq i64 %t5707, 728
  %t5734 = select i1 %t5733, i64 257, i64 1
  br label %fixmerge1973
fixslow1972:
  %t5735 = call i64 @rt_num_eq(i64 %t5707, i64 728)
  br label %fixmerge1973
fixmerge1973:
  %t5736 = phi i64 [ %t5734, %fixfast1971 ], [ %t5735, %fixslow1972 ]
  %t5737 = icmp ne i64 %t5736, 1
  br i1 %t5737, label %then1974, label %else1975
then1974:
  %t5738 = or i64 %a2, 8
  %t5739 = and i64 %t5738, 7
  %t5740 = icmp eq i64 %t5739, 0
  br i1 %t5740, label %fixfast1976, label %fixslow1977
fixfast1976:
  %t5741 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5742 = extractvalue {i64, i1} %t5741, 0
  %t5743 = extractvalue {i64, i1} %t5741, 1
  br i1 %t5743, label %fixslow1977, label %fixmerge1978
fixslow1977:
  %t5744 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1978
fixmerge1978:
  %t5745 = phi i64 [ %t5742, %fixfast1976 ], [ %t5744, %fixslow1977 ]
  %t5746 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t5746)
  %t5747 = and i64 %t5746, -8
  %t5748 = inttoptr i64 %t5747 to ptr
  %t5749 = load i64, ptr %t5748
  %t5750 = inttoptr i64 %t5749 to ptr
  %t5751 = musttail call fastcc i64 %t5750(i64 %t5746, i64 6, i64 %a0, i64 %a1, i64 %t5745, i64 2, i64 %a3, i64 %a2, i64 0, i64 0, ptr null)
  ret i64 %t5751
else1975:
  %t5752 = or i64 %t5707, 312
  %t5753 = and i64 %t5752, 7
  %t5754 = icmp eq i64 %t5753, 0
  br i1 %t5754, label %fixfast1979, label %fixslow1980
fixfast1979:
  %t5755 = icmp eq i64 %t5707, 312
  %t5756 = select i1 %t5755, i64 257, i64 1
  br label %fixmerge1981
fixslow1980:
  %t5757 = call i64 @rt_num_eq(i64 %t5707, i64 312)
  br label %fixmerge1981
fixmerge1981:
  %t5758 = phi i64 [ %t5756, %fixfast1979 ], [ %t5757, %fixslow1980 ]
  %t5759 = icmp ne i64 %t5758, 1
  br i1 %t5759, label %then1982, label %else1983
then1982:
  %t5760 = or i64 %a2, 8
  %t5761 = and i64 %t5760, 7
  %t5762 = icmp eq i64 %t5761, 0
  br i1 %t5762, label %fixfast1984, label %fixslow1985
fixfast1984:
  %t5763 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5764 = extractvalue {i64, i1} %t5763, 0
  %t5765 = extractvalue {i64, i1} %t5763, 1
  br i1 %t5765, label %fixslow1985, label %fixmerge1986
fixslow1985:
  %t5766 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1986
fixmerge1986:
  %t5767 = phi i64 [ %t5764, %fixfast1984 ], [ %t5766, %fixslow1985 ]
  %t5768 = load i64, ptr @"emit.internal:rd-quote"
  call void @rt_check_callable(i64 %t5768)
  %t5769 = and i64 %t5768, -8
  %t5770 = inttoptr i64 %t5769 to ptr
  %t5771 = load i64, ptr %t5770
  %t5772 = inttoptr i64 %t5771 to ptr
  %t5773 = musttail call fastcc i64 %t5772(i64 %t5768, i64 4, i64 %a0, i64 %a1, i64 %t5767, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5773
else1983:
  %t5774 = or i64 %t5707, 768
  %t5775 = and i64 %t5774, 7
  %t5776 = icmp eq i64 %t5775, 0
  br i1 %t5776, label %fixfast1987, label %fixslow1988
fixfast1987:
  %t5777 = icmp eq i64 %t5707, 768
  %t5778 = select i1 %t5777, i64 257, i64 1
  br label %fixmerge1989
fixslow1988:
  %t5779 = call i64 @rt_num_eq(i64 %t5707, i64 768)
  br label %fixmerge1989
fixmerge1989:
  %t5780 = phi i64 [ %t5778, %fixfast1987 ], [ %t5779, %fixslow1988 ]
  %t5781 = icmp ne i64 %t5780, 1
  br i1 %t5781, label %then1990, label %else1991
then1990:
  %t5782 = or i64 %a2, 8
  %t5783 = and i64 %t5782, 7
  %t5784 = icmp eq i64 %t5783, 0
  br i1 %t5784, label %fixfast1992, label %fixslow1993
fixfast1992:
  %t5785 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5786 = extractvalue {i64, i1} %t5785, 0
  %t5787 = extractvalue {i64, i1} %t5785, 1
  br i1 %t5787, label %fixslow1993, label %fixmerge1994
fixslow1993:
  %t5788 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1994
fixmerge1994:
  %t5789 = phi i64 [ %t5786, %fixfast1992 ], [ %t5788, %fixslow1993 ]
  %t5790 = load i64, ptr @"emit.internal:rd-quasi"
  call void @rt_check_callable(i64 %t5790)
  %t5791 = and i64 %t5790, -8
  %t5792 = inttoptr i64 %t5791 to ptr
  %t5793 = load i64, ptr %t5792
  %t5794 = inttoptr i64 %t5793 to ptr
  %t5795 = musttail call fastcc i64 %t5794(i64 %t5790, i64 4, i64 %a0, i64 %a1, i64 %t5789, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5795
else1991:
  %t5796 = or i64 %t5707, 352
  %t5797 = and i64 %t5796, 7
  %t5798 = icmp eq i64 %t5797, 0
  br i1 %t5798, label %fixfast1995, label %fixslow1996
fixfast1995:
  %t5799 = icmp eq i64 %t5707, 352
  %t5800 = select i1 %t5799, i64 257, i64 1
  br label %fixmerge1997
fixslow1996:
  %t5801 = call i64 @rt_num_eq(i64 %t5707, i64 352)
  br label %fixmerge1997
fixmerge1997:
  %t5802 = phi i64 [ %t5800, %fixfast1995 ], [ %t5801, %fixslow1996 ]
  %t5803 = icmp ne i64 %t5802, 1
  br i1 %t5803, label %then1998, label %else1999
then1998:
  %t5804 = or i64 %a2, 8
  %t5805 = and i64 %t5804, 7
  %t5806 = icmp eq i64 %t5805, 0
  br i1 %t5806, label %fixfast2000, label %fixslow2001
fixfast2000:
  %t5807 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5808 = extractvalue {i64, i1} %t5807, 0
  %t5809 = extractvalue {i64, i1} %t5807, 1
  br i1 %t5809, label %fixslow2001, label %fixmerge2002
fixslow2001:
  %t5810 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2002
fixmerge2002:
  %t5811 = phi i64 [ %t5808, %fixfast2000 ], [ %t5810, %fixslow2001 ]
  %t5812 = load i64, ptr @"emit.internal:rd-unquote"
  call void @rt_check_callable(i64 %t5812)
  %t5813 = and i64 %t5812, -8
  %t5814 = inttoptr i64 %t5813 to ptr
  %t5815 = load i64, ptr %t5814
  %t5816 = inttoptr i64 %t5815 to ptr
  %t5817 = musttail call fastcc i64 %t5816(i64 %t5812, i64 4, i64 %a0, i64 %a1, i64 %t5811, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5817
else1999:
  %t5818 = or i64 %t5707, 272
  %t5819 = and i64 %t5818, 7
  %t5820 = icmp eq i64 %t5819, 0
  br i1 %t5820, label %fixfast2003, label %fixslow2004
fixfast2003:
  %t5821 = icmp eq i64 %t5707, 272
  %t5822 = select i1 %t5821, i64 257, i64 1
  br label %fixmerge2005
fixslow2004:
  %t5823 = call i64 @rt_num_eq(i64 %t5707, i64 272)
  br label %fixmerge2005
fixmerge2005:
  %t5824 = phi i64 [ %t5822, %fixfast2003 ], [ %t5823, %fixslow2004 ]
  %t5825 = icmp ne i64 %t5824, 1
  br i1 %t5825, label %then2006, label %else2007
then2006:
  %t5826 = or i64 %a2, 8
  %t5827 = and i64 %t5826, 7
  %t5828 = icmp eq i64 %t5827, 0
  br i1 %t5828, label %fixfast2008, label %fixslow2009
fixfast2008:
  %t5829 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5830 = extractvalue {i64, i1} %t5829, 0
  %t5831 = extractvalue {i64, i1} %t5829, 1
  br i1 %t5831, label %fixslow2009, label %fixmerge2010
fixslow2009:
  %t5832 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2010
fixmerge2010:
  %t5833 = phi i64 [ %t5830, %fixfast2008 ], [ %t5832, %fixslow2009 ]
  %t5834 = load i64, ptr @"emit.internal:rd-string"
  call void @rt_check_callable(i64 %t5834)
  %t5835 = and i64 %t5834, -8
  %t5836 = inttoptr i64 %t5835 to ptr
  %t5837 = load i64, ptr %t5836
  %t5838 = inttoptr i64 %t5837 to ptr
  %t5839 = musttail call fastcc i64 %t5838(i64 %t5834, i64 4, i64 %a0, i64 %a1, i64 %t5833, i64 %a2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5839
else2007:
  %t5840 = or i64 %t5707, 280
  %t5841 = and i64 %t5840, 7
  %t5842 = icmp eq i64 %t5841, 0
  br i1 %t5842, label %fixfast2011, label %fixslow2012
fixfast2011:
  %t5843 = icmp eq i64 %t5707, 280
  %t5844 = select i1 %t5843, i64 257, i64 1
  br label %fixmerge2013
fixslow2012:
  %t5845 = call i64 @rt_num_eq(i64 %t5707, i64 280)
  br label %fixmerge2013
fixmerge2013:
  %t5846 = phi i64 [ %t5844, %fixfast2011 ], [ %t5845, %fixslow2012 ]
  %t5847 = icmp ne i64 %t5846, 1
  br i1 %t5847, label %then2014, label %else2015
then2014:
  %t5848 = or i64 %a2, 8
  %t5849 = and i64 %t5848, 7
  %t5850 = icmp eq i64 %t5849, 0
  br i1 %t5850, label %fixfast2016, label %fixslow2017
fixfast2016:
  %t5851 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5852 = extractvalue {i64, i1} %t5851, 0
  %t5853 = extractvalue {i64, i1} %t5851, 1
  br i1 %t5853, label %fixslow2017, label %fixmerge2018
fixslow2017:
  %t5854 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2018
fixmerge2018:
  %t5855 = phi i64 [ %t5852, %fixfast2016 ], [ %t5854, %fixslow2017 ]
  %t5856 = load i64, ptr @"emit.internal:rd-hash"
  call void @rt_check_callable(i64 %t5856)
  %t5857 = and i64 %t5856, -8
  %t5858 = inttoptr i64 %t5857 to ptr
  %t5859 = load i64, ptr %t5858
  %t5860 = inttoptr i64 %t5859 to ptr
  %t5861 = musttail call fastcc i64 %t5860(i64 %t5856, i64 4, i64 %a0, i64 %a1, i64 %t5855, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5861
else2015:
  %t5862 = or i64 %t5707, 992
  %t5863 = and i64 %t5862, 7
  %t5864 = icmp eq i64 %t5863, 0
  br i1 %t5864, label %fixfast2019, label %fixslow2020
fixfast2019:
  %t5865 = icmp eq i64 %t5707, 992
  %t5866 = select i1 %t5865, i64 257, i64 1
  br label %fixmerge2021
fixslow2020:
  %t5867 = call i64 @rt_num_eq(i64 %t5707, i64 992)
  br label %fixmerge2021
fixmerge2021:
  %t5868 = phi i64 [ %t5866, %fixfast2019 ], [ %t5867, %fixslow2020 ]
  %t5869 = icmp ne i64 %t5868, 1
  br i1 %t5869, label %then2022, label %else2023
then2022:
  %t5870 = or i64 %a2, 8
  %t5871 = and i64 %t5870, 7
  %t5872 = icmp eq i64 %t5871, 0
  br i1 %t5872, label %fixfast2024, label %fixslow2025
fixfast2024:
  %t5873 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5874 = extractvalue {i64, i1} %t5873, 0
  %t5875 = extractvalue {i64, i1} %t5873, 1
  br i1 %t5875, label %fixslow2025, label %fixmerge2026
fixslow2025:
  %t5876 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2026
fixmerge2026:
  %t5877 = phi i64 [ %t5874, %fixfast2024 ], [ %t5876, %fixslow2025 ]
  %t5878 = load i64, ptr @"emit.internal:rd-bar"
  call void @rt_check_callable(i64 %t5878)
  %t5879 = and i64 %t5878, -8
  %t5880 = inttoptr i64 %t5879 to ptr
  %t5881 = load i64, ptr %t5880
  %t5882 = inttoptr i64 %t5881 to ptr
  %t5883 = musttail call fastcc i64 %t5882(i64 %t5878, i64 4, i64 %a0, i64 %a1, i64 %t5877, i64 %a2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5883
else2023:
  %t5884 = or i64 %t5707, 328
  %t5885 = and i64 %t5884, 7
  %t5886 = icmp eq i64 %t5885, 0
  br i1 %t5886, label %fixfast2027, label %fixslow2028
fixfast2027:
  %t5887 = icmp eq i64 %t5707, 328
  %t5888 = select i1 %t5887, i64 257, i64 1
  br label %fixmerge2029
fixslow2028:
  %t5889 = call i64 @rt_num_eq(i64 %t5707, i64 328)
  br label %fixmerge2029
fixmerge2029:
  %t5890 = phi i64 [ %t5888, %fixfast2027 ], [ %t5889, %fixslow2028 ]
  %t5891 = icmp ne i64 %t5890, 1
  br i1 %t5891, label %then2030, label %else2031
then2030:
  br label %merge2032
else2031:
  %t5892 = or i64 %t5707, 744
  %t5893 = and i64 %t5892, 7
  %t5894 = icmp eq i64 %t5893, 0
  br i1 %t5894, label %fixfast2033, label %fixslow2034
fixfast2033:
  %t5895 = icmp eq i64 %t5707, 744
  %t5896 = select i1 %t5895, i64 257, i64 1
  br label %fixmerge2035
fixslow2034:
  %t5897 = call i64 @rt_num_eq(i64 %t5707, i64 744)
  br label %fixmerge2035
fixmerge2035:
  %t5898 = phi i64 [ %t5896, %fixfast2033 ], [ %t5897, %fixslow2034 ]
  br label %merge2032
merge2032:
  %t5899 = phi i64 [ %t5890, %then2030 ], [ %t5898, %fixmerge2035 ]
  %t5900 = icmp ne i64 %t5899, 1
  br i1 %t5900, label %then2036, label %else2037
then2036:
  %t5901 = load i64, ptr @.sym.slot.177
  %t5902 = icmp eq i64 %t5901, 0
  br i1 %t5902, label %intern2038, label %interned2039
intern2038:
  %t5903 = call i64 @rt_intern(ptr @.str.sym.176)
  store i64 %t5903, ptr @.sym.slot.177
  br label %interned2039
interned2039:
  %t5904 = phi i64 [ %t5901, %then2036 ], [ %t5903, %intern2038 ]
  %t5905 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5905)
  %t5906 = and i64 %t5905, -8
  %t5907 = inttoptr i64 %t5906 to ptr
  %t5908 = load i64, ptr %t5907
  %t5909 = inttoptr i64 %t5908 to ptr
  %t5910 = musttail call fastcc i64 %t5909(i64 %t5905, i64 2, i64 %t5904, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5910
else2037:
  %t5911 = load i64, ptr @"emit.internal:rd-dot?"
  call void @rt_check_callable(i64 %t5911)
  %t5912 = and i64 %t5911, -8
  %t5913 = inttoptr i64 %t5912 to ptr
  %t5914 = load i64, ptr %t5913
  %t5915 = inttoptr i64 %t5914 to ptr
  %t5916 = call fastcc i64%t5915(i64 %t5911, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5917 = icmp ne i64 %t5916, 1
  br i1 %t5917, label %then2040, label %else2041
then2040:
  %t5918 = load i64, ptr @.sym.slot.177
  %t5919 = icmp eq i64 %t5918, 0
  br i1 %t5919, label %intern2042, label %interned2043
intern2042:
  %t5920 = call i64 @rt_intern(ptr @.str.sym.176)
  store i64 %t5920, ptr @.sym.slot.177
  br label %interned2043
interned2043:
  %t5921 = phi i64 [ %t5918, %then2040 ], [ %t5920, %intern2042 ]
  %t5922 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5922)
  %t5923 = and i64 %t5922, -8
  %t5924 = inttoptr i64 %t5923 to ptr
  %t5925 = load i64, ptr %t5924
  %t5926 = inttoptr i64 %t5925 to ptr
  %t5927 = musttail call fastcc i64 %t5926(i64 %t5922, i64 2, i64 %t5921, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5927
else2041:
  %t5928 = load i64, ptr @"emit.internal:rd-atom"
  call void @rt_check_callable(i64 %t5928)
  %t5929 = and i64 %t5928, -8
  %t5930 = inttoptr i64 %t5929 to ptr
  %t5931 = load i64, ptr %t5930
  %t5932 = inttoptr i64 %t5931 to ptr
  %t5933 = musttail call fastcc i64 %t5932(i64 %t5928, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5933
else1962:
  %t5934 = or i64 %a2, 0
  %t5935 = and i64 %t5934, 7
  %t5936 = icmp eq i64 %t5935, 0
  br i1 %t5936, label %fixfast2044, label %fixslow2045
fixfast2044:
  %t5937 = icmp slt i64 %a2, 0
  %t5938 = select i1 %t5937, i64 257, i64 1
  br label %fixmerge2046
fixslow2045:
  %t5939 = call i64 @rt_lt(i64 %a2, i64 0)
  br label %fixmerge2046
fixmerge2046:
  %t5940 = phi i64 [ %t5938, %fixfast2044 ], [ %t5939, %fixslow2045 ]
  %t5941 = icmp ne i64 %t5940, 1
  br i1 %t5941, label %then2047, label %else2048
then2047:
  %t5942 = load i64, ptr @.sym.slot.297
  %t5943 = icmp eq i64 %t5942, 0
  br i1 %t5943, label %intern2049, label %interned2050
intern2049:
  %t5944 = call i64 @rt_intern(ptr @.str.sym.296)
  store i64 %t5944, ptr @.sym.slot.297
  br label %interned2050
interned2050:
  %t5945 = phi i64 [ %t5942, %then2047 ], [ %t5944, %intern2049 ]
  %t5946 = call i64 @rt_cons(i64 %t5945, i64 %a2)
  ret i64 %t5946
else2048:
  %t5947 = load i64, ptr @.sym.slot.238
  %t5948 = icmp eq i64 %t5947, 0
  br i1 %t5948, label %intern2051, label %interned2052
intern2051:
  %t5949 = call i64 @rt_intern(ptr @.str.sym.237)
  store i64 %t5949, ptr @.sym.slot.238
  br label %interned2052
interned2052:
  %t5950 = phi i64 [ %t5947, %else2048 ], [ %t5949, %intern2051 ]
  %t5951 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5951)
  %t5952 = and i64 %t5951, -8
  %t5953 = inttoptr i64 %t5952 to ptr
  %t5954 = load i64, ptr %t5953
  %t5955 = inttoptr i64 %t5954 to ptr
  %t5956 = musttail call fastcc i64 %t5955(i64 %t5951, i64 2, i64 %t5950, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5956
}

define fastcc i64 @"emit.internal:code:%port-rtd"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5961 = icmp eq i64 %argc, 0
  br i1 %t5961, label %argok2054, label %arityerr2053
arityerr2053:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.305)
  unreachable
argok2054:
  %t5962 = load i64, ptr @"emit.internal:%port-rtd-cell"
  %t5963 = icmp ne i64 %t5962, 1
  br i1 %t5963, label %then2055, label %else2056
then2055:
  %t5964 = load i64, ptr @"emit.internal:%port-rtd-cell"
  ret i64 %t5964
else2056:
  %t5965 = call i64 @rt_make_string(ptr @.str.lit.306, i64 4)
  %t5966 = call i64 @rt_make_record_type(i64 %t5965)
  %t5967 = call i64 @rt_root(i64 %t5966)
  store i64 %t5967, ptr @"emit.internal:%port-rtd-cell"
  %t5968 = load i64, ptr @"emit.internal:%port-rtd-cell"
  ret i64 %t5968
}

define fastcc i64 @"emit.internal:code:%make-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5972 = icmp eq i64 %argc, 6
  br i1 %t5972, label %argok2058, label %arityerr2057
arityerr2057:
  call void @rt_arity_error(i64 6, i64 %argc, ptr @.proc.308)
  unreachable
argok2058:
  %t5973 = load i64, ptr @"emit.internal:%port-rtd"
  call void @rt_check_callable(i64 %t5973)
  %t5974 = and i64 %t5973, -8
  %t5975 = inttoptr i64 %t5974 to ptr
  %t5976 = load i64, ptr %t5975
  %t5977 = inttoptr i64 %t5976 to ptr
  %t5978 = call fastcc i64%t5977(i64 %t5973, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5979 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5979)
  %t5980 = and i64 %t5979, -8
  %t5981 = inttoptr i64 %t5980 to ptr
  %t5982 = load i64, ptr %t5981
  %t5983 = inttoptr i64 %t5982 to ptr
  %t5984 = call fastcc i64%t5983(i64 %t5979, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5985 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t5985)
  %t5986 = and i64 %t5985, -8
  %t5987 = inttoptr i64 %t5986 to ptr
  %t5988 = load i64, ptr %t5987
  %t5989 = inttoptr i64 %t5988 to ptr
  %t5990 = call fastcc i64%t5989(i64 %t5985, i64 1, i64 %t5984, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5991 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5991)
  %t5992 = and i64 %t5991, -8
  %t5993 = inttoptr i64 %t5992 to ptr
  %t5994 = load i64, ptr %t5993
  %t5995 = inttoptr i64 %t5994 to ptr
  %t5996 = call fastcc i64%t5995(i64 %t5991, i64 8, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %t5990, i64 1, ptr null)
  %t5997 = call i64 @rt_make_record(i64 %t5978, i64 %t5996)
  ret i64 %t5997
}

define fastcc i64 @"emit.internal:code:%make-binary-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6001 = icmp eq i64 %argc, 4
  br i1 %t6001, label %argok2060, label %arityerr2059
arityerr2059:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.310)
  unreachable
argok2060:
  %t6002 = load i64, ptr @"emit.internal:%port-rtd"
  call void @rt_check_callable(i64 %t6002)
  %t6003 = and i64 %t6002, -8
  %t6004 = inttoptr i64 %t6003 to ptr
  %t6005 = load i64, ptr %t6004
  %t6006 = inttoptr i64 %t6005 to ptr
  %t6007 = call fastcc i64%t6006(i64 %t6002, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6008 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t6008)
  %t6009 = and i64 %t6008, -8
  %t6010 = inttoptr i64 %t6009 to ptr
  %t6011 = load i64, ptr %t6010
  %t6012 = inttoptr i64 %t6011 to ptr
  %t6013 = call fastcc i64%t6012(i64 %t6008, i64 8, i64 1, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 1, i64 1, i64 257, ptr null)
  %t6014 = call i64 @rt_make_record(i64 %t6007, i64 %t6013)
  ret i64 %t6014
}

define fastcc i64 @"emit.internal:code:%port-buf"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6018 = icmp eq i64 %argc, 1
  br i1 %t6018, label %argok2062, label %arityerr2061
arityerr2061:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.312)
  unreachable
argok2062:
  %t6019 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t6020 = icmp ne i64 %t6019, 1
  br i1 %t6020, label %then2063, label %else2064
then2063:
  ret i64 %t6019
else2064:
  %t6021 = call i64 @rt_read_all_stdin()
  %t6022 = call i64 @rt_record_set(i64 %a0, i64 16, i64 %t6021)
  ret i64 %t6021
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
  %t1573 = ptrtoint ptr @"clo.emit.internal:code:rd-skip-ws" to i64
  %t1574 = or i64 %t1573, 4
  %t1575 = call i64 @rt_root(i64 %t1574)
  store i64 %t1575, ptr @"emit.internal:rd-skip-ws"
  ret i64 17
}

define i64 @"emit.internal:__init_50"() {
entry:
  %t1607 = ptrtoint ptr @"clo.emit.internal:code:rd-token-end" to i64
  %t1608 = or i64 %t1607, 4
  %t1609 = call i64 @rt_root(i64 %t1608)
  store i64 %t1609, ptr @"emit.internal:rd-token-end"
  ret i64 17
}

define i64 @"emit.internal:__init_51"() {
entry:
  %t1641 = ptrtoint ptr @"clo.emit.internal:code:rd-all-digits?" to i64
  %t1642 = or i64 %t1641, 4
  %t1643 = call i64 @rt_root(i64 %t1642)
  store i64 %t1643, ptr @"emit.internal:rd-all-digits?"
  ret i64 17
}

define i64 @"emit.internal:__init_52"() {
entry:
  %t1701 = ptrtoint ptr @"clo.emit.internal:code:rd-numeric?" to i64
  %t1702 = or i64 %t1701, 4
  %t1703 = call i64 @rt_root(i64 %t1702)
  store i64 %t1703, ptr @"emit.internal:rd-numeric?"
  ret i64 17
}

define i64 @"emit.internal:__init_53"() {
entry:
  %t1754 = ptrtoint ptr @"clo.emit.internal:code:rd-digits" to i64
  %t1755 = or i64 %t1754, 4
  %t1756 = call i64 @rt_root(i64 %t1755)
  store i64 %t1756, ptr @"emit.internal:rd-digits"
  ret i64 17
}

define i64 @"emit.internal:__init_54"() {
entry:
  %t1807 = ptrtoint ptr @"clo.emit.internal:code:rd-digits-neg" to i64
  %t1808 = or i64 %t1807, 4
  %t1809 = call i64 @rt_root(i64 %t1808)
  store i64 %t1809, ptr @"emit.internal:rd-digits-neg"
  ret i64 17
}

define i64 @"emit.internal:__init_55"() {
entry:
  %t1848 = ptrtoint ptr @"clo.emit.internal:code:rd-parse-int" to i64
  %t1849 = or i64 %t1848, 4
  %t1850 = call i64 @rt_root(i64 %t1849)
  store i64 %t1850, ptr @"emit.internal:rd-parse-int"
  ret i64 17
}

define i64 @"emit.internal:__init_56"() {
entry:
  %t1860 = ptrtoint ptr @"clo.emit.internal:code:rd-dotchar?" to i64
  %t1861 = or i64 %t1860, 4
  %t1862 = call i64 @rt_root(i64 %t1861)
  store i64 %t1862, ptr @"emit.internal:rd-dotchar?"
  ret i64 17
}

define i64 @"emit.internal:__init_57"() {
entry:
  %t1880 = ptrtoint ptr @"clo.emit.internal:code:rd-exp-char?" to i64
  %t1881 = or i64 %t1880, 4
  %t1882 = call i64 @rt_root(i64 %t1881)
  store i64 %t1882, ptr @"emit.internal:rd-exp-char?"
  ret i64 17
}

define i64 @"emit.internal:__init_58"() {
entry:
  %t1900 = ptrtoint ptr @"clo.emit.internal:code:rd-sign-char?" to i64
  %t1901 = or i64 %t1900, 4
  %t1902 = call i64 @rt_root(i64 %t1901)
  store i64 %t1902, ptr @"emit.internal:rd-sign-char?"
  ret i64 17
}

define i64 @"emit.internal:__init_59"() {
entry:
  %t1935 = ptrtoint ptr @"clo.emit.internal:code:rd-scan-digits" to i64
  %t1936 = or i64 %t1935, 4
  %t1937 = call i64 @rt_root(i64 %t1936)
  store i64 %t1937, ptr @"emit.internal:rd-scan-digits"
  ret i64 17
}

define i64 @"emit.internal:__init_60"() {
entry:
  %t2126 = ptrtoint ptr @"clo.emit.internal:code:rd-flonum?" to i64
  %t2127 = or i64 %t2126, 4
  %t2128 = call i64 @rt_root(i64 %t2127)
  store i64 %t2128, ptr @"emit.internal:rd-flonum?"
  ret i64 17
}

define i64 @"emit.internal:__init_61"() {
entry:
  %t2196 = ptrtoint ptr @"clo.emit.internal:code:rd-ci=?" to i64
  %t2197 = or i64 %t2196, 4
  %t2198 = call i64 @rt_root(i64 %t2197)
  store i64 %t2198, ptr @"emit.internal:rd-ci=?"
  ret i64 17
}

define i64 @"emit.internal:__init_62"() {
entry:
  %t2230 = ptrtoint ptr @"clo.emit.internal:code:rd-nonfinite" to i64
  %t2231 = or i64 %t2230, 4
  %t2232 = call i64 @rt_root(i64 %t2231)
  store i64 %t2232, ptr @"emit.internal:rd-nonfinite"
  ret i64 17
}

define i64 @"emit.internal:__init_63"() {
entry:
  %t2303 = ptrtoint ptr @"clo.emit.internal:code:rd-radix-letter" to i64
  %t2304 = or i64 %t2303, 4
  %t2305 = call i64 @rt_root(i64 %t2304)
  store i64 %t2305, ptr @"emit.internal:rd-radix-letter"
  ret i64 17
}

define i64 @"emit.internal:__init_64"() {
entry:
  %t2342 = ptrtoint ptr @"clo.emit.internal:code:rd-exactness-letter" to i64
  %t2343 = or i64 %t2342, 4
  %t2344 = call i64 @rt_root(i64 %t2343)
  store i64 %t2344, ptr @"emit.internal:rd-exactness-letter"
  ret i64 17
}

define i64 @"emit.internal:__init_65"() {
entry:
  %t2445 = ptrtoint ptr @"clo.emit.internal:code:rd-scan-prefixes" to i64
  %t2446 = or i64 %t2445, 4
  %t2447 = call i64 @rt_root(i64 %t2446)
  store i64 %t2447, ptr @"emit.internal:rd-scan-prefixes"
  ret i64 17
}

define i64 @"emit.internal:__init_66"() {
entry:
  %t2480 = ptrtoint ptr @"clo.emit.internal:code:rd-radix-scan" to i64
  %t2481 = or i64 %t2480, 4
  %t2482 = call i64 @rt_root(i64 %t2481)
  store i64 %t2482, ptr @"emit.internal:rd-radix-scan"
  ret i64 17
}

define i64 @"emit.internal:__init_67"() {
entry:
  %t2579 = ptrtoint ptr @"clo.emit.internal:code:rd-rational-body?" to i64
  %t2580 = or i64 %t2579, 4
  %t2581 = call i64 @rt_root(i64 %t2580)
  store i64 %t2581, ptr @"emit.internal:rd-rational-body?"
  ret i64 17
}

define i64 @"emit.internal:__init_68"() {
entry:
  %t2610 = ptrtoint ptr @"clo.emit.internal:code:rd-exactness-apply" to i64
  %t2611 = or i64 %t2610, 4
  %t2612 = call i64 @rt_root(i64 %t2611)
  store i64 %t2612, ptr @"emit.internal:rd-exactness-apply"
  ret i64 17
}

define i64 @"emit.internal:__init_69"() {
entry:
  %t2704 = ptrtoint ptr @"clo.emit.internal:code:rd-body-number" to i64
  %t2705 = or i64 %t2704, 4
  %t2706 = call i64 @rt_root(i64 %t2705)
  store i64 %t2706, ptr @"emit.internal:rd-body-number"
  ret i64 17
}

define i64 @"emit.internal:__init_70"() {
entry:
  %t2807 = ptrtoint ptr @"clo.emit.internal:code:rd-number" to i64
  %t2808 = or i64 %t2807, 4
  %t2809 = call i64 @rt_root(i64 %t2808)
  store i64 %t2809, ptr @"emit.internal:rd-number"
  ret i64 17
}

define i64 @"emit.internal:__init_71"() {
entry:
  %t2822 = ptrtoint ptr @"clo.emit.internal:code:rd-number-reason?" to i64
  %t2823 = or i64 %t2822, 4
  %t2824 = call i64 @rt_root(i64 %t2823)
  store i64 %t2824, ptr @"emit.internal:rd-number-reason?"
  ret i64 17
}

define i64 @"emit.internal:__init_72"() {
entry:
  %t2853 = ptrtoint ptr @"clo.emit.internal:code:rd-fold-char" to i64
  %t2854 = or i64 %t2853, 4
  %t2855 = call i64 @rt_root(i64 %t2854)
  store i64 %t2855, ptr @"emit.internal:rd-fold-char"
  ret i64 17
}

define i64 @"emit.internal:__init_73"() {
entry:
  %t2906 = ptrtoint ptr @"clo.emit.internal:code:rd-fold-token" to i64
  %t2907 = or i64 %t2906, 4
  %t2908 = call i64 @rt_root(i64 %t2907)
  store i64 %t2908, ptr @"emit.internal:rd-fold-token"
  ret i64 17
}

define i64 @"emit.internal:__init_74"() {
entry:
  %t2977 = ptrtoint ptr @"clo.emit.internal:code:rd-atom" to i64
  %t2978 = or i64 %t2977, 4
  %t2979 = call i64 @rt_root(i64 %t2978)
  store i64 %t2979, ptr @"emit.internal:rd-atom"
  ret i64 17
}

define i64 @"emit.internal:__init_75"() {
entry:
  %t3023 = ptrtoint ptr @"clo.emit.internal:code:rd-token-at" to i64
  %t3024 = or i64 %t3023, 4
  %t3025 = call i64 @rt_root(i64 %t3024)
  store i64 %t3025, ptr @"emit.internal:rd-token-at"
  ret i64 17
}

define i64 @"emit.internal:__init_76"() {
entry:
  %t3103 = ptrtoint ptr @"clo.emit.internal:code:rd-hex-digit" to i64
  %t3104 = or i64 %t3103, 4
  %t3105 = call i64 @rt_root(i64 %t3104)
  store i64 %t3105, ptr @"emit.internal:rd-hex-digit"
  ret i64 17
}

define i64 @"emit.internal:__init_77"() {
entry:
  %t3159 = ptrtoint ptr @"clo.emit.internal:code:rd-hex-digit?" to i64
  %t3160 = or i64 %t3159, 4
  %t3161 = call i64 @rt_root(i64 %t3160)
  store i64 %t3161, ptr @"emit.internal:rd-hex-digit?"
  ret i64 17
}

define i64 @"emit.internal:__init_78"() {
entry:
  %t3229 = ptrtoint ptr @"clo.emit.internal:code:rd-hex" to i64
  %t3230 = or i64 %t3229, 4
  %t3231 = call i64 @rt_root(i64 %t3230)
  store i64 %t3231, ptr @"emit.internal:rd-hex"
  ret i64 17
}

define i64 @"emit.internal:__init_79"() {
entry:
  %t3279 = ptrtoint ptr @"clo.emit.internal:code:rd-str-esc" to i64
  %t3280 = or i64 %t3279, 4
  %t3281 = call i64 @rt_root(i64 %t3280)
  store i64 %t3281, ptr @"emit.internal:rd-str-esc"
  ret i64 17
}

define i64 @"emit.internal:__init_80"() {
entry:
  %t3324 = ptrtoint ptr @"clo.emit.internal:code:rd-intraline" to i64
  %t3325 = or i64 %t3324, 4
  %t3326 = call i64 @rt_root(i64 %t3325)
  store i64 %t3326, ptr @"emit.internal:rd-intraline"
  ret i64 17
}

define i64 @"emit.internal:__init_81"() {
entry:
  %t3440 = ptrtoint ptr @"clo.emit.internal:code:rd-line-continuation" to i64
  %t3441 = or i64 %t3440, 4
  %t3442 = call i64 @rt_root(i64 %t3441)
  store i64 %t3442, ptr @"emit.internal:rd-line-continuation"
  ret i64 17
}

define i64 @"emit.internal:__init_82"() {
entry:
  %t3659 = ptrtoint ptr @"clo.emit.internal:code:rd-string" to i64
  %t3660 = or i64 %t3659, 4
  %t3661 = call i64 @rt_root(i64 %t3660)
  store i64 %t3661, ptr @"emit.internal:rd-string"
  ret i64 17
}

define i64 @"emit.internal:__init_83"() {
entry:
  %t3690 = ptrtoint ptr @"clo.emit.internal:code:rd-label-find" to i64
  %t3691 = or i64 %t3690, 4
  %t3692 = call i64 @rt_root(i64 %t3691)
  store i64 %t3692, ptr @"emit.internal:rd-label-find"
  ret i64 17
}

define i64 @"emit.internal:__init_84"() {
entry:
  %t3714 = ptrtoint ptr @"clo.emit.internal:code:rd-label-add!" to i64
  %t3715 = or i64 %t3714, 4
  %t3716 = call i64 @rt_root(i64 %t3715)
  store i64 %t3716, ptr @"emit.internal:rd-label-add!"
  ret i64 17
}

define i64 @"emit.internal:__init_85"() {
entry:
  %t3731 = ptrtoint ptr @"clo.emit.internal:code:rd-placeholder" to i64
  %t3732 = or i64 %t3731, 4
  %t3733 = call i64 @rt_root(i64 %t3732)
  store i64 %t3733, ptr @"emit.internal:rd-placeholder"
  ret i64 17
}

define i64 @"emit.internal:__init_86"() {
entry:
  %t3749 = ptrtoint ptr @"clo.emit.internal:code:rd-placeholder?" to i64
  %t3750 = or i64 %t3749, 4
  %t3751 = call i64 @rt_root(i64 %t3750)
  store i64 %t3751, ptr @"emit.internal:rd-placeholder?"
  ret i64 17
}

define i64 @"emit.internal:__init_87"() {
entry:
  %t3754 = ptrtoint ptr @"clo.emit.internal:code:rd-placeholder-entry" to i64
  %t3755 = or i64 %t3754, 4
  %t3756 = call i64 @rt_root(i64 %t3755)
  store i64 %t3756, ptr @"emit.internal:rd-placeholder-entry"
  ret i64 17
}

define i64 @"emit.internal:__init_88"() {
entry:
  %t3770 = ptrtoint ptr @"clo.emit.internal:code:rd-seen?" to i64
  %t3771 = or i64 %t3770, 4
  %t3772 = call i64 @rt_root(i64 %t3771)
  store i64 %t3772, ptr @"emit.internal:rd-seen?"
  ret i64 17
}

define i64 @"emit.internal:__init_89"() {
entry:
  %t3805 = ptrtoint ptr @"clo.emit.internal:code:rd-label-scan" to i64
  %t3806 = or i64 %t3805, 4
  %t3807 = call i64 @rt_root(i64 %t3806)
  store i64 %t3807, ptr @"emit.internal:rd-label-scan"
  ret i64 17
}

define i64 @"emit.internal:__init_90"() {
entry:
  %t3926 = ptrtoint ptr @"clo.emit.internal:code:rd-resolve" to i64
  %t3927 = or i64 %t3926, 4
  %t3928 = call i64 @rt_root(i64 %t3927)
  store i64 %t3928, ptr @"emit.internal:rd-resolve"
  ret i64 17
}

define i64 @"emit.internal:__init_91"() {
entry:
  %t3947 = ptrtoint ptr @"clo.emit.internal:code:rd-finish" to i64
  %t3948 = or i64 %t3947, 4
  %t3949 = call i64 @rt_root(i64 %t3948)
  store i64 %t3949, ptr @"emit.internal:rd-finish"
  ret i64 17
}

define i64 @"emit.internal:__init_92"() {
entry:
  %t4239 = ptrtoint ptr @"clo.emit.internal:code:rd-label" to i64
  %t4240 = or i64 %t4239, 4
  %t4241 = call i64 @rt_root(i64 %t4240)
  store i64 %t4241, ptr @"emit.internal:rd-label"
  ret i64 17
}

define i64 @"emit.internal:__init_93"() {
entry:
  %t4651 = ptrtoint ptr @"clo.emit.internal:code:rd-hash" to i64
  %t4652 = or i64 %t4651, 4
  %t4653 = call i64 @rt_root(i64 %t4652)
  store i64 %t4653, ptr @"emit.internal:rd-hash"
  ret i64 17
}

define i64 @"emit.internal:__init_94"() {
entry:
  %t4707 = ptrtoint ptr @"clo.emit.internal:code:rd-char-name" to i64
  %t4708 = or i64 %t4707, 4
  %t4709 = call i64 @rt_root(i64 %t4708)
  store i64 %t4709, ptr @"emit.internal:rd-char-name"
  ret i64 17
}

define i64 @"emit.internal:__init_95"() {
entry:
  %t4786 = ptrtoint ptr @"clo.emit.internal:code:rd-char-hex" to i64
  %t4787 = or i64 %t4786, 4
  %t4788 = call i64 @rt_root(i64 %t4787)
  store i64 %t4788, ptr @"emit.internal:rd-char-hex"
  ret i64 17
}

define i64 @"emit.internal:__init_96"() {
entry:
  %t4873 = ptrtoint ptr @"clo.emit.internal:code:rd-char" to i64
  %t4874 = or i64 %t4873, 4
  %t4875 = call i64 @rt_root(i64 %t4874)
  store i64 %t4875, ptr @"emit.internal:rd-char"
  ret i64 17
}

define i64 @"emit.internal:__init_97"() {
entry:
  %t5047 = ptrtoint ptr @"clo.emit.internal:code:rd-bar" to i64
  %t5048 = or i64 %t5047, 4
  %t5049 = call i64 @rt_root(i64 %t5048)
  store i64 %t5049, ptr @"emit.internal:rd-bar"
  ret i64 17
}

define i64 @"emit.internal:__init_98"() {
entry:
  %t5084 = ptrtoint ptr @"clo.emit.internal:code:rd-quote" to i64
  %t5085 = or i64 %t5084, 4
  %t5086 = call i64 @rt_root(i64 %t5085)
  store i64 %t5086, ptr @"emit.internal:rd-quote"
  ret i64 17
}

define i64 @"emit.internal:__init_99"() {
entry:
  %t5121 = ptrtoint ptr @"clo.emit.internal:code:rd-quasi" to i64
  %t5122 = or i64 %t5121, 4
  %t5123 = call i64 @rt_root(i64 %t5122)
  store i64 %t5123, ptr @"emit.internal:rd-quasi"
  ret i64 17
}

define i64 @"emit.internal:__init_100"() {
entry:
  %t5218 = ptrtoint ptr @"clo.emit.internal:code:rd-unquote" to i64
  %t5219 = or i64 %t5218, 4
  %t5220 = call i64 @rt_root(i64 %t5219)
  store i64 %t5220, ptr @"emit.internal:rd-unquote"
  ret i64 17
}

define i64 @"emit.internal:__init_101"() {
entry:
  %t5261 = ptrtoint ptr @"clo.emit.internal:code:rd-dot?" to i64
  %t5262 = or i64 %t5261, 4
  %t5263 = call i64 @rt_root(i64 %t5262)
  store i64 %t5263, ptr @"emit.internal:rd-dot?"
  ret i64 17
}

define i64 @"emit.internal:__init_102"() {
entry:
  %t5276 = ptrtoint ptr @"clo.emit.internal:code:rd-append-reverse" to i64
  %t5277 = or i64 %t5276, 4
  %t5278 = call i64 @rt_root(i64 %t5277)
  store i64 %t5278, ptr @"emit.internal:rd-append-reverse"
  ret i64 17
}

define i64 @"emit.internal:__init_103"() {
entry:
  %t5323 = ptrtoint ptr @"clo.emit.internal:code:rd-datum-comment?" to i64
  %t5324 = or i64 %t5323, 4
  %t5325 = call i64 @rt_root(i64 %t5324)
  store i64 %t5325, ptr @"emit.internal:rd-datum-comment?"
  ret i64 17
}

define i64 @"emit.internal:__init_104"() {
entry:
  %t5535 = ptrtoint ptr @"clo.emit.internal:code:rd-list" to i64
  %t5536 = or i64 %t5535, 4
  %t5537 = call i64 @rt_root(i64 %t5536)
  store i64 %t5537, ptr @"emit.internal:rd-list"
  ret i64 17
}

define i64 @"emit.internal:__init_105"() {
entry:
  %t5676 = ptrtoint ptr @"clo.emit.internal:code:rd-list-close" to i64
  %t5677 = or i64 %t5676, 4
  %t5678 = call i64 @rt_root(i64 %t5677)
  store i64 %t5678, ptr @"emit.internal:rd-list-close"
  ret i64 17
}

define i64 @"emit.internal:__init_106"() {
entry:
  %t5957 = ptrtoint ptr @"clo.emit.internal:code:rd-datum" to i64
  %t5958 = or i64 %t5957, 4
  %t5959 = call i64 @rt_root(i64 %t5958)
  store i64 %t5959, ptr @"emit.internal:rd-datum"
  ret i64 17
}

define i64 @"emit.internal:__init_107"() {
entry:
  %t5960 = call i64 @rt_root(i64 1)
  store i64 %t5960, ptr @"emit.internal:%port-rtd-cell"
  ret i64 17
}

define i64 @"emit.internal:__init_108"() {
entry:
  %t5969 = ptrtoint ptr @"clo.emit.internal:code:%port-rtd" to i64
  %t5970 = or i64 %t5969, 4
  %t5971 = call i64 @rt_root(i64 %t5970)
  store i64 %t5971, ptr @"emit.internal:%port-rtd"
  ret i64 17
}

define i64 @"emit.internal:__init_109"() {
entry:
  %t5998 = ptrtoint ptr @"clo.emit.internal:code:%make-port" to i64
  %t5999 = or i64 %t5998, 4
  %t6000 = call i64 @rt_root(i64 %t5999)
  store i64 %t6000, ptr @"emit.internal:%make-port"
  ret i64 17
}

define i64 @"emit.internal:__init_110"() {
entry:
  %t6015 = ptrtoint ptr @"clo.emit.internal:code:%make-binary-port" to i64
  %t6016 = or i64 %t6015, 4
  %t6017 = call i64 @rt_root(i64 %t6016)
  store i64 %t6017, ptr @"emit.internal:%make-binary-port"
  ret i64 17
}

define i64 @"emit.internal:__init_111"() {
entry:
  %t6023 = ptrtoint ptr @"clo.emit.internal:code:%port-buf" to i64
  %t6024 = or i64 %t6023, 4
  %t6025 = call i64 @rt_root(i64 %t6024)
  store i64 %t6025, ptr @"emit.internal:%port-buf"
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

