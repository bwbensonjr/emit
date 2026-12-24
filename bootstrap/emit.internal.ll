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
@.str.proc.84 = private unnamed_addr constant [13 x i8] c"rd-set-more!\00"
@.proc.85 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.84, ptr null, i64 0 }
@"clo.emit.internal:code:rd-set-more!" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-set-more!" to i64)], align 8
@.str.proc.86 = private unnamed_addr constant [10 x i8] c"rd-refill\00"
@.proc.87 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.86, ptr null, i64 0 }
@"clo.emit.internal:code:rd-refill" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-refill" to i64)], align 8
@.str.proc.88 = private unnamed_addr constant [13 x i8] c"rd-view-past\00"
@.proc.89 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.88, ptr null, i64 0 }
@"clo.emit.internal:code:rd-view-past" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-view-past" to i64)], align 8
@.str.proc.90 = private unnamed_addr constant [10 x i8] c"rd-latest\00"
@.proc.91 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.90, ptr null, i64 0 }
@"clo.emit.internal:code:rd-latest" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-latest" to i64)], align 8
@.str.proc.92 = private unnamed_addr constant [9 x i8] c"rd-state\00"
@.proc.93 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.92, ptr null, i64 0 }
@"clo.emit.internal:code:rd-state" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-state" to i64)], align 8
@.str.proc.94 = private unnamed_addr constant [19 x i8] c"rd-state-from-cell\00"
@.proc.95 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.94, ptr null, i64 0 }
@"clo.emit.internal:code:rd-state-from-cell" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-state-from-cell" to i64)], align 8
@.str.proc.96 = private unnamed_addr constant [15 x i8] c"rd-state-child\00"
@.proc.97 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.96, ptr null, i64 0 }
@"clo.emit.internal:code:rd-state-child" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-state-child" to i64)], align 8
@.str.proc.98 = private unnamed_addr constant [9 x i8] c"rd-fold?\00"
@.proc.99 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.98, ptr null, i64 0 }
@"clo.emit.internal:code:rd-fold?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-fold?" to i64)], align 8
@.str.proc.100 = private unnamed_addr constant [13 x i8] c"rd-set-fold!\00"
@.proc.101 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.100, ptr null, i64 0 }
@"clo.emit.internal:code:rd-set-fold!" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-set-fold!" to i64)], align 8
@.str.proc.102 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.103 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.102, ptr null, i64 0 }
@.str.proc.104 = private unnamed_addr constant [13 x i8] c"rd-match-at?\00"
@.proc.105 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.104, ptr null, i64 0 }
@"clo.emit.internal:code:rd-match-at?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-match-at?" to i64)], align 8
@.str.proc.106 = private unnamed_addr constant [17 x i8] c"rd-directive-end\00"
@.proc.107 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.106, ptr null, i64 0 }
@"clo.emit.internal:code:rd-directive-end" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-directive-end" to i64)], align 8
@.str.proc.108 = private unnamed_addr constant [13 x i8] c"rd-skip-line\00"
@.proc.109 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.108, ptr null, i64 0 }
@"clo.emit.internal:code:rd-skip-line" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-skip-line" to i64)], align 8
@.str.proc.110 = private unnamed_addr constant [15 x i8] c"rd-block-open?\00"
@.proc.111 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.110, ptr null, i64 0 }
@"clo.emit.internal:code:rd-block-open?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-block-open?" to i64)], align 8
@.str.proc.112 = private unnamed_addr constant [14 x i8] c"rd-skip-block\00"
@.proc.113 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.112, ptr null, i64 0 }
@"clo.emit.internal:code:rd-skip-block" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-skip-block" to i64)], align 8
@.str.proc.114 = private unnamed_addr constant [11 x i8] c"rd-skip-ws\00"
@.proc.115 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.114, ptr null, i64 0 }
@.str.lit.116 = private unnamed_addr constant [12 x i8] c"#!fold-case\00"
@.str.obj.117 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 11, i64 11, ptr @.str.lit.116, ptr null }, align 8
@.str.lit.118 = private unnamed_addr constant [15 x i8] c"#!no-fold-case\00"
@.str.obj.119 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 14, i64 14, ptr @.str.lit.118, ptr null }, align 8
@"clo.emit.internal:code:rd-skip-ws" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-skip-ws" to i64)], align 8
@.str.proc.120 = private unnamed_addr constant [13 x i8] c"rd-token-end\00"
@.proc.121 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.120, ptr null, i64 0 }
@"clo.emit.internal:code:rd-token-end" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-token-end" to i64)], align 8
@.str.proc.122 = private unnamed_addr constant [15 x i8] c"rd-all-digits?\00"
@.proc.123 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.122, ptr null, i64 0 }
@"clo.emit.internal:code:rd-all-digits?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-all-digits?" to i64)], align 8
@.str.proc.124 = private unnamed_addr constant [12 x i8] c"rd-numeric?\00"
@.proc.125 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.124, ptr null, i64 0 }
@"clo.emit.internal:code:rd-numeric?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-numeric?" to i64)], align 8
@.str.proc.126 = private unnamed_addr constant [10 x i8] c"rd-digits\00"
@.proc.127 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.126, ptr null, i64 0 }
@"clo.emit.internal:code:rd-digits" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-digits" to i64)], align 8
@.str.proc.128 = private unnamed_addr constant [14 x i8] c"rd-digits-neg\00"
@.proc.129 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.128, ptr null, i64 0 }
@"clo.emit.internal:code:rd-digits-neg" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-digits-neg" to i64)], align 8
@.str.proc.130 = private unnamed_addr constant [13 x i8] c"rd-parse-int\00"
@.proc.131 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.130, ptr null, i64 0 }
@"clo.emit.internal:code:rd-parse-int" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-parse-int" to i64)], align 8
@.str.proc.132 = private unnamed_addr constant [12 x i8] c"rd-dotchar?\00"
@.proc.133 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.132, ptr null, i64 0 }
@"clo.emit.internal:code:rd-dotchar?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-dotchar?" to i64)], align 8
@.str.proc.134 = private unnamed_addr constant [13 x i8] c"rd-exp-char?\00"
@.proc.135 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.134, ptr null, i64 0 }
@"clo.emit.internal:code:rd-exp-char?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-exp-char?" to i64)], align 8
@.str.proc.136 = private unnamed_addr constant [14 x i8] c"rd-sign-char?\00"
@.proc.137 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.136, ptr null, i64 0 }
@"clo.emit.internal:code:rd-sign-char?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-sign-char?" to i64)], align 8
@.str.proc.138 = private unnamed_addr constant [15 x i8] c"rd-scan-digits\00"
@.proc.139 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.138, ptr null, i64 0 }
@"clo.emit.internal:code:rd-scan-digits" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-scan-digits" to i64)], align 8
@.str.proc.140 = private unnamed_addr constant [11 x i8] c"rd-flonum?\00"
@.proc.141 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.140, ptr null, i64 0 }
@"clo.emit.internal:code:rd-flonum?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-flonum?" to i64)], align 8
@.str.proc.142 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.143 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.142, ptr null, i64 0 }
@.str.proc.144 = private unnamed_addr constant [8 x i8] c"rd-ci=?\00"
@.proc.145 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.144, ptr null, i64 0 }
@"clo.emit.internal:code:rd-ci=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-ci=?" to i64)], align 8
@.str.proc.146 = private unnamed_addr constant [13 x i8] c"rd-nonfinite\00"
@.proc.147 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.146, ptr null, i64 0 }
@.str.lit.148 = private unnamed_addr constant [7 x i8] c"+inf.0\00"
@.str.obj.149 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 6, i64 6, ptr @.str.lit.148, ptr null }, align 8
@.str.lit.150 = private unnamed_addr constant [4 x i8] c"inf\00"
@.str.obj.151 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 3, i64 3, ptr @.str.lit.150, ptr null }, align 8
@.str.lit.152 = private unnamed_addr constant [7 x i8] c"-inf.0\00"
@.str.obj.153 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 6, i64 6, ptr @.str.lit.152, ptr null }, align 8
@.str.lit.154 = private unnamed_addr constant [5 x i8] c"-inf\00"
@.str.obj.155 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 4, i64 4, ptr @.str.lit.154, ptr null }, align 8
@.str.lit.156 = private unnamed_addr constant [7 x i8] c"+nan.0\00"
@.str.obj.157 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 6, i64 6, ptr @.str.lit.156, ptr null }, align 8
@.str.lit.158 = private unnamed_addr constant [4 x i8] c"nan\00"
@.str.obj.159 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 3, i64 3, ptr @.str.lit.158, ptr null }, align 8
@"clo.emit.internal:code:rd-nonfinite" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-nonfinite" to i64)], align 8
@.str.proc.160 = private unnamed_addr constant [16 x i8] c"rd-radix-letter\00"
@.proc.161 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.160, ptr null, i64 0 }
@"clo.emit.internal:code:rd-radix-letter" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-radix-letter" to i64)], align 8
@.str.proc.162 = private unnamed_addr constant [20 x i8] c"rd-exactness-letter\00"
@.proc.163 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.162, ptr null, i64 0 }
@"clo.emit.internal:code:rd-exactness-letter" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-exactness-letter" to i64)], align 8
@.str.proc.164 = private unnamed_addr constant [17 x i8] c"rd-scan-prefixes\00"
@.proc.165 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.164, ptr null, i64 0 }
@"clo.emit.internal:code:rd-scan-prefixes" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-scan-prefixes" to i64)], align 8
@.str.proc.166 = private unnamed_addr constant [14 x i8] c"rd-radix-scan\00"
@.proc.167 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.166, ptr null, i64 0 }
@"clo.emit.internal:code:rd-radix-scan" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-radix-scan" to i64)], align 8
@.str.proc.168 = private unnamed_addr constant [18 x i8] c"rd-rational-body?\00"
@.proc.169 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.168, ptr null, i64 0 }
@"clo.emit.internal:code:rd-rational-body?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-rational-body?" to i64)], align 8
@.str.proc.170 = private unnamed_addr constant [19 x i8] c"rd-exactness-apply\00"
@.proc.171 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.170, ptr null, i64 0 }
@.str.sym.172 = private unnamed_addr constant [12 x i8] c"rd-rational\00"
@.sym.slot.173 = private global i64 0, align 8
@"clo.emit.internal:code:rd-exactness-apply" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-exactness-apply" to i64)], align 8
@.str.proc.174 = private unnamed_addr constant [15 x i8] c"rd-body-number\00"
@.proc.175 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.174, ptr null, i64 0 }
@.str.sym.176 = private unnamed_addr constant [16 x i8] c"rd-not-a-number\00"
@.sym.slot.177 = private global i64 0, align 8
@.str.sym.178 = private unnamed_addr constant [14 x i8] c"rd-bad-number\00"
@.sym.slot.179 = private global i64 0, align 8
@"clo.emit.internal:code:rd-body-number" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-body-number" to i64)], align 8
@.str.proc.180 = private unnamed_addr constant [10 x i8] c"rd-number\00"
@.proc.181 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.180, ptr null, i64 0 }
@"clo.emit.internal:code:rd-number" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-number" to i64)], align 8
@.str.proc.182 = private unnamed_addr constant [17 x i8] c"rd-number-start?\00"
@.proc.183 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.182, ptr null, i64 0 }
@"clo.emit.internal:code:rd-number-start?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-number-start?" to i64)], align 8
@.str.proc.184 = private unnamed_addr constant [18 x i8] c"rd-number-reason?\00"
@.proc.185 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.184, ptr null, i64 0 }
@"clo.emit.internal:code:rd-number-reason?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-number-reason?" to i64)], align 8
@.str.proc.186 = private unnamed_addr constant [13 x i8] c"rd-fold-char\00"
@.proc.187 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.186, ptr null, i64 0 }
@"clo.emit.internal:code:rd-fold-char" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-fold-char" to i64)], align 8
@.str.proc.188 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.189 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.188, ptr null, i64 0 }
@.str.proc.190 = private unnamed_addr constant [14 x i8] c"rd-fold-token\00"
@.proc.191 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.190, ptr null, i64 0 }
@"clo.emit.internal:code:rd-fold-token" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-fold-token" to i64)], align 8
@.str.proc.192 = private unnamed_addr constant [8 x i8] c"rd-atom\00"
@.proc.193 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.192, ptr null, i64 0 }
@.str.sym.194 = private unnamed_addr constant [14 x i8] c"rd-unexpected\00"
@.sym.slot.195 = private global i64 0, align 8
@"clo.emit.internal:code:rd-atom" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-atom" to i64)], align 8
@.str.proc.196 = private unnamed_addr constant [12 x i8] c"rd-token-at\00"
@.proc.197 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.196, ptr null, i64 0 }
@.str.lit.198 = private unnamed_addr constant [1 x i8] c"\00"
@.str.obj.199 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 0, i64 0, ptr @.str.lit.198, ptr null }, align 8
@"clo.emit.internal:code:rd-token-at" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-token-at" to i64)], align 8
@.str.proc.200 = private unnamed_addr constant [13 x i8] c"rd-hex-digit\00"
@.proc.201 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.200, ptr null, i64 0 }
@"clo.emit.internal:code:rd-hex-digit" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-hex-digit" to i64)], align 8
@.str.proc.202 = private unnamed_addr constant [14 x i8] c"rd-hex-digit?\00"
@.proc.203 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.202, ptr null, i64 0 }
@"clo.emit.internal:code:rd-hex-digit?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-hex-digit?" to i64)], align 8
@.str.proc.204 = private unnamed_addr constant [7 x i8] c"rd-hex\00"
@.proc.205 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.204, ptr null, i64 0 }
@"clo.emit.internal:code:rd-hex" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-hex" to i64)], align 8
@.str.proc.206 = private unnamed_addr constant [11 x i8] c"rd-str-esc\00"
@.proc.207 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.206, ptr null, i64 0 }
@"clo.emit.internal:code:rd-str-esc" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-str-esc" to i64)], align 8
@.str.proc.208 = private unnamed_addr constant [13 x i8] c"rd-intraline\00"
@.proc.209 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.208, ptr null, i64 0 }
@"clo.emit.internal:code:rd-intraline" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-intraline" to i64)], align 8
@.str.proc.210 = private unnamed_addr constant [21 x i8] c"rd-line-continuation\00"
@.proc.211 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.210, ptr null, i64 0 }
@"clo.emit.internal:code:rd-line-continuation" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-line-continuation" to i64)], align 8
@.str.proc.212 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.213 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.212, ptr null, i64 0 }
@.str.sym.214 = private unnamed_addr constant [23 x i8] c"rd-unterminated-string\00"
@.sym.slot.215 = private global i64 0, align 8
@.str.proc.216 = private unnamed_addr constant [10 x i8] c"rd-string\00"
@.proc.217 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.216, ptr null, i64 0 }
@"clo.emit.internal:code:rd-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-string" to i64)], align 8
@.str.proc.218 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.219 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.218, ptr null, i64 0 }
@.str.proc.220 = private unnamed_addr constant [14 x i8] c"rd-label-find\00"
@.proc.221 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.220, ptr null, i64 0 }
@"clo.emit.internal:code:rd-label-find" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-label-find" to i64)], align 8
@.str.proc.222 = private unnamed_addr constant [14 x i8] c"rd-label-add!\00"
@.proc.223 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.222, ptr null, i64 0 }
@.str.sym.224 = private unnamed_addr constant [8 x i8] c"pending\00"
@.sym.slot.225 = private global i64 0, align 8
@"clo.emit.internal:code:rd-label-add!" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-label-add!" to i64)], align 8
@.str.proc.226 = private unnamed_addr constant [15 x i8] c"rd-placeholder\00"
@.proc.227 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.226, ptr null, i64 0 }
@"clo.emit.internal:code:rd-placeholder" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-placeholder" to i64)], align 8
@.str.proc.228 = private unnamed_addr constant [16 x i8] c"rd-placeholder?\00"
@.proc.229 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.228, ptr null, i64 0 }
@"clo.emit.internal:code:rd-placeholder?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-placeholder?" to i64)], align 8
@.str.proc.230 = private unnamed_addr constant [21 x i8] c"rd-placeholder-entry\00"
@.proc.231 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.230, ptr null, i64 0 }
@"clo.emit.internal:code:rd-placeholder-entry" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-placeholder-entry" to i64)], align 8
@.str.proc.232 = private unnamed_addr constant [9 x i8] c"rd-seen?\00"
@.proc.233 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.232, ptr null, i64 0 }
@"clo.emit.internal:code:rd-seen?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-seen?" to i64)], align 8
@.str.proc.234 = private unnamed_addr constant [14 x i8] c"rd-label-scan\00"
@.proc.235 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.234, ptr null, i64 0 }
@"clo.emit.internal:code:rd-label-scan" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-label-scan" to i64)], align 8
@.str.proc.236 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.237 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.236, ptr null, i64 0 }
@.str.proc.238 = private unnamed_addr constant [11 x i8] c"rd-resolve\00"
@.proc.239 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.238, ptr null, i64 0 }
@"clo.emit.internal:code:rd-resolve" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-resolve" to i64)], align 8
@.str.proc.240 = private unnamed_addr constant [10 x i8] c"rd-finish\00"
@.proc.241 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.240, ptr null, i64 0 }
@"clo.emit.internal:code:rd-finish" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-finish" to i64)], align 8
@.str.proc.242 = private unnamed_addr constant [9 x i8] c"rd-label\00"
@.proc.243 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.242, ptr null, i64 0 }
@.str.sym.244 = private unnamed_addr constant [9 x i8] c"rd-label\00"
@.sym.slot.245 = private global i64 0, align 8
@.str.sym.246 = private unnamed_addr constant [19 x i8] c"rd-label-duplicate\00"
@.sym.slot.247 = private global i64 0, align 8
@.str.sym.248 = private unnamed_addr constant [14 x i8] c"rd-label-self\00"
@.sym.slot.249 = private global i64 0, align 8
@.str.sym.250 = private unnamed_addr constant [5 x i8] c"done\00"
@.sym.slot.251 = private global i64 0, align 8
@.str.sym.252 = private unnamed_addr constant [20 x i8] c"rd-label-unresolved\00"
@.sym.slot.253 = private global i64 0, align 8
@"clo.emit.internal:code:rd-label" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-label" to i64)], align 8
@.str.proc.254 = private unnamed_addr constant [8 x i8] c"rd-hash\00"
@.proc.255 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.254, ptr null, i64 0 }
@.str.sym.256 = private unnamed_addr constant [7 x i8] c"rd-eof\00"
@.sym.slot.257 = private global i64 0, align 8
@.str.lit.258 = private unnamed_addr constant [2 x i8] c"t\00"
@.str.obj.259 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 1, i64 1, ptr @.str.lit.258, ptr null }, align 8
@.str.lit.260 = private unnamed_addr constant [5 x i8] c"true\00"
@.str.obj.261 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 4, i64 4, ptr @.str.lit.260, ptr null }, align 8
@.str.lit.262 = private unnamed_addr constant [2 x i8] c"f\00"
@.str.obj.263 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 1, i64 1, ptr @.str.lit.262, ptr null }, align 8
@.str.lit.264 = private unnamed_addr constant [6 x i8] c"false\00"
@.str.obj.265 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 5, i64 5, ptr @.str.lit.264, ptr null }, align 8
@.str.sym.266 = private unnamed_addr constant [14 x i8] c"rd-hash-token\00"
@.sym.slot.267 = private global i64 0, align 8
@"clo.emit.internal:code:rd-hash" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-hash" to i64)], align 8
@.str.proc.268 = private unnamed_addr constant [13 x i8] c"rd-char-name\00"
@.proc.269 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.268, ptr null, i64 0 }
@.str.lit.270 = private unnamed_addr constant [6 x i8] c"alarm\00"
@.str.obj.271 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 5, i64 5, ptr @.str.lit.270, ptr null }, align 8
@.str.lit.272 = private unnamed_addr constant [10 x i8] c"backspace\00"
@.str.obj.273 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 9, i64 9, ptr @.str.lit.272, ptr null }, align 8
@.str.lit.274 = private unnamed_addr constant [7 x i8] c"delete\00"
@.str.obj.275 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 6, i64 6, ptr @.str.lit.274, ptr null }, align 8
@.str.lit.276 = private unnamed_addr constant [7 x i8] c"escape\00"
@.str.obj.277 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 6, i64 6, ptr @.str.lit.276, ptr null }, align 8
@.str.lit.278 = private unnamed_addr constant [8 x i8] c"newline\00"
@.str.obj.279 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 7, i64 7, ptr @.str.lit.278, ptr null }, align 8
@.str.lit.280 = private unnamed_addr constant [5 x i8] c"null\00"
@.str.obj.281 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 4, i64 4, ptr @.str.lit.280, ptr null }, align 8
@.str.lit.282 = private unnamed_addr constant [7 x i8] c"return\00"
@.str.obj.283 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 6, i64 6, ptr @.str.lit.282, ptr null }, align 8
@.str.lit.284 = private unnamed_addr constant [6 x i8] c"space\00"
@.str.obj.285 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 5, i64 5, ptr @.str.lit.284, ptr null }, align 8
@.str.lit.286 = private unnamed_addr constant [4 x i8] c"tab\00"
@.str.obj.287 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 3, i64 3, ptr @.str.lit.286, ptr null }, align 8
@.str.lit.288 = private unnamed_addr constant [4 x i8] c"nul\00"
@.str.obj.289 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 3, i64 3, ptr @.str.lit.288, ptr null }, align 8
@.str.lit.290 = private unnamed_addr constant [8 x i8] c"altmode\00"
@.str.obj.291 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 7, i64 7, ptr @.str.lit.290, ptr null }, align 8
@.str.lit.292 = private unnamed_addr constant [4 x i8] c"esc\00"
@.str.obj.293 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 3, i64 3, ptr @.str.lit.292, ptr null }, align 8
@.str.lit.294 = private unnamed_addr constant [5 x i8] c"page\00"
@.str.obj.295 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 4, i64 4, ptr @.str.lit.294, ptr null }, align 8
@"clo.emit.internal:code:rd-char-name" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-char-name" to i64)], align 8
@.str.proc.296 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.297 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.296, ptr null, i64 0 }
@.str.proc.298 = private unnamed_addr constant [12 x i8] c"rd-char-hex\00"
@.proc.299 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.298, ptr null, i64 0 }
@"clo.emit.internal:code:rd-char-hex" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-char-hex" to i64)], align 8
@.str.proc.300 = private unnamed_addr constant [8 x i8] c"rd-char\00"
@.proc.301 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.300, ptr null, i64 0 }
@.str.sym.302 = private unnamed_addr constant [13 x i8] c"rd-char-name\00"
@.sym.slot.303 = private global i64 0, align 8
@"clo.emit.internal:code:rd-char" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-char" to i64)], align 8
@.str.proc.304 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.305 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.304, ptr null, i64 0 }
@.str.sym.306 = private unnamed_addr constant [7 x i8] c"rd-bar\00"
@.sym.slot.307 = private global i64 0, align 8
@.str.proc.308 = private unnamed_addr constant [7 x i8] c"rd-bar\00"
@.proc.309 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.308, ptr null, i64 0 }
@"clo.emit.internal:code:rd-bar" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-bar" to i64)], align 8
@.str.proc.310 = private unnamed_addr constant [9 x i8] c"rd-quote\00"
@.proc.311 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.310, ptr null, i64 0 }
@.str.sym.312 = private unnamed_addr constant [6 x i8] c"quote\00"
@.sym.slot.313 = private global i64 0, align 8
@"clo.emit.internal:code:rd-quote" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-quote" to i64)], align 8
@.str.proc.314 = private unnamed_addr constant [9 x i8] c"rd-quasi\00"
@.proc.315 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.314, ptr null, i64 0 }
@.str.sym.316 = private unnamed_addr constant [11 x i8] c"quasiquote\00"
@.sym.slot.317 = private global i64 0, align 8
@"clo.emit.internal:code:rd-quasi" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-quasi" to i64)], align 8
@.str.proc.318 = private unnamed_addr constant [11 x i8] c"rd-unquote\00"
@.proc.319 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.318, ptr null, i64 0 }
@.str.sym.320 = private unnamed_addr constant [17 x i8] c"unquote-splicing\00"
@.sym.slot.321 = private global i64 0, align 8
@.str.sym.322 = private unnamed_addr constant [8 x i8] c"unquote\00"
@.sym.slot.323 = private global i64 0, align 8
@"clo.emit.internal:code:rd-unquote" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-unquote" to i64)], align 8
@.str.proc.324 = private unnamed_addr constant [8 x i8] c"rd-dot?\00"
@.proc.325 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.324, ptr null, i64 0 }
@"clo.emit.internal:code:rd-dot?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-dot?" to i64)], align 8
@.str.proc.326 = private unnamed_addr constant [18 x i8] c"rd-append-reverse\00"
@.proc.327 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.326, ptr null, i64 0 }
@"clo.emit.internal:code:rd-append-reverse" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-append-reverse" to i64)], align 8
@.str.proc.328 = private unnamed_addr constant [18 x i8] c"rd-datum-comment?\00"
@.proc.329 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.328, ptr null, i64 0 }
@"clo.emit.internal:code:rd-datum-comment?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-datum-comment?" to i64)], align 8
@.str.proc.330 = private unnamed_addr constant [8 x i8] c"rd-list\00"
@.proc.331 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.330, ptr null, i64 0 }
@.str.sym.332 = private unnamed_addr constant [17 x i8] c"rd-block-comment\00"
@.sym.slot.333 = private global i64 0, align 8
@.str.sym.334 = private unnamed_addr constant [21 x i8] c"rd-unterminated-list\00"
@.sym.slot.335 = private global i64 0, align 8
@"clo.emit.internal:code:rd-list" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-list" to i64)], align 8
@.str.proc.336 = private unnamed_addr constant [14 x i8] c"rd-list-close\00"
@.proc.337 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.336, ptr null, i64 0 }
@"clo.emit.internal:code:rd-list-close" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-list-close" to i64)], align 8
@.str.proc.338 = private unnamed_addr constant [9 x i8] c"rd-datum\00"
@.proc.339 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.338, ptr null, i64 0 }
@"clo.emit.internal:code:rd-datum" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:rd-datum" to i64)], align 8
@.str.proc.340 = private unnamed_addr constant [10 x i8] c"%port-rtd\00"
@.proc.341 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.340, ptr null, i64 0 }
@.str.lit.342 = private unnamed_addr constant [5 x i8] c"port\00"
@.str.obj.343 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 4, i64 4, ptr @.str.lit.342, ptr null }, align 8
@"clo.emit.internal:code:%port-rtd" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:%port-rtd" to i64)], align 8
@.str.proc.344 = private unnamed_addr constant [11 x i8] c"%make-port\00"
@.proc.345 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.344, ptr null, i64 0 }
@"clo.emit.internal:code:%make-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:%make-port" to i64)], align 8
@.str.proc.346 = private unnamed_addr constant [18 x i8] c"%make-binary-port\00"
@.proc.347 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.346, ptr null, i64 0 }
@"clo.emit.internal:code:%make-binary-port" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:%make-binary-port" to i64)], align 8
@.str.proc.348 = private unnamed_addr constant [10 x i8] c"%port-buf\00"
@.proc.349 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.348, ptr null, i64 0 }
@"clo.emit.internal:code:%port-buf" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:%port-buf" to i64)], align 8
@.str.proc.350 = private unnamed_addr constant [11 x i8] c"%port-more\00"
@.proc.351 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.350, ptr null, i64 0 }
@"clo.emit.internal:code:%port-more" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:%port-more" to i64)], align 8
@.str.proc.352 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.353 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.352, ptr null, i64 0 }
@.str.proc.354 = private unnamed_addr constant [13 x i8] c"%file-source\00"
@.proc.355 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.354, ptr null, i64 0 }
@"clo.emit.internal:code:%file-source" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:%file-source" to i64)], align 8
@.str.proc.356 = private unnamed_addr constant [15 x i8] c"%port-compact!\00"
@.proc.357 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.356, ptr null, i64 0 }
@"clo.emit.internal:code:%port-compact!" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.internal:code:%port-compact!" to i64)], align 8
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
@"emit.internal:rd-more" = global i64 0
@"emit.internal:rd-set-more!" = global i64 0
@"emit.internal:rd-refill" = global i64 0
@"emit.internal:rd-view-past" = global i64 0
@"emit.internal:rd-latest" = global i64 0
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
@"emit.internal:%port-more" = global i64 0
@"emit.internal:%file-source" = global i64 0
@"emit.internal:%port-compact!" = global i64 0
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
  %t127 = call i64 @rt_flonum_p(i64 %a1)
  %t128 = icmp ne i64 %t127, 1
  br i1 %t128, label %loopinit29, label %loopgeneric31
loopinit29:
  %t132 = and i64 %a1, -8
  %t133 = inttoptr i64 %t132 to ptr
  %t134 = getelementptr i64, ptr %t133, i64 1
  %t135 = load double, ptr %t134
  br label %floloop30
floloop30:
  %t129 = phi i64 [ %a0, %loopinit29 ], [ %t141, %looparithdone41 ]
  %t130 = phi double [ %t135, %loopinit29 ], [ %t162, %looparithdone41 ]
  %t131 = phi i64 [ %a1, %loopinit29 ], [ 0, %looparithdone41 ]
  %t136 = call i64 @rt_null_p(i64 %t129)
  %t137 = icmp ne i64 %t136, 1
  br i1 %t137, label %then32, label %else33
then32:
  %t138 = icmp eq i64 %t131, 0
  br i1 %t138, label %loopbox34, label %loopboxed35
loopbox34:
  %t139 = call i64 @rt_make_flonum(double %t130)
  br label %loopboxed35
loopboxed35:
  %t140 = phi i64 [ %t131, %then32 ], [ %t139, %loopbox34 ]
  ret i64 %t140
else33:
  %t141 = call i64 @rt_cdr(i64 %t129)
  %t142 = call i64 @rt_flonum_p(i64 8)
  %t143 = icmp ne i64 %t142, 1
  br i1 %t143, label %loopoperandflo36, label %loopoperandtag37
loopoperandflo36:
  %t144 = and i64 8, -8
  %t145 = inttoptr i64 %t144 to ptr
  %t146 = getelementptr i64, ptr %t145, i64 1
  %t147 = load double, ptr %t146
  br label %looparith40
loopoperandtag37:
  %t148 = and i64 8, 7
  %t149 = icmp eq i64 %t148, 0
  br i1 %t149, label %loopoperandfix38, label %loopoperandslow39
loopoperandfix38:
  %t150 = ashr i64 8, 3
  %t151 = sitofp i64 %t150 to double
  br label %looparith40
looparith40:
  %t152 = phi double [ %t147, %loopoperandflo36 ], [ %t151, %loopoperandfix38 ]
  %t153 = fadd double %t130, %t152
  br label %looparithdone41
loopoperandslow39:
  %t154 = icmp eq i64 %t131, 0
  br i1 %t154, label %loopbox42, label %loopboxed43
loopbox42:
  %t155 = call i64 @rt_make_flonum(double %t130)
  br label %loopboxed43
loopboxed43:
  %t156 = phi i64 [ %t131, %loopoperandslow39 ], [ %t155, %loopbox42 ]
  %t157 = call i64 @rt_add(i64 %t156, i64 8)
  %t158 = and i64 %t157, -8
  %t159 = inttoptr i64 %t158 to ptr
  %t160 = getelementptr i64, ptr %t159, i64 1
  %t161 = load double, ptr %t160
  br label %looparithdone41
looparithdone41:
  %t162 = phi double [ %t153, %looparith40 ], [ %t161, %loopboxed43 ]
  br label %floloop30
loopgeneric31:
  %t163 = call i64 @rt_null_p(i64 %a0)
  %t164 = icmp ne i64 %t163, 1
  br i1 %t164, label %then44, label %else45
then44:
  ret i64 %a1
else45:
  %t165 = call i64 @rt_cdr(i64 %a0)
  %t166 = or i64 %a1, 8
  %t167 = and i64 %t166, 7
  %t168 = icmp eq i64 %t167, 0
  br i1 %t168, label %fixfast46, label %fixslow47
fixfast46:
  %t169 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t170 = extractvalue {i64, i1} %t169, 0
  %t171 = extractvalue {i64, i1} %t169, 1
  br i1 %t171, label %fixslow47, label %fixmerge48
fixslow47:
  %t172 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge48
fixmerge48:
  %t173 = phi i64 [ %t170, %fixfast46 ], [ %t172, %fixslow47 ]
  %t174 = musttail call fastcc i64 @"emit.internal:code_475"(i64 %self, i64 2, i64 %t165, i64 %t173, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t174
}

define fastcc i64 @"emit.internal:code:length"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t175 = icmp eq i64 %argc, 1
  br i1 %t175, label %argok50, label %arityerr49
arityerr49:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.29)
  unreachable
argok50:
  %t176 = ptrtoint ptr @"clo.emit.internal:code_475" to i64
  %t177 = or i64 %t176, 4
  %t178 = musttail call fastcc i64 @"emit.internal:code_475"(i64 %t177, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t178
}

define fastcc i64 @"emit.internal:code_482"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t182 = icmp eq i64 %argc, 2
  br i1 %t182, label %argok52, label %arityerr51
arityerr51:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.31)
  unreachable
argok52:
  %t183 = call i64 @rt_null_p(i64 %a0)
  %t184 = icmp ne i64 %t183, 1
  br i1 %t184, label %then53, label %else54
then53:
  ret i64 %a1
else54:
  %t185 = call i64 @rt_cdr(i64 %a0)
  %t186 = call i64 @rt_car(i64 %a0)
  %t187 = call i64 @rt_cons(i64 %t186, i64 %a1)
  %t188 = musttail call fastcc i64 @"emit.internal:code_482"(i64 %self, i64 2, i64 %t185, i64 %t187, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t188
}

define fastcc i64 @"emit.internal:code:reverse"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t189 = icmp eq i64 %argc, 1
  br i1 %t189, label %argok56, label %arityerr55
arityerr55:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.33)
  unreachable
argok56:
  %t190 = ptrtoint ptr @"clo.emit.internal:code_482" to i64
  %t191 = or i64 %t190, 4
  %t192 = musttail call fastcc i64 @"emit.internal:code_482"(i64 %t191, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t192
}

define fastcc i64 @"emit.internal:code:filter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t196 = icmp eq i64 %argc, 2
  br i1 %t196, label %argok58, label %arityerr57
arityerr57:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.35)
  unreachable
argok58:
  %t197 = call i64 @rt_null_p(i64 %a1)
  %t198 = icmp ne i64 %t197, 1
  br i1 %t198, label %then59, label %else60
then59:
  ret i64 2
else60:
  %t199 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t200 = and i64 %a0, -8
  %t201 = inttoptr i64 %t200 to ptr
  %t202 = load i64, ptr %t201
  %t203 = inttoptr i64 %t202 to ptr
  %t204 = call fastcc i64%t203(i64 %a0, i64 1, i64 %t199, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t205 = icmp ne i64 %t204, 1
  br i1 %t205, label %then61, label %else62
then61:
  %t206 = call i64 @rt_car(i64 %a1)
  %t207 = call i64 @rt_cdr(i64 %a1)
  %t208 = load i64, ptr @"emit.internal:filter"
  call void @rt_check_callable(i64 %t208)
  %t209 = and i64 %t208, -8
  %t210 = inttoptr i64 %t209 to ptr
  %t211 = load i64, ptr %t210
  %t212 = inttoptr i64 %t211 to ptr
  %t213 = call fastcc i64%t212(i64 %t208, i64 2, i64 %a0, i64 %t207, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t214 = call i64 @rt_cons(i64 %t206, i64 %t213)
  ret i64 %t214
else62:
  %t215 = call i64 @rt_cdr(i64 %a1)
  %t216 = load i64, ptr @"emit.internal:filter"
  call void @rt_check_callable(i64 %t216)
  %t217 = and i64 %t216, -8
  %t218 = inttoptr i64 %t217 to ptr
  %t219 = load i64, ptr %t218
  %t220 = inttoptr i64 %t219 to ptr
  %t221 = musttail call fastcc i64 %t220(i64 %t216, i64 2, i64 %a0, i64 %t215, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t221
}

define fastcc i64 @"emit.internal:code:fold-right"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t225 = icmp eq i64 %argc, 3
  br i1 %t225, label %argok64, label %arityerr63
arityerr63:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.37)
  unreachable
argok64:
  %t226 = call i64 @rt_null_p(i64 %a2)
  %t227 = icmp ne i64 %t226, 1
  br i1 %t227, label %then65, label %else66
then65:
  ret i64 %a1
else66:
  %t228 = call i64 @rt_car(i64 %a2)
  %t229 = call i64 @rt_cdr(i64 %a2)
  %t230 = load i64, ptr @"emit.internal:fold-right"
  call void @rt_check_callable(i64 %t230)
  %t231 = and i64 %t230, -8
  %t232 = inttoptr i64 %t231 to ptr
  %t233 = load i64, ptr %t232
  %t234 = inttoptr i64 %t233 to ptr
  %t235 = call fastcc i64%t234(i64 %t230, i64 3, i64 %a0, i64 %a1, i64 %t229, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  call void @rt_check_callable(i64 %a0)
  %t236 = and i64 %a0, -8
  %t237 = inttoptr i64 %t236 to ptr
  %t238 = load i64, ptr %t237
  %t239 = inttoptr i64 %t238 to ptr
  %t240 = musttail call fastcc i64 %t239(i64 %a0, i64 2, i64 %t228, i64 %t235, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t240
}

define fastcc i64 @"emit.internal:code:cadddr"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t244 = icmp eq i64 %argc, 1
  br i1 %t244, label %argok68, label %arityerr67
arityerr67:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.39)
  unreachable
argok68:
  %t245 = load i64, ptr @"emit.internal:cdddr"
  call void @rt_check_callable(i64 %t245)
  %t246 = and i64 %t245, -8
  %t247 = inttoptr i64 %t246 to ptr
  %t248 = load i64, ptr %t247
  %t249 = inttoptr i64 %t248 to ptr
  %t250 = call fastcc i64%t249(i64 %t245, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t251 = call i64 @rt_car(i64 %t250)
  ret i64 %t251
}

define fastcc i64 @"emit.internal:code_500"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t255 = icmp eq i64 %argc, 2
  br i1 %t255, label %argok70, label %arityerr69
arityerr69:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.41)
  unreachable
argok70:
  %t256 = and i64 %self, -8
  %t257 = inttoptr i64 %t256 to ptr
  %t258 = getelementptr i64, ptr %t257, i64 1
  %t259 = load i64, ptr %t258
  %t260 = or i64 %a0, %t259
  %t261 = and i64 %t260, 7
  %t262 = icmp eq i64 %t261, 0
  br i1 %t262, label %fixfast71, label %fixslow72
fixfast71:
  %t263 = icmp eq i64 %a0, %t259
  %t264 = select i1 %t263, i64 257, i64 1
  br label %fixmerge73
fixslow72:
  %t265 = call i64 @rt_num_eq(i64 %a0, i64 %t259)
  br label %fixmerge73
fixmerge73:
  %t266 = phi i64 [ %t264, %fixfast71 ], [ %t265, %fixslow72 ]
  %t267 = icmp ne i64 %t266, 1
  br i1 %t267, label %then74, label %else75
then74:
  %t268 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t268)
  %t269 = and i64 %t268, -8
  %t270 = inttoptr i64 %t269 to ptr
  %t271 = load i64, ptr %t270
  %t272 = inttoptr i64 %t271 to ptr
  %t273 = musttail call fastcc i64 %t272(i64 %t268, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t273
else75:
  %t274 = or i64 %a0, 8
  %t275 = and i64 %t274, 7
  %t276 = icmp eq i64 %t275, 0
  br i1 %t276, label %fixfast76, label %fixslow77
fixfast76:
  %t277 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t278 = extractvalue {i64, i1} %t277, 0
  %t279 = extractvalue {i64, i1} %t277, 1
  br i1 %t279, label %fixslow77, label %fixmerge78
fixslow77:
  %t280 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge78
fixmerge78:
  %t281 = phi i64 [ %t278, %fixfast76 ], [ %t280, %fixslow77 ]
  %t282 = call i64 @rt_cons(i64 %a0, i64 %a1)
  %t283 = musttail call fastcc i64 @"emit.internal:code_500"(i64 %self, i64 2, i64 %t281, i64 %t282, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t283
}

define fastcc i64 @"emit.internal:code:iota"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t284 = icmp eq i64 %argc, 1
  br i1 %t284, label %argok80, label %arityerr79
arityerr79:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.43)
  unreachable
argok80:
  %t285 = call ptr @rt_alloc_words(i64 3)
  %t286 = ptrtoint ptr %t285 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_500" to i64), ptr %t285
  %t287 = or i64 %t286, 4
  %t288 = getelementptr i64, ptr %t285, i64 1
  store i64 %a0, ptr %t288
  %t289 = getelementptr i64, ptr %t285, i64 2
  store i64 %t287, ptr %t289
  %t290 = musttail call fastcc i64 @"emit.internal:code_500"(i64 %t287, i64 2, i64 0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t290
}

define fastcc i64 @"emit.internal:code:void"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t294 = icmp eq i64 %argc, 0
  br i1 %t294, label %argok82, label %arityerr81
arityerr81:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.45)
  unreachable
argok82:
  %t295 = icmp ne i64 1, 1
  br i1 %t295, label %then83, label %else84
then83:
  ret i64 1
else84:
  ret i64 17
}

define fastcc i64 @"emit.internal:code:%digit-in-radix"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t299 = icmp eq i64 %argc, 2
  br i1 %t299, label %argok86, label %arityerr85
arityerr85:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.47)
  unreachable
argok86:
  %t300 = call i64 @rt_char_to_integer(i64 %a0)
  %t301 = or i64 376, %t300
  %t302 = and i64 %t301, 7
  %t303 = icmp eq i64 %t302, 0
  br i1 %t303, label %fixfast87, label %fixslow88
fixfast87:
  %t304 = icmp slt i64 376, %t300
  %t305 = select i1 %t304, i64 257, i64 1
  br label %fixmerge89
fixslow88:
  %t306 = call i64 @rt_lt(i64 376, i64 %t300)
  br label %fixmerge89
fixmerge89:
  %t307 = phi i64 [ %t305, %fixfast87 ], [ %t306, %fixslow88 ]
  %t308 = icmp ne i64 %t307, 1
  br i1 %t308, label %then90, label %else91
then90:
  %t309 = or i64 %t300, 464
  %t310 = and i64 %t309, 7
  %t311 = icmp eq i64 %t310, 0
  br i1 %t311, label %fixfast93, label %fixslow94
fixfast93:
  %t312 = icmp slt i64 %t300, 464
  %t313 = select i1 %t312, i64 257, i64 1
  br label %fixmerge95
fixslow94:
  %t314 = call i64 @rt_lt(i64 %t300, i64 464)
  br label %fixmerge95
fixmerge95:
  %t315 = phi i64 [ %t313, %fixfast93 ], [ %t314, %fixslow94 ]
  br label %merge92
else91:
  br label %merge92
merge92:
  %t316 = phi i64 [ %t315, %fixmerge95 ], [ 1, %else91 ]
  %t317 = icmp ne i64 %t316, 1
  br i1 %t317, label %then96, label %else97
then96:
  %t318 = or i64 %t300, 384
  %t319 = and i64 %t318, 7
  %t320 = icmp eq i64 %t319, 0
  br i1 %t320, label %fixfast99, label %fixslow100
fixfast99:
  %t321 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t300, i64 384)
  %t322 = extractvalue {i64, i1} %t321, 0
  %t323 = extractvalue {i64, i1} %t321, 1
  br i1 %t323, label %fixslow100, label %fixmerge101
fixslow100:
  %t324 = call i64 @rt_sub(i64 %t300, i64 384)
  br label %fixmerge101
fixmerge101:
  %t325 = phi i64 [ %t322, %fixfast99 ], [ %t324, %fixslow100 ]
  br label %merge98
else97:
  %t326 = or i64 768, %t300
  %t327 = and i64 %t326, 7
  %t328 = icmp eq i64 %t327, 0
  br i1 %t328, label %fixfast102, label %fixslow103
fixfast102:
  %t329 = icmp slt i64 768, %t300
  %t330 = select i1 %t329, i64 257, i64 1
  br label %fixmerge104
fixslow103:
  %t331 = call i64 @rt_lt(i64 768, i64 %t300)
  br label %fixmerge104
fixmerge104:
  %t332 = phi i64 [ %t330, %fixfast102 ], [ %t331, %fixslow103 ]
  %t333 = icmp ne i64 %t332, 1
  br i1 %t333, label %then105, label %else106
then105:
  %t334 = or i64 %t300, 984
  %t335 = and i64 %t334, 7
  %t336 = icmp eq i64 %t335, 0
  br i1 %t336, label %fixfast108, label %fixslow109
fixfast108:
  %t337 = icmp slt i64 %t300, 984
  %t338 = select i1 %t337, i64 257, i64 1
  br label %fixmerge110
fixslow109:
  %t339 = call i64 @rt_lt(i64 %t300, i64 984)
  br label %fixmerge110
fixmerge110:
  %t340 = phi i64 [ %t338, %fixfast108 ], [ %t339, %fixslow109 ]
  br label %merge107
else106:
  br label %merge107
merge107:
  %t341 = phi i64 [ %t340, %fixmerge110 ], [ 1, %else106 ]
  %t342 = icmp ne i64 %t341, 1
  br i1 %t342, label %then111, label %else112
then111:
  %t343 = or i64 %t300, 696
  %t344 = and i64 %t343, 7
  %t345 = icmp eq i64 %t344, 0
  br i1 %t345, label %fixfast114, label %fixslow115
fixfast114:
  %t346 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t300, i64 696)
  %t347 = extractvalue {i64, i1} %t346, 0
  %t348 = extractvalue {i64, i1} %t346, 1
  br i1 %t348, label %fixslow115, label %fixmerge116
fixslow115:
  %t349 = call i64 @rt_sub(i64 %t300, i64 696)
  br label %fixmerge116
fixmerge116:
  %t350 = phi i64 [ %t347, %fixfast114 ], [ %t349, %fixslow115 ]
  br label %merge113
else112:
  %t351 = or i64 512, %t300
  %t352 = and i64 %t351, 7
  %t353 = icmp eq i64 %t352, 0
  br i1 %t353, label %fixfast117, label %fixslow118
fixfast117:
  %t354 = icmp slt i64 512, %t300
  %t355 = select i1 %t354, i64 257, i64 1
  br label %fixmerge119
fixslow118:
  %t356 = call i64 @rt_lt(i64 512, i64 %t300)
  br label %fixmerge119
fixmerge119:
  %t357 = phi i64 [ %t355, %fixfast117 ], [ %t356, %fixslow118 ]
  %t358 = icmp ne i64 %t357, 1
  br i1 %t358, label %then120, label %else121
then120:
  %t359 = or i64 %t300, 728
  %t360 = and i64 %t359, 7
  %t361 = icmp eq i64 %t360, 0
  br i1 %t361, label %fixfast123, label %fixslow124
fixfast123:
  %t362 = icmp slt i64 %t300, 728
  %t363 = select i1 %t362, i64 257, i64 1
  br label %fixmerge125
fixslow124:
  %t364 = call i64 @rt_lt(i64 %t300, i64 728)
  br label %fixmerge125
fixmerge125:
  %t365 = phi i64 [ %t363, %fixfast123 ], [ %t364, %fixslow124 ]
  br label %merge122
else121:
  br label %merge122
merge122:
  %t366 = phi i64 [ %t365, %fixmerge125 ], [ 1, %else121 ]
  %t367 = icmp ne i64 %t366, 1
  br i1 %t367, label %then126, label %else127
then126:
  %t368 = or i64 %t300, 440
  %t369 = and i64 %t368, 7
  %t370 = icmp eq i64 %t369, 0
  br i1 %t370, label %fixfast129, label %fixslow130
fixfast129:
  %t371 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t300, i64 440)
  %t372 = extractvalue {i64, i1} %t371, 0
  %t373 = extractvalue {i64, i1} %t371, 1
  br i1 %t373, label %fixslow130, label %fixmerge131
fixslow130:
  %t374 = call i64 @rt_sub(i64 %t300, i64 440)
  br label %fixmerge131
fixmerge131:
  %t375 = phi i64 [ %t372, %fixfast129 ], [ %t374, %fixslow130 ]
  br label %merge128
else127:
  br label %merge128
merge128:
  %t376 = phi i64 [ %t375, %fixmerge131 ], [ 792, %else127 ]
  br label %merge113
merge113:
  %t377 = phi i64 [ %t350, %fixmerge116 ], [ %t376, %merge128 ]
  br label %merge98
merge98:
  %t378 = phi i64 [ %t325, %fixmerge101 ], [ %t377, %merge113 ]
  %t379 = or i64 %t378, %a1
  %t380 = and i64 %t379, 7
  %t381 = icmp eq i64 %t380, 0
  br i1 %t381, label %fixfast132, label %fixslow133
fixfast132:
  %t382 = icmp slt i64 %t378, %a1
  %t383 = select i1 %t382, i64 257, i64 1
  br label %fixmerge134
fixslow133:
  %t384 = call i64 @rt_lt(i64 %t378, i64 %a1)
  br label %fixmerge134
fixmerge134:
  %t385 = phi i64 [ %t383, %fixfast132 ], [ %t384, %fixslow133 ]
  %t386 = icmp ne i64 %t385, 1
  br i1 %t386, label %then135, label %else136
then135:
  ret i64 %t378
else136:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:%radix-digits"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t390 = icmp eq i64 %argc, 5
  br i1 %t390, label %argok138, label %arityerr137
arityerr137:
  call void @rt_arity_error(i64 5, i64 %argc, ptr @.proc.49)
  unreachable
argok138:
  %t391 = or i64 %a1, %a2
  %t392 = and i64 %t391, 7
  %t393 = icmp eq i64 %t392, 0
  br i1 %t393, label %fixfast139, label %fixslow140
fixfast139:
  %t394 = icmp slt i64 %a1, %a2
  %t395 = select i1 %t394, i64 257, i64 1
  br label %fixmerge141
fixslow140:
  %t396 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge141
fixmerge141:
  %t397 = phi i64 [ %t395, %fixfast139 ], [ %t396, %fixslow140 ]
  %t398 = icmp ne i64 %t397, 1
  br i1 %t398, label %then142, label %else143
then142:
  %t399 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t400 = load i64, ptr @"emit.internal:%digit-in-radix"
  call void @rt_check_callable(i64 %t400)
  %t401 = and i64 %t400, -8
  %t402 = inttoptr i64 %t401 to ptr
  %t403 = load i64, ptr %t402
  %t404 = inttoptr i64 %t403 to ptr
  %t405 = call fastcc i64%t404(i64 %t400, i64 2, i64 %t399, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t406 = icmp ne i64 %t405, 1
  br i1 %t406, label %then144, label %else145
then144:
  %t407 = or i64 %a1, 8
  %t408 = and i64 %t407, 7
  %t409 = icmp eq i64 %t408, 0
  br i1 %t409, label %fixfast146, label %fixslow147
fixfast146:
  %t410 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t411 = extractvalue {i64, i1} %t410, 0
  %t412 = extractvalue {i64, i1} %t410, 1
  br i1 %t412, label %fixslow147, label %fixmerge148
fixslow147:
  %t413 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge148
fixmerge148:
  %t414 = phi i64 [ %t411, %fixfast146 ], [ %t413, %fixslow147 ]
  %t415 = or i64 %a4, %a3
  %t416 = and i64 %t415, 7
  %t417 = icmp eq i64 %t416, 0
  br i1 %t417, label %fixfast149, label %fixslow150
fixfast149:
  %t418 = ashr i64 %a4, 3
  %t419 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t418, i64 %a3)
  %t420 = extractvalue {i64, i1} %t419, 0
  %t421 = extractvalue {i64, i1} %t419, 1
  br i1 %t421, label %fixslow150, label %fixmerge151
fixslow150:
  %t422 = call i64 @rt_mul(i64 %a4, i64 %a3)
  br label %fixmerge151
fixmerge151:
  %t423 = phi i64 [ %t420, %fixfast149 ], [ %t422, %fixslow150 ]
  %t424 = or i64 %t423, %t405
  %t425 = and i64 %t424, 7
  %t426 = icmp eq i64 %t425, 0
  br i1 %t426, label %fixfast152, label %fixslow153
fixfast152:
  %t427 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t423, i64 %t405)
  %t428 = extractvalue {i64, i1} %t427, 0
  %t429 = extractvalue {i64, i1} %t427, 1
  br i1 %t429, label %fixslow153, label %fixmerge154
fixslow153:
  %t430 = call i64 @rt_sub(i64 %t423, i64 %t405)
  br label %fixmerge154
fixmerge154:
  %t431 = phi i64 [ %t428, %fixfast152 ], [ %t430, %fixslow153 ]
  %t432 = load i64, ptr @"emit.internal:%radix-digits"
  call void @rt_check_callable(i64 %t432)
  %t433 = and i64 %t432, -8
  %t434 = inttoptr i64 %t433 to ptr
  %t435 = load i64, ptr %t434
  %t436 = inttoptr i64 %t435 to ptr
  %t437 = musttail call fastcc i64 %t436(i64 %t432, i64 5, i64 %a0, i64 %t414, i64 %a2, i64 %a3, i64 %t431, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t437
else145:
  ret i64 1
else143:
  ret i64 %a4
}

define fastcc i64 @"emit.internal:code:%string->int"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t441 = icmp eq i64 %argc, 2
  br i1 %t441, label %argok156, label %arityerr155
arityerr155:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.51)
  unreachable
argok156:
  %t442 = call i64 @rt_string_length(i64 %a0)
  %t443 = or i64 %t442, 0
  %t444 = and i64 %t443, 7
  %t445 = icmp eq i64 %t444, 0
  br i1 %t445, label %fixfast157, label %fixslow158
fixfast157:
  %t446 = icmp eq i64 %t442, 0
  %t447 = select i1 %t446, i64 257, i64 1
  br label %fixmerge159
fixslow158:
  %t448 = call i64 @rt_num_eq(i64 %t442, i64 0)
  br label %fixmerge159
fixmerge159:
  %t449 = phi i64 [ %t447, %fixfast157 ], [ %t448, %fixslow158 ]
  %t450 = icmp ne i64 %t449, 1
  br i1 %t450, label %then160, label %else161
then160:
  ret i64 1
else161:
  %t451 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t452 = call i64 @rt_char_to_integer(i64 %t451)
  %t453 = or i64 %t452, 360
  %t454 = and i64 %t453, 7
  %t455 = icmp eq i64 %t454, 0
  br i1 %t455, label %fixfast162, label %fixslow163
fixfast162:
  %t456 = icmp eq i64 %t452, 360
  %t457 = select i1 %t456, i64 257, i64 1
  br label %fixmerge164
fixslow163:
  %t458 = call i64 @rt_num_eq(i64 %t452, i64 360)
  br label %fixmerge164
fixmerge164:
  %t459 = phi i64 [ %t457, %fixfast162 ], [ %t458, %fixslow163 ]
  %t460 = icmp ne i64 %t459, 1
  br i1 %t460, label %then165, label %else166
then165:
  %t461 = or i64 8, %t442
  %t462 = and i64 %t461, 7
  %t463 = icmp eq i64 %t462, 0
  br i1 %t463, label %fixfast167, label %fixslow168
fixfast167:
  %t464 = icmp slt i64 8, %t442
  %t465 = select i1 %t464, i64 257, i64 1
  br label %fixmerge169
fixslow168:
  %t466 = call i64 @rt_lt(i64 8, i64 %t442)
  br label %fixmerge169
fixmerge169:
  %t467 = phi i64 [ %t465, %fixfast167 ], [ %t466, %fixslow168 ]
  %t468 = icmp ne i64 %t467, 1
  br i1 %t468, label %then170, label %else171
then170:
  %t469 = load i64, ptr @"emit.internal:%radix-digits"
  call void @rt_check_callable(i64 %t469)
  %t470 = and i64 %t469, -8
  %t471 = inttoptr i64 %t470 to ptr
  %t472 = load i64, ptr %t471
  %t473 = inttoptr i64 %t472 to ptr
  %t474 = musttail call fastcc i64 %t473(i64 %t469, i64 5, i64 %a0, i64 8, i64 %t442, i64 %a1, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t474
else171:
  ret i64 1
else166:
  %t475 = or i64 %t452, 344
  %t476 = and i64 %t475, 7
  %t477 = icmp eq i64 %t476, 0
  br i1 %t477, label %fixfast172, label %fixslow173
fixfast172:
  %t478 = icmp eq i64 %t452, 344
  %t479 = select i1 %t478, i64 257, i64 1
  br label %fixmerge174
fixslow173:
  %t480 = call i64 @rt_num_eq(i64 %t452, i64 344)
  br label %fixmerge174
fixmerge174:
  %t481 = phi i64 [ %t479, %fixfast172 ], [ %t480, %fixslow173 ]
  %t482 = icmp ne i64 %t481, 1
  br i1 %t482, label %then175, label %else176
then175:
  br label %merge177
else176:
  br label %merge177
merge177:
  %t483 = phi i64 [ 8, %then175 ], [ 0, %else176 ]
  %t484 = or i64 %t483, %t442
  %t485 = and i64 %t484, 7
  %t486 = icmp eq i64 %t485, 0
  br i1 %t486, label %fixfast178, label %fixslow179
fixfast178:
  %t487 = icmp slt i64 %t483, %t442
  %t488 = select i1 %t487, i64 257, i64 1
  br label %fixmerge180
fixslow179:
  %t489 = call i64 @rt_lt(i64 %t483, i64 %t442)
  br label %fixmerge180
fixmerge180:
  %t490 = phi i64 [ %t488, %fixfast178 ], [ %t489, %fixslow179 ]
  %t491 = icmp ne i64 %t490, 1
  br i1 %t491, label %then181, label %else182
then181:
  %t492 = load i64, ptr @"emit.internal:%radix-digits"
  call void @rt_check_callable(i64 %t492)
  %t493 = and i64 %t492, -8
  %t494 = inttoptr i64 %t493 to ptr
  %t495 = load i64, ptr %t494
  %t496 = inttoptr i64 %t495 to ptr
  %t497 = call fastcc i64%t496(i64 %t492, i64 5, i64 %a0, i64 %t483, i64 %t442, i64 %a1, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t498 = icmp ne i64 %t497, 1
  br i1 %t498, label %then183, label %else184
then183:
  %t499 = or i64 0, %t497
  %t500 = and i64 %t499, 7
  %t501 = icmp eq i64 %t500, 0
  br i1 %t501, label %fixfast185, label %fixslow186
fixfast185:
  %t502 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %t497)
  %t503 = extractvalue {i64, i1} %t502, 0
  %t504 = extractvalue {i64, i1} %t502, 1
  br i1 %t504, label %fixslow186, label %fixmerge187
fixslow186:
  %t505 = call i64 @rt_sub(i64 0, i64 %t497)
  br label %fixmerge187
fixmerge187:
  %t506 = phi i64 [ %t503, %fixfast185 ], [ %t505, %fixslow186 ]
  ret i64 %t506
else184:
  ret i64 1
else182:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:%unwind-to"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t511 = icmp eq i64 %argc, 1
  br i1 %t511, label %argok189, label %arityerr188
arityerr188:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.53)
  unreachable
argok189:
  %t512 = load i64, ptr @"emit.internal:*winds*"
  %t513 = call i64 @rt_eq_p(i64 %t512, i64 %a0)
  %t514 = icmp ne i64 %t513, 1
  br i1 %t514, label %then190, label %else191
then190:
  ret i64 257
else191:
  %t515 = load i64, ptr @"emit.internal:*winds*"
  %t516 = call i64 @rt_null_p(i64 %t515)
  %t517 = icmp ne i64 %t516, 1
  br i1 %t517, label %then192, label %else193
then192:
  ret i64 257
else193:
  %t518 = load i64, ptr @"emit.internal:*winds*"
  %t519 = call i64 @rt_car(i64 %t518)
  %t520 = load i64, ptr @"emit.internal:*winds*"
  %t521 = call i64 @rt_cdr(i64 %t520)
  %t522 = call i64 @rt_root_slot(ptr @"emit.internal:*winds*", i64 %t521)
  store i64 %t522, ptr @"emit.internal:*winds*"
  %t523 = call i64 @rt_cdr(i64 %t519)
  call void @rt_check_callable(i64 %t523)
  %t524 = and i64 %t523, -8
  %t525 = inttoptr i64 %t524 to ptr
  %t526 = load i64, ptr %t525
  %t527 = inttoptr i64 %t526 to ptr
  %t528 = call fastcc i64%t527(i64 %t523, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t529 = load i64, ptr @"emit.internal:%unwind-to"
  call void @rt_check_callable(i64 %t529)
  %t530 = and i64 %t529, -8
  %t531 = inttoptr i64 %t530 to ptr
  %t532 = load i64, ptr %t531
  %t533 = inttoptr i64 %t532 to ptr
  %t534 = musttail call fastcc i64 %t533(i64 %t529, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t534
}

define fastcc i64 @"emit.internal:code:unwind-all!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t538 = icmp eq i64 %argc, 0
  br i1 %t538, label %argok195, label %arityerr194
arityerr194:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.55)
  unreachable
argok195:
  %t539 = load i64, ptr @"emit.internal:%unwind-to"
  call void @rt_check_callable(i64 %t539)
  %t540 = and i64 %t539, -8
  %t541 = inttoptr i64 %t540 to ptr
  %t542 = load i64, ptr %t541
  %t543 = inttoptr i64 %t542 to ptr
  %t544 = musttail call fastcc i64 %t543(i64 %t539, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t544
}

define fastcc i64 @"emit.internal:code_559"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t548 = icmp sge i64 %argc, 0
  br i1 %t548, label %argok197, label %arityerr196
arityerr196:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok197:
  %t549 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t549
  %t550 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t550
  %t551 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t551
  %t552 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t552
  %t553 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t553
  %t554 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t554
  %t555 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t555
  %t556 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t556
  %t557 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t558 = load i64, ptr @"emit.internal:*winds*"
  %t559 = call i64 @rt_cdr(i64 %t558)
  %t560 = call i64 @rt_root_slot(ptr @"emit.internal:*winds*", i64 %t559)
  store i64 %t560, ptr @"emit.internal:*winds*"
  %t561 = and i64 %self, -8
  %t562 = inttoptr i64 %t561 to ptr
  %t563 = getelementptr i64, ptr %t562, i64 1
  %t564 = load i64, ptr %t563
  call void @rt_check_callable(i64 %t564)
  %t565 = and i64 %t564, -8
  %t566 = inttoptr i64 %t565 to ptr
  %t567 = load i64, ptr %t566
  %t568 = inttoptr i64 %t567 to ptr
  %t569 = call fastcc i64%t568(i64 %t564, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t570 = load i64, ptr @"emit.internal:values"
  call void @rt_check_callable(i64 %t570)
  %t571 = and i64 %t570, -8
  %t572 = inttoptr i64 %t571 to ptr
  %t573 = load i64, ptr %t572
  %t574 = inttoptr i64 %t573 to ptr
  %t575 = call i64 @rt_list_length(i64 %t557)
  %t576 = add i64 0, %t575
  %t577 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t557, i64 8)
  %t589 = getelementptr i64, ptr %t577, i64 0
  %t581 = load i64, ptr %t589
  %t590 = getelementptr i64, ptr %t577, i64 1
  %t582 = load i64, ptr %t590
  %t591 = getelementptr i64, ptr %t577, i64 2
  %t583 = load i64, ptr %t591
  %t592 = getelementptr i64, ptr %t577, i64 3
  %t584 = load i64, ptr %t592
  %t593 = getelementptr i64, ptr %t577, i64 4
  %t585 = load i64, ptr %t593
  %t594 = getelementptr i64, ptr %t577, i64 5
  %t586 = load i64, ptr %t594
  %t595 = getelementptr i64, ptr %t577, i64 6
  %t587 = load i64, ptr %t595
  %t596 = getelementptr i64, ptr %t577, i64 7
  %t588 = load i64, ptr %t596
  %t578 = icmp sgt i64 %t576, 8
  %t579 = getelementptr i64, ptr %t577, i64 8
  %t580 = select i1 %t578, ptr %t579, ptr null
  %t597 = musttail call fastcc i64 %t574(i64 %t570, i64 %t576, i64 %t581, i64 %t582, i64 %t583, i64 %t584, i64 %t585, i64 %t586, i64 %t587, i64 %t588, ptr %t580)
  ret i64 %t597
}

define fastcc i64 @"min-entry:$emit.internal$ccode_559"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t598 = load i64, ptr @"emit.internal:*winds*"
  %t599 = call i64 @rt_cdr(i64 %t598)
  %t600 = call i64 @rt_root_slot(ptr @"emit.internal:*winds*", i64 %t599)
  store i64 %t600, ptr @"emit.internal:*winds*"
  %t601 = and i64 %self, -8
  %t602 = inttoptr i64 %t601 to ptr
  %t603 = getelementptr i64, ptr %t602, i64 1
  %t604 = load i64, ptr %t603
  call void @rt_check_callable(i64 %t604)
  %t605 = and i64 %t604, -8
  %t606 = inttoptr i64 %t605 to ptr
  %t607 = load i64, ptr %t606
  %t608 = inttoptr i64 %t607 to ptr
  %t609 = call fastcc i64%t608(i64 %t604, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t610 = load i64, ptr @"emit.internal:values"
  call void @rt_check_callable(i64 %t610)
  %t611 = and i64 %t610, -8
  %t612 = inttoptr i64 %t611 to ptr
  %t613 = load i64, ptr %t612
  %t614 = inttoptr i64 %t613 to ptr
  %t615 = call i64 @rt_list_length(i64 2)
  %t616 = add i64 0, %t615
  %t617 = call ptr @rt_apply_argv(i64 0, ptr null, i64 2, i64 8)
  %t629 = getelementptr i64, ptr %t617, i64 0
  %t621 = load i64, ptr %t629
  %t630 = getelementptr i64, ptr %t617, i64 1
  %t622 = load i64, ptr %t630
  %t631 = getelementptr i64, ptr %t617, i64 2
  %t623 = load i64, ptr %t631
  %t632 = getelementptr i64, ptr %t617, i64 3
  %t624 = load i64, ptr %t632
  %t633 = getelementptr i64, ptr %t617, i64 4
  %t625 = load i64, ptr %t633
  %t634 = getelementptr i64, ptr %t617, i64 5
  %t626 = load i64, ptr %t634
  %t635 = getelementptr i64, ptr %t617, i64 6
  %t627 = load i64, ptr %t635
  %t636 = getelementptr i64, ptr %t617, i64 7
  %t628 = load i64, ptr %t636
  %t618 = icmp sgt i64 %t616, 8
  %t619 = getelementptr i64, ptr %t617, i64 8
  %t620 = select i1 %t618, ptr %t619, ptr null
  %t637 = musttail call fastcc i64 %t614(i64 %t610, i64 %t616, i64 %t621, i64 %t622, i64 %t623, i64 %t624, i64 %t625, i64 %t626, i64 %t627, i64 %t628, ptr %t620)
  ret i64 %t637
}

define fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t638 = icmp eq i64 %argc, 3
  br i1 %t638, label %argok199, label %arityerr198
arityerr198:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.57)
  unreachable
argok199:
  call void @rt_check_callable(i64 %a0)
  %t639 = and i64 %a0, -8
  %t640 = inttoptr i64 %t639 to ptr
  %t641 = load i64, ptr %t640
  %t642 = inttoptr i64 %t641 to ptr
  %t643 = call fastcc i64%t642(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t644 = call i64 @rt_cons(i64 %a0, i64 %a2)
  %t645 = load i64, ptr @"emit.internal:*winds*"
  %t646 = call i64 @rt_cons(i64 %t644, i64 %t645)
  %t647 = call i64 @rt_root_slot(ptr @"emit.internal:*winds*", i64 %t646)
  store i64 %t647, ptr @"emit.internal:*winds*"
  %t648 = call ptr @rt_alloc_words(i64 2)
  %t649 = ptrtoint ptr %t648 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_559" to i64), ptr %t648
  %t650 = getelementptr i64, ptr %t648, i64 1
  store i64 %a2, ptr %t650
  %t651 = or i64 %t649, 4
  %t652 = load i64, ptr @"emit.internal:call-with-values"
  call void @rt_check_callable(i64 %t652)
  %t653 = and i64 %t652, -8
  %t654 = inttoptr i64 %t653 to ptr
  %t655 = load i64, ptr %t654
  %t656 = inttoptr i64 %t655 to ptr
  %t657 = musttail call fastcc i64 %t656(i64 %t652, i64 2, i64 %a1, i64 %t651, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t657
}

define fastcc i64 @"emit.internal:code_567"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t661 = icmp eq i64 %argc, 2
  br i1 %t661, label %argok201, label %arityerr200
arityerr200:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.59)
  unreachable
argok201:
  %t662 = call i64 @rt_null_p(i64 %a0)
  %t663 = icmp ne i64 %t662, 1
  br i1 %t663, label %then202, label %else203
then202:
  %t664 = and i64 %self, -8
  %t665 = inttoptr i64 %t664 to ptr
  %t666 = getelementptr i64, ptr %t665, i64 1
  %t667 = load i64, ptr %t666
  ret i64 %t667
else203:
  %t668 = and i64 %self, -8
  %t669 = inttoptr i64 %t668 to ptr
  %t670 = getelementptr i64, ptr %t669, i64 1
  %t671 = load i64, ptr %t670
  %t672 = call i64 @rt_car(i64 %a0)
  %t673 = call i64 @rt_vector_set(i64 %t671, i64 %a1, i64 %t672)
  %t674 = call i64 @rt_cdr(i64 %a0)
  %t675 = or i64 %a1, 8
  %t676 = and i64 %t675, 7
  %t677 = icmp eq i64 %t676, 0
  br i1 %t677, label %fixfast204, label %fixslow205
fixfast204:
  %t678 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t679 = extractvalue {i64, i1} %t678, 0
  %t680 = extractvalue {i64, i1} %t678, 1
  br i1 %t680, label %fixslow205, label %fixmerge206
fixslow205:
  %t681 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge206
fixmerge206:
  %t682 = phi i64 [ %t679, %fixfast204 ], [ %t681, %fixslow205 ]
  %t683 = musttail call fastcc i64 @"emit.internal:code_567"(i64 %self, i64 2, i64 %t674, i64 %t682, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t683
}

define fastcc i64 @"emit.internal:code:list->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t684 = icmp eq i64 %argc, 1
  br i1 %t684, label %argok208, label %arityerr207
arityerr207:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.61)
  unreachable
argok208:
  %t685 = load i64, ptr @"emit.internal:length"
  call void @rt_check_callable(i64 %t685)
  %t686 = and i64 %t685, -8
  %t687 = inttoptr i64 %t686 to ptr
  %t688 = load i64, ptr %t687
  %t689 = inttoptr i64 %t688 to ptr
  %t690 = call fastcc i64%t689(i64 %t685, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t691 = call i64 @rt_make_vector(i64 %t690, i64 0)
  %t692 = call ptr @rt_alloc_words(i64 3)
  %t693 = ptrtoint ptr %t692 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_567" to i64), ptr %t692
  %t694 = or i64 %t693, 4
  %t695 = getelementptr i64, ptr %t692, i64 1
  store i64 %t691, ptr %t695
  %t696 = getelementptr i64, ptr %t692, i64 2
  store i64 %t694, ptr %t696
  %t697 = musttail call fastcc i64 @"emit.internal:code_567"(i64 %t694, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t697
}

define fastcc i64 @"emit.internal:code_575"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t701 = icmp eq i64 %argc, 2
  br i1 %t701, label %argok210, label %arityerr209
arityerr209:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.63)
  unreachable
argok210:
  %t702 = call i64 @rt_null_p(i64 %a0)
  %t703 = icmp ne i64 %t702, 1
  br i1 %t703, label %then211, label %else212
then211:
  %t704 = and i64 %self, -8
  %t705 = inttoptr i64 %t704 to ptr
  %t706 = getelementptr i64, ptr %t705, i64 1
  %t707 = load i64, ptr %t706
  ret i64 %t707
else212:
  %t708 = and i64 %self, -8
  %t709 = inttoptr i64 %t708 to ptr
  %t710 = getelementptr i64, ptr %t709, i64 1
  %t711 = load i64, ptr %t710
  %t712 = call i64 @rt_car(i64 %a0)
  %t713 = call i64 @rt_bytevector_u8_set(i64 %t711, i64 %a1, i64 %t712)
  %t714 = call i64 @rt_cdr(i64 %a0)
  %t715 = or i64 %a1, 8
  %t716 = and i64 %t715, 7
  %t717 = icmp eq i64 %t716, 0
  br i1 %t717, label %fixfast213, label %fixslow214
fixfast213:
  %t718 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t719 = extractvalue {i64, i1} %t718, 0
  %t720 = extractvalue {i64, i1} %t718, 1
  br i1 %t720, label %fixslow214, label %fixmerge215
fixslow214:
  %t721 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge215
fixmerge215:
  %t722 = phi i64 [ %t719, %fixfast213 ], [ %t721, %fixslow214 ]
  %t723 = musttail call fastcc i64 @"emit.internal:code_575"(i64 %self, i64 2, i64 %t714, i64 %t722, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t723
}

define fastcc i64 @"emit.internal:code:list->bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t724 = icmp eq i64 %argc, 1
  br i1 %t724, label %argok217, label %arityerr216
arityerr216:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.65)
  unreachable
argok217:
  %t725 = load i64, ptr @"emit.internal:length"
  call void @rt_check_callable(i64 %t725)
  %t726 = and i64 %t725, -8
  %t727 = inttoptr i64 %t726 to ptr
  %t728 = load i64, ptr %t727
  %t729 = inttoptr i64 %t728 to ptr
  %t730 = call fastcc i64%t729(i64 %t725, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t731 = call i64 @rt_make_bytevector(i64 %t730, i64 0)
  %t732 = call ptr @rt_alloc_words(i64 3)
  %t733 = ptrtoint ptr %t732 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_575" to i64), ptr %t732
  %t734 = or i64 %t733, 4
  %t735 = getelementptr i64, ptr %t732, i64 1
  store i64 %t731, ptr %t735
  %t736 = getelementptr i64, ptr %t732, i64 2
  store i64 %t734, ptr %t736
  %t737 = musttail call fastcc i64 @"emit.internal:code_575"(i64 %t734, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t737
}

define fastcc i64 @"emit.internal:code:values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t741 = icmp sge i64 %argc, 0
  br i1 %t741, label %argok219, label %arityerr218
arityerr218:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.67)
  unreachable
argok219:
  %t742 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t742
  %t743 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t743
  %t744 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t744
  %t745 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t745
  %t746 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t746
  %t747 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t747
  %t748 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t748
  %t749 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t749
  %t750 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t751 = call i64 @rt_pair_p(i64 %t750)
  %t752 = icmp ne i64 %t751, 1
  br i1 %t752, label %then220, label %else221
then220:
  %t753 = call i64 @rt_cdr(i64 %t750)
  %t754 = call i64 @rt_null_p(i64 %t753)
  br label %merge222
else221:
  br label %merge222
merge222:
  %t755 = phi i64 [ %t754, %then220 ], [ 1, %else221 ]
  %t756 = icmp ne i64 %t755, 1
  br i1 %t756, label %then223, label %else224
then223:
  %t757 = call i64 @rt_car(i64 %t750)
  ret i64 %t757
else224:
  %t758 = call i64 @rt_list_to_mv(i64 %t750)
  ret i64 %t758
}

define fastcc i64 @"min-entry:$emit.internal$ccode$cvalues"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t759 = call i64 @rt_pair_p(i64 2)
  %t760 = icmp ne i64 %t759, 1
  br i1 %t760, label %then225, label %else226
then225:
  %t761 = call i64 @rt_cdr(i64 2)
  %t762 = call i64 @rt_null_p(i64 %t761)
  br label %merge227
else226:
  br label %merge227
merge227:
  %t763 = phi i64 [ %t762, %then225 ], [ 1, %else226 ]
  %t764 = icmp ne i64 %t763, 1
  br i1 %t764, label %then228, label %else229
then228:
  %t765 = call i64 @rt_car(i64 2)
  ret i64 %t765
else229:
  %t766 = call i64 @rt_list_to_mv(i64 2)
  ret i64 %t766
}

define fastcc i64 @"emit.internal:code:call-with-values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t770 = icmp eq i64 %argc, 2
  br i1 %t770, label %argok231, label %arityerr230
arityerr230:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.69)
  unreachable
argok231:
  call void @rt_check_callable(i64 %a0)
  %t771 = and i64 %a0, -8
  %t772 = inttoptr i64 %t771 to ptr
  %t773 = load i64, ptr %t772
  %t774 = inttoptr i64 %t773 to ptr
  %t775 = call fastcc i64%t774(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t776 = call i64 @rt_mv_p(i64 %t775)
  %t777 = icmp ne i64 %t776, 1
  br i1 %t777, label %then232, label %else233
then232:
  %t778 = call i64 @rt_mv_to_list(i64 %t775)
  call void @rt_check_callable(i64 %a1)
  %t779 = and i64 %a1, -8
  %t780 = inttoptr i64 %t779 to ptr
  %t781 = load i64, ptr %t780
  %t782 = inttoptr i64 %t781 to ptr
  %t783 = call i64 @rt_list_length(i64 %t778)
  %t784 = add i64 0, %t783
  %t785 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t778, i64 8)
  %t797 = getelementptr i64, ptr %t785, i64 0
  %t789 = load i64, ptr %t797
  %t798 = getelementptr i64, ptr %t785, i64 1
  %t790 = load i64, ptr %t798
  %t799 = getelementptr i64, ptr %t785, i64 2
  %t791 = load i64, ptr %t799
  %t800 = getelementptr i64, ptr %t785, i64 3
  %t792 = load i64, ptr %t800
  %t801 = getelementptr i64, ptr %t785, i64 4
  %t793 = load i64, ptr %t801
  %t802 = getelementptr i64, ptr %t785, i64 5
  %t794 = load i64, ptr %t802
  %t803 = getelementptr i64, ptr %t785, i64 6
  %t795 = load i64, ptr %t803
  %t804 = getelementptr i64, ptr %t785, i64 7
  %t796 = load i64, ptr %t804
  %t786 = icmp sgt i64 %t784, 8
  %t787 = getelementptr i64, ptr %t785, i64 8
  %t788 = select i1 %t786, ptr %t787, ptr null
  %t805 = musttail call fastcc i64 %t782(i64 %a1, i64 %t784, i64 %t789, i64 %t790, i64 %t791, i64 %t792, i64 %t793, i64 %t794, i64 %t795, i64 %t796, ptr %t788)
  ret i64 %t805
else233:
  call void @rt_check_callable(i64 %a1)
  %t806 = and i64 %a1, -8
  %t807 = inttoptr i64 %t806 to ptr
  %t808 = load i64, ptr %t807
  %t809 = inttoptr i64 %t808 to ptr
  %t810 = musttail call fastcc i64 %t809(i64 %a1, i64 1, i64 %t775, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t810
}

define fastcc i64 @"emit.internal:code:rd-ws?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t814 = icmp eq i64 %argc, 1
  br i1 %t814, label %argok235, label %arityerr234
arityerr234:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.71)
  unreachable
argok235:
  %t815 = call i64 @rt_char_to_integer(i64 %a0)
  %t816 = or i64 %t815, 256
  %t817 = and i64 %t816, 7
  %t818 = icmp eq i64 %t817, 0
  br i1 %t818, label %fixfast236, label %fixslow237
fixfast236:
  %t819 = icmp eq i64 %t815, 256
  %t820 = select i1 %t819, i64 257, i64 1
  br label %fixmerge238
fixslow237:
  %t821 = call i64 @rt_num_eq(i64 %t815, i64 256)
  br label %fixmerge238
fixmerge238:
  %t822 = phi i64 [ %t820, %fixfast236 ], [ %t821, %fixslow237 ]
  %t823 = icmp ne i64 %t822, 1
  br i1 %t823, label %then239, label %else240
then239:
  ret i64 %t822
else240:
  %t824 = or i64 %t815, 72
  %t825 = and i64 %t824, 7
  %t826 = icmp eq i64 %t825, 0
  br i1 %t826, label %fixfast241, label %fixslow242
fixfast241:
  %t827 = icmp eq i64 %t815, 72
  %t828 = select i1 %t827, i64 257, i64 1
  br label %fixmerge243
fixslow242:
  %t829 = call i64 @rt_num_eq(i64 %t815, i64 72)
  br label %fixmerge243
fixmerge243:
  %t830 = phi i64 [ %t828, %fixfast241 ], [ %t829, %fixslow242 ]
  %t831 = icmp ne i64 %t830, 1
  br i1 %t831, label %then244, label %else245
then244:
  ret i64 %t830
else245:
  %t832 = or i64 %t815, 80
  %t833 = and i64 %t832, 7
  %t834 = icmp eq i64 %t833, 0
  br i1 %t834, label %fixfast246, label %fixslow247
fixfast246:
  %t835 = icmp eq i64 %t815, 80
  %t836 = select i1 %t835, i64 257, i64 1
  br label %fixmerge248
fixslow247:
  %t837 = call i64 @rt_num_eq(i64 %t815, i64 80)
  br label %fixmerge248
fixmerge248:
  %t838 = phi i64 [ %t836, %fixfast246 ], [ %t837, %fixslow247 ]
  %t839 = icmp ne i64 %t838, 1
  br i1 %t839, label %then249, label %else250
then249:
  ret i64 %t838
else250:
  %t840 = or i64 %t815, 104
  %t841 = and i64 %t840, 7
  %t842 = icmp eq i64 %t841, 0
  br i1 %t842, label %fixfast251, label %fixslow252
fixfast251:
  %t843 = icmp eq i64 %t815, 104
  %t844 = select i1 %t843, i64 257, i64 1
  br label %fixmerge253
fixslow252:
  %t845 = call i64 @rt_num_eq(i64 %t815, i64 104)
  br label %fixmerge253
fixmerge253:
  %t846 = phi i64 [ %t844, %fixfast251 ], [ %t845, %fixslow252 ]
  %t847 = icmp ne i64 %t846, 1
  br i1 %t847, label %then254, label %else255
then254:
  ret i64 %t846
else255:
  %t848 = or i64 %t815, 96
  %t849 = and i64 %t848, 7
  %t850 = icmp eq i64 %t849, 0
  br i1 %t850, label %fixfast256, label %fixslow257
fixfast256:
  %t851 = icmp eq i64 %t815, 96
  %t852 = select i1 %t851, i64 257, i64 1
  br label %fixmerge258
fixslow257:
  %t853 = call i64 @rt_num_eq(i64 %t815, i64 96)
  br label %fixmerge258
fixmerge258:
  %t854 = phi i64 [ %t852, %fixfast256 ], [ %t853, %fixslow257 ]
  %t855 = icmp ne i64 %t854, 1
  br i1 %t855, label %then259, label %else260
then259:
  ret i64 %t854
else260:
  %t856 = or i64 %t815, 88
  %t857 = and i64 %t856, 7
  %t858 = icmp eq i64 %t857, 0
  br i1 %t858, label %fixfast261, label %fixslow262
fixfast261:
  %t859 = icmp eq i64 %t815, 88
  %t860 = select i1 %t859, i64 257, i64 1
  br label %fixmerge263
fixslow262:
  %t861 = call i64 @rt_num_eq(i64 %t815, i64 88)
  br label %fixmerge263
fixmerge263:
  %t862 = phi i64 [ %t860, %fixfast261 ], [ %t861, %fixslow262 ]
  ret i64 %t862
}

define fastcc i64 @"emit.internal:code:rd-digit?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t866 = icmp eq i64 %argc, 1
  br i1 %t866, label %argok265, label %arityerr264
arityerr264:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.73)
  unreachable
argok265:
  %t867 = call i64 @rt_char_to_integer(i64 %a0)
  %t868 = or i64 376, %t867
  %t869 = and i64 %t868, 7
  %t870 = icmp eq i64 %t869, 0
  br i1 %t870, label %fixfast266, label %fixslow267
fixfast266:
  %t871 = icmp slt i64 376, %t867
  %t872 = select i1 %t871, i64 257, i64 1
  br label %fixmerge268
fixslow267:
  %t873 = call i64 @rt_lt(i64 376, i64 %t867)
  br label %fixmerge268
fixmerge268:
  %t874 = phi i64 [ %t872, %fixfast266 ], [ %t873, %fixslow267 ]
  %t875 = icmp ne i64 %t874, 1
  br i1 %t875, label %then269, label %else270
then269:
  %t876 = or i64 %t867, 464
  %t877 = and i64 %t876, 7
  %t878 = icmp eq i64 %t877, 0
  br i1 %t878, label %fixfast271, label %fixslow272
fixfast271:
  %t879 = icmp slt i64 %t867, 464
  %t880 = select i1 %t879, i64 257, i64 1
  br label %fixmerge273
fixslow272:
  %t881 = call i64 @rt_lt(i64 %t867, i64 464)
  br label %fixmerge273
fixmerge273:
  %t882 = phi i64 [ %t880, %fixfast271 ], [ %t881, %fixslow272 ]
  ret i64 %t882
else270:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-delim?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t886 = icmp eq i64 %argc, 1
  br i1 %t886, label %argok275, label %arityerr274
arityerr274:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.75)
  unreachable
argok275:
  %t887 = call i64 @rt_char_to_integer(i64 %a0)
  %t888 = load i64, ptr @"emit.internal:rd-ws?"
  call void @rt_check_callable(i64 %t888)
  %t889 = and i64 %t888, -8
  %t890 = inttoptr i64 %t889 to ptr
  %t891 = load i64, ptr %t890
  %t892 = inttoptr i64 %t891 to ptr
  %t893 = call fastcc i64%t892(i64 %t888, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t894 = icmp ne i64 %t893, 1
  br i1 %t894, label %then276, label %else277
then276:
  ret i64 %t893
else277:
  %t895 = or i64 %t887, 320
  %t896 = and i64 %t895, 7
  %t897 = icmp eq i64 %t896, 0
  br i1 %t897, label %fixfast278, label %fixslow279
fixfast278:
  %t898 = icmp eq i64 %t887, 320
  %t899 = select i1 %t898, i64 257, i64 1
  br label %fixmerge280
fixslow279:
  %t900 = call i64 @rt_num_eq(i64 %t887, i64 320)
  br label %fixmerge280
fixmerge280:
  %t901 = phi i64 [ %t899, %fixfast278 ], [ %t900, %fixslow279 ]
  %t902 = icmp ne i64 %t901, 1
  br i1 %t902, label %then281, label %else282
then281:
  ret i64 %t901
else282:
  %t903 = or i64 %t887, 328
  %t904 = and i64 %t903, 7
  %t905 = icmp eq i64 %t904, 0
  br i1 %t905, label %fixfast283, label %fixslow284
fixfast283:
  %t906 = icmp eq i64 %t887, 328
  %t907 = select i1 %t906, i64 257, i64 1
  br label %fixmerge285
fixslow284:
  %t908 = call i64 @rt_num_eq(i64 %t887, i64 328)
  br label %fixmerge285
fixmerge285:
  %t909 = phi i64 [ %t907, %fixfast283 ], [ %t908, %fixslow284 ]
  %t910 = icmp ne i64 %t909, 1
  br i1 %t910, label %then286, label %else287
then286:
  ret i64 %t909
else287:
  %t911 = or i64 %t887, 728
  %t912 = and i64 %t911, 7
  %t913 = icmp eq i64 %t912, 0
  br i1 %t913, label %fixfast288, label %fixslow289
fixfast288:
  %t914 = icmp eq i64 %t887, 728
  %t915 = select i1 %t914, i64 257, i64 1
  br label %fixmerge290
fixslow289:
  %t916 = call i64 @rt_num_eq(i64 %t887, i64 728)
  br label %fixmerge290
fixmerge290:
  %t917 = phi i64 [ %t915, %fixfast288 ], [ %t916, %fixslow289 ]
  %t918 = icmp ne i64 %t917, 1
  br i1 %t918, label %then291, label %else292
then291:
  ret i64 %t917
else292:
  %t919 = or i64 %t887, 744
  %t920 = and i64 %t919, 7
  %t921 = icmp eq i64 %t920, 0
  br i1 %t921, label %fixfast293, label %fixslow294
fixfast293:
  %t922 = icmp eq i64 %t887, 744
  %t923 = select i1 %t922, i64 257, i64 1
  br label %fixmerge295
fixslow294:
  %t924 = call i64 @rt_num_eq(i64 %t887, i64 744)
  br label %fixmerge295
fixmerge295:
  %t925 = phi i64 [ %t923, %fixfast293 ], [ %t924, %fixslow294 ]
  %t926 = icmp ne i64 %t925, 1
  br i1 %t926, label %then296, label %else297
then296:
  ret i64 %t925
else297:
  %t927 = or i64 %t887, 272
  %t928 = and i64 %t927, 7
  %t929 = icmp eq i64 %t928, 0
  br i1 %t929, label %fixfast298, label %fixslow299
fixfast298:
  %t930 = icmp eq i64 %t887, 272
  %t931 = select i1 %t930, i64 257, i64 1
  br label %fixmerge300
fixslow299:
  %t932 = call i64 @rt_num_eq(i64 %t887, i64 272)
  br label %fixmerge300
fixmerge300:
  %t933 = phi i64 [ %t931, %fixfast298 ], [ %t932, %fixslow299 ]
  %t934 = icmp ne i64 %t933, 1
  br i1 %t934, label %then301, label %else302
then301:
  ret i64 %t933
else302:
  %t935 = or i64 %t887, 472
  %t936 = and i64 %t935, 7
  %t937 = icmp eq i64 %t936, 0
  br i1 %t937, label %fixfast303, label %fixslow304
fixfast303:
  %t938 = icmp eq i64 %t887, 472
  %t939 = select i1 %t938, i64 257, i64 1
  br label %fixmerge305
fixslow304:
  %t940 = call i64 @rt_num_eq(i64 %t887, i64 472)
  br label %fixmerge305
fixmerge305:
  %t941 = phi i64 [ %t939, %fixfast303 ], [ %t940, %fixslow304 ]
  ret i64 %t941
}

define fastcc i64 @"emit.internal:code:rd-fail-code"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t945 = icmp eq i64 %argc, 1
  br i1 %t945, label %argok307, label %arityerr306
arityerr306:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.77)
  unreachable
argok307:
  %t946 = or i64 -24, %a0
  %t947 = and i64 %t946, 7
  %t948 = icmp eq i64 %t947, 0
  br i1 %t948, label %fixfast308, label %fixslow309
fixfast308:
  %t949 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 -24, i64 %a0)
  %t950 = extractvalue {i64, i1} %t949, 0
  %t951 = extractvalue {i64, i1} %t949, 1
  br i1 %t951, label %fixslow309, label %fixmerge310
fixslow309:
  %t952 = call i64 @rt_sub(i64 -24, i64 %a0)
  br label %fixmerge310
fixmerge310:
  %t953 = phi i64 [ %t950, %fixfast308 ], [ %t952, %fixslow309 ]
  ret i64 %t953
}

define fastcc i64 @"emit.internal:code:rd-fail?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t957 = icmp eq i64 %argc, 1
  br i1 %t957, label %argok312, label %arityerr311
arityerr311:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.79)
  unreachable
argok312:
  %t958 = or i64 %a0, 0
  %t959 = and i64 %t958, 7
  %t960 = icmp eq i64 %t959, 0
  br i1 %t960, label %fixfast313, label %fixslow314
fixfast313:
  %t961 = icmp slt i64 %a0, 0
  %t962 = select i1 %t961, i64 257, i64 1
  br label %fixmerge315
fixslow314:
  %t963 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge315
fixmerge315:
  %t964 = phi i64 [ %t962, %fixfast313 ], [ %t963, %fixslow314 ]
  ret i64 %t964
}

define fastcc i64 @"emit.internal:code:rd-fail-pos"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t968 = icmp eq i64 %argc, 1
  br i1 %t968, label %argok317, label %arityerr316
arityerr316:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.81)
  unreachable
argok317:
  %t969 = or i64 0, %a0
  %t970 = and i64 %t969, 7
  %t971 = icmp eq i64 %t970, 0
  br i1 %t971, label %fixfast318, label %fixslow319
fixfast318:
  %t972 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t973 = extractvalue {i64, i1} %t972, 0
  %t974 = extractvalue {i64, i1} %t972, 1
  br i1 %t974, label %fixslow319, label %fixmerge320
fixslow319:
  %t975 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge320
fixmerge320:
  %t976 = phi i64 [ %t973, %fixfast318 ], [ %t975, %fixslow319 ]
  %t977 = or i64 %t976, 24
  %t978 = and i64 %t977, 7
  %t979 = icmp eq i64 %t978, 0
  br i1 %t979, label %fixfast321, label %fixslow322
fixfast321:
  %t980 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t976, i64 24)
  %t981 = extractvalue {i64, i1} %t980, 0
  %t982 = extractvalue {i64, i1} %t980, 1
  br i1 %t982, label %fixslow322, label %fixmerge323
fixslow322:
  %t983 = call i64 @rt_sub(i64 %t976, i64 24)
  br label %fixmerge323
fixmerge323:
  %t984 = phi i64 [ %t981, %fixfast321 ], [ %t983, %fixslow322 ]
  ret i64 %t984
}

define fastcc i64 @"emit.internal:code:rd-fail"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t988 = icmp eq i64 %argc, 2
  br i1 %t988, label %argok325, label %arityerr324
arityerr324:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.83)
  unreachable
argok325:
  %t989 = load i64, ptr @"emit.internal:rd-fail-code"
  call void @rt_check_callable(i64 %t989)
  %t990 = and i64 %t989, -8
  %t991 = inttoptr i64 %t990 to ptr
  %t992 = load i64, ptr %t991
  %t993 = inttoptr i64 %t992 to ptr
  %t994 = call fastcc i64%t993(i64 %t989, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t995 = call i64 @rt_cons(i64 %a0, i64 %t994)
  ret i64 %t995
}

define fastcc i64 @"emit.internal:code:rd-set-more!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1000 = icmp eq i64 %argc, 1
  br i1 %t1000, label %argok327, label %arityerr326
arityerr326:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.85)
  unreachable
argok327:
  %t1001 = call i64 @rt_root_slot(ptr @"emit.internal:rd-more", i64 %a0)
  store i64 %t1001, ptr @"emit.internal:rd-more"
  ret i64 17
}

define fastcc i64 @"emit.internal:code:rd-refill"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1005 = icmp eq i64 %argc, 1
  br i1 %t1005, label %argok329, label %arityerr328
arityerr328:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.87)
  unreachable
argok329:
  %t1006 = load i64, ptr @"emit.internal:rd-more"
  %t1007 = icmp ne i64 %t1006, 1
  br i1 %t1007, label %then330, label %else331
then330:
  %t1008 = load i64, ptr @"emit.internal:rd-more"
  call void @rt_check_callable(i64 %t1008)
  %t1009 = and i64 %t1008, -8
  %t1010 = inttoptr i64 %t1009 to ptr
  %t1011 = load i64, ptr %t1010
  %t1012 = inttoptr i64 %t1011 to ptr
  %t1013 = musttail call fastcc i64 %t1012(i64 %t1008, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1013
else331:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-view-past"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1017 = icmp eq i64 %argc, 3
  br i1 %t1017, label %argok333, label %arityerr332
arityerr332:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.89)
  unreachable
argok333:
  %t1018 = or i64 %a2, %a1
  %t1019 = and i64 %t1018, 7
  %t1020 = icmp eq i64 %t1019, 0
  br i1 %t1020, label %fixfast334, label %fixslow335
fixfast334:
  %t1021 = icmp slt i64 %a2, %a1
  %t1022 = select i1 %t1021, i64 257, i64 1
  br label %fixmerge336
fixslow335:
  %t1023 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge336
fixmerge336:
  %t1024 = phi i64 [ %t1022, %fixfast334 ], [ %t1023, %fixslow335 ]
  %t1025 = icmp ne i64 %t1024, 1
  br i1 %t1025, label %then337, label %else338
then337:
  ret i64 %a0
else338:
  %t1026 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t1026)
  %t1027 = and i64 %t1026, -8
  %t1028 = inttoptr i64 %t1027 to ptr
  %t1029 = load i64, ptr %t1028
  %t1030 = inttoptr i64 %t1029 to ptr
  %t1031 = call fastcc i64%t1030(i64 %t1026, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1032 = icmp ne i64 %t1031, 1
  br i1 %t1032, label %then339, label %else340
then339:
  %t1033 = call i64 @rt_string_length(i64 %t1031)
  %t1034 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t1034)
  %t1035 = and i64 %t1034, -8
  %t1036 = inttoptr i64 %t1035 to ptr
  %t1037 = load i64, ptr %t1036
  %t1038 = inttoptr i64 %t1037 to ptr
  %t1039 = musttail call fastcc i64 %t1038(i64 %t1034, i64 3, i64 %t1031, i64 %t1033, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1039
else340:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-latest"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1043 = icmp eq i64 %argc, 2
  br i1 %t1043, label %argok342, label %arityerr341
arityerr341:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.91)
  unreachable
argok342:
  %t1044 = call i64 @rt_string_length(i64 %a0)
  %t1045 = or i64 %a1, %t1044
  %t1046 = and i64 %t1045, 7
  %t1047 = icmp eq i64 %t1046, 0
  br i1 %t1047, label %fixfast343, label %fixslow344
fixfast343:
  %t1048 = icmp slt i64 %a1, %t1044
  %t1049 = select i1 %t1048, i64 257, i64 1
  br label %fixmerge345
fixslow344:
  %t1050 = call i64 @rt_lt(i64 %a1, i64 %t1044)
  br label %fixmerge345
fixmerge345:
  %t1051 = phi i64 [ %t1049, %fixfast343 ], [ %t1050, %fixslow344 ]
  %t1052 = icmp ne i64 %t1051, 1
  br i1 %t1052, label %then346, label %else347
then346:
  br label %merge348
else347:
  %t1053 = or i64 %a1, %t1044
  %t1054 = and i64 %t1053, 7
  %t1055 = icmp eq i64 %t1054, 0
  br i1 %t1055, label %fixfast349, label %fixslow350
fixfast349:
  %t1056 = icmp eq i64 %a1, %t1044
  %t1057 = select i1 %t1056, i64 257, i64 1
  br label %fixmerge351
fixslow350:
  %t1058 = call i64 @rt_num_eq(i64 %a1, i64 %t1044)
  br label %fixmerge351
fixmerge351:
  %t1059 = phi i64 [ %t1057, %fixfast349 ], [ %t1058, %fixslow350 ]
  br label %merge348
merge348:
  %t1060 = phi i64 [ 257, %then346 ], [ %t1059, %fixmerge351 ]
  %t1061 = icmp ne i64 %t1060, 1
  br i1 %t1061, label %then352, label %else353
then352:
  ret i64 %a0
else353:
  %t1062 = call i64 @rt_string_length(i64 %a0)
  %t1063 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t1063)
  %t1064 = and i64 %t1063, -8
  %t1065 = inttoptr i64 %t1064 to ptr
  %t1066 = load i64, ptr %t1065
  %t1067 = inttoptr i64 %t1066 to ptr
  %t1068 = musttail call fastcc i64 %t1067(i64 %t1063, i64 1, i64 %t1062, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1068
}

define fastcc i64 @"emit.internal:code:rd-state"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1072 = icmp eq i64 %argc, 1
  br i1 %t1072, label %argok355, label %arityerr354
arityerr354:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.93)
  unreachable
argok355:
  %t1073 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t1073)
  %t1074 = and i64 %t1073, -8
  %t1075 = inttoptr i64 %t1074 to ptr
  %t1076 = load i64, ptr %t1075
  %t1077 = inttoptr i64 %t1076 to ptr
  %t1078 = call fastcc i64%t1077(i64 %t1073, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1079 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t1079)
  %t1080 = and i64 %t1079, -8
  %t1081 = inttoptr i64 %t1080 to ptr
  %t1082 = load i64, ptr %t1081
  %t1083 = inttoptr i64 %t1082 to ptr
  %t1084 = call fastcc i64%t1083(i64 %t1079, i64 1, i64 %t1078, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1085 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t1085)
  %t1086 = and i64 %t1085, -8
  %t1087 = inttoptr i64 %t1086 to ptr
  %t1088 = load i64, ptr %t1087
  %t1089 = inttoptr i64 %t1088 to ptr
  %t1090 = call fastcc i64%t1089(i64 %t1085, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1091 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t1091)
  %t1092 = and i64 %t1091, -8
  %t1093 = inttoptr i64 %t1092 to ptr
  %t1094 = load i64, ptr %t1093
  %t1095 = inttoptr i64 %t1094 to ptr
  %t1096 = call fastcc i64%t1095(i64 %t1091, i64 1, i64 %t1090, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1097 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t1097)
  %t1098 = and i64 %t1097, -8
  %t1099 = inttoptr i64 %t1098 to ptr
  %t1100 = load i64, ptr %t1099
  %t1101 = inttoptr i64 %t1100 to ptr
  %t1102 = call fastcc i64%t1101(i64 %t1097, i64 3, i64 %t1084, i64 2, i64 %t1096, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1103 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t1103)
  %t1104 = and i64 %t1103, -8
  %t1105 = inttoptr i64 %t1104 to ptr
  %t1106 = load i64, ptr %t1105
  %t1107 = inttoptr i64 %t1106 to ptr
  %t1108 = musttail call fastcc i64 %t1107(i64 %t1103, i64 1, i64 %t1102, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1108
}

define fastcc i64 @"emit.internal:code:rd-state-from-cell"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1112 = icmp eq i64 %argc, 1
  br i1 %t1112, label %argok357, label %arityerr356
arityerr356:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.95)
  unreachable
argok357:
  %t1113 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t1113)
  %t1114 = and i64 %t1113, -8
  %t1115 = inttoptr i64 %t1114 to ptr
  %t1116 = load i64, ptr %t1115
  %t1117 = inttoptr i64 %t1116 to ptr
  %t1118 = call fastcc i64%t1117(i64 %t1113, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1119 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t1119)
  %t1120 = and i64 %t1119, -8
  %t1121 = inttoptr i64 %t1120 to ptr
  %t1122 = load i64, ptr %t1121
  %t1123 = inttoptr i64 %t1122 to ptr
  %t1124 = call fastcc i64%t1123(i64 %t1119, i64 1, i64 %t1118, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1125 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t1125)
  %t1126 = and i64 %t1125, -8
  %t1127 = inttoptr i64 %t1126 to ptr
  %t1128 = load i64, ptr %t1127
  %t1129 = inttoptr i64 %t1128 to ptr
  %t1130 = call fastcc i64%t1129(i64 %t1125, i64 3, i64 %a0, i64 2, i64 %t1124, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1131 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t1131)
  %t1132 = and i64 %t1131, -8
  %t1133 = inttoptr i64 %t1132 to ptr
  %t1134 = load i64, ptr %t1133
  %t1135 = inttoptr i64 %t1134 to ptr
  %t1136 = musttail call fastcc i64 %t1135(i64 %t1131, i64 1, i64 %t1130, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1136
}

define fastcc i64 @"emit.internal:code:rd-state-child"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1140 = icmp eq i64 %argc, 1
  br i1 %t1140, label %argok359, label %arityerr358
arityerr358:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.97)
  unreachable
argok359:
  %t1141 = call i64 @rt_vector_ref(i64 %a0, i64 0)
  %t1142 = load i64, ptr @"emit.internal:rd-state-from-cell"
  call void @rt_check_callable(i64 %t1142)
  %t1143 = and i64 %t1142, -8
  %t1144 = inttoptr i64 %t1143 to ptr
  %t1145 = load i64, ptr %t1144
  %t1146 = inttoptr i64 %t1145 to ptr
  %t1147 = musttail call fastcc i64 %t1146(i64 %t1142, i64 1, i64 %t1141, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1147
}

define fastcc i64 @"emit.internal:code:rd-fold?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1151 = icmp eq i64 %argc, 1
  br i1 %t1151, label %argok361, label %arityerr360
arityerr360:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.99)
  unreachable
argok361:
  %t1152 = call i64 @rt_vector_ref(i64 %a0, i64 0)
  %t1153 = call i64 @rt_vector_ref(i64 %t1152, i64 0)
  ret i64 %t1153
}

define fastcc i64 @"emit.internal:code:rd-set-fold!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1157 = icmp eq i64 %argc, 2
  br i1 %t1157, label %argok363, label %arityerr362
arityerr362:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.101)
  unreachable
argok363:
  %t1158 = call i64 @rt_vector_ref(i64 %a0, i64 0)
  %t1159 = call i64 @rt_vector_set(i64 %t1158, i64 0, i64 %a1)
  ret i64 %t1159
}

define fastcc i64 @"emit.internal:code_686"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1163 = icmp eq i64 %argc, 3
  br i1 %t1163, label %argok365, label %arityerr364
arityerr364:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.103)
  unreachable
argok365:
  %t1164 = and i64 %self, -8
  %t1165 = inttoptr i64 %t1164 to ptr
  %t1166 = getelementptr i64, ptr %t1165, i64 1
  %t1167 = load i64, ptr %t1166
  %t1168 = or i64 %a2, %t1167
  %t1169 = and i64 %t1168, 7
  %t1170 = icmp eq i64 %t1169, 0
  br i1 %t1170, label %fixfast366, label %fixslow367
fixfast366:
  %t1171 = icmp eq i64 %a2, %t1167
  %t1172 = select i1 %t1171, i64 257, i64 1
  br label %fixmerge368
fixslow367:
  %t1173 = call i64 @rt_num_eq(i64 %a2, i64 %t1167)
  br label %fixmerge368
fixmerge368:
  %t1174 = phi i64 [ %t1172, %fixfast366 ], [ %t1173, %fixslow367 ]
  %t1175 = icmp ne i64 %t1174, 1
  br i1 %t1175, label %then369, label %else370
then369:
  ret i64 257
else370:
  %t1176 = and i64 %self, -8
  %t1177 = inttoptr i64 %t1176 to ptr
  %t1178 = getelementptr i64, ptr %t1177, i64 2
  %t1179 = load i64, ptr %t1178
  %t1180 = or i64 %t1179, %a2
  %t1181 = and i64 %t1180, 7
  %t1182 = icmp eq i64 %t1181, 0
  br i1 %t1182, label %fixfast371, label %fixslow372
fixfast371:
  %t1183 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t1179, i64 %a2)
  %t1184 = extractvalue {i64, i1} %t1183, 0
  %t1185 = extractvalue {i64, i1} %t1183, 1
  br i1 %t1185, label %fixslow372, label %fixmerge373
fixslow372:
  %t1186 = call i64 @rt_add(i64 %t1179, i64 %a2)
  br label %fixmerge373
fixmerge373:
  %t1187 = phi i64 [ %t1184, %fixfast371 ], [ %t1186, %fixslow372 ]
  %t1188 = or i64 %t1187, %a1
  %t1189 = and i64 %t1188, 7
  %t1190 = icmp eq i64 %t1189, 0
  br i1 %t1190, label %fixfast374, label %fixslow375
fixfast374:
  %t1191 = icmp slt i64 %t1187, %a1
  %t1192 = select i1 %t1191, i64 257, i64 1
  br label %fixmerge376
fixslow375:
  %t1193 = call i64 @rt_lt(i64 %t1187, i64 %a1)
  br label %fixmerge376
fixmerge376:
  %t1194 = phi i64 [ %t1192, %fixfast374 ], [ %t1193, %fixslow375 ]
  %t1195 = icmp ne i64 %t1194, 1
  br i1 %t1195, label %then377, label %else378
then377:
  %t1196 = and i64 %self, -8
  %t1197 = inttoptr i64 %t1196 to ptr
  %t1198 = getelementptr i64, ptr %t1197, i64 2
  %t1199 = load i64, ptr %t1198
  %t1200 = or i64 %t1199, %a2
  %t1201 = and i64 %t1200, 7
  %t1202 = icmp eq i64 %t1201, 0
  br i1 %t1202, label %fixfast379, label %fixslow380
fixfast379:
  %t1203 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t1199, i64 %a2)
  %t1204 = extractvalue {i64, i1} %t1203, 0
  %t1205 = extractvalue {i64, i1} %t1203, 1
  br i1 %t1205, label %fixslow380, label %fixmerge381
fixslow380:
  %t1206 = call i64 @rt_add(i64 %t1199, i64 %a2)
  br label %fixmerge381
fixmerge381:
  %t1207 = phi i64 [ %t1204, %fixfast379 ], [ %t1206, %fixslow380 ]
  %t1208 = call i64 @rt_string_ref(i64 %a0, i64 %t1207)
  %t1209 = call i64 @rt_char_to_integer(i64 %t1208)
  %t1210 = and i64 %self, -8
  %t1211 = inttoptr i64 %t1210 to ptr
  %t1212 = getelementptr i64, ptr %t1211, i64 3
  %t1213 = load i64, ptr %t1212
  %t1214 = call i64 @rt_string_ref(i64 %t1213, i64 %a2)
  %t1215 = call i64 @rt_char_to_integer(i64 %t1214)
  %t1216 = or i64 %t1209, %t1215
  %t1217 = and i64 %t1216, 7
  %t1218 = icmp eq i64 %t1217, 0
  br i1 %t1218, label %fixfast382, label %fixslow383
fixfast382:
  %t1219 = icmp eq i64 %t1209, %t1215
  %t1220 = select i1 %t1219, i64 257, i64 1
  br label %fixmerge384
fixslow383:
  %t1221 = call i64 @rt_num_eq(i64 %t1209, i64 %t1215)
  br label %fixmerge384
fixmerge384:
  %t1222 = phi i64 [ %t1220, %fixfast382 ], [ %t1221, %fixslow383 ]
  %t1223 = icmp ne i64 %t1222, 1
  br i1 %t1223, label %then385, label %else386
then385:
  %t1224 = or i64 %a2, 8
  %t1225 = and i64 %t1224, 7
  %t1226 = icmp eq i64 %t1225, 0
  br i1 %t1226, label %fixfast387, label %fixslow388
fixfast387:
  %t1227 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1228 = extractvalue {i64, i1} %t1227, 0
  %t1229 = extractvalue {i64, i1} %t1227, 1
  br i1 %t1229, label %fixslow388, label %fixmerge389
fixslow388:
  %t1230 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge389
fixmerge389:
  %t1231 = phi i64 [ %t1228, %fixfast387 ], [ %t1230, %fixslow388 ]
  %t1232 = musttail call fastcc i64 @"emit.internal:code_686"(i64 %self, i64 3, i64 %a0, i64 %a1, i64 %t1231, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1232
else386:
  ret i64 1
else378:
  %t1233 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t1233)
  %t1234 = and i64 %t1233, -8
  %t1235 = inttoptr i64 %t1234 to ptr
  %t1236 = load i64, ptr %t1235
  %t1237 = inttoptr i64 %t1236 to ptr
  %t1238 = call fastcc i64%t1237(i64 %t1233, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1239 = icmp ne i64 %t1238, 1
  br i1 %t1239, label %then390, label %else391
then390:
  %t1240 = call i64 @rt_string_length(i64 %t1238)
  %t1241 = musttail call fastcc i64 @"emit.internal:code_686"(i64 %self, i64 3, i64 %t1238, i64 %t1240, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1241
else391:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-match-at?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1242 = icmp eq i64 %argc, 4
  br i1 %t1242, label %argok393, label %arityerr392
arityerr392:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.105)
  unreachable
argok393:
  %t1243 = call i64 @rt_string_length(i64 %a3)
  %t1244 = call ptr @rt_alloc_words(i64 5)
  %t1245 = ptrtoint ptr %t1244 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_686" to i64), ptr %t1244
  %t1246 = or i64 %t1245, 4
  %t1247 = getelementptr i64, ptr %t1244, i64 1
  store i64 %t1243, ptr %t1247
  %t1248 = getelementptr i64, ptr %t1244, i64 2
  store i64 %a2, ptr %t1248
  %t1249 = getelementptr i64, ptr %t1244, i64 3
  store i64 %a3, ptr %t1249
  %t1250 = getelementptr i64, ptr %t1244, i64 4
  store i64 %t1246, ptr %t1250
  %t1251 = musttail call fastcc i64 @"emit.internal:code_686"(i64 %t1246, i64 3, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1251
}

define fastcc i64 @"emit.internal:code:rd-directive-end"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1255 = icmp eq i64 %argc, 4
  br i1 %t1255, label %argok395, label %arityerr394
arityerr394:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.107)
  unreachable
argok395:
  %t1256 = call i64 @rt_string_length(i64 %a3)
  %t1257 = or i64 %a2, %t1256
  %t1258 = and i64 %t1257, 7
  %t1259 = icmp eq i64 %t1258, 0
  br i1 %t1259, label %fixfast396, label %fixslow397
fixfast396:
  %t1260 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 %t1256)
  %t1261 = extractvalue {i64, i1} %t1260, 0
  %t1262 = extractvalue {i64, i1} %t1260, 1
  br i1 %t1262, label %fixslow397, label %fixmerge398
fixslow397:
  %t1263 = call i64 @rt_add(i64 %a2, i64 %t1256)
  br label %fixmerge398
fixmerge398:
  %t1264 = phi i64 [ %t1261, %fixfast396 ], [ %t1263, %fixslow397 ]
  %t1265 = load i64, ptr @"emit.internal:rd-match-at?"
  call void @rt_check_callable(i64 %t1265)
  %t1266 = and i64 %t1265, -8
  %t1267 = inttoptr i64 %t1266 to ptr
  %t1268 = load i64, ptr %t1267
  %t1269 = inttoptr i64 %t1268 to ptr
  %t1270 = call fastcc i64%t1269(i64 %t1265, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1271 = icmp ne i64 %t1270, 1
  br i1 %t1271, label %then399, label %else400
then399:
  %t1272 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t1272)
  %t1273 = and i64 %t1272, -8
  %t1274 = inttoptr i64 %t1273 to ptr
  %t1275 = load i64, ptr %t1274
  %t1276 = inttoptr i64 %t1275 to ptr
  %t1277 = call fastcc i64%t1276(i64 %t1272, i64 3, i64 %a0, i64 %a1, i64 %t1264, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1278 = call i64 @rt_not(i64 %t1277)
  %t1279 = icmp ne i64 %t1278, 1
  br i1 %t1279, label %then401, label %else402
then401:
  br label %merge403
else402:
  %t1280 = call i64 @rt_string_ref(i64 %t1277, i64 %t1264)
  %t1281 = load i64, ptr @"emit.internal:rd-delim?"
  call void @rt_check_callable(i64 %t1281)
  %t1282 = and i64 %t1281, -8
  %t1283 = inttoptr i64 %t1282 to ptr
  %t1284 = load i64, ptr %t1283
  %t1285 = inttoptr i64 %t1284 to ptr
  %t1286 = call fastcc i64%t1285(i64 %t1281, i64 1, i64 %t1280, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge403
merge403:
  %t1287 = phi i64 [ %t1278, %then401 ], [ %t1286, %else402 ]
  %t1288 = icmp ne i64 %t1287, 1
  br i1 %t1288, label %then404, label %else405
then404:
  ret i64 %t1264
else405:
  ret i64 1
else400:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-skip-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1292 = icmp eq i64 %argc, 3
  br i1 %t1292, label %argok407, label %arityerr406
arityerr406:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.109)
  unreachable
argok407:
  %t1293 = or i64 %a2, %a1
  %t1294 = and i64 %t1293, 7
  %t1295 = icmp eq i64 %t1294, 0
  br i1 %t1295, label %fixfast408, label %fixslow409
fixfast408:
  %t1296 = icmp slt i64 %a2, %a1
  %t1297 = select i1 %t1296, i64 257, i64 1
  br label %fixmerge410
fixslow409:
  %t1298 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge410
fixmerge410:
  %t1299 = phi i64 [ %t1297, %fixfast408 ], [ %t1298, %fixslow409 ]
  %t1300 = icmp ne i64 %t1299, 1
  br i1 %t1300, label %then411, label %else412
then411:
  %t1301 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1302 = call i64 @rt_char_to_integer(i64 %t1301)
  %t1303 = or i64 %t1302, 80
  %t1304 = and i64 %t1303, 7
  %t1305 = icmp eq i64 %t1304, 0
  br i1 %t1305, label %fixfast413, label %fixslow414
fixfast413:
  %t1306 = icmp eq i64 %t1302, 80
  %t1307 = select i1 %t1306, i64 257, i64 1
  br label %fixmerge415
fixslow414:
  %t1308 = call i64 @rt_num_eq(i64 %t1302, i64 80)
  br label %fixmerge415
fixmerge415:
  %t1309 = phi i64 [ %t1307, %fixfast413 ], [ %t1308, %fixslow414 ]
  %t1310 = icmp ne i64 %t1309, 1
  br i1 %t1310, label %then416, label %else417
then416:
  %t1311 = or i64 %a2, 8
  %t1312 = and i64 %t1311, 7
  %t1313 = icmp eq i64 %t1312, 0
  br i1 %t1313, label %fixfast418, label %fixslow419
fixfast418:
  %t1314 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1315 = extractvalue {i64, i1} %t1314, 0
  %t1316 = extractvalue {i64, i1} %t1314, 1
  br i1 %t1316, label %fixslow419, label %fixmerge420
fixslow419:
  %t1317 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge420
fixmerge420:
  %t1318 = phi i64 [ %t1315, %fixfast418 ], [ %t1317, %fixslow419 ]
  ret i64 %t1318
else417:
  %t1319 = or i64 %a2, 8
  %t1320 = and i64 %t1319, 7
  %t1321 = icmp eq i64 %t1320, 0
  br i1 %t1321, label %fixfast421, label %fixslow422
fixfast421:
  %t1322 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1323 = extractvalue {i64, i1} %t1322, 0
  %t1324 = extractvalue {i64, i1} %t1322, 1
  br i1 %t1324, label %fixslow422, label %fixmerge423
fixslow422:
  %t1325 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge423
fixmerge423:
  %t1326 = phi i64 [ %t1323, %fixfast421 ], [ %t1325, %fixslow422 ]
  %t1327 = load i64, ptr @"emit.internal:rd-skip-line"
  call void @rt_check_callable(i64 %t1327)
  %t1328 = and i64 %t1327, -8
  %t1329 = inttoptr i64 %t1328 to ptr
  %t1330 = load i64, ptr %t1329
  %t1331 = inttoptr i64 %t1330 to ptr
  %t1332 = musttail call fastcc i64 %t1331(i64 %t1327, i64 3, i64 %a0, i64 %a1, i64 %t1326, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1332
else412:
  %t1333 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t1333)
  %t1334 = and i64 %t1333, -8
  %t1335 = inttoptr i64 %t1334 to ptr
  %t1336 = load i64, ptr %t1335
  %t1337 = inttoptr i64 %t1336 to ptr
  %t1338 = call fastcc i64%t1337(i64 %t1333, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1339 = icmp ne i64 %t1338, 1
  br i1 %t1339, label %then424, label %else425
then424:
  %t1340 = call i64 @rt_string_length(i64 %t1338)
  %t1341 = load i64, ptr @"emit.internal:rd-skip-line"
  call void @rt_check_callable(i64 %t1341)
  %t1342 = and i64 %t1341, -8
  %t1343 = inttoptr i64 %t1342 to ptr
  %t1344 = load i64, ptr %t1343
  %t1345 = inttoptr i64 %t1344 to ptr
  %t1346 = musttail call fastcc i64 %t1345(i64 %t1341, i64 3, i64 %t1338, i64 %t1340, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1346
else425:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-block-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1350 = icmp eq i64 %argc, 3
  br i1 %t1350, label %argok427, label %arityerr426
arityerr426:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.111)
  unreachable
argok427:
  %t1351 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1352 = call i64 @rt_char_to_integer(i64 %t1351)
  %t1353 = or i64 %t1352, 280
  %t1354 = and i64 %t1353, 7
  %t1355 = icmp eq i64 %t1354, 0
  br i1 %t1355, label %fixfast428, label %fixslow429
fixfast428:
  %t1356 = icmp eq i64 %t1352, 280
  %t1357 = select i1 %t1356, i64 257, i64 1
  br label %fixmerge430
fixslow429:
  %t1358 = call i64 @rt_num_eq(i64 %t1352, i64 280)
  br label %fixmerge430
fixmerge430:
  %t1359 = phi i64 [ %t1357, %fixfast428 ], [ %t1358, %fixslow429 ]
  %t1360 = icmp ne i64 %t1359, 1
  br i1 %t1360, label %then431, label %else432
then431:
  %t1361 = or i64 %a2, 8
  %t1362 = and i64 %t1361, 7
  %t1363 = icmp eq i64 %t1362, 0
  br i1 %t1363, label %fixfast433, label %fixslow434
fixfast433:
  %t1364 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1365 = extractvalue {i64, i1} %t1364, 0
  %t1366 = extractvalue {i64, i1} %t1364, 1
  br i1 %t1366, label %fixslow434, label %fixmerge435
fixslow434:
  %t1367 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge435
fixmerge435:
  %t1368 = phi i64 [ %t1365, %fixfast433 ], [ %t1367, %fixslow434 ]
  %t1369 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t1369)
  %t1370 = and i64 %t1369, -8
  %t1371 = inttoptr i64 %t1370 to ptr
  %t1372 = load i64, ptr %t1371
  %t1373 = inttoptr i64 %t1372 to ptr
  %t1374 = call fastcc i64%t1373(i64 %t1369, i64 3, i64 %a0, i64 %a1, i64 %t1368, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1375 = icmp ne i64 %t1374, 1
  br i1 %t1375, label %then436, label %else437
then436:
  %t1376 = or i64 %a2, 8
  %t1377 = and i64 %t1376, 7
  %t1378 = icmp eq i64 %t1377, 0
  br i1 %t1378, label %fixfast438, label %fixslow439
fixfast438:
  %t1379 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1380 = extractvalue {i64, i1} %t1379, 0
  %t1381 = extractvalue {i64, i1} %t1379, 1
  br i1 %t1381, label %fixslow439, label %fixmerge440
fixslow439:
  %t1382 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge440
fixmerge440:
  %t1383 = phi i64 [ %t1380, %fixfast438 ], [ %t1382, %fixslow439 ]
  %t1384 = call i64 @rt_string_ref(i64 %t1374, i64 %t1383)
  %t1385 = call i64 @rt_char_to_integer(i64 %t1384)
  %t1386 = or i64 %t1385, 992
  %t1387 = and i64 %t1386, 7
  %t1388 = icmp eq i64 %t1387, 0
  br i1 %t1388, label %fixfast441, label %fixslow442
fixfast441:
  %t1389 = icmp eq i64 %t1385, 992
  %t1390 = select i1 %t1389, i64 257, i64 1
  br label %fixmerge443
fixslow442:
  %t1391 = call i64 @rt_num_eq(i64 %t1385, i64 992)
  br label %fixmerge443
fixmerge443:
  %t1392 = phi i64 [ %t1390, %fixfast441 ], [ %t1391, %fixslow442 ]
  ret i64 %t1392
else437:
  ret i64 1
else432:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-skip-block"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1396 = icmp eq i64 %argc, 5
  br i1 %t1396, label %argok445, label %arityerr444
arityerr444:
  call void @rt_arity_error(i64 5, i64 %argc, ptr @.proc.113)
  unreachable
argok445:
  %t1397 = or i64 %a2, 8
  %t1398 = and i64 %t1397, 7
  %t1399 = icmp eq i64 %t1398, 0
  br i1 %t1399, label %fixfast446, label %fixslow447
fixfast446:
  %t1400 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1401 = extractvalue {i64, i1} %t1400, 0
  %t1402 = extractvalue {i64, i1} %t1400, 1
  br i1 %t1402, label %fixslow447, label %fixmerge448
fixslow447:
  %t1403 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge448
fixmerge448:
  %t1404 = phi i64 [ %t1401, %fixfast446 ], [ %t1403, %fixslow447 ]
  %t1405 = or i64 %t1404, %a1
  %t1406 = and i64 %t1405, 7
  %t1407 = icmp eq i64 %t1406, 0
  br i1 %t1407, label %fixfast449, label %fixslow450
fixfast449:
  %t1408 = icmp slt i64 %t1404, %a1
  %t1409 = select i1 %t1408, i64 257, i64 1
  br label %fixmerge451
fixslow450:
  %t1410 = call i64 @rt_lt(i64 %t1404, i64 %a1)
  br label %fixmerge451
fixmerge451:
  %t1411 = phi i64 [ %t1409, %fixfast449 ], [ %t1410, %fixslow450 ]
  %t1412 = icmp ne i64 %t1411, 1
  br i1 %t1412, label %then452, label %else453
then452:
  %t1413 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1414 = call i64 @rt_char_to_integer(i64 %t1413)
  %t1415 = or i64 %a2, 8
  %t1416 = and i64 %t1415, 7
  %t1417 = icmp eq i64 %t1416, 0
  br i1 %t1417, label %fixfast454, label %fixslow455
fixfast454:
  %t1418 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1419 = extractvalue {i64, i1} %t1418, 0
  %t1420 = extractvalue {i64, i1} %t1418, 1
  br i1 %t1420, label %fixslow455, label %fixmerge456
fixslow455:
  %t1421 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge456
fixmerge456:
  %t1422 = phi i64 [ %t1419, %fixfast454 ], [ %t1421, %fixslow455 ]
  %t1423 = call i64 @rt_string_ref(i64 %a0, i64 %t1422)
  %t1424 = call i64 @rt_char_to_integer(i64 %t1423)
  %t1425 = or i64 %t1414, 992
  %t1426 = and i64 %t1425, 7
  %t1427 = icmp eq i64 %t1426, 0
  br i1 %t1427, label %fixfast457, label %fixslow458
fixfast457:
  %t1428 = icmp eq i64 %t1414, 992
  %t1429 = select i1 %t1428, i64 257, i64 1
  br label %fixmerge459
fixslow458:
  %t1430 = call i64 @rt_num_eq(i64 %t1414, i64 992)
  br label %fixmerge459
fixmerge459:
  %t1431 = phi i64 [ %t1429, %fixfast457 ], [ %t1430, %fixslow458 ]
  %t1432 = icmp ne i64 %t1431, 1
  br i1 %t1432, label %then460, label %else461
then460:
  %t1433 = or i64 %t1424, 280
  %t1434 = and i64 %t1433, 7
  %t1435 = icmp eq i64 %t1434, 0
  br i1 %t1435, label %fixfast463, label %fixslow464
fixfast463:
  %t1436 = icmp eq i64 %t1424, 280
  %t1437 = select i1 %t1436, i64 257, i64 1
  br label %fixmerge465
fixslow464:
  %t1438 = call i64 @rt_num_eq(i64 %t1424, i64 280)
  br label %fixmerge465
fixmerge465:
  %t1439 = phi i64 [ %t1437, %fixfast463 ], [ %t1438, %fixslow464 ]
  br label %merge462
else461:
  br label %merge462
merge462:
  %t1440 = phi i64 [ %t1439, %fixmerge465 ], [ 1, %else461 ]
  %t1441 = icmp ne i64 %t1440, 1
  br i1 %t1441, label %then466, label %else467
then466:
  %t1442 = or i64 %a3, 8
  %t1443 = and i64 %t1442, 7
  %t1444 = icmp eq i64 %t1443, 0
  br i1 %t1444, label %fixfast468, label %fixslow469
fixfast468:
  %t1445 = icmp eq i64 %a3, 8
  %t1446 = select i1 %t1445, i64 257, i64 1
  br label %fixmerge470
fixslow469:
  %t1447 = call i64 @rt_num_eq(i64 %a3, i64 8)
  br label %fixmerge470
fixmerge470:
  %t1448 = phi i64 [ %t1446, %fixfast468 ], [ %t1447, %fixslow469 ]
  %t1449 = icmp ne i64 %t1448, 1
  br i1 %t1449, label %then471, label %else472
then471:
  %t1450 = or i64 %a2, 16
  %t1451 = and i64 %t1450, 7
  %t1452 = icmp eq i64 %t1451, 0
  br i1 %t1452, label %fixfast473, label %fixslow474
fixfast473:
  %t1453 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t1454 = extractvalue {i64, i1} %t1453, 0
  %t1455 = extractvalue {i64, i1} %t1453, 1
  br i1 %t1455, label %fixslow474, label %fixmerge475
fixslow474:
  %t1456 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge475
fixmerge475:
  %t1457 = phi i64 [ %t1454, %fixfast473 ], [ %t1456, %fixslow474 ]
  ret i64 %t1457
else472:
  %t1458 = or i64 %a2, 16
  %t1459 = and i64 %t1458, 7
  %t1460 = icmp eq i64 %t1459, 0
  br i1 %t1460, label %fixfast476, label %fixslow477
fixfast476:
  %t1461 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t1462 = extractvalue {i64, i1} %t1461, 0
  %t1463 = extractvalue {i64, i1} %t1461, 1
  br i1 %t1463, label %fixslow477, label %fixmerge478
fixslow477:
  %t1464 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge478
fixmerge478:
  %t1465 = phi i64 [ %t1462, %fixfast476 ], [ %t1464, %fixslow477 ]
  %t1466 = or i64 %a3, 8
  %t1467 = and i64 %t1466, 7
  %t1468 = icmp eq i64 %t1467, 0
  br i1 %t1468, label %fixfast479, label %fixslow480
fixfast479:
  %t1469 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a3, i64 8)
  %t1470 = extractvalue {i64, i1} %t1469, 0
  %t1471 = extractvalue {i64, i1} %t1469, 1
  br i1 %t1471, label %fixslow480, label %fixmerge481
fixslow480:
  %t1472 = call i64 @rt_sub(i64 %a3, i64 8)
  br label %fixmerge481
fixmerge481:
  %t1473 = phi i64 [ %t1470, %fixfast479 ], [ %t1472, %fixslow480 ]
  %t1474 = load i64, ptr @"emit.internal:rd-skip-block"
  call void @rt_check_callable(i64 %t1474)
  %t1475 = and i64 %t1474, -8
  %t1476 = inttoptr i64 %t1475 to ptr
  %t1477 = load i64, ptr %t1476
  %t1478 = inttoptr i64 %t1477 to ptr
  %t1479 = musttail call fastcc i64 %t1478(i64 %t1474, i64 5, i64 %a0, i64 %a1, i64 %t1465, i64 %t1473, i64 %a4, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1479
else467:
  %t1480 = or i64 %t1414, 280
  %t1481 = and i64 %t1480, 7
  %t1482 = icmp eq i64 %t1481, 0
  br i1 %t1482, label %fixfast482, label %fixslow483
fixfast482:
  %t1483 = icmp eq i64 %t1414, 280
  %t1484 = select i1 %t1483, i64 257, i64 1
  br label %fixmerge484
fixslow483:
  %t1485 = call i64 @rt_num_eq(i64 %t1414, i64 280)
  br label %fixmerge484
fixmerge484:
  %t1486 = phi i64 [ %t1484, %fixfast482 ], [ %t1485, %fixslow483 ]
  %t1487 = icmp ne i64 %t1486, 1
  br i1 %t1487, label %then485, label %else486
then485:
  %t1488 = or i64 %t1424, 992
  %t1489 = and i64 %t1488, 7
  %t1490 = icmp eq i64 %t1489, 0
  br i1 %t1490, label %fixfast488, label %fixslow489
fixfast488:
  %t1491 = icmp eq i64 %t1424, 992
  %t1492 = select i1 %t1491, i64 257, i64 1
  br label %fixmerge490
fixslow489:
  %t1493 = call i64 @rt_num_eq(i64 %t1424, i64 992)
  br label %fixmerge490
fixmerge490:
  %t1494 = phi i64 [ %t1492, %fixfast488 ], [ %t1493, %fixslow489 ]
  br label %merge487
else486:
  br label %merge487
merge487:
  %t1495 = phi i64 [ %t1494, %fixmerge490 ], [ 1, %else486 ]
  %t1496 = icmp ne i64 %t1495, 1
  br i1 %t1496, label %then491, label %else492
then491:
  %t1497 = or i64 %a2, 16
  %t1498 = and i64 %t1497, 7
  %t1499 = icmp eq i64 %t1498, 0
  br i1 %t1499, label %fixfast493, label %fixslow494
fixfast493:
  %t1500 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t1501 = extractvalue {i64, i1} %t1500, 0
  %t1502 = extractvalue {i64, i1} %t1500, 1
  br i1 %t1502, label %fixslow494, label %fixmerge495
fixslow494:
  %t1503 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge495
fixmerge495:
  %t1504 = phi i64 [ %t1501, %fixfast493 ], [ %t1503, %fixslow494 ]
  %t1505 = or i64 %a3, 8
  %t1506 = and i64 %t1505, 7
  %t1507 = icmp eq i64 %t1506, 0
  br i1 %t1507, label %fixfast496, label %fixslow497
fixfast496:
  %t1508 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a3, i64 8)
  %t1509 = extractvalue {i64, i1} %t1508, 0
  %t1510 = extractvalue {i64, i1} %t1508, 1
  br i1 %t1510, label %fixslow497, label %fixmerge498
fixslow497:
  %t1511 = call i64 @rt_add(i64 %a3, i64 8)
  br label %fixmerge498
fixmerge498:
  %t1512 = phi i64 [ %t1509, %fixfast496 ], [ %t1511, %fixslow497 ]
  %t1513 = load i64, ptr @"emit.internal:rd-skip-block"
  call void @rt_check_callable(i64 %t1513)
  %t1514 = and i64 %t1513, -8
  %t1515 = inttoptr i64 %t1514 to ptr
  %t1516 = load i64, ptr %t1515
  %t1517 = inttoptr i64 %t1516 to ptr
  %t1518 = musttail call fastcc i64 %t1517(i64 %t1513, i64 5, i64 %a0, i64 %a1, i64 %t1504, i64 %t1512, i64 %a4, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1518
else492:
  %t1519 = or i64 %a2, 8
  %t1520 = and i64 %t1519, 7
  %t1521 = icmp eq i64 %t1520, 0
  br i1 %t1521, label %fixfast499, label %fixslow500
fixfast499:
  %t1522 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1523 = extractvalue {i64, i1} %t1522, 0
  %t1524 = extractvalue {i64, i1} %t1522, 1
  br i1 %t1524, label %fixslow500, label %fixmerge501
fixslow500:
  %t1525 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge501
fixmerge501:
  %t1526 = phi i64 [ %t1523, %fixfast499 ], [ %t1525, %fixslow500 ]
  %t1527 = load i64, ptr @"emit.internal:rd-skip-block"
  call void @rt_check_callable(i64 %t1527)
  %t1528 = and i64 %t1527, -8
  %t1529 = inttoptr i64 %t1528 to ptr
  %t1530 = load i64, ptr %t1529
  %t1531 = inttoptr i64 %t1530 to ptr
  %t1532 = musttail call fastcc i64 %t1531(i64 %t1527, i64 5, i64 %a0, i64 %a1, i64 %t1526, i64 %a3, i64 %a4, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1532
else453:
  %t1533 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t1533)
  %t1534 = and i64 %t1533, -8
  %t1535 = inttoptr i64 %t1534 to ptr
  %t1536 = load i64, ptr %t1535
  %t1537 = inttoptr i64 %t1536 to ptr
  %t1538 = call fastcc i64%t1537(i64 %t1533, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1539 = icmp ne i64 %t1538, 1
  br i1 %t1539, label %then502, label %else503
then502:
  %t1540 = call i64 @rt_string_length(i64 %t1538)
  %t1541 = load i64, ptr @"emit.internal:rd-skip-block"
  call void @rt_check_callable(i64 %t1541)
  %t1542 = and i64 %t1541, -8
  %t1543 = inttoptr i64 %t1542 to ptr
  %t1544 = load i64, ptr %t1543
  %t1545 = inttoptr i64 %t1544 to ptr
  %t1546 = musttail call fastcc i64 %t1545(i64 %t1541, i64 5, i64 %t1538, i64 %t1540, i64 %a2, i64 %a3, i64 %a4, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1546
else503:
  %t1547 = load i64, ptr @"emit.internal:rd-fail-code"
  call void @rt_check_callable(i64 %t1547)
  %t1548 = and i64 %t1547, -8
  %t1549 = inttoptr i64 %t1548 to ptr
  %t1550 = load i64, ptr %t1549
  %t1551 = inttoptr i64 %t1550 to ptr
  %t1552 = musttail call fastcc i64 %t1551(i64 %t1547, i64 1, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1552
}

define fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1556 = icmp eq i64 %argc, 4
  br i1 %t1556, label %argok505, label %arityerr504
arityerr504:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.115)
  unreachable
argok505:
  %t1557 = or i64 0, %a2
  %t1558 = and i64 %t1557, 7
  %t1559 = icmp eq i64 %t1558, 0
  br i1 %t1559, label %fixfast506, label %fixslow507
fixfast506:
  %t1560 = icmp slt i64 0, %a2
  %t1561 = select i1 %t1560, i64 257, i64 1
  br label %fixmerge508
fixslow507:
  %t1562 = call i64 @rt_lt(i64 0, i64 %a2)
  br label %fixmerge508
fixmerge508:
  %t1563 = phi i64 [ %t1561, %fixfast506 ], [ %t1562, %fixslow507 ]
  %t1564 = icmp ne i64 %t1563, 1
  br i1 %t1564, label %then509, label %else510
then509:
  br label %merge511
else510:
  %t1565 = or i64 0, %a2
  %t1566 = and i64 %t1565, 7
  %t1567 = icmp eq i64 %t1566, 0
  br i1 %t1567, label %fixfast512, label %fixslow513
fixfast512:
  %t1568 = icmp eq i64 0, %a2
  %t1569 = select i1 %t1568, i64 257, i64 1
  br label %fixmerge514
fixslow513:
  %t1570 = call i64 @rt_num_eq(i64 0, i64 %a2)
  br label %fixmerge514
fixmerge514:
  %t1571 = phi i64 [ %t1569, %fixfast512 ], [ %t1570, %fixslow513 ]
  br label %merge511
merge511:
  %t1572 = phi i64 [ 257, %then509 ], [ %t1571, %fixmerge514 ]
  %t1573 = icmp ne i64 %t1572, 1
  br i1 %t1573, label %then515, label %else516
then515:
  %t1574 = or i64 %a2, %a1
  %t1575 = and i64 %t1574, 7
  %t1576 = icmp eq i64 %t1575, 0
  br i1 %t1576, label %fixfast518, label %fixslow519
fixfast518:
  %t1577 = icmp slt i64 %a2, %a1
  %t1578 = select i1 %t1577, i64 257, i64 1
  br label %fixmerge520
fixslow519:
  %t1579 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge520
fixmerge520:
  %t1580 = phi i64 [ %t1578, %fixfast518 ], [ %t1579, %fixslow519 ]
  br label %merge517
else516:
  br label %merge517
merge517:
  %t1581 = phi i64 [ %t1580, %fixmerge520 ], [ 1, %else516 ]
  %t1582 = icmp ne i64 %t1581, 1
  br i1 %t1582, label %then521, label %else522
then521:
  %t1583 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1584 = load i64, ptr @"emit.internal:rd-ws?"
  call void @rt_check_callable(i64 %t1584)
  %t1585 = and i64 %t1584, -8
  %t1586 = inttoptr i64 %t1585 to ptr
  %t1587 = load i64, ptr %t1586
  %t1588 = inttoptr i64 %t1587 to ptr
  %t1589 = call fastcc i64%t1588(i64 %t1584, i64 1, i64 %t1583, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1590 = icmp ne i64 %t1589, 1
  br i1 %t1590, label %then523, label %else524
then523:
  %t1591 = or i64 %a2, 8
  %t1592 = and i64 %t1591, 7
  %t1593 = icmp eq i64 %t1592, 0
  br i1 %t1593, label %fixfast525, label %fixslow526
fixfast525:
  %t1594 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1595 = extractvalue {i64, i1} %t1594, 0
  %t1596 = extractvalue {i64, i1} %t1594, 1
  br i1 %t1596, label %fixslow526, label %fixmerge527
fixslow526:
  %t1597 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge527
fixmerge527:
  %t1598 = phi i64 [ %t1595, %fixfast525 ], [ %t1597, %fixslow526 ]
  %t1599 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1599)
  %t1600 = and i64 %t1599, -8
  %t1601 = inttoptr i64 %t1600 to ptr
  %t1602 = load i64, ptr %t1601
  %t1603 = inttoptr i64 %t1602 to ptr
  %t1604 = musttail call fastcc i64 %t1603(i64 %t1599, i64 4, i64 %a0, i64 %a1, i64 %t1598, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1604
else524:
  %t1605 = call i64 @rt_char_to_integer(i64 %t1583)
  %t1606 = or i64 %t1605, 472
  %t1607 = and i64 %t1606, 7
  %t1608 = icmp eq i64 %t1607, 0
  br i1 %t1608, label %fixfast528, label %fixslow529
fixfast528:
  %t1609 = icmp eq i64 %t1605, 472
  %t1610 = select i1 %t1609, i64 257, i64 1
  br label %fixmerge530
fixslow529:
  %t1611 = call i64 @rt_num_eq(i64 %t1605, i64 472)
  br label %fixmerge530
fixmerge530:
  %t1612 = phi i64 [ %t1610, %fixfast528 ], [ %t1611, %fixslow529 ]
  %t1613 = icmp ne i64 %t1612, 1
  br i1 %t1613, label %then531, label %else532
then531:
  %t1614 = or i64 %a2, 8
  %t1615 = and i64 %t1614, 7
  %t1616 = icmp eq i64 %t1615, 0
  br i1 %t1616, label %fixfast533, label %fixslow534
fixfast533:
  %t1617 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1618 = extractvalue {i64, i1} %t1617, 0
  %t1619 = extractvalue {i64, i1} %t1617, 1
  br i1 %t1619, label %fixslow534, label %fixmerge535
fixslow534:
  %t1620 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge535
fixmerge535:
  %t1621 = phi i64 [ %t1618, %fixfast533 ], [ %t1620, %fixslow534 ]
  %t1622 = load i64, ptr @"emit.internal:rd-skip-line"
  call void @rt_check_callable(i64 %t1622)
  %t1623 = and i64 %t1622, -8
  %t1624 = inttoptr i64 %t1623 to ptr
  %t1625 = load i64, ptr %t1624
  %t1626 = inttoptr i64 %t1625 to ptr
  %t1627 = call fastcc i64%t1626(i64 %t1622, i64 3, i64 %a0, i64 %a1, i64 %t1621, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1628 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1628)
  %t1629 = and i64 %t1628, -8
  %t1630 = inttoptr i64 %t1629 to ptr
  %t1631 = load i64, ptr %t1630
  %t1632 = inttoptr i64 %t1631 to ptr
  %t1633 = musttail call fastcc i64 %t1632(i64 %t1628, i64 4, i64 %a0, i64 %a1, i64 %t1627, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1633
else532:
  %t1634 = load i64, ptr @"emit.internal:rd-block-open?"
  call void @rt_check_callable(i64 %t1634)
  %t1635 = and i64 %t1634, -8
  %t1636 = inttoptr i64 %t1635 to ptr
  %t1637 = load i64, ptr %t1636
  %t1638 = inttoptr i64 %t1637 to ptr
  %t1639 = call fastcc i64%t1638(i64 %t1634, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1640 = icmp ne i64 %t1639, 1
  br i1 %t1640, label %then536, label %else537
then536:
  %t1641 = or i64 %a2, 16
  %t1642 = and i64 %t1641, 7
  %t1643 = icmp eq i64 %t1642, 0
  br i1 %t1643, label %fixfast538, label %fixslow539
fixfast538:
  %t1644 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t1645 = extractvalue {i64, i1} %t1644, 0
  %t1646 = extractvalue {i64, i1} %t1644, 1
  br i1 %t1646, label %fixslow539, label %fixmerge540
fixslow539:
  %t1647 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge540
fixmerge540:
  %t1648 = phi i64 [ %t1645, %fixfast538 ], [ %t1647, %fixslow539 ]
  %t1649 = load i64, ptr @"emit.internal:rd-skip-block"
  call void @rt_check_callable(i64 %t1649)
  %t1650 = and i64 %t1649, -8
  %t1651 = inttoptr i64 %t1650 to ptr
  %t1652 = load i64, ptr %t1651
  %t1653 = inttoptr i64 %t1652 to ptr
  %t1654 = call fastcc i64%t1653(i64 %t1649, i64 5, i64 %a0, i64 %a1, i64 %t1648, i64 8, i64 %a2, i64 0, i64 0, i64 0, ptr null)
  %t1655 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t1655)
  %t1656 = and i64 %t1655, -8
  %t1657 = inttoptr i64 %t1656 to ptr
  %t1658 = load i64, ptr %t1657
  %t1659 = inttoptr i64 %t1658 to ptr
  %t1660 = call fastcc i64%t1659(i64 %t1655, i64 1, i64 %t1654, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1661 = icmp ne i64 %t1660, 1
  br i1 %t1661, label %then541, label %else542
then541:
  ret i64 %t1654
else542:
  %t1662 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1662)
  %t1663 = and i64 %t1662, -8
  %t1664 = inttoptr i64 %t1663 to ptr
  %t1665 = load i64, ptr %t1664
  %t1666 = inttoptr i64 %t1665 to ptr
  %t1667 = musttail call fastcc i64 %t1666(i64 %t1662, i64 4, i64 %a0, i64 %a1, i64 %t1654, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1667
else537:
  %t1668 = ptrtoint ptr @.str.obj.117 to i64
  %t1669 = or i64 %t1668, 7
  %t1670 = load i64, ptr @"emit.internal:rd-directive-end"
  call void @rt_check_callable(i64 %t1670)
  %t1671 = and i64 %t1670, -8
  %t1672 = inttoptr i64 %t1671 to ptr
  %t1673 = load i64, ptr %t1672
  %t1674 = inttoptr i64 %t1673 to ptr
  %t1675 = call fastcc i64%t1674(i64 %t1670, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %t1669, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1676 = icmp ne i64 %t1675, 1
  br i1 %t1676, label %then543, label %else544
then543:
  %t1677 = load i64, ptr @"emit.internal:rd-set-fold!"
  call void @rt_check_callable(i64 %t1677)
  %t1678 = and i64 %t1677, -8
  %t1679 = inttoptr i64 %t1678 to ptr
  %t1680 = load i64, ptr %t1679
  %t1681 = inttoptr i64 %t1680 to ptr
  %t1682 = call fastcc i64%t1681(i64 %t1677, i64 2, i64 %a3, i64 257, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1683 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1683)
  %t1684 = and i64 %t1683, -8
  %t1685 = inttoptr i64 %t1684 to ptr
  %t1686 = load i64, ptr %t1685
  %t1687 = inttoptr i64 %t1686 to ptr
  %t1688 = musttail call fastcc i64 %t1687(i64 %t1683, i64 4, i64 %a0, i64 %a1, i64 %t1675, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1688
else544:
  %t1689 = ptrtoint ptr @.str.obj.119 to i64
  %t1690 = or i64 %t1689, 7
  %t1691 = load i64, ptr @"emit.internal:rd-directive-end"
  call void @rt_check_callable(i64 %t1691)
  %t1692 = and i64 %t1691, -8
  %t1693 = inttoptr i64 %t1692 to ptr
  %t1694 = load i64, ptr %t1693
  %t1695 = inttoptr i64 %t1694 to ptr
  %t1696 = call fastcc i64%t1695(i64 %t1691, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %t1690, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1697 = icmp ne i64 %t1696, 1
  br i1 %t1697, label %then545, label %else546
then545:
  %t1698 = load i64, ptr @"emit.internal:rd-set-fold!"
  call void @rt_check_callable(i64 %t1698)
  %t1699 = and i64 %t1698, -8
  %t1700 = inttoptr i64 %t1699 to ptr
  %t1701 = load i64, ptr %t1700
  %t1702 = inttoptr i64 %t1701 to ptr
  %t1703 = call fastcc i64%t1702(i64 %t1698, i64 2, i64 %a3, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1704 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1704)
  %t1705 = and i64 %t1704, -8
  %t1706 = inttoptr i64 %t1705 to ptr
  %t1707 = load i64, ptr %t1706
  %t1708 = inttoptr i64 %t1707 to ptr
  %t1709 = musttail call fastcc i64 %t1708(i64 %t1704, i64 4, i64 %a0, i64 %a1, i64 %t1696, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1709
else546:
  ret i64 %a2
else522:
  %t1710 = or i64 %a2, 0
  %t1711 = and i64 %t1710, 7
  %t1712 = icmp eq i64 %t1711, 0
  br i1 %t1712, label %fixfast547, label %fixslow548
fixfast547:
  %t1713 = icmp slt i64 %a2, 0
  %t1714 = select i1 %t1713, i64 257, i64 1
  br label %fixmerge549
fixslow548:
  %t1715 = call i64 @rt_lt(i64 %a2, i64 0)
  br label %fixmerge549
fixmerge549:
  %t1716 = phi i64 [ %t1714, %fixfast547 ], [ %t1715, %fixslow548 ]
  %t1717 = icmp ne i64 %t1716, 1
  br i1 %t1717, label %then550, label %else551
then550:
  ret i64 %a2
else551:
  %t1718 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t1718)
  %t1719 = and i64 %t1718, -8
  %t1720 = inttoptr i64 %t1719 to ptr
  %t1721 = load i64, ptr %t1720
  %t1722 = inttoptr i64 %t1721 to ptr
  %t1723 = call fastcc i64%t1722(i64 %t1718, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1724 = icmp ne i64 %t1723, 1
  br i1 %t1724, label %then552, label %else553
then552:
  %t1725 = call i64 @rt_string_length(i64 %t1723)
  %t1726 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1726)
  %t1727 = and i64 %t1726, -8
  %t1728 = inttoptr i64 %t1727 to ptr
  %t1729 = load i64, ptr %t1728
  %t1730 = inttoptr i64 %t1729 to ptr
  %t1731 = musttail call fastcc i64 %t1730(i64 %t1726, i64 4, i64 %t1723, i64 %t1725, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1731
else553:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-token-end"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1735 = icmp eq i64 %argc, 3
  br i1 %t1735, label %argok555, label %arityerr554
arityerr554:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.121)
  unreachable
argok555:
  %t1736 = or i64 %a2, %a1
  %t1737 = and i64 %t1736, 7
  %t1738 = icmp eq i64 %t1737, 0
  br i1 %t1738, label %fixfast556, label %fixslow557
fixfast556:
  %t1739 = icmp slt i64 %a2, %a1
  %t1740 = select i1 %t1739, i64 257, i64 1
  br label %fixmerge558
fixslow557:
  %t1741 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge558
fixmerge558:
  %t1742 = phi i64 [ %t1740, %fixfast556 ], [ %t1741, %fixslow557 ]
  %t1743 = icmp ne i64 %t1742, 1
  br i1 %t1743, label %then559, label %else560
then559:
  %t1744 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1745 = load i64, ptr @"emit.internal:rd-delim?"
  call void @rt_check_callable(i64 %t1745)
  %t1746 = and i64 %t1745, -8
  %t1747 = inttoptr i64 %t1746 to ptr
  %t1748 = load i64, ptr %t1747
  %t1749 = inttoptr i64 %t1748 to ptr
  %t1750 = call fastcc i64%t1749(i64 %t1745, i64 1, i64 %t1744, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1751 = icmp ne i64 %t1750, 1
  br i1 %t1751, label %then561, label %else562
then561:
  ret i64 %a2
else562:
  %t1752 = or i64 %a2, 8
  %t1753 = and i64 %t1752, 7
  %t1754 = icmp eq i64 %t1753, 0
  br i1 %t1754, label %fixfast563, label %fixslow564
fixfast563:
  %t1755 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1756 = extractvalue {i64, i1} %t1755, 0
  %t1757 = extractvalue {i64, i1} %t1755, 1
  br i1 %t1757, label %fixslow564, label %fixmerge565
fixslow564:
  %t1758 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge565
fixmerge565:
  %t1759 = phi i64 [ %t1756, %fixfast563 ], [ %t1758, %fixslow564 ]
  %t1760 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t1760)
  %t1761 = and i64 %t1760, -8
  %t1762 = inttoptr i64 %t1761 to ptr
  %t1763 = load i64, ptr %t1762
  %t1764 = inttoptr i64 %t1763 to ptr
  %t1765 = musttail call fastcc i64 %t1764(i64 %t1760, i64 3, i64 %a0, i64 %a1, i64 %t1759, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1765
else560:
  %t1766 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t1766)
  %t1767 = and i64 %t1766, -8
  %t1768 = inttoptr i64 %t1767 to ptr
  %t1769 = load i64, ptr %t1768
  %t1770 = inttoptr i64 %t1769 to ptr
  %t1771 = call fastcc i64%t1770(i64 %t1766, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1772 = icmp ne i64 %t1771, 1
  br i1 %t1772, label %then566, label %else567
then566:
  %t1773 = call i64 @rt_string_length(i64 %t1771)
  %t1774 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t1774)
  %t1775 = and i64 %t1774, -8
  %t1776 = inttoptr i64 %t1775 to ptr
  %t1777 = load i64, ptr %t1776
  %t1778 = inttoptr i64 %t1777 to ptr
  %t1779 = musttail call fastcc i64 %t1778(i64 %t1774, i64 3, i64 %t1771, i64 %t1773, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1779
else567:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-all-digits?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1783 = icmp eq i64 %argc, 3
  br i1 %t1783, label %argok569, label %arityerr568
arityerr568:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.123)
  unreachable
argok569:
  %t1784 = or i64 %a1, %a2
  %t1785 = and i64 %t1784, 7
  %t1786 = icmp eq i64 %t1785, 0
  br i1 %t1786, label %fixfast570, label %fixslow571
fixfast570:
  %t1787 = icmp slt i64 %a1, %a2
  %t1788 = select i1 %t1787, i64 257, i64 1
  br label %fixmerge572
fixslow571:
  %t1789 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge572
fixmerge572:
  %t1790 = phi i64 [ %t1788, %fixfast570 ], [ %t1789, %fixslow571 ]
  %t1791 = icmp ne i64 %t1790, 1
  br i1 %t1791, label %then573, label %else574
then573:
  %t1792 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t1793 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t1793)
  %t1794 = and i64 %t1793, -8
  %t1795 = inttoptr i64 %t1794 to ptr
  %t1796 = load i64, ptr %t1795
  %t1797 = inttoptr i64 %t1796 to ptr
  %t1798 = call fastcc i64%t1797(i64 %t1793, i64 1, i64 %t1792, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1799 = icmp ne i64 %t1798, 1
  br i1 %t1799, label %then575, label %else576
then575:
  %t1800 = or i64 %a1, 8
  %t1801 = and i64 %t1800, 7
  %t1802 = icmp eq i64 %t1801, 0
  br i1 %t1802, label %fixfast577, label %fixslow578
fixfast577:
  %t1803 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t1804 = extractvalue {i64, i1} %t1803, 0
  %t1805 = extractvalue {i64, i1} %t1803, 1
  br i1 %t1805, label %fixslow578, label %fixmerge579
fixslow578:
  %t1806 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge579
fixmerge579:
  %t1807 = phi i64 [ %t1804, %fixfast577 ], [ %t1806, %fixslow578 ]
  %t1808 = load i64, ptr @"emit.internal:rd-all-digits?"
  call void @rt_check_callable(i64 %t1808)
  %t1809 = and i64 %t1808, -8
  %t1810 = inttoptr i64 %t1809 to ptr
  %t1811 = load i64, ptr %t1810
  %t1812 = inttoptr i64 %t1811 to ptr
  %t1813 = musttail call fastcc i64 %t1812(i64 %t1808, i64 3, i64 %a0, i64 %t1807, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1813
else576:
  ret i64 1
else574:
  ret i64 257
}

define fastcc i64 @"emit.internal:code:rd-numeric?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1817 = icmp eq i64 %argc, 1
  br i1 %t1817, label %argok581, label %arityerr580
arityerr580:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.125)
  unreachable
argok581:
  %t1818 = call i64 @rt_string_length(i64 %a0)
  %t1819 = or i64 0, %t1818
  %t1820 = and i64 %t1819, 7
  %t1821 = icmp eq i64 %t1820, 0
  br i1 %t1821, label %fixfast582, label %fixslow583
fixfast582:
  %t1822 = icmp slt i64 0, %t1818
  %t1823 = select i1 %t1822, i64 257, i64 1
  br label %fixmerge584
fixslow583:
  %t1824 = call i64 @rt_lt(i64 0, i64 %t1818)
  br label %fixmerge584
fixmerge584:
  %t1825 = phi i64 [ %t1823, %fixfast582 ], [ %t1824, %fixslow583 ]
  %t1826 = icmp ne i64 %t1825, 1
  br i1 %t1826, label %then585, label %else586
then585:
  %t1827 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t1828 = call i64 @rt_char_to_integer(i64 %t1827)
  %t1829 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t1830 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t1830)
  %t1831 = and i64 %t1830, -8
  %t1832 = inttoptr i64 %t1831 to ptr
  %t1833 = load i64, ptr %t1832
  %t1834 = inttoptr i64 %t1833 to ptr
  %t1835 = call fastcc i64%t1834(i64 %t1830, i64 1, i64 %t1829, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1836 = icmp ne i64 %t1835, 1
  br i1 %t1836, label %then587, label %else588
then587:
  %t1837 = load i64, ptr @"emit.internal:rd-all-digits?"
  call void @rt_check_callable(i64 %t1837)
  %t1838 = and i64 %t1837, -8
  %t1839 = inttoptr i64 %t1838 to ptr
  %t1840 = load i64, ptr %t1839
  %t1841 = inttoptr i64 %t1840 to ptr
  %t1842 = musttail call fastcc i64 %t1841(i64 %t1837, i64 3, i64 %a0, i64 0, i64 %t1818, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1842
else588:
  %t1843 = or i64 %t1828, 360
  %t1844 = and i64 %t1843, 7
  %t1845 = icmp eq i64 %t1844, 0
  br i1 %t1845, label %fixfast589, label %fixslow590
fixfast589:
  %t1846 = icmp eq i64 %t1828, 360
  %t1847 = select i1 %t1846, i64 257, i64 1
  br label %fixmerge591
fixslow590:
  %t1848 = call i64 @rt_num_eq(i64 %t1828, i64 360)
  br label %fixmerge591
fixmerge591:
  %t1849 = phi i64 [ %t1847, %fixfast589 ], [ %t1848, %fixslow590 ]
  %t1850 = icmp ne i64 %t1849, 1
  br i1 %t1850, label %then592, label %else593
then592:
  br label %merge594
else593:
  %t1851 = or i64 %t1828, 344
  %t1852 = and i64 %t1851, 7
  %t1853 = icmp eq i64 %t1852, 0
  br i1 %t1853, label %fixfast595, label %fixslow596
fixfast595:
  %t1854 = icmp eq i64 %t1828, 344
  %t1855 = select i1 %t1854, i64 257, i64 1
  br label %fixmerge597
fixslow596:
  %t1856 = call i64 @rt_num_eq(i64 %t1828, i64 344)
  br label %fixmerge597
fixmerge597:
  %t1857 = phi i64 [ %t1855, %fixfast595 ], [ %t1856, %fixslow596 ]
  br label %merge594
merge594:
  %t1858 = phi i64 [ %t1849, %then592 ], [ %t1857, %fixmerge597 ]
  %t1859 = icmp ne i64 %t1858, 1
  br i1 %t1859, label %then598, label %else599
then598:
  %t1860 = or i64 8, %t1818
  %t1861 = and i64 %t1860, 7
  %t1862 = icmp eq i64 %t1861, 0
  br i1 %t1862, label %fixfast600, label %fixslow601
fixfast600:
  %t1863 = icmp slt i64 8, %t1818
  %t1864 = select i1 %t1863, i64 257, i64 1
  br label %fixmerge602
fixslow601:
  %t1865 = call i64 @rt_lt(i64 8, i64 %t1818)
  br label %fixmerge602
fixmerge602:
  %t1866 = phi i64 [ %t1864, %fixfast600 ], [ %t1865, %fixslow601 ]
  %t1867 = icmp ne i64 %t1866, 1
  br i1 %t1867, label %then603, label %else604
then603:
  %t1868 = load i64, ptr @"emit.internal:rd-all-digits?"
  call void @rt_check_callable(i64 %t1868)
  %t1869 = and i64 %t1868, -8
  %t1870 = inttoptr i64 %t1869 to ptr
  %t1871 = load i64, ptr %t1870
  %t1872 = inttoptr i64 %t1871 to ptr
  %t1873 = musttail call fastcc i64 %t1872(i64 %t1868, i64 3, i64 %a0, i64 8, i64 %t1818, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1873
else604:
  ret i64 1
else599:
  ret i64 1
else586:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-digits"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1877 = icmp eq i64 %argc, 4
  br i1 %t1877, label %argok606, label %arityerr605
arityerr605:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.127)
  unreachable
argok606:
  %t1878 = or i64 %a1, %a2
  %t1879 = and i64 %t1878, 7
  %t1880 = icmp eq i64 %t1879, 0
  br i1 %t1880, label %fixfast607, label %fixslow608
fixfast607:
  %t1881 = icmp slt i64 %a1, %a2
  %t1882 = select i1 %t1881, i64 257, i64 1
  br label %fixmerge609
fixslow608:
  %t1883 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge609
fixmerge609:
  %t1884 = phi i64 [ %t1882, %fixfast607 ], [ %t1883, %fixslow608 ]
  %t1885 = icmp ne i64 %t1884, 1
  br i1 %t1885, label %then610, label %else611
then610:
  %t1886 = or i64 %a1, 8
  %t1887 = and i64 %t1886, 7
  %t1888 = icmp eq i64 %t1887, 0
  br i1 %t1888, label %fixfast612, label %fixslow613
fixfast612:
  %t1889 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t1890 = extractvalue {i64, i1} %t1889, 0
  %t1891 = extractvalue {i64, i1} %t1889, 1
  br i1 %t1891, label %fixslow613, label %fixmerge614
fixslow613:
  %t1892 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge614
fixmerge614:
  %t1893 = phi i64 [ %t1890, %fixfast612 ], [ %t1892, %fixslow613 ]
  %t1894 = or i64 %a3, 80
  %t1895 = and i64 %t1894, 7
  %t1896 = icmp eq i64 %t1895, 0
  br i1 %t1896, label %fixfast615, label %fixslow616
fixfast615:
  %t1897 = ashr i64 %a3, 3
  %t1898 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1897, i64 80)
  %t1899 = extractvalue {i64, i1} %t1898, 0
  %t1900 = extractvalue {i64, i1} %t1898, 1
  br i1 %t1900, label %fixslow616, label %fixmerge617
fixslow616:
  %t1901 = call i64 @rt_mul(i64 %a3, i64 80)
  br label %fixmerge617
fixmerge617:
  %t1902 = phi i64 [ %t1899, %fixfast615 ], [ %t1901, %fixslow616 ]
  %t1903 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t1904 = call i64 @rt_char_to_integer(i64 %t1903)
  %t1905 = or i64 %t1904, 384
  %t1906 = and i64 %t1905, 7
  %t1907 = icmp eq i64 %t1906, 0
  br i1 %t1907, label %fixfast618, label %fixslow619
fixfast618:
  %t1908 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1904, i64 384)
  %t1909 = extractvalue {i64, i1} %t1908, 0
  %t1910 = extractvalue {i64, i1} %t1908, 1
  br i1 %t1910, label %fixslow619, label %fixmerge620
fixslow619:
  %t1911 = call i64 @rt_sub(i64 %t1904, i64 384)
  br label %fixmerge620
fixmerge620:
  %t1912 = phi i64 [ %t1909, %fixfast618 ], [ %t1911, %fixslow619 ]
  %t1913 = or i64 %t1902, %t1912
  %t1914 = and i64 %t1913, 7
  %t1915 = icmp eq i64 %t1914, 0
  br i1 %t1915, label %fixfast621, label %fixslow622
fixfast621:
  %t1916 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t1902, i64 %t1912)
  %t1917 = extractvalue {i64, i1} %t1916, 0
  %t1918 = extractvalue {i64, i1} %t1916, 1
  br i1 %t1918, label %fixslow622, label %fixmerge623
fixslow622:
  %t1919 = call i64 @rt_add(i64 %t1902, i64 %t1912)
  br label %fixmerge623
fixmerge623:
  %t1920 = phi i64 [ %t1917, %fixfast621 ], [ %t1919, %fixslow622 ]
  %t1921 = load i64, ptr @"emit.internal:rd-digits"
  call void @rt_check_callable(i64 %t1921)
  %t1922 = and i64 %t1921, -8
  %t1923 = inttoptr i64 %t1922 to ptr
  %t1924 = load i64, ptr %t1923
  %t1925 = inttoptr i64 %t1924 to ptr
  %t1926 = musttail call fastcc i64 %t1925(i64 %t1921, i64 4, i64 %a0, i64 %t1893, i64 %a2, i64 %t1920, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1926
else611:
  ret i64 %a3
}

define fastcc i64 @"emit.internal:code:rd-digits-neg"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1930 = icmp eq i64 %argc, 4
  br i1 %t1930, label %argok625, label %arityerr624
arityerr624:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.129)
  unreachable
argok625:
  %t1931 = or i64 %a1, %a2
  %t1932 = and i64 %t1931, 7
  %t1933 = icmp eq i64 %t1932, 0
  br i1 %t1933, label %fixfast626, label %fixslow627
fixfast626:
  %t1934 = icmp slt i64 %a1, %a2
  %t1935 = select i1 %t1934, i64 257, i64 1
  br label %fixmerge628
fixslow627:
  %t1936 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge628
fixmerge628:
  %t1937 = phi i64 [ %t1935, %fixfast626 ], [ %t1936, %fixslow627 ]
  %t1938 = icmp ne i64 %t1937, 1
  br i1 %t1938, label %then629, label %else630
then629:
  %t1939 = or i64 %a1, 8
  %t1940 = and i64 %t1939, 7
  %t1941 = icmp eq i64 %t1940, 0
  br i1 %t1941, label %fixfast631, label %fixslow632
fixfast631:
  %t1942 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t1943 = extractvalue {i64, i1} %t1942, 0
  %t1944 = extractvalue {i64, i1} %t1942, 1
  br i1 %t1944, label %fixslow632, label %fixmerge633
fixslow632:
  %t1945 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge633
fixmerge633:
  %t1946 = phi i64 [ %t1943, %fixfast631 ], [ %t1945, %fixslow632 ]
  %t1947 = or i64 %a3, 80
  %t1948 = and i64 %t1947, 7
  %t1949 = icmp eq i64 %t1948, 0
  br i1 %t1949, label %fixfast634, label %fixslow635
fixfast634:
  %t1950 = ashr i64 %a3, 3
  %t1951 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1950, i64 80)
  %t1952 = extractvalue {i64, i1} %t1951, 0
  %t1953 = extractvalue {i64, i1} %t1951, 1
  br i1 %t1953, label %fixslow635, label %fixmerge636
fixslow635:
  %t1954 = call i64 @rt_mul(i64 %a3, i64 80)
  br label %fixmerge636
fixmerge636:
  %t1955 = phi i64 [ %t1952, %fixfast634 ], [ %t1954, %fixslow635 ]
  %t1956 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t1957 = call i64 @rt_char_to_integer(i64 %t1956)
  %t1958 = or i64 %t1957, 384
  %t1959 = and i64 %t1958, 7
  %t1960 = icmp eq i64 %t1959, 0
  br i1 %t1960, label %fixfast637, label %fixslow638
fixfast637:
  %t1961 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1957, i64 384)
  %t1962 = extractvalue {i64, i1} %t1961, 0
  %t1963 = extractvalue {i64, i1} %t1961, 1
  br i1 %t1963, label %fixslow638, label %fixmerge639
fixslow638:
  %t1964 = call i64 @rt_sub(i64 %t1957, i64 384)
  br label %fixmerge639
fixmerge639:
  %t1965 = phi i64 [ %t1962, %fixfast637 ], [ %t1964, %fixslow638 ]
  %t1966 = or i64 %t1955, %t1965
  %t1967 = and i64 %t1966, 7
  %t1968 = icmp eq i64 %t1967, 0
  br i1 %t1968, label %fixfast640, label %fixslow641
fixfast640:
  %t1969 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1955, i64 %t1965)
  %t1970 = extractvalue {i64, i1} %t1969, 0
  %t1971 = extractvalue {i64, i1} %t1969, 1
  br i1 %t1971, label %fixslow641, label %fixmerge642
fixslow641:
  %t1972 = call i64 @rt_sub(i64 %t1955, i64 %t1965)
  br label %fixmerge642
fixmerge642:
  %t1973 = phi i64 [ %t1970, %fixfast640 ], [ %t1972, %fixslow641 ]
  %t1974 = load i64, ptr @"emit.internal:rd-digits-neg"
  call void @rt_check_callable(i64 %t1974)
  %t1975 = and i64 %t1974, -8
  %t1976 = inttoptr i64 %t1975 to ptr
  %t1977 = load i64, ptr %t1976
  %t1978 = inttoptr i64 %t1977 to ptr
  %t1979 = musttail call fastcc i64 %t1978(i64 %t1974, i64 4, i64 %a0, i64 %t1946, i64 %a2, i64 %t1973, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1979
else630:
  ret i64 %a3
}

define fastcc i64 @"emit.internal:code:rd-parse-int"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1983 = icmp eq i64 %argc, 1
  br i1 %t1983, label %argok644, label %arityerr643
arityerr643:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.131)
  unreachable
argok644:
  %t1984 = call i64 @rt_string_length(i64 %a0)
  %t1985 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t1986 = call i64 @rt_char_to_integer(i64 %t1985)
  %t1987 = or i64 %t1986, 360
  %t1988 = and i64 %t1987, 7
  %t1989 = icmp eq i64 %t1988, 0
  br i1 %t1989, label %fixfast645, label %fixslow646
fixfast645:
  %t1990 = icmp eq i64 %t1986, 360
  %t1991 = select i1 %t1990, i64 257, i64 1
  br label %fixmerge647
fixslow646:
  %t1992 = call i64 @rt_num_eq(i64 %t1986, i64 360)
  br label %fixmerge647
fixmerge647:
  %t1993 = phi i64 [ %t1991, %fixfast645 ], [ %t1992, %fixslow646 ]
  %t1994 = icmp ne i64 %t1993, 1
  br i1 %t1994, label %then648, label %else649
then648:
  %t1995 = load i64, ptr @"emit.internal:rd-digits-neg"
  call void @rt_check_callable(i64 %t1995)
  %t1996 = and i64 %t1995, -8
  %t1997 = inttoptr i64 %t1996 to ptr
  %t1998 = load i64, ptr %t1997
  %t1999 = inttoptr i64 %t1998 to ptr
  %t2000 = musttail call fastcc i64 %t1999(i64 %t1995, i64 4, i64 %a0, i64 8, i64 %t1984, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2000
else649:
  %t2001 = or i64 %t1986, 344
  %t2002 = and i64 %t2001, 7
  %t2003 = icmp eq i64 %t2002, 0
  br i1 %t2003, label %fixfast650, label %fixslow651
fixfast650:
  %t2004 = icmp eq i64 %t1986, 344
  %t2005 = select i1 %t2004, i64 257, i64 1
  br label %fixmerge652
fixslow651:
  %t2006 = call i64 @rt_num_eq(i64 %t1986, i64 344)
  br label %fixmerge652
fixmerge652:
  %t2007 = phi i64 [ %t2005, %fixfast650 ], [ %t2006, %fixslow651 ]
  %t2008 = icmp ne i64 %t2007, 1
  br i1 %t2008, label %then653, label %else654
then653:
  %t2009 = load i64, ptr @"emit.internal:rd-digits"
  call void @rt_check_callable(i64 %t2009)
  %t2010 = and i64 %t2009, -8
  %t2011 = inttoptr i64 %t2010 to ptr
  %t2012 = load i64, ptr %t2011
  %t2013 = inttoptr i64 %t2012 to ptr
  %t2014 = musttail call fastcc i64 %t2013(i64 %t2009, i64 4, i64 %a0, i64 8, i64 %t1984, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2014
else654:
  %t2015 = load i64, ptr @"emit.internal:rd-digits"
  call void @rt_check_callable(i64 %t2015)
  %t2016 = and i64 %t2015, -8
  %t2017 = inttoptr i64 %t2016 to ptr
  %t2018 = load i64, ptr %t2017
  %t2019 = inttoptr i64 %t2018 to ptr
  %t2020 = musttail call fastcc i64 %t2019(i64 %t2015, i64 4, i64 %a0, i64 0, i64 %t1984, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2020
}

define fastcc i64 @"emit.internal:code:rd-dotchar?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2024 = icmp eq i64 %argc, 1
  br i1 %t2024, label %argok656, label %arityerr655
arityerr655:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.133)
  unreachable
argok656:
  %t2025 = call i64 @rt_char_to_integer(i64 %a0)
  %t2026 = or i64 %t2025, 368
  %t2027 = and i64 %t2026, 7
  %t2028 = icmp eq i64 %t2027, 0
  br i1 %t2028, label %fixfast657, label %fixslow658
fixfast657:
  %t2029 = icmp eq i64 %t2025, 368
  %t2030 = select i1 %t2029, i64 257, i64 1
  br label %fixmerge659
fixslow658:
  %t2031 = call i64 @rt_num_eq(i64 %t2025, i64 368)
  br label %fixmerge659
fixmerge659:
  %t2032 = phi i64 [ %t2030, %fixfast657 ], [ %t2031, %fixslow658 ]
  ret i64 %t2032
}

define fastcc i64 @"emit.internal:code:rd-exp-char?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2036 = icmp eq i64 %argc, 1
  br i1 %t2036, label %argok661, label %arityerr660
arityerr660:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.135)
  unreachable
argok661:
  %t2037 = call i64 @rt_char_to_integer(i64 %a0)
  %t2038 = or i64 %t2037, 808
  %t2039 = and i64 %t2038, 7
  %t2040 = icmp eq i64 %t2039, 0
  br i1 %t2040, label %fixfast662, label %fixslow663
fixfast662:
  %t2041 = icmp eq i64 %t2037, 808
  %t2042 = select i1 %t2041, i64 257, i64 1
  br label %fixmerge664
fixslow663:
  %t2043 = call i64 @rt_num_eq(i64 %t2037, i64 808)
  br label %fixmerge664
fixmerge664:
  %t2044 = phi i64 [ %t2042, %fixfast662 ], [ %t2043, %fixslow663 ]
  %t2045 = icmp ne i64 %t2044, 1
  br i1 %t2045, label %then665, label %else666
then665:
  ret i64 %t2044
else666:
  %t2046 = or i64 %t2037, 552
  %t2047 = and i64 %t2046, 7
  %t2048 = icmp eq i64 %t2047, 0
  br i1 %t2048, label %fixfast667, label %fixslow668
fixfast667:
  %t2049 = icmp eq i64 %t2037, 552
  %t2050 = select i1 %t2049, i64 257, i64 1
  br label %fixmerge669
fixslow668:
  %t2051 = call i64 @rt_num_eq(i64 %t2037, i64 552)
  br label %fixmerge669
fixmerge669:
  %t2052 = phi i64 [ %t2050, %fixfast667 ], [ %t2051, %fixslow668 ]
  ret i64 %t2052
}

define fastcc i64 @"emit.internal:code:rd-sign-char?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2056 = icmp eq i64 %argc, 1
  br i1 %t2056, label %argok671, label %arityerr670
arityerr670:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.137)
  unreachable
argok671:
  %t2057 = call i64 @rt_char_to_integer(i64 %a0)
  %t2058 = or i64 %t2057, 344
  %t2059 = and i64 %t2058, 7
  %t2060 = icmp eq i64 %t2059, 0
  br i1 %t2060, label %fixfast672, label %fixslow673
fixfast672:
  %t2061 = icmp eq i64 %t2057, 344
  %t2062 = select i1 %t2061, i64 257, i64 1
  br label %fixmerge674
fixslow673:
  %t2063 = call i64 @rt_num_eq(i64 %t2057, i64 344)
  br label %fixmerge674
fixmerge674:
  %t2064 = phi i64 [ %t2062, %fixfast672 ], [ %t2063, %fixslow673 ]
  %t2065 = icmp ne i64 %t2064, 1
  br i1 %t2065, label %then675, label %else676
then675:
  ret i64 %t2064
else676:
  %t2066 = or i64 %t2057, 360
  %t2067 = and i64 %t2066, 7
  %t2068 = icmp eq i64 %t2067, 0
  br i1 %t2068, label %fixfast677, label %fixslow678
fixfast677:
  %t2069 = icmp eq i64 %t2057, 360
  %t2070 = select i1 %t2069, i64 257, i64 1
  br label %fixmerge679
fixslow678:
  %t2071 = call i64 @rt_num_eq(i64 %t2057, i64 360)
  br label %fixmerge679
fixmerge679:
  %t2072 = phi i64 [ %t2070, %fixfast677 ], [ %t2071, %fixslow678 ]
  ret i64 %t2072
}

define fastcc i64 @"emit.internal:code:rd-scan-digits"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2076 = icmp eq i64 %argc, 3
  br i1 %t2076, label %argok681, label %arityerr680
arityerr680:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.139)
  unreachable
argok681:
  %t2077 = or i64 %a1, %a2
  %t2078 = and i64 %t2077, 7
  %t2079 = icmp eq i64 %t2078, 0
  br i1 %t2079, label %fixfast682, label %fixslow683
fixfast682:
  %t2080 = icmp slt i64 %a1, %a2
  %t2081 = select i1 %t2080, i64 257, i64 1
  br label %fixmerge684
fixslow683:
  %t2082 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge684
fixmerge684:
  %t2083 = phi i64 [ %t2081, %fixfast682 ], [ %t2082, %fixslow683 ]
  %t2084 = icmp ne i64 %t2083, 1
  br i1 %t2084, label %then685, label %else686
then685:
  %t2085 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t2086 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t2086)
  %t2087 = and i64 %t2086, -8
  %t2088 = inttoptr i64 %t2087 to ptr
  %t2089 = load i64, ptr %t2088
  %t2090 = inttoptr i64 %t2089 to ptr
  %t2091 = call fastcc i64%t2090(i64 %t2086, i64 1, i64 %t2085, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge687
else686:
  br label %merge687
merge687:
  %t2092 = phi i64 [ %t2091, %then685 ], [ 1, %else686 ]
  %t2093 = icmp ne i64 %t2092, 1
  br i1 %t2093, label %then688, label %else689
then688:
  %t2094 = or i64 %a1, 8
  %t2095 = and i64 %t2094, 7
  %t2096 = icmp eq i64 %t2095, 0
  br i1 %t2096, label %fixfast690, label %fixslow691
fixfast690:
  %t2097 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t2098 = extractvalue {i64, i1} %t2097, 0
  %t2099 = extractvalue {i64, i1} %t2097, 1
  br i1 %t2099, label %fixslow691, label %fixmerge692
fixslow691:
  %t2100 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge692
fixmerge692:
  %t2101 = phi i64 [ %t2098, %fixfast690 ], [ %t2100, %fixslow691 ]
  %t2102 = load i64, ptr @"emit.internal:rd-scan-digits"
  call void @rt_check_callable(i64 %t2102)
  %t2103 = and i64 %t2102, -8
  %t2104 = inttoptr i64 %t2103 to ptr
  %t2105 = load i64, ptr %t2104
  %t2106 = inttoptr i64 %t2105 to ptr
  %t2107 = musttail call fastcc i64 %t2106(i64 %t2102, i64 3, i64 %a0, i64 %t2101, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2107
else689:
  ret i64 %a1
}

define fastcc i64 @"emit.internal:code:rd-flonum?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2111 = icmp eq i64 %argc, 1
  br i1 %t2111, label %argok694, label %arityerr693
arityerr693:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.141)
  unreachable
argok694:
  %t2112 = call i64 @rt_string_length(i64 %a0)
  %t2113 = or i64 0, %t2112
  %t2114 = and i64 %t2113, 7
  %t2115 = icmp eq i64 %t2114, 0
  br i1 %t2115, label %fixfast695, label %fixslow696
fixfast695:
  %t2116 = icmp slt i64 0, %t2112
  %t2117 = select i1 %t2116, i64 257, i64 1
  br label %fixmerge697
fixslow696:
  %t2118 = call i64 @rt_lt(i64 0, i64 %t2112)
  br label %fixmerge697
fixmerge697:
  %t2119 = phi i64 [ %t2117, %fixfast695 ], [ %t2118, %fixslow696 ]
  %t2120 = icmp ne i64 %t2119, 1
  br i1 %t2120, label %then698, label %else699
then698:
  %t2121 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t2122 = load i64, ptr @"emit.internal:rd-sign-char?"
  call void @rt_check_callable(i64 %t2122)
  %t2123 = and i64 %t2122, -8
  %t2124 = inttoptr i64 %t2123 to ptr
  %t2125 = load i64, ptr %t2124
  %t2126 = inttoptr i64 %t2125 to ptr
  %t2127 = call fastcc i64%t2126(i64 %t2122, i64 1, i64 %t2121, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2128 = icmp ne i64 %t2127, 1
  br i1 %t2128, label %then700, label %else701
then700:
  br label %merge702
else701:
  br label %merge702
merge702:
  %t2129 = phi i64 [ 8, %then700 ], [ 0, %else701 ]
  %t2130 = load i64, ptr @"emit.internal:rd-scan-digits"
  call void @rt_check_callable(i64 %t2130)
  %t2131 = and i64 %t2130, -8
  %t2132 = inttoptr i64 %t2131 to ptr
  %t2133 = load i64, ptr %t2132
  %t2134 = inttoptr i64 %t2133 to ptr
  %t2135 = call fastcc i64%t2134(i64 %t2130, i64 3, i64 %a0, i64 %t2129, i64 %t2112, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2136 = or i64 %t2135, %t2112
  %t2137 = and i64 %t2136, 7
  %t2138 = icmp eq i64 %t2137, 0
  br i1 %t2138, label %fixfast703, label %fixslow704
fixfast703:
  %t2139 = icmp slt i64 %t2135, %t2112
  %t2140 = select i1 %t2139, i64 257, i64 1
  br label %fixmerge705
fixslow704:
  %t2141 = call i64 @rt_lt(i64 %t2135, i64 %t2112)
  br label %fixmerge705
fixmerge705:
  %t2142 = phi i64 [ %t2140, %fixfast703 ], [ %t2141, %fixslow704 ]
  %t2143 = icmp ne i64 %t2142, 1
  br i1 %t2143, label %then706, label %else707
then706:
  %t2144 = call i64 @rt_string_ref(i64 %a0, i64 %t2135)
  %t2145 = load i64, ptr @"emit.internal:rd-dotchar?"
  call void @rt_check_callable(i64 %t2145)
  %t2146 = and i64 %t2145, -8
  %t2147 = inttoptr i64 %t2146 to ptr
  %t2148 = load i64, ptr %t2147
  %t2149 = inttoptr i64 %t2148 to ptr
  %t2150 = call fastcc i64%t2149(i64 %t2145, i64 1, i64 %t2144, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge708
else707:
  br label %merge708
merge708:
  %t2151 = phi i64 [ %t2150, %then706 ], [ 1, %else707 ]
  %t2152 = icmp ne i64 %t2151, 1
  br i1 %t2152, label %then709, label %else710
then709:
  %t2153 = or i64 %t2135, 8
  %t2154 = and i64 %t2153, 7
  %t2155 = icmp eq i64 %t2154, 0
  br i1 %t2155, label %fixfast712, label %fixslow713
fixfast712:
  %t2156 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2135, i64 8)
  %t2157 = extractvalue {i64, i1} %t2156, 0
  %t2158 = extractvalue {i64, i1} %t2156, 1
  br i1 %t2158, label %fixslow713, label %fixmerge714
fixslow713:
  %t2159 = call i64 @rt_add(i64 %t2135, i64 8)
  br label %fixmerge714
fixmerge714:
  %t2160 = phi i64 [ %t2157, %fixfast712 ], [ %t2159, %fixslow713 ]
  br label %merge711
else710:
  br label %merge711
merge711:
  %t2161 = phi i64 [ %t2160, %fixmerge714 ], [ %t2135, %else710 ]
  %t2162 = or i64 %t2135, %t2161
  %t2163 = and i64 %t2162, 7
  %t2164 = icmp eq i64 %t2163, 0
  br i1 %t2164, label %fixfast715, label %fixslow716
fixfast715:
  %t2165 = icmp slt i64 %t2135, %t2161
  %t2166 = select i1 %t2165, i64 257, i64 1
  br label %fixmerge717
fixslow716:
  %t2167 = call i64 @rt_lt(i64 %t2135, i64 %t2161)
  br label %fixmerge717
fixmerge717:
  %t2168 = phi i64 [ %t2166, %fixfast715 ], [ %t2167, %fixslow716 ]
  %t2169 = load i64, ptr @"emit.internal:rd-scan-digits"
  call void @rt_check_callable(i64 %t2169)
  %t2170 = and i64 %t2169, -8
  %t2171 = inttoptr i64 %t2170 to ptr
  %t2172 = load i64, ptr %t2171
  %t2173 = inttoptr i64 %t2172 to ptr
  %t2174 = call fastcc i64%t2173(i64 %t2169, i64 3, i64 %a0, i64 %t2161, i64 %t2112, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2175 = or i64 %t2129, %t2135
  %t2176 = and i64 %t2175, 7
  %t2177 = icmp eq i64 %t2176, 0
  br i1 %t2177, label %fixfast718, label %fixslow719
fixfast718:
  %t2178 = icmp slt i64 %t2129, %t2135
  %t2179 = select i1 %t2178, i64 257, i64 1
  br label %fixmerge720
fixslow719:
  %t2180 = call i64 @rt_lt(i64 %t2129, i64 %t2135)
  br label %fixmerge720
fixmerge720:
  %t2181 = phi i64 [ %t2179, %fixfast718 ], [ %t2180, %fixslow719 ]
  %t2182 = icmp ne i64 %t2181, 1
  br i1 %t2182, label %then721, label %else722
then721:
  br label %merge723
else722:
  %t2183 = or i64 %t2161, %t2174
  %t2184 = and i64 %t2183, 7
  %t2185 = icmp eq i64 %t2184, 0
  br i1 %t2185, label %fixfast724, label %fixslow725
fixfast724:
  %t2186 = icmp slt i64 %t2161, %t2174
  %t2187 = select i1 %t2186, i64 257, i64 1
  br label %fixmerge726
fixslow725:
  %t2188 = call i64 @rt_lt(i64 %t2161, i64 %t2174)
  br label %fixmerge726
fixmerge726:
  %t2189 = phi i64 [ %t2187, %fixfast724 ], [ %t2188, %fixslow725 ]
  br label %merge723
merge723:
  %t2190 = phi i64 [ %t2181, %then721 ], [ %t2189, %fixmerge726 ]
  %t2191 = icmp ne i64 %t2190, 1
  br i1 %t2191, label %then727, label %else728
then727:
  %t2192 = or i64 %t2174, %t2112
  %t2193 = and i64 %t2192, 7
  %t2194 = icmp eq i64 %t2193, 0
  br i1 %t2194, label %fixfast729, label %fixslow730
fixfast729:
  %t2195 = icmp slt i64 %t2174, %t2112
  %t2196 = select i1 %t2195, i64 257, i64 1
  br label %fixmerge731
fixslow730:
  %t2197 = call i64 @rt_lt(i64 %t2174, i64 %t2112)
  br label %fixmerge731
fixmerge731:
  %t2198 = phi i64 [ %t2196, %fixfast729 ], [ %t2197, %fixslow730 ]
  %t2199 = icmp ne i64 %t2198, 1
  br i1 %t2199, label %then732, label %else733
then732:
  %t2200 = call i64 @rt_string_ref(i64 %a0, i64 %t2174)
  %t2201 = load i64, ptr @"emit.internal:rd-exp-char?"
  call void @rt_check_callable(i64 %t2201)
  %t2202 = and i64 %t2201, -8
  %t2203 = inttoptr i64 %t2202 to ptr
  %t2204 = load i64, ptr %t2203
  %t2205 = inttoptr i64 %t2204 to ptr
  %t2206 = call fastcc i64%t2205(i64 %t2201, i64 1, i64 %t2200, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge734
else733:
  br label %merge734
merge734:
  %t2207 = phi i64 [ %t2206, %then732 ], [ 1, %else733 ]
  %t2208 = icmp ne i64 %t2207, 1
  br i1 %t2208, label %then735, label %else736
then735:
  %t2209 = or i64 %t2174, 8
  %t2210 = and i64 %t2209, 7
  %t2211 = icmp eq i64 %t2210, 0
  br i1 %t2211, label %fixfast738, label %fixslow739
fixfast738:
  %t2212 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2174, i64 8)
  %t2213 = extractvalue {i64, i1} %t2212, 0
  %t2214 = extractvalue {i64, i1} %t2212, 1
  br i1 %t2214, label %fixslow739, label %fixmerge740
fixslow739:
  %t2215 = call i64 @rt_add(i64 %t2174, i64 8)
  br label %fixmerge740
fixmerge740:
  %t2216 = phi i64 [ %t2213, %fixfast738 ], [ %t2215, %fixslow739 ]
  %t2217 = or i64 %t2216, %t2112
  %t2218 = and i64 %t2217, 7
  %t2219 = icmp eq i64 %t2218, 0
  br i1 %t2219, label %fixfast741, label %fixslow742
fixfast741:
  %t2220 = icmp slt i64 %t2216, %t2112
  %t2221 = select i1 %t2220, i64 257, i64 1
  br label %fixmerge743
fixslow742:
  %t2222 = call i64 @rt_lt(i64 %t2216, i64 %t2112)
  br label %fixmerge743
fixmerge743:
  %t2223 = phi i64 [ %t2221, %fixfast741 ], [ %t2222, %fixslow742 ]
  %t2224 = icmp ne i64 %t2223, 1
  br i1 %t2224, label %then744, label %else745
then744:
  %t2225 = or i64 %t2174, 8
  %t2226 = and i64 %t2225, 7
  %t2227 = icmp eq i64 %t2226, 0
  br i1 %t2227, label %fixfast747, label %fixslow748
fixfast747:
  %t2228 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2174, i64 8)
  %t2229 = extractvalue {i64, i1} %t2228, 0
  %t2230 = extractvalue {i64, i1} %t2228, 1
  br i1 %t2230, label %fixslow748, label %fixmerge749
fixslow748:
  %t2231 = call i64 @rt_add(i64 %t2174, i64 8)
  br label %fixmerge749
fixmerge749:
  %t2232 = phi i64 [ %t2229, %fixfast747 ], [ %t2231, %fixslow748 ]
  %t2233 = call i64 @rt_string_ref(i64 %a0, i64 %t2232)
  %t2234 = load i64, ptr @"emit.internal:rd-sign-char?"
  call void @rt_check_callable(i64 %t2234)
  %t2235 = and i64 %t2234, -8
  %t2236 = inttoptr i64 %t2235 to ptr
  %t2237 = load i64, ptr %t2236
  %t2238 = inttoptr i64 %t2237 to ptr
  %t2239 = call fastcc i64%t2238(i64 %t2234, i64 1, i64 %t2233, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge746
else745:
  br label %merge746
merge746:
  %t2240 = phi i64 [ %t2239, %fixmerge749 ], [ 1, %else745 ]
  %t2241 = icmp ne i64 %t2240, 1
  br i1 %t2241, label %then750, label %else751
then750:
  %t2242 = or i64 %t2174, 16
  %t2243 = and i64 %t2242, 7
  %t2244 = icmp eq i64 %t2243, 0
  br i1 %t2244, label %fixfast753, label %fixslow754
fixfast753:
  %t2245 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2174, i64 16)
  %t2246 = extractvalue {i64, i1} %t2245, 0
  %t2247 = extractvalue {i64, i1} %t2245, 1
  br i1 %t2247, label %fixslow754, label %fixmerge755
fixslow754:
  %t2248 = call i64 @rt_add(i64 %t2174, i64 16)
  br label %fixmerge755
fixmerge755:
  %t2249 = phi i64 [ %t2246, %fixfast753 ], [ %t2248, %fixslow754 ]
  br label %merge752
else751:
  %t2250 = or i64 %t2174, 8
  %t2251 = and i64 %t2250, 7
  %t2252 = icmp eq i64 %t2251, 0
  br i1 %t2252, label %fixfast756, label %fixslow757
fixfast756:
  %t2253 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2174, i64 8)
  %t2254 = extractvalue {i64, i1} %t2253, 0
  %t2255 = extractvalue {i64, i1} %t2253, 1
  br i1 %t2255, label %fixslow757, label %fixmerge758
fixslow757:
  %t2256 = call i64 @rt_add(i64 %t2174, i64 8)
  br label %fixmerge758
fixmerge758:
  %t2257 = phi i64 [ %t2254, %fixfast756 ], [ %t2256, %fixslow757 ]
  br label %merge752
merge752:
  %t2258 = phi i64 [ %t2249, %fixmerge755 ], [ %t2257, %fixmerge758 ]
  %t2259 = load i64, ptr @"emit.internal:rd-scan-digits"
  call void @rt_check_callable(i64 %t2259)
  %t2260 = and i64 %t2259, -8
  %t2261 = inttoptr i64 %t2260 to ptr
  %t2262 = load i64, ptr %t2261
  %t2263 = inttoptr i64 %t2262 to ptr
  %t2264 = call fastcc i64%t2263(i64 %t2259, i64 3, i64 %a0, i64 %t2258, i64 %t2112, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2265 = or i64 %t2258, %t2264
  %t2266 = and i64 %t2265, 7
  %t2267 = icmp eq i64 %t2266, 0
  br i1 %t2267, label %fixfast759, label %fixslow760
fixfast759:
  %t2268 = icmp slt i64 %t2258, %t2264
  %t2269 = select i1 %t2268, i64 257, i64 1
  br label %fixmerge761
fixslow760:
  %t2270 = call i64 @rt_lt(i64 %t2258, i64 %t2264)
  br label %fixmerge761
fixmerge761:
  %t2271 = phi i64 [ %t2269, %fixfast759 ], [ %t2270, %fixslow760 ]
  %t2272 = icmp ne i64 %t2271, 1
  br i1 %t2272, label %then762, label %else763
then762:
  br label %merge764
else763:
  br label %merge764
merge764:
  %t2273 = phi i64 [ %t2264, %then762 ], [ -8, %else763 ]
  br label %merge737
else736:
  br label %merge737
merge737:
  %t2274 = phi i64 [ %t2273, %merge764 ], [ %t2174, %else736 ]
  %t2275 = or i64 -8, %t2274
  %t2276 = and i64 %t2275, 7
  %t2277 = icmp eq i64 %t2276, 0
  br i1 %t2277, label %fixfast765, label %fixslow766
fixfast765:
  %t2278 = icmp slt i64 -8, %t2274
  %t2279 = select i1 %t2278, i64 257, i64 1
  br label %fixmerge767
fixslow766:
  %t2280 = call i64 @rt_lt(i64 -8, i64 %t2274)
  br label %fixmerge767
fixmerge767:
  %t2281 = phi i64 [ %t2279, %fixfast765 ], [ %t2280, %fixslow766 ]
  %t2282 = icmp ne i64 %t2281, 1
  br i1 %t2282, label %then768, label %else769
then768:
  %t2283 = or i64 %t2274, %t2112
  %t2284 = and i64 %t2283, 7
  %t2285 = icmp eq i64 %t2284, 0
  br i1 %t2285, label %fixfast770, label %fixslow771
fixfast770:
  %t2286 = icmp eq i64 %t2274, %t2112
  %t2287 = select i1 %t2286, i64 257, i64 1
  br label %fixmerge772
fixslow771:
  %t2288 = call i64 @rt_num_eq(i64 %t2274, i64 %t2112)
  br label %fixmerge772
fixmerge772:
  %t2289 = phi i64 [ %t2287, %fixfast770 ], [ %t2288, %fixslow771 ]
  %t2290 = icmp ne i64 %t2289, 1
  br i1 %t2290, label %then773, label %else774
then773:
  %t2291 = icmp ne i64 %t2168, 1
  br i1 %t2291, label %then775, label %else776
then775:
  ret i64 %t2168
else776:
  %t2292 = or i64 %t2174, %t2274
  %t2293 = and i64 %t2292, 7
  %t2294 = icmp eq i64 %t2293, 0
  br i1 %t2294, label %fixfast777, label %fixslow778
fixfast777:
  %t2295 = icmp slt i64 %t2174, %t2274
  %t2296 = select i1 %t2295, i64 257, i64 1
  br label %fixmerge779
fixslow778:
  %t2297 = call i64 @rt_lt(i64 %t2174, i64 %t2274)
  br label %fixmerge779
fixmerge779:
  %t2298 = phi i64 [ %t2296, %fixfast777 ], [ %t2297, %fixslow778 ]
  ret i64 %t2298
else774:
  ret i64 1
else769:
  ret i64 1
else728:
  ret i64 1
else699:
  ret i64 1
}

define fastcc i64 @"emit.internal:code_876"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2302 = icmp eq i64 %argc, 1
  br i1 %t2302, label %argok781, label %arityerr780
arityerr780:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.143)
  unreachable
argok781:
  %t2303 = and i64 %self, -8
  %t2304 = inttoptr i64 %t2303 to ptr
  %t2305 = getelementptr i64, ptr %t2304, i64 1
  %t2306 = load i64, ptr %t2305
  %t2307 = or i64 %a0, %t2306
  %t2308 = and i64 %t2307, 7
  %t2309 = icmp eq i64 %t2308, 0
  br i1 %t2309, label %fixfast782, label %fixslow783
fixfast782:
  %t2310 = icmp slt i64 %a0, %t2306
  %t2311 = select i1 %t2310, i64 257, i64 1
  br label %fixmerge784
fixslow783:
  %t2312 = call i64 @rt_lt(i64 %a0, i64 %t2306)
  br label %fixmerge784
fixmerge784:
  %t2313 = phi i64 [ %t2311, %fixfast782 ], [ %t2312, %fixslow783 ]
  %t2314 = icmp ne i64 %t2313, 1
  br i1 %t2314, label %then785, label %else786
then785:
  %t2315 = and i64 %self, -8
  %t2316 = inttoptr i64 %t2315 to ptr
  %t2317 = getelementptr i64, ptr %t2316, i64 2
  %t2318 = load i64, ptr %t2317
  %t2319 = call i64 @rt_string_ref(i64 %t2318, i64 %a0)
  %t2320 = load i64, ptr @"emit.internal:rd-fold-char"
  call void @rt_check_callable(i64 %t2320)
  %t2321 = and i64 %t2320, -8
  %t2322 = inttoptr i64 %t2321 to ptr
  %t2323 = load i64, ptr %t2322
  %t2324 = inttoptr i64 %t2323 to ptr
  %t2325 = call fastcc i64%t2324(i64 %t2320, i64 1, i64 %t2319, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2326 = call i64 @rt_char_to_integer(i64 %t2325)
  %t2327 = and i64 %self, -8
  %t2328 = inttoptr i64 %t2327 to ptr
  %t2329 = getelementptr i64, ptr %t2328, i64 3
  %t2330 = load i64, ptr %t2329
  %t2331 = call i64 @rt_string_ref(i64 %t2330, i64 %a0)
  %t2332 = call i64 @rt_char_to_integer(i64 %t2331)
  %t2333 = or i64 %t2326, %t2332
  %t2334 = and i64 %t2333, 7
  %t2335 = icmp eq i64 %t2334, 0
  br i1 %t2335, label %fixfast787, label %fixslow788
fixfast787:
  %t2336 = icmp eq i64 %t2326, %t2332
  %t2337 = select i1 %t2336, i64 257, i64 1
  br label %fixmerge789
fixslow788:
  %t2338 = call i64 @rt_num_eq(i64 %t2326, i64 %t2332)
  br label %fixmerge789
fixmerge789:
  %t2339 = phi i64 [ %t2337, %fixfast787 ], [ %t2338, %fixslow788 ]
  %t2340 = icmp ne i64 %t2339, 1
  br i1 %t2340, label %then790, label %else791
then790:
  %t2341 = or i64 %a0, 8
  %t2342 = and i64 %t2341, 7
  %t2343 = icmp eq i64 %t2342, 0
  br i1 %t2343, label %fixfast792, label %fixslow793
fixfast792:
  %t2344 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t2345 = extractvalue {i64, i1} %t2344, 0
  %t2346 = extractvalue {i64, i1} %t2344, 1
  br i1 %t2346, label %fixslow793, label %fixmerge794
fixslow793:
  %t2347 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge794
fixmerge794:
  %t2348 = phi i64 [ %t2345, %fixfast792 ], [ %t2347, %fixslow793 ]
  %t2349 = musttail call fastcc i64 @"emit.internal:code_876"(i64 %self, i64 1, i64 %t2348, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2349
else791:
  ret i64 1
else786:
  ret i64 257
}

define fastcc i64 @"emit.internal:code:rd-ci=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2350 = icmp eq i64 %argc, 2
  br i1 %t2350, label %argok796, label %arityerr795
arityerr795:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.145)
  unreachable
argok796:
  %t2351 = call i64 @rt_string_length(i64 %a0)
  %t2352 = call i64 @rt_string_length(i64 %a1)
  %t2353 = or i64 %t2351, %t2352
  %t2354 = and i64 %t2353, 7
  %t2355 = icmp eq i64 %t2354, 0
  br i1 %t2355, label %fixfast797, label %fixslow798
fixfast797:
  %t2356 = icmp eq i64 %t2351, %t2352
  %t2357 = select i1 %t2356, i64 257, i64 1
  br label %fixmerge799
fixslow798:
  %t2358 = call i64 @rt_num_eq(i64 %t2351, i64 %t2352)
  br label %fixmerge799
fixmerge799:
  %t2359 = phi i64 [ %t2357, %fixfast797 ], [ %t2358, %fixslow798 ]
  %t2360 = icmp ne i64 %t2359, 1
  br i1 %t2360, label %then800, label %else801
then800:
  %t2361 = call ptr @rt_alloc_words(i64 5)
  %t2362 = ptrtoint ptr %t2361 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_876" to i64), ptr %t2361
  %t2363 = or i64 %t2362, 4
  %t2364 = getelementptr i64, ptr %t2361, i64 1
  store i64 %t2351, ptr %t2364
  %t2365 = getelementptr i64, ptr %t2361, i64 2
  store i64 %a0, ptr %t2365
  %t2366 = getelementptr i64, ptr %t2361, i64 3
  store i64 %a1, ptr %t2366
  %t2367 = getelementptr i64, ptr %t2361, i64 4
  store i64 %t2363, ptr %t2367
  %t2368 = musttail call fastcc i64 @"emit.internal:code_876"(i64 %t2363, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2368
else801:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-nonfinite"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2372 = icmp eq i64 %argc, 1
  br i1 %t2372, label %argok803, label %arityerr802
arityerr802:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.147)
  unreachable
argok803:
  %t2373 = ptrtoint ptr @.str.obj.149 to i64
  %t2374 = or i64 %t2373, 7
  %t2375 = load i64, ptr @"emit.internal:rd-ci=?"
  call void @rt_check_callable(i64 %t2375)
  %t2376 = and i64 %t2375, -8
  %t2377 = inttoptr i64 %t2376 to ptr
  %t2378 = load i64, ptr %t2377
  %t2379 = inttoptr i64 %t2378 to ptr
  %t2380 = call fastcc i64%t2379(i64 %t2375, i64 2, i64 %a0, i64 %t2374, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2381 = icmp ne i64 %t2380, 1
  br i1 %t2381, label %then804, label %else805
then804:
  %t2382 = ptrtoint ptr @.str.obj.151 to i64
  %t2383 = or i64 %t2382, 7
  %t2384 = call i64 @rt_string_to_flonum(i64 %t2383)
  ret i64 %t2384
else805:
  %t2385 = ptrtoint ptr @.str.obj.153 to i64
  %t2386 = or i64 %t2385, 7
  %t2387 = load i64, ptr @"emit.internal:rd-ci=?"
  call void @rt_check_callable(i64 %t2387)
  %t2388 = and i64 %t2387, -8
  %t2389 = inttoptr i64 %t2388 to ptr
  %t2390 = load i64, ptr %t2389
  %t2391 = inttoptr i64 %t2390 to ptr
  %t2392 = call fastcc i64%t2391(i64 %t2387, i64 2, i64 %a0, i64 %t2386, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2393 = icmp ne i64 %t2392, 1
  br i1 %t2393, label %then806, label %else807
then806:
  %t2394 = ptrtoint ptr @.str.obj.155 to i64
  %t2395 = or i64 %t2394, 7
  %t2396 = call i64 @rt_string_to_flonum(i64 %t2395)
  ret i64 %t2396
else807:
  %t2397 = ptrtoint ptr @.str.obj.157 to i64
  %t2398 = or i64 %t2397, 7
  %t2399 = load i64, ptr @"emit.internal:rd-ci=?"
  call void @rt_check_callable(i64 %t2399)
  %t2400 = and i64 %t2399, -8
  %t2401 = inttoptr i64 %t2400 to ptr
  %t2402 = load i64, ptr %t2401
  %t2403 = inttoptr i64 %t2402 to ptr
  %t2404 = call fastcc i64%t2403(i64 %t2399, i64 2, i64 %a0, i64 %t2398, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2405 = icmp ne i64 %t2404, 1
  br i1 %t2405, label %then808, label %else809
then808:
  %t2406 = ptrtoint ptr @.str.obj.159 to i64
  %t2407 = or i64 %t2406, 7
  %t2408 = call i64 @rt_string_to_flonum(i64 %t2407)
  ret i64 %t2408
else809:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-radix-letter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2412 = icmp eq i64 %argc, 1
  br i1 %t2412, label %argok811, label %arityerr810
arityerr810:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.161)
  unreachable
argok811:
  %t2413 = call i64 @rt_char_to_integer(i64 %a0)
  %t2414 = or i64 %t2413, 784
  %t2415 = and i64 %t2414, 7
  %t2416 = icmp eq i64 %t2415, 0
  br i1 %t2416, label %fixfast812, label %fixslow813
fixfast812:
  %t2417 = icmp eq i64 %t2413, 784
  %t2418 = select i1 %t2417, i64 257, i64 1
  br label %fixmerge814
fixslow813:
  %t2419 = call i64 @rt_num_eq(i64 %t2413, i64 784)
  br label %fixmerge814
fixmerge814:
  %t2420 = phi i64 [ %t2418, %fixfast812 ], [ %t2419, %fixslow813 ]
  %t2421 = icmp ne i64 %t2420, 1
  br i1 %t2421, label %then815, label %else816
then815:
  br label %merge817
else816:
  %t2422 = or i64 %t2413, 528
  %t2423 = and i64 %t2422, 7
  %t2424 = icmp eq i64 %t2423, 0
  br i1 %t2424, label %fixfast818, label %fixslow819
fixfast818:
  %t2425 = icmp eq i64 %t2413, 528
  %t2426 = select i1 %t2425, i64 257, i64 1
  br label %fixmerge820
fixslow819:
  %t2427 = call i64 @rt_num_eq(i64 %t2413, i64 528)
  br label %fixmerge820
fixmerge820:
  %t2428 = phi i64 [ %t2426, %fixfast818 ], [ %t2427, %fixslow819 ]
  br label %merge817
merge817:
  %t2429 = phi i64 [ %t2420, %then815 ], [ %t2428, %fixmerge820 ]
  %t2430 = icmp ne i64 %t2429, 1
  br i1 %t2430, label %then821, label %else822
then821:
  ret i64 16
else822:
  %t2431 = or i64 %t2413, 888
  %t2432 = and i64 %t2431, 7
  %t2433 = icmp eq i64 %t2432, 0
  br i1 %t2433, label %fixfast823, label %fixslow824
fixfast823:
  %t2434 = icmp eq i64 %t2413, 888
  %t2435 = select i1 %t2434, i64 257, i64 1
  br label %fixmerge825
fixslow824:
  %t2436 = call i64 @rt_num_eq(i64 %t2413, i64 888)
  br label %fixmerge825
fixmerge825:
  %t2437 = phi i64 [ %t2435, %fixfast823 ], [ %t2436, %fixslow824 ]
  %t2438 = icmp ne i64 %t2437, 1
  br i1 %t2438, label %then826, label %else827
then826:
  br label %merge828
else827:
  %t2439 = or i64 %t2413, 632
  %t2440 = and i64 %t2439, 7
  %t2441 = icmp eq i64 %t2440, 0
  br i1 %t2441, label %fixfast829, label %fixslow830
fixfast829:
  %t2442 = icmp eq i64 %t2413, 632
  %t2443 = select i1 %t2442, i64 257, i64 1
  br label %fixmerge831
fixslow830:
  %t2444 = call i64 @rt_num_eq(i64 %t2413, i64 632)
  br label %fixmerge831
fixmerge831:
  %t2445 = phi i64 [ %t2443, %fixfast829 ], [ %t2444, %fixslow830 ]
  br label %merge828
merge828:
  %t2446 = phi i64 [ %t2437, %then826 ], [ %t2445, %fixmerge831 ]
  %t2447 = icmp ne i64 %t2446, 1
  br i1 %t2447, label %then832, label %else833
then832:
  ret i64 64
else833:
  %t2448 = or i64 %t2413, 800
  %t2449 = and i64 %t2448, 7
  %t2450 = icmp eq i64 %t2449, 0
  br i1 %t2450, label %fixfast834, label %fixslow835
fixfast834:
  %t2451 = icmp eq i64 %t2413, 800
  %t2452 = select i1 %t2451, i64 257, i64 1
  br label %fixmerge836
fixslow835:
  %t2453 = call i64 @rt_num_eq(i64 %t2413, i64 800)
  br label %fixmerge836
fixmerge836:
  %t2454 = phi i64 [ %t2452, %fixfast834 ], [ %t2453, %fixslow835 ]
  %t2455 = icmp ne i64 %t2454, 1
  br i1 %t2455, label %then837, label %else838
then837:
  br label %merge839
else838:
  %t2456 = or i64 %t2413, 544
  %t2457 = and i64 %t2456, 7
  %t2458 = icmp eq i64 %t2457, 0
  br i1 %t2458, label %fixfast840, label %fixslow841
fixfast840:
  %t2459 = icmp eq i64 %t2413, 544
  %t2460 = select i1 %t2459, i64 257, i64 1
  br label %fixmerge842
fixslow841:
  %t2461 = call i64 @rt_num_eq(i64 %t2413, i64 544)
  br label %fixmerge842
fixmerge842:
  %t2462 = phi i64 [ %t2460, %fixfast840 ], [ %t2461, %fixslow841 ]
  br label %merge839
merge839:
  %t2463 = phi i64 [ %t2454, %then837 ], [ %t2462, %fixmerge842 ]
  %t2464 = icmp ne i64 %t2463, 1
  br i1 %t2464, label %then843, label %else844
then843:
  ret i64 80
else844:
  %t2465 = or i64 %t2413, 960
  %t2466 = and i64 %t2465, 7
  %t2467 = icmp eq i64 %t2466, 0
  br i1 %t2467, label %fixfast845, label %fixslow846
fixfast845:
  %t2468 = icmp eq i64 %t2413, 960
  %t2469 = select i1 %t2468, i64 257, i64 1
  br label %fixmerge847
fixslow846:
  %t2470 = call i64 @rt_num_eq(i64 %t2413, i64 960)
  br label %fixmerge847
fixmerge847:
  %t2471 = phi i64 [ %t2469, %fixfast845 ], [ %t2470, %fixslow846 ]
  %t2472 = icmp ne i64 %t2471, 1
  br i1 %t2472, label %then848, label %else849
then848:
  br label %merge850
else849:
  %t2473 = or i64 %t2413, 704
  %t2474 = and i64 %t2473, 7
  %t2475 = icmp eq i64 %t2474, 0
  br i1 %t2475, label %fixfast851, label %fixslow852
fixfast851:
  %t2476 = icmp eq i64 %t2413, 704
  %t2477 = select i1 %t2476, i64 257, i64 1
  br label %fixmerge853
fixslow852:
  %t2478 = call i64 @rt_num_eq(i64 %t2413, i64 704)
  br label %fixmerge853
fixmerge853:
  %t2479 = phi i64 [ %t2477, %fixfast851 ], [ %t2478, %fixslow852 ]
  br label %merge850
merge850:
  %t2480 = phi i64 [ %t2471, %then848 ], [ %t2479, %fixmerge853 ]
  %t2481 = icmp ne i64 %t2480, 1
  br i1 %t2481, label %then854, label %else855
then854:
  ret i64 128
else855:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-exactness-letter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2485 = icmp eq i64 %argc, 1
  br i1 %t2485, label %argok857, label %arityerr856
arityerr856:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.163)
  unreachable
argok857:
  %t2486 = call i64 @rt_char_to_integer(i64 %a0)
  %t2487 = or i64 %t2486, 808
  %t2488 = and i64 %t2487, 7
  %t2489 = icmp eq i64 %t2488, 0
  br i1 %t2489, label %fixfast858, label %fixslow859
fixfast858:
  %t2490 = icmp eq i64 %t2486, 808
  %t2491 = select i1 %t2490, i64 257, i64 1
  br label %fixmerge860
fixslow859:
  %t2492 = call i64 @rt_num_eq(i64 %t2486, i64 808)
  br label %fixmerge860
fixmerge860:
  %t2493 = phi i64 [ %t2491, %fixfast858 ], [ %t2492, %fixslow859 ]
  %t2494 = icmp ne i64 %t2493, 1
  br i1 %t2494, label %then861, label %else862
then861:
  br label %merge863
else862:
  %t2495 = or i64 %t2486, 552
  %t2496 = and i64 %t2495, 7
  %t2497 = icmp eq i64 %t2496, 0
  br i1 %t2497, label %fixfast864, label %fixslow865
fixfast864:
  %t2498 = icmp eq i64 %t2486, 552
  %t2499 = select i1 %t2498, i64 257, i64 1
  br label %fixmerge866
fixslow865:
  %t2500 = call i64 @rt_num_eq(i64 %t2486, i64 552)
  br label %fixmerge866
fixmerge866:
  %t2501 = phi i64 [ %t2499, %fixfast864 ], [ %t2500, %fixslow865 ]
  br label %merge863
merge863:
  %t2502 = phi i64 [ %t2493, %then861 ], [ %t2501, %fixmerge866 ]
  %t2503 = icmp ne i64 %t2502, 1
  br i1 %t2503, label %then867, label %else868
then867:
  ret i64 8
else868:
  %t2504 = or i64 %t2486, 840
  %t2505 = and i64 %t2504, 7
  %t2506 = icmp eq i64 %t2505, 0
  br i1 %t2506, label %fixfast869, label %fixslow870
fixfast869:
  %t2507 = icmp eq i64 %t2486, 840
  %t2508 = select i1 %t2507, i64 257, i64 1
  br label %fixmerge871
fixslow870:
  %t2509 = call i64 @rt_num_eq(i64 %t2486, i64 840)
  br label %fixmerge871
fixmerge871:
  %t2510 = phi i64 [ %t2508, %fixfast869 ], [ %t2509, %fixslow870 ]
  %t2511 = icmp ne i64 %t2510, 1
  br i1 %t2511, label %then872, label %else873
then872:
  br label %merge874
else873:
  %t2512 = or i64 %t2486, 584
  %t2513 = and i64 %t2512, 7
  %t2514 = icmp eq i64 %t2513, 0
  br i1 %t2514, label %fixfast875, label %fixslow876
fixfast875:
  %t2515 = icmp eq i64 %t2486, 584
  %t2516 = select i1 %t2515, i64 257, i64 1
  br label %fixmerge877
fixslow876:
  %t2517 = call i64 @rt_num_eq(i64 %t2486, i64 584)
  br label %fixmerge877
fixmerge877:
  %t2518 = phi i64 [ %t2516, %fixfast875 ], [ %t2517, %fixslow876 ]
  br label %merge874
merge874:
  %t2519 = phi i64 [ %t2510, %then872 ], [ %t2518, %fixmerge877 ]
  %t2520 = icmp ne i64 %t2519, 1
  br i1 %t2520, label %then878, label %else879
then878:
  ret i64 16
else879:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-scan-prefixes"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2524 = icmp eq i64 %argc, 5
  br i1 %t2524, label %argok881, label %arityerr880
arityerr880:
  call void @rt_arity_error(i64 5, i64 %argc, ptr @.proc.165)
  unreachable
argok881:
  %t2525 = or i64 %a2, %a1
  %t2526 = and i64 %t2525, 7
  %t2527 = icmp eq i64 %t2526, 0
  br i1 %t2527, label %fixfast882, label %fixslow883
fixfast882:
  %t2528 = icmp slt i64 %a2, %a1
  %t2529 = select i1 %t2528, i64 257, i64 1
  br label %fixmerge884
fixslow883:
  %t2530 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge884
fixmerge884:
  %t2531 = phi i64 [ %t2529, %fixfast882 ], [ %t2530, %fixslow883 ]
  %t2532 = icmp ne i64 %t2531, 1
  br i1 %t2532, label %then885, label %else886
then885:
  %t2533 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t2534 = call i64 @rt_char_to_integer(i64 %t2533)
  %t2535 = or i64 %t2534, 280
  %t2536 = and i64 %t2535, 7
  %t2537 = icmp eq i64 %t2536, 0
  br i1 %t2537, label %fixfast888, label %fixslow889
fixfast888:
  %t2538 = icmp eq i64 %t2534, 280
  %t2539 = select i1 %t2538, i64 257, i64 1
  br label %fixmerge890
fixslow889:
  %t2540 = call i64 @rt_num_eq(i64 %t2534, i64 280)
  br label %fixmerge890
fixmerge890:
  %t2541 = phi i64 [ %t2539, %fixfast888 ], [ %t2540, %fixslow889 ]
  br label %merge887
else886:
  br label %merge887
merge887:
  %t2542 = phi i64 [ %t2541, %fixmerge890 ], [ 1, %else886 ]
  %t2543 = icmp ne i64 %t2542, 1
  br i1 %t2543, label %then891, label %else892
then891:
  %t2544 = or i64 %a2, 8
  %t2545 = and i64 %t2544, 7
  %t2546 = icmp eq i64 %t2545, 0
  br i1 %t2546, label %fixfast893, label %fixslow894
fixfast893:
  %t2547 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2548 = extractvalue {i64, i1} %t2547, 0
  %t2549 = extractvalue {i64, i1} %t2547, 1
  br i1 %t2549, label %fixslow894, label %fixmerge895
fixslow894:
  %t2550 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge895
fixmerge895:
  %t2551 = phi i64 [ %t2548, %fixfast893 ], [ %t2550, %fixslow894 ]
  %t2552 = or i64 %t2551, %a1
  %t2553 = and i64 %t2552, 7
  %t2554 = icmp eq i64 %t2553, 0
  br i1 %t2554, label %fixfast896, label %fixslow897
fixfast896:
  %t2555 = icmp slt i64 %t2551, %a1
  %t2556 = select i1 %t2555, i64 257, i64 1
  br label %fixmerge898
fixslow897:
  %t2557 = call i64 @rt_lt(i64 %t2551, i64 %a1)
  br label %fixmerge898
fixmerge898:
  %t2558 = phi i64 [ %t2556, %fixfast896 ], [ %t2557, %fixslow897 ]
  %t2559 = icmp ne i64 %t2558, 1
  br i1 %t2559, label %then899, label %else900
then899:
  %t2560 = or i64 %a2, 8
  %t2561 = and i64 %t2560, 7
  %t2562 = icmp eq i64 %t2561, 0
  br i1 %t2562, label %fixfast901, label %fixslow902
fixfast901:
  %t2563 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2564 = extractvalue {i64, i1} %t2563, 0
  %t2565 = extractvalue {i64, i1} %t2563, 1
  br i1 %t2565, label %fixslow902, label %fixmerge903
fixslow902:
  %t2566 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge903
fixmerge903:
  %t2567 = phi i64 [ %t2564, %fixfast901 ], [ %t2566, %fixslow902 ]
  %t2568 = call i64 @rt_string_ref(i64 %a0, i64 %t2567)
  %t2569 = load i64, ptr @"emit.internal:rd-radix-letter"
  call void @rt_check_callable(i64 %t2569)
  %t2570 = and i64 %t2569, -8
  %t2571 = inttoptr i64 %t2570 to ptr
  %t2572 = load i64, ptr %t2571
  %t2573 = inttoptr i64 %t2572 to ptr
  %t2574 = call fastcc i64%t2573(i64 %t2569, i64 1, i64 %t2568, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2575 = icmp ne i64 %t2574, 1
  br i1 %t2575, label %then904, label %else905
then904:
  %t2576 = icmp ne i64 %a3, 1
  br i1 %t2576, label %then906, label %else907
then906:
  ret i64 1
else907:
  %t2577 = or i64 %a2, 16
  %t2578 = and i64 %t2577, 7
  %t2579 = icmp eq i64 %t2578, 0
  br i1 %t2579, label %fixfast908, label %fixslow909
fixfast908:
  %t2580 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t2581 = extractvalue {i64, i1} %t2580, 0
  %t2582 = extractvalue {i64, i1} %t2580, 1
  br i1 %t2582, label %fixslow909, label %fixmerge910
fixslow909:
  %t2583 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge910
fixmerge910:
  %t2584 = phi i64 [ %t2581, %fixfast908 ], [ %t2583, %fixslow909 ]
  %t2585 = load i64, ptr @"emit.internal:rd-scan-prefixes"
  call void @rt_check_callable(i64 %t2585)
  %t2586 = and i64 %t2585, -8
  %t2587 = inttoptr i64 %t2586 to ptr
  %t2588 = load i64, ptr %t2587
  %t2589 = inttoptr i64 %t2588 to ptr
  %t2590 = musttail call fastcc i64 %t2589(i64 %t2585, i64 5, i64 %a0, i64 %a1, i64 %t2584, i64 %t2574, i64 %a4, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2590
else905:
  %t2591 = or i64 %a2, 8
  %t2592 = and i64 %t2591, 7
  %t2593 = icmp eq i64 %t2592, 0
  br i1 %t2593, label %fixfast911, label %fixslow912
fixfast911:
  %t2594 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2595 = extractvalue {i64, i1} %t2594, 0
  %t2596 = extractvalue {i64, i1} %t2594, 1
  br i1 %t2596, label %fixslow912, label %fixmerge913
fixslow912:
  %t2597 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge913
fixmerge913:
  %t2598 = phi i64 [ %t2595, %fixfast911 ], [ %t2597, %fixslow912 ]
  %t2599 = call i64 @rt_string_ref(i64 %a0, i64 %t2598)
  %t2600 = load i64, ptr @"emit.internal:rd-exactness-letter"
  call void @rt_check_callable(i64 %t2600)
  %t2601 = and i64 %t2600, -8
  %t2602 = inttoptr i64 %t2601 to ptr
  %t2603 = load i64, ptr %t2602
  %t2604 = inttoptr i64 %t2603 to ptr
  %t2605 = call fastcc i64%t2604(i64 %t2600, i64 1, i64 %t2599, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2606 = icmp ne i64 %t2605, 1
  br i1 %t2606, label %then914, label %else915
then914:
  %t2607 = icmp ne i64 %a4, 1
  br i1 %t2607, label %then916, label %else917
then916:
  ret i64 1
else917:
  %t2608 = or i64 %a2, 16
  %t2609 = and i64 %t2608, 7
  %t2610 = icmp eq i64 %t2609, 0
  br i1 %t2610, label %fixfast918, label %fixslow919
fixfast918:
  %t2611 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t2612 = extractvalue {i64, i1} %t2611, 0
  %t2613 = extractvalue {i64, i1} %t2611, 1
  br i1 %t2613, label %fixslow919, label %fixmerge920
fixslow919:
  %t2614 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge920
fixmerge920:
  %t2615 = phi i64 [ %t2612, %fixfast918 ], [ %t2614, %fixslow919 ]
  %t2616 = load i64, ptr @"emit.internal:rd-scan-prefixes"
  call void @rt_check_callable(i64 %t2616)
  %t2617 = and i64 %t2616, -8
  %t2618 = inttoptr i64 %t2617 to ptr
  %t2619 = load i64, ptr %t2618
  %t2620 = inttoptr i64 %t2619 to ptr
  %t2621 = musttail call fastcc i64 %t2620(i64 %t2616, i64 5, i64 %a0, i64 %a1, i64 %t2615, i64 %a3, i64 %t2605, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2621
else915:
  ret i64 1
else900:
  ret i64 1
else892:
  %t2622 = call i64 @rt_cons(i64 %a4, i64 %a2)
  %t2623 = call i64 @rt_cons(i64 %a3, i64 %t2622)
  ret i64 %t2623
}

define fastcc i64 @"emit.internal:code:rd-radix-scan"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2627 = icmp eq i64 %argc, 4
  br i1 %t2627, label %argok922, label %arityerr921
arityerr921:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.167)
  unreachable
argok922:
  %t2628 = or i64 %a2, %a1
  %t2629 = and i64 %t2628, 7
  %t2630 = icmp eq i64 %t2629, 0
  br i1 %t2630, label %fixfast923, label %fixslow924
fixfast923:
  %t2631 = icmp slt i64 %a2, %a1
  %t2632 = select i1 %t2631, i64 257, i64 1
  br label %fixmerge925
fixslow924:
  %t2633 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge925
fixmerge925:
  %t2634 = phi i64 [ %t2632, %fixfast923 ], [ %t2633, %fixslow924 ]
  %t2635 = icmp ne i64 %t2634, 1
  br i1 %t2635, label %then926, label %else927
then926:
  %t2636 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t2637 = load i64, ptr @"emit.internal:%digit-in-radix"
  call void @rt_check_callable(i64 %t2637)
  %t2638 = and i64 %t2637, -8
  %t2639 = inttoptr i64 %t2638 to ptr
  %t2640 = load i64, ptr %t2639
  %t2641 = inttoptr i64 %t2640 to ptr
  %t2642 = call fastcc i64%t2641(i64 %t2637, i64 2, i64 %t2636, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge928
else927:
  br label %merge928
merge928:
  %t2643 = phi i64 [ %t2642, %then926 ], [ 1, %else927 ]
  %t2644 = icmp ne i64 %t2643, 1
  br i1 %t2644, label %then929, label %else930
then929:
  %t2645 = or i64 %a2, 8
  %t2646 = and i64 %t2645, 7
  %t2647 = icmp eq i64 %t2646, 0
  br i1 %t2647, label %fixfast931, label %fixslow932
fixfast931:
  %t2648 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2649 = extractvalue {i64, i1} %t2648, 0
  %t2650 = extractvalue {i64, i1} %t2648, 1
  br i1 %t2650, label %fixslow932, label %fixmerge933
fixslow932:
  %t2651 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge933
fixmerge933:
  %t2652 = phi i64 [ %t2649, %fixfast931 ], [ %t2651, %fixslow932 ]
  %t2653 = load i64, ptr @"emit.internal:rd-radix-scan"
  call void @rt_check_callable(i64 %t2653)
  %t2654 = and i64 %t2653, -8
  %t2655 = inttoptr i64 %t2654 to ptr
  %t2656 = load i64, ptr %t2655
  %t2657 = inttoptr i64 %t2656 to ptr
  %t2658 = musttail call fastcc i64 %t2657(i64 %t2653, i64 4, i64 %a0, i64 %a1, i64 %t2652, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2658
else930:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-rational-body?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2662 = icmp eq i64 %argc, 4
  br i1 %t2662, label %argok935, label %arityerr934
arityerr934:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.169)
  unreachable
argok935:
  %t2663 = or i64 %a2, %a1
  %t2664 = and i64 %t2663, 7
  %t2665 = icmp eq i64 %t2664, 0
  br i1 %t2665, label %fixfast936, label %fixslow937
fixfast936:
  %t2666 = icmp slt i64 %a2, %a1
  %t2667 = select i1 %t2666, i64 257, i64 1
  br label %fixmerge938
fixslow937:
  %t2668 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge938
fixmerge938:
  %t2669 = phi i64 [ %t2667, %fixfast936 ], [ %t2668, %fixslow937 ]
  %t2670 = icmp ne i64 %t2669, 1
  br i1 %t2670, label %then939, label %else940
then939:
  %t2671 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t2672 = load i64, ptr @"emit.internal:rd-sign-char?"
  call void @rt_check_callable(i64 %t2672)
  %t2673 = and i64 %t2672, -8
  %t2674 = inttoptr i64 %t2673 to ptr
  %t2675 = load i64, ptr %t2674
  %t2676 = inttoptr i64 %t2675 to ptr
  %t2677 = call fastcc i64%t2676(i64 %t2672, i64 1, i64 %t2671, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge941
else940:
  br label %merge941
merge941:
  %t2678 = phi i64 [ %t2677, %then939 ], [ 1, %else940 ]
  %t2679 = icmp ne i64 %t2678, 1
  br i1 %t2679, label %then942, label %else943
then942:
  %t2680 = or i64 %a2, 8
  %t2681 = and i64 %t2680, 7
  %t2682 = icmp eq i64 %t2681, 0
  br i1 %t2682, label %fixfast945, label %fixslow946
fixfast945:
  %t2683 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2684 = extractvalue {i64, i1} %t2683, 0
  %t2685 = extractvalue {i64, i1} %t2683, 1
  br i1 %t2685, label %fixslow946, label %fixmerge947
fixslow946:
  %t2686 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge947
fixmerge947:
  %t2687 = phi i64 [ %t2684, %fixfast945 ], [ %t2686, %fixslow946 ]
  br label %merge944
else943:
  br label %merge944
merge944:
  %t2688 = phi i64 [ %t2687, %fixmerge947 ], [ %a2, %else943 ]
  %t2689 = load i64, ptr @"emit.internal:rd-radix-scan"
  call void @rt_check_callable(i64 %t2689)
  %t2690 = and i64 %t2689, -8
  %t2691 = inttoptr i64 %t2690 to ptr
  %t2692 = load i64, ptr %t2691
  %t2693 = inttoptr i64 %t2692 to ptr
  %t2694 = call fastcc i64%t2693(i64 %t2689, i64 4, i64 %a0, i64 %a1, i64 %t2688, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2695 = or i64 %t2688, %t2694
  %t2696 = and i64 %t2695, 7
  %t2697 = icmp eq i64 %t2696, 0
  br i1 %t2697, label %fixfast948, label %fixslow949
fixfast948:
  %t2698 = icmp slt i64 %t2688, %t2694
  %t2699 = select i1 %t2698, i64 257, i64 1
  br label %fixmerge950
fixslow949:
  %t2700 = call i64 @rt_lt(i64 %t2688, i64 %t2694)
  br label %fixmerge950
fixmerge950:
  %t2701 = phi i64 [ %t2699, %fixfast948 ], [ %t2700, %fixslow949 ]
  %t2702 = icmp ne i64 %t2701, 1
  br i1 %t2702, label %then951, label %else952
then951:
  %t2703 = or i64 %t2694, %a1
  %t2704 = and i64 %t2703, 7
  %t2705 = icmp eq i64 %t2704, 0
  br i1 %t2705, label %fixfast953, label %fixslow954
fixfast953:
  %t2706 = icmp slt i64 %t2694, %a1
  %t2707 = select i1 %t2706, i64 257, i64 1
  br label %fixmerge955
fixslow954:
  %t2708 = call i64 @rt_lt(i64 %t2694, i64 %a1)
  br label %fixmerge955
fixmerge955:
  %t2709 = phi i64 [ %t2707, %fixfast953 ], [ %t2708, %fixslow954 ]
  %t2710 = icmp ne i64 %t2709, 1
  br i1 %t2710, label %then956, label %else957
then956:
  %t2711 = call i64 @rt_string_ref(i64 %a0, i64 %t2694)
  %t2712 = call i64 @rt_char_to_integer(i64 %t2711)
  %t2713 = or i64 %t2712, 376
  %t2714 = and i64 %t2713, 7
  %t2715 = icmp eq i64 %t2714, 0
  br i1 %t2715, label %fixfast958, label %fixslow959
fixfast958:
  %t2716 = icmp eq i64 %t2712, 376
  %t2717 = select i1 %t2716, i64 257, i64 1
  br label %fixmerge960
fixslow959:
  %t2718 = call i64 @rt_num_eq(i64 %t2712, i64 376)
  br label %fixmerge960
fixmerge960:
  %t2719 = phi i64 [ %t2717, %fixfast958 ], [ %t2718, %fixslow959 ]
  %t2720 = icmp ne i64 %t2719, 1
  br i1 %t2720, label %then961, label %else962
then961:
  %t2721 = or i64 %t2694, 8
  %t2722 = and i64 %t2721, 7
  %t2723 = icmp eq i64 %t2722, 0
  br i1 %t2723, label %fixfast963, label %fixslow964
fixfast963:
  %t2724 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2694, i64 8)
  %t2725 = extractvalue {i64, i1} %t2724, 0
  %t2726 = extractvalue {i64, i1} %t2724, 1
  br i1 %t2726, label %fixslow964, label %fixmerge965
fixslow964:
  %t2727 = call i64 @rt_add(i64 %t2694, i64 8)
  br label %fixmerge965
fixmerge965:
  %t2728 = phi i64 [ %t2725, %fixfast963 ], [ %t2727, %fixslow964 ]
  %t2729 = load i64, ptr @"emit.internal:rd-radix-scan"
  call void @rt_check_callable(i64 %t2729)
  %t2730 = and i64 %t2729, -8
  %t2731 = inttoptr i64 %t2730 to ptr
  %t2732 = load i64, ptr %t2731
  %t2733 = inttoptr i64 %t2732 to ptr
  %t2734 = call fastcc i64%t2733(i64 %t2729, i64 4, i64 %a0, i64 %a1, i64 %t2728, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2735 = or i64 %t2694, 8
  %t2736 = and i64 %t2735, 7
  %t2737 = icmp eq i64 %t2736, 0
  br i1 %t2737, label %fixfast966, label %fixslow967
fixfast966:
  %t2738 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2694, i64 8)
  %t2739 = extractvalue {i64, i1} %t2738, 0
  %t2740 = extractvalue {i64, i1} %t2738, 1
  br i1 %t2740, label %fixslow967, label %fixmerge968
fixslow967:
  %t2741 = call i64 @rt_add(i64 %t2694, i64 8)
  br label %fixmerge968
fixmerge968:
  %t2742 = phi i64 [ %t2739, %fixfast966 ], [ %t2741, %fixslow967 ]
  %t2743 = or i64 %t2742, %t2734
  %t2744 = and i64 %t2743, 7
  %t2745 = icmp eq i64 %t2744, 0
  br i1 %t2745, label %fixfast969, label %fixslow970
fixfast969:
  %t2746 = icmp slt i64 %t2742, %t2734
  %t2747 = select i1 %t2746, i64 257, i64 1
  br label %fixmerge971
fixslow970:
  %t2748 = call i64 @rt_lt(i64 %t2742, i64 %t2734)
  br label %fixmerge971
fixmerge971:
  %t2749 = phi i64 [ %t2747, %fixfast969 ], [ %t2748, %fixslow970 ]
  %t2750 = icmp ne i64 %t2749, 1
  br i1 %t2750, label %then972, label %else973
then972:
  %t2751 = or i64 %t2734, %a1
  %t2752 = and i64 %t2751, 7
  %t2753 = icmp eq i64 %t2752, 0
  br i1 %t2753, label %fixfast974, label %fixslow975
fixfast974:
  %t2754 = icmp eq i64 %t2734, %a1
  %t2755 = select i1 %t2754, i64 257, i64 1
  br label %fixmerge976
fixslow975:
  %t2756 = call i64 @rt_num_eq(i64 %t2734, i64 %a1)
  br label %fixmerge976
fixmerge976:
  %t2757 = phi i64 [ %t2755, %fixfast974 ], [ %t2756, %fixslow975 ]
  ret i64 %t2757
else973:
  ret i64 1
else962:
  ret i64 1
else957:
  ret i64 1
else952:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-exactness-apply"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2761 = icmp eq i64 %argc, 2
  br i1 %t2761, label %argok978, label %arityerr977
arityerr977:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.171)
  unreachable
argok978:
  %t2762 = call i64 @rt_not(i64 %a1)
  %t2763 = icmp ne i64 %t2762, 1
  br i1 %t2763, label %then979, label %else980
then979:
  ret i64 %a0
else980:
  %t2764 = or i64 %a1, 16
  %t2765 = and i64 %t2764, 7
  %t2766 = icmp eq i64 %t2765, 0
  br i1 %t2766, label %fixfast981, label %fixslow982
fixfast981:
  %t2767 = icmp eq i64 %a1, 16
  %t2768 = select i1 %t2767, i64 257, i64 1
  br label %fixmerge983
fixslow982:
  %t2769 = call i64 @rt_num_eq(i64 %a1, i64 16)
  br label %fixmerge983
fixmerge983:
  %t2770 = phi i64 [ %t2768, %fixfast981 ], [ %t2769, %fixslow982 ]
  %t2771 = icmp ne i64 %t2770, 1
  br i1 %t2771, label %then984, label %else985
then984:
  %t2772 = call i64 @rt_exact_to_inexact(i64 %a0)
  ret i64 %t2772
else985:
  %t2773 = call i64 @rt_exact_p(i64 %a0)
  %t2774 = icmp ne i64 %t2773, 1
  br i1 %t2774, label %then986, label %else987
then986:
  ret i64 %a0
else987:
  %t2775 = call i64 @rt_flo_truncate(i64 %a0)
  %t2776 = or i64 %a0, %t2775
  %t2777 = and i64 %t2776, 7
  %t2778 = icmp eq i64 %t2777, 0
  br i1 %t2778, label %fixfast988, label %fixslow989
fixfast988:
  %t2779 = icmp eq i64 %a0, %t2775
  %t2780 = select i1 %t2779, i64 257, i64 1
  br label %fixmerge990
fixslow989:
  %t2781 = call i64 @rt_num_eq(i64 %a0, i64 %t2775)
  br label %fixmerge990
fixmerge990:
  %t2782 = phi i64 [ %t2780, %fixfast988 ], [ %t2781, %fixslow989 ]
  %t2783 = icmp ne i64 %t2782, 1
  br i1 %t2783, label %then991, label %else992
then991:
  %t2784 = call i64 @rt_inexact_to_exact(i64 %a0)
  ret i64 %t2784
else992:
  %t2785 = load i64, ptr @.sym.slot.173
  %t2786 = icmp eq i64 %t2785, 0
  br i1 %t2786, label %intern993, label %interned994
intern993:
  %t2787 = call i64 @rt_intern(ptr @.str.sym.172)
  store i64 %t2787, ptr @.sym.slot.173
  br label %interned994
interned994:
  %t2788 = phi i64 [ %t2785, %else992 ], [ %t2787, %intern993 ]
  ret i64 %t2788
}

define fastcc i64 @"emit.internal:code:rd-body-number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2792 = icmp eq i64 %argc, 3
  br i1 %t2792, label %argok996, label %arityerr995
arityerr995:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.175)
  unreachable
argok996:
  %t2793 = or i64 %a1, 80
  %t2794 = and i64 %t2793, 7
  %t2795 = icmp eq i64 %t2794, 0
  br i1 %t2795, label %fixfast997, label %fixslow998
fixfast997:
  %t2796 = icmp eq i64 %a1, 80
  %t2797 = select i1 %t2796, i64 257, i64 1
  br label %fixmerge999
fixslow998:
  %t2798 = call i64 @rt_num_eq(i64 %a1, i64 80)
  br label %fixmerge999
fixmerge999:
  %t2799 = phi i64 [ %t2797, %fixfast997 ], [ %t2798, %fixslow998 ]
  %t2800 = icmp ne i64 %t2799, 1
  br i1 %t2800, label %then1000, label %else1001
then1000:
  %t2801 = load i64, ptr @"emit.internal:rd-numeric?"
  call void @rt_check_callable(i64 %t2801)
  %t2802 = and i64 %t2801, -8
  %t2803 = inttoptr i64 %t2802 to ptr
  %t2804 = load i64, ptr %t2803
  %t2805 = inttoptr i64 %t2804 to ptr
  %t2806 = call fastcc i64%t2805(i64 %t2801, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2807 = icmp ne i64 %t2806, 1
  br i1 %t2807, label %then1002, label %else1003
then1002:
  %t2808 = load i64, ptr @"emit.internal:rd-parse-int"
  call void @rt_check_callable(i64 %t2808)
  %t2809 = and i64 %t2808, -8
  %t2810 = inttoptr i64 %t2809 to ptr
  %t2811 = load i64, ptr %t2810
  %t2812 = inttoptr i64 %t2811 to ptr
  %t2813 = call fastcc i64%t2812(i64 %t2808, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2814 = load i64, ptr @"emit.internal:rd-exactness-apply"
  call void @rt_check_callable(i64 %t2814)
  %t2815 = and i64 %t2814, -8
  %t2816 = inttoptr i64 %t2815 to ptr
  %t2817 = load i64, ptr %t2816
  %t2818 = inttoptr i64 %t2817 to ptr
  %t2819 = musttail call fastcc i64 %t2818(i64 %t2814, i64 2, i64 %t2813, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2819
else1003:
  %t2820 = load i64, ptr @"emit.internal:rd-flonum?"
  call void @rt_check_callable(i64 %t2820)
  %t2821 = and i64 %t2820, -8
  %t2822 = inttoptr i64 %t2821 to ptr
  %t2823 = load i64, ptr %t2822
  %t2824 = inttoptr i64 %t2823 to ptr
  %t2825 = call fastcc i64%t2824(i64 %t2820, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2826 = icmp ne i64 %t2825, 1
  br i1 %t2826, label %then1004, label %else1005
then1004:
  %t2827 = call i64 @rt_string_to_flonum(i64 %a0)
  %t2828 = load i64, ptr @"emit.internal:rd-exactness-apply"
  call void @rt_check_callable(i64 %t2828)
  %t2829 = and i64 %t2828, -8
  %t2830 = inttoptr i64 %t2829 to ptr
  %t2831 = load i64, ptr %t2830
  %t2832 = inttoptr i64 %t2831 to ptr
  %t2833 = musttail call fastcc i64 %t2832(i64 %t2828, i64 2, i64 %t2827, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2833
else1005:
  %t2834 = load i64, ptr @"emit.internal:rd-nonfinite"
  call void @rt_check_callable(i64 %t2834)
  %t2835 = and i64 %t2834, -8
  %t2836 = inttoptr i64 %t2835 to ptr
  %t2837 = load i64, ptr %t2836
  %t2838 = inttoptr i64 %t2837 to ptr
  %t2839 = call fastcc i64%t2838(i64 %t2834, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2840 = call i64 @rt_not(i64 %t2839)
  %t2841 = icmp ne i64 %t2840, 1
  br i1 %t2841, label %then1006, label %else1007
then1006:
  %t2842 = load i64, ptr @.sym.slot.177
  %t2843 = icmp eq i64 %t2842, 0
  br i1 %t2843, label %intern1008, label %interned1009
intern1008:
  %t2844 = call i64 @rt_intern(ptr @.str.sym.176)
  store i64 %t2844, ptr @.sym.slot.177
  br label %interned1009
interned1009:
  %t2845 = phi i64 [ %t2842, %then1006 ], [ %t2844, %intern1008 ]
  ret i64 %t2845
else1007:
  %t2846 = icmp ne i64 %a2, 1
  br i1 %t2846, label %then1010, label %else1011
then1010:
  %t2847 = or i64 %a2, 8
  %t2848 = and i64 %t2847, 7
  %t2849 = icmp eq i64 %t2848, 0
  br i1 %t2849, label %fixfast1013, label %fixslow1014
fixfast1013:
  %t2850 = icmp eq i64 %a2, 8
  %t2851 = select i1 %t2850, i64 257, i64 1
  br label %fixmerge1015
fixslow1014:
  %t2852 = call i64 @rt_num_eq(i64 %a2, i64 8)
  br label %fixmerge1015
fixmerge1015:
  %t2853 = phi i64 [ %t2851, %fixfast1013 ], [ %t2852, %fixslow1014 ]
  br label %merge1012
else1011:
  br label %merge1012
merge1012:
  %t2854 = phi i64 [ %t2853, %fixmerge1015 ], [ 1, %else1011 ]
  %t2855 = icmp ne i64 %t2854, 1
  br i1 %t2855, label %then1016, label %else1017
then1016:
  %t2856 = load i64, ptr @.sym.slot.179
  %t2857 = icmp eq i64 %t2856, 0
  br i1 %t2857, label %intern1018, label %interned1019
intern1018:
  %t2858 = call i64 @rt_intern(ptr @.str.sym.178)
  store i64 %t2858, ptr @.sym.slot.179
  br label %interned1019
interned1019:
  %t2859 = phi i64 [ %t2856, %then1016 ], [ %t2858, %intern1018 ]
  ret i64 %t2859
else1017:
  %t2860 = load i64, ptr @"emit.internal:rd-exactness-apply"
  call void @rt_check_callable(i64 %t2860)
  %t2861 = and i64 %t2860, -8
  %t2862 = inttoptr i64 %t2861 to ptr
  %t2863 = load i64, ptr %t2862
  %t2864 = inttoptr i64 %t2863 to ptr
  %t2865 = musttail call fastcc i64 %t2864(i64 %t2860, i64 2, i64 %t2839, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2865
else1001:
  %t2866 = load i64, ptr @"emit.internal:%string->int"
  call void @rt_check_callable(i64 %t2866)
  %t2867 = and i64 %t2866, -8
  %t2868 = inttoptr i64 %t2867 to ptr
  %t2869 = load i64, ptr %t2868
  %t2870 = inttoptr i64 %t2869 to ptr
  %t2871 = call fastcc i64%t2870(i64 %t2866, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2872 = icmp ne i64 %t2871, 1
  br i1 %t2872, label %then1020, label %else1021
then1020:
  %t2873 = load i64, ptr @"emit.internal:rd-exactness-apply"
  call void @rt_check_callable(i64 %t2873)
  %t2874 = and i64 %t2873, -8
  %t2875 = inttoptr i64 %t2874 to ptr
  %t2876 = load i64, ptr %t2875
  %t2877 = inttoptr i64 %t2876 to ptr
  %t2878 = musttail call fastcc i64 %t2877(i64 %t2873, i64 2, i64 %t2871, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2878
else1021:
  %t2879 = load i64, ptr @.sym.slot.177
  %t2880 = icmp eq i64 %t2879, 0
  br i1 %t2880, label %intern1022, label %interned1023
intern1022:
  %t2881 = call i64 @rt_intern(ptr @.str.sym.176)
  store i64 %t2881, ptr @.sym.slot.177
  br label %interned1023
interned1023:
  %t2882 = phi i64 [ %t2879, %else1021 ], [ %t2881, %intern1022 ]
  ret i64 %t2882
}

define fastcc i64 @"emit.internal:code:rd-number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2886 = icmp eq i64 %argc, 2
  br i1 %t2886, label %argok1025, label %arityerr1024
arityerr1024:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.181)
  unreachable
argok1025:
  %t2887 = call i64 @rt_string_length(i64 %a0)
  %t2888 = or i64 0, %t2887
  %t2889 = and i64 %t2888, 7
  %t2890 = icmp eq i64 %t2889, 0
  br i1 %t2890, label %fixfast1026, label %fixslow1027
fixfast1026:
  %t2891 = icmp slt i64 0, %t2887
  %t2892 = select i1 %t2891, i64 257, i64 1
  br label %fixmerge1028
fixslow1027:
  %t2893 = call i64 @rt_lt(i64 0, i64 %t2887)
  br label %fixmerge1028
fixmerge1028:
  %t2894 = phi i64 [ %t2892, %fixfast1026 ], [ %t2893, %fixslow1027 ]
  %t2895 = icmp ne i64 %t2894, 1
  br i1 %t2895, label %then1029, label %else1030
then1029:
  %t2896 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t2897 = call i64 @rt_char_to_integer(i64 %t2896)
  %t2898 = or i64 %t2897, 280
  %t2899 = and i64 %t2898, 7
  %t2900 = icmp eq i64 %t2899, 0
  br i1 %t2900, label %fixfast1032, label %fixslow1033
fixfast1032:
  %t2901 = icmp eq i64 %t2897, 280
  %t2902 = select i1 %t2901, i64 257, i64 1
  br label %fixmerge1034
fixslow1033:
  %t2903 = call i64 @rt_num_eq(i64 %t2897, i64 280)
  br label %fixmerge1034
fixmerge1034:
  %t2904 = phi i64 [ %t2902, %fixfast1032 ], [ %t2903, %fixslow1033 ]
  br label %merge1031
else1030:
  br label %merge1031
merge1031:
  %t2905 = phi i64 [ %t2904, %fixmerge1034 ], [ 1, %else1030 ]
  %t2906 = icmp ne i64 %t2905, 1
  br i1 %t2906, label %then1035, label %else1036
then1035:
  %t2907 = load i64, ptr @"emit.internal:rd-scan-prefixes"
  call void @rt_check_callable(i64 %t2907)
  %t2908 = and i64 %t2907, -8
  %t2909 = inttoptr i64 %t2908 to ptr
  %t2910 = load i64, ptr %t2909
  %t2911 = inttoptr i64 %t2910 to ptr
  %t2912 = call fastcc i64%t2911(i64 %t2907, i64 5, i64 %a0, i64 %t2887, i64 0, i64 1, i64 1, i64 0, i64 0, i64 0, ptr null)
  %t2913 = call i64 @rt_not(i64 %t2912)
  %t2914 = icmp ne i64 %t2913, 1
  br i1 %t2914, label %then1037, label %else1038
then1037:
  %t2915 = load i64, ptr @.sym.slot.179
  %t2916 = icmp eq i64 %t2915, 0
  br i1 %t2916, label %intern1039, label %interned1040
intern1039:
  %t2917 = call i64 @rt_intern(ptr @.str.sym.178)
  store i64 %t2917, ptr @.sym.slot.179
  br label %interned1040
interned1040:
  %t2918 = phi i64 [ %t2915, %then1037 ], [ %t2917, %intern1039 ]
  ret i64 %t2918
else1038:
  %t2919 = call i64 @rt_car(i64 %t2912)
  %t2920 = icmp ne i64 %t2919, 1
  br i1 %t2920, label %then1041, label %else1042
then1041:
  %t2921 = call i64 @rt_car(i64 %t2912)
  br label %merge1043
else1042:
  br label %merge1043
merge1043:
  %t2922 = phi i64 [ %t2921, %then1041 ], [ %a1, %else1042 ]
  %t2923 = load i64, ptr @"emit.internal:cadr"
  call void @rt_check_callable(i64 %t2923)
  %t2924 = and i64 %t2923, -8
  %t2925 = inttoptr i64 %t2924 to ptr
  %t2926 = load i64, ptr %t2925
  %t2927 = inttoptr i64 %t2926 to ptr
  %t2928 = call fastcc i64%t2927(i64 %t2923, i64 1, i64 %t2912, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2929 = load i64, ptr @"emit.internal:cddr"
  call void @rt_check_callable(i64 %t2929)
  %t2930 = and i64 %t2929, -8
  %t2931 = inttoptr i64 %t2930 to ptr
  %t2932 = load i64, ptr %t2931
  %t2933 = inttoptr i64 %t2932 to ptr
  %t2934 = call fastcc i64%t2933(i64 %t2929, i64 1, i64 %t2912, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2935 = call i64 @rt_substring(i64 %a0, i64 %t2934, i64 %t2887)
  %t2936 = load i64, ptr @"emit.internal:rd-body-number"
  call void @rt_check_callable(i64 %t2936)
  %t2937 = and i64 %t2936, -8
  %t2938 = inttoptr i64 %t2937 to ptr
  %t2939 = load i64, ptr %t2938
  %t2940 = inttoptr i64 %t2939 to ptr
  %t2941 = call fastcc i64%t2940(i64 %t2936, i64 3, i64 %t2935, i64 %t2922, i64 %t2928, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2942 = load i64, ptr @.sym.slot.177
  %t2943 = icmp eq i64 %t2942, 0
  br i1 %t2943, label %intern1044, label %interned1045
intern1044:
  %t2944 = call i64 @rt_intern(ptr @.str.sym.176)
  store i64 %t2944, ptr @.sym.slot.177
  br label %interned1045
interned1045:
  %t2945 = phi i64 [ %t2942, %merge1043 ], [ %t2944, %intern1044 ]
  %t2946 = call i64 @rt_eq_p(i64 %t2941, i64 %t2945)
  %t2947 = icmp ne i64 %t2946, 1
  br i1 %t2947, label %then1046, label %else1047
then1046:
  %t2948 = load i64, ptr @"emit.internal:rd-rational-body?"
  call void @rt_check_callable(i64 %t2948)
  %t2949 = and i64 %t2948, -8
  %t2950 = inttoptr i64 %t2949 to ptr
  %t2951 = load i64, ptr %t2950
  %t2952 = inttoptr i64 %t2951 to ptr
  %t2953 = call fastcc i64%t2952(i64 %t2948, i64 4, i64 %a0, i64 %t2887, i64 %t2934, i64 %t2922, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2954 = icmp ne i64 %t2953, 1
  br i1 %t2954, label %then1048, label %else1049
then1048:
  %t2955 = load i64, ptr @.sym.slot.173
  %t2956 = icmp eq i64 %t2955, 0
  br i1 %t2956, label %intern1050, label %interned1051
intern1050:
  %t2957 = call i64 @rt_intern(ptr @.str.sym.172)
  store i64 %t2957, ptr @.sym.slot.173
  br label %interned1051
interned1051:
  %t2958 = phi i64 [ %t2955, %then1048 ], [ %t2957, %intern1050 ]
  ret i64 %t2958
else1049:
  %t2959 = load i64, ptr @.sym.slot.179
  %t2960 = icmp eq i64 %t2959, 0
  br i1 %t2960, label %intern1052, label %interned1053
intern1052:
  %t2961 = call i64 @rt_intern(ptr @.str.sym.178)
  store i64 %t2961, ptr @.sym.slot.179
  br label %interned1053
interned1053:
  %t2962 = phi i64 [ %t2959, %else1049 ], [ %t2961, %intern1052 ]
  ret i64 %t2962
else1047:
  ret i64 %t2941
else1036:
  %t2963 = or i64 %a1, 80
  %t2964 = and i64 %t2963, 7
  %t2965 = icmp eq i64 %t2964, 0
  br i1 %t2965, label %fixfast1054, label %fixslow1055
fixfast1054:
  %t2966 = icmp eq i64 %a1, 80
  %t2967 = select i1 %t2966, i64 257, i64 1
  br label %fixmerge1056
fixslow1055:
  %t2968 = call i64 @rt_num_eq(i64 %a1, i64 80)
  br label %fixmerge1056
fixmerge1056:
  %t2969 = phi i64 [ %t2967, %fixfast1054 ], [ %t2968, %fixslow1055 ]
  %t2970 = icmp ne i64 %t2969, 1
  br i1 %t2970, label %then1057, label %else1058
then1057:
  %t2971 = or i64 0, %t2887
  %t2972 = and i64 %t2971, 7
  %t2973 = icmp eq i64 %t2972, 0
  br i1 %t2973, label %fixfast1060, label %fixslow1061
fixfast1060:
  %t2974 = icmp slt i64 0, %t2887
  %t2975 = select i1 %t2974, i64 257, i64 1
  br label %fixmerge1062
fixslow1061:
  %t2976 = call i64 @rt_lt(i64 0, i64 %t2887)
  br label %fixmerge1062
fixmerge1062:
  %t2977 = phi i64 [ %t2975, %fixfast1060 ], [ %t2976, %fixslow1061 ]
  %t2978 = icmp ne i64 %t2977, 1
  br i1 %t2978, label %then1063, label %else1064
then1063:
  %t2979 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t2980 = load i64, ptr @"emit.internal:rd-number-start?"
  call void @rt_check_callable(i64 %t2980)
  %t2981 = and i64 %t2980, -8
  %t2982 = inttoptr i64 %t2981 to ptr
  %t2983 = load i64, ptr %t2982
  %t2984 = inttoptr i64 %t2983 to ptr
  %t2985 = call fastcc i64%t2984(i64 %t2980, i64 1, i64 %t2979, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2986 = call i64 @rt_not(i64 %t2985)
  br label %merge1065
else1064:
  br label %merge1065
merge1065:
  %t2987 = phi i64 [ %t2986, %then1063 ], [ 1, %else1064 ]
  br label %merge1059
else1058:
  br label %merge1059
merge1059:
  %t2988 = phi i64 [ %t2987, %merge1065 ], [ 1, %else1058 ]
  %t2989 = icmp ne i64 %t2988, 1
  br i1 %t2989, label %then1066, label %else1067
then1066:
  %t2990 = load i64, ptr @.sym.slot.177
  %t2991 = icmp eq i64 %t2990, 0
  br i1 %t2991, label %intern1068, label %interned1069
intern1068:
  %t2992 = call i64 @rt_intern(ptr @.str.sym.176)
  store i64 %t2992, ptr @.sym.slot.177
  br label %interned1069
interned1069:
  %t2993 = phi i64 [ %t2990, %then1066 ], [ %t2992, %intern1068 ]
  ret i64 %t2993
else1067:
  %t2994 = load i64, ptr @"emit.internal:rd-body-number"
  call void @rt_check_callable(i64 %t2994)
  %t2995 = and i64 %t2994, -8
  %t2996 = inttoptr i64 %t2995 to ptr
  %t2997 = load i64, ptr %t2996
  %t2998 = inttoptr i64 %t2997 to ptr
  %t2999 = call fastcc i64%t2998(i64 %t2994, i64 3, i64 %a0, i64 %a1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3000 = load i64, ptr @.sym.slot.177
  %t3001 = icmp eq i64 %t3000, 0
  br i1 %t3001, label %intern1070, label %interned1071
intern1070:
  %t3002 = call i64 @rt_intern(ptr @.str.sym.176)
  store i64 %t3002, ptr @.sym.slot.177
  br label %interned1071
interned1071:
  %t3003 = phi i64 [ %t3000, %else1067 ], [ %t3002, %intern1070 ]
  %t3004 = call i64 @rt_eq_p(i64 %t2999, i64 %t3003)
  %t3005 = icmp ne i64 %t3004, 1
  br i1 %t3005, label %then1072, label %else1073
then1072:
  %t3006 = load i64, ptr @"emit.internal:rd-rational-body?"
  call void @rt_check_callable(i64 %t3006)
  %t3007 = and i64 %t3006, -8
  %t3008 = inttoptr i64 %t3007 to ptr
  %t3009 = load i64, ptr %t3008
  %t3010 = inttoptr i64 %t3009 to ptr
  %t3011 = call fastcc i64%t3010(i64 %t3006, i64 4, i64 %a0, i64 %t2887, i64 0, i64 %a1, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3012 = icmp ne i64 %t3011, 1
  br i1 %t3012, label %then1074, label %else1075
then1074:
  %t3013 = load i64, ptr @.sym.slot.173
  %t3014 = icmp eq i64 %t3013, 0
  br i1 %t3014, label %intern1076, label %interned1077
intern1076:
  %t3015 = call i64 @rt_intern(ptr @.str.sym.172)
  store i64 %t3015, ptr @.sym.slot.173
  br label %interned1077
interned1077:
  %t3016 = phi i64 [ %t3013, %then1074 ], [ %t3015, %intern1076 ]
  ret i64 %t3016
else1075:
  ret i64 %t2999
else1073:
  ret i64 %t2999
}

define fastcc i64 @"emit.internal:code:rd-number-start?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3020 = icmp eq i64 %argc, 1
  br i1 %t3020, label %argok1079, label %arityerr1078
arityerr1078:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.183)
  unreachable
argok1079:
  %t3021 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t3021)
  %t3022 = and i64 %t3021, -8
  %t3023 = inttoptr i64 %t3022 to ptr
  %t3024 = load i64, ptr %t3023
  %t3025 = inttoptr i64 %t3024 to ptr
  %t3026 = call fastcc i64%t3025(i64 %t3021, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3027 = icmp ne i64 %t3026, 1
  br i1 %t3027, label %then1080, label %else1081
then1080:
  ret i64 %t3026
else1081:
  %t3028 = call i64 @rt_char_to_integer(i64 %a0)
  %t3029 = or i64 %t3028, 344
  %t3030 = and i64 %t3029, 7
  %t3031 = icmp eq i64 %t3030, 0
  br i1 %t3031, label %fixfast1082, label %fixslow1083
fixfast1082:
  %t3032 = icmp eq i64 %t3028, 344
  %t3033 = select i1 %t3032, i64 257, i64 1
  br label %fixmerge1084
fixslow1083:
  %t3034 = call i64 @rt_num_eq(i64 %t3028, i64 344)
  br label %fixmerge1084
fixmerge1084:
  %t3035 = phi i64 [ %t3033, %fixfast1082 ], [ %t3034, %fixslow1083 ]
  %t3036 = icmp ne i64 %t3035, 1
  br i1 %t3036, label %then1085, label %else1086
then1085:
  ret i64 %t3035
else1086:
  %t3037 = or i64 %t3028, 360
  %t3038 = and i64 %t3037, 7
  %t3039 = icmp eq i64 %t3038, 0
  br i1 %t3039, label %fixfast1087, label %fixslow1088
fixfast1087:
  %t3040 = icmp eq i64 %t3028, 360
  %t3041 = select i1 %t3040, i64 257, i64 1
  br label %fixmerge1089
fixslow1088:
  %t3042 = call i64 @rt_num_eq(i64 %t3028, i64 360)
  br label %fixmerge1089
fixmerge1089:
  %t3043 = phi i64 [ %t3041, %fixfast1087 ], [ %t3042, %fixslow1088 ]
  %t3044 = icmp ne i64 %t3043, 1
  br i1 %t3044, label %then1090, label %else1091
then1090:
  ret i64 %t3043
else1091:
  %t3045 = or i64 %t3028, 368
  %t3046 = and i64 %t3045, 7
  %t3047 = icmp eq i64 %t3046, 0
  br i1 %t3047, label %fixfast1092, label %fixslow1093
fixfast1092:
  %t3048 = icmp eq i64 %t3028, 368
  %t3049 = select i1 %t3048, i64 257, i64 1
  br label %fixmerge1094
fixslow1093:
  %t3050 = call i64 @rt_num_eq(i64 %t3028, i64 368)
  br label %fixmerge1094
fixmerge1094:
  %t3051 = phi i64 [ %t3049, %fixfast1092 ], [ %t3050, %fixslow1093 ]
  ret i64 %t3051
}

define fastcc i64 @"emit.internal:code:rd-number-reason?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3055 = icmp eq i64 %argc, 1
  br i1 %t3055, label %argok1096, label %arityerr1095
arityerr1095:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.185)
  unreachable
argok1096:
  %t3056 = load i64, ptr @.sym.slot.173
  %t3057 = icmp eq i64 %t3056, 0
  br i1 %t3057, label %intern1097, label %interned1098
intern1097:
  %t3058 = call i64 @rt_intern(ptr @.str.sym.172)
  store i64 %t3058, ptr @.sym.slot.173
  br label %interned1098
interned1098:
  %t3059 = phi i64 [ %t3056, %argok1096 ], [ %t3058, %intern1097 ]
  %t3060 = call i64 @rt_eq_p(i64 %a0, i64 %t3059)
  %t3061 = icmp ne i64 %t3060, 1
  br i1 %t3061, label %then1099, label %else1100
then1099:
  ret i64 %t3060
else1100:
  %t3062 = load i64, ptr @.sym.slot.179
  %t3063 = icmp eq i64 %t3062, 0
  br i1 %t3063, label %intern1101, label %interned1102
intern1101:
  %t3064 = call i64 @rt_intern(ptr @.str.sym.178)
  store i64 %t3064, ptr @.sym.slot.179
  br label %interned1102
interned1102:
  %t3065 = phi i64 [ %t3062, %else1100 ], [ %t3064, %intern1101 ]
  %t3066 = call i64 @rt_eq_p(i64 %a0, i64 %t3065)
  ret i64 %t3066
}

define fastcc i64 @"emit.internal:code:rd-fold-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3070 = icmp eq i64 %argc, 1
  br i1 %t3070, label %argok1104, label %arityerr1103
arityerr1103:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.187)
  unreachable
argok1104:
  %t3071 = call i64 @rt_char_to_integer(i64 %a0)
  %t3072 = or i64 512, %t3071
  %t3073 = and i64 %t3072, 7
  %t3074 = icmp eq i64 %t3073, 0
  br i1 %t3074, label %fixfast1105, label %fixslow1106
fixfast1105:
  %t3075 = icmp slt i64 512, %t3071
  %t3076 = select i1 %t3075, i64 257, i64 1
  br label %fixmerge1107
fixslow1106:
  %t3077 = call i64 @rt_lt(i64 512, i64 %t3071)
  br label %fixmerge1107
fixmerge1107:
  %t3078 = phi i64 [ %t3076, %fixfast1105 ], [ %t3077, %fixslow1106 ]
  %t3079 = icmp ne i64 %t3078, 1
  br i1 %t3079, label %then1108, label %else1109
then1108:
  %t3080 = or i64 %t3071, 728
  %t3081 = and i64 %t3080, 7
  %t3082 = icmp eq i64 %t3081, 0
  br i1 %t3082, label %fixfast1111, label %fixslow1112
fixfast1111:
  %t3083 = icmp slt i64 %t3071, 728
  %t3084 = select i1 %t3083, i64 257, i64 1
  br label %fixmerge1113
fixslow1112:
  %t3085 = call i64 @rt_lt(i64 %t3071, i64 728)
  br label %fixmerge1113
fixmerge1113:
  %t3086 = phi i64 [ %t3084, %fixfast1111 ], [ %t3085, %fixslow1112 ]
  br label %merge1110
else1109:
  br label %merge1110
merge1110:
  %t3087 = phi i64 [ %t3086, %fixmerge1113 ], [ 1, %else1109 ]
  %t3088 = icmp ne i64 %t3087, 1
  br i1 %t3088, label %then1114, label %else1115
then1114:
  %t3089 = or i64 %t3071, 256
  %t3090 = and i64 %t3089, 7
  %t3091 = icmp eq i64 %t3090, 0
  br i1 %t3091, label %fixfast1116, label %fixslow1117
fixfast1116:
  %t3092 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3071, i64 256)
  %t3093 = extractvalue {i64, i1} %t3092, 0
  %t3094 = extractvalue {i64, i1} %t3092, 1
  br i1 %t3094, label %fixslow1117, label %fixmerge1118
fixslow1117:
  %t3095 = call i64 @rt_add(i64 %t3071, i64 256)
  br label %fixmerge1118
fixmerge1118:
  %t3096 = phi i64 [ %t3093, %fixfast1116 ], [ %t3095, %fixslow1117 ]
  %t3097 = call i64 @rt_integer_to_char(i64 %t3096)
  ret i64 %t3097
else1115:
  ret i64 %a0
}

define fastcc i64 @"emit.internal:code_1030"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3101 = icmp eq i64 %argc, 2
  br i1 %t3101, label %argok1120, label %arityerr1119
arityerr1119:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.189)
  unreachable
argok1120:
  %t3102 = and i64 %self, -8
  %t3103 = inttoptr i64 %t3102 to ptr
  %t3104 = getelementptr i64, ptr %t3103, i64 1
  %t3105 = load i64, ptr %t3104
  %t3106 = or i64 %a0, %t3105
  %t3107 = and i64 %t3106, 7
  %t3108 = icmp eq i64 %t3107, 0
  br i1 %t3108, label %fixfast1121, label %fixslow1122
fixfast1121:
  %t3109 = icmp eq i64 %a0, %t3105
  %t3110 = select i1 %t3109, i64 257, i64 1
  br label %fixmerge1123
fixslow1122:
  %t3111 = call i64 @rt_num_eq(i64 %a0, i64 %t3105)
  br label %fixmerge1123
fixmerge1123:
  %t3112 = phi i64 [ %t3110, %fixfast1121 ], [ %t3111, %fixslow1122 ]
  %t3113 = icmp ne i64 %t3112, 1
  br i1 %t3113, label %then1124, label %else1125
then1124:
  %t3114 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t3114)
  %t3115 = and i64 %t3114, -8
  %t3116 = inttoptr i64 %t3115 to ptr
  %t3117 = load i64, ptr %t3116
  %t3118 = inttoptr i64 %t3117 to ptr
  %t3119 = call fastcc i64%t3118(i64 %t3114, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3120 = call i64 @rt_list_to_string(i64 %t3119)
  ret i64 %t3120
else1125:
  %t3121 = or i64 %a0, 8
  %t3122 = and i64 %t3121, 7
  %t3123 = icmp eq i64 %t3122, 0
  br i1 %t3123, label %fixfast1126, label %fixslow1127
fixfast1126:
  %t3124 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3125 = extractvalue {i64, i1} %t3124, 0
  %t3126 = extractvalue {i64, i1} %t3124, 1
  br i1 %t3126, label %fixslow1127, label %fixmerge1128
fixslow1127:
  %t3127 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1128
fixmerge1128:
  %t3128 = phi i64 [ %t3125, %fixfast1126 ], [ %t3127, %fixslow1127 ]
  %t3129 = and i64 %self, -8
  %t3130 = inttoptr i64 %t3129 to ptr
  %t3131 = getelementptr i64, ptr %t3130, i64 3
  %t3132 = load i64, ptr %t3131
  %t3133 = call i64 @rt_string_ref(i64 %t3132, i64 %a0)
  %t3134 = load i64, ptr @"emit.internal:rd-fold-char"
  call void @rt_check_callable(i64 %t3134)
  %t3135 = and i64 %t3134, -8
  %t3136 = inttoptr i64 %t3135 to ptr
  %t3137 = load i64, ptr %t3136
  %t3138 = inttoptr i64 %t3137 to ptr
  %t3139 = call fastcc i64%t3138(i64 %t3134, i64 1, i64 %t3133, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3140 = call i64 @rt_cons(i64 %t3139, i64 %a1)
  %t3141 = musttail call fastcc i64 @"emit.internal:code_1030"(i64 %self, i64 2, i64 %t3128, i64 %t3140, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3141
}

define fastcc i64 @"emit.internal:code:rd-fold-token"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3142 = icmp eq i64 %argc, 1
  br i1 %t3142, label %argok1130, label %arityerr1129
arityerr1129:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.191)
  unreachable
argok1130:
  %t3143 = call i64 @rt_string_length(i64 %a0)
  %t3144 = call ptr @rt_alloc_words(i64 4)
  %t3145 = ptrtoint ptr %t3144 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1030" to i64), ptr %t3144
  %t3146 = or i64 %t3145, 4
  %t3147 = getelementptr i64, ptr %t3144, i64 1
  store i64 %t3143, ptr %t3147
  %t3148 = getelementptr i64, ptr %t3144, i64 2
  store i64 %t3146, ptr %t3148
  %t3149 = getelementptr i64, ptr %t3144, i64 3
  store i64 %a0, ptr %t3149
  %t3150 = musttail call fastcc i64 @"emit.internal:code_1030"(i64 %t3146, i64 2, i64 0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3150
}

define fastcc i64 @"emit.internal:code:rd-atom"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3154 = icmp eq i64 %argc, 4
  br i1 %t3154, label %argok1132, label %arityerr1131
arityerr1131:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.193)
  unreachable
argok1132:
  %t3155 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t3155)
  %t3156 = and i64 %t3155, -8
  %t3157 = inttoptr i64 %t3156 to ptr
  %t3158 = load i64, ptr %t3157
  %t3159 = inttoptr i64 %t3158 to ptr
  %t3160 = call fastcc i64%t3159(i64 %t3155, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3161 = or i64 %a2, %t3160
  %t3162 = and i64 %t3161, 7
  %t3163 = icmp eq i64 %t3162, 0
  br i1 %t3163, label %fixfast1133, label %fixslow1134
fixfast1133:
  %t3164 = icmp eq i64 %a2, %t3160
  %t3165 = select i1 %t3164, i64 257, i64 1
  br label %fixmerge1135
fixslow1134:
  %t3166 = call i64 @rt_num_eq(i64 %a2, i64 %t3160)
  br label %fixmerge1135
fixmerge1135:
  %t3167 = phi i64 [ %t3165, %fixfast1133 ], [ %t3166, %fixslow1134 ]
  %t3168 = icmp ne i64 %t3167, 1
  br i1 %t3168, label %then1136, label %else1137
then1136:
  %t3169 = load i64, ptr @.sym.slot.195
  %t3170 = icmp eq i64 %t3169, 0
  br i1 %t3170, label %intern1138, label %interned1139
intern1138:
  %t3171 = call i64 @rt_intern(ptr @.str.sym.194)
  store i64 %t3171, ptr @.sym.slot.195
  br label %interned1139
interned1139:
  %t3172 = phi i64 [ %t3169, %then1136 ], [ %t3171, %intern1138 ]
  %t3173 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3173)
  %t3174 = and i64 %t3173, -8
  %t3175 = inttoptr i64 %t3174 to ptr
  %t3176 = load i64, ptr %t3175
  %t3177 = inttoptr i64 %t3176 to ptr
  %t3178 = musttail call fastcc i64 %t3177(i64 %t3173, i64 2, i64 %t3172, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3178
else1137:
  %t3179 = load i64, ptr @"emit.internal:rd-latest"
  call void @rt_check_callable(i64 %t3179)
  %t3180 = and i64 %t3179, -8
  %t3181 = inttoptr i64 %t3180 to ptr
  %t3182 = load i64, ptr %t3181
  %t3183 = inttoptr i64 %t3182 to ptr
  %t3184 = call fastcc i64%t3183(i64 %t3179, i64 2, i64 %a0, i64 %t3160, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3185 = call i64 @rt_substring(i64 %t3184, i64 %a2, i64 %t3160)
  %t3186 = load i64, ptr @"emit.internal:rd-number"
  call void @rt_check_callable(i64 %t3186)
  %t3187 = and i64 %t3186, -8
  %t3188 = inttoptr i64 %t3187 to ptr
  %t3189 = load i64, ptr %t3188
  %t3190 = inttoptr i64 %t3189 to ptr
  %t3191 = call fastcc i64%t3190(i64 %t3186, i64 2, i64 %t3185, i64 80, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3192 = load i64, ptr @.sym.slot.177
  %t3193 = icmp eq i64 %t3192, 0
  br i1 %t3193, label %intern1140, label %interned1141
intern1140:
  %t3194 = call i64 @rt_intern(ptr @.str.sym.176)
  store i64 %t3194, ptr @.sym.slot.177
  br label %interned1141
interned1141:
  %t3195 = phi i64 [ %t3192, %else1137 ], [ %t3194, %intern1140 ]
  %t3196 = call i64 @rt_eq_p(i64 %t3191, i64 %t3195)
  %t3197 = icmp ne i64 %t3196, 1
  br i1 %t3197, label %then1142, label %else1143
then1142:
  %t3198 = load i64, ptr @"emit.internal:rd-fold?"
  call void @rt_check_callable(i64 %t3198)
  %t3199 = and i64 %t3198, -8
  %t3200 = inttoptr i64 %t3199 to ptr
  %t3201 = load i64, ptr %t3200
  %t3202 = inttoptr i64 %t3201 to ptr
  %t3203 = call fastcc i64%t3202(i64 %t3198, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3204 = icmp ne i64 %t3203, 1
  br i1 %t3204, label %then1144, label %else1145
then1144:
  %t3205 = load i64, ptr @"emit.internal:rd-fold-token"
  call void @rt_check_callable(i64 %t3205)
  %t3206 = and i64 %t3205, -8
  %t3207 = inttoptr i64 %t3206 to ptr
  %t3208 = load i64, ptr %t3207
  %t3209 = inttoptr i64 %t3208 to ptr
  %t3210 = call fastcc i64%t3209(i64 %t3205, i64 1, i64 %t3185, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1146
else1145:
  br label %merge1146
merge1146:
  %t3211 = phi i64 [ %t3210, %then1144 ], [ %t3185, %else1145 ]
  %t3212 = call i64 @rt_string_to_symbol(i64 %t3211)
  %t3213 = call i64 @rt_cons(i64 %t3212, i64 %t3160)
  ret i64 %t3213
else1143:
  %t3214 = load i64, ptr @"emit.internal:rd-number-reason?"
  call void @rt_check_callable(i64 %t3214)
  %t3215 = and i64 %t3214, -8
  %t3216 = inttoptr i64 %t3215 to ptr
  %t3217 = load i64, ptr %t3216
  %t3218 = inttoptr i64 %t3217 to ptr
  %t3219 = call fastcc i64%t3218(i64 %t3214, i64 1, i64 %t3191, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3220 = icmp ne i64 %t3219, 1
  br i1 %t3220, label %then1147, label %else1148
then1147:
  %t3221 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3221)
  %t3222 = and i64 %t3221, -8
  %t3223 = inttoptr i64 %t3222 to ptr
  %t3224 = load i64, ptr %t3223
  %t3225 = inttoptr i64 %t3224 to ptr
  %t3226 = musttail call fastcc i64 %t3225(i64 %t3221, i64 2, i64 %t3191, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3226
else1148:
  %t3227 = call i64 @rt_cons(i64 %t3191, i64 %t3160)
  ret i64 %t3227
}

define fastcc i64 @"emit.internal:code:rd-token-at"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3231 = icmp eq i64 %argc, 3
  br i1 %t3231, label %argok1150, label %arityerr1149
arityerr1149:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.197)
  unreachable
argok1150:
  %t3232 = or i64 0, %a2
  %t3233 = and i64 %t3232, 7
  %t3234 = icmp eq i64 %t3233, 0
  br i1 %t3234, label %fixfast1151, label %fixslow1152
fixfast1151:
  %t3235 = icmp slt i64 0, %a2
  %t3236 = select i1 %t3235, i64 257, i64 1
  br label %fixmerge1153
fixslow1152:
  %t3237 = call i64 @rt_lt(i64 0, i64 %a2)
  br label %fixmerge1153
fixmerge1153:
  %t3238 = phi i64 [ %t3236, %fixfast1151 ], [ %t3237, %fixslow1152 ]
  %t3239 = icmp ne i64 %t3238, 1
  br i1 %t3239, label %then1154, label %else1155
then1154:
  br label %merge1156
else1155:
  %t3240 = or i64 0, %a2
  %t3241 = and i64 %t3240, 7
  %t3242 = icmp eq i64 %t3241, 0
  br i1 %t3242, label %fixfast1157, label %fixslow1158
fixfast1157:
  %t3243 = icmp eq i64 0, %a2
  %t3244 = select i1 %t3243, i64 257, i64 1
  br label %fixmerge1159
fixslow1158:
  %t3245 = call i64 @rt_num_eq(i64 0, i64 %a2)
  br label %fixmerge1159
fixmerge1159:
  %t3246 = phi i64 [ %t3244, %fixfast1157 ], [ %t3245, %fixslow1158 ]
  br label %merge1156
merge1156:
  %t3247 = phi i64 [ 257, %then1154 ], [ %t3246, %fixmerge1159 ]
  %t3248 = icmp ne i64 %t3247, 1
  br i1 %t3248, label %then1160, label %else1161
then1160:
  %t3249 = or i64 %a2, %a1
  %t3250 = and i64 %t3249, 7
  %t3251 = icmp eq i64 %t3250, 0
  br i1 %t3251, label %fixfast1163, label %fixslow1164
fixfast1163:
  %t3252 = icmp slt i64 %a2, %a1
  %t3253 = select i1 %t3252, i64 257, i64 1
  br label %fixmerge1165
fixslow1164:
  %t3254 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1165
fixmerge1165:
  %t3255 = phi i64 [ %t3253, %fixfast1163 ], [ %t3254, %fixslow1164 ]
  br label %merge1162
else1161:
  br label %merge1162
merge1162:
  %t3256 = phi i64 [ %t3255, %fixmerge1165 ], [ 1, %else1161 ]
  %t3257 = icmp ne i64 %t3256, 1
  br i1 %t3257, label %then1166, label %else1167
then1166:
  %t3258 = or i64 %a2, 8
  %t3259 = and i64 %t3258, 7
  %t3260 = icmp eq i64 %t3259, 0
  br i1 %t3260, label %fixfast1168, label %fixslow1169
fixfast1168:
  %t3261 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3262 = extractvalue {i64, i1} %t3261, 0
  %t3263 = extractvalue {i64, i1} %t3261, 1
  br i1 %t3263, label %fixslow1169, label %fixmerge1170
fixslow1169:
  %t3264 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1170
fixmerge1170:
  %t3265 = phi i64 [ %t3262, %fixfast1168 ], [ %t3264, %fixslow1169 ]
  %t3266 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t3266)
  %t3267 = and i64 %t3266, -8
  %t3268 = inttoptr i64 %t3267 to ptr
  %t3269 = load i64, ptr %t3268
  %t3270 = inttoptr i64 %t3269 to ptr
  %t3271 = call fastcc i64%t3270(i64 %t3266, i64 3, i64 %a0, i64 %a1, i64 %t3265, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3272 = load i64, ptr @"emit.internal:rd-latest"
  call void @rt_check_callable(i64 %t3272)
  %t3273 = and i64 %t3272, -8
  %t3274 = inttoptr i64 %t3273 to ptr
  %t3275 = load i64, ptr %t3274
  %t3276 = inttoptr i64 %t3275 to ptr
  %t3277 = call fastcc i64%t3276(i64 %t3272, i64 2, i64 %a0, i64 %t3271, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3278 = call i64 @rt_substring(i64 %t3277, i64 %a2, i64 %t3271)
  ret i64 %t3278
else1167:
  %t3279 = ptrtoint ptr @.str.obj.199 to i64
  %t3280 = or i64 %t3279, 7
  ret i64 %t3280
}

define fastcc i64 @"emit.internal:code:rd-hex-digit"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3284 = icmp eq i64 %argc, 1
  br i1 %t3284, label %argok1172, label %arityerr1171
arityerr1171:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.201)
  unreachable
argok1172:
  %t3285 = call i64 @rt_char_to_integer(i64 %a0)
  %t3286 = or i64 376, %t3285
  %t3287 = and i64 %t3286, 7
  %t3288 = icmp eq i64 %t3287, 0
  br i1 %t3288, label %fixfast1173, label %fixslow1174
fixfast1173:
  %t3289 = icmp slt i64 376, %t3285
  %t3290 = select i1 %t3289, i64 257, i64 1
  br label %fixmerge1175
fixslow1174:
  %t3291 = call i64 @rt_lt(i64 376, i64 %t3285)
  br label %fixmerge1175
fixmerge1175:
  %t3292 = phi i64 [ %t3290, %fixfast1173 ], [ %t3291, %fixslow1174 ]
  %t3293 = icmp ne i64 %t3292, 1
  br i1 %t3293, label %then1176, label %else1177
then1176:
  %t3294 = or i64 %t3285, 464
  %t3295 = and i64 %t3294, 7
  %t3296 = icmp eq i64 %t3295, 0
  br i1 %t3296, label %fixfast1179, label %fixslow1180
fixfast1179:
  %t3297 = icmp slt i64 %t3285, 464
  %t3298 = select i1 %t3297, i64 257, i64 1
  br label %fixmerge1181
fixslow1180:
  %t3299 = call i64 @rt_lt(i64 %t3285, i64 464)
  br label %fixmerge1181
fixmerge1181:
  %t3300 = phi i64 [ %t3298, %fixfast1179 ], [ %t3299, %fixslow1180 ]
  br label %merge1178
else1177:
  br label %merge1178
merge1178:
  %t3301 = phi i64 [ %t3300, %fixmerge1181 ], [ 1, %else1177 ]
  %t3302 = icmp ne i64 %t3301, 1
  br i1 %t3302, label %then1182, label %else1183
then1182:
  %t3303 = or i64 %t3285, 384
  %t3304 = and i64 %t3303, 7
  %t3305 = icmp eq i64 %t3304, 0
  br i1 %t3305, label %fixfast1184, label %fixslow1185
fixfast1184:
  %t3306 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3285, i64 384)
  %t3307 = extractvalue {i64, i1} %t3306, 0
  %t3308 = extractvalue {i64, i1} %t3306, 1
  br i1 %t3308, label %fixslow1185, label %fixmerge1186
fixslow1185:
  %t3309 = call i64 @rt_sub(i64 %t3285, i64 384)
  br label %fixmerge1186
fixmerge1186:
  %t3310 = phi i64 [ %t3307, %fixfast1184 ], [ %t3309, %fixslow1185 ]
  ret i64 %t3310
else1183:
  %t3311 = or i64 768, %t3285
  %t3312 = and i64 %t3311, 7
  %t3313 = icmp eq i64 %t3312, 0
  br i1 %t3313, label %fixfast1187, label %fixslow1188
fixfast1187:
  %t3314 = icmp slt i64 768, %t3285
  %t3315 = select i1 %t3314, i64 257, i64 1
  br label %fixmerge1189
fixslow1188:
  %t3316 = call i64 @rt_lt(i64 768, i64 %t3285)
  br label %fixmerge1189
fixmerge1189:
  %t3317 = phi i64 [ %t3315, %fixfast1187 ], [ %t3316, %fixslow1188 ]
  %t3318 = icmp ne i64 %t3317, 1
  br i1 %t3318, label %then1190, label %else1191
then1190:
  %t3319 = or i64 %t3285, 824
  %t3320 = and i64 %t3319, 7
  %t3321 = icmp eq i64 %t3320, 0
  br i1 %t3321, label %fixfast1193, label %fixslow1194
fixfast1193:
  %t3322 = icmp slt i64 %t3285, 824
  %t3323 = select i1 %t3322, i64 257, i64 1
  br label %fixmerge1195
fixslow1194:
  %t3324 = call i64 @rt_lt(i64 %t3285, i64 824)
  br label %fixmerge1195
fixmerge1195:
  %t3325 = phi i64 [ %t3323, %fixfast1193 ], [ %t3324, %fixslow1194 ]
  br label %merge1192
else1191:
  br label %merge1192
merge1192:
  %t3326 = phi i64 [ %t3325, %fixmerge1195 ], [ 1, %else1191 ]
  %t3327 = icmp ne i64 %t3326, 1
  br i1 %t3327, label %then1196, label %else1197
then1196:
  %t3328 = or i64 %t3285, 696
  %t3329 = and i64 %t3328, 7
  %t3330 = icmp eq i64 %t3329, 0
  br i1 %t3330, label %fixfast1198, label %fixslow1199
fixfast1198:
  %t3331 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3285, i64 696)
  %t3332 = extractvalue {i64, i1} %t3331, 0
  %t3333 = extractvalue {i64, i1} %t3331, 1
  br i1 %t3333, label %fixslow1199, label %fixmerge1200
fixslow1199:
  %t3334 = call i64 @rt_sub(i64 %t3285, i64 696)
  br label %fixmerge1200
fixmerge1200:
  %t3335 = phi i64 [ %t3332, %fixfast1198 ], [ %t3334, %fixslow1199 ]
  ret i64 %t3335
else1197:
  %t3336 = or i64 512, %t3285
  %t3337 = and i64 %t3336, 7
  %t3338 = icmp eq i64 %t3337, 0
  br i1 %t3338, label %fixfast1201, label %fixslow1202
fixfast1201:
  %t3339 = icmp slt i64 512, %t3285
  %t3340 = select i1 %t3339, i64 257, i64 1
  br label %fixmerge1203
fixslow1202:
  %t3341 = call i64 @rt_lt(i64 512, i64 %t3285)
  br label %fixmerge1203
fixmerge1203:
  %t3342 = phi i64 [ %t3340, %fixfast1201 ], [ %t3341, %fixslow1202 ]
  %t3343 = icmp ne i64 %t3342, 1
  br i1 %t3343, label %then1204, label %else1205
then1204:
  %t3344 = or i64 %t3285, 568
  %t3345 = and i64 %t3344, 7
  %t3346 = icmp eq i64 %t3345, 0
  br i1 %t3346, label %fixfast1207, label %fixslow1208
fixfast1207:
  %t3347 = icmp slt i64 %t3285, 568
  %t3348 = select i1 %t3347, i64 257, i64 1
  br label %fixmerge1209
fixslow1208:
  %t3349 = call i64 @rt_lt(i64 %t3285, i64 568)
  br label %fixmerge1209
fixmerge1209:
  %t3350 = phi i64 [ %t3348, %fixfast1207 ], [ %t3349, %fixslow1208 ]
  br label %merge1206
else1205:
  br label %merge1206
merge1206:
  %t3351 = phi i64 [ %t3350, %fixmerge1209 ], [ 1, %else1205 ]
  %t3352 = icmp ne i64 %t3351, 1
  br i1 %t3352, label %then1210, label %else1211
then1210:
  %t3353 = or i64 %t3285, 440
  %t3354 = and i64 %t3353, 7
  %t3355 = icmp eq i64 %t3354, 0
  br i1 %t3355, label %fixfast1212, label %fixslow1213
fixfast1212:
  %t3356 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3285, i64 440)
  %t3357 = extractvalue {i64, i1} %t3356, 0
  %t3358 = extractvalue {i64, i1} %t3356, 1
  br i1 %t3358, label %fixslow1213, label %fixmerge1214
fixslow1213:
  %t3359 = call i64 @rt_sub(i64 %t3285, i64 440)
  br label %fixmerge1214
fixmerge1214:
  %t3360 = phi i64 [ %t3357, %fixfast1212 ], [ %t3359, %fixslow1213 ]
  ret i64 %t3360
else1211:
  ret i64 0
}

define fastcc i64 @"emit.internal:code:rd-hex-digit?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3364 = icmp eq i64 %argc, 1
  br i1 %t3364, label %argok1216, label %arityerr1215
arityerr1215:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.203)
  unreachable
argok1216:
  %t3365 = call i64 @rt_char_to_integer(i64 %a0)
  %t3366 = or i64 376, %t3365
  %t3367 = and i64 %t3366, 7
  %t3368 = icmp eq i64 %t3367, 0
  br i1 %t3368, label %fixfast1217, label %fixslow1218
fixfast1217:
  %t3369 = icmp slt i64 376, %t3365
  %t3370 = select i1 %t3369, i64 257, i64 1
  br label %fixmerge1219
fixslow1218:
  %t3371 = call i64 @rt_lt(i64 376, i64 %t3365)
  br label %fixmerge1219
fixmerge1219:
  %t3372 = phi i64 [ %t3370, %fixfast1217 ], [ %t3371, %fixslow1218 ]
  %t3373 = icmp ne i64 %t3372, 1
  br i1 %t3373, label %then1220, label %else1221
then1220:
  %t3374 = or i64 %t3365, 464
  %t3375 = and i64 %t3374, 7
  %t3376 = icmp eq i64 %t3375, 0
  br i1 %t3376, label %fixfast1223, label %fixslow1224
fixfast1223:
  %t3377 = icmp slt i64 %t3365, 464
  %t3378 = select i1 %t3377, i64 257, i64 1
  br label %fixmerge1225
fixslow1224:
  %t3379 = call i64 @rt_lt(i64 %t3365, i64 464)
  br label %fixmerge1225
fixmerge1225:
  %t3380 = phi i64 [ %t3378, %fixfast1223 ], [ %t3379, %fixslow1224 ]
  br label %merge1222
else1221:
  br label %merge1222
merge1222:
  %t3381 = phi i64 [ %t3380, %fixmerge1225 ], [ 1, %else1221 ]
  %t3382 = icmp ne i64 %t3381, 1
  br i1 %t3382, label %then1226, label %else1227
then1226:
  ret i64 257
else1227:
  %t3383 = or i64 768, %t3365
  %t3384 = and i64 %t3383, 7
  %t3385 = icmp eq i64 %t3384, 0
  br i1 %t3385, label %fixfast1228, label %fixslow1229
fixfast1228:
  %t3386 = icmp slt i64 768, %t3365
  %t3387 = select i1 %t3386, i64 257, i64 1
  br label %fixmerge1230
fixslow1229:
  %t3388 = call i64 @rt_lt(i64 768, i64 %t3365)
  br label %fixmerge1230
fixmerge1230:
  %t3389 = phi i64 [ %t3387, %fixfast1228 ], [ %t3388, %fixslow1229 ]
  %t3390 = icmp ne i64 %t3389, 1
  br i1 %t3390, label %then1231, label %else1232
then1231:
  %t3391 = or i64 %t3365, 824
  %t3392 = and i64 %t3391, 7
  %t3393 = icmp eq i64 %t3392, 0
  br i1 %t3393, label %fixfast1234, label %fixslow1235
fixfast1234:
  %t3394 = icmp slt i64 %t3365, 824
  %t3395 = select i1 %t3394, i64 257, i64 1
  br label %fixmerge1236
fixslow1235:
  %t3396 = call i64 @rt_lt(i64 %t3365, i64 824)
  br label %fixmerge1236
fixmerge1236:
  %t3397 = phi i64 [ %t3395, %fixfast1234 ], [ %t3396, %fixslow1235 ]
  br label %merge1233
else1232:
  br label %merge1233
merge1233:
  %t3398 = phi i64 [ %t3397, %fixmerge1236 ], [ 1, %else1232 ]
  %t3399 = icmp ne i64 %t3398, 1
  br i1 %t3399, label %then1237, label %else1238
then1237:
  ret i64 257
else1238:
  %t3400 = or i64 512, %t3365
  %t3401 = and i64 %t3400, 7
  %t3402 = icmp eq i64 %t3401, 0
  br i1 %t3402, label %fixfast1239, label %fixslow1240
fixfast1239:
  %t3403 = icmp slt i64 512, %t3365
  %t3404 = select i1 %t3403, i64 257, i64 1
  br label %fixmerge1241
fixslow1240:
  %t3405 = call i64 @rt_lt(i64 512, i64 %t3365)
  br label %fixmerge1241
fixmerge1241:
  %t3406 = phi i64 [ %t3404, %fixfast1239 ], [ %t3405, %fixslow1240 ]
  %t3407 = icmp ne i64 %t3406, 1
  br i1 %t3407, label %then1242, label %else1243
then1242:
  %t3408 = or i64 %t3365, 568
  %t3409 = and i64 %t3408, 7
  %t3410 = icmp eq i64 %t3409, 0
  br i1 %t3410, label %fixfast1245, label %fixslow1246
fixfast1245:
  %t3411 = icmp slt i64 %t3365, 568
  %t3412 = select i1 %t3411, i64 257, i64 1
  br label %fixmerge1247
fixslow1246:
  %t3413 = call i64 @rt_lt(i64 %t3365, i64 568)
  br label %fixmerge1247
fixmerge1247:
  %t3414 = phi i64 [ %t3412, %fixfast1245 ], [ %t3413, %fixslow1246 ]
  br label %merge1244
else1243:
  br label %merge1244
merge1244:
  %t3415 = phi i64 [ %t3414, %fixmerge1247 ], [ 1, %else1243 ]
  %t3416 = icmp ne i64 %t3415, 1
  br i1 %t3416, label %then1248, label %else1249
then1248:
  ret i64 257
else1249:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-hex"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3420 = icmp eq i64 %argc, 4
  br i1 %t3420, label %argok1251, label %arityerr1250
arityerr1250:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.205)
  unreachable
argok1251:
  %t3421 = or i64 %a2, %a1
  %t3422 = and i64 %t3421, 7
  %t3423 = icmp eq i64 %t3422, 0
  br i1 %t3423, label %fixfast1252, label %fixslow1253
fixfast1252:
  %t3424 = icmp slt i64 %a2, %a1
  %t3425 = select i1 %t3424, i64 257, i64 1
  br label %fixmerge1254
fixslow1253:
  %t3426 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1254
fixmerge1254:
  %t3427 = phi i64 [ %t3425, %fixfast1252 ], [ %t3426, %fixslow1253 ]
  %t3428 = icmp ne i64 %t3427, 1
  br i1 %t3428, label %then1255, label %else1256
then1255:
  %t3429 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t3430 = call i64 @rt_char_to_integer(i64 %t3429)
  %t3431 = or i64 %t3430, 472
  %t3432 = and i64 %t3431, 7
  %t3433 = icmp eq i64 %t3432, 0
  br i1 %t3433, label %fixfast1257, label %fixslow1258
fixfast1257:
  %t3434 = icmp eq i64 %t3430, 472
  %t3435 = select i1 %t3434, i64 257, i64 1
  br label %fixmerge1259
fixslow1258:
  %t3436 = call i64 @rt_num_eq(i64 %t3430, i64 472)
  br label %fixmerge1259
fixmerge1259:
  %t3437 = phi i64 [ %t3435, %fixfast1257 ], [ %t3436, %fixslow1258 ]
  %t3438 = icmp ne i64 %t3437, 1
  br i1 %t3438, label %then1260, label %else1261
then1260:
  %t3439 = or i64 %a2, 8
  %t3440 = and i64 %t3439, 7
  %t3441 = icmp eq i64 %t3440, 0
  br i1 %t3441, label %fixfast1262, label %fixslow1263
fixfast1262:
  %t3442 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3443 = extractvalue {i64, i1} %t3442, 0
  %t3444 = extractvalue {i64, i1} %t3442, 1
  br i1 %t3444, label %fixslow1263, label %fixmerge1264
fixslow1263:
  %t3445 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1264
fixmerge1264:
  %t3446 = phi i64 [ %t3443, %fixfast1262 ], [ %t3445, %fixslow1263 ]
  %t3447 = call i64 @rt_cons(i64 %a3, i64 %t3446)
  ret i64 %t3447
else1261:
  %t3448 = or i64 %a2, 8
  %t3449 = and i64 %t3448, 7
  %t3450 = icmp eq i64 %t3449, 0
  br i1 %t3450, label %fixfast1265, label %fixslow1266
fixfast1265:
  %t3451 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3452 = extractvalue {i64, i1} %t3451, 0
  %t3453 = extractvalue {i64, i1} %t3451, 1
  br i1 %t3453, label %fixslow1266, label %fixmerge1267
fixslow1266:
  %t3454 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1267
fixmerge1267:
  %t3455 = phi i64 [ %t3452, %fixfast1265 ], [ %t3454, %fixslow1266 ]
  %t3456 = or i64 %a3, 128
  %t3457 = and i64 %t3456, 7
  %t3458 = icmp eq i64 %t3457, 0
  br i1 %t3458, label %fixfast1268, label %fixslow1269
fixfast1268:
  %t3459 = ashr i64 %a3, 3
  %t3460 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t3459, i64 128)
  %t3461 = extractvalue {i64, i1} %t3460, 0
  %t3462 = extractvalue {i64, i1} %t3460, 1
  br i1 %t3462, label %fixslow1269, label %fixmerge1270
fixslow1269:
  %t3463 = call i64 @rt_mul(i64 %a3, i64 128)
  br label %fixmerge1270
fixmerge1270:
  %t3464 = phi i64 [ %t3461, %fixfast1268 ], [ %t3463, %fixslow1269 ]
  %t3465 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t3466 = load i64, ptr @"emit.internal:rd-hex-digit"
  call void @rt_check_callable(i64 %t3466)
  %t3467 = and i64 %t3466, -8
  %t3468 = inttoptr i64 %t3467 to ptr
  %t3469 = load i64, ptr %t3468
  %t3470 = inttoptr i64 %t3469 to ptr
  %t3471 = call fastcc i64%t3470(i64 %t3466, i64 1, i64 %t3465, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3472 = or i64 %t3464, %t3471
  %t3473 = and i64 %t3472, 7
  %t3474 = icmp eq i64 %t3473, 0
  br i1 %t3474, label %fixfast1271, label %fixslow1272
fixfast1271:
  %t3475 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3464, i64 %t3471)
  %t3476 = extractvalue {i64, i1} %t3475, 0
  %t3477 = extractvalue {i64, i1} %t3475, 1
  br i1 %t3477, label %fixslow1272, label %fixmerge1273
fixslow1272:
  %t3478 = call i64 @rt_add(i64 %t3464, i64 %t3471)
  br label %fixmerge1273
fixmerge1273:
  %t3479 = phi i64 [ %t3476, %fixfast1271 ], [ %t3478, %fixslow1272 ]
  %t3480 = load i64, ptr @"emit.internal:rd-hex"
  call void @rt_check_callable(i64 %t3480)
  %t3481 = and i64 %t3480, -8
  %t3482 = inttoptr i64 %t3481 to ptr
  %t3483 = load i64, ptr %t3482
  %t3484 = inttoptr i64 %t3483 to ptr
  %t3485 = musttail call fastcc i64 %t3484(i64 %t3480, i64 4, i64 %a0, i64 %a1, i64 %t3455, i64 %t3479, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3485
else1256:
  %t3486 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t3486)
  %t3487 = and i64 %t3486, -8
  %t3488 = inttoptr i64 %t3487 to ptr
  %t3489 = load i64, ptr %t3488
  %t3490 = inttoptr i64 %t3489 to ptr
  %t3491 = call fastcc i64%t3490(i64 %t3486, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3492 = icmp ne i64 %t3491, 1
  br i1 %t3492, label %then1274, label %else1275
then1274:
  %t3493 = call i64 @rt_string_length(i64 %t3491)
  %t3494 = load i64, ptr @"emit.internal:rd-hex"
  call void @rt_check_callable(i64 %t3494)
  %t3495 = and i64 %t3494, -8
  %t3496 = inttoptr i64 %t3495 to ptr
  %t3497 = load i64, ptr %t3496
  %t3498 = inttoptr i64 %t3497 to ptr
  %t3499 = musttail call fastcc i64 %t3498(i64 %t3494, i64 4, i64 %t3491, i64 %t3493, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3499
else1275:
  %t3500 = call i64 @rt_cons(i64 %a3, i64 %a2)
  ret i64 %t3500
}

define fastcc i64 @"emit.internal:code:rd-str-esc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3504 = icmp eq i64 %argc, 1
  br i1 %t3504, label %argok1277, label %arityerr1276
arityerr1276:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.207)
  unreachable
argok1277:
  %t3505 = call i64 @rt_char_to_integer(i64 %a0)
  %t3506 = or i64 %t3505, 776
  %t3507 = and i64 %t3506, 7
  %t3508 = icmp eq i64 %t3507, 0
  br i1 %t3508, label %fixfast1278, label %fixslow1279
fixfast1278:
  %t3509 = icmp eq i64 %t3505, 776
  %t3510 = select i1 %t3509, i64 257, i64 1
  br label %fixmerge1280
fixslow1279:
  %t3511 = call i64 @rt_num_eq(i64 %t3505, i64 776)
  br label %fixmerge1280
fixmerge1280:
  %t3512 = phi i64 [ %t3510, %fixfast1278 ], [ %t3511, %fixslow1279 ]
  %t3513 = icmp ne i64 %t3512, 1
  br i1 %t3513, label %then1281, label %else1282
then1281:
  %t3514 = call i64 @rt_integer_to_char(i64 56)
  ret i64 %t3514
else1282:
  %t3515 = or i64 %t3505, 784
  %t3516 = and i64 %t3515, 7
  %t3517 = icmp eq i64 %t3516, 0
  br i1 %t3517, label %fixfast1283, label %fixslow1284
fixfast1283:
  %t3518 = icmp eq i64 %t3505, 784
  %t3519 = select i1 %t3518, i64 257, i64 1
  br label %fixmerge1285
fixslow1284:
  %t3520 = call i64 @rt_num_eq(i64 %t3505, i64 784)
  br label %fixmerge1285
fixmerge1285:
  %t3521 = phi i64 [ %t3519, %fixfast1283 ], [ %t3520, %fixslow1284 ]
  %t3522 = icmp ne i64 %t3521, 1
  br i1 %t3522, label %then1286, label %else1287
then1286:
  %t3523 = call i64 @rt_integer_to_char(i64 64)
  ret i64 %t3523
else1287:
  %t3524 = or i64 %t3505, 880
  %t3525 = and i64 %t3524, 7
  %t3526 = icmp eq i64 %t3525, 0
  br i1 %t3526, label %fixfast1288, label %fixslow1289
fixfast1288:
  %t3527 = icmp eq i64 %t3505, 880
  %t3528 = select i1 %t3527, i64 257, i64 1
  br label %fixmerge1290
fixslow1289:
  %t3529 = call i64 @rt_num_eq(i64 %t3505, i64 880)
  br label %fixmerge1290
fixmerge1290:
  %t3530 = phi i64 [ %t3528, %fixfast1288 ], [ %t3529, %fixslow1289 ]
  %t3531 = icmp ne i64 %t3530, 1
  br i1 %t3531, label %then1291, label %else1292
then1291:
  %t3532 = call i64 @rt_integer_to_char(i64 80)
  ret i64 %t3532
else1292:
  %t3533 = or i64 %t3505, 928
  %t3534 = and i64 %t3533, 7
  %t3535 = icmp eq i64 %t3534, 0
  br i1 %t3535, label %fixfast1293, label %fixslow1294
fixfast1293:
  %t3536 = icmp eq i64 %t3505, 928
  %t3537 = select i1 %t3536, i64 257, i64 1
  br label %fixmerge1295
fixslow1294:
  %t3538 = call i64 @rt_num_eq(i64 %t3505, i64 928)
  br label %fixmerge1295
fixmerge1295:
  %t3539 = phi i64 [ %t3537, %fixfast1293 ], [ %t3538, %fixslow1294 ]
  %t3540 = icmp ne i64 %t3539, 1
  br i1 %t3540, label %then1296, label %else1297
then1296:
  %t3541 = call i64 @rt_integer_to_char(i64 72)
  ret i64 %t3541
else1297:
  %t3542 = or i64 %t3505, 912
  %t3543 = and i64 %t3542, 7
  %t3544 = icmp eq i64 %t3543, 0
  br i1 %t3544, label %fixfast1298, label %fixslow1299
fixfast1298:
  %t3545 = icmp eq i64 %t3505, 912
  %t3546 = select i1 %t3545, i64 257, i64 1
  br label %fixmerge1300
fixslow1299:
  %t3547 = call i64 @rt_num_eq(i64 %t3505, i64 912)
  br label %fixmerge1300
fixmerge1300:
  %t3548 = phi i64 [ %t3546, %fixfast1298 ], [ %t3547, %fixslow1299 ]
  %t3549 = icmp ne i64 %t3548, 1
  br i1 %t3549, label %then1301, label %else1302
then1301:
  %t3550 = call i64 @rt_integer_to_char(i64 104)
  ret i64 %t3550
else1302:
  ret i64 %a0
}

define fastcc i64 @"emit.internal:code:rd-intraline"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3554 = icmp eq i64 %argc, 3
  br i1 %t3554, label %argok1304, label %arityerr1303
arityerr1303:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.209)
  unreachable
argok1304:
  %t3555 = or i64 %a2, %a1
  %t3556 = and i64 %t3555, 7
  %t3557 = icmp eq i64 %t3556, 0
  br i1 %t3557, label %fixfast1305, label %fixslow1306
fixfast1305:
  %t3558 = icmp slt i64 %a2, %a1
  %t3559 = select i1 %t3558, i64 257, i64 1
  br label %fixmerge1307
fixslow1306:
  %t3560 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1307
fixmerge1307:
  %t3561 = phi i64 [ %t3559, %fixfast1305 ], [ %t3560, %fixslow1306 ]
  %t3562 = icmp ne i64 %t3561, 1
  br i1 %t3562, label %then1308, label %else1309
then1308:
  %t3563 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t3564 = call i64 @rt_char_to_integer(i64 %t3563)
  %t3565 = or i64 %t3564, 256
  %t3566 = and i64 %t3565, 7
  %t3567 = icmp eq i64 %t3566, 0
  br i1 %t3567, label %fixfast1310, label %fixslow1311
fixfast1310:
  %t3568 = icmp eq i64 %t3564, 256
  %t3569 = select i1 %t3568, i64 257, i64 1
  br label %fixmerge1312
fixslow1311:
  %t3570 = call i64 @rt_num_eq(i64 %t3564, i64 256)
  br label %fixmerge1312
fixmerge1312:
  %t3571 = phi i64 [ %t3569, %fixfast1310 ], [ %t3570, %fixslow1311 ]
  %t3572 = icmp ne i64 %t3571, 1
  br i1 %t3572, label %then1313, label %else1314
then1313:
  br label %merge1315
else1314:
  %t3573 = or i64 %t3564, 72
  %t3574 = and i64 %t3573, 7
  %t3575 = icmp eq i64 %t3574, 0
  br i1 %t3575, label %fixfast1316, label %fixslow1317
fixfast1316:
  %t3576 = icmp eq i64 %t3564, 72
  %t3577 = select i1 %t3576, i64 257, i64 1
  br label %fixmerge1318
fixslow1317:
  %t3578 = call i64 @rt_num_eq(i64 %t3564, i64 72)
  br label %fixmerge1318
fixmerge1318:
  %t3579 = phi i64 [ %t3577, %fixfast1316 ], [ %t3578, %fixslow1317 ]
  br label %merge1315
merge1315:
  %t3580 = phi i64 [ 257, %then1313 ], [ %t3579, %fixmerge1318 ]
  %t3581 = icmp ne i64 %t3580, 1
  br i1 %t3581, label %then1319, label %else1320
then1319:
  %t3582 = or i64 %a2, 8
  %t3583 = and i64 %t3582, 7
  %t3584 = icmp eq i64 %t3583, 0
  br i1 %t3584, label %fixfast1321, label %fixslow1322
fixfast1321:
  %t3585 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3586 = extractvalue {i64, i1} %t3585, 0
  %t3587 = extractvalue {i64, i1} %t3585, 1
  br i1 %t3587, label %fixslow1322, label %fixmerge1323
fixslow1322:
  %t3588 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1323
fixmerge1323:
  %t3589 = phi i64 [ %t3586, %fixfast1321 ], [ %t3588, %fixslow1322 ]
  %t3590 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3590)
  %t3591 = and i64 %t3590, -8
  %t3592 = inttoptr i64 %t3591 to ptr
  %t3593 = load i64, ptr %t3592
  %t3594 = inttoptr i64 %t3593 to ptr
  %t3595 = musttail call fastcc i64 %t3594(i64 %t3590, i64 3, i64 %a0, i64 %a1, i64 %t3589, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3595
else1320:
  ret i64 %a2
else1309:
  %t3596 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t3596)
  %t3597 = and i64 %t3596, -8
  %t3598 = inttoptr i64 %t3597 to ptr
  %t3599 = load i64, ptr %t3598
  %t3600 = inttoptr i64 %t3599 to ptr
  %t3601 = call fastcc i64%t3600(i64 %t3596, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3602 = icmp ne i64 %t3601, 1
  br i1 %t3602, label %then1324, label %else1325
then1324:
  %t3603 = call i64 @rt_string_length(i64 %t3601)
  %t3604 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3604)
  %t3605 = and i64 %t3604, -8
  %t3606 = inttoptr i64 %t3605 to ptr
  %t3607 = load i64, ptr %t3606
  %t3608 = inttoptr i64 %t3607 to ptr
  %t3609 = musttail call fastcc i64 %t3608(i64 %t3604, i64 3, i64 %t3601, i64 %t3603, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3609
else1325:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-line-continuation"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3613 = icmp eq i64 %argc, 3
  br i1 %t3613, label %argok1327, label %arityerr1326
arityerr1326:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.211)
  unreachable
argok1327:
  %t3614 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3614)
  %t3615 = and i64 %t3614, -8
  %t3616 = inttoptr i64 %t3615 to ptr
  %t3617 = load i64, ptr %t3616
  %t3618 = inttoptr i64 %t3617 to ptr
  %t3619 = call fastcc i64%t3618(i64 %t3614, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3620 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t3620)
  %t3621 = and i64 %t3620, -8
  %t3622 = inttoptr i64 %t3621 to ptr
  %t3623 = load i64, ptr %t3622
  %t3624 = inttoptr i64 %t3623 to ptr
  %t3625 = call fastcc i64%t3624(i64 %t3620, i64 3, i64 %a0, i64 %a1, i64 %t3619, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3626 = icmp ne i64 %t3625, 1
  br i1 %t3626, label %then1328, label %else1329
then1328:
  %t3627 = call i64 @rt_string_ref(i64 %t3625, i64 %t3619)
  %t3628 = call i64 @rt_char_to_integer(i64 %t3627)
  %t3629 = call i64 @rt_string_length(i64 %t3625)
  %t3630 = or i64 %t3628, 80
  %t3631 = and i64 %t3630, 7
  %t3632 = icmp eq i64 %t3631, 0
  br i1 %t3632, label %fixfast1330, label %fixslow1331
fixfast1330:
  %t3633 = icmp eq i64 %t3628, 80
  %t3634 = select i1 %t3633, i64 257, i64 1
  br label %fixmerge1332
fixslow1331:
  %t3635 = call i64 @rt_num_eq(i64 %t3628, i64 80)
  br label %fixmerge1332
fixmerge1332:
  %t3636 = phi i64 [ %t3634, %fixfast1330 ], [ %t3635, %fixslow1331 ]
  %t3637 = icmp ne i64 %t3636, 1
  br i1 %t3637, label %then1333, label %else1334
then1333:
  %t3638 = or i64 %t3619, 8
  %t3639 = and i64 %t3638, 7
  %t3640 = icmp eq i64 %t3639, 0
  br i1 %t3640, label %fixfast1335, label %fixslow1336
fixfast1335:
  %t3641 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3619, i64 8)
  %t3642 = extractvalue {i64, i1} %t3641, 0
  %t3643 = extractvalue {i64, i1} %t3641, 1
  br i1 %t3643, label %fixslow1336, label %fixmerge1337
fixslow1336:
  %t3644 = call i64 @rt_add(i64 %t3619, i64 8)
  br label %fixmerge1337
fixmerge1337:
  %t3645 = phi i64 [ %t3642, %fixfast1335 ], [ %t3644, %fixslow1336 ]
  %t3646 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3646)
  %t3647 = and i64 %t3646, -8
  %t3648 = inttoptr i64 %t3647 to ptr
  %t3649 = load i64, ptr %t3648
  %t3650 = inttoptr i64 %t3649 to ptr
  %t3651 = musttail call fastcc i64 %t3650(i64 %t3646, i64 3, i64 %t3625, i64 %t3629, i64 %t3645, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3651
else1334:
  %t3652 = or i64 %t3628, 104
  %t3653 = and i64 %t3652, 7
  %t3654 = icmp eq i64 %t3653, 0
  br i1 %t3654, label %fixfast1338, label %fixslow1339
fixfast1338:
  %t3655 = icmp eq i64 %t3628, 104
  %t3656 = select i1 %t3655, i64 257, i64 1
  br label %fixmerge1340
fixslow1339:
  %t3657 = call i64 @rt_num_eq(i64 %t3628, i64 104)
  br label %fixmerge1340
fixmerge1340:
  %t3658 = phi i64 [ %t3656, %fixfast1338 ], [ %t3657, %fixslow1339 ]
  %t3659 = icmp ne i64 %t3658, 1
  br i1 %t3659, label %then1341, label %else1342
then1341:
  %t3660 = or i64 %t3619, 8
  %t3661 = and i64 %t3660, 7
  %t3662 = icmp eq i64 %t3661, 0
  br i1 %t3662, label %fixfast1343, label %fixslow1344
fixfast1343:
  %t3663 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3619, i64 8)
  %t3664 = extractvalue {i64, i1} %t3663, 0
  %t3665 = extractvalue {i64, i1} %t3663, 1
  br i1 %t3665, label %fixslow1344, label %fixmerge1345
fixslow1344:
  %t3666 = call i64 @rt_add(i64 %t3619, i64 8)
  br label %fixmerge1345
fixmerge1345:
  %t3667 = phi i64 [ %t3664, %fixfast1343 ], [ %t3666, %fixslow1344 ]
  %t3668 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t3668)
  %t3669 = and i64 %t3668, -8
  %t3670 = inttoptr i64 %t3669 to ptr
  %t3671 = load i64, ptr %t3670
  %t3672 = inttoptr i64 %t3671 to ptr
  %t3673 = call fastcc i64%t3672(i64 %t3668, i64 3, i64 %t3625, i64 %t3629, i64 %t3667, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3674 = icmp ne i64 %t3673, 1
  br i1 %t3674, label %then1346, label %else1347
then1346:
  %t3675 = or i64 %t3619, 8
  %t3676 = and i64 %t3675, 7
  %t3677 = icmp eq i64 %t3676, 0
  br i1 %t3677, label %fixfast1349, label %fixslow1350
fixfast1349:
  %t3678 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3619, i64 8)
  %t3679 = extractvalue {i64, i1} %t3678, 0
  %t3680 = extractvalue {i64, i1} %t3678, 1
  br i1 %t3680, label %fixslow1350, label %fixmerge1351
fixslow1350:
  %t3681 = call i64 @rt_add(i64 %t3619, i64 8)
  br label %fixmerge1351
fixmerge1351:
  %t3682 = phi i64 [ %t3679, %fixfast1349 ], [ %t3681, %fixslow1350 ]
  %t3683 = call i64 @rt_string_ref(i64 %t3673, i64 %t3682)
  %t3684 = call i64 @rt_char_to_integer(i64 %t3683)
  %t3685 = or i64 %t3684, 80
  %t3686 = and i64 %t3685, 7
  %t3687 = icmp eq i64 %t3686, 0
  br i1 %t3687, label %fixfast1352, label %fixslow1353
fixfast1352:
  %t3688 = icmp eq i64 %t3684, 80
  %t3689 = select i1 %t3688, i64 257, i64 1
  br label %fixmerge1354
fixslow1353:
  %t3690 = call i64 @rt_num_eq(i64 %t3684, i64 80)
  br label %fixmerge1354
fixmerge1354:
  %t3691 = phi i64 [ %t3689, %fixfast1352 ], [ %t3690, %fixslow1353 ]
  br label %merge1348
else1347:
  br label %merge1348
merge1348:
  %t3692 = phi i64 [ %t3691, %fixmerge1354 ], [ 1, %else1347 ]
  %t3693 = icmp ne i64 %t3692, 1
  br i1 %t3693, label %then1355, label %else1356
then1355:
  %t3694 = call i64 @rt_string_length(i64 %t3673)
  %t3695 = or i64 %t3619, 16
  %t3696 = and i64 %t3695, 7
  %t3697 = icmp eq i64 %t3696, 0
  br i1 %t3697, label %fixfast1357, label %fixslow1358
fixfast1357:
  %t3698 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3619, i64 16)
  %t3699 = extractvalue {i64, i1} %t3698, 0
  %t3700 = extractvalue {i64, i1} %t3698, 1
  br i1 %t3700, label %fixslow1358, label %fixmerge1359
fixslow1358:
  %t3701 = call i64 @rt_add(i64 %t3619, i64 16)
  br label %fixmerge1359
fixmerge1359:
  %t3702 = phi i64 [ %t3699, %fixfast1357 ], [ %t3701, %fixslow1358 ]
  %t3703 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3703)
  %t3704 = and i64 %t3703, -8
  %t3705 = inttoptr i64 %t3704 to ptr
  %t3706 = load i64, ptr %t3705
  %t3707 = inttoptr i64 %t3706 to ptr
  %t3708 = musttail call fastcc i64 %t3707(i64 %t3703, i64 3, i64 %t3673, i64 %t3694, i64 %t3702, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3708
else1356:
  %t3709 = or i64 %t3619, 8
  %t3710 = and i64 %t3709, 7
  %t3711 = icmp eq i64 %t3710, 0
  br i1 %t3711, label %fixfast1360, label %fixslow1361
fixfast1360:
  %t3712 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3619, i64 8)
  %t3713 = extractvalue {i64, i1} %t3712, 0
  %t3714 = extractvalue {i64, i1} %t3712, 1
  br i1 %t3714, label %fixslow1361, label %fixmerge1362
fixslow1361:
  %t3715 = call i64 @rt_add(i64 %t3619, i64 8)
  br label %fixmerge1362
fixmerge1362:
  %t3716 = phi i64 [ %t3713, %fixfast1360 ], [ %t3715, %fixslow1361 ]
  %t3717 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3717)
  %t3718 = and i64 %t3717, -8
  %t3719 = inttoptr i64 %t3718 to ptr
  %t3720 = load i64, ptr %t3719
  %t3721 = inttoptr i64 %t3720 to ptr
  %t3722 = musttail call fastcc i64 %t3721(i64 %t3717, i64 3, i64 %t3625, i64 %t3629, i64 %t3716, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3722
else1342:
  ret i64 1
else1329:
  ret i64 1
}

define fastcc i64 @"emit.internal:code_1159"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3726 = icmp eq i64 %argc, 4
  br i1 %t3726, label %argok1364, label %arityerr1363
arityerr1363:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.213)
  unreachable
argok1364:
  %t3727 = or i64 %a2, %a1
  %t3728 = and i64 %t3727, 7
  %t3729 = icmp eq i64 %t3728, 0
  br i1 %t3729, label %fixfast1365, label %fixslow1366
fixfast1365:
  %t3730 = icmp slt i64 %a2, %a1
  %t3731 = select i1 %t3730, i64 257, i64 1
  br label %fixmerge1367
fixslow1366:
  %t3732 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1367
fixmerge1367:
  %t3733 = phi i64 [ %t3731, %fixfast1365 ], [ %t3732, %fixslow1366 ]
  %t3734 = icmp ne i64 %t3733, 1
  br i1 %t3734, label %then1368, label %else1369
then1368:
  %t3735 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t3736 = call i64 @rt_char_to_integer(i64 %t3735)
  %t3737 = or i64 %t3736, 272
  %t3738 = and i64 %t3737, 7
  %t3739 = icmp eq i64 %t3738, 0
  br i1 %t3739, label %fixfast1370, label %fixslow1371
fixfast1370:
  %t3740 = icmp eq i64 %t3736, 272
  %t3741 = select i1 %t3740, i64 257, i64 1
  br label %fixmerge1372
fixslow1371:
  %t3742 = call i64 @rt_num_eq(i64 %t3736, i64 272)
  br label %fixmerge1372
fixmerge1372:
  %t3743 = phi i64 [ %t3741, %fixfast1370 ], [ %t3742, %fixslow1371 ]
  %t3744 = icmp ne i64 %t3743, 1
  br i1 %t3744, label %then1373, label %else1374
then1373:
  %t3745 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t3745)
  %t3746 = and i64 %t3745, -8
  %t3747 = inttoptr i64 %t3746 to ptr
  %t3748 = load i64, ptr %t3747
  %t3749 = inttoptr i64 %t3748 to ptr
  %t3750 = call fastcc i64%t3749(i64 %t3745, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3751 = call i64 @rt_list_to_string(i64 %t3750)
  %t3752 = or i64 %a2, 8
  %t3753 = and i64 %t3752, 7
  %t3754 = icmp eq i64 %t3753, 0
  br i1 %t3754, label %fixfast1375, label %fixslow1376
fixfast1375:
  %t3755 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3756 = extractvalue {i64, i1} %t3755, 0
  %t3757 = extractvalue {i64, i1} %t3755, 1
  br i1 %t3757, label %fixslow1376, label %fixmerge1377
fixslow1376:
  %t3758 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1377
fixmerge1377:
  %t3759 = phi i64 [ %t3756, %fixfast1375 ], [ %t3758, %fixslow1376 ]
  %t3760 = call i64 @rt_cons(i64 %t3751, i64 %t3759)
  ret i64 %t3760
else1374:
  %t3761 = or i64 %t3736, 736
  %t3762 = and i64 %t3761, 7
  %t3763 = icmp eq i64 %t3762, 0
  br i1 %t3763, label %fixfast1378, label %fixslow1379
fixfast1378:
  %t3764 = icmp eq i64 %t3736, 736
  %t3765 = select i1 %t3764, i64 257, i64 1
  br label %fixmerge1380
fixslow1379:
  %t3766 = call i64 @rt_num_eq(i64 %t3736, i64 736)
  br label %fixmerge1380
fixmerge1380:
  %t3767 = phi i64 [ %t3765, %fixfast1378 ], [ %t3766, %fixslow1379 ]
  %t3768 = icmp ne i64 %t3767, 1
  br i1 %t3768, label %then1381, label %else1382
then1381:
  %t3769 = or i64 %a2, 8
  %t3770 = and i64 %t3769, 7
  %t3771 = icmp eq i64 %t3770, 0
  br i1 %t3771, label %fixfast1383, label %fixslow1384
fixfast1383:
  %t3772 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3773 = extractvalue {i64, i1} %t3772, 0
  %t3774 = extractvalue {i64, i1} %t3772, 1
  br i1 %t3774, label %fixslow1384, label %fixmerge1385
fixslow1384:
  %t3775 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1385
fixmerge1385:
  %t3776 = phi i64 [ %t3773, %fixfast1383 ], [ %t3775, %fixslow1384 ]
  %t3777 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t3777)
  %t3778 = and i64 %t3777, -8
  %t3779 = inttoptr i64 %t3778 to ptr
  %t3780 = load i64, ptr %t3779
  %t3781 = inttoptr i64 %t3780 to ptr
  %t3782 = call fastcc i64%t3781(i64 %t3777, i64 3, i64 %a0, i64 %a1, i64 %t3776, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3783 = call i64 @rt_not(i64 %t3782)
  %t3784 = icmp ne i64 %t3783, 1
  br i1 %t3784, label %then1386, label %else1387
then1386:
  %t3785 = load i64, ptr @.sym.slot.215
  %t3786 = icmp eq i64 %t3785, 0
  br i1 %t3786, label %intern1388, label %interned1389
intern1388:
  %t3787 = call i64 @rt_intern(ptr @.str.sym.214)
  store i64 %t3787, ptr @.sym.slot.215
  br label %interned1389
interned1389:
  %t3788 = phi i64 [ %t3785, %then1386 ], [ %t3787, %intern1388 ]
  %t3789 = and i64 %self, -8
  %t3790 = inttoptr i64 %t3789 to ptr
  %t3791 = getelementptr i64, ptr %t3790, i64 1
  %t3792 = load i64, ptr %t3791
  %t3793 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3793)
  %t3794 = and i64 %t3793, -8
  %t3795 = inttoptr i64 %t3794 to ptr
  %t3796 = load i64, ptr %t3795
  %t3797 = inttoptr i64 %t3796 to ptr
  %t3798 = musttail call fastcc i64 %t3797(i64 %t3793, i64 2, i64 %t3788, i64 %t3792, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3798
else1387:
  %t3799 = call i64 @rt_string_length(i64 %t3782)
  %t3800 = or i64 %a2, 8
  %t3801 = and i64 %t3800, 7
  %t3802 = icmp eq i64 %t3801, 0
  br i1 %t3802, label %fixfast1390, label %fixslow1391
fixfast1390:
  %t3803 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3804 = extractvalue {i64, i1} %t3803, 0
  %t3805 = extractvalue {i64, i1} %t3803, 1
  br i1 %t3805, label %fixslow1391, label %fixmerge1392
fixslow1391:
  %t3806 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1392
fixmerge1392:
  %t3807 = phi i64 [ %t3804, %fixfast1390 ], [ %t3806, %fixslow1391 ]
  %t3808 = call i64 @rt_string_ref(i64 %t3782, i64 %t3807)
  %t3809 = or i64 %a2, 8
  %t3810 = and i64 %t3809, 7
  %t3811 = icmp eq i64 %t3810, 0
  br i1 %t3811, label %fixfast1393, label %fixslow1394
fixfast1393:
  %t3812 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3813 = extractvalue {i64, i1} %t3812, 0
  %t3814 = extractvalue {i64, i1} %t3812, 1
  br i1 %t3814, label %fixslow1394, label %fixmerge1395
fixslow1394:
  %t3815 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1395
fixmerge1395:
  %t3816 = phi i64 [ %t3813, %fixfast1393 ], [ %t3815, %fixslow1394 ]
  %t3817 = load i64, ptr @"emit.internal:rd-line-continuation"
  call void @rt_check_callable(i64 %t3817)
  %t3818 = and i64 %t3817, -8
  %t3819 = inttoptr i64 %t3818 to ptr
  %t3820 = load i64, ptr %t3819
  %t3821 = inttoptr i64 %t3820 to ptr
  %t3822 = call fastcc i64%t3821(i64 %t3817, i64 3, i64 %t3782, i64 %t3799, i64 %t3816, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3823 = icmp ne i64 %t3822, 1
  br i1 %t3823, label %then1396, label %else1397
then1396:
  %t3824 = musttail call fastcc i64 @"emit.internal:code_1159"(i64 %self, i64 4, i64 %t3782, i64 %t3799, i64 %t3822, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3824
else1397:
  %t3825 = call i64 @rt_char_to_integer(i64 %t3808)
  %t3826 = or i64 %t3825, 960
  %t3827 = and i64 %t3826, 7
  %t3828 = icmp eq i64 %t3827, 0
  br i1 %t3828, label %fixfast1398, label %fixslow1399
fixfast1398:
  %t3829 = icmp eq i64 %t3825, 960
  %t3830 = select i1 %t3829, i64 257, i64 1
  br label %fixmerge1400
fixslow1399:
  %t3831 = call i64 @rt_num_eq(i64 %t3825, i64 960)
  br label %fixmerge1400
fixmerge1400:
  %t3832 = phi i64 [ %t3830, %fixfast1398 ], [ %t3831, %fixslow1399 ]
  %t3833 = icmp ne i64 %t3832, 1
  br i1 %t3833, label %then1401, label %else1402
then1401:
  %t3834 = or i64 %a2, 16
  %t3835 = and i64 %t3834, 7
  %t3836 = icmp eq i64 %t3835, 0
  br i1 %t3836, label %fixfast1403, label %fixslow1404
fixfast1403:
  %t3837 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t3838 = extractvalue {i64, i1} %t3837, 0
  %t3839 = extractvalue {i64, i1} %t3837, 1
  br i1 %t3839, label %fixslow1404, label %fixmerge1405
fixslow1404:
  %t3840 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge1405
fixmerge1405:
  %t3841 = phi i64 [ %t3838, %fixfast1403 ], [ %t3840, %fixslow1404 ]
  %t3842 = load i64, ptr @"emit.internal:rd-hex"
  call void @rt_check_callable(i64 %t3842)
  %t3843 = and i64 %t3842, -8
  %t3844 = inttoptr i64 %t3843 to ptr
  %t3845 = load i64, ptr %t3844
  %t3846 = inttoptr i64 %t3845 to ptr
  %t3847 = call fastcc i64%t3846(i64 %t3842, i64 4, i64 %t3782, i64 %t3799, i64 %t3841, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3848 = call i64 @rt_cdr(i64 %t3847)
  %t3849 = call i64 @rt_car(i64 %t3847)
  %t3850 = call i64 @rt_integer_to_char(i64 %t3849)
  %t3851 = call i64 @rt_cons(i64 %t3850, i64 %a3)
  %t3852 = musttail call fastcc i64 @"emit.internal:code_1159"(i64 %self, i64 4, i64 %t3782, i64 %t3799, i64 %t3848, i64 %t3851, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3852
else1402:
  %t3853 = or i64 %a2, 16
  %t3854 = and i64 %t3853, 7
  %t3855 = icmp eq i64 %t3854, 0
  br i1 %t3855, label %fixfast1406, label %fixslow1407
fixfast1406:
  %t3856 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t3857 = extractvalue {i64, i1} %t3856, 0
  %t3858 = extractvalue {i64, i1} %t3856, 1
  br i1 %t3858, label %fixslow1407, label %fixmerge1408
fixslow1407:
  %t3859 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge1408
fixmerge1408:
  %t3860 = phi i64 [ %t3857, %fixfast1406 ], [ %t3859, %fixslow1407 ]
  %t3861 = load i64, ptr @"emit.internal:rd-str-esc"
  call void @rt_check_callable(i64 %t3861)
  %t3862 = and i64 %t3861, -8
  %t3863 = inttoptr i64 %t3862 to ptr
  %t3864 = load i64, ptr %t3863
  %t3865 = inttoptr i64 %t3864 to ptr
  %t3866 = call fastcc i64%t3865(i64 %t3861, i64 1, i64 %t3808, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3867 = call i64 @rt_cons(i64 %t3866, i64 %a3)
  %t3868 = musttail call fastcc i64 @"emit.internal:code_1159"(i64 %self, i64 4, i64 %t3782, i64 %t3799, i64 %t3860, i64 %t3867, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3868
else1382:
  %t3869 = or i64 %a2, 8
  %t3870 = and i64 %t3869, 7
  %t3871 = icmp eq i64 %t3870, 0
  br i1 %t3871, label %fixfast1409, label %fixslow1410
fixfast1409:
  %t3872 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3873 = extractvalue {i64, i1} %t3872, 0
  %t3874 = extractvalue {i64, i1} %t3872, 1
  br i1 %t3874, label %fixslow1410, label %fixmerge1411
fixslow1410:
  %t3875 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1411
fixmerge1411:
  %t3876 = phi i64 [ %t3873, %fixfast1409 ], [ %t3875, %fixslow1410 ]
  %t3877 = call i64 @rt_cons(i64 %t3735, i64 %a3)
  %t3878 = musttail call fastcc i64 @"emit.internal:code_1159"(i64 %self, i64 4, i64 %a0, i64 %a1, i64 %t3876, i64 %t3877, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3878
else1369:
  %t3879 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t3879)
  %t3880 = and i64 %t3879, -8
  %t3881 = inttoptr i64 %t3880 to ptr
  %t3882 = load i64, ptr %t3881
  %t3883 = inttoptr i64 %t3882 to ptr
  %t3884 = call fastcc i64%t3883(i64 %t3879, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3885 = icmp ne i64 %t3884, 1
  br i1 %t3885, label %then1412, label %else1413
then1412:
  %t3886 = call i64 @rt_string_length(i64 %t3884)
  %t3887 = musttail call fastcc i64 @"emit.internal:code_1159"(i64 %self, i64 4, i64 %t3884, i64 %t3886, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3887
else1413:
  %t3888 = load i64, ptr @.sym.slot.215
  %t3889 = icmp eq i64 %t3888, 0
  br i1 %t3889, label %intern1414, label %interned1415
intern1414:
  %t3890 = call i64 @rt_intern(ptr @.str.sym.214)
  store i64 %t3890, ptr @.sym.slot.215
  br label %interned1415
interned1415:
  %t3891 = phi i64 [ %t3888, %else1413 ], [ %t3890, %intern1414 ]
  %t3892 = and i64 %self, -8
  %t3893 = inttoptr i64 %t3892 to ptr
  %t3894 = getelementptr i64, ptr %t3893, i64 1
  %t3895 = load i64, ptr %t3894
  %t3896 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3896)
  %t3897 = and i64 %t3896, -8
  %t3898 = inttoptr i64 %t3897 to ptr
  %t3899 = load i64, ptr %t3898
  %t3900 = inttoptr i64 %t3899 to ptr
  %t3901 = musttail call fastcc i64 %t3900(i64 %t3896, i64 2, i64 %t3891, i64 %t3895, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3901
}

define fastcc i64 @"emit.internal:code:rd-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3902 = icmp eq i64 %argc, 4
  br i1 %t3902, label %argok1417, label %arityerr1416
arityerr1416:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.217)
  unreachable
argok1417:
  %t3903 = call ptr @rt_alloc_words(i64 3)
  %t3904 = ptrtoint ptr %t3903 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1159" to i64), ptr %t3903
  %t3905 = or i64 %t3904, 4
  %t3906 = getelementptr i64, ptr %t3903, i64 1
  store i64 %a3, ptr %t3906
  %t3907 = getelementptr i64, ptr %t3903, i64 2
  store i64 %t3905, ptr %t3907
  %t3908 = musttail call fastcc i64 @"emit.internal:code_1159"(i64 %t3905, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3908
}

define fastcc i64 @"emit.internal:code_1168"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3912 = icmp eq i64 %argc, 1
  br i1 %t3912, label %argok1419, label %arityerr1418
arityerr1418:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.219)
  unreachable
argok1419:
  %t3913 = call i64 @rt_null_p(i64 %a0)
  %t3914 = icmp ne i64 %t3913, 1
  br i1 %t3914, label %then1420, label %else1421
then1420:
  ret i64 1
else1421:
  %t3915 = and i64 %self, -8
  %t3916 = inttoptr i64 %t3915 to ptr
  %t3917 = getelementptr i64, ptr %t3916, i64 1
  %t3918 = load i64, ptr %t3917
  %t3919 = call i64 @rt_car(i64 %a0)
  %t3920 = call i64 @rt_car(i64 %t3919)
  %t3921 = or i64 %t3918, %t3920
  %t3922 = and i64 %t3921, 7
  %t3923 = icmp eq i64 %t3922, 0
  br i1 %t3923, label %fixfast1422, label %fixslow1423
fixfast1422:
  %t3924 = icmp eq i64 %t3918, %t3920
  %t3925 = select i1 %t3924, i64 257, i64 1
  br label %fixmerge1424
fixslow1423:
  %t3926 = call i64 @rt_num_eq(i64 %t3918, i64 %t3920)
  br label %fixmerge1424
fixmerge1424:
  %t3927 = phi i64 [ %t3925, %fixfast1422 ], [ %t3926, %fixslow1423 ]
  %t3928 = icmp ne i64 %t3927, 1
  br i1 %t3928, label %then1425, label %else1426
then1425:
  %t3929 = call i64 @rt_car(i64 %a0)
  ret i64 %t3929
else1426:
  %t3930 = call i64 @rt_cdr(i64 %a0)
  %t3931 = musttail call fastcc i64 @"emit.internal:code_1168"(i64 %self, i64 1, i64 %t3930, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3931
}

define fastcc i64 @"emit.internal:code:rd-label-find"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3932 = icmp eq i64 %argc, 2
  br i1 %t3932, label %argok1428, label %arityerr1427
arityerr1427:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.221)
  unreachable
argok1428:
  %t3933 = call ptr @rt_alloc_words(i64 3)
  %t3934 = ptrtoint ptr %t3933 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1168" to i64), ptr %t3933
  %t3935 = or i64 %t3934, 4
  %t3936 = getelementptr i64, ptr %t3933, i64 1
  store i64 %a1, ptr %t3936
  %t3937 = getelementptr i64, ptr %t3933, i64 2
  store i64 %t3935, ptr %t3937
  %t3938 = call i64 @rt_vector_ref(i64 %a0, i64 8)
  %t3939 = musttail call fastcc i64 @"emit.internal:code_1168"(i64 %t3935, i64 1, i64 %t3938, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3939
}

define fastcc i64 @"emit.internal:code:rd-label-add!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3943 = icmp eq i64 %argc, 2
  br i1 %t3943, label %argok1430, label %arityerr1429
arityerr1429:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.223)
  unreachable
argok1430:
  %t3944 = load i64, ptr @.sym.slot.225
  %t3945 = icmp eq i64 %t3944, 0
  br i1 %t3945, label %intern1431, label %interned1432
intern1431:
  %t3946 = call i64 @rt_intern(ptr @.str.sym.224)
  store i64 %t3946, ptr @.sym.slot.225
  br label %interned1432
interned1432:
  %t3947 = phi i64 [ %t3944, %argok1430 ], [ %t3946, %intern1431 ]
  %t3948 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t3948)
  %t3949 = and i64 %t3948, -8
  %t3950 = inttoptr i64 %t3949 to ptr
  %t3951 = load i64, ptr %t3950
  %t3952 = inttoptr i64 %t3951 to ptr
  %t3953 = call fastcc i64%t3952(i64 %t3948, i64 2, i64 %t3947, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3954 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t3954)
  %t3955 = and i64 %t3954, -8
  %t3956 = inttoptr i64 %t3955 to ptr
  %t3957 = load i64, ptr %t3956
  %t3958 = inttoptr i64 %t3957 to ptr
  %t3959 = call fastcc i64%t3958(i64 %t3954, i64 1, i64 %t3953, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3960 = call i64 @rt_cons(i64 %a1, i64 %t3959)
  %t3961 = call i64 @rt_vector_ref(i64 %a0, i64 8)
  %t3962 = call i64 @rt_cons(i64 %t3960, i64 %t3961)
  %t3963 = call i64 @rt_vector_set(i64 %a0, i64 8, i64 %t3962)
  ret i64 %t3960
}

define fastcc i64 @"emit.internal:code:rd-placeholder"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3967 = icmp eq i64 %argc, 2
  br i1 %t3967, label %argok1434, label %arityerr1433
arityerr1433:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.227)
  unreachable
argok1434:
  %t3968 = call i64 @rt_vector_ref(i64 %a0, i64 16)
  %t3969 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t3969)
  %t3970 = and i64 %t3969, -8
  %t3971 = inttoptr i64 %t3970 to ptr
  %t3972 = load i64, ptr %t3971
  %t3973 = inttoptr i64 %t3972 to ptr
  %t3974 = call fastcc i64%t3973(i64 %t3969, i64 2, i64 %t3968, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3975 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t3975)
  %t3976 = and i64 %t3975, -8
  %t3977 = inttoptr i64 %t3976 to ptr
  %t3978 = load i64, ptr %t3977
  %t3979 = inttoptr i64 %t3978 to ptr
  %t3980 = musttail call fastcc i64 %t3979(i64 %t3975, i64 1, i64 %t3974, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3980
}

define fastcc i64 @"emit.internal:code:rd-placeholder?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3984 = icmp eq i64 %argc, 2
  br i1 %t3984, label %argok1436, label %arityerr1435
arityerr1435:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.229)
  unreachable
argok1436:
  %t3985 = call i64 @rt_vector_p(i64 %a1)
  %t3986 = icmp ne i64 %t3985, 1
  br i1 %t3986, label %then1437, label %else1438
then1437:
  %t3987 = call i64 @rt_vector_length(i64 %a1)
  %t3988 = or i64 %t3987, 16
  %t3989 = and i64 %t3988, 7
  %t3990 = icmp eq i64 %t3989, 0
  br i1 %t3990, label %fixfast1439, label %fixslow1440
fixfast1439:
  %t3991 = icmp eq i64 %t3987, 16
  %t3992 = select i1 %t3991, i64 257, i64 1
  br label %fixmerge1441
fixslow1440:
  %t3993 = call i64 @rt_num_eq(i64 %t3987, i64 16)
  br label %fixmerge1441
fixmerge1441:
  %t3994 = phi i64 [ %t3992, %fixfast1439 ], [ %t3993, %fixslow1440 ]
  %t3995 = icmp ne i64 %t3994, 1
  br i1 %t3995, label %then1442, label %else1443
then1442:
  %t3996 = call i64 @rt_vector_ref(i64 %a1, i64 0)
  %t3997 = call i64 @rt_vector_ref(i64 %a0, i64 16)
  %t3998 = call i64 @rt_eq_p(i64 %t3996, i64 %t3997)
  ret i64 %t3998
else1443:
  ret i64 1
else1438:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-placeholder-entry"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4002 = icmp eq i64 %argc, 1
  br i1 %t4002, label %argok1445, label %arityerr1444
arityerr1444:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.231)
  unreachable
argok1445:
  %t4003 = call i64 @rt_vector_ref(i64 %a0, i64 8)
  ret i64 %t4003
}

define fastcc i64 @"emit.internal:code:rd-seen?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4007 = icmp eq i64 %argc, 2
  br i1 %t4007, label %argok1447, label %arityerr1446
arityerr1446:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.233)
  unreachable
argok1447:
  %t4008 = call i64 @rt_null_p(i64 %a1)
  %t4009 = icmp ne i64 %t4008, 1
  br i1 %t4009, label %then1448, label %else1449
then1448:
  ret i64 1
else1449:
  %t4010 = call i64 @rt_car(i64 %a1)
  %t4011 = call i64 @rt_eq_p(i64 %a0, i64 %t4010)
  %t4012 = icmp ne i64 %t4011, 1
  br i1 %t4012, label %then1450, label %else1451
then1450:
  ret i64 257
else1451:
  %t4013 = call i64 @rt_cdr(i64 %a1)
  %t4014 = load i64, ptr @"emit.internal:rd-seen?"
  call void @rt_check_callable(i64 %t4014)
  %t4015 = and i64 %t4014, -8
  %t4016 = inttoptr i64 %t4015 to ptr
  %t4017 = load i64, ptr %t4016
  %t4018 = inttoptr i64 %t4017 to ptr
  %t4019 = musttail call fastcc i64 %t4018(i64 %t4014, i64 2, i64 %a0, i64 %t4013, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4019
}

define fastcc i64 @"emit.internal:code:rd-label-scan"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4023 = icmp eq i64 %argc, 3
  br i1 %t4023, label %argok1453, label %arityerr1452
arityerr1452:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.235)
  unreachable
argok1453:
  %t4024 = or i64 %a2, %a1
  %t4025 = and i64 %t4024, 7
  %t4026 = icmp eq i64 %t4025, 0
  br i1 %t4026, label %fixfast1454, label %fixslow1455
fixfast1454:
  %t4027 = icmp slt i64 %a2, %a1
  %t4028 = select i1 %t4027, i64 257, i64 1
  br label %fixmerge1456
fixslow1455:
  %t4029 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1456
fixmerge1456:
  %t4030 = phi i64 [ %t4028, %fixfast1454 ], [ %t4029, %fixslow1455 ]
  %t4031 = icmp ne i64 %t4030, 1
  br i1 %t4031, label %then1457, label %else1458
then1457:
  %t4032 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t4033 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t4033)
  %t4034 = and i64 %t4033, -8
  %t4035 = inttoptr i64 %t4034 to ptr
  %t4036 = load i64, ptr %t4035
  %t4037 = inttoptr i64 %t4036 to ptr
  %t4038 = call fastcc i64%t4037(i64 %t4033, i64 1, i64 %t4032, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4039 = icmp ne i64 %t4038, 1
  br i1 %t4039, label %then1459, label %else1460
then1459:
  %t4040 = or i64 %a2, 8
  %t4041 = and i64 %t4040, 7
  %t4042 = icmp eq i64 %t4041, 0
  br i1 %t4042, label %fixfast1461, label %fixslow1462
fixfast1461:
  %t4043 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4044 = extractvalue {i64, i1} %t4043, 0
  %t4045 = extractvalue {i64, i1} %t4043, 1
  br i1 %t4045, label %fixslow1462, label %fixmerge1463
fixslow1462:
  %t4046 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1463
fixmerge1463:
  %t4047 = phi i64 [ %t4044, %fixfast1461 ], [ %t4046, %fixslow1462 ]
  %t4048 = load i64, ptr @"emit.internal:rd-label-scan"
  call void @rt_check_callable(i64 %t4048)
  %t4049 = and i64 %t4048, -8
  %t4050 = inttoptr i64 %t4049 to ptr
  %t4051 = load i64, ptr %t4050
  %t4052 = inttoptr i64 %t4051 to ptr
  %t4053 = musttail call fastcc i64 %t4052(i64 %t4048, i64 3, i64 %a0, i64 %a1, i64 %t4047, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4053
else1460:
  ret i64 %a2
else1458:
  %t4054 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t4054)
  %t4055 = and i64 %t4054, -8
  %t4056 = inttoptr i64 %t4055 to ptr
  %t4057 = load i64, ptr %t4056
  %t4058 = inttoptr i64 %t4057 to ptr
  %t4059 = call fastcc i64%t4058(i64 %t4054, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4060 = icmp ne i64 %t4059, 1
  br i1 %t4060, label %then1464, label %else1465
then1464:
  %t4061 = call i64 @rt_string_length(i64 %t4059)
  %t4062 = load i64, ptr @"emit.internal:rd-label-scan"
  call void @rt_check_callable(i64 %t4062)
  %t4063 = and i64 %t4062, -8
  %t4064 = inttoptr i64 %t4063 to ptr
  %t4065 = load i64, ptr %t4064
  %t4066 = inttoptr i64 %t4065 to ptr
  %t4067 = musttail call fastcc i64 %t4066(i64 %t4062, i64 3, i64 %t4059, i64 %t4061, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4067
else1465:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code_1210"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4071 = icmp eq i64 %argc, 1
  br i1 %t4071, label %argok1467, label %arityerr1466
arityerr1466:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.237)
  unreachable
argok1467:
  %t4072 = and i64 %self, -8
  %t4073 = inttoptr i64 %t4072 to ptr
  %t4074 = getelementptr i64, ptr %t4073, i64 1
  %t4075 = load i64, ptr %t4074
  %t4076 = or i64 %a0, %t4075
  %t4077 = and i64 %t4076, 7
  %t4078 = icmp eq i64 %t4077, 0
  br i1 %t4078, label %fixfast1468, label %fixslow1469
fixfast1468:
  %t4079 = icmp slt i64 %a0, %t4075
  %t4080 = select i1 %t4079, i64 257, i64 1
  br label %fixmerge1470
fixslow1469:
  %t4081 = call i64 @rt_lt(i64 %a0, i64 %t4075)
  br label %fixmerge1470
fixmerge1470:
  %t4082 = phi i64 [ %t4080, %fixfast1468 ], [ %t4081, %fixslow1469 ]
  %t4083 = icmp ne i64 %t4082, 1
  br i1 %t4083, label %then1471, label %else1472
then1471:
  %t4084 = and i64 %self, -8
  %t4085 = inttoptr i64 %t4084 to ptr
  %t4086 = getelementptr i64, ptr %t4085, i64 2
  %t4087 = load i64, ptr %t4086
  %t4088 = and i64 %self, -8
  %t4089 = inttoptr i64 %t4088 to ptr
  %t4090 = getelementptr i64, ptr %t4089, i64 3
  %t4091 = load i64, ptr %t4090
  %t4092 = and i64 %self, -8
  %t4093 = inttoptr i64 %t4092 to ptr
  %t4094 = getelementptr i64, ptr %t4093, i64 2
  %t4095 = load i64, ptr %t4094
  %t4096 = call i64 @rt_vector_ref(i64 %t4095, i64 %a0)
  %t4097 = and i64 %self, -8
  %t4098 = inttoptr i64 %t4097 to ptr
  %t4099 = getelementptr i64, ptr %t4098, i64 4
  %t4100 = load i64, ptr %t4099
  %t4101 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t4101)
  %t4102 = and i64 %t4101, -8
  %t4103 = inttoptr i64 %t4102 to ptr
  %t4104 = load i64, ptr %t4103
  %t4105 = inttoptr i64 %t4104 to ptr
  %t4106 = call fastcc i64%t4105(i64 %t4101, i64 3, i64 %t4091, i64 %t4096, i64 %t4100, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4107 = call i64 @rt_vector_set(i64 %t4087, i64 %a0, i64 %t4106)
  %t4108 = or i64 %a0, 8
  %t4109 = and i64 %t4108, 7
  %t4110 = icmp eq i64 %t4109, 0
  br i1 %t4110, label %fixfast1473, label %fixslow1474
fixfast1473:
  %t4111 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4112 = extractvalue {i64, i1} %t4111, 0
  %t4113 = extractvalue {i64, i1} %t4111, 1
  br i1 %t4113, label %fixslow1474, label %fixmerge1475
fixslow1474:
  %t4114 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1475
fixmerge1475:
  %t4115 = phi i64 [ %t4112, %fixfast1473 ], [ %t4114, %fixslow1474 ]
  %t4116 = musttail call fastcc i64 @"emit.internal:code_1210"(i64 %self, i64 1, i64 %t4115, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4116
else1472:
  %t4117 = and i64 %self, -8
  %t4118 = inttoptr i64 %t4117 to ptr
  %t4119 = getelementptr i64, ptr %t4118, i64 2
  %t4120 = load i64, ptr %t4119
  ret i64 %t4120
}

define fastcc i64 @"emit.internal:code:rd-resolve"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4121 = icmp eq i64 %argc, 3
  br i1 %t4121, label %argok1477, label %arityerr1476
arityerr1476:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.239)
  unreachable
argok1477:
  %t4122 = load i64, ptr @"emit.internal:rd-placeholder?"
  call void @rt_check_callable(i64 %t4122)
  %t4123 = and i64 %t4122, -8
  %t4124 = inttoptr i64 %t4123 to ptr
  %t4125 = load i64, ptr %t4124
  %t4126 = inttoptr i64 %t4125 to ptr
  %t4127 = call fastcc i64%t4126(i64 %t4122, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4128 = icmp ne i64 %t4127, 1
  br i1 %t4128, label %then1478, label %else1479
then1478:
  %t4129 = load i64, ptr @"emit.internal:rd-placeholder-entry"
  call void @rt_check_callable(i64 %t4129)
  %t4130 = and i64 %t4129, -8
  %t4131 = inttoptr i64 %t4130 to ptr
  %t4132 = load i64, ptr %t4131
  %t4133 = inttoptr i64 %t4132 to ptr
  %t4134 = call fastcc i64%t4133(i64 %t4129, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4135 = call i64 @rt_cdr(i64 %t4134)
  %t4136 = call i64 @rt_vector_ref(i64 %t4135, i64 8)
  %t4137 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t4137)
  %t4138 = and i64 %t4137, -8
  %t4139 = inttoptr i64 %t4138 to ptr
  %t4140 = load i64, ptr %t4139
  %t4141 = inttoptr i64 %t4140 to ptr
  %t4142 = musttail call fastcc i64 %t4141(i64 %t4137, i64 3, i64 %a0, i64 %t4136, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4142
else1479:
  %t4143 = call i64 @rt_pair_p(i64 %a1)
  %t4144 = icmp ne i64 %t4143, 1
  br i1 %t4144, label %then1480, label %else1481
then1480:
  %t4145 = load i64, ptr @"emit.internal:rd-seen?"
  call void @rt_check_callable(i64 %t4145)
  %t4146 = and i64 %t4145, -8
  %t4147 = inttoptr i64 %t4146 to ptr
  %t4148 = load i64, ptr %t4147
  %t4149 = inttoptr i64 %t4148 to ptr
  %t4150 = call fastcc i64%t4149(i64 %t4145, i64 2, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4151 = icmp ne i64 %t4150, 1
  br i1 %t4151, label %then1482, label %else1483
then1482:
  ret i64 %a1
else1483:
  %t4152 = call i64 @rt_cons(i64 %a1, i64 %a2)
  %t4153 = call i64 @rt_car(i64 %a1)
  %t4154 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t4154)
  %t4155 = and i64 %t4154, -8
  %t4156 = inttoptr i64 %t4155 to ptr
  %t4157 = load i64, ptr %t4156
  %t4158 = inttoptr i64 %t4157 to ptr
  %t4159 = call fastcc i64%t4158(i64 %t4154, i64 3, i64 %a0, i64 %t4153, i64 %t4152, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4160 = call i64 @rt_set_car(i64 %a1, i64 %t4159)
  %t4161 = call i64 @rt_cdr(i64 %a1)
  %t4162 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t4162)
  %t4163 = and i64 %t4162, -8
  %t4164 = inttoptr i64 %t4163 to ptr
  %t4165 = load i64, ptr %t4164
  %t4166 = inttoptr i64 %t4165 to ptr
  %t4167 = call fastcc i64%t4166(i64 %t4162, i64 3, i64 %a0, i64 %t4161, i64 %t4152, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4168 = call i64 @rt_set_cdr(i64 %a1, i64 %t4167)
  ret i64 %a1
else1481:
  %t4169 = call i64 @rt_vector_p(i64 %a1)
  %t4170 = icmp ne i64 %t4169, 1
  br i1 %t4170, label %then1484, label %else1485
then1484:
  %t4171 = load i64, ptr @"emit.internal:rd-seen?"
  call void @rt_check_callable(i64 %t4171)
  %t4172 = and i64 %t4171, -8
  %t4173 = inttoptr i64 %t4172 to ptr
  %t4174 = load i64, ptr %t4173
  %t4175 = inttoptr i64 %t4174 to ptr
  %t4176 = call fastcc i64%t4175(i64 %t4171, i64 2, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4177 = icmp ne i64 %t4176, 1
  br i1 %t4177, label %then1486, label %else1487
then1486:
  ret i64 %a1
else1487:
  %t4178 = call i64 @rt_cons(i64 %a1, i64 %a2)
  %t4179 = call i64 @rt_vector_length(i64 %a1)
  %t4180 = call ptr @rt_alloc_words(i64 6)
  %t4181 = ptrtoint ptr %t4180 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1210" to i64), ptr %t4180
  %t4182 = or i64 %t4181, 4
  %t4183 = getelementptr i64, ptr %t4180, i64 1
  store i64 %t4179, ptr %t4183
  %t4184 = getelementptr i64, ptr %t4180, i64 2
  store i64 %a1, ptr %t4184
  %t4185 = getelementptr i64, ptr %t4180, i64 3
  store i64 %a0, ptr %t4185
  %t4186 = getelementptr i64, ptr %t4180, i64 4
  store i64 %t4178, ptr %t4186
  %t4187 = getelementptr i64, ptr %t4180, i64 5
  store i64 %t4182, ptr %t4187
  %t4188 = musttail call fastcc i64 @"emit.internal:code_1210"(i64 %t4182, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4188
else1485:
  ret i64 %a1
}

define fastcc i64 @"emit.internal:code:rd-finish"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4192 = icmp eq i64 %argc, 2
  br i1 %t4192, label %argok1489, label %arityerr1488
arityerr1488:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.241)
  unreachable
argok1489:
  %t4193 = call i64 @rt_cdr(i64 %a1)
  %t4194 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4194)
  %t4195 = and i64 %t4194, -8
  %t4196 = inttoptr i64 %t4195 to ptr
  %t4197 = load i64, ptr %t4196
  %t4198 = inttoptr i64 %t4197 to ptr
  %t4199 = call fastcc i64%t4198(i64 %t4194, i64 1, i64 %t4193, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4200 = icmp ne i64 %t4199, 1
  br i1 %t4200, label %then1490, label %else1491
then1490:
  br label %merge1492
else1491:
  %t4201 = call i64 @rt_vector_ref(i64 %a0, i64 8)
  %t4202 = call i64 @rt_null_p(i64 %t4201)
  br label %merge1492
merge1492:
  %t4203 = phi i64 [ %t4199, %then1490 ], [ %t4202, %else1491 ]
  %t4204 = icmp ne i64 %t4203, 1
  br i1 %t4204, label %then1493, label %else1494
then1493:
  ret i64 %a1
else1494:
  %t4205 = call i64 @rt_car(i64 %a1)
  %t4206 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t4206)
  %t4207 = and i64 %t4206, -8
  %t4208 = inttoptr i64 %t4207 to ptr
  %t4209 = load i64, ptr %t4208
  %t4210 = inttoptr i64 %t4209 to ptr
  %t4211 = call fastcc i64%t4210(i64 %t4206, i64 3, i64 %a0, i64 %t4205, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4212 = call i64 @rt_cdr(i64 %a1)
  %t4213 = call i64 @rt_cons(i64 %t4211, i64 %t4212)
  ret i64 %t4213
}

define fastcc i64 @"emit.internal:code:rd-label"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4217 = icmp eq i64 %argc, 4
  br i1 %t4217, label %argok1496, label %arityerr1495
arityerr1495:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.243)
  unreachable
argok1496:
  %t4218 = load i64, ptr @"emit.internal:rd-label-scan"
  call void @rt_check_callable(i64 %t4218)
  %t4219 = and i64 %t4218, -8
  %t4220 = inttoptr i64 %t4219 to ptr
  %t4221 = load i64, ptr %t4220
  %t4222 = inttoptr i64 %t4221 to ptr
  %t4223 = call fastcc i64%t4222(i64 %t4218, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4224 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t4224)
  %t4225 = and i64 %t4224, -8
  %t4226 = inttoptr i64 %t4225 to ptr
  %t4227 = load i64, ptr %t4226
  %t4228 = inttoptr i64 %t4227 to ptr
  %t4229 = call fastcc i64%t4228(i64 %t4224, i64 3, i64 %a0, i64 %a1, i64 %t4223, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4230 = call i64 @rt_not(i64 %t4229)
  %t4231 = icmp ne i64 %t4230, 1
  br i1 %t4231, label %then1497, label %else1498
then1497:
  %t4232 = load i64, ptr @.sym.slot.245
  %t4233 = icmp eq i64 %t4232, 0
  br i1 %t4233, label %intern1499, label %interned1500
intern1499:
  %t4234 = call i64 @rt_intern(ptr @.str.sym.244)
  store i64 %t4234, ptr @.sym.slot.245
  br label %interned1500
interned1500:
  %t4235 = phi i64 [ %t4232, %then1497 ], [ %t4234, %intern1499 ]
  %t4236 = or i64 %a2, 8
  %t4237 = and i64 %t4236, 7
  %t4238 = icmp eq i64 %t4237, 0
  br i1 %t4238, label %fixfast1501, label %fixslow1502
fixfast1501:
  %t4239 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4240 = extractvalue {i64, i1} %t4239, 0
  %t4241 = extractvalue {i64, i1} %t4239, 1
  br i1 %t4241, label %fixslow1502, label %fixmerge1503
fixslow1502:
  %t4242 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1503
fixmerge1503:
  %t4243 = phi i64 [ %t4240, %fixfast1501 ], [ %t4242, %fixslow1502 ]
  %t4244 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4244)
  %t4245 = and i64 %t4244, -8
  %t4246 = inttoptr i64 %t4245 to ptr
  %t4247 = load i64, ptr %t4246
  %t4248 = inttoptr i64 %t4247 to ptr
  %t4249 = musttail call fastcc i64 %t4248(i64 %t4244, i64 2, i64 %t4235, i64 %t4243, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4249
else1498:
  %t4250 = call i64 @rt_string_length(i64 %t4229)
  %t4251 = load i64, ptr @"emit.internal:rd-digits"
  call void @rt_check_callable(i64 %t4251)
  %t4252 = and i64 %t4251, -8
  %t4253 = inttoptr i64 %t4252 to ptr
  %t4254 = load i64, ptr %t4253
  %t4255 = inttoptr i64 %t4254 to ptr
  %t4256 = call fastcc i64%t4255(i64 %t4251, i64 4, i64 %t4229, i64 %a2, i64 %t4223, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4257 = call i64 @rt_string_ref(i64 %t4229, i64 %t4223)
  %t4258 = call i64 @rt_char_to_integer(i64 %t4257)
  %t4259 = load i64, ptr @"emit.internal:rd-label-find"
  call void @rt_check_callable(i64 %t4259)
  %t4260 = and i64 %t4259, -8
  %t4261 = inttoptr i64 %t4260 to ptr
  %t4262 = load i64, ptr %t4261
  %t4263 = inttoptr i64 %t4262 to ptr
  %t4264 = call fastcc i64%t4263(i64 %t4259, i64 2, i64 %a3, i64 %t4256, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4265 = or i64 %t4258, 488
  %t4266 = and i64 %t4265, 7
  %t4267 = icmp eq i64 %t4266, 0
  br i1 %t4267, label %fixfast1504, label %fixslow1505
fixfast1504:
  %t4268 = icmp eq i64 %t4258, 488
  %t4269 = select i1 %t4268, i64 257, i64 1
  br label %fixmerge1506
fixslow1505:
  %t4270 = call i64 @rt_num_eq(i64 %t4258, i64 488)
  br label %fixmerge1506
fixmerge1506:
  %t4271 = phi i64 [ %t4269, %fixfast1504 ], [ %t4270, %fixslow1505 ]
  %t4272 = icmp ne i64 %t4271, 1
  br i1 %t4272, label %then1507, label %else1508
then1507:
  %t4273 = icmp ne i64 %t4264, 1
  br i1 %t4273, label %then1509, label %else1510
then1509:
  %t4274 = load i64, ptr @.sym.slot.247
  %t4275 = icmp eq i64 %t4274, 0
  br i1 %t4275, label %intern1511, label %interned1512
intern1511:
  %t4276 = call i64 @rt_intern(ptr @.str.sym.246)
  store i64 %t4276, ptr @.sym.slot.247
  br label %interned1512
interned1512:
  %t4277 = phi i64 [ %t4274, %then1509 ], [ %t4276, %intern1511 ]
  %t4278 = or i64 %a2, 8
  %t4279 = and i64 %t4278, 7
  %t4280 = icmp eq i64 %t4279, 0
  br i1 %t4280, label %fixfast1513, label %fixslow1514
fixfast1513:
  %t4281 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4282 = extractvalue {i64, i1} %t4281, 0
  %t4283 = extractvalue {i64, i1} %t4281, 1
  br i1 %t4283, label %fixslow1514, label %fixmerge1515
fixslow1514:
  %t4284 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1515
fixmerge1515:
  %t4285 = phi i64 [ %t4282, %fixfast1513 ], [ %t4284, %fixslow1514 ]
  %t4286 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4286)
  %t4287 = and i64 %t4286, -8
  %t4288 = inttoptr i64 %t4287 to ptr
  %t4289 = load i64, ptr %t4288
  %t4290 = inttoptr i64 %t4289 to ptr
  %t4291 = musttail call fastcc i64 %t4290(i64 %t4286, i64 2, i64 %t4277, i64 %t4285, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4291
else1510:
  %t4292 = load i64, ptr @"emit.internal:rd-label-add!"
  call void @rt_check_callable(i64 %t4292)
  %t4293 = and i64 %t4292, -8
  %t4294 = inttoptr i64 %t4293 to ptr
  %t4295 = load i64, ptr %t4294
  %t4296 = inttoptr i64 %t4295 to ptr
  %t4297 = call fastcc i64%t4296(i64 %t4292, i64 2, i64 %a3, i64 %t4256, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4298 = or i64 %t4223, 8
  %t4299 = and i64 %t4298, 7
  %t4300 = icmp eq i64 %t4299, 0
  br i1 %t4300, label %fixfast1516, label %fixslow1517
fixfast1516:
  %t4301 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4223, i64 8)
  %t4302 = extractvalue {i64, i1} %t4301, 0
  %t4303 = extractvalue {i64, i1} %t4301, 1
  br i1 %t4303, label %fixslow1517, label %fixmerge1518
fixslow1517:
  %t4304 = call i64 @rt_add(i64 %t4223, i64 8)
  br label %fixmerge1518
fixmerge1518:
  %t4305 = phi i64 [ %t4302, %fixfast1516 ], [ %t4304, %fixslow1517 ]
  %t4306 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4306)
  %t4307 = and i64 %t4306, -8
  %t4308 = inttoptr i64 %t4307 to ptr
  %t4309 = load i64, ptr %t4308
  %t4310 = inttoptr i64 %t4309 to ptr
  %t4311 = call fastcc i64%t4310(i64 %t4306, i64 4, i64 %t4229, i64 %t4250, i64 %t4305, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4312 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t4312)
  %t4313 = and i64 %t4312, -8
  %t4314 = inttoptr i64 %t4313 to ptr
  %t4315 = load i64, ptr %t4314
  %t4316 = inttoptr i64 %t4315 to ptr
  %t4317 = call fastcc i64%t4316(i64 %t4312, i64 4, i64 %t4229, i64 %t4250, i64 %t4311, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4318 = call i64 @rt_cdr(i64 %t4317)
  %t4319 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4319)
  %t4320 = and i64 %t4319, -8
  %t4321 = inttoptr i64 %t4320 to ptr
  %t4322 = load i64, ptr %t4321
  %t4323 = inttoptr i64 %t4322 to ptr
  %t4324 = call fastcc i64%t4323(i64 %t4319, i64 1, i64 %t4318, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4325 = icmp ne i64 %t4324, 1
  br i1 %t4325, label %then1519, label %else1520
then1519:
  ret i64 %t4317
else1520:
  %t4326 = call i64 @rt_car(i64 %t4317)
  %t4327 = call i64 @rt_cdr(i64 %t4297)
  %t4328 = load i64, ptr @"emit.internal:rd-placeholder?"
  call void @rt_check_callable(i64 %t4328)
  %t4329 = and i64 %t4328, -8
  %t4330 = inttoptr i64 %t4329 to ptr
  %t4331 = load i64, ptr %t4330
  %t4332 = inttoptr i64 %t4331 to ptr
  %t4333 = call fastcc i64%t4332(i64 %t4328, i64 2, i64 %a3, i64 %t4326, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4334 = icmp ne i64 %t4333, 1
  br i1 %t4334, label %then1521, label %else1522
then1521:
  %t4335 = load i64, ptr @"emit.internal:rd-placeholder-entry"
  call void @rt_check_callable(i64 %t4335)
  %t4336 = and i64 %t4335, -8
  %t4337 = inttoptr i64 %t4336 to ptr
  %t4338 = load i64, ptr %t4337
  %t4339 = inttoptr i64 %t4338 to ptr
  %t4340 = call fastcc i64%t4339(i64 %t4335, i64 1, i64 %t4326, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4341 = call i64 @rt_eq_p(i64 %t4340, i64 %t4297)
  br label %merge1523
else1522:
  br label %merge1523
merge1523:
  %t4342 = phi i64 [ %t4341, %then1521 ], [ 1, %else1522 ]
  %t4343 = icmp ne i64 %t4342, 1
  br i1 %t4343, label %then1524, label %else1525
then1524:
  %t4344 = load i64, ptr @.sym.slot.249
  %t4345 = icmp eq i64 %t4344, 0
  br i1 %t4345, label %intern1526, label %interned1527
intern1526:
  %t4346 = call i64 @rt_intern(ptr @.str.sym.248)
  store i64 %t4346, ptr @.sym.slot.249
  br label %interned1527
interned1527:
  %t4347 = phi i64 [ %t4344, %then1524 ], [ %t4346, %intern1526 ]
  %t4348 = or i64 %a2, 8
  %t4349 = and i64 %t4348, 7
  %t4350 = icmp eq i64 %t4349, 0
  br i1 %t4350, label %fixfast1528, label %fixslow1529
fixfast1528:
  %t4351 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4352 = extractvalue {i64, i1} %t4351, 0
  %t4353 = extractvalue {i64, i1} %t4351, 1
  br i1 %t4353, label %fixslow1529, label %fixmerge1530
fixslow1529:
  %t4354 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1530
fixmerge1530:
  %t4355 = phi i64 [ %t4352, %fixfast1528 ], [ %t4354, %fixslow1529 ]
  %t4356 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4356)
  %t4357 = and i64 %t4356, -8
  %t4358 = inttoptr i64 %t4357 to ptr
  %t4359 = load i64, ptr %t4358
  %t4360 = inttoptr i64 %t4359 to ptr
  %t4361 = musttail call fastcc i64 %t4360(i64 %t4356, i64 2, i64 %t4347, i64 %t4355, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4361
else1525:
  %t4362 = load i64, ptr @.sym.slot.251
  %t4363 = icmp eq i64 %t4362, 0
  br i1 %t4363, label %intern1531, label %interned1532
intern1531:
  %t4364 = call i64 @rt_intern(ptr @.str.sym.250)
  store i64 %t4364, ptr @.sym.slot.251
  br label %interned1532
interned1532:
  %t4365 = phi i64 [ %t4362, %else1525 ], [ %t4364, %intern1531 ]
  %t4366 = call i64 @rt_vector_set(i64 %t4327, i64 0, i64 %t4365)
  %t4367 = call i64 @rt_vector_set(i64 %t4327, i64 8, i64 %t4326)
  ret i64 %t4317
else1508:
  %t4368 = or i64 %t4258, 280
  %t4369 = and i64 %t4368, 7
  %t4370 = icmp eq i64 %t4369, 0
  br i1 %t4370, label %fixfast1533, label %fixslow1534
fixfast1533:
  %t4371 = icmp eq i64 %t4258, 280
  %t4372 = select i1 %t4371, i64 257, i64 1
  br label %fixmerge1535
fixslow1534:
  %t4373 = call i64 @rt_num_eq(i64 %t4258, i64 280)
  br label %fixmerge1535
fixmerge1535:
  %t4374 = phi i64 [ %t4372, %fixfast1533 ], [ %t4373, %fixslow1534 ]
  %t4375 = icmp ne i64 %t4374, 1
  br i1 %t4375, label %then1536, label %else1537
then1536:
  %t4376 = or i64 %t4223, 8
  %t4377 = and i64 %t4376, 7
  %t4378 = icmp eq i64 %t4377, 0
  br i1 %t4378, label %fixfast1538, label %fixslow1539
fixfast1538:
  %t4379 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4223, i64 8)
  %t4380 = extractvalue {i64, i1} %t4379, 0
  %t4381 = extractvalue {i64, i1} %t4379, 1
  br i1 %t4381, label %fixslow1539, label %fixmerge1540
fixslow1539:
  %t4382 = call i64 @rt_add(i64 %t4223, i64 8)
  br label %fixmerge1540
fixmerge1540:
  %t4383 = phi i64 [ %t4380, %fixfast1538 ], [ %t4382, %fixslow1539 ]
  %t4384 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t4384)
  %t4385 = and i64 %t4384, -8
  %t4386 = inttoptr i64 %t4385 to ptr
  %t4387 = load i64, ptr %t4386
  %t4388 = inttoptr i64 %t4387 to ptr
  %t4389 = call fastcc i64%t4388(i64 %t4384, i64 3, i64 %t4229, i64 %t4250, i64 %t4383, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4390 = icmp ne i64 %t4389, 1
  br i1 %t4390, label %then1541, label %else1542
then1541:
  %t4391 = or i64 %t4223, 8
  %t4392 = and i64 %t4391, 7
  %t4393 = icmp eq i64 %t4392, 0
  br i1 %t4393, label %fixfast1544, label %fixslow1545
fixfast1544:
  %t4394 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4223, i64 8)
  %t4395 = extractvalue {i64, i1} %t4394, 0
  %t4396 = extractvalue {i64, i1} %t4394, 1
  br i1 %t4396, label %fixslow1545, label %fixmerge1546
fixslow1545:
  %t4397 = call i64 @rt_add(i64 %t4223, i64 8)
  br label %fixmerge1546
fixmerge1546:
  %t4398 = phi i64 [ %t4395, %fixfast1544 ], [ %t4397, %fixslow1545 ]
  %t4399 = call i64 @rt_string_ref(i64 %t4389, i64 %t4398)
  %t4400 = load i64, ptr @"emit.internal:rd-delim?"
  call void @rt_check_callable(i64 %t4400)
  %t4401 = and i64 %t4400, -8
  %t4402 = inttoptr i64 %t4401 to ptr
  %t4403 = load i64, ptr %t4402
  %t4404 = inttoptr i64 %t4403 to ptr
  %t4405 = call fastcc i64%t4404(i64 %t4400, i64 1, i64 %t4399, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4406 = call i64 @rt_not(i64 %t4405)
  br label %merge1543
else1542:
  br label %merge1543
merge1543:
  %t4407 = phi i64 [ %t4406, %fixmerge1546 ], [ 1, %else1542 ]
  %t4408 = icmp ne i64 %t4407, 1
  br i1 %t4408, label %then1547, label %else1548
then1547:
  %t4409 = load i64, ptr @.sym.slot.245
  %t4410 = icmp eq i64 %t4409, 0
  br i1 %t4410, label %intern1549, label %interned1550
intern1549:
  %t4411 = call i64 @rt_intern(ptr @.str.sym.244)
  store i64 %t4411, ptr @.sym.slot.245
  br label %interned1550
interned1550:
  %t4412 = phi i64 [ %t4409, %then1547 ], [ %t4411, %intern1549 ]
  %t4413 = or i64 %a2, 8
  %t4414 = and i64 %t4413, 7
  %t4415 = icmp eq i64 %t4414, 0
  br i1 %t4415, label %fixfast1551, label %fixslow1552
fixfast1551:
  %t4416 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4417 = extractvalue {i64, i1} %t4416, 0
  %t4418 = extractvalue {i64, i1} %t4416, 1
  br i1 %t4418, label %fixslow1552, label %fixmerge1553
fixslow1552:
  %t4419 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1553
fixmerge1553:
  %t4420 = phi i64 [ %t4417, %fixfast1551 ], [ %t4419, %fixslow1552 ]
  %t4421 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4421)
  %t4422 = and i64 %t4421, -8
  %t4423 = inttoptr i64 %t4422 to ptr
  %t4424 = load i64, ptr %t4423
  %t4425 = inttoptr i64 %t4424 to ptr
  %t4426 = musttail call fastcc i64 %t4425(i64 %t4421, i64 2, i64 %t4412, i64 %t4420, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4426
else1548:
  %t4427 = icmp ne i64 %t4264, 1
  br i1 %t4427, label %then1554, label %else1555
then1554:
  %t4428 = call i64 @rt_cdr(i64 %t4264)
  %t4429 = call i64 @rt_vector_ref(i64 %t4428, i64 0)
  %t4430 = load i64, ptr @.sym.slot.225
  %t4431 = icmp eq i64 %t4430, 0
  br i1 %t4431, label %intern1556, label %interned1557
intern1556:
  %t4432 = call i64 @rt_intern(ptr @.str.sym.224)
  store i64 %t4432, ptr @.sym.slot.225
  br label %interned1557
interned1557:
  %t4433 = phi i64 [ %t4430, %then1554 ], [ %t4432, %intern1556 ]
  %t4434 = call i64 @rt_eq_p(i64 %t4429, i64 %t4433)
  %t4435 = icmp ne i64 %t4434, 1
  br i1 %t4435, label %then1558, label %else1559
then1558:
  %t4436 = load i64, ptr @"emit.internal:rd-placeholder"
  call void @rt_check_callable(i64 %t4436)
  %t4437 = and i64 %t4436, -8
  %t4438 = inttoptr i64 %t4437 to ptr
  %t4439 = load i64, ptr %t4438
  %t4440 = inttoptr i64 %t4439 to ptr
  %t4441 = call fastcc i64%t4440(i64 %t4436, i64 2, i64 %a3, i64 %t4264, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4442 = or i64 %t4223, 8
  %t4443 = and i64 %t4442, 7
  %t4444 = icmp eq i64 %t4443, 0
  br i1 %t4444, label %fixfast1560, label %fixslow1561
fixfast1560:
  %t4445 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4223, i64 8)
  %t4446 = extractvalue {i64, i1} %t4445, 0
  %t4447 = extractvalue {i64, i1} %t4445, 1
  br i1 %t4447, label %fixslow1561, label %fixmerge1562
fixslow1561:
  %t4448 = call i64 @rt_add(i64 %t4223, i64 8)
  br label %fixmerge1562
fixmerge1562:
  %t4449 = phi i64 [ %t4446, %fixfast1560 ], [ %t4448, %fixslow1561 ]
  %t4450 = call i64 @rt_cons(i64 %t4441, i64 %t4449)
  ret i64 %t4450
else1559:
  %t4451 = call i64 @rt_vector_ref(i64 %t4428, i64 8)
  %t4452 = or i64 %t4223, 8
  %t4453 = and i64 %t4452, 7
  %t4454 = icmp eq i64 %t4453, 0
  br i1 %t4454, label %fixfast1563, label %fixslow1564
fixfast1563:
  %t4455 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4223, i64 8)
  %t4456 = extractvalue {i64, i1} %t4455, 0
  %t4457 = extractvalue {i64, i1} %t4455, 1
  br i1 %t4457, label %fixslow1564, label %fixmerge1565
fixslow1564:
  %t4458 = call i64 @rt_add(i64 %t4223, i64 8)
  br label %fixmerge1565
fixmerge1565:
  %t4459 = phi i64 [ %t4456, %fixfast1563 ], [ %t4458, %fixslow1564 ]
  %t4460 = call i64 @rt_cons(i64 %t4451, i64 %t4459)
  ret i64 %t4460
else1555:
  %t4461 = load i64, ptr @.sym.slot.253
  %t4462 = icmp eq i64 %t4461, 0
  br i1 %t4462, label %intern1566, label %interned1567
intern1566:
  %t4463 = call i64 @rt_intern(ptr @.str.sym.252)
  store i64 %t4463, ptr @.sym.slot.253
  br label %interned1567
interned1567:
  %t4464 = phi i64 [ %t4461, %else1555 ], [ %t4463, %intern1566 ]
  %t4465 = or i64 %a2, 8
  %t4466 = and i64 %t4465, 7
  %t4467 = icmp eq i64 %t4466, 0
  br i1 %t4467, label %fixfast1568, label %fixslow1569
fixfast1568:
  %t4468 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4469 = extractvalue {i64, i1} %t4468, 0
  %t4470 = extractvalue {i64, i1} %t4468, 1
  br i1 %t4470, label %fixslow1569, label %fixmerge1570
fixslow1569:
  %t4471 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1570
fixmerge1570:
  %t4472 = phi i64 [ %t4469, %fixfast1568 ], [ %t4471, %fixslow1569 ]
  %t4473 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4473)
  %t4474 = and i64 %t4473, -8
  %t4475 = inttoptr i64 %t4474 to ptr
  %t4476 = load i64, ptr %t4475
  %t4477 = inttoptr i64 %t4476 to ptr
  %t4478 = musttail call fastcc i64 %t4477(i64 %t4473, i64 2, i64 %t4464, i64 %t4472, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4478
else1537:
  %t4479 = load i64, ptr @.sym.slot.245
  %t4480 = icmp eq i64 %t4479, 0
  br i1 %t4480, label %intern1571, label %interned1572
intern1571:
  %t4481 = call i64 @rt_intern(ptr @.str.sym.244)
  store i64 %t4481, ptr @.sym.slot.245
  br label %interned1572
interned1572:
  %t4482 = phi i64 [ %t4479, %else1537 ], [ %t4481, %intern1571 ]
  %t4483 = or i64 %a2, 8
  %t4484 = and i64 %t4483, 7
  %t4485 = icmp eq i64 %t4484, 0
  br i1 %t4485, label %fixfast1573, label %fixslow1574
fixfast1573:
  %t4486 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4487 = extractvalue {i64, i1} %t4486, 0
  %t4488 = extractvalue {i64, i1} %t4486, 1
  br i1 %t4488, label %fixslow1574, label %fixmerge1575
fixslow1574:
  %t4489 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1575
fixmerge1575:
  %t4490 = phi i64 [ %t4487, %fixfast1573 ], [ %t4489, %fixslow1574 ]
  %t4491 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4491)
  %t4492 = and i64 %t4491, -8
  %t4493 = inttoptr i64 %t4492 to ptr
  %t4494 = load i64, ptr %t4493
  %t4495 = inttoptr i64 %t4494 to ptr
  %t4496 = musttail call fastcc i64 %t4495(i64 %t4491, i64 2, i64 %t4482, i64 %t4490, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4496
}

define fastcc i64 @"emit.internal:code:rd-hash"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4500 = icmp eq i64 %argc, 4
  br i1 %t4500, label %argok1577, label %arityerr1576
arityerr1576:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.255)
  unreachable
argok1577:
  %t4501 = or i64 %a1, %a2
  %t4502 = and i64 %t4501, 7
  %t4503 = icmp eq i64 %t4502, 0
  br i1 %t4503, label %fixfast1578, label %fixslow1579
fixfast1578:
  %t4504 = icmp slt i64 %a1, %a2
  %t4505 = select i1 %t4504, i64 257, i64 1
  br label %fixmerge1580
fixslow1579:
  %t4506 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge1580
fixmerge1580:
  %t4507 = phi i64 [ %t4505, %fixfast1578 ], [ %t4506, %fixslow1579 ]
  %t4508 = icmp ne i64 %t4507, 1
  br i1 %t4508, label %then1581, label %else1582
then1581:
  br label %merge1583
else1582:
  %t4509 = or i64 %a1, %a2
  %t4510 = and i64 %t4509, 7
  %t4511 = icmp eq i64 %t4510, 0
  br i1 %t4511, label %fixfast1584, label %fixslow1585
fixfast1584:
  %t4512 = icmp eq i64 %a1, %a2
  %t4513 = select i1 %t4512, i64 257, i64 1
  br label %fixmerge1586
fixslow1585:
  %t4514 = call i64 @rt_num_eq(i64 %a1, i64 %a2)
  br label %fixmerge1586
fixmerge1586:
  %t4515 = phi i64 [ %t4513, %fixfast1584 ], [ %t4514, %fixslow1585 ]
  br label %merge1583
merge1583:
  %t4516 = phi i64 [ 257, %then1581 ], [ %t4515, %fixmerge1586 ]
  %t4517 = icmp ne i64 %t4516, 1
  br i1 %t4517, label %then1587, label %else1588
then1587:
  %t4518 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t4518)
  %t4519 = and i64 %t4518, -8
  %t4520 = inttoptr i64 %t4519 to ptr
  %t4521 = load i64, ptr %t4520
  %t4522 = inttoptr i64 %t4521 to ptr
  %t4523 = call fastcc i64%t4522(i64 %t4518, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4524 = icmp ne i64 %t4523, 1
  br i1 %t4524, label %then1589, label %else1590
then1589:
  %t4525 = call i64 @rt_string_length(i64 %t4523)
  %t4526 = load i64, ptr @"emit.internal:rd-hash"
  call void @rt_check_callable(i64 %t4526)
  %t4527 = and i64 %t4526, -8
  %t4528 = inttoptr i64 %t4527 to ptr
  %t4529 = load i64, ptr %t4528
  %t4530 = inttoptr i64 %t4529 to ptr
  %t4531 = musttail call fastcc i64 %t4530(i64 %t4526, i64 4, i64 %t4523, i64 %t4525, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4531
else1590:
  %t4532 = load i64, ptr @.sym.slot.257
  %t4533 = icmp eq i64 %t4532, 0
  br i1 %t4533, label %intern1591, label %interned1592
intern1591:
  %t4534 = call i64 @rt_intern(ptr @.str.sym.256)
  store i64 %t4534, ptr @.sym.slot.257
  br label %interned1592
interned1592:
  %t4535 = phi i64 [ %t4532, %else1590 ], [ %t4534, %intern1591 ]
  %t4536 = or i64 %a2, 8
  %t4537 = and i64 %t4536, 7
  %t4538 = icmp eq i64 %t4537, 0
  br i1 %t4538, label %fixfast1593, label %fixslow1594
fixfast1593:
  %t4539 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4540 = extractvalue {i64, i1} %t4539, 0
  %t4541 = extractvalue {i64, i1} %t4539, 1
  br i1 %t4541, label %fixslow1594, label %fixmerge1595
fixslow1594:
  %t4542 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1595
fixmerge1595:
  %t4543 = phi i64 [ %t4540, %fixfast1593 ], [ %t4542, %fixslow1594 ]
  %t4544 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4544)
  %t4545 = and i64 %t4544, -8
  %t4546 = inttoptr i64 %t4545 to ptr
  %t4547 = load i64, ptr %t4546
  %t4548 = inttoptr i64 %t4547 to ptr
  %t4549 = musttail call fastcc i64 %t4548(i64 %t4544, i64 2, i64 %t4535, i64 %t4543, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4549
else1588:
  %t4550 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t4551 = call i64 @rt_char_to_integer(i64 %t4550)
  %t4552 = or i64 %t4551, 928
  %t4553 = and i64 %t4552, 7
  %t4554 = icmp eq i64 %t4553, 0
  br i1 %t4554, label %fixfast1596, label %fixslow1597
fixfast1596:
  %t4555 = icmp eq i64 %t4551, 928
  %t4556 = select i1 %t4555, i64 257, i64 1
  br label %fixmerge1598
fixslow1597:
  %t4557 = call i64 @rt_num_eq(i64 %t4551, i64 928)
  br label %fixmerge1598
fixmerge1598:
  %t4558 = phi i64 [ %t4556, %fixfast1596 ], [ %t4557, %fixslow1597 ]
  %t4559 = icmp ne i64 %t4558, 1
  br i1 %t4559, label %then1599, label %else1600
then1599:
  br label %merge1601
else1600:
  %t4560 = or i64 %t4551, 816
  %t4561 = and i64 %t4560, 7
  %t4562 = icmp eq i64 %t4561, 0
  br i1 %t4562, label %fixfast1602, label %fixslow1603
fixfast1602:
  %t4563 = icmp eq i64 %t4551, 816
  %t4564 = select i1 %t4563, i64 257, i64 1
  br label %fixmerge1604
fixslow1603:
  %t4565 = call i64 @rt_num_eq(i64 %t4551, i64 816)
  br label %fixmerge1604
fixmerge1604:
  %t4566 = phi i64 [ %t4564, %fixfast1602 ], [ %t4565, %fixslow1603 ]
  br label %merge1601
merge1601:
  %t4567 = phi i64 [ 257, %then1599 ], [ %t4566, %fixmerge1604 ]
  %t4568 = icmp ne i64 %t4567, 1
  br i1 %t4568, label %then1605, label %else1606
then1605:
  %t4569 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t4569)
  %t4570 = and i64 %t4569, -8
  %t4571 = inttoptr i64 %t4570 to ptr
  %t4572 = load i64, ptr %t4571
  %t4573 = inttoptr i64 %t4572 to ptr
  %t4574 = call fastcc i64%t4573(i64 %t4569, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4575 = load i64, ptr @"emit.internal:rd-latest"
  call void @rt_check_callable(i64 %t4575)
  %t4576 = and i64 %t4575, -8
  %t4577 = inttoptr i64 %t4576 to ptr
  %t4578 = load i64, ptr %t4577
  %t4579 = inttoptr i64 %t4578 to ptr
  %t4580 = call fastcc i64%t4579(i64 %t4575, i64 2, i64 %a0, i64 %t4574, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4581 = call i64 @rt_substring(i64 %t4580, i64 %a2, i64 %t4574)
  %t4582 = ptrtoint ptr @.str.obj.259 to i64
  %t4583 = or i64 %t4582, 7
  %t4584 = call i64 @rt_string_eq(i64 %t4581, i64 %t4583)
  %t4585 = icmp ne i64 %t4584, 1
  br i1 %t4585, label %then1607, label %else1608
then1607:
  %t4586 = or i64 %a2, 8
  %t4587 = and i64 %t4586, 7
  %t4588 = icmp eq i64 %t4587, 0
  br i1 %t4588, label %fixfast1609, label %fixslow1610
fixfast1609:
  %t4589 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4590 = extractvalue {i64, i1} %t4589, 0
  %t4591 = extractvalue {i64, i1} %t4589, 1
  br i1 %t4591, label %fixslow1610, label %fixmerge1611
fixslow1610:
  %t4592 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1611
fixmerge1611:
  %t4593 = phi i64 [ %t4590, %fixfast1609 ], [ %t4592, %fixslow1610 ]
  %t4594 = call i64 @rt_cons(i64 257, i64 %t4593)
  ret i64 %t4594
else1608:
  %t4595 = ptrtoint ptr @.str.obj.261 to i64
  %t4596 = or i64 %t4595, 7
  %t4597 = call i64 @rt_string_eq(i64 %t4581, i64 %t4596)
  %t4598 = icmp ne i64 %t4597, 1
  br i1 %t4598, label %then1612, label %else1613
then1612:
  %t4599 = or i64 %a2, 32
  %t4600 = and i64 %t4599, 7
  %t4601 = icmp eq i64 %t4600, 0
  br i1 %t4601, label %fixfast1614, label %fixslow1615
fixfast1614:
  %t4602 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 32)
  %t4603 = extractvalue {i64, i1} %t4602, 0
  %t4604 = extractvalue {i64, i1} %t4602, 1
  br i1 %t4604, label %fixslow1615, label %fixmerge1616
fixslow1615:
  %t4605 = call i64 @rt_add(i64 %a2, i64 32)
  br label %fixmerge1616
fixmerge1616:
  %t4606 = phi i64 [ %t4603, %fixfast1614 ], [ %t4605, %fixslow1615 ]
  %t4607 = call i64 @rt_cons(i64 257, i64 %t4606)
  ret i64 %t4607
else1613:
  %t4608 = ptrtoint ptr @.str.obj.263 to i64
  %t4609 = or i64 %t4608, 7
  %t4610 = call i64 @rt_string_eq(i64 %t4581, i64 %t4609)
  %t4611 = icmp ne i64 %t4610, 1
  br i1 %t4611, label %then1617, label %else1618
then1617:
  %t4612 = or i64 %a2, 8
  %t4613 = and i64 %t4612, 7
  %t4614 = icmp eq i64 %t4613, 0
  br i1 %t4614, label %fixfast1619, label %fixslow1620
fixfast1619:
  %t4615 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4616 = extractvalue {i64, i1} %t4615, 0
  %t4617 = extractvalue {i64, i1} %t4615, 1
  br i1 %t4617, label %fixslow1620, label %fixmerge1621
fixslow1620:
  %t4618 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1621
fixmerge1621:
  %t4619 = phi i64 [ %t4616, %fixfast1619 ], [ %t4618, %fixslow1620 ]
  %t4620 = call i64 @rt_cons(i64 1, i64 %t4619)
  ret i64 %t4620
else1618:
  %t4621 = ptrtoint ptr @.str.obj.265 to i64
  %t4622 = or i64 %t4621, 7
  %t4623 = call i64 @rt_string_eq(i64 %t4581, i64 %t4622)
  %t4624 = icmp ne i64 %t4623, 1
  br i1 %t4624, label %then1622, label %else1623
then1622:
  %t4625 = or i64 %a2, 40
  %t4626 = and i64 %t4625, 7
  %t4627 = icmp eq i64 %t4626, 0
  br i1 %t4627, label %fixfast1624, label %fixslow1625
fixfast1624:
  %t4628 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 40)
  %t4629 = extractvalue {i64, i1} %t4628, 0
  %t4630 = extractvalue {i64, i1} %t4628, 1
  br i1 %t4630, label %fixslow1625, label %fixmerge1626
fixslow1625:
  %t4631 = call i64 @rt_add(i64 %a2, i64 40)
  br label %fixmerge1626
fixmerge1626:
  %t4632 = phi i64 [ %t4629, %fixfast1624 ], [ %t4631, %fixslow1625 ]
  %t4633 = call i64 @rt_cons(i64 1, i64 %t4632)
  ret i64 %t4633
else1623:
  %t4634 = load i64, ptr @.sym.slot.267
  %t4635 = icmp eq i64 %t4634, 0
  br i1 %t4635, label %intern1627, label %interned1628
intern1627:
  %t4636 = call i64 @rt_intern(ptr @.str.sym.266)
  store i64 %t4636, ptr @.sym.slot.267
  br label %interned1628
interned1628:
  %t4637 = phi i64 [ %t4634, %else1623 ], [ %t4636, %intern1627 ]
  %t4638 = or i64 %a2, 8
  %t4639 = and i64 %t4638, 7
  %t4640 = icmp eq i64 %t4639, 0
  br i1 %t4640, label %fixfast1629, label %fixslow1630
fixfast1629:
  %t4641 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4642 = extractvalue {i64, i1} %t4641, 0
  %t4643 = extractvalue {i64, i1} %t4641, 1
  br i1 %t4643, label %fixslow1630, label %fixmerge1631
fixslow1630:
  %t4644 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1631
fixmerge1631:
  %t4645 = phi i64 [ %t4642, %fixfast1629 ], [ %t4644, %fixslow1630 ]
  %t4646 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4646)
  %t4647 = and i64 %t4646, -8
  %t4648 = inttoptr i64 %t4647 to ptr
  %t4649 = load i64, ptr %t4648
  %t4650 = inttoptr i64 %t4649 to ptr
  %t4651 = musttail call fastcc i64 %t4650(i64 %t4646, i64 2, i64 %t4637, i64 %t4645, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4651
else1606:
  %t4652 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t4653 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t4653)
  %t4654 = and i64 %t4653, -8
  %t4655 = inttoptr i64 %t4654 to ptr
  %t4656 = load i64, ptr %t4655
  %t4657 = inttoptr i64 %t4656 to ptr
  %t4658 = call fastcc i64%t4657(i64 %t4653, i64 1, i64 %t4652, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4659 = icmp ne i64 %t4658, 1
  br i1 %t4659, label %then1632, label %else1633
then1632:
  %t4660 = load i64, ptr @"emit.internal:rd-label"
  call void @rt_check_callable(i64 %t4660)
  %t4661 = and i64 %t4660, -8
  %t4662 = inttoptr i64 %t4661 to ptr
  %t4663 = load i64, ptr %t4662
  %t4664 = inttoptr i64 %t4663 to ptr
  %t4665 = musttail call fastcc i64 %t4664(i64 %t4660, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4665
else1633:
  %t4666 = or i64 %t4551, 736
  %t4667 = and i64 %t4666, 7
  %t4668 = icmp eq i64 %t4667, 0
  br i1 %t4668, label %fixfast1634, label %fixslow1635
fixfast1634:
  %t4669 = icmp eq i64 %t4551, 736
  %t4670 = select i1 %t4669, i64 257, i64 1
  br label %fixmerge1636
fixslow1635:
  %t4671 = call i64 @rt_num_eq(i64 %t4551, i64 736)
  br label %fixmerge1636
fixmerge1636:
  %t4672 = phi i64 [ %t4670, %fixfast1634 ], [ %t4671, %fixslow1635 ]
  %t4673 = icmp ne i64 %t4672, 1
  br i1 %t4673, label %then1637, label %else1638
then1637:
  %t4674 = load i64, ptr @"emit.internal:rd-char"
  call void @rt_check_callable(i64 %t4674)
  %t4675 = and i64 %t4674, -8
  %t4676 = inttoptr i64 %t4675 to ptr
  %t4677 = load i64, ptr %t4676
  %t4678 = inttoptr i64 %t4677 to ptr
  %t4679 = musttail call fastcc i64 %t4678(i64 %t4674, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4679
else1638:
  %t4680 = or i64 %t4551, 320
  %t4681 = and i64 %t4680, 7
  %t4682 = icmp eq i64 %t4681, 0
  br i1 %t4682, label %fixfast1639, label %fixslow1640
fixfast1639:
  %t4683 = icmp eq i64 %t4551, 320
  %t4684 = select i1 %t4683, i64 257, i64 1
  br label %fixmerge1641
fixslow1640:
  %t4685 = call i64 @rt_num_eq(i64 %t4551, i64 320)
  br label %fixmerge1641
fixmerge1641:
  %t4686 = phi i64 [ %t4684, %fixfast1639 ], [ %t4685, %fixslow1640 ]
  %t4687 = icmp ne i64 %t4686, 1
  br i1 %t4687, label %then1642, label %else1643
then1642:
  %t4688 = or i64 %a2, 8
  %t4689 = and i64 %t4688, 7
  %t4690 = icmp eq i64 %t4689, 0
  br i1 %t4690, label %fixfast1644, label %fixslow1645
fixfast1644:
  %t4691 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4692 = extractvalue {i64, i1} %t4691, 0
  %t4693 = extractvalue {i64, i1} %t4691, 1
  br i1 %t4693, label %fixslow1645, label %fixmerge1646
fixslow1645:
  %t4694 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1646
fixmerge1646:
  %t4695 = phi i64 [ %t4692, %fixfast1644 ], [ %t4694, %fixslow1645 ]
  %t4696 = or i64 %a2, 8
  %t4697 = and i64 %t4696, 7
  %t4698 = icmp eq i64 %t4697, 0
  br i1 %t4698, label %fixfast1647, label %fixslow1648
fixfast1647:
  %t4699 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4700 = extractvalue {i64, i1} %t4699, 0
  %t4701 = extractvalue {i64, i1} %t4699, 1
  br i1 %t4701, label %fixslow1648, label %fixmerge1649
fixslow1648:
  %t4702 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1649
fixmerge1649:
  %t4703 = phi i64 [ %t4700, %fixfast1647 ], [ %t4702, %fixslow1648 ]
  %t4704 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t4704)
  %t4705 = and i64 %t4704, -8
  %t4706 = inttoptr i64 %t4705 to ptr
  %t4707 = load i64, ptr %t4706
  %t4708 = inttoptr i64 %t4707 to ptr
  %t4709 = call fastcc i64%t4708(i64 %t4704, i64 6, i64 %a0, i64 %a1, i64 %t4695, i64 2, i64 %a3, i64 %t4703, i64 0, i64 0, ptr null)
  %t4710 = call i64 @rt_cdr(i64 %t4709)
  %t4711 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4711)
  %t4712 = and i64 %t4711, -8
  %t4713 = inttoptr i64 %t4712 to ptr
  %t4714 = load i64, ptr %t4713
  %t4715 = inttoptr i64 %t4714 to ptr
  %t4716 = call fastcc i64%t4715(i64 %t4711, i64 1, i64 %t4710, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4717 = icmp ne i64 %t4716, 1
  br i1 %t4717, label %then1650, label %else1651
then1650:
  ret i64 %t4709
else1651:
  %t4718 = call i64 @rt_car(i64 %t4709)
  %t4719 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t4719)
  %t4720 = and i64 %t4719, -8
  %t4721 = inttoptr i64 %t4720 to ptr
  %t4722 = load i64, ptr %t4721
  %t4723 = inttoptr i64 %t4722 to ptr
  %t4724 = call fastcc i64%t4723(i64 %t4719, i64 1, i64 %t4718, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4725 = call i64 @rt_cdr(i64 %t4709)
  %t4726 = call i64 @rt_cons(i64 %t4724, i64 %t4725)
  ret i64 %t4726
else1643:
  %t4727 = or i64 %t4551, 472
  %t4728 = and i64 %t4727, 7
  %t4729 = icmp eq i64 %t4728, 0
  br i1 %t4729, label %fixfast1652, label %fixslow1653
fixfast1652:
  %t4730 = icmp eq i64 %t4551, 472
  %t4731 = select i1 %t4730, i64 257, i64 1
  br label %fixmerge1654
fixslow1653:
  %t4732 = call i64 @rt_num_eq(i64 %t4551, i64 472)
  br label %fixmerge1654
fixmerge1654:
  %t4733 = phi i64 [ %t4731, %fixfast1652 ], [ %t4732, %fixslow1653 ]
  %t4734 = icmp ne i64 %t4733, 1
  br i1 %t4734, label %then1655, label %else1656
then1655:
  %t4735 = load i64, ptr @"emit.internal:rd-state-child"
  call void @rt_check_callable(i64 %t4735)
  %t4736 = and i64 %t4735, -8
  %t4737 = inttoptr i64 %t4736 to ptr
  %t4738 = load i64, ptr %t4737
  %t4739 = inttoptr i64 %t4738 to ptr
  %t4740 = call fastcc i64%t4739(i64 %t4735, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4741 = or i64 %a2, 8
  %t4742 = and i64 %t4741, 7
  %t4743 = icmp eq i64 %t4742, 0
  br i1 %t4743, label %fixfast1657, label %fixslow1658
fixfast1657:
  %t4744 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4745 = extractvalue {i64, i1} %t4744, 0
  %t4746 = extractvalue {i64, i1} %t4744, 1
  br i1 %t4746, label %fixslow1658, label %fixmerge1659
fixslow1658:
  %t4747 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1659
fixmerge1659:
  %t4748 = phi i64 [ %t4745, %fixfast1657 ], [ %t4747, %fixslow1658 ]
  %t4749 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4749)
  %t4750 = and i64 %t4749, -8
  %t4751 = inttoptr i64 %t4750 to ptr
  %t4752 = load i64, ptr %t4751
  %t4753 = inttoptr i64 %t4752 to ptr
  %t4754 = call fastcc i64%t4753(i64 %t4749, i64 4, i64 %a0, i64 %a1, i64 %t4748, i64 %t4740, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4755 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t4755)
  %t4756 = and i64 %t4755, -8
  %t4757 = inttoptr i64 %t4756 to ptr
  %t4758 = load i64, ptr %t4757
  %t4759 = inttoptr i64 %t4758 to ptr
  %t4760 = call fastcc i64%t4759(i64 %t4755, i64 4, i64 %a0, i64 %a1, i64 %t4754, i64 %t4740, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4761 = load i64, ptr @"emit.internal:rd-finish"
  call void @rt_check_callable(i64 %t4761)
  %t4762 = and i64 %t4761, -8
  %t4763 = inttoptr i64 %t4762 to ptr
  %t4764 = load i64, ptr %t4763
  %t4765 = inttoptr i64 %t4764 to ptr
  %t4766 = call fastcc i64%t4765(i64 %t4761, i64 2, i64 %t4740, i64 %t4760, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4767 = call i64 @rt_cdr(i64 %t4766)
  %t4768 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4768)
  %t4769 = and i64 %t4768, -8
  %t4770 = inttoptr i64 %t4769 to ptr
  %t4771 = load i64, ptr %t4770
  %t4772 = inttoptr i64 %t4771 to ptr
  %t4773 = call fastcc i64%t4772(i64 %t4768, i64 1, i64 %t4767, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4774 = icmp ne i64 %t4773, 1
  br i1 %t4774, label %then1660, label %else1661
then1660:
  ret i64 %t4766
else1661:
  %t4775 = call i64 @rt_cdr(i64 %t4766)
  %t4776 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4776)
  %t4777 = and i64 %t4776, -8
  %t4778 = inttoptr i64 %t4777 to ptr
  %t4779 = load i64, ptr %t4778
  %t4780 = inttoptr i64 %t4779 to ptr
  %t4781 = call fastcc i64%t4780(i64 %t4776, i64 4, i64 %a0, i64 %a1, i64 %t4775, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4782 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t4782)
  %t4783 = and i64 %t4782, -8
  %t4784 = inttoptr i64 %t4783 to ptr
  %t4785 = load i64, ptr %t4784
  %t4786 = inttoptr i64 %t4785 to ptr
  %t4787 = musttail call fastcc i64 %t4786(i64 %t4782, i64 4, i64 %a0, i64 %a1, i64 %t4781, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4787
else1656:
  %t4788 = or i64 %t4551, 936
  %t4789 = and i64 %t4788, 7
  %t4790 = icmp eq i64 %t4789, 0
  br i1 %t4790, label %fixfast1662, label %fixslow1663
fixfast1662:
  %t4791 = icmp eq i64 %t4551, 936
  %t4792 = select i1 %t4791, i64 257, i64 1
  br label %fixmerge1664
fixslow1663:
  %t4793 = call i64 @rt_num_eq(i64 %t4551, i64 936)
  br label %fixmerge1664
fixmerge1664:
  %t4794 = phi i64 [ %t4792, %fixfast1662 ], [ %t4793, %fixslow1663 ]
  %t4795 = icmp ne i64 %t4794, 1
  br i1 %t4795, label %then1665, label %else1666
then1665:
  %t4796 = or i64 %a2, 16
  %t4797 = and i64 %t4796, 7
  %t4798 = icmp eq i64 %t4797, 0
  br i1 %t4798, label %fixfast1668, label %fixslow1669
fixfast1668:
  %t4799 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t4800 = extractvalue {i64, i1} %t4799, 0
  %t4801 = extractvalue {i64, i1} %t4799, 1
  br i1 %t4801, label %fixslow1669, label %fixmerge1670
fixslow1669:
  %t4802 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge1670
fixmerge1670:
  %t4803 = phi i64 [ %t4800, %fixfast1668 ], [ %t4802, %fixslow1669 ]
  %t4804 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t4804)
  %t4805 = and i64 %t4804, -8
  %t4806 = inttoptr i64 %t4805 to ptr
  %t4807 = load i64, ptr %t4806
  %t4808 = inttoptr i64 %t4807 to ptr
  %t4809 = call fastcc i64%t4808(i64 %t4804, i64 3, i64 %a0, i64 %a1, i64 %t4803, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4810 = icmp ne i64 %t4809, 1
  br i1 %t4810, label %then1671, label %else1672
then1671:
  %t4811 = or i64 %a2, 8
  %t4812 = and i64 %t4811, 7
  %t4813 = icmp eq i64 %t4812, 0
  br i1 %t4813, label %fixfast1674, label %fixslow1675
fixfast1674:
  %t4814 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4815 = extractvalue {i64, i1} %t4814, 0
  %t4816 = extractvalue {i64, i1} %t4814, 1
  br i1 %t4816, label %fixslow1675, label %fixmerge1676
fixslow1675:
  %t4817 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1676
fixmerge1676:
  %t4818 = phi i64 [ %t4815, %fixfast1674 ], [ %t4817, %fixslow1675 ]
  %t4819 = call i64 @rt_string_ref(i64 %t4809, i64 %t4818)
  %t4820 = call i64 @rt_char_to_integer(i64 %t4819)
  %t4821 = or i64 %t4820, 448
  %t4822 = and i64 %t4821, 7
  %t4823 = icmp eq i64 %t4822, 0
  br i1 %t4823, label %fixfast1677, label %fixslow1678
fixfast1677:
  %t4824 = icmp eq i64 %t4820, 448
  %t4825 = select i1 %t4824, i64 257, i64 1
  br label %fixmerge1679
fixslow1678:
  %t4826 = call i64 @rt_num_eq(i64 %t4820, i64 448)
  br label %fixmerge1679
fixmerge1679:
  %t4827 = phi i64 [ %t4825, %fixfast1677 ], [ %t4826, %fixslow1678 ]
  %t4828 = icmp ne i64 %t4827, 1
  br i1 %t4828, label %then1680, label %else1681
then1680:
  %t4829 = or i64 %a2, 16
  %t4830 = and i64 %t4829, 7
  %t4831 = icmp eq i64 %t4830, 0
  br i1 %t4831, label %fixfast1683, label %fixslow1684
fixfast1683:
  %t4832 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t4833 = extractvalue {i64, i1} %t4832, 0
  %t4834 = extractvalue {i64, i1} %t4832, 1
  br i1 %t4834, label %fixslow1684, label %fixmerge1685
fixslow1684:
  %t4835 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge1685
fixmerge1685:
  %t4836 = phi i64 [ %t4833, %fixfast1683 ], [ %t4835, %fixslow1684 ]
  %t4837 = call i64 @rt_string_ref(i64 %t4809, i64 %t4836)
  %t4838 = call i64 @rt_char_to_integer(i64 %t4837)
  %t4839 = or i64 %t4838, 320
  %t4840 = and i64 %t4839, 7
  %t4841 = icmp eq i64 %t4840, 0
  br i1 %t4841, label %fixfast1686, label %fixslow1687
fixfast1686:
  %t4842 = icmp eq i64 %t4838, 320
  %t4843 = select i1 %t4842, i64 257, i64 1
  br label %fixmerge1688
fixslow1687:
  %t4844 = call i64 @rt_num_eq(i64 %t4838, i64 320)
  br label %fixmerge1688
fixmerge1688:
  %t4845 = phi i64 [ %t4843, %fixfast1686 ], [ %t4844, %fixslow1687 ]
  br label %merge1682
else1681:
  br label %merge1682
merge1682:
  %t4846 = phi i64 [ %t4845, %fixmerge1688 ], [ 1, %else1681 ]
  br label %merge1673
else1672:
  br label %merge1673
merge1673:
  %t4847 = phi i64 [ %t4846, %merge1682 ], [ 1, %else1672 ]
  br label %merge1667
else1666:
  br label %merge1667
merge1667:
  %t4848 = phi i64 [ %t4847, %merge1673 ], [ 1, %else1666 ]
  %t4849 = icmp ne i64 %t4848, 1
  br i1 %t4849, label %then1689, label %else1690
then1689:
  %t4850 = or i64 %a2, 24
  %t4851 = and i64 %t4850, 7
  %t4852 = icmp eq i64 %t4851, 0
  br i1 %t4852, label %fixfast1691, label %fixslow1692
fixfast1691:
  %t4853 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 24)
  %t4854 = extractvalue {i64, i1} %t4853, 0
  %t4855 = extractvalue {i64, i1} %t4853, 1
  br i1 %t4855, label %fixslow1692, label %fixmerge1693
fixslow1692:
  %t4856 = call i64 @rt_add(i64 %a2, i64 24)
  br label %fixmerge1693
fixmerge1693:
  %t4857 = phi i64 [ %t4854, %fixfast1691 ], [ %t4856, %fixslow1692 ]
  %t4858 = or i64 %a2, 8
  %t4859 = and i64 %t4858, 7
  %t4860 = icmp eq i64 %t4859, 0
  br i1 %t4860, label %fixfast1694, label %fixslow1695
fixfast1694:
  %t4861 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4862 = extractvalue {i64, i1} %t4861, 0
  %t4863 = extractvalue {i64, i1} %t4861, 1
  br i1 %t4863, label %fixslow1695, label %fixmerge1696
fixslow1695:
  %t4864 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1696
fixmerge1696:
  %t4865 = phi i64 [ %t4862, %fixfast1694 ], [ %t4864, %fixslow1695 ]
  %t4866 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t4866)
  %t4867 = and i64 %t4866, -8
  %t4868 = inttoptr i64 %t4867 to ptr
  %t4869 = load i64, ptr %t4868
  %t4870 = inttoptr i64 %t4869 to ptr
  %t4871 = call fastcc i64%t4870(i64 %t4866, i64 6, i64 %a0, i64 %a1, i64 %t4857, i64 2, i64 %a3, i64 %t4865, i64 0, i64 0, ptr null)
  %t4872 = call i64 @rt_cdr(i64 %t4871)
  %t4873 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4873)
  %t4874 = and i64 %t4873, -8
  %t4875 = inttoptr i64 %t4874 to ptr
  %t4876 = load i64, ptr %t4875
  %t4877 = inttoptr i64 %t4876 to ptr
  %t4878 = call fastcc i64%t4877(i64 %t4873, i64 1, i64 %t4872, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4879 = icmp ne i64 %t4878, 1
  br i1 %t4879, label %then1697, label %else1698
then1697:
  ret i64 %t4871
else1698:
  %t4880 = call i64 @rt_car(i64 %t4871)
  %t4881 = load i64, ptr @"emit.internal:list->bytevector"
  call void @rt_check_callable(i64 %t4881)
  %t4882 = and i64 %t4881, -8
  %t4883 = inttoptr i64 %t4882 to ptr
  %t4884 = load i64, ptr %t4883
  %t4885 = inttoptr i64 %t4884 to ptr
  %t4886 = call fastcc i64%t4885(i64 %t4881, i64 1, i64 %t4880, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4887 = call i64 @rt_cdr(i64 %t4871)
  %t4888 = call i64 @rt_cons(i64 %t4886, i64 %t4887)
  ret i64 %t4888
else1690:
  %t4889 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t4889)
  %t4890 = and i64 %t4889, -8
  %t4891 = inttoptr i64 %t4890 to ptr
  %t4892 = load i64, ptr %t4891
  %t4893 = inttoptr i64 %t4892 to ptr
  %t4894 = call fastcc i64%t4893(i64 %t4889, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4895 = load i64, ptr @"emit.internal:rd-latest"
  call void @rt_check_callable(i64 %t4895)
  %t4896 = and i64 %t4895, -8
  %t4897 = inttoptr i64 %t4896 to ptr
  %t4898 = load i64, ptr %t4897
  %t4899 = inttoptr i64 %t4898 to ptr
  %t4900 = call fastcc i64%t4899(i64 %t4895, i64 2, i64 %a0, i64 %t4894, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4901 = or i64 %a2, 8
  %t4902 = and i64 %t4901, 7
  %t4903 = icmp eq i64 %t4902, 0
  br i1 %t4903, label %fixfast1699, label %fixslow1700
fixfast1699:
  %t4904 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4905 = extractvalue {i64, i1} %t4904, 0
  %t4906 = extractvalue {i64, i1} %t4904, 1
  br i1 %t4906, label %fixslow1700, label %fixmerge1701
fixslow1700:
  %t4907 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1701
fixmerge1701:
  %t4908 = phi i64 [ %t4905, %fixfast1699 ], [ %t4907, %fixslow1700 ]
  %t4909 = call i64 @rt_substring(i64 %t4900, i64 %t4908, i64 %t4894)
  %t4910 = load i64, ptr @"emit.internal:rd-number"
  call void @rt_check_callable(i64 %t4910)
  %t4911 = and i64 %t4910, -8
  %t4912 = inttoptr i64 %t4911 to ptr
  %t4913 = load i64, ptr %t4912
  %t4914 = inttoptr i64 %t4913 to ptr
  %t4915 = call fastcc i64%t4914(i64 %t4910, i64 2, i64 %t4909, i64 80, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4916 = load i64, ptr @"emit.internal:rd-number-reason?"
  call void @rt_check_callable(i64 %t4916)
  %t4917 = and i64 %t4916, -8
  %t4918 = inttoptr i64 %t4917 to ptr
  %t4919 = load i64, ptr %t4918
  %t4920 = inttoptr i64 %t4919 to ptr
  %t4921 = call fastcc i64%t4920(i64 %t4916, i64 1, i64 %t4915, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4922 = icmp ne i64 %t4921, 1
  br i1 %t4922, label %then1702, label %else1703
then1702:
  %t4923 = or i64 %a2, 8
  %t4924 = and i64 %t4923, 7
  %t4925 = icmp eq i64 %t4924, 0
  br i1 %t4925, label %fixfast1704, label %fixslow1705
fixfast1704:
  %t4926 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4927 = extractvalue {i64, i1} %t4926, 0
  %t4928 = extractvalue {i64, i1} %t4926, 1
  br i1 %t4928, label %fixslow1705, label %fixmerge1706
fixslow1705:
  %t4929 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1706
fixmerge1706:
  %t4930 = phi i64 [ %t4927, %fixfast1704 ], [ %t4929, %fixslow1705 ]
  %t4931 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4931)
  %t4932 = and i64 %t4931, -8
  %t4933 = inttoptr i64 %t4932 to ptr
  %t4934 = load i64, ptr %t4933
  %t4935 = inttoptr i64 %t4934 to ptr
  %t4936 = musttail call fastcc i64 %t4935(i64 %t4931, i64 2, i64 %t4915, i64 %t4930, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4936
else1703:
  %t4937 = call i64 @rt_cons(i64 %t4915, i64 %t4894)
  ret i64 %t4937
}

define fastcc i64 @"emit.internal:code:rd-char-name"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4941 = icmp eq i64 %argc, 1
  br i1 %t4941, label %argok1708, label %arityerr1707
arityerr1707:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.269)
  unreachable
argok1708:
  %t4942 = ptrtoint ptr @.str.obj.271 to i64
  %t4943 = or i64 %t4942, 7
  %t4944 = call i64 @rt_string_eq(i64 %a0, i64 %t4943)
  %t4945 = icmp ne i64 %t4944, 1
  br i1 %t4945, label %then1709, label %else1710
then1709:
  %t4946 = call i64 @rt_integer_to_char(i64 56)
  ret i64 %t4946
else1710:
  %t4947 = ptrtoint ptr @.str.obj.273 to i64
  %t4948 = or i64 %t4947, 7
  %t4949 = call i64 @rt_string_eq(i64 %a0, i64 %t4948)
  %t4950 = icmp ne i64 %t4949, 1
  br i1 %t4950, label %then1711, label %else1712
then1711:
  %t4951 = call i64 @rt_integer_to_char(i64 64)
  ret i64 %t4951
else1712:
  %t4952 = ptrtoint ptr @.str.obj.275 to i64
  %t4953 = or i64 %t4952, 7
  %t4954 = call i64 @rt_string_eq(i64 %a0, i64 %t4953)
  %t4955 = icmp ne i64 %t4954, 1
  br i1 %t4955, label %then1713, label %else1714
then1713:
  %t4956 = call i64 @rt_integer_to_char(i64 1016)
  ret i64 %t4956
else1714:
  %t4957 = ptrtoint ptr @.str.obj.277 to i64
  %t4958 = or i64 %t4957, 7
  %t4959 = call i64 @rt_string_eq(i64 %a0, i64 %t4958)
  %t4960 = icmp ne i64 %t4959, 1
  br i1 %t4960, label %then1715, label %else1716
then1715:
  %t4961 = call i64 @rt_integer_to_char(i64 216)
  ret i64 %t4961
else1716:
  %t4962 = ptrtoint ptr @.str.obj.279 to i64
  %t4963 = or i64 %t4962, 7
  %t4964 = call i64 @rt_string_eq(i64 %a0, i64 %t4963)
  %t4965 = icmp ne i64 %t4964, 1
  br i1 %t4965, label %then1717, label %else1718
then1717:
  %t4966 = call i64 @rt_integer_to_char(i64 80)
  ret i64 %t4966
else1718:
  %t4967 = ptrtoint ptr @.str.obj.281 to i64
  %t4968 = or i64 %t4967, 7
  %t4969 = call i64 @rt_string_eq(i64 %a0, i64 %t4968)
  %t4970 = icmp ne i64 %t4969, 1
  br i1 %t4970, label %then1719, label %else1720
then1719:
  %t4971 = call i64 @rt_integer_to_char(i64 0)
  ret i64 %t4971
else1720:
  %t4972 = ptrtoint ptr @.str.obj.283 to i64
  %t4973 = or i64 %t4972, 7
  %t4974 = call i64 @rt_string_eq(i64 %a0, i64 %t4973)
  %t4975 = icmp ne i64 %t4974, 1
  br i1 %t4975, label %then1721, label %else1722
then1721:
  %t4976 = call i64 @rt_integer_to_char(i64 104)
  ret i64 %t4976
else1722:
  %t4977 = ptrtoint ptr @.str.obj.285 to i64
  %t4978 = or i64 %t4977, 7
  %t4979 = call i64 @rt_string_eq(i64 %a0, i64 %t4978)
  %t4980 = icmp ne i64 %t4979, 1
  br i1 %t4980, label %then1723, label %else1724
then1723:
  %t4981 = call i64 @rt_integer_to_char(i64 256)
  ret i64 %t4981
else1724:
  %t4982 = ptrtoint ptr @.str.obj.287 to i64
  %t4983 = or i64 %t4982, 7
  %t4984 = call i64 @rt_string_eq(i64 %a0, i64 %t4983)
  %t4985 = icmp ne i64 %t4984, 1
  br i1 %t4985, label %then1725, label %else1726
then1725:
  %t4986 = call i64 @rt_integer_to_char(i64 72)
  ret i64 %t4986
else1726:
  %t4987 = ptrtoint ptr @.str.obj.289 to i64
  %t4988 = or i64 %t4987, 7
  %t4989 = call i64 @rt_string_eq(i64 %a0, i64 %t4988)
  %t4990 = icmp ne i64 %t4989, 1
  br i1 %t4990, label %then1727, label %else1728
then1727:
  %t4991 = call i64 @rt_integer_to_char(i64 0)
  ret i64 %t4991
else1728:
  %t4992 = ptrtoint ptr @.str.obj.291 to i64
  %t4993 = or i64 %t4992, 7
  %t4994 = call i64 @rt_string_eq(i64 %a0, i64 %t4993)
  %t4995 = icmp ne i64 %t4994, 1
  br i1 %t4995, label %then1729, label %else1730
then1729:
  %t4996 = call i64 @rt_integer_to_char(i64 216)
  ret i64 %t4996
else1730:
  %t4997 = ptrtoint ptr @.str.obj.293 to i64
  %t4998 = or i64 %t4997, 7
  %t4999 = call i64 @rt_string_eq(i64 %a0, i64 %t4998)
  %t5000 = icmp ne i64 %t4999, 1
  br i1 %t5000, label %then1731, label %else1732
then1731:
  %t5001 = call i64 @rt_integer_to_char(i64 216)
  ret i64 %t5001
else1732:
  %t5002 = ptrtoint ptr @.str.obj.295 to i64
  %t5003 = or i64 %t5002, 7
  %t5004 = call i64 @rt_string_eq(i64 %a0, i64 %t5003)
  %t5005 = icmp ne i64 %t5004, 1
  br i1 %t5005, label %then1733, label %else1734
then1733:
  %t5006 = call i64 @rt_integer_to_char(i64 96)
  ret i64 %t5006
else1734:
  ret i64 1
}

define fastcc i64 @"emit.internal:code_1323"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5010 = icmp eq i64 %argc, 2
  br i1 %t5010, label %argok1736, label %arityerr1735
arityerr1735:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.297)
  unreachable
argok1736:
  %t5011 = call i64 @rt_flonum_p(i64 %a1)
  %t5012 = icmp ne i64 %t5011, 1
  br i1 %t5012, label %loopinit1737, label %loopgeneric1739
loopinit1737:
  %t5016 = and i64 %a1, -8
  %t5017 = inttoptr i64 %t5016 to ptr
  %t5018 = getelementptr i64, ptr %t5017, i64 1
  %t5019 = load double, ptr %t5018
  br label %floloop1738
floloop1738:
  %t5013 = phi i64 [ %a0, %loopinit1737 ], [ %t5051, %looparithdone1763 ]
  %t5014 = phi double [ %t5019, %loopinit1737 ], [ %t5097, %looparithdone1763 ]
  %t5015 = phi i64 [ %a1, %loopinit1737 ], [ 0, %looparithdone1763 ]
  %t5020 = and i64 %self, -8
  %t5021 = inttoptr i64 %t5020 to ptr
  %t5022 = getelementptr i64, ptr %t5021, i64 1
  %t5023 = load i64, ptr %t5022
  %t5024 = or i64 %t5013, %t5023
  %t5025 = and i64 %t5024, 7
  %t5026 = icmp eq i64 %t5025, 0
  br i1 %t5026, label %fixfast1740, label %fixslow1741
fixfast1740:
  %t5027 = icmp slt i64 %t5013, %t5023
  %t5028 = select i1 %t5027, i64 257, i64 1
  br label %fixmerge1742
fixslow1741:
  %t5029 = call i64 @rt_lt(i64 %t5013, i64 %t5023)
  br label %fixmerge1742
fixmerge1742:
  %t5030 = phi i64 [ %t5028, %fixfast1740 ], [ %t5029, %fixslow1741 ]
  %t5031 = icmp ne i64 %t5030, 1
  br i1 %t5031, label %then1743, label %else1744
then1743:
  %t5032 = and i64 %self, -8
  %t5033 = inttoptr i64 %t5032 to ptr
  %t5034 = getelementptr i64, ptr %t5033, i64 2
  %t5035 = load i64, ptr %t5034
  %t5036 = call i64 @rt_string_ref(i64 %t5035, i64 %t5013)
  %t5037 = load i64, ptr @"emit.internal:rd-hex-digit?"
  call void @rt_check_callable(i64 %t5037)
  %t5038 = and i64 %t5037, -8
  %t5039 = inttoptr i64 %t5038 to ptr
  %t5040 = load i64, ptr %t5039
  %t5041 = inttoptr i64 %t5040 to ptr
  %t5042 = call fastcc i64%t5041(i64 %t5037, i64 1, i64 %t5036, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5043 = icmp ne i64 %t5042, 1
  br i1 %t5043, label %then1745, label %else1746
then1745:
  %t5044 = or i64 %t5013, 8
  %t5045 = and i64 %t5044, 7
  %t5046 = icmp eq i64 %t5045, 0
  br i1 %t5046, label %fixfast1747, label %fixslow1748
fixfast1747:
  %t5047 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5013, i64 8)
  %t5048 = extractvalue {i64, i1} %t5047, 0
  %t5049 = extractvalue {i64, i1} %t5047, 1
  br i1 %t5049, label %fixslow1748, label %fixmerge1749
fixslow1748:
  %t5050 = call i64 @rt_add(i64 %t5013, i64 8)
  br label %fixmerge1749
fixmerge1749:
  %t5051 = phi i64 [ %t5048, %fixfast1747 ], [ %t5050, %fixslow1748 ]
  %t5052 = call i64 @rt_flonum_p(i64 128)
  %t5053 = icmp ne i64 %t5052, 1
  br i1 %t5053, label %loopoperandflo1750, label %loopoperandtag1751
loopoperandflo1750:
  %t5054 = and i64 128, -8
  %t5055 = inttoptr i64 %t5054 to ptr
  %t5056 = getelementptr i64, ptr %t5055, i64 1
  %t5057 = load double, ptr %t5056
  br label %looparith1754
loopoperandtag1751:
  %t5058 = and i64 128, 7
  %t5059 = icmp eq i64 %t5058, 0
  br i1 %t5059, label %loopoperandfix1752, label %loopoperandslow1753
loopoperandfix1752:
  %t5060 = ashr i64 128, 3
  %t5061 = sitofp i64 %t5060 to double
  br label %looparith1754
looparith1754:
  %t5062 = phi double [ %t5057, %loopoperandflo1750 ], [ %t5061, %loopoperandfix1752 ]
  %t5063 = fmul double %t5014, %t5062
  br label %looparithdone1755
loopoperandslow1753:
  %t5064 = icmp eq i64 %t5015, 0
  br i1 %t5064, label %loopbox1756, label %loopboxed1757
loopbox1756:
  %t5065 = call i64 @rt_make_flonum(double %t5014)
  br label %loopboxed1757
loopboxed1757:
  %t5066 = phi i64 [ %t5015, %loopoperandslow1753 ], [ %t5065, %loopbox1756 ]
  %t5067 = call i64 @rt_mul(i64 %t5066, i64 128)
  %t5068 = and i64 %t5067, -8
  %t5069 = inttoptr i64 %t5068 to ptr
  %t5070 = getelementptr i64, ptr %t5069, i64 1
  %t5071 = load double, ptr %t5070
  br label %looparithdone1755
looparithdone1755:
  %t5072 = phi double [ %t5063, %looparith1754 ], [ %t5071, %loopboxed1757 ]
  %t5073 = load i64, ptr @"emit.internal:rd-hex-digit"
  call void @rt_check_callable(i64 %t5073)
  %t5074 = and i64 %t5073, -8
  %t5075 = inttoptr i64 %t5074 to ptr
  %t5076 = load i64, ptr %t5075
  %t5077 = inttoptr i64 %t5076 to ptr
  %t5078 = call fastcc i64%t5077(i64 %t5073, i64 1, i64 %t5036, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5079 = call i64 @rt_flonum_p(i64 %t5078)
  %t5080 = icmp ne i64 %t5079, 1
  br i1 %t5080, label %loopoperandflo1758, label %loopoperandtag1759
loopoperandflo1758:
  %t5081 = and i64 %t5078, -8
  %t5082 = inttoptr i64 %t5081 to ptr
  %t5083 = getelementptr i64, ptr %t5082, i64 1
  %t5084 = load double, ptr %t5083
  br label %looparith1762
loopoperandtag1759:
  %t5085 = and i64 %t5078, 7
  %t5086 = icmp eq i64 %t5085, 0
  br i1 %t5086, label %loopoperandfix1760, label %loopoperandslow1761
loopoperandfix1760:
  %t5087 = ashr i64 %t5078, 3
  %t5088 = sitofp i64 %t5087 to double
  br label %looparith1762
looparith1762:
  %t5089 = phi double [ %t5084, %loopoperandflo1758 ], [ %t5088, %loopoperandfix1760 ]
  %t5090 = fadd double %t5072, %t5089
  br label %looparithdone1763
loopoperandslow1761:
  %t5091 = call i64 @rt_make_flonum(double %t5072)
  %t5092 = call i64 @rt_add(i64 %t5091, i64 %t5078)
  %t5093 = and i64 %t5092, -8
  %t5094 = inttoptr i64 %t5093 to ptr
  %t5095 = getelementptr i64, ptr %t5094, i64 1
  %t5096 = load double, ptr %t5095
  br label %looparithdone1763
looparithdone1763:
  %t5097 = phi double [ %t5090, %looparith1762 ], [ %t5096, %loopoperandslow1761 ]
  br label %floloop1738
else1746:
  ret i64 1
else1744:
  %t5098 = icmp eq i64 %t5015, 0
  br i1 %t5098, label %loopbox1764, label %loopboxed1765
loopbox1764:
  %t5099 = call i64 @rt_make_flonum(double %t5014)
  br label %loopboxed1765
loopboxed1765:
  %t5100 = phi i64 [ %t5015, %else1744 ], [ %t5099, %loopbox1764 ]
  ret i64 %t5100
loopgeneric1739:
  %t5101 = and i64 %self, -8
  %t5102 = inttoptr i64 %t5101 to ptr
  %t5103 = getelementptr i64, ptr %t5102, i64 1
  %t5104 = load i64, ptr %t5103
  %t5105 = or i64 %a0, %t5104
  %t5106 = and i64 %t5105, 7
  %t5107 = icmp eq i64 %t5106, 0
  br i1 %t5107, label %fixfast1766, label %fixslow1767
fixfast1766:
  %t5108 = icmp slt i64 %a0, %t5104
  %t5109 = select i1 %t5108, i64 257, i64 1
  br label %fixmerge1768
fixslow1767:
  %t5110 = call i64 @rt_lt(i64 %a0, i64 %t5104)
  br label %fixmerge1768
fixmerge1768:
  %t5111 = phi i64 [ %t5109, %fixfast1766 ], [ %t5110, %fixslow1767 ]
  %t5112 = icmp ne i64 %t5111, 1
  br i1 %t5112, label %then1769, label %else1770
then1769:
  %t5113 = and i64 %self, -8
  %t5114 = inttoptr i64 %t5113 to ptr
  %t5115 = getelementptr i64, ptr %t5114, i64 2
  %t5116 = load i64, ptr %t5115
  %t5117 = call i64 @rt_string_ref(i64 %t5116, i64 %a0)
  %t5118 = load i64, ptr @"emit.internal:rd-hex-digit?"
  call void @rt_check_callable(i64 %t5118)
  %t5119 = and i64 %t5118, -8
  %t5120 = inttoptr i64 %t5119 to ptr
  %t5121 = load i64, ptr %t5120
  %t5122 = inttoptr i64 %t5121 to ptr
  %t5123 = call fastcc i64%t5122(i64 %t5118, i64 1, i64 %t5117, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5124 = icmp ne i64 %t5123, 1
  br i1 %t5124, label %then1771, label %else1772
then1771:
  %t5125 = or i64 %a0, 8
  %t5126 = and i64 %t5125, 7
  %t5127 = icmp eq i64 %t5126, 0
  br i1 %t5127, label %fixfast1773, label %fixslow1774
fixfast1773:
  %t5128 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5129 = extractvalue {i64, i1} %t5128, 0
  %t5130 = extractvalue {i64, i1} %t5128, 1
  br i1 %t5130, label %fixslow1774, label %fixmerge1775
fixslow1774:
  %t5131 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1775
fixmerge1775:
  %t5132 = phi i64 [ %t5129, %fixfast1773 ], [ %t5131, %fixslow1774 ]
  %t5133 = or i64 %a1, 128
  %t5134 = and i64 %t5133, 7
  %t5135 = icmp eq i64 %t5134, 0
  br i1 %t5135, label %fixfast1776, label %fixslow1777
fixfast1776:
  %t5136 = ashr i64 %a1, 3
  %t5137 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t5136, i64 128)
  %t5138 = extractvalue {i64, i1} %t5137, 0
  %t5139 = extractvalue {i64, i1} %t5137, 1
  br i1 %t5139, label %fixslow1777, label %fixmerge1778
fixslow1777:
  %t5140 = call i64 @rt_mul(i64 %a1, i64 128)
  br label %fixmerge1778
fixmerge1778:
  %t5141 = phi i64 [ %t5138, %fixfast1776 ], [ %t5140, %fixslow1777 ]
  %t5142 = load i64, ptr @"emit.internal:rd-hex-digit"
  call void @rt_check_callable(i64 %t5142)
  %t5143 = and i64 %t5142, -8
  %t5144 = inttoptr i64 %t5143 to ptr
  %t5145 = load i64, ptr %t5144
  %t5146 = inttoptr i64 %t5145 to ptr
  %t5147 = call fastcc i64%t5146(i64 %t5142, i64 1, i64 %t5117, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5148 = or i64 %t5141, %t5147
  %t5149 = and i64 %t5148, 7
  %t5150 = icmp eq i64 %t5149, 0
  br i1 %t5150, label %fixfast1779, label %fixslow1780
fixfast1779:
  %t5151 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5141, i64 %t5147)
  %t5152 = extractvalue {i64, i1} %t5151, 0
  %t5153 = extractvalue {i64, i1} %t5151, 1
  br i1 %t5153, label %fixslow1780, label %fixmerge1781
fixslow1780:
  %t5154 = call i64 @rt_add(i64 %t5141, i64 %t5147)
  br label %fixmerge1781
fixmerge1781:
  %t5155 = phi i64 [ %t5152, %fixfast1779 ], [ %t5154, %fixslow1780 ]
  %t5156 = musttail call fastcc i64 @"emit.internal:code_1323"(i64 %self, i64 2, i64 %t5132, i64 %t5155, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5156
else1772:
  ret i64 1
else1770:
  ret i64 %a1
}

define fastcc i64 @"emit.internal:code:rd-char-hex"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5157 = icmp eq i64 %argc, 1
  br i1 %t5157, label %argok1783, label %arityerr1782
arityerr1782:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.299)
  unreachable
argok1783:
  %t5158 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t5159 = call i64 @rt_char_to_integer(i64 %t5158)
  %t5160 = or i64 %t5159, 960
  %t5161 = and i64 %t5160, 7
  %t5162 = icmp eq i64 %t5161, 0
  br i1 %t5162, label %fixfast1784, label %fixslow1785
fixfast1784:
  %t5163 = icmp eq i64 %t5159, 960
  %t5164 = select i1 %t5163, i64 257, i64 1
  br label %fixmerge1786
fixslow1785:
  %t5165 = call i64 @rt_num_eq(i64 %t5159, i64 960)
  br label %fixmerge1786
fixmerge1786:
  %t5166 = phi i64 [ %t5164, %fixfast1784 ], [ %t5165, %fixslow1785 ]
  %t5167 = icmp ne i64 %t5166, 1
  br i1 %t5167, label %then1787, label %else1788
then1787:
  %t5168 = call i64 @rt_string_length(i64 %a0)
  %t5169 = call ptr @rt_alloc_words(i64 4)
  %t5170 = ptrtoint ptr %t5169 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1323" to i64), ptr %t5169
  %t5171 = or i64 %t5170, 4
  %t5172 = getelementptr i64, ptr %t5169, i64 1
  store i64 %t5168, ptr %t5172
  %t5173 = getelementptr i64, ptr %t5169, i64 2
  store i64 %a0, ptr %t5173
  %t5174 = getelementptr i64, ptr %t5169, i64 3
  store i64 %t5171, ptr %t5174
  %t5175 = musttail call fastcc i64 @"emit.internal:code_1323"(i64 %t5171, i64 2, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5175
else1788:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5179 = icmp eq i64 %argc, 4
  br i1 %t5179, label %argok1790, label %arityerr1789
arityerr1789:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.301)
  unreachable
argok1790:
  %t5180 = or i64 %a2, 8
  %t5181 = and i64 %t5180, 7
  %t5182 = icmp eq i64 %t5181, 0
  br i1 %t5182, label %fixfast1791, label %fixslow1792
fixfast1791:
  %t5183 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5184 = extractvalue {i64, i1} %t5183, 0
  %t5185 = extractvalue {i64, i1} %t5183, 1
  br i1 %t5185, label %fixslow1792, label %fixmerge1793
fixslow1792:
  %t5186 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1793
fixmerge1793:
  %t5187 = phi i64 [ %t5184, %fixfast1791 ], [ %t5186, %fixslow1792 ]
  %t5188 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t5188)
  %t5189 = and i64 %t5188, -8
  %t5190 = inttoptr i64 %t5189 to ptr
  %t5191 = load i64, ptr %t5190
  %t5192 = inttoptr i64 %t5191 to ptr
  %t5193 = call fastcc i64%t5192(i64 %t5188, i64 3, i64 %a0, i64 %a1, i64 %t5187, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5194 = call i64 @rt_not(i64 %t5193)
  %t5195 = icmp ne i64 %t5194, 1
  br i1 %t5195, label %then1794, label %else1795
then1794:
  %t5196 = load i64, ptr @.sym.slot.257
  %t5197 = icmp eq i64 %t5196, 0
  br i1 %t5197, label %intern1796, label %interned1797
intern1796:
  %t5198 = call i64 @rt_intern(ptr @.str.sym.256)
  store i64 %t5198, ptr @.sym.slot.257
  br label %interned1797
interned1797:
  %t5199 = phi i64 [ %t5196, %then1794 ], [ %t5198, %intern1796 ]
  %t5200 = or i64 %a2, 8
  %t5201 = and i64 %t5200, 7
  %t5202 = icmp eq i64 %t5201, 0
  br i1 %t5202, label %fixfast1798, label %fixslow1799
fixfast1798:
  %t5203 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t5204 = extractvalue {i64, i1} %t5203, 0
  %t5205 = extractvalue {i64, i1} %t5203, 1
  br i1 %t5205, label %fixslow1799, label %fixmerge1800
fixslow1799:
  %t5206 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1800
fixmerge1800:
  %t5207 = phi i64 [ %t5204, %fixfast1798 ], [ %t5206, %fixslow1799 ]
  %t5208 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5208)
  %t5209 = and i64 %t5208, -8
  %t5210 = inttoptr i64 %t5209 to ptr
  %t5211 = load i64, ptr %t5210
  %t5212 = inttoptr i64 %t5211 to ptr
  %t5213 = musttail call fastcc i64 %t5212(i64 %t5208, i64 2, i64 %t5199, i64 %t5207, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5213
else1795:
  %t5214 = call i64 @rt_string_length(i64 %t5193)
  %t5215 = or i64 %a2, 8
  %t5216 = and i64 %t5215, 7
  %t5217 = icmp eq i64 %t5216, 0
  br i1 %t5217, label %fixfast1801, label %fixslow1802
fixfast1801:
  %t5218 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5219 = extractvalue {i64, i1} %t5218, 0
  %t5220 = extractvalue {i64, i1} %t5218, 1
  br i1 %t5220, label %fixslow1802, label %fixmerge1803
fixslow1802:
  %t5221 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1803
fixmerge1803:
  %t5222 = phi i64 [ %t5219, %fixfast1801 ], [ %t5221, %fixslow1802 ]
  %t5223 = or i64 %t5222, 8
  %t5224 = and i64 %t5223, 7
  %t5225 = icmp eq i64 %t5224, 0
  br i1 %t5225, label %fixfast1804, label %fixslow1805
fixfast1804:
  %t5226 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5222, i64 8)
  %t5227 = extractvalue {i64, i1} %t5226, 0
  %t5228 = extractvalue {i64, i1} %t5226, 1
  br i1 %t5228, label %fixslow1805, label %fixmerge1806
fixslow1805:
  %t5229 = call i64 @rt_add(i64 %t5222, i64 8)
  br label %fixmerge1806
fixmerge1806:
  %t5230 = phi i64 [ %t5227, %fixfast1804 ], [ %t5229, %fixslow1805 ]
  %t5231 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t5231)
  %t5232 = and i64 %t5231, -8
  %t5233 = inttoptr i64 %t5232 to ptr
  %t5234 = load i64, ptr %t5233
  %t5235 = inttoptr i64 %t5234 to ptr
  %t5236 = call fastcc i64%t5235(i64 %t5231, i64 3, i64 %t5193, i64 %t5214, i64 %t5230, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5237 = load i64, ptr @"emit.internal:rd-latest"
  call void @rt_check_callable(i64 %t5237)
  %t5238 = and i64 %t5237, -8
  %t5239 = inttoptr i64 %t5238 to ptr
  %t5240 = load i64, ptr %t5239
  %t5241 = inttoptr i64 %t5240 to ptr
  %t5242 = call fastcc i64%t5241(i64 %t5237, i64 2, i64 %t5193, i64 %t5236, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5243 = call i64 @rt_substring(i64 %t5242, i64 %t5222, i64 %t5236)
  %t5244 = call i64 @rt_string_length(i64 %t5243)
  %t5245 = or i64 %t5244, 8
  %t5246 = and i64 %t5245, 7
  %t5247 = icmp eq i64 %t5246, 0
  br i1 %t5247, label %fixfast1807, label %fixslow1808
fixfast1807:
  %t5248 = icmp eq i64 %t5244, 8
  %t5249 = select i1 %t5248, i64 257, i64 1
  br label %fixmerge1809
fixslow1808:
  %t5250 = call i64 @rt_num_eq(i64 %t5244, i64 8)
  br label %fixmerge1809
fixmerge1809:
  %t5251 = phi i64 [ %t5249, %fixfast1807 ], [ %t5250, %fixslow1808 ]
  %t5252 = icmp ne i64 %t5251, 1
  br i1 %t5252, label %then1810, label %else1811
then1810:
  %t5253 = call i64 @rt_string_ref(i64 %t5193, i64 %t5222)
  %t5254 = call i64 @rt_cons(i64 %t5253, i64 %t5236)
  ret i64 %t5254
else1811:
  %t5255 = load i64, ptr @"emit.internal:rd-fold?"
  call void @rt_check_callable(i64 %t5255)
  %t5256 = and i64 %t5255, -8
  %t5257 = inttoptr i64 %t5256 to ptr
  %t5258 = load i64, ptr %t5257
  %t5259 = inttoptr i64 %t5258 to ptr
  %t5260 = call fastcc i64%t5259(i64 %t5255, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5261 = icmp ne i64 %t5260, 1
  br i1 %t5261, label %then1812, label %else1813
then1812:
  %t5262 = load i64, ptr @"emit.internal:rd-fold-token"
  call void @rt_check_callable(i64 %t5262)
  %t5263 = and i64 %t5262, -8
  %t5264 = inttoptr i64 %t5263 to ptr
  %t5265 = load i64, ptr %t5264
  %t5266 = inttoptr i64 %t5265 to ptr
  %t5267 = call fastcc i64%t5266(i64 %t5262, i64 1, i64 %t5243, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1814
else1813:
  br label %merge1814
merge1814:
  %t5268 = phi i64 [ %t5267, %then1812 ], [ %t5243, %else1813 ]
  %t5269 = load i64, ptr @"emit.internal:rd-char-hex"
  call void @rt_check_callable(i64 %t5269)
  %t5270 = and i64 %t5269, -8
  %t5271 = inttoptr i64 %t5270 to ptr
  %t5272 = load i64, ptr %t5271
  %t5273 = inttoptr i64 %t5272 to ptr
  %t5274 = call fastcc i64%t5273(i64 %t5269, i64 1, i64 %t5268, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5275 = icmp ne i64 %t5274, 1
  br i1 %t5275, label %then1815, label %else1816
then1815:
  %t5276 = call i64 @rt_integer_to_char(i64 %t5274)
  %t5277 = call i64 @rt_cons(i64 %t5276, i64 %t5236)
  ret i64 %t5277
else1816:
  %t5278 = load i64, ptr @"emit.internal:rd-char-name"
  call void @rt_check_callable(i64 %t5278)
  %t5279 = and i64 %t5278, -8
  %t5280 = inttoptr i64 %t5279 to ptr
  %t5281 = load i64, ptr %t5280
  %t5282 = inttoptr i64 %t5281 to ptr
  %t5283 = call fastcc i64%t5282(i64 %t5278, i64 1, i64 %t5268, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5284 = icmp ne i64 %t5283, 1
  br i1 %t5284, label %then1817, label %else1818
then1817:
  %t5285 = call i64 @rt_cons(i64 %t5283, i64 %t5236)
  ret i64 %t5285
else1818:
  %t5286 = load i64, ptr @.sym.slot.303
  %t5287 = icmp eq i64 %t5286, 0
  br i1 %t5287, label %intern1819, label %interned1820
intern1819:
  %t5288 = call i64 @rt_intern(ptr @.str.sym.302)
  store i64 %t5288, ptr @.sym.slot.303
  br label %interned1820
interned1820:
  %t5289 = phi i64 [ %t5286, %else1818 ], [ %t5288, %intern1819 ]
  %t5290 = or i64 %a2, 8
  %t5291 = and i64 %t5290, 7
  %t5292 = icmp eq i64 %t5291, 0
  br i1 %t5292, label %fixfast1821, label %fixslow1822
fixfast1821:
  %t5293 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t5294 = extractvalue {i64, i1} %t5293, 0
  %t5295 = extractvalue {i64, i1} %t5293, 1
  br i1 %t5295, label %fixslow1822, label %fixmerge1823
fixslow1822:
  %t5296 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1823
fixmerge1823:
  %t5297 = phi i64 [ %t5294, %fixfast1821 ], [ %t5296, %fixslow1822 ]
  %t5298 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5298)
  %t5299 = and i64 %t5298, -8
  %t5300 = inttoptr i64 %t5299 to ptr
  %t5301 = load i64, ptr %t5300
  %t5302 = inttoptr i64 %t5301 to ptr
  %t5303 = musttail call fastcc i64 %t5302(i64 %t5298, i64 2, i64 %t5289, i64 %t5297, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5303
}

define fastcc i64 @"emit.internal:code_1365"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5307 = icmp eq i64 %argc, 4
  br i1 %t5307, label %argok1825, label %arityerr1824
arityerr1824:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.305)
  unreachable
argok1825:
  %t5308 = or i64 %a2, %a1
  %t5309 = and i64 %t5308, 7
  %t5310 = icmp eq i64 %t5309, 0
  br i1 %t5310, label %fixfast1826, label %fixslow1827
fixfast1826:
  %t5311 = icmp slt i64 %a2, %a1
  %t5312 = select i1 %t5311, i64 257, i64 1
  br label %fixmerge1828
fixslow1827:
  %t5313 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1828
fixmerge1828:
  %t5314 = phi i64 [ %t5312, %fixfast1826 ], [ %t5313, %fixslow1827 ]
  %t5315 = icmp ne i64 %t5314, 1
  br i1 %t5315, label %then1829, label %else1830
then1829:
  %t5316 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t5317 = call i64 @rt_char_to_integer(i64 %t5316)
  %t5318 = or i64 %t5317, 992
  %t5319 = and i64 %t5318, 7
  %t5320 = icmp eq i64 %t5319, 0
  br i1 %t5320, label %fixfast1831, label %fixslow1832
fixfast1831:
  %t5321 = icmp eq i64 %t5317, 992
  %t5322 = select i1 %t5321, i64 257, i64 1
  br label %fixmerge1833
fixslow1832:
  %t5323 = call i64 @rt_num_eq(i64 %t5317, i64 992)
  br label %fixmerge1833
fixmerge1833:
  %t5324 = phi i64 [ %t5322, %fixfast1831 ], [ %t5323, %fixslow1832 ]
  %t5325 = icmp ne i64 %t5324, 1
  br i1 %t5325, label %then1834, label %else1835
then1834:
  %t5326 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t5326)
  %t5327 = and i64 %t5326, -8
  %t5328 = inttoptr i64 %t5327 to ptr
  %t5329 = load i64, ptr %t5328
  %t5330 = inttoptr i64 %t5329 to ptr
  %t5331 = call fastcc i64%t5330(i64 %t5326, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5332 = call i64 @rt_list_to_string(i64 %t5331)
  %t5333 = call i64 @rt_string_to_symbol(i64 %t5332)
  %t5334 = or i64 %a2, 8
  %t5335 = and i64 %t5334, 7
  %t5336 = icmp eq i64 %t5335, 0
  br i1 %t5336, label %fixfast1836, label %fixslow1837
fixfast1836:
  %t5337 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5338 = extractvalue {i64, i1} %t5337, 0
  %t5339 = extractvalue {i64, i1} %t5337, 1
  br i1 %t5339, label %fixslow1837, label %fixmerge1838
fixslow1837:
  %t5340 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1838
fixmerge1838:
  %t5341 = phi i64 [ %t5338, %fixfast1836 ], [ %t5340, %fixslow1837 ]
  %t5342 = call i64 @rt_cons(i64 %t5333, i64 %t5341)
  ret i64 %t5342
else1835:
  %t5343 = or i64 %t5317, 736
  %t5344 = and i64 %t5343, 7
  %t5345 = icmp eq i64 %t5344, 0
  br i1 %t5345, label %fixfast1839, label %fixslow1840
fixfast1839:
  %t5346 = icmp eq i64 %t5317, 736
  %t5347 = select i1 %t5346, i64 257, i64 1
  br label %fixmerge1841
fixslow1840:
  %t5348 = call i64 @rt_num_eq(i64 %t5317, i64 736)
  br label %fixmerge1841
fixmerge1841:
  %t5349 = phi i64 [ %t5347, %fixfast1839 ], [ %t5348, %fixslow1840 ]
  %t5350 = icmp ne i64 %t5349, 1
  br i1 %t5350, label %then1842, label %else1843
then1842:
  %t5351 = or i64 %a2, 8
  %t5352 = and i64 %t5351, 7
  %t5353 = icmp eq i64 %t5352, 0
  br i1 %t5353, label %fixfast1844, label %fixslow1845
fixfast1844:
  %t5354 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5355 = extractvalue {i64, i1} %t5354, 0
  %t5356 = extractvalue {i64, i1} %t5354, 1
  br i1 %t5356, label %fixslow1845, label %fixmerge1846
fixslow1845:
  %t5357 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1846
fixmerge1846:
  %t5358 = phi i64 [ %t5355, %fixfast1844 ], [ %t5357, %fixslow1845 ]
  %t5359 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t5359)
  %t5360 = and i64 %t5359, -8
  %t5361 = inttoptr i64 %t5360 to ptr
  %t5362 = load i64, ptr %t5361
  %t5363 = inttoptr i64 %t5362 to ptr
  %t5364 = call fastcc i64%t5363(i64 %t5359, i64 3, i64 %a0, i64 %a1, i64 %t5358, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5365 = call i64 @rt_not(i64 %t5364)
  %t5366 = icmp ne i64 %t5365, 1
  br i1 %t5366, label %then1847, label %else1848
then1847:
  %t5367 = or i64 %a2, 8
  %t5368 = and i64 %t5367, 7
  %t5369 = icmp eq i64 %t5368, 0
  br i1 %t5369, label %fixfast1849, label %fixslow1850
fixfast1849:
  %t5370 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5371 = extractvalue {i64, i1} %t5370, 0
  %t5372 = extractvalue {i64, i1} %t5370, 1
  br i1 %t5372, label %fixslow1850, label %fixmerge1851
fixslow1850:
  %t5373 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1851
fixmerge1851:
  %t5374 = phi i64 [ %t5371, %fixfast1849 ], [ %t5373, %fixslow1850 ]
  %t5375 = call i64 @rt_cons(i64 %t5316, i64 %a3)
  %t5376 = musttail call fastcc i64 @"emit.internal:code_1365"(i64 %self, i64 4, i64 %a0, i64 %a1, i64 %t5374, i64 %t5375, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5376
else1848:
  %t5377 = or i64 %a2, 8
  %t5378 = and i64 %t5377, 7
  %t5379 = icmp eq i64 %t5378, 0
  br i1 %t5379, label %fixfast1852, label %fixslow1853
fixfast1852:
  %t5380 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5381 = extractvalue {i64, i1} %t5380, 0
  %t5382 = extractvalue {i64, i1} %t5380, 1
  br i1 %t5382, label %fixslow1853, label %fixmerge1854
fixslow1853:
  %t5383 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1854
fixmerge1854:
  %t5384 = phi i64 [ %t5381, %fixfast1852 ], [ %t5383, %fixslow1853 ]
  %t5385 = call i64 @rt_string_ref(i64 %t5364, i64 %t5384)
  %t5386 = call i64 @rt_string_length(i64 %t5364)
  %t5387 = call i64 @rt_char_to_integer(i64 %t5385)
  %t5388 = or i64 %t5387, 960
  %t5389 = and i64 %t5388, 7
  %t5390 = icmp eq i64 %t5389, 0
  br i1 %t5390, label %fixfast1855, label %fixslow1856
fixfast1855:
  %t5391 = icmp eq i64 %t5387, 960
  %t5392 = select i1 %t5391, i64 257, i64 1
  br label %fixmerge1857
fixslow1856:
  %t5393 = call i64 @rt_num_eq(i64 %t5387, i64 960)
  br label %fixmerge1857
fixmerge1857:
  %t5394 = phi i64 [ %t5392, %fixfast1855 ], [ %t5393, %fixslow1856 ]
  %t5395 = icmp ne i64 %t5394, 1
  br i1 %t5395, label %then1858, label %else1859
then1858:
  %t5396 = or i64 %a2, 16
  %t5397 = and i64 %t5396, 7
  %t5398 = icmp eq i64 %t5397, 0
  br i1 %t5398, label %fixfast1860, label %fixslow1861
fixfast1860:
  %t5399 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t5400 = extractvalue {i64, i1} %t5399, 0
  %t5401 = extractvalue {i64, i1} %t5399, 1
  br i1 %t5401, label %fixslow1861, label %fixmerge1862
fixslow1861:
  %t5402 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge1862
fixmerge1862:
  %t5403 = phi i64 [ %t5400, %fixfast1860 ], [ %t5402, %fixslow1861 ]
  %t5404 = load i64, ptr @"emit.internal:rd-hex"
  call void @rt_check_callable(i64 %t5404)
  %t5405 = and i64 %t5404, -8
  %t5406 = inttoptr i64 %t5405 to ptr
  %t5407 = load i64, ptr %t5406
  %t5408 = inttoptr i64 %t5407 to ptr
  %t5409 = call fastcc i64%t5408(i64 %t5404, i64 4, i64 %t5364, i64 %t5386, i64 %t5403, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5410 = call i64 @rt_cdr(i64 %t5409)
  %t5411 = call i64 @rt_car(i64 %t5409)
  %t5412 = call i64 @rt_integer_to_char(i64 %t5411)
  %t5413 = call i64 @rt_cons(i64 %t5412, i64 %a3)
  %t5414 = musttail call fastcc i64 @"emit.internal:code_1365"(i64 %self, i64 4, i64 %t5364, i64 %t5386, i64 %t5410, i64 %t5413, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5414
else1859:
  %t5415 = or i64 %a2, 16
  %t5416 = and i64 %t5415, 7
  %t5417 = icmp eq i64 %t5416, 0
  br i1 %t5417, label %fixfast1863, label %fixslow1864
fixfast1863:
  %t5418 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t5419 = extractvalue {i64, i1} %t5418, 0
  %t5420 = extractvalue {i64, i1} %t5418, 1
  br i1 %t5420, label %fixslow1864, label %fixmerge1865
fixslow1864:
  %t5421 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge1865
fixmerge1865:
  %t5422 = phi i64 [ %t5419, %fixfast1863 ], [ %t5421, %fixslow1864 ]
  %t5423 = load i64, ptr @"emit.internal:rd-str-esc"
  call void @rt_check_callable(i64 %t5423)
  %t5424 = and i64 %t5423, -8
  %t5425 = inttoptr i64 %t5424 to ptr
  %t5426 = load i64, ptr %t5425
  %t5427 = inttoptr i64 %t5426 to ptr
  %t5428 = call fastcc i64%t5427(i64 %t5423, i64 1, i64 %t5385, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5429 = call i64 @rt_cons(i64 %t5428, i64 %a3)
  %t5430 = musttail call fastcc i64 @"emit.internal:code_1365"(i64 %self, i64 4, i64 %t5364, i64 %t5386, i64 %t5422, i64 %t5429, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5430
else1843:
  %t5431 = or i64 %a2, 8
  %t5432 = and i64 %t5431, 7
  %t5433 = icmp eq i64 %t5432, 0
  br i1 %t5433, label %fixfast1866, label %fixslow1867
fixfast1866:
  %t5434 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5435 = extractvalue {i64, i1} %t5434, 0
  %t5436 = extractvalue {i64, i1} %t5434, 1
  br i1 %t5436, label %fixslow1867, label %fixmerge1868
fixslow1867:
  %t5437 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1868
fixmerge1868:
  %t5438 = phi i64 [ %t5435, %fixfast1866 ], [ %t5437, %fixslow1867 ]
  %t5439 = call i64 @rt_cons(i64 %t5316, i64 %a3)
  %t5440 = musttail call fastcc i64 @"emit.internal:code_1365"(i64 %self, i64 4, i64 %a0, i64 %a1, i64 %t5438, i64 %t5439, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5440
else1830:
  %t5441 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t5441)
  %t5442 = and i64 %t5441, -8
  %t5443 = inttoptr i64 %t5442 to ptr
  %t5444 = load i64, ptr %t5443
  %t5445 = inttoptr i64 %t5444 to ptr
  %t5446 = call fastcc i64%t5445(i64 %t5441, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5447 = icmp ne i64 %t5446, 1
  br i1 %t5447, label %then1869, label %else1870
then1869:
  %t5448 = call i64 @rt_string_length(i64 %t5446)
  %t5449 = musttail call fastcc i64 @"emit.internal:code_1365"(i64 %self, i64 4, i64 %t5446, i64 %t5448, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5449
else1870:
  %t5450 = load i64, ptr @.sym.slot.307
  %t5451 = icmp eq i64 %t5450, 0
  br i1 %t5451, label %intern1871, label %interned1872
intern1871:
  %t5452 = call i64 @rt_intern(ptr @.str.sym.306)
  store i64 %t5452, ptr @.sym.slot.307
  br label %interned1872
interned1872:
  %t5453 = phi i64 [ %t5450, %else1870 ], [ %t5452, %intern1871 ]
  %t5454 = and i64 %self, -8
  %t5455 = inttoptr i64 %t5454 to ptr
  %t5456 = getelementptr i64, ptr %t5455, i64 2
  %t5457 = load i64, ptr %t5456
  %t5458 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5458)
  %t5459 = and i64 %t5458, -8
  %t5460 = inttoptr i64 %t5459 to ptr
  %t5461 = load i64, ptr %t5460
  %t5462 = inttoptr i64 %t5461 to ptr
  %t5463 = musttail call fastcc i64 %t5462(i64 %t5458, i64 2, i64 %t5453, i64 %t5457, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5463
}

define fastcc i64 @"emit.internal:code:rd-bar"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5464 = icmp eq i64 %argc, 4
  br i1 %t5464, label %argok1874, label %arityerr1873
arityerr1873:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.309)
  unreachable
argok1874:
  %t5465 = call ptr @rt_alloc_words(i64 3)
  %t5466 = ptrtoint ptr %t5465 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1365" to i64), ptr %t5465
  %t5467 = or i64 %t5466, 4
  %t5468 = getelementptr i64, ptr %t5465, i64 1
  store i64 %t5467, ptr %t5468
  %t5469 = getelementptr i64, ptr %t5465, i64 2
  store i64 %a3, ptr %t5469
  %t5470 = musttail call fastcc i64 @"emit.internal:code_1365"(i64 %t5467, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5470
}

define fastcc i64 @"emit.internal:code:rd-quote"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5474 = icmp eq i64 %argc, 4
  br i1 %t5474, label %argok1876, label %arityerr1875
arityerr1875:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.311)
  unreachable
argok1876:
  %t5475 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5475)
  %t5476 = and i64 %t5475, -8
  %t5477 = inttoptr i64 %t5476 to ptr
  %t5478 = load i64, ptr %t5477
  %t5479 = inttoptr i64 %t5478 to ptr
  %t5480 = call fastcc i64%t5479(i64 %t5475, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5481 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5481)
  %t5482 = and i64 %t5481, -8
  %t5483 = inttoptr i64 %t5482 to ptr
  %t5484 = load i64, ptr %t5483
  %t5485 = inttoptr i64 %t5484 to ptr
  %t5486 = call fastcc i64%t5485(i64 %t5481, i64 4, i64 %a0, i64 %a1, i64 %t5480, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5487 = call i64 @rt_cdr(i64 %t5486)
  %t5488 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5488)
  %t5489 = and i64 %t5488, -8
  %t5490 = inttoptr i64 %t5489 to ptr
  %t5491 = load i64, ptr %t5490
  %t5492 = inttoptr i64 %t5491 to ptr
  %t5493 = call fastcc i64%t5492(i64 %t5488, i64 1, i64 %t5487, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5494 = icmp ne i64 %t5493, 1
  br i1 %t5494, label %then1877, label %else1878
then1877:
  ret i64 %t5486
else1878:
  %t5495 = load i64, ptr @.sym.slot.313
  %t5496 = icmp eq i64 %t5495, 0
  br i1 %t5496, label %intern1879, label %interned1880
intern1879:
  %t5497 = call i64 @rt_intern(ptr @.str.sym.312)
  store i64 %t5497, ptr @.sym.slot.313
  br label %interned1880
interned1880:
  %t5498 = phi i64 [ %t5495, %else1878 ], [ %t5497, %intern1879 ]
  %t5499 = call i64 @rt_car(i64 %t5486)
  %t5500 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5500)
  %t5501 = and i64 %t5500, -8
  %t5502 = inttoptr i64 %t5501 to ptr
  %t5503 = load i64, ptr %t5502
  %t5504 = inttoptr i64 %t5503 to ptr
  %t5505 = call fastcc i64%t5504(i64 %t5500, i64 2, i64 %t5498, i64 %t5499, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5506 = call i64 @rt_cdr(i64 %t5486)
  %t5507 = call i64 @rt_cons(i64 %t5505, i64 %t5506)
  ret i64 %t5507
}

define fastcc i64 @"emit.internal:code:rd-quasi"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5511 = icmp eq i64 %argc, 4
  br i1 %t5511, label %argok1882, label %arityerr1881
arityerr1881:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.315)
  unreachable
argok1882:
  %t5512 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5512)
  %t5513 = and i64 %t5512, -8
  %t5514 = inttoptr i64 %t5513 to ptr
  %t5515 = load i64, ptr %t5514
  %t5516 = inttoptr i64 %t5515 to ptr
  %t5517 = call fastcc i64%t5516(i64 %t5512, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5518 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5518)
  %t5519 = and i64 %t5518, -8
  %t5520 = inttoptr i64 %t5519 to ptr
  %t5521 = load i64, ptr %t5520
  %t5522 = inttoptr i64 %t5521 to ptr
  %t5523 = call fastcc i64%t5522(i64 %t5518, i64 4, i64 %a0, i64 %a1, i64 %t5517, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5524 = call i64 @rt_cdr(i64 %t5523)
  %t5525 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5525)
  %t5526 = and i64 %t5525, -8
  %t5527 = inttoptr i64 %t5526 to ptr
  %t5528 = load i64, ptr %t5527
  %t5529 = inttoptr i64 %t5528 to ptr
  %t5530 = call fastcc i64%t5529(i64 %t5525, i64 1, i64 %t5524, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5531 = icmp ne i64 %t5530, 1
  br i1 %t5531, label %then1883, label %else1884
then1883:
  ret i64 %t5523
else1884:
  %t5532 = load i64, ptr @.sym.slot.317
  %t5533 = icmp eq i64 %t5532, 0
  br i1 %t5533, label %intern1885, label %interned1886
intern1885:
  %t5534 = call i64 @rt_intern(ptr @.str.sym.316)
  store i64 %t5534, ptr @.sym.slot.317
  br label %interned1886
interned1886:
  %t5535 = phi i64 [ %t5532, %else1884 ], [ %t5534, %intern1885 ]
  %t5536 = call i64 @rt_car(i64 %t5523)
  %t5537 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5537)
  %t5538 = and i64 %t5537, -8
  %t5539 = inttoptr i64 %t5538 to ptr
  %t5540 = load i64, ptr %t5539
  %t5541 = inttoptr i64 %t5540 to ptr
  %t5542 = call fastcc i64%t5541(i64 %t5537, i64 2, i64 %t5535, i64 %t5536, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5543 = call i64 @rt_cdr(i64 %t5523)
  %t5544 = call i64 @rt_cons(i64 %t5542, i64 %t5543)
  ret i64 %t5544
}

define fastcc i64 @"emit.internal:code:rd-unquote"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5548 = icmp eq i64 %argc, 4
  br i1 %t5548, label %argok1888, label %arityerr1887
arityerr1887:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.319)
  unreachable
argok1888:
  %t5549 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t5549)
  %t5550 = and i64 %t5549, -8
  %t5551 = inttoptr i64 %t5550 to ptr
  %t5552 = load i64, ptr %t5551
  %t5553 = inttoptr i64 %t5552 to ptr
  %t5554 = call fastcc i64%t5553(i64 %t5549, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5555 = icmp ne i64 %t5554, 1
  br i1 %t5555, label %then1889, label %else1890
then1889:
  %t5556 = call i64 @rt_string_ref(i64 %t5554, i64 %a2)
  %t5557 = call i64 @rt_char_to_integer(i64 %t5556)
  %t5558 = or i64 %t5557, 512
  %t5559 = and i64 %t5558, 7
  %t5560 = icmp eq i64 %t5559, 0
  br i1 %t5560, label %fixfast1892, label %fixslow1893
fixfast1892:
  %t5561 = icmp eq i64 %t5557, 512
  %t5562 = select i1 %t5561, i64 257, i64 1
  br label %fixmerge1894
fixslow1893:
  %t5563 = call i64 @rt_num_eq(i64 %t5557, i64 512)
  br label %fixmerge1894
fixmerge1894:
  %t5564 = phi i64 [ %t5562, %fixfast1892 ], [ %t5563, %fixslow1893 ]
  br label %merge1891
else1890:
  br label %merge1891
merge1891:
  %t5565 = phi i64 [ %t5564, %fixmerge1894 ], [ 1, %else1890 ]
  %t5566 = icmp ne i64 %t5565, 1
  br i1 %t5566, label %then1895, label %else1896
then1895:
  %t5567 = or i64 %a2, 8
  %t5568 = and i64 %t5567, 7
  %t5569 = icmp eq i64 %t5568, 0
  br i1 %t5569, label %fixfast1897, label %fixslow1898
fixfast1897:
  %t5570 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5571 = extractvalue {i64, i1} %t5570, 0
  %t5572 = extractvalue {i64, i1} %t5570, 1
  br i1 %t5572, label %fixslow1898, label %fixmerge1899
fixslow1898:
  %t5573 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1899
fixmerge1899:
  %t5574 = phi i64 [ %t5571, %fixfast1897 ], [ %t5573, %fixslow1898 ]
  %t5575 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5575)
  %t5576 = and i64 %t5575, -8
  %t5577 = inttoptr i64 %t5576 to ptr
  %t5578 = load i64, ptr %t5577
  %t5579 = inttoptr i64 %t5578 to ptr
  %t5580 = call fastcc i64%t5579(i64 %t5575, i64 4, i64 %a0, i64 %a1, i64 %t5574, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5581 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5581)
  %t5582 = and i64 %t5581, -8
  %t5583 = inttoptr i64 %t5582 to ptr
  %t5584 = load i64, ptr %t5583
  %t5585 = inttoptr i64 %t5584 to ptr
  %t5586 = call fastcc i64%t5585(i64 %t5581, i64 4, i64 %a0, i64 %a1, i64 %t5580, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5587 = call i64 @rt_cdr(i64 %t5586)
  %t5588 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5588)
  %t5589 = and i64 %t5588, -8
  %t5590 = inttoptr i64 %t5589 to ptr
  %t5591 = load i64, ptr %t5590
  %t5592 = inttoptr i64 %t5591 to ptr
  %t5593 = call fastcc i64%t5592(i64 %t5588, i64 1, i64 %t5587, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5594 = icmp ne i64 %t5593, 1
  br i1 %t5594, label %then1900, label %else1901
then1900:
  ret i64 %t5586
else1901:
  %t5595 = load i64, ptr @.sym.slot.321
  %t5596 = icmp eq i64 %t5595, 0
  br i1 %t5596, label %intern1902, label %interned1903
intern1902:
  %t5597 = call i64 @rt_intern(ptr @.str.sym.320)
  store i64 %t5597, ptr @.sym.slot.321
  br label %interned1903
interned1903:
  %t5598 = phi i64 [ %t5595, %else1901 ], [ %t5597, %intern1902 ]
  %t5599 = call i64 @rt_car(i64 %t5586)
  %t5600 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5600)
  %t5601 = and i64 %t5600, -8
  %t5602 = inttoptr i64 %t5601 to ptr
  %t5603 = load i64, ptr %t5602
  %t5604 = inttoptr i64 %t5603 to ptr
  %t5605 = call fastcc i64%t5604(i64 %t5600, i64 2, i64 %t5598, i64 %t5599, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5606 = call i64 @rt_cdr(i64 %t5586)
  %t5607 = call i64 @rt_cons(i64 %t5605, i64 %t5606)
  ret i64 %t5607
else1896:
  %t5608 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5608)
  %t5609 = and i64 %t5608, -8
  %t5610 = inttoptr i64 %t5609 to ptr
  %t5611 = load i64, ptr %t5610
  %t5612 = inttoptr i64 %t5611 to ptr
  %t5613 = call fastcc i64%t5612(i64 %t5608, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5614 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5614)
  %t5615 = and i64 %t5614, -8
  %t5616 = inttoptr i64 %t5615 to ptr
  %t5617 = load i64, ptr %t5616
  %t5618 = inttoptr i64 %t5617 to ptr
  %t5619 = call fastcc i64%t5618(i64 %t5614, i64 4, i64 %a0, i64 %a1, i64 %t5613, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5620 = call i64 @rt_cdr(i64 %t5619)
  %t5621 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5621)
  %t5622 = and i64 %t5621, -8
  %t5623 = inttoptr i64 %t5622 to ptr
  %t5624 = load i64, ptr %t5623
  %t5625 = inttoptr i64 %t5624 to ptr
  %t5626 = call fastcc i64%t5625(i64 %t5621, i64 1, i64 %t5620, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5627 = icmp ne i64 %t5626, 1
  br i1 %t5627, label %then1904, label %else1905
then1904:
  ret i64 %t5619
else1905:
  %t5628 = load i64, ptr @.sym.slot.323
  %t5629 = icmp eq i64 %t5628, 0
  br i1 %t5629, label %intern1906, label %interned1907
intern1906:
  %t5630 = call i64 @rt_intern(ptr @.str.sym.322)
  store i64 %t5630, ptr @.sym.slot.323
  br label %interned1907
interned1907:
  %t5631 = phi i64 [ %t5628, %else1905 ], [ %t5630, %intern1906 ]
  %t5632 = call i64 @rt_car(i64 %t5619)
  %t5633 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5633)
  %t5634 = and i64 %t5633, -8
  %t5635 = inttoptr i64 %t5634 to ptr
  %t5636 = load i64, ptr %t5635
  %t5637 = inttoptr i64 %t5636 to ptr
  %t5638 = call fastcc i64%t5637(i64 %t5633, i64 2, i64 %t5631, i64 %t5632, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5639 = call i64 @rt_cdr(i64 %t5619)
  %t5640 = call i64 @rt_cons(i64 %t5638, i64 %t5639)
  ret i64 %t5640
}

define fastcc i64 @"emit.internal:code:rd-dot?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5644 = icmp eq i64 %argc, 3
  br i1 %t5644, label %argok1909, label %arityerr1908
arityerr1908:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.325)
  unreachable
argok1909:
  %t5645 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t5646 = call i64 @rt_char_to_integer(i64 %t5645)
  %t5647 = or i64 %t5646, 368
  %t5648 = and i64 %t5647, 7
  %t5649 = icmp eq i64 %t5648, 0
  br i1 %t5649, label %fixfast1910, label %fixslow1911
fixfast1910:
  %t5650 = icmp eq i64 %t5646, 368
  %t5651 = select i1 %t5650, i64 257, i64 1
  br label %fixmerge1912
fixslow1911:
  %t5652 = call i64 @rt_num_eq(i64 %t5646, i64 368)
  br label %fixmerge1912
fixmerge1912:
  %t5653 = phi i64 [ %t5651, %fixfast1910 ], [ %t5652, %fixslow1911 ]
  %t5654 = icmp ne i64 %t5653, 1
  br i1 %t5654, label %then1913, label %else1914
then1913:
  %t5655 = or i64 %a2, 8
  %t5656 = and i64 %t5655, 7
  %t5657 = icmp eq i64 %t5656, 0
  br i1 %t5657, label %fixfast1915, label %fixslow1916
fixfast1915:
  %t5658 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5659 = extractvalue {i64, i1} %t5658, 0
  %t5660 = extractvalue {i64, i1} %t5658, 1
  br i1 %t5660, label %fixslow1916, label %fixmerge1917
fixslow1916:
  %t5661 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1917
fixmerge1917:
  %t5662 = phi i64 [ %t5659, %fixfast1915 ], [ %t5661, %fixslow1916 ]
  %t5663 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t5663)
  %t5664 = and i64 %t5663, -8
  %t5665 = inttoptr i64 %t5664 to ptr
  %t5666 = load i64, ptr %t5665
  %t5667 = inttoptr i64 %t5666 to ptr
  %t5668 = call fastcc i64%t5667(i64 %t5663, i64 3, i64 %a0, i64 %a1, i64 %t5662, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5669 = or i64 %a2, 8
  %t5670 = and i64 %t5669, 7
  %t5671 = icmp eq i64 %t5670, 0
  br i1 %t5671, label %fixfast1918, label %fixslow1919
fixfast1918:
  %t5672 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5673 = extractvalue {i64, i1} %t5672, 0
  %t5674 = extractvalue {i64, i1} %t5672, 1
  br i1 %t5674, label %fixslow1919, label %fixmerge1920
fixslow1919:
  %t5675 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1920
fixmerge1920:
  %t5676 = phi i64 [ %t5673, %fixfast1918 ], [ %t5675, %fixslow1919 ]
  %t5677 = or i64 %t5668, %t5676
  %t5678 = and i64 %t5677, 7
  %t5679 = icmp eq i64 %t5678, 0
  br i1 %t5679, label %fixfast1921, label %fixslow1922
fixfast1921:
  %t5680 = icmp eq i64 %t5668, %t5676
  %t5681 = select i1 %t5680, i64 257, i64 1
  br label %fixmerge1923
fixslow1922:
  %t5682 = call i64 @rt_num_eq(i64 %t5668, i64 %t5676)
  br label %fixmerge1923
fixmerge1923:
  %t5683 = phi i64 [ %t5681, %fixfast1921 ], [ %t5682, %fixslow1922 ]
  ret i64 %t5683
else1914:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-append-reverse"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5687 = icmp eq i64 %argc, 2
  br i1 %t5687, label %argok1925, label %arityerr1924
arityerr1924:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.327)
  unreachable
argok1925:
  %t5688 = call i64 @rt_null_p(i64 %a0)
  %t5689 = icmp ne i64 %t5688, 1
  br i1 %t5689, label %then1926, label %else1927
then1926:
  ret i64 %a1
else1927:
  %t5690 = call i64 @rt_cdr(i64 %a0)
  %t5691 = call i64 @rt_car(i64 %a0)
  %t5692 = call i64 @rt_cons(i64 %t5691, i64 %a1)
  %t5693 = load i64, ptr @"emit.internal:rd-append-reverse"
  call void @rt_check_callable(i64 %t5693)
  %t5694 = and i64 %t5693, -8
  %t5695 = inttoptr i64 %t5694 to ptr
  %t5696 = load i64, ptr %t5695
  %t5697 = inttoptr i64 %t5696 to ptr
  %t5698 = musttail call fastcc i64 %t5697(i64 %t5693, i64 2, i64 %t5690, i64 %t5692, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5698
}

define fastcc i64 @"emit.internal:code:rd-datum-comment?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5702 = icmp eq i64 %argc, 3
  br i1 %t5702, label %argok1929, label %arityerr1928
arityerr1928:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.329)
  unreachable
argok1929:
  %t5703 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t5704 = call i64 @rt_char_to_integer(i64 %t5703)
  %t5705 = or i64 %t5704, 280
  %t5706 = and i64 %t5705, 7
  %t5707 = icmp eq i64 %t5706, 0
  br i1 %t5707, label %fixfast1930, label %fixslow1931
fixfast1930:
  %t5708 = icmp eq i64 %t5704, 280
  %t5709 = select i1 %t5708, i64 257, i64 1
  br label %fixmerge1932
fixslow1931:
  %t5710 = call i64 @rt_num_eq(i64 %t5704, i64 280)
  br label %fixmerge1932
fixmerge1932:
  %t5711 = phi i64 [ %t5709, %fixfast1930 ], [ %t5710, %fixslow1931 ]
  %t5712 = icmp ne i64 %t5711, 1
  br i1 %t5712, label %then1933, label %else1934
then1933:
  %t5713 = or i64 %a2, 8
  %t5714 = and i64 %t5713, 7
  %t5715 = icmp eq i64 %t5714, 0
  br i1 %t5715, label %fixfast1935, label %fixslow1936
fixfast1935:
  %t5716 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5717 = extractvalue {i64, i1} %t5716, 0
  %t5718 = extractvalue {i64, i1} %t5716, 1
  br i1 %t5718, label %fixslow1936, label %fixmerge1937
fixslow1936:
  %t5719 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1937
fixmerge1937:
  %t5720 = phi i64 [ %t5717, %fixfast1935 ], [ %t5719, %fixslow1936 ]
  %t5721 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t5721)
  %t5722 = and i64 %t5721, -8
  %t5723 = inttoptr i64 %t5722 to ptr
  %t5724 = load i64, ptr %t5723
  %t5725 = inttoptr i64 %t5724 to ptr
  %t5726 = call fastcc i64%t5725(i64 %t5721, i64 3, i64 %a0, i64 %a1, i64 %t5720, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5727 = icmp ne i64 %t5726, 1
  br i1 %t5727, label %then1938, label %else1939
then1938:
  %t5728 = or i64 %a2, 8
  %t5729 = and i64 %t5728, 7
  %t5730 = icmp eq i64 %t5729, 0
  br i1 %t5730, label %fixfast1940, label %fixslow1941
fixfast1940:
  %t5731 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5732 = extractvalue {i64, i1} %t5731, 0
  %t5733 = extractvalue {i64, i1} %t5731, 1
  br i1 %t5733, label %fixslow1941, label %fixmerge1942
fixslow1941:
  %t5734 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1942
fixmerge1942:
  %t5735 = phi i64 [ %t5732, %fixfast1940 ], [ %t5734, %fixslow1941 ]
  %t5736 = call i64 @rt_string_ref(i64 %t5726, i64 %t5735)
  %t5737 = call i64 @rt_char_to_integer(i64 %t5736)
  %t5738 = or i64 %t5737, 472
  %t5739 = and i64 %t5738, 7
  %t5740 = icmp eq i64 %t5739, 0
  br i1 %t5740, label %fixfast1943, label %fixslow1944
fixfast1943:
  %t5741 = icmp eq i64 %t5737, 472
  %t5742 = select i1 %t5741, i64 257, i64 1
  br label %fixmerge1945
fixslow1944:
  %t5743 = call i64 @rt_num_eq(i64 %t5737, i64 472)
  br label %fixmerge1945
fixmerge1945:
  %t5744 = phi i64 [ %t5742, %fixfast1943 ], [ %t5743, %fixslow1944 ]
  ret i64 %t5744
else1939:
  ret i64 1
else1934:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5748 = icmp eq i64 %argc, 6
  br i1 %t5748, label %argok1947, label %arityerr1946
arityerr1946:
  call void @rt_arity_error(i64 6, i64 %argc, ptr @.proc.331)
  unreachable
argok1947:
  %t5749 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5749)
  %t5750 = and i64 %t5749, -8
  %t5751 = inttoptr i64 %t5750 to ptr
  %t5752 = load i64, ptr %t5751
  %t5753 = inttoptr i64 %t5752 to ptr
  %t5754 = call fastcc i64%t5753(i64 %t5749, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a4, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5755 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5755)
  %t5756 = and i64 %t5755, -8
  %t5757 = inttoptr i64 %t5756 to ptr
  %t5758 = load i64, ptr %t5757
  %t5759 = inttoptr i64 %t5758 to ptr
  %t5760 = call fastcc i64%t5759(i64 %t5755, i64 1, i64 %t5754, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5761 = icmp ne i64 %t5760, 1
  br i1 %t5761, label %then1948, label %else1949
then1948:
  %t5762 = load i64, ptr @.sym.slot.333
  %t5763 = icmp eq i64 %t5762, 0
  br i1 %t5763, label %intern1950, label %interned1951
intern1950:
  %t5764 = call i64 @rt_intern(ptr @.str.sym.332)
  store i64 %t5764, ptr @.sym.slot.333
  br label %interned1951
interned1951:
  %t5765 = phi i64 [ %t5762, %then1948 ], [ %t5764, %intern1950 ]
  %t5766 = call i64 @rt_cons(i64 %t5765, i64 %t5754)
  ret i64 %t5766
else1949:
  %t5767 = or i64 %t5754, %a1
  %t5768 = and i64 %t5767, 7
  %t5769 = icmp eq i64 %t5768, 0
  br i1 %t5769, label %fixfast1952, label %fixslow1953
fixfast1952:
  %t5770 = icmp slt i64 %t5754, %a1
  %t5771 = select i1 %t5770, i64 257, i64 1
  br label %fixmerge1954
fixslow1953:
  %t5772 = call i64 @rt_lt(i64 %t5754, i64 %a1)
  br label %fixmerge1954
fixmerge1954:
  %t5773 = phi i64 [ %t5771, %fixfast1952 ], [ %t5772, %fixslow1953 ]
  %t5774 = icmp ne i64 %t5773, 1
  br i1 %t5774, label %then1955, label %else1956
then1955:
  %t5775 = call i64 @rt_string_ref(i64 %a0, i64 %t5754)
  %t5776 = call i64 @rt_char_to_integer(i64 %t5775)
  %t5777 = or i64 %t5776, 328
  %t5778 = and i64 %t5777, 7
  %t5779 = icmp eq i64 %t5778, 0
  br i1 %t5779, label %fixfast1957, label %fixslow1958
fixfast1957:
  %t5780 = icmp eq i64 %t5776, 328
  %t5781 = select i1 %t5780, i64 257, i64 1
  br label %fixmerge1959
fixslow1958:
  %t5782 = call i64 @rt_num_eq(i64 %t5776, i64 328)
  br label %fixmerge1959
fixmerge1959:
  %t5783 = phi i64 [ %t5781, %fixfast1957 ], [ %t5782, %fixslow1958 ]
  %t5784 = icmp ne i64 %t5783, 1
  br i1 %t5784, label %then1960, label %else1961
then1960:
  br label %merge1962
else1961:
  %t5785 = or i64 %t5776, 744
  %t5786 = and i64 %t5785, 7
  %t5787 = icmp eq i64 %t5786, 0
  br i1 %t5787, label %fixfast1963, label %fixslow1964
fixfast1963:
  %t5788 = icmp eq i64 %t5776, 744
  %t5789 = select i1 %t5788, i64 257, i64 1
  br label %fixmerge1965
fixslow1964:
  %t5790 = call i64 @rt_num_eq(i64 %t5776, i64 744)
  br label %fixmerge1965
fixmerge1965:
  %t5791 = phi i64 [ %t5789, %fixfast1963 ], [ %t5790, %fixslow1964 ]
  br label %merge1962
merge1962:
  %t5792 = phi i64 [ %t5783, %then1960 ], [ %t5791, %fixmerge1965 ]
  %t5793 = icmp ne i64 %t5792, 1
  br i1 %t5793, label %then1966, label %else1967
then1966:
  %t5794 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t5794)
  %t5795 = and i64 %t5794, -8
  %t5796 = inttoptr i64 %t5795 to ptr
  %t5797 = load i64, ptr %t5796
  %t5798 = inttoptr i64 %t5797 to ptr
  %t5799 = call fastcc i64%t5798(i64 %t5794, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5800 = or i64 %t5754, 8
  %t5801 = and i64 %t5800, 7
  %t5802 = icmp eq i64 %t5801, 0
  br i1 %t5802, label %fixfast1968, label %fixslow1969
fixfast1968:
  %t5803 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5754, i64 8)
  %t5804 = extractvalue {i64, i1} %t5803, 0
  %t5805 = extractvalue {i64, i1} %t5803, 1
  br i1 %t5805, label %fixslow1969, label %fixmerge1970
fixslow1969:
  %t5806 = call i64 @rt_add(i64 %t5754, i64 8)
  br label %fixmerge1970
fixmerge1970:
  %t5807 = phi i64 [ %t5804, %fixfast1968 ], [ %t5806, %fixslow1969 ]
  %t5808 = call i64 @rt_cons(i64 %t5799, i64 %t5807)
  ret i64 %t5808
else1967:
  %t5809 = load i64, ptr @"emit.internal:rd-datum-comment?"
  call void @rt_check_callable(i64 %t5809)
  %t5810 = and i64 %t5809, -8
  %t5811 = inttoptr i64 %t5810 to ptr
  %t5812 = load i64, ptr %t5811
  %t5813 = inttoptr i64 %t5812 to ptr
  %t5814 = call fastcc i64%t5813(i64 %t5809, i64 3, i64 %a0, i64 %a1, i64 %t5754, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5815 = icmp ne i64 %t5814, 1
  br i1 %t5815, label %then1971, label %else1972
then1971:
  %t5816 = load i64, ptr @"emit.internal:rd-state-child"
  call void @rt_check_callable(i64 %t5816)
  %t5817 = and i64 %t5816, -8
  %t5818 = inttoptr i64 %t5817 to ptr
  %t5819 = load i64, ptr %t5818
  %t5820 = inttoptr i64 %t5819 to ptr
  %t5821 = call fastcc i64%t5820(i64 %t5816, i64 1, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5822 = or i64 %t5754, 16
  %t5823 = and i64 %t5822, 7
  %t5824 = icmp eq i64 %t5823, 0
  br i1 %t5824, label %fixfast1973, label %fixslow1974
fixfast1973:
  %t5825 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5754, i64 16)
  %t5826 = extractvalue {i64, i1} %t5825, 0
  %t5827 = extractvalue {i64, i1} %t5825, 1
  br i1 %t5827, label %fixslow1974, label %fixmerge1975
fixslow1974:
  %t5828 = call i64 @rt_add(i64 %t5754, i64 16)
  br label %fixmerge1975
fixmerge1975:
  %t5829 = phi i64 [ %t5826, %fixfast1973 ], [ %t5828, %fixslow1974 ]
  %t5830 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5830)
  %t5831 = and i64 %t5830, -8
  %t5832 = inttoptr i64 %t5831 to ptr
  %t5833 = load i64, ptr %t5832
  %t5834 = inttoptr i64 %t5833 to ptr
  %t5835 = call fastcc i64%t5834(i64 %t5830, i64 4, i64 %a0, i64 %a1, i64 %t5829, i64 %t5821, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5836 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5836)
  %t5837 = and i64 %t5836, -8
  %t5838 = inttoptr i64 %t5837 to ptr
  %t5839 = load i64, ptr %t5838
  %t5840 = inttoptr i64 %t5839 to ptr
  %t5841 = call fastcc i64%t5840(i64 %t5836, i64 4, i64 %a0, i64 %a1, i64 %t5835, i64 %t5821, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5842 = load i64, ptr @"emit.internal:rd-finish"
  call void @rt_check_callable(i64 %t5842)
  %t5843 = and i64 %t5842, -8
  %t5844 = inttoptr i64 %t5843 to ptr
  %t5845 = load i64, ptr %t5844
  %t5846 = inttoptr i64 %t5845 to ptr
  %t5847 = call fastcc i64%t5846(i64 %t5842, i64 2, i64 %t5821, i64 %t5841, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5848 = call i64 @rt_cdr(i64 %t5847)
  %t5849 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5849)
  %t5850 = and i64 %t5849, -8
  %t5851 = inttoptr i64 %t5850 to ptr
  %t5852 = load i64, ptr %t5851
  %t5853 = inttoptr i64 %t5852 to ptr
  %t5854 = call fastcc i64%t5853(i64 %t5849, i64 1, i64 %t5848, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5855 = icmp ne i64 %t5854, 1
  br i1 %t5855, label %then1976, label %else1977
then1976:
  ret i64 %t5847
else1977:
  %t5856 = call i64 @rt_cdr(i64 %t5847)
  %t5857 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t5857)
  %t5858 = and i64 %t5857, -8
  %t5859 = inttoptr i64 %t5858 to ptr
  %t5860 = load i64, ptr %t5859
  %t5861 = inttoptr i64 %t5860 to ptr
  %t5862 = musttail call fastcc i64 %t5861(i64 %t5857, i64 6, i64 %a0, i64 %a1, i64 %t5856, i64 %a3, i64 %a4, i64 %a5, i64 0, i64 0, ptr null)
  ret i64 %t5862
else1972:
  %t5863 = load i64, ptr @"emit.internal:rd-dot?"
  call void @rt_check_callable(i64 %t5863)
  %t5864 = and i64 %t5863, -8
  %t5865 = inttoptr i64 %t5864 to ptr
  %t5866 = load i64, ptr %t5865
  %t5867 = inttoptr i64 %t5866 to ptr
  %t5868 = call fastcc i64%t5867(i64 %t5863, i64 3, i64 %a0, i64 %a1, i64 %t5754, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5869 = icmp ne i64 %t5868, 1
  br i1 %t5869, label %then1978, label %else1979
then1978:
  %t5870 = call i64 @rt_null_p(i64 %a3)
  %t5871 = icmp ne i64 %t5870, 1
  br i1 %t5871, label %then1980, label %else1981
then1980:
  %t5872 = load i64, ptr @.sym.slot.195
  %t5873 = icmp eq i64 %t5872, 0
  br i1 %t5873, label %intern1982, label %interned1983
intern1982:
  %t5874 = call i64 @rt_intern(ptr @.str.sym.194)
  store i64 %t5874, ptr @.sym.slot.195
  br label %interned1983
interned1983:
  %t5875 = phi i64 [ %t5872, %then1980 ], [ %t5874, %intern1982 ]
  %t5876 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5876)
  %t5877 = and i64 %t5876, -8
  %t5878 = inttoptr i64 %t5877 to ptr
  %t5879 = load i64, ptr %t5878
  %t5880 = inttoptr i64 %t5879 to ptr
  %t5881 = musttail call fastcc i64 %t5880(i64 %t5876, i64 2, i64 %t5875, i64 %t5754, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5881
else1981:
  %t5882 = or i64 %t5754, 8
  %t5883 = and i64 %t5882, 7
  %t5884 = icmp eq i64 %t5883, 0
  br i1 %t5884, label %fixfast1984, label %fixslow1985
fixfast1984:
  %t5885 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5754, i64 8)
  %t5886 = extractvalue {i64, i1} %t5885, 0
  %t5887 = extractvalue {i64, i1} %t5885, 1
  br i1 %t5887, label %fixslow1985, label %fixmerge1986
fixslow1985:
  %t5888 = call i64 @rt_add(i64 %t5754, i64 8)
  br label %fixmerge1986
fixmerge1986:
  %t5889 = phi i64 [ %t5886, %fixfast1984 ], [ %t5888, %fixslow1985 ]
  %t5890 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5890)
  %t5891 = and i64 %t5890, -8
  %t5892 = inttoptr i64 %t5891 to ptr
  %t5893 = load i64, ptr %t5892
  %t5894 = inttoptr i64 %t5893 to ptr
  %t5895 = call fastcc i64%t5894(i64 %t5890, i64 4, i64 %a0, i64 %a1, i64 %t5889, i64 %a4, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5896 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5896)
  %t5897 = and i64 %t5896, -8
  %t5898 = inttoptr i64 %t5897 to ptr
  %t5899 = load i64, ptr %t5898
  %t5900 = inttoptr i64 %t5899 to ptr
  %t5901 = call fastcc i64%t5900(i64 %t5896, i64 4, i64 %a0, i64 %a1, i64 %t5895, i64 %a4, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5902 = call i64 @rt_cdr(i64 %t5901)
  %t5903 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5903)
  %t5904 = and i64 %t5903, -8
  %t5905 = inttoptr i64 %t5904 to ptr
  %t5906 = load i64, ptr %t5905
  %t5907 = inttoptr i64 %t5906 to ptr
  %t5908 = call fastcc i64%t5907(i64 %t5903, i64 1, i64 %t5902, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5909 = icmp ne i64 %t5908, 1
  br i1 %t5909, label %then1987, label %else1988
then1987:
  ret i64 %t5901
else1988:
  %t5910 = call i64 @rt_cdr(i64 %t5901)
  %t5911 = call i64 @rt_car(i64 %t5901)
  %t5912 = load i64, ptr @"emit.internal:rd-append-reverse"
  call void @rt_check_callable(i64 %t5912)
  %t5913 = and i64 %t5912, -8
  %t5914 = inttoptr i64 %t5913 to ptr
  %t5915 = load i64, ptr %t5914
  %t5916 = inttoptr i64 %t5915 to ptr
  %t5917 = call fastcc i64%t5916(i64 %t5912, i64 2, i64 %a3, i64 %t5911, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5918 = load i64, ptr @"emit.internal:rd-list-close"
  call void @rt_check_callable(i64 %t5918)
  %t5919 = and i64 %t5918, -8
  %t5920 = inttoptr i64 %t5919 to ptr
  %t5921 = load i64, ptr %t5920
  %t5922 = inttoptr i64 %t5921 to ptr
  %t5923 = musttail call fastcc i64 %t5922(i64 %t5918, i64 6, i64 %a0, i64 %a1, i64 %t5910, i64 %a4, i64 %a5, i64 %t5917, i64 0, i64 0, ptr null)
  ret i64 %t5923
else1979:
  %t5924 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5924)
  %t5925 = and i64 %t5924, -8
  %t5926 = inttoptr i64 %t5925 to ptr
  %t5927 = load i64, ptr %t5926
  %t5928 = inttoptr i64 %t5927 to ptr
  %t5929 = call fastcc i64%t5928(i64 %t5924, i64 4, i64 %a0, i64 %a1, i64 %t5754, i64 %a4, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5930 = call i64 @rt_cdr(i64 %t5929)
  %t5931 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5931)
  %t5932 = and i64 %t5931, -8
  %t5933 = inttoptr i64 %t5932 to ptr
  %t5934 = load i64, ptr %t5933
  %t5935 = inttoptr i64 %t5934 to ptr
  %t5936 = call fastcc i64%t5935(i64 %t5931, i64 1, i64 %t5930, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5937 = icmp ne i64 %t5936, 1
  br i1 %t5937, label %then1989, label %else1990
then1989:
  ret i64 %t5929
else1990:
  %t5938 = call i64 @rt_cdr(i64 %t5929)
  %t5939 = call i64 @rt_car(i64 %t5929)
  %t5940 = call i64 @rt_cons(i64 %t5939, i64 %a3)
  %t5941 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t5941)
  %t5942 = and i64 %t5941, -8
  %t5943 = inttoptr i64 %t5942 to ptr
  %t5944 = load i64, ptr %t5943
  %t5945 = inttoptr i64 %t5944 to ptr
  %t5946 = musttail call fastcc i64 %t5945(i64 %t5941, i64 6, i64 %a0, i64 %a1, i64 %t5938, i64 %t5940, i64 %a4, i64 %a5, i64 0, i64 0, ptr null)
  ret i64 %t5946
else1956:
  %t5947 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t5947)
  %t5948 = and i64 %t5947, -8
  %t5949 = inttoptr i64 %t5948 to ptr
  %t5950 = load i64, ptr %t5949
  %t5951 = inttoptr i64 %t5950 to ptr
  %t5952 = call fastcc i64%t5951(i64 %t5947, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5953 = icmp ne i64 %t5952, 1
  br i1 %t5953, label %then1991, label %else1992
then1991:
  %t5954 = call i64 @rt_string_length(i64 %t5952)
  %t5955 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t5955)
  %t5956 = and i64 %t5955, -8
  %t5957 = inttoptr i64 %t5956 to ptr
  %t5958 = load i64, ptr %t5957
  %t5959 = inttoptr i64 %t5958 to ptr
  %t5960 = musttail call fastcc i64 %t5959(i64 %t5955, i64 6, i64 %t5952, i64 %t5954, i64 %t5754, i64 %a3, i64 %a4, i64 %a5, i64 0, i64 0, ptr null)
  ret i64 %t5960
else1992:
  %t5961 = load i64, ptr @.sym.slot.335
  %t5962 = icmp eq i64 %t5961, 0
  br i1 %t5962, label %intern1993, label %interned1994
intern1993:
  %t5963 = call i64 @rt_intern(ptr @.str.sym.334)
  store i64 %t5963, ptr @.sym.slot.335
  br label %interned1994
interned1994:
  %t5964 = phi i64 [ %t5961, %else1992 ], [ %t5963, %intern1993 ]
  %t5965 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5965)
  %t5966 = and i64 %t5965, -8
  %t5967 = inttoptr i64 %t5966 to ptr
  %t5968 = load i64, ptr %t5967
  %t5969 = inttoptr i64 %t5968 to ptr
  %t5970 = musttail call fastcc i64 %t5969(i64 %t5965, i64 2, i64 %t5964, i64 %a5, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5970
}

define fastcc i64 @"emit.internal:code:rd-list-close"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5974 = icmp eq i64 %argc, 6
  br i1 %t5974, label %argok1996, label %arityerr1995
arityerr1995:
  call void @rt_arity_error(i64 6, i64 %argc, ptr @.proc.337)
  unreachable
argok1996:
  %t5975 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5975)
  %t5976 = and i64 %t5975, -8
  %t5977 = inttoptr i64 %t5976 to ptr
  %t5978 = load i64, ptr %t5977
  %t5979 = inttoptr i64 %t5978 to ptr
  %t5980 = call fastcc i64%t5979(i64 %t5975, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5981 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5981)
  %t5982 = and i64 %t5981, -8
  %t5983 = inttoptr i64 %t5982 to ptr
  %t5984 = load i64, ptr %t5983
  %t5985 = inttoptr i64 %t5984 to ptr
  %t5986 = call fastcc i64%t5985(i64 %t5981, i64 1, i64 %t5980, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5987 = icmp ne i64 %t5986, 1
  br i1 %t5987, label %then1997, label %else1998
then1997:
  %t5988 = load i64, ptr @.sym.slot.333
  %t5989 = icmp eq i64 %t5988, 0
  br i1 %t5989, label %intern1999, label %interned2000
intern1999:
  %t5990 = call i64 @rt_intern(ptr @.str.sym.332)
  store i64 %t5990, ptr @.sym.slot.333
  br label %interned2000
interned2000:
  %t5991 = phi i64 [ %t5988, %then1997 ], [ %t5990, %intern1999 ]
  %t5992 = call i64 @rt_cons(i64 %t5991, i64 %t5980)
  ret i64 %t5992
else1998:
  %t5993 = or i64 %a1, %t5980
  %t5994 = and i64 %t5993, 7
  %t5995 = icmp eq i64 %t5994, 0
  br i1 %t5995, label %fixfast2001, label %fixslow2002
fixfast2001:
  %t5996 = icmp slt i64 %a1, %t5980
  %t5997 = select i1 %t5996, i64 257, i64 1
  br label %fixmerge2003
fixslow2002:
  %t5998 = call i64 @rt_lt(i64 %a1, i64 %t5980)
  br label %fixmerge2003
fixmerge2003:
  %t5999 = phi i64 [ %t5997, %fixfast2001 ], [ %t5998, %fixslow2002 ]
  %t6000 = icmp ne i64 %t5999, 1
  br i1 %t6000, label %then2004, label %else2005
then2004:
  br label %merge2006
else2005:
  %t6001 = or i64 %a1, %t5980
  %t6002 = and i64 %t6001, 7
  %t6003 = icmp eq i64 %t6002, 0
  br i1 %t6003, label %fixfast2007, label %fixslow2008
fixfast2007:
  %t6004 = icmp eq i64 %a1, %t5980
  %t6005 = select i1 %t6004, i64 257, i64 1
  br label %fixmerge2009
fixslow2008:
  %t6006 = call i64 @rt_num_eq(i64 %a1, i64 %t5980)
  br label %fixmerge2009
fixmerge2009:
  %t6007 = phi i64 [ %t6005, %fixfast2007 ], [ %t6006, %fixslow2008 ]
  br label %merge2006
merge2006:
  %t6008 = phi i64 [ 257, %then2004 ], [ %t6007, %fixmerge2009 ]
  %t6009 = icmp ne i64 %t6008, 1
  br i1 %t6009, label %then2010, label %else2011
then2010:
  %t6010 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t6010)
  %t6011 = and i64 %t6010, -8
  %t6012 = inttoptr i64 %t6011 to ptr
  %t6013 = load i64, ptr %t6012
  %t6014 = inttoptr i64 %t6013 to ptr
  %t6015 = call fastcc i64%t6014(i64 %t6010, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6016 = icmp ne i64 %t6015, 1
  br i1 %t6016, label %then2012, label %else2013
then2012:
  %t6017 = call i64 @rt_string_length(i64 %t6015)
  %t6018 = load i64, ptr @"emit.internal:rd-list-close"
  call void @rt_check_callable(i64 %t6018)
  %t6019 = and i64 %t6018, -8
  %t6020 = inttoptr i64 %t6019 to ptr
  %t6021 = load i64, ptr %t6020
  %t6022 = inttoptr i64 %t6021 to ptr
  %t6023 = musttail call fastcc i64 %t6022(i64 %t6018, i64 6, i64 %t6015, i64 %t6017, i64 %t5980, i64 %a3, i64 %a4, i64 %a5, i64 0, i64 0, ptr null)
  ret i64 %t6023
else2013:
  %t6024 = load i64, ptr @.sym.slot.335
  %t6025 = icmp eq i64 %t6024, 0
  br i1 %t6025, label %intern2014, label %interned2015
intern2014:
  %t6026 = call i64 @rt_intern(ptr @.str.sym.334)
  store i64 %t6026, ptr @.sym.slot.335
  br label %interned2015
interned2015:
  %t6027 = phi i64 [ %t6024, %else2013 ], [ %t6026, %intern2014 ]
  %t6028 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t6028)
  %t6029 = and i64 %t6028, -8
  %t6030 = inttoptr i64 %t6029 to ptr
  %t6031 = load i64, ptr %t6030
  %t6032 = inttoptr i64 %t6031 to ptr
  %t6033 = musttail call fastcc i64 %t6032(i64 %t6028, i64 2, i64 %t6027, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6033
else2011:
  %t6034 = call i64 @rt_string_ref(i64 %a0, i64 %t5980)
  %t6035 = call i64 @rt_char_to_integer(i64 %t6034)
  %t6036 = or i64 %t6035, 328
  %t6037 = and i64 %t6036, 7
  %t6038 = icmp eq i64 %t6037, 0
  br i1 %t6038, label %fixfast2016, label %fixslow2017
fixfast2016:
  %t6039 = icmp eq i64 %t6035, 328
  %t6040 = select i1 %t6039, i64 257, i64 1
  br label %fixmerge2018
fixslow2017:
  %t6041 = call i64 @rt_num_eq(i64 %t6035, i64 328)
  br label %fixmerge2018
fixmerge2018:
  %t6042 = phi i64 [ %t6040, %fixfast2016 ], [ %t6041, %fixslow2017 ]
  %t6043 = icmp ne i64 %t6042, 1
  br i1 %t6043, label %then2019, label %else2020
then2019:
  br label %merge2021
else2020:
  %t6044 = or i64 %t6035, 744
  %t6045 = and i64 %t6044, 7
  %t6046 = icmp eq i64 %t6045, 0
  br i1 %t6046, label %fixfast2022, label %fixslow2023
fixfast2022:
  %t6047 = icmp eq i64 %t6035, 744
  %t6048 = select i1 %t6047, i64 257, i64 1
  br label %fixmerge2024
fixslow2023:
  %t6049 = call i64 @rt_num_eq(i64 %t6035, i64 744)
  br label %fixmerge2024
fixmerge2024:
  %t6050 = phi i64 [ %t6048, %fixfast2022 ], [ %t6049, %fixslow2023 ]
  br label %merge2021
merge2021:
  %t6051 = phi i64 [ %t6042, %then2019 ], [ %t6050, %fixmerge2024 ]
  %t6052 = icmp ne i64 %t6051, 1
  br i1 %t6052, label %then2025, label %else2026
then2025:
  %t6053 = or i64 %t5980, 8
  %t6054 = and i64 %t6053, 7
  %t6055 = icmp eq i64 %t6054, 0
  br i1 %t6055, label %fixfast2027, label %fixslow2028
fixfast2027:
  %t6056 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5980, i64 8)
  %t6057 = extractvalue {i64, i1} %t6056, 0
  %t6058 = extractvalue {i64, i1} %t6056, 1
  br i1 %t6058, label %fixslow2028, label %fixmerge2029
fixslow2028:
  %t6059 = call i64 @rt_add(i64 %t5980, i64 8)
  br label %fixmerge2029
fixmerge2029:
  %t6060 = phi i64 [ %t6057, %fixfast2027 ], [ %t6059, %fixslow2028 ]
  %t6061 = call i64 @rt_cons(i64 %a5, i64 %t6060)
  ret i64 %t6061
else2026:
  %t6062 = load i64, ptr @"emit.internal:rd-datum-comment?"
  call void @rt_check_callable(i64 %t6062)
  %t6063 = and i64 %t6062, -8
  %t6064 = inttoptr i64 %t6063 to ptr
  %t6065 = load i64, ptr %t6064
  %t6066 = inttoptr i64 %t6065 to ptr
  %t6067 = call fastcc i64%t6066(i64 %t6062, i64 3, i64 %a0, i64 %a1, i64 %t5980, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6068 = icmp ne i64 %t6067, 1
  br i1 %t6068, label %then2030, label %else2031
then2030:
  %t6069 = load i64, ptr @"emit.internal:rd-state-child"
  call void @rt_check_callable(i64 %t6069)
  %t6070 = and i64 %t6069, -8
  %t6071 = inttoptr i64 %t6070 to ptr
  %t6072 = load i64, ptr %t6071
  %t6073 = inttoptr i64 %t6072 to ptr
  %t6074 = call fastcc i64%t6073(i64 %t6069, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6075 = or i64 %t5980, 16
  %t6076 = and i64 %t6075, 7
  %t6077 = icmp eq i64 %t6076, 0
  br i1 %t6077, label %fixfast2032, label %fixslow2033
fixfast2032:
  %t6078 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5980, i64 16)
  %t6079 = extractvalue {i64, i1} %t6078, 0
  %t6080 = extractvalue {i64, i1} %t6078, 1
  br i1 %t6080, label %fixslow2033, label %fixmerge2034
fixslow2033:
  %t6081 = call i64 @rt_add(i64 %t5980, i64 16)
  br label %fixmerge2034
fixmerge2034:
  %t6082 = phi i64 [ %t6079, %fixfast2032 ], [ %t6081, %fixslow2033 ]
  %t6083 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t6083)
  %t6084 = and i64 %t6083, -8
  %t6085 = inttoptr i64 %t6084 to ptr
  %t6086 = load i64, ptr %t6085
  %t6087 = inttoptr i64 %t6086 to ptr
  %t6088 = call fastcc i64%t6087(i64 %t6083, i64 4, i64 %a0, i64 %a1, i64 %t6082, i64 %t6074, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6089 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t6089)
  %t6090 = and i64 %t6089, -8
  %t6091 = inttoptr i64 %t6090 to ptr
  %t6092 = load i64, ptr %t6091
  %t6093 = inttoptr i64 %t6092 to ptr
  %t6094 = call fastcc i64%t6093(i64 %t6089, i64 4, i64 %a0, i64 %a1, i64 %t6088, i64 %t6074, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6095 = load i64, ptr @"emit.internal:rd-finish"
  call void @rt_check_callable(i64 %t6095)
  %t6096 = and i64 %t6095, -8
  %t6097 = inttoptr i64 %t6096 to ptr
  %t6098 = load i64, ptr %t6097
  %t6099 = inttoptr i64 %t6098 to ptr
  %t6100 = call fastcc i64%t6099(i64 %t6095, i64 2, i64 %t6074, i64 %t6094, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6101 = call i64 @rt_cdr(i64 %t6100)
  %t6102 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t6102)
  %t6103 = and i64 %t6102, -8
  %t6104 = inttoptr i64 %t6103 to ptr
  %t6105 = load i64, ptr %t6104
  %t6106 = inttoptr i64 %t6105 to ptr
  %t6107 = call fastcc i64%t6106(i64 %t6102, i64 1, i64 %t6101, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6108 = icmp ne i64 %t6107, 1
  br i1 %t6108, label %then2035, label %else2036
then2035:
  ret i64 %t6100
else2036:
  %t6109 = call i64 @rt_cdr(i64 %t6100)
  %t6110 = load i64, ptr @"emit.internal:rd-list-close"
  call void @rt_check_callable(i64 %t6110)
  %t6111 = and i64 %t6110, -8
  %t6112 = inttoptr i64 %t6111 to ptr
  %t6113 = load i64, ptr %t6112
  %t6114 = inttoptr i64 %t6113 to ptr
  %t6115 = musttail call fastcc i64 %t6114(i64 %t6110, i64 6, i64 %a0, i64 %a1, i64 %t6109, i64 %a3, i64 %a4, i64 %a5, i64 0, i64 0, ptr null)
  ret i64 %t6115
else2031:
  %t6116 = load i64, ptr @.sym.slot.195
  %t6117 = icmp eq i64 %t6116, 0
  br i1 %t6117, label %intern2037, label %interned2038
intern2037:
  %t6118 = call i64 @rt_intern(ptr @.str.sym.194)
  store i64 %t6118, ptr @.sym.slot.195
  br label %interned2038
interned2038:
  %t6119 = phi i64 [ %t6116, %else2031 ], [ %t6118, %intern2037 ]
  %t6120 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t6120)
  %t6121 = and i64 %t6120, -8
  %t6122 = inttoptr i64 %t6121 to ptr
  %t6123 = load i64, ptr %t6122
  %t6124 = inttoptr i64 %t6123 to ptr
  %t6125 = musttail call fastcc i64 %t6124(i64 %t6120, i64 2, i64 %t6119, i64 %t5980, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6125
}

define fastcc i64 @"emit.internal:code:rd-datum"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6129 = icmp eq i64 %argc, 4
  br i1 %t6129, label %argok2040, label %arityerr2039
arityerr2039:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.339)
  unreachable
argok2040:
  %t6130 = or i64 0, %a2
  %t6131 = and i64 %t6130, 7
  %t6132 = icmp eq i64 %t6131, 0
  br i1 %t6132, label %fixfast2041, label %fixslow2042
fixfast2041:
  %t6133 = icmp slt i64 0, %a2
  %t6134 = select i1 %t6133, i64 257, i64 1
  br label %fixmerge2043
fixslow2042:
  %t6135 = call i64 @rt_lt(i64 0, i64 %a2)
  br label %fixmerge2043
fixmerge2043:
  %t6136 = phi i64 [ %t6134, %fixfast2041 ], [ %t6135, %fixslow2042 ]
  %t6137 = icmp ne i64 %t6136, 1
  br i1 %t6137, label %then2044, label %else2045
then2044:
  br label %merge2046
else2045:
  %t6138 = or i64 0, %a2
  %t6139 = and i64 %t6138, 7
  %t6140 = icmp eq i64 %t6139, 0
  br i1 %t6140, label %fixfast2047, label %fixslow2048
fixfast2047:
  %t6141 = icmp eq i64 0, %a2
  %t6142 = select i1 %t6141, i64 257, i64 1
  br label %fixmerge2049
fixslow2048:
  %t6143 = call i64 @rt_num_eq(i64 0, i64 %a2)
  br label %fixmerge2049
fixmerge2049:
  %t6144 = phi i64 [ %t6142, %fixfast2047 ], [ %t6143, %fixslow2048 ]
  br label %merge2046
merge2046:
  %t6145 = phi i64 [ 257, %then2044 ], [ %t6144, %fixmerge2049 ]
  %t6146 = icmp ne i64 %t6145, 1
  br i1 %t6146, label %then2050, label %else2051
then2050:
  %t6147 = or i64 %a2, %a1
  %t6148 = and i64 %t6147, 7
  %t6149 = icmp eq i64 %t6148, 0
  br i1 %t6149, label %fixfast2053, label %fixslow2054
fixfast2053:
  %t6150 = icmp slt i64 %a2, %a1
  %t6151 = select i1 %t6150, i64 257, i64 1
  br label %fixmerge2055
fixslow2054:
  %t6152 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge2055
fixmerge2055:
  %t6153 = phi i64 [ %t6151, %fixfast2053 ], [ %t6152, %fixslow2054 ]
  br label %merge2052
else2051:
  br label %merge2052
merge2052:
  %t6154 = phi i64 [ %t6153, %fixmerge2055 ], [ 1, %else2051 ]
  %t6155 = icmp ne i64 %t6154, 1
  br i1 %t6155, label %then2056, label %else2057
then2056:
  %t6156 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t6157 = call i64 @rt_char_to_integer(i64 %t6156)
  %t6158 = or i64 %t6157, 320
  %t6159 = and i64 %t6158, 7
  %t6160 = icmp eq i64 %t6159, 0
  br i1 %t6160, label %fixfast2058, label %fixslow2059
fixfast2058:
  %t6161 = icmp eq i64 %t6157, 320
  %t6162 = select i1 %t6161, i64 257, i64 1
  br label %fixmerge2060
fixslow2059:
  %t6163 = call i64 @rt_num_eq(i64 %t6157, i64 320)
  br label %fixmerge2060
fixmerge2060:
  %t6164 = phi i64 [ %t6162, %fixfast2058 ], [ %t6163, %fixslow2059 ]
  %t6165 = icmp ne i64 %t6164, 1
  br i1 %t6165, label %then2061, label %else2062
then2061:
  %t6166 = or i64 %a2, 8
  %t6167 = and i64 %t6166, 7
  %t6168 = icmp eq i64 %t6167, 0
  br i1 %t6168, label %fixfast2063, label %fixslow2064
fixfast2063:
  %t6169 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t6170 = extractvalue {i64, i1} %t6169, 0
  %t6171 = extractvalue {i64, i1} %t6169, 1
  br i1 %t6171, label %fixslow2064, label %fixmerge2065
fixslow2064:
  %t6172 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2065
fixmerge2065:
  %t6173 = phi i64 [ %t6170, %fixfast2063 ], [ %t6172, %fixslow2064 ]
  %t6174 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t6174)
  %t6175 = and i64 %t6174, -8
  %t6176 = inttoptr i64 %t6175 to ptr
  %t6177 = load i64, ptr %t6176
  %t6178 = inttoptr i64 %t6177 to ptr
  %t6179 = musttail call fastcc i64 %t6178(i64 %t6174, i64 6, i64 %a0, i64 %a1, i64 %t6173, i64 2, i64 %a3, i64 %a2, i64 0, i64 0, ptr null)
  ret i64 %t6179
else2062:
  %t6180 = or i64 %t6157, 728
  %t6181 = and i64 %t6180, 7
  %t6182 = icmp eq i64 %t6181, 0
  br i1 %t6182, label %fixfast2066, label %fixslow2067
fixfast2066:
  %t6183 = icmp eq i64 %t6157, 728
  %t6184 = select i1 %t6183, i64 257, i64 1
  br label %fixmerge2068
fixslow2067:
  %t6185 = call i64 @rt_num_eq(i64 %t6157, i64 728)
  br label %fixmerge2068
fixmerge2068:
  %t6186 = phi i64 [ %t6184, %fixfast2066 ], [ %t6185, %fixslow2067 ]
  %t6187 = icmp ne i64 %t6186, 1
  br i1 %t6187, label %then2069, label %else2070
then2069:
  %t6188 = or i64 %a2, 8
  %t6189 = and i64 %t6188, 7
  %t6190 = icmp eq i64 %t6189, 0
  br i1 %t6190, label %fixfast2071, label %fixslow2072
fixfast2071:
  %t6191 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t6192 = extractvalue {i64, i1} %t6191, 0
  %t6193 = extractvalue {i64, i1} %t6191, 1
  br i1 %t6193, label %fixslow2072, label %fixmerge2073
fixslow2072:
  %t6194 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2073
fixmerge2073:
  %t6195 = phi i64 [ %t6192, %fixfast2071 ], [ %t6194, %fixslow2072 ]
  %t6196 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t6196)
  %t6197 = and i64 %t6196, -8
  %t6198 = inttoptr i64 %t6197 to ptr
  %t6199 = load i64, ptr %t6198
  %t6200 = inttoptr i64 %t6199 to ptr
  %t6201 = musttail call fastcc i64 %t6200(i64 %t6196, i64 6, i64 %a0, i64 %a1, i64 %t6195, i64 2, i64 %a3, i64 %a2, i64 0, i64 0, ptr null)
  ret i64 %t6201
else2070:
  %t6202 = or i64 %t6157, 312
  %t6203 = and i64 %t6202, 7
  %t6204 = icmp eq i64 %t6203, 0
  br i1 %t6204, label %fixfast2074, label %fixslow2075
fixfast2074:
  %t6205 = icmp eq i64 %t6157, 312
  %t6206 = select i1 %t6205, i64 257, i64 1
  br label %fixmerge2076
fixslow2075:
  %t6207 = call i64 @rt_num_eq(i64 %t6157, i64 312)
  br label %fixmerge2076
fixmerge2076:
  %t6208 = phi i64 [ %t6206, %fixfast2074 ], [ %t6207, %fixslow2075 ]
  %t6209 = icmp ne i64 %t6208, 1
  br i1 %t6209, label %then2077, label %else2078
then2077:
  %t6210 = or i64 %a2, 8
  %t6211 = and i64 %t6210, 7
  %t6212 = icmp eq i64 %t6211, 0
  br i1 %t6212, label %fixfast2079, label %fixslow2080
fixfast2079:
  %t6213 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t6214 = extractvalue {i64, i1} %t6213, 0
  %t6215 = extractvalue {i64, i1} %t6213, 1
  br i1 %t6215, label %fixslow2080, label %fixmerge2081
fixslow2080:
  %t6216 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2081
fixmerge2081:
  %t6217 = phi i64 [ %t6214, %fixfast2079 ], [ %t6216, %fixslow2080 ]
  %t6218 = load i64, ptr @"emit.internal:rd-quote"
  call void @rt_check_callable(i64 %t6218)
  %t6219 = and i64 %t6218, -8
  %t6220 = inttoptr i64 %t6219 to ptr
  %t6221 = load i64, ptr %t6220
  %t6222 = inttoptr i64 %t6221 to ptr
  %t6223 = musttail call fastcc i64 %t6222(i64 %t6218, i64 4, i64 %a0, i64 %a1, i64 %t6217, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6223
else2078:
  %t6224 = or i64 %t6157, 768
  %t6225 = and i64 %t6224, 7
  %t6226 = icmp eq i64 %t6225, 0
  br i1 %t6226, label %fixfast2082, label %fixslow2083
fixfast2082:
  %t6227 = icmp eq i64 %t6157, 768
  %t6228 = select i1 %t6227, i64 257, i64 1
  br label %fixmerge2084
fixslow2083:
  %t6229 = call i64 @rt_num_eq(i64 %t6157, i64 768)
  br label %fixmerge2084
fixmerge2084:
  %t6230 = phi i64 [ %t6228, %fixfast2082 ], [ %t6229, %fixslow2083 ]
  %t6231 = icmp ne i64 %t6230, 1
  br i1 %t6231, label %then2085, label %else2086
then2085:
  %t6232 = or i64 %a2, 8
  %t6233 = and i64 %t6232, 7
  %t6234 = icmp eq i64 %t6233, 0
  br i1 %t6234, label %fixfast2087, label %fixslow2088
fixfast2087:
  %t6235 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t6236 = extractvalue {i64, i1} %t6235, 0
  %t6237 = extractvalue {i64, i1} %t6235, 1
  br i1 %t6237, label %fixslow2088, label %fixmerge2089
fixslow2088:
  %t6238 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2089
fixmerge2089:
  %t6239 = phi i64 [ %t6236, %fixfast2087 ], [ %t6238, %fixslow2088 ]
  %t6240 = load i64, ptr @"emit.internal:rd-quasi"
  call void @rt_check_callable(i64 %t6240)
  %t6241 = and i64 %t6240, -8
  %t6242 = inttoptr i64 %t6241 to ptr
  %t6243 = load i64, ptr %t6242
  %t6244 = inttoptr i64 %t6243 to ptr
  %t6245 = musttail call fastcc i64 %t6244(i64 %t6240, i64 4, i64 %a0, i64 %a1, i64 %t6239, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6245
else2086:
  %t6246 = or i64 %t6157, 352
  %t6247 = and i64 %t6246, 7
  %t6248 = icmp eq i64 %t6247, 0
  br i1 %t6248, label %fixfast2090, label %fixslow2091
fixfast2090:
  %t6249 = icmp eq i64 %t6157, 352
  %t6250 = select i1 %t6249, i64 257, i64 1
  br label %fixmerge2092
fixslow2091:
  %t6251 = call i64 @rt_num_eq(i64 %t6157, i64 352)
  br label %fixmerge2092
fixmerge2092:
  %t6252 = phi i64 [ %t6250, %fixfast2090 ], [ %t6251, %fixslow2091 ]
  %t6253 = icmp ne i64 %t6252, 1
  br i1 %t6253, label %then2093, label %else2094
then2093:
  %t6254 = or i64 %a2, 8
  %t6255 = and i64 %t6254, 7
  %t6256 = icmp eq i64 %t6255, 0
  br i1 %t6256, label %fixfast2095, label %fixslow2096
fixfast2095:
  %t6257 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t6258 = extractvalue {i64, i1} %t6257, 0
  %t6259 = extractvalue {i64, i1} %t6257, 1
  br i1 %t6259, label %fixslow2096, label %fixmerge2097
fixslow2096:
  %t6260 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2097
fixmerge2097:
  %t6261 = phi i64 [ %t6258, %fixfast2095 ], [ %t6260, %fixslow2096 ]
  %t6262 = load i64, ptr @"emit.internal:rd-unquote"
  call void @rt_check_callable(i64 %t6262)
  %t6263 = and i64 %t6262, -8
  %t6264 = inttoptr i64 %t6263 to ptr
  %t6265 = load i64, ptr %t6264
  %t6266 = inttoptr i64 %t6265 to ptr
  %t6267 = musttail call fastcc i64 %t6266(i64 %t6262, i64 4, i64 %a0, i64 %a1, i64 %t6261, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6267
else2094:
  %t6268 = or i64 %t6157, 272
  %t6269 = and i64 %t6268, 7
  %t6270 = icmp eq i64 %t6269, 0
  br i1 %t6270, label %fixfast2098, label %fixslow2099
fixfast2098:
  %t6271 = icmp eq i64 %t6157, 272
  %t6272 = select i1 %t6271, i64 257, i64 1
  br label %fixmerge2100
fixslow2099:
  %t6273 = call i64 @rt_num_eq(i64 %t6157, i64 272)
  br label %fixmerge2100
fixmerge2100:
  %t6274 = phi i64 [ %t6272, %fixfast2098 ], [ %t6273, %fixslow2099 ]
  %t6275 = icmp ne i64 %t6274, 1
  br i1 %t6275, label %then2101, label %else2102
then2101:
  %t6276 = or i64 %a2, 8
  %t6277 = and i64 %t6276, 7
  %t6278 = icmp eq i64 %t6277, 0
  br i1 %t6278, label %fixfast2103, label %fixslow2104
fixfast2103:
  %t6279 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t6280 = extractvalue {i64, i1} %t6279, 0
  %t6281 = extractvalue {i64, i1} %t6279, 1
  br i1 %t6281, label %fixslow2104, label %fixmerge2105
fixslow2104:
  %t6282 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2105
fixmerge2105:
  %t6283 = phi i64 [ %t6280, %fixfast2103 ], [ %t6282, %fixslow2104 ]
  %t6284 = load i64, ptr @"emit.internal:rd-string"
  call void @rt_check_callable(i64 %t6284)
  %t6285 = and i64 %t6284, -8
  %t6286 = inttoptr i64 %t6285 to ptr
  %t6287 = load i64, ptr %t6286
  %t6288 = inttoptr i64 %t6287 to ptr
  %t6289 = musttail call fastcc i64 %t6288(i64 %t6284, i64 4, i64 %a0, i64 %a1, i64 %t6283, i64 %a2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6289
else2102:
  %t6290 = or i64 %t6157, 280
  %t6291 = and i64 %t6290, 7
  %t6292 = icmp eq i64 %t6291, 0
  br i1 %t6292, label %fixfast2106, label %fixslow2107
fixfast2106:
  %t6293 = icmp eq i64 %t6157, 280
  %t6294 = select i1 %t6293, i64 257, i64 1
  br label %fixmerge2108
fixslow2107:
  %t6295 = call i64 @rt_num_eq(i64 %t6157, i64 280)
  br label %fixmerge2108
fixmerge2108:
  %t6296 = phi i64 [ %t6294, %fixfast2106 ], [ %t6295, %fixslow2107 ]
  %t6297 = icmp ne i64 %t6296, 1
  br i1 %t6297, label %then2109, label %else2110
then2109:
  %t6298 = or i64 %a2, 8
  %t6299 = and i64 %t6298, 7
  %t6300 = icmp eq i64 %t6299, 0
  br i1 %t6300, label %fixfast2111, label %fixslow2112
fixfast2111:
  %t6301 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t6302 = extractvalue {i64, i1} %t6301, 0
  %t6303 = extractvalue {i64, i1} %t6301, 1
  br i1 %t6303, label %fixslow2112, label %fixmerge2113
fixslow2112:
  %t6304 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2113
fixmerge2113:
  %t6305 = phi i64 [ %t6302, %fixfast2111 ], [ %t6304, %fixslow2112 ]
  %t6306 = load i64, ptr @"emit.internal:rd-hash"
  call void @rt_check_callable(i64 %t6306)
  %t6307 = and i64 %t6306, -8
  %t6308 = inttoptr i64 %t6307 to ptr
  %t6309 = load i64, ptr %t6308
  %t6310 = inttoptr i64 %t6309 to ptr
  %t6311 = musttail call fastcc i64 %t6310(i64 %t6306, i64 4, i64 %a0, i64 %a1, i64 %t6305, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6311
else2110:
  %t6312 = or i64 %t6157, 992
  %t6313 = and i64 %t6312, 7
  %t6314 = icmp eq i64 %t6313, 0
  br i1 %t6314, label %fixfast2114, label %fixslow2115
fixfast2114:
  %t6315 = icmp eq i64 %t6157, 992
  %t6316 = select i1 %t6315, i64 257, i64 1
  br label %fixmerge2116
fixslow2115:
  %t6317 = call i64 @rt_num_eq(i64 %t6157, i64 992)
  br label %fixmerge2116
fixmerge2116:
  %t6318 = phi i64 [ %t6316, %fixfast2114 ], [ %t6317, %fixslow2115 ]
  %t6319 = icmp ne i64 %t6318, 1
  br i1 %t6319, label %then2117, label %else2118
then2117:
  %t6320 = or i64 %a2, 8
  %t6321 = and i64 %t6320, 7
  %t6322 = icmp eq i64 %t6321, 0
  br i1 %t6322, label %fixfast2119, label %fixslow2120
fixfast2119:
  %t6323 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t6324 = extractvalue {i64, i1} %t6323, 0
  %t6325 = extractvalue {i64, i1} %t6323, 1
  br i1 %t6325, label %fixslow2120, label %fixmerge2121
fixslow2120:
  %t6326 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2121
fixmerge2121:
  %t6327 = phi i64 [ %t6324, %fixfast2119 ], [ %t6326, %fixslow2120 ]
  %t6328 = load i64, ptr @"emit.internal:rd-bar"
  call void @rt_check_callable(i64 %t6328)
  %t6329 = and i64 %t6328, -8
  %t6330 = inttoptr i64 %t6329 to ptr
  %t6331 = load i64, ptr %t6330
  %t6332 = inttoptr i64 %t6331 to ptr
  %t6333 = musttail call fastcc i64 %t6332(i64 %t6328, i64 4, i64 %a0, i64 %a1, i64 %t6327, i64 %a2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6333
else2118:
  %t6334 = or i64 %t6157, 328
  %t6335 = and i64 %t6334, 7
  %t6336 = icmp eq i64 %t6335, 0
  br i1 %t6336, label %fixfast2122, label %fixslow2123
fixfast2122:
  %t6337 = icmp eq i64 %t6157, 328
  %t6338 = select i1 %t6337, i64 257, i64 1
  br label %fixmerge2124
fixslow2123:
  %t6339 = call i64 @rt_num_eq(i64 %t6157, i64 328)
  br label %fixmerge2124
fixmerge2124:
  %t6340 = phi i64 [ %t6338, %fixfast2122 ], [ %t6339, %fixslow2123 ]
  %t6341 = icmp ne i64 %t6340, 1
  br i1 %t6341, label %then2125, label %else2126
then2125:
  br label %merge2127
else2126:
  %t6342 = or i64 %t6157, 744
  %t6343 = and i64 %t6342, 7
  %t6344 = icmp eq i64 %t6343, 0
  br i1 %t6344, label %fixfast2128, label %fixslow2129
fixfast2128:
  %t6345 = icmp eq i64 %t6157, 744
  %t6346 = select i1 %t6345, i64 257, i64 1
  br label %fixmerge2130
fixslow2129:
  %t6347 = call i64 @rt_num_eq(i64 %t6157, i64 744)
  br label %fixmerge2130
fixmerge2130:
  %t6348 = phi i64 [ %t6346, %fixfast2128 ], [ %t6347, %fixslow2129 ]
  br label %merge2127
merge2127:
  %t6349 = phi i64 [ %t6340, %then2125 ], [ %t6348, %fixmerge2130 ]
  %t6350 = icmp ne i64 %t6349, 1
  br i1 %t6350, label %then2131, label %else2132
then2131:
  %t6351 = load i64, ptr @.sym.slot.195
  %t6352 = icmp eq i64 %t6351, 0
  br i1 %t6352, label %intern2133, label %interned2134
intern2133:
  %t6353 = call i64 @rt_intern(ptr @.str.sym.194)
  store i64 %t6353, ptr @.sym.slot.195
  br label %interned2134
interned2134:
  %t6354 = phi i64 [ %t6351, %then2131 ], [ %t6353, %intern2133 ]
  %t6355 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t6355)
  %t6356 = and i64 %t6355, -8
  %t6357 = inttoptr i64 %t6356 to ptr
  %t6358 = load i64, ptr %t6357
  %t6359 = inttoptr i64 %t6358 to ptr
  %t6360 = musttail call fastcc i64 %t6359(i64 %t6355, i64 2, i64 %t6354, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6360
else2132:
  %t6361 = load i64, ptr @"emit.internal:rd-dot?"
  call void @rt_check_callable(i64 %t6361)
  %t6362 = and i64 %t6361, -8
  %t6363 = inttoptr i64 %t6362 to ptr
  %t6364 = load i64, ptr %t6363
  %t6365 = inttoptr i64 %t6364 to ptr
  %t6366 = call fastcc i64%t6365(i64 %t6361, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6367 = icmp ne i64 %t6366, 1
  br i1 %t6367, label %then2135, label %else2136
then2135:
  %t6368 = load i64, ptr @.sym.slot.195
  %t6369 = icmp eq i64 %t6368, 0
  br i1 %t6369, label %intern2137, label %interned2138
intern2137:
  %t6370 = call i64 @rt_intern(ptr @.str.sym.194)
  store i64 %t6370, ptr @.sym.slot.195
  br label %interned2138
interned2138:
  %t6371 = phi i64 [ %t6368, %then2135 ], [ %t6370, %intern2137 ]
  %t6372 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t6372)
  %t6373 = and i64 %t6372, -8
  %t6374 = inttoptr i64 %t6373 to ptr
  %t6375 = load i64, ptr %t6374
  %t6376 = inttoptr i64 %t6375 to ptr
  %t6377 = musttail call fastcc i64 %t6376(i64 %t6372, i64 2, i64 %t6371, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6377
else2136:
  %t6378 = load i64, ptr @"emit.internal:rd-atom"
  call void @rt_check_callable(i64 %t6378)
  %t6379 = and i64 %t6378, -8
  %t6380 = inttoptr i64 %t6379 to ptr
  %t6381 = load i64, ptr %t6380
  %t6382 = inttoptr i64 %t6381 to ptr
  %t6383 = musttail call fastcc i64 %t6382(i64 %t6378, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6383
else2057:
  %t6384 = or i64 %a2, 0
  %t6385 = and i64 %t6384, 7
  %t6386 = icmp eq i64 %t6385, 0
  br i1 %t6386, label %fixfast2139, label %fixslow2140
fixfast2139:
  %t6387 = icmp slt i64 %a2, 0
  %t6388 = select i1 %t6387, i64 257, i64 1
  br label %fixmerge2141
fixslow2140:
  %t6389 = call i64 @rt_lt(i64 %a2, i64 0)
  br label %fixmerge2141
fixmerge2141:
  %t6390 = phi i64 [ %t6388, %fixfast2139 ], [ %t6389, %fixslow2140 ]
  %t6391 = icmp ne i64 %t6390, 1
  br i1 %t6391, label %then2142, label %else2143
then2142:
  %t6392 = load i64, ptr @.sym.slot.333
  %t6393 = icmp eq i64 %t6392, 0
  br i1 %t6393, label %intern2144, label %interned2145
intern2144:
  %t6394 = call i64 @rt_intern(ptr @.str.sym.332)
  store i64 %t6394, ptr @.sym.slot.333
  br label %interned2145
interned2145:
  %t6395 = phi i64 [ %t6392, %then2142 ], [ %t6394, %intern2144 ]
  %t6396 = call i64 @rt_cons(i64 %t6395, i64 %a2)
  ret i64 %t6396
else2143:
  %t6397 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t6397)
  %t6398 = and i64 %t6397, -8
  %t6399 = inttoptr i64 %t6398 to ptr
  %t6400 = load i64, ptr %t6399
  %t6401 = inttoptr i64 %t6400 to ptr
  %t6402 = call fastcc i64%t6401(i64 %t6397, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6403 = icmp ne i64 %t6402, 1
  br i1 %t6403, label %then2146, label %else2147
then2146:
  %t6404 = call i64 @rt_string_length(i64 %t6402)
  %t6405 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t6405)
  %t6406 = and i64 %t6405, -8
  %t6407 = inttoptr i64 %t6406 to ptr
  %t6408 = load i64, ptr %t6407
  %t6409 = inttoptr i64 %t6408 to ptr
  %t6410 = musttail call fastcc i64 %t6409(i64 %t6405, i64 4, i64 %t6402, i64 %t6404, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6410
else2147:
  %t6411 = load i64, ptr @.sym.slot.257
  %t6412 = icmp eq i64 %t6411, 0
  br i1 %t6412, label %intern2148, label %interned2149
intern2148:
  %t6413 = call i64 @rt_intern(ptr @.str.sym.256)
  store i64 %t6413, ptr @.sym.slot.257
  br label %interned2149
interned2149:
  %t6414 = phi i64 [ %t6411, %else2147 ], [ %t6413, %intern2148 ]
  %t6415 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t6415)
  %t6416 = and i64 %t6415, -8
  %t6417 = inttoptr i64 %t6416 to ptr
  %t6418 = load i64, ptr %t6417
  %t6419 = inttoptr i64 %t6418 to ptr
  %t6420 = musttail call fastcc i64 %t6419(i64 %t6415, i64 2, i64 %t6414, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6420
}

define fastcc i64 @"emit.internal:code:%port-rtd"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6425 = icmp eq i64 %argc, 0
  br i1 %t6425, label %argok2151, label %arityerr2150
arityerr2150:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.341)
  unreachable
argok2151:
  %t6426 = load i64, ptr @"emit.internal:%port-rtd-cell"
  %t6427 = icmp ne i64 %t6426, 1
  br i1 %t6427, label %then2152, label %else2153
then2152:
  %t6428 = load i64, ptr @"emit.internal:%port-rtd-cell"
  ret i64 %t6428
else2153:
  %t6429 = ptrtoint ptr @.str.obj.343 to i64
  %t6430 = or i64 %t6429, 7
  %t6431 = call i64 @rt_make_record_type(i64 %t6430)
  %t6432 = call i64 @rt_root_slot(ptr @"emit.internal:%port-rtd-cell", i64 %t6431)
  store i64 %t6432, ptr @"emit.internal:%port-rtd-cell"
  %t6433 = load i64, ptr @"emit.internal:%port-rtd-cell"
  ret i64 %t6433
}

define fastcc i64 @"emit.internal:code:%make-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6437 = icmp eq i64 %argc, 6
  br i1 %t6437, label %argok2155, label %arityerr2154
arityerr2154:
  call void @rt_arity_error(i64 6, i64 %argc, ptr @.proc.345)
  unreachable
argok2155:
  %t6438 = load i64, ptr @"emit.internal:%port-rtd"
  call void @rt_check_callable(i64 %t6438)
  %t6439 = and i64 %t6438, -8
  %t6440 = inttoptr i64 %t6439 to ptr
  %t6441 = load i64, ptr %t6440
  %t6442 = inttoptr i64 %t6441 to ptr
  %t6443 = call fastcc i64%t6442(i64 %t6438, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6444 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t6444)
  %t6445 = and i64 %t6444, -8
  %t6446 = inttoptr i64 %t6445 to ptr
  %t6447 = load i64, ptr %t6446
  %t6448 = inttoptr i64 %t6447 to ptr
  %t6449 = call fastcc i64%t6448(i64 %t6444, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6450 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t6450)
  %t6451 = and i64 %t6450, -8
  %t6452 = inttoptr i64 %t6451 to ptr
  %t6453 = load i64, ptr %t6452
  %t6454 = inttoptr i64 %t6453 to ptr
  %t6455 = call fastcc i64%t6454(i64 %t6450, i64 1, i64 %t6449, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6456 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t6456)
  %t6457 = and i64 %t6456, -8
  %t6458 = inttoptr i64 %t6457 to ptr
  %t6459 = load i64, ptr %t6458
  %t6460 = inttoptr i64 %t6459 to ptr
  %t6461 = call fastcc i64%t6460(i64 %t6456, i64 8, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %t6455, i64 1, ptr null)
  %t6462 = call i64 @rt_make_record(i64 %t6443, i64 %t6461)
  ret i64 %t6462
}

define fastcc i64 @"emit.internal:code:%make-binary-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6466 = icmp eq i64 %argc, 4
  br i1 %t6466, label %argok2157, label %arityerr2156
arityerr2156:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.347)
  unreachable
argok2157:
  %t6467 = load i64, ptr @"emit.internal:%port-rtd"
  call void @rt_check_callable(i64 %t6467)
  %t6468 = and i64 %t6467, -8
  %t6469 = inttoptr i64 %t6468 to ptr
  %t6470 = load i64, ptr %t6469
  %t6471 = inttoptr i64 %t6470 to ptr
  %t6472 = call fastcc i64%t6471(i64 %t6467, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6473 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t6473)
  %t6474 = and i64 %t6473, -8
  %t6475 = inttoptr i64 %t6474 to ptr
  %t6476 = load i64, ptr %t6475
  %t6477 = inttoptr i64 %t6476 to ptr
  %t6478 = call fastcc i64%t6477(i64 %t6473, i64 8, i64 1, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 1, i64 1, i64 257, ptr null)
  %t6479 = call i64 @rt_make_record(i64 %t6472, i64 %t6478)
  ret i64 %t6479
}

define fastcc i64 @"emit.internal:code:%port-buf"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6483 = icmp eq i64 %argc, 1
  br i1 %t6483, label %argok2159, label %arityerr2158
arityerr2158:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.349)
  unreachable
argok2159:
  %t6484 = call i64 @rt_record_ref(i64 %a0, i64 16)
  ret i64 %t6484
}

define fastcc i64 @"emit.internal:code:%port-more"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6488 = icmp eq i64 %argc, 1
  br i1 %t6488, label %argok2161, label %arityerr2160
arityerr2160:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.351)
  unreachable
argok2161:
  %t6489 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t6490 = call i64 @rt_pair_p(i64 %t6489)
  %t6491 = icmp ne i64 %t6490, 1
  br i1 %t6491, label %then2162, label %else2163
then2162:
  %t6492 = call i64 @rt_car(i64 %t6489)
  ret i64 %t6492
else2163:
  ret i64 1
}

define fastcc i64 @"emit.internal:code_1514"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6496 = icmp eq i64 %argc, 0
  br i1 %t6496, label %argok2165, label %arityerr2164
arityerr2164:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.353)
  unreachable
argok2165:
  %t6497 = and i64 %self, -8
  %t6498 = inttoptr i64 %t6497 to ptr
  %t6499 = getelementptr i64, ptr %t6498, i64 1
  %t6500 = load i64, ptr %t6499
  %t6501 = call i64 @rt_record_ref(i64 %t6500, i64 16)
  %t6502 = and i64 %self, -8
  %t6503 = inttoptr i64 %t6502 to ptr
  %t6504 = getelementptr i64, ptr %t6503, i64 1
  %t6505 = load i64, ptr %t6504
  %t6506 = call i64 @rt_record_ref(i64 %t6505, i64 56)
  %t6507 = icmp ne i64 %t6506, 1
  br i1 %t6507, label %then2166, label %else2167
then2166:
  %t6508 = call i64 @rt_bytevector_length(i64 %t6501)
  br label %merge2168
else2167:
  %t6509 = call i64 @rt_string_length(i64 %t6501)
  br label %merge2168
merge2168:
  %t6510 = phi i64 [ %t6508, %then2166 ], [ %t6509, %else2167 ]
  %t6511 = and i64 %self, -8
  %t6512 = inttoptr i64 %t6511 to ptr
  %t6513 = getelementptr i64, ptr %t6512, i64 2
  %t6514 = load i64, ptr %t6513
  %t6515 = or i64 %t6514, %t6510
  %t6516 = and i64 %t6515, 7
  %t6517 = icmp eq i64 %t6516, 0
  br i1 %t6517, label %fixfast2169, label %fixslow2170
fixfast2169:
  %t6518 = icmp slt i64 %t6514, %t6510
  %t6519 = select i1 %t6518, i64 257, i64 1
  br label %fixmerge2171
fixslow2170:
  %t6520 = call i64 @rt_lt(i64 %t6514, i64 %t6510)
  br label %fixmerge2171
fixmerge2171:
  %t6521 = phi i64 [ %t6519, %fixfast2169 ], [ %t6520, %fixslow2170 ]
  %t6522 = icmp ne i64 %t6521, 1
  br i1 %t6522, label %then2172, label %else2173
then2172:
  ret i64 %t6501
else2173:
  %t6523 = and i64 %self, -8
  %t6524 = inttoptr i64 %t6523 to ptr
  %t6525 = getelementptr i64, ptr %t6524, i64 3
  %t6526 = load i64, ptr %t6525
  %t6527 = call i64 @rt_input_refill(i64 %t6526)
  %t6528 = icmp ne i64 %t6527, 1
  br i1 %t6528, label %then2174, label %else2175
then2174:
  %t6529 = and i64 %self, -8
  %t6530 = inttoptr i64 %t6529 to ptr
  %t6531 = getelementptr i64, ptr %t6530, i64 1
  %t6532 = load i64, ptr %t6531
  %t6533 = call i64 @rt_record_set(i64 %t6532, i64 16, i64 %t6527)
  %t6534 = musttail call fastcc i64 @"emit.internal:code_1514"(i64 %self, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6534
else2175:
  ret i64 1
}

define fastcc i64 @"emit.internal:code_1512"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6535 = icmp eq i64 %argc, 1
  br i1 %t6535, label %argok2177, label %arityerr2176
arityerr2176:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok2177:
  %t6536 = call ptr @rt_alloc_words(i64 5)
  %t6537 = ptrtoint ptr %t6536 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1514" to i64), ptr %t6536
  %t6538 = or i64 %t6537, 4
  %t6539 = and i64 %self, -8
  %t6540 = inttoptr i64 %t6539 to ptr
  %t6541 = getelementptr i64, ptr %t6540, i64 1
  %t6542 = load i64, ptr %t6541
  %t6543 = getelementptr i64, ptr %t6536, i64 1
  store i64 %t6542, ptr %t6543
  %t6544 = getelementptr i64, ptr %t6536, i64 2
  store i64 %a0, ptr %t6544
  %t6545 = and i64 %self, -8
  %t6546 = inttoptr i64 %t6545 to ptr
  %t6547 = getelementptr i64, ptr %t6546, i64 2
  %t6548 = load i64, ptr %t6547
  %t6549 = getelementptr i64, ptr %t6536, i64 3
  store i64 %t6548, ptr %t6549
  %t6550 = getelementptr i64, ptr %t6536, i64 4
  store i64 %t6538, ptr %t6550
  %t6551 = musttail call fastcc i64 @"emit.internal:code_1514"(i64 %t6538, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6551
}

define fastcc i64 @"emit.internal:code:%file-source"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6552 = icmp eq i64 %argc, 2
  br i1 %t6552, label %argok2179, label %arityerr2178
arityerr2178:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.355)
  unreachable
argok2179:
  %t6553 = call ptr @rt_alloc_words(i64 3)
  %t6554 = ptrtoint ptr %t6553 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1512" to i64), ptr %t6553
  %t6555 = getelementptr i64, ptr %t6553, i64 1
  store i64 %a0, ptr %t6555
  %t6556 = getelementptr i64, ptr %t6553, i64 2
  store i64 %a1, ptr %t6556
  %t6557 = or i64 %t6554, 4
  ret i64 %t6557
}

define fastcc i64 @"emit.internal:code:%port-compact!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6561 = icmp eq i64 %argc, 1
  br i1 %t6561, label %argok2181, label %arityerr2180
arityerr2180:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.357)
  unreachable
argok2181:
  %t6562 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t6563 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t6564 = call i64 @rt_pair_p(i64 %t6563)
  %t6565 = icmp ne i64 %t6564, 1
  br i1 %t6565, label %then2182, label %else2183
then2182:
  %t6566 = or i64 32768, %t6562
  %t6567 = and i64 %t6566, 7
  %t6568 = icmp eq i64 %t6567, 0
  br i1 %t6568, label %fixfast2185, label %fixslow2186
fixfast2185:
  %t6569 = icmp slt i64 32768, %t6562
  %t6570 = select i1 %t6569, i64 257, i64 1
  br label %fixmerge2187
fixslow2186:
  %t6571 = call i64 @rt_lt(i64 32768, i64 %t6562)
  br label %fixmerge2187
fixmerge2187:
  %t6572 = phi i64 [ %t6570, %fixfast2185 ], [ %t6571, %fixslow2186 ]
  %t6573 = icmp ne i64 %t6572, 1
  br i1 %t6573, label %then2188, label %else2189
then2188:
  br label %merge2190
else2189:
  %t6574 = or i64 32768, %t6562
  %t6575 = and i64 %t6574, 7
  %t6576 = icmp eq i64 %t6575, 0
  br i1 %t6576, label %fixfast2191, label %fixslow2192
fixfast2191:
  %t6577 = icmp eq i64 32768, %t6562
  %t6578 = select i1 %t6577, i64 257, i64 1
  br label %fixmerge2193
fixslow2192:
  %t6579 = call i64 @rt_num_eq(i64 32768, i64 %t6562)
  br label %fixmerge2193
fixmerge2193:
  %t6580 = phi i64 [ %t6578, %fixfast2191 ], [ %t6579, %fixslow2192 ]
  br label %merge2190
merge2190:
  %t6581 = phi i64 [ 257, %then2188 ], [ %t6580, %fixmerge2193 ]
  br label %merge2184
else2183:
  br label %merge2184
merge2184:
  %t6582 = phi i64 [ %t6581, %merge2190 ], [ 1, %else2183 ]
  %t6583 = icmp ne i64 %t6582, 1
  br i1 %t6583, label %then2194, label %else2195
then2194:
  %t6584 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t6585 = call i64 @rt_string_length(i64 %t6584)
  %t6586 = or i64 %t6585, %t6562
  %t6587 = and i64 %t6586, 7
  %t6588 = icmp eq i64 %t6587, 0
  br i1 %t6588, label %fixfast2196, label %fixslow2197
fixfast2196:
  %t6589 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6585, i64 %t6562)
  %t6590 = extractvalue {i64, i1} %t6589, 0
  %t6591 = extractvalue {i64, i1} %t6589, 1
  br i1 %t6591, label %fixslow2197, label %fixmerge2198
fixslow2197:
  %t6592 = call i64 @rt_sub(i64 %t6585, i64 %t6562)
  br label %fixmerge2198
fixmerge2198:
  %t6593 = phi i64 [ %t6590, %fixfast2196 ], [ %t6592, %fixslow2197 ]
  %t6594 = or i64 64, %t6593
  %t6595 = and i64 %t6594, 7
  %t6596 = icmp eq i64 %t6595, 0
  br i1 %t6596, label %fixfast2199, label %fixslow2200
fixfast2199:
  %t6597 = ashr i64 64, 3
  %t6598 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t6597, i64 %t6593)
  %t6599 = extractvalue {i64, i1} %t6598, 0
  %t6600 = extractvalue {i64, i1} %t6598, 1
  br i1 %t6600, label %fixslow2200, label %fixmerge2201
fixslow2200:
  %t6601 = call i64 @rt_mul(i64 64, i64 %t6593)
  br label %fixmerge2201
fixmerge2201:
  %t6602 = phi i64 [ %t6599, %fixfast2199 ], [ %t6601, %fixslow2200 ]
  %t6603 = or i64 %t6602, %t6585
  %t6604 = and i64 %t6603, 7
  %t6605 = icmp eq i64 %t6604, 0
  br i1 %t6605, label %fixfast2202, label %fixslow2203
fixfast2202:
  %t6606 = icmp slt i64 %t6602, %t6585
  %t6607 = select i1 %t6606, i64 257, i64 1
  br label %fixmerge2204
fixslow2203:
  %t6608 = call i64 @rt_lt(i64 %t6602, i64 %t6585)
  br label %fixmerge2204
fixmerge2204:
  %t6609 = phi i64 [ %t6607, %fixfast2202 ], [ %t6608, %fixslow2203 ]
  %t6610 = icmp ne i64 %t6609, 1
  br i1 %t6610, label %then2205, label %else2206
then2205:
  br label %merge2207
else2206:
  %t6611 = or i64 %t6602, %t6585
  %t6612 = and i64 %t6611, 7
  %t6613 = icmp eq i64 %t6612, 0
  br i1 %t6613, label %fixfast2208, label %fixslow2209
fixfast2208:
  %t6614 = icmp eq i64 %t6602, %t6585
  %t6615 = select i1 %t6614, i64 257, i64 1
  br label %fixmerge2210
fixslow2209:
  %t6616 = call i64 @rt_num_eq(i64 %t6602, i64 %t6585)
  br label %fixmerge2210
fixmerge2210:
  %t6617 = phi i64 [ %t6615, %fixfast2208 ], [ %t6616, %fixslow2209 ]
  br label %merge2207
merge2207:
  %t6618 = phi i64 [ 257, %then2205 ], [ %t6617, %fixmerge2210 ]
  %t6619 = icmp ne i64 %t6618, 1
  br i1 %t6619, label %then2211, label %else2212
then2211:
  %t6620 = call i64 @rt_cdr(i64 %t6563)
  %t6621 = call i64 @rt_input_drop(i64 %t6620, i64 %t6562)
  %t6622 = call i64 @rt_record_set(i64 %a0, i64 16, i64 %t6621)
  %t6623 = call i64 @rt_record_set(i64 %a0, i64 24, i64 0)
  ret i64 %t6623
else2212:
  ret i64 17
else2195:
  ret i64 17
}

define i64 @"emit.internal:__init_1"() {
entry:
  %t11 = ptrtoint ptr @"clo.emit.internal:code:list" to i64
  %t12 = or i64 %t11, 4
  %t13 = call i64 @rt_root_slot(ptr @"emit.internal:list", i64 %t12)
  store i64 %t13, ptr @"emit.internal:list"
  ret i64 17
}

define i64 @"emit.internal:__init_2"() {
entry:
  %t17 = ptrtoint ptr @"clo.emit.internal:code:caar" to i64
  %t18 = or i64 %t17, 4
  %t19 = call i64 @rt_root_slot(ptr @"emit.internal:caar", i64 %t18)
  store i64 %t19, ptr @"emit.internal:caar"
  ret i64 17
}

define i64 @"emit.internal:__init_3"() {
entry:
  %t23 = ptrtoint ptr @"clo.emit.internal:code:cadr" to i64
  %t24 = or i64 %t23, 4
  %t25 = call i64 @rt_root_slot(ptr @"emit.internal:cadr", i64 %t24)
  store i64 %t25, ptr @"emit.internal:cadr"
  ret i64 17
}

define i64 @"emit.internal:__init_4"() {
entry:
  %t29 = ptrtoint ptr @"clo.emit.internal:code:cdar" to i64
  %t30 = or i64 %t29, 4
  %t31 = call i64 @rt_root_slot(ptr @"emit.internal:cdar", i64 %t30)
  store i64 %t31, ptr @"emit.internal:cdar"
  ret i64 17
}

define i64 @"emit.internal:__init_5"() {
entry:
  %t35 = ptrtoint ptr @"clo.emit.internal:code:cddr" to i64
  %t36 = or i64 %t35, 4
  %t37 = call i64 @rt_root_slot(ptr @"emit.internal:cddr", i64 %t36)
  store i64 %t37, ptr @"emit.internal:cddr"
  ret i64 17
}

define i64 @"emit.internal:__init_6"() {
entry:
  %t46 = ptrtoint ptr @"clo.emit.internal:code:caaar" to i64
  %t47 = or i64 %t46, 4
  %t48 = call i64 @rt_root_slot(ptr @"emit.internal:caaar", i64 %t47)
  store i64 %t48, ptr @"emit.internal:caaar"
  ret i64 17
}

define i64 @"emit.internal:__init_7"() {
entry:
  %t57 = ptrtoint ptr @"clo.emit.internal:code:caadr" to i64
  %t58 = or i64 %t57, 4
  %t59 = call i64 @rt_root_slot(ptr @"emit.internal:caadr", i64 %t58)
  store i64 %t59, ptr @"emit.internal:caadr"
  ret i64 17
}

define i64 @"emit.internal:__init_8"() {
entry:
  %t68 = ptrtoint ptr @"clo.emit.internal:code:cadar" to i64
  %t69 = or i64 %t68, 4
  %t70 = call i64 @rt_root_slot(ptr @"emit.internal:cadar", i64 %t69)
  store i64 %t70, ptr @"emit.internal:cadar"
  ret i64 17
}

define i64 @"emit.internal:__init_9"() {
entry:
  %t79 = ptrtoint ptr @"clo.emit.internal:code:caddr" to i64
  %t80 = or i64 %t79, 4
  %t81 = call i64 @rt_root_slot(ptr @"emit.internal:caddr", i64 %t80)
  store i64 %t81, ptr @"emit.internal:caddr"
  ret i64 17
}

define i64 @"emit.internal:__init_10"() {
entry:
  %t90 = ptrtoint ptr @"clo.emit.internal:code:cdaar" to i64
  %t91 = or i64 %t90, 4
  %t92 = call i64 @rt_root_slot(ptr @"emit.internal:cdaar", i64 %t91)
  store i64 %t92, ptr @"emit.internal:cdaar"
  ret i64 17
}

define i64 @"emit.internal:__init_11"() {
entry:
  %t101 = ptrtoint ptr @"clo.emit.internal:code:cdadr" to i64
  %t102 = or i64 %t101, 4
  %t103 = call i64 @rt_root_slot(ptr @"emit.internal:cdadr", i64 %t102)
  store i64 %t103, ptr @"emit.internal:cdadr"
  ret i64 17
}

define i64 @"emit.internal:__init_12"() {
entry:
  %t112 = ptrtoint ptr @"clo.emit.internal:code:cddar" to i64
  %t113 = or i64 %t112, 4
  %t114 = call i64 @rt_root_slot(ptr @"emit.internal:cddar", i64 %t113)
  store i64 %t114, ptr @"emit.internal:cddar"
  ret i64 17
}

define i64 @"emit.internal:__init_13"() {
entry:
  %t123 = ptrtoint ptr @"clo.emit.internal:code:cdddr" to i64
  %t124 = or i64 %t123, 4
  %t125 = call i64 @rt_root_slot(ptr @"emit.internal:cdddr", i64 %t124)
  store i64 %t125, ptr @"emit.internal:cdddr"
  ret i64 17
}

define i64 @"emit.internal:__init_14"() {
entry:
  %t179 = ptrtoint ptr @"clo.emit.internal:code:length" to i64
  %t180 = or i64 %t179, 4
  %t181 = call i64 @rt_root_slot(ptr @"emit.internal:length", i64 %t180)
  store i64 %t181, ptr @"emit.internal:length"
  ret i64 17
}

define i64 @"emit.internal:__init_15"() {
entry:
  %t193 = ptrtoint ptr @"clo.emit.internal:code:reverse" to i64
  %t194 = or i64 %t193, 4
  %t195 = call i64 @rt_root_slot(ptr @"emit.internal:reverse", i64 %t194)
  store i64 %t195, ptr @"emit.internal:reverse"
  ret i64 17
}

define i64 @"emit.internal:__init_16"() {
entry:
  %t222 = ptrtoint ptr @"clo.emit.internal:code:filter" to i64
  %t223 = or i64 %t222, 4
  %t224 = call i64 @rt_root_slot(ptr @"emit.internal:filter", i64 %t223)
  store i64 %t224, ptr @"emit.internal:filter"
  ret i64 17
}

define i64 @"emit.internal:__init_17"() {
entry:
  %t241 = ptrtoint ptr @"clo.emit.internal:code:fold-right" to i64
  %t242 = or i64 %t241, 4
  %t243 = call i64 @rt_root_slot(ptr @"emit.internal:fold-right", i64 %t242)
  store i64 %t243, ptr @"emit.internal:fold-right"
  ret i64 17
}

define i64 @"emit.internal:__init_18"() {
entry:
  %t252 = ptrtoint ptr @"clo.emit.internal:code:cadddr" to i64
  %t253 = or i64 %t252, 4
  %t254 = call i64 @rt_root_slot(ptr @"emit.internal:cadddr", i64 %t253)
  store i64 %t254, ptr @"emit.internal:cadddr"
  ret i64 17
}

define i64 @"emit.internal:__init_19"() {
entry:
  %t291 = ptrtoint ptr @"clo.emit.internal:code:iota" to i64
  %t292 = or i64 %t291, 4
  %t293 = call i64 @rt_root_slot(ptr @"emit.internal:iota", i64 %t292)
  store i64 %t293, ptr @"emit.internal:iota"
  ret i64 17
}

define i64 @"emit.internal:__init_20"() {
entry:
  %t296 = ptrtoint ptr @"clo.emit.internal:code:void" to i64
  %t297 = or i64 %t296, 4
  %t298 = call i64 @rt_root_slot(ptr @"emit.internal:void", i64 %t297)
  store i64 %t298, ptr @"emit.internal:void"
  ret i64 17
}

define i64 @"emit.internal:__init_21"() {
entry:
  %t387 = ptrtoint ptr @"clo.emit.internal:code:%digit-in-radix" to i64
  %t388 = or i64 %t387, 4
  %t389 = call i64 @rt_root_slot(ptr @"emit.internal:%digit-in-radix", i64 %t388)
  store i64 %t389, ptr @"emit.internal:%digit-in-radix"
  ret i64 17
}

define i64 @"emit.internal:__init_22"() {
entry:
  %t438 = ptrtoint ptr @"clo.emit.internal:code:%radix-digits" to i64
  %t439 = or i64 %t438, 4
  %t440 = call i64 @rt_root_slot(ptr @"emit.internal:%radix-digits", i64 %t439)
  store i64 %t440, ptr @"emit.internal:%radix-digits"
  ret i64 17
}

define i64 @"emit.internal:__init_23"() {
entry:
  %t507 = ptrtoint ptr @"clo.emit.internal:code:%string->int" to i64
  %t508 = or i64 %t507, 4
  %t509 = call i64 @rt_root_slot(ptr @"emit.internal:%string->int", i64 %t508)
  store i64 %t509, ptr @"emit.internal:%string->int"
  ret i64 17
}

define i64 @"emit.internal:__init_24"() {
entry:
  %t510 = call i64 @rt_root_slot(ptr @"emit.internal:*winds*", i64 2)
  store i64 %t510, ptr @"emit.internal:*winds*"
  ret i64 17
}

define i64 @"emit.internal:__init_25"() {
entry:
  %t535 = ptrtoint ptr @"clo.emit.internal:code:%unwind-to" to i64
  %t536 = or i64 %t535, 4
  %t537 = call i64 @rt_root_slot(ptr @"emit.internal:%unwind-to", i64 %t536)
  store i64 %t537, ptr @"emit.internal:%unwind-to"
  ret i64 17
}

define i64 @"emit.internal:__init_26"() {
entry:
  %t545 = ptrtoint ptr @"clo.emit.internal:code:unwind-all!" to i64
  %t546 = or i64 %t545, 4
  %t547 = call i64 @rt_root_slot(ptr @"emit.internal:unwind-all!", i64 %t546)
  store i64 %t547, ptr @"emit.internal:unwind-all!"
  ret i64 17
}

define i64 @"emit.internal:__init_27"() {
entry:
  %t658 = ptrtoint ptr @"clo.emit.internal:code:dynamic-wind" to i64
  %t659 = or i64 %t658, 4
  %t660 = call i64 @rt_root_slot(ptr @"emit.internal:dynamic-wind", i64 %t659)
  store i64 %t660, ptr @"emit.internal:dynamic-wind"
  ret i64 17
}

define i64 @"emit.internal:__init_28"() {
entry:
  %t698 = ptrtoint ptr @"clo.emit.internal:code:list->vector" to i64
  %t699 = or i64 %t698, 4
  %t700 = call i64 @rt_root_slot(ptr @"emit.internal:list->vector", i64 %t699)
  store i64 %t700, ptr @"emit.internal:list->vector"
  ret i64 17
}

define i64 @"emit.internal:__init_29"() {
entry:
  %t738 = ptrtoint ptr @"clo.emit.internal:code:list->bytevector" to i64
  %t739 = or i64 %t738, 4
  %t740 = call i64 @rt_root_slot(ptr @"emit.internal:list->bytevector", i64 %t739)
  store i64 %t740, ptr @"emit.internal:list->bytevector"
  ret i64 17
}

define i64 @"emit.internal:__init_30"() {
entry:
  %t767 = ptrtoint ptr @"clo.emit.internal:code:values" to i64
  %t768 = or i64 %t767, 4
  %t769 = call i64 @rt_root_slot(ptr @"emit.internal:values", i64 %t768)
  store i64 %t769, ptr @"emit.internal:values"
  ret i64 17
}

define i64 @"emit.internal:__init_31"() {
entry:
  %t811 = ptrtoint ptr @"clo.emit.internal:code:call-with-values" to i64
  %t812 = or i64 %t811, 4
  %t813 = call i64 @rt_root_slot(ptr @"emit.internal:call-with-values", i64 %t812)
  store i64 %t813, ptr @"emit.internal:call-with-values"
  ret i64 17
}

define i64 @"emit.internal:__init_32"() {
entry:
  %t863 = ptrtoint ptr @"clo.emit.internal:code:rd-ws?" to i64
  %t864 = or i64 %t863, 4
  %t865 = call i64 @rt_root_slot(ptr @"emit.internal:rd-ws?", i64 %t864)
  store i64 %t865, ptr @"emit.internal:rd-ws?"
  ret i64 17
}

define i64 @"emit.internal:__init_33"() {
entry:
  %t883 = ptrtoint ptr @"clo.emit.internal:code:rd-digit?" to i64
  %t884 = or i64 %t883, 4
  %t885 = call i64 @rt_root_slot(ptr @"emit.internal:rd-digit?", i64 %t884)
  store i64 %t885, ptr @"emit.internal:rd-digit?"
  ret i64 17
}

define i64 @"emit.internal:__init_34"() {
entry:
  %t942 = ptrtoint ptr @"clo.emit.internal:code:rd-delim?" to i64
  %t943 = or i64 %t942, 4
  %t944 = call i64 @rt_root_slot(ptr @"emit.internal:rd-delim?", i64 %t943)
  store i64 %t944, ptr @"emit.internal:rd-delim?"
  ret i64 17
}

define i64 @"emit.internal:__init_35"() {
entry:
  %t954 = ptrtoint ptr @"clo.emit.internal:code:rd-fail-code" to i64
  %t955 = or i64 %t954, 4
  %t956 = call i64 @rt_root_slot(ptr @"emit.internal:rd-fail-code", i64 %t955)
  store i64 %t956, ptr @"emit.internal:rd-fail-code"
  ret i64 17
}

define i64 @"emit.internal:__init_36"() {
entry:
  %t965 = ptrtoint ptr @"clo.emit.internal:code:rd-fail?" to i64
  %t966 = or i64 %t965, 4
  %t967 = call i64 @rt_root_slot(ptr @"emit.internal:rd-fail?", i64 %t966)
  store i64 %t967, ptr @"emit.internal:rd-fail?"
  ret i64 17
}

define i64 @"emit.internal:__init_37"() {
entry:
  %t985 = ptrtoint ptr @"clo.emit.internal:code:rd-fail-pos" to i64
  %t986 = or i64 %t985, 4
  %t987 = call i64 @rt_root_slot(ptr @"emit.internal:rd-fail-pos", i64 %t986)
  store i64 %t987, ptr @"emit.internal:rd-fail-pos"
  ret i64 17
}

define i64 @"emit.internal:__init_38"() {
entry:
  %t996 = ptrtoint ptr @"clo.emit.internal:code:rd-fail" to i64
  %t997 = or i64 %t996, 4
  %t998 = call i64 @rt_root_slot(ptr @"emit.internal:rd-fail", i64 %t997)
  store i64 %t998, ptr @"emit.internal:rd-fail"
  ret i64 17
}

define i64 @"emit.internal:__init_39"() {
entry:
  %t999 = call i64 @rt_root_slot(ptr @"emit.internal:rd-more", i64 1)
  store i64 %t999, ptr @"emit.internal:rd-more"
  ret i64 17
}

define i64 @"emit.internal:__init_40"() {
entry:
  %t1002 = ptrtoint ptr @"clo.emit.internal:code:rd-set-more!" to i64
  %t1003 = or i64 %t1002, 4
  %t1004 = call i64 @rt_root_slot(ptr @"emit.internal:rd-set-more!", i64 %t1003)
  store i64 %t1004, ptr @"emit.internal:rd-set-more!"
  ret i64 17
}

define i64 @"emit.internal:__init_41"() {
entry:
  %t1014 = ptrtoint ptr @"clo.emit.internal:code:rd-refill" to i64
  %t1015 = or i64 %t1014, 4
  %t1016 = call i64 @rt_root_slot(ptr @"emit.internal:rd-refill", i64 %t1015)
  store i64 %t1016, ptr @"emit.internal:rd-refill"
  ret i64 17
}

define i64 @"emit.internal:__init_42"() {
entry:
  %t1040 = ptrtoint ptr @"clo.emit.internal:code:rd-view-past" to i64
  %t1041 = or i64 %t1040, 4
  %t1042 = call i64 @rt_root_slot(ptr @"emit.internal:rd-view-past", i64 %t1041)
  store i64 %t1042, ptr @"emit.internal:rd-view-past"
  ret i64 17
}

define i64 @"emit.internal:__init_43"() {
entry:
  %t1069 = ptrtoint ptr @"clo.emit.internal:code:rd-latest" to i64
  %t1070 = or i64 %t1069, 4
  %t1071 = call i64 @rt_root_slot(ptr @"emit.internal:rd-latest", i64 %t1070)
  store i64 %t1071, ptr @"emit.internal:rd-latest"
  ret i64 17
}

define i64 @"emit.internal:__init_44"() {
entry:
  %t1109 = ptrtoint ptr @"clo.emit.internal:code:rd-state" to i64
  %t1110 = or i64 %t1109, 4
  %t1111 = call i64 @rt_root_slot(ptr @"emit.internal:rd-state", i64 %t1110)
  store i64 %t1111, ptr @"emit.internal:rd-state"
  ret i64 17
}

define i64 @"emit.internal:__init_45"() {
entry:
  %t1137 = ptrtoint ptr @"clo.emit.internal:code:rd-state-from-cell" to i64
  %t1138 = or i64 %t1137, 4
  %t1139 = call i64 @rt_root_slot(ptr @"emit.internal:rd-state-from-cell", i64 %t1138)
  store i64 %t1139, ptr @"emit.internal:rd-state-from-cell"
  ret i64 17
}

define i64 @"emit.internal:__init_46"() {
entry:
  %t1148 = ptrtoint ptr @"clo.emit.internal:code:rd-state-child" to i64
  %t1149 = or i64 %t1148, 4
  %t1150 = call i64 @rt_root_slot(ptr @"emit.internal:rd-state-child", i64 %t1149)
  store i64 %t1150, ptr @"emit.internal:rd-state-child"
  ret i64 17
}

define i64 @"emit.internal:__init_47"() {
entry:
  %t1154 = ptrtoint ptr @"clo.emit.internal:code:rd-fold?" to i64
  %t1155 = or i64 %t1154, 4
  %t1156 = call i64 @rt_root_slot(ptr @"emit.internal:rd-fold?", i64 %t1155)
  store i64 %t1156, ptr @"emit.internal:rd-fold?"
  ret i64 17
}

define i64 @"emit.internal:__init_48"() {
entry:
  %t1160 = ptrtoint ptr @"clo.emit.internal:code:rd-set-fold!" to i64
  %t1161 = or i64 %t1160, 4
  %t1162 = call i64 @rt_root_slot(ptr @"emit.internal:rd-set-fold!", i64 %t1161)
  store i64 %t1162, ptr @"emit.internal:rd-set-fold!"
  ret i64 17
}

define i64 @"emit.internal:__init_49"() {
entry:
  %t1252 = ptrtoint ptr @"clo.emit.internal:code:rd-match-at?" to i64
  %t1253 = or i64 %t1252, 4
  %t1254 = call i64 @rt_root_slot(ptr @"emit.internal:rd-match-at?", i64 %t1253)
  store i64 %t1254, ptr @"emit.internal:rd-match-at?"
  ret i64 17
}

define i64 @"emit.internal:__init_50"() {
entry:
  %t1289 = ptrtoint ptr @"clo.emit.internal:code:rd-directive-end" to i64
  %t1290 = or i64 %t1289, 4
  %t1291 = call i64 @rt_root_slot(ptr @"emit.internal:rd-directive-end", i64 %t1290)
  store i64 %t1291, ptr @"emit.internal:rd-directive-end"
  ret i64 17
}

define i64 @"emit.internal:__init_51"() {
entry:
  %t1347 = ptrtoint ptr @"clo.emit.internal:code:rd-skip-line" to i64
  %t1348 = or i64 %t1347, 4
  %t1349 = call i64 @rt_root_slot(ptr @"emit.internal:rd-skip-line", i64 %t1348)
  store i64 %t1349, ptr @"emit.internal:rd-skip-line"
  ret i64 17
}

define i64 @"emit.internal:__init_52"() {
entry:
  %t1393 = ptrtoint ptr @"clo.emit.internal:code:rd-block-open?" to i64
  %t1394 = or i64 %t1393, 4
  %t1395 = call i64 @rt_root_slot(ptr @"emit.internal:rd-block-open?", i64 %t1394)
  store i64 %t1395, ptr @"emit.internal:rd-block-open?"
  ret i64 17
}

define i64 @"emit.internal:__init_53"() {
entry:
  %t1553 = ptrtoint ptr @"clo.emit.internal:code:rd-skip-block" to i64
  %t1554 = or i64 %t1553, 4
  %t1555 = call i64 @rt_root_slot(ptr @"emit.internal:rd-skip-block", i64 %t1554)
  store i64 %t1555, ptr @"emit.internal:rd-skip-block"
  ret i64 17
}

define i64 @"emit.internal:__init_54"() {
entry:
  %t1732 = ptrtoint ptr @"clo.emit.internal:code:rd-skip-ws" to i64
  %t1733 = or i64 %t1732, 4
  %t1734 = call i64 @rt_root_slot(ptr @"emit.internal:rd-skip-ws", i64 %t1733)
  store i64 %t1734, ptr @"emit.internal:rd-skip-ws"
  ret i64 17
}

define i64 @"emit.internal:__init_55"() {
entry:
  %t1780 = ptrtoint ptr @"clo.emit.internal:code:rd-token-end" to i64
  %t1781 = or i64 %t1780, 4
  %t1782 = call i64 @rt_root_slot(ptr @"emit.internal:rd-token-end", i64 %t1781)
  store i64 %t1782, ptr @"emit.internal:rd-token-end"
  ret i64 17
}

define i64 @"emit.internal:__init_56"() {
entry:
  %t1814 = ptrtoint ptr @"clo.emit.internal:code:rd-all-digits?" to i64
  %t1815 = or i64 %t1814, 4
  %t1816 = call i64 @rt_root_slot(ptr @"emit.internal:rd-all-digits?", i64 %t1815)
  store i64 %t1816, ptr @"emit.internal:rd-all-digits?"
  ret i64 17
}

define i64 @"emit.internal:__init_57"() {
entry:
  %t1874 = ptrtoint ptr @"clo.emit.internal:code:rd-numeric?" to i64
  %t1875 = or i64 %t1874, 4
  %t1876 = call i64 @rt_root_slot(ptr @"emit.internal:rd-numeric?", i64 %t1875)
  store i64 %t1876, ptr @"emit.internal:rd-numeric?"
  ret i64 17
}

define i64 @"emit.internal:__init_58"() {
entry:
  %t1927 = ptrtoint ptr @"clo.emit.internal:code:rd-digits" to i64
  %t1928 = or i64 %t1927, 4
  %t1929 = call i64 @rt_root_slot(ptr @"emit.internal:rd-digits", i64 %t1928)
  store i64 %t1929, ptr @"emit.internal:rd-digits"
  ret i64 17
}

define i64 @"emit.internal:__init_59"() {
entry:
  %t1980 = ptrtoint ptr @"clo.emit.internal:code:rd-digits-neg" to i64
  %t1981 = or i64 %t1980, 4
  %t1982 = call i64 @rt_root_slot(ptr @"emit.internal:rd-digits-neg", i64 %t1981)
  store i64 %t1982, ptr @"emit.internal:rd-digits-neg"
  ret i64 17
}

define i64 @"emit.internal:__init_60"() {
entry:
  %t2021 = ptrtoint ptr @"clo.emit.internal:code:rd-parse-int" to i64
  %t2022 = or i64 %t2021, 4
  %t2023 = call i64 @rt_root_slot(ptr @"emit.internal:rd-parse-int", i64 %t2022)
  store i64 %t2023, ptr @"emit.internal:rd-parse-int"
  ret i64 17
}

define i64 @"emit.internal:__init_61"() {
entry:
  %t2033 = ptrtoint ptr @"clo.emit.internal:code:rd-dotchar?" to i64
  %t2034 = or i64 %t2033, 4
  %t2035 = call i64 @rt_root_slot(ptr @"emit.internal:rd-dotchar?", i64 %t2034)
  store i64 %t2035, ptr @"emit.internal:rd-dotchar?"
  ret i64 17
}

define i64 @"emit.internal:__init_62"() {
entry:
  %t2053 = ptrtoint ptr @"clo.emit.internal:code:rd-exp-char?" to i64
  %t2054 = or i64 %t2053, 4
  %t2055 = call i64 @rt_root_slot(ptr @"emit.internal:rd-exp-char?", i64 %t2054)
  store i64 %t2055, ptr @"emit.internal:rd-exp-char?"
  ret i64 17
}

define i64 @"emit.internal:__init_63"() {
entry:
  %t2073 = ptrtoint ptr @"clo.emit.internal:code:rd-sign-char?" to i64
  %t2074 = or i64 %t2073, 4
  %t2075 = call i64 @rt_root_slot(ptr @"emit.internal:rd-sign-char?", i64 %t2074)
  store i64 %t2075, ptr @"emit.internal:rd-sign-char?"
  ret i64 17
}

define i64 @"emit.internal:__init_64"() {
entry:
  %t2108 = ptrtoint ptr @"clo.emit.internal:code:rd-scan-digits" to i64
  %t2109 = or i64 %t2108, 4
  %t2110 = call i64 @rt_root_slot(ptr @"emit.internal:rd-scan-digits", i64 %t2109)
  store i64 %t2110, ptr @"emit.internal:rd-scan-digits"
  ret i64 17
}

define i64 @"emit.internal:__init_65"() {
entry:
  %t2299 = ptrtoint ptr @"clo.emit.internal:code:rd-flonum?" to i64
  %t2300 = or i64 %t2299, 4
  %t2301 = call i64 @rt_root_slot(ptr @"emit.internal:rd-flonum?", i64 %t2300)
  store i64 %t2301, ptr @"emit.internal:rd-flonum?"
  ret i64 17
}

define i64 @"emit.internal:__init_66"() {
entry:
  %t2369 = ptrtoint ptr @"clo.emit.internal:code:rd-ci=?" to i64
  %t2370 = or i64 %t2369, 4
  %t2371 = call i64 @rt_root_slot(ptr @"emit.internal:rd-ci=?", i64 %t2370)
  store i64 %t2371, ptr @"emit.internal:rd-ci=?"
  ret i64 17
}

define i64 @"emit.internal:__init_67"() {
entry:
  %t2409 = ptrtoint ptr @"clo.emit.internal:code:rd-nonfinite" to i64
  %t2410 = or i64 %t2409, 4
  %t2411 = call i64 @rt_root_slot(ptr @"emit.internal:rd-nonfinite", i64 %t2410)
  store i64 %t2411, ptr @"emit.internal:rd-nonfinite"
  ret i64 17
}

define i64 @"emit.internal:__init_68"() {
entry:
  %t2482 = ptrtoint ptr @"clo.emit.internal:code:rd-radix-letter" to i64
  %t2483 = or i64 %t2482, 4
  %t2484 = call i64 @rt_root_slot(ptr @"emit.internal:rd-radix-letter", i64 %t2483)
  store i64 %t2484, ptr @"emit.internal:rd-radix-letter"
  ret i64 17
}

define i64 @"emit.internal:__init_69"() {
entry:
  %t2521 = ptrtoint ptr @"clo.emit.internal:code:rd-exactness-letter" to i64
  %t2522 = or i64 %t2521, 4
  %t2523 = call i64 @rt_root_slot(ptr @"emit.internal:rd-exactness-letter", i64 %t2522)
  store i64 %t2523, ptr @"emit.internal:rd-exactness-letter"
  ret i64 17
}

define i64 @"emit.internal:__init_70"() {
entry:
  %t2624 = ptrtoint ptr @"clo.emit.internal:code:rd-scan-prefixes" to i64
  %t2625 = or i64 %t2624, 4
  %t2626 = call i64 @rt_root_slot(ptr @"emit.internal:rd-scan-prefixes", i64 %t2625)
  store i64 %t2626, ptr @"emit.internal:rd-scan-prefixes"
  ret i64 17
}

define i64 @"emit.internal:__init_71"() {
entry:
  %t2659 = ptrtoint ptr @"clo.emit.internal:code:rd-radix-scan" to i64
  %t2660 = or i64 %t2659, 4
  %t2661 = call i64 @rt_root_slot(ptr @"emit.internal:rd-radix-scan", i64 %t2660)
  store i64 %t2661, ptr @"emit.internal:rd-radix-scan"
  ret i64 17
}

define i64 @"emit.internal:__init_72"() {
entry:
  %t2758 = ptrtoint ptr @"clo.emit.internal:code:rd-rational-body?" to i64
  %t2759 = or i64 %t2758, 4
  %t2760 = call i64 @rt_root_slot(ptr @"emit.internal:rd-rational-body?", i64 %t2759)
  store i64 %t2760, ptr @"emit.internal:rd-rational-body?"
  ret i64 17
}

define i64 @"emit.internal:__init_73"() {
entry:
  %t2789 = ptrtoint ptr @"clo.emit.internal:code:rd-exactness-apply" to i64
  %t2790 = or i64 %t2789, 4
  %t2791 = call i64 @rt_root_slot(ptr @"emit.internal:rd-exactness-apply", i64 %t2790)
  store i64 %t2791, ptr @"emit.internal:rd-exactness-apply"
  ret i64 17
}

define i64 @"emit.internal:__init_74"() {
entry:
  %t2883 = ptrtoint ptr @"clo.emit.internal:code:rd-body-number" to i64
  %t2884 = or i64 %t2883, 4
  %t2885 = call i64 @rt_root_slot(ptr @"emit.internal:rd-body-number", i64 %t2884)
  store i64 %t2885, ptr @"emit.internal:rd-body-number"
  ret i64 17
}

define i64 @"emit.internal:__init_75"() {
entry:
  %t3017 = ptrtoint ptr @"clo.emit.internal:code:rd-number" to i64
  %t3018 = or i64 %t3017, 4
  %t3019 = call i64 @rt_root_slot(ptr @"emit.internal:rd-number", i64 %t3018)
  store i64 %t3019, ptr @"emit.internal:rd-number"
  ret i64 17
}

define i64 @"emit.internal:__init_76"() {
entry:
  %t3052 = ptrtoint ptr @"clo.emit.internal:code:rd-number-start?" to i64
  %t3053 = or i64 %t3052, 4
  %t3054 = call i64 @rt_root_slot(ptr @"emit.internal:rd-number-start?", i64 %t3053)
  store i64 %t3054, ptr @"emit.internal:rd-number-start?"
  ret i64 17
}

define i64 @"emit.internal:__init_77"() {
entry:
  %t3067 = ptrtoint ptr @"clo.emit.internal:code:rd-number-reason?" to i64
  %t3068 = or i64 %t3067, 4
  %t3069 = call i64 @rt_root_slot(ptr @"emit.internal:rd-number-reason?", i64 %t3068)
  store i64 %t3069, ptr @"emit.internal:rd-number-reason?"
  ret i64 17
}

define i64 @"emit.internal:__init_78"() {
entry:
  %t3098 = ptrtoint ptr @"clo.emit.internal:code:rd-fold-char" to i64
  %t3099 = or i64 %t3098, 4
  %t3100 = call i64 @rt_root_slot(ptr @"emit.internal:rd-fold-char", i64 %t3099)
  store i64 %t3100, ptr @"emit.internal:rd-fold-char"
  ret i64 17
}

define i64 @"emit.internal:__init_79"() {
entry:
  %t3151 = ptrtoint ptr @"clo.emit.internal:code:rd-fold-token" to i64
  %t3152 = or i64 %t3151, 4
  %t3153 = call i64 @rt_root_slot(ptr @"emit.internal:rd-fold-token", i64 %t3152)
  store i64 %t3153, ptr @"emit.internal:rd-fold-token"
  ret i64 17
}

define i64 @"emit.internal:__init_80"() {
entry:
  %t3228 = ptrtoint ptr @"clo.emit.internal:code:rd-atom" to i64
  %t3229 = or i64 %t3228, 4
  %t3230 = call i64 @rt_root_slot(ptr @"emit.internal:rd-atom", i64 %t3229)
  store i64 %t3230, ptr @"emit.internal:rd-atom"
  ret i64 17
}

define i64 @"emit.internal:__init_81"() {
entry:
  %t3281 = ptrtoint ptr @"clo.emit.internal:code:rd-token-at" to i64
  %t3282 = or i64 %t3281, 4
  %t3283 = call i64 @rt_root_slot(ptr @"emit.internal:rd-token-at", i64 %t3282)
  store i64 %t3283, ptr @"emit.internal:rd-token-at"
  ret i64 17
}

define i64 @"emit.internal:__init_82"() {
entry:
  %t3361 = ptrtoint ptr @"clo.emit.internal:code:rd-hex-digit" to i64
  %t3362 = or i64 %t3361, 4
  %t3363 = call i64 @rt_root_slot(ptr @"emit.internal:rd-hex-digit", i64 %t3362)
  store i64 %t3363, ptr @"emit.internal:rd-hex-digit"
  ret i64 17
}

define i64 @"emit.internal:__init_83"() {
entry:
  %t3417 = ptrtoint ptr @"clo.emit.internal:code:rd-hex-digit?" to i64
  %t3418 = or i64 %t3417, 4
  %t3419 = call i64 @rt_root_slot(ptr @"emit.internal:rd-hex-digit?", i64 %t3418)
  store i64 %t3419, ptr @"emit.internal:rd-hex-digit?"
  ret i64 17
}

define i64 @"emit.internal:__init_84"() {
entry:
  %t3501 = ptrtoint ptr @"clo.emit.internal:code:rd-hex" to i64
  %t3502 = or i64 %t3501, 4
  %t3503 = call i64 @rt_root_slot(ptr @"emit.internal:rd-hex", i64 %t3502)
  store i64 %t3503, ptr @"emit.internal:rd-hex"
  ret i64 17
}

define i64 @"emit.internal:__init_85"() {
entry:
  %t3551 = ptrtoint ptr @"clo.emit.internal:code:rd-str-esc" to i64
  %t3552 = or i64 %t3551, 4
  %t3553 = call i64 @rt_root_slot(ptr @"emit.internal:rd-str-esc", i64 %t3552)
  store i64 %t3553, ptr @"emit.internal:rd-str-esc"
  ret i64 17
}

define i64 @"emit.internal:__init_86"() {
entry:
  %t3610 = ptrtoint ptr @"clo.emit.internal:code:rd-intraline" to i64
  %t3611 = or i64 %t3610, 4
  %t3612 = call i64 @rt_root_slot(ptr @"emit.internal:rd-intraline", i64 %t3611)
  store i64 %t3612, ptr @"emit.internal:rd-intraline"
  ret i64 17
}

define i64 @"emit.internal:__init_87"() {
entry:
  %t3723 = ptrtoint ptr @"clo.emit.internal:code:rd-line-continuation" to i64
  %t3724 = or i64 %t3723, 4
  %t3725 = call i64 @rt_root_slot(ptr @"emit.internal:rd-line-continuation", i64 %t3724)
  store i64 %t3725, ptr @"emit.internal:rd-line-continuation"
  ret i64 17
}

define i64 @"emit.internal:__init_88"() {
entry:
  %t3909 = ptrtoint ptr @"clo.emit.internal:code:rd-string" to i64
  %t3910 = or i64 %t3909, 4
  %t3911 = call i64 @rt_root_slot(ptr @"emit.internal:rd-string", i64 %t3910)
  store i64 %t3911, ptr @"emit.internal:rd-string"
  ret i64 17
}

define i64 @"emit.internal:__init_89"() {
entry:
  %t3940 = ptrtoint ptr @"clo.emit.internal:code:rd-label-find" to i64
  %t3941 = or i64 %t3940, 4
  %t3942 = call i64 @rt_root_slot(ptr @"emit.internal:rd-label-find", i64 %t3941)
  store i64 %t3942, ptr @"emit.internal:rd-label-find"
  ret i64 17
}

define i64 @"emit.internal:__init_90"() {
entry:
  %t3964 = ptrtoint ptr @"clo.emit.internal:code:rd-label-add!" to i64
  %t3965 = or i64 %t3964, 4
  %t3966 = call i64 @rt_root_slot(ptr @"emit.internal:rd-label-add!", i64 %t3965)
  store i64 %t3966, ptr @"emit.internal:rd-label-add!"
  ret i64 17
}

define i64 @"emit.internal:__init_91"() {
entry:
  %t3981 = ptrtoint ptr @"clo.emit.internal:code:rd-placeholder" to i64
  %t3982 = or i64 %t3981, 4
  %t3983 = call i64 @rt_root_slot(ptr @"emit.internal:rd-placeholder", i64 %t3982)
  store i64 %t3983, ptr @"emit.internal:rd-placeholder"
  ret i64 17
}

define i64 @"emit.internal:__init_92"() {
entry:
  %t3999 = ptrtoint ptr @"clo.emit.internal:code:rd-placeholder?" to i64
  %t4000 = or i64 %t3999, 4
  %t4001 = call i64 @rt_root_slot(ptr @"emit.internal:rd-placeholder?", i64 %t4000)
  store i64 %t4001, ptr @"emit.internal:rd-placeholder?"
  ret i64 17
}

define i64 @"emit.internal:__init_93"() {
entry:
  %t4004 = ptrtoint ptr @"clo.emit.internal:code:rd-placeholder-entry" to i64
  %t4005 = or i64 %t4004, 4
  %t4006 = call i64 @rt_root_slot(ptr @"emit.internal:rd-placeholder-entry", i64 %t4005)
  store i64 %t4006, ptr @"emit.internal:rd-placeholder-entry"
  ret i64 17
}

define i64 @"emit.internal:__init_94"() {
entry:
  %t4020 = ptrtoint ptr @"clo.emit.internal:code:rd-seen?" to i64
  %t4021 = or i64 %t4020, 4
  %t4022 = call i64 @rt_root_slot(ptr @"emit.internal:rd-seen?", i64 %t4021)
  store i64 %t4022, ptr @"emit.internal:rd-seen?"
  ret i64 17
}

define i64 @"emit.internal:__init_95"() {
entry:
  %t4068 = ptrtoint ptr @"clo.emit.internal:code:rd-label-scan" to i64
  %t4069 = or i64 %t4068, 4
  %t4070 = call i64 @rt_root_slot(ptr @"emit.internal:rd-label-scan", i64 %t4069)
  store i64 %t4070, ptr @"emit.internal:rd-label-scan"
  ret i64 17
}

define i64 @"emit.internal:__init_96"() {
entry:
  %t4189 = ptrtoint ptr @"clo.emit.internal:code:rd-resolve" to i64
  %t4190 = or i64 %t4189, 4
  %t4191 = call i64 @rt_root_slot(ptr @"emit.internal:rd-resolve", i64 %t4190)
  store i64 %t4191, ptr @"emit.internal:rd-resolve"
  ret i64 17
}

define i64 @"emit.internal:__init_97"() {
entry:
  %t4214 = ptrtoint ptr @"clo.emit.internal:code:rd-finish" to i64
  %t4215 = or i64 %t4214, 4
  %t4216 = call i64 @rt_root_slot(ptr @"emit.internal:rd-finish", i64 %t4215)
  store i64 %t4216, ptr @"emit.internal:rd-finish"
  ret i64 17
}

define i64 @"emit.internal:__init_98"() {
entry:
  %t4497 = ptrtoint ptr @"clo.emit.internal:code:rd-label" to i64
  %t4498 = or i64 %t4497, 4
  %t4499 = call i64 @rt_root_slot(ptr @"emit.internal:rd-label", i64 %t4498)
  store i64 %t4499, ptr @"emit.internal:rd-label"
  ret i64 17
}

define i64 @"emit.internal:__init_99"() {
entry:
  %t4938 = ptrtoint ptr @"clo.emit.internal:code:rd-hash" to i64
  %t4939 = or i64 %t4938, 4
  %t4940 = call i64 @rt_root_slot(ptr @"emit.internal:rd-hash", i64 %t4939)
  store i64 %t4940, ptr @"emit.internal:rd-hash"
  ret i64 17
}

define i64 @"emit.internal:__init_100"() {
entry:
  %t5007 = ptrtoint ptr @"clo.emit.internal:code:rd-char-name" to i64
  %t5008 = or i64 %t5007, 4
  %t5009 = call i64 @rt_root_slot(ptr @"emit.internal:rd-char-name", i64 %t5008)
  store i64 %t5009, ptr @"emit.internal:rd-char-name"
  ret i64 17
}

define i64 @"emit.internal:__init_101"() {
entry:
  %t5176 = ptrtoint ptr @"clo.emit.internal:code:rd-char-hex" to i64
  %t5177 = or i64 %t5176, 4
  %t5178 = call i64 @rt_root_slot(ptr @"emit.internal:rd-char-hex", i64 %t5177)
  store i64 %t5178, ptr @"emit.internal:rd-char-hex"
  ret i64 17
}

define i64 @"emit.internal:__init_102"() {
entry:
  %t5304 = ptrtoint ptr @"clo.emit.internal:code:rd-char" to i64
  %t5305 = or i64 %t5304, 4
  %t5306 = call i64 @rt_root_slot(ptr @"emit.internal:rd-char", i64 %t5305)
  store i64 %t5306, ptr @"emit.internal:rd-char"
  ret i64 17
}

define i64 @"emit.internal:__init_103"() {
entry:
  %t5471 = ptrtoint ptr @"clo.emit.internal:code:rd-bar" to i64
  %t5472 = or i64 %t5471, 4
  %t5473 = call i64 @rt_root_slot(ptr @"emit.internal:rd-bar", i64 %t5472)
  store i64 %t5473, ptr @"emit.internal:rd-bar"
  ret i64 17
}

define i64 @"emit.internal:__init_104"() {
entry:
  %t5508 = ptrtoint ptr @"clo.emit.internal:code:rd-quote" to i64
  %t5509 = or i64 %t5508, 4
  %t5510 = call i64 @rt_root_slot(ptr @"emit.internal:rd-quote", i64 %t5509)
  store i64 %t5510, ptr @"emit.internal:rd-quote"
  ret i64 17
}

define i64 @"emit.internal:__init_105"() {
entry:
  %t5545 = ptrtoint ptr @"clo.emit.internal:code:rd-quasi" to i64
  %t5546 = or i64 %t5545, 4
  %t5547 = call i64 @rt_root_slot(ptr @"emit.internal:rd-quasi", i64 %t5546)
  store i64 %t5547, ptr @"emit.internal:rd-quasi"
  ret i64 17
}

define i64 @"emit.internal:__init_106"() {
entry:
  %t5641 = ptrtoint ptr @"clo.emit.internal:code:rd-unquote" to i64
  %t5642 = or i64 %t5641, 4
  %t5643 = call i64 @rt_root_slot(ptr @"emit.internal:rd-unquote", i64 %t5642)
  store i64 %t5643, ptr @"emit.internal:rd-unquote"
  ret i64 17
}

define i64 @"emit.internal:__init_107"() {
entry:
  %t5684 = ptrtoint ptr @"clo.emit.internal:code:rd-dot?" to i64
  %t5685 = or i64 %t5684, 4
  %t5686 = call i64 @rt_root_slot(ptr @"emit.internal:rd-dot?", i64 %t5685)
  store i64 %t5686, ptr @"emit.internal:rd-dot?"
  ret i64 17
}

define i64 @"emit.internal:__init_108"() {
entry:
  %t5699 = ptrtoint ptr @"clo.emit.internal:code:rd-append-reverse" to i64
  %t5700 = or i64 %t5699, 4
  %t5701 = call i64 @rt_root_slot(ptr @"emit.internal:rd-append-reverse", i64 %t5700)
  store i64 %t5701, ptr @"emit.internal:rd-append-reverse"
  ret i64 17
}

define i64 @"emit.internal:__init_109"() {
entry:
  %t5745 = ptrtoint ptr @"clo.emit.internal:code:rd-datum-comment?" to i64
  %t5746 = or i64 %t5745, 4
  %t5747 = call i64 @rt_root_slot(ptr @"emit.internal:rd-datum-comment?", i64 %t5746)
  store i64 %t5747, ptr @"emit.internal:rd-datum-comment?"
  ret i64 17
}

define i64 @"emit.internal:__init_110"() {
entry:
  %t5971 = ptrtoint ptr @"clo.emit.internal:code:rd-list" to i64
  %t5972 = or i64 %t5971, 4
  %t5973 = call i64 @rt_root_slot(ptr @"emit.internal:rd-list", i64 %t5972)
  store i64 %t5973, ptr @"emit.internal:rd-list"
  ret i64 17
}

define i64 @"emit.internal:__init_111"() {
entry:
  %t6126 = ptrtoint ptr @"clo.emit.internal:code:rd-list-close" to i64
  %t6127 = or i64 %t6126, 4
  %t6128 = call i64 @rt_root_slot(ptr @"emit.internal:rd-list-close", i64 %t6127)
  store i64 %t6128, ptr @"emit.internal:rd-list-close"
  ret i64 17
}

define i64 @"emit.internal:__init_112"() {
entry:
  %t6421 = ptrtoint ptr @"clo.emit.internal:code:rd-datum" to i64
  %t6422 = or i64 %t6421, 4
  %t6423 = call i64 @rt_root_slot(ptr @"emit.internal:rd-datum", i64 %t6422)
  store i64 %t6423, ptr @"emit.internal:rd-datum"
  ret i64 17
}

define i64 @"emit.internal:__init_113"() {
entry:
  %t6424 = call i64 @rt_root_slot(ptr @"emit.internal:%port-rtd-cell", i64 1)
  store i64 %t6424, ptr @"emit.internal:%port-rtd-cell"
  ret i64 17
}

define i64 @"emit.internal:__init_114"() {
entry:
  %t6434 = ptrtoint ptr @"clo.emit.internal:code:%port-rtd" to i64
  %t6435 = or i64 %t6434, 4
  %t6436 = call i64 @rt_root_slot(ptr @"emit.internal:%port-rtd", i64 %t6435)
  store i64 %t6436, ptr @"emit.internal:%port-rtd"
  ret i64 17
}

define i64 @"emit.internal:__init_115"() {
entry:
  %t6463 = ptrtoint ptr @"clo.emit.internal:code:%make-port" to i64
  %t6464 = or i64 %t6463, 4
  %t6465 = call i64 @rt_root_slot(ptr @"emit.internal:%make-port", i64 %t6464)
  store i64 %t6465, ptr @"emit.internal:%make-port"
  ret i64 17
}

define i64 @"emit.internal:__init_116"() {
entry:
  %t6480 = ptrtoint ptr @"clo.emit.internal:code:%make-binary-port" to i64
  %t6481 = or i64 %t6480, 4
  %t6482 = call i64 @rt_root_slot(ptr @"emit.internal:%make-binary-port", i64 %t6481)
  store i64 %t6482, ptr @"emit.internal:%make-binary-port"
  ret i64 17
}

define i64 @"emit.internal:__init_117"() {
entry:
  %t6485 = ptrtoint ptr @"clo.emit.internal:code:%port-buf" to i64
  %t6486 = or i64 %t6485, 4
  %t6487 = call i64 @rt_root_slot(ptr @"emit.internal:%port-buf", i64 %t6486)
  store i64 %t6487, ptr @"emit.internal:%port-buf"
  ret i64 17
}

define i64 @"emit.internal:__init_118"() {
entry:
  %t6493 = ptrtoint ptr @"clo.emit.internal:code:%port-more" to i64
  %t6494 = or i64 %t6493, 4
  %t6495 = call i64 @rt_root_slot(ptr @"emit.internal:%port-more", i64 %t6494)
  store i64 %t6495, ptr @"emit.internal:%port-more"
  ret i64 17
}

define i64 @"emit.internal:__init_119"() {
entry:
  %t6558 = ptrtoint ptr @"clo.emit.internal:code:%file-source" to i64
  %t6559 = or i64 %t6558, 4
  %t6560 = call i64 @rt_root_slot(ptr @"emit.internal:%file-source", i64 %t6559)
  store i64 %t6560, ptr @"emit.internal:%file-source"
  ret i64 17
}

define i64 @"emit.internal:__init_120"() {
entry:
  %t6624 = ptrtoint ptr @"clo.emit.internal:code:%port-compact!" to i64
  %t6625 = or i64 %t6624, 4
  %t6626 = call i64 @rt_root_slot(ptr @"emit.internal:%port-compact!", i64 %t6625)
  store i64 %t6626, ptr @"emit.internal:%port-compact!"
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
  call i64 @"emit.internal:__init_113"()
  call i64 @"emit.internal:__init_114"()
  call i64 @"emit.internal:__init_115"()
  call i64 @"emit.internal:__init_116"()
  call i64 @"emit.internal:__init_117"()
  call i64 @"emit.internal:__init_118"()
  call i64 @"emit.internal:__init_119"()
  call i64 @"emit.internal:__init_120"()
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

