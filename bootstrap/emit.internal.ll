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
declare i64 @rt_flonum_lit(ptr)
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
@.str.proc.2 = private unnamed_addr constant [5 x i8] c"caar\00"
@.proc.3 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.2, ptr null, i64 0 }
@.str.proc.4 = private unnamed_addr constant [5 x i8] c"cadr\00"
@.proc.5 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.4, ptr null, i64 0 }
@.str.proc.6 = private unnamed_addr constant [5 x i8] c"cdar\00"
@.proc.7 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.6, ptr null, i64 0 }
@.str.proc.8 = private unnamed_addr constant [5 x i8] c"cddr\00"
@.proc.9 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.8, ptr null, i64 0 }
@.str.proc.10 = private unnamed_addr constant [6 x i8] c"caaar\00"
@.proc.11 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.10, ptr null, i64 0 }
@.str.proc.12 = private unnamed_addr constant [6 x i8] c"caadr\00"
@.proc.13 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.12, ptr null, i64 0 }
@.str.proc.14 = private unnamed_addr constant [6 x i8] c"cadar\00"
@.proc.15 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.14, ptr null, i64 0 }
@.str.proc.16 = private unnamed_addr constant [6 x i8] c"caddr\00"
@.proc.17 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.16, ptr null, i64 0 }
@.str.proc.18 = private unnamed_addr constant [6 x i8] c"cdaar\00"
@.proc.19 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.18, ptr null, i64 0 }
@.str.proc.20 = private unnamed_addr constant [6 x i8] c"cdadr\00"
@.proc.21 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.20, ptr null, i64 0 }
@.str.proc.22 = private unnamed_addr constant [6 x i8] c"cddar\00"
@.proc.23 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.22, ptr null, i64 0 }
@.str.proc.24 = private unnamed_addr constant [6 x i8] c"cdddr\00"
@.proc.25 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.24, ptr null, i64 0 }
@.str.proc.26 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.27 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.26, ptr null, i64 0 }
@.str.proc.28 = private unnamed_addr constant [7 x i8] c"length\00"
@.proc.29 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.28, ptr null, i64 0 }
@.str.proc.30 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.31 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.30, ptr null, i64 0 }
@.str.proc.32 = private unnamed_addr constant [8 x i8] c"reverse\00"
@.proc.33 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.32, ptr null, i64 0 }
@.str.proc.34 = private unnamed_addr constant [7 x i8] c"filter\00"
@.proc.35 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.34, ptr null, i64 0 }
@.str.proc.36 = private unnamed_addr constant [11 x i8] c"fold-right\00"
@.proc.37 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.36, ptr null, i64 0 }
@.str.proc.38 = private unnamed_addr constant [7 x i8] c"cadddr\00"
@.proc.39 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.38, ptr null, i64 0 }
@.str.proc.40 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.41 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.40, ptr null, i64 0 }
@.str.proc.42 = private unnamed_addr constant [5 x i8] c"iota\00"
@.proc.43 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.42, ptr null, i64 0 }
@.str.proc.44 = private unnamed_addr constant [5 x i8] c"void\00"
@.proc.45 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.44, ptr null, i64 0 }
@.str.proc.46 = private unnamed_addr constant [16 x i8] c"%digit-in-radix\00"
@.proc.47 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.46, ptr null, i64 0 }
@.str.proc.48 = private unnamed_addr constant [14 x i8] c"%radix-digits\00"
@.proc.49 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.48, ptr null, i64 0 }
@.str.proc.50 = private unnamed_addr constant [13 x i8] c"%string->int\00"
@.proc.51 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.50, ptr null, i64 0 }
@.str.proc.52 = private unnamed_addr constant [11 x i8] c"%unwind-to\00"
@.proc.53 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.52, ptr null, i64 0 }
@.str.proc.54 = private unnamed_addr constant [12 x i8] c"unwind-all!\00"
@.proc.55 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.54, ptr null, i64 0 }
@.str.proc.56 = private unnamed_addr constant [13 x i8] c"dynamic-wind\00"
@.proc.57 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.56, ptr null, i64 0 }
@.str.proc.58 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.59 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.58, ptr null, i64 0 }
@.str.proc.60 = private unnamed_addr constant [13 x i8] c"list->vector\00"
@.proc.61 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.60, ptr null, i64 0 }
@.str.proc.62 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.63 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.62, ptr null, i64 0 }
@.str.proc.64 = private unnamed_addr constant [17 x i8] c"list->bytevector\00"
@.proc.65 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.64, ptr null, i64 0 }
@.str.proc.66 = private unnamed_addr constant [7 x i8] c"values\00"
@.proc.67 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.66, ptr null, i64 0 }
@.str.proc.68 = private unnamed_addr constant [17 x i8] c"call-with-values\00"
@.proc.69 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.68, ptr null, i64 0 }
@.str.proc.70 = private unnamed_addr constant [7 x i8] c"rd-ws?\00"
@.proc.71 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.70, ptr null, i64 0 }
@.str.proc.72 = private unnamed_addr constant [10 x i8] c"rd-digit?\00"
@.proc.73 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.72, ptr null, i64 0 }
@.str.proc.74 = private unnamed_addr constant [10 x i8] c"rd-delim?\00"
@.proc.75 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.74, ptr null, i64 0 }
@.str.proc.76 = private unnamed_addr constant [13 x i8] c"rd-fail-code\00"
@.proc.77 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.76, ptr null, i64 0 }
@.str.proc.78 = private unnamed_addr constant [9 x i8] c"rd-fail?\00"
@.proc.79 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.78, ptr null, i64 0 }
@.str.proc.80 = private unnamed_addr constant [12 x i8] c"rd-fail-pos\00"
@.proc.81 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.80, ptr null, i64 0 }
@.str.proc.82 = private unnamed_addr constant [8 x i8] c"rd-fail\00"
@.proc.83 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.82, ptr null, i64 0 }
@.str.proc.84 = private unnamed_addr constant [9 x i8] c"rd-state\00"
@.proc.85 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.84, ptr null, i64 0 }
@.str.proc.86 = private unnamed_addr constant [19 x i8] c"rd-state-from-cell\00"
@.proc.87 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.86, ptr null, i64 0 }
@.str.proc.88 = private unnamed_addr constant [15 x i8] c"rd-state-child\00"
@.proc.89 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.88, ptr null, i64 0 }
@.str.proc.90 = private unnamed_addr constant [9 x i8] c"rd-fold?\00"
@.proc.91 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.90, ptr null, i64 0 }
@.str.proc.92 = private unnamed_addr constant [13 x i8] c"rd-set-fold!\00"
@.proc.93 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.92, ptr null, i64 0 }
@.str.proc.94 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.95 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.94, ptr null, i64 0 }
@.str.proc.96 = private unnamed_addr constant [13 x i8] c"rd-match-at?\00"
@.proc.97 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.96, ptr null, i64 0 }
@.str.proc.98 = private unnamed_addr constant [17 x i8] c"rd-directive-end\00"
@.proc.99 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.98, ptr null, i64 0 }
@.str.proc.100 = private unnamed_addr constant [13 x i8] c"rd-skip-line\00"
@.proc.101 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.100, ptr null, i64 0 }
@.str.proc.102 = private unnamed_addr constant [15 x i8] c"rd-block-open?\00"
@.proc.103 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.102, ptr null, i64 0 }
@.str.proc.104 = private unnamed_addr constant [14 x i8] c"rd-skip-block\00"
@.proc.105 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.104, ptr null, i64 0 }
@.str.proc.106 = private unnamed_addr constant [11 x i8] c"rd-skip-ws\00"
@.proc.107 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.106, ptr null, i64 0 }
@.str.lit.108 = private unnamed_addr constant [12 x i8] c"#!fold-case\00"
@.str.lit.109 = private unnamed_addr constant [15 x i8] c"#!no-fold-case\00"
@.str.proc.110 = private unnamed_addr constant [13 x i8] c"rd-token-end\00"
@.proc.111 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.110, ptr null, i64 0 }
@.str.proc.112 = private unnamed_addr constant [15 x i8] c"rd-all-digits?\00"
@.proc.113 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.112, ptr null, i64 0 }
@.str.proc.114 = private unnamed_addr constant [12 x i8] c"rd-numeric?\00"
@.proc.115 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.114, ptr null, i64 0 }
@.str.proc.116 = private unnamed_addr constant [10 x i8] c"rd-digits\00"
@.proc.117 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.116, ptr null, i64 0 }
@.str.proc.118 = private unnamed_addr constant [14 x i8] c"rd-digits-neg\00"
@.proc.119 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.118, ptr null, i64 0 }
@.str.proc.120 = private unnamed_addr constant [13 x i8] c"rd-parse-int\00"
@.proc.121 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.120, ptr null, i64 0 }
@.str.proc.122 = private unnamed_addr constant [12 x i8] c"rd-dotchar?\00"
@.proc.123 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.122, ptr null, i64 0 }
@.str.proc.124 = private unnamed_addr constant [13 x i8] c"rd-exp-char?\00"
@.proc.125 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.124, ptr null, i64 0 }
@.str.proc.126 = private unnamed_addr constant [14 x i8] c"rd-sign-char?\00"
@.proc.127 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.126, ptr null, i64 0 }
@.str.proc.128 = private unnamed_addr constant [15 x i8] c"rd-scan-digits\00"
@.proc.129 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.128, ptr null, i64 0 }
@.str.proc.130 = private unnamed_addr constant [11 x i8] c"rd-flonum?\00"
@.proc.131 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.130, ptr null, i64 0 }
@.str.proc.132 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.133 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.132, ptr null, i64 0 }
@.str.proc.134 = private unnamed_addr constant [8 x i8] c"rd-ci=?\00"
@.proc.135 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.134, ptr null, i64 0 }
@.str.proc.136 = private unnamed_addr constant [13 x i8] c"rd-nonfinite\00"
@.proc.137 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.136, ptr null, i64 0 }
@.str.lit.138 = private unnamed_addr constant [7 x i8] c"+inf.0\00"
@.str.lit.139 = private unnamed_addr constant [4 x i8] c"inf\00"
@.str.lit.140 = private unnamed_addr constant [7 x i8] c"-inf.0\00"
@.str.lit.141 = private unnamed_addr constant [5 x i8] c"-inf\00"
@.str.lit.142 = private unnamed_addr constant [7 x i8] c"+nan.0\00"
@.str.lit.143 = private unnamed_addr constant [4 x i8] c"nan\00"
@.str.proc.144 = private unnamed_addr constant [16 x i8] c"rd-radix-letter\00"
@.proc.145 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.144, ptr null, i64 0 }
@.str.proc.146 = private unnamed_addr constant [20 x i8] c"rd-exactness-letter\00"
@.proc.147 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.146, ptr null, i64 0 }
@.str.proc.148 = private unnamed_addr constant [17 x i8] c"rd-scan-prefixes\00"
@.proc.149 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.148, ptr null, i64 0 }
@.str.proc.150 = private unnamed_addr constant [14 x i8] c"rd-radix-scan\00"
@.proc.151 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.150, ptr null, i64 0 }
@.str.proc.152 = private unnamed_addr constant [18 x i8] c"rd-rational-body?\00"
@.proc.153 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.152, ptr null, i64 0 }
@.str.proc.154 = private unnamed_addr constant [19 x i8] c"rd-exactness-apply\00"
@.proc.155 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.154, ptr null, i64 0 }
@.str.sym.156 = private unnamed_addr constant [12 x i8] c"rd-rational\00"
@.str.proc.157 = private unnamed_addr constant [15 x i8] c"rd-body-number\00"
@.proc.158 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.157, ptr null, i64 0 }
@.str.sym.159 = private unnamed_addr constant [16 x i8] c"rd-not-a-number\00"
@.str.sym.160 = private unnamed_addr constant [14 x i8] c"rd-bad-number\00"
@.str.proc.161 = private unnamed_addr constant [10 x i8] c"rd-number\00"
@.proc.162 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.161, ptr null, i64 0 }
@.str.proc.163 = private unnamed_addr constant [18 x i8] c"rd-number-reason?\00"
@.proc.164 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.163, ptr null, i64 0 }
@.str.proc.165 = private unnamed_addr constant [13 x i8] c"rd-fold-char\00"
@.proc.166 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.165, ptr null, i64 0 }
@.str.proc.167 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.168 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.167, ptr null, i64 0 }
@.str.proc.169 = private unnamed_addr constant [14 x i8] c"rd-fold-token\00"
@.proc.170 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.169, ptr null, i64 0 }
@.str.proc.171 = private unnamed_addr constant [8 x i8] c"rd-atom\00"
@.proc.172 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.171, ptr null, i64 0 }
@.str.sym.173 = private unnamed_addr constant [14 x i8] c"rd-unexpected\00"
@.str.proc.174 = private unnamed_addr constant [12 x i8] c"rd-token-at\00"
@.proc.175 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.174, ptr null, i64 0 }
@.str.lit.176 = private unnamed_addr constant [1 x i8] c"\00"
@.str.proc.177 = private unnamed_addr constant [13 x i8] c"rd-hex-digit\00"
@.proc.178 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.177, ptr null, i64 0 }
@.str.proc.179 = private unnamed_addr constant [14 x i8] c"rd-hex-digit?\00"
@.proc.180 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.179, ptr null, i64 0 }
@.str.proc.181 = private unnamed_addr constant [7 x i8] c"rd-hex\00"
@.proc.182 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.181, ptr null, i64 0 }
@.str.proc.183 = private unnamed_addr constant [11 x i8] c"rd-str-esc\00"
@.proc.184 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.183, ptr null, i64 0 }
@.str.proc.185 = private unnamed_addr constant [13 x i8] c"rd-intraline\00"
@.proc.186 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.185, ptr null, i64 0 }
@.str.proc.187 = private unnamed_addr constant [21 x i8] c"rd-line-continuation\00"
@.proc.188 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.187, ptr null, i64 0 }
@.str.proc.189 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.190 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.189, ptr null, i64 0 }
@.str.sym.191 = private unnamed_addr constant [23 x i8] c"rd-unterminated-string\00"
@.str.proc.192 = private unnamed_addr constant [10 x i8] c"rd-string\00"
@.proc.193 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.192, ptr null, i64 0 }
@.str.proc.194 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.195 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.194, ptr null, i64 0 }
@.str.proc.196 = private unnamed_addr constant [14 x i8] c"rd-label-find\00"
@.proc.197 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.196, ptr null, i64 0 }
@.str.proc.198 = private unnamed_addr constant [14 x i8] c"rd-label-add!\00"
@.proc.199 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.198, ptr null, i64 0 }
@.str.sym.200 = private unnamed_addr constant [8 x i8] c"pending\00"
@.str.proc.201 = private unnamed_addr constant [15 x i8] c"rd-placeholder\00"
@.proc.202 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.201, ptr null, i64 0 }
@.str.proc.203 = private unnamed_addr constant [16 x i8] c"rd-placeholder?\00"
@.proc.204 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.203, ptr null, i64 0 }
@.str.proc.205 = private unnamed_addr constant [21 x i8] c"rd-placeholder-entry\00"
@.proc.206 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.205, ptr null, i64 0 }
@.str.proc.207 = private unnamed_addr constant [9 x i8] c"rd-seen?\00"
@.proc.208 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.207, ptr null, i64 0 }
@.str.proc.209 = private unnamed_addr constant [14 x i8] c"rd-label-scan\00"
@.proc.210 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.209, ptr null, i64 0 }
@.str.proc.211 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.212 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.211, ptr null, i64 0 }
@.str.proc.213 = private unnamed_addr constant [11 x i8] c"rd-resolve\00"
@.proc.214 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.213, ptr null, i64 0 }
@.str.proc.215 = private unnamed_addr constant [10 x i8] c"rd-finish\00"
@.proc.216 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.215, ptr null, i64 0 }
@.str.proc.217 = private unnamed_addr constant [9 x i8] c"rd-label\00"
@.proc.218 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.217, ptr null, i64 0 }
@.str.sym.219 = private unnamed_addr constant [9 x i8] c"rd-label\00"
@.str.sym.220 = private unnamed_addr constant [19 x i8] c"rd-label-duplicate\00"
@.str.sym.221 = private unnamed_addr constant [14 x i8] c"rd-label-self\00"
@.str.sym.222 = private unnamed_addr constant [5 x i8] c"done\00"
@.str.sym.223 = private unnamed_addr constant [20 x i8] c"rd-label-unresolved\00"
@.str.proc.224 = private unnamed_addr constant [8 x i8] c"rd-hash\00"
@.proc.225 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.224, ptr null, i64 0 }
@.str.sym.226 = private unnamed_addr constant [7 x i8] c"rd-eof\00"
@.str.lit.227 = private unnamed_addr constant [2 x i8] c"t\00"
@.str.lit.228 = private unnamed_addr constant [5 x i8] c"true\00"
@.str.lit.229 = private unnamed_addr constant [2 x i8] c"f\00"
@.str.lit.230 = private unnamed_addr constant [6 x i8] c"false\00"
@.str.sym.231 = private unnamed_addr constant [14 x i8] c"rd-hash-token\00"
@.str.proc.232 = private unnamed_addr constant [13 x i8] c"rd-char-name\00"
@.proc.233 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.232, ptr null, i64 0 }
@.str.lit.234 = private unnamed_addr constant [6 x i8] c"alarm\00"
@.str.lit.235 = private unnamed_addr constant [10 x i8] c"backspace\00"
@.str.lit.236 = private unnamed_addr constant [7 x i8] c"delete\00"
@.str.lit.237 = private unnamed_addr constant [7 x i8] c"escape\00"
@.str.lit.238 = private unnamed_addr constant [8 x i8] c"newline\00"
@.str.lit.239 = private unnamed_addr constant [5 x i8] c"null\00"
@.str.lit.240 = private unnamed_addr constant [7 x i8] c"return\00"
@.str.lit.241 = private unnamed_addr constant [6 x i8] c"space\00"
@.str.lit.242 = private unnamed_addr constant [4 x i8] c"tab\00"
@.str.lit.243 = private unnamed_addr constant [4 x i8] c"nul\00"
@.str.lit.244 = private unnamed_addr constant [8 x i8] c"altmode\00"
@.str.lit.245 = private unnamed_addr constant [4 x i8] c"esc\00"
@.str.lit.246 = private unnamed_addr constant [5 x i8] c"page\00"
@.str.proc.247 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.248 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.247, ptr null, i64 0 }
@.str.proc.249 = private unnamed_addr constant [12 x i8] c"rd-char-hex\00"
@.proc.250 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.249, ptr null, i64 0 }
@.str.proc.251 = private unnamed_addr constant [8 x i8] c"rd-char\00"
@.proc.252 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.251, ptr null, i64 0 }
@.str.sym.253 = private unnamed_addr constant [13 x i8] c"rd-char-name\00"
@.str.proc.254 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.255 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.254, ptr null, i64 0 }
@.str.sym.256 = private unnamed_addr constant [7 x i8] c"rd-bar\00"
@.str.proc.257 = private unnamed_addr constant [7 x i8] c"rd-bar\00"
@.proc.258 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.257, ptr null, i64 0 }
@.str.proc.259 = private unnamed_addr constant [9 x i8] c"rd-quote\00"
@.proc.260 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.259, ptr null, i64 0 }
@.str.sym.261 = private unnamed_addr constant [6 x i8] c"quote\00"
@.str.proc.262 = private unnamed_addr constant [9 x i8] c"rd-quasi\00"
@.proc.263 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.262, ptr null, i64 0 }
@.str.sym.264 = private unnamed_addr constant [11 x i8] c"quasiquote\00"
@.str.proc.265 = private unnamed_addr constant [11 x i8] c"rd-unquote\00"
@.proc.266 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.265, ptr null, i64 0 }
@.str.sym.267 = private unnamed_addr constant [17 x i8] c"unquote-splicing\00"
@.str.sym.268 = private unnamed_addr constant [8 x i8] c"unquote\00"
@.str.proc.269 = private unnamed_addr constant [8 x i8] c"rd-dot?\00"
@.proc.270 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.269, ptr null, i64 0 }
@.str.proc.271 = private unnamed_addr constant [18 x i8] c"rd-append-reverse\00"
@.proc.272 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.271, ptr null, i64 0 }
@.str.proc.273 = private unnamed_addr constant [18 x i8] c"rd-datum-comment?\00"
@.proc.274 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.273, ptr null, i64 0 }
@.str.proc.275 = private unnamed_addr constant [8 x i8] c"rd-list\00"
@.proc.276 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.275, ptr null, i64 0 }
@.str.sym.277 = private unnamed_addr constant [17 x i8] c"rd-block-comment\00"
@.str.sym.278 = private unnamed_addr constant [21 x i8] c"rd-unterminated-list\00"
@.str.proc.279 = private unnamed_addr constant [14 x i8] c"rd-list-close\00"
@.proc.280 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.279, ptr null, i64 0 }
@.str.proc.281 = private unnamed_addr constant [9 x i8] c"rd-datum\00"
@.proc.282 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.281, ptr null, i64 0 }
@.str.proc.283 = private unnamed_addr constant [10 x i8] c"%port-rtd\00"
@.proc.284 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.283, ptr null, i64 0 }
@.str.lit.285 = private unnamed_addr constant [5 x i8] c"port\00"
@.str.proc.286 = private unnamed_addr constant [11 x i8] c"%make-port\00"
@.proc.287 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.286, ptr null, i64 0 }
@.str.proc.288 = private unnamed_addr constant [18 x i8] c"%make-binary-port\00"
@.proc.289 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.288, ptr null, i64 0 }
@.str.proc.290 = private unnamed_addr constant [10 x i8] c"%port-buf\00"
@.proc.291 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.290, ptr null, i64 0 }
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
  %t1 = icmp sge i64 %argc, 0
  br i1 %t1, label %argok2, label %arityerr1
arityerr1:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.1)
  unreachable
argok2:
  %t2 = call ptr @rt_alloc_words(i64 8)
  %t3 = getelementptr i64, ptr %t2, i64 0
  store i64 %a0, ptr %t3
  %t4 = getelementptr i64, ptr %t2, i64 1
  store i64 %a1, ptr %t4
  %t5 = getelementptr i64, ptr %t2, i64 2
  store i64 %a2, ptr %t5
  %t6 = getelementptr i64, ptr %t2, i64 3
  store i64 %a3, ptr %t6
  %t7 = getelementptr i64, ptr %t2, i64 4
  store i64 %a4, ptr %t7
  %t8 = getelementptr i64, ptr %t2, i64 5
  store i64 %a5, ptr %t8
  %t9 = getelementptr i64, ptr %t2, i64 6
  store i64 %a6, ptr %t9
  %t10 = getelementptr i64, ptr %t2, i64 7
  store i64 %a7, ptr %t10
  %t11 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t2, ptr %overflow)
  ret i64 %t11
}

define fastcc i64 @"min-entry:$emit.internal$ccode$clist"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  ret i64 2
}

define fastcc i64 @"emit.internal:code:caar"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t16 = icmp eq i64 %argc, 1
  br i1 %t16, label %argok4, label %arityerr3
arityerr3:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.3)
  unreachable
argok4:
  %t17 = call i64 @rt_car(i64 %a0)
  %t18 = call i64 @rt_car(i64 %t17)
  ret i64 %t18
}

define fastcc i64 @"emit.internal:code:cadr"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t23 = icmp eq i64 %argc, 1
  br i1 %t23, label %argok6, label %arityerr5
arityerr5:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.5)
  unreachable
argok6:
  %t24 = call i64 @rt_cdr(i64 %a0)
  %t25 = call i64 @rt_car(i64 %t24)
  ret i64 %t25
}

define fastcc i64 @"emit.internal:code:cdar"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t30 = icmp eq i64 %argc, 1
  br i1 %t30, label %argok8, label %arityerr7
arityerr7:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.7)
  unreachable
argok8:
  %t31 = call i64 @rt_car(i64 %a0)
  %t32 = call i64 @rt_cdr(i64 %t31)
  ret i64 %t32
}

define fastcc i64 @"emit.internal:code:cddr"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t37 = icmp eq i64 %argc, 1
  br i1 %t37, label %argok10, label %arityerr9
arityerr9:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.9)
  unreachable
argok10:
  %t38 = call i64 @rt_cdr(i64 %a0)
  %t39 = call i64 @rt_cdr(i64 %t38)
  ret i64 %t39
}

define fastcc i64 @"emit.internal:code:caaar"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t44 = icmp eq i64 %argc, 1
  br i1 %t44, label %argok12, label %arityerr11
arityerr11:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.11)
  unreachable
argok12:
  %t45 = load i64, ptr @"emit.internal:caar"
  call void @rt_check_callable(i64 %t45)
  %t46 = and i64 %t45, -8
  %t47 = inttoptr i64 %t46 to ptr
  %t48 = load i64, ptr %t47
  %t49 = inttoptr i64 %t48 to ptr
  %t50 = call fastcc i64%t49(i64 %t45, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t51 = call i64 @rt_car(i64 %t50)
  ret i64 %t51
}

define fastcc i64 @"emit.internal:code:caadr"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t56 = icmp eq i64 %argc, 1
  br i1 %t56, label %argok14, label %arityerr13
arityerr13:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.13)
  unreachable
argok14:
  %t57 = load i64, ptr @"emit.internal:cadr"
  call void @rt_check_callable(i64 %t57)
  %t58 = and i64 %t57, -8
  %t59 = inttoptr i64 %t58 to ptr
  %t60 = load i64, ptr %t59
  %t61 = inttoptr i64 %t60 to ptr
  %t62 = call fastcc i64%t61(i64 %t57, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t63 = call i64 @rt_car(i64 %t62)
  ret i64 %t63
}

define fastcc i64 @"emit.internal:code:cadar"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t68 = icmp eq i64 %argc, 1
  br i1 %t68, label %argok16, label %arityerr15
arityerr15:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.15)
  unreachable
argok16:
  %t69 = load i64, ptr @"emit.internal:cdar"
  call void @rt_check_callable(i64 %t69)
  %t70 = and i64 %t69, -8
  %t71 = inttoptr i64 %t70 to ptr
  %t72 = load i64, ptr %t71
  %t73 = inttoptr i64 %t72 to ptr
  %t74 = call fastcc i64%t73(i64 %t69, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t75 = call i64 @rt_car(i64 %t74)
  ret i64 %t75
}

define fastcc i64 @"emit.internal:code:caddr"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t80 = icmp eq i64 %argc, 1
  br i1 %t80, label %argok18, label %arityerr17
arityerr17:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.17)
  unreachable
argok18:
  %t81 = load i64, ptr @"emit.internal:cddr"
  call void @rt_check_callable(i64 %t81)
  %t82 = and i64 %t81, -8
  %t83 = inttoptr i64 %t82 to ptr
  %t84 = load i64, ptr %t83
  %t85 = inttoptr i64 %t84 to ptr
  %t86 = call fastcc i64%t85(i64 %t81, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t87 = call i64 @rt_car(i64 %t86)
  ret i64 %t87
}

define fastcc i64 @"emit.internal:code:cdaar"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t92 = icmp eq i64 %argc, 1
  br i1 %t92, label %argok20, label %arityerr19
arityerr19:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.19)
  unreachable
argok20:
  %t93 = load i64, ptr @"emit.internal:caar"
  call void @rt_check_callable(i64 %t93)
  %t94 = and i64 %t93, -8
  %t95 = inttoptr i64 %t94 to ptr
  %t96 = load i64, ptr %t95
  %t97 = inttoptr i64 %t96 to ptr
  %t98 = call fastcc i64%t97(i64 %t93, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t99 = call i64 @rt_cdr(i64 %t98)
  ret i64 %t99
}

define fastcc i64 @"emit.internal:code:cdadr"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t104 = icmp eq i64 %argc, 1
  br i1 %t104, label %argok22, label %arityerr21
arityerr21:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.21)
  unreachable
argok22:
  %t105 = load i64, ptr @"emit.internal:cadr"
  call void @rt_check_callable(i64 %t105)
  %t106 = and i64 %t105, -8
  %t107 = inttoptr i64 %t106 to ptr
  %t108 = load i64, ptr %t107
  %t109 = inttoptr i64 %t108 to ptr
  %t110 = call fastcc i64%t109(i64 %t105, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t111 = call i64 @rt_cdr(i64 %t110)
  ret i64 %t111
}

define fastcc i64 @"emit.internal:code:cddar"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t116 = icmp eq i64 %argc, 1
  br i1 %t116, label %argok24, label %arityerr23
arityerr23:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.23)
  unreachable
argok24:
  %t117 = load i64, ptr @"emit.internal:cdar"
  call void @rt_check_callable(i64 %t117)
  %t118 = and i64 %t117, -8
  %t119 = inttoptr i64 %t118 to ptr
  %t120 = load i64, ptr %t119
  %t121 = inttoptr i64 %t120 to ptr
  %t122 = call fastcc i64%t121(i64 %t117, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t123 = call i64 @rt_cdr(i64 %t122)
  ret i64 %t123
}

define fastcc i64 @"emit.internal:code:cdddr"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t128 = icmp eq i64 %argc, 1
  br i1 %t128, label %argok26, label %arityerr25
arityerr25:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.25)
  unreachable
argok26:
  %t129 = load i64, ptr @"emit.internal:cddr"
  call void @rt_check_callable(i64 %t129)
  %t130 = and i64 %t129, -8
  %t131 = inttoptr i64 %t130 to ptr
  %t132 = load i64, ptr %t131
  %t133 = inttoptr i64 %t132 to ptr
  %t134 = call fastcc i64%t133(i64 %t129, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t135 = call i64 @rt_cdr(i64 %t134)
  ret i64 %t135
}

define fastcc i64 @"emit.internal:code_475"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t140 = icmp eq i64 %argc, 2
  br i1 %t140, label %argok28, label %arityerr27
arityerr27:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.27)
  unreachable
argok28:
  %t141 = call i64 @rt_null_p(i64 %a0)
  %t142 = icmp ne i64 %t141, 1
  br i1 %t142, label %then29, label %else30
then29:
  ret i64 %a1
else30:
  %t143 = call i64 @rt_cdr(i64 %a0)
  %t144 = or i64 %a1, 8
  %t145 = and i64 %t144, 7
  %t146 = icmp eq i64 %t145, 0
  br i1 %t146, label %fixfast31, label %fixslow32
fixfast31:
  %t147 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t148 = extractvalue {i64, i1} %t147, 0
  %t149 = extractvalue {i64, i1} %t147, 1
  br i1 %t149, label %fixslow32, label %fixmerge33
fixslow32:
  %t150 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge33
fixmerge33:
  %t151 = phi i64 [ %t148, %fixfast31 ], [ %t150, %fixslow32 ]
  %t152 = musttail call fastcc i64 @"emit.internal:code_475"(i64 %self, i64 2, i64 %t143, i64 %t151, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t152
}

define fastcc i64 @"emit.internal:code:length"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t153 = icmp eq i64 %argc, 1
  br i1 %t153, label %argok35, label %arityerr34
arityerr34:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.29)
  unreachable
argok35:
  %t154 = call ptr @rt_alloc_words(i64 2)
  %t155 = ptrtoint ptr %t154 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_475" to i64), ptr %t154
  %t156 = or i64 %t155, 4
  %t157 = getelementptr i64, ptr %t154, i64 1
  store i64 %t156, ptr %t157
  %t158 = musttail call fastcc i64 @"emit.internal:code_475"(i64 %t156, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t158
}

define fastcc i64 @"emit.internal:code_482"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t163 = icmp eq i64 %argc, 2
  br i1 %t163, label %argok37, label %arityerr36
arityerr36:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.31)
  unreachable
argok37:
  %t164 = call i64 @rt_null_p(i64 %a0)
  %t165 = icmp ne i64 %t164, 1
  br i1 %t165, label %then38, label %else39
then38:
  ret i64 %a1
else39:
  %t166 = call i64 @rt_cdr(i64 %a0)
  %t167 = call i64 @rt_car(i64 %a0)
  %t168 = call i64 @rt_cons(i64 %t167, i64 %a1)
  %t169 = musttail call fastcc i64 @"emit.internal:code_482"(i64 %self, i64 2, i64 %t166, i64 %t168, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t169
}

define fastcc i64 @"emit.internal:code:reverse"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t170 = icmp eq i64 %argc, 1
  br i1 %t170, label %argok41, label %arityerr40
arityerr40:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.33)
  unreachable
argok41:
  %t171 = call ptr @rt_alloc_words(i64 2)
  %t172 = ptrtoint ptr %t171 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_482" to i64), ptr %t171
  %t173 = or i64 %t172, 4
  %t174 = getelementptr i64, ptr %t171, i64 1
  store i64 %t173, ptr %t174
  %t175 = musttail call fastcc i64 @"emit.internal:code_482"(i64 %t173, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t175
}

define fastcc i64 @"emit.internal:code:filter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t180 = icmp eq i64 %argc, 2
  br i1 %t180, label %argok43, label %arityerr42
arityerr42:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.35)
  unreachable
argok43:
  %t181 = call i64 @rt_null_p(i64 %a1)
  %t182 = icmp ne i64 %t181, 1
  br i1 %t182, label %then44, label %else45
then44:
  ret i64 2
else45:
  %t183 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t184 = and i64 %a0, -8
  %t185 = inttoptr i64 %t184 to ptr
  %t186 = load i64, ptr %t185
  %t187 = inttoptr i64 %t186 to ptr
  %t188 = call fastcc i64%t187(i64 %a0, i64 1, i64 %t183, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t189 = icmp ne i64 %t188, 1
  br i1 %t189, label %then46, label %else47
then46:
  %t190 = call i64 @rt_car(i64 %a1)
  %t191 = call i64 @rt_cdr(i64 %a1)
  %t192 = load i64, ptr @"emit.internal:filter"
  call void @rt_check_callable(i64 %t192)
  %t193 = and i64 %t192, -8
  %t194 = inttoptr i64 %t193 to ptr
  %t195 = load i64, ptr %t194
  %t196 = inttoptr i64 %t195 to ptr
  %t197 = call fastcc i64%t196(i64 %t192, i64 2, i64 %a0, i64 %t191, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t198 = call i64 @rt_cons(i64 %t190, i64 %t197)
  ret i64 %t198
else47:
  %t199 = call i64 @rt_cdr(i64 %a1)
  %t200 = load i64, ptr @"emit.internal:filter"
  call void @rt_check_callable(i64 %t200)
  %t201 = and i64 %t200, -8
  %t202 = inttoptr i64 %t201 to ptr
  %t203 = load i64, ptr %t202
  %t204 = inttoptr i64 %t203 to ptr
  %t205 = musttail call fastcc i64 %t204(i64 %t200, i64 2, i64 %a0, i64 %t199, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t205
}

define fastcc i64 @"emit.internal:code:fold-right"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t210 = icmp eq i64 %argc, 3
  br i1 %t210, label %argok49, label %arityerr48
arityerr48:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.37)
  unreachable
argok49:
  %t211 = call i64 @rt_null_p(i64 %a2)
  %t212 = icmp ne i64 %t211, 1
  br i1 %t212, label %then50, label %else51
then50:
  ret i64 %a1
else51:
  %t213 = call i64 @rt_car(i64 %a2)
  %t214 = call i64 @rt_cdr(i64 %a2)
  %t215 = load i64, ptr @"emit.internal:fold-right"
  call void @rt_check_callable(i64 %t215)
  %t216 = and i64 %t215, -8
  %t217 = inttoptr i64 %t216 to ptr
  %t218 = load i64, ptr %t217
  %t219 = inttoptr i64 %t218 to ptr
  %t220 = call fastcc i64%t219(i64 %t215, i64 3, i64 %a0, i64 %a1, i64 %t214, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  call void @rt_check_callable(i64 %a0)
  %t221 = and i64 %a0, -8
  %t222 = inttoptr i64 %t221 to ptr
  %t223 = load i64, ptr %t222
  %t224 = inttoptr i64 %t223 to ptr
  %t225 = musttail call fastcc i64 %t224(i64 %a0, i64 2, i64 %t213, i64 %t220, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t225
}

define fastcc i64 @"emit.internal:code:cadddr"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t230 = icmp eq i64 %argc, 1
  br i1 %t230, label %argok53, label %arityerr52
arityerr52:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.39)
  unreachable
argok53:
  %t231 = load i64, ptr @"emit.internal:cdddr"
  call void @rt_check_callable(i64 %t231)
  %t232 = and i64 %t231, -8
  %t233 = inttoptr i64 %t232 to ptr
  %t234 = load i64, ptr %t233
  %t235 = inttoptr i64 %t234 to ptr
  %t236 = call fastcc i64%t235(i64 %t231, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t237 = call i64 @rt_car(i64 %t236)
  ret i64 %t237
}

define fastcc i64 @"emit.internal:code_500"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t242 = icmp eq i64 %argc, 2
  br i1 %t242, label %argok55, label %arityerr54
arityerr54:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.41)
  unreachable
argok55:
  %t243 = and i64 %self, -8
  %t244 = inttoptr i64 %t243 to ptr
  %t245 = getelementptr i64, ptr %t244, i64 1
  %t246 = load i64, ptr %t245
  %t247 = or i64 %a0, %t246
  %t248 = and i64 %t247, 7
  %t249 = icmp eq i64 %t248, 0
  br i1 %t249, label %fixfast56, label %fixslow57
fixfast56:
  %t250 = icmp eq i64 %a0, %t246
  %t251 = select i1 %t250, i64 257, i64 1
  br label %fixmerge58
fixslow57:
  %t252 = call i64 @rt_num_eq(i64 %a0, i64 %t246)
  br label %fixmerge58
fixmerge58:
  %t253 = phi i64 [ %t251, %fixfast56 ], [ %t252, %fixslow57 ]
  %t254 = icmp ne i64 %t253, 1
  br i1 %t254, label %then59, label %else60
then59:
  %t255 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t255)
  %t256 = and i64 %t255, -8
  %t257 = inttoptr i64 %t256 to ptr
  %t258 = load i64, ptr %t257
  %t259 = inttoptr i64 %t258 to ptr
  %t260 = musttail call fastcc i64 %t259(i64 %t255, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t260
else60:
  %t261 = or i64 %a0, 8
  %t262 = and i64 %t261, 7
  %t263 = icmp eq i64 %t262, 0
  br i1 %t263, label %fixfast61, label %fixslow62
fixfast61:
  %t264 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t265 = extractvalue {i64, i1} %t264, 0
  %t266 = extractvalue {i64, i1} %t264, 1
  br i1 %t266, label %fixslow62, label %fixmerge63
fixslow62:
  %t267 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge63
fixmerge63:
  %t268 = phi i64 [ %t265, %fixfast61 ], [ %t267, %fixslow62 ]
  %t269 = call i64 @rt_cons(i64 %a0, i64 %a1)
  %t270 = musttail call fastcc i64 @"emit.internal:code_500"(i64 %self, i64 2, i64 %t268, i64 %t269, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t270
}

define fastcc i64 @"emit.internal:code:iota"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t271 = icmp eq i64 %argc, 1
  br i1 %t271, label %argok65, label %arityerr64
arityerr64:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.43)
  unreachable
argok65:
  %t272 = call ptr @rt_alloc_words(i64 3)
  %t273 = ptrtoint ptr %t272 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_500" to i64), ptr %t272
  %t274 = or i64 %t273, 4
  %t275 = getelementptr i64, ptr %t272, i64 1
  store i64 %a0, ptr %t275
  %t276 = getelementptr i64, ptr %t272, i64 2
  store i64 %t274, ptr %t276
  %t277 = musttail call fastcc i64 @"emit.internal:code_500"(i64 %t274, i64 2, i64 0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t277
}

define fastcc i64 @"emit.internal:code:void"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t282 = icmp eq i64 %argc, 0
  br i1 %t282, label %argok67, label %arityerr66
arityerr66:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.45)
  unreachable
argok67:
  %t283 = icmp ne i64 1, 1
  br i1 %t283, label %then68, label %else69
then68:
  ret i64 1
else69:
  ret i64 17
}

define fastcc i64 @"emit.internal:code:%digit-in-radix"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t288 = icmp eq i64 %argc, 2
  br i1 %t288, label %argok71, label %arityerr70
arityerr70:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.47)
  unreachable
argok71:
  %t289 = call i64 @rt_char_to_integer(i64 %a0)
  %t290 = or i64 376, %t289
  %t291 = and i64 %t290, 7
  %t292 = icmp eq i64 %t291, 0
  br i1 %t292, label %fixfast72, label %fixslow73
fixfast72:
  %t293 = icmp slt i64 376, %t289
  %t294 = select i1 %t293, i64 257, i64 1
  br label %fixmerge74
fixslow73:
  %t295 = call i64 @rt_lt(i64 376, i64 %t289)
  br label %fixmerge74
fixmerge74:
  %t296 = phi i64 [ %t294, %fixfast72 ], [ %t295, %fixslow73 ]
  %t297 = icmp ne i64 %t296, 1
  br i1 %t297, label %then75, label %else76
then75:
  %t298 = or i64 %t289, 464
  %t299 = and i64 %t298, 7
  %t300 = icmp eq i64 %t299, 0
  br i1 %t300, label %fixfast78, label %fixslow79
fixfast78:
  %t301 = icmp slt i64 %t289, 464
  %t302 = select i1 %t301, i64 257, i64 1
  br label %fixmerge80
fixslow79:
  %t303 = call i64 @rt_lt(i64 %t289, i64 464)
  br label %fixmerge80
fixmerge80:
  %t304 = phi i64 [ %t302, %fixfast78 ], [ %t303, %fixslow79 ]
  br label %merge77
else76:
  br label %merge77
merge77:
  %t305 = phi i64 [ %t304, %fixmerge80 ], [ 1, %else76 ]
  %t306 = icmp ne i64 %t305, 1
  br i1 %t306, label %then81, label %else82
then81:
  %t307 = or i64 %t289, 384
  %t308 = and i64 %t307, 7
  %t309 = icmp eq i64 %t308, 0
  br i1 %t309, label %fixfast84, label %fixslow85
fixfast84:
  %t310 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t289, i64 384)
  %t311 = extractvalue {i64, i1} %t310, 0
  %t312 = extractvalue {i64, i1} %t310, 1
  br i1 %t312, label %fixslow85, label %fixmerge86
fixslow85:
  %t313 = call i64 @rt_sub(i64 %t289, i64 384)
  br label %fixmerge86
fixmerge86:
  %t314 = phi i64 [ %t311, %fixfast84 ], [ %t313, %fixslow85 ]
  br label %merge83
else82:
  %t315 = or i64 768, %t289
  %t316 = and i64 %t315, 7
  %t317 = icmp eq i64 %t316, 0
  br i1 %t317, label %fixfast87, label %fixslow88
fixfast87:
  %t318 = icmp slt i64 768, %t289
  %t319 = select i1 %t318, i64 257, i64 1
  br label %fixmerge89
fixslow88:
  %t320 = call i64 @rt_lt(i64 768, i64 %t289)
  br label %fixmerge89
fixmerge89:
  %t321 = phi i64 [ %t319, %fixfast87 ], [ %t320, %fixslow88 ]
  %t322 = icmp ne i64 %t321, 1
  br i1 %t322, label %then90, label %else91
then90:
  %t323 = or i64 %t289, 984
  %t324 = and i64 %t323, 7
  %t325 = icmp eq i64 %t324, 0
  br i1 %t325, label %fixfast93, label %fixslow94
fixfast93:
  %t326 = icmp slt i64 %t289, 984
  %t327 = select i1 %t326, i64 257, i64 1
  br label %fixmerge95
fixslow94:
  %t328 = call i64 @rt_lt(i64 %t289, i64 984)
  br label %fixmerge95
fixmerge95:
  %t329 = phi i64 [ %t327, %fixfast93 ], [ %t328, %fixslow94 ]
  br label %merge92
else91:
  br label %merge92
merge92:
  %t330 = phi i64 [ %t329, %fixmerge95 ], [ 1, %else91 ]
  %t331 = icmp ne i64 %t330, 1
  br i1 %t331, label %then96, label %else97
then96:
  %t332 = or i64 %t289, 696
  %t333 = and i64 %t332, 7
  %t334 = icmp eq i64 %t333, 0
  br i1 %t334, label %fixfast99, label %fixslow100
fixfast99:
  %t335 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t289, i64 696)
  %t336 = extractvalue {i64, i1} %t335, 0
  %t337 = extractvalue {i64, i1} %t335, 1
  br i1 %t337, label %fixslow100, label %fixmerge101
fixslow100:
  %t338 = call i64 @rt_sub(i64 %t289, i64 696)
  br label %fixmerge101
fixmerge101:
  %t339 = phi i64 [ %t336, %fixfast99 ], [ %t338, %fixslow100 ]
  br label %merge98
else97:
  %t340 = or i64 512, %t289
  %t341 = and i64 %t340, 7
  %t342 = icmp eq i64 %t341, 0
  br i1 %t342, label %fixfast102, label %fixslow103
fixfast102:
  %t343 = icmp slt i64 512, %t289
  %t344 = select i1 %t343, i64 257, i64 1
  br label %fixmerge104
fixslow103:
  %t345 = call i64 @rt_lt(i64 512, i64 %t289)
  br label %fixmerge104
fixmerge104:
  %t346 = phi i64 [ %t344, %fixfast102 ], [ %t345, %fixslow103 ]
  %t347 = icmp ne i64 %t346, 1
  br i1 %t347, label %then105, label %else106
then105:
  %t348 = or i64 %t289, 728
  %t349 = and i64 %t348, 7
  %t350 = icmp eq i64 %t349, 0
  br i1 %t350, label %fixfast108, label %fixslow109
fixfast108:
  %t351 = icmp slt i64 %t289, 728
  %t352 = select i1 %t351, i64 257, i64 1
  br label %fixmerge110
fixslow109:
  %t353 = call i64 @rt_lt(i64 %t289, i64 728)
  br label %fixmerge110
fixmerge110:
  %t354 = phi i64 [ %t352, %fixfast108 ], [ %t353, %fixslow109 ]
  br label %merge107
else106:
  br label %merge107
merge107:
  %t355 = phi i64 [ %t354, %fixmerge110 ], [ 1, %else106 ]
  %t356 = icmp ne i64 %t355, 1
  br i1 %t356, label %then111, label %else112
then111:
  %t357 = or i64 %t289, 440
  %t358 = and i64 %t357, 7
  %t359 = icmp eq i64 %t358, 0
  br i1 %t359, label %fixfast114, label %fixslow115
fixfast114:
  %t360 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t289, i64 440)
  %t361 = extractvalue {i64, i1} %t360, 0
  %t362 = extractvalue {i64, i1} %t360, 1
  br i1 %t362, label %fixslow115, label %fixmerge116
fixslow115:
  %t363 = call i64 @rt_sub(i64 %t289, i64 440)
  br label %fixmerge116
fixmerge116:
  %t364 = phi i64 [ %t361, %fixfast114 ], [ %t363, %fixslow115 ]
  br label %merge113
else112:
  br label %merge113
merge113:
  %t365 = phi i64 [ %t364, %fixmerge116 ], [ 792, %else112 ]
  br label %merge98
merge98:
  %t366 = phi i64 [ %t339, %fixmerge101 ], [ %t365, %merge113 ]
  br label %merge83
merge83:
  %t367 = phi i64 [ %t314, %fixmerge86 ], [ %t366, %merge98 ]
  %t368 = or i64 %t367, %a1
  %t369 = and i64 %t368, 7
  %t370 = icmp eq i64 %t369, 0
  br i1 %t370, label %fixfast117, label %fixslow118
fixfast117:
  %t371 = icmp slt i64 %t367, %a1
  %t372 = select i1 %t371, i64 257, i64 1
  br label %fixmerge119
fixslow118:
  %t373 = call i64 @rt_lt(i64 %t367, i64 %a1)
  br label %fixmerge119
fixmerge119:
  %t374 = phi i64 [ %t372, %fixfast117 ], [ %t373, %fixslow118 ]
  %t375 = icmp ne i64 %t374, 1
  br i1 %t375, label %then120, label %else121
then120:
  ret i64 %t367
else121:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:%radix-digits"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t380 = icmp eq i64 %argc, 5
  br i1 %t380, label %argok123, label %arityerr122
arityerr122:
  call void @rt_arity_error(i64 5, i64 %argc, ptr @.proc.49)
  unreachable
argok123:
  %t381 = or i64 %a1, %a2
  %t382 = and i64 %t381, 7
  %t383 = icmp eq i64 %t382, 0
  br i1 %t383, label %fixfast124, label %fixslow125
fixfast124:
  %t384 = icmp slt i64 %a1, %a2
  %t385 = select i1 %t384, i64 257, i64 1
  br label %fixmerge126
fixslow125:
  %t386 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge126
fixmerge126:
  %t387 = phi i64 [ %t385, %fixfast124 ], [ %t386, %fixslow125 ]
  %t388 = icmp ne i64 %t387, 1
  br i1 %t388, label %then127, label %else128
then127:
  %t389 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t390 = load i64, ptr @"emit.internal:%digit-in-radix"
  call void @rt_check_callable(i64 %t390)
  %t391 = and i64 %t390, -8
  %t392 = inttoptr i64 %t391 to ptr
  %t393 = load i64, ptr %t392
  %t394 = inttoptr i64 %t393 to ptr
  %t395 = call fastcc i64%t394(i64 %t390, i64 2, i64 %t389, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t396 = icmp ne i64 %t395, 1
  br i1 %t396, label %then129, label %else130
then129:
  %t397 = or i64 %a1, 8
  %t398 = and i64 %t397, 7
  %t399 = icmp eq i64 %t398, 0
  br i1 %t399, label %fixfast131, label %fixslow132
fixfast131:
  %t400 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t401 = extractvalue {i64, i1} %t400, 0
  %t402 = extractvalue {i64, i1} %t400, 1
  br i1 %t402, label %fixslow132, label %fixmerge133
fixslow132:
  %t403 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge133
fixmerge133:
  %t404 = phi i64 [ %t401, %fixfast131 ], [ %t403, %fixslow132 ]
  %t405 = or i64 %a4, %a3
  %t406 = and i64 %t405, 7
  %t407 = icmp eq i64 %t406, 0
  br i1 %t407, label %fixfast134, label %fixslow135
fixfast134:
  %t408 = ashr i64 %a4, 3
  %t409 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t408, i64 %a3)
  %t410 = extractvalue {i64, i1} %t409, 0
  %t411 = extractvalue {i64, i1} %t409, 1
  br i1 %t411, label %fixslow135, label %fixmerge136
fixslow135:
  %t412 = call i64 @rt_mul(i64 %a4, i64 %a3)
  br label %fixmerge136
fixmerge136:
  %t413 = phi i64 [ %t410, %fixfast134 ], [ %t412, %fixslow135 ]
  %t414 = or i64 %t413, %t395
  %t415 = and i64 %t414, 7
  %t416 = icmp eq i64 %t415, 0
  br i1 %t416, label %fixfast137, label %fixslow138
fixfast137:
  %t417 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t413, i64 %t395)
  %t418 = extractvalue {i64, i1} %t417, 0
  %t419 = extractvalue {i64, i1} %t417, 1
  br i1 %t419, label %fixslow138, label %fixmerge139
fixslow138:
  %t420 = call i64 @rt_sub(i64 %t413, i64 %t395)
  br label %fixmerge139
fixmerge139:
  %t421 = phi i64 [ %t418, %fixfast137 ], [ %t420, %fixslow138 ]
  %t422 = load i64, ptr @"emit.internal:%radix-digits"
  call void @rt_check_callable(i64 %t422)
  %t423 = and i64 %t422, -8
  %t424 = inttoptr i64 %t423 to ptr
  %t425 = load i64, ptr %t424
  %t426 = inttoptr i64 %t425 to ptr
  %t427 = musttail call fastcc i64 %t426(i64 %t422, i64 5, i64 %a0, i64 %t404, i64 %a2, i64 %a3, i64 %t421, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t427
else130:
  ret i64 1
else128:
  ret i64 %a4
}

define fastcc i64 @"emit.internal:code:%string->int"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t432 = icmp eq i64 %argc, 2
  br i1 %t432, label %argok141, label %arityerr140
arityerr140:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.51)
  unreachable
argok141:
  %t433 = call i64 @rt_string_length(i64 %a0)
  %t434 = or i64 %t433, 0
  %t435 = and i64 %t434, 7
  %t436 = icmp eq i64 %t435, 0
  br i1 %t436, label %fixfast142, label %fixslow143
fixfast142:
  %t437 = icmp eq i64 %t433, 0
  %t438 = select i1 %t437, i64 257, i64 1
  br label %fixmerge144
fixslow143:
  %t439 = call i64 @rt_num_eq(i64 %t433, i64 0)
  br label %fixmerge144
fixmerge144:
  %t440 = phi i64 [ %t438, %fixfast142 ], [ %t439, %fixslow143 ]
  %t441 = icmp ne i64 %t440, 1
  br i1 %t441, label %then145, label %else146
then145:
  ret i64 1
else146:
  %t442 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t443 = call i64 @rt_char_to_integer(i64 %t442)
  %t444 = or i64 %t443, 360
  %t445 = and i64 %t444, 7
  %t446 = icmp eq i64 %t445, 0
  br i1 %t446, label %fixfast147, label %fixslow148
fixfast147:
  %t447 = icmp eq i64 %t443, 360
  %t448 = select i1 %t447, i64 257, i64 1
  br label %fixmerge149
fixslow148:
  %t449 = call i64 @rt_num_eq(i64 %t443, i64 360)
  br label %fixmerge149
fixmerge149:
  %t450 = phi i64 [ %t448, %fixfast147 ], [ %t449, %fixslow148 ]
  %t451 = icmp ne i64 %t450, 1
  br i1 %t451, label %then150, label %else151
then150:
  %t452 = or i64 8, %t433
  %t453 = and i64 %t452, 7
  %t454 = icmp eq i64 %t453, 0
  br i1 %t454, label %fixfast152, label %fixslow153
fixfast152:
  %t455 = icmp slt i64 8, %t433
  %t456 = select i1 %t455, i64 257, i64 1
  br label %fixmerge154
fixslow153:
  %t457 = call i64 @rt_lt(i64 8, i64 %t433)
  br label %fixmerge154
fixmerge154:
  %t458 = phi i64 [ %t456, %fixfast152 ], [ %t457, %fixslow153 ]
  %t459 = icmp ne i64 %t458, 1
  br i1 %t459, label %then155, label %else156
then155:
  %t460 = load i64, ptr @"emit.internal:%radix-digits"
  call void @rt_check_callable(i64 %t460)
  %t461 = and i64 %t460, -8
  %t462 = inttoptr i64 %t461 to ptr
  %t463 = load i64, ptr %t462
  %t464 = inttoptr i64 %t463 to ptr
  %t465 = musttail call fastcc i64 %t464(i64 %t460, i64 5, i64 %a0, i64 8, i64 %t433, i64 %a1, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t465
else156:
  ret i64 1
else151:
  %t466 = or i64 %t443, 344
  %t467 = and i64 %t466, 7
  %t468 = icmp eq i64 %t467, 0
  br i1 %t468, label %fixfast157, label %fixslow158
fixfast157:
  %t469 = icmp eq i64 %t443, 344
  %t470 = select i1 %t469, i64 257, i64 1
  br label %fixmerge159
fixslow158:
  %t471 = call i64 @rt_num_eq(i64 %t443, i64 344)
  br label %fixmerge159
fixmerge159:
  %t472 = phi i64 [ %t470, %fixfast157 ], [ %t471, %fixslow158 ]
  %t473 = icmp ne i64 %t472, 1
  br i1 %t473, label %then160, label %else161
then160:
  br label %merge162
else161:
  br label %merge162
merge162:
  %t474 = phi i64 [ 8, %then160 ], [ 0, %else161 ]
  %t475 = or i64 %t474, %t433
  %t476 = and i64 %t475, 7
  %t477 = icmp eq i64 %t476, 0
  br i1 %t477, label %fixfast163, label %fixslow164
fixfast163:
  %t478 = icmp slt i64 %t474, %t433
  %t479 = select i1 %t478, i64 257, i64 1
  br label %fixmerge165
fixslow164:
  %t480 = call i64 @rt_lt(i64 %t474, i64 %t433)
  br label %fixmerge165
fixmerge165:
  %t481 = phi i64 [ %t479, %fixfast163 ], [ %t480, %fixslow164 ]
  %t482 = icmp ne i64 %t481, 1
  br i1 %t482, label %then166, label %else167
then166:
  %t483 = load i64, ptr @"emit.internal:%radix-digits"
  call void @rt_check_callable(i64 %t483)
  %t484 = and i64 %t483, -8
  %t485 = inttoptr i64 %t484 to ptr
  %t486 = load i64, ptr %t485
  %t487 = inttoptr i64 %t486 to ptr
  %t488 = call fastcc i64%t487(i64 %t483, i64 5, i64 %a0, i64 %t474, i64 %t433, i64 %a1, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t489 = icmp ne i64 %t488, 1
  br i1 %t489, label %then168, label %else169
then168:
  %t490 = or i64 0, %t488
  %t491 = and i64 %t490, 7
  %t492 = icmp eq i64 %t491, 0
  br i1 %t492, label %fixfast170, label %fixslow171
fixfast170:
  %t493 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %t488)
  %t494 = extractvalue {i64, i1} %t493, 0
  %t495 = extractvalue {i64, i1} %t493, 1
  br i1 %t495, label %fixslow171, label %fixmerge172
fixslow171:
  %t496 = call i64 @rt_sub(i64 0, i64 %t488)
  br label %fixmerge172
fixmerge172:
  %t497 = phi i64 [ %t494, %fixfast170 ], [ %t496, %fixslow171 ]
  ret i64 %t497
else169:
  ret i64 1
else167:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:%unwind-to"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t503 = icmp eq i64 %argc, 1
  br i1 %t503, label %argok174, label %arityerr173
arityerr173:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.53)
  unreachable
argok174:
  %t504 = load i64, ptr @"emit.internal:*winds*"
  %t505 = call i64 @rt_eq_p(i64 %t504, i64 %a0)
  %t506 = icmp ne i64 %t505, 1
  br i1 %t506, label %then175, label %else176
then175:
  ret i64 257
else176:
  %t507 = load i64, ptr @"emit.internal:*winds*"
  %t508 = call i64 @rt_null_p(i64 %t507)
  %t509 = icmp ne i64 %t508, 1
  br i1 %t509, label %then177, label %else178
then177:
  ret i64 257
else178:
  %t510 = load i64, ptr @"emit.internal:*winds*"
  %t511 = call i64 @rt_car(i64 %t510)
  %t512 = load i64, ptr @"emit.internal:*winds*"
  %t513 = call i64 @rt_cdr(i64 %t512)
  %t514 = call i64 @rt_root(i64 %t513)
  store i64 %t514, ptr @"emit.internal:*winds*"
  %t515 = call i64 @rt_cdr(i64 %t511)
  call void @rt_check_callable(i64 %t515)
  %t516 = and i64 %t515, -8
  %t517 = inttoptr i64 %t516 to ptr
  %t518 = load i64, ptr %t517
  %t519 = inttoptr i64 %t518 to ptr
  %t520 = call fastcc i64%t519(i64 %t515, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t521 = load i64, ptr @"emit.internal:%unwind-to"
  call void @rt_check_callable(i64 %t521)
  %t522 = and i64 %t521, -8
  %t523 = inttoptr i64 %t522 to ptr
  %t524 = load i64, ptr %t523
  %t525 = inttoptr i64 %t524 to ptr
  %t526 = musttail call fastcc i64 %t525(i64 %t521, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t526
}

define fastcc i64 @"emit.internal:code:unwind-all!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t531 = icmp eq i64 %argc, 0
  br i1 %t531, label %argok180, label %arityerr179
arityerr179:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.55)
  unreachable
argok180:
  %t532 = load i64, ptr @"emit.internal:%unwind-to"
  call void @rt_check_callable(i64 %t532)
  %t533 = and i64 %t532, -8
  %t534 = inttoptr i64 %t533 to ptr
  %t535 = load i64, ptr %t534
  %t536 = inttoptr i64 %t535 to ptr
  %t537 = musttail call fastcc i64 %t536(i64 %t532, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t537
}

define fastcc i64 @"emit.internal:code_559"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t542 = icmp sge i64 %argc, 0
  br i1 %t542, label %argok182, label %arityerr181
arityerr181:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok182:
  %t543 = call ptr @rt_alloc_words(i64 8)
  %t544 = getelementptr i64, ptr %t543, i64 0
  store i64 %a0, ptr %t544
  %t545 = getelementptr i64, ptr %t543, i64 1
  store i64 %a1, ptr %t545
  %t546 = getelementptr i64, ptr %t543, i64 2
  store i64 %a2, ptr %t546
  %t547 = getelementptr i64, ptr %t543, i64 3
  store i64 %a3, ptr %t547
  %t548 = getelementptr i64, ptr %t543, i64 4
  store i64 %a4, ptr %t548
  %t549 = getelementptr i64, ptr %t543, i64 5
  store i64 %a5, ptr %t549
  %t550 = getelementptr i64, ptr %t543, i64 6
  store i64 %a6, ptr %t550
  %t551 = getelementptr i64, ptr %t543, i64 7
  store i64 %a7, ptr %t551
  %t552 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t543, ptr %overflow)
  %t553 = load i64, ptr @"emit.internal:*winds*"
  %t554 = call i64 @rt_cdr(i64 %t553)
  %t555 = call i64 @rt_root(i64 %t554)
  store i64 %t555, ptr @"emit.internal:*winds*"
  %t556 = and i64 %self, -8
  %t557 = inttoptr i64 %t556 to ptr
  %t558 = getelementptr i64, ptr %t557, i64 1
  %t559 = load i64, ptr %t558
  call void @rt_check_callable(i64 %t559)
  %t560 = and i64 %t559, -8
  %t561 = inttoptr i64 %t560 to ptr
  %t562 = load i64, ptr %t561
  %t563 = inttoptr i64 %t562 to ptr
  %t564 = call fastcc i64%t563(i64 %t559, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t565 = load i64, ptr @"emit.internal:values"
  call void @rt_check_callable(i64 %t565)
  %t566 = and i64 %t565, -8
  %t567 = inttoptr i64 %t566 to ptr
  %t568 = load i64, ptr %t567
  %t569 = inttoptr i64 %t568 to ptr
  %t570 = call i64 @rt_list_length(i64 %t552)
  %t571 = add i64 0, %t570
  %t572 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t552, i64 8)
  %t584 = getelementptr i64, ptr %t572, i64 0
  %t576 = load i64, ptr %t584
  %t585 = getelementptr i64, ptr %t572, i64 1
  %t577 = load i64, ptr %t585
  %t586 = getelementptr i64, ptr %t572, i64 2
  %t578 = load i64, ptr %t586
  %t587 = getelementptr i64, ptr %t572, i64 3
  %t579 = load i64, ptr %t587
  %t588 = getelementptr i64, ptr %t572, i64 4
  %t580 = load i64, ptr %t588
  %t589 = getelementptr i64, ptr %t572, i64 5
  %t581 = load i64, ptr %t589
  %t590 = getelementptr i64, ptr %t572, i64 6
  %t582 = load i64, ptr %t590
  %t591 = getelementptr i64, ptr %t572, i64 7
  %t583 = load i64, ptr %t591
  %t573 = icmp sgt i64 %t571, 8
  %t574 = getelementptr i64, ptr %t572, i64 8
  %t575 = select i1 %t573, ptr %t574, ptr null
  %t592 = musttail call fastcc i64 %t569(i64 %t565, i64 %t571, i64 %t576, i64 %t577, i64 %t578, i64 %t579, i64 %t580, i64 %t581, i64 %t582, i64 %t583, ptr %t575)
  ret i64 %t592
}

define fastcc i64 @"min-entry:$emit.internal$ccode_559"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t593 = load i64, ptr @"emit.internal:*winds*"
  %t594 = call i64 @rt_cdr(i64 %t593)
  %t595 = call i64 @rt_root(i64 %t594)
  store i64 %t595, ptr @"emit.internal:*winds*"
  %t596 = and i64 %self, -8
  %t597 = inttoptr i64 %t596 to ptr
  %t598 = getelementptr i64, ptr %t597, i64 1
  %t599 = load i64, ptr %t598
  call void @rt_check_callable(i64 %t599)
  %t600 = and i64 %t599, -8
  %t601 = inttoptr i64 %t600 to ptr
  %t602 = load i64, ptr %t601
  %t603 = inttoptr i64 %t602 to ptr
  %t604 = call fastcc i64%t603(i64 %t599, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t605 = load i64, ptr @"emit.internal:values"
  call void @rt_check_callable(i64 %t605)
  %t606 = and i64 %t605, -8
  %t607 = inttoptr i64 %t606 to ptr
  %t608 = load i64, ptr %t607
  %t609 = inttoptr i64 %t608 to ptr
  %t610 = call i64 @rt_list_length(i64 2)
  %t611 = add i64 0, %t610
  %t612 = call ptr @rt_apply_argv(i64 0, ptr null, i64 2, i64 8)
  %t624 = getelementptr i64, ptr %t612, i64 0
  %t616 = load i64, ptr %t624
  %t625 = getelementptr i64, ptr %t612, i64 1
  %t617 = load i64, ptr %t625
  %t626 = getelementptr i64, ptr %t612, i64 2
  %t618 = load i64, ptr %t626
  %t627 = getelementptr i64, ptr %t612, i64 3
  %t619 = load i64, ptr %t627
  %t628 = getelementptr i64, ptr %t612, i64 4
  %t620 = load i64, ptr %t628
  %t629 = getelementptr i64, ptr %t612, i64 5
  %t621 = load i64, ptr %t629
  %t630 = getelementptr i64, ptr %t612, i64 6
  %t622 = load i64, ptr %t630
  %t631 = getelementptr i64, ptr %t612, i64 7
  %t623 = load i64, ptr %t631
  %t613 = icmp sgt i64 %t611, 8
  %t614 = getelementptr i64, ptr %t612, i64 8
  %t615 = select i1 %t613, ptr %t614, ptr null
  %t632 = musttail call fastcc i64 %t609(i64 %t605, i64 %t611, i64 %t616, i64 %t617, i64 %t618, i64 %t619, i64 %t620, i64 %t621, i64 %t622, i64 %t623, ptr %t615)
  ret i64 %t632
}

define fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t633 = icmp eq i64 %argc, 3
  br i1 %t633, label %argok184, label %arityerr183
arityerr183:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.57)
  unreachable
argok184:
  call void @rt_check_callable(i64 %a0)
  %t634 = and i64 %a0, -8
  %t635 = inttoptr i64 %t634 to ptr
  %t636 = load i64, ptr %t635
  %t637 = inttoptr i64 %t636 to ptr
  %t638 = call fastcc i64%t637(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t639 = call i64 @rt_cons(i64 %a0, i64 %a2)
  %t640 = load i64, ptr @"emit.internal:*winds*"
  %t641 = call i64 @rt_cons(i64 %t639, i64 %t640)
  %t642 = call i64 @rt_root(i64 %t641)
  store i64 %t642, ptr @"emit.internal:*winds*"
  %t643 = call ptr @rt_alloc_words(i64 2)
  %t644 = ptrtoint ptr %t643 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_559" to i64), ptr %t643
  %t645 = getelementptr i64, ptr %t643, i64 1
  store i64 %a2, ptr %t645
  %t646 = or i64 %t644, 4
  %t647 = load i64, ptr @"emit.internal:call-with-values"
  call void @rt_check_callable(i64 %t647)
  %t648 = and i64 %t647, -8
  %t649 = inttoptr i64 %t648 to ptr
  %t650 = load i64, ptr %t649
  %t651 = inttoptr i64 %t650 to ptr
  %t652 = musttail call fastcc i64 %t651(i64 %t647, i64 2, i64 %a1, i64 %t646, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t652
}

define fastcc i64 @"emit.internal:code_567"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t657 = icmp eq i64 %argc, 2
  br i1 %t657, label %argok186, label %arityerr185
arityerr185:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.59)
  unreachable
argok186:
  %t658 = call i64 @rt_null_p(i64 %a0)
  %t659 = icmp ne i64 %t658, 1
  br i1 %t659, label %then187, label %else188
then187:
  %t660 = and i64 %self, -8
  %t661 = inttoptr i64 %t660 to ptr
  %t662 = getelementptr i64, ptr %t661, i64 1
  %t663 = load i64, ptr %t662
  ret i64 %t663
else188:
  %t664 = and i64 %self, -8
  %t665 = inttoptr i64 %t664 to ptr
  %t666 = getelementptr i64, ptr %t665, i64 1
  %t667 = load i64, ptr %t666
  %t668 = call i64 @rt_car(i64 %a0)
  %t669 = call i64 @rt_vector_set(i64 %t667, i64 %a1, i64 %t668)
  %t670 = call i64 @rt_cdr(i64 %a0)
  %t671 = or i64 %a1, 8
  %t672 = and i64 %t671, 7
  %t673 = icmp eq i64 %t672, 0
  br i1 %t673, label %fixfast189, label %fixslow190
fixfast189:
  %t674 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t675 = extractvalue {i64, i1} %t674, 0
  %t676 = extractvalue {i64, i1} %t674, 1
  br i1 %t676, label %fixslow190, label %fixmerge191
fixslow190:
  %t677 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge191
fixmerge191:
  %t678 = phi i64 [ %t675, %fixfast189 ], [ %t677, %fixslow190 ]
  %t679 = musttail call fastcc i64 @"emit.internal:code_567"(i64 %self, i64 2, i64 %t670, i64 %t678, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t679
}

define fastcc i64 @"emit.internal:code:list->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t680 = icmp eq i64 %argc, 1
  br i1 %t680, label %argok193, label %arityerr192
arityerr192:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.61)
  unreachable
argok193:
  %t681 = load i64, ptr @"emit.internal:length"
  call void @rt_check_callable(i64 %t681)
  %t682 = and i64 %t681, -8
  %t683 = inttoptr i64 %t682 to ptr
  %t684 = load i64, ptr %t683
  %t685 = inttoptr i64 %t684 to ptr
  %t686 = call fastcc i64%t685(i64 %t681, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t687 = call i64 @rt_make_vector(i64 %t686, i64 0)
  %t688 = call ptr @rt_alloc_words(i64 3)
  %t689 = ptrtoint ptr %t688 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_567" to i64), ptr %t688
  %t690 = or i64 %t689, 4
  %t691 = getelementptr i64, ptr %t688, i64 1
  store i64 %t687, ptr %t691
  %t692 = getelementptr i64, ptr %t688, i64 2
  store i64 %t690, ptr %t692
  %t693 = musttail call fastcc i64 @"emit.internal:code_567"(i64 %t690, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t693
}

define fastcc i64 @"emit.internal:code_575"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t698 = icmp eq i64 %argc, 2
  br i1 %t698, label %argok195, label %arityerr194
arityerr194:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.63)
  unreachable
argok195:
  %t699 = call i64 @rt_null_p(i64 %a0)
  %t700 = icmp ne i64 %t699, 1
  br i1 %t700, label %then196, label %else197
then196:
  %t701 = and i64 %self, -8
  %t702 = inttoptr i64 %t701 to ptr
  %t703 = getelementptr i64, ptr %t702, i64 1
  %t704 = load i64, ptr %t703
  ret i64 %t704
else197:
  %t705 = and i64 %self, -8
  %t706 = inttoptr i64 %t705 to ptr
  %t707 = getelementptr i64, ptr %t706, i64 1
  %t708 = load i64, ptr %t707
  %t709 = call i64 @rt_car(i64 %a0)
  %t710 = call i64 @rt_bytevector_u8_set(i64 %t708, i64 %a1, i64 %t709)
  %t711 = call i64 @rt_cdr(i64 %a0)
  %t712 = or i64 %a1, 8
  %t713 = and i64 %t712, 7
  %t714 = icmp eq i64 %t713, 0
  br i1 %t714, label %fixfast198, label %fixslow199
fixfast198:
  %t715 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t716 = extractvalue {i64, i1} %t715, 0
  %t717 = extractvalue {i64, i1} %t715, 1
  br i1 %t717, label %fixslow199, label %fixmerge200
fixslow199:
  %t718 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge200
fixmerge200:
  %t719 = phi i64 [ %t716, %fixfast198 ], [ %t718, %fixslow199 ]
  %t720 = musttail call fastcc i64 @"emit.internal:code_575"(i64 %self, i64 2, i64 %t711, i64 %t719, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t720
}

define fastcc i64 @"emit.internal:code:list->bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t721 = icmp eq i64 %argc, 1
  br i1 %t721, label %argok202, label %arityerr201
arityerr201:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.65)
  unreachable
argok202:
  %t722 = load i64, ptr @"emit.internal:length"
  call void @rt_check_callable(i64 %t722)
  %t723 = and i64 %t722, -8
  %t724 = inttoptr i64 %t723 to ptr
  %t725 = load i64, ptr %t724
  %t726 = inttoptr i64 %t725 to ptr
  %t727 = call fastcc i64%t726(i64 %t722, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t728 = call i64 @rt_make_bytevector(i64 %t727, i64 0)
  %t729 = call ptr @rt_alloc_words(i64 3)
  %t730 = ptrtoint ptr %t729 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_575" to i64), ptr %t729
  %t731 = or i64 %t730, 4
  %t732 = getelementptr i64, ptr %t729, i64 1
  store i64 %t728, ptr %t732
  %t733 = getelementptr i64, ptr %t729, i64 2
  store i64 %t731, ptr %t733
  %t734 = musttail call fastcc i64 @"emit.internal:code_575"(i64 %t731, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t734
}

define fastcc i64 @"emit.internal:code:values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t739 = icmp sge i64 %argc, 0
  br i1 %t739, label %argok204, label %arityerr203
arityerr203:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.67)
  unreachable
argok204:
  %t740 = call ptr @rt_alloc_words(i64 8)
  %t741 = getelementptr i64, ptr %t740, i64 0
  store i64 %a0, ptr %t741
  %t742 = getelementptr i64, ptr %t740, i64 1
  store i64 %a1, ptr %t742
  %t743 = getelementptr i64, ptr %t740, i64 2
  store i64 %a2, ptr %t743
  %t744 = getelementptr i64, ptr %t740, i64 3
  store i64 %a3, ptr %t744
  %t745 = getelementptr i64, ptr %t740, i64 4
  store i64 %a4, ptr %t745
  %t746 = getelementptr i64, ptr %t740, i64 5
  store i64 %a5, ptr %t746
  %t747 = getelementptr i64, ptr %t740, i64 6
  store i64 %a6, ptr %t747
  %t748 = getelementptr i64, ptr %t740, i64 7
  store i64 %a7, ptr %t748
  %t749 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t740, ptr %overflow)
  %t750 = call i64 @rt_pair_p(i64 %t749)
  %t751 = icmp ne i64 %t750, 1
  br i1 %t751, label %then205, label %else206
then205:
  %t752 = call i64 @rt_cdr(i64 %t749)
  %t753 = call i64 @rt_null_p(i64 %t752)
  br label %merge207
else206:
  br label %merge207
merge207:
  %t754 = phi i64 [ %t753, %then205 ], [ 1, %else206 ]
  %t755 = icmp ne i64 %t754, 1
  br i1 %t755, label %then208, label %else209
then208:
  %t756 = call i64 @rt_car(i64 %t749)
  ret i64 %t756
else209:
  %t757 = call i64 @rt_list_to_mv(i64 %t749)
  ret i64 %t757
}

define fastcc i64 @"min-entry:$emit.internal$ccode$cvalues"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t758 = call i64 @rt_pair_p(i64 2)
  %t759 = icmp ne i64 %t758, 1
  br i1 %t759, label %then210, label %else211
then210:
  %t760 = call i64 @rt_cdr(i64 2)
  %t761 = call i64 @rt_null_p(i64 %t760)
  br label %merge212
else211:
  br label %merge212
merge212:
  %t762 = phi i64 [ %t761, %then210 ], [ 1, %else211 ]
  %t763 = icmp ne i64 %t762, 1
  br i1 %t763, label %then213, label %else214
then213:
  %t764 = call i64 @rt_car(i64 2)
  ret i64 %t764
else214:
  %t765 = call i64 @rt_list_to_mv(i64 2)
  ret i64 %t765
}

define fastcc i64 @"emit.internal:code:call-with-values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t770 = icmp eq i64 %argc, 2
  br i1 %t770, label %argok216, label %arityerr215
arityerr215:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.69)
  unreachable
argok216:
  call void @rt_check_callable(i64 %a0)
  %t771 = and i64 %a0, -8
  %t772 = inttoptr i64 %t771 to ptr
  %t773 = load i64, ptr %t772
  %t774 = inttoptr i64 %t773 to ptr
  %t775 = call fastcc i64%t774(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t776 = call i64 @rt_mv_p(i64 %t775)
  %t777 = icmp ne i64 %t776, 1
  br i1 %t777, label %then217, label %else218
then217:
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
else218:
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
  %t815 = icmp eq i64 %argc, 1
  br i1 %t815, label %argok220, label %arityerr219
arityerr219:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.71)
  unreachable
argok220:
  %t816 = call i64 @rt_char_to_integer(i64 %a0)
  %t817 = or i64 %t816, 256
  %t818 = and i64 %t817, 7
  %t819 = icmp eq i64 %t818, 0
  br i1 %t819, label %fixfast221, label %fixslow222
fixfast221:
  %t820 = icmp eq i64 %t816, 256
  %t821 = select i1 %t820, i64 257, i64 1
  br label %fixmerge223
fixslow222:
  %t822 = call i64 @rt_num_eq(i64 %t816, i64 256)
  br label %fixmerge223
fixmerge223:
  %t823 = phi i64 [ %t821, %fixfast221 ], [ %t822, %fixslow222 ]
  %t824 = icmp ne i64 %t823, 1
  br i1 %t824, label %then224, label %else225
then224:
  ret i64 %t823
else225:
  %t825 = or i64 %t816, 72
  %t826 = and i64 %t825, 7
  %t827 = icmp eq i64 %t826, 0
  br i1 %t827, label %fixfast226, label %fixslow227
fixfast226:
  %t828 = icmp eq i64 %t816, 72
  %t829 = select i1 %t828, i64 257, i64 1
  br label %fixmerge228
fixslow227:
  %t830 = call i64 @rt_num_eq(i64 %t816, i64 72)
  br label %fixmerge228
fixmerge228:
  %t831 = phi i64 [ %t829, %fixfast226 ], [ %t830, %fixslow227 ]
  %t832 = icmp ne i64 %t831, 1
  br i1 %t832, label %then229, label %else230
then229:
  ret i64 %t831
else230:
  %t833 = or i64 %t816, 80
  %t834 = and i64 %t833, 7
  %t835 = icmp eq i64 %t834, 0
  br i1 %t835, label %fixfast231, label %fixslow232
fixfast231:
  %t836 = icmp eq i64 %t816, 80
  %t837 = select i1 %t836, i64 257, i64 1
  br label %fixmerge233
fixslow232:
  %t838 = call i64 @rt_num_eq(i64 %t816, i64 80)
  br label %fixmerge233
fixmerge233:
  %t839 = phi i64 [ %t837, %fixfast231 ], [ %t838, %fixslow232 ]
  %t840 = icmp ne i64 %t839, 1
  br i1 %t840, label %then234, label %else235
then234:
  ret i64 %t839
else235:
  %t841 = or i64 %t816, 104
  %t842 = and i64 %t841, 7
  %t843 = icmp eq i64 %t842, 0
  br i1 %t843, label %fixfast236, label %fixslow237
fixfast236:
  %t844 = icmp eq i64 %t816, 104
  %t845 = select i1 %t844, i64 257, i64 1
  br label %fixmerge238
fixslow237:
  %t846 = call i64 @rt_num_eq(i64 %t816, i64 104)
  br label %fixmerge238
fixmerge238:
  %t847 = phi i64 [ %t845, %fixfast236 ], [ %t846, %fixslow237 ]
  %t848 = icmp ne i64 %t847, 1
  br i1 %t848, label %then239, label %else240
then239:
  ret i64 %t847
else240:
  %t849 = or i64 %t816, 96
  %t850 = and i64 %t849, 7
  %t851 = icmp eq i64 %t850, 0
  br i1 %t851, label %fixfast241, label %fixslow242
fixfast241:
  %t852 = icmp eq i64 %t816, 96
  %t853 = select i1 %t852, i64 257, i64 1
  br label %fixmerge243
fixslow242:
  %t854 = call i64 @rt_num_eq(i64 %t816, i64 96)
  br label %fixmerge243
fixmerge243:
  %t855 = phi i64 [ %t853, %fixfast241 ], [ %t854, %fixslow242 ]
  %t856 = icmp ne i64 %t855, 1
  br i1 %t856, label %then244, label %else245
then244:
  ret i64 %t855
else245:
  %t857 = or i64 %t816, 88
  %t858 = and i64 %t857, 7
  %t859 = icmp eq i64 %t858, 0
  br i1 %t859, label %fixfast246, label %fixslow247
fixfast246:
  %t860 = icmp eq i64 %t816, 88
  %t861 = select i1 %t860, i64 257, i64 1
  br label %fixmerge248
fixslow247:
  %t862 = call i64 @rt_num_eq(i64 %t816, i64 88)
  br label %fixmerge248
fixmerge248:
  %t863 = phi i64 [ %t861, %fixfast246 ], [ %t862, %fixslow247 ]
  ret i64 %t863
}

define fastcc i64 @"emit.internal:code:rd-digit?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t868 = icmp eq i64 %argc, 1
  br i1 %t868, label %argok250, label %arityerr249
arityerr249:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.73)
  unreachable
argok250:
  %t869 = call i64 @rt_char_to_integer(i64 %a0)
  %t870 = or i64 376, %t869
  %t871 = and i64 %t870, 7
  %t872 = icmp eq i64 %t871, 0
  br i1 %t872, label %fixfast251, label %fixslow252
fixfast251:
  %t873 = icmp slt i64 376, %t869
  %t874 = select i1 %t873, i64 257, i64 1
  br label %fixmerge253
fixslow252:
  %t875 = call i64 @rt_lt(i64 376, i64 %t869)
  br label %fixmerge253
fixmerge253:
  %t876 = phi i64 [ %t874, %fixfast251 ], [ %t875, %fixslow252 ]
  %t877 = icmp ne i64 %t876, 1
  br i1 %t877, label %then254, label %else255
then254:
  %t878 = or i64 %t869, 464
  %t879 = and i64 %t878, 7
  %t880 = icmp eq i64 %t879, 0
  br i1 %t880, label %fixfast256, label %fixslow257
fixfast256:
  %t881 = icmp slt i64 %t869, 464
  %t882 = select i1 %t881, i64 257, i64 1
  br label %fixmerge258
fixslow257:
  %t883 = call i64 @rt_lt(i64 %t869, i64 464)
  br label %fixmerge258
fixmerge258:
  %t884 = phi i64 [ %t882, %fixfast256 ], [ %t883, %fixslow257 ]
  ret i64 %t884
else255:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-delim?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t889 = icmp eq i64 %argc, 1
  br i1 %t889, label %argok260, label %arityerr259
arityerr259:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.75)
  unreachable
argok260:
  %t890 = call i64 @rt_char_to_integer(i64 %a0)
  %t891 = load i64, ptr @"emit.internal:rd-ws?"
  call void @rt_check_callable(i64 %t891)
  %t892 = and i64 %t891, -8
  %t893 = inttoptr i64 %t892 to ptr
  %t894 = load i64, ptr %t893
  %t895 = inttoptr i64 %t894 to ptr
  %t896 = call fastcc i64%t895(i64 %t891, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t897 = icmp ne i64 %t896, 1
  br i1 %t897, label %then261, label %else262
then261:
  ret i64 %t896
else262:
  %t898 = or i64 %t890, 320
  %t899 = and i64 %t898, 7
  %t900 = icmp eq i64 %t899, 0
  br i1 %t900, label %fixfast263, label %fixslow264
fixfast263:
  %t901 = icmp eq i64 %t890, 320
  %t902 = select i1 %t901, i64 257, i64 1
  br label %fixmerge265
fixslow264:
  %t903 = call i64 @rt_num_eq(i64 %t890, i64 320)
  br label %fixmerge265
fixmerge265:
  %t904 = phi i64 [ %t902, %fixfast263 ], [ %t903, %fixslow264 ]
  %t905 = icmp ne i64 %t904, 1
  br i1 %t905, label %then266, label %else267
then266:
  ret i64 %t904
else267:
  %t906 = or i64 %t890, 328
  %t907 = and i64 %t906, 7
  %t908 = icmp eq i64 %t907, 0
  br i1 %t908, label %fixfast268, label %fixslow269
fixfast268:
  %t909 = icmp eq i64 %t890, 328
  %t910 = select i1 %t909, i64 257, i64 1
  br label %fixmerge270
fixslow269:
  %t911 = call i64 @rt_num_eq(i64 %t890, i64 328)
  br label %fixmerge270
fixmerge270:
  %t912 = phi i64 [ %t910, %fixfast268 ], [ %t911, %fixslow269 ]
  %t913 = icmp ne i64 %t912, 1
  br i1 %t913, label %then271, label %else272
then271:
  ret i64 %t912
else272:
  %t914 = or i64 %t890, 728
  %t915 = and i64 %t914, 7
  %t916 = icmp eq i64 %t915, 0
  br i1 %t916, label %fixfast273, label %fixslow274
fixfast273:
  %t917 = icmp eq i64 %t890, 728
  %t918 = select i1 %t917, i64 257, i64 1
  br label %fixmerge275
fixslow274:
  %t919 = call i64 @rt_num_eq(i64 %t890, i64 728)
  br label %fixmerge275
fixmerge275:
  %t920 = phi i64 [ %t918, %fixfast273 ], [ %t919, %fixslow274 ]
  %t921 = icmp ne i64 %t920, 1
  br i1 %t921, label %then276, label %else277
then276:
  ret i64 %t920
else277:
  %t922 = or i64 %t890, 744
  %t923 = and i64 %t922, 7
  %t924 = icmp eq i64 %t923, 0
  br i1 %t924, label %fixfast278, label %fixslow279
fixfast278:
  %t925 = icmp eq i64 %t890, 744
  %t926 = select i1 %t925, i64 257, i64 1
  br label %fixmerge280
fixslow279:
  %t927 = call i64 @rt_num_eq(i64 %t890, i64 744)
  br label %fixmerge280
fixmerge280:
  %t928 = phi i64 [ %t926, %fixfast278 ], [ %t927, %fixslow279 ]
  %t929 = icmp ne i64 %t928, 1
  br i1 %t929, label %then281, label %else282
then281:
  ret i64 %t928
else282:
  %t930 = or i64 %t890, 272
  %t931 = and i64 %t930, 7
  %t932 = icmp eq i64 %t931, 0
  br i1 %t932, label %fixfast283, label %fixslow284
fixfast283:
  %t933 = icmp eq i64 %t890, 272
  %t934 = select i1 %t933, i64 257, i64 1
  br label %fixmerge285
fixslow284:
  %t935 = call i64 @rt_num_eq(i64 %t890, i64 272)
  br label %fixmerge285
fixmerge285:
  %t936 = phi i64 [ %t934, %fixfast283 ], [ %t935, %fixslow284 ]
  %t937 = icmp ne i64 %t936, 1
  br i1 %t937, label %then286, label %else287
then286:
  ret i64 %t936
else287:
  %t938 = or i64 %t890, 472
  %t939 = and i64 %t938, 7
  %t940 = icmp eq i64 %t939, 0
  br i1 %t940, label %fixfast288, label %fixslow289
fixfast288:
  %t941 = icmp eq i64 %t890, 472
  %t942 = select i1 %t941, i64 257, i64 1
  br label %fixmerge290
fixslow289:
  %t943 = call i64 @rt_num_eq(i64 %t890, i64 472)
  br label %fixmerge290
fixmerge290:
  %t944 = phi i64 [ %t942, %fixfast288 ], [ %t943, %fixslow289 ]
  ret i64 %t944
}

define fastcc i64 @"emit.internal:code:rd-fail-code"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t949 = icmp eq i64 %argc, 1
  br i1 %t949, label %argok292, label %arityerr291
arityerr291:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.77)
  unreachable
argok292:
  %t950 = or i64 -24, %a0
  %t951 = and i64 %t950, 7
  %t952 = icmp eq i64 %t951, 0
  br i1 %t952, label %fixfast293, label %fixslow294
fixfast293:
  %t953 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 -24, i64 %a0)
  %t954 = extractvalue {i64, i1} %t953, 0
  %t955 = extractvalue {i64, i1} %t953, 1
  br i1 %t955, label %fixslow294, label %fixmerge295
fixslow294:
  %t956 = call i64 @rt_sub(i64 -24, i64 %a0)
  br label %fixmerge295
fixmerge295:
  %t957 = phi i64 [ %t954, %fixfast293 ], [ %t956, %fixslow294 ]
  ret i64 %t957
}

define fastcc i64 @"emit.internal:code:rd-fail?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t962 = icmp eq i64 %argc, 1
  br i1 %t962, label %argok297, label %arityerr296
arityerr296:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.79)
  unreachable
argok297:
  %t963 = or i64 %a0, 0
  %t964 = and i64 %t963, 7
  %t965 = icmp eq i64 %t964, 0
  br i1 %t965, label %fixfast298, label %fixslow299
fixfast298:
  %t966 = icmp slt i64 %a0, 0
  %t967 = select i1 %t966, i64 257, i64 1
  br label %fixmerge300
fixslow299:
  %t968 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge300
fixmerge300:
  %t969 = phi i64 [ %t967, %fixfast298 ], [ %t968, %fixslow299 ]
  ret i64 %t969
}

define fastcc i64 @"emit.internal:code:rd-fail-pos"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t974 = icmp eq i64 %argc, 1
  br i1 %t974, label %argok302, label %arityerr301
arityerr301:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.81)
  unreachable
argok302:
  %t975 = or i64 0, %a0
  %t976 = and i64 %t975, 7
  %t977 = icmp eq i64 %t976, 0
  br i1 %t977, label %fixfast303, label %fixslow304
fixfast303:
  %t978 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t979 = extractvalue {i64, i1} %t978, 0
  %t980 = extractvalue {i64, i1} %t978, 1
  br i1 %t980, label %fixslow304, label %fixmerge305
fixslow304:
  %t981 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge305
fixmerge305:
  %t982 = phi i64 [ %t979, %fixfast303 ], [ %t981, %fixslow304 ]
  %t983 = or i64 %t982, 24
  %t984 = and i64 %t983, 7
  %t985 = icmp eq i64 %t984, 0
  br i1 %t985, label %fixfast306, label %fixslow307
fixfast306:
  %t986 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t982, i64 24)
  %t987 = extractvalue {i64, i1} %t986, 0
  %t988 = extractvalue {i64, i1} %t986, 1
  br i1 %t988, label %fixslow307, label %fixmerge308
fixslow307:
  %t989 = call i64 @rt_sub(i64 %t982, i64 24)
  br label %fixmerge308
fixmerge308:
  %t990 = phi i64 [ %t987, %fixfast306 ], [ %t989, %fixslow307 ]
  ret i64 %t990
}

define fastcc i64 @"emit.internal:code:rd-fail"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t995 = icmp eq i64 %argc, 2
  br i1 %t995, label %argok310, label %arityerr309
arityerr309:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.83)
  unreachable
argok310:
  %t996 = load i64, ptr @"emit.internal:rd-fail-code"
  call void @rt_check_callable(i64 %t996)
  %t997 = and i64 %t996, -8
  %t998 = inttoptr i64 %t997 to ptr
  %t999 = load i64, ptr %t998
  %t1000 = inttoptr i64 %t999 to ptr
  %t1001 = call fastcc i64%t1000(i64 %t996, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1002 = call i64 @rt_cons(i64 %a0, i64 %t1001)
  ret i64 %t1002
}

define fastcc i64 @"emit.internal:code:rd-state"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1007 = icmp eq i64 %argc, 1
  br i1 %t1007, label %argok312, label %arityerr311
arityerr311:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.85)
  unreachable
argok312:
  %t1008 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t1008)
  %t1009 = and i64 %t1008, -8
  %t1010 = inttoptr i64 %t1009 to ptr
  %t1011 = load i64, ptr %t1010
  %t1012 = inttoptr i64 %t1011 to ptr
  %t1013 = call fastcc i64%t1012(i64 %t1008, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1014 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t1014)
  %t1015 = and i64 %t1014, -8
  %t1016 = inttoptr i64 %t1015 to ptr
  %t1017 = load i64, ptr %t1016
  %t1018 = inttoptr i64 %t1017 to ptr
  %t1019 = call fastcc i64%t1018(i64 %t1014, i64 1, i64 %t1013, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1020 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t1020)
  %t1021 = and i64 %t1020, -8
  %t1022 = inttoptr i64 %t1021 to ptr
  %t1023 = load i64, ptr %t1022
  %t1024 = inttoptr i64 %t1023 to ptr
  %t1025 = call fastcc i64%t1024(i64 %t1020, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1026 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t1026)
  %t1027 = and i64 %t1026, -8
  %t1028 = inttoptr i64 %t1027 to ptr
  %t1029 = load i64, ptr %t1028
  %t1030 = inttoptr i64 %t1029 to ptr
  %t1031 = call fastcc i64%t1030(i64 %t1026, i64 1, i64 %t1025, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1032 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t1032)
  %t1033 = and i64 %t1032, -8
  %t1034 = inttoptr i64 %t1033 to ptr
  %t1035 = load i64, ptr %t1034
  %t1036 = inttoptr i64 %t1035 to ptr
  %t1037 = call fastcc i64%t1036(i64 %t1032, i64 3, i64 %t1019, i64 2, i64 %t1031, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1038 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t1038)
  %t1039 = and i64 %t1038, -8
  %t1040 = inttoptr i64 %t1039 to ptr
  %t1041 = load i64, ptr %t1040
  %t1042 = inttoptr i64 %t1041 to ptr
  %t1043 = musttail call fastcc i64 %t1042(i64 %t1038, i64 1, i64 %t1037, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1043
}

define fastcc i64 @"emit.internal:code:rd-state-from-cell"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1048 = icmp eq i64 %argc, 1
  br i1 %t1048, label %argok314, label %arityerr313
arityerr313:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.87)
  unreachable
argok314:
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
  %t1066 = call fastcc i64%t1065(i64 %t1061, i64 3, i64 %a0, i64 2, i64 %t1060, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1067 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t1067)
  %t1068 = and i64 %t1067, -8
  %t1069 = inttoptr i64 %t1068 to ptr
  %t1070 = load i64, ptr %t1069
  %t1071 = inttoptr i64 %t1070 to ptr
  %t1072 = musttail call fastcc i64 %t1071(i64 %t1067, i64 1, i64 %t1066, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1072
}

define fastcc i64 @"emit.internal:code:rd-state-child"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1077 = icmp eq i64 %argc, 1
  br i1 %t1077, label %argok316, label %arityerr315
arityerr315:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.89)
  unreachable
argok316:
  %t1078 = call i64 @rt_vector_ref(i64 %a0, i64 0)
  %t1079 = load i64, ptr @"emit.internal:rd-state-from-cell"
  call void @rt_check_callable(i64 %t1079)
  %t1080 = and i64 %t1079, -8
  %t1081 = inttoptr i64 %t1080 to ptr
  %t1082 = load i64, ptr %t1081
  %t1083 = inttoptr i64 %t1082 to ptr
  %t1084 = musttail call fastcc i64 %t1083(i64 %t1079, i64 1, i64 %t1078, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1084
}

define fastcc i64 @"emit.internal:code:rd-fold?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1089 = icmp eq i64 %argc, 1
  br i1 %t1089, label %argok318, label %arityerr317
arityerr317:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.91)
  unreachable
argok318:
  %t1090 = call i64 @rt_vector_ref(i64 %a0, i64 0)
  %t1091 = call i64 @rt_vector_ref(i64 %t1090, i64 0)
  ret i64 %t1091
}

define fastcc i64 @"emit.internal:code:rd-set-fold!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1096 = icmp eq i64 %argc, 2
  br i1 %t1096, label %argok320, label %arityerr319
arityerr319:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.93)
  unreachable
argok320:
  %t1097 = call i64 @rt_vector_ref(i64 %a0, i64 0)
  %t1098 = call i64 @rt_vector_set(i64 %t1097, i64 0, i64 %a1)
  ret i64 %t1098
}

define fastcc i64 @"emit.internal:code_667"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1103 = icmp eq i64 %argc, 1
  br i1 %t1103, label %argok322, label %arityerr321
arityerr321:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.95)
  unreachable
argok322:
  %t1104 = and i64 %self, -8
  %t1105 = inttoptr i64 %t1104 to ptr
  %t1106 = getelementptr i64, ptr %t1105, i64 1
  %t1107 = load i64, ptr %t1106
  %t1108 = or i64 %a0, %t1107
  %t1109 = and i64 %t1108, 7
  %t1110 = icmp eq i64 %t1109, 0
  br i1 %t1110, label %fixfast323, label %fixslow324
fixfast323:
  %t1111 = icmp eq i64 %a0, %t1107
  %t1112 = select i1 %t1111, i64 257, i64 1
  br label %fixmerge325
fixslow324:
  %t1113 = call i64 @rt_num_eq(i64 %a0, i64 %t1107)
  br label %fixmerge325
fixmerge325:
  %t1114 = phi i64 [ %t1112, %fixfast323 ], [ %t1113, %fixslow324 ]
  %t1115 = icmp ne i64 %t1114, 1
  br i1 %t1115, label %then326, label %else327
then326:
  ret i64 257
else327:
  %t1116 = and i64 %self, -8
  %t1117 = inttoptr i64 %t1116 to ptr
  %t1118 = getelementptr i64, ptr %t1117, i64 2
  %t1119 = load i64, ptr %t1118
  %t1120 = and i64 %self, -8
  %t1121 = inttoptr i64 %t1120 to ptr
  %t1122 = getelementptr i64, ptr %t1121, i64 3
  %t1123 = load i64, ptr %t1122
  %t1124 = or i64 %t1123, %a0
  %t1125 = and i64 %t1124, 7
  %t1126 = icmp eq i64 %t1125, 0
  br i1 %t1126, label %fixfast328, label %fixslow329
fixfast328:
  %t1127 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t1123, i64 %a0)
  %t1128 = extractvalue {i64, i1} %t1127, 0
  %t1129 = extractvalue {i64, i1} %t1127, 1
  br i1 %t1129, label %fixslow329, label %fixmerge330
fixslow329:
  %t1130 = call i64 @rt_add(i64 %t1123, i64 %a0)
  br label %fixmerge330
fixmerge330:
  %t1131 = phi i64 [ %t1128, %fixfast328 ], [ %t1130, %fixslow329 ]
  %t1132 = call i64 @rt_string_ref(i64 %t1119, i64 %t1131)
  %t1133 = call i64 @rt_char_to_integer(i64 %t1132)
  %t1134 = and i64 %self, -8
  %t1135 = inttoptr i64 %t1134 to ptr
  %t1136 = getelementptr i64, ptr %t1135, i64 4
  %t1137 = load i64, ptr %t1136
  %t1138 = call i64 @rt_string_ref(i64 %t1137, i64 %a0)
  %t1139 = call i64 @rt_char_to_integer(i64 %t1138)
  %t1140 = or i64 %t1133, %t1139
  %t1141 = and i64 %t1140, 7
  %t1142 = icmp eq i64 %t1141, 0
  br i1 %t1142, label %fixfast331, label %fixslow332
fixfast331:
  %t1143 = icmp eq i64 %t1133, %t1139
  %t1144 = select i1 %t1143, i64 257, i64 1
  br label %fixmerge333
fixslow332:
  %t1145 = call i64 @rt_num_eq(i64 %t1133, i64 %t1139)
  br label %fixmerge333
fixmerge333:
  %t1146 = phi i64 [ %t1144, %fixfast331 ], [ %t1145, %fixslow332 ]
  %t1147 = icmp ne i64 %t1146, 1
  br i1 %t1147, label %then334, label %else335
then334:
  %t1148 = or i64 %a0, 8
  %t1149 = and i64 %t1148, 7
  %t1150 = icmp eq i64 %t1149, 0
  br i1 %t1150, label %fixfast336, label %fixslow337
fixfast336:
  %t1151 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t1152 = extractvalue {i64, i1} %t1151, 0
  %t1153 = extractvalue {i64, i1} %t1151, 1
  br i1 %t1153, label %fixslow337, label %fixmerge338
fixslow337:
  %t1154 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge338
fixmerge338:
  %t1155 = phi i64 [ %t1152, %fixfast336 ], [ %t1154, %fixslow337 ]
  %t1156 = musttail call fastcc i64 @"emit.internal:code_667"(i64 %self, i64 1, i64 %t1155, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1156
else335:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-match-at?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1157 = icmp eq i64 %argc, 4
  br i1 %t1157, label %argok340, label %arityerr339
arityerr339:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.97)
  unreachable
argok340:
  %t1158 = call i64 @rt_string_length(i64 %a3)
  %t1159 = or i64 %a2, %t1158
  %t1160 = and i64 %t1159, 7
  %t1161 = icmp eq i64 %t1160, 0
  br i1 %t1161, label %fixfast341, label %fixslow342
fixfast341:
  %t1162 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 %t1158)
  %t1163 = extractvalue {i64, i1} %t1162, 0
  %t1164 = extractvalue {i64, i1} %t1162, 1
  br i1 %t1164, label %fixslow342, label %fixmerge343
fixslow342:
  %t1165 = call i64 @rt_add(i64 %a2, i64 %t1158)
  br label %fixmerge343
fixmerge343:
  %t1166 = phi i64 [ %t1163, %fixfast341 ], [ %t1165, %fixslow342 ]
  %t1167 = or i64 %t1166, %a1
  %t1168 = and i64 %t1167, 7
  %t1169 = icmp eq i64 %t1168, 0
  br i1 %t1169, label %fixfast344, label %fixslow345
fixfast344:
  %t1170 = icmp slt i64 %t1166, %a1
  %t1171 = select i1 %t1170, i64 257, i64 1
  br label %fixmerge346
fixslow345:
  %t1172 = call i64 @rt_lt(i64 %t1166, i64 %a1)
  br label %fixmerge346
fixmerge346:
  %t1173 = phi i64 [ %t1171, %fixfast344 ], [ %t1172, %fixslow345 ]
  %t1174 = icmp ne i64 %t1173, 1
  br i1 %t1174, label %then347, label %else348
then347:
  br label %merge349
else348:
  %t1175 = or i64 %t1166, %a1
  %t1176 = and i64 %t1175, 7
  %t1177 = icmp eq i64 %t1176, 0
  br i1 %t1177, label %fixfast350, label %fixslow351
fixfast350:
  %t1178 = icmp eq i64 %t1166, %a1
  %t1179 = select i1 %t1178, i64 257, i64 1
  br label %fixmerge352
fixslow351:
  %t1180 = call i64 @rt_num_eq(i64 %t1166, i64 %a1)
  br label %fixmerge352
fixmerge352:
  %t1181 = phi i64 [ %t1179, %fixfast350 ], [ %t1180, %fixslow351 ]
  br label %merge349
merge349:
  %t1182 = phi i64 [ 257, %then347 ], [ %t1181, %fixmerge352 ]
  %t1183 = icmp ne i64 %t1182, 1
  br i1 %t1183, label %then353, label %else354
then353:
  %t1184 = call ptr @rt_alloc_words(i64 6)
  %t1185 = ptrtoint ptr %t1184 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_667" to i64), ptr %t1184
  %t1186 = or i64 %t1185, 4
  %t1187 = getelementptr i64, ptr %t1184, i64 1
  store i64 %t1158, ptr %t1187
  %t1188 = getelementptr i64, ptr %t1184, i64 2
  store i64 %a0, ptr %t1188
  %t1189 = getelementptr i64, ptr %t1184, i64 3
  store i64 %a2, ptr %t1189
  %t1190 = getelementptr i64, ptr %t1184, i64 4
  store i64 %a3, ptr %t1190
  %t1191 = getelementptr i64, ptr %t1184, i64 5
  store i64 %t1186, ptr %t1191
  %t1192 = musttail call fastcc i64 @"emit.internal:code_667"(i64 %t1186, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1192
else354:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-directive-end"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1197 = icmp eq i64 %argc, 4
  br i1 %t1197, label %argok356, label %arityerr355
arityerr355:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.99)
  unreachable
argok356:
  %t1198 = call i64 @rt_string_length(i64 %a3)
  %t1199 = or i64 %a2, %t1198
  %t1200 = and i64 %t1199, 7
  %t1201 = icmp eq i64 %t1200, 0
  br i1 %t1201, label %fixfast357, label %fixslow358
fixfast357:
  %t1202 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 %t1198)
  %t1203 = extractvalue {i64, i1} %t1202, 0
  %t1204 = extractvalue {i64, i1} %t1202, 1
  br i1 %t1204, label %fixslow358, label %fixmerge359
fixslow358:
  %t1205 = call i64 @rt_add(i64 %a2, i64 %t1198)
  br label %fixmerge359
fixmerge359:
  %t1206 = phi i64 [ %t1203, %fixfast357 ], [ %t1205, %fixslow358 ]
  %t1207 = load i64, ptr @"emit.internal:rd-match-at?"
  call void @rt_check_callable(i64 %t1207)
  %t1208 = and i64 %t1207, -8
  %t1209 = inttoptr i64 %t1208 to ptr
  %t1210 = load i64, ptr %t1209
  %t1211 = inttoptr i64 %t1210 to ptr
  %t1212 = call fastcc i64%t1211(i64 %t1207, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1213 = icmp ne i64 %t1212, 1
  br i1 %t1213, label %then360, label %else361
then360:
  %t1214 = or i64 %t1206, %a1
  %t1215 = and i64 %t1214, 7
  %t1216 = icmp eq i64 %t1215, 0
  br i1 %t1216, label %fixfast362, label %fixslow363
fixfast362:
  %t1217 = icmp eq i64 %t1206, %a1
  %t1218 = select i1 %t1217, i64 257, i64 1
  br label %fixmerge364
fixslow363:
  %t1219 = call i64 @rt_num_eq(i64 %t1206, i64 %a1)
  br label %fixmerge364
fixmerge364:
  %t1220 = phi i64 [ %t1218, %fixfast362 ], [ %t1219, %fixslow363 ]
  %t1221 = icmp ne i64 %t1220, 1
  br i1 %t1221, label %then365, label %else366
then365:
  br label %merge367
else366:
  %t1222 = call i64 @rt_string_ref(i64 %a0, i64 %t1206)
  %t1223 = load i64, ptr @"emit.internal:rd-delim?"
  call void @rt_check_callable(i64 %t1223)
  %t1224 = and i64 %t1223, -8
  %t1225 = inttoptr i64 %t1224 to ptr
  %t1226 = load i64, ptr %t1225
  %t1227 = inttoptr i64 %t1226 to ptr
  %t1228 = call fastcc i64%t1227(i64 %t1223, i64 1, i64 %t1222, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge367
merge367:
  %t1229 = phi i64 [ %t1220, %then365 ], [ %t1228, %else366 ]
  %t1230 = icmp ne i64 %t1229, 1
  br i1 %t1230, label %then368, label %else369
then368:
  ret i64 %t1206
else369:
  ret i64 1
else361:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-skip-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1235 = icmp eq i64 %argc, 3
  br i1 %t1235, label %argok371, label %arityerr370
arityerr370:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.101)
  unreachable
argok371:
  %t1236 = or i64 %a2, %a1
  %t1237 = and i64 %t1236, 7
  %t1238 = icmp eq i64 %t1237, 0
  br i1 %t1238, label %fixfast372, label %fixslow373
fixfast372:
  %t1239 = icmp slt i64 %a2, %a1
  %t1240 = select i1 %t1239, i64 257, i64 1
  br label %fixmerge374
fixslow373:
  %t1241 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge374
fixmerge374:
  %t1242 = phi i64 [ %t1240, %fixfast372 ], [ %t1241, %fixslow373 ]
  %t1243 = icmp ne i64 %t1242, 1
  br i1 %t1243, label %then375, label %else376
then375:
  %t1244 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1245 = call i64 @rt_char_to_integer(i64 %t1244)
  %t1246 = or i64 %t1245, 80
  %t1247 = and i64 %t1246, 7
  %t1248 = icmp eq i64 %t1247, 0
  br i1 %t1248, label %fixfast377, label %fixslow378
fixfast377:
  %t1249 = icmp eq i64 %t1245, 80
  %t1250 = select i1 %t1249, i64 257, i64 1
  br label %fixmerge379
fixslow378:
  %t1251 = call i64 @rt_num_eq(i64 %t1245, i64 80)
  br label %fixmerge379
fixmerge379:
  %t1252 = phi i64 [ %t1250, %fixfast377 ], [ %t1251, %fixslow378 ]
  %t1253 = icmp ne i64 %t1252, 1
  br i1 %t1253, label %then380, label %else381
then380:
  %t1254 = or i64 %a2, 8
  %t1255 = and i64 %t1254, 7
  %t1256 = icmp eq i64 %t1255, 0
  br i1 %t1256, label %fixfast382, label %fixslow383
fixfast382:
  %t1257 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1258 = extractvalue {i64, i1} %t1257, 0
  %t1259 = extractvalue {i64, i1} %t1257, 1
  br i1 %t1259, label %fixslow383, label %fixmerge384
fixslow383:
  %t1260 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge384
fixmerge384:
  %t1261 = phi i64 [ %t1258, %fixfast382 ], [ %t1260, %fixslow383 ]
  ret i64 %t1261
else381:
  %t1262 = or i64 %a2, 8
  %t1263 = and i64 %t1262, 7
  %t1264 = icmp eq i64 %t1263, 0
  br i1 %t1264, label %fixfast385, label %fixslow386
fixfast385:
  %t1265 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1266 = extractvalue {i64, i1} %t1265, 0
  %t1267 = extractvalue {i64, i1} %t1265, 1
  br i1 %t1267, label %fixslow386, label %fixmerge387
fixslow386:
  %t1268 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge387
fixmerge387:
  %t1269 = phi i64 [ %t1266, %fixfast385 ], [ %t1268, %fixslow386 ]
  %t1270 = load i64, ptr @"emit.internal:rd-skip-line"
  call void @rt_check_callable(i64 %t1270)
  %t1271 = and i64 %t1270, -8
  %t1272 = inttoptr i64 %t1271 to ptr
  %t1273 = load i64, ptr %t1272
  %t1274 = inttoptr i64 %t1273 to ptr
  %t1275 = musttail call fastcc i64 %t1274(i64 %t1270, i64 3, i64 %a0, i64 %a1, i64 %t1269, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1275
else376:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-block-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1280 = icmp eq i64 %argc, 3
  br i1 %t1280, label %argok389, label %arityerr388
arityerr388:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.103)
  unreachable
argok389:
  %t1281 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1282 = call i64 @rt_char_to_integer(i64 %t1281)
  %t1283 = or i64 %t1282, 280
  %t1284 = and i64 %t1283, 7
  %t1285 = icmp eq i64 %t1284, 0
  br i1 %t1285, label %fixfast390, label %fixslow391
fixfast390:
  %t1286 = icmp eq i64 %t1282, 280
  %t1287 = select i1 %t1286, i64 257, i64 1
  br label %fixmerge392
fixslow391:
  %t1288 = call i64 @rt_num_eq(i64 %t1282, i64 280)
  br label %fixmerge392
fixmerge392:
  %t1289 = phi i64 [ %t1287, %fixfast390 ], [ %t1288, %fixslow391 ]
  %t1290 = icmp ne i64 %t1289, 1
  br i1 %t1290, label %then393, label %else394
then393:
  %t1291 = or i64 %a2, 8
  %t1292 = and i64 %t1291, 7
  %t1293 = icmp eq i64 %t1292, 0
  br i1 %t1293, label %fixfast395, label %fixslow396
fixfast395:
  %t1294 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1295 = extractvalue {i64, i1} %t1294, 0
  %t1296 = extractvalue {i64, i1} %t1294, 1
  br i1 %t1296, label %fixslow396, label %fixmerge397
fixslow396:
  %t1297 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge397
fixmerge397:
  %t1298 = phi i64 [ %t1295, %fixfast395 ], [ %t1297, %fixslow396 ]
  %t1299 = or i64 %t1298, %a1
  %t1300 = and i64 %t1299, 7
  %t1301 = icmp eq i64 %t1300, 0
  br i1 %t1301, label %fixfast398, label %fixslow399
fixfast398:
  %t1302 = icmp slt i64 %t1298, %a1
  %t1303 = select i1 %t1302, i64 257, i64 1
  br label %fixmerge400
fixslow399:
  %t1304 = call i64 @rt_lt(i64 %t1298, i64 %a1)
  br label %fixmerge400
fixmerge400:
  %t1305 = phi i64 [ %t1303, %fixfast398 ], [ %t1304, %fixslow399 ]
  %t1306 = icmp ne i64 %t1305, 1
  br i1 %t1306, label %then401, label %else402
then401:
  %t1307 = or i64 %a2, 8
  %t1308 = and i64 %t1307, 7
  %t1309 = icmp eq i64 %t1308, 0
  br i1 %t1309, label %fixfast403, label %fixslow404
fixfast403:
  %t1310 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1311 = extractvalue {i64, i1} %t1310, 0
  %t1312 = extractvalue {i64, i1} %t1310, 1
  br i1 %t1312, label %fixslow404, label %fixmerge405
fixslow404:
  %t1313 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge405
fixmerge405:
  %t1314 = phi i64 [ %t1311, %fixfast403 ], [ %t1313, %fixslow404 ]
  %t1315 = call i64 @rt_string_ref(i64 %a0, i64 %t1314)
  %t1316 = call i64 @rt_char_to_integer(i64 %t1315)
  %t1317 = or i64 %t1316, 992
  %t1318 = and i64 %t1317, 7
  %t1319 = icmp eq i64 %t1318, 0
  br i1 %t1319, label %fixfast406, label %fixslow407
fixfast406:
  %t1320 = icmp eq i64 %t1316, 992
  %t1321 = select i1 %t1320, i64 257, i64 1
  br label %fixmerge408
fixslow407:
  %t1322 = call i64 @rt_num_eq(i64 %t1316, i64 992)
  br label %fixmerge408
fixmerge408:
  %t1323 = phi i64 [ %t1321, %fixfast406 ], [ %t1322, %fixslow407 ]
  ret i64 %t1323
else402:
  ret i64 1
else394:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-skip-block"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1328 = icmp eq i64 %argc, 5
  br i1 %t1328, label %argok410, label %arityerr409
arityerr409:
  call void @rt_arity_error(i64 5, i64 %argc, ptr @.proc.105)
  unreachable
argok410:
  %t1329 = or i64 %a2, 8
  %t1330 = and i64 %t1329, 7
  %t1331 = icmp eq i64 %t1330, 0
  br i1 %t1331, label %fixfast411, label %fixslow412
fixfast411:
  %t1332 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1333 = extractvalue {i64, i1} %t1332, 0
  %t1334 = extractvalue {i64, i1} %t1332, 1
  br i1 %t1334, label %fixslow412, label %fixmerge413
fixslow412:
  %t1335 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge413
fixmerge413:
  %t1336 = phi i64 [ %t1333, %fixfast411 ], [ %t1335, %fixslow412 ]
  %t1337 = or i64 %t1336, %a1
  %t1338 = and i64 %t1337, 7
  %t1339 = icmp eq i64 %t1338, 0
  br i1 %t1339, label %fixfast414, label %fixslow415
fixfast414:
  %t1340 = icmp slt i64 %t1336, %a1
  %t1341 = select i1 %t1340, i64 257, i64 1
  br label %fixmerge416
fixslow415:
  %t1342 = call i64 @rt_lt(i64 %t1336, i64 %a1)
  br label %fixmerge416
fixmerge416:
  %t1343 = phi i64 [ %t1341, %fixfast414 ], [ %t1342, %fixslow415 ]
  %t1344 = icmp ne i64 %t1343, 1
  br i1 %t1344, label %then417, label %else418
then417:
  %t1345 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1346 = call i64 @rt_char_to_integer(i64 %t1345)
  %t1347 = or i64 %a2, 8
  %t1348 = and i64 %t1347, 7
  %t1349 = icmp eq i64 %t1348, 0
  br i1 %t1349, label %fixfast419, label %fixslow420
fixfast419:
  %t1350 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1351 = extractvalue {i64, i1} %t1350, 0
  %t1352 = extractvalue {i64, i1} %t1350, 1
  br i1 %t1352, label %fixslow420, label %fixmerge421
fixslow420:
  %t1353 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge421
fixmerge421:
  %t1354 = phi i64 [ %t1351, %fixfast419 ], [ %t1353, %fixslow420 ]
  %t1355 = call i64 @rt_string_ref(i64 %a0, i64 %t1354)
  %t1356 = call i64 @rt_char_to_integer(i64 %t1355)
  %t1357 = or i64 %t1346, 992
  %t1358 = and i64 %t1357, 7
  %t1359 = icmp eq i64 %t1358, 0
  br i1 %t1359, label %fixfast422, label %fixslow423
fixfast422:
  %t1360 = icmp eq i64 %t1346, 992
  %t1361 = select i1 %t1360, i64 257, i64 1
  br label %fixmerge424
fixslow423:
  %t1362 = call i64 @rt_num_eq(i64 %t1346, i64 992)
  br label %fixmerge424
fixmerge424:
  %t1363 = phi i64 [ %t1361, %fixfast422 ], [ %t1362, %fixslow423 ]
  %t1364 = icmp ne i64 %t1363, 1
  br i1 %t1364, label %then425, label %else426
then425:
  %t1365 = or i64 %t1356, 280
  %t1366 = and i64 %t1365, 7
  %t1367 = icmp eq i64 %t1366, 0
  br i1 %t1367, label %fixfast428, label %fixslow429
fixfast428:
  %t1368 = icmp eq i64 %t1356, 280
  %t1369 = select i1 %t1368, i64 257, i64 1
  br label %fixmerge430
fixslow429:
  %t1370 = call i64 @rt_num_eq(i64 %t1356, i64 280)
  br label %fixmerge430
fixmerge430:
  %t1371 = phi i64 [ %t1369, %fixfast428 ], [ %t1370, %fixslow429 ]
  br label %merge427
else426:
  br label %merge427
merge427:
  %t1372 = phi i64 [ %t1371, %fixmerge430 ], [ 1, %else426 ]
  %t1373 = icmp ne i64 %t1372, 1
  br i1 %t1373, label %then431, label %else432
then431:
  %t1374 = or i64 %a3, 8
  %t1375 = and i64 %t1374, 7
  %t1376 = icmp eq i64 %t1375, 0
  br i1 %t1376, label %fixfast433, label %fixslow434
fixfast433:
  %t1377 = icmp eq i64 %a3, 8
  %t1378 = select i1 %t1377, i64 257, i64 1
  br label %fixmerge435
fixslow434:
  %t1379 = call i64 @rt_num_eq(i64 %a3, i64 8)
  br label %fixmerge435
fixmerge435:
  %t1380 = phi i64 [ %t1378, %fixfast433 ], [ %t1379, %fixslow434 ]
  %t1381 = icmp ne i64 %t1380, 1
  br i1 %t1381, label %then436, label %else437
then436:
  %t1382 = or i64 %a2, 16
  %t1383 = and i64 %t1382, 7
  %t1384 = icmp eq i64 %t1383, 0
  br i1 %t1384, label %fixfast438, label %fixslow439
fixfast438:
  %t1385 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t1386 = extractvalue {i64, i1} %t1385, 0
  %t1387 = extractvalue {i64, i1} %t1385, 1
  br i1 %t1387, label %fixslow439, label %fixmerge440
fixslow439:
  %t1388 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge440
fixmerge440:
  %t1389 = phi i64 [ %t1386, %fixfast438 ], [ %t1388, %fixslow439 ]
  ret i64 %t1389
else437:
  %t1390 = or i64 %a2, 16
  %t1391 = and i64 %t1390, 7
  %t1392 = icmp eq i64 %t1391, 0
  br i1 %t1392, label %fixfast441, label %fixslow442
fixfast441:
  %t1393 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t1394 = extractvalue {i64, i1} %t1393, 0
  %t1395 = extractvalue {i64, i1} %t1393, 1
  br i1 %t1395, label %fixslow442, label %fixmerge443
fixslow442:
  %t1396 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge443
fixmerge443:
  %t1397 = phi i64 [ %t1394, %fixfast441 ], [ %t1396, %fixslow442 ]
  %t1398 = or i64 %a3, 8
  %t1399 = and i64 %t1398, 7
  %t1400 = icmp eq i64 %t1399, 0
  br i1 %t1400, label %fixfast444, label %fixslow445
fixfast444:
  %t1401 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a3, i64 8)
  %t1402 = extractvalue {i64, i1} %t1401, 0
  %t1403 = extractvalue {i64, i1} %t1401, 1
  br i1 %t1403, label %fixslow445, label %fixmerge446
fixslow445:
  %t1404 = call i64 @rt_sub(i64 %a3, i64 8)
  br label %fixmerge446
fixmerge446:
  %t1405 = phi i64 [ %t1402, %fixfast444 ], [ %t1404, %fixslow445 ]
  %t1406 = load i64, ptr @"emit.internal:rd-skip-block"
  call void @rt_check_callable(i64 %t1406)
  %t1407 = and i64 %t1406, -8
  %t1408 = inttoptr i64 %t1407 to ptr
  %t1409 = load i64, ptr %t1408
  %t1410 = inttoptr i64 %t1409 to ptr
  %t1411 = musttail call fastcc i64 %t1410(i64 %t1406, i64 5, i64 %a0, i64 %a1, i64 %t1397, i64 %t1405, i64 %a4, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1411
else432:
  %t1412 = or i64 %t1346, 280
  %t1413 = and i64 %t1412, 7
  %t1414 = icmp eq i64 %t1413, 0
  br i1 %t1414, label %fixfast447, label %fixslow448
fixfast447:
  %t1415 = icmp eq i64 %t1346, 280
  %t1416 = select i1 %t1415, i64 257, i64 1
  br label %fixmerge449
fixslow448:
  %t1417 = call i64 @rt_num_eq(i64 %t1346, i64 280)
  br label %fixmerge449
fixmerge449:
  %t1418 = phi i64 [ %t1416, %fixfast447 ], [ %t1417, %fixslow448 ]
  %t1419 = icmp ne i64 %t1418, 1
  br i1 %t1419, label %then450, label %else451
then450:
  %t1420 = or i64 %t1356, 992
  %t1421 = and i64 %t1420, 7
  %t1422 = icmp eq i64 %t1421, 0
  br i1 %t1422, label %fixfast453, label %fixslow454
fixfast453:
  %t1423 = icmp eq i64 %t1356, 992
  %t1424 = select i1 %t1423, i64 257, i64 1
  br label %fixmerge455
fixslow454:
  %t1425 = call i64 @rt_num_eq(i64 %t1356, i64 992)
  br label %fixmerge455
fixmerge455:
  %t1426 = phi i64 [ %t1424, %fixfast453 ], [ %t1425, %fixslow454 ]
  br label %merge452
else451:
  br label %merge452
merge452:
  %t1427 = phi i64 [ %t1426, %fixmerge455 ], [ 1, %else451 ]
  %t1428 = icmp ne i64 %t1427, 1
  br i1 %t1428, label %then456, label %else457
then456:
  %t1429 = or i64 %a2, 16
  %t1430 = and i64 %t1429, 7
  %t1431 = icmp eq i64 %t1430, 0
  br i1 %t1431, label %fixfast458, label %fixslow459
fixfast458:
  %t1432 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t1433 = extractvalue {i64, i1} %t1432, 0
  %t1434 = extractvalue {i64, i1} %t1432, 1
  br i1 %t1434, label %fixslow459, label %fixmerge460
fixslow459:
  %t1435 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge460
fixmerge460:
  %t1436 = phi i64 [ %t1433, %fixfast458 ], [ %t1435, %fixslow459 ]
  %t1437 = or i64 %a3, 8
  %t1438 = and i64 %t1437, 7
  %t1439 = icmp eq i64 %t1438, 0
  br i1 %t1439, label %fixfast461, label %fixslow462
fixfast461:
  %t1440 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a3, i64 8)
  %t1441 = extractvalue {i64, i1} %t1440, 0
  %t1442 = extractvalue {i64, i1} %t1440, 1
  br i1 %t1442, label %fixslow462, label %fixmerge463
fixslow462:
  %t1443 = call i64 @rt_add(i64 %a3, i64 8)
  br label %fixmerge463
fixmerge463:
  %t1444 = phi i64 [ %t1441, %fixfast461 ], [ %t1443, %fixslow462 ]
  %t1445 = load i64, ptr @"emit.internal:rd-skip-block"
  call void @rt_check_callable(i64 %t1445)
  %t1446 = and i64 %t1445, -8
  %t1447 = inttoptr i64 %t1446 to ptr
  %t1448 = load i64, ptr %t1447
  %t1449 = inttoptr i64 %t1448 to ptr
  %t1450 = musttail call fastcc i64 %t1449(i64 %t1445, i64 5, i64 %a0, i64 %a1, i64 %t1436, i64 %t1444, i64 %a4, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1450
else457:
  %t1451 = or i64 %a2, 8
  %t1452 = and i64 %t1451, 7
  %t1453 = icmp eq i64 %t1452, 0
  br i1 %t1453, label %fixfast464, label %fixslow465
fixfast464:
  %t1454 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1455 = extractvalue {i64, i1} %t1454, 0
  %t1456 = extractvalue {i64, i1} %t1454, 1
  br i1 %t1456, label %fixslow465, label %fixmerge466
fixslow465:
  %t1457 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge466
fixmerge466:
  %t1458 = phi i64 [ %t1455, %fixfast464 ], [ %t1457, %fixslow465 ]
  %t1459 = load i64, ptr @"emit.internal:rd-skip-block"
  call void @rt_check_callable(i64 %t1459)
  %t1460 = and i64 %t1459, -8
  %t1461 = inttoptr i64 %t1460 to ptr
  %t1462 = load i64, ptr %t1461
  %t1463 = inttoptr i64 %t1462 to ptr
  %t1464 = musttail call fastcc i64 %t1463(i64 %t1459, i64 5, i64 %a0, i64 %a1, i64 %t1458, i64 %a3, i64 %a4, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1464
else418:
  %t1465 = load i64, ptr @"emit.internal:rd-fail-code"
  call void @rt_check_callable(i64 %t1465)
  %t1466 = and i64 %t1465, -8
  %t1467 = inttoptr i64 %t1466 to ptr
  %t1468 = load i64, ptr %t1467
  %t1469 = inttoptr i64 %t1468 to ptr
  %t1470 = musttail call fastcc i64 %t1469(i64 %t1465, i64 1, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1470
}

define fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1475 = icmp eq i64 %argc, 4
  br i1 %t1475, label %argok468, label %arityerr467
arityerr467:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.107)
  unreachable
argok468:
  %t1476 = or i64 0, %a2
  %t1477 = and i64 %t1476, 7
  %t1478 = icmp eq i64 %t1477, 0
  br i1 %t1478, label %fixfast469, label %fixslow470
fixfast469:
  %t1479 = icmp slt i64 0, %a2
  %t1480 = select i1 %t1479, i64 257, i64 1
  br label %fixmerge471
fixslow470:
  %t1481 = call i64 @rt_lt(i64 0, i64 %a2)
  br label %fixmerge471
fixmerge471:
  %t1482 = phi i64 [ %t1480, %fixfast469 ], [ %t1481, %fixslow470 ]
  %t1483 = icmp ne i64 %t1482, 1
  br i1 %t1483, label %then472, label %else473
then472:
  br label %merge474
else473:
  %t1484 = or i64 0, %a2
  %t1485 = and i64 %t1484, 7
  %t1486 = icmp eq i64 %t1485, 0
  br i1 %t1486, label %fixfast475, label %fixslow476
fixfast475:
  %t1487 = icmp eq i64 0, %a2
  %t1488 = select i1 %t1487, i64 257, i64 1
  br label %fixmerge477
fixslow476:
  %t1489 = call i64 @rt_num_eq(i64 0, i64 %a2)
  br label %fixmerge477
fixmerge477:
  %t1490 = phi i64 [ %t1488, %fixfast475 ], [ %t1489, %fixslow476 ]
  br label %merge474
merge474:
  %t1491 = phi i64 [ 257, %then472 ], [ %t1490, %fixmerge477 ]
  %t1492 = icmp ne i64 %t1491, 1
  br i1 %t1492, label %then478, label %else479
then478:
  %t1493 = or i64 %a2, %a1
  %t1494 = and i64 %t1493, 7
  %t1495 = icmp eq i64 %t1494, 0
  br i1 %t1495, label %fixfast481, label %fixslow482
fixfast481:
  %t1496 = icmp slt i64 %a2, %a1
  %t1497 = select i1 %t1496, i64 257, i64 1
  br label %fixmerge483
fixslow482:
  %t1498 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge483
fixmerge483:
  %t1499 = phi i64 [ %t1497, %fixfast481 ], [ %t1498, %fixslow482 ]
  br label %merge480
else479:
  br label %merge480
merge480:
  %t1500 = phi i64 [ %t1499, %fixmerge483 ], [ 1, %else479 ]
  %t1501 = icmp ne i64 %t1500, 1
  br i1 %t1501, label %then484, label %else485
then484:
  %t1502 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1503 = load i64, ptr @"emit.internal:rd-ws?"
  call void @rt_check_callable(i64 %t1503)
  %t1504 = and i64 %t1503, -8
  %t1505 = inttoptr i64 %t1504 to ptr
  %t1506 = load i64, ptr %t1505
  %t1507 = inttoptr i64 %t1506 to ptr
  %t1508 = call fastcc i64%t1507(i64 %t1503, i64 1, i64 %t1502, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1509 = icmp ne i64 %t1508, 1
  br i1 %t1509, label %then486, label %else487
then486:
  %t1510 = or i64 %a2, 8
  %t1511 = and i64 %t1510, 7
  %t1512 = icmp eq i64 %t1511, 0
  br i1 %t1512, label %fixfast488, label %fixslow489
fixfast488:
  %t1513 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1514 = extractvalue {i64, i1} %t1513, 0
  %t1515 = extractvalue {i64, i1} %t1513, 1
  br i1 %t1515, label %fixslow489, label %fixmerge490
fixslow489:
  %t1516 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge490
fixmerge490:
  %t1517 = phi i64 [ %t1514, %fixfast488 ], [ %t1516, %fixslow489 ]
  %t1518 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1518)
  %t1519 = and i64 %t1518, -8
  %t1520 = inttoptr i64 %t1519 to ptr
  %t1521 = load i64, ptr %t1520
  %t1522 = inttoptr i64 %t1521 to ptr
  %t1523 = musttail call fastcc i64 %t1522(i64 %t1518, i64 4, i64 %a0, i64 %a1, i64 %t1517, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1523
else487:
  %t1524 = call i64 @rt_char_to_integer(i64 %t1502)
  %t1525 = or i64 %t1524, 472
  %t1526 = and i64 %t1525, 7
  %t1527 = icmp eq i64 %t1526, 0
  br i1 %t1527, label %fixfast491, label %fixslow492
fixfast491:
  %t1528 = icmp eq i64 %t1524, 472
  %t1529 = select i1 %t1528, i64 257, i64 1
  br label %fixmerge493
fixslow492:
  %t1530 = call i64 @rt_num_eq(i64 %t1524, i64 472)
  br label %fixmerge493
fixmerge493:
  %t1531 = phi i64 [ %t1529, %fixfast491 ], [ %t1530, %fixslow492 ]
  %t1532 = icmp ne i64 %t1531, 1
  br i1 %t1532, label %then494, label %else495
then494:
  %t1533 = or i64 %a2, 8
  %t1534 = and i64 %t1533, 7
  %t1535 = icmp eq i64 %t1534, 0
  br i1 %t1535, label %fixfast496, label %fixslow497
fixfast496:
  %t1536 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1537 = extractvalue {i64, i1} %t1536, 0
  %t1538 = extractvalue {i64, i1} %t1536, 1
  br i1 %t1538, label %fixslow497, label %fixmerge498
fixslow497:
  %t1539 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge498
fixmerge498:
  %t1540 = phi i64 [ %t1537, %fixfast496 ], [ %t1539, %fixslow497 ]
  %t1541 = load i64, ptr @"emit.internal:rd-skip-line"
  call void @rt_check_callable(i64 %t1541)
  %t1542 = and i64 %t1541, -8
  %t1543 = inttoptr i64 %t1542 to ptr
  %t1544 = load i64, ptr %t1543
  %t1545 = inttoptr i64 %t1544 to ptr
  %t1546 = call fastcc i64%t1545(i64 %t1541, i64 3, i64 %a0, i64 %a1, i64 %t1540, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1547 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1547)
  %t1548 = and i64 %t1547, -8
  %t1549 = inttoptr i64 %t1548 to ptr
  %t1550 = load i64, ptr %t1549
  %t1551 = inttoptr i64 %t1550 to ptr
  %t1552 = musttail call fastcc i64 %t1551(i64 %t1547, i64 4, i64 %a0, i64 %a1, i64 %t1546, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1552
else495:
  %t1553 = load i64, ptr @"emit.internal:rd-block-open?"
  call void @rt_check_callable(i64 %t1553)
  %t1554 = and i64 %t1553, -8
  %t1555 = inttoptr i64 %t1554 to ptr
  %t1556 = load i64, ptr %t1555
  %t1557 = inttoptr i64 %t1556 to ptr
  %t1558 = call fastcc i64%t1557(i64 %t1553, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1559 = icmp ne i64 %t1558, 1
  br i1 %t1559, label %then499, label %else500
then499:
  %t1560 = or i64 %a2, 16
  %t1561 = and i64 %t1560, 7
  %t1562 = icmp eq i64 %t1561, 0
  br i1 %t1562, label %fixfast501, label %fixslow502
fixfast501:
  %t1563 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t1564 = extractvalue {i64, i1} %t1563, 0
  %t1565 = extractvalue {i64, i1} %t1563, 1
  br i1 %t1565, label %fixslow502, label %fixmerge503
fixslow502:
  %t1566 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge503
fixmerge503:
  %t1567 = phi i64 [ %t1564, %fixfast501 ], [ %t1566, %fixslow502 ]
  %t1568 = load i64, ptr @"emit.internal:rd-skip-block"
  call void @rt_check_callable(i64 %t1568)
  %t1569 = and i64 %t1568, -8
  %t1570 = inttoptr i64 %t1569 to ptr
  %t1571 = load i64, ptr %t1570
  %t1572 = inttoptr i64 %t1571 to ptr
  %t1573 = call fastcc i64%t1572(i64 %t1568, i64 5, i64 %a0, i64 %a1, i64 %t1567, i64 8, i64 %a2, i64 0, i64 0, i64 0, ptr null)
  %t1574 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t1574)
  %t1575 = and i64 %t1574, -8
  %t1576 = inttoptr i64 %t1575 to ptr
  %t1577 = load i64, ptr %t1576
  %t1578 = inttoptr i64 %t1577 to ptr
  %t1579 = call fastcc i64%t1578(i64 %t1574, i64 1, i64 %t1573, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1580 = icmp ne i64 %t1579, 1
  br i1 %t1580, label %then504, label %else505
then504:
  ret i64 %t1573
else505:
  %t1581 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1581)
  %t1582 = and i64 %t1581, -8
  %t1583 = inttoptr i64 %t1582 to ptr
  %t1584 = load i64, ptr %t1583
  %t1585 = inttoptr i64 %t1584 to ptr
  %t1586 = musttail call fastcc i64 %t1585(i64 %t1581, i64 4, i64 %a0, i64 %a1, i64 %t1573, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1586
else500:
  %t1587 = call i64 @rt_make_string(ptr @.str.lit.108, i64 11)
  %t1588 = load i64, ptr @"emit.internal:rd-directive-end"
  call void @rt_check_callable(i64 %t1588)
  %t1589 = and i64 %t1588, -8
  %t1590 = inttoptr i64 %t1589 to ptr
  %t1591 = load i64, ptr %t1590
  %t1592 = inttoptr i64 %t1591 to ptr
  %t1593 = call fastcc i64%t1592(i64 %t1588, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %t1587, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1594 = icmp ne i64 %t1593, 1
  br i1 %t1594, label %then506, label %else507
then506:
  %t1595 = load i64, ptr @"emit.internal:rd-set-fold!"
  call void @rt_check_callable(i64 %t1595)
  %t1596 = and i64 %t1595, -8
  %t1597 = inttoptr i64 %t1596 to ptr
  %t1598 = load i64, ptr %t1597
  %t1599 = inttoptr i64 %t1598 to ptr
  %t1600 = call fastcc i64%t1599(i64 %t1595, i64 2, i64 %a3, i64 257, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1601 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1601)
  %t1602 = and i64 %t1601, -8
  %t1603 = inttoptr i64 %t1602 to ptr
  %t1604 = load i64, ptr %t1603
  %t1605 = inttoptr i64 %t1604 to ptr
  %t1606 = musttail call fastcc i64 %t1605(i64 %t1601, i64 4, i64 %a0, i64 %a1, i64 %t1593, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1606
else507:
  %t1607 = call i64 @rt_make_string(ptr @.str.lit.109, i64 14)
  %t1608 = load i64, ptr @"emit.internal:rd-directive-end"
  call void @rt_check_callable(i64 %t1608)
  %t1609 = and i64 %t1608, -8
  %t1610 = inttoptr i64 %t1609 to ptr
  %t1611 = load i64, ptr %t1610
  %t1612 = inttoptr i64 %t1611 to ptr
  %t1613 = call fastcc i64%t1612(i64 %t1608, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %t1607, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1614 = icmp ne i64 %t1613, 1
  br i1 %t1614, label %then508, label %else509
then508:
  %t1615 = load i64, ptr @"emit.internal:rd-set-fold!"
  call void @rt_check_callable(i64 %t1615)
  %t1616 = and i64 %t1615, -8
  %t1617 = inttoptr i64 %t1616 to ptr
  %t1618 = load i64, ptr %t1617
  %t1619 = inttoptr i64 %t1618 to ptr
  %t1620 = call fastcc i64%t1619(i64 %t1615, i64 2, i64 %a3, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1621 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t1621)
  %t1622 = and i64 %t1621, -8
  %t1623 = inttoptr i64 %t1622 to ptr
  %t1624 = load i64, ptr %t1623
  %t1625 = inttoptr i64 %t1624 to ptr
  %t1626 = musttail call fastcc i64 %t1625(i64 %t1621, i64 4, i64 %a0, i64 %a1, i64 %t1613, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1626
else509:
  ret i64 %a2
else485:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-token-end"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1631 = icmp eq i64 %argc, 3
  br i1 %t1631, label %argok511, label %arityerr510
arityerr510:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.111)
  unreachable
argok511:
  %t1632 = or i64 %a2, %a1
  %t1633 = and i64 %t1632, 7
  %t1634 = icmp eq i64 %t1633, 0
  br i1 %t1634, label %fixfast512, label %fixslow513
fixfast512:
  %t1635 = icmp slt i64 %a2, %a1
  %t1636 = select i1 %t1635, i64 257, i64 1
  br label %fixmerge514
fixslow513:
  %t1637 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge514
fixmerge514:
  %t1638 = phi i64 [ %t1636, %fixfast512 ], [ %t1637, %fixslow513 ]
  %t1639 = icmp ne i64 %t1638, 1
  br i1 %t1639, label %then515, label %else516
then515:
  %t1640 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t1641 = load i64, ptr @"emit.internal:rd-delim?"
  call void @rt_check_callable(i64 %t1641)
  %t1642 = and i64 %t1641, -8
  %t1643 = inttoptr i64 %t1642 to ptr
  %t1644 = load i64, ptr %t1643
  %t1645 = inttoptr i64 %t1644 to ptr
  %t1646 = call fastcc i64%t1645(i64 %t1641, i64 1, i64 %t1640, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1647 = icmp ne i64 %t1646, 1
  br i1 %t1647, label %then517, label %else518
then517:
  ret i64 %a2
else518:
  %t1648 = or i64 %a2, 8
  %t1649 = and i64 %t1648, 7
  %t1650 = icmp eq i64 %t1649, 0
  br i1 %t1650, label %fixfast519, label %fixslow520
fixfast519:
  %t1651 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t1652 = extractvalue {i64, i1} %t1651, 0
  %t1653 = extractvalue {i64, i1} %t1651, 1
  br i1 %t1653, label %fixslow520, label %fixmerge521
fixslow520:
  %t1654 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge521
fixmerge521:
  %t1655 = phi i64 [ %t1652, %fixfast519 ], [ %t1654, %fixslow520 ]
  %t1656 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t1656)
  %t1657 = and i64 %t1656, -8
  %t1658 = inttoptr i64 %t1657 to ptr
  %t1659 = load i64, ptr %t1658
  %t1660 = inttoptr i64 %t1659 to ptr
  %t1661 = musttail call fastcc i64 %t1660(i64 %t1656, i64 3, i64 %a0, i64 %a1, i64 %t1655, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1661
else516:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-all-digits?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1666 = icmp eq i64 %argc, 3
  br i1 %t1666, label %argok523, label %arityerr522
arityerr522:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.113)
  unreachable
argok523:
  %t1667 = or i64 %a1, %a2
  %t1668 = and i64 %t1667, 7
  %t1669 = icmp eq i64 %t1668, 0
  br i1 %t1669, label %fixfast524, label %fixslow525
fixfast524:
  %t1670 = icmp slt i64 %a1, %a2
  %t1671 = select i1 %t1670, i64 257, i64 1
  br label %fixmerge526
fixslow525:
  %t1672 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge526
fixmerge526:
  %t1673 = phi i64 [ %t1671, %fixfast524 ], [ %t1672, %fixslow525 ]
  %t1674 = icmp ne i64 %t1673, 1
  br i1 %t1674, label %then527, label %else528
then527:
  %t1675 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t1676 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t1676)
  %t1677 = and i64 %t1676, -8
  %t1678 = inttoptr i64 %t1677 to ptr
  %t1679 = load i64, ptr %t1678
  %t1680 = inttoptr i64 %t1679 to ptr
  %t1681 = call fastcc i64%t1680(i64 %t1676, i64 1, i64 %t1675, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1682 = icmp ne i64 %t1681, 1
  br i1 %t1682, label %then529, label %else530
then529:
  %t1683 = or i64 %a1, 8
  %t1684 = and i64 %t1683, 7
  %t1685 = icmp eq i64 %t1684, 0
  br i1 %t1685, label %fixfast531, label %fixslow532
fixfast531:
  %t1686 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t1687 = extractvalue {i64, i1} %t1686, 0
  %t1688 = extractvalue {i64, i1} %t1686, 1
  br i1 %t1688, label %fixslow532, label %fixmerge533
fixslow532:
  %t1689 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge533
fixmerge533:
  %t1690 = phi i64 [ %t1687, %fixfast531 ], [ %t1689, %fixslow532 ]
  %t1691 = load i64, ptr @"emit.internal:rd-all-digits?"
  call void @rt_check_callable(i64 %t1691)
  %t1692 = and i64 %t1691, -8
  %t1693 = inttoptr i64 %t1692 to ptr
  %t1694 = load i64, ptr %t1693
  %t1695 = inttoptr i64 %t1694 to ptr
  %t1696 = musttail call fastcc i64 %t1695(i64 %t1691, i64 3, i64 %a0, i64 %t1690, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1696
else530:
  ret i64 1
else528:
  ret i64 257
}

define fastcc i64 @"emit.internal:code:rd-numeric?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1701 = icmp eq i64 %argc, 1
  br i1 %t1701, label %argok535, label %arityerr534
arityerr534:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.115)
  unreachable
argok535:
  %t1702 = call i64 @rt_string_length(i64 %a0)
  %t1703 = or i64 0, %t1702
  %t1704 = and i64 %t1703, 7
  %t1705 = icmp eq i64 %t1704, 0
  br i1 %t1705, label %fixfast536, label %fixslow537
fixfast536:
  %t1706 = icmp slt i64 0, %t1702
  %t1707 = select i1 %t1706, i64 257, i64 1
  br label %fixmerge538
fixslow537:
  %t1708 = call i64 @rt_lt(i64 0, i64 %t1702)
  br label %fixmerge538
fixmerge538:
  %t1709 = phi i64 [ %t1707, %fixfast536 ], [ %t1708, %fixslow537 ]
  %t1710 = icmp ne i64 %t1709, 1
  br i1 %t1710, label %then539, label %else540
then539:
  %t1711 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t1712 = call i64 @rt_char_to_integer(i64 %t1711)
  %t1713 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t1714 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t1714)
  %t1715 = and i64 %t1714, -8
  %t1716 = inttoptr i64 %t1715 to ptr
  %t1717 = load i64, ptr %t1716
  %t1718 = inttoptr i64 %t1717 to ptr
  %t1719 = call fastcc i64%t1718(i64 %t1714, i64 1, i64 %t1713, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1720 = icmp ne i64 %t1719, 1
  br i1 %t1720, label %then541, label %else542
then541:
  %t1721 = load i64, ptr @"emit.internal:rd-all-digits?"
  call void @rt_check_callable(i64 %t1721)
  %t1722 = and i64 %t1721, -8
  %t1723 = inttoptr i64 %t1722 to ptr
  %t1724 = load i64, ptr %t1723
  %t1725 = inttoptr i64 %t1724 to ptr
  %t1726 = musttail call fastcc i64 %t1725(i64 %t1721, i64 3, i64 %a0, i64 0, i64 %t1702, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1726
else542:
  %t1727 = or i64 %t1712, 360
  %t1728 = and i64 %t1727, 7
  %t1729 = icmp eq i64 %t1728, 0
  br i1 %t1729, label %fixfast543, label %fixslow544
fixfast543:
  %t1730 = icmp eq i64 %t1712, 360
  %t1731 = select i1 %t1730, i64 257, i64 1
  br label %fixmerge545
fixslow544:
  %t1732 = call i64 @rt_num_eq(i64 %t1712, i64 360)
  br label %fixmerge545
fixmerge545:
  %t1733 = phi i64 [ %t1731, %fixfast543 ], [ %t1732, %fixslow544 ]
  %t1734 = icmp ne i64 %t1733, 1
  br i1 %t1734, label %then546, label %else547
then546:
  br label %merge548
else547:
  %t1735 = or i64 %t1712, 344
  %t1736 = and i64 %t1735, 7
  %t1737 = icmp eq i64 %t1736, 0
  br i1 %t1737, label %fixfast549, label %fixslow550
fixfast549:
  %t1738 = icmp eq i64 %t1712, 344
  %t1739 = select i1 %t1738, i64 257, i64 1
  br label %fixmerge551
fixslow550:
  %t1740 = call i64 @rt_num_eq(i64 %t1712, i64 344)
  br label %fixmerge551
fixmerge551:
  %t1741 = phi i64 [ %t1739, %fixfast549 ], [ %t1740, %fixslow550 ]
  br label %merge548
merge548:
  %t1742 = phi i64 [ %t1733, %then546 ], [ %t1741, %fixmerge551 ]
  %t1743 = icmp ne i64 %t1742, 1
  br i1 %t1743, label %then552, label %else553
then552:
  %t1744 = or i64 8, %t1702
  %t1745 = and i64 %t1744, 7
  %t1746 = icmp eq i64 %t1745, 0
  br i1 %t1746, label %fixfast554, label %fixslow555
fixfast554:
  %t1747 = icmp slt i64 8, %t1702
  %t1748 = select i1 %t1747, i64 257, i64 1
  br label %fixmerge556
fixslow555:
  %t1749 = call i64 @rt_lt(i64 8, i64 %t1702)
  br label %fixmerge556
fixmerge556:
  %t1750 = phi i64 [ %t1748, %fixfast554 ], [ %t1749, %fixslow555 ]
  %t1751 = icmp ne i64 %t1750, 1
  br i1 %t1751, label %then557, label %else558
then557:
  %t1752 = load i64, ptr @"emit.internal:rd-all-digits?"
  call void @rt_check_callable(i64 %t1752)
  %t1753 = and i64 %t1752, -8
  %t1754 = inttoptr i64 %t1753 to ptr
  %t1755 = load i64, ptr %t1754
  %t1756 = inttoptr i64 %t1755 to ptr
  %t1757 = musttail call fastcc i64 %t1756(i64 %t1752, i64 3, i64 %a0, i64 8, i64 %t1702, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1757
else558:
  ret i64 1
else553:
  ret i64 1
else540:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-digits"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1762 = icmp eq i64 %argc, 4
  br i1 %t1762, label %argok560, label %arityerr559
arityerr559:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.117)
  unreachable
argok560:
  %t1763 = or i64 %a1, %a2
  %t1764 = and i64 %t1763, 7
  %t1765 = icmp eq i64 %t1764, 0
  br i1 %t1765, label %fixfast561, label %fixslow562
fixfast561:
  %t1766 = icmp slt i64 %a1, %a2
  %t1767 = select i1 %t1766, i64 257, i64 1
  br label %fixmerge563
fixslow562:
  %t1768 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge563
fixmerge563:
  %t1769 = phi i64 [ %t1767, %fixfast561 ], [ %t1768, %fixslow562 ]
  %t1770 = icmp ne i64 %t1769, 1
  br i1 %t1770, label %then564, label %else565
then564:
  %t1771 = or i64 %a1, 8
  %t1772 = and i64 %t1771, 7
  %t1773 = icmp eq i64 %t1772, 0
  br i1 %t1773, label %fixfast566, label %fixslow567
fixfast566:
  %t1774 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t1775 = extractvalue {i64, i1} %t1774, 0
  %t1776 = extractvalue {i64, i1} %t1774, 1
  br i1 %t1776, label %fixslow567, label %fixmerge568
fixslow567:
  %t1777 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge568
fixmerge568:
  %t1778 = phi i64 [ %t1775, %fixfast566 ], [ %t1777, %fixslow567 ]
  %t1779 = or i64 %a3, 80
  %t1780 = and i64 %t1779, 7
  %t1781 = icmp eq i64 %t1780, 0
  br i1 %t1781, label %fixfast569, label %fixslow570
fixfast569:
  %t1782 = ashr i64 %a3, 3
  %t1783 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1782, i64 80)
  %t1784 = extractvalue {i64, i1} %t1783, 0
  %t1785 = extractvalue {i64, i1} %t1783, 1
  br i1 %t1785, label %fixslow570, label %fixmerge571
fixslow570:
  %t1786 = call i64 @rt_mul(i64 %a3, i64 80)
  br label %fixmerge571
fixmerge571:
  %t1787 = phi i64 [ %t1784, %fixfast569 ], [ %t1786, %fixslow570 ]
  %t1788 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t1789 = call i64 @rt_char_to_integer(i64 %t1788)
  %t1790 = or i64 %t1789, 384
  %t1791 = and i64 %t1790, 7
  %t1792 = icmp eq i64 %t1791, 0
  br i1 %t1792, label %fixfast572, label %fixslow573
fixfast572:
  %t1793 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1789, i64 384)
  %t1794 = extractvalue {i64, i1} %t1793, 0
  %t1795 = extractvalue {i64, i1} %t1793, 1
  br i1 %t1795, label %fixslow573, label %fixmerge574
fixslow573:
  %t1796 = call i64 @rt_sub(i64 %t1789, i64 384)
  br label %fixmerge574
fixmerge574:
  %t1797 = phi i64 [ %t1794, %fixfast572 ], [ %t1796, %fixslow573 ]
  %t1798 = or i64 %t1787, %t1797
  %t1799 = and i64 %t1798, 7
  %t1800 = icmp eq i64 %t1799, 0
  br i1 %t1800, label %fixfast575, label %fixslow576
fixfast575:
  %t1801 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t1787, i64 %t1797)
  %t1802 = extractvalue {i64, i1} %t1801, 0
  %t1803 = extractvalue {i64, i1} %t1801, 1
  br i1 %t1803, label %fixslow576, label %fixmerge577
fixslow576:
  %t1804 = call i64 @rt_add(i64 %t1787, i64 %t1797)
  br label %fixmerge577
fixmerge577:
  %t1805 = phi i64 [ %t1802, %fixfast575 ], [ %t1804, %fixslow576 ]
  %t1806 = load i64, ptr @"emit.internal:rd-digits"
  call void @rt_check_callable(i64 %t1806)
  %t1807 = and i64 %t1806, -8
  %t1808 = inttoptr i64 %t1807 to ptr
  %t1809 = load i64, ptr %t1808
  %t1810 = inttoptr i64 %t1809 to ptr
  %t1811 = musttail call fastcc i64 %t1810(i64 %t1806, i64 4, i64 %a0, i64 %t1778, i64 %a2, i64 %t1805, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1811
else565:
  ret i64 %a3
}

define fastcc i64 @"emit.internal:code:rd-digits-neg"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1816 = icmp eq i64 %argc, 4
  br i1 %t1816, label %argok579, label %arityerr578
arityerr578:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.119)
  unreachable
argok579:
  %t1817 = or i64 %a1, %a2
  %t1818 = and i64 %t1817, 7
  %t1819 = icmp eq i64 %t1818, 0
  br i1 %t1819, label %fixfast580, label %fixslow581
fixfast580:
  %t1820 = icmp slt i64 %a1, %a2
  %t1821 = select i1 %t1820, i64 257, i64 1
  br label %fixmerge582
fixslow581:
  %t1822 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge582
fixmerge582:
  %t1823 = phi i64 [ %t1821, %fixfast580 ], [ %t1822, %fixslow581 ]
  %t1824 = icmp ne i64 %t1823, 1
  br i1 %t1824, label %then583, label %else584
then583:
  %t1825 = or i64 %a1, 8
  %t1826 = and i64 %t1825, 7
  %t1827 = icmp eq i64 %t1826, 0
  br i1 %t1827, label %fixfast585, label %fixslow586
fixfast585:
  %t1828 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t1829 = extractvalue {i64, i1} %t1828, 0
  %t1830 = extractvalue {i64, i1} %t1828, 1
  br i1 %t1830, label %fixslow586, label %fixmerge587
fixslow586:
  %t1831 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge587
fixmerge587:
  %t1832 = phi i64 [ %t1829, %fixfast585 ], [ %t1831, %fixslow586 ]
  %t1833 = or i64 %a3, 80
  %t1834 = and i64 %t1833, 7
  %t1835 = icmp eq i64 %t1834, 0
  br i1 %t1835, label %fixfast588, label %fixslow589
fixfast588:
  %t1836 = ashr i64 %a3, 3
  %t1837 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1836, i64 80)
  %t1838 = extractvalue {i64, i1} %t1837, 0
  %t1839 = extractvalue {i64, i1} %t1837, 1
  br i1 %t1839, label %fixslow589, label %fixmerge590
fixslow589:
  %t1840 = call i64 @rt_mul(i64 %a3, i64 80)
  br label %fixmerge590
fixmerge590:
  %t1841 = phi i64 [ %t1838, %fixfast588 ], [ %t1840, %fixslow589 ]
  %t1842 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t1843 = call i64 @rt_char_to_integer(i64 %t1842)
  %t1844 = or i64 %t1843, 384
  %t1845 = and i64 %t1844, 7
  %t1846 = icmp eq i64 %t1845, 0
  br i1 %t1846, label %fixfast591, label %fixslow592
fixfast591:
  %t1847 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1843, i64 384)
  %t1848 = extractvalue {i64, i1} %t1847, 0
  %t1849 = extractvalue {i64, i1} %t1847, 1
  br i1 %t1849, label %fixslow592, label %fixmerge593
fixslow592:
  %t1850 = call i64 @rt_sub(i64 %t1843, i64 384)
  br label %fixmerge593
fixmerge593:
  %t1851 = phi i64 [ %t1848, %fixfast591 ], [ %t1850, %fixslow592 ]
  %t1852 = or i64 %t1841, %t1851
  %t1853 = and i64 %t1852, 7
  %t1854 = icmp eq i64 %t1853, 0
  br i1 %t1854, label %fixfast594, label %fixslow595
fixfast594:
  %t1855 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1841, i64 %t1851)
  %t1856 = extractvalue {i64, i1} %t1855, 0
  %t1857 = extractvalue {i64, i1} %t1855, 1
  br i1 %t1857, label %fixslow595, label %fixmerge596
fixslow595:
  %t1858 = call i64 @rt_sub(i64 %t1841, i64 %t1851)
  br label %fixmerge596
fixmerge596:
  %t1859 = phi i64 [ %t1856, %fixfast594 ], [ %t1858, %fixslow595 ]
  %t1860 = load i64, ptr @"emit.internal:rd-digits-neg"
  call void @rt_check_callable(i64 %t1860)
  %t1861 = and i64 %t1860, -8
  %t1862 = inttoptr i64 %t1861 to ptr
  %t1863 = load i64, ptr %t1862
  %t1864 = inttoptr i64 %t1863 to ptr
  %t1865 = musttail call fastcc i64 %t1864(i64 %t1860, i64 4, i64 %a0, i64 %t1832, i64 %a2, i64 %t1859, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1865
else584:
  ret i64 %a3
}

define fastcc i64 @"emit.internal:code:rd-parse-int"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1870 = icmp eq i64 %argc, 1
  br i1 %t1870, label %argok598, label %arityerr597
arityerr597:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.121)
  unreachable
argok598:
  %t1871 = call i64 @rt_string_length(i64 %a0)
  %t1872 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t1873 = call i64 @rt_char_to_integer(i64 %t1872)
  %t1874 = or i64 %t1873, 360
  %t1875 = and i64 %t1874, 7
  %t1876 = icmp eq i64 %t1875, 0
  br i1 %t1876, label %fixfast599, label %fixslow600
fixfast599:
  %t1877 = icmp eq i64 %t1873, 360
  %t1878 = select i1 %t1877, i64 257, i64 1
  br label %fixmerge601
fixslow600:
  %t1879 = call i64 @rt_num_eq(i64 %t1873, i64 360)
  br label %fixmerge601
fixmerge601:
  %t1880 = phi i64 [ %t1878, %fixfast599 ], [ %t1879, %fixslow600 ]
  %t1881 = icmp ne i64 %t1880, 1
  br i1 %t1881, label %then602, label %else603
then602:
  %t1882 = load i64, ptr @"emit.internal:rd-digits-neg"
  call void @rt_check_callable(i64 %t1882)
  %t1883 = and i64 %t1882, -8
  %t1884 = inttoptr i64 %t1883 to ptr
  %t1885 = load i64, ptr %t1884
  %t1886 = inttoptr i64 %t1885 to ptr
  %t1887 = musttail call fastcc i64 %t1886(i64 %t1882, i64 4, i64 %a0, i64 8, i64 %t1871, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1887
else603:
  %t1888 = or i64 %t1873, 344
  %t1889 = and i64 %t1888, 7
  %t1890 = icmp eq i64 %t1889, 0
  br i1 %t1890, label %fixfast604, label %fixslow605
fixfast604:
  %t1891 = icmp eq i64 %t1873, 344
  %t1892 = select i1 %t1891, i64 257, i64 1
  br label %fixmerge606
fixslow605:
  %t1893 = call i64 @rt_num_eq(i64 %t1873, i64 344)
  br label %fixmerge606
fixmerge606:
  %t1894 = phi i64 [ %t1892, %fixfast604 ], [ %t1893, %fixslow605 ]
  %t1895 = icmp ne i64 %t1894, 1
  br i1 %t1895, label %then607, label %else608
then607:
  %t1896 = load i64, ptr @"emit.internal:rd-digits"
  call void @rt_check_callable(i64 %t1896)
  %t1897 = and i64 %t1896, -8
  %t1898 = inttoptr i64 %t1897 to ptr
  %t1899 = load i64, ptr %t1898
  %t1900 = inttoptr i64 %t1899 to ptr
  %t1901 = musttail call fastcc i64 %t1900(i64 %t1896, i64 4, i64 %a0, i64 8, i64 %t1871, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1901
else608:
  %t1902 = load i64, ptr @"emit.internal:rd-digits"
  call void @rt_check_callable(i64 %t1902)
  %t1903 = and i64 %t1902, -8
  %t1904 = inttoptr i64 %t1903 to ptr
  %t1905 = load i64, ptr %t1904
  %t1906 = inttoptr i64 %t1905 to ptr
  %t1907 = musttail call fastcc i64 %t1906(i64 %t1902, i64 4, i64 %a0, i64 0, i64 %t1871, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1907
}

define fastcc i64 @"emit.internal:code:rd-dotchar?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1912 = icmp eq i64 %argc, 1
  br i1 %t1912, label %argok610, label %arityerr609
arityerr609:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.123)
  unreachable
argok610:
  %t1913 = call i64 @rt_char_to_integer(i64 %a0)
  %t1914 = or i64 %t1913, 368
  %t1915 = and i64 %t1914, 7
  %t1916 = icmp eq i64 %t1915, 0
  br i1 %t1916, label %fixfast611, label %fixslow612
fixfast611:
  %t1917 = icmp eq i64 %t1913, 368
  %t1918 = select i1 %t1917, i64 257, i64 1
  br label %fixmerge613
fixslow612:
  %t1919 = call i64 @rt_num_eq(i64 %t1913, i64 368)
  br label %fixmerge613
fixmerge613:
  %t1920 = phi i64 [ %t1918, %fixfast611 ], [ %t1919, %fixslow612 ]
  ret i64 %t1920
}

define fastcc i64 @"emit.internal:code:rd-exp-char?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1925 = icmp eq i64 %argc, 1
  br i1 %t1925, label %argok615, label %arityerr614
arityerr614:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.125)
  unreachable
argok615:
  %t1926 = call i64 @rt_char_to_integer(i64 %a0)
  %t1927 = or i64 %t1926, 808
  %t1928 = and i64 %t1927, 7
  %t1929 = icmp eq i64 %t1928, 0
  br i1 %t1929, label %fixfast616, label %fixslow617
fixfast616:
  %t1930 = icmp eq i64 %t1926, 808
  %t1931 = select i1 %t1930, i64 257, i64 1
  br label %fixmerge618
fixslow617:
  %t1932 = call i64 @rt_num_eq(i64 %t1926, i64 808)
  br label %fixmerge618
fixmerge618:
  %t1933 = phi i64 [ %t1931, %fixfast616 ], [ %t1932, %fixslow617 ]
  %t1934 = icmp ne i64 %t1933, 1
  br i1 %t1934, label %then619, label %else620
then619:
  ret i64 %t1933
else620:
  %t1935 = or i64 %t1926, 552
  %t1936 = and i64 %t1935, 7
  %t1937 = icmp eq i64 %t1936, 0
  br i1 %t1937, label %fixfast621, label %fixslow622
fixfast621:
  %t1938 = icmp eq i64 %t1926, 552
  %t1939 = select i1 %t1938, i64 257, i64 1
  br label %fixmerge623
fixslow622:
  %t1940 = call i64 @rt_num_eq(i64 %t1926, i64 552)
  br label %fixmerge623
fixmerge623:
  %t1941 = phi i64 [ %t1939, %fixfast621 ], [ %t1940, %fixslow622 ]
  ret i64 %t1941
}

define fastcc i64 @"emit.internal:code:rd-sign-char?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1946 = icmp eq i64 %argc, 1
  br i1 %t1946, label %argok625, label %arityerr624
arityerr624:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.127)
  unreachable
argok625:
  %t1947 = call i64 @rt_char_to_integer(i64 %a0)
  %t1948 = or i64 %t1947, 344
  %t1949 = and i64 %t1948, 7
  %t1950 = icmp eq i64 %t1949, 0
  br i1 %t1950, label %fixfast626, label %fixslow627
fixfast626:
  %t1951 = icmp eq i64 %t1947, 344
  %t1952 = select i1 %t1951, i64 257, i64 1
  br label %fixmerge628
fixslow627:
  %t1953 = call i64 @rt_num_eq(i64 %t1947, i64 344)
  br label %fixmerge628
fixmerge628:
  %t1954 = phi i64 [ %t1952, %fixfast626 ], [ %t1953, %fixslow627 ]
  %t1955 = icmp ne i64 %t1954, 1
  br i1 %t1955, label %then629, label %else630
then629:
  ret i64 %t1954
else630:
  %t1956 = or i64 %t1947, 360
  %t1957 = and i64 %t1956, 7
  %t1958 = icmp eq i64 %t1957, 0
  br i1 %t1958, label %fixfast631, label %fixslow632
fixfast631:
  %t1959 = icmp eq i64 %t1947, 360
  %t1960 = select i1 %t1959, i64 257, i64 1
  br label %fixmerge633
fixslow632:
  %t1961 = call i64 @rt_num_eq(i64 %t1947, i64 360)
  br label %fixmerge633
fixmerge633:
  %t1962 = phi i64 [ %t1960, %fixfast631 ], [ %t1961, %fixslow632 ]
  ret i64 %t1962
}

define fastcc i64 @"emit.internal:code:rd-scan-digits"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1967 = icmp eq i64 %argc, 3
  br i1 %t1967, label %argok635, label %arityerr634
arityerr634:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.129)
  unreachable
argok635:
  %t1968 = or i64 %a1, %a2
  %t1969 = and i64 %t1968, 7
  %t1970 = icmp eq i64 %t1969, 0
  br i1 %t1970, label %fixfast636, label %fixslow637
fixfast636:
  %t1971 = icmp slt i64 %a1, %a2
  %t1972 = select i1 %t1971, i64 257, i64 1
  br label %fixmerge638
fixslow637:
  %t1973 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge638
fixmerge638:
  %t1974 = phi i64 [ %t1972, %fixfast636 ], [ %t1973, %fixslow637 ]
  %t1975 = icmp ne i64 %t1974, 1
  br i1 %t1975, label %then639, label %else640
then639:
  %t1976 = call i64 @rt_string_ref(i64 %a0, i64 %a1)
  %t1977 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t1977)
  %t1978 = and i64 %t1977, -8
  %t1979 = inttoptr i64 %t1978 to ptr
  %t1980 = load i64, ptr %t1979
  %t1981 = inttoptr i64 %t1980 to ptr
  %t1982 = call fastcc i64%t1981(i64 %t1977, i64 1, i64 %t1976, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge641
else640:
  br label %merge641
merge641:
  %t1983 = phi i64 [ %t1982, %then639 ], [ 1, %else640 ]
  %t1984 = icmp ne i64 %t1983, 1
  br i1 %t1984, label %then642, label %else643
then642:
  %t1985 = or i64 %a1, 8
  %t1986 = and i64 %t1985, 7
  %t1987 = icmp eq i64 %t1986, 0
  br i1 %t1987, label %fixfast644, label %fixslow645
fixfast644:
  %t1988 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t1989 = extractvalue {i64, i1} %t1988, 0
  %t1990 = extractvalue {i64, i1} %t1988, 1
  br i1 %t1990, label %fixslow645, label %fixmerge646
fixslow645:
  %t1991 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge646
fixmerge646:
  %t1992 = phi i64 [ %t1989, %fixfast644 ], [ %t1991, %fixslow645 ]
  %t1993 = load i64, ptr @"emit.internal:rd-scan-digits"
  call void @rt_check_callable(i64 %t1993)
  %t1994 = and i64 %t1993, -8
  %t1995 = inttoptr i64 %t1994 to ptr
  %t1996 = load i64, ptr %t1995
  %t1997 = inttoptr i64 %t1996 to ptr
  %t1998 = musttail call fastcc i64 %t1997(i64 %t1993, i64 3, i64 %a0, i64 %t1992, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1998
else643:
  ret i64 %a1
}

define fastcc i64 @"emit.internal:code:rd-flonum?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2003 = icmp eq i64 %argc, 1
  br i1 %t2003, label %argok648, label %arityerr647
arityerr647:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.131)
  unreachable
argok648:
  %t2004 = call i64 @rt_string_length(i64 %a0)
  %t2005 = or i64 0, %t2004
  %t2006 = and i64 %t2005, 7
  %t2007 = icmp eq i64 %t2006, 0
  br i1 %t2007, label %fixfast649, label %fixslow650
fixfast649:
  %t2008 = icmp slt i64 0, %t2004
  %t2009 = select i1 %t2008, i64 257, i64 1
  br label %fixmerge651
fixslow650:
  %t2010 = call i64 @rt_lt(i64 0, i64 %t2004)
  br label %fixmerge651
fixmerge651:
  %t2011 = phi i64 [ %t2009, %fixfast649 ], [ %t2010, %fixslow650 ]
  %t2012 = icmp ne i64 %t2011, 1
  br i1 %t2012, label %then652, label %else653
then652:
  %t2013 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t2014 = load i64, ptr @"emit.internal:rd-sign-char?"
  call void @rt_check_callable(i64 %t2014)
  %t2015 = and i64 %t2014, -8
  %t2016 = inttoptr i64 %t2015 to ptr
  %t2017 = load i64, ptr %t2016
  %t2018 = inttoptr i64 %t2017 to ptr
  %t2019 = call fastcc i64%t2018(i64 %t2014, i64 1, i64 %t2013, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2020 = icmp ne i64 %t2019, 1
  br i1 %t2020, label %then654, label %else655
then654:
  br label %merge656
else655:
  br label %merge656
merge656:
  %t2021 = phi i64 [ 8, %then654 ], [ 0, %else655 ]
  %t2022 = load i64, ptr @"emit.internal:rd-scan-digits"
  call void @rt_check_callable(i64 %t2022)
  %t2023 = and i64 %t2022, -8
  %t2024 = inttoptr i64 %t2023 to ptr
  %t2025 = load i64, ptr %t2024
  %t2026 = inttoptr i64 %t2025 to ptr
  %t2027 = call fastcc i64%t2026(i64 %t2022, i64 3, i64 %a0, i64 %t2021, i64 %t2004, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2028 = or i64 %t2027, %t2004
  %t2029 = and i64 %t2028, 7
  %t2030 = icmp eq i64 %t2029, 0
  br i1 %t2030, label %fixfast657, label %fixslow658
fixfast657:
  %t2031 = icmp slt i64 %t2027, %t2004
  %t2032 = select i1 %t2031, i64 257, i64 1
  br label %fixmerge659
fixslow658:
  %t2033 = call i64 @rt_lt(i64 %t2027, i64 %t2004)
  br label %fixmerge659
fixmerge659:
  %t2034 = phi i64 [ %t2032, %fixfast657 ], [ %t2033, %fixslow658 ]
  %t2035 = icmp ne i64 %t2034, 1
  br i1 %t2035, label %then660, label %else661
then660:
  %t2036 = call i64 @rt_string_ref(i64 %a0, i64 %t2027)
  %t2037 = load i64, ptr @"emit.internal:rd-dotchar?"
  call void @rt_check_callable(i64 %t2037)
  %t2038 = and i64 %t2037, -8
  %t2039 = inttoptr i64 %t2038 to ptr
  %t2040 = load i64, ptr %t2039
  %t2041 = inttoptr i64 %t2040 to ptr
  %t2042 = call fastcc i64%t2041(i64 %t2037, i64 1, i64 %t2036, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge662
else661:
  br label %merge662
merge662:
  %t2043 = phi i64 [ %t2042, %then660 ], [ 1, %else661 ]
  %t2044 = icmp ne i64 %t2043, 1
  br i1 %t2044, label %then663, label %else664
then663:
  %t2045 = or i64 %t2027, 8
  %t2046 = and i64 %t2045, 7
  %t2047 = icmp eq i64 %t2046, 0
  br i1 %t2047, label %fixfast666, label %fixslow667
fixfast666:
  %t2048 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2027, i64 8)
  %t2049 = extractvalue {i64, i1} %t2048, 0
  %t2050 = extractvalue {i64, i1} %t2048, 1
  br i1 %t2050, label %fixslow667, label %fixmerge668
fixslow667:
  %t2051 = call i64 @rt_add(i64 %t2027, i64 8)
  br label %fixmerge668
fixmerge668:
  %t2052 = phi i64 [ %t2049, %fixfast666 ], [ %t2051, %fixslow667 ]
  br label %merge665
else664:
  br label %merge665
merge665:
  %t2053 = phi i64 [ %t2052, %fixmerge668 ], [ %t2027, %else664 ]
  %t2054 = or i64 %t2027, %t2053
  %t2055 = and i64 %t2054, 7
  %t2056 = icmp eq i64 %t2055, 0
  br i1 %t2056, label %fixfast669, label %fixslow670
fixfast669:
  %t2057 = icmp slt i64 %t2027, %t2053
  %t2058 = select i1 %t2057, i64 257, i64 1
  br label %fixmerge671
fixslow670:
  %t2059 = call i64 @rt_lt(i64 %t2027, i64 %t2053)
  br label %fixmerge671
fixmerge671:
  %t2060 = phi i64 [ %t2058, %fixfast669 ], [ %t2059, %fixslow670 ]
  %t2061 = load i64, ptr @"emit.internal:rd-scan-digits"
  call void @rt_check_callable(i64 %t2061)
  %t2062 = and i64 %t2061, -8
  %t2063 = inttoptr i64 %t2062 to ptr
  %t2064 = load i64, ptr %t2063
  %t2065 = inttoptr i64 %t2064 to ptr
  %t2066 = call fastcc i64%t2065(i64 %t2061, i64 3, i64 %a0, i64 %t2053, i64 %t2004, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2067 = or i64 %t2021, %t2027
  %t2068 = and i64 %t2067, 7
  %t2069 = icmp eq i64 %t2068, 0
  br i1 %t2069, label %fixfast672, label %fixslow673
fixfast672:
  %t2070 = icmp slt i64 %t2021, %t2027
  %t2071 = select i1 %t2070, i64 257, i64 1
  br label %fixmerge674
fixslow673:
  %t2072 = call i64 @rt_lt(i64 %t2021, i64 %t2027)
  br label %fixmerge674
fixmerge674:
  %t2073 = phi i64 [ %t2071, %fixfast672 ], [ %t2072, %fixslow673 ]
  %t2074 = icmp ne i64 %t2073, 1
  br i1 %t2074, label %then675, label %else676
then675:
  br label %merge677
else676:
  %t2075 = or i64 %t2053, %t2066
  %t2076 = and i64 %t2075, 7
  %t2077 = icmp eq i64 %t2076, 0
  br i1 %t2077, label %fixfast678, label %fixslow679
fixfast678:
  %t2078 = icmp slt i64 %t2053, %t2066
  %t2079 = select i1 %t2078, i64 257, i64 1
  br label %fixmerge680
fixslow679:
  %t2080 = call i64 @rt_lt(i64 %t2053, i64 %t2066)
  br label %fixmerge680
fixmerge680:
  %t2081 = phi i64 [ %t2079, %fixfast678 ], [ %t2080, %fixslow679 ]
  br label %merge677
merge677:
  %t2082 = phi i64 [ %t2073, %then675 ], [ %t2081, %fixmerge680 ]
  %t2083 = icmp ne i64 %t2082, 1
  br i1 %t2083, label %then681, label %else682
then681:
  %t2084 = or i64 %t2066, %t2004
  %t2085 = and i64 %t2084, 7
  %t2086 = icmp eq i64 %t2085, 0
  br i1 %t2086, label %fixfast683, label %fixslow684
fixfast683:
  %t2087 = icmp slt i64 %t2066, %t2004
  %t2088 = select i1 %t2087, i64 257, i64 1
  br label %fixmerge685
fixslow684:
  %t2089 = call i64 @rt_lt(i64 %t2066, i64 %t2004)
  br label %fixmerge685
fixmerge685:
  %t2090 = phi i64 [ %t2088, %fixfast683 ], [ %t2089, %fixslow684 ]
  %t2091 = icmp ne i64 %t2090, 1
  br i1 %t2091, label %then686, label %else687
then686:
  %t2092 = call i64 @rt_string_ref(i64 %a0, i64 %t2066)
  %t2093 = load i64, ptr @"emit.internal:rd-exp-char?"
  call void @rt_check_callable(i64 %t2093)
  %t2094 = and i64 %t2093, -8
  %t2095 = inttoptr i64 %t2094 to ptr
  %t2096 = load i64, ptr %t2095
  %t2097 = inttoptr i64 %t2096 to ptr
  %t2098 = call fastcc i64%t2097(i64 %t2093, i64 1, i64 %t2092, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge688
else687:
  br label %merge688
merge688:
  %t2099 = phi i64 [ %t2098, %then686 ], [ 1, %else687 ]
  %t2100 = icmp ne i64 %t2099, 1
  br i1 %t2100, label %then689, label %else690
then689:
  %t2101 = or i64 %t2066, 8
  %t2102 = and i64 %t2101, 7
  %t2103 = icmp eq i64 %t2102, 0
  br i1 %t2103, label %fixfast692, label %fixslow693
fixfast692:
  %t2104 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2066, i64 8)
  %t2105 = extractvalue {i64, i1} %t2104, 0
  %t2106 = extractvalue {i64, i1} %t2104, 1
  br i1 %t2106, label %fixslow693, label %fixmerge694
fixslow693:
  %t2107 = call i64 @rt_add(i64 %t2066, i64 8)
  br label %fixmerge694
fixmerge694:
  %t2108 = phi i64 [ %t2105, %fixfast692 ], [ %t2107, %fixslow693 ]
  %t2109 = or i64 %t2108, %t2004
  %t2110 = and i64 %t2109, 7
  %t2111 = icmp eq i64 %t2110, 0
  br i1 %t2111, label %fixfast695, label %fixslow696
fixfast695:
  %t2112 = icmp slt i64 %t2108, %t2004
  %t2113 = select i1 %t2112, i64 257, i64 1
  br label %fixmerge697
fixslow696:
  %t2114 = call i64 @rt_lt(i64 %t2108, i64 %t2004)
  br label %fixmerge697
fixmerge697:
  %t2115 = phi i64 [ %t2113, %fixfast695 ], [ %t2114, %fixslow696 ]
  %t2116 = icmp ne i64 %t2115, 1
  br i1 %t2116, label %then698, label %else699
then698:
  %t2117 = or i64 %t2066, 8
  %t2118 = and i64 %t2117, 7
  %t2119 = icmp eq i64 %t2118, 0
  br i1 %t2119, label %fixfast701, label %fixslow702
fixfast701:
  %t2120 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2066, i64 8)
  %t2121 = extractvalue {i64, i1} %t2120, 0
  %t2122 = extractvalue {i64, i1} %t2120, 1
  br i1 %t2122, label %fixslow702, label %fixmerge703
fixslow702:
  %t2123 = call i64 @rt_add(i64 %t2066, i64 8)
  br label %fixmerge703
fixmerge703:
  %t2124 = phi i64 [ %t2121, %fixfast701 ], [ %t2123, %fixslow702 ]
  %t2125 = call i64 @rt_string_ref(i64 %a0, i64 %t2124)
  %t2126 = load i64, ptr @"emit.internal:rd-sign-char?"
  call void @rt_check_callable(i64 %t2126)
  %t2127 = and i64 %t2126, -8
  %t2128 = inttoptr i64 %t2127 to ptr
  %t2129 = load i64, ptr %t2128
  %t2130 = inttoptr i64 %t2129 to ptr
  %t2131 = call fastcc i64%t2130(i64 %t2126, i64 1, i64 %t2125, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge700
else699:
  br label %merge700
merge700:
  %t2132 = phi i64 [ %t2131, %fixmerge703 ], [ 1, %else699 ]
  %t2133 = icmp ne i64 %t2132, 1
  br i1 %t2133, label %then704, label %else705
then704:
  %t2134 = or i64 %t2066, 16
  %t2135 = and i64 %t2134, 7
  %t2136 = icmp eq i64 %t2135, 0
  br i1 %t2136, label %fixfast707, label %fixslow708
fixfast707:
  %t2137 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2066, i64 16)
  %t2138 = extractvalue {i64, i1} %t2137, 0
  %t2139 = extractvalue {i64, i1} %t2137, 1
  br i1 %t2139, label %fixslow708, label %fixmerge709
fixslow708:
  %t2140 = call i64 @rt_add(i64 %t2066, i64 16)
  br label %fixmerge709
fixmerge709:
  %t2141 = phi i64 [ %t2138, %fixfast707 ], [ %t2140, %fixslow708 ]
  br label %merge706
else705:
  %t2142 = or i64 %t2066, 8
  %t2143 = and i64 %t2142, 7
  %t2144 = icmp eq i64 %t2143, 0
  br i1 %t2144, label %fixfast710, label %fixslow711
fixfast710:
  %t2145 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2066, i64 8)
  %t2146 = extractvalue {i64, i1} %t2145, 0
  %t2147 = extractvalue {i64, i1} %t2145, 1
  br i1 %t2147, label %fixslow711, label %fixmerge712
fixslow711:
  %t2148 = call i64 @rt_add(i64 %t2066, i64 8)
  br label %fixmerge712
fixmerge712:
  %t2149 = phi i64 [ %t2146, %fixfast710 ], [ %t2148, %fixslow711 ]
  br label %merge706
merge706:
  %t2150 = phi i64 [ %t2141, %fixmerge709 ], [ %t2149, %fixmerge712 ]
  %t2151 = load i64, ptr @"emit.internal:rd-scan-digits"
  call void @rt_check_callable(i64 %t2151)
  %t2152 = and i64 %t2151, -8
  %t2153 = inttoptr i64 %t2152 to ptr
  %t2154 = load i64, ptr %t2153
  %t2155 = inttoptr i64 %t2154 to ptr
  %t2156 = call fastcc i64%t2155(i64 %t2151, i64 3, i64 %a0, i64 %t2150, i64 %t2004, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2157 = or i64 %t2150, %t2156
  %t2158 = and i64 %t2157, 7
  %t2159 = icmp eq i64 %t2158, 0
  br i1 %t2159, label %fixfast713, label %fixslow714
fixfast713:
  %t2160 = icmp slt i64 %t2150, %t2156
  %t2161 = select i1 %t2160, i64 257, i64 1
  br label %fixmerge715
fixslow714:
  %t2162 = call i64 @rt_lt(i64 %t2150, i64 %t2156)
  br label %fixmerge715
fixmerge715:
  %t2163 = phi i64 [ %t2161, %fixfast713 ], [ %t2162, %fixslow714 ]
  %t2164 = icmp ne i64 %t2163, 1
  br i1 %t2164, label %then716, label %else717
then716:
  br label %merge718
else717:
  br label %merge718
merge718:
  %t2165 = phi i64 [ %t2156, %then716 ], [ -8, %else717 ]
  br label %merge691
else690:
  br label %merge691
merge691:
  %t2166 = phi i64 [ %t2165, %merge718 ], [ %t2066, %else690 ]
  %t2167 = or i64 -8, %t2166
  %t2168 = and i64 %t2167, 7
  %t2169 = icmp eq i64 %t2168, 0
  br i1 %t2169, label %fixfast719, label %fixslow720
fixfast719:
  %t2170 = icmp slt i64 -8, %t2166
  %t2171 = select i1 %t2170, i64 257, i64 1
  br label %fixmerge721
fixslow720:
  %t2172 = call i64 @rt_lt(i64 -8, i64 %t2166)
  br label %fixmerge721
fixmerge721:
  %t2173 = phi i64 [ %t2171, %fixfast719 ], [ %t2172, %fixslow720 ]
  %t2174 = icmp ne i64 %t2173, 1
  br i1 %t2174, label %then722, label %else723
then722:
  %t2175 = or i64 %t2166, %t2004
  %t2176 = and i64 %t2175, 7
  %t2177 = icmp eq i64 %t2176, 0
  br i1 %t2177, label %fixfast724, label %fixslow725
fixfast724:
  %t2178 = icmp eq i64 %t2166, %t2004
  %t2179 = select i1 %t2178, i64 257, i64 1
  br label %fixmerge726
fixslow725:
  %t2180 = call i64 @rt_num_eq(i64 %t2166, i64 %t2004)
  br label %fixmerge726
fixmerge726:
  %t2181 = phi i64 [ %t2179, %fixfast724 ], [ %t2180, %fixslow725 ]
  %t2182 = icmp ne i64 %t2181, 1
  br i1 %t2182, label %then727, label %else728
then727:
  %t2183 = icmp ne i64 %t2060, 1
  br i1 %t2183, label %then729, label %else730
then729:
  ret i64 %t2060
else730:
  %t2184 = or i64 %t2066, %t2166
  %t2185 = and i64 %t2184, 7
  %t2186 = icmp eq i64 %t2185, 0
  br i1 %t2186, label %fixfast731, label %fixslow732
fixfast731:
  %t2187 = icmp slt i64 %t2066, %t2166
  %t2188 = select i1 %t2187, i64 257, i64 1
  br label %fixmerge733
fixslow732:
  %t2189 = call i64 @rt_lt(i64 %t2066, i64 %t2166)
  br label %fixmerge733
fixmerge733:
  %t2190 = phi i64 [ %t2188, %fixfast731 ], [ %t2189, %fixslow732 ]
  ret i64 %t2190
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
  %t2195 = icmp eq i64 %argc, 1
  br i1 %t2195, label %argok735, label %arityerr734
arityerr734:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.133)
  unreachable
argok735:
  %t2196 = and i64 %self, -8
  %t2197 = inttoptr i64 %t2196 to ptr
  %t2198 = getelementptr i64, ptr %t2197, i64 1
  %t2199 = load i64, ptr %t2198
  %t2200 = or i64 %a0, %t2199
  %t2201 = and i64 %t2200, 7
  %t2202 = icmp eq i64 %t2201, 0
  br i1 %t2202, label %fixfast736, label %fixslow737
fixfast736:
  %t2203 = icmp slt i64 %a0, %t2199
  %t2204 = select i1 %t2203, i64 257, i64 1
  br label %fixmerge738
fixslow737:
  %t2205 = call i64 @rt_lt(i64 %a0, i64 %t2199)
  br label %fixmerge738
fixmerge738:
  %t2206 = phi i64 [ %t2204, %fixfast736 ], [ %t2205, %fixslow737 ]
  %t2207 = icmp ne i64 %t2206, 1
  br i1 %t2207, label %then739, label %else740
then739:
  %t2208 = and i64 %self, -8
  %t2209 = inttoptr i64 %t2208 to ptr
  %t2210 = getelementptr i64, ptr %t2209, i64 2
  %t2211 = load i64, ptr %t2210
  %t2212 = call i64 @rt_string_ref(i64 %t2211, i64 %a0)
  %t2213 = load i64, ptr @"emit.internal:rd-fold-char"
  call void @rt_check_callable(i64 %t2213)
  %t2214 = and i64 %t2213, -8
  %t2215 = inttoptr i64 %t2214 to ptr
  %t2216 = load i64, ptr %t2215
  %t2217 = inttoptr i64 %t2216 to ptr
  %t2218 = call fastcc i64%t2217(i64 %t2213, i64 1, i64 %t2212, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2219 = call i64 @rt_char_to_integer(i64 %t2218)
  %t2220 = and i64 %self, -8
  %t2221 = inttoptr i64 %t2220 to ptr
  %t2222 = getelementptr i64, ptr %t2221, i64 3
  %t2223 = load i64, ptr %t2222
  %t2224 = call i64 @rt_string_ref(i64 %t2223, i64 %a0)
  %t2225 = call i64 @rt_char_to_integer(i64 %t2224)
  %t2226 = or i64 %t2219, %t2225
  %t2227 = and i64 %t2226, 7
  %t2228 = icmp eq i64 %t2227, 0
  br i1 %t2228, label %fixfast741, label %fixslow742
fixfast741:
  %t2229 = icmp eq i64 %t2219, %t2225
  %t2230 = select i1 %t2229, i64 257, i64 1
  br label %fixmerge743
fixslow742:
  %t2231 = call i64 @rt_num_eq(i64 %t2219, i64 %t2225)
  br label %fixmerge743
fixmerge743:
  %t2232 = phi i64 [ %t2230, %fixfast741 ], [ %t2231, %fixslow742 ]
  %t2233 = icmp ne i64 %t2232, 1
  br i1 %t2233, label %then744, label %else745
then744:
  %t2234 = or i64 %a0, 8
  %t2235 = and i64 %t2234, 7
  %t2236 = icmp eq i64 %t2235, 0
  br i1 %t2236, label %fixfast746, label %fixslow747
fixfast746:
  %t2237 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t2238 = extractvalue {i64, i1} %t2237, 0
  %t2239 = extractvalue {i64, i1} %t2237, 1
  br i1 %t2239, label %fixslow747, label %fixmerge748
fixslow747:
  %t2240 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge748
fixmerge748:
  %t2241 = phi i64 [ %t2238, %fixfast746 ], [ %t2240, %fixslow747 ]
  %t2242 = musttail call fastcc i64 @"emit.internal:code_853"(i64 %self, i64 1, i64 %t2241, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2242
else745:
  ret i64 1
else740:
  ret i64 257
}

define fastcc i64 @"emit.internal:code:rd-ci=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2243 = icmp eq i64 %argc, 2
  br i1 %t2243, label %argok750, label %arityerr749
arityerr749:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.135)
  unreachable
argok750:
  %t2244 = call i64 @rt_string_length(i64 %a0)
  %t2245 = call i64 @rt_string_length(i64 %a1)
  %t2246 = or i64 %t2244, %t2245
  %t2247 = and i64 %t2246, 7
  %t2248 = icmp eq i64 %t2247, 0
  br i1 %t2248, label %fixfast751, label %fixslow752
fixfast751:
  %t2249 = icmp eq i64 %t2244, %t2245
  %t2250 = select i1 %t2249, i64 257, i64 1
  br label %fixmerge753
fixslow752:
  %t2251 = call i64 @rt_num_eq(i64 %t2244, i64 %t2245)
  br label %fixmerge753
fixmerge753:
  %t2252 = phi i64 [ %t2250, %fixfast751 ], [ %t2251, %fixslow752 ]
  %t2253 = icmp ne i64 %t2252, 1
  br i1 %t2253, label %then754, label %else755
then754:
  %t2254 = call ptr @rt_alloc_words(i64 5)
  %t2255 = ptrtoint ptr %t2254 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_853" to i64), ptr %t2254
  %t2256 = or i64 %t2255, 4
  %t2257 = getelementptr i64, ptr %t2254, i64 1
  store i64 %t2244, ptr %t2257
  %t2258 = getelementptr i64, ptr %t2254, i64 2
  store i64 %a0, ptr %t2258
  %t2259 = getelementptr i64, ptr %t2254, i64 3
  store i64 %a1, ptr %t2259
  %t2260 = getelementptr i64, ptr %t2254, i64 4
  store i64 %t2256, ptr %t2260
  %t2261 = musttail call fastcc i64 @"emit.internal:code_853"(i64 %t2256, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2261
else755:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-nonfinite"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2266 = icmp eq i64 %argc, 1
  br i1 %t2266, label %argok757, label %arityerr756
arityerr756:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.137)
  unreachable
argok757:
  %t2267 = call i64 @rt_make_string(ptr @.str.lit.138, i64 6)
  %t2268 = load i64, ptr @"emit.internal:rd-ci=?"
  call void @rt_check_callable(i64 %t2268)
  %t2269 = and i64 %t2268, -8
  %t2270 = inttoptr i64 %t2269 to ptr
  %t2271 = load i64, ptr %t2270
  %t2272 = inttoptr i64 %t2271 to ptr
  %t2273 = call fastcc i64%t2272(i64 %t2268, i64 2, i64 %a0, i64 %t2267, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2274 = icmp ne i64 %t2273, 1
  br i1 %t2274, label %then758, label %else759
then758:
  %t2275 = call i64 @rt_make_string(ptr @.str.lit.139, i64 3)
  %t2276 = call i64 @rt_string_to_flonum(i64 %t2275)
  ret i64 %t2276
else759:
  %t2277 = call i64 @rt_make_string(ptr @.str.lit.140, i64 6)
  %t2278 = load i64, ptr @"emit.internal:rd-ci=?"
  call void @rt_check_callable(i64 %t2278)
  %t2279 = and i64 %t2278, -8
  %t2280 = inttoptr i64 %t2279 to ptr
  %t2281 = load i64, ptr %t2280
  %t2282 = inttoptr i64 %t2281 to ptr
  %t2283 = call fastcc i64%t2282(i64 %t2278, i64 2, i64 %a0, i64 %t2277, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2284 = icmp ne i64 %t2283, 1
  br i1 %t2284, label %then760, label %else761
then760:
  %t2285 = call i64 @rt_make_string(ptr @.str.lit.141, i64 4)
  %t2286 = call i64 @rt_string_to_flonum(i64 %t2285)
  ret i64 %t2286
else761:
  %t2287 = call i64 @rt_make_string(ptr @.str.lit.142, i64 6)
  %t2288 = load i64, ptr @"emit.internal:rd-ci=?"
  call void @rt_check_callable(i64 %t2288)
  %t2289 = and i64 %t2288, -8
  %t2290 = inttoptr i64 %t2289 to ptr
  %t2291 = load i64, ptr %t2290
  %t2292 = inttoptr i64 %t2291 to ptr
  %t2293 = call fastcc i64%t2292(i64 %t2288, i64 2, i64 %a0, i64 %t2287, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2294 = icmp ne i64 %t2293, 1
  br i1 %t2294, label %then762, label %else763
then762:
  %t2295 = call i64 @rt_make_string(ptr @.str.lit.143, i64 3)
  %t2296 = call i64 @rt_string_to_flonum(i64 %t2295)
  ret i64 %t2296
else763:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-radix-letter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2301 = icmp eq i64 %argc, 1
  br i1 %t2301, label %argok765, label %arityerr764
arityerr764:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.145)
  unreachable
argok765:
  %t2302 = call i64 @rt_char_to_integer(i64 %a0)
  %t2303 = or i64 %t2302, 784
  %t2304 = and i64 %t2303, 7
  %t2305 = icmp eq i64 %t2304, 0
  br i1 %t2305, label %fixfast766, label %fixslow767
fixfast766:
  %t2306 = icmp eq i64 %t2302, 784
  %t2307 = select i1 %t2306, i64 257, i64 1
  br label %fixmerge768
fixslow767:
  %t2308 = call i64 @rt_num_eq(i64 %t2302, i64 784)
  br label %fixmerge768
fixmerge768:
  %t2309 = phi i64 [ %t2307, %fixfast766 ], [ %t2308, %fixslow767 ]
  %t2310 = icmp ne i64 %t2309, 1
  br i1 %t2310, label %then769, label %else770
then769:
  br label %merge771
else770:
  %t2311 = or i64 %t2302, 528
  %t2312 = and i64 %t2311, 7
  %t2313 = icmp eq i64 %t2312, 0
  br i1 %t2313, label %fixfast772, label %fixslow773
fixfast772:
  %t2314 = icmp eq i64 %t2302, 528
  %t2315 = select i1 %t2314, i64 257, i64 1
  br label %fixmerge774
fixslow773:
  %t2316 = call i64 @rt_num_eq(i64 %t2302, i64 528)
  br label %fixmerge774
fixmerge774:
  %t2317 = phi i64 [ %t2315, %fixfast772 ], [ %t2316, %fixslow773 ]
  br label %merge771
merge771:
  %t2318 = phi i64 [ %t2309, %then769 ], [ %t2317, %fixmerge774 ]
  %t2319 = icmp ne i64 %t2318, 1
  br i1 %t2319, label %then775, label %else776
then775:
  ret i64 16
else776:
  %t2320 = or i64 %t2302, 888
  %t2321 = and i64 %t2320, 7
  %t2322 = icmp eq i64 %t2321, 0
  br i1 %t2322, label %fixfast777, label %fixslow778
fixfast777:
  %t2323 = icmp eq i64 %t2302, 888
  %t2324 = select i1 %t2323, i64 257, i64 1
  br label %fixmerge779
fixslow778:
  %t2325 = call i64 @rt_num_eq(i64 %t2302, i64 888)
  br label %fixmerge779
fixmerge779:
  %t2326 = phi i64 [ %t2324, %fixfast777 ], [ %t2325, %fixslow778 ]
  %t2327 = icmp ne i64 %t2326, 1
  br i1 %t2327, label %then780, label %else781
then780:
  br label %merge782
else781:
  %t2328 = or i64 %t2302, 632
  %t2329 = and i64 %t2328, 7
  %t2330 = icmp eq i64 %t2329, 0
  br i1 %t2330, label %fixfast783, label %fixslow784
fixfast783:
  %t2331 = icmp eq i64 %t2302, 632
  %t2332 = select i1 %t2331, i64 257, i64 1
  br label %fixmerge785
fixslow784:
  %t2333 = call i64 @rt_num_eq(i64 %t2302, i64 632)
  br label %fixmerge785
fixmerge785:
  %t2334 = phi i64 [ %t2332, %fixfast783 ], [ %t2333, %fixslow784 ]
  br label %merge782
merge782:
  %t2335 = phi i64 [ %t2326, %then780 ], [ %t2334, %fixmerge785 ]
  %t2336 = icmp ne i64 %t2335, 1
  br i1 %t2336, label %then786, label %else787
then786:
  ret i64 64
else787:
  %t2337 = or i64 %t2302, 800
  %t2338 = and i64 %t2337, 7
  %t2339 = icmp eq i64 %t2338, 0
  br i1 %t2339, label %fixfast788, label %fixslow789
fixfast788:
  %t2340 = icmp eq i64 %t2302, 800
  %t2341 = select i1 %t2340, i64 257, i64 1
  br label %fixmerge790
fixslow789:
  %t2342 = call i64 @rt_num_eq(i64 %t2302, i64 800)
  br label %fixmerge790
fixmerge790:
  %t2343 = phi i64 [ %t2341, %fixfast788 ], [ %t2342, %fixslow789 ]
  %t2344 = icmp ne i64 %t2343, 1
  br i1 %t2344, label %then791, label %else792
then791:
  br label %merge793
else792:
  %t2345 = or i64 %t2302, 544
  %t2346 = and i64 %t2345, 7
  %t2347 = icmp eq i64 %t2346, 0
  br i1 %t2347, label %fixfast794, label %fixslow795
fixfast794:
  %t2348 = icmp eq i64 %t2302, 544
  %t2349 = select i1 %t2348, i64 257, i64 1
  br label %fixmerge796
fixslow795:
  %t2350 = call i64 @rt_num_eq(i64 %t2302, i64 544)
  br label %fixmerge796
fixmerge796:
  %t2351 = phi i64 [ %t2349, %fixfast794 ], [ %t2350, %fixslow795 ]
  br label %merge793
merge793:
  %t2352 = phi i64 [ %t2343, %then791 ], [ %t2351, %fixmerge796 ]
  %t2353 = icmp ne i64 %t2352, 1
  br i1 %t2353, label %then797, label %else798
then797:
  ret i64 80
else798:
  %t2354 = or i64 %t2302, 960
  %t2355 = and i64 %t2354, 7
  %t2356 = icmp eq i64 %t2355, 0
  br i1 %t2356, label %fixfast799, label %fixslow800
fixfast799:
  %t2357 = icmp eq i64 %t2302, 960
  %t2358 = select i1 %t2357, i64 257, i64 1
  br label %fixmerge801
fixslow800:
  %t2359 = call i64 @rt_num_eq(i64 %t2302, i64 960)
  br label %fixmerge801
fixmerge801:
  %t2360 = phi i64 [ %t2358, %fixfast799 ], [ %t2359, %fixslow800 ]
  %t2361 = icmp ne i64 %t2360, 1
  br i1 %t2361, label %then802, label %else803
then802:
  br label %merge804
else803:
  %t2362 = or i64 %t2302, 704
  %t2363 = and i64 %t2362, 7
  %t2364 = icmp eq i64 %t2363, 0
  br i1 %t2364, label %fixfast805, label %fixslow806
fixfast805:
  %t2365 = icmp eq i64 %t2302, 704
  %t2366 = select i1 %t2365, i64 257, i64 1
  br label %fixmerge807
fixslow806:
  %t2367 = call i64 @rt_num_eq(i64 %t2302, i64 704)
  br label %fixmerge807
fixmerge807:
  %t2368 = phi i64 [ %t2366, %fixfast805 ], [ %t2367, %fixslow806 ]
  br label %merge804
merge804:
  %t2369 = phi i64 [ %t2360, %then802 ], [ %t2368, %fixmerge807 ]
  %t2370 = icmp ne i64 %t2369, 1
  br i1 %t2370, label %then808, label %else809
then808:
  ret i64 128
else809:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-exactness-letter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2375 = icmp eq i64 %argc, 1
  br i1 %t2375, label %argok811, label %arityerr810
arityerr810:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.147)
  unreachable
argok811:
  %t2376 = call i64 @rt_char_to_integer(i64 %a0)
  %t2377 = or i64 %t2376, 808
  %t2378 = and i64 %t2377, 7
  %t2379 = icmp eq i64 %t2378, 0
  br i1 %t2379, label %fixfast812, label %fixslow813
fixfast812:
  %t2380 = icmp eq i64 %t2376, 808
  %t2381 = select i1 %t2380, i64 257, i64 1
  br label %fixmerge814
fixslow813:
  %t2382 = call i64 @rt_num_eq(i64 %t2376, i64 808)
  br label %fixmerge814
fixmerge814:
  %t2383 = phi i64 [ %t2381, %fixfast812 ], [ %t2382, %fixslow813 ]
  %t2384 = icmp ne i64 %t2383, 1
  br i1 %t2384, label %then815, label %else816
then815:
  br label %merge817
else816:
  %t2385 = or i64 %t2376, 552
  %t2386 = and i64 %t2385, 7
  %t2387 = icmp eq i64 %t2386, 0
  br i1 %t2387, label %fixfast818, label %fixslow819
fixfast818:
  %t2388 = icmp eq i64 %t2376, 552
  %t2389 = select i1 %t2388, i64 257, i64 1
  br label %fixmerge820
fixslow819:
  %t2390 = call i64 @rt_num_eq(i64 %t2376, i64 552)
  br label %fixmerge820
fixmerge820:
  %t2391 = phi i64 [ %t2389, %fixfast818 ], [ %t2390, %fixslow819 ]
  br label %merge817
merge817:
  %t2392 = phi i64 [ %t2383, %then815 ], [ %t2391, %fixmerge820 ]
  %t2393 = icmp ne i64 %t2392, 1
  br i1 %t2393, label %then821, label %else822
then821:
  ret i64 8
else822:
  %t2394 = or i64 %t2376, 840
  %t2395 = and i64 %t2394, 7
  %t2396 = icmp eq i64 %t2395, 0
  br i1 %t2396, label %fixfast823, label %fixslow824
fixfast823:
  %t2397 = icmp eq i64 %t2376, 840
  %t2398 = select i1 %t2397, i64 257, i64 1
  br label %fixmerge825
fixslow824:
  %t2399 = call i64 @rt_num_eq(i64 %t2376, i64 840)
  br label %fixmerge825
fixmerge825:
  %t2400 = phi i64 [ %t2398, %fixfast823 ], [ %t2399, %fixslow824 ]
  %t2401 = icmp ne i64 %t2400, 1
  br i1 %t2401, label %then826, label %else827
then826:
  br label %merge828
else827:
  %t2402 = or i64 %t2376, 584
  %t2403 = and i64 %t2402, 7
  %t2404 = icmp eq i64 %t2403, 0
  br i1 %t2404, label %fixfast829, label %fixslow830
fixfast829:
  %t2405 = icmp eq i64 %t2376, 584
  %t2406 = select i1 %t2405, i64 257, i64 1
  br label %fixmerge831
fixslow830:
  %t2407 = call i64 @rt_num_eq(i64 %t2376, i64 584)
  br label %fixmerge831
fixmerge831:
  %t2408 = phi i64 [ %t2406, %fixfast829 ], [ %t2407, %fixslow830 ]
  br label %merge828
merge828:
  %t2409 = phi i64 [ %t2400, %then826 ], [ %t2408, %fixmerge831 ]
  %t2410 = icmp ne i64 %t2409, 1
  br i1 %t2410, label %then832, label %else833
then832:
  ret i64 16
else833:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-scan-prefixes"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2415 = icmp eq i64 %argc, 5
  br i1 %t2415, label %argok835, label %arityerr834
arityerr834:
  call void @rt_arity_error(i64 5, i64 %argc, ptr @.proc.149)
  unreachable
argok835:
  %t2416 = or i64 %a2, %a1
  %t2417 = and i64 %t2416, 7
  %t2418 = icmp eq i64 %t2417, 0
  br i1 %t2418, label %fixfast836, label %fixslow837
fixfast836:
  %t2419 = icmp slt i64 %a2, %a1
  %t2420 = select i1 %t2419, i64 257, i64 1
  br label %fixmerge838
fixslow837:
  %t2421 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge838
fixmerge838:
  %t2422 = phi i64 [ %t2420, %fixfast836 ], [ %t2421, %fixslow837 ]
  %t2423 = icmp ne i64 %t2422, 1
  br i1 %t2423, label %then839, label %else840
then839:
  %t2424 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t2425 = call i64 @rt_char_to_integer(i64 %t2424)
  %t2426 = or i64 %t2425, 280
  %t2427 = and i64 %t2426, 7
  %t2428 = icmp eq i64 %t2427, 0
  br i1 %t2428, label %fixfast842, label %fixslow843
fixfast842:
  %t2429 = icmp eq i64 %t2425, 280
  %t2430 = select i1 %t2429, i64 257, i64 1
  br label %fixmerge844
fixslow843:
  %t2431 = call i64 @rt_num_eq(i64 %t2425, i64 280)
  br label %fixmerge844
fixmerge844:
  %t2432 = phi i64 [ %t2430, %fixfast842 ], [ %t2431, %fixslow843 ]
  br label %merge841
else840:
  br label %merge841
merge841:
  %t2433 = phi i64 [ %t2432, %fixmerge844 ], [ 1, %else840 ]
  %t2434 = icmp ne i64 %t2433, 1
  br i1 %t2434, label %then845, label %else846
then845:
  %t2435 = or i64 %a2, 8
  %t2436 = and i64 %t2435, 7
  %t2437 = icmp eq i64 %t2436, 0
  br i1 %t2437, label %fixfast847, label %fixslow848
fixfast847:
  %t2438 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2439 = extractvalue {i64, i1} %t2438, 0
  %t2440 = extractvalue {i64, i1} %t2438, 1
  br i1 %t2440, label %fixslow848, label %fixmerge849
fixslow848:
  %t2441 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge849
fixmerge849:
  %t2442 = phi i64 [ %t2439, %fixfast847 ], [ %t2441, %fixslow848 ]
  %t2443 = or i64 %t2442, %a1
  %t2444 = and i64 %t2443, 7
  %t2445 = icmp eq i64 %t2444, 0
  br i1 %t2445, label %fixfast850, label %fixslow851
fixfast850:
  %t2446 = icmp slt i64 %t2442, %a1
  %t2447 = select i1 %t2446, i64 257, i64 1
  br label %fixmerge852
fixslow851:
  %t2448 = call i64 @rt_lt(i64 %t2442, i64 %a1)
  br label %fixmerge852
fixmerge852:
  %t2449 = phi i64 [ %t2447, %fixfast850 ], [ %t2448, %fixslow851 ]
  %t2450 = icmp ne i64 %t2449, 1
  br i1 %t2450, label %then853, label %else854
then853:
  %t2451 = or i64 %a2, 8
  %t2452 = and i64 %t2451, 7
  %t2453 = icmp eq i64 %t2452, 0
  br i1 %t2453, label %fixfast855, label %fixslow856
fixfast855:
  %t2454 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2455 = extractvalue {i64, i1} %t2454, 0
  %t2456 = extractvalue {i64, i1} %t2454, 1
  br i1 %t2456, label %fixslow856, label %fixmerge857
fixslow856:
  %t2457 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge857
fixmerge857:
  %t2458 = phi i64 [ %t2455, %fixfast855 ], [ %t2457, %fixslow856 ]
  %t2459 = call i64 @rt_string_ref(i64 %a0, i64 %t2458)
  %t2460 = load i64, ptr @"emit.internal:rd-radix-letter"
  call void @rt_check_callable(i64 %t2460)
  %t2461 = and i64 %t2460, -8
  %t2462 = inttoptr i64 %t2461 to ptr
  %t2463 = load i64, ptr %t2462
  %t2464 = inttoptr i64 %t2463 to ptr
  %t2465 = call fastcc i64%t2464(i64 %t2460, i64 1, i64 %t2459, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2466 = icmp ne i64 %t2465, 1
  br i1 %t2466, label %then858, label %else859
then858:
  %t2467 = icmp ne i64 %a3, 1
  br i1 %t2467, label %then860, label %else861
then860:
  ret i64 1
else861:
  %t2468 = or i64 %a2, 16
  %t2469 = and i64 %t2468, 7
  %t2470 = icmp eq i64 %t2469, 0
  br i1 %t2470, label %fixfast862, label %fixslow863
fixfast862:
  %t2471 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t2472 = extractvalue {i64, i1} %t2471, 0
  %t2473 = extractvalue {i64, i1} %t2471, 1
  br i1 %t2473, label %fixslow863, label %fixmerge864
fixslow863:
  %t2474 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge864
fixmerge864:
  %t2475 = phi i64 [ %t2472, %fixfast862 ], [ %t2474, %fixslow863 ]
  %t2476 = load i64, ptr @"emit.internal:rd-scan-prefixes"
  call void @rt_check_callable(i64 %t2476)
  %t2477 = and i64 %t2476, -8
  %t2478 = inttoptr i64 %t2477 to ptr
  %t2479 = load i64, ptr %t2478
  %t2480 = inttoptr i64 %t2479 to ptr
  %t2481 = musttail call fastcc i64 %t2480(i64 %t2476, i64 5, i64 %a0, i64 %a1, i64 %t2475, i64 %t2465, i64 %a4, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2481
else859:
  %t2482 = or i64 %a2, 8
  %t2483 = and i64 %t2482, 7
  %t2484 = icmp eq i64 %t2483, 0
  br i1 %t2484, label %fixfast865, label %fixslow866
fixfast865:
  %t2485 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2486 = extractvalue {i64, i1} %t2485, 0
  %t2487 = extractvalue {i64, i1} %t2485, 1
  br i1 %t2487, label %fixslow866, label %fixmerge867
fixslow866:
  %t2488 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge867
fixmerge867:
  %t2489 = phi i64 [ %t2486, %fixfast865 ], [ %t2488, %fixslow866 ]
  %t2490 = call i64 @rt_string_ref(i64 %a0, i64 %t2489)
  %t2491 = load i64, ptr @"emit.internal:rd-exactness-letter"
  call void @rt_check_callable(i64 %t2491)
  %t2492 = and i64 %t2491, -8
  %t2493 = inttoptr i64 %t2492 to ptr
  %t2494 = load i64, ptr %t2493
  %t2495 = inttoptr i64 %t2494 to ptr
  %t2496 = call fastcc i64%t2495(i64 %t2491, i64 1, i64 %t2490, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2497 = icmp ne i64 %t2496, 1
  br i1 %t2497, label %then868, label %else869
then868:
  %t2498 = icmp ne i64 %a4, 1
  br i1 %t2498, label %then870, label %else871
then870:
  ret i64 1
else871:
  %t2499 = or i64 %a2, 16
  %t2500 = and i64 %t2499, 7
  %t2501 = icmp eq i64 %t2500, 0
  br i1 %t2501, label %fixfast872, label %fixslow873
fixfast872:
  %t2502 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t2503 = extractvalue {i64, i1} %t2502, 0
  %t2504 = extractvalue {i64, i1} %t2502, 1
  br i1 %t2504, label %fixslow873, label %fixmerge874
fixslow873:
  %t2505 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge874
fixmerge874:
  %t2506 = phi i64 [ %t2503, %fixfast872 ], [ %t2505, %fixslow873 ]
  %t2507 = load i64, ptr @"emit.internal:rd-scan-prefixes"
  call void @rt_check_callable(i64 %t2507)
  %t2508 = and i64 %t2507, -8
  %t2509 = inttoptr i64 %t2508 to ptr
  %t2510 = load i64, ptr %t2509
  %t2511 = inttoptr i64 %t2510 to ptr
  %t2512 = musttail call fastcc i64 %t2511(i64 %t2507, i64 5, i64 %a0, i64 %a1, i64 %t2506, i64 %a3, i64 %t2496, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2512
else869:
  ret i64 1
else854:
  ret i64 1
else846:
  %t2513 = call i64 @rt_cons(i64 %a4, i64 %a2)
  %t2514 = call i64 @rt_cons(i64 %a3, i64 %t2513)
  ret i64 %t2514
}

define fastcc i64 @"emit.internal:code:rd-radix-scan"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2519 = icmp eq i64 %argc, 4
  br i1 %t2519, label %argok876, label %arityerr875
arityerr875:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.151)
  unreachable
argok876:
  %t2520 = or i64 %a2, %a1
  %t2521 = and i64 %t2520, 7
  %t2522 = icmp eq i64 %t2521, 0
  br i1 %t2522, label %fixfast877, label %fixslow878
fixfast877:
  %t2523 = icmp slt i64 %a2, %a1
  %t2524 = select i1 %t2523, i64 257, i64 1
  br label %fixmerge879
fixslow878:
  %t2525 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge879
fixmerge879:
  %t2526 = phi i64 [ %t2524, %fixfast877 ], [ %t2525, %fixslow878 ]
  %t2527 = icmp ne i64 %t2526, 1
  br i1 %t2527, label %then880, label %else881
then880:
  %t2528 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t2529 = load i64, ptr @"emit.internal:%digit-in-radix"
  call void @rt_check_callable(i64 %t2529)
  %t2530 = and i64 %t2529, -8
  %t2531 = inttoptr i64 %t2530 to ptr
  %t2532 = load i64, ptr %t2531
  %t2533 = inttoptr i64 %t2532 to ptr
  %t2534 = call fastcc i64%t2533(i64 %t2529, i64 2, i64 %t2528, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge882
else881:
  br label %merge882
merge882:
  %t2535 = phi i64 [ %t2534, %then880 ], [ 1, %else881 ]
  %t2536 = icmp ne i64 %t2535, 1
  br i1 %t2536, label %then883, label %else884
then883:
  %t2537 = or i64 %a2, 8
  %t2538 = and i64 %t2537, 7
  %t2539 = icmp eq i64 %t2538, 0
  br i1 %t2539, label %fixfast885, label %fixslow886
fixfast885:
  %t2540 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2541 = extractvalue {i64, i1} %t2540, 0
  %t2542 = extractvalue {i64, i1} %t2540, 1
  br i1 %t2542, label %fixslow886, label %fixmerge887
fixslow886:
  %t2543 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge887
fixmerge887:
  %t2544 = phi i64 [ %t2541, %fixfast885 ], [ %t2543, %fixslow886 ]
  %t2545 = load i64, ptr @"emit.internal:rd-radix-scan"
  call void @rt_check_callable(i64 %t2545)
  %t2546 = and i64 %t2545, -8
  %t2547 = inttoptr i64 %t2546 to ptr
  %t2548 = load i64, ptr %t2547
  %t2549 = inttoptr i64 %t2548 to ptr
  %t2550 = musttail call fastcc i64 %t2549(i64 %t2545, i64 4, i64 %a0, i64 %a1, i64 %t2544, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2550
else884:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-rational-body?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2555 = icmp eq i64 %argc, 4
  br i1 %t2555, label %argok889, label %arityerr888
arityerr888:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.153)
  unreachable
argok889:
  %t2556 = or i64 %a2, %a1
  %t2557 = and i64 %t2556, 7
  %t2558 = icmp eq i64 %t2557, 0
  br i1 %t2558, label %fixfast890, label %fixslow891
fixfast890:
  %t2559 = icmp slt i64 %a2, %a1
  %t2560 = select i1 %t2559, i64 257, i64 1
  br label %fixmerge892
fixslow891:
  %t2561 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge892
fixmerge892:
  %t2562 = phi i64 [ %t2560, %fixfast890 ], [ %t2561, %fixslow891 ]
  %t2563 = icmp ne i64 %t2562, 1
  br i1 %t2563, label %then893, label %else894
then893:
  %t2564 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t2565 = load i64, ptr @"emit.internal:rd-sign-char?"
  call void @rt_check_callable(i64 %t2565)
  %t2566 = and i64 %t2565, -8
  %t2567 = inttoptr i64 %t2566 to ptr
  %t2568 = load i64, ptr %t2567
  %t2569 = inttoptr i64 %t2568 to ptr
  %t2570 = call fastcc i64%t2569(i64 %t2565, i64 1, i64 %t2564, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge895
else894:
  br label %merge895
merge895:
  %t2571 = phi i64 [ %t2570, %then893 ], [ 1, %else894 ]
  %t2572 = icmp ne i64 %t2571, 1
  br i1 %t2572, label %then896, label %else897
then896:
  %t2573 = or i64 %a2, 8
  %t2574 = and i64 %t2573, 7
  %t2575 = icmp eq i64 %t2574, 0
  br i1 %t2575, label %fixfast899, label %fixslow900
fixfast899:
  %t2576 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t2577 = extractvalue {i64, i1} %t2576, 0
  %t2578 = extractvalue {i64, i1} %t2576, 1
  br i1 %t2578, label %fixslow900, label %fixmerge901
fixslow900:
  %t2579 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge901
fixmerge901:
  %t2580 = phi i64 [ %t2577, %fixfast899 ], [ %t2579, %fixslow900 ]
  br label %merge898
else897:
  br label %merge898
merge898:
  %t2581 = phi i64 [ %t2580, %fixmerge901 ], [ %a2, %else897 ]
  %t2582 = load i64, ptr @"emit.internal:rd-radix-scan"
  call void @rt_check_callable(i64 %t2582)
  %t2583 = and i64 %t2582, -8
  %t2584 = inttoptr i64 %t2583 to ptr
  %t2585 = load i64, ptr %t2584
  %t2586 = inttoptr i64 %t2585 to ptr
  %t2587 = call fastcc i64%t2586(i64 %t2582, i64 4, i64 %a0, i64 %a1, i64 %t2581, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2588 = or i64 %t2581, %t2587
  %t2589 = and i64 %t2588, 7
  %t2590 = icmp eq i64 %t2589, 0
  br i1 %t2590, label %fixfast902, label %fixslow903
fixfast902:
  %t2591 = icmp slt i64 %t2581, %t2587
  %t2592 = select i1 %t2591, i64 257, i64 1
  br label %fixmerge904
fixslow903:
  %t2593 = call i64 @rt_lt(i64 %t2581, i64 %t2587)
  br label %fixmerge904
fixmerge904:
  %t2594 = phi i64 [ %t2592, %fixfast902 ], [ %t2593, %fixslow903 ]
  %t2595 = icmp ne i64 %t2594, 1
  br i1 %t2595, label %then905, label %else906
then905:
  %t2596 = or i64 %t2587, %a1
  %t2597 = and i64 %t2596, 7
  %t2598 = icmp eq i64 %t2597, 0
  br i1 %t2598, label %fixfast907, label %fixslow908
fixfast907:
  %t2599 = icmp slt i64 %t2587, %a1
  %t2600 = select i1 %t2599, i64 257, i64 1
  br label %fixmerge909
fixslow908:
  %t2601 = call i64 @rt_lt(i64 %t2587, i64 %a1)
  br label %fixmerge909
fixmerge909:
  %t2602 = phi i64 [ %t2600, %fixfast907 ], [ %t2601, %fixslow908 ]
  %t2603 = icmp ne i64 %t2602, 1
  br i1 %t2603, label %then910, label %else911
then910:
  %t2604 = call i64 @rt_string_ref(i64 %a0, i64 %t2587)
  %t2605 = call i64 @rt_char_to_integer(i64 %t2604)
  %t2606 = or i64 %t2605, 376
  %t2607 = and i64 %t2606, 7
  %t2608 = icmp eq i64 %t2607, 0
  br i1 %t2608, label %fixfast912, label %fixslow913
fixfast912:
  %t2609 = icmp eq i64 %t2605, 376
  %t2610 = select i1 %t2609, i64 257, i64 1
  br label %fixmerge914
fixslow913:
  %t2611 = call i64 @rt_num_eq(i64 %t2605, i64 376)
  br label %fixmerge914
fixmerge914:
  %t2612 = phi i64 [ %t2610, %fixfast912 ], [ %t2611, %fixslow913 ]
  %t2613 = icmp ne i64 %t2612, 1
  br i1 %t2613, label %then915, label %else916
then915:
  %t2614 = or i64 %t2587, 8
  %t2615 = and i64 %t2614, 7
  %t2616 = icmp eq i64 %t2615, 0
  br i1 %t2616, label %fixfast917, label %fixslow918
fixfast917:
  %t2617 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2587, i64 8)
  %t2618 = extractvalue {i64, i1} %t2617, 0
  %t2619 = extractvalue {i64, i1} %t2617, 1
  br i1 %t2619, label %fixslow918, label %fixmerge919
fixslow918:
  %t2620 = call i64 @rt_add(i64 %t2587, i64 8)
  br label %fixmerge919
fixmerge919:
  %t2621 = phi i64 [ %t2618, %fixfast917 ], [ %t2620, %fixslow918 ]
  %t2622 = load i64, ptr @"emit.internal:rd-radix-scan"
  call void @rt_check_callable(i64 %t2622)
  %t2623 = and i64 %t2622, -8
  %t2624 = inttoptr i64 %t2623 to ptr
  %t2625 = load i64, ptr %t2624
  %t2626 = inttoptr i64 %t2625 to ptr
  %t2627 = call fastcc i64%t2626(i64 %t2622, i64 4, i64 %a0, i64 %a1, i64 %t2621, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2628 = or i64 %t2587, 8
  %t2629 = and i64 %t2628, 7
  %t2630 = icmp eq i64 %t2629, 0
  br i1 %t2630, label %fixfast920, label %fixslow921
fixfast920:
  %t2631 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2587, i64 8)
  %t2632 = extractvalue {i64, i1} %t2631, 0
  %t2633 = extractvalue {i64, i1} %t2631, 1
  br i1 %t2633, label %fixslow921, label %fixmerge922
fixslow921:
  %t2634 = call i64 @rt_add(i64 %t2587, i64 8)
  br label %fixmerge922
fixmerge922:
  %t2635 = phi i64 [ %t2632, %fixfast920 ], [ %t2634, %fixslow921 ]
  %t2636 = or i64 %t2635, %t2627
  %t2637 = and i64 %t2636, 7
  %t2638 = icmp eq i64 %t2637, 0
  br i1 %t2638, label %fixfast923, label %fixslow924
fixfast923:
  %t2639 = icmp slt i64 %t2635, %t2627
  %t2640 = select i1 %t2639, i64 257, i64 1
  br label %fixmerge925
fixslow924:
  %t2641 = call i64 @rt_lt(i64 %t2635, i64 %t2627)
  br label %fixmerge925
fixmerge925:
  %t2642 = phi i64 [ %t2640, %fixfast923 ], [ %t2641, %fixslow924 ]
  %t2643 = icmp ne i64 %t2642, 1
  br i1 %t2643, label %then926, label %else927
then926:
  %t2644 = or i64 %t2627, %a1
  %t2645 = and i64 %t2644, 7
  %t2646 = icmp eq i64 %t2645, 0
  br i1 %t2646, label %fixfast928, label %fixslow929
fixfast928:
  %t2647 = icmp eq i64 %t2627, %a1
  %t2648 = select i1 %t2647, i64 257, i64 1
  br label %fixmerge930
fixslow929:
  %t2649 = call i64 @rt_num_eq(i64 %t2627, i64 %a1)
  br label %fixmerge930
fixmerge930:
  %t2650 = phi i64 [ %t2648, %fixfast928 ], [ %t2649, %fixslow929 ]
  ret i64 %t2650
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
  %t2655 = icmp eq i64 %argc, 2
  br i1 %t2655, label %argok932, label %arityerr931
arityerr931:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.155)
  unreachable
argok932:
  %t2656 = call i64 @rt_not(i64 %a1)
  %t2657 = icmp ne i64 %t2656, 1
  br i1 %t2657, label %then933, label %else934
then933:
  ret i64 %a0
else934:
  %t2658 = or i64 %a1, 16
  %t2659 = and i64 %t2658, 7
  %t2660 = icmp eq i64 %t2659, 0
  br i1 %t2660, label %fixfast935, label %fixslow936
fixfast935:
  %t2661 = icmp eq i64 %a1, 16
  %t2662 = select i1 %t2661, i64 257, i64 1
  br label %fixmerge937
fixslow936:
  %t2663 = call i64 @rt_num_eq(i64 %a1, i64 16)
  br label %fixmerge937
fixmerge937:
  %t2664 = phi i64 [ %t2662, %fixfast935 ], [ %t2663, %fixslow936 ]
  %t2665 = icmp ne i64 %t2664, 1
  br i1 %t2665, label %then938, label %else939
then938:
  %t2666 = call i64 @rt_exact_to_inexact(i64 %a0)
  ret i64 %t2666
else939:
  %t2667 = call i64 @rt_exact_p(i64 %a0)
  %t2668 = icmp ne i64 %t2667, 1
  br i1 %t2668, label %then940, label %else941
then940:
  ret i64 %a0
else941:
  %t2669 = call i64 @rt_flo_truncate(i64 %a0)
  %t2670 = or i64 %a0, %t2669
  %t2671 = and i64 %t2670, 7
  %t2672 = icmp eq i64 %t2671, 0
  br i1 %t2672, label %fixfast942, label %fixslow943
fixfast942:
  %t2673 = icmp eq i64 %a0, %t2669
  %t2674 = select i1 %t2673, i64 257, i64 1
  br label %fixmerge944
fixslow943:
  %t2675 = call i64 @rt_num_eq(i64 %a0, i64 %t2669)
  br label %fixmerge944
fixmerge944:
  %t2676 = phi i64 [ %t2674, %fixfast942 ], [ %t2675, %fixslow943 ]
  %t2677 = icmp ne i64 %t2676, 1
  br i1 %t2677, label %then945, label %else946
then945:
  %t2678 = call i64 @rt_inexact_to_exact(i64 %a0)
  ret i64 %t2678
else946:
  %t2679 = call i64 @rt_intern(ptr @.str.sym.156)
  ret i64 %t2679
}

define fastcc i64 @"emit.internal:code:rd-body-number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2684 = icmp eq i64 %argc, 3
  br i1 %t2684, label %argok948, label %arityerr947
arityerr947:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.158)
  unreachable
argok948:
  %t2685 = or i64 %a1, 80
  %t2686 = and i64 %t2685, 7
  %t2687 = icmp eq i64 %t2686, 0
  br i1 %t2687, label %fixfast949, label %fixslow950
fixfast949:
  %t2688 = icmp eq i64 %a1, 80
  %t2689 = select i1 %t2688, i64 257, i64 1
  br label %fixmerge951
fixslow950:
  %t2690 = call i64 @rt_num_eq(i64 %a1, i64 80)
  br label %fixmerge951
fixmerge951:
  %t2691 = phi i64 [ %t2689, %fixfast949 ], [ %t2690, %fixslow950 ]
  %t2692 = icmp ne i64 %t2691, 1
  br i1 %t2692, label %then952, label %else953
then952:
  %t2693 = load i64, ptr @"emit.internal:rd-numeric?"
  call void @rt_check_callable(i64 %t2693)
  %t2694 = and i64 %t2693, -8
  %t2695 = inttoptr i64 %t2694 to ptr
  %t2696 = load i64, ptr %t2695
  %t2697 = inttoptr i64 %t2696 to ptr
  %t2698 = call fastcc i64%t2697(i64 %t2693, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2699 = icmp ne i64 %t2698, 1
  br i1 %t2699, label %then954, label %else955
then954:
  %t2700 = load i64, ptr @"emit.internal:rd-parse-int"
  call void @rt_check_callable(i64 %t2700)
  %t2701 = and i64 %t2700, -8
  %t2702 = inttoptr i64 %t2701 to ptr
  %t2703 = load i64, ptr %t2702
  %t2704 = inttoptr i64 %t2703 to ptr
  %t2705 = call fastcc i64%t2704(i64 %t2700, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2706 = load i64, ptr @"emit.internal:rd-exactness-apply"
  call void @rt_check_callable(i64 %t2706)
  %t2707 = and i64 %t2706, -8
  %t2708 = inttoptr i64 %t2707 to ptr
  %t2709 = load i64, ptr %t2708
  %t2710 = inttoptr i64 %t2709 to ptr
  %t2711 = musttail call fastcc i64 %t2710(i64 %t2706, i64 2, i64 %t2705, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2711
else955:
  %t2712 = load i64, ptr @"emit.internal:rd-flonum?"
  call void @rt_check_callable(i64 %t2712)
  %t2713 = and i64 %t2712, -8
  %t2714 = inttoptr i64 %t2713 to ptr
  %t2715 = load i64, ptr %t2714
  %t2716 = inttoptr i64 %t2715 to ptr
  %t2717 = call fastcc i64%t2716(i64 %t2712, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2718 = icmp ne i64 %t2717, 1
  br i1 %t2718, label %then956, label %else957
then956:
  %t2719 = call i64 @rt_string_to_flonum(i64 %a0)
  %t2720 = load i64, ptr @"emit.internal:rd-exactness-apply"
  call void @rt_check_callable(i64 %t2720)
  %t2721 = and i64 %t2720, -8
  %t2722 = inttoptr i64 %t2721 to ptr
  %t2723 = load i64, ptr %t2722
  %t2724 = inttoptr i64 %t2723 to ptr
  %t2725 = musttail call fastcc i64 %t2724(i64 %t2720, i64 2, i64 %t2719, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2725
else957:
  %t2726 = load i64, ptr @"emit.internal:rd-nonfinite"
  call void @rt_check_callable(i64 %t2726)
  %t2727 = and i64 %t2726, -8
  %t2728 = inttoptr i64 %t2727 to ptr
  %t2729 = load i64, ptr %t2728
  %t2730 = inttoptr i64 %t2729 to ptr
  %t2731 = call fastcc i64%t2730(i64 %t2726, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2732 = call i64 @rt_not(i64 %t2731)
  %t2733 = icmp ne i64 %t2732, 1
  br i1 %t2733, label %then958, label %else959
then958:
  %t2734 = call i64 @rt_intern(ptr @.str.sym.159)
  ret i64 %t2734
else959:
  %t2735 = icmp ne i64 %a2, 1
  br i1 %t2735, label %then960, label %else961
then960:
  %t2736 = or i64 %a2, 8
  %t2737 = and i64 %t2736, 7
  %t2738 = icmp eq i64 %t2737, 0
  br i1 %t2738, label %fixfast963, label %fixslow964
fixfast963:
  %t2739 = icmp eq i64 %a2, 8
  %t2740 = select i1 %t2739, i64 257, i64 1
  br label %fixmerge965
fixslow964:
  %t2741 = call i64 @rt_num_eq(i64 %a2, i64 8)
  br label %fixmerge965
fixmerge965:
  %t2742 = phi i64 [ %t2740, %fixfast963 ], [ %t2741, %fixslow964 ]
  br label %merge962
else961:
  br label %merge962
merge962:
  %t2743 = phi i64 [ %t2742, %fixmerge965 ], [ 1, %else961 ]
  %t2744 = icmp ne i64 %t2743, 1
  br i1 %t2744, label %then966, label %else967
then966:
  %t2745 = call i64 @rt_intern(ptr @.str.sym.160)
  ret i64 %t2745
else967:
  %t2746 = load i64, ptr @"emit.internal:rd-exactness-apply"
  call void @rt_check_callable(i64 %t2746)
  %t2747 = and i64 %t2746, -8
  %t2748 = inttoptr i64 %t2747 to ptr
  %t2749 = load i64, ptr %t2748
  %t2750 = inttoptr i64 %t2749 to ptr
  %t2751 = musttail call fastcc i64 %t2750(i64 %t2746, i64 2, i64 %t2731, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2751
else953:
  %t2752 = load i64, ptr @"emit.internal:%string->int"
  call void @rt_check_callable(i64 %t2752)
  %t2753 = and i64 %t2752, -8
  %t2754 = inttoptr i64 %t2753 to ptr
  %t2755 = load i64, ptr %t2754
  %t2756 = inttoptr i64 %t2755 to ptr
  %t2757 = call fastcc i64%t2756(i64 %t2752, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2758 = icmp ne i64 %t2757, 1
  br i1 %t2758, label %then968, label %else969
then968:
  %t2759 = load i64, ptr @"emit.internal:rd-exactness-apply"
  call void @rt_check_callable(i64 %t2759)
  %t2760 = and i64 %t2759, -8
  %t2761 = inttoptr i64 %t2760 to ptr
  %t2762 = load i64, ptr %t2761
  %t2763 = inttoptr i64 %t2762 to ptr
  %t2764 = musttail call fastcc i64 %t2763(i64 %t2759, i64 2, i64 %t2757, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2764
else969:
  %t2765 = call i64 @rt_intern(ptr @.str.sym.159)
  ret i64 %t2765
}

define fastcc i64 @"emit.internal:code:rd-number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2770 = icmp eq i64 %argc, 2
  br i1 %t2770, label %argok971, label %arityerr970
arityerr970:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.162)
  unreachable
argok971:
  %t2771 = call i64 @rt_string_length(i64 %a0)
  %t2772 = or i64 0, %t2771
  %t2773 = and i64 %t2772, 7
  %t2774 = icmp eq i64 %t2773, 0
  br i1 %t2774, label %fixfast972, label %fixslow973
fixfast972:
  %t2775 = icmp slt i64 0, %t2771
  %t2776 = select i1 %t2775, i64 257, i64 1
  br label %fixmerge974
fixslow973:
  %t2777 = call i64 @rt_lt(i64 0, i64 %t2771)
  br label %fixmerge974
fixmerge974:
  %t2778 = phi i64 [ %t2776, %fixfast972 ], [ %t2777, %fixslow973 ]
  %t2779 = icmp ne i64 %t2778, 1
  br i1 %t2779, label %then975, label %else976
then975:
  %t2780 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t2781 = call i64 @rt_char_to_integer(i64 %t2780)
  %t2782 = or i64 %t2781, 280
  %t2783 = and i64 %t2782, 7
  %t2784 = icmp eq i64 %t2783, 0
  br i1 %t2784, label %fixfast978, label %fixslow979
fixfast978:
  %t2785 = icmp eq i64 %t2781, 280
  %t2786 = select i1 %t2785, i64 257, i64 1
  br label %fixmerge980
fixslow979:
  %t2787 = call i64 @rt_num_eq(i64 %t2781, i64 280)
  br label %fixmerge980
fixmerge980:
  %t2788 = phi i64 [ %t2786, %fixfast978 ], [ %t2787, %fixslow979 ]
  br label %merge977
else976:
  br label %merge977
merge977:
  %t2789 = phi i64 [ %t2788, %fixmerge980 ], [ 1, %else976 ]
  %t2790 = icmp ne i64 %t2789, 1
  br i1 %t2790, label %then981, label %else982
then981:
  %t2791 = load i64, ptr @"emit.internal:rd-scan-prefixes"
  call void @rt_check_callable(i64 %t2791)
  %t2792 = and i64 %t2791, -8
  %t2793 = inttoptr i64 %t2792 to ptr
  %t2794 = load i64, ptr %t2793
  %t2795 = inttoptr i64 %t2794 to ptr
  %t2796 = call fastcc i64%t2795(i64 %t2791, i64 5, i64 %a0, i64 %t2771, i64 0, i64 1, i64 1, i64 0, i64 0, i64 0, ptr null)
  %t2797 = call i64 @rt_not(i64 %t2796)
  %t2798 = icmp ne i64 %t2797, 1
  br i1 %t2798, label %then983, label %else984
then983:
  %t2799 = call i64 @rt_intern(ptr @.str.sym.160)
  ret i64 %t2799
else984:
  %t2800 = call i64 @rt_car(i64 %t2796)
  %t2801 = icmp ne i64 %t2800, 1
  br i1 %t2801, label %then985, label %else986
then985:
  %t2802 = call i64 @rt_car(i64 %t2796)
  br label %merge987
else986:
  br label %merge987
merge987:
  %t2803 = phi i64 [ %t2802, %then985 ], [ %a1, %else986 ]
  %t2804 = load i64, ptr @"emit.internal:cadr"
  call void @rt_check_callable(i64 %t2804)
  %t2805 = and i64 %t2804, -8
  %t2806 = inttoptr i64 %t2805 to ptr
  %t2807 = load i64, ptr %t2806
  %t2808 = inttoptr i64 %t2807 to ptr
  %t2809 = call fastcc i64%t2808(i64 %t2804, i64 1, i64 %t2796, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2810 = load i64, ptr @"emit.internal:cddr"
  call void @rt_check_callable(i64 %t2810)
  %t2811 = and i64 %t2810, -8
  %t2812 = inttoptr i64 %t2811 to ptr
  %t2813 = load i64, ptr %t2812
  %t2814 = inttoptr i64 %t2813 to ptr
  %t2815 = call fastcc i64%t2814(i64 %t2810, i64 1, i64 %t2796, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2816 = call i64 @rt_substring(i64 %a0, i64 %t2815, i64 %t2771)
  %t2817 = load i64, ptr @"emit.internal:rd-body-number"
  call void @rt_check_callable(i64 %t2817)
  %t2818 = and i64 %t2817, -8
  %t2819 = inttoptr i64 %t2818 to ptr
  %t2820 = load i64, ptr %t2819
  %t2821 = inttoptr i64 %t2820 to ptr
  %t2822 = call fastcc i64%t2821(i64 %t2817, i64 3, i64 %t2816, i64 %t2803, i64 %t2809, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2823 = call i64 @rt_intern(ptr @.str.sym.159)
  %t2824 = call i64 @rt_eq_p(i64 %t2822, i64 %t2823)
  %t2825 = icmp ne i64 %t2824, 1
  br i1 %t2825, label %then988, label %else989
then988:
  %t2826 = load i64, ptr @"emit.internal:rd-rational-body?"
  call void @rt_check_callable(i64 %t2826)
  %t2827 = and i64 %t2826, -8
  %t2828 = inttoptr i64 %t2827 to ptr
  %t2829 = load i64, ptr %t2828
  %t2830 = inttoptr i64 %t2829 to ptr
  %t2831 = call fastcc i64%t2830(i64 %t2826, i64 4, i64 %a0, i64 %t2771, i64 %t2815, i64 %t2803, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2832 = icmp ne i64 %t2831, 1
  br i1 %t2832, label %then990, label %else991
then990:
  %t2833 = call i64 @rt_intern(ptr @.str.sym.156)
  ret i64 %t2833
else991:
  %t2834 = call i64 @rt_intern(ptr @.str.sym.160)
  ret i64 %t2834
else989:
  ret i64 %t2822
else982:
  %t2835 = load i64, ptr @"emit.internal:rd-body-number"
  call void @rt_check_callable(i64 %t2835)
  %t2836 = and i64 %t2835, -8
  %t2837 = inttoptr i64 %t2836 to ptr
  %t2838 = load i64, ptr %t2837
  %t2839 = inttoptr i64 %t2838 to ptr
  %t2840 = call fastcc i64%t2839(i64 %t2835, i64 3, i64 %a0, i64 %a1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2841 = call i64 @rt_intern(ptr @.str.sym.159)
  %t2842 = call i64 @rt_eq_p(i64 %t2840, i64 %t2841)
  %t2843 = icmp ne i64 %t2842, 1
  br i1 %t2843, label %then992, label %else993
then992:
  %t2844 = load i64, ptr @"emit.internal:rd-rational-body?"
  call void @rt_check_callable(i64 %t2844)
  %t2845 = and i64 %t2844, -8
  %t2846 = inttoptr i64 %t2845 to ptr
  %t2847 = load i64, ptr %t2846
  %t2848 = inttoptr i64 %t2847 to ptr
  %t2849 = call fastcc i64%t2848(i64 %t2844, i64 4, i64 %a0, i64 %t2771, i64 0, i64 %a1, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2850 = icmp ne i64 %t2849, 1
  br i1 %t2850, label %then994, label %else995
then994:
  %t2851 = call i64 @rt_intern(ptr @.str.sym.156)
  ret i64 %t2851
else995:
  ret i64 %t2840
else993:
  ret i64 %t2840
}

define fastcc i64 @"emit.internal:code:rd-number-reason?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2856 = icmp eq i64 %argc, 1
  br i1 %t2856, label %argok997, label %arityerr996
arityerr996:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.164)
  unreachable
argok997:
  %t2857 = call i64 @rt_intern(ptr @.str.sym.156)
  %t2858 = call i64 @rt_eq_p(i64 %a0, i64 %t2857)
  %t2859 = icmp ne i64 %t2858, 1
  br i1 %t2859, label %then998, label %else999
then998:
  ret i64 %t2858
else999:
  %t2860 = call i64 @rt_intern(ptr @.str.sym.160)
  %t2861 = call i64 @rt_eq_p(i64 %a0, i64 %t2860)
  ret i64 %t2861
}

define fastcc i64 @"emit.internal:code:rd-fold-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2866 = icmp eq i64 %argc, 1
  br i1 %t2866, label %argok1001, label %arityerr1000
arityerr1000:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.166)
  unreachable
argok1001:
  %t2867 = call i64 @rt_char_to_integer(i64 %a0)
  %t2868 = or i64 512, %t2867
  %t2869 = and i64 %t2868, 7
  %t2870 = icmp eq i64 %t2869, 0
  br i1 %t2870, label %fixfast1002, label %fixslow1003
fixfast1002:
  %t2871 = icmp slt i64 512, %t2867
  %t2872 = select i1 %t2871, i64 257, i64 1
  br label %fixmerge1004
fixslow1003:
  %t2873 = call i64 @rt_lt(i64 512, i64 %t2867)
  br label %fixmerge1004
fixmerge1004:
  %t2874 = phi i64 [ %t2872, %fixfast1002 ], [ %t2873, %fixslow1003 ]
  %t2875 = icmp ne i64 %t2874, 1
  br i1 %t2875, label %then1005, label %else1006
then1005:
  %t2876 = or i64 %t2867, 728
  %t2877 = and i64 %t2876, 7
  %t2878 = icmp eq i64 %t2877, 0
  br i1 %t2878, label %fixfast1008, label %fixslow1009
fixfast1008:
  %t2879 = icmp slt i64 %t2867, 728
  %t2880 = select i1 %t2879, i64 257, i64 1
  br label %fixmerge1010
fixslow1009:
  %t2881 = call i64 @rt_lt(i64 %t2867, i64 728)
  br label %fixmerge1010
fixmerge1010:
  %t2882 = phi i64 [ %t2880, %fixfast1008 ], [ %t2881, %fixslow1009 ]
  br label %merge1007
else1006:
  br label %merge1007
merge1007:
  %t2883 = phi i64 [ %t2882, %fixmerge1010 ], [ 1, %else1006 ]
  %t2884 = icmp ne i64 %t2883, 1
  br i1 %t2884, label %then1011, label %else1012
then1011:
  %t2885 = or i64 %t2867, 256
  %t2886 = and i64 %t2885, 7
  %t2887 = icmp eq i64 %t2886, 0
  br i1 %t2887, label %fixfast1013, label %fixslow1014
fixfast1013:
  %t2888 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t2867, i64 256)
  %t2889 = extractvalue {i64, i1} %t2888, 0
  %t2890 = extractvalue {i64, i1} %t2888, 1
  br i1 %t2890, label %fixslow1014, label %fixmerge1015
fixslow1014:
  %t2891 = call i64 @rt_add(i64 %t2867, i64 256)
  br label %fixmerge1015
fixmerge1015:
  %t2892 = phi i64 [ %t2889, %fixfast1013 ], [ %t2891, %fixslow1014 ]
  %t2893 = call i64 @rt_integer_to_char(i64 %t2892)
  ret i64 %t2893
else1012:
  ret i64 %a0
}

define fastcc i64 @"emit.internal:code_991"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2898 = icmp eq i64 %argc, 2
  br i1 %t2898, label %argok1017, label %arityerr1016
arityerr1016:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.168)
  unreachable
argok1017:
  %t2899 = and i64 %self, -8
  %t2900 = inttoptr i64 %t2899 to ptr
  %t2901 = getelementptr i64, ptr %t2900, i64 1
  %t2902 = load i64, ptr %t2901
  %t2903 = or i64 %a0, %t2902
  %t2904 = and i64 %t2903, 7
  %t2905 = icmp eq i64 %t2904, 0
  br i1 %t2905, label %fixfast1018, label %fixslow1019
fixfast1018:
  %t2906 = icmp eq i64 %a0, %t2902
  %t2907 = select i1 %t2906, i64 257, i64 1
  br label %fixmerge1020
fixslow1019:
  %t2908 = call i64 @rt_num_eq(i64 %a0, i64 %t2902)
  br label %fixmerge1020
fixmerge1020:
  %t2909 = phi i64 [ %t2907, %fixfast1018 ], [ %t2908, %fixslow1019 ]
  %t2910 = icmp ne i64 %t2909, 1
  br i1 %t2910, label %then1021, label %else1022
then1021:
  %t2911 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t2911)
  %t2912 = and i64 %t2911, -8
  %t2913 = inttoptr i64 %t2912 to ptr
  %t2914 = load i64, ptr %t2913
  %t2915 = inttoptr i64 %t2914 to ptr
  %t2916 = call fastcc i64%t2915(i64 %t2911, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2917 = call i64 @rt_list_to_string(i64 %t2916)
  ret i64 %t2917
else1022:
  %t2918 = or i64 %a0, 8
  %t2919 = and i64 %t2918, 7
  %t2920 = icmp eq i64 %t2919, 0
  br i1 %t2920, label %fixfast1023, label %fixslow1024
fixfast1023:
  %t2921 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t2922 = extractvalue {i64, i1} %t2921, 0
  %t2923 = extractvalue {i64, i1} %t2921, 1
  br i1 %t2923, label %fixslow1024, label %fixmerge1025
fixslow1024:
  %t2924 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1025
fixmerge1025:
  %t2925 = phi i64 [ %t2922, %fixfast1023 ], [ %t2924, %fixslow1024 ]
  %t2926 = and i64 %self, -8
  %t2927 = inttoptr i64 %t2926 to ptr
  %t2928 = getelementptr i64, ptr %t2927, i64 3
  %t2929 = load i64, ptr %t2928
  %t2930 = call i64 @rt_string_ref(i64 %t2929, i64 %a0)
  %t2931 = load i64, ptr @"emit.internal:rd-fold-char"
  call void @rt_check_callable(i64 %t2931)
  %t2932 = and i64 %t2931, -8
  %t2933 = inttoptr i64 %t2932 to ptr
  %t2934 = load i64, ptr %t2933
  %t2935 = inttoptr i64 %t2934 to ptr
  %t2936 = call fastcc i64%t2935(i64 %t2931, i64 1, i64 %t2930, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2937 = call i64 @rt_cons(i64 %t2936, i64 %a1)
  %t2938 = musttail call fastcc i64 @"emit.internal:code_991"(i64 %self, i64 2, i64 %t2925, i64 %t2937, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2938
}

define fastcc i64 @"emit.internal:code:rd-fold-token"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2939 = icmp eq i64 %argc, 1
  br i1 %t2939, label %argok1027, label %arityerr1026
arityerr1026:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.170)
  unreachable
argok1027:
  %t2940 = call i64 @rt_string_length(i64 %a0)
  %t2941 = call ptr @rt_alloc_words(i64 4)
  %t2942 = ptrtoint ptr %t2941 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_991" to i64), ptr %t2941
  %t2943 = or i64 %t2942, 4
  %t2944 = getelementptr i64, ptr %t2941, i64 1
  store i64 %t2940, ptr %t2944
  %t2945 = getelementptr i64, ptr %t2941, i64 2
  store i64 %t2943, ptr %t2945
  %t2946 = getelementptr i64, ptr %t2941, i64 3
  store i64 %a0, ptr %t2946
  %t2947 = musttail call fastcc i64 @"emit.internal:code_991"(i64 %t2943, i64 2, i64 0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2947
}

define fastcc i64 @"emit.internal:code:rd-atom"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2952 = icmp eq i64 %argc, 4
  br i1 %t2952, label %argok1029, label %arityerr1028
arityerr1028:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.172)
  unreachable
argok1029:
  %t2953 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t2953)
  %t2954 = and i64 %t2953, -8
  %t2955 = inttoptr i64 %t2954 to ptr
  %t2956 = load i64, ptr %t2955
  %t2957 = inttoptr i64 %t2956 to ptr
  %t2958 = call fastcc i64%t2957(i64 %t2953, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2959 = or i64 %a2, %t2958
  %t2960 = and i64 %t2959, 7
  %t2961 = icmp eq i64 %t2960, 0
  br i1 %t2961, label %fixfast1030, label %fixslow1031
fixfast1030:
  %t2962 = icmp eq i64 %a2, %t2958
  %t2963 = select i1 %t2962, i64 257, i64 1
  br label %fixmerge1032
fixslow1031:
  %t2964 = call i64 @rt_num_eq(i64 %a2, i64 %t2958)
  br label %fixmerge1032
fixmerge1032:
  %t2965 = phi i64 [ %t2963, %fixfast1030 ], [ %t2964, %fixslow1031 ]
  %t2966 = icmp ne i64 %t2965, 1
  br i1 %t2966, label %then1033, label %else1034
then1033:
  %t2967 = call i64 @rt_intern(ptr @.str.sym.173)
  %t2968 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t2968)
  %t2969 = and i64 %t2968, -8
  %t2970 = inttoptr i64 %t2969 to ptr
  %t2971 = load i64, ptr %t2970
  %t2972 = inttoptr i64 %t2971 to ptr
  %t2973 = musttail call fastcc i64 %t2972(i64 %t2968, i64 2, i64 %t2967, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2973
else1034:
  %t2974 = call i64 @rt_substring(i64 %a0, i64 %a2, i64 %t2958)
  %t2975 = load i64, ptr @"emit.internal:rd-number"
  call void @rt_check_callable(i64 %t2975)
  %t2976 = and i64 %t2975, -8
  %t2977 = inttoptr i64 %t2976 to ptr
  %t2978 = load i64, ptr %t2977
  %t2979 = inttoptr i64 %t2978 to ptr
  %t2980 = call fastcc i64%t2979(i64 %t2975, i64 2, i64 %t2974, i64 80, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2981 = call i64 @rt_intern(ptr @.str.sym.159)
  %t2982 = call i64 @rt_eq_p(i64 %t2980, i64 %t2981)
  %t2983 = icmp ne i64 %t2982, 1
  br i1 %t2983, label %then1035, label %else1036
then1035:
  %t2984 = load i64, ptr @"emit.internal:rd-fold?"
  call void @rt_check_callable(i64 %t2984)
  %t2985 = and i64 %t2984, -8
  %t2986 = inttoptr i64 %t2985 to ptr
  %t2987 = load i64, ptr %t2986
  %t2988 = inttoptr i64 %t2987 to ptr
  %t2989 = call fastcc i64%t2988(i64 %t2984, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2990 = icmp ne i64 %t2989, 1
  br i1 %t2990, label %then1037, label %else1038
then1037:
  %t2991 = load i64, ptr @"emit.internal:rd-fold-token"
  call void @rt_check_callable(i64 %t2991)
  %t2992 = and i64 %t2991, -8
  %t2993 = inttoptr i64 %t2992 to ptr
  %t2994 = load i64, ptr %t2993
  %t2995 = inttoptr i64 %t2994 to ptr
  %t2996 = call fastcc i64%t2995(i64 %t2991, i64 1, i64 %t2974, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1039
else1038:
  br label %merge1039
merge1039:
  %t2997 = phi i64 [ %t2996, %then1037 ], [ %t2974, %else1038 ]
  %t2998 = call i64 @rt_string_to_symbol(i64 %t2997)
  %t2999 = call i64 @rt_cons(i64 %t2998, i64 %t2958)
  ret i64 %t2999
else1036:
  %t3000 = load i64, ptr @"emit.internal:rd-number-reason?"
  call void @rt_check_callable(i64 %t3000)
  %t3001 = and i64 %t3000, -8
  %t3002 = inttoptr i64 %t3001 to ptr
  %t3003 = load i64, ptr %t3002
  %t3004 = inttoptr i64 %t3003 to ptr
  %t3005 = call fastcc i64%t3004(i64 %t3000, i64 1, i64 %t2980, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3006 = icmp ne i64 %t3005, 1
  br i1 %t3006, label %then1040, label %else1041
then1040:
  %t3007 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3007)
  %t3008 = and i64 %t3007, -8
  %t3009 = inttoptr i64 %t3008 to ptr
  %t3010 = load i64, ptr %t3009
  %t3011 = inttoptr i64 %t3010 to ptr
  %t3012 = musttail call fastcc i64 %t3011(i64 %t3007, i64 2, i64 %t2980, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3012
else1041:
  %t3013 = call i64 @rt_cons(i64 %t2980, i64 %t2958)
  ret i64 %t3013
}

define fastcc i64 @"emit.internal:code:rd-token-at"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3018 = icmp eq i64 %argc, 3
  br i1 %t3018, label %argok1043, label %arityerr1042
arityerr1042:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.175)
  unreachable
argok1043:
  %t3019 = or i64 0, %a2
  %t3020 = and i64 %t3019, 7
  %t3021 = icmp eq i64 %t3020, 0
  br i1 %t3021, label %fixfast1044, label %fixslow1045
fixfast1044:
  %t3022 = icmp slt i64 0, %a2
  %t3023 = select i1 %t3022, i64 257, i64 1
  br label %fixmerge1046
fixslow1045:
  %t3024 = call i64 @rt_lt(i64 0, i64 %a2)
  br label %fixmerge1046
fixmerge1046:
  %t3025 = phi i64 [ %t3023, %fixfast1044 ], [ %t3024, %fixslow1045 ]
  %t3026 = icmp ne i64 %t3025, 1
  br i1 %t3026, label %then1047, label %else1048
then1047:
  br label %merge1049
else1048:
  %t3027 = or i64 0, %a2
  %t3028 = and i64 %t3027, 7
  %t3029 = icmp eq i64 %t3028, 0
  br i1 %t3029, label %fixfast1050, label %fixslow1051
fixfast1050:
  %t3030 = icmp eq i64 0, %a2
  %t3031 = select i1 %t3030, i64 257, i64 1
  br label %fixmerge1052
fixslow1051:
  %t3032 = call i64 @rt_num_eq(i64 0, i64 %a2)
  br label %fixmerge1052
fixmerge1052:
  %t3033 = phi i64 [ %t3031, %fixfast1050 ], [ %t3032, %fixslow1051 ]
  br label %merge1049
merge1049:
  %t3034 = phi i64 [ 257, %then1047 ], [ %t3033, %fixmerge1052 ]
  %t3035 = icmp ne i64 %t3034, 1
  br i1 %t3035, label %then1053, label %else1054
then1053:
  %t3036 = or i64 %a2, %a1
  %t3037 = and i64 %t3036, 7
  %t3038 = icmp eq i64 %t3037, 0
  br i1 %t3038, label %fixfast1056, label %fixslow1057
fixfast1056:
  %t3039 = icmp slt i64 %a2, %a1
  %t3040 = select i1 %t3039, i64 257, i64 1
  br label %fixmerge1058
fixslow1057:
  %t3041 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1058
fixmerge1058:
  %t3042 = phi i64 [ %t3040, %fixfast1056 ], [ %t3041, %fixslow1057 ]
  br label %merge1055
else1054:
  br label %merge1055
merge1055:
  %t3043 = phi i64 [ %t3042, %fixmerge1058 ], [ 1, %else1054 ]
  %t3044 = icmp ne i64 %t3043, 1
  br i1 %t3044, label %then1059, label %else1060
then1059:
  %t3045 = or i64 %a2, 8
  %t3046 = and i64 %t3045, 7
  %t3047 = icmp eq i64 %t3046, 0
  br i1 %t3047, label %fixfast1061, label %fixslow1062
fixfast1061:
  %t3048 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3049 = extractvalue {i64, i1} %t3048, 0
  %t3050 = extractvalue {i64, i1} %t3048, 1
  br i1 %t3050, label %fixslow1062, label %fixmerge1063
fixslow1062:
  %t3051 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1063
fixmerge1063:
  %t3052 = phi i64 [ %t3049, %fixfast1061 ], [ %t3051, %fixslow1062 ]
  %t3053 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t3053)
  %t3054 = and i64 %t3053, -8
  %t3055 = inttoptr i64 %t3054 to ptr
  %t3056 = load i64, ptr %t3055
  %t3057 = inttoptr i64 %t3056 to ptr
  %t3058 = call fastcc i64%t3057(i64 %t3053, i64 3, i64 %a0, i64 %a1, i64 %t3052, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3059 = call i64 @rt_substring(i64 %a0, i64 %a2, i64 %t3058)
  ret i64 %t3059
else1060:
  %t3060 = call i64 @rt_make_string(ptr @.str.lit.176, i64 0)
  ret i64 %t3060
}

define fastcc i64 @"emit.internal:code:rd-hex-digit"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3065 = icmp eq i64 %argc, 1
  br i1 %t3065, label %argok1065, label %arityerr1064
arityerr1064:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.178)
  unreachable
argok1065:
  %t3066 = call i64 @rt_char_to_integer(i64 %a0)
  %t3067 = or i64 376, %t3066
  %t3068 = and i64 %t3067, 7
  %t3069 = icmp eq i64 %t3068, 0
  br i1 %t3069, label %fixfast1066, label %fixslow1067
fixfast1066:
  %t3070 = icmp slt i64 376, %t3066
  %t3071 = select i1 %t3070, i64 257, i64 1
  br label %fixmerge1068
fixslow1067:
  %t3072 = call i64 @rt_lt(i64 376, i64 %t3066)
  br label %fixmerge1068
fixmerge1068:
  %t3073 = phi i64 [ %t3071, %fixfast1066 ], [ %t3072, %fixslow1067 ]
  %t3074 = icmp ne i64 %t3073, 1
  br i1 %t3074, label %then1069, label %else1070
then1069:
  %t3075 = or i64 %t3066, 464
  %t3076 = and i64 %t3075, 7
  %t3077 = icmp eq i64 %t3076, 0
  br i1 %t3077, label %fixfast1072, label %fixslow1073
fixfast1072:
  %t3078 = icmp slt i64 %t3066, 464
  %t3079 = select i1 %t3078, i64 257, i64 1
  br label %fixmerge1074
fixslow1073:
  %t3080 = call i64 @rt_lt(i64 %t3066, i64 464)
  br label %fixmerge1074
fixmerge1074:
  %t3081 = phi i64 [ %t3079, %fixfast1072 ], [ %t3080, %fixslow1073 ]
  br label %merge1071
else1070:
  br label %merge1071
merge1071:
  %t3082 = phi i64 [ %t3081, %fixmerge1074 ], [ 1, %else1070 ]
  %t3083 = icmp ne i64 %t3082, 1
  br i1 %t3083, label %then1075, label %else1076
then1075:
  %t3084 = or i64 %t3066, 384
  %t3085 = and i64 %t3084, 7
  %t3086 = icmp eq i64 %t3085, 0
  br i1 %t3086, label %fixfast1077, label %fixslow1078
fixfast1077:
  %t3087 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3066, i64 384)
  %t3088 = extractvalue {i64, i1} %t3087, 0
  %t3089 = extractvalue {i64, i1} %t3087, 1
  br i1 %t3089, label %fixslow1078, label %fixmerge1079
fixslow1078:
  %t3090 = call i64 @rt_sub(i64 %t3066, i64 384)
  br label %fixmerge1079
fixmerge1079:
  %t3091 = phi i64 [ %t3088, %fixfast1077 ], [ %t3090, %fixslow1078 ]
  ret i64 %t3091
else1076:
  %t3092 = or i64 768, %t3066
  %t3093 = and i64 %t3092, 7
  %t3094 = icmp eq i64 %t3093, 0
  br i1 %t3094, label %fixfast1080, label %fixslow1081
fixfast1080:
  %t3095 = icmp slt i64 768, %t3066
  %t3096 = select i1 %t3095, i64 257, i64 1
  br label %fixmerge1082
fixslow1081:
  %t3097 = call i64 @rt_lt(i64 768, i64 %t3066)
  br label %fixmerge1082
fixmerge1082:
  %t3098 = phi i64 [ %t3096, %fixfast1080 ], [ %t3097, %fixslow1081 ]
  %t3099 = icmp ne i64 %t3098, 1
  br i1 %t3099, label %then1083, label %else1084
then1083:
  %t3100 = or i64 %t3066, 824
  %t3101 = and i64 %t3100, 7
  %t3102 = icmp eq i64 %t3101, 0
  br i1 %t3102, label %fixfast1086, label %fixslow1087
fixfast1086:
  %t3103 = icmp slt i64 %t3066, 824
  %t3104 = select i1 %t3103, i64 257, i64 1
  br label %fixmerge1088
fixslow1087:
  %t3105 = call i64 @rt_lt(i64 %t3066, i64 824)
  br label %fixmerge1088
fixmerge1088:
  %t3106 = phi i64 [ %t3104, %fixfast1086 ], [ %t3105, %fixslow1087 ]
  br label %merge1085
else1084:
  br label %merge1085
merge1085:
  %t3107 = phi i64 [ %t3106, %fixmerge1088 ], [ 1, %else1084 ]
  %t3108 = icmp ne i64 %t3107, 1
  br i1 %t3108, label %then1089, label %else1090
then1089:
  %t3109 = or i64 %t3066, 696
  %t3110 = and i64 %t3109, 7
  %t3111 = icmp eq i64 %t3110, 0
  br i1 %t3111, label %fixfast1091, label %fixslow1092
fixfast1091:
  %t3112 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3066, i64 696)
  %t3113 = extractvalue {i64, i1} %t3112, 0
  %t3114 = extractvalue {i64, i1} %t3112, 1
  br i1 %t3114, label %fixslow1092, label %fixmerge1093
fixslow1092:
  %t3115 = call i64 @rt_sub(i64 %t3066, i64 696)
  br label %fixmerge1093
fixmerge1093:
  %t3116 = phi i64 [ %t3113, %fixfast1091 ], [ %t3115, %fixslow1092 ]
  ret i64 %t3116
else1090:
  %t3117 = or i64 512, %t3066
  %t3118 = and i64 %t3117, 7
  %t3119 = icmp eq i64 %t3118, 0
  br i1 %t3119, label %fixfast1094, label %fixslow1095
fixfast1094:
  %t3120 = icmp slt i64 512, %t3066
  %t3121 = select i1 %t3120, i64 257, i64 1
  br label %fixmerge1096
fixslow1095:
  %t3122 = call i64 @rt_lt(i64 512, i64 %t3066)
  br label %fixmerge1096
fixmerge1096:
  %t3123 = phi i64 [ %t3121, %fixfast1094 ], [ %t3122, %fixslow1095 ]
  %t3124 = icmp ne i64 %t3123, 1
  br i1 %t3124, label %then1097, label %else1098
then1097:
  %t3125 = or i64 %t3066, 568
  %t3126 = and i64 %t3125, 7
  %t3127 = icmp eq i64 %t3126, 0
  br i1 %t3127, label %fixfast1100, label %fixslow1101
fixfast1100:
  %t3128 = icmp slt i64 %t3066, 568
  %t3129 = select i1 %t3128, i64 257, i64 1
  br label %fixmerge1102
fixslow1101:
  %t3130 = call i64 @rt_lt(i64 %t3066, i64 568)
  br label %fixmerge1102
fixmerge1102:
  %t3131 = phi i64 [ %t3129, %fixfast1100 ], [ %t3130, %fixslow1101 ]
  br label %merge1099
else1098:
  br label %merge1099
merge1099:
  %t3132 = phi i64 [ %t3131, %fixmerge1102 ], [ 1, %else1098 ]
  %t3133 = icmp ne i64 %t3132, 1
  br i1 %t3133, label %then1103, label %else1104
then1103:
  %t3134 = or i64 %t3066, 440
  %t3135 = and i64 %t3134, 7
  %t3136 = icmp eq i64 %t3135, 0
  br i1 %t3136, label %fixfast1105, label %fixslow1106
fixfast1105:
  %t3137 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3066, i64 440)
  %t3138 = extractvalue {i64, i1} %t3137, 0
  %t3139 = extractvalue {i64, i1} %t3137, 1
  br i1 %t3139, label %fixslow1106, label %fixmerge1107
fixslow1106:
  %t3140 = call i64 @rt_sub(i64 %t3066, i64 440)
  br label %fixmerge1107
fixmerge1107:
  %t3141 = phi i64 [ %t3138, %fixfast1105 ], [ %t3140, %fixslow1106 ]
  ret i64 %t3141
else1104:
  ret i64 0
}

define fastcc i64 @"emit.internal:code:rd-hex-digit?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3146 = icmp eq i64 %argc, 1
  br i1 %t3146, label %argok1109, label %arityerr1108
arityerr1108:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.180)
  unreachable
argok1109:
  %t3147 = call i64 @rt_char_to_integer(i64 %a0)
  %t3148 = or i64 376, %t3147
  %t3149 = and i64 %t3148, 7
  %t3150 = icmp eq i64 %t3149, 0
  br i1 %t3150, label %fixfast1110, label %fixslow1111
fixfast1110:
  %t3151 = icmp slt i64 376, %t3147
  %t3152 = select i1 %t3151, i64 257, i64 1
  br label %fixmerge1112
fixslow1111:
  %t3153 = call i64 @rt_lt(i64 376, i64 %t3147)
  br label %fixmerge1112
fixmerge1112:
  %t3154 = phi i64 [ %t3152, %fixfast1110 ], [ %t3153, %fixslow1111 ]
  %t3155 = icmp ne i64 %t3154, 1
  br i1 %t3155, label %then1113, label %else1114
then1113:
  %t3156 = or i64 %t3147, 464
  %t3157 = and i64 %t3156, 7
  %t3158 = icmp eq i64 %t3157, 0
  br i1 %t3158, label %fixfast1116, label %fixslow1117
fixfast1116:
  %t3159 = icmp slt i64 %t3147, 464
  %t3160 = select i1 %t3159, i64 257, i64 1
  br label %fixmerge1118
fixslow1117:
  %t3161 = call i64 @rt_lt(i64 %t3147, i64 464)
  br label %fixmerge1118
fixmerge1118:
  %t3162 = phi i64 [ %t3160, %fixfast1116 ], [ %t3161, %fixslow1117 ]
  br label %merge1115
else1114:
  br label %merge1115
merge1115:
  %t3163 = phi i64 [ %t3162, %fixmerge1118 ], [ 1, %else1114 ]
  %t3164 = icmp ne i64 %t3163, 1
  br i1 %t3164, label %then1119, label %else1120
then1119:
  ret i64 257
else1120:
  %t3165 = or i64 768, %t3147
  %t3166 = and i64 %t3165, 7
  %t3167 = icmp eq i64 %t3166, 0
  br i1 %t3167, label %fixfast1121, label %fixslow1122
fixfast1121:
  %t3168 = icmp slt i64 768, %t3147
  %t3169 = select i1 %t3168, i64 257, i64 1
  br label %fixmerge1123
fixslow1122:
  %t3170 = call i64 @rt_lt(i64 768, i64 %t3147)
  br label %fixmerge1123
fixmerge1123:
  %t3171 = phi i64 [ %t3169, %fixfast1121 ], [ %t3170, %fixslow1122 ]
  %t3172 = icmp ne i64 %t3171, 1
  br i1 %t3172, label %then1124, label %else1125
then1124:
  %t3173 = or i64 %t3147, 824
  %t3174 = and i64 %t3173, 7
  %t3175 = icmp eq i64 %t3174, 0
  br i1 %t3175, label %fixfast1127, label %fixslow1128
fixfast1127:
  %t3176 = icmp slt i64 %t3147, 824
  %t3177 = select i1 %t3176, i64 257, i64 1
  br label %fixmerge1129
fixslow1128:
  %t3178 = call i64 @rt_lt(i64 %t3147, i64 824)
  br label %fixmerge1129
fixmerge1129:
  %t3179 = phi i64 [ %t3177, %fixfast1127 ], [ %t3178, %fixslow1128 ]
  br label %merge1126
else1125:
  br label %merge1126
merge1126:
  %t3180 = phi i64 [ %t3179, %fixmerge1129 ], [ 1, %else1125 ]
  %t3181 = icmp ne i64 %t3180, 1
  br i1 %t3181, label %then1130, label %else1131
then1130:
  ret i64 257
else1131:
  %t3182 = or i64 512, %t3147
  %t3183 = and i64 %t3182, 7
  %t3184 = icmp eq i64 %t3183, 0
  br i1 %t3184, label %fixfast1132, label %fixslow1133
fixfast1132:
  %t3185 = icmp slt i64 512, %t3147
  %t3186 = select i1 %t3185, i64 257, i64 1
  br label %fixmerge1134
fixslow1133:
  %t3187 = call i64 @rt_lt(i64 512, i64 %t3147)
  br label %fixmerge1134
fixmerge1134:
  %t3188 = phi i64 [ %t3186, %fixfast1132 ], [ %t3187, %fixslow1133 ]
  %t3189 = icmp ne i64 %t3188, 1
  br i1 %t3189, label %then1135, label %else1136
then1135:
  %t3190 = or i64 %t3147, 568
  %t3191 = and i64 %t3190, 7
  %t3192 = icmp eq i64 %t3191, 0
  br i1 %t3192, label %fixfast1138, label %fixslow1139
fixfast1138:
  %t3193 = icmp slt i64 %t3147, 568
  %t3194 = select i1 %t3193, i64 257, i64 1
  br label %fixmerge1140
fixslow1139:
  %t3195 = call i64 @rt_lt(i64 %t3147, i64 568)
  br label %fixmerge1140
fixmerge1140:
  %t3196 = phi i64 [ %t3194, %fixfast1138 ], [ %t3195, %fixslow1139 ]
  br label %merge1137
else1136:
  br label %merge1137
merge1137:
  %t3197 = phi i64 [ %t3196, %fixmerge1140 ], [ 1, %else1136 ]
  %t3198 = icmp ne i64 %t3197, 1
  br i1 %t3198, label %then1141, label %else1142
then1141:
  ret i64 257
else1142:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-hex"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3203 = icmp eq i64 %argc, 4
  br i1 %t3203, label %argok1144, label %arityerr1143
arityerr1143:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.182)
  unreachable
argok1144:
  %t3204 = or i64 %a2, %a1
  %t3205 = and i64 %t3204, 7
  %t3206 = icmp eq i64 %t3205, 0
  br i1 %t3206, label %fixfast1145, label %fixslow1146
fixfast1145:
  %t3207 = icmp slt i64 %a2, %a1
  %t3208 = select i1 %t3207, i64 257, i64 1
  br label %fixmerge1147
fixslow1146:
  %t3209 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1147
fixmerge1147:
  %t3210 = phi i64 [ %t3208, %fixfast1145 ], [ %t3209, %fixslow1146 ]
  %t3211 = icmp ne i64 %t3210, 1
  br i1 %t3211, label %then1148, label %else1149
then1148:
  %t3212 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t3213 = call i64 @rt_char_to_integer(i64 %t3212)
  %t3214 = or i64 %t3213, 472
  %t3215 = and i64 %t3214, 7
  %t3216 = icmp eq i64 %t3215, 0
  br i1 %t3216, label %fixfast1150, label %fixslow1151
fixfast1150:
  %t3217 = icmp eq i64 %t3213, 472
  %t3218 = select i1 %t3217, i64 257, i64 1
  br label %fixmerge1152
fixslow1151:
  %t3219 = call i64 @rt_num_eq(i64 %t3213, i64 472)
  br label %fixmerge1152
fixmerge1152:
  %t3220 = phi i64 [ %t3218, %fixfast1150 ], [ %t3219, %fixslow1151 ]
  %t3221 = icmp ne i64 %t3220, 1
  br i1 %t3221, label %then1153, label %else1154
then1153:
  %t3222 = or i64 %a2, 8
  %t3223 = and i64 %t3222, 7
  %t3224 = icmp eq i64 %t3223, 0
  br i1 %t3224, label %fixfast1155, label %fixslow1156
fixfast1155:
  %t3225 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3226 = extractvalue {i64, i1} %t3225, 0
  %t3227 = extractvalue {i64, i1} %t3225, 1
  br i1 %t3227, label %fixslow1156, label %fixmerge1157
fixslow1156:
  %t3228 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1157
fixmerge1157:
  %t3229 = phi i64 [ %t3226, %fixfast1155 ], [ %t3228, %fixslow1156 ]
  %t3230 = call i64 @rt_cons(i64 %a3, i64 %t3229)
  ret i64 %t3230
else1154:
  %t3231 = or i64 %a2, 8
  %t3232 = and i64 %t3231, 7
  %t3233 = icmp eq i64 %t3232, 0
  br i1 %t3233, label %fixfast1158, label %fixslow1159
fixfast1158:
  %t3234 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3235 = extractvalue {i64, i1} %t3234, 0
  %t3236 = extractvalue {i64, i1} %t3234, 1
  br i1 %t3236, label %fixslow1159, label %fixmerge1160
fixslow1159:
  %t3237 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1160
fixmerge1160:
  %t3238 = phi i64 [ %t3235, %fixfast1158 ], [ %t3237, %fixslow1159 ]
  %t3239 = or i64 %a3, 128
  %t3240 = and i64 %t3239, 7
  %t3241 = icmp eq i64 %t3240, 0
  br i1 %t3241, label %fixfast1161, label %fixslow1162
fixfast1161:
  %t3242 = ashr i64 %a3, 3
  %t3243 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t3242, i64 128)
  %t3244 = extractvalue {i64, i1} %t3243, 0
  %t3245 = extractvalue {i64, i1} %t3243, 1
  br i1 %t3245, label %fixslow1162, label %fixmerge1163
fixslow1162:
  %t3246 = call i64 @rt_mul(i64 %a3, i64 128)
  br label %fixmerge1163
fixmerge1163:
  %t3247 = phi i64 [ %t3244, %fixfast1161 ], [ %t3246, %fixslow1162 ]
  %t3248 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t3249 = load i64, ptr @"emit.internal:rd-hex-digit"
  call void @rt_check_callable(i64 %t3249)
  %t3250 = and i64 %t3249, -8
  %t3251 = inttoptr i64 %t3250 to ptr
  %t3252 = load i64, ptr %t3251
  %t3253 = inttoptr i64 %t3252 to ptr
  %t3254 = call fastcc i64%t3253(i64 %t3249, i64 1, i64 %t3248, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3255 = or i64 %t3247, %t3254
  %t3256 = and i64 %t3255, 7
  %t3257 = icmp eq i64 %t3256, 0
  br i1 %t3257, label %fixfast1164, label %fixslow1165
fixfast1164:
  %t3258 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3247, i64 %t3254)
  %t3259 = extractvalue {i64, i1} %t3258, 0
  %t3260 = extractvalue {i64, i1} %t3258, 1
  br i1 %t3260, label %fixslow1165, label %fixmerge1166
fixslow1165:
  %t3261 = call i64 @rt_add(i64 %t3247, i64 %t3254)
  br label %fixmerge1166
fixmerge1166:
  %t3262 = phi i64 [ %t3259, %fixfast1164 ], [ %t3261, %fixslow1165 ]
  %t3263 = load i64, ptr @"emit.internal:rd-hex"
  call void @rt_check_callable(i64 %t3263)
  %t3264 = and i64 %t3263, -8
  %t3265 = inttoptr i64 %t3264 to ptr
  %t3266 = load i64, ptr %t3265
  %t3267 = inttoptr i64 %t3266 to ptr
  %t3268 = musttail call fastcc i64 %t3267(i64 %t3263, i64 4, i64 %a0, i64 %a1, i64 %t3238, i64 %t3262, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3268
else1149:
  %t3269 = call i64 @rt_cons(i64 %a3, i64 %a2)
  ret i64 %t3269
}

define fastcc i64 @"emit.internal:code:rd-str-esc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3274 = icmp eq i64 %argc, 1
  br i1 %t3274, label %argok1168, label %arityerr1167
arityerr1167:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.184)
  unreachable
argok1168:
  %t3275 = call i64 @rt_char_to_integer(i64 %a0)
  %t3276 = or i64 %t3275, 776
  %t3277 = and i64 %t3276, 7
  %t3278 = icmp eq i64 %t3277, 0
  br i1 %t3278, label %fixfast1169, label %fixslow1170
fixfast1169:
  %t3279 = icmp eq i64 %t3275, 776
  %t3280 = select i1 %t3279, i64 257, i64 1
  br label %fixmerge1171
fixslow1170:
  %t3281 = call i64 @rt_num_eq(i64 %t3275, i64 776)
  br label %fixmerge1171
fixmerge1171:
  %t3282 = phi i64 [ %t3280, %fixfast1169 ], [ %t3281, %fixslow1170 ]
  %t3283 = icmp ne i64 %t3282, 1
  br i1 %t3283, label %then1172, label %else1173
then1172:
  %t3284 = call i64 @rt_integer_to_char(i64 56)
  ret i64 %t3284
else1173:
  %t3285 = or i64 %t3275, 784
  %t3286 = and i64 %t3285, 7
  %t3287 = icmp eq i64 %t3286, 0
  br i1 %t3287, label %fixfast1174, label %fixslow1175
fixfast1174:
  %t3288 = icmp eq i64 %t3275, 784
  %t3289 = select i1 %t3288, i64 257, i64 1
  br label %fixmerge1176
fixslow1175:
  %t3290 = call i64 @rt_num_eq(i64 %t3275, i64 784)
  br label %fixmerge1176
fixmerge1176:
  %t3291 = phi i64 [ %t3289, %fixfast1174 ], [ %t3290, %fixslow1175 ]
  %t3292 = icmp ne i64 %t3291, 1
  br i1 %t3292, label %then1177, label %else1178
then1177:
  %t3293 = call i64 @rt_integer_to_char(i64 64)
  ret i64 %t3293
else1178:
  %t3294 = or i64 %t3275, 880
  %t3295 = and i64 %t3294, 7
  %t3296 = icmp eq i64 %t3295, 0
  br i1 %t3296, label %fixfast1179, label %fixslow1180
fixfast1179:
  %t3297 = icmp eq i64 %t3275, 880
  %t3298 = select i1 %t3297, i64 257, i64 1
  br label %fixmerge1181
fixslow1180:
  %t3299 = call i64 @rt_num_eq(i64 %t3275, i64 880)
  br label %fixmerge1181
fixmerge1181:
  %t3300 = phi i64 [ %t3298, %fixfast1179 ], [ %t3299, %fixslow1180 ]
  %t3301 = icmp ne i64 %t3300, 1
  br i1 %t3301, label %then1182, label %else1183
then1182:
  %t3302 = call i64 @rt_integer_to_char(i64 80)
  ret i64 %t3302
else1183:
  %t3303 = or i64 %t3275, 928
  %t3304 = and i64 %t3303, 7
  %t3305 = icmp eq i64 %t3304, 0
  br i1 %t3305, label %fixfast1184, label %fixslow1185
fixfast1184:
  %t3306 = icmp eq i64 %t3275, 928
  %t3307 = select i1 %t3306, i64 257, i64 1
  br label %fixmerge1186
fixslow1185:
  %t3308 = call i64 @rt_num_eq(i64 %t3275, i64 928)
  br label %fixmerge1186
fixmerge1186:
  %t3309 = phi i64 [ %t3307, %fixfast1184 ], [ %t3308, %fixslow1185 ]
  %t3310 = icmp ne i64 %t3309, 1
  br i1 %t3310, label %then1187, label %else1188
then1187:
  %t3311 = call i64 @rt_integer_to_char(i64 72)
  ret i64 %t3311
else1188:
  %t3312 = or i64 %t3275, 912
  %t3313 = and i64 %t3312, 7
  %t3314 = icmp eq i64 %t3313, 0
  br i1 %t3314, label %fixfast1189, label %fixslow1190
fixfast1189:
  %t3315 = icmp eq i64 %t3275, 912
  %t3316 = select i1 %t3315, i64 257, i64 1
  br label %fixmerge1191
fixslow1190:
  %t3317 = call i64 @rt_num_eq(i64 %t3275, i64 912)
  br label %fixmerge1191
fixmerge1191:
  %t3318 = phi i64 [ %t3316, %fixfast1189 ], [ %t3317, %fixslow1190 ]
  %t3319 = icmp ne i64 %t3318, 1
  br i1 %t3319, label %then1192, label %else1193
then1192:
  %t3320 = call i64 @rt_integer_to_char(i64 104)
  ret i64 %t3320
else1193:
  ret i64 %a0
}

define fastcc i64 @"emit.internal:code:rd-intraline"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3325 = icmp eq i64 %argc, 3
  br i1 %t3325, label %argok1195, label %arityerr1194
arityerr1194:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.186)
  unreachable
argok1195:
  %t3326 = or i64 %a2, %a1
  %t3327 = and i64 %t3326, 7
  %t3328 = icmp eq i64 %t3327, 0
  br i1 %t3328, label %fixfast1196, label %fixslow1197
fixfast1196:
  %t3329 = icmp slt i64 %a2, %a1
  %t3330 = select i1 %t3329, i64 257, i64 1
  br label %fixmerge1198
fixslow1197:
  %t3331 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1198
fixmerge1198:
  %t3332 = phi i64 [ %t3330, %fixfast1196 ], [ %t3331, %fixslow1197 ]
  %t3333 = icmp ne i64 %t3332, 1
  br i1 %t3333, label %then1199, label %else1200
then1199:
  %t3334 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t3335 = call i64 @rt_char_to_integer(i64 %t3334)
  %t3336 = or i64 %t3335, 256
  %t3337 = and i64 %t3336, 7
  %t3338 = icmp eq i64 %t3337, 0
  br i1 %t3338, label %fixfast1201, label %fixslow1202
fixfast1201:
  %t3339 = icmp eq i64 %t3335, 256
  %t3340 = select i1 %t3339, i64 257, i64 1
  br label %fixmerge1203
fixslow1202:
  %t3341 = call i64 @rt_num_eq(i64 %t3335, i64 256)
  br label %fixmerge1203
fixmerge1203:
  %t3342 = phi i64 [ %t3340, %fixfast1201 ], [ %t3341, %fixslow1202 ]
  %t3343 = icmp ne i64 %t3342, 1
  br i1 %t3343, label %then1204, label %else1205
then1204:
  br label %merge1206
else1205:
  %t3344 = or i64 %t3335, 72
  %t3345 = and i64 %t3344, 7
  %t3346 = icmp eq i64 %t3345, 0
  br i1 %t3346, label %fixfast1207, label %fixslow1208
fixfast1207:
  %t3347 = icmp eq i64 %t3335, 72
  %t3348 = select i1 %t3347, i64 257, i64 1
  br label %fixmerge1209
fixslow1208:
  %t3349 = call i64 @rt_num_eq(i64 %t3335, i64 72)
  br label %fixmerge1209
fixmerge1209:
  %t3350 = phi i64 [ %t3348, %fixfast1207 ], [ %t3349, %fixslow1208 ]
  br label %merge1206
merge1206:
  %t3351 = phi i64 [ 257, %then1204 ], [ %t3350, %fixmerge1209 ]
  %t3352 = icmp ne i64 %t3351, 1
  br i1 %t3352, label %then1210, label %else1211
then1210:
  %t3353 = or i64 %a2, 8
  %t3354 = and i64 %t3353, 7
  %t3355 = icmp eq i64 %t3354, 0
  br i1 %t3355, label %fixfast1212, label %fixslow1213
fixfast1212:
  %t3356 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3357 = extractvalue {i64, i1} %t3356, 0
  %t3358 = extractvalue {i64, i1} %t3356, 1
  br i1 %t3358, label %fixslow1213, label %fixmerge1214
fixslow1213:
  %t3359 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1214
fixmerge1214:
  %t3360 = phi i64 [ %t3357, %fixfast1212 ], [ %t3359, %fixslow1213 ]
  %t3361 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3361)
  %t3362 = and i64 %t3361, -8
  %t3363 = inttoptr i64 %t3362 to ptr
  %t3364 = load i64, ptr %t3363
  %t3365 = inttoptr i64 %t3364 to ptr
  %t3366 = musttail call fastcc i64 %t3365(i64 %t3361, i64 3, i64 %a0, i64 %a1, i64 %t3360, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3366
else1211:
  ret i64 %a2
else1200:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code:rd-line-continuation"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3371 = icmp eq i64 %argc, 3
  br i1 %t3371, label %argok1216, label %arityerr1215
arityerr1215:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.188)
  unreachable
argok1216:
  %t3372 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3372)
  %t3373 = and i64 %t3372, -8
  %t3374 = inttoptr i64 %t3373 to ptr
  %t3375 = load i64, ptr %t3374
  %t3376 = inttoptr i64 %t3375 to ptr
  %t3377 = call fastcc i64%t3376(i64 %t3372, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3378 = or i64 %t3377, %a1
  %t3379 = and i64 %t3378, 7
  %t3380 = icmp eq i64 %t3379, 0
  br i1 %t3380, label %fixfast1217, label %fixslow1218
fixfast1217:
  %t3381 = icmp slt i64 %t3377, %a1
  %t3382 = select i1 %t3381, i64 257, i64 1
  br label %fixmerge1219
fixslow1218:
  %t3383 = call i64 @rt_lt(i64 %t3377, i64 %a1)
  br label %fixmerge1219
fixmerge1219:
  %t3384 = phi i64 [ %t3382, %fixfast1217 ], [ %t3383, %fixslow1218 ]
  %t3385 = icmp ne i64 %t3384, 1
  br i1 %t3385, label %then1220, label %else1221
then1220:
  %t3386 = call i64 @rt_string_ref(i64 %a0, i64 %t3377)
  %t3387 = call i64 @rt_char_to_integer(i64 %t3386)
  %t3388 = or i64 %t3387, 80
  %t3389 = and i64 %t3388, 7
  %t3390 = icmp eq i64 %t3389, 0
  br i1 %t3390, label %fixfast1222, label %fixslow1223
fixfast1222:
  %t3391 = icmp eq i64 %t3387, 80
  %t3392 = select i1 %t3391, i64 257, i64 1
  br label %fixmerge1224
fixslow1223:
  %t3393 = call i64 @rt_num_eq(i64 %t3387, i64 80)
  br label %fixmerge1224
fixmerge1224:
  %t3394 = phi i64 [ %t3392, %fixfast1222 ], [ %t3393, %fixslow1223 ]
  %t3395 = icmp ne i64 %t3394, 1
  br i1 %t3395, label %then1225, label %else1226
then1225:
  %t3396 = or i64 %t3377, 8
  %t3397 = and i64 %t3396, 7
  %t3398 = icmp eq i64 %t3397, 0
  br i1 %t3398, label %fixfast1227, label %fixslow1228
fixfast1227:
  %t3399 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3377, i64 8)
  %t3400 = extractvalue {i64, i1} %t3399, 0
  %t3401 = extractvalue {i64, i1} %t3399, 1
  br i1 %t3401, label %fixslow1228, label %fixmerge1229
fixslow1228:
  %t3402 = call i64 @rt_add(i64 %t3377, i64 8)
  br label %fixmerge1229
fixmerge1229:
  %t3403 = phi i64 [ %t3400, %fixfast1227 ], [ %t3402, %fixslow1228 ]
  %t3404 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3404)
  %t3405 = and i64 %t3404, -8
  %t3406 = inttoptr i64 %t3405 to ptr
  %t3407 = load i64, ptr %t3406
  %t3408 = inttoptr i64 %t3407 to ptr
  %t3409 = musttail call fastcc i64 %t3408(i64 %t3404, i64 3, i64 %a0, i64 %a1, i64 %t3403, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3409
else1226:
  %t3410 = or i64 %t3387, 104
  %t3411 = and i64 %t3410, 7
  %t3412 = icmp eq i64 %t3411, 0
  br i1 %t3412, label %fixfast1230, label %fixslow1231
fixfast1230:
  %t3413 = icmp eq i64 %t3387, 104
  %t3414 = select i1 %t3413, i64 257, i64 1
  br label %fixmerge1232
fixslow1231:
  %t3415 = call i64 @rt_num_eq(i64 %t3387, i64 104)
  br label %fixmerge1232
fixmerge1232:
  %t3416 = phi i64 [ %t3414, %fixfast1230 ], [ %t3415, %fixslow1231 ]
  %t3417 = icmp ne i64 %t3416, 1
  br i1 %t3417, label %then1233, label %else1234
then1233:
  %t3418 = or i64 %t3377, 8
  %t3419 = and i64 %t3418, 7
  %t3420 = icmp eq i64 %t3419, 0
  br i1 %t3420, label %fixfast1235, label %fixslow1236
fixfast1235:
  %t3421 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3377, i64 8)
  %t3422 = extractvalue {i64, i1} %t3421, 0
  %t3423 = extractvalue {i64, i1} %t3421, 1
  br i1 %t3423, label %fixslow1236, label %fixmerge1237
fixslow1236:
  %t3424 = call i64 @rt_add(i64 %t3377, i64 8)
  br label %fixmerge1237
fixmerge1237:
  %t3425 = phi i64 [ %t3422, %fixfast1235 ], [ %t3424, %fixslow1236 ]
  %t3426 = or i64 %t3425, %a1
  %t3427 = and i64 %t3426, 7
  %t3428 = icmp eq i64 %t3427, 0
  br i1 %t3428, label %fixfast1238, label %fixslow1239
fixfast1238:
  %t3429 = icmp slt i64 %t3425, %a1
  %t3430 = select i1 %t3429, i64 257, i64 1
  br label %fixmerge1240
fixslow1239:
  %t3431 = call i64 @rt_lt(i64 %t3425, i64 %a1)
  br label %fixmerge1240
fixmerge1240:
  %t3432 = phi i64 [ %t3430, %fixfast1238 ], [ %t3431, %fixslow1239 ]
  %t3433 = icmp ne i64 %t3432, 1
  br i1 %t3433, label %then1241, label %else1242
then1241:
  %t3434 = or i64 %t3377, 8
  %t3435 = and i64 %t3434, 7
  %t3436 = icmp eq i64 %t3435, 0
  br i1 %t3436, label %fixfast1244, label %fixslow1245
fixfast1244:
  %t3437 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3377, i64 8)
  %t3438 = extractvalue {i64, i1} %t3437, 0
  %t3439 = extractvalue {i64, i1} %t3437, 1
  br i1 %t3439, label %fixslow1245, label %fixmerge1246
fixslow1245:
  %t3440 = call i64 @rt_add(i64 %t3377, i64 8)
  br label %fixmerge1246
fixmerge1246:
  %t3441 = phi i64 [ %t3438, %fixfast1244 ], [ %t3440, %fixslow1245 ]
  %t3442 = call i64 @rt_string_ref(i64 %a0, i64 %t3441)
  %t3443 = call i64 @rt_char_to_integer(i64 %t3442)
  %t3444 = or i64 %t3443, 80
  %t3445 = and i64 %t3444, 7
  %t3446 = icmp eq i64 %t3445, 0
  br i1 %t3446, label %fixfast1247, label %fixslow1248
fixfast1247:
  %t3447 = icmp eq i64 %t3443, 80
  %t3448 = select i1 %t3447, i64 257, i64 1
  br label %fixmerge1249
fixslow1248:
  %t3449 = call i64 @rt_num_eq(i64 %t3443, i64 80)
  br label %fixmerge1249
fixmerge1249:
  %t3450 = phi i64 [ %t3448, %fixfast1247 ], [ %t3449, %fixslow1248 ]
  %t3451 = icmp ne i64 %t3450, 1
  br i1 %t3451, label %then1250, label %else1251
then1250:
  %t3452 = or i64 %t3377, 16
  %t3453 = and i64 %t3452, 7
  %t3454 = icmp eq i64 %t3453, 0
  br i1 %t3454, label %fixfast1253, label %fixslow1254
fixfast1253:
  %t3455 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3377, i64 16)
  %t3456 = extractvalue {i64, i1} %t3455, 0
  %t3457 = extractvalue {i64, i1} %t3455, 1
  br i1 %t3457, label %fixslow1254, label %fixmerge1255
fixslow1254:
  %t3458 = call i64 @rt_add(i64 %t3377, i64 16)
  br label %fixmerge1255
fixmerge1255:
  %t3459 = phi i64 [ %t3456, %fixfast1253 ], [ %t3458, %fixslow1254 ]
  br label %merge1252
else1251:
  %t3460 = or i64 %t3377, 8
  %t3461 = and i64 %t3460, 7
  %t3462 = icmp eq i64 %t3461, 0
  br i1 %t3462, label %fixfast1256, label %fixslow1257
fixfast1256:
  %t3463 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3377, i64 8)
  %t3464 = extractvalue {i64, i1} %t3463, 0
  %t3465 = extractvalue {i64, i1} %t3463, 1
  br i1 %t3465, label %fixslow1257, label %fixmerge1258
fixslow1257:
  %t3466 = call i64 @rt_add(i64 %t3377, i64 8)
  br label %fixmerge1258
fixmerge1258:
  %t3467 = phi i64 [ %t3464, %fixfast1256 ], [ %t3466, %fixslow1257 ]
  br label %merge1252
merge1252:
  %t3468 = phi i64 [ %t3459, %fixmerge1255 ], [ %t3467, %fixmerge1258 ]
  br label %merge1243
else1242:
  %t3469 = or i64 %t3377, 8
  %t3470 = and i64 %t3469, 7
  %t3471 = icmp eq i64 %t3470, 0
  br i1 %t3471, label %fixfast1259, label %fixslow1260
fixfast1259:
  %t3472 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3377, i64 8)
  %t3473 = extractvalue {i64, i1} %t3472, 0
  %t3474 = extractvalue {i64, i1} %t3472, 1
  br i1 %t3474, label %fixslow1260, label %fixmerge1261
fixslow1260:
  %t3475 = call i64 @rt_add(i64 %t3377, i64 8)
  br label %fixmerge1261
fixmerge1261:
  %t3476 = phi i64 [ %t3473, %fixfast1259 ], [ %t3475, %fixslow1260 ]
  br label %merge1243
merge1243:
  %t3477 = phi i64 [ %t3468, %merge1252 ], [ %t3476, %fixmerge1261 ]
  %t3478 = load i64, ptr @"emit.internal:rd-intraline"
  call void @rt_check_callable(i64 %t3478)
  %t3479 = and i64 %t3478, -8
  %t3480 = inttoptr i64 %t3479 to ptr
  %t3481 = load i64, ptr %t3480
  %t3482 = inttoptr i64 %t3481 to ptr
  %t3483 = musttail call fastcc i64 %t3482(i64 %t3478, i64 3, i64 %a0, i64 %a1, i64 %t3477, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3483
else1234:
  ret i64 1
else1221:
  ret i64 1
}

define fastcc i64 @"emit.internal:code_1115"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3488 = icmp eq i64 %argc, 2
  br i1 %t3488, label %argok1263, label %arityerr1262
arityerr1262:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.190)
  unreachable
argok1263:
  %t3489 = and i64 %self, -8
  %t3490 = inttoptr i64 %t3489 to ptr
  %t3491 = getelementptr i64, ptr %t3490, i64 1
  %t3492 = load i64, ptr %t3491
  %t3493 = or i64 %a0, %t3492
  %t3494 = and i64 %t3493, 7
  %t3495 = icmp eq i64 %t3494, 0
  br i1 %t3495, label %fixfast1264, label %fixslow1265
fixfast1264:
  %t3496 = icmp slt i64 %a0, %t3492
  %t3497 = select i1 %t3496, i64 257, i64 1
  br label %fixmerge1266
fixslow1265:
  %t3498 = call i64 @rt_lt(i64 %a0, i64 %t3492)
  br label %fixmerge1266
fixmerge1266:
  %t3499 = phi i64 [ %t3497, %fixfast1264 ], [ %t3498, %fixslow1265 ]
  %t3500 = icmp ne i64 %t3499, 1
  br i1 %t3500, label %then1267, label %else1268
then1267:
  %t3501 = and i64 %self, -8
  %t3502 = inttoptr i64 %t3501 to ptr
  %t3503 = getelementptr i64, ptr %t3502, i64 2
  %t3504 = load i64, ptr %t3503
  %t3505 = call i64 @rt_string_ref(i64 %t3504, i64 %a0)
  %t3506 = call i64 @rt_char_to_integer(i64 %t3505)
  %t3507 = or i64 %t3506, 272
  %t3508 = and i64 %t3507, 7
  %t3509 = icmp eq i64 %t3508, 0
  br i1 %t3509, label %fixfast1269, label %fixslow1270
fixfast1269:
  %t3510 = icmp eq i64 %t3506, 272
  %t3511 = select i1 %t3510, i64 257, i64 1
  br label %fixmerge1271
fixslow1270:
  %t3512 = call i64 @rt_num_eq(i64 %t3506, i64 272)
  br label %fixmerge1271
fixmerge1271:
  %t3513 = phi i64 [ %t3511, %fixfast1269 ], [ %t3512, %fixslow1270 ]
  %t3514 = icmp ne i64 %t3513, 1
  br i1 %t3514, label %then1272, label %else1273
then1272:
  %t3515 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t3515)
  %t3516 = and i64 %t3515, -8
  %t3517 = inttoptr i64 %t3516 to ptr
  %t3518 = load i64, ptr %t3517
  %t3519 = inttoptr i64 %t3518 to ptr
  %t3520 = call fastcc i64%t3519(i64 %t3515, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3521 = call i64 @rt_list_to_string(i64 %t3520)
  %t3522 = or i64 %a0, 8
  %t3523 = and i64 %t3522, 7
  %t3524 = icmp eq i64 %t3523, 0
  br i1 %t3524, label %fixfast1274, label %fixslow1275
fixfast1274:
  %t3525 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3526 = extractvalue {i64, i1} %t3525, 0
  %t3527 = extractvalue {i64, i1} %t3525, 1
  br i1 %t3527, label %fixslow1275, label %fixmerge1276
fixslow1275:
  %t3528 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1276
fixmerge1276:
  %t3529 = phi i64 [ %t3526, %fixfast1274 ], [ %t3528, %fixslow1275 ]
  %t3530 = call i64 @rt_cons(i64 %t3521, i64 %t3529)
  ret i64 %t3530
else1273:
  %t3531 = or i64 %t3506, 736
  %t3532 = and i64 %t3531, 7
  %t3533 = icmp eq i64 %t3532, 0
  br i1 %t3533, label %fixfast1277, label %fixslow1278
fixfast1277:
  %t3534 = icmp eq i64 %t3506, 736
  %t3535 = select i1 %t3534, i64 257, i64 1
  br label %fixmerge1279
fixslow1278:
  %t3536 = call i64 @rt_num_eq(i64 %t3506, i64 736)
  br label %fixmerge1279
fixmerge1279:
  %t3537 = phi i64 [ %t3535, %fixfast1277 ], [ %t3536, %fixslow1278 ]
  %t3538 = icmp ne i64 %t3537, 1
  br i1 %t3538, label %then1280, label %else1281
then1280:
  %t3539 = and i64 %self, -8
  %t3540 = inttoptr i64 %t3539 to ptr
  %t3541 = getelementptr i64, ptr %t3540, i64 1
  %t3542 = load i64, ptr %t3541
  %t3543 = or i64 %a0, 8
  %t3544 = and i64 %t3543, 7
  %t3545 = icmp eq i64 %t3544, 0
  br i1 %t3545, label %fixfast1282, label %fixslow1283
fixfast1282:
  %t3546 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3547 = extractvalue {i64, i1} %t3546, 0
  %t3548 = extractvalue {i64, i1} %t3546, 1
  br i1 %t3548, label %fixslow1283, label %fixmerge1284
fixslow1283:
  %t3549 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1284
fixmerge1284:
  %t3550 = phi i64 [ %t3547, %fixfast1282 ], [ %t3549, %fixslow1283 ]
  %t3551 = or i64 %t3542, %t3550
  %t3552 = and i64 %t3551, 7
  %t3553 = icmp eq i64 %t3552, 0
  br i1 %t3553, label %fixfast1285, label %fixslow1286
fixfast1285:
  %t3554 = icmp slt i64 %t3542, %t3550
  %t3555 = select i1 %t3554, i64 257, i64 1
  br label %fixmerge1287
fixslow1286:
  %t3556 = call i64 @rt_lt(i64 %t3542, i64 %t3550)
  br label %fixmerge1287
fixmerge1287:
  %t3557 = phi i64 [ %t3555, %fixfast1285 ], [ %t3556, %fixslow1286 ]
  %t3558 = icmp ne i64 %t3557, 1
  br i1 %t3558, label %then1288, label %else1289
then1288:
  br label %merge1290
else1289:
  %t3559 = or i64 %t3542, %t3550
  %t3560 = and i64 %t3559, 7
  %t3561 = icmp eq i64 %t3560, 0
  br i1 %t3561, label %fixfast1291, label %fixslow1292
fixfast1291:
  %t3562 = icmp eq i64 %t3542, %t3550
  %t3563 = select i1 %t3562, i64 257, i64 1
  br label %fixmerge1293
fixslow1292:
  %t3564 = call i64 @rt_num_eq(i64 %t3542, i64 %t3550)
  br label %fixmerge1293
fixmerge1293:
  %t3565 = phi i64 [ %t3563, %fixfast1291 ], [ %t3564, %fixslow1292 ]
  br label %merge1290
merge1290:
  %t3566 = phi i64 [ 257, %then1288 ], [ %t3565, %fixmerge1293 ]
  %t3567 = icmp ne i64 %t3566, 1
  br i1 %t3567, label %then1294, label %else1295
then1294:
  %t3568 = call i64 @rt_intern(ptr @.str.sym.191)
  %t3569 = and i64 %self, -8
  %t3570 = inttoptr i64 %t3569 to ptr
  %t3571 = getelementptr i64, ptr %t3570, i64 3
  %t3572 = load i64, ptr %t3571
  %t3573 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3573)
  %t3574 = and i64 %t3573, -8
  %t3575 = inttoptr i64 %t3574 to ptr
  %t3576 = load i64, ptr %t3575
  %t3577 = inttoptr i64 %t3576 to ptr
  %t3578 = musttail call fastcc i64 %t3577(i64 %t3573, i64 2, i64 %t3568, i64 %t3572, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3578
else1295:
  %t3579 = and i64 %self, -8
  %t3580 = inttoptr i64 %t3579 to ptr
  %t3581 = getelementptr i64, ptr %t3580, i64 2
  %t3582 = load i64, ptr %t3581
  %t3583 = or i64 %a0, 8
  %t3584 = and i64 %t3583, 7
  %t3585 = icmp eq i64 %t3584, 0
  br i1 %t3585, label %fixfast1296, label %fixslow1297
fixfast1296:
  %t3586 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3587 = extractvalue {i64, i1} %t3586, 0
  %t3588 = extractvalue {i64, i1} %t3586, 1
  br i1 %t3588, label %fixslow1297, label %fixmerge1298
fixslow1297:
  %t3589 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1298
fixmerge1298:
  %t3590 = phi i64 [ %t3587, %fixfast1296 ], [ %t3589, %fixslow1297 ]
  %t3591 = call i64 @rt_string_ref(i64 %t3582, i64 %t3590)
  %t3592 = and i64 %self, -8
  %t3593 = inttoptr i64 %t3592 to ptr
  %t3594 = getelementptr i64, ptr %t3593, i64 2
  %t3595 = load i64, ptr %t3594
  %t3596 = and i64 %self, -8
  %t3597 = inttoptr i64 %t3596 to ptr
  %t3598 = getelementptr i64, ptr %t3597, i64 1
  %t3599 = load i64, ptr %t3598
  %t3600 = or i64 %a0, 8
  %t3601 = and i64 %t3600, 7
  %t3602 = icmp eq i64 %t3601, 0
  br i1 %t3602, label %fixfast1299, label %fixslow1300
fixfast1299:
  %t3603 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3604 = extractvalue {i64, i1} %t3603, 0
  %t3605 = extractvalue {i64, i1} %t3603, 1
  br i1 %t3605, label %fixslow1300, label %fixmerge1301
fixslow1300:
  %t3606 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1301
fixmerge1301:
  %t3607 = phi i64 [ %t3604, %fixfast1299 ], [ %t3606, %fixslow1300 ]
  %t3608 = load i64, ptr @"emit.internal:rd-line-continuation"
  call void @rt_check_callable(i64 %t3608)
  %t3609 = and i64 %t3608, -8
  %t3610 = inttoptr i64 %t3609 to ptr
  %t3611 = load i64, ptr %t3610
  %t3612 = inttoptr i64 %t3611 to ptr
  %t3613 = call fastcc i64%t3612(i64 %t3608, i64 3, i64 %t3595, i64 %t3599, i64 %t3607, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3614 = icmp ne i64 %t3613, 1
  br i1 %t3614, label %then1302, label %else1303
then1302:
  %t3615 = musttail call fastcc i64 @"emit.internal:code_1115"(i64 %self, i64 2, i64 %t3613, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3615
else1303:
  %t3616 = call i64 @rt_char_to_integer(i64 %t3591)
  %t3617 = or i64 %t3616, 960
  %t3618 = and i64 %t3617, 7
  %t3619 = icmp eq i64 %t3618, 0
  br i1 %t3619, label %fixfast1304, label %fixslow1305
fixfast1304:
  %t3620 = icmp eq i64 %t3616, 960
  %t3621 = select i1 %t3620, i64 257, i64 1
  br label %fixmerge1306
fixslow1305:
  %t3622 = call i64 @rt_num_eq(i64 %t3616, i64 960)
  br label %fixmerge1306
fixmerge1306:
  %t3623 = phi i64 [ %t3621, %fixfast1304 ], [ %t3622, %fixslow1305 ]
  %t3624 = icmp ne i64 %t3623, 1
  br i1 %t3624, label %then1307, label %else1308
then1307:
  %t3625 = and i64 %self, -8
  %t3626 = inttoptr i64 %t3625 to ptr
  %t3627 = getelementptr i64, ptr %t3626, i64 2
  %t3628 = load i64, ptr %t3627
  %t3629 = and i64 %self, -8
  %t3630 = inttoptr i64 %t3629 to ptr
  %t3631 = getelementptr i64, ptr %t3630, i64 1
  %t3632 = load i64, ptr %t3631
  %t3633 = or i64 %a0, 16
  %t3634 = and i64 %t3633, 7
  %t3635 = icmp eq i64 %t3634, 0
  br i1 %t3635, label %fixfast1309, label %fixslow1310
fixfast1309:
  %t3636 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 16)
  %t3637 = extractvalue {i64, i1} %t3636, 0
  %t3638 = extractvalue {i64, i1} %t3636, 1
  br i1 %t3638, label %fixslow1310, label %fixmerge1311
fixslow1310:
  %t3639 = call i64 @rt_add(i64 %a0, i64 16)
  br label %fixmerge1311
fixmerge1311:
  %t3640 = phi i64 [ %t3637, %fixfast1309 ], [ %t3639, %fixslow1310 ]
  %t3641 = load i64, ptr @"emit.internal:rd-hex"
  call void @rt_check_callable(i64 %t3641)
  %t3642 = and i64 %t3641, -8
  %t3643 = inttoptr i64 %t3642 to ptr
  %t3644 = load i64, ptr %t3643
  %t3645 = inttoptr i64 %t3644 to ptr
  %t3646 = call fastcc i64%t3645(i64 %t3641, i64 4, i64 %t3628, i64 %t3632, i64 %t3640, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3647 = call i64 @rt_cdr(i64 %t3646)
  %t3648 = call i64 @rt_car(i64 %t3646)
  %t3649 = call i64 @rt_integer_to_char(i64 %t3648)
  %t3650 = call i64 @rt_cons(i64 %t3649, i64 %a1)
  %t3651 = musttail call fastcc i64 @"emit.internal:code_1115"(i64 %self, i64 2, i64 %t3647, i64 %t3650, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3651
else1308:
  %t3652 = or i64 %a0, 16
  %t3653 = and i64 %t3652, 7
  %t3654 = icmp eq i64 %t3653, 0
  br i1 %t3654, label %fixfast1312, label %fixslow1313
fixfast1312:
  %t3655 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 16)
  %t3656 = extractvalue {i64, i1} %t3655, 0
  %t3657 = extractvalue {i64, i1} %t3655, 1
  br i1 %t3657, label %fixslow1313, label %fixmerge1314
fixslow1313:
  %t3658 = call i64 @rt_add(i64 %a0, i64 16)
  br label %fixmerge1314
fixmerge1314:
  %t3659 = phi i64 [ %t3656, %fixfast1312 ], [ %t3658, %fixslow1313 ]
  %t3660 = load i64, ptr @"emit.internal:rd-str-esc"
  call void @rt_check_callable(i64 %t3660)
  %t3661 = and i64 %t3660, -8
  %t3662 = inttoptr i64 %t3661 to ptr
  %t3663 = load i64, ptr %t3662
  %t3664 = inttoptr i64 %t3663 to ptr
  %t3665 = call fastcc i64%t3664(i64 %t3660, i64 1, i64 %t3591, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3666 = call i64 @rt_cons(i64 %t3665, i64 %a1)
  %t3667 = musttail call fastcc i64 @"emit.internal:code_1115"(i64 %self, i64 2, i64 %t3659, i64 %t3666, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3667
else1281:
  %t3668 = or i64 %a0, 8
  %t3669 = and i64 %t3668, 7
  %t3670 = icmp eq i64 %t3669, 0
  br i1 %t3670, label %fixfast1315, label %fixslow1316
fixfast1315:
  %t3671 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3672 = extractvalue {i64, i1} %t3671, 0
  %t3673 = extractvalue {i64, i1} %t3671, 1
  br i1 %t3673, label %fixslow1316, label %fixmerge1317
fixslow1316:
  %t3674 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1317
fixmerge1317:
  %t3675 = phi i64 [ %t3672, %fixfast1315 ], [ %t3674, %fixslow1316 ]
  %t3676 = call i64 @rt_cons(i64 %t3505, i64 %a1)
  %t3677 = musttail call fastcc i64 @"emit.internal:code_1115"(i64 %self, i64 2, i64 %t3675, i64 %t3676, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3677
else1268:
  %t3678 = call i64 @rt_intern(ptr @.str.sym.191)
  %t3679 = and i64 %self, -8
  %t3680 = inttoptr i64 %t3679 to ptr
  %t3681 = getelementptr i64, ptr %t3680, i64 3
  %t3682 = load i64, ptr %t3681
  %t3683 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t3683)
  %t3684 = and i64 %t3683, -8
  %t3685 = inttoptr i64 %t3684 to ptr
  %t3686 = load i64, ptr %t3685
  %t3687 = inttoptr i64 %t3686 to ptr
  %t3688 = musttail call fastcc i64 %t3687(i64 %t3683, i64 2, i64 %t3678, i64 %t3682, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3688
}

define fastcc i64 @"emit.internal:code:rd-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3689 = icmp eq i64 %argc, 4
  br i1 %t3689, label %argok1319, label %arityerr1318
arityerr1318:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.193)
  unreachable
argok1319:
  %t3690 = call ptr @rt_alloc_words(i64 5)
  %t3691 = ptrtoint ptr %t3690 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1115" to i64), ptr %t3690
  %t3692 = or i64 %t3691, 4
  %t3693 = getelementptr i64, ptr %t3690, i64 1
  store i64 %a1, ptr %t3693
  %t3694 = getelementptr i64, ptr %t3690, i64 2
  store i64 %a0, ptr %t3694
  %t3695 = getelementptr i64, ptr %t3690, i64 3
  store i64 %a3, ptr %t3695
  %t3696 = getelementptr i64, ptr %t3690, i64 4
  store i64 %t3692, ptr %t3696
  %t3697 = musttail call fastcc i64 @"emit.internal:code_1115"(i64 %t3692, i64 2, i64 %a2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3697
}

define fastcc i64 @"emit.internal:code_1124"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3702 = icmp eq i64 %argc, 1
  br i1 %t3702, label %argok1321, label %arityerr1320
arityerr1320:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.195)
  unreachable
argok1321:
  %t3703 = call i64 @rt_null_p(i64 %a0)
  %t3704 = icmp ne i64 %t3703, 1
  br i1 %t3704, label %then1322, label %else1323
then1322:
  ret i64 1
else1323:
  %t3705 = and i64 %self, -8
  %t3706 = inttoptr i64 %t3705 to ptr
  %t3707 = getelementptr i64, ptr %t3706, i64 1
  %t3708 = load i64, ptr %t3707
  %t3709 = call i64 @rt_car(i64 %a0)
  %t3710 = call i64 @rt_car(i64 %t3709)
  %t3711 = or i64 %t3708, %t3710
  %t3712 = and i64 %t3711, 7
  %t3713 = icmp eq i64 %t3712, 0
  br i1 %t3713, label %fixfast1324, label %fixslow1325
fixfast1324:
  %t3714 = icmp eq i64 %t3708, %t3710
  %t3715 = select i1 %t3714, i64 257, i64 1
  br label %fixmerge1326
fixslow1325:
  %t3716 = call i64 @rt_num_eq(i64 %t3708, i64 %t3710)
  br label %fixmerge1326
fixmerge1326:
  %t3717 = phi i64 [ %t3715, %fixfast1324 ], [ %t3716, %fixslow1325 ]
  %t3718 = icmp ne i64 %t3717, 1
  br i1 %t3718, label %then1327, label %else1328
then1327:
  %t3719 = call i64 @rt_car(i64 %a0)
  ret i64 %t3719
else1328:
  %t3720 = call i64 @rt_cdr(i64 %a0)
  %t3721 = musttail call fastcc i64 @"emit.internal:code_1124"(i64 %self, i64 1, i64 %t3720, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3721
}

define fastcc i64 @"emit.internal:code:rd-label-find"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3722 = icmp eq i64 %argc, 2
  br i1 %t3722, label %argok1330, label %arityerr1329
arityerr1329:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.197)
  unreachable
argok1330:
  %t3723 = call ptr @rt_alloc_words(i64 3)
  %t3724 = ptrtoint ptr %t3723 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1124" to i64), ptr %t3723
  %t3725 = or i64 %t3724, 4
  %t3726 = getelementptr i64, ptr %t3723, i64 1
  store i64 %a1, ptr %t3726
  %t3727 = getelementptr i64, ptr %t3723, i64 2
  store i64 %t3725, ptr %t3727
  %t3728 = call i64 @rt_vector_ref(i64 %a0, i64 8)
  %t3729 = musttail call fastcc i64 @"emit.internal:code_1124"(i64 %t3725, i64 1, i64 %t3728, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3729
}

define fastcc i64 @"emit.internal:code:rd-label-add!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3734 = icmp eq i64 %argc, 2
  br i1 %t3734, label %argok1332, label %arityerr1331
arityerr1331:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.199)
  unreachable
argok1332:
  %t3735 = call i64 @rt_intern(ptr @.str.sym.200)
  %t3736 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t3736)
  %t3737 = and i64 %t3736, -8
  %t3738 = inttoptr i64 %t3737 to ptr
  %t3739 = load i64, ptr %t3738
  %t3740 = inttoptr i64 %t3739 to ptr
  %t3741 = call fastcc i64%t3740(i64 %t3736, i64 2, i64 %t3735, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3742 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t3742)
  %t3743 = and i64 %t3742, -8
  %t3744 = inttoptr i64 %t3743 to ptr
  %t3745 = load i64, ptr %t3744
  %t3746 = inttoptr i64 %t3745 to ptr
  %t3747 = call fastcc i64%t3746(i64 %t3742, i64 1, i64 %t3741, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3748 = call i64 @rt_cons(i64 %a1, i64 %t3747)
  %t3749 = call i64 @rt_vector_ref(i64 %a0, i64 8)
  %t3750 = call i64 @rt_cons(i64 %t3748, i64 %t3749)
  %t3751 = call i64 @rt_vector_set(i64 %a0, i64 8, i64 %t3750)
  ret i64 %t3748
}

define fastcc i64 @"emit.internal:code:rd-placeholder"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3756 = icmp eq i64 %argc, 2
  br i1 %t3756, label %argok1334, label %arityerr1333
arityerr1333:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.202)
  unreachable
argok1334:
  %t3757 = call i64 @rt_vector_ref(i64 %a0, i64 16)
  %t3758 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t3758)
  %t3759 = and i64 %t3758, -8
  %t3760 = inttoptr i64 %t3759 to ptr
  %t3761 = load i64, ptr %t3760
  %t3762 = inttoptr i64 %t3761 to ptr
  %t3763 = call fastcc i64%t3762(i64 %t3758, i64 2, i64 %t3757, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3764 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t3764)
  %t3765 = and i64 %t3764, -8
  %t3766 = inttoptr i64 %t3765 to ptr
  %t3767 = load i64, ptr %t3766
  %t3768 = inttoptr i64 %t3767 to ptr
  %t3769 = musttail call fastcc i64 %t3768(i64 %t3764, i64 1, i64 %t3763, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3769
}

define fastcc i64 @"emit.internal:code:rd-placeholder?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3774 = icmp eq i64 %argc, 2
  br i1 %t3774, label %argok1336, label %arityerr1335
arityerr1335:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.204)
  unreachable
argok1336:
  %t3775 = call i64 @rt_vector_p(i64 %a1)
  %t3776 = icmp ne i64 %t3775, 1
  br i1 %t3776, label %then1337, label %else1338
then1337:
  %t3777 = call i64 @rt_vector_length(i64 %a1)
  %t3778 = or i64 %t3777, 16
  %t3779 = and i64 %t3778, 7
  %t3780 = icmp eq i64 %t3779, 0
  br i1 %t3780, label %fixfast1339, label %fixslow1340
fixfast1339:
  %t3781 = icmp eq i64 %t3777, 16
  %t3782 = select i1 %t3781, i64 257, i64 1
  br label %fixmerge1341
fixslow1340:
  %t3783 = call i64 @rt_num_eq(i64 %t3777, i64 16)
  br label %fixmerge1341
fixmerge1341:
  %t3784 = phi i64 [ %t3782, %fixfast1339 ], [ %t3783, %fixslow1340 ]
  %t3785 = icmp ne i64 %t3784, 1
  br i1 %t3785, label %then1342, label %else1343
then1342:
  %t3786 = call i64 @rt_vector_ref(i64 %a1, i64 0)
  %t3787 = call i64 @rt_vector_ref(i64 %a0, i64 16)
  %t3788 = call i64 @rt_eq_p(i64 %t3786, i64 %t3787)
  ret i64 %t3788
else1343:
  ret i64 1
else1338:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-placeholder-entry"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3793 = icmp eq i64 %argc, 1
  br i1 %t3793, label %argok1345, label %arityerr1344
arityerr1344:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.206)
  unreachable
argok1345:
  %t3794 = call i64 @rt_vector_ref(i64 %a0, i64 8)
  ret i64 %t3794
}

define fastcc i64 @"emit.internal:code:rd-seen?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3799 = icmp eq i64 %argc, 2
  br i1 %t3799, label %argok1347, label %arityerr1346
arityerr1346:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.208)
  unreachable
argok1347:
  %t3800 = call i64 @rt_null_p(i64 %a1)
  %t3801 = icmp ne i64 %t3800, 1
  br i1 %t3801, label %then1348, label %else1349
then1348:
  ret i64 1
else1349:
  %t3802 = call i64 @rt_car(i64 %a1)
  %t3803 = call i64 @rt_eq_p(i64 %a0, i64 %t3802)
  %t3804 = icmp ne i64 %t3803, 1
  br i1 %t3804, label %then1350, label %else1351
then1350:
  ret i64 257
else1351:
  %t3805 = call i64 @rt_cdr(i64 %a1)
  %t3806 = load i64, ptr @"emit.internal:rd-seen?"
  call void @rt_check_callable(i64 %t3806)
  %t3807 = and i64 %t3806, -8
  %t3808 = inttoptr i64 %t3807 to ptr
  %t3809 = load i64, ptr %t3808
  %t3810 = inttoptr i64 %t3809 to ptr
  %t3811 = musttail call fastcc i64 %t3810(i64 %t3806, i64 2, i64 %a0, i64 %t3805, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3811
}

define fastcc i64 @"emit.internal:code:rd-label-scan"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3816 = icmp eq i64 %argc, 3
  br i1 %t3816, label %argok1353, label %arityerr1352
arityerr1352:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.210)
  unreachable
argok1353:
  %t3817 = or i64 %a2, %a1
  %t3818 = and i64 %t3817, 7
  %t3819 = icmp eq i64 %t3818, 0
  br i1 %t3819, label %fixfast1354, label %fixslow1355
fixfast1354:
  %t3820 = icmp slt i64 %a2, %a1
  %t3821 = select i1 %t3820, i64 257, i64 1
  br label %fixmerge1356
fixslow1355:
  %t3822 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1356
fixmerge1356:
  %t3823 = phi i64 [ %t3821, %fixfast1354 ], [ %t3822, %fixslow1355 ]
  %t3824 = icmp ne i64 %t3823, 1
  br i1 %t3824, label %then1357, label %else1358
then1357:
  %t3825 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t3826 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t3826)
  %t3827 = and i64 %t3826, -8
  %t3828 = inttoptr i64 %t3827 to ptr
  %t3829 = load i64, ptr %t3828
  %t3830 = inttoptr i64 %t3829 to ptr
  %t3831 = call fastcc i64%t3830(i64 %t3826, i64 1, i64 %t3825, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1359
else1358:
  br label %merge1359
merge1359:
  %t3832 = phi i64 [ %t3831, %then1357 ], [ 1, %else1358 ]
  %t3833 = icmp ne i64 %t3832, 1
  br i1 %t3833, label %then1360, label %else1361
then1360:
  %t3834 = or i64 %a2, 8
  %t3835 = and i64 %t3834, 7
  %t3836 = icmp eq i64 %t3835, 0
  br i1 %t3836, label %fixfast1362, label %fixslow1363
fixfast1362:
  %t3837 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t3838 = extractvalue {i64, i1} %t3837, 0
  %t3839 = extractvalue {i64, i1} %t3837, 1
  br i1 %t3839, label %fixslow1363, label %fixmerge1364
fixslow1363:
  %t3840 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1364
fixmerge1364:
  %t3841 = phi i64 [ %t3838, %fixfast1362 ], [ %t3840, %fixslow1363 ]
  %t3842 = load i64, ptr @"emit.internal:rd-label-scan"
  call void @rt_check_callable(i64 %t3842)
  %t3843 = and i64 %t3842, -8
  %t3844 = inttoptr i64 %t3843 to ptr
  %t3845 = load i64, ptr %t3844
  %t3846 = inttoptr i64 %t3845 to ptr
  %t3847 = musttail call fastcc i64 %t3846(i64 %t3842, i64 3, i64 %a0, i64 %a1, i64 %t3841, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3847
else1361:
  ret i64 %a2
}

define fastcc i64 @"emit.internal:code_1165"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3852 = icmp eq i64 %argc, 1
  br i1 %t3852, label %argok1366, label %arityerr1365
arityerr1365:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.212)
  unreachable
argok1366:
  %t3853 = and i64 %self, -8
  %t3854 = inttoptr i64 %t3853 to ptr
  %t3855 = getelementptr i64, ptr %t3854, i64 1
  %t3856 = load i64, ptr %t3855
  %t3857 = or i64 %a0, %t3856
  %t3858 = and i64 %t3857, 7
  %t3859 = icmp eq i64 %t3858, 0
  br i1 %t3859, label %fixfast1367, label %fixslow1368
fixfast1367:
  %t3860 = icmp slt i64 %a0, %t3856
  %t3861 = select i1 %t3860, i64 257, i64 1
  br label %fixmerge1369
fixslow1368:
  %t3862 = call i64 @rt_lt(i64 %a0, i64 %t3856)
  br label %fixmerge1369
fixmerge1369:
  %t3863 = phi i64 [ %t3861, %fixfast1367 ], [ %t3862, %fixslow1368 ]
  %t3864 = icmp ne i64 %t3863, 1
  br i1 %t3864, label %then1370, label %else1371
then1370:
  %t3865 = and i64 %self, -8
  %t3866 = inttoptr i64 %t3865 to ptr
  %t3867 = getelementptr i64, ptr %t3866, i64 2
  %t3868 = load i64, ptr %t3867
  %t3869 = and i64 %self, -8
  %t3870 = inttoptr i64 %t3869 to ptr
  %t3871 = getelementptr i64, ptr %t3870, i64 3
  %t3872 = load i64, ptr %t3871
  %t3873 = and i64 %self, -8
  %t3874 = inttoptr i64 %t3873 to ptr
  %t3875 = getelementptr i64, ptr %t3874, i64 2
  %t3876 = load i64, ptr %t3875
  %t3877 = call i64 @rt_vector_ref(i64 %t3876, i64 %a0)
  %t3878 = and i64 %self, -8
  %t3879 = inttoptr i64 %t3878 to ptr
  %t3880 = getelementptr i64, ptr %t3879, i64 4
  %t3881 = load i64, ptr %t3880
  %t3882 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t3882)
  %t3883 = and i64 %t3882, -8
  %t3884 = inttoptr i64 %t3883 to ptr
  %t3885 = load i64, ptr %t3884
  %t3886 = inttoptr i64 %t3885 to ptr
  %t3887 = call fastcc i64%t3886(i64 %t3882, i64 3, i64 %t3872, i64 %t3877, i64 %t3881, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3888 = call i64 @rt_vector_set(i64 %t3868, i64 %a0, i64 %t3887)
  %t3889 = or i64 %a0, 8
  %t3890 = and i64 %t3889, 7
  %t3891 = icmp eq i64 %t3890, 0
  br i1 %t3891, label %fixfast1372, label %fixslow1373
fixfast1372:
  %t3892 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3893 = extractvalue {i64, i1} %t3892, 0
  %t3894 = extractvalue {i64, i1} %t3892, 1
  br i1 %t3894, label %fixslow1373, label %fixmerge1374
fixslow1373:
  %t3895 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1374
fixmerge1374:
  %t3896 = phi i64 [ %t3893, %fixfast1372 ], [ %t3895, %fixslow1373 ]
  %t3897 = musttail call fastcc i64 @"emit.internal:code_1165"(i64 %self, i64 1, i64 %t3896, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3897
else1371:
  %t3898 = and i64 %self, -8
  %t3899 = inttoptr i64 %t3898 to ptr
  %t3900 = getelementptr i64, ptr %t3899, i64 2
  %t3901 = load i64, ptr %t3900
  ret i64 %t3901
}

define fastcc i64 @"emit.internal:code:rd-resolve"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3902 = icmp eq i64 %argc, 3
  br i1 %t3902, label %argok1376, label %arityerr1375
arityerr1375:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.214)
  unreachable
argok1376:
  %t3903 = load i64, ptr @"emit.internal:rd-placeholder?"
  call void @rt_check_callable(i64 %t3903)
  %t3904 = and i64 %t3903, -8
  %t3905 = inttoptr i64 %t3904 to ptr
  %t3906 = load i64, ptr %t3905
  %t3907 = inttoptr i64 %t3906 to ptr
  %t3908 = call fastcc i64%t3907(i64 %t3903, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3909 = icmp ne i64 %t3908, 1
  br i1 %t3909, label %then1377, label %else1378
then1377:
  %t3910 = load i64, ptr @"emit.internal:rd-placeholder-entry"
  call void @rt_check_callable(i64 %t3910)
  %t3911 = and i64 %t3910, -8
  %t3912 = inttoptr i64 %t3911 to ptr
  %t3913 = load i64, ptr %t3912
  %t3914 = inttoptr i64 %t3913 to ptr
  %t3915 = call fastcc i64%t3914(i64 %t3910, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3916 = call i64 @rt_cdr(i64 %t3915)
  %t3917 = call i64 @rt_vector_ref(i64 %t3916, i64 8)
  %t3918 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t3918)
  %t3919 = and i64 %t3918, -8
  %t3920 = inttoptr i64 %t3919 to ptr
  %t3921 = load i64, ptr %t3920
  %t3922 = inttoptr i64 %t3921 to ptr
  %t3923 = musttail call fastcc i64 %t3922(i64 %t3918, i64 3, i64 %a0, i64 %t3917, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3923
else1378:
  %t3924 = call i64 @rt_pair_p(i64 %a1)
  %t3925 = icmp ne i64 %t3924, 1
  br i1 %t3925, label %then1379, label %else1380
then1379:
  %t3926 = load i64, ptr @"emit.internal:rd-seen?"
  call void @rt_check_callable(i64 %t3926)
  %t3927 = and i64 %t3926, -8
  %t3928 = inttoptr i64 %t3927 to ptr
  %t3929 = load i64, ptr %t3928
  %t3930 = inttoptr i64 %t3929 to ptr
  %t3931 = call fastcc i64%t3930(i64 %t3926, i64 2, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3932 = icmp ne i64 %t3931, 1
  br i1 %t3932, label %then1381, label %else1382
then1381:
  ret i64 %a1
else1382:
  %t3933 = call i64 @rt_cons(i64 %a1, i64 %a2)
  %t3934 = call i64 @rt_car(i64 %a1)
  %t3935 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t3935)
  %t3936 = and i64 %t3935, -8
  %t3937 = inttoptr i64 %t3936 to ptr
  %t3938 = load i64, ptr %t3937
  %t3939 = inttoptr i64 %t3938 to ptr
  %t3940 = call fastcc i64%t3939(i64 %t3935, i64 3, i64 %a0, i64 %t3934, i64 %t3933, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3941 = call i64 @rt_set_car(i64 %a1, i64 %t3940)
  %t3942 = call i64 @rt_cdr(i64 %a1)
  %t3943 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t3943)
  %t3944 = and i64 %t3943, -8
  %t3945 = inttoptr i64 %t3944 to ptr
  %t3946 = load i64, ptr %t3945
  %t3947 = inttoptr i64 %t3946 to ptr
  %t3948 = call fastcc i64%t3947(i64 %t3943, i64 3, i64 %a0, i64 %t3942, i64 %t3933, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3949 = call i64 @rt_set_cdr(i64 %a1, i64 %t3948)
  ret i64 %a1
else1380:
  %t3950 = call i64 @rt_vector_p(i64 %a1)
  %t3951 = icmp ne i64 %t3950, 1
  br i1 %t3951, label %then1383, label %else1384
then1383:
  %t3952 = load i64, ptr @"emit.internal:rd-seen?"
  call void @rt_check_callable(i64 %t3952)
  %t3953 = and i64 %t3952, -8
  %t3954 = inttoptr i64 %t3953 to ptr
  %t3955 = load i64, ptr %t3954
  %t3956 = inttoptr i64 %t3955 to ptr
  %t3957 = call fastcc i64%t3956(i64 %t3952, i64 2, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3958 = icmp ne i64 %t3957, 1
  br i1 %t3958, label %then1385, label %else1386
then1385:
  ret i64 %a1
else1386:
  %t3959 = call i64 @rt_cons(i64 %a1, i64 %a2)
  %t3960 = call i64 @rt_vector_length(i64 %a1)
  %t3961 = call ptr @rt_alloc_words(i64 6)
  %t3962 = ptrtoint ptr %t3961 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1165" to i64), ptr %t3961
  %t3963 = or i64 %t3962, 4
  %t3964 = getelementptr i64, ptr %t3961, i64 1
  store i64 %t3960, ptr %t3964
  %t3965 = getelementptr i64, ptr %t3961, i64 2
  store i64 %a1, ptr %t3965
  %t3966 = getelementptr i64, ptr %t3961, i64 3
  store i64 %a0, ptr %t3966
  %t3967 = getelementptr i64, ptr %t3961, i64 4
  store i64 %t3959, ptr %t3967
  %t3968 = getelementptr i64, ptr %t3961, i64 5
  store i64 %t3963, ptr %t3968
  %t3969 = musttail call fastcc i64 @"emit.internal:code_1165"(i64 %t3963, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3969
else1384:
  ret i64 %a1
}

define fastcc i64 @"emit.internal:code:rd-finish"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3974 = icmp eq i64 %argc, 2
  br i1 %t3974, label %argok1388, label %arityerr1387
arityerr1387:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.216)
  unreachable
argok1388:
  %t3975 = call i64 @rt_cdr(i64 %a1)
  %t3976 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t3976)
  %t3977 = and i64 %t3976, -8
  %t3978 = inttoptr i64 %t3977 to ptr
  %t3979 = load i64, ptr %t3978
  %t3980 = inttoptr i64 %t3979 to ptr
  %t3981 = call fastcc i64%t3980(i64 %t3976, i64 1, i64 %t3975, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3982 = icmp ne i64 %t3981, 1
  br i1 %t3982, label %then1389, label %else1390
then1389:
  ret i64 %a1
else1390:
  %t3983 = call i64 @rt_car(i64 %a1)
  %t3984 = load i64, ptr @"emit.internal:rd-resolve"
  call void @rt_check_callable(i64 %t3984)
  %t3985 = and i64 %t3984, -8
  %t3986 = inttoptr i64 %t3985 to ptr
  %t3987 = load i64, ptr %t3986
  %t3988 = inttoptr i64 %t3987 to ptr
  %t3989 = call fastcc i64%t3988(i64 %t3984, i64 3, i64 %a0, i64 %t3983, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3990 = call i64 @rt_cdr(i64 %a1)
  %t3991 = call i64 @rt_cons(i64 %t3989, i64 %t3990)
  ret i64 %t3991
}

define fastcc i64 @"emit.internal:code:rd-label"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3996 = icmp eq i64 %argc, 4
  br i1 %t3996, label %argok1392, label %arityerr1391
arityerr1391:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.218)
  unreachable
argok1392:
  %t3997 = load i64, ptr @"emit.internal:rd-label-scan"
  call void @rt_check_callable(i64 %t3997)
  %t3998 = and i64 %t3997, -8
  %t3999 = inttoptr i64 %t3998 to ptr
  %t4000 = load i64, ptr %t3999
  %t4001 = inttoptr i64 %t4000 to ptr
  %t4002 = call fastcc i64%t4001(i64 %t3997, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4003 = or i64 %a1, %t4002
  %t4004 = and i64 %t4003, 7
  %t4005 = icmp eq i64 %t4004, 0
  br i1 %t4005, label %fixfast1393, label %fixslow1394
fixfast1393:
  %t4006 = icmp slt i64 %a1, %t4002
  %t4007 = select i1 %t4006, i64 257, i64 1
  br label %fixmerge1395
fixslow1394:
  %t4008 = call i64 @rt_lt(i64 %a1, i64 %t4002)
  br label %fixmerge1395
fixmerge1395:
  %t4009 = phi i64 [ %t4007, %fixfast1393 ], [ %t4008, %fixslow1394 ]
  %t4010 = icmp ne i64 %t4009, 1
  br i1 %t4010, label %then1396, label %else1397
then1396:
  br label %merge1398
else1397:
  %t4011 = or i64 %t4002, %a1
  %t4012 = and i64 %t4011, 7
  %t4013 = icmp eq i64 %t4012, 0
  br i1 %t4013, label %fixfast1399, label %fixslow1400
fixfast1399:
  %t4014 = icmp eq i64 %t4002, %a1
  %t4015 = select i1 %t4014, i64 257, i64 1
  br label %fixmerge1401
fixslow1400:
  %t4016 = call i64 @rt_num_eq(i64 %t4002, i64 %a1)
  br label %fixmerge1401
fixmerge1401:
  %t4017 = phi i64 [ %t4015, %fixfast1399 ], [ %t4016, %fixslow1400 ]
  br label %merge1398
merge1398:
  %t4018 = phi i64 [ 257, %then1396 ], [ %t4017, %fixmerge1401 ]
  %t4019 = icmp ne i64 %t4018, 1
  br i1 %t4019, label %then1402, label %else1403
then1402:
  %t4020 = call i64 @rt_intern(ptr @.str.sym.219)
  %t4021 = or i64 %a2, 8
  %t4022 = and i64 %t4021, 7
  %t4023 = icmp eq i64 %t4022, 0
  br i1 %t4023, label %fixfast1404, label %fixslow1405
fixfast1404:
  %t4024 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4025 = extractvalue {i64, i1} %t4024, 0
  %t4026 = extractvalue {i64, i1} %t4024, 1
  br i1 %t4026, label %fixslow1405, label %fixmerge1406
fixslow1405:
  %t4027 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1406
fixmerge1406:
  %t4028 = phi i64 [ %t4025, %fixfast1404 ], [ %t4027, %fixslow1405 ]
  %t4029 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4029)
  %t4030 = and i64 %t4029, -8
  %t4031 = inttoptr i64 %t4030 to ptr
  %t4032 = load i64, ptr %t4031
  %t4033 = inttoptr i64 %t4032 to ptr
  %t4034 = musttail call fastcc i64 %t4033(i64 %t4029, i64 2, i64 %t4020, i64 %t4028, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4034
else1403:
  %t4035 = load i64, ptr @"emit.internal:rd-digits"
  call void @rt_check_callable(i64 %t4035)
  %t4036 = and i64 %t4035, -8
  %t4037 = inttoptr i64 %t4036 to ptr
  %t4038 = load i64, ptr %t4037
  %t4039 = inttoptr i64 %t4038 to ptr
  %t4040 = call fastcc i64%t4039(i64 %t4035, i64 4, i64 %a0, i64 %a2, i64 %t4002, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4041 = call i64 @rt_string_ref(i64 %a0, i64 %t4002)
  %t4042 = call i64 @rt_char_to_integer(i64 %t4041)
  %t4043 = load i64, ptr @"emit.internal:rd-label-find"
  call void @rt_check_callable(i64 %t4043)
  %t4044 = and i64 %t4043, -8
  %t4045 = inttoptr i64 %t4044 to ptr
  %t4046 = load i64, ptr %t4045
  %t4047 = inttoptr i64 %t4046 to ptr
  %t4048 = call fastcc i64%t4047(i64 %t4043, i64 2, i64 %a3, i64 %t4040, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4049 = or i64 %t4042, 488
  %t4050 = and i64 %t4049, 7
  %t4051 = icmp eq i64 %t4050, 0
  br i1 %t4051, label %fixfast1407, label %fixslow1408
fixfast1407:
  %t4052 = icmp eq i64 %t4042, 488
  %t4053 = select i1 %t4052, i64 257, i64 1
  br label %fixmerge1409
fixslow1408:
  %t4054 = call i64 @rt_num_eq(i64 %t4042, i64 488)
  br label %fixmerge1409
fixmerge1409:
  %t4055 = phi i64 [ %t4053, %fixfast1407 ], [ %t4054, %fixslow1408 ]
  %t4056 = icmp ne i64 %t4055, 1
  br i1 %t4056, label %then1410, label %else1411
then1410:
  %t4057 = icmp ne i64 %t4048, 1
  br i1 %t4057, label %then1412, label %else1413
then1412:
  %t4058 = call i64 @rt_intern(ptr @.str.sym.220)
  %t4059 = or i64 %a2, 8
  %t4060 = and i64 %t4059, 7
  %t4061 = icmp eq i64 %t4060, 0
  br i1 %t4061, label %fixfast1414, label %fixslow1415
fixfast1414:
  %t4062 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4063 = extractvalue {i64, i1} %t4062, 0
  %t4064 = extractvalue {i64, i1} %t4062, 1
  br i1 %t4064, label %fixslow1415, label %fixmerge1416
fixslow1415:
  %t4065 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1416
fixmerge1416:
  %t4066 = phi i64 [ %t4063, %fixfast1414 ], [ %t4065, %fixslow1415 ]
  %t4067 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4067)
  %t4068 = and i64 %t4067, -8
  %t4069 = inttoptr i64 %t4068 to ptr
  %t4070 = load i64, ptr %t4069
  %t4071 = inttoptr i64 %t4070 to ptr
  %t4072 = musttail call fastcc i64 %t4071(i64 %t4067, i64 2, i64 %t4058, i64 %t4066, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4072
else1413:
  %t4073 = load i64, ptr @"emit.internal:rd-label-add!"
  call void @rt_check_callable(i64 %t4073)
  %t4074 = and i64 %t4073, -8
  %t4075 = inttoptr i64 %t4074 to ptr
  %t4076 = load i64, ptr %t4075
  %t4077 = inttoptr i64 %t4076 to ptr
  %t4078 = call fastcc i64%t4077(i64 %t4073, i64 2, i64 %a3, i64 %t4040, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4079 = or i64 %t4002, 8
  %t4080 = and i64 %t4079, 7
  %t4081 = icmp eq i64 %t4080, 0
  br i1 %t4081, label %fixfast1417, label %fixslow1418
fixfast1417:
  %t4082 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4002, i64 8)
  %t4083 = extractvalue {i64, i1} %t4082, 0
  %t4084 = extractvalue {i64, i1} %t4082, 1
  br i1 %t4084, label %fixslow1418, label %fixmerge1419
fixslow1418:
  %t4085 = call i64 @rt_add(i64 %t4002, i64 8)
  br label %fixmerge1419
fixmerge1419:
  %t4086 = phi i64 [ %t4083, %fixfast1417 ], [ %t4085, %fixslow1418 ]
  %t4087 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4087)
  %t4088 = and i64 %t4087, -8
  %t4089 = inttoptr i64 %t4088 to ptr
  %t4090 = load i64, ptr %t4089
  %t4091 = inttoptr i64 %t4090 to ptr
  %t4092 = call fastcc i64%t4091(i64 %t4087, i64 4, i64 %a0, i64 %a1, i64 %t4086, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4093 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t4093)
  %t4094 = and i64 %t4093, -8
  %t4095 = inttoptr i64 %t4094 to ptr
  %t4096 = load i64, ptr %t4095
  %t4097 = inttoptr i64 %t4096 to ptr
  %t4098 = call fastcc i64%t4097(i64 %t4093, i64 4, i64 %a0, i64 %a1, i64 %t4092, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4099 = call i64 @rt_cdr(i64 %t4098)
  %t4100 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4100)
  %t4101 = and i64 %t4100, -8
  %t4102 = inttoptr i64 %t4101 to ptr
  %t4103 = load i64, ptr %t4102
  %t4104 = inttoptr i64 %t4103 to ptr
  %t4105 = call fastcc i64%t4104(i64 %t4100, i64 1, i64 %t4099, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4106 = icmp ne i64 %t4105, 1
  br i1 %t4106, label %then1420, label %else1421
then1420:
  ret i64 %t4098
else1421:
  %t4107 = call i64 @rt_car(i64 %t4098)
  %t4108 = call i64 @rt_cdr(i64 %t4078)
  %t4109 = load i64, ptr @"emit.internal:rd-placeholder?"
  call void @rt_check_callable(i64 %t4109)
  %t4110 = and i64 %t4109, -8
  %t4111 = inttoptr i64 %t4110 to ptr
  %t4112 = load i64, ptr %t4111
  %t4113 = inttoptr i64 %t4112 to ptr
  %t4114 = call fastcc i64%t4113(i64 %t4109, i64 2, i64 %a3, i64 %t4107, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4115 = icmp ne i64 %t4114, 1
  br i1 %t4115, label %then1422, label %else1423
then1422:
  %t4116 = load i64, ptr @"emit.internal:rd-placeholder-entry"
  call void @rt_check_callable(i64 %t4116)
  %t4117 = and i64 %t4116, -8
  %t4118 = inttoptr i64 %t4117 to ptr
  %t4119 = load i64, ptr %t4118
  %t4120 = inttoptr i64 %t4119 to ptr
  %t4121 = call fastcc i64%t4120(i64 %t4116, i64 1, i64 %t4107, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4122 = call i64 @rt_eq_p(i64 %t4121, i64 %t4078)
  br label %merge1424
else1423:
  br label %merge1424
merge1424:
  %t4123 = phi i64 [ %t4122, %then1422 ], [ 1, %else1423 ]
  %t4124 = icmp ne i64 %t4123, 1
  br i1 %t4124, label %then1425, label %else1426
then1425:
  %t4125 = call i64 @rt_intern(ptr @.str.sym.221)
  %t4126 = or i64 %a2, 8
  %t4127 = and i64 %t4126, 7
  %t4128 = icmp eq i64 %t4127, 0
  br i1 %t4128, label %fixfast1427, label %fixslow1428
fixfast1427:
  %t4129 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4130 = extractvalue {i64, i1} %t4129, 0
  %t4131 = extractvalue {i64, i1} %t4129, 1
  br i1 %t4131, label %fixslow1428, label %fixmerge1429
fixslow1428:
  %t4132 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1429
fixmerge1429:
  %t4133 = phi i64 [ %t4130, %fixfast1427 ], [ %t4132, %fixslow1428 ]
  %t4134 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4134)
  %t4135 = and i64 %t4134, -8
  %t4136 = inttoptr i64 %t4135 to ptr
  %t4137 = load i64, ptr %t4136
  %t4138 = inttoptr i64 %t4137 to ptr
  %t4139 = musttail call fastcc i64 %t4138(i64 %t4134, i64 2, i64 %t4125, i64 %t4133, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4139
else1426:
  %t4140 = call i64 @rt_intern(ptr @.str.sym.222)
  %t4141 = call i64 @rt_vector_set(i64 %t4108, i64 0, i64 %t4140)
  %t4142 = call i64 @rt_vector_set(i64 %t4108, i64 8, i64 %t4107)
  ret i64 %t4098
else1411:
  %t4143 = or i64 %t4042, 280
  %t4144 = and i64 %t4143, 7
  %t4145 = icmp eq i64 %t4144, 0
  br i1 %t4145, label %fixfast1430, label %fixslow1431
fixfast1430:
  %t4146 = icmp eq i64 %t4042, 280
  %t4147 = select i1 %t4146, i64 257, i64 1
  br label %fixmerge1432
fixslow1431:
  %t4148 = call i64 @rt_num_eq(i64 %t4042, i64 280)
  br label %fixmerge1432
fixmerge1432:
  %t4149 = phi i64 [ %t4147, %fixfast1430 ], [ %t4148, %fixslow1431 ]
  %t4150 = icmp ne i64 %t4149, 1
  br i1 %t4150, label %then1433, label %else1434
then1433:
  %t4151 = or i64 %t4002, 8
  %t4152 = and i64 %t4151, 7
  %t4153 = icmp eq i64 %t4152, 0
  br i1 %t4153, label %fixfast1435, label %fixslow1436
fixfast1435:
  %t4154 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4002, i64 8)
  %t4155 = extractvalue {i64, i1} %t4154, 0
  %t4156 = extractvalue {i64, i1} %t4154, 1
  br i1 %t4156, label %fixslow1436, label %fixmerge1437
fixslow1436:
  %t4157 = call i64 @rt_add(i64 %t4002, i64 8)
  br label %fixmerge1437
fixmerge1437:
  %t4158 = phi i64 [ %t4155, %fixfast1435 ], [ %t4157, %fixslow1436 ]
  %t4159 = or i64 %t4158, %a1
  %t4160 = and i64 %t4159, 7
  %t4161 = icmp eq i64 %t4160, 0
  br i1 %t4161, label %fixfast1438, label %fixslow1439
fixfast1438:
  %t4162 = icmp slt i64 %t4158, %a1
  %t4163 = select i1 %t4162, i64 257, i64 1
  br label %fixmerge1440
fixslow1439:
  %t4164 = call i64 @rt_lt(i64 %t4158, i64 %a1)
  br label %fixmerge1440
fixmerge1440:
  %t4165 = phi i64 [ %t4163, %fixfast1438 ], [ %t4164, %fixslow1439 ]
  %t4166 = icmp ne i64 %t4165, 1
  br i1 %t4166, label %then1441, label %else1442
then1441:
  %t4167 = or i64 %t4002, 8
  %t4168 = and i64 %t4167, 7
  %t4169 = icmp eq i64 %t4168, 0
  br i1 %t4169, label %fixfast1444, label %fixslow1445
fixfast1444:
  %t4170 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4002, i64 8)
  %t4171 = extractvalue {i64, i1} %t4170, 0
  %t4172 = extractvalue {i64, i1} %t4170, 1
  br i1 %t4172, label %fixslow1445, label %fixmerge1446
fixslow1445:
  %t4173 = call i64 @rt_add(i64 %t4002, i64 8)
  br label %fixmerge1446
fixmerge1446:
  %t4174 = phi i64 [ %t4171, %fixfast1444 ], [ %t4173, %fixslow1445 ]
  %t4175 = call i64 @rt_string_ref(i64 %a0, i64 %t4174)
  %t4176 = load i64, ptr @"emit.internal:rd-delim?"
  call void @rt_check_callable(i64 %t4176)
  %t4177 = and i64 %t4176, -8
  %t4178 = inttoptr i64 %t4177 to ptr
  %t4179 = load i64, ptr %t4178
  %t4180 = inttoptr i64 %t4179 to ptr
  %t4181 = call fastcc i64%t4180(i64 %t4176, i64 1, i64 %t4175, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4182 = call i64 @rt_not(i64 %t4181)
  br label %merge1443
else1442:
  br label %merge1443
merge1443:
  %t4183 = phi i64 [ %t4182, %fixmerge1446 ], [ 1, %else1442 ]
  %t4184 = icmp ne i64 %t4183, 1
  br i1 %t4184, label %then1447, label %else1448
then1447:
  %t4185 = call i64 @rt_intern(ptr @.str.sym.219)
  %t4186 = or i64 %a2, 8
  %t4187 = and i64 %t4186, 7
  %t4188 = icmp eq i64 %t4187, 0
  br i1 %t4188, label %fixfast1449, label %fixslow1450
fixfast1449:
  %t4189 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4190 = extractvalue {i64, i1} %t4189, 0
  %t4191 = extractvalue {i64, i1} %t4189, 1
  br i1 %t4191, label %fixslow1450, label %fixmerge1451
fixslow1450:
  %t4192 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1451
fixmerge1451:
  %t4193 = phi i64 [ %t4190, %fixfast1449 ], [ %t4192, %fixslow1450 ]
  %t4194 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4194)
  %t4195 = and i64 %t4194, -8
  %t4196 = inttoptr i64 %t4195 to ptr
  %t4197 = load i64, ptr %t4196
  %t4198 = inttoptr i64 %t4197 to ptr
  %t4199 = musttail call fastcc i64 %t4198(i64 %t4194, i64 2, i64 %t4185, i64 %t4193, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4199
else1448:
  %t4200 = icmp ne i64 %t4048, 1
  br i1 %t4200, label %then1452, label %else1453
then1452:
  %t4201 = call i64 @rt_cdr(i64 %t4048)
  %t4202 = call i64 @rt_vector_ref(i64 %t4201, i64 0)
  %t4203 = call i64 @rt_intern(ptr @.str.sym.200)
  %t4204 = call i64 @rt_eq_p(i64 %t4202, i64 %t4203)
  %t4205 = icmp ne i64 %t4204, 1
  br i1 %t4205, label %then1454, label %else1455
then1454:
  %t4206 = load i64, ptr @"emit.internal:rd-placeholder"
  call void @rt_check_callable(i64 %t4206)
  %t4207 = and i64 %t4206, -8
  %t4208 = inttoptr i64 %t4207 to ptr
  %t4209 = load i64, ptr %t4208
  %t4210 = inttoptr i64 %t4209 to ptr
  %t4211 = call fastcc i64%t4210(i64 %t4206, i64 2, i64 %a3, i64 %t4048, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4212 = or i64 %t4002, 8
  %t4213 = and i64 %t4212, 7
  %t4214 = icmp eq i64 %t4213, 0
  br i1 %t4214, label %fixfast1456, label %fixslow1457
fixfast1456:
  %t4215 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4002, i64 8)
  %t4216 = extractvalue {i64, i1} %t4215, 0
  %t4217 = extractvalue {i64, i1} %t4215, 1
  br i1 %t4217, label %fixslow1457, label %fixmerge1458
fixslow1457:
  %t4218 = call i64 @rt_add(i64 %t4002, i64 8)
  br label %fixmerge1458
fixmerge1458:
  %t4219 = phi i64 [ %t4216, %fixfast1456 ], [ %t4218, %fixslow1457 ]
  %t4220 = call i64 @rt_cons(i64 %t4211, i64 %t4219)
  ret i64 %t4220
else1455:
  %t4221 = call i64 @rt_vector_ref(i64 %t4201, i64 8)
  %t4222 = or i64 %t4002, 8
  %t4223 = and i64 %t4222, 7
  %t4224 = icmp eq i64 %t4223, 0
  br i1 %t4224, label %fixfast1459, label %fixslow1460
fixfast1459:
  %t4225 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4002, i64 8)
  %t4226 = extractvalue {i64, i1} %t4225, 0
  %t4227 = extractvalue {i64, i1} %t4225, 1
  br i1 %t4227, label %fixslow1460, label %fixmerge1461
fixslow1460:
  %t4228 = call i64 @rt_add(i64 %t4002, i64 8)
  br label %fixmerge1461
fixmerge1461:
  %t4229 = phi i64 [ %t4226, %fixfast1459 ], [ %t4228, %fixslow1460 ]
  %t4230 = call i64 @rt_cons(i64 %t4221, i64 %t4229)
  ret i64 %t4230
else1453:
  %t4231 = call i64 @rt_intern(ptr @.str.sym.223)
  %t4232 = or i64 %a2, 8
  %t4233 = and i64 %t4232, 7
  %t4234 = icmp eq i64 %t4233, 0
  br i1 %t4234, label %fixfast1462, label %fixslow1463
fixfast1462:
  %t4235 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4236 = extractvalue {i64, i1} %t4235, 0
  %t4237 = extractvalue {i64, i1} %t4235, 1
  br i1 %t4237, label %fixslow1463, label %fixmerge1464
fixslow1463:
  %t4238 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1464
fixmerge1464:
  %t4239 = phi i64 [ %t4236, %fixfast1462 ], [ %t4238, %fixslow1463 ]
  %t4240 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4240)
  %t4241 = and i64 %t4240, -8
  %t4242 = inttoptr i64 %t4241 to ptr
  %t4243 = load i64, ptr %t4242
  %t4244 = inttoptr i64 %t4243 to ptr
  %t4245 = musttail call fastcc i64 %t4244(i64 %t4240, i64 2, i64 %t4231, i64 %t4239, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4245
else1434:
  %t4246 = call i64 @rt_intern(ptr @.str.sym.219)
  %t4247 = or i64 %a2, 8
  %t4248 = and i64 %t4247, 7
  %t4249 = icmp eq i64 %t4248, 0
  br i1 %t4249, label %fixfast1465, label %fixslow1466
fixfast1465:
  %t4250 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4251 = extractvalue {i64, i1} %t4250, 0
  %t4252 = extractvalue {i64, i1} %t4250, 1
  br i1 %t4252, label %fixslow1466, label %fixmerge1467
fixslow1466:
  %t4253 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1467
fixmerge1467:
  %t4254 = phi i64 [ %t4251, %fixfast1465 ], [ %t4253, %fixslow1466 ]
  %t4255 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4255)
  %t4256 = and i64 %t4255, -8
  %t4257 = inttoptr i64 %t4256 to ptr
  %t4258 = load i64, ptr %t4257
  %t4259 = inttoptr i64 %t4258 to ptr
  %t4260 = musttail call fastcc i64 %t4259(i64 %t4255, i64 2, i64 %t4246, i64 %t4254, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4260
}

define fastcc i64 @"emit.internal:code:rd-hash"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4265 = icmp eq i64 %argc, 4
  br i1 %t4265, label %argok1469, label %arityerr1468
arityerr1468:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.225)
  unreachable
argok1469:
  %t4266 = or i64 %a1, %a2
  %t4267 = and i64 %t4266, 7
  %t4268 = icmp eq i64 %t4267, 0
  br i1 %t4268, label %fixfast1470, label %fixslow1471
fixfast1470:
  %t4269 = icmp slt i64 %a1, %a2
  %t4270 = select i1 %t4269, i64 257, i64 1
  br label %fixmerge1472
fixslow1471:
  %t4271 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge1472
fixmerge1472:
  %t4272 = phi i64 [ %t4270, %fixfast1470 ], [ %t4271, %fixslow1471 ]
  %t4273 = icmp ne i64 %t4272, 1
  br i1 %t4273, label %then1473, label %else1474
then1473:
  br label %merge1475
else1474:
  %t4274 = or i64 %a1, %a2
  %t4275 = and i64 %t4274, 7
  %t4276 = icmp eq i64 %t4275, 0
  br i1 %t4276, label %fixfast1476, label %fixslow1477
fixfast1476:
  %t4277 = icmp eq i64 %a1, %a2
  %t4278 = select i1 %t4277, i64 257, i64 1
  br label %fixmerge1478
fixslow1477:
  %t4279 = call i64 @rt_num_eq(i64 %a1, i64 %a2)
  br label %fixmerge1478
fixmerge1478:
  %t4280 = phi i64 [ %t4278, %fixfast1476 ], [ %t4279, %fixslow1477 ]
  br label %merge1475
merge1475:
  %t4281 = phi i64 [ 257, %then1473 ], [ %t4280, %fixmerge1478 ]
  %t4282 = icmp ne i64 %t4281, 1
  br i1 %t4282, label %then1479, label %else1480
then1479:
  %t4283 = call i64 @rt_intern(ptr @.str.sym.226)
  %t4284 = or i64 %a2, 8
  %t4285 = and i64 %t4284, 7
  %t4286 = icmp eq i64 %t4285, 0
  br i1 %t4286, label %fixfast1481, label %fixslow1482
fixfast1481:
  %t4287 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4288 = extractvalue {i64, i1} %t4287, 0
  %t4289 = extractvalue {i64, i1} %t4287, 1
  br i1 %t4289, label %fixslow1482, label %fixmerge1483
fixslow1482:
  %t4290 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1483
fixmerge1483:
  %t4291 = phi i64 [ %t4288, %fixfast1481 ], [ %t4290, %fixslow1482 ]
  %t4292 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4292)
  %t4293 = and i64 %t4292, -8
  %t4294 = inttoptr i64 %t4293 to ptr
  %t4295 = load i64, ptr %t4294
  %t4296 = inttoptr i64 %t4295 to ptr
  %t4297 = musttail call fastcc i64 %t4296(i64 %t4292, i64 2, i64 %t4283, i64 %t4291, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4297
else1480:
  %t4298 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t4299 = call i64 @rt_char_to_integer(i64 %t4298)
  %t4300 = or i64 %t4299, 928
  %t4301 = and i64 %t4300, 7
  %t4302 = icmp eq i64 %t4301, 0
  br i1 %t4302, label %fixfast1484, label %fixslow1485
fixfast1484:
  %t4303 = icmp eq i64 %t4299, 928
  %t4304 = select i1 %t4303, i64 257, i64 1
  br label %fixmerge1486
fixslow1485:
  %t4305 = call i64 @rt_num_eq(i64 %t4299, i64 928)
  br label %fixmerge1486
fixmerge1486:
  %t4306 = phi i64 [ %t4304, %fixfast1484 ], [ %t4305, %fixslow1485 ]
  %t4307 = icmp ne i64 %t4306, 1
  br i1 %t4307, label %then1487, label %else1488
then1487:
  br label %merge1489
else1488:
  %t4308 = or i64 %t4299, 816
  %t4309 = and i64 %t4308, 7
  %t4310 = icmp eq i64 %t4309, 0
  br i1 %t4310, label %fixfast1490, label %fixslow1491
fixfast1490:
  %t4311 = icmp eq i64 %t4299, 816
  %t4312 = select i1 %t4311, i64 257, i64 1
  br label %fixmerge1492
fixslow1491:
  %t4313 = call i64 @rt_num_eq(i64 %t4299, i64 816)
  br label %fixmerge1492
fixmerge1492:
  %t4314 = phi i64 [ %t4312, %fixfast1490 ], [ %t4313, %fixslow1491 ]
  br label %merge1489
merge1489:
  %t4315 = phi i64 [ 257, %then1487 ], [ %t4314, %fixmerge1492 ]
  %t4316 = icmp ne i64 %t4315, 1
  br i1 %t4316, label %then1493, label %else1494
then1493:
  %t4317 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t4317)
  %t4318 = and i64 %t4317, -8
  %t4319 = inttoptr i64 %t4318 to ptr
  %t4320 = load i64, ptr %t4319
  %t4321 = inttoptr i64 %t4320 to ptr
  %t4322 = call fastcc i64%t4321(i64 %t4317, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4323 = call i64 @rt_substring(i64 %a0, i64 %a2, i64 %t4322)
  %t4324 = call i64 @rt_make_string(ptr @.str.lit.227, i64 1)
  %t4325 = call i64 @rt_string_eq(i64 %t4323, i64 %t4324)
  %t4326 = icmp ne i64 %t4325, 1
  br i1 %t4326, label %then1495, label %else1496
then1495:
  %t4327 = or i64 %a2, 8
  %t4328 = and i64 %t4327, 7
  %t4329 = icmp eq i64 %t4328, 0
  br i1 %t4329, label %fixfast1497, label %fixslow1498
fixfast1497:
  %t4330 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4331 = extractvalue {i64, i1} %t4330, 0
  %t4332 = extractvalue {i64, i1} %t4330, 1
  br i1 %t4332, label %fixslow1498, label %fixmerge1499
fixslow1498:
  %t4333 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1499
fixmerge1499:
  %t4334 = phi i64 [ %t4331, %fixfast1497 ], [ %t4333, %fixslow1498 ]
  %t4335 = call i64 @rt_cons(i64 257, i64 %t4334)
  ret i64 %t4335
else1496:
  %t4336 = call i64 @rt_make_string(ptr @.str.lit.228, i64 4)
  %t4337 = call i64 @rt_string_eq(i64 %t4323, i64 %t4336)
  %t4338 = icmp ne i64 %t4337, 1
  br i1 %t4338, label %then1500, label %else1501
then1500:
  %t4339 = or i64 %a2, 32
  %t4340 = and i64 %t4339, 7
  %t4341 = icmp eq i64 %t4340, 0
  br i1 %t4341, label %fixfast1502, label %fixslow1503
fixfast1502:
  %t4342 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 32)
  %t4343 = extractvalue {i64, i1} %t4342, 0
  %t4344 = extractvalue {i64, i1} %t4342, 1
  br i1 %t4344, label %fixslow1503, label %fixmerge1504
fixslow1503:
  %t4345 = call i64 @rt_add(i64 %a2, i64 32)
  br label %fixmerge1504
fixmerge1504:
  %t4346 = phi i64 [ %t4343, %fixfast1502 ], [ %t4345, %fixslow1503 ]
  %t4347 = call i64 @rt_cons(i64 257, i64 %t4346)
  ret i64 %t4347
else1501:
  %t4348 = call i64 @rt_make_string(ptr @.str.lit.229, i64 1)
  %t4349 = call i64 @rt_string_eq(i64 %t4323, i64 %t4348)
  %t4350 = icmp ne i64 %t4349, 1
  br i1 %t4350, label %then1505, label %else1506
then1505:
  %t4351 = or i64 %a2, 8
  %t4352 = and i64 %t4351, 7
  %t4353 = icmp eq i64 %t4352, 0
  br i1 %t4353, label %fixfast1507, label %fixslow1508
fixfast1507:
  %t4354 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4355 = extractvalue {i64, i1} %t4354, 0
  %t4356 = extractvalue {i64, i1} %t4354, 1
  br i1 %t4356, label %fixslow1508, label %fixmerge1509
fixslow1508:
  %t4357 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1509
fixmerge1509:
  %t4358 = phi i64 [ %t4355, %fixfast1507 ], [ %t4357, %fixslow1508 ]
  %t4359 = call i64 @rt_cons(i64 1, i64 %t4358)
  ret i64 %t4359
else1506:
  %t4360 = call i64 @rt_make_string(ptr @.str.lit.230, i64 5)
  %t4361 = call i64 @rt_string_eq(i64 %t4323, i64 %t4360)
  %t4362 = icmp ne i64 %t4361, 1
  br i1 %t4362, label %then1510, label %else1511
then1510:
  %t4363 = or i64 %a2, 40
  %t4364 = and i64 %t4363, 7
  %t4365 = icmp eq i64 %t4364, 0
  br i1 %t4365, label %fixfast1512, label %fixslow1513
fixfast1512:
  %t4366 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 40)
  %t4367 = extractvalue {i64, i1} %t4366, 0
  %t4368 = extractvalue {i64, i1} %t4366, 1
  br i1 %t4368, label %fixslow1513, label %fixmerge1514
fixslow1513:
  %t4369 = call i64 @rt_add(i64 %a2, i64 40)
  br label %fixmerge1514
fixmerge1514:
  %t4370 = phi i64 [ %t4367, %fixfast1512 ], [ %t4369, %fixslow1513 ]
  %t4371 = call i64 @rt_cons(i64 1, i64 %t4370)
  ret i64 %t4371
else1511:
  %t4372 = call i64 @rt_intern(ptr @.str.sym.231)
  %t4373 = or i64 %a2, 8
  %t4374 = and i64 %t4373, 7
  %t4375 = icmp eq i64 %t4374, 0
  br i1 %t4375, label %fixfast1515, label %fixslow1516
fixfast1515:
  %t4376 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4377 = extractvalue {i64, i1} %t4376, 0
  %t4378 = extractvalue {i64, i1} %t4376, 1
  br i1 %t4378, label %fixslow1516, label %fixmerge1517
fixslow1516:
  %t4379 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1517
fixmerge1517:
  %t4380 = phi i64 [ %t4377, %fixfast1515 ], [ %t4379, %fixslow1516 ]
  %t4381 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4381)
  %t4382 = and i64 %t4381, -8
  %t4383 = inttoptr i64 %t4382 to ptr
  %t4384 = load i64, ptr %t4383
  %t4385 = inttoptr i64 %t4384 to ptr
  %t4386 = musttail call fastcc i64 %t4385(i64 %t4381, i64 2, i64 %t4372, i64 %t4380, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4386
else1494:
  %t4387 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t4388 = load i64, ptr @"emit.internal:rd-digit?"
  call void @rt_check_callable(i64 %t4388)
  %t4389 = and i64 %t4388, -8
  %t4390 = inttoptr i64 %t4389 to ptr
  %t4391 = load i64, ptr %t4390
  %t4392 = inttoptr i64 %t4391 to ptr
  %t4393 = call fastcc i64%t4392(i64 %t4388, i64 1, i64 %t4387, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4394 = icmp ne i64 %t4393, 1
  br i1 %t4394, label %then1518, label %else1519
then1518:
  %t4395 = load i64, ptr @"emit.internal:rd-label"
  call void @rt_check_callable(i64 %t4395)
  %t4396 = and i64 %t4395, -8
  %t4397 = inttoptr i64 %t4396 to ptr
  %t4398 = load i64, ptr %t4397
  %t4399 = inttoptr i64 %t4398 to ptr
  %t4400 = musttail call fastcc i64 %t4399(i64 %t4395, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4400
else1519:
  %t4401 = or i64 %t4299, 736
  %t4402 = and i64 %t4401, 7
  %t4403 = icmp eq i64 %t4402, 0
  br i1 %t4403, label %fixfast1520, label %fixslow1521
fixfast1520:
  %t4404 = icmp eq i64 %t4299, 736
  %t4405 = select i1 %t4404, i64 257, i64 1
  br label %fixmerge1522
fixslow1521:
  %t4406 = call i64 @rt_num_eq(i64 %t4299, i64 736)
  br label %fixmerge1522
fixmerge1522:
  %t4407 = phi i64 [ %t4405, %fixfast1520 ], [ %t4406, %fixslow1521 ]
  %t4408 = icmp ne i64 %t4407, 1
  br i1 %t4408, label %then1523, label %else1524
then1523:
  %t4409 = load i64, ptr @"emit.internal:rd-char"
  call void @rt_check_callable(i64 %t4409)
  %t4410 = and i64 %t4409, -8
  %t4411 = inttoptr i64 %t4410 to ptr
  %t4412 = load i64, ptr %t4411
  %t4413 = inttoptr i64 %t4412 to ptr
  %t4414 = musttail call fastcc i64 %t4413(i64 %t4409, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4414
else1524:
  %t4415 = or i64 %t4299, 320
  %t4416 = and i64 %t4415, 7
  %t4417 = icmp eq i64 %t4416, 0
  br i1 %t4417, label %fixfast1525, label %fixslow1526
fixfast1525:
  %t4418 = icmp eq i64 %t4299, 320
  %t4419 = select i1 %t4418, i64 257, i64 1
  br label %fixmerge1527
fixslow1526:
  %t4420 = call i64 @rt_num_eq(i64 %t4299, i64 320)
  br label %fixmerge1527
fixmerge1527:
  %t4421 = phi i64 [ %t4419, %fixfast1525 ], [ %t4420, %fixslow1526 ]
  %t4422 = icmp ne i64 %t4421, 1
  br i1 %t4422, label %then1528, label %else1529
then1528:
  %t4423 = or i64 %a2, 8
  %t4424 = and i64 %t4423, 7
  %t4425 = icmp eq i64 %t4424, 0
  br i1 %t4425, label %fixfast1530, label %fixslow1531
fixfast1530:
  %t4426 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4427 = extractvalue {i64, i1} %t4426, 0
  %t4428 = extractvalue {i64, i1} %t4426, 1
  br i1 %t4428, label %fixslow1531, label %fixmerge1532
fixslow1531:
  %t4429 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1532
fixmerge1532:
  %t4430 = phi i64 [ %t4427, %fixfast1530 ], [ %t4429, %fixslow1531 ]
  %t4431 = or i64 %a2, 8
  %t4432 = and i64 %t4431, 7
  %t4433 = icmp eq i64 %t4432, 0
  br i1 %t4433, label %fixfast1533, label %fixslow1534
fixfast1533:
  %t4434 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4435 = extractvalue {i64, i1} %t4434, 0
  %t4436 = extractvalue {i64, i1} %t4434, 1
  br i1 %t4436, label %fixslow1534, label %fixmerge1535
fixslow1534:
  %t4437 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1535
fixmerge1535:
  %t4438 = phi i64 [ %t4435, %fixfast1533 ], [ %t4437, %fixslow1534 ]
  %t4439 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t4439)
  %t4440 = and i64 %t4439, -8
  %t4441 = inttoptr i64 %t4440 to ptr
  %t4442 = load i64, ptr %t4441
  %t4443 = inttoptr i64 %t4442 to ptr
  %t4444 = call fastcc i64%t4443(i64 %t4439, i64 6, i64 %a0, i64 %a1, i64 %t4430, i64 2, i64 %a3, i64 %t4438, i64 0, i64 0, ptr null)
  %t4445 = call i64 @rt_cdr(i64 %t4444)
  %t4446 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4446)
  %t4447 = and i64 %t4446, -8
  %t4448 = inttoptr i64 %t4447 to ptr
  %t4449 = load i64, ptr %t4448
  %t4450 = inttoptr i64 %t4449 to ptr
  %t4451 = call fastcc i64%t4450(i64 %t4446, i64 1, i64 %t4445, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4452 = icmp ne i64 %t4451, 1
  br i1 %t4452, label %then1536, label %else1537
then1536:
  ret i64 %t4444
else1537:
  %t4453 = call i64 @rt_car(i64 %t4444)
  %t4454 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t4454)
  %t4455 = and i64 %t4454, -8
  %t4456 = inttoptr i64 %t4455 to ptr
  %t4457 = load i64, ptr %t4456
  %t4458 = inttoptr i64 %t4457 to ptr
  %t4459 = call fastcc i64%t4458(i64 %t4454, i64 1, i64 %t4453, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4460 = call i64 @rt_cdr(i64 %t4444)
  %t4461 = call i64 @rt_cons(i64 %t4459, i64 %t4460)
  ret i64 %t4461
else1529:
  %t4462 = or i64 %t4299, 472
  %t4463 = and i64 %t4462, 7
  %t4464 = icmp eq i64 %t4463, 0
  br i1 %t4464, label %fixfast1538, label %fixslow1539
fixfast1538:
  %t4465 = icmp eq i64 %t4299, 472
  %t4466 = select i1 %t4465, i64 257, i64 1
  br label %fixmerge1540
fixslow1539:
  %t4467 = call i64 @rt_num_eq(i64 %t4299, i64 472)
  br label %fixmerge1540
fixmerge1540:
  %t4468 = phi i64 [ %t4466, %fixfast1538 ], [ %t4467, %fixslow1539 ]
  %t4469 = icmp ne i64 %t4468, 1
  br i1 %t4469, label %then1541, label %else1542
then1541:
  %t4470 = load i64, ptr @"emit.internal:rd-state-child"
  call void @rt_check_callable(i64 %t4470)
  %t4471 = and i64 %t4470, -8
  %t4472 = inttoptr i64 %t4471 to ptr
  %t4473 = load i64, ptr %t4472
  %t4474 = inttoptr i64 %t4473 to ptr
  %t4475 = call fastcc i64%t4474(i64 %t4470, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4476 = or i64 %a2, 8
  %t4477 = and i64 %t4476, 7
  %t4478 = icmp eq i64 %t4477, 0
  br i1 %t4478, label %fixfast1543, label %fixslow1544
fixfast1543:
  %t4479 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4480 = extractvalue {i64, i1} %t4479, 0
  %t4481 = extractvalue {i64, i1} %t4479, 1
  br i1 %t4481, label %fixslow1544, label %fixmerge1545
fixslow1544:
  %t4482 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1545
fixmerge1545:
  %t4483 = phi i64 [ %t4480, %fixfast1543 ], [ %t4482, %fixslow1544 ]
  %t4484 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4484)
  %t4485 = and i64 %t4484, -8
  %t4486 = inttoptr i64 %t4485 to ptr
  %t4487 = load i64, ptr %t4486
  %t4488 = inttoptr i64 %t4487 to ptr
  %t4489 = call fastcc i64%t4488(i64 %t4484, i64 4, i64 %a0, i64 %a1, i64 %t4483, i64 %t4475, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4490 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t4490)
  %t4491 = and i64 %t4490, -8
  %t4492 = inttoptr i64 %t4491 to ptr
  %t4493 = load i64, ptr %t4492
  %t4494 = inttoptr i64 %t4493 to ptr
  %t4495 = call fastcc i64%t4494(i64 %t4490, i64 4, i64 %a0, i64 %a1, i64 %t4489, i64 %t4475, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4496 = load i64, ptr @"emit.internal:rd-finish"
  call void @rt_check_callable(i64 %t4496)
  %t4497 = and i64 %t4496, -8
  %t4498 = inttoptr i64 %t4497 to ptr
  %t4499 = load i64, ptr %t4498
  %t4500 = inttoptr i64 %t4499 to ptr
  %t4501 = call fastcc i64%t4500(i64 %t4496, i64 2, i64 %t4475, i64 %t4495, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4502 = call i64 @rt_cdr(i64 %t4501)
  %t4503 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4503)
  %t4504 = and i64 %t4503, -8
  %t4505 = inttoptr i64 %t4504 to ptr
  %t4506 = load i64, ptr %t4505
  %t4507 = inttoptr i64 %t4506 to ptr
  %t4508 = call fastcc i64%t4507(i64 %t4503, i64 1, i64 %t4502, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4509 = icmp ne i64 %t4508, 1
  br i1 %t4509, label %then1546, label %else1547
then1546:
  ret i64 %t4501
else1547:
  %t4510 = call i64 @rt_cdr(i64 %t4501)
  %t4511 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t4511)
  %t4512 = and i64 %t4511, -8
  %t4513 = inttoptr i64 %t4512 to ptr
  %t4514 = load i64, ptr %t4513
  %t4515 = inttoptr i64 %t4514 to ptr
  %t4516 = call fastcc i64%t4515(i64 %t4511, i64 4, i64 %a0, i64 %a1, i64 %t4510, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4517 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t4517)
  %t4518 = and i64 %t4517, -8
  %t4519 = inttoptr i64 %t4518 to ptr
  %t4520 = load i64, ptr %t4519
  %t4521 = inttoptr i64 %t4520 to ptr
  %t4522 = musttail call fastcc i64 %t4521(i64 %t4517, i64 4, i64 %a0, i64 %a1, i64 %t4516, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4522
else1542:
  %t4523 = or i64 %t4299, 936
  %t4524 = and i64 %t4523, 7
  %t4525 = icmp eq i64 %t4524, 0
  br i1 %t4525, label %fixfast1548, label %fixslow1549
fixfast1548:
  %t4526 = icmp eq i64 %t4299, 936
  %t4527 = select i1 %t4526, i64 257, i64 1
  br label %fixmerge1550
fixslow1549:
  %t4528 = call i64 @rt_num_eq(i64 %t4299, i64 936)
  br label %fixmerge1550
fixmerge1550:
  %t4529 = phi i64 [ %t4527, %fixfast1548 ], [ %t4528, %fixslow1549 ]
  %t4530 = icmp ne i64 %t4529, 1
  br i1 %t4530, label %then1551, label %else1552
then1551:
  %t4531 = or i64 %a2, 16
  %t4532 = and i64 %t4531, 7
  %t4533 = icmp eq i64 %t4532, 0
  br i1 %t4533, label %fixfast1554, label %fixslow1555
fixfast1554:
  %t4534 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t4535 = extractvalue {i64, i1} %t4534, 0
  %t4536 = extractvalue {i64, i1} %t4534, 1
  br i1 %t4536, label %fixslow1555, label %fixmerge1556
fixslow1555:
  %t4537 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge1556
fixmerge1556:
  %t4538 = phi i64 [ %t4535, %fixfast1554 ], [ %t4537, %fixslow1555 ]
  %t4539 = or i64 %t4538, %a1
  %t4540 = and i64 %t4539, 7
  %t4541 = icmp eq i64 %t4540, 0
  br i1 %t4541, label %fixfast1557, label %fixslow1558
fixfast1557:
  %t4542 = icmp slt i64 %t4538, %a1
  %t4543 = select i1 %t4542, i64 257, i64 1
  br label %fixmerge1559
fixslow1558:
  %t4544 = call i64 @rt_lt(i64 %t4538, i64 %a1)
  br label %fixmerge1559
fixmerge1559:
  %t4545 = phi i64 [ %t4543, %fixfast1557 ], [ %t4544, %fixslow1558 ]
  %t4546 = icmp ne i64 %t4545, 1
  br i1 %t4546, label %then1560, label %else1561
then1560:
  %t4547 = or i64 %a2, 8
  %t4548 = and i64 %t4547, 7
  %t4549 = icmp eq i64 %t4548, 0
  br i1 %t4549, label %fixfast1563, label %fixslow1564
fixfast1563:
  %t4550 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4551 = extractvalue {i64, i1} %t4550, 0
  %t4552 = extractvalue {i64, i1} %t4550, 1
  br i1 %t4552, label %fixslow1564, label %fixmerge1565
fixslow1564:
  %t4553 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1565
fixmerge1565:
  %t4554 = phi i64 [ %t4551, %fixfast1563 ], [ %t4553, %fixslow1564 ]
  %t4555 = call i64 @rt_string_ref(i64 %a0, i64 %t4554)
  %t4556 = call i64 @rt_char_to_integer(i64 %t4555)
  %t4557 = or i64 %t4556, 448
  %t4558 = and i64 %t4557, 7
  %t4559 = icmp eq i64 %t4558, 0
  br i1 %t4559, label %fixfast1566, label %fixslow1567
fixfast1566:
  %t4560 = icmp eq i64 %t4556, 448
  %t4561 = select i1 %t4560, i64 257, i64 1
  br label %fixmerge1568
fixslow1567:
  %t4562 = call i64 @rt_num_eq(i64 %t4556, i64 448)
  br label %fixmerge1568
fixmerge1568:
  %t4563 = phi i64 [ %t4561, %fixfast1566 ], [ %t4562, %fixslow1567 ]
  %t4564 = icmp ne i64 %t4563, 1
  br i1 %t4564, label %then1569, label %else1570
then1569:
  %t4565 = or i64 %a2, 16
  %t4566 = and i64 %t4565, 7
  %t4567 = icmp eq i64 %t4566, 0
  br i1 %t4567, label %fixfast1572, label %fixslow1573
fixfast1572:
  %t4568 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 16)
  %t4569 = extractvalue {i64, i1} %t4568, 0
  %t4570 = extractvalue {i64, i1} %t4568, 1
  br i1 %t4570, label %fixslow1573, label %fixmerge1574
fixslow1573:
  %t4571 = call i64 @rt_add(i64 %a2, i64 16)
  br label %fixmerge1574
fixmerge1574:
  %t4572 = phi i64 [ %t4569, %fixfast1572 ], [ %t4571, %fixslow1573 ]
  %t4573 = call i64 @rt_string_ref(i64 %a0, i64 %t4572)
  %t4574 = call i64 @rt_char_to_integer(i64 %t4573)
  %t4575 = or i64 %t4574, 320
  %t4576 = and i64 %t4575, 7
  %t4577 = icmp eq i64 %t4576, 0
  br i1 %t4577, label %fixfast1575, label %fixslow1576
fixfast1575:
  %t4578 = icmp eq i64 %t4574, 320
  %t4579 = select i1 %t4578, i64 257, i64 1
  br label %fixmerge1577
fixslow1576:
  %t4580 = call i64 @rt_num_eq(i64 %t4574, i64 320)
  br label %fixmerge1577
fixmerge1577:
  %t4581 = phi i64 [ %t4579, %fixfast1575 ], [ %t4580, %fixslow1576 ]
  br label %merge1571
else1570:
  br label %merge1571
merge1571:
  %t4582 = phi i64 [ %t4581, %fixmerge1577 ], [ 1, %else1570 ]
  br label %merge1562
else1561:
  br label %merge1562
merge1562:
  %t4583 = phi i64 [ %t4582, %merge1571 ], [ 1, %else1561 ]
  br label %merge1553
else1552:
  br label %merge1553
merge1553:
  %t4584 = phi i64 [ %t4583, %merge1562 ], [ 1, %else1552 ]
  %t4585 = icmp ne i64 %t4584, 1
  br i1 %t4585, label %then1578, label %else1579
then1578:
  %t4586 = or i64 %a2, 24
  %t4587 = and i64 %t4586, 7
  %t4588 = icmp eq i64 %t4587, 0
  br i1 %t4588, label %fixfast1580, label %fixslow1581
fixfast1580:
  %t4589 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 24)
  %t4590 = extractvalue {i64, i1} %t4589, 0
  %t4591 = extractvalue {i64, i1} %t4589, 1
  br i1 %t4591, label %fixslow1581, label %fixmerge1582
fixslow1581:
  %t4592 = call i64 @rt_add(i64 %a2, i64 24)
  br label %fixmerge1582
fixmerge1582:
  %t4593 = phi i64 [ %t4590, %fixfast1580 ], [ %t4592, %fixslow1581 ]
  %t4594 = or i64 %a2, 8
  %t4595 = and i64 %t4594, 7
  %t4596 = icmp eq i64 %t4595, 0
  br i1 %t4596, label %fixfast1583, label %fixslow1584
fixfast1583:
  %t4597 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4598 = extractvalue {i64, i1} %t4597, 0
  %t4599 = extractvalue {i64, i1} %t4597, 1
  br i1 %t4599, label %fixslow1584, label %fixmerge1585
fixslow1584:
  %t4600 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1585
fixmerge1585:
  %t4601 = phi i64 [ %t4598, %fixfast1583 ], [ %t4600, %fixslow1584 ]
  %t4602 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t4602)
  %t4603 = and i64 %t4602, -8
  %t4604 = inttoptr i64 %t4603 to ptr
  %t4605 = load i64, ptr %t4604
  %t4606 = inttoptr i64 %t4605 to ptr
  %t4607 = call fastcc i64%t4606(i64 %t4602, i64 6, i64 %a0, i64 %a1, i64 %t4593, i64 2, i64 %a3, i64 %t4601, i64 0, i64 0, ptr null)
  %t4608 = call i64 @rt_cdr(i64 %t4607)
  %t4609 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t4609)
  %t4610 = and i64 %t4609, -8
  %t4611 = inttoptr i64 %t4610 to ptr
  %t4612 = load i64, ptr %t4611
  %t4613 = inttoptr i64 %t4612 to ptr
  %t4614 = call fastcc i64%t4613(i64 %t4609, i64 1, i64 %t4608, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4615 = icmp ne i64 %t4614, 1
  br i1 %t4615, label %then1586, label %else1587
then1586:
  ret i64 %t4607
else1587:
  %t4616 = call i64 @rt_car(i64 %t4607)
  %t4617 = load i64, ptr @"emit.internal:list->bytevector"
  call void @rt_check_callable(i64 %t4617)
  %t4618 = and i64 %t4617, -8
  %t4619 = inttoptr i64 %t4618 to ptr
  %t4620 = load i64, ptr %t4619
  %t4621 = inttoptr i64 %t4620 to ptr
  %t4622 = call fastcc i64%t4621(i64 %t4617, i64 1, i64 %t4616, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4623 = call i64 @rt_cdr(i64 %t4607)
  %t4624 = call i64 @rt_cons(i64 %t4622, i64 %t4623)
  ret i64 %t4624
else1579:
  %t4625 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t4625)
  %t4626 = and i64 %t4625, -8
  %t4627 = inttoptr i64 %t4626 to ptr
  %t4628 = load i64, ptr %t4627
  %t4629 = inttoptr i64 %t4628 to ptr
  %t4630 = call fastcc i64%t4629(i64 %t4625, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4631 = or i64 %a2, 8
  %t4632 = and i64 %t4631, 7
  %t4633 = icmp eq i64 %t4632, 0
  br i1 %t4633, label %fixfast1588, label %fixslow1589
fixfast1588:
  %t4634 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4635 = extractvalue {i64, i1} %t4634, 0
  %t4636 = extractvalue {i64, i1} %t4634, 1
  br i1 %t4636, label %fixslow1589, label %fixmerge1590
fixslow1589:
  %t4637 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1590
fixmerge1590:
  %t4638 = phi i64 [ %t4635, %fixfast1588 ], [ %t4637, %fixslow1589 ]
  %t4639 = call i64 @rt_substring(i64 %a0, i64 %t4638, i64 %t4630)
  %t4640 = load i64, ptr @"emit.internal:rd-number"
  call void @rt_check_callable(i64 %t4640)
  %t4641 = and i64 %t4640, -8
  %t4642 = inttoptr i64 %t4641 to ptr
  %t4643 = load i64, ptr %t4642
  %t4644 = inttoptr i64 %t4643 to ptr
  %t4645 = call fastcc i64%t4644(i64 %t4640, i64 2, i64 %t4639, i64 80, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4646 = load i64, ptr @"emit.internal:rd-number-reason?"
  call void @rt_check_callable(i64 %t4646)
  %t4647 = and i64 %t4646, -8
  %t4648 = inttoptr i64 %t4647 to ptr
  %t4649 = load i64, ptr %t4648
  %t4650 = inttoptr i64 %t4649 to ptr
  %t4651 = call fastcc i64%t4650(i64 %t4646, i64 1, i64 %t4645, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4652 = icmp ne i64 %t4651, 1
  br i1 %t4652, label %then1591, label %else1592
then1591:
  %t4653 = or i64 %a2, 8
  %t4654 = and i64 %t4653, 7
  %t4655 = icmp eq i64 %t4654, 0
  br i1 %t4655, label %fixfast1593, label %fixslow1594
fixfast1593:
  %t4656 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4657 = extractvalue {i64, i1} %t4656, 0
  %t4658 = extractvalue {i64, i1} %t4656, 1
  br i1 %t4658, label %fixslow1594, label %fixmerge1595
fixslow1594:
  %t4659 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1595
fixmerge1595:
  %t4660 = phi i64 [ %t4657, %fixfast1593 ], [ %t4659, %fixslow1594 ]
  %t4661 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4661)
  %t4662 = and i64 %t4661, -8
  %t4663 = inttoptr i64 %t4662 to ptr
  %t4664 = load i64, ptr %t4663
  %t4665 = inttoptr i64 %t4664 to ptr
  %t4666 = musttail call fastcc i64 %t4665(i64 %t4661, i64 2, i64 %t4645, i64 %t4660, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4666
else1592:
  %t4667 = call i64 @rt_cons(i64 %t4645, i64 %t4630)
  ret i64 %t4667
}

define fastcc i64 @"emit.internal:code:rd-char-name"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4672 = icmp eq i64 %argc, 1
  br i1 %t4672, label %argok1597, label %arityerr1596
arityerr1596:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.233)
  unreachable
argok1597:
  %t4673 = call i64 @rt_make_string(ptr @.str.lit.234, i64 5)
  %t4674 = call i64 @rt_string_eq(i64 %a0, i64 %t4673)
  %t4675 = icmp ne i64 %t4674, 1
  br i1 %t4675, label %then1598, label %else1599
then1598:
  %t4676 = call i64 @rt_integer_to_char(i64 56)
  ret i64 %t4676
else1599:
  %t4677 = call i64 @rt_make_string(ptr @.str.lit.235, i64 9)
  %t4678 = call i64 @rt_string_eq(i64 %a0, i64 %t4677)
  %t4679 = icmp ne i64 %t4678, 1
  br i1 %t4679, label %then1600, label %else1601
then1600:
  %t4680 = call i64 @rt_integer_to_char(i64 64)
  ret i64 %t4680
else1601:
  %t4681 = call i64 @rt_make_string(ptr @.str.lit.236, i64 6)
  %t4682 = call i64 @rt_string_eq(i64 %a0, i64 %t4681)
  %t4683 = icmp ne i64 %t4682, 1
  br i1 %t4683, label %then1602, label %else1603
then1602:
  %t4684 = call i64 @rt_integer_to_char(i64 1016)
  ret i64 %t4684
else1603:
  %t4685 = call i64 @rt_make_string(ptr @.str.lit.237, i64 6)
  %t4686 = call i64 @rt_string_eq(i64 %a0, i64 %t4685)
  %t4687 = icmp ne i64 %t4686, 1
  br i1 %t4687, label %then1604, label %else1605
then1604:
  %t4688 = call i64 @rt_integer_to_char(i64 216)
  ret i64 %t4688
else1605:
  %t4689 = call i64 @rt_make_string(ptr @.str.lit.238, i64 7)
  %t4690 = call i64 @rt_string_eq(i64 %a0, i64 %t4689)
  %t4691 = icmp ne i64 %t4690, 1
  br i1 %t4691, label %then1606, label %else1607
then1606:
  %t4692 = call i64 @rt_integer_to_char(i64 80)
  ret i64 %t4692
else1607:
  %t4693 = call i64 @rt_make_string(ptr @.str.lit.239, i64 4)
  %t4694 = call i64 @rt_string_eq(i64 %a0, i64 %t4693)
  %t4695 = icmp ne i64 %t4694, 1
  br i1 %t4695, label %then1608, label %else1609
then1608:
  %t4696 = call i64 @rt_integer_to_char(i64 0)
  ret i64 %t4696
else1609:
  %t4697 = call i64 @rt_make_string(ptr @.str.lit.240, i64 6)
  %t4698 = call i64 @rt_string_eq(i64 %a0, i64 %t4697)
  %t4699 = icmp ne i64 %t4698, 1
  br i1 %t4699, label %then1610, label %else1611
then1610:
  %t4700 = call i64 @rt_integer_to_char(i64 104)
  ret i64 %t4700
else1611:
  %t4701 = call i64 @rt_make_string(ptr @.str.lit.241, i64 5)
  %t4702 = call i64 @rt_string_eq(i64 %a0, i64 %t4701)
  %t4703 = icmp ne i64 %t4702, 1
  br i1 %t4703, label %then1612, label %else1613
then1612:
  %t4704 = call i64 @rt_integer_to_char(i64 256)
  ret i64 %t4704
else1613:
  %t4705 = call i64 @rt_make_string(ptr @.str.lit.242, i64 3)
  %t4706 = call i64 @rt_string_eq(i64 %a0, i64 %t4705)
  %t4707 = icmp ne i64 %t4706, 1
  br i1 %t4707, label %then1614, label %else1615
then1614:
  %t4708 = call i64 @rt_integer_to_char(i64 72)
  ret i64 %t4708
else1615:
  %t4709 = call i64 @rt_make_string(ptr @.str.lit.243, i64 3)
  %t4710 = call i64 @rt_string_eq(i64 %a0, i64 %t4709)
  %t4711 = icmp ne i64 %t4710, 1
  br i1 %t4711, label %then1616, label %else1617
then1616:
  %t4712 = call i64 @rt_integer_to_char(i64 0)
  ret i64 %t4712
else1617:
  %t4713 = call i64 @rt_make_string(ptr @.str.lit.244, i64 7)
  %t4714 = call i64 @rt_string_eq(i64 %a0, i64 %t4713)
  %t4715 = icmp ne i64 %t4714, 1
  br i1 %t4715, label %then1618, label %else1619
then1618:
  %t4716 = call i64 @rt_integer_to_char(i64 216)
  ret i64 %t4716
else1619:
  %t4717 = call i64 @rt_make_string(ptr @.str.lit.245, i64 3)
  %t4718 = call i64 @rt_string_eq(i64 %a0, i64 %t4717)
  %t4719 = icmp ne i64 %t4718, 1
  br i1 %t4719, label %then1620, label %else1621
then1620:
  %t4720 = call i64 @rt_integer_to_char(i64 216)
  ret i64 %t4720
else1621:
  %t4721 = call i64 @rt_make_string(ptr @.str.lit.246, i64 4)
  %t4722 = call i64 @rt_string_eq(i64 %a0, i64 %t4721)
  %t4723 = icmp ne i64 %t4722, 1
  br i1 %t4723, label %then1622, label %else1623
then1622:
  %t4724 = call i64 @rt_integer_to_char(i64 96)
  ret i64 %t4724
else1623:
  ret i64 1
}

define fastcc i64 @"emit.internal:code_1277"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4729 = icmp eq i64 %argc, 2
  br i1 %t4729, label %argok1625, label %arityerr1624
arityerr1624:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.248)
  unreachable
argok1625:
  %t4730 = and i64 %self, -8
  %t4731 = inttoptr i64 %t4730 to ptr
  %t4732 = getelementptr i64, ptr %t4731, i64 1
  %t4733 = load i64, ptr %t4732
  %t4734 = or i64 %a0, %t4733
  %t4735 = and i64 %t4734, 7
  %t4736 = icmp eq i64 %t4735, 0
  br i1 %t4736, label %fixfast1626, label %fixslow1627
fixfast1626:
  %t4737 = icmp slt i64 %a0, %t4733
  %t4738 = select i1 %t4737, i64 257, i64 1
  br label %fixmerge1628
fixslow1627:
  %t4739 = call i64 @rt_lt(i64 %a0, i64 %t4733)
  br label %fixmerge1628
fixmerge1628:
  %t4740 = phi i64 [ %t4738, %fixfast1626 ], [ %t4739, %fixslow1627 ]
  %t4741 = icmp ne i64 %t4740, 1
  br i1 %t4741, label %then1629, label %else1630
then1629:
  %t4742 = and i64 %self, -8
  %t4743 = inttoptr i64 %t4742 to ptr
  %t4744 = getelementptr i64, ptr %t4743, i64 2
  %t4745 = load i64, ptr %t4744
  %t4746 = call i64 @rt_string_ref(i64 %t4745, i64 %a0)
  %t4747 = load i64, ptr @"emit.internal:rd-hex-digit?"
  call void @rt_check_callable(i64 %t4747)
  %t4748 = and i64 %t4747, -8
  %t4749 = inttoptr i64 %t4748 to ptr
  %t4750 = load i64, ptr %t4749
  %t4751 = inttoptr i64 %t4750 to ptr
  %t4752 = call fastcc i64%t4751(i64 %t4747, i64 1, i64 %t4746, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4753 = icmp ne i64 %t4752, 1
  br i1 %t4753, label %then1631, label %else1632
then1631:
  %t4754 = or i64 %a0, 8
  %t4755 = and i64 %t4754, 7
  %t4756 = icmp eq i64 %t4755, 0
  br i1 %t4756, label %fixfast1633, label %fixslow1634
fixfast1633:
  %t4757 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4758 = extractvalue {i64, i1} %t4757, 0
  %t4759 = extractvalue {i64, i1} %t4757, 1
  br i1 %t4759, label %fixslow1634, label %fixmerge1635
fixslow1634:
  %t4760 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1635
fixmerge1635:
  %t4761 = phi i64 [ %t4758, %fixfast1633 ], [ %t4760, %fixslow1634 ]
  %t4762 = or i64 %a1, 128
  %t4763 = and i64 %t4762, 7
  %t4764 = icmp eq i64 %t4763, 0
  br i1 %t4764, label %fixfast1636, label %fixslow1637
fixfast1636:
  %t4765 = ashr i64 %a1, 3
  %t4766 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t4765, i64 128)
  %t4767 = extractvalue {i64, i1} %t4766, 0
  %t4768 = extractvalue {i64, i1} %t4766, 1
  br i1 %t4768, label %fixslow1637, label %fixmerge1638
fixslow1637:
  %t4769 = call i64 @rt_mul(i64 %a1, i64 128)
  br label %fixmerge1638
fixmerge1638:
  %t4770 = phi i64 [ %t4767, %fixfast1636 ], [ %t4769, %fixslow1637 ]
  %t4771 = load i64, ptr @"emit.internal:rd-hex-digit"
  call void @rt_check_callable(i64 %t4771)
  %t4772 = and i64 %t4771, -8
  %t4773 = inttoptr i64 %t4772 to ptr
  %t4774 = load i64, ptr %t4773
  %t4775 = inttoptr i64 %t4774 to ptr
  %t4776 = call fastcc i64%t4775(i64 %t4771, i64 1, i64 %t4746, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4777 = or i64 %t4770, %t4776
  %t4778 = and i64 %t4777, 7
  %t4779 = icmp eq i64 %t4778, 0
  br i1 %t4779, label %fixfast1639, label %fixslow1640
fixfast1639:
  %t4780 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4770, i64 %t4776)
  %t4781 = extractvalue {i64, i1} %t4780, 0
  %t4782 = extractvalue {i64, i1} %t4780, 1
  br i1 %t4782, label %fixslow1640, label %fixmerge1641
fixslow1640:
  %t4783 = call i64 @rt_add(i64 %t4770, i64 %t4776)
  br label %fixmerge1641
fixmerge1641:
  %t4784 = phi i64 [ %t4781, %fixfast1639 ], [ %t4783, %fixslow1640 ]
  %t4785 = musttail call fastcc i64 @"emit.internal:code_1277"(i64 %self, i64 2, i64 %t4761, i64 %t4784, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4785
else1632:
  ret i64 1
else1630:
  ret i64 %a1
}

define fastcc i64 @"emit.internal:code:rd-char-hex"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4786 = icmp eq i64 %argc, 1
  br i1 %t4786, label %argok1643, label %arityerr1642
arityerr1642:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.250)
  unreachable
argok1643:
  %t4787 = call i64 @rt_string_ref(i64 %a0, i64 0)
  %t4788 = call i64 @rt_char_to_integer(i64 %t4787)
  %t4789 = or i64 %t4788, 960
  %t4790 = and i64 %t4789, 7
  %t4791 = icmp eq i64 %t4790, 0
  br i1 %t4791, label %fixfast1644, label %fixslow1645
fixfast1644:
  %t4792 = icmp eq i64 %t4788, 960
  %t4793 = select i1 %t4792, i64 257, i64 1
  br label %fixmerge1646
fixslow1645:
  %t4794 = call i64 @rt_num_eq(i64 %t4788, i64 960)
  br label %fixmerge1646
fixmerge1646:
  %t4795 = phi i64 [ %t4793, %fixfast1644 ], [ %t4794, %fixslow1645 ]
  %t4796 = icmp ne i64 %t4795, 1
  br i1 %t4796, label %then1647, label %else1648
then1647:
  %t4797 = call i64 @rt_string_length(i64 %a0)
  %t4798 = call ptr @rt_alloc_words(i64 4)
  %t4799 = ptrtoint ptr %t4798 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1277" to i64), ptr %t4798
  %t4800 = or i64 %t4799, 4
  %t4801 = getelementptr i64, ptr %t4798, i64 1
  store i64 %t4797, ptr %t4801
  %t4802 = getelementptr i64, ptr %t4798, i64 2
  store i64 %a0, ptr %t4802
  %t4803 = getelementptr i64, ptr %t4798, i64 3
  store i64 %t4800, ptr %t4803
  %t4804 = musttail call fastcc i64 @"emit.internal:code_1277"(i64 %t4800, i64 2, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4804
else1648:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4809 = icmp eq i64 %argc, 4
  br i1 %t4809, label %argok1650, label %arityerr1649
arityerr1649:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.252)
  unreachable
argok1650:
  %t4810 = or i64 %a2, 8
  %t4811 = and i64 %t4810, 7
  %t4812 = icmp eq i64 %t4811, 0
  br i1 %t4812, label %fixfast1651, label %fixslow1652
fixfast1651:
  %t4813 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t4814 = extractvalue {i64, i1} %t4813, 0
  %t4815 = extractvalue {i64, i1} %t4813, 1
  br i1 %t4815, label %fixslow1652, label %fixmerge1653
fixslow1652:
  %t4816 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1653
fixmerge1653:
  %t4817 = phi i64 [ %t4814, %fixfast1651 ], [ %t4816, %fixslow1652 ]
  %t4818 = or i64 %t4817, 8
  %t4819 = and i64 %t4818, 7
  %t4820 = icmp eq i64 %t4819, 0
  br i1 %t4820, label %fixfast1654, label %fixslow1655
fixfast1654:
  %t4821 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4817, i64 8)
  %t4822 = extractvalue {i64, i1} %t4821, 0
  %t4823 = extractvalue {i64, i1} %t4821, 1
  br i1 %t4823, label %fixslow1655, label %fixmerge1656
fixslow1655:
  %t4824 = call i64 @rt_add(i64 %t4817, i64 8)
  br label %fixmerge1656
fixmerge1656:
  %t4825 = phi i64 [ %t4822, %fixfast1654 ], [ %t4824, %fixslow1655 ]
  %t4826 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t4826)
  %t4827 = and i64 %t4826, -8
  %t4828 = inttoptr i64 %t4827 to ptr
  %t4829 = load i64, ptr %t4828
  %t4830 = inttoptr i64 %t4829 to ptr
  %t4831 = call fastcc i64%t4830(i64 %t4826, i64 3, i64 %a0, i64 %a1, i64 %t4825, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4832 = call i64 @rt_substring(i64 %a0, i64 %t4817, i64 %t4831)
  %t4833 = call i64 @rt_string_length(i64 %t4832)
  %t4834 = or i64 %t4833, 8
  %t4835 = and i64 %t4834, 7
  %t4836 = icmp eq i64 %t4835, 0
  br i1 %t4836, label %fixfast1657, label %fixslow1658
fixfast1657:
  %t4837 = icmp eq i64 %t4833, 8
  %t4838 = select i1 %t4837, i64 257, i64 1
  br label %fixmerge1659
fixslow1658:
  %t4839 = call i64 @rt_num_eq(i64 %t4833, i64 8)
  br label %fixmerge1659
fixmerge1659:
  %t4840 = phi i64 [ %t4838, %fixfast1657 ], [ %t4839, %fixslow1658 ]
  %t4841 = icmp ne i64 %t4840, 1
  br i1 %t4841, label %then1660, label %else1661
then1660:
  %t4842 = call i64 @rt_string_ref(i64 %a0, i64 %t4817)
  %t4843 = call i64 @rt_cons(i64 %t4842, i64 %t4831)
  ret i64 %t4843
else1661:
  %t4844 = load i64, ptr @"emit.internal:rd-fold?"
  call void @rt_check_callable(i64 %t4844)
  %t4845 = and i64 %t4844, -8
  %t4846 = inttoptr i64 %t4845 to ptr
  %t4847 = load i64, ptr %t4846
  %t4848 = inttoptr i64 %t4847 to ptr
  %t4849 = call fastcc i64%t4848(i64 %t4844, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4850 = icmp ne i64 %t4849, 1
  br i1 %t4850, label %then1662, label %else1663
then1662:
  %t4851 = load i64, ptr @"emit.internal:rd-fold-token"
  call void @rt_check_callable(i64 %t4851)
  %t4852 = and i64 %t4851, -8
  %t4853 = inttoptr i64 %t4852 to ptr
  %t4854 = load i64, ptr %t4853
  %t4855 = inttoptr i64 %t4854 to ptr
  %t4856 = call fastcc i64%t4855(i64 %t4851, i64 1, i64 %t4832, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1664
else1663:
  br label %merge1664
merge1664:
  %t4857 = phi i64 [ %t4856, %then1662 ], [ %t4832, %else1663 ]
  %t4858 = load i64, ptr @"emit.internal:rd-char-hex"
  call void @rt_check_callable(i64 %t4858)
  %t4859 = and i64 %t4858, -8
  %t4860 = inttoptr i64 %t4859 to ptr
  %t4861 = load i64, ptr %t4860
  %t4862 = inttoptr i64 %t4861 to ptr
  %t4863 = call fastcc i64%t4862(i64 %t4858, i64 1, i64 %t4857, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4864 = icmp ne i64 %t4863, 1
  br i1 %t4864, label %then1665, label %else1666
then1665:
  %t4865 = call i64 @rt_integer_to_char(i64 %t4863)
  %t4866 = call i64 @rt_cons(i64 %t4865, i64 %t4831)
  ret i64 %t4866
else1666:
  %t4867 = load i64, ptr @"emit.internal:rd-char-name"
  call void @rt_check_callable(i64 %t4867)
  %t4868 = and i64 %t4867, -8
  %t4869 = inttoptr i64 %t4868 to ptr
  %t4870 = load i64, ptr %t4869
  %t4871 = inttoptr i64 %t4870 to ptr
  %t4872 = call fastcc i64%t4871(i64 %t4867, i64 1, i64 %t4857, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4873 = icmp ne i64 %t4872, 1
  br i1 %t4873, label %then1667, label %else1668
then1667:
  %t4874 = call i64 @rt_cons(i64 %t4872, i64 %t4831)
  ret i64 %t4874
else1668:
  %t4875 = call i64 @rt_intern(ptr @.str.sym.253)
  %t4876 = or i64 %a2, 8
  %t4877 = and i64 %t4876, 7
  %t4878 = icmp eq i64 %t4877, 0
  br i1 %t4878, label %fixfast1669, label %fixslow1670
fixfast1669:
  %t4879 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a2, i64 8)
  %t4880 = extractvalue {i64, i1} %t4879, 0
  %t4881 = extractvalue {i64, i1} %t4879, 1
  br i1 %t4881, label %fixslow1670, label %fixmerge1671
fixslow1670:
  %t4882 = call i64 @rt_sub(i64 %a2, i64 8)
  br label %fixmerge1671
fixmerge1671:
  %t4883 = phi i64 [ %t4880, %fixfast1669 ], [ %t4882, %fixslow1670 ]
  %t4884 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t4884)
  %t4885 = and i64 %t4884, -8
  %t4886 = inttoptr i64 %t4885 to ptr
  %t4887 = load i64, ptr %t4886
  %t4888 = inttoptr i64 %t4887 to ptr
  %t4889 = musttail call fastcc i64 %t4888(i64 %t4884, i64 2, i64 %t4875, i64 %t4883, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4889
}

define fastcc i64 @"emit.internal:code_1314"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4894 = icmp eq i64 %argc, 2
  br i1 %t4894, label %argok1673, label %arityerr1672
arityerr1672:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.255)
  unreachable
argok1673:
  %t4895 = and i64 %self, -8
  %t4896 = inttoptr i64 %t4895 to ptr
  %t4897 = getelementptr i64, ptr %t4896, i64 1
  %t4898 = load i64, ptr %t4897
  %t4899 = or i64 %a0, %t4898
  %t4900 = and i64 %t4899, 7
  %t4901 = icmp eq i64 %t4900, 0
  br i1 %t4901, label %fixfast1674, label %fixslow1675
fixfast1674:
  %t4902 = icmp slt i64 %a0, %t4898
  %t4903 = select i1 %t4902, i64 257, i64 1
  br label %fixmerge1676
fixslow1675:
  %t4904 = call i64 @rt_lt(i64 %a0, i64 %t4898)
  br label %fixmerge1676
fixmerge1676:
  %t4905 = phi i64 [ %t4903, %fixfast1674 ], [ %t4904, %fixslow1675 ]
  %t4906 = icmp ne i64 %t4905, 1
  br i1 %t4906, label %then1677, label %else1678
then1677:
  %t4907 = and i64 %self, -8
  %t4908 = inttoptr i64 %t4907 to ptr
  %t4909 = getelementptr i64, ptr %t4908, i64 2
  %t4910 = load i64, ptr %t4909
  %t4911 = call i64 @rt_string_ref(i64 %t4910, i64 %a0)
  %t4912 = call i64 @rt_char_to_integer(i64 %t4911)
  %t4913 = or i64 %t4912, 992
  %t4914 = and i64 %t4913, 7
  %t4915 = icmp eq i64 %t4914, 0
  br i1 %t4915, label %fixfast1679, label %fixslow1680
fixfast1679:
  %t4916 = icmp eq i64 %t4912, 992
  %t4917 = select i1 %t4916, i64 257, i64 1
  br label %fixmerge1681
fixslow1680:
  %t4918 = call i64 @rt_num_eq(i64 %t4912, i64 992)
  br label %fixmerge1681
fixmerge1681:
  %t4919 = phi i64 [ %t4917, %fixfast1679 ], [ %t4918, %fixslow1680 ]
  %t4920 = icmp ne i64 %t4919, 1
  br i1 %t4920, label %then1682, label %else1683
then1682:
  %t4921 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t4921)
  %t4922 = and i64 %t4921, -8
  %t4923 = inttoptr i64 %t4922 to ptr
  %t4924 = load i64, ptr %t4923
  %t4925 = inttoptr i64 %t4924 to ptr
  %t4926 = call fastcc i64%t4925(i64 %t4921, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4927 = call i64 @rt_list_to_string(i64 %t4926)
  %t4928 = call i64 @rt_string_to_symbol(i64 %t4927)
  %t4929 = or i64 %a0, 8
  %t4930 = and i64 %t4929, 7
  %t4931 = icmp eq i64 %t4930, 0
  br i1 %t4931, label %fixfast1684, label %fixslow1685
fixfast1684:
  %t4932 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4933 = extractvalue {i64, i1} %t4932, 0
  %t4934 = extractvalue {i64, i1} %t4932, 1
  br i1 %t4934, label %fixslow1685, label %fixmerge1686
fixslow1685:
  %t4935 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1686
fixmerge1686:
  %t4936 = phi i64 [ %t4933, %fixfast1684 ], [ %t4935, %fixslow1685 ]
  %t4937 = call i64 @rt_cons(i64 %t4928, i64 %t4936)
  ret i64 %t4937
else1683:
  %t4938 = or i64 %t4912, 736
  %t4939 = and i64 %t4938, 7
  %t4940 = icmp eq i64 %t4939, 0
  br i1 %t4940, label %fixfast1687, label %fixslow1688
fixfast1687:
  %t4941 = icmp eq i64 %t4912, 736
  %t4942 = select i1 %t4941, i64 257, i64 1
  br label %fixmerge1689
fixslow1688:
  %t4943 = call i64 @rt_num_eq(i64 %t4912, i64 736)
  br label %fixmerge1689
fixmerge1689:
  %t4944 = phi i64 [ %t4942, %fixfast1687 ], [ %t4943, %fixslow1688 ]
  %t4945 = icmp ne i64 %t4944, 1
  br i1 %t4945, label %then1690, label %else1691
then1690:
  %t4946 = or i64 %a0, 8
  %t4947 = and i64 %t4946, 7
  %t4948 = icmp eq i64 %t4947, 0
  br i1 %t4948, label %fixfast1693, label %fixslow1694
fixfast1693:
  %t4949 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4950 = extractvalue {i64, i1} %t4949, 0
  %t4951 = extractvalue {i64, i1} %t4949, 1
  br i1 %t4951, label %fixslow1694, label %fixmerge1695
fixslow1694:
  %t4952 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1695
fixmerge1695:
  %t4953 = phi i64 [ %t4950, %fixfast1693 ], [ %t4952, %fixslow1694 ]
  %t4954 = and i64 %self, -8
  %t4955 = inttoptr i64 %t4954 to ptr
  %t4956 = getelementptr i64, ptr %t4955, i64 1
  %t4957 = load i64, ptr %t4956
  %t4958 = or i64 %t4953, %t4957
  %t4959 = and i64 %t4958, 7
  %t4960 = icmp eq i64 %t4959, 0
  br i1 %t4960, label %fixfast1696, label %fixslow1697
fixfast1696:
  %t4961 = icmp slt i64 %t4953, %t4957
  %t4962 = select i1 %t4961, i64 257, i64 1
  br label %fixmerge1698
fixslow1697:
  %t4963 = call i64 @rt_lt(i64 %t4953, i64 %t4957)
  br label %fixmerge1698
fixmerge1698:
  %t4964 = phi i64 [ %t4962, %fixfast1696 ], [ %t4963, %fixslow1697 ]
  br label %merge1692
else1691:
  br label %merge1692
merge1692:
  %t4965 = phi i64 [ %t4964, %fixmerge1698 ], [ 1, %else1691 ]
  %t4966 = icmp ne i64 %t4965, 1
  br i1 %t4966, label %then1699, label %else1700
then1699:
  %t4967 = and i64 %self, -8
  %t4968 = inttoptr i64 %t4967 to ptr
  %t4969 = getelementptr i64, ptr %t4968, i64 2
  %t4970 = load i64, ptr %t4969
  %t4971 = or i64 %a0, 8
  %t4972 = and i64 %t4971, 7
  %t4973 = icmp eq i64 %t4972, 0
  br i1 %t4973, label %fixfast1701, label %fixslow1702
fixfast1701:
  %t4974 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4975 = extractvalue {i64, i1} %t4974, 0
  %t4976 = extractvalue {i64, i1} %t4974, 1
  br i1 %t4976, label %fixslow1702, label %fixmerge1703
fixslow1702:
  %t4977 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1703
fixmerge1703:
  %t4978 = phi i64 [ %t4975, %fixfast1701 ], [ %t4977, %fixslow1702 ]
  %t4979 = call i64 @rt_string_ref(i64 %t4970, i64 %t4978)
  %t4980 = call i64 @rt_char_to_integer(i64 %t4979)
  %t4981 = or i64 %t4980, 960
  %t4982 = and i64 %t4981, 7
  %t4983 = icmp eq i64 %t4982, 0
  br i1 %t4983, label %fixfast1704, label %fixslow1705
fixfast1704:
  %t4984 = icmp eq i64 %t4980, 960
  %t4985 = select i1 %t4984, i64 257, i64 1
  br label %fixmerge1706
fixslow1705:
  %t4986 = call i64 @rt_num_eq(i64 %t4980, i64 960)
  br label %fixmerge1706
fixmerge1706:
  %t4987 = phi i64 [ %t4985, %fixfast1704 ], [ %t4986, %fixslow1705 ]
  %t4988 = icmp ne i64 %t4987, 1
  br i1 %t4988, label %then1707, label %else1708
then1707:
  %t4989 = and i64 %self, -8
  %t4990 = inttoptr i64 %t4989 to ptr
  %t4991 = getelementptr i64, ptr %t4990, i64 2
  %t4992 = load i64, ptr %t4991
  %t4993 = and i64 %self, -8
  %t4994 = inttoptr i64 %t4993 to ptr
  %t4995 = getelementptr i64, ptr %t4994, i64 1
  %t4996 = load i64, ptr %t4995
  %t4997 = or i64 %a0, 16
  %t4998 = and i64 %t4997, 7
  %t4999 = icmp eq i64 %t4998, 0
  br i1 %t4999, label %fixfast1709, label %fixslow1710
fixfast1709:
  %t5000 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 16)
  %t5001 = extractvalue {i64, i1} %t5000, 0
  %t5002 = extractvalue {i64, i1} %t5000, 1
  br i1 %t5002, label %fixslow1710, label %fixmerge1711
fixslow1710:
  %t5003 = call i64 @rt_add(i64 %a0, i64 16)
  br label %fixmerge1711
fixmerge1711:
  %t5004 = phi i64 [ %t5001, %fixfast1709 ], [ %t5003, %fixslow1710 ]
  %t5005 = load i64, ptr @"emit.internal:rd-hex"
  call void @rt_check_callable(i64 %t5005)
  %t5006 = and i64 %t5005, -8
  %t5007 = inttoptr i64 %t5006 to ptr
  %t5008 = load i64, ptr %t5007
  %t5009 = inttoptr i64 %t5008 to ptr
  %t5010 = call fastcc i64%t5009(i64 %t5005, i64 4, i64 %t4992, i64 %t4996, i64 %t5004, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5011 = call i64 @rt_cdr(i64 %t5010)
  %t5012 = call i64 @rt_car(i64 %t5010)
  %t5013 = call i64 @rt_integer_to_char(i64 %t5012)
  %t5014 = call i64 @rt_cons(i64 %t5013, i64 %a1)
  %t5015 = musttail call fastcc i64 @"emit.internal:code_1314"(i64 %self, i64 2, i64 %t5011, i64 %t5014, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5015
else1708:
  %t5016 = or i64 %a0, 16
  %t5017 = and i64 %t5016, 7
  %t5018 = icmp eq i64 %t5017, 0
  br i1 %t5018, label %fixfast1712, label %fixslow1713
fixfast1712:
  %t5019 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 16)
  %t5020 = extractvalue {i64, i1} %t5019, 0
  %t5021 = extractvalue {i64, i1} %t5019, 1
  br i1 %t5021, label %fixslow1713, label %fixmerge1714
fixslow1713:
  %t5022 = call i64 @rt_add(i64 %a0, i64 16)
  br label %fixmerge1714
fixmerge1714:
  %t5023 = phi i64 [ %t5020, %fixfast1712 ], [ %t5022, %fixslow1713 ]
  %t5024 = load i64, ptr @"emit.internal:rd-str-esc"
  call void @rt_check_callable(i64 %t5024)
  %t5025 = and i64 %t5024, -8
  %t5026 = inttoptr i64 %t5025 to ptr
  %t5027 = load i64, ptr %t5026
  %t5028 = inttoptr i64 %t5027 to ptr
  %t5029 = call fastcc i64%t5028(i64 %t5024, i64 1, i64 %t4979, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5030 = call i64 @rt_cons(i64 %t5029, i64 %a1)
  %t5031 = musttail call fastcc i64 @"emit.internal:code_1314"(i64 %self, i64 2, i64 %t5023, i64 %t5030, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5031
else1700:
  %t5032 = or i64 %a0, 8
  %t5033 = and i64 %t5032, 7
  %t5034 = icmp eq i64 %t5033, 0
  br i1 %t5034, label %fixfast1715, label %fixslow1716
fixfast1715:
  %t5035 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5036 = extractvalue {i64, i1} %t5035, 0
  %t5037 = extractvalue {i64, i1} %t5035, 1
  br i1 %t5037, label %fixslow1716, label %fixmerge1717
fixslow1716:
  %t5038 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1717
fixmerge1717:
  %t5039 = phi i64 [ %t5036, %fixfast1715 ], [ %t5038, %fixslow1716 ]
  %t5040 = call i64 @rt_cons(i64 %t4911, i64 %a1)
  %t5041 = musttail call fastcc i64 @"emit.internal:code_1314"(i64 %self, i64 2, i64 %t5039, i64 %t5040, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5041
else1678:
  %t5042 = call i64 @rt_intern(ptr @.str.sym.256)
  %t5043 = and i64 %self, -8
  %t5044 = inttoptr i64 %t5043 to ptr
  %t5045 = getelementptr i64, ptr %t5044, i64 4
  %t5046 = load i64, ptr %t5045
  %t5047 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5047)
  %t5048 = and i64 %t5047, -8
  %t5049 = inttoptr i64 %t5048 to ptr
  %t5050 = load i64, ptr %t5049
  %t5051 = inttoptr i64 %t5050 to ptr
  %t5052 = musttail call fastcc i64 %t5051(i64 %t5047, i64 2, i64 %t5042, i64 %t5046, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5052
}

define fastcc i64 @"emit.internal:code:rd-bar"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5053 = icmp eq i64 %argc, 4
  br i1 %t5053, label %argok1719, label %arityerr1718
arityerr1718:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.258)
  unreachable
argok1719:
  %t5054 = call ptr @rt_alloc_words(i64 5)
  %t5055 = ptrtoint ptr %t5054 to i64
  store i64 ptrtoint (ptr @"emit.internal:code_1314" to i64), ptr %t5054
  %t5056 = or i64 %t5055, 4
  %t5057 = getelementptr i64, ptr %t5054, i64 1
  store i64 %a1, ptr %t5057
  %t5058 = getelementptr i64, ptr %t5054, i64 2
  store i64 %a0, ptr %t5058
  %t5059 = getelementptr i64, ptr %t5054, i64 3
  store i64 %t5056, ptr %t5059
  %t5060 = getelementptr i64, ptr %t5054, i64 4
  store i64 %a3, ptr %t5060
  %t5061 = musttail call fastcc i64 @"emit.internal:code_1314"(i64 %t5056, i64 2, i64 %a2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5061
}

define fastcc i64 @"emit.internal:code:rd-quote"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5066 = icmp eq i64 %argc, 4
  br i1 %t5066, label %argok1721, label %arityerr1720
arityerr1720:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.260)
  unreachable
argok1721:
  %t5067 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5067)
  %t5068 = and i64 %t5067, -8
  %t5069 = inttoptr i64 %t5068 to ptr
  %t5070 = load i64, ptr %t5069
  %t5071 = inttoptr i64 %t5070 to ptr
  %t5072 = call fastcc i64%t5071(i64 %t5067, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5073 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5073)
  %t5074 = and i64 %t5073, -8
  %t5075 = inttoptr i64 %t5074 to ptr
  %t5076 = load i64, ptr %t5075
  %t5077 = inttoptr i64 %t5076 to ptr
  %t5078 = call fastcc i64%t5077(i64 %t5073, i64 4, i64 %a0, i64 %a1, i64 %t5072, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5079 = call i64 @rt_cdr(i64 %t5078)
  %t5080 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5080)
  %t5081 = and i64 %t5080, -8
  %t5082 = inttoptr i64 %t5081 to ptr
  %t5083 = load i64, ptr %t5082
  %t5084 = inttoptr i64 %t5083 to ptr
  %t5085 = call fastcc i64%t5084(i64 %t5080, i64 1, i64 %t5079, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5086 = icmp ne i64 %t5085, 1
  br i1 %t5086, label %then1722, label %else1723
then1722:
  ret i64 %t5078
else1723:
  %t5087 = call i64 @rt_intern(ptr @.str.sym.261)
  %t5088 = call i64 @rt_car(i64 %t5078)
  %t5089 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5089)
  %t5090 = and i64 %t5089, -8
  %t5091 = inttoptr i64 %t5090 to ptr
  %t5092 = load i64, ptr %t5091
  %t5093 = inttoptr i64 %t5092 to ptr
  %t5094 = call fastcc i64%t5093(i64 %t5089, i64 2, i64 %t5087, i64 %t5088, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5095 = call i64 @rt_cdr(i64 %t5078)
  %t5096 = call i64 @rt_cons(i64 %t5094, i64 %t5095)
  ret i64 %t5096
}

define fastcc i64 @"emit.internal:code:rd-quasi"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5101 = icmp eq i64 %argc, 4
  br i1 %t5101, label %argok1725, label %arityerr1724
arityerr1724:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.263)
  unreachable
argok1725:
  %t5102 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5102)
  %t5103 = and i64 %t5102, -8
  %t5104 = inttoptr i64 %t5103 to ptr
  %t5105 = load i64, ptr %t5104
  %t5106 = inttoptr i64 %t5105 to ptr
  %t5107 = call fastcc i64%t5106(i64 %t5102, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5108 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5108)
  %t5109 = and i64 %t5108, -8
  %t5110 = inttoptr i64 %t5109 to ptr
  %t5111 = load i64, ptr %t5110
  %t5112 = inttoptr i64 %t5111 to ptr
  %t5113 = call fastcc i64%t5112(i64 %t5108, i64 4, i64 %a0, i64 %a1, i64 %t5107, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5114 = call i64 @rt_cdr(i64 %t5113)
  %t5115 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5115)
  %t5116 = and i64 %t5115, -8
  %t5117 = inttoptr i64 %t5116 to ptr
  %t5118 = load i64, ptr %t5117
  %t5119 = inttoptr i64 %t5118 to ptr
  %t5120 = call fastcc i64%t5119(i64 %t5115, i64 1, i64 %t5114, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5121 = icmp ne i64 %t5120, 1
  br i1 %t5121, label %then1726, label %else1727
then1726:
  ret i64 %t5113
else1727:
  %t5122 = call i64 @rt_intern(ptr @.str.sym.264)
  %t5123 = call i64 @rt_car(i64 %t5113)
  %t5124 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5124)
  %t5125 = and i64 %t5124, -8
  %t5126 = inttoptr i64 %t5125 to ptr
  %t5127 = load i64, ptr %t5126
  %t5128 = inttoptr i64 %t5127 to ptr
  %t5129 = call fastcc i64%t5128(i64 %t5124, i64 2, i64 %t5122, i64 %t5123, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5130 = call i64 @rt_cdr(i64 %t5113)
  %t5131 = call i64 @rt_cons(i64 %t5129, i64 %t5130)
  ret i64 %t5131
}

define fastcc i64 @"emit.internal:code:rd-unquote"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5136 = icmp eq i64 %argc, 4
  br i1 %t5136, label %argok1729, label %arityerr1728
arityerr1728:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.266)
  unreachable
argok1729:
  %t5137 = or i64 %a2, %a1
  %t5138 = and i64 %t5137, 7
  %t5139 = icmp eq i64 %t5138, 0
  br i1 %t5139, label %fixfast1730, label %fixslow1731
fixfast1730:
  %t5140 = icmp slt i64 %a2, %a1
  %t5141 = select i1 %t5140, i64 257, i64 1
  br label %fixmerge1732
fixslow1731:
  %t5142 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1732
fixmerge1732:
  %t5143 = phi i64 [ %t5141, %fixfast1730 ], [ %t5142, %fixslow1731 ]
  %t5144 = icmp ne i64 %t5143, 1
  br i1 %t5144, label %then1733, label %else1734
then1733:
  %t5145 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t5146 = call i64 @rt_char_to_integer(i64 %t5145)
  %t5147 = or i64 %t5146, 512
  %t5148 = and i64 %t5147, 7
  %t5149 = icmp eq i64 %t5148, 0
  br i1 %t5149, label %fixfast1736, label %fixslow1737
fixfast1736:
  %t5150 = icmp eq i64 %t5146, 512
  %t5151 = select i1 %t5150, i64 257, i64 1
  br label %fixmerge1738
fixslow1737:
  %t5152 = call i64 @rt_num_eq(i64 %t5146, i64 512)
  br label %fixmerge1738
fixmerge1738:
  %t5153 = phi i64 [ %t5151, %fixfast1736 ], [ %t5152, %fixslow1737 ]
  br label %merge1735
else1734:
  br label %merge1735
merge1735:
  %t5154 = phi i64 [ %t5153, %fixmerge1738 ], [ 1, %else1734 ]
  %t5155 = icmp ne i64 %t5154, 1
  br i1 %t5155, label %then1739, label %else1740
then1739:
  %t5156 = or i64 %a2, 8
  %t5157 = and i64 %t5156, 7
  %t5158 = icmp eq i64 %t5157, 0
  br i1 %t5158, label %fixfast1741, label %fixslow1742
fixfast1741:
  %t5159 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5160 = extractvalue {i64, i1} %t5159, 0
  %t5161 = extractvalue {i64, i1} %t5159, 1
  br i1 %t5161, label %fixslow1742, label %fixmerge1743
fixslow1742:
  %t5162 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1743
fixmerge1743:
  %t5163 = phi i64 [ %t5160, %fixfast1741 ], [ %t5162, %fixslow1742 ]
  %t5164 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5164)
  %t5165 = and i64 %t5164, -8
  %t5166 = inttoptr i64 %t5165 to ptr
  %t5167 = load i64, ptr %t5166
  %t5168 = inttoptr i64 %t5167 to ptr
  %t5169 = call fastcc i64%t5168(i64 %t5164, i64 4, i64 %a0, i64 %a1, i64 %t5163, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5170 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5170)
  %t5171 = and i64 %t5170, -8
  %t5172 = inttoptr i64 %t5171 to ptr
  %t5173 = load i64, ptr %t5172
  %t5174 = inttoptr i64 %t5173 to ptr
  %t5175 = call fastcc i64%t5174(i64 %t5170, i64 4, i64 %a0, i64 %a1, i64 %t5169, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5176 = call i64 @rt_cdr(i64 %t5175)
  %t5177 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5177)
  %t5178 = and i64 %t5177, -8
  %t5179 = inttoptr i64 %t5178 to ptr
  %t5180 = load i64, ptr %t5179
  %t5181 = inttoptr i64 %t5180 to ptr
  %t5182 = call fastcc i64%t5181(i64 %t5177, i64 1, i64 %t5176, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5183 = icmp ne i64 %t5182, 1
  br i1 %t5183, label %then1744, label %else1745
then1744:
  ret i64 %t5175
else1745:
  %t5184 = call i64 @rt_intern(ptr @.str.sym.267)
  %t5185 = call i64 @rt_car(i64 %t5175)
  %t5186 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5186)
  %t5187 = and i64 %t5186, -8
  %t5188 = inttoptr i64 %t5187 to ptr
  %t5189 = load i64, ptr %t5188
  %t5190 = inttoptr i64 %t5189 to ptr
  %t5191 = call fastcc i64%t5190(i64 %t5186, i64 2, i64 %t5184, i64 %t5185, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5192 = call i64 @rt_cdr(i64 %t5175)
  %t5193 = call i64 @rt_cons(i64 %t5191, i64 %t5192)
  ret i64 %t5193
else1740:
  %t5194 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5194)
  %t5195 = and i64 %t5194, -8
  %t5196 = inttoptr i64 %t5195 to ptr
  %t5197 = load i64, ptr %t5196
  %t5198 = inttoptr i64 %t5197 to ptr
  %t5199 = call fastcc i64%t5198(i64 %t5194, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5200 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5200)
  %t5201 = and i64 %t5200, -8
  %t5202 = inttoptr i64 %t5201 to ptr
  %t5203 = load i64, ptr %t5202
  %t5204 = inttoptr i64 %t5203 to ptr
  %t5205 = call fastcc i64%t5204(i64 %t5200, i64 4, i64 %a0, i64 %a1, i64 %t5199, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5206 = call i64 @rt_cdr(i64 %t5205)
  %t5207 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5207)
  %t5208 = and i64 %t5207, -8
  %t5209 = inttoptr i64 %t5208 to ptr
  %t5210 = load i64, ptr %t5209
  %t5211 = inttoptr i64 %t5210 to ptr
  %t5212 = call fastcc i64%t5211(i64 %t5207, i64 1, i64 %t5206, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5213 = icmp ne i64 %t5212, 1
  br i1 %t5213, label %then1746, label %else1747
then1746:
  ret i64 %t5205
else1747:
  %t5214 = call i64 @rt_intern(ptr @.str.sym.268)
  %t5215 = call i64 @rt_car(i64 %t5205)
  %t5216 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5216)
  %t5217 = and i64 %t5216, -8
  %t5218 = inttoptr i64 %t5217 to ptr
  %t5219 = load i64, ptr %t5218
  %t5220 = inttoptr i64 %t5219 to ptr
  %t5221 = call fastcc i64%t5220(i64 %t5216, i64 2, i64 %t5214, i64 %t5215, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5222 = call i64 @rt_cdr(i64 %t5205)
  %t5223 = call i64 @rt_cons(i64 %t5221, i64 %t5222)
  ret i64 %t5223
}

define fastcc i64 @"emit.internal:code:rd-dot?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5228 = icmp eq i64 %argc, 3
  br i1 %t5228, label %argok1749, label %arityerr1748
arityerr1748:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.270)
  unreachable
argok1749:
  %t5229 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t5230 = call i64 @rt_char_to_integer(i64 %t5229)
  %t5231 = or i64 %t5230, 368
  %t5232 = and i64 %t5231, 7
  %t5233 = icmp eq i64 %t5232, 0
  br i1 %t5233, label %fixfast1750, label %fixslow1751
fixfast1750:
  %t5234 = icmp eq i64 %t5230, 368
  %t5235 = select i1 %t5234, i64 257, i64 1
  br label %fixmerge1752
fixslow1751:
  %t5236 = call i64 @rt_num_eq(i64 %t5230, i64 368)
  br label %fixmerge1752
fixmerge1752:
  %t5237 = phi i64 [ %t5235, %fixfast1750 ], [ %t5236, %fixslow1751 ]
  %t5238 = icmp ne i64 %t5237, 1
  br i1 %t5238, label %then1753, label %else1754
then1753:
  %t5239 = or i64 %a2, 8
  %t5240 = and i64 %t5239, 7
  %t5241 = icmp eq i64 %t5240, 0
  br i1 %t5241, label %fixfast1755, label %fixslow1756
fixfast1755:
  %t5242 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5243 = extractvalue {i64, i1} %t5242, 0
  %t5244 = extractvalue {i64, i1} %t5242, 1
  br i1 %t5244, label %fixslow1756, label %fixmerge1757
fixslow1756:
  %t5245 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1757
fixmerge1757:
  %t5246 = phi i64 [ %t5243, %fixfast1755 ], [ %t5245, %fixslow1756 ]
  %t5247 = load i64, ptr @"emit.internal:rd-token-end"
  call void @rt_check_callable(i64 %t5247)
  %t5248 = and i64 %t5247, -8
  %t5249 = inttoptr i64 %t5248 to ptr
  %t5250 = load i64, ptr %t5249
  %t5251 = inttoptr i64 %t5250 to ptr
  %t5252 = call fastcc i64%t5251(i64 %t5247, i64 3, i64 %a0, i64 %a1, i64 %t5246, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5253 = or i64 %a2, 8
  %t5254 = and i64 %t5253, 7
  %t5255 = icmp eq i64 %t5254, 0
  br i1 %t5255, label %fixfast1758, label %fixslow1759
fixfast1758:
  %t5256 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5257 = extractvalue {i64, i1} %t5256, 0
  %t5258 = extractvalue {i64, i1} %t5256, 1
  br i1 %t5258, label %fixslow1759, label %fixmerge1760
fixslow1759:
  %t5259 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1760
fixmerge1760:
  %t5260 = phi i64 [ %t5257, %fixfast1758 ], [ %t5259, %fixslow1759 ]
  %t5261 = or i64 %t5252, %t5260
  %t5262 = and i64 %t5261, 7
  %t5263 = icmp eq i64 %t5262, 0
  br i1 %t5263, label %fixfast1761, label %fixslow1762
fixfast1761:
  %t5264 = icmp eq i64 %t5252, %t5260
  %t5265 = select i1 %t5264, i64 257, i64 1
  br label %fixmerge1763
fixslow1762:
  %t5266 = call i64 @rt_num_eq(i64 %t5252, i64 %t5260)
  br label %fixmerge1763
fixmerge1763:
  %t5267 = phi i64 [ %t5265, %fixfast1761 ], [ %t5266, %fixslow1762 ]
  ret i64 %t5267
else1754:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-append-reverse"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5272 = icmp eq i64 %argc, 2
  br i1 %t5272, label %argok1765, label %arityerr1764
arityerr1764:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.272)
  unreachable
argok1765:
  %t5273 = call i64 @rt_null_p(i64 %a0)
  %t5274 = icmp ne i64 %t5273, 1
  br i1 %t5274, label %then1766, label %else1767
then1766:
  ret i64 %a1
else1767:
  %t5275 = call i64 @rt_cdr(i64 %a0)
  %t5276 = call i64 @rt_car(i64 %a0)
  %t5277 = call i64 @rt_cons(i64 %t5276, i64 %a1)
  %t5278 = load i64, ptr @"emit.internal:rd-append-reverse"
  call void @rt_check_callable(i64 %t5278)
  %t5279 = and i64 %t5278, -8
  %t5280 = inttoptr i64 %t5279 to ptr
  %t5281 = load i64, ptr %t5280
  %t5282 = inttoptr i64 %t5281 to ptr
  %t5283 = musttail call fastcc i64 %t5282(i64 %t5278, i64 2, i64 %t5275, i64 %t5277, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5283
}

define fastcc i64 @"emit.internal:code:rd-datum-comment?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5288 = icmp eq i64 %argc, 3
  br i1 %t5288, label %argok1769, label %arityerr1768
arityerr1768:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.274)
  unreachable
argok1769:
  %t5289 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t5290 = call i64 @rt_char_to_integer(i64 %t5289)
  %t5291 = or i64 %t5290, 280
  %t5292 = and i64 %t5291, 7
  %t5293 = icmp eq i64 %t5292, 0
  br i1 %t5293, label %fixfast1770, label %fixslow1771
fixfast1770:
  %t5294 = icmp eq i64 %t5290, 280
  %t5295 = select i1 %t5294, i64 257, i64 1
  br label %fixmerge1772
fixslow1771:
  %t5296 = call i64 @rt_num_eq(i64 %t5290, i64 280)
  br label %fixmerge1772
fixmerge1772:
  %t5297 = phi i64 [ %t5295, %fixfast1770 ], [ %t5296, %fixslow1771 ]
  %t5298 = icmp ne i64 %t5297, 1
  br i1 %t5298, label %then1773, label %else1774
then1773:
  %t5299 = or i64 %a2, 8
  %t5300 = and i64 %t5299, 7
  %t5301 = icmp eq i64 %t5300, 0
  br i1 %t5301, label %fixfast1775, label %fixslow1776
fixfast1775:
  %t5302 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5303 = extractvalue {i64, i1} %t5302, 0
  %t5304 = extractvalue {i64, i1} %t5302, 1
  br i1 %t5304, label %fixslow1776, label %fixmerge1777
fixslow1776:
  %t5305 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1777
fixmerge1777:
  %t5306 = phi i64 [ %t5303, %fixfast1775 ], [ %t5305, %fixslow1776 ]
  %t5307 = or i64 %t5306, %a1
  %t5308 = and i64 %t5307, 7
  %t5309 = icmp eq i64 %t5308, 0
  br i1 %t5309, label %fixfast1778, label %fixslow1779
fixfast1778:
  %t5310 = icmp slt i64 %t5306, %a1
  %t5311 = select i1 %t5310, i64 257, i64 1
  br label %fixmerge1780
fixslow1779:
  %t5312 = call i64 @rt_lt(i64 %t5306, i64 %a1)
  br label %fixmerge1780
fixmerge1780:
  %t5313 = phi i64 [ %t5311, %fixfast1778 ], [ %t5312, %fixslow1779 ]
  %t5314 = icmp ne i64 %t5313, 1
  br i1 %t5314, label %then1781, label %else1782
then1781:
  %t5315 = or i64 %a2, 8
  %t5316 = and i64 %t5315, 7
  %t5317 = icmp eq i64 %t5316, 0
  br i1 %t5317, label %fixfast1783, label %fixslow1784
fixfast1783:
  %t5318 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5319 = extractvalue {i64, i1} %t5318, 0
  %t5320 = extractvalue {i64, i1} %t5318, 1
  br i1 %t5320, label %fixslow1784, label %fixmerge1785
fixslow1784:
  %t5321 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1785
fixmerge1785:
  %t5322 = phi i64 [ %t5319, %fixfast1783 ], [ %t5321, %fixslow1784 ]
  %t5323 = call i64 @rt_string_ref(i64 %a0, i64 %t5322)
  %t5324 = call i64 @rt_char_to_integer(i64 %t5323)
  %t5325 = or i64 %t5324, 472
  %t5326 = and i64 %t5325, 7
  %t5327 = icmp eq i64 %t5326, 0
  br i1 %t5327, label %fixfast1786, label %fixslow1787
fixfast1786:
  %t5328 = icmp eq i64 %t5324, 472
  %t5329 = select i1 %t5328, i64 257, i64 1
  br label %fixmerge1788
fixslow1787:
  %t5330 = call i64 @rt_num_eq(i64 %t5324, i64 472)
  br label %fixmerge1788
fixmerge1788:
  %t5331 = phi i64 [ %t5329, %fixfast1786 ], [ %t5330, %fixslow1787 ]
  ret i64 %t5331
else1782:
  ret i64 1
else1774:
  ret i64 1
}

define fastcc i64 @"emit.internal:code:rd-list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5336 = icmp eq i64 %argc, 6
  br i1 %t5336, label %argok1790, label %arityerr1789
arityerr1789:
  call void @rt_arity_error(i64 6, i64 %argc, ptr @.proc.276)
  unreachable
argok1790:
  %t5337 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5337)
  %t5338 = and i64 %t5337, -8
  %t5339 = inttoptr i64 %t5338 to ptr
  %t5340 = load i64, ptr %t5339
  %t5341 = inttoptr i64 %t5340 to ptr
  %t5342 = call fastcc i64%t5341(i64 %t5337, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a4, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5343 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5343)
  %t5344 = and i64 %t5343, -8
  %t5345 = inttoptr i64 %t5344 to ptr
  %t5346 = load i64, ptr %t5345
  %t5347 = inttoptr i64 %t5346 to ptr
  %t5348 = call fastcc i64%t5347(i64 %t5343, i64 1, i64 %t5342, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5349 = icmp ne i64 %t5348, 1
  br i1 %t5349, label %then1791, label %else1792
then1791:
  %t5350 = call i64 @rt_intern(ptr @.str.sym.277)
  %t5351 = call i64 @rt_cons(i64 %t5350, i64 %t5342)
  ret i64 %t5351
else1792:
  %t5352 = or i64 %t5342, %a1
  %t5353 = and i64 %t5352, 7
  %t5354 = icmp eq i64 %t5353, 0
  br i1 %t5354, label %fixfast1793, label %fixslow1794
fixfast1793:
  %t5355 = icmp slt i64 %t5342, %a1
  %t5356 = select i1 %t5355, i64 257, i64 1
  br label %fixmerge1795
fixslow1794:
  %t5357 = call i64 @rt_lt(i64 %t5342, i64 %a1)
  br label %fixmerge1795
fixmerge1795:
  %t5358 = phi i64 [ %t5356, %fixfast1793 ], [ %t5357, %fixslow1794 ]
  %t5359 = icmp ne i64 %t5358, 1
  br i1 %t5359, label %then1796, label %else1797
then1796:
  %t5360 = call i64 @rt_string_ref(i64 %a0, i64 %t5342)
  %t5361 = call i64 @rt_char_to_integer(i64 %t5360)
  %t5362 = or i64 %t5361, 328
  %t5363 = and i64 %t5362, 7
  %t5364 = icmp eq i64 %t5363, 0
  br i1 %t5364, label %fixfast1798, label %fixslow1799
fixfast1798:
  %t5365 = icmp eq i64 %t5361, 328
  %t5366 = select i1 %t5365, i64 257, i64 1
  br label %fixmerge1800
fixslow1799:
  %t5367 = call i64 @rt_num_eq(i64 %t5361, i64 328)
  br label %fixmerge1800
fixmerge1800:
  %t5368 = phi i64 [ %t5366, %fixfast1798 ], [ %t5367, %fixslow1799 ]
  %t5369 = icmp ne i64 %t5368, 1
  br i1 %t5369, label %then1801, label %else1802
then1801:
  br label %merge1803
else1802:
  %t5370 = or i64 %t5361, 744
  %t5371 = and i64 %t5370, 7
  %t5372 = icmp eq i64 %t5371, 0
  br i1 %t5372, label %fixfast1804, label %fixslow1805
fixfast1804:
  %t5373 = icmp eq i64 %t5361, 744
  %t5374 = select i1 %t5373, i64 257, i64 1
  br label %fixmerge1806
fixslow1805:
  %t5375 = call i64 @rt_num_eq(i64 %t5361, i64 744)
  br label %fixmerge1806
fixmerge1806:
  %t5376 = phi i64 [ %t5374, %fixfast1804 ], [ %t5375, %fixslow1805 ]
  br label %merge1803
merge1803:
  %t5377 = phi i64 [ %t5368, %then1801 ], [ %t5376, %fixmerge1806 ]
  %t5378 = icmp ne i64 %t5377, 1
  br i1 %t5378, label %then1807, label %else1808
then1807:
  %t5379 = load i64, ptr @"emit.internal:reverse"
  call void @rt_check_callable(i64 %t5379)
  %t5380 = and i64 %t5379, -8
  %t5381 = inttoptr i64 %t5380 to ptr
  %t5382 = load i64, ptr %t5381
  %t5383 = inttoptr i64 %t5382 to ptr
  %t5384 = call fastcc i64%t5383(i64 %t5379, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5385 = or i64 %t5342, 8
  %t5386 = and i64 %t5385, 7
  %t5387 = icmp eq i64 %t5386, 0
  br i1 %t5387, label %fixfast1809, label %fixslow1810
fixfast1809:
  %t5388 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5342, i64 8)
  %t5389 = extractvalue {i64, i1} %t5388, 0
  %t5390 = extractvalue {i64, i1} %t5388, 1
  br i1 %t5390, label %fixslow1810, label %fixmerge1811
fixslow1810:
  %t5391 = call i64 @rt_add(i64 %t5342, i64 8)
  br label %fixmerge1811
fixmerge1811:
  %t5392 = phi i64 [ %t5389, %fixfast1809 ], [ %t5391, %fixslow1810 ]
  %t5393 = call i64 @rt_cons(i64 %t5384, i64 %t5392)
  ret i64 %t5393
else1808:
  %t5394 = load i64, ptr @"emit.internal:rd-datum-comment?"
  call void @rt_check_callable(i64 %t5394)
  %t5395 = and i64 %t5394, -8
  %t5396 = inttoptr i64 %t5395 to ptr
  %t5397 = load i64, ptr %t5396
  %t5398 = inttoptr i64 %t5397 to ptr
  %t5399 = call fastcc i64%t5398(i64 %t5394, i64 3, i64 %a0, i64 %a1, i64 %t5342, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5400 = icmp ne i64 %t5399, 1
  br i1 %t5400, label %then1812, label %else1813
then1812:
  %t5401 = load i64, ptr @"emit.internal:rd-state-child"
  call void @rt_check_callable(i64 %t5401)
  %t5402 = and i64 %t5401, -8
  %t5403 = inttoptr i64 %t5402 to ptr
  %t5404 = load i64, ptr %t5403
  %t5405 = inttoptr i64 %t5404 to ptr
  %t5406 = call fastcc i64%t5405(i64 %t5401, i64 1, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5407 = or i64 %t5342, 16
  %t5408 = and i64 %t5407, 7
  %t5409 = icmp eq i64 %t5408, 0
  br i1 %t5409, label %fixfast1814, label %fixslow1815
fixfast1814:
  %t5410 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5342, i64 16)
  %t5411 = extractvalue {i64, i1} %t5410, 0
  %t5412 = extractvalue {i64, i1} %t5410, 1
  br i1 %t5412, label %fixslow1815, label %fixmerge1816
fixslow1815:
  %t5413 = call i64 @rt_add(i64 %t5342, i64 16)
  br label %fixmerge1816
fixmerge1816:
  %t5414 = phi i64 [ %t5411, %fixfast1814 ], [ %t5413, %fixslow1815 ]
  %t5415 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5415)
  %t5416 = and i64 %t5415, -8
  %t5417 = inttoptr i64 %t5416 to ptr
  %t5418 = load i64, ptr %t5417
  %t5419 = inttoptr i64 %t5418 to ptr
  %t5420 = call fastcc i64%t5419(i64 %t5415, i64 4, i64 %a0, i64 %a1, i64 %t5414, i64 %t5406, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5421 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5421)
  %t5422 = and i64 %t5421, -8
  %t5423 = inttoptr i64 %t5422 to ptr
  %t5424 = load i64, ptr %t5423
  %t5425 = inttoptr i64 %t5424 to ptr
  %t5426 = call fastcc i64%t5425(i64 %t5421, i64 4, i64 %a0, i64 %a1, i64 %t5420, i64 %t5406, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5427 = load i64, ptr @"emit.internal:rd-finish"
  call void @rt_check_callable(i64 %t5427)
  %t5428 = and i64 %t5427, -8
  %t5429 = inttoptr i64 %t5428 to ptr
  %t5430 = load i64, ptr %t5429
  %t5431 = inttoptr i64 %t5430 to ptr
  %t5432 = call fastcc i64%t5431(i64 %t5427, i64 2, i64 %t5406, i64 %t5426, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5433 = call i64 @rt_cdr(i64 %t5432)
  %t5434 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5434)
  %t5435 = and i64 %t5434, -8
  %t5436 = inttoptr i64 %t5435 to ptr
  %t5437 = load i64, ptr %t5436
  %t5438 = inttoptr i64 %t5437 to ptr
  %t5439 = call fastcc i64%t5438(i64 %t5434, i64 1, i64 %t5433, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5440 = icmp ne i64 %t5439, 1
  br i1 %t5440, label %then1817, label %else1818
then1817:
  ret i64 %t5432
else1818:
  %t5441 = call i64 @rt_cdr(i64 %t5432)
  %t5442 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t5442)
  %t5443 = and i64 %t5442, -8
  %t5444 = inttoptr i64 %t5443 to ptr
  %t5445 = load i64, ptr %t5444
  %t5446 = inttoptr i64 %t5445 to ptr
  %t5447 = musttail call fastcc i64 %t5446(i64 %t5442, i64 6, i64 %a0, i64 %a1, i64 %t5441, i64 %a3, i64 %a4, i64 %a5, i64 0, i64 0, ptr null)
  ret i64 %t5447
else1813:
  %t5448 = load i64, ptr @"emit.internal:rd-dot?"
  call void @rt_check_callable(i64 %t5448)
  %t5449 = and i64 %t5448, -8
  %t5450 = inttoptr i64 %t5449 to ptr
  %t5451 = load i64, ptr %t5450
  %t5452 = inttoptr i64 %t5451 to ptr
  %t5453 = call fastcc i64%t5452(i64 %t5448, i64 3, i64 %a0, i64 %a1, i64 %t5342, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5454 = icmp ne i64 %t5453, 1
  br i1 %t5454, label %then1819, label %else1820
then1819:
  %t5455 = call i64 @rt_null_p(i64 %a3)
  %t5456 = icmp ne i64 %t5455, 1
  br i1 %t5456, label %then1821, label %else1822
then1821:
  %t5457 = call i64 @rt_intern(ptr @.str.sym.173)
  %t5458 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5458)
  %t5459 = and i64 %t5458, -8
  %t5460 = inttoptr i64 %t5459 to ptr
  %t5461 = load i64, ptr %t5460
  %t5462 = inttoptr i64 %t5461 to ptr
  %t5463 = musttail call fastcc i64 %t5462(i64 %t5458, i64 2, i64 %t5457, i64 %t5342, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5463
else1822:
  %t5464 = or i64 %t5342, 8
  %t5465 = and i64 %t5464, 7
  %t5466 = icmp eq i64 %t5465, 0
  br i1 %t5466, label %fixfast1823, label %fixslow1824
fixfast1823:
  %t5467 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5342, i64 8)
  %t5468 = extractvalue {i64, i1} %t5467, 0
  %t5469 = extractvalue {i64, i1} %t5467, 1
  br i1 %t5469, label %fixslow1824, label %fixmerge1825
fixslow1824:
  %t5470 = call i64 @rt_add(i64 %t5342, i64 8)
  br label %fixmerge1825
fixmerge1825:
  %t5471 = phi i64 [ %t5468, %fixfast1823 ], [ %t5470, %fixslow1824 ]
  %t5472 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5472)
  %t5473 = and i64 %t5472, -8
  %t5474 = inttoptr i64 %t5473 to ptr
  %t5475 = load i64, ptr %t5474
  %t5476 = inttoptr i64 %t5475 to ptr
  %t5477 = call fastcc i64%t5476(i64 %t5472, i64 4, i64 %a0, i64 %a1, i64 %t5471, i64 %a4, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5478 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5478)
  %t5479 = and i64 %t5478, -8
  %t5480 = inttoptr i64 %t5479 to ptr
  %t5481 = load i64, ptr %t5480
  %t5482 = inttoptr i64 %t5481 to ptr
  %t5483 = call fastcc i64%t5482(i64 %t5478, i64 4, i64 %a0, i64 %a1, i64 %t5477, i64 %a4, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5484 = call i64 @rt_cdr(i64 %t5483)
  %t5485 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5485)
  %t5486 = and i64 %t5485, -8
  %t5487 = inttoptr i64 %t5486 to ptr
  %t5488 = load i64, ptr %t5487
  %t5489 = inttoptr i64 %t5488 to ptr
  %t5490 = call fastcc i64%t5489(i64 %t5485, i64 1, i64 %t5484, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5491 = icmp ne i64 %t5490, 1
  br i1 %t5491, label %then1826, label %else1827
then1826:
  ret i64 %t5483
else1827:
  %t5492 = call i64 @rt_cdr(i64 %t5483)
  %t5493 = call i64 @rt_car(i64 %t5483)
  %t5494 = load i64, ptr @"emit.internal:rd-append-reverse"
  call void @rt_check_callable(i64 %t5494)
  %t5495 = and i64 %t5494, -8
  %t5496 = inttoptr i64 %t5495 to ptr
  %t5497 = load i64, ptr %t5496
  %t5498 = inttoptr i64 %t5497 to ptr
  %t5499 = call fastcc i64%t5498(i64 %t5494, i64 2, i64 %a3, i64 %t5493, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5500 = load i64, ptr @"emit.internal:rd-list-close"
  call void @rt_check_callable(i64 %t5500)
  %t5501 = and i64 %t5500, -8
  %t5502 = inttoptr i64 %t5501 to ptr
  %t5503 = load i64, ptr %t5502
  %t5504 = inttoptr i64 %t5503 to ptr
  %t5505 = musttail call fastcc i64 %t5504(i64 %t5500, i64 6, i64 %a0, i64 %a1, i64 %t5492, i64 %a4, i64 %a5, i64 %t5499, i64 0, i64 0, ptr null)
  ret i64 %t5505
else1820:
  %t5506 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5506)
  %t5507 = and i64 %t5506, -8
  %t5508 = inttoptr i64 %t5507 to ptr
  %t5509 = load i64, ptr %t5508
  %t5510 = inttoptr i64 %t5509 to ptr
  %t5511 = call fastcc i64%t5510(i64 %t5506, i64 4, i64 %a0, i64 %a1, i64 %t5342, i64 %a4, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5512 = call i64 @rt_cdr(i64 %t5511)
  %t5513 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5513)
  %t5514 = and i64 %t5513, -8
  %t5515 = inttoptr i64 %t5514 to ptr
  %t5516 = load i64, ptr %t5515
  %t5517 = inttoptr i64 %t5516 to ptr
  %t5518 = call fastcc i64%t5517(i64 %t5513, i64 1, i64 %t5512, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5519 = icmp ne i64 %t5518, 1
  br i1 %t5519, label %then1828, label %else1829
then1828:
  ret i64 %t5511
else1829:
  %t5520 = call i64 @rt_cdr(i64 %t5511)
  %t5521 = call i64 @rt_car(i64 %t5511)
  %t5522 = call i64 @rt_cons(i64 %t5521, i64 %a3)
  %t5523 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t5523)
  %t5524 = and i64 %t5523, -8
  %t5525 = inttoptr i64 %t5524 to ptr
  %t5526 = load i64, ptr %t5525
  %t5527 = inttoptr i64 %t5526 to ptr
  %t5528 = musttail call fastcc i64 %t5527(i64 %t5523, i64 6, i64 %a0, i64 %a1, i64 %t5520, i64 %t5522, i64 %a4, i64 %a5, i64 0, i64 0, ptr null)
  ret i64 %t5528
else1797:
  %t5529 = call i64 @rt_intern(ptr @.str.sym.278)
  %t5530 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5530)
  %t5531 = and i64 %t5530, -8
  %t5532 = inttoptr i64 %t5531 to ptr
  %t5533 = load i64, ptr %t5532
  %t5534 = inttoptr i64 %t5533 to ptr
  %t5535 = musttail call fastcc i64 %t5534(i64 %t5530, i64 2, i64 %t5529, i64 %a5, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5535
}

define fastcc i64 @"emit.internal:code:rd-list-close"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5540 = icmp eq i64 %argc, 6
  br i1 %t5540, label %argok1831, label %arityerr1830
arityerr1830:
  call void @rt_arity_error(i64 6, i64 %argc, ptr @.proc.280)
  unreachable
argok1831:
  %t5541 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5541)
  %t5542 = and i64 %t5541, -8
  %t5543 = inttoptr i64 %t5542 to ptr
  %t5544 = load i64, ptr %t5543
  %t5545 = inttoptr i64 %t5544 to ptr
  %t5546 = call fastcc i64%t5545(i64 %t5541, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5547 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5547)
  %t5548 = and i64 %t5547, -8
  %t5549 = inttoptr i64 %t5548 to ptr
  %t5550 = load i64, ptr %t5549
  %t5551 = inttoptr i64 %t5550 to ptr
  %t5552 = call fastcc i64%t5551(i64 %t5547, i64 1, i64 %t5546, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5553 = icmp ne i64 %t5552, 1
  br i1 %t5553, label %then1832, label %else1833
then1832:
  %t5554 = call i64 @rt_intern(ptr @.str.sym.277)
  %t5555 = call i64 @rt_cons(i64 %t5554, i64 %t5546)
  ret i64 %t5555
else1833:
  %t5556 = or i64 %a1, %t5546
  %t5557 = and i64 %t5556, 7
  %t5558 = icmp eq i64 %t5557, 0
  br i1 %t5558, label %fixfast1834, label %fixslow1835
fixfast1834:
  %t5559 = icmp slt i64 %a1, %t5546
  %t5560 = select i1 %t5559, i64 257, i64 1
  br label %fixmerge1836
fixslow1835:
  %t5561 = call i64 @rt_lt(i64 %a1, i64 %t5546)
  br label %fixmerge1836
fixmerge1836:
  %t5562 = phi i64 [ %t5560, %fixfast1834 ], [ %t5561, %fixslow1835 ]
  %t5563 = icmp ne i64 %t5562, 1
  br i1 %t5563, label %then1837, label %else1838
then1837:
  br label %merge1839
else1838:
  %t5564 = or i64 %a1, %t5546
  %t5565 = and i64 %t5564, 7
  %t5566 = icmp eq i64 %t5565, 0
  br i1 %t5566, label %fixfast1840, label %fixslow1841
fixfast1840:
  %t5567 = icmp eq i64 %a1, %t5546
  %t5568 = select i1 %t5567, i64 257, i64 1
  br label %fixmerge1842
fixslow1841:
  %t5569 = call i64 @rt_num_eq(i64 %a1, i64 %t5546)
  br label %fixmerge1842
fixmerge1842:
  %t5570 = phi i64 [ %t5568, %fixfast1840 ], [ %t5569, %fixslow1841 ]
  br label %merge1839
merge1839:
  %t5571 = phi i64 [ 257, %then1837 ], [ %t5570, %fixmerge1842 ]
  %t5572 = icmp ne i64 %t5571, 1
  br i1 %t5572, label %then1843, label %else1844
then1843:
  %t5573 = call i64 @rt_intern(ptr @.str.sym.278)
  %t5574 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5574)
  %t5575 = and i64 %t5574, -8
  %t5576 = inttoptr i64 %t5575 to ptr
  %t5577 = load i64, ptr %t5576
  %t5578 = inttoptr i64 %t5577 to ptr
  %t5579 = musttail call fastcc i64 %t5578(i64 %t5574, i64 2, i64 %t5573, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5579
else1844:
  %t5580 = call i64 @rt_string_ref(i64 %a0, i64 %t5546)
  %t5581 = call i64 @rt_char_to_integer(i64 %t5580)
  %t5582 = or i64 %t5581, 328
  %t5583 = and i64 %t5582, 7
  %t5584 = icmp eq i64 %t5583, 0
  br i1 %t5584, label %fixfast1845, label %fixslow1846
fixfast1845:
  %t5585 = icmp eq i64 %t5581, 328
  %t5586 = select i1 %t5585, i64 257, i64 1
  br label %fixmerge1847
fixslow1846:
  %t5587 = call i64 @rt_num_eq(i64 %t5581, i64 328)
  br label %fixmerge1847
fixmerge1847:
  %t5588 = phi i64 [ %t5586, %fixfast1845 ], [ %t5587, %fixslow1846 ]
  %t5589 = icmp ne i64 %t5588, 1
  br i1 %t5589, label %then1848, label %else1849
then1848:
  br label %merge1850
else1849:
  %t5590 = or i64 %t5581, 744
  %t5591 = and i64 %t5590, 7
  %t5592 = icmp eq i64 %t5591, 0
  br i1 %t5592, label %fixfast1851, label %fixslow1852
fixfast1851:
  %t5593 = icmp eq i64 %t5581, 744
  %t5594 = select i1 %t5593, i64 257, i64 1
  br label %fixmerge1853
fixslow1852:
  %t5595 = call i64 @rt_num_eq(i64 %t5581, i64 744)
  br label %fixmerge1853
fixmerge1853:
  %t5596 = phi i64 [ %t5594, %fixfast1851 ], [ %t5595, %fixslow1852 ]
  br label %merge1850
merge1850:
  %t5597 = phi i64 [ %t5588, %then1848 ], [ %t5596, %fixmerge1853 ]
  %t5598 = icmp ne i64 %t5597, 1
  br i1 %t5598, label %then1854, label %else1855
then1854:
  %t5599 = or i64 %t5546, 8
  %t5600 = and i64 %t5599, 7
  %t5601 = icmp eq i64 %t5600, 0
  br i1 %t5601, label %fixfast1856, label %fixslow1857
fixfast1856:
  %t5602 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5546, i64 8)
  %t5603 = extractvalue {i64, i1} %t5602, 0
  %t5604 = extractvalue {i64, i1} %t5602, 1
  br i1 %t5604, label %fixslow1857, label %fixmerge1858
fixslow1857:
  %t5605 = call i64 @rt_add(i64 %t5546, i64 8)
  br label %fixmerge1858
fixmerge1858:
  %t5606 = phi i64 [ %t5603, %fixfast1856 ], [ %t5605, %fixslow1857 ]
  %t5607 = call i64 @rt_cons(i64 %a5, i64 %t5606)
  ret i64 %t5607
else1855:
  %t5608 = load i64, ptr @"emit.internal:rd-datum-comment?"
  call void @rt_check_callable(i64 %t5608)
  %t5609 = and i64 %t5608, -8
  %t5610 = inttoptr i64 %t5609 to ptr
  %t5611 = load i64, ptr %t5610
  %t5612 = inttoptr i64 %t5611 to ptr
  %t5613 = call fastcc i64%t5612(i64 %t5608, i64 3, i64 %a0, i64 %a1, i64 %t5546, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5614 = icmp ne i64 %t5613, 1
  br i1 %t5614, label %then1859, label %else1860
then1859:
  %t5615 = load i64, ptr @"emit.internal:rd-state-child"
  call void @rt_check_callable(i64 %t5615)
  %t5616 = and i64 %t5615, -8
  %t5617 = inttoptr i64 %t5616 to ptr
  %t5618 = load i64, ptr %t5617
  %t5619 = inttoptr i64 %t5618 to ptr
  %t5620 = call fastcc i64%t5619(i64 %t5615, i64 1, i64 %a3, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5621 = or i64 %t5546, 16
  %t5622 = and i64 %t5621, 7
  %t5623 = icmp eq i64 %t5622, 0
  br i1 %t5623, label %fixfast1861, label %fixslow1862
fixfast1861:
  %t5624 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5546, i64 16)
  %t5625 = extractvalue {i64, i1} %t5624, 0
  %t5626 = extractvalue {i64, i1} %t5624, 1
  br i1 %t5626, label %fixslow1862, label %fixmerge1863
fixslow1862:
  %t5627 = call i64 @rt_add(i64 %t5546, i64 16)
  br label %fixmerge1863
fixmerge1863:
  %t5628 = phi i64 [ %t5625, %fixfast1861 ], [ %t5627, %fixslow1862 ]
  %t5629 = load i64, ptr @"emit.internal:rd-skip-ws"
  call void @rt_check_callable(i64 %t5629)
  %t5630 = and i64 %t5629, -8
  %t5631 = inttoptr i64 %t5630 to ptr
  %t5632 = load i64, ptr %t5631
  %t5633 = inttoptr i64 %t5632 to ptr
  %t5634 = call fastcc i64%t5633(i64 %t5629, i64 4, i64 %a0, i64 %a1, i64 %t5628, i64 %t5620, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5635 = load i64, ptr @"emit.internal:rd-datum"
  call void @rt_check_callable(i64 %t5635)
  %t5636 = and i64 %t5635, -8
  %t5637 = inttoptr i64 %t5636 to ptr
  %t5638 = load i64, ptr %t5637
  %t5639 = inttoptr i64 %t5638 to ptr
  %t5640 = call fastcc i64%t5639(i64 %t5635, i64 4, i64 %a0, i64 %a1, i64 %t5634, i64 %t5620, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5641 = load i64, ptr @"emit.internal:rd-finish"
  call void @rt_check_callable(i64 %t5641)
  %t5642 = and i64 %t5641, -8
  %t5643 = inttoptr i64 %t5642 to ptr
  %t5644 = load i64, ptr %t5643
  %t5645 = inttoptr i64 %t5644 to ptr
  %t5646 = call fastcc i64%t5645(i64 %t5641, i64 2, i64 %t5620, i64 %t5640, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5647 = call i64 @rt_cdr(i64 %t5646)
  %t5648 = load i64, ptr @"emit.internal:rd-fail?"
  call void @rt_check_callable(i64 %t5648)
  %t5649 = and i64 %t5648, -8
  %t5650 = inttoptr i64 %t5649 to ptr
  %t5651 = load i64, ptr %t5650
  %t5652 = inttoptr i64 %t5651 to ptr
  %t5653 = call fastcc i64%t5652(i64 %t5648, i64 1, i64 %t5647, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5654 = icmp ne i64 %t5653, 1
  br i1 %t5654, label %then1864, label %else1865
then1864:
  ret i64 %t5646
else1865:
  %t5655 = call i64 @rt_cdr(i64 %t5646)
  %t5656 = load i64, ptr @"emit.internal:rd-list-close"
  call void @rt_check_callable(i64 %t5656)
  %t5657 = and i64 %t5656, -8
  %t5658 = inttoptr i64 %t5657 to ptr
  %t5659 = load i64, ptr %t5658
  %t5660 = inttoptr i64 %t5659 to ptr
  %t5661 = musttail call fastcc i64 %t5660(i64 %t5656, i64 6, i64 %a0, i64 %a1, i64 %t5655, i64 %a3, i64 %a4, i64 %a5, i64 0, i64 0, ptr null)
  ret i64 %t5661
else1860:
  %t5662 = call i64 @rt_intern(ptr @.str.sym.173)
  %t5663 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5663)
  %t5664 = and i64 %t5663, -8
  %t5665 = inttoptr i64 %t5664 to ptr
  %t5666 = load i64, ptr %t5665
  %t5667 = inttoptr i64 %t5666 to ptr
  %t5668 = musttail call fastcc i64 %t5667(i64 %t5663, i64 2, i64 %t5662, i64 %t5546, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5668
}

define fastcc i64 @"emit.internal:code:rd-datum"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5673 = icmp eq i64 %argc, 4
  br i1 %t5673, label %argok1867, label %arityerr1866
arityerr1866:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.282)
  unreachable
argok1867:
  %t5674 = or i64 0, %a2
  %t5675 = and i64 %t5674, 7
  %t5676 = icmp eq i64 %t5675, 0
  br i1 %t5676, label %fixfast1868, label %fixslow1869
fixfast1868:
  %t5677 = icmp slt i64 0, %a2
  %t5678 = select i1 %t5677, i64 257, i64 1
  br label %fixmerge1870
fixslow1869:
  %t5679 = call i64 @rt_lt(i64 0, i64 %a2)
  br label %fixmerge1870
fixmerge1870:
  %t5680 = phi i64 [ %t5678, %fixfast1868 ], [ %t5679, %fixslow1869 ]
  %t5681 = icmp ne i64 %t5680, 1
  br i1 %t5681, label %then1871, label %else1872
then1871:
  br label %merge1873
else1872:
  %t5682 = or i64 0, %a2
  %t5683 = and i64 %t5682, 7
  %t5684 = icmp eq i64 %t5683, 0
  br i1 %t5684, label %fixfast1874, label %fixslow1875
fixfast1874:
  %t5685 = icmp eq i64 0, %a2
  %t5686 = select i1 %t5685, i64 257, i64 1
  br label %fixmerge1876
fixslow1875:
  %t5687 = call i64 @rt_num_eq(i64 0, i64 %a2)
  br label %fixmerge1876
fixmerge1876:
  %t5688 = phi i64 [ %t5686, %fixfast1874 ], [ %t5687, %fixslow1875 ]
  br label %merge1873
merge1873:
  %t5689 = phi i64 [ 257, %then1871 ], [ %t5688, %fixmerge1876 ]
  %t5690 = icmp ne i64 %t5689, 1
  br i1 %t5690, label %then1877, label %else1878
then1877:
  %t5691 = or i64 %a2, %a1
  %t5692 = and i64 %t5691, 7
  %t5693 = icmp eq i64 %t5692, 0
  br i1 %t5693, label %fixfast1880, label %fixslow1881
fixfast1880:
  %t5694 = icmp slt i64 %a2, %a1
  %t5695 = select i1 %t5694, i64 257, i64 1
  br label %fixmerge1882
fixslow1881:
  %t5696 = call i64 @rt_lt(i64 %a2, i64 %a1)
  br label %fixmerge1882
fixmerge1882:
  %t5697 = phi i64 [ %t5695, %fixfast1880 ], [ %t5696, %fixslow1881 ]
  br label %merge1879
else1878:
  br label %merge1879
merge1879:
  %t5698 = phi i64 [ %t5697, %fixmerge1882 ], [ 1, %else1878 ]
  %t5699 = icmp ne i64 %t5698, 1
  br i1 %t5699, label %then1883, label %else1884
then1883:
  %t5700 = call i64 @rt_string_ref(i64 %a0, i64 %a2)
  %t5701 = call i64 @rt_char_to_integer(i64 %t5700)
  %t5702 = or i64 %t5701, 320
  %t5703 = and i64 %t5702, 7
  %t5704 = icmp eq i64 %t5703, 0
  br i1 %t5704, label %fixfast1885, label %fixslow1886
fixfast1885:
  %t5705 = icmp eq i64 %t5701, 320
  %t5706 = select i1 %t5705, i64 257, i64 1
  br label %fixmerge1887
fixslow1886:
  %t5707 = call i64 @rt_num_eq(i64 %t5701, i64 320)
  br label %fixmerge1887
fixmerge1887:
  %t5708 = phi i64 [ %t5706, %fixfast1885 ], [ %t5707, %fixslow1886 ]
  %t5709 = icmp ne i64 %t5708, 1
  br i1 %t5709, label %then1888, label %else1889
then1888:
  %t5710 = or i64 %a2, 8
  %t5711 = and i64 %t5710, 7
  %t5712 = icmp eq i64 %t5711, 0
  br i1 %t5712, label %fixfast1890, label %fixslow1891
fixfast1890:
  %t5713 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5714 = extractvalue {i64, i1} %t5713, 0
  %t5715 = extractvalue {i64, i1} %t5713, 1
  br i1 %t5715, label %fixslow1891, label %fixmerge1892
fixslow1891:
  %t5716 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1892
fixmerge1892:
  %t5717 = phi i64 [ %t5714, %fixfast1890 ], [ %t5716, %fixslow1891 ]
  %t5718 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t5718)
  %t5719 = and i64 %t5718, -8
  %t5720 = inttoptr i64 %t5719 to ptr
  %t5721 = load i64, ptr %t5720
  %t5722 = inttoptr i64 %t5721 to ptr
  %t5723 = musttail call fastcc i64 %t5722(i64 %t5718, i64 6, i64 %a0, i64 %a1, i64 %t5717, i64 2, i64 %a3, i64 %a2, i64 0, i64 0, ptr null)
  ret i64 %t5723
else1889:
  %t5724 = or i64 %t5701, 728
  %t5725 = and i64 %t5724, 7
  %t5726 = icmp eq i64 %t5725, 0
  br i1 %t5726, label %fixfast1893, label %fixslow1894
fixfast1893:
  %t5727 = icmp eq i64 %t5701, 728
  %t5728 = select i1 %t5727, i64 257, i64 1
  br label %fixmerge1895
fixslow1894:
  %t5729 = call i64 @rt_num_eq(i64 %t5701, i64 728)
  br label %fixmerge1895
fixmerge1895:
  %t5730 = phi i64 [ %t5728, %fixfast1893 ], [ %t5729, %fixslow1894 ]
  %t5731 = icmp ne i64 %t5730, 1
  br i1 %t5731, label %then1896, label %else1897
then1896:
  %t5732 = or i64 %a2, 8
  %t5733 = and i64 %t5732, 7
  %t5734 = icmp eq i64 %t5733, 0
  br i1 %t5734, label %fixfast1898, label %fixslow1899
fixfast1898:
  %t5735 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5736 = extractvalue {i64, i1} %t5735, 0
  %t5737 = extractvalue {i64, i1} %t5735, 1
  br i1 %t5737, label %fixslow1899, label %fixmerge1900
fixslow1899:
  %t5738 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1900
fixmerge1900:
  %t5739 = phi i64 [ %t5736, %fixfast1898 ], [ %t5738, %fixslow1899 ]
  %t5740 = load i64, ptr @"emit.internal:rd-list"
  call void @rt_check_callable(i64 %t5740)
  %t5741 = and i64 %t5740, -8
  %t5742 = inttoptr i64 %t5741 to ptr
  %t5743 = load i64, ptr %t5742
  %t5744 = inttoptr i64 %t5743 to ptr
  %t5745 = musttail call fastcc i64 %t5744(i64 %t5740, i64 6, i64 %a0, i64 %a1, i64 %t5739, i64 2, i64 %a3, i64 %a2, i64 0, i64 0, ptr null)
  ret i64 %t5745
else1897:
  %t5746 = or i64 %t5701, 312
  %t5747 = and i64 %t5746, 7
  %t5748 = icmp eq i64 %t5747, 0
  br i1 %t5748, label %fixfast1901, label %fixslow1902
fixfast1901:
  %t5749 = icmp eq i64 %t5701, 312
  %t5750 = select i1 %t5749, i64 257, i64 1
  br label %fixmerge1903
fixslow1902:
  %t5751 = call i64 @rt_num_eq(i64 %t5701, i64 312)
  br label %fixmerge1903
fixmerge1903:
  %t5752 = phi i64 [ %t5750, %fixfast1901 ], [ %t5751, %fixslow1902 ]
  %t5753 = icmp ne i64 %t5752, 1
  br i1 %t5753, label %then1904, label %else1905
then1904:
  %t5754 = or i64 %a2, 8
  %t5755 = and i64 %t5754, 7
  %t5756 = icmp eq i64 %t5755, 0
  br i1 %t5756, label %fixfast1906, label %fixslow1907
fixfast1906:
  %t5757 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5758 = extractvalue {i64, i1} %t5757, 0
  %t5759 = extractvalue {i64, i1} %t5757, 1
  br i1 %t5759, label %fixslow1907, label %fixmerge1908
fixslow1907:
  %t5760 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1908
fixmerge1908:
  %t5761 = phi i64 [ %t5758, %fixfast1906 ], [ %t5760, %fixslow1907 ]
  %t5762 = load i64, ptr @"emit.internal:rd-quote"
  call void @rt_check_callable(i64 %t5762)
  %t5763 = and i64 %t5762, -8
  %t5764 = inttoptr i64 %t5763 to ptr
  %t5765 = load i64, ptr %t5764
  %t5766 = inttoptr i64 %t5765 to ptr
  %t5767 = musttail call fastcc i64 %t5766(i64 %t5762, i64 4, i64 %a0, i64 %a1, i64 %t5761, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5767
else1905:
  %t5768 = or i64 %t5701, 768
  %t5769 = and i64 %t5768, 7
  %t5770 = icmp eq i64 %t5769, 0
  br i1 %t5770, label %fixfast1909, label %fixslow1910
fixfast1909:
  %t5771 = icmp eq i64 %t5701, 768
  %t5772 = select i1 %t5771, i64 257, i64 1
  br label %fixmerge1911
fixslow1910:
  %t5773 = call i64 @rt_num_eq(i64 %t5701, i64 768)
  br label %fixmerge1911
fixmerge1911:
  %t5774 = phi i64 [ %t5772, %fixfast1909 ], [ %t5773, %fixslow1910 ]
  %t5775 = icmp ne i64 %t5774, 1
  br i1 %t5775, label %then1912, label %else1913
then1912:
  %t5776 = or i64 %a2, 8
  %t5777 = and i64 %t5776, 7
  %t5778 = icmp eq i64 %t5777, 0
  br i1 %t5778, label %fixfast1914, label %fixslow1915
fixfast1914:
  %t5779 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5780 = extractvalue {i64, i1} %t5779, 0
  %t5781 = extractvalue {i64, i1} %t5779, 1
  br i1 %t5781, label %fixslow1915, label %fixmerge1916
fixslow1915:
  %t5782 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1916
fixmerge1916:
  %t5783 = phi i64 [ %t5780, %fixfast1914 ], [ %t5782, %fixslow1915 ]
  %t5784 = load i64, ptr @"emit.internal:rd-quasi"
  call void @rt_check_callable(i64 %t5784)
  %t5785 = and i64 %t5784, -8
  %t5786 = inttoptr i64 %t5785 to ptr
  %t5787 = load i64, ptr %t5786
  %t5788 = inttoptr i64 %t5787 to ptr
  %t5789 = musttail call fastcc i64 %t5788(i64 %t5784, i64 4, i64 %a0, i64 %a1, i64 %t5783, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5789
else1913:
  %t5790 = or i64 %t5701, 352
  %t5791 = and i64 %t5790, 7
  %t5792 = icmp eq i64 %t5791, 0
  br i1 %t5792, label %fixfast1917, label %fixslow1918
fixfast1917:
  %t5793 = icmp eq i64 %t5701, 352
  %t5794 = select i1 %t5793, i64 257, i64 1
  br label %fixmerge1919
fixslow1918:
  %t5795 = call i64 @rt_num_eq(i64 %t5701, i64 352)
  br label %fixmerge1919
fixmerge1919:
  %t5796 = phi i64 [ %t5794, %fixfast1917 ], [ %t5795, %fixslow1918 ]
  %t5797 = icmp ne i64 %t5796, 1
  br i1 %t5797, label %then1920, label %else1921
then1920:
  %t5798 = or i64 %a2, 8
  %t5799 = and i64 %t5798, 7
  %t5800 = icmp eq i64 %t5799, 0
  br i1 %t5800, label %fixfast1922, label %fixslow1923
fixfast1922:
  %t5801 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5802 = extractvalue {i64, i1} %t5801, 0
  %t5803 = extractvalue {i64, i1} %t5801, 1
  br i1 %t5803, label %fixslow1923, label %fixmerge1924
fixslow1923:
  %t5804 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1924
fixmerge1924:
  %t5805 = phi i64 [ %t5802, %fixfast1922 ], [ %t5804, %fixslow1923 ]
  %t5806 = load i64, ptr @"emit.internal:rd-unquote"
  call void @rt_check_callable(i64 %t5806)
  %t5807 = and i64 %t5806, -8
  %t5808 = inttoptr i64 %t5807 to ptr
  %t5809 = load i64, ptr %t5808
  %t5810 = inttoptr i64 %t5809 to ptr
  %t5811 = musttail call fastcc i64 %t5810(i64 %t5806, i64 4, i64 %a0, i64 %a1, i64 %t5805, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5811
else1921:
  %t5812 = or i64 %t5701, 272
  %t5813 = and i64 %t5812, 7
  %t5814 = icmp eq i64 %t5813, 0
  br i1 %t5814, label %fixfast1925, label %fixslow1926
fixfast1925:
  %t5815 = icmp eq i64 %t5701, 272
  %t5816 = select i1 %t5815, i64 257, i64 1
  br label %fixmerge1927
fixslow1926:
  %t5817 = call i64 @rt_num_eq(i64 %t5701, i64 272)
  br label %fixmerge1927
fixmerge1927:
  %t5818 = phi i64 [ %t5816, %fixfast1925 ], [ %t5817, %fixslow1926 ]
  %t5819 = icmp ne i64 %t5818, 1
  br i1 %t5819, label %then1928, label %else1929
then1928:
  %t5820 = or i64 %a2, 8
  %t5821 = and i64 %t5820, 7
  %t5822 = icmp eq i64 %t5821, 0
  br i1 %t5822, label %fixfast1930, label %fixslow1931
fixfast1930:
  %t5823 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5824 = extractvalue {i64, i1} %t5823, 0
  %t5825 = extractvalue {i64, i1} %t5823, 1
  br i1 %t5825, label %fixslow1931, label %fixmerge1932
fixslow1931:
  %t5826 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1932
fixmerge1932:
  %t5827 = phi i64 [ %t5824, %fixfast1930 ], [ %t5826, %fixslow1931 ]
  %t5828 = load i64, ptr @"emit.internal:rd-string"
  call void @rt_check_callable(i64 %t5828)
  %t5829 = and i64 %t5828, -8
  %t5830 = inttoptr i64 %t5829 to ptr
  %t5831 = load i64, ptr %t5830
  %t5832 = inttoptr i64 %t5831 to ptr
  %t5833 = musttail call fastcc i64 %t5832(i64 %t5828, i64 4, i64 %a0, i64 %a1, i64 %t5827, i64 %a2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5833
else1929:
  %t5834 = or i64 %t5701, 280
  %t5835 = and i64 %t5834, 7
  %t5836 = icmp eq i64 %t5835, 0
  br i1 %t5836, label %fixfast1933, label %fixslow1934
fixfast1933:
  %t5837 = icmp eq i64 %t5701, 280
  %t5838 = select i1 %t5837, i64 257, i64 1
  br label %fixmerge1935
fixslow1934:
  %t5839 = call i64 @rt_num_eq(i64 %t5701, i64 280)
  br label %fixmerge1935
fixmerge1935:
  %t5840 = phi i64 [ %t5838, %fixfast1933 ], [ %t5839, %fixslow1934 ]
  %t5841 = icmp ne i64 %t5840, 1
  br i1 %t5841, label %then1936, label %else1937
then1936:
  %t5842 = or i64 %a2, 8
  %t5843 = and i64 %t5842, 7
  %t5844 = icmp eq i64 %t5843, 0
  br i1 %t5844, label %fixfast1938, label %fixslow1939
fixfast1938:
  %t5845 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5846 = extractvalue {i64, i1} %t5845, 0
  %t5847 = extractvalue {i64, i1} %t5845, 1
  br i1 %t5847, label %fixslow1939, label %fixmerge1940
fixslow1939:
  %t5848 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1940
fixmerge1940:
  %t5849 = phi i64 [ %t5846, %fixfast1938 ], [ %t5848, %fixslow1939 ]
  %t5850 = load i64, ptr @"emit.internal:rd-hash"
  call void @rt_check_callable(i64 %t5850)
  %t5851 = and i64 %t5850, -8
  %t5852 = inttoptr i64 %t5851 to ptr
  %t5853 = load i64, ptr %t5852
  %t5854 = inttoptr i64 %t5853 to ptr
  %t5855 = musttail call fastcc i64 %t5854(i64 %t5850, i64 4, i64 %a0, i64 %a1, i64 %t5849, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5855
else1937:
  %t5856 = or i64 %t5701, 992
  %t5857 = and i64 %t5856, 7
  %t5858 = icmp eq i64 %t5857, 0
  br i1 %t5858, label %fixfast1941, label %fixslow1942
fixfast1941:
  %t5859 = icmp eq i64 %t5701, 992
  %t5860 = select i1 %t5859, i64 257, i64 1
  br label %fixmerge1943
fixslow1942:
  %t5861 = call i64 @rt_num_eq(i64 %t5701, i64 992)
  br label %fixmerge1943
fixmerge1943:
  %t5862 = phi i64 [ %t5860, %fixfast1941 ], [ %t5861, %fixslow1942 ]
  %t5863 = icmp ne i64 %t5862, 1
  br i1 %t5863, label %then1944, label %else1945
then1944:
  %t5864 = or i64 %a2, 8
  %t5865 = and i64 %t5864, 7
  %t5866 = icmp eq i64 %t5865, 0
  br i1 %t5866, label %fixfast1946, label %fixslow1947
fixfast1946:
  %t5867 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a2, i64 8)
  %t5868 = extractvalue {i64, i1} %t5867, 0
  %t5869 = extractvalue {i64, i1} %t5867, 1
  br i1 %t5869, label %fixslow1947, label %fixmerge1948
fixslow1947:
  %t5870 = call i64 @rt_add(i64 %a2, i64 8)
  br label %fixmerge1948
fixmerge1948:
  %t5871 = phi i64 [ %t5868, %fixfast1946 ], [ %t5870, %fixslow1947 ]
  %t5872 = load i64, ptr @"emit.internal:rd-bar"
  call void @rt_check_callable(i64 %t5872)
  %t5873 = and i64 %t5872, -8
  %t5874 = inttoptr i64 %t5873 to ptr
  %t5875 = load i64, ptr %t5874
  %t5876 = inttoptr i64 %t5875 to ptr
  %t5877 = musttail call fastcc i64 %t5876(i64 %t5872, i64 4, i64 %a0, i64 %a1, i64 %t5871, i64 %a2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5877
else1945:
  %t5878 = or i64 %t5701, 328
  %t5879 = and i64 %t5878, 7
  %t5880 = icmp eq i64 %t5879, 0
  br i1 %t5880, label %fixfast1949, label %fixslow1950
fixfast1949:
  %t5881 = icmp eq i64 %t5701, 328
  %t5882 = select i1 %t5881, i64 257, i64 1
  br label %fixmerge1951
fixslow1950:
  %t5883 = call i64 @rt_num_eq(i64 %t5701, i64 328)
  br label %fixmerge1951
fixmerge1951:
  %t5884 = phi i64 [ %t5882, %fixfast1949 ], [ %t5883, %fixslow1950 ]
  %t5885 = icmp ne i64 %t5884, 1
  br i1 %t5885, label %then1952, label %else1953
then1952:
  br label %merge1954
else1953:
  %t5886 = or i64 %t5701, 744
  %t5887 = and i64 %t5886, 7
  %t5888 = icmp eq i64 %t5887, 0
  br i1 %t5888, label %fixfast1955, label %fixslow1956
fixfast1955:
  %t5889 = icmp eq i64 %t5701, 744
  %t5890 = select i1 %t5889, i64 257, i64 1
  br label %fixmerge1957
fixslow1956:
  %t5891 = call i64 @rt_num_eq(i64 %t5701, i64 744)
  br label %fixmerge1957
fixmerge1957:
  %t5892 = phi i64 [ %t5890, %fixfast1955 ], [ %t5891, %fixslow1956 ]
  br label %merge1954
merge1954:
  %t5893 = phi i64 [ %t5884, %then1952 ], [ %t5892, %fixmerge1957 ]
  %t5894 = icmp ne i64 %t5893, 1
  br i1 %t5894, label %then1958, label %else1959
then1958:
  %t5895 = call i64 @rt_intern(ptr @.str.sym.173)
  %t5896 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5896)
  %t5897 = and i64 %t5896, -8
  %t5898 = inttoptr i64 %t5897 to ptr
  %t5899 = load i64, ptr %t5898
  %t5900 = inttoptr i64 %t5899 to ptr
  %t5901 = musttail call fastcc i64 %t5900(i64 %t5896, i64 2, i64 %t5895, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5901
else1959:
  %t5902 = load i64, ptr @"emit.internal:rd-dot?"
  call void @rt_check_callable(i64 %t5902)
  %t5903 = and i64 %t5902, -8
  %t5904 = inttoptr i64 %t5903 to ptr
  %t5905 = load i64, ptr %t5904
  %t5906 = inttoptr i64 %t5905 to ptr
  %t5907 = call fastcc i64%t5906(i64 %t5902, i64 3, i64 %a0, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5908 = icmp ne i64 %t5907, 1
  br i1 %t5908, label %then1960, label %else1961
then1960:
  %t5909 = call i64 @rt_intern(ptr @.str.sym.173)
  %t5910 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5910)
  %t5911 = and i64 %t5910, -8
  %t5912 = inttoptr i64 %t5911 to ptr
  %t5913 = load i64, ptr %t5912
  %t5914 = inttoptr i64 %t5913 to ptr
  %t5915 = musttail call fastcc i64 %t5914(i64 %t5910, i64 2, i64 %t5909, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5915
else1961:
  %t5916 = load i64, ptr @"emit.internal:rd-atom"
  call void @rt_check_callable(i64 %t5916)
  %t5917 = and i64 %t5916, -8
  %t5918 = inttoptr i64 %t5917 to ptr
  %t5919 = load i64, ptr %t5918
  %t5920 = inttoptr i64 %t5919 to ptr
  %t5921 = musttail call fastcc i64 %t5920(i64 %t5916, i64 4, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5921
else1884:
  %t5922 = or i64 %a2, 0
  %t5923 = and i64 %t5922, 7
  %t5924 = icmp eq i64 %t5923, 0
  br i1 %t5924, label %fixfast1962, label %fixslow1963
fixfast1962:
  %t5925 = icmp slt i64 %a2, 0
  %t5926 = select i1 %t5925, i64 257, i64 1
  br label %fixmerge1964
fixslow1963:
  %t5927 = call i64 @rt_lt(i64 %a2, i64 0)
  br label %fixmerge1964
fixmerge1964:
  %t5928 = phi i64 [ %t5926, %fixfast1962 ], [ %t5927, %fixslow1963 ]
  %t5929 = icmp ne i64 %t5928, 1
  br i1 %t5929, label %then1965, label %else1966
then1965:
  %t5930 = call i64 @rt_intern(ptr @.str.sym.277)
  %t5931 = call i64 @rt_cons(i64 %t5930, i64 %a2)
  ret i64 %t5931
else1966:
  %t5932 = call i64 @rt_intern(ptr @.str.sym.226)
  %t5933 = load i64, ptr @"emit.internal:rd-fail"
  call void @rt_check_callable(i64 %t5933)
  %t5934 = and i64 %t5933, -8
  %t5935 = inttoptr i64 %t5934 to ptr
  %t5936 = load i64, ptr %t5935
  %t5937 = inttoptr i64 %t5936 to ptr
  %t5938 = musttail call fastcc i64 %t5937(i64 %t5933, i64 2, i64 %t5932, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5938
}

define fastcc i64 @"emit.internal:code:%port-rtd"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5944 = icmp eq i64 %argc, 0
  br i1 %t5944, label %argok1968, label %arityerr1967
arityerr1967:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.284)
  unreachable
argok1968:
  %t5945 = load i64, ptr @"emit.internal:%port-rtd-cell"
  %t5946 = icmp ne i64 %t5945, 1
  br i1 %t5946, label %then1969, label %else1970
then1969:
  %t5947 = load i64, ptr @"emit.internal:%port-rtd-cell"
  ret i64 %t5947
else1970:
  %t5948 = call i64 @rt_make_string(ptr @.str.lit.285, i64 4)
  %t5949 = call i64 @rt_make_record_type(i64 %t5948)
  %t5950 = call i64 @rt_root(i64 %t5949)
  store i64 %t5950, ptr @"emit.internal:%port-rtd-cell"
  %t5951 = load i64, ptr @"emit.internal:%port-rtd-cell"
  ret i64 %t5951
}

define fastcc i64 @"emit.internal:code:%make-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5956 = icmp eq i64 %argc, 6
  br i1 %t5956, label %argok1972, label %arityerr1971
arityerr1971:
  call void @rt_arity_error(i64 6, i64 %argc, ptr @.proc.287)
  unreachable
argok1972:
  %t5957 = load i64, ptr @"emit.internal:%port-rtd"
  call void @rt_check_callable(i64 %t5957)
  %t5958 = and i64 %t5957, -8
  %t5959 = inttoptr i64 %t5958 to ptr
  %t5960 = load i64, ptr %t5959
  %t5961 = inttoptr i64 %t5960 to ptr
  %t5962 = call fastcc i64%t5961(i64 %t5957, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5963 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5963)
  %t5964 = and i64 %t5963, -8
  %t5965 = inttoptr i64 %t5964 to ptr
  %t5966 = load i64, ptr %t5965
  %t5967 = inttoptr i64 %t5966 to ptr
  %t5968 = call fastcc i64%t5967(i64 %t5963, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5969 = load i64, ptr @"emit.internal:list->vector"
  call void @rt_check_callable(i64 %t5969)
  %t5970 = and i64 %t5969, -8
  %t5971 = inttoptr i64 %t5970 to ptr
  %t5972 = load i64, ptr %t5971
  %t5973 = inttoptr i64 %t5972 to ptr
  %t5974 = call fastcc i64%t5973(i64 %t5969, i64 1, i64 %t5968, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5975 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5975)
  %t5976 = and i64 %t5975, -8
  %t5977 = inttoptr i64 %t5976 to ptr
  %t5978 = load i64, ptr %t5977
  %t5979 = inttoptr i64 %t5978 to ptr
  %t5980 = call fastcc i64%t5979(i64 %t5975, i64 8, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %t5974, i64 1, ptr null)
  %t5981 = call i64 @rt_make_record(i64 %t5962, i64 %t5980)
  ret i64 %t5981
}

define fastcc i64 @"emit.internal:code:%make-binary-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5986 = icmp eq i64 %argc, 4
  br i1 %t5986, label %argok1974, label %arityerr1973
arityerr1973:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.289)
  unreachable
argok1974:
  %t5987 = load i64, ptr @"emit.internal:%port-rtd"
  call void @rt_check_callable(i64 %t5987)
  %t5988 = and i64 %t5987, -8
  %t5989 = inttoptr i64 %t5988 to ptr
  %t5990 = load i64, ptr %t5989
  %t5991 = inttoptr i64 %t5990 to ptr
  %t5992 = call fastcc i64%t5991(i64 %t5987, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5993 = load i64, ptr @"emit.internal:list"
  call void @rt_check_callable(i64 %t5993)
  %t5994 = and i64 %t5993, -8
  %t5995 = inttoptr i64 %t5994 to ptr
  %t5996 = load i64, ptr %t5995
  %t5997 = inttoptr i64 %t5996 to ptr
  %t5998 = call fastcc i64%t5997(i64 %t5993, i64 8, i64 1, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 1, i64 1, i64 257, ptr null)
  %t5999 = call i64 @rt_make_record(i64 %t5992, i64 %t5998)
  ret i64 %t5999
}

define fastcc i64 @"emit.internal:code:%port-buf"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6004 = icmp eq i64 %argc, 1
  br i1 %t6004, label %argok1976, label %arityerr1975
arityerr1975:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.291)
  unreachable
argok1976:
  %t6005 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t6006 = icmp ne i64 %t6005, 1
  br i1 %t6006, label %then1977, label %else1978
then1977:
  ret i64 %t6005
else1978:
  %t6007 = call i64 @rt_read_all_stdin()
  %t6008 = call i64 @rt_record_set(i64 %a0, i64 16, i64 %t6007)
  ret i64 %t6007
}

define i64 @"emit.internal:__init_1"() {
entry:
  %t12 = call ptr @rt_alloc_words(i64 1)
  %t13 = ptrtoint ptr %t12 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:list" to i64), ptr %t12
  %t14 = or i64 %t13, 4
  %t15 = call i64 @rt_root(i64 %t14)
  store i64 %t15, ptr @"emit.internal:list"
  ret i64 17
}

define i64 @"emit.internal:__init_2"() {
entry:
  %t19 = call ptr @rt_alloc_words(i64 1)
  %t20 = ptrtoint ptr %t19 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:caar" to i64), ptr %t19
  %t21 = or i64 %t20, 4
  %t22 = call i64 @rt_root(i64 %t21)
  store i64 %t22, ptr @"emit.internal:caar"
  ret i64 17
}

define i64 @"emit.internal:__init_3"() {
entry:
  %t26 = call ptr @rt_alloc_words(i64 1)
  %t27 = ptrtoint ptr %t26 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:cadr" to i64), ptr %t26
  %t28 = or i64 %t27, 4
  %t29 = call i64 @rt_root(i64 %t28)
  store i64 %t29, ptr @"emit.internal:cadr"
  ret i64 17
}

define i64 @"emit.internal:__init_4"() {
entry:
  %t33 = call ptr @rt_alloc_words(i64 1)
  %t34 = ptrtoint ptr %t33 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:cdar" to i64), ptr %t33
  %t35 = or i64 %t34, 4
  %t36 = call i64 @rt_root(i64 %t35)
  store i64 %t36, ptr @"emit.internal:cdar"
  ret i64 17
}

define i64 @"emit.internal:__init_5"() {
entry:
  %t40 = call ptr @rt_alloc_words(i64 1)
  %t41 = ptrtoint ptr %t40 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:cddr" to i64), ptr %t40
  %t42 = or i64 %t41, 4
  %t43 = call i64 @rt_root(i64 %t42)
  store i64 %t43, ptr @"emit.internal:cddr"
  ret i64 17
}

define i64 @"emit.internal:__init_6"() {
entry:
  %t52 = call ptr @rt_alloc_words(i64 1)
  %t53 = ptrtoint ptr %t52 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:caaar" to i64), ptr %t52
  %t54 = or i64 %t53, 4
  %t55 = call i64 @rt_root(i64 %t54)
  store i64 %t55, ptr @"emit.internal:caaar"
  ret i64 17
}

define i64 @"emit.internal:__init_7"() {
entry:
  %t64 = call ptr @rt_alloc_words(i64 1)
  %t65 = ptrtoint ptr %t64 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:caadr" to i64), ptr %t64
  %t66 = or i64 %t65, 4
  %t67 = call i64 @rt_root(i64 %t66)
  store i64 %t67, ptr @"emit.internal:caadr"
  ret i64 17
}

define i64 @"emit.internal:__init_8"() {
entry:
  %t76 = call ptr @rt_alloc_words(i64 1)
  %t77 = ptrtoint ptr %t76 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:cadar" to i64), ptr %t76
  %t78 = or i64 %t77, 4
  %t79 = call i64 @rt_root(i64 %t78)
  store i64 %t79, ptr @"emit.internal:cadar"
  ret i64 17
}

define i64 @"emit.internal:__init_9"() {
entry:
  %t88 = call ptr @rt_alloc_words(i64 1)
  %t89 = ptrtoint ptr %t88 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:caddr" to i64), ptr %t88
  %t90 = or i64 %t89, 4
  %t91 = call i64 @rt_root(i64 %t90)
  store i64 %t91, ptr @"emit.internal:caddr"
  ret i64 17
}

define i64 @"emit.internal:__init_10"() {
entry:
  %t100 = call ptr @rt_alloc_words(i64 1)
  %t101 = ptrtoint ptr %t100 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:cdaar" to i64), ptr %t100
  %t102 = or i64 %t101, 4
  %t103 = call i64 @rt_root(i64 %t102)
  store i64 %t103, ptr @"emit.internal:cdaar"
  ret i64 17
}

define i64 @"emit.internal:__init_11"() {
entry:
  %t112 = call ptr @rt_alloc_words(i64 1)
  %t113 = ptrtoint ptr %t112 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:cdadr" to i64), ptr %t112
  %t114 = or i64 %t113, 4
  %t115 = call i64 @rt_root(i64 %t114)
  store i64 %t115, ptr @"emit.internal:cdadr"
  ret i64 17
}

define i64 @"emit.internal:__init_12"() {
entry:
  %t124 = call ptr @rt_alloc_words(i64 1)
  %t125 = ptrtoint ptr %t124 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:cddar" to i64), ptr %t124
  %t126 = or i64 %t125, 4
  %t127 = call i64 @rt_root(i64 %t126)
  store i64 %t127, ptr @"emit.internal:cddar"
  ret i64 17
}

define i64 @"emit.internal:__init_13"() {
entry:
  %t136 = call ptr @rt_alloc_words(i64 1)
  %t137 = ptrtoint ptr %t136 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:cdddr" to i64), ptr %t136
  %t138 = or i64 %t137, 4
  %t139 = call i64 @rt_root(i64 %t138)
  store i64 %t139, ptr @"emit.internal:cdddr"
  ret i64 17
}

define i64 @"emit.internal:__init_14"() {
entry:
  %t159 = call ptr @rt_alloc_words(i64 1)
  %t160 = ptrtoint ptr %t159 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:length" to i64), ptr %t159
  %t161 = or i64 %t160, 4
  %t162 = call i64 @rt_root(i64 %t161)
  store i64 %t162, ptr @"emit.internal:length"
  ret i64 17
}

define i64 @"emit.internal:__init_15"() {
entry:
  %t176 = call ptr @rt_alloc_words(i64 1)
  %t177 = ptrtoint ptr %t176 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:reverse" to i64), ptr %t176
  %t178 = or i64 %t177, 4
  %t179 = call i64 @rt_root(i64 %t178)
  store i64 %t179, ptr @"emit.internal:reverse"
  ret i64 17
}

define i64 @"emit.internal:__init_16"() {
entry:
  %t206 = call ptr @rt_alloc_words(i64 1)
  %t207 = ptrtoint ptr %t206 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:filter" to i64), ptr %t206
  %t208 = or i64 %t207, 4
  %t209 = call i64 @rt_root(i64 %t208)
  store i64 %t209, ptr @"emit.internal:filter"
  ret i64 17
}

define i64 @"emit.internal:__init_17"() {
entry:
  %t226 = call ptr @rt_alloc_words(i64 1)
  %t227 = ptrtoint ptr %t226 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:fold-right" to i64), ptr %t226
  %t228 = or i64 %t227, 4
  %t229 = call i64 @rt_root(i64 %t228)
  store i64 %t229, ptr @"emit.internal:fold-right"
  ret i64 17
}

define i64 @"emit.internal:__init_18"() {
entry:
  %t238 = call ptr @rt_alloc_words(i64 1)
  %t239 = ptrtoint ptr %t238 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:cadddr" to i64), ptr %t238
  %t240 = or i64 %t239, 4
  %t241 = call i64 @rt_root(i64 %t240)
  store i64 %t241, ptr @"emit.internal:cadddr"
  ret i64 17
}

define i64 @"emit.internal:__init_19"() {
entry:
  %t278 = call ptr @rt_alloc_words(i64 1)
  %t279 = ptrtoint ptr %t278 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:iota" to i64), ptr %t278
  %t280 = or i64 %t279, 4
  %t281 = call i64 @rt_root(i64 %t280)
  store i64 %t281, ptr @"emit.internal:iota"
  ret i64 17
}

define i64 @"emit.internal:__init_20"() {
entry:
  %t284 = call ptr @rt_alloc_words(i64 1)
  %t285 = ptrtoint ptr %t284 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:void" to i64), ptr %t284
  %t286 = or i64 %t285, 4
  %t287 = call i64 @rt_root(i64 %t286)
  store i64 %t287, ptr @"emit.internal:void"
  ret i64 17
}

define i64 @"emit.internal:__init_21"() {
entry:
  %t376 = call ptr @rt_alloc_words(i64 1)
  %t377 = ptrtoint ptr %t376 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:%digit-in-radix" to i64), ptr %t376
  %t378 = or i64 %t377, 4
  %t379 = call i64 @rt_root(i64 %t378)
  store i64 %t379, ptr @"emit.internal:%digit-in-radix"
  ret i64 17
}

define i64 @"emit.internal:__init_22"() {
entry:
  %t428 = call ptr @rt_alloc_words(i64 1)
  %t429 = ptrtoint ptr %t428 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:%radix-digits" to i64), ptr %t428
  %t430 = or i64 %t429, 4
  %t431 = call i64 @rt_root(i64 %t430)
  store i64 %t431, ptr @"emit.internal:%radix-digits"
  ret i64 17
}

define i64 @"emit.internal:__init_23"() {
entry:
  %t498 = call ptr @rt_alloc_words(i64 1)
  %t499 = ptrtoint ptr %t498 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:%string->int" to i64), ptr %t498
  %t500 = or i64 %t499, 4
  %t501 = call i64 @rt_root(i64 %t500)
  store i64 %t501, ptr @"emit.internal:%string->int"
  ret i64 17
}

define i64 @"emit.internal:__init_24"() {
entry:
  %t502 = call i64 @rt_root(i64 2)
  store i64 %t502, ptr @"emit.internal:*winds*"
  ret i64 17
}

define i64 @"emit.internal:__init_25"() {
entry:
  %t527 = call ptr @rt_alloc_words(i64 1)
  %t528 = ptrtoint ptr %t527 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:%unwind-to" to i64), ptr %t527
  %t529 = or i64 %t528, 4
  %t530 = call i64 @rt_root(i64 %t529)
  store i64 %t530, ptr @"emit.internal:%unwind-to"
  ret i64 17
}

define i64 @"emit.internal:__init_26"() {
entry:
  %t538 = call ptr @rt_alloc_words(i64 1)
  %t539 = ptrtoint ptr %t538 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:unwind-all!" to i64), ptr %t538
  %t540 = or i64 %t539, 4
  %t541 = call i64 @rt_root(i64 %t540)
  store i64 %t541, ptr @"emit.internal:unwind-all!"
  ret i64 17
}

define i64 @"emit.internal:__init_27"() {
entry:
  %t653 = call ptr @rt_alloc_words(i64 1)
  %t654 = ptrtoint ptr %t653 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:dynamic-wind" to i64), ptr %t653
  %t655 = or i64 %t654, 4
  %t656 = call i64 @rt_root(i64 %t655)
  store i64 %t656, ptr @"emit.internal:dynamic-wind"
  ret i64 17
}

define i64 @"emit.internal:__init_28"() {
entry:
  %t694 = call ptr @rt_alloc_words(i64 1)
  %t695 = ptrtoint ptr %t694 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:list->vector" to i64), ptr %t694
  %t696 = or i64 %t695, 4
  %t697 = call i64 @rt_root(i64 %t696)
  store i64 %t697, ptr @"emit.internal:list->vector"
  ret i64 17
}

define i64 @"emit.internal:__init_29"() {
entry:
  %t735 = call ptr @rt_alloc_words(i64 1)
  %t736 = ptrtoint ptr %t735 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:list->bytevector" to i64), ptr %t735
  %t737 = or i64 %t736, 4
  %t738 = call i64 @rt_root(i64 %t737)
  store i64 %t738, ptr @"emit.internal:list->bytevector"
  ret i64 17
}

define i64 @"emit.internal:__init_30"() {
entry:
  %t766 = call ptr @rt_alloc_words(i64 1)
  %t767 = ptrtoint ptr %t766 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:values" to i64), ptr %t766
  %t768 = or i64 %t767, 4
  %t769 = call i64 @rt_root(i64 %t768)
  store i64 %t769, ptr @"emit.internal:values"
  ret i64 17
}

define i64 @"emit.internal:__init_31"() {
entry:
  %t811 = call ptr @rt_alloc_words(i64 1)
  %t812 = ptrtoint ptr %t811 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:call-with-values" to i64), ptr %t811
  %t813 = or i64 %t812, 4
  %t814 = call i64 @rt_root(i64 %t813)
  store i64 %t814, ptr @"emit.internal:call-with-values"
  ret i64 17
}

define i64 @"emit.internal:__init_32"() {
entry:
  %t864 = call ptr @rt_alloc_words(i64 1)
  %t865 = ptrtoint ptr %t864 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-ws?" to i64), ptr %t864
  %t866 = or i64 %t865, 4
  %t867 = call i64 @rt_root(i64 %t866)
  store i64 %t867, ptr @"emit.internal:rd-ws?"
  ret i64 17
}

define i64 @"emit.internal:__init_33"() {
entry:
  %t885 = call ptr @rt_alloc_words(i64 1)
  %t886 = ptrtoint ptr %t885 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-digit?" to i64), ptr %t885
  %t887 = or i64 %t886, 4
  %t888 = call i64 @rt_root(i64 %t887)
  store i64 %t888, ptr @"emit.internal:rd-digit?"
  ret i64 17
}

define i64 @"emit.internal:__init_34"() {
entry:
  %t945 = call ptr @rt_alloc_words(i64 1)
  %t946 = ptrtoint ptr %t945 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-delim?" to i64), ptr %t945
  %t947 = or i64 %t946, 4
  %t948 = call i64 @rt_root(i64 %t947)
  store i64 %t948, ptr @"emit.internal:rd-delim?"
  ret i64 17
}

define i64 @"emit.internal:__init_35"() {
entry:
  %t958 = call ptr @rt_alloc_words(i64 1)
  %t959 = ptrtoint ptr %t958 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-fail-code" to i64), ptr %t958
  %t960 = or i64 %t959, 4
  %t961 = call i64 @rt_root(i64 %t960)
  store i64 %t961, ptr @"emit.internal:rd-fail-code"
  ret i64 17
}

define i64 @"emit.internal:__init_36"() {
entry:
  %t970 = call ptr @rt_alloc_words(i64 1)
  %t971 = ptrtoint ptr %t970 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-fail?" to i64), ptr %t970
  %t972 = or i64 %t971, 4
  %t973 = call i64 @rt_root(i64 %t972)
  store i64 %t973, ptr @"emit.internal:rd-fail?"
  ret i64 17
}

define i64 @"emit.internal:__init_37"() {
entry:
  %t991 = call ptr @rt_alloc_words(i64 1)
  %t992 = ptrtoint ptr %t991 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-fail-pos" to i64), ptr %t991
  %t993 = or i64 %t992, 4
  %t994 = call i64 @rt_root(i64 %t993)
  store i64 %t994, ptr @"emit.internal:rd-fail-pos"
  ret i64 17
}

define i64 @"emit.internal:__init_38"() {
entry:
  %t1003 = call ptr @rt_alloc_words(i64 1)
  %t1004 = ptrtoint ptr %t1003 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-fail" to i64), ptr %t1003
  %t1005 = or i64 %t1004, 4
  %t1006 = call i64 @rt_root(i64 %t1005)
  store i64 %t1006, ptr @"emit.internal:rd-fail"
  ret i64 17
}

define i64 @"emit.internal:__init_39"() {
entry:
  %t1044 = call ptr @rt_alloc_words(i64 1)
  %t1045 = ptrtoint ptr %t1044 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-state" to i64), ptr %t1044
  %t1046 = or i64 %t1045, 4
  %t1047 = call i64 @rt_root(i64 %t1046)
  store i64 %t1047, ptr @"emit.internal:rd-state"
  ret i64 17
}

define i64 @"emit.internal:__init_40"() {
entry:
  %t1073 = call ptr @rt_alloc_words(i64 1)
  %t1074 = ptrtoint ptr %t1073 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-state-from-cell" to i64), ptr %t1073
  %t1075 = or i64 %t1074, 4
  %t1076 = call i64 @rt_root(i64 %t1075)
  store i64 %t1076, ptr @"emit.internal:rd-state-from-cell"
  ret i64 17
}

define i64 @"emit.internal:__init_41"() {
entry:
  %t1085 = call ptr @rt_alloc_words(i64 1)
  %t1086 = ptrtoint ptr %t1085 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-state-child" to i64), ptr %t1085
  %t1087 = or i64 %t1086, 4
  %t1088 = call i64 @rt_root(i64 %t1087)
  store i64 %t1088, ptr @"emit.internal:rd-state-child"
  ret i64 17
}

define i64 @"emit.internal:__init_42"() {
entry:
  %t1092 = call ptr @rt_alloc_words(i64 1)
  %t1093 = ptrtoint ptr %t1092 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-fold?" to i64), ptr %t1092
  %t1094 = or i64 %t1093, 4
  %t1095 = call i64 @rt_root(i64 %t1094)
  store i64 %t1095, ptr @"emit.internal:rd-fold?"
  ret i64 17
}

define i64 @"emit.internal:__init_43"() {
entry:
  %t1099 = call ptr @rt_alloc_words(i64 1)
  %t1100 = ptrtoint ptr %t1099 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-set-fold!" to i64), ptr %t1099
  %t1101 = or i64 %t1100, 4
  %t1102 = call i64 @rt_root(i64 %t1101)
  store i64 %t1102, ptr @"emit.internal:rd-set-fold!"
  ret i64 17
}

define i64 @"emit.internal:__init_44"() {
entry:
  %t1193 = call ptr @rt_alloc_words(i64 1)
  %t1194 = ptrtoint ptr %t1193 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-match-at?" to i64), ptr %t1193
  %t1195 = or i64 %t1194, 4
  %t1196 = call i64 @rt_root(i64 %t1195)
  store i64 %t1196, ptr @"emit.internal:rd-match-at?"
  ret i64 17
}

define i64 @"emit.internal:__init_45"() {
entry:
  %t1231 = call ptr @rt_alloc_words(i64 1)
  %t1232 = ptrtoint ptr %t1231 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-directive-end" to i64), ptr %t1231
  %t1233 = or i64 %t1232, 4
  %t1234 = call i64 @rt_root(i64 %t1233)
  store i64 %t1234, ptr @"emit.internal:rd-directive-end"
  ret i64 17
}

define i64 @"emit.internal:__init_46"() {
entry:
  %t1276 = call ptr @rt_alloc_words(i64 1)
  %t1277 = ptrtoint ptr %t1276 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-skip-line" to i64), ptr %t1276
  %t1278 = or i64 %t1277, 4
  %t1279 = call i64 @rt_root(i64 %t1278)
  store i64 %t1279, ptr @"emit.internal:rd-skip-line"
  ret i64 17
}

define i64 @"emit.internal:__init_47"() {
entry:
  %t1324 = call ptr @rt_alloc_words(i64 1)
  %t1325 = ptrtoint ptr %t1324 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-block-open?" to i64), ptr %t1324
  %t1326 = or i64 %t1325, 4
  %t1327 = call i64 @rt_root(i64 %t1326)
  store i64 %t1327, ptr @"emit.internal:rd-block-open?"
  ret i64 17
}

define i64 @"emit.internal:__init_48"() {
entry:
  %t1471 = call ptr @rt_alloc_words(i64 1)
  %t1472 = ptrtoint ptr %t1471 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-skip-block" to i64), ptr %t1471
  %t1473 = or i64 %t1472, 4
  %t1474 = call i64 @rt_root(i64 %t1473)
  store i64 %t1474, ptr @"emit.internal:rd-skip-block"
  ret i64 17
}

define i64 @"emit.internal:__init_49"() {
entry:
  %t1627 = call ptr @rt_alloc_words(i64 1)
  %t1628 = ptrtoint ptr %t1627 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-skip-ws" to i64), ptr %t1627
  %t1629 = or i64 %t1628, 4
  %t1630 = call i64 @rt_root(i64 %t1629)
  store i64 %t1630, ptr @"emit.internal:rd-skip-ws"
  ret i64 17
}

define i64 @"emit.internal:__init_50"() {
entry:
  %t1662 = call ptr @rt_alloc_words(i64 1)
  %t1663 = ptrtoint ptr %t1662 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-token-end" to i64), ptr %t1662
  %t1664 = or i64 %t1663, 4
  %t1665 = call i64 @rt_root(i64 %t1664)
  store i64 %t1665, ptr @"emit.internal:rd-token-end"
  ret i64 17
}

define i64 @"emit.internal:__init_51"() {
entry:
  %t1697 = call ptr @rt_alloc_words(i64 1)
  %t1698 = ptrtoint ptr %t1697 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-all-digits?" to i64), ptr %t1697
  %t1699 = or i64 %t1698, 4
  %t1700 = call i64 @rt_root(i64 %t1699)
  store i64 %t1700, ptr @"emit.internal:rd-all-digits?"
  ret i64 17
}

define i64 @"emit.internal:__init_52"() {
entry:
  %t1758 = call ptr @rt_alloc_words(i64 1)
  %t1759 = ptrtoint ptr %t1758 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-numeric?" to i64), ptr %t1758
  %t1760 = or i64 %t1759, 4
  %t1761 = call i64 @rt_root(i64 %t1760)
  store i64 %t1761, ptr @"emit.internal:rd-numeric?"
  ret i64 17
}

define i64 @"emit.internal:__init_53"() {
entry:
  %t1812 = call ptr @rt_alloc_words(i64 1)
  %t1813 = ptrtoint ptr %t1812 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-digits" to i64), ptr %t1812
  %t1814 = or i64 %t1813, 4
  %t1815 = call i64 @rt_root(i64 %t1814)
  store i64 %t1815, ptr @"emit.internal:rd-digits"
  ret i64 17
}

define i64 @"emit.internal:__init_54"() {
entry:
  %t1866 = call ptr @rt_alloc_words(i64 1)
  %t1867 = ptrtoint ptr %t1866 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-digits-neg" to i64), ptr %t1866
  %t1868 = or i64 %t1867, 4
  %t1869 = call i64 @rt_root(i64 %t1868)
  store i64 %t1869, ptr @"emit.internal:rd-digits-neg"
  ret i64 17
}

define i64 @"emit.internal:__init_55"() {
entry:
  %t1908 = call ptr @rt_alloc_words(i64 1)
  %t1909 = ptrtoint ptr %t1908 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-parse-int" to i64), ptr %t1908
  %t1910 = or i64 %t1909, 4
  %t1911 = call i64 @rt_root(i64 %t1910)
  store i64 %t1911, ptr @"emit.internal:rd-parse-int"
  ret i64 17
}

define i64 @"emit.internal:__init_56"() {
entry:
  %t1921 = call ptr @rt_alloc_words(i64 1)
  %t1922 = ptrtoint ptr %t1921 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-dotchar?" to i64), ptr %t1921
  %t1923 = or i64 %t1922, 4
  %t1924 = call i64 @rt_root(i64 %t1923)
  store i64 %t1924, ptr @"emit.internal:rd-dotchar?"
  ret i64 17
}

define i64 @"emit.internal:__init_57"() {
entry:
  %t1942 = call ptr @rt_alloc_words(i64 1)
  %t1943 = ptrtoint ptr %t1942 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-exp-char?" to i64), ptr %t1942
  %t1944 = or i64 %t1943, 4
  %t1945 = call i64 @rt_root(i64 %t1944)
  store i64 %t1945, ptr @"emit.internal:rd-exp-char?"
  ret i64 17
}

define i64 @"emit.internal:__init_58"() {
entry:
  %t1963 = call ptr @rt_alloc_words(i64 1)
  %t1964 = ptrtoint ptr %t1963 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-sign-char?" to i64), ptr %t1963
  %t1965 = or i64 %t1964, 4
  %t1966 = call i64 @rt_root(i64 %t1965)
  store i64 %t1966, ptr @"emit.internal:rd-sign-char?"
  ret i64 17
}

define i64 @"emit.internal:__init_59"() {
entry:
  %t1999 = call ptr @rt_alloc_words(i64 1)
  %t2000 = ptrtoint ptr %t1999 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-scan-digits" to i64), ptr %t1999
  %t2001 = or i64 %t2000, 4
  %t2002 = call i64 @rt_root(i64 %t2001)
  store i64 %t2002, ptr @"emit.internal:rd-scan-digits"
  ret i64 17
}

define i64 @"emit.internal:__init_60"() {
entry:
  %t2191 = call ptr @rt_alloc_words(i64 1)
  %t2192 = ptrtoint ptr %t2191 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-flonum?" to i64), ptr %t2191
  %t2193 = or i64 %t2192, 4
  %t2194 = call i64 @rt_root(i64 %t2193)
  store i64 %t2194, ptr @"emit.internal:rd-flonum?"
  ret i64 17
}

define i64 @"emit.internal:__init_61"() {
entry:
  %t2262 = call ptr @rt_alloc_words(i64 1)
  %t2263 = ptrtoint ptr %t2262 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-ci=?" to i64), ptr %t2262
  %t2264 = or i64 %t2263, 4
  %t2265 = call i64 @rt_root(i64 %t2264)
  store i64 %t2265, ptr @"emit.internal:rd-ci=?"
  ret i64 17
}

define i64 @"emit.internal:__init_62"() {
entry:
  %t2297 = call ptr @rt_alloc_words(i64 1)
  %t2298 = ptrtoint ptr %t2297 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-nonfinite" to i64), ptr %t2297
  %t2299 = or i64 %t2298, 4
  %t2300 = call i64 @rt_root(i64 %t2299)
  store i64 %t2300, ptr @"emit.internal:rd-nonfinite"
  ret i64 17
}

define i64 @"emit.internal:__init_63"() {
entry:
  %t2371 = call ptr @rt_alloc_words(i64 1)
  %t2372 = ptrtoint ptr %t2371 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-radix-letter" to i64), ptr %t2371
  %t2373 = or i64 %t2372, 4
  %t2374 = call i64 @rt_root(i64 %t2373)
  store i64 %t2374, ptr @"emit.internal:rd-radix-letter"
  ret i64 17
}

define i64 @"emit.internal:__init_64"() {
entry:
  %t2411 = call ptr @rt_alloc_words(i64 1)
  %t2412 = ptrtoint ptr %t2411 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-exactness-letter" to i64), ptr %t2411
  %t2413 = or i64 %t2412, 4
  %t2414 = call i64 @rt_root(i64 %t2413)
  store i64 %t2414, ptr @"emit.internal:rd-exactness-letter"
  ret i64 17
}

define i64 @"emit.internal:__init_65"() {
entry:
  %t2515 = call ptr @rt_alloc_words(i64 1)
  %t2516 = ptrtoint ptr %t2515 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-scan-prefixes" to i64), ptr %t2515
  %t2517 = or i64 %t2516, 4
  %t2518 = call i64 @rt_root(i64 %t2517)
  store i64 %t2518, ptr @"emit.internal:rd-scan-prefixes"
  ret i64 17
}

define i64 @"emit.internal:__init_66"() {
entry:
  %t2551 = call ptr @rt_alloc_words(i64 1)
  %t2552 = ptrtoint ptr %t2551 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-radix-scan" to i64), ptr %t2551
  %t2553 = or i64 %t2552, 4
  %t2554 = call i64 @rt_root(i64 %t2553)
  store i64 %t2554, ptr @"emit.internal:rd-radix-scan"
  ret i64 17
}

define i64 @"emit.internal:__init_67"() {
entry:
  %t2651 = call ptr @rt_alloc_words(i64 1)
  %t2652 = ptrtoint ptr %t2651 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-rational-body?" to i64), ptr %t2651
  %t2653 = or i64 %t2652, 4
  %t2654 = call i64 @rt_root(i64 %t2653)
  store i64 %t2654, ptr @"emit.internal:rd-rational-body?"
  ret i64 17
}

define i64 @"emit.internal:__init_68"() {
entry:
  %t2680 = call ptr @rt_alloc_words(i64 1)
  %t2681 = ptrtoint ptr %t2680 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-exactness-apply" to i64), ptr %t2680
  %t2682 = or i64 %t2681, 4
  %t2683 = call i64 @rt_root(i64 %t2682)
  store i64 %t2683, ptr @"emit.internal:rd-exactness-apply"
  ret i64 17
}

define i64 @"emit.internal:__init_69"() {
entry:
  %t2766 = call ptr @rt_alloc_words(i64 1)
  %t2767 = ptrtoint ptr %t2766 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-body-number" to i64), ptr %t2766
  %t2768 = or i64 %t2767, 4
  %t2769 = call i64 @rt_root(i64 %t2768)
  store i64 %t2769, ptr @"emit.internal:rd-body-number"
  ret i64 17
}

define i64 @"emit.internal:__init_70"() {
entry:
  %t2852 = call ptr @rt_alloc_words(i64 1)
  %t2853 = ptrtoint ptr %t2852 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-number" to i64), ptr %t2852
  %t2854 = or i64 %t2853, 4
  %t2855 = call i64 @rt_root(i64 %t2854)
  store i64 %t2855, ptr @"emit.internal:rd-number"
  ret i64 17
}

define i64 @"emit.internal:__init_71"() {
entry:
  %t2862 = call ptr @rt_alloc_words(i64 1)
  %t2863 = ptrtoint ptr %t2862 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-number-reason?" to i64), ptr %t2862
  %t2864 = or i64 %t2863, 4
  %t2865 = call i64 @rt_root(i64 %t2864)
  store i64 %t2865, ptr @"emit.internal:rd-number-reason?"
  ret i64 17
}

define i64 @"emit.internal:__init_72"() {
entry:
  %t2894 = call ptr @rt_alloc_words(i64 1)
  %t2895 = ptrtoint ptr %t2894 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-fold-char" to i64), ptr %t2894
  %t2896 = or i64 %t2895, 4
  %t2897 = call i64 @rt_root(i64 %t2896)
  store i64 %t2897, ptr @"emit.internal:rd-fold-char"
  ret i64 17
}

define i64 @"emit.internal:__init_73"() {
entry:
  %t2948 = call ptr @rt_alloc_words(i64 1)
  %t2949 = ptrtoint ptr %t2948 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-fold-token" to i64), ptr %t2948
  %t2950 = or i64 %t2949, 4
  %t2951 = call i64 @rt_root(i64 %t2950)
  store i64 %t2951, ptr @"emit.internal:rd-fold-token"
  ret i64 17
}

define i64 @"emit.internal:__init_74"() {
entry:
  %t3014 = call ptr @rt_alloc_words(i64 1)
  %t3015 = ptrtoint ptr %t3014 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-atom" to i64), ptr %t3014
  %t3016 = or i64 %t3015, 4
  %t3017 = call i64 @rt_root(i64 %t3016)
  store i64 %t3017, ptr @"emit.internal:rd-atom"
  ret i64 17
}

define i64 @"emit.internal:__init_75"() {
entry:
  %t3061 = call ptr @rt_alloc_words(i64 1)
  %t3062 = ptrtoint ptr %t3061 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-token-at" to i64), ptr %t3061
  %t3063 = or i64 %t3062, 4
  %t3064 = call i64 @rt_root(i64 %t3063)
  store i64 %t3064, ptr @"emit.internal:rd-token-at"
  ret i64 17
}

define i64 @"emit.internal:__init_76"() {
entry:
  %t3142 = call ptr @rt_alloc_words(i64 1)
  %t3143 = ptrtoint ptr %t3142 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-hex-digit" to i64), ptr %t3142
  %t3144 = or i64 %t3143, 4
  %t3145 = call i64 @rt_root(i64 %t3144)
  store i64 %t3145, ptr @"emit.internal:rd-hex-digit"
  ret i64 17
}

define i64 @"emit.internal:__init_77"() {
entry:
  %t3199 = call ptr @rt_alloc_words(i64 1)
  %t3200 = ptrtoint ptr %t3199 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-hex-digit?" to i64), ptr %t3199
  %t3201 = or i64 %t3200, 4
  %t3202 = call i64 @rt_root(i64 %t3201)
  store i64 %t3202, ptr @"emit.internal:rd-hex-digit?"
  ret i64 17
}

define i64 @"emit.internal:__init_78"() {
entry:
  %t3270 = call ptr @rt_alloc_words(i64 1)
  %t3271 = ptrtoint ptr %t3270 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-hex" to i64), ptr %t3270
  %t3272 = or i64 %t3271, 4
  %t3273 = call i64 @rt_root(i64 %t3272)
  store i64 %t3273, ptr @"emit.internal:rd-hex"
  ret i64 17
}

define i64 @"emit.internal:__init_79"() {
entry:
  %t3321 = call ptr @rt_alloc_words(i64 1)
  %t3322 = ptrtoint ptr %t3321 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-str-esc" to i64), ptr %t3321
  %t3323 = or i64 %t3322, 4
  %t3324 = call i64 @rt_root(i64 %t3323)
  store i64 %t3324, ptr @"emit.internal:rd-str-esc"
  ret i64 17
}

define i64 @"emit.internal:__init_80"() {
entry:
  %t3367 = call ptr @rt_alloc_words(i64 1)
  %t3368 = ptrtoint ptr %t3367 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-intraline" to i64), ptr %t3367
  %t3369 = or i64 %t3368, 4
  %t3370 = call i64 @rt_root(i64 %t3369)
  store i64 %t3370, ptr @"emit.internal:rd-intraline"
  ret i64 17
}

define i64 @"emit.internal:__init_81"() {
entry:
  %t3484 = call ptr @rt_alloc_words(i64 1)
  %t3485 = ptrtoint ptr %t3484 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-line-continuation" to i64), ptr %t3484
  %t3486 = or i64 %t3485, 4
  %t3487 = call i64 @rt_root(i64 %t3486)
  store i64 %t3487, ptr @"emit.internal:rd-line-continuation"
  ret i64 17
}

define i64 @"emit.internal:__init_82"() {
entry:
  %t3698 = call ptr @rt_alloc_words(i64 1)
  %t3699 = ptrtoint ptr %t3698 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-string" to i64), ptr %t3698
  %t3700 = or i64 %t3699, 4
  %t3701 = call i64 @rt_root(i64 %t3700)
  store i64 %t3701, ptr @"emit.internal:rd-string"
  ret i64 17
}

define i64 @"emit.internal:__init_83"() {
entry:
  %t3730 = call ptr @rt_alloc_words(i64 1)
  %t3731 = ptrtoint ptr %t3730 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-label-find" to i64), ptr %t3730
  %t3732 = or i64 %t3731, 4
  %t3733 = call i64 @rt_root(i64 %t3732)
  store i64 %t3733, ptr @"emit.internal:rd-label-find"
  ret i64 17
}

define i64 @"emit.internal:__init_84"() {
entry:
  %t3752 = call ptr @rt_alloc_words(i64 1)
  %t3753 = ptrtoint ptr %t3752 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-label-add!" to i64), ptr %t3752
  %t3754 = or i64 %t3753, 4
  %t3755 = call i64 @rt_root(i64 %t3754)
  store i64 %t3755, ptr @"emit.internal:rd-label-add!"
  ret i64 17
}

define i64 @"emit.internal:__init_85"() {
entry:
  %t3770 = call ptr @rt_alloc_words(i64 1)
  %t3771 = ptrtoint ptr %t3770 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-placeholder" to i64), ptr %t3770
  %t3772 = or i64 %t3771, 4
  %t3773 = call i64 @rt_root(i64 %t3772)
  store i64 %t3773, ptr @"emit.internal:rd-placeholder"
  ret i64 17
}

define i64 @"emit.internal:__init_86"() {
entry:
  %t3789 = call ptr @rt_alloc_words(i64 1)
  %t3790 = ptrtoint ptr %t3789 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-placeholder?" to i64), ptr %t3789
  %t3791 = or i64 %t3790, 4
  %t3792 = call i64 @rt_root(i64 %t3791)
  store i64 %t3792, ptr @"emit.internal:rd-placeholder?"
  ret i64 17
}

define i64 @"emit.internal:__init_87"() {
entry:
  %t3795 = call ptr @rt_alloc_words(i64 1)
  %t3796 = ptrtoint ptr %t3795 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-placeholder-entry" to i64), ptr %t3795
  %t3797 = or i64 %t3796, 4
  %t3798 = call i64 @rt_root(i64 %t3797)
  store i64 %t3798, ptr @"emit.internal:rd-placeholder-entry"
  ret i64 17
}

define i64 @"emit.internal:__init_88"() {
entry:
  %t3812 = call ptr @rt_alloc_words(i64 1)
  %t3813 = ptrtoint ptr %t3812 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-seen?" to i64), ptr %t3812
  %t3814 = or i64 %t3813, 4
  %t3815 = call i64 @rt_root(i64 %t3814)
  store i64 %t3815, ptr @"emit.internal:rd-seen?"
  ret i64 17
}

define i64 @"emit.internal:__init_89"() {
entry:
  %t3848 = call ptr @rt_alloc_words(i64 1)
  %t3849 = ptrtoint ptr %t3848 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-label-scan" to i64), ptr %t3848
  %t3850 = or i64 %t3849, 4
  %t3851 = call i64 @rt_root(i64 %t3850)
  store i64 %t3851, ptr @"emit.internal:rd-label-scan"
  ret i64 17
}

define i64 @"emit.internal:__init_90"() {
entry:
  %t3970 = call ptr @rt_alloc_words(i64 1)
  %t3971 = ptrtoint ptr %t3970 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-resolve" to i64), ptr %t3970
  %t3972 = or i64 %t3971, 4
  %t3973 = call i64 @rt_root(i64 %t3972)
  store i64 %t3973, ptr @"emit.internal:rd-resolve"
  ret i64 17
}

define i64 @"emit.internal:__init_91"() {
entry:
  %t3992 = call ptr @rt_alloc_words(i64 1)
  %t3993 = ptrtoint ptr %t3992 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-finish" to i64), ptr %t3992
  %t3994 = or i64 %t3993, 4
  %t3995 = call i64 @rt_root(i64 %t3994)
  store i64 %t3995, ptr @"emit.internal:rd-finish"
  ret i64 17
}

define i64 @"emit.internal:__init_92"() {
entry:
  %t4261 = call ptr @rt_alloc_words(i64 1)
  %t4262 = ptrtoint ptr %t4261 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-label" to i64), ptr %t4261
  %t4263 = or i64 %t4262, 4
  %t4264 = call i64 @rt_root(i64 %t4263)
  store i64 %t4264, ptr @"emit.internal:rd-label"
  ret i64 17
}

define i64 @"emit.internal:__init_93"() {
entry:
  %t4668 = call ptr @rt_alloc_words(i64 1)
  %t4669 = ptrtoint ptr %t4668 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-hash" to i64), ptr %t4668
  %t4670 = or i64 %t4669, 4
  %t4671 = call i64 @rt_root(i64 %t4670)
  store i64 %t4671, ptr @"emit.internal:rd-hash"
  ret i64 17
}

define i64 @"emit.internal:__init_94"() {
entry:
  %t4725 = call ptr @rt_alloc_words(i64 1)
  %t4726 = ptrtoint ptr %t4725 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-char-name" to i64), ptr %t4725
  %t4727 = or i64 %t4726, 4
  %t4728 = call i64 @rt_root(i64 %t4727)
  store i64 %t4728, ptr @"emit.internal:rd-char-name"
  ret i64 17
}

define i64 @"emit.internal:__init_95"() {
entry:
  %t4805 = call ptr @rt_alloc_words(i64 1)
  %t4806 = ptrtoint ptr %t4805 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-char-hex" to i64), ptr %t4805
  %t4807 = or i64 %t4806, 4
  %t4808 = call i64 @rt_root(i64 %t4807)
  store i64 %t4808, ptr @"emit.internal:rd-char-hex"
  ret i64 17
}

define i64 @"emit.internal:__init_96"() {
entry:
  %t4890 = call ptr @rt_alloc_words(i64 1)
  %t4891 = ptrtoint ptr %t4890 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-char" to i64), ptr %t4890
  %t4892 = or i64 %t4891, 4
  %t4893 = call i64 @rt_root(i64 %t4892)
  store i64 %t4893, ptr @"emit.internal:rd-char"
  ret i64 17
}

define i64 @"emit.internal:__init_97"() {
entry:
  %t5062 = call ptr @rt_alloc_words(i64 1)
  %t5063 = ptrtoint ptr %t5062 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-bar" to i64), ptr %t5062
  %t5064 = or i64 %t5063, 4
  %t5065 = call i64 @rt_root(i64 %t5064)
  store i64 %t5065, ptr @"emit.internal:rd-bar"
  ret i64 17
}

define i64 @"emit.internal:__init_98"() {
entry:
  %t5097 = call ptr @rt_alloc_words(i64 1)
  %t5098 = ptrtoint ptr %t5097 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-quote" to i64), ptr %t5097
  %t5099 = or i64 %t5098, 4
  %t5100 = call i64 @rt_root(i64 %t5099)
  store i64 %t5100, ptr @"emit.internal:rd-quote"
  ret i64 17
}

define i64 @"emit.internal:__init_99"() {
entry:
  %t5132 = call ptr @rt_alloc_words(i64 1)
  %t5133 = ptrtoint ptr %t5132 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-quasi" to i64), ptr %t5132
  %t5134 = or i64 %t5133, 4
  %t5135 = call i64 @rt_root(i64 %t5134)
  store i64 %t5135, ptr @"emit.internal:rd-quasi"
  ret i64 17
}

define i64 @"emit.internal:__init_100"() {
entry:
  %t5224 = call ptr @rt_alloc_words(i64 1)
  %t5225 = ptrtoint ptr %t5224 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-unquote" to i64), ptr %t5224
  %t5226 = or i64 %t5225, 4
  %t5227 = call i64 @rt_root(i64 %t5226)
  store i64 %t5227, ptr @"emit.internal:rd-unquote"
  ret i64 17
}

define i64 @"emit.internal:__init_101"() {
entry:
  %t5268 = call ptr @rt_alloc_words(i64 1)
  %t5269 = ptrtoint ptr %t5268 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-dot?" to i64), ptr %t5268
  %t5270 = or i64 %t5269, 4
  %t5271 = call i64 @rt_root(i64 %t5270)
  store i64 %t5271, ptr @"emit.internal:rd-dot?"
  ret i64 17
}

define i64 @"emit.internal:__init_102"() {
entry:
  %t5284 = call ptr @rt_alloc_words(i64 1)
  %t5285 = ptrtoint ptr %t5284 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-append-reverse" to i64), ptr %t5284
  %t5286 = or i64 %t5285, 4
  %t5287 = call i64 @rt_root(i64 %t5286)
  store i64 %t5287, ptr @"emit.internal:rd-append-reverse"
  ret i64 17
}

define i64 @"emit.internal:__init_103"() {
entry:
  %t5332 = call ptr @rt_alloc_words(i64 1)
  %t5333 = ptrtoint ptr %t5332 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-datum-comment?" to i64), ptr %t5332
  %t5334 = or i64 %t5333, 4
  %t5335 = call i64 @rt_root(i64 %t5334)
  store i64 %t5335, ptr @"emit.internal:rd-datum-comment?"
  ret i64 17
}

define i64 @"emit.internal:__init_104"() {
entry:
  %t5536 = call ptr @rt_alloc_words(i64 1)
  %t5537 = ptrtoint ptr %t5536 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-list" to i64), ptr %t5536
  %t5538 = or i64 %t5537, 4
  %t5539 = call i64 @rt_root(i64 %t5538)
  store i64 %t5539, ptr @"emit.internal:rd-list"
  ret i64 17
}

define i64 @"emit.internal:__init_105"() {
entry:
  %t5669 = call ptr @rt_alloc_words(i64 1)
  %t5670 = ptrtoint ptr %t5669 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-list-close" to i64), ptr %t5669
  %t5671 = or i64 %t5670, 4
  %t5672 = call i64 @rt_root(i64 %t5671)
  store i64 %t5672, ptr @"emit.internal:rd-list-close"
  ret i64 17
}

define i64 @"emit.internal:__init_106"() {
entry:
  %t5939 = call ptr @rt_alloc_words(i64 1)
  %t5940 = ptrtoint ptr %t5939 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:rd-datum" to i64), ptr %t5939
  %t5941 = or i64 %t5940, 4
  %t5942 = call i64 @rt_root(i64 %t5941)
  store i64 %t5942, ptr @"emit.internal:rd-datum"
  ret i64 17
}

define i64 @"emit.internal:__init_107"() {
entry:
  %t5943 = call i64 @rt_root(i64 1)
  store i64 %t5943, ptr @"emit.internal:%port-rtd-cell"
  ret i64 17
}

define i64 @"emit.internal:__init_108"() {
entry:
  %t5952 = call ptr @rt_alloc_words(i64 1)
  %t5953 = ptrtoint ptr %t5952 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:%port-rtd" to i64), ptr %t5952
  %t5954 = or i64 %t5953, 4
  %t5955 = call i64 @rt_root(i64 %t5954)
  store i64 %t5955, ptr @"emit.internal:%port-rtd"
  ret i64 17
}

define i64 @"emit.internal:__init_109"() {
entry:
  %t5982 = call ptr @rt_alloc_words(i64 1)
  %t5983 = ptrtoint ptr %t5982 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:%make-port" to i64), ptr %t5982
  %t5984 = or i64 %t5983, 4
  %t5985 = call i64 @rt_root(i64 %t5984)
  store i64 %t5985, ptr @"emit.internal:%make-port"
  ret i64 17
}

define i64 @"emit.internal:__init_110"() {
entry:
  %t6000 = call ptr @rt_alloc_words(i64 1)
  %t6001 = ptrtoint ptr %t6000 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:%make-binary-port" to i64), ptr %t6000
  %t6002 = or i64 %t6001, 4
  %t6003 = call i64 @rt_root(i64 %t6002)
  store i64 %t6003, ptr @"emit.internal:%make-binary-port"
  ret i64 17
}

define i64 @"emit.internal:__init_111"() {
entry:
  %t6009 = call ptr @rt_alloc_words(i64 1)
  %t6010 = ptrtoint ptr %t6009 to i64
  store i64 ptrtoint (ptr @"emit.internal:code:%port-buf" to i64), ptr %t6009
  %t6011 = or i64 %t6010, 4
  %t6012 = call i64 @rt_root(i64 %t6011)
  store i64 %t6012, ptr @"emit.internal:%port-buf"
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

