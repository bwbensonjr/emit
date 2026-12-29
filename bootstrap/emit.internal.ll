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
  %t40 = call fastcc i64 @"emit.internal:code:caar"(i64 %t39, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t41 = call i64 @rt_car(i64 %t40)
  ret i64 %t41
}

define fastcc i64 @"emit.internal:code:caadr"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t45 = icmp eq i64 %argc, 1
  br i1 %t45, label %argok14, label %arityerr13
arityerr13:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.13)
  unreachable
argok14:
  %t46 = load i64, ptr @"emit.internal:cadr"
  call void @rt_check_callable(i64 %t46)
  %t47 = call fastcc i64 @"emit.internal:code:cadr"(i64 %t46, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t48 = call i64 @rt_car(i64 %t47)
  ret i64 %t48
}

define fastcc i64 @"emit.internal:code:cadar"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t52 = icmp eq i64 %argc, 1
  br i1 %t52, label %argok16, label %arityerr15
arityerr15:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.15)
  unreachable
argok16:
  %t53 = load i64, ptr @"emit.internal:cdar"
  call void @rt_check_callable(i64 %t53)
  %t54 = call fastcc i64 @"emit.internal:code:cdar"(i64 %t53, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t55 = call i64 @rt_car(i64 %t54)
  ret i64 %t55
}

define fastcc i64 @"emit.internal:code:caddr"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t59 = icmp eq i64 %argc, 1
  br i1 %t59, label %argok18, label %arityerr17
arityerr17:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.17)
  unreachable
argok18:
  %t60 = load i64, ptr @"emit.internal:cddr"
  call void @rt_check_callable(i64 %t60)
  %t61 = call fastcc i64 @"emit.internal:code:cddr"(i64 %t60, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t62 = call i64 @rt_car(i64 %t61)
  ret i64 %t62
}

define fastcc i64 @"emit.internal:code:cdaar"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t66 = icmp eq i64 %argc, 1
  br i1 %t66, label %argok20, label %arityerr19
arityerr19:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.19)
  unreachable
argok20:
  %t67 = load i64, ptr @"emit.internal:caar"
  call void @rt_check_callable(i64 %t67)
  %t68 = call fastcc i64 @"emit.internal:code:caar"(i64 %t67, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t69 = call i64 @rt_cdr(i64 %t68)
  ret i64 %t69
}

define fastcc i64 @"emit.internal:code:cdadr"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t73 = icmp eq i64 %argc, 1
  br i1 %t73, label %argok22, label %arityerr21
arityerr21:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.21)
  unreachable
argok22:
  %t74 = load i64, ptr @"emit.internal:cadr"
  call void @rt_check_callable(i64 %t74)
  %t75 = call fastcc i64 @"emit.internal:code:cadr"(i64 %t74, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t76 = call i64 @rt_cdr(i64 %t75)
  ret i64 %t76
}

define fastcc i64 @"emit.internal:code:cddar"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t80 = icmp eq i64 %argc, 1
  br i1 %t80, label %argok24, label %arityerr23
arityerr23:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.23)
  unreachable
argok24:
  %t81 = load i64, ptr @"emit.internal:cdar"
  call void @rt_check_callable(i64 %t81)
  %t82 = call fastcc i64 @"emit.internal:code:cdar"(i64 %t81, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t83 = call i64 @rt_cdr(i64 %t82)
  ret i64 %t83
}

define fastcc i64 @"emit.internal:code:cdddr"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t87 = icmp eq i64 %argc, 1
  br i1 %t87, label %argok26, label %arityerr25
arityerr25:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.25)
  unreachable
argok26:
  %t88 = load i64, ptr @"emit.internal:cddr"
  call void @rt_check_callable(i64 %t88)
  %t89 = call fastcc i64 @"emit.internal:code:cddr"(i64 %t88, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t90 = call i64 @rt_cdr(i64 %t89)
  ret i64 %t90
}

define fastcc i64 @"emit.internal:code_475"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t94 = icmp eq i64 %argc, 2
  br i1 %t94, label %argok28, label %arityerr27
arityerr27:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.27)
  unreachable
argok28:
  %t95 = call i64 @rt_flonum_p(i64 %a1)
  %t96 = icmp ne i64 %t95, 1
  br i1 %t96, label %loopinit29, label %loopgeneric31
loopinit29:
  %t100 = and i64 %a1, -8
  %t101 = inttoptr i64 %t100 to ptr
  %t102 = getelementptr i64, ptr %t101, i64 1
  %t103 = load double, ptr %t102
  br label %floloop30
floloop30:
  %t97 = phi i64 [ %a0, %loopinit29 ], [ %t109, %looparithdone41 ]
  %t98 = phi double [ %t103, %loopinit29 ], [ %t130, %looparithdone41 ]
  %t99 = phi i64 [ %a1, %loopinit29 ], [ 0, %looparithdone41 ]
  %t104 = call i64 @rt_null_p(i64 %t97)
  %t105 = icmp ne i64 %t104, 1
  br i1 %t105, label %then32, label %else33
then32:
  %t106 = icmp eq i64 %t99, 0
  br i1 %t106, label %loopbox34, label %loopboxed35
loopbox34:
  %t107 = call i64 @rt_make_flonum(double %t98)
  br label %loopboxed35
loopboxed35:
  %t108 = phi i64 [ %t99, %then32 ], [ %t107, %loopbox34 ]
  ret i64 %t108
else33:
  %t109 = call i64 @rt_cdr(i64 %t97)
  %t110 = call i64 @rt_flonum_p(i64 8)
  %t111 = icmp ne i64 %t110, 1
  br i1 %t111, label %loopoperandflo36, label %loopoperandtag37
loopoperandflo36:
  %t112 = and i64 8, -8
  %t113 = inttoptr i64 %t112 to ptr
  %t114 = getelementptr i64, ptr %t113, i64 1
  %t115 = load double, ptr %t114
  br label %looparith40
loopoperandtag37:
  %t116 = and i64 8, 7
  %t117 = icmp eq i64 %t116, 0
  br i1 %t117, label %loopoperandfix38, label %loopoperandslow39
loopoperandfix38:
  %t118 = ashr i64 8, 3
  %t119 = sitofp i64 %t118 to double
  br label %looparith40
looparith40:
  %t120 = phi double [ %t115, %loopoperandflo36 ], [ %t119, %loopoperandfix38 ]
  %t121 = fadd double %t98, %t120
  br label %looparithdone41
loopoperandslow39:
  %t122 = icmp eq i64 %t99, 0
  br i1 %t122, label %loopbox42, label %loopboxed43
loopbox42:
  %t123 = call i64 @rt_make_flonum(double %t98)
  br label %loopboxed43
loopboxed43:
  %t124 = phi i64 [ %t99, %loopoperandslow39 ], [ %t123, %loopbox42 ]
  %t125 = call i64 @rt_add(i64 %t124, i64 8)
  %t126 = and i64 %t125, -8
  %t127 = inttoptr i64 %t126 to ptr
  %t128 = getelementptr i64, ptr %t127, i64 1
  %t129 = load double, ptr %t128
  br label %looparithdone41
looparithdone41:
  %t130 = phi double [ %t121, %looparith40 ], [ %t129, %loopboxed43 ]
  br label %floloop30
loopgeneric31:
  %t131 = call i64 @rt_null_p(i64 %a0)
  %t132 = icmp ne i64 %t131, 1
  br i1 %t132, label %then44, label %else45
then44:
  ret i64 %a1
else45:
  %t133 = call i64 @rt_cdr(i64 %a0)
  %t134 = or i64 %a1, 8
  %t135 = and i64 %t134, 7
  %t136 = icmp eq i64 %t135, 0
  br i1 %t136, label %fixfast46, label %fixslow47
fixfast46:
  %t137 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t138 = extractvalue {i64, i1} %t137, 0
  %t139 = extractvalue {i64, i1} %t137, 1
  br i1 %t139, label %fixslow47, label %fixmerge48
fixslow47:
  %t140 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge48
fixmerge48:
  %t141 = phi i64 [ %t138, %fixfast46 ], [ %t140, %fixslow47 ]
  %t142 = musttail call fastcc i64 @"emit.internal:code_475"(i64 %self, i64 2, i64 %t133, i64 %t141, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t142
}

define fastcc i64 @"emit.internal:code:length"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t143 = icmp eq i64 %argc, 1
  br i1 %t143, label %argok50, label %arityerr49
arityerr49:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.29)
  unreachable
argok50:
  %t144 = ptrtoint ptr @"clo.emit.internal:code_475" to i64
  %t145 = or i64 %t144, 4
  %t146 = musttail call fastcc i64 @"emit.internal:code_475"(i64 %t145, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t146
}

define fastcc i64 @"emit.internal:code_482"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t150 = icmp eq i64 %argc, 2
  br i1 %t150, label %argok52, label %arityerr51
arityerr51:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.31)
  unreachable
argok52:
  %t151 = call i64 @rt_null_p(i64 %a0)
  %t152 = icmp ne i64 %t151, 1
  br i1 %t152, label %then53, label %else54
then53:
  ret i64 %a1
else54:
  %t153 = call i64 @rt_cdr(i64 %a0)
  %t154 = call i64 @rt_car(i64 %a0)
  %t155 = call i64 @rt_cons(i64 %t154, i64 %a1)
  %t156 = musttail call fastcc i64 @"emit.internal:code_482"(i64 %self, i64 2, i64 %t153, i64 %t155, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t156
}

define fastcc i64 @"emit.internal:code:reverse"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t157 = icmp eq i64 %argc, 1
  br i1 %t157, label %argok56, label %arityerr55
arityerr55:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.33)
  unreachable
argok56:
  %t158 = ptrtoint ptr @"clo.emit.internal:code_482" to i64
  %t159 = or i64 %t158, 4
  %t160 = musttail call fastcc i64 @"emit.internal:code_482"(i64 %t159, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t160
}

define fastcc i64 @"emit.internal:code:filter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t164 = icmp eq i64 %argc, 2
  br i1 %t164, label %argok58, label %arityerr57
arityerr57:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.35)
  unreachable
argok58:
  %t165 = call i64 @rt_null_p(i64 %a1)
  %t166 = icmp ne i64 %t165, 1
  br i1 %t166, label %then59, label %else60
then59:
  ret i64 2
else60:
  %t167 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t168 = and i64 %a0, -8
  %t169 = inttoptr i64 %t168 to ptr
  %t170 = load i64, ptr %t169
  %t171 = inttoptr i64 %t170 to ptr
  %t172 = call fastcc i64%t171(i64 %a0, i64 1, i64 %t167, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t173 = icmp ne i64 %t172, 1
  br i1 %t173, label %then61, label %else62
then61:
  %t174 = call i64 @rt_car(i64 %a1)
  %t175 = call i64 @rt_cdr(i64 %a1)
  %t176 = load i64, ptr @"emit.internal:filter"
  call void @rt_check_callable(i64 %t176)
  %t177 = call fastcc i64 @"emit.internal:code:filter"(i64 %t176, i64 2, i64 %a0, i64 %t175, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t178 = call i64 @rt_cons(i64 %t174, i64 %t177)
  ret i64 %t178
else62:
  %t179 = call i64 @rt_cdr(i64 %a1)
  %t180 = load i64, ptr @"emit.internal:filter"
  call void @rt_check_callable(i64 %t180)
  %t181 = musttail call fastcc i64 @"emit.internal:code:filter"(i64 %t180, i64 2, i64 %a0, i64 %t179, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t181
}

define fastcc i64 @"emit.internal:code:fold-right"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t185 = icmp eq i64 %argc, 3
  br i1 %t185, label %argok64, label %arityerr63
arityerr63:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.37)
  unreachable
argok64:
  %t186 = call i64 @rt_null_p(i64 %a2)
  %t187 = icmp ne i64 %t186, 1
  br i1 %t187, label %then65, label %else66
then65:
  ret i64 %a1
else66:
  %t188 = call i64 @rt_car(i64 %a2)
  %t189 = call i64 @rt_cdr(i64 %a2)
  %t190 = load i64, ptr @"emit.internal:fold-right"
  call void @rt_check_callable(i64 %t190)
  %t191 = call fastcc i64 @"emit.internal:code:fold-right"(i64 %t190, i64 3, i64 %a0, i64 %a1, i64 %t189, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  call void @rt_check_callable(i64 %a0)
  %t192 = and i64 %a0, -8
  %t193 = inttoptr i64 %t192 to ptr
  %t194 = load i64, ptr %t193
  %t195 = inttoptr i64 %t194 to ptr
  %t196 = musttail call fastcc i64 %t195(i64 %a0, i64 2, i64 %t188, i64 %t191, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t196
}

define fastcc i64 @"emit.internal:code:cadddr"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t200 = icmp eq i64 %argc, 1
  br i1 %t200, label %argok68, label %arityerr67
arityerr67:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.39)
  unreachable
argok68:
  %t201 = load i64, ptr @"emit.internal:cdddr"
  call void @rt_check_callable(i64 %t201)
  %t202 = call fastcc i64 @"emit.internal:code:cdddr"(i64 %t201, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t203 = call i64 @rt_car(i64 %t202)
  ret i64 %t203
}

define fastcc i64 @"emit.internal:code_500"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t207 = icmp eq i64 %argc, 2
  br i1 %t207, label %argok70, label %arityerr69
arityerr69:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.41)
  unreachable
argok70:
  %t208 = and i64 %self, -8
  %t209 = inttoptr i64 %t208 to ptr
  %t210 = getelementptr i64, ptr %t209, i64 1
  %t211 = load i64, ptr %t210
  %t212 = or i64 %a0, %t211
  %t213 = and i64 %t212, 7
  %t214 = icmp eq i64 %t213, 0
  br i1 %t214, label %fixfast71, label %fixslow72
fixfast71:
  %t215 = icmp eq i64 %a0, %t211
  %t216 = select i1 %t215, i64 257, i64 1
  br label %fixmerge73
fixslow72:
  %t217 = call i64 @rt_num_eq(i64 %a0, i64 %t211)
  br label %fixmerge73
fixmerge73:
  %t218 = phi i64 [ %t216, %fixfast71 ], [ %t217, %fixslow72 ]
  %t219 = icmp ne i64 %t218, 1
  br i1 %t219, label %then74, label %else75
then74:
  %t220 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t220)
  %t221 = musttail call fastcc i64 @"emit.internal:code:reverse"(i64 %t220, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t221
else75:
  %t222 = or i64 %a0, 8
  %t223 = and i64 %t222, 7
  %t224 = icmp eq i64 %t223, 0
  br i1 %t224, label %fixfast76, label %fixslow77
fixfast76:
  %t225 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t226 = extractvalue {i64, i1} %t225, 0
  %t227 = extractvalue {i64, i1} %t225, 1
  br i1 %t227, label %fixslow77, label %fixmerge78
fixslow77:
  %t228 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge78
fixmerge78:
  %t229 = phi i64 [ %t226, %fixfast76 ], [ %t228, %fixslow77 ]
  %t230 = call i64 @rt_cons(i64 %a0, i64 %a1)
  %t231 = musttail call fastcc i64 @"emit.internal:code_500"(i64 %self, i64 2, i64 %t229, i64 %t230, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t231
}

define fastcc i64 @"emit.internal:code:iota"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t232 = icmp eq i64 %argc, 1
  br i1 %t232, label %argok80, label %arityerr79
arityerr79:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.43)
  unreachable
argok80:
  %t233 = call ptr @rt_alloc_words(i64 3)
  %t234 = ptrtoint ptr %t233 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_500" to i64), ptr %t233
  %t235 = or i64 %t234, 4
  %t236 = getelementptr i64, ptr %t233, i64 1
  store i64 %a0, ptr %t236
  %t237 = getelementptr i64, ptr %t233, i64 2
  store i64 %t235, ptr %t237
  %t238 = musttail call fastcc i64 @"emit.internal:code_500"(i64 %t235, i64 2, i64 0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t238
}

define fastcc i64 @"emit.internal:code:void"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t242 = icmp eq i64 %argc, 0
  br i1 %t242, label %argok82, label %arityerr81
arityerr81:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.45)
  unreachable
argok82:
  %t243 = icmp ne i64 1, 1
  br i1 %t243, label %then83, label %else84
then83:
  ret i64 1
else84:
  ret i64 17
}

define fastcc i64 @"emit.internal:code:%digit-in-radix"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t247 = icmp eq i64 %argc, 2
  br i1 %t247, label %argok86, label %arityerr85
arityerr85:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.47)
  unreachable
argok86:
  %t248 = call i64 @rt_char_to_integer(i64 %a0)
  %t249 = or i64 376, %t248
  %t250 = and i64 %t249, 7
  %t251 = icmp eq i64 %t250, 0
  br i1 %t251, label %fixfast87, label %fixslow88
fixfast87:
  %t252 = icmp slt i64 376, %t248
  %t253 = select i1 %t252, i64 257, i64 1
  br label %fixmerge89
fixslow88:
  %t254 = call i64 @rt_lt(i64 376, i64 %t248)
  br label %fixmerge89
fixmerge89:
  %t255 = phi i64 [ %t253, %fixfast87 ], [ %t254, %fixslow88 ]
  %t256 = icmp ne i64 %t255, 1
  br i1 %t256, label %then90, label %else91
then90:
  %t257 = or i64 %t248, 464
  %t258 = and i64 %t257, 7
  %t259 = icmp eq i64 %t258, 0
  br i1 %t259, label %fixfast93, label %fixslow94
fixfast93:
  %t260 = icmp slt i64 %t248, 464
  %t261 = select i1 %t260, i64 257, i64 1
  br label %fixmerge95
fixslow94:
  %t262 = call i64 @rt_lt(i64 %t248, i64 464)
  br label %fixmerge95
fixmerge95:
  %t263 = phi i64 [ %t261, %fixfast93 ], [ %t262, %fixslow94 ]
  br label %merge92
else91:
  br label %merge92
merge92:
  %t264 = phi i64 [ %t263, %fixmerge95 ], [ 1, %else91 ]
  %t265 = icmp ne i64 %t264, 1
  br i1 %t265, label %then96, label %else97
then96:
  %t266 = or i64 %t248, 384
  %t267 = and i64 %t266, 7
  %t268 = icmp eq i64 %t267, 0
  br i1 %t268, label %fixfast99, label %fixslow100
fixfast99:
  %t269 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t248, i64 384)
  %t270 = extractvalue {i64, i1} %t269, 0
  %t271 = extractvalue {i64, i1} %t269, 1
  br i1 %t271, label %fixslow100, label %fixmerge101
fixslow100:
  %t272 = call i64 @rt_sub(i64 %t248, i64 384)
  br label %fixmerge101
fixmerge101:
  %t273 = phi i64 [ %t270, %fixfast99 ], [ %t272, %fixslow100 ]
  br label %merge98
else97:
  %t274 = or i64 768, %t248
  %t275 = and i64 %t274, 7
  %t276 = icmp eq i64 %t275, 0
  br i1 %t276, label %fixfast102, label %fixslow103
fixfast102:
  %t277 = icmp slt i64 768, %t248
  %t278 = select i1 %t277, i64 257, i64 1
  br label %fixmerge104
fixslow103:
  %t279 = call i64 @rt_lt(i64 768, i64 %t248)
  br label %fixmerge104
fixmerge104:
  %t280 = phi i64 [ %t278, %fixfast102 ], [ %t279, %fixslow103 ]
  %t281 = icmp ne i64 %t280, 1
  br i1 %t281, label %then105, label %else106
then105:
  %t282 = or i64 %t248, 984
  %t283 = and i64 %t282, 7
  %t284 = icmp eq i64 %t283, 0
  br i1 %t284, label %fixfast108, label %fixslow109
fixfast108:
  %t285 = icmp slt i64 %t248, 984
  %t286 = select i1 %t285, i64 257, i64 1
  br label %fixmerge110
fixslow109:
  %t287 = call i64 @rt_lt(i64 %t248, i64 984)
  br label %fixmerge110
fixmerge110:
  %t288 = phi i64 [ %t286, %fixfast108 ], [ %t287, %fixslow109 ]
  br label %merge107
else106:
  br label %merge107
merge107:
  %t289 = phi i64 [ %t288, %fixmerge110 ], [ 1, %else106 ]
  %t290 = icmp ne i64 %t289, 1
  br i1 %t290, label %then111, label %else112
then111:
  %t291 = or i64 %t248, 696
  %t292 = and i64 %t291, 7
  %t293 = icmp eq i64 %t292, 0
  br i1 %t293, label %fixfast114, label %fixslow115
fixfast114:
  %t294 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t248, i64 696)
  %t295 = extractvalue {i64, i1} %t294, 0
  %t296 = extractvalue {i64, i1} %t294, 1
  br i1 %t296, label %fixslow115, label %fixmerge116
fixslow115:
  %t297 = call i64 @rt_sub(i64 %t248, i64 696)
  br label %fixmerge116
fixmerge116:
  %t298 = phi i64 [ %t295, %fixfast114 ], [ %t297, %fixslow115 ]
  br label %merge113
else112:
  %t299 = or i64 512, %t248
  %t300 = and i64 %t299, 7
  %t301 = icmp eq i64 %t300, 0
  br i1 %t301, label %fixfast117, label %fixslow118
fixfast117:
  %t302 = icmp slt i64 512, %t248
  %t303 = select i1 %t302, i64 257, i64 1
  br label %fixmerge119
fixslow118:
  %t304 = call i64 @rt_lt(i64 512, i64 %t248)
  br label %fixmerge119
fixmerge119:
  %t305 = phi i64 [ %t303, %fixfast117 ], [ %t304, %fixslow118 ]
  %t306 = icmp ne i64 %t305, 1
  br i1 %t306, label %then120, label %else121
then120:
  %t307 = or i64 %t248, 728
  %t308 = and i64 %t307, 7
  %t309 = icmp eq i64 %t308, 0
  br i1 %t309, label %fixfast123, label %fixslow124
fixfast123:
  %t310 = icmp slt i64 %t248, 728
  %t311 = select i1 %t310, i64 257, i64 1
  br label %fixmerge125
fixslow124:
  %t312 = call i64 @rt_lt(i64 %t248, i64 728)
  br label %fixmerge125
fixmerge125:
  %t313 = phi i64 [ %t311, %fixfast123 ], [ %t312, %fixslow124 ]
  br label %merge122
else121:
  br label %merge122
merge122:
  %t314 = phi i64 [ %t313, %fixmerge125 ], [ 1, %else121 ]
  %t315 = icmp ne i64 %t314, 1
  br i1 %t315, label %then126, label %else127
then126:
  %t316 = or i64 %t248, 440
  %t317 = and i64 %t316, 7
  %t318 = icmp eq i64 %t317, 0
  br i1 %t318, label %fixfast129, label %fixslow130
fixfast129:
  %t319 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t248, i64 440)
  %t320 = extractvalue {i64, i1} %t319, 0
  %t321 = extractvalue {i64, i1} %t319, 1
  br i1 %t321, label %fixslow130, label %fixmerge131
fixslow130:
  %t322 = call i64 @rt_sub(i64 %t248, i64 440)
  br label %fixmerge131
fixmerge131:
  %t323 = phi i64 [ %t320, %fixfast129 ], [ %t322, %fixslow130 ]
  br label %merge128
else127:
  br label %merge128
merge128:
  %t324 = phi i64 [ %t323, %fixmerge131 ], [ 792, %else127 ]
  br label %merge113
merge113:
  %t325 = phi i64 [ %t298, %fixmerge116 ], [ %t324, %merge128 ]
  br label %merge98
merge98:
  %t326 = phi i64 [ %t273, %fixmerge101 ], [ %t325, %merge113 ]
  %t327 = or i64 %t326, %a1
  %t328 = and i64 %t327, 7
  %t329 = icmp eq i64 %t328, 0
  br i1 %t329, label %fixfast132, label %fixslow133
fixfast132:
  %t330 = icmp slt i64 %t326, %a1
  %t331 = select i1 %t330, i64 257, i64 1
  br label %fixmerge134
fixslow133:
  %t332 = call i64 @rt_lt(i64 %t326, i64 %a1)
  br label %fixmerge134
fixmerge134:
  %t333 = phi i64 [ %t331, %fixfast132 ], [ %t332, %fixslow133 ]
  %t334 = icmp ne i64 %t333, 1
  br i1 %t334, label %then135, label %else136
then135:
  ret i64 %t326
else136:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:%radix-digits"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t338 = icmp eq i64 %argc, 5
  br i1 %t338, label %argok138, label %arityerr137
arityerr137:
  call void @rt_arity_error(i64 5, i64 %argc, ptr @.proc.49)
  unreachable
argok138:
  %t339 = or i64 %a1, %a2
  %t340 = and i64 %t339, 7
  %t341 = icmp eq i64 %t340, 0
  br i1 %t341, label %fixfast139, label %fixslow140
fixfast139:
  %t342 = icmp slt i64 %a1, %a2
  %t343 = select i1 %t342, i64 257, i64 1
  br label %fixmerge141
fixslow140:
  %t344 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge141
fixmerge141:
  %t345 = phi i64 [ %t343, %fixfast139 ], [ %t344, %fixslow140 ]
  %t346 = icmp ne i64 %t345, 1
  br i1 %t346, label %then142, label %else143
then142:
  %t347 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t348 = load i64, ptr @"emit.internal:%digit-in-radix"
  call void @rt_check_callable(i64 %t348)
  %t349 = call fastcc i64 @"emit.internal:code:%digit-in-radix"(i64 %t348, i64 2, i64 %t347, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t350 = icmp ne i64 %t349, 1
  br i1 %t350, label %then144, label %else145
then144:
  %t351 = or i64 %a1, 8
  %t352 = and i64 %t351, 7
  %t353 = icmp eq i64 %t352, 0
  br i1 %t353, label %fixfast146, label %fixslow147
fixfast146:
  %t354 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t355 = extractvalue {i64, i1} %t354, 0
  %t356 = extractvalue {i64, i1} %t354, 1
  br i1 %t356, label %fixslow147, label %fixmerge148
fixslow147:
  %t357 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge148
fixmerge148:
  %t358 = phi i64 [ %t355, %fixfast146 ], [ %t357, %fixslow147 ]
  %t359 = or i64 %a4, %a3
  %t360 = and i64 %t359, 7
  %t361 = icmp eq i64 %t360, 0
  br i1 %t361, label %fixfast149, label %fixslow150
fixfast149:
  %t362 = ashr i64 %a4, 3
  %t363 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t362, i64 %a3)
  %t364 = extractvalue {i64, i1} %t363, 0
  %t365 = extractvalue {i64, i1} %t363, 1
  br i1 %t365, label %fixslow150, label %fixmerge151
fixslow150:
  %t366 = call i64 @rt_mul(i64 %a4, i64 %a3)
  br label %fixmerge151
fixmerge151:
  %t367 = phi i64 [ %t364, %fixfast149 ], [ %t366, %fixslow150 ]
  %t368 = or i64 %t367, %t349
  %t369 = and i64 %t368, 7
  %t370 = icmp eq i64 %t369, 0
  br i1 %t370, label %fixfast152, label %fixslow153
fixfast152:
  %t371 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t367, i64 %t349)
  %t372 = extractvalue {i64, i1} %t371, 0
  %t373 = extractvalue {i64, i1} %t371, 1
  br i1 %t373, label %fixslow153, label %fixmerge154
fixslow153:
  %t374 = call i64 @rt_sub(i64 %t367, i64 %t349)
  br label %fixmerge154
fixmerge154:
  %t375 = phi i64 [ %t372, %fixfast152 ], [ %t374, %fixslow153 ]
  %t376 = load i64, ptr @"emit.internal:%radix-digits"
  call void @rt_check_callable(i64 %t376)
  %t377 = musttail call fastcc i64 @"emit.internal:code:%radix-digits"(i64 %t376, i64 5, i64 %a0, i64 %t358, i64 %a2, i64 %a3, i64 %t375, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t377
else145:
  ret i64 1
else143:
  ret i64 %a4
}

define fastcc i64 @"emit.internal:code:%string->int"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t381 = icmp eq i64 %argc, 2
  br i1 %t381, label %argok156, label %arityerr155
arityerr155:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.51)
  unreachable
argok156:
  %t382 = call i64 @rt_string_length(i64 %a0)
  %t383 = or i64 %t382, 0
  %t384 = and i64 %t383, 7
  %t385 = icmp eq i64 %t384, 0
  br i1 %t385, label %fixfast157, label %fixslow158
fixfast157:
  %t386 = icmp eq i64 %t382, 0
  %t387 = select i1 %t386, i64 257, i64 1
  br label %fixmerge159
fixslow158:
  %t388 = call i64 @rt_num_eq(i64 %t382, i64 0)
  br label %fixmerge159
fixmerge159:
  %t389 = phi i64 [ %t387, %fixfast157 ], [ %t388, %fixslow158 ]
  %t390 = icmp ne i64 %t389, 1
  br i1 %t390, label %then160, label %else161
then160:
  ret i64 1
else161:
  %t391 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t392 = call i64 @rt_char_to_integer(i64 %t391)
  %t393 = or i64 %t392, 360
  %t394 = and i64 %t393, 7
  %t395 = icmp eq i64 %t394, 0
  br i1 %t395, label %fixfast162, label %fixslow163
fixfast162:
  %t396 = icmp eq i64 %t392, 360
  %t397 = select i1 %t396, i64 257, i64 1
  br label %fixmerge164
fixslow163:
  %t398 = call i64 @rt_num_eq(i64 %t392, i64 360)
  br label %fixmerge164
fixmerge164:
  %t399 = phi i64 [ %t397, %fixfast162 ], [ %t398, %fixslow163 ]
  %t400 = icmp ne i64 %t399, 1
  br i1 %t400, label %then165, label %else166
then165:
  %t401 = or i64 8, %t382
  %t402 = and i64 %t401, 7
  %t403 = icmp eq i64 %t402, 0
  br i1 %t403, label %fixfast167, label %fixslow168
fixfast167:
  %t404 = icmp slt i64 8, %t382
  %t405 = select i1 %t404, i64 257, i64 1
  br label %fixmerge169
fixslow168:
  %t406 = call i64 @rt_lt(i64 8, i64 %t382)
  br label %fixmerge169
fixmerge169:
  %t407 = phi i64 [ %t405, %fixfast167 ], [ %t406, %fixslow168 ]
  %t408 = icmp ne i64 %t407, 1
  br i1 %t408, label %then170, label %else171
then170:
  %t409 = load i64, ptr @"emit.internal:%radix-digits"
  call void @rt_check_callable(i64 %t409)
  %t410 = musttail call fastcc i64 @"emit.internal:code:%radix-digits"(i64 %t409, i64 5, i64 %a0, i64 8, i64 %t382, i64 %a1, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t410
else171:
  ret i64 1
else166:
  %t411 = or i64 %t392, 344
  %t412 = and i64 %t411, 7
  %t413 = icmp eq i64 %t412, 0
  br i1 %t413, label %fixfast172, label %fixslow173
fixfast172:
  %t414 = icmp eq i64 %t392, 344
  %t415 = select i1 %t414, i64 257, i64 1
  br label %fixmerge174
fixslow173:
  %t416 = call i64 @rt_num_eq(i64 %t392, i64 344)
  br label %fixmerge174
fixmerge174:
  %t417 = phi i64 [ %t415, %fixfast172 ], [ %t416, %fixslow173 ]
  %t418 = icmp ne i64 %t417, 1
  br i1 %t418, label %then175, label %else176
then175:
  br label %merge177
else176:
  br label %merge177
merge177:
  %t419 = phi i64 [ 8, %then175 ], [ 0, %else176 ]
  %t420 = or i64 %t419, %t382
  %t421 = and i64 %t420, 7
  %t422 = icmp eq i64 %t421, 0
  br i1 %t422, label %fixfast178, label %fixslow179
fixfast178:
  %t423 = icmp slt i64 %t419, %t382
  %t424 = select i1 %t423, i64 257, i64 1
  br label %fixmerge180
fixslow179:
  %t425 = call i64 @rt_lt(i64 %t419, i64 %t382)
  br label %fixmerge180
fixmerge180:
  %t426 = phi i64 [ %t424, %fixfast178 ], [ %t425, %fixslow179 ]
  %t427 = icmp ne i64 %t426, 1
  br i1 %t427, label %then181, label %else182
then181:
  %t428 = load i64, ptr @"emit.internal:%radix-digits"
  call void @rt_check_callable(i64 %t428)
  %t429 = call fastcc i64 @"emit.internal:code:%radix-digits"(i64 %t428, i64 5, i64 %a0, i64 %t419, i64 %t382, i64 %a1, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t430 = icmp ne i64 %t429, 1
  br i1 %t430, label %then183, label %else184
then183:
  %t431 = or i64 0, %t429
  %t432 = and i64 %t431, 7
  %t433 = icmp eq i64 %t432, 0
  br i1 %t433, label %fixfast185, label %fixslow186
fixfast185:
  %t434 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %t429)
  %t435 = extractvalue {i64, i1} %t434, 0
  %t436 = extractvalue {i64, i1} %t434, 1
  br i1 %t436, label %fixslow186, label %fixmerge187
fixslow186:
  %t437 = call i64 @rt_sub(i64 0, i64 %t429)
  br label %fixmerge187
fixmerge187:
  %t438 = phi i64 [ %t435, %fixfast185 ], [ %t437, %fixslow186 ]
  ret i64 %t438
else184:
  ret i64 1
else182:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:%unwind-to"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t443 = icmp eq i64 %argc, 1
  br i1 %t443, label %argok189, label %arityerr188
arityerr188:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.53)
  unreachable
argok189:
  %t444 = load i64, ptr @"emit.internal:*winds*"
  %t445 = call i64 @rt_eq_p(i64 %t444, i64 %a0)
  %t446 = icmp ne i64 %t445, 1
  br i1 %t446, label %then190, label %else191
then190:
  ret i64 257
else191:
  %t447 = load i64, ptr @"emit.internal:*winds*"
  %t448 = call i64 @rt_null_p(i64 %t447)
  %t449 = icmp ne i64 %t448, 1
  br i1 %t449, label %then192, label %else193
then192:
  ret i64 257
else193:
  %t450 = load i64, ptr @"emit.internal:*winds*"
  %t451 = call i64 @rt_car(i64 %t450)
  %t452 = load i64, ptr @"emit.internal:*winds*"
  %t453 = call i64 @rt_cdr(i64 %t452)
  %t454 = call i64 @rt_root_slot(ptr @"emit.internal:*winds*", i64 %t453)
  store i64 %t454, ptr @"emit.internal:*winds*"
  %t455 = call i64 @rt_cdr(i64 %t451)
  call void @rt_check_callable(i64 %t455)
  %t456 = and i64 %t455, -8
  %t457 = inttoptr i64 %t456 to ptr
  %t458 = load i64, ptr %t457
  %t459 = inttoptr i64 %t458 to ptr
  %t460 = call fastcc i64%t459(i64 %t455, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t461 = load i64, ptr @"emit.internal:%unwind-to"
  call void @rt_check_callable(i64 %t461)
  %t462 = musttail call fastcc i64 @"emit.internal:code:%unwind-to"(i64 %t461, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t462
}

define fastcc i64 @"emit.internal:code:unwind-all!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t466 = icmp eq i64 %argc, 0
  br i1 %t466, label %argok195, label %arityerr194
arityerr194:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.55)
  unreachable
argok195:
  %t467 = load i64, ptr @"emit.internal:%unwind-to"
  call void @rt_check_callable(i64 %t467)
  %t468 = musttail call fastcc i64 @"emit.internal:code:%unwind-to"(i64 %t467, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t468
}

define fastcc i64 @"emit.internal:code_559"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t472 = icmp sge i64 %argc, 0
  br i1 %t472, label %argok197, label %arityerr196
arityerr196:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok197:
  %t473 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t473
  %t474 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t474
  %t475 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t475
  %t476 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t476
  %t477 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t477
  %t478 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t478
  %t479 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t479
  %t480 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t480
  %t481 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t482 = load i64, ptr @"emit.internal:*winds*"
  %t483 = call i64 @rt_cdr(i64 %t482)
  %t484 = call i64 @rt_root_slot(ptr @"emit.internal:*winds*", i64 %t483)
  store i64 %t484, ptr @"emit.internal:*winds*"
  %t485 = and i64 %self, -8
  %t486 = inttoptr i64 %t485 to ptr
  %t487 = getelementptr i64, ptr %t486, i64 1
  %t488 = load i64, ptr %t487
  call void @rt_check_callable(i64 %t488)
  %t489 = and i64 %t488, -8
  %t490 = inttoptr i64 %t489 to ptr
  %t491 = load i64, ptr %t490
  %t492 = inttoptr i64 %t491 to ptr
  %t493 = call fastcc i64%t492(i64 %t488, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t494 = load i64, ptr @"emit.internal:values"
  call void @rt_check_callable(i64 %t494)
  %t495 = and i64 %t494, -8
  %t496 = inttoptr i64 %t495 to ptr
  %t497 = load i64, ptr %t496
  %t498 = inttoptr i64 %t497 to ptr
  %t499 = call i64 @rt_list_length(i64 %t481)
  %t500 = add i64 0, %t499
  %t501 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t481, i64 8)
  %t513 = getelementptr i64, ptr %t501, i64 0
  %t505 = load i64, ptr %t513
  %t514 = getelementptr i64, ptr %t501, i64 1
  %t506 = load i64, ptr %t514
  %t515 = getelementptr i64, ptr %t501, i64 2
  %t507 = load i64, ptr %t515
  %t516 = getelementptr i64, ptr %t501, i64 3
  %t508 = load i64, ptr %t516
  %t517 = getelementptr i64, ptr %t501, i64 4
  %t509 = load i64, ptr %t517
  %t518 = getelementptr i64, ptr %t501, i64 5
  %t510 = load i64, ptr %t518
  %t519 = getelementptr i64, ptr %t501, i64 6
  %t511 = load i64, ptr %t519
  %t520 = getelementptr i64, ptr %t501, i64 7
  %t512 = load i64, ptr %t520
  %t502 = icmp sgt i64 %t500, 8
  %t503 = getelementptr i64, ptr %t501, i64 8
  %t504 = select i1 %t502, ptr %t503, ptr null
  %t521 = musttail call fastcc i64 %t498(i64 %t494, i64 %t500, i64 %t505, i64 %t506, i64 %t507, i64 %t508, i64 %t509, i64 %t510, i64 %t511, i64 %t512, ptr %t504)
  ret i64 %t521
}

define fastcc i64 @"min-entry:$emit.internal$ccode_559"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t522 = load i64, ptr @"emit.internal:*winds*"
  %t523 = call i64 @rt_cdr(i64 %t522)
  %t524 = call i64 @rt_root_slot(ptr @"emit.internal:*winds*", i64 %t523)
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
  %t539 = call i64 @rt_list_length(i64 2)
  %t540 = add i64 0, %t539
  %t541 = call ptr @rt_apply_argv(i64 0, ptr null, i64 2, i64 8)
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

define fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t562 = icmp eq i64 %argc, 3
  br i1 %t562, label %argok199, label %arityerr198
arityerr198:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.57)
  unreachable
argok199:
  call void @rt_check_callable(i64 %a0)
  %t563 = and i64 %a0, -8
  %t564 = inttoptr i64 %t563 to ptr
  %t565 = load i64, ptr %t564
  %t566 = inttoptr i64 %t565 to ptr
  %t567 = call fastcc i64%t566(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t568 = call i64 @rt_cons(i64 %a0, i64 %a2)
  %t569 = load i64, ptr @"emit.internal:*winds*"
  %t570 = call i64 @rt_cons(i64 %t568, i64 %t569)
  %t571 = call i64 @rt_root_slot(ptr @"emit.internal:*winds*", i64 %t570)
  store i64 %t571, ptr @"emit.internal:*winds*"
  %t572 = call ptr @rt_alloc_words(i64 2)
  %t573 = ptrtoint ptr %t572 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_559" to i64), ptr %t572
  %t574 = getelementptr i64, ptr %t572, i64 1
  store i64 %a2, ptr %t574
  %t575 = or i64 %t573, 4
  %t576 = load i64, ptr @"emit.internal:call-with-values"
  call void @rt_check_callable(i64 %t576)
  %t577 = musttail call fastcc i64 @"emit.internal:code:call-with-values"(i64 %t576, i64 2, i64 %a1, i64 %t575, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t577
}

define fastcc i64 @"emit.internal:code_567"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t581 = icmp eq i64 %argc, 2
  br i1 %t581, label %argok201, label %arityerr200
arityerr200:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.59)
  unreachable
argok201:
  %t582 = call i64 @rt_null_p(i64 %a0)
  %t583 = icmp ne i64 %t582, 1
  br i1 %t583, label %then202, label %else203
then202:
  %t584 = and i64 %self, -8
  %t585 = inttoptr i64 %t584 to ptr
  %t586 = getelementptr i64, ptr %t585, i64 1
  %t587 = load i64, ptr %t586
  ret i64 %t587
else203:
  %t588 = and i64 %self, -8
  %t589 = inttoptr i64 %t588 to ptr
  %t590 = getelementptr i64, ptr %t589, i64 1
  %t591 = load i64, ptr %t590
  %t592 = call i64 @rt_car(i64 %a0)
  %t593 = call i64 @rt_vector_set(i64 %t591, i64 %a1, i64 %t592)
  %t594 = call i64 @rt_cdr(i64 %a0)
  %t595 = or i64 %a1, 8
  %t596 = and i64 %t595, 7
  %t597 = icmp eq i64 %t596, 0
  br i1 %t597, label %fixfast204, label %fixslow205
fixfast204:
  %t598 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t599 = extractvalue {i64, i1} %t598, 0
  %t600 = extractvalue {i64, i1} %t598, 1
  br i1 %t600, label %fixslow205, label %fixmerge206
fixslow205:
  %t601 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge206
fixmerge206:
  %t602 = phi i64 [ %t599, %fixfast204 ], [ %t601, %fixslow205 ]
  %t603 = musttail call fastcc i64 @"emit.internal:code_567"(i64 %self, i64 2, i64 %t594, i64 %t602, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t603
}

define fastcc i64 @"emit.internal:code:list->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t604 = icmp eq i64 %argc, 1
  br i1 %t604, label %argok208, label %arityerr207
arityerr207:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.61)
  unreachable
argok208:
  %t605 = load i64, ptr @"emit.internal:length"
  call void @rt_check_callable(i64 %t605)
  %t606 = call fastcc i64 @"emit.internal:code:length"(i64 %t605, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t607 = call i64 @rt_make_vector(i64 %t606, i64 0)
  %t608 = call ptr @rt_alloc_words(i64 3)
  %t609 = ptrtoint ptr %t608 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_567" to i64), ptr %t608
  %t610 = or i64 %t609, 4
  %t611 = getelementptr i64, ptr %t608, i64 1
  store i64 %t607, ptr %t611
  %t612 = getelementptr i64, ptr %t608, i64 2
  store i64 %t610, ptr %t612
  %t613 = musttail call fastcc i64 @"emit.internal:code_567"(i64 %t610, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t613
}

define fastcc i64 @"emit.internal:code_575"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t617 = icmp eq i64 %argc, 2
  br i1 %t617, label %argok210, label %arityerr209
arityerr209:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.63)
  unreachable
argok210:
  %t618 = call i64 @rt_null_p(i64 %a0)
  %t619 = icmp ne i64 %t618, 1
  br i1 %t619, label %then211, label %else212
then211:
  %t620 = and i64 %self, -8
  %t621 = inttoptr i64 %t620 to ptr
  %t622 = getelementptr i64, ptr %t621, i64 1
  %t623 = load i64, ptr %t622
  ret i64 %t623
else212:
  %t624 = and i64 %self, -8
  %t625 = inttoptr i64 %t624 to ptr
  %t626 = getelementptr i64, ptr %t625, i64 1
  %t627 = load i64, ptr %t626
  %t628 = call i64 @rt_car(i64 %a0)
  %t629 = call i64 @rt_bytevector_u8_set(i64 %t627, i64 %a1, i64 %t628)
  %t630 = call i64 @rt_cdr(i64 %a0)
  %t631 = or i64 %a1, 8
  %t632 = and i64 %t631, 7
  %t633 = icmp eq i64 %t632, 0
  br i1 %t633, label %fixfast213, label %fixslow214
fixfast213:
  %t634 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t635 = extractvalue {i64, i1} %t634, 0
  %t636 = extractvalue {i64, i1} %t634, 1
  br i1 %t636, label %fixslow214, label %fixmerge215
fixslow214:
  %t637 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge215
fixmerge215:
  %t638 = phi i64 [ %t635, %fixfast213 ], [ %t637, %fixslow214 ]
  %t639 = musttail call fastcc i64 @"emit.internal:code_575"(i64 %self, i64 2, i64 %t630, i64 %t638, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t639
}

define fastcc i64 @"emit.internal:code:list->bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t640 = icmp eq i64 %argc, 1
  br i1 %t640, label %argok217, label %arityerr216
arityerr216:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.65)
  unreachable
argok217:
  %t641 = load i64, ptr @"emit.internal:length"
  call void @rt_check_callable(i64 %t641)
  %t642 = call fastcc i64 @"emit.internal:code:length"(i64 %t641, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t643 = call i64 @rt_make_bytevector(i64 %t642, i64 0)
  %t644 = call ptr @rt_alloc_words(i64 3)
  %t645 = ptrtoint ptr %t644 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_575" to i64), ptr %t644
  %t646 = or i64 %t645, 4
  %t647 = getelementptr i64, ptr %t644, i64 1
  store i64 %t643, ptr %t647
  %t648 = getelementptr i64, ptr %t644, i64 2
  store i64 %t646, ptr %t648
  %t649 = musttail call fastcc i64 @"emit.internal:code_575"(i64 %t646, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t649
}

define fastcc i64 @"emit.internal:code:values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t653 = icmp sge i64 %argc, 0
  br i1 %t653, label %argok219, label %arityerr218
arityerr218:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.67)
  unreachable
argok219:
  %t654 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t654
  %t655 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t655
  %t656 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t656
  %t657 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t657
  %t658 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t658
  %t659 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t659
  %t660 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t660
  %t661 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t661
  %t662 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %restspill, ptr %overflow)
  %t663 = call i64 @rt_pair_p(i64 %t662)
  %t664 = icmp ne i64 %t663, 1
  br i1 %t664, label %then220, label %else221
then220:
  %t665 = call i64 @rt_cdr(i64 %t662)
  %t666 = call i64 @rt_null_p(i64 %t665)
  br label %merge222
else221:
  br label %merge222
merge222:
  %t667 = phi i64 [ %t666, %then220 ], [ 1, %else221 ]
  %t668 = icmp ne i64 %t667, 1
  br i1 %t668, label %then223, label %else224
then223:
  %t669 = call i64 @rt_car(i64 %t662)
  ret i64 %t669
else224:
  %t670 = call i64 @rt_list_to_mv(i64 %t662)
  ret i64 %t670
}

define fastcc i64 @"min-entry:$emit.internal$ccode$cvalues"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t671 = call i64 @rt_pair_p(i64 2)
  %t672 = icmp ne i64 %t671, 1
  br i1 %t672, label %then225, label %else226
then225:
  %t673 = call i64 @rt_cdr(i64 2)
  %t674 = call i64 @rt_null_p(i64 %t673)
  br label %merge227
else226:
  br label %merge227
merge227:
  %t675 = phi i64 [ %t674, %then225 ], [ 1, %else226 ]
  %t676 = icmp ne i64 %t675, 1
  br i1 %t676, label %then228, label %else229
then228:
  %t677 = call i64 @rt_car(i64 2)
  ret i64 %t677
else229:
  %t678 = call i64 @rt_list_to_mv(i64 2)
  ret i64 %t678
}

define fastcc i64 @"emit.internal:code:call-with-values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t682 = icmp eq i64 %argc, 2
  br i1 %t682, label %argok231, label %arityerr230
arityerr230:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.69)
  unreachable
argok231:
  call void @rt_check_callable(i64 %a0)
  %t683 = and i64 %a0, -8
  %t684 = inttoptr i64 %t683 to ptr
  %t685 = load i64, ptr %t684
  %t686 = inttoptr i64 %t685 to ptr
  %t687 = call fastcc i64%t686(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t688 = call i64 @rt_mv_p(i64 %t687)
  %t689 = icmp ne i64 %t688, 1
  br i1 %t689, label %then232, label %else233
then232:
  %t690 = call i64 @rt_mv_to_list(i64 %t687)
  call void @rt_check_callable(i64 %a1)
  %t691 = and i64 %a1, -8
  %t692 = inttoptr i64 %t691 to ptr
  %t693 = load i64, ptr %t692
  %t694 = inttoptr i64 %t693 to ptr
  %t695 = call i64 @rt_list_length(i64 %t690)
  %t696 = add i64 0, %t695
  %t697 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t690, i64 8)
  %t709 = getelementptr i64, ptr %t697, i64 0
  %t701 = load i64, ptr %t709
  %t710 = getelementptr i64, ptr %t697, i64 1
  %t702 = load i64, ptr %t710
  %t711 = getelementptr i64, ptr %t697, i64 2
  %t703 = load i64, ptr %t711
  %t712 = getelementptr i64, ptr %t697, i64 3
  %t704 = load i64, ptr %t712
  %t713 = getelementptr i64, ptr %t697, i64 4
  %t705 = load i64, ptr %t713
  %t714 = getelementptr i64, ptr %t697, i64 5
  %t706 = load i64, ptr %t714
  %t715 = getelementptr i64, ptr %t697, i64 6
  %t707 = load i64, ptr %t715
  %t716 = getelementptr i64, ptr %t697, i64 7
  %t708 = load i64, ptr %t716
  %t698 = icmp sgt i64 %t696, 8
  %t699 = getelementptr i64, ptr %t697, i64 8
  %t700 = select i1 %t698, ptr %t699, ptr null
  %t717 = musttail call fastcc i64 %t694(i64 %a1, i64 %t696, i64 %t701, i64 %t702, i64 %t703, i64 %t704, i64 %t705, i64 %t706, i64 %t707, i64 %t708, ptr %t700)
  ret i64 %t717
else233:
  call void @rt_check_callable(i64 %a1)
  %t718 = and i64 %a1, -8
  %t719 = inttoptr i64 %t718 to ptr
  %t720 = load i64, ptr %t719
  %t721 = inttoptr i64 %t720 to ptr
  %t722 = musttail call fastcc i64 %t721(i64 %a1, i64 1, i64 %t687, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t722
}

define fastcc i64 @"emit.internal:code:rd-ws?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t726 = icmp eq i64 %argc, 1
  br i1 %t726, label %argok235, label %arityerr234
arityerr234:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.71)
  unreachable
argok235:
  %t727 = call i64 @rt_char_to_integer(i64 %a0)
  %t728 = or i64 %t727, 256
  %t729 = and i64 %t728, 7
  %t730 = icmp eq i64 %t729, 0
  br i1 %t730, label %fixfast236, label %fixslow237
fixfast236:
  %t731 = icmp eq i64 %t727, 256
  %t732 = select i1 %t731, i64 257, i64 1
  br label %fixmerge238
fixslow237:
  %t733 = call i64 @rt_num_eq(i64 %t727, i64 256)
  br label %fixmerge238
fixmerge238:
  %t734 = phi i64 [ %t732, %fixfast236 ], [ %t733, %fixslow237 ]
  %t735 = icmp ne i64 %t734, 1
  br i1 %t735, label %then239, label %else240
then239:
  ret i64 %t734
else240:
  %t736 = or i64 %t727, 72
  %t737 = and i64 %t736, 7
  %t738 = icmp eq i64 %t737, 0
  br i1 %t738, label %fixfast241, label %fixslow242
fixfast241:
  %t739 = icmp eq i64 %t727, 72
  %t740 = select i1 %t739, i64 257, i64 1
  br label %fixmerge243
fixslow242:
  %t741 = call i64 @rt_num_eq(i64 %t727, i64 72)
  br label %fixmerge243
fixmerge243:
  %t742 = phi i64 [ %t740, %fixfast241 ], [ %t741, %fixslow242 ]
  %t743 = icmp ne i64 %t742, 1
  br i1 %t743, label %then244, label %else245
then244:
  ret i64 %t742
else245:
  %t744 = or i64 %t727, 80
  %t745 = and i64 %t744, 7
  %t746 = icmp eq i64 %t745, 0
  br i1 %t746, label %fixfast246, label %fixslow247
fixfast246:
  %t747 = icmp eq i64 %t727, 80
  %t748 = select i1 %t747, i64 257, i64 1
  br label %fixmerge248
fixslow247:
  %t749 = call i64 @rt_num_eq(i64 %t727, i64 80)
  br label %fixmerge248
fixmerge248:
  %t750 = phi i64 [ %t748, %fixfast246 ], [ %t749, %fixslow247 ]
  %t751 = icmp ne i64 %t750, 1
  br i1 %t751, label %then249, label %else250
then249:
  ret i64 %t750
else250:
  %t752 = or i64 %t727, 104
  %t753 = and i64 %t752, 7
  %t754 = icmp eq i64 %t753, 0
  br i1 %t754, label %fixfast251, label %fixslow252
fixfast251:
  %t755 = icmp eq i64 %t727, 104
  %t756 = select i1 %t755, i64 257, i64 1
  br label %fixmerge253
fixslow252:
  %t757 = call i64 @rt_num_eq(i64 %t727, i64 104)
  br label %fixmerge253
fixmerge253:
  %t758 = phi i64 [ %t756, %fixfast251 ], [ %t757, %fixslow252 ]
  %t759 = icmp ne i64 %t758, 1
  br i1 %t759, label %then254, label %else255
then254:
  ret i64 %t758
else255:
  %t760 = or i64 %t727, 96
  %t761 = and i64 %t760, 7
  %t762 = icmp eq i64 %t761, 0
  br i1 %t762, label %fixfast256, label %fixslow257
fixfast256:
  %t763 = icmp eq i64 %t727, 96
  %t764 = select i1 %t763, i64 257, i64 1
  br label %fixmerge258
fixslow257:
  %t765 = call i64 @rt_num_eq(i64 %t727, i64 96)
  br label %fixmerge258
fixmerge258:
  %t766 = phi i64 [ %t764, %fixfast256 ], [ %t765, %fixslow257 ]
  %t767 = icmp ne i64 %t766, 1
  br i1 %t767, label %then259, label %else260
then259:
  ret i64 %t766
else260:
  %t768 = or i64 %t727, 88
  %t769 = and i64 %t768, 7
  %t770 = icmp eq i64 %t769, 0
  br i1 %t770, label %fixfast261, label %fixslow262
fixfast261:
  %t771 = icmp eq i64 %t727, 88
  %t772 = select i1 %t771, i64 257, i64 1
  br label %fixmerge263
fixslow262:
  %t773 = call i64 @rt_num_eq(i64 %t727, i64 88)
  br label %fixmerge263
fixmerge263:
  %t774 = phi i64 [ %t772, %fixfast261 ], [ %t773, %fixslow262 ]
  ret i64 %t774
}

define fastcc i64 @"emit.internal:code:rd-digit?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t778 = icmp eq i64 %argc, 1
  br i1 %t778, label %argok265, label %arityerr264
arityerr264:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.73)
  unreachable
argok265:
  %t779 = call i64 @rt_char_to_integer(i64 %a0)
  %t780 = or i64 376, %t779
  %t781 = and i64 %t780, 7
  %t782 = icmp eq i64 %t781, 0
  br i1 %t782, label %fixfast266, label %fixslow267
fixfast266:
  %t783 = icmp slt i64 376, %t779
  %t784 = select i1 %t783, i64 257, i64 1
  br label %fixmerge268
fixslow267:
  %t785 = call i64 @rt_lt(i64 376, i64 %t779)
  br label %fixmerge268
fixmerge268:
  %t786 = phi i64 [ %t784, %fixfast266 ], [ %t785, %fixslow267 ]
  %t787 = icmp ne i64 %t786, 1
  br i1 %t787, label %then269, label %else270
then269:
  %t788 = or i64 %t779, 464
  %t789 = and i64 %t788, 7
  %t790 = icmp eq i64 %t789, 0
  br i1 %t790, label %fixfast271, label %fixslow272
fixfast271:
  %t791 = icmp slt i64 %t779, 464
  %t792 = select i1 %t791, i64 257, i64 1
  br label %fixmerge273
fixslow272:
  %t793 = call i64 @rt_lt(i64 %t779, i64 464)
  br label %fixmerge273
fixmerge273:
  %t794 = phi i64 [ %t792, %fixfast271 ], [ %t793, %fixslow272 ]
  ret i64 %t794
else270:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-delim?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t798 = icmp eq i64 %argc, 1
  br i1 %t798, label %argok275, label %arityerr274
arityerr274:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.75)
  unreachable
argok275:
  %t799 = call i64 @rt_char_to_integer(i64 %a0)
  %t800 = load i64, ptr @"emit.internal:rd-ws?"
  call void @rt_check_callable(i64 %t800)
  %t801 = call fastcc i64 @"emit.internal:code:rd-ws?"(i64 %t800, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t802 = icmp ne i64 %t801, 1
  br i1 %t802, label %then276, label %else277
then276:
  ret i64 %t801
else277:
  %t803 = or i64 %t799, 320
  %t804 = and i64 %t803, 7
  %t805 = icmp eq i64 %t804, 0
  br i1 %t805, label %fixfast278, label %fixslow279
fixfast278:
  %t806 = icmp eq i64 %t799, 320
  %t807 = select i1 %t806, i64 257, i64 1
  br label %fixmerge280
fixslow279:
  %t808 = call i64 @rt_num_eq(i64 %t799, i64 320)
  br label %fixmerge280
fixmerge280:
  %t809 = phi i64 [ %t807, %fixfast278 ], [ %t808, %fixslow279 ]
  %t810 = icmp ne i64 %t809, 1
  br i1 %t810, label %then281, label %else282
then281:
  ret i64 %t809
else282:
  %t811 = or i64 %t799, 328
  %t812 = and i64 %t811, 7
  %t813 = icmp eq i64 %t812, 0
  br i1 %t813, label %fixfast283, label %fixslow284
fixfast283:
  %t814 = icmp eq i64 %t799, 328
  %t815 = select i1 %t814, i64 257, i64 1
  br label %fixmerge285
fixslow284:
  %t816 = call i64 @rt_num_eq(i64 %t799, i64 328)
  br label %fixmerge285
fixmerge285:
  %t817 = phi i64 [ %t815, %fixfast283 ], [ %t816, %fixslow284 ]
  %t818 = icmp ne i64 %t817, 1
  br i1 %t818, label %then286, label %else287
then286:
  ret i64 %t817
else287:
  %t819 = or i64 %t799, 728
  %t820 = and i64 %t819, 7
  %t821 = icmp eq i64 %t820, 0
  br i1 %t821, label %fixfast288, label %fixslow289
fixfast288:
  %t822 = icmp eq i64 %t799, 728
  %t823 = select i1 %t822, i64 257, i64 1
  br label %fixmerge290
fixslow289:
  %t824 = call i64 @rt_num_eq(i64 %t799, i64 728)
  br label %fixmerge290
fixmerge290:
  %t825 = phi i64 [ %t823, %fixfast288 ], [ %t824, %fixslow289 ]
  %t826 = icmp ne i64 %t825, 1
  br i1 %t826, label %then291, label %else292
then291:
  ret i64 %t825
else292:
  %t827 = or i64 %t799, 744
  %t828 = and i64 %t827, 7
  %t829 = icmp eq i64 %t828, 0
  br i1 %t829, label %fixfast293, label %fixslow294
fixfast293:
  %t830 = icmp eq i64 %t799, 744
  %t831 = select i1 %t830, i64 257, i64 1
  br label %fixmerge295
fixslow294:
  %t832 = call i64 @rt_num_eq(i64 %t799, i64 744)
  br label %fixmerge295
fixmerge295:
  %t833 = phi i64 [ %t831, %fixfast293 ], [ %t832, %fixslow294 ]
  %t834 = icmp ne i64 %t833, 1
  br i1 %t834, label %then296, label %else297
then296:
  ret i64 %t833
else297:
  %t835 = or i64 %t799, 272
  %t836 = and i64 %t835, 7
  %t837 = icmp eq i64 %t836, 0
  br i1 %t837, label %fixfast298, label %fixslow299
fixfast298:
  %t838 = icmp eq i64 %t799, 272
  %t839 = select i1 %t838, i64 257, i64 1
  br label %fixmerge300
fixslow299:
  %t840 = call i64 @rt_num_eq(i64 %t799, i64 272)
  br label %fixmerge300
fixmerge300:
  %t841 = phi i64 [ %t839, %fixfast298 ], [ %t840, %fixslow299 ]
  %t842 = icmp ne i64 %t841, 1
  br i1 %t842, label %then301, label %else302
then301:
  ret i64 %t841
else302:
  %t843 = or i64 %t799, 472
  %t844 = and i64 %t843, 7
  %t845 = icmp eq i64 %t844, 0
  br i1 %t845, label %fixfast303, label %fixslow304
fixfast303:
  %t846 = icmp eq i64 %t799, 472
  %t847 = select i1 %t846, i64 257, i64 1
  br label %fixmerge305
fixslow304:
  %t848 = call i64 @rt_num_eq(i64 %t799, i64 472)
  br label %fixmerge305
fixmerge305:
  %t849 = phi i64 [ %t847, %fixfast303 ], [ %t848, %fixslow304 ]
  ret i64 %t849
}

define fastcc i64 @"emit.internal:code:rd-fail-code"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t853 = icmp eq i64 %argc, 1
  br i1 %t853, label %argok307, label %arityerr306
arityerr306:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.77)
  unreachable
argok307:
  %t854 = or i64 -24, %a0
  %t855 = and i64 %t854, 7
  %t856 = icmp eq i64 %t855, 0
  br i1 %t856, label %fixfast308, label %fixslow309
fixfast308:
  %t857 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 -24, i64 %a0)
  %t858 = extractvalue {i64, i1} %t857, 0
  %t859 = extractvalue {i64, i1} %t857, 1
  br i1 %t859, label %fixslow309, label %fixmerge310
fixslow309:
  %t860 = call i64 @rt_sub(i64 -24, i64 %a0)
  br label %fixmerge310
fixmerge310:
  %t861 = phi i64 [ %t858, %fixfast308 ], [ %t860, %fixslow309 ]
  ret i64 %t861
}

define fastcc i64 @"emit.internal:code:rd-fail?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t865 = icmp eq i64 %argc, 1
  br i1 %t865, label %argok312, label %arityerr311
arityerr311:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.79)
  unreachable
argok312:
  %t866 = or i64 %a0, 0
  %t867 = and i64 %t866, 7
  %t868 = icmp eq i64 %t867, 0
  br i1 %t868, label %fixfast313, label %fixslow314
fixfast313:
  %t869 = icmp slt i64 %a0, 0
  %t870 = select i1 %t869, i64 257, i64 1
  br label %fixmerge315
fixslow314:
  %t871 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge315
fixmerge315:
  %t872 = phi i64 [ %t870, %fixfast313 ], [ %t871, %fixslow314 ]
  ret i64 %t872
}

define fastcc i64 @"emit.internal:code:rd-fail-pos"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t876 = icmp eq i64 %argc, 1
  br i1 %t876, label %argok317, label %arityerr316
arityerr316:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.81)
  unreachable
argok317:
  %t877 = or i64 0, %a0
  %t878 = and i64 %t877, 7
  %t879 = icmp eq i64 %t878, 0
  br i1 %t879, label %fixfast318, label %fixslow319
fixfast318:
  %t880 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t881 = extractvalue {i64, i1} %t880, 0
  %t882 = extractvalue {i64, i1} %t880, 1
  br i1 %t882, label %fixslow319, label %fixmerge320
fixslow319:
  %t883 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge320
fixmerge320:
  %t884 = phi i64 [ %t881, %fixfast318 ], [ %t883, %fixslow319 ]
  %t885 = or i64 %t884, 24
  %t886 = and i64 %t885, 7
  %t887 = icmp eq i64 %t886, 0
  br i1 %t887, label %fixfast321, label %fixslow322
fixfast321:
  %t888 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t884, i64 24)
  %t889 = extractvalue {i64, i1} %t888, 0
  %t890 = extractvalue {i64, i1} %t888, 1
  br i1 %t890, label %fixslow322, label %fixmerge323
fixslow322:
  %t891 = call i64 @rt_sub(i64 %t884, i64 24)
  br label %fixmerge323
fixmerge323:
  %t892 = phi i64 [ %t889, %fixfast321 ], [ %t891, %fixslow322 ]
  ret i64 %t892
}

define fastcc i64 @"emit.internal:code:rd-fail"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t896 = icmp eq i64 %argc, 2
  br i1 %t896, label %argok325, label %arityerr324
arityerr324:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.83)
  unreachable
argok325:
  %t897 = load i64, ptr @"emit.internal:rd-fail-code"
  call void @rt_check_callable(i64 %t897)
  %t898 = call fastcc i64 @"emit.internal:code:rd-fail-code"(i64 %t897, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t899 = call i64 @rt_cons(i64 %a0, i64 %t898)
  ret i64 %t899
}

define fastcc i64 @"emit.internal:code:rd-set-more!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t904 = icmp eq i64 %argc, 1
  br i1 %t904, label %argok327, label %arityerr326
arityerr326:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.85)
  unreachable
argok327:
  %t905 = call i64 @rt_root_slot(ptr @"emit.internal:rd-more", i64 %a0)
  store i64 %t905, ptr @"emit.internal:rd-more"
  ret i64 17
}

define fastcc i64 @"emit.internal:code:rd-refill"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t909 = icmp eq i64 %argc, 1
  br i1 %t909, label %argok329, label %arityerr328
arityerr328:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.87)
  unreachable
argok329:
  %t910 = load i64, ptr @"emit.internal:rd-more"
  %t911 = icmp ne i64 %t910, 1
  br i1 %t911, label %then330, label %else331
then330:
  %t912 = load i64, ptr @"emit.internal:rd-more"
  call void @rt_check_callable(i64 %t912)
  %t913 = and i64 %t912, -8
  %t914 = inttoptr i64 %t913 to ptr
  %t915 = load i64, ptr %t914
  %t916 = inttoptr i64 %t915 to ptr
  %t917 = musttail call fastcc i64 %t916(i64 %t912, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t917
else331:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-view-past"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t921 = icmp eq i64 %argc, 3
  br i1 %t921, label %argok333, label %arityerr332
arityerr332:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.89)
  unreachable
argok333:
  %t922 = or i64 %a2, %a1
  %t923 = and i64 %t922, 7
  %t924 = icmp eq i64 %t923, 0
  br i1 %t924, label %fixfast334, label %fixslow335
fixfast334:
  %t925 = icmp slt i64 %a2, %a1
  %t926 = select i1 %t925, i64 257, i64 1
  br label %fixmerge336
fixslow335:
  %t927 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge336
fixmerge336:
  %t928 = phi i64 [ %t926, %fixfast334 ], [ %t927, %fixslow335 ]
  %t929 = icmp ne i64 %t928, 1
  br i1 %t929, label %then337, label %else338
then337:
  ret i64 %a0
else338:
  %t930 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t930)
  %t931 = call fastcc i64 @"emit.internal:code:rd-refill"(i64 %t930, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t932 = icmp ne i64 %t931, 1
  br i1 %t932, label %then339, label %else340
then339:
  %t933 = call i64 @rt_string_length(i64 %t931)
  %t934 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t934)
  %t935 = musttail call fastcc i64 @"emit.internal:code:rd-view-past"(i64 %t934, i64 3, i64 %t931, i64 %t933, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t935
else340:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-latest"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t939 = icmp eq i64 %argc, 2
  br i1 %t939, label %argok342, label %arityerr341
arityerr341:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.91)
  unreachable
argok342:
  %t940 = call i64 @rt_string_length(i64 %a0)
  %t941 = or i64 %a1, %t940
  %t942 = and i64 %t941, 7
  %t943 = icmp eq i64 %t942, 0
  br i1 %t943, label %fixfast343, label %fixslow344
fixfast343:
  %t944 = icmp slt i64 %a1, %t940
  %t945 = select i1 %t944, i64 257, i64 1
  br label %fixmerge345
fixslow344:
  %t946 = call i64 @rt_lt(i64 %a1, i64 %t940)
  br label %fixmerge345
fixmerge345:
  %t947 = phi i64 [ %t945, %fixfast343 ], [ %t946, %fixslow344 ]
  %t948 = icmp ne i64 %t947, 1
  br i1 %t948, label %then346, label %else347
then346:
  br label %merge348
else347:
  %t949 = or i64 %a1, %t940
  %t950 = and i64 %t949, 7
  %t951 = icmp eq i64 %t950, 0
  br i1 %t951, label %fixfast349, label %fixslow350
fixfast349:
  %t952 = icmp eq i64 %a1, %t940
  %t953 = select i1 %t952, i64 257, i64 1
  br label %fixmerge351
fixslow350:
  %t954 = call i64 @rt_num_eq(i64 %a1, i64 %t940)
  br label %fixmerge351
fixmerge351:
  %t955 = phi i64 [ %t953, %fixfast349 ], [ %t954, %fixslow350 ]
  br label %merge348
merge348:
  %t956 = phi i64 [ 257, %then346 ], [ %t955, %fixmerge351 ]
  %t957 = icmp ne i64 %t956, 1
  br i1 %t957, label %then352, label %else353
then352:
  ret i64 %a0
else353:
  %t958 = call i64 @rt_string_length(i64 %a0)
  %t959 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t959)
  %t960 = musttail call fastcc i64 @"emit.internal:code:rd-refill"(i64 %t959, i64 1, i64 %t958, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t960
}

define fastcc i64 @"emit.internal:code:rd-state"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t964 = icmp eq i64 %argc, 1
  br i1 %t964, label %argok355, label %arityerr354
arityerr354:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.93)
  unreachable
argok355:
  %t965 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t965)
  %t966 = and i64 %t965, -8
  %t967 = inttoptr i64 %t966 to ptr
  %t968 = load i64, ptr %t967
  %t969 = inttoptr i64 %t968 to ptr
  %t970 = call fastcc i64%t969(i64 %t965, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t971 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t971)
  %t972 = call fastcc i64 @"emit.internal:code:list->vector"(i64 %t971, i64 1, i64 %t970, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t973 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t973)
  %t974 = and i64 %t973, -8
  %t975 = inttoptr i64 %t974 to ptr
  %t976 = load i64, ptr %t975
  %t977 = inttoptr i64 %t976 to ptr
  %t978 = call fastcc i64%t977(i64 %t973, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t979 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t979)
  %t980 = call fastcc i64 @"emit.internal:code:list->vector"(i64 %t979, i64 1, i64 %t978, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t981 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t981)
  %t982 = and i64 %t981, -8
  %t983 = inttoptr i64 %t982 to ptr
  %t984 = load i64, ptr %t983
  %t985 = inttoptr i64 %t984 to ptr
  %t986 = call fastcc i64%t985(i64 %t981, i64 3, i64 %t972, i64 2, i64 %t980, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t987 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t987)
  %t988 = musttail call fastcc i64 @"emit.internal:code:list->vector"(i64 %t987, i64 1, i64 %t986, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t988
}

define fastcc i64 @"emit.internal:code:rd-state-from-cell"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t992 = icmp eq i64 %argc, 1
  br i1 %t992, label %argok357, label %arityerr356
arityerr356:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.95)
  unreachable
argok357:
  %t993 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t993)
  %t994 = and i64 %t993, -8
  %t995 = inttoptr i64 %t994 to ptr
  %t996 = load i64, ptr %t995
  %t997 = inttoptr i64 %t996 to ptr
  %t998 = call fastcc i64%t997(i64 %t993, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t999 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t999)
  %t1000 = call fastcc i64 @"emit.internal:code:list->vector"(i64 %t999, i64 1, i64 %t998, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1001 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t1001)
  %t1002 = and i64 %t1001, -8
  %t1003 = inttoptr i64 %t1002 to ptr
  %t1004 = load i64, ptr %t1003
  %t1005 = inttoptr i64 %t1004 to ptr
  %t1006 = call fastcc i64%t1005(i64 %t1001, i64 3, i64 %a0, i64 2, i64 %t1000, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1007 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t1007)
  %t1008 = musttail call fastcc i64 @"emit.internal:code:list->vector"(i64 %t1007, i64 1, i64 %t1006, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1008
}

define fastcc i64 @"emit.internal:code:rd-state-child"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1012 = icmp eq i64 %argc, 1
  br i1 %t1012, label %argok359, label %arityerr358
arityerr358:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.97)
  unreachable
argok359:
  %t1013 = call i64 @rt_vector_ref(i64 %a0, i64 0)
  %t1014 = load i64, ptr @"emit.internal:rd-state-from-cell"
  call void @rt_check_callable(i64 %t1014)
  %t1015 = musttail call fastcc i64 @"emit.internal:code:rd-state-from-cell"(i64 %t1014, i64 1, i64 %t1013, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1015
}

define fastcc i64 @"emit.internal:code:rd-fold?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1019 = icmp eq i64 %argc, 1
  br i1 %t1019, label %argok361, label %arityerr360
arityerr360:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.99)
  unreachable
argok361:
  %t1020 = call i64 @rt_vector_ref(i64 %a0, i64 0)
  %t1021 = call i64 @rt_vector_ref(i64 %t1020, i64 0)
  ret i64 %t1021
}

define fastcc i64 @"emit.internal:code:rd-set-fold!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1025 = icmp eq i64 %argc, 2
  br i1 %t1025, label %argok363, label %arityerr362
arityerr362:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.101)
  unreachable
argok363:
  %t1026 = call i64 @rt_vector_ref(i64 %a0, i64 0)
  %t1027 = call i64 @rt_vector_set(i64 %t1026, i64 0, i64 %a1)
  ret i64 %t1027
}

define fastcc i64 @"emit.internal:code_686"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1031 = icmp eq i64 %argc, 3
  br i1 %t1031, label %argok365, label %arityerr364
arityerr364:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.103)
  unreachable
argok365:
  %t1032 = and i64 %self, -8
  %t1033 = inttoptr i64 %t1032 to ptr
  %t1034 = getelementptr i64, ptr %t1033, i64 1
  %t1035 = load i64, ptr %t1034
  %t1036 = or i64 %a2, %t1035
  %t1037 = and i64 %t1036, 7
  %t1038 = icmp eq i64 %t1037, 0
  br i1 %t1038, label %fixfast366, label %fixslow367
fixfast366:
  %t1039 = icmp eq i64 %a2, %t1035
  %t1040 = select i1 %t1039, i64 257, i64 1
  br label %fixmerge368
fixslow367:
  %t1041 = call i64 @rt_num_eq(i64 %a2, i64 %t1035)
  br label %fixmerge368
fixmerge368:
  %t1042 = phi i64 [ %t1040, %fixfast366 ], [ %t1041, %fixslow367 ]
  %t1043 = icmp ne i64 %t1042, 1
  br i1 %t1043, label %then369, label %else370
then369:
  ret i64 257
else370:
  %t1044 = and i64 %self, -8
  %t1045 = inttoptr i64 %t1044 to ptr
  %t1046 = getelementptr i64, ptr %t1045, i64 2
  %t1047 = load i64, ptr %t1046
  %t1048 = or i64 %t1047, %a2
  %t1049 = and i64 %t1048, 7
  %t1050 = icmp eq i64 %t1049, 0
  br i1 %t1050, label %fixfast371, label %fixslow372
fixfast371:
  %t1051 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t1047, i64 %a2)
  %t1052 = extractvalue {i64, i1} %t1051, 0
  %t1053 = extractvalue {i64, i1} %t1051, 1
  br i1 %t1053, label %fixslow372, label %fixmerge373
fixslow372:
  %t1054 = call i64 @rt_add(i64 %t1047, i64 %a2)
  br label %fixmerge373
fixmerge373:
  %t1055 = phi i64 [ %t1052, %fixfast371 ], [ %t1054, %fixslow372 ]
  %t1056 = or i64 %t1055, %a1
  %t1057 = and i64 %t1056, 7
  %t1058 = icmp eq i64 %t1057, 0
  br i1 %t1058, label %fixfast374, label %fixslow375
fixfast374:
  %t1059 = icmp slt i64 %t1055, %a1
  %t1060 = select i1 %t1059, i64 257, i64 1
  br label %fixmerge376
fixslow375:
  %t1061 = call i64 @rt_lt(i64 %t1055, i64 %a1)
  br label %fixmerge376
fixmerge376:
  %t1062 = phi i64 [ %t1060, %fixfast374 ], [ %t1061, %fixslow375 ]
  %t1063 = icmp ne i64 %t1062, 1
  br i1 %t1063, label %then377, label %else378
then377:
  %t1064 = and i64 %self, -8
  %t1065 = inttoptr i64 %t1064 to ptr
  %t1066 = getelementptr i64, ptr %t1065, i64 2
  %t1067 = load i64, ptr %t1066
  %t1068 = or i64 %t1067, %a2
  %t1069 = and i64 %t1068, 7
  %t1070 = icmp eq i64 %t1069, 0
  br i1 %t1070, label %fixfast379, label %fixslow380
fixfast379:
  %t1071 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t1067, i64 %a2)
  %t1072 = extractvalue {i64, i1} %t1071, 0
  %t1073 = extractvalue {i64, i1} %t1071, 1
  br i1 %t1073, label %fixslow380, label %fixmerge381
fixslow380:
  %t1074 = call i64 @rt_add(i64 %t1067, i64 %a2)
  br label %fixmerge381
fixmerge381:
  %t1075 = phi i64 [ %t1072, %fixfast379 ], [ %t1074, %fixslow380 ]
  %t1076 = call i64 @rt_string_ref(i64 %a0, i64 %t1075)
  %t1077 = call i64 @rt_char_to_integer(i64 %t1076)
  %t1078 = and i64 %self, -8
  %t1079 = inttoptr i64 %t1078 to ptr
  %t1080 = getelementptr i64, ptr %t1079, i64 3
  %t1081 = load i64, ptr %t1080
  %t1082 = call i64 @rt_string_ref(i64 %t1081, i64 %a2)
  %t1083 = call i64 @rt_char_to_integer(i64 %t1082)
  %t1084 = or i64 %t1077, %t1083
  %t1085 = and i64 %t1084, 7
  %t1086 = icmp eq i64 %t1085, 0
  br i1 %t1086, label %fixfast382, label %fixslow383
fixfast382:
  %t1087 = icmp eq i64 %t1077, %t1083
  %t1088 = select i1 %t1087, i64 257, i64 1
  br label %fixmerge384
fixslow383:
  %t1089 = call i64 @rt_num_eq(i64 %t1077, i64 %t1083)
  br label %fixmerge384
fixmerge384:
  %t1090 = phi i64 [ %t1088, %fixfast382 ], [ %t1089, %fixslow383 ]
  %t1091 = icmp ne i64 %t1090, 1
  br i1 %t1091, label %then385, label %else386
then385:
  %t1092 = or i64 %a2, 8
  %t1093 = and i64 %t1092, 7
  %t1094 = icmp eq i64 %t1093, 0
  br i1 %t1094, label %fixfast387, label %fixslow388
fixfast387:
  %t1095 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1096 = extractvalue {i64, i1} %t1095, 0
  %t1097 = extractvalue {i64, i1} %t1095, 1
  br i1 %t1097, label %fixslow388, label %fixmerge389
fixslow388:
  %t1098 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge389
fixmerge389:
  %t1099 = phi i64 [ %t1096, %fixfast387 ], [ %t1098, %fixslow388 ]
  %t1100 = musttail call fastcc i64 @"emit.internal:code_686"(i64 %self, i64 3, i64 %a0, i64 %a1, i64 %t1099, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1100
else386:
  ret i64 1
else378:
  %t1101 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t1101)
  %t1102 = call fastcc i64 @"emit.internal:code:rd-refill"(i64 %t1101, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1103 = icmp ne i64 %t1102, 1
  br i1 %t1103, label %then390, label %else391
then390:
  %t1104 = call i64 @rt_string_length(i64 %t1102)
  %t1105 = musttail call fastcc i64 @"emit.internal:code_686"(i64 %self, i64 3, i64 %t1102, i64 %t1104, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1105
else391:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-match-at?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1106 = icmp eq i64 %argc, 4
  br i1 %t1106, label %argok393, label %arityerr392
arityerr392:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.105)
  unreachable
argok393:
  %t1107 = call i64 @rt_string_length(i64 %a3)
  %t1108 = call ptr @rt_alloc_words(i64 5)
  %t1109 = ptrtoint ptr %t1108 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_686" to i64), ptr %t1108
  %t1110 = or i64 %t1109, 4
  %t1111 = getelementptr i64, ptr %t1108, i64 1
  store i64 %t1107, ptr %t1111
  %t1112 = getelementptr i64, ptr %t1108, i64 2
  store i64 %a2, ptr %t1112
  %t1113 = getelementptr i64, ptr %t1108, i64 3
  store i64 %a3, ptr %t1113
  %t1114 = getelementptr i64, ptr %t1108, i64 4
  store i64 %t1110, ptr %t1114
  %t1115 = musttail call fastcc i64 @"emit.internal:code_686"(i64 %t1110, i64 3, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1115
}

define fastcc i64 @"emit.internal:code:rd-directive-end"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1119 = icmp eq i64 %argc, 4
  br i1 %t1119, label %argok395, label %arityerr394
arityerr394:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.107)
  unreachable
argok395:
  %t1120 = call i64 @rt_string_length(i64 %a3)
  %t1121 = or i64 %a2, %t1120
  %t1122 = and i64 %t1121, 7
  %t1123 = icmp eq i64 %t1122, 0
  br i1 %t1123, label %fixfast396, label %fixslow397
fixfast396:
  %t1124 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 %t1120)
  %t1125 = extractvalue {i64, i1} %t1124, 0
  %t1126 = extractvalue {i64, i1} %t1124, 1
  br i1 %t1126, label %fixslow397, label %fixmerge398
fixslow397:
  %t1127 = call i64 @rt_add(i64 %a2, i64 %t1120)
  br label %fixmerge398
fixmerge398:
  %t1128 = phi i64 [ %t1125, %fixfast396 ], [ %t1127, %fixslow397 ]
  %t1129 = load i64, ptr @"emit.internal:rd-match-at?"
  call void @rt_check_callable(i64 %t1129)
  %t1130 = call fastcc i64 @"emit.internal:code:rd-match-at?"(i64 %t1129, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1131 = icmp ne i64 %t1130, 1
  br i1 %t1131, label %then399, label %else400
then399:
  %t1132 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t1132)
  %t1133 = call fastcc i64 @"emit.internal:code:rd-view-past"(i64 %t1132, i64 3, i64 %a0, i64 %a1, i64 %t1128, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1134 = call i64 @rt_not(i64 %t1133)
  %t1135 = icmp ne i64 %t1134, 1
  br i1 %t1135, label %then401, label %else402
then401:
  br label %merge403
else402:
  %t1136 = call i64 @rt_string_ref(i64 %t1133, i64 %t1128)
  %t1137 = load i64, ptr @"emit.internal:rd-delim?"
  call void @rt_check_callable(i64 %t1137)
  %t1138 = call fastcc i64 @"emit.internal:code:rd-delim?"(i64 %t1137, i64 1, i64 %t1136, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge403
merge403:
  %t1139 = phi i64 [ %t1134, %then401 ], [ %t1138, %else402 ]
  %t1140 = icmp ne i64 %t1139, 1
  br i1 %t1140, label %then404, label %else405
then404:
  ret i64 %t1128
else405:
  ret i64 1
else400:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-skip-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1144 = icmp eq i64 %argc, 3
  br i1 %t1144, label %argok407, label %arityerr406
arityerr406:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.109)
  unreachable
argok407:
  %t1145 = or i64 %a2, %a1
  %t1146 = and i64 %t1145, 7
  %t1147 = icmp eq i64 %t1146, 0
  br i1 %t1147, label %fixfast408, label %fixslow409
fixfast408:
  %t1148 = icmp slt i64 %a2, %a1
  %t1149 = select i1 %t1148, i64 257, i64 1
  br label %fixmerge410
fixslow409:
  %t1150 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge410
fixmerge410:
  %t1151 = phi i64 [ %t1149, %fixfast408 ], [ %t1150, %fixslow409 ]
  %t1152 = icmp ne i64 %t1151, 1
  br i1 %t1152, label %then411, label %else412
then411:
  %t1153 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1154 = call i64 @rt_char_to_integer(i64 %t1153)
  %t1155 = or i64 %t1154, 80
  %t1156 = and i64 %t1155, 7
  %t1157 = icmp eq i64 %t1156, 0
  br i1 %t1157, label %fixfast413, label %fixslow414
fixfast413:
  %t1158 = icmp eq i64 %t1154, 80
  %t1159 = select i1 %t1158, i64 257, i64 1
  br label %fixmerge415
fixslow414:
  %t1160 = call i64 @rt_num_eq(i64 %t1154, i64 80)
  br label %fixmerge415
fixmerge415:
  %t1161 = phi i64 [ %t1159, %fixfast413 ], [ %t1160, %fixslow414 ]
  %t1162 = icmp ne i64 %t1161, 1
  br i1 %t1162, label %then416, label %else417
then416:
  %t1163 = or i64 %a2, 8
  %t1164 = and i64 %t1163, 7
  %t1165 = icmp eq i64 %t1164, 0
  br i1 %t1165, label %fixfast418, label %fixslow419
fixfast418:
  %t1166 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1167 = extractvalue {i64, i1} %t1166, 0
  %t1168 = extractvalue {i64, i1} %t1166, 1
  br i1 %t1168, label %fixslow419, label %fixmerge420
fixslow419:
  %t1169 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge420
fixmerge420:
  %t1170 = phi i64 [ %t1167, %fixfast418 ], [ %t1169, %fixslow419 ]
  ret i64 %t1170
else417:
  %t1171 = or i64 %a2, 8
  %t1172 = and i64 %t1171, 7
  %t1173 = icmp eq i64 %t1172, 0
  br i1 %t1173, label %fixfast421, label %fixslow422
fixfast421:
  %t1174 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1175 = extractvalue {i64, i1} %t1174, 0
  %t1176 = extractvalue {i64, i1} %t1174, 1
  br i1 %t1176, label %fixslow422, label %fixmerge423
fixslow422:
  %t1177 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge423
fixmerge423:
  %t1178 = phi i64 [ %t1175, %fixfast421 ], [ %t1177, %fixslow422 ]
  %t1179 = load i64, ptr @"emit.internal:rd-skip-line"
  call void @rt_check_callable(i64 %t1179)
  %t1180 = musttail call fastcc i64 @"emit.internal:code:rd-skip-line"(i64 %t1179, i64 3, i64 %a0, i64 %a1, i64 %t1178, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1180
else412:
  %t1181 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t1181)
  %t1182 = call fastcc i64 @"emit.internal:code:rd-refill"(i64 %t1181, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1183 = icmp ne i64 %t1182, 1
  br i1 %t1183, label %then424, label %else425
then424:
  %t1184 = call i64 @rt_string_length(i64 %t1182)
  %t1185 = load i64, ptr @"emit.internal:rd-skip-line"
  call void @rt_check_callable(i64 %t1185)
  %t1186 = musttail call fastcc i64 @"emit.internal:code:rd-skip-line"(i64 %t1185, i64 3, i64 %t1182, i64 %t1184, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1186
else425:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-block-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1190 = icmp eq i64 %argc, 3
  br i1 %t1190, label %argok427, label %arityerr426
arityerr426:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.111)
  unreachable
argok427:
  %t1191 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1192 = call i64 @rt_char_to_integer(i64 %t1191)
  %t1193 = or i64 %t1192, 280
  %t1194 = and i64 %t1193, 7
  %t1195 = icmp eq i64 %t1194, 0
  br i1 %t1195, label %fixfast428, label %fixslow429
fixfast428:
  %t1196 = icmp eq i64 %t1192, 280
  %t1197 = select i1 %t1196, i64 257, i64 1
  br label %fixmerge430
fixslow429:
  %t1198 = call i64 @rt_num_eq(i64 %t1192, i64 280)
  br label %fixmerge430
fixmerge430:
  %t1199 = phi i64 [ %t1197, %fixfast428 ], [ %t1198, %fixslow429 ]
  %t1200 = icmp ne i64 %t1199, 1
  br i1 %t1200, label %then431, label %else432
then431:
  %t1201 = or i64 %a2, 8
  %t1202 = and i64 %t1201, 7
  %t1203 = icmp eq i64 %t1202, 0
  br i1 %t1203, label %fixfast433, label %fixslow434
fixfast433:
  %t1204 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1205 = extractvalue {i64, i1} %t1204, 0
  %t1206 = extractvalue {i64, i1} %t1204, 1
  br i1 %t1206, label %fixslow434, label %fixmerge435
fixslow434:
  %t1207 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge435
fixmerge435:
  %t1208 = phi i64 [ %t1205, %fixfast433 ], [ %t1207, %fixslow434 ]
  %t1209 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t1209)
  %t1210 = call fastcc i64 @"emit.internal:code:rd-view-past"(i64 %t1209, i64 3, i64 %a0, i64 %a1, i64 %t1208, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1211 = icmp ne i64 %t1210, 1
  br i1 %t1211, label %then436, label %else437
then436:
  %t1212 = or i64 %a2, 8
  %t1213 = and i64 %t1212, 7
  %t1214 = icmp eq i64 %t1213, 0
  br i1 %t1214, label %fixfast438, label %fixslow439
fixfast438:
  %t1215 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1216 = extractvalue {i64, i1} %t1215, 0
  %t1217 = extractvalue {i64, i1} %t1215, 1
  br i1 %t1217, label %fixslow439, label %fixmerge440
fixslow439:
  %t1218 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge440
fixmerge440:
  %t1219 = phi i64 [ %t1216, %fixfast438 ], [ %t1218, %fixslow439 ]
  %t1220 = call i64 @rt_string_ref(i64 %t1210, i64 %t1219)
  %t1221 = call i64 @rt_char_to_integer(i64 %t1220)
  %t1222 = or i64 %t1221, 992
  %t1223 = and i64 %t1222, 7
  %t1224 = icmp eq i64 %t1223, 0
  br i1 %t1224, label %fixfast441, label %fixslow442
fixfast441:
  %t1225 = icmp eq i64 %t1221, 992
  %t1226 = select i1 %t1225, i64 257, i64 1
  br label %fixmerge443
fixslow442:
  %t1227 = call i64 @rt_num_eq(i64 %t1221, i64 992)
  br label %fixmerge443
fixmerge443:
  %t1228 = phi i64 [ %t1226, %fixfast441 ], [ %t1227, %fixslow442 ]
  ret i64 %t1228
else437:
  ret i64 1
else432:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-skip-block"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1232 = icmp eq i64 %argc, 5
  br i1 %t1232, label %argok445, label %arityerr444
arityerr444:
  call void @rt_arity_error(i64 5, i64 %argc, ptr @.proc.113)
  unreachable
argok445:
  %t1233 = or i64 %a2, 8
  %t1234 = and i64 %t1233, 7
  %t1235 = icmp eq i64 %t1234, 0
  br i1 %t1235, label %fixfast446, label %fixslow447
fixfast446:
  %t1236 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1237 = extractvalue {i64, i1} %t1236, 0
  %t1238 = extractvalue {i64, i1} %t1236, 1
  br i1 %t1238, label %fixslow447, label %fixmerge448
fixslow447:
  %t1239 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge448
fixmerge448:
  %t1240 = phi i64 [ %t1237, %fixfast446 ], [ %t1239, %fixslow447 ]
  %t1241 = or i64 %t1240, %a1
  %t1242 = and i64 %t1241, 7
  %t1243 = icmp eq i64 %t1242, 0
  br i1 %t1243, label %fixfast449, label %fixslow450
fixfast449:
  %t1244 = icmp slt i64 %t1240, %a1
  %t1245 = select i1 %t1244, i64 257, i64 1
  br label %fixmerge451
fixslow450:
  %t1246 = call i64 @rt_lt(i64 %t1240, i64 %a1)
  br label %fixmerge451
fixmerge451:
  %t1247 = phi i64 [ %t1245, %fixfast449 ], [ %t1246, %fixslow450 ]
  %t1248 = icmp ne i64 %t1247, 1
  br i1 %t1248, label %then452, label %else453
then452:
  %t1249 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1250 = call i64 @rt_char_to_integer(i64 %t1249)
  %t1251 = or i64 %a2, 8
  %t1252 = and i64 %t1251, 7
  %t1253 = icmp eq i64 %t1252, 0
  br i1 %t1253, label %fixfast454, label %fixslow455
fixfast454:
  %t1254 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1255 = extractvalue {i64, i1} %t1254, 0
  %t1256 = extractvalue {i64, i1} %t1254, 1
  br i1 %t1256, label %fixslow455, label %fixmerge456
fixslow455:
  %t1257 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge456
fixmerge456:
  %t1258 = phi i64 [ %t1255, %fixfast454 ], [ %t1257, %fixslow455 ]
  %t1259 = call i64 @rt_string_ref(i64 %a0, i64 %t1258)
  %t1260 = call i64 @rt_char_to_integer(i64 %t1259)
  %t1261 = or i64 %t1250, 992
  %t1262 = and i64 %t1261, 7
  %t1263 = icmp eq i64 %t1262, 0
  br i1 %t1263, label %fixfast457, label %fixslow458
fixfast457:
  %t1264 = icmp eq i64 %t1250, 992
  %t1265 = select i1 %t1264, i64 257, i64 1
  br label %fixmerge459
fixslow458:
  %t1266 = call i64 @rt_num_eq(i64 %t1250, i64 992)
  br label %fixmerge459
fixmerge459:
  %t1267 = phi i64 [ %t1265, %fixfast457 ], [ %t1266, %fixslow458 ]
  %t1268 = icmp ne i64 %t1267, 1
  br i1 %t1268, label %then460, label %else461
then460:
  %t1269 = or i64 %t1260, 280
  %t1270 = and i64 %t1269, 7
  %t1271 = icmp eq i64 %t1270, 0
  br i1 %t1271, label %fixfast463, label %fixslow464
fixfast463:
  %t1272 = icmp eq i64 %t1260, 280
  %t1273 = select i1 %t1272, i64 257, i64 1
  br label %fixmerge465
fixslow464:
  %t1274 = call i64 @rt_num_eq(i64 %t1260, i64 280)
  br label %fixmerge465
fixmerge465:
  %t1275 = phi i64 [ %t1273, %fixfast463 ], [ %t1274, %fixslow464 ]
  br label %merge462
else461:
  br label %merge462
merge462:
  %t1276 = phi i64 [ %t1275, %fixmerge465 ], [ 1, %else461 ]
  %t1277 = icmp ne i64 %t1276, 1
  br i1 %t1277, label %then466, label %else467
then466:
  %t1278 = or i64 %a3, 8
  %t1279 = and i64 %t1278, 7
  %t1280 = icmp eq i64 %t1279, 0
  br i1 %t1280, label %fixfast468, label %fixslow469
fixfast468:
  %t1281 = icmp eq i64 %a3, 8
  %t1282 = select i1 %t1281, i64 257, i64 1
  br label %fixmerge470
fixslow469:
  %t1283 = call i64 @rt_num_eq(i64 %a3, i64 8)
  br label %fixmerge470
fixmerge470:
  %t1284 = phi i64 [ %t1282, %fixfast468 ], [ %t1283, %fixslow469 ]
  %t1285 = icmp ne i64 %t1284, 1
  br i1 %t1285, label %then471, label %else472
then471:
  %t1286 = or i64 %a2, 16
  %t1287 = and i64 %t1286, 7
  %t1288 = icmp eq i64 %t1287, 0
  br i1 %t1288, label %fixfast473, label %fixslow474
fixfast473:
  %t1289 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t1290 = extractvalue {i64, i1} %t1289, 0
  %t1291 = extractvalue {i64, i1} %t1289, 1
  br i1 %t1291, label %fixslow474, label %fixmerge475
fixslow474:
  %t1292 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge475
fixmerge475:
  %t1293 = phi i64 [ %t1290, %fixfast473 ], [ %t1292, %fixslow474 ]
  ret i64 %t1293
else472:
  %t1294 = or i64 %a2, 16
  %t1295 = and i64 %t1294, 7
  %t1296 = icmp eq i64 %t1295, 0
  br i1 %t1296, label %fixfast476, label %fixslow477
fixfast476:
  %t1297 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t1298 = extractvalue {i64, i1} %t1297, 0
  %t1299 = extractvalue {i64, i1} %t1297, 1
  br i1 %t1299, label %fixslow477, label %fixmerge478
fixslow477:
  %t1300 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge478
fixmerge478:
  %t1301 = phi i64 [ %t1298, %fixfast476 ], [ %t1300, %fixslow477 ]
  %t1302 = or i64 %a3, 8
  %t1303 = and i64 %t1302, 7
  %t1304 = icmp eq i64 %t1303, 0
  br i1 %t1304, label %fixfast479, label %fixslow480
fixfast479:
  %t1305 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a3, i64 8)
  %t1306 = extractvalue {i64, i1} %t1305, 0
  %t1307 = extractvalue {i64, i1} %t1305, 1
  br i1 %t1307, label %fixslow480, label %fixmerge481
fixslow480:
  %t1308 = call i64 @rt_sub(i64 %a3, i64 8)
  br label %fixmerge481
fixmerge481:
  %t1309 = phi i64 [ %t1306, %fixfast479 ], [ %t1308, %fixslow480 ]
  %t1310 = load i64, ptr @"emit.internal:rd-skip-block"
  call void @rt_check_callable(i64 %t1310)
  %t1311 = musttail call fastcc i64 @"emit.internal:code:rd-skip-block"(i64 %t1310, i64 5, i64 %a0, i64 %a1, i64 %t1301, i64 %t1309, i64 %a4, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1311
else467:
  %t1312 = or i64 %t1250, 280
  %t1313 = and i64 %t1312, 7
  %t1314 = icmp eq i64 %t1313, 0
  br i1 %t1314, label %fixfast482, label %fixslow483
fixfast482:
  %t1315 = icmp eq i64 %t1250, 280
  %t1316 = select i1 %t1315, i64 257, i64 1
  br label %fixmerge484
fixslow483:
  %t1317 = call i64 @rt_num_eq(i64 %t1250, i64 280)
  br label %fixmerge484
fixmerge484:
  %t1318 = phi i64 [ %t1316, %fixfast482 ], [ %t1317, %fixslow483 ]
  %t1319 = icmp ne i64 %t1318, 1
  br i1 %t1319, label %then485, label %else486
then485:
  %t1320 = or i64 %t1260, 992
  %t1321 = and i64 %t1320, 7
  %t1322 = icmp eq i64 %t1321, 0
  br i1 %t1322, label %fixfast488, label %fixslow489
fixfast488:
  %t1323 = icmp eq i64 %t1260, 992
  %t1324 = select i1 %t1323, i64 257, i64 1
  br label %fixmerge490
fixslow489:
  %t1325 = call i64 @rt_num_eq(i64 %t1260, i64 992)
  br label %fixmerge490
fixmerge490:
  %t1326 = phi i64 [ %t1324, %fixfast488 ], [ %t1325, %fixslow489 ]
  br label %merge487
else486:
  br label %merge487
merge487:
  %t1327 = phi i64 [ %t1326, %fixmerge490 ], [ 1, %else486 ]
  %t1328 = icmp ne i64 %t1327, 1
  br i1 %t1328, label %then491, label %else492
then491:
  %t1329 = or i64 %a2, 16
  %t1330 = and i64 %t1329, 7
  %t1331 = icmp eq i64 %t1330, 0
  br i1 %t1331, label %fixfast493, label %fixslow494
fixfast493:
  %t1332 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t1333 = extractvalue {i64, i1} %t1332, 0
  %t1334 = extractvalue {i64, i1} %t1332, 1
  br i1 %t1334, label %fixslow494, label %fixmerge495
fixslow494:
  %t1335 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge495
fixmerge495:
  %t1336 = phi i64 [ %t1333, %fixfast493 ], [ %t1335, %fixslow494 ]
  %t1337 = or i64 %a3, 8
  %t1338 = and i64 %t1337, 7
  %t1339 = icmp eq i64 %t1338, 0
  br i1 %t1339, label %fixfast496, label %fixslow497
fixfast496:
  %t1340 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a3, i64 8)
  %t1341 = extractvalue {i64, i1} %t1340, 0
  %t1342 = extractvalue {i64, i1} %t1340, 1
  br i1 %t1342, label %fixslow497, label %fixmerge498
fixslow497:
  %t1343 = call i64 @rt_add(i64 %a3, i64 8)
  br label %fixmerge498
fixmerge498:
  %t1344 = phi i64 [ %t1341, %fixfast496 ], [ %t1343, %fixslow497 ]
  %t1345 = load i64, ptr @"emit.internal:rd-skip-block"
  call void @rt_check_callable(i64 %t1345)
  %t1346 = musttail call fastcc i64 @"emit.internal:code:rd-skip-block"(i64 %t1345, i64 5, i64 %a0, i64 %a1, i64 %t1336, i64 %t1344, i64 %a4, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1346
else492:
  %t1347 = or i64 %a2, 8
  %t1348 = and i64 %t1347, 7
  %t1349 = icmp eq i64 %t1348, 0
  br i1 %t1349, label %fixfast499, label %fixslow500
fixfast499:
  %t1350 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1351 = extractvalue {i64, i1} %t1350, 0
  %t1352 = extractvalue {i64, i1} %t1350, 1
  br i1 %t1352, label %fixslow500, label %fixmerge501
fixslow500:
  %t1353 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge501
fixmerge501:
  %t1354 = phi i64 [ %t1351, %fixfast499 ], [ %t1353, %fixslow500 ]
  %t1355 = load i64, ptr @"emit.internal:rd-skip-block"
  call void @rt_check_callable(i64 %t1355)
  %t1356 = musttail call fastcc i64 @"emit.internal:code:rd-skip-block"(i64 %t1355, i64 5, i64 %a0, i64 %a1, i64 %t1354, i64 %a3, i64 %a4, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1356
else453:
  %t1357 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t1357)
  %t1358 = call fastcc i64 @"emit.internal:code:rd-refill"(i64 %t1357, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1359 = icmp ne i64 %t1358, 1
  br i1 %t1359, label %then502, label %else503
then502:
  %t1360 = call i64 @rt_string_length(i64 %t1358)
  %t1361 = load i64, ptr @"emit.internal:rd-skip-block"
  call void @rt_check_callable(i64 %t1361)
  %t1362 = musttail call fastcc i64 @"emit.internal:code:rd-skip-block"(i64 %t1361, i64 5, i64 %t1358, i64 %t1360, i64 %a2, i64 %a3, i64 %a4, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1362
else503:
  %t1363 = load i64, ptr @"emit.internal:rd-fail-code"
  call void @rt_check_callable(i64 %t1363)
  %t1364 = musttail call fastcc i64 @"emit.internal:code:rd-fail-code"(i64 %t1363, i64 1, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1364
}

define fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1368 = icmp eq i64 %argc, 4
  br i1 %t1368, label %argok505, label %arityerr504
arityerr504:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.115)
  unreachable
argok505:
  %t1369 = or i64 0, %a2
  %t1370 = and i64 %t1369, 7
  %t1371 = icmp eq i64 %t1370, 0
  br i1 %t1371, label %fixfast506, label %fixslow507
fixfast506:
  %t1372 = icmp slt i64 0, %a2
  %t1373 = select i1 %t1372, i64 257, i64 1
  br label %fixmerge508
fixslow507:
  %t1374 = call i64 @rt_lt(i64 0, i64 %a2)
  br label %fixmerge508
fixmerge508:
  %t1375 = phi i64 [ %t1373, %fixfast506 ], [ %t1374, %fixslow507 ]
  %t1376 = icmp ne i64 %t1375, 1
  br i1 %t1376, label %then509, label %else510
then509:
  br label %merge511
else510:
  %t1377 = or i64 0, %a2
  %t1378 = and i64 %t1377, 7
  %t1379 = icmp eq i64 %t1378, 0
  br i1 %t1379, label %fixfast512, label %fixslow513
fixfast512:
  %t1380 = icmp eq i64 0, %a2
  %t1381 = select i1 %t1380, i64 257, i64 1
  br label %fixmerge514
fixslow513:
  %t1382 = call i64 @rt_num_eq(i64 0, i64 %a2)
  br label %fixmerge514
fixmerge514:
  %t1383 = phi i64 [ %t1381, %fixfast512 ], [ %t1382, %fixslow513 ]
  br label %merge511
merge511:
  %t1384 = phi i64 [ 257, %then509 ], [ %t1383, %fixmerge514 ]
  %t1385 = icmp ne i64 %t1384, 1
  br i1 %t1385, label %then515, label %else516
then515:
  %t1386 = or i64 %a2, %a1
  %t1387 = and i64 %t1386, 7
  %t1388 = icmp eq i64 %t1387, 0
  br i1 %t1388, label %fixfast518, label %fixslow519
fixfast518:
  %t1389 = icmp slt i64 %a2, %a1
  %t1390 = select i1 %t1389, i64 257, i64 1
  br label %fixmerge520
fixslow519:
  %t1391 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge520
fixmerge520:
  %t1392 = phi i64 [ %t1390, %fixfast518 ], [ %t1391, %fixslow519 ]
  br label %merge517
else516:
  br label %merge517
merge517:
  %t1393 = phi i64 [ %t1392, %fixmerge520 ], [ 1, %else516 ]
  %t1394 = icmp ne i64 %t1393, 1
  br i1 %t1394, label %then521, label %else522
then521:
  %t1395 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1396 = load i64, ptr @"emit.internal:rd-ws?"
  call void @rt_check_callable(i64 %t1396)
  %t1397 = call fastcc i64 @"emit.internal:code:rd-ws?"(i64 %t1396, i64 1, i64 %t1395, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1398 = icmp ne i64 %t1397, 1
  br i1 %t1398, label %then523, label %else524
then523:
  %t1399 = or i64 %a2, 8
  %t1400 = and i64 %t1399, 7
  %t1401 = icmp eq i64 %t1400, 0
  br i1 %t1401, label %fixfast525, label %fixslow526
fixfast525:
  %t1402 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1403 = extractvalue {i64, i1} %t1402, 0
  %t1404 = extractvalue {i64, i1} %t1402, 1
  br i1 %t1404, label %fixslow526, label %fixmerge527
fixslow526:
  %t1405 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge527
fixmerge527:
  %t1406 = phi i64 [ %t1403, %fixfast525 ], [ %t1405, %fixslow526 ]
  %t1407 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1407)
  %t1408 = musttail call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t1407, i64 4, i64 %a0, i64 %a1, i64 %t1406, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1408
else524:
  %t1409 = call i64 @rt_char_to_integer(i64 %t1395)
  %t1410 = or i64 %t1409, 472
  %t1411 = and i64 %t1410, 7
  %t1412 = icmp eq i64 %t1411, 0
  br i1 %t1412, label %fixfast528, label %fixslow529
fixfast528:
  %t1413 = icmp eq i64 %t1409, 472
  %t1414 = select i1 %t1413, i64 257, i64 1
  br label %fixmerge530
fixslow529:
  %t1415 = call i64 @rt_num_eq(i64 %t1409, i64 472)
  br label %fixmerge530
fixmerge530:
  %t1416 = phi i64 [ %t1414, %fixfast528 ], [ %t1415, %fixslow529 ]
  %t1417 = icmp ne i64 %t1416, 1
  br i1 %t1417, label %then531, label %else532
then531:
  %t1418 = or i64 %a2, 8
  %t1419 = and i64 %t1418, 7
  %t1420 = icmp eq i64 %t1419, 0
  br i1 %t1420, label %fixfast533, label %fixslow534
fixfast533:
  %t1421 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1422 = extractvalue {i64, i1} %t1421, 0
  %t1423 = extractvalue {i64, i1} %t1421, 1
  br i1 %t1423, label %fixslow534, label %fixmerge535
fixslow534:
  %t1424 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge535
fixmerge535:
  %t1425 = phi i64 [ %t1422, %fixfast533 ], [ %t1424, %fixslow534 ]
  %t1426 = load i64, ptr @"emit.internal:rd-skip-line"
  call void @rt_check_callable(i64 %t1426)
  %t1427 = call fastcc i64 @"emit.internal:code:rd-skip-line"(i64 %t1426, i64 3, i64 %a0, i64 %a1, i64 %t1425, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1428 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1428)
  %t1429 = musttail call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t1428, i64 4, i64 %a0, i64 %a1, i64 %t1427, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1429
else532:
  %t1430 = load i64, ptr @"emit.internal:rd-block-open?"
  call void @rt_check_callable(i64 %t1430)
  %t1431 = call fastcc i64 @"emit.internal:code:rd-block-open?"(i64 %t1430, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1432 = icmp ne i64 %t1431, 1
  br i1 %t1432, label %then536, label %else537
then536:
  %t1433 = or i64 %a2, 16
  %t1434 = and i64 %t1433, 7
  %t1435 = icmp eq i64 %t1434, 0
  br i1 %t1435, label %fixfast538, label %fixslow539
fixfast538:
  %t1436 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t1437 = extractvalue {i64, i1} %t1436, 0
  %t1438 = extractvalue {i64, i1} %t1436, 1
  br i1 %t1438, label %fixslow539, label %fixmerge540
fixslow539:
  %t1439 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge540
fixmerge540:
  %t1440 = phi i64 [ %t1437, %fixfast538 ], [ %t1439, %fixslow539 ]
  %t1441 = load i64, ptr @"emit.internal:rd-skip-block"
  call void @rt_check_callable(i64 %t1441)
  %t1442 = call fastcc i64 @"emit.internal:code:rd-skip-block"(i64 %t1441, i64 5, i64 %a0, i64 %a1, i64 %t1440, i64 8, i64 %a2, i64 0, i64 0, i64 0, ptr null)
  %t1443 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t1443)
  %t1444 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t1443, i64 1, i64 %t1442, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1445 = icmp ne i64 %t1444, 1
  br i1 %t1445, label %then541, label %else542
then541:
  ret i64 %t1442
else542:
  %t1446 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1446)
  %t1447 = musttail call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t1446, i64 4, i64 %a0, i64 %a1, i64 %t1442, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1447
else537:
  %t1448 = ptrtoint ptr @.str.obj.117 to i64
  %t1449 = or i64 %t1448, 7
  %t1450 = load i64, ptr @"emit.internal:rd-directive-end"
  call void @rt_check_callable(i64 %t1450)
  %t1451 = call fastcc i64 @"emit.internal:code:rd-directive-end"(i64 %t1450, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %t1449, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1452 = icmp ne i64 %t1451, 1
  br i1 %t1452, label %then543, label %else544
then543:
  %t1453 = load i64, ptr @"emit.internal:rd-set-fold!"
  call void @rt_check_callable(i64 %t1453)
  %t1454 = call fastcc i64 @"emit.internal:code:rd-set-fold!"(i64 %t1453, i64 2, i64 %a3, i64 257, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1455 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1455)
  %t1456 = musttail call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t1455, i64 4, i64 %a0, i64 %a1, i64 %t1451, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1456
else544:
  %t1457 = ptrtoint ptr @.str.obj.119 to i64
  %t1458 = or i64 %t1457, 7
  %t1459 = load i64, ptr @"emit.internal:rd-directive-end"
  call void @rt_check_callable(i64 %t1459)
  %t1460 = call fastcc i64 @"emit.internal:code:rd-directive-end"(i64 %t1459, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %t1458, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1461 = icmp ne i64 %t1460, 1
  br i1 %t1461, label %then545, label %else546
then545:
  %t1462 = load i64, ptr @"emit.internal:rd-set-fold!"
  call void @rt_check_callable(i64 %t1462)
  %t1463 = call fastcc i64 @"emit.internal:code:rd-set-fold!"(i64 %t1462, i64 2, i64 %a3, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1464 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1464)
  %t1465 = musttail call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t1464, i64 4, i64 %a0, i64 %a1, i64 %t1460, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1465
else546:
  ret i64 %a2
else522:
  %t1466 = or i64 %a2, 0
  %t1467 = and i64 %t1466, 7
  %t1468 = icmp eq i64 %t1467, 0
  br i1 %t1468, label %fixfast547, label %fixslow548
fixfast547:
  %t1469 = icmp slt i64 %a2, 0
  %t1470 = select i1 %t1469, i64 257, i64 1
  br label %fixmerge549
fixslow548:
  %t1471 = call i64 @rt_lt(i64 %a2, i64 0)
  br label %fixmerge549
fixmerge549:
  %t1472 = phi i64 [ %t1470, %fixfast547 ], [ %t1471, %fixslow548 ]
  %t1473 = icmp ne i64 %t1472, 1
  br i1 %t1473, label %then550, label %else551
then550:
  ret i64 %a2
else551:
  %t1474 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t1474)
  %t1475 = call fastcc i64 @"emit.internal:code:rd-refill"(i64 %t1474, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1476 = icmp ne i64 %t1475, 1
  br i1 %t1476, label %then552, label %else553
then552:
  %t1477 = call i64 @rt_string_length(i64 %t1475)
  %t1478 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1478)
  %t1479 = musttail call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t1478, i64 4, i64 %t1475, i64 %t1477, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1479
else553:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-token-end"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1483 = icmp eq i64 %argc, 3
  br i1 %t1483, label %argok555, label %arityerr554
arityerr554:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.121)
  unreachable
argok555:
  %t1484 = or i64 %a2, %a1
  %t1485 = and i64 %t1484, 7
  %t1486 = icmp eq i64 %t1485, 0
  br i1 %t1486, label %fixfast556, label %fixslow557
fixfast556:
  %t1487 = icmp slt i64 %a2, %a1
  %t1488 = select i1 %t1487, i64 257, i64 1
  br label %fixmerge558
fixslow557:
  %t1489 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge558
fixmerge558:
  %t1490 = phi i64 [ %t1488, %fixfast556 ], [ %t1489, %fixslow557 ]
  %t1491 = icmp ne i64 %t1490, 1
  br i1 %t1491, label %then559, label %else560
then559:
  %t1492 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1493 = load i64, ptr @"emit.internal:rd-delim?"
  call void @rt_check_callable(i64 %t1493)
  %t1494 = call fastcc i64 @"emit.internal:code:rd-delim?"(i64 %t1493, i64 1, i64 %t1492, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1495 = icmp ne i64 %t1494, 1
  br i1 %t1495, label %then561, label %else562
then561:
  ret i64 %a2
else562:
  %t1496 = or i64 %a2, 8
  %t1497 = and i64 %t1496, 7
  %t1498 = icmp eq i64 %t1497, 0
  br i1 %t1498, label %fixfast563, label %fixslow564
fixfast563:
  %t1499 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1500 = extractvalue {i64, i1} %t1499, 0
  %t1501 = extractvalue {i64, i1} %t1499, 1
  br i1 %t1501, label %fixslow564, label %fixmerge565
fixslow564:
  %t1502 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge565
fixmerge565:
  %t1503 = phi i64 [ %t1500, %fixfast563 ], [ %t1502, %fixslow564 ]
  %t1504 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t1504)
  %t1505 = musttail call fastcc i64 @"emit.internal:code:rd-token-end"(i64 %t1504, i64 3, i64 %a0, i64 %a1, i64 %t1503, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1505
else560:
  %t1506 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t1506)
  %t1507 = call fastcc i64 @"emit.internal:code:rd-refill"(i64 %t1506, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1508 = icmp ne i64 %t1507, 1
  br i1 %t1508, label %then566, label %else567
then566:
  %t1509 = call i64 @rt_string_length(i64 %t1507)
  %t1510 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t1510)
  %t1511 = musttail call fastcc i64 @"emit.internal:code:rd-token-end"(i64 %t1510, i64 3, i64 %t1507, i64 %t1509, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1511
else567:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-all-digits?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1515 = icmp eq i64 %argc, 3
  br i1 %t1515, label %argok569, label %arityerr568
arityerr568:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.123)
  unreachable
argok569:
  %t1516 = or i64 %a1, %a2
  %t1517 = and i64 %t1516, 7
  %t1518 = icmp eq i64 %t1517, 0
  br i1 %t1518, label %fixfast570, label %fixslow571
fixfast570:
  %t1519 = icmp slt i64 %a1, %a2
  %t1520 = select i1 %t1519, i64 257, i64 1
  br label %fixmerge572
fixslow571:
  %t1521 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge572
fixmerge572:
  %t1522 = phi i64 [ %t1520, %fixfast570 ], [ %t1521, %fixslow571 ]
  %t1523 = icmp ne i64 %t1522, 1
  br i1 %t1523, label %then573, label %else574
then573:
  %t1524 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t1525 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t1525)
  %t1526 = call fastcc i64 @"emit.internal:code:rd-digit?"(i64 %t1525, i64 1, i64 %t1524, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1527 = icmp ne i64 %t1526, 1
  br i1 %t1527, label %then575, label %else576
then575:
  %t1528 = or i64 %a1, 8
  %t1529 = and i64 %t1528, 7
  %t1530 = icmp eq i64 %t1529, 0
  br i1 %t1530, label %fixfast577, label %fixslow578
fixfast577:
  %t1531 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t1532 = extractvalue {i64, i1} %t1531, 0
  %t1533 = extractvalue {i64, i1} %t1531, 1
  br i1 %t1533, label %fixslow578, label %fixmerge579
fixslow578:
  %t1534 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge579
fixmerge579:
  %t1535 = phi i64 [ %t1532, %fixfast577 ], [ %t1534, %fixslow578 ]
  %t1536 = load i64, ptr @"emit.internal:rd-all-digits?"
  call void @rt_check_callable(i64 %t1536)
  %t1537 = musttail call fastcc i64 @"emit.internal:code:rd-all-digits?"(i64 %t1536, i64 3, i64 %a0, i64 %t1535, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1537
else576:
  ret i64 1
else574:
  ret i64 257
}

define fastcc i64 @"emit.internal:code:rd-numeric?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1541 = icmp eq i64 %argc, 1
  br i1 %t1541, label %argok581, label %arityerr580
arityerr580:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.125)
  unreachable
argok581:
  %t1542 = call i64 @rt_string_length(i64 %a0)
  %t1543 = or i64 0, %t1542
  %t1544 = and i64 %t1543, 7
  %t1545 = icmp eq i64 %t1544, 0
  br i1 %t1545, label %fixfast582, label %fixslow583
fixfast582:
  %t1546 = icmp slt i64 0, %t1542
  %t1547 = select i1 %t1546, i64 257, i64 1
  br label %fixmerge584
fixslow583:
  %t1548 = call i64 @rt_lt(i64 0, i64 %t1542)
  br label %fixmerge584
fixmerge584:
  %t1549 = phi i64 [ %t1547, %fixfast582 ], [ %t1548, %fixslow583 ]
  %t1550 = icmp ne i64 %t1549, 1
  br i1 %t1550, label %then585, label %else586
then585:
  %t1551 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t1552 = call i64 @rt_char_to_integer(i64 %t1551)
  %t1553 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t1554 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t1554)
  %t1555 = call fastcc i64 @"emit.internal:code:rd-digit?"(i64 %t1554, i64 1, i64 %t1553, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1556 = icmp ne i64 %t1555, 1
  br i1 %t1556, label %then587, label %else588
then587:
  %t1557 = load i64, ptr @"emit.internal:rd-all-digits?"
  call void @rt_check_callable(i64 %t1557)
  %t1558 = musttail call fastcc i64 @"emit.internal:code:rd-all-digits?"(i64 %t1557, i64 3, i64 %a0, i64 0, i64 %t1542, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1558
else588:
  %t1559 = or i64 %t1552, 360
  %t1560 = and i64 %t1559, 7
  %t1561 = icmp eq i64 %t1560, 0
  br i1 %t1561, label %fixfast589, label %fixslow590
fixfast589:
  %t1562 = icmp eq i64 %t1552, 360
  %t1563 = select i1 %t1562, i64 257, i64 1
  br label %fixmerge591
fixslow590:
  %t1564 = call i64 @rt_num_eq(i64 %t1552, i64 360)
  br label %fixmerge591
fixmerge591:
  %t1565 = phi i64 [ %t1563, %fixfast589 ], [ %t1564, %fixslow590 ]
  %t1566 = icmp ne i64 %t1565, 1
  br i1 %t1566, label %then592, label %else593
then592:
  br label %merge594
else593:
  %t1567 = or i64 %t1552, 344
  %t1568 = and i64 %t1567, 7
  %t1569 = icmp eq i64 %t1568, 0
  br i1 %t1569, label %fixfast595, label %fixslow596
fixfast595:
  %t1570 = icmp eq i64 %t1552, 344
  %t1571 = select i1 %t1570, i64 257, i64 1
  br label %fixmerge597
fixslow596:
  %t1572 = call i64 @rt_num_eq(i64 %t1552, i64 344)
  br label %fixmerge597
fixmerge597:
  %t1573 = phi i64 [ %t1571, %fixfast595 ], [ %t1572, %fixslow596 ]
  br label %merge594
merge594:
  %t1574 = phi i64 [ %t1565, %then592 ], [ %t1573, %fixmerge597 ]
  %t1575 = icmp ne i64 %t1574, 1
  br i1 %t1575, label %then598, label %else599
then598:
  %t1576 = or i64 8, %t1542
  %t1577 = and i64 %t1576, 7
  %t1578 = icmp eq i64 %t1577, 0
  br i1 %t1578, label %fixfast600, label %fixslow601
fixfast600:
  %t1579 = icmp slt i64 8, %t1542
  %t1580 = select i1 %t1579, i64 257, i64 1
  br label %fixmerge602
fixslow601:
  %t1581 = call i64 @rt_lt(i64 8, i64 %t1542)
  br label %fixmerge602
fixmerge602:
  %t1582 = phi i64 [ %t1580, %fixfast600 ], [ %t1581, %fixslow601 ]
  %t1583 = icmp ne i64 %t1582, 1
  br i1 %t1583, label %then603, label %else604
then603:
  %t1584 = load i64, ptr @"emit.internal:rd-all-digits?"
  call void @rt_check_callable(i64 %t1584)
  %t1585 = musttail call fastcc i64 @"emit.internal:code:rd-all-digits?"(i64 %t1584, i64 3, i64 %a0, i64 8, i64 %t1542, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1585
else604:
  ret i64 1
else599:
  ret i64 1
else586:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-digits"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1589 = icmp eq i64 %argc, 4
  br i1 %t1589, label %argok606, label %arityerr605
arityerr605:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.127)
  unreachable
argok606:
  %t1590 = or i64 %a1, %a2
  %t1591 = and i64 %t1590, 7
  %t1592 = icmp eq i64 %t1591, 0
  br i1 %t1592, label %fixfast607, label %fixslow608
fixfast607:
  %t1593 = icmp slt i64 %a1, %a2
  %t1594 = select i1 %t1593, i64 257, i64 1
  br label %fixmerge609
fixslow608:
  %t1595 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge609
fixmerge609:
  %t1596 = phi i64 [ %t1594, %fixfast607 ], [ %t1595, %fixslow608 ]
  %t1597 = icmp ne i64 %t1596, 1
  br i1 %t1597, label %then610, label %else611
then610:
  %t1598 = or i64 %a1, 8
  %t1599 = and i64 %t1598, 7
  %t1600 = icmp eq i64 %t1599, 0
  br i1 %t1600, label %fixfast612, label %fixslow613
fixfast612:
  %t1601 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t1602 = extractvalue {i64, i1} %t1601, 0
  %t1603 = extractvalue {i64, i1} %t1601, 1
  br i1 %t1603, label %fixslow613, label %fixmerge614
fixslow613:
  %t1604 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge614
fixmerge614:
  %t1605 = phi i64 [ %t1602, %fixfast612 ], [ %t1604, %fixslow613 ]
  %t1606 = or i64 %a3, 80
  %t1607 = and i64 %t1606, 7
  %t1608 = icmp eq i64 %t1607, 0
  br i1 %t1608, label %fixfast615, label %fixslow616
fixfast615:
  %t1609 = ashr i64 %a3, 3
  %t1610 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1609, i64 80)
  %t1611 = extractvalue {i64, i1} %t1610, 0
  %t1612 = extractvalue {i64, i1} %t1610, 1
  br i1 %t1612, label %fixslow616, label %fixmerge617
fixslow616:
  %t1613 = call i64 @rt_mul(i64 %a3, i64 80)
  br label %fixmerge617
fixmerge617:
  %t1614 = phi i64 [ %t1611, %fixfast615 ], [ %t1613, %fixslow616 ]
  %t1615 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t1616 = call i64 @rt_char_to_integer(i64 %t1615)
  %t1617 = or i64 %t1616, 384
  %t1618 = and i64 %t1617, 7
  %t1619 = icmp eq i64 %t1618, 0
  br i1 %t1619, label %fixfast618, label %fixslow619
fixfast618:
  %t1620 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1616, i64 384)
  %t1621 = extractvalue {i64, i1} %t1620, 0
  %t1622 = extractvalue {i64, i1} %t1620, 1
  br i1 %t1622, label %fixslow619, label %fixmerge620
fixslow619:
  %t1623 = call i64 @rt_sub(i64 %t1616, i64 384)
  br label %fixmerge620
fixmerge620:
  %t1624 = phi i64 [ %t1621, %fixfast618 ], [ %t1623, %fixslow619 ]
  %t1625 = or i64 %t1614, %t1624
  %t1626 = and i64 %t1625, 7
  %t1627 = icmp eq i64 %t1626, 0
  br i1 %t1627, label %fixfast621, label %fixslow622
fixfast621:
  %t1628 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t1614, i64 %t1624)
  %t1629 = extractvalue {i64, i1} %t1628, 0
  %t1630 = extractvalue {i64, i1} %t1628, 1
  br i1 %t1630, label %fixslow622, label %fixmerge623
fixslow622:
  %t1631 = call i64 @rt_add(i64 %t1614, i64 %t1624)
  br label %fixmerge623
fixmerge623:
  %t1632 = phi i64 [ %t1629, %fixfast621 ], [ %t1631, %fixslow622 ]
  %t1633 = load i64, ptr @"emit.internal:rd-digits"
  call void @rt_check_callable(i64 %t1633)
  %t1634 = musttail call fastcc i64 @"emit.internal:code:rd-digits"(i64 %t1633, i64 4, i64 %a0, i64 %t1605, i64 %a2, i64 %t1632, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1634
else611:
  ret i64 %a3
}

define fastcc i64 @"emit.internal:code:rd-digits-neg"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1638 = icmp eq i64 %argc, 4
  br i1 %t1638, label %argok625, label %arityerr624
arityerr624:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.129)
  unreachable
argok625:
  %t1639 = or i64 %a1, %a2
  %t1640 = and i64 %t1639, 7
  %t1641 = icmp eq i64 %t1640, 0
  br i1 %t1641, label %fixfast626, label %fixslow627
fixfast626:
  %t1642 = icmp slt i64 %a1, %a2
  %t1643 = select i1 %t1642, i64 257, i64 1
  br label %fixmerge628
fixslow627:
  %t1644 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge628
fixmerge628:
  %t1645 = phi i64 [ %t1643, %fixfast626 ], [ %t1644, %fixslow627 ]
  %t1646 = icmp ne i64 %t1645, 1
  br i1 %t1646, label %then629, label %else630
then629:
  %t1647 = or i64 %a1, 8
  %t1648 = and i64 %t1647, 7
  %t1649 = icmp eq i64 %t1648, 0
  br i1 %t1649, label %fixfast631, label %fixslow632
fixfast631:
  %t1650 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t1651 = extractvalue {i64, i1} %t1650, 0
  %t1652 = extractvalue {i64, i1} %t1650, 1
  br i1 %t1652, label %fixslow632, label %fixmerge633
fixslow632:
  %t1653 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge633
fixmerge633:
  %t1654 = phi i64 [ %t1651, %fixfast631 ], [ %t1653, %fixslow632 ]
  %t1655 = or i64 %a3, 80
  %t1656 = and i64 %t1655, 7
  %t1657 = icmp eq i64 %t1656, 0
  br i1 %t1657, label %fixfast634, label %fixslow635
fixfast634:
  %t1658 = ashr i64 %a3, 3
  %t1659 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1658, i64 80)
  %t1660 = extractvalue {i64, i1} %t1659, 0
  %t1661 = extractvalue {i64, i1} %t1659, 1
  br i1 %t1661, label %fixslow635, label %fixmerge636
fixslow635:
  %t1662 = call i64 @rt_mul(i64 %a3, i64 80)
  br label %fixmerge636
fixmerge636:
  %t1663 = phi i64 [ %t1660, %fixfast634 ], [ %t1662, %fixslow635 ]
  %t1664 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t1665 = call i64 @rt_char_to_integer(i64 %t1664)
  %t1666 = or i64 %t1665, 384
  %t1667 = and i64 %t1666, 7
  %t1668 = icmp eq i64 %t1667, 0
  br i1 %t1668, label %fixfast637, label %fixslow638
fixfast637:
  %t1669 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1665, i64 384)
  %t1670 = extractvalue {i64, i1} %t1669, 0
  %t1671 = extractvalue {i64, i1} %t1669, 1
  br i1 %t1671, label %fixslow638, label %fixmerge639
fixslow638:
  %t1672 = call i64 @rt_sub(i64 %t1665, i64 384)
  br label %fixmerge639
fixmerge639:
  %t1673 = phi i64 [ %t1670, %fixfast637 ], [ %t1672, %fixslow638 ]
  %t1674 = or i64 %t1663, %t1673
  %t1675 = and i64 %t1674, 7
  %t1676 = icmp eq i64 %t1675, 0
  br i1 %t1676, label %fixfast640, label %fixslow641
fixfast640:
  %t1677 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1663, i64 %t1673)
  %t1678 = extractvalue {i64, i1} %t1677, 0
  %t1679 = extractvalue {i64, i1} %t1677, 1
  br i1 %t1679, label %fixslow641, label %fixmerge642
fixslow641:
  %t1680 = call i64 @rt_sub(i64 %t1663, i64 %t1673)
  br label %fixmerge642
fixmerge642:
  %t1681 = phi i64 [ %t1678, %fixfast640 ], [ %t1680, %fixslow641 ]
  %t1682 = load i64, ptr @"emit.internal:rd-digits-neg"
  call void @rt_check_callable(i64 %t1682)
  %t1683 = musttail call fastcc i64 @"emit.internal:code:rd-digits-neg"(i64 %t1682, i64 4, i64 %a0, i64 %t1654, i64 %a2, i64 %t1681, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1683
else630:
  ret i64 %a3
}

define fastcc i64 @"emit.internal:code:rd-parse-int"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1687 = icmp eq i64 %argc, 1
  br i1 %t1687, label %argok644, label %arityerr643
arityerr643:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.131)
  unreachable
argok644:
  %t1688 = call i64 @rt_string_length(i64 %a0)
  %t1689 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t1690 = call i64 @rt_char_to_integer(i64 %t1689)
  %t1691 = or i64 %t1690, 360
  %t1692 = and i64 %t1691, 7
  %t1693 = icmp eq i64 %t1692, 0
  br i1 %t1693, label %fixfast645, label %fixslow646
fixfast645:
  %t1694 = icmp eq i64 %t1690, 360
  %t1695 = select i1 %t1694, i64 257, i64 1
  br label %fixmerge647
fixslow646:
  %t1696 = call i64 @rt_num_eq(i64 %t1690, i64 360)
  br label %fixmerge647
fixmerge647:
  %t1697 = phi i64 [ %t1695, %fixfast645 ], [ %t1696, %fixslow646 ]
  %t1698 = icmp ne i64 %t1697, 1
  br i1 %t1698, label %then648, label %else649
then648:
  %t1699 = load i64, ptr @"emit.internal:rd-digits-neg"
  call void @rt_check_callable(i64 %t1699)
  %t1700 = musttail call fastcc i64 @"emit.internal:code:rd-digits-neg"(i64 %t1699, i64 4, i64 %a0, i64 8, i64 %t1688, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1700
else649:
  %t1701 = or i64 %t1690, 344
  %t1702 = and i64 %t1701, 7
  %t1703 = icmp eq i64 %t1702, 0
  br i1 %t1703, label %fixfast650, label %fixslow651
fixfast650:
  %t1704 = icmp eq i64 %t1690, 344
  %t1705 = select i1 %t1704, i64 257, i64 1
  br label %fixmerge652
fixslow651:
  %t1706 = call i64 @rt_num_eq(i64 %t1690, i64 344)
  br label %fixmerge652
fixmerge652:
  %t1707 = phi i64 [ %t1705, %fixfast650 ], [ %t1706, %fixslow651 ]
  %t1708 = icmp ne i64 %t1707, 1
  br i1 %t1708, label %then653, label %else654
then653:
  %t1709 = load i64, ptr @"emit.internal:rd-digits"
  call void @rt_check_callable(i64 %t1709)
  %t1710 = musttail call fastcc i64 @"emit.internal:code:rd-digits"(i64 %t1709, i64 4, i64 %a0, i64 8, i64 %t1688, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1710
else654:
  %t1711 = load i64, ptr @"emit.internal:rd-digits"
  call void @rt_check_callable(i64 %t1711)
  %t1712 = musttail call fastcc i64 @"emit.internal:code:rd-digits"(i64 %t1711, i64 4, i64 %a0, i64 0, i64 %t1688, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1712
}

define fastcc i64 @"emit.internal:code:rd-dotchar?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1716 = icmp eq i64 %argc, 1
  br i1 %t1716, label %argok656, label %arityerr655
arityerr655:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.133)
  unreachable
argok656:
  %t1717 = call i64 @rt_char_to_integer(i64 %a0)
  %t1718 = or i64 %t1717, 368
  %t1719 = and i64 %t1718, 7
  %t1720 = icmp eq i64 %t1719, 0
  br i1 %t1720, label %fixfast657, label %fixslow658
fixfast657:
  %t1721 = icmp eq i64 %t1717, 368
  %t1722 = select i1 %t1721, i64 257, i64 1
  br label %fixmerge659
fixslow658:
  %t1723 = call i64 @rt_num_eq(i64 %t1717, i64 368)
  br label %fixmerge659
fixmerge659:
  %t1724 = phi i64 [ %t1722, %fixfast657 ], [ %t1723, %fixslow658 ]
  ret i64 %t1724
}

define fastcc i64 @"emit.internal:code:rd-exp-char?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1728 = icmp eq i64 %argc, 1
  br i1 %t1728, label %argok661, label %arityerr660
arityerr660:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.135)
  unreachable
argok661:
  %t1729 = call i64 @rt_char_to_integer(i64 %a0)
  %t1730 = or i64 %t1729, 808
  %t1731 = and i64 %t1730, 7
  %t1732 = icmp eq i64 %t1731, 0
  br i1 %t1732, label %fixfast662, label %fixslow663
fixfast662:
  %t1733 = icmp eq i64 %t1729, 808
  %t1734 = select i1 %t1733, i64 257, i64 1
  br label %fixmerge664
fixslow663:
  %t1735 = call i64 @rt_num_eq(i64 %t1729, i64 808)
  br label %fixmerge664
fixmerge664:
  %t1736 = phi i64 [ %t1734, %fixfast662 ], [ %t1735, %fixslow663 ]
  %t1737 = icmp ne i64 %t1736, 1
  br i1 %t1737, label %then665, label %else666
then665:
  ret i64 %t1736
else666:
  %t1738 = or i64 %t1729, 552
  %t1739 = and i64 %t1738, 7
  %t1740 = icmp eq i64 %t1739, 0
  br i1 %t1740, label %fixfast667, label %fixslow668
fixfast667:
  %t1741 = icmp eq i64 %t1729, 552
  %t1742 = select i1 %t1741, i64 257, i64 1
  br label %fixmerge669
fixslow668:
  %t1743 = call i64 @rt_num_eq(i64 %t1729, i64 552)
  br label %fixmerge669
fixmerge669:
  %t1744 = phi i64 [ %t1742, %fixfast667 ], [ %t1743, %fixslow668 ]
  ret i64 %t1744
}

define fastcc i64 @"emit.internal:code:rd-sign-char?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1748 = icmp eq i64 %argc, 1
  br i1 %t1748, label %argok671, label %arityerr670
arityerr670:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.137)
  unreachable
argok671:
  %t1749 = call i64 @rt_char_to_integer(i64 %a0)
  %t1750 = or i64 %t1749, 344
  %t1751 = and i64 %t1750, 7
  %t1752 = icmp eq i64 %t1751, 0
  br i1 %t1752, label %fixfast672, label %fixslow673
fixfast672:
  %t1753 = icmp eq i64 %t1749, 344
  %t1754 = select i1 %t1753, i64 257, i64 1
  br label %fixmerge674
fixslow673:
  %t1755 = call i64 @rt_num_eq(i64 %t1749, i64 344)
  br label %fixmerge674
fixmerge674:
  %t1756 = phi i64 [ %t1754, %fixfast672 ], [ %t1755, %fixslow673 ]
  %t1757 = icmp ne i64 %t1756, 1
  br i1 %t1757, label %then675, label %else676
then675:
  ret i64 %t1756
else676:
  %t1758 = or i64 %t1749, 360
  %t1759 = and i64 %t1758, 7
  %t1760 = icmp eq i64 %t1759, 0
  br i1 %t1760, label %fixfast677, label %fixslow678
fixfast677:
  %t1761 = icmp eq i64 %t1749, 360
  %t1762 = select i1 %t1761, i64 257, i64 1
  br label %fixmerge679
fixslow678:
  %t1763 = call i64 @rt_num_eq(i64 %t1749, i64 360)
  br label %fixmerge679
fixmerge679:
  %t1764 = phi i64 [ %t1762, %fixfast677 ], [ %t1763, %fixslow678 ]
  ret i64 %t1764
}

define fastcc i64 @"emit.internal:code:rd-scan-digits"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1768 = icmp eq i64 %argc, 3
  br i1 %t1768, label %argok681, label %arityerr680
arityerr680:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.139)
  unreachable
argok681:
  %t1769 = or i64 %a1, %a2
  %t1770 = and i64 %t1769, 7
  %t1771 = icmp eq i64 %t1770, 0
  br i1 %t1771, label %fixfast682, label %fixslow683
fixfast682:
  %t1772 = icmp slt i64 %a1, %a2
  %t1773 = select i1 %t1772, i64 257, i64 1
  br label %fixmerge684
fixslow683:
  %t1774 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge684
fixmerge684:
  %t1775 = phi i64 [ %t1773, %fixfast682 ], [ %t1774, %fixslow683 ]
  %t1776 = icmp ne i64 %t1775, 1
  br i1 %t1776, label %then685, label %else686
then685:
  %t1777 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t1778 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t1778)
  %t1779 = call fastcc i64 @"emit.internal:code:rd-digit?"(i64 %t1778, i64 1, i64 %t1777, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge687
else686:
  br label %merge687
merge687:
  %t1780 = phi i64 [ %t1779, %then685 ], [ 1, %else686 ]
  %t1781 = icmp ne i64 %t1780, 1
  br i1 %t1781, label %then688, label %else689
then688:
  %t1782 = or i64 %a1, 8
  %t1783 = and i64 %t1782, 7
  %t1784 = icmp eq i64 %t1783, 0
  br i1 %t1784, label %fixfast690, label %fixslow691
fixfast690:
  %t1785 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t1786 = extractvalue {i64, i1} %t1785, 0
  %t1787 = extractvalue {i64, i1} %t1785, 1
  br i1 %t1787, label %fixslow691, label %fixmerge692
fixslow691:
  %t1788 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge692
fixmerge692:
  %t1789 = phi i64 [ %t1786, %fixfast690 ], [ %t1788, %fixslow691 ]
  %t1790 = load i64, ptr @"emit.internal:rd-scan-digits"
  call void @rt_check_callable(i64 %t1790)
  %t1791 = musttail call fastcc i64 @"emit.internal:code:rd-scan-digits"(i64 %t1790, i64 3, i64 %a0, i64 %t1789, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1791
else689:
  ret i64 %a1
}

define fastcc i64 @"emit.internal:code:rd-flonum?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1795 = icmp eq i64 %argc, 1
  br i1 %t1795, label %argok694, label %arityerr693
arityerr693:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.141)
  unreachable
argok694:
  %t1796 = call i64 @rt_string_length(i64 %a0)
  %t1797 = or i64 0, %t1796
  %t1798 = and i64 %t1797, 7
  %t1799 = icmp eq i64 %t1798, 0
  br i1 %t1799, label %fixfast695, label %fixslow696
fixfast695:
  %t1800 = icmp slt i64 0, %t1796
  %t1801 = select i1 %t1800, i64 257, i64 1
  br label %fixmerge697
fixslow696:
  %t1802 = call i64 @rt_lt(i64 0, i64 %t1796)
  br label %fixmerge697
fixmerge697:
  %t1803 = phi i64 [ %t1801, %fixfast695 ], [ %t1802, %fixslow696 ]
  %t1804 = icmp ne i64 %t1803, 1
  br i1 %t1804, label %then698, label %else699
then698:
  %t1805 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t1806 = load i64, ptr @"emit.internal:rd-sign-char?"
  call void @rt_check_callable(i64 %t1806)
  %t1807 = call fastcc i64 @"emit.internal:code:rd-sign-char?"(i64 %t1806, i64 1, i64 %t1805, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1808 = icmp ne i64 %t1807, 1
  br i1 %t1808, label %then700, label %else701
then700:
  br label %merge702
else701:
  br label %merge702
merge702:
  %t1809 = phi i64 [ 8, %then700 ], [ 0, %else701 ]
  %t1810 = load i64, ptr @"emit.internal:rd-scan-digits"
  call void @rt_check_callable(i64 %t1810)
  %t1811 = call fastcc i64 @"emit.internal:code:rd-scan-digits"(i64 %t1810, i64 3, i64 %a0, i64 %t1809, i64 %t1796, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1812 = or i64 %t1811, %t1796
  %t1813 = and i64 %t1812, 7
  %t1814 = icmp eq i64 %t1813, 0
  br i1 %t1814, label %fixfast703, label %fixslow704
fixfast703:
  %t1815 = icmp slt i64 %t1811, %t1796
  %t1816 = select i1 %t1815, i64 257, i64 1
  br label %fixmerge705
fixslow704:
  %t1817 = call i64 @rt_lt(i64 %t1811, i64 %t1796)
  br label %fixmerge705
fixmerge705:
  %t1818 = phi i64 [ %t1816, %fixfast703 ], [ %t1817, %fixslow704 ]
  %t1819 = icmp ne i64 %t1818, 1
  br i1 %t1819, label %then706, label %else707
then706:
  %t1820 = call i64 @rt_string_ref(i64 %a0, i64 %t1811)
  %t1821 = load i64, ptr @"emit.internal:rd-dotchar?"
  call void @rt_check_callable(i64 %t1821)
  %t1822 = call fastcc i64 @"emit.internal:code:rd-dotchar?"(i64 %t1821, i64 1, i64 %t1820, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge708
else707:
  br label %merge708
merge708:
  %t1823 = phi i64 [ %t1822, %then706 ], [ 1, %else707 ]
  %t1824 = icmp ne i64 %t1823, 1
  br i1 %t1824, label %then709, label %else710
then709:
  %t1825 = or i64 %t1811, 8
  %t1826 = and i64 %t1825, 7
  %t1827 = icmp eq i64 %t1826, 0
  br i1 %t1827, label %fixfast712, label %fixslow713
fixfast712:
  %t1828 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t1811, i64 8)
  %t1829 = extractvalue {i64, i1} %t1828, 0
  %t1830 = extractvalue {i64, i1} %t1828, 1
  br i1 %t1830, label %fixslow713, label %fixmerge714
fixslow713:
  %t1831 = call i64 @rt_add(i64 %t1811, i64 8)
  br label %fixmerge714
fixmerge714:
  %t1832 = phi i64 [ %t1829, %fixfast712 ], [ %t1831, %fixslow713 ]
  br label %merge711
else710:
  br label %merge711
merge711:
  %t1833 = phi i64 [ %t1832, %fixmerge714 ], [ %t1811, %else710 ]
  %t1834 = or i64 %t1811, %t1833
  %t1835 = and i64 %t1834, 7
  %t1836 = icmp eq i64 %t1835, 0
  br i1 %t1836, label %fixfast715, label %fixslow716
fixfast715:
  %t1837 = icmp slt i64 %t1811, %t1833
  %t1838 = select i1 %t1837, i64 257, i64 1
  br label %fixmerge717
fixslow716:
  %t1839 = call i64 @rt_lt(i64 %t1811, i64 %t1833)
  br label %fixmerge717
fixmerge717:
  %t1840 = phi i64 [ %t1838, %fixfast715 ], [ %t1839, %fixslow716 ]
  %t1841 = load i64, ptr @"emit.internal:rd-scan-digits"
  call void @rt_check_callable(i64 %t1841)
  %t1842 = call fastcc i64 @"emit.internal:code:rd-scan-digits"(i64 %t1841, i64 3, i64 %a0, i64 %t1833, i64 %t1796, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1843 = or i64 %t1809, %t1811
  %t1844 = and i64 %t1843, 7
  %t1845 = icmp eq i64 %t1844, 0
  br i1 %t1845, label %fixfast718, label %fixslow719
fixfast718:
  %t1846 = icmp slt i64 %t1809, %t1811
  %t1847 = select i1 %t1846, i64 257, i64 1
  br label %fixmerge720
fixslow719:
  %t1848 = call i64 @rt_lt(i64 %t1809, i64 %t1811)
  br label %fixmerge720
fixmerge720:
  %t1849 = phi i64 [ %t1847, %fixfast718 ], [ %t1848, %fixslow719 ]
  %t1850 = icmp ne i64 %t1849, 1
  br i1 %t1850, label %then721, label %else722
then721:
  br label %merge723
else722:
  %t1851 = or i64 %t1833, %t1842
  %t1852 = and i64 %t1851, 7
  %t1853 = icmp eq i64 %t1852, 0
  br i1 %t1853, label %fixfast724, label %fixslow725
fixfast724:
  %t1854 = icmp slt i64 %t1833, %t1842
  %t1855 = select i1 %t1854, i64 257, i64 1
  br label %fixmerge726
fixslow725:
  %t1856 = call i64 @rt_lt(i64 %t1833, i64 %t1842)
  br label %fixmerge726
fixmerge726:
  %t1857 = phi i64 [ %t1855, %fixfast724 ], [ %t1856, %fixslow725 ]
  br label %merge723
merge723:
  %t1858 = phi i64 [ %t1849, %then721 ], [ %t1857, %fixmerge726 ]
  %t1859 = icmp ne i64 %t1858, 1
  br i1 %t1859, label %then727, label %else728
then727:
  %t1860 = or i64 %t1842, %t1796
  %t1861 = and i64 %t1860, 7
  %t1862 = icmp eq i64 %t1861, 0
  br i1 %t1862, label %fixfast729, label %fixslow730
fixfast729:
  %t1863 = icmp slt i64 %t1842, %t1796
  %t1864 = select i1 %t1863, i64 257, i64 1
  br label %fixmerge731
fixslow730:
  %t1865 = call i64 @rt_lt(i64 %t1842, i64 %t1796)
  br label %fixmerge731
fixmerge731:
  %t1866 = phi i64 [ %t1864, %fixfast729 ], [ %t1865, %fixslow730 ]
  %t1867 = icmp ne i64 %t1866, 1
  br i1 %t1867, label %then732, label %else733
then732:
  %t1868 = call i64 @rt_string_ref(i64 %a0, i64 %t1842)
  %t1869 = load i64, ptr @"emit.internal:rd-exp-char?"
  call void @rt_check_callable(i64 %t1869)
  %t1870 = call fastcc i64 @"emit.internal:code:rd-exp-char?"(i64 %t1869, i64 1, i64 %t1868, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge734
else733:
  br label %merge734
merge734:
  %t1871 = phi i64 [ %t1870, %then732 ], [ 1, %else733 ]
  %t1872 = icmp ne i64 %t1871, 1
  br i1 %t1872, label %then735, label %else736
then735:
  %t1873 = or i64 %t1842, 8
  %t1874 = and i64 %t1873, 7
  %t1875 = icmp eq i64 %t1874, 0
  br i1 %t1875, label %fixfast738, label %fixslow739
fixfast738:
  %t1876 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t1842, i64 8)
  %t1877 = extractvalue {i64, i1} %t1876, 0
  %t1878 = extractvalue {i64, i1} %t1876, 1
  br i1 %t1878, label %fixslow739, label %fixmerge740
fixslow739:
  %t1879 = call i64 @rt_add(i64 %t1842, i64 8)
  br label %fixmerge740
fixmerge740:
  %t1880 = phi i64 [ %t1877, %fixfast738 ], [ %t1879, %fixslow739 ]
  %t1881 = or i64 %t1880, %t1796
  %t1882 = and i64 %t1881, 7
  %t1883 = icmp eq i64 %t1882, 0
  br i1 %t1883, label %fixfast741, label %fixslow742
fixfast741:
  %t1884 = icmp slt i64 %t1880, %t1796
  %t1885 = select i1 %t1884, i64 257, i64 1
  br label %fixmerge743
fixslow742:
  %t1886 = call i64 @rt_lt(i64 %t1880, i64 %t1796)
  br label %fixmerge743
fixmerge743:
  %t1887 = phi i64 [ %t1885, %fixfast741 ], [ %t1886, %fixslow742 ]
  %t1888 = icmp ne i64 %t1887, 1
  br i1 %t1888, label %then744, label %else745
then744:
  %t1889 = or i64 %t1842, 8
  %t1890 = and i64 %t1889, 7
  %t1891 = icmp eq i64 %t1890, 0
  br i1 %t1891, label %fixfast747, label %fixslow748
fixfast747:
  %t1892 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t1842, i64 8)
  %t1893 = extractvalue {i64, i1} %t1892, 0
  %t1894 = extractvalue {i64, i1} %t1892, 1
  br i1 %t1894, label %fixslow748, label %fixmerge749
fixslow748:
  %t1895 = call i64 @rt_add(i64 %t1842, i64 8)
  br label %fixmerge749
fixmerge749:
  %t1896 = phi i64 [ %t1893, %fixfast747 ], [ %t1895, %fixslow748 ]
  %t1897 = call i64 @rt_string_ref(i64 %a0, i64 %t1896)
  %t1898 = load i64, ptr @"emit.internal:rd-sign-char?"
  call void @rt_check_callable(i64 %t1898)
  %t1899 = call fastcc i64 @"emit.internal:code:rd-sign-char?"(i64 %t1898, i64 1, i64 %t1897, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge746
else745:
  br label %merge746
merge746:
  %t1900 = phi i64 [ %t1899, %fixmerge749 ], [ 1, %else745 ]
  %t1901 = icmp ne i64 %t1900, 1
  br i1 %t1901, label %then750, label %else751
then750:
  %t1902 = or i64 %t1842, 16
  %t1903 = and i64 %t1902, 7
  %t1904 = icmp eq i64 %t1903, 0
  br i1 %t1904, label %fixfast753, label %fixslow754
fixfast753:
  %t1905 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t1842, i64 16)
  %t1906 = extractvalue {i64, i1} %t1905, 0
  %t1907 = extractvalue {i64, i1} %t1905, 1
  br i1 %t1907, label %fixslow754, label %fixmerge755
fixslow754:
  %t1908 = call i64 @rt_add(i64 %t1842, i64 16)
  br label %fixmerge755
fixmerge755:
  %t1909 = phi i64 [ %t1906, %fixfast753 ], [ %t1908, %fixslow754 ]
  br label %merge752
else751:
  %t1910 = or i64 %t1842, 8
  %t1911 = and i64 %t1910, 7
  %t1912 = icmp eq i64 %t1911, 0
  br i1 %t1912, label %fixfast756, label %fixslow757
fixfast756:
  %t1913 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t1842, i64 8)
  %t1914 = extractvalue {i64, i1} %t1913, 0
  %t1915 = extractvalue {i64, i1} %t1913, 1
  br i1 %t1915, label %fixslow757, label %fixmerge758
fixslow757:
  %t1916 = call i64 @rt_add(i64 %t1842, i64 8)
  br label %fixmerge758
fixmerge758:
  %t1917 = phi i64 [ %t1914, %fixfast756 ], [ %t1916, %fixslow757 ]
  br label %merge752
merge752:
  %t1918 = phi i64 [ %t1909, %fixmerge755 ], [ %t1917, %fixmerge758 ]
  %t1919 = load i64, ptr @"emit.internal:rd-scan-digits"
  call void @rt_check_callable(i64 %t1919)
  %t1920 = call fastcc i64 @"emit.internal:code:rd-scan-digits"(i64 %t1919, i64 3, i64 %a0, i64 %t1918, i64 %t1796, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1921 = or i64 %t1918, %t1920
  %t1922 = and i64 %t1921, 7
  %t1923 = icmp eq i64 %t1922, 0
  br i1 %t1923, label %fixfast759, label %fixslow760
fixfast759:
  %t1924 = icmp slt i64 %t1918, %t1920
  %t1925 = select i1 %t1924, i64 257, i64 1
  br label %fixmerge761
fixslow760:
  %t1926 = call i64 @rt_lt(i64 %t1918, i64 %t1920)
  br label %fixmerge761
fixmerge761:
  %t1927 = phi i64 [ %t1925, %fixfast759 ], [ %t1926, %fixslow760 ]
  %t1928 = icmp ne i64 %t1927, 1
  br i1 %t1928, label %then762, label %else763
then762:
  br label %merge764
else763:
  br label %merge764
merge764:
  %t1929 = phi i64 [ %t1920, %then762 ], [ -8, %else763 ]
  br label %merge737
else736:
  br label %merge737
merge737:
  %t1930 = phi i64 [ %t1929, %merge764 ], [ %t1842, %else736 ]
  %t1931 = or i64 -8, %t1930
  %t1932 = and i64 %t1931, 7
  %t1933 = icmp eq i64 %t1932, 0
  br i1 %t1933, label %fixfast765, label %fixslow766
fixfast765:
  %t1934 = icmp slt i64 -8, %t1930
  %t1935 = select i1 %t1934, i64 257, i64 1
  br label %fixmerge767
fixslow766:
  %t1936 = call i64 @rt_lt(i64 -8, i64 %t1930)
  br label %fixmerge767
fixmerge767:
  %t1937 = phi i64 [ %t1935, %fixfast765 ], [ %t1936, %fixslow766 ]
  %t1938 = icmp ne i64 %t1937, 1
  br i1 %t1938, label %then768, label %else769
then768:
  %t1939 = or i64 %t1930, %t1796
  %t1940 = and i64 %t1939, 7
  %t1941 = icmp eq i64 %t1940, 0
  br i1 %t1941, label %fixfast770, label %fixslow771
fixfast770:
  %t1942 = icmp eq i64 %t1930, %t1796
  %t1943 = select i1 %t1942, i64 257, i64 1
  br label %fixmerge772
fixslow771:
  %t1944 = call i64 @rt_num_eq(i64 %t1930, i64 %t1796)
  br label %fixmerge772
fixmerge772:
  %t1945 = phi i64 [ %t1943, %fixfast770 ], [ %t1944, %fixslow771 ]
  %t1946 = icmp ne i64 %t1945, 1
  br i1 %t1946, label %then773, label %else774
then773:
  %t1947 = icmp ne i64 %t1840, 1
  br i1 %t1947, label %then775, label %else776
then775:
  ret i64 %t1840
else776:
  %t1948 = or i64 %t1842, %t1930
  %t1949 = and i64 %t1948, 7
  %t1950 = icmp eq i64 %t1949, 0
  br i1 %t1950, label %fixfast777, label %fixslow778
fixfast777:
  %t1951 = icmp slt i64 %t1842, %t1930
  %t1952 = select i1 %t1951, i64 257, i64 1
  br label %fixmerge779
fixslow778:
  %t1953 = call i64 @rt_lt(i64 %t1842, i64 %t1930)
  br label %fixmerge779
fixmerge779:
  %t1954 = phi i64 [ %t1952, %fixfast777 ], [ %t1953, %fixslow778 ]
  ret i64 %t1954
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
  %t1958 = icmp eq i64 %argc, 1
  br i1 %t1958, label %argok781, label %arityerr780
arityerr780:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.143)
  unreachable
argok781:
  %t1959 = and i64 %self, -8
  %t1960 = inttoptr i64 %t1959 to ptr
  %t1961 = getelementptr i64, ptr %t1960, i64 1
  %t1962 = load i64, ptr %t1961
  %t1963 = or i64 %a0, %t1962
  %t1964 = and i64 %t1963, 7
  %t1965 = icmp eq i64 %t1964, 0
  br i1 %t1965, label %fixfast782, label %fixslow783
fixfast782:
  %t1966 = icmp slt i64 %a0, %t1962
  %t1967 = select i1 %t1966, i64 257, i64 1
  br label %fixmerge784
fixslow783:
  %t1968 = call i64 @rt_lt(i64 %a0, i64 %t1962)
  br label %fixmerge784
fixmerge784:
  %t1969 = phi i64 [ %t1967, %fixfast782 ], [ %t1968, %fixslow783 ]
  %t1970 = icmp ne i64 %t1969, 1
  br i1 %t1970, label %then785, label %else786
then785:
  %t1971 = and i64 %self, -8
  %t1972 = inttoptr i64 %t1971 to ptr
  %t1973 = getelementptr i64, ptr %t1972, i64 2
  %t1974 = load i64, ptr %t1973
  %t1975 = call i64 @rt_string_ref(i64 %t1974, i64 %a0)
  %t1976 = load i64, ptr @"emit.internal:rd-fold-char"
  call void @rt_check_callable(i64 %t1976)
  %t1977 = call fastcc i64 @"emit.internal:code:rd-fold-char"(i64 %t1976, i64 1, i64 %t1975, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1978 = call i64 @rt_char_to_integer(i64 %t1977)
  %t1979 = and i64 %self, -8
  %t1980 = inttoptr i64 %t1979 to ptr
  %t1981 = getelementptr i64, ptr %t1980, i64 3
  %t1982 = load i64, ptr %t1981
  %t1983 = call i64 @rt_string_ref(i64 %t1982, i64 %a0)
  %t1984 = call i64 @rt_char_to_integer(i64 %t1983)
  %t1985 = or i64 %t1978, %t1984
  %t1986 = and i64 %t1985, 7
  %t1987 = icmp eq i64 %t1986, 0
  br i1 %t1987, label %fixfast787, label %fixslow788
fixfast787:
  %t1988 = icmp eq i64 %t1978, %t1984
  %t1989 = select i1 %t1988, i64 257, i64 1
  br label %fixmerge789
fixslow788:
  %t1990 = call i64 @rt_num_eq(i64 %t1978, i64 %t1984)
  br label %fixmerge789
fixmerge789:
  %t1991 = phi i64 [ %t1989, %fixfast787 ], [ %t1990, %fixslow788 ]
  %t1992 = icmp ne i64 %t1991, 1
  br i1 %t1992, label %then790, label %else791
then790:
  %t1993 = or i64 %a0, 8
  %t1994 = and i64 %t1993, 7
  %t1995 = icmp eq i64 %t1994, 0
  br i1 %t1995, label %fixfast792, label %fixslow793
fixfast792:
  %t1996 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t1997 = extractvalue {i64, i1} %t1996, 0
  %t1998 = extractvalue {i64, i1} %t1996, 1
  br i1 %t1998, label %fixslow793, label %fixmerge794
fixslow793:
  %t1999 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge794
fixmerge794:
  %t2000 = phi i64 [ %t1997, %fixfast792 ], [ %t1999, %fixslow793 ]
  %t2001 = musttail call fastcc i64 @"emit.internal:code_876"(i64 %self, i64 1, i64 %t2000, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2001
else791:
  ret i64 1
else786:
  ret i64 257
}

define fastcc i64 @"emit.internal:code:rd-ci=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2002 = icmp eq i64 %argc, 2
  br i1 %t2002, label %argok796, label %arityerr795
arityerr795:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.145)
  unreachable
argok796:
  %t2003 = call i64 @rt_string_length(i64 %a0)
  %t2004 = call i64 @rt_string_length(i64 %a1)
  %t2005 = or i64 %t2003, %t2004
  %t2006 = and i64 %t2005, 7
  %t2007 = icmp eq i64 %t2006, 0
  br i1 %t2007, label %fixfast797, label %fixslow798
fixfast797:
  %t2008 = icmp eq i64 %t2003, %t2004
  %t2009 = select i1 %t2008, i64 257, i64 1
  br label %fixmerge799
fixslow798:
  %t2010 = call i64 @rt_num_eq(i64 %t2003, i64 %t2004)
  br label %fixmerge799
fixmerge799:
  %t2011 = phi i64 [ %t2009, %fixfast797 ], [ %t2010, %fixslow798 ]
  %t2012 = icmp ne i64 %t2011, 1
  br i1 %t2012, label %then800, label %else801
then800:
  %t2013 = call ptr @rt_alloc_words(i64 5)
  %t2014 = ptrtoint ptr %t2013 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_876" to i64), ptr %t2013
  %t2015 = or i64 %t2014, 4
  %t2016 = getelementptr i64, ptr %t2013, i64 1
  store i64 %t2003, ptr %t2016
  %t2017 = getelementptr i64, ptr %t2013, i64 2
  store i64 %a0, ptr %t2017
  %t2018 = getelementptr i64, ptr %t2013, i64 3
  store i64 %a1, ptr %t2018
  %t2019 = getelementptr i64, ptr %t2013, i64 4
  store i64 %t2015, ptr %t2019
  %t2020 = musttail call fastcc i64 @"emit.internal:code_876"(i64 %t2015, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2020
else801:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-nonfinite"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2024 = icmp eq i64 %argc, 1
  br i1 %t2024, label %argok803, label %arityerr802
arityerr802:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.147)
  unreachable
argok803:
  %t2025 = ptrtoint ptr @.str.obj.149 to i64
  %t2026 = or i64 %t2025, 7
  %t2027 = load i64, ptr @"emit.internal:rd-ci=?"
  call void @rt_check_callable(i64 %t2027)
  %t2028 = call fastcc i64 @"emit.internal:code:rd-ci=?"(i64 %t2027, i64 2, i64 %a0, i64 %t2026, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2029 = icmp ne i64 %t2028, 1
  br i1 %t2029, label %then804, label %else805
then804:
  %t2030 = ptrtoint ptr @.str.obj.151 to i64
  %t2031 = or i64 %t2030, 7
  %t2032 = call i64 @rt_string_to_flonum(i64 %t2031)
  ret i64 %t2032
else805:
  %t2033 = ptrtoint ptr @.str.obj.153 to i64
  %t2034 = or i64 %t2033, 7
  %t2035 = load i64, ptr @"emit.internal:rd-ci=?"
  call void @rt_check_callable(i64 %t2035)
  %t2036 = call fastcc i64 @"emit.internal:code:rd-ci=?"(i64 %t2035, i64 2, i64 %a0, i64 %t2034, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2037 = icmp ne i64 %t2036, 1
  br i1 %t2037, label %then806, label %else807
then806:
  %t2038 = ptrtoint ptr @.str.obj.155 to i64
  %t2039 = or i64 %t2038, 7
  %t2040 = call i64 @rt_string_to_flonum(i64 %t2039)
  ret i64 %t2040
else807:
  %t2041 = ptrtoint ptr @.str.obj.157 to i64
  %t2042 = or i64 %t2041, 7
  %t2043 = load i64, ptr @"emit.internal:rd-ci=?"
  call void @rt_check_callable(i64 %t2043)
  %t2044 = call fastcc i64 @"emit.internal:code:rd-ci=?"(i64 %t2043, i64 2, i64 %a0, i64 %t2042, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2045 = icmp ne i64 %t2044, 1
  br i1 %t2045, label %then808, label %else809
then808:
  %t2046 = ptrtoint ptr @.str.obj.159 to i64
  %t2047 = or i64 %t2046, 7
  %t2048 = call i64 @rt_string_to_flonum(i64 %t2047)
  ret i64 %t2048
else809:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-radix-letter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2052 = icmp eq i64 %argc, 1
  br i1 %t2052, label %argok811, label %arityerr810
arityerr810:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.161)
  unreachable
argok811:
  %t2053 = call i64 @rt_char_to_integer(i64 %a0)
  %t2054 = or i64 %t2053, 784
  %t2055 = and i64 %t2054, 7
  %t2056 = icmp eq i64 %t2055, 0
  br i1 %t2056, label %fixfast812, label %fixslow813
fixfast812:
  %t2057 = icmp eq i64 %t2053, 784
  %t2058 = select i1 %t2057, i64 257, i64 1
  br label %fixmerge814
fixslow813:
  %t2059 = call i64 @rt_num_eq(i64 %t2053, i64 784)
  br label %fixmerge814
fixmerge814:
  %t2060 = phi i64 [ %t2058, %fixfast812 ], [ %t2059, %fixslow813 ]
  %t2061 = icmp ne i64 %t2060, 1
  br i1 %t2061, label %then815, label %else816
then815:
  br label %merge817
else816:
  %t2062 = or i64 %t2053, 528
  %t2063 = and i64 %t2062, 7
  %t2064 = icmp eq i64 %t2063, 0
  br i1 %t2064, label %fixfast818, label %fixslow819
fixfast818:
  %t2065 = icmp eq i64 %t2053, 528
  %t2066 = select i1 %t2065, i64 257, i64 1
  br label %fixmerge820
fixslow819:
  %t2067 = call i64 @rt_num_eq(i64 %t2053, i64 528)
  br label %fixmerge820
fixmerge820:
  %t2068 = phi i64 [ %t2066, %fixfast818 ], [ %t2067, %fixslow819 ]
  br label %merge817
merge817:
  %t2069 = phi i64 [ %t2060, %then815 ], [ %t2068, %fixmerge820 ]
  %t2070 = icmp ne i64 %t2069, 1
  br i1 %t2070, label %then821, label %else822
then821:
  ret i64 16
else822:
  %t2071 = or i64 %t2053, 888
  %t2072 = and i64 %t2071, 7
  %t2073 = icmp eq i64 %t2072, 0
  br i1 %t2073, label %fixfast823, label %fixslow824
fixfast823:
  %t2074 = icmp eq i64 %t2053, 888
  %t2075 = select i1 %t2074, i64 257, i64 1
  br label %fixmerge825
fixslow824:
  %t2076 = call i64 @rt_num_eq(i64 %t2053, i64 888)
  br label %fixmerge825
fixmerge825:
  %t2077 = phi i64 [ %t2075, %fixfast823 ], [ %t2076, %fixslow824 ]
  %t2078 = icmp ne i64 %t2077, 1
  br i1 %t2078, label %then826, label %else827
then826:
  br label %merge828
else827:
  %t2079 = or i64 %t2053, 632
  %t2080 = and i64 %t2079, 7
  %t2081 = icmp eq i64 %t2080, 0
  br i1 %t2081, label %fixfast829, label %fixslow830
fixfast829:
  %t2082 = icmp eq i64 %t2053, 632
  %t2083 = select i1 %t2082, i64 257, i64 1
  br label %fixmerge831
fixslow830:
  %t2084 = call i64 @rt_num_eq(i64 %t2053, i64 632)
  br label %fixmerge831
fixmerge831:
  %t2085 = phi i64 [ %t2083, %fixfast829 ], [ %t2084, %fixslow830 ]
  br label %merge828
merge828:
  %t2086 = phi i64 [ %t2077, %then826 ], [ %t2085, %fixmerge831 ]
  %t2087 = icmp ne i64 %t2086, 1
  br i1 %t2087, label %then832, label %else833
then832:
  ret i64 64
else833:
  %t2088 = or i64 %t2053, 800
  %t2089 = and i64 %t2088, 7
  %t2090 = icmp eq i64 %t2089, 0
  br i1 %t2090, label %fixfast834, label %fixslow835
fixfast834:
  %t2091 = icmp eq i64 %t2053, 800
  %t2092 = select i1 %t2091, i64 257, i64 1
  br label %fixmerge836
fixslow835:
  %t2093 = call i64 @rt_num_eq(i64 %t2053, i64 800)
  br label %fixmerge836
fixmerge836:
  %t2094 = phi i64 [ %t2092, %fixfast834 ], [ %t2093, %fixslow835 ]
  %t2095 = icmp ne i64 %t2094, 1
  br i1 %t2095, label %then837, label %else838
then837:
  br label %merge839
else838:
  %t2096 = or i64 %t2053, 544
  %t2097 = and i64 %t2096, 7
  %t2098 = icmp eq i64 %t2097, 0
  br i1 %t2098, label %fixfast840, label %fixslow841
fixfast840:
  %t2099 = icmp eq i64 %t2053, 544
  %t2100 = select i1 %t2099, i64 257, i64 1
  br label %fixmerge842
fixslow841:
  %t2101 = call i64 @rt_num_eq(i64 %t2053, i64 544)
  br label %fixmerge842
fixmerge842:
  %t2102 = phi i64 [ %t2100, %fixfast840 ], [ %t2101, %fixslow841 ]
  br label %merge839
merge839:
  %t2103 = phi i64 [ %t2094, %then837 ], [ %t2102, %fixmerge842 ]
  %t2104 = icmp ne i64 %t2103, 1
  br i1 %t2104, label %then843, label %else844
then843:
  ret i64 80
else844:
  %t2105 = or i64 %t2053, 960
  %t2106 = and i64 %t2105, 7
  %t2107 = icmp eq i64 %t2106, 0
  br i1 %t2107, label %fixfast845, label %fixslow846
fixfast845:
  %t2108 = icmp eq i64 %t2053, 960
  %t2109 = select i1 %t2108, i64 257, i64 1
  br label %fixmerge847
fixslow846:
  %t2110 = call i64 @rt_num_eq(i64 %t2053, i64 960)
  br label %fixmerge847
fixmerge847:
  %t2111 = phi i64 [ %t2109, %fixfast845 ], [ %t2110, %fixslow846 ]
  %t2112 = icmp ne i64 %t2111, 1
  br i1 %t2112, label %then848, label %else849
then848:
  br label %merge850
else849:
  %t2113 = or i64 %t2053, 704
  %t2114 = and i64 %t2113, 7
  %t2115 = icmp eq i64 %t2114, 0
  br i1 %t2115, label %fixfast851, label %fixslow852
fixfast851:
  %t2116 = icmp eq i64 %t2053, 704
  %t2117 = select i1 %t2116, i64 257, i64 1
  br label %fixmerge853
fixslow852:
  %t2118 = call i64 @rt_num_eq(i64 %t2053, i64 704)
  br label %fixmerge853
fixmerge853:
  %t2119 = phi i64 [ %t2117, %fixfast851 ], [ %t2118, %fixslow852 ]
  br label %merge850
merge850:
  %t2120 = phi i64 [ %t2111, %then848 ], [ %t2119, %fixmerge853 ]
  %t2121 = icmp ne i64 %t2120, 1
  br i1 %t2121, label %then854, label %else855
then854:
  ret i64 128
else855:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-exactness-letter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2125 = icmp eq i64 %argc, 1
  br i1 %t2125, label %argok857, label %arityerr856
arityerr856:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.163)
  unreachable
argok857:
  %t2126 = call i64 @rt_char_to_integer(i64 %a0)
  %t2127 = or i64 %t2126, 808
  %t2128 = and i64 %t2127, 7
  %t2129 = icmp eq i64 %t2128, 0
  br i1 %t2129, label %fixfast858, label %fixslow859
fixfast858:
  %t2130 = icmp eq i64 %t2126, 808
  %t2131 = select i1 %t2130, i64 257, i64 1
  br label %fixmerge860
fixslow859:
  %t2132 = call i64 @rt_num_eq(i64 %t2126, i64 808)
  br label %fixmerge860
fixmerge860:
  %t2133 = phi i64 [ %t2131, %fixfast858 ], [ %t2132, %fixslow859 ]
  %t2134 = icmp ne i64 %t2133, 1
  br i1 %t2134, label %then861, label %else862
then861:
  br label %merge863
else862:
  %t2135 = or i64 %t2126, 552
  %t2136 = and i64 %t2135, 7
  %t2137 = icmp eq i64 %t2136, 0
  br i1 %t2137, label %fixfast864, label %fixslow865
fixfast864:
  %t2138 = icmp eq i64 %t2126, 552
  %t2139 = select i1 %t2138, i64 257, i64 1
  br label %fixmerge866
fixslow865:
  %t2140 = call i64 @rt_num_eq(i64 %t2126, i64 552)
  br label %fixmerge866
fixmerge866:
  %t2141 = phi i64 [ %t2139, %fixfast864 ], [ %t2140, %fixslow865 ]
  br label %merge863
merge863:
  %t2142 = phi i64 [ %t2133, %then861 ], [ %t2141, %fixmerge866 ]
  %t2143 = icmp ne i64 %t2142, 1
  br i1 %t2143, label %then867, label %else868
then867:
  ret i64 8
else868:
  %t2144 = or i64 %t2126, 840
  %t2145 = and i64 %t2144, 7
  %t2146 = icmp eq i64 %t2145, 0
  br i1 %t2146, label %fixfast869, label %fixslow870
fixfast869:
  %t2147 = icmp eq i64 %t2126, 840
  %t2148 = select i1 %t2147, i64 257, i64 1
  br label %fixmerge871
fixslow870:
  %t2149 = call i64 @rt_num_eq(i64 %t2126, i64 840)
  br label %fixmerge871
fixmerge871:
  %t2150 = phi i64 [ %t2148, %fixfast869 ], [ %t2149, %fixslow870 ]
  %t2151 = icmp ne i64 %t2150, 1
  br i1 %t2151, label %then872, label %else873
then872:
  br label %merge874
else873:
  %t2152 = or i64 %t2126, 584
  %t2153 = and i64 %t2152, 7
  %t2154 = icmp eq i64 %t2153, 0
  br i1 %t2154, label %fixfast875, label %fixslow876
fixfast875:
  %t2155 = icmp eq i64 %t2126, 584
  %t2156 = select i1 %t2155, i64 257, i64 1
  br label %fixmerge877
fixslow876:
  %t2157 = call i64 @rt_num_eq(i64 %t2126, i64 584)
  br label %fixmerge877
fixmerge877:
  %t2158 = phi i64 [ %t2156, %fixfast875 ], [ %t2157, %fixslow876 ]
  br label %merge874
merge874:
  %t2159 = phi i64 [ %t2150, %then872 ], [ %t2158, %fixmerge877 ]
  %t2160 = icmp ne i64 %t2159, 1
  br i1 %t2160, label %then878, label %else879
then878:
  ret i64 16
else879:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-scan-prefixes"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2164 = icmp eq i64 %argc, 5
  br i1 %t2164, label %argok881, label %arityerr880
arityerr880:
  call void @rt_arity_error(i64 5, i64 %argc, ptr @.proc.165)
  unreachable
argok881:
  %t2165 = or i64 %a2, %a1
  %t2166 = and i64 %t2165, 7
  %t2167 = icmp eq i64 %t2166, 0
  br i1 %t2167, label %fixfast882, label %fixslow883
fixfast882:
  %t2168 = icmp slt i64 %a2, %a1
  %t2169 = select i1 %t2168, i64 257, i64 1
  br label %fixmerge884
fixslow883:
  %t2170 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge884
fixmerge884:
  %t2171 = phi i64 [ %t2169, %fixfast882 ], [ %t2170, %fixslow883 ]
  %t2172 = icmp ne i64 %t2171, 1
  br i1 %t2172, label %then885, label %else886
then885:
  %t2173 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t2174 = call i64 @rt_char_to_integer(i64 %t2173)
  %t2175 = or i64 %t2174, 280
  %t2176 = and i64 %t2175, 7
  %t2177 = icmp eq i64 %t2176, 0
  br i1 %t2177, label %fixfast888, label %fixslow889
fixfast888:
  %t2178 = icmp eq i64 %t2174, 280
  %t2179 = select i1 %t2178, i64 257, i64 1
  br label %fixmerge890
fixslow889:
  %t2180 = call i64 @rt_num_eq(i64 %t2174, i64 280)
  br label %fixmerge890
fixmerge890:
  %t2181 = phi i64 [ %t2179, %fixfast888 ], [ %t2180, %fixslow889 ]
  br label %merge887
else886:
  br label %merge887
merge887:
  %t2182 = phi i64 [ %t2181, %fixmerge890 ], [ 1, %else886 ]
  %t2183 = icmp ne i64 %t2182, 1
  br i1 %t2183, label %then891, label %else892
then891:
  %t2184 = or i64 %a2, 8
  %t2185 = and i64 %t2184, 7
  %t2186 = icmp eq i64 %t2185, 0
  br i1 %t2186, label %fixfast893, label %fixslow894
fixfast893:
  %t2187 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2188 = extractvalue {i64, i1} %t2187, 0
  %t2189 = extractvalue {i64, i1} %t2187, 1
  br i1 %t2189, label %fixslow894, label %fixmerge895
fixslow894:
  %t2190 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge895
fixmerge895:
  %t2191 = phi i64 [ %t2188, %fixfast893 ], [ %t2190, %fixslow894 ]
  %t2192 = or i64 %t2191, %a1
  %t2193 = and i64 %t2192, 7
  %t2194 = icmp eq i64 %t2193, 0
  br i1 %t2194, label %fixfast896, label %fixslow897
fixfast896:
  %t2195 = icmp slt i64 %t2191, %a1
  %t2196 = select i1 %t2195, i64 257, i64 1
  br label %fixmerge898
fixslow897:
  %t2197 = call i64 @rt_lt(i64 %t2191, i64 %a1)
  br label %fixmerge898
fixmerge898:
  %t2198 = phi i64 [ %t2196, %fixfast896 ], [ %t2197, %fixslow897 ]
  %t2199 = icmp ne i64 %t2198, 1
  br i1 %t2199, label %then899, label %else900
then899:
  %t2200 = or i64 %a2, 8
  %t2201 = and i64 %t2200, 7
  %t2202 = icmp eq i64 %t2201, 0
  br i1 %t2202, label %fixfast901, label %fixslow902
fixfast901:
  %t2203 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2204 = extractvalue {i64, i1} %t2203, 0
  %t2205 = extractvalue {i64, i1} %t2203, 1
  br i1 %t2205, label %fixslow902, label %fixmerge903
fixslow902:
  %t2206 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge903
fixmerge903:
  %t2207 = phi i64 [ %t2204, %fixfast901 ], [ %t2206, %fixslow902 ]
  %t2208 = call i64 @rt_string_ref(i64 %a0, i64 %t2207)
  %t2209 = load i64, ptr @"emit.internal:rd-radix-letter"
  call void @rt_check_callable(i64 %t2209)
  %t2210 = call fastcc i64 @"emit.internal:code:rd-radix-letter"(i64 %t2209, i64 1, i64 %t2208, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2211 = icmp ne i64 %t2210, 1
  br i1 %t2211, label %then904, label %else905
then904:
  %t2212 = icmp ne i64 %a3, 1
  br i1 %t2212, label %then906, label %else907
then906:
  ret i64 1
else907:
  %t2213 = or i64 %a2, 16
  %t2214 = and i64 %t2213, 7
  %t2215 = icmp eq i64 %t2214, 0
  br i1 %t2215, label %fixfast908, label %fixslow909
fixfast908:
  %t2216 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t2217 = extractvalue {i64, i1} %t2216, 0
  %t2218 = extractvalue {i64, i1} %t2216, 1
  br i1 %t2218, label %fixslow909, label %fixmerge910
fixslow909:
  %t2219 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge910
fixmerge910:
  %t2220 = phi i64 [ %t2217, %fixfast908 ], [ %t2219, %fixslow909 ]
  %t2221 = load i64, ptr @"emit.internal:rd-scan-prefixes"
  call void @rt_check_callable(i64 %t2221)
  %t2222 = musttail call fastcc i64 @"emit.internal:code:rd-scan-prefixes"(i64 %t2221, i64 5, i64 %a0, i64 %a1, i64 %t2220, i64 %t2210, i64 %a4, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2222
else905:
  %t2223 = or i64 %a2, 8
  %t2224 = and i64 %t2223, 7
  %t2225 = icmp eq i64 %t2224, 0
  br i1 %t2225, label %fixfast911, label %fixslow912
fixfast911:
  %t2226 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2227 = extractvalue {i64, i1} %t2226, 0
  %t2228 = extractvalue {i64, i1} %t2226, 1
  br i1 %t2228, label %fixslow912, label %fixmerge913
fixslow912:
  %t2229 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge913
fixmerge913:
  %t2230 = phi i64 [ %t2227, %fixfast911 ], [ %t2229, %fixslow912 ]
  %t2231 = call i64 @rt_string_ref(i64 %a0, i64 %t2230)
  %t2232 = load i64, ptr @"emit.internal:rd-exactness-letter"
  call void @rt_check_callable(i64 %t2232)
  %t2233 = call fastcc i64 @"emit.internal:code:rd-exactness-letter"(i64 %t2232, i64 1, i64 %t2231, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2234 = icmp ne i64 %t2233, 1
  br i1 %t2234, label %then914, label %else915
then914:
  %t2235 = icmp ne i64 %a4, 1
  br i1 %t2235, label %then916, label %else917
then916:
  ret i64 1
else917:
  %t2236 = or i64 %a2, 16
  %t2237 = and i64 %t2236, 7
  %t2238 = icmp eq i64 %t2237, 0
  br i1 %t2238, label %fixfast918, label %fixslow919
fixfast918:
  %t2239 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t2240 = extractvalue {i64, i1} %t2239, 0
  %t2241 = extractvalue {i64, i1} %t2239, 1
  br i1 %t2241, label %fixslow919, label %fixmerge920
fixslow919:
  %t2242 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge920
fixmerge920:
  %t2243 = phi i64 [ %t2240, %fixfast918 ], [ %t2242, %fixslow919 ]
  %t2244 = load i64, ptr @"emit.internal:rd-scan-prefixes"
  call void @rt_check_callable(i64 %t2244)
  %t2245 = musttail call fastcc i64 @"emit.internal:code:rd-scan-prefixes"(i64 %t2244, i64 5, i64 %a0, i64 %a1, i64 %t2243, i64 %a3, i64 %t2233, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2245
else915:
  ret i64 1
else900:
  ret i64 1
else892:
  %t2246 = call i64 @rt_cons(i64 %a4, i64 %a2)
  %t2247 = call i64 @rt_cons(i64 %a3, i64 %t2246)
  ret i64 %t2247
}

define fastcc i64 @"emit.internal:code:rd-radix-scan"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2251 = icmp eq i64 %argc, 4
  br i1 %t2251, label %argok922, label %arityerr921
arityerr921:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.167)
  unreachable
argok922:
  %t2252 = or i64 %a2, %a1
  %t2253 = and i64 %t2252, 7
  %t2254 = icmp eq i64 %t2253, 0
  br i1 %t2254, label %fixfast923, label %fixslow924
fixfast923:
  %t2255 = icmp slt i64 %a2, %a1
  %t2256 = select i1 %t2255, i64 257, i64 1
  br label %fixmerge925
fixslow924:
  %t2257 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge925
fixmerge925:
  %t2258 = phi i64 [ %t2256, %fixfast923 ], [ %t2257, %fixslow924 ]
  %t2259 = icmp ne i64 %t2258, 1
  br i1 %t2259, label %then926, label %else927
then926:
  %t2260 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t2261 = load i64, ptr @"emit.internal:%digit-in-radix"
  call void @rt_check_callable(i64 %t2261)
  %t2262 = call fastcc i64 @"emit.internal:code:%digit-in-radix"(i64 %t2261, i64 2, i64 %t2260, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge928
else927:
  br label %merge928
merge928:
  %t2263 = phi i64 [ %t2262, %then926 ], [ 1, %else927 ]
  %t2264 = icmp ne i64 %t2263, 1
  br i1 %t2264, label %then929, label %else930
then929:
  %t2265 = or i64 %a2, 8
  %t2266 = and i64 %t2265, 7
  %t2267 = icmp eq i64 %t2266, 0
  br i1 %t2267, label %fixfast931, label %fixslow932
fixfast931:
  %t2268 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2269 = extractvalue {i64, i1} %t2268, 0
  %t2270 = extractvalue {i64, i1} %t2268, 1
  br i1 %t2270, label %fixslow932, label %fixmerge933
fixslow932:
  %t2271 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge933
fixmerge933:
  %t2272 = phi i64 [ %t2269, %fixfast931 ], [ %t2271, %fixslow932 ]
  %t2273 = load i64, ptr @"emit.internal:rd-radix-scan"
  call void @rt_check_callable(i64 %t2273)
  %t2274 = musttail call fastcc i64 @"emit.internal:code:rd-radix-scan"(i64 %t2273, i64 4, i64 %a0, i64 %a1, i64 %t2272, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2274
else930:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-rational-body?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2278 = icmp eq i64 %argc, 4
  br i1 %t2278, label %argok935, label %arityerr934
arityerr934:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.169)
  unreachable
argok935:
  %t2279 = or i64 %a2, %a1
  %t2280 = and i64 %t2279, 7
  %t2281 = icmp eq i64 %t2280, 0
  br i1 %t2281, label %fixfast936, label %fixslow937
fixfast936:
  %t2282 = icmp slt i64 %a2, %a1
  %t2283 = select i1 %t2282, i64 257, i64 1
  br label %fixmerge938
fixslow937:
  %t2284 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge938
fixmerge938:
  %t2285 = phi i64 [ %t2283, %fixfast936 ], [ %t2284, %fixslow937 ]
  %t2286 = icmp ne i64 %t2285, 1
  br i1 %t2286, label %then939, label %else940
then939:
  %t2287 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t2288 = load i64, ptr @"emit.internal:rd-sign-char?"
  call void @rt_check_callable(i64 %t2288)
  %t2289 = call fastcc i64 @"emit.internal:code:rd-sign-char?"(i64 %t2288, i64 1, i64 %t2287, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge941
else940:
  br label %merge941
merge941:
  %t2290 = phi i64 [ %t2289, %then939 ], [ 1, %else940 ]
  %t2291 = icmp ne i64 %t2290, 1
  br i1 %t2291, label %then942, label %else943
then942:
  %t2292 = or i64 %a2, 8
  %t2293 = and i64 %t2292, 7
  %t2294 = icmp eq i64 %t2293, 0
  br i1 %t2294, label %fixfast945, label %fixslow946
fixfast945:
  %t2295 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2296 = extractvalue {i64, i1} %t2295, 0
  %t2297 = extractvalue {i64, i1} %t2295, 1
  br i1 %t2297, label %fixslow946, label %fixmerge947
fixslow946:
  %t2298 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge947
fixmerge947:
  %t2299 = phi i64 [ %t2296, %fixfast945 ], [ %t2298, %fixslow946 ]
  br label %merge944
else943:
  br label %merge944
merge944:
  %t2300 = phi i64 [ %t2299, %fixmerge947 ], [ %a2, %else943 ]
  %t2301 = load i64, ptr @"emit.internal:rd-radix-scan"
  call void @rt_check_callable(i64 %t2301)
  %t2302 = call fastcc i64 @"emit.internal:code:rd-radix-scan"(i64 %t2301, i64 4, i64 %a0, i64 %a1, i64 %t2300, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2303 = or i64 %t2300, %t2302
  %t2304 = and i64 %t2303, 7
  %t2305 = icmp eq i64 %t2304, 0
  br i1 %t2305, label %fixfast948, label %fixslow949
fixfast948:
  %t2306 = icmp slt i64 %t2300, %t2302
  %t2307 = select i1 %t2306, i64 257, i64 1
  br label %fixmerge950
fixslow949:
  %t2308 = call i64 @rt_lt(i64 %t2300, i64 %t2302)
  br label %fixmerge950
fixmerge950:
  %t2309 = phi i64 [ %t2307, %fixfast948 ], [ %t2308, %fixslow949 ]
  %t2310 = icmp ne i64 %t2309, 1
  br i1 %t2310, label %then951, label %else952
then951:
  %t2311 = or i64 %t2302, %a1
  %t2312 = and i64 %t2311, 7
  %t2313 = icmp eq i64 %t2312, 0
  br i1 %t2313, label %fixfast953, label %fixslow954
fixfast953:
  %t2314 = icmp slt i64 %t2302, %a1
  %t2315 = select i1 %t2314, i64 257, i64 1
  br label %fixmerge955
fixslow954:
  %t2316 = call i64 @rt_lt(i64 %t2302, i64 %a1)
  br label %fixmerge955
fixmerge955:
  %t2317 = phi i64 [ %t2315, %fixfast953 ], [ %t2316, %fixslow954 ]
  %t2318 = icmp ne i64 %t2317, 1
  br i1 %t2318, label %then956, label %else957
then956:
  %t2319 = call i64 @rt_string_ref(i64 %a0, i64 %t2302)
  %t2320 = call i64 @rt_char_to_integer(i64 %t2319)
  %t2321 = or i64 %t2320, 376
  %t2322 = and i64 %t2321, 7
  %t2323 = icmp eq i64 %t2322, 0
  br i1 %t2323, label %fixfast958, label %fixslow959
fixfast958:
  %t2324 = icmp eq i64 %t2320, 376
  %t2325 = select i1 %t2324, i64 257, i64 1
  br label %fixmerge960
fixslow959:
  %t2326 = call i64 @rt_num_eq(i64 %t2320, i64 376)
  br label %fixmerge960
fixmerge960:
  %t2327 = phi i64 [ %t2325, %fixfast958 ], [ %t2326, %fixslow959 ]
  %t2328 = icmp ne i64 %t2327, 1
  br i1 %t2328, label %then961, label %else962
then961:
  %t2329 = or i64 %t2302, 8
  %t2330 = and i64 %t2329, 7
  %t2331 = icmp eq i64 %t2330, 0
  br i1 %t2331, label %fixfast963, label %fixslow964
fixfast963:
  %t2332 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2302, i64 8)
  %t2333 = extractvalue {i64, i1} %t2332, 0
  %t2334 = extractvalue {i64, i1} %t2332, 1
  br i1 %t2334, label %fixslow964, label %fixmerge965
fixslow964:
  %t2335 = call i64 @rt_add(i64 %t2302, i64 8)
  br label %fixmerge965
fixmerge965:
  %t2336 = phi i64 [ %t2333, %fixfast963 ], [ %t2335, %fixslow964 ]
  %t2337 = load i64, ptr @"emit.internal:rd-radix-scan"
  call void @rt_check_callable(i64 %t2337)
  %t2338 = call fastcc i64 @"emit.internal:code:rd-radix-scan"(i64 %t2337, i64 4, i64 %a0, i64 %a1, i64 %t2336, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2339 = or i64 %t2302, 8
  %t2340 = and i64 %t2339, 7
  %t2341 = icmp eq i64 %t2340, 0
  br i1 %t2341, label %fixfast966, label %fixslow967
fixfast966:
  %t2342 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2302, i64 8)
  %t2343 = extractvalue {i64, i1} %t2342, 0
  %t2344 = extractvalue {i64, i1} %t2342, 1
  br i1 %t2344, label %fixslow967, label %fixmerge968
fixslow967:
  %t2345 = call i64 @rt_add(i64 %t2302, i64 8)
  br label %fixmerge968
fixmerge968:
  %t2346 = phi i64 [ %t2343, %fixfast966 ], [ %t2345, %fixslow967 ]
  %t2347 = or i64 %t2346, %t2338
  %t2348 = and i64 %t2347, 7
  %t2349 = icmp eq i64 %t2348, 0
  br i1 %t2349, label %fixfast969, label %fixslow970
fixfast969:
  %t2350 = icmp slt i64 %t2346, %t2338
  %t2351 = select i1 %t2350, i64 257, i64 1
  br label %fixmerge971
fixslow970:
  %t2352 = call i64 @rt_lt(i64 %t2346, i64 %t2338)
  br label %fixmerge971
fixmerge971:
  %t2353 = phi i64 [ %t2351, %fixfast969 ], [ %t2352, %fixslow970 ]
  %t2354 = icmp ne i64 %t2353, 1
  br i1 %t2354, label %then972, label %else973
then972:
  %t2355 = or i64 %t2338, %a1
  %t2356 = and i64 %t2355, 7
  %t2357 = icmp eq i64 %t2356, 0
  br i1 %t2357, label %fixfast974, label %fixslow975
fixfast974:
  %t2358 = icmp eq i64 %t2338, %a1
  %t2359 = select i1 %t2358, i64 257, i64 1
  br label %fixmerge976
fixslow975:
  %t2360 = call i64 @rt_num_eq(i64 %t2338, i64 %a1)
  br label %fixmerge976
fixmerge976:
  %t2361 = phi i64 [ %t2359, %fixfast974 ], [ %t2360, %fixslow975 ]
  ret i64 %t2361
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
  %t2365 = icmp eq i64 %argc, 2
  br i1 %t2365, label %argok978, label %arityerr977
arityerr977:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.171)
  unreachable
argok978:
  %t2366 = call i64 @rt_not(i64 %a1)
  %t2367 = icmp ne i64 %t2366, 1
  br i1 %t2367, label %then979, label %else980
then979:
  ret i64 %a0
else980:
  %t2368 = or i64 %a1, 16
  %t2369 = and i64 %t2368, 7
  %t2370 = icmp eq i64 %t2369, 0
  br i1 %t2370, label %fixfast981, label %fixslow982
fixfast981:
  %t2371 = icmp eq i64 %a1, 16
  %t2372 = select i1 %t2371, i64 257, i64 1
  br label %fixmerge983
fixslow982:
  %t2373 = call i64 @rt_num_eq(i64 %a1, i64 16)
  br label %fixmerge983
fixmerge983:
  %t2374 = phi i64 [ %t2372, %fixfast981 ], [ %t2373, %fixslow982 ]
  %t2375 = icmp ne i64 %t2374, 1
  br i1 %t2375, label %then984, label %else985
then984:
  %t2376 = call i64 @rt_exact_to_inexact(i64 %a0)
  ret i64 %t2376
else985:
  %t2377 = call i64 @rt_exact_p(i64 %a0)
  %t2378 = icmp ne i64 %t2377, 1
  br i1 %t2378, label %then986, label %else987
then986:
  ret i64 %a0
else987:
  %t2379 = call i64 @rt_flo_truncate(i64 %a0)
  %t2380 = or i64 %a0, %t2379
  %t2381 = and i64 %t2380, 7
  %t2382 = icmp eq i64 %t2381, 0
  br i1 %t2382, label %fixfast988, label %fixslow989
fixfast988:
  %t2383 = icmp eq i64 %a0, %t2379
  %t2384 = select i1 %t2383, i64 257, i64 1
  br label %fixmerge990
fixslow989:
  %t2385 = call i64 @rt_num_eq(i64 %a0, i64 %t2379)
  br label %fixmerge990
fixmerge990:
  %t2386 = phi i64 [ %t2384, %fixfast988 ], [ %t2385, %fixslow989 ]
  %t2387 = icmp ne i64 %t2386, 1
  br i1 %t2387, label %then991, label %else992
then991:
  %t2388 = call i64 @rt_inexact_to_exact(i64 %a0)
  ret i64 %t2388
else992:
  %t2389 = load i64, ptr @.sym.slot.173
  %t2390 = icmp eq i64 %t2389, 0
  br i1 %t2390, label %intern993, label %interned994
intern993:
  %t2391 = call i64 @rt_intern(ptr @.str.sym.172)
  store i64 %t2391, ptr @.sym.slot.173
  br label %interned994
interned994:
  %t2392 = phi i64 [ %t2389, %else992 ], [ %t2391, %intern993 ]
  ret i64 %t2392
}

define fastcc i64 @"emit.internal:code:rd-body-number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2396 = icmp eq i64 %argc, 3
  br i1 %t2396, label %argok996, label %arityerr995
arityerr995:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.175)
  unreachable
argok996:
  %t2397 = or i64 %a1, 80
  %t2398 = and i64 %t2397, 7
  %t2399 = icmp eq i64 %t2398, 0
  br i1 %t2399, label %fixfast997, label %fixslow998
fixfast997:
  %t2400 = icmp eq i64 %a1, 80
  %t2401 = select i1 %t2400, i64 257, i64 1
  br label %fixmerge999
fixslow998:
  %t2402 = call i64 @rt_num_eq(i64 %a1, i64 80)
  br label %fixmerge999
fixmerge999:
  %t2403 = phi i64 [ %t2401, %fixfast997 ], [ %t2402, %fixslow998 ]
  %t2404 = icmp ne i64 %t2403, 1
  br i1 %t2404, label %then1000, label %else1001
then1000:
  %t2405 = load i64, ptr @"emit.internal:rd-numeric?"
  call void @rt_check_callable(i64 %t2405)
  %t2406 = call fastcc i64 @"emit.internal:code:rd-numeric?"(i64 %t2405, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2407 = icmp ne i64 %t2406, 1
  br i1 %t2407, label %then1002, label %else1003
then1002:
  %t2408 = load i64, ptr @"emit.internal:rd-parse-int"
  call void @rt_check_callable(i64 %t2408)
  %t2409 = call fastcc i64 @"emit.internal:code:rd-parse-int"(i64 %t2408, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2410 = load i64, ptr @"emit.internal:rd-exactness-apply"
  call void @rt_check_callable(i64 %t2410)
  %t2411 = musttail call fastcc i64 @"emit.internal:code:rd-exactness-apply"(i64 %t2410, i64 2, i64 %t2409, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2411
else1003:
  %t2412 = load i64, ptr @"emit.internal:rd-flonum?"
  call void @rt_check_callable(i64 %t2412)
  %t2413 = call fastcc i64 @"emit.internal:code:rd-flonum?"(i64 %t2412, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2414 = icmp ne i64 %t2413, 1
  br i1 %t2414, label %then1004, label %else1005
then1004:
  %t2415 = call i64 @rt_string_to_flonum(i64 %a0)
  %t2416 = load i64, ptr @"emit.internal:rd-exactness-apply"
  call void @rt_check_callable(i64 %t2416)
  %t2417 = musttail call fastcc i64 @"emit.internal:code:rd-exactness-apply"(i64 %t2416, i64 2, i64 %t2415, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2417
else1005:
  %t2418 = load i64, ptr @"emit.internal:rd-nonfinite"
  call void @rt_check_callable(i64 %t2418)
  %t2419 = call fastcc i64 @"emit.internal:code:rd-nonfinite"(i64 %t2418, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2420 = call i64 @rt_not(i64 %t2419)
  %t2421 = icmp ne i64 %t2420, 1
  br i1 %t2421, label %then1006, label %else1007
then1006:
  %t2422 = load i64, ptr @.sym.slot.177
  %t2423 = icmp eq i64 %t2422, 0
  br i1 %t2423, label %intern1008, label %interned1009
intern1008:
  %t2424 = call i64 @rt_intern(ptr @.str.sym.176)
  store i64 %t2424, ptr @.sym.slot.177
  br label %interned1009
interned1009:
  %t2425 = phi i64 [ %t2422, %then1006 ], [ %t2424, %intern1008 ]
  ret i64 %t2425
else1007:
  %t2426 = icmp ne i64 %a2, 1
  br i1 %t2426, label %then1010, label %else1011
then1010:
  %t2427 = or i64 %a2, 8
  %t2428 = and i64 %t2427, 7
  %t2429 = icmp eq i64 %t2428, 0
  br i1 %t2429, label %fixfast1013, label %fixslow1014
fixfast1013:
  %t2430 = icmp eq i64 %a2, 8
  %t2431 = select i1 %t2430, i64 257, i64 1
  br label %fixmerge1015
fixslow1014:
  %t2432 = call i64 @rt_num_eq(i64 %a2, i64 8)
  br label %fixmerge1015
fixmerge1015:
  %t2433 = phi i64 [ %t2431, %fixfast1013 ], [ %t2432, %fixslow1014 ]
  br label %merge1012
else1011:
  br label %merge1012
merge1012:
  %t2434 = phi i64 [ %t2433, %fixmerge1015 ], [ 1, %else1011 ]
  %t2435 = icmp ne i64 %t2434, 1
  br i1 %t2435, label %then1016, label %else1017
then1016:
  %t2436 = load i64, ptr @.sym.slot.179
  %t2437 = icmp eq i64 %t2436, 0
  br i1 %t2437, label %intern1018, label %interned1019
intern1018:
  %t2438 = call i64 @rt_intern(ptr @.str.sym.178)
  store i64 %t2438, ptr @.sym.slot.179
  br label %interned1019
interned1019:
  %t2439 = phi i64 [ %t2436, %then1016 ], [ %t2438, %intern1018 ]
  ret i64 %t2439
else1017:
  %t2440 = load i64, ptr @"emit.internal:rd-exactness-apply"
  call void @rt_check_callable(i64 %t2440)
  %t2441 = musttail call fastcc i64 @"emit.internal:code:rd-exactness-apply"(i64 %t2440, i64 2, i64 %t2419, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2441
else1001:
  %t2442 = load i64, ptr @"emit.internal:%string->int"
  call void @rt_check_callable(i64 %t2442)
  %t2443 = call fastcc i64 @"emit.internal:code:%string->int"(i64 %t2442, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2444 = icmp ne i64 %t2443, 1
  br i1 %t2444, label %then1020, label %else1021
then1020:
  %t2445 = load i64, ptr @"emit.internal:rd-exactness-apply"
  call void @rt_check_callable(i64 %t2445)
  %t2446 = musttail call fastcc i64 @"emit.internal:code:rd-exactness-apply"(i64 %t2445, i64 2, i64 %t2443, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2446
else1021:
  %t2447 = load i64, ptr @.sym.slot.177
  %t2448 = icmp eq i64 %t2447, 0
  br i1 %t2448, label %intern1022, label %interned1023
intern1022:
  %t2449 = call i64 @rt_intern(ptr @.str.sym.176)
  store i64 %t2449, ptr @.sym.slot.177
  br label %interned1023
interned1023:
  %t2450 = phi i64 [ %t2447, %else1021 ], [ %t2449, %intern1022 ]
  ret i64 %t2450
}

define fastcc i64 @"emit.internal:code:rd-number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2454 = icmp eq i64 %argc, 2
  br i1 %t2454, label %argok1025, label %arityerr1024
arityerr1024:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.181)
  unreachable
argok1025:
  %t2455 = call i64 @rt_string_length(i64 %a0)
  %t2456 = or i64 0, %t2455
  %t2457 = and i64 %t2456, 7
  %t2458 = icmp eq i64 %t2457, 0
  br i1 %t2458, label %fixfast1026, label %fixslow1027
fixfast1026:
  %t2459 = icmp slt i64 0, %t2455
  %t2460 = select i1 %t2459, i64 257, i64 1
  br label %fixmerge1028
fixslow1027:
  %t2461 = call i64 @rt_lt(i64 0, i64 %t2455)
  br label %fixmerge1028
fixmerge1028:
  %t2462 = phi i64 [ %t2460, %fixfast1026 ], [ %t2461, %fixslow1027 ]
  %t2463 = icmp ne i64 %t2462, 1
  br i1 %t2463, label %then1029, label %else1030
then1029:
  %t2464 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t2465 = call i64 @rt_char_to_integer(i64 %t2464)
  %t2466 = or i64 %t2465, 280
  %t2467 = and i64 %t2466, 7
  %t2468 = icmp eq i64 %t2467, 0
  br i1 %t2468, label %fixfast1032, label %fixslow1033
fixfast1032:
  %t2469 = icmp eq i64 %t2465, 280
  %t2470 = select i1 %t2469, i64 257, i64 1
  br label %fixmerge1034
fixslow1033:
  %t2471 = call i64 @rt_num_eq(i64 %t2465, i64 280)
  br label %fixmerge1034
fixmerge1034:
  %t2472 = phi i64 [ %t2470, %fixfast1032 ], [ %t2471, %fixslow1033 ]
  br label %merge1031
else1030:
  br label %merge1031
merge1031:
  %t2473 = phi i64 [ %t2472, %fixmerge1034 ], [ 1, %else1030 ]
  %t2474 = icmp ne i64 %t2473, 1
  br i1 %t2474, label %then1035, label %else1036
then1035:
  %t2475 = load i64, ptr @"emit.internal:rd-scan-prefixes"
  call void @rt_check_callable(i64 %t2475)
  %t2476 = call fastcc i64 @"emit.internal:code:rd-scan-prefixes"(i64 %t2475, i64 5, i64 %a0, i64 %t2455, i64 0, i64 1, i64 1, i64 0, i64 0, i64 0, ptr null)
  %t2477 = call i64 @rt_not(i64 %t2476)
  %t2478 = icmp ne i64 %t2477, 1
  br i1 %t2478, label %then1037, label %else1038
then1037:
  %t2479 = load i64, ptr @.sym.slot.179
  %t2480 = icmp eq i64 %t2479, 0
  br i1 %t2480, label %intern1039, label %interned1040
intern1039:
  %t2481 = call i64 @rt_intern(ptr @.str.sym.178)
  store i64 %t2481, ptr @.sym.slot.179
  br label %interned1040
interned1040:
  %t2482 = phi i64 [ %t2479, %then1037 ], [ %t2481, %intern1039 ]
  ret i64 %t2482
else1038:
  %t2483 = call i64 @rt_car(i64 %t2476)
  %t2484 = icmp ne i64 %t2483, 1
  br i1 %t2484, label %then1041, label %else1042
then1041:
  %t2485 = call i64 @rt_car(i64 %t2476)
  br label %merge1043
else1042:
  br label %merge1043
merge1043:
  %t2486 = phi i64 [ %t2485, %then1041 ], [ %a1, %else1042 ]
  %t2487 = load i64, ptr @"emit.internal:cadr"
  call void @rt_check_callable(i64 %t2487)
  %t2488 = call fastcc i64 @"emit.internal:code:cadr"(i64 %t2487, i64 1, i64 %t2476, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2489 = load i64, ptr @"emit.internal:cddr"
  call void @rt_check_callable(i64 %t2489)
  %t2490 = call fastcc i64 @"emit.internal:code:cddr"(i64 %t2489, i64 1, i64 %t2476, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2491 = call i64 @rt_substring(i64 %a0, i64 %t2490, i64 %t2455)
  %t2492 = load i64, ptr @"emit.internal:rd-body-number"
  call void @rt_check_callable(i64 %t2492)
  %t2493 = call fastcc i64 @"emit.internal:code:rd-body-number"(i64 %t2492, i64 3, i64 %t2491, i64 %t2486, i64 %t2488, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2494 = load i64, ptr @.sym.slot.177
  %t2495 = icmp eq i64 %t2494, 0
  br i1 %t2495, label %intern1044, label %interned1045
intern1044:
  %t2496 = call i64 @rt_intern(ptr @.str.sym.176)
  store i64 %t2496, ptr @.sym.slot.177
  br label %interned1045
interned1045:
  %t2497 = phi i64 [ %t2494, %merge1043 ], [ %t2496, %intern1044 ]
  %t2498 = call i64 @rt_eq_p(i64 %t2493, i64 %t2497)
  %t2499 = icmp ne i64 %t2498, 1
  br i1 %t2499, label %then1046, label %else1047
then1046:
  %t2500 = load i64, ptr @"emit.internal:rd-rational-body?"
  call void @rt_check_callable(i64 %t2500)
  %t2501 = call fastcc i64 @"emit.internal:code:rd-rational-body?"(i64 %t2500, i64 4, i64 %a0, i64 %t2455, i64 %t2490, i64 %t2486, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2502 = icmp ne i64 %t2501, 1
  br i1 %t2502, label %then1048, label %else1049
then1048:
  %t2503 = load i64, ptr @.sym.slot.173
  %t2504 = icmp eq i64 %t2503, 0
  br i1 %t2504, label %intern1050, label %interned1051
intern1050:
  %t2505 = call i64 @rt_intern(ptr @.str.sym.172)
  store i64 %t2505, ptr @.sym.slot.173
  br label %interned1051
interned1051:
  %t2506 = phi i64 [ %t2503, %then1048 ], [ %t2505, %intern1050 ]
  ret i64 %t2506
else1049:
  %t2507 = load i64, ptr @.sym.slot.179
  %t2508 = icmp eq i64 %t2507, 0
  br i1 %t2508, label %intern1052, label %interned1053
intern1052:
  %t2509 = call i64 @rt_intern(ptr @.str.sym.178)
  store i64 %t2509, ptr @.sym.slot.179
  br label %interned1053
interned1053:
  %t2510 = phi i64 [ %t2507, %else1049 ], [ %t2509, %intern1052 ]
  ret i64 %t2510
else1047:
  ret i64 %t2493
else1036:
  %t2511 = or i64 %a1, 80
  %t2512 = and i64 %t2511, 7
  %t2513 = icmp eq i64 %t2512, 0
  br i1 %t2513, label %fixfast1054, label %fixslow1055
fixfast1054:
  %t2514 = icmp eq i64 %a1, 80
  %t2515 = select i1 %t2514, i64 257, i64 1
  br label %fixmerge1056
fixslow1055:
  %t2516 = call i64 @rt_num_eq(i64 %a1, i64 80)
  br label %fixmerge1056
fixmerge1056:
  %t2517 = phi i64 [ %t2515, %fixfast1054 ], [ %t2516, %fixslow1055 ]
  %t2518 = icmp ne i64 %t2517, 1
  br i1 %t2518, label %then1057, label %else1058
then1057:
  %t2519 = or i64 0, %t2455
  %t2520 = and i64 %t2519, 7
  %t2521 = icmp eq i64 %t2520, 0
  br i1 %t2521, label %fixfast1060, label %fixslow1061
fixfast1060:
  %t2522 = icmp slt i64 0, %t2455
  %t2523 = select i1 %t2522, i64 257, i64 1
  br label %fixmerge1062
fixslow1061:
  %t2524 = call i64 @rt_lt(i64 0, i64 %t2455)
  br label %fixmerge1062
fixmerge1062:
  %t2525 = phi i64 [ %t2523, %fixfast1060 ], [ %t2524, %fixslow1061 ]
  %t2526 = icmp ne i64 %t2525, 1
  br i1 %t2526, label %then1063, label %else1064
then1063:
  %t2527 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t2528 = load i64, ptr @"emit.internal:rd-number-start?"
  call void @rt_check_callable(i64 %t2528)
  %t2529 = call fastcc i64 @"emit.internal:code:rd-number-start?"(i64 %t2528, i64 1, i64 %t2527, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2530 = call i64 @rt_not(i64 %t2529)
  br label %merge1065
else1064:
  br label %merge1065
merge1065:
  %t2531 = phi i64 [ %t2530, %then1063 ], [ 1, %else1064 ]
  br label %merge1059
else1058:
  br label %merge1059
merge1059:
  %t2532 = phi i64 [ %t2531, %merge1065 ], [ 1, %else1058 ]
  %t2533 = icmp ne i64 %t2532, 1
  br i1 %t2533, label %then1066, label %else1067
then1066:
  %t2534 = load i64, ptr @.sym.slot.177
  %t2535 = icmp eq i64 %t2534, 0
  br i1 %t2535, label %intern1068, label %interned1069
intern1068:
  %t2536 = call i64 @rt_intern(ptr @.str.sym.176)
  store i64 %t2536, ptr @.sym.slot.177
  br label %interned1069
interned1069:
  %t2537 = phi i64 [ %t2534, %then1066 ], [ %t2536, %intern1068 ]
  ret i64 %t2537
else1067:
  %t2538 = load i64, ptr @"emit.internal:rd-body-number"
  call void @rt_check_callable(i64 %t2538)
  %t2539 = call fastcc i64 @"emit.internal:code:rd-body-number"(i64 %t2538, i64 3, i64 %a0, i64 %a1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2540 = load i64, ptr @.sym.slot.177
  %t2541 = icmp eq i64 %t2540, 0
  br i1 %t2541, label %intern1070, label %interned1071
intern1070:
  %t2542 = call i64 @rt_intern(ptr @.str.sym.176)
  store i64 %t2542, ptr @.sym.slot.177
  br label %interned1071
interned1071:
  %t2543 = phi i64 [ %t2540, %else1067 ], [ %t2542, %intern1070 ]
  %t2544 = call i64 @rt_eq_p(i64 %t2539, i64 %t2543)
  %t2545 = icmp ne i64 %t2544, 1
  br i1 %t2545, label %then1072, label %else1073
then1072:
  %t2546 = load i64, ptr @"emit.internal:rd-rational-body?"
  call void @rt_check_callable(i64 %t2546)
  %t2547 = call fastcc i64 @"emit.internal:code:rd-rational-body?"(i64 %t2546, i64 4, i64 %a0, i64 %t2455, i64 0, i64 %a1, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2548 = icmp ne i64 %t2547, 1
  br i1 %t2548, label %then1074, label %else1075
then1074:
  %t2549 = load i64, ptr @.sym.slot.173
  %t2550 = icmp eq i64 %t2549, 0
  br i1 %t2550, label %intern1076, label %interned1077
intern1076:
  %t2551 = call i64 @rt_intern(ptr @.str.sym.172)
  store i64 %t2551, ptr @.sym.slot.173
  br label %interned1077
interned1077:
  %t2552 = phi i64 [ %t2549, %then1074 ], [ %t2551, %intern1076 ]
  ret i64 %t2552
else1075:
  ret i64 %t2539
else1073:
  ret i64 %t2539
}

define fastcc i64 @"emit.internal:code:rd-number-start?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2556 = icmp eq i64 %argc, 1
  br i1 %t2556, label %argok1079, label %arityerr1078
arityerr1078:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.183)
  unreachable
argok1079:
  %t2557 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t2557)
  %t2558 = call fastcc i64 @"emit.internal:code:rd-digit?"(i64 %t2557, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2559 = icmp ne i64 %t2558, 1
  br i1 %t2559, label %then1080, label %else1081
then1080:
  ret i64 %t2558
else1081:
  %t2560 = call i64 @rt_char_to_integer(i64 %a0)
  %t2561 = or i64 %t2560, 344
  %t2562 = and i64 %t2561, 7
  %t2563 = icmp eq i64 %t2562, 0
  br i1 %t2563, label %fixfast1082, label %fixslow1083
fixfast1082:
  %t2564 = icmp eq i64 %t2560, 344
  %t2565 = select i1 %t2564, i64 257, i64 1
  br label %fixmerge1084
fixslow1083:
  %t2566 = call i64 @rt_num_eq(i64 %t2560, i64 344)
  br label %fixmerge1084
fixmerge1084:
  %t2567 = phi i64 [ %t2565, %fixfast1082 ], [ %t2566, %fixslow1083 ]
  %t2568 = icmp ne i64 %t2567, 1
  br i1 %t2568, label %then1085, label %else1086
then1085:
  ret i64 %t2567
else1086:
  %t2569 = or i64 %t2560, 360
  %t2570 = and i64 %t2569, 7
  %t2571 = icmp eq i64 %t2570, 0
  br i1 %t2571, label %fixfast1087, label %fixslow1088
fixfast1087:
  %t2572 = icmp eq i64 %t2560, 360
  %t2573 = select i1 %t2572, i64 257, i64 1
  br label %fixmerge1089
fixslow1088:
  %t2574 = call i64 @rt_num_eq(i64 %t2560, i64 360)
  br label %fixmerge1089
fixmerge1089:
  %t2575 = phi i64 [ %t2573, %fixfast1087 ], [ %t2574, %fixslow1088 ]
  %t2576 = icmp ne i64 %t2575, 1
  br i1 %t2576, label %then1090, label %else1091
then1090:
  ret i64 %t2575
else1091:
  %t2577 = or i64 %t2560, 368
  %t2578 = and i64 %t2577, 7
  %t2579 = icmp eq i64 %t2578, 0
  br i1 %t2579, label %fixfast1092, label %fixslow1093
fixfast1092:
  %t2580 = icmp eq i64 %t2560, 368
  %t2581 = select i1 %t2580, i64 257, i64 1
  br label %fixmerge1094
fixslow1093:
  %t2582 = call i64 @rt_num_eq(i64 %t2560, i64 368)
  br label %fixmerge1094
fixmerge1094:
  %t2583 = phi i64 [ %t2581, %fixfast1092 ], [ %t2582, %fixslow1093 ]
  ret i64 %t2583
}

define fastcc i64 @"emit.internal:code:rd-number-reason?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2587 = icmp eq i64 %argc, 1
  br i1 %t2587, label %argok1096, label %arityerr1095
arityerr1095:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.185)
  unreachable
argok1096:
  %t2588 = load i64, ptr @.sym.slot.173
  %t2589 = icmp eq i64 %t2588, 0
  br i1 %t2589, label %intern1097, label %interned1098
intern1097:
  %t2590 = call i64 @rt_intern(ptr @.str.sym.172)
  store i64 %t2590, ptr @.sym.slot.173
  br label %interned1098
interned1098:
  %t2591 = phi i64 [ %t2588, %argok1096 ], [ %t2590, %intern1097 ]
  %t2592 = call i64 @rt_eq_p(i64 %a0, i64 %t2591)
  %t2593 = icmp ne i64 %t2592, 1
  br i1 %t2593, label %then1099, label %else1100
then1099:
  ret i64 %t2592
else1100:
  %t2594 = load i64, ptr @.sym.slot.179
  %t2595 = icmp eq i64 %t2594, 0
  br i1 %t2595, label %intern1101, label %interned1102
intern1101:
  %t2596 = call i64 @rt_intern(ptr @.str.sym.178)
  store i64 %t2596, ptr @.sym.slot.179
  br label %interned1102
interned1102:
  %t2597 = phi i64 [ %t2594, %else1100 ], [ %t2596, %intern1101 ]
  %t2598 = call i64 @rt_eq_p(i64 %a0, i64 %t2597)
  ret i64 %t2598
}

define fastcc i64 @"emit.internal:code:rd-fold-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2602 = icmp eq i64 %argc, 1
  br i1 %t2602, label %argok1104, label %arityerr1103
arityerr1103:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.187)
  unreachable
argok1104:
  %t2603 = call i64 @rt_char_to_integer(i64 %a0)
  %t2604 = or i64 512, %t2603
  %t2605 = and i64 %t2604, 7
  %t2606 = icmp eq i64 %t2605, 0
  br i1 %t2606, label %fixfast1105, label %fixslow1106
fixfast1105:
  %t2607 = icmp slt i64 512, %t2603
  %t2608 = select i1 %t2607, i64 257, i64 1
  br label %fixmerge1107
fixslow1106:
  %t2609 = call i64 @rt_lt(i64 512, i64 %t2603)
  br label %fixmerge1107
fixmerge1107:
  %t2610 = phi i64 [ %t2608, %fixfast1105 ], [ %t2609, %fixslow1106 ]
  %t2611 = icmp ne i64 %t2610, 1
  br i1 %t2611, label %then1108, label %else1109
then1108:
  %t2612 = or i64 %t2603, 728
  %t2613 = and i64 %t2612, 7
  %t2614 = icmp eq i64 %t2613, 0
  br i1 %t2614, label %fixfast1111, label %fixslow1112
fixfast1111:
  %t2615 = icmp slt i64 %t2603, 728
  %t2616 = select i1 %t2615, i64 257, i64 1
  br label %fixmerge1113
fixslow1112:
  %t2617 = call i64 @rt_lt(i64 %t2603, i64 728)
  br label %fixmerge1113
fixmerge1113:
  %t2618 = phi i64 [ %t2616, %fixfast1111 ], [ %t2617, %fixslow1112 ]
  br label %merge1110
else1109:
  br label %merge1110
merge1110:
  %t2619 = phi i64 [ %t2618, %fixmerge1113 ], [ 1, %else1109 ]
  %t2620 = icmp ne i64 %t2619, 1
  br i1 %t2620, label %then1114, label %else1115
then1114:
  %t2621 = or i64 %t2603, 256
  %t2622 = and i64 %t2621, 7
  %t2623 = icmp eq i64 %t2622, 0
  br i1 %t2623, label %fixfast1116, label %fixslow1117
fixfast1116:
  %t2624 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2603, i64 256)
  %t2625 = extractvalue {i64, i1} %t2624, 0
  %t2626 = extractvalue {i64, i1} %t2624, 1
  br i1 %t2626, label %fixslow1117, label %fixmerge1118
fixslow1117:
  %t2627 = call i64 @rt_add(i64 %t2603, i64 256)
  br label %fixmerge1118
fixmerge1118:
  %t2628 = phi i64 [ %t2625, %fixfast1116 ], [ %t2627, %fixslow1117 ]
  %t2629 = call i64 @rt_integer_to_char(i64 %t2628)
  ret i64 %t2629
else1115:
  ret i64 %a0
}

define fastcc i64 @"emit.internal:code_1030"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2633 = icmp eq i64 %argc, 2
  br i1 %t2633, label %argok1120, label %arityerr1119
arityerr1119:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.189)
  unreachable
argok1120:
  %t2634 = and i64 %self, -8
  %t2635 = inttoptr i64 %t2634 to ptr
  %t2636 = getelementptr i64, ptr %t2635, i64 1
  %t2637 = load i64, ptr %t2636
  %t2638 = or i64 %a0, %t2637
  %t2639 = and i64 %t2638, 7
  %t2640 = icmp eq i64 %t2639, 0
  br i1 %t2640, label %fixfast1121, label %fixslow1122
fixfast1121:
  %t2641 = icmp eq i64 %a0, %t2637
  %t2642 = select i1 %t2641, i64 257, i64 1
  br label %fixmerge1123
fixslow1122:
  %t2643 = call i64 @rt_num_eq(i64 %a0, i64 %t2637)
  br label %fixmerge1123
fixmerge1123:
  %t2644 = phi i64 [ %t2642, %fixfast1121 ], [ %t2643, %fixslow1122 ]
  %t2645 = icmp ne i64 %t2644, 1
  br i1 %t2645, label %then1124, label %else1125
then1124:
  %t2646 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t2646)
  %t2647 = call fastcc i64 @"emit.internal:code:reverse"(i64 %t2646, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2648 = call i64 @rt_list_to_string(i64 %t2647)
  ret i64 %t2648
else1125:
  %t2649 = or i64 %a0, 8
  %t2650 = and i64 %t2649, 7
  %t2651 = icmp eq i64 %t2650, 0
  br i1 %t2651, label %fixfast1126, label %fixslow1127
fixfast1126:
  %t2652 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t2653 = extractvalue {i64, i1} %t2652, 0
  %t2654 = extractvalue {i64, i1} %t2652, 1
  br i1 %t2654, label %fixslow1127, label %fixmerge1128
fixslow1127:
  %t2655 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1128
fixmerge1128:
  %t2656 = phi i64 [ %t2653, %fixfast1126 ], [ %t2655, %fixslow1127 ]
  %t2657 = and i64 %self, -8
  %t2658 = inttoptr i64 %t2657 to ptr
  %t2659 = getelementptr i64, ptr %t2658, i64 3
  %t2660 = load i64, ptr %t2659
  %t2661 = call i64 @rt_string_ref(i64 %t2660, i64 %a0)
  %t2662 = load i64, ptr @"emit.internal:rd-fold-char"
  call void @rt_check_callable(i64 %t2662)
  %t2663 = call fastcc i64 @"emit.internal:code:rd-fold-char"(i64 %t2662, i64 1, i64 %t2661, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2664 = call i64 @rt_cons(i64 %t2663, i64 %a1)
  %t2665 = musttail call fastcc i64 @"emit.internal:code_1030"(i64 %self, i64 2, i64 %t2656, i64 %t2664, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2665
}

define fastcc i64 @"emit.internal:code:rd-fold-token"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2666 = icmp eq i64 %argc, 1
  br i1 %t2666, label %argok1130, label %arityerr1129
arityerr1129:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.191)
  unreachable
argok1130:
  %t2667 = call i64 @rt_string_length(i64 %a0)
  %t2668 = call ptr @rt_alloc_words(i64 4)
  %t2669 = ptrtoint ptr %t2668 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1030" to i64), ptr %t2668
  %t2670 = or i64 %t2669, 4
  %t2671 = getelementptr i64, ptr %t2668, i64 1
  store i64 %t2667, ptr %t2671
  %t2672 = getelementptr i64, ptr %t2668, i64 2
  store i64 %t2670, ptr %t2672
  %t2673 = getelementptr i64, ptr %t2668, i64 3
  store i64 %a0, ptr %t2673
  %t2674 = musttail call fastcc i64 @"emit.internal:code_1030"(i64 %t2670, i64 2, i64 0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2674
}

define fastcc i64 @"emit.internal:code:rd-atom"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2678 = icmp eq i64 %argc, 4
  br i1 %t2678, label %argok1132, label %arityerr1131
arityerr1131:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.193)
  unreachable
argok1132:
  %t2679 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t2679)
  %t2680 = call fastcc i64 @"emit.internal:code:rd-token-end"(i64 %t2679, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2681 = or i64 %a2, %t2680
  %t2682 = and i64 %t2681, 7
  %t2683 = icmp eq i64 %t2682, 0
  br i1 %t2683, label %fixfast1133, label %fixslow1134
fixfast1133:
  %t2684 = icmp eq i64 %a2, %t2680
  %t2685 = select i1 %t2684, i64 257, i64 1
  br label %fixmerge1135
fixslow1134:
  %t2686 = call i64 @rt_num_eq(i64 %a2, i64 %t2680)
  br label %fixmerge1135
fixmerge1135:
  %t2687 = phi i64 [ %t2685, %fixfast1133 ], [ %t2686, %fixslow1134 ]
  %t2688 = icmp ne i64 %t2687, 1
  br i1 %t2688, label %then1136, label %else1137
then1136:
  %t2689 = load i64, ptr @.sym.slot.195
  %t2690 = icmp eq i64 %t2689, 0
  br i1 %t2690, label %intern1138, label %interned1139
intern1138:
  %t2691 = call i64 @rt_intern(ptr @.str.sym.194)
  store i64 %t2691, ptr @.sym.slot.195
  br label %interned1139
interned1139:
  %t2692 = phi i64 [ %t2689, %then1136 ], [ %t2691, %intern1138 ]
  %t2693 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t2693)
  %t2694 = musttail call fastcc i64 @"emit.internal:code:rd-fail"(i64 %t2693, i64 2, i64 %t2692, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2694
else1137:
  %t2695 = load i64, ptr @"emit.internal:rd-latest"
  call void @rt_check_callable(i64 %t2695)
  %t2696 = call fastcc i64 @"emit.internal:code:rd-latest"(i64 %t2695, i64 2, i64 %a0, i64 %t2680, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2697 = call i64 @rt_substring(i64 %t2696, i64 %a2, i64 %t2680)
  %t2698 = load i64, ptr @"emit.internal:rd-number"
  call void @rt_check_callable(i64 %t2698)
  %t2699 = call fastcc i64 @"emit.internal:code:rd-number"(i64 %t2698, i64 2, i64 %t2697, i64 80, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2700 = load i64, ptr @.sym.slot.177
  %t2701 = icmp eq i64 %t2700, 0
  br i1 %t2701, label %intern1140, label %interned1141
intern1140:
  %t2702 = call i64 @rt_intern(ptr @.str.sym.176)
  store i64 %t2702, ptr @.sym.slot.177
  br label %interned1141
interned1141:
  %t2703 = phi i64 [ %t2700, %else1137 ], [ %t2702, %intern1140 ]
  %t2704 = call i64 @rt_eq_p(i64 %t2699, i64 %t2703)
  %t2705 = icmp ne i64 %t2704, 1
  br i1 %t2705, label %then1142, label %else1143
then1142:
  %t2706 = load i64, ptr @"emit.internal:rd-fold?"
  call void @rt_check_callable(i64 %t2706)
  %t2707 = call fastcc i64 @"emit.internal:code:rd-fold?"(i64 %t2706, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2708 = icmp ne i64 %t2707, 1
  br i1 %t2708, label %then1144, label %else1145
then1144:
  %t2709 = load i64, ptr @"emit.internal:rd-fold-token"
  call void @rt_check_callable(i64 %t2709)
  %t2710 = call fastcc i64 @"emit.internal:code:rd-fold-token"(i64 %t2709, i64 1, i64 %t2697, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1146
else1145:
  br label %merge1146
merge1146:
  %t2711 = phi i64 [ %t2710, %then1144 ], [ %t2697, %else1145 ]
  %t2712 = call i64 @rt_string_to_symbol(i64 %t2711)
  %t2713 = call i64 @rt_cons(i64 %t2712, i64 %t2680)
  ret i64 %t2713
else1143:
  %t2714 = load i64, ptr @"emit.internal:rd-number-reason?"
  call void @rt_check_callable(i64 %t2714)
  %t2715 = call fastcc i64 @"emit.internal:code:rd-number-reason?"(i64 %t2714, i64 1, i64 %t2699, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2716 = icmp ne i64 %t2715, 1
  br i1 %t2716, label %then1147, label %else1148
then1147:
  %t2717 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t2717)
  %t2718 = musttail call fastcc i64 @"emit.internal:code:rd-fail"(i64 %t2717, i64 2, i64 %t2699, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2718
else1148:
  %t2719 = call i64 @rt_cons(i64 %t2699, i64 %t2680)
  ret i64 %t2719
}

define fastcc i64 @"emit.internal:code:rd-token-at"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2723 = icmp eq i64 %argc, 3
  br i1 %t2723, label %argok1150, label %arityerr1149
arityerr1149:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.197)
  unreachable
argok1150:
  %t2724 = or i64 0, %a2
  %t2725 = and i64 %t2724, 7
  %t2726 = icmp eq i64 %t2725, 0
  br i1 %t2726, label %fixfast1151, label %fixslow1152
fixfast1151:
  %t2727 = icmp slt i64 0, %a2
  %t2728 = select i1 %t2727, i64 257, i64 1
  br label %fixmerge1153
fixslow1152:
  %t2729 = call i64 @rt_lt(i64 0, i64 %a2)
  br label %fixmerge1153
fixmerge1153:
  %t2730 = phi i64 [ %t2728, %fixfast1151 ], [ %t2729, %fixslow1152 ]
  %t2731 = icmp ne i64 %t2730, 1
  br i1 %t2731, label %then1154, label %else1155
then1154:
  br label %merge1156
else1155:
  %t2732 = or i64 0, %a2
  %t2733 = and i64 %t2732, 7
  %t2734 = icmp eq i64 %t2733, 0
  br i1 %t2734, label %fixfast1157, label %fixslow1158
fixfast1157:
  %t2735 = icmp eq i64 0, %a2
  %t2736 = select i1 %t2735, i64 257, i64 1
  br label %fixmerge1159
fixslow1158:
  %t2737 = call i64 @rt_num_eq(i64 0, i64 %a2)
  br label %fixmerge1159
fixmerge1159:
  %t2738 = phi i64 [ %t2736, %fixfast1157 ], [ %t2737, %fixslow1158 ]
  br label %merge1156
merge1156:
  %t2739 = phi i64 [ 257, %then1154 ], [ %t2738, %fixmerge1159 ]
  %t2740 = icmp ne i64 %t2739, 1
  br i1 %t2740, label %then1160, label %else1161
then1160:
  %t2741 = or i64 %a2, %a1
  %t2742 = and i64 %t2741, 7
  %t2743 = icmp eq i64 %t2742, 0
  br i1 %t2743, label %fixfast1163, label %fixslow1164
fixfast1163:
  %t2744 = icmp slt i64 %a2, %a1
  %t2745 = select i1 %t2744, i64 257, i64 1
  br label %fixmerge1165
fixslow1164:
  %t2746 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1165
fixmerge1165:
  %t2747 = phi i64 [ %t2745, %fixfast1163 ], [ %t2746, %fixslow1164 ]
  br label %merge1162
else1161:
  br label %merge1162
merge1162:
  %t2748 = phi i64 [ %t2747, %fixmerge1165 ], [ 1, %else1161 ]
  %t2749 = icmp ne i64 %t2748, 1
  br i1 %t2749, label %then1166, label %else1167
then1166:
  %t2750 = or i64 %a2, 8
  %t2751 = and i64 %t2750, 7
  %t2752 = icmp eq i64 %t2751, 0
  br i1 %t2752, label %fixfast1168, label %fixslow1169
fixfast1168:
  %t2753 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2754 = extractvalue {i64, i1} %t2753, 0
  %t2755 = extractvalue {i64, i1} %t2753, 1
  br i1 %t2755, label %fixslow1169, label %fixmerge1170
fixslow1169:
  %t2756 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1170
fixmerge1170:
  %t2757 = phi i64 [ %t2754, %fixfast1168 ], [ %t2756, %fixslow1169 ]
  %t2758 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t2758)
  %t2759 = call fastcc i64 @"emit.internal:code:rd-token-end"(i64 %t2758, i64 3, i64 %a0, i64 %a1, i64 %t2757, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2760 = load i64, ptr @"emit.internal:rd-latest"
  call void @rt_check_callable(i64 %t2760)
  %t2761 = call fastcc i64 @"emit.internal:code:rd-latest"(i64 %t2760, i64 2, i64 %a0, i64 %t2759, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2762 = call i64 @rt_substring(i64 %t2761, i64 %a2, i64 %t2759)
  ret i64 %t2762
else1167:
  %t2763 = ptrtoint ptr @.str.obj.199 to i64
  %t2764 = or i64 %t2763, 7
  ret i64 %t2764
}

define fastcc i64 @"emit.internal:code:rd-hex-digit"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2768 = icmp eq i64 %argc, 1
  br i1 %t2768, label %argok1172, label %arityerr1171
arityerr1171:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.201)
  unreachable
argok1172:
  %t2769 = call i64 @rt_char_to_integer(i64 %a0)
  %t2770 = or i64 376, %t2769
  %t2771 = and i64 %t2770, 7
  %t2772 = icmp eq i64 %t2771, 0
  br i1 %t2772, label %fixfast1173, label %fixslow1174
fixfast1173:
  %t2773 = icmp slt i64 376, %t2769
  %t2774 = select i1 %t2773, i64 257, i64 1
  br label %fixmerge1175
fixslow1174:
  %t2775 = call i64 @rt_lt(i64 376, i64 %t2769)
  br label %fixmerge1175
fixmerge1175:
  %t2776 = phi i64 [ %t2774, %fixfast1173 ], [ %t2775, %fixslow1174 ]
  %t2777 = icmp ne i64 %t2776, 1
  br i1 %t2777, label %then1176, label %else1177
then1176:
  %t2778 = or i64 %t2769, 464
  %t2779 = and i64 %t2778, 7
  %t2780 = icmp eq i64 %t2779, 0
  br i1 %t2780, label %fixfast1179, label %fixslow1180
fixfast1179:
  %t2781 = icmp slt i64 %t2769, 464
  %t2782 = select i1 %t2781, i64 257, i64 1
  br label %fixmerge1181
fixslow1180:
  %t2783 = call i64 @rt_lt(i64 %t2769, i64 464)
  br label %fixmerge1181
fixmerge1181:
  %t2784 = phi i64 [ %t2782, %fixfast1179 ], [ %t2783, %fixslow1180 ]
  br label %merge1178
else1177:
  br label %merge1178
merge1178:
  %t2785 = phi i64 [ %t2784, %fixmerge1181 ], [ 1, %else1177 ]
  %t2786 = icmp ne i64 %t2785, 1
  br i1 %t2786, label %then1182, label %else1183
then1182:
  %t2787 = or i64 %t2769, 384
  %t2788 = and i64 %t2787, 7
  %t2789 = icmp eq i64 %t2788, 0
  br i1 %t2789, label %fixfast1184, label %fixslow1185
fixfast1184:
  %t2790 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t2769, i64 384)
  %t2791 = extractvalue {i64, i1} %t2790, 0
  %t2792 = extractvalue {i64, i1} %t2790, 1
  br i1 %t2792, label %fixslow1185, label %fixmerge1186
fixslow1185:
  %t2793 = call i64 @rt_sub(i64 %t2769, i64 384)
  br label %fixmerge1186
fixmerge1186:
  %t2794 = phi i64 [ %t2791, %fixfast1184 ], [ %t2793, %fixslow1185 ]
  ret i64 %t2794
else1183:
  %t2795 = or i64 768, %t2769
  %t2796 = and i64 %t2795, 7
  %t2797 = icmp eq i64 %t2796, 0
  br i1 %t2797, label %fixfast1187, label %fixslow1188
fixfast1187:
  %t2798 = icmp slt i64 768, %t2769
  %t2799 = select i1 %t2798, i64 257, i64 1
  br label %fixmerge1189
fixslow1188:
  %t2800 = call i64 @rt_lt(i64 768, i64 %t2769)
  br label %fixmerge1189
fixmerge1189:
  %t2801 = phi i64 [ %t2799, %fixfast1187 ], [ %t2800, %fixslow1188 ]
  %t2802 = icmp ne i64 %t2801, 1
  br i1 %t2802, label %then1190, label %else1191
then1190:
  %t2803 = or i64 %t2769, 824
  %t2804 = and i64 %t2803, 7
  %t2805 = icmp eq i64 %t2804, 0
  br i1 %t2805, label %fixfast1193, label %fixslow1194
fixfast1193:
  %t2806 = icmp slt i64 %t2769, 824
  %t2807 = select i1 %t2806, i64 257, i64 1
  br label %fixmerge1195
fixslow1194:
  %t2808 = call i64 @rt_lt(i64 %t2769, i64 824)
  br label %fixmerge1195
fixmerge1195:
  %t2809 = phi i64 [ %t2807, %fixfast1193 ], [ %t2808, %fixslow1194 ]
  br label %merge1192
else1191:
  br label %merge1192
merge1192:
  %t2810 = phi i64 [ %t2809, %fixmerge1195 ], [ 1, %else1191 ]
  %t2811 = icmp ne i64 %t2810, 1
  br i1 %t2811, label %then1196, label %else1197
then1196:
  %t2812 = or i64 %t2769, 696
  %t2813 = and i64 %t2812, 7
  %t2814 = icmp eq i64 %t2813, 0
  br i1 %t2814, label %fixfast1198, label %fixslow1199
fixfast1198:
  %t2815 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t2769, i64 696)
  %t2816 = extractvalue {i64, i1} %t2815, 0
  %t2817 = extractvalue {i64, i1} %t2815, 1
  br i1 %t2817, label %fixslow1199, label %fixmerge1200
fixslow1199:
  %t2818 = call i64 @rt_sub(i64 %t2769, i64 696)
  br label %fixmerge1200
fixmerge1200:
  %t2819 = phi i64 [ %t2816, %fixfast1198 ], [ %t2818, %fixslow1199 ]
  ret i64 %t2819
else1197:
  %t2820 = or i64 512, %t2769
  %t2821 = and i64 %t2820, 7
  %t2822 = icmp eq i64 %t2821, 0
  br i1 %t2822, label %fixfast1201, label %fixslow1202
fixfast1201:
  %t2823 = icmp slt i64 512, %t2769
  %t2824 = select i1 %t2823, i64 257, i64 1
  br label %fixmerge1203
fixslow1202:
  %t2825 = call i64 @rt_lt(i64 512, i64 %t2769)
  br label %fixmerge1203
fixmerge1203:
  %t2826 = phi i64 [ %t2824, %fixfast1201 ], [ %t2825, %fixslow1202 ]
  %t2827 = icmp ne i64 %t2826, 1
  br i1 %t2827, label %then1204, label %else1205
then1204:
  %t2828 = or i64 %t2769, 568
  %t2829 = and i64 %t2828, 7
  %t2830 = icmp eq i64 %t2829, 0
  br i1 %t2830, label %fixfast1207, label %fixslow1208
fixfast1207:
  %t2831 = icmp slt i64 %t2769, 568
  %t2832 = select i1 %t2831, i64 257, i64 1
  br label %fixmerge1209
fixslow1208:
  %t2833 = call i64 @rt_lt(i64 %t2769, i64 568)
  br label %fixmerge1209
fixmerge1209:
  %t2834 = phi i64 [ %t2832, %fixfast1207 ], [ %t2833, %fixslow1208 ]
  br label %merge1206
else1205:
  br label %merge1206
merge1206:
  %t2835 = phi i64 [ %t2834, %fixmerge1209 ], [ 1, %else1205 ]
  %t2836 = icmp ne i64 %t2835, 1
  br i1 %t2836, label %then1210, label %else1211
then1210:
  %t2837 = or i64 %t2769, 440
  %t2838 = and i64 %t2837, 7
  %t2839 = icmp eq i64 %t2838, 0
  br i1 %t2839, label %fixfast1212, label %fixslow1213
fixfast1212:
  %t2840 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t2769, i64 440)
  %t2841 = extractvalue {i64, i1} %t2840, 0
  %t2842 = extractvalue {i64, i1} %t2840, 1
  br i1 %t2842, label %fixslow1213, label %fixmerge1214
fixslow1213:
  %t2843 = call i64 @rt_sub(i64 %t2769, i64 440)
  br label %fixmerge1214
fixmerge1214:
  %t2844 = phi i64 [ %t2841, %fixfast1212 ], [ %t2843, %fixslow1213 ]
  ret i64 %t2844
else1211:
  ret i64 0
}

define fastcc i64 @"emit.internal:code:rd-hex-digit?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2848 = icmp eq i64 %argc, 1
  br i1 %t2848, label %argok1216, label %arityerr1215
arityerr1215:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.203)
  unreachable
argok1216:
  %t2849 = call i64 @rt_char_to_integer(i64 %a0)
  %t2850 = or i64 376, %t2849
  %t2851 = and i64 %t2850, 7
  %t2852 = icmp eq i64 %t2851, 0
  br i1 %t2852, label %fixfast1217, label %fixslow1218
fixfast1217:
  %t2853 = icmp slt i64 376, %t2849
  %t2854 = select i1 %t2853, i64 257, i64 1
  br label %fixmerge1219
fixslow1218:
  %t2855 = call i64 @rt_lt(i64 376, i64 %t2849)
  br label %fixmerge1219
fixmerge1219:
  %t2856 = phi i64 [ %t2854, %fixfast1217 ], [ %t2855, %fixslow1218 ]
  %t2857 = icmp ne i64 %t2856, 1
  br i1 %t2857, label %then1220, label %else1221
then1220:
  %t2858 = or i64 %t2849, 464
  %t2859 = and i64 %t2858, 7
  %t2860 = icmp eq i64 %t2859, 0
  br i1 %t2860, label %fixfast1223, label %fixslow1224
fixfast1223:
  %t2861 = icmp slt i64 %t2849, 464
  %t2862 = select i1 %t2861, i64 257, i64 1
  br label %fixmerge1225
fixslow1224:
  %t2863 = call i64 @rt_lt(i64 %t2849, i64 464)
  br label %fixmerge1225
fixmerge1225:
  %t2864 = phi i64 [ %t2862, %fixfast1223 ], [ %t2863, %fixslow1224 ]
  br label %merge1222
else1221:
  br label %merge1222
merge1222:
  %t2865 = phi i64 [ %t2864, %fixmerge1225 ], [ 1, %else1221 ]
  %t2866 = icmp ne i64 %t2865, 1
  br i1 %t2866, label %then1226, label %else1227
then1226:
  ret i64 257
else1227:
  %t2867 = or i64 768, %t2849
  %t2868 = and i64 %t2867, 7
  %t2869 = icmp eq i64 %t2868, 0
  br i1 %t2869, label %fixfast1228, label %fixslow1229
fixfast1228:
  %t2870 = icmp slt i64 768, %t2849
  %t2871 = select i1 %t2870, i64 257, i64 1
  br label %fixmerge1230
fixslow1229:
  %t2872 = call i64 @rt_lt(i64 768, i64 %t2849)
  br label %fixmerge1230
fixmerge1230:
  %t2873 = phi i64 [ %t2871, %fixfast1228 ], [ %t2872, %fixslow1229 ]
  %t2874 = icmp ne i64 %t2873, 1
  br i1 %t2874, label %then1231, label %else1232
then1231:
  %t2875 = or i64 %t2849, 824
  %t2876 = and i64 %t2875, 7
  %t2877 = icmp eq i64 %t2876, 0
  br i1 %t2877, label %fixfast1234, label %fixslow1235
fixfast1234:
  %t2878 = icmp slt i64 %t2849, 824
  %t2879 = select i1 %t2878, i64 257, i64 1
  br label %fixmerge1236
fixslow1235:
  %t2880 = call i64 @rt_lt(i64 %t2849, i64 824)
  br label %fixmerge1236
fixmerge1236:
  %t2881 = phi i64 [ %t2879, %fixfast1234 ], [ %t2880, %fixslow1235 ]
  br label %merge1233
else1232:
  br label %merge1233
merge1233:
  %t2882 = phi i64 [ %t2881, %fixmerge1236 ], [ 1, %else1232 ]
  %t2883 = icmp ne i64 %t2882, 1
  br i1 %t2883, label %then1237, label %else1238
then1237:
  ret i64 257
else1238:
  %t2884 = or i64 512, %t2849
  %t2885 = and i64 %t2884, 7
  %t2886 = icmp eq i64 %t2885, 0
  br i1 %t2886, label %fixfast1239, label %fixslow1240
fixfast1239:
  %t2887 = icmp slt i64 512, %t2849
  %t2888 = select i1 %t2887, i64 257, i64 1
  br label %fixmerge1241
fixslow1240:
  %t2889 = call i64 @rt_lt(i64 512, i64 %t2849)
  br label %fixmerge1241
fixmerge1241:
  %t2890 = phi i64 [ %t2888, %fixfast1239 ], [ %t2889, %fixslow1240 ]
  %t2891 = icmp ne i64 %t2890, 1
  br i1 %t2891, label %then1242, label %else1243
then1242:
  %t2892 = or i64 %t2849, 568
  %t2893 = and i64 %t2892, 7
  %t2894 = icmp eq i64 %t2893, 0
  br i1 %t2894, label %fixfast1245, label %fixslow1246
fixfast1245:
  %t2895 = icmp slt i64 %t2849, 568
  %t2896 = select i1 %t2895, i64 257, i64 1
  br label %fixmerge1247
fixslow1246:
  %t2897 = call i64 @rt_lt(i64 %t2849, i64 568)
  br label %fixmerge1247
fixmerge1247:
  %t2898 = phi i64 [ %t2896, %fixfast1245 ], [ %t2897, %fixslow1246 ]
  br label %merge1244
else1243:
  br label %merge1244
merge1244:
  %t2899 = phi i64 [ %t2898, %fixmerge1247 ], [ 1, %else1243 ]
  %t2900 = icmp ne i64 %t2899, 1
  br i1 %t2900, label %then1248, label %else1249
then1248:
  ret i64 257
else1249:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-hex"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2904 = icmp eq i64 %argc, 4
  br i1 %t2904, label %argok1251, label %arityerr1250
arityerr1250:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.205)
  unreachable
argok1251:
  %t2905 = or i64 %a2, %a1
  %t2906 = and i64 %t2905, 7
  %t2907 = icmp eq i64 %t2906, 0
  br i1 %t2907, label %fixfast1252, label %fixslow1253
fixfast1252:
  %t2908 = icmp slt i64 %a2, %a1
  %t2909 = select i1 %t2908, i64 257, i64 1
  br label %fixmerge1254
fixslow1253:
  %t2910 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1254
fixmerge1254:
  %t2911 = phi i64 [ %t2909, %fixfast1252 ], [ %t2910, %fixslow1253 ]
  %t2912 = icmp ne i64 %t2911, 1
  br i1 %t2912, label %then1255, label %else1256
then1255:
  %t2913 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t2914 = call i64 @rt_char_to_integer(i64 %t2913)
  %t2915 = or i64 %t2914, 472
  %t2916 = and i64 %t2915, 7
  %t2917 = icmp eq i64 %t2916, 0
  br i1 %t2917, label %fixfast1257, label %fixslow1258
fixfast1257:
  %t2918 = icmp eq i64 %t2914, 472
  %t2919 = select i1 %t2918, i64 257, i64 1
  br label %fixmerge1259
fixslow1258:
  %t2920 = call i64 @rt_num_eq(i64 %t2914, i64 472)
  br label %fixmerge1259
fixmerge1259:
  %t2921 = phi i64 [ %t2919, %fixfast1257 ], [ %t2920, %fixslow1258 ]
  %t2922 = icmp ne i64 %t2921, 1
  br i1 %t2922, label %then1260, label %else1261
then1260:
  %t2923 = or i64 %a2, 8
  %t2924 = and i64 %t2923, 7
  %t2925 = icmp eq i64 %t2924, 0
  br i1 %t2925, label %fixfast1262, label %fixslow1263
fixfast1262:
  %t2926 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2927 = extractvalue {i64, i1} %t2926, 0
  %t2928 = extractvalue {i64, i1} %t2926, 1
  br i1 %t2928, label %fixslow1263, label %fixmerge1264
fixslow1263:
  %t2929 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1264
fixmerge1264:
  %t2930 = phi i64 [ %t2927, %fixfast1262 ], [ %t2929, %fixslow1263 ]
  %t2931 = call i64 @rt_cons(i64 %a3, i64 %t2930)
  ret i64 %t2931
else1261:
  %t2932 = or i64 %a2, 8
  %t2933 = and i64 %t2932, 7
  %t2934 = icmp eq i64 %t2933, 0
  br i1 %t2934, label %fixfast1265, label %fixslow1266
fixfast1265:
  %t2935 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2936 = extractvalue {i64, i1} %t2935, 0
  %t2937 = extractvalue {i64, i1} %t2935, 1
  br i1 %t2937, label %fixslow1266, label %fixmerge1267
fixslow1266:
  %t2938 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1267
fixmerge1267:
  %t2939 = phi i64 [ %t2936, %fixfast1265 ], [ %t2938, %fixslow1266 ]
  %t2940 = or i64 %a3, 128
  %t2941 = and i64 %t2940, 7
  %t2942 = icmp eq i64 %t2941, 0
  br i1 %t2942, label %fixfast1268, label %fixslow1269
fixfast1268:
  %t2943 = ashr i64 %a3, 3
  %t2944 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t2943, i64 128)
  %t2945 = extractvalue {i64, i1} %t2944, 0
  %t2946 = extractvalue {i64, i1} %t2944, 1
  br i1 %t2946, label %fixslow1269, label %fixmerge1270
fixslow1269:
  %t2947 = call i64 @rt_mul(i64 %a3, i64 128)
  br label %fixmerge1270
fixmerge1270:
  %t2948 = phi i64 [ %t2945, %fixfast1268 ], [ %t2947, %fixslow1269 ]
  %t2949 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t2950 = load i64, ptr @"emit.internal:rd-hex-digit"
  call void @rt_check_callable(i64 %t2950)
  %t2951 = call fastcc i64 @"emit.internal:code:rd-hex-digit"(i64 %t2950, i64 1, i64 %t2949, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2952 = or i64 %t2948, %t2951
  %t2953 = and i64 %t2952, 7
  %t2954 = icmp eq i64 %t2953, 0
  br i1 %t2954, label %fixfast1271, label %fixslow1272
fixfast1271:
  %t2955 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2948, i64 %t2951)
  %t2956 = extractvalue {i64, i1} %t2955, 0
  %t2957 = extractvalue {i64, i1} %t2955, 1
  br i1 %t2957, label %fixslow1272, label %fixmerge1273
fixslow1272:
  %t2958 = call i64 @rt_add(i64 %t2948, i64 %t2951)
  br label %fixmerge1273
fixmerge1273:
  %t2959 = phi i64 [ %t2956, %fixfast1271 ], [ %t2958, %fixslow1272 ]
  %t2960 = load i64, ptr @"emit.internal:rd-hex"
  call void @rt_check_callable(i64 %t2960)
  %t2961 = musttail call fastcc i64 @"emit.internal:code:rd-hex"(i64 %t2960, i64 4, i64 %a0, i64 %a1, i64 %t2939, i64 %t2959, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2961
else1256:
  %t2962 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t2962)
  %t2963 = call fastcc i64 @"emit.internal:code:rd-refill"(i64 %t2962, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2964 = icmp ne i64 %t2963, 1
  br i1 %t2964, label %then1274, label %else1275
then1274:
  %t2965 = call i64 @rt_string_length(i64 %t2963)
  %t2966 = load i64, ptr @"emit.internal:rd-hex"
  call void @rt_check_callable(i64 %t2966)
  %t2967 = musttail call fastcc i64 @"emit.internal:code:rd-hex"(i64 %t2966, i64 4, i64 %t2963, i64 %t2965, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2967
else1275:
  %t2968 = call i64 @rt_cons(i64 %a3, i64 %a2)
  ret i64 %t2968
}

define fastcc i64 @"emit.internal:code:rd-str-esc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2972 = icmp eq i64 %argc, 1
  br i1 %t2972, label %argok1277, label %arityerr1276
arityerr1276:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.207)
  unreachable
argok1277:
  %t2973 = call i64 @rt_char_to_integer(i64 %a0)
  %t2974 = or i64 %t2973, 776
  %t2975 = and i64 %t2974, 7
  %t2976 = icmp eq i64 %t2975, 0
  br i1 %t2976, label %fixfast1278, label %fixslow1279
fixfast1278:
  %t2977 = icmp eq i64 %t2973, 776
  %t2978 = select i1 %t2977, i64 257, i64 1
  br label %fixmerge1280
fixslow1279:
  %t2979 = call i64 @rt_num_eq(i64 %t2973, i64 776)
  br label %fixmerge1280
fixmerge1280:
  %t2980 = phi i64 [ %t2978, %fixfast1278 ], [ %t2979, %fixslow1279 ]
  %t2981 = icmp ne i64 %t2980, 1
  br i1 %t2981, label %then1281, label %else1282
then1281:
  %t2982 = call i64 @rt_integer_to_char(i64 56)
  ret i64 %t2982
else1282:
  %t2983 = or i64 %t2973, 784
  %t2984 = and i64 %t2983, 7
  %t2985 = icmp eq i64 %t2984, 0
  br i1 %t2985, label %fixfast1283, label %fixslow1284
fixfast1283:
  %t2986 = icmp eq i64 %t2973, 784
  %t2987 = select i1 %t2986, i64 257, i64 1
  br label %fixmerge1285
fixslow1284:
  %t2988 = call i64 @rt_num_eq(i64 %t2973, i64 784)
  br label %fixmerge1285
fixmerge1285:
  %t2989 = phi i64 [ %t2987, %fixfast1283 ], [ %t2988, %fixslow1284 ]
  %t2990 = icmp ne i64 %t2989, 1
  br i1 %t2990, label %then1286, label %else1287
then1286:
  %t2991 = call i64 @rt_integer_to_char(i64 64)
  ret i64 %t2991
else1287:
  %t2992 = or i64 %t2973, 880
  %t2993 = and i64 %t2992, 7
  %t2994 = icmp eq i64 %t2993, 0
  br i1 %t2994, label %fixfast1288, label %fixslow1289
fixfast1288:
  %t2995 = icmp eq i64 %t2973, 880
  %t2996 = select i1 %t2995, i64 257, i64 1
  br label %fixmerge1290
fixslow1289:
  %t2997 = call i64 @rt_num_eq(i64 %t2973, i64 880)
  br label %fixmerge1290
fixmerge1290:
  %t2998 = phi i64 [ %t2996, %fixfast1288 ], [ %t2997, %fixslow1289 ]
  %t2999 = icmp ne i64 %t2998, 1
  br i1 %t2999, label %then1291, label %else1292
then1291:
  %t3000 = call i64 @rt_integer_to_char(i64 80)
  ret i64 %t3000
else1292:
  %t3001 = or i64 %t2973, 928
  %t3002 = and i64 %t3001, 7
  %t3003 = icmp eq i64 %t3002, 0
  br i1 %t3003, label %fixfast1293, label %fixslow1294
fixfast1293:
  %t3004 = icmp eq i64 %t2973, 928
  %t3005 = select i1 %t3004, i64 257, i64 1
  br label %fixmerge1295
fixslow1294:
  %t3006 = call i64 @rt_num_eq(i64 %t2973, i64 928)
  br label %fixmerge1295
fixmerge1295:
  %t3007 = phi i64 [ %t3005, %fixfast1293 ], [ %t3006, %fixslow1294 ]
  %t3008 = icmp ne i64 %t3007, 1
  br i1 %t3008, label %then1296, label %else1297
then1296:
  %t3009 = call i64 @rt_integer_to_char(i64 72)
  ret i64 %t3009
else1297:
  %t3010 = or i64 %t2973, 912
  %t3011 = and i64 %t3010, 7
  %t3012 = icmp eq i64 %t3011, 0
  br i1 %t3012, label %fixfast1298, label %fixslow1299
fixfast1298:
  %t3013 = icmp eq i64 %t2973, 912
  %t3014 = select i1 %t3013, i64 257, i64 1
  br label %fixmerge1300
fixslow1299:
  %t3015 = call i64 @rt_num_eq(i64 %t2973, i64 912)
  br label %fixmerge1300
fixmerge1300:
  %t3016 = phi i64 [ %t3014, %fixfast1298 ], [ %t3015, %fixslow1299 ]
  %t3017 = icmp ne i64 %t3016, 1
  br i1 %t3017, label %then1301, label %else1302
then1301:
  %t3018 = call i64 @rt_integer_to_char(i64 104)
  ret i64 %t3018
else1302:
  ret i64 %a0
}

define fastcc i64 @"emit.internal:code:rd-intraline"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3022 = icmp eq i64 %argc, 3
  br i1 %t3022, label %argok1304, label %arityerr1303
arityerr1303:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.209)
  unreachable
argok1304:
  %t3023 = or i64 %a2, %a1
  %t3024 = and i64 %t3023, 7
  %t3025 = icmp eq i64 %t3024, 0
  br i1 %t3025, label %fixfast1305, label %fixslow1306
fixfast1305:
  %t3026 = icmp slt i64 %a2, %a1
  %t3027 = select i1 %t3026, i64 257, i64 1
  br label %fixmerge1307
fixslow1306:
  %t3028 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1307
fixmerge1307:
  %t3029 = phi i64 [ %t3027, %fixfast1305 ], [ %t3028, %fixslow1306 ]
  %t3030 = icmp ne i64 %t3029, 1
  br i1 %t3030, label %then1308, label %else1309
then1308:
  %t3031 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t3032 = call i64 @rt_char_to_integer(i64 %t3031)
  %t3033 = or i64 %t3032, 256
  %t3034 = and i64 %t3033, 7
  %t3035 = icmp eq i64 %t3034, 0
  br i1 %t3035, label %fixfast1310, label %fixslow1311
fixfast1310:
  %t3036 = icmp eq i64 %t3032, 256
  %t3037 = select i1 %t3036, i64 257, i64 1
  br label %fixmerge1312
fixslow1311:
  %t3038 = call i64 @rt_num_eq(i64 %t3032, i64 256)
  br label %fixmerge1312
fixmerge1312:
  %t3039 = phi i64 [ %t3037, %fixfast1310 ], [ %t3038, %fixslow1311 ]
  %t3040 = icmp ne i64 %t3039, 1
  br i1 %t3040, label %then1313, label %else1314
then1313:
  br label %merge1315
else1314:
  %t3041 = or i64 %t3032, 72
  %t3042 = and i64 %t3041, 7
  %t3043 = icmp eq i64 %t3042, 0
  br i1 %t3043, label %fixfast1316, label %fixslow1317
fixfast1316:
  %t3044 = icmp eq i64 %t3032, 72
  %t3045 = select i1 %t3044, i64 257, i64 1
  br label %fixmerge1318
fixslow1317:
  %t3046 = call i64 @rt_num_eq(i64 %t3032, i64 72)
  br label %fixmerge1318
fixmerge1318:
  %t3047 = phi i64 [ %t3045, %fixfast1316 ], [ %t3046, %fixslow1317 ]
  br label %merge1315
merge1315:
  %t3048 = phi i64 [ 257, %then1313 ], [ %t3047, %fixmerge1318 ]
  %t3049 = icmp ne i64 %t3048, 1
  br i1 %t3049, label %then1319, label %else1320
then1319:
  %t3050 = or i64 %a2, 8
  %t3051 = and i64 %t3050, 7
  %t3052 = icmp eq i64 %t3051, 0
  br i1 %t3052, label %fixfast1321, label %fixslow1322
fixfast1321:
  %t3053 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3054 = extractvalue {i64, i1} %t3053, 0
  %t3055 = extractvalue {i64, i1} %t3053, 1
  br i1 %t3055, label %fixslow1322, label %fixmerge1323
fixslow1322:
  %t3056 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1323
fixmerge1323:
  %t3057 = phi i64 [ %t3054, %fixfast1321 ], [ %t3056, %fixslow1322 ]
  %t3058 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3058)
  %t3059 = musttail call fastcc i64 @"emit.internal:code:rd-intraline"(i64 %t3058, i64 3, i64 %a0, i64 %a1, i64 %t3057, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3059
else1320:
  ret i64 %a2
else1309:
  %t3060 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t3060)
  %t3061 = call fastcc i64 @"emit.internal:code:rd-refill"(i64 %t3060, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3062 = icmp ne i64 %t3061, 1
  br i1 %t3062, label %then1324, label %else1325
then1324:
  %t3063 = call i64 @rt_string_length(i64 %t3061)
  %t3064 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3064)
  %t3065 = musttail call fastcc i64 @"emit.internal:code:rd-intraline"(i64 %t3064, i64 3, i64 %t3061, i64 %t3063, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3065
else1325:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-line-continuation"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3069 = icmp eq i64 %argc, 3
  br i1 %t3069, label %argok1327, label %arityerr1326
arityerr1326:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.211)
  unreachable
argok1327:
  %t3070 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3070)
  %t3071 = call fastcc i64 @"emit.internal:code:rd-intraline"(i64 %t3070, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3072 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t3072)
  %t3073 = call fastcc i64 @"emit.internal:code:rd-view-past"(i64 %t3072, i64 3, i64 %a0, i64 %a1, i64 %t3071, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3074 = icmp ne i64 %t3073, 1
  br i1 %t3074, label %then1328, label %else1329
then1328:
  %t3075 = call i64 @rt_string_ref(i64 %t3073, i64 %t3071)
  %t3076 = call i64 @rt_char_to_integer(i64 %t3075)
  %t3077 = call i64 @rt_string_length(i64 %t3073)
  %t3078 = or i64 %t3076, 80
  %t3079 = and i64 %t3078, 7
  %t3080 = icmp eq i64 %t3079, 0
  br i1 %t3080, label %fixfast1330, label %fixslow1331
fixfast1330:
  %t3081 = icmp eq i64 %t3076, 80
  %t3082 = select i1 %t3081, i64 257, i64 1
  br label %fixmerge1332
fixslow1331:
  %t3083 = call i64 @rt_num_eq(i64 %t3076, i64 80)
  br label %fixmerge1332
fixmerge1332:
  %t3084 = phi i64 [ %t3082, %fixfast1330 ], [ %t3083, %fixslow1331 ]
  %t3085 = icmp ne i64 %t3084, 1
  br i1 %t3085, label %then1333, label %else1334
then1333:
  %t3086 = or i64 %t3071, 8
  %t3087 = and i64 %t3086, 7
  %t3088 = icmp eq i64 %t3087, 0
  br i1 %t3088, label %fixfast1335, label %fixslow1336
fixfast1335:
  %t3089 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3071, i64 8)
  %t3090 = extractvalue {i64, i1} %t3089, 0
  %t3091 = extractvalue {i64, i1} %t3089, 1
  br i1 %t3091, label %fixslow1336, label %fixmerge1337
fixslow1336:
  %t3092 = call i64 @rt_add(i64 %t3071, i64 8)
  br label %fixmerge1337
fixmerge1337:
  %t3093 = phi i64 [ %t3090, %fixfast1335 ], [ %t3092, %fixslow1336 ]
  %t3094 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3094)
  %t3095 = musttail call fastcc i64 @"emit.internal:code:rd-intraline"(i64 %t3094, i64 3, i64 %t3073, i64 %t3077, i64 %t3093, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3095
else1334:
  %t3096 = or i64 %t3076, 104
  %t3097 = and i64 %t3096, 7
  %t3098 = icmp eq i64 %t3097, 0
  br i1 %t3098, label %fixfast1338, label %fixslow1339
fixfast1338:
  %t3099 = icmp eq i64 %t3076, 104
  %t3100 = select i1 %t3099, i64 257, i64 1
  br label %fixmerge1340
fixslow1339:
  %t3101 = call i64 @rt_num_eq(i64 %t3076, i64 104)
  br label %fixmerge1340
fixmerge1340:
  %t3102 = phi i64 [ %t3100, %fixfast1338 ], [ %t3101, %fixslow1339 ]
  %t3103 = icmp ne i64 %t3102, 1
  br i1 %t3103, label %then1341, label %else1342
then1341:
  %t3104 = or i64 %t3071, 8
  %t3105 = and i64 %t3104, 7
  %t3106 = icmp eq i64 %t3105, 0
  br i1 %t3106, label %fixfast1343, label %fixslow1344
fixfast1343:
  %t3107 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3071, i64 8)
  %t3108 = extractvalue {i64, i1} %t3107, 0
  %t3109 = extractvalue {i64, i1} %t3107, 1
  br i1 %t3109, label %fixslow1344, label %fixmerge1345
fixslow1344:
  %t3110 = call i64 @rt_add(i64 %t3071, i64 8)
  br label %fixmerge1345
fixmerge1345:
  %t3111 = phi i64 [ %t3108, %fixfast1343 ], [ %t3110, %fixslow1344 ]
  %t3112 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t3112)
  %t3113 = call fastcc i64 @"emit.internal:code:rd-view-past"(i64 %t3112, i64 3, i64 %t3073, i64 %t3077, i64 %t3111, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3114 = icmp ne i64 %t3113, 1
  br i1 %t3114, label %then1346, label %else1347
then1346:
  %t3115 = or i64 %t3071, 8
  %t3116 = and i64 %t3115, 7
  %t3117 = icmp eq i64 %t3116, 0
  br i1 %t3117, label %fixfast1349, label %fixslow1350
fixfast1349:
  %t3118 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3071, i64 8)
  %t3119 = extractvalue {i64, i1} %t3118, 0
  %t3120 = extractvalue {i64, i1} %t3118, 1
  br i1 %t3120, label %fixslow1350, label %fixmerge1351
fixslow1350:
  %t3121 = call i64 @rt_add(i64 %t3071, i64 8)
  br label %fixmerge1351
fixmerge1351:
  %t3122 = phi i64 [ %t3119, %fixfast1349 ], [ %t3121, %fixslow1350 ]
  %t3123 = call i64 @rt_string_ref(i64 %t3113, i64 %t3122)
  %t3124 = call i64 @rt_char_to_integer(i64 %t3123)
  %t3125 = or i64 %t3124, 80
  %t3126 = and i64 %t3125, 7
  %t3127 = icmp eq i64 %t3126, 0
  br i1 %t3127, label %fixfast1352, label %fixslow1353
fixfast1352:
  %t3128 = icmp eq i64 %t3124, 80
  %t3129 = select i1 %t3128, i64 257, i64 1
  br label %fixmerge1354
fixslow1353:
  %t3130 = call i64 @rt_num_eq(i64 %t3124, i64 80)
  br label %fixmerge1354
fixmerge1354:
  %t3131 = phi i64 [ %t3129, %fixfast1352 ], [ %t3130, %fixslow1353 ]
  br label %merge1348
else1347:
  br label %merge1348
merge1348:
  %t3132 = phi i64 [ %t3131, %fixmerge1354 ], [ 1, %else1347 ]
  %t3133 = icmp ne i64 %t3132, 1
  br i1 %t3133, label %then1355, label %else1356
then1355:
  %t3134 = call i64 @rt_string_length(i64 %t3113)
  %t3135 = or i64 %t3071, 16
  %t3136 = and i64 %t3135, 7
  %t3137 = icmp eq i64 %t3136, 0
  br i1 %t3137, label %fixfast1357, label %fixslow1358
fixfast1357:
  %t3138 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3071, i64 16)
  %t3139 = extractvalue {i64, i1} %t3138, 0
  %t3140 = extractvalue {i64, i1} %t3138, 1
  br i1 %t3140, label %fixslow1358, label %fixmerge1359
fixslow1358:
  %t3141 = call i64 @rt_add(i64 %t3071, i64 16)
  br label %fixmerge1359
fixmerge1359:
  %t3142 = phi i64 [ %t3139, %fixfast1357 ], [ %t3141, %fixslow1358 ]
  %t3143 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3143)
  %t3144 = musttail call fastcc i64 @"emit.internal:code:rd-intraline"(i64 %t3143, i64 3, i64 %t3113, i64 %t3134, i64 %t3142, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3144
else1356:
  %t3145 = or i64 %t3071, 8
  %t3146 = and i64 %t3145, 7
  %t3147 = icmp eq i64 %t3146, 0
  br i1 %t3147, label %fixfast1360, label %fixslow1361
fixfast1360:
  %t3148 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3071, i64 8)
  %t3149 = extractvalue {i64, i1} %t3148, 0
  %t3150 = extractvalue {i64, i1} %t3148, 1
  br i1 %t3150, label %fixslow1361, label %fixmerge1362
fixslow1361:
  %t3151 = call i64 @rt_add(i64 %t3071, i64 8)
  br label %fixmerge1362
fixmerge1362:
  %t3152 = phi i64 [ %t3149, %fixfast1360 ], [ %t3151, %fixslow1361 ]
  %t3153 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3153)
  %t3154 = musttail call fastcc i64 @"emit.internal:code:rd-intraline"(i64 %t3153, i64 3, i64 %t3073, i64 %t3077, i64 %t3152, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3154
else1342:
  ret i64 1
else1329:
  ret i64 1
}

define fastcc i64 @"emit.internal:code_1159"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3158 = icmp eq i64 %argc, 4
  br i1 %t3158, label %argok1364, label %arityerr1363
arityerr1363:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.213)
  unreachable
argok1364:
  %t3159 = or i64 %a2, %a1
  %t3160 = and i64 %t3159, 7
  %t3161 = icmp eq i64 %t3160, 0
  br i1 %t3161, label %fixfast1365, label %fixslow1366
fixfast1365:
  %t3162 = icmp slt i64 %a2, %a1
  %t3163 = select i1 %t3162, i64 257, i64 1
  br label %fixmerge1367
fixslow1366:
  %t3164 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1367
fixmerge1367:
  %t3165 = phi i64 [ %t3163, %fixfast1365 ], [ %t3164, %fixslow1366 ]
  %t3166 = icmp ne i64 %t3165, 1
  br i1 %t3166, label %then1368, label %else1369
then1368:
  %t3167 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t3168 = call i64 @rt_char_to_integer(i64 %t3167)
  %t3169 = or i64 %t3168, 272
  %t3170 = and i64 %t3169, 7
  %t3171 = icmp eq i64 %t3170, 0
  br i1 %t3171, label %fixfast1370, label %fixslow1371
fixfast1370:
  %t3172 = icmp eq i64 %t3168, 272
  %t3173 = select i1 %t3172, i64 257, i64 1
  br label %fixmerge1372
fixslow1371:
  %t3174 = call i64 @rt_num_eq(i64 %t3168, i64 272)
  br label %fixmerge1372
fixmerge1372:
  %t3175 = phi i64 [ %t3173, %fixfast1370 ], [ %t3174, %fixslow1371 ]
  %t3176 = icmp ne i64 %t3175, 1
  br i1 %t3176, label %then1373, label %else1374
then1373:
  %t3177 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t3177)
  %t3178 = call fastcc i64 @"emit.internal:code:reverse"(i64 %t3177, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3179 = call i64 @rt_list_to_string(i64 %t3178)
  %t3180 = or i64 %a2, 8
  %t3181 = and i64 %t3180, 7
  %t3182 = icmp eq i64 %t3181, 0
  br i1 %t3182, label %fixfast1375, label %fixslow1376
fixfast1375:
  %t3183 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3184 = extractvalue {i64, i1} %t3183, 0
  %t3185 = extractvalue {i64, i1} %t3183, 1
  br i1 %t3185, label %fixslow1376, label %fixmerge1377
fixslow1376:
  %t3186 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1377
fixmerge1377:
  %t3187 = phi i64 [ %t3184, %fixfast1375 ], [ %t3186, %fixslow1376 ]
  %t3188 = call i64 @rt_cons(i64 %t3179, i64 %t3187)
  ret i64 %t3188
else1374:
  %t3189 = or i64 %t3168, 736
  %t3190 = and i64 %t3189, 7
  %t3191 = icmp eq i64 %t3190, 0
  br i1 %t3191, label %fixfast1378, label %fixslow1379
fixfast1378:
  %t3192 = icmp eq i64 %t3168, 736
  %t3193 = select i1 %t3192, i64 257, i64 1
  br label %fixmerge1380
fixslow1379:
  %t3194 = call i64 @rt_num_eq(i64 %t3168, i64 736)
  br label %fixmerge1380
fixmerge1380:
  %t3195 = phi i64 [ %t3193, %fixfast1378 ], [ %t3194, %fixslow1379 ]
  %t3196 = icmp ne i64 %t3195, 1
  br i1 %t3196, label %then1381, label %else1382
then1381:
  %t3197 = or i64 %a2, 8
  %t3198 = and i64 %t3197, 7
  %t3199 = icmp eq i64 %t3198, 0
  br i1 %t3199, label %fixfast1383, label %fixslow1384
fixfast1383:
  %t3200 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3201 = extractvalue {i64, i1} %t3200, 0
  %t3202 = extractvalue {i64, i1} %t3200, 1
  br i1 %t3202, label %fixslow1384, label %fixmerge1385
fixslow1384:
  %t3203 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1385
fixmerge1385:
  %t3204 = phi i64 [ %t3201, %fixfast1383 ], [ %t3203, %fixslow1384 ]
  %t3205 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t3205)
  %t3206 = call fastcc i64 @"emit.internal:code:rd-view-past"(i64 %t3205, i64 3, i64 %a0, i64 %a1, i64 %t3204, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3207 = call i64 @rt_not(i64 %t3206)
  %t3208 = icmp ne i64 %t3207, 1
  br i1 %t3208, label %then1386, label %else1387
then1386:
  %t3209 = load i64, ptr @.sym.slot.215
  %t3210 = icmp eq i64 %t3209, 0
  br i1 %t3210, label %intern1388, label %interned1389
intern1388:
  %t3211 = call i64 @rt_intern(ptr @.str.sym.214)
  store i64 %t3211, ptr @.sym.slot.215
  br label %interned1389
interned1389:
  %t3212 = phi i64 [ %t3209, %then1386 ], [ %t3211, %intern1388 ]
  %t3213 = and i64 %self, -8
  %t3214 = inttoptr i64 %t3213 to ptr
  %t3215 = getelementptr i64, ptr %t3214, i64 1
  %t3216 = load i64, ptr %t3215
  %t3217 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3217)
  %t3218 = musttail call fastcc i64 @"emit.internal:code:rd-fail"(i64 %t3217, i64 2, i64 %t3212, i64 %t3216, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3218
else1387:
  %t3219 = call i64 @rt_string_length(i64 %t3206)
  %t3220 = or i64 %a2, 8
  %t3221 = and i64 %t3220, 7
  %t3222 = icmp eq i64 %t3221, 0
  br i1 %t3222, label %fixfast1390, label %fixslow1391
fixfast1390:
  %t3223 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3224 = extractvalue {i64, i1} %t3223, 0
  %t3225 = extractvalue {i64, i1} %t3223, 1
  br i1 %t3225, label %fixslow1391, label %fixmerge1392
fixslow1391:
  %t3226 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1392
fixmerge1392:
  %t3227 = phi i64 [ %t3224, %fixfast1390 ], [ %t3226, %fixslow1391 ]
  %t3228 = call i64 @rt_string_ref(i64 %t3206, i64 %t3227)
  %t3229 = or i64 %a2, 8
  %t3230 = and i64 %t3229, 7
  %t3231 = icmp eq i64 %t3230, 0
  br i1 %t3231, label %fixfast1393, label %fixslow1394
fixfast1393:
  %t3232 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3233 = extractvalue {i64, i1} %t3232, 0
  %t3234 = extractvalue {i64, i1} %t3232, 1
  br i1 %t3234, label %fixslow1394, label %fixmerge1395
fixslow1394:
  %t3235 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1395
fixmerge1395:
  %t3236 = phi i64 [ %t3233, %fixfast1393 ], [ %t3235, %fixslow1394 ]
  %t3237 = load i64, ptr @"emit.internal:rd-line-continuation"
  call void @rt_check_callable(i64 %t3237)
  %t3238 = call fastcc i64 @"emit.internal:code:rd-line-continuation"(i64 %t3237, i64 3, i64 %t3206, i64 %t3219, i64 %t3236, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3239 = icmp ne i64 %t3238, 1
  br i1 %t3239, label %then1396, label %else1397
then1396:
  %t3240 = musttail call fastcc i64 @"emit.internal:code_1159"(i64 %self, i64 4, i64 %t3206, i64 %t3219, i64 %t3238, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3240
else1397:
  %t3241 = call i64 @rt_char_to_integer(i64 %t3228)
  %t3242 = or i64 %t3241, 960
  %t3243 = and i64 %t3242, 7
  %t3244 = icmp eq i64 %t3243, 0
  br i1 %t3244, label %fixfast1398, label %fixslow1399
fixfast1398:
  %t3245 = icmp eq i64 %t3241, 960
  %t3246 = select i1 %t3245, i64 257, i64 1
  br label %fixmerge1400
fixslow1399:
  %t3247 = call i64 @rt_num_eq(i64 %t3241, i64 960)
  br label %fixmerge1400
fixmerge1400:
  %t3248 = phi i64 [ %t3246, %fixfast1398 ], [ %t3247, %fixslow1399 ]
  %t3249 = icmp ne i64 %t3248, 1
  br i1 %t3249, label %then1401, label %else1402
then1401:
  %t3250 = or i64 %a2, 16
  %t3251 = and i64 %t3250, 7
  %t3252 = icmp eq i64 %t3251, 0
  br i1 %t3252, label %fixfast1403, label %fixslow1404
fixfast1403:
  %t3253 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t3254 = extractvalue {i64, i1} %t3253, 0
  %t3255 = extractvalue {i64, i1} %t3253, 1
  br i1 %t3255, label %fixslow1404, label %fixmerge1405
fixslow1404:
  %t3256 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge1405
fixmerge1405:
  %t3257 = phi i64 [ %t3254, %fixfast1403 ], [ %t3256, %fixslow1404 ]
  %t3258 = load i64, ptr @"emit.internal:rd-hex"
  call void @rt_check_callable(i64 %t3258)
  %t3259 = call fastcc i64 @"emit.internal:code:rd-hex"(i64 %t3258, i64 4, i64 %t3206, i64 %t3219, i64 %t3257, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3260 = call i64 @rt_cdr(i64 %t3259)
  %t3261 = call i64 @rt_car(i64 %t3259)
  %t3262 = call i64 @rt_integer_to_char(i64 %t3261)
  %t3263 = call i64 @rt_cons(i64 %t3262, i64 %a3)
  %t3264 = musttail call fastcc i64 @"emit.internal:code_1159"(i64 %self, i64 4, i64 %t3206, i64 %t3219, i64 %t3260, i64 %t3263, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3264
else1402:
  %t3265 = or i64 %a2, 16
  %t3266 = and i64 %t3265, 7
  %t3267 = icmp eq i64 %t3266, 0
  br i1 %t3267, label %fixfast1406, label %fixslow1407
fixfast1406:
  %t3268 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t3269 = extractvalue {i64, i1} %t3268, 0
  %t3270 = extractvalue {i64, i1} %t3268, 1
  br i1 %t3270, label %fixslow1407, label %fixmerge1408
fixslow1407:
  %t3271 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge1408
fixmerge1408:
  %t3272 = phi i64 [ %t3269, %fixfast1406 ], [ %t3271, %fixslow1407 ]
  %t3273 = load i64, ptr @"emit.internal:rd-str-esc"
  call void @rt_check_callable(i64 %t3273)
  %t3274 = call fastcc i64 @"emit.internal:code:rd-str-esc"(i64 %t3273, i64 1, i64 %t3228, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3275 = call i64 @rt_cons(i64 %t3274, i64 %a3)
  %t3276 = musttail call fastcc i64 @"emit.internal:code_1159"(i64 %self, i64 4, i64 %t3206, i64 %t3219, i64 %t3272, i64 %t3275, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3276
else1382:
  %t3277 = or i64 %a2, 8
  %t3278 = and i64 %t3277, 7
  %t3279 = icmp eq i64 %t3278, 0
  br i1 %t3279, label %fixfast1409, label %fixslow1410
fixfast1409:
  %t3280 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3281 = extractvalue {i64, i1} %t3280, 0
  %t3282 = extractvalue {i64, i1} %t3280, 1
  br i1 %t3282, label %fixslow1410, label %fixmerge1411
fixslow1410:
  %t3283 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1411
fixmerge1411:
  %t3284 = phi i64 [ %t3281, %fixfast1409 ], [ %t3283, %fixslow1410 ]
  %t3285 = call i64 @rt_cons(i64 %t3167, i64 %a3)
  %t3286 = musttail call fastcc i64 @"emit.internal:code_1159"(i64 %self, i64 4, i64 %a0, i64 %a1, i64 %t3284, i64 %t3285, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3286
else1369:
  %t3287 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t3287)
  %t3288 = call fastcc i64 @"emit.internal:code:rd-refill"(i64 %t3287, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3289 = icmp ne i64 %t3288, 1
  br i1 %t3289, label %then1412, label %else1413
then1412:
  %t3290 = call i64 @rt_string_length(i64 %t3288)
  %t3291 = musttail call fastcc i64 @"emit.internal:code_1159"(i64 %self, i64 4, i64 %t3288, i64 %t3290, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3291
else1413:
  %t3292 = load i64, ptr @.sym.slot.215
  %t3293 = icmp eq i64 %t3292, 0
  br i1 %t3293, label %intern1414, label %interned1415
intern1414:
  %t3294 = call i64 @rt_intern(ptr @.str.sym.214)
  store i64 %t3294, ptr @.sym.slot.215
  br label %interned1415
interned1415:
  %t3295 = phi i64 [ %t3292, %else1413 ], [ %t3294, %intern1414 ]
  %t3296 = and i64 %self, -8
  %t3297 = inttoptr i64 %t3296 to ptr
  %t3298 = getelementptr i64, ptr %t3297, i64 1
  %t3299 = load i64, ptr %t3298
  %t3300 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3300)
  %t3301 = musttail call fastcc i64 @"emit.internal:code:rd-fail"(i64 %t3300, i64 2, i64 %t3295, i64 %t3299, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3301
}

define fastcc i64 @"emit.internal:code:rd-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3302 = icmp eq i64 %argc, 4
  br i1 %t3302, label %argok1417, label %arityerr1416
arityerr1416:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.217)
  unreachable
argok1417:
  %t3303 = call ptr @rt_alloc_words(i64 3)
  %t3304 = ptrtoint ptr %t3303 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1159" to i64), ptr %t3303
  %t3305 = or i64 %t3304, 4
  %t3306 = getelementptr i64, ptr %t3303, i64 1
  store i64 %a3, ptr %t3306
  %t3307 = getelementptr i64, ptr %t3303, i64 2
  store i64 %t3305, ptr %t3307
  %t3308 = musttail call fastcc i64 @"emit.internal:code_1159"(i64 %t3305, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3308
}

define fastcc i64 @"emit.internal:code_1168"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3312 = icmp eq i64 %argc, 1
  br i1 %t3312, label %argok1419, label %arityerr1418
arityerr1418:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.219)
  unreachable
argok1419:
  %t3313 = call i64 @rt_null_p(i64 %a0)
  %t3314 = icmp ne i64 %t3313, 1
  br i1 %t3314, label %then1420, label %else1421
then1420:
  ret i64 1
else1421:
  %t3315 = and i64 %self, -8
  %t3316 = inttoptr i64 %t3315 to ptr
  %t3317 = getelementptr i64, ptr %t3316, i64 1
  %t3318 = load i64, ptr %t3317
  %t3319 = call i64 @rt_car(i64 %a0)
  %t3320 = call i64 @rt_car(i64 %t3319)
  %t3321 = or i64 %t3318, %t3320
  %t3322 = and i64 %t3321, 7
  %t3323 = icmp eq i64 %t3322, 0
  br i1 %t3323, label %fixfast1422, label %fixslow1423
fixfast1422:
  %t3324 = icmp eq i64 %t3318, %t3320
  %t3325 = select i1 %t3324, i64 257, i64 1
  br label %fixmerge1424
fixslow1423:
  %t3326 = call i64 @rt_num_eq(i64 %t3318, i64 %t3320)
  br label %fixmerge1424
fixmerge1424:
  %t3327 = phi i64 [ %t3325, %fixfast1422 ], [ %t3326, %fixslow1423 ]
  %t3328 = icmp ne i64 %t3327, 1
  br i1 %t3328, label %then1425, label %else1426
then1425:
  %t3329 = call i64 @rt_car(i64 %a0)
  ret i64 %t3329
else1426:
  %t3330 = call i64 @rt_cdr(i64 %a0)
  %t3331 = musttail call fastcc i64 @"emit.internal:code_1168"(i64 %self, i64 1, i64 %t3330, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3331
}

define fastcc i64 @"emit.internal:code:rd-label-find"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3332 = icmp eq i64 %argc, 2
  br i1 %t3332, label %argok1428, label %arityerr1427
arityerr1427:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.221)
  unreachable
argok1428:
  %t3333 = call ptr @rt_alloc_words(i64 3)
  %t3334 = ptrtoint ptr %t3333 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1168" to i64), ptr %t3333
  %t3335 = or i64 %t3334, 4
  %t3336 = getelementptr i64, ptr %t3333, i64 1
  store i64 %a1, ptr %t3336
  %t3337 = getelementptr i64, ptr %t3333, i64 2
  store i64 %t3335, ptr %t3337
  %t3338 = call i64 @rt_vector_ref(i64 %a0, i64 8)
  %t3339 = musttail call fastcc i64 @"emit.internal:code_1168"(i64 %t3335, i64 1, i64 %t3338, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3339
}

define fastcc i64 @"emit.internal:code:rd-label-add!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3343 = icmp eq i64 %argc, 2
  br i1 %t3343, label %argok1430, label %arityerr1429
arityerr1429:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.223)
  unreachable
argok1430:
  %t3344 = load i64, ptr @.sym.slot.225
  %t3345 = icmp eq i64 %t3344, 0
  br i1 %t3345, label %intern1431, label %interned1432
intern1431:
  %t3346 = call i64 @rt_intern(ptr @.str.sym.224)
  store i64 %t3346, ptr @.sym.slot.225
  br label %interned1432
interned1432:
  %t3347 = phi i64 [ %t3344, %argok1430 ], [ %t3346, %intern1431 ]
  %t3348 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t3348)
  %t3349 = and i64 %t3348, -8
  %t3350 = inttoptr i64 %t3349 to ptr
  %t3351 = load i64, ptr %t3350
  %t3352 = inttoptr i64 %t3351 to ptr
  %t3353 = call fastcc i64%t3352(i64 %t3348, i64 2, i64 %t3347, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3354 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t3354)
  %t3355 = call fastcc i64 @"emit.internal:code:list->vector"(i64 %t3354, i64 1, i64 %t3353, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3356 = call i64 @rt_cons(i64 %a1, i64 %t3355)
  %t3357 = call i64 @rt_vector_ref(i64 %a0, i64 8)
  %t3358 = call i64 @rt_cons(i64 %t3356, i64 %t3357)
  %t3359 = call i64 @rt_vector_set(i64 %a0, i64 8, i64 %t3358)
  ret i64 %t3356
}

define fastcc i64 @"emit.internal:code:rd-placeholder"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3363 = icmp eq i64 %argc, 2
  br i1 %t3363, label %argok1434, label %arityerr1433
arityerr1433:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.227)
  unreachable
argok1434:
  %t3364 = call i64 @rt_vector_ref(i64 %a0, i64 16)
  %t3365 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t3365)
  %t3366 = and i64 %t3365, -8
  %t3367 = inttoptr i64 %t3366 to ptr
  %t3368 = load i64, ptr %t3367
  %t3369 = inttoptr i64 %t3368 to ptr
  %t3370 = call fastcc i64%t3369(i64 %t3365, i64 2, i64 %t3364, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3371 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t3371)
  %t3372 = musttail call fastcc i64 @"emit.internal:code:list->vector"(i64 %t3371, i64 1, i64 %t3370, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3372
}

define fastcc i64 @"emit.internal:code:rd-placeholder?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3376 = icmp eq i64 %argc, 2
  br i1 %t3376, label %argok1436, label %arityerr1435
arityerr1435:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.229)
  unreachable
argok1436:
  %t3377 = call i64 @rt_vector_p(i64 %a1)
  %t3378 = icmp ne i64 %t3377, 1
  br i1 %t3378, label %then1437, label %else1438
then1437:
  %t3379 = call i64 @rt_vector_length(i64 %a1)
  %t3380 = or i64 %t3379, 16
  %t3381 = and i64 %t3380, 7
  %t3382 = icmp eq i64 %t3381, 0
  br i1 %t3382, label %fixfast1439, label %fixslow1440
fixfast1439:
  %t3383 = icmp eq i64 %t3379, 16
  %t3384 = select i1 %t3383, i64 257, i64 1
  br label %fixmerge1441
fixslow1440:
  %t3385 = call i64 @rt_num_eq(i64 %t3379, i64 16)
  br label %fixmerge1441
fixmerge1441:
  %t3386 = phi i64 [ %t3384, %fixfast1439 ], [ %t3385, %fixslow1440 ]
  %t3387 = icmp ne i64 %t3386, 1
  br i1 %t3387, label %then1442, label %else1443
then1442:
  %t3388 = call i64 @rt_vector_ref(i64 %a1, i64 0)
  %t3389 = call i64 @rt_vector_ref(i64 %a0, i64 16)
  %t3390 = call i64 @rt_eq_p(i64 %t3388, i64 %t3389)
  ret i64 %t3390
else1443:
  ret i64 1
else1438:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-placeholder-entry"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3394 = icmp eq i64 %argc, 1
  br i1 %t3394, label %argok1445, label %arityerr1444
arityerr1444:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.231)
  unreachable
argok1445:
  %t3395 = call i64 @rt_vector_ref(i64 %a0, i64 8)
  ret i64 %t3395
}

define fastcc i64 @"emit.internal:code:rd-seen?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3399 = icmp eq i64 %argc, 2
  br i1 %t3399, label %argok1447, label %arityerr1446
arityerr1446:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.233)
  unreachable
argok1447:
  %t3400 = call i64 @rt_null_p(i64 %a1)
  %t3401 = icmp ne i64 %t3400, 1
  br i1 %t3401, label %then1448, label %else1449
then1448:
  ret i64 1
else1449:
  %t3402 = call i64 @rt_car(i64 %a1)
  %t3403 = call i64 @rt_eq_p(i64 %a0, i64 %t3402)
  %t3404 = icmp ne i64 %t3403, 1
  br i1 %t3404, label %then1450, label %else1451
then1450:
  ret i64 257
else1451:
  %t3405 = call i64 @rt_cdr(i64 %a1)
  %t3406 = load i64, ptr @"emit.internal:rd-seen?"
  call void @rt_check_callable(i64 %t3406)
  %t3407 = musttail call fastcc i64 @"emit.internal:code:rd-seen?"(i64 %t3406, i64 2, i64 %a0, i64 %t3405, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3407
}

define fastcc i64 @"emit.internal:code:rd-label-scan"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3411 = icmp eq i64 %argc, 3
  br i1 %t3411, label %argok1453, label %arityerr1452
arityerr1452:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.235)
  unreachable
argok1453:
  %t3412 = or i64 %a2, %a1
  %t3413 = and i64 %t3412, 7
  %t3414 = icmp eq i64 %t3413, 0
  br i1 %t3414, label %fixfast1454, label %fixslow1455
fixfast1454:
  %t3415 = icmp slt i64 %a2, %a1
  %t3416 = select i1 %t3415, i64 257, i64 1
  br label %fixmerge1456
fixslow1455:
  %t3417 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1456
fixmerge1456:
  %t3418 = phi i64 [ %t3416, %fixfast1454 ], [ %t3417, %fixslow1455 ]
  %t3419 = icmp ne i64 %t3418, 1
  br i1 %t3419, label %then1457, label %else1458
then1457:
  %t3420 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t3421 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t3421)
  %t3422 = call fastcc i64 @"emit.internal:code:rd-digit?"(i64 %t3421, i64 1, i64 %t3420, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3423 = icmp ne i64 %t3422, 1
  br i1 %t3423, label %then1459, label %else1460
then1459:
  %t3424 = or i64 %a2, 8
  %t3425 = and i64 %t3424, 7
  %t3426 = icmp eq i64 %t3425, 0
  br i1 %t3426, label %fixfast1461, label %fixslow1462
fixfast1461:
  %t3427 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3428 = extractvalue {i64, i1} %t3427, 0
  %t3429 = extractvalue {i64, i1} %t3427, 1
  br i1 %t3429, label %fixslow1462, label %fixmerge1463
fixslow1462:
  %t3430 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1463
fixmerge1463:
  %t3431 = phi i64 [ %t3428, %fixfast1461 ], [ %t3430, %fixslow1462 ]
  %t3432 = load i64, ptr @"emit.internal:rd-label-scan"
  call void @rt_check_callable(i64 %t3432)
  %t3433 = musttail call fastcc i64 @"emit.internal:code:rd-label-scan"(i64 %t3432, i64 3, i64 %a0, i64 %a1, i64 %t3431, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3433
else1460:
  ret i64 %a2
else1458:
  %t3434 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t3434)
  %t3435 = call fastcc i64 @"emit.internal:code:rd-refill"(i64 %t3434, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3436 = icmp ne i64 %t3435, 1
  br i1 %t3436, label %then1464, label %else1465
then1464:
  %t3437 = call i64 @rt_string_length(i64 %t3435)
  %t3438 = load i64, ptr @"emit.internal:rd-label-scan"
  call void @rt_check_callable(i64 %t3438)
  %t3439 = musttail call fastcc i64 @"emit.internal:code:rd-label-scan"(i64 %t3438, i64 3, i64 %t3435, i64 %t3437, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3439
else1465:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code_1210"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3443 = icmp eq i64 %argc, 1
  br i1 %t3443, label %argok1467, label %arityerr1466
arityerr1466:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.237)
  unreachable
argok1467:
  %t3444 = and i64 %self, -8
  %t3445 = inttoptr i64 %t3444 to ptr
  %t3446 = getelementptr i64, ptr %t3445, i64 1
  %t3447 = load i64, ptr %t3446
  %t3448 = or i64 %a0, %t3447
  %t3449 = and i64 %t3448, 7
  %t3450 = icmp eq i64 %t3449, 0
  br i1 %t3450, label %fixfast1468, label %fixslow1469
fixfast1468:
  %t3451 = icmp slt i64 %a0, %t3447
  %t3452 = select i1 %t3451, i64 257, i64 1
  br label %fixmerge1470
fixslow1469:
  %t3453 = call i64 @rt_lt(i64 %a0, i64 %t3447)
  br label %fixmerge1470
fixmerge1470:
  %t3454 = phi i64 [ %t3452, %fixfast1468 ], [ %t3453, %fixslow1469 ]
  %t3455 = icmp ne i64 %t3454, 1
  br i1 %t3455, label %then1471, label %else1472
then1471:
  %t3456 = and i64 %self, -8
  %t3457 = inttoptr i64 %t3456 to ptr
  %t3458 = getelementptr i64, ptr %t3457, i64 2
  %t3459 = load i64, ptr %t3458
  %t3460 = and i64 %self, -8
  %t3461 = inttoptr i64 %t3460 to ptr
  %t3462 = getelementptr i64, ptr %t3461, i64 3
  %t3463 = load i64, ptr %t3462
  %t3464 = and i64 %self, -8
  %t3465 = inttoptr i64 %t3464 to ptr
  %t3466 = getelementptr i64, ptr %t3465, i64 2
  %t3467 = load i64, ptr %t3466
  %t3468 = call i64 @rt_vector_ref(i64 %t3467, i64 %a0)
  %t3469 = and i64 %self, -8
  %t3470 = inttoptr i64 %t3469 to ptr
  %t3471 = getelementptr i64, ptr %t3470, i64 4
  %t3472 = load i64, ptr %t3471
  %t3473 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t3473)
  %t3474 = call fastcc i64 @"emit.internal:code:rd-resolve"(i64 %t3473, i64 3, i64 %t3463, i64 %t3468, i64 %t3472, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3475 = call i64 @rt_vector_set(i64 %t3459, i64 %a0, i64 %t3474)
  %t3476 = or i64 %a0, 8
  %t3477 = and i64 %t3476, 7
  %t3478 = icmp eq i64 %t3477, 0
  br i1 %t3478, label %fixfast1473, label %fixslow1474
fixfast1473:
  %t3479 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3480 = extractvalue {i64, i1} %t3479, 0
  %t3481 = extractvalue {i64, i1} %t3479, 1
  br i1 %t3481, label %fixslow1474, label %fixmerge1475
fixslow1474:
  %t3482 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1475
fixmerge1475:
  %t3483 = phi i64 [ %t3480, %fixfast1473 ], [ %t3482, %fixslow1474 ]
  %t3484 = musttail call fastcc i64 @"emit.internal:code_1210"(i64 %self, i64 1, i64 %t3483, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3484
else1472:
  %t3485 = and i64 %self, -8
  %t3486 = inttoptr i64 %t3485 to ptr
  %t3487 = getelementptr i64, ptr %t3486, i64 2
  %t3488 = load i64, ptr %t3487
  ret i64 %t3488
}

define fastcc i64 @"emit.internal:code:rd-resolve"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3489 = icmp eq i64 %argc, 3
  br i1 %t3489, label %argok1477, label %arityerr1476
arityerr1476:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.239)
  unreachable
argok1477:
  %t3490 = load i64, ptr @"emit.internal:rd-placeholder?"
  call void @rt_check_callable(i64 %t3490)
  %t3491 = call fastcc i64 @"emit.internal:code:rd-placeholder?"(i64 %t3490, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3492 = icmp ne i64 %t3491, 1
  br i1 %t3492, label %then1478, label %else1479
then1478:
  %t3493 = load i64, ptr @"emit.internal:rd-placeholder-entry"
  call void @rt_check_callable(i64 %t3493)
  %t3494 = call fastcc i64 @"emit.internal:code:rd-placeholder-entry"(i64 %t3493, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3495 = call i64 @rt_cdr(i64 %t3494)
  %t3496 = call i64 @rt_vector_ref(i64 %t3495, i64 8)
  %t3497 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t3497)
  %t3498 = musttail call fastcc i64 @"emit.internal:code:rd-resolve"(i64 %t3497, i64 3, i64 %a0, i64 %t3496, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3498
else1479:
  %t3499 = call i64 @rt_pair_p(i64 %a1)
  %t3500 = icmp ne i64 %t3499, 1
  br i1 %t3500, label %then1480, label %else1481
then1480:
  %t3501 = load i64, ptr @"emit.internal:rd-seen?"
  call void @rt_check_callable(i64 %t3501)
  %t3502 = call fastcc i64 @"emit.internal:code:rd-seen?"(i64 %t3501, i64 2, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3503 = icmp ne i64 %t3502, 1
  br i1 %t3503, label %then1482, label %else1483
then1482:
  ret i64 %a1
else1483:
  %t3504 = call i64 @rt_cons(i64 %a1, i64 %a2)
  %t3505 = call i64 @rt_car(i64 %a1)
  %t3506 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t3506)
  %t3507 = call fastcc i64 @"emit.internal:code:rd-resolve"(i64 %t3506, i64 3, i64 %a0, i64 %t3505, i64 %t3504, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3508 = call i64 @rt_set_car(i64 %a1, i64 %t3507)
  %t3509 = call i64 @rt_cdr(i64 %a1)
  %t3510 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t3510)
  %t3511 = call fastcc i64 @"emit.internal:code:rd-resolve"(i64 %t3510, i64 3, i64 %a0, i64 %t3509, i64 %t3504, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3512 = call i64 @rt_set_cdr(i64 %a1, i64 %t3511)
  ret i64 %a1
else1481:
  %t3513 = call i64 @rt_vector_p(i64 %a1)
  %t3514 = icmp ne i64 %t3513, 1
  br i1 %t3514, label %then1484, label %else1485
then1484:
  %t3515 = load i64, ptr @"emit.internal:rd-seen?"
  call void @rt_check_callable(i64 %t3515)
  %t3516 = call fastcc i64 @"emit.internal:code:rd-seen?"(i64 %t3515, i64 2, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3517 = icmp ne i64 %t3516, 1
  br i1 %t3517, label %then1486, label %else1487
then1486:
  ret i64 %a1
else1487:
  %t3518 = call i64 @rt_cons(i64 %a1, i64 %a2)
  %t3519 = call i64 @rt_vector_length(i64 %a1)
  %t3520 = call ptr @rt_alloc_words(i64 6)
  %t3521 = ptrtoint ptr %t3520 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1210" to i64), ptr %t3520
  %t3522 = or i64 %t3521, 4
  %t3523 = getelementptr i64, ptr %t3520, i64 1
  store i64 %t3519, ptr %t3523
  %t3524 = getelementptr i64, ptr %t3520, i64 2
  store i64 %a1, ptr %t3524
  %t3525 = getelementptr i64, ptr %t3520, i64 3
  store i64 %a0, ptr %t3525
  %t3526 = getelementptr i64, ptr %t3520, i64 4
  store i64 %t3518, ptr %t3526
  %t3527 = getelementptr i64, ptr %t3520, i64 5
  store i64 %t3522, ptr %t3527
  %t3528 = musttail call fastcc i64 @"emit.internal:code_1210"(i64 %t3522, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3528
else1485:
  ret i64 %a1
}

define fastcc i64 @"emit.internal:code:rd-finish"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3532 = icmp eq i64 %argc, 2
  br i1 %t3532, label %argok1489, label %arityerr1488
arityerr1488:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.241)
  unreachable
argok1489:
  %t3533 = call i64 @rt_cdr(i64 %a1)
  %t3534 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t3534)
  %t3535 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t3534, i64 1, i64 %t3533, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3536 = icmp ne i64 %t3535, 1
  br i1 %t3536, label %then1490, label %else1491
then1490:
  br label %merge1492
else1491:
  %t3537 = call i64 @rt_vector_ref(i64 %a0, i64 8)
  %t3538 = call i64 @rt_null_p(i64 %t3537)
  br label %merge1492
merge1492:
  %t3539 = phi i64 [ %t3535, %then1490 ], [ %t3538, %else1491 ]
  %t3540 = icmp ne i64 %t3539, 1
  br i1 %t3540, label %then1493, label %else1494
then1493:
  ret i64 %a1
else1494:
  %t3541 = call i64 @rt_car(i64 %a1)
  %t3542 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t3542)
  %t3543 = call fastcc i64 @"emit.internal:code:rd-resolve"(i64 %t3542, i64 3, i64 %a0, i64 %t3541, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3544 = call i64 @rt_cdr(i64 %a1)
  %t3545 = call i64 @rt_cons(i64 %t3543, i64 %t3544)
  ret i64 %t3545
}

define fastcc i64 @"emit.internal:code:rd-label"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3549 = icmp eq i64 %argc, 4
  br i1 %t3549, label %argok1496, label %arityerr1495
arityerr1495:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.243)
  unreachable
argok1496:
  %t3550 = load i64, ptr @"emit.internal:rd-label-scan"
  call void @rt_check_callable(i64 %t3550)
  %t3551 = call fastcc i64 @"emit.internal:code:rd-label-scan"(i64 %t3550, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3552 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t3552)
  %t3553 = call fastcc i64 @"emit.internal:code:rd-view-past"(i64 %t3552, i64 3, i64 %a0, i64 %a1, i64 %t3551, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3554 = call i64 @rt_not(i64 %t3553)
  %t3555 = icmp ne i64 %t3554, 1
  br i1 %t3555, label %then1497, label %else1498
then1497:
  %t3556 = load i64, ptr @.sym.slot.245
  %t3557 = icmp eq i64 %t3556, 0
  br i1 %t3557, label %intern1499, label %interned1500
intern1499:
  %t3558 = call i64 @rt_intern(ptr @.str.sym.244)
  store i64 %t3558, ptr @.sym.slot.245
  br label %interned1500
interned1500:
  %t3559 = phi i64 [ %t3556, %then1497 ], [ %t3558, %intern1499 ]
  %t3560 = or i64 %a2, 8
  %t3561 = and i64 %t3560, 7
  %t3562 = icmp eq i64 %t3561, 0
  br i1 %t3562, label %fixfast1501, label %fixslow1502
fixfast1501:
  %t3563 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t3564 = extractvalue {i64, i1} %t3563, 0
  %t3565 = extractvalue {i64, i1} %t3563, 1
  br i1 %t3565, label %fixslow1502, label %fixmerge1503
fixslow1502:
  %t3566 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1503
fixmerge1503:
  %t3567 = phi i64 [ %t3564, %fixfast1501 ], [ %t3566, %fixslow1502 ]
  %t3568 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3568)
  %t3569 = musttail call fastcc i64 @"emit.internal:code:rd-fail"(i64 %t3568, i64 2, i64 %t3559, i64 %t3567, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3569
else1498:
  %t3570 = call i64 @rt_string_length(i64 %t3553)
  %t3571 = load i64, ptr @"emit.internal:rd-digits"
  call void @rt_check_callable(i64 %t3571)
  %t3572 = call fastcc i64 @"emit.internal:code:rd-digits"(i64 %t3571, i64 4, i64 %t3553, i64 %a2, i64 %t3551, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3573 = call i64 @rt_string_ref(i64 %t3553, i64 %t3551)
  %t3574 = call i64 @rt_char_to_integer(i64 %t3573)
  %t3575 = load i64, ptr @"emit.internal:rd-label-find"
  call void @rt_check_callable(i64 %t3575)
  %t3576 = call fastcc i64 @"emit.internal:code:rd-label-find"(i64 %t3575, i64 2, i64 %a3, i64 %t3572, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3577 = or i64 %t3574, 488
  %t3578 = and i64 %t3577, 7
  %t3579 = icmp eq i64 %t3578, 0
  br i1 %t3579, label %fixfast1504, label %fixslow1505
fixfast1504:
  %t3580 = icmp eq i64 %t3574, 488
  %t3581 = select i1 %t3580, i64 257, i64 1
  br label %fixmerge1506
fixslow1505:
  %t3582 = call i64 @rt_num_eq(i64 %t3574, i64 488)
  br label %fixmerge1506
fixmerge1506:
  %t3583 = phi i64 [ %t3581, %fixfast1504 ], [ %t3582, %fixslow1505 ]
  %t3584 = icmp ne i64 %t3583, 1
  br i1 %t3584, label %then1507, label %else1508
then1507:
  %t3585 = icmp ne i64 %t3576, 1
  br i1 %t3585, label %then1509, label %else1510
then1509:
  %t3586 = load i64, ptr @.sym.slot.247
  %t3587 = icmp eq i64 %t3586, 0
  br i1 %t3587, label %intern1511, label %interned1512
intern1511:
  %t3588 = call i64 @rt_intern(ptr @.str.sym.246)
  store i64 %t3588, ptr @.sym.slot.247
  br label %interned1512
interned1512:
  %t3589 = phi i64 [ %t3586, %then1509 ], [ %t3588, %intern1511 ]
  %t3590 = or i64 %a2, 8
  %t3591 = and i64 %t3590, 7
  %t3592 = icmp eq i64 %t3591, 0
  br i1 %t3592, label %fixfast1513, label %fixslow1514
fixfast1513:
  %t3593 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t3594 = extractvalue {i64, i1} %t3593, 0
  %t3595 = extractvalue {i64, i1} %t3593, 1
  br i1 %t3595, label %fixslow1514, label %fixmerge1515
fixslow1514:
  %t3596 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1515
fixmerge1515:
  %t3597 = phi i64 [ %t3594, %fixfast1513 ], [ %t3596, %fixslow1514 ]
  %t3598 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3598)
  %t3599 = musttail call fastcc i64 @"emit.internal:code:rd-fail"(i64 %t3598, i64 2, i64 %t3589, i64 %t3597, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3599
else1510:
  %t3600 = load i64, ptr @"emit.internal:rd-label-add!"
  call void @rt_check_callable(i64 %t3600)
  %t3601 = call fastcc i64 @"emit.internal:code:rd-label-add!"(i64 %t3600, i64 2, i64 %a3, i64 %t3572, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3602 = or i64 %t3551, 8
  %t3603 = and i64 %t3602, 7
  %t3604 = icmp eq i64 %t3603, 0
  br i1 %t3604, label %fixfast1516, label %fixslow1517
fixfast1516:
  %t3605 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3551, i64 8)
  %t3606 = extractvalue {i64, i1} %t3605, 0
  %t3607 = extractvalue {i64, i1} %t3605, 1
  br i1 %t3607, label %fixslow1517, label %fixmerge1518
fixslow1517:
  %t3608 = call i64 @rt_add(i64 %t3551, i64 8)
  br label %fixmerge1518
fixmerge1518:
  %t3609 = phi i64 [ %t3606, %fixfast1516 ], [ %t3608, %fixslow1517 ]
  %t3610 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t3610)
  %t3611 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t3610, i64 4, i64 %t3553, i64 %t3570, i64 %t3609, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3612 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t3612)
  %t3613 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t3612, i64 4, i64 %t3553, i64 %t3570, i64 %t3611, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3614 = call i64 @rt_cdr(i64 %t3613)
  %t3615 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t3615)
  %t3616 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t3615, i64 1, i64 %t3614, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3617 = icmp ne i64 %t3616, 1
  br i1 %t3617, label %then1519, label %else1520
then1519:
  ret i64 %t3613
else1520:
  %t3618 = call i64 @rt_car(i64 %t3613)
  %t3619 = call i64 @rt_cdr(i64 %t3601)
  %t3620 = load i64, ptr @"emit.internal:rd-placeholder?"
  call void @rt_check_callable(i64 %t3620)
  %t3621 = call fastcc i64 @"emit.internal:code:rd-placeholder?"(i64 %t3620, i64 2, i64 %a3, i64 %t3618, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3622 = icmp ne i64 %t3621, 1
  br i1 %t3622, label %then1521, label %else1522
then1521:
  %t3623 = load i64, ptr @"emit.internal:rd-placeholder-entry"
  call void @rt_check_callable(i64 %t3623)
  %t3624 = call fastcc i64 @"emit.internal:code:rd-placeholder-entry"(i64 %t3623, i64 1, i64 %t3618, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3625 = call i64 @rt_eq_p(i64 %t3624, i64 %t3601)
  br label %merge1523
else1522:
  br label %merge1523
merge1523:
  %t3626 = phi i64 [ %t3625, %then1521 ], [ 1, %else1522 ]
  %t3627 = icmp ne i64 %t3626, 1
  br i1 %t3627, label %then1524, label %else1525
then1524:
  %t3628 = load i64, ptr @.sym.slot.249
  %t3629 = icmp eq i64 %t3628, 0
  br i1 %t3629, label %intern1526, label %interned1527
intern1526:
  %t3630 = call i64 @rt_intern(ptr @.str.sym.248)
  store i64 %t3630, ptr @.sym.slot.249
  br label %interned1527
interned1527:
  %t3631 = phi i64 [ %t3628, %then1524 ], [ %t3630, %intern1526 ]
  %t3632 = or i64 %a2, 8
  %t3633 = and i64 %t3632, 7
  %t3634 = icmp eq i64 %t3633, 0
  br i1 %t3634, label %fixfast1528, label %fixslow1529
fixfast1528:
  %t3635 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t3636 = extractvalue {i64, i1} %t3635, 0
  %t3637 = extractvalue {i64, i1} %t3635, 1
  br i1 %t3637, label %fixslow1529, label %fixmerge1530
fixslow1529:
  %t3638 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1530
fixmerge1530:
  %t3639 = phi i64 [ %t3636, %fixfast1528 ], [ %t3638, %fixslow1529 ]
  %t3640 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3640)
  %t3641 = musttail call fastcc i64 @"emit.internal:code:rd-fail"(i64 %t3640, i64 2, i64 %t3631, i64 %t3639, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3641
else1525:
  %t3642 = load i64, ptr @.sym.slot.251
  %t3643 = icmp eq i64 %t3642, 0
  br i1 %t3643, label %intern1531, label %interned1532
intern1531:
  %t3644 = call i64 @rt_intern(ptr @.str.sym.250)
  store i64 %t3644, ptr @.sym.slot.251
  br label %interned1532
interned1532:
  %t3645 = phi i64 [ %t3642, %else1525 ], [ %t3644, %intern1531 ]
  %t3646 = call i64 @rt_vector_set(i64 %t3619, i64 0, i64 %t3645)
  %t3647 = call i64 @rt_vector_set(i64 %t3619, i64 8, i64 %t3618)
  ret i64 %t3613
else1508:
  %t3648 = or i64 %t3574, 280
  %t3649 = and i64 %t3648, 7
  %t3650 = icmp eq i64 %t3649, 0
  br i1 %t3650, label %fixfast1533, label %fixslow1534
fixfast1533:
  %t3651 = icmp eq i64 %t3574, 280
  %t3652 = select i1 %t3651, i64 257, i64 1
  br label %fixmerge1535
fixslow1534:
  %t3653 = call i64 @rt_num_eq(i64 %t3574, i64 280)
  br label %fixmerge1535
fixmerge1535:
  %t3654 = phi i64 [ %t3652, %fixfast1533 ], [ %t3653, %fixslow1534 ]
  %t3655 = icmp ne i64 %t3654, 1
  br i1 %t3655, label %then1536, label %else1537
then1536:
  %t3656 = or i64 %t3551, 8
  %t3657 = and i64 %t3656, 7
  %t3658 = icmp eq i64 %t3657, 0
  br i1 %t3658, label %fixfast1538, label %fixslow1539
fixfast1538:
  %t3659 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3551, i64 8)
  %t3660 = extractvalue {i64, i1} %t3659, 0
  %t3661 = extractvalue {i64, i1} %t3659, 1
  br i1 %t3661, label %fixslow1539, label %fixmerge1540
fixslow1539:
  %t3662 = call i64 @rt_add(i64 %t3551, i64 8)
  br label %fixmerge1540
fixmerge1540:
  %t3663 = phi i64 [ %t3660, %fixfast1538 ], [ %t3662, %fixslow1539 ]
  %t3664 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t3664)
  %t3665 = call fastcc i64 @"emit.internal:code:rd-view-past"(i64 %t3664, i64 3, i64 %t3553, i64 %t3570, i64 %t3663, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3666 = icmp ne i64 %t3665, 1
  br i1 %t3666, label %then1541, label %else1542
then1541:
  %t3667 = or i64 %t3551, 8
  %t3668 = and i64 %t3667, 7
  %t3669 = icmp eq i64 %t3668, 0
  br i1 %t3669, label %fixfast1544, label %fixslow1545
fixfast1544:
  %t3670 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3551, i64 8)
  %t3671 = extractvalue {i64, i1} %t3670, 0
  %t3672 = extractvalue {i64, i1} %t3670, 1
  br i1 %t3672, label %fixslow1545, label %fixmerge1546
fixslow1545:
  %t3673 = call i64 @rt_add(i64 %t3551, i64 8)
  br label %fixmerge1546
fixmerge1546:
  %t3674 = phi i64 [ %t3671, %fixfast1544 ], [ %t3673, %fixslow1545 ]
  %t3675 = call i64 @rt_string_ref(i64 %t3665, i64 %t3674)
  %t3676 = load i64, ptr @"emit.internal:rd-delim?"
  call void @rt_check_callable(i64 %t3676)
  %t3677 = call fastcc i64 @"emit.internal:code:rd-delim?"(i64 %t3676, i64 1, i64 %t3675, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3678 = call i64 @rt_not(i64 %t3677)
  br label %merge1543
else1542:
  br label %merge1543
merge1543:
  %t3679 = phi i64 [ %t3678, %fixmerge1546 ], [ 1, %else1542 ]
  %t3680 = icmp ne i64 %t3679, 1
  br i1 %t3680, label %then1547, label %else1548
then1547:
  %t3681 = load i64, ptr @.sym.slot.245
  %t3682 = icmp eq i64 %t3681, 0
  br i1 %t3682, label %intern1549, label %interned1550
intern1549:
  %t3683 = call i64 @rt_intern(ptr @.str.sym.244)
  store i64 %t3683, ptr @.sym.slot.245
  br label %interned1550
interned1550:
  %t3684 = phi i64 [ %t3681, %then1547 ], [ %t3683, %intern1549 ]
  %t3685 = or i64 %a2, 8
  %t3686 = and i64 %t3685, 7
  %t3687 = icmp eq i64 %t3686, 0
  br i1 %t3687, label %fixfast1551, label %fixslow1552
fixfast1551:
  %t3688 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t3689 = extractvalue {i64, i1} %t3688, 0
  %t3690 = extractvalue {i64, i1} %t3688, 1
  br i1 %t3690, label %fixslow1552, label %fixmerge1553
fixslow1552:
  %t3691 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1553
fixmerge1553:
  %t3692 = phi i64 [ %t3689, %fixfast1551 ], [ %t3691, %fixslow1552 ]
  %t3693 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3693)
  %t3694 = musttail call fastcc i64 @"emit.internal:code:rd-fail"(i64 %t3693, i64 2, i64 %t3684, i64 %t3692, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3694
else1548:
  %t3695 = icmp ne i64 %t3576, 1
  br i1 %t3695, label %then1554, label %else1555
then1554:
  %t3696 = call i64 @rt_cdr(i64 %t3576)
  %t3697 = call i64 @rt_vector_ref(i64 %t3696, i64 0)
  %t3698 = load i64, ptr @.sym.slot.225
  %t3699 = icmp eq i64 %t3698, 0
  br i1 %t3699, label %intern1556, label %interned1557
intern1556:
  %t3700 = call i64 @rt_intern(ptr @.str.sym.224)
  store i64 %t3700, ptr @.sym.slot.225
  br label %interned1557
interned1557:
  %t3701 = phi i64 [ %t3698, %then1554 ], [ %t3700, %intern1556 ]
  %t3702 = call i64 @rt_eq_p(i64 %t3697, i64 %t3701)
  %t3703 = icmp ne i64 %t3702, 1
  br i1 %t3703, label %then1558, label %else1559
then1558:
  %t3704 = load i64, ptr @"emit.internal:rd-placeholder"
  call void @rt_check_callable(i64 %t3704)
  %t3705 = call fastcc i64 @"emit.internal:code:rd-placeholder"(i64 %t3704, i64 2, i64 %a3, i64 %t3576, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3706 = or i64 %t3551, 8
  %t3707 = and i64 %t3706, 7
  %t3708 = icmp eq i64 %t3707, 0
  br i1 %t3708, label %fixfast1560, label %fixslow1561
fixfast1560:
  %t3709 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3551, i64 8)
  %t3710 = extractvalue {i64, i1} %t3709, 0
  %t3711 = extractvalue {i64, i1} %t3709, 1
  br i1 %t3711, label %fixslow1561, label %fixmerge1562
fixslow1561:
  %t3712 = call i64 @rt_add(i64 %t3551, i64 8)
  br label %fixmerge1562
fixmerge1562:
  %t3713 = phi i64 [ %t3710, %fixfast1560 ], [ %t3712, %fixslow1561 ]
  %t3714 = call i64 @rt_cons(i64 %t3705, i64 %t3713)
  ret i64 %t3714
else1559:
  %t3715 = call i64 @rt_vector_ref(i64 %t3696, i64 8)
  %t3716 = or i64 %t3551, 8
  %t3717 = and i64 %t3716, 7
  %t3718 = icmp eq i64 %t3717, 0
  br i1 %t3718, label %fixfast1563, label %fixslow1564
fixfast1563:
  %t3719 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3551, i64 8)
  %t3720 = extractvalue {i64, i1} %t3719, 0
  %t3721 = extractvalue {i64, i1} %t3719, 1
  br i1 %t3721, label %fixslow1564, label %fixmerge1565
fixslow1564:
  %t3722 = call i64 @rt_add(i64 %t3551, i64 8)
  br label %fixmerge1565
fixmerge1565:
  %t3723 = phi i64 [ %t3720, %fixfast1563 ], [ %t3722, %fixslow1564 ]
  %t3724 = call i64 @rt_cons(i64 %t3715, i64 %t3723)
  ret i64 %t3724
else1555:
  %t3725 = load i64, ptr @.sym.slot.253
  %t3726 = icmp eq i64 %t3725, 0
  br i1 %t3726, label %intern1566, label %interned1567
intern1566:
  %t3727 = call i64 @rt_intern(ptr @.str.sym.252)
  store i64 %t3727, ptr @.sym.slot.253
  br label %interned1567
interned1567:
  %t3728 = phi i64 [ %t3725, %else1555 ], [ %t3727, %intern1566 ]
  %t3729 = or i64 %a2, 8
  %t3730 = and i64 %t3729, 7
  %t3731 = icmp eq i64 %t3730, 0
  br i1 %t3731, label %fixfast1568, label %fixslow1569
fixfast1568:
  %t3732 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t3733 = extractvalue {i64, i1} %t3732, 0
  %t3734 = extractvalue {i64, i1} %t3732, 1
  br i1 %t3734, label %fixslow1569, label %fixmerge1570
fixslow1569:
  %t3735 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1570
fixmerge1570:
  %t3736 = phi i64 [ %t3733, %fixfast1568 ], [ %t3735, %fixslow1569 ]
  %t3737 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3737)
  %t3738 = musttail call fastcc i64 @"emit.internal:code:rd-fail"(i64 %t3737, i64 2, i64 %t3728, i64 %t3736, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3738
else1537:
  %t3739 = load i64, ptr @.sym.slot.245
  %t3740 = icmp eq i64 %t3739, 0
  br i1 %t3740, label %intern1571, label %interned1572
intern1571:
  %t3741 = call i64 @rt_intern(ptr @.str.sym.244)
  store i64 %t3741, ptr @.sym.slot.245
  br label %interned1572
interned1572:
  %t3742 = phi i64 [ %t3739, %else1537 ], [ %t3741, %intern1571 ]
  %t3743 = or i64 %a2, 8
  %t3744 = and i64 %t3743, 7
  %t3745 = icmp eq i64 %t3744, 0
  br i1 %t3745, label %fixfast1573, label %fixslow1574
fixfast1573:
  %t3746 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t3747 = extractvalue {i64, i1} %t3746, 0
  %t3748 = extractvalue {i64, i1} %t3746, 1
  br i1 %t3748, label %fixslow1574, label %fixmerge1575
fixslow1574:
  %t3749 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1575
fixmerge1575:
  %t3750 = phi i64 [ %t3747, %fixfast1573 ], [ %t3749, %fixslow1574 ]
  %t3751 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3751)
  %t3752 = musttail call fastcc i64 @"emit.internal:code:rd-fail"(i64 %t3751, i64 2, i64 %t3742, i64 %t3750, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3752
}

define fastcc i64 @"emit.internal:code:rd-hash"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3756 = icmp eq i64 %argc, 4
  br i1 %t3756, label %argok1577, label %arityerr1576
arityerr1576:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.255)
  unreachable
argok1577:
  %t3757 = or i64 %a1, %a2
  %t3758 = and i64 %t3757, 7
  %t3759 = icmp eq i64 %t3758, 0
  br i1 %t3759, label %fixfast1578, label %fixslow1579
fixfast1578:
  %t3760 = icmp slt i64 %a1, %a2
  %t3761 = select i1 %t3760, i64 257, i64 1
  br label %fixmerge1580
fixslow1579:
  %t3762 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge1580
fixmerge1580:
  %t3763 = phi i64 [ %t3761, %fixfast1578 ], [ %t3762, %fixslow1579 ]
  %t3764 = icmp ne i64 %t3763, 1
  br i1 %t3764, label %then1581, label %else1582
then1581:
  br label %merge1583
else1582:
  %t3765 = or i64 %a1, %a2
  %t3766 = and i64 %t3765, 7
  %t3767 = icmp eq i64 %t3766, 0
  br i1 %t3767, label %fixfast1584, label %fixslow1585
fixfast1584:
  %t3768 = icmp eq i64 %a1, %a2
  %t3769 = select i1 %t3768, i64 257, i64 1
  br label %fixmerge1586
fixslow1585:
  %t3770 = call i64 @rt_num_eq(i64 %a1, i64 %a2)
  br label %fixmerge1586
fixmerge1586:
  %t3771 = phi i64 [ %t3769, %fixfast1584 ], [ %t3770, %fixslow1585 ]
  br label %merge1583
merge1583:
  %t3772 = phi i64 [ 257, %then1581 ], [ %t3771, %fixmerge1586 ]
  %t3773 = icmp ne i64 %t3772, 1
  br i1 %t3773, label %then1587, label %else1588
then1587:
  %t3774 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t3774)
  %t3775 = call fastcc i64 @"emit.internal:code:rd-refill"(i64 %t3774, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3776 = icmp ne i64 %t3775, 1
  br i1 %t3776, label %then1589, label %else1590
then1589:
  %t3777 = call i64 @rt_string_length(i64 %t3775)
  %t3778 = load i64, ptr @"emit.internal:rd-hash"
  call void @rt_check_callable(i64 %t3778)
  %t3779 = musttail call fastcc i64 @"emit.internal:code:rd-hash"(i64 %t3778, i64 4, i64 %t3775, i64 %t3777, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3779
else1590:
  %t3780 = load i64, ptr @.sym.slot.257
  %t3781 = icmp eq i64 %t3780, 0
  br i1 %t3781, label %intern1591, label %interned1592
intern1591:
  %t3782 = call i64 @rt_intern(ptr @.str.sym.256)
  store i64 %t3782, ptr @.sym.slot.257
  br label %interned1592
interned1592:
  %t3783 = phi i64 [ %t3780, %else1590 ], [ %t3782, %intern1591 ]
  %t3784 = or i64 %a2, 8
  %t3785 = and i64 %t3784, 7
  %t3786 = icmp eq i64 %t3785, 0
  br i1 %t3786, label %fixfast1593, label %fixslow1594
fixfast1593:
  %t3787 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t3788 = extractvalue {i64, i1} %t3787, 0
  %t3789 = extractvalue {i64, i1} %t3787, 1
  br i1 %t3789, label %fixslow1594, label %fixmerge1595
fixslow1594:
  %t3790 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1595
fixmerge1595:
  %t3791 = phi i64 [ %t3788, %fixfast1593 ], [ %t3790, %fixslow1594 ]
  %t3792 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3792)
  %t3793 = musttail call fastcc i64 @"emit.internal:code:rd-fail"(i64 %t3792, i64 2, i64 %t3783, i64 %t3791, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3793
else1588:
  %t3794 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t3795 = call i64 @rt_char_to_integer(i64 %t3794)
  %t3796 = or i64 %t3795, 928
  %t3797 = and i64 %t3796, 7
  %t3798 = icmp eq i64 %t3797, 0
  br i1 %t3798, label %fixfast1596, label %fixslow1597
fixfast1596:
  %t3799 = icmp eq i64 %t3795, 928
  %t3800 = select i1 %t3799, i64 257, i64 1
  br label %fixmerge1598
fixslow1597:
  %t3801 = call i64 @rt_num_eq(i64 %t3795, i64 928)
  br label %fixmerge1598
fixmerge1598:
  %t3802 = phi i64 [ %t3800, %fixfast1596 ], [ %t3801, %fixslow1597 ]
  %t3803 = icmp ne i64 %t3802, 1
  br i1 %t3803, label %then1599, label %else1600
then1599:
  br label %merge1601
else1600:
  %t3804 = or i64 %t3795, 816
  %t3805 = and i64 %t3804, 7
  %t3806 = icmp eq i64 %t3805, 0
  br i1 %t3806, label %fixfast1602, label %fixslow1603
fixfast1602:
  %t3807 = icmp eq i64 %t3795, 816
  %t3808 = select i1 %t3807, i64 257, i64 1
  br label %fixmerge1604
fixslow1603:
  %t3809 = call i64 @rt_num_eq(i64 %t3795, i64 816)
  br label %fixmerge1604
fixmerge1604:
  %t3810 = phi i64 [ %t3808, %fixfast1602 ], [ %t3809, %fixslow1603 ]
  br label %merge1601
merge1601:
  %t3811 = phi i64 [ 257, %then1599 ], [ %t3810, %fixmerge1604 ]
  %t3812 = icmp ne i64 %t3811, 1
  br i1 %t3812, label %then1605, label %else1606
then1605:
  %t3813 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t3813)
  %t3814 = call fastcc i64 @"emit.internal:code:rd-token-end"(i64 %t3813, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3815 = load i64, ptr @"emit.internal:rd-latest"
  call void @rt_check_callable(i64 %t3815)
  %t3816 = call fastcc i64 @"emit.internal:code:rd-latest"(i64 %t3815, i64 2, i64 %a0, i64 %t3814, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3817 = call i64 @rt_substring(i64 %t3816, i64 %a2, i64 %t3814)
  %t3818 = ptrtoint ptr @.str.obj.259 to i64
  %t3819 = or i64 %t3818, 7
  %t3820 = call i64 @rt_string_eq(i64 %t3817, i64 %t3819)
  %t3821 = icmp ne i64 %t3820, 1
  br i1 %t3821, label %then1607, label %else1608
then1607:
  %t3822 = or i64 %a2, 8
  %t3823 = and i64 %t3822, 7
  %t3824 = icmp eq i64 %t3823, 0
  br i1 %t3824, label %fixfast1609, label %fixslow1610
fixfast1609:
  %t3825 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3826 = extractvalue {i64, i1} %t3825, 0
  %t3827 = extractvalue {i64, i1} %t3825, 1
  br i1 %t3827, label %fixslow1610, label %fixmerge1611
fixslow1610:
  %t3828 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1611
fixmerge1611:
  %t3829 = phi i64 [ %t3826, %fixfast1609 ], [ %t3828, %fixslow1610 ]
  %t3830 = call i64 @rt_cons(i64 257, i64 %t3829)
  ret i64 %t3830
else1608:
  %t3831 = ptrtoint ptr @.str.obj.261 to i64
  %t3832 = or i64 %t3831, 7
  %t3833 = call i64 @rt_string_eq(i64 %t3817, i64 %t3832)
  %t3834 = icmp ne i64 %t3833, 1
  br i1 %t3834, label %then1612, label %else1613
then1612:
  %t3835 = or i64 %a2, 32
  %t3836 = and i64 %t3835, 7
  %t3837 = icmp eq i64 %t3836, 0
  br i1 %t3837, label %fixfast1614, label %fixslow1615
fixfast1614:
  %t3838 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 32)
  %t3839 = extractvalue {i64, i1} %t3838, 0
  %t3840 = extractvalue {i64, i1} %t3838, 1
  br i1 %t3840, label %fixslow1615, label %fixmerge1616
fixslow1615:
  %t3841 = call i64 @rt_add(i64 %a2, i64 32)
  br label %fixmerge1616
fixmerge1616:
  %t3842 = phi i64 [ %t3839, %fixfast1614 ], [ %t3841, %fixslow1615 ]
  %t3843 = call i64 @rt_cons(i64 257, i64 %t3842)
  ret i64 %t3843
else1613:
  %t3844 = ptrtoint ptr @.str.obj.263 to i64
  %t3845 = or i64 %t3844, 7
  %t3846 = call i64 @rt_string_eq(i64 %t3817, i64 %t3845)
  %t3847 = icmp ne i64 %t3846, 1
  br i1 %t3847, label %then1617, label %else1618
then1617:
  %t3848 = or i64 %a2, 8
  %t3849 = and i64 %t3848, 7
  %t3850 = icmp eq i64 %t3849, 0
  br i1 %t3850, label %fixfast1619, label %fixslow1620
fixfast1619:
  %t3851 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3852 = extractvalue {i64, i1} %t3851, 0
  %t3853 = extractvalue {i64, i1} %t3851, 1
  br i1 %t3853, label %fixslow1620, label %fixmerge1621
fixslow1620:
  %t3854 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1621
fixmerge1621:
  %t3855 = phi i64 [ %t3852, %fixfast1619 ], [ %t3854, %fixslow1620 ]
  %t3856 = call i64 @rt_cons(i64 1, i64 %t3855)
  ret i64 %t3856
else1618:
  %t3857 = ptrtoint ptr @.str.obj.265 to i64
  %t3858 = or i64 %t3857, 7
  %t3859 = call i64 @rt_string_eq(i64 %t3817, i64 %t3858)
  %t3860 = icmp ne i64 %t3859, 1
  br i1 %t3860, label %then1622, label %else1623
then1622:
  %t3861 = or i64 %a2, 40
  %t3862 = and i64 %t3861, 7
  %t3863 = icmp eq i64 %t3862, 0
  br i1 %t3863, label %fixfast1624, label %fixslow1625
fixfast1624:
  %t3864 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 40)
  %t3865 = extractvalue {i64, i1} %t3864, 0
  %t3866 = extractvalue {i64, i1} %t3864, 1
  br i1 %t3866, label %fixslow1625, label %fixmerge1626
fixslow1625:
  %t3867 = call i64 @rt_add(i64 %a2, i64 40)
  br label %fixmerge1626
fixmerge1626:
  %t3868 = phi i64 [ %t3865, %fixfast1624 ], [ %t3867, %fixslow1625 ]
  %t3869 = call i64 @rt_cons(i64 1, i64 %t3868)
  ret i64 %t3869
else1623:
  %t3870 = load i64, ptr @.sym.slot.267
  %t3871 = icmp eq i64 %t3870, 0
  br i1 %t3871, label %intern1627, label %interned1628
intern1627:
  %t3872 = call i64 @rt_intern(ptr @.str.sym.266)
  store i64 %t3872, ptr @.sym.slot.267
  br label %interned1628
interned1628:
  %t3873 = phi i64 [ %t3870, %else1623 ], [ %t3872, %intern1627 ]
  %t3874 = or i64 %a2, 8
  %t3875 = and i64 %t3874, 7
  %t3876 = icmp eq i64 %t3875, 0
  br i1 %t3876, label %fixfast1629, label %fixslow1630
fixfast1629:
  %t3877 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t3878 = extractvalue {i64, i1} %t3877, 0
  %t3879 = extractvalue {i64, i1} %t3877, 1
  br i1 %t3879, label %fixslow1630, label %fixmerge1631
fixslow1630:
  %t3880 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1631
fixmerge1631:
  %t3881 = phi i64 [ %t3878, %fixfast1629 ], [ %t3880, %fixslow1630 ]
  %t3882 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3882)
  %t3883 = musttail call fastcc i64 @"emit.internal:code:rd-fail"(i64 %t3882, i64 2, i64 %t3873, i64 %t3881, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3883
else1606:
  %t3884 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t3885 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t3885)
  %t3886 = call fastcc i64 @"emit.internal:code:rd-digit?"(i64 %t3885, i64 1, i64 %t3884, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3887 = icmp ne i64 %t3886, 1
  br i1 %t3887, label %then1632, label %else1633
then1632:
  %t3888 = load i64, ptr @"emit.internal:rd-label"
  call void @rt_check_callable(i64 %t3888)
  %t3889 = musttail call fastcc i64 @"emit.internal:code:rd-label"(i64 %t3888, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3889
else1633:
  %t3890 = or i64 %t3795, 736
  %t3891 = and i64 %t3890, 7
  %t3892 = icmp eq i64 %t3891, 0
  br i1 %t3892, label %fixfast1634, label %fixslow1635
fixfast1634:
  %t3893 = icmp eq i64 %t3795, 736
  %t3894 = select i1 %t3893, i64 257, i64 1
  br label %fixmerge1636
fixslow1635:
  %t3895 = call i64 @rt_num_eq(i64 %t3795, i64 736)
  br label %fixmerge1636
fixmerge1636:
  %t3896 = phi i64 [ %t3894, %fixfast1634 ], [ %t3895, %fixslow1635 ]
  %t3897 = icmp ne i64 %t3896, 1
  br i1 %t3897, label %then1637, label %else1638
then1637:
  %t3898 = load i64, ptr @"emit.internal:rd-char"
  call void @rt_check_callable(i64 %t3898)
  %t3899 = musttail call fastcc i64 @"emit.internal:code:rd-char"(i64 %t3898, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3899
else1638:
  %t3900 = or i64 %t3795, 320
  %t3901 = and i64 %t3900, 7
  %t3902 = icmp eq i64 %t3901, 0
  br i1 %t3902, label %fixfast1639, label %fixslow1640
fixfast1639:
  %t3903 = icmp eq i64 %t3795, 320
  %t3904 = select i1 %t3903, i64 257, i64 1
  br label %fixmerge1641
fixslow1640:
  %t3905 = call i64 @rt_num_eq(i64 %t3795, i64 320)
  br label %fixmerge1641
fixmerge1641:
  %t3906 = phi i64 [ %t3904, %fixfast1639 ], [ %t3905, %fixslow1640 ]
  %t3907 = icmp ne i64 %t3906, 1
  br i1 %t3907, label %then1642, label %else1643
then1642:
  %t3908 = or i64 %a2, 8
  %t3909 = and i64 %t3908, 7
  %t3910 = icmp eq i64 %t3909, 0
  br i1 %t3910, label %fixfast1644, label %fixslow1645
fixfast1644:
  %t3911 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3912 = extractvalue {i64, i1} %t3911, 0
  %t3913 = extractvalue {i64, i1} %t3911, 1
  br i1 %t3913, label %fixslow1645, label %fixmerge1646
fixslow1645:
  %t3914 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1646
fixmerge1646:
  %t3915 = phi i64 [ %t3912, %fixfast1644 ], [ %t3914, %fixslow1645 ]
  %t3916 = or i64 %a2, 8
  %t3917 = and i64 %t3916, 7
  %t3918 = icmp eq i64 %t3917, 0
  br i1 %t3918, label %fixfast1647, label %fixslow1648
fixfast1647:
  %t3919 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t3920 = extractvalue {i64, i1} %t3919, 0
  %t3921 = extractvalue {i64, i1} %t3919, 1
  br i1 %t3921, label %fixslow1648, label %fixmerge1649
fixslow1648:
  %t3922 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1649
fixmerge1649:
  %t3923 = phi i64 [ %t3920, %fixfast1647 ], [ %t3922, %fixslow1648 ]
  %t3924 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t3924)
  %t3925 = call fastcc i64 @"emit.internal:code:rd-list"(i64 %t3924, i64 6, i64 %a0, i64 %a1, i64 %t3915, i64 2, i64 %a3, i64 %t3923, i64 0, i64 0, ptr null)
  %t3926 = call i64 @rt_cdr(i64 %t3925)
  %t3927 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t3927)
  %t3928 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t3927, i64 1, i64 %t3926, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3929 = icmp ne i64 %t3928, 1
  br i1 %t3929, label %then1650, label %else1651
then1650:
  ret i64 %t3925
else1651:
  %t3930 = call i64 @rt_car(i64 %t3925)
  %t3931 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t3931)
  %t3932 = call fastcc i64 @"emit.internal:code:list->vector"(i64 %t3931, i64 1, i64 %t3930, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3933 = call i64 @rt_cdr(i64 %t3925)
  %t3934 = call i64 @rt_cons(i64 %t3932, i64 %t3933)
  ret i64 %t3934
else1643:
  %t3935 = or i64 %t3795, 472
  %t3936 = and i64 %t3935, 7
  %t3937 = icmp eq i64 %t3936, 0
  br i1 %t3937, label %fixfast1652, label %fixslow1653
fixfast1652:
  %t3938 = icmp eq i64 %t3795, 472
  %t3939 = select i1 %t3938, i64 257, i64 1
  br label %fixmerge1654
fixslow1653:
  %t3940 = call i64 @rt_num_eq(i64 %t3795, i64 472)
  br label %fixmerge1654
fixmerge1654:
  %t3941 = phi i64 [ %t3939, %fixfast1652 ], [ %t3940, %fixslow1653 ]
  %t3942 = icmp ne i64 %t3941, 1
  br i1 %t3942, label %then1655, label %else1656
then1655:
  %t3943 = load i64, ptr @"emit.internal:rd-state-child"
  call void @rt_check_callable(i64 %t3943)
  %t3944 = call fastcc i64 @"emit.internal:code:rd-state-child"(i64 %t3943, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3945 = or i64 %a2, 8
  %t3946 = and i64 %t3945, 7
  %t3947 = icmp eq i64 %t3946, 0
  br i1 %t3947, label %fixfast1657, label %fixslow1658
fixfast1657:
  %t3948 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3949 = extractvalue {i64, i1} %t3948, 0
  %t3950 = extractvalue {i64, i1} %t3948, 1
  br i1 %t3950, label %fixslow1658, label %fixmerge1659
fixslow1658:
  %t3951 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1659
fixmerge1659:
  %t3952 = phi i64 [ %t3949, %fixfast1657 ], [ %t3951, %fixslow1658 ]
  %t3953 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t3953)
  %t3954 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t3953, i64 4, i64 %a0, i64 %a1, i64 %t3952, i64 %t3944, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3955 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t3955)
  %t3956 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t3955, i64 4, i64 %a0, i64 %a1, i64 %t3954, i64 %t3944, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3957 = load i64, ptr @"emit.internal:rd-finish"
  call void @rt_check_callable(i64 %t3957)
  %t3958 = call fastcc i64 @"emit.internal:code:rd-finish"(i64 %t3957, i64 2, i64 %t3944, i64 %t3956, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3959 = call i64 @rt_cdr(i64 %t3958)
  %t3960 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t3960)
  %t3961 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t3960, i64 1, i64 %t3959, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3962 = icmp ne i64 %t3961, 1
  br i1 %t3962, label %then1660, label %else1661
then1660:
  ret i64 %t3958
else1661:
  %t3963 = call i64 @rt_cdr(i64 %t3958)
  %t3964 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t3964)
  %t3965 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t3964, i64 4, i64 %a0, i64 %a1, i64 %t3963, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3966 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t3966)
  %t3967 = musttail call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t3966, i64 4, i64 %a0, i64 %a1, i64 %t3965, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3967
else1656:
  %t3968 = or i64 %t3795, 936
  %t3969 = and i64 %t3968, 7
  %t3970 = icmp eq i64 %t3969, 0
  br i1 %t3970, label %fixfast1662, label %fixslow1663
fixfast1662:
  %t3971 = icmp eq i64 %t3795, 936
  %t3972 = select i1 %t3971, i64 257, i64 1
  br label %fixmerge1664
fixslow1663:
  %t3973 = call i64 @rt_num_eq(i64 %t3795, i64 936)
  br label %fixmerge1664
fixmerge1664:
  %t3974 = phi i64 [ %t3972, %fixfast1662 ], [ %t3973, %fixslow1663 ]
  %t3975 = icmp ne i64 %t3974, 1
  br i1 %t3975, label %then1665, label %else1666
then1665:
  %t3976 = or i64 %a2, 16
  %t3977 = and i64 %t3976, 7
  %t3978 = icmp eq i64 %t3977, 0
  br i1 %t3978, label %fixfast1668, label %fixslow1669
fixfast1668:
  %t3979 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t3980 = extractvalue {i64, i1} %t3979, 0
  %t3981 = extractvalue {i64, i1} %t3979, 1
  br i1 %t3981, label %fixslow1669, label %fixmerge1670
fixslow1669:
  %t3982 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge1670
fixmerge1670:
  %t3983 = phi i64 [ %t3980, %fixfast1668 ], [ %t3982, %fixslow1669 ]
  %t3984 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t3984)
  %t3985 = call fastcc i64 @"emit.internal:code:rd-view-past"(i64 %t3984, i64 3, i64 %a0, i64 %a1, i64 %t3983, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3986 = icmp ne i64 %t3985, 1
  br i1 %t3986, label %then1671, label %else1672
then1671:
  %t3987 = or i64 %a2, 8
  %t3988 = and i64 %t3987, 7
  %t3989 = icmp eq i64 %t3988, 0
  br i1 %t3989, label %fixfast1674, label %fixslow1675
fixfast1674:
  %t3990 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3991 = extractvalue {i64, i1} %t3990, 0
  %t3992 = extractvalue {i64, i1} %t3990, 1
  br i1 %t3992, label %fixslow1675, label %fixmerge1676
fixslow1675:
  %t3993 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1676
fixmerge1676:
  %t3994 = phi i64 [ %t3991, %fixfast1674 ], [ %t3993, %fixslow1675 ]
  %t3995 = call i64 @rt_string_ref(i64 %t3985, i64 %t3994)
  %t3996 = call i64 @rt_char_to_integer(i64 %t3995)
  %t3997 = or i64 %t3996, 448
  %t3998 = and i64 %t3997, 7
  %t3999 = icmp eq i64 %t3998, 0
  br i1 %t3999, label %fixfast1677, label %fixslow1678
fixfast1677:
  %t4000 = icmp eq i64 %t3996, 448
  %t4001 = select i1 %t4000, i64 257, i64 1
  br label %fixmerge1679
fixslow1678:
  %t4002 = call i64 @rt_num_eq(i64 %t3996, i64 448)
  br label %fixmerge1679
fixmerge1679:
  %t4003 = phi i64 [ %t4001, %fixfast1677 ], [ %t4002, %fixslow1678 ]
  %t4004 = icmp ne i64 %t4003, 1
  br i1 %t4004, label %then1680, label %else1681
then1680:
  %t4005 = or i64 %a2, 16
  %t4006 = and i64 %t4005, 7
  %t4007 = icmp eq i64 %t4006, 0
  br i1 %t4007, label %fixfast1683, label %fixslow1684
fixfast1683:
  %t4008 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t4009 = extractvalue {i64, i1} %t4008, 0
  %t4010 = extractvalue {i64, i1} %t4008, 1
  br i1 %t4010, label %fixslow1684, label %fixmerge1685
fixslow1684:
  %t4011 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge1685
fixmerge1685:
  %t4012 = phi i64 [ %t4009, %fixfast1683 ], [ %t4011, %fixslow1684 ]
  %t4013 = call i64 @rt_string_ref(i64 %t3985, i64 %t4012)
  %t4014 = call i64 @rt_char_to_integer(i64 %t4013)
  %t4015 = or i64 %t4014, 320
  %t4016 = and i64 %t4015, 7
  %t4017 = icmp eq i64 %t4016, 0
  br i1 %t4017, label %fixfast1686, label %fixslow1687
fixfast1686:
  %t4018 = icmp eq i64 %t4014, 320
  %t4019 = select i1 %t4018, i64 257, i64 1
  br label %fixmerge1688
fixslow1687:
  %t4020 = call i64 @rt_num_eq(i64 %t4014, i64 320)
  br label %fixmerge1688
fixmerge1688:
  %t4021 = phi i64 [ %t4019, %fixfast1686 ], [ %t4020, %fixslow1687 ]
  br label %merge1682
else1681:
  br label %merge1682
merge1682:
  %t4022 = phi i64 [ %t4021, %fixmerge1688 ], [ 1, %else1681 ]
  br label %merge1673
else1672:
  br label %merge1673
merge1673:
  %t4023 = phi i64 [ %t4022, %merge1682 ], [ 1, %else1672 ]
  br label %merge1667
else1666:
  br label %merge1667
merge1667:
  %t4024 = phi i64 [ %t4023, %merge1673 ], [ 1, %else1666 ]
  %t4025 = icmp ne i64 %t4024, 1
  br i1 %t4025, label %then1689, label %else1690
then1689:
  %t4026 = or i64 %a2, 24
  %t4027 = and i64 %t4026, 7
  %t4028 = icmp eq i64 %t4027, 0
  br i1 %t4028, label %fixfast1691, label %fixslow1692
fixfast1691:
  %t4029 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 24)
  %t4030 = extractvalue {i64, i1} %t4029, 0
  %t4031 = extractvalue {i64, i1} %t4029, 1
  br i1 %t4031, label %fixslow1692, label %fixmerge1693
fixslow1692:
  %t4032 = call i64 @rt_add(i64 %a2, i64 24)
  br label %fixmerge1693
fixmerge1693:
  %t4033 = phi i64 [ %t4030, %fixfast1691 ], [ %t4032, %fixslow1692 ]
  %t4034 = or i64 %a2, 8
  %t4035 = and i64 %t4034, 7
  %t4036 = icmp eq i64 %t4035, 0
  br i1 %t4036, label %fixfast1694, label %fixslow1695
fixfast1694:
  %t4037 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4038 = extractvalue {i64, i1} %t4037, 0
  %t4039 = extractvalue {i64, i1} %t4037, 1
  br i1 %t4039, label %fixslow1695, label %fixmerge1696
fixslow1695:
  %t4040 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1696
fixmerge1696:
  %t4041 = phi i64 [ %t4038, %fixfast1694 ], [ %t4040, %fixslow1695 ]
  %t4042 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t4042)
  %t4043 = call fastcc i64 @"emit.internal:code:rd-list"(i64 %t4042, i64 6, i64 %a0, i64 %a1, i64 %t4033, i64 2, i64 %a3, i64 %t4041, i64 0, i64 0, ptr null)
  %t4044 = call i64 @rt_cdr(i64 %t4043)
  %t4045 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4045)
  %t4046 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t4045, i64 1, i64 %t4044, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4047 = icmp ne i64 %t4046, 1
  br i1 %t4047, label %then1697, label %else1698
then1697:
  ret i64 %t4043
else1698:
  %t4048 = call i64 @rt_car(i64 %t4043)
  %t4049 = load i64, ptr @"emit.internal:list->bytevector"
  call void @rt_check_callable(i64 %t4049)
  %t4050 = call fastcc i64 @"emit.internal:code:list->bytevector"(i64 %t4049, i64 1, i64 %t4048, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4051 = call i64 @rt_cdr(i64 %t4043)
  %t4052 = call i64 @rt_cons(i64 %t4050, i64 %t4051)
  ret i64 %t4052
else1690:
  %t4053 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t4053)
  %t4054 = call fastcc i64 @"emit.internal:code:rd-token-end"(i64 %t4053, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4055 = load i64, ptr @"emit.internal:rd-latest"
  call void @rt_check_callable(i64 %t4055)
  %t4056 = call fastcc i64 @"emit.internal:code:rd-latest"(i64 %t4055, i64 2, i64 %a0, i64 %t4054, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4057 = or i64 %a2, 8
  %t4058 = and i64 %t4057, 7
  %t4059 = icmp eq i64 %t4058, 0
  br i1 %t4059, label %fixfast1699, label %fixslow1700
fixfast1699:
  %t4060 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4061 = extractvalue {i64, i1} %t4060, 0
  %t4062 = extractvalue {i64, i1} %t4060, 1
  br i1 %t4062, label %fixslow1700, label %fixmerge1701
fixslow1700:
  %t4063 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1701
fixmerge1701:
  %t4064 = phi i64 [ %t4061, %fixfast1699 ], [ %t4063, %fixslow1700 ]
  %t4065 = call i64 @rt_substring(i64 %t4056, i64 %t4064, i64 %t4054)
  %t4066 = load i64, ptr @"emit.internal:rd-number"
  call void @rt_check_callable(i64 %t4066)
  %t4067 = call fastcc i64 @"emit.internal:code:rd-number"(i64 %t4066, i64 2, i64 %t4065, i64 80, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4068 = load i64, ptr @"emit.internal:rd-number-reason?"
  call void @rt_check_callable(i64 %t4068)
  %t4069 = call fastcc i64 @"emit.internal:code:rd-number-reason?"(i64 %t4068, i64 1, i64 %t4067, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4070 = icmp ne i64 %t4069, 1
  br i1 %t4070, label %then1702, label %else1703
then1702:
  %t4071 = or i64 %a2, 8
  %t4072 = and i64 %t4071, 7
  %t4073 = icmp eq i64 %t4072, 0
  br i1 %t4073, label %fixfast1704, label %fixslow1705
fixfast1704:
  %t4074 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4075 = extractvalue {i64, i1} %t4074, 0
  %t4076 = extractvalue {i64, i1} %t4074, 1
  br i1 %t4076, label %fixslow1705, label %fixmerge1706
fixslow1705:
  %t4077 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1706
fixmerge1706:
  %t4078 = phi i64 [ %t4075, %fixfast1704 ], [ %t4077, %fixslow1705 ]
  %t4079 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4079)
  %t4080 = musttail call fastcc i64 @"emit.internal:code:rd-fail"(i64 %t4079, i64 2, i64 %t4067, i64 %t4078, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4080
else1703:
  %t4081 = call i64 @rt_cons(i64 %t4067, i64 %t4054)
  ret i64 %t4081
}

define fastcc i64 @"emit.internal:code:rd-char-name"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4085 = icmp eq i64 %argc, 1
  br i1 %t4085, label %argok1708, label %arityerr1707
arityerr1707:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.269)
  unreachable
argok1708:
  %t4086 = ptrtoint ptr @.str.obj.271 to i64
  %t4087 = or i64 %t4086, 7
  %t4088 = call i64 @rt_string_eq(i64 %a0, i64 %t4087)
  %t4089 = icmp ne i64 %t4088, 1
  br i1 %t4089, label %then1709, label %else1710
then1709:
  %t4090 = call i64 @rt_integer_to_char(i64 56)
  ret i64 %t4090
else1710:
  %t4091 = ptrtoint ptr @.str.obj.273 to i64
  %t4092 = or i64 %t4091, 7
  %t4093 = call i64 @rt_string_eq(i64 %a0, i64 %t4092)
  %t4094 = icmp ne i64 %t4093, 1
  br i1 %t4094, label %then1711, label %else1712
then1711:
  %t4095 = call i64 @rt_integer_to_char(i64 64)
  ret i64 %t4095
else1712:
  %t4096 = ptrtoint ptr @.str.obj.275 to i64
  %t4097 = or i64 %t4096, 7
  %t4098 = call i64 @rt_string_eq(i64 %a0, i64 %t4097)
  %t4099 = icmp ne i64 %t4098, 1
  br i1 %t4099, label %then1713, label %else1714
then1713:
  %t4100 = call i64 @rt_integer_to_char(i64 1016)
  ret i64 %t4100
else1714:
  %t4101 = ptrtoint ptr @.str.obj.277 to i64
  %t4102 = or i64 %t4101, 7
  %t4103 = call i64 @rt_string_eq(i64 %a0, i64 %t4102)
  %t4104 = icmp ne i64 %t4103, 1
  br i1 %t4104, label %then1715, label %else1716
then1715:
  %t4105 = call i64 @rt_integer_to_char(i64 216)
  ret i64 %t4105
else1716:
  %t4106 = ptrtoint ptr @.str.obj.279 to i64
  %t4107 = or i64 %t4106, 7
  %t4108 = call i64 @rt_string_eq(i64 %a0, i64 %t4107)
  %t4109 = icmp ne i64 %t4108, 1
  br i1 %t4109, label %then1717, label %else1718
then1717:
  %t4110 = call i64 @rt_integer_to_char(i64 80)
  ret i64 %t4110
else1718:
  %t4111 = ptrtoint ptr @.str.obj.281 to i64
  %t4112 = or i64 %t4111, 7
  %t4113 = call i64 @rt_string_eq(i64 %a0, i64 %t4112)
  %t4114 = icmp ne i64 %t4113, 1
  br i1 %t4114, label %then1719, label %else1720
then1719:
  %t4115 = call i64 @rt_integer_to_char(i64 0)
  ret i64 %t4115
else1720:
  %t4116 = ptrtoint ptr @.str.obj.283 to i64
  %t4117 = or i64 %t4116, 7
  %t4118 = call i64 @rt_string_eq(i64 %a0, i64 %t4117)
  %t4119 = icmp ne i64 %t4118, 1
  br i1 %t4119, label %then1721, label %else1722
then1721:
  %t4120 = call i64 @rt_integer_to_char(i64 104)
  ret i64 %t4120
else1722:
  %t4121 = ptrtoint ptr @.str.obj.285 to i64
  %t4122 = or i64 %t4121, 7
  %t4123 = call i64 @rt_string_eq(i64 %a0, i64 %t4122)
  %t4124 = icmp ne i64 %t4123, 1
  br i1 %t4124, label %then1723, label %else1724
then1723:
  %t4125 = call i64 @rt_integer_to_char(i64 256)
  ret i64 %t4125
else1724:
  %t4126 = ptrtoint ptr @.str.obj.287 to i64
  %t4127 = or i64 %t4126, 7
  %t4128 = call i64 @rt_string_eq(i64 %a0, i64 %t4127)
  %t4129 = icmp ne i64 %t4128, 1
  br i1 %t4129, label %then1725, label %else1726
then1725:
  %t4130 = call i64 @rt_integer_to_char(i64 72)
  ret i64 %t4130
else1726:
  %t4131 = ptrtoint ptr @.str.obj.289 to i64
  %t4132 = or i64 %t4131, 7
  %t4133 = call i64 @rt_string_eq(i64 %a0, i64 %t4132)
  %t4134 = icmp ne i64 %t4133, 1
  br i1 %t4134, label %then1727, label %else1728
then1727:
  %t4135 = call i64 @rt_integer_to_char(i64 0)
  ret i64 %t4135
else1728:
  %t4136 = ptrtoint ptr @.str.obj.291 to i64
  %t4137 = or i64 %t4136, 7
  %t4138 = call i64 @rt_string_eq(i64 %a0, i64 %t4137)
  %t4139 = icmp ne i64 %t4138, 1
  br i1 %t4139, label %then1729, label %else1730
then1729:
  %t4140 = call i64 @rt_integer_to_char(i64 216)
  ret i64 %t4140
else1730:
  %t4141 = ptrtoint ptr @.str.obj.293 to i64
  %t4142 = or i64 %t4141, 7
  %t4143 = call i64 @rt_string_eq(i64 %a0, i64 %t4142)
  %t4144 = icmp ne i64 %t4143, 1
  br i1 %t4144, label %then1731, label %else1732
then1731:
  %t4145 = call i64 @rt_integer_to_char(i64 216)
  ret i64 %t4145
else1732:
  %t4146 = ptrtoint ptr @.str.obj.295 to i64
  %t4147 = or i64 %t4146, 7
  %t4148 = call i64 @rt_string_eq(i64 %a0, i64 %t4147)
  %t4149 = icmp ne i64 %t4148, 1
  br i1 %t4149, label %then1733, label %else1734
then1733:
  %t4150 = call i64 @rt_integer_to_char(i64 96)
  ret i64 %t4150
else1734:
  ret i64 1
}

define fastcc i64 @"emit.internal:code_1323"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4154 = icmp eq i64 %argc, 2
  br i1 %t4154, label %argok1736, label %arityerr1735
arityerr1735:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.297)
  unreachable
argok1736:
  %t4155 = call i64 @rt_flonum_p(i64 %a1)
  %t4156 = icmp ne i64 %t4155, 1
  br i1 %t4156, label %loopinit1737, label %loopgeneric1739
loopinit1737:
  %t4160 = and i64 %a1, -8
  %t4161 = inttoptr i64 %t4160 to ptr
  %t4162 = getelementptr i64, ptr %t4161, i64 1
  %t4163 = load double, ptr %t4162
  br label %floloop1738
floloop1738:
  %t4157 = phi i64 [ %a0, %loopinit1737 ], [ %t4191, %looparithdone1763 ]
  %t4158 = phi double [ %t4163, %loopinit1737 ], [ %t4233, %looparithdone1763 ]
  %t4159 = phi i64 [ %a1, %loopinit1737 ], [ 0, %looparithdone1763 ]
  %t4164 = and i64 %self, -8
  %t4165 = inttoptr i64 %t4164 to ptr
  %t4166 = getelementptr i64, ptr %t4165, i64 1
  %t4167 = load i64, ptr %t4166
  %t4168 = or i64 %t4157, %t4167
  %t4169 = and i64 %t4168, 7
  %t4170 = icmp eq i64 %t4169, 0
  br i1 %t4170, label %fixfast1740, label %fixslow1741
fixfast1740:
  %t4171 = icmp slt i64 %t4157, %t4167
  %t4172 = select i1 %t4171, i64 257, i64 1
  br label %fixmerge1742
fixslow1741:
  %t4173 = call i64 @rt_lt(i64 %t4157, i64 %t4167)
  br label %fixmerge1742
fixmerge1742:
  %t4174 = phi i64 [ %t4172, %fixfast1740 ], [ %t4173, %fixslow1741 ]
  %t4175 = icmp ne i64 %t4174, 1
  br i1 %t4175, label %then1743, label %else1744
then1743:
  %t4176 = and i64 %self, -8
  %t4177 = inttoptr i64 %t4176 to ptr
  %t4178 = getelementptr i64, ptr %t4177, i64 2
  %t4179 = load i64, ptr %t4178
  %t4180 = call i64 @rt_string_ref(i64 %t4179, i64 %t4157)
  %t4181 = load i64, ptr @"emit.internal:rd-hex-digit?"
  call void @rt_check_callable(i64 %t4181)
  %t4182 = call fastcc i64 @"emit.internal:code:rd-hex-digit?"(i64 %t4181, i64 1, i64 %t4180, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4183 = icmp ne i64 %t4182, 1
  br i1 %t4183, label %then1745, label %else1746
then1745:
  %t4184 = or i64 %t4157, 8
  %t4185 = and i64 %t4184, 7
  %t4186 = icmp eq i64 %t4185, 0
  br i1 %t4186, label %fixfast1747, label %fixslow1748
fixfast1747:
  %t4187 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4157, i64 8)
  %t4188 = extractvalue {i64, i1} %t4187, 0
  %t4189 = extractvalue {i64, i1} %t4187, 1
  br i1 %t4189, label %fixslow1748, label %fixmerge1749
fixslow1748:
  %t4190 = call i64 @rt_add(i64 %t4157, i64 8)
  br label %fixmerge1749
fixmerge1749:
  %t4191 = phi i64 [ %t4188, %fixfast1747 ], [ %t4190, %fixslow1748 ]
  %t4192 = call i64 @rt_flonum_p(i64 128)
  %t4193 = icmp ne i64 %t4192, 1
  br i1 %t4193, label %loopoperandflo1750, label %loopoperandtag1751
loopoperandflo1750:
  %t4194 = and i64 128, -8
  %t4195 = inttoptr i64 %t4194 to ptr
  %t4196 = getelementptr i64, ptr %t4195, i64 1
  %t4197 = load double, ptr %t4196
  br label %looparith1754
loopoperandtag1751:
  %t4198 = and i64 128, 7
  %t4199 = icmp eq i64 %t4198, 0
  br i1 %t4199, label %loopoperandfix1752, label %loopoperandslow1753
loopoperandfix1752:
  %t4200 = ashr i64 128, 3
  %t4201 = sitofp i64 %t4200 to double
  br label %looparith1754
looparith1754:
  %t4202 = phi double [ %t4197, %loopoperandflo1750 ], [ %t4201, %loopoperandfix1752 ]
  %t4203 = fmul double %t4158, %t4202
  br label %looparithdone1755
loopoperandslow1753:
  %t4204 = icmp eq i64 %t4159, 0
  br i1 %t4204, label %loopbox1756, label %loopboxed1757
loopbox1756:
  %t4205 = call i64 @rt_make_flonum(double %t4158)
  br label %loopboxed1757
loopboxed1757:
  %t4206 = phi i64 [ %t4159, %loopoperandslow1753 ], [ %t4205, %loopbox1756 ]
  %t4207 = call i64 @rt_mul(i64 %t4206, i64 128)
  %t4208 = and i64 %t4207, -8
  %t4209 = inttoptr i64 %t4208 to ptr
  %t4210 = getelementptr i64, ptr %t4209, i64 1
  %t4211 = load double, ptr %t4210
  br label %looparithdone1755
looparithdone1755:
  %t4212 = phi double [ %t4203, %looparith1754 ], [ %t4211, %loopboxed1757 ]
  %t4213 = load i64, ptr @"emit.internal:rd-hex-digit"
  call void @rt_check_callable(i64 %t4213)
  %t4214 = call fastcc i64 @"emit.internal:code:rd-hex-digit"(i64 %t4213, i64 1, i64 %t4180, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4215 = call i64 @rt_flonum_p(i64 %t4214)
  %t4216 = icmp ne i64 %t4215, 1
  br i1 %t4216, label %loopoperandflo1758, label %loopoperandtag1759
loopoperandflo1758:
  %t4217 = and i64 %t4214, -8
  %t4218 = inttoptr i64 %t4217 to ptr
  %t4219 = getelementptr i64, ptr %t4218, i64 1
  %t4220 = load double, ptr %t4219
  br label %looparith1762
loopoperandtag1759:
  %t4221 = and i64 %t4214, 7
  %t4222 = icmp eq i64 %t4221, 0
  br i1 %t4222, label %loopoperandfix1760, label %loopoperandslow1761
loopoperandfix1760:
  %t4223 = ashr i64 %t4214, 3
  %t4224 = sitofp i64 %t4223 to double
  br label %looparith1762
looparith1762:
  %t4225 = phi double [ %t4220, %loopoperandflo1758 ], [ %t4224, %loopoperandfix1760 ]
  %t4226 = fadd double %t4212, %t4225
  br label %looparithdone1763
loopoperandslow1761:
  %t4227 = call i64 @rt_make_flonum(double %t4212)
  %t4228 = call i64 @rt_add(i64 %t4227, i64 %t4214)
  %t4229 = and i64 %t4228, -8
  %t4230 = inttoptr i64 %t4229 to ptr
  %t4231 = getelementptr i64, ptr %t4230, i64 1
  %t4232 = load double, ptr %t4231
  br label %looparithdone1763
looparithdone1763:
  %t4233 = phi double [ %t4226, %looparith1762 ], [ %t4232, %loopoperandslow1761 ]
  br label %floloop1738
else1746:
  ret i64 1
else1744:
  %t4234 = icmp eq i64 %t4159, 0
  br i1 %t4234, label %loopbox1764, label %loopboxed1765
loopbox1764:
  %t4235 = call i64 @rt_make_flonum(double %t4158)
  br label %loopboxed1765
loopboxed1765:
  %t4236 = phi i64 [ %t4159, %else1744 ], [ %t4235, %loopbox1764 ]
  ret i64 %t4236
loopgeneric1739:
  %t4237 = and i64 %self, -8
  %t4238 = inttoptr i64 %t4237 to ptr
  %t4239 = getelementptr i64, ptr %t4238, i64 1
  %t4240 = load i64, ptr %t4239
  %t4241 = or i64 %a0, %t4240
  %t4242 = and i64 %t4241, 7
  %t4243 = icmp eq i64 %t4242, 0
  br i1 %t4243, label %fixfast1766, label %fixslow1767
fixfast1766:
  %t4244 = icmp slt i64 %a0, %t4240
  %t4245 = select i1 %t4244, i64 257, i64 1
  br label %fixmerge1768
fixslow1767:
  %t4246 = call i64 @rt_lt(i64 %a0, i64 %t4240)
  br label %fixmerge1768
fixmerge1768:
  %t4247 = phi i64 [ %t4245, %fixfast1766 ], [ %t4246, %fixslow1767 ]
  %t4248 = icmp ne i64 %t4247, 1
  br i1 %t4248, label %then1769, label %else1770
then1769:
  %t4249 = and i64 %self, -8
  %t4250 = inttoptr i64 %t4249 to ptr
  %t4251 = getelementptr i64, ptr %t4250, i64 2
  %t4252 = load i64, ptr %t4251
  %t4253 = call i64 @rt_string_ref(i64 %t4252, i64 %a0)
  %t4254 = load i64, ptr @"emit.internal:rd-hex-digit?"
  call void @rt_check_callable(i64 %t4254)
  %t4255 = call fastcc i64 @"emit.internal:code:rd-hex-digit?"(i64 %t4254, i64 1, i64 %t4253, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4256 = icmp ne i64 %t4255, 1
  br i1 %t4256, label %then1771, label %else1772
then1771:
  %t4257 = or i64 %a0, 8
  %t4258 = and i64 %t4257, 7
  %t4259 = icmp eq i64 %t4258, 0
  br i1 %t4259, label %fixfast1773, label %fixslow1774
fixfast1773:
  %t4260 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4261 = extractvalue {i64, i1} %t4260, 0
  %t4262 = extractvalue {i64, i1} %t4260, 1
  br i1 %t4262, label %fixslow1774, label %fixmerge1775
fixslow1774:
  %t4263 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1775
fixmerge1775:
  %t4264 = phi i64 [ %t4261, %fixfast1773 ], [ %t4263, %fixslow1774 ]
  %t4265 = or i64 %a1, 128
  %t4266 = and i64 %t4265, 7
  %t4267 = icmp eq i64 %t4266, 0
  br i1 %t4267, label %fixfast1776, label %fixslow1777
fixfast1776:
  %t4268 = ashr i64 %a1, 3
  %t4269 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t4268, i64 128)
  %t4270 = extractvalue {i64, i1} %t4269, 0
  %t4271 = extractvalue {i64, i1} %t4269, 1
  br i1 %t4271, label %fixslow1777, label %fixmerge1778
fixslow1777:
  %t4272 = call i64 @rt_mul(i64 %a1, i64 128)
  br label %fixmerge1778
fixmerge1778:
  %t4273 = phi i64 [ %t4270, %fixfast1776 ], [ %t4272, %fixslow1777 ]
  %t4274 = load i64, ptr @"emit.internal:rd-hex-digit"
  call void @rt_check_callable(i64 %t4274)
  %t4275 = call fastcc i64 @"emit.internal:code:rd-hex-digit"(i64 %t4274, i64 1, i64 %t4253, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4276 = or i64 %t4273, %t4275
  %t4277 = and i64 %t4276, 7
  %t4278 = icmp eq i64 %t4277, 0
  br i1 %t4278, label %fixfast1779, label %fixslow1780
fixfast1779:
  %t4279 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4273, i64 %t4275)
  %t4280 = extractvalue {i64, i1} %t4279, 0
  %t4281 = extractvalue {i64, i1} %t4279, 1
  br i1 %t4281, label %fixslow1780, label %fixmerge1781
fixslow1780:
  %t4282 = call i64 @rt_add(i64 %t4273, i64 %t4275)
  br label %fixmerge1781
fixmerge1781:
  %t4283 = phi i64 [ %t4280, %fixfast1779 ], [ %t4282, %fixslow1780 ]
  %t4284 = musttail call fastcc i64 @"emit.internal:code_1323"(i64 %self, i64 2, i64 %t4264, i64 %t4283, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4284
else1772:
  ret i64 1
else1770:
  ret i64 %a1
}

define fastcc i64 @"emit.internal:code:rd-char-hex"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4285 = icmp eq i64 %argc, 1
  br i1 %t4285, label %argok1783, label %arityerr1782
arityerr1782:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.299)
  unreachable
argok1783:
  %t4286 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t4287 = call i64 @rt_char_to_integer(i64 %t4286)
  %t4288 = or i64 %t4287, 960
  %t4289 = and i64 %t4288, 7
  %t4290 = icmp eq i64 %t4289, 0
  br i1 %t4290, label %fixfast1784, label %fixslow1785
fixfast1784:
  %t4291 = icmp eq i64 %t4287, 960
  %t4292 = select i1 %t4291, i64 257, i64 1
  br label %fixmerge1786
fixslow1785:
  %t4293 = call i64 @rt_num_eq(i64 %t4287, i64 960)
  br label %fixmerge1786
fixmerge1786:
  %t4294 = phi i64 [ %t4292, %fixfast1784 ], [ %t4293, %fixslow1785 ]
  %t4295 = icmp ne i64 %t4294, 1
  br i1 %t4295, label %then1787, label %else1788
then1787:
  %t4296 = call i64 @rt_string_length(i64 %a0)
  %t4297 = call ptr @rt_alloc_words(i64 4)
  %t4298 = ptrtoint ptr %t4297 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1323" to i64), ptr %t4297
  %t4299 = or i64 %t4298, 4
  %t4300 = getelementptr i64, ptr %t4297, i64 1
  store i64 %t4296, ptr %t4300
  %t4301 = getelementptr i64, ptr %t4297, i64 2
  store i64 %a0, ptr %t4301
  %t4302 = getelementptr i64, ptr %t4297, i64 3
  store i64 %t4299, ptr %t4302
  %t4303 = musttail call fastcc i64 @"emit.internal:code_1323"(i64 %t4299, i64 2, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4303
else1788:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4307 = icmp eq i64 %argc, 4
  br i1 %t4307, label %argok1790, label %arityerr1789
arityerr1789:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.301)
  unreachable
argok1790:
  %t4308 = or i64 %a2, 8
  %t4309 = and i64 %t4308, 7
  %t4310 = icmp eq i64 %t4309, 0
  br i1 %t4310, label %fixfast1791, label %fixslow1792
fixfast1791:
  %t4311 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4312 = extractvalue {i64, i1} %t4311, 0
  %t4313 = extractvalue {i64, i1} %t4311, 1
  br i1 %t4313, label %fixslow1792, label %fixmerge1793
fixslow1792:
  %t4314 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1793
fixmerge1793:
  %t4315 = phi i64 [ %t4312, %fixfast1791 ], [ %t4314, %fixslow1792 ]
  %t4316 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t4316)
  %t4317 = call fastcc i64 @"emit.internal:code:rd-view-past"(i64 %t4316, i64 3, i64 %a0, i64 %a1, i64 %t4315, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4318 = call i64 @rt_not(i64 %t4317)
  %t4319 = icmp ne i64 %t4318, 1
  br i1 %t4319, label %then1794, label %else1795
then1794:
  %t4320 = load i64, ptr @.sym.slot.257
  %t4321 = icmp eq i64 %t4320, 0
  br i1 %t4321, label %intern1796, label %interned1797
intern1796:
  %t4322 = call i64 @rt_intern(ptr @.str.sym.256)
  store i64 %t4322, ptr @.sym.slot.257
  br label %interned1797
interned1797:
  %t4323 = phi i64 [ %t4320, %then1794 ], [ %t4322, %intern1796 ]
  %t4324 = or i64 %a2, 8
  %t4325 = and i64 %t4324, 7
  %t4326 = icmp eq i64 %t4325, 0
  br i1 %t4326, label %fixfast1798, label %fixslow1799
fixfast1798:
  %t4327 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4328 = extractvalue {i64, i1} %t4327, 0
  %t4329 = extractvalue {i64, i1} %t4327, 1
  br i1 %t4329, label %fixslow1799, label %fixmerge1800
fixslow1799:
  %t4330 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1800
fixmerge1800:
  %t4331 = phi i64 [ %t4328, %fixfast1798 ], [ %t4330, %fixslow1799 ]
  %t4332 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4332)
  %t4333 = musttail call fastcc i64 @"emit.internal:code:rd-fail"(i64 %t4332, i64 2, i64 %t4323, i64 %t4331, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4333
else1795:
  %t4334 = call i64 @rt_string_length(i64 %t4317)
  %t4335 = or i64 %a2, 8
  %t4336 = and i64 %t4335, 7
  %t4337 = icmp eq i64 %t4336, 0
  br i1 %t4337, label %fixfast1801, label %fixslow1802
fixfast1801:
  %t4338 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4339 = extractvalue {i64, i1} %t4338, 0
  %t4340 = extractvalue {i64, i1} %t4338, 1
  br i1 %t4340, label %fixslow1802, label %fixmerge1803
fixslow1802:
  %t4341 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1803
fixmerge1803:
  %t4342 = phi i64 [ %t4339, %fixfast1801 ], [ %t4341, %fixslow1802 ]
  %t4343 = or i64 %t4342, 8
  %t4344 = and i64 %t4343, 7
  %t4345 = icmp eq i64 %t4344, 0
  br i1 %t4345, label %fixfast1804, label %fixslow1805
fixfast1804:
  %t4346 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4342, i64 8)
  %t4347 = extractvalue {i64, i1} %t4346, 0
  %t4348 = extractvalue {i64, i1} %t4346, 1
  br i1 %t4348, label %fixslow1805, label %fixmerge1806
fixslow1805:
  %t4349 = call i64 @rt_add(i64 %t4342, i64 8)
  br label %fixmerge1806
fixmerge1806:
  %t4350 = phi i64 [ %t4347, %fixfast1804 ], [ %t4349, %fixslow1805 ]
  %t4351 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t4351)
  %t4352 = call fastcc i64 @"emit.internal:code:rd-token-end"(i64 %t4351, i64 3, i64 %t4317, i64 %t4334, i64 %t4350, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4353 = load i64, ptr @"emit.internal:rd-latest"
  call void @rt_check_callable(i64 %t4353)
  %t4354 = call fastcc i64 @"emit.internal:code:rd-latest"(i64 %t4353, i64 2, i64 %t4317, i64 %t4352, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4355 = call i64 @rt_substring(i64 %t4354, i64 %t4342, i64 %t4352)
  %t4356 = call i64 @rt_string_length(i64 %t4355)
  %t4357 = or i64 %t4356, 8
  %t4358 = and i64 %t4357, 7
  %t4359 = icmp eq i64 %t4358, 0
  br i1 %t4359, label %fixfast1807, label %fixslow1808
fixfast1807:
  %t4360 = icmp eq i64 %t4356, 8
  %t4361 = select i1 %t4360, i64 257, i64 1
  br label %fixmerge1809
fixslow1808:
  %t4362 = call i64 @rt_num_eq(i64 %t4356, i64 8)
  br label %fixmerge1809
fixmerge1809:
  %t4363 = phi i64 [ %t4361, %fixfast1807 ], [ %t4362, %fixslow1808 ]
  %t4364 = icmp ne i64 %t4363, 1
  br i1 %t4364, label %then1810, label %else1811
then1810:
  %t4365 = call i64 @rt_string_ref(i64 %t4317, i64 %t4342)
  %t4366 = call i64 @rt_cons(i64 %t4365, i64 %t4352)
  ret i64 %t4366
else1811:
  %t4367 = load i64, ptr @"emit.internal:rd-fold?"
  call void @rt_check_callable(i64 %t4367)
  %t4368 = call fastcc i64 @"emit.internal:code:rd-fold?"(i64 %t4367, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4369 = icmp ne i64 %t4368, 1
  br i1 %t4369, label %then1812, label %else1813
then1812:
  %t4370 = load i64, ptr @"emit.internal:rd-fold-token"
  call void @rt_check_callable(i64 %t4370)
  %t4371 = call fastcc i64 @"emit.internal:code:rd-fold-token"(i64 %t4370, i64 1, i64 %t4355, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1814
else1813:
  br label %merge1814
merge1814:
  %t4372 = phi i64 [ %t4371, %then1812 ], [ %t4355, %else1813 ]
  %t4373 = load i64, ptr @"emit.internal:rd-char-hex"
  call void @rt_check_callable(i64 %t4373)
  %t4374 = call fastcc i64 @"emit.internal:code:rd-char-hex"(i64 %t4373, i64 1, i64 %t4372, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4375 = icmp ne i64 %t4374, 1
  br i1 %t4375, label %then1815, label %else1816
then1815:
  %t4376 = call i64 @rt_integer_to_char(i64 %t4374)
  %t4377 = call i64 @rt_cons(i64 %t4376, i64 %t4352)
  ret i64 %t4377
else1816:
  %t4378 = load i64, ptr @"emit.internal:rd-char-name"
  call void @rt_check_callable(i64 %t4378)
  %t4379 = call fastcc i64 @"emit.internal:code:rd-char-name"(i64 %t4378, i64 1, i64 %t4372, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4380 = icmp ne i64 %t4379, 1
  br i1 %t4380, label %then1817, label %else1818
then1817:
  %t4381 = call i64 @rt_cons(i64 %t4379, i64 %t4352)
  ret i64 %t4381
else1818:
  %t4382 = load i64, ptr @.sym.slot.303
  %t4383 = icmp eq i64 %t4382, 0
  br i1 %t4383, label %intern1819, label %interned1820
intern1819:
  %t4384 = call i64 @rt_intern(ptr @.str.sym.302)
  store i64 %t4384, ptr @.sym.slot.303
  br label %interned1820
interned1820:
  %t4385 = phi i64 [ %t4382, %else1818 ], [ %t4384, %intern1819 ]
  %t4386 = or i64 %a2, 8
  %t4387 = and i64 %t4386, 7
  %t4388 = icmp eq i64 %t4387, 0
  br i1 %t4388, label %fixfast1821, label %fixslow1822
fixfast1821:
  %t4389 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4390 = extractvalue {i64, i1} %t4389, 0
  %t4391 = extractvalue {i64, i1} %t4389, 1
  br i1 %t4391, label %fixslow1822, label %fixmerge1823
fixslow1822:
  %t4392 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1823
fixmerge1823:
  %t4393 = phi i64 [ %t4390, %fixfast1821 ], [ %t4392, %fixslow1822 ]
  %t4394 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4394)
  %t4395 = musttail call fastcc i64 @"emit.internal:code:rd-fail"(i64 %t4394, i64 2, i64 %t4385, i64 %t4393, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4395
}

define fastcc i64 @"emit.internal:code_1365"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4399 = icmp eq i64 %argc, 4
  br i1 %t4399, label %argok1825, label %arityerr1824
arityerr1824:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.305)
  unreachable
argok1825:
  %t4400 = or i64 %a2, %a1
  %t4401 = and i64 %t4400, 7
  %t4402 = icmp eq i64 %t4401, 0
  br i1 %t4402, label %fixfast1826, label %fixslow1827
fixfast1826:
  %t4403 = icmp slt i64 %a2, %a1
  %t4404 = select i1 %t4403, i64 257, i64 1
  br label %fixmerge1828
fixslow1827:
  %t4405 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1828
fixmerge1828:
  %t4406 = phi i64 [ %t4404, %fixfast1826 ], [ %t4405, %fixslow1827 ]
  %t4407 = icmp ne i64 %t4406, 1
  br i1 %t4407, label %then1829, label %else1830
then1829:
  %t4408 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t4409 = call i64 @rt_char_to_integer(i64 %t4408)
  %t4410 = or i64 %t4409, 992
  %t4411 = and i64 %t4410, 7
  %t4412 = icmp eq i64 %t4411, 0
  br i1 %t4412, label %fixfast1831, label %fixslow1832
fixfast1831:
  %t4413 = icmp eq i64 %t4409, 992
  %t4414 = select i1 %t4413, i64 257, i64 1
  br label %fixmerge1833
fixslow1832:
  %t4415 = call i64 @rt_num_eq(i64 %t4409, i64 992)
  br label %fixmerge1833
fixmerge1833:
  %t4416 = phi i64 [ %t4414, %fixfast1831 ], [ %t4415, %fixslow1832 ]
  %t4417 = icmp ne i64 %t4416, 1
  br i1 %t4417, label %then1834, label %else1835
then1834:
  %t4418 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t4418)
  %t4419 = call fastcc i64 @"emit.internal:code:reverse"(i64 %t4418, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4420 = call i64 @rt_list_to_string(i64 %t4419)
  %t4421 = call i64 @rt_string_to_symbol(i64 %t4420)
  %t4422 = or i64 %a2, 8
  %t4423 = and i64 %t4422, 7
  %t4424 = icmp eq i64 %t4423, 0
  br i1 %t4424, label %fixfast1836, label %fixslow1837
fixfast1836:
  %t4425 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4426 = extractvalue {i64, i1} %t4425, 0
  %t4427 = extractvalue {i64, i1} %t4425, 1
  br i1 %t4427, label %fixslow1837, label %fixmerge1838
fixslow1837:
  %t4428 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1838
fixmerge1838:
  %t4429 = phi i64 [ %t4426, %fixfast1836 ], [ %t4428, %fixslow1837 ]
  %t4430 = call i64 @rt_cons(i64 %t4421, i64 %t4429)
  ret i64 %t4430
else1835:
  %t4431 = or i64 %t4409, 736
  %t4432 = and i64 %t4431, 7
  %t4433 = icmp eq i64 %t4432, 0
  br i1 %t4433, label %fixfast1839, label %fixslow1840
fixfast1839:
  %t4434 = icmp eq i64 %t4409, 736
  %t4435 = select i1 %t4434, i64 257, i64 1
  br label %fixmerge1841
fixslow1840:
  %t4436 = call i64 @rt_num_eq(i64 %t4409, i64 736)
  br label %fixmerge1841
fixmerge1841:
  %t4437 = phi i64 [ %t4435, %fixfast1839 ], [ %t4436, %fixslow1840 ]
  %t4438 = icmp ne i64 %t4437, 1
  br i1 %t4438, label %then1842, label %else1843
then1842:
  %t4439 = or i64 %a2, 8
  %t4440 = and i64 %t4439, 7
  %t4441 = icmp eq i64 %t4440, 0
  br i1 %t4441, label %fixfast1844, label %fixslow1845
fixfast1844:
  %t4442 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4443 = extractvalue {i64, i1} %t4442, 0
  %t4444 = extractvalue {i64, i1} %t4442, 1
  br i1 %t4444, label %fixslow1845, label %fixmerge1846
fixslow1845:
  %t4445 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1846
fixmerge1846:
  %t4446 = phi i64 [ %t4443, %fixfast1844 ], [ %t4445, %fixslow1845 ]
  %t4447 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t4447)
  %t4448 = call fastcc i64 @"emit.internal:code:rd-view-past"(i64 %t4447, i64 3, i64 %a0, i64 %a1, i64 %t4446, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4449 = call i64 @rt_not(i64 %t4448)
  %t4450 = icmp ne i64 %t4449, 1
  br i1 %t4450, label %then1847, label %else1848
then1847:
  %t4451 = or i64 %a2, 8
  %t4452 = and i64 %t4451, 7
  %t4453 = icmp eq i64 %t4452, 0
  br i1 %t4453, label %fixfast1849, label %fixslow1850
fixfast1849:
  %t4454 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4455 = extractvalue {i64, i1} %t4454, 0
  %t4456 = extractvalue {i64, i1} %t4454, 1
  br i1 %t4456, label %fixslow1850, label %fixmerge1851
fixslow1850:
  %t4457 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1851
fixmerge1851:
  %t4458 = phi i64 [ %t4455, %fixfast1849 ], [ %t4457, %fixslow1850 ]
  %t4459 = call i64 @rt_cons(i64 %t4408, i64 %a3)
  %t4460 = musttail call fastcc i64 @"emit.internal:code_1365"(i64 %self, i64 4, i64 %a0, i64 %a1, i64 %t4458, i64 %t4459, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4460
else1848:
  %t4461 = or i64 %a2, 8
  %t4462 = and i64 %t4461, 7
  %t4463 = icmp eq i64 %t4462, 0
  br i1 %t4463, label %fixfast1852, label %fixslow1853
fixfast1852:
  %t4464 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4465 = extractvalue {i64, i1} %t4464, 0
  %t4466 = extractvalue {i64, i1} %t4464, 1
  br i1 %t4466, label %fixslow1853, label %fixmerge1854
fixslow1853:
  %t4467 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1854
fixmerge1854:
  %t4468 = phi i64 [ %t4465, %fixfast1852 ], [ %t4467, %fixslow1853 ]
  %t4469 = call i64 @rt_string_ref(i64 %t4448, i64 %t4468)
  %t4470 = call i64 @rt_string_length(i64 %t4448)
  %t4471 = call i64 @rt_char_to_integer(i64 %t4469)
  %t4472 = or i64 %t4471, 960
  %t4473 = and i64 %t4472, 7
  %t4474 = icmp eq i64 %t4473, 0
  br i1 %t4474, label %fixfast1855, label %fixslow1856
fixfast1855:
  %t4475 = icmp eq i64 %t4471, 960
  %t4476 = select i1 %t4475, i64 257, i64 1
  br label %fixmerge1857
fixslow1856:
  %t4477 = call i64 @rt_num_eq(i64 %t4471, i64 960)
  br label %fixmerge1857
fixmerge1857:
  %t4478 = phi i64 [ %t4476, %fixfast1855 ], [ %t4477, %fixslow1856 ]
  %t4479 = icmp ne i64 %t4478, 1
  br i1 %t4479, label %then1858, label %else1859
then1858:
  %t4480 = or i64 %a2, 16
  %t4481 = and i64 %t4480, 7
  %t4482 = icmp eq i64 %t4481, 0
  br i1 %t4482, label %fixfast1860, label %fixslow1861
fixfast1860:
  %t4483 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t4484 = extractvalue {i64, i1} %t4483, 0
  %t4485 = extractvalue {i64, i1} %t4483, 1
  br i1 %t4485, label %fixslow1861, label %fixmerge1862
fixslow1861:
  %t4486 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge1862
fixmerge1862:
  %t4487 = phi i64 [ %t4484, %fixfast1860 ], [ %t4486, %fixslow1861 ]
  %t4488 = load i64, ptr @"emit.internal:rd-hex"
  call void @rt_check_callable(i64 %t4488)
  %t4489 = call fastcc i64 @"emit.internal:code:rd-hex"(i64 %t4488, i64 4, i64 %t4448, i64 %t4470, i64 %t4487, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4490 = call i64 @rt_cdr(i64 %t4489)
  %t4491 = call i64 @rt_car(i64 %t4489)
  %t4492 = call i64 @rt_integer_to_char(i64 %t4491)
  %t4493 = call i64 @rt_cons(i64 %t4492, i64 %a3)
  %t4494 = musttail call fastcc i64 @"emit.internal:code_1365"(i64 %self, i64 4, i64 %t4448, i64 %t4470, i64 %t4490, i64 %t4493, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4494
else1859:
  %t4495 = or i64 %a2, 16
  %t4496 = and i64 %t4495, 7
  %t4497 = icmp eq i64 %t4496, 0
  br i1 %t4497, label %fixfast1863, label %fixslow1864
fixfast1863:
  %t4498 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t4499 = extractvalue {i64, i1} %t4498, 0
  %t4500 = extractvalue {i64, i1} %t4498, 1
  br i1 %t4500, label %fixslow1864, label %fixmerge1865
fixslow1864:
  %t4501 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge1865
fixmerge1865:
  %t4502 = phi i64 [ %t4499, %fixfast1863 ], [ %t4501, %fixslow1864 ]
  %t4503 = load i64, ptr @"emit.internal:rd-str-esc"
  call void @rt_check_callable(i64 %t4503)
  %t4504 = call fastcc i64 @"emit.internal:code:rd-str-esc"(i64 %t4503, i64 1, i64 %t4469, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4505 = call i64 @rt_cons(i64 %t4504, i64 %a3)
  %t4506 = musttail call fastcc i64 @"emit.internal:code_1365"(i64 %self, i64 4, i64 %t4448, i64 %t4470, i64 %t4502, i64 %t4505, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4506
else1843:
  %t4507 = or i64 %a2, 8
  %t4508 = and i64 %t4507, 7
  %t4509 = icmp eq i64 %t4508, 0
  br i1 %t4509, label %fixfast1866, label %fixslow1867
fixfast1866:
  %t4510 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4511 = extractvalue {i64, i1} %t4510, 0
  %t4512 = extractvalue {i64, i1} %t4510, 1
  br i1 %t4512, label %fixslow1867, label %fixmerge1868
fixslow1867:
  %t4513 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1868
fixmerge1868:
  %t4514 = phi i64 [ %t4511, %fixfast1866 ], [ %t4513, %fixslow1867 ]
  %t4515 = call i64 @rt_cons(i64 %t4408, i64 %a3)
  %t4516 = musttail call fastcc i64 @"emit.internal:code_1365"(i64 %self, i64 4, i64 %a0, i64 %a1, i64 %t4514, i64 %t4515, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4516
else1830:
  %t4517 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t4517)
  %t4518 = call fastcc i64 @"emit.internal:code:rd-refill"(i64 %t4517, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4519 = icmp ne i64 %t4518, 1
  br i1 %t4519, label %then1869, label %else1870
then1869:
  %t4520 = call i64 @rt_string_length(i64 %t4518)
  %t4521 = musttail call fastcc i64 @"emit.internal:code_1365"(i64 %self, i64 4, i64 %t4518, i64 %t4520, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4521
else1870:
  %t4522 = load i64, ptr @.sym.slot.307
  %t4523 = icmp eq i64 %t4522, 0
  br i1 %t4523, label %intern1871, label %interned1872
intern1871:
  %t4524 = call i64 @rt_intern(ptr @.str.sym.306)
  store i64 %t4524, ptr @.sym.slot.307
  br label %interned1872
interned1872:
  %t4525 = phi i64 [ %t4522, %else1870 ], [ %t4524, %intern1871 ]
  %t4526 = and i64 %self, -8
  %t4527 = inttoptr i64 %t4526 to ptr
  %t4528 = getelementptr i64, ptr %t4527, i64 2
  %t4529 = load i64, ptr %t4528
  %t4530 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4530)
  %t4531 = musttail call fastcc i64 @"emit.internal:code:rd-fail"(i64 %t4530, i64 2, i64 %t4525, i64 %t4529, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4531
}

define fastcc i64 @"emit.internal:code:rd-bar"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4532 = icmp eq i64 %argc, 4
  br i1 %t4532, label %argok1874, label %arityerr1873
arityerr1873:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.309)
  unreachable
argok1874:
  %t4533 = call ptr @rt_alloc_words(i64 3)
  %t4534 = ptrtoint ptr %t4533 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1365" to i64), ptr %t4533
  %t4535 = or i64 %t4534, 4
  %t4536 = getelementptr i64, ptr %t4533, i64 1
  store i64 %t4535, ptr %t4536
  %t4537 = getelementptr i64, ptr %t4533, i64 2
  store i64 %a3, ptr %t4537
  %t4538 = musttail call fastcc i64 @"emit.internal:code_1365"(i64 %t4535, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4538
}

define fastcc i64 @"emit.internal:code:rd-quote"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4542 = icmp eq i64 %argc, 4
  br i1 %t4542, label %argok1876, label %arityerr1875
arityerr1875:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.311)
  unreachable
argok1876:
  %t4543 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4543)
  %t4544 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t4543, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4545 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t4545)
  %t4546 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t4545, i64 4, i64 %a0, i64 %a1, i64 %t4544, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4547 = call i64 @rt_cdr(i64 %t4546)
  %t4548 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4548)
  %t4549 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t4548, i64 1, i64 %t4547, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4550 = icmp ne i64 %t4549, 1
  br i1 %t4550, label %then1877, label %else1878
then1877:
  ret i64 %t4546
else1878:
  %t4551 = load i64, ptr @.sym.slot.313
  %t4552 = icmp eq i64 %t4551, 0
  br i1 %t4552, label %intern1879, label %interned1880
intern1879:
  %t4553 = call i64 @rt_intern(ptr @.str.sym.312)
  store i64 %t4553, ptr @.sym.slot.313
  br label %interned1880
interned1880:
  %t4554 = phi i64 [ %t4551, %else1878 ], [ %t4553, %intern1879 ]
  %t4555 = call i64 @rt_car(i64 %t4546)
  %t4556 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t4556)
  %t4557 = and i64 %t4556, -8
  %t4558 = inttoptr i64 %t4557 to ptr
  %t4559 = load i64, ptr %t4558
  %t4560 = inttoptr i64 %t4559 to ptr
  %t4561 = call fastcc i64%t4560(i64 %t4556, i64 2, i64 %t4554, i64 %t4555, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4562 = call i64 @rt_cdr(i64 %t4546)
  %t4563 = call i64 @rt_cons(i64 %t4561, i64 %t4562)
  ret i64 %t4563
}

define fastcc i64 @"emit.internal:code:rd-quasi"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4567 = icmp eq i64 %argc, 4
  br i1 %t4567, label %argok1882, label %arityerr1881
arityerr1881:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.315)
  unreachable
argok1882:
  %t4568 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4568)
  %t4569 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t4568, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4570 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t4570)
  %t4571 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t4570, i64 4, i64 %a0, i64 %a1, i64 %t4569, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4572 = call i64 @rt_cdr(i64 %t4571)
  %t4573 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4573)
  %t4574 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t4573, i64 1, i64 %t4572, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4575 = icmp ne i64 %t4574, 1
  br i1 %t4575, label %then1883, label %else1884
then1883:
  ret i64 %t4571
else1884:
  %t4576 = load i64, ptr @.sym.slot.317
  %t4577 = icmp eq i64 %t4576, 0
  br i1 %t4577, label %intern1885, label %interned1886
intern1885:
  %t4578 = call i64 @rt_intern(ptr @.str.sym.316)
  store i64 %t4578, ptr @.sym.slot.317
  br label %interned1886
interned1886:
  %t4579 = phi i64 [ %t4576, %else1884 ], [ %t4578, %intern1885 ]
  %t4580 = call i64 @rt_car(i64 %t4571)
  %t4581 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t4581)
  %t4582 = and i64 %t4581, -8
  %t4583 = inttoptr i64 %t4582 to ptr
  %t4584 = load i64, ptr %t4583
  %t4585 = inttoptr i64 %t4584 to ptr
  %t4586 = call fastcc i64%t4585(i64 %t4581, i64 2, i64 %t4579, i64 %t4580, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4587 = call i64 @rt_cdr(i64 %t4571)
  %t4588 = call i64 @rt_cons(i64 %t4586, i64 %t4587)
  ret i64 %t4588
}

define fastcc i64 @"emit.internal:code:rd-unquote"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4592 = icmp eq i64 %argc, 4
  br i1 %t4592, label %argok1888, label %arityerr1887
arityerr1887:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.319)
  unreachable
argok1888:
  %t4593 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t4593)
  %t4594 = call fastcc i64 @"emit.internal:code:rd-view-past"(i64 %t4593, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4595 = icmp ne i64 %t4594, 1
  br i1 %t4595, label %then1889, label %else1890
then1889:
  %t4596 = call i64 @rt_string_ref(i64 %t4594, i64 %a2)
  %t4597 = call i64 @rt_char_to_integer(i64 %t4596)
  %t4598 = or i64 %t4597, 512
  %t4599 = and i64 %t4598, 7
  %t4600 = icmp eq i64 %t4599, 0
  br i1 %t4600, label %fixfast1892, label %fixslow1893
fixfast1892:
  %t4601 = icmp eq i64 %t4597, 512
  %t4602 = select i1 %t4601, i64 257, i64 1
  br label %fixmerge1894
fixslow1893:
  %t4603 = call i64 @rt_num_eq(i64 %t4597, i64 512)
  br label %fixmerge1894
fixmerge1894:
  %t4604 = phi i64 [ %t4602, %fixfast1892 ], [ %t4603, %fixslow1893 ]
  br label %merge1891
else1890:
  br label %merge1891
merge1891:
  %t4605 = phi i64 [ %t4604, %fixmerge1894 ], [ 1, %else1890 ]
  %t4606 = icmp ne i64 %t4605, 1
  br i1 %t4606, label %then1895, label %else1896
then1895:
  %t4607 = or i64 %a2, 8
  %t4608 = and i64 %t4607, 7
  %t4609 = icmp eq i64 %t4608, 0
  br i1 %t4609, label %fixfast1897, label %fixslow1898
fixfast1897:
  %t4610 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4611 = extractvalue {i64, i1} %t4610, 0
  %t4612 = extractvalue {i64, i1} %t4610, 1
  br i1 %t4612, label %fixslow1898, label %fixmerge1899
fixslow1898:
  %t4613 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1899
fixmerge1899:
  %t4614 = phi i64 [ %t4611, %fixfast1897 ], [ %t4613, %fixslow1898 ]
  %t4615 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4615)
  %t4616 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t4615, i64 4, i64 %a0, i64 %a1, i64 %t4614, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4617 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t4617)
  %t4618 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t4617, i64 4, i64 %a0, i64 %a1, i64 %t4616, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4619 = call i64 @rt_cdr(i64 %t4618)
  %t4620 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4620)
  %t4621 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t4620, i64 1, i64 %t4619, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4622 = icmp ne i64 %t4621, 1
  br i1 %t4622, label %then1900, label %else1901
then1900:
  ret i64 %t4618
else1901:
  %t4623 = load i64, ptr @.sym.slot.321
  %t4624 = icmp eq i64 %t4623, 0
  br i1 %t4624, label %intern1902, label %interned1903
intern1902:
  %t4625 = call i64 @rt_intern(ptr @.str.sym.320)
  store i64 %t4625, ptr @.sym.slot.321
  br label %interned1903
interned1903:
  %t4626 = phi i64 [ %t4623, %else1901 ], [ %t4625, %intern1902 ]
  %t4627 = call i64 @rt_car(i64 %t4618)
  %t4628 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t4628)
  %t4629 = and i64 %t4628, -8
  %t4630 = inttoptr i64 %t4629 to ptr
  %t4631 = load i64, ptr %t4630
  %t4632 = inttoptr i64 %t4631 to ptr
  %t4633 = call fastcc i64%t4632(i64 %t4628, i64 2, i64 %t4626, i64 %t4627, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4634 = call i64 @rt_cdr(i64 %t4618)
  %t4635 = call i64 @rt_cons(i64 %t4633, i64 %t4634)
  ret i64 %t4635
else1896:
  %t4636 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4636)
  %t4637 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t4636, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4638 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t4638)
  %t4639 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t4638, i64 4, i64 %a0, i64 %a1, i64 %t4637, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4640 = call i64 @rt_cdr(i64 %t4639)
  %t4641 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4641)
  %t4642 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t4641, i64 1, i64 %t4640, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4643 = icmp ne i64 %t4642, 1
  br i1 %t4643, label %then1904, label %else1905
then1904:
  ret i64 %t4639
else1905:
  %t4644 = load i64, ptr @.sym.slot.323
  %t4645 = icmp eq i64 %t4644, 0
  br i1 %t4645, label %intern1906, label %interned1907
intern1906:
  %t4646 = call i64 @rt_intern(ptr @.str.sym.322)
  store i64 %t4646, ptr @.sym.slot.323
  br label %interned1907
interned1907:
  %t4647 = phi i64 [ %t4644, %else1905 ], [ %t4646, %intern1906 ]
  %t4648 = call i64 @rt_car(i64 %t4639)
  %t4649 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t4649)
  %t4650 = and i64 %t4649, -8
  %t4651 = inttoptr i64 %t4650 to ptr
  %t4652 = load i64, ptr %t4651
  %t4653 = inttoptr i64 %t4652 to ptr
  %t4654 = call fastcc i64%t4653(i64 %t4649, i64 2, i64 %t4647, i64 %t4648, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4655 = call i64 @rt_cdr(i64 %t4639)
  %t4656 = call i64 @rt_cons(i64 %t4654, i64 %t4655)
  ret i64 %t4656
}

define fastcc i64 @"emit.internal:code:rd-dot?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4660 = icmp eq i64 %argc, 3
  br i1 %t4660, label %argok1909, label %arityerr1908
arityerr1908:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.325)
  unreachable
argok1909:
  %t4661 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t4662 = call i64 @rt_char_to_integer(i64 %t4661)
  %t4663 = or i64 %t4662, 368
  %t4664 = and i64 %t4663, 7
  %t4665 = icmp eq i64 %t4664, 0
  br i1 %t4665, label %fixfast1910, label %fixslow1911
fixfast1910:
  %t4666 = icmp eq i64 %t4662, 368
  %t4667 = select i1 %t4666, i64 257, i64 1
  br label %fixmerge1912
fixslow1911:
  %t4668 = call i64 @rt_num_eq(i64 %t4662, i64 368)
  br label %fixmerge1912
fixmerge1912:
  %t4669 = phi i64 [ %t4667, %fixfast1910 ], [ %t4668, %fixslow1911 ]
  %t4670 = icmp ne i64 %t4669, 1
  br i1 %t4670, label %then1913, label %else1914
then1913:
  %t4671 = or i64 %a2, 8
  %t4672 = and i64 %t4671, 7
  %t4673 = icmp eq i64 %t4672, 0
  br i1 %t4673, label %fixfast1915, label %fixslow1916
fixfast1915:
  %t4674 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4675 = extractvalue {i64, i1} %t4674, 0
  %t4676 = extractvalue {i64, i1} %t4674, 1
  br i1 %t4676, label %fixslow1916, label %fixmerge1917
fixslow1916:
  %t4677 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1917
fixmerge1917:
  %t4678 = phi i64 [ %t4675, %fixfast1915 ], [ %t4677, %fixslow1916 ]
  %t4679 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t4679)
  %t4680 = call fastcc i64 @"emit.internal:code:rd-token-end"(i64 %t4679, i64 3, i64 %a0, i64 %a1, i64 %t4678, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4681 = or i64 %a2, 8
  %t4682 = and i64 %t4681, 7
  %t4683 = icmp eq i64 %t4682, 0
  br i1 %t4683, label %fixfast1918, label %fixslow1919
fixfast1918:
  %t4684 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4685 = extractvalue {i64, i1} %t4684, 0
  %t4686 = extractvalue {i64, i1} %t4684, 1
  br i1 %t4686, label %fixslow1919, label %fixmerge1920
fixslow1919:
  %t4687 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1920
fixmerge1920:
  %t4688 = phi i64 [ %t4685, %fixfast1918 ], [ %t4687, %fixslow1919 ]
  %t4689 = or i64 %t4680, %t4688
  %t4690 = and i64 %t4689, 7
  %t4691 = icmp eq i64 %t4690, 0
  br i1 %t4691, label %fixfast1921, label %fixslow1922
fixfast1921:
  %t4692 = icmp eq i64 %t4680, %t4688
  %t4693 = select i1 %t4692, i64 257, i64 1
  br label %fixmerge1923
fixslow1922:
  %t4694 = call i64 @rt_num_eq(i64 %t4680, i64 %t4688)
  br label %fixmerge1923
fixmerge1923:
  %t4695 = phi i64 [ %t4693, %fixfast1921 ], [ %t4694, %fixslow1922 ]
  ret i64 %t4695
else1914:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-append-reverse"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4699 = icmp eq i64 %argc, 2
  br i1 %t4699, label %argok1925, label %arityerr1924
arityerr1924:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.327)
  unreachable
argok1925:
  %t4700 = call i64 @rt_null_p(i64 %a0)
  %t4701 = icmp ne i64 %t4700, 1
  br i1 %t4701, label %then1926, label %else1927
then1926:
  ret i64 %a1
else1927:
  %t4702 = call i64 @rt_cdr(i64 %a0)
  %t4703 = call i64 @rt_car(i64 %a0)
  %t4704 = call i64 @rt_cons(i64 %t4703, i64 %a1)
  %t4705 = load i64, ptr @"emit.internal:rd-append-reverse"
  call void @rt_check_callable(i64 %t4705)
  %t4706 = musttail call fastcc i64 @"emit.internal:code:rd-append-reverse"(i64 %t4705, i64 2, i64 %t4702, i64 %t4704, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4706
}

define fastcc i64 @"emit.internal:code:rd-datum-comment?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4710 = icmp eq i64 %argc, 3
  br i1 %t4710, label %argok1929, label %arityerr1928
arityerr1928:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.329)
  unreachable
argok1929:
  %t4711 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t4712 = call i64 @rt_char_to_integer(i64 %t4711)
  %t4713 = or i64 %t4712, 280
  %t4714 = and i64 %t4713, 7
  %t4715 = icmp eq i64 %t4714, 0
  br i1 %t4715, label %fixfast1930, label %fixslow1931
fixfast1930:
  %t4716 = icmp eq i64 %t4712, 280
  %t4717 = select i1 %t4716, i64 257, i64 1
  br label %fixmerge1932
fixslow1931:
  %t4718 = call i64 @rt_num_eq(i64 %t4712, i64 280)
  br label %fixmerge1932
fixmerge1932:
  %t4719 = phi i64 [ %t4717, %fixfast1930 ], [ %t4718, %fixslow1931 ]
  %t4720 = icmp ne i64 %t4719, 1
  br i1 %t4720, label %then1933, label %else1934
then1933:
  %t4721 = or i64 %a2, 8
  %t4722 = and i64 %t4721, 7
  %t4723 = icmp eq i64 %t4722, 0
  br i1 %t4723, label %fixfast1935, label %fixslow1936
fixfast1935:
  %t4724 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4725 = extractvalue {i64, i1} %t4724, 0
  %t4726 = extractvalue {i64, i1} %t4724, 1
  br i1 %t4726, label %fixslow1936, label %fixmerge1937
fixslow1936:
  %t4727 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1937
fixmerge1937:
  %t4728 = phi i64 [ %t4725, %fixfast1935 ], [ %t4727, %fixslow1936 ]
  %t4729 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t4729)
  %t4730 = call fastcc i64 @"emit.internal:code:rd-view-past"(i64 %t4729, i64 3, i64 %a0, i64 %a1, i64 %t4728, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4731 = icmp ne i64 %t4730, 1
  br i1 %t4731, label %then1938, label %else1939
then1938:
  %t4732 = or i64 %a2, 8
  %t4733 = and i64 %t4732, 7
  %t4734 = icmp eq i64 %t4733, 0
  br i1 %t4734, label %fixfast1940, label %fixslow1941
fixfast1940:
  %t4735 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4736 = extractvalue {i64, i1} %t4735, 0
  %t4737 = extractvalue {i64, i1} %t4735, 1
  br i1 %t4737, label %fixslow1941, label %fixmerge1942
fixslow1941:
  %t4738 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1942
fixmerge1942:
  %t4739 = phi i64 [ %t4736, %fixfast1940 ], [ %t4738, %fixslow1941 ]
  %t4740 = call i64 @rt_string_ref(i64 %t4730, i64 %t4739)
  %t4741 = call i64 @rt_char_to_integer(i64 %t4740)
  %t4742 = or i64 %t4741, 472
  %t4743 = and i64 %t4742, 7
  %t4744 = icmp eq i64 %t4743, 0
  br i1 %t4744, label %fixfast1943, label %fixslow1944
fixfast1943:
  %t4745 = icmp eq i64 %t4741, 472
  %t4746 = select i1 %t4745, i64 257, i64 1
  br label %fixmerge1945
fixslow1944:
  %t4747 = call i64 @rt_num_eq(i64 %t4741, i64 472)
  br label %fixmerge1945
fixmerge1945:
  %t4748 = phi i64 [ %t4746, %fixfast1943 ], [ %t4747, %fixslow1944 ]
  ret i64 %t4748
else1939:
  ret i64 1
else1934:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4752 = icmp eq i64 %argc, 6
  br i1 %t4752, label %argok1947, label %arityerr1946
arityerr1946:
  call void @rt_arity_error(i64 6, i64 %argc, ptr @.proc.331)
  unreachable
argok1947:
  %t4753 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4753)
  %t4754 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t4753, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a4, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4755 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4755)
  %t4756 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t4755, i64 1, i64 %t4754, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4757 = icmp ne i64 %t4756, 1
  br i1 %t4757, label %then1948, label %else1949
then1948:
  %t4758 = load i64, ptr @.sym.slot.333
  %t4759 = icmp eq i64 %t4758, 0
  br i1 %t4759, label %intern1950, label %interned1951
intern1950:
  %t4760 = call i64 @rt_intern(ptr @.str.sym.332)
  store i64 %t4760, ptr @.sym.slot.333
  br label %interned1951
interned1951:
  %t4761 = phi i64 [ %t4758, %then1948 ], [ %t4760, %intern1950 ]
  %t4762 = call i64 @rt_cons(i64 %t4761, i64 %t4754)
  ret i64 %t4762
else1949:
  %t4763 = or i64 %t4754, %a1
  %t4764 = and i64 %t4763, 7
  %t4765 = icmp eq i64 %t4764, 0
  br i1 %t4765, label %fixfast1952, label %fixslow1953
fixfast1952:
  %t4766 = icmp slt i64 %t4754, %a1
  %t4767 = select i1 %t4766, i64 257, i64 1
  br label %fixmerge1954
fixslow1953:
  %t4768 = call i64 @rt_lt(i64 %t4754, i64 %a1)
  br label %fixmerge1954
fixmerge1954:
  %t4769 = phi i64 [ %t4767, %fixfast1952 ], [ %t4768, %fixslow1953 ]
  %t4770 = icmp ne i64 %t4769, 1
  br i1 %t4770, label %then1955, label %else1956
then1955:
  %t4771 = call i64 @rt_string_ref(i64 %a0, i64 %t4754)
  %t4772 = call i64 @rt_char_to_integer(i64 %t4771)
  %t4773 = or i64 %t4772, 328
  %t4774 = and i64 %t4773, 7
  %t4775 = icmp eq i64 %t4774, 0
  br i1 %t4775, label %fixfast1957, label %fixslow1958
fixfast1957:
  %t4776 = icmp eq i64 %t4772, 328
  %t4777 = select i1 %t4776, i64 257, i64 1
  br label %fixmerge1959
fixslow1958:
  %t4778 = call i64 @rt_num_eq(i64 %t4772, i64 328)
  br label %fixmerge1959
fixmerge1959:
  %t4779 = phi i64 [ %t4777, %fixfast1957 ], [ %t4778, %fixslow1958 ]
  %t4780 = icmp ne i64 %t4779, 1
  br i1 %t4780, label %then1960, label %else1961
then1960:
  br label %merge1962
else1961:
  %t4781 = or i64 %t4772, 744
  %t4782 = and i64 %t4781, 7
  %t4783 = icmp eq i64 %t4782, 0
  br i1 %t4783, label %fixfast1963, label %fixslow1964
fixfast1963:
  %t4784 = icmp eq i64 %t4772, 744
  %t4785 = select i1 %t4784, i64 257, i64 1
  br label %fixmerge1965
fixslow1964:
  %t4786 = call i64 @rt_num_eq(i64 %t4772, i64 744)
  br label %fixmerge1965
fixmerge1965:
  %t4787 = phi i64 [ %t4785, %fixfast1963 ], [ %t4786, %fixslow1964 ]
  br label %merge1962
merge1962:
  %t4788 = phi i64 [ %t4779, %then1960 ], [ %t4787, %fixmerge1965 ]
  %t4789 = icmp ne i64 %t4788, 1
  br i1 %t4789, label %then1966, label %else1967
then1966:
  %t4790 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t4790)
  %t4791 = call fastcc i64 @"emit.internal:code:reverse"(i64 %t4790, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4792 = or i64 %t4754, 8
  %t4793 = and i64 %t4792, 7
  %t4794 = icmp eq i64 %t4793, 0
  br i1 %t4794, label %fixfast1968, label %fixslow1969
fixfast1968:
  %t4795 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4754, i64 8)
  %t4796 = extractvalue {i64, i1} %t4795, 0
  %t4797 = extractvalue {i64, i1} %t4795, 1
  br i1 %t4797, label %fixslow1969, label %fixmerge1970
fixslow1969:
  %t4798 = call i64 @rt_add(i64 %t4754, i64 8)
  br label %fixmerge1970
fixmerge1970:
  %t4799 = phi i64 [ %t4796, %fixfast1968 ], [ %t4798, %fixslow1969 ]
  %t4800 = call i64 @rt_cons(i64 %t4791, i64 %t4799)
  ret i64 %t4800
else1967:
  %t4801 = load i64, ptr @"emit.internal:rd-datum-comment?"
  call void @rt_check_callable(i64 %t4801)
  %t4802 = call fastcc i64 @"emit.internal:code:rd-datum-comment?"(i64 %t4801, i64 3, i64 %a0, i64 %a1, i64 %t4754, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4803 = icmp ne i64 %t4802, 1
  br i1 %t4803, label %then1971, label %else1972
then1971:
  %t4804 = load i64, ptr @"emit.internal:rd-state-child"
  call void @rt_check_callable(i64 %t4804)
  %t4805 = call fastcc i64 @"emit.internal:code:rd-state-child"(i64 %t4804, i64 1, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4806 = or i64 %t4754, 16
  %t4807 = and i64 %t4806, 7
  %t4808 = icmp eq i64 %t4807, 0
  br i1 %t4808, label %fixfast1973, label %fixslow1974
fixfast1973:
  %t4809 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4754, i64 16)
  %t4810 = extractvalue {i64, i1} %t4809, 0
  %t4811 = extractvalue {i64, i1} %t4809, 1
  br i1 %t4811, label %fixslow1974, label %fixmerge1975
fixslow1974:
  %t4812 = call i64 @rt_add(i64 %t4754, i64 16)
  br label %fixmerge1975
fixmerge1975:
  %t4813 = phi i64 [ %t4810, %fixfast1973 ], [ %t4812, %fixslow1974 ]
  %t4814 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4814)
  %t4815 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t4814, i64 4, i64 %a0, i64 %a1, i64 %t4813, i64 %t4805, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4816 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t4816)
  %t4817 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t4816, i64 4, i64 %a0, i64 %a1, i64 %t4815, i64 %t4805, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4818 = load i64, ptr @"emit.internal:rd-finish"
  call void @rt_check_callable(i64 %t4818)
  %t4819 = call fastcc i64 @"emit.internal:code:rd-finish"(i64 %t4818, i64 2, i64 %t4805, i64 %t4817, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4820 = call i64 @rt_cdr(i64 %t4819)
  %t4821 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4821)
  %t4822 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t4821, i64 1, i64 %t4820, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4823 = icmp ne i64 %t4822, 1
  br i1 %t4823, label %then1976, label %else1977
then1976:
  ret i64 %t4819
else1977:
  %t4824 = call i64 @rt_cdr(i64 %t4819)
  %t4825 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t4825)
  %t4826 = musttail call fastcc i64 @"emit.internal:code:rd-list"(i64 %t4825, i64 6, i64 %a0, i64 %a1, i64 %t4824, i64 %a3, i64 %a4, i64 %a5, i64 0, i64 0, ptr null)
  ret i64 %t4826
else1972:
  %t4827 = load i64, ptr @"emit.internal:rd-dot?"
  call void @rt_check_callable(i64 %t4827)
  %t4828 = call fastcc i64 @"emit.internal:code:rd-dot?"(i64 %t4827, i64 3, i64 %a0, i64 %a1, i64 %t4754, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4829 = icmp ne i64 %t4828, 1
  br i1 %t4829, label %then1978, label %else1979
then1978:
  %t4830 = call i64 @rt_null_p(i64 %a3)
  %t4831 = icmp ne i64 %t4830, 1
  br i1 %t4831, label %then1980, label %else1981
then1980:
  %t4832 = load i64, ptr @.sym.slot.195
  %t4833 = icmp eq i64 %t4832, 0
  br i1 %t4833, label %intern1982, label %interned1983
intern1982:
  %t4834 = call i64 @rt_intern(ptr @.str.sym.194)
  store i64 %t4834, ptr @.sym.slot.195
  br label %interned1983
interned1983:
  %t4835 = phi i64 [ %t4832, %then1980 ], [ %t4834, %intern1982 ]
  %t4836 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4836)
  %t4837 = musttail call fastcc i64 @"emit.internal:code:rd-fail"(i64 %t4836, i64 2, i64 %t4835, i64 %t4754, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4837
else1981:
  %t4838 = or i64 %t4754, 8
  %t4839 = and i64 %t4838, 7
  %t4840 = icmp eq i64 %t4839, 0
  br i1 %t4840, label %fixfast1984, label %fixslow1985
fixfast1984:
  %t4841 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4754, i64 8)
  %t4842 = extractvalue {i64, i1} %t4841, 0
  %t4843 = extractvalue {i64, i1} %t4841, 1
  br i1 %t4843, label %fixslow1985, label %fixmerge1986
fixslow1985:
  %t4844 = call i64 @rt_add(i64 %t4754, i64 8)
  br label %fixmerge1986
fixmerge1986:
  %t4845 = phi i64 [ %t4842, %fixfast1984 ], [ %t4844, %fixslow1985 ]
  %t4846 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4846)
  %t4847 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t4846, i64 4, i64 %a0, i64 %a1, i64 %t4845, i64 %a4, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4848 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t4848)
  %t4849 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t4848, i64 4, i64 %a0, i64 %a1, i64 %t4847, i64 %a4, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4850 = call i64 @rt_cdr(i64 %t4849)
  %t4851 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4851)
  %t4852 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t4851, i64 1, i64 %t4850, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4853 = icmp ne i64 %t4852, 1
  br i1 %t4853, label %then1987, label %else1988
then1987:
  ret i64 %t4849
else1988:
  %t4854 = call i64 @rt_cdr(i64 %t4849)
  %t4855 = call i64 @rt_car(i64 %t4849)
  %t4856 = load i64, ptr @"emit.internal:rd-append-reverse"
  call void @rt_check_callable(i64 %t4856)
  %t4857 = call fastcc i64 @"emit.internal:code:rd-append-reverse"(i64 %t4856, i64 2, i64 %a3, i64 %t4855, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4858 = load i64, ptr @"emit.internal:rd-list-close"
  call void @rt_check_callable(i64 %t4858)
  %t4859 = musttail call fastcc i64 @"emit.internal:code:rd-list-close"(i64 %t4858, i64 6, i64 %a0, i64 %a1, i64 %t4854, i64 %a4, i64 %a5, i64 %t4857, i64 0, i64 0, ptr null)
  ret i64 %t4859
else1979:
  %t4860 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t4860)
  %t4861 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t4860, i64 4, i64 %a0, i64 %a1, i64 %t4754, i64 %a4, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4862 = call i64 @rt_cdr(i64 %t4861)
  %t4863 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4863)
  %t4864 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t4863, i64 1, i64 %t4862, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4865 = icmp ne i64 %t4864, 1
  br i1 %t4865, label %then1989, label %else1990
then1989:
  ret i64 %t4861
else1990:
  %t4866 = call i64 @rt_cdr(i64 %t4861)
  %t4867 = call i64 @rt_car(i64 %t4861)
  %t4868 = call i64 @rt_cons(i64 %t4867, i64 %a3)
  %t4869 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t4869)
  %t4870 = musttail call fastcc i64 @"emit.internal:code:rd-list"(i64 %t4869, i64 6, i64 %a0, i64 %a1, i64 %t4866, i64 %t4868, i64 %a4, i64 %a5, i64 0, i64 0, ptr null)
  ret i64 %t4870
else1956:
  %t4871 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t4871)
  %t4872 = call fastcc i64 @"emit.internal:code:rd-refill"(i64 %t4871, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4873 = icmp ne i64 %t4872, 1
  br i1 %t4873, label %then1991, label %else1992
then1991:
  %t4874 = call i64 @rt_string_length(i64 %t4872)
  %t4875 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t4875)
  %t4876 = musttail call fastcc i64 @"emit.internal:code:rd-list"(i64 %t4875, i64 6, i64 %t4872, i64 %t4874, i64 %t4754, i64 %a3, i64 %a4, i64 %a5, i64 0, i64 0, ptr null)
  ret i64 %t4876
else1992:
  %t4877 = load i64, ptr @.sym.slot.335
  %t4878 = icmp eq i64 %t4877, 0
  br i1 %t4878, label %intern1993, label %interned1994
intern1993:
  %t4879 = call i64 @rt_intern(ptr @.str.sym.334)
  store i64 %t4879, ptr @.sym.slot.335
  br label %interned1994
interned1994:
  %t4880 = phi i64 [ %t4877, %else1992 ], [ %t4879, %intern1993 ]
  %t4881 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4881)
  %t4882 = musttail call fastcc i64 @"emit.internal:code:rd-fail"(i64 %t4881, i64 2, i64 %t4880, i64 %a5, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4882
}

define fastcc i64 @"emit.internal:code:rd-list-close"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4886 = icmp eq i64 %argc, 6
  br i1 %t4886, label %argok1996, label %arityerr1995
arityerr1995:
  call void @rt_arity_error(i64 6, i64 %argc, ptr @.proc.337)
  unreachable
argok1996:
  %t4887 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4887)
  %t4888 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t4887, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4889 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4889)
  %t4890 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t4889, i64 1, i64 %t4888, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4891 = icmp ne i64 %t4890, 1
  br i1 %t4891, label %then1997, label %else1998
then1997:
  %t4892 = load i64, ptr @.sym.slot.333
  %t4893 = icmp eq i64 %t4892, 0
  br i1 %t4893, label %intern1999, label %interned2000
intern1999:
  %t4894 = call i64 @rt_intern(ptr @.str.sym.332)
  store i64 %t4894, ptr @.sym.slot.333
  br label %interned2000
interned2000:
  %t4895 = phi i64 [ %t4892, %then1997 ], [ %t4894, %intern1999 ]
  %t4896 = call i64 @rt_cons(i64 %t4895, i64 %t4888)
  ret i64 %t4896
else1998:
  %t4897 = or i64 %a1, %t4888
  %t4898 = and i64 %t4897, 7
  %t4899 = icmp eq i64 %t4898, 0
  br i1 %t4899, label %fixfast2001, label %fixslow2002
fixfast2001:
  %t4900 = icmp slt i64 %a1, %t4888
  %t4901 = select i1 %t4900, i64 257, i64 1
  br label %fixmerge2003
fixslow2002:
  %t4902 = call i64 @rt_lt(i64 %a1, i64 %t4888)
  br label %fixmerge2003
fixmerge2003:
  %t4903 = phi i64 [ %t4901, %fixfast2001 ], [ %t4902, %fixslow2002 ]
  %t4904 = icmp ne i64 %t4903, 1
  br i1 %t4904, label %then2004, label %else2005
then2004:
  br label %merge2006
else2005:
  %t4905 = or i64 %a1, %t4888
  %t4906 = and i64 %t4905, 7
  %t4907 = icmp eq i64 %t4906, 0
  br i1 %t4907, label %fixfast2007, label %fixslow2008
fixfast2007:
  %t4908 = icmp eq i64 %a1, %t4888
  %t4909 = select i1 %t4908, i64 257, i64 1
  br label %fixmerge2009
fixslow2008:
  %t4910 = call i64 @rt_num_eq(i64 %a1, i64 %t4888)
  br label %fixmerge2009
fixmerge2009:
  %t4911 = phi i64 [ %t4909, %fixfast2007 ], [ %t4910, %fixslow2008 ]
  br label %merge2006
merge2006:
  %t4912 = phi i64 [ 257, %then2004 ], [ %t4911, %fixmerge2009 ]
  %t4913 = icmp ne i64 %t4912, 1
  br i1 %t4913, label %then2010, label %else2011
then2010:
  %t4914 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t4914)
  %t4915 = call fastcc i64 @"emit.internal:code:rd-refill"(i64 %t4914, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4916 = icmp ne i64 %t4915, 1
  br i1 %t4916, label %then2012, label %else2013
then2012:
  %t4917 = call i64 @rt_string_length(i64 %t4915)
  %t4918 = load i64, ptr @"emit.internal:rd-list-close"
  call void @rt_check_callable(i64 %t4918)
  %t4919 = musttail call fastcc i64 @"emit.internal:code:rd-list-close"(i64 %t4918, i64 6, i64 %t4915, i64 %t4917, i64 %t4888, i64 %a3, i64 %a4, i64 %a5, i64 0, i64 0, ptr null)
  ret i64 %t4919
else2013:
  %t4920 = load i64, ptr @.sym.slot.335
  %t4921 = icmp eq i64 %t4920, 0
  br i1 %t4921, label %intern2014, label %interned2015
intern2014:
  %t4922 = call i64 @rt_intern(ptr @.str.sym.334)
  store i64 %t4922, ptr @.sym.slot.335
  br label %interned2015
interned2015:
  %t4923 = phi i64 [ %t4920, %else2013 ], [ %t4922, %intern2014 ]
  %t4924 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4924)
  %t4925 = musttail call fastcc i64 @"emit.internal:code:rd-fail"(i64 %t4924, i64 2, i64 %t4923, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4925
else2011:
  %t4926 = call i64 @rt_string_ref(i64 %a0, i64 %t4888)
  %t4927 = call i64 @rt_char_to_integer(i64 %t4926)
  %t4928 = or i64 %t4927, 328
  %t4929 = and i64 %t4928, 7
  %t4930 = icmp eq i64 %t4929, 0
  br i1 %t4930, label %fixfast2016, label %fixslow2017
fixfast2016:
  %t4931 = icmp eq i64 %t4927, 328
  %t4932 = select i1 %t4931, i64 257, i64 1
  br label %fixmerge2018
fixslow2017:
  %t4933 = call i64 @rt_num_eq(i64 %t4927, i64 328)
  br label %fixmerge2018
fixmerge2018:
  %t4934 = phi i64 [ %t4932, %fixfast2016 ], [ %t4933, %fixslow2017 ]
  %t4935 = icmp ne i64 %t4934, 1
  br i1 %t4935, label %then2019, label %else2020
then2019:
  br label %merge2021
else2020:
  %t4936 = or i64 %t4927, 744
  %t4937 = and i64 %t4936, 7
  %t4938 = icmp eq i64 %t4937, 0
  br i1 %t4938, label %fixfast2022, label %fixslow2023
fixfast2022:
  %t4939 = icmp eq i64 %t4927, 744
  %t4940 = select i1 %t4939, i64 257, i64 1
  br label %fixmerge2024
fixslow2023:
  %t4941 = call i64 @rt_num_eq(i64 %t4927, i64 744)
  br label %fixmerge2024
fixmerge2024:
  %t4942 = phi i64 [ %t4940, %fixfast2022 ], [ %t4941, %fixslow2023 ]
  br label %merge2021
merge2021:
  %t4943 = phi i64 [ %t4934, %then2019 ], [ %t4942, %fixmerge2024 ]
  %t4944 = icmp ne i64 %t4943, 1
  br i1 %t4944, label %then2025, label %else2026
then2025:
  %t4945 = or i64 %t4888, 8
  %t4946 = and i64 %t4945, 7
  %t4947 = icmp eq i64 %t4946, 0
  br i1 %t4947, label %fixfast2027, label %fixslow2028
fixfast2027:
  %t4948 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4888, i64 8)
  %t4949 = extractvalue {i64, i1} %t4948, 0
  %t4950 = extractvalue {i64, i1} %t4948, 1
  br i1 %t4950, label %fixslow2028, label %fixmerge2029
fixslow2028:
  %t4951 = call i64 @rt_add(i64 %t4888, i64 8)
  br label %fixmerge2029
fixmerge2029:
  %t4952 = phi i64 [ %t4949, %fixfast2027 ], [ %t4951, %fixslow2028 ]
  %t4953 = call i64 @rt_cons(i64 %a5, i64 %t4952)
  ret i64 %t4953
else2026:
  %t4954 = load i64, ptr @"emit.internal:rd-datum-comment?"
  call void @rt_check_callable(i64 %t4954)
  %t4955 = call fastcc i64 @"emit.internal:code:rd-datum-comment?"(i64 %t4954, i64 3, i64 %a0, i64 %a1, i64 %t4888, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4956 = icmp ne i64 %t4955, 1
  br i1 %t4956, label %then2030, label %else2031
then2030:
  %t4957 = load i64, ptr @"emit.internal:rd-state-child"
  call void @rt_check_callable(i64 %t4957)
  %t4958 = call fastcc i64 @"emit.internal:code:rd-state-child"(i64 %t4957, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4959 = or i64 %t4888, 16
  %t4960 = and i64 %t4959, 7
  %t4961 = icmp eq i64 %t4960, 0
  br i1 %t4961, label %fixfast2032, label %fixslow2033
fixfast2032:
  %t4962 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4888, i64 16)
  %t4963 = extractvalue {i64, i1} %t4962, 0
  %t4964 = extractvalue {i64, i1} %t4962, 1
  br i1 %t4964, label %fixslow2033, label %fixmerge2034
fixslow2033:
  %t4965 = call i64 @rt_add(i64 %t4888, i64 16)
  br label %fixmerge2034
fixmerge2034:
  %t4966 = phi i64 [ %t4963, %fixfast2032 ], [ %t4965, %fixslow2033 ]
  %t4967 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4967)
  %t4968 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t4967, i64 4, i64 %a0, i64 %a1, i64 %t4966, i64 %t4958, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4969 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t4969)
  %t4970 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t4969, i64 4, i64 %a0, i64 %a1, i64 %t4968, i64 %t4958, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4971 = load i64, ptr @"emit.internal:rd-finish"
  call void @rt_check_callable(i64 %t4971)
  %t4972 = call fastcc i64 @"emit.internal:code:rd-finish"(i64 %t4971, i64 2, i64 %t4958, i64 %t4970, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4973 = call i64 @rt_cdr(i64 %t4972)
  %t4974 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4974)
  %t4975 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t4974, i64 1, i64 %t4973, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4976 = icmp ne i64 %t4975, 1
  br i1 %t4976, label %then2035, label %else2036
then2035:
  ret i64 %t4972
else2036:
  %t4977 = call i64 @rt_cdr(i64 %t4972)
  %t4978 = load i64, ptr @"emit.internal:rd-list-close"
  call void @rt_check_callable(i64 %t4978)
  %t4979 = musttail call fastcc i64 @"emit.internal:code:rd-list-close"(i64 %t4978, i64 6, i64 %a0, i64 %a1, i64 %t4977, i64 %a3, i64 %a4, i64 %a5, i64 0, i64 0, ptr null)
  ret i64 %t4979
else2031:
  %t4980 = load i64, ptr @.sym.slot.195
  %t4981 = icmp eq i64 %t4980, 0
  br i1 %t4981, label %intern2037, label %interned2038
intern2037:
  %t4982 = call i64 @rt_intern(ptr @.str.sym.194)
  store i64 %t4982, ptr @.sym.slot.195
  br label %interned2038
interned2038:
  %t4983 = phi i64 [ %t4980, %else2031 ], [ %t4982, %intern2037 ]
  %t4984 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4984)
  %t4985 = musttail call fastcc i64 @"emit.internal:code:rd-fail"(i64 %t4984, i64 2, i64 %t4983, i64 %t4888, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4985
}

define fastcc i64 @"emit.internal:code:rd-datum"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4989 = icmp eq i64 %argc, 4
  br i1 %t4989, label %argok2040, label %arityerr2039
arityerr2039:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.339)
  unreachable
argok2040:
  %t4990 = or i64 0, %a2
  %t4991 = and i64 %t4990, 7
  %t4992 = icmp eq i64 %t4991, 0
  br i1 %t4992, label %fixfast2041, label %fixslow2042
fixfast2041:
  %t4993 = icmp slt i64 0, %a2
  %t4994 = select i1 %t4993, i64 257, i64 1
  br label %fixmerge2043
fixslow2042:
  %t4995 = call i64 @rt_lt(i64 0, i64 %a2)
  br label %fixmerge2043
fixmerge2043:
  %t4996 = phi i64 [ %t4994, %fixfast2041 ], [ %t4995, %fixslow2042 ]
  %t4997 = icmp ne i64 %t4996, 1
  br i1 %t4997, label %then2044, label %else2045
then2044:
  br label %merge2046
else2045:
  %t4998 = or i64 0, %a2
  %t4999 = and i64 %t4998, 7
  %t5000 = icmp eq i64 %t4999, 0
  br i1 %t5000, label %fixfast2047, label %fixslow2048
fixfast2047:
  %t5001 = icmp eq i64 0, %a2
  %t5002 = select i1 %t5001, i64 257, i64 1
  br label %fixmerge2049
fixslow2048:
  %t5003 = call i64 @rt_num_eq(i64 0, i64 %a2)
  br label %fixmerge2049
fixmerge2049:
  %t5004 = phi i64 [ %t5002, %fixfast2047 ], [ %t5003, %fixslow2048 ]
  br label %merge2046
merge2046:
  %t5005 = phi i64 [ 257, %then2044 ], [ %t5004, %fixmerge2049 ]
  %t5006 = icmp ne i64 %t5005, 1
  br i1 %t5006, label %then2050, label %else2051
then2050:
  %t5007 = or i64 %a2, %a1
  %t5008 = and i64 %t5007, 7
  %t5009 = icmp eq i64 %t5008, 0
  br i1 %t5009, label %fixfast2053, label %fixslow2054
fixfast2053:
  %t5010 = icmp slt i64 %a2, %a1
  %t5011 = select i1 %t5010, i64 257, i64 1
  br label %fixmerge2055
fixslow2054:
  %t5012 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge2055
fixmerge2055:
  %t5013 = phi i64 [ %t5011, %fixfast2053 ], [ %t5012, %fixslow2054 ]
  br label %merge2052
else2051:
  br label %merge2052
merge2052:
  %t5014 = phi i64 [ %t5013, %fixmerge2055 ], [ 1, %else2051 ]
  %t5015 = icmp ne i64 %t5014, 1
  br i1 %t5015, label %then2056, label %else2057
then2056:
  %t5016 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t5017 = call i64 @rt_char_to_integer(i64 %t5016)
  %t5018 = or i64 %t5017, 320
  %t5019 = and i64 %t5018, 7
  %t5020 = icmp eq i64 %t5019, 0
  br i1 %t5020, label %fixfast2058, label %fixslow2059
fixfast2058:
  %t5021 = icmp eq i64 %t5017, 320
  %t5022 = select i1 %t5021, i64 257, i64 1
  br label %fixmerge2060
fixslow2059:
  %t5023 = call i64 @rt_num_eq(i64 %t5017, i64 320)
  br label %fixmerge2060
fixmerge2060:
  %t5024 = phi i64 [ %t5022, %fixfast2058 ], [ %t5023, %fixslow2059 ]
  %t5025 = icmp ne i64 %t5024, 1
  br i1 %t5025, label %then2061, label %else2062
then2061:
  %t5026 = or i64 %a2, 8
  %t5027 = and i64 %t5026, 7
  %t5028 = icmp eq i64 %t5027, 0
  br i1 %t5028, label %fixfast2063, label %fixslow2064
fixfast2063:
  %t5029 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5030 = extractvalue {i64, i1} %t5029, 0
  %t5031 = extractvalue {i64, i1} %t5029, 1
  br i1 %t5031, label %fixslow2064, label %fixmerge2065
fixslow2064:
  %t5032 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2065
fixmerge2065:
  %t5033 = phi i64 [ %t5030, %fixfast2063 ], [ %t5032, %fixslow2064 ]
  %t5034 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t5034)
  %t5035 = musttail call fastcc i64 @"emit.internal:code:rd-list"(i64 %t5034, i64 6, i64 %a0, i64 %a1, i64 %t5033, i64 2, i64 %a3, i64 %a2, i64 0, i64 0, ptr null)
  ret i64 %t5035
else2062:
  %t5036 = or i64 %t5017, 728
  %t5037 = and i64 %t5036, 7
  %t5038 = icmp eq i64 %t5037, 0
  br i1 %t5038, label %fixfast2066, label %fixslow2067
fixfast2066:
  %t5039 = icmp eq i64 %t5017, 728
  %t5040 = select i1 %t5039, i64 257, i64 1
  br label %fixmerge2068
fixslow2067:
  %t5041 = call i64 @rt_num_eq(i64 %t5017, i64 728)
  br label %fixmerge2068
fixmerge2068:
  %t5042 = phi i64 [ %t5040, %fixfast2066 ], [ %t5041, %fixslow2067 ]
  %t5043 = icmp ne i64 %t5042, 1
  br i1 %t5043, label %then2069, label %else2070
then2069:
  %t5044 = or i64 %a2, 8
  %t5045 = and i64 %t5044, 7
  %t5046 = icmp eq i64 %t5045, 0
  br i1 %t5046, label %fixfast2071, label %fixslow2072
fixfast2071:
  %t5047 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5048 = extractvalue {i64, i1} %t5047, 0
  %t5049 = extractvalue {i64, i1} %t5047, 1
  br i1 %t5049, label %fixslow2072, label %fixmerge2073
fixslow2072:
  %t5050 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2073
fixmerge2073:
  %t5051 = phi i64 [ %t5048, %fixfast2071 ], [ %t5050, %fixslow2072 ]
  %t5052 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t5052)
  %t5053 = musttail call fastcc i64 @"emit.internal:code:rd-list"(i64 %t5052, i64 6, i64 %a0, i64 %a1, i64 %t5051, i64 2, i64 %a3, i64 %a2, i64 0, i64 0, ptr null)
  ret i64 %t5053
else2070:
  %t5054 = or i64 %t5017, 312
  %t5055 = and i64 %t5054, 7
  %t5056 = icmp eq i64 %t5055, 0
  br i1 %t5056, label %fixfast2074, label %fixslow2075
fixfast2074:
  %t5057 = icmp eq i64 %t5017, 312
  %t5058 = select i1 %t5057, i64 257, i64 1
  br label %fixmerge2076
fixslow2075:
  %t5059 = call i64 @rt_num_eq(i64 %t5017, i64 312)
  br label %fixmerge2076
fixmerge2076:
  %t5060 = phi i64 [ %t5058, %fixfast2074 ], [ %t5059, %fixslow2075 ]
  %t5061 = icmp ne i64 %t5060, 1
  br i1 %t5061, label %then2077, label %else2078
then2077:
  %t5062 = or i64 %a2, 8
  %t5063 = and i64 %t5062, 7
  %t5064 = icmp eq i64 %t5063, 0
  br i1 %t5064, label %fixfast2079, label %fixslow2080
fixfast2079:
  %t5065 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5066 = extractvalue {i64, i1} %t5065, 0
  %t5067 = extractvalue {i64, i1} %t5065, 1
  br i1 %t5067, label %fixslow2080, label %fixmerge2081
fixslow2080:
  %t5068 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2081
fixmerge2081:
  %t5069 = phi i64 [ %t5066, %fixfast2079 ], [ %t5068, %fixslow2080 ]
  %t5070 = load i64, ptr @"emit.internal:rd-quote"
  call void @rt_check_callable(i64 %t5070)
  %t5071 = musttail call fastcc i64 @"emit.internal:code:rd-quote"(i64 %t5070, i64 4, i64 %a0, i64 %a1, i64 %t5069, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5071
else2078:
  %t5072 = or i64 %t5017, 768
  %t5073 = and i64 %t5072, 7
  %t5074 = icmp eq i64 %t5073, 0
  br i1 %t5074, label %fixfast2082, label %fixslow2083
fixfast2082:
  %t5075 = icmp eq i64 %t5017, 768
  %t5076 = select i1 %t5075, i64 257, i64 1
  br label %fixmerge2084
fixslow2083:
  %t5077 = call i64 @rt_num_eq(i64 %t5017, i64 768)
  br label %fixmerge2084
fixmerge2084:
  %t5078 = phi i64 [ %t5076, %fixfast2082 ], [ %t5077, %fixslow2083 ]
  %t5079 = icmp ne i64 %t5078, 1
  br i1 %t5079, label %then2085, label %else2086
then2085:
  %t5080 = or i64 %a2, 8
  %t5081 = and i64 %t5080, 7
  %t5082 = icmp eq i64 %t5081, 0
  br i1 %t5082, label %fixfast2087, label %fixslow2088
fixfast2087:
  %t5083 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5084 = extractvalue {i64, i1} %t5083, 0
  %t5085 = extractvalue {i64, i1} %t5083, 1
  br i1 %t5085, label %fixslow2088, label %fixmerge2089
fixslow2088:
  %t5086 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2089
fixmerge2089:
  %t5087 = phi i64 [ %t5084, %fixfast2087 ], [ %t5086, %fixslow2088 ]
  %t5088 = load i64, ptr @"emit.internal:rd-quasi"
  call void @rt_check_callable(i64 %t5088)
  %t5089 = musttail call fastcc i64 @"emit.internal:code:rd-quasi"(i64 %t5088, i64 4, i64 %a0, i64 %a1, i64 %t5087, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5089
else2086:
  %t5090 = or i64 %t5017, 352
  %t5091 = and i64 %t5090, 7
  %t5092 = icmp eq i64 %t5091, 0
  br i1 %t5092, label %fixfast2090, label %fixslow2091
fixfast2090:
  %t5093 = icmp eq i64 %t5017, 352
  %t5094 = select i1 %t5093, i64 257, i64 1
  br label %fixmerge2092
fixslow2091:
  %t5095 = call i64 @rt_num_eq(i64 %t5017, i64 352)
  br label %fixmerge2092
fixmerge2092:
  %t5096 = phi i64 [ %t5094, %fixfast2090 ], [ %t5095, %fixslow2091 ]
  %t5097 = icmp ne i64 %t5096, 1
  br i1 %t5097, label %then2093, label %else2094
then2093:
  %t5098 = or i64 %a2, 8
  %t5099 = and i64 %t5098, 7
  %t5100 = icmp eq i64 %t5099, 0
  br i1 %t5100, label %fixfast2095, label %fixslow2096
fixfast2095:
  %t5101 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5102 = extractvalue {i64, i1} %t5101, 0
  %t5103 = extractvalue {i64, i1} %t5101, 1
  br i1 %t5103, label %fixslow2096, label %fixmerge2097
fixslow2096:
  %t5104 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2097
fixmerge2097:
  %t5105 = phi i64 [ %t5102, %fixfast2095 ], [ %t5104, %fixslow2096 ]
  %t5106 = load i64, ptr @"emit.internal:rd-unquote"
  call void @rt_check_callable(i64 %t5106)
  %t5107 = musttail call fastcc i64 @"emit.internal:code:rd-unquote"(i64 %t5106, i64 4, i64 %a0, i64 %a1, i64 %t5105, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5107
else2094:
  %t5108 = or i64 %t5017, 272
  %t5109 = and i64 %t5108, 7
  %t5110 = icmp eq i64 %t5109, 0
  br i1 %t5110, label %fixfast2098, label %fixslow2099
fixfast2098:
  %t5111 = icmp eq i64 %t5017, 272
  %t5112 = select i1 %t5111, i64 257, i64 1
  br label %fixmerge2100
fixslow2099:
  %t5113 = call i64 @rt_num_eq(i64 %t5017, i64 272)
  br label %fixmerge2100
fixmerge2100:
  %t5114 = phi i64 [ %t5112, %fixfast2098 ], [ %t5113, %fixslow2099 ]
  %t5115 = icmp ne i64 %t5114, 1
  br i1 %t5115, label %then2101, label %else2102
then2101:
  %t5116 = or i64 %a2, 8
  %t5117 = and i64 %t5116, 7
  %t5118 = icmp eq i64 %t5117, 0
  br i1 %t5118, label %fixfast2103, label %fixslow2104
fixfast2103:
  %t5119 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5120 = extractvalue {i64, i1} %t5119, 0
  %t5121 = extractvalue {i64, i1} %t5119, 1
  br i1 %t5121, label %fixslow2104, label %fixmerge2105
fixslow2104:
  %t5122 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2105
fixmerge2105:
  %t5123 = phi i64 [ %t5120, %fixfast2103 ], [ %t5122, %fixslow2104 ]
  %t5124 = load i64, ptr @"emit.internal:rd-string"
  call void @rt_check_callable(i64 %t5124)
  %t5125 = musttail call fastcc i64 @"emit.internal:code:rd-string"(i64 %t5124, i64 4, i64 %a0, i64 %a1, i64 %t5123, i64 %a2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5125
else2102:
  %t5126 = or i64 %t5017, 280
  %t5127 = and i64 %t5126, 7
  %t5128 = icmp eq i64 %t5127, 0
  br i1 %t5128, label %fixfast2106, label %fixslow2107
fixfast2106:
  %t5129 = icmp eq i64 %t5017, 280
  %t5130 = select i1 %t5129, i64 257, i64 1
  br label %fixmerge2108
fixslow2107:
  %t5131 = call i64 @rt_num_eq(i64 %t5017, i64 280)
  br label %fixmerge2108
fixmerge2108:
  %t5132 = phi i64 [ %t5130, %fixfast2106 ], [ %t5131, %fixslow2107 ]
  %t5133 = icmp ne i64 %t5132, 1
  br i1 %t5133, label %then2109, label %else2110
then2109:
  %t5134 = or i64 %a2, 8
  %t5135 = and i64 %t5134, 7
  %t5136 = icmp eq i64 %t5135, 0
  br i1 %t5136, label %fixfast2111, label %fixslow2112
fixfast2111:
  %t5137 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5138 = extractvalue {i64, i1} %t5137, 0
  %t5139 = extractvalue {i64, i1} %t5137, 1
  br i1 %t5139, label %fixslow2112, label %fixmerge2113
fixslow2112:
  %t5140 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2113
fixmerge2113:
  %t5141 = phi i64 [ %t5138, %fixfast2111 ], [ %t5140, %fixslow2112 ]
  %t5142 = load i64, ptr @"emit.internal:rd-hash"
  call void @rt_check_callable(i64 %t5142)
  %t5143 = musttail call fastcc i64 @"emit.internal:code:rd-hash"(i64 %t5142, i64 4, i64 %a0, i64 %a1, i64 %t5141, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5143
else2110:
  %t5144 = or i64 %t5017, 992
  %t5145 = and i64 %t5144, 7
  %t5146 = icmp eq i64 %t5145, 0
  br i1 %t5146, label %fixfast2114, label %fixslow2115
fixfast2114:
  %t5147 = icmp eq i64 %t5017, 992
  %t5148 = select i1 %t5147, i64 257, i64 1
  br label %fixmerge2116
fixslow2115:
  %t5149 = call i64 @rt_num_eq(i64 %t5017, i64 992)
  br label %fixmerge2116
fixmerge2116:
  %t5150 = phi i64 [ %t5148, %fixfast2114 ], [ %t5149, %fixslow2115 ]
  %t5151 = icmp ne i64 %t5150, 1
  br i1 %t5151, label %then2117, label %else2118
then2117:
  %t5152 = or i64 %a2, 8
  %t5153 = and i64 %t5152, 7
  %t5154 = icmp eq i64 %t5153, 0
  br i1 %t5154, label %fixfast2119, label %fixslow2120
fixfast2119:
  %t5155 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5156 = extractvalue {i64, i1} %t5155, 0
  %t5157 = extractvalue {i64, i1} %t5155, 1
  br i1 %t5157, label %fixslow2120, label %fixmerge2121
fixslow2120:
  %t5158 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2121
fixmerge2121:
  %t5159 = phi i64 [ %t5156, %fixfast2119 ], [ %t5158, %fixslow2120 ]
  %t5160 = load i64, ptr @"emit.internal:rd-bar"
  call void @rt_check_callable(i64 %t5160)
  %t5161 = musttail call fastcc i64 @"emit.internal:code:rd-bar"(i64 %t5160, i64 4, i64 %a0, i64 %a1, i64 %t5159, i64 %a2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5161
else2118:
  %t5162 = or i64 %t5017, 328
  %t5163 = and i64 %t5162, 7
  %t5164 = icmp eq i64 %t5163, 0
  br i1 %t5164, label %fixfast2122, label %fixslow2123
fixfast2122:
  %t5165 = icmp eq i64 %t5017, 328
  %t5166 = select i1 %t5165, i64 257, i64 1
  br label %fixmerge2124
fixslow2123:
  %t5167 = call i64 @rt_num_eq(i64 %t5017, i64 328)
  br label %fixmerge2124
fixmerge2124:
  %t5168 = phi i64 [ %t5166, %fixfast2122 ], [ %t5167, %fixslow2123 ]
  %t5169 = icmp ne i64 %t5168, 1
  br i1 %t5169, label %then2125, label %else2126
then2125:
  br label %merge2127
else2126:
  %t5170 = or i64 %t5017, 744
  %t5171 = and i64 %t5170, 7
  %t5172 = icmp eq i64 %t5171, 0
  br i1 %t5172, label %fixfast2128, label %fixslow2129
fixfast2128:
  %t5173 = icmp eq i64 %t5017, 744
  %t5174 = select i1 %t5173, i64 257, i64 1
  br label %fixmerge2130
fixslow2129:
  %t5175 = call i64 @rt_num_eq(i64 %t5017, i64 744)
  br label %fixmerge2130
fixmerge2130:
  %t5176 = phi i64 [ %t5174, %fixfast2128 ], [ %t5175, %fixslow2129 ]
  br label %merge2127
merge2127:
  %t5177 = phi i64 [ %t5168, %then2125 ], [ %t5176, %fixmerge2130 ]
  %t5178 = icmp ne i64 %t5177, 1
  br i1 %t5178, label %then2131, label %else2132
then2131:
  %t5179 = load i64, ptr @.sym.slot.195
  %t5180 = icmp eq i64 %t5179, 0
  br i1 %t5180, label %intern2133, label %interned2134
intern2133:
  %t5181 = call i64 @rt_intern(ptr @.str.sym.194)
  store i64 %t5181, ptr @.sym.slot.195
  br label %interned2134
interned2134:
  %t5182 = phi i64 [ %t5179, %then2131 ], [ %t5181, %intern2133 ]
  %t5183 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5183)
  %t5184 = musttail call fastcc i64 @"emit.internal:code:rd-fail"(i64 %t5183, i64 2, i64 %t5182, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5184
else2132:
  %t5185 = load i64, ptr @"emit.internal:rd-dot?"
  call void @rt_check_callable(i64 %t5185)
  %t5186 = call fastcc i64 @"emit.internal:code:rd-dot?"(i64 %t5185, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5187 = icmp ne i64 %t5186, 1
  br i1 %t5187, label %then2135, label %else2136
then2135:
  %t5188 = load i64, ptr @.sym.slot.195
  %t5189 = icmp eq i64 %t5188, 0
  br i1 %t5189, label %intern2137, label %interned2138
intern2137:
  %t5190 = call i64 @rt_intern(ptr @.str.sym.194)
  store i64 %t5190, ptr @.sym.slot.195
  br label %interned2138
interned2138:
  %t5191 = phi i64 [ %t5188, %then2135 ], [ %t5190, %intern2137 ]
  %t5192 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5192)
  %t5193 = musttail call fastcc i64 @"emit.internal:code:rd-fail"(i64 %t5192, i64 2, i64 %t5191, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5193
else2136:
  %t5194 = load i64, ptr @"emit.internal:rd-atom"
  call void @rt_check_callable(i64 %t5194)
  %t5195 = musttail call fastcc i64 @"emit.internal:code:rd-atom"(i64 %t5194, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5195
else2057:
  %t5196 = or i64 %a2, 0
  %t5197 = and i64 %t5196, 7
  %t5198 = icmp eq i64 %t5197, 0
  br i1 %t5198, label %fixfast2139, label %fixslow2140
fixfast2139:
  %t5199 = icmp slt i64 %a2, 0
  %t5200 = select i1 %t5199, i64 257, i64 1
  br label %fixmerge2141
fixslow2140:
  %t5201 = call i64 @rt_lt(i64 %a2, i64 0)
  br label %fixmerge2141
fixmerge2141:
  %t5202 = phi i64 [ %t5200, %fixfast2139 ], [ %t5201, %fixslow2140 ]
  %t5203 = icmp ne i64 %t5202, 1
  br i1 %t5203, label %then2142, label %else2143
then2142:
  %t5204 = load i64, ptr @.sym.slot.333
  %t5205 = icmp eq i64 %t5204, 0
  br i1 %t5205, label %intern2144, label %interned2145
intern2144:
  %t5206 = call i64 @rt_intern(ptr @.str.sym.332)
  store i64 %t5206, ptr @.sym.slot.333
  br label %interned2145
interned2145:
  %t5207 = phi i64 [ %t5204, %then2142 ], [ %t5206, %intern2144 ]
  %t5208 = call i64 @rt_cons(i64 %t5207, i64 %a2)
  ret i64 %t5208
else2143:
  %t5209 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t5209)
  %t5210 = call fastcc i64 @"emit.internal:code:rd-refill"(i64 %t5209, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5211 = icmp ne i64 %t5210, 1
  br i1 %t5211, label %then2146, label %else2147
then2146:
  %t5212 = call i64 @rt_string_length(i64 %t5210)
  %t5213 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5213)
  %t5214 = musttail call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t5213, i64 4, i64 %t5210, i64 %t5212, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5214
else2147:
  %t5215 = load i64, ptr @.sym.slot.257
  %t5216 = icmp eq i64 %t5215, 0
  br i1 %t5216, label %intern2148, label %interned2149
intern2148:
  %t5217 = call i64 @rt_intern(ptr @.str.sym.256)
  store i64 %t5217, ptr @.sym.slot.257
  br label %interned2149
interned2149:
  %t5218 = phi i64 [ %t5215, %else2147 ], [ %t5217, %intern2148 ]
  %t5219 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5219)
  %t5220 = musttail call fastcc i64 @"emit.internal:code:rd-fail"(i64 %t5219, i64 2, i64 %t5218, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5220
}

define fastcc i64 @"emit.internal:code:%port-rtd"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5225 = icmp eq i64 %argc, 0
  br i1 %t5225, label %argok2151, label %arityerr2150
arityerr2150:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.341)
  unreachable
argok2151:
  %t5226 = load i64, ptr @"emit.internal:%port-rtd-cell"
  %t5227 = icmp ne i64 %t5226, 1
  br i1 %t5227, label %then2152, label %else2153
then2152:
  %t5228 = load i64, ptr @"emit.internal:%port-rtd-cell"
  ret i64 %t5228
else2153:
  %t5229 = ptrtoint ptr @.str.obj.343 to i64
  %t5230 = or i64 %t5229, 7
  %t5231 = call i64 @rt_make_record_type(i64 %t5230)
  %t5232 = call i64 @rt_root_slot(ptr @"emit.internal:%port-rtd-cell", i64 %t5231)
  store i64 %t5232, ptr @"emit.internal:%port-rtd-cell"
  %t5233 = load i64, ptr @"emit.internal:%port-rtd-cell"
  ret i64 %t5233
}

define fastcc i64 @"emit.internal:code:%make-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5237 = icmp eq i64 %argc, 6
  br i1 %t5237, label %argok2155, label %arityerr2154
arityerr2154:
  call void @rt_arity_error(i64 6, i64 %argc, ptr @.proc.345)
  unreachable
argok2155:
  %t5238 = load i64, ptr @"emit.internal:%port-rtd"
  call void @rt_check_callable(i64 %t5238)
  %t5239 = call fastcc i64 @"emit.internal:code:%port-rtd"(i64 %t5238, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5240 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5240)
  %t5241 = and i64 %t5240, -8
  %t5242 = inttoptr i64 %t5241 to ptr
  %t5243 = load i64, ptr %t5242
  %t5244 = inttoptr i64 %t5243 to ptr
  %t5245 = call fastcc i64%t5244(i64 %t5240, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5246 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t5246)
  %t5247 = call fastcc i64 @"emit.internal:code:list->vector"(i64 %t5246, i64 1, i64 %t5245, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5248 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5248)
  %t5249 = and i64 %t5248, -8
  %t5250 = inttoptr i64 %t5249 to ptr
  %t5251 = load i64, ptr %t5250
  %t5252 = inttoptr i64 %t5251 to ptr
  %t5253 = call fastcc i64%t5252(i64 %t5248, i64 8, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %t5247, i64 1, ptr null)
  %t5254 = call i64 @rt_make_record(i64 %t5239, i64 %t5253)
  ret i64 %t5254
}

define fastcc i64 @"emit.internal:code:%make-binary-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5258 = icmp eq i64 %argc, 4
  br i1 %t5258, label %argok2157, label %arityerr2156
arityerr2156:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.347)
  unreachable
argok2157:
  %t5259 = load i64, ptr @"emit.internal:%port-rtd"
  call void @rt_check_callable(i64 %t5259)
  %t5260 = call fastcc i64 @"emit.internal:code:%port-rtd"(i64 %t5259, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5261 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5261)
  %t5262 = and i64 %t5261, -8
  %t5263 = inttoptr i64 %t5262 to ptr
  %t5264 = load i64, ptr %t5263
  %t5265 = inttoptr i64 %t5264 to ptr
  %t5266 = call fastcc i64%t5265(i64 %t5261, i64 8, i64 1, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 1, i64 1, i64 257, ptr null)
  %t5267 = call i64 @rt_make_record(i64 %t5260, i64 %t5266)
  ret i64 %t5267
}

define fastcc i64 @"emit.internal:code:%port-buf"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5271 = icmp eq i64 %argc, 1
  br i1 %t5271, label %argok2159, label %arityerr2158
arityerr2158:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.349)
  unreachable
argok2159:
  %t5272 = call i64 @rt_record_ref(i64 %a0, i64 16)
  ret i64 %t5272
}

define fastcc i64 @"emit.internal:code:%port-more"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5276 = icmp eq i64 %argc, 1
  br i1 %t5276, label %argok2161, label %arityerr2160
arityerr2160:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.351)
  unreachable
argok2161:
  %t5277 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t5278 = call i64 @rt_pair_p(i64 %t5277)
  %t5279 = icmp ne i64 %t5278, 1
  br i1 %t5279, label %then2162, label %else2163
then2162:
  %t5280 = call i64 @rt_car(i64 %t5277)
  ret i64 %t5280
else2163:
  ret i64 1
}

define fastcc i64 @"emit.internal:code_1514"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5284 = icmp eq i64 %argc, 0
  br i1 %t5284, label %argok2165, label %arityerr2164
arityerr2164:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.353)
  unreachable
argok2165:
  %t5285 = and i64 %self, -8
  %t5286 = inttoptr i64 %t5285 to ptr
  %t5287 = getelementptr i64, ptr %t5286, i64 1
  %t5288 = load i64, ptr %t5287
  %t5289 = call i64 @rt_record_ref(i64 %t5288, i64 16)
  %t5290 = and i64 %self, -8
  %t5291 = inttoptr i64 %t5290 to ptr
  %t5292 = getelementptr i64, ptr %t5291, i64 1
  %t5293 = load i64, ptr %t5292
  %t5294 = call i64 @rt_record_ref(i64 %t5293, i64 56)
  %t5295 = icmp ne i64 %t5294, 1
  br i1 %t5295, label %then2166, label %else2167
then2166:
  %t5296 = call i64 @rt_bytevector_length(i64 %t5289)
  br label %merge2168
else2167:
  %t5297 = call i64 @rt_string_length(i64 %t5289)
  br label %merge2168
merge2168:
  %t5298 = phi i64 [ %t5296, %then2166 ], [ %t5297, %else2167 ]
  %t5299 = and i64 %self, -8
  %t5300 = inttoptr i64 %t5299 to ptr
  %t5301 = getelementptr i64, ptr %t5300, i64 2
  %t5302 = load i64, ptr %t5301
  %t5303 = or i64 %t5302, %t5298
  %t5304 = and i64 %t5303, 7
  %t5305 = icmp eq i64 %t5304, 0
  br i1 %t5305, label %fixfast2169, label %fixslow2170
fixfast2169:
  %t5306 = icmp slt i64 %t5302, %t5298
  %t5307 = select i1 %t5306, i64 257, i64 1
  br label %fixmerge2171
fixslow2170:
  %t5308 = call i64 @rt_lt(i64 %t5302, i64 %t5298)
  br label %fixmerge2171
fixmerge2171:
  %t5309 = phi i64 [ %t5307, %fixfast2169 ], [ %t5308, %fixslow2170 ]
  %t5310 = icmp ne i64 %t5309, 1
  br i1 %t5310, label %then2172, label %else2173
then2172:
  ret i64 %t5289
else2173:
  %t5311 = and i64 %self, -8
  %t5312 = inttoptr i64 %t5311 to ptr
  %t5313 = getelementptr i64, ptr %t5312, i64 3
  %t5314 = load i64, ptr %t5313
  %t5315 = call i64 @rt_input_refill(i64 %t5314)
  %t5316 = icmp ne i64 %t5315, 1
  br i1 %t5316, label %then2174, label %else2175
then2174:
  %t5317 = and i64 %self, -8
  %t5318 = inttoptr i64 %t5317 to ptr
  %t5319 = getelementptr i64, ptr %t5318, i64 1
  %t5320 = load i64, ptr %t5319
  %t5321 = call i64 @rt_record_set(i64 %t5320, i64 16, i64 %t5315)
  %t5322 = musttail call fastcc i64 @"emit.internal:code_1514"(i64 %self, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5322
else2175:
  ret i64 1
}

define fastcc i64 @"emit.internal:code_1512"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5323 = icmp eq i64 %argc, 1
  br i1 %t5323, label %argok2177, label %arityerr2176
arityerr2176:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok2177:
  %t5324 = call ptr @rt_alloc_words(i64 5)
  %t5325 = ptrtoint ptr %t5324 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1514" to i64), ptr %t5324
  %t5326 = or i64 %t5325, 4
  %t5327 = and i64 %self, -8
  %t5328 = inttoptr i64 %t5327 to ptr
  %t5329 = getelementptr i64, ptr %t5328, i64 1
  %t5330 = load i64, ptr %t5329
  %t5331 = getelementptr i64, ptr %t5324, i64 1
  store i64 %t5330, ptr %t5331
  %t5332 = getelementptr i64, ptr %t5324, i64 2
  store i64 %a0, ptr %t5332
  %t5333 = and i64 %self, -8
  %t5334 = inttoptr i64 %t5333 to ptr
  %t5335 = getelementptr i64, ptr %t5334, i64 2
  %t5336 = load i64, ptr %t5335
  %t5337 = getelementptr i64, ptr %t5324, i64 3
  store i64 %t5336, ptr %t5337
  %t5338 = getelementptr i64, ptr %t5324, i64 4
  store i64 %t5326, ptr %t5338
  %t5339 = musttail call fastcc i64 @"emit.internal:code_1514"(i64 %t5326, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5339
}

define fastcc i64 @"emit.internal:code:%file-source"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5340 = icmp eq i64 %argc, 2
  br i1 %t5340, label %argok2179, label %arityerr2178
arityerr2178:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.355)
  unreachable
argok2179:
  %t5341 = call ptr @rt_alloc_words(i64 3)
  %t5342 = ptrtoint ptr %t5341 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1512" to i64), ptr %t5341
  %t5343 = getelementptr i64, ptr %t5341, i64 1
  store i64 %a0, ptr %t5343
  %t5344 = getelementptr i64, ptr %t5341, i64 2
  store i64 %a1, ptr %t5344
  %t5345 = or i64 %t5342, 4
  ret i64 %t5345
}

define fastcc i64 @"emit.internal:code:%port-compact!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5349 = icmp eq i64 %argc, 1
  br i1 %t5349, label %argok2181, label %arityerr2180
arityerr2180:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.357)
  unreachable
argok2181:
  %t5350 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t5351 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t5352 = call i64 @rt_pair_p(i64 %t5351)
  %t5353 = icmp ne i64 %t5352, 1
  br i1 %t5353, label %then2182, label %else2183
then2182:
  %t5354 = or i64 32768, %t5350
  %t5355 = and i64 %t5354, 7
  %t5356 = icmp eq i64 %t5355, 0
  br i1 %t5356, label %fixfast2185, label %fixslow2186
fixfast2185:
  %t5357 = icmp slt i64 32768, %t5350
  %t5358 = select i1 %t5357, i64 257, i64 1
  br label %fixmerge2187
fixslow2186:
  %t5359 = call i64 @rt_lt(i64 32768, i64 %t5350)
  br label %fixmerge2187
fixmerge2187:
  %t5360 = phi i64 [ %t5358, %fixfast2185 ], [ %t5359, %fixslow2186 ]
  %t5361 = icmp ne i64 %t5360, 1
  br i1 %t5361, label %then2188, label %else2189
then2188:
  br label %merge2190
else2189:
  %t5362 = or i64 32768, %t5350
  %t5363 = and i64 %t5362, 7
  %t5364 = icmp eq i64 %t5363, 0
  br i1 %t5364, label %fixfast2191, label %fixslow2192
fixfast2191:
  %t5365 = icmp eq i64 32768, %t5350
  %t5366 = select i1 %t5365, i64 257, i64 1
  br label %fixmerge2193
fixslow2192:
  %t5367 = call i64 @rt_num_eq(i64 32768, i64 %t5350)
  br label %fixmerge2193
fixmerge2193:
  %t5368 = phi i64 [ %t5366, %fixfast2191 ], [ %t5367, %fixslow2192 ]
  br label %merge2190
merge2190:
  %t5369 = phi i64 [ 257, %then2188 ], [ %t5368, %fixmerge2193 ]
  br label %merge2184
else2183:
  br label %merge2184
merge2184:
  %t5370 = phi i64 [ %t5369, %merge2190 ], [ 1, %else2183 ]
  %t5371 = icmp ne i64 %t5370, 1
  br i1 %t5371, label %then2194, label %else2195
then2194:
  %t5372 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t5373 = call i64 @rt_string_length(i64 %t5372)
  %t5374 = or i64 %t5373, %t5350
  %t5375 = and i64 %t5374, 7
  %t5376 = icmp eq i64 %t5375, 0
  br i1 %t5376, label %fixfast2196, label %fixslow2197
fixfast2196:
  %t5377 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5373, i64 %t5350)
  %t5378 = extractvalue {i64, i1} %t5377, 0
  %t5379 = extractvalue {i64, i1} %t5377, 1
  br i1 %t5379, label %fixslow2197, label %fixmerge2198
fixslow2197:
  %t5380 = call i64 @rt_sub(i64 %t5373, i64 %t5350)
  br label %fixmerge2198
fixmerge2198:
  %t5381 = phi i64 [ %t5378, %fixfast2196 ], [ %t5380, %fixslow2197 ]
  %t5382 = or i64 64, %t5381
  %t5383 = and i64 %t5382, 7
  %t5384 = icmp eq i64 %t5383, 0
  br i1 %t5384, label %fixfast2199, label %fixslow2200
fixfast2199:
  %t5385 = ashr i64 64, 3
  %t5386 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t5385, i64 %t5381)
  %t5387 = extractvalue {i64, i1} %t5386, 0
  %t5388 = extractvalue {i64, i1} %t5386, 1
  br i1 %t5388, label %fixslow2200, label %fixmerge2201
fixslow2200:
  %t5389 = call i64 @rt_mul(i64 64, i64 %t5381)
  br label %fixmerge2201
fixmerge2201:
  %t5390 = phi i64 [ %t5387, %fixfast2199 ], [ %t5389, %fixslow2200 ]
  %t5391 = or i64 %t5390, %t5373
  %t5392 = and i64 %t5391, 7
  %t5393 = icmp eq i64 %t5392, 0
  br i1 %t5393, label %fixfast2202, label %fixslow2203
fixfast2202:
  %t5394 = icmp slt i64 %t5390, %t5373
  %t5395 = select i1 %t5394, i64 257, i64 1
  br label %fixmerge2204
fixslow2203:
  %t5396 = call i64 @rt_lt(i64 %t5390, i64 %t5373)
  br label %fixmerge2204
fixmerge2204:
  %t5397 = phi i64 [ %t5395, %fixfast2202 ], [ %t5396, %fixslow2203 ]
  %t5398 = icmp ne i64 %t5397, 1
  br i1 %t5398, label %then2205, label %else2206
then2205:
  br label %merge2207
else2206:
  %t5399 = or i64 %t5390, %t5373
  %t5400 = and i64 %t5399, 7
  %t5401 = icmp eq i64 %t5400, 0
  br i1 %t5401, label %fixfast2208, label %fixslow2209
fixfast2208:
  %t5402 = icmp eq i64 %t5390, %t5373
  %t5403 = select i1 %t5402, i64 257, i64 1
  br label %fixmerge2210
fixslow2209:
  %t5404 = call i64 @rt_num_eq(i64 %t5390, i64 %t5373)
  br label %fixmerge2210
fixmerge2210:
  %t5405 = phi i64 [ %t5403, %fixfast2208 ], [ %t5404, %fixslow2209 ]
  br label %merge2207
merge2207:
  %t5406 = phi i64 [ 257, %then2205 ], [ %t5405, %fixmerge2210 ]
  %t5407 = icmp ne i64 %t5406, 1
  br i1 %t5407, label %then2211, label %else2212
then2211:
  %t5408 = call i64 @rt_cdr(i64 %t5351)
  %t5409 = call i64 @rt_input_drop(i64 %t5408, i64 %t5350)
  %t5410 = call i64 @rt_record_set(i64 %a0, i64 16, i64 %t5409)
  %t5411 = call i64 @rt_record_set(i64 %a0, i64 24, i64 0)
  ret i64 %t5411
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
  %t42 = ptrtoint ptr @"clo.emit.internal:code:caaar" to i64
  %t43 = or i64 %t42, 4
  %t44 = call i64 @rt_root_slot(ptr @"emit.internal:caaar", i64 %t43)
  store i64 %t44, ptr @"emit.internal:caaar"
  ret i64 17
}

define i64 @"emit.internal:__init_7"() {
entry:
  %t49 = ptrtoint ptr @"clo.emit.internal:code:caadr" to i64
  %t50 = or i64 %t49, 4
  %t51 = call i64 @rt_root_slot(ptr @"emit.internal:caadr", i64 %t50)
  store i64 %t51, ptr @"emit.internal:caadr"
  ret i64 17
}

define i64 @"emit.internal:__init_8"() {
entry:
  %t56 = ptrtoint ptr @"clo.emit.internal:code:cadar" to i64
  %t57 = or i64 %t56, 4
  %t58 = call i64 @rt_root_slot(ptr @"emit.internal:cadar", i64 %t57)
  store i64 %t58, ptr @"emit.internal:cadar"
  ret i64 17
}

define i64 @"emit.internal:__init_9"() {
entry:
  %t63 = ptrtoint ptr @"clo.emit.internal:code:caddr" to i64
  %t64 = or i64 %t63, 4
  %t65 = call i64 @rt_root_slot(ptr @"emit.internal:caddr", i64 %t64)
  store i64 %t65, ptr @"emit.internal:caddr"
  ret i64 17
}

define i64 @"emit.internal:__init_10"() {
entry:
  %t70 = ptrtoint ptr @"clo.emit.internal:code:cdaar" to i64
  %t71 = or i64 %t70, 4
  %t72 = call i64 @rt_root_slot(ptr @"emit.internal:cdaar", i64 %t71)
  store i64 %t72, ptr @"emit.internal:cdaar"
  ret i64 17
}

define i64 @"emit.internal:__init_11"() {
entry:
  %t77 = ptrtoint ptr @"clo.emit.internal:code:cdadr" to i64
  %t78 = or i64 %t77, 4
  %t79 = call i64 @rt_root_slot(ptr @"emit.internal:cdadr", i64 %t78)
  store i64 %t79, ptr @"emit.internal:cdadr"
  ret i64 17
}

define i64 @"emit.internal:__init_12"() {
entry:
  %t84 = ptrtoint ptr @"clo.emit.internal:code:cddar" to i64
  %t85 = or i64 %t84, 4
  %t86 = call i64 @rt_root_slot(ptr @"emit.internal:cddar", i64 %t85)
  store i64 %t86, ptr @"emit.internal:cddar"
  ret i64 17
}

define i64 @"emit.internal:__init_13"() {
entry:
  %t91 = ptrtoint ptr @"clo.emit.internal:code:cdddr" to i64
  %t92 = or i64 %t91, 4
  %t93 = call i64 @rt_root_slot(ptr @"emit.internal:cdddr", i64 %t92)
  store i64 %t93, ptr @"emit.internal:cdddr"
  ret i64 17
}

define i64 @"emit.internal:__init_14"() {
entry:
  %t147 = ptrtoint ptr @"clo.emit.internal:code:length" to i64
  %t148 = or i64 %t147, 4
  %t149 = call i64 @rt_root_slot(ptr @"emit.internal:length", i64 %t148)
  store i64 %t149, ptr @"emit.internal:length"
  ret i64 17
}

define i64 @"emit.internal:__init_15"() {
entry:
  %t161 = ptrtoint ptr @"clo.emit.internal:code:reverse" to i64
  %t162 = or i64 %t161, 4
  %t163 = call i64 @rt_root_slot(ptr @"emit.internal:reverse", i64 %t162)
  store i64 %t163, ptr @"emit.internal:reverse"
  ret i64 17
}

define i64 @"emit.internal:__init_16"() {
entry:
  %t182 = ptrtoint ptr @"clo.emit.internal:code:filter" to i64
  %t183 = or i64 %t182, 4
  %t184 = call i64 @rt_root_slot(ptr @"emit.internal:filter", i64 %t183)
  store i64 %t184, ptr @"emit.internal:filter"
  ret i64 17
}

define i64 @"emit.internal:__init_17"() {
entry:
  %t197 = ptrtoint ptr @"clo.emit.internal:code:fold-right" to i64
  %t198 = or i64 %t197, 4
  %t199 = call i64 @rt_root_slot(ptr @"emit.internal:fold-right", i64 %t198)
  store i64 %t199, ptr @"emit.internal:fold-right"
  ret i64 17
}

define i64 @"emit.internal:__init_18"() {
entry:
  %t204 = ptrtoint ptr @"clo.emit.internal:code:cadddr" to i64
  %t205 = or i64 %t204, 4
  %t206 = call i64 @rt_root_slot(ptr @"emit.internal:cadddr", i64 %t205)
  store i64 %t206, ptr @"emit.internal:cadddr"
  ret i64 17
}

define i64 @"emit.internal:__init_19"() {
entry:
  %t239 = ptrtoint ptr @"clo.emit.internal:code:iota" to i64
  %t240 = or i64 %t239, 4
  %t241 = call i64 @rt_root_slot(ptr @"emit.internal:iota", i64 %t240)
  store i64 %t241, ptr @"emit.internal:iota"
  ret i64 17
}

define i64 @"emit.internal:__init_20"() {
entry:
  %t244 = ptrtoint ptr @"clo.emit.internal:code:void" to i64
  %t245 = or i64 %t244, 4
  %t246 = call i64 @rt_root_slot(ptr @"emit.internal:void", i64 %t245)
  store i64 %t246, ptr @"emit.internal:void"
  ret i64 17
}

define i64 @"emit.internal:__init_21"() {
entry:
  %t335 = ptrtoint ptr @"clo.emit.internal:code:%digit-in-radix" to i64
  %t336 = or i64 %t335, 4
  %t337 = call i64 @rt_root_slot(ptr @"emit.internal:%digit-in-radix", i64 %t336)
  store i64 %t337, ptr @"emit.internal:%digit-in-radix"
  ret i64 17
}

define i64 @"emit.internal:__init_22"() {
entry:
  %t378 = ptrtoint ptr @"clo.emit.internal:code:%radix-digits" to i64
  %t379 = or i64 %t378, 4
  %t380 = call i64 @rt_root_slot(ptr @"emit.internal:%radix-digits", i64 %t379)
  store i64 %t380, ptr @"emit.internal:%radix-digits"
  ret i64 17
}

define i64 @"emit.internal:__init_23"() {
entry:
  %t439 = ptrtoint ptr @"clo.emit.internal:code:%string->int" to i64
  %t440 = or i64 %t439, 4
  %t441 = call i64 @rt_root_slot(ptr @"emit.internal:%string->int", i64 %t440)
  store i64 %t441, ptr @"emit.internal:%string->int"
  ret i64 17
}

define i64 @"emit.internal:__init_24"() {
entry:
  %t442 = call i64 @rt_root_slot(ptr @"emit.internal:*winds*", i64 2)
  store i64 %t442, ptr @"emit.internal:*winds*"
  ret i64 17
}

define i64 @"emit.internal:__init_25"() {
entry:
  %t463 = ptrtoint ptr @"clo.emit.internal:code:%unwind-to" to i64
  %t464 = or i64 %t463, 4
  %t465 = call i64 @rt_root_slot(ptr @"emit.internal:%unwind-to", i64 %t464)
  store i64 %t465, ptr @"emit.internal:%unwind-to"
  ret i64 17
}

define i64 @"emit.internal:__init_26"() {
entry:
  %t469 = ptrtoint ptr @"clo.emit.internal:code:unwind-all!" to i64
  %t470 = or i64 %t469, 4
  %t471 = call i64 @rt_root_slot(ptr @"emit.internal:unwind-all!", i64 %t470)
  store i64 %t471, ptr @"emit.internal:unwind-all!"
  ret i64 17
}

define i64 @"emit.internal:__init_27"() {
entry:
  %t578 = ptrtoint ptr @"clo.emit.internal:code:dynamic-wind" to i64
  %t579 = or i64 %t578, 4
  %t580 = call i64 @rt_root_slot(ptr @"emit.internal:dynamic-wind", i64 %t579)
  store i64 %t580, ptr @"emit.internal:dynamic-wind"
  ret i64 17
}

define i64 @"emit.internal:__init_28"() {
entry:
  %t614 = ptrtoint ptr @"clo.emit.internal:code:list->vector" to i64
  %t615 = or i64 %t614, 4
  %t616 = call i64 @rt_root_slot(ptr @"emit.internal:list->vector", i64 %t615)
  store i64 %t616, ptr @"emit.internal:list->vector"
  ret i64 17
}

define i64 @"emit.internal:__init_29"() {
entry:
  %t650 = ptrtoint ptr @"clo.emit.internal:code:list->bytevector" to i64
  %t651 = or i64 %t650, 4
  %t652 = call i64 @rt_root_slot(ptr @"emit.internal:list->bytevector", i64 %t651)
  store i64 %t652, ptr @"emit.internal:list->bytevector"
  ret i64 17
}

define i64 @"emit.internal:__init_30"() {
entry:
  %t679 = ptrtoint ptr @"clo.emit.internal:code:values" to i64
  %t680 = or i64 %t679, 4
  %t681 = call i64 @rt_root_slot(ptr @"emit.internal:values", i64 %t680)
  store i64 %t681, ptr @"emit.internal:values"
  ret i64 17
}

define i64 @"emit.internal:__init_31"() {
entry:
  %t723 = ptrtoint ptr @"clo.emit.internal:code:call-with-values" to i64
  %t724 = or i64 %t723, 4
  %t725 = call i64 @rt_root_slot(ptr @"emit.internal:call-with-values", i64 %t724)
  store i64 %t725, ptr @"emit.internal:call-with-values"
  ret i64 17
}

define i64 @"emit.internal:__init_32"() {
entry:
  %t775 = ptrtoint ptr @"clo.emit.internal:code:rd-ws?" to i64
  %t776 = or i64 %t775, 4
  %t777 = call i64 @rt_root_slot(ptr @"emit.internal:rd-ws?", i64 %t776)
  store i64 %t777, ptr @"emit.internal:rd-ws?"
  ret i64 17
}

define i64 @"emit.internal:__init_33"() {
entry:
  %t795 = ptrtoint ptr @"clo.emit.internal:code:rd-digit?" to i64
  %t796 = or i64 %t795, 4
  %t797 = call i64 @rt_root_slot(ptr @"emit.internal:rd-digit?", i64 %t796)
  store i64 %t797, ptr @"emit.internal:rd-digit?"
  ret i64 17
}

define i64 @"emit.internal:__init_34"() {
entry:
  %t850 = ptrtoint ptr @"clo.emit.internal:code:rd-delim?" to i64
  %t851 = or i64 %t850, 4
  %t852 = call i64 @rt_root_slot(ptr @"emit.internal:rd-delim?", i64 %t851)
  store i64 %t852, ptr @"emit.internal:rd-delim?"
  ret i64 17
}

define i64 @"emit.internal:__init_35"() {
entry:
  %t862 = ptrtoint ptr @"clo.emit.internal:code:rd-fail-code" to i64
  %t863 = or i64 %t862, 4
  %t864 = call i64 @rt_root_slot(ptr @"emit.internal:rd-fail-code", i64 %t863)
  store i64 %t864, ptr @"emit.internal:rd-fail-code"
  ret i64 17
}

define i64 @"emit.internal:__init_36"() {
entry:
  %t873 = ptrtoint ptr @"clo.emit.internal:code:rd-fail?" to i64
  %t874 = or i64 %t873, 4
  %t875 = call i64 @rt_root_slot(ptr @"emit.internal:rd-fail?", i64 %t874)
  store i64 %t875, ptr @"emit.internal:rd-fail?"
  ret i64 17
}

define i64 @"emit.internal:__init_37"() {
entry:
  %t893 = ptrtoint ptr @"clo.emit.internal:code:rd-fail-pos" to i64
  %t894 = or i64 %t893, 4
  %t895 = call i64 @rt_root_slot(ptr @"emit.internal:rd-fail-pos", i64 %t894)
  store i64 %t895, ptr @"emit.internal:rd-fail-pos"
  ret i64 17
}

define i64 @"emit.internal:__init_38"() {
entry:
  %t900 = ptrtoint ptr @"clo.emit.internal:code:rd-fail" to i64
  %t901 = or i64 %t900, 4
  %t902 = call i64 @rt_root_slot(ptr @"emit.internal:rd-fail", i64 %t901)
  store i64 %t902, ptr @"emit.internal:rd-fail"
  ret i64 17
}

define i64 @"emit.internal:__init_39"() {
entry:
  %t903 = call i64 @rt_root_slot(ptr @"emit.internal:rd-more", i64 1)
  store i64 %t903, ptr @"emit.internal:rd-more"
  ret i64 17
}

define i64 @"emit.internal:__init_40"() {
entry:
  %t906 = ptrtoint ptr @"clo.emit.internal:code:rd-set-more!" to i64
  %t907 = or i64 %t906, 4
  %t908 = call i64 @rt_root_slot(ptr @"emit.internal:rd-set-more!", i64 %t907)
  store i64 %t908, ptr @"emit.internal:rd-set-more!"
  ret i64 17
}

define i64 @"emit.internal:__init_41"() {
entry:
  %t918 = ptrtoint ptr @"clo.emit.internal:code:rd-refill" to i64
  %t919 = or i64 %t918, 4
  %t920 = call i64 @rt_root_slot(ptr @"emit.internal:rd-refill", i64 %t919)
  store i64 %t920, ptr @"emit.internal:rd-refill"
  ret i64 17
}

define i64 @"emit.internal:__init_42"() {
entry:
  %t936 = ptrtoint ptr @"clo.emit.internal:code:rd-view-past" to i64
  %t937 = or i64 %t936, 4
  %t938 = call i64 @rt_root_slot(ptr @"emit.internal:rd-view-past", i64 %t937)
  store i64 %t938, ptr @"emit.internal:rd-view-past"
  ret i64 17
}

define i64 @"emit.internal:__init_43"() {
entry:
  %t961 = ptrtoint ptr @"clo.emit.internal:code:rd-latest" to i64
  %t962 = or i64 %t961, 4
  %t963 = call i64 @rt_root_slot(ptr @"emit.internal:rd-latest", i64 %t962)
  store i64 %t963, ptr @"emit.internal:rd-latest"
  ret i64 17
}

define i64 @"emit.internal:__init_44"() {
entry:
  %t989 = ptrtoint ptr @"clo.emit.internal:code:rd-state" to i64
  %t990 = or i64 %t989, 4
  %t991 = call i64 @rt_root_slot(ptr @"emit.internal:rd-state", i64 %t990)
  store i64 %t991, ptr @"emit.internal:rd-state"
  ret i64 17
}

define i64 @"emit.internal:__init_45"() {
entry:
  %t1009 = ptrtoint ptr @"clo.emit.internal:code:rd-state-from-cell" to i64
  %t1010 = or i64 %t1009, 4
  %t1011 = call i64 @rt_root_slot(ptr @"emit.internal:rd-state-from-cell", i64 %t1010)
  store i64 %t1011, ptr @"emit.internal:rd-state-from-cell"
  ret i64 17
}

define i64 @"emit.internal:__init_46"() {
entry:
  %t1016 = ptrtoint ptr @"clo.emit.internal:code:rd-state-child" to i64
  %t1017 = or i64 %t1016, 4
  %t1018 = call i64 @rt_root_slot(ptr @"emit.internal:rd-state-child", i64 %t1017)
  store i64 %t1018, ptr @"emit.internal:rd-state-child"
  ret i64 17
}

define i64 @"emit.internal:__init_47"() {
entry:
  %t1022 = ptrtoint ptr @"clo.emit.internal:code:rd-fold?" to i64
  %t1023 = or i64 %t1022, 4
  %t1024 = call i64 @rt_root_slot(ptr @"emit.internal:rd-fold?", i64 %t1023)
  store i64 %t1024, ptr @"emit.internal:rd-fold?"
  ret i64 17
}

define i64 @"emit.internal:__init_48"() {
entry:
  %t1028 = ptrtoint ptr @"clo.emit.internal:code:rd-set-fold!" to i64
  %t1029 = or i64 %t1028, 4
  %t1030 = call i64 @rt_root_slot(ptr @"emit.internal:rd-set-fold!", i64 %t1029)
  store i64 %t1030, ptr @"emit.internal:rd-set-fold!"
  ret i64 17
}

define i64 @"emit.internal:__init_49"() {
entry:
  %t1116 = ptrtoint ptr @"clo.emit.internal:code:rd-match-at?" to i64
  %t1117 = or i64 %t1116, 4
  %t1118 = call i64 @rt_root_slot(ptr @"emit.internal:rd-match-at?", i64 %t1117)
  store i64 %t1118, ptr @"emit.internal:rd-match-at?"
  ret i64 17
}

define i64 @"emit.internal:__init_50"() {
entry:
  %t1141 = ptrtoint ptr @"clo.emit.internal:code:rd-directive-end" to i64
  %t1142 = or i64 %t1141, 4
  %t1143 = call i64 @rt_root_slot(ptr @"emit.internal:rd-directive-end", i64 %t1142)
  store i64 %t1143, ptr @"emit.internal:rd-directive-end"
  ret i64 17
}

define i64 @"emit.internal:__init_51"() {
entry:
  %t1187 = ptrtoint ptr @"clo.emit.internal:code:rd-skip-line" to i64
  %t1188 = or i64 %t1187, 4
  %t1189 = call i64 @rt_root_slot(ptr @"emit.internal:rd-skip-line", i64 %t1188)
  store i64 %t1189, ptr @"emit.internal:rd-skip-line"
  ret i64 17
}

define i64 @"emit.internal:__init_52"() {
entry:
  %t1229 = ptrtoint ptr @"clo.emit.internal:code:rd-block-open?" to i64
  %t1230 = or i64 %t1229, 4
  %t1231 = call i64 @rt_root_slot(ptr @"emit.internal:rd-block-open?", i64 %t1230)
  store i64 %t1231, ptr @"emit.internal:rd-block-open?"
  ret i64 17
}

define i64 @"emit.internal:__init_53"() {
entry:
  %t1365 = ptrtoint ptr @"clo.emit.internal:code:rd-skip-block" to i64
  %t1366 = or i64 %t1365, 4
  %t1367 = call i64 @rt_root_slot(ptr @"emit.internal:rd-skip-block", i64 %t1366)
  store i64 %t1367, ptr @"emit.internal:rd-skip-block"
  ret i64 17
}

define i64 @"emit.internal:__init_54"() {
entry:
  %t1480 = ptrtoint ptr @"clo.emit.internal:code:rd-skip-ws" to i64
  %t1481 = or i64 %t1480, 4
  %t1482 = call i64 @rt_root_slot(ptr @"emit.internal:rd-skip-ws", i64 %t1481)
  store i64 %t1482, ptr @"emit.internal:rd-skip-ws"
  ret i64 17
}

define i64 @"emit.internal:__init_55"() {
entry:
  %t1512 = ptrtoint ptr @"clo.emit.internal:code:rd-token-end" to i64
  %t1513 = or i64 %t1512, 4
  %t1514 = call i64 @rt_root_slot(ptr @"emit.internal:rd-token-end", i64 %t1513)
  store i64 %t1514, ptr @"emit.internal:rd-token-end"
  ret i64 17
}

define i64 @"emit.internal:__init_56"() {
entry:
  %t1538 = ptrtoint ptr @"clo.emit.internal:code:rd-all-digits?" to i64
  %t1539 = or i64 %t1538, 4
  %t1540 = call i64 @rt_root_slot(ptr @"emit.internal:rd-all-digits?", i64 %t1539)
  store i64 %t1540, ptr @"emit.internal:rd-all-digits?"
  ret i64 17
}

define i64 @"emit.internal:__init_57"() {
entry:
  %t1586 = ptrtoint ptr @"clo.emit.internal:code:rd-numeric?" to i64
  %t1587 = or i64 %t1586, 4
  %t1588 = call i64 @rt_root_slot(ptr @"emit.internal:rd-numeric?", i64 %t1587)
  store i64 %t1588, ptr @"emit.internal:rd-numeric?"
  ret i64 17
}

define i64 @"emit.internal:__init_58"() {
entry:
  %t1635 = ptrtoint ptr @"clo.emit.internal:code:rd-digits" to i64
  %t1636 = or i64 %t1635, 4
  %t1637 = call i64 @rt_root_slot(ptr @"emit.internal:rd-digits", i64 %t1636)
  store i64 %t1637, ptr @"emit.internal:rd-digits"
  ret i64 17
}

define i64 @"emit.internal:__init_59"() {
entry:
  %t1684 = ptrtoint ptr @"clo.emit.internal:code:rd-digits-neg" to i64
  %t1685 = or i64 %t1684, 4
  %t1686 = call i64 @rt_root_slot(ptr @"emit.internal:rd-digits-neg", i64 %t1685)
  store i64 %t1686, ptr @"emit.internal:rd-digits-neg"
  ret i64 17
}

define i64 @"emit.internal:__init_60"() {
entry:
  %t1713 = ptrtoint ptr @"clo.emit.internal:code:rd-parse-int" to i64
  %t1714 = or i64 %t1713, 4
  %t1715 = call i64 @rt_root_slot(ptr @"emit.internal:rd-parse-int", i64 %t1714)
  store i64 %t1715, ptr @"emit.internal:rd-parse-int"
  ret i64 17
}

define i64 @"emit.internal:__init_61"() {
entry:
  %t1725 = ptrtoint ptr @"clo.emit.internal:code:rd-dotchar?" to i64
  %t1726 = or i64 %t1725, 4
  %t1727 = call i64 @rt_root_slot(ptr @"emit.internal:rd-dotchar?", i64 %t1726)
  store i64 %t1727, ptr @"emit.internal:rd-dotchar?"
  ret i64 17
}

define i64 @"emit.internal:__init_62"() {
entry:
  %t1745 = ptrtoint ptr @"clo.emit.internal:code:rd-exp-char?" to i64
  %t1746 = or i64 %t1745, 4
  %t1747 = call i64 @rt_root_slot(ptr @"emit.internal:rd-exp-char?", i64 %t1746)
  store i64 %t1747, ptr @"emit.internal:rd-exp-char?"
  ret i64 17
}

define i64 @"emit.internal:__init_63"() {
entry:
  %t1765 = ptrtoint ptr @"clo.emit.internal:code:rd-sign-char?" to i64
  %t1766 = or i64 %t1765, 4
  %t1767 = call i64 @rt_root_slot(ptr @"emit.internal:rd-sign-char?", i64 %t1766)
  store i64 %t1767, ptr @"emit.internal:rd-sign-char?"
  ret i64 17
}

define i64 @"emit.internal:__init_64"() {
entry:
  %t1792 = ptrtoint ptr @"clo.emit.internal:code:rd-scan-digits" to i64
  %t1793 = or i64 %t1792, 4
  %t1794 = call i64 @rt_root_slot(ptr @"emit.internal:rd-scan-digits", i64 %t1793)
  store i64 %t1794, ptr @"emit.internal:rd-scan-digits"
  ret i64 17
}

define i64 @"emit.internal:__init_65"() {
entry:
  %t1955 = ptrtoint ptr @"clo.emit.internal:code:rd-flonum?" to i64
  %t1956 = or i64 %t1955, 4
  %t1957 = call i64 @rt_root_slot(ptr @"emit.internal:rd-flonum?", i64 %t1956)
  store i64 %t1957, ptr @"emit.internal:rd-flonum?"
  ret i64 17
}

define i64 @"emit.internal:__init_66"() {
entry:
  %t2021 = ptrtoint ptr @"clo.emit.internal:code:rd-ci=?" to i64
  %t2022 = or i64 %t2021, 4
  %t2023 = call i64 @rt_root_slot(ptr @"emit.internal:rd-ci=?", i64 %t2022)
  store i64 %t2023, ptr @"emit.internal:rd-ci=?"
  ret i64 17
}

define i64 @"emit.internal:__init_67"() {
entry:
  %t2049 = ptrtoint ptr @"clo.emit.internal:code:rd-nonfinite" to i64
  %t2050 = or i64 %t2049, 4
  %t2051 = call i64 @rt_root_slot(ptr @"emit.internal:rd-nonfinite", i64 %t2050)
  store i64 %t2051, ptr @"emit.internal:rd-nonfinite"
  ret i64 17
}

define i64 @"emit.internal:__init_68"() {
entry:
  %t2122 = ptrtoint ptr @"clo.emit.internal:code:rd-radix-letter" to i64
  %t2123 = or i64 %t2122, 4
  %t2124 = call i64 @rt_root_slot(ptr @"emit.internal:rd-radix-letter", i64 %t2123)
  store i64 %t2124, ptr @"emit.internal:rd-radix-letter"
  ret i64 17
}

define i64 @"emit.internal:__init_69"() {
entry:
  %t2161 = ptrtoint ptr @"clo.emit.internal:code:rd-exactness-letter" to i64
  %t2162 = or i64 %t2161, 4
  %t2163 = call i64 @rt_root_slot(ptr @"emit.internal:rd-exactness-letter", i64 %t2162)
  store i64 %t2163, ptr @"emit.internal:rd-exactness-letter"
  ret i64 17
}

define i64 @"emit.internal:__init_70"() {
entry:
  %t2248 = ptrtoint ptr @"clo.emit.internal:code:rd-scan-prefixes" to i64
  %t2249 = or i64 %t2248, 4
  %t2250 = call i64 @rt_root_slot(ptr @"emit.internal:rd-scan-prefixes", i64 %t2249)
  store i64 %t2250, ptr @"emit.internal:rd-scan-prefixes"
  ret i64 17
}

define i64 @"emit.internal:__init_71"() {
entry:
  %t2275 = ptrtoint ptr @"clo.emit.internal:code:rd-radix-scan" to i64
  %t2276 = or i64 %t2275, 4
  %t2277 = call i64 @rt_root_slot(ptr @"emit.internal:rd-radix-scan", i64 %t2276)
  store i64 %t2277, ptr @"emit.internal:rd-radix-scan"
  ret i64 17
}

define i64 @"emit.internal:__init_72"() {
entry:
  %t2362 = ptrtoint ptr @"clo.emit.internal:code:rd-rational-body?" to i64
  %t2363 = or i64 %t2362, 4
  %t2364 = call i64 @rt_root_slot(ptr @"emit.internal:rd-rational-body?", i64 %t2363)
  store i64 %t2364, ptr @"emit.internal:rd-rational-body?"
  ret i64 17
}

define i64 @"emit.internal:__init_73"() {
entry:
  %t2393 = ptrtoint ptr @"clo.emit.internal:code:rd-exactness-apply" to i64
  %t2394 = or i64 %t2393, 4
  %t2395 = call i64 @rt_root_slot(ptr @"emit.internal:rd-exactness-apply", i64 %t2394)
  store i64 %t2395, ptr @"emit.internal:rd-exactness-apply"
  ret i64 17
}

define i64 @"emit.internal:__init_74"() {
entry:
  %t2451 = ptrtoint ptr @"clo.emit.internal:code:rd-body-number" to i64
  %t2452 = or i64 %t2451, 4
  %t2453 = call i64 @rt_root_slot(ptr @"emit.internal:rd-body-number", i64 %t2452)
  store i64 %t2453, ptr @"emit.internal:rd-body-number"
  ret i64 17
}

define i64 @"emit.internal:__init_75"() {
entry:
  %t2553 = ptrtoint ptr @"clo.emit.internal:code:rd-number" to i64
  %t2554 = or i64 %t2553, 4
  %t2555 = call i64 @rt_root_slot(ptr @"emit.internal:rd-number", i64 %t2554)
  store i64 %t2555, ptr @"emit.internal:rd-number"
  ret i64 17
}

define i64 @"emit.internal:__init_76"() {
entry:
  %t2584 = ptrtoint ptr @"clo.emit.internal:code:rd-number-start?" to i64
  %t2585 = or i64 %t2584, 4
  %t2586 = call i64 @rt_root_slot(ptr @"emit.internal:rd-number-start?", i64 %t2585)
  store i64 %t2586, ptr @"emit.internal:rd-number-start?"
  ret i64 17
}

define i64 @"emit.internal:__init_77"() {
entry:
  %t2599 = ptrtoint ptr @"clo.emit.internal:code:rd-number-reason?" to i64
  %t2600 = or i64 %t2599, 4
  %t2601 = call i64 @rt_root_slot(ptr @"emit.internal:rd-number-reason?", i64 %t2600)
  store i64 %t2601, ptr @"emit.internal:rd-number-reason?"
  ret i64 17
}

define i64 @"emit.internal:__init_78"() {
entry:
  %t2630 = ptrtoint ptr @"clo.emit.internal:code:rd-fold-char" to i64
  %t2631 = or i64 %t2630, 4
  %t2632 = call i64 @rt_root_slot(ptr @"emit.internal:rd-fold-char", i64 %t2631)
  store i64 %t2632, ptr @"emit.internal:rd-fold-char"
  ret i64 17
}

define i64 @"emit.internal:__init_79"() {
entry:
  %t2675 = ptrtoint ptr @"clo.emit.internal:code:rd-fold-token" to i64
  %t2676 = or i64 %t2675, 4
  %t2677 = call i64 @rt_root_slot(ptr @"emit.internal:rd-fold-token", i64 %t2676)
  store i64 %t2677, ptr @"emit.internal:rd-fold-token"
  ret i64 17
}

define i64 @"emit.internal:__init_80"() {
entry:
  %t2720 = ptrtoint ptr @"clo.emit.internal:code:rd-atom" to i64
  %t2721 = or i64 %t2720, 4
  %t2722 = call i64 @rt_root_slot(ptr @"emit.internal:rd-atom", i64 %t2721)
  store i64 %t2722, ptr @"emit.internal:rd-atom"
  ret i64 17
}

define i64 @"emit.internal:__init_81"() {
entry:
  %t2765 = ptrtoint ptr @"clo.emit.internal:code:rd-token-at" to i64
  %t2766 = or i64 %t2765, 4
  %t2767 = call i64 @rt_root_slot(ptr @"emit.internal:rd-token-at", i64 %t2766)
  store i64 %t2767, ptr @"emit.internal:rd-token-at"
  ret i64 17
}

define i64 @"emit.internal:__init_82"() {
entry:
  %t2845 = ptrtoint ptr @"clo.emit.internal:code:rd-hex-digit" to i64
  %t2846 = or i64 %t2845, 4
  %t2847 = call i64 @rt_root_slot(ptr @"emit.internal:rd-hex-digit", i64 %t2846)
  store i64 %t2847, ptr @"emit.internal:rd-hex-digit"
  ret i64 17
}

define i64 @"emit.internal:__init_83"() {
entry:
  %t2901 = ptrtoint ptr @"clo.emit.internal:code:rd-hex-digit?" to i64
  %t2902 = or i64 %t2901, 4
  %t2903 = call i64 @rt_root_slot(ptr @"emit.internal:rd-hex-digit?", i64 %t2902)
  store i64 %t2903, ptr @"emit.internal:rd-hex-digit?"
  ret i64 17
}

define i64 @"emit.internal:__init_84"() {
entry:
  %t2969 = ptrtoint ptr @"clo.emit.internal:code:rd-hex" to i64
  %t2970 = or i64 %t2969, 4
  %t2971 = call i64 @rt_root_slot(ptr @"emit.internal:rd-hex", i64 %t2970)
  store i64 %t2971, ptr @"emit.internal:rd-hex"
  ret i64 17
}

define i64 @"emit.internal:__init_85"() {
entry:
  %t3019 = ptrtoint ptr @"clo.emit.internal:code:rd-str-esc" to i64
  %t3020 = or i64 %t3019, 4
  %t3021 = call i64 @rt_root_slot(ptr @"emit.internal:rd-str-esc", i64 %t3020)
  store i64 %t3021, ptr @"emit.internal:rd-str-esc"
  ret i64 17
}

define i64 @"emit.internal:__init_86"() {
entry:
  %t3066 = ptrtoint ptr @"clo.emit.internal:code:rd-intraline" to i64
  %t3067 = or i64 %t3066, 4
  %t3068 = call i64 @rt_root_slot(ptr @"emit.internal:rd-intraline", i64 %t3067)
  store i64 %t3068, ptr @"emit.internal:rd-intraline"
  ret i64 17
}

define i64 @"emit.internal:__init_87"() {
entry:
  %t3155 = ptrtoint ptr @"clo.emit.internal:code:rd-line-continuation" to i64
  %t3156 = or i64 %t3155, 4
  %t3157 = call i64 @rt_root_slot(ptr @"emit.internal:rd-line-continuation", i64 %t3156)
  store i64 %t3157, ptr @"emit.internal:rd-line-continuation"
  ret i64 17
}

define i64 @"emit.internal:__init_88"() {
entry:
  %t3309 = ptrtoint ptr @"clo.emit.internal:code:rd-string" to i64
  %t3310 = or i64 %t3309, 4
  %t3311 = call i64 @rt_root_slot(ptr @"emit.internal:rd-string", i64 %t3310)
  store i64 %t3311, ptr @"emit.internal:rd-string"
  ret i64 17
}

define i64 @"emit.internal:__init_89"() {
entry:
  %t3340 = ptrtoint ptr @"clo.emit.internal:code:rd-label-find" to i64
  %t3341 = or i64 %t3340, 4
  %t3342 = call i64 @rt_root_slot(ptr @"emit.internal:rd-label-find", i64 %t3341)
  store i64 %t3342, ptr @"emit.internal:rd-label-find"
  ret i64 17
}

define i64 @"emit.internal:__init_90"() {
entry:
  %t3360 = ptrtoint ptr @"clo.emit.internal:code:rd-label-add!" to i64
  %t3361 = or i64 %t3360, 4
  %t3362 = call i64 @rt_root_slot(ptr @"emit.internal:rd-label-add!", i64 %t3361)
  store i64 %t3362, ptr @"emit.internal:rd-label-add!"
  ret i64 17
}

define i64 @"emit.internal:__init_91"() {
entry:
  %t3373 = ptrtoint ptr @"clo.emit.internal:code:rd-placeholder" to i64
  %t3374 = or i64 %t3373, 4
  %t3375 = call i64 @rt_root_slot(ptr @"emit.internal:rd-placeholder", i64 %t3374)
  store i64 %t3375, ptr @"emit.internal:rd-placeholder"
  ret i64 17
}

define i64 @"emit.internal:__init_92"() {
entry:
  %t3391 = ptrtoint ptr @"clo.emit.internal:code:rd-placeholder?" to i64
  %t3392 = or i64 %t3391, 4
  %t3393 = call i64 @rt_root_slot(ptr @"emit.internal:rd-placeholder?", i64 %t3392)
  store i64 %t3393, ptr @"emit.internal:rd-placeholder?"
  ret i64 17
}

define i64 @"emit.internal:__init_93"() {
entry:
  %t3396 = ptrtoint ptr @"clo.emit.internal:code:rd-placeholder-entry" to i64
  %t3397 = or i64 %t3396, 4
  %t3398 = call i64 @rt_root_slot(ptr @"emit.internal:rd-placeholder-entry", i64 %t3397)
  store i64 %t3398, ptr @"emit.internal:rd-placeholder-entry"
  ret i64 17
}

define i64 @"emit.internal:__init_94"() {
entry:
  %t3408 = ptrtoint ptr @"clo.emit.internal:code:rd-seen?" to i64
  %t3409 = or i64 %t3408, 4
  %t3410 = call i64 @rt_root_slot(ptr @"emit.internal:rd-seen?", i64 %t3409)
  store i64 %t3410, ptr @"emit.internal:rd-seen?"
  ret i64 17
}

define i64 @"emit.internal:__init_95"() {
entry:
  %t3440 = ptrtoint ptr @"clo.emit.internal:code:rd-label-scan" to i64
  %t3441 = or i64 %t3440, 4
  %t3442 = call i64 @rt_root_slot(ptr @"emit.internal:rd-label-scan", i64 %t3441)
  store i64 %t3442, ptr @"emit.internal:rd-label-scan"
  ret i64 17
}

define i64 @"emit.internal:__init_96"() {
entry:
  %t3529 = ptrtoint ptr @"clo.emit.internal:code:rd-resolve" to i64
  %t3530 = or i64 %t3529, 4
  %t3531 = call i64 @rt_root_slot(ptr @"emit.internal:rd-resolve", i64 %t3530)
  store i64 %t3531, ptr @"emit.internal:rd-resolve"
  ret i64 17
}

define i64 @"emit.internal:__init_97"() {
entry:
  %t3546 = ptrtoint ptr @"clo.emit.internal:code:rd-finish" to i64
  %t3547 = or i64 %t3546, 4
  %t3548 = call i64 @rt_root_slot(ptr @"emit.internal:rd-finish", i64 %t3547)
  store i64 %t3548, ptr @"emit.internal:rd-finish"
  ret i64 17
}

define i64 @"emit.internal:__init_98"() {
entry:
  %t3753 = ptrtoint ptr @"clo.emit.internal:code:rd-label" to i64
  %t3754 = or i64 %t3753, 4
  %t3755 = call i64 @rt_root_slot(ptr @"emit.internal:rd-label", i64 %t3754)
  store i64 %t3755, ptr @"emit.internal:rd-label"
  ret i64 17
}

define i64 @"emit.internal:__init_99"() {
entry:
  %t4082 = ptrtoint ptr @"clo.emit.internal:code:rd-hash" to i64
  %t4083 = or i64 %t4082, 4
  %t4084 = call i64 @rt_root_slot(ptr @"emit.internal:rd-hash", i64 %t4083)
  store i64 %t4084, ptr @"emit.internal:rd-hash"
  ret i64 17
}

define i64 @"emit.internal:__init_100"() {
entry:
  %t4151 = ptrtoint ptr @"clo.emit.internal:code:rd-char-name" to i64
  %t4152 = or i64 %t4151, 4
  %t4153 = call i64 @rt_root_slot(ptr @"emit.internal:rd-char-name", i64 %t4152)
  store i64 %t4153, ptr @"emit.internal:rd-char-name"
  ret i64 17
}

define i64 @"emit.internal:__init_101"() {
entry:
  %t4304 = ptrtoint ptr @"clo.emit.internal:code:rd-char-hex" to i64
  %t4305 = or i64 %t4304, 4
  %t4306 = call i64 @rt_root_slot(ptr @"emit.internal:rd-char-hex", i64 %t4305)
  store i64 %t4306, ptr @"emit.internal:rd-char-hex"
  ret i64 17
}

define i64 @"emit.internal:__init_102"() {
entry:
  %t4396 = ptrtoint ptr @"clo.emit.internal:code:rd-char" to i64
  %t4397 = or i64 %t4396, 4
  %t4398 = call i64 @rt_root_slot(ptr @"emit.internal:rd-char", i64 %t4397)
  store i64 %t4398, ptr @"emit.internal:rd-char"
  ret i64 17
}

define i64 @"emit.internal:__init_103"() {
entry:
  %t4539 = ptrtoint ptr @"clo.emit.internal:code:rd-bar" to i64
  %t4540 = or i64 %t4539, 4
  %t4541 = call i64 @rt_root_slot(ptr @"emit.internal:rd-bar", i64 %t4540)
  store i64 %t4541, ptr @"emit.internal:rd-bar"
  ret i64 17
}

define i64 @"emit.internal:__init_104"() {
entry:
  %t4564 = ptrtoint ptr @"clo.emit.internal:code:rd-quote" to i64
  %t4565 = or i64 %t4564, 4
  %t4566 = call i64 @rt_root_slot(ptr @"emit.internal:rd-quote", i64 %t4565)
  store i64 %t4566, ptr @"emit.internal:rd-quote"
  ret i64 17
}

define i64 @"emit.internal:__init_105"() {
entry:
  %t4589 = ptrtoint ptr @"clo.emit.internal:code:rd-quasi" to i64
  %t4590 = or i64 %t4589, 4
  %t4591 = call i64 @rt_root_slot(ptr @"emit.internal:rd-quasi", i64 %t4590)
  store i64 %t4591, ptr @"emit.internal:rd-quasi"
  ret i64 17
}

define i64 @"emit.internal:__init_106"() {
entry:
  %t4657 = ptrtoint ptr @"clo.emit.internal:code:rd-unquote" to i64
  %t4658 = or i64 %t4657, 4
  %t4659 = call i64 @rt_root_slot(ptr @"emit.internal:rd-unquote", i64 %t4658)
  store i64 %t4659, ptr @"emit.internal:rd-unquote"
  ret i64 17
}

define i64 @"emit.internal:__init_107"() {
entry:
  %t4696 = ptrtoint ptr @"clo.emit.internal:code:rd-dot?" to i64
  %t4697 = or i64 %t4696, 4
  %t4698 = call i64 @rt_root_slot(ptr @"emit.internal:rd-dot?", i64 %t4697)
  store i64 %t4698, ptr @"emit.internal:rd-dot?"
  ret i64 17
}

define i64 @"emit.internal:__init_108"() {
entry:
  %t4707 = ptrtoint ptr @"clo.emit.internal:code:rd-append-reverse" to i64
  %t4708 = or i64 %t4707, 4
  %t4709 = call i64 @rt_root_slot(ptr @"emit.internal:rd-append-reverse", i64 %t4708)
  store i64 %t4709, ptr @"emit.internal:rd-append-reverse"
  ret i64 17
}

define i64 @"emit.internal:__init_109"() {
entry:
  %t4749 = ptrtoint ptr @"clo.emit.internal:code:rd-datum-comment?" to i64
  %t4750 = or i64 %t4749, 4
  %t4751 = call i64 @rt_root_slot(ptr @"emit.internal:rd-datum-comment?", i64 %t4750)
  store i64 %t4751, ptr @"emit.internal:rd-datum-comment?"
  ret i64 17
}

define i64 @"emit.internal:__init_110"() {
entry:
  %t4883 = ptrtoint ptr @"clo.emit.internal:code:rd-list" to i64
  %t4884 = or i64 %t4883, 4
  %t4885 = call i64 @rt_root_slot(ptr @"emit.internal:rd-list", i64 %t4884)
  store i64 %t4885, ptr @"emit.internal:rd-list"
  ret i64 17
}

define i64 @"emit.internal:__init_111"() {
entry:
  %t4986 = ptrtoint ptr @"clo.emit.internal:code:rd-list-close" to i64
  %t4987 = or i64 %t4986, 4
  %t4988 = call i64 @rt_root_slot(ptr @"emit.internal:rd-list-close", i64 %t4987)
  store i64 %t4988, ptr @"emit.internal:rd-list-close"
  ret i64 17
}

define i64 @"emit.internal:__init_112"() {
entry:
  %t5221 = ptrtoint ptr @"clo.emit.internal:code:rd-datum" to i64
  %t5222 = or i64 %t5221, 4
  %t5223 = call i64 @rt_root_slot(ptr @"emit.internal:rd-datum", i64 %t5222)
  store i64 %t5223, ptr @"emit.internal:rd-datum"
  ret i64 17
}

define i64 @"emit.internal:__init_113"() {
entry:
  %t5224 = call i64 @rt_root_slot(ptr @"emit.internal:%port-rtd-cell", i64 1)
  store i64 %t5224, ptr @"emit.internal:%port-rtd-cell"
  ret i64 17
}

define i64 @"emit.internal:__init_114"() {
entry:
  %t5234 = ptrtoint ptr @"clo.emit.internal:code:%port-rtd" to i64
  %t5235 = or i64 %t5234, 4
  %t5236 = call i64 @rt_root_slot(ptr @"emit.internal:%port-rtd", i64 %t5235)
  store i64 %t5236, ptr @"emit.internal:%port-rtd"
  ret i64 17
}

define i64 @"emit.internal:__init_115"() {
entry:
  %t5255 = ptrtoint ptr @"clo.emit.internal:code:%make-port" to i64
  %t5256 = or i64 %t5255, 4
  %t5257 = call i64 @rt_root_slot(ptr @"emit.internal:%make-port", i64 %t5256)
  store i64 %t5257, ptr @"emit.internal:%make-port"
  ret i64 17
}

define i64 @"emit.internal:__init_116"() {
entry:
  %t5268 = ptrtoint ptr @"clo.emit.internal:code:%make-binary-port" to i64
  %t5269 = or i64 %t5268, 4
  %t5270 = call i64 @rt_root_slot(ptr @"emit.internal:%make-binary-port", i64 %t5269)
  store i64 %t5270, ptr @"emit.internal:%make-binary-port"
  ret i64 17
}

define i64 @"emit.internal:__init_117"() {
entry:
  %t5273 = ptrtoint ptr @"clo.emit.internal:code:%port-buf" to i64
  %t5274 = or i64 %t5273, 4
  %t5275 = call i64 @rt_root_slot(ptr @"emit.internal:%port-buf", i64 %t5274)
  store i64 %t5275, ptr @"emit.internal:%port-buf"
  ret i64 17
}

define i64 @"emit.internal:__init_118"() {
entry:
  %t5281 = ptrtoint ptr @"clo.emit.internal:code:%port-more" to i64
  %t5282 = or i64 %t5281, 4
  %t5283 = call i64 @rt_root_slot(ptr @"emit.internal:%port-more", i64 %t5282)
  store i64 %t5283, ptr @"emit.internal:%port-more"
  ret i64 17
}

define i64 @"emit.internal:__init_119"() {
entry:
  %t5346 = ptrtoint ptr @"clo.emit.internal:code:%file-source" to i64
  %t5347 = or i64 %t5346, 4
  %t5348 = call i64 @rt_root_slot(ptr @"emit.internal:%file-source", i64 %t5347)
  store i64 %t5348, ptr @"emit.internal:%file-source"
  ret i64 17
}

define i64 @"emit.internal:__init_120"() {
entry:
  %t5412 = ptrtoint ptr @"clo.emit.internal:code:%port-compact!" to i64
  %t5413 = or i64 %t5412, 4
  %t5414 = call i64 @rt_root_slot(ptr @"emit.internal:%port-compact!", i64 %t5413)
  store i64 %t5414, ptr @"emit.internal:%port-compact!"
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

