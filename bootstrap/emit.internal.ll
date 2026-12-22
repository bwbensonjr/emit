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
  %t486 = call i64 @rt_root_slot(ptr @"emit.internal:*winds*", i64 %t485)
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
  %t564 = call i64 @rt_root_slot(ptr @"emit.internal:*winds*", i64 %t563)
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
  %t611 = call i64 @rt_root_slot(ptr @"emit.internal:*winds*", i64 %t610)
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

define fastcc i64 @"emit.internal:code:rd-set-more!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t964 = icmp eq i64 %argc, 1
  br i1 %t964, label %argok312, label %arityerr311
arityerr311:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.85)
  unreachable
argok312:
  %t965 = call i64 @rt_root_slot(ptr @"emit.internal:rd-more", i64 %a0)
  store i64 %t965, ptr @"emit.internal:rd-more"
  ret i64 17
}

define fastcc i64 @"emit.internal:code:rd-refill"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t969 = icmp eq i64 %argc, 1
  br i1 %t969, label %argok314, label %arityerr313
arityerr313:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.87)
  unreachable
argok314:
  %t970 = load i64, ptr @"emit.internal:rd-more"
  %t971 = icmp ne i64 %t970, 1
  br i1 %t971, label %then315, label %else316
then315:
  %t972 = load i64, ptr @"emit.internal:rd-more"
  call void @rt_check_callable(i64 %t972)
  %t973 = and i64 %t972, -8
  %t974 = inttoptr i64 %t973 to ptr
  %t975 = load i64, ptr %t974
  %t976 = inttoptr i64 %t975 to ptr
  %t977 = musttail call fastcc i64 %t976(i64 %t972, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t977
else316:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-view-past"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t981 = icmp eq i64 %argc, 3
  br i1 %t981, label %argok318, label %arityerr317
arityerr317:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.89)
  unreachable
argok318:
  %t982 = or i64 %a2, %a1
  %t983 = and i64 %t982, 7
  %t984 = icmp eq i64 %t983, 0
  br i1 %t984, label %fixfast319, label %fixslow320
fixfast319:
  %t985 = icmp slt i64 %a2, %a1
  %t986 = select i1 %t985, i64 257, i64 1
  br label %fixmerge321
fixslow320:
  %t987 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge321
fixmerge321:
  %t988 = phi i64 [ %t986, %fixfast319 ], [ %t987, %fixslow320 ]
  %t989 = icmp ne i64 %t988, 1
  br i1 %t989, label %then322, label %else323
then322:
  ret i64 %a0
else323:
  %t990 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t990)
  %t991 = and i64 %t990, -8
  %t992 = inttoptr i64 %t991 to ptr
  %t993 = load i64, ptr %t992
  %t994 = inttoptr i64 %t993 to ptr
  %t995 = call fastcc i64%t994(i64 %t990, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t996 = icmp ne i64 %t995, 1
  br i1 %t996, label %then324, label %else325
then324:
  %t997 = call i64 @rt_string_length(i64 %t995)
  %t998 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t998)
  %t999 = and i64 %t998, -8
  %t1000 = inttoptr i64 %t999 to ptr
  %t1001 = load i64, ptr %t1000
  %t1002 = inttoptr i64 %t1001 to ptr
  %t1003 = musttail call fastcc i64 %t1002(i64 %t998, i64 3, i64 %t995, i64 %t997, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1003
else325:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-latest"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1007 = icmp eq i64 %argc, 2
  br i1 %t1007, label %argok327, label %arityerr326
arityerr326:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.91)
  unreachable
argok327:
  %t1008 = call i64 @rt_string_length(i64 %a0)
  %t1009 = or i64 %a1, %t1008
  %t1010 = and i64 %t1009, 7
  %t1011 = icmp eq i64 %t1010, 0
  br i1 %t1011, label %fixfast328, label %fixslow329
fixfast328:
  %t1012 = icmp slt i64 %a1, %t1008
  %t1013 = select i1 %t1012, i64 257, i64 1
  br label %fixmerge330
fixslow329:
  %t1014 = call i64 @rt_lt(i64 %a1, i64 %t1008)
  br label %fixmerge330
fixmerge330:
  %t1015 = phi i64 [ %t1013, %fixfast328 ], [ %t1014, %fixslow329 ]
  %t1016 = icmp ne i64 %t1015, 1
  br i1 %t1016, label %then331, label %else332
then331:
  br label %merge333
else332:
  %t1017 = or i64 %a1, %t1008
  %t1018 = and i64 %t1017, 7
  %t1019 = icmp eq i64 %t1018, 0
  br i1 %t1019, label %fixfast334, label %fixslow335
fixfast334:
  %t1020 = icmp eq i64 %a1, %t1008
  %t1021 = select i1 %t1020, i64 257, i64 1
  br label %fixmerge336
fixslow335:
  %t1022 = call i64 @rt_num_eq(i64 %a1, i64 %t1008)
  br label %fixmerge336
fixmerge336:
  %t1023 = phi i64 [ %t1021, %fixfast334 ], [ %t1022, %fixslow335 ]
  br label %merge333
merge333:
  %t1024 = phi i64 [ 257, %then331 ], [ %t1023, %fixmerge336 ]
  %t1025 = icmp ne i64 %t1024, 1
  br i1 %t1025, label %then337, label %else338
then337:
  ret i64 %a0
else338:
  %t1026 = call i64 @rt_string_length(i64 %a0)
  %t1027 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t1027)
  %t1028 = and i64 %t1027, -8
  %t1029 = inttoptr i64 %t1028 to ptr
  %t1030 = load i64, ptr %t1029
  %t1031 = inttoptr i64 %t1030 to ptr
  %t1032 = musttail call fastcc i64 %t1031(i64 %t1027, i64 1, i64 %t1026, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1032
}

define fastcc i64 @"emit.internal:code:rd-state"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1036 = icmp eq i64 %argc, 1
  br i1 %t1036, label %argok340, label %arityerr339
arityerr339:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.93)
  unreachable
argok340:
  %t1037 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t1037)
  %t1038 = and i64 %t1037, -8
  %t1039 = inttoptr i64 %t1038 to ptr
  %t1040 = load i64, ptr %t1039
  %t1041 = inttoptr i64 %t1040 to ptr
  %t1042 = call fastcc i64%t1041(i64 %t1037, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1043 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t1043)
  %t1044 = and i64 %t1043, -8
  %t1045 = inttoptr i64 %t1044 to ptr
  %t1046 = load i64, ptr %t1045
  %t1047 = inttoptr i64 %t1046 to ptr
  %t1048 = call fastcc i64%t1047(i64 %t1043, i64 1, i64 %t1042, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1049 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t1049)
  %t1050 = and i64 %t1049, -8
  %t1051 = inttoptr i64 %t1050 to ptr
  %t1052 = load i64, ptr %t1051
  %t1053 = inttoptr i64 %t1052 to ptr
  %t1054 = call fastcc i64%t1053(i64 %t1049, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1055 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t1055)
  %t1056 = and i64 %t1055, -8
  %t1057 = inttoptr i64 %t1056 to ptr
  %t1058 = load i64, ptr %t1057
  %t1059 = inttoptr i64 %t1058 to ptr
  %t1060 = call fastcc i64%t1059(i64 %t1055, i64 1, i64 %t1054, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1061 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t1061)
  %t1062 = and i64 %t1061, -8
  %t1063 = inttoptr i64 %t1062 to ptr
  %t1064 = load i64, ptr %t1063
  %t1065 = inttoptr i64 %t1064 to ptr
  %t1066 = call fastcc i64%t1065(i64 %t1061, i64 3, i64 %t1048, i64 2, i64 %t1060, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1067 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t1067)
  %t1068 = and i64 %t1067, -8
  %t1069 = inttoptr i64 %t1068 to ptr
  %t1070 = load i64, ptr %t1069
  %t1071 = inttoptr i64 %t1070 to ptr
  %t1072 = musttail call fastcc i64 %t1071(i64 %t1067, i64 1, i64 %t1066, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1072
}

define fastcc i64 @"emit.internal:code:rd-state-from-cell"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1076 = icmp eq i64 %argc, 1
  br i1 %t1076, label %argok342, label %arityerr341
arityerr341:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.95)
  unreachable
argok342:
  %t1077 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t1077)
  %t1078 = and i64 %t1077, -8
  %t1079 = inttoptr i64 %t1078 to ptr
  %t1080 = load i64, ptr %t1079
  %t1081 = inttoptr i64 %t1080 to ptr
  %t1082 = call fastcc i64%t1081(i64 %t1077, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1083 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t1083)
  %t1084 = and i64 %t1083, -8
  %t1085 = inttoptr i64 %t1084 to ptr
  %t1086 = load i64, ptr %t1085
  %t1087 = inttoptr i64 %t1086 to ptr
  %t1088 = call fastcc i64%t1087(i64 %t1083, i64 1, i64 %t1082, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1089 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t1089)
  %t1090 = and i64 %t1089, -8
  %t1091 = inttoptr i64 %t1090 to ptr
  %t1092 = load i64, ptr %t1091
  %t1093 = inttoptr i64 %t1092 to ptr
  %t1094 = call fastcc i64%t1093(i64 %t1089, i64 3, i64 %a0, i64 2, i64 %t1088, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1095 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t1095)
  %t1096 = and i64 %t1095, -8
  %t1097 = inttoptr i64 %t1096 to ptr
  %t1098 = load i64, ptr %t1097
  %t1099 = inttoptr i64 %t1098 to ptr
  %t1100 = musttail call fastcc i64 %t1099(i64 %t1095, i64 1, i64 %t1094, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1100
}

define fastcc i64 @"emit.internal:code:rd-state-child"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1104 = icmp eq i64 %argc, 1
  br i1 %t1104, label %argok344, label %arityerr343
arityerr343:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.97)
  unreachable
argok344:
  %t1105 = call i64 @rt_vector_ref(i64 %a0, i64 0)
  %t1106 = load i64, ptr @"emit.internal:rd-state-from-cell"
  call void @rt_check_callable(i64 %t1106)
  %t1107 = and i64 %t1106, -8
  %t1108 = inttoptr i64 %t1107 to ptr
  %t1109 = load i64, ptr %t1108
  %t1110 = inttoptr i64 %t1109 to ptr
  %t1111 = musttail call fastcc i64 %t1110(i64 %t1106, i64 1, i64 %t1105, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1111
}

define fastcc i64 @"emit.internal:code:rd-fold?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1115 = icmp eq i64 %argc, 1
  br i1 %t1115, label %argok346, label %arityerr345
arityerr345:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.99)
  unreachable
argok346:
  %t1116 = call i64 @rt_vector_ref(i64 %a0, i64 0)
  %t1117 = call i64 @rt_vector_ref(i64 %t1116, i64 0)
  ret i64 %t1117
}

define fastcc i64 @"emit.internal:code:rd-set-fold!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1121 = icmp eq i64 %argc, 2
  br i1 %t1121, label %argok348, label %arityerr347
arityerr347:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.101)
  unreachable
argok348:
  %t1122 = call i64 @rt_vector_ref(i64 %a0, i64 0)
  %t1123 = call i64 @rt_vector_set(i64 %t1122, i64 0, i64 %a1)
  ret i64 %t1123
}

define fastcc i64 @"emit.internal:code_686"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1127 = icmp eq i64 %argc, 3
  br i1 %t1127, label %argok350, label %arityerr349
arityerr349:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.103)
  unreachable
argok350:
  %t1128 = and i64 %self, -8
  %t1129 = inttoptr i64 %t1128 to ptr
  %t1130 = getelementptr i64, ptr %t1129, i64 1
  %t1131 = load i64, ptr %t1130
  %t1132 = or i64 %a2, %t1131
  %t1133 = and i64 %t1132, 7
  %t1134 = icmp eq i64 %t1133, 0
  br i1 %t1134, label %fixfast351, label %fixslow352
fixfast351:
  %t1135 = icmp eq i64 %a2, %t1131
  %t1136 = select i1 %t1135, i64 257, i64 1
  br label %fixmerge353
fixslow352:
  %t1137 = call i64 @rt_num_eq(i64 %a2, i64 %t1131)
  br label %fixmerge353
fixmerge353:
  %t1138 = phi i64 [ %t1136, %fixfast351 ], [ %t1137, %fixslow352 ]
  %t1139 = icmp ne i64 %t1138, 1
  br i1 %t1139, label %then354, label %else355
then354:
  ret i64 257
else355:
  %t1140 = and i64 %self, -8
  %t1141 = inttoptr i64 %t1140 to ptr
  %t1142 = getelementptr i64, ptr %t1141, i64 2
  %t1143 = load i64, ptr %t1142
  %t1144 = or i64 %t1143, %a2
  %t1145 = and i64 %t1144, 7
  %t1146 = icmp eq i64 %t1145, 0
  br i1 %t1146, label %fixfast356, label %fixslow357
fixfast356:
  %t1147 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t1143, i64 %a2)
  %t1148 = extractvalue {i64, i1} %t1147, 0
  %t1149 = extractvalue {i64, i1} %t1147, 1
  br i1 %t1149, label %fixslow357, label %fixmerge358
fixslow357:
  %t1150 = call i64 @rt_add(i64 %t1143, i64 %a2)
  br label %fixmerge358
fixmerge358:
  %t1151 = phi i64 [ %t1148, %fixfast356 ], [ %t1150, %fixslow357 ]
  %t1152 = or i64 %t1151, %a1
  %t1153 = and i64 %t1152, 7
  %t1154 = icmp eq i64 %t1153, 0
  br i1 %t1154, label %fixfast359, label %fixslow360
fixfast359:
  %t1155 = icmp slt i64 %t1151, %a1
  %t1156 = select i1 %t1155, i64 257, i64 1
  br label %fixmerge361
fixslow360:
  %t1157 = call i64 @rt_lt(i64 %t1151, i64 %a1)
  br label %fixmerge361
fixmerge361:
  %t1158 = phi i64 [ %t1156, %fixfast359 ], [ %t1157, %fixslow360 ]
  %t1159 = icmp ne i64 %t1158, 1
  br i1 %t1159, label %then362, label %else363
then362:
  %t1160 = and i64 %self, -8
  %t1161 = inttoptr i64 %t1160 to ptr
  %t1162 = getelementptr i64, ptr %t1161, i64 2
  %t1163 = load i64, ptr %t1162
  %t1164 = or i64 %t1163, %a2
  %t1165 = and i64 %t1164, 7
  %t1166 = icmp eq i64 %t1165, 0
  br i1 %t1166, label %fixfast364, label %fixslow365
fixfast364:
  %t1167 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t1163, i64 %a2)
  %t1168 = extractvalue {i64, i1} %t1167, 0
  %t1169 = extractvalue {i64, i1} %t1167, 1
  br i1 %t1169, label %fixslow365, label %fixmerge366
fixslow365:
  %t1170 = call i64 @rt_add(i64 %t1163, i64 %a2)
  br label %fixmerge366
fixmerge366:
  %t1171 = phi i64 [ %t1168, %fixfast364 ], [ %t1170, %fixslow365 ]
  %t1172 = call i64 @rt_string_ref(i64 %a0, i64 %t1171)
  %t1173 = call i64 @rt_char_to_integer(i64 %t1172)
  %t1174 = and i64 %self, -8
  %t1175 = inttoptr i64 %t1174 to ptr
  %t1176 = getelementptr i64, ptr %t1175, i64 3
  %t1177 = load i64, ptr %t1176
  %t1178 = call i64 @rt_string_ref(i64 %t1177, i64 %a2)
  %t1179 = call i64 @rt_char_to_integer(i64 %t1178)
  %t1180 = or i64 %t1173, %t1179
  %t1181 = and i64 %t1180, 7
  %t1182 = icmp eq i64 %t1181, 0
  br i1 %t1182, label %fixfast367, label %fixslow368
fixfast367:
  %t1183 = icmp eq i64 %t1173, %t1179
  %t1184 = select i1 %t1183, i64 257, i64 1
  br label %fixmerge369
fixslow368:
  %t1185 = call i64 @rt_num_eq(i64 %t1173, i64 %t1179)
  br label %fixmerge369
fixmerge369:
  %t1186 = phi i64 [ %t1184, %fixfast367 ], [ %t1185, %fixslow368 ]
  %t1187 = icmp ne i64 %t1186, 1
  br i1 %t1187, label %then370, label %else371
then370:
  %t1188 = or i64 %a2, 8
  %t1189 = and i64 %t1188, 7
  %t1190 = icmp eq i64 %t1189, 0
  br i1 %t1190, label %fixfast372, label %fixslow373
fixfast372:
  %t1191 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1192 = extractvalue {i64, i1} %t1191, 0
  %t1193 = extractvalue {i64, i1} %t1191, 1
  br i1 %t1193, label %fixslow373, label %fixmerge374
fixslow373:
  %t1194 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge374
fixmerge374:
  %t1195 = phi i64 [ %t1192, %fixfast372 ], [ %t1194, %fixslow373 ]
  %t1196 = musttail call fastcc i64 @"emit.internal:code_686"(i64 %self, i64 3, i64 %a0, i64 %a1, i64 %t1195, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1196
else371:
  ret i64 1
else363:
  %t1197 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t1197)
  %t1198 = and i64 %t1197, -8
  %t1199 = inttoptr i64 %t1198 to ptr
  %t1200 = load i64, ptr %t1199
  %t1201 = inttoptr i64 %t1200 to ptr
  %t1202 = call fastcc i64%t1201(i64 %t1197, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1203 = icmp ne i64 %t1202, 1
  br i1 %t1203, label %then375, label %else376
then375:
  %t1204 = call i64 @rt_string_length(i64 %t1202)
  %t1205 = musttail call fastcc i64 @"emit.internal:code_686"(i64 %self, i64 3, i64 %t1202, i64 %t1204, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1205
else376:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-match-at?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1206 = icmp eq i64 %argc, 4
  br i1 %t1206, label %argok378, label %arityerr377
arityerr377:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.105)
  unreachable
argok378:
  %t1207 = call i64 @rt_string_length(i64 %a3)
  %t1208 = call ptr @rt_alloc_words(i64 5)
  %t1209 = ptrtoint ptr %t1208 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_686" to i64), ptr %t1208
  %t1210 = or i64 %t1209, 4
  %t1211 = getelementptr i64, ptr %t1208, i64 1
  store i64 %t1207, ptr %t1211
  %t1212 = getelementptr i64, ptr %t1208, i64 2
  store i64 %a2, ptr %t1212
  %t1213 = getelementptr i64, ptr %t1208, i64 3
  store i64 %a3, ptr %t1213
  %t1214 = getelementptr i64, ptr %t1208, i64 4
  store i64 %t1210, ptr %t1214
  %t1215 = musttail call fastcc i64 @"emit.internal:code_686"(i64 %t1210, i64 3, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1215
}

define fastcc i64 @"emit.internal:code:rd-directive-end"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1219 = icmp eq i64 %argc, 4
  br i1 %t1219, label %argok380, label %arityerr379
arityerr379:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.107)
  unreachable
argok380:
  %t1220 = call i64 @rt_string_length(i64 %a3)
  %t1221 = or i64 %a2, %t1220
  %t1222 = and i64 %t1221, 7
  %t1223 = icmp eq i64 %t1222, 0
  br i1 %t1223, label %fixfast381, label %fixslow382
fixfast381:
  %t1224 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 %t1220)
  %t1225 = extractvalue {i64, i1} %t1224, 0
  %t1226 = extractvalue {i64, i1} %t1224, 1
  br i1 %t1226, label %fixslow382, label %fixmerge383
fixslow382:
  %t1227 = call i64 @rt_add(i64 %a2, i64 %t1220)
  br label %fixmerge383
fixmerge383:
  %t1228 = phi i64 [ %t1225, %fixfast381 ], [ %t1227, %fixslow382 ]
  %t1229 = load i64, ptr @"emit.internal:rd-match-at?"
  call void @rt_check_callable(i64 %t1229)
  %t1230 = and i64 %t1229, -8
  %t1231 = inttoptr i64 %t1230 to ptr
  %t1232 = load i64, ptr %t1231
  %t1233 = inttoptr i64 %t1232 to ptr
  %t1234 = call fastcc i64%t1233(i64 %t1229, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1235 = icmp ne i64 %t1234, 1
  br i1 %t1235, label %then384, label %else385
then384:
  %t1236 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t1236)
  %t1237 = and i64 %t1236, -8
  %t1238 = inttoptr i64 %t1237 to ptr
  %t1239 = load i64, ptr %t1238
  %t1240 = inttoptr i64 %t1239 to ptr
  %t1241 = call fastcc i64%t1240(i64 %t1236, i64 3, i64 %a0, i64 %a1, i64 %t1228, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1242 = call i64 @rt_not(i64 %t1241)
  %t1243 = icmp ne i64 %t1242, 1
  br i1 %t1243, label %then386, label %else387
then386:
  br label %merge388
else387:
  %t1244 = call i64 @rt_string_ref(i64 %t1241, i64 %t1228)
  %t1245 = load i64, ptr @"emit.internal:rd-delim?"
  call void @rt_check_callable(i64 %t1245)
  %t1246 = and i64 %t1245, -8
  %t1247 = inttoptr i64 %t1246 to ptr
  %t1248 = load i64, ptr %t1247
  %t1249 = inttoptr i64 %t1248 to ptr
  %t1250 = call fastcc i64%t1249(i64 %t1245, i64 1, i64 %t1244, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge388
merge388:
  %t1251 = phi i64 [ %t1242, %then386 ], [ %t1250, %else387 ]
  %t1252 = icmp ne i64 %t1251, 1
  br i1 %t1252, label %then389, label %else390
then389:
  ret i64 %t1228
else390:
  ret i64 1
else385:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-skip-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1256 = icmp eq i64 %argc, 3
  br i1 %t1256, label %argok392, label %arityerr391
arityerr391:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.109)
  unreachable
argok392:
  %t1257 = or i64 %a2, %a1
  %t1258 = and i64 %t1257, 7
  %t1259 = icmp eq i64 %t1258, 0
  br i1 %t1259, label %fixfast393, label %fixslow394
fixfast393:
  %t1260 = icmp slt i64 %a2, %a1
  %t1261 = select i1 %t1260, i64 257, i64 1
  br label %fixmerge395
fixslow394:
  %t1262 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge395
fixmerge395:
  %t1263 = phi i64 [ %t1261, %fixfast393 ], [ %t1262, %fixslow394 ]
  %t1264 = icmp ne i64 %t1263, 1
  br i1 %t1264, label %then396, label %else397
then396:
  %t1265 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1266 = call i64 @rt_char_to_integer(i64 %t1265)
  %t1267 = or i64 %t1266, 80
  %t1268 = and i64 %t1267, 7
  %t1269 = icmp eq i64 %t1268, 0
  br i1 %t1269, label %fixfast398, label %fixslow399
fixfast398:
  %t1270 = icmp eq i64 %t1266, 80
  %t1271 = select i1 %t1270, i64 257, i64 1
  br label %fixmerge400
fixslow399:
  %t1272 = call i64 @rt_num_eq(i64 %t1266, i64 80)
  br label %fixmerge400
fixmerge400:
  %t1273 = phi i64 [ %t1271, %fixfast398 ], [ %t1272, %fixslow399 ]
  %t1274 = icmp ne i64 %t1273, 1
  br i1 %t1274, label %then401, label %else402
then401:
  %t1275 = or i64 %a2, 8
  %t1276 = and i64 %t1275, 7
  %t1277 = icmp eq i64 %t1276, 0
  br i1 %t1277, label %fixfast403, label %fixslow404
fixfast403:
  %t1278 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1279 = extractvalue {i64, i1} %t1278, 0
  %t1280 = extractvalue {i64, i1} %t1278, 1
  br i1 %t1280, label %fixslow404, label %fixmerge405
fixslow404:
  %t1281 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge405
fixmerge405:
  %t1282 = phi i64 [ %t1279, %fixfast403 ], [ %t1281, %fixslow404 ]
  ret i64 %t1282
else402:
  %t1283 = or i64 %a2, 8
  %t1284 = and i64 %t1283, 7
  %t1285 = icmp eq i64 %t1284, 0
  br i1 %t1285, label %fixfast406, label %fixslow407
fixfast406:
  %t1286 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1287 = extractvalue {i64, i1} %t1286, 0
  %t1288 = extractvalue {i64, i1} %t1286, 1
  br i1 %t1288, label %fixslow407, label %fixmerge408
fixslow407:
  %t1289 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge408
fixmerge408:
  %t1290 = phi i64 [ %t1287, %fixfast406 ], [ %t1289, %fixslow407 ]
  %t1291 = load i64, ptr @"emit.internal:rd-skip-line"
  call void @rt_check_callable(i64 %t1291)
  %t1292 = and i64 %t1291, -8
  %t1293 = inttoptr i64 %t1292 to ptr
  %t1294 = load i64, ptr %t1293
  %t1295 = inttoptr i64 %t1294 to ptr
  %t1296 = musttail call fastcc i64 %t1295(i64 %t1291, i64 3, i64 %a0, i64 %a1, i64 %t1290, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1296
else397:
  %t1297 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t1297)
  %t1298 = and i64 %t1297, -8
  %t1299 = inttoptr i64 %t1298 to ptr
  %t1300 = load i64, ptr %t1299
  %t1301 = inttoptr i64 %t1300 to ptr
  %t1302 = call fastcc i64%t1301(i64 %t1297, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1303 = icmp ne i64 %t1302, 1
  br i1 %t1303, label %then409, label %else410
then409:
  %t1304 = call i64 @rt_string_length(i64 %t1302)
  %t1305 = load i64, ptr @"emit.internal:rd-skip-line"
  call void @rt_check_callable(i64 %t1305)
  %t1306 = and i64 %t1305, -8
  %t1307 = inttoptr i64 %t1306 to ptr
  %t1308 = load i64, ptr %t1307
  %t1309 = inttoptr i64 %t1308 to ptr
  %t1310 = musttail call fastcc i64 %t1309(i64 %t1305, i64 3, i64 %t1302, i64 %t1304, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1310
else410:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-block-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1314 = icmp eq i64 %argc, 3
  br i1 %t1314, label %argok412, label %arityerr411
arityerr411:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.111)
  unreachable
argok412:
  %t1315 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1316 = call i64 @rt_char_to_integer(i64 %t1315)
  %t1317 = or i64 %t1316, 280
  %t1318 = and i64 %t1317, 7
  %t1319 = icmp eq i64 %t1318, 0
  br i1 %t1319, label %fixfast413, label %fixslow414
fixfast413:
  %t1320 = icmp eq i64 %t1316, 280
  %t1321 = select i1 %t1320, i64 257, i64 1
  br label %fixmerge415
fixslow414:
  %t1322 = call i64 @rt_num_eq(i64 %t1316, i64 280)
  br label %fixmerge415
fixmerge415:
  %t1323 = phi i64 [ %t1321, %fixfast413 ], [ %t1322, %fixslow414 ]
  %t1324 = icmp ne i64 %t1323, 1
  br i1 %t1324, label %then416, label %else417
then416:
  %t1325 = or i64 %a2, 8
  %t1326 = and i64 %t1325, 7
  %t1327 = icmp eq i64 %t1326, 0
  br i1 %t1327, label %fixfast418, label %fixslow419
fixfast418:
  %t1328 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1329 = extractvalue {i64, i1} %t1328, 0
  %t1330 = extractvalue {i64, i1} %t1328, 1
  br i1 %t1330, label %fixslow419, label %fixmerge420
fixslow419:
  %t1331 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge420
fixmerge420:
  %t1332 = phi i64 [ %t1329, %fixfast418 ], [ %t1331, %fixslow419 ]
  %t1333 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t1333)
  %t1334 = and i64 %t1333, -8
  %t1335 = inttoptr i64 %t1334 to ptr
  %t1336 = load i64, ptr %t1335
  %t1337 = inttoptr i64 %t1336 to ptr
  %t1338 = call fastcc i64%t1337(i64 %t1333, i64 3, i64 %a0, i64 %a1, i64 %t1332, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1339 = icmp ne i64 %t1338, 1
  br i1 %t1339, label %then421, label %else422
then421:
  %t1340 = or i64 %a2, 8
  %t1341 = and i64 %t1340, 7
  %t1342 = icmp eq i64 %t1341, 0
  br i1 %t1342, label %fixfast423, label %fixslow424
fixfast423:
  %t1343 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1344 = extractvalue {i64, i1} %t1343, 0
  %t1345 = extractvalue {i64, i1} %t1343, 1
  br i1 %t1345, label %fixslow424, label %fixmerge425
fixslow424:
  %t1346 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge425
fixmerge425:
  %t1347 = phi i64 [ %t1344, %fixfast423 ], [ %t1346, %fixslow424 ]
  %t1348 = call i64 @rt_string_ref(i64 %t1338, i64 %t1347)
  %t1349 = call i64 @rt_char_to_integer(i64 %t1348)
  %t1350 = or i64 %t1349, 992
  %t1351 = and i64 %t1350, 7
  %t1352 = icmp eq i64 %t1351, 0
  br i1 %t1352, label %fixfast426, label %fixslow427
fixfast426:
  %t1353 = icmp eq i64 %t1349, 992
  %t1354 = select i1 %t1353, i64 257, i64 1
  br label %fixmerge428
fixslow427:
  %t1355 = call i64 @rt_num_eq(i64 %t1349, i64 992)
  br label %fixmerge428
fixmerge428:
  %t1356 = phi i64 [ %t1354, %fixfast426 ], [ %t1355, %fixslow427 ]
  ret i64 %t1356
else422:
  ret i64 1
else417:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-skip-block"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1360 = icmp eq i64 %argc, 5
  br i1 %t1360, label %argok430, label %arityerr429
arityerr429:
  call void @rt_arity_error(i64 5, i64 %argc, ptr @.proc.113)
  unreachable
argok430:
  %t1361 = or i64 %a2, 8
  %t1362 = and i64 %t1361, 7
  %t1363 = icmp eq i64 %t1362, 0
  br i1 %t1363, label %fixfast431, label %fixslow432
fixfast431:
  %t1364 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1365 = extractvalue {i64, i1} %t1364, 0
  %t1366 = extractvalue {i64, i1} %t1364, 1
  br i1 %t1366, label %fixslow432, label %fixmerge433
fixslow432:
  %t1367 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge433
fixmerge433:
  %t1368 = phi i64 [ %t1365, %fixfast431 ], [ %t1367, %fixslow432 ]
  %t1369 = or i64 %t1368, %a1
  %t1370 = and i64 %t1369, 7
  %t1371 = icmp eq i64 %t1370, 0
  br i1 %t1371, label %fixfast434, label %fixslow435
fixfast434:
  %t1372 = icmp slt i64 %t1368, %a1
  %t1373 = select i1 %t1372, i64 257, i64 1
  br label %fixmerge436
fixslow435:
  %t1374 = call i64 @rt_lt(i64 %t1368, i64 %a1)
  br label %fixmerge436
fixmerge436:
  %t1375 = phi i64 [ %t1373, %fixfast434 ], [ %t1374, %fixslow435 ]
  %t1376 = icmp ne i64 %t1375, 1
  br i1 %t1376, label %then437, label %else438
then437:
  %t1377 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1378 = call i64 @rt_char_to_integer(i64 %t1377)
  %t1379 = or i64 %a2, 8
  %t1380 = and i64 %t1379, 7
  %t1381 = icmp eq i64 %t1380, 0
  br i1 %t1381, label %fixfast439, label %fixslow440
fixfast439:
  %t1382 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1383 = extractvalue {i64, i1} %t1382, 0
  %t1384 = extractvalue {i64, i1} %t1382, 1
  br i1 %t1384, label %fixslow440, label %fixmerge441
fixslow440:
  %t1385 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge441
fixmerge441:
  %t1386 = phi i64 [ %t1383, %fixfast439 ], [ %t1385, %fixslow440 ]
  %t1387 = call i64 @rt_string_ref(i64 %a0, i64 %t1386)
  %t1388 = call i64 @rt_char_to_integer(i64 %t1387)
  %t1389 = or i64 %t1378, 992
  %t1390 = and i64 %t1389, 7
  %t1391 = icmp eq i64 %t1390, 0
  br i1 %t1391, label %fixfast442, label %fixslow443
fixfast442:
  %t1392 = icmp eq i64 %t1378, 992
  %t1393 = select i1 %t1392, i64 257, i64 1
  br label %fixmerge444
fixslow443:
  %t1394 = call i64 @rt_num_eq(i64 %t1378, i64 992)
  br label %fixmerge444
fixmerge444:
  %t1395 = phi i64 [ %t1393, %fixfast442 ], [ %t1394, %fixslow443 ]
  %t1396 = icmp ne i64 %t1395, 1
  br i1 %t1396, label %then445, label %else446
then445:
  %t1397 = or i64 %t1388, 280
  %t1398 = and i64 %t1397, 7
  %t1399 = icmp eq i64 %t1398, 0
  br i1 %t1399, label %fixfast448, label %fixslow449
fixfast448:
  %t1400 = icmp eq i64 %t1388, 280
  %t1401 = select i1 %t1400, i64 257, i64 1
  br label %fixmerge450
fixslow449:
  %t1402 = call i64 @rt_num_eq(i64 %t1388, i64 280)
  br label %fixmerge450
fixmerge450:
  %t1403 = phi i64 [ %t1401, %fixfast448 ], [ %t1402, %fixslow449 ]
  br label %merge447
else446:
  br label %merge447
merge447:
  %t1404 = phi i64 [ %t1403, %fixmerge450 ], [ 1, %else446 ]
  %t1405 = icmp ne i64 %t1404, 1
  br i1 %t1405, label %then451, label %else452
then451:
  %t1406 = or i64 %a3, 8
  %t1407 = and i64 %t1406, 7
  %t1408 = icmp eq i64 %t1407, 0
  br i1 %t1408, label %fixfast453, label %fixslow454
fixfast453:
  %t1409 = icmp eq i64 %a3, 8
  %t1410 = select i1 %t1409, i64 257, i64 1
  br label %fixmerge455
fixslow454:
  %t1411 = call i64 @rt_num_eq(i64 %a3, i64 8)
  br label %fixmerge455
fixmerge455:
  %t1412 = phi i64 [ %t1410, %fixfast453 ], [ %t1411, %fixslow454 ]
  %t1413 = icmp ne i64 %t1412, 1
  br i1 %t1413, label %then456, label %else457
then456:
  %t1414 = or i64 %a2, 16
  %t1415 = and i64 %t1414, 7
  %t1416 = icmp eq i64 %t1415, 0
  br i1 %t1416, label %fixfast458, label %fixslow459
fixfast458:
  %t1417 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t1418 = extractvalue {i64, i1} %t1417, 0
  %t1419 = extractvalue {i64, i1} %t1417, 1
  br i1 %t1419, label %fixslow459, label %fixmerge460
fixslow459:
  %t1420 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge460
fixmerge460:
  %t1421 = phi i64 [ %t1418, %fixfast458 ], [ %t1420, %fixslow459 ]
  ret i64 %t1421
else457:
  %t1422 = or i64 %a2, 16
  %t1423 = and i64 %t1422, 7
  %t1424 = icmp eq i64 %t1423, 0
  br i1 %t1424, label %fixfast461, label %fixslow462
fixfast461:
  %t1425 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t1426 = extractvalue {i64, i1} %t1425, 0
  %t1427 = extractvalue {i64, i1} %t1425, 1
  br i1 %t1427, label %fixslow462, label %fixmerge463
fixslow462:
  %t1428 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge463
fixmerge463:
  %t1429 = phi i64 [ %t1426, %fixfast461 ], [ %t1428, %fixslow462 ]
  %t1430 = or i64 %a3, 8
  %t1431 = and i64 %t1430, 7
  %t1432 = icmp eq i64 %t1431, 0
  br i1 %t1432, label %fixfast464, label %fixslow465
fixfast464:
  %t1433 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a3, i64 8)
  %t1434 = extractvalue {i64, i1} %t1433, 0
  %t1435 = extractvalue {i64, i1} %t1433, 1
  br i1 %t1435, label %fixslow465, label %fixmerge466
fixslow465:
  %t1436 = call i64 @rt_sub(i64 %a3, i64 8)
  br label %fixmerge466
fixmerge466:
  %t1437 = phi i64 [ %t1434, %fixfast464 ], [ %t1436, %fixslow465 ]
  %t1438 = load i64, ptr @"emit.internal:rd-skip-block"
  call void @rt_check_callable(i64 %t1438)
  %t1439 = and i64 %t1438, -8
  %t1440 = inttoptr i64 %t1439 to ptr
  %t1441 = load i64, ptr %t1440
  %t1442 = inttoptr i64 %t1441 to ptr
  %t1443 = musttail call fastcc i64 %t1442(i64 %t1438, i64 5, i64 %a0, i64 %a1, i64 %t1429, i64 %t1437, i64 %a4, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1443
else452:
  %t1444 = or i64 %t1378, 280
  %t1445 = and i64 %t1444, 7
  %t1446 = icmp eq i64 %t1445, 0
  br i1 %t1446, label %fixfast467, label %fixslow468
fixfast467:
  %t1447 = icmp eq i64 %t1378, 280
  %t1448 = select i1 %t1447, i64 257, i64 1
  br label %fixmerge469
fixslow468:
  %t1449 = call i64 @rt_num_eq(i64 %t1378, i64 280)
  br label %fixmerge469
fixmerge469:
  %t1450 = phi i64 [ %t1448, %fixfast467 ], [ %t1449, %fixslow468 ]
  %t1451 = icmp ne i64 %t1450, 1
  br i1 %t1451, label %then470, label %else471
then470:
  %t1452 = or i64 %t1388, 992
  %t1453 = and i64 %t1452, 7
  %t1454 = icmp eq i64 %t1453, 0
  br i1 %t1454, label %fixfast473, label %fixslow474
fixfast473:
  %t1455 = icmp eq i64 %t1388, 992
  %t1456 = select i1 %t1455, i64 257, i64 1
  br label %fixmerge475
fixslow474:
  %t1457 = call i64 @rt_num_eq(i64 %t1388, i64 992)
  br label %fixmerge475
fixmerge475:
  %t1458 = phi i64 [ %t1456, %fixfast473 ], [ %t1457, %fixslow474 ]
  br label %merge472
else471:
  br label %merge472
merge472:
  %t1459 = phi i64 [ %t1458, %fixmerge475 ], [ 1, %else471 ]
  %t1460 = icmp ne i64 %t1459, 1
  br i1 %t1460, label %then476, label %else477
then476:
  %t1461 = or i64 %a2, 16
  %t1462 = and i64 %t1461, 7
  %t1463 = icmp eq i64 %t1462, 0
  br i1 %t1463, label %fixfast478, label %fixslow479
fixfast478:
  %t1464 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t1465 = extractvalue {i64, i1} %t1464, 0
  %t1466 = extractvalue {i64, i1} %t1464, 1
  br i1 %t1466, label %fixslow479, label %fixmerge480
fixslow479:
  %t1467 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge480
fixmerge480:
  %t1468 = phi i64 [ %t1465, %fixfast478 ], [ %t1467, %fixslow479 ]
  %t1469 = or i64 %a3, 8
  %t1470 = and i64 %t1469, 7
  %t1471 = icmp eq i64 %t1470, 0
  br i1 %t1471, label %fixfast481, label %fixslow482
fixfast481:
  %t1472 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a3, i64 8)
  %t1473 = extractvalue {i64, i1} %t1472, 0
  %t1474 = extractvalue {i64, i1} %t1472, 1
  br i1 %t1474, label %fixslow482, label %fixmerge483
fixslow482:
  %t1475 = call i64 @rt_add(i64 %a3, i64 8)
  br label %fixmerge483
fixmerge483:
  %t1476 = phi i64 [ %t1473, %fixfast481 ], [ %t1475, %fixslow482 ]
  %t1477 = load i64, ptr @"emit.internal:rd-skip-block"
  call void @rt_check_callable(i64 %t1477)
  %t1478 = and i64 %t1477, -8
  %t1479 = inttoptr i64 %t1478 to ptr
  %t1480 = load i64, ptr %t1479
  %t1481 = inttoptr i64 %t1480 to ptr
  %t1482 = musttail call fastcc i64 %t1481(i64 %t1477, i64 5, i64 %a0, i64 %a1, i64 %t1468, i64 %t1476, i64 %a4, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1482
else477:
  %t1483 = or i64 %a2, 8
  %t1484 = and i64 %t1483, 7
  %t1485 = icmp eq i64 %t1484, 0
  br i1 %t1485, label %fixfast484, label %fixslow485
fixfast484:
  %t1486 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1487 = extractvalue {i64, i1} %t1486, 0
  %t1488 = extractvalue {i64, i1} %t1486, 1
  br i1 %t1488, label %fixslow485, label %fixmerge486
fixslow485:
  %t1489 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge486
fixmerge486:
  %t1490 = phi i64 [ %t1487, %fixfast484 ], [ %t1489, %fixslow485 ]
  %t1491 = load i64, ptr @"emit.internal:rd-skip-block"
  call void @rt_check_callable(i64 %t1491)
  %t1492 = and i64 %t1491, -8
  %t1493 = inttoptr i64 %t1492 to ptr
  %t1494 = load i64, ptr %t1493
  %t1495 = inttoptr i64 %t1494 to ptr
  %t1496 = musttail call fastcc i64 %t1495(i64 %t1491, i64 5, i64 %a0, i64 %a1, i64 %t1490, i64 %a3, i64 %a4, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1496
else438:
  %t1497 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t1497)
  %t1498 = and i64 %t1497, -8
  %t1499 = inttoptr i64 %t1498 to ptr
  %t1500 = load i64, ptr %t1499
  %t1501 = inttoptr i64 %t1500 to ptr
  %t1502 = call fastcc i64%t1501(i64 %t1497, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1503 = icmp ne i64 %t1502, 1
  br i1 %t1503, label %then487, label %else488
then487:
  %t1504 = call i64 @rt_string_length(i64 %t1502)
  %t1505 = load i64, ptr @"emit.internal:rd-skip-block"
  call void @rt_check_callable(i64 %t1505)
  %t1506 = and i64 %t1505, -8
  %t1507 = inttoptr i64 %t1506 to ptr
  %t1508 = load i64, ptr %t1507
  %t1509 = inttoptr i64 %t1508 to ptr
  %t1510 = musttail call fastcc i64 %t1509(i64 %t1505, i64 5, i64 %t1502, i64 %t1504, i64 %a2, i64 %a3, i64 %a4, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1510
else488:
  %t1511 = load i64, ptr @"emit.internal:rd-fail-code"
  call void @rt_check_callable(i64 %t1511)
  %t1512 = and i64 %t1511, -8
  %t1513 = inttoptr i64 %t1512 to ptr
  %t1514 = load i64, ptr %t1513
  %t1515 = inttoptr i64 %t1514 to ptr
  %t1516 = musttail call fastcc i64 %t1515(i64 %t1511, i64 1, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1516
}

define fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1520 = icmp eq i64 %argc, 4
  br i1 %t1520, label %argok490, label %arityerr489
arityerr489:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.115)
  unreachable
argok490:
  %t1521 = or i64 0, %a2
  %t1522 = and i64 %t1521, 7
  %t1523 = icmp eq i64 %t1522, 0
  br i1 %t1523, label %fixfast491, label %fixslow492
fixfast491:
  %t1524 = icmp slt i64 0, %a2
  %t1525 = select i1 %t1524, i64 257, i64 1
  br label %fixmerge493
fixslow492:
  %t1526 = call i64 @rt_lt(i64 0, i64 %a2)
  br label %fixmerge493
fixmerge493:
  %t1527 = phi i64 [ %t1525, %fixfast491 ], [ %t1526, %fixslow492 ]
  %t1528 = icmp ne i64 %t1527, 1
  br i1 %t1528, label %then494, label %else495
then494:
  br label %merge496
else495:
  %t1529 = or i64 0, %a2
  %t1530 = and i64 %t1529, 7
  %t1531 = icmp eq i64 %t1530, 0
  br i1 %t1531, label %fixfast497, label %fixslow498
fixfast497:
  %t1532 = icmp eq i64 0, %a2
  %t1533 = select i1 %t1532, i64 257, i64 1
  br label %fixmerge499
fixslow498:
  %t1534 = call i64 @rt_num_eq(i64 0, i64 %a2)
  br label %fixmerge499
fixmerge499:
  %t1535 = phi i64 [ %t1533, %fixfast497 ], [ %t1534, %fixslow498 ]
  br label %merge496
merge496:
  %t1536 = phi i64 [ 257, %then494 ], [ %t1535, %fixmerge499 ]
  %t1537 = icmp ne i64 %t1536, 1
  br i1 %t1537, label %then500, label %else501
then500:
  %t1538 = or i64 %a2, %a1
  %t1539 = and i64 %t1538, 7
  %t1540 = icmp eq i64 %t1539, 0
  br i1 %t1540, label %fixfast503, label %fixslow504
fixfast503:
  %t1541 = icmp slt i64 %a2, %a1
  %t1542 = select i1 %t1541, i64 257, i64 1
  br label %fixmerge505
fixslow504:
  %t1543 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge505
fixmerge505:
  %t1544 = phi i64 [ %t1542, %fixfast503 ], [ %t1543, %fixslow504 ]
  br label %merge502
else501:
  br label %merge502
merge502:
  %t1545 = phi i64 [ %t1544, %fixmerge505 ], [ 1, %else501 ]
  %t1546 = icmp ne i64 %t1545, 1
  br i1 %t1546, label %then506, label %else507
then506:
  %t1547 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1548 = load i64, ptr @"emit.internal:rd-ws?"
  call void @rt_check_callable(i64 %t1548)
  %t1549 = and i64 %t1548, -8
  %t1550 = inttoptr i64 %t1549 to ptr
  %t1551 = load i64, ptr %t1550
  %t1552 = inttoptr i64 %t1551 to ptr
  %t1553 = call fastcc i64%t1552(i64 %t1548, i64 1, i64 %t1547, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1554 = icmp ne i64 %t1553, 1
  br i1 %t1554, label %then508, label %else509
then508:
  %t1555 = or i64 %a2, 8
  %t1556 = and i64 %t1555, 7
  %t1557 = icmp eq i64 %t1556, 0
  br i1 %t1557, label %fixfast510, label %fixslow511
fixfast510:
  %t1558 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1559 = extractvalue {i64, i1} %t1558, 0
  %t1560 = extractvalue {i64, i1} %t1558, 1
  br i1 %t1560, label %fixslow511, label %fixmerge512
fixslow511:
  %t1561 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge512
fixmerge512:
  %t1562 = phi i64 [ %t1559, %fixfast510 ], [ %t1561, %fixslow511 ]
  %t1563 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1563)
  %t1564 = and i64 %t1563, -8
  %t1565 = inttoptr i64 %t1564 to ptr
  %t1566 = load i64, ptr %t1565
  %t1567 = inttoptr i64 %t1566 to ptr
  %t1568 = musttail call fastcc i64 %t1567(i64 %t1563, i64 4, i64 %a0, i64 %a1, i64 %t1562, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1568
else509:
  %t1569 = call i64 @rt_char_to_integer(i64 %t1547)
  %t1570 = or i64 %t1569, 472
  %t1571 = and i64 %t1570, 7
  %t1572 = icmp eq i64 %t1571, 0
  br i1 %t1572, label %fixfast513, label %fixslow514
fixfast513:
  %t1573 = icmp eq i64 %t1569, 472
  %t1574 = select i1 %t1573, i64 257, i64 1
  br label %fixmerge515
fixslow514:
  %t1575 = call i64 @rt_num_eq(i64 %t1569, i64 472)
  br label %fixmerge515
fixmerge515:
  %t1576 = phi i64 [ %t1574, %fixfast513 ], [ %t1575, %fixslow514 ]
  %t1577 = icmp ne i64 %t1576, 1
  br i1 %t1577, label %then516, label %else517
then516:
  %t1578 = or i64 %a2, 8
  %t1579 = and i64 %t1578, 7
  %t1580 = icmp eq i64 %t1579, 0
  br i1 %t1580, label %fixfast518, label %fixslow519
fixfast518:
  %t1581 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1582 = extractvalue {i64, i1} %t1581, 0
  %t1583 = extractvalue {i64, i1} %t1581, 1
  br i1 %t1583, label %fixslow519, label %fixmerge520
fixslow519:
  %t1584 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge520
fixmerge520:
  %t1585 = phi i64 [ %t1582, %fixfast518 ], [ %t1584, %fixslow519 ]
  %t1586 = load i64, ptr @"emit.internal:rd-skip-line"
  call void @rt_check_callable(i64 %t1586)
  %t1587 = and i64 %t1586, -8
  %t1588 = inttoptr i64 %t1587 to ptr
  %t1589 = load i64, ptr %t1588
  %t1590 = inttoptr i64 %t1589 to ptr
  %t1591 = call fastcc i64%t1590(i64 %t1586, i64 3, i64 %a0, i64 %a1, i64 %t1585, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1592 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1592)
  %t1593 = and i64 %t1592, -8
  %t1594 = inttoptr i64 %t1593 to ptr
  %t1595 = load i64, ptr %t1594
  %t1596 = inttoptr i64 %t1595 to ptr
  %t1597 = musttail call fastcc i64 %t1596(i64 %t1592, i64 4, i64 %a0, i64 %a1, i64 %t1591, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1597
else517:
  %t1598 = load i64, ptr @"emit.internal:rd-block-open?"
  call void @rt_check_callable(i64 %t1598)
  %t1599 = and i64 %t1598, -8
  %t1600 = inttoptr i64 %t1599 to ptr
  %t1601 = load i64, ptr %t1600
  %t1602 = inttoptr i64 %t1601 to ptr
  %t1603 = call fastcc i64%t1602(i64 %t1598, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1604 = icmp ne i64 %t1603, 1
  br i1 %t1604, label %then521, label %else522
then521:
  %t1605 = or i64 %a2, 16
  %t1606 = and i64 %t1605, 7
  %t1607 = icmp eq i64 %t1606, 0
  br i1 %t1607, label %fixfast523, label %fixslow524
fixfast523:
  %t1608 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t1609 = extractvalue {i64, i1} %t1608, 0
  %t1610 = extractvalue {i64, i1} %t1608, 1
  br i1 %t1610, label %fixslow524, label %fixmerge525
fixslow524:
  %t1611 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge525
fixmerge525:
  %t1612 = phi i64 [ %t1609, %fixfast523 ], [ %t1611, %fixslow524 ]
  %t1613 = load i64, ptr @"emit.internal:rd-skip-block"
  call void @rt_check_callable(i64 %t1613)
  %t1614 = and i64 %t1613, -8
  %t1615 = inttoptr i64 %t1614 to ptr
  %t1616 = load i64, ptr %t1615
  %t1617 = inttoptr i64 %t1616 to ptr
  %t1618 = call fastcc i64%t1617(i64 %t1613, i64 5, i64 %a0, i64 %a1, i64 %t1612, i64 8, i64 %a2, i64 0, i64 0, i64 0, ptr null)
  %t1619 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t1619)
  %t1620 = and i64 %t1619, -8
  %t1621 = inttoptr i64 %t1620 to ptr
  %t1622 = load i64, ptr %t1621
  %t1623 = inttoptr i64 %t1622 to ptr
  %t1624 = call fastcc i64%t1623(i64 %t1619, i64 1, i64 %t1618, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1625 = icmp ne i64 %t1624, 1
  br i1 %t1625, label %then526, label %else527
then526:
  ret i64 %t1618
else527:
  %t1626 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1626)
  %t1627 = and i64 %t1626, -8
  %t1628 = inttoptr i64 %t1627 to ptr
  %t1629 = load i64, ptr %t1628
  %t1630 = inttoptr i64 %t1629 to ptr
  %t1631 = musttail call fastcc i64 %t1630(i64 %t1626, i64 4, i64 %a0, i64 %a1, i64 %t1618, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1631
else522:
  %t1632 = ptrtoint ptr @.str.obj.117 to i64
  %t1633 = or i64 %t1632, 7
  %t1634 = load i64, ptr @"emit.internal:rd-directive-end"
  call void @rt_check_callable(i64 %t1634)
  %t1635 = and i64 %t1634, -8
  %t1636 = inttoptr i64 %t1635 to ptr
  %t1637 = load i64, ptr %t1636
  %t1638 = inttoptr i64 %t1637 to ptr
  %t1639 = call fastcc i64%t1638(i64 %t1634, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %t1633, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1640 = icmp ne i64 %t1639, 1
  br i1 %t1640, label %then528, label %else529
then528:
  %t1641 = load i64, ptr @"emit.internal:rd-set-fold!"
  call void @rt_check_callable(i64 %t1641)
  %t1642 = and i64 %t1641, -8
  %t1643 = inttoptr i64 %t1642 to ptr
  %t1644 = load i64, ptr %t1643
  %t1645 = inttoptr i64 %t1644 to ptr
  %t1646 = call fastcc i64%t1645(i64 %t1641, i64 2, i64 %a3, i64 257, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1647 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1647)
  %t1648 = and i64 %t1647, -8
  %t1649 = inttoptr i64 %t1648 to ptr
  %t1650 = load i64, ptr %t1649
  %t1651 = inttoptr i64 %t1650 to ptr
  %t1652 = musttail call fastcc i64 %t1651(i64 %t1647, i64 4, i64 %a0, i64 %a1, i64 %t1639, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1652
else529:
  %t1653 = ptrtoint ptr @.str.obj.119 to i64
  %t1654 = or i64 %t1653, 7
  %t1655 = load i64, ptr @"emit.internal:rd-directive-end"
  call void @rt_check_callable(i64 %t1655)
  %t1656 = and i64 %t1655, -8
  %t1657 = inttoptr i64 %t1656 to ptr
  %t1658 = load i64, ptr %t1657
  %t1659 = inttoptr i64 %t1658 to ptr
  %t1660 = call fastcc i64%t1659(i64 %t1655, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %t1654, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1661 = icmp ne i64 %t1660, 1
  br i1 %t1661, label %then530, label %else531
then530:
  %t1662 = load i64, ptr @"emit.internal:rd-set-fold!"
  call void @rt_check_callable(i64 %t1662)
  %t1663 = and i64 %t1662, -8
  %t1664 = inttoptr i64 %t1663 to ptr
  %t1665 = load i64, ptr %t1664
  %t1666 = inttoptr i64 %t1665 to ptr
  %t1667 = call fastcc i64%t1666(i64 %t1662, i64 2, i64 %a3, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1668 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1668)
  %t1669 = and i64 %t1668, -8
  %t1670 = inttoptr i64 %t1669 to ptr
  %t1671 = load i64, ptr %t1670
  %t1672 = inttoptr i64 %t1671 to ptr
  %t1673 = musttail call fastcc i64 %t1672(i64 %t1668, i64 4, i64 %a0, i64 %a1, i64 %t1660, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1673
else531:
  ret i64 %a2
else507:
  %t1674 = or i64 %a2, 0
  %t1675 = and i64 %t1674, 7
  %t1676 = icmp eq i64 %t1675, 0
  br i1 %t1676, label %fixfast532, label %fixslow533
fixfast532:
  %t1677 = icmp slt i64 %a2, 0
  %t1678 = select i1 %t1677, i64 257, i64 1
  br label %fixmerge534
fixslow533:
  %t1679 = call i64 @rt_lt(i64 %a2, i64 0)
  br label %fixmerge534
fixmerge534:
  %t1680 = phi i64 [ %t1678, %fixfast532 ], [ %t1679, %fixslow533 ]
  %t1681 = icmp ne i64 %t1680, 1
  br i1 %t1681, label %then535, label %else536
then535:
  ret i64 %a2
else536:
  %t1682 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t1682)
  %t1683 = and i64 %t1682, -8
  %t1684 = inttoptr i64 %t1683 to ptr
  %t1685 = load i64, ptr %t1684
  %t1686 = inttoptr i64 %t1685 to ptr
  %t1687 = call fastcc i64%t1686(i64 %t1682, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1688 = icmp ne i64 %t1687, 1
  br i1 %t1688, label %then537, label %else538
then537:
  %t1689 = call i64 @rt_string_length(i64 %t1687)
  %t1690 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1690)
  %t1691 = and i64 %t1690, -8
  %t1692 = inttoptr i64 %t1691 to ptr
  %t1693 = load i64, ptr %t1692
  %t1694 = inttoptr i64 %t1693 to ptr
  %t1695 = musttail call fastcc i64 %t1694(i64 %t1690, i64 4, i64 %t1687, i64 %t1689, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1695
else538:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-token-end"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1699 = icmp eq i64 %argc, 3
  br i1 %t1699, label %argok540, label %arityerr539
arityerr539:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.121)
  unreachable
argok540:
  %t1700 = or i64 %a2, %a1
  %t1701 = and i64 %t1700, 7
  %t1702 = icmp eq i64 %t1701, 0
  br i1 %t1702, label %fixfast541, label %fixslow542
fixfast541:
  %t1703 = icmp slt i64 %a2, %a1
  %t1704 = select i1 %t1703, i64 257, i64 1
  br label %fixmerge543
fixslow542:
  %t1705 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge543
fixmerge543:
  %t1706 = phi i64 [ %t1704, %fixfast541 ], [ %t1705, %fixslow542 ]
  %t1707 = icmp ne i64 %t1706, 1
  br i1 %t1707, label %then544, label %else545
then544:
  %t1708 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1709 = load i64, ptr @"emit.internal:rd-delim?"
  call void @rt_check_callable(i64 %t1709)
  %t1710 = and i64 %t1709, -8
  %t1711 = inttoptr i64 %t1710 to ptr
  %t1712 = load i64, ptr %t1711
  %t1713 = inttoptr i64 %t1712 to ptr
  %t1714 = call fastcc i64%t1713(i64 %t1709, i64 1, i64 %t1708, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1715 = icmp ne i64 %t1714, 1
  br i1 %t1715, label %then546, label %else547
then546:
  ret i64 %a2
else547:
  %t1716 = or i64 %a2, 8
  %t1717 = and i64 %t1716, 7
  %t1718 = icmp eq i64 %t1717, 0
  br i1 %t1718, label %fixfast548, label %fixslow549
fixfast548:
  %t1719 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1720 = extractvalue {i64, i1} %t1719, 0
  %t1721 = extractvalue {i64, i1} %t1719, 1
  br i1 %t1721, label %fixslow549, label %fixmerge550
fixslow549:
  %t1722 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge550
fixmerge550:
  %t1723 = phi i64 [ %t1720, %fixfast548 ], [ %t1722, %fixslow549 ]
  %t1724 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t1724)
  %t1725 = and i64 %t1724, -8
  %t1726 = inttoptr i64 %t1725 to ptr
  %t1727 = load i64, ptr %t1726
  %t1728 = inttoptr i64 %t1727 to ptr
  %t1729 = musttail call fastcc i64 %t1728(i64 %t1724, i64 3, i64 %a0, i64 %a1, i64 %t1723, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1729
else545:
  %t1730 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t1730)
  %t1731 = and i64 %t1730, -8
  %t1732 = inttoptr i64 %t1731 to ptr
  %t1733 = load i64, ptr %t1732
  %t1734 = inttoptr i64 %t1733 to ptr
  %t1735 = call fastcc i64%t1734(i64 %t1730, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1736 = icmp ne i64 %t1735, 1
  br i1 %t1736, label %then551, label %else552
then551:
  %t1737 = call i64 @rt_string_length(i64 %t1735)
  %t1738 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t1738)
  %t1739 = and i64 %t1738, -8
  %t1740 = inttoptr i64 %t1739 to ptr
  %t1741 = load i64, ptr %t1740
  %t1742 = inttoptr i64 %t1741 to ptr
  %t1743 = musttail call fastcc i64 %t1742(i64 %t1738, i64 3, i64 %t1735, i64 %t1737, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1743
else552:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-all-digits?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1747 = icmp eq i64 %argc, 3
  br i1 %t1747, label %argok554, label %arityerr553
arityerr553:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.123)
  unreachable
argok554:
  %t1748 = or i64 %a1, %a2
  %t1749 = and i64 %t1748, 7
  %t1750 = icmp eq i64 %t1749, 0
  br i1 %t1750, label %fixfast555, label %fixslow556
fixfast555:
  %t1751 = icmp slt i64 %a1, %a2
  %t1752 = select i1 %t1751, i64 257, i64 1
  br label %fixmerge557
fixslow556:
  %t1753 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge557
fixmerge557:
  %t1754 = phi i64 [ %t1752, %fixfast555 ], [ %t1753, %fixslow556 ]
  %t1755 = icmp ne i64 %t1754, 1
  br i1 %t1755, label %then558, label %else559
then558:
  %t1756 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t1757 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t1757)
  %t1758 = and i64 %t1757, -8
  %t1759 = inttoptr i64 %t1758 to ptr
  %t1760 = load i64, ptr %t1759
  %t1761 = inttoptr i64 %t1760 to ptr
  %t1762 = call fastcc i64%t1761(i64 %t1757, i64 1, i64 %t1756, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1763 = icmp ne i64 %t1762, 1
  br i1 %t1763, label %then560, label %else561
then560:
  %t1764 = or i64 %a1, 8
  %t1765 = and i64 %t1764, 7
  %t1766 = icmp eq i64 %t1765, 0
  br i1 %t1766, label %fixfast562, label %fixslow563
fixfast562:
  %t1767 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t1768 = extractvalue {i64, i1} %t1767, 0
  %t1769 = extractvalue {i64, i1} %t1767, 1
  br i1 %t1769, label %fixslow563, label %fixmerge564
fixslow563:
  %t1770 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge564
fixmerge564:
  %t1771 = phi i64 [ %t1768, %fixfast562 ], [ %t1770, %fixslow563 ]
  %t1772 = load i64, ptr @"emit.internal:rd-all-digits?"
  call void @rt_check_callable(i64 %t1772)
  %t1773 = and i64 %t1772, -8
  %t1774 = inttoptr i64 %t1773 to ptr
  %t1775 = load i64, ptr %t1774
  %t1776 = inttoptr i64 %t1775 to ptr
  %t1777 = musttail call fastcc i64 %t1776(i64 %t1772, i64 3, i64 %a0, i64 %t1771, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1777
else561:
  ret i64 1
else559:
  ret i64 257
}

define fastcc i64 @"emit.internal:code:rd-numeric?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1781 = icmp eq i64 %argc, 1
  br i1 %t1781, label %argok566, label %arityerr565
arityerr565:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.125)
  unreachable
argok566:
  %t1782 = call i64 @rt_string_length(i64 %a0)
  %t1783 = or i64 0, %t1782
  %t1784 = and i64 %t1783, 7
  %t1785 = icmp eq i64 %t1784, 0
  br i1 %t1785, label %fixfast567, label %fixslow568
fixfast567:
  %t1786 = icmp slt i64 0, %t1782
  %t1787 = select i1 %t1786, i64 257, i64 1
  br label %fixmerge569
fixslow568:
  %t1788 = call i64 @rt_lt(i64 0, i64 %t1782)
  br label %fixmerge569
fixmerge569:
  %t1789 = phi i64 [ %t1787, %fixfast567 ], [ %t1788, %fixslow568 ]
  %t1790 = icmp ne i64 %t1789, 1
  br i1 %t1790, label %then570, label %else571
then570:
  %t1791 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t1792 = call i64 @rt_char_to_integer(i64 %t1791)
  %t1793 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t1794 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t1794)
  %t1795 = and i64 %t1794, -8
  %t1796 = inttoptr i64 %t1795 to ptr
  %t1797 = load i64, ptr %t1796
  %t1798 = inttoptr i64 %t1797 to ptr
  %t1799 = call fastcc i64%t1798(i64 %t1794, i64 1, i64 %t1793, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1800 = icmp ne i64 %t1799, 1
  br i1 %t1800, label %then572, label %else573
then572:
  %t1801 = load i64, ptr @"emit.internal:rd-all-digits?"
  call void @rt_check_callable(i64 %t1801)
  %t1802 = and i64 %t1801, -8
  %t1803 = inttoptr i64 %t1802 to ptr
  %t1804 = load i64, ptr %t1803
  %t1805 = inttoptr i64 %t1804 to ptr
  %t1806 = musttail call fastcc i64 %t1805(i64 %t1801, i64 3, i64 %a0, i64 0, i64 %t1782, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1806
else573:
  %t1807 = or i64 %t1792, 360
  %t1808 = and i64 %t1807, 7
  %t1809 = icmp eq i64 %t1808, 0
  br i1 %t1809, label %fixfast574, label %fixslow575
fixfast574:
  %t1810 = icmp eq i64 %t1792, 360
  %t1811 = select i1 %t1810, i64 257, i64 1
  br label %fixmerge576
fixslow575:
  %t1812 = call i64 @rt_num_eq(i64 %t1792, i64 360)
  br label %fixmerge576
fixmerge576:
  %t1813 = phi i64 [ %t1811, %fixfast574 ], [ %t1812, %fixslow575 ]
  %t1814 = icmp ne i64 %t1813, 1
  br i1 %t1814, label %then577, label %else578
then577:
  br label %merge579
else578:
  %t1815 = or i64 %t1792, 344
  %t1816 = and i64 %t1815, 7
  %t1817 = icmp eq i64 %t1816, 0
  br i1 %t1817, label %fixfast580, label %fixslow581
fixfast580:
  %t1818 = icmp eq i64 %t1792, 344
  %t1819 = select i1 %t1818, i64 257, i64 1
  br label %fixmerge582
fixslow581:
  %t1820 = call i64 @rt_num_eq(i64 %t1792, i64 344)
  br label %fixmerge582
fixmerge582:
  %t1821 = phi i64 [ %t1819, %fixfast580 ], [ %t1820, %fixslow581 ]
  br label %merge579
merge579:
  %t1822 = phi i64 [ %t1813, %then577 ], [ %t1821, %fixmerge582 ]
  %t1823 = icmp ne i64 %t1822, 1
  br i1 %t1823, label %then583, label %else584
then583:
  %t1824 = or i64 8, %t1782
  %t1825 = and i64 %t1824, 7
  %t1826 = icmp eq i64 %t1825, 0
  br i1 %t1826, label %fixfast585, label %fixslow586
fixfast585:
  %t1827 = icmp slt i64 8, %t1782
  %t1828 = select i1 %t1827, i64 257, i64 1
  br label %fixmerge587
fixslow586:
  %t1829 = call i64 @rt_lt(i64 8, i64 %t1782)
  br label %fixmerge587
fixmerge587:
  %t1830 = phi i64 [ %t1828, %fixfast585 ], [ %t1829, %fixslow586 ]
  %t1831 = icmp ne i64 %t1830, 1
  br i1 %t1831, label %then588, label %else589
then588:
  %t1832 = load i64, ptr @"emit.internal:rd-all-digits?"
  call void @rt_check_callable(i64 %t1832)
  %t1833 = and i64 %t1832, -8
  %t1834 = inttoptr i64 %t1833 to ptr
  %t1835 = load i64, ptr %t1834
  %t1836 = inttoptr i64 %t1835 to ptr
  %t1837 = musttail call fastcc i64 %t1836(i64 %t1832, i64 3, i64 %a0, i64 8, i64 %t1782, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1837
else589:
  ret i64 1
else584:
  ret i64 1
else571:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-digits"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1841 = icmp eq i64 %argc, 4
  br i1 %t1841, label %argok591, label %arityerr590
arityerr590:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.127)
  unreachable
argok591:
  %t1842 = or i64 %a1, %a2
  %t1843 = and i64 %t1842, 7
  %t1844 = icmp eq i64 %t1843, 0
  br i1 %t1844, label %fixfast592, label %fixslow593
fixfast592:
  %t1845 = icmp slt i64 %a1, %a2
  %t1846 = select i1 %t1845, i64 257, i64 1
  br label %fixmerge594
fixslow593:
  %t1847 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge594
fixmerge594:
  %t1848 = phi i64 [ %t1846, %fixfast592 ], [ %t1847, %fixslow593 ]
  %t1849 = icmp ne i64 %t1848, 1
  br i1 %t1849, label %then595, label %else596
then595:
  %t1850 = or i64 %a1, 8
  %t1851 = and i64 %t1850, 7
  %t1852 = icmp eq i64 %t1851, 0
  br i1 %t1852, label %fixfast597, label %fixslow598
fixfast597:
  %t1853 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t1854 = extractvalue {i64, i1} %t1853, 0
  %t1855 = extractvalue {i64, i1} %t1853, 1
  br i1 %t1855, label %fixslow598, label %fixmerge599
fixslow598:
  %t1856 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge599
fixmerge599:
  %t1857 = phi i64 [ %t1854, %fixfast597 ], [ %t1856, %fixslow598 ]
  %t1858 = or i64 %a3, 80
  %t1859 = and i64 %t1858, 7
  %t1860 = icmp eq i64 %t1859, 0
  br i1 %t1860, label %fixfast600, label %fixslow601
fixfast600:
  %t1861 = ashr i64 %a3, 3
  %t1862 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1861, i64 80)
  %t1863 = extractvalue {i64, i1} %t1862, 0
  %t1864 = extractvalue {i64, i1} %t1862, 1
  br i1 %t1864, label %fixslow601, label %fixmerge602
fixslow601:
  %t1865 = call i64 @rt_mul(i64 %a3, i64 80)
  br label %fixmerge602
fixmerge602:
  %t1866 = phi i64 [ %t1863, %fixfast600 ], [ %t1865, %fixslow601 ]
  %t1867 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t1868 = call i64 @rt_char_to_integer(i64 %t1867)
  %t1869 = or i64 %t1868, 384
  %t1870 = and i64 %t1869, 7
  %t1871 = icmp eq i64 %t1870, 0
  br i1 %t1871, label %fixfast603, label %fixslow604
fixfast603:
  %t1872 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1868, i64 384)
  %t1873 = extractvalue {i64, i1} %t1872, 0
  %t1874 = extractvalue {i64, i1} %t1872, 1
  br i1 %t1874, label %fixslow604, label %fixmerge605
fixslow604:
  %t1875 = call i64 @rt_sub(i64 %t1868, i64 384)
  br label %fixmerge605
fixmerge605:
  %t1876 = phi i64 [ %t1873, %fixfast603 ], [ %t1875, %fixslow604 ]
  %t1877 = or i64 %t1866, %t1876
  %t1878 = and i64 %t1877, 7
  %t1879 = icmp eq i64 %t1878, 0
  br i1 %t1879, label %fixfast606, label %fixslow607
fixfast606:
  %t1880 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t1866, i64 %t1876)
  %t1881 = extractvalue {i64, i1} %t1880, 0
  %t1882 = extractvalue {i64, i1} %t1880, 1
  br i1 %t1882, label %fixslow607, label %fixmerge608
fixslow607:
  %t1883 = call i64 @rt_add(i64 %t1866, i64 %t1876)
  br label %fixmerge608
fixmerge608:
  %t1884 = phi i64 [ %t1881, %fixfast606 ], [ %t1883, %fixslow607 ]
  %t1885 = load i64, ptr @"emit.internal:rd-digits"
  call void @rt_check_callable(i64 %t1885)
  %t1886 = and i64 %t1885, -8
  %t1887 = inttoptr i64 %t1886 to ptr
  %t1888 = load i64, ptr %t1887
  %t1889 = inttoptr i64 %t1888 to ptr
  %t1890 = musttail call fastcc i64 %t1889(i64 %t1885, i64 4, i64 %a0, i64 %t1857, i64 %a2, i64 %t1884, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1890
else596:
  ret i64 %a3
}

define fastcc i64 @"emit.internal:code:rd-digits-neg"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1894 = icmp eq i64 %argc, 4
  br i1 %t1894, label %argok610, label %arityerr609
arityerr609:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.129)
  unreachable
argok610:
  %t1895 = or i64 %a1, %a2
  %t1896 = and i64 %t1895, 7
  %t1897 = icmp eq i64 %t1896, 0
  br i1 %t1897, label %fixfast611, label %fixslow612
fixfast611:
  %t1898 = icmp slt i64 %a1, %a2
  %t1899 = select i1 %t1898, i64 257, i64 1
  br label %fixmerge613
fixslow612:
  %t1900 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge613
fixmerge613:
  %t1901 = phi i64 [ %t1899, %fixfast611 ], [ %t1900, %fixslow612 ]
  %t1902 = icmp ne i64 %t1901, 1
  br i1 %t1902, label %then614, label %else615
then614:
  %t1903 = or i64 %a1, 8
  %t1904 = and i64 %t1903, 7
  %t1905 = icmp eq i64 %t1904, 0
  br i1 %t1905, label %fixfast616, label %fixslow617
fixfast616:
  %t1906 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t1907 = extractvalue {i64, i1} %t1906, 0
  %t1908 = extractvalue {i64, i1} %t1906, 1
  br i1 %t1908, label %fixslow617, label %fixmerge618
fixslow617:
  %t1909 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge618
fixmerge618:
  %t1910 = phi i64 [ %t1907, %fixfast616 ], [ %t1909, %fixslow617 ]
  %t1911 = or i64 %a3, 80
  %t1912 = and i64 %t1911, 7
  %t1913 = icmp eq i64 %t1912, 0
  br i1 %t1913, label %fixfast619, label %fixslow620
fixfast619:
  %t1914 = ashr i64 %a3, 3
  %t1915 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1914, i64 80)
  %t1916 = extractvalue {i64, i1} %t1915, 0
  %t1917 = extractvalue {i64, i1} %t1915, 1
  br i1 %t1917, label %fixslow620, label %fixmerge621
fixslow620:
  %t1918 = call i64 @rt_mul(i64 %a3, i64 80)
  br label %fixmerge621
fixmerge621:
  %t1919 = phi i64 [ %t1916, %fixfast619 ], [ %t1918, %fixslow620 ]
  %t1920 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t1921 = call i64 @rt_char_to_integer(i64 %t1920)
  %t1922 = or i64 %t1921, 384
  %t1923 = and i64 %t1922, 7
  %t1924 = icmp eq i64 %t1923, 0
  br i1 %t1924, label %fixfast622, label %fixslow623
fixfast622:
  %t1925 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1921, i64 384)
  %t1926 = extractvalue {i64, i1} %t1925, 0
  %t1927 = extractvalue {i64, i1} %t1925, 1
  br i1 %t1927, label %fixslow623, label %fixmerge624
fixslow623:
  %t1928 = call i64 @rt_sub(i64 %t1921, i64 384)
  br label %fixmerge624
fixmerge624:
  %t1929 = phi i64 [ %t1926, %fixfast622 ], [ %t1928, %fixslow623 ]
  %t1930 = or i64 %t1919, %t1929
  %t1931 = and i64 %t1930, 7
  %t1932 = icmp eq i64 %t1931, 0
  br i1 %t1932, label %fixfast625, label %fixslow626
fixfast625:
  %t1933 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1919, i64 %t1929)
  %t1934 = extractvalue {i64, i1} %t1933, 0
  %t1935 = extractvalue {i64, i1} %t1933, 1
  br i1 %t1935, label %fixslow626, label %fixmerge627
fixslow626:
  %t1936 = call i64 @rt_sub(i64 %t1919, i64 %t1929)
  br label %fixmerge627
fixmerge627:
  %t1937 = phi i64 [ %t1934, %fixfast625 ], [ %t1936, %fixslow626 ]
  %t1938 = load i64, ptr @"emit.internal:rd-digits-neg"
  call void @rt_check_callable(i64 %t1938)
  %t1939 = and i64 %t1938, -8
  %t1940 = inttoptr i64 %t1939 to ptr
  %t1941 = load i64, ptr %t1940
  %t1942 = inttoptr i64 %t1941 to ptr
  %t1943 = musttail call fastcc i64 %t1942(i64 %t1938, i64 4, i64 %a0, i64 %t1910, i64 %a2, i64 %t1937, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1943
else615:
  ret i64 %a3
}

define fastcc i64 @"emit.internal:code:rd-parse-int"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1947 = icmp eq i64 %argc, 1
  br i1 %t1947, label %argok629, label %arityerr628
arityerr628:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.131)
  unreachable
argok629:
  %t1948 = call i64 @rt_string_length(i64 %a0)
  %t1949 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t1950 = call i64 @rt_char_to_integer(i64 %t1949)
  %t1951 = or i64 %t1950, 360
  %t1952 = and i64 %t1951, 7
  %t1953 = icmp eq i64 %t1952, 0
  br i1 %t1953, label %fixfast630, label %fixslow631
fixfast630:
  %t1954 = icmp eq i64 %t1950, 360
  %t1955 = select i1 %t1954, i64 257, i64 1
  br label %fixmerge632
fixslow631:
  %t1956 = call i64 @rt_num_eq(i64 %t1950, i64 360)
  br label %fixmerge632
fixmerge632:
  %t1957 = phi i64 [ %t1955, %fixfast630 ], [ %t1956, %fixslow631 ]
  %t1958 = icmp ne i64 %t1957, 1
  br i1 %t1958, label %then633, label %else634
then633:
  %t1959 = load i64, ptr @"emit.internal:rd-digits-neg"
  call void @rt_check_callable(i64 %t1959)
  %t1960 = and i64 %t1959, -8
  %t1961 = inttoptr i64 %t1960 to ptr
  %t1962 = load i64, ptr %t1961
  %t1963 = inttoptr i64 %t1962 to ptr
  %t1964 = musttail call fastcc i64 %t1963(i64 %t1959, i64 4, i64 %a0, i64 8, i64 %t1948, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1964
else634:
  %t1965 = or i64 %t1950, 344
  %t1966 = and i64 %t1965, 7
  %t1967 = icmp eq i64 %t1966, 0
  br i1 %t1967, label %fixfast635, label %fixslow636
fixfast635:
  %t1968 = icmp eq i64 %t1950, 344
  %t1969 = select i1 %t1968, i64 257, i64 1
  br label %fixmerge637
fixslow636:
  %t1970 = call i64 @rt_num_eq(i64 %t1950, i64 344)
  br label %fixmerge637
fixmerge637:
  %t1971 = phi i64 [ %t1969, %fixfast635 ], [ %t1970, %fixslow636 ]
  %t1972 = icmp ne i64 %t1971, 1
  br i1 %t1972, label %then638, label %else639
then638:
  %t1973 = load i64, ptr @"emit.internal:rd-digits"
  call void @rt_check_callable(i64 %t1973)
  %t1974 = and i64 %t1973, -8
  %t1975 = inttoptr i64 %t1974 to ptr
  %t1976 = load i64, ptr %t1975
  %t1977 = inttoptr i64 %t1976 to ptr
  %t1978 = musttail call fastcc i64 %t1977(i64 %t1973, i64 4, i64 %a0, i64 8, i64 %t1948, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1978
else639:
  %t1979 = load i64, ptr @"emit.internal:rd-digits"
  call void @rt_check_callable(i64 %t1979)
  %t1980 = and i64 %t1979, -8
  %t1981 = inttoptr i64 %t1980 to ptr
  %t1982 = load i64, ptr %t1981
  %t1983 = inttoptr i64 %t1982 to ptr
  %t1984 = musttail call fastcc i64 %t1983(i64 %t1979, i64 4, i64 %a0, i64 0, i64 %t1948, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1984
}

define fastcc i64 @"emit.internal:code:rd-dotchar?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1988 = icmp eq i64 %argc, 1
  br i1 %t1988, label %argok641, label %arityerr640
arityerr640:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.133)
  unreachable
argok641:
  %t1989 = call i64 @rt_char_to_integer(i64 %a0)
  %t1990 = or i64 %t1989, 368
  %t1991 = and i64 %t1990, 7
  %t1992 = icmp eq i64 %t1991, 0
  br i1 %t1992, label %fixfast642, label %fixslow643
fixfast642:
  %t1993 = icmp eq i64 %t1989, 368
  %t1994 = select i1 %t1993, i64 257, i64 1
  br label %fixmerge644
fixslow643:
  %t1995 = call i64 @rt_num_eq(i64 %t1989, i64 368)
  br label %fixmerge644
fixmerge644:
  %t1996 = phi i64 [ %t1994, %fixfast642 ], [ %t1995, %fixslow643 ]
  ret i64 %t1996
}

define fastcc i64 @"emit.internal:code:rd-exp-char?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2000 = icmp eq i64 %argc, 1
  br i1 %t2000, label %argok646, label %arityerr645
arityerr645:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.135)
  unreachable
argok646:
  %t2001 = call i64 @rt_char_to_integer(i64 %a0)
  %t2002 = or i64 %t2001, 808
  %t2003 = and i64 %t2002, 7
  %t2004 = icmp eq i64 %t2003, 0
  br i1 %t2004, label %fixfast647, label %fixslow648
fixfast647:
  %t2005 = icmp eq i64 %t2001, 808
  %t2006 = select i1 %t2005, i64 257, i64 1
  br label %fixmerge649
fixslow648:
  %t2007 = call i64 @rt_num_eq(i64 %t2001, i64 808)
  br label %fixmerge649
fixmerge649:
  %t2008 = phi i64 [ %t2006, %fixfast647 ], [ %t2007, %fixslow648 ]
  %t2009 = icmp ne i64 %t2008, 1
  br i1 %t2009, label %then650, label %else651
then650:
  ret i64 %t2008
else651:
  %t2010 = or i64 %t2001, 552
  %t2011 = and i64 %t2010, 7
  %t2012 = icmp eq i64 %t2011, 0
  br i1 %t2012, label %fixfast652, label %fixslow653
fixfast652:
  %t2013 = icmp eq i64 %t2001, 552
  %t2014 = select i1 %t2013, i64 257, i64 1
  br label %fixmerge654
fixslow653:
  %t2015 = call i64 @rt_num_eq(i64 %t2001, i64 552)
  br label %fixmerge654
fixmerge654:
  %t2016 = phi i64 [ %t2014, %fixfast652 ], [ %t2015, %fixslow653 ]
  ret i64 %t2016
}

define fastcc i64 @"emit.internal:code:rd-sign-char?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2020 = icmp eq i64 %argc, 1
  br i1 %t2020, label %argok656, label %arityerr655
arityerr655:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.137)
  unreachable
argok656:
  %t2021 = call i64 @rt_char_to_integer(i64 %a0)
  %t2022 = or i64 %t2021, 344
  %t2023 = and i64 %t2022, 7
  %t2024 = icmp eq i64 %t2023, 0
  br i1 %t2024, label %fixfast657, label %fixslow658
fixfast657:
  %t2025 = icmp eq i64 %t2021, 344
  %t2026 = select i1 %t2025, i64 257, i64 1
  br label %fixmerge659
fixslow658:
  %t2027 = call i64 @rt_num_eq(i64 %t2021, i64 344)
  br label %fixmerge659
fixmerge659:
  %t2028 = phi i64 [ %t2026, %fixfast657 ], [ %t2027, %fixslow658 ]
  %t2029 = icmp ne i64 %t2028, 1
  br i1 %t2029, label %then660, label %else661
then660:
  ret i64 %t2028
else661:
  %t2030 = or i64 %t2021, 360
  %t2031 = and i64 %t2030, 7
  %t2032 = icmp eq i64 %t2031, 0
  br i1 %t2032, label %fixfast662, label %fixslow663
fixfast662:
  %t2033 = icmp eq i64 %t2021, 360
  %t2034 = select i1 %t2033, i64 257, i64 1
  br label %fixmerge664
fixslow663:
  %t2035 = call i64 @rt_num_eq(i64 %t2021, i64 360)
  br label %fixmerge664
fixmerge664:
  %t2036 = phi i64 [ %t2034, %fixfast662 ], [ %t2035, %fixslow663 ]
  ret i64 %t2036
}

define fastcc i64 @"emit.internal:code:rd-scan-digits"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2040 = icmp eq i64 %argc, 3
  br i1 %t2040, label %argok666, label %arityerr665
arityerr665:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.139)
  unreachable
argok666:
  %t2041 = or i64 %a1, %a2
  %t2042 = and i64 %t2041, 7
  %t2043 = icmp eq i64 %t2042, 0
  br i1 %t2043, label %fixfast667, label %fixslow668
fixfast667:
  %t2044 = icmp slt i64 %a1, %a2
  %t2045 = select i1 %t2044, i64 257, i64 1
  br label %fixmerge669
fixslow668:
  %t2046 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge669
fixmerge669:
  %t2047 = phi i64 [ %t2045, %fixfast667 ], [ %t2046, %fixslow668 ]
  %t2048 = icmp ne i64 %t2047, 1
  br i1 %t2048, label %then670, label %else671
then670:
  %t2049 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t2050 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t2050)
  %t2051 = and i64 %t2050, -8
  %t2052 = inttoptr i64 %t2051 to ptr
  %t2053 = load i64, ptr %t2052
  %t2054 = inttoptr i64 %t2053 to ptr
  %t2055 = call fastcc i64%t2054(i64 %t2050, i64 1, i64 %t2049, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge672
else671:
  br label %merge672
merge672:
  %t2056 = phi i64 [ %t2055, %then670 ], [ 1, %else671 ]
  %t2057 = icmp ne i64 %t2056, 1
  br i1 %t2057, label %then673, label %else674
then673:
  %t2058 = or i64 %a1, 8
  %t2059 = and i64 %t2058, 7
  %t2060 = icmp eq i64 %t2059, 0
  br i1 %t2060, label %fixfast675, label %fixslow676
fixfast675:
  %t2061 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t2062 = extractvalue {i64, i1} %t2061, 0
  %t2063 = extractvalue {i64, i1} %t2061, 1
  br i1 %t2063, label %fixslow676, label %fixmerge677
fixslow676:
  %t2064 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge677
fixmerge677:
  %t2065 = phi i64 [ %t2062, %fixfast675 ], [ %t2064, %fixslow676 ]
  %t2066 = load i64, ptr @"emit.internal:rd-scan-digits"
  call void @rt_check_callable(i64 %t2066)
  %t2067 = and i64 %t2066, -8
  %t2068 = inttoptr i64 %t2067 to ptr
  %t2069 = load i64, ptr %t2068
  %t2070 = inttoptr i64 %t2069 to ptr
  %t2071 = musttail call fastcc i64 %t2070(i64 %t2066, i64 3, i64 %a0, i64 %t2065, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2071
else674:
  ret i64 %a1
}

define fastcc i64 @"emit.internal:code:rd-flonum?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2075 = icmp eq i64 %argc, 1
  br i1 %t2075, label %argok679, label %arityerr678
arityerr678:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.141)
  unreachable
argok679:
  %t2076 = call i64 @rt_string_length(i64 %a0)
  %t2077 = or i64 0, %t2076
  %t2078 = and i64 %t2077, 7
  %t2079 = icmp eq i64 %t2078, 0
  br i1 %t2079, label %fixfast680, label %fixslow681
fixfast680:
  %t2080 = icmp slt i64 0, %t2076
  %t2081 = select i1 %t2080, i64 257, i64 1
  br label %fixmerge682
fixslow681:
  %t2082 = call i64 @rt_lt(i64 0, i64 %t2076)
  br label %fixmerge682
fixmerge682:
  %t2083 = phi i64 [ %t2081, %fixfast680 ], [ %t2082, %fixslow681 ]
  %t2084 = icmp ne i64 %t2083, 1
  br i1 %t2084, label %then683, label %else684
then683:
  %t2085 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t2086 = load i64, ptr @"emit.internal:rd-sign-char?"
  call void @rt_check_callable(i64 %t2086)
  %t2087 = and i64 %t2086, -8
  %t2088 = inttoptr i64 %t2087 to ptr
  %t2089 = load i64, ptr %t2088
  %t2090 = inttoptr i64 %t2089 to ptr
  %t2091 = call fastcc i64%t2090(i64 %t2086, i64 1, i64 %t2085, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2092 = icmp ne i64 %t2091, 1
  br i1 %t2092, label %then685, label %else686
then685:
  br label %merge687
else686:
  br label %merge687
merge687:
  %t2093 = phi i64 [ 8, %then685 ], [ 0, %else686 ]
  %t2094 = load i64, ptr @"emit.internal:rd-scan-digits"
  call void @rt_check_callable(i64 %t2094)
  %t2095 = and i64 %t2094, -8
  %t2096 = inttoptr i64 %t2095 to ptr
  %t2097 = load i64, ptr %t2096
  %t2098 = inttoptr i64 %t2097 to ptr
  %t2099 = call fastcc i64%t2098(i64 %t2094, i64 3, i64 %a0, i64 %t2093, i64 %t2076, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2100 = or i64 %t2099, %t2076
  %t2101 = and i64 %t2100, 7
  %t2102 = icmp eq i64 %t2101, 0
  br i1 %t2102, label %fixfast688, label %fixslow689
fixfast688:
  %t2103 = icmp slt i64 %t2099, %t2076
  %t2104 = select i1 %t2103, i64 257, i64 1
  br label %fixmerge690
fixslow689:
  %t2105 = call i64 @rt_lt(i64 %t2099, i64 %t2076)
  br label %fixmerge690
fixmerge690:
  %t2106 = phi i64 [ %t2104, %fixfast688 ], [ %t2105, %fixslow689 ]
  %t2107 = icmp ne i64 %t2106, 1
  br i1 %t2107, label %then691, label %else692
then691:
  %t2108 = call i64 @rt_string_ref(i64 %a0, i64 %t2099)
  %t2109 = load i64, ptr @"emit.internal:rd-dotchar?"
  call void @rt_check_callable(i64 %t2109)
  %t2110 = and i64 %t2109, -8
  %t2111 = inttoptr i64 %t2110 to ptr
  %t2112 = load i64, ptr %t2111
  %t2113 = inttoptr i64 %t2112 to ptr
  %t2114 = call fastcc i64%t2113(i64 %t2109, i64 1, i64 %t2108, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge693
else692:
  br label %merge693
merge693:
  %t2115 = phi i64 [ %t2114, %then691 ], [ 1, %else692 ]
  %t2116 = icmp ne i64 %t2115, 1
  br i1 %t2116, label %then694, label %else695
then694:
  %t2117 = or i64 %t2099, 8
  %t2118 = and i64 %t2117, 7
  %t2119 = icmp eq i64 %t2118, 0
  br i1 %t2119, label %fixfast697, label %fixslow698
fixfast697:
  %t2120 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2099, i64 8)
  %t2121 = extractvalue {i64, i1} %t2120, 0
  %t2122 = extractvalue {i64, i1} %t2120, 1
  br i1 %t2122, label %fixslow698, label %fixmerge699
fixslow698:
  %t2123 = call i64 @rt_add(i64 %t2099, i64 8)
  br label %fixmerge699
fixmerge699:
  %t2124 = phi i64 [ %t2121, %fixfast697 ], [ %t2123, %fixslow698 ]
  br label %merge696
else695:
  br label %merge696
merge696:
  %t2125 = phi i64 [ %t2124, %fixmerge699 ], [ %t2099, %else695 ]
  %t2126 = or i64 %t2099, %t2125
  %t2127 = and i64 %t2126, 7
  %t2128 = icmp eq i64 %t2127, 0
  br i1 %t2128, label %fixfast700, label %fixslow701
fixfast700:
  %t2129 = icmp slt i64 %t2099, %t2125
  %t2130 = select i1 %t2129, i64 257, i64 1
  br label %fixmerge702
fixslow701:
  %t2131 = call i64 @rt_lt(i64 %t2099, i64 %t2125)
  br label %fixmerge702
fixmerge702:
  %t2132 = phi i64 [ %t2130, %fixfast700 ], [ %t2131, %fixslow701 ]
  %t2133 = load i64, ptr @"emit.internal:rd-scan-digits"
  call void @rt_check_callable(i64 %t2133)
  %t2134 = and i64 %t2133, -8
  %t2135 = inttoptr i64 %t2134 to ptr
  %t2136 = load i64, ptr %t2135
  %t2137 = inttoptr i64 %t2136 to ptr
  %t2138 = call fastcc i64%t2137(i64 %t2133, i64 3, i64 %a0, i64 %t2125, i64 %t2076, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2139 = or i64 %t2093, %t2099
  %t2140 = and i64 %t2139, 7
  %t2141 = icmp eq i64 %t2140, 0
  br i1 %t2141, label %fixfast703, label %fixslow704
fixfast703:
  %t2142 = icmp slt i64 %t2093, %t2099
  %t2143 = select i1 %t2142, i64 257, i64 1
  br label %fixmerge705
fixslow704:
  %t2144 = call i64 @rt_lt(i64 %t2093, i64 %t2099)
  br label %fixmerge705
fixmerge705:
  %t2145 = phi i64 [ %t2143, %fixfast703 ], [ %t2144, %fixslow704 ]
  %t2146 = icmp ne i64 %t2145, 1
  br i1 %t2146, label %then706, label %else707
then706:
  br label %merge708
else707:
  %t2147 = or i64 %t2125, %t2138
  %t2148 = and i64 %t2147, 7
  %t2149 = icmp eq i64 %t2148, 0
  br i1 %t2149, label %fixfast709, label %fixslow710
fixfast709:
  %t2150 = icmp slt i64 %t2125, %t2138
  %t2151 = select i1 %t2150, i64 257, i64 1
  br label %fixmerge711
fixslow710:
  %t2152 = call i64 @rt_lt(i64 %t2125, i64 %t2138)
  br label %fixmerge711
fixmerge711:
  %t2153 = phi i64 [ %t2151, %fixfast709 ], [ %t2152, %fixslow710 ]
  br label %merge708
merge708:
  %t2154 = phi i64 [ %t2145, %then706 ], [ %t2153, %fixmerge711 ]
  %t2155 = icmp ne i64 %t2154, 1
  br i1 %t2155, label %then712, label %else713
then712:
  %t2156 = or i64 %t2138, %t2076
  %t2157 = and i64 %t2156, 7
  %t2158 = icmp eq i64 %t2157, 0
  br i1 %t2158, label %fixfast714, label %fixslow715
fixfast714:
  %t2159 = icmp slt i64 %t2138, %t2076
  %t2160 = select i1 %t2159, i64 257, i64 1
  br label %fixmerge716
fixslow715:
  %t2161 = call i64 @rt_lt(i64 %t2138, i64 %t2076)
  br label %fixmerge716
fixmerge716:
  %t2162 = phi i64 [ %t2160, %fixfast714 ], [ %t2161, %fixslow715 ]
  %t2163 = icmp ne i64 %t2162, 1
  br i1 %t2163, label %then717, label %else718
then717:
  %t2164 = call i64 @rt_string_ref(i64 %a0, i64 %t2138)
  %t2165 = load i64, ptr @"emit.internal:rd-exp-char?"
  call void @rt_check_callable(i64 %t2165)
  %t2166 = and i64 %t2165, -8
  %t2167 = inttoptr i64 %t2166 to ptr
  %t2168 = load i64, ptr %t2167
  %t2169 = inttoptr i64 %t2168 to ptr
  %t2170 = call fastcc i64%t2169(i64 %t2165, i64 1, i64 %t2164, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge719
else718:
  br label %merge719
merge719:
  %t2171 = phi i64 [ %t2170, %then717 ], [ 1, %else718 ]
  %t2172 = icmp ne i64 %t2171, 1
  br i1 %t2172, label %then720, label %else721
then720:
  %t2173 = or i64 %t2138, 8
  %t2174 = and i64 %t2173, 7
  %t2175 = icmp eq i64 %t2174, 0
  br i1 %t2175, label %fixfast723, label %fixslow724
fixfast723:
  %t2176 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2138, i64 8)
  %t2177 = extractvalue {i64, i1} %t2176, 0
  %t2178 = extractvalue {i64, i1} %t2176, 1
  br i1 %t2178, label %fixslow724, label %fixmerge725
fixslow724:
  %t2179 = call i64 @rt_add(i64 %t2138, i64 8)
  br label %fixmerge725
fixmerge725:
  %t2180 = phi i64 [ %t2177, %fixfast723 ], [ %t2179, %fixslow724 ]
  %t2181 = or i64 %t2180, %t2076
  %t2182 = and i64 %t2181, 7
  %t2183 = icmp eq i64 %t2182, 0
  br i1 %t2183, label %fixfast726, label %fixslow727
fixfast726:
  %t2184 = icmp slt i64 %t2180, %t2076
  %t2185 = select i1 %t2184, i64 257, i64 1
  br label %fixmerge728
fixslow727:
  %t2186 = call i64 @rt_lt(i64 %t2180, i64 %t2076)
  br label %fixmerge728
fixmerge728:
  %t2187 = phi i64 [ %t2185, %fixfast726 ], [ %t2186, %fixslow727 ]
  %t2188 = icmp ne i64 %t2187, 1
  br i1 %t2188, label %then729, label %else730
then729:
  %t2189 = or i64 %t2138, 8
  %t2190 = and i64 %t2189, 7
  %t2191 = icmp eq i64 %t2190, 0
  br i1 %t2191, label %fixfast732, label %fixslow733
fixfast732:
  %t2192 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2138, i64 8)
  %t2193 = extractvalue {i64, i1} %t2192, 0
  %t2194 = extractvalue {i64, i1} %t2192, 1
  br i1 %t2194, label %fixslow733, label %fixmerge734
fixslow733:
  %t2195 = call i64 @rt_add(i64 %t2138, i64 8)
  br label %fixmerge734
fixmerge734:
  %t2196 = phi i64 [ %t2193, %fixfast732 ], [ %t2195, %fixslow733 ]
  %t2197 = call i64 @rt_string_ref(i64 %a0, i64 %t2196)
  %t2198 = load i64, ptr @"emit.internal:rd-sign-char?"
  call void @rt_check_callable(i64 %t2198)
  %t2199 = and i64 %t2198, -8
  %t2200 = inttoptr i64 %t2199 to ptr
  %t2201 = load i64, ptr %t2200
  %t2202 = inttoptr i64 %t2201 to ptr
  %t2203 = call fastcc i64%t2202(i64 %t2198, i64 1, i64 %t2197, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge731
else730:
  br label %merge731
merge731:
  %t2204 = phi i64 [ %t2203, %fixmerge734 ], [ 1, %else730 ]
  %t2205 = icmp ne i64 %t2204, 1
  br i1 %t2205, label %then735, label %else736
then735:
  %t2206 = or i64 %t2138, 16
  %t2207 = and i64 %t2206, 7
  %t2208 = icmp eq i64 %t2207, 0
  br i1 %t2208, label %fixfast738, label %fixslow739
fixfast738:
  %t2209 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2138, i64 16)
  %t2210 = extractvalue {i64, i1} %t2209, 0
  %t2211 = extractvalue {i64, i1} %t2209, 1
  br i1 %t2211, label %fixslow739, label %fixmerge740
fixslow739:
  %t2212 = call i64 @rt_add(i64 %t2138, i64 16)
  br label %fixmerge740
fixmerge740:
  %t2213 = phi i64 [ %t2210, %fixfast738 ], [ %t2212, %fixslow739 ]
  br label %merge737
else736:
  %t2214 = or i64 %t2138, 8
  %t2215 = and i64 %t2214, 7
  %t2216 = icmp eq i64 %t2215, 0
  br i1 %t2216, label %fixfast741, label %fixslow742
fixfast741:
  %t2217 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2138, i64 8)
  %t2218 = extractvalue {i64, i1} %t2217, 0
  %t2219 = extractvalue {i64, i1} %t2217, 1
  br i1 %t2219, label %fixslow742, label %fixmerge743
fixslow742:
  %t2220 = call i64 @rt_add(i64 %t2138, i64 8)
  br label %fixmerge743
fixmerge743:
  %t2221 = phi i64 [ %t2218, %fixfast741 ], [ %t2220, %fixslow742 ]
  br label %merge737
merge737:
  %t2222 = phi i64 [ %t2213, %fixmerge740 ], [ %t2221, %fixmerge743 ]
  %t2223 = load i64, ptr @"emit.internal:rd-scan-digits"
  call void @rt_check_callable(i64 %t2223)
  %t2224 = and i64 %t2223, -8
  %t2225 = inttoptr i64 %t2224 to ptr
  %t2226 = load i64, ptr %t2225
  %t2227 = inttoptr i64 %t2226 to ptr
  %t2228 = call fastcc i64%t2227(i64 %t2223, i64 3, i64 %a0, i64 %t2222, i64 %t2076, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2229 = or i64 %t2222, %t2228
  %t2230 = and i64 %t2229, 7
  %t2231 = icmp eq i64 %t2230, 0
  br i1 %t2231, label %fixfast744, label %fixslow745
fixfast744:
  %t2232 = icmp slt i64 %t2222, %t2228
  %t2233 = select i1 %t2232, i64 257, i64 1
  br label %fixmerge746
fixslow745:
  %t2234 = call i64 @rt_lt(i64 %t2222, i64 %t2228)
  br label %fixmerge746
fixmerge746:
  %t2235 = phi i64 [ %t2233, %fixfast744 ], [ %t2234, %fixslow745 ]
  %t2236 = icmp ne i64 %t2235, 1
  br i1 %t2236, label %then747, label %else748
then747:
  br label %merge749
else748:
  br label %merge749
merge749:
  %t2237 = phi i64 [ %t2228, %then747 ], [ -8, %else748 ]
  br label %merge722
else721:
  br label %merge722
merge722:
  %t2238 = phi i64 [ %t2237, %merge749 ], [ %t2138, %else721 ]
  %t2239 = or i64 -8, %t2238
  %t2240 = and i64 %t2239, 7
  %t2241 = icmp eq i64 %t2240, 0
  br i1 %t2241, label %fixfast750, label %fixslow751
fixfast750:
  %t2242 = icmp slt i64 -8, %t2238
  %t2243 = select i1 %t2242, i64 257, i64 1
  br label %fixmerge752
fixslow751:
  %t2244 = call i64 @rt_lt(i64 -8, i64 %t2238)
  br label %fixmerge752
fixmerge752:
  %t2245 = phi i64 [ %t2243, %fixfast750 ], [ %t2244, %fixslow751 ]
  %t2246 = icmp ne i64 %t2245, 1
  br i1 %t2246, label %then753, label %else754
then753:
  %t2247 = or i64 %t2238, %t2076
  %t2248 = and i64 %t2247, 7
  %t2249 = icmp eq i64 %t2248, 0
  br i1 %t2249, label %fixfast755, label %fixslow756
fixfast755:
  %t2250 = icmp eq i64 %t2238, %t2076
  %t2251 = select i1 %t2250, i64 257, i64 1
  br label %fixmerge757
fixslow756:
  %t2252 = call i64 @rt_num_eq(i64 %t2238, i64 %t2076)
  br label %fixmerge757
fixmerge757:
  %t2253 = phi i64 [ %t2251, %fixfast755 ], [ %t2252, %fixslow756 ]
  %t2254 = icmp ne i64 %t2253, 1
  br i1 %t2254, label %then758, label %else759
then758:
  %t2255 = icmp ne i64 %t2132, 1
  br i1 %t2255, label %then760, label %else761
then760:
  ret i64 %t2132
else761:
  %t2256 = or i64 %t2138, %t2238
  %t2257 = and i64 %t2256, 7
  %t2258 = icmp eq i64 %t2257, 0
  br i1 %t2258, label %fixfast762, label %fixslow763
fixfast762:
  %t2259 = icmp slt i64 %t2138, %t2238
  %t2260 = select i1 %t2259, i64 257, i64 1
  br label %fixmerge764
fixslow763:
  %t2261 = call i64 @rt_lt(i64 %t2138, i64 %t2238)
  br label %fixmerge764
fixmerge764:
  %t2262 = phi i64 [ %t2260, %fixfast762 ], [ %t2261, %fixslow763 ]
  ret i64 %t2262
else759:
  ret i64 1
else754:
  ret i64 1
else713:
  ret i64 1
else684:
  ret i64 1
}

define fastcc i64 @"emit.internal:code_876"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2266 = icmp eq i64 %argc, 1
  br i1 %t2266, label %argok766, label %arityerr765
arityerr765:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.143)
  unreachable
argok766:
  %t2267 = and i64 %self, -8
  %t2268 = inttoptr i64 %t2267 to ptr
  %t2269 = getelementptr i64, ptr %t2268, i64 1
  %t2270 = load i64, ptr %t2269
  %t2271 = or i64 %a0, %t2270
  %t2272 = and i64 %t2271, 7
  %t2273 = icmp eq i64 %t2272, 0
  br i1 %t2273, label %fixfast767, label %fixslow768
fixfast767:
  %t2274 = icmp slt i64 %a0, %t2270
  %t2275 = select i1 %t2274, i64 257, i64 1
  br label %fixmerge769
fixslow768:
  %t2276 = call i64 @rt_lt(i64 %a0, i64 %t2270)
  br label %fixmerge769
fixmerge769:
  %t2277 = phi i64 [ %t2275, %fixfast767 ], [ %t2276, %fixslow768 ]
  %t2278 = icmp ne i64 %t2277, 1
  br i1 %t2278, label %then770, label %else771
then770:
  %t2279 = and i64 %self, -8
  %t2280 = inttoptr i64 %t2279 to ptr
  %t2281 = getelementptr i64, ptr %t2280, i64 2
  %t2282 = load i64, ptr %t2281
  %t2283 = call i64 @rt_string_ref(i64 %t2282, i64 %a0)
  %t2284 = load i64, ptr @"emit.internal:rd-fold-char"
  call void @rt_check_callable(i64 %t2284)
  %t2285 = and i64 %t2284, -8
  %t2286 = inttoptr i64 %t2285 to ptr
  %t2287 = load i64, ptr %t2286
  %t2288 = inttoptr i64 %t2287 to ptr
  %t2289 = call fastcc i64%t2288(i64 %t2284, i64 1, i64 %t2283, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2290 = call i64 @rt_char_to_integer(i64 %t2289)
  %t2291 = and i64 %self, -8
  %t2292 = inttoptr i64 %t2291 to ptr
  %t2293 = getelementptr i64, ptr %t2292, i64 3
  %t2294 = load i64, ptr %t2293
  %t2295 = call i64 @rt_string_ref(i64 %t2294, i64 %a0)
  %t2296 = call i64 @rt_char_to_integer(i64 %t2295)
  %t2297 = or i64 %t2290, %t2296
  %t2298 = and i64 %t2297, 7
  %t2299 = icmp eq i64 %t2298, 0
  br i1 %t2299, label %fixfast772, label %fixslow773
fixfast772:
  %t2300 = icmp eq i64 %t2290, %t2296
  %t2301 = select i1 %t2300, i64 257, i64 1
  br label %fixmerge774
fixslow773:
  %t2302 = call i64 @rt_num_eq(i64 %t2290, i64 %t2296)
  br label %fixmerge774
fixmerge774:
  %t2303 = phi i64 [ %t2301, %fixfast772 ], [ %t2302, %fixslow773 ]
  %t2304 = icmp ne i64 %t2303, 1
  br i1 %t2304, label %then775, label %else776
then775:
  %t2305 = or i64 %a0, 8
  %t2306 = and i64 %t2305, 7
  %t2307 = icmp eq i64 %t2306, 0
  br i1 %t2307, label %fixfast777, label %fixslow778
fixfast777:
  %t2308 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t2309 = extractvalue {i64, i1} %t2308, 0
  %t2310 = extractvalue {i64, i1} %t2308, 1
  br i1 %t2310, label %fixslow778, label %fixmerge779
fixslow778:
  %t2311 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge779
fixmerge779:
  %t2312 = phi i64 [ %t2309, %fixfast777 ], [ %t2311, %fixslow778 ]
  %t2313 = musttail call fastcc i64 @"emit.internal:code_876"(i64 %self, i64 1, i64 %t2312, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2313
else776:
  ret i64 1
else771:
  ret i64 257
}

define fastcc i64 @"emit.internal:code:rd-ci=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2314 = icmp eq i64 %argc, 2
  br i1 %t2314, label %argok781, label %arityerr780
arityerr780:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.145)
  unreachable
argok781:
  %t2315 = call i64 @rt_string_length(i64 %a0)
  %t2316 = call i64 @rt_string_length(i64 %a1)
  %t2317 = or i64 %t2315, %t2316
  %t2318 = and i64 %t2317, 7
  %t2319 = icmp eq i64 %t2318, 0
  br i1 %t2319, label %fixfast782, label %fixslow783
fixfast782:
  %t2320 = icmp eq i64 %t2315, %t2316
  %t2321 = select i1 %t2320, i64 257, i64 1
  br label %fixmerge784
fixslow783:
  %t2322 = call i64 @rt_num_eq(i64 %t2315, i64 %t2316)
  br label %fixmerge784
fixmerge784:
  %t2323 = phi i64 [ %t2321, %fixfast782 ], [ %t2322, %fixslow783 ]
  %t2324 = icmp ne i64 %t2323, 1
  br i1 %t2324, label %then785, label %else786
then785:
  %t2325 = call ptr @rt_alloc_words(i64 5)
  %t2326 = ptrtoint ptr %t2325 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_876" to i64), ptr %t2325
  %t2327 = or i64 %t2326, 4
  %t2328 = getelementptr i64, ptr %t2325, i64 1
  store i64 %t2315, ptr %t2328
  %t2329 = getelementptr i64, ptr %t2325, i64 2
  store i64 %a0, ptr %t2329
  %t2330 = getelementptr i64, ptr %t2325, i64 3
  store i64 %a1, ptr %t2330
  %t2331 = getelementptr i64, ptr %t2325, i64 4
  store i64 %t2327, ptr %t2331
  %t2332 = musttail call fastcc i64 @"emit.internal:code_876"(i64 %t2327, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2332
else786:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-nonfinite"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2336 = icmp eq i64 %argc, 1
  br i1 %t2336, label %argok788, label %arityerr787
arityerr787:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.147)
  unreachable
argok788:
  %t2337 = ptrtoint ptr @.str.obj.149 to i64
  %t2338 = or i64 %t2337, 7
  %t2339 = load i64, ptr @"emit.internal:rd-ci=?"
  call void @rt_check_callable(i64 %t2339)
  %t2340 = and i64 %t2339, -8
  %t2341 = inttoptr i64 %t2340 to ptr
  %t2342 = load i64, ptr %t2341
  %t2343 = inttoptr i64 %t2342 to ptr
  %t2344 = call fastcc i64%t2343(i64 %t2339, i64 2, i64 %a0, i64 %t2338, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2345 = icmp ne i64 %t2344, 1
  br i1 %t2345, label %then789, label %else790
then789:
  %t2346 = ptrtoint ptr @.str.obj.151 to i64
  %t2347 = or i64 %t2346, 7
  %t2348 = call i64 @rt_string_to_flonum(i64 %t2347)
  ret i64 %t2348
else790:
  %t2349 = ptrtoint ptr @.str.obj.153 to i64
  %t2350 = or i64 %t2349, 7
  %t2351 = load i64, ptr @"emit.internal:rd-ci=?"
  call void @rt_check_callable(i64 %t2351)
  %t2352 = and i64 %t2351, -8
  %t2353 = inttoptr i64 %t2352 to ptr
  %t2354 = load i64, ptr %t2353
  %t2355 = inttoptr i64 %t2354 to ptr
  %t2356 = call fastcc i64%t2355(i64 %t2351, i64 2, i64 %a0, i64 %t2350, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2357 = icmp ne i64 %t2356, 1
  br i1 %t2357, label %then791, label %else792
then791:
  %t2358 = ptrtoint ptr @.str.obj.155 to i64
  %t2359 = or i64 %t2358, 7
  %t2360 = call i64 @rt_string_to_flonum(i64 %t2359)
  ret i64 %t2360
else792:
  %t2361 = ptrtoint ptr @.str.obj.157 to i64
  %t2362 = or i64 %t2361, 7
  %t2363 = load i64, ptr @"emit.internal:rd-ci=?"
  call void @rt_check_callable(i64 %t2363)
  %t2364 = and i64 %t2363, -8
  %t2365 = inttoptr i64 %t2364 to ptr
  %t2366 = load i64, ptr %t2365
  %t2367 = inttoptr i64 %t2366 to ptr
  %t2368 = call fastcc i64%t2367(i64 %t2363, i64 2, i64 %a0, i64 %t2362, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2369 = icmp ne i64 %t2368, 1
  br i1 %t2369, label %then793, label %else794
then793:
  %t2370 = ptrtoint ptr @.str.obj.159 to i64
  %t2371 = or i64 %t2370, 7
  %t2372 = call i64 @rt_string_to_flonum(i64 %t2371)
  ret i64 %t2372
else794:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-radix-letter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2376 = icmp eq i64 %argc, 1
  br i1 %t2376, label %argok796, label %arityerr795
arityerr795:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.161)
  unreachable
argok796:
  %t2377 = call i64 @rt_char_to_integer(i64 %a0)
  %t2378 = or i64 %t2377, 784
  %t2379 = and i64 %t2378, 7
  %t2380 = icmp eq i64 %t2379, 0
  br i1 %t2380, label %fixfast797, label %fixslow798
fixfast797:
  %t2381 = icmp eq i64 %t2377, 784
  %t2382 = select i1 %t2381, i64 257, i64 1
  br label %fixmerge799
fixslow798:
  %t2383 = call i64 @rt_num_eq(i64 %t2377, i64 784)
  br label %fixmerge799
fixmerge799:
  %t2384 = phi i64 [ %t2382, %fixfast797 ], [ %t2383, %fixslow798 ]
  %t2385 = icmp ne i64 %t2384, 1
  br i1 %t2385, label %then800, label %else801
then800:
  br label %merge802
else801:
  %t2386 = or i64 %t2377, 528
  %t2387 = and i64 %t2386, 7
  %t2388 = icmp eq i64 %t2387, 0
  br i1 %t2388, label %fixfast803, label %fixslow804
fixfast803:
  %t2389 = icmp eq i64 %t2377, 528
  %t2390 = select i1 %t2389, i64 257, i64 1
  br label %fixmerge805
fixslow804:
  %t2391 = call i64 @rt_num_eq(i64 %t2377, i64 528)
  br label %fixmerge805
fixmerge805:
  %t2392 = phi i64 [ %t2390, %fixfast803 ], [ %t2391, %fixslow804 ]
  br label %merge802
merge802:
  %t2393 = phi i64 [ %t2384, %then800 ], [ %t2392, %fixmerge805 ]
  %t2394 = icmp ne i64 %t2393, 1
  br i1 %t2394, label %then806, label %else807
then806:
  ret i64 16
else807:
  %t2395 = or i64 %t2377, 888
  %t2396 = and i64 %t2395, 7
  %t2397 = icmp eq i64 %t2396, 0
  br i1 %t2397, label %fixfast808, label %fixslow809
fixfast808:
  %t2398 = icmp eq i64 %t2377, 888
  %t2399 = select i1 %t2398, i64 257, i64 1
  br label %fixmerge810
fixslow809:
  %t2400 = call i64 @rt_num_eq(i64 %t2377, i64 888)
  br label %fixmerge810
fixmerge810:
  %t2401 = phi i64 [ %t2399, %fixfast808 ], [ %t2400, %fixslow809 ]
  %t2402 = icmp ne i64 %t2401, 1
  br i1 %t2402, label %then811, label %else812
then811:
  br label %merge813
else812:
  %t2403 = or i64 %t2377, 632
  %t2404 = and i64 %t2403, 7
  %t2405 = icmp eq i64 %t2404, 0
  br i1 %t2405, label %fixfast814, label %fixslow815
fixfast814:
  %t2406 = icmp eq i64 %t2377, 632
  %t2407 = select i1 %t2406, i64 257, i64 1
  br label %fixmerge816
fixslow815:
  %t2408 = call i64 @rt_num_eq(i64 %t2377, i64 632)
  br label %fixmerge816
fixmerge816:
  %t2409 = phi i64 [ %t2407, %fixfast814 ], [ %t2408, %fixslow815 ]
  br label %merge813
merge813:
  %t2410 = phi i64 [ %t2401, %then811 ], [ %t2409, %fixmerge816 ]
  %t2411 = icmp ne i64 %t2410, 1
  br i1 %t2411, label %then817, label %else818
then817:
  ret i64 64
else818:
  %t2412 = or i64 %t2377, 800
  %t2413 = and i64 %t2412, 7
  %t2414 = icmp eq i64 %t2413, 0
  br i1 %t2414, label %fixfast819, label %fixslow820
fixfast819:
  %t2415 = icmp eq i64 %t2377, 800
  %t2416 = select i1 %t2415, i64 257, i64 1
  br label %fixmerge821
fixslow820:
  %t2417 = call i64 @rt_num_eq(i64 %t2377, i64 800)
  br label %fixmerge821
fixmerge821:
  %t2418 = phi i64 [ %t2416, %fixfast819 ], [ %t2417, %fixslow820 ]
  %t2419 = icmp ne i64 %t2418, 1
  br i1 %t2419, label %then822, label %else823
then822:
  br label %merge824
else823:
  %t2420 = or i64 %t2377, 544
  %t2421 = and i64 %t2420, 7
  %t2422 = icmp eq i64 %t2421, 0
  br i1 %t2422, label %fixfast825, label %fixslow826
fixfast825:
  %t2423 = icmp eq i64 %t2377, 544
  %t2424 = select i1 %t2423, i64 257, i64 1
  br label %fixmerge827
fixslow826:
  %t2425 = call i64 @rt_num_eq(i64 %t2377, i64 544)
  br label %fixmerge827
fixmerge827:
  %t2426 = phi i64 [ %t2424, %fixfast825 ], [ %t2425, %fixslow826 ]
  br label %merge824
merge824:
  %t2427 = phi i64 [ %t2418, %then822 ], [ %t2426, %fixmerge827 ]
  %t2428 = icmp ne i64 %t2427, 1
  br i1 %t2428, label %then828, label %else829
then828:
  ret i64 80
else829:
  %t2429 = or i64 %t2377, 960
  %t2430 = and i64 %t2429, 7
  %t2431 = icmp eq i64 %t2430, 0
  br i1 %t2431, label %fixfast830, label %fixslow831
fixfast830:
  %t2432 = icmp eq i64 %t2377, 960
  %t2433 = select i1 %t2432, i64 257, i64 1
  br label %fixmerge832
fixslow831:
  %t2434 = call i64 @rt_num_eq(i64 %t2377, i64 960)
  br label %fixmerge832
fixmerge832:
  %t2435 = phi i64 [ %t2433, %fixfast830 ], [ %t2434, %fixslow831 ]
  %t2436 = icmp ne i64 %t2435, 1
  br i1 %t2436, label %then833, label %else834
then833:
  br label %merge835
else834:
  %t2437 = or i64 %t2377, 704
  %t2438 = and i64 %t2437, 7
  %t2439 = icmp eq i64 %t2438, 0
  br i1 %t2439, label %fixfast836, label %fixslow837
fixfast836:
  %t2440 = icmp eq i64 %t2377, 704
  %t2441 = select i1 %t2440, i64 257, i64 1
  br label %fixmerge838
fixslow837:
  %t2442 = call i64 @rt_num_eq(i64 %t2377, i64 704)
  br label %fixmerge838
fixmerge838:
  %t2443 = phi i64 [ %t2441, %fixfast836 ], [ %t2442, %fixslow837 ]
  br label %merge835
merge835:
  %t2444 = phi i64 [ %t2435, %then833 ], [ %t2443, %fixmerge838 ]
  %t2445 = icmp ne i64 %t2444, 1
  br i1 %t2445, label %then839, label %else840
then839:
  ret i64 128
else840:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-exactness-letter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2449 = icmp eq i64 %argc, 1
  br i1 %t2449, label %argok842, label %arityerr841
arityerr841:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.163)
  unreachable
argok842:
  %t2450 = call i64 @rt_char_to_integer(i64 %a0)
  %t2451 = or i64 %t2450, 808
  %t2452 = and i64 %t2451, 7
  %t2453 = icmp eq i64 %t2452, 0
  br i1 %t2453, label %fixfast843, label %fixslow844
fixfast843:
  %t2454 = icmp eq i64 %t2450, 808
  %t2455 = select i1 %t2454, i64 257, i64 1
  br label %fixmerge845
fixslow844:
  %t2456 = call i64 @rt_num_eq(i64 %t2450, i64 808)
  br label %fixmerge845
fixmerge845:
  %t2457 = phi i64 [ %t2455, %fixfast843 ], [ %t2456, %fixslow844 ]
  %t2458 = icmp ne i64 %t2457, 1
  br i1 %t2458, label %then846, label %else847
then846:
  br label %merge848
else847:
  %t2459 = or i64 %t2450, 552
  %t2460 = and i64 %t2459, 7
  %t2461 = icmp eq i64 %t2460, 0
  br i1 %t2461, label %fixfast849, label %fixslow850
fixfast849:
  %t2462 = icmp eq i64 %t2450, 552
  %t2463 = select i1 %t2462, i64 257, i64 1
  br label %fixmerge851
fixslow850:
  %t2464 = call i64 @rt_num_eq(i64 %t2450, i64 552)
  br label %fixmerge851
fixmerge851:
  %t2465 = phi i64 [ %t2463, %fixfast849 ], [ %t2464, %fixslow850 ]
  br label %merge848
merge848:
  %t2466 = phi i64 [ %t2457, %then846 ], [ %t2465, %fixmerge851 ]
  %t2467 = icmp ne i64 %t2466, 1
  br i1 %t2467, label %then852, label %else853
then852:
  ret i64 8
else853:
  %t2468 = or i64 %t2450, 840
  %t2469 = and i64 %t2468, 7
  %t2470 = icmp eq i64 %t2469, 0
  br i1 %t2470, label %fixfast854, label %fixslow855
fixfast854:
  %t2471 = icmp eq i64 %t2450, 840
  %t2472 = select i1 %t2471, i64 257, i64 1
  br label %fixmerge856
fixslow855:
  %t2473 = call i64 @rt_num_eq(i64 %t2450, i64 840)
  br label %fixmerge856
fixmerge856:
  %t2474 = phi i64 [ %t2472, %fixfast854 ], [ %t2473, %fixslow855 ]
  %t2475 = icmp ne i64 %t2474, 1
  br i1 %t2475, label %then857, label %else858
then857:
  br label %merge859
else858:
  %t2476 = or i64 %t2450, 584
  %t2477 = and i64 %t2476, 7
  %t2478 = icmp eq i64 %t2477, 0
  br i1 %t2478, label %fixfast860, label %fixslow861
fixfast860:
  %t2479 = icmp eq i64 %t2450, 584
  %t2480 = select i1 %t2479, i64 257, i64 1
  br label %fixmerge862
fixslow861:
  %t2481 = call i64 @rt_num_eq(i64 %t2450, i64 584)
  br label %fixmerge862
fixmerge862:
  %t2482 = phi i64 [ %t2480, %fixfast860 ], [ %t2481, %fixslow861 ]
  br label %merge859
merge859:
  %t2483 = phi i64 [ %t2474, %then857 ], [ %t2482, %fixmerge862 ]
  %t2484 = icmp ne i64 %t2483, 1
  br i1 %t2484, label %then863, label %else864
then863:
  ret i64 16
else864:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-scan-prefixes"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2488 = icmp eq i64 %argc, 5
  br i1 %t2488, label %argok866, label %arityerr865
arityerr865:
  call void @rt_arity_error(i64 5, i64 %argc, ptr @.proc.165)
  unreachable
argok866:
  %t2489 = or i64 %a2, %a1
  %t2490 = and i64 %t2489, 7
  %t2491 = icmp eq i64 %t2490, 0
  br i1 %t2491, label %fixfast867, label %fixslow868
fixfast867:
  %t2492 = icmp slt i64 %a2, %a1
  %t2493 = select i1 %t2492, i64 257, i64 1
  br label %fixmerge869
fixslow868:
  %t2494 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge869
fixmerge869:
  %t2495 = phi i64 [ %t2493, %fixfast867 ], [ %t2494, %fixslow868 ]
  %t2496 = icmp ne i64 %t2495, 1
  br i1 %t2496, label %then870, label %else871
then870:
  %t2497 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t2498 = call i64 @rt_char_to_integer(i64 %t2497)
  %t2499 = or i64 %t2498, 280
  %t2500 = and i64 %t2499, 7
  %t2501 = icmp eq i64 %t2500, 0
  br i1 %t2501, label %fixfast873, label %fixslow874
fixfast873:
  %t2502 = icmp eq i64 %t2498, 280
  %t2503 = select i1 %t2502, i64 257, i64 1
  br label %fixmerge875
fixslow874:
  %t2504 = call i64 @rt_num_eq(i64 %t2498, i64 280)
  br label %fixmerge875
fixmerge875:
  %t2505 = phi i64 [ %t2503, %fixfast873 ], [ %t2504, %fixslow874 ]
  br label %merge872
else871:
  br label %merge872
merge872:
  %t2506 = phi i64 [ %t2505, %fixmerge875 ], [ 1, %else871 ]
  %t2507 = icmp ne i64 %t2506, 1
  br i1 %t2507, label %then876, label %else877
then876:
  %t2508 = or i64 %a2, 8
  %t2509 = and i64 %t2508, 7
  %t2510 = icmp eq i64 %t2509, 0
  br i1 %t2510, label %fixfast878, label %fixslow879
fixfast878:
  %t2511 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2512 = extractvalue {i64, i1} %t2511, 0
  %t2513 = extractvalue {i64, i1} %t2511, 1
  br i1 %t2513, label %fixslow879, label %fixmerge880
fixslow879:
  %t2514 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge880
fixmerge880:
  %t2515 = phi i64 [ %t2512, %fixfast878 ], [ %t2514, %fixslow879 ]
  %t2516 = or i64 %t2515, %a1
  %t2517 = and i64 %t2516, 7
  %t2518 = icmp eq i64 %t2517, 0
  br i1 %t2518, label %fixfast881, label %fixslow882
fixfast881:
  %t2519 = icmp slt i64 %t2515, %a1
  %t2520 = select i1 %t2519, i64 257, i64 1
  br label %fixmerge883
fixslow882:
  %t2521 = call i64 @rt_lt(i64 %t2515, i64 %a1)
  br label %fixmerge883
fixmerge883:
  %t2522 = phi i64 [ %t2520, %fixfast881 ], [ %t2521, %fixslow882 ]
  %t2523 = icmp ne i64 %t2522, 1
  br i1 %t2523, label %then884, label %else885
then884:
  %t2524 = or i64 %a2, 8
  %t2525 = and i64 %t2524, 7
  %t2526 = icmp eq i64 %t2525, 0
  br i1 %t2526, label %fixfast886, label %fixslow887
fixfast886:
  %t2527 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2528 = extractvalue {i64, i1} %t2527, 0
  %t2529 = extractvalue {i64, i1} %t2527, 1
  br i1 %t2529, label %fixslow887, label %fixmerge888
fixslow887:
  %t2530 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge888
fixmerge888:
  %t2531 = phi i64 [ %t2528, %fixfast886 ], [ %t2530, %fixslow887 ]
  %t2532 = call i64 @rt_string_ref(i64 %a0, i64 %t2531)
  %t2533 = load i64, ptr @"emit.internal:rd-radix-letter"
  call void @rt_check_callable(i64 %t2533)
  %t2534 = and i64 %t2533, -8
  %t2535 = inttoptr i64 %t2534 to ptr
  %t2536 = load i64, ptr %t2535
  %t2537 = inttoptr i64 %t2536 to ptr
  %t2538 = call fastcc i64%t2537(i64 %t2533, i64 1, i64 %t2532, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2539 = icmp ne i64 %t2538, 1
  br i1 %t2539, label %then889, label %else890
then889:
  %t2540 = icmp ne i64 %a3, 1
  br i1 %t2540, label %then891, label %else892
then891:
  ret i64 1
else892:
  %t2541 = or i64 %a2, 16
  %t2542 = and i64 %t2541, 7
  %t2543 = icmp eq i64 %t2542, 0
  br i1 %t2543, label %fixfast893, label %fixslow894
fixfast893:
  %t2544 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t2545 = extractvalue {i64, i1} %t2544, 0
  %t2546 = extractvalue {i64, i1} %t2544, 1
  br i1 %t2546, label %fixslow894, label %fixmerge895
fixslow894:
  %t2547 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge895
fixmerge895:
  %t2548 = phi i64 [ %t2545, %fixfast893 ], [ %t2547, %fixslow894 ]
  %t2549 = load i64, ptr @"emit.internal:rd-scan-prefixes"
  call void @rt_check_callable(i64 %t2549)
  %t2550 = and i64 %t2549, -8
  %t2551 = inttoptr i64 %t2550 to ptr
  %t2552 = load i64, ptr %t2551
  %t2553 = inttoptr i64 %t2552 to ptr
  %t2554 = musttail call fastcc i64 %t2553(i64 %t2549, i64 5, i64 %a0, i64 %a1, i64 %t2548, i64 %t2538, i64 %a4, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2554
else890:
  %t2555 = or i64 %a2, 8
  %t2556 = and i64 %t2555, 7
  %t2557 = icmp eq i64 %t2556, 0
  br i1 %t2557, label %fixfast896, label %fixslow897
fixfast896:
  %t2558 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2559 = extractvalue {i64, i1} %t2558, 0
  %t2560 = extractvalue {i64, i1} %t2558, 1
  br i1 %t2560, label %fixslow897, label %fixmerge898
fixslow897:
  %t2561 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge898
fixmerge898:
  %t2562 = phi i64 [ %t2559, %fixfast896 ], [ %t2561, %fixslow897 ]
  %t2563 = call i64 @rt_string_ref(i64 %a0, i64 %t2562)
  %t2564 = load i64, ptr @"emit.internal:rd-exactness-letter"
  call void @rt_check_callable(i64 %t2564)
  %t2565 = and i64 %t2564, -8
  %t2566 = inttoptr i64 %t2565 to ptr
  %t2567 = load i64, ptr %t2566
  %t2568 = inttoptr i64 %t2567 to ptr
  %t2569 = call fastcc i64%t2568(i64 %t2564, i64 1, i64 %t2563, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2570 = icmp ne i64 %t2569, 1
  br i1 %t2570, label %then899, label %else900
then899:
  %t2571 = icmp ne i64 %a4, 1
  br i1 %t2571, label %then901, label %else902
then901:
  ret i64 1
else902:
  %t2572 = or i64 %a2, 16
  %t2573 = and i64 %t2572, 7
  %t2574 = icmp eq i64 %t2573, 0
  br i1 %t2574, label %fixfast903, label %fixslow904
fixfast903:
  %t2575 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t2576 = extractvalue {i64, i1} %t2575, 0
  %t2577 = extractvalue {i64, i1} %t2575, 1
  br i1 %t2577, label %fixslow904, label %fixmerge905
fixslow904:
  %t2578 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge905
fixmerge905:
  %t2579 = phi i64 [ %t2576, %fixfast903 ], [ %t2578, %fixslow904 ]
  %t2580 = load i64, ptr @"emit.internal:rd-scan-prefixes"
  call void @rt_check_callable(i64 %t2580)
  %t2581 = and i64 %t2580, -8
  %t2582 = inttoptr i64 %t2581 to ptr
  %t2583 = load i64, ptr %t2582
  %t2584 = inttoptr i64 %t2583 to ptr
  %t2585 = musttail call fastcc i64 %t2584(i64 %t2580, i64 5, i64 %a0, i64 %a1, i64 %t2579, i64 %a3, i64 %t2569, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2585
else900:
  ret i64 1
else885:
  ret i64 1
else877:
  %t2586 = call i64 @rt_cons(i64 %a4, i64 %a2)
  %t2587 = call i64 @rt_cons(i64 %a3, i64 %t2586)
  ret i64 %t2587
}

define fastcc i64 @"emit.internal:code:rd-radix-scan"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2591 = icmp eq i64 %argc, 4
  br i1 %t2591, label %argok907, label %arityerr906
arityerr906:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.167)
  unreachable
argok907:
  %t2592 = or i64 %a2, %a1
  %t2593 = and i64 %t2592, 7
  %t2594 = icmp eq i64 %t2593, 0
  br i1 %t2594, label %fixfast908, label %fixslow909
fixfast908:
  %t2595 = icmp slt i64 %a2, %a1
  %t2596 = select i1 %t2595, i64 257, i64 1
  br label %fixmerge910
fixslow909:
  %t2597 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge910
fixmerge910:
  %t2598 = phi i64 [ %t2596, %fixfast908 ], [ %t2597, %fixslow909 ]
  %t2599 = icmp ne i64 %t2598, 1
  br i1 %t2599, label %then911, label %else912
then911:
  %t2600 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t2601 = load i64, ptr @"emit.internal:%digit-in-radix"
  call void @rt_check_callable(i64 %t2601)
  %t2602 = and i64 %t2601, -8
  %t2603 = inttoptr i64 %t2602 to ptr
  %t2604 = load i64, ptr %t2603
  %t2605 = inttoptr i64 %t2604 to ptr
  %t2606 = call fastcc i64%t2605(i64 %t2601, i64 2, i64 %t2600, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge913
else912:
  br label %merge913
merge913:
  %t2607 = phi i64 [ %t2606, %then911 ], [ 1, %else912 ]
  %t2608 = icmp ne i64 %t2607, 1
  br i1 %t2608, label %then914, label %else915
then914:
  %t2609 = or i64 %a2, 8
  %t2610 = and i64 %t2609, 7
  %t2611 = icmp eq i64 %t2610, 0
  br i1 %t2611, label %fixfast916, label %fixslow917
fixfast916:
  %t2612 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2613 = extractvalue {i64, i1} %t2612, 0
  %t2614 = extractvalue {i64, i1} %t2612, 1
  br i1 %t2614, label %fixslow917, label %fixmerge918
fixslow917:
  %t2615 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge918
fixmerge918:
  %t2616 = phi i64 [ %t2613, %fixfast916 ], [ %t2615, %fixslow917 ]
  %t2617 = load i64, ptr @"emit.internal:rd-radix-scan"
  call void @rt_check_callable(i64 %t2617)
  %t2618 = and i64 %t2617, -8
  %t2619 = inttoptr i64 %t2618 to ptr
  %t2620 = load i64, ptr %t2619
  %t2621 = inttoptr i64 %t2620 to ptr
  %t2622 = musttail call fastcc i64 %t2621(i64 %t2617, i64 4, i64 %a0, i64 %a1, i64 %t2616, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2622
else915:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-rational-body?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2626 = icmp eq i64 %argc, 4
  br i1 %t2626, label %argok920, label %arityerr919
arityerr919:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.169)
  unreachable
argok920:
  %t2627 = or i64 %a2, %a1
  %t2628 = and i64 %t2627, 7
  %t2629 = icmp eq i64 %t2628, 0
  br i1 %t2629, label %fixfast921, label %fixslow922
fixfast921:
  %t2630 = icmp slt i64 %a2, %a1
  %t2631 = select i1 %t2630, i64 257, i64 1
  br label %fixmerge923
fixslow922:
  %t2632 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge923
fixmerge923:
  %t2633 = phi i64 [ %t2631, %fixfast921 ], [ %t2632, %fixslow922 ]
  %t2634 = icmp ne i64 %t2633, 1
  br i1 %t2634, label %then924, label %else925
then924:
  %t2635 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t2636 = load i64, ptr @"emit.internal:rd-sign-char?"
  call void @rt_check_callable(i64 %t2636)
  %t2637 = and i64 %t2636, -8
  %t2638 = inttoptr i64 %t2637 to ptr
  %t2639 = load i64, ptr %t2638
  %t2640 = inttoptr i64 %t2639 to ptr
  %t2641 = call fastcc i64%t2640(i64 %t2636, i64 1, i64 %t2635, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge926
else925:
  br label %merge926
merge926:
  %t2642 = phi i64 [ %t2641, %then924 ], [ 1, %else925 ]
  %t2643 = icmp ne i64 %t2642, 1
  br i1 %t2643, label %then927, label %else928
then927:
  %t2644 = or i64 %a2, 8
  %t2645 = and i64 %t2644, 7
  %t2646 = icmp eq i64 %t2645, 0
  br i1 %t2646, label %fixfast930, label %fixslow931
fixfast930:
  %t2647 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2648 = extractvalue {i64, i1} %t2647, 0
  %t2649 = extractvalue {i64, i1} %t2647, 1
  br i1 %t2649, label %fixslow931, label %fixmerge932
fixslow931:
  %t2650 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge932
fixmerge932:
  %t2651 = phi i64 [ %t2648, %fixfast930 ], [ %t2650, %fixslow931 ]
  br label %merge929
else928:
  br label %merge929
merge929:
  %t2652 = phi i64 [ %t2651, %fixmerge932 ], [ %a2, %else928 ]
  %t2653 = load i64, ptr @"emit.internal:rd-radix-scan"
  call void @rt_check_callable(i64 %t2653)
  %t2654 = and i64 %t2653, -8
  %t2655 = inttoptr i64 %t2654 to ptr
  %t2656 = load i64, ptr %t2655
  %t2657 = inttoptr i64 %t2656 to ptr
  %t2658 = call fastcc i64%t2657(i64 %t2653, i64 4, i64 %a0, i64 %a1, i64 %t2652, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2659 = or i64 %t2652, %t2658
  %t2660 = and i64 %t2659, 7
  %t2661 = icmp eq i64 %t2660, 0
  br i1 %t2661, label %fixfast933, label %fixslow934
fixfast933:
  %t2662 = icmp slt i64 %t2652, %t2658
  %t2663 = select i1 %t2662, i64 257, i64 1
  br label %fixmerge935
fixslow934:
  %t2664 = call i64 @rt_lt(i64 %t2652, i64 %t2658)
  br label %fixmerge935
fixmerge935:
  %t2665 = phi i64 [ %t2663, %fixfast933 ], [ %t2664, %fixslow934 ]
  %t2666 = icmp ne i64 %t2665, 1
  br i1 %t2666, label %then936, label %else937
then936:
  %t2667 = or i64 %t2658, %a1
  %t2668 = and i64 %t2667, 7
  %t2669 = icmp eq i64 %t2668, 0
  br i1 %t2669, label %fixfast938, label %fixslow939
fixfast938:
  %t2670 = icmp slt i64 %t2658, %a1
  %t2671 = select i1 %t2670, i64 257, i64 1
  br label %fixmerge940
fixslow939:
  %t2672 = call i64 @rt_lt(i64 %t2658, i64 %a1)
  br label %fixmerge940
fixmerge940:
  %t2673 = phi i64 [ %t2671, %fixfast938 ], [ %t2672, %fixslow939 ]
  %t2674 = icmp ne i64 %t2673, 1
  br i1 %t2674, label %then941, label %else942
then941:
  %t2675 = call i64 @rt_string_ref(i64 %a0, i64 %t2658)
  %t2676 = call i64 @rt_char_to_integer(i64 %t2675)
  %t2677 = or i64 %t2676, 376
  %t2678 = and i64 %t2677, 7
  %t2679 = icmp eq i64 %t2678, 0
  br i1 %t2679, label %fixfast943, label %fixslow944
fixfast943:
  %t2680 = icmp eq i64 %t2676, 376
  %t2681 = select i1 %t2680, i64 257, i64 1
  br label %fixmerge945
fixslow944:
  %t2682 = call i64 @rt_num_eq(i64 %t2676, i64 376)
  br label %fixmerge945
fixmerge945:
  %t2683 = phi i64 [ %t2681, %fixfast943 ], [ %t2682, %fixslow944 ]
  %t2684 = icmp ne i64 %t2683, 1
  br i1 %t2684, label %then946, label %else947
then946:
  %t2685 = or i64 %t2658, 8
  %t2686 = and i64 %t2685, 7
  %t2687 = icmp eq i64 %t2686, 0
  br i1 %t2687, label %fixfast948, label %fixslow949
fixfast948:
  %t2688 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2658, i64 8)
  %t2689 = extractvalue {i64, i1} %t2688, 0
  %t2690 = extractvalue {i64, i1} %t2688, 1
  br i1 %t2690, label %fixslow949, label %fixmerge950
fixslow949:
  %t2691 = call i64 @rt_add(i64 %t2658, i64 8)
  br label %fixmerge950
fixmerge950:
  %t2692 = phi i64 [ %t2689, %fixfast948 ], [ %t2691, %fixslow949 ]
  %t2693 = load i64, ptr @"emit.internal:rd-radix-scan"
  call void @rt_check_callable(i64 %t2693)
  %t2694 = and i64 %t2693, -8
  %t2695 = inttoptr i64 %t2694 to ptr
  %t2696 = load i64, ptr %t2695
  %t2697 = inttoptr i64 %t2696 to ptr
  %t2698 = call fastcc i64%t2697(i64 %t2693, i64 4, i64 %a0, i64 %a1, i64 %t2692, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2699 = or i64 %t2658, 8
  %t2700 = and i64 %t2699, 7
  %t2701 = icmp eq i64 %t2700, 0
  br i1 %t2701, label %fixfast951, label %fixslow952
fixfast951:
  %t2702 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2658, i64 8)
  %t2703 = extractvalue {i64, i1} %t2702, 0
  %t2704 = extractvalue {i64, i1} %t2702, 1
  br i1 %t2704, label %fixslow952, label %fixmerge953
fixslow952:
  %t2705 = call i64 @rt_add(i64 %t2658, i64 8)
  br label %fixmerge953
fixmerge953:
  %t2706 = phi i64 [ %t2703, %fixfast951 ], [ %t2705, %fixslow952 ]
  %t2707 = or i64 %t2706, %t2698
  %t2708 = and i64 %t2707, 7
  %t2709 = icmp eq i64 %t2708, 0
  br i1 %t2709, label %fixfast954, label %fixslow955
fixfast954:
  %t2710 = icmp slt i64 %t2706, %t2698
  %t2711 = select i1 %t2710, i64 257, i64 1
  br label %fixmerge956
fixslow955:
  %t2712 = call i64 @rt_lt(i64 %t2706, i64 %t2698)
  br label %fixmerge956
fixmerge956:
  %t2713 = phi i64 [ %t2711, %fixfast954 ], [ %t2712, %fixslow955 ]
  %t2714 = icmp ne i64 %t2713, 1
  br i1 %t2714, label %then957, label %else958
then957:
  %t2715 = or i64 %t2698, %a1
  %t2716 = and i64 %t2715, 7
  %t2717 = icmp eq i64 %t2716, 0
  br i1 %t2717, label %fixfast959, label %fixslow960
fixfast959:
  %t2718 = icmp eq i64 %t2698, %a1
  %t2719 = select i1 %t2718, i64 257, i64 1
  br label %fixmerge961
fixslow960:
  %t2720 = call i64 @rt_num_eq(i64 %t2698, i64 %a1)
  br label %fixmerge961
fixmerge961:
  %t2721 = phi i64 [ %t2719, %fixfast959 ], [ %t2720, %fixslow960 ]
  ret i64 %t2721
else958:
  ret i64 1
else947:
  ret i64 1
else942:
  ret i64 1
else937:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-exactness-apply"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2725 = icmp eq i64 %argc, 2
  br i1 %t2725, label %argok963, label %arityerr962
arityerr962:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.171)
  unreachable
argok963:
  %t2726 = call i64 @rt_not(i64 %a1)
  %t2727 = icmp ne i64 %t2726, 1
  br i1 %t2727, label %then964, label %else965
then964:
  ret i64 %a0
else965:
  %t2728 = or i64 %a1, 16
  %t2729 = and i64 %t2728, 7
  %t2730 = icmp eq i64 %t2729, 0
  br i1 %t2730, label %fixfast966, label %fixslow967
fixfast966:
  %t2731 = icmp eq i64 %a1, 16
  %t2732 = select i1 %t2731, i64 257, i64 1
  br label %fixmerge968
fixslow967:
  %t2733 = call i64 @rt_num_eq(i64 %a1, i64 16)
  br label %fixmerge968
fixmerge968:
  %t2734 = phi i64 [ %t2732, %fixfast966 ], [ %t2733, %fixslow967 ]
  %t2735 = icmp ne i64 %t2734, 1
  br i1 %t2735, label %then969, label %else970
then969:
  %t2736 = call i64 @rt_exact_to_inexact(i64 %a0)
  ret i64 %t2736
else970:
  %t2737 = call i64 @rt_exact_p(i64 %a0)
  %t2738 = icmp ne i64 %t2737, 1
  br i1 %t2738, label %then971, label %else972
then971:
  ret i64 %a0
else972:
  %t2739 = call i64 @rt_flo_truncate(i64 %a0)
  %t2740 = or i64 %a0, %t2739
  %t2741 = and i64 %t2740, 7
  %t2742 = icmp eq i64 %t2741, 0
  br i1 %t2742, label %fixfast973, label %fixslow974
fixfast973:
  %t2743 = icmp eq i64 %a0, %t2739
  %t2744 = select i1 %t2743, i64 257, i64 1
  br label %fixmerge975
fixslow974:
  %t2745 = call i64 @rt_num_eq(i64 %a0, i64 %t2739)
  br label %fixmerge975
fixmerge975:
  %t2746 = phi i64 [ %t2744, %fixfast973 ], [ %t2745, %fixslow974 ]
  %t2747 = icmp ne i64 %t2746, 1
  br i1 %t2747, label %then976, label %else977
then976:
  %t2748 = call i64 @rt_inexact_to_exact(i64 %a0)
  ret i64 %t2748
else977:
  %t2749 = load i64, ptr @.sym.slot.173
  %t2750 = icmp eq i64 %t2749, 0
  br i1 %t2750, label %intern978, label %interned979
intern978:
  %t2751 = call i64 @rt_intern(ptr @.str.sym.172)
  store i64 %t2751, ptr @.sym.slot.173
  br label %interned979
interned979:
  %t2752 = phi i64 [ %t2749, %else977 ], [ %t2751, %intern978 ]
  ret i64 %t2752
}

define fastcc i64 @"emit.internal:code:rd-body-number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2756 = icmp eq i64 %argc, 3
  br i1 %t2756, label %argok981, label %arityerr980
arityerr980:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.175)
  unreachable
argok981:
  %t2757 = or i64 %a1, 80
  %t2758 = and i64 %t2757, 7
  %t2759 = icmp eq i64 %t2758, 0
  br i1 %t2759, label %fixfast982, label %fixslow983
fixfast982:
  %t2760 = icmp eq i64 %a1, 80
  %t2761 = select i1 %t2760, i64 257, i64 1
  br label %fixmerge984
fixslow983:
  %t2762 = call i64 @rt_num_eq(i64 %a1, i64 80)
  br label %fixmerge984
fixmerge984:
  %t2763 = phi i64 [ %t2761, %fixfast982 ], [ %t2762, %fixslow983 ]
  %t2764 = icmp ne i64 %t2763, 1
  br i1 %t2764, label %then985, label %else986
then985:
  %t2765 = load i64, ptr @"emit.internal:rd-numeric?"
  call void @rt_check_callable(i64 %t2765)
  %t2766 = and i64 %t2765, -8
  %t2767 = inttoptr i64 %t2766 to ptr
  %t2768 = load i64, ptr %t2767
  %t2769 = inttoptr i64 %t2768 to ptr
  %t2770 = call fastcc i64%t2769(i64 %t2765, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2771 = icmp ne i64 %t2770, 1
  br i1 %t2771, label %then987, label %else988
then987:
  %t2772 = load i64, ptr @"emit.internal:rd-parse-int"
  call void @rt_check_callable(i64 %t2772)
  %t2773 = and i64 %t2772, -8
  %t2774 = inttoptr i64 %t2773 to ptr
  %t2775 = load i64, ptr %t2774
  %t2776 = inttoptr i64 %t2775 to ptr
  %t2777 = call fastcc i64%t2776(i64 %t2772, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2778 = load i64, ptr @"emit.internal:rd-exactness-apply"
  call void @rt_check_callable(i64 %t2778)
  %t2779 = and i64 %t2778, -8
  %t2780 = inttoptr i64 %t2779 to ptr
  %t2781 = load i64, ptr %t2780
  %t2782 = inttoptr i64 %t2781 to ptr
  %t2783 = musttail call fastcc i64 %t2782(i64 %t2778, i64 2, i64 %t2777, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2783
else988:
  %t2784 = load i64, ptr @"emit.internal:rd-flonum?"
  call void @rt_check_callable(i64 %t2784)
  %t2785 = and i64 %t2784, -8
  %t2786 = inttoptr i64 %t2785 to ptr
  %t2787 = load i64, ptr %t2786
  %t2788 = inttoptr i64 %t2787 to ptr
  %t2789 = call fastcc i64%t2788(i64 %t2784, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2790 = icmp ne i64 %t2789, 1
  br i1 %t2790, label %then989, label %else990
then989:
  %t2791 = call i64 @rt_string_to_flonum(i64 %a0)
  %t2792 = load i64, ptr @"emit.internal:rd-exactness-apply"
  call void @rt_check_callable(i64 %t2792)
  %t2793 = and i64 %t2792, -8
  %t2794 = inttoptr i64 %t2793 to ptr
  %t2795 = load i64, ptr %t2794
  %t2796 = inttoptr i64 %t2795 to ptr
  %t2797 = musttail call fastcc i64 %t2796(i64 %t2792, i64 2, i64 %t2791, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2797
else990:
  %t2798 = load i64, ptr @"emit.internal:rd-nonfinite"
  call void @rt_check_callable(i64 %t2798)
  %t2799 = and i64 %t2798, -8
  %t2800 = inttoptr i64 %t2799 to ptr
  %t2801 = load i64, ptr %t2800
  %t2802 = inttoptr i64 %t2801 to ptr
  %t2803 = call fastcc i64%t2802(i64 %t2798, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2804 = call i64 @rt_not(i64 %t2803)
  %t2805 = icmp ne i64 %t2804, 1
  br i1 %t2805, label %then991, label %else992
then991:
  %t2806 = load i64, ptr @.sym.slot.177
  %t2807 = icmp eq i64 %t2806, 0
  br i1 %t2807, label %intern993, label %interned994
intern993:
  %t2808 = call i64 @rt_intern(ptr @.str.sym.176)
  store i64 %t2808, ptr @.sym.slot.177
  br label %interned994
interned994:
  %t2809 = phi i64 [ %t2806, %then991 ], [ %t2808, %intern993 ]
  ret i64 %t2809
else992:
  %t2810 = icmp ne i64 %a2, 1
  br i1 %t2810, label %then995, label %else996
then995:
  %t2811 = or i64 %a2, 8
  %t2812 = and i64 %t2811, 7
  %t2813 = icmp eq i64 %t2812, 0
  br i1 %t2813, label %fixfast998, label %fixslow999
fixfast998:
  %t2814 = icmp eq i64 %a2, 8
  %t2815 = select i1 %t2814, i64 257, i64 1
  br label %fixmerge1000
fixslow999:
  %t2816 = call i64 @rt_num_eq(i64 %a2, i64 8)
  br label %fixmerge1000
fixmerge1000:
  %t2817 = phi i64 [ %t2815, %fixfast998 ], [ %t2816, %fixslow999 ]
  br label %merge997
else996:
  br label %merge997
merge997:
  %t2818 = phi i64 [ %t2817, %fixmerge1000 ], [ 1, %else996 ]
  %t2819 = icmp ne i64 %t2818, 1
  br i1 %t2819, label %then1001, label %else1002
then1001:
  %t2820 = load i64, ptr @.sym.slot.179
  %t2821 = icmp eq i64 %t2820, 0
  br i1 %t2821, label %intern1003, label %interned1004
intern1003:
  %t2822 = call i64 @rt_intern(ptr @.str.sym.178)
  store i64 %t2822, ptr @.sym.slot.179
  br label %interned1004
interned1004:
  %t2823 = phi i64 [ %t2820, %then1001 ], [ %t2822, %intern1003 ]
  ret i64 %t2823
else1002:
  %t2824 = load i64, ptr @"emit.internal:rd-exactness-apply"
  call void @rt_check_callable(i64 %t2824)
  %t2825 = and i64 %t2824, -8
  %t2826 = inttoptr i64 %t2825 to ptr
  %t2827 = load i64, ptr %t2826
  %t2828 = inttoptr i64 %t2827 to ptr
  %t2829 = musttail call fastcc i64 %t2828(i64 %t2824, i64 2, i64 %t2803, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2829
else986:
  %t2830 = load i64, ptr @"emit.internal:%string->int"
  call void @rt_check_callable(i64 %t2830)
  %t2831 = and i64 %t2830, -8
  %t2832 = inttoptr i64 %t2831 to ptr
  %t2833 = load i64, ptr %t2832
  %t2834 = inttoptr i64 %t2833 to ptr
  %t2835 = call fastcc i64%t2834(i64 %t2830, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2836 = icmp ne i64 %t2835, 1
  br i1 %t2836, label %then1005, label %else1006
then1005:
  %t2837 = load i64, ptr @"emit.internal:rd-exactness-apply"
  call void @rt_check_callable(i64 %t2837)
  %t2838 = and i64 %t2837, -8
  %t2839 = inttoptr i64 %t2838 to ptr
  %t2840 = load i64, ptr %t2839
  %t2841 = inttoptr i64 %t2840 to ptr
  %t2842 = musttail call fastcc i64 %t2841(i64 %t2837, i64 2, i64 %t2835, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2842
else1006:
  %t2843 = load i64, ptr @.sym.slot.177
  %t2844 = icmp eq i64 %t2843, 0
  br i1 %t2844, label %intern1007, label %interned1008
intern1007:
  %t2845 = call i64 @rt_intern(ptr @.str.sym.176)
  store i64 %t2845, ptr @.sym.slot.177
  br label %interned1008
interned1008:
  %t2846 = phi i64 [ %t2843, %else1006 ], [ %t2845, %intern1007 ]
  ret i64 %t2846
}

define fastcc i64 @"emit.internal:code:rd-number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2850 = icmp eq i64 %argc, 2
  br i1 %t2850, label %argok1010, label %arityerr1009
arityerr1009:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.181)
  unreachable
argok1010:
  %t2851 = call i64 @rt_string_length(i64 %a0)
  %t2852 = or i64 0, %t2851
  %t2853 = and i64 %t2852, 7
  %t2854 = icmp eq i64 %t2853, 0
  br i1 %t2854, label %fixfast1011, label %fixslow1012
fixfast1011:
  %t2855 = icmp slt i64 0, %t2851
  %t2856 = select i1 %t2855, i64 257, i64 1
  br label %fixmerge1013
fixslow1012:
  %t2857 = call i64 @rt_lt(i64 0, i64 %t2851)
  br label %fixmerge1013
fixmerge1013:
  %t2858 = phi i64 [ %t2856, %fixfast1011 ], [ %t2857, %fixslow1012 ]
  %t2859 = icmp ne i64 %t2858, 1
  br i1 %t2859, label %then1014, label %else1015
then1014:
  %t2860 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t2861 = call i64 @rt_char_to_integer(i64 %t2860)
  %t2862 = or i64 %t2861, 280
  %t2863 = and i64 %t2862, 7
  %t2864 = icmp eq i64 %t2863, 0
  br i1 %t2864, label %fixfast1017, label %fixslow1018
fixfast1017:
  %t2865 = icmp eq i64 %t2861, 280
  %t2866 = select i1 %t2865, i64 257, i64 1
  br label %fixmerge1019
fixslow1018:
  %t2867 = call i64 @rt_num_eq(i64 %t2861, i64 280)
  br label %fixmerge1019
fixmerge1019:
  %t2868 = phi i64 [ %t2866, %fixfast1017 ], [ %t2867, %fixslow1018 ]
  br label %merge1016
else1015:
  br label %merge1016
merge1016:
  %t2869 = phi i64 [ %t2868, %fixmerge1019 ], [ 1, %else1015 ]
  %t2870 = icmp ne i64 %t2869, 1
  br i1 %t2870, label %then1020, label %else1021
then1020:
  %t2871 = load i64, ptr @"emit.internal:rd-scan-prefixes"
  call void @rt_check_callable(i64 %t2871)
  %t2872 = and i64 %t2871, -8
  %t2873 = inttoptr i64 %t2872 to ptr
  %t2874 = load i64, ptr %t2873
  %t2875 = inttoptr i64 %t2874 to ptr
  %t2876 = call fastcc i64%t2875(i64 %t2871, i64 5, i64 %a0, i64 %t2851, i64 0, i64 1, i64 1, i64 0, i64 0, i64 0, ptr null)
  %t2877 = call i64 @rt_not(i64 %t2876)
  %t2878 = icmp ne i64 %t2877, 1
  br i1 %t2878, label %then1022, label %else1023
then1022:
  %t2879 = load i64, ptr @.sym.slot.179
  %t2880 = icmp eq i64 %t2879, 0
  br i1 %t2880, label %intern1024, label %interned1025
intern1024:
  %t2881 = call i64 @rt_intern(ptr @.str.sym.178)
  store i64 %t2881, ptr @.sym.slot.179
  br label %interned1025
interned1025:
  %t2882 = phi i64 [ %t2879, %then1022 ], [ %t2881, %intern1024 ]
  ret i64 %t2882
else1023:
  %t2883 = call i64 @rt_car(i64 %t2876)
  %t2884 = icmp ne i64 %t2883, 1
  br i1 %t2884, label %then1026, label %else1027
then1026:
  %t2885 = call i64 @rt_car(i64 %t2876)
  br label %merge1028
else1027:
  br label %merge1028
merge1028:
  %t2886 = phi i64 [ %t2885, %then1026 ], [ %a1, %else1027 ]
  %t2887 = load i64, ptr @"emit.internal:cadr"
  call void @rt_check_callable(i64 %t2887)
  %t2888 = and i64 %t2887, -8
  %t2889 = inttoptr i64 %t2888 to ptr
  %t2890 = load i64, ptr %t2889
  %t2891 = inttoptr i64 %t2890 to ptr
  %t2892 = call fastcc i64%t2891(i64 %t2887, i64 1, i64 %t2876, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2893 = load i64, ptr @"emit.internal:cddr"
  call void @rt_check_callable(i64 %t2893)
  %t2894 = and i64 %t2893, -8
  %t2895 = inttoptr i64 %t2894 to ptr
  %t2896 = load i64, ptr %t2895
  %t2897 = inttoptr i64 %t2896 to ptr
  %t2898 = call fastcc i64%t2897(i64 %t2893, i64 1, i64 %t2876, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2899 = call i64 @rt_substring(i64 %a0, i64 %t2898, i64 %t2851)
  %t2900 = load i64, ptr @"emit.internal:rd-body-number"
  call void @rt_check_callable(i64 %t2900)
  %t2901 = and i64 %t2900, -8
  %t2902 = inttoptr i64 %t2901 to ptr
  %t2903 = load i64, ptr %t2902
  %t2904 = inttoptr i64 %t2903 to ptr
  %t2905 = call fastcc i64%t2904(i64 %t2900, i64 3, i64 %t2899, i64 %t2886, i64 %t2892, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2906 = load i64, ptr @.sym.slot.177
  %t2907 = icmp eq i64 %t2906, 0
  br i1 %t2907, label %intern1029, label %interned1030
intern1029:
  %t2908 = call i64 @rt_intern(ptr @.str.sym.176)
  store i64 %t2908, ptr @.sym.slot.177
  br label %interned1030
interned1030:
  %t2909 = phi i64 [ %t2906, %merge1028 ], [ %t2908, %intern1029 ]
  %t2910 = call i64 @rt_eq_p(i64 %t2905, i64 %t2909)
  %t2911 = icmp ne i64 %t2910, 1
  br i1 %t2911, label %then1031, label %else1032
then1031:
  %t2912 = load i64, ptr @"emit.internal:rd-rational-body?"
  call void @rt_check_callable(i64 %t2912)
  %t2913 = and i64 %t2912, -8
  %t2914 = inttoptr i64 %t2913 to ptr
  %t2915 = load i64, ptr %t2914
  %t2916 = inttoptr i64 %t2915 to ptr
  %t2917 = call fastcc i64%t2916(i64 %t2912, i64 4, i64 %a0, i64 %t2851, i64 %t2898, i64 %t2886, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2918 = icmp ne i64 %t2917, 1
  br i1 %t2918, label %then1033, label %else1034
then1033:
  %t2919 = load i64, ptr @.sym.slot.173
  %t2920 = icmp eq i64 %t2919, 0
  br i1 %t2920, label %intern1035, label %interned1036
intern1035:
  %t2921 = call i64 @rt_intern(ptr @.str.sym.172)
  store i64 %t2921, ptr @.sym.slot.173
  br label %interned1036
interned1036:
  %t2922 = phi i64 [ %t2919, %then1033 ], [ %t2921, %intern1035 ]
  ret i64 %t2922
else1034:
  %t2923 = load i64, ptr @.sym.slot.179
  %t2924 = icmp eq i64 %t2923, 0
  br i1 %t2924, label %intern1037, label %interned1038
intern1037:
  %t2925 = call i64 @rt_intern(ptr @.str.sym.178)
  store i64 %t2925, ptr @.sym.slot.179
  br label %interned1038
interned1038:
  %t2926 = phi i64 [ %t2923, %else1034 ], [ %t2925, %intern1037 ]
  ret i64 %t2926
else1032:
  ret i64 %t2905
else1021:
  %t2927 = or i64 %a1, 80
  %t2928 = and i64 %t2927, 7
  %t2929 = icmp eq i64 %t2928, 0
  br i1 %t2929, label %fixfast1039, label %fixslow1040
fixfast1039:
  %t2930 = icmp eq i64 %a1, 80
  %t2931 = select i1 %t2930, i64 257, i64 1
  br label %fixmerge1041
fixslow1040:
  %t2932 = call i64 @rt_num_eq(i64 %a1, i64 80)
  br label %fixmerge1041
fixmerge1041:
  %t2933 = phi i64 [ %t2931, %fixfast1039 ], [ %t2932, %fixslow1040 ]
  %t2934 = icmp ne i64 %t2933, 1
  br i1 %t2934, label %then1042, label %else1043
then1042:
  %t2935 = or i64 0, %t2851
  %t2936 = and i64 %t2935, 7
  %t2937 = icmp eq i64 %t2936, 0
  br i1 %t2937, label %fixfast1045, label %fixslow1046
fixfast1045:
  %t2938 = icmp slt i64 0, %t2851
  %t2939 = select i1 %t2938, i64 257, i64 1
  br label %fixmerge1047
fixslow1046:
  %t2940 = call i64 @rt_lt(i64 0, i64 %t2851)
  br label %fixmerge1047
fixmerge1047:
  %t2941 = phi i64 [ %t2939, %fixfast1045 ], [ %t2940, %fixslow1046 ]
  %t2942 = icmp ne i64 %t2941, 1
  br i1 %t2942, label %then1048, label %else1049
then1048:
  %t2943 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t2944 = load i64, ptr @"emit.internal:rd-number-start?"
  call void @rt_check_callable(i64 %t2944)
  %t2945 = and i64 %t2944, -8
  %t2946 = inttoptr i64 %t2945 to ptr
  %t2947 = load i64, ptr %t2946
  %t2948 = inttoptr i64 %t2947 to ptr
  %t2949 = call fastcc i64%t2948(i64 %t2944, i64 1, i64 %t2943, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2950 = call i64 @rt_not(i64 %t2949)
  br label %merge1050
else1049:
  br label %merge1050
merge1050:
  %t2951 = phi i64 [ %t2950, %then1048 ], [ 1, %else1049 ]
  br label %merge1044
else1043:
  br label %merge1044
merge1044:
  %t2952 = phi i64 [ %t2951, %merge1050 ], [ 1, %else1043 ]
  %t2953 = icmp ne i64 %t2952, 1
  br i1 %t2953, label %then1051, label %else1052
then1051:
  %t2954 = load i64, ptr @.sym.slot.177
  %t2955 = icmp eq i64 %t2954, 0
  br i1 %t2955, label %intern1053, label %interned1054
intern1053:
  %t2956 = call i64 @rt_intern(ptr @.str.sym.176)
  store i64 %t2956, ptr @.sym.slot.177
  br label %interned1054
interned1054:
  %t2957 = phi i64 [ %t2954, %then1051 ], [ %t2956, %intern1053 ]
  ret i64 %t2957
else1052:
  %t2958 = load i64, ptr @"emit.internal:rd-body-number"
  call void @rt_check_callable(i64 %t2958)
  %t2959 = and i64 %t2958, -8
  %t2960 = inttoptr i64 %t2959 to ptr
  %t2961 = load i64, ptr %t2960
  %t2962 = inttoptr i64 %t2961 to ptr
  %t2963 = call fastcc i64%t2962(i64 %t2958, i64 3, i64 %a0, i64 %a1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2964 = load i64, ptr @.sym.slot.177
  %t2965 = icmp eq i64 %t2964, 0
  br i1 %t2965, label %intern1055, label %interned1056
intern1055:
  %t2966 = call i64 @rt_intern(ptr @.str.sym.176)
  store i64 %t2966, ptr @.sym.slot.177
  br label %interned1056
interned1056:
  %t2967 = phi i64 [ %t2964, %else1052 ], [ %t2966, %intern1055 ]
  %t2968 = call i64 @rt_eq_p(i64 %t2963, i64 %t2967)
  %t2969 = icmp ne i64 %t2968, 1
  br i1 %t2969, label %then1057, label %else1058
then1057:
  %t2970 = load i64, ptr @"emit.internal:rd-rational-body?"
  call void @rt_check_callable(i64 %t2970)
  %t2971 = and i64 %t2970, -8
  %t2972 = inttoptr i64 %t2971 to ptr
  %t2973 = load i64, ptr %t2972
  %t2974 = inttoptr i64 %t2973 to ptr
  %t2975 = call fastcc i64%t2974(i64 %t2970, i64 4, i64 %a0, i64 %t2851, i64 0, i64 %a1, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2976 = icmp ne i64 %t2975, 1
  br i1 %t2976, label %then1059, label %else1060
then1059:
  %t2977 = load i64, ptr @.sym.slot.173
  %t2978 = icmp eq i64 %t2977, 0
  br i1 %t2978, label %intern1061, label %interned1062
intern1061:
  %t2979 = call i64 @rt_intern(ptr @.str.sym.172)
  store i64 %t2979, ptr @.sym.slot.173
  br label %interned1062
interned1062:
  %t2980 = phi i64 [ %t2977, %then1059 ], [ %t2979, %intern1061 ]
  ret i64 %t2980
else1060:
  ret i64 %t2963
else1058:
  ret i64 %t2963
}

define fastcc i64 @"emit.internal:code:rd-number-start?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2984 = icmp eq i64 %argc, 1
  br i1 %t2984, label %argok1064, label %arityerr1063
arityerr1063:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.183)
  unreachable
argok1064:
  %t2985 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t2985)
  %t2986 = and i64 %t2985, -8
  %t2987 = inttoptr i64 %t2986 to ptr
  %t2988 = load i64, ptr %t2987
  %t2989 = inttoptr i64 %t2988 to ptr
  %t2990 = call fastcc i64%t2989(i64 %t2985, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2991 = icmp ne i64 %t2990, 1
  br i1 %t2991, label %then1065, label %else1066
then1065:
  ret i64 %t2990
else1066:
  %t2992 = call i64 @rt_char_to_integer(i64 %a0)
  %t2993 = or i64 %t2992, 344
  %t2994 = and i64 %t2993, 7
  %t2995 = icmp eq i64 %t2994, 0
  br i1 %t2995, label %fixfast1067, label %fixslow1068
fixfast1067:
  %t2996 = icmp eq i64 %t2992, 344
  %t2997 = select i1 %t2996, i64 257, i64 1
  br label %fixmerge1069
fixslow1068:
  %t2998 = call i64 @rt_num_eq(i64 %t2992, i64 344)
  br label %fixmerge1069
fixmerge1069:
  %t2999 = phi i64 [ %t2997, %fixfast1067 ], [ %t2998, %fixslow1068 ]
  %t3000 = icmp ne i64 %t2999, 1
  br i1 %t3000, label %then1070, label %else1071
then1070:
  ret i64 %t2999
else1071:
  %t3001 = or i64 %t2992, 360
  %t3002 = and i64 %t3001, 7
  %t3003 = icmp eq i64 %t3002, 0
  br i1 %t3003, label %fixfast1072, label %fixslow1073
fixfast1072:
  %t3004 = icmp eq i64 %t2992, 360
  %t3005 = select i1 %t3004, i64 257, i64 1
  br label %fixmerge1074
fixslow1073:
  %t3006 = call i64 @rt_num_eq(i64 %t2992, i64 360)
  br label %fixmerge1074
fixmerge1074:
  %t3007 = phi i64 [ %t3005, %fixfast1072 ], [ %t3006, %fixslow1073 ]
  %t3008 = icmp ne i64 %t3007, 1
  br i1 %t3008, label %then1075, label %else1076
then1075:
  ret i64 %t3007
else1076:
  %t3009 = or i64 %t2992, 368
  %t3010 = and i64 %t3009, 7
  %t3011 = icmp eq i64 %t3010, 0
  br i1 %t3011, label %fixfast1077, label %fixslow1078
fixfast1077:
  %t3012 = icmp eq i64 %t2992, 368
  %t3013 = select i1 %t3012, i64 257, i64 1
  br label %fixmerge1079
fixslow1078:
  %t3014 = call i64 @rt_num_eq(i64 %t2992, i64 368)
  br label %fixmerge1079
fixmerge1079:
  %t3015 = phi i64 [ %t3013, %fixfast1077 ], [ %t3014, %fixslow1078 ]
  ret i64 %t3015
}

define fastcc i64 @"emit.internal:code:rd-number-reason?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3019 = icmp eq i64 %argc, 1
  br i1 %t3019, label %argok1081, label %arityerr1080
arityerr1080:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.185)
  unreachable
argok1081:
  %t3020 = load i64, ptr @.sym.slot.173
  %t3021 = icmp eq i64 %t3020, 0
  br i1 %t3021, label %intern1082, label %interned1083
intern1082:
  %t3022 = call i64 @rt_intern(ptr @.str.sym.172)
  store i64 %t3022, ptr @.sym.slot.173
  br label %interned1083
interned1083:
  %t3023 = phi i64 [ %t3020, %argok1081 ], [ %t3022, %intern1082 ]
  %t3024 = call i64 @rt_eq_p(i64 %a0, i64 %t3023)
  %t3025 = icmp ne i64 %t3024, 1
  br i1 %t3025, label %then1084, label %else1085
then1084:
  ret i64 %t3024
else1085:
  %t3026 = load i64, ptr @.sym.slot.179
  %t3027 = icmp eq i64 %t3026, 0
  br i1 %t3027, label %intern1086, label %interned1087
intern1086:
  %t3028 = call i64 @rt_intern(ptr @.str.sym.178)
  store i64 %t3028, ptr @.sym.slot.179
  br label %interned1087
interned1087:
  %t3029 = phi i64 [ %t3026, %else1085 ], [ %t3028, %intern1086 ]
  %t3030 = call i64 @rt_eq_p(i64 %a0, i64 %t3029)
  ret i64 %t3030
}

define fastcc i64 @"emit.internal:code:rd-fold-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3034 = icmp eq i64 %argc, 1
  br i1 %t3034, label %argok1089, label %arityerr1088
arityerr1088:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.187)
  unreachable
argok1089:
  %t3035 = call i64 @rt_char_to_integer(i64 %a0)
  %t3036 = or i64 512, %t3035
  %t3037 = and i64 %t3036, 7
  %t3038 = icmp eq i64 %t3037, 0
  br i1 %t3038, label %fixfast1090, label %fixslow1091
fixfast1090:
  %t3039 = icmp slt i64 512, %t3035
  %t3040 = select i1 %t3039, i64 257, i64 1
  br label %fixmerge1092
fixslow1091:
  %t3041 = call i64 @rt_lt(i64 512, i64 %t3035)
  br label %fixmerge1092
fixmerge1092:
  %t3042 = phi i64 [ %t3040, %fixfast1090 ], [ %t3041, %fixslow1091 ]
  %t3043 = icmp ne i64 %t3042, 1
  br i1 %t3043, label %then1093, label %else1094
then1093:
  %t3044 = or i64 %t3035, 728
  %t3045 = and i64 %t3044, 7
  %t3046 = icmp eq i64 %t3045, 0
  br i1 %t3046, label %fixfast1096, label %fixslow1097
fixfast1096:
  %t3047 = icmp slt i64 %t3035, 728
  %t3048 = select i1 %t3047, i64 257, i64 1
  br label %fixmerge1098
fixslow1097:
  %t3049 = call i64 @rt_lt(i64 %t3035, i64 728)
  br label %fixmerge1098
fixmerge1098:
  %t3050 = phi i64 [ %t3048, %fixfast1096 ], [ %t3049, %fixslow1097 ]
  br label %merge1095
else1094:
  br label %merge1095
merge1095:
  %t3051 = phi i64 [ %t3050, %fixmerge1098 ], [ 1, %else1094 ]
  %t3052 = icmp ne i64 %t3051, 1
  br i1 %t3052, label %then1099, label %else1100
then1099:
  %t3053 = or i64 %t3035, 256
  %t3054 = and i64 %t3053, 7
  %t3055 = icmp eq i64 %t3054, 0
  br i1 %t3055, label %fixfast1101, label %fixslow1102
fixfast1101:
  %t3056 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3035, i64 256)
  %t3057 = extractvalue {i64, i1} %t3056, 0
  %t3058 = extractvalue {i64, i1} %t3056, 1
  br i1 %t3058, label %fixslow1102, label %fixmerge1103
fixslow1102:
  %t3059 = call i64 @rt_add(i64 %t3035, i64 256)
  br label %fixmerge1103
fixmerge1103:
  %t3060 = phi i64 [ %t3057, %fixfast1101 ], [ %t3059, %fixslow1102 ]
  %t3061 = call i64 @rt_integer_to_char(i64 %t3060)
  ret i64 %t3061
else1100:
  ret i64 %a0
}

define fastcc i64 @"emit.internal:code_1030"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3065 = icmp eq i64 %argc, 2
  br i1 %t3065, label %argok1105, label %arityerr1104
arityerr1104:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.189)
  unreachable
argok1105:
  %t3066 = and i64 %self, -8
  %t3067 = inttoptr i64 %t3066 to ptr
  %t3068 = getelementptr i64, ptr %t3067, i64 1
  %t3069 = load i64, ptr %t3068
  %t3070 = or i64 %a0, %t3069
  %t3071 = and i64 %t3070, 7
  %t3072 = icmp eq i64 %t3071, 0
  br i1 %t3072, label %fixfast1106, label %fixslow1107
fixfast1106:
  %t3073 = icmp eq i64 %a0, %t3069
  %t3074 = select i1 %t3073, i64 257, i64 1
  br label %fixmerge1108
fixslow1107:
  %t3075 = call i64 @rt_num_eq(i64 %a0, i64 %t3069)
  br label %fixmerge1108
fixmerge1108:
  %t3076 = phi i64 [ %t3074, %fixfast1106 ], [ %t3075, %fixslow1107 ]
  %t3077 = icmp ne i64 %t3076, 1
  br i1 %t3077, label %then1109, label %else1110
then1109:
  %t3078 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t3078)
  %t3079 = and i64 %t3078, -8
  %t3080 = inttoptr i64 %t3079 to ptr
  %t3081 = load i64, ptr %t3080
  %t3082 = inttoptr i64 %t3081 to ptr
  %t3083 = call fastcc i64%t3082(i64 %t3078, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3084 = call i64 @rt_list_to_string(i64 %t3083)
  ret i64 %t3084
else1110:
  %t3085 = or i64 %a0, 8
  %t3086 = and i64 %t3085, 7
  %t3087 = icmp eq i64 %t3086, 0
  br i1 %t3087, label %fixfast1111, label %fixslow1112
fixfast1111:
  %t3088 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3089 = extractvalue {i64, i1} %t3088, 0
  %t3090 = extractvalue {i64, i1} %t3088, 1
  br i1 %t3090, label %fixslow1112, label %fixmerge1113
fixslow1112:
  %t3091 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1113
fixmerge1113:
  %t3092 = phi i64 [ %t3089, %fixfast1111 ], [ %t3091, %fixslow1112 ]
  %t3093 = and i64 %self, -8
  %t3094 = inttoptr i64 %t3093 to ptr
  %t3095 = getelementptr i64, ptr %t3094, i64 3
  %t3096 = load i64, ptr %t3095
  %t3097 = call i64 @rt_string_ref(i64 %t3096, i64 %a0)
  %t3098 = load i64, ptr @"emit.internal:rd-fold-char"
  call void @rt_check_callable(i64 %t3098)
  %t3099 = and i64 %t3098, -8
  %t3100 = inttoptr i64 %t3099 to ptr
  %t3101 = load i64, ptr %t3100
  %t3102 = inttoptr i64 %t3101 to ptr
  %t3103 = call fastcc i64%t3102(i64 %t3098, i64 1, i64 %t3097, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3104 = call i64 @rt_cons(i64 %t3103, i64 %a1)
  %t3105 = musttail call fastcc i64 @"emit.internal:code_1030"(i64 %self, i64 2, i64 %t3092, i64 %t3104, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3105
}

define fastcc i64 @"emit.internal:code:rd-fold-token"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3106 = icmp eq i64 %argc, 1
  br i1 %t3106, label %argok1115, label %arityerr1114
arityerr1114:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.191)
  unreachable
argok1115:
  %t3107 = call i64 @rt_string_length(i64 %a0)
  %t3108 = call ptr @rt_alloc_words(i64 4)
  %t3109 = ptrtoint ptr %t3108 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1030" to i64), ptr %t3108
  %t3110 = or i64 %t3109, 4
  %t3111 = getelementptr i64, ptr %t3108, i64 1
  store i64 %t3107, ptr %t3111
  %t3112 = getelementptr i64, ptr %t3108, i64 2
  store i64 %t3110, ptr %t3112
  %t3113 = getelementptr i64, ptr %t3108, i64 3
  store i64 %a0, ptr %t3113
  %t3114 = musttail call fastcc i64 @"emit.internal:code_1030"(i64 %t3110, i64 2, i64 0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3114
}

define fastcc i64 @"emit.internal:code:rd-atom"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3118 = icmp eq i64 %argc, 4
  br i1 %t3118, label %argok1117, label %arityerr1116
arityerr1116:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.193)
  unreachable
argok1117:
  %t3119 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t3119)
  %t3120 = and i64 %t3119, -8
  %t3121 = inttoptr i64 %t3120 to ptr
  %t3122 = load i64, ptr %t3121
  %t3123 = inttoptr i64 %t3122 to ptr
  %t3124 = call fastcc i64%t3123(i64 %t3119, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3125 = or i64 %a2, %t3124
  %t3126 = and i64 %t3125, 7
  %t3127 = icmp eq i64 %t3126, 0
  br i1 %t3127, label %fixfast1118, label %fixslow1119
fixfast1118:
  %t3128 = icmp eq i64 %a2, %t3124
  %t3129 = select i1 %t3128, i64 257, i64 1
  br label %fixmerge1120
fixslow1119:
  %t3130 = call i64 @rt_num_eq(i64 %a2, i64 %t3124)
  br label %fixmerge1120
fixmerge1120:
  %t3131 = phi i64 [ %t3129, %fixfast1118 ], [ %t3130, %fixslow1119 ]
  %t3132 = icmp ne i64 %t3131, 1
  br i1 %t3132, label %then1121, label %else1122
then1121:
  %t3133 = load i64, ptr @.sym.slot.195
  %t3134 = icmp eq i64 %t3133, 0
  br i1 %t3134, label %intern1123, label %interned1124
intern1123:
  %t3135 = call i64 @rt_intern(ptr @.str.sym.194)
  store i64 %t3135, ptr @.sym.slot.195
  br label %interned1124
interned1124:
  %t3136 = phi i64 [ %t3133, %then1121 ], [ %t3135, %intern1123 ]
  %t3137 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3137)
  %t3138 = and i64 %t3137, -8
  %t3139 = inttoptr i64 %t3138 to ptr
  %t3140 = load i64, ptr %t3139
  %t3141 = inttoptr i64 %t3140 to ptr
  %t3142 = musttail call fastcc i64 %t3141(i64 %t3137, i64 2, i64 %t3136, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3142
else1122:
  %t3143 = load i64, ptr @"emit.internal:rd-latest"
  call void @rt_check_callable(i64 %t3143)
  %t3144 = and i64 %t3143, -8
  %t3145 = inttoptr i64 %t3144 to ptr
  %t3146 = load i64, ptr %t3145
  %t3147 = inttoptr i64 %t3146 to ptr
  %t3148 = call fastcc i64%t3147(i64 %t3143, i64 2, i64 %a0, i64 %t3124, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3149 = call i64 @rt_substring(i64 %t3148, i64 %a2, i64 %t3124)
  %t3150 = load i64, ptr @"emit.internal:rd-number"
  call void @rt_check_callable(i64 %t3150)
  %t3151 = and i64 %t3150, -8
  %t3152 = inttoptr i64 %t3151 to ptr
  %t3153 = load i64, ptr %t3152
  %t3154 = inttoptr i64 %t3153 to ptr
  %t3155 = call fastcc i64%t3154(i64 %t3150, i64 2, i64 %t3149, i64 80, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3156 = load i64, ptr @.sym.slot.177
  %t3157 = icmp eq i64 %t3156, 0
  br i1 %t3157, label %intern1125, label %interned1126
intern1125:
  %t3158 = call i64 @rt_intern(ptr @.str.sym.176)
  store i64 %t3158, ptr @.sym.slot.177
  br label %interned1126
interned1126:
  %t3159 = phi i64 [ %t3156, %else1122 ], [ %t3158, %intern1125 ]
  %t3160 = call i64 @rt_eq_p(i64 %t3155, i64 %t3159)
  %t3161 = icmp ne i64 %t3160, 1
  br i1 %t3161, label %then1127, label %else1128
then1127:
  %t3162 = load i64, ptr @"emit.internal:rd-fold?"
  call void @rt_check_callable(i64 %t3162)
  %t3163 = and i64 %t3162, -8
  %t3164 = inttoptr i64 %t3163 to ptr
  %t3165 = load i64, ptr %t3164
  %t3166 = inttoptr i64 %t3165 to ptr
  %t3167 = call fastcc i64%t3166(i64 %t3162, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3168 = icmp ne i64 %t3167, 1
  br i1 %t3168, label %then1129, label %else1130
then1129:
  %t3169 = load i64, ptr @"emit.internal:rd-fold-token"
  call void @rt_check_callable(i64 %t3169)
  %t3170 = and i64 %t3169, -8
  %t3171 = inttoptr i64 %t3170 to ptr
  %t3172 = load i64, ptr %t3171
  %t3173 = inttoptr i64 %t3172 to ptr
  %t3174 = call fastcc i64%t3173(i64 %t3169, i64 1, i64 %t3149, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1131
else1130:
  br label %merge1131
merge1131:
  %t3175 = phi i64 [ %t3174, %then1129 ], [ %t3149, %else1130 ]
  %t3176 = call i64 @rt_string_to_symbol(i64 %t3175)
  %t3177 = call i64 @rt_cons(i64 %t3176, i64 %t3124)
  ret i64 %t3177
else1128:
  %t3178 = load i64, ptr @"emit.internal:rd-number-reason?"
  call void @rt_check_callable(i64 %t3178)
  %t3179 = and i64 %t3178, -8
  %t3180 = inttoptr i64 %t3179 to ptr
  %t3181 = load i64, ptr %t3180
  %t3182 = inttoptr i64 %t3181 to ptr
  %t3183 = call fastcc i64%t3182(i64 %t3178, i64 1, i64 %t3155, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3184 = icmp ne i64 %t3183, 1
  br i1 %t3184, label %then1132, label %else1133
then1132:
  %t3185 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3185)
  %t3186 = and i64 %t3185, -8
  %t3187 = inttoptr i64 %t3186 to ptr
  %t3188 = load i64, ptr %t3187
  %t3189 = inttoptr i64 %t3188 to ptr
  %t3190 = musttail call fastcc i64 %t3189(i64 %t3185, i64 2, i64 %t3155, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3190
else1133:
  %t3191 = call i64 @rt_cons(i64 %t3155, i64 %t3124)
  ret i64 %t3191
}

define fastcc i64 @"emit.internal:code:rd-token-at"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3195 = icmp eq i64 %argc, 3
  br i1 %t3195, label %argok1135, label %arityerr1134
arityerr1134:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.197)
  unreachable
argok1135:
  %t3196 = or i64 0, %a2
  %t3197 = and i64 %t3196, 7
  %t3198 = icmp eq i64 %t3197, 0
  br i1 %t3198, label %fixfast1136, label %fixslow1137
fixfast1136:
  %t3199 = icmp slt i64 0, %a2
  %t3200 = select i1 %t3199, i64 257, i64 1
  br label %fixmerge1138
fixslow1137:
  %t3201 = call i64 @rt_lt(i64 0, i64 %a2)
  br label %fixmerge1138
fixmerge1138:
  %t3202 = phi i64 [ %t3200, %fixfast1136 ], [ %t3201, %fixslow1137 ]
  %t3203 = icmp ne i64 %t3202, 1
  br i1 %t3203, label %then1139, label %else1140
then1139:
  br label %merge1141
else1140:
  %t3204 = or i64 0, %a2
  %t3205 = and i64 %t3204, 7
  %t3206 = icmp eq i64 %t3205, 0
  br i1 %t3206, label %fixfast1142, label %fixslow1143
fixfast1142:
  %t3207 = icmp eq i64 0, %a2
  %t3208 = select i1 %t3207, i64 257, i64 1
  br label %fixmerge1144
fixslow1143:
  %t3209 = call i64 @rt_num_eq(i64 0, i64 %a2)
  br label %fixmerge1144
fixmerge1144:
  %t3210 = phi i64 [ %t3208, %fixfast1142 ], [ %t3209, %fixslow1143 ]
  br label %merge1141
merge1141:
  %t3211 = phi i64 [ 257, %then1139 ], [ %t3210, %fixmerge1144 ]
  %t3212 = icmp ne i64 %t3211, 1
  br i1 %t3212, label %then1145, label %else1146
then1145:
  %t3213 = or i64 %a2, %a1
  %t3214 = and i64 %t3213, 7
  %t3215 = icmp eq i64 %t3214, 0
  br i1 %t3215, label %fixfast1148, label %fixslow1149
fixfast1148:
  %t3216 = icmp slt i64 %a2, %a1
  %t3217 = select i1 %t3216, i64 257, i64 1
  br label %fixmerge1150
fixslow1149:
  %t3218 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1150
fixmerge1150:
  %t3219 = phi i64 [ %t3217, %fixfast1148 ], [ %t3218, %fixslow1149 ]
  br label %merge1147
else1146:
  br label %merge1147
merge1147:
  %t3220 = phi i64 [ %t3219, %fixmerge1150 ], [ 1, %else1146 ]
  %t3221 = icmp ne i64 %t3220, 1
  br i1 %t3221, label %then1151, label %else1152
then1151:
  %t3222 = or i64 %a2, 8
  %t3223 = and i64 %t3222, 7
  %t3224 = icmp eq i64 %t3223, 0
  br i1 %t3224, label %fixfast1153, label %fixslow1154
fixfast1153:
  %t3225 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3226 = extractvalue {i64, i1} %t3225, 0
  %t3227 = extractvalue {i64, i1} %t3225, 1
  br i1 %t3227, label %fixslow1154, label %fixmerge1155
fixslow1154:
  %t3228 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1155
fixmerge1155:
  %t3229 = phi i64 [ %t3226, %fixfast1153 ], [ %t3228, %fixslow1154 ]
  %t3230 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t3230)
  %t3231 = and i64 %t3230, -8
  %t3232 = inttoptr i64 %t3231 to ptr
  %t3233 = load i64, ptr %t3232
  %t3234 = inttoptr i64 %t3233 to ptr
  %t3235 = call fastcc i64%t3234(i64 %t3230, i64 3, i64 %a0, i64 %a1, i64 %t3229, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3236 = load i64, ptr @"emit.internal:rd-latest"
  call void @rt_check_callable(i64 %t3236)
  %t3237 = and i64 %t3236, -8
  %t3238 = inttoptr i64 %t3237 to ptr
  %t3239 = load i64, ptr %t3238
  %t3240 = inttoptr i64 %t3239 to ptr
  %t3241 = call fastcc i64%t3240(i64 %t3236, i64 2, i64 %a0, i64 %t3235, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3242 = call i64 @rt_substring(i64 %t3241, i64 %a2, i64 %t3235)
  ret i64 %t3242
else1152:
  %t3243 = ptrtoint ptr @.str.obj.199 to i64
  %t3244 = or i64 %t3243, 7
  ret i64 %t3244
}

define fastcc i64 @"emit.internal:code:rd-hex-digit"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3248 = icmp eq i64 %argc, 1
  br i1 %t3248, label %argok1157, label %arityerr1156
arityerr1156:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.201)
  unreachable
argok1157:
  %t3249 = call i64 @rt_char_to_integer(i64 %a0)
  %t3250 = or i64 376, %t3249
  %t3251 = and i64 %t3250, 7
  %t3252 = icmp eq i64 %t3251, 0
  br i1 %t3252, label %fixfast1158, label %fixslow1159
fixfast1158:
  %t3253 = icmp slt i64 376, %t3249
  %t3254 = select i1 %t3253, i64 257, i64 1
  br label %fixmerge1160
fixslow1159:
  %t3255 = call i64 @rt_lt(i64 376, i64 %t3249)
  br label %fixmerge1160
fixmerge1160:
  %t3256 = phi i64 [ %t3254, %fixfast1158 ], [ %t3255, %fixslow1159 ]
  %t3257 = icmp ne i64 %t3256, 1
  br i1 %t3257, label %then1161, label %else1162
then1161:
  %t3258 = or i64 %t3249, 464
  %t3259 = and i64 %t3258, 7
  %t3260 = icmp eq i64 %t3259, 0
  br i1 %t3260, label %fixfast1164, label %fixslow1165
fixfast1164:
  %t3261 = icmp slt i64 %t3249, 464
  %t3262 = select i1 %t3261, i64 257, i64 1
  br label %fixmerge1166
fixslow1165:
  %t3263 = call i64 @rt_lt(i64 %t3249, i64 464)
  br label %fixmerge1166
fixmerge1166:
  %t3264 = phi i64 [ %t3262, %fixfast1164 ], [ %t3263, %fixslow1165 ]
  br label %merge1163
else1162:
  br label %merge1163
merge1163:
  %t3265 = phi i64 [ %t3264, %fixmerge1166 ], [ 1, %else1162 ]
  %t3266 = icmp ne i64 %t3265, 1
  br i1 %t3266, label %then1167, label %else1168
then1167:
  %t3267 = or i64 %t3249, 384
  %t3268 = and i64 %t3267, 7
  %t3269 = icmp eq i64 %t3268, 0
  br i1 %t3269, label %fixfast1169, label %fixslow1170
fixfast1169:
  %t3270 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3249, i64 384)
  %t3271 = extractvalue {i64, i1} %t3270, 0
  %t3272 = extractvalue {i64, i1} %t3270, 1
  br i1 %t3272, label %fixslow1170, label %fixmerge1171
fixslow1170:
  %t3273 = call i64 @rt_sub(i64 %t3249, i64 384)
  br label %fixmerge1171
fixmerge1171:
  %t3274 = phi i64 [ %t3271, %fixfast1169 ], [ %t3273, %fixslow1170 ]
  ret i64 %t3274
else1168:
  %t3275 = or i64 768, %t3249
  %t3276 = and i64 %t3275, 7
  %t3277 = icmp eq i64 %t3276, 0
  br i1 %t3277, label %fixfast1172, label %fixslow1173
fixfast1172:
  %t3278 = icmp slt i64 768, %t3249
  %t3279 = select i1 %t3278, i64 257, i64 1
  br label %fixmerge1174
fixslow1173:
  %t3280 = call i64 @rt_lt(i64 768, i64 %t3249)
  br label %fixmerge1174
fixmerge1174:
  %t3281 = phi i64 [ %t3279, %fixfast1172 ], [ %t3280, %fixslow1173 ]
  %t3282 = icmp ne i64 %t3281, 1
  br i1 %t3282, label %then1175, label %else1176
then1175:
  %t3283 = or i64 %t3249, 824
  %t3284 = and i64 %t3283, 7
  %t3285 = icmp eq i64 %t3284, 0
  br i1 %t3285, label %fixfast1178, label %fixslow1179
fixfast1178:
  %t3286 = icmp slt i64 %t3249, 824
  %t3287 = select i1 %t3286, i64 257, i64 1
  br label %fixmerge1180
fixslow1179:
  %t3288 = call i64 @rt_lt(i64 %t3249, i64 824)
  br label %fixmerge1180
fixmerge1180:
  %t3289 = phi i64 [ %t3287, %fixfast1178 ], [ %t3288, %fixslow1179 ]
  br label %merge1177
else1176:
  br label %merge1177
merge1177:
  %t3290 = phi i64 [ %t3289, %fixmerge1180 ], [ 1, %else1176 ]
  %t3291 = icmp ne i64 %t3290, 1
  br i1 %t3291, label %then1181, label %else1182
then1181:
  %t3292 = or i64 %t3249, 696
  %t3293 = and i64 %t3292, 7
  %t3294 = icmp eq i64 %t3293, 0
  br i1 %t3294, label %fixfast1183, label %fixslow1184
fixfast1183:
  %t3295 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3249, i64 696)
  %t3296 = extractvalue {i64, i1} %t3295, 0
  %t3297 = extractvalue {i64, i1} %t3295, 1
  br i1 %t3297, label %fixslow1184, label %fixmerge1185
fixslow1184:
  %t3298 = call i64 @rt_sub(i64 %t3249, i64 696)
  br label %fixmerge1185
fixmerge1185:
  %t3299 = phi i64 [ %t3296, %fixfast1183 ], [ %t3298, %fixslow1184 ]
  ret i64 %t3299
else1182:
  %t3300 = or i64 512, %t3249
  %t3301 = and i64 %t3300, 7
  %t3302 = icmp eq i64 %t3301, 0
  br i1 %t3302, label %fixfast1186, label %fixslow1187
fixfast1186:
  %t3303 = icmp slt i64 512, %t3249
  %t3304 = select i1 %t3303, i64 257, i64 1
  br label %fixmerge1188
fixslow1187:
  %t3305 = call i64 @rt_lt(i64 512, i64 %t3249)
  br label %fixmerge1188
fixmerge1188:
  %t3306 = phi i64 [ %t3304, %fixfast1186 ], [ %t3305, %fixslow1187 ]
  %t3307 = icmp ne i64 %t3306, 1
  br i1 %t3307, label %then1189, label %else1190
then1189:
  %t3308 = or i64 %t3249, 568
  %t3309 = and i64 %t3308, 7
  %t3310 = icmp eq i64 %t3309, 0
  br i1 %t3310, label %fixfast1192, label %fixslow1193
fixfast1192:
  %t3311 = icmp slt i64 %t3249, 568
  %t3312 = select i1 %t3311, i64 257, i64 1
  br label %fixmerge1194
fixslow1193:
  %t3313 = call i64 @rt_lt(i64 %t3249, i64 568)
  br label %fixmerge1194
fixmerge1194:
  %t3314 = phi i64 [ %t3312, %fixfast1192 ], [ %t3313, %fixslow1193 ]
  br label %merge1191
else1190:
  br label %merge1191
merge1191:
  %t3315 = phi i64 [ %t3314, %fixmerge1194 ], [ 1, %else1190 ]
  %t3316 = icmp ne i64 %t3315, 1
  br i1 %t3316, label %then1195, label %else1196
then1195:
  %t3317 = or i64 %t3249, 440
  %t3318 = and i64 %t3317, 7
  %t3319 = icmp eq i64 %t3318, 0
  br i1 %t3319, label %fixfast1197, label %fixslow1198
fixfast1197:
  %t3320 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3249, i64 440)
  %t3321 = extractvalue {i64, i1} %t3320, 0
  %t3322 = extractvalue {i64, i1} %t3320, 1
  br i1 %t3322, label %fixslow1198, label %fixmerge1199
fixslow1198:
  %t3323 = call i64 @rt_sub(i64 %t3249, i64 440)
  br label %fixmerge1199
fixmerge1199:
  %t3324 = phi i64 [ %t3321, %fixfast1197 ], [ %t3323, %fixslow1198 ]
  ret i64 %t3324
else1196:
  ret i64 0
}

define fastcc i64 @"emit.internal:code:rd-hex-digit?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3328 = icmp eq i64 %argc, 1
  br i1 %t3328, label %argok1201, label %arityerr1200
arityerr1200:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.203)
  unreachable
argok1201:
  %t3329 = call i64 @rt_char_to_integer(i64 %a0)
  %t3330 = or i64 376, %t3329
  %t3331 = and i64 %t3330, 7
  %t3332 = icmp eq i64 %t3331, 0
  br i1 %t3332, label %fixfast1202, label %fixslow1203
fixfast1202:
  %t3333 = icmp slt i64 376, %t3329
  %t3334 = select i1 %t3333, i64 257, i64 1
  br label %fixmerge1204
fixslow1203:
  %t3335 = call i64 @rt_lt(i64 376, i64 %t3329)
  br label %fixmerge1204
fixmerge1204:
  %t3336 = phi i64 [ %t3334, %fixfast1202 ], [ %t3335, %fixslow1203 ]
  %t3337 = icmp ne i64 %t3336, 1
  br i1 %t3337, label %then1205, label %else1206
then1205:
  %t3338 = or i64 %t3329, 464
  %t3339 = and i64 %t3338, 7
  %t3340 = icmp eq i64 %t3339, 0
  br i1 %t3340, label %fixfast1208, label %fixslow1209
fixfast1208:
  %t3341 = icmp slt i64 %t3329, 464
  %t3342 = select i1 %t3341, i64 257, i64 1
  br label %fixmerge1210
fixslow1209:
  %t3343 = call i64 @rt_lt(i64 %t3329, i64 464)
  br label %fixmerge1210
fixmerge1210:
  %t3344 = phi i64 [ %t3342, %fixfast1208 ], [ %t3343, %fixslow1209 ]
  br label %merge1207
else1206:
  br label %merge1207
merge1207:
  %t3345 = phi i64 [ %t3344, %fixmerge1210 ], [ 1, %else1206 ]
  %t3346 = icmp ne i64 %t3345, 1
  br i1 %t3346, label %then1211, label %else1212
then1211:
  ret i64 257
else1212:
  %t3347 = or i64 768, %t3329
  %t3348 = and i64 %t3347, 7
  %t3349 = icmp eq i64 %t3348, 0
  br i1 %t3349, label %fixfast1213, label %fixslow1214
fixfast1213:
  %t3350 = icmp slt i64 768, %t3329
  %t3351 = select i1 %t3350, i64 257, i64 1
  br label %fixmerge1215
fixslow1214:
  %t3352 = call i64 @rt_lt(i64 768, i64 %t3329)
  br label %fixmerge1215
fixmerge1215:
  %t3353 = phi i64 [ %t3351, %fixfast1213 ], [ %t3352, %fixslow1214 ]
  %t3354 = icmp ne i64 %t3353, 1
  br i1 %t3354, label %then1216, label %else1217
then1216:
  %t3355 = or i64 %t3329, 824
  %t3356 = and i64 %t3355, 7
  %t3357 = icmp eq i64 %t3356, 0
  br i1 %t3357, label %fixfast1219, label %fixslow1220
fixfast1219:
  %t3358 = icmp slt i64 %t3329, 824
  %t3359 = select i1 %t3358, i64 257, i64 1
  br label %fixmerge1221
fixslow1220:
  %t3360 = call i64 @rt_lt(i64 %t3329, i64 824)
  br label %fixmerge1221
fixmerge1221:
  %t3361 = phi i64 [ %t3359, %fixfast1219 ], [ %t3360, %fixslow1220 ]
  br label %merge1218
else1217:
  br label %merge1218
merge1218:
  %t3362 = phi i64 [ %t3361, %fixmerge1221 ], [ 1, %else1217 ]
  %t3363 = icmp ne i64 %t3362, 1
  br i1 %t3363, label %then1222, label %else1223
then1222:
  ret i64 257
else1223:
  %t3364 = or i64 512, %t3329
  %t3365 = and i64 %t3364, 7
  %t3366 = icmp eq i64 %t3365, 0
  br i1 %t3366, label %fixfast1224, label %fixslow1225
fixfast1224:
  %t3367 = icmp slt i64 512, %t3329
  %t3368 = select i1 %t3367, i64 257, i64 1
  br label %fixmerge1226
fixslow1225:
  %t3369 = call i64 @rt_lt(i64 512, i64 %t3329)
  br label %fixmerge1226
fixmerge1226:
  %t3370 = phi i64 [ %t3368, %fixfast1224 ], [ %t3369, %fixslow1225 ]
  %t3371 = icmp ne i64 %t3370, 1
  br i1 %t3371, label %then1227, label %else1228
then1227:
  %t3372 = or i64 %t3329, 568
  %t3373 = and i64 %t3372, 7
  %t3374 = icmp eq i64 %t3373, 0
  br i1 %t3374, label %fixfast1230, label %fixslow1231
fixfast1230:
  %t3375 = icmp slt i64 %t3329, 568
  %t3376 = select i1 %t3375, i64 257, i64 1
  br label %fixmerge1232
fixslow1231:
  %t3377 = call i64 @rt_lt(i64 %t3329, i64 568)
  br label %fixmerge1232
fixmerge1232:
  %t3378 = phi i64 [ %t3376, %fixfast1230 ], [ %t3377, %fixslow1231 ]
  br label %merge1229
else1228:
  br label %merge1229
merge1229:
  %t3379 = phi i64 [ %t3378, %fixmerge1232 ], [ 1, %else1228 ]
  %t3380 = icmp ne i64 %t3379, 1
  br i1 %t3380, label %then1233, label %else1234
then1233:
  ret i64 257
else1234:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-hex"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3384 = icmp eq i64 %argc, 4
  br i1 %t3384, label %argok1236, label %arityerr1235
arityerr1235:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.205)
  unreachable
argok1236:
  %t3385 = or i64 %a2, %a1
  %t3386 = and i64 %t3385, 7
  %t3387 = icmp eq i64 %t3386, 0
  br i1 %t3387, label %fixfast1237, label %fixslow1238
fixfast1237:
  %t3388 = icmp slt i64 %a2, %a1
  %t3389 = select i1 %t3388, i64 257, i64 1
  br label %fixmerge1239
fixslow1238:
  %t3390 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1239
fixmerge1239:
  %t3391 = phi i64 [ %t3389, %fixfast1237 ], [ %t3390, %fixslow1238 ]
  %t3392 = icmp ne i64 %t3391, 1
  br i1 %t3392, label %then1240, label %else1241
then1240:
  %t3393 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t3394 = call i64 @rt_char_to_integer(i64 %t3393)
  %t3395 = or i64 %t3394, 472
  %t3396 = and i64 %t3395, 7
  %t3397 = icmp eq i64 %t3396, 0
  br i1 %t3397, label %fixfast1242, label %fixslow1243
fixfast1242:
  %t3398 = icmp eq i64 %t3394, 472
  %t3399 = select i1 %t3398, i64 257, i64 1
  br label %fixmerge1244
fixslow1243:
  %t3400 = call i64 @rt_num_eq(i64 %t3394, i64 472)
  br label %fixmerge1244
fixmerge1244:
  %t3401 = phi i64 [ %t3399, %fixfast1242 ], [ %t3400, %fixslow1243 ]
  %t3402 = icmp ne i64 %t3401, 1
  br i1 %t3402, label %then1245, label %else1246
then1245:
  %t3403 = or i64 %a2, 8
  %t3404 = and i64 %t3403, 7
  %t3405 = icmp eq i64 %t3404, 0
  br i1 %t3405, label %fixfast1247, label %fixslow1248
fixfast1247:
  %t3406 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3407 = extractvalue {i64, i1} %t3406, 0
  %t3408 = extractvalue {i64, i1} %t3406, 1
  br i1 %t3408, label %fixslow1248, label %fixmerge1249
fixslow1248:
  %t3409 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1249
fixmerge1249:
  %t3410 = phi i64 [ %t3407, %fixfast1247 ], [ %t3409, %fixslow1248 ]
  %t3411 = call i64 @rt_cons(i64 %a3, i64 %t3410)
  ret i64 %t3411
else1246:
  %t3412 = or i64 %a2, 8
  %t3413 = and i64 %t3412, 7
  %t3414 = icmp eq i64 %t3413, 0
  br i1 %t3414, label %fixfast1250, label %fixslow1251
fixfast1250:
  %t3415 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3416 = extractvalue {i64, i1} %t3415, 0
  %t3417 = extractvalue {i64, i1} %t3415, 1
  br i1 %t3417, label %fixslow1251, label %fixmerge1252
fixslow1251:
  %t3418 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1252
fixmerge1252:
  %t3419 = phi i64 [ %t3416, %fixfast1250 ], [ %t3418, %fixslow1251 ]
  %t3420 = or i64 %a3, 128
  %t3421 = and i64 %t3420, 7
  %t3422 = icmp eq i64 %t3421, 0
  br i1 %t3422, label %fixfast1253, label %fixslow1254
fixfast1253:
  %t3423 = ashr i64 %a3, 3
  %t3424 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t3423, i64 128)
  %t3425 = extractvalue {i64, i1} %t3424, 0
  %t3426 = extractvalue {i64, i1} %t3424, 1
  br i1 %t3426, label %fixslow1254, label %fixmerge1255
fixslow1254:
  %t3427 = call i64 @rt_mul(i64 %a3, i64 128)
  br label %fixmerge1255
fixmerge1255:
  %t3428 = phi i64 [ %t3425, %fixfast1253 ], [ %t3427, %fixslow1254 ]
  %t3429 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t3430 = load i64, ptr @"emit.internal:rd-hex-digit"
  call void @rt_check_callable(i64 %t3430)
  %t3431 = and i64 %t3430, -8
  %t3432 = inttoptr i64 %t3431 to ptr
  %t3433 = load i64, ptr %t3432
  %t3434 = inttoptr i64 %t3433 to ptr
  %t3435 = call fastcc i64%t3434(i64 %t3430, i64 1, i64 %t3429, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3436 = or i64 %t3428, %t3435
  %t3437 = and i64 %t3436, 7
  %t3438 = icmp eq i64 %t3437, 0
  br i1 %t3438, label %fixfast1256, label %fixslow1257
fixfast1256:
  %t3439 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3428, i64 %t3435)
  %t3440 = extractvalue {i64, i1} %t3439, 0
  %t3441 = extractvalue {i64, i1} %t3439, 1
  br i1 %t3441, label %fixslow1257, label %fixmerge1258
fixslow1257:
  %t3442 = call i64 @rt_add(i64 %t3428, i64 %t3435)
  br label %fixmerge1258
fixmerge1258:
  %t3443 = phi i64 [ %t3440, %fixfast1256 ], [ %t3442, %fixslow1257 ]
  %t3444 = load i64, ptr @"emit.internal:rd-hex"
  call void @rt_check_callable(i64 %t3444)
  %t3445 = and i64 %t3444, -8
  %t3446 = inttoptr i64 %t3445 to ptr
  %t3447 = load i64, ptr %t3446
  %t3448 = inttoptr i64 %t3447 to ptr
  %t3449 = musttail call fastcc i64 %t3448(i64 %t3444, i64 4, i64 %a0, i64 %a1, i64 %t3419, i64 %t3443, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3449
else1241:
  %t3450 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t3450)
  %t3451 = and i64 %t3450, -8
  %t3452 = inttoptr i64 %t3451 to ptr
  %t3453 = load i64, ptr %t3452
  %t3454 = inttoptr i64 %t3453 to ptr
  %t3455 = call fastcc i64%t3454(i64 %t3450, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3456 = icmp ne i64 %t3455, 1
  br i1 %t3456, label %then1259, label %else1260
then1259:
  %t3457 = call i64 @rt_string_length(i64 %t3455)
  %t3458 = load i64, ptr @"emit.internal:rd-hex"
  call void @rt_check_callable(i64 %t3458)
  %t3459 = and i64 %t3458, -8
  %t3460 = inttoptr i64 %t3459 to ptr
  %t3461 = load i64, ptr %t3460
  %t3462 = inttoptr i64 %t3461 to ptr
  %t3463 = musttail call fastcc i64 %t3462(i64 %t3458, i64 4, i64 %t3455, i64 %t3457, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3463
else1260:
  %t3464 = call i64 @rt_cons(i64 %a3, i64 %a2)
  ret i64 %t3464
}

define fastcc i64 @"emit.internal:code:rd-str-esc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3468 = icmp eq i64 %argc, 1
  br i1 %t3468, label %argok1262, label %arityerr1261
arityerr1261:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.207)
  unreachable
argok1262:
  %t3469 = call i64 @rt_char_to_integer(i64 %a0)
  %t3470 = or i64 %t3469, 776
  %t3471 = and i64 %t3470, 7
  %t3472 = icmp eq i64 %t3471, 0
  br i1 %t3472, label %fixfast1263, label %fixslow1264
fixfast1263:
  %t3473 = icmp eq i64 %t3469, 776
  %t3474 = select i1 %t3473, i64 257, i64 1
  br label %fixmerge1265
fixslow1264:
  %t3475 = call i64 @rt_num_eq(i64 %t3469, i64 776)
  br label %fixmerge1265
fixmerge1265:
  %t3476 = phi i64 [ %t3474, %fixfast1263 ], [ %t3475, %fixslow1264 ]
  %t3477 = icmp ne i64 %t3476, 1
  br i1 %t3477, label %then1266, label %else1267
then1266:
  %t3478 = call i64 @rt_integer_to_char(i64 56)
  ret i64 %t3478
else1267:
  %t3479 = or i64 %t3469, 784
  %t3480 = and i64 %t3479, 7
  %t3481 = icmp eq i64 %t3480, 0
  br i1 %t3481, label %fixfast1268, label %fixslow1269
fixfast1268:
  %t3482 = icmp eq i64 %t3469, 784
  %t3483 = select i1 %t3482, i64 257, i64 1
  br label %fixmerge1270
fixslow1269:
  %t3484 = call i64 @rt_num_eq(i64 %t3469, i64 784)
  br label %fixmerge1270
fixmerge1270:
  %t3485 = phi i64 [ %t3483, %fixfast1268 ], [ %t3484, %fixslow1269 ]
  %t3486 = icmp ne i64 %t3485, 1
  br i1 %t3486, label %then1271, label %else1272
then1271:
  %t3487 = call i64 @rt_integer_to_char(i64 64)
  ret i64 %t3487
else1272:
  %t3488 = or i64 %t3469, 880
  %t3489 = and i64 %t3488, 7
  %t3490 = icmp eq i64 %t3489, 0
  br i1 %t3490, label %fixfast1273, label %fixslow1274
fixfast1273:
  %t3491 = icmp eq i64 %t3469, 880
  %t3492 = select i1 %t3491, i64 257, i64 1
  br label %fixmerge1275
fixslow1274:
  %t3493 = call i64 @rt_num_eq(i64 %t3469, i64 880)
  br label %fixmerge1275
fixmerge1275:
  %t3494 = phi i64 [ %t3492, %fixfast1273 ], [ %t3493, %fixslow1274 ]
  %t3495 = icmp ne i64 %t3494, 1
  br i1 %t3495, label %then1276, label %else1277
then1276:
  %t3496 = call i64 @rt_integer_to_char(i64 80)
  ret i64 %t3496
else1277:
  %t3497 = or i64 %t3469, 928
  %t3498 = and i64 %t3497, 7
  %t3499 = icmp eq i64 %t3498, 0
  br i1 %t3499, label %fixfast1278, label %fixslow1279
fixfast1278:
  %t3500 = icmp eq i64 %t3469, 928
  %t3501 = select i1 %t3500, i64 257, i64 1
  br label %fixmerge1280
fixslow1279:
  %t3502 = call i64 @rt_num_eq(i64 %t3469, i64 928)
  br label %fixmerge1280
fixmerge1280:
  %t3503 = phi i64 [ %t3501, %fixfast1278 ], [ %t3502, %fixslow1279 ]
  %t3504 = icmp ne i64 %t3503, 1
  br i1 %t3504, label %then1281, label %else1282
then1281:
  %t3505 = call i64 @rt_integer_to_char(i64 72)
  ret i64 %t3505
else1282:
  %t3506 = or i64 %t3469, 912
  %t3507 = and i64 %t3506, 7
  %t3508 = icmp eq i64 %t3507, 0
  br i1 %t3508, label %fixfast1283, label %fixslow1284
fixfast1283:
  %t3509 = icmp eq i64 %t3469, 912
  %t3510 = select i1 %t3509, i64 257, i64 1
  br label %fixmerge1285
fixslow1284:
  %t3511 = call i64 @rt_num_eq(i64 %t3469, i64 912)
  br label %fixmerge1285
fixmerge1285:
  %t3512 = phi i64 [ %t3510, %fixfast1283 ], [ %t3511, %fixslow1284 ]
  %t3513 = icmp ne i64 %t3512, 1
  br i1 %t3513, label %then1286, label %else1287
then1286:
  %t3514 = call i64 @rt_integer_to_char(i64 104)
  ret i64 %t3514
else1287:
  ret i64 %a0
}

define fastcc i64 @"emit.internal:code:rd-intraline"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3518 = icmp eq i64 %argc, 3
  br i1 %t3518, label %argok1289, label %arityerr1288
arityerr1288:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.209)
  unreachable
argok1289:
  %t3519 = or i64 %a2, %a1
  %t3520 = and i64 %t3519, 7
  %t3521 = icmp eq i64 %t3520, 0
  br i1 %t3521, label %fixfast1290, label %fixslow1291
fixfast1290:
  %t3522 = icmp slt i64 %a2, %a1
  %t3523 = select i1 %t3522, i64 257, i64 1
  br label %fixmerge1292
fixslow1291:
  %t3524 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1292
fixmerge1292:
  %t3525 = phi i64 [ %t3523, %fixfast1290 ], [ %t3524, %fixslow1291 ]
  %t3526 = icmp ne i64 %t3525, 1
  br i1 %t3526, label %then1293, label %else1294
then1293:
  %t3527 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t3528 = call i64 @rt_char_to_integer(i64 %t3527)
  %t3529 = or i64 %t3528, 256
  %t3530 = and i64 %t3529, 7
  %t3531 = icmp eq i64 %t3530, 0
  br i1 %t3531, label %fixfast1295, label %fixslow1296
fixfast1295:
  %t3532 = icmp eq i64 %t3528, 256
  %t3533 = select i1 %t3532, i64 257, i64 1
  br label %fixmerge1297
fixslow1296:
  %t3534 = call i64 @rt_num_eq(i64 %t3528, i64 256)
  br label %fixmerge1297
fixmerge1297:
  %t3535 = phi i64 [ %t3533, %fixfast1295 ], [ %t3534, %fixslow1296 ]
  %t3536 = icmp ne i64 %t3535, 1
  br i1 %t3536, label %then1298, label %else1299
then1298:
  br label %merge1300
else1299:
  %t3537 = or i64 %t3528, 72
  %t3538 = and i64 %t3537, 7
  %t3539 = icmp eq i64 %t3538, 0
  br i1 %t3539, label %fixfast1301, label %fixslow1302
fixfast1301:
  %t3540 = icmp eq i64 %t3528, 72
  %t3541 = select i1 %t3540, i64 257, i64 1
  br label %fixmerge1303
fixslow1302:
  %t3542 = call i64 @rt_num_eq(i64 %t3528, i64 72)
  br label %fixmerge1303
fixmerge1303:
  %t3543 = phi i64 [ %t3541, %fixfast1301 ], [ %t3542, %fixslow1302 ]
  br label %merge1300
merge1300:
  %t3544 = phi i64 [ 257, %then1298 ], [ %t3543, %fixmerge1303 ]
  %t3545 = icmp ne i64 %t3544, 1
  br i1 %t3545, label %then1304, label %else1305
then1304:
  %t3546 = or i64 %a2, 8
  %t3547 = and i64 %t3546, 7
  %t3548 = icmp eq i64 %t3547, 0
  br i1 %t3548, label %fixfast1306, label %fixslow1307
fixfast1306:
  %t3549 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3550 = extractvalue {i64, i1} %t3549, 0
  %t3551 = extractvalue {i64, i1} %t3549, 1
  br i1 %t3551, label %fixslow1307, label %fixmerge1308
fixslow1307:
  %t3552 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1308
fixmerge1308:
  %t3553 = phi i64 [ %t3550, %fixfast1306 ], [ %t3552, %fixslow1307 ]
  %t3554 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3554)
  %t3555 = and i64 %t3554, -8
  %t3556 = inttoptr i64 %t3555 to ptr
  %t3557 = load i64, ptr %t3556
  %t3558 = inttoptr i64 %t3557 to ptr
  %t3559 = musttail call fastcc i64 %t3558(i64 %t3554, i64 3, i64 %a0, i64 %a1, i64 %t3553, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3559
else1305:
  ret i64 %a2
else1294:
  %t3560 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t3560)
  %t3561 = and i64 %t3560, -8
  %t3562 = inttoptr i64 %t3561 to ptr
  %t3563 = load i64, ptr %t3562
  %t3564 = inttoptr i64 %t3563 to ptr
  %t3565 = call fastcc i64%t3564(i64 %t3560, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3566 = icmp ne i64 %t3565, 1
  br i1 %t3566, label %then1309, label %else1310
then1309:
  %t3567 = call i64 @rt_string_length(i64 %t3565)
  %t3568 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3568)
  %t3569 = and i64 %t3568, -8
  %t3570 = inttoptr i64 %t3569 to ptr
  %t3571 = load i64, ptr %t3570
  %t3572 = inttoptr i64 %t3571 to ptr
  %t3573 = musttail call fastcc i64 %t3572(i64 %t3568, i64 3, i64 %t3565, i64 %t3567, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3573
else1310:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-line-continuation"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3577 = icmp eq i64 %argc, 3
  br i1 %t3577, label %argok1312, label %arityerr1311
arityerr1311:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.211)
  unreachable
argok1312:
  %t3578 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3578)
  %t3579 = and i64 %t3578, -8
  %t3580 = inttoptr i64 %t3579 to ptr
  %t3581 = load i64, ptr %t3580
  %t3582 = inttoptr i64 %t3581 to ptr
  %t3583 = call fastcc i64%t3582(i64 %t3578, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3584 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t3584)
  %t3585 = and i64 %t3584, -8
  %t3586 = inttoptr i64 %t3585 to ptr
  %t3587 = load i64, ptr %t3586
  %t3588 = inttoptr i64 %t3587 to ptr
  %t3589 = call fastcc i64%t3588(i64 %t3584, i64 3, i64 %a0, i64 %a1, i64 %t3583, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3590 = icmp ne i64 %t3589, 1
  br i1 %t3590, label %then1313, label %else1314
then1313:
  %t3591 = call i64 @rt_string_ref(i64 %t3589, i64 %t3583)
  %t3592 = call i64 @rt_char_to_integer(i64 %t3591)
  %t3593 = call i64 @rt_string_length(i64 %t3589)
  %t3594 = or i64 %t3592, 80
  %t3595 = and i64 %t3594, 7
  %t3596 = icmp eq i64 %t3595, 0
  br i1 %t3596, label %fixfast1315, label %fixslow1316
fixfast1315:
  %t3597 = icmp eq i64 %t3592, 80
  %t3598 = select i1 %t3597, i64 257, i64 1
  br label %fixmerge1317
fixslow1316:
  %t3599 = call i64 @rt_num_eq(i64 %t3592, i64 80)
  br label %fixmerge1317
fixmerge1317:
  %t3600 = phi i64 [ %t3598, %fixfast1315 ], [ %t3599, %fixslow1316 ]
  %t3601 = icmp ne i64 %t3600, 1
  br i1 %t3601, label %then1318, label %else1319
then1318:
  %t3602 = or i64 %t3583, 8
  %t3603 = and i64 %t3602, 7
  %t3604 = icmp eq i64 %t3603, 0
  br i1 %t3604, label %fixfast1320, label %fixslow1321
fixfast1320:
  %t3605 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3583, i64 8)
  %t3606 = extractvalue {i64, i1} %t3605, 0
  %t3607 = extractvalue {i64, i1} %t3605, 1
  br i1 %t3607, label %fixslow1321, label %fixmerge1322
fixslow1321:
  %t3608 = call i64 @rt_add(i64 %t3583, i64 8)
  br label %fixmerge1322
fixmerge1322:
  %t3609 = phi i64 [ %t3606, %fixfast1320 ], [ %t3608, %fixslow1321 ]
  %t3610 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3610)
  %t3611 = and i64 %t3610, -8
  %t3612 = inttoptr i64 %t3611 to ptr
  %t3613 = load i64, ptr %t3612
  %t3614 = inttoptr i64 %t3613 to ptr
  %t3615 = musttail call fastcc i64 %t3614(i64 %t3610, i64 3, i64 %t3589, i64 %t3593, i64 %t3609, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3615
else1319:
  %t3616 = or i64 %t3592, 104
  %t3617 = and i64 %t3616, 7
  %t3618 = icmp eq i64 %t3617, 0
  br i1 %t3618, label %fixfast1323, label %fixslow1324
fixfast1323:
  %t3619 = icmp eq i64 %t3592, 104
  %t3620 = select i1 %t3619, i64 257, i64 1
  br label %fixmerge1325
fixslow1324:
  %t3621 = call i64 @rt_num_eq(i64 %t3592, i64 104)
  br label %fixmerge1325
fixmerge1325:
  %t3622 = phi i64 [ %t3620, %fixfast1323 ], [ %t3621, %fixslow1324 ]
  %t3623 = icmp ne i64 %t3622, 1
  br i1 %t3623, label %then1326, label %else1327
then1326:
  %t3624 = or i64 %t3583, 8
  %t3625 = and i64 %t3624, 7
  %t3626 = icmp eq i64 %t3625, 0
  br i1 %t3626, label %fixfast1328, label %fixslow1329
fixfast1328:
  %t3627 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3583, i64 8)
  %t3628 = extractvalue {i64, i1} %t3627, 0
  %t3629 = extractvalue {i64, i1} %t3627, 1
  br i1 %t3629, label %fixslow1329, label %fixmerge1330
fixslow1329:
  %t3630 = call i64 @rt_add(i64 %t3583, i64 8)
  br label %fixmerge1330
fixmerge1330:
  %t3631 = phi i64 [ %t3628, %fixfast1328 ], [ %t3630, %fixslow1329 ]
  %t3632 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t3632)
  %t3633 = and i64 %t3632, -8
  %t3634 = inttoptr i64 %t3633 to ptr
  %t3635 = load i64, ptr %t3634
  %t3636 = inttoptr i64 %t3635 to ptr
  %t3637 = call fastcc i64%t3636(i64 %t3632, i64 3, i64 %t3589, i64 %t3593, i64 %t3631, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3638 = icmp ne i64 %t3637, 1
  br i1 %t3638, label %then1331, label %else1332
then1331:
  %t3639 = or i64 %t3583, 8
  %t3640 = and i64 %t3639, 7
  %t3641 = icmp eq i64 %t3640, 0
  br i1 %t3641, label %fixfast1334, label %fixslow1335
fixfast1334:
  %t3642 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3583, i64 8)
  %t3643 = extractvalue {i64, i1} %t3642, 0
  %t3644 = extractvalue {i64, i1} %t3642, 1
  br i1 %t3644, label %fixslow1335, label %fixmerge1336
fixslow1335:
  %t3645 = call i64 @rt_add(i64 %t3583, i64 8)
  br label %fixmerge1336
fixmerge1336:
  %t3646 = phi i64 [ %t3643, %fixfast1334 ], [ %t3645, %fixslow1335 ]
  %t3647 = call i64 @rt_string_ref(i64 %t3637, i64 %t3646)
  %t3648 = call i64 @rt_char_to_integer(i64 %t3647)
  %t3649 = or i64 %t3648, 80
  %t3650 = and i64 %t3649, 7
  %t3651 = icmp eq i64 %t3650, 0
  br i1 %t3651, label %fixfast1337, label %fixslow1338
fixfast1337:
  %t3652 = icmp eq i64 %t3648, 80
  %t3653 = select i1 %t3652, i64 257, i64 1
  br label %fixmerge1339
fixslow1338:
  %t3654 = call i64 @rt_num_eq(i64 %t3648, i64 80)
  br label %fixmerge1339
fixmerge1339:
  %t3655 = phi i64 [ %t3653, %fixfast1337 ], [ %t3654, %fixslow1338 ]
  br label %merge1333
else1332:
  br label %merge1333
merge1333:
  %t3656 = phi i64 [ %t3655, %fixmerge1339 ], [ 1, %else1332 ]
  %t3657 = icmp ne i64 %t3656, 1
  br i1 %t3657, label %then1340, label %else1341
then1340:
  %t3658 = call i64 @rt_string_length(i64 %t3637)
  %t3659 = or i64 %t3583, 16
  %t3660 = and i64 %t3659, 7
  %t3661 = icmp eq i64 %t3660, 0
  br i1 %t3661, label %fixfast1342, label %fixslow1343
fixfast1342:
  %t3662 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3583, i64 16)
  %t3663 = extractvalue {i64, i1} %t3662, 0
  %t3664 = extractvalue {i64, i1} %t3662, 1
  br i1 %t3664, label %fixslow1343, label %fixmerge1344
fixslow1343:
  %t3665 = call i64 @rt_add(i64 %t3583, i64 16)
  br label %fixmerge1344
fixmerge1344:
  %t3666 = phi i64 [ %t3663, %fixfast1342 ], [ %t3665, %fixslow1343 ]
  %t3667 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3667)
  %t3668 = and i64 %t3667, -8
  %t3669 = inttoptr i64 %t3668 to ptr
  %t3670 = load i64, ptr %t3669
  %t3671 = inttoptr i64 %t3670 to ptr
  %t3672 = musttail call fastcc i64 %t3671(i64 %t3667, i64 3, i64 %t3637, i64 %t3658, i64 %t3666, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3672
else1341:
  %t3673 = or i64 %t3583, 8
  %t3674 = and i64 %t3673, 7
  %t3675 = icmp eq i64 %t3674, 0
  br i1 %t3675, label %fixfast1345, label %fixslow1346
fixfast1345:
  %t3676 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3583, i64 8)
  %t3677 = extractvalue {i64, i1} %t3676, 0
  %t3678 = extractvalue {i64, i1} %t3676, 1
  br i1 %t3678, label %fixslow1346, label %fixmerge1347
fixslow1346:
  %t3679 = call i64 @rt_add(i64 %t3583, i64 8)
  br label %fixmerge1347
fixmerge1347:
  %t3680 = phi i64 [ %t3677, %fixfast1345 ], [ %t3679, %fixslow1346 ]
  %t3681 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3681)
  %t3682 = and i64 %t3681, -8
  %t3683 = inttoptr i64 %t3682 to ptr
  %t3684 = load i64, ptr %t3683
  %t3685 = inttoptr i64 %t3684 to ptr
  %t3686 = musttail call fastcc i64 %t3685(i64 %t3681, i64 3, i64 %t3589, i64 %t3593, i64 %t3680, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3686
else1327:
  ret i64 1
else1314:
  ret i64 1
}

define fastcc i64 @"emit.internal:code_1159"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3690 = icmp eq i64 %argc, 4
  br i1 %t3690, label %argok1349, label %arityerr1348
arityerr1348:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.213)
  unreachable
argok1349:
  %t3691 = or i64 %a2, %a1
  %t3692 = and i64 %t3691, 7
  %t3693 = icmp eq i64 %t3692, 0
  br i1 %t3693, label %fixfast1350, label %fixslow1351
fixfast1350:
  %t3694 = icmp slt i64 %a2, %a1
  %t3695 = select i1 %t3694, i64 257, i64 1
  br label %fixmerge1352
fixslow1351:
  %t3696 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1352
fixmerge1352:
  %t3697 = phi i64 [ %t3695, %fixfast1350 ], [ %t3696, %fixslow1351 ]
  %t3698 = icmp ne i64 %t3697, 1
  br i1 %t3698, label %then1353, label %else1354
then1353:
  %t3699 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t3700 = call i64 @rt_char_to_integer(i64 %t3699)
  %t3701 = or i64 %t3700, 272
  %t3702 = and i64 %t3701, 7
  %t3703 = icmp eq i64 %t3702, 0
  br i1 %t3703, label %fixfast1355, label %fixslow1356
fixfast1355:
  %t3704 = icmp eq i64 %t3700, 272
  %t3705 = select i1 %t3704, i64 257, i64 1
  br label %fixmerge1357
fixslow1356:
  %t3706 = call i64 @rt_num_eq(i64 %t3700, i64 272)
  br label %fixmerge1357
fixmerge1357:
  %t3707 = phi i64 [ %t3705, %fixfast1355 ], [ %t3706, %fixslow1356 ]
  %t3708 = icmp ne i64 %t3707, 1
  br i1 %t3708, label %then1358, label %else1359
then1358:
  %t3709 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t3709)
  %t3710 = and i64 %t3709, -8
  %t3711 = inttoptr i64 %t3710 to ptr
  %t3712 = load i64, ptr %t3711
  %t3713 = inttoptr i64 %t3712 to ptr
  %t3714 = call fastcc i64%t3713(i64 %t3709, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3715 = call i64 @rt_list_to_string(i64 %t3714)
  %t3716 = or i64 %a2, 8
  %t3717 = and i64 %t3716, 7
  %t3718 = icmp eq i64 %t3717, 0
  br i1 %t3718, label %fixfast1360, label %fixslow1361
fixfast1360:
  %t3719 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3720 = extractvalue {i64, i1} %t3719, 0
  %t3721 = extractvalue {i64, i1} %t3719, 1
  br i1 %t3721, label %fixslow1361, label %fixmerge1362
fixslow1361:
  %t3722 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1362
fixmerge1362:
  %t3723 = phi i64 [ %t3720, %fixfast1360 ], [ %t3722, %fixslow1361 ]
  %t3724 = call i64 @rt_cons(i64 %t3715, i64 %t3723)
  ret i64 %t3724
else1359:
  %t3725 = or i64 %t3700, 736
  %t3726 = and i64 %t3725, 7
  %t3727 = icmp eq i64 %t3726, 0
  br i1 %t3727, label %fixfast1363, label %fixslow1364
fixfast1363:
  %t3728 = icmp eq i64 %t3700, 736
  %t3729 = select i1 %t3728, i64 257, i64 1
  br label %fixmerge1365
fixslow1364:
  %t3730 = call i64 @rt_num_eq(i64 %t3700, i64 736)
  br label %fixmerge1365
fixmerge1365:
  %t3731 = phi i64 [ %t3729, %fixfast1363 ], [ %t3730, %fixslow1364 ]
  %t3732 = icmp ne i64 %t3731, 1
  br i1 %t3732, label %then1366, label %else1367
then1366:
  %t3733 = or i64 %a2, 8
  %t3734 = and i64 %t3733, 7
  %t3735 = icmp eq i64 %t3734, 0
  br i1 %t3735, label %fixfast1368, label %fixslow1369
fixfast1368:
  %t3736 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3737 = extractvalue {i64, i1} %t3736, 0
  %t3738 = extractvalue {i64, i1} %t3736, 1
  br i1 %t3738, label %fixslow1369, label %fixmerge1370
fixslow1369:
  %t3739 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1370
fixmerge1370:
  %t3740 = phi i64 [ %t3737, %fixfast1368 ], [ %t3739, %fixslow1369 ]
  %t3741 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t3741)
  %t3742 = and i64 %t3741, -8
  %t3743 = inttoptr i64 %t3742 to ptr
  %t3744 = load i64, ptr %t3743
  %t3745 = inttoptr i64 %t3744 to ptr
  %t3746 = call fastcc i64%t3745(i64 %t3741, i64 3, i64 %a0, i64 %a1, i64 %t3740, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3747 = call i64 @rt_not(i64 %t3746)
  %t3748 = icmp ne i64 %t3747, 1
  br i1 %t3748, label %then1371, label %else1372
then1371:
  %t3749 = load i64, ptr @.sym.slot.215
  %t3750 = icmp eq i64 %t3749, 0
  br i1 %t3750, label %intern1373, label %interned1374
intern1373:
  %t3751 = call i64 @rt_intern(ptr @.str.sym.214)
  store i64 %t3751, ptr @.sym.slot.215
  br label %interned1374
interned1374:
  %t3752 = phi i64 [ %t3749, %then1371 ], [ %t3751, %intern1373 ]
  %t3753 = and i64 %self, -8
  %t3754 = inttoptr i64 %t3753 to ptr
  %t3755 = getelementptr i64, ptr %t3754, i64 1
  %t3756 = load i64, ptr %t3755
  %t3757 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3757)
  %t3758 = and i64 %t3757, -8
  %t3759 = inttoptr i64 %t3758 to ptr
  %t3760 = load i64, ptr %t3759
  %t3761 = inttoptr i64 %t3760 to ptr
  %t3762 = musttail call fastcc i64 %t3761(i64 %t3757, i64 2, i64 %t3752, i64 %t3756, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3762
else1372:
  %t3763 = call i64 @rt_string_length(i64 %t3746)
  %t3764 = or i64 %a2, 8
  %t3765 = and i64 %t3764, 7
  %t3766 = icmp eq i64 %t3765, 0
  br i1 %t3766, label %fixfast1375, label %fixslow1376
fixfast1375:
  %t3767 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3768 = extractvalue {i64, i1} %t3767, 0
  %t3769 = extractvalue {i64, i1} %t3767, 1
  br i1 %t3769, label %fixslow1376, label %fixmerge1377
fixslow1376:
  %t3770 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1377
fixmerge1377:
  %t3771 = phi i64 [ %t3768, %fixfast1375 ], [ %t3770, %fixslow1376 ]
  %t3772 = call i64 @rt_string_ref(i64 %t3746, i64 %t3771)
  %t3773 = or i64 %a2, 8
  %t3774 = and i64 %t3773, 7
  %t3775 = icmp eq i64 %t3774, 0
  br i1 %t3775, label %fixfast1378, label %fixslow1379
fixfast1378:
  %t3776 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3777 = extractvalue {i64, i1} %t3776, 0
  %t3778 = extractvalue {i64, i1} %t3776, 1
  br i1 %t3778, label %fixslow1379, label %fixmerge1380
fixslow1379:
  %t3779 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1380
fixmerge1380:
  %t3780 = phi i64 [ %t3777, %fixfast1378 ], [ %t3779, %fixslow1379 ]
  %t3781 = load i64, ptr @"emit.internal:rd-line-continuation"
  call void @rt_check_callable(i64 %t3781)
  %t3782 = and i64 %t3781, -8
  %t3783 = inttoptr i64 %t3782 to ptr
  %t3784 = load i64, ptr %t3783
  %t3785 = inttoptr i64 %t3784 to ptr
  %t3786 = call fastcc i64%t3785(i64 %t3781, i64 3, i64 %t3746, i64 %t3763, i64 %t3780, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3787 = icmp ne i64 %t3786, 1
  br i1 %t3787, label %then1381, label %else1382
then1381:
  %t3788 = musttail call fastcc i64 @"emit.internal:code_1159"(i64 %self, i64 4, i64 %t3746, i64 %t3763, i64 %t3786, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3788
else1382:
  %t3789 = call i64 @rt_char_to_integer(i64 %t3772)
  %t3790 = or i64 %t3789, 960
  %t3791 = and i64 %t3790, 7
  %t3792 = icmp eq i64 %t3791, 0
  br i1 %t3792, label %fixfast1383, label %fixslow1384
fixfast1383:
  %t3793 = icmp eq i64 %t3789, 960
  %t3794 = select i1 %t3793, i64 257, i64 1
  br label %fixmerge1385
fixslow1384:
  %t3795 = call i64 @rt_num_eq(i64 %t3789, i64 960)
  br label %fixmerge1385
fixmerge1385:
  %t3796 = phi i64 [ %t3794, %fixfast1383 ], [ %t3795, %fixslow1384 ]
  %t3797 = icmp ne i64 %t3796, 1
  br i1 %t3797, label %then1386, label %else1387
then1386:
  %t3798 = or i64 %a2, 16
  %t3799 = and i64 %t3798, 7
  %t3800 = icmp eq i64 %t3799, 0
  br i1 %t3800, label %fixfast1388, label %fixslow1389
fixfast1388:
  %t3801 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t3802 = extractvalue {i64, i1} %t3801, 0
  %t3803 = extractvalue {i64, i1} %t3801, 1
  br i1 %t3803, label %fixslow1389, label %fixmerge1390
fixslow1389:
  %t3804 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge1390
fixmerge1390:
  %t3805 = phi i64 [ %t3802, %fixfast1388 ], [ %t3804, %fixslow1389 ]
  %t3806 = load i64, ptr @"emit.internal:rd-hex"
  call void @rt_check_callable(i64 %t3806)
  %t3807 = and i64 %t3806, -8
  %t3808 = inttoptr i64 %t3807 to ptr
  %t3809 = load i64, ptr %t3808
  %t3810 = inttoptr i64 %t3809 to ptr
  %t3811 = call fastcc i64%t3810(i64 %t3806, i64 4, i64 %t3746, i64 %t3763, i64 %t3805, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3812 = call i64 @rt_cdr(i64 %t3811)
  %t3813 = call i64 @rt_car(i64 %t3811)
  %t3814 = call i64 @rt_integer_to_char(i64 %t3813)
  %t3815 = call i64 @rt_cons(i64 %t3814, i64 %a3)
  %t3816 = musttail call fastcc i64 @"emit.internal:code_1159"(i64 %self, i64 4, i64 %t3746, i64 %t3763, i64 %t3812, i64 %t3815, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3816
else1387:
  %t3817 = or i64 %a2, 16
  %t3818 = and i64 %t3817, 7
  %t3819 = icmp eq i64 %t3818, 0
  br i1 %t3819, label %fixfast1391, label %fixslow1392
fixfast1391:
  %t3820 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t3821 = extractvalue {i64, i1} %t3820, 0
  %t3822 = extractvalue {i64, i1} %t3820, 1
  br i1 %t3822, label %fixslow1392, label %fixmerge1393
fixslow1392:
  %t3823 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge1393
fixmerge1393:
  %t3824 = phi i64 [ %t3821, %fixfast1391 ], [ %t3823, %fixslow1392 ]
  %t3825 = load i64, ptr @"emit.internal:rd-str-esc"
  call void @rt_check_callable(i64 %t3825)
  %t3826 = and i64 %t3825, -8
  %t3827 = inttoptr i64 %t3826 to ptr
  %t3828 = load i64, ptr %t3827
  %t3829 = inttoptr i64 %t3828 to ptr
  %t3830 = call fastcc i64%t3829(i64 %t3825, i64 1, i64 %t3772, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3831 = call i64 @rt_cons(i64 %t3830, i64 %a3)
  %t3832 = musttail call fastcc i64 @"emit.internal:code_1159"(i64 %self, i64 4, i64 %t3746, i64 %t3763, i64 %t3824, i64 %t3831, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3832
else1367:
  %t3833 = or i64 %a2, 8
  %t3834 = and i64 %t3833, 7
  %t3835 = icmp eq i64 %t3834, 0
  br i1 %t3835, label %fixfast1394, label %fixslow1395
fixfast1394:
  %t3836 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3837 = extractvalue {i64, i1} %t3836, 0
  %t3838 = extractvalue {i64, i1} %t3836, 1
  br i1 %t3838, label %fixslow1395, label %fixmerge1396
fixslow1395:
  %t3839 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1396
fixmerge1396:
  %t3840 = phi i64 [ %t3837, %fixfast1394 ], [ %t3839, %fixslow1395 ]
  %t3841 = call i64 @rt_cons(i64 %t3699, i64 %a3)
  %t3842 = musttail call fastcc i64 @"emit.internal:code_1159"(i64 %self, i64 4, i64 %a0, i64 %a1, i64 %t3840, i64 %t3841, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3842
else1354:
  %t3843 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t3843)
  %t3844 = and i64 %t3843, -8
  %t3845 = inttoptr i64 %t3844 to ptr
  %t3846 = load i64, ptr %t3845
  %t3847 = inttoptr i64 %t3846 to ptr
  %t3848 = call fastcc i64%t3847(i64 %t3843, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3849 = icmp ne i64 %t3848, 1
  br i1 %t3849, label %then1397, label %else1398
then1397:
  %t3850 = call i64 @rt_string_length(i64 %t3848)
  %t3851 = musttail call fastcc i64 @"emit.internal:code_1159"(i64 %self, i64 4, i64 %t3848, i64 %t3850, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3851
else1398:
  %t3852 = load i64, ptr @.sym.slot.215
  %t3853 = icmp eq i64 %t3852, 0
  br i1 %t3853, label %intern1399, label %interned1400
intern1399:
  %t3854 = call i64 @rt_intern(ptr @.str.sym.214)
  store i64 %t3854, ptr @.sym.slot.215
  br label %interned1400
interned1400:
  %t3855 = phi i64 [ %t3852, %else1398 ], [ %t3854, %intern1399 ]
  %t3856 = and i64 %self, -8
  %t3857 = inttoptr i64 %t3856 to ptr
  %t3858 = getelementptr i64, ptr %t3857, i64 1
  %t3859 = load i64, ptr %t3858
  %t3860 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3860)
  %t3861 = and i64 %t3860, -8
  %t3862 = inttoptr i64 %t3861 to ptr
  %t3863 = load i64, ptr %t3862
  %t3864 = inttoptr i64 %t3863 to ptr
  %t3865 = musttail call fastcc i64 %t3864(i64 %t3860, i64 2, i64 %t3855, i64 %t3859, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3865
}

define fastcc i64 @"emit.internal:code:rd-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3866 = icmp eq i64 %argc, 4
  br i1 %t3866, label %argok1402, label %arityerr1401
arityerr1401:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.217)
  unreachable
argok1402:
  %t3867 = call ptr @rt_alloc_words(i64 3)
  %t3868 = ptrtoint ptr %t3867 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1159" to i64), ptr %t3867
  %t3869 = or i64 %t3868, 4
  %t3870 = getelementptr i64, ptr %t3867, i64 1
  store i64 %a3, ptr %t3870
  %t3871 = getelementptr i64, ptr %t3867, i64 2
  store i64 %t3869, ptr %t3871
  %t3872 = musttail call fastcc i64 @"emit.internal:code_1159"(i64 %t3869, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3872
}

define fastcc i64 @"emit.internal:code_1168"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3876 = icmp eq i64 %argc, 1
  br i1 %t3876, label %argok1404, label %arityerr1403
arityerr1403:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.219)
  unreachable
argok1404:
  %t3877 = call i64 @rt_null_p(i64 %a0)
  %t3878 = icmp ne i64 %t3877, 1
  br i1 %t3878, label %then1405, label %else1406
then1405:
  ret i64 1
else1406:
  %t3879 = and i64 %self, -8
  %t3880 = inttoptr i64 %t3879 to ptr
  %t3881 = getelementptr i64, ptr %t3880, i64 1
  %t3882 = load i64, ptr %t3881
  %t3883 = call i64 @rt_car(i64 %a0)
  %t3884 = call i64 @rt_car(i64 %t3883)
  %t3885 = or i64 %t3882, %t3884
  %t3886 = and i64 %t3885, 7
  %t3887 = icmp eq i64 %t3886, 0
  br i1 %t3887, label %fixfast1407, label %fixslow1408
fixfast1407:
  %t3888 = icmp eq i64 %t3882, %t3884
  %t3889 = select i1 %t3888, i64 257, i64 1
  br label %fixmerge1409
fixslow1408:
  %t3890 = call i64 @rt_num_eq(i64 %t3882, i64 %t3884)
  br label %fixmerge1409
fixmerge1409:
  %t3891 = phi i64 [ %t3889, %fixfast1407 ], [ %t3890, %fixslow1408 ]
  %t3892 = icmp ne i64 %t3891, 1
  br i1 %t3892, label %then1410, label %else1411
then1410:
  %t3893 = call i64 @rt_car(i64 %a0)
  ret i64 %t3893
else1411:
  %t3894 = call i64 @rt_cdr(i64 %a0)
  %t3895 = musttail call fastcc i64 @"emit.internal:code_1168"(i64 %self, i64 1, i64 %t3894, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3895
}

define fastcc i64 @"emit.internal:code:rd-label-find"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3896 = icmp eq i64 %argc, 2
  br i1 %t3896, label %argok1413, label %arityerr1412
arityerr1412:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.221)
  unreachable
argok1413:
  %t3897 = call ptr @rt_alloc_words(i64 3)
  %t3898 = ptrtoint ptr %t3897 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1168" to i64), ptr %t3897
  %t3899 = or i64 %t3898, 4
  %t3900 = getelementptr i64, ptr %t3897, i64 1
  store i64 %a1, ptr %t3900
  %t3901 = getelementptr i64, ptr %t3897, i64 2
  store i64 %t3899, ptr %t3901
  %t3902 = call i64 @rt_vector_ref(i64 %a0, i64 8)
  %t3903 = musttail call fastcc i64 @"emit.internal:code_1168"(i64 %t3899, i64 1, i64 %t3902, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3903
}

define fastcc i64 @"emit.internal:code:rd-label-add!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3907 = icmp eq i64 %argc, 2
  br i1 %t3907, label %argok1415, label %arityerr1414
arityerr1414:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.223)
  unreachable
argok1415:
  %t3908 = load i64, ptr @.sym.slot.225
  %t3909 = icmp eq i64 %t3908, 0
  br i1 %t3909, label %intern1416, label %interned1417
intern1416:
  %t3910 = call i64 @rt_intern(ptr @.str.sym.224)
  store i64 %t3910, ptr @.sym.slot.225
  br label %interned1417
interned1417:
  %t3911 = phi i64 [ %t3908, %argok1415 ], [ %t3910, %intern1416 ]
  %t3912 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t3912)
  %t3913 = and i64 %t3912, -8
  %t3914 = inttoptr i64 %t3913 to ptr
  %t3915 = load i64, ptr %t3914
  %t3916 = inttoptr i64 %t3915 to ptr
  %t3917 = call fastcc i64%t3916(i64 %t3912, i64 2, i64 %t3911, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3918 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t3918)
  %t3919 = and i64 %t3918, -8
  %t3920 = inttoptr i64 %t3919 to ptr
  %t3921 = load i64, ptr %t3920
  %t3922 = inttoptr i64 %t3921 to ptr
  %t3923 = call fastcc i64%t3922(i64 %t3918, i64 1, i64 %t3917, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3924 = call i64 @rt_cons(i64 %a1, i64 %t3923)
  %t3925 = call i64 @rt_vector_ref(i64 %a0, i64 8)
  %t3926 = call i64 @rt_cons(i64 %t3924, i64 %t3925)
  %t3927 = call i64 @rt_vector_set(i64 %a0, i64 8, i64 %t3926)
  ret i64 %t3924
}

define fastcc i64 @"emit.internal:code:rd-placeholder"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3931 = icmp eq i64 %argc, 2
  br i1 %t3931, label %argok1419, label %arityerr1418
arityerr1418:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.227)
  unreachable
argok1419:
  %t3932 = call i64 @rt_vector_ref(i64 %a0, i64 16)
  %t3933 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t3933)
  %t3934 = and i64 %t3933, -8
  %t3935 = inttoptr i64 %t3934 to ptr
  %t3936 = load i64, ptr %t3935
  %t3937 = inttoptr i64 %t3936 to ptr
  %t3938 = call fastcc i64%t3937(i64 %t3933, i64 2, i64 %t3932, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3939 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t3939)
  %t3940 = and i64 %t3939, -8
  %t3941 = inttoptr i64 %t3940 to ptr
  %t3942 = load i64, ptr %t3941
  %t3943 = inttoptr i64 %t3942 to ptr
  %t3944 = musttail call fastcc i64 %t3943(i64 %t3939, i64 1, i64 %t3938, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3944
}

define fastcc i64 @"emit.internal:code:rd-placeholder?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3948 = icmp eq i64 %argc, 2
  br i1 %t3948, label %argok1421, label %arityerr1420
arityerr1420:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.229)
  unreachable
argok1421:
  %t3949 = call i64 @rt_vector_p(i64 %a1)
  %t3950 = icmp ne i64 %t3949, 1
  br i1 %t3950, label %then1422, label %else1423
then1422:
  %t3951 = call i64 @rt_vector_length(i64 %a1)
  %t3952 = or i64 %t3951, 16
  %t3953 = and i64 %t3952, 7
  %t3954 = icmp eq i64 %t3953, 0
  br i1 %t3954, label %fixfast1424, label %fixslow1425
fixfast1424:
  %t3955 = icmp eq i64 %t3951, 16
  %t3956 = select i1 %t3955, i64 257, i64 1
  br label %fixmerge1426
fixslow1425:
  %t3957 = call i64 @rt_num_eq(i64 %t3951, i64 16)
  br label %fixmerge1426
fixmerge1426:
  %t3958 = phi i64 [ %t3956, %fixfast1424 ], [ %t3957, %fixslow1425 ]
  %t3959 = icmp ne i64 %t3958, 1
  br i1 %t3959, label %then1427, label %else1428
then1427:
  %t3960 = call i64 @rt_vector_ref(i64 %a1, i64 0)
  %t3961 = call i64 @rt_vector_ref(i64 %a0, i64 16)
  %t3962 = call i64 @rt_eq_p(i64 %t3960, i64 %t3961)
  ret i64 %t3962
else1428:
  ret i64 1
else1423:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-placeholder-entry"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3966 = icmp eq i64 %argc, 1
  br i1 %t3966, label %argok1430, label %arityerr1429
arityerr1429:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.231)
  unreachable
argok1430:
  %t3967 = call i64 @rt_vector_ref(i64 %a0, i64 8)
  ret i64 %t3967
}

define fastcc i64 @"emit.internal:code:rd-seen?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3971 = icmp eq i64 %argc, 2
  br i1 %t3971, label %argok1432, label %arityerr1431
arityerr1431:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.233)
  unreachable
argok1432:
  %t3972 = call i64 @rt_null_p(i64 %a1)
  %t3973 = icmp ne i64 %t3972, 1
  br i1 %t3973, label %then1433, label %else1434
then1433:
  ret i64 1
else1434:
  %t3974 = call i64 @rt_car(i64 %a1)
  %t3975 = call i64 @rt_eq_p(i64 %a0, i64 %t3974)
  %t3976 = icmp ne i64 %t3975, 1
  br i1 %t3976, label %then1435, label %else1436
then1435:
  ret i64 257
else1436:
  %t3977 = call i64 @rt_cdr(i64 %a1)
  %t3978 = load i64, ptr @"emit.internal:rd-seen?"
  call void @rt_check_callable(i64 %t3978)
  %t3979 = and i64 %t3978, -8
  %t3980 = inttoptr i64 %t3979 to ptr
  %t3981 = load i64, ptr %t3980
  %t3982 = inttoptr i64 %t3981 to ptr
  %t3983 = musttail call fastcc i64 %t3982(i64 %t3978, i64 2, i64 %a0, i64 %t3977, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3983
}

define fastcc i64 @"emit.internal:code:rd-label-scan"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3987 = icmp eq i64 %argc, 3
  br i1 %t3987, label %argok1438, label %arityerr1437
arityerr1437:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.235)
  unreachable
argok1438:
  %t3988 = or i64 %a2, %a1
  %t3989 = and i64 %t3988, 7
  %t3990 = icmp eq i64 %t3989, 0
  br i1 %t3990, label %fixfast1439, label %fixslow1440
fixfast1439:
  %t3991 = icmp slt i64 %a2, %a1
  %t3992 = select i1 %t3991, i64 257, i64 1
  br label %fixmerge1441
fixslow1440:
  %t3993 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1441
fixmerge1441:
  %t3994 = phi i64 [ %t3992, %fixfast1439 ], [ %t3993, %fixslow1440 ]
  %t3995 = icmp ne i64 %t3994, 1
  br i1 %t3995, label %then1442, label %else1443
then1442:
  %t3996 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t3997 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t3997)
  %t3998 = and i64 %t3997, -8
  %t3999 = inttoptr i64 %t3998 to ptr
  %t4000 = load i64, ptr %t3999
  %t4001 = inttoptr i64 %t4000 to ptr
  %t4002 = call fastcc i64%t4001(i64 %t3997, i64 1, i64 %t3996, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4003 = icmp ne i64 %t4002, 1
  br i1 %t4003, label %then1444, label %else1445
then1444:
  %t4004 = or i64 %a2, 8
  %t4005 = and i64 %t4004, 7
  %t4006 = icmp eq i64 %t4005, 0
  br i1 %t4006, label %fixfast1446, label %fixslow1447
fixfast1446:
  %t4007 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4008 = extractvalue {i64, i1} %t4007, 0
  %t4009 = extractvalue {i64, i1} %t4007, 1
  br i1 %t4009, label %fixslow1447, label %fixmerge1448
fixslow1447:
  %t4010 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1448
fixmerge1448:
  %t4011 = phi i64 [ %t4008, %fixfast1446 ], [ %t4010, %fixslow1447 ]
  %t4012 = load i64, ptr @"emit.internal:rd-label-scan"
  call void @rt_check_callable(i64 %t4012)
  %t4013 = and i64 %t4012, -8
  %t4014 = inttoptr i64 %t4013 to ptr
  %t4015 = load i64, ptr %t4014
  %t4016 = inttoptr i64 %t4015 to ptr
  %t4017 = musttail call fastcc i64 %t4016(i64 %t4012, i64 3, i64 %a0, i64 %a1, i64 %t4011, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4017
else1445:
  ret i64 %a2
else1443:
  %t4018 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t4018)
  %t4019 = and i64 %t4018, -8
  %t4020 = inttoptr i64 %t4019 to ptr
  %t4021 = load i64, ptr %t4020
  %t4022 = inttoptr i64 %t4021 to ptr
  %t4023 = call fastcc i64%t4022(i64 %t4018, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4024 = icmp ne i64 %t4023, 1
  br i1 %t4024, label %then1449, label %else1450
then1449:
  %t4025 = call i64 @rt_string_length(i64 %t4023)
  %t4026 = load i64, ptr @"emit.internal:rd-label-scan"
  call void @rt_check_callable(i64 %t4026)
  %t4027 = and i64 %t4026, -8
  %t4028 = inttoptr i64 %t4027 to ptr
  %t4029 = load i64, ptr %t4028
  %t4030 = inttoptr i64 %t4029 to ptr
  %t4031 = musttail call fastcc i64 %t4030(i64 %t4026, i64 3, i64 %t4023, i64 %t4025, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4031
else1450:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code_1210"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4035 = icmp eq i64 %argc, 1
  br i1 %t4035, label %argok1452, label %arityerr1451
arityerr1451:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.237)
  unreachable
argok1452:
  %t4036 = and i64 %self, -8
  %t4037 = inttoptr i64 %t4036 to ptr
  %t4038 = getelementptr i64, ptr %t4037, i64 1
  %t4039 = load i64, ptr %t4038
  %t4040 = or i64 %a0, %t4039
  %t4041 = and i64 %t4040, 7
  %t4042 = icmp eq i64 %t4041, 0
  br i1 %t4042, label %fixfast1453, label %fixslow1454
fixfast1453:
  %t4043 = icmp slt i64 %a0, %t4039
  %t4044 = select i1 %t4043, i64 257, i64 1
  br label %fixmerge1455
fixslow1454:
  %t4045 = call i64 @rt_lt(i64 %a0, i64 %t4039)
  br label %fixmerge1455
fixmerge1455:
  %t4046 = phi i64 [ %t4044, %fixfast1453 ], [ %t4045, %fixslow1454 ]
  %t4047 = icmp ne i64 %t4046, 1
  br i1 %t4047, label %then1456, label %else1457
then1456:
  %t4048 = and i64 %self, -8
  %t4049 = inttoptr i64 %t4048 to ptr
  %t4050 = getelementptr i64, ptr %t4049, i64 2
  %t4051 = load i64, ptr %t4050
  %t4052 = and i64 %self, -8
  %t4053 = inttoptr i64 %t4052 to ptr
  %t4054 = getelementptr i64, ptr %t4053, i64 3
  %t4055 = load i64, ptr %t4054
  %t4056 = and i64 %self, -8
  %t4057 = inttoptr i64 %t4056 to ptr
  %t4058 = getelementptr i64, ptr %t4057, i64 2
  %t4059 = load i64, ptr %t4058
  %t4060 = call i64 @rt_vector_ref(i64 %t4059, i64 %a0)
  %t4061 = and i64 %self, -8
  %t4062 = inttoptr i64 %t4061 to ptr
  %t4063 = getelementptr i64, ptr %t4062, i64 4
  %t4064 = load i64, ptr %t4063
  %t4065 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t4065)
  %t4066 = and i64 %t4065, -8
  %t4067 = inttoptr i64 %t4066 to ptr
  %t4068 = load i64, ptr %t4067
  %t4069 = inttoptr i64 %t4068 to ptr
  %t4070 = call fastcc i64%t4069(i64 %t4065, i64 3, i64 %t4055, i64 %t4060, i64 %t4064, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4071 = call i64 @rt_vector_set(i64 %t4051, i64 %a0, i64 %t4070)
  %t4072 = or i64 %a0, 8
  %t4073 = and i64 %t4072, 7
  %t4074 = icmp eq i64 %t4073, 0
  br i1 %t4074, label %fixfast1458, label %fixslow1459
fixfast1458:
  %t4075 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4076 = extractvalue {i64, i1} %t4075, 0
  %t4077 = extractvalue {i64, i1} %t4075, 1
  br i1 %t4077, label %fixslow1459, label %fixmerge1460
fixslow1459:
  %t4078 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1460
fixmerge1460:
  %t4079 = phi i64 [ %t4076, %fixfast1458 ], [ %t4078, %fixslow1459 ]
  %t4080 = musttail call fastcc i64 @"emit.internal:code_1210"(i64 %self, i64 1, i64 %t4079, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4080
else1457:
  %t4081 = and i64 %self, -8
  %t4082 = inttoptr i64 %t4081 to ptr
  %t4083 = getelementptr i64, ptr %t4082, i64 2
  %t4084 = load i64, ptr %t4083
  ret i64 %t4084
}

define fastcc i64 @"emit.internal:code:rd-resolve"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4085 = icmp eq i64 %argc, 3
  br i1 %t4085, label %argok1462, label %arityerr1461
arityerr1461:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.239)
  unreachable
argok1462:
  %t4086 = load i64, ptr @"emit.internal:rd-placeholder?"
  call void @rt_check_callable(i64 %t4086)
  %t4087 = and i64 %t4086, -8
  %t4088 = inttoptr i64 %t4087 to ptr
  %t4089 = load i64, ptr %t4088
  %t4090 = inttoptr i64 %t4089 to ptr
  %t4091 = call fastcc i64%t4090(i64 %t4086, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4092 = icmp ne i64 %t4091, 1
  br i1 %t4092, label %then1463, label %else1464
then1463:
  %t4093 = load i64, ptr @"emit.internal:rd-placeholder-entry"
  call void @rt_check_callable(i64 %t4093)
  %t4094 = and i64 %t4093, -8
  %t4095 = inttoptr i64 %t4094 to ptr
  %t4096 = load i64, ptr %t4095
  %t4097 = inttoptr i64 %t4096 to ptr
  %t4098 = call fastcc i64%t4097(i64 %t4093, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4099 = call i64 @rt_cdr(i64 %t4098)
  %t4100 = call i64 @rt_vector_ref(i64 %t4099, i64 8)
  %t4101 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t4101)
  %t4102 = and i64 %t4101, -8
  %t4103 = inttoptr i64 %t4102 to ptr
  %t4104 = load i64, ptr %t4103
  %t4105 = inttoptr i64 %t4104 to ptr
  %t4106 = musttail call fastcc i64 %t4105(i64 %t4101, i64 3, i64 %a0, i64 %t4100, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4106
else1464:
  %t4107 = call i64 @rt_pair_p(i64 %a1)
  %t4108 = icmp ne i64 %t4107, 1
  br i1 %t4108, label %then1465, label %else1466
then1465:
  %t4109 = load i64, ptr @"emit.internal:rd-seen?"
  call void @rt_check_callable(i64 %t4109)
  %t4110 = and i64 %t4109, -8
  %t4111 = inttoptr i64 %t4110 to ptr
  %t4112 = load i64, ptr %t4111
  %t4113 = inttoptr i64 %t4112 to ptr
  %t4114 = call fastcc i64%t4113(i64 %t4109, i64 2, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4115 = icmp ne i64 %t4114, 1
  br i1 %t4115, label %then1467, label %else1468
then1467:
  ret i64 %a1
else1468:
  %t4116 = call i64 @rt_cons(i64 %a1, i64 %a2)
  %t4117 = call i64 @rt_car(i64 %a1)
  %t4118 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t4118)
  %t4119 = and i64 %t4118, -8
  %t4120 = inttoptr i64 %t4119 to ptr
  %t4121 = load i64, ptr %t4120
  %t4122 = inttoptr i64 %t4121 to ptr
  %t4123 = call fastcc i64%t4122(i64 %t4118, i64 3, i64 %a0, i64 %t4117, i64 %t4116, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4124 = call i64 @rt_set_car(i64 %a1, i64 %t4123)
  %t4125 = call i64 @rt_cdr(i64 %a1)
  %t4126 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t4126)
  %t4127 = and i64 %t4126, -8
  %t4128 = inttoptr i64 %t4127 to ptr
  %t4129 = load i64, ptr %t4128
  %t4130 = inttoptr i64 %t4129 to ptr
  %t4131 = call fastcc i64%t4130(i64 %t4126, i64 3, i64 %a0, i64 %t4125, i64 %t4116, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4132 = call i64 @rt_set_cdr(i64 %a1, i64 %t4131)
  ret i64 %a1
else1466:
  %t4133 = call i64 @rt_vector_p(i64 %a1)
  %t4134 = icmp ne i64 %t4133, 1
  br i1 %t4134, label %then1469, label %else1470
then1469:
  %t4135 = load i64, ptr @"emit.internal:rd-seen?"
  call void @rt_check_callable(i64 %t4135)
  %t4136 = and i64 %t4135, -8
  %t4137 = inttoptr i64 %t4136 to ptr
  %t4138 = load i64, ptr %t4137
  %t4139 = inttoptr i64 %t4138 to ptr
  %t4140 = call fastcc i64%t4139(i64 %t4135, i64 2, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4141 = icmp ne i64 %t4140, 1
  br i1 %t4141, label %then1471, label %else1472
then1471:
  ret i64 %a1
else1472:
  %t4142 = call i64 @rt_cons(i64 %a1, i64 %a2)
  %t4143 = call i64 @rt_vector_length(i64 %a1)
  %t4144 = call ptr @rt_alloc_words(i64 6)
  %t4145 = ptrtoint ptr %t4144 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1210" to i64), ptr %t4144
  %t4146 = or i64 %t4145, 4
  %t4147 = getelementptr i64, ptr %t4144, i64 1
  store i64 %t4143, ptr %t4147
  %t4148 = getelementptr i64, ptr %t4144, i64 2
  store i64 %a1, ptr %t4148
  %t4149 = getelementptr i64, ptr %t4144, i64 3
  store i64 %a0, ptr %t4149
  %t4150 = getelementptr i64, ptr %t4144, i64 4
  store i64 %t4142, ptr %t4150
  %t4151 = getelementptr i64, ptr %t4144, i64 5
  store i64 %t4146, ptr %t4151
  %t4152 = musttail call fastcc i64 @"emit.internal:code_1210"(i64 %t4146, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4152
else1470:
  ret i64 %a1
}

define fastcc i64 @"emit.internal:code:rd-finish"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4156 = icmp eq i64 %argc, 2
  br i1 %t4156, label %argok1474, label %arityerr1473
arityerr1473:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.241)
  unreachable
argok1474:
  %t4157 = call i64 @rt_cdr(i64 %a1)
  %t4158 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4158)
  %t4159 = and i64 %t4158, -8
  %t4160 = inttoptr i64 %t4159 to ptr
  %t4161 = load i64, ptr %t4160
  %t4162 = inttoptr i64 %t4161 to ptr
  %t4163 = call fastcc i64%t4162(i64 %t4158, i64 1, i64 %t4157, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4164 = icmp ne i64 %t4163, 1
  br i1 %t4164, label %then1475, label %else1476
then1475:
  br label %merge1477
else1476:
  %t4165 = call i64 @rt_vector_ref(i64 %a0, i64 8)
  %t4166 = call i64 @rt_null_p(i64 %t4165)
  br label %merge1477
merge1477:
  %t4167 = phi i64 [ %t4163, %then1475 ], [ %t4166, %else1476 ]
  %t4168 = icmp ne i64 %t4167, 1
  br i1 %t4168, label %then1478, label %else1479
then1478:
  ret i64 %a1
else1479:
  %t4169 = call i64 @rt_car(i64 %a1)
  %t4170 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t4170)
  %t4171 = and i64 %t4170, -8
  %t4172 = inttoptr i64 %t4171 to ptr
  %t4173 = load i64, ptr %t4172
  %t4174 = inttoptr i64 %t4173 to ptr
  %t4175 = call fastcc i64%t4174(i64 %t4170, i64 3, i64 %a0, i64 %t4169, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4176 = call i64 @rt_cdr(i64 %a1)
  %t4177 = call i64 @rt_cons(i64 %t4175, i64 %t4176)
  ret i64 %t4177
}

define fastcc i64 @"emit.internal:code:rd-label"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4181 = icmp eq i64 %argc, 4
  br i1 %t4181, label %argok1481, label %arityerr1480
arityerr1480:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.243)
  unreachable
argok1481:
  %t4182 = load i64, ptr @"emit.internal:rd-label-scan"
  call void @rt_check_callable(i64 %t4182)
  %t4183 = and i64 %t4182, -8
  %t4184 = inttoptr i64 %t4183 to ptr
  %t4185 = load i64, ptr %t4184
  %t4186 = inttoptr i64 %t4185 to ptr
  %t4187 = call fastcc i64%t4186(i64 %t4182, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4188 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t4188)
  %t4189 = and i64 %t4188, -8
  %t4190 = inttoptr i64 %t4189 to ptr
  %t4191 = load i64, ptr %t4190
  %t4192 = inttoptr i64 %t4191 to ptr
  %t4193 = call fastcc i64%t4192(i64 %t4188, i64 3, i64 %a0, i64 %a1, i64 %t4187, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4194 = call i64 @rt_not(i64 %t4193)
  %t4195 = icmp ne i64 %t4194, 1
  br i1 %t4195, label %then1482, label %else1483
then1482:
  %t4196 = load i64, ptr @.sym.slot.245
  %t4197 = icmp eq i64 %t4196, 0
  br i1 %t4197, label %intern1484, label %interned1485
intern1484:
  %t4198 = call i64 @rt_intern(ptr @.str.sym.244)
  store i64 %t4198, ptr @.sym.slot.245
  br label %interned1485
interned1485:
  %t4199 = phi i64 [ %t4196, %then1482 ], [ %t4198, %intern1484 ]
  %t4200 = or i64 %a2, 8
  %t4201 = and i64 %t4200, 7
  %t4202 = icmp eq i64 %t4201, 0
  br i1 %t4202, label %fixfast1486, label %fixslow1487
fixfast1486:
  %t4203 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4204 = extractvalue {i64, i1} %t4203, 0
  %t4205 = extractvalue {i64, i1} %t4203, 1
  br i1 %t4205, label %fixslow1487, label %fixmerge1488
fixslow1487:
  %t4206 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1488
fixmerge1488:
  %t4207 = phi i64 [ %t4204, %fixfast1486 ], [ %t4206, %fixslow1487 ]
  %t4208 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4208)
  %t4209 = and i64 %t4208, -8
  %t4210 = inttoptr i64 %t4209 to ptr
  %t4211 = load i64, ptr %t4210
  %t4212 = inttoptr i64 %t4211 to ptr
  %t4213 = musttail call fastcc i64 %t4212(i64 %t4208, i64 2, i64 %t4199, i64 %t4207, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4213
else1483:
  %t4214 = call i64 @rt_string_length(i64 %t4193)
  %t4215 = load i64, ptr @"emit.internal:rd-digits"
  call void @rt_check_callable(i64 %t4215)
  %t4216 = and i64 %t4215, -8
  %t4217 = inttoptr i64 %t4216 to ptr
  %t4218 = load i64, ptr %t4217
  %t4219 = inttoptr i64 %t4218 to ptr
  %t4220 = call fastcc i64%t4219(i64 %t4215, i64 4, i64 %t4193, i64 %a2, i64 %t4187, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4221 = call i64 @rt_string_ref(i64 %t4193, i64 %t4187)
  %t4222 = call i64 @rt_char_to_integer(i64 %t4221)
  %t4223 = load i64, ptr @"emit.internal:rd-label-find"
  call void @rt_check_callable(i64 %t4223)
  %t4224 = and i64 %t4223, -8
  %t4225 = inttoptr i64 %t4224 to ptr
  %t4226 = load i64, ptr %t4225
  %t4227 = inttoptr i64 %t4226 to ptr
  %t4228 = call fastcc i64%t4227(i64 %t4223, i64 2, i64 %a3, i64 %t4220, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4229 = or i64 %t4222, 488
  %t4230 = and i64 %t4229, 7
  %t4231 = icmp eq i64 %t4230, 0
  br i1 %t4231, label %fixfast1489, label %fixslow1490
fixfast1489:
  %t4232 = icmp eq i64 %t4222, 488
  %t4233 = select i1 %t4232, i64 257, i64 1
  br label %fixmerge1491
fixslow1490:
  %t4234 = call i64 @rt_num_eq(i64 %t4222, i64 488)
  br label %fixmerge1491
fixmerge1491:
  %t4235 = phi i64 [ %t4233, %fixfast1489 ], [ %t4234, %fixslow1490 ]
  %t4236 = icmp ne i64 %t4235, 1
  br i1 %t4236, label %then1492, label %else1493
then1492:
  %t4237 = icmp ne i64 %t4228, 1
  br i1 %t4237, label %then1494, label %else1495
then1494:
  %t4238 = load i64, ptr @.sym.slot.247
  %t4239 = icmp eq i64 %t4238, 0
  br i1 %t4239, label %intern1496, label %interned1497
intern1496:
  %t4240 = call i64 @rt_intern(ptr @.str.sym.246)
  store i64 %t4240, ptr @.sym.slot.247
  br label %interned1497
interned1497:
  %t4241 = phi i64 [ %t4238, %then1494 ], [ %t4240, %intern1496 ]
  %t4242 = or i64 %a2, 8
  %t4243 = and i64 %t4242, 7
  %t4244 = icmp eq i64 %t4243, 0
  br i1 %t4244, label %fixfast1498, label %fixslow1499
fixfast1498:
  %t4245 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4246 = extractvalue {i64, i1} %t4245, 0
  %t4247 = extractvalue {i64, i1} %t4245, 1
  br i1 %t4247, label %fixslow1499, label %fixmerge1500
fixslow1499:
  %t4248 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1500
fixmerge1500:
  %t4249 = phi i64 [ %t4246, %fixfast1498 ], [ %t4248, %fixslow1499 ]
  %t4250 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4250)
  %t4251 = and i64 %t4250, -8
  %t4252 = inttoptr i64 %t4251 to ptr
  %t4253 = load i64, ptr %t4252
  %t4254 = inttoptr i64 %t4253 to ptr
  %t4255 = musttail call fastcc i64 %t4254(i64 %t4250, i64 2, i64 %t4241, i64 %t4249, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4255
else1495:
  %t4256 = load i64, ptr @"emit.internal:rd-label-add!"
  call void @rt_check_callable(i64 %t4256)
  %t4257 = and i64 %t4256, -8
  %t4258 = inttoptr i64 %t4257 to ptr
  %t4259 = load i64, ptr %t4258
  %t4260 = inttoptr i64 %t4259 to ptr
  %t4261 = call fastcc i64%t4260(i64 %t4256, i64 2, i64 %a3, i64 %t4220, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4262 = or i64 %t4187, 8
  %t4263 = and i64 %t4262, 7
  %t4264 = icmp eq i64 %t4263, 0
  br i1 %t4264, label %fixfast1501, label %fixslow1502
fixfast1501:
  %t4265 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4187, i64 8)
  %t4266 = extractvalue {i64, i1} %t4265, 0
  %t4267 = extractvalue {i64, i1} %t4265, 1
  br i1 %t4267, label %fixslow1502, label %fixmerge1503
fixslow1502:
  %t4268 = call i64 @rt_add(i64 %t4187, i64 8)
  br label %fixmerge1503
fixmerge1503:
  %t4269 = phi i64 [ %t4266, %fixfast1501 ], [ %t4268, %fixslow1502 ]
  %t4270 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4270)
  %t4271 = and i64 %t4270, -8
  %t4272 = inttoptr i64 %t4271 to ptr
  %t4273 = load i64, ptr %t4272
  %t4274 = inttoptr i64 %t4273 to ptr
  %t4275 = call fastcc i64%t4274(i64 %t4270, i64 4, i64 %t4193, i64 %t4214, i64 %t4269, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4276 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t4276)
  %t4277 = and i64 %t4276, -8
  %t4278 = inttoptr i64 %t4277 to ptr
  %t4279 = load i64, ptr %t4278
  %t4280 = inttoptr i64 %t4279 to ptr
  %t4281 = call fastcc i64%t4280(i64 %t4276, i64 4, i64 %t4193, i64 %t4214, i64 %t4275, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4282 = call i64 @rt_cdr(i64 %t4281)
  %t4283 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4283)
  %t4284 = and i64 %t4283, -8
  %t4285 = inttoptr i64 %t4284 to ptr
  %t4286 = load i64, ptr %t4285
  %t4287 = inttoptr i64 %t4286 to ptr
  %t4288 = call fastcc i64%t4287(i64 %t4283, i64 1, i64 %t4282, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4289 = icmp ne i64 %t4288, 1
  br i1 %t4289, label %then1504, label %else1505
then1504:
  ret i64 %t4281
else1505:
  %t4290 = call i64 @rt_car(i64 %t4281)
  %t4291 = call i64 @rt_cdr(i64 %t4261)
  %t4292 = load i64, ptr @"emit.internal:rd-placeholder?"
  call void @rt_check_callable(i64 %t4292)
  %t4293 = and i64 %t4292, -8
  %t4294 = inttoptr i64 %t4293 to ptr
  %t4295 = load i64, ptr %t4294
  %t4296 = inttoptr i64 %t4295 to ptr
  %t4297 = call fastcc i64%t4296(i64 %t4292, i64 2, i64 %a3, i64 %t4290, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4298 = icmp ne i64 %t4297, 1
  br i1 %t4298, label %then1506, label %else1507
then1506:
  %t4299 = load i64, ptr @"emit.internal:rd-placeholder-entry"
  call void @rt_check_callable(i64 %t4299)
  %t4300 = and i64 %t4299, -8
  %t4301 = inttoptr i64 %t4300 to ptr
  %t4302 = load i64, ptr %t4301
  %t4303 = inttoptr i64 %t4302 to ptr
  %t4304 = call fastcc i64%t4303(i64 %t4299, i64 1, i64 %t4290, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4305 = call i64 @rt_eq_p(i64 %t4304, i64 %t4261)
  br label %merge1508
else1507:
  br label %merge1508
merge1508:
  %t4306 = phi i64 [ %t4305, %then1506 ], [ 1, %else1507 ]
  %t4307 = icmp ne i64 %t4306, 1
  br i1 %t4307, label %then1509, label %else1510
then1509:
  %t4308 = load i64, ptr @.sym.slot.249
  %t4309 = icmp eq i64 %t4308, 0
  br i1 %t4309, label %intern1511, label %interned1512
intern1511:
  %t4310 = call i64 @rt_intern(ptr @.str.sym.248)
  store i64 %t4310, ptr @.sym.slot.249
  br label %interned1512
interned1512:
  %t4311 = phi i64 [ %t4308, %then1509 ], [ %t4310, %intern1511 ]
  %t4312 = or i64 %a2, 8
  %t4313 = and i64 %t4312, 7
  %t4314 = icmp eq i64 %t4313, 0
  br i1 %t4314, label %fixfast1513, label %fixslow1514
fixfast1513:
  %t4315 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4316 = extractvalue {i64, i1} %t4315, 0
  %t4317 = extractvalue {i64, i1} %t4315, 1
  br i1 %t4317, label %fixslow1514, label %fixmerge1515
fixslow1514:
  %t4318 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1515
fixmerge1515:
  %t4319 = phi i64 [ %t4316, %fixfast1513 ], [ %t4318, %fixslow1514 ]
  %t4320 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4320)
  %t4321 = and i64 %t4320, -8
  %t4322 = inttoptr i64 %t4321 to ptr
  %t4323 = load i64, ptr %t4322
  %t4324 = inttoptr i64 %t4323 to ptr
  %t4325 = musttail call fastcc i64 %t4324(i64 %t4320, i64 2, i64 %t4311, i64 %t4319, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4325
else1510:
  %t4326 = load i64, ptr @.sym.slot.251
  %t4327 = icmp eq i64 %t4326, 0
  br i1 %t4327, label %intern1516, label %interned1517
intern1516:
  %t4328 = call i64 @rt_intern(ptr @.str.sym.250)
  store i64 %t4328, ptr @.sym.slot.251
  br label %interned1517
interned1517:
  %t4329 = phi i64 [ %t4326, %else1510 ], [ %t4328, %intern1516 ]
  %t4330 = call i64 @rt_vector_set(i64 %t4291, i64 0, i64 %t4329)
  %t4331 = call i64 @rt_vector_set(i64 %t4291, i64 8, i64 %t4290)
  ret i64 %t4281
else1493:
  %t4332 = or i64 %t4222, 280
  %t4333 = and i64 %t4332, 7
  %t4334 = icmp eq i64 %t4333, 0
  br i1 %t4334, label %fixfast1518, label %fixslow1519
fixfast1518:
  %t4335 = icmp eq i64 %t4222, 280
  %t4336 = select i1 %t4335, i64 257, i64 1
  br label %fixmerge1520
fixslow1519:
  %t4337 = call i64 @rt_num_eq(i64 %t4222, i64 280)
  br label %fixmerge1520
fixmerge1520:
  %t4338 = phi i64 [ %t4336, %fixfast1518 ], [ %t4337, %fixslow1519 ]
  %t4339 = icmp ne i64 %t4338, 1
  br i1 %t4339, label %then1521, label %else1522
then1521:
  %t4340 = or i64 %t4187, 8
  %t4341 = and i64 %t4340, 7
  %t4342 = icmp eq i64 %t4341, 0
  br i1 %t4342, label %fixfast1523, label %fixslow1524
fixfast1523:
  %t4343 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4187, i64 8)
  %t4344 = extractvalue {i64, i1} %t4343, 0
  %t4345 = extractvalue {i64, i1} %t4343, 1
  br i1 %t4345, label %fixslow1524, label %fixmerge1525
fixslow1524:
  %t4346 = call i64 @rt_add(i64 %t4187, i64 8)
  br label %fixmerge1525
fixmerge1525:
  %t4347 = phi i64 [ %t4344, %fixfast1523 ], [ %t4346, %fixslow1524 ]
  %t4348 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t4348)
  %t4349 = and i64 %t4348, -8
  %t4350 = inttoptr i64 %t4349 to ptr
  %t4351 = load i64, ptr %t4350
  %t4352 = inttoptr i64 %t4351 to ptr
  %t4353 = call fastcc i64%t4352(i64 %t4348, i64 3, i64 %t4193, i64 %t4214, i64 %t4347, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4354 = icmp ne i64 %t4353, 1
  br i1 %t4354, label %then1526, label %else1527
then1526:
  %t4355 = or i64 %t4187, 8
  %t4356 = and i64 %t4355, 7
  %t4357 = icmp eq i64 %t4356, 0
  br i1 %t4357, label %fixfast1529, label %fixslow1530
fixfast1529:
  %t4358 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4187, i64 8)
  %t4359 = extractvalue {i64, i1} %t4358, 0
  %t4360 = extractvalue {i64, i1} %t4358, 1
  br i1 %t4360, label %fixslow1530, label %fixmerge1531
fixslow1530:
  %t4361 = call i64 @rt_add(i64 %t4187, i64 8)
  br label %fixmerge1531
fixmerge1531:
  %t4362 = phi i64 [ %t4359, %fixfast1529 ], [ %t4361, %fixslow1530 ]
  %t4363 = call i64 @rt_string_ref(i64 %t4353, i64 %t4362)
  %t4364 = load i64, ptr @"emit.internal:rd-delim?"
  call void @rt_check_callable(i64 %t4364)
  %t4365 = and i64 %t4364, -8
  %t4366 = inttoptr i64 %t4365 to ptr
  %t4367 = load i64, ptr %t4366
  %t4368 = inttoptr i64 %t4367 to ptr
  %t4369 = call fastcc i64%t4368(i64 %t4364, i64 1, i64 %t4363, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4370 = call i64 @rt_not(i64 %t4369)
  br label %merge1528
else1527:
  br label %merge1528
merge1528:
  %t4371 = phi i64 [ %t4370, %fixmerge1531 ], [ 1, %else1527 ]
  %t4372 = icmp ne i64 %t4371, 1
  br i1 %t4372, label %then1532, label %else1533
then1532:
  %t4373 = load i64, ptr @.sym.slot.245
  %t4374 = icmp eq i64 %t4373, 0
  br i1 %t4374, label %intern1534, label %interned1535
intern1534:
  %t4375 = call i64 @rt_intern(ptr @.str.sym.244)
  store i64 %t4375, ptr @.sym.slot.245
  br label %interned1535
interned1535:
  %t4376 = phi i64 [ %t4373, %then1532 ], [ %t4375, %intern1534 ]
  %t4377 = or i64 %a2, 8
  %t4378 = and i64 %t4377, 7
  %t4379 = icmp eq i64 %t4378, 0
  br i1 %t4379, label %fixfast1536, label %fixslow1537
fixfast1536:
  %t4380 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4381 = extractvalue {i64, i1} %t4380, 0
  %t4382 = extractvalue {i64, i1} %t4380, 1
  br i1 %t4382, label %fixslow1537, label %fixmerge1538
fixslow1537:
  %t4383 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1538
fixmerge1538:
  %t4384 = phi i64 [ %t4381, %fixfast1536 ], [ %t4383, %fixslow1537 ]
  %t4385 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4385)
  %t4386 = and i64 %t4385, -8
  %t4387 = inttoptr i64 %t4386 to ptr
  %t4388 = load i64, ptr %t4387
  %t4389 = inttoptr i64 %t4388 to ptr
  %t4390 = musttail call fastcc i64 %t4389(i64 %t4385, i64 2, i64 %t4376, i64 %t4384, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4390
else1533:
  %t4391 = icmp ne i64 %t4228, 1
  br i1 %t4391, label %then1539, label %else1540
then1539:
  %t4392 = call i64 @rt_cdr(i64 %t4228)
  %t4393 = call i64 @rt_vector_ref(i64 %t4392, i64 0)
  %t4394 = load i64, ptr @.sym.slot.225
  %t4395 = icmp eq i64 %t4394, 0
  br i1 %t4395, label %intern1541, label %interned1542
intern1541:
  %t4396 = call i64 @rt_intern(ptr @.str.sym.224)
  store i64 %t4396, ptr @.sym.slot.225
  br label %interned1542
interned1542:
  %t4397 = phi i64 [ %t4394, %then1539 ], [ %t4396, %intern1541 ]
  %t4398 = call i64 @rt_eq_p(i64 %t4393, i64 %t4397)
  %t4399 = icmp ne i64 %t4398, 1
  br i1 %t4399, label %then1543, label %else1544
then1543:
  %t4400 = load i64, ptr @"emit.internal:rd-placeholder"
  call void @rt_check_callable(i64 %t4400)
  %t4401 = and i64 %t4400, -8
  %t4402 = inttoptr i64 %t4401 to ptr
  %t4403 = load i64, ptr %t4402
  %t4404 = inttoptr i64 %t4403 to ptr
  %t4405 = call fastcc i64%t4404(i64 %t4400, i64 2, i64 %a3, i64 %t4228, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4406 = or i64 %t4187, 8
  %t4407 = and i64 %t4406, 7
  %t4408 = icmp eq i64 %t4407, 0
  br i1 %t4408, label %fixfast1545, label %fixslow1546
fixfast1545:
  %t4409 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4187, i64 8)
  %t4410 = extractvalue {i64, i1} %t4409, 0
  %t4411 = extractvalue {i64, i1} %t4409, 1
  br i1 %t4411, label %fixslow1546, label %fixmerge1547
fixslow1546:
  %t4412 = call i64 @rt_add(i64 %t4187, i64 8)
  br label %fixmerge1547
fixmerge1547:
  %t4413 = phi i64 [ %t4410, %fixfast1545 ], [ %t4412, %fixslow1546 ]
  %t4414 = call i64 @rt_cons(i64 %t4405, i64 %t4413)
  ret i64 %t4414
else1544:
  %t4415 = call i64 @rt_vector_ref(i64 %t4392, i64 8)
  %t4416 = or i64 %t4187, 8
  %t4417 = and i64 %t4416, 7
  %t4418 = icmp eq i64 %t4417, 0
  br i1 %t4418, label %fixfast1548, label %fixslow1549
fixfast1548:
  %t4419 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4187, i64 8)
  %t4420 = extractvalue {i64, i1} %t4419, 0
  %t4421 = extractvalue {i64, i1} %t4419, 1
  br i1 %t4421, label %fixslow1549, label %fixmerge1550
fixslow1549:
  %t4422 = call i64 @rt_add(i64 %t4187, i64 8)
  br label %fixmerge1550
fixmerge1550:
  %t4423 = phi i64 [ %t4420, %fixfast1548 ], [ %t4422, %fixslow1549 ]
  %t4424 = call i64 @rt_cons(i64 %t4415, i64 %t4423)
  ret i64 %t4424
else1540:
  %t4425 = load i64, ptr @.sym.slot.253
  %t4426 = icmp eq i64 %t4425, 0
  br i1 %t4426, label %intern1551, label %interned1552
intern1551:
  %t4427 = call i64 @rt_intern(ptr @.str.sym.252)
  store i64 %t4427, ptr @.sym.slot.253
  br label %interned1552
interned1552:
  %t4428 = phi i64 [ %t4425, %else1540 ], [ %t4427, %intern1551 ]
  %t4429 = or i64 %a2, 8
  %t4430 = and i64 %t4429, 7
  %t4431 = icmp eq i64 %t4430, 0
  br i1 %t4431, label %fixfast1553, label %fixslow1554
fixfast1553:
  %t4432 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4433 = extractvalue {i64, i1} %t4432, 0
  %t4434 = extractvalue {i64, i1} %t4432, 1
  br i1 %t4434, label %fixslow1554, label %fixmerge1555
fixslow1554:
  %t4435 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1555
fixmerge1555:
  %t4436 = phi i64 [ %t4433, %fixfast1553 ], [ %t4435, %fixslow1554 ]
  %t4437 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4437)
  %t4438 = and i64 %t4437, -8
  %t4439 = inttoptr i64 %t4438 to ptr
  %t4440 = load i64, ptr %t4439
  %t4441 = inttoptr i64 %t4440 to ptr
  %t4442 = musttail call fastcc i64 %t4441(i64 %t4437, i64 2, i64 %t4428, i64 %t4436, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4442
else1522:
  %t4443 = load i64, ptr @.sym.slot.245
  %t4444 = icmp eq i64 %t4443, 0
  br i1 %t4444, label %intern1556, label %interned1557
intern1556:
  %t4445 = call i64 @rt_intern(ptr @.str.sym.244)
  store i64 %t4445, ptr @.sym.slot.245
  br label %interned1557
interned1557:
  %t4446 = phi i64 [ %t4443, %else1522 ], [ %t4445, %intern1556 ]
  %t4447 = or i64 %a2, 8
  %t4448 = and i64 %t4447, 7
  %t4449 = icmp eq i64 %t4448, 0
  br i1 %t4449, label %fixfast1558, label %fixslow1559
fixfast1558:
  %t4450 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4451 = extractvalue {i64, i1} %t4450, 0
  %t4452 = extractvalue {i64, i1} %t4450, 1
  br i1 %t4452, label %fixslow1559, label %fixmerge1560
fixslow1559:
  %t4453 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1560
fixmerge1560:
  %t4454 = phi i64 [ %t4451, %fixfast1558 ], [ %t4453, %fixslow1559 ]
  %t4455 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4455)
  %t4456 = and i64 %t4455, -8
  %t4457 = inttoptr i64 %t4456 to ptr
  %t4458 = load i64, ptr %t4457
  %t4459 = inttoptr i64 %t4458 to ptr
  %t4460 = musttail call fastcc i64 %t4459(i64 %t4455, i64 2, i64 %t4446, i64 %t4454, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4460
}

define fastcc i64 @"emit.internal:code:rd-hash"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4464 = icmp eq i64 %argc, 4
  br i1 %t4464, label %argok1562, label %arityerr1561
arityerr1561:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.255)
  unreachable
argok1562:
  %t4465 = or i64 %a1, %a2
  %t4466 = and i64 %t4465, 7
  %t4467 = icmp eq i64 %t4466, 0
  br i1 %t4467, label %fixfast1563, label %fixslow1564
fixfast1563:
  %t4468 = icmp slt i64 %a1, %a2
  %t4469 = select i1 %t4468, i64 257, i64 1
  br label %fixmerge1565
fixslow1564:
  %t4470 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge1565
fixmerge1565:
  %t4471 = phi i64 [ %t4469, %fixfast1563 ], [ %t4470, %fixslow1564 ]
  %t4472 = icmp ne i64 %t4471, 1
  br i1 %t4472, label %then1566, label %else1567
then1566:
  br label %merge1568
else1567:
  %t4473 = or i64 %a1, %a2
  %t4474 = and i64 %t4473, 7
  %t4475 = icmp eq i64 %t4474, 0
  br i1 %t4475, label %fixfast1569, label %fixslow1570
fixfast1569:
  %t4476 = icmp eq i64 %a1, %a2
  %t4477 = select i1 %t4476, i64 257, i64 1
  br label %fixmerge1571
fixslow1570:
  %t4478 = call i64 @rt_num_eq(i64 %a1, i64 %a2)
  br label %fixmerge1571
fixmerge1571:
  %t4479 = phi i64 [ %t4477, %fixfast1569 ], [ %t4478, %fixslow1570 ]
  br label %merge1568
merge1568:
  %t4480 = phi i64 [ 257, %then1566 ], [ %t4479, %fixmerge1571 ]
  %t4481 = icmp ne i64 %t4480, 1
  br i1 %t4481, label %then1572, label %else1573
then1572:
  %t4482 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t4482)
  %t4483 = and i64 %t4482, -8
  %t4484 = inttoptr i64 %t4483 to ptr
  %t4485 = load i64, ptr %t4484
  %t4486 = inttoptr i64 %t4485 to ptr
  %t4487 = call fastcc i64%t4486(i64 %t4482, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4488 = icmp ne i64 %t4487, 1
  br i1 %t4488, label %then1574, label %else1575
then1574:
  %t4489 = call i64 @rt_string_length(i64 %t4487)
  %t4490 = load i64, ptr @"emit.internal:rd-hash"
  call void @rt_check_callable(i64 %t4490)
  %t4491 = and i64 %t4490, -8
  %t4492 = inttoptr i64 %t4491 to ptr
  %t4493 = load i64, ptr %t4492
  %t4494 = inttoptr i64 %t4493 to ptr
  %t4495 = musttail call fastcc i64 %t4494(i64 %t4490, i64 4, i64 %t4487, i64 %t4489, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4495
else1575:
  %t4496 = load i64, ptr @.sym.slot.257
  %t4497 = icmp eq i64 %t4496, 0
  br i1 %t4497, label %intern1576, label %interned1577
intern1576:
  %t4498 = call i64 @rt_intern(ptr @.str.sym.256)
  store i64 %t4498, ptr @.sym.slot.257
  br label %interned1577
interned1577:
  %t4499 = phi i64 [ %t4496, %else1575 ], [ %t4498, %intern1576 ]
  %t4500 = or i64 %a2, 8
  %t4501 = and i64 %t4500, 7
  %t4502 = icmp eq i64 %t4501, 0
  br i1 %t4502, label %fixfast1578, label %fixslow1579
fixfast1578:
  %t4503 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4504 = extractvalue {i64, i1} %t4503, 0
  %t4505 = extractvalue {i64, i1} %t4503, 1
  br i1 %t4505, label %fixslow1579, label %fixmerge1580
fixslow1579:
  %t4506 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1580
fixmerge1580:
  %t4507 = phi i64 [ %t4504, %fixfast1578 ], [ %t4506, %fixslow1579 ]
  %t4508 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4508)
  %t4509 = and i64 %t4508, -8
  %t4510 = inttoptr i64 %t4509 to ptr
  %t4511 = load i64, ptr %t4510
  %t4512 = inttoptr i64 %t4511 to ptr
  %t4513 = musttail call fastcc i64 %t4512(i64 %t4508, i64 2, i64 %t4499, i64 %t4507, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4513
else1573:
  %t4514 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t4515 = call i64 @rt_char_to_integer(i64 %t4514)
  %t4516 = or i64 %t4515, 928
  %t4517 = and i64 %t4516, 7
  %t4518 = icmp eq i64 %t4517, 0
  br i1 %t4518, label %fixfast1581, label %fixslow1582
fixfast1581:
  %t4519 = icmp eq i64 %t4515, 928
  %t4520 = select i1 %t4519, i64 257, i64 1
  br label %fixmerge1583
fixslow1582:
  %t4521 = call i64 @rt_num_eq(i64 %t4515, i64 928)
  br label %fixmerge1583
fixmerge1583:
  %t4522 = phi i64 [ %t4520, %fixfast1581 ], [ %t4521, %fixslow1582 ]
  %t4523 = icmp ne i64 %t4522, 1
  br i1 %t4523, label %then1584, label %else1585
then1584:
  br label %merge1586
else1585:
  %t4524 = or i64 %t4515, 816
  %t4525 = and i64 %t4524, 7
  %t4526 = icmp eq i64 %t4525, 0
  br i1 %t4526, label %fixfast1587, label %fixslow1588
fixfast1587:
  %t4527 = icmp eq i64 %t4515, 816
  %t4528 = select i1 %t4527, i64 257, i64 1
  br label %fixmerge1589
fixslow1588:
  %t4529 = call i64 @rt_num_eq(i64 %t4515, i64 816)
  br label %fixmerge1589
fixmerge1589:
  %t4530 = phi i64 [ %t4528, %fixfast1587 ], [ %t4529, %fixslow1588 ]
  br label %merge1586
merge1586:
  %t4531 = phi i64 [ 257, %then1584 ], [ %t4530, %fixmerge1589 ]
  %t4532 = icmp ne i64 %t4531, 1
  br i1 %t4532, label %then1590, label %else1591
then1590:
  %t4533 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t4533)
  %t4534 = and i64 %t4533, -8
  %t4535 = inttoptr i64 %t4534 to ptr
  %t4536 = load i64, ptr %t4535
  %t4537 = inttoptr i64 %t4536 to ptr
  %t4538 = call fastcc i64%t4537(i64 %t4533, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4539 = load i64, ptr @"emit.internal:rd-latest"
  call void @rt_check_callable(i64 %t4539)
  %t4540 = and i64 %t4539, -8
  %t4541 = inttoptr i64 %t4540 to ptr
  %t4542 = load i64, ptr %t4541
  %t4543 = inttoptr i64 %t4542 to ptr
  %t4544 = call fastcc i64%t4543(i64 %t4539, i64 2, i64 %a0, i64 %t4538, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4545 = call i64 @rt_substring(i64 %t4544, i64 %a2, i64 %t4538)
  %t4546 = ptrtoint ptr @.str.obj.259 to i64
  %t4547 = or i64 %t4546, 7
  %t4548 = call i64 @rt_string_eq(i64 %t4545, i64 %t4547)
  %t4549 = icmp ne i64 %t4548, 1
  br i1 %t4549, label %then1592, label %else1593
then1592:
  %t4550 = or i64 %a2, 8
  %t4551 = and i64 %t4550, 7
  %t4552 = icmp eq i64 %t4551, 0
  br i1 %t4552, label %fixfast1594, label %fixslow1595
fixfast1594:
  %t4553 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4554 = extractvalue {i64, i1} %t4553, 0
  %t4555 = extractvalue {i64, i1} %t4553, 1
  br i1 %t4555, label %fixslow1595, label %fixmerge1596
fixslow1595:
  %t4556 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1596
fixmerge1596:
  %t4557 = phi i64 [ %t4554, %fixfast1594 ], [ %t4556, %fixslow1595 ]
  %t4558 = call i64 @rt_cons(i64 257, i64 %t4557)
  ret i64 %t4558
else1593:
  %t4559 = ptrtoint ptr @.str.obj.261 to i64
  %t4560 = or i64 %t4559, 7
  %t4561 = call i64 @rt_string_eq(i64 %t4545, i64 %t4560)
  %t4562 = icmp ne i64 %t4561, 1
  br i1 %t4562, label %then1597, label %else1598
then1597:
  %t4563 = or i64 %a2, 32
  %t4564 = and i64 %t4563, 7
  %t4565 = icmp eq i64 %t4564, 0
  br i1 %t4565, label %fixfast1599, label %fixslow1600
fixfast1599:
  %t4566 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 32)
  %t4567 = extractvalue {i64, i1} %t4566, 0
  %t4568 = extractvalue {i64, i1} %t4566, 1
  br i1 %t4568, label %fixslow1600, label %fixmerge1601
fixslow1600:
  %t4569 = call i64 @rt_add(i64 %a2, i64 32)
  br label %fixmerge1601
fixmerge1601:
  %t4570 = phi i64 [ %t4567, %fixfast1599 ], [ %t4569, %fixslow1600 ]
  %t4571 = call i64 @rt_cons(i64 257, i64 %t4570)
  ret i64 %t4571
else1598:
  %t4572 = ptrtoint ptr @.str.obj.263 to i64
  %t4573 = or i64 %t4572, 7
  %t4574 = call i64 @rt_string_eq(i64 %t4545, i64 %t4573)
  %t4575 = icmp ne i64 %t4574, 1
  br i1 %t4575, label %then1602, label %else1603
then1602:
  %t4576 = or i64 %a2, 8
  %t4577 = and i64 %t4576, 7
  %t4578 = icmp eq i64 %t4577, 0
  br i1 %t4578, label %fixfast1604, label %fixslow1605
fixfast1604:
  %t4579 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4580 = extractvalue {i64, i1} %t4579, 0
  %t4581 = extractvalue {i64, i1} %t4579, 1
  br i1 %t4581, label %fixslow1605, label %fixmerge1606
fixslow1605:
  %t4582 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1606
fixmerge1606:
  %t4583 = phi i64 [ %t4580, %fixfast1604 ], [ %t4582, %fixslow1605 ]
  %t4584 = call i64 @rt_cons(i64 1, i64 %t4583)
  ret i64 %t4584
else1603:
  %t4585 = ptrtoint ptr @.str.obj.265 to i64
  %t4586 = or i64 %t4585, 7
  %t4587 = call i64 @rt_string_eq(i64 %t4545, i64 %t4586)
  %t4588 = icmp ne i64 %t4587, 1
  br i1 %t4588, label %then1607, label %else1608
then1607:
  %t4589 = or i64 %a2, 40
  %t4590 = and i64 %t4589, 7
  %t4591 = icmp eq i64 %t4590, 0
  br i1 %t4591, label %fixfast1609, label %fixslow1610
fixfast1609:
  %t4592 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 40)
  %t4593 = extractvalue {i64, i1} %t4592, 0
  %t4594 = extractvalue {i64, i1} %t4592, 1
  br i1 %t4594, label %fixslow1610, label %fixmerge1611
fixslow1610:
  %t4595 = call i64 @rt_add(i64 %a2, i64 40)
  br label %fixmerge1611
fixmerge1611:
  %t4596 = phi i64 [ %t4593, %fixfast1609 ], [ %t4595, %fixslow1610 ]
  %t4597 = call i64 @rt_cons(i64 1, i64 %t4596)
  ret i64 %t4597
else1608:
  %t4598 = load i64, ptr @.sym.slot.267
  %t4599 = icmp eq i64 %t4598, 0
  br i1 %t4599, label %intern1612, label %interned1613
intern1612:
  %t4600 = call i64 @rt_intern(ptr @.str.sym.266)
  store i64 %t4600, ptr @.sym.slot.267
  br label %interned1613
interned1613:
  %t4601 = phi i64 [ %t4598, %else1608 ], [ %t4600, %intern1612 ]
  %t4602 = or i64 %a2, 8
  %t4603 = and i64 %t4602, 7
  %t4604 = icmp eq i64 %t4603, 0
  br i1 %t4604, label %fixfast1614, label %fixslow1615
fixfast1614:
  %t4605 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4606 = extractvalue {i64, i1} %t4605, 0
  %t4607 = extractvalue {i64, i1} %t4605, 1
  br i1 %t4607, label %fixslow1615, label %fixmerge1616
fixslow1615:
  %t4608 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1616
fixmerge1616:
  %t4609 = phi i64 [ %t4606, %fixfast1614 ], [ %t4608, %fixslow1615 ]
  %t4610 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4610)
  %t4611 = and i64 %t4610, -8
  %t4612 = inttoptr i64 %t4611 to ptr
  %t4613 = load i64, ptr %t4612
  %t4614 = inttoptr i64 %t4613 to ptr
  %t4615 = musttail call fastcc i64 %t4614(i64 %t4610, i64 2, i64 %t4601, i64 %t4609, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4615
else1591:
  %t4616 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t4617 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t4617)
  %t4618 = and i64 %t4617, -8
  %t4619 = inttoptr i64 %t4618 to ptr
  %t4620 = load i64, ptr %t4619
  %t4621 = inttoptr i64 %t4620 to ptr
  %t4622 = call fastcc i64%t4621(i64 %t4617, i64 1, i64 %t4616, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4623 = icmp ne i64 %t4622, 1
  br i1 %t4623, label %then1617, label %else1618
then1617:
  %t4624 = load i64, ptr @"emit.internal:rd-label"
  call void @rt_check_callable(i64 %t4624)
  %t4625 = and i64 %t4624, -8
  %t4626 = inttoptr i64 %t4625 to ptr
  %t4627 = load i64, ptr %t4626
  %t4628 = inttoptr i64 %t4627 to ptr
  %t4629 = musttail call fastcc i64 %t4628(i64 %t4624, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4629
else1618:
  %t4630 = or i64 %t4515, 736
  %t4631 = and i64 %t4630, 7
  %t4632 = icmp eq i64 %t4631, 0
  br i1 %t4632, label %fixfast1619, label %fixslow1620
fixfast1619:
  %t4633 = icmp eq i64 %t4515, 736
  %t4634 = select i1 %t4633, i64 257, i64 1
  br label %fixmerge1621
fixslow1620:
  %t4635 = call i64 @rt_num_eq(i64 %t4515, i64 736)
  br label %fixmerge1621
fixmerge1621:
  %t4636 = phi i64 [ %t4634, %fixfast1619 ], [ %t4635, %fixslow1620 ]
  %t4637 = icmp ne i64 %t4636, 1
  br i1 %t4637, label %then1622, label %else1623
then1622:
  %t4638 = load i64, ptr @"emit.internal:rd-char"
  call void @rt_check_callable(i64 %t4638)
  %t4639 = and i64 %t4638, -8
  %t4640 = inttoptr i64 %t4639 to ptr
  %t4641 = load i64, ptr %t4640
  %t4642 = inttoptr i64 %t4641 to ptr
  %t4643 = musttail call fastcc i64 %t4642(i64 %t4638, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4643
else1623:
  %t4644 = or i64 %t4515, 320
  %t4645 = and i64 %t4644, 7
  %t4646 = icmp eq i64 %t4645, 0
  br i1 %t4646, label %fixfast1624, label %fixslow1625
fixfast1624:
  %t4647 = icmp eq i64 %t4515, 320
  %t4648 = select i1 %t4647, i64 257, i64 1
  br label %fixmerge1626
fixslow1625:
  %t4649 = call i64 @rt_num_eq(i64 %t4515, i64 320)
  br label %fixmerge1626
fixmerge1626:
  %t4650 = phi i64 [ %t4648, %fixfast1624 ], [ %t4649, %fixslow1625 ]
  %t4651 = icmp ne i64 %t4650, 1
  br i1 %t4651, label %then1627, label %else1628
then1627:
  %t4652 = or i64 %a2, 8
  %t4653 = and i64 %t4652, 7
  %t4654 = icmp eq i64 %t4653, 0
  br i1 %t4654, label %fixfast1629, label %fixslow1630
fixfast1629:
  %t4655 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4656 = extractvalue {i64, i1} %t4655, 0
  %t4657 = extractvalue {i64, i1} %t4655, 1
  br i1 %t4657, label %fixslow1630, label %fixmerge1631
fixslow1630:
  %t4658 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1631
fixmerge1631:
  %t4659 = phi i64 [ %t4656, %fixfast1629 ], [ %t4658, %fixslow1630 ]
  %t4660 = or i64 %a2, 8
  %t4661 = and i64 %t4660, 7
  %t4662 = icmp eq i64 %t4661, 0
  br i1 %t4662, label %fixfast1632, label %fixslow1633
fixfast1632:
  %t4663 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4664 = extractvalue {i64, i1} %t4663, 0
  %t4665 = extractvalue {i64, i1} %t4663, 1
  br i1 %t4665, label %fixslow1633, label %fixmerge1634
fixslow1633:
  %t4666 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1634
fixmerge1634:
  %t4667 = phi i64 [ %t4664, %fixfast1632 ], [ %t4666, %fixslow1633 ]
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
  br i1 %t4681, label %then1635, label %else1636
then1635:
  ret i64 %t4673
else1636:
  %t4682 = call i64 @rt_car(i64 %t4673)
  %t4683 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t4683)
  %t4684 = and i64 %t4683, -8
  %t4685 = inttoptr i64 %t4684 to ptr
  %t4686 = load i64, ptr %t4685
  %t4687 = inttoptr i64 %t4686 to ptr
  %t4688 = call fastcc i64%t4687(i64 %t4683, i64 1, i64 %t4682, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4689 = call i64 @rt_cdr(i64 %t4673)
  %t4690 = call i64 @rt_cons(i64 %t4688, i64 %t4689)
  ret i64 %t4690
else1628:
  %t4691 = or i64 %t4515, 472
  %t4692 = and i64 %t4691, 7
  %t4693 = icmp eq i64 %t4692, 0
  br i1 %t4693, label %fixfast1637, label %fixslow1638
fixfast1637:
  %t4694 = icmp eq i64 %t4515, 472
  %t4695 = select i1 %t4694, i64 257, i64 1
  br label %fixmerge1639
fixslow1638:
  %t4696 = call i64 @rt_num_eq(i64 %t4515, i64 472)
  br label %fixmerge1639
fixmerge1639:
  %t4697 = phi i64 [ %t4695, %fixfast1637 ], [ %t4696, %fixslow1638 ]
  %t4698 = icmp ne i64 %t4697, 1
  br i1 %t4698, label %then1640, label %else1641
then1640:
  %t4699 = load i64, ptr @"emit.internal:rd-state-child"
  call void @rt_check_callable(i64 %t4699)
  %t4700 = and i64 %t4699, -8
  %t4701 = inttoptr i64 %t4700 to ptr
  %t4702 = load i64, ptr %t4701
  %t4703 = inttoptr i64 %t4702 to ptr
  %t4704 = call fastcc i64%t4703(i64 %t4699, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4705 = or i64 %a2, 8
  %t4706 = and i64 %t4705, 7
  %t4707 = icmp eq i64 %t4706, 0
  br i1 %t4707, label %fixfast1642, label %fixslow1643
fixfast1642:
  %t4708 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4709 = extractvalue {i64, i1} %t4708, 0
  %t4710 = extractvalue {i64, i1} %t4708, 1
  br i1 %t4710, label %fixslow1643, label %fixmerge1644
fixslow1643:
  %t4711 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1644
fixmerge1644:
  %t4712 = phi i64 [ %t4709, %fixfast1642 ], [ %t4711, %fixslow1643 ]
  %t4713 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4713)
  %t4714 = and i64 %t4713, -8
  %t4715 = inttoptr i64 %t4714 to ptr
  %t4716 = load i64, ptr %t4715
  %t4717 = inttoptr i64 %t4716 to ptr
  %t4718 = call fastcc i64%t4717(i64 %t4713, i64 4, i64 %a0, i64 %a1, i64 %t4712, i64 %t4704, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4719 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t4719)
  %t4720 = and i64 %t4719, -8
  %t4721 = inttoptr i64 %t4720 to ptr
  %t4722 = load i64, ptr %t4721
  %t4723 = inttoptr i64 %t4722 to ptr
  %t4724 = call fastcc i64%t4723(i64 %t4719, i64 4, i64 %a0, i64 %a1, i64 %t4718, i64 %t4704, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4725 = load i64, ptr @"emit.internal:rd-finish"
  call void @rt_check_callable(i64 %t4725)
  %t4726 = and i64 %t4725, -8
  %t4727 = inttoptr i64 %t4726 to ptr
  %t4728 = load i64, ptr %t4727
  %t4729 = inttoptr i64 %t4728 to ptr
  %t4730 = call fastcc i64%t4729(i64 %t4725, i64 2, i64 %t4704, i64 %t4724, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4731 = call i64 @rt_cdr(i64 %t4730)
  %t4732 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4732)
  %t4733 = and i64 %t4732, -8
  %t4734 = inttoptr i64 %t4733 to ptr
  %t4735 = load i64, ptr %t4734
  %t4736 = inttoptr i64 %t4735 to ptr
  %t4737 = call fastcc i64%t4736(i64 %t4732, i64 1, i64 %t4731, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4738 = icmp ne i64 %t4737, 1
  br i1 %t4738, label %then1645, label %else1646
then1645:
  ret i64 %t4730
else1646:
  %t4739 = call i64 @rt_cdr(i64 %t4730)
  %t4740 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4740)
  %t4741 = and i64 %t4740, -8
  %t4742 = inttoptr i64 %t4741 to ptr
  %t4743 = load i64, ptr %t4742
  %t4744 = inttoptr i64 %t4743 to ptr
  %t4745 = call fastcc i64%t4744(i64 %t4740, i64 4, i64 %a0, i64 %a1, i64 %t4739, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4746 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t4746)
  %t4747 = and i64 %t4746, -8
  %t4748 = inttoptr i64 %t4747 to ptr
  %t4749 = load i64, ptr %t4748
  %t4750 = inttoptr i64 %t4749 to ptr
  %t4751 = musttail call fastcc i64 %t4750(i64 %t4746, i64 4, i64 %a0, i64 %a1, i64 %t4745, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4751
else1641:
  %t4752 = or i64 %t4515, 936
  %t4753 = and i64 %t4752, 7
  %t4754 = icmp eq i64 %t4753, 0
  br i1 %t4754, label %fixfast1647, label %fixslow1648
fixfast1647:
  %t4755 = icmp eq i64 %t4515, 936
  %t4756 = select i1 %t4755, i64 257, i64 1
  br label %fixmerge1649
fixslow1648:
  %t4757 = call i64 @rt_num_eq(i64 %t4515, i64 936)
  br label %fixmerge1649
fixmerge1649:
  %t4758 = phi i64 [ %t4756, %fixfast1647 ], [ %t4757, %fixslow1648 ]
  %t4759 = icmp ne i64 %t4758, 1
  br i1 %t4759, label %then1650, label %else1651
then1650:
  %t4760 = or i64 %a2, 16
  %t4761 = and i64 %t4760, 7
  %t4762 = icmp eq i64 %t4761, 0
  br i1 %t4762, label %fixfast1653, label %fixslow1654
fixfast1653:
  %t4763 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t4764 = extractvalue {i64, i1} %t4763, 0
  %t4765 = extractvalue {i64, i1} %t4763, 1
  br i1 %t4765, label %fixslow1654, label %fixmerge1655
fixslow1654:
  %t4766 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge1655
fixmerge1655:
  %t4767 = phi i64 [ %t4764, %fixfast1653 ], [ %t4766, %fixslow1654 ]
  %t4768 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t4768)
  %t4769 = and i64 %t4768, -8
  %t4770 = inttoptr i64 %t4769 to ptr
  %t4771 = load i64, ptr %t4770
  %t4772 = inttoptr i64 %t4771 to ptr
  %t4773 = call fastcc i64%t4772(i64 %t4768, i64 3, i64 %a0, i64 %a1, i64 %t4767, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4774 = icmp ne i64 %t4773, 1
  br i1 %t4774, label %then1656, label %else1657
then1656:
  %t4775 = or i64 %a2, 8
  %t4776 = and i64 %t4775, 7
  %t4777 = icmp eq i64 %t4776, 0
  br i1 %t4777, label %fixfast1659, label %fixslow1660
fixfast1659:
  %t4778 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4779 = extractvalue {i64, i1} %t4778, 0
  %t4780 = extractvalue {i64, i1} %t4778, 1
  br i1 %t4780, label %fixslow1660, label %fixmerge1661
fixslow1660:
  %t4781 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1661
fixmerge1661:
  %t4782 = phi i64 [ %t4779, %fixfast1659 ], [ %t4781, %fixslow1660 ]
  %t4783 = call i64 @rt_string_ref(i64 %t4773, i64 %t4782)
  %t4784 = call i64 @rt_char_to_integer(i64 %t4783)
  %t4785 = or i64 %t4784, 448
  %t4786 = and i64 %t4785, 7
  %t4787 = icmp eq i64 %t4786, 0
  br i1 %t4787, label %fixfast1662, label %fixslow1663
fixfast1662:
  %t4788 = icmp eq i64 %t4784, 448
  %t4789 = select i1 %t4788, i64 257, i64 1
  br label %fixmerge1664
fixslow1663:
  %t4790 = call i64 @rt_num_eq(i64 %t4784, i64 448)
  br label %fixmerge1664
fixmerge1664:
  %t4791 = phi i64 [ %t4789, %fixfast1662 ], [ %t4790, %fixslow1663 ]
  %t4792 = icmp ne i64 %t4791, 1
  br i1 %t4792, label %then1665, label %else1666
then1665:
  %t4793 = or i64 %a2, 16
  %t4794 = and i64 %t4793, 7
  %t4795 = icmp eq i64 %t4794, 0
  br i1 %t4795, label %fixfast1668, label %fixslow1669
fixfast1668:
  %t4796 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t4797 = extractvalue {i64, i1} %t4796, 0
  %t4798 = extractvalue {i64, i1} %t4796, 1
  br i1 %t4798, label %fixslow1669, label %fixmerge1670
fixslow1669:
  %t4799 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge1670
fixmerge1670:
  %t4800 = phi i64 [ %t4797, %fixfast1668 ], [ %t4799, %fixslow1669 ]
  %t4801 = call i64 @rt_string_ref(i64 %t4773, i64 %t4800)
  %t4802 = call i64 @rt_char_to_integer(i64 %t4801)
  %t4803 = or i64 %t4802, 320
  %t4804 = and i64 %t4803, 7
  %t4805 = icmp eq i64 %t4804, 0
  br i1 %t4805, label %fixfast1671, label %fixslow1672
fixfast1671:
  %t4806 = icmp eq i64 %t4802, 320
  %t4807 = select i1 %t4806, i64 257, i64 1
  br label %fixmerge1673
fixslow1672:
  %t4808 = call i64 @rt_num_eq(i64 %t4802, i64 320)
  br label %fixmerge1673
fixmerge1673:
  %t4809 = phi i64 [ %t4807, %fixfast1671 ], [ %t4808, %fixslow1672 ]
  br label %merge1667
else1666:
  br label %merge1667
merge1667:
  %t4810 = phi i64 [ %t4809, %fixmerge1673 ], [ 1, %else1666 ]
  br label %merge1658
else1657:
  br label %merge1658
merge1658:
  %t4811 = phi i64 [ %t4810, %merge1667 ], [ 1, %else1657 ]
  br label %merge1652
else1651:
  br label %merge1652
merge1652:
  %t4812 = phi i64 [ %t4811, %merge1658 ], [ 1, %else1651 ]
  %t4813 = icmp ne i64 %t4812, 1
  br i1 %t4813, label %then1674, label %else1675
then1674:
  %t4814 = or i64 %a2, 24
  %t4815 = and i64 %t4814, 7
  %t4816 = icmp eq i64 %t4815, 0
  br i1 %t4816, label %fixfast1676, label %fixslow1677
fixfast1676:
  %t4817 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 24)
  %t4818 = extractvalue {i64, i1} %t4817, 0
  %t4819 = extractvalue {i64, i1} %t4817, 1
  br i1 %t4819, label %fixslow1677, label %fixmerge1678
fixslow1677:
  %t4820 = call i64 @rt_add(i64 %a2, i64 24)
  br label %fixmerge1678
fixmerge1678:
  %t4821 = phi i64 [ %t4818, %fixfast1676 ], [ %t4820, %fixslow1677 ]
  %t4822 = or i64 %a2, 8
  %t4823 = and i64 %t4822, 7
  %t4824 = icmp eq i64 %t4823, 0
  br i1 %t4824, label %fixfast1679, label %fixslow1680
fixfast1679:
  %t4825 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4826 = extractvalue {i64, i1} %t4825, 0
  %t4827 = extractvalue {i64, i1} %t4825, 1
  br i1 %t4827, label %fixslow1680, label %fixmerge1681
fixslow1680:
  %t4828 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1681
fixmerge1681:
  %t4829 = phi i64 [ %t4826, %fixfast1679 ], [ %t4828, %fixslow1680 ]
  %t4830 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t4830)
  %t4831 = and i64 %t4830, -8
  %t4832 = inttoptr i64 %t4831 to ptr
  %t4833 = load i64, ptr %t4832
  %t4834 = inttoptr i64 %t4833 to ptr
  %t4835 = call fastcc i64%t4834(i64 %t4830, i64 6, i64 %a0, i64 %a1, i64 %t4821, i64 2, i64 %a3, i64 %t4829, i64 0, i64 0, ptr null)
  %t4836 = call i64 @rt_cdr(i64 %t4835)
  %t4837 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4837)
  %t4838 = and i64 %t4837, -8
  %t4839 = inttoptr i64 %t4838 to ptr
  %t4840 = load i64, ptr %t4839
  %t4841 = inttoptr i64 %t4840 to ptr
  %t4842 = call fastcc i64%t4841(i64 %t4837, i64 1, i64 %t4836, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4843 = icmp ne i64 %t4842, 1
  br i1 %t4843, label %then1682, label %else1683
then1682:
  ret i64 %t4835
else1683:
  %t4844 = call i64 @rt_car(i64 %t4835)
  %t4845 = load i64, ptr @"emit.internal:list->bytevector"
  call void @rt_check_callable(i64 %t4845)
  %t4846 = and i64 %t4845, -8
  %t4847 = inttoptr i64 %t4846 to ptr
  %t4848 = load i64, ptr %t4847
  %t4849 = inttoptr i64 %t4848 to ptr
  %t4850 = call fastcc i64%t4849(i64 %t4845, i64 1, i64 %t4844, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4851 = call i64 @rt_cdr(i64 %t4835)
  %t4852 = call i64 @rt_cons(i64 %t4850, i64 %t4851)
  ret i64 %t4852
else1675:
  %t4853 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t4853)
  %t4854 = and i64 %t4853, -8
  %t4855 = inttoptr i64 %t4854 to ptr
  %t4856 = load i64, ptr %t4855
  %t4857 = inttoptr i64 %t4856 to ptr
  %t4858 = call fastcc i64%t4857(i64 %t4853, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4859 = load i64, ptr @"emit.internal:rd-latest"
  call void @rt_check_callable(i64 %t4859)
  %t4860 = and i64 %t4859, -8
  %t4861 = inttoptr i64 %t4860 to ptr
  %t4862 = load i64, ptr %t4861
  %t4863 = inttoptr i64 %t4862 to ptr
  %t4864 = call fastcc i64%t4863(i64 %t4859, i64 2, i64 %a0, i64 %t4858, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4865 = or i64 %a2, 8
  %t4866 = and i64 %t4865, 7
  %t4867 = icmp eq i64 %t4866, 0
  br i1 %t4867, label %fixfast1684, label %fixslow1685
fixfast1684:
  %t4868 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4869 = extractvalue {i64, i1} %t4868, 0
  %t4870 = extractvalue {i64, i1} %t4868, 1
  br i1 %t4870, label %fixslow1685, label %fixmerge1686
fixslow1685:
  %t4871 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1686
fixmerge1686:
  %t4872 = phi i64 [ %t4869, %fixfast1684 ], [ %t4871, %fixslow1685 ]
  %t4873 = call i64 @rt_substring(i64 %t4864, i64 %t4872, i64 %t4858)
  %t4874 = load i64, ptr @"emit.internal:rd-number"
  call void @rt_check_callable(i64 %t4874)
  %t4875 = and i64 %t4874, -8
  %t4876 = inttoptr i64 %t4875 to ptr
  %t4877 = load i64, ptr %t4876
  %t4878 = inttoptr i64 %t4877 to ptr
  %t4879 = call fastcc i64%t4878(i64 %t4874, i64 2, i64 %t4873, i64 80, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4880 = load i64, ptr @"emit.internal:rd-number-reason?"
  call void @rt_check_callable(i64 %t4880)
  %t4881 = and i64 %t4880, -8
  %t4882 = inttoptr i64 %t4881 to ptr
  %t4883 = load i64, ptr %t4882
  %t4884 = inttoptr i64 %t4883 to ptr
  %t4885 = call fastcc i64%t4884(i64 %t4880, i64 1, i64 %t4879, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4886 = icmp ne i64 %t4885, 1
  br i1 %t4886, label %then1687, label %else1688
then1687:
  %t4887 = or i64 %a2, 8
  %t4888 = and i64 %t4887, 7
  %t4889 = icmp eq i64 %t4888, 0
  br i1 %t4889, label %fixfast1689, label %fixslow1690
fixfast1689:
  %t4890 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4891 = extractvalue {i64, i1} %t4890, 0
  %t4892 = extractvalue {i64, i1} %t4890, 1
  br i1 %t4892, label %fixslow1690, label %fixmerge1691
fixslow1690:
  %t4893 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1691
fixmerge1691:
  %t4894 = phi i64 [ %t4891, %fixfast1689 ], [ %t4893, %fixslow1690 ]
  %t4895 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4895)
  %t4896 = and i64 %t4895, -8
  %t4897 = inttoptr i64 %t4896 to ptr
  %t4898 = load i64, ptr %t4897
  %t4899 = inttoptr i64 %t4898 to ptr
  %t4900 = musttail call fastcc i64 %t4899(i64 %t4895, i64 2, i64 %t4879, i64 %t4894, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4900
else1688:
  %t4901 = call i64 @rt_cons(i64 %t4879, i64 %t4858)
  ret i64 %t4901
}

define fastcc i64 @"emit.internal:code:rd-char-name"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4905 = icmp eq i64 %argc, 1
  br i1 %t4905, label %argok1693, label %arityerr1692
arityerr1692:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.269)
  unreachable
argok1693:
  %t4906 = ptrtoint ptr @.str.obj.271 to i64
  %t4907 = or i64 %t4906, 7
  %t4908 = call i64 @rt_string_eq(i64 %a0, i64 %t4907)
  %t4909 = icmp ne i64 %t4908, 1
  br i1 %t4909, label %then1694, label %else1695
then1694:
  %t4910 = call i64 @rt_integer_to_char(i64 56)
  ret i64 %t4910
else1695:
  %t4911 = ptrtoint ptr @.str.obj.273 to i64
  %t4912 = or i64 %t4911, 7
  %t4913 = call i64 @rt_string_eq(i64 %a0, i64 %t4912)
  %t4914 = icmp ne i64 %t4913, 1
  br i1 %t4914, label %then1696, label %else1697
then1696:
  %t4915 = call i64 @rt_integer_to_char(i64 64)
  ret i64 %t4915
else1697:
  %t4916 = ptrtoint ptr @.str.obj.275 to i64
  %t4917 = or i64 %t4916, 7
  %t4918 = call i64 @rt_string_eq(i64 %a0, i64 %t4917)
  %t4919 = icmp ne i64 %t4918, 1
  br i1 %t4919, label %then1698, label %else1699
then1698:
  %t4920 = call i64 @rt_integer_to_char(i64 1016)
  ret i64 %t4920
else1699:
  %t4921 = ptrtoint ptr @.str.obj.277 to i64
  %t4922 = or i64 %t4921, 7
  %t4923 = call i64 @rt_string_eq(i64 %a0, i64 %t4922)
  %t4924 = icmp ne i64 %t4923, 1
  br i1 %t4924, label %then1700, label %else1701
then1700:
  %t4925 = call i64 @rt_integer_to_char(i64 216)
  ret i64 %t4925
else1701:
  %t4926 = ptrtoint ptr @.str.obj.279 to i64
  %t4927 = or i64 %t4926, 7
  %t4928 = call i64 @rt_string_eq(i64 %a0, i64 %t4927)
  %t4929 = icmp ne i64 %t4928, 1
  br i1 %t4929, label %then1702, label %else1703
then1702:
  %t4930 = call i64 @rt_integer_to_char(i64 80)
  ret i64 %t4930
else1703:
  %t4931 = ptrtoint ptr @.str.obj.281 to i64
  %t4932 = or i64 %t4931, 7
  %t4933 = call i64 @rt_string_eq(i64 %a0, i64 %t4932)
  %t4934 = icmp ne i64 %t4933, 1
  br i1 %t4934, label %then1704, label %else1705
then1704:
  %t4935 = call i64 @rt_integer_to_char(i64 0)
  ret i64 %t4935
else1705:
  %t4936 = ptrtoint ptr @.str.obj.283 to i64
  %t4937 = or i64 %t4936, 7
  %t4938 = call i64 @rt_string_eq(i64 %a0, i64 %t4937)
  %t4939 = icmp ne i64 %t4938, 1
  br i1 %t4939, label %then1706, label %else1707
then1706:
  %t4940 = call i64 @rt_integer_to_char(i64 104)
  ret i64 %t4940
else1707:
  %t4941 = ptrtoint ptr @.str.obj.285 to i64
  %t4942 = or i64 %t4941, 7
  %t4943 = call i64 @rt_string_eq(i64 %a0, i64 %t4942)
  %t4944 = icmp ne i64 %t4943, 1
  br i1 %t4944, label %then1708, label %else1709
then1708:
  %t4945 = call i64 @rt_integer_to_char(i64 256)
  ret i64 %t4945
else1709:
  %t4946 = ptrtoint ptr @.str.obj.287 to i64
  %t4947 = or i64 %t4946, 7
  %t4948 = call i64 @rt_string_eq(i64 %a0, i64 %t4947)
  %t4949 = icmp ne i64 %t4948, 1
  br i1 %t4949, label %then1710, label %else1711
then1710:
  %t4950 = call i64 @rt_integer_to_char(i64 72)
  ret i64 %t4950
else1711:
  %t4951 = ptrtoint ptr @.str.obj.289 to i64
  %t4952 = or i64 %t4951, 7
  %t4953 = call i64 @rt_string_eq(i64 %a0, i64 %t4952)
  %t4954 = icmp ne i64 %t4953, 1
  br i1 %t4954, label %then1712, label %else1713
then1712:
  %t4955 = call i64 @rt_integer_to_char(i64 0)
  ret i64 %t4955
else1713:
  %t4956 = ptrtoint ptr @.str.obj.291 to i64
  %t4957 = or i64 %t4956, 7
  %t4958 = call i64 @rt_string_eq(i64 %a0, i64 %t4957)
  %t4959 = icmp ne i64 %t4958, 1
  br i1 %t4959, label %then1714, label %else1715
then1714:
  %t4960 = call i64 @rt_integer_to_char(i64 216)
  ret i64 %t4960
else1715:
  %t4961 = ptrtoint ptr @.str.obj.293 to i64
  %t4962 = or i64 %t4961, 7
  %t4963 = call i64 @rt_string_eq(i64 %a0, i64 %t4962)
  %t4964 = icmp ne i64 %t4963, 1
  br i1 %t4964, label %then1716, label %else1717
then1716:
  %t4965 = call i64 @rt_integer_to_char(i64 216)
  ret i64 %t4965
else1717:
  %t4966 = ptrtoint ptr @.str.obj.295 to i64
  %t4967 = or i64 %t4966, 7
  %t4968 = call i64 @rt_string_eq(i64 %a0, i64 %t4967)
  %t4969 = icmp ne i64 %t4968, 1
  br i1 %t4969, label %then1718, label %else1719
then1718:
  %t4970 = call i64 @rt_integer_to_char(i64 96)
  ret i64 %t4970
else1719:
  ret i64 1
}

define fastcc i64 @"emit.internal:code_1323"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4974 = icmp eq i64 %argc, 2
  br i1 %t4974, label %argok1721, label %arityerr1720
arityerr1720:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.297)
  unreachable
argok1721:
  %t4975 = and i64 %self, -8
  %t4976 = inttoptr i64 %t4975 to ptr
  %t4977 = getelementptr i64, ptr %t4976, i64 1
  %t4978 = load i64, ptr %t4977
  %t4979 = or i64 %a0, %t4978
  %t4980 = and i64 %t4979, 7
  %t4981 = icmp eq i64 %t4980, 0
  br i1 %t4981, label %fixfast1722, label %fixslow1723
fixfast1722:
  %t4982 = icmp slt i64 %a0, %t4978
  %t4983 = select i1 %t4982, i64 257, i64 1
  br label %fixmerge1724
fixslow1723:
  %t4984 = call i64 @rt_lt(i64 %a0, i64 %t4978)
  br label %fixmerge1724
fixmerge1724:
  %t4985 = phi i64 [ %t4983, %fixfast1722 ], [ %t4984, %fixslow1723 ]
  %t4986 = icmp ne i64 %t4985, 1
  br i1 %t4986, label %then1725, label %else1726
then1725:
  %t4987 = and i64 %self, -8
  %t4988 = inttoptr i64 %t4987 to ptr
  %t4989 = getelementptr i64, ptr %t4988, i64 2
  %t4990 = load i64, ptr %t4989
  %t4991 = call i64 @rt_string_ref(i64 %t4990, i64 %a0)
  %t4992 = load i64, ptr @"emit.internal:rd-hex-digit?"
  call void @rt_check_callable(i64 %t4992)
  %t4993 = and i64 %t4992, -8
  %t4994 = inttoptr i64 %t4993 to ptr
  %t4995 = load i64, ptr %t4994
  %t4996 = inttoptr i64 %t4995 to ptr
  %t4997 = call fastcc i64%t4996(i64 %t4992, i64 1, i64 %t4991, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4998 = icmp ne i64 %t4997, 1
  br i1 %t4998, label %then1727, label %else1728
then1727:
  %t4999 = or i64 %a0, 8
  %t5000 = and i64 %t4999, 7
  %t5001 = icmp eq i64 %t5000, 0
  br i1 %t5001, label %fixfast1729, label %fixslow1730
fixfast1729:
  %t5002 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5003 = extractvalue {i64, i1} %t5002, 0
  %t5004 = extractvalue {i64, i1} %t5002, 1
  br i1 %t5004, label %fixslow1730, label %fixmerge1731
fixslow1730:
  %t5005 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1731
fixmerge1731:
  %t5006 = phi i64 [ %t5003, %fixfast1729 ], [ %t5005, %fixslow1730 ]
  %t5007 = or i64 %a1, 128
  %t5008 = and i64 %t5007, 7
  %t5009 = icmp eq i64 %t5008, 0
  br i1 %t5009, label %fixfast1732, label %fixslow1733
fixfast1732:
  %t5010 = ashr i64 %a1, 3
  %t5011 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t5010, i64 128)
  %t5012 = extractvalue {i64, i1} %t5011, 0
  %t5013 = extractvalue {i64, i1} %t5011, 1
  br i1 %t5013, label %fixslow1733, label %fixmerge1734
fixslow1733:
  %t5014 = call i64 @rt_mul(i64 %a1, i64 128)
  br label %fixmerge1734
fixmerge1734:
  %t5015 = phi i64 [ %t5012, %fixfast1732 ], [ %t5014, %fixslow1733 ]
  %t5016 = load i64, ptr @"emit.internal:rd-hex-digit"
  call void @rt_check_callable(i64 %t5016)
  %t5017 = and i64 %t5016, -8
  %t5018 = inttoptr i64 %t5017 to ptr
  %t5019 = load i64, ptr %t5018
  %t5020 = inttoptr i64 %t5019 to ptr
  %t5021 = call fastcc i64%t5020(i64 %t5016, i64 1, i64 %t4991, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5022 = or i64 %t5015, %t5021
  %t5023 = and i64 %t5022, 7
  %t5024 = icmp eq i64 %t5023, 0
  br i1 %t5024, label %fixfast1735, label %fixslow1736
fixfast1735:
  %t5025 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5015, i64 %t5021)
  %t5026 = extractvalue {i64, i1} %t5025, 0
  %t5027 = extractvalue {i64, i1} %t5025, 1
  br i1 %t5027, label %fixslow1736, label %fixmerge1737
fixslow1736:
  %t5028 = call i64 @rt_add(i64 %t5015, i64 %t5021)
  br label %fixmerge1737
fixmerge1737:
  %t5029 = phi i64 [ %t5026, %fixfast1735 ], [ %t5028, %fixslow1736 ]
  %t5030 = musttail call fastcc i64 @"emit.internal:code_1323"(i64 %self, i64 2, i64 %t5006, i64 %t5029, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5030
else1728:
  ret i64 1
else1726:
  ret i64 %a1
}

define fastcc i64 @"emit.internal:code:rd-char-hex"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5031 = icmp eq i64 %argc, 1
  br i1 %t5031, label %argok1739, label %arityerr1738
arityerr1738:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.299)
  unreachable
argok1739:
  %t5032 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t5033 = call i64 @rt_char_to_integer(i64 %t5032)
  %t5034 = or i64 %t5033, 960
  %t5035 = and i64 %t5034, 7
  %t5036 = icmp eq i64 %t5035, 0
  br i1 %t5036, label %fixfast1740, label %fixslow1741
fixfast1740:
  %t5037 = icmp eq i64 %t5033, 960
  %t5038 = select i1 %t5037, i64 257, i64 1
  br label %fixmerge1742
fixslow1741:
  %t5039 = call i64 @rt_num_eq(i64 %t5033, i64 960)
  br label %fixmerge1742
fixmerge1742:
  %t5040 = phi i64 [ %t5038, %fixfast1740 ], [ %t5039, %fixslow1741 ]
  %t5041 = icmp ne i64 %t5040, 1
  br i1 %t5041, label %then1743, label %else1744
then1743:
  %t5042 = call i64 @rt_string_length(i64 %a0)
  %t5043 = call ptr @rt_alloc_words(i64 4)
  %t5044 = ptrtoint ptr %t5043 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1323" to i64), ptr %t5043
  %t5045 = or i64 %t5044, 4
  %t5046 = getelementptr i64, ptr %t5043, i64 1
  store i64 %t5042, ptr %t5046
  %t5047 = getelementptr i64, ptr %t5043, i64 2
  store i64 %a0, ptr %t5047
  %t5048 = getelementptr i64, ptr %t5043, i64 3
  store i64 %t5045, ptr %t5048
  %t5049 = musttail call fastcc i64 @"emit.internal:code_1323"(i64 %t5045, i64 2, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5049
else1744:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5053 = icmp eq i64 %argc, 4
  br i1 %t5053, label %argok1746, label %arityerr1745
arityerr1745:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.301)
  unreachable
argok1746:
  %t5054 = or i64 %a2, 8
  %t5055 = and i64 %t5054, 7
  %t5056 = icmp eq i64 %t5055, 0
  br i1 %t5056, label %fixfast1747, label %fixslow1748
fixfast1747:
  %t5057 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5058 = extractvalue {i64, i1} %t5057, 0
  %t5059 = extractvalue {i64, i1} %t5057, 1
  br i1 %t5059, label %fixslow1748, label %fixmerge1749
fixslow1748:
  %t5060 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1749
fixmerge1749:
  %t5061 = phi i64 [ %t5058, %fixfast1747 ], [ %t5060, %fixslow1748 ]
  %t5062 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t5062)
  %t5063 = and i64 %t5062, -8
  %t5064 = inttoptr i64 %t5063 to ptr
  %t5065 = load i64, ptr %t5064
  %t5066 = inttoptr i64 %t5065 to ptr
  %t5067 = call fastcc i64%t5066(i64 %t5062, i64 3, i64 %a0, i64 %a1, i64 %t5061, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5068 = call i64 @rt_not(i64 %t5067)
  %t5069 = icmp ne i64 %t5068, 1
  br i1 %t5069, label %then1750, label %else1751
then1750:
  %t5070 = load i64, ptr @.sym.slot.257
  %t5071 = icmp eq i64 %t5070, 0
  br i1 %t5071, label %intern1752, label %interned1753
intern1752:
  %t5072 = call i64 @rt_intern(ptr @.str.sym.256)
  store i64 %t5072, ptr @.sym.slot.257
  br label %interned1753
interned1753:
  %t5073 = phi i64 [ %t5070, %then1750 ], [ %t5072, %intern1752 ]
  %t5074 = or i64 %a2, 8
  %t5075 = and i64 %t5074, 7
  %t5076 = icmp eq i64 %t5075, 0
  br i1 %t5076, label %fixfast1754, label %fixslow1755
fixfast1754:
  %t5077 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t5078 = extractvalue {i64, i1} %t5077, 0
  %t5079 = extractvalue {i64, i1} %t5077, 1
  br i1 %t5079, label %fixslow1755, label %fixmerge1756
fixslow1755:
  %t5080 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1756
fixmerge1756:
  %t5081 = phi i64 [ %t5078, %fixfast1754 ], [ %t5080, %fixslow1755 ]
  %t5082 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5082)
  %t5083 = and i64 %t5082, -8
  %t5084 = inttoptr i64 %t5083 to ptr
  %t5085 = load i64, ptr %t5084
  %t5086 = inttoptr i64 %t5085 to ptr
  %t5087 = musttail call fastcc i64 %t5086(i64 %t5082, i64 2, i64 %t5073, i64 %t5081, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5087
else1751:
  %t5088 = call i64 @rt_string_length(i64 %t5067)
  %t5089 = or i64 %a2, 8
  %t5090 = and i64 %t5089, 7
  %t5091 = icmp eq i64 %t5090, 0
  br i1 %t5091, label %fixfast1757, label %fixslow1758
fixfast1757:
  %t5092 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5093 = extractvalue {i64, i1} %t5092, 0
  %t5094 = extractvalue {i64, i1} %t5092, 1
  br i1 %t5094, label %fixslow1758, label %fixmerge1759
fixslow1758:
  %t5095 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1759
fixmerge1759:
  %t5096 = phi i64 [ %t5093, %fixfast1757 ], [ %t5095, %fixslow1758 ]
  %t5097 = or i64 %t5096, 8
  %t5098 = and i64 %t5097, 7
  %t5099 = icmp eq i64 %t5098, 0
  br i1 %t5099, label %fixfast1760, label %fixslow1761
fixfast1760:
  %t5100 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5096, i64 8)
  %t5101 = extractvalue {i64, i1} %t5100, 0
  %t5102 = extractvalue {i64, i1} %t5100, 1
  br i1 %t5102, label %fixslow1761, label %fixmerge1762
fixslow1761:
  %t5103 = call i64 @rt_add(i64 %t5096, i64 8)
  br label %fixmerge1762
fixmerge1762:
  %t5104 = phi i64 [ %t5101, %fixfast1760 ], [ %t5103, %fixslow1761 ]
  %t5105 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t5105)
  %t5106 = and i64 %t5105, -8
  %t5107 = inttoptr i64 %t5106 to ptr
  %t5108 = load i64, ptr %t5107
  %t5109 = inttoptr i64 %t5108 to ptr
  %t5110 = call fastcc i64%t5109(i64 %t5105, i64 3, i64 %t5067, i64 %t5088, i64 %t5104, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5111 = load i64, ptr @"emit.internal:rd-latest"
  call void @rt_check_callable(i64 %t5111)
  %t5112 = and i64 %t5111, -8
  %t5113 = inttoptr i64 %t5112 to ptr
  %t5114 = load i64, ptr %t5113
  %t5115 = inttoptr i64 %t5114 to ptr
  %t5116 = call fastcc i64%t5115(i64 %t5111, i64 2, i64 %t5067, i64 %t5110, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5117 = call i64 @rt_substring(i64 %t5116, i64 %t5096, i64 %t5110)
  %t5118 = call i64 @rt_string_length(i64 %t5117)
  %t5119 = or i64 %t5118, 8
  %t5120 = and i64 %t5119, 7
  %t5121 = icmp eq i64 %t5120, 0
  br i1 %t5121, label %fixfast1763, label %fixslow1764
fixfast1763:
  %t5122 = icmp eq i64 %t5118, 8
  %t5123 = select i1 %t5122, i64 257, i64 1
  br label %fixmerge1765
fixslow1764:
  %t5124 = call i64 @rt_num_eq(i64 %t5118, i64 8)
  br label %fixmerge1765
fixmerge1765:
  %t5125 = phi i64 [ %t5123, %fixfast1763 ], [ %t5124, %fixslow1764 ]
  %t5126 = icmp ne i64 %t5125, 1
  br i1 %t5126, label %then1766, label %else1767
then1766:
  %t5127 = call i64 @rt_string_ref(i64 %t5067, i64 %t5096)
  %t5128 = call i64 @rt_cons(i64 %t5127, i64 %t5110)
  ret i64 %t5128
else1767:
  %t5129 = load i64, ptr @"emit.internal:rd-fold?"
  call void @rt_check_callable(i64 %t5129)
  %t5130 = and i64 %t5129, -8
  %t5131 = inttoptr i64 %t5130 to ptr
  %t5132 = load i64, ptr %t5131
  %t5133 = inttoptr i64 %t5132 to ptr
  %t5134 = call fastcc i64%t5133(i64 %t5129, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5135 = icmp ne i64 %t5134, 1
  br i1 %t5135, label %then1768, label %else1769
then1768:
  %t5136 = load i64, ptr @"emit.internal:rd-fold-token"
  call void @rt_check_callable(i64 %t5136)
  %t5137 = and i64 %t5136, -8
  %t5138 = inttoptr i64 %t5137 to ptr
  %t5139 = load i64, ptr %t5138
  %t5140 = inttoptr i64 %t5139 to ptr
  %t5141 = call fastcc i64%t5140(i64 %t5136, i64 1, i64 %t5117, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1770
else1769:
  br label %merge1770
merge1770:
  %t5142 = phi i64 [ %t5141, %then1768 ], [ %t5117, %else1769 ]
  %t5143 = load i64, ptr @"emit.internal:rd-char-hex"
  call void @rt_check_callable(i64 %t5143)
  %t5144 = and i64 %t5143, -8
  %t5145 = inttoptr i64 %t5144 to ptr
  %t5146 = load i64, ptr %t5145
  %t5147 = inttoptr i64 %t5146 to ptr
  %t5148 = call fastcc i64%t5147(i64 %t5143, i64 1, i64 %t5142, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5149 = icmp ne i64 %t5148, 1
  br i1 %t5149, label %then1771, label %else1772
then1771:
  %t5150 = call i64 @rt_integer_to_char(i64 %t5148)
  %t5151 = call i64 @rt_cons(i64 %t5150, i64 %t5110)
  ret i64 %t5151
else1772:
  %t5152 = load i64, ptr @"emit.internal:rd-char-name"
  call void @rt_check_callable(i64 %t5152)
  %t5153 = and i64 %t5152, -8
  %t5154 = inttoptr i64 %t5153 to ptr
  %t5155 = load i64, ptr %t5154
  %t5156 = inttoptr i64 %t5155 to ptr
  %t5157 = call fastcc i64%t5156(i64 %t5152, i64 1, i64 %t5142, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5158 = icmp ne i64 %t5157, 1
  br i1 %t5158, label %then1773, label %else1774
then1773:
  %t5159 = call i64 @rt_cons(i64 %t5157, i64 %t5110)
  ret i64 %t5159
else1774:
  %t5160 = load i64, ptr @.sym.slot.303
  %t5161 = icmp eq i64 %t5160, 0
  br i1 %t5161, label %intern1775, label %interned1776
intern1775:
  %t5162 = call i64 @rt_intern(ptr @.str.sym.302)
  store i64 %t5162, ptr @.sym.slot.303
  br label %interned1776
interned1776:
  %t5163 = phi i64 [ %t5160, %else1774 ], [ %t5162, %intern1775 ]
  %t5164 = or i64 %a2, 8
  %t5165 = and i64 %t5164, 7
  %t5166 = icmp eq i64 %t5165, 0
  br i1 %t5166, label %fixfast1777, label %fixslow1778
fixfast1777:
  %t5167 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t5168 = extractvalue {i64, i1} %t5167, 0
  %t5169 = extractvalue {i64, i1} %t5167, 1
  br i1 %t5169, label %fixslow1778, label %fixmerge1779
fixslow1778:
  %t5170 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1779
fixmerge1779:
  %t5171 = phi i64 [ %t5168, %fixfast1777 ], [ %t5170, %fixslow1778 ]
  %t5172 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5172)
  %t5173 = and i64 %t5172, -8
  %t5174 = inttoptr i64 %t5173 to ptr
  %t5175 = load i64, ptr %t5174
  %t5176 = inttoptr i64 %t5175 to ptr
  %t5177 = musttail call fastcc i64 %t5176(i64 %t5172, i64 2, i64 %t5163, i64 %t5171, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5177
}

define fastcc i64 @"emit.internal:code_1365"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5181 = icmp eq i64 %argc, 4
  br i1 %t5181, label %argok1781, label %arityerr1780
arityerr1780:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.305)
  unreachable
argok1781:
  %t5182 = or i64 %a2, %a1
  %t5183 = and i64 %t5182, 7
  %t5184 = icmp eq i64 %t5183, 0
  br i1 %t5184, label %fixfast1782, label %fixslow1783
fixfast1782:
  %t5185 = icmp slt i64 %a2, %a1
  %t5186 = select i1 %t5185, i64 257, i64 1
  br label %fixmerge1784
fixslow1783:
  %t5187 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1784
fixmerge1784:
  %t5188 = phi i64 [ %t5186, %fixfast1782 ], [ %t5187, %fixslow1783 ]
  %t5189 = icmp ne i64 %t5188, 1
  br i1 %t5189, label %then1785, label %else1786
then1785:
  %t5190 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t5191 = call i64 @rt_char_to_integer(i64 %t5190)
  %t5192 = or i64 %t5191, 992
  %t5193 = and i64 %t5192, 7
  %t5194 = icmp eq i64 %t5193, 0
  br i1 %t5194, label %fixfast1787, label %fixslow1788
fixfast1787:
  %t5195 = icmp eq i64 %t5191, 992
  %t5196 = select i1 %t5195, i64 257, i64 1
  br label %fixmerge1789
fixslow1788:
  %t5197 = call i64 @rt_num_eq(i64 %t5191, i64 992)
  br label %fixmerge1789
fixmerge1789:
  %t5198 = phi i64 [ %t5196, %fixfast1787 ], [ %t5197, %fixslow1788 ]
  %t5199 = icmp ne i64 %t5198, 1
  br i1 %t5199, label %then1790, label %else1791
then1790:
  %t5200 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t5200)
  %t5201 = and i64 %t5200, -8
  %t5202 = inttoptr i64 %t5201 to ptr
  %t5203 = load i64, ptr %t5202
  %t5204 = inttoptr i64 %t5203 to ptr
  %t5205 = call fastcc i64%t5204(i64 %t5200, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5206 = call i64 @rt_list_to_string(i64 %t5205)
  %t5207 = call i64 @rt_string_to_symbol(i64 %t5206)
  %t5208 = or i64 %a2, 8
  %t5209 = and i64 %t5208, 7
  %t5210 = icmp eq i64 %t5209, 0
  br i1 %t5210, label %fixfast1792, label %fixslow1793
fixfast1792:
  %t5211 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5212 = extractvalue {i64, i1} %t5211, 0
  %t5213 = extractvalue {i64, i1} %t5211, 1
  br i1 %t5213, label %fixslow1793, label %fixmerge1794
fixslow1793:
  %t5214 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1794
fixmerge1794:
  %t5215 = phi i64 [ %t5212, %fixfast1792 ], [ %t5214, %fixslow1793 ]
  %t5216 = call i64 @rt_cons(i64 %t5207, i64 %t5215)
  ret i64 %t5216
else1791:
  %t5217 = or i64 %t5191, 736
  %t5218 = and i64 %t5217, 7
  %t5219 = icmp eq i64 %t5218, 0
  br i1 %t5219, label %fixfast1795, label %fixslow1796
fixfast1795:
  %t5220 = icmp eq i64 %t5191, 736
  %t5221 = select i1 %t5220, i64 257, i64 1
  br label %fixmerge1797
fixslow1796:
  %t5222 = call i64 @rt_num_eq(i64 %t5191, i64 736)
  br label %fixmerge1797
fixmerge1797:
  %t5223 = phi i64 [ %t5221, %fixfast1795 ], [ %t5222, %fixslow1796 ]
  %t5224 = icmp ne i64 %t5223, 1
  br i1 %t5224, label %then1798, label %else1799
then1798:
  %t5225 = or i64 %a2, 8
  %t5226 = and i64 %t5225, 7
  %t5227 = icmp eq i64 %t5226, 0
  br i1 %t5227, label %fixfast1800, label %fixslow1801
fixfast1800:
  %t5228 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5229 = extractvalue {i64, i1} %t5228, 0
  %t5230 = extractvalue {i64, i1} %t5228, 1
  br i1 %t5230, label %fixslow1801, label %fixmerge1802
fixslow1801:
  %t5231 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1802
fixmerge1802:
  %t5232 = phi i64 [ %t5229, %fixfast1800 ], [ %t5231, %fixslow1801 ]
  %t5233 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t5233)
  %t5234 = and i64 %t5233, -8
  %t5235 = inttoptr i64 %t5234 to ptr
  %t5236 = load i64, ptr %t5235
  %t5237 = inttoptr i64 %t5236 to ptr
  %t5238 = call fastcc i64%t5237(i64 %t5233, i64 3, i64 %a0, i64 %a1, i64 %t5232, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5239 = call i64 @rt_not(i64 %t5238)
  %t5240 = icmp ne i64 %t5239, 1
  br i1 %t5240, label %then1803, label %else1804
then1803:
  %t5241 = or i64 %a2, 8
  %t5242 = and i64 %t5241, 7
  %t5243 = icmp eq i64 %t5242, 0
  br i1 %t5243, label %fixfast1805, label %fixslow1806
fixfast1805:
  %t5244 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5245 = extractvalue {i64, i1} %t5244, 0
  %t5246 = extractvalue {i64, i1} %t5244, 1
  br i1 %t5246, label %fixslow1806, label %fixmerge1807
fixslow1806:
  %t5247 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1807
fixmerge1807:
  %t5248 = phi i64 [ %t5245, %fixfast1805 ], [ %t5247, %fixslow1806 ]
  %t5249 = call i64 @rt_cons(i64 %t5190, i64 %a3)
  %t5250 = musttail call fastcc i64 @"emit.internal:code_1365"(i64 %self, i64 4, i64 %a0, i64 %a1, i64 %t5248, i64 %t5249, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5250
else1804:
  %t5251 = or i64 %a2, 8
  %t5252 = and i64 %t5251, 7
  %t5253 = icmp eq i64 %t5252, 0
  br i1 %t5253, label %fixfast1808, label %fixslow1809
fixfast1808:
  %t5254 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5255 = extractvalue {i64, i1} %t5254, 0
  %t5256 = extractvalue {i64, i1} %t5254, 1
  br i1 %t5256, label %fixslow1809, label %fixmerge1810
fixslow1809:
  %t5257 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1810
fixmerge1810:
  %t5258 = phi i64 [ %t5255, %fixfast1808 ], [ %t5257, %fixslow1809 ]
  %t5259 = call i64 @rt_string_ref(i64 %t5238, i64 %t5258)
  %t5260 = call i64 @rt_string_length(i64 %t5238)
  %t5261 = call i64 @rt_char_to_integer(i64 %t5259)
  %t5262 = or i64 %t5261, 960
  %t5263 = and i64 %t5262, 7
  %t5264 = icmp eq i64 %t5263, 0
  br i1 %t5264, label %fixfast1811, label %fixslow1812
fixfast1811:
  %t5265 = icmp eq i64 %t5261, 960
  %t5266 = select i1 %t5265, i64 257, i64 1
  br label %fixmerge1813
fixslow1812:
  %t5267 = call i64 @rt_num_eq(i64 %t5261, i64 960)
  br label %fixmerge1813
fixmerge1813:
  %t5268 = phi i64 [ %t5266, %fixfast1811 ], [ %t5267, %fixslow1812 ]
  %t5269 = icmp ne i64 %t5268, 1
  br i1 %t5269, label %then1814, label %else1815
then1814:
  %t5270 = or i64 %a2, 16
  %t5271 = and i64 %t5270, 7
  %t5272 = icmp eq i64 %t5271, 0
  br i1 %t5272, label %fixfast1816, label %fixslow1817
fixfast1816:
  %t5273 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t5274 = extractvalue {i64, i1} %t5273, 0
  %t5275 = extractvalue {i64, i1} %t5273, 1
  br i1 %t5275, label %fixslow1817, label %fixmerge1818
fixslow1817:
  %t5276 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge1818
fixmerge1818:
  %t5277 = phi i64 [ %t5274, %fixfast1816 ], [ %t5276, %fixslow1817 ]
  %t5278 = load i64, ptr @"emit.internal:rd-hex"
  call void @rt_check_callable(i64 %t5278)
  %t5279 = and i64 %t5278, -8
  %t5280 = inttoptr i64 %t5279 to ptr
  %t5281 = load i64, ptr %t5280
  %t5282 = inttoptr i64 %t5281 to ptr
  %t5283 = call fastcc i64%t5282(i64 %t5278, i64 4, i64 %t5238, i64 %t5260, i64 %t5277, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5284 = call i64 @rt_cdr(i64 %t5283)
  %t5285 = call i64 @rt_car(i64 %t5283)
  %t5286 = call i64 @rt_integer_to_char(i64 %t5285)
  %t5287 = call i64 @rt_cons(i64 %t5286, i64 %a3)
  %t5288 = musttail call fastcc i64 @"emit.internal:code_1365"(i64 %self, i64 4, i64 %t5238, i64 %t5260, i64 %t5284, i64 %t5287, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5288
else1815:
  %t5289 = or i64 %a2, 16
  %t5290 = and i64 %t5289, 7
  %t5291 = icmp eq i64 %t5290, 0
  br i1 %t5291, label %fixfast1819, label %fixslow1820
fixfast1819:
  %t5292 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t5293 = extractvalue {i64, i1} %t5292, 0
  %t5294 = extractvalue {i64, i1} %t5292, 1
  br i1 %t5294, label %fixslow1820, label %fixmerge1821
fixslow1820:
  %t5295 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge1821
fixmerge1821:
  %t5296 = phi i64 [ %t5293, %fixfast1819 ], [ %t5295, %fixslow1820 ]
  %t5297 = load i64, ptr @"emit.internal:rd-str-esc"
  call void @rt_check_callable(i64 %t5297)
  %t5298 = and i64 %t5297, -8
  %t5299 = inttoptr i64 %t5298 to ptr
  %t5300 = load i64, ptr %t5299
  %t5301 = inttoptr i64 %t5300 to ptr
  %t5302 = call fastcc i64%t5301(i64 %t5297, i64 1, i64 %t5259, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5303 = call i64 @rt_cons(i64 %t5302, i64 %a3)
  %t5304 = musttail call fastcc i64 @"emit.internal:code_1365"(i64 %self, i64 4, i64 %t5238, i64 %t5260, i64 %t5296, i64 %t5303, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5304
else1799:
  %t5305 = or i64 %a2, 8
  %t5306 = and i64 %t5305, 7
  %t5307 = icmp eq i64 %t5306, 0
  br i1 %t5307, label %fixfast1822, label %fixslow1823
fixfast1822:
  %t5308 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5309 = extractvalue {i64, i1} %t5308, 0
  %t5310 = extractvalue {i64, i1} %t5308, 1
  br i1 %t5310, label %fixslow1823, label %fixmerge1824
fixslow1823:
  %t5311 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1824
fixmerge1824:
  %t5312 = phi i64 [ %t5309, %fixfast1822 ], [ %t5311, %fixslow1823 ]
  %t5313 = call i64 @rt_cons(i64 %t5190, i64 %a3)
  %t5314 = musttail call fastcc i64 @"emit.internal:code_1365"(i64 %self, i64 4, i64 %a0, i64 %a1, i64 %t5312, i64 %t5313, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5314
else1786:
  %t5315 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t5315)
  %t5316 = and i64 %t5315, -8
  %t5317 = inttoptr i64 %t5316 to ptr
  %t5318 = load i64, ptr %t5317
  %t5319 = inttoptr i64 %t5318 to ptr
  %t5320 = call fastcc i64%t5319(i64 %t5315, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5321 = icmp ne i64 %t5320, 1
  br i1 %t5321, label %then1825, label %else1826
then1825:
  %t5322 = call i64 @rt_string_length(i64 %t5320)
  %t5323 = musttail call fastcc i64 @"emit.internal:code_1365"(i64 %self, i64 4, i64 %t5320, i64 %t5322, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5323
else1826:
  %t5324 = load i64, ptr @.sym.slot.307
  %t5325 = icmp eq i64 %t5324, 0
  br i1 %t5325, label %intern1827, label %interned1828
intern1827:
  %t5326 = call i64 @rt_intern(ptr @.str.sym.306)
  store i64 %t5326, ptr @.sym.slot.307
  br label %interned1828
interned1828:
  %t5327 = phi i64 [ %t5324, %else1826 ], [ %t5326, %intern1827 ]
  %t5328 = and i64 %self, -8
  %t5329 = inttoptr i64 %t5328 to ptr
  %t5330 = getelementptr i64, ptr %t5329, i64 2
  %t5331 = load i64, ptr %t5330
  %t5332 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5332)
  %t5333 = and i64 %t5332, -8
  %t5334 = inttoptr i64 %t5333 to ptr
  %t5335 = load i64, ptr %t5334
  %t5336 = inttoptr i64 %t5335 to ptr
  %t5337 = musttail call fastcc i64 %t5336(i64 %t5332, i64 2, i64 %t5327, i64 %t5331, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5337
}

define fastcc i64 @"emit.internal:code:rd-bar"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5338 = icmp eq i64 %argc, 4
  br i1 %t5338, label %argok1830, label %arityerr1829
arityerr1829:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.309)
  unreachable
argok1830:
  %t5339 = call ptr @rt_alloc_words(i64 3)
  %t5340 = ptrtoint ptr %t5339 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1365" to i64), ptr %t5339
  %t5341 = or i64 %t5340, 4
  %t5342 = getelementptr i64, ptr %t5339, i64 1
  store i64 %t5341, ptr %t5342
  %t5343 = getelementptr i64, ptr %t5339, i64 2
  store i64 %a3, ptr %t5343
  %t5344 = musttail call fastcc i64 @"emit.internal:code_1365"(i64 %t5341, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5344
}

define fastcc i64 @"emit.internal:code:rd-quote"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5348 = icmp eq i64 %argc, 4
  br i1 %t5348, label %argok1832, label %arityerr1831
arityerr1831:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.311)
  unreachable
argok1832:
  %t5349 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5349)
  %t5350 = and i64 %t5349, -8
  %t5351 = inttoptr i64 %t5350 to ptr
  %t5352 = load i64, ptr %t5351
  %t5353 = inttoptr i64 %t5352 to ptr
  %t5354 = call fastcc i64%t5353(i64 %t5349, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5355 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5355)
  %t5356 = and i64 %t5355, -8
  %t5357 = inttoptr i64 %t5356 to ptr
  %t5358 = load i64, ptr %t5357
  %t5359 = inttoptr i64 %t5358 to ptr
  %t5360 = call fastcc i64%t5359(i64 %t5355, i64 4, i64 %a0, i64 %a1, i64 %t5354, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5361 = call i64 @rt_cdr(i64 %t5360)
  %t5362 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5362)
  %t5363 = and i64 %t5362, -8
  %t5364 = inttoptr i64 %t5363 to ptr
  %t5365 = load i64, ptr %t5364
  %t5366 = inttoptr i64 %t5365 to ptr
  %t5367 = call fastcc i64%t5366(i64 %t5362, i64 1, i64 %t5361, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5368 = icmp ne i64 %t5367, 1
  br i1 %t5368, label %then1833, label %else1834
then1833:
  ret i64 %t5360
else1834:
  %t5369 = load i64, ptr @.sym.slot.313
  %t5370 = icmp eq i64 %t5369, 0
  br i1 %t5370, label %intern1835, label %interned1836
intern1835:
  %t5371 = call i64 @rt_intern(ptr @.str.sym.312)
  store i64 %t5371, ptr @.sym.slot.313
  br label %interned1836
interned1836:
  %t5372 = phi i64 [ %t5369, %else1834 ], [ %t5371, %intern1835 ]
  %t5373 = call i64 @rt_car(i64 %t5360)
  %t5374 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5374)
  %t5375 = and i64 %t5374, -8
  %t5376 = inttoptr i64 %t5375 to ptr
  %t5377 = load i64, ptr %t5376
  %t5378 = inttoptr i64 %t5377 to ptr
  %t5379 = call fastcc i64%t5378(i64 %t5374, i64 2, i64 %t5372, i64 %t5373, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5380 = call i64 @rt_cdr(i64 %t5360)
  %t5381 = call i64 @rt_cons(i64 %t5379, i64 %t5380)
  ret i64 %t5381
}

define fastcc i64 @"emit.internal:code:rd-quasi"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5385 = icmp eq i64 %argc, 4
  br i1 %t5385, label %argok1838, label %arityerr1837
arityerr1837:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.315)
  unreachable
argok1838:
  %t5386 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5386)
  %t5387 = and i64 %t5386, -8
  %t5388 = inttoptr i64 %t5387 to ptr
  %t5389 = load i64, ptr %t5388
  %t5390 = inttoptr i64 %t5389 to ptr
  %t5391 = call fastcc i64%t5390(i64 %t5386, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5392 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5392)
  %t5393 = and i64 %t5392, -8
  %t5394 = inttoptr i64 %t5393 to ptr
  %t5395 = load i64, ptr %t5394
  %t5396 = inttoptr i64 %t5395 to ptr
  %t5397 = call fastcc i64%t5396(i64 %t5392, i64 4, i64 %a0, i64 %a1, i64 %t5391, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5398 = call i64 @rt_cdr(i64 %t5397)
  %t5399 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5399)
  %t5400 = and i64 %t5399, -8
  %t5401 = inttoptr i64 %t5400 to ptr
  %t5402 = load i64, ptr %t5401
  %t5403 = inttoptr i64 %t5402 to ptr
  %t5404 = call fastcc i64%t5403(i64 %t5399, i64 1, i64 %t5398, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5405 = icmp ne i64 %t5404, 1
  br i1 %t5405, label %then1839, label %else1840
then1839:
  ret i64 %t5397
else1840:
  %t5406 = load i64, ptr @.sym.slot.317
  %t5407 = icmp eq i64 %t5406, 0
  br i1 %t5407, label %intern1841, label %interned1842
intern1841:
  %t5408 = call i64 @rt_intern(ptr @.str.sym.316)
  store i64 %t5408, ptr @.sym.slot.317
  br label %interned1842
interned1842:
  %t5409 = phi i64 [ %t5406, %else1840 ], [ %t5408, %intern1841 ]
  %t5410 = call i64 @rt_car(i64 %t5397)
  %t5411 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5411)
  %t5412 = and i64 %t5411, -8
  %t5413 = inttoptr i64 %t5412 to ptr
  %t5414 = load i64, ptr %t5413
  %t5415 = inttoptr i64 %t5414 to ptr
  %t5416 = call fastcc i64%t5415(i64 %t5411, i64 2, i64 %t5409, i64 %t5410, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5417 = call i64 @rt_cdr(i64 %t5397)
  %t5418 = call i64 @rt_cons(i64 %t5416, i64 %t5417)
  ret i64 %t5418
}

define fastcc i64 @"emit.internal:code:rd-unquote"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5422 = icmp eq i64 %argc, 4
  br i1 %t5422, label %argok1844, label %arityerr1843
arityerr1843:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.319)
  unreachable
argok1844:
  %t5423 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t5423)
  %t5424 = and i64 %t5423, -8
  %t5425 = inttoptr i64 %t5424 to ptr
  %t5426 = load i64, ptr %t5425
  %t5427 = inttoptr i64 %t5426 to ptr
  %t5428 = call fastcc i64%t5427(i64 %t5423, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5429 = icmp ne i64 %t5428, 1
  br i1 %t5429, label %then1845, label %else1846
then1845:
  %t5430 = call i64 @rt_string_ref(i64 %t5428, i64 %a2)
  %t5431 = call i64 @rt_char_to_integer(i64 %t5430)
  %t5432 = or i64 %t5431, 512
  %t5433 = and i64 %t5432, 7
  %t5434 = icmp eq i64 %t5433, 0
  br i1 %t5434, label %fixfast1848, label %fixslow1849
fixfast1848:
  %t5435 = icmp eq i64 %t5431, 512
  %t5436 = select i1 %t5435, i64 257, i64 1
  br label %fixmerge1850
fixslow1849:
  %t5437 = call i64 @rt_num_eq(i64 %t5431, i64 512)
  br label %fixmerge1850
fixmerge1850:
  %t5438 = phi i64 [ %t5436, %fixfast1848 ], [ %t5437, %fixslow1849 ]
  br label %merge1847
else1846:
  br label %merge1847
merge1847:
  %t5439 = phi i64 [ %t5438, %fixmerge1850 ], [ 1, %else1846 ]
  %t5440 = icmp ne i64 %t5439, 1
  br i1 %t5440, label %then1851, label %else1852
then1851:
  %t5441 = or i64 %a2, 8
  %t5442 = and i64 %t5441, 7
  %t5443 = icmp eq i64 %t5442, 0
  br i1 %t5443, label %fixfast1853, label %fixslow1854
fixfast1853:
  %t5444 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5445 = extractvalue {i64, i1} %t5444, 0
  %t5446 = extractvalue {i64, i1} %t5444, 1
  br i1 %t5446, label %fixslow1854, label %fixmerge1855
fixslow1854:
  %t5447 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1855
fixmerge1855:
  %t5448 = phi i64 [ %t5445, %fixfast1853 ], [ %t5447, %fixslow1854 ]
  %t5449 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5449)
  %t5450 = and i64 %t5449, -8
  %t5451 = inttoptr i64 %t5450 to ptr
  %t5452 = load i64, ptr %t5451
  %t5453 = inttoptr i64 %t5452 to ptr
  %t5454 = call fastcc i64%t5453(i64 %t5449, i64 4, i64 %a0, i64 %a1, i64 %t5448, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5455 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5455)
  %t5456 = and i64 %t5455, -8
  %t5457 = inttoptr i64 %t5456 to ptr
  %t5458 = load i64, ptr %t5457
  %t5459 = inttoptr i64 %t5458 to ptr
  %t5460 = call fastcc i64%t5459(i64 %t5455, i64 4, i64 %a0, i64 %a1, i64 %t5454, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5461 = call i64 @rt_cdr(i64 %t5460)
  %t5462 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5462)
  %t5463 = and i64 %t5462, -8
  %t5464 = inttoptr i64 %t5463 to ptr
  %t5465 = load i64, ptr %t5464
  %t5466 = inttoptr i64 %t5465 to ptr
  %t5467 = call fastcc i64%t5466(i64 %t5462, i64 1, i64 %t5461, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5468 = icmp ne i64 %t5467, 1
  br i1 %t5468, label %then1856, label %else1857
then1856:
  ret i64 %t5460
else1857:
  %t5469 = load i64, ptr @.sym.slot.321
  %t5470 = icmp eq i64 %t5469, 0
  br i1 %t5470, label %intern1858, label %interned1859
intern1858:
  %t5471 = call i64 @rt_intern(ptr @.str.sym.320)
  store i64 %t5471, ptr @.sym.slot.321
  br label %interned1859
interned1859:
  %t5472 = phi i64 [ %t5469, %else1857 ], [ %t5471, %intern1858 ]
  %t5473 = call i64 @rt_car(i64 %t5460)
  %t5474 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5474)
  %t5475 = and i64 %t5474, -8
  %t5476 = inttoptr i64 %t5475 to ptr
  %t5477 = load i64, ptr %t5476
  %t5478 = inttoptr i64 %t5477 to ptr
  %t5479 = call fastcc i64%t5478(i64 %t5474, i64 2, i64 %t5472, i64 %t5473, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5480 = call i64 @rt_cdr(i64 %t5460)
  %t5481 = call i64 @rt_cons(i64 %t5479, i64 %t5480)
  ret i64 %t5481
else1852:
  %t5482 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5482)
  %t5483 = and i64 %t5482, -8
  %t5484 = inttoptr i64 %t5483 to ptr
  %t5485 = load i64, ptr %t5484
  %t5486 = inttoptr i64 %t5485 to ptr
  %t5487 = call fastcc i64%t5486(i64 %t5482, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5488 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5488)
  %t5489 = and i64 %t5488, -8
  %t5490 = inttoptr i64 %t5489 to ptr
  %t5491 = load i64, ptr %t5490
  %t5492 = inttoptr i64 %t5491 to ptr
  %t5493 = call fastcc i64%t5492(i64 %t5488, i64 4, i64 %a0, i64 %a1, i64 %t5487, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5494 = call i64 @rt_cdr(i64 %t5493)
  %t5495 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5495)
  %t5496 = and i64 %t5495, -8
  %t5497 = inttoptr i64 %t5496 to ptr
  %t5498 = load i64, ptr %t5497
  %t5499 = inttoptr i64 %t5498 to ptr
  %t5500 = call fastcc i64%t5499(i64 %t5495, i64 1, i64 %t5494, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5501 = icmp ne i64 %t5500, 1
  br i1 %t5501, label %then1860, label %else1861
then1860:
  ret i64 %t5493
else1861:
  %t5502 = load i64, ptr @.sym.slot.323
  %t5503 = icmp eq i64 %t5502, 0
  br i1 %t5503, label %intern1862, label %interned1863
intern1862:
  %t5504 = call i64 @rt_intern(ptr @.str.sym.322)
  store i64 %t5504, ptr @.sym.slot.323
  br label %interned1863
interned1863:
  %t5505 = phi i64 [ %t5502, %else1861 ], [ %t5504, %intern1862 ]
  %t5506 = call i64 @rt_car(i64 %t5493)
  %t5507 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5507)
  %t5508 = and i64 %t5507, -8
  %t5509 = inttoptr i64 %t5508 to ptr
  %t5510 = load i64, ptr %t5509
  %t5511 = inttoptr i64 %t5510 to ptr
  %t5512 = call fastcc i64%t5511(i64 %t5507, i64 2, i64 %t5505, i64 %t5506, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5513 = call i64 @rt_cdr(i64 %t5493)
  %t5514 = call i64 @rt_cons(i64 %t5512, i64 %t5513)
  ret i64 %t5514
}

define fastcc i64 @"emit.internal:code:rd-dot?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5518 = icmp eq i64 %argc, 3
  br i1 %t5518, label %argok1865, label %arityerr1864
arityerr1864:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.325)
  unreachable
argok1865:
  %t5519 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t5520 = call i64 @rt_char_to_integer(i64 %t5519)
  %t5521 = or i64 %t5520, 368
  %t5522 = and i64 %t5521, 7
  %t5523 = icmp eq i64 %t5522, 0
  br i1 %t5523, label %fixfast1866, label %fixslow1867
fixfast1866:
  %t5524 = icmp eq i64 %t5520, 368
  %t5525 = select i1 %t5524, i64 257, i64 1
  br label %fixmerge1868
fixslow1867:
  %t5526 = call i64 @rt_num_eq(i64 %t5520, i64 368)
  br label %fixmerge1868
fixmerge1868:
  %t5527 = phi i64 [ %t5525, %fixfast1866 ], [ %t5526, %fixslow1867 ]
  %t5528 = icmp ne i64 %t5527, 1
  br i1 %t5528, label %then1869, label %else1870
then1869:
  %t5529 = or i64 %a2, 8
  %t5530 = and i64 %t5529, 7
  %t5531 = icmp eq i64 %t5530, 0
  br i1 %t5531, label %fixfast1871, label %fixslow1872
fixfast1871:
  %t5532 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5533 = extractvalue {i64, i1} %t5532, 0
  %t5534 = extractvalue {i64, i1} %t5532, 1
  br i1 %t5534, label %fixslow1872, label %fixmerge1873
fixslow1872:
  %t5535 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1873
fixmerge1873:
  %t5536 = phi i64 [ %t5533, %fixfast1871 ], [ %t5535, %fixslow1872 ]
  %t5537 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t5537)
  %t5538 = and i64 %t5537, -8
  %t5539 = inttoptr i64 %t5538 to ptr
  %t5540 = load i64, ptr %t5539
  %t5541 = inttoptr i64 %t5540 to ptr
  %t5542 = call fastcc i64%t5541(i64 %t5537, i64 3, i64 %a0, i64 %a1, i64 %t5536, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5543 = or i64 %a2, 8
  %t5544 = and i64 %t5543, 7
  %t5545 = icmp eq i64 %t5544, 0
  br i1 %t5545, label %fixfast1874, label %fixslow1875
fixfast1874:
  %t5546 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5547 = extractvalue {i64, i1} %t5546, 0
  %t5548 = extractvalue {i64, i1} %t5546, 1
  br i1 %t5548, label %fixslow1875, label %fixmerge1876
fixslow1875:
  %t5549 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1876
fixmerge1876:
  %t5550 = phi i64 [ %t5547, %fixfast1874 ], [ %t5549, %fixslow1875 ]
  %t5551 = or i64 %t5542, %t5550
  %t5552 = and i64 %t5551, 7
  %t5553 = icmp eq i64 %t5552, 0
  br i1 %t5553, label %fixfast1877, label %fixslow1878
fixfast1877:
  %t5554 = icmp eq i64 %t5542, %t5550
  %t5555 = select i1 %t5554, i64 257, i64 1
  br label %fixmerge1879
fixslow1878:
  %t5556 = call i64 @rt_num_eq(i64 %t5542, i64 %t5550)
  br label %fixmerge1879
fixmerge1879:
  %t5557 = phi i64 [ %t5555, %fixfast1877 ], [ %t5556, %fixslow1878 ]
  ret i64 %t5557
else1870:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-append-reverse"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5561 = icmp eq i64 %argc, 2
  br i1 %t5561, label %argok1881, label %arityerr1880
arityerr1880:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.327)
  unreachable
argok1881:
  %t5562 = call i64 @rt_null_p(i64 %a0)
  %t5563 = icmp ne i64 %t5562, 1
  br i1 %t5563, label %then1882, label %else1883
then1882:
  ret i64 %a1
else1883:
  %t5564 = call i64 @rt_cdr(i64 %a0)
  %t5565 = call i64 @rt_car(i64 %a0)
  %t5566 = call i64 @rt_cons(i64 %t5565, i64 %a1)
  %t5567 = load i64, ptr @"emit.internal:rd-append-reverse"
  call void @rt_check_callable(i64 %t5567)
  %t5568 = and i64 %t5567, -8
  %t5569 = inttoptr i64 %t5568 to ptr
  %t5570 = load i64, ptr %t5569
  %t5571 = inttoptr i64 %t5570 to ptr
  %t5572 = musttail call fastcc i64 %t5571(i64 %t5567, i64 2, i64 %t5564, i64 %t5566, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5572
}

define fastcc i64 @"emit.internal:code:rd-datum-comment?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5576 = icmp eq i64 %argc, 3
  br i1 %t5576, label %argok1885, label %arityerr1884
arityerr1884:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.329)
  unreachable
argok1885:
  %t5577 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t5578 = call i64 @rt_char_to_integer(i64 %t5577)
  %t5579 = or i64 %t5578, 280
  %t5580 = and i64 %t5579, 7
  %t5581 = icmp eq i64 %t5580, 0
  br i1 %t5581, label %fixfast1886, label %fixslow1887
fixfast1886:
  %t5582 = icmp eq i64 %t5578, 280
  %t5583 = select i1 %t5582, i64 257, i64 1
  br label %fixmerge1888
fixslow1887:
  %t5584 = call i64 @rt_num_eq(i64 %t5578, i64 280)
  br label %fixmerge1888
fixmerge1888:
  %t5585 = phi i64 [ %t5583, %fixfast1886 ], [ %t5584, %fixslow1887 ]
  %t5586 = icmp ne i64 %t5585, 1
  br i1 %t5586, label %then1889, label %else1890
then1889:
  %t5587 = or i64 %a2, 8
  %t5588 = and i64 %t5587, 7
  %t5589 = icmp eq i64 %t5588, 0
  br i1 %t5589, label %fixfast1891, label %fixslow1892
fixfast1891:
  %t5590 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5591 = extractvalue {i64, i1} %t5590, 0
  %t5592 = extractvalue {i64, i1} %t5590, 1
  br i1 %t5592, label %fixslow1892, label %fixmerge1893
fixslow1892:
  %t5593 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1893
fixmerge1893:
  %t5594 = phi i64 [ %t5591, %fixfast1891 ], [ %t5593, %fixslow1892 ]
  %t5595 = load i64, ptr @"emit.internal:rd-view-past"
  call void @rt_check_callable(i64 %t5595)
  %t5596 = and i64 %t5595, -8
  %t5597 = inttoptr i64 %t5596 to ptr
  %t5598 = load i64, ptr %t5597
  %t5599 = inttoptr i64 %t5598 to ptr
  %t5600 = call fastcc i64%t5599(i64 %t5595, i64 3, i64 %a0, i64 %a1, i64 %t5594, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5601 = icmp ne i64 %t5600, 1
  br i1 %t5601, label %then1894, label %else1895
then1894:
  %t5602 = or i64 %a2, 8
  %t5603 = and i64 %t5602, 7
  %t5604 = icmp eq i64 %t5603, 0
  br i1 %t5604, label %fixfast1896, label %fixslow1897
fixfast1896:
  %t5605 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5606 = extractvalue {i64, i1} %t5605, 0
  %t5607 = extractvalue {i64, i1} %t5605, 1
  br i1 %t5607, label %fixslow1897, label %fixmerge1898
fixslow1897:
  %t5608 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1898
fixmerge1898:
  %t5609 = phi i64 [ %t5606, %fixfast1896 ], [ %t5608, %fixslow1897 ]
  %t5610 = call i64 @rt_string_ref(i64 %t5600, i64 %t5609)
  %t5611 = call i64 @rt_char_to_integer(i64 %t5610)
  %t5612 = or i64 %t5611, 472
  %t5613 = and i64 %t5612, 7
  %t5614 = icmp eq i64 %t5613, 0
  br i1 %t5614, label %fixfast1899, label %fixslow1900
fixfast1899:
  %t5615 = icmp eq i64 %t5611, 472
  %t5616 = select i1 %t5615, i64 257, i64 1
  br label %fixmerge1901
fixslow1900:
  %t5617 = call i64 @rt_num_eq(i64 %t5611, i64 472)
  br label %fixmerge1901
fixmerge1901:
  %t5618 = phi i64 [ %t5616, %fixfast1899 ], [ %t5617, %fixslow1900 ]
  ret i64 %t5618
else1895:
  ret i64 1
else1890:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5622 = icmp eq i64 %argc, 6
  br i1 %t5622, label %argok1903, label %arityerr1902
arityerr1902:
  call void @rt_arity_error(i64 6, i64 %argc, ptr @.proc.331)
  unreachable
argok1903:
  %t5623 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5623)
  %t5624 = and i64 %t5623, -8
  %t5625 = inttoptr i64 %t5624 to ptr
  %t5626 = load i64, ptr %t5625
  %t5627 = inttoptr i64 %t5626 to ptr
  %t5628 = call fastcc i64%t5627(i64 %t5623, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a4, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5629 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5629)
  %t5630 = and i64 %t5629, -8
  %t5631 = inttoptr i64 %t5630 to ptr
  %t5632 = load i64, ptr %t5631
  %t5633 = inttoptr i64 %t5632 to ptr
  %t5634 = call fastcc i64%t5633(i64 %t5629, i64 1, i64 %t5628, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5635 = icmp ne i64 %t5634, 1
  br i1 %t5635, label %then1904, label %else1905
then1904:
  %t5636 = load i64, ptr @.sym.slot.333
  %t5637 = icmp eq i64 %t5636, 0
  br i1 %t5637, label %intern1906, label %interned1907
intern1906:
  %t5638 = call i64 @rt_intern(ptr @.str.sym.332)
  store i64 %t5638, ptr @.sym.slot.333
  br label %interned1907
interned1907:
  %t5639 = phi i64 [ %t5636, %then1904 ], [ %t5638, %intern1906 ]
  %t5640 = call i64 @rt_cons(i64 %t5639, i64 %t5628)
  ret i64 %t5640
else1905:
  %t5641 = or i64 %t5628, %a1
  %t5642 = and i64 %t5641, 7
  %t5643 = icmp eq i64 %t5642, 0
  br i1 %t5643, label %fixfast1908, label %fixslow1909
fixfast1908:
  %t5644 = icmp slt i64 %t5628, %a1
  %t5645 = select i1 %t5644, i64 257, i64 1
  br label %fixmerge1910
fixslow1909:
  %t5646 = call i64 @rt_lt(i64 %t5628, i64 %a1)
  br label %fixmerge1910
fixmerge1910:
  %t5647 = phi i64 [ %t5645, %fixfast1908 ], [ %t5646, %fixslow1909 ]
  %t5648 = icmp ne i64 %t5647, 1
  br i1 %t5648, label %then1911, label %else1912
then1911:
  %t5649 = call i64 @rt_string_ref(i64 %a0, i64 %t5628)
  %t5650 = call i64 @rt_char_to_integer(i64 %t5649)
  %t5651 = or i64 %t5650, 328
  %t5652 = and i64 %t5651, 7
  %t5653 = icmp eq i64 %t5652, 0
  br i1 %t5653, label %fixfast1913, label %fixslow1914
fixfast1913:
  %t5654 = icmp eq i64 %t5650, 328
  %t5655 = select i1 %t5654, i64 257, i64 1
  br label %fixmerge1915
fixslow1914:
  %t5656 = call i64 @rt_num_eq(i64 %t5650, i64 328)
  br label %fixmerge1915
fixmerge1915:
  %t5657 = phi i64 [ %t5655, %fixfast1913 ], [ %t5656, %fixslow1914 ]
  %t5658 = icmp ne i64 %t5657, 1
  br i1 %t5658, label %then1916, label %else1917
then1916:
  br label %merge1918
else1917:
  %t5659 = or i64 %t5650, 744
  %t5660 = and i64 %t5659, 7
  %t5661 = icmp eq i64 %t5660, 0
  br i1 %t5661, label %fixfast1919, label %fixslow1920
fixfast1919:
  %t5662 = icmp eq i64 %t5650, 744
  %t5663 = select i1 %t5662, i64 257, i64 1
  br label %fixmerge1921
fixslow1920:
  %t5664 = call i64 @rt_num_eq(i64 %t5650, i64 744)
  br label %fixmerge1921
fixmerge1921:
  %t5665 = phi i64 [ %t5663, %fixfast1919 ], [ %t5664, %fixslow1920 ]
  br label %merge1918
merge1918:
  %t5666 = phi i64 [ %t5657, %then1916 ], [ %t5665, %fixmerge1921 ]
  %t5667 = icmp ne i64 %t5666, 1
  br i1 %t5667, label %then1922, label %else1923
then1922:
  %t5668 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t5668)
  %t5669 = and i64 %t5668, -8
  %t5670 = inttoptr i64 %t5669 to ptr
  %t5671 = load i64, ptr %t5670
  %t5672 = inttoptr i64 %t5671 to ptr
  %t5673 = call fastcc i64%t5672(i64 %t5668, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5674 = or i64 %t5628, 8
  %t5675 = and i64 %t5674, 7
  %t5676 = icmp eq i64 %t5675, 0
  br i1 %t5676, label %fixfast1924, label %fixslow1925
fixfast1924:
  %t5677 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5628, i64 8)
  %t5678 = extractvalue {i64, i1} %t5677, 0
  %t5679 = extractvalue {i64, i1} %t5677, 1
  br i1 %t5679, label %fixslow1925, label %fixmerge1926
fixslow1925:
  %t5680 = call i64 @rt_add(i64 %t5628, i64 8)
  br label %fixmerge1926
fixmerge1926:
  %t5681 = phi i64 [ %t5678, %fixfast1924 ], [ %t5680, %fixslow1925 ]
  %t5682 = call i64 @rt_cons(i64 %t5673, i64 %t5681)
  ret i64 %t5682
else1923:
  %t5683 = load i64, ptr @"emit.internal:rd-datum-comment?"
  call void @rt_check_callable(i64 %t5683)
  %t5684 = and i64 %t5683, -8
  %t5685 = inttoptr i64 %t5684 to ptr
  %t5686 = load i64, ptr %t5685
  %t5687 = inttoptr i64 %t5686 to ptr
  %t5688 = call fastcc i64%t5687(i64 %t5683, i64 3, i64 %a0, i64 %a1, i64 %t5628, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5689 = icmp ne i64 %t5688, 1
  br i1 %t5689, label %then1927, label %else1928
then1927:
  %t5690 = load i64, ptr @"emit.internal:rd-state-child"
  call void @rt_check_callable(i64 %t5690)
  %t5691 = and i64 %t5690, -8
  %t5692 = inttoptr i64 %t5691 to ptr
  %t5693 = load i64, ptr %t5692
  %t5694 = inttoptr i64 %t5693 to ptr
  %t5695 = call fastcc i64%t5694(i64 %t5690, i64 1, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5696 = or i64 %t5628, 16
  %t5697 = and i64 %t5696, 7
  %t5698 = icmp eq i64 %t5697, 0
  br i1 %t5698, label %fixfast1929, label %fixslow1930
fixfast1929:
  %t5699 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5628, i64 16)
  %t5700 = extractvalue {i64, i1} %t5699, 0
  %t5701 = extractvalue {i64, i1} %t5699, 1
  br i1 %t5701, label %fixslow1930, label %fixmerge1931
fixslow1930:
  %t5702 = call i64 @rt_add(i64 %t5628, i64 16)
  br label %fixmerge1931
fixmerge1931:
  %t5703 = phi i64 [ %t5700, %fixfast1929 ], [ %t5702, %fixslow1930 ]
  %t5704 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5704)
  %t5705 = and i64 %t5704, -8
  %t5706 = inttoptr i64 %t5705 to ptr
  %t5707 = load i64, ptr %t5706
  %t5708 = inttoptr i64 %t5707 to ptr
  %t5709 = call fastcc i64%t5708(i64 %t5704, i64 4, i64 %a0, i64 %a1, i64 %t5703, i64 %t5695, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5710 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5710)
  %t5711 = and i64 %t5710, -8
  %t5712 = inttoptr i64 %t5711 to ptr
  %t5713 = load i64, ptr %t5712
  %t5714 = inttoptr i64 %t5713 to ptr
  %t5715 = call fastcc i64%t5714(i64 %t5710, i64 4, i64 %a0, i64 %a1, i64 %t5709, i64 %t5695, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5716 = load i64, ptr @"emit.internal:rd-finish"
  call void @rt_check_callable(i64 %t5716)
  %t5717 = and i64 %t5716, -8
  %t5718 = inttoptr i64 %t5717 to ptr
  %t5719 = load i64, ptr %t5718
  %t5720 = inttoptr i64 %t5719 to ptr
  %t5721 = call fastcc i64%t5720(i64 %t5716, i64 2, i64 %t5695, i64 %t5715, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5722 = call i64 @rt_cdr(i64 %t5721)
  %t5723 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5723)
  %t5724 = and i64 %t5723, -8
  %t5725 = inttoptr i64 %t5724 to ptr
  %t5726 = load i64, ptr %t5725
  %t5727 = inttoptr i64 %t5726 to ptr
  %t5728 = call fastcc i64%t5727(i64 %t5723, i64 1, i64 %t5722, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5729 = icmp ne i64 %t5728, 1
  br i1 %t5729, label %then1932, label %else1933
then1932:
  ret i64 %t5721
else1933:
  %t5730 = call i64 @rt_cdr(i64 %t5721)
  %t5731 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t5731)
  %t5732 = and i64 %t5731, -8
  %t5733 = inttoptr i64 %t5732 to ptr
  %t5734 = load i64, ptr %t5733
  %t5735 = inttoptr i64 %t5734 to ptr
  %t5736 = musttail call fastcc i64 %t5735(i64 %t5731, i64 6, i64 %a0, i64 %a1, i64 %t5730, i64 %a3, i64 %a4, i64 %a5, i64 0, i64 0, ptr null)
  ret i64 %t5736
else1928:
  %t5737 = load i64, ptr @"emit.internal:rd-dot?"
  call void @rt_check_callable(i64 %t5737)
  %t5738 = and i64 %t5737, -8
  %t5739 = inttoptr i64 %t5738 to ptr
  %t5740 = load i64, ptr %t5739
  %t5741 = inttoptr i64 %t5740 to ptr
  %t5742 = call fastcc i64%t5741(i64 %t5737, i64 3, i64 %a0, i64 %a1, i64 %t5628, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5743 = icmp ne i64 %t5742, 1
  br i1 %t5743, label %then1934, label %else1935
then1934:
  %t5744 = call i64 @rt_null_p(i64 %a3)
  %t5745 = icmp ne i64 %t5744, 1
  br i1 %t5745, label %then1936, label %else1937
then1936:
  %t5746 = load i64, ptr @.sym.slot.195
  %t5747 = icmp eq i64 %t5746, 0
  br i1 %t5747, label %intern1938, label %interned1939
intern1938:
  %t5748 = call i64 @rt_intern(ptr @.str.sym.194)
  store i64 %t5748, ptr @.sym.slot.195
  br label %interned1939
interned1939:
  %t5749 = phi i64 [ %t5746, %then1936 ], [ %t5748, %intern1938 ]
  %t5750 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5750)
  %t5751 = and i64 %t5750, -8
  %t5752 = inttoptr i64 %t5751 to ptr
  %t5753 = load i64, ptr %t5752
  %t5754 = inttoptr i64 %t5753 to ptr
  %t5755 = musttail call fastcc i64 %t5754(i64 %t5750, i64 2, i64 %t5749, i64 %t5628, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5755
else1937:
  %t5756 = or i64 %t5628, 8
  %t5757 = and i64 %t5756, 7
  %t5758 = icmp eq i64 %t5757, 0
  br i1 %t5758, label %fixfast1940, label %fixslow1941
fixfast1940:
  %t5759 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5628, i64 8)
  %t5760 = extractvalue {i64, i1} %t5759, 0
  %t5761 = extractvalue {i64, i1} %t5759, 1
  br i1 %t5761, label %fixslow1941, label %fixmerge1942
fixslow1941:
  %t5762 = call i64 @rt_add(i64 %t5628, i64 8)
  br label %fixmerge1942
fixmerge1942:
  %t5763 = phi i64 [ %t5760, %fixfast1940 ], [ %t5762, %fixslow1941 ]
  %t5764 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5764)
  %t5765 = and i64 %t5764, -8
  %t5766 = inttoptr i64 %t5765 to ptr
  %t5767 = load i64, ptr %t5766
  %t5768 = inttoptr i64 %t5767 to ptr
  %t5769 = call fastcc i64%t5768(i64 %t5764, i64 4, i64 %a0, i64 %a1, i64 %t5763, i64 %a4, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5770 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5770)
  %t5771 = and i64 %t5770, -8
  %t5772 = inttoptr i64 %t5771 to ptr
  %t5773 = load i64, ptr %t5772
  %t5774 = inttoptr i64 %t5773 to ptr
  %t5775 = call fastcc i64%t5774(i64 %t5770, i64 4, i64 %a0, i64 %a1, i64 %t5769, i64 %a4, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5776 = call i64 @rt_cdr(i64 %t5775)
  %t5777 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5777)
  %t5778 = and i64 %t5777, -8
  %t5779 = inttoptr i64 %t5778 to ptr
  %t5780 = load i64, ptr %t5779
  %t5781 = inttoptr i64 %t5780 to ptr
  %t5782 = call fastcc i64%t5781(i64 %t5777, i64 1, i64 %t5776, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5783 = icmp ne i64 %t5782, 1
  br i1 %t5783, label %then1943, label %else1944
then1943:
  ret i64 %t5775
else1944:
  %t5784 = call i64 @rt_cdr(i64 %t5775)
  %t5785 = call i64 @rt_car(i64 %t5775)
  %t5786 = load i64, ptr @"emit.internal:rd-append-reverse"
  call void @rt_check_callable(i64 %t5786)
  %t5787 = and i64 %t5786, -8
  %t5788 = inttoptr i64 %t5787 to ptr
  %t5789 = load i64, ptr %t5788
  %t5790 = inttoptr i64 %t5789 to ptr
  %t5791 = call fastcc i64%t5790(i64 %t5786, i64 2, i64 %a3, i64 %t5785, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5792 = load i64, ptr @"emit.internal:rd-list-close"
  call void @rt_check_callable(i64 %t5792)
  %t5793 = and i64 %t5792, -8
  %t5794 = inttoptr i64 %t5793 to ptr
  %t5795 = load i64, ptr %t5794
  %t5796 = inttoptr i64 %t5795 to ptr
  %t5797 = musttail call fastcc i64 %t5796(i64 %t5792, i64 6, i64 %a0, i64 %a1, i64 %t5784, i64 %a4, i64 %a5, i64 %t5791, i64 0, i64 0, ptr null)
  ret i64 %t5797
else1935:
  %t5798 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5798)
  %t5799 = and i64 %t5798, -8
  %t5800 = inttoptr i64 %t5799 to ptr
  %t5801 = load i64, ptr %t5800
  %t5802 = inttoptr i64 %t5801 to ptr
  %t5803 = call fastcc i64%t5802(i64 %t5798, i64 4, i64 %a0, i64 %a1, i64 %t5628, i64 %a4, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5804 = call i64 @rt_cdr(i64 %t5803)
  %t5805 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5805)
  %t5806 = and i64 %t5805, -8
  %t5807 = inttoptr i64 %t5806 to ptr
  %t5808 = load i64, ptr %t5807
  %t5809 = inttoptr i64 %t5808 to ptr
  %t5810 = call fastcc i64%t5809(i64 %t5805, i64 1, i64 %t5804, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5811 = icmp ne i64 %t5810, 1
  br i1 %t5811, label %then1945, label %else1946
then1945:
  ret i64 %t5803
else1946:
  %t5812 = call i64 @rt_cdr(i64 %t5803)
  %t5813 = call i64 @rt_car(i64 %t5803)
  %t5814 = call i64 @rt_cons(i64 %t5813, i64 %a3)
  %t5815 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t5815)
  %t5816 = and i64 %t5815, -8
  %t5817 = inttoptr i64 %t5816 to ptr
  %t5818 = load i64, ptr %t5817
  %t5819 = inttoptr i64 %t5818 to ptr
  %t5820 = musttail call fastcc i64 %t5819(i64 %t5815, i64 6, i64 %a0, i64 %a1, i64 %t5812, i64 %t5814, i64 %a4, i64 %a5, i64 0, i64 0, ptr null)
  ret i64 %t5820
else1912:
  %t5821 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t5821)
  %t5822 = and i64 %t5821, -8
  %t5823 = inttoptr i64 %t5822 to ptr
  %t5824 = load i64, ptr %t5823
  %t5825 = inttoptr i64 %t5824 to ptr
  %t5826 = call fastcc i64%t5825(i64 %t5821, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5827 = icmp ne i64 %t5826, 1
  br i1 %t5827, label %then1947, label %else1948
then1947:
  %t5828 = call i64 @rt_string_length(i64 %t5826)
  %t5829 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t5829)
  %t5830 = and i64 %t5829, -8
  %t5831 = inttoptr i64 %t5830 to ptr
  %t5832 = load i64, ptr %t5831
  %t5833 = inttoptr i64 %t5832 to ptr
  %t5834 = musttail call fastcc i64 %t5833(i64 %t5829, i64 6, i64 %t5826, i64 %t5828, i64 %t5628, i64 %a3, i64 %a4, i64 %a5, i64 0, i64 0, ptr null)
  ret i64 %t5834
else1948:
  %t5835 = load i64, ptr @.sym.slot.335
  %t5836 = icmp eq i64 %t5835, 0
  br i1 %t5836, label %intern1949, label %interned1950
intern1949:
  %t5837 = call i64 @rt_intern(ptr @.str.sym.334)
  store i64 %t5837, ptr @.sym.slot.335
  br label %interned1950
interned1950:
  %t5838 = phi i64 [ %t5835, %else1948 ], [ %t5837, %intern1949 ]
  %t5839 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5839)
  %t5840 = and i64 %t5839, -8
  %t5841 = inttoptr i64 %t5840 to ptr
  %t5842 = load i64, ptr %t5841
  %t5843 = inttoptr i64 %t5842 to ptr
  %t5844 = musttail call fastcc i64 %t5843(i64 %t5839, i64 2, i64 %t5838, i64 %a5, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5844
}

define fastcc i64 @"emit.internal:code:rd-list-close"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5848 = icmp eq i64 %argc, 6
  br i1 %t5848, label %argok1952, label %arityerr1951
arityerr1951:
  call void @rt_arity_error(i64 6, i64 %argc, ptr @.proc.337)
  unreachable
argok1952:
  %t5849 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5849)
  %t5850 = and i64 %t5849, -8
  %t5851 = inttoptr i64 %t5850 to ptr
  %t5852 = load i64, ptr %t5851
  %t5853 = inttoptr i64 %t5852 to ptr
  %t5854 = call fastcc i64%t5853(i64 %t5849, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5855 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5855)
  %t5856 = and i64 %t5855, -8
  %t5857 = inttoptr i64 %t5856 to ptr
  %t5858 = load i64, ptr %t5857
  %t5859 = inttoptr i64 %t5858 to ptr
  %t5860 = call fastcc i64%t5859(i64 %t5855, i64 1, i64 %t5854, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5861 = icmp ne i64 %t5860, 1
  br i1 %t5861, label %then1953, label %else1954
then1953:
  %t5862 = load i64, ptr @.sym.slot.333
  %t5863 = icmp eq i64 %t5862, 0
  br i1 %t5863, label %intern1955, label %interned1956
intern1955:
  %t5864 = call i64 @rt_intern(ptr @.str.sym.332)
  store i64 %t5864, ptr @.sym.slot.333
  br label %interned1956
interned1956:
  %t5865 = phi i64 [ %t5862, %then1953 ], [ %t5864, %intern1955 ]
  %t5866 = call i64 @rt_cons(i64 %t5865, i64 %t5854)
  ret i64 %t5866
else1954:
  %t5867 = or i64 %a1, %t5854
  %t5868 = and i64 %t5867, 7
  %t5869 = icmp eq i64 %t5868, 0
  br i1 %t5869, label %fixfast1957, label %fixslow1958
fixfast1957:
  %t5870 = icmp slt i64 %a1, %t5854
  %t5871 = select i1 %t5870, i64 257, i64 1
  br label %fixmerge1959
fixslow1958:
  %t5872 = call i64 @rt_lt(i64 %a1, i64 %t5854)
  br label %fixmerge1959
fixmerge1959:
  %t5873 = phi i64 [ %t5871, %fixfast1957 ], [ %t5872, %fixslow1958 ]
  %t5874 = icmp ne i64 %t5873, 1
  br i1 %t5874, label %then1960, label %else1961
then1960:
  br label %merge1962
else1961:
  %t5875 = or i64 %a1, %t5854
  %t5876 = and i64 %t5875, 7
  %t5877 = icmp eq i64 %t5876, 0
  br i1 %t5877, label %fixfast1963, label %fixslow1964
fixfast1963:
  %t5878 = icmp eq i64 %a1, %t5854
  %t5879 = select i1 %t5878, i64 257, i64 1
  br label %fixmerge1965
fixslow1964:
  %t5880 = call i64 @rt_num_eq(i64 %a1, i64 %t5854)
  br label %fixmerge1965
fixmerge1965:
  %t5881 = phi i64 [ %t5879, %fixfast1963 ], [ %t5880, %fixslow1964 ]
  br label %merge1962
merge1962:
  %t5882 = phi i64 [ 257, %then1960 ], [ %t5881, %fixmerge1965 ]
  %t5883 = icmp ne i64 %t5882, 1
  br i1 %t5883, label %then1966, label %else1967
then1966:
  %t5884 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t5884)
  %t5885 = and i64 %t5884, -8
  %t5886 = inttoptr i64 %t5885 to ptr
  %t5887 = load i64, ptr %t5886
  %t5888 = inttoptr i64 %t5887 to ptr
  %t5889 = call fastcc i64%t5888(i64 %t5884, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5890 = icmp ne i64 %t5889, 1
  br i1 %t5890, label %then1968, label %else1969
then1968:
  %t5891 = call i64 @rt_string_length(i64 %t5889)
  %t5892 = load i64, ptr @"emit.internal:rd-list-close"
  call void @rt_check_callable(i64 %t5892)
  %t5893 = and i64 %t5892, -8
  %t5894 = inttoptr i64 %t5893 to ptr
  %t5895 = load i64, ptr %t5894
  %t5896 = inttoptr i64 %t5895 to ptr
  %t5897 = musttail call fastcc i64 %t5896(i64 %t5892, i64 6, i64 %t5889, i64 %t5891, i64 %t5854, i64 %a3, i64 %a4, i64 %a5, i64 0, i64 0, ptr null)
  ret i64 %t5897
else1969:
  %t5898 = load i64, ptr @.sym.slot.335
  %t5899 = icmp eq i64 %t5898, 0
  br i1 %t5899, label %intern1970, label %interned1971
intern1970:
  %t5900 = call i64 @rt_intern(ptr @.str.sym.334)
  store i64 %t5900, ptr @.sym.slot.335
  br label %interned1971
interned1971:
  %t5901 = phi i64 [ %t5898, %else1969 ], [ %t5900, %intern1970 ]
  %t5902 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5902)
  %t5903 = and i64 %t5902, -8
  %t5904 = inttoptr i64 %t5903 to ptr
  %t5905 = load i64, ptr %t5904
  %t5906 = inttoptr i64 %t5905 to ptr
  %t5907 = musttail call fastcc i64 %t5906(i64 %t5902, i64 2, i64 %t5901, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5907
else1967:
  %t5908 = call i64 @rt_string_ref(i64 %a0, i64 %t5854)
  %t5909 = call i64 @rt_char_to_integer(i64 %t5908)
  %t5910 = or i64 %t5909, 328
  %t5911 = and i64 %t5910, 7
  %t5912 = icmp eq i64 %t5911, 0
  br i1 %t5912, label %fixfast1972, label %fixslow1973
fixfast1972:
  %t5913 = icmp eq i64 %t5909, 328
  %t5914 = select i1 %t5913, i64 257, i64 1
  br label %fixmerge1974
fixslow1973:
  %t5915 = call i64 @rt_num_eq(i64 %t5909, i64 328)
  br label %fixmerge1974
fixmerge1974:
  %t5916 = phi i64 [ %t5914, %fixfast1972 ], [ %t5915, %fixslow1973 ]
  %t5917 = icmp ne i64 %t5916, 1
  br i1 %t5917, label %then1975, label %else1976
then1975:
  br label %merge1977
else1976:
  %t5918 = or i64 %t5909, 744
  %t5919 = and i64 %t5918, 7
  %t5920 = icmp eq i64 %t5919, 0
  br i1 %t5920, label %fixfast1978, label %fixslow1979
fixfast1978:
  %t5921 = icmp eq i64 %t5909, 744
  %t5922 = select i1 %t5921, i64 257, i64 1
  br label %fixmerge1980
fixslow1979:
  %t5923 = call i64 @rt_num_eq(i64 %t5909, i64 744)
  br label %fixmerge1980
fixmerge1980:
  %t5924 = phi i64 [ %t5922, %fixfast1978 ], [ %t5923, %fixslow1979 ]
  br label %merge1977
merge1977:
  %t5925 = phi i64 [ %t5916, %then1975 ], [ %t5924, %fixmerge1980 ]
  %t5926 = icmp ne i64 %t5925, 1
  br i1 %t5926, label %then1981, label %else1982
then1981:
  %t5927 = or i64 %t5854, 8
  %t5928 = and i64 %t5927, 7
  %t5929 = icmp eq i64 %t5928, 0
  br i1 %t5929, label %fixfast1983, label %fixslow1984
fixfast1983:
  %t5930 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5854, i64 8)
  %t5931 = extractvalue {i64, i1} %t5930, 0
  %t5932 = extractvalue {i64, i1} %t5930, 1
  br i1 %t5932, label %fixslow1984, label %fixmerge1985
fixslow1984:
  %t5933 = call i64 @rt_add(i64 %t5854, i64 8)
  br label %fixmerge1985
fixmerge1985:
  %t5934 = phi i64 [ %t5931, %fixfast1983 ], [ %t5933, %fixslow1984 ]
  %t5935 = call i64 @rt_cons(i64 %a5, i64 %t5934)
  ret i64 %t5935
else1982:
  %t5936 = load i64, ptr @"emit.internal:rd-datum-comment?"
  call void @rt_check_callable(i64 %t5936)
  %t5937 = and i64 %t5936, -8
  %t5938 = inttoptr i64 %t5937 to ptr
  %t5939 = load i64, ptr %t5938
  %t5940 = inttoptr i64 %t5939 to ptr
  %t5941 = call fastcc i64%t5940(i64 %t5936, i64 3, i64 %a0, i64 %a1, i64 %t5854, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5942 = icmp ne i64 %t5941, 1
  br i1 %t5942, label %then1986, label %else1987
then1986:
  %t5943 = load i64, ptr @"emit.internal:rd-state-child"
  call void @rt_check_callable(i64 %t5943)
  %t5944 = and i64 %t5943, -8
  %t5945 = inttoptr i64 %t5944 to ptr
  %t5946 = load i64, ptr %t5945
  %t5947 = inttoptr i64 %t5946 to ptr
  %t5948 = call fastcc i64%t5947(i64 %t5943, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5949 = or i64 %t5854, 16
  %t5950 = and i64 %t5949, 7
  %t5951 = icmp eq i64 %t5950, 0
  br i1 %t5951, label %fixfast1988, label %fixslow1989
fixfast1988:
  %t5952 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5854, i64 16)
  %t5953 = extractvalue {i64, i1} %t5952, 0
  %t5954 = extractvalue {i64, i1} %t5952, 1
  br i1 %t5954, label %fixslow1989, label %fixmerge1990
fixslow1989:
  %t5955 = call i64 @rt_add(i64 %t5854, i64 16)
  br label %fixmerge1990
fixmerge1990:
  %t5956 = phi i64 [ %t5953, %fixfast1988 ], [ %t5955, %fixslow1989 ]
  %t5957 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5957)
  %t5958 = and i64 %t5957, -8
  %t5959 = inttoptr i64 %t5958 to ptr
  %t5960 = load i64, ptr %t5959
  %t5961 = inttoptr i64 %t5960 to ptr
  %t5962 = call fastcc i64%t5961(i64 %t5957, i64 4, i64 %a0, i64 %a1, i64 %t5956, i64 %t5948, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5963 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5963)
  %t5964 = and i64 %t5963, -8
  %t5965 = inttoptr i64 %t5964 to ptr
  %t5966 = load i64, ptr %t5965
  %t5967 = inttoptr i64 %t5966 to ptr
  %t5968 = call fastcc i64%t5967(i64 %t5963, i64 4, i64 %a0, i64 %a1, i64 %t5962, i64 %t5948, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5969 = load i64, ptr @"emit.internal:rd-finish"
  call void @rt_check_callable(i64 %t5969)
  %t5970 = and i64 %t5969, -8
  %t5971 = inttoptr i64 %t5970 to ptr
  %t5972 = load i64, ptr %t5971
  %t5973 = inttoptr i64 %t5972 to ptr
  %t5974 = call fastcc i64%t5973(i64 %t5969, i64 2, i64 %t5948, i64 %t5968, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5975 = call i64 @rt_cdr(i64 %t5974)
  %t5976 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5976)
  %t5977 = and i64 %t5976, -8
  %t5978 = inttoptr i64 %t5977 to ptr
  %t5979 = load i64, ptr %t5978
  %t5980 = inttoptr i64 %t5979 to ptr
  %t5981 = call fastcc i64%t5980(i64 %t5976, i64 1, i64 %t5975, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5982 = icmp ne i64 %t5981, 1
  br i1 %t5982, label %then1991, label %else1992
then1991:
  ret i64 %t5974
else1992:
  %t5983 = call i64 @rt_cdr(i64 %t5974)
  %t5984 = load i64, ptr @"emit.internal:rd-list-close"
  call void @rt_check_callable(i64 %t5984)
  %t5985 = and i64 %t5984, -8
  %t5986 = inttoptr i64 %t5985 to ptr
  %t5987 = load i64, ptr %t5986
  %t5988 = inttoptr i64 %t5987 to ptr
  %t5989 = musttail call fastcc i64 %t5988(i64 %t5984, i64 6, i64 %a0, i64 %a1, i64 %t5983, i64 %a3, i64 %a4, i64 %a5, i64 0, i64 0, ptr null)
  ret i64 %t5989
else1987:
  %t5990 = load i64, ptr @.sym.slot.195
  %t5991 = icmp eq i64 %t5990, 0
  br i1 %t5991, label %intern1993, label %interned1994
intern1993:
  %t5992 = call i64 @rt_intern(ptr @.str.sym.194)
  store i64 %t5992, ptr @.sym.slot.195
  br label %interned1994
interned1994:
  %t5993 = phi i64 [ %t5990, %else1987 ], [ %t5992, %intern1993 ]
  %t5994 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5994)
  %t5995 = and i64 %t5994, -8
  %t5996 = inttoptr i64 %t5995 to ptr
  %t5997 = load i64, ptr %t5996
  %t5998 = inttoptr i64 %t5997 to ptr
  %t5999 = musttail call fastcc i64 %t5998(i64 %t5994, i64 2, i64 %t5993, i64 %t5854, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5999
}

define fastcc i64 @"emit.internal:code:rd-datum"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6003 = icmp eq i64 %argc, 4
  br i1 %t6003, label %argok1996, label %arityerr1995
arityerr1995:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.339)
  unreachable
argok1996:
  %t6004 = or i64 0, %a2
  %t6005 = and i64 %t6004, 7
  %t6006 = icmp eq i64 %t6005, 0
  br i1 %t6006, label %fixfast1997, label %fixslow1998
fixfast1997:
  %t6007 = icmp slt i64 0, %a2
  %t6008 = select i1 %t6007, i64 257, i64 1
  br label %fixmerge1999
fixslow1998:
  %t6009 = call i64 @rt_lt(i64 0, i64 %a2)
  br label %fixmerge1999
fixmerge1999:
  %t6010 = phi i64 [ %t6008, %fixfast1997 ], [ %t6009, %fixslow1998 ]
  %t6011 = icmp ne i64 %t6010, 1
  br i1 %t6011, label %then2000, label %else2001
then2000:
  br label %merge2002
else2001:
  %t6012 = or i64 0, %a2
  %t6013 = and i64 %t6012, 7
  %t6014 = icmp eq i64 %t6013, 0
  br i1 %t6014, label %fixfast2003, label %fixslow2004
fixfast2003:
  %t6015 = icmp eq i64 0, %a2
  %t6016 = select i1 %t6015, i64 257, i64 1
  br label %fixmerge2005
fixslow2004:
  %t6017 = call i64 @rt_num_eq(i64 0, i64 %a2)
  br label %fixmerge2005
fixmerge2005:
  %t6018 = phi i64 [ %t6016, %fixfast2003 ], [ %t6017, %fixslow2004 ]
  br label %merge2002
merge2002:
  %t6019 = phi i64 [ 257, %then2000 ], [ %t6018, %fixmerge2005 ]
  %t6020 = icmp ne i64 %t6019, 1
  br i1 %t6020, label %then2006, label %else2007
then2006:
  %t6021 = or i64 %a2, %a1
  %t6022 = and i64 %t6021, 7
  %t6023 = icmp eq i64 %t6022, 0
  br i1 %t6023, label %fixfast2009, label %fixslow2010
fixfast2009:
  %t6024 = icmp slt i64 %a2, %a1
  %t6025 = select i1 %t6024, i64 257, i64 1
  br label %fixmerge2011
fixslow2010:
  %t6026 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge2011
fixmerge2011:
  %t6027 = phi i64 [ %t6025, %fixfast2009 ], [ %t6026, %fixslow2010 ]
  br label %merge2008
else2007:
  br label %merge2008
merge2008:
  %t6028 = phi i64 [ %t6027, %fixmerge2011 ], [ 1, %else2007 ]
  %t6029 = icmp ne i64 %t6028, 1
  br i1 %t6029, label %then2012, label %else2013
then2012:
  %t6030 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t6031 = call i64 @rt_char_to_integer(i64 %t6030)
  %t6032 = or i64 %t6031, 320
  %t6033 = and i64 %t6032, 7
  %t6034 = icmp eq i64 %t6033, 0
  br i1 %t6034, label %fixfast2014, label %fixslow2015
fixfast2014:
  %t6035 = icmp eq i64 %t6031, 320
  %t6036 = select i1 %t6035, i64 257, i64 1
  br label %fixmerge2016
fixslow2015:
  %t6037 = call i64 @rt_num_eq(i64 %t6031, i64 320)
  br label %fixmerge2016
fixmerge2016:
  %t6038 = phi i64 [ %t6036, %fixfast2014 ], [ %t6037, %fixslow2015 ]
  %t6039 = icmp ne i64 %t6038, 1
  br i1 %t6039, label %then2017, label %else2018
then2017:
  %t6040 = or i64 %a2, 8
  %t6041 = and i64 %t6040, 7
  %t6042 = icmp eq i64 %t6041, 0
  br i1 %t6042, label %fixfast2019, label %fixslow2020
fixfast2019:
  %t6043 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t6044 = extractvalue {i64, i1} %t6043, 0
  %t6045 = extractvalue {i64, i1} %t6043, 1
  br i1 %t6045, label %fixslow2020, label %fixmerge2021
fixslow2020:
  %t6046 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2021
fixmerge2021:
  %t6047 = phi i64 [ %t6044, %fixfast2019 ], [ %t6046, %fixslow2020 ]
  %t6048 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t6048)
  %t6049 = and i64 %t6048, -8
  %t6050 = inttoptr i64 %t6049 to ptr
  %t6051 = load i64, ptr %t6050
  %t6052 = inttoptr i64 %t6051 to ptr
  %t6053 = musttail call fastcc i64 %t6052(i64 %t6048, i64 6, i64 %a0, i64 %a1, i64 %t6047, i64 2, i64 %a3, i64 %a2, i64 0, i64 0, ptr null)
  ret i64 %t6053
else2018:
  %t6054 = or i64 %t6031, 728
  %t6055 = and i64 %t6054, 7
  %t6056 = icmp eq i64 %t6055, 0
  br i1 %t6056, label %fixfast2022, label %fixslow2023
fixfast2022:
  %t6057 = icmp eq i64 %t6031, 728
  %t6058 = select i1 %t6057, i64 257, i64 1
  br label %fixmerge2024
fixslow2023:
  %t6059 = call i64 @rt_num_eq(i64 %t6031, i64 728)
  br label %fixmerge2024
fixmerge2024:
  %t6060 = phi i64 [ %t6058, %fixfast2022 ], [ %t6059, %fixslow2023 ]
  %t6061 = icmp ne i64 %t6060, 1
  br i1 %t6061, label %then2025, label %else2026
then2025:
  %t6062 = or i64 %a2, 8
  %t6063 = and i64 %t6062, 7
  %t6064 = icmp eq i64 %t6063, 0
  br i1 %t6064, label %fixfast2027, label %fixslow2028
fixfast2027:
  %t6065 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t6066 = extractvalue {i64, i1} %t6065, 0
  %t6067 = extractvalue {i64, i1} %t6065, 1
  br i1 %t6067, label %fixslow2028, label %fixmerge2029
fixslow2028:
  %t6068 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2029
fixmerge2029:
  %t6069 = phi i64 [ %t6066, %fixfast2027 ], [ %t6068, %fixslow2028 ]
  %t6070 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t6070)
  %t6071 = and i64 %t6070, -8
  %t6072 = inttoptr i64 %t6071 to ptr
  %t6073 = load i64, ptr %t6072
  %t6074 = inttoptr i64 %t6073 to ptr
  %t6075 = musttail call fastcc i64 %t6074(i64 %t6070, i64 6, i64 %a0, i64 %a1, i64 %t6069, i64 2, i64 %a3, i64 %a2, i64 0, i64 0, ptr null)
  ret i64 %t6075
else2026:
  %t6076 = or i64 %t6031, 312
  %t6077 = and i64 %t6076, 7
  %t6078 = icmp eq i64 %t6077, 0
  br i1 %t6078, label %fixfast2030, label %fixslow2031
fixfast2030:
  %t6079 = icmp eq i64 %t6031, 312
  %t6080 = select i1 %t6079, i64 257, i64 1
  br label %fixmerge2032
fixslow2031:
  %t6081 = call i64 @rt_num_eq(i64 %t6031, i64 312)
  br label %fixmerge2032
fixmerge2032:
  %t6082 = phi i64 [ %t6080, %fixfast2030 ], [ %t6081, %fixslow2031 ]
  %t6083 = icmp ne i64 %t6082, 1
  br i1 %t6083, label %then2033, label %else2034
then2033:
  %t6084 = or i64 %a2, 8
  %t6085 = and i64 %t6084, 7
  %t6086 = icmp eq i64 %t6085, 0
  br i1 %t6086, label %fixfast2035, label %fixslow2036
fixfast2035:
  %t6087 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t6088 = extractvalue {i64, i1} %t6087, 0
  %t6089 = extractvalue {i64, i1} %t6087, 1
  br i1 %t6089, label %fixslow2036, label %fixmerge2037
fixslow2036:
  %t6090 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2037
fixmerge2037:
  %t6091 = phi i64 [ %t6088, %fixfast2035 ], [ %t6090, %fixslow2036 ]
  %t6092 = load i64, ptr @"emit.internal:rd-quote"
  call void @rt_check_callable(i64 %t6092)
  %t6093 = and i64 %t6092, -8
  %t6094 = inttoptr i64 %t6093 to ptr
  %t6095 = load i64, ptr %t6094
  %t6096 = inttoptr i64 %t6095 to ptr
  %t6097 = musttail call fastcc i64 %t6096(i64 %t6092, i64 4, i64 %a0, i64 %a1, i64 %t6091, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6097
else2034:
  %t6098 = or i64 %t6031, 768
  %t6099 = and i64 %t6098, 7
  %t6100 = icmp eq i64 %t6099, 0
  br i1 %t6100, label %fixfast2038, label %fixslow2039
fixfast2038:
  %t6101 = icmp eq i64 %t6031, 768
  %t6102 = select i1 %t6101, i64 257, i64 1
  br label %fixmerge2040
fixslow2039:
  %t6103 = call i64 @rt_num_eq(i64 %t6031, i64 768)
  br label %fixmerge2040
fixmerge2040:
  %t6104 = phi i64 [ %t6102, %fixfast2038 ], [ %t6103, %fixslow2039 ]
  %t6105 = icmp ne i64 %t6104, 1
  br i1 %t6105, label %then2041, label %else2042
then2041:
  %t6106 = or i64 %a2, 8
  %t6107 = and i64 %t6106, 7
  %t6108 = icmp eq i64 %t6107, 0
  br i1 %t6108, label %fixfast2043, label %fixslow2044
fixfast2043:
  %t6109 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t6110 = extractvalue {i64, i1} %t6109, 0
  %t6111 = extractvalue {i64, i1} %t6109, 1
  br i1 %t6111, label %fixslow2044, label %fixmerge2045
fixslow2044:
  %t6112 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2045
fixmerge2045:
  %t6113 = phi i64 [ %t6110, %fixfast2043 ], [ %t6112, %fixslow2044 ]
  %t6114 = load i64, ptr @"emit.internal:rd-quasi"
  call void @rt_check_callable(i64 %t6114)
  %t6115 = and i64 %t6114, -8
  %t6116 = inttoptr i64 %t6115 to ptr
  %t6117 = load i64, ptr %t6116
  %t6118 = inttoptr i64 %t6117 to ptr
  %t6119 = musttail call fastcc i64 %t6118(i64 %t6114, i64 4, i64 %a0, i64 %a1, i64 %t6113, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6119
else2042:
  %t6120 = or i64 %t6031, 352
  %t6121 = and i64 %t6120, 7
  %t6122 = icmp eq i64 %t6121, 0
  br i1 %t6122, label %fixfast2046, label %fixslow2047
fixfast2046:
  %t6123 = icmp eq i64 %t6031, 352
  %t6124 = select i1 %t6123, i64 257, i64 1
  br label %fixmerge2048
fixslow2047:
  %t6125 = call i64 @rt_num_eq(i64 %t6031, i64 352)
  br label %fixmerge2048
fixmerge2048:
  %t6126 = phi i64 [ %t6124, %fixfast2046 ], [ %t6125, %fixslow2047 ]
  %t6127 = icmp ne i64 %t6126, 1
  br i1 %t6127, label %then2049, label %else2050
then2049:
  %t6128 = or i64 %a2, 8
  %t6129 = and i64 %t6128, 7
  %t6130 = icmp eq i64 %t6129, 0
  br i1 %t6130, label %fixfast2051, label %fixslow2052
fixfast2051:
  %t6131 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t6132 = extractvalue {i64, i1} %t6131, 0
  %t6133 = extractvalue {i64, i1} %t6131, 1
  br i1 %t6133, label %fixslow2052, label %fixmerge2053
fixslow2052:
  %t6134 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2053
fixmerge2053:
  %t6135 = phi i64 [ %t6132, %fixfast2051 ], [ %t6134, %fixslow2052 ]
  %t6136 = load i64, ptr @"emit.internal:rd-unquote"
  call void @rt_check_callable(i64 %t6136)
  %t6137 = and i64 %t6136, -8
  %t6138 = inttoptr i64 %t6137 to ptr
  %t6139 = load i64, ptr %t6138
  %t6140 = inttoptr i64 %t6139 to ptr
  %t6141 = musttail call fastcc i64 %t6140(i64 %t6136, i64 4, i64 %a0, i64 %a1, i64 %t6135, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6141
else2050:
  %t6142 = or i64 %t6031, 272
  %t6143 = and i64 %t6142, 7
  %t6144 = icmp eq i64 %t6143, 0
  br i1 %t6144, label %fixfast2054, label %fixslow2055
fixfast2054:
  %t6145 = icmp eq i64 %t6031, 272
  %t6146 = select i1 %t6145, i64 257, i64 1
  br label %fixmerge2056
fixslow2055:
  %t6147 = call i64 @rt_num_eq(i64 %t6031, i64 272)
  br label %fixmerge2056
fixmerge2056:
  %t6148 = phi i64 [ %t6146, %fixfast2054 ], [ %t6147, %fixslow2055 ]
  %t6149 = icmp ne i64 %t6148, 1
  br i1 %t6149, label %then2057, label %else2058
then2057:
  %t6150 = or i64 %a2, 8
  %t6151 = and i64 %t6150, 7
  %t6152 = icmp eq i64 %t6151, 0
  br i1 %t6152, label %fixfast2059, label %fixslow2060
fixfast2059:
  %t6153 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t6154 = extractvalue {i64, i1} %t6153, 0
  %t6155 = extractvalue {i64, i1} %t6153, 1
  br i1 %t6155, label %fixslow2060, label %fixmerge2061
fixslow2060:
  %t6156 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2061
fixmerge2061:
  %t6157 = phi i64 [ %t6154, %fixfast2059 ], [ %t6156, %fixslow2060 ]
  %t6158 = load i64, ptr @"emit.internal:rd-string"
  call void @rt_check_callable(i64 %t6158)
  %t6159 = and i64 %t6158, -8
  %t6160 = inttoptr i64 %t6159 to ptr
  %t6161 = load i64, ptr %t6160
  %t6162 = inttoptr i64 %t6161 to ptr
  %t6163 = musttail call fastcc i64 %t6162(i64 %t6158, i64 4, i64 %a0, i64 %a1, i64 %t6157, i64 %a2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6163
else2058:
  %t6164 = or i64 %t6031, 280
  %t6165 = and i64 %t6164, 7
  %t6166 = icmp eq i64 %t6165, 0
  br i1 %t6166, label %fixfast2062, label %fixslow2063
fixfast2062:
  %t6167 = icmp eq i64 %t6031, 280
  %t6168 = select i1 %t6167, i64 257, i64 1
  br label %fixmerge2064
fixslow2063:
  %t6169 = call i64 @rt_num_eq(i64 %t6031, i64 280)
  br label %fixmerge2064
fixmerge2064:
  %t6170 = phi i64 [ %t6168, %fixfast2062 ], [ %t6169, %fixslow2063 ]
  %t6171 = icmp ne i64 %t6170, 1
  br i1 %t6171, label %then2065, label %else2066
then2065:
  %t6172 = or i64 %a2, 8
  %t6173 = and i64 %t6172, 7
  %t6174 = icmp eq i64 %t6173, 0
  br i1 %t6174, label %fixfast2067, label %fixslow2068
fixfast2067:
  %t6175 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t6176 = extractvalue {i64, i1} %t6175, 0
  %t6177 = extractvalue {i64, i1} %t6175, 1
  br i1 %t6177, label %fixslow2068, label %fixmerge2069
fixslow2068:
  %t6178 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2069
fixmerge2069:
  %t6179 = phi i64 [ %t6176, %fixfast2067 ], [ %t6178, %fixslow2068 ]
  %t6180 = load i64, ptr @"emit.internal:rd-hash"
  call void @rt_check_callable(i64 %t6180)
  %t6181 = and i64 %t6180, -8
  %t6182 = inttoptr i64 %t6181 to ptr
  %t6183 = load i64, ptr %t6182
  %t6184 = inttoptr i64 %t6183 to ptr
  %t6185 = musttail call fastcc i64 %t6184(i64 %t6180, i64 4, i64 %a0, i64 %a1, i64 %t6179, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6185
else2066:
  %t6186 = or i64 %t6031, 992
  %t6187 = and i64 %t6186, 7
  %t6188 = icmp eq i64 %t6187, 0
  br i1 %t6188, label %fixfast2070, label %fixslow2071
fixfast2070:
  %t6189 = icmp eq i64 %t6031, 992
  %t6190 = select i1 %t6189, i64 257, i64 1
  br label %fixmerge2072
fixslow2071:
  %t6191 = call i64 @rt_num_eq(i64 %t6031, i64 992)
  br label %fixmerge2072
fixmerge2072:
  %t6192 = phi i64 [ %t6190, %fixfast2070 ], [ %t6191, %fixslow2071 ]
  %t6193 = icmp ne i64 %t6192, 1
  br i1 %t6193, label %then2073, label %else2074
then2073:
  %t6194 = or i64 %a2, 8
  %t6195 = and i64 %t6194, 7
  %t6196 = icmp eq i64 %t6195, 0
  br i1 %t6196, label %fixfast2075, label %fixslow2076
fixfast2075:
  %t6197 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t6198 = extractvalue {i64, i1} %t6197, 0
  %t6199 = extractvalue {i64, i1} %t6197, 1
  br i1 %t6199, label %fixslow2076, label %fixmerge2077
fixslow2076:
  %t6200 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge2077
fixmerge2077:
  %t6201 = phi i64 [ %t6198, %fixfast2075 ], [ %t6200, %fixslow2076 ]
  %t6202 = load i64, ptr @"emit.internal:rd-bar"
  call void @rt_check_callable(i64 %t6202)
  %t6203 = and i64 %t6202, -8
  %t6204 = inttoptr i64 %t6203 to ptr
  %t6205 = load i64, ptr %t6204
  %t6206 = inttoptr i64 %t6205 to ptr
  %t6207 = musttail call fastcc i64 %t6206(i64 %t6202, i64 4, i64 %a0, i64 %a1, i64 %t6201, i64 %a2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6207
else2074:
  %t6208 = or i64 %t6031, 328
  %t6209 = and i64 %t6208, 7
  %t6210 = icmp eq i64 %t6209, 0
  br i1 %t6210, label %fixfast2078, label %fixslow2079
fixfast2078:
  %t6211 = icmp eq i64 %t6031, 328
  %t6212 = select i1 %t6211, i64 257, i64 1
  br label %fixmerge2080
fixslow2079:
  %t6213 = call i64 @rt_num_eq(i64 %t6031, i64 328)
  br label %fixmerge2080
fixmerge2080:
  %t6214 = phi i64 [ %t6212, %fixfast2078 ], [ %t6213, %fixslow2079 ]
  %t6215 = icmp ne i64 %t6214, 1
  br i1 %t6215, label %then2081, label %else2082
then2081:
  br label %merge2083
else2082:
  %t6216 = or i64 %t6031, 744
  %t6217 = and i64 %t6216, 7
  %t6218 = icmp eq i64 %t6217, 0
  br i1 %t6218, label %fixfast2084, label %fixslow2085
fixfast2084:
  %t6219 = icmp eq i64 %t6031, 744
  %t6220 = select i1 %t6219, i64 257, i64 1
  br label %fixmerge2086
fixslow2085:
  %t6221 = call i64 @rt_num_eq(i64 %t6031, i64 744)
  br label %fixmerge2086
fixmerge2086:
  %t6222 = phi i64 [ %t6220, %fixfast2084 ], [ %t6221, %fixslow2085 ]
  br label %merge2083
merge2083:
  %t6223 = phi i64 [ %t6214, %then2081 ], [ %t6222, %fixmerge2086 ]
  %t6224 = icmp ne i64 %t6223, 1
  br i1 %t6224, label %then2087, label %else2088
then2087:
  %t6225 = load i64, ptr @.sym.slot.195
  %t6226 = icmp eq i64 %t6225, 0
  br i1 %t6226, label %intern2089, label %interned2090
intern2089:
  %t6227 = call i64 @rt_intern(ptr @.str.sym.194)
  store i64 %t6227, ptr @.sym.slot.195
  br label %interned2090
interned2090:
  %t6228 = phi i64 [ %t6225, %then2087 ], [ %t6227, %intern2089 ]
  %t6229 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t6229)
  %t6230 = and i64 %t6229, -8
  %t6231 = inttoptr i64 %t6230 to ptr
  %t6232 = load i64, ptr %t6231
  %t6233 = inttoptr i64 %t6232 to ptr
  %t6234 = musttail call fastcc i64 %t6233(i64 %t6229, i64 2, i64 %t6228, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6234
else2088:
  %t6235 = load i64, ptr @"emit.internal:rd-dot?"
  call void @rt_check_callable(i64 %t6235)
  %t6236 = and i64 %t6235, -8
  %t6237 = inttoptr i64 %t6236 to ptr
  %t6238 = load i64, ptr %t6237
  %t6239 = inttoptr i64 %t6238 to ptr
  %t6240 = call fastcc i64%t6239(i64 %t6235, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6241 = icmp ne i64 %t6240, 1
  br i1 %t6241, label %then2091, label %else2092
then2091:
  %t6242 = load i64, ptr @.sym.slot.195
  %t6243 = icmp eq i64 %t6242, 0
  br i1 %t6243, label %intern2093, label %interned2094
intern2093:
  %t6244 = call i64 @rt_intern(ptr @.str.sym.194)
  store i64 %t6244, ptr @.sym.slot.195
  br label %interned2094
interned2094:
  %t6245 = phi i64 [ %t6242, %then2091 ], [ %t6244, %intern2093 ]
  %t6246 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t6246)
  %t6247 = and i64 %t6246, -8
  %t6248 = inttoptr i64 %t6247 to ptr
  %t6249 = load i64, ptr %t6248
  %t6250 = inttoptr i64 %t6249 to ptr
  %t6251 = musttail call fastcc i64 %t6250(i64 %t6246, i64 2, i64 %t6245, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6251
else2092:
  %t6252 = load i64, ptr @"emit.internal:rd-atom"
  call void @rt_check_callable(i64 %t6252)
  %t6253 = and i64 %t6252, -8
  %t6254 = inttoptr i64 %t6253 to ptr
  %t6255 = load i64, ptr %t6254
  %t6256 = inttoptr i64 %t6255 to ptr
  %t6257 = musttail call fastcc i64 %t6256(i64 %t6252, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6257
else2013:
  %t6258 = or i64 %a2, 0
  %t6259 = and i64 %t6258, 7
  %t6260 = icmp eq i64 %t6259, 0
  br i1 %t6260, label %fixfast2095, label %fixslow2096
fixfast2095:
  %t6261 = icmp slt i64 %a2, 0
  %t6262 = select i1 %t6261, i64 257, i64 1
  br label %fixmerge2097
fixslow2096:
  %t6263 = call i64 @rt_lt(i64 %a2, i64 0)
  br label %fixmerge2097
fixmerge2097:
  %t6264 = phi i64 [ %t6262, %fixfast2095 ], [ %t6263, %fixslow2096 ]
  %t6265 = icmp ne i64 %t6264, 1
  br i1 %t6265, label %then2098, label %else2099
then2098:
  %t6266 = load i64, ptr @.sym.slot.333
  %t6267 = icmp eq i64 %t6266, 0
  br i1 %t6267, label %intern2100, label %interned2101
intern2100:
  %t6268 = call i64 @rt_intern(ptr @.str.sym.332)
  store i64 %t6268, ptr @.sym.slot.333
  br label %interned2101
interned2101:
  %t6269 = phi i64 [ %t6266, %then2098 ], [ %t6268, %intern2100 ]
  %t6270 = call i64 @rt_cons(i64 %t6269, i64 %a2)
  ret i64 %t6270
else2099:
  %t6271 = load i64, ptr @"emit.internal:rd-refill"
  call void @rt_check_callable(i64 %t6271)
  %t6272 = and i64 %t6271, -8
  %t6273 = inttoptr i64 %t6272 to ptr
  %t6274 = load i64, ptr %t6273
  %t6275 = inttoptr i64 %t6274 to ptr
  %t6276 = call fastcc i64%t6275(i64 %t6271, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6277 = icmp ne i64 %t6276, 1
  br i1 %t6277, label %then2102, label %else2103
then2102:
  %t6278 = call i64 @rt_string_length(i64 %t6276)
  %t6279 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t6279)
  %t6280 = and i64 %t6279, -8
  %t6281 = inttoptr i64 %t6280 to ptr
  %t6282 = load i64, ptr %t6281
  %t6283 = inttoptr i64 %t6282 to ptr
  %t6284 = musttail call fastcc i64 %t6283(i64 %t6279, i64 4, i64 %t6276, i64 %t6278, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6284
else2103:
  %t6285 = load i64, ptr @.sym.slot.257
  %t6286 = icmp eq i64 %t6285, 0
  br i1 %t6286, label %intern2104, label %interned2105
intern2104:
  %t6287 = call i64 @rt_intern(ptr @.str.sym.256)
  store i64 %t6287, ptr @.sym.slot.257
  br label %interned2105
interned2105:
  %t6288 = phi i64 [ %t6285, %else2103 ], [ %t6287, %intern2104 ]
  %t6289 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t6289)
  %t6290 = and i64 %t6289, -8
  %t6291 = inttoptr i64 %t6290 to ptr
  %t6292 = load i64, ptr %t6291
  %t6293 = inttoptr i64 %t6292 to ptr
  %t6294 = musttail call fastcc i64 %t6293(i64 %t6289, i64 2, i64 %t6288, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6294
}

define fastcc i64 @"emit.internal:code:%port-rtd"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6299 = icmp eq i64 %argc, 0
  br i1 %t6299, label %argok2107, label %arityerr2106
arityerr2106:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.341)
  unreachable
argok2107:
  %t6300 = load i64, ptr @"emit.internal:%port-rtd-cell"
  %t6301 = icmp ne i64 %t6300, 1
  br i1 %t6301, label %then2108, label %else2109
then2108:
  %t6302 = load i64, ptr @"emit.internal:%port-rtd-cell"
  ret i64 %t6302
else2109:
  %t6303 = ptrtoint ptr @.str.obj.343 to i64
  %t6304 = or i64 %t6303, 7
  %t6305 = call i64 @rt_make_record_type(i64 %t6304)
  %t6306 = call i64 @rt_root_slot(ptr @"emit.internal:%port-rtd-cell", i64 %t6305)
  store i64 %t6306, ptr @"emit.internal:%port-rtd-cell"
  %t6307 = load i64, ptr @"emit.internal:%port-rtd-cell"
  ret i64 %t6307
}

define fastcc i64 @"emit.internal:code:%make-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6311 = icmp eq i64 %argc, 6
  br i1 %t6311, label %argok2111, label %arityerr2110
arityerr2110:
  call void @rt_arity_error(i64 6, i64 %argc, ptr @.proc.345)
  unreachable
argok2111:
  %t6312 = load i64, ptr @"emit.internal:%port-rtd"
  call void @rt_check_callable(i64 %t6312)
  %t6313 = and i64 %t6312, -8
  %t6314 = inttoptr i64 %t6313 to ptr
  %t6315 = load i64, ptr %t6314
  %t6316 = inttoptr i64 %t6315 to ptr
  %t6317 = call fastcc i64%t6316(i64 %t6312, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6318 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t6318)
  %t6319 = and i64 %t6318, -8
  %t6320 = inttoptr i64 %t6319 to ptr
  %t6321 = load i64, ptr %t6320
  %t6322 = inttoptr i64 %t6321 to ptr
  %t6323 = call fastcc i64%t6322(i64 %t6318, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6324 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t6324)
  %t6325 = and i64 %t6324, -8
  %t6326 = inttoptr i64 %t6325 to ptr
  %t6327 = load i64, ptr %t6326
  %t6328 = inttoptr i64 %t6327 to ptr
  %t6329 = call fastcc i64%t6328(i64 %t6324, i64 1, i64 %t6323, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6330 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t6330)
  %t6331 = and i64 %t6330, -8
  %t6332 = inttoptr i64 %t6331 to ptr
  %t6333 = load i64, ptr %t6332
  %t6334 = inttoptr i64 %t6333 to ptr
  %t6335 = call fastcc i64%t6334(i64 %t6330, i64 8, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %t6329, i64 1, ptr null)
  %t6336 = call i64 @rt_make_record(i64 %t6317, i64 %t6335)
  ret i64 %t6336
}

define fastcc i64 @"emit.internal:code:%make-binary-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6340 = icmp eq i64 %argc, 4
  br i1 %t6340, label %argok2113, label %arityerr2112
arityerr2112:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.347)
  unreachable
argok2113:
  %t6341 = load i64, ptr @"emit.internal:%port-rtd"
  call void @rt_check_callable(i64 %t6341)
  %t6342 = and i64 %t6341, -8
  %t6343 = inttoptr i64 %t6342 to ptr
  %t6344 = load i64, ptr %t6343
  %t6345 = inttoptr i64 %t6344 to ptr
  %t6346 = call fastcc i64%t6345(i64 %t6341, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6347 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t6347)
  %t6348 = and i64 %t6347, -8
  %t6349 = inttoptr i64 %t6348 to ptr
  %t6350 = load i64, ptr %t6349
  %t6351 = inttoptr i64 %t6350 to ptr
  %t6352 = call fastcc i64%t6351(i64 %t6347, i64 8, i64 1, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 1, i64 1, i64 257, ptr null)
  %t6353 = call i64 @rt_make_record(i64 %t6346, i64 %t6352)
  ret i64 %t6353
}

define fastcc i64 @"emit.internal:code:%port-buf"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6357 = icmp eq i64 %argc, 1
  br i1 %t6357, label %argok2115, label %arityerr2114
arityerr2114:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.349)
  unreachable
argok2115:
  %t6358 = call i64 @rt_record_ref(i64 %a0, i64 16)
  ret i64 %t6358
}

define fastcc i64 @"emit.internal:code:%port-more"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6362 = icmp eq i64 %argc, 1
  br i1 %t6362, label %argok2117, label %arityerr2116
arityerr2116:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.351)
  unreachable
argok2117:
  %t6363 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t6364 = call i64 @rt_pair_p(i64 %t6363)
  %t6365 = icmp ne i64 %t6364, 1
  br i1 %t6365, label %then2118, label %else2119
then2118:
  %t6366 = call i64 @rt_car(i64 %t6363)
  ret i64 %t6366
else2119:
  ret i64 1
}

define fastcc i64 @"emit.internal:code_1514"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6370 = icmp eq i64 %argc, 0
  br i1 %t6370, label %argok2121, label %arityerr2120
arityerr2120:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.353)
  unreachable
argok2121:
  %t6371 = and i64 %self, -8
  %t6372 = inttoptr i64 %t6371 to ptr
  %t6373 = getelementptr i64, ptr %t6372, i64 1
  %t6374 = load i64, ptr %t6373
  %t6375 = call i64 @rt_record_ref(i64 %t6374, i64 16)
  %t6376 = and i64 %self, -8
  %t6377 = inttoptr i64 %t6376 to ptr
  %t6378 = getelementptr i64, ptr %t6377, i64 1
  %t6379 = load i64, ptr %t6378
  %t6380 = call i64 @rt_record_ref(i64 %t6379, i64 56)
  %t6381 = icmp ne i64 %t6380, 1
  br i1 %t6381, label %then2122, label %else2123
then2122:
  %t6382 = call i64 @rt_bytevector_length(i64 %t6375)
  br label %merge2124
else2123:
  %t6383 = call i64 @rt_string_length(i64 %t6375)
  br label %merge2124
merge2124:
  %t6384 = phi i64 [ %t6382, %then2122 ], [ %t6383, %else2123 ]
  %t6385 = and i64 %self, -8
  %t6386 = inttoptr i64 %t6385 to ptr
  %t6387 = getelementptr i64, ptr %t6386, i64 2
  %t6388 = load i64, ptr %t6387
  %t6389 = or i64 %t6388, %t6384
  %t6390 = and i64 %t6389, 7
  %t6391 = icmp eq i64 %t6390, 0
  br i1 %t6391, label %fixfast2125, label %fixslow2126
fixfast2125:
  %t6392 = icmp slt i64 %t6388, %t6384
  %t6393 = select i1 %t6392, i64 257, i64 1
  br label %fixmerge2127
fixslow2126:
  %t6394 = call i64 @rt_lt(i64 %t6388, i64 %t6384)
  br label %fixmerge2127
fixmerge2127:
  %t6395 = phi i64 [ %t6393, %fixfast2125 ], [ %t6394, %fixslow2126 ]
  %t6396 = icmp ne i64 %t6395, 1
  br i1 %t6396, label %then2128, label %else2129
then2128:
  ret i64 %t6375
else2129:
  %t6397 = and i64 %self, -8
  %t6398 = inttoptr i64 %t6397 to ptr
  %t6399 = getelementptr i64, ptr %t6398, i64 3
  %t6400 = load i64, ptr %t6399
  %t6401 = call i64 @rt_input_refill(i64 %t6400)
  %t6402 = icmp ne i64 %t6401, 1
  br i1 %t6402, label %then2130, label %else2131
then2130:
  %t6403 = and i64 %self, -8
  %t6404 = inttoptr i64 %t6403 to ptr
  %t6405 = getelementptr i64, ptr %t6404, i64 1
  %t6406 = load i64, ptr %t6405
  %t6407 = call i64 @rt_record_set(i64 %t6406, i64 16, i64 %t6401)
  %t6408 = musttail call fastcc i64 @"emit.internal:code_1514"(i64 %self, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6408
else2131:
  ret i64 1
}

define fastcc i64 @"emit.internal:code_1512"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6409 = icmp eq i64 %argc, 1
  br i1 %t6409, label %argok2133, label %arityerr2132
arityerr2132:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok2133:
  %t6410 = call ptr @rt_alloc_words(i64 5)
  %t6411 = ptrtoint ptr %t6410 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1514" to i64), ptr %t6410
  %t6412 = or i64 %t6411, 4
  %t6413 = and i64 %self, -8
  %t6414 = inttoptr i64 %t6413 to ptr
  %t6415 = getelementptr i64, ptr %t6414, i64 1
  %t6416 = load i64, ptr %t6415
  %t6417 = getelementptr i64, ptr %t6410, i64 1
  store i64 %t6416, ptr %t6417
  %t6418 = getelementptr i64, ptr %t6410, i64 2
  store i64 %a0, ptr %t6418
  %t6419 = and i64 %self, -8
  %t6420 = inttoptr i64 %t6419 to ptr
  %t6421 = getelementptr i64, ptr %t6420, i64 2
  %t6422 = load i64, ptr %t6421
  %t6423 = getelementptr i64, ptr %t6410, i64 3
  store i64 %t6422, ptr %t6423
  %t6424 = getelementptr i64, ptr %t6410, i64 4
  store i64 %t6412, ptr %t6424
  %t6425 = musttail call fastcc i64 @"emit.internal:code_1514"(i64 %t6412, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6425
}

define fastcc i64 @"emit.internal:code:%file-source"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6426 = icmp eq i64 %argc, 2
  br i1 %t6426, label %argok2135, label %arityerr2134
arityerr2134:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.355)
  unreachable
argok2135:
  %t6427 = call ptr @rt_alloc_words(i64 3)
  %t6428 = ptrtoint ptr %t6427 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1512" to i64), ptr %t6427
  %t6429 = getelementptr i64, ptr %t6427, i64 1
  store i64 %a0, ptr %t6429
  %t6430 = getelementptr i64, ptr %t6427, i64 2
  store i64 %a1, ptr %t6430
  %t6431 = or i64 %t6428, 4
  ret i64 %t6431
}

define fastcc i64 @"emit.internal:code:%port-compact!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6435 = icmp eq i64 %argc, 1
  br i1 %t6435, label %argok2137, label %arityerr2136
arityerr2136:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.357)
  unreachable
argok2137:
  %t6436 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t6437 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t6438 = call i64 @rt_pair_p(i64 %t6437)
  %t6439 = icmp ne i64 %t6438, 1
  br i1 %t6439, label %then2138, label %else2139
then2138:
  %t6440 = or i64 32768, %t6436
  %t6441 = and i64 %t6440, 7
  %t6442 = icmp eq i64 %t6441, 0
  br i1 %t6442, label %fixfast2141, label %fixslow2142
fixfast2141:
  %t6443 = icmp slt i64 32768, %t6436
  %t6444 = select i1 %t6443, i64 257, i64 1
  br label %fixmerge2143
fixslow2142:
  %t6445 = call i64 @rt_lt(i64 32768, i64 %t6436)
  br label %fixmerge2143
fixmerge2143:
  %t6446 = phi i64 [ %t6444, %fixfast2141 ], [ %t6445, %fixslow2142 ]
  %t6447 = icmp ne i64 %t6446, 1
  br i1 %t6447, label %then2144, label %else2145
then2144:
  br label %merge2146
else2145:
  %t6448 = or i64 32768, %t6436
  %t6449 = and i64 %t6448, 7
  %t6450 = icmp eq i64 %t6449, 0
  br i1 %t6450, label %fixfast2147, label %fixslow2148
fixfast2147:
  %t6451 = icmp eq i64 32768, %t6436
  %t6452 = select i1 %t6451, i64 257, i64 1
  br label %fixmerge2149
fixslow2148:
  %t6453 = call i64 @rt_num_eq(i64 32768, i64 %t6436)
  br label %fixmerge2149
fixmerge2149:
  %t6454 = phi i64 [ %t6452, %fixfast2147 ], [ %t6453, %fixslow2148 ]
  br label %merge2146
merge2146:
  %t6455 = phi i64 [ 257, %then2144 ], [ %t6454, %fixmerge2149 ]
  br label %merge2140
else2139:
  br label %merge2140
merge2140:
  %t6456 = phi i64 [ %t6455, %merge2146 ], [ 1, %else2139 ]
  %t6457 = icmp ne i64 %t6456, 1
  br i1 %t6457, label %then2150, label %else2151
then2150:
  %t6458 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t6459 = call i64 @rt_string_length(i64 %t6458)
  %t6460 = or i64 %t6459, %t6436
  %t6461 = and i64 %t6460, 7
  %t6462 = icmp eq i64 %t6461, 0
  br i1 %t6462, label %fixfast2152, label %fixslow2153
fixfast2152:
  %t6463 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6459, i64 %t6436)
  %t6464 = extractvalue {i64, i1} %t6463, 0
  %t6465 = extractvalue {i64, i1} %t6463, 1
  br i1 %t6465, label %fixslow2153, label %fixmerge2154
fixslow2153:
  %t6466 = call i64 @rt_sub(i64 %t6459, i64 %t6436)
  br label %fixmerge2154
fixmerge2154:
  %t6467 = phi i64 [ %t6464, %fixfast2152 ], [ %t6466, %fixslow2153 ]
  %t6468 = or i64 64, %t6467
  %t6469 = and i64 %t6468, 7
  %t6470 = icmp eq i64 %t6469, 0
  br i1 %t6470, label %fixfast2155, label %fixslow2156
fixfast2155:
  %t6471 = ashr i64 64, 3
  %t6472 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t6471, i64 %t6467)
  %t6473 = extractvalue {i64, i1} %t6472, 0
  %t6474 = extractvalue {i64, i1} %t6472, 1
  br i1 %t6474, label %fixslow2156, label %fixmerge2157
fixslow2156:
  %t6475 = call i64 @rt_mul(i64 64, i64 %t6467)
  br label %fixmerge2157
fixmerge2157:
  %t6476 = phi i64 [ %t6473, %fixfast2155 ], [ %t6475, %fixslow2156 ]
  %t6477 = or i64 %t6476, %t6459
  %t6478 = and i64 %t6477, 7
  %t6479 = icmp eq i64 %t6478, 0
  br i1 %t6479, label %fixfast2158, label %fixslow2159
fixfast2158:
  %t6480 = icmp slt i64 %t6476, %t6459
  %t6481 = select i1 %t6480, i64 257, i64 1
  br label %fixmerge2160
fixslow2159:
  %t6482 = call i64 @rt_lt(i64 %t6476, i64 %t6459)
  br label %fixmerge2160
fixmerge2160:
  %t6483 = phi i64 [ %t6481, %fixfast2158 ], [ %t6482, %fixslow2159 ]
  %t6484 = icmp ne i64 %t6483, 1
  br i1 %t6484, label %then2161, label %else2162
then2161:
  br label %merge2163
else2162:
  %t6485 = or i64 %t6476, %t6459
  %t6486 = and i64 %t6485, 7
  %t6487 = icmp eq i64 %t6486, 0
  br i1 %t6487, label %fixfast2164, label %fixslow2165
fixfast2164:
  %t6488 = icmp eq i64 %t6476, %t6459
  %t6489 = select i1 %t6488, i64 257, i64 1
  br label %fixmerge2166
fixslow2165:
  %t6490 = call i64 @rt_num_eq(i64 %t6476, i64 %t6459)
  br label %fixmerge2166
fixmerge2166:
  %t6491 = phi i64 [ %t6489, %fixfast2164 ], [ %t6490, %fixslow2165 ]
  br label %merge2163
merge2163:
  %t6492 = phi i64 [ 257, %then2161 ], [ %t6491, %fixmerge2166 ]
  %t6493 = icmp ne i64 %t6492, 1
  br i1 %t6493, label %then2167, label %else2168
then2167:
  %t6494 = call i64 @rt_cdr(i64 %t6437)
  %t6495 = call i64 @rt_input_drop(i64 %t6494, i64 %t6436)
  %t6496 = call i64 @rt_record_set(i64 %a0, i64 16, i64 %t6495)
  %t6497 = call i64 @rt_record_set(i64 %a0, i64 24, i64 0)
  ret i64 %t6497
else2168:
  ret i64 17
else2151:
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
  %t143 = ptrtoint ptr @"clo.emit.internal:code:length" to i64
  %t144 = or i64 %t143, 4
  %t145 = call i64 @rt_root_slot(ptr @"emit.internal:length", i64 %t144)
  store i64 %t145, ptr @"emit.internal:length"
  ret i64 17
}

define i64 @"emit.internal:__init_15"() {
entry:
  %t157 = ptrtoint ptr @"clo.emit.internal:code:reverse" to i64
  %t158 = or i64 %t157, 4
  %t159 = call i64 @rt_root_slot(ptr @"emit.internal:reverse", i64 %t158)
  store i64 %t159, ptr @"emit.internal:reverse"
  ret i64 17
}

define i64 @"emit.internal:__init_16"() {
entry:
  %t186 = ptrtoint ptr @"clo.emit.internal:code:filter" to i64
  %t187 = or i64 %t186, 4
  %t188 = call i64 @rt_root_slot(ptr @"emit.internal:filter", i64 %t187)
  store i64 %t188, ptr @"emit.internal:filter"
  ret i64 17
}

define i64 @"emit.internal:__init_17"() {
entry:
  %t205 = ptrtoint ptr @"clo.emit.internal:code:fold-right" to i64
  %t206 = or i64 %t205, 4
  %t207 = call i64 @rt_root_slot(ptr @"emit.internal:fold-right", i64 %t206)
  store i64 %t207, ptr @"emit.internal:fold-right"
  ret i64 17
}

define i64 @"emit.internal:__init_18"() {
entry:
  %t216 = ptrtoint ptr @"clo.emit.internal:code:cadddr" to i64
  %t217 = or i64 %t216, 4
  %t218 = call i64 @rt_root_slot(ptr @"emit.internal:cadddr", i64 %t217)
  store i64 %t218, ptr @"emit.internal:cadddr"
  ret i64 17
}

define i64 @"emit.internal:__init_19"() {
entry:
  %t255 = ptrtoint ptr @"clo.emit.internal:code:iota" to i64
  %t256 = or i64 %t255, 4
  %t257 = call i64 @rt_root_slot(ptr @"emit.internal:iota", i64 %t256)
  store i64 %t257, ptr @"emit.internal:iota"
  ret i64 17
}

define i64 @"emit.internal:__init_20"() {
entry:
  %t260 = ptrtoint ptr @"clo.emit.internal:code:void" to i64
  %t261 = or i64 %t260, 4
  %t262 = call i64 @rt_root_slot(ptr @"emit.internal:void", i64 %t261)
  store i64 %t262, ptr @"emit.internal:void"
  ret i64 17
}

define i64 @"emit.internal:__init_21"() {
entry:
  %t351 = ptrtoint ptr @"clo.emit.internal:code:%digit-in-radix" to i64
  %t352 = or i64 %t351, 4
  %t353 = call i64 @rt_root_slot(ptr @"emit.internal:%digit-in-radix", i64 %t352)
  store i64 %t353, ptr @"emit.internal:%digit-in-radix"
  ret i64 17
}

define i64 @"emit.internal:__init_22"() {
entry:
  %t402 = ptrtoint ptr @"clo.emit.internal:code:%radix-digits" to i64
  %t403 = or i64 %t402, 4
  %t404 = call i64 @rt_root_slot(ptr @"emit.internal:%radix-digits", i64 %t403)
  store i64 %t404, ptr @"emit.internal:%radix-digits"
  ret i64 17
}

define i64 @"emit.internal:__init_23"() {
entry:
  %t471 = ptrtoint ptr @"clo.emit.internal:code:%string->int" to i64
  %t472 = or i64 %t471, 4
  %t473 = call i64 @rt_root_slot(ptr @"emit.internal:%string->int", i64 %t472)
  store i64 %t473, ptr @"emit.internal:%string->int"
  ret i64 17
}

define i64 @"emit.internal:__init_24"() {
entry:
  %t474 = call i64 @rt_root_slot(ptr @"emit.internal:*winds*", i64 2)
  store i64 %t474, ptr @"emit.internal:*winds*"
  ret i64 17
}

define i64 @"emit.internal:__init_25"() {
entry:
  %t499 = ptrtoint ptr @"clo.emit.internal:code:%unwind-to" to i64
  %t500 = or i64 %t499, 4
  %t501 = call i64 @rt_root_slot(ptr @"emit.internal:%unwind-to", i64 %t500)
  store i64 %t501, ptr @"emit.internal:%unwind-to"
  ret i64 17
}

define i64 @"emit.internal:__init_26"() {
entry:
  %t509 = ptrtoint ptr @"clo.emit.internal:code:unwind-all!" to i64
  %t510 = or i64 %t509, 4
  %t511 = call i64 @rt_root_slot(ptr @"emit.internal:unwind-all!", i64 %t510)
  store i64 %t511, ptr @"emit.internal:unwind-all!"
  ret i64 17
}

define i64 @"emit.internal:__init_27"() {
entry:
  %t622 = ptrtoint ptr @"clo.emit.internal:code:dynamic-wind" to i64
  %t623 = or i64 %t622, 4
  %t624 = call i64 @rt_root_slot(ptr @"emit.internal:dynamic-wind", i64 %t623)
  store i64 %t624, ptr @"emit.internal:dynamic-wind"
  ret i64 17
}

define i64 @"emit.internal:__init_28"() {
entry:
  %t662 = ptrtoint ptr @"clo.emit.internal:code:list->vector" to i64
  %t663 = or i64 %t662, 4
  %t664 = call i64 @rt_root_slot(ptr @"emit.internal:list->vector", i64 %t663)
  store i64 %t664, ptr @"emit.internal:list->vector"
  ret i64 17
}

define i64 @"emit.internal:__init_29"() {
entry:
  %t702 = ptrtoint ptr @"clo.emit.internal:code:list->bytevector" to i64
  %t703 = or i64 %t702, 4
  %t704 = call i64 @rt_root_slot(ptr @"emit.internal:list->bytevector", i64 %t703)
  store i64 %t704, ptr @"emit.internal:list->bytevector"
  ret i64 17
}

define i64 @"emit.internal:__init_30"() {
entry:
  %t731 = ptrtoint ptr @"clo.emit.internal:code:values" to i64
  %t732 = or i64 %t731, 4
  %t733 = call i64 @rt_root_slot(ptr @"emit.internal:values", i64 %t732)
  store i64 %t733, ptr @"emit.internal:values"
  ret i64 17
}

define i64 @"emit.internal:__init_31"() {
entry:
  %t775 = ptrtoint ptr @"clo.emit.internal:code:call-with-values" to i64
  %t776 = or i64 %t775, 4
  %t777 = call i64 @rt_root_slot(ptr @"emit.internal:call-with-values", i64 %t776)
  store i64 %t777, ptr @"emit.internal:call-with-values"
  ret i64 17
}

define i64 @"emit.internal:__init_32"() {
entry:
  %t827 = ptrtoint ptr @"clo.emit.internal:code:rd-ws?" to i64
  %t828 = or i64 %t827, 4
  %t829 = call i64 @rt_root_slot(ptr @"emit.internal:rd-ws?", i64 %t828)
  store i64 %t829, ptr @"emit.internal:rd-ws?"
  ret i64 17
}

define i64 @"emit.internal:__init_33"() {
entry:
  %t847 = ptrtoint ptr @"clo.emit.internal:code:rd-digit?" to i64
  %t848 = or i64 %t847, 4
  %t849 = call i64 @rt_root_slot(ptr @"emit.internal:rd-digit?", i64 %t848)
  store i64 %t849, ptr @"emit.internal:rd-digit?"
  ret i64 17
}

define i64 @"emit.internal:__init_34"() {
entry:
  %t906 = ptrtoint ptr @"clo.emit.internal:code:rd-delim?" to i64
  %t907 = or i64 %t906, 4
  %t908 = call i64 @rt_root_slot(ptr @"emit.internal:rd-delim?", i64 %t907)
  store i64 %t908, ptr @"emit.internal:rd-delim?"
  ret i64 17
}

define i64 @"emit.internal:__init_35"() {
entry:
  %t918 = ptrtoint ptr @"clo.emit.internal:code:rd-fail-code" to i64
  %t919 = or i64 %t918, 4
  %t920 = call i64 @rt_root_slot(ptr @"emit.internal:rd-fail-code", i64 %t919)
  store i64 %t920, ptr @"emit.internal:rd-fail-code"
  ret i64 17
}

define i64 @"emit.internal:__init_36"() {
entry:
  %t929 = ptrtoint ptr @"clo.emit.internal:code:rd-fail?" to i64
  %t930 = or i64 %t929, 4
  %t931 = call i64 @rt_root_slot(ptr @"emit.internal:rd-fail?", i64 %t930)
  store i64 %t931, ptr @"emit.internal:rd-fail?"
  ret i64 17
}

define i64 @"emit.internal:__init_37"() {
entry:
  %t949 = ptrtoint ptr @"clo.emit.internal:code:rd-fail-pos" to i64
  %t950 = or i64 %t949, 4
  %t951 = call i64 @rt_root_slot(ptr @"emit.internal:rd-fail-pos", i64 %t950)
  store i64 %t951, ptr @"emit.internal:rd-fail-pos"
  ret i64 17
}

define i64 @"emit.internal:__init_38"() {
entry:
  %t960 = ptrtoint ptr @"clo.emit.internal:code:rd-fail" to i64
  %t961 = or i64 %t960, 4
  %t962 = call i64 @rt_root_slot(ptr @"emit.internal:rd-fail", i64 %t961)
  store i64 %t962, ptr @"emit.internal:rd-fail"
  ret i64 17
}

define i64 @"emit.internal:__init_39"() {
entry:
  %t963 = call i64 @rt_root_slot(ptr @"emit.internal:rd-more", i64 1)
  store i64 %t963, ptr @"emit.internal:rd-more"
  ret i64 17
}

define i64 @"emit.internal:__init_40"() {
entry:
  %t966 = ptrtoint ptr @"clo.emit.internal:code:rd-set-more!" to i64
  %t967 = or i64 %t966, 4
  %t968 = call i64 @rt_root_slot(ptr @"emit.internal:rd-set-more!", i64 %t967)
  store i64 %t968, ptr @"emit.internal:rd-set-more!"
  ret i64 17
}

define i64 @"emit.internal:__init_41"() {
entry:
  %t978 = ptrtoint ptr @"clo.emit.internal:code:rd-refill" to i64
  %t979 = or i64 %t978, 4
  %t980 = call i64 @rt_root_slot(ptr @"emit.internal:rd-refill", i64 %t979)
  store i64 %t980, ptr @"emit.internal:rd-refill"
  ret i64 17
}

define i64 @"emit.internal:__init_42"() {
entry:
  %t1004 = ptrtoint ptr @"clo.emit.internal:code:rd-view-past" to i64
  %t1005 = or i64 %t1004, 4
  %t1006 = call i64 @rt_root_slot(ptr @"emit.internal:rd-view-past", i64 %t1005)
  store i64 %t1006, ptr @"emit.internal:rd-view-past"
  ret i64 17
}

define i64 @"emit.internal:__init_43"() {
entry:
  %t1033 = ptrtoint ptr @"clo.emit.internal:code:rd-latest" to i64
  %t1034 = or i64 %t1033, 4
  %t1035 = call i64 @rt_root_slot(ptr @"emit.internal:rd-latest", i64 %t1034)
  store i64 %t1035, ptr @"emit.internal:rd-latest"
  ret i64 17
}

define i64 @"emit.internal:__init_44"() {
entry:
  %t1073 = ptrtoint ptr @"clo.emit.internal:code:rd-state" to i64
  %t1074 = or i64 %t1073, 4
  %t1075 = call i64 @rt_root_slot(ptr @"emit.internal:rd-state", i64 %t1074)
  store i64 %t1075, ptr @"emit.internal:rd-state"
  ret i64 17
}

define i64 @"emit.internal:__init_45"() {
entry:
  %t1101 = ptrtoint ptr @"clo.emit.internal:code:rd-state-from-cell" to i64
  %t1102 = or i64 %t1101, 4
  %t1103 = call i64 @rt_root_slot(ptr @"emit.internal:rd-state-from-cell", i64 %t1102)
  store i64 %t1103, ptr @"emit.internal:rd-state-from-cell"
  ret i64 17
}

define i64 @"emit.internal:__init_46"() {
entry:
  %t1112 = ptrtoint ptr @"clo.emit.internal:code:rd-state-child" to i64
  %t1113 = or i64 %t1112, 4
  %t1114 = call i64 @rt_root_slot(ptr @"emit.internal:rd-state-child", i64 %t1113)
  store i64 %t1114, ptr @"emit.internal:rd-state-child"
  ret i64 17
}

define i64 @"emit.internal:__init_47"() {
entry:
  %t1118 = ptrtoint ptr @"clo.emit.internal:code:rd-fold?" to i64
  %t1119 = or i64 %t1118, 4
  %t1120 = call i64 @rt_root_slot(ptr @"emit.internal:rd-fold?", i64 %t1119)
  store i64 %t1120, ptr @"emit.internal:rd-fold?"
  ret i64 17
}

define i64 @"emit.internal:__init_48"() {
entry:
  %t1124 = ptrtoint ptr @"clo.emit.internal:code:rd-set-fold!" to i64
  %t1125 = or i64 %t1124, 4
  %t1126 = call i64 @rt_root_slot(ptr @"emit.internal:rd-set-fold!", i64 %t1125)
  store i64 %t1126, ptr @"emit.internal:rd-set-fold!"
  ret i64 17
}

define i64 @"emit.internal:__init_49"() {
entry:
  %t1216 = ptrtoint ptr @"clo.emit.internal:code:rd-match-at?" to i64
  %t1217 = or i64 %t1216, 4
  %t1218 = call i64 @rt_root_slot(ptr @"emit.internal:rd-match-at?", i64 %t1217)
  store i64 %t1218, ptr @"emit.internal:rd-match-at?"
  ret i64 17
}

define i64 @"emit.internal:__init_50"() {
entry:
  %t1253 = ptrtoint ptr @"clo.emit.internal:code:rd-directive-end" to i64
  %t1254 = or i64 %t1253, 4
  %t1255 = call i64 @rt_root_slot(ptr @"emit.internal:rd-directive-end", i64 %t1254)
  store i64 %t1255, ptr @"emit.internal:rd-directive-end"
  ret i64 17
}

define i64 @"emit.internal:__init_51"() {
entry:
  %t1311 = ptrtoint ptr @"clo.emit.internal:code:rd-skip-line" to i64
  %t1312 = or i64 %t1311, 4
  %t1313 = call i64 @rt_root_slot(ptr @"emit.internal:rd-skip-line", i64 %t1312)
  store i64 %t1313, ptr @"emit.internal:rd-skip-line"
  ret i64 17
}

define i64 @"emit.internal:__init_52"() {
entry:
  %t1357 = ptrtoint ptr @"clo.emit.internal:code:rd-block-open?" to i64
  %t1358 = or i64 %t1357, 4
  %t1359 = call i64 @rt_root_slot(ptr @"emit.internal:rd-block-open?", i64 %t1358)
  store i64 %t1359, ptr @"emit.internal:rd-block-open?"
  ret i64 17
}

define i64 @"emit.internal:__init_53"() {
entry:
  %t1517 = ptrtoint ptr @"clo.emit.internal:code:rd-skip-block" to i64
  %t1518 = or i64 %t1517, 4
  %t1519 = call i64 @rt_root_slot(ptr @"emit.internal:rd-skip-block", i64 %t1518)
  store i64 %t1519, ptr @"emit.internal:rd-skip-block"
  ret i64 17
}

define i64 @"emit.internal:__init_54"() {
entry:
  %t1696 = ptrtoint ptr @"clo.emit.internal:code:rd-skip-ws" to i64
  %t1697 = or i64 %t1696, 4
  %t1698 = call i64 @rt_root_slot(ptr @"emit.internal:rd-skip-ws", i64 %t1697)
  store i64 %t1698, ptr @"emit.internal:rd-skip-ws"
  ret i64 17
}

define i64 @"emit.internal:__init_55"() {
entry:
  %t1744 = ptrtoint ptr @"clo.emit.internal:code:rd-token-end" to i64
  %t1745 = or i64 %t1744, 4
  %t1746 = call i64 @rt_root_slot(ptr @"emit.internal:rd-token-end", i64 %t1745)
  store i64 %t1746, ptr @"emit.internal:rd-token-end"
  ret i64 17
}

define i64 @"emit.internal:__init_56"() {
entry:
  %t1778 = ptrtoint ptr @"clo.emit.internal:code:rd-all-digits?" to i64
  %t1779 = or i64 %t1778, 4
  %t1780 = call i64 @rt_root_slot(ptr @"emit.internal:rd-all-digits?", i64 %t1779)
  store i64 %t1780, ptr @"emit.internal:rd-all-digits?"
  ret i64 17
}

define i64 @"emit.internal:__init_57"() {
entry:
  %t1838 = ptrtoint ptr @"clo.emit.internal:code:rd-numeric?" to i64
  %t1839 = or i64 %t1838, 4
  %t1840 = call i64 @rt_root_slot(ptr @"emit.internal:rd-numeric?", i64 %t1839)
  store i64 %t1840, ptr @"emit.internal:rd-numeric?"
  ret i64 17
}

define i64 @"emit.internal:__init_58"() {
entry:
  %t1891 = ptrtoint ptr @"clo.emit.internal:code:rd-digits" to i64
  %t1892 = or i64 %t1891, 4
  %t1893 = call i64 @rt_root_slot(ptr @"emit.internal:rd-digits", i64 %t1892)
  store i64 %t1893, ptr @"emit.internal:rd-digits"
  ret i64 17
}

define i64 @"emit.internal:__init_59"() {
entry:
  %t1944 = ptrtoint ptr @"clo.emit.internal:code:rd-digits-neg" to i64
  %t1945 = or i64 %t1944, 4
  %t1946 = call i64 @rt_root_slot(ptr @"emit.internal:rd-digits-neg", i64 %t1945)
  store i64 %t1946, ptr @"emit.internal:rd-digits-neg"
  ret i64 17
}

define i64 @"emit.internal:__init_60"() {
entry:
  %t1985 = ptrtoint ptr @"clo.emit.internal:code:rd-parse-int" to i64
  %t1986 = or i64 %t1985, 4
  %t1987 = call i64 @rt_root_slot(ptr @"emit.internal:rd-parse-int", i64 %t1986)
  store i64 %t1987, ptr @"emit.internal:rd-parse-int"
  ret i64 17
}

define i64 @"emit.internal:__init_61"() {
entry:
  %t1997 = ptrtoint ptr @"clo.emit.internal:code:rd-dotchar?" to i64
  %t1998 = or i64 %t1997, 4
  %t1999 = call i64 @rt_root_slot(ptr @"emit.internal:rd-dotchar?", i64 %t1998)
  store i64 %t1999, ptr @"emit.internal:rd-dotchar?"
  ret i64 17
}

define i64 @"emit.internal:__init_62"() {
entry:
  %t2017 = ptrtoint ptr @"clo.emit.internal:code:rd-exp-char?" to i64
  %t2018 = or i64 %t2017, 4
  %t2019 = call i64 @rt_root_slot(ptr @"emit.internal:rd-exp-char?", i64 %t2018)
  store i64 %t2019, ptr @"emit.internal:rd-exp-char?"
  ret i64 17
}

define i64 @"emit.internal:__init_63"() {
entry:
  %t2037 = ptrtoint ptr @"clo.emit.internal:code:rd-sign-char?" to i64
  %t2038 = or i64 %t2037, 4
  %t2039 = call i64 @rt_root_slot(ptr @"emit.internal:rd-sign-char?", i64 %t2038)
  store i64 %t2039, ptr @"emit.internal:rd-sign-char?"
  ret i64 17
}

define i64 @"emit.internal:__init_64"() {
entry:
  %t2072 = ptrtoint ptr @"clo.emit.internal:code:rd-scan-digits" to i64
  %t2073 = or i64 %t2072, 4
  %t2074 = call i64 @rt_root_slot(ptr @"emit.internal:rd-scan-digits", i64 %t2073)
  store i64 %t2074, ptr @"emit.internal:rd-scan-digits"
  ret i64 17
}

define i64 @"emit.internal:__init_65"() {
entry:
  %t2263 = ptrtoint ptr @"clo.emit.internal:code:rd-flonum?" to i64
  %t2264 = or i64 %t2263, 4
  %t2265 = call i64 @rt_root_slot(ptr @"emit.internal:rd-flonum?", i64 %t2264)
  store i64 %t2265, ptr @"emit.internal:rd-flonum?"
  ret i64 17
}

define i64 @"emit.internal:__init_66"() {
entry:
  %t2333 = ptrtoint ptr @"clo.emit.internal:code:rd-ci=?" to i64
  %t2334 = or i64 %t2333, 4
  %t2335 = call i64 @rt_root_slot(ptr @"emit.internal:rd-ci=?", i64 %t2334)
  store i64 %t2335, ptr @"emit.internal:rd-ci=?"
  ret i64 17
}

define i64 @"emit.internal:__init_67"() {
entry:
  %t2373 = ptrtoint ptr @"clo.emit.internal:code:rd-nonfinite" to i64
  %t2374 = or i64 %t2373, 4
  %t2375 = call i64 @rt_root_slot(ptr @"emit.internal:rd-nonfinite", i64 %t2374)
  store i64 %t2375, ptr @"emit.internal:rd-nonfinite"
  ret i64 17
}

define i64 @"emit.internal:__init_68"() {
entry:
  %t2446 = ptrtoint ptr @"clo.emit.internal:code:rd-radix-letter" to i64
  %t2447 = or i64 %t2446, 4
  %t2448 = call i64 @rt_root_slot(ptr @"emit.internal:rd-radix-letter", i64 %t2447)
  store i64 %t2448, ptr @"emit.internal:rd-radix-letter"
  ret i64 17
}

define i64 @"emit.internal:__init_69"() {
entry:
  %t2485 = ptrtoint ptr @"clo.emit.internal:code:rd-exactness-letter" to i64
  %t2486 = or i64 %t2485, 4
  %t2487 = call i64 @rt_root_slot(ptr @"emit.internal:rd-exactness-letter", i64 %t2486)
  store i64 %t2487, ptr @"emit.internal:rd-exactness-letter"
  ret i64 17
}

define i64 @"emit.internal:__init_70"() {
entry:
  %t2588 = ptrtoint ptr @"clo.emit.internal:code:rd-scan-prefixes" to i64
  %t2589 = or i64 %t2588, 4
  %t2590 = call i64 @rt_root_slot(ptr @"emit.internal:rd-scan-prefixes", i64 %t2589)
  store i64 %t2590, ptr @"emit.internal:rd-scan-prefixes"
  ret i64 17
}

define i64 @"emit.internal:__init_71"() {
entry:
  %t2623 = ptrtoint ptr @"clo.emit.internal:code:rd-radix-scan" to i64
  %t2624 = or i64 %t2623, 4
  %t2625 = call i64 @rt_root_slot(ptr @"emit.internal:rd-radix-scan", i64 %t2624)
  store i64 %t2625, ptr @"emit.internal:rd-radix-scan"
  ret i64 17
}

define i64 @"emit.internal:__init_72"() {
entry:
  %t2722 = ptrtoint ptr @"clo.emit.internal:code:rd-rational-body?" to i64
  %t2723 = or i64 %t2722, 4
  %t2724 = call i64 @rt_root_slot(ptr @"emit.internal:rd-rational-body?", i64 %t2723)
  store i64 %t2724, ptr @"emit.internal:rd-rational-body?"
  ret i64 17
}

define i64 @"emit.internal:__init_73"() {
entry:
  %t2753 = ptrtoint ptr @"clo.emit.internal:code:rd-exactness-apply" to i64
  %t2754 = or i64 %t2753, 4
  %t2755 = call i64 @rt_root_slot(ptr @"emit.internal:rd-exactness-apply", i64 %t2754)
  store i64 %t2755, ptr @"emit.internal:rd-exactness-apply"
  ret i64 17
}

define i64 @"emit.internal:__init_74"() {
entry:
  %t2847 = ptrtoint ptr @"clo.emit.internal:code:rd-body-number" to i64
  %t2848 = or i64 %t2847, 4
  %t2849 = call i64 @rt_root_slot(ptr @"emit.internal:rd-body-number", i64 %t2848)
  store i64 %t2849, ptr @"emit.internal:rd-body-number"
  ret i64 17
}

define i64 @"emit.internal:__init_75"() {
entry:
  %t2981 = ptrtoint ptr @"clo.emit.internal:code:rd-number" to i64
  %t2982 = or i64 %t2981, 4
  %t2983 = call i64 @rt_root_slot(ptr @"emit.internal:rd-number", i64 %t2982)
  store i64 %t2983, ptr @"emit.internal:rd-number"
  ret i64 17
}

define i64 @"emit.internal:__init_76"() {
entry:
  %t3016 = ptrtoint ptr @"clo.emit.internal:code:rd-number-start?" to i64
  %t3017 = or i64 %t3016, 4
  %t3018 = call i64 @rt_root_slot(ptr @"emit.internal:rd-number-start?", i64 %t3017)
  store i64 %t3018, ptr @"emit.internal:rd-number-start?"
  ret i64 17
}

define i64 @"emit.internal:__init_77"() {
entry:
  %t3031 = ptrtoint ptr @"clo.emit.internal:code:rd-number-reason?" to i64
  %t3032 = or i64 %t3031, 4
  %t3033 = call i64 @rt_root_slot(ptr @"emit.internal:rd-number-reason?", i64 %t3032)
  store i64 %t3033, ptr @"emit.internal:rd-number-reason?"
  ret i64 17
}

define i64 @"emit.internal:__init_78"() {
entry:
  %t3062 = ptrtoint ptr @"clo.emit.internal:code:rd-fold-char" to i64
  %t3063 = or i64 %t3062, 4
  %t3064 = call i64 @rt_root_slot(ptr @"emit.internal:rd-fold-char", i64 %t3063)
  store i64 %t3064, ptr @"emit.internal:rd-fold-char"
  ret i64 17
}

define i64 @"emit.internal:__init_79"() {
entry:
  %t3115 = ptrtoint ptr @"clo.emit.internal:code:rd-fold-token" to i64
  %t3116 = or i64 %t3115, 4
  %t3117 = call i64 @rt_root_slot(ptr @"emit.internal:rd-fold-token", i64 %t3116)
  store i64 %t3117, ptr @"emit.internal:rd-fold-token"
  ret i64 17
}

define i64 @"emit.internal:__init_80"() {
entry:
  %t3192 = ptrtoint ptr @"clo.emit.internal:code:rd-atom" to i64
  %t3193 = or i64 %t3192, 4
  %t3194 = call i64 @rt_root_slot(ptr @"emit.internal:rd-atom", i64 %t3193)
  store i64 %t3194, ptr @"emit.internal:rd-atom"
  ret i64 17
}

define i64 @"emit.internal:__init_81"() {
entry:
  %t3245 = ptrtoint ptr @"clo.emit.internal:code:rd-token-at" to i64
  %t3246 = or i64 %t3245, 4
  %t3247 = call i64 @rt_root_slot(ptr @"emit.internal:rd-token-at", i64 %t3246)
  store i64 %t3247, ptr @"emit.internal:rd-token-at"
  ret i64 17
}

define i64 @"emit.internal:__init_82"() {
entry:
  %t3325 = ptrtoint ptr @"clo.emit.internal:code:rd-hex-digit" to i64
  %t3326 = or i64 %t3325, 4
  %t3327 = call i64 @rt_root_slot(ptr @"emit.internal:rd-hex-digit", i64 %t3326)
  store i64 %t3327, ptr @"emit.internal:rd-hex-digit"
  ret i64 17
}

define i64 @"emit.internal:__init_83"() {
entry:
  %t3381 = ptrtoint ptr @"clo.emit.internal:code:rd-hex-digit?" to i64
  %t3382 = or i64 %t3381, 4
  %t3383 = call i64 @rt_root_slot(ptr @"emit.internal:rd-hex-digit?", i64 %t3382)
  store i64 %t3383, ptr @"emit.internal:rd-hex-digit?"
  ret i64 17
}

define i64 @"emit.internal:__init_84"() {
entry:
  %t3465 = ptrtoint ptr @"clo.emit.internal:code:rd-hex" to i64
  %t3466 = or i64 %t3465, 4
  %t3467 = call i64 @rt_root_slot(ptr @"emit.internal:rd-hex", i64 %t3466)
  store i64 %t3467, ptr @"emit.internal:rd-hex"
  ret i64 17
}

define i64 @"emit.internal:__init_85"() {
entry:
  %t3515 = ptrtoint ptr @"clo.emit.internal:code:rd-str-esc" to i64
  %t3516 = or i64 %t3515, 4
  %t3517 = call i64 @rt_root_slot(ptr @"emit.internal:rd-str-esc", i64 %t3516)
  store i64 %t3517, ptr @"emit.internal:rd-str-esc"
  ret i64 17
}

define i64 @"emit.internal:__init_86"() {
entry:
  %t3574 = ptrtoint ptr @"clo.emit.internal:code:rd-intraline" to i64
  %t3575 = or i64 %t3574, 4
  %t3576 = call i64 @rt_root_slot(ptr @"emit.internal:rd-intraline", i64 %t3575)
  store i64 %t3576, ptr @"emit.internal:rd-intraline"
  ret i64 17
}

define i64 @"emit.internal:__init_87"() {
entry:
  %t3687 = ptrtoint ptr @"clo.emit.internal:code:rd-line-continuation" to i64
  %t3688 = or i64 %t3687, 4
  %t3689 = call i64 @rt_root_slot(ptr @"emit.internal:rd-line-continuation", i64 %t3688)
  store i64 %t3689, ptr @"emit.internal:rd-line-continuation"
  ret i64 17
}

define i64 @"emit.internal:__init_88"() {
entry:
  %t3873 = ptrtoint ptr @"clo.emit.internal:code:rd-string" to i64
  %t3874 = or i64 %t3873, 4
  %t3875 = call i64 @rt_root_slot(ptr @"emit.internal:rd-string", i64 %t3874)
  store i64 %t3875, ptr @"emit.internal:rd-string"
  ret i64 17
}

define i64 @"emit.internal:__init_89"() {
entry:
  %t3904 = ptrtoint ptr @"clo.emit.internal:code:rd-label-find" to i64
  %t3905 = or i64 %t3904, 4
  %t3906 = call i64 @rt_root_slot(ptr @"emit.internal:rd-label-find", i64 %t3905)
  store i64 %t3906, ptr @"emit.internal:rd-label-find"
  ret i64 17
}

define i64 @"emit.internal:__init_90"() {
entry:
  %t3928 = ptrtoint ptr @"clo.emit.internal:code:rd-label-add!" to i64
  %t3929 = or i64 %t3928, 4
  %t3930 = call i64 @rt_root_slot(ptr @"emit.internal:rd-label-add!", i64 %t3929)
  store i64 %t3930, ptr @"emit.internal:rd-label-add!"
  ret i64 17
}

define i64 @"emit.internal:__init_91"() {
entry:
  %t3945 = ptrtoint ptr @"clo.emit.internal:code:rd-placeholder" to i64
  %t3946 = or i64 %t3945, 4
  %t3947 = call i64 @rt_root_slot(ptr @"emit.internal:rd-placeholder", i64 %t3946)
  store i64 %t3947, ptr @"emit.internal:rd-placeholder"
  ret i64 17
}

define i64 @"emit.internal:__init_92"() {
entry:
  %t3963 = ptrtoint ptr @"clo.emit.internal:code:rd-placeholder?" to i64
  %t3964 = or i64 %t3963, 4
  %t3965 = call i64 @rt_root_slot(ptr @"emit.internal:rd-placeholder?", i64 %t3964)
  store i64 %t3965, ptr @"emit.internal:rd-placeholder?"
  ret i64 17
}

define i64 @"emit.internal:__init_93"() {
entry:
  %t3968 = ptrtoint ptr @"clo.emit.internal:code:rd-placeholder-entry" to i64
  %t3969 = or i64 %t3968, 4
  %t3970 = call i64 @rt_root_slot(ptr @"emit.internal:rd-placeholder-entry", i64 %t3969)
  store i64 %t3970, ptr @"emit.internal:rd-placeholder-entry"
  ret i64 17
}

define i64 @"emit.internal:__init_94"() {
entry:
  %t3984 = ptrtoint ptr @"clo.emit.internal:code:rd-seen?" to i64
  %t3985 = or i64 %t3984, 4
  %t3986 = call i64 @rt_root_slot(ptr @"emit.internal:rd-seen?", i64 %t3985)
  store i64 %t3986, ptr @"emit.internal:rd-seen?"
  ret i64 17
}

define i64 @"emit.internal:__init_95"() {
entry:
  %t4032 = ptrtoint ptr @"clo.emit.internal:code:rd-label-scan" to i64
  %t4033 = or i64 %t4032, 4
  %t4034 = call i64 @rt_root_slot(ptr @"emit.internal:rd-label-scan", i64 %t4033)
  store i64 %t4034, ptr @"emit.internal:rd-label-scan"
  ret i64 17
}

define i64 @"emit.internal:__init_96"() {
entry:
  %t4153 = ptrtoint ptr @"clo.emit.internal:code:rd-resolve" to i64
  %t4154 = or i64 %t4153, 4
  %t4155 = call i64 @rt_root_slot(ptr @"emit.internal:rd-resolve", i64 %t4154)
  store i64 %t4155, ptr @"emit.internal:rd-resolve"
  ret i64 17
}

define i64 @"emit.internal:__init_97"() {
entry:
  %t4178 = ptrtoint ptr @"clo.emit.internal:code:rd-finish" to i64
  %t4179 = or i64 %t4178, 4
  %t4180 = call i64 @rt_root_slot(ptr @"emit.internal:rd-finish", i64 %t4179)
  store i64 %t4180, ptr @"emit.internal:rd-finish"
  ret i64 17
}

define i64 @"emit.internal:__init_98"() {
entry:
  %t4461 = ptrtoint ptr @"clo.emit.internal:code:rd-label" to i64
  %t4462 = or i64 %t4461, 4
  %t4463 = call i64 @rt_root_slot(ptr @"emit.internal:rd-label", i64 %t4462)
  store i64 %t4463, ptr @"emit.internal:rd-label"
  ret i64 17
}

define i64 @"emit.internal:__init_99"() {
entry:
  %t4902 = ptrtoint ptr @"clo.emit.internal:code:rd-hash" to i64
  %t4903 = or i64 %t4902, 4
  %t4904 = call i64 @rt_root_slot(ptr @"emit.internal:rd-hash", i64 %t4903)
  store i64 %t4904, ptr @"emit.internal:rd-hash"
  ret i64 17
}

define i64 @"emit.internal:__init_100"() {
entry:
  %t4971 = ptrtoint ptr @"clo.emit.internal:code:rd-char-name" to i64
  %t4972 = or i64 %t4971, 4
  %t4973 = call i64 @rt_root_slot(ptr @"emit.internal:rd-char-name", i64 %t4972)
  store i64 %t4973, ptr @"emit.internal:rd-char-name"
  ret i64 17
}

define i64 @"emit.internal:__init_101"() {
entry:
  %t5050 = ptrtoint ptr @"clo.emit.internal:code:rd-char-hex" to i64
  %t5051 = or i64 %t5050, 4
  %t5052 = call i64 @rt_root_slot(ptr @"emit.internal:rd-char-hex", i64 %t5051)
  store i64 %t5052, ptr @"emit.internal:rd-char-hex"
  ret i64 17
}

define i64 @"emit.internal:__init_102"() {
entry:
  %t5178 = ptrtoint ptr @"clo.emit.internal:code:rd-char" to i64
  %t5179 = or i64 %t5178, 4
  %t5180 = call i64 @rt_root_slot(ptr @"emit.internal:rd-char", i64 %t5179)
  store i64 %t5180, ptr @"emit.internal:rd-char"
  ret i64 17
}

define i64 @"emit.internal:__init_103"() {
entry:
  %t5345 = ptrtoint ptr @"clo.emit.internal:code:rd-bar" to i64
  %t5346 = or i64 %t5345, 4
  %t5347 = call i64 @rt_root_slot(ptr @"emit.internal:rd-bar", i64 %t5346)
  store i64 %t5347, ptr @"emit.internal:rd-bar"
  ret i64 17
}

define i64 @"emit.internal:__init_104"() {
entry:
  %t5382 = ptrtoint ptr @"clo.emit.internal:code:rd-quote" to i64
  %t5383 = or i64 %t5382, 4
  %t5384 = call i64 @rt_root_slot(ptr @"emit.internal:rd-quote", i64 %t5383)
  store i64 %t5384, ptr @"emit.internal:rd-quote"
  ret i64 17
}

define i64 @"emit.internal:__init_105"() {
entry:
  %t5419 = ptrtoint ptr @"clo.emit.internal:code:rd-quasi" to i64
  %t5420 = or i64 %t5419, 4
  %t5421 = call i64 @rt_root_slot(ptr @"emit.internal:rd-quasi", i64 %t5420)
  store i64 %t5421, ptr @"emit.internal:rd-quasi"
  ret i64 17
}

define i64 @"emit.internal:__init_106"() {
entry:
  %t5515 = ptrtoint ptr @"clo.emit.internal:code:rd-unquote" to i64
  %t5516 = or i64 %t5515, 4
  %t5517 = call i64 @rt_root_slot(ptr @"emit.internal:rd-unquote", i64 %t5516)
  store i64 %t5517, ptr @"emit.internal:rd-unquote"
  ret i64 17
}

define i64 @"emit.internal:__init_107"() {
entry:
  %t5558 = ptrtoint ptr @"clo.emit.internal:code:rd-dot?" to i64
  %t5559 = or i64 %t5558, 4
  %t5560 = call i64 @rt_root_slot(ptr @"emit.internal:rd-dot?", i64 %t5559)
  store i64 %t5560, ptr @"emit.internal:rd-dot?"
  ret i64 17
}

define i64 @"emit.internal:__init_108"() {
entry:
  %t5573 = ptrtoint ptr @"clo.emit.internal:code:rd-append-reverse" to i64
  %t5574 = or i64 %t5573, 4
  %t5575 = call i64 @rt_root_slot(ptr @"emit.internal:rd-append-reverse", i64 %t5574)
  store i64 %t5575, ptr @"emit.internal:rd-append-reverse"
  ret i64 17
}

define i64 @"emit.internal:__init_109"() {
entry:
  %t5619 = ptrtoint ptr @"clo.emit.internal:code:rd-datum-comment?" to i64
  %t5620 = or i64 %t5619, 4
  %t5621 = call i64 @rt_root_slot(ptr @"emit.internal:rd-datum-comment?", i64 %t5620)
  store i64 %t5621, ptr @"emit.internal:rd-datum-comment?"
  ret i64 17
}

define i64 @"emit.internal:__init_110"() {
entry:
  %t5845 = ptrtoint ptr @"clo.emit.internal:code:rd-list" to i64
  %t5846 = or i64 %t5845, 4
  %t5847 = call i64 @rt_root_slot(ptr @"emit.internal:rd-list", i64 %t5846)
  store i64 %t5847, ptr @"emit.internal:rd-list"
  ret i64 17
}

define i64 @"emit.internal:__init_111"() {
entry:
  %t6000 = ptrtoint ptr @"clo.emit.internal:code:rd-list-close" to i64
  %t6001 = or i64 %t6000, 4
  %t6002 = call i64 @rt_root_slot(ptr @"emit.internal:rd-list-close", i64 %t6001)
  store i64 %t6002, ptr @"emit.internal:rd-list-close"
  ret i64 17
}

define i64 @"emit.internal:__init_112"() {
entry:
  %t6295 = ptrtoint ptr @"clo.emit.internal:code:rd-datum" to i64
  %t6296 = or i64 %t6295, 4
  %t6297 = call i64 @rt_root_slot(ptr @"emit.internal:rd-datum", i64 %t6296)
  store i64 %t6297, ptr @"emit.internal:rd-datum"
  ret i64 17
}

define i64 @"emit.internal:__init_113"() {
entry:
  %t6298 = call i64 @rt_root_slot(ptr @"emit.internal:%port-rtd-cell", i64 1)
  store i64 %t6298, ptr @"emit.internal:%port-rtd-cell"
  ret i64 17
}

define i64 @"emit.internal:__init_114"() {
entry:
  %t6308 = ptrtoint ptr @"clo.emit.internal:code:%port-rtd" to i64
  %t6309 = or i64 %t6308, 4
  %t6310 = call i64 @rt_root_slot(ptr @"emit.internal:%port-rtd", i64 %t6309)
  store i64 %t6310, ptr @"emit.internal:%port-rtd"
  ret i64 17
}

define i64 @"emit.internal:__init_115"() {
entry:
  %t6337 = ptrtoint ptr @"clo.emit.internal:code:%make-port" to i64
  %t6338 = or i64 %t6337, 4
  %t6339 = call i64 @rt_root_slot(ptr @"emit.internal:%make-port", i64 %t6338)
  store i64 %t6339, ptr @"emit.internal:%make-port"
  ret i64 17
}

define i64 @"emit.internal:__init_116"() {
entry:
  %t6354 = ptrtoint ptr @"clo.emit.internal:code:%make-binary-port" to i64
  %t6355 = or i64 %t6354, 4
  %t6356 = call i64 @rt_root_slot(ptr @"emit.internal:%make-binary-port", i64 %t6355)
  store i64 %t6356, ptr @"emit.internal:%make-binary-port"
  ret i64 17
}

define i64 @"emit.internal:__init_117"() {
entry:
  %t6359 = ptrtoint ptr @"clo.emit.internal:code:%port-buf" to i64
  %t6360 = or i64 %t6359, 4
  %t6361 = call i64 @rt_root_slot(ptr @"emit.internal:%port-buf", i64 %t6360)
  store i64 %t6361, ptr @"emit.internal:%port-buf"
  ret i64 17
}

define i64 @"emit.internal:__init_118"() {
entry:
  %t6367 = ptrtoint ptr @"clo.emit.internal:code:%port-more" to i64
  %t6368 = or i64 %t6367, 4
  %t6369 = call i64 @rt_root_slot(ptr @"emit.internal:%port-more", i64 %t6368)
  store i64 %t6369, ptr @"emit.internal:%port-more"
  ret i64 17
}

define i64 @"emit.internal:__init_119"() {
entry:
  %t6432 = ptrtoint ptr @"clo.emit.internal:code:%file-source" to i64
  %t6433 = or i64 %t6432, 4
  %t6434 = call i64 @rt_root_slot(ptr @"emit.internal:%file-source", i64 %t6433)
  store i64 %t6434, ptr @"emit.internal:%file-source"
  ret i64 17
}

define i64 @"emit.internal:__init_120"() {
entry:
  %t6498 = ptrtoint ptr @"clo.emit.internal:code:%port-compact!" to i64
  %t6499 = or i64 %t6498, 4
  %t6500 = call i64 @rt_root_slot(ptr @"emit.internal:%port-compact!", i64 %t6499)
  store i64 %t6500, ptr @"emit.internal:%port-compact!"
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

