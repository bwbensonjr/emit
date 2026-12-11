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
@.str.proc.10 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.11 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.10, ptr null, i64 0 }
@.str.proc.12 = private unnamed_addr constant [7 x i8] c"length\00"
@.proc.13 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.12, ptr null, i64 0 }
@.str.proc.14 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.15 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.14, ptr null, i64 0 }
@.str.proc.16 = private unnamed_addr constant [8 x i8] c"reverse\00"
@.proc.17 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.16, ptr null, i64 0 }
@.str.proc.18 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.19 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.18, ptr null, i64 0 }
@.str.proc.20 = private unnamed_addr constant [9 x i8] c"%append2\00"
@.proc.21 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.20, ptr null, i64 0 }
@.str.proc.22 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.23 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.22, ptr null, i64 0 }
@.str.proc.24 = private unnamed_addr constant [7 x i8] c"append\00"
@.proc.25 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.24, ptr null, i64 0 }
@.str.proc.26 = private unnamed_addr constant [6 x i8] c"%map1\00"
@.proc.27 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.26, ptr null, i64 0 }
@.str.proc.28 = private unnamed_addr constant [11 x i8] c"%any-null?\00"
@.proc.29 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.28, ptr null, i64 0 }
@.str.proc.30 = private unnamed_addr constant [6 x i8] c"%mapn\00"
@.proc.31 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.30, ptr null, i64 0 }
@.str.proc.32 = private unnamed_addr constant [4 x i8] c"map\00"
@.proc.33 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.32, ptr null, i64 0 }
@.str.proc.34 = private unnamed_addr constant [5 x i8] c"memq\00"
@.proc.35 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.34, ptr null, i64 0 }
@.str.proc.36 = private unnamed_addr constant [5 x i8] c"memv\00"
@.proc.37 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.36, ptr null, i64 0 }
@.str.proc.38 = private unnamed_addr constant [5 x i8] c"assq\00"
@.proc.39 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.38, ptr null, i64 0 }
@.str.proc.40 = private unnamed_addr constant [7 x i8] c"member\00"
@.proc.41 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.40, ptr null, i64 0 }
@.str.proc.42 = private unnamed_addr constant [10 x i8] c"member-by\00"
@.proc.43 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.42, ptr null, i64 0 }
@.str.proc.44 = private unnamed_addr constant [6 x i8] c"assoc\00"
@.proc.45 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.44, ptr null, i64 0 }
@.str.proc.46 = private unnamed_addr constant [9 x i8] c"assoc-by\00"
@.proc.47 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.46, ptr null, i64 0 }
@.str.proc.48 = private unnamed_addr constant [11 x i8] c"%for-each1\00"
@.proc.49 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.48, ptr null, i64 0 }
@.str.proc.50 = private unnamed_addr constant [11 x i8] c"%for-eachn\00"
@.proc.51 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.50, ptr null, i64 0 }
@.str.proc.52 = private unnamed_addr constant [9 x i8] c"for-each\00"
@.proc.53 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.52, ptr null, i64 0 }
@.str.proc.54 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.55 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.54, ptr null, i64 0 }
@.str.proc.56 = private unnamed_addr constant [6 x i8] c"list?\00"
@.proc.57 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.56, ptr null, i64 0 }
@.str.proc.58 = private unnamed_addr constant [6 x i8] c"zero?\00"
@.proc.59 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.58, ptr null, i64 0 }
@.str.proc.60 = private unnamed_addr constant [10 x i8] c"list-tail\00"
@.proc.61 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.60, ptr null, i64 0 }
@.str.proc.62 = private unnamed_addr constant [9 x i8] c"list-ref\00"
@.proc.63 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.62, ptr null, i64 0 }
@.str.proc.64 = private unnamed_addr constant [10 x i8] c"list-set!\00"
@.proc.65 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.64, ptr null, i64 0 }
@.str.proc.66 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.67 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.66, ptr null, i64 0 }
@.str.proc.68 = private unnamed_addr constant [10 x i8] c"make-list\00"
@.proc.69 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.68, ptr null, i64 0 }
@.str.proc.70 = private unnamed_addr constant [13 x i8] c"%minmax-fold\00"
@.proc.71 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.70, ptr null, i64 0 }
@.str.proc.72 = private unnamed_addr constant [8 x i8] c"%minmax\00"
@.proc.73 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.72, ptr null, i64 0 }
@.str.proc.74 = private unnamed_addr constant [4 x i8] c"max\00"
@.proc.75 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.74, ptr null, i64 0 }
@.str.proc.76 = private unnamed_addr constant [4 x i8] c"min\00"
@.proc.77 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.76, ptr null, i64 0 }
@.str.proc.78 = private unnamed_addr constant [9 x i8] c"complex?\00"
@.proc.79 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.78, ptr null, i64 0 }
@.str.proc.80 = private unnamed_addr constant [15 x i8] c"exact-integer?\00"
@.proc.81 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.80, ptr null, i64 0 }
@.str.proc.82 = private unnamed_addr constant [10 x i8] c"rational?\00"
@.proc.83 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.82, ptr null, i64 0 }
@.str.proc.84 = private unnamed_addr constant [10 x i8] c"positive?\00"
@.proc.85 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.84, ptr null, i64 0 }
@.str.proc.86 = private unnamed_addr constant [10 x i8] c"negative?\00"
@.proc.87 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.86, ptr null, i64 0 }
@.str.proc.88 = private unnamed_addr constant [6 x i8] c"even?\00"
@.proc.89 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.88, ptr null, i64 0 }
@.str.proc.90 = private unnamed_addr constant [5 x i8] c"odd?\00"
@.proc.91 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.90, ptr null, i64 0 }
@.str.proc.92 = private unnamed_addr constant [4 x i8] c"abs\00"
@.proc.93 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.92, ptr null, i64 0 }
@.str.proc.94 = private unnamed_addr constant [7 x i8] c"square\00"
@.proc.95 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.94, ptr null, i64 0 }
@.str.proc.96 = private unnamed_addr constant [6 x i8] c"%gcd2\00"
@.proc.97 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.96, ptr null, i64 0 }
@.str.proc.98 = private unnamed_addr constant [10 x i8] c"%gcd-fold\00"
@.proc.99 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.98, ptr null, i64 0 }
@.str.proc.100 = private unnamed_addr constant [10 x i8] c"%lcm-fold\00"
@.proc.101 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.100, ptr null, i64 0 }
@.str.proc.102 = private unnamed_addr constant [4 x i8] c"gcd\00"
@.proc.103 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.102, ptr null, i64 0 }
@.str.proc.104 = private unnamed_addr constant [4 x i8] c"lcm\00"
@.proc.105 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.104, ptr null, i64 0 }
@.str.proc.106 = private unnamed_addr constant [12 x i8] c"%expt-exact\00"
@.proc.107 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.106, ptr null, i64 0 }
@.str.proc.108 = private unnamed_addr constant [5 x i8] c"expt\00"
@.proc.109 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.108, ptr null, i64 0 }
@.flo.lit.110 = private unnamed_addr constant [4 x i8] c"1.0\00"
@.str.proc.111 = private unnamed_addr constant [12 x i8] c"%isqrt-loop\00"
@.proc.112 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.111, ptr null, i64 0 }
@.str.proc.113 = private unnamed_addr constant [7 x i8] c"%isqrt\00"
@.proc.114 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.113, ptr null, i64 0 }
@.str.proc.115 = private unnamed_addr constant [19 x i8] c"exact-integer-sqrt\00"
@.proc.116 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.115, ptr null, i64 0 }
@.str.proc.117 = private unnamed_addr constant [6 x i8] c"floor\00"
@.proc.118 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.117, ptr null, i64 0 }
@.str.proc.119 = private unnamed_addr constant [8 x i8] c"ceiling\00"
@.proc.120 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.119, ptr null, i64 0 }
@.str.proc.121 = private unnamed_addr constant [9 x i8] c"truncate\00"
@.proc.122 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.121, ptr null, i64 0 }
@.str.proc.123 = private unnamed_addr constant [6 x i8] c"round\00"
@.proc.124 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.123, ptr null, i64 0 }
@.str.proc.125 = private unnamed_addr constant [18 x i8] c"truncate-quotient\00"
@.proc.126 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.125, ptr null, i64 0 }
@.str.proc.127 = private unnamed_addr constant [19 x i8] c"truncate-remainder\00"
@.proc.128 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.127, ptr null, i64 0 }
@.str.proc.129 = private unnamed_addr constant [16 x i8] c"floor-remainder\00"
@.proc.130 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.129, ptr null, i64 0 }
@.str.proc.131 = private unnamed_addr constant [15 x i8] c"floor-quotient\00"
@.proc.132 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.131, ptr null, i64 0 }
@.str.proc.133 = private unnamed_addr constant [10 x i8] c"truncate/\00"
@.proc.134 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.133, ptr null, i64 0 }
@.str.proc.135 = private unnamed_addr constant [7 x i8] c"floor/\00"
@.proc.136 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.135, ptr null, i64 0 }
@.str.proc.137 = private unnamed_addr constant [10 x i8] c"numerator\00"
@.proc.138 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.137, ptr null, i64 0 }
@.str.lit.139 = private unnamed_addr constant [26 x i8] c"numerator: not an integer\00"
@.str.proc.140 = private unnamed_addr constant [12 x i8] c"denominator\00"
@.proc.141 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.140, ptr null, i64 0 }
@.flo.lit.142 = private unnamed_addr constant [4 x i8] c"1.0\00"
@.str.lit.143 = private unnamed_addr constant [28 x i8] c"denominator: not an integer\00"
@.str.proc.144 = private unnamed_addr constant [8 x i8] c"inexact\00"
@.proc.145 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.144, ptr null, i64 0 }
@.str.proc.146 = private unnamed_addr constant [6 x i8] c"exact\00"
@.proc.147 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.146, ptr null, i64 0 }
@.str.proc.148 = private unnamed_addr constant [7 x i8] c"string\00"
@.proc.149 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.148, ptr null, i64 0 }
@.str.proc.150 = private unnamed_addr constant [12 x i8] c"%str-concat\00"
@.proc.151 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.150, ptr null, i64 0 }
@.str.lit.152 = private unnamed_addr constant [1 x i8] c"\00"
@.str.proc.153 = private unnamed_addr constant [8 x i8] c"chr-cmp\00"
@.proc.154 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.153, ptr null, i64 0 }
@.str.proc.155 = private unnamed_addr constant [7 x i8] c"char=?\00"
@.proc.156 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.155, ptr null, i64 0 }
@.str.proc.157 = private unnamed_addr constant [7 x i8] c"char<?\00"
@.proc.158 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.157, ptr null, i64 0 }
@.str.proc.159 = private unnamed_addr constant [7 x i8] c"char>?\00"
@.proc.160 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.159, ptr null, i64 0 }
@.str.proc.161 = private unnamed_addr constant [8 x i8] c"char<=?\00"
@.proc.162 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.161, ptr null, i64 0 }
@.str.proc.163 = private unnamed_addr constant [8 x i8] c"char>=?\00"
@.proc.164 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.163, ptr null, i64 0 }
@.str.proc.165 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.166 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.165, ptr null, i64 0 }
@.str.proc.167 = private unnamed_addr constant [13 x i8] c"string->list\00"
@.proc.168 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.167, ptr null, i64 0 }
@.str.sym.169 = private unnamed_addr constant [13 x i8] c"string->list\00"
@.str.proc.170 = private unnamed_addr constant [10 x i8] c"ns-digits\00"
@.proc.171 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.170, ptr null, i64 0 }
@.str.proc.172 = private unnamed_addr constant [15 x i8] c"%ns-digit-char\00"
@.proc.173 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.172, ptr null, i64 0 }
@.str.proc.174 = private unnamed_addr constant [16 x i8] c"ns-digits-radix\00"
@.proc.175 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.174, ptr null, i64 0 }
@.str.proc.176 = private unnamed_addr constant [11 x i8] c"%radix-ok?\00"
@.proc.177 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.176, ptr null, i64 0 }
@.str.proc.178 = private unnamed_addr constant [15 x i8] c"number->string\00"
@.proc.179 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.178, ptr null, i64 0 }
@.str.lit.180 = private unnamed_addr constant [2 x i8] c"0\00"
@.str.lit.181 = private unnamed_addr constant [55 x i8] c"number->string: radix must be 10 for an inexact number\00"
@.str.lit.182 = private unnamed_addr constant [34 x i8] c"number->string: unsupported radix\00"
@.str.lit.183 = private unnamed_addr constant [2 x i8] c"0\00"
@.str.lit.184 = private unnamed_addr constant [55 x i8] c"number->string: radix must be 10 for an inexact number\00"
@.str.lit.185 = private unnamed_addr constant [34 x i8] c"number->string: unsupported radix\00"
@.str.proc.186 = private unnamed_addr constant [15 x i8] c"string->number\00"
@.proc.187 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.186, ptr null, i64 0 }
@.str.lit.188 = private unnamed_addr constant [34 x i8] c"string->number: unsupported radix\00"
@.str.lit.189 = private unnamed_addr constant [34 x i8] c"string->number: unsupported radix\00"
@.str.proc.190 = private unnamed_addr constant [14 x i8] c"%raise-kinded\00"
@.proc.191 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.190, ptr null, i64 0 }
@.str.lit.192 = private unnamed_addr constant [3 x i8] c": \00"
@.str.proc.193 = private unnamed_addr constant [6 x i8] c"error\00"
@.proc.194 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.193, ptr null, i64 0 }
@.str.sym.195 = private unnamed_addr constant [6 x i8] c"error\00"
@.str.proc.196 = private unnamed_addr constant [12 x i8] c"%read-error\00"
@.proc.197 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.196, ptr null, i64 0 }
@.str.sym.198 = private unnamed_addr constant [5 x i8] c"read\00"
@.str.sym.199 = private unnamed_addr constant [8 x i8] c"call/cc\00"
@.str.lit.200 = private unnamed_addr constant [40 x i8] c"continuation invoked outside its extent\00"
@.str.lit.201 = private unnamed_addr constant [40 x i8] c"continuation invoked outside its extent\00"
@.str.proc.202 = private unnamed_addr constant [31 x i8] c"call-with-current-continuation\00"
@.proc.203 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.202, ptr null, i64 0 }
@.str.proc.204 = private unnamed_addr constant [8 x i8] c"call/cc\00"
@.proc.205 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.204, ptr null, i64 0 }
@.str.proc.206 = private unnamed_addr constant [23 x i8] c"with-exception-handler\00"
@.proc.207 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.206, ptr null, i64 0 }
@.str.proc.208 = private unnamed_addr constant [6 x i8] c"raise\00"
@.proc.209 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.208, ptr null, i64 0 }
@.str.lit.210 = private unnamed_addr constant [44 x i8] c"handler returned from non-continuable raise\00"
@.str.proc.211 = private unnamed_addr constant [18 x i8] c"raise-continuable\00"
@.proc.212 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.211, ptr null, i64 0 }
@.str.proc.213 = private unnamed_addr constant [9 x i8] c"features\00"
@.proc.214 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.213, ptr null, i64 0 }
@.str.sym.215 = private unnamed_addr constant [5 x i8] c"r7rs\00"
@.str.sym.216 = private unnamed_addr constant [5 x i8] c"emit\00"
@.str.sym.217 = private unnamed_addr constant [11 x i8] c"ieee-float\00"
@.str.sym.218 = private unnamed_addr constant [13 x i8] c"full-unicode\00"
@.str.sym.219 = private unnamed_addr constant [7 x i8] c"srfi-0\00"
@.str.sym.220 = private unnamed_addr constant [7 x i8] c"srfi-6\00"
@.str.sym.221 = private unnamed_addr constant [7 x i8] c"srfi-9\00"
@.str.sym.222 = private unnamed_addr constant [8 x i8] c"srfi-16\00"
@.str.sym.223 = private unnamed_addr constant [8 x i8] c"srfi-23\00"
@.str.sym.224 = private unnamed_addr constant [8 x i8] c"srfi-30\00"
@.str.sym.225 = private unnamed_addr constant [8 x i8] c"srfi-39\00"
@.str.sym.226 = private unnamed_addr constant [8 x i8] c"srfi-62\00"
@.str.sym.227 = private unnamed_addr constant [8 x i8] c"srfi-87\00"
@.str.proc.228 = private unnamed_addr constant [14 x i8] c"error-object?\00"
@.proc.229 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.228, ptr null, i64 0 }
@.str.proc.230 = private unnamed_addr constant [21 x i8] c"error-object-message\00"
@.proc.231 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.230, ptr null, i64 0 }
@.str.proc.232 = private unnamed_addr constant [23 x i8] c"error-object-irritants\00"
@.proc.233 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.232, ptr null, i64 0 }
@.str.proc.234 = private unnamed_addr constant [12 x i8] c"read-error?\00"
@.proc.235 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.234, ptr null, i64 0 }
@.str.proc.236 = private unnamed_addr constant [12 x i8] c"file-error?\00"
@.proc.237 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.236, ptr null, i64 0 }
@.str.sym.238 = private unnamed_addr constant [5 x i8] c"file\00"
@.str.proc.239 = private unnamed_addr constant [15 x i8] c"make-parameter\00"
@.proc.240 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.239, ptr null, i64 0 }
@.str.proc.241 = private unnamed_addr constant [16 x i8] c"with-parameters\00"
@.proc.242 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.241, ptr null, i64 0 }
@.str.proc.243 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.244 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.243, ptr null, i64 0 }
@.str.proc.245 = private unnamed_addr constant [13 x i8] c"list->vector\00"
@.proc.246 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.245, ptr null, i64 0 }
@.str.proc.247 = private unnamed_addr constant [7 x i8] c"vector\00"
@.proc.248 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.247, ptr null, i64 0 }
@.str.proc.249 = private unnamed_addr constant [11 x i8] c"bytevector\00"
@.proc.250 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.249, ptr null, i64 0 }
@.str.proc.251 = private unnamed_addr constant [10 x i8] c"rng-start\00"
@.proc.252 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.251, ptr null, i64 0 }
@.str.proc.253 = private unnamed_addr constant [8 x i8] c"rng-end\00"
@.proc.254 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.253, ptr null, i64 0 }
@.str.proc.255 = private unnamed_addr constant [10 x i8] c"rng-check\00"
@.proc.256 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.255, ptr null, i64 0 }
@.str.lit.257 = private unnamed_addr constant [20 x i8] c"range out of bounds\00"
@.str.proc.258 = private unnamed_addr constant [5 x i8] c"assv\00"
@.proc.259 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.258, ptr null, i64 0 }
@.str.proc.260 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.261 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.260, ptr null, i64 0 }
@.str.proc.262 = private unnamed_addr constant [10 x i8] c"list-copy\00"
@.proc.263 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.262, ptr null, i64 0 }
@.str.proc.264 = private unnamed_addr constant [10 x i8] c"boolean=?\00"
@.proc.265 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.264, ptr null, i64 0 }
@.str.proc.266 = private unnamed_addr constant [9 x i8] c"symbol=?\00"
@.proc.267 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.266, ptr null, i64 0 }
@.str.proc.268 = private unnamed_addr constant [11 x i8] c"eqv-chain?\00"
@.proc.269 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.268, ptr null, i64 0 }
@.str.proc.270 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.271 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.270, ptr null, i64 0 }
@.str.proc.272 = private unnamed_addr constant [8 x i8] c"str-cmp\00"
@.proc.273 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.272, ptr null, i64 0 }
@.str.proc.274 = private unnamed_addr constant [11 x i8] c"str-chain?\00"
@.proc.275 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.274, ptr null, i64 0 }
@.str.proc.276 = private unnamed_addr constant [16 x i8] c"str-chain-list?\00"
@.proc.277 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.276, ptr null, i64 0 }
@.str.proc.278 = private unnamed_addr constant [9 x i8] c"string<?\00"
@.proc.279 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.278, ptr null, i64 0 }
@.str.proc.280 = private unnamed_addr constant [9 x i8] c"string>?\00"
@.proc.281 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.280, ptr null, i64 0 }
@.str.proc.282 = private unnamed_addr constant [10 x i8] c"string<=?\00"
@.proc.283 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.282, ptr null, i64 0 }
@.str.proc.284 = private unnamed_addr constant [10 x i8] c"string>=?\00"
@.proc.285 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.284, ptr null, i64 0 }
@.str.proc.286 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.287 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.286, ptr null, i64 0 }
@.str.proc.288 = private unnamed_addr constant [13 x i8] c"vector->list\00"
@.proc.289 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.288, ptr null, i64 0 }
@.str.sym.290 = private unnamed_addr constant [13 x i8] c"vector->list\00"
@.str.proc.291 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.292 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.291, ptr null, i64 0 }
@.str.proc.293 = private unnamed_addr constant [12 x i8] c"vector-copy\00"
@.proc.294 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.293, ptr null, i64 0 }
@.str.sym.295 = private unnamed_addr constant [12 x i8] c"vector-copy\00"
@.str.proc.296 = private unnamed_addr constant [6 x i8] c"inner\00"
@.proc.297 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.296, ptr null, i64 0 }
@.str.proc.298 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.299 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.298, ptr null, i64 0 }
@.str.proc.300 = private unnamed_addr constant [14 x i8] c"vector-append\00"
@.proc.301 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.300, ptr null, i64 0 }
@.str.proc.302 = private unnamed_addr constant [10 x i8] c"vec-total\00"
@.proc.303 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.302, ptr null, i64 0 }
@.str.proc.304 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.305 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.304, ptr null, i64 0 }
@.str.proc.306 = private unnamed_addr constant [13 x i8] c"vector-fill!\00"
@.proc.307 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.306, ptr null, i64 0 }
@.str.sym.308 = private unnamed_addr constant [13 x i8] c"vector-fill!\00"
@.str.proc.309 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.310 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.309, ptr null, i64 0 }
@.str.proc.311 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.312 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.311, ptr null, i64 0 }
@.str.proc.313 = private unnamed_addr constant [13 x i8] c"vector-copy!\00"
@.proc.314 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.313, ptr null, i64 0 }
@.str.sym.315 = private unnamed_addr constant [13 x i8] c"vector-copy!\00"
@.str.proc.316 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.317 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.316, ptr null, i64 0 }
@.str.proc.318 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.319 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.318, ptr null, i64 0 }
@.str.proc.320 = private unnamed_addr constant [11 x i8] c"vector-map\00"
@.proc.321 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.320, ptr null, i64 0 }
@.str.proc.322 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.323 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.322, ptr null, i64 0 }
@.str.proc.324 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.325 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.324, ptr null, i64 0 }
@.str.proc.326 = private unnamed_addr constant [16 x i8] c"vector-for-each\00"
@.proc.327 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.326, ptr null, i64 0 }
@.str.proc.328 = private unnamed_addr constant [12 x i8] c"vec-min-len\00"
@.proc.329 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.328, ptr null, i64 0 }
@.str.proc.330 = private unnamed_addr constant [8 x i8] c"vec-nth\00"
@.proc.331 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.330, ptr null, i64 0 }
@.str.proc.332 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.333 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.332, ptr null, i64 0 }
@.str.proc.334 = private unnamed_addr constant [15 x i8] c"string->vector\00"
@.proc.335 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.334, ptr null, i64 0 }
@.str.sym.336 = private unnamed_addr constant [15 x i8] c"string->vector\00"
@.str.proc.337 = private unnamed_addr constant [15 x i8] c"vector->string\00"
@.proc.338 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.337, ptr null, i64 0 }
@.str.sym.339 = private unnamed_addr constant [15 x i8] c"vector->string\00"
@.str.proc.340 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.341 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.340, ptr null, i64 0 }
@.str.proc.342 = private unnamed_addr constant [11 x i8] c"string-map\00"
@.proc.343 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.342, ptr null, i64 0 }
@.str.proc.344 = private unnamed_addr constant [13 x i8] c"str-map-call\00"
@.proc.345 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.344, ptr null, i64 0 }
@.str.proc.346 = private unnamed_addr constant [14 x i8] c"str-map-piece\00"
@.proc.347 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.346, ptr null, i64 0 }
@.str.lit.348 = private unnamed_addr constant [65 x i8] c"string-map: procedure returned a non-character, non-string value\00"
@.str.proc.349 = private unnamed_addr constant [13 x i8] c"str-map-rest\00"
@.proc.350 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.349, ptr null, i64 0 }
@.str.proc.351 = private unnamed_addr constant [5 x i8] c"copy\00"
@.proc.352 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.351, ptr null, i64 0 }
@.str.proc.353 = private unnamed_addr constant [5 x i8] c"fill\00"
@.proc.354 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.353, ptr null, i64 0 }
@.str.proc.355 = private unnamed_addr constant [19 x i8] c"str-concat-reverse\00"
@.proc.356 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.355, ptr null, i64 0 }
@.str.proc.357 = private unnamed_addr constant [17 x i8] c"str-total-length\00"
@.proc.358 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.357, ptr null, i64 0 }
@.str.proc.359 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.360 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.359, ptr null, i64 0 }
@.str.proc.361 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.362 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.361, ptr null, i64 0 }
@.str.proc.363 = private unnamed_addr constant [16 x i8] c"string-for-each\00"
@.proc.364 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.363, ptr null, i64 0 }
@.str.proc.365 = private unnamed_addr constant [12 x i8] c"str-min-len\00"
@.proc.366 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.365, ptr null, i64 0 }
@.str.proc.367 = private unnamed_addr constant [8 x i8] c"str-nth\00"
@.proc.368 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.367, ptr null, i64 0 }
@.str.proc.369 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.370 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.369, ptr null, i64 0 }
@.str.proc.371 = private unnamed_addr constant [13 x i8] c"string-fill!\00"
@.proc.372 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.371, ptr null, i64 0 }
@.str.sym.373 = private unnamed_addr constant [13 x i8] c"string-fill!\00"
@.str.proc.374 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.375 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.374, ptr null, i64 0 }
@.str.proc.376 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.377 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.376, ptr null, i64 0 }
@.str.proc.378 = private unnamed_addr constant [13 x i8] c"string-copy!\00"
@.proc.379 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.378, ptr null, i64 0 }
@.str.sym.380 = private unnamed_addr constant [13 x i8] c"string-copy!\00"
@.str.proc.381 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.382 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.381, ptr null, i64 0 }
@.str.proc.383 = private unnamed_addr constant [16 x i8] c"bytevector-copy\00"
@.proc.384 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.383, ptr null, i64 0 }
@.str.sym.385 = private unnamed_addr constant [16 x i8] c"bytevector-copy\00"
@.str.proc.386 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.387 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.386, ptr null, i64 0 }
@.str.proc.388 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.389 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.388, ptr null, i64 0 }
@.str.proc.390 = private unnamed_addr constant [17 x i8] c"bytevector-copy!\00"
@.proc.391 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.390, ptr null, i64 0 }
@.str.sym.392 = private unnamed_addr constant [17 x i8] c"bytevector-copy!\00"
@.str.proc.393 = private unnamed_addr constant [6 x i8] c"inner\00"
@.proc.394 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.393, ptr null, i64 0 }
@.str.proc.395 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.396 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.395, ptr null, i64 0 }
@.str.proc.397 = private unnamed_addr constant [18 x i8] c"bytevector-append\00"
@.proc.398 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.397, ptr null, i64 0 }
@.str.proc.399 = private unnamed_addr constant [9 x i8] c"bv-total\00"
@.proc.400 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.399, ptr null, i64 0 }
@.str.proc.401 = private unnamed_addr constant [12 x i8] c"rationalize\00"
@.proc.402 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.401, ptr null, i64 0 }
@.str.proc.403 = private unnamed_addr constant [10 x i8] c"rat-exact\00"
@.proc.404 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.403, ptr null, i64 0 }
@.str.lit.405 = private unnamed_addr constant [70 x i8] c"rationalize: no exact rational in range (Emit has no exact rationals)\00"
@.str.lit.406 = private unnamed_addr constant [70 x i8] c"rationalize: no exact rational in range (Emit has no exact rationals)\00"
@.str.proc.407 = private unnamed_addr constant [9 x i8] c"rat-ceil\00"
@.proc.408 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.407, ptr null, i64 0 }
@.str.proc.409 = private unnamed_addr constant [10 x i8] c"rat-floor\00"
@.proc.410 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.409, ptr null, i64 0 }
@.str.proc.411 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.412 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.411, ptr null, i64 0 }
@.str.lit.413 = private unnamed_addr constant [60 x i8] c"rationalize: no rational found within the denominator limit\00"
@.str.proc.414 = private unnamed_addr constant [12 x i8] c"rat-inexact\00"
@.proc.415 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.414, ptr null, i64 0 }
@.flo.lit.416 = private unnamed_addr constant [4 x i8] c"0.0\00"
@.flo.lit.417 = private unnamed_addr constant [4 x i8] c"0.0\00"
@.flo.lit.418 = private unnamed_addr constant [4 x i8] c"0.0\00"
@.str.proc.419 = private unnamed_addr constant [11 x i8] c"rat-num-in\00"
@.proc.420 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.419, ptr null, i64 0 }
@.str.proc.421 = private unnamed_addr constant [13 x i8] c"rat-ceil-flo\00"
@.proc.422 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.421, ptr null, i64 0 }
@.str.proc.423 = private unnamed_addr constant [7 x i8] c"values\00"
@.proc.424 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.423, ptr null, i64 0 }
@.str.proc.425 = private unnamed_addr constant [17 x i8] c"call-with-values\00"
@.proc.426 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.425, ptr null, i64 0 }
@.str.proc.427 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.428 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.427, ptr null, i64 0 }
@.str.lit.429 = private unnamed_addr constant [2 x i8] c":\00"
@.str.lit.430 = private unnamed_addr constant [2 x i8] c":\00"
@.str.lit.431 = private unnamed_addr constant [9 x i8] c": read: \00"
@.str.proc.432 = private unnamed_addr constant [10 x i8] c"rd-report\00"
@.proc.433 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.432, ptr null, i64 0 }
@.str.sym.434 = private unnamed_addr constant [17 x i8] c"rd-block-comment\00"
@.str.lit.435 = private unnamed_addr constant [30 x i8] c"unterminated block comment #|\00"
@.str.lit.436 = private unnamed_addr constant [17 x i8] c" opened at index\00"
@.str.sym.437 = private unnamed_addr constant [7 x i8] c"rd-bar\00"
@.str.lit.438 = private unnamed_addr constant [26 x i8] c"unterminated |identifier|\00"
@.str.lit.439 = private unnamed_addr constant [17 x i8] c" opened at index\00"
@.str.sym.440 = private unnamed_addr constant [21 x i8] c"rd-unterminated-list\00"
@.str.lit.441 = private unnamed_addr constant [14 x i8] c"unterminated \00"
@.str.lit.442 = private unnamed_addr constant [7 x i8] c"list [\00"
@.str.lit.443 = private unnamed_addr constant [16 x i8] c"bytevector #u8(\00"
@.str.lit.444 = private unnamed_addr constant [10 x i8] c"vector #(\00"
@.str.lit.445 = private unnamed_addr constant [7 x i8] c"list (\00"
@.str.lit.446 = private unnamed_addr constant [17 x i8] c" opened at index\00"
@.str.sym.447 = private unnamed_addr constant [23 x i8] c"rd-unterminated-string\00"
@.str.lit.448 = private unnamed_addr constant [22 x i8] c"unterminated string \22\00"
@.str.lit.449 = private unnamed_addr constant [17 x i8] c" opened at index\00"
@.str.sym.450 = private unnamed_addr constant [13 x i8] c"rd-char-name\00"
@.str.lit.451 = private unnamed_addr constant [23 x i8] c"unknown character name\00"
@.str.sym.452 = private unnamed_addr constant [14 x i8] c"rd-hash-token\00"
@.str.lit.453 = private unnamed_addr constant [45 x i8] c"not a boolean; write #t, #true, #f or #false\00"
@.str.sym.454 = private unnamed_addr constant [19 x i8] c"rd-label-duplicate\00"
@.str.lit.455 = private unnamed_addr constant [22 x i8] c"duplicate datum label\00"
@.str.sym.456 = private unnamed_addr constant [20 x i8] c"rd-label-unresolved\00"
@.str.lit.457 = private unnamed_addr constant [48 x i8] c"datum label reference has no earlier definition\00"
@.str.sym.458 = private unnamed_addr constant [14 x i8] c"rd-label-self\00"
@.str.lit.459 = private unnamed_addr constant [56 x i8] c"datum label cannot be defined as only its own reference\00"
@.str.sym.460 = private unnamed_addr constant [9 x i8] c"rd-label\00"
@.str.lit.461 = private unnamed_addr constant [22 x i8] c"malformed datum label\00"
@.str.sym.462 = private unnamed_addr constant [7 x i8] c"rd-eof\00"
@.str.lit.463 = private unnamed_addr constant [40 x i8] c"end of input where a datum was expected\00"
@.str.lit.464 = private unnamed_addr constant [11 x i8] c", at index\00"
@.str.sym.465 = private unnamed_addr constant [14 x i8] c"rd-unexpected\00"
@.str.lit.466 = private unnamed_addr constant [14 x i8] c"no datum here\00"
@.str.lit.467 = private unnamed_addr constant [11 x i8] c", at index\00"
@.str.sym.468 = private unnamed_addr constant [12 x i8] c"rd-rational\00"
@.str.lit.469 = private unnamed_addr constant [57 x i8] c"rational literal syntax is not supported -- Emit has no \00"
@.str.lit.470 = private unnamed_addr constant [39 x i8] c"exact rationals; write 0.5, or (/ 1 2)\00"
@.str.lit.471 = private unnamed_addr constant [20 x i8] c"unrecognized syntax\00"
@.str.proc.472 = private unnamed_addr constant [6 x i8] c"port?\00"
@.proc.473 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.472, ptr null, i64 0 }
@.str.proc.474 = private unnamed_addr constant [12 x i8] c"input-port?\00"
@.proc.475 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.474, ptr null, i64 0 }
@.str.proc.476 = private unnamed_addr constant [13 x i8] c"output-port?\00"
@.proc.477 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.476, ptr null, i64 0 }
@.str.proc.478 = private unnamed_addr constant [14 x i8] c"textual-port?\00"
@.proc.479 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.478, ptr null, i64 0 }
@.str.proc.480 = private unnamed_addr constant [13 x i8] c"binary-port?\00"
@.proc.481 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.480, ptr null, i64 0 }
@.str.proc.482 = private unnamed_addr constant [17 x i8] c"input-port-open?\00"
@.proc.483 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.482, ptr null, i64 0 }
@.str.proc.484 = private unnamed_addr constant [18 x i8] c"output-port-open?\00"
@.proc.485 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.484, ptr null, i64 0 }
@.str.proc.486 = private unnamed_addr constant [18 x i8] c"%check-input-port\00"
@.proc.487 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.486, ptr null, i64 0 }
@.str.lit.488 = private unnamed_addr constant [18 x i8] c"not an input port\00"
@.str.lit.489 = private unnamed_addr constant [15 x i8] c"port is closed\00"
@.str.lit.490 = private unnamed_addr constant [45 x i8] c"binary port where a textual port is required\00"
@.str.proc.491 = private unnamed_addr constant [16 x i8] c"%input-port-arg\00"
@.proc.492 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.491, ptr null, i64 0 }
@.str.lit.493 = private unnamed_addr constant [19 x i8] c"too many arguments\00"
@.str.proc.494 = private unnamed_addr constant [19 x i8] c"%check-output-port\00"
@.proc.495 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.494, ptr null, i64 0 }
@.str.lit.496 = private unnamed_addr constant [19 x i8] c"not an output port\00"
@.str.lit.497 = private unnamed_addr constant [15 x i8] c"port is closed\00"
@.str.proc.498 = private unnamed_addr constant [18 x i8] c"open-input-string\00"
@.proc.499 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.498, ptr null, i64 0 }
@.str.proc.500 = private unnamed_addr constant [14 x i8] c"%port-at-eof?\00"
@.proc.501 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.500, ptr null, i64 0 }
@.str.proc.502 = private unnamed_addr constant [10 x i8] c"read-char\00"
@.proc.503 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.502, ptr null, i64 0 }
@.str.sym.504 = private unnamed_addr constant [10 x i8] c"read-char\00"
@.str.proc.505 = private unnamed_addr constant [10 x i8] c"peek-char\00"
@.proc.506 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.505, ptr null, i64 0 }
@.str.sym.507 = private unnamed_addr constant [10 x i8] c"peek-char\00"
@.str.proc.508 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.509 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.508, ptr null, i64 0 }
@.str.proc.510 = private unnamed_addr constant [10 x i8] c"read-line\00"
@.proc.511 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.510, ptr null, i64 0 }
@.str.sym.512 = private unnamed_addr constant [10 x i8] c"read-line\00"
@.str.proc.513 = private unnamed_addr constant [12 x i8] c"read-string\00"
@.proc.514 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.513, ptr null, i64 0 }
@.str.sym.515 = private unnamed_addr constant [12 x i8] c"read-string\00"
@.str.proc.516 = private unnamed_addr constant [19 x i8] c"open-output-string\00"
@.proc.517 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.516, ptr null, i64 0 }
@.str.sym.518 = private unnamed_addr constant [19 x i8] c"open-output-string\00"
@.str.lit.519 = private unnamed_addr constant [34 x i8] c"cannot open an output string port\00"
@.str.proc.520 = private unnamed_addr constant [18 x i8] c"get-output-string\00"
@.proc.521 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.520, ptr null, i64 0 }
@.str.sym.522 = private unnamed_addr constant [18 x i8] c"get-output-string\00"
@.str.lit.523 = private unnamed_addr constant [19 x i8] c"not an output port\00"
@.str.lit.524 = private unnamed_addr constant [18 x i8] c"not a string port\00"
@.str.proc.525 = private unnamed_addr constant [18 x i8] c"flush-output-port\00"
@.proc.526 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.525, ptr null, i64 0 }
@.str.sym.527 = private unnamed_addr constant [18 x i8] c"flush-output-port\00"
@.str.proc.528 = private unnamed_addr constant [11 x i8] c"close-port\00"
@.proc.529 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.528, ptr null, i64 0 }
@.str.sym.530 = private unnamed_addr constant [11 x i8] c"close-port\00"
@.str.lit.531 = private unnamed_addr constant [11 x i8] c"not a port\00"
@.str.proc.532 = private unnamed_addr constant [17 x i8] c"close-input-port\00"
@.proc.533 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.532, ptr null, i64 0 }
@.str.sym.534 = private unnamed_addr constant [17 x i8] c"close-input-port\00"
@.str.lit.535 = private unnamed_addr constant [18 x i8] c"not an input port\00"
@.str.proc.536 = private unnamed_addr constant [18 x i8] c"close-output-port\00"
@.proc.537 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.536, ptr null, i64 0 }
@.str.sym.538 = private unnamed_addr constant [18 x i8] c"close-output-port\00"
@.str.lit.539 = private unnamed_addr constant [19 x i8] c"not an output port\00"
@.str.proc.540 = private unnamed_addr constant [12 x i8] c"char-ready?\00"
@.proc.541 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.540, ptr null, i64 0 }
@.str.sym.542 = private unnamed_addr constant [12 x i8] c"char-ready?\00"
@.str.proc.543 = private unnamed_addr constant [10 x i8] c"u8-ready?\00"
@.proc.544 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.543, ptr null, i64 0 }
@.str.sym.545 = private unnamed_addr constant [10 x i8] c"u8-ready?\00"
@.str.proc.546 = private unnamed_addr constant [19 x i8] c"%check-binary-port\00"
@.proc.547 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.546, ptr null, i64 0 }
@.str.lit.548 = private unnamed_addr constant [18 x i8] c"not an input port\00"
@.str.lit.549 = private unnamed_addr constant [19 x i8] c"not an output port\00"
@.str.lit.550 = private unnamed_addr constant [15 x i8] c"port is closed\00"
@.str.lit.551 = private unnamed_addr constant [45 x i8] c"textual port where a binary port is required\00"
@.str.proc.552 = private unnamed_addr constant [18 x i8] c"%binary-input-arg\00"
@.proc.553 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.552, ptr null, i64 0 }
@.str.proc.554 = private unnamed_addr constant [19 x i8] c"%binary-output-arg\00"
@.proc.555 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.554, ptr null, i64 0 }
@.str.proc.556 = private unnamed_addr constant [12 x i8] c"%byte-range\00"
@.proc.557 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.556, ptr null, i64 0 }
@.str.lit.558 = private unnamed_addr constant [20 x i8] c"range out of bounds\00"
@.str.proc.559 = private unnamed_addr constant [22 x i8] c"open-input-bytevector\00"
@.proc.560 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.559, ptr null, i64 0 }
@.str.sym.561 = private unnamed_addr constant [22 x i8] c"open-input-bytevector\00"
@.str.lit.562 = private unnamed_addr constant [17 x i8] c"not a bytevector\00"
@.str.proc.563 = private unnamed_addr constant [23 x i8] c"open-output-bytevector\00"
@.proc.564 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.563, ptr null, i64 0 }
@.str.proc.565 = private unnamed_addr constant [22 x i8] c"get-output-bytevector\00"
@.proc.566 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.565, ptr null, i64 0 }
@.str.sym.567 = private unnamed_addr constant [22 x i8] c"get-output-bytevector\00"
@.str.lit.568 = private unnamed_addr constant [30 x i8] c"not an output bytevector port\00"
@.str.proc.569 = private unnamed_addr constant [14 x i8] c"%byte-at-eof?\00"
@.proc.570 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.569, ptr null, i64 0 }
@.str.proc.571 = private unnamed_addr constant [8 x i8] c"read-u8\00"
@.proc.572 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.571, ptr null, i64 0 }
@.str.sym.573 = private unnamed_addr constant [8 x i8] c"read-u8\00"
@.str.proc.574 = private unnamed_addr constant [8 x i8] c"peek-u8\00"
@.proc.575 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.574, ptr null, i64 0 }
@.str.sym.576 = private unnamed_addr constant [8 x i8] c"peek-u8\00"
@.str.proc.577 = private unnamed_addr constant [16 x i8] c"read-bytevector\00"
@.proc.578 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.577, ptr null, i64 0 }
@.str.sym.579 = private unnamed_addr constant [16 x i8] c"read-bytevector\00"
@.str.proc.580 = private unnamed_addr constant [17 x i8] c"read-bytevector!\00"
@.proc.581 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.580, ptr null, i64 0 }
@.str.sym.582 = private unnamed_addr constant [17 x i8] c"read-bytevector!\00"
@.str.proc.583 = private unnamed_addr constant [15 x i8] c"%byte-reserve!\00"
@.proc.584 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.583, ptr null, i64 0 }
@.str.proc.585 = private unnamed_addr constant [9 x i8] c"write-u8\00"
@.proc.586 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.585, ptr null, i64 0 }
@.str.sym.587 = private unnamed_addr constant [9 x i8] c"write-u8\00"
@.str.lit.588 = private unnamed_addr constant [11 x i8] c"not a byte\00"
@.str.lit.589 = private unnamed_addr constant [11 x i8] c"not a byte\00"
@.str.proc.590 = private unnamed_addr constant [17 x i8] c"write-bytevector\00"
@.proc.591 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.590, ptr null, i64 0 }
@.str.sym.592 = private unnamed_addr constant [17 x i8] c"write-bytevector\00"
@.str.proc.593 = private unnamed_addr constant [19 x i8] c"%flush-binary-file\00"
@.proc.594 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.593, ptr null, i64 0 }
@.str.lit.595 = private unnamed_addr constant [18 x i8] c"cannot write file\00"
@.str.proc.596 = private unnamed_addr constant [13 x i8] c"string->utf8\00"
@.proc.597 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.596, ptr null, i64 0 }
@.str.proc.598 = private unnamed_addr constant [13 x i8] c"utf8->string\00"
@.proc.599 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.598, ptr null, i64 0 }
@.str.proc.600 = private unnamed_addr constant [20 x i8] c"current-output-port\00"
@.proc.601 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.600, ptr null, i64 0 }
@.str.proc.602 = private unnamed_addr constant [19 x i8] c"current-error-port\00"
@.proc.603 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.602, ptr null, i64 0 }
@.str.proc.604 = private unnamed_addr constant [19 x i8] c"current-input-port\00"
@.proc.605 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.604, ptr null, i64 0 }
@.str.proc.606 = private unnamed_addr constant [15 x i8] c"call-with-port\00"
@.proc.607 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.606, ptr null, i64 0 }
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

define fastcc i64 @"min-entry:$scheme.base$ccode$clist"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  ret i64 2
}

define fastcc i64 @"scheme.base:code:caar"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"scheme.base:code:cadr"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"scheme.base:code:cdar"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"scheme.base:code:cddr"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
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

define fastcc i64 @"scheme.base:code_252"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t44 = icmp eq i64 %argc, 2
  br i1 %t44, label %argok12, label %arityerr11
arityerr11:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.11)
  unreachable
argok12:
  %t45 = call i64 @rt_null_p(i64 %a0)
  %t46 = icmp ne i64 %t45, 1
  br i1 %t46, label %then13, label %else14
then13:
  ret i64 %a1
else14:
  %t47 = call i64 @rt_cdr(i64 %a0)
  %t48 = or i64 %a1, 8
  %t49 = and i64 %t48, 7
  %t50 = icmp eq i64 %t49, 0
  br i1 %t50, label %fixfast15, label %fixslow16
fixfast15:
  %t51 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t52 = extractvalue {i64, i1} %t51, 0
  %t53 = extractvalue {i64, i1} %t51, 1
  br i1 %t53, label %fixslow16, label %fixmerge17
fixslow16:
  %t54 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge17
fixmerge17:
  %t55 = phi i64 [ %t52, %fixfast15 ], [ %t54, %fixslow16 ]
  %t56 = musttail call fastcc i64 @"scheme.base:code_252"(i64 %self, i64 2, i64 %t47, i64 %t55, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t56
}

define fastcc i64 @"scheme.base:code:length"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t57 = icmp eq i64 %argc, 1
  br i1 %t57, label %argok19, label %arityerr18
arityerr18:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.13)
  unreachable
argok19:
  %t58 = call ptr @rt_alloc_words(i64 2)
  %t59 = ptrtoint ptr %t58 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_252" to i64), ptr %t58
  %t60 = or i64 %t59, 4
  %t61 = getelementptr i64, ptr %t58, i64 1
  store i64 %t60, ptr %t61
  %t62 = musttail call fastcc i64 @"scheme.base:code_252"(i64 %t60, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t62
}

define fastcc i64 @"scheme.base:code_259"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t67 = icmp eq i64 %argc, 2
  br i1 %t67, label %argok21, label %arityerr20
arityerr20:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.15)
  unreachable
argok21:
  %t68 = call i64 @rt_null_p(i64 %a0)
  %t69 = icmp ne i64 %t68, 1
  br i1 %t69, label %then22, label %else23
then22:
  ret i64 %a1
else23:
  %t70 = call i64 @rt_cdr(i64 %a0)
  %t71 = call i64 @rt_car(i64 %a0)
  %t72 = call i64 @rt_cons(i64 %t71, i64 %a1)
  %t73 = musttail call fastcc i64 @"scheme.base:code_259"(i64 %self, i64 2, i64 %t70, i64 %t72, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t73
}

define fastcc i64 @"scheme.base:code:reverse"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t74 = icmp eq i64 %argc, 1
  br i1 %t74, label %argok25, label %arityerr24
arityerr24:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.17)
  unreachable
argok25:
  %t75 = call ptr @rt_alloc_words(i64 2)
  %t76 = ptrtoint ptr %t75 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_259" to i64), ptr %t75
  %t77 = or i64 %t76, 4
  %t78 = getelementptr i64, ptr %t75, i64 1
  store i64 %t77, ptr %t78
  %t79 = musttail call fastcc i64 @"scheme.base:code_259"(i64 %t77, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t79
}

define fastcc i64 @"scheme.base:code_269"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t84 = icmp eq i64 %argc, 2
  br i1 %t84, label %argok27, label %arityerr26
arityerr26:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.19)
  unreachable
argok27:
  %t85 = call i64 @rt_null_p(i64 %a1)
  %t86 = icmp ne i64 %t85, 1
  br i1 %t86, label %then28, label %else29
then28:
  %t87 = and i64 %self, -8
  %t88 = inttoptr i64 %t87 to ptr
  %t89 = getelementptr i64, ptr %t88, i64 1
  %t90 = load i64, ptr %t89
  ret i64 %t90
else29:
  %t91 = call i64 @rt_car(i64 %a1)
  %t92 = and i64 %self, -8
  %t93 = inttoptr i64 %t92 to ptr
  %t94 = getelementptr i64, ptr %t93, i64 2
  %t95 = load i64, ptr %t94
  %t96 = call i64 @rt_cons(i64 %t91, i64 %t95)
  %t97 = call i64 @rt_set_cdr(i64 %a0, i64 %t96)
  %t98 = call i64 @rt_cdr(i64 %a1)
  %t99 = musttail call fastcc i64 @"scheme.base:code_269"(i64 %self, i64 2, i64 %t96, i64 %t98, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t99
}

define fastcc i64 @"scheme.base:code:%append2"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t100 = icmp eq i64 %argc, 2
  br i1 %t100, label %argok31, label %arityerr30
arityerr30:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.21)
  unreachable
argok31:
  %t101 = call i64 @rt_null_p(i64 %a0)
  %t102 = icmp ne i64 %t101, 1
  br i1 %t102, label %then32, label %else33
then32:
  ret i64 %a1
else33:
  %t103 = call i64 @rt_car(i64 %a0)
  %t104 = call i64 @rt_cons(i64 %t103, i64 %a1)
  %t105 = call ptr @rt_alloc_words(i64 4)
  %t106 = ptrtoint ptr %t105 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_269" to i64), ptr %t105
  %t107 = or i64 %t106, 4
  %t108 = getelementptr i64, ptr %t105, i64 1
  store i64 %t104, ptr %t108
  %t109 = getelementptr i64, ptr %t105, i64 2
  store i64 %a1, ptr %t109
  %t110 = getelementptr i64, ptr %t105, i64 3
  store i64 %t107, ptr %t110
  %t111 = call i64 @rt_cdr(i64 %a0)
  %t112 = musttail call fastcc i64 @"scheme.base:code_269"(i64 %t107, i64 2, i64 %t104, i64 %t111, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t112
}

define fastcc i64 @"scheme.base:code_277"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t117 = icmp eq i64 %argc, 2
  br i1 %t117, label %argok35, label %arityerr34
arityerr34:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.23)
  unreachable
argok35:
  %t118 = call i64 @rt_null_p(i64 %a1)
  %t119 = icmp ne i64 %t118, 1
  br i1 %t119, label %then36, label %else37
then36:
  ret i64 %a0
else37:
  %t120 = call i64 @rt_car(i64 %a1)
  %t121 = load i64, ptr @"scheme.base:%append2"
  call void @rt_check_callable(i64 %t121)
  %t122 = and i64 %t121, -8
  %t123 = inttoptr i64 %t122 to ptr
  %t124 = load i64, ptr %t123
  %t125 = inttoptr i64 %t124 to ptr
  %t126 = call fastcc i64%t125(i64 %t121, i64 2, i64 %t120, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t127 = call i64 @rt_cdr(i64 %a1)
  %t128 = musttail call fastcc i64 @"scheme.base:code_277"(i64 %self, i64 2, i64 %t126, i64 %t127, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t128
}

define fastcc i64 @"scheme.base:code:append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t129 = icmp sge i64 %argc, 0
  br i1 %t129, label %argok39, label %arityerr38
arityerr38:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.25)
  unreachable
argok39:
  %t130 = call ptr @rt_alloc_words(i64 8)
  %t131 = getelementptr i64, ptr %t130, i64 0
  store i64 %a0, ptr %t131
  %t132 = getelementptr i64, ptr %t130, i64 1
  store i64 %a1, ptr %t132
  %t133 = getelementptr i64, ptr %t130, i64 2
  store i64 %a2, ptr %t133
  %t134 = getelementptr i64, ptr %t130, i64 3
  store i64 %a3, ptr %t134
  %t135 = getelementptr i64, ptr %t130, i64 4
  store i64 %a4, ptr %t135
  %t136 = getelementptr i64, ptr %t130, i64 5
  store i64 %a5, ptr %t136
  %t137 = getelementptr i64, ptr %t130, i64 6
  store i64 %a6, ptr %t137
  %t138 = getelementptr i64, ptr %t130, i64 7
  store i64 %a7, ptr %t138
  %t139 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t130, ptr %overflow)
  %t140 = call i64 @rt_null_p(i64 %t139)
  %t141 = icmp ne i64 %t140, 1
  br i1 %t141, label %then40, label %else41
then40:
  ret i64 2
else41:
  %t142 = load i64, ptr @"scheme.base:reverse"
  call void @rt_check_callable(i64 %t142)
  %t143 = and i64 %t142, -8
  %t144 = inttoptr i64 %t143 to ptr
  %t145 = load i64, ptr %t144
  %t146 = inttoptr i64 %t145 to ptr
  %t147 = call fastcc i64%t146(i64 %t142, i64 1, i64 %t139, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t148 = call ptr @rt_alloc_words(i64 2)
  %t149 = ptrtoint ptr %t148 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_277" to i64), ptr %t148
  %t150 = or i64 %t149, 4
  %t151 = getelementptr i64, ptr %t148, i64 1
  store i64 %t150, ptr %t151
  %t152 = call i64 @rt_car(i64 %t147)
  %t153 = call i64 @rt_cdr(i64 %t147)
  %t154 = musttail call fastcc i64 @"scheme.base:code_277"(i64 %t150, i64 2, i64 %t152, i64 %t153, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t154
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cappend"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t155 = call i64 @rt_null_p(i64 2)
  %t156 = icmp ne i64 %t155, 1
  br i1 %t156, label %then42, label %else43
then42:
  ret i64 2
else43:
  %t157 = load i64, ptr @"scheme.base:reverse"
  call void @rt_check_callable(i64 %t157)
  %t158 = and i64 %t157, -8
  %t159 = inttoptr i64 %t158 to ptr
  %t160 = load i64, ptr %t159
  %t161 = inttoptr i64 %t160 to ptr
  %t162 = call fastcc i64%t161(i64 %t157, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t163 = call ptr @rt_alloc_words(i64 2)
  %t164 = ptrtoint ptr %t163 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_277" to i64), ptr %t163
  %t165 = or i64 %t164, 4
  %t166 = getelementptr i64, ptr %t163, i64 1
  store i64 %t165, ptr %t166
  %t167 = call i64 @rt_car(i64 %t162)
  %t168 = call i64 @rt_cdr(i64 %t162)
  %t169 = musttail call fastcc i64 @"scheme.base:code_277"(i64 %t165, i64 2, i64 %t167, i64 %t168, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t169
}

define fastcc i64 @"scheme.base:code:%map1"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t174 = icmp eq i64 %argc, 2
  br i1 %t174, label %argok45, label %arityerr44
arityerr44:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.27)
  unreachable
argok45:
  %t175 = call i64 @rt_null_p(i64 %a1)
  %t176 = icmp ne i64 %t175, 1
  br i1 %t176, label %then46, label %else47
then46:
  ret i64 2
else47:
  %t177 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t178 = and i64 %a0, -8
  %t179 = inttoptr i64 %t178 to ptr
  %t180 = load i64, ptr %t179
  %t181 = inttoptr i64 %t180 to ptr
  %t182 = call fastcc i64%t181(i64 %a0, i64 1, i64 %t177, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t183 = call i64 @rt_cdr(i64 %a1)
  %t184 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t184)
  %t185 = and i64 %t184, -8
  %t186 = inttoptr i64 %t185 to ptr
  %t187 = load i64, ptr %t186
  %t188 = inttoptr i64 %t187 to ptr
  %t189 = call fastcc i64%t188(i64 %t184, i64 2, i64 %a0, i64 %t183, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t190 = call i64 @rt_cons(i64 %t182, i64 %t189)
  ret i64 %t190
}

define fastcc i64 @"scheme.base:code:%any-null?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t195 = icmp eq i64 %argc, 1
  br i1 %t195, label %argok49, label %arityerr48
arityerr48:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.29)
  unreachable
argok49:
  %t196 = call i64 @rt_null_p(i64 %a0)
  %t197 = icmp ne i64 %t196, 1
  br i1 %t197, label %then50, label %else51
then50:
  ret i64 1
else51:
  %t198 = call i64 @rt_car(i64 %a0)
  %t199 = call i64 @rt_null_p(i64 %t198)
  %t200 = icmp ne i64 %t199, 1
  br i1 %t200, label %then52, label %else53
then52:
  ret i64 257
else53:
  %t201 = call i64 @rt_cdr(i64 %a0)
  %t202 = load i64, ptr @"scheme.base:%any-null?"
  call void @rt_check_callable(i64 %t202)
  %t203 = and i64 %t202, -8
  %t204 = inttoptr i64 %t203 to ptr
  %t205 = load i64, ptr %t204
  %t206 = inttoptr i64 %t205 to ptr
  %t207 = musttail call fastcc i64 %t206(i64 %t202, i64 1, i64 %t201, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t207
}

define fastcc i64 @"scheme.base:code_289"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t212 = icmp eq i64 %argc, 1
  br i1 %t212, label %argok55, label %arityerr54
arityerr54:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok55:
  %t213 = call i64 @rt_car(i64 %a0)
  ret i64 %t213
}

define fastcc i64 @"scheme.base:code_291"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t214 = icmp eq i64 %argc, 1
  br i1 %t214, label %argok57, label %arityerr56
arityerr56:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok57:
  %t215 = call i64 @rt_cdr(i64 %a0)
  ret i64 %t215
}

define fastcc i64 @"scheme.base:code:%mapn"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t216 = icmp eq i64 %argc, 2
  br i1 %t216, label %argok59, label %arityerr58
arityerr58:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.31)
  unreachable
argok59:
  %t217 = load i64, ptr @"scheme.base:%any-null?"
  call void @rt_check_callable(i64 %t217)
  %t218 = and i64 %t217, -8
  %t219 = inttoptr i64 %t218 to ptr
  %t220 = load i64, ptr %t219
  %t221 = inttoptr i64 %t220 to ptr
  %t222 = call fastcc i64%t221(i64 %t217, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t223 = icmp ne i64 %t222, 1
  br i1 %t223, label %then60, label %else61
then60:
  ret i64 2
else61:
  %t224 = call ptr @rt_alloc_words(i64 1)
  %t225 = ptrtoint ptr %t224 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_289" to i64), ptr %t224
  %t226 = or i64 %t225, 4
  %t227 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t227)
  %t228 = and i64 %t227, -8
  %t229 = inttoptr i64 %t228 to ptr
  %t230 = load i64, ptr %t229
  %t231 = inttoptr i64 %t230 to ptr
  %t232 = call fastcc i64%t231(i64 %t227, i64 2, i64 %t226, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  call void @rt_check_callable(i64 %a0)
  %t233 = and i64 %a0, -8
  %t234 = inttoptr i64 %t233 to ptr
  %t235 = load i64, ptr %t234
  %t236 = inttoptr i64 %t235 to ptr
  %t237 = call i64 @rt_list_length(i64 %t232)
  %t238 = add i64 0, %t237
  %t239 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t232, i64 8)
  %t251 = getelementptr i64, ptr %t239, i64 0
  %t243 = load i64, ptr %t251
  %t252 = getelementptr i64, ptr %t239, i64 1
  %t244 = load i64, ptr %t252
  %t253 = getelementptr i64, ptr %t239, i64 2
  %t245 = load i64, ptr %t253
  %t254 = getelementptr i64, ptr %t239, i64 3
  %t246 = load i64, ptr %t254
  %t255 = getelementptr i64, ptr %t239, i64 4
  %t247 = load i64, ptr %t255
  %t256 = getelementptr i64, ptr %t239, i64 5
  %t248 = load i64, ptr %t256
  %t257 = getelementptr i64, ptr %t239, i64 6
  %t249 = load i64, ptr %t257
  %t258 = getelementptr i64, ptr %t239, i64 7
  %t250 = load i64, ptr %t258
  %t240 = icmp sgt i64 %t238, 8
  %t241 = getelementptr i64, ptr %t239, i64 8
  %t242 = select i1 %t240, ptr %t241, ptr null
  %t259 = call fastcc i64%t236(i64 %a0, i64 %t238, i64 %t243, i64 %t244, i64 %t245, i64 %t246, i64 %t247, i64 %t248, i64 %t249, i64 %t250, ptr %t242)
  %t260 = call ptr @rt_alloc_words(i64 1)
  %t261 = ptrtoint ptr %t260 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_291" to i64), ptr %t260
  %t262 = or i64 %t261, 4
  %t263 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t263)
  %t264 = and i64 %t263, -8
  %t265 = inttoptr i64 %t264 to ptr
  %t266 = load i64, ptr %t265
  %t267 = inttoptr i64 %t266 to ptr
  %t268 = call fastcc i64%t267(i64 %t263, i64 2, i64 %t262, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t269 = load i64, ptr @"scheme.base:%mapn"
  call void @rt_check_callable(i64 %t269)
  %t270 = and i64 %t269, -8
  %t271 = inttoptr i64 %t270 to ptr
  %t272 = load i64, ptr %t271
  %t273 = inttoptr i64 %t272 to ptr
  %t274 = call fastcc i64%t273(i64 %t269, i64 2, i64 %a0, i64 %t268, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t275 = call i64 @rt_cons(i64 %t259, i64 %t274)
  ret i64 %t275
}

define fastcc i64 @"scheme.base:code:map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t280 = icmp sge i64 %argc, 2
  br i1 %t280, label %argok63, label %arityerr62
arityerr62:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.33)
  unreachable
argok63:
  %t281 = call ptr @rt_alloc_words(i64 8)
  %t282 = getelementptr i64, ptr %t281, i64 0
  store i64 %a0, ptr %t282
  %t283 = getelementptr i64, ptr %t281, i64 1
  store i64 %a1, ptr %t283
  %t284 = getelementptr i64, ptr %t281, i64 2
  store i64 %a2, ptr %t284
  %t285 = getelementptr i64, ptr %t281, i64 3
  store i64 %a3, ptr %t285
  %t286 = getelementptr i64, ptr %t281, i64 4
  store i64 %a4, ptr %t286
  %t287 = getelementptr i64, ptr %t281, i64 5
  store i64 %a5, ptr %t287
  %t288 = getelementptr i64, ptr %t281, i64 6
  store i64 %a6, ptr %t288
  %t289 = getelementptr i64, ptr %t281, i64 7
  store i64 %a7, ptr %t289
  %t290 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t281, ptr %overflow)
  %t291 = call i64 @rt_null_p(i64 %t290)
  %t292 = icmp ne i64 %t291, 1
  br i1 %t292, label %then64, label %else65
then64:
  %t293 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t293)
  %t294 = and i64 %t293, -8
  %t295 = inttoptr i64 %t294 to ptr
  %t296 = load i64, ptr %t295
  %t297 = inttoptr i64 %t296 to ptr
  %t298 = musttail call fastcc i64 %t297(i64 %t293, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t298
else65:
  %t299 = call i64 @rt_cons(i64 %a1, i64 %t290)
  %t300 = load i64, ptr @"scheme.base:%mapn"
  call void @rt_check_callable(i64 %t300)
  %t301 = and i64 %t300, -8
  %t302 = inttoptr i64 %t301 to ptr
  %t303 = load i64, ptr %t302
  %t304 = inttoptr i64 %t303 to ptr
  %t305 = musttail call fastcc i64 %t304(i64 %t300, i64 2, i64 %a0, i64 %t299, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t305
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmap"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t306 = call i64 @rt_null_p(i64 2)
  %t307 = icmp ne i64 %t306, 1
  br i1 %t307, label %then66, label %else67
then66:
  %t308 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t308)
  %t309 = and i64 %t308, -8
  %t310 = inttoptr i64 %t309 to ptr
  %t311 = load i64, ptr %t310
  %t312 = inttoptr i64 %t311 to ptr
  %t313 = musttail call fastcc i64 %t312(i64 %t308, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t313
else67:
  %t314 = call i64 @rt_cons(i64 %a1, i64 2)
  %t315 = load i64, ptr @"scheme.base:%mapn"
  call void @rt_check_callable(i64 %t315)
  %t316 = and i64 %t315, -8
  %t317 = inttoptr i64 %t316 to ptr
  %t318 = load i64, ptr %t317
  %t319 = inttoptr i64 %t318 to ptr
  %t320 = musttail call fastcc i64 %t319(i64 %t315, i64 2, i64 %a0, i64 %t314, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t320
}

define fastcc i64 @"scheme.base:code:memq"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t325 = icmp eq i64 %argc, 2
  br i1 %t325, label %argok69, label %arityerr68
arityerr68:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.35)
  unreachable
argok69:
  %t326 = call i64 @rt_null_p(i64 %a1)
  %t327 = icmp ne i64 %t326, 1
  br i1 %t327, label %then70, label %else71
then70:
  ret i64 1
else71:
  %t328 = call i64 @rt_car(i64 %a1)
  %t329 = call i64 @rt_eq_p(i64 %a0, i64 %t328)
  %t330 = icmp ne i64 %t329, 1
  br i1 %t330, label %then72, label %else73
then72:
  ret i64 %a1
else73:
  %t331 = call i64 @rt_cdr(i64 %a1)
  %t332 = load i64, ptr @"scheme.base:memq"
  call void @rt_check_callable(i64 %t332)
  %t333 = and i64 %t332, -8
  %t334 = inttoptr i64 %t333 to ptr
  %t335 = load i64, ptr %t334
  %t336 = inttoptr i64 %t335 to ptr
  %t337 = musttail call fastcc i64 %t336(i64 %t332, i64 2, i64 %a0, i64 %t331, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t337
}

define fastcc i64 @"scheme.base:code:memv"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t342 = icmp eq i64 %argc, 2
  br i1 %t342, label %argok75, label %arityerr74
arityerr74:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.37)
  unreachable
argok75:
  %t343 = call i64 @rt_null_p(i64 %a1)
  %t344 = icmp ne i64 %t343, 1
  br i1 %t344, label %then76, label %else77
then76:
  ret i64 1
else77:
  %t345 = call i64 @rt_car(i64 %a1)
  %t346 = call i64 @rt_eqv_p(i64 %a0, i64 %t345)
  %t347 = icmp ne i64 %t346, 1
  br i1 %t347, label %then78, label %else79
then78:
  ret i64 %a1
else79:
  %t348 = call i64 @rt_cdr(i64 %a1)
  %t349 = load i64, ptr @"scheme.base:memv"
  call void @rt_check_callable(i64 %t349)
  %t350 = and i64 %t349, -8
  %t351 = inttoptr i64 %t350 to ptr
  %t352 = load i64, ptr %t351
  %t353 = inttoptr i64 %t352 to ptr
  %t354 = musttail call fastcc i64 %t353(i64 %t349, i64 2, i64 %a0, i64 %t348, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t354
}

define fastcc i64 @"scheme.base:code:assq"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t359 = icmp eq i64 %argc, 2
  br i1 %t359, label %argok81, label %arityerr80
arityerr80:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.39)
  unreachable
argok81:
  %t360 = call i64 @rt_null_p(i64 %a1)
  %t361 = icmp ne i64 %t360, 1
  br i1 %t361, label %then82, label %else83
then82:
  ret i64 1
else83:
  %t362 = call i64 @rt_car(i64 %a1)
  %t363 = call i64 @rt_car(i64 %t362)
  %t364 = call i64 @rt_eq_p(i64 %a0, i64 %t363)
  %t365 = icmp ne i64 %t364, 1
  br i1 %t365, label %then84, label %else85
then84:
  %t366 = call i64 @rt_car(i64 %a1)
  ret i64 %t366
else85:
  %t367 = call i64 @rt_cdr(i64 %a1)
  %t368 = load i64, ptr @"scheme.base:assq"
  call void @rt_check_callable(i64 %t368)
  %t369 = and i64 %t368, -8
  %t370 = inttoptr i64 %t369 to ptr
  %t371 = load i64, ptr %t370
  %t372 = inttoptr i64 %t371 to ptr
  %t373 = musttail call fastcc i64 %t372(i64 %t368, i64 2, i64 %a0, i64 %t367, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t373
}

define fastcc i64 @"scheme.base:code:member"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t378 = icmp sge i64 %argc, 2
  br i1 %t378, label %argok87, label %arityerr86
arityerr86:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.41)
  unreachable
argok87:
  %t379 = call ptr @rt_alloc_words(i64 8)
  %t380 = getelementptr i64, ptr %t379, i64 0
  store i64 %a0, ptr %t380
  %t381 = getelementptr i64, ptr %t379, i64 1
  store i64 %a1, ptr %t381
  %t382 = getelementptr i64, ptr %t379, i64 2
  store i64 %a2, ptr %t382
  %t383 = getelementptr i64, ptr %t379, i64 3
  store i64 %a3, ptr %t383
  %t384 = getelementptr i64, ptr %t379, i64 4
  store i64 %a4, ptr %t384
  %t385 = getelementptr i64, ptr %t379, i64 5
  store i64 %a5, ptr %t385
  %t386 = getelementptr i64, ptr %t379, i64 6
  store i64 %a6, ptr %t386
  %t387 = getelementptr i64, ptr %t379, i64 7
  store i64 %a7, ptr %t387
  %t388 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t379, ptr %overflow)
  %t389 = call i64 @rt_null_p(i64 %t388)
  %t390 = icmp ne i64 %t389, 1
  br i1 %t390, label %then88, label %else89
then88:
  %t391 = call i64 @rt_null_p(i64 %a1)
  %t392 = icmp ne i64 %t391, 1
  br i1 %t392, label %then90, label %else91
then90:
  ret i64 1
else91:
  %t393 = call i64 @rt_car(i64 %a1)
  %t394 = call i64 @rt_equal(i64 %a0, i64 %t393)
  %t395 = icmp ne i64 %t394, 1
  br i1 %t395, label %then92, label %else93
then92:
  ret i64 %a1
else93:
  %t396 = call i64 @rt_cdr(i64 %a1)
  %t397 = load i64, ptr @"scheme.base:member"
  call void @rt_check_callable(i64 %t397)
  %t398 = and i64 %t397, -8
  %t399 = inttoptr i64 %t398 to ptr
  %t400 = load i64, ptr %t399
  %t401 = inttoptr i64 %t400 to ptr
  %t402 = musttail call fastcc i64 %t401(i64 %t397, i64 2, i64 %a0, i64 %t396, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t402
else89:
  %t403 = call i64 @rt_car(i64 %t388)
  %t404 = load i64, ptr @"scheme.base:member-by"
  call void @rt_check_callable(i64 %t404)
  %t405 = and i64 %t404, -8
  %t406 = inttoptr i64 %t405 to ptr
  %t407 = load i64, ptr %t406
  %t408 = inttoptr i64 %t407 to ptr
  %t409 = musttail call fastcc i64 %t408(i64 %t404, i64 3, i64 %a0, i64 %a1, i64 %t403, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t409
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmember"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t410 = call i64 @rt_null_p(i64 2)
  %t411 = icmp ne i64 %t410, 1
  br i1 %t411, label %then94, label %else95
then94:
  %t412 = call i64 @rt_null_p(i64 %a1)
  %t413 = icmp ne i64 %t412, 1
  br i1 %t413, label %then96, label %else97
then96:
  ret i64 1
else97:
  %t414 = call i64 @rt_car(i64 %a1)
  %t415 = call i64 @rt_equal(i64 %a0, i64 %t414)
  %t416 = icmp ne i64 %t415, 1
  br i1 %t416, label %then98, label %else99
then98:
  ret i64 %a1
else99:
  %t417 = call i64 @rt_cdr(i64 %a1)
  %t418 = load i64, ptr @"scheme.base:member"
  call void @rt_check_callable(i64 %t418)
  %t419 = and i64 %t418, -8
  %t420 = inttoptr i64 %t419 to ptr
  %t421 = load i64, ptr %t420
  %t422 = inttoptr i64 %t421 to ptr
  %t423 = musttail call fastcc i64 %t422(i64 %t418, i64 2, i64 %a0, i64 %t417, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t423
else95:
  %t424 = call i64 @rt_car(i64 2)
  %t425 = load i64, ptr @"scheme.base:member-by"
  call void @rt_check_callable(i64 %t425)
  %t426 = and i64 %t425, -8
  %t427 = inttoptr i64 %t426 to ptr
  %t428 = load i64, ptr %t427
  %t429 = inttoptr i64 %t428 to ptr
  %t430 = musttail call fastcc i64 %t429(i64 %t425, i64 3, i64 %a0, i64 %a1, i64 %t424, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t430
}

define fastcc i64 @"scheme.base:code:member-by"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t435 = icmp eq i64 %argc, 3
  br i1 %t435, label %argok101, label %arityerr100
arityerr100:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.43)
  unreachable
argok101:
  %t436 = call i64 @rt_null_p(i64 %a1)
  %t437 = icmp ne i64 %t436, 1
  br i1 %t437, label %then102, label %else103
then102:
  ret i64 1
else103:
  %t438 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a2)
  %t439 = and i64 %a2, -8
  %t440 = inttoptr i64 %t439 to ptr
  %t441 = load i64, ptr %t440
  %t442 = inttoptr i64 %t441 to ptr
  %t443 = call fastcc i64%t442(i64 %a2, i64 2, i64 %a0, i64 %t438, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t444 = icmp ne i64 %t443, 1
  br i1 %t444, label %then104, label %else105
then104:
  ret i64 %a1
else105:
  %t445 = call i64 @rt_cdr(i64 %a1)
  %t446 = load i64, ptr @"scheme.base:member-by"
  call void @rt_check_callable(i64 %t446)
  %t447 = and i64 %t446, -8
  %t448 = inttoptr i64 %t447 to ptr
  %t449 = load i64, ptr %t448
  %t450 = inttoptr i64 %t449 to ptr
  %t451 = musttail call fastcc i64 %t450(i64 %t446, i64 3, i64 %a0, i64 %t445, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t451
}

define fastcc i64 @"scheme.base:code:assoc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t456 = icmp sge i64 %argc, 2
  br i1 %t456, label %argok107, label %arityerr106
arityerr106:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.45)
  unreachable
argok107:
  %t457 = call ptr @rt_alloc_words(i64 8)
  %t458 = getelementptr i64, ptr %t457, i64 0
  store i64 %a0, ptr %t458
  %t459 = getelementptr i64, ptr %t457, i64 1
  store i64 %a1, ptr %t459
  %t460 = getelementptr i64, ptr %t457, i64 2
  store i64 %a2, ptr %t460
  %t461 = getelementptr i64, ptr %t457, i64 3
  store i64 %a3, ptr %t461
  %t462 = getelementptr i64, ptr %t457, i64 4
  store i64 %a4, ptr %t462
  %t463 = getelementptr i64, ptr %t457, i64 5
  store i64 %a5, ptr %t463
  %t464 = getelementptr i64, ptr %t457, i64 6
  store i64 %a6, ptr %t464
  %t465 = getelementptr i64, ptr %t457, i64 7
  store i64 %a7, ptr %t465
  %t466 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t457, ptr %overflow)
  %t467 = call i64 @rt_null_p(i64 %t466)
  %t468 = icmp ne i64 %t467, 1
  br i1 %t468, label %then108, label %else109
then108:
  %t469 = call i64 @rt_null_p(i64 %a1)
  %t470 = icmp ne i64 %t469, 1
  br i1 %t470, label %then110, label %else111
then110:
  ret i64 1
else111:
  %t471 = call i64 @rt_car(i64 %a1)
  %t472 = call i64 @rt_car(i64 %t471)
  %t473 = call i64 @rt_equal(i64 %a0, i64 %t472)
  %t474 = icmp ne i64 %t473, 1
  br i1 %t474, label %then112, label %else113
then112:
  %t475 = call i64 @rt_car(i64 %a1)
  ret i64 %t475
else113:
  %t476 = call i64 @rt_cdr(i64 %a1)
  %t477 = load i64, ptr @"scheme.base:assoc"
  call void @rt_check_callable(i64 %t477)
  %t478 = and i64 %t477, -8
  %t479 = inttoptr i64 %t478 to ptr
  %t480 = load i64, ptr %t479
  %t481 = inttoptr i64 %t480 to ptr
  %t482 = musttail call fastcc i64 %t481(i64 %t477, i64 2, i64 %a0, i64 %t476, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t482
else109:
  %t483 = call i64 @rt_car(i64 %t466)
  %t484 = load i64, ptr @"scheme.base:assoc-by"
  call void @rt_check_callable(i64 %t484)
  %t485 = and i64 %t484, -8
  %t486 = inttoptr i64 %t485 to ptr
  %t487 = load i64, ptr %t486
  %t488 = inttoptr i64 %t487 to ptr
  %t489 = musttail call fastcc i64 %t488(i64 %t484, i64 3, i64 %a0, i64 %a1, i64 %t483, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t489
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cassoc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t490 = call i64 @rt_null_p(i64 2)
  %t491 = icmp ne i64 %t490, 1
  br i1 %t491, label %then114, label %else115
then114:
  %t492 = call i64 @rt_null_p(i64 %a1)
  %t493 = icmp ne i64 %t492, 1
  br i1 %t493, label %then116, label %else117
then116:
  ret i64 1
else117:
  %t494 = call i64 @rt_car(i64 %a1)
  %t495 = call i64 @rt_car(i64 %t494)
  %t496 = call i64 @rt_equal(i64 %a0, i64 %t495)
  %t497 = icmp ne i64 %t496, 1
  br i1 %t497, label %then118, label %else119
then118:
  %t498 = call i64 @rt_car(i64 %a1)
  ret i64 %t498
else119:
  %t499 = call i64 @rt_cdr(i64 %a1)
  %t500 = load i64, ptr @"scheme.base:assoc"
  call void @rt_check_callable(i64 %t500)
  %t501 = and i64 %t500, -8
  %t502 = inttoptr i64 %t501 to ptr
  %t503 = load i64, ptr %t502
  %t504 = inttoptr i64 %t503 to ptr
  %t505 = musttail call fastcc i64 %t504(i64 %t500, i64 2, i64 %a0, i64 %t499, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t505
else115:
  %t506 = call i64 @rt_car(i64 2)
  %t507 = load i64, ptr @"scheme.base:assoc-by"
  call void @rt_check_callable(i64 %t507)
  %t508 = and i64 %t507, -8
  %t509 = inttoptr i64 %t508 to ptr
  %t510 = load i64, ptr %t509
  %t511 = inttoptr i64 %t510 to ptr
  %t512 = musttail call fastcc i64 %t511(i64 %t507, i64 3, i64 %a0, i64 %a1, i64 %t506, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t512
}

define fastcc i64 @"scheme.base:code:assoc-by"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t517 = icmp eq i64 %argc, 3
  br i1 %t517, label %argok121, label %arityerr120
arityerr120:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.47)
  unreachable
argok121:
  %t518 = call i64 @rt_null_p(i64 %a1)
  %t519 = icmp ne i64 %t518, 1
  br i1 %t519, label %then122, label %else123
then122:
  ret i64 1
else123:
  %t520 = call i64 @rt_car(i64 %a1)
  %t521 = call i64 @rt_car(i64 %t520)
  call void @rt_check_callable(i64 %a2)
  %t522 = and i64 %a2, -8
  %t523 = inttoptr i64 %t522 to ptr
  %t524 = load i64, ptr %t523
  %t525 = inttoptr i64 %t524 to ptr
  %t526 = call fastcc i64%t525(i64 %a2, i64 2, i64 %a0, i64 %t521, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t527 = icmp ne i64 %t526, 1
  br i1 %t527, label %then124, label %else125
then124:
  %t528 = call i64 @rt_car(i64 %a1)
  ret i64 %t528
else125:
  %t529 = call i64 @rt_cdr(i64 %a1)
  %t530 = load i64, ptr @"scheme.base:assoc-by"
  call void @rt_check_callable(i64 %t530)
  %t531 = and i64 %t530, -8
  %t532 = inttoptr i64 %t531 to ptr
  %t533 = load i64, ptr %t532
  %t534 = inttoptr i64 %t533 to ptr
  %t535 = musttail call fastcc i64 %t534(i64 %t530, i64 3, i64 %a0, i64 %t529, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t535
}

define fastcc i64 @"scheme.base:code:%for-each1"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t540 = icmp eq i64 %argc, 2
  br i1 %t540, label %argok127, label %arityerr126
arityerr126:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.49)
  unreachable
argok127:
  %t541 = call i64 @rt_null_p(i64 %a1)
  %t542 = icmp ne i64 %t541, 1
  br i1 %t542, label %then128, label %else129
then128:
  %t543 = icmp ne i64 1, 1
  br i1 %t543, label %then130, label %else131
then130:
  ret i64 1
else131:
  ret i64 17
else129:
  %t544 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t545 = and i64 %a0, -8
  %t546 = inttoptr i64 %t545 to ptr
  %t547 = load i64, ptr %t546
  %t548 = inttoptr i64 %t547 to ptr
  %t549 = call fastcc i64%t548(i64 %a0, i64 1, i64 %t544, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t550 = call i64 @rt_cdr(i64 %a1)
  %t551 = load i64, ptr @"scheme.base:%for-each1"
  call void @rt_check_callable(i64 %t551)
  %t552 = and i64 %t551, -8
  %t553 = inttoptr i64 %t552 to ptr
  %t554 = load i64, ptr %t553
  %t555 = inttoptr i64 %t554 to ptr
  %t556 = musttail call fastcc i64 %t555(i64 %t551, i64 2, i64 %a0, i64 %t550, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t556
}

define fastcc i64 @"scheme.base:code_336"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t561 = icmp eq i64 %argc, 1
  br i1 %t561, label %argok133, label %arityerr132
arityerr132:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok133:
  %t562 = call i64 @rt_car(i64 %a0)
  ret i64 %t562
}

define fastcc i64 @"scheme.base:code_338"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t563 = icmp eq i64 %argc, 1
  br i1 %t563, label %argok135, label %arityerr134
arityerr134:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok135:
  %t564 = call i64 @rt_cdr(i64 %a0)
  ret i64 %t564
}

define fastcc i64 @"scheme.base:code:%for-eachn"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t565 = icmp eq i64 %argc, 2
  br i1 %t565, label %argok137, label %arityerr136
arityerr136:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.51)
  unreachable
argok137:
  %t566 = load i64, ptr @"scheme.base:%any-null?"
  call void @rt_check_callable(i64 %t566)
  %t567 = and i64 %t566, -8
  %t568 = inttoptr i64 %t567 to ptr
  %t569 = load i64, ptr %t568
  %t570 = inttoptr i64 %t569 to ptr
  %t571 = call fastcc i64%t570(i64 %t566, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t572 = icmp ne i64 %t571, 1
  br i1 %t572, label %then138, label %else139
then138:
  %t573 = icmp ne i64 1, 1
  br i1 %t573, label %then140, label %else141
then140:
  ret i64 1
else141:
  ret i64 17
else139:
  %t574 = call ptr @rt_alloc_words(i64 1)
  %t575 = ptrtoint ptr %t574 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_336" to i64), ptr %t574
  %t576 = or i64 %t575, 4
  %t577 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t577)
  %t578 = and i64 %t577, -8
  %t579 = inttoptr i64 %t578 to ptr
  %t580 = load i64, ptr %t579
  %t581 = inttoptr i64 %t580 to ptr
  %t582 = call fastcc i64%t581(i64 %t577, i64 2, i64 %t576, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  call void @rt_check_callable(i64 %a0)
  %t583 = and i64 %a0, -8
  %t584 = inttoptr i64 %t583 to ptr
  %t585 = load i64, ptr %t584
  %t586 = inttoptr i64 %t585 to ptr
  %t587 = call i64 @rt_list_length(i64 %t582)
  %t588 = add i64 0, %t587
  %t589 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t582, i64 8)
  %t601 = getelementptr i64, ptr %t589, i64 0
  %t593 = load i64, ptr %t601
  %t602 = getelementptr i64, ptr %t589, i64 1
  %t594 = load i64, ptr %t602
  %t603 = getelementptr i64, ptr %t589, i64 2
  %t595 = load i64, ptr %t603
  %t604 = getelementptr i64, ptr %t589, i64 3
  %t596 = load i64, ptr %t604
  %t605 = getelementptr i64, ptr %t589, i64 4
  %t597 = load i64, ptr %t605
  %t606 = getelementptr i64, ptr %t589, i64 5
  %t598 = load i64, ptr %t606
  %t607 = getelementptr i64, ptr %t589, i64 6
  %t599 = load i64, ptr %t607
  %t608 = getelementptr i64, ptr %t589, i64 7
  %t600 = load i64, ptr %t608
  %t590 = icmp sgt i64 %t588, 8
  %t591 = getelementptr i64, ptr %t589, i64 8
  %t592 = select i1 %t590, ptr %t591, ptr null
  %t609 = call fastcc i64%t586(i64 %a0, i64 %t588, i64 %t593, i64 %t594, i64 %t595, i64 %t596, i64 %t597, i64 %t598, i64 %t599, i64 %t600, ptr %t592)
  %t610 = call ptr @rt_alloc_words(i64 1)
  %t611 = ptrtoint ptr %t610 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_338" to i64), ptr %t610
  %t612 = or i64 %t611, 4
  %t613 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t613)
  %t614 = and i64 %t613, -8
  %t615 = inttoptr i64 %t614 to ptr
  %t616 = load i64, ptr %t615
  %t617 = inttoptr i64 %t616 to ptr
  %t618 = call fastcc i64%t617(i64 %t613, i64 2, i64 %t612, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t619 = load i64, ptr @"scheme.base:%for-eachn"
  call void @rt_check_callable(i64 %t619)
  %t620 = and i64 %t619, -8
  %t621 = inttoptr i64 %t620 to ptr
  %t622 = load i64, ptr %t621
  %t623 = inttoptr i64 %t622 to ptr
  %t624 = musttail call fastcc i64 %t623(i64 %t619, i64 2, i64 %a0, i64 %t618, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t624
}

define fastcc i64 @"scheme.base:code:for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t629 = icmp sge i64 %argc, 2
  br i1 %t629, label %argok143, label %arityerr142
arityerr142:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.53)
  unreachable
argok143:
  %t630 = call ptr @rt_alloc_words(i64 8)
  %t631 = getelementptr i64, ptr %t630, i64 0
  store i64 %a0, ptr %t631
  %t632 = getelementptr i64, ptr %t630, i64 1
  store i64 %a1, ptr %t632
  %t633 = getelementptr i64, ptr %t630, i64 2
  store i64 %a2, ptr %t633
  %t634 = getelementptr i64, ptr %t630, i64 3
  store i64 %a3, ptr %t634
  %t635 = getelementptr i64, ptr %t630, i64 4
  store i64 %a4, ptr %t635
  %t636 = getelementptr i64, ptr %t630, i64 5
  store i64 %a5, ptr %t636
  %t637 = getelementptr i64, ptr %t630, i64 6
  store i64 %a6, ptr %t637
  %t638 = getelementptr i64, ptr %t630, i64 7
  store i64 %a7, ptr %t638
  %t639 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t630, ptr %overflow)
  %t640 = call i64 @rt_null_p(i64 %t639)
  %t641 = icmp ne i64 %t640, 1
  br i1 %t641, label %then144, label %else145
then144:
  %t642 = load i64, ptr @"scheme.base:%for-each1"
  call void @rt_check_callable(i64 %t642)
  %t643 = and i64 %t642, -8
  %t644 = inttoptr i64 %t643 to ptr
  %t645 = load i64, ptr %t644
  %t646 = inttoptr i64 %t645 to ptr
  %t647 = musttail call fastcc i64 %t646(i64 %t642, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t647
else145:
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
  br i1 %t656, label %then146, label %else147
then146:
  %t657 = load i64, ptr @"scheme.base:%for-each1"
  call void @rt_check_callable(i64 %t657)
  %t658 = and i64 %t657, -8
  %t659 = inttoptr i64 %t658 to ptr
  %t660 = load i64, ptr %t659
  %t661 = inttoptr i64 %t660 to ptr
  %t662 = musttail call fastcc i64 %t661(i64 %t657, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t662
else147:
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

define fastcc i64 @"scheme.base:code_354"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t674 = icmp eq i64 %argc, 2
  br i1 %t674, label %argok149, label %arityerr148
arityerr148:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.55)
  unreachable
argok149:
  %t675 = call i64 @rt_null_p(i64 %a1)
  %t676 = icmp ne i64 %t675, 1
  br i1 %t676, label %then150, label %else151
then150:
  ret i64 257
else151:
  %t677 = call i64 @rt_pair_p(i64 %a1)
  %t678 = call i64 @rt_not(i64 %t677)
  %t679 = icmp ne i64 %t678, 1
  br i1 %t679, label %then152, label %else153
then152:
  ret i64 1
else153:
  %t680 = call i64 @rt_cdr(i64 %a1)
  %t681 = call i64 @rt_null_p(i64 %t680)
  %t682 = icmp ne i64 %t681, 1
  br i1 %t682, label %then154, label %else155
then154:
  ret i64 257
else155:
  %t683 = call i64 @rt_pair_p(i64 %t680)
  %t684 = call i64 @rt_not(i64 %t683)
  %t685 = icmp ne i64 %t684, 1
  br i1 %t685, label %then156, label %else157
then156:
  ret i64 1
else157:
  %t686 = call i64 @rt_cdr(i64 %a0)
  %t687 = call i64 @rt_cdr(i64 %t680)
  %t688 = call i64 @rt_eq_p(i64 %t686, i64 %t687)
  %t689 = icmp ne i64 %t688, 1
  br i1 %t689, label %then158, label %else159
then158:
  ret i64 1
else159:
  %t690 = musttail call fastcc i64 @"scheme.base:code_354"(i64 %self, i64 2, i64 %t686, i64 %t687, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t690
}

define fastcc i64 @"scheme.base:code:list?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t691 = icmp eq i64 %argc, 1
  br i1 %t691, label %argok161, label %arityerr160
arityerr160:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.57)
  unreachable
argok161:
  %t692 = call ptr @rt_alloc_words(i64 2)
  %t693 = ptrtoint ptr %t692 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_354" to i64), ptr %t692
  %t694 = or i64 %t693, 4
  %t695 = getelementptr i64, ptr %t692, i64 1
  store i64 %t694, ptr %t695
  %t696 = musttail call fastcc i64 @"scheme.base:code_354"(i64 %t694, i64 2, i64 %a0, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t696
}

define fastcc i64 @"scheme.base:code:zero?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t701 = icmp eq i64 %argc, 1
  br i1 %t701, label %argok163, label %arityerr162
arityerr162:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.59)
  unreachable
argok163:
  %t702 = or i64 %a0, 0
  %t703 = and i64 %t702, 7
  %t704 = icmp eq i64 %t703, 0
  br i1 %t704, label %fixfast164, label %fixslow165
fixfast164:
  %t705 = icmp eq i64 %a0, 0
  %t706 = select i1 %t705, i64 257, i64 1
  br label %fixmerge166
fixslow165:
  %t707 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge166
fixmerge166:
  %t708 = phi i64 [ %t706, %fixfast164 ], [ %t707, %fixslow165 ]
  ret i64 %t708
}

define fastcc i64 @"scheme.base:code:list-tail"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t713 = icmp eq i64 %argc, 2
  br i1 %t713, label %argok168, label %arityerr167
arityerr167:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.61)
  unreachable
argok168:
  %t714 = load i64, ptr @"scheme.base:zero?"
  call void @rt_check_callable(i64 %t714)
  %t715 = and i64 %t714, -8
  %t716 = inttoptr i64 %t715 to ptr
  %t717 = load i64, ptr %t716
  %t718 = inttoptr i64 %t717 to ptr
  %t719 = call fastcc i64%t718(i64 %t714, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t720 = icmp ne i64 %t719, 1
  br i1 %t720, label %then169, label %else170
then169:
  ret i64 %a0
else170:
  %t721 = call i64 @rt_cdr(i64 %a0)
  %t722 = or i64 %a1, 8
  %t723 = and i64 %t722, 7
  %t724 = icmp eq i64 %t723, 0
  br i1 %t724, label %fixfast171, label %fixslow172
fixfast171:
  %t725 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a1, i64 8)
  %t726 = extractvalue {i64, i1} %t725, 0
  %t727 = extractvalue {i64, i1} %t725, 1
  br i1 %t727, label %fixslow172, label %fixmerge173
fixslow172:
  %t728 = call i64 @rt_sub(i64 %a1, i64 8)
  br label %fixmerge173
fixmerge173:
  %t729 = phi i64 [ %t726, %fixfast171 ], [ %t728, %fixslow172 ]
  %t730 = load i64, ptr @"scheme.base:list-tail"
  call void @rt_check_callable(i64 %t730)
  %t731 = and i64 %t730, -8
  %t732 = inttoptr i64 %t731 to ptr
  %t733 = load i64, ptr %t732
  %t734 = inttoptr i64 %t733 to ptr
  %t735 = musttail call fastcc i64 %t734(i64 %t730, i64 2, i64 %t721, i64 %t729, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t735
}

define fastcc i64 @"scheme.base:code:list-ref"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t740 = icmp eq i64 %argc, 2
  br i1 %t740, label %argok175, label %arityerr174
arityerr174:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.63)
  unreachable
argok175:
  %t741 = load i64, ptr @"scheme.base:list-tail"
  call void @rt_check_callable(i64 %t741)
  %t742 = and i64 %t741, -8
  %t743 = inttoptr i64 %t742 to ptr
  %t744 = load i64, ptr %t743
  %t745 = inttoptr i64 %t744 to ptr
  %t746 = call fastcc i64%t745(i64 %t741, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t747 = call i64 @rt_car(i64 %t746)
  ret i64 %t747
}

define fastcc i64 @"scheme.base:code:list-set!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t752 = icmp eq i64 %argc, 3
  br i1 %t752, label %argok177, label %arityerr176
arityerr176:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.65)
  unreachable
argok177:
  %t753 = load i64, ptr @"scheme.base:list-tail"
  call void @rt_check_callable(i64 %t753)
  %t754 = and i64 %t753, -8
  %t755 = inttoptr i64 %t754 to ptr
  %t756 = load i64, ptr %t755
  %t757 = inttoptr i64 %t756 to ptr
  %t758 = call fastcc i64%t757(i64 %t753, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t759 = call i64 @rt_set_car(i64 %t758, i64 %a2)
  ret i64 %t759
}

define fastcc i64 @"scheme.base:code_377"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t764 = icmp eq i64 %argc, 2
  br i1 %t764, label %argok179, label %arityerr178
arityerr178:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.67)
  unreachable
argok179:
  %t765 = load i64, ptr @"scheme.base:zero?"
  call void @rt_check_callable(i64 %t765)
  %t766 = and i64 %t765, -8
  %t767 = inttoptr i64 %t766 to ptr
  %t768 = load i64, ptr %t767
  %t769 = inttoptr i64 %t768 to ptr
  %t770 = call fastcc i64%t769(i64 %t765, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t771 = icmp ne i64 %t770, 1
  br i1 %t771, label %then180, label %else181
then180:
  ret i64 %a1
else181:
  %t772 = or i64 %a0, 8
  %t773 = and i64 %t772, 7
  %t774 = icmp eq i64 %t773, 0
  br i1 %t774, label %fixfast182, label %fixslow183
fixfast182:
  %t775 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t776 = extractvalue {i64, i1} %t775, 0
  %t777 = extractvalue {i64, i1} %t775, 1
  br i1 %t777, label %fixslow183, label %fixmerge184
fixslow183:
  %t778 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge184
fixmerge184:
  %t779 = phi i64 [ %t776, %fixfast182 ], [ %t778, %fixslow183 ]
  %t780 = and i64 %self, -8
  %t781 = inttoptr i64 %t780 to ptr
  %t782 = getelementptr i64, ptr %t781, i64 2
  %t783 = load i64, ptr %t782
  %t784 = call i64 @rt_cons(i64 %t783, i64 %a1)
  %t785 = musttail call fastcc i64 @"scheme.base:code_377"(i64 %self, i64 2, i64 %t779, i64 %t784, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t785
}

define fastcc i64 @"scheme.base:code:make-list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t786 = icmp sge i64 %argc, 1
  br i1 %t786, label %argok186, label %arityerr185
arityerr185:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.69)
  unreachable
argok186:
  %t787 = call ptr @rt_alloc_words(i64 8)
  %t788 = getelementptr i64, ptr %t787, i64 0
  store i64 %a0, ptr %t788
  %t789 = getelementptr i64, ptr %t787, i64 1
  store i64 %a1, ptr %t789
  %t790 = getelementptr i64, ptr %t787, i64 2
  store i64 %a2, ptr %t790
  %t791 = getelementptr i64, ptr %t787, i64 3
  store i64 %a3, ptr %t791
  %t792 = getelementptr i64, ptr %t787, i64 4
  store i64 %a4, ptr %t792
  %t793 = getelementptr i64, ptr %t787, i64 5
  store i64 %a5, ptr %t793
  %t794 = getelementptr i64, ptr %t787, i64 6
  store i64 %a6, ptr %t794
  %t795 = getelementptr i64, ptr %t787, i64 7
  store i64 %a7, ptr %t795
  %t796 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t787, ptr %overflow)
  %t797 = call i64 @rt_pair_p(i64 %t796)
  %t798 = icmp ne i64 %t797, 1
  br i1 %t798, label %then187, label %else188
then187:
  %t799 = call i64 @rt_car(i64 %t796)
  br label %merge189
else188:
  br label %merge189
merge189:
  %t800 = phi i64 [ %t799, %then187 ], [ 0, %else188 ]
  %t801 = call ptr @rt_alloc_words(i64 3)
  %t802 = ptrtoint ptr %t801 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_377" to i64), ptr %t801
  %t803 = or i64 %t802, 4
  %t804 = getelementptr i64, ptr %t801, i64 1
  store i64 %t803, ptr %t804
  %t805 = getelementptr i64, ptr %t801, i64 2
  store i64 %t800, ptr %t805
  %t806 = musttail call fastcc i64 @"scheme.base:code_377"(i64 %t803, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t806
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmake-list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t807 = call i64 @rt_pair_p(i64 2)
  %t808 = icmp ne i64 %t807, 1
  br i1 %t808, label %then190, label %else191
then190:
  %t809 = call i64 @rt_car(i64 2)
  br label %merge192
else191:
  br label %merge192
merge192:
  %t810 = phi i64 [ %t809, %then190 ], [ 0, %else191 ]
  %t811 = call ptr @rt_alloc_words(i64 3)
  %t812 = ptrtoint ptr %t811 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_377" to i64), ptr %t811
  %t813 = or i64 %t812, 4
  %t814 = getelementptr i64, ptr %t811, i64 1
  store i64 %t813, ptr %t814
  %t815 = getelementptr i64, ptr %t811, i64 2
  store i64 %t810, ptr %t815
  %t816 = musttail call fastcc i64 @"scheme.base:code_377"(i64 %t813, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t816
}

define fastcc i64 @"scheme.base:code:%minmax-fold"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t821 = icmp eq i64 %argc, 4
  br i1 %t821, label %argok194, label %arityerr193
arityerr193:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.71)
  unreachable
argok194:
  %t822 = call i64 @rt_null_p(i64 %a1)
  %t823 = icmp ne i64 %t822, 1
  br i1 %t823, label %then195, label %else196
then195:
  %t824 = icmp ne i64 %a3, 1
  br i1 %t824, label %then197, label %else198
then197:
  %t825 = call i64 @rt_exact_to_inexact(i64 %a2)
  ret i64 %t825
else198:
  ret i64 %a2
else196:
  %t826 = call i64 @rt_cdr(i64 %a1)
  %t827 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t828 = and i64 %a0, -8
  %t829 = inttoptr i64 %t828 to ptr
  %t830 = load i64, ptr %t829
  %t831 = inttoptr i64 %t830 to ptr
  %t832 = call fastcc i64%t831(i64 %a0, i64 2, i64 %a2, i64 %t827, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t833 = icmp ne i64 %a3, 1
  br i1 %t833, label %then199, label %else200
then199:
  br label %merge201
else200:
  %t834 = call i64 @rt_car(i64 %a1)
  %t835 = call i64 @rt_inexact_p(i64 %t834)
  br label %merge201
merge201:
  %t836 = phi i64 [ 257, %then199 ], [ %t835, %else200 ]
  %t837 = load i64, ptr @"scheme.base:%minmax-fold"
  call void @rt_check_callable(i64 %t837)
  %t838 = and i64 %t837, -8
  %t839 = inttoptr i64 %t838 to ptr
  %t840 = load i64, ptr %t839
  %t841 = inttoptr i64 %t840 to ptr
  %t842 = musttail call fastcc i64 %t841(i64 %t837, i64 4, i64 %a0, i64 %t826, i64 %t832, i64 %t836, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t842
}

define fastcc i64 @"scheme.base:code:%minmax"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t847 = icmp eq i64 %argc, 3
  br i1 %t847, label %argok203, label %arityerr202
arityerr202:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.73)
  unreachable
argok203:
  %t848 = call i64 @rt_inexact_p(i64 %a1)
  %t849 = load i64, ptr @"scheme.base:%minmax-fold"
  call void @rt_check_callable(i64 %t849)
  %t850 = and i64 %t849, -8
  %t851 = inttoptr i64 %t850 to ptr
  %t852 = load i64, ptr %t851
  %t853 = inttoptr i64 %t852 to ptr
  %t854 = musttail call fastcc i64 %t853(i64 %t849, i64 4, i64 %a0, i64 %a2, i64 %a1, i64 %t848, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t854
}

define fastcc i64 @"scheme.base:code_395"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t859 = icmp eq i64 %argc, 2
  br i1 %t859, label %argok205, label %arityerr204
arityerr204:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok205:
  %t860 = or i64 %a0, %a1
  %t861 = and i64 %t860, 7
  %t862 = icmp eq i64 %t861, 0
  br i1 %t862, label %fixfast206, label %fixslow207
fixfast206:
  %t863 = icmp slt i64 %a0, %a1
  %t864 = select i1 %t863, i64 257, i64 1
  br label %fixmerge208
fixslow207:
  %t865 = call i64 @rt_lt(i64 %a0, i64 %a1)
  br label %fixmerge208
fixmerge208:
  %t866 = phi i64 [ %t864, %fixfast206 ], [ %t865, %fixslow207 ]
  %t867 = icmp ne i64 %t866, 1
  br i1 %t867, label %then209, label %else210
then209:
  ret i64 %a1
else210:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:max"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t868 = icmp sge i64 %argc, 1
  br i1 %t868, label %argok212, label %arityerr211
arityerr211:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.75)
  unreachable
argok212:
  %t869 = call ptr @rt_alloc_words(i64 8)
  %t870 = getelementptr i64, ptr %t869, i64 0
  store i64 %a0, ptr %t870
  %t871 = getelementptr i64, ptr %t869, i64 1
  store i64 %a1, ptr %t871
  %t872 = getelementptr i64, ptr %t869, i64 2
  store i64 %a2, ptr %t872
  %t873 = getelementptr i64, ptr %t869, i64 3
  store i64 %a3, ptr %t873
  %t874 = getelementptr i64, ptr %t869, i64 4
  store i64 %a4, ptr %t874
  %t875 = getelementptr i64, ptr %t869, i64 5
  store i64 %a5, ptr %t875
  %t876 = getelementptr i64, ptr %t869, i64 6
  store i64 %a6, ptr %t876
  %t877 = getelementptr i64, ptr %t869, i64 7
  store i64 %a7, ptr %t877
  %t878 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t869, ptr %overflow)
  %t879 = call ptr @rt_alloc_words(i64 1)
  %t880 = ptrtoint ptr %t879 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_395" to i64), ptr %t879
  %t881 = or i64 %t880, 4
  %t882 = load i64, ptr @"scheme.base:%minmax"
  call void @rt_check_callable(i64 %t882)
  %t883 = and i64 %t882, -8
  %t884 = inttoptr i64 %t883 to ptr
  %t885 = load i64, ptr %t884
  %t886 = inttoptr i64 %t885 to ptr
  %t887 = musttail call fastcc i64 %t886(i64 %t882, i64 3, i64 %t881, i64 %a0, i64 %t878, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t887
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmax"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t888 = call ptr @rt_alloc_words(i64 1)
  %t889 = ptrtoint ptr %t888 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_395" to i64), ptr %t888
  %t890 = or i64 %t889, 4
  %t891 = load i64, ptr @"scheme.base:%minmax"
  call void @rt_check_callable(i64 %t891)
  %t892 = and i64 %t891, -8
  %t893 = inttoptr i64 %t892 to ptr
  %t894 = load i64, ptr %t893
  %t895 = inttoptr i64 %t894 to ptr
  %t896 = musttail call fastcc i64 %t895(i64 %t891, i64 3, i64 %t890, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t896
}

define fastcc i64 @"scheme.base:code_404"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t901 = icmp eq i64 %argc, 2
  br i1 %t901, label %argok214, label %arityerr213
arityerr213:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok214:
  %t902 = or i64 %a1, %a0
  %t903 = and i64 %t902, 7
  %t904 = icmp eq i64 %t903, 0
  br i1 %t904, label %fixfast215, label %fixslow216
fixfast215:
  %t905 = icmp slt i64 %a1, %a0
  %t906 = select i1 %t905, i64 257, i64 1
  br label %fixmerge217
fixslow216:
  %t907 = call i64 @rt_lt(i64 %a1, i64 %a0)
  br label %fixmerge217
fixmerge217:
  %t908 = phi i64 [ %t906, %fixfast215 ], [ %t907, %fixslow216 ]
  %t909 = icmp ne i64 %t908, 1
  br i1 %t909, label %then218, label %else219
then218:
  ret i64 %a1
else219:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:min"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t910 = icmp sge i64 %argc, 1
  br i1 %t910, label %argok221, label %arityerr220
arityerr220:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.77)
  unreachable
argok221:
  %t911 = call ptr @rt_alloc_words(i64 8)
  %t912 = getelementptr i64, ptr %t911, i64 0
  store i64 %a0, ptr %t912
  %t913 = getelementptr i64, ptr %t911, i64 1
  store i64 %a1, ptr %t913
  %t914 = getelementptr i64, ptr %t911, i64 2
  store i64 %a2, ptr %t914
  %t915 = getelementptr i64, ptr %t911, i64 3
  store i64 %a3, ptr %t915
  %t916 = getelementptr i64, ptr %t911, i64 4
  store i64 %a4, ptr %t916
  %t917 = getelementptr i64, ptr %t911, i64 5
  store i64 %a5, ptr %t917
  %t918 = getelementptr i64, ptr %t911, i64 6
  store i64 %a6, ptr %t918
  %t919 = getelementptr i64, ptr %t911, i64 7
  store i64 %a7, ptr %t919
  %t920 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t911, ptr %overflow)
  %t921 = call ptr @rt_alloc_words(i64 1)
  %t922 = ptrtoint ptr %t921 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_404" to i64), ptr %t921
  %t923 = or i64 %t922, 4
  %t924 = load i64, ptr @"scheme.base:%minmax"
  call void @rt_check_callable(i64 %t924)
  %t925 = and i64 %t924, -8
  %t926 = inttoptr i64 %t925 to ptr
  %t927 = load i64, ptr %t926
  %t928 = inttoptr i64 %t927 to ptr
  %t929 = musttail call fastcc i64 %t928(i64 %t924, i64 3, i64 %t923, i64 %a0, i64 %t920, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t929
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmin"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t930 = call ptr @rt_alloc_words(i64 1)
  %t931 = ptrtoint ptr %t930 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_404" to i64), ptr %t930
  %t932 = or i64 %t931, 4
  %t933 = load i64, ptr @"scheme.base:%minmax"
  call void @rt_check_callable(i64 %t933)
  %t934 = and i64 %t933, -8
  %t935 = inttoptr i64 %t934 to ptr
  %t936 = load i64, ptr %t935
  %t937 = inttoptr i64 %t936 to ptr
  %t938 = musttail call fastcc i64 %t937(i64 %t933, i64 3, i64 %t932, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t938
}

define fastcc i64 @"scheme.base:code:complex?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t943 = icmp eq i64 %argc, 1
  br i1 %t943, label %argok223, label %arityerr222
arityerr222:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.79)
  unreachable
argok223:
  %t944 = call i64 @rt_number_p(i64 %a0)
  ret i64 %t944
}

define fastcc i64 @"scheme.base:code:exact-integer?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t949 = icmp eq i64 %argc, 1
  br i1 %t949, label %argok225, label %arityerr224
arityerr224:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.81)
  unreachable
argok225:
  %t950 = call i64 @rt_exact_p(i64 %a0)
  %t951 = icmp ne i64 %t950, 1
  br i1 %t951, label %then226, label %else227
then226:
  %t952 = call i64 @rt_integer_p(i64 %a0)
  ret i64 %t952
else227:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:rational?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t957 = icmp eq i64 %argc, 1
  br i1 %t957, label %argok229, label %arityerr228
arityerr228:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.83)
  unreachable
argok229:
  %t958 = call i64 @rt_number_p(i64 %a0)
  %t959 = icmp ne i64 %t958, 1
  br i1 %t959, label %then230, label %else231
then230:
  %t960 = call i64 @rt_finite_p(i64 %a0)
  ret i64 %t960
else231:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:positive?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t965 = icmp eq i64 %argc, 1
  br i1 %t965, label %argok233, label %arityerr232
arityerr232:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.85)
  unreachable
argok233:
  %t966 = or i64 0, %a0
  %t967 = and i64 %t966, 7
  %t968 = icmp eq i64 %t967, 0
  br i1 %t968, label %fixfast234, label %fixslow235
fixfast234:
  %t969 = icmp slt i64 0, %a0
  %t970 = select i1 %t969, i64 257, i64 1
  br label %fixmerge236
fixslow235:
  %t971 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge236
fixmerge236:
  %t972 = phi i64 [ %t970, %fixfast234 ], [ %t971, %fixslow235 ]
  ret i64 %t972
}

define fastcc i64 @"scheme.base:code:negative?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t977 = icmp eq i64 %argc, 1
  br i1 %t977, label %argok238, label %arityerr237
arityerr237:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.87)
  unreachable
argok238:
  %t978 = or i64 %a0, 0
  %t979 = and i64 %t978, 7
  %t980 = icmp eq i64 %t979, 0
  br i1 %t980, label %fixfast239, label %fixslow240
fixfast239:
  %t981 = icmp slt i64 %a0, 0
  %t982 = select i1 %t981, i64 257, i64 1
  br label %fixmerge241
fixslow240:
  %t983 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge241
fixmerge241:
  %t984 = phi i64 [ %t982, %fixfast239 ], [ %t983, %fixslow240 ]
  ret i64 %t984
}

define fastcc i64 @"scheme.base:code:even?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t989 = icmp eq i64 %argc, 1
  br i1 %t989, label %argok243, label %arityerr242
arityerr242:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.89)
  unreachable
argok243:
  %t990 = call i64 @rt_remainder(i64 %a0, i64 16)
  %t991 = or i64 0, %t990
  %t992 = and i64 %t991, 7
  %t993 = icmp eq i64 %t992, 0
  br i1 %t993, label %fixfast244, label %fixslow245
fixfast244:
  %t994 = icmp eq i64 0, %t990
  %t995 = select i1 %t994, i64 257, i64 1
  br label %fixmerge246
fixslow245:
  %t996 = call i64 @rt_num_eq(i64 0, i64 %t990)
  br label %fixmerge246
fixmerge246:
  %t997 = phi i64 [ %t995, %fixfast244 ], [ %t996, %fixslow245 ]
  ret i64 %t997
}

define fastcc i64 @"scheme.base:code:odd?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1002 = icmp eq i64 %argc, 1
  br i1 %t1002, label %argok248, label %arityerr247
arityerr247:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.91)
  unreachable
argok248:
  %t1003 = call i64 @rt_remainder(i64 %a0, i64 16)
  %t1004 = or i64 0, %t1003
  %t1005 = and i64 %t1004, 7
  %t1006 = icmp eq i64 %t1005, 0
  br i1 %t1006, label %fixfast249, label %fixslow250
fixfast249:
  %t1007 = icmp eq i64 0, %t1003
  %t1008 = select i1 %t1007, i64 257, i64 1
  br label %fixmerge251
fixslow250:
  %t1009 = call i64 @rt_num_eq(i64 0, i64 %t1003)
  br label %fixmerge251
fixmerge251:
  %t1010 = phi i64 [ %t1008, %fixfast249 ], [ %t1009, %fixslow250 ]
  %t1011 = icmp ne i64 %t1010, 1
  br i1 %t1011, label %then252, label %else253
then252:
  ret i64 1
else253:
  ret i64 257
}

define fastcc i64 @"scheme.base:code:abs"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1016 = icmp eq i64 %argc, 1
  br i1 %t1016, label %argok255, label %arityerr254
arityerr254:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.93)
  unreachable
argok255:
  %t1017 = or i64 %a0, 0
  %t1018 = and i64 %t1017, 7
  %t1019 = icmp eq i64 %t1018, 0
  br i1 %t1019, label %fixfast256, label %fixslow257
fixfast256:
  %t1020 = icmp slt i64 %a0, 0
  %t1021 = select i1 %t1020, i64 257, i64 1
  br label %fixmerge258
fixslow257:
  %t1022 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge258
fixmerge258:
  %t1023 = phi i64 [ %t1021, %fixfast256 ], [ %t1022, %fixslow257 ]
  %t1024 = icmp ne i64 %t1023, 1
  br i1 %t1024, label %then259, label %else260
then259:
  %t1025 = or i64 0, %a0
  %t1026 = and i64 %t1025, 7
  %t1027 = icmp eq i64 %t1026, 0
  br i1 %t1027, label %fixfast261, label %fixslow262
fixfast261:
  %t1028 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t1029 = extractvalue {i64, i1} %t1028, 0
  %t1030 = extractvalue {i64, i1} %t1028, 1
  br i1 %t1030, label %fixslow262, label %fixmerge263
fixslow262:
  %t1031 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge263
fixmerge263:
  %t1032 = phi i64 [ %t1029, %fixfast261 ], [ %t1031, %fixslow262 ]
  ret i64 %t1032
else260:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:square"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1037 = icmp eq i64 %argc, 1
  br i1 %t1037, label %argok265, label %arityerr264
arityerr264:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.95)
  unreachable
argok265:
  %t1038 = or i64 %a0, %a0
  %t1039 = and i64 %t1038, 7
  %t1040 = icmp eq i64 %t1039, 0
  br i1 %t1040, label %fixfast266, label %fixslow267
fixfast266:
  %t1041 = ashr i64 %a0, 3
  %t1042 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1041, i64 %a0)
  %t1043 = extractvalue {i64, i1} %t1042, 0
  %t1044 = extractvalue {i64, i1} %t1042, 1
  br i1 %t1044, label %fixslow267, label %fixmerge268
fixslow267:
  %t1045 = call i64 @rt_mul(i64 %a0, i64 %a0)
  br label %fixmerge268
fixmerge268:
  %t1046 = phi i64 [ %t1043, %fixfast266 ], [ %t1045, %fixslow267 ]
  ret i64 %t1046
}

define fastcc i64 @"scheme.base:code:%gcd2"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1051 = icmp eq i64 %argc, 2
  br i1 %t1051, label %argok270, label %arityerr269
arityerr269:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.97)
  unreachable
argok270:
  %t1052 = or i64 %a1, 0
  %t1053 = and i64 %t1052, 7
  %t1054 = icmp eq i64 %t1053, 0
  br i1 %t1054, label %fixfast271, label %fixslow272
fixfast271:
  %t1055 = icmp eq i64 %a1, 0
  %t1056 = select i1 %t1055, i64 257, i64 1
  br label %fixmerge273
fixslow272:
  %t1057 = call i64 @rt_num_eq(i64 %a1, i64 0)
  br label %fixmerge273
fixmerge273:
  %t1058 = phi i64 [ %t1056, %fixfast271 ], [ %t1057, %fixslow272 ]
  %t1059 = icmp ne i64 %t1058, 1
  br i1 %t1059, label %then274, label %else275
then274:
  ret i64 %a0
else275:
  %t1060 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  %t1061 = load i64, ptr @"scheme.base:%gcd2"
  call void @rt_check_callable(i64 %t1061)
  %t1062 = and i64 %t1061, -8
  %t1063 = inttoptr i64 %t1062 to ptr
  %t1064 = load i64, ptr %t1063
  %t1065 = inttoptr i64 %t1064 to ptr
  %t1066 = musttail call fastcc i64 %t1065(i64 %t1061, i64 2, i64 %a1, i64 %t1060, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1066
}

define fastcc i64 @"scheme.base:code:%gcd-fold"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1071 = icmp eq i64 %argc, 2
  br i1 %t1071, label %argok277, label %arityerr276
arityerr276:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.99)
  unreachable
argok277:
  %t1072 = call i64 @rt_null_p(i64 %a0)
  %t1073 = icmp ne i64 %t1072, 1
  br i1 %t1073, label %then278, label %else279
then278:
  ret i64 %a1
else279:
  %t1074 = call i64 @rt_cdr(i64 %a0)
  %t1075 = call i64 @rt_car(i64 %a0)
  %t1076 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t1076)
  %t1077 = and i64 %t1076, -8
  %t1078 = inttoptr i64 %t1077 to ptr
  %t1079 = load i64, ptr %t1078
  %t1080 = inttoptr i64 %t1079 to ptr
  %t1081 = call fastcc i64%t1080(i64 %t1076, i64 1, i64 %t1075, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1082 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t1082)
  %t1083 = and i64 %t1082, -8
  %t1084 = inttoptr i64 %t1083 to ptr
  %t1085 = load i64, ptr %t1084
  %t1086 = inttoptr i64 %t1085 to ptr
  %t1087 = call fastcc i64%t1086(i64 %t1082, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1088 = load i64, ptr @"scheme.base:%gcd2"
  call void @rt_check_callable(i64 %t1088)
  %t1089 = and i64 %t1088, -8
  %t1090 = inttoptr i64 %t1089 to ptr
  %t1091 = load i64, ptr %t1090
  %t1092 = inttoptr i64 %t1091 to ptr
  %t1093 = call fastcc i64%t1092(i64 %t1088, i64 2, i64 %t1081, i64 %t1087, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1094 = load i64, ptr @"scheme.base:%gcd-fold"
  call void @rt_check_callable(i64 %t1094)
  %t1095 = and i64 %t1094, -8
  %t1096 = inttoptr i64 %t1095 to ptr
  %t1097 = load i64, ptr %t1096
  %t1098 = inttoptr i64 %t1097 to ptr
  %t1099 = musttail call fastcc i64 %t1098(i64 %t1094, i64 2, i64 %t1074, i64 %t1093, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1099
}

define fastcc i64 @"scheme.base:code:%lcm-fold"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1104 = icmp eq i64 %argc, 2
  br i1 %t1104, label %argok281, label %arityerr280
arityerr280:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.101)
  unreachable
argok281:
  %t1105 = call i64 @rt_null_p(i64 %a0)
  %t1106 = icmp ne i64 %t1105, 1
  br i1 %t1106, label %then282, label %else283
then282:
  ret i64 %a1
else283:
  %t1107 = call i64 @rt_car(i64 %a0)
  %t1108 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t1108)
  %t1109 = and i64 %t1108, -8
  %t1110 = inttoptr i64 %t1109 to ptr
  %t1111 = load i64, ptr %t1110
  %t1112 = inttoptr i64 %t1111 to ptr
  %t1113 = call fastcc i64%t1112(i64 %t1108, i64 1, i64 %t1107, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1114 = or i64 %t1113, 0
  %t1115 = and i64 %t1114, 7
  %t1116 = icmp eq i64 %t1115, 0
  br i1 %t1116, label %fixfast284, label %fixslow285
fixfast284:
  %t1117 = icmp eq i64 %t1113, 0
  %t1118 = select i1 %t1117, i64 257, i64 1
  br label %fixmerge286
fixslow285:
  %t1119 = call i64 @rt_num_eq(i64 %t1113, i64 0)
  br label %fixmerge286
fixmerge286:
  %t1120 = phi i64 [ %t1118, %fixfast284 ], [ %t1119, %fixslow285 ]
  %t1121 = icmp ne i64 %t1120, 1
  br i1 %t1121, label %then287, label %else288
then287:
  ret i64 0
else288:
  %t1122 = call i64 @rt_cdr(i64 %a0)
  %t1123 = or i64 %a1, %t1113
  %t1124 = and i64 %t1123, 7
  %t1125 = icmp eq i64 %t1124, 0
  br i1 %t1125, label %fixfast289, label %fixslow290
fixfast289:
  %t1126 = ashr i64 %a1, 3
  %t1127 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1126, i64 %t1113)
  %t1128 = extractvalue {i64, i1} %t1127, 0
  %t1129 = extractvalue {i64, i1} %t1127, 1
  br i1 %t1129, label %fixslow290, label %fixmerge291
fixslow290:
  %t1130 = call i64 @rt_mul(i64 %a1, i64 %t1113)
  br label %fixmerge291
fixmerge291:
  %t1131 = phi i64 [ %t1128, %fixfast289 ], [ %t1130, %fixslow290 ]
  %t1132 = load i64, ptr @"scheme.base:%gcd2"
  call void @rt_check_callable(i64 %t1132)
  %t1133 = and i64 %t1132, -8
  %t1134 = inttoptr i64 %t1133 to ptr
  %t1135 = load i64, ptr %t1134
  %t1136 = inttoptr i64 %t1135 to ptr
  %t1137 = call fastcc i64%t1136(i64 %t1132, i64 2, i64 %a1, i64 %t1113, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1138 = call i64 @rt_quotient(i64 %t1131, i64 %t1137)
  %t1139 = load i64, ptr @"scheme.base:%lcm-fold"
  call void @rt_check_callable(i64 %t1139)
  %t1140 = and i64 %t1139, -8
  %t1141 = inttoptr i64 %t1140 to ptr
  %t1142 = load i64, ptr %t1141
  %t1143 = inttoptr i64 %t1142 to ptr
  %t1144 = musttail call fastcc i64 %t1143(i64 %t1139, i64 2, i64 %t1122, i64 %t1138, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1144
}

define fastcc i64 @"scheme.base:code:gcd"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1149 = icmp sge i64 %argc, 0
  br i1 %t1149, label %argok293, label %arityerr292
arityerr292:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.103)
  unreachable
argok293:
  %t1150 = call ptr @rt_alloc_words(i64 8)
  %t1151 = getelementptr i64, ptr %t1150, i64 0
  store i64 %a0, ptr %t1151
  %t1152 = getelementptr i64, ptr %t1150, i64 1
  store i64 %a1, ptr %t1152
  %t1153 = getelementptr i64, ptr %t1150, i64 2
  store i64 %a2, ptr %t1153
  %t1154 = getelementptr i64, ptr %t1150, i64 3
  store i64 %a3, ptr %t1154
  %t1155 = getelementptr i64, ptr %t1150, i64 4
  store i64 %a4, ptr %t1155
  %t1156 = getelementptr i64, ptr %t1150, i64 5
  store i64 %a5, ptr %t1156
  %t1157 = getelementptr i64, ptr %t1150, i64 6
  store i64 %a6, ptr %t1157
  %t1158 = getelementptr i64, ptr %t1150, i64 7
  store i64 %a7, ptr %t1158
  %t1159 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t1150, ptr %overflow)
  %t1160 = load i64, ptr @"scheme.base:%gcd-fold"
  call void @rt_check_callable(i64 %t1160)
  %t1161 = and i64 %t1160, -8
  %t1162 = inttoptr i64 %t1161 to ptr
  %t1163 = load i64, ptr %t1162
  %t1164 = inttoptr i64 %t1163 to ptr
  %t1165 = musttail call fastcc i64 %t1164(i64 %t1160, i64 2, i64 %t1159, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1165
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cgcd"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1166 = load i64, ptr @"scheme.base:%gcd-fold"
  call void @rt_check_callable(i64 %t1166)
  %t1167 = and i64 %t1166, -8
  %t1168 = inttoptr i64 %t1167 to ptr
  %t1169 = load i64, ptr %t1168
  %t1170 = inttoptr i64 %t1169 to ptr
  %t1171 = musttail call fastcc i64 %t1170(i64 %t1166, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1171
}

define fastcc i64 @"scheme.base:code:lcm"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1176 = icmp sge i64 %argc, 0
  br i1 %t1176, label %argok295, label %arityerr294
arityerr294:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.105)
  unreachable
argok295:
  %t1177 = call ptr @rt_alloc_words(i64 8)
  %t1178 = getelementptr i64, ptr %t1177, i64 0
  store i64 %a0, ptr %t1178
  %t1179 = getelementptr i64, ptr %t1177, i64 1
  store i64 %a1, ptr %t1179
  %t1180 = getelementptr i64, ptr %t1177, i64 2
  store i64 %a2, ptr %t1180
  %t1181 = getelementptr i64, ptr %t1177, i64 3
  store i64 %a3, ptr %t1181
  %t1182 = getelementptr i64, ptr %t1177, i64 4
  store i64 %a4, ptr %t1182
  %t1183 = getelementptr i64, ptr %t1177, i64 5
  store i64 %a5, ptr %t1183
  %t1184 = getelementptr i64, ptr %t1177, i64 6
  store i64 %a6, ptr %t1184
  %t1185 = getelementptr i64, ptr %t1177, i64 7
  store i64 %a7, ptr %t1185
  %t1186 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t1177, ptr %overflow)
  %t1187 = load i64, ptr @"scheme.base:%lcm-fold"
  call void @rt_check_callable(i64 %t1187)
  %t1188 = and i64 %t1187, -8
  %t1189 = inttoptr i64 %t1188 to ptr
  %t1190 = load i64, ptr %t1189
  %t1191 = inttoptr i64 %t1190 to ptr
  %t1192 = musttail call fastcc i64 %t1191(i64 %t1187, i64 2, i64 %t1186, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1192
}

define fastcc i64 @"min-entry:$scheme.base$ccode$clcm"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1193 = load i64, ptr @"scheme.base:%lcm-fold"
  call void @rt_check_callable(i64 %t1193)
  %t1194 = and i64 %t1193, -8
  %t1195 = inttoptr i64 %t1194 to ptr
  %t1196 = load i64, ptr %t1195
  %t1197 = inttoptr i64 %t1196 to ptr
  %t1198 = musttail call fastcc i64 %t1197(i64 %t1193, i64 2, i64 2, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1198
}

define fastcc i64 @"scheme.base:code:%expt-exact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1203 = icmp eq i64 %argc, 3
  br i1 %t1203, label %argok297, label %arityerr296
arityerr296:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.107)
  unreachable
argok297:
  %t1204 = or i64 %a1, 0
  %t1205 = and i64 %t1204, 7
  %t1206 = icmp eq i64 %t1205, 0
  br i1 %t1206, label %fixfast298, label %fixslow299
fixfast298:
  %t1207 = icmp eq i64 %a1, 0
  %t1208 = select i1 %t1207, i64 257, i64 1
  br label %fixmerge300
fixslow299:
  %t1209 = call i64 @rt_num_eq(i64 %a1, i64 0)
  br label %fixmerge300
fixmerge300:
  %t1210 = phi i64 [ %t1208, %fixfast298 ], [ %t1209, %fixslow299 ]
  %t1211 = icmp ne i64 %t1210, 1
  br i1 %t1211, label %then301, label %else302
then301:
  ret i64 %a2
else302:
  %t1212 = load i64, ptr @"scheme.base:odd?"
  call void @rt_check_callable(i64 %t1212)
  %t1213 = and i64 %t1212, -8
  %t1214 = inttoptr i64 %t1213 to ptr
  %t1215 = load i64, ptr %t1214
  %t1216 = inttoptr i64 %t1215 to ptr
  %t1217 = call fastcc i64%t1216(i64 %t1212, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1218 = icmp ne i64 %t1217, 1
  br i1 %t1218, label %then303, label %else304
then303:
  %t1219 = or i64 %a2, %a0
  %t1220 = and i64 %t1219, 7
  %t1221 = icmp eq i64 %t1220, 0
  br i1 %t1221, label %fixfast306, label %fixslow307
fixfast306:
  %t1222 = ashr i64 %a2, 3
  %t1223 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1222, i64 %a0)
  %t1224 = extractvalue {i64, i1} %t1223, 0
  %t1225 = extractvalue {i64, i1} %t1223, 1
  br i1 %t1225, label %fixslow307, label %fixmerge308
fixslow307:
  %t1226 = call i64 @rt_mul(i64 %a2, i64 %a0)
  br label %fixmerge308
fixmerge308:
  %t1227 = phi i64 [ %t1224, %fixfast306 ], [ %t1226, %fixslow307 ]
  br label %merge305
else304:
  br label %merge305
merge305:
  %t1228 = phi i64 [ %t1227, %fixmerge308 ], [ %a2, %else304 ]
  %t1229 = call i64 @rt_quotient(i64 %a1, i64 16)
  %t1230 = or i64 %t1229, 0
  %t1231 = and i64 %t1230, 7
  %t1232 = icmp eq i64 %t1231, 0
  br i1 %t1232, label %fixfast309, label %fixslow310
fixfast309:
  %t1233 = icmp eq i64 %t1229, 0
  %t1234 = select i1 %t1233, i64 257, i64 1
  br label %fixmerge311
fixslow310:
  %t1235 = call i64 @rt_num_eq(i64 %t1229, i64 0)
  br label %fixmerge311
fixmerge311:
  %t1236 = phi i64 [ %t1234, %fixfast309 ], [ %t1235, %fixslow310 ]
  %t1237 = icmp ne i64 %t1236, 1
  br i1 %t1237, label %then312, label %else313
then312:
  ret i64 %t1228
else313:
  %t1238 = or i64 %a0, %a0
  %t1239 = and i64 %t1238, 7
  %t1240 = icmp eq i64 %t1239, 0
  br i1 %t1240, label %fixfast314, label %fixslow315
fixfast314:
  %t1241 = ashr i64 %a0, 3
  %t1242 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1241, i64 %a0)
  %t1243 = extractvalue {i64, i1} %t1242, 0
  %t1244 = extractvalue {i64, i1} %t1242, 1
  br i1 %t1244, label %fixslow315, label %fixmerge316
fixslow315:
  %t1245 = call i64 @rt_mul(i64 %a0, i64 %a0)
  br label %fixmerge316
fixmerge316:
  %t1246 = phi i64 [ %t1243, %fixfast314 ], [ %t1245, %fixslow315 ]
  %t1247 = load i64, ptr @"scheme.base:%expt-exact"
  call void @rt_check_callable(i64 %t1247)
  %t1248 = and i64 %t1247, -8
  %t1249 = inttoptr i64 %t1248 to ptr
  %t1250 = load i64, ptr %t1249
  %t1251 = inttoptr i64 %t1250 to ptr
  %t1252 = musttail call fastcc i64 %t1251(i64 %t1247, i64 3, i64 %t1246, i64 %t1229, i64 %t1228, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1252
}

define fastcc i64 @"scheme.base:code:expt"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1257 = icmp eq i64 %argc, 2
  br i1 %t1257, label %argok318, label %arityerr317
arityerr317:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.109)
  unreachable
argok318:
  %t1258 = call i64 @rt_exact_p(i64 %a1)
  %t1259 = icmp ne i64 %t1258, 1
  br i1 %t1259, label %then319, label %else320
then319:
  %t1260 = or i64 %a1, 0
  %t1261 = and i64 %t1260, 7
  %t1262 = icmp eq i64 %t1261, 0
  br i1 %t1262, label %fixfast321, label %fixslow322
fixfast321:
  %t1263 = icmp slt i64 %a1, 0
  %t1264 = select i1 %t1263, i64 257, i64 1
  br label %fixmerge323
fixslow322:
  %t1265 = call i64 @rt_lt(i64 %a1, i64 0)
  br label %fixmerge323
fixmerge323:
  %t1266 = phi i64 [ %t1264, %fixfast321 ], [ %t1265, %fixslow322 ]
  %t1267 = icmp ne i64 %t1266, 1
  br i1 %t1267, label %then324, label %else325
then324:
  %t1268 = call i64 @rt_pow(i64 %a0, i64 %a1)
  ret i64 %t1268
else325:
  %t1269 = call i64 @rt_exact_p(i64 %a0)
  %t1270 = icmp ne i64 %t1269, 1
  br i1 %t1270, label %then326, label %else327
then326:
  %t1271 = load i64, ptr @"scheme.base:%expt-exact"
  call void @rt_check_callable(i64 %t1271)
  %t1272 = and i64 %t1271, -8
  %t1273 = inttoptr i64 %t1272 to ptr
  %t1274 = load i64, ptr %t1273
  %t1275 = inttoptr i64 %t1274 to ptr
  %t1276 = musttail call fastcc i64 %t1275(i64 %t1271, i64 3, i64 %a0, i64 %a1, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1276
else327:
  %t1277 = call i64 @rt_flonum_lit(ptr @.flo.lit.110)
  %t1278 = load i64, ptr @"scheme.base:%expt-exact"
  call void @rt_check_callable(i64 %t1278)
  %t1279 = and i64 %t1278, -8
  %t1280 = inttoptr i64 %t1279 to ptr
  %t1281 = load i64, ptr %t1280
  %t1282 = inttoptr i64 %t1281 to ptr
  %t1283 = musttail call fastcc i64 %t1282(i64 %t1278, i64 3, i64 %a0, i64 %a1, i64 %t1277, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1283
else320:
  %t1284 = call i64 @rt_pow(i64 %a0, i64 %a1)
  ret i64 %t1284
}

define fastcc i64 @"scheme.base:code:%isqrt-loop"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1289 = icmp eq i64 %argc, 2
  br i1 %t1289, label %argok329, label %arityerr328
arityerr328:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.112)
  unreachable
argok329:
  %t1290 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  %t1291 = or i64 %a1, %t1290
  %t1292 = and i64 %t1291, 7
  %t1293 = icmp eq i64 %t1292, 0
  br i1 %t1293, label %fixfast330, label %fixslow331
fixfast330:
  %t1294 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t1290)
  %t1295 = extractvalue {i64, i1} %t1294, 0
  %t1296 = extractvalue {i64, i1} %t1294, 1
  br i1 %t1296, label %fixslow331, label %fixmerge332
fixslow331:
  %t1297 = call i64 @rt_add(i64 %a1, i64 %t1290)
  br label %fixmerge332
fixmerge332:
  %t1298 = phi i64 [ %t1295, %fixfast330 ], [ %t1297, %fixslow331 ]
  %t1299 = call i64 @rt_quotient(i64 %t1298, i64 16)
  %t1300 = or i64 %t1299, %a1
  %t1301 = and i64 %t1300, 7
  %t1302 = icmp eq i64 %t1301, 0
  br i1 %t1302, label %fixfast333, label %fixslow334
fixfast333:
  %t1303 = icmp slt i64 %t1299, %a1
  %t1304 = select i1 %t1303, i64 257, i64 1
  br label %fixmerge335
fixslow334:
  %t1305 = call i64 @rt_lt(i64 %t1299, i64 %a1)
  br label %fixmerge335
fixmerge335:
  %t1306 = phi i64 [ %t1304, %fixfast333 ], [ %t1305, %fixslow334 ]
  %t1307 = icmp ne i64 %t1306, 1
  br i1 %t1307, label %then336, label %else337
then336:
  %t1308 = load i64, ptr @"scheme.base:%isqrt-loop"
  call void @rt_check_callable(i64 %t1308)
  %t1309 = and i64 %t1308, -8
  %t1310 = inttoptr i64 %t1309 to ptr
  %t1311 = load i64, ptr %t1310
  %t1312 = inttoptr i64 %t1311 to ptr
  %t1313 = musttail call fastcc i64 %t1312(i64 %t1308, i64 2, i64 %a0, i64 %t1299, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1313
else337:
  ret i64 %a1
}

define fastcc i64 @"scheme.base:code:%isqrt"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1318 = icmp eq i64 %argc, 1
  br i1 %t1318, label %argok339, label %arityerr338
arityerr338:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.114)
  unreachable
argok339:
  %t1319 = or i64 %a0, 0
  %t1320 = and i64 %t1319, 7
  %t1321 = icmp eq i64 %t1320, 0
  br i1 %t1321, label %fixfast340, label %fixslow341
fixfast340:
  %t1322 = icmp eq i64 %a0, 0
  %t1323 = select i1 %t1322, i64 257, i64 1
  br label %fixmerge342
fixslow341:
  %t1324 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge342
fixmerge342:
  %t1325 = phi i64 [ %t1323, %fixfast340 ], [ %t1324, %fixslow341 ]
  %t1326 = icmp ne i64 %t1325, 1
  br i1 %t1326, label %then343, label %else344
then343:
  ret i64 0
else344:
  %t1327 = load i64, ptr @"scheme.base:%isqrt-loop"
  call void @rt_check_callable(i64 %t1327)
  %t1328 = and i64 %t1327, -8
  %t1329 = inttoptr i64 %t1328 to ptr
  %t1330 = load i64, ptr %t1329
  %t1331 = inttoptr i64 %t1330 to ptr
  %t1332 = musttail call fastcc i64 %t1331(i64 %t1327, i64 2, i64 %a0, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1332
}

define fastcc i64 @"scheme.base:code:exact-integer-sqrt"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1337 = icmp eq i64 %argc, 1
  br i1 %t1337, label %argok346, label %arityerr345
arityerr345:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.116)
  unreachable
argok346:
  %t1338 = load i64, ptr @"scheme.base:%isqrt"
  call void @rt_check_callable(i64 %t1338)
  %t1339 = and i64 %t1338, -8
  %t1340 = inttoptr i64 %t1339 to ptr
  %t1341 = load i64, ptr %t1340
  %t1342 = inttoptr i64 %t1341 to ptr
  %t1343 = call fastcc i64%t1342(i64 %t1338, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1344 = or i64 %t1343, %t1343
  %t1345 = and i64 %t1344, 7
  %t1346 = icmp eq i64 %t1345, 0
  br i1 %t1346, label %fixfast347, label %fixslow348
fixfast347:
  %t1347 = ashr i64 %t1343, 3
  %t1348 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1347, i64 %t1343)
  %t1349 = extractvalue {i64, i1} %t1348, 0
  %t1350 = extractvalue {i64, i1} %t1348, 1
  br i1 %t1350, label %fixslow348, label %fixmerge349
fixslow348:
  %t1351 = call i64 @rt_mul(i64 %t1343, i64 %t1343)
  br label %fixmerge349
fixmerge349:
  %t1352 = phi i64 [ %t1349, %fixfast347 ], [ %t1351, %fixslow348 ]
  %t1353 = or i64 %a0, %t1352
  %t1354 = and i64 %t1353, 7
  %t1355 = icmp eq i64 %t1354, 0
  br i1 %t1355, label %fixfast350, label %fixslow351
fixfast350:
  %t1356 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t1352)
  %t1357 = extractvalue {i64, i1} %t1356, 0
  %t1358 = extractvalue {i64, i1} %t1356, 1
  br i1 %t1358, label %fixslow351, label %fixmerge352
fixslow351:
  %t1359 = call i64 @rt_sub(i64 %a0, i64 %t1352)
  br label %fixmerge352
fixmerge352:
  %t1360 = phi i64 [ %t1357, %fixfast350 ], [ %t1359, %fixslow351 ]
  %t1361 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t1361)
  %t1362 = and i64 %t1361, -8
  %t1363 = inttoptr i64 %t1362 to ptr
  %t1364 = load i64, ptr %t1363
  %t1365 = inttoptr i64 %t1364 to ptr
  %t1366 = musttail call fastcc i64 %t1365(i64 %t1361, i64 2, i64 %t1343, i64 %t1360, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1366
}

define fastcc i64 @"scheme.base:code:floor"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1371 = icmp eq i64 %argc, 1
  br i1 %t1371, label %argok354, label %arityerr353
arityerr353:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.118)
  unreachable
argok354:
  %t1372 = call i64 @rt_exact_p(i64 %a0)
  %t1373 = icmp ne i64 %t1372, 1
  br i1 %t1373, label %then355, label %else356
then355:
  ret i64 %a0
else356:
  %t1374 = call i64 @rt_flo_floor(i64 %a0)
  ret i64 %t1374
}

define fastcc i64 @"scheme.base:code:ceiling"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1379 = icmp eq i64 %argc, 1
  br i1 %t1379, label %argok358, label %arityerr357
arityerr357:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.120)
  unreachable
argok358:
  %t1380 = call i64 @rt_exact_p(i64 %a0)
  %t1381 = icmp ne i64 %t1380, 1
  br i1 %t1381, label %then359, label %else360
then359:
  ret i64 %a0
else360:
  %t1382 = call i64 @rt_flo_ceiling(i64 %a0)
  ret i64 %t1382
}

define fastcc i64 @"scheme.base:code:truncate"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1387 = icmp eq i64 %argc, 1
  br i1 %t1387, label %argok362, label %arityerr361
arityerr361:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.122)
  unreachable
argok362:
  %t1388 = call i64 @rt_exact_p(i64 %a0)
  %t1389 = icmp ne i64 %t1388, 1
  br i1 %t1389, label %then363, label %else364
then363:
  ret i64 %a0
else364:
  %t1390 = call i64 @rt_flo_truncate(i64 %a0)
  ret i64 %t1390
}

define fastcc i64 @"scheme.base:code:round"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1395 = icmp eq i64 %argc, 1
  br i1 %t1395, label %argok366, label %arityerr365
arityerr365:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.124)
  unreachable
argok366:
  %t1396 = call i64 @rt_exact_p(i64 %a0)
  %t1397 = icmp ne i64 %t1396, 1
  br i1 %t1397, label %then367, label %else368
then367:
  ret i64 %a0
else368:
  %t1398 = call i64 @rt_flo_round(i64 %a0)
  ret i64 %t1398
}

define fastcc i64 @"scheme.base:code:truncate-quotient"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1403 = icmp eq i64 %argc, 2
  br i1 %t1403, label %argok370, label %arityerr369
arityerr369:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.126)
  unreachable
argok370:
  %t1404 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  ret i64 %t1404
}

define fastcc i64 @"scheme.base:code:truncate-remainder"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1409 = icmp eq i64 %argc, 2
  br i1 %t1409, label %argok372, label %arityerr371
arityerr371:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.128)
  unreachable
argok372:
  %t1410 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  ret i64 %t1410
}

define fastcc i64 @"scheme.base:code:floor-remainder"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1415 = icmp eq i64 %argc, 2
  br i1 %t1415, label %argok374, label %arityerr373
arityerr373:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.130)
  unreachable
argok374:
  %t1416 = call i64 @rt_modulo(i64 %a0, i64 %a1)
  ret i64 %t1416
}

define fastcc i64 @"scheme.base:code:floor-quotient"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1421 = icmp eq i64 %argc, 2
  br i1 %t1421, label %argok376, label %arityerr375
arityerr375:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.132)
  unreachable
argok376:
  %t1422 = call i64 @rt_modulo(i64 %a0, i64 %a1)
  %t1423 = or i64 %a0, %t1422
  %t1424 = and i64 %t1423, 7
  %t1425 = icmp eq i64 %t1424, 0
  br i1 %t1425, label %fixfast377, label %fixslow378
fixfast377:
  %t1426 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t1422)
  %t1427 = extractvalue {i64, i1} %t1426, 0
  %t1428 = extractvalue {i64, i1} %t1426, 1
  br i1 %t1428, label %fixslow378, label %fixmerge379
fixslow378:
  %t1429 = call i64 @rt_sub(i64 %a0, i64 %t1422)
  br label %fixmerge379
fixmerge379:
  %t1430 = phi i64 [ %t1427, %fixfast377 ], [ %t1429, %fixslow378 ]
  %t1431 = call i64 @rt_quotient(i64 %t1430, i64 %a1)
  ret i64 %t1431
}

define fastcc i64 @"scheme.base:code:truncate/"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1436 = icmp eq i64 %argc, 2
  br i1 %t1436, label %argok381, label %arityerr380
arityerr380:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.134)
  unreachable
argok381:
  %t1437 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  %t1438 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  %t1439 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t1439)
  %t1440 = and i64 %t1439, -8
  %t1441 = inttoptr i64 %t1440 to ptr
  %t1442 = load i64, ptr %t1441
  %t1443 = inttoptr i64 %t1442 to ptr
  %t1444 = musttail call fastcc i64 %t1443(i64 %t1439, i64 2, i64 %t1437, i64 %t1438, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1444
}

define fastcc i64 @"scheme.base:code:floor/"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1449 = icmp eq i64 %argc, 2
  br i1 %t1449, label %argok383, label %arityerr382
arityerr382:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.136)
  unreachable
argok383:
  %t1450 = load i64, ptr @"scheme.base:floor-quotient"
  call void @rt_check_callable(i64 %t1450)
  %t1451 = and i64 %t1450, -8
  %t1452 = inttoptr i64 %t1451 to ptr
  %t1453 = load i64, ptr %t1452
  %t1454 = inttoptr i64 %t1453 to ptr
  %t1455 = call fastcc i64%t1454(i64 %t1450, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1456 = call i64 @rt_modulo(i64 %a0, i64 %a1)
  %t1457 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t1457)
  %t1458 = and i64 %t1457, -8
  %t1459 = inttoptr i64 %t1458 to ptr
  %t1460 = load i64, ptr %t1459
  %t1461 = inttoptr i64 %t1460 to ptr
  %t1462 = musttail call fastcc i64 %t1461(i64 %t1457, i64 2, i64 %t1455, i64 %t1456, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1462
}

define fastcc i64 @"scheme.base:code:numerator"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1467 = icmp eq i64 %argc, 1
  br i1 %t1467, label %argok385, label %arityerr384
arityerr384:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.138)
  unreachable
argok385:
  %t1468 = call i64 @rt_integer_p(i64 %a0)
  %t1469 = icmp ne i64 %t1468, 1
  br i1 %t1469, label %then386, label %else387
then386:
  ret i64 %a0
else387:
  %t1470 = call i64 @rt_make_string(ptr @.str.lit.139, i64 25)
  %t1471 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1471)
  %t1472 = and i64 %t1471, -8
  %t1473 = inttoptr i64 %t1472 to ptr
  %t1474 = load i64, ptr %t1473
  %t1475 = inttoptr i64 %t1474 to ptr
  %t1476 = musttail call fastcc i64 %t1475(i64 %t1471, i64 2, i64 %t1470, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1476
}

define fastcc i64 @"scheme.base:code:denominator"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1481 = icmp eq i64 %argc, 1
  br i1 %t1481, label %argok389, label %arityerr388
arityerr388:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.141)
  unreachable
argok389:
  %t1482 = call i64 @rt_integer_p(i64 %a0)
  %t1483 = icmp ne i64 %t1482, 1
  br i1 %t1483, label %then390, label %else391
then390:
  %t1484 = call i64 @rt_exact_p(i64 %a0)
  %t1485 = icmp ne i64 %t1484, 1
  br i1 %t1485, label %then392, label %else393
then392:
  ret i64 8
else393:
  %t1486 = call i64 @rt_flonum_lit(ptr @.flo.lit.142)
  ret i64 %t1486
else391:
  %t1487 = call i64 @rt_make_string(ptr @.str.lit.143, i64 27)
  %t1488 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1488)
  %t1489 = and i64 %t1488, -8
  %t1490 = inttoptr i64 %t1489 to ptr
  %t1491 = load i64, ptr %t1490
  %t1492 = inttoptr i64 %t1491 to ptr
  %t1493 = musttail call fastcc i64 %t1492(i64 %t1488, i64 2, i64 %t1487, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1493
}

define fastcc i64 @"scheme.base:code:inexact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1498 = icmp eq i64 %argc, 1
  br i1 %t1498, label %argok395, label %arityerr394
arityerr394:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.145)
  unreachable
argok395:
  %t1499 = call i64 @rt_exact_to_inexact(i64 %a0)
  ret i64 %t1499
}

define fastcc i64 @"scheme.base:code:exact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1504 = icmp eq i64 %argc, 1
  br i1 %t1504, label %argok397, label %arityerr396
arityerr396:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.147)
  unreachable
argok397:
  %t1505 = call i64 @rt_inexact_to_exact(i64 %a0)
  ret i64 %t1505
}

define fastcc i64 @"scheme.base:code:string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1510 = icmp sge i64 %argc, 0
  br i1 %t1510, label %argok399, label %arityerr398
arityerr398:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.149)
  unreachable
argok399:
  %t1511 = call ptr @rt_alloc_words(i64 8)
  %t1512 = getelementptr i64, ptr %t1511, i64 0
  store i64 %a0, ptr %t1512
  %t1513 = getelementptr i64, ptr %t1511, i64 1
  store i64 %a1, ptr %t1513
  %t1514 = getelementptr i64, ptr %t1511, i64 2
  store i64 %a2, ptr %t1514
  %t1515 = getelementptr i64, ptr %t1511, i64 3
  store i64 %a3, ptr %t1515
  %t1516 = getelementptr i64, ptr %t1511, i64 4
  store i64 %a4, ptr %t1516
  %t1517 = getelementptr i64, ptr %t1511, i64 5
  store i64 %a5, ptr %t1517
  %t1518 = getelementptr i64, ptr %t1511, i64 6
  store i64 %a6, ptr %t1518
  %t1519 = getelementptr i64, ptr %t1511, i64 7
  store i64 %a7, ptr %t1519
  %t1520 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t1511, ptr %overflow)
  %t1521 = call i64 @rt_list_to_string(i64 %t1520)
  ret i64 %t1521
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1522 = call i64 @rt_list_to_string(i64 2)
  ret i64 %t1522
}

define fastcc i64 @"scheme.base:code:%str-concat"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1527 = icmp eq i64 %argc, 1
  br i1 %t1527, label %argok401, label %arityerr400
arityerr400:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.151)
  unreachable
argok401:
  %t1528 = call i64 @rt_null_p(i64 %a0)
  %t1529 = icmp ne i64 %t1528, 1
  br i1 %t1529, label %then402, label %else403
then402:
  %t1530 = call i64 @rt_make_string(ptr @.str.lit.152, i64 0)
  ret i64 %t1530
else403:
  %t1531 = call i64 @rt_car(i64 %a0)
  %t1532 = call i64 @rt_cdr(i64 %a0)
  %t1533 = load i64, ptr @"scheme.base:%str-concat"
  call void @rt_check_callable(i64 %t1533)
  %t1534 = and i64 %t1533, -8
  %t1535 = inttoptr i64 %t1534 to ptr
  %t1536 = load i64, ptr %t1535
  %t1537 = inttoptr i64 %t1536 to ptr
  %t1538 = call fastcc i64%t1537(i64 %t1533, i64 1, i64 %t1532, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1539 = call i64 @rt_string_append(i64 %t1531, i64 %t1538)
  ret i64 %t1539
}

define fastcc i64 @"scheme.base:code:chr-cmp"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1544 = icmp eq i64 %argc, 4
  br i1 %t1544, label %argok405, label %arityerr404
arityerr404:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.154)
  unreachable
argok405:
  %t1545 = call i64 @rt_char_to_integer(i64 %a1)
  %t1546 = call i64 @rt_char_to_integer(i64 %a2)
  call void @rt_check_callable(i64 %a0)
  %t1547 = and i64 %a0, -8
  %t1548 = inttoptr i64 %t1547 to ptr
  %t1549 = load i64, ptr %t1548
  %t1550 = inttoptr i64 %t1549 to ptr
  %t1551 = call fastcc i64%t1550(i64 %a0, i64 2, i64 %t1545, i64 %t1546, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1552 = icmp ne i64 %t1551, 1
  br i1 %t1552, label %then406, label %else407
then406:
  %t1553 = call i64 @rt_null_p(i64 %a3)
  %t1554 = icmp ne i64 %t1553, 1
  br i1 %t1554, label %then408, label %else409
then408:
  ret i64 257
else409:
  %t1555 = call i64 @rt_car(i64 %a3)
  %t1556 = call i64 @rt_cdr(i64 %a3)
  %t1557 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1557)
  %t1558 = and i64 %t1557, -8
  %t1559 = inttoptr i64 %t1558 to ptr
  %t1560 = load i64, ptr %t1559
  %t1561 = inttoptr i64 %t1560 to ptr
  %t1562 = musttail call fastcc i64 %t1561(i64 %t1557, i64 4, i64 %a0, i64 %a2, i64 %t1555, i64 %t1556, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1562
else407:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_531"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1567 = icmp eq i64 %argc, 2
  br i1 %t1567, label %argok411, label %arityerr410
arityerr410:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok411:
  %t1568 = or i64 %a0, %a1
  %t1569 = and i64 %t1568, 7
  %t1570 = icmp eq i64 %t1569, 0
  br i1 %t1570, label %fixfast412, label %fixslow413
fixfast412:
  %t1571 = icmp eq i64 %a0, %a1
  %t1572 = select i1 %t1571, i64 257, i64 1
  br label %fixmerge414
fixslow413:
  %t1573 = call i64 @rt_num_eq(i64 %a0, i64 %a1)
  br label %fixmerge414
fixmerge414:
  %t1574 = phi i64 [ %t1572, %fixfast412 ], [ %t1573, %fixslow413 ]
  ret i64 %t1574
}

define fastcc i64 @"scheme.base:code:char=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1575 = icmp sge i64 %argc, 2
  br i1 %t1575, label %argok416, label %arityerr415
arityerr415:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.156)
  unreachable
argok416:
  %t1576 = call ptr @rt_alloc_words(i64 8)
  %t1577 = getelementptr i64, ptr %t1576, i64 0
  store i64 %a0, ptr %t1577
  %t1578 = getelementptr i64, ptr %t1576, i64 1
  store i64 %a1, ptr %t1578
  %t1579 = getelementptr i64, ptr %t1576, i64 2
  store i64 %a2, ptr %t1579
  %t1580 = getelementptr i64, ptr %t1576, i64 3
  store i64 %a3, ptr %t1580
  %t1581 = getelementptr i64, ptr %t1576, i64 4
  store i64 %a4, ptr %t1581
  %t1582 = getelementptr i64, ptr %t1576, i64 5
  store i64 %a5, ptr %t1582
  %t1583 = getelementptr i64, ptr %t1576, i64 6
  store i64 %a6, ptr %t1583
  %t1584 = getelementptr i64, ptr %t1576, i64 7
  store i64 %a7, ptr %t1584
  %t1585 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t1576, ptr %overflow)
  %t1586 = call ptr @rt_alloc_words(i64 1)
  %t1587 = ptrtoint ptr %t1586 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_531" to i64), ptr %t1586
  %t1588 = or i64 %t1587, 4
  %t1589 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1589)
  %t1590 = and i64 %t1589, -8
  %t1591 = inttoptr i64 %t1590 to ptr
  %t1592 = load i64, ptr %t1591
  %t1593 = inttoptr i64 %t1592 to ptr
  %t1594 = musttail call fastcc i64 %t1593(i64 %t1589, i64 4, i64 %t1588, i64 %a0, i64 %a1, i64 %t1585, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1594
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1595 = call ptr @rt_alloc_words(i64 1)
  %t1596 = ptrtoint ptr %t1595 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_531" to i64), ptr %t1595
  %t1597 = or i64 %t1596, 4
  %t1598 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1598)
  %t1599 = and i64 %t1598, -8
  %t1600 = inttoptr i64 %t1599 to ptr
  %t1601 = load i64, ptr %t1600
  %t1602 = inttoptr i64 %t1601 to ptr
  %t1603 = musttail call fastcc i64 %t1602(i64 %t1598, i64 4, i64 %t1597, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1603
}

define fastcc i64 @"scheme.base:code_541"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1608 = icmp eq i64 %argc, 2
  br i1 %t1608, label %argok418, label %arityerr417
arityerr417:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok418:
  %t1609 = or i64 %a0, %a1
  %t1610 = and i64 %t1609, 7
  %t1611 = icmp eq i64 %t1610, 0
  br i1 %t1611, label %fixfast419, label %fixslow420
fixfast419:
  %t1612 = icmp slt i64 %a0, %a1
  %t1613 = select i1 %t1612, i64 257, i64 1
  br label %fixmerge421
fixslow420:
  %t1614 = call i64 @rt_lt(i64 %a0, i64 %a1)
  br label %fixmerge421
fixmerge421:
  %t1615 = phi i64 [ %t1613, %fixfast419 ], [ %t1614, %fixslow420 ]
  ret i64 %t1615
}

define fastcc i64 @"scheme.base:code:char<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1616 = icmp sge i64 %argc, 2
  br i1 %t1616, label %argok423, label %arityerr422
arityerr422:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.158)
  unreachable
argok423:
  %t1617 = call ptr @rt_alloc_words(i64 8)
  %t1618 = getelementptr i64, ptr %t1617, i64 0
  store i64 %a0, ptr %t1618
  %t1619 = getelementptr i64, ptr %t1617, i64 1
  store i64 %a1, ptr %t1619
  %t1620 = getelementptr i64, ptr %t1617, i64 2
  store i64 %a2, ptr %t1620
  %t1621 = getelementptr i64, ptr %t1617, i64 3
  store i64 %a3, ptr %t1621
  %t1622 = getelementptr i64, ptr %t1617, i64 4
  store i64 %a4, ptr %t1622
  %t1623 = getelementptr i64, ptr %t1617, i64 5
  store i64 %a5, ptr %t1623
  %t1624 = getelementptr i64, ptr %t1617, i64 6
  store i64 %a6, ptr %t1624
  %t1625 = getelementptr i64, ptr %t1617, i64 7
  store i64 %a7, ptr %t1625
  %t1626 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t1617, ptr %overflow)
  %t1627 = call ptr @rt_alloc_words(i64 1)
  %t1628 = ptrtoint ptr %t1627 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_541" to i64), ptr %t1627
  %t1629 = or i64 %t1628, 4
  %t1630 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1630)
  %t1631 = and i64 %t1630, -8
  %t1632 = inttoptr i64 %t1631 to ptr
  %t1633 = load i64, ptr %t1632
  %t1634 = inttoptr i64 %t1633 to ptr
  %t1635 = musttail call fastcc i64 %t1634(i64 %t1630, i64 4, i64 %t1629, i64 %a0, i64 %a1, i64 %t1626, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1635
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1636 = call ptr @rt_alloc_words(i64 1)
  %t1637 = ptrtoint ptr %t1636 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_541" to i64), ptr %t1636
  %t1638 = or i64 %t1637, 4
  %t1639 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1639)
  %t1640 = and i64 %t1639, -8
  %t1641 = inttoptr i64 %t1640 to ptr
  %t1642 = load i64, ptr %t1641
  %t1643 = inttoptr i64 %t1642 to ptr
  %t1644 = musttail call fastcc i64 %t1643(i64 %t1639, i64 4, i64 %t1638, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1644
}

define fastcc i64 @"scheme.base:code_551"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1649 = icmp eq i64 %argc, 2
  br i1 %t1649, label %argok425, label %arityerr424
arityerr424:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok425:
  %t1650 = or i64 %a1, %a0
  %t1651 = and i64 %t1650, 7
  %t1652 = icmp eq i64 %t1651, 0
  br i1 %t1652, label %fixfast426, label %fixslow427
fixfast426:
  %t1653 = icmp slt i64 %a1, %a0
  %t1654 = select i1 %t1653, i64 257, i64 1
  br label %fixmerge428
fixslow427:
  %t1655 = call i64 @rt_lt(i64 %a1, i64 %a0)
  br label %fixmerge428
fixmerge428:
  %t1656 = phi i64 [ %t1654, %fixfast426 ], [ %t1655, %fixslow427 ]
  ret i64 %t1656
}

define fastcc i64 @"scheme.base:code:char>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1657 = icmp sge i64 %argc, 2
  br i1 %t1657, label %argok430, label %arityerr429
arityerr429:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.160)
  unreachable
argok430:
  %t1658 = call ptr @rt_alloc_words(i64 8)
  %t1659 = getelementptr i64, ptr %t1658, i64 0
  store i64 %a0, ptr %t1659
  %t1660 = getelementptr i64, ptr %t1658, i64 1
  store i64 %a1, ptr %t1660
  %t1661 = getelementptr i64, ptr %t1658, i64 2
  store i64 %a2, ptr %t1661
  %t1662 = getelementptr i64, ptr %t1658, i64 3
  store i64 %a3, ptr %t1662
  %t1663 = getelementptr i64, ptr %t1658, i64 4
  store i64 %a4, ptr %t1663
  %t1664 = getelementptr i64, ptr %t1658, i64 5
  store i64 %a5, ptr %t1664
  %t1665 = getelementptr i64, ptr %t1658, i64 6
  store i64 %a6, ptr %t1665
  %t1666 = getelementptr i64, ptr %t1658, i64 7
  store i64 %a7, ptr %t1666
  %t1667 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t1658, ptr %overflow)
  %t1668 = call ptr @rt_alloc_words(i64 1)
  %t1669 = ptrtoint ptr %t1668 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_551" to i64), ptr %t1668
  %t1670 = or i64 %t1669, 4
  %t1671 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1671)
  %t1672 = and i64 %t1671, -8
  %t1673 = inttoptr i64 %t1672 to ptr
  %t1674 = load i64, ptr %t1673
  %t1675 = inttoptr i64 %t1674 to ptr
  %t1676 = musttail call fastcc i64 %t1675(i64 %t1671, i64 4, i64 %t1670, i64 %a0, i64 %a1, i64 %t1667, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1676
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1677 = call ptr @rt_alloc_words(i64 1)
  %t1678 = ptrtoint ptr %t1677 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_551" to i64), ptr %t1677
  %t1679 = or i64 %t1678, 4
  %t1680 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1680)
  %t1681 = and i64 %t1680, -8
  %t1682 = inttoptr i64 %t1681 to ptr
  %t1683 = load i64, ptr %t1682
  %t1684 = inttoptr i64 %t1683 to ptr
  %t1685 = musttail call fastcc i64 %t1684(i64 %t1680, i64 4, i64 %t1679, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1685
}

define fastcc i64 @"scheme.base:code_561"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1690 = icmp eq i64 %argc, 2
  br i1 %t1690, label %argok432, label %arityerr431
arityerr431:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok432:
  %t1691 = or i64 %a0, %a1
  %t1692 = and i64 %t1691, 7
  %t1693 = icmp eq i64 %t1692, 0
  br i1 %t1693, label %fixfast433, label %fixslow434
fixfast433:
  %t1694 = icmp slt i64 %a0, %a1
  %t1695 = select i1 %t1694, i64 257, i64 1
  br label %fixmerge435
fixslow434:
  %t1696 = call i64 @rt_lt(i64 %a0, i64 %a1)
  br label %fixmerge435
fixmerge435:
  %t1697 = phi i64 [ %t1695, %fixfast433 ], [ %t1696, %fixslow434 ]
  %t1698 = icmp ne i64 %t1697, 1
  br i1 %t1698, label %then436, label %else437
then436:
  ret i64 257
else437:
  %t1699 = or i64 %a0, %a1
  %t1700 = and i64 %t1699, 7
  %t1701 = icmp eq i64 %t1700, 0
  br i1 %t1701, label %fixfast438, label %fixslow439
fixfast438:
  %t1702 = icmp eq i64 %a0, %a1
  %t1703 = select i1 %t1702, i64 257, i64 1
  br label %fixmerge440
fixslow439:
  %t1704 = call i64 @rt_num_eq(i64 %a0, i64 %a1)
  br label %fixmerge440
fixmerge440:
  %t1705 = phi i64 [ %t1703, %fixfast438 ], [ %t1704, %fixslow439 ]
  ret i64 %t1705
}

define fastcc i64 @"scheme.base:code:char<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1706 = icmp sge i64 %argc, 2
  br i1 %t1706, label %argok442, label %arityerr441
arityerr441:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.162)
  unreachable
argok442:
  %t1707 = call ptr @rt_alloc_words(i64 8)
  %t1708 = getelementptr i64, ptr %t1707, i64 0
  store i64 %a0, ptr %t1708
  %t1709 = getelementptr i64, ptr %t1707, i64 1
  store i64 %a1, ptr %t1709
  %t1710 = getelementptr i64, ptr %t1707, i64 2
  store i64 %a2, ptr %t1710
  %t1711 = getelementptr i64, ptr %t1707, i64 3
  store i64 %a3, ptr %t1711
  %t1712 = getelementptr i64, ptr %t1707, i64 4
  store i64 %a4, ptr %t1712
  %t1713 = getelementptr i64, ptr %t1707, i64 5
  store i64 %a5, ptr %t1713
  %t1714 = getelementptr i64, ptr %t1707, i64 6
  store i64 %a6, ptr %t1714
  %t1715 = getelementptr i64, ptr %t1707, i64 7
  store i64 %a7, ptr %t1715
  %t1716 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t1707, ptr %overflow)
  %t1717 = call ptr @rt_alloc_words(i64 1)
  %t1718 = ptrtoint ptr %t1717 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_561" to i64), ptr %t1717
  %t1719 = or i64 %t1718, 4
  %t1720 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1720)
  %t1721 = and i64 %t1720, -8
  %t1722 = inttoptr i64 %t1721 to ptr
  %t1723 = load i64, ptr %t1722
  %t1724 = inttoptr i64 %t1723 to ptr
  %t1725 = musttail call fastcc i64 %t1724(i64 %t1720, i64 4, i64 %t1719, i64 %a0, i64 %a1, i64 %t1716, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1725
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1726 = call ptr @rt_alloc_words(i64 1)
  %t1727 = ptrtoint ptr %t1726 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_561" to i64), ptr %t1726
  %t1728 = or i64 %t1727, 4
  %t1729 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1729)
  %t1730 = and i64 %t1729, -8
  %t1731 = inttoptr i64 %t1730 to ptr
  %t1732 = load i64, ptr %t1731
  %t1733 = inttoptr i64 %t1732 to ptr
  %t1734 = musttail call fastcc i64 %t1733(i64 %t1729, i64 4, i64 %t1728, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1734
}

define fastcc i64 @"scheme.base:code_571"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1739 = icmp eq i64 %argc, 2
  br i1 %t1739, label %argok444, label %arityerr443
arityerr443:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok444:
  %t1740 = or i64 %a1, %a0
  %t1741 = and i64 %t1740, 7
  %t1742 = icmp eq i64 %t1741, 0
  br i1 %t1742, label %fixfast445, label %fixslow446
fixfast445:
  %t1743 = icmp slt i64 %a1, %a0
  %t1744 = select i1 %t1743, i64 257, i64 1
  br label %fixmerge447
fixslow446:
  %t1745 = call i64 @rt_lt(i64 %a1, i64 %a0)
  br label %fixmerge447
fixmerge447:
  %t1746 = phi i64 [ %t1744, %fixfast445 ], [ %t1745, %fixslow446 ]
  %t1747 = icmp ne i64 %t1746, 1
  br i1 %t1747, label %then448, label %else449
then448:
  ret i64 257
else449:
  %t1748 = or i64 %a0, %a1
  %t1749 = and i64 %t1748, 7
  %t1750 = icmp eq i64 %t1749, 0
  br i1 %t1750, label %fixfast450, label %fixslow451
fixfast450:
  %t1751 = icmp eq i64 %a0, %a1
  %t1752 = select i1 %t1751, i64 257, i64 1
  br label %fixmerge452
fixslow451:
  %t1753 = call i64 @rt_num_eq(i64 %a0, i64 %a1)
  br label %fixmerge452
fixmerge452:
  %t1754 = phi i64 [ %t1752, %fixfast450 ], [ %t1753, %fixslow451 ]
  ret i64 %t1754
}

define fastcc i64 @"scheme.base:code:char>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1755 = icmp sge i64 %argc, 2
  br i1 %t1755, label %argok454, label %arityerr453
arityerr453:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.164)
  unreachable
argok454:
  %t1756 = call ptr @rt_alloc_words(i64 8)
  %t1757 = getelementptr i64, ptr %t1756, i64 0
  store i64 %a0, ptr %t1757
  %t1758 = getelementptr i64, ptr %t1756, i64 1
  store i64 %a1, ptr %t1758
  %t1759 = getelementptr i64, ptr %t1756, i64 2
  store i64 %a2, ptr %t1759
  %t1760 = getelementptr i64, ptr %t1756, i64 3
  store i64 %a3, ptr %t1760
  %t1761 = getelementptr i64, ptr %t1756, i64 4
  store i64 %a4, ptr %t1761
  %t1762 = getelementptr i64, ptr %t1756, i64 5
  store i64 %a5, ptr %t1762
  %t1763 = getelementptr i64, ptr %t1756, i64 6
  store i64 %a6, ptr %t1763
  %t1764 = getelementptr i64, ptr %t1756, i64 7
  store i64 %a7, ptr %t1764
  %t1765 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t1756, ptr %overflow)
  %t1766 = call ptr @rt_alloc_words(i64 1)
  %t1767 = ptrtoint ptr %t1766 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_571" to i64), ptr %t1766
  %t1768 = or i64 %t1767, 4
  %t1769 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1769)
  %t1770 = and i64 %t1769, -8
  %t1771 = inttoptr i64 %t1770 to ptr
  %t1772 = load i64, ptr %t1771
  %t1773 = inttoptr i64 %t1772 to ptr
  %t1774 = musttail call fastcc i64 %t1773(i64 %t1769, i64 4, i64 %t1768, i64 %a0, i64 %a1, i64 %t1765, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1774
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1775 = call ptr @rt_alloc_words(i64 1)
  %t1776 = ptrtoint ptr %t1775 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_571" to i64), ptr %t1775
  %t1777 = or i64 %t1776, 4
  %t1778 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1778)
  %t1779 = and i64 %t1778, -8
  %t1780 = inttoptr i64 %t1779 to ptr
  %t1781 = load i64, ptr %t1780
  %t1782 = inttoptr i64 %t1781 to ptr
  %t1783 = musttail call fastcc i64 %t1782(i64 %t1778, i64 4, i64 %t1777, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1783
}

define fastcc i64 @"scheme.base:code_584"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1788 = icmp eq i64 %argc, 2
  br i1 %t1788, label %argok456, label %arityerr455
arityerr455:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.166)
  unreachable
argok456:
  %t1789 = and i64 %self, -8
  %t1790 = inttoptr i64 %t1789 to ptr
  %t1791 = getelementptr i64, ptr %t1790, i64 1
  %t1792 = load i64, ptr %t1791
  %t1793 = or i64 %a0, %t1792
  %t1794 = and i64 %t1793, 7
  %t1795 = icmp eq i64 %t1794, 0
  br i1 %t1795, label %fixfast457, label %fixslow458
fixfast457:
  %t1796 = icmp slt i64 %a0, %t1792
  %t1797 = select i1 %t1796, i64 257, i64 1
  br label %fixmerge459
fixslow458:
  %t1798 = call i64 @rt_lt(i64 %a0, i64 %t1792)
  br label %fixmerge459
fixmerge459:
  %t1799 = phi i64 [ %t1797, %fixfast457 ], [ %t1798, %fixslow458 ]
  %t1800 = icmp ne i64 %t1799, 1
  br i1 %t1800, label %then460, label %else461
then460:
  ret i64 %a1
else461:
  %t1801 = or i64 %a0, 8
  %t1802 = and i64 %t1801, 7
  %t1803 = icmp eq i64 %t1802, 0
  br i1 %t1803, label %fixfast462, label %fixslow463
fixfast462:
  %t1804 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t1805 = extractvalue {i64, i1} %t1804, 0
  %t1806 = extractvalue {i64, i1} %t1804, 1
  br i1 %t1806, label %fixslow463, label %fixmerge464
fixslow463:
  %t1807 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge464
fixmerge464:
  %t1808 = phi i64 [ %t1805, %fixfast462 ], [ %t1807, %fixslow463 ]
  %t1809 = and i64 %self, -8
  %t1810 = inttoptr i64 %t1809 to ptr
  %t1811 = getelementptr i64, ptr %t1810, i64 3
  %t1812 = load i64, ptr %t1811
  %t1813 = call i64 @rt_string_ref(i64 %t1812, i64 %a0)
  %t1814 = call i64 @rt_cons(i64 %t1813, i64 %a1)
  %t1815 = musttail call fastcc i64 @"scheme.base:code_584"(i64 %self, i64 2, i64 %t1808, i64 %t1814, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1815
}

define fastcc i64 @"scheme.base:code:string->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1816 = icmp sge i64 %argc, 1
  br i1 %t1816, label %argok466, label %arityerr465
arityerr465:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.168)
  unreachable
argok466:
  %t1817 = call ptr @rt_alloc_words(i64 8)
  %t1818 = getelementptr i64, ptr %t1817, i64 0
  store i64 %a0, ptr %t1818
  %t1819 = getelementptr i64, ptr %t1817, i64 1
  store i64 %a1, ptr %t1819
  %t1820 = getelementptr i64, ptr %t1817, i64 2
  store i64 %a2, ptr %t1820
  %t1821 = getelementptr i64, ptr %t1817, i64 3
  store i64 %a3, ptr %t1821
  %t1822 = getelementptr i64, ptr %t1817, i64 4
  store i64 %a4, ptr %t1822
  %t1823 = getelementptr i64, ptr %t1817, i64 5
  store i64 %a5, ptr %t1823
  %t1824 = getelementptr i64, ptr %t1817, i64 6
  store i64 %a6, ptr %t1824
  %t1825 = getelementptr i64, ptr %t1817, i64 7
  store i64 %a7, ptr %t1825
  %t1826 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t1817, ptr %overflow)
  %t1827 = call i64 @rt_string_length(i64 %a0)
  %t1828 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t1828)
  %t1829 = and i64 %t1828, -8
  %t1830 = inttoptr i64 %t1829 to ptr
  %t1831 = load i64, ptr %t1830
  %t1832 = inttoptr i64 %t1831 to ptr
  %t1833 = call fastcc i64%t1832(i64 %t1828, i64 1, i64 %t1826, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1834 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t1834)
  %t1835 = and i64 %t1834, -8
  %t1836 = inttoptr i64 %t1835 to ptr
  %t1837 = load i64, ptr %t1836
  %t1838 = inttoptr i64 %t1837 to ptr
  %t1839 = call fastcc i64%t1838(i64 %t1834, i64 2, i64 %t1826, i64 %t1827, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1840 = call i64 @rt_intern(ptr @.str.sym.169)
  %t1841 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t1841)
  %t1842 = and i64 %t1841, -8
  %t1843 = inttoptr i64 %t1842 to ptr
  %t1844 = load i64, ptr %t1843
  %t1845 = inttoptr i64 %t1844 to ptr
  %t1846 = call fastcc i64%t1845(i64 %t1841, i64 4, i64 %t1840, i64 %t1833, i64 %t1839, i64 %t1827, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1847 = call ptr @rt_alloc_words(i64 4)
  %t1848 = ptrtoint ptr %t1847 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_584" to i64), ptr %t1847
  %t1849 = or i64 %t1848, 4
  %t1850 = getelementptr i64, ptr %t1847, i64 1
  store i64 %t1833, ptr %t1850
  %t1851 = getelementptr i64, ptr %t1847, i64 2
  store i64 %t1849, ptr %t1851
  %t1852 = getelementptr i64, ptr %t1847, i64 3
  store i64 %a0, ptr %t1852
  %t1853 = or i64 %t1839, 8
  %t1854 = and i64 %t1853, 7
  %t1855 = icmp eq i64 %t1854, 0
  br i1 %t1855, label %fixfast467, label %fixslow468
fixfast467:
  %t1856 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1839, i64 8)
  %t1857 = extractvalue {i64, i1} %t1856, 0
  %t1858 = extractvalue {i64, i1} %t1856, 1
  br i1 %t1858, label %fixslow468, label %fixmerge469
fixslow468:
  %t1859 = call i64 @rt_sub(i64 %t1839, i64 8)
  br label %fixmerge469
fixmerge469:
  %t1860 = phi i64 [ %t1857, %fixfast467 ], [ %t1859, %fixslow468 ]
  %t1861 = musttail call fastcc i64 @"scheme.base:code_584"(i64 %t1849, i64 2, i64 %t1860, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1861
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1862 = call i64 @rt_string_length(i64 %a0)
  %t1863 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t1863)
  %t1864 = and i64 %t1863, -8
  %t1865 = inttoptr i64 %t1864 to ptr
  %t1866 = load i64, ptr %t1865
  %t1867 = inttoptr i64 %t1866 to ptr
  %t1868 = call fastcc i64%t1867(i64 %t1863, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1869 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t1869)
  %t1870 = and i64 %t1869, -8
  %t1871 = inttoptr i64 %t1870 to ptr
  %t1872 = load i64, ptr %t1871
  %t1873 = inttoptr i64 %t1872 to ptr
  %t1874 = call fastcc i64%t1873(i64 %t1869, i64 2, i64 2, i64 %t1862, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1875 = call i64 @rt_intern(ptr @.str.sym.169)
  %t1876 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t1876)
  %t1877 = and i64 %t1876, -8
  %t1878 = inttoptr i64 %t1877 to ptr
  %t1879 = load i64, ptr %t1878
  %t1880 = inttoptr i64 %t1879 to ptr
  %t1881 = call fastcc i64%t1880(i64 %t1876, i64 4, i64 %t1875, i64 %t1868, i64 %t1874, i64 %t1862, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1882 = call ptr @rt_alloc_words(i64 4)
  %t1883 = ptrtoint ptr %t1882 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_584" to i64), ptr %t1882
  %t1884 = or i64 %t1883, 4
  %t1885 = getelementptr i64, ptr %t1882, i64 1
  store i64 %t1868, ptr %t1885
  %t1886 = getelementptr i64, ptr %t1882, i64 2
  store i64 %t1884, ptr %t1886
  %t1887 = getelementptr i64, ptr %t1882, i64 3
  store i64 %a0, ptr %t1887
  %t1888 = or i64 %t1874, 8
  %t1889 = and i64 %t1888, 7
  %t1890 = icmp eq i64 %t1889, 0
  br i1 %t1890, label %fixfast470, label %fixslow471
fixfast470:
  %t1891 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1874, i64 8)
  %t1892 = extractvalue {i64, i1} %t1891, 0
  %t1893 = extractvalue {i64, i1} %t1891, 1
  br i1 %t1893, label %fixslow471, label %fixmerge472
fixslow471:
  %t1894 = call i64 @rt_sub(i64 %t1874, i64 8)
  br label %fixmerge472
fixmerge472:
  %t1895 = phi i64 [ %t1892, %fixfast470 ], [ %t1894, %fixslow471 ]
  %t1896 = musttail call fastcc i64 @"scheme.base:code_584"(i64 %t1884, i64 2, i64 %t1895, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1896
}

define fastcc i64 @"scheme.base:code:ns-digits"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1901 = icmp eq i64 %argc, 2
  br i1 %t1901, label %argok474, label %arityerr473
arityerr473:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.171)
  unreachable
argok474:
  %t1902 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t1902)
  %t1903 = and i64 %t1902, -8
  %t1904 = inttoptr i64 %t1903 to ptr
  %t1905 = load i64, ptr %t1904
  %t1906 = inttoptr i64 %t1905 to ptr
  %t1907 = musttail call fastcc i64 %t1906(i64 %t1902, i64 3, i64 %a0, i64 80, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1907
}

define fastcc i64 @"scheme.base:code:%ns-digit-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1912 = icmp eq i64 %argc, 1
  br i1 %t1912, label %argok476, label %arityerr475
arityerr475:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.173)
  unreachable
argok476:
  %t1913 = or i64 %a0, 80
  %t1914 = and i64 %t1913, 7
  %t1915 = icmp eq i64 %t1914, 0
  br i1 %t1915, label %fixfast477, label %fixslow478
fixfast477:
  %t1916 = icmp slt i64 %a0, 80
  %t1917 = select i1 %t1916, i64 257, i64 1
  br label %fixmerge479
fixslow478:
  %t1918 = call i64 @rt_lt(i64 %a0, i64 80)
  br label %fixmerge479
fixmerge479:
  %t1919 = phi i64 [ %t1917, %fixfast477 ], [ %t1918, %fixslow478 ]
  %t1920 = icmp ne i64 %t1919, 1
  br i1 %t1920, label %then480, label %else481
then480:
  %t1921 = or i64 384, %a0
  %t1922 = and i64 %t1921, 7
  %t1923 = icmp eq i64 %t1922, 0
  br i1 %t1923, label %fixfast482, label %fixslow483
fixfast482:
  %t1924 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 384, i64 %a0)
  %t1925 = extractvalue {i64, i1} %t1924, 0
  %t1926 = extractvalue {i64, i1} %t1924, 1
  br i1 %t1926, label %fixslow483, label %fixmerge484
fixslow483:
  %t1927 = call i64 @rt_add(i64 384, i64 %a0)
  br label %fixmerge484
fixmerge484:
  %t1928 = phi i64 [ %t1925, %fixfast482 ], [ %t1927, %fixslow483 ]
  %t1929 = call i64 @rt_integer_to_char(i64 %t1928)
  ret i64 %t1929
else481:
  %t1930 = or i64 696, %a0
  %t1931 = and i64 %t1930, 7
  %t1932 = icmp eq i64 %t1931, 0
  br i1 %t1932, label %fixfast485, label %fixslow486
fixfast485:
  %t1933 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 696, i64 %a0)
  %t1934 = extractvalue {i64, i1} %t1933, 0
  %t1935 = extractvalue {i64, i1} %t1933, 1
  br i1 %t1935, label %fixslow486, label %fixmerge487
fixslow486:
  %t1936 = call i64 @rt_add(i64 696, i64 %a0)
  br label %fixmerge487
fixmerge487:
  %t1937 = phi i64 [ %t1934, %fixfast485 ], [ %t1936, %fixslow486 ]
  %t1938 = call i64 @rt_integer_to_char(i64 %t1937)
  ret i64 %t1938
}

define fastcc i64 @"scheme.base:code:ns-digits-radix"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1943 = icmp eq i64 %argc, 3
  br i1 %t1943, label %argok489, label %arityerr488
arityerr488:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.175)
  unreachable
argok489:
  %t1944 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  %t1945 = or i64 0, %t1944
  %t1946 = and i64 %t1945, 7
  %t1947 = icmp eq i64 %t1946, 0
  br i1 %t1947, label %fixfast490, label %fixslow491
fixfast490:
  %t1948 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %t1944)
  %t1949 = extractvalue {i64, i1} %t1948, 0
  %t1950 = extractvalue {i64, i1} %t1948, 1
  br i1 %t1950, label %fixslow491, label %fixmerge492
fixslow491:
  %t1951 = call i64 @rt_sub(i64 0, i64 %t1944)
  br label %fixmerge492
fixmerge492:
  %t1952 = phi i64 [ %t1949, %fixfast490 ], [ %t1951, %fixslow491 ]
  %t1953 = load i64, ptr @"scheme.base:%ns-digit-char"
  call void @rt_check_callable(i64 %t1953)
  %t1954 = and i64 %t1953, -8
  %t1955 = inttoptr i64 %t1954 to ptr
  %t1956 = load i64, ptr %t1955
  %t1957 = inttoptr i64 %t1956 to ptr
  %t1958 = call fastcc i64%t1957(i64 %t1953, i64 1, i64 %t1952, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1959 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  %t1960 = or i64 %t1959, 0
  %t1961 = and i64 %t1960, 7
  %t1962 = icmp eq i64 %t1961, 0
  br i1 %t1962, label %fixfast493, label %fixslow494
fixfast493:
  %t1963 = icmp eq i64 %t1959, 0
  %t1964 = select i1 %t1963, i64 257, i64 1
  br label %fixmerge495
fixslow494:
  %t1965 = call i64 @rt_num_eq(i64 %t1959, i64 0)
  br label %fixmerge495
fixmerge495:
  %t1966 = phi i64 [ %t1964, %fixfast493 ], [ %t1965, %fixslow494 ]
  %t1967 = icmp ne i64 %t1966, 1
  br i1 %t1967, label %then496, label %else497
then496:
  %t1968 = call i64 @rt_cons(i64 %t1958, i64 %a2)
  ret i64 %t1968
else497:
  %t1969 = call i64 @rt_cons(i64 %t1958, i64 %a2)
  %t1970 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t1970)
  %t1971 = and i64 %t1970, -8
  %t1972 = inttoptr i64 %t1971 to ptr
  %t1973 = load i64, ptr %t1972
  %t1974 = inttoptr i64 %t1973 to ptr
  %t1975 = musttail call fastcc i64 %t1974(i64 %t1970, i64 3, i64 %t1959, i64 %a1, i64 %t1969, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1975
}

define fastcc i64 @"scheme.base:code:%radix-ok?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1980 = icmp eq i64 %argc, 1
  br i1 %t1980, label %argok499, label %arityerr498
arityerr498:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.177)
  unreachable
argok499:
  %t1981 = or i64 %a0, 80
  %t1982 = and i64 %t1981, 7
  %t1983 = icmp eq i64 %t1982, 0
  br i1 %t1983, label %fixfast500, label %fixslow501
fixfast500:
  %t1984 = icmp eq i64 %a0, 80
  %t1985 = select i1 %t1984, i64 257, i64 1
  br label %fixmerge502
fixslow501:
  %t1986 = call i64 @rt_num_eq(i64 %a0, i64 80)
  br label %fixmerge502
fixmerge502:
  %t1987 = phi i64 [ %t1985, %fixfast500 ], [ %t1986, %fixslow501 ]
  %t1988 = icmp ne i64 %t1987, 1
  br i1 %t1988, label %then503, label %else504
then503:
  ret i64 257
else504:
  %t1989 = or i64 %a0, 128
  %t1990 = and i64 %t1989, 7
  %t1991 = icmp eq i64 %t1990, 0
  br i1 %t1991, label %fixfast505, label %fixslow506
fixfast505:
  %t1992 = icmp eq i64 %a0, 128
  %t1993 = select i1 %t1992, i64 257, i64 1
  br label %fixmerge507
fixslow506:
  %t1994 = call i64 @rt_num_eq(i64 %a0, i64 128)
  br label %fixmerge507
fixmerge507:
  %t1995 = phi i64 [ %t1993, %fixfast505 ], [ %t1994, %fixslow506 ]
  %t1996 = icmp ne i64 %t1995, 1
  br i1 %t1996, label %then508, label %else509
then508:
  ret i64 257
else509:
  %t1997 = or i64 %a0, 64
  %t1998 = and i64 %t1997, 7
  %t1999 = icmp eq i64 %t1998, 0
  br i1 %t1999, label %fixfast510, label %fixslow511
fixfast510:
  %t2000 = icmp eq i64 %a0, 64
  %t2001 = select i1 %t2000, i64 257, i64 1
  br label %fixmerge512
fixslow511:
  %t2002 = call i64 @rt_num_eq(i64 %a0, i64 64)
  br label %fixmerge512
fixmerge512:
  %t2003 = phi i64 [ %t2001, %fixfast510 ], [ %t2002, %fixslow511 ]
  %t2004 = icmp ne i64 %t2003, 1
  br i1 %t2004, label %then513, label %else514
then513:
  ret i64 257
else514:
  %t2005 = or i64 %a0, 16
  %t2006 = and i64 %t2005, 7
  %t2007 = icmp eq i64 %t2006, 0
  br i1 %t2007, label %fixfast515, label %fixslow516
fixfast515:
  %t2008 = icmp eq i64 %a0, 16
  %t2009 = select i1 %t2008, i64 257, i64 1
  br label %fixmerge517
fixslow516:
  %t2010 = call i64 @rt_num_eq(i64 %a0, i64 16)
  br label %fixmerge517
fixmerge517:
  %t2011 = phi i64 [ %t2009, %fixfast515 ], [ %t2010, %fixslow516 ]
  ret i64 %t2011
}

define fastcc i64 @"scheme.base:code:number->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2016 = icmp sge i64 %argc, 1
  br i1 %t2016, label %argok519, label %arityerr518
arityerr518:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.179)
  unreachable
argok519:
  %t2017 = call ptr @rt_alloc_words(i64 8)
  %t2018 = getelementptr i64, ptr %t2017, i64 0
  store i64 %a0, ptr %t2018
  %t2019 = getelementptr i64, ptr %t2017, i64 1
  store i64 %a1, ptr %t2019
  %t2020 = getelementptr i64, ptr %t2017, i64 2
  store i64 %a2, ptr %t2020
  %t2021 = getelementptr i64, ptr %t2017, i64 3
  store i64 %a3, ptr %t2021
  %t2022 = getelementptr i64, ptr %t2017, i64 4
  store i64 %a4, ptr %t2022
  %t2023 = getelementptr i64, ptr %t2017, i64 5
  store i64 %a5, ptr %t2023
  %t2024 = getelementptr i64, ptr %t2017, i64 6
  store i64 %a6, ptr %t2024
  %t2025 = getelementptr i64, ptr %t2017, i64 7
  store i64 %a7, ptr %t2025
  %t2026 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t2017, ptr %overflow)
  %t2027 = call i64 @rt_null_p(i64 %t2026)
  %t2028 = icmp ne i64 %t2027, 1
  br i1 %t2028, label %then520, label %else521
then520:
  br label %merge522
else521:
  %t2029 = call i64 @rt_car(i64 %t2026)
  br label %merge522
merge522:
  %t2030 = phi i64 [ 80, %then520 ], [ %t2029, %else521 ]
  %t2031 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2031)
  %t2032 = and i64 %t2031, -8
  %t2033 = inttoptr i64 %t2032 to ptr
  %t2034 = load i64, ptr %t2033
  %t2035 = inttoptr i64 %t2034 to ptr
  %t2036 = call fastcc i64%t2035(i64 %t2031, i64 1, i64 %t2030, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2037 = icmp ne i64 %t2036, 1
  br i1 %t2037, label %then523, label %else524
then523:
  %t2038 = call i64 @rt_exact_p(i64 %a0)
  %t2039 = icmp ne i64 %t2038, 1
  br i1 %t2039, label %then525, label %else526
then525:
  %t2040 = or i64 %a0, 0
  %t2041 = and i64 %t2040, 7
  %t2042 = icmp eq i64 %t2041, 0
  br i1 %t2042, label %fixfast527, label %fixslow528
fixfast527:
  %t2043 = icmp eq i64 %a0, 0
  %t2044 = select i1 %t2043, i64 257, i64 1
  br label %fixmerge529
fixslow528:
  %t2045 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge529
fixmerge529:
  %t2046 = phi i64 [ %t2044, %fixfast527 ], [ %t2045, %fixslow528 ]
  %t2047 = icmp ne i64 %t2046, 1
  br i1 %t2047, label %then530, label %else531
then530:
  %t2048 = call i64 @rt_make_string(ptr @.str.lit.180, i64 1)
  ret i64 %t2048
else531:
  %t2049 = or i64 %a0, 0
  %t2050 = and i64 %t2049, 7
  %t2051 = icmp eq i64 %t2050, 0
  br i1 %t2051, label %fixfast532, label %fixslow533
fixfast532:
  %t2052 = icmp slt i64 %a0, 0
  %t2053 = select i1 %t2052, i64 257, i64 1
  br label %fixmerge534
fixslow533:
  %t2054 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge534
fixmerge534:
  %t2055 = phi i64 [ %t2053, %fixfast532 ], [ %t2054, %fixslow533 ]
  %t2056 = icmp ne i64 %t2055, 1
  br i1 %t2056, label %then535, label %else536
then535:
  %t2057 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2057)
  %t2058 = and i64 %t2057, -8
  %t2059 = inttoptr i64 %t2058 to ptr
  %t2060 = load i64, ptr %t2059
  %t2061 = inttoptr i64 %t2060 to ptr
  %t2062 = call fastcc i64%t2061(i64 %t2057, i64 3, i64 %a0, i64 %t2030, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2063 = call i64 @rt_cons(i64 11529, i64 %t2062)
  %t2064 = call i64 @rt_list_to_string(i64 %t2063)
  ret i64 %t2064
else536:
  %t2065 = or i64 0, %a0
  %t2066 = and i64 %t2065, 7
  %t2067 = icmp eq i64 %t2066, 0
  br i1 %t2067, label %fixfast537, label %fixslow538
fixfast537:
  %t2068 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t2069 = extractvalue {i64, i1} %t2068, 0
  %t2070 = extractvalue {i64, i1} %t2068, 1
  br i1 %t2070, label %fixslow538, label %fixmerge539
fixslow538:
  %t2071 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge539
fixmerge539:
  %t2072 = phi i64 [ %t2069, %fixfast537 ], [ %t2071, %fixslow538 ]
  %t2073 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2073)
  %t2074 = and i64 %t2073, -8
  %t2075 = inttoptr i64 %t2074 to ptr
  %t2076 = load i64, ptr %t2075
  %t2077 = inttoptr i64 %t2076 to ptr
  %t2078 = call fastcc i64%t2077(i64 %t2073, i64 3, i64 %t2072, i64 %t2030, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2079 = call i64 @rt_list_to_string(i64 %t2078)
  ret i64 %t2079
else526:
  %t2080 = or i64 %t2030, 80
  %t2081 = and i64 %t2080, 7
  %t2082 = icmp eq i64 %t2081, 0
  br i1 %t2082, label %fixfast540, label %fixslow541
fixfast540:
  %t2083 = icmp eq i64 %t2030, 80
  %t2084 = select i1 %t2083, i64 257, i64 1
  br label %fixmerge542
fixslow541:
  %t2085 = call i64 @rt_num_eq(i64 %t2030, i64 80)
  br label %fixmerge542
fixmerge542:
  %t2086 = phi i64 [ %t2084, %fixfast540 ], [ %t2085, %fixslow541 ]
  %t2087 = icmp ne i64 %t2086, 1
  br i1 %t2087, label %then543, label %else544
then543:
  %t2088 = call i64 @rt_flonum_to_string(i64 %a0)
  ret i64 %t2088
else544:
  %t2089 = call i64 @rt_make_string(ptr @.str.lit.181, i64 54)
  %t2090 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2090)
  %t2091 = and i64 %t2090, -8
  %t2092 = inttoptr i64 %t2091 to ptr
  %t2093 = load i64, ptr %t2092
  %t2094 = inttoptr i64 %t2093 to ptr
  %t2095 = musttail call fastcc i64 %t2094(i64 %t2090, i64 2, i64 %t2089, i64 %t2030, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2095
else524:
  %t2096 = call i64 @rt_make_string(ptr @.str.lit.182, i64 33)
  %t2097 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2097)
  %t2098 = and i64 %t2097, -8
  %t2099 = inttoptr i64 %t2098 to ptr
  %t2100 = load i64, ptr %t2099
  %t2101 = inttoptr i64 %t2100 to ptr
  %t2102 = musttail call fastcc i64 %t2101(i64 %t2097, i64 2, i64 %t2096, i64 %t2030, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2102
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cnumber->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2103 = call i64 @rt_null_p(i64 2)
  %t2104 = icmp ne i64 %t2103, 1
  br i1 %t2104, label %then545, label %else546
then545:
  br label %merge547
else546:
  %t2105 = call i64 @rt_car(i64 2)
  br label %merge547
merge547:
  %t2106 = phi i64 [ 80, %then545 ], [ %t2105, %else546 ]
  %t2107 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2107)
  %t2108 = and i64 %t2107, -8
  %t2109 = inttoptr i64 %t2108 to ptr
  %t2110 = load i64, ptr %t2109
  %t2111 = inttoptr i64 %t2110 to ptr
  %t2112 = call fastcc i64%t2111(i64 %t2107, i64 1, i64 %t2106, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2113 = icmp ne i64 %t2112, 1
  br i1 %t2113, label %then548, label %else549
then548:
  %t2114 = call i64 @rt_exact_p(i64 %a0)
  %t2115 = icmp ne i64 %t2114, 1
  br i1 %t2115, label %then550, label %else551
then550:
  %t2116 = or i64 %a0, 0
  %t2117 = and i64 %t2116, 7
  %t2118 = icmp eq i64 %t2117, 0
  br i1 %t2118, label %fixfast552, label %fixslow553
fixfast552:
  %t2119 = icmp eq i64 %a0, 0
  %t2120 = select i1 %t2119, i64 257, i64 1
  br label %fixmerge554
fixslow553:
  %t2121 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge554
fixmerge554:
  %t2122 = phi i64 [ %t2120, %fixfast552 ], [ %t2121, %fixslow553 ]
  %t2123 = icmp ne i64 %t2122, 1
  br i1 %t2123, label %then555, label %else556
then555:
  %t2124 = call i64 @rt_make_string(ptr @.str.lit.183, i64 1)
  ret i64 %t2124
else556:
  %t2125 = or i64 %a0, 0
  %t2126 = and i64 %t2125, 7
  %t2127 = icmp eq i64 %t2126, 0
  br i1 %t2127, label %fixfast557, label %fixslow558
fixfast557:
  %t2128 = icmp slt i64 %a0, 0
  %t2129 = select i1 %t2128, i64 257, i64 1
  br label %fixmerge559
fixslow558:
  %t2130 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge559
fixmerge559:
  %t2131 = phi i64 [ %t2129, %fixfast557 ], [ %t2130, %fixslow558 ]
  %t2132 = icmp ne i64 %t2131, 1
  br i1 %t2132, label %then560, label %else561
then560:
  %t2133 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2133)
  %t2134 = and i64 %t2133, -8
  %t2135 = inttoptr i64 %t2134 to ptr
  %t2136 = load i64, ptr %t2135
  %t2137 = inttoptr i64 %t2136 to ptr
  %t2138 = call fastcc i64%t2137(i64 %t2133, i64 3, i64 %a0, i64 %t2106, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2139 = call i64 @rt_cons(i64 11529, i64 %t2138)
  %t2140 = call i64 @rt_list_to_string(i64 %t2139)
  ret i64 %t2140
else561:
  %t2141 = or i64 0, %a0
  %t2142 = and i64 %t2141, 7
  %t2143 = icmp eq i64 %t2142, 0
  br i1 %t2143, label %fixfast562, label %fixslow563
fixfast562:
  %t2144 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t2145 = extractvalue {i64, i1} %t2144, 0
  %t2146 = extractvalue {i64, i1} %t2144, 1
  br i1 %t2146, label %fixslow563, label %fixmerge564
fixslow563:
  %t2147 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge564
fixmerge564:
  %t2148 = phi i64 [ %t2145, %fixfast562 ], [ %t2147, %fixslow563 ]
  %t2149 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2149)
  %t2150 = and i64 %t2149, -8
  %t2151 = inttoptr i64 %t2150 to ptr
  %t2152 = load i64, ptr %t2151
  %t2153 = inttoptr i64 %t2152 to ptr
  %t2154 = call fastcc i64%t2153(i64 %t2149, i64 3, i64 %t2148, i64 %t2106, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2155 = call i64 @rt_list_to_string(i64 %t2154)
  ret i64 %t2155
else551:
  %t2156 = or i64 %t2106, 80
  %t2157 = and i64 %t2156, 7
  %t2158 = icmp eq i64 %t2157, 0
  br i1 %t2158, label %fixfast565, label %fixslow566
fixfast565:
  %t2159 = icmp eq i64 %t2106, 80
  %t2160 = select i1 %t2159, i64 257, i64 1
  br label %fixmerge567
fixslow566:
  %t2161 = call i64 @rt_num_eq(i64 %t2106, i64 80)
  br label %fixmerge567
fixmerge567:
  %t2162 = phi i64 [ %t2160, %fixfast565 ], [ %t2161, %fixslow566 ]
  %t2163 = icmp ne i64 %t2162, 1
  br i1 %t2163, label %then568, label %else569
then568:
  %t2164 = call i64 @rt_flonum_to_string(i64 %a0)
  ret i64 %t2164
else569:
  %t2165 = call i64 @rt_make_string(ptr @.str.lit.184, i64 54)
  %t2166 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2166)
  %t2167 = and i64 %t2166, -8
  %t2168 = inttoptr i64 %t2167 to ptr
  %t2169 = load i64, ptr %t2168
  %t2170 = inttoptr i64 %t2169 to ptr
  %t2171 = musttail call fastcc i64 %t2170(i64 %t2166, i64 2, i64 %t2165, i64 %t2106, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2171
else549:
  %t2172 = call i64 @rt_make_string(ptr @.str.lit.185, i64 33)
  %t2173 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2173)
  %t2174 = and i64 %t2173, -8
  %t2175 = inttoptr i64 %t2174 to ptr
  %t2176 = load i64, ptr %t2175
  %t2177 = inttoptr i64 %t2176 to ptr
  %t2178 = musttail call fastcc i64 %t2177(i64 %t2173, i64 2, i64 %t2172, i64 %t2106, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2178
}

define fastcc i64 @"scheme.base:code:string->number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2183 = icmp sge i64 %argc, 1
  br i1 %t2183, label %argok571, label %arityerr570
arityerr570:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.187)
  unreachable
argok571:
  %t2184 = call ptr @rt_alloc_words(i64 8)
  %t2185 = getelementptr i64, ptr %t2184, i64 0
  store i64 %a0, ptr %t2185
  %t2186 = getelementptr i64, ptr %t2184, i64 1
  store i64 %a1, ptr %t2186
  %t2187 = getelementptr i64, ptr %t2184, i64 2
  store i64 %a2, ptr %t2187
  %t2188 = getelementptr i64, ptr %t2184, i64 3
  store i64 %a3, ptr %t2188
  %t2189 = getelementptr i64, ptr %t2184, i64 4
  store i64 %a4, ptr %t2189
  %t2190 = getelementptr i64, ptr %t2184, i64 5
  store i64 %a5, ptr %t2190
  %t2191 = getelementptr i64, ptr %t2184, i64 6
  store i64 %a6, ptr %t2191
  %t2192 = getelementptr i64, ptr %t2184, i64 7
  store i64 %a7, ptr %t2192
  %t2193 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t2184, ptr %overflow)
  %t2194 = call i64 @rt_null_p(i64 %t2193)
  %t2195 = icmp ne i64 %t2194, 1
  br i1 %t2195, label %then572, label %else573
then572:
  br label %merge574
else573:
  %t2196 = call i64 @rt_car(i64 %t2193)
  br label %merge574
merge574:
  %t2197 = phi i64 [ 80, %then572 ], [ %t2196, %else573 ]
  %t2198 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2198)
  %t2199 = and i64 %t2198, -8
  %t2200 = inttoptr i64 %t2199 to ptr
  %t2201 = load i64, ptr %t2200
  %t2202 = inttoptr i64 %t2201 to ptr
  %t2203 = call fastcc i64%t2202(i64 %t2198, i64 1, i64 %t2197, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2204 = icmp ne i64 %t2203, 1
  br i1 %t2204, label %then575, label %else576
then575:
  %t2205 = load i64, ptr @"emit.internal:rd-number"
  %t2206 = call fastcc i64 @"emit.internal:code:rd-number"(i64 %t2205, i64 2, i64 %a0, i64 %t2197, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2207 = call i64 @rt_symbol_p(i64 %t2206)
  %t2208 = icmp ne i64 %t2207, 1
  br i1 %t2208, label %then577, label %else578
then577:
  ret i64 1
else578:
  ret i64 %t2206
else576:
  %t2209 = call i64 @rt_make_string(ptr @.str.lit.188, i64 33)
  %t2210 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2210)
  %t2211 = and i64 %t2210, -8
  %t2212 = inttoptr i64 %t2211 to ptr
  %t2213 = load i64, ptr %t2212
  %t2214 = inttoptr i64 %t2213 to ptr
  %t2215 = musttail call fastcc i64 %t2214(i64 %t2210, i64 2, i64 %t2209, i64 %t2197, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2215
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2216 = call i64 @rt_null_p(i64 2)
  %t2217 = icmp ne i64 %t2216, 1
  br i1 %t2217, label %then579, label %else580
then579:
  br label %merge581
else580:
  %t2218 = call i64 @rt_car(i64 2)
  br label %merge581
merge581:
  %t2219 = phi i64 [ 80, %then579 ], [ %t2218, %else580 ]
  %t2220 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2220)
  %t2221 = and i64 %t2220, -8
  %t2222 = inttoptr i64 %t2221 to ptr
  %t2223 = load i64, ptr %t2222
  %t2224 = inttoptr i64 %t2223 to ptr
  %t2225 = call fastcc i64%t2224(i64 %t2220, i64 1, i64 %t2219, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2226 = icmp ne i64 %t2225, 1
  br i1 %t2226, label %then582, label %else583
then582:
  %t2227 = load i64, ptr @"emit.internal:rd-number"
  %t2228 = call fastcc i64 @"emit.internal:code:rd-number"(i64 %t2227, i64 2, i64 %a0, i64 %t2219, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2229 = call i64 @rt_symbol_p(i64 %t2228)
  %t2230 = icmp ne i64 %t2229, 1
  br i1 %t2230, label %then584, label %else585
then584:
  ret i64 1
else585:
  ret i64 %t2228
else583:
  %t2231 = call i64 @rt_make_string(ptr @.str.lit.189, i64 33)
  %t2232 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2232)
  %t2233 = and i64 %t2232, -8
  %t2234 = inttoptr i64 %t2233 to ptr
  %t2235 = load i64, ptr %t2234
  %t2236 = inttoptr i64 %t2235 to ptr
  %t2237 = musttail call fastcc i64 %t2236(i64 %t2232, i64 2, i64 %t2231, i64 %t2219, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2237
}

define fastcc i64 @"scheme.base:code:%raise-kinded"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2242 = icmp eq i64 %argc, 3
  br i1 %t2242, label %argok587, label %arityerr586
arityerr586:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.191)
  unreachable
argok587:
  %t2243 = call i64 @rt_string_p(i64 %a1)
  %t2244 = icmp ne i64 %t2243, 1
  br i1 %t2244, label %then588, label %else589
then588:
  %t2245 = call i64 @rt_make_error_object_kind(i64 %a1, i64 %a2, i64 %a0)
  %t2246 = load i64, ptr @"scheme.base:raise"
  call void @rt_check_callable(i64 %t2246)
  %t2247 = and i64 %t2246, -8
  %t2248 = inttoptr i64 %t2247 to ptr
  %t2249 = load i64, ptr %t2248
  %t2250 = inttoptr i64 %t2249 to ptr
  %t2251 = musttail call fastcc i64 %t2250(i64 %t2246, i64 1, i64 %t2245, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2251
else589:
  %t2252 = call i64 @rt_symbol_to_string(i64 %a1)
  %t2253 = call i64 @rt_make_string(ptr @.str.lit.192, i64 2)
  %t2254 = call i64 @rt_car(i64 %a2)
  %t2255 = call i64 @rt_string_append(i64 %t2253, i64 %t2254)
  %t2256 = call i64 @rt_string_append(i64 %t2252, i64 %t2255)
  %t2257 = call i64 @rt_cdr(i64 %a2)
  %t2258 = call i64 @rt_make_error_object_kind(i64 %t2256, i64 %t2257, i64 %a0)
  %t2259 = load i64, ptr @"scheme.base:raise"
  call void @rt_check_callable(i64 %t2259)
  %t2260 = and i64 %t2259, -8
  %t2261 = inttoptr i64 %t2260 to ptr
  %t2262 = load i64, ptr %t2261
  %t2263 = inttoptr i64 %t2262 to ptr
  %t2264 = musttail call fastcc i64 %t2263(i64 %t2259, i64 1, i64 %t2258, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2264
}

define fastcc i64 @"scheme.base:code:error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2269 = icmp sge i64 %argc, 1
  br i1 %t2269, label %argok591, label %arityerr590
arityerr590:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.194)
  unreachable
argok591:
  %t2270 = call ptr @rt_alloc_words(i64 8)
  %t2271 = getelementptr i64, ptr %t2270, i64 0
  store i64 %a0, ptr %t2271
  %t2272 = getelementptr i64, ptr %t2270, i64 1
  store i64 %a1, ptr %t2272
  %t2273 = getelementptr i64, ptr %t2270, i64 2
  store i64 %a2, ptr %t2273
  %t2274 = getelementptr i64, ptr %t2270, i64 3
  store i64 %a3, ptr %t2274
  %t2275 = getelementptr i64, ptr %t2270, i64 4
  store i64 %a4, ptr %t2275
  %t2276 = getelementptr i64, ptr %t2270, i64 5
  store i64 %a5, ptr %t2276
  %t2277 = getelementptr i64, ptr %t2270, i64 6
  store i64 %a6, ptr %t2277
  %t2278 = getelementptr i64, ptr %t2270, i64 7
  store i64 %a7, ptr %t2278
  %t2279 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t2270, ptr %overflow)
  %t2280 = call i64 @rt_intern(ptr @.str.sym.195)
  %t2281 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2281)
  %t2282 = and i64 %t2281, -8
  %t2283 = inttoptr i64 %t2282 to ptr
  %t2284 = load i64, ptr %t2283
  %t2285 = inttoptr i64 %t2284 to ptr
  %t2286 = musttail call fastcc i64 %t2285(i64 %t2281, i64 3, i64 %t2280, i64 %a0, i64 %t2279, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2286
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cerror"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2287 = call i64 @rt_intern(ptr @.str.sym.195)
  %t2288 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2288)
  %t2289 = and i64 %t2288, -8
  %t2290 = inttoptr i64 %t2289 to ptr
  %t2291 = load i64, ptr %t2290
  %t2292 = inttoptr i64 %t2291 to ptr
  %t2293 = musttail call fastcc i64 %t2292(i64 %t2288, i64 3, i64 %t2287, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2293
}

define fastcc i64 @"scheme.base:code:%read-error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2298 = icmp sge i64 %argc, 1
  br i1 %t2298, label %argok593, label %arityerr592
arityerr592:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.197)
  unreachable
argok593:
  %t2299 = call ptr @rt_alloc_words(i64 8)
  %t2300 = getelementptr i64, ptr %t2299, i64 0
  store i64 %a0, ptr %t2300
  %t2301 = getelementptr i64, ptr %t2299, i64 1
  store i64 %a1, ptr %t2301
  %t2302 = getelementptr i64, ptr %t2299, i64 2
  store i64 %a2, ptr %t2302
  %t2303 = getelementptr i64, ptr %t2299, i64 3
  store i64 %a3, ptr %t2303
  %t2304 = getelementptr i64, ptr %t2299, i64 4
  store i64 %a4, ptr %t2304
  %t2305 = getelementptr i64, ptr %t2299, i64 5
  store i64 %a5, ptr %t2305
  %t2306 = getelementptr i64, ptr %t2299, i64 6
  store i64 %a6, ptr %t2306
  %t2307 = getelementptr i64, ptr %t2299, i64 7
  store i64 %a7, ptr %t2307
  %t2308 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t2299, ptr %overflow)
  %t2309 = call i64 @rt_intern(ptr @.str.sym.198)
  %t2310 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2310)
  %t2311 = and i64 %t2310, -8
  %t2312 = inttoptr i64 %t2311 to ptr
  %t2313 = load i64, ptr %t2312
  %t2314 = inttoptr i64 %t2313 to ptr
  %t2315 = musttail call fastcc i64 %t2314(i64 %t2310, i64 3, i64 %t2309, i64 %a0, i64 %t2308, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2315
}

define fastcc i64 @"min-entry:$scheme.base$ccode$c%read-error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2316 = call i64 @rt_intern(ptr @.str.sym.198)
  %t2317 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2317)
  %t2318 = and i64 %t2317, -8
  %t2319 = inttoptr i64 %t2318 to ptr
  %t2320 = load i64, ptr %t2319
  %t2321 = inttoptr i64 %t2320 to ptr
  %t2322 = musttail call fastcc i64 %t2321(i64 %t2317, i64 3, i64 %t2316, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2322
}

define fastcc i64 @"scheme.base:code_636"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2327 = icmp eq i64 %argc, 0
  br i1 %t2327, label %argok595, label %arityerr594
arityerr594:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok595:
  %t2328 = call i64 @rt_trap_object()
  %t2329 = load i64, ptr @"scheme.base:raise"
  call void @rt_check_callable(i64 %t2329)
  %t2330 = and i64 %t2329, -8
  %t2331 = inttoptr i64 %t2330 to ptr
  %t2332 = load i64, ptr %t2331
  %t2333 = inttoptr i64 %t2332 to ptr
  %t2334 = musttail call fastcc i64 %t2333(i64 %t2329, i64 1, i64 %t2328, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2334
}

define fastcc i64 @"scheme.base:code_645"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2340 = icmp sge i64 %argc, 0
  br i1 %t2340, label %argok597, label %arityerr596
arityerr596:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok597:
  %t2341 = call ptr @rt_alloc_words(i64 8)
  %t2342 = getelementptr i64, ptr %t2341, i64 0
  store i64 %a0, ptr %t2342
  %t2343 = getelementptr i64, ptr %t2341, i64 1
  store i64 %a1, ptr %t2343
  %t2344 = getelementptr i64, ptr %t2341, i64 2
  store i64 %a2, ptr %t2344
  %t2345 = getelementptr i64, ptr %t2341, i64 3
  store i64 %a3, ptr %t2345
  %t2346 = getelementptr i64, ptr %t2341, i64 4
  store i64 %a4, ptr %t2346
  %t2347 = getelementptr i64, ptr %t2341, i64 5
  store i64 %a5, ptr %t2347
  %t2348 = getelementptr i64, ptr %t2341, i64 6
  store i64 %a6, ptr %t2348
  %t2349 = getelementptr i64, ptr %t2341, i64 7
  store i64 %a7, ptr %t2349
  %t2350 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t2341, ptr %overflow)
  %t2351 = and i64 %self, -8
  %t2352 = inttoptr i64 %t2351 to ptr
  %t2353 = getelementptr i64, ptr %t2352, i64 1
  %t2354 = load i64, ptr %t2353
  %t2355 = call i64 @rt_escape_live_p(i64 %t2354)
  %t2356 = icmp ne i64 %t2355, 1
  br i1 %t2356, label %then598, label %else599
then598:
  %t2357 = and i64 %self, -8
  %t2358 = inttoptr i64 %t2357 to ptr
  %t2359 = getelementptr i64, ptr %t2358, i64 2
  %t2360 = load i64, ptr %t2359
  %t2361 = load i64, ptr @"emit.internal:%unwind-to"
  %t2362 = call fastcc i64 @"emit.internal:code:%unwind-to"(i64 %t2361, i64 1, i64 %t2360, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2363 = and i64 %self, -8
  %t2364 = inttoptr i64 %t2363 to ptr
  %t2365 = getelementptr i64, ptr %t2364, i64 1
  %t2366 = load i64, ptr %t2365
  %t2367 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t2367)
  %t2368 = and i64 %t2367, -8
  %t2369 = inttoptr i64 %t2368 to ptr
  %t2370 = load i64, ptr %t2369
  %t2371 = inttoptr i64 %t2370 to ptr
  %t2372 = call i64 @rt_list_length(i64 %t2350)
  %t2373 = add i64 0, %t2372
  %t2374 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t2350, i64 8)
  %t2386 = getelementptr i64, ptr %t2374, i64 0
  %t2378 = load i64, ptr %t2386
  %t2387 = getelementptr i64, ptr %t2374, i64 1
  %t2379 = load i64, ptr %t2387
  %t2388 = getelementptr i64, ptr %t2374, i64 2
  %t2380 = load i64, ptr %t2388
  %t2389 = getelementptr i64, ptr %t2374, i64 3
  %t2381 = load i64, ptr %t2389
  %t2390 = getelementptr i64, ptr %t2374, i64 4
  %t2382 = load i64, ptr %t2390
  %t2391 = getelementptr i64, ptr %t2374, i64 5
  %t2383 = load i64, ptr %t2391
  %t2392 = getelementptr i64, ptr %t2374, i64 6
  %t2384 = load i64, ptr %t2392
  %t2393 = getelementptr i64, ptr %t2374, i64 7
  %t2385 = load i64, ptr %t2393
  %t2375 = icmp sgt i64 %t2373, 8
  %t2376 = getelementptr i64, ptr %t2374, i64 8
  %t2377 = select i1 %t2375, ptr %t2376, ptr null
  %t2394 = call fastcc i64%t2371(i64 %t2367, i64 %t2373, i64 %t2378, i64 %t2379, i64 %t2380, i64 %t2381, i64 %t2382, i64 %t2383, i64 %t2384, i64 %t2385, ptr %t2377)
  %t2395 = call i64 @rt_escape_to(i64 %t2366, i64 %t2394)
  br label %merge600
else599:
  br label %merge600
merge600:
  %t2396 = phi i64 [ %t2395, %then598 ], [ 1, %else599 ]
  %t2397 = call i64 @rt_intern(ptr @.str.sym.199)
  %t2398 = call i64 @rt_make_string(ptr @.str.lit.200, i64 39)
  %t2399 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2399)
  %t2400 = and i64 %t2399, -8
  %t2401 = inttoptr i64 %t2400 to ptr
  %t2402 = load i64, ptr %t2401
  %t2403 = inttoptr i64 %t2402 to ptr
  %t2404 = musttail call fastcc i64 %t2403(i64 %t2399, i64 2, i64 %t2397, i64 %t2398, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2404
}

define fastcc i64 @"min-entry:$scheme.base$ccode_645"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2405 = and i64 %self, -8
  %t2406 = inttoptr i64 %t2405 to ptr
  %t2407 = getelementptr i64, ptr %t2406, i64 1
  %t2408 = load i64, ptr %t2407
  %t2409 = call i64 @rt_escape_live_p(i64 %t2408)
  %t2410 = icmp ne i64 %t2409, 1
  br i1 %t2410, label %then601, label %else602
then601:
  %t2411 = and i64 %self, -8
  %t2412 = inttoptr i64 %t2411 to ptr
  %t2413 = getelementptr i64, ptr %t2412, i64 2
  %t2414 = load i64, ptr %t2413
  %t2415 = load i64, ptr @"emit.internal:%unwind-to"
  %t2416 = call fastcc i64 @"emit.internal:code:%unwind-to"(i64 %t2415, i64 1, i64 %t2414, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2417 = and i64 %self, -8
  %t2418 = inttoptr i64 %t2417 to ptr
  %t2419 = getelementptr i64, ptr %t2418, i64 1
  %t2420 = load i64, ptr %t2419
  %t2421 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t2421)
  %t2422 = and i64 %t2421, -8
  %t2423 = inttoptr i64 %t2422 to ptr
  %t2424 = load i64, ptr %t2423
  %t2425 = inttoptr i64 %t2424 to ptr
  %t2426 = call i64 @rt_list_length(i64 2)
  %t2427 = add i64 0, %t2426
  %t2428 = call ptr @rt_apply_argv(i64 0, ptr null, i64 2, i64 8)
  %t2440 = getelementptr i64, ptr %t2428, i64 0
  %t2432 = load i64, ptr %t2440
  %t2441 = getelementptr i64, ptr %t2428, i64 1
  %t2433 = load i64, ptr %t2441
  %t2442 = getelementptr i64, ptr %t2428, i64 2
  %t2434 = load i64, ptr %t2442
  %t2443 = getelementptr i64, ptr %t2428, i64 3
  %t2435 = load i64, ptr %t2443
  %t2444 = getelementptr i64, ptr %t2428, i64 4
  %t2436 = load i64, ptr %t2444
  %t2445 = getelementptr i64, ptr %t2428, i64 5
  %t2437 = load i64, ptr %t2445
  %t2446 = getelementptr i64, ptr %t2428, i64 6
  %t2438 = load i64, ptr %t2446
  %t2447 = getelementptr i64, ptr %t2428, i64 7
  %t2439 = load i64, ptr %t2447
  %t2429 = icmp sgt i64 %t2427, 8
  %t2430 = getelementptr i64, ptr %t2428, i64 8
  %t2431 = select i1 %t2429, ptr %t2430, ptr null
  %t2448 = call fastcc i64%t2425(i64 %t2421, i64 %t2427, i64 %t2432, i64 %t2433, i64 %t2434, i64 %t2435, i64 %t2436, i64 %t2437, i64 %t2438, i64 %t2439, ptr %t2431)
  %t2449 = call i64 @rt_escape_to(i64 %t2420, i64 %t2448)
  br label %merge603
else602:
  br label %merge603
merge603:
  %t2450 = phi i64 [ %t2449, %then601 ], [ 1, %else602 ]
  %t2451 = call i64 @rt_intern(ptr @.str.sym.199)
  %t2452 = call i64 @rt_make_string(ptr @.str.lit.201, i64 39)
  %t2453 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2453)
  %t2454 = and i64 %t2453, -8
  %t2455 = inttoptr i64 %t2454 to ptr
  %t2456 = load i64, ptr %t2455
  %t2457 = inttoptr i64 %t2456 to ptr
  %t2458 = musttail call fastcc i64 %t2457(i64 %t2453, i64 2, i64 %t2451, i64 %t2452, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2458
}

define fastcc i64 @"scheme.base:code_643"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2459 = icmp eq i64 %argc, 0
  br i1 %t2459, label %argok605, label %arityerr604
arityerr604:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok605:
  %t2460 = call i64 @rt_escape_frame()
  %t2461 = and i64 %self, -8
  %t2462 = inttoptr i64 %t2461 to ptr
  %t2463 = getelementptr i64, ptr %t2462, i64 2
  %t2464 = load i64, ptr %t2463
  %t2465 = call ptr @rt_alloc_words(i64 3)
  %t2466 = ptrtoint ptr %t2465 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_645" to i64), ptr %t2465
  %t2467 = getelementptr i64, ptr %t2465, i64 1
  store i64 %t2460, ptr %t2467
  %t2468 = getelementptr i64, ptr %t2465, i64 2
  store i64 %t2464, ptr %t2468
  %t2469 = or i64 %t2466, 4
  %t2470 = and i64 %self, -8
  %t2471 = inttoptr i64 %t2470 to ptr
  %t2472 = getelementptr i64, ptr %t2471, i64 1
  %t2473 = load i64, ptr %t2472
  call void @rt_check_callable(i64 %t2473)
  %t2474 = and i64 %t2473, -8
  %t2475 = inttoptr i64 %t2474 to ptr
  %t2476 = load i64, ptr %t2475
  %t2477 = inttoptr i64 %t2476 to ptr
  %t2478 = musttail call fastcc i64 %t2477(i64 %t2473, i64 1, i64 %t2469, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2478
}

define fastcc i64 @"scheme.base:code:call-with-current-continuation"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2479 = icmp eq i64 %argc, 1
  br i1 %t2479, label %argok607, label %arityerr606
arityerr606:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.203)
  unreachable
argok607:
  %t2480 = load i64, ptr @"emit.internal:*winds*"
  %t2481 = call ptr @rt_alloc_words(i64 3)
  %t2482 = ptrtoint ptr %t2481 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_643" to i64), ptr %t2481
  %t2483 = getelementptr i64, ptr %t2481, i64 1
  store i64 %a0, ptr %t2483
  %t2484 = getelementptr i64, ptr %t2481, i64 2
  store i64 %t2480, ptr %t2484
  %t2485 = or i64 %t2482, 4
  %t2486 = call i64 @rt_run_guarded(ptr @__apply0, i64 %t2485)
  %t2487 = call i64 @rt_cdr(i64 %t2486)
  ret i64 %t2487
}

define fastcc i64 @"scheme.base:code:call/cc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2492 = icmp eq i64 %argc, 1
  br i1 %t2492, label %argok609, label %arityerr608
arityerr608:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.205)
  unreachable
argok609:
  %t2493 = load i64, ptr @"scheme.base:call-with-current-continuation"
  call void @rt_check_callable(i64 %t2493)
  %t2494 = and i64 %t2493, -8
  %t2495 = inttoptr i64 %t2494 to ptr
  %t2496 = load i64, ptr %t2495
  %t2497 = inttoptr i64 %t2496 to ptr
  %t2498 = musttail call fastcc i64 %t2497(i64 %t2493, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2498
}

define fastcc i64 @"scheme.base:code_653"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2503 = icmp eq i64 %argc, 0
  br i1 %t2503, label %argok611, label %arityerr610
arityerr610:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok611:
  %t2504 = and i64 %self, -8
  %t2505 = inttoptr i64 %t2504 to ptr
  %t2506 = getelementptr i64, ptr %t2505, i64 1
  %t2507 = load i64, ptr %t2506
  %t2508 = and i64 %self, -8
  %t2509 = inttoptr i64 %t2508 to ptr
  %t2510 = getelementptr i64, ptr %t2509, i64 2
  %t2511 = load i64, ptr %t2510
  %t2512 = call i64 @rt_cons(i64 %t2507, i64 %t2511)
  %t2513 = call i64 @rt_root(i64 %t2512)
  store i64 %t2513, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code_655"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2514 = icmp eq i64 %argc, 0
  br i1 %t2514, label %argok613, label %arityerr612
arityerr612:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok613:
  %t2515 = and i64 %self, -8
  %t2516 = inttoptr i64 %t2515 to ptr
  %t2517 = getelementptr i64, ptr %t2516, i64 1
  %t2518 = load i64, ptr %t2517
  %t2519 = call i64 @rt_root(i64 %t2518)
  store i64 %t2519, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code:with-exception-handler"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2520 = icmp eq i64 %argc, 2
  br i1 %t2520, label %argok615, label %arityerr614
arityerr614:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.207)
  unreachable
argok615:
  %t2521 = load i64, ptr @"scheme.base:*handlers*"
  %t2522 = call ptr @rt_alloc_words(i64 3)
  %t2523 = ptrtoint ptr %t2522 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_653" to i64), ptr %t2522
  %t2524 = getelementptr i64, ptr %t2522, i64 1
  store i64 %a0, ptr %t2524
  %t2525 = getelementptr i64, ptr %t2522, i64 2
  store i64 %t2521, ptr %t2525
  %t2526 = or i64 %t2523, 4
  %t2527 = call ptr @rt_alloc_words(i64 2)
  %t2528 = ptrtoint ptr %t2527 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_655" to i64), ptr %t2527
  %t2529 = getelementptr i64, ptr %t2527, i64 1
  store i64 %t2521, ptr %t2529
  %t2530 = or i64 %t2528, 4
  %t2531 = load i64, ptr @"emit.internal:dynamic-wind"
  %t2532 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t2531, i64 3, i64 %t2526, i64 %a1, i64 %t2530, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2532
}

define fastcc i64 @"scheme.base:code:raise"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2537 = icmp eq i64 %argc, 1
  br i1 %t2537, label %argok617, label %arityerr616
arityerr616:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.209)
  unreachable
argok617:
  %t2538 = load i64, ptr @"scheme.base:*handlers*"
  %t2539 = call i64 @rt_null_p(i64 %t2538)
  %t2540 = icmp ne i64 %t2539, 1
  br i1 %t2540, label %then618, label %else619
then618:
  %t2541 = call i64 @rt_raise(i64 %a0)
  ret i64 %t2541
else619:
  %t2542 = load i64, ptr @"scheme.base:*handlers*"
  %t2543 = call i64 @rt_car(i64 %t2542)
  %t2544 = load i64, ptr @"scheme.base:*handlers*"
  %t2545 = load i64, ptr @"scheme.base:*handlers*"
  %t2546 = call i64 @rt_cdr(i64 %t2545)
  %t2547 = call i64 @rt_root(i64 %t2546)
  store i64 %t2547, ptr @"scheme.base:*handlers*"
  call void @rt_check_callable(i64 %t2543)
  %t2548 = and i64 %t2543, -8
  %t2549 = inttoptr i64 %t2548 to ptr
  %t2550 = load i64, ptr %t2549
  %t2551 = inttoptr i64 %t2550 to ptr
  %t2552 = call fastcc i64%t2551(i64 %t2543, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2553 = load i64, ptr @"scheme.base:*handlers*"
  %t2554 = call i64 @rt_null_p(i64 %t2553)
  %t2555 = icmp ne i64 %t2554, 1
  br i1 %t2555, label %then620, label %else621
then620:
  %t2556 = call i64 @rt_root(i64 %t2544)
  store i64 %t2556, ptr @"scheme.base:*handlers*"
  %t2557 = call i64 @rt_raise(i64 %a0)
  ret i64 %t2557
else621:
  %t2558 = call i64 @rt_make_string(ptr @.str.lit.210, i64 43)
  %t2559 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2559)
  %t2560 = and i64 %t2559, -8
  %t2561 = inttoptr i64 %t2560 to ptr
  %t2562 = load i64, ptr %t2561
  %t2563 = inttoptr i64 %t2562 to ptr
  %t2564 = musttail call fastcc i64 %t2563(i64 %t2559, i64 2, i64 %t2558, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2564
}

define fastcc i64 @"scheme.base:code_665"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2569 = icmp eq i64 %argc, 0
  br i1 %t2569, label %argok623, label %arityerr622
arityerr622:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok623:
  %t2570 = and i64 %self, -8
  %t2571 = inttoptr i64 %t2570 to ptr
  %t2572 = getelementptr i64, ptr %t2571, i64 1
  %t2573 = load i64, ptr %t2572
  %t2574 = call i64 @rt_cdr(i64 %t2573)
  %t2575 = call i64 @rt_root(i64 %t2574)
  store i64 %t2575, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code_667"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2576 = icmp eq i64 %argc, 0
  br i1 %t2576, label %argok625, label %arityerr624
arityerr624:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok625:
  %t2577 = and i64 %self, -8
  %t2578 = inttoptr i64 %t2577 to ptr
  %t2579 = getelementptr i64, ptr %t2578, i64 2
  %t2580 = load i64, ptr %t2579
  %t2581 = and i64 %self, -8
  %t2582 = inttoptr i64 %t2581 to ptr
  %t2583 = getelementptr i64, ptr %t2582, i64 1
  %t2584 = load i64, ptr %t2583
  call void @rt_check_callable(i64 %t2584)
  %t2585 = and i64 %t2584, -8
  %t2586 = inttoptr i64 %t2585 to ptr
  %t2587 = load i64, ptr %t2586
  %t2588 = inttoptr i64 %t2587 to ptr
  %t2589 = musttail call fastcc i64 %t2588(i64 %t2584, i64 1, i64 %t2580, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2589
}

define fastcc i64 @"scheme.base:code_669"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2590 = icmp eq i64 %argc, 0
  br i1 %t2590, label %argok627, label %arityerr626
arityerr626:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok627:
  %t2591 = and i64 %self, -8
  %t2592 = inttoptr i64 %t2591 to ptr
  %t2593 = getelementptr i64, ptr %t2592, i64 1
  %t2594 = load i64, ptr %t2593
  %t2595 = call i64 @rt_root(i64 %t2594)
  store i64 %t2595, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code:raise-continuable"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2596 = icmp eq i64 %argc, 1
  br i1 %t2596, label %argok629, label %arityerr628
arityerr628:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.212)
  unreachable
argok629:
  %t2597 = load i64, ptr @"scheme.base:*handlers*"
  %t2598 = call i64 @rt_null_p(i64 %t2597)
  %t2599 = icmp ne i64 %t2598, 1
  br i1 %t2599, label %then630, label %else631
then630:
  %t2600 = call i64 @rt_raise(i64 %a0)
  ret i64 %t2600
else631:
  %t2601 = load i64, ptr @"scheme.base:*handlers*"
  %t2602 = call i64 @rt_car(i64 %t2601)
  %t2603 = load i64, ptr @"scheme.base:*handlers*"
  %t2604 = call ptr @rt_alloc_words(i64 2)
  %t2605 = ptrtoint ptr %t2604 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_665" to i64), ptr %t2604
  %t2606 = getelementptr i64, ptr %t2604, i64 1
  store i64 %t2603, ptr %t2606
  %t2607 = or i64 %t2605, 4
  %t2608 = call ptr @rt_alloc_words(i64 3)
  %t2609 = ptrtoint ptr %t2608 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_667" to i64), ptr %t2608
  %t2610 = getelementptr i64, ptr %t2608, i64 1
  store i64 %t2602, ptr %t2610
  %t2611 = getelementptr i64, ptr %t2608, i64 2
  store i64 %a0, ptr %t2611
  %t2612 = or i64 %t2609, 4
  %t2613 = call ptr @rt_alloc_words(i64 2)
  %t2614 = ptrtoint ptr %t2613 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_669" to i64), ptr %t2613
  %t2615 = getelementptr i64, ptr %t2613, i64 1
  store i64 %t2603, ptr %t2615
  %t2616 = or i64 %t2614, 4
  %t2617 = load i64, ptr @"emit.internal:dynamic-wind"
  %t2618 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t2617, i64 3, i64 %t2607, i64 %t2612, i64 %t2616, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2618
}

define fastcc i64 @"scheme.base:code:features"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2623 = icmp eq i64 %argc, 0
  br i1 %t2623, label %argok633, label %arityerr632
arityerr632:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.214)
  unreachable
argok633:
  %t2624 = call i64 @rt_cons(i64 17, i64 17)
  %t2625 = call i64 @rt_intern(ptr @.str.sym.215)
  %t2626 = call i64 @rt_set_car(i64 %t2624, i64 %t2625)
  %t2627 = call i64 @rt_cons(i64 17, i64 17)
  %t2628 = call i64 @rt_intern(ptr @.str.sym.216)
  %t2629 = call i64 @rt_set_car(i64 %t2627, i64 %t2628)
  %t2630 = call i64 @rt_cons(i64 17, i64 17)
  %t2631 = call i64 @rt_intern(ptr @.str.sym.217)
  %t2632 = call i64 @rt_set_car(i64 %t2630, i64 %t2631)
  %t2633 = call i64 @rt_cons(i64 17, i64 17)
  %t2634 = call i64 @rt_intern(ptr @.str.sym.218)
  %t2635 = call i64 @rt_set_car(i64 %t2633, i64 %t2634)
  %t2636 = call i64 @rt_cons(i64 17, i64 17)
  %t2637 = call i64 @rt_intern(ptr @.str.sym.219)
  %t2638 = call i64 @rt_set_car(i64 %t2636, i64 %t2637)
  %t2639 = call i64 @rt_cons(i64 17, i64 17)
  %t2640 = call i64 @rt_intern(ptr @.str.sym.220)
  %t2641 = call i64 @rt_set_car(i64 %t2639, i64 %t2640)
  %t2642 = call i64 @rt_cons(i64 17, i64 17)
  %t2643 = call i64 @rt_intern(ptr @.str.sym.221)
  %t2644 = call i64 @rt_set_car(i64 %t2642, i64 %t2643)
  %t2645 = call i64 @rt_cons(i64 17, i64 17)
  %t2646 = call i64 @rt_intern(ptr @.str.sym.222)
  %t2647 = call i64 @rt_set_car(i64 %t2645, i64 %t2646)
  %t2648 = call i64 @rt_cons(i64 17, i64 17)
  %t2649 = call i64 @rt_intern(ptr @.str.sym.223)
  %t2650 = call i64 @rt_set_car(i64 %t2648, i64 %t2649)
  %t2651 = call i64 @rt_cons(i64 17, i64 17)
  %t2652 = call i64 @rt_intern(ptr @.str.sym.224)
  %t2653 = call i64 @rt_set_car(i64 %t2651, i64 %t2652)
  %t2654 = call i64 @rt_cons(i64 17, i64 17)
  %t2655 = call i64 @rt_intern(ptr @.str.sym.225)
  %t2656 = call i64 @rt_set_car(i64 %t2654, i64 %t2655)
  %t2657 = call i64 @rt_cons(i64 17, i64 17)
  %t2658 = call i64 @rt_intern(ptr @.str.sym.226)
  %t2659 = call i64 @rt_set_car(i64 %t2657, i64 %t2658)
  %t2660 = call i64 @rt_cons(i64 17, i64 17)
  %t2661 = call i64 @rt_intern(ptr @.str.sym.227)
  %t2662 = call i64 @rt_set_car(i64 %t2660, i64 %t2661)
  %t2663 = call i64 @rt_set_cdr(i64 %t2660, i64 2)
  %t2664 = call i64 @rt_set_cdr(i64 %t2657, i64 %t2660)
  %t2665 = call i64 @rt_set_cdr(i64 %t2654, i64 %t2657)
  %t2666 = call i64 @rt_set_cdr(i64 %t2651, i64 %t2654)
  %t2667 = call i64 @rt_set_cdr(i64 %t2648, i64 %t2651)
  %t2668 = call i64 @rt_set_cdr(i64 %t2645, i64 %t2648)
  %t2669 = call i64 @rt_set_cdr(i64 %t2642, i64 %t2645)
  %t2670 = call i64 @rt_set_cdr(i64 %t2639, i64 %t2642)
  %t2671 = call i64 @rt_set_cdr(i64 %t2636, i64 %t2639)
  %t2672 = call i64 @rt_set_cdr(i64 %t2633, i64 %t2636)
  %t2673 = call i64 @rt_set_cdr(i64 %t2630, i64 %t2633)
  %t2674 = call i64 @rt_set_cdr(i64 %t2627, i64 %t2630)
  %t2675 = call i64 @rt_set_cdr(i64 %t2624, i64 %t2627)
  %t2676 = call i64 @rt_platform_features()
  %t2677 = load i64, ptr @"scheme.base:append"
  call void @rt_check_callable(i64 %t2677)
  %t2678 = and i64 %t2677, -8
  %t2679 = inttoptr i64 %t2678 to ptr
  %t2680 = load i64, ptr %t2679
  %t2681 = inttoptr i64 %t2680 to ptr
  %t2682 = musttail call fastcc i64 %t2681(i64 %t2677, i64 2, i64 %t2624, i64 %t2676, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2682
}

define fastcc i64 @"scheme.base:code:error-object?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2687 = icmp eq i64 %argc, 1
  br i1 %t2687, label %argok635, label %arityerr634
arityerr634:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.229)
  unreachable
argok635:
  %t2688 = call i64 @rt_error_object_p(i64 %a0)
  ret i64 %t2688
}

define fastcc i64 @"scheme.base:code:error-object-message"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2693 = icmp eq i64 %argc, 1
  br i1 %t2693, label %argok637, label %arityerr636
arityerr636:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.231)
  unreachable
argok637:
  %t2694 = call i64 @rt_error_object_message(i64 %a0)
  ret i64 %t2694
}

define fastcc i64 @"scheme.base:code:error-object-irritants"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2699 = icmp eq i64 %argc, 1
  br i1 %t2699, label %argok639, label %arityerr638
arityerr638:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.233)
  unreachable
argok639:
  %t2700 = call i64 @rt_error_object_irritants(i64 %a0)
  ret i64 %t2700
}

define fastcc i64 @"scheme.base:code:read-error?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2705 = icmp eq i64 %argc, 1
  br i1 %t2705, label %argok641, label %arityerr640
arityerr640:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.235)
  unreachable
argok641:
  %t2706 = call i64 @rt_error_object_p(i64 %a0)
  %t2707 = icmp ne i64 %t2706, 1
  br i1 %t2707, label %then642, label %else643
then642:
  %t2708 = call i64 @rt_error_object_kind(i64 %a0)
  %t2709 = call i64 @rt_intern(ptr @.str.sym.198)
  %t2710 = call i64 @rt_eq_p(i64 %t2708, i64 %t2709)
  ret i64 %t2710
else643:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:file-error?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2715 = icmp eq i64 %argc, 1
  br i1 %t2715, label %argok645, label %arityerr644
arityerr644:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.237)
  unreachable
argok645:
  %t2716 = call i64 @rt_error_object_p(i64 %a0)
  %t2717 = icmp ne i64 %t2716, 1
  br i1 %t2717, label %then646, label %else647
then646:
  %t2718 = call i64 @rt_error_object_kind(i64 %a0)
  %t2719 = call i64 @rt_intern(ptr @.str.sym.238)
  %t2720 = call i64 @rt_eq_p(i64 %t2718, i64 %t2719)
  ret i64 %t2720
else647:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_694"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2725 = icmp eq i64 %argc, 1
  br i1 %t2725, label %argok649, label %arityerr648
arityerr648:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok649:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_696"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2726 = icmp eq i64 %argc, 1
  br i1 %t2726, label %argok651, label %arityerr650
arityerr650:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok651:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_698"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2727 = icmp sge i64 %argc, 0
  br i1 %t2727, label %argok653, label %arityerr652
arityerr652:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok653:
  %t2728 = call ptr @rt_alloc_words(i64 8)
  %t2729 = getelementptr i64, ptr %t2728, i64 0
  store i64 %a0, ptr %t2729
  %t2730 = getelementptr i64, ptr %t2728, i64 1
  store i64 %a1, ptr %t2730
  %t2731 = getelementptr i64, ptr %t2728, i64 2
  store i64 %a2, ptr %t2731
  %t2732 = getelementptr i64, ptr %t2728, i64 3
  store i64 %a3, ptr %t2732
  %t2733 = getelementptr i64, ptr %t2728, i64 4
  store i64 %a4, ptr %t2733
  %t2734 = getelementptr i64, ptr %t2728, i64 5
  store i64 %a5, ptr %t2734
  %t2735 = getelementptr i64, ptr %t2728, i64 6
  store i64 %a6, ptr %t2735
  %t2736 = getelementptr i64, ptr %t2728, i64 7
  store i64 %a7, ptr %t2736
  %t2737 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t2728, ptr %overflow)
  %t2738 = call i64 @rt_null_p(i64 %t2737)
  %t2739 = icmp ne i64 %t2738, 1
  br i1 %t2739, label %then654, label %else655
then654:
  %t2740 = and i64 %self, -8
  %t2741 = inttoptr i64 %t2740 to ptr
  %t2742 = getelementptr i64, ptr %t2741, i64 1
  %t2743 = load i64, ptr %t2742
  %t2744 = call i64 @rt_vector_ref(i64 %t2743, i64 0)
  ret i64 %t2744
else655:
  %t2745 = call i64 @rt_cdr(i64 %t2737)
  %t2746 = call i64 @rt_null_p(i64 %t2745)
  %t2747 = icmp ne i64 %t2746, 1
  br i1 %t2747, label %then656, label %else657
then656:
  %t2748 = and i64 %self, -8
  %t2749 = inttoptr i64 %t2748 to ptr
  %t2750 = getelementptr i64, ptr %t2749, i64 1
  %t2751 = load i64, ptr %t2750
  %t2752 = call i64 @rt_car(i64 %t2737)
  %t2753 = and i64 %self, -8
  %t2754 = inttoptr i64 %t2753 to ptr
  %t2755 = getelementptr i64, ptr %t2754, i64 2
  %t2756 = load i64, ptr %t2755
  call void @rt_check_callable(i64 %t2756)
  %t2757 = and i64 %t2756, -8
  %t2758 = inttoptr i64 %t2757 to ptr
  %t2759 = load i64, ptr %t2758
  %t2760 = inttoptr i64 %t2759 to ptr
  %t2761 = call fastcc i64%t2760(i64 %t2756, i64 1, i64 %t2752, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2762 = call i64 @rt_vector_set(i64 %t2751, i64 0, i64 %t2761)
  ret i64 %t2762
else657:
  %t2763 = and i64 %self, -8
  %t2764 = inttoptr i64 %t2763 to ptr
  %t2765 = getelementptr i64, ptr %t2764, i64 1
  %t2766 = load i64, ptr %t2765
  %t2767 = call i64 @rt_car(i64 %t2737)
  %t2768 = call i64 @rt_vector_set(i64 %t2766, i64 0, i64 %t2767)
  ret i64 %t2768
}

define fastcc i64 @"min-entry:$scheme.base$ccode_698"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2769 = call i64 @rt_null_p(i64 2)
  %t2770 = icmp ne i64 %t2769, 1
  br i1 %t2770, label %then658, label %else659
then658:
  %t2771 = and i64 %self, -8
  %t2772 = inttoptr i64 %t2771 to ptr
  %t2773 = getelementptr i64, ptr %t2772, i64 1
  %t2774 = load i64, ptr %t2773
  %t2775 = call i64 @rt_vector_ref(i64 %t2774, i64 0)
  ret i64 %t2775
else659:
  %t2776 = call i64 @rt_cdr(i64 2)
  %t2777 = call i64 @rt_null_p(i64 %t2776)
  %t2778 = icmp ne i64 %t2777, 1
  br i1 %t2778, label %then660, label %else661
then660:
  %t2779 = and i64 %self, -8
  %t2780 = inttoptr i64 %t2779 to ptr
  %t2781 = getelementptr i64, ptr %t2780, i64 1
  %t2782 = load i64, ptr %t2781
  %t2783 = call i64 @rt_car(i64 2)
  %t2784 = and i64 %self, -8
  %t2785 = inttoptr i64 %t2784 to ptr
  %t2786 = getelementptr i64, ptr %t2785, i64 2
  %t2787 = load i64, ptr %t2786
  call void @rt_check_callable(i64 %t2787)
  %t2788 = and i64 %t2787, -8
  %t2789 = inttoptr i64 %t2788 to ptr
  %t2790 = load i64, ptr %t2789
  %t2791 = inttoptr i64 %t2790 to ptr
  %t2792 = call fastcc i64%t2791(i64 %t2787, i64 1, i64 %t2783, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2793 = call i64 @rt_vector_set(i64 %t2782, i64 0, i64 %t2792)
  ret i64 %t2793
else661:
  %t2794 = and i64 %self, -8
  %t2795 = inttoptr i64 %t2794 to ptr
  %t2796 = getelementptr i64, ptr %t2795, i64 1
  %t2797 = load i64, ptr %t2796
  %t2798 = call i64 @rt_car(i64 2)
  %t2799 = call i64 @rt_vector_set(i64 %t2797, i64 0, i64 %t2798)
  ret i64 %t2799
}

define fastcc i64 @"scheme.base:code:make-parameter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2800 = icmp sge i64 %argc, 1
  br i1 %t2800, label %argok663, label %arityerr662
arityerr662:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.240)
  unreachable
argok663:
  %t2801 = call ptr @rt_alloc_words(i64 8)
  %t2802 = getelementptr i64, ptr %t2801, i64 0
  store i64 %a0, ptr %t2802
  %t2803 = getelementptr i64, ptr %t2801, i64 1
  store i64 %a1, ptr %t2803
  %t2804 = getelementptr i64, ptr %t2801, i64 2
  store i64 %a2, ptr %t2804
  %t2805 = getelementptr i64, ptr %t2801, i64 3
  store i64 %a3, ptr %t2805
  %t2806 = getelementptr i64, ptr %t2801, i64 4
  store i64 %a4, ptr %t2806
  %t2807 = getelementptr i64, ptr %t2801, i64 5
  store i64 %a5, ptr %t2807
  %t2808 = getelementptr i64, ptr %t2801, i64 6
  store i64 %a6, ptr %t2808
  %t2809 = getelementptr i64, ptr %t2801, i64 7
  store i64 %a7, ptr %t2809
  %t2810 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t2801, ptr %overflow)
  %t2811 = call i64 @rt_null_p(i64 %t2810)
  %t2812 = icmp ne i64 %t2811, 1
  br i1 %t2812, label %then664, label %else665
then664:
  %t2813 = call ptr @rt_alloc_words(i64 1)
  %t2814 = ptrtoint ptr %t2813 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_694" to i64), ptr %t2813
  %t2815 = or i64 %t2814, 4
  br label %merge666
else665:
  %t2816 = call i64 @rt_car(i64 %t2810)
  br label %merge666
merge666:
  %t2817 = phi i64 [ %t2815, %then664 ], [ %t2816, %else665 ]
  %t2818 = call i64 @rt_make_vector(i64 8, i64 0)
  %t2819 = call i64 @rt_null_p(i64 %t2810)
  %t2820 = icmp ne i64 %t2819, 1
  br i1 %t2820, label %then667, label %else668
then667:
  %t2821 = call ptr @rt_alloc_words(i64 1)
  %t2822 = ptrtoint ptr %t2821 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_696" to i64), ptr %t2821
  %t2823 = or i64 %t2822, 4
  br label %merge669
else668:
  %t2824 = call i64 @rt_car(i64 %t2810)
  br label %merge669
merge669:
  %t2825 = phi i64 [ %t2823, %then667 ], [ %t2824, %else668 ]
  call void @rt_check_callable(i64 %t2825)
  %t2826 = and i64 %t2825, -8
  %t2827 = inttoptr i64 %t2826 to ptr
  %t2828 = load i64, ptr %t2827
  %t2829 = inttoptr i64 %t2828 to ptr
  %t2830 = call fastcc i64%t2829(i64 %t2825, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2831 = call i64 @rt_vector_set(i64 %t2818, i64 0, i64 %t2830)
  %t2832 = call ptr @rt_alloc_words(i64 3)
  %t2833 = ptrtoint ptr %t2832 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_698" to i64), ptr %t2832
  %t2834 = getelementptr i64, ptr %t2832, i64 1
  store i64 %t2818, ptr %t2834
  %t2835 = getelementptr i64, ptr %t2832, i64 2
  store i64 %t2817, ptr %t2835
  %t2836 = or i64 %t2833, 4
  ret i64 %t2836
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmake-parameter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2837 = call i64 @rt_null_p(i64 2)
  %t2838 = icmp ne i64 %t2837, 1
  br i1 %t2838, label %then670, label %else671
then670:
  %t2839 = call ptr @rt_alloc_words(i64 1)
  %t2840 = ptrtoint ptr %t2839 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_694" to i64), ptr %t2839
  %t2841 = or i64 %t2840, 4
  br label %merge672
else671:
  %t2842 = call i64 @rt_car(i64 2)
  br label %merge672
merge672:
  %t2843 = phi i64 [ %t2841, %then670 ], [ %t2842, %else671 ]
  %t2844 = call i64 @rt_make_vector(i64 8, i64 0)
  %t2845 = call i64 @rt_null_p(i64 2)
  %t2846 = icmp ne i64 %t2845, 1
  br i1 %t2846, label %then673, label %else674
then673:
  %t2847 = call ptr @rt_alloc_words(i64 1)
  %t2848 = ptrtoint ptr %t2847 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_696" to i64), ptr %t2847
  %t2849 = or i64 %t2848, 4
  br label %merge675
else674:
  %t2850 = call i64 @rt_car(i64 2)
  br label %merge675
merge675:
  %t2851 = phi i64 [ %t2849, %then673 ], [ %t2850, %else674 ]
  call void @rt_check_callable(i64 %t2851)
  %t2852 = and i64 %t2851, -8
  %t2853 = inttoptr i64 %t2852 to ptr
  %t2854 = load i64, ptr %t2853
  %t2855 = inttoptr i64 %t2854 to ptr
  %t2856 = call fastcc i64%t2855(i64 %t2851, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2857 = call i64 @rt_vector_set(i64 %t2844, i64 0, i64 %t2856)
  %t2858 = call ptr @rt_alloc_words(i64 3)
  %t2859 = ptrtoint ptr %t2858 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_698" to i64), ptr %t2858
  %t2860 = getelementptr i64, ptr %t2858, i64 1
  store i64 %t2844, ptr %t2860
  %t2861 = getelementptr i64, ptr %t2858, i64 2
  store i64 %t2843, ptr %t2861
  %t2862 = or i64 %t2859, 4
  ret i64 %t2862
}

define fastcc i64 @"scheme.base:code_710"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2867 = icmp eq i64 %argc, 1
  br i1 %t2867, label %argok677, label %arityerr676
arityerr676:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok677:
  call void @rt_check_callable(i64 %a0)
  %t2868 = and i64 %a0, -8
  %t2869 = inttoptr i64 %t2868 to ptr
  %t2870 = load i64, ptr %t2869
  %t2871 = inttoptr i64 %t2870 to ptr
  %t2872 = musttail call fastcc i64 %t2871(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2872
}

define fastcc i64 @"scheme.base:code_714"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2873 = icmp eq i64 %argc, 2
  br i1 %t2873, label %argok679, label %arityerr678
arityerr678:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok679:
  call void @rt_check_callable(i64 %a0)
  %t2874 = and i64 %a0, -8
  %t2875 = inttoptr i64 %t2874 to ptr
  %t2876 = load i64, ptr %t2875
  %t2877 = inttoptr i64 %t2876 to ptr
  %t2878 = musttail call fastcc i64 %t2877(i64 %a0, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2878
}

define fastcc i64 @"scheme.base:code_712"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2879 = icmp eq i64 %argc, 0
  br i1 %t2879, label %argok681, label %arityerr680
arityerr680:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok681:
  %t2880 = call ptr @rt_alloc_words(i64 1)
  %t2881 = ptrtoint ptr %t2880 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_714" to i64), ptr %t2880
  %t2882 = or i64 %t2881, 4
  %t2883 = and i64 %self, -8
  %t2884 = inttoptr i64 %t2883 to ptr
  %t2885 = getelementptr i64, ptr %t2884, i64 1
  %t2886 = load i64, ptr %t2885
  %t2887 = and i64 %self, -8
  %t2888 = inttoptr i64 %t2887 to ptr
  %t2889 = getelementptr i64, ptr %t2888, i64 2
  %t2890 = load i64, ptr %t2889
  %t2891 = load i64, ptr @"scheme.base:for-each"
  call void @rt_check_callable(i64 %t2891)
  %t2892 = and i64 %t2891, -8
  %t2893 = inttoptr i64 %t2892 to ptr
  %t2894 = load i64, ptr %t2893
  %t2895 = inttoptr i64 %t2894 to ptr
  %t2896 = musttail call fastcc i64 %t2895(i64 %t2891, i64 3, i64 %t2882, i64 %t2886, i64 %t2890, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2896
}

define fastcc i64 @"scheme.base:code_718"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2897 = icmp eq i64 %argc, 2
  br i1 %t2897, label %argok683, label %arityerr682
arityerr682:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok683:
  call void @rt_check_callable(i64 %a0)
  %t2898 = and i64 %a0, -8
  %t2899 = inttoptr i64 %t2898 to ptr
  %t2900 = load i64, ptr %t2899
  %t2901 = inttoptr i64 %t2900 to ptr
  %t2902 = musttail call fastcc i64 %t2901(i64 %a0, i64 2, i64 %a1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2902
}

define fastcc i64 @"scheme.base:code_716"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2903 = icmp eq i64 %argc, 0
  br i1 %t2903, label %argok685, label %arityerr684
arityerr684:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok685:
  %t2904 = call ptr @rt_alloc_words(i64 1)
  %t2905 = ptrtoint ptr %t2904 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_718" to i64), ptr %t2904
  %t2906 = or i64 %t2905, 4
  %t2907 = and i64 %self, -8
  %t2908 = inttoptr i64 %t2907 to ptr
  %t2909 = getelementptr i64, ptr %t2908, i64 1
  %t2910 = load i64, ptr %t2909
  %t2911 = and i64 %self, -8
  %t2912 = inttoptr i64 %t2911 to ptr
  %t2913 = getelementptr i64, ptr %t2912, i64 2
  %t2914 = load i64, ptr %t2913
  %t2915 = load i64, ptr @"scheme.base:for-each"
  call void @rt_check_callable(i64 %t2915)
  %t2916 = and i64 %t2915, -8
  %t2917 = inttoptr i64 %t2916 to ptr
  %t2918 = load i64, ptr %t2917
  %t2919 = inttoptr i64 %t2918 to ptr
  %t2920 = musttail call fastcc i64 %t2919(i64 %t2915, i64 3, i64 %t2906, i64 %t2910, i64 %t2914, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2920
}

define fastcc i64 @"scheme.base:code:with-parameters"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2921 = icmp eq i64 %argc, 3
  br i1 %t2921, label %argok687, label %arityerr686
arityerr686:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.242)
  unreachable
argok687:
  %t2922 = call ptr @rt_alloc_words(i64 1)
  %t2923 = ptrtoint ptr %t2922 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_710" to i64), ptr %t2922
  %t2924 = or i64 %t2923, 4
  %t2925 = load i64, ptr @"scheme.base:map"
  call void @rt_check_callable(i64 %t2925)
  %t2926 = and i64 %t2925, -8
  %t2927 = inttoptr i64 %t2926 to ptr
  %t2928 = load i64, ptr %t2927
  %t2929 = inttoptr i64 %t2928 to ptr
  %t2930 = call fastcc i64%t2929(i64 %t2925, i64 2, i64 %t2924, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2931 = call ptr @rt_alloc_words(i64 3)
  %t2932 = ptrtoint ptr %t2931 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_712" to i64), ptr %t2931
  %t2933 = getelementptr i64, ptr %t2931, i64 1
  store i64 %a0, ptr %t2933
  %t2934 = getelementptr i64, ptr %t2931, i64 2
  store i64 %a1, ptr %t2934
  %t2935 = or i64 %t2932, 4
  %t2936 = call ptr @rt_alloc_words(i64 3)
  %t2937 = ptrtoint ptr %t2936 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_716" to i64), ptr %t2936
  %t2938 = getelementptr i64, ptr %t2936, i64 1
  store i64 %a0, ptr %t2938
  %t2939 = getelementptr i64, ptr %t2936, i64 2
  store i64 %t2930, ptr %t2939
  %t2940 = or i64 %t2937, 4
  %t2941 = load i64, ptr @"emit.internal:dynamic-wind"
  %t2942 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t2941, i64 3, i64 %t2935, i64 %a2, i64 %t2940, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2942
}

define fastcc i64 @"scheme.base:code_726"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2947 = icmp eq i64 %argc, 2
  br i1 %t2947, label %argok689, label %arityerr688
arityerr688:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.244)
  unreachable
argok689:
  %t2948 = call i64 @rt_null_p(i64 %a0)
  %t2949 = icmp ne i64 %t2948, 1
  br i1 %t2949, label %then690, label %else691
then690:
  %t2950 = and i64 %self, -8
  %t2951 = inttoptr i64 %t2950 to ptr
  %t2952 = getelementptr i64, ptr %t2951, i64 1
  %t2953 = load i64, ptr %t2952
  ret i64 %t2953
else691:
  %t2954 = and i64 %self, -8
  %t2955 = inttoptr i64 %t2954 to ptr
  %t2956 = getelementptr i64, ptr %t2955, i64 1
  %t2957 = load i64, ptr %t2956
  %t2958 = call i64 @rt_car(i64 %a0)
  %t2959 = call i64 @rt_vector_set(i64 %t2957, i64 %a1, i64 %t2958)
  %t2960 = call i64 @rt_cdr(i64 %a0)
  %t2961 = or i64 %a1, 8
  %t2962 = and i64 %t2961, 7
  %t2963 = icmp eq i64 %t2962, 0
  br i1 %t2963, label %fixfast692, label %fixslow693
fixfast692:
  %t2964 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t2965 = extractvalue {i64, i1} %t2964, 0
  %t2966 = extractvalue {i64, i1} %t2964, 1
  br i1 %t2966, label %fixslow693, label %fixmerge694
fixslow693:
  %t2967 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge694
fixmerge694:
  %t2968 = phi i64 [ %t2965, %fixfast692 ], [ %t2967, %fixslow693 ]
  %t2969 = musttail call fastcc i64 @"scheme.base:code_726"(i64 %self, i64 2, i64 %t2960, i64 %t2968, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2969
}

define fastcc i64 @"scheme.base:code:list->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2970 = icmp eq i64 %argc, 1
  br i1 %t2970, label %argok696, label %arityerr695
arityerr695:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.246)
  unreachable
argok696:
  %t2971 = load i64, ptr @"scheme.base:length"
  call void @rt_check_callable(i64 %t2971)
  %t2972 = and i64 %t2971, -8
  %t2973 = inttoptr i64 %t2972 to ptr
  %t2974 = load i64, ptr %t2973
  %t2975 = inttoptr i64 %t2974 to ptr
  %t2976 = call fastcc i64%t2975(i64 %t2971, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2977 = call i64 @rt_make_vector(i64 %t2976, i64 0)
  %t2978 = call ptr @rt_alloc_words(i64 3)
  %t2979 = ptrtoint ptr %t2978 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_726" to i64), ptr %t2978
  %t2980 = or i64 %t2979, 4
  %t2981 = getelementptr i64, ptr %t2978, i64 1
  store i64 %t2977, ptr %t2981
  %t2982 = getelementptr i64, ptr %t2978, i64 2
  store i64 %t2980, ptr %t2982
  %t2983 = musttail call fastcc i64 @"scheme.base:code_726"(i64 %t2980, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2983
}

define fastcc i64 @"scheme.base:code:vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2988 = icmp sge i64 %argc, 0
  br i1 %t2988, label %argok698, label %arityerr697
arityerr697:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.248)
  unreachable
argok698:
  %t2989 = call ptr @rt_alloc_words(i64 8)
  %t2990 = getelementptr i64, ptr %t2989, i64 0
  store i64 %a0, ptr %t2990
  %t2991 = getelementptr i64, ptr %t2989, i64 1
  store i64 %a1, ptr %t2991
  %t2992 = getelementptr i64, ptr %t2989, i64 2
  store i64 %a2, ptr %t2992
  %t2993 = getelementptr i64, ptr %t2989, i64 3
  store i64 %a3, ptr %t2993
  %t2994 = getelementptr i64, ptr %t2989, i64 4
  store i64 %a4, ptr %t2994
  %t2995 = getelementptr i64, ptr %t2989, i64 5
  store i64 %a5, ptr %t2995
  %t2996 = getelementptr i64, ptr %t2989, i64 6
  store i64 %a6, ptr %t2996
  %t2997 = getelementptr i64, ptr %t2989, i64 7
  store i64 %a7, ptr %t2997
  %t2998 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t2989, ptr %overflow)
  %t2999 = load i64, ptr @"scheme.base:list->vector"
  call void @rt_check_callable(i64 %t2999)
  %t3000 = and i64 %t2999, -8
  %t3001 = inttoptr i64 %t3000 to ptr
  %t3002 = load i64, ptr %t3001
  %t3003 = inttoptr i64 %t3002 to ptr
  %t3004 = musttail call fastcc i64 %t3003(i64 %t2999, i64 1, i64 %t2998, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3004
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3005 = load i64, ptr @"scheme.base:list->vector"
  call void @rt_check_callable(i64 %t3005)
  %t3006 = and i64 %t3005, -8
  %t3007 = inttoptr i64 %t3006 to ptr
  %t3008 = load i64, ptr %t3007
  %t3009 = inttoptr i64 %t3008 to ptr
  %t3010 = musttail call fastcc i64 %t3009(i64 %t3005, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3010
}

define fastcc i64 @"scheme.base:code:bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3015 = icmp sge i64 %argc, 0
  br i1 %t3015, label %argok700, label %arityerr699
arityerr699:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.250)
  unreachable
argok700:
  %t3016 = call ptr @rt_alloc_words(i64 8)
  %t3017 = getelementptr i64, ptr %t3016, i64 0
  store i64 %a0, ptr %t3017
  %t3018 = getelementptr i64, ptr %t3016, i64 1
  store i64 %a1, ptr %t3018
  %t3019 = getelementptr i64, ptr %t3016, i64 2
  store i64 %a2, ptr %t3019
  %t3020 = getelementptr i64, ptr %t3016, i64 3
  store i64 %a3, ptr %t3020
  %t3021 = getelementptr i64, ptr %t3016, i64 4
  store i64 %a4, ptr %t3021
  %t3022 = getelementptr i64, ptr %t3016, i64 5
  store i64 %a5, ptr %t3022
  %t3023 = getelementptr i64, ptr %t3016, i64 6
  store i64 %a6, ptr %t3023
  %t3024 = getelementptr i64, ptr %t3016, i64 7
  store i64 %a7, ptr %t3024
  %t3025 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t3016, ptr %overflow)
  %t3026 = load i64, ptr @"emit.internal:list->bytevector"
  %t3027 = musttail call fastcc i64 @"emit.internal:code:list->bytevector"(i64 %t3026, i64 1, i64 %t3025, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3027
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3028 = load i64, ptr @"emit.internal:list->bytevector"
  %t3029 = musttail call fastcc i64 @"emit.internal:code:list->bytevector"(i64 %t3028, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3029
}

define fastcc i64 @"scheme.base:code:rng-start"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3034 = icmp eq i64 %argc, 1
  br i1 %t3034, label %argok702, label %arityerr701
arityerr701:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.252)
  unreachable
argok702:
  %t3035 = call i64 @rt_pair_p(i64 %a0)
  %t3036 = icmp ne i64 %t3035, 1
  br i1 %t3036, label %then703, label %else704
then703:
  %t3037 = call i64 @rt_car(i64 %a0)
  ret i64 %t3037
else704:
  ret i64 0
}

define fastcc i64 @"scheme.base:code:rng-end"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3042 = icmp eq i64 %argc, 2
  br i1 %t3042, label %argok706, label %arityerr705
arityerr705:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.254)
  unreachable
argok706:
  %t3043 = call i64 @rt_pair_p(i64 %a0)
  %t3044 = icmp ne i64 %t3043, 1
  br i1 %t3044, label %then707, label %else708
then707:
  %t3045 = call i64 @rt_cdr(i64 %a0)
  %t3046 = call i64 @rt_pair_p(i64 %t3045)
  br label %merge709
else708:
  br label %merge709
merge709:
  %t3047 = phi i64 [ %t3046, %then707 ], [ 1, %else708 ]
  %t3048 = icmp ne i64 %t3047, 1
  br i1 %t3048, label %then710, label %else711
then710:
  %t3049 = call i64 @rt_cdr(i64 %a0)
  %t3050 = call i64 @rt_car(i64 %t3049)
  ret i64 %t3050
else711:
  ret i64 %a1
}

define fastcc i64 @"scheme.base:code:rng-check"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3055 = icmp eq i64 %argc, 4
  br i1 %t3055, label %argok713, label %arityerr712
arityerr712:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.256)
  unreachable
argok713:
  %t3056 = or i64 0, %a1
  %t3057 = and i64 %t3056, 7
  %t3058 = icmp eq i64 %t3057, 0
  br i1 %t3058, label %fixfast714, label %fixslow715
fixfast714:
  %t3059 = icmp slt i64 0, %a1
  %t3060 = select i1 %t3059, i64 257, i64 1
  br label %fixmerge716
fixslow715:
  %t3061 = call i64 @rt_lt(i64 0, i64 %a1)
  br label %fixmerge716
fixmerge716:
  %t3062 = phi i64 [ %t3060, %fixfast714 ], [ %t3061, %fixslow715 ]
  %t3063 = icmp ne i64 %t3062, 1
  br i1 %t3063, label %then717, label %else718
then717:
  br label %merge719
else718:
  %t3064 = or i64 0, %a1
  %t3065 = and i64 %t3064, 7
  %t3066 = icmp eq i64 %t3065, 0
  br i1 %t3066, label %fixfast720, label %fixslow721
fixfast720:
  %t3067 = icmp eq i64 0, %a1
  %t3068 = select i1 %t3067, i64 257, i64 1
  br label %fixmerge722
fixslow721:
  %t3069 = call i64 @rt_num_eq(i64 0, i64 %a1)
  br label %fixmerge722
fixmerge722:
  %t3070 = phi i64 [ %t3068, %fixfast720 ], [ %t3069, %fixslow721 ]
  br label %merge719
merge719:
  %t3071 = phi i64 [ 257, %then717 ], [ %t3070, %fixmerge722 ]
  %t3072 = icmp ne i64 %t3071, 1
  br i1 %t3072, label %then723, label %else724
then723:
  %t3073 = or i64 %a1, %a2
  %t3074 = and i64 %t3073, 7
  %t3075 = icmp eq i64 %t3074, 0
  br i1 %t3075, label %fixfast726, label %fixslow727
fixfast726:
  %t3076 = icmp slt i64 %a1, %a2
  %t3077 = select i1 %t3076, i64 257, i64 1
  br label %fixmerge728
fixslow727:
  %t3078 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge728
fixmerge728:
  %t3079 = phi i64 [ %t3077, %fixfast726 ], [ %t3078, %fixslow727 ]
  %t3080 = icmp ne i64 %t3079, 1
  br i1 %t3080, label %then729, label %else730
then729:
  br label %merge731
else730:
  %t3081 = or i64 %a1, %a2
  %t3082 = and i64 %t3081, 7
  %t3083 = icmp eq i64 %t3082, 0
  br i1 %t3083, label %fixfast732, label %fixslow733
fixfast732:
  %t3084 = icmp eq i64 %a1, %a2
  %t3085 = select i1 %t3084, i64 257, i64 1
  br label %fixmerge734
fixslow733:
  %t3086 = call i64 @rt_num_eq(i64 %a1, i64 %a2)
  br label %fixmerge734
fixmerge734:
  %t3087 = phi i64 [ %t3085, %fixfast732 ], [ %t3086, %fixslow733 ]
  br label %merge731
merge731:
  %t3088 = phi i64 [ 257, %then729 ], [ %t3087, %fixmerge734 ]
  %t3089 = icmp ne i64 %t3088, 1
  br i1 %t3089, label %then735, label %else736
then735:
  %t3090 = or i64 %a2, %a3
  %t3091 = and i64 %t3090, 7
  %t3092 = icmp eq i64 %t3091, 0
  br i1 %t3092, label %fixfast738, label %fixslow739
fixfast738:
  %t3093 = icmp slt i64 %a2, %a3
  %t3094 = select i1 %t3093, i64 257, i64 1
  br label %fixmerge740
fixslow739:
  %t3095 = call i64 @rt_lt(i64 %a2, i64 %a3)
  br label %fixmerge740
fixmerge740:
  %t3096 = phi i64 [ %t3094, %fixfast738 ], [ %t3095, %fixslow739 ]
  %t3097 = icmp ne i64 %t3096, 1
  br i1 %t3097, label %then741, label %else742
then741:
  br label %merge743
else742:
  %t3098 = or i64 %a2, %a3
  %t3099 = and i64 %t3098, 7
  %t3100 = icmp eq i64 %t3099, 0
  br i1 %t3100, label %fixfast744, label %fixslow745
fixfast744:
  %t3101 = icmp eq i64 %a2, %a3
  %t3102 = select i1 %t3101, i64 257, i64 1
  br label %fixmerge746
fixslow745:
  %t3103 = call i64 @rt_num_eq(i64 %a2, i64 %a3)
  br label %fixmerge746
fixmerge746:
  %t3104 = phi i64 [ %t3102, %fixfast744 ], [ %t3103, %fixslow745 ]
  br label %merge743
merge743:
  %t3105 = phi i64 [ 257, %then741 ], [ %t3104, %fixmerge746 ]
  br label %merge737
else736:
  br label %merge737
merge737:
  %t3106 = phi i64 [ %t3105, %merge743 ], [ 1, %else736 ]
  br label %merge725
else724:
  br label %merge725
merge725:
  %t3107 = phi i64 [ %t3106, %merge737 ], [ 1, %else724 ]
  %t3108 = icmp ne i64 %t3107, 1
  br i1 %t3108, label %then747, label %else748
then747:
  ret i64 257
else748:
  %t3109 = call i64 @rt_make_string(ptr @.str.lit.257, i64 19)
  %t3110 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t3110)
  %t3111 = and i64 %t3110, -8
  %t3112 = inttoptr i64 %t3111 to ptr
  %t3113 = load i64, ptr %t3112
  %t3114 = inttoptr i64 %t3113 to ptr
  %t3115 = musttail call fastcc i64 %t3114(i64 %t3110, i64 5, i64 %t3109, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3115
}

define fastcc i64 @"scheme.base:code:assv"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3120 = icmp eq i64 %argc, 2
  br i1 %t3120, label %argok750, label %arityerr749
arityerr749:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.259)
  unreachable
argok750:
  %t3121 = call i64 @rt_null_p(i64 %a1)
  %t3122 = icmp ne i64 %t3121, 1
  br i1 %t3122, label %then751, label %else752
then751:
  ret i64 1
else752:
  %t3123 = call i64 @rt_car(i64 %a1)
  %t3124 = call i64 @rt_car(i64 %t3123)
  %t3125 = call i64 @rt_eqv_p(i64 %a0, i64 %t3124)
  %t3126 = icmp ne i64 %t3125, 1
  br i1 %t3126, label %then753, label %else754
then753:
  %t3127 = call i64 @rt_car(i64 %a1)
  ret i64 %t3127
else754:
  %t3128 = call i64 @rt_cdr(i64 %a1)
  %t3129 = load i64, ptr @"scheme.base:assv"
  call void @rt_check_callable(i64 %t3129)
  %t3130 = and i64 %t3129, -8
  %t3131 = inttoptr i64 %t3130 to ptr
  %t3132 = load i64, ptr %t3131
  %t3133 = inttoptr i64 %t3132 to ptr
  %t3134 = musttail call fastcc i64 %t3133(i64 %t3129, i64 2, i64 %a0, i64 %t3128, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3134
}

define fastcc i64 @"scheme.base:code_760"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3139 = icmp eq i64 %argc, 2
  br i1 %t3139, label %argok756, label %arityerr755
arityerr755:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.261)
  unreachable
argok756:
  %t3140 = call i64 @rt_pair_p(i64 %a1)
  %t3141 = icmp ne i64 %t3140, 1
  br i1 %t3141, label %then757, label %else758
then757:
  %t3142 = call i64 @rt_car(i64 %a1)
  %t3143 = call i64 @rt_cdr(i64 %a1)
  %t3144 = call i64 @rt_cons(i64 %t3142, i64 %t3143)
  %t3145 = call i64 @rt_set_cdr(i64 %a0, i64 %t3144)
  %t3146 = call i64 @rt_cdr(i64 %a1)
  %t3147 = musttail call fastcc i64 @"scheme.base:code_760"(i64 %self, i64 2, i64 %t3144, i64 %t3146, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3147
else758:
  %t3148 = and i64 %self, -8
  %t3149 = inttoptr i64 %t3148 to ptr
  %t3150 = getelementptr i64, ptr %t3149, i64 2
  %t3151 = load i64, ptr %t3150
  ret i64 %t3151
}

define fastcc i64 @"scheme.base:code:list-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3152 = icmp eq i64 %argc, 1
  br i1 %t3152, label %argok760, label %arityerr759
arityerr759:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.263)
  unreachable
argok760:
  %t3153 = call i64 @rt_pair_p(i64 %a0)
  %t3154 = icmp ne i64 %t3153, 1
  br i1 %t3154, label %then761, label %else762
then761:
  %t3155 = call i64 @rt_car(i64 %a0)
  %t3156 = call i64 @rt_cdr(i64 %a0)
  %t3157 = call i64 @rt_cons(i64 %t3155, i64 %t3156)
  %t3158 = call ptr @rt_alloc_words(i64 3)
  %t3159 = ptrtoint ptr %t3158 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_760" to i64), ptr %t3158
  %t3160 = or i64 %t3159, 4
  %t3161 = getelementptr i64, ptr %t3158, i64 1
  store i64 %t3160, ptr %t3161
  %t3162 = getelementptr i64, ptr %t3158, i64 2
  store i64 %t3157, ptr %t3162
  %t3163 = call i64 @rt_cdr(i64 %a0)
  %t3164 = musttail call fastcc i64 @"scheme.base:code_760"(i64 %t3160, i64 2, i64 %t3157, i64 %t3163, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3164
else762:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:boolean=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3169 = icmp sge i64 %argc, 2
  br i1 %t3169, label %argok764, label %arityerr763
arityerr763:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.265)
  unreachable
argok764:
  %t3170 = call ptr @rt_alloc_words(i64 8)
  %t3171 = getelementptr i64, ptr %t3170, i64 0
  store i64 %a0, ptr %t3171
  %t3172 = getelementptr i64, ptr %t3170, i64 1
  store i64 %a1, ptr %t3172
  %t3173 = getelementptr i64, ptr %t3170, i64 2
  store i64 %a2, ptr %t3173
  %t3174 = getelementptr i64, ptr %t3170, i64 3
  store i64 %a3, ptr %t3174
  %t3175 = getelementptr i64, ptr %t3170, i64 4
  store i64 %a4, ptr %t3175
  %t3176 = getelementptr i64, ptr %t3170, i64 5
  store i64 %a5, ptr %t3176
  %t3177 = getelementptr i64, ptr %t3170, i64 6
  store i64 %a6, ptr %t3177
  %t3178 = getelementptr i64, ptr %t3170, i64 7
  store i64 %a7, ptr %t3178
  %t3179 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t3170, ptr %overflow)
  %t3180 = call i64 @rt_cons(i64 %a1, i64 %t3179)
  %t3181 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3181)
  %t3182 = and i64 %t3181, -8
  %t3183 = inttoptr i64 %t3182 to ptr
  %t3184 = load i64, ptr %t3183
  %t3185 = inttoptr i64 %t3184 to ptr
  %t3186 = musttail call fastcc i64 %t3185(i64 %t3181, i64 2, i64 %a0, i64 %t3180, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3186
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cboolean=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3187 = call i64 @rt_cons(i64 %a1, i64 2)
  %t3188 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3188)
  %t3189 = and i64 %t3188, -8
  %t3190 = inttoptr i64 %t3189 to ptr
  %t3191 = load i64, ptr %t3190
  %t3192 = inttoptr i64 %t3191 to ptr
  %t3193 = musttail call fastcc i64 %t3192(i64 %t3188, i64 2, i64 %a0, i64 %t3187, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3193
}

define fastcc i64 @"scheme.base:code:symbol=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3198 = icmp sge i64 %argc, 2
  br i1 %t3198, label %argok766, label %arityerr765
arityerr765:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.267)
  unreachable
argok766:
  %t3199 = call ptr @rt_alloc_words(i64 8)
  %t3200 = getelementptr i64, ptr %t3199, i64 0
  store i64 %a0, ptr %t3200
  %t3201 = getelementptr i64, ptr %t3199, i64 1
  store i64 %a1, ptr %t3201
  %t3202 = getelementptr i64, ptr %t3199, i64 2
  store i64 %a2, ptr %t3202
  %t3203 = getelementptr i64, ptr %t3199, i64 3
  store i64 %a3, ptr %t3203
  %t3204 = getelementptr i64, ptr %t3199, i64 4
  store i64 %a4, ptr %t3204
  %t3205 = getelementptr i64, ptr %t3199, i64 5
  store i64 %a5, ptr %t3205
  %t3206 = getelementptr i64, ptr %t3199, i64 6
  store i64 %a6, ptr %t3206
  %t3207 = getelementptr i64, ptr %t3199, i64 7
  store i64 %a7, ptr %t3207
  %t3208 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t3199, ptr %overflow)
  %t3209 = call i64 @rt_cons(i64 %a1, i64 %t3208)
  %t3210 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3210)
  %t3211 = and i64 %t3210, -8
  %t3212 = inttoptr i64 %t3211 to ptr
  %t3213 = load i64, ptr %t3212
  %t3214 = inttoptr i64 %t3213 to ptr
  %t3215 = musttail call fastcc i64 %t3214(i64 %t3210, i64 2, i64 %a0, i64 %t3209, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3215
}

define fastcc i64 @"min-entry:$scheme.base$ccode$csymbol=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3216 = call i64 @rt_cons(i64 %a1, i64 2)
  %t3217 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3217)
  %t3218 = and i64 %t3217, -8
  %t3219 = inttoptr i64 %t3218 to ptr
  %t3220 = load i64, ptr %t3219
  %t3221 = inttoptr i64 %t3220 to ptr
  %t3222 = musttail call fastcc i64 %t3221(i64 %t3217, i64 2, i64 %a0, i64 %t3216, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3222
}

define fastcc i64 @"scheme.base:code:eqv-chain?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3227 = icmp eq i64 %argc, 2
  br i1 %t3227, label %argok768, label %arityerr767
arityerr767:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.269)
  unreachable
argok768:
  %t3228 = call i64 @rt_null_p(i64 %a1)
  %t3229 = icmp ne i64 %t3228, 1
  br i1 %t3229, label %then769, label %else770
then769:
  ret i64 257
else770:
  %t3230 = call i64 @rt_car(i64 %a1)
  %t3231 = call i64 @rt_eqv_p(i64 %a0, i64 %t3230)
  %t3232 = icmp ne i64 %t3231, 1
  br i1 %t3232, label %then771, label %else772
then771:
  %t3233 = call i64 @rt_car(i64 %a1)
  %t3234 = call i64 @rt_cdr(i64 %a1)
  %t3235 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3235)
  %t3236 = and i64 %t3235, -8
  %t3237 = inttoptr i64 %t3236 to ptr
  %t3238 = load i64, ptr %t3237
  %t3239 = inttoptr i64 %t3238 to ptr
  %t3240 = musttail call fastcc i64 %t3239(i64 %t3235, i64 2, i64 %t3233, i64 %t3234, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3240
else772:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_796"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3245 = icmp eq i64 %argc, 1
  br i1 %t3245, label %argok774, label %arityerr773
arityerr773:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.271)
  unreachable
argok774:
  %t3246 = and i64 %self, -8
  %t3247 = inttoptr i64 %t3246 to ptr
  %t3248 = getelementptr i64, ptr %t3247, i64 1
  %t3249 = load i64, ptr %t3248
  %t3250 = or i64 %a0, %t3249
  %t3251 = and i64 %t3250, 7
  %t3252 = icmp eq i64 %t3251, 0
  br i1 %t3252, label %fixfast775, label %fixslow776
fixfast775:
  %t3253 = icmp eq i64 %a0, %t3249
  %t3254 = select i1 %t3253, i64 257, i64 1
  br label %fixmerge777
fixslow776:
  %t3255 = call i64 @rt_num_eq(i64 %a0, i64 %t3249)
  br label %fixmerge777
fixmerge777:
  %t3256 = phi i64 [ %t3254, %fixfast775 ], [ %t3255, %fixslow776 ]
  %t3257 = icmp ne i64 %t3256, 1
  br i1 %t3257, label %then778, label %else779
then778:
  %t3258 = and i64 %self, -8
  %t3259 = inttoptr i64 %t3258 to ptr
  %t3260 = getelementptr i64, ptr %t3259, i64 2
  %t3261 = load i64, ptr %t3260
  %t3262 = or i64 %a0, %t3261
  %t3263 = and i64 %t3262, 7
  %t3264 = icmp eq i64 %t3263, 0
  br i1 %t3264, label %fixfast781, label %fixslow782
fixfast781:
  %t3265 = icmp eq i64 %a0, %t3261
  %t3266 = select i1 %t3265, i64 257, i64 1
  br label %fixmerge783
fixslow782:
  %t3267 = call i64 @rt_num_eq(i64 %a0, i64 %t3261)
  br label %fixmerge783
fixmerge783:
  %t3268 = phi i64 [ %t3266, %fixfast781 ], [ %t3267, %fixslow782 ]
  br label %merge780
else779:
  br label %merge780
merge780:
  %t3269 = phi i64 [ %t3268, %fixmerge783 ], [ 1, %else779 ]
  %t3270 = icmp ne i64 %t3269, 1
  br i1 %t3270, label %then784, label %else785
then784:
  ret i64 0
else785:
  %t3271 = and i64 %self, -8
  %t3272 = inttoptr i64 %t3271 to ptr
  %t3273 = getelementptr i64, ptr %t3272, i64 1
  %t3274 = load i64, ptr %t3273
  %t3275 = or i64 %a0, %t3274
  %t3276 = and i64 %t3275, 7
  %t3277 = icmp eq i64 %t3276, 0
  br i1 %t3277, label %fixfast786, label %fixslow787
fixfast786:
  %t3278 = icmp eq i64 %a0, %t3274
  %t3279 = select i1 %t3278, i64 257, i64 1
  br label %fixmerge788
fixslow787:
  %t3280 = call i64 @rt_num_eq(i64 %a0, i64 %t3274)
  br label %fixmerge788
fixmerge788:
  %t3281 = phi i64 [ %t3279, %fixfast786 ], [ %t3280, %fixslow787 ]
  %t3282 = icmp ne i64 %t3281, 1
  br i1 %t3282, label %then789, label %else790
then789:
  ret i64 -8
else790:
  %t3283 = and i64 %self, -8
  %t3284 = inttoptr i64 %t3283 to ptr
  %t3285 = getelementptr i64, ptr %t3284, i64 2
  %t3286 = load i64, ptr %t3285
  %t3287 = or i64 %a0, %t3286
  %t3288 = and i64 %t3287, 7
  %t3289 = icmp eq i64 %t3288, 0
  br i1 %t3289, label %fixfast791, label %fixslow792
fixfast791:
  %t3290 = icmp eq i64 %a0, %t3286
  %t3291 = select i1 %t3290, i64 257, i64 1
  br label %fixmerge793
fixslow792:
  %t3292 = call i64 @rt_num_eq(i64 %a0, i64 %t3286)
  br label %fixmerge793
fixmerge793:
  %t3293 = phi i64 [ %t3291, %fixfast791 ], [ %t3292, %fixslow792 ]
  %t3294 = icmp ne i64 %t3293, 1
  br i1 %t3294, label %then794, label %else795
then794:
  ret i64 8
else795:
  %t3295 = and i64 %self, -8
  %t3296 = inttoptr i64 %t3295 to ptr
  %t3297 = getelementptr i64, ptr %t3296, i64 3
  %t3298 = load i64, ptr %t3297
  %t3299 = call i64 @rt_string_ref(i64 %t3298, i64 %a0)
  %t3300 = call i64 @rt_char_to_integer(i64 %t3299)
  %t3301 = and i64 %self, -8
  %t3302 = inttoptr i64 %t3301 to ptr
  %t3303 = getelementptr i64, ptr %t3302, i64 4
  %t3304 = load i64, ptr %t3303
  %t3305 = call i64 @rt_string_ref(i64 %t3304, i64 %a0)
  %t3306 = call i64 @rt_char_to_integer(i64 %t3305)
  %t3307 = or i64 %t3300, %t3306
  %t3308 = and i64 %t3307, 7
  %t3309 = icmp eq i64 %t3308, 0
  br i1 %t3309, label %fixfast796, label %fixslow797
fixfast796:
  %t3310 = icmp slt i64 %t3300, %t3306
  %t3311 = select i1 %t3310, i64 257, i64 1
  br label %fixmerge798
fixslow797:
  %t3312 = call i64 @rt_lt(i64 %t3300, i64 %t3306)
  br label %fixmerge798
fixmerge798:
  %t3313 = phi i64 [ %t3311, %fixfast796 ], [ %t3312, %fixslow797 ]
  %t3314 = icmp ne i64 %t3313, 1
  br i1 %t3314, label %then799, label %else800
then799:
  ret i64 -8
else800:
  %t3315 = or i64 %t3306, %t3300
  %t3316 = and i64 %t3315, 7
  %t3317 = icmp eq i64 %t3316, 0
  br i1 %t3317, label %fixfast801, label %fixslow802
fixfast801:
  %t3318 = icmp slt i64 %t3306, %t3300
  %t3319 = select i1 %t3318, i64 257, i64 1
  br label %fixmerge803
fixslow802:
  %t3320 = call i64 @rt_lt(i64 %t3306, i64 %t3300)
  br label %fixmerge803
fixmerge803:
  %t3321 = phi i64 [ %t3319, %fixfast801 ], [ %t3320, %fixslow802 ]
  %t3322 = icmp ne i64 %t3321, 1
  br i1 %t3322, label %then804, label %else805
then804:
  ret i64 8
else805:
  %t3323 = or i64 %a0, 8
  %t3324 = and i64 %t3323, 7
  %t3325 = icmp eq i64 %t3324, 0
  br i1 %t3325, label %fixfast806, label %fixslow807
fixfast806:
  %t3326 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3327 = extractvalue {i64, i1} %t3326, 0
  %t3328 = extractvalue {i64, i1} %t3326, 1
  br i1 %t3328, label %fixslow807, label %fixmerge808
fixslow807:
  %t3329 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge808
fixmerge808:
  %t3330 = phi i64 [ %t3327, %fixfast806 ], [ %t3329, %fixslow807 ]
  %t3331 = musttail call fastcc i64 @"scheme.base:code_796"(i64 %self, i64 1, i64 %t3330, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3331
}

define fastcc i64 @"scheme.base:code:str-cmp"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3332 = icmp eq i64 %argc, 2
  br i1 %t3332, label %argok810, label %arityerr809
arityerr809:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.273)
  unreachable
argok810:
  %t3333 = call i64 @rt_string_length(i64 %a0)
  %t3334 = call i64 @rt_string_length(i64 %a1)
  %t3335 = call ptr @rt_alloc_words(i64 6)
  %t3336 = ptrtoint ptr %t3335 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_796" to i64), ptr %t3335
  %t3337 = or i64 %t3336, 4
  %t3338 = getelementptr i64, ptr %t3335, i64 1
  store i64 %t3333, ptr %t3338
  %t3339 = getelementptr i64, ptr %t3335, i64 2
  store i64 %t3334, ptr %t3339
  %t3340 = getelementptr i64, ptr %t3335, i64 3
  store i64 %a0, ptr %t3340
  %t3341 = getelementptr i64, ptr %t3335, i64 4
  store i64 %a1, ptr %t3341
  %t3342 = getelementptr i64, ptr %t3335, i64 5
  store i64 %t3337, ptr %t3342
  %t3343 = musttail call fastcc i64 @"scheme.base:code_796"(i64 %t3337, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3343
}

define fastcc i64 @"scheme.base:code:str-chain?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3348 = icmp eq i64 %argc, 3
  br i1 %t3348, label %argok812, label %arityerr811
arityerr811:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.275)
  unreachable
argok812:
  %t3349 = call i64 @rt_null_p(i64 %a2)
  %t3350 = icmp ne i64 %t3349, 1
  br i1 %t3350, label %then813, label %else814
then813:
  ret i64 257
else814:
  %t3351 = call i64 @rt_car(i64 %a2)
  call void @rt_check_callable(i64 %a0)
  %t3352 = and i64 %a0, -8
  %t3353 = inttoptr i64 %t3352 to ptr
  %t3354 = load i64, ptr %t3353
  %t3355 = inttoptr i64 %t3354 to ptr
  %t3356 = call fastcc i64%t3355(i64 %a0, i64 2, i64 %a1, i64 %t3351, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3357 = icmp ne i64 %t3356, 1
  br i1 %t3357, label %then815, label %else816
then815:
  %t3358 = call i64 @rt_car(i64 %a2)
  %t3359 = call i64 @rt_cdr(i64 %a2)
  %t3360 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3360)
  %t3361 = and i64 %t3360, -8
  %t3362 = inttoptr i64 %t3361 to ptr
  %t3363 = load i64, ptr %t3362
  %t3364 = inttoptr i64 %t3363 to ptr
  %t3365 = musttail call fastcc i64 %t3364(i64 %t3360, i64 3, i64 %a0, i64 %t3358, i64 %t3359, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3365
else816:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:str-chain-list?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3370 = icmp eq i64 %argc, 2
  br i1 %t3370, label %argok818, label %arityerr817
arityerr817:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.277)
  unreachable
argok818:
  %t3371 = call i64 @rt_null_p(i64 %a1)
  %t3372 = icmp ne i64 %t3371, 1
  br i1 %t3372, label %then819, label %else820
then819:
  ret i64 257
else820:
  %t3373 = call i64 @rt_car(i64 %a1)
  %t3374 = call i64 @rt_cdr(i64 %a1)
  %t3375 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3375)
  %t3376 = and i64 %t3375, -8
  %t3377 = inttoptr i64 %t3376 to ptr
  %t3378 = load i64, ptr %t3377
  %t3379 = inttoptr i64 %t3378 to ptr
  %t3380 = musttail call fastcc i64 %t3379(i64 %t3375, i64 3, i64 %a0, i64 %t3373, i64 %t3374, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3380
}

define fastcc i64 @"scheme.base:code_811"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3385 = icmp eq i64 %argc, 2
  br i1 %t3385, label %argok822, label %arityerr821
arityerr821:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok822:
  %t3386 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3386)
  %t3387 = and i64 %t3386, -8
  %t3388 = inttoptr i64 %t3387 to ptr
  %t3389 = load i64, ptr %t3388
  %t3390 = inttoptr i64 %t3389 to ptr
  %t3391 = call fastcc i64%t3390(i64 %t3386, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3392 = or i64 %t3391, 0
  %t3393 = and i64 %t3392, 7
  %t3394 = icmp eq i64 %t3393, 0
  br i1 %t3394, label %fixfast823, label %fixslow824
fixfast823:
  %t3395 = icmp slt i64 %t3391, 0
  %t3396 = select i1 %t3395, i64 257, i64 1
  br label %fixmerge825
fixslow824:
  %t3397 = call i64 @rt_lt(i64 %t3391, i64 0)
  br label %fixmerge825
fixmerge825:
  %t3398 = phi i64 [ %t3396, %fixfast823 ], [ %t3397, %fixslow824 ]
  ret i64 %t3398
}

define fastcc i64 @"scheme.base:code:string<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3399 = icmp sge i64 %argc, 0
  br i1 %t3399, label %argok827, label %arityerr826
arityerr826:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.279)
  unreachable
argok827:
  %t3400 = call ptr @rt_alloc_words(i64 8)
  %t3401 = getelementptr i64, ptr %t3400, i64 0
  store i64 %a0, ptr %t3401
  %t3402 = getelementptr i64, ptr %t3400, i64 1
  store i64 %a1, ptr %t3402
  %t3403 = getelementptr i64, ptr %t3400, i64 2
  store i64 %a2, ptr %t3403
  %t3404 = getelementptr i64, ptr %t3400, i64 3
  store i64 %a3, ptr %t3404
  %t3405 = getelementptr i64, ptr %t3400, i64 4
  store i64 %a4, ptr %t3405
  %t3406 = getelementptr i64, ptr %t3400, i64 5
  store i64 %a5, ptr %t3406
  %t3407 = getelementptr i64, ptr %t3400, i64 6
  store i64 %a6, ptr %t3407
  %t3408 = getelementptr i64, ptr %t3400, i64 7
  store i64 %a7, ptr %t3408
  %t3409 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t3400, ptr %overflow)
  %t3410 = call ptr @rt_alloc_words(i64 1)
  %t3411 = ptrtoint ptr %t3410 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_811" to i64), ptr %t3410
  %t3412 = or i64 %t3411, 4
  %t3413 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3413)
  %t3414 = and i64 %t3413, -8
  %t3415 = inttoptr i64 %t3414 to ptr
  %t3416 = load i64, ptr %t3415
  %t3417 = inttoptr i64 %t3416 to ptr
  %t3418 = musttail call fastcc i64 %t3417(i64 %t3413, i64 2, i64 %t3412, i64 %t3409, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3418
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3419 = call ptr @rt_alloc_words(i64 1)
  %t3420 = ptrtoint ptr %t3419 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_811" to i64), ptr %t3419
  %t3421 = or i64 %t3420, 4
  %t3422 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3422)
  %t3423 = and i64 %t3422, -8
  %t3424 = inttoptr i64 %t3423 to ptr
  %t3425 = load i64, ptr %t3424
  %t3426 = inttoptr i64 %t3425 to ptr
  %t3427 = musttail call fastcc i64 %t3426(i64 %t3422, i64 2, i64 %t3421, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3427
}

define fastcc i64 @"scheme.base:code_819"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3432 = icmp eq i64 %argc, 2
  br i1 %t3432, label %argok829, label %arityerr828
arityerr828:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok829:
  %t3433 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3433)
  %t3434 = and i64 %t3433, -8
  %t3435 = inttoptr i64 %t3434 to ptr
  %t3436 = load i64, ptr %t3435
  %t3437 = inttoptr i64 %t3436 to ptr
  %t3438 = call fastcc i64%t3437(i64 %t3433, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3439 = or i64 0, %t3438
  %t3440 = and i64 %t3439, 7
  %t3441 = icmp eq i64 %t3440, 0
  br i1 %t3441, label %fixfast830, label %fixslow831
fixfast830:
  %t3442 = icmp slt i64 0, %t3438
  %t3443 = select i1 %t3442, i64 257, i64 1
  br label %fixmerge832
fixslow831:
  %t3444 = call i64 @rt_lt(i64 0, i64 %t3438)
  br label %fixmerge832
fixmerge832:
  %t3445 = phi i64 [ %t3443, %fixfast830 ], [ %t3444, %fixslow831 ]
  ret i64 %t3445
}

define fastcc i64 @"scheme.base:code:string>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3446 = icmp sge i64 %argc, 0
  br i1 %t3446, label %argok834, label %arityerr833
arityerr833:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.281)
  unreachable
argok834:
  %t3447 = call ptr @rt_alloc_words(i64 8)
  %t3448 = getelementptr i64, ptr %t3447, i64 0
  store i64 %a0, ptr %t3448
  %t3449 = getelementptr i64, ptr %t3447, i64 1
  store i64 %a1, ptr %t3449
  %t3450 = getelementptr i64, ptr %t3447, i64 2
  store i64 %a2, ptr %t3450
  %t3451 = getelementptr i64, ptr %t3447, i64 3
  store i64 %a3, ptr %t3451
  %t3452 = getelementptr i64, ptr %t3447, i64 4
  store i64 %a4, ptr %t3452
  %t3453 = getelementptr i64, ptr %t3447, i64 5
  store i64 %a5, ptr %t3453
  %t3454 = getelementptr i64, ptr %t3447, i64 6
  store i64 %a6, ptr %t3454
  %t3455 = getelementptr i64, ptr %t3447, i64 7
  store i64 %a7, ptr %t3455
  %t3456 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t3447, ptr %overflow)
  %t3457 = call ptr @rt_alloc_words(i64 1)
  %t3458 = ptrtoint ptr %t3457 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_819" to i64), ptr %t3457
  %t3459 = or i64 %t3458, 4
  %t3460 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3460)
  %t3461 = and i64 %t3460, -8
  %t3462 = inttoptr i64 %t3461 to ptr
  %t3463 = load i64, ptr %t3462
  %t3464 = inttoptr i64 %t3463 to ptr
  %t3465 = musttail call fastcc i64 %t3464(i64 %t3460, i64 2, i64 %t3459, i64 %t3456, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3465
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3466 = call ptr @rt_alloc_words(i64 1)
  %t3467 = ptrtoint ptr %t3466 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_819" to i64), ptr %t3466
  %t3468 = or i64 %t3467, 4
  %t3469 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3469)
  %t3470 = and i64 %t3469, -8
  %t3471 = inttoptr i64 %t3470 to ptr
  %t3472 = load i64, ptr %t3471
  %t3473 = inttoptr i64 %t3472 to ptr
  %t3474 = musttail call fastcc i64 %t3473(i64 %t3469, i64 2, i64 %t3468, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3474
}

define fastcc i64 @"scheme.base:code_827"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3479 = icmp eq i64 %argc, 2
  br i1 %t3479, label %argok836, label %arityerr835
arityerr835:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok836:
  %t3480 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3480)
  %t3481 = and i64 %t3480, -8
  %t3482 = inttoptr i64 %t3481 to ptr
  %t3483 = load i64, ptr %t3482
  %t3484 = inttoptr i64 %t3483 to ptr
  %t3485 = call fastcc i64%t3484(i64 %t3480, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3486 = or i64 0, %t3485
  %t3487 = and i64 %t3486, 7
  %t3488 = icmp eq i64 %t3487, 0
  br i1 %t3488, label %fixfast837, label %fixslow838
fixfast837:
  %t3489 = icmp slt i64 0, %t3485
  %t3490 = select i1 %t3489, i64 257, i64 1
  br label %fixmerge839
fixslow838:
  %t3491 = call i64 @rt_lt(i64 0, i64 %t3485)
  br label %fixmerge839
fixmerge839:
  %t3492 = phi i64 [ %t3490, %fixfast837 ], [ %t3491, %fixslow838 ]
  %t3493 = call i64 @rt_not(i64 %t3492)
  ret i64 %t3493
}

define fastcc i64 @"scheme.base:code:string<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3494 = icmp sge i64 %argc, 0
  br i1 %t3494, label %argok841, label %arityerr840
arityerr840:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.283)
  unreachable
argok841:
  %t3495 = call ptr @rt_alloc_words(i64 8)
  %t3496 = getelementptr i64, ptr %t3495, i64 0
  store i64 %a0, ptr %t3496
  %t3497 = getelementptr i64, ptr %t3495, i64 1
  store i64 %a1, ptr %t3497
  %t3498 = getelementptr i64, ptr %t3495, i64 2
  store i64 %a2, ptr %t3498
  %t3499 = getelementptr i64, ptr %t3495, i64 3
  store i64 %a3, ptr %t3499
  %t3500 = getelementptr i64, ptr %t3495, i64 4
  store i64 %a4, ptr %t3500
  %t3501 = getelementptr i64, ptr %t3495, i64 5
  store i64 %a5, ptr %t3501
  %t3502 = getelementptr i64, ptr %t3495, i64 6
  store i64 %a6, ptr %t3502
  %t3503 = getelementptr i64, ptr %t3495, i64 7
  store i64 %a7, ptr %t3503
  %t3504 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t3495, ptr %overflow)
  %t3505 = call ptr @rt_alloc_words(i64 1)
  %t3506 = ptrtoint ptr %t3505 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_827" to i64), ptr %t3505
  %t3507 = or i64 %t3506, 4
  %t3508 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3508)
  %t3509 = and i64 %t3508, -8
  %t3510 = inttoptr i64 %t3509 to ptr
  %t3511 = load i64, ptr %t3510
  %t3512 = inttoptr i64 %t3511 to ptr
  %t3513 = musttail call fastcc i64 %t3512(i64 %t3508, i64 2, i64 %t3507, i64 %t3504, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3513
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3514 = call ptr @rt_alloc_words(i64 1)
  %t3515 = ptrtoint ptr %t3514 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_827" to i64), ptr %t3514
  %t3516 = or i64 %t3515, 4
  %t3517 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3517)
  %t3518 = and i64 %t3517, -8
  %t3519 = inttoptr i64 %t3518 to ptr
  %t3520 = load i64, ptr %t3519
  %t3521 = inttoptr i64 %t3520 to ptr
  %t3522 = musttail call fastcc i64 %t3521(i64 %t3517, i64 2, i64 %t3516, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3522
}

define fastcc i64 @"scheme.base:code_835"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3527 = icmp eq i64 %argc, 2
  br i1 %t3527, label %argok843, label %arityerr842
arityerr842:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok843:
  %t3528 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3528)
  %t3529 = and i64 %t3528, -8
  %t3530 = inttoptr i64 %t3529 to ptr
  %t3531 = load i64, ptr %t3530
  %t3532 = inttoptr i64 %t3531 to ptr
  %t3533 = call fastcc i64%t3532(i64 %t3528, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3534 = or i64 %t3533, 0
  %t3535 = and i64 %t3534, 7
  %t3536 = icmp eq i64 %t3535, 0
  br i1 %t3536, label %fixfast844, label %fixslow845
fixfast844:
  %t3537 = icmp slt i64 %t3533, 0
  %t3538 = select i1 %t3537, i64 257, i64 1
  br label %fixmerge846
fixslow845:
  %t3539 = call i64 @rt_lt(i64 %t3533, i64 0)
  br label %fixmerge846
fixmerge846:
  %t3540 = phi i64 [ %t3538, %fixfast844 ], [ %t3539, %fixslow845 ]
  %t3541 = call i64 @rt_not(i64 %t3540)
  ret i64 %t3541
}

define fastcc i64 @"scheme.base:code:string>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3542 = icmp sge i64 %argc, 0
  br i1 %t3542, label %argok848, label %arityerr847
arityerr847:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.285)
  unreachable
argok848:
  %t3543 = call ptr @rt_alloc_words(i64 8)
  %t3544 = getelementptr i64, ptr %t3543, i64 0
  store i64 %a0, ptr %t3544
  %t3545 = getelementptr i64, ptr %t3543, i64 1
  store i64 %a1, ptr %t3545
  %t3546 = getelementptr i64, ptr %t3543, i64 2
  store i64 %a2, ptr %t3546
  %t3547 = getelementptr i64, ptr %t3543, i64 3
  store i64 %a3, ptr %t3547
  %t3548 = getelementptr i64, ptr %t3543, i64 4
  store i64 %a4, ptr %t3548
  %t3549 = getelementptr i64, ptr %t3543, i64 5
  store i64 %a5, ptr %t3549
  %t3550 = getelementptr i64, ptr %t3543, i64 6
  store i64 %a6, ptr %t3550
  %t3551 = getelementptr i64, ptr %t3543, i64 7
  store i64 %a7, ptr %t3551
  %t3552 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t3543, ptr %overflow)
  %t3553 = call ptr @rt_alloc_words(i64 1)
  %t3554 = ptrtoint ptr %t3553 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_835" to i64), ptr %t3553
  %t3555 = or i64 %t3554, 4
  %t3556 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3556)
  %t3557 = and i64 %t3556, -8
  %t3558 = inttoptr i64 %t3557 to ptr
  %t3559 = load i64, ptr %t3558
  %t3560 = inttoptr i64 %t3559 to ptr
  %t3561 = musttail call fastcc i64 %t3560(i64 %t3556, i64 2, i64 %t3555, i64 %t3552, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3561
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3562 = call ptr @rt_alloc_words(i64 1)
  %t3563 = ptrtoint ptr %t3562 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_835" to i64), ptr %t3562
  %t3564 = or i64 %t3563, 4
  %t3565 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3565)
  %t3566 = and i64 %t3565, -8
  %t3567 = inttoptr i64 %t3566 to ptr
  %t3568 = load i64, ptr %t3567
  %t3569 = inttoptr i64 %t3568 to ptr
  %t3570 = musttail call fastcc i64 %t3569(i64 %t3565, i64 2, i64 %t3564, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3570
}

define fastcc i64 @"scheme.base:code_848"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3575 = icmp eq i64 %argc, 2
  br i1 %t3575, label %argok850, label %arityerr849
arityerr849:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.287)
  unreachable
argok850:
  %t3576 = and i64 %self, -8
  %t3577 = inttoptr i64 %t3576 to ptr
  %t3578 = getelementptr i64, ptr %t3577, i64 1
  %t3579 = load i64, ptr %t3578
  %t3580 = or i64 %a0, %t3579
  %t3581 = and i64 %t3580, 7
  %t3582 = icmp eq i64 %t3581, 0
  br i1 %t3582, label %fixfast851, label %fixslow852
fixfast851:
  %t3583 = icmp slt i64 %a0, %t3579
  %t3584 = select i1 %t3583, i64 257, i64 1
  br label %fixmerge853
fixslow852:
  %t3585 = call i64 @rt_lt(i64 %a0, i64 %t3579)
  br label %fixmerge853
fixmerge853:
  %t3586 = phi i64 [ %t3584, %fixfast851 ], [ %t3585, %fixslow852 ]
  %t3587 = icmp ne i64 %t3586, 1
  br i1 %t3587, label %then854, label %else855
then854:
  ret i64 %a1
else855:
  %t3588 = or i64 %a0, 8
  %t3589 = and i64 %t3588, 7
  %t3590 = icmp eq i64 %t3589, 0
  br i1 %t3590, label %fixfast856, label %fixslow857
fixfast856:
  %t3591 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t3592 = extractvalue {i64, i1} %t3591, 0
  %t3593 = extractvalue {i64, i1} %t3591, 1
  br i1 %t3593, label %fixslow857, label %fixmerge858
fixslow857:
  %t3594 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge858
fixmerge858:
  %t3595 = phi i64 [ %t3592, %fixfast856 ], [ %t3594, %fixslow857 ]
  %t3596 = and i64 %self, -8
  %t3597 = inttoptr i64 %t3596 to ptr
  %t3598 = getelementptr i64, ptr %t3597, i64 3
  %t3599 = load i64, ptr %t3598
  %t3600 = call i64 @rt_vector_ref(i64 %t3599, i64 %a0)
  %t3601 = call i64 @rt_cons(i64 %t3600, i64 %a1)
  %t3602 = musttail call fastcc i64 @"scheme.base:code_848"(i64 %self, i64 2, i64 %t3595, i64 %t3601, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3602
}

define fastcc i64 @"scheme.base:code:vector->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3603 = icmp sge i64 %argc, 1
  br i1 %t3603, label %argok860, label %arityerr859
arityerr859:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.289)
  unreachable
argok860:
  %t3604 = call ptr @rt_alloc_words(i64 8)
  %t3605 = getelementptr i64, ptr %t3604, i64 0
  store i64 %a0, ptr %t3605
  %t3606 = getelementptr i64, ptr %t3604, i64 1
  store i64 %a1, ptr %t3606
  %t3607 = getelementptr i64, ptr %t3604, i64 2
  store i64 %a2, ptr %t3607
  %t3608 = getelementptr i64, ptr %t3604, i64 3
  store i64 %a3, ptr %t3608
  %t3609 = getelementptr i64, ptr %t3604, i64 4
  store i64 %a4, ptr %t3609
  %t3610 = getelementptr i64, ptr %t3604, i64 5
  store i64 %a5, ptr %t3610
  %t3611 = getelementptr i64, ptr %t3604, i64 6
  store i64 %a6, ptr %t3611
  %t3612 = getelementptr i64, ptr %t3604, i64 7
  store i64 %a7, ptr %t3612
  %t3613 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t3604, ptr %overflow)
  %t3614 = call i64 @rt_vector_length(i64 %a0)
  %t3615 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3615)
  %t3616 = and i64 %t3615, -8
  %t3617 = inttoptr i64 %t3616 to ptr
  %t3618 = load i64, ptr %t3617
  %t3619 = inttoptr i64 %t3618 to ptr
  %t3620 = call fastcc i64%t3619(i64 %t3615, i64 1, i64 %t3613, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3621 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3621)
  %t3622 = and i64 %t3621, -8
  %t3623 = inttoptr i64 %t3622 to ptr
  %t3624 = load i64, ptr %t3623
  %t3625 = inttoptr i64 %t3624 to ptr
  %t3626 = call fastcc i64%t3625(i64 %t3621, i64 2, i64 %t3613, i64 %t3614, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3627 = call i64 @rt_intern(ptr @.str.sym.290)
  %t3628 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3628)
  %t3629 = and i64 %t3628, -8
  %t3630 = inttoptr i64 %t3629 to ptr
  %t3631 = load i64, ptr %t3630
  %t3632 = inttoptr i64 %t3631 to ptr
  %t3633 = call fastcc i64%t3632(i64 %t3628, i64 4, i64 %t3627, i64 %t3620, i64 %t3626, i64 %t3614, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3634 = call ptr @rt_alloc_words(i64 4)
  %t3635 = ptrtoint ptr %t3634 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_848" to i64), ptr %t3634
  %t3636 = or i64 %t3635, 4
  %t3637 = getelementptr i64, ptr %t3634, i64 1
  store i64 %t3620, ptr %t3637
  %t3638 = getelementptr i64, ptr %t3634, i64 2
  store i64 %t3636, ptr %t3638
  %t3639 = getelementptr i64, ptr %t3634, i64 3
  store i64 %a0, ptr %t3639
  %t3640 = or i64 %t3626, 8
  %t3641 = and i64 %t3640, 7
  %t3642 = icmp eq i64 %t3641, 0
  br i1 %t3642, label %fixfast861, label %fixslow862
fixfast861:
  %t3643 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3626, i64 8)
  %t3644 = extractvalue {i64, i1} %t3643, 0
  %t3645 = extractvalue {i64, i1} %t3643, 1
  br i1 %t3645, label %fixslow862, label %fixmerge863
fixslow862:
  %t3646 = call i64 @rt_sub(i64 %t3626, i64 8)
  br label %fixmerge863
fixmerge863:
  %t3647 = phi i64 [ %t3644, %fixfast861 ], [ %t3646, %fixslow862 ]
  %t3648 = musttail call fastcc i64 @"scheme.base:code_848"(i64 %t3636, i64 2, i64 %t3647, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3648
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3649 = call i64 @rt_vector_length(i64 %a0)
  %t3650 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3650)
  %t3651 = and i64 %t3650, -8
  %t3652 = inttoptr i64 %t3651 to ptr
  %t3653 = load i64, ptr %t3652
  %t3654 = inttoptr i64 %t3653 to ptr
  %t3655 = call fastcc i64%t3654(i64 %t3650, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3656 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3656)
  %t3657 = and i64 %t3656, -8
  %t3658 = inttoptr i64 %t3657 to ptr
  %t3659 = load i64, ptr %t3658
  %t3660 = inttoptr i64 %t3659 to ptr
  %t3661 = call fastcc i64%t3660(i64 %t3656, i64 2, i64 2, i64 %t3649, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3662 = call i64 @rt_intern(ptr @.str.sym.290)
  %t3663 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3663)
  %t3664 = and i64 %t3663, -8
  %t3665 = inttoptr i64 %t3664 to ptr
  %t3666 = load i64, ptr %t3665
  %t3667 = inttoptr i64 %t3666 to ptr
  %t3668 = call fastcc i64%t3667(i64 %t3663, i64 4, i64 %t3662, i64 %t3655, i64 %t3661, i64 %t3649, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3669 = call ptr @rt_alloc_words(i64 4)
  %t3670 = ptrtoint ptr %t3669 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_848" to i64), ptr %t3669
  %t3671 = or i64 %t3670, 4
  %t3672 = getelementptr i64, ptr %t3669, i64 1
  store i64 %t3655, ptr %t3672
  %t3673 = getelementptr i64, ptr %t3669, i64 2
  store i64 %t3671, ptr %t3673
  %t3674 = getelementptr i64, ptr %t3669, i64 3
  store i64 %a0, ptr %t3674
  %t3675 = or i64 %t3661, 8
  %t3676 = and i64 %t3675, 7
  %t3677 = icmp eq i64 %t3676, 0
  br i1 %t3677, label %fixfast864, label %fixslow865
fixfast864:
  %t3678 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3661, i64 8)
  %t3679 = extractvalue {i64, i1} %t3678, 0
  %t3680 = extractvalue {i64, i1} %t3678, 1
  br i1 %t3680, label %fixslow865, label %fixmerge866
fixslow865:
  %t3681 = call i64 @rt_sub(i64 %t3661, i64 8)
  br label %fixmerge866
fixmerge866:
  %t3682 = phi i64 [ %t3679, %fixfast864 ], [ %t3681, %fixslow865 ]
  %t3683 = musttail call fastcc i64 @"scheme.base:code_848"(i64 %t3671, i64 2, i64 %t3682, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3683
}

define fastcc i64 @"scheme.base:code_861"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3688 = icmp eq i64 %argc, 1
  br i1 %t3688, label %argok868, label %arityerr867
arityerr867:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.292)
  unreachable
argok868:
  %t3689 = and i64 %self, -8
  %t3690 = inttoptr i64 %t3689 to ptr
  %t3691 = getelementptr i64, ptr %t3690, i64 1
  %t3692 = load i64, ptr %t3691
  %t3693 = or i64 %a0, %t3692
  %t3694 = and i64 %t3693, 7
  %t3695 = icmp eq i64 %t3694, 0
  br i1 %t3695, label %fixfast869, label %fixslow870
fixfast869:
  %t3696 = icmp eq i64 %a0, %t3692
  %t3697 = select i1 %t3696, i64 257, i64 1
  br label %fixmerge871
fixslow870:
  %t3698 = call i64 @rt_num_eq(i64 %a0, i64 %t3692)
  br label %fixmerge871
fixmerge871:
  %t3699 = phi i64 [ %t3697, %fixfast869 ], [ %t3698, %fixslow870 ]
  %t3700 = icmp ne i64 %t3699, 1
  br i1 %t3700, label %then872, label %else873
then872:
  %t3701 = and i64 %self, -8
  %t3702 = inttoptr i64 %t3701 to ptr
  %t3703 = getelementptr i64, ptr %t3702, i64 2
  %t3704 = load i64, ptr %t3703
  ret i64 %t3704
else873:
  %t3705 = and i64 %self, -8
  %t3706 = inttoptr i64 %t3705 to ptr
  %t3707 = getelementptr i64, ptr %t3706, i64 2
  %t3708 = load i64, ptr %t3707
  %t3709 = and i64 %self, -8
  %t3710 = inttoptr i64 %t3709 to ptr
  %t3711 = getelementptr i64, ptr %t3710, i64 3
  %t3712 = load i64, ptr %t3711
  %t3713 = or i64 %a0, %t3712
  %t3714 = and i64 %t3713, 7
  %t3715 = icmp eq i64 %t3714, 0
  br i1 %t3715, label %fixfast874, label %fixslow875
fixfast874:
  %t3716 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t3712)
  %t3717 = extractvalue {i64, i1} %t3716, 0
  %t3718 = extractvalue {i64, i1} %t3716, 1
  br i1 %t3718, label %fixslow875, label %fixmerge876
fixslow875:
  %t3719 = call i64 @rt_sub(i64 %a0, i64 %t3712)
  br label %fixmerge876
fixmerge876:
  %t3720 = phi i64 [ %t3717, %fixfast874 ], [ %t3719, %fixslow875 ]
  %t3721 = and i64 %self, -8
  %t3722 = inttoptr i64 %t3721 to ptr
  %t3723 = getelementptr i64, ptr %t3722, i64 4
  %t3724 = load i64, ptr %t3723
  %t3725 = call i64 @rt_vector_ref(i64 %t3724, i64 %a0)
  %t3726 = call i64 @rt_vector_set(i64 %t3708, i64 %t3720, i64 %t3725)
  %t3727 = or i64 %a0, 8
  %t3728 = and i64 %t3727, 7
  %t3729 = icmp eq i64 %t3728, 0
  br i1 %t3729, label %fixfast877, label %fixslow878
fixfast877:
  %t3730 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3731 = extractvalue {i64, i1} %t3730, 0
  %t3732 = extractvalue {i64, i1} %t3730, 1
  br i1 %t3732, label %fixslow878, label %fixmerge879
fixslow878:
  %t3733 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge879
fixmerge879:
  %t3734 = phi i64 [ %t3731, %fixfast877 ], [ %t3733, %fixslow878 ]
  %t3735 = musttail call fastcc i64 @"scheme.base:code_861"(i64 %self, i64 1, i64 %t3734, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3735
}

define fastcc i64 @"scheme.base:code:vector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3736 = icmp sge i64 %argc, 1
  br i1 %t3736, label %argok881, label %arityerr880
arityerr880:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.294)
  unreachable
argok881:
  %t3737 = call ptr @rt_alloc_words(i64 8)
  %t3738 = getelementptr i64, ptr %t3737, i64 0
  store i64 %a0, ptr %t3738
  %t3739 = getelementptr i64, ptr %t3737, i64 1
  store i64 %a1, ptr %t3739
  %t3740 = getelementptr i64, ptr %t3737, i64 2
  store i64 %a2, ptr %t3740
  %t3741 = getelementptr i64, ptr %t3737, i64 3
  store i64 %a3, ptr %t3741
  %t3742 = getelementptr i64, ptr %t3737, i64 4
  store i64 %a4, ptr %t3742
  %t3743 = getelementptr i64, ptr %t3737, i64 5
  store i64 %a5, ptr %t3743
  %t3744 = getelementptr i64, ptr %t3737, i64 6
  store i64 %a6, ptr %t3744
  %t3745 = getelementptr i64, ptr %t3737, i64 7
  store i64 %a7, ptr %t3745
  %t3746 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t3737, ptr %overflow)
  %t3747 = call i64 @rt_vector_length(i64 %a0)
  %t3748 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3748)
  %t3749 = and i64 %t3748, -8
  %t3750 = inttoptr i64 %t3749 to ptr
  %t3751 = load i64, ptr %t3750
  %t3752 = inttoptr i64 %t3751 to ptr
  %t3753 = call fastcc i64%t3752(i64 %t3748, i64 1, i64 %t3746, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3754 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3754)
  %t3755 = and i64 %t3754, -8
  %t3756 = inttoptr i64 %t3755 to ptr
  %t3757 = load i64, ptr %t3756
  %t3758 = inttoptr i64 %t3757 to ptr
  %t3759 = call fastcc i64%t3758(i64 %t3754, i64 2, i64 %t3746, i64 %t3747, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3760 = call i64 @rt_intern(ptr @.str.sym.295)
  %t3761 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3761)
  %t3762 = and i64 %t3761, -8
  %t3763 = inttoptr i64 %t3762 to ptr
  %t3764 = load i64, ptr %t3763
  %t3765 = inttoptr i64 %t3764 to ptr
  %t3766 = call fastcc i64%t3765(i64 %t3761, i64 4, i64 %t3760, i64 %t3753, i64 %t3759, i64 %t3747, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3767 = or i64 %t3759, %t3753
  %t3768 = and i64 %t3767, 7
  %t3769 = icmp eq i64 %t3768, 0
  br i1 %t3769, label %fixfast882, label %fixslow883
fixfast882:
  %t3770 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3759, i64 %t3753)
  %t3771 = extractvalue {i64, i1} %t3770, 0
  %t3772 = extractvalue {i64, i1} %t3770, 1
  br i1 %t3772, label %fixslow883, label %fixmerge884
fixslow883:
  %t3773 = call i64 @rt_sub(i64 %t3759, i64 %t3753)
  br label %fixmerge884
fixmerge884:
  %t3774 = phi i64 [ %t3771, %fixfast882 ], [ %t3773, %fixslow883 ]
  %t3775 = call i64 @rt_make_vector(i64 %t3774, i64 0)
  %t3776 = call ptr @rt_alloc_words(i64 6)
  %t3777 = ptrtoint ptr %t3776 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_861" to i64), ptr %t3776
  %t3778 = or i64 %t3777, 4
  %t3779 = getelementptr i64, ptr %t3776, i64 1
  store i64 %t3759, ptr %t3779
  %t3780 = getelementptr i64, ptr %t3776, i64 2
  store i64 %t3775, ptr %t3780
  %t3781 = getelementptr i64, ptr %t3776, i64 3
  store i64 %t3753, ptr %t3781
  %t3782 = getelementptr i64, ptr %t3776, i64 4
  store i64 %a0, ptr %t3782
  %t3783 = getelementptr i64, ptr %t3776, i64 5
  store i64 %t3778, ptr %t3783
  %t3784 = musttail call fastcc i64 @"scheme.base:code_861"(i64 %t3778, i64 1, i64 %t3753, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3784
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3785 = call i64 @rt_vector_length(i64 %a0)
  %t3786 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3786)
  %t3787 = and i64 %t3786, -8
  %t3788 = inttoptr i64 %t3787 to ptr
  %t3789 = load i64, ptr %t3788
  %t3790 = inttoptr i64 %t3789 to ptr
  %t3791 = call fastcc i64%t3790(i64 %t3786, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3792 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3792)
  %t3793 = and i64 %t3792, -8
  %t3794 = inttoptr i64 %t3793 to ptr
  %t3795 = load i64, ptr %t3794
  %t3796 = inttoptr i64 %t3795 to ptr
  %t3797 = call fastcc i64%t3796(i64 %t3792, i64 2, i64 2, i64 %t3785, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3798 = call i64 @rt_intern(ptr @.str.sym.295)
  %t3799 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3799)
  %t3800 = and i64 %t3799, -8
  %t3801 = inttoptr i64 %t3800 to ptr
  %t3802 = load i64, ptr %t3801
  %t3803 = inttoptr i64 %t3802 to ptr
  %t3804 = call fastcc i64%t3803(i64 %t3799, i64 4, i64 %t3798, i64 %t3791, i64 %t3797, i64 %t3785, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3805 = or i64 %t3797, %t3791
  %t3806 = and i64 %t3805, 7
  %t3807 = icmp eq i64 %t3806, 0
  br i1 %t3807, label %fixfast885, label %fixslow886
fixfast885:
  %t3808 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3797, i64 %t3791)
  %t3809 = extractvalue {i64, i1} %t3808, 0
  %t3810 = extractvalue {i64, i1} %t3808, 1
  br i1 %t3810, label %fixslow886, label %fixmerge887
fixslow886:
  %t3811 = call i64 @rt_sub(i64 %t3797, i64 %t3791)
  br label %fixmerge887
fixmerge887:
  %t3812 = phi i64 [ %t3809, %fixfast885 ], [ %t3811, %fixslow886 ]
  %t3813 = call i64 @rt_make_vector(i64 %t3812, i64 0)
  %t3814 = call ptr @rt_alloc_words(i64 6)
  %t3815 = ptrtoint ptr %t3814 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_861" to i64), ptr %t3814
  %t3816 = or i64 %t3815, 4
  %t3817 = getelementptr i64, ptr %t3814, i64 1
  store i64 %t3797, ptr %t3817
  %t3818 = getelementptr i64, ptr %t3814, i64 2
  store i64 %t3813, ptr %t3818
  %t3819 = getelementptr i64, ptr %t3814, i64 3
  store i64 %t3791, ptr %t3819
  %t3820 = getelementptr i64, ptr %t3814, i64 4
  store i64 %a0, ptr %t3820
  %t3821 = getelementptr i64, ptr %t3814, i64 5
  store i64 %t3816, ptr %t3821
  %t3822 = musttail call fastcc i64 @"scheme.base:code_861"(i64 %t3816, i64 1, i64 %t3791, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3822
}

define fastcc i64 @"scheme.base:code_877"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3827 = icmp eq i64 %argc, 1
  br i1 %t3827, label %argok889, label %arityerr888
arityerr888:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.297)
  unreachable
argok889:
  %t3828 = and i64 %self, -8
  %t3829 = inttoptr i64 %t3828 to ptr
  %t3830 = getelementptr i64, ptr %t3829, i64 1
  %t3831 = load i64, ptr %t3830
  %t3832 = or i64 %a0, %t3831
  %t3833 = and i64 %t3832, 7
  %t3834 = icmp eq i64 %t3833, 0
  br i1 %t3834, label %fixfast890, label %fixslow891
fixfast890:
  %t3835 = icmp eq i64 %a0, %t3831
  %t3836 = select i1 %t3835, i64 257, i64 1
  br label %fixmerge892
fixslow891:
  %t3837 = call i64 @rt_num_eq(i64 %a0, i64 %t3831)
  br label %fixmerge892
fixmerge892:
  %t3838 = phi i64 [ %t3836, %fixfast890 ], [ %t3837, %fixslow891 ]
  %t3839 = icmp ne i64 %t3838, 1
  br i1 %t3839, label %then893, label %else894
then893:
  %t3840 = and i64 %self, -8
  %t3841 = inttoptr i64 %t3840 to ptr
  %t3842 = getelementptr i64, ptr %t3841, i64 3
  %t3843 = load i64, ptr %t3842
  %t3844 = call i64 @rt_cdr(i64 %t3843)
  %t3845 = and i64 %self, -8
  %t3846 = inttoptr i64 %t3845 to ptr
  %t3847 = getelementptr i64, ptr %t3846, i64 4
  %t3848 = load i64, ptr %t3847
  %t3849 = and i64 %self, -8
  %t3850 = inttoptr i64 %t3849 to ptr
  %t3851 = getelementptr i64, ptr %t3850, i64 1
  %t3852 = load i64, ptr %t3851
  %t3853 = or i64 %t3848, %t3852
  %t3854 = and i64 %t3853, 7
  %t3855 = icmp eq i64 %t3854, 0
  br i1 %t3855, label %fixfast895, label %fixslow896
fixfast895:
  %t3856 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3848, i64 %t3852)
  %t3857 = extractvalue {i64, i1} %t3856, 0
  %t3858 = extractvalue {i64, i1} %t3856, 1
  br i1 %t3858, label %fixslow896, label %fixmerge897
fixslow896:
  %t3859 = call i64 @rt_add(i64 %t3848, i64 %t3852)
  br label %fixmerge897
fixmerge897:
  %t3860 = phi i64 [ %t3857, %fixfast895 ], [ %t3859, %fixslow896 ]
  %t3861 = and i64 %self, -8
  %t3862 = inttoptr i64 %t3861 to ptr
  %t3863 = getelementptr i64, ptr %t3862, i64 2
  %t3864 = load i64, ptr %t3863
  %t3865 = musttail call fastcc i64 @"scheme.base:code_875"(i64 %t3864, i64 2, i64 %t3844, i64 %t3860, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3865
else894:
  %t3866 = and i64 %self, -8
  %t3867 = inttoptr i64 %t3866 to ptr
  %t3868 = getelementptr i64, ptr %t3867, i64 5
  %t3869 = load i64, ptr %t3868
  %t3870 = and i64 %self, -8
  %t3871 = inttoptr i64 %t3870 to ptr
  %t3872 = getelementptr i64, ptr %t3871, i64 4
  %t3873 = load i64, ptr %t3872
  %t3874 = or i64 %t3873, %a0
  %t3875 = and i64 %t3874, 7
  %t3876 = icmp eq i64 %t3875, 0
  br i1 %t3876, label %fixfast898, label %fixslow899
fixfast898:
  %t3877 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3873, i64 %a0)
  %t3878 = extractvalue {i64, i1} %t3877, 0
  %t3879 = extractvalue {i64, i1} %t3877, 1
  br i1 %t3879, label %fixslow899, label %fixmerge900
fixslow899:
  %t3880 = call i64 @rt_add(i64 %t3873, i64 %a0)
  br label %fixmerge900
fixmerge900:
  %t3881 = phi i64 [ %t3878, %fixfast898 ], [ %t3880, %fixslow899 ]
  %t3882 = and i64 %self, -8
  %t3883 = inttoptr i64 %t3882 to ptr
  %t3884 = getelementptr i64, ptr %t3883, i64 6
  %t3885 = load i64, ptr %t3884
  %t3886 = call i64 @rt_vector_ref(i64 %t3885, i64 %a0)
  %t3887 = call i64 @rt_vector_set(i64 %t3869, i64 %t3881, i64 %t3886)
  %t3888 = or i64 %a0, 8
  %t3889 = and i64 %t3888, 7
  %t3890 = icmp eq i64 %t3889, 0
  br i1 %t3890, label %fixfast901, label %fixslow902
fixfast901:
  %t3891 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3892 = extractvalue {i64, i1} %t3891, 0
  %t3893 = extractvalue {i64, i1} %t3891, 1
  br i1 %t3893, label %fixslow902, label %fixmerge903
fixslow902:
  %t3894 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge903
fixmerge903:
  %t3895 = phi i64 [ %t3892, %fixfast901 ], [ %t3894, %fixslow902 ]
  %t3896 = musttail call fastcc i64 @"scheme.base:code_877"(i64 %self, i64 1, i64 %t3895, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3896
}

define fastcc i64 @"scheme.base:code_875"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3897 = icmp eq i64 %argc, 2
  br i1 %t3897, label %argok905, label %arityerr904
arityerr904:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.299)
  unreachable
argok905:
  %t3898 = call i64 @rt_null_p(i64 %a0)
  %t3899 = icmp ne i64 %t3898, 1
  br i1 %t3899, label %then906, label %else907
then906:
  %t3900 = and i64 %self, -8
  %t3901 = inttoptr i64 %t3900 to ptr
  %t3902 = getelementptr i64, ptr %t3901, i64 1
  %t3903 = load i64, ptr %t3902
  ret i64 %t3903
else907:
  %t3904 = call i64 @rt_car(i64 %a0)
  %t3905 = call i64 @rt_vector_length(i64 %t3904)
  %t3906 = call ptr @rt_alloc_words(i64 8)
  %t3907 = ptrtoint ptr %t3906 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_877" to i64), ptr %t3906
  %t3908 = or i64 %t3907, 4
  %t3909 = getelementptr i64, ptr %t3906, i64 1
  store i64 %t3905, ptr %t3909
  %t3910 = and i64 %self, -8
  %t3911 = inttoptr i64 %t3910 to ptr
  %t3912 = getelementptr i64, ptr %t3911, i64 2
  %t3913 = load i64, ptr %t3912
  %t3914 = getelementptr i64, ptr %t3906, i64 2
  store i64 %t3913, ptr %t3914
  %t3915 = getelementptr i64, ptr %t3906, i64 3
  store i64 %a0, ptr %t3915
  %t3916 = getelementptr i64, ptr %t3906, i64 4
  store i64 %a1, ptr %t3916
  %t3917 = and i64 %self, -8
  %t3918 = inttoptr i64 %t3917 to ptr
  %t3919 = getelementptr i64, ptr %t3918, i64 1
  %t3920 = load i64, ptr %t3919
  %t3921 = getelementptr i64, ptr %t3906, i64 5
  store i64 %t3920, ptr %t3921
  %t3922 = getelementptr i64, ptr %t3906, i64 6
  store i64 %t3904, ptr %t3922
  %t3923 = getelementptr i64, ptr %t3906, i64 7
  store i64 %t3908, ptr %t3923
  %t3924 = musttail call fastcc i64 @"scheme.base:code_877"(i64 %t3908, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3924
}

define fastcc i64 @"scheme.base:code:vector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3925 = icmp sge i64 %argc, 0
  br i1 %t3925, label %argok909, label %arityerr908
arityerr908:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.301)
  unreachable
argok909:
  %t3926 = call ptr @rt_alloc_words(i64 8)
  %t3927 = getelementptr i64, ptr %t3926, i64 0
  store i64 %a0, ptr %t3927
  %t3928 = getelementptr i64, ptr %t3926, i64 1
  store i64 %a1, ptr %t3928
  %t3929 = getelementptr i64, ptr %t3926, i64 2
  store i64 %a2, ptr %t3929
  %t3930 = getelementptr i64, ptr %t3926, i64 3
  store i64 %a3, ptr %t3930
  %t3931 = getelementptr i64, ptr %t3926, i64 4
  store i64 %a4, ptr %t3931
  %t3932 = getelementptr i64, ptr %t3926, i64 5
  store i64 %a5, ptr %t3932
  %t3933 = getelementptr i64, ptr %t3926, i64 6
  store i64 %a6, ptr %t3933
  %t3934 = getelementptr i64, ptr %t3926, i64 7
  store i64 %a7, ptr %t3934
  %t3935 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t3926, ptr %overflow)
  %t3936 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t3936)
  %t3937 = and i64 %t3936, -8
  %t3938 = inttoptr i64 %t3937 to ptr
  %t3939 = load i64, ptr %t3938
  %t3940 = inttoptr i64 %t3939 to ptr
  %t3941 = call fastcc i64%t3940(i64 %t3936, i64 1, i64 %t3935, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3942 = call i64 @rt_make_vector(i64 %t3941, i64 0)
  %t3943 = call ptr @rt_alloc_words(i64 3)
  %t3944 = ptrtoint ptr %t3943 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_875" to i64), ptr %t3943
  %t3945 = or i64 %t3944, 4
  %t3946 = getelementptr i64, ptr %t3943, i64 1
  store i64 %t3942, ptr %t3946
  %t3947 = getelementptr i64, ptr %t3943, i64 2
  store i64 %t3945, ptr %t3947
  %t3948 = musttail call fastcc i64 @"scheme.base:code_875"(i64 %t3945, i64 2, i64 %t3935, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3948
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3949 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t3949)
  %t3950 = and i64 %t3949, -8
  %t3951 = inttoptr i64 %t3950 to ptr
  %t3952 = load i64, ptr %t3951
  %t3953 = inttoptr i64 %t3952 to ptr
  %t3954 = call fastcc i64%t3953(i64 %t3949, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3955 = call i64 @rt_make_vector(i64 %t3954, i64 0)
  %t3956 = call ptr @rt_alloc_words(i64 3)
  %t3957 = ptrtoint ptr %t3956 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_875" to i64), ptr %t3956
  %t3958 = or i64 %t3957, 4
  %t3959 = getelementptr i64, ptr %t3956, i64 1
  store i64 %t3955, ptr %t3959
  %t3960 = getelementptr i64, ptr %t3956, i64 2
  store i64 %t3958, ptr %t3960
  %t3961 = musttail call fastcc i64 @"scheme.base:code_875"(i64 %t3958, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3961
}

define fastcc i64 @"scheme.base:code:vec-total"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3966 = icmp eq i64 %argc, 1
  br i1 %t3966, label %argok911, label %arityerr910
arityerr910:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.303)
  unreachable
argok911:
  %t3967 = call i64 @rt_null_p(i64 %a0)
  %t3968 = icmp ne i64 %t3967, 1
  br i1 %t3968, label %then912, label %else913
then912:
  ret i64 0
else913:
  %t3969 = call i64 @rt_car(i64 %a0)
  %t3970 = call i64 @rt_vector_length(i64 %t3969)
  %t3971 = call i64 @rt_cdr(i64 %a0)
  %t3972 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t3972)
  %t3973 = and i64 %t3972, -8
  %t3974 = inttoptr i64 %t3973 to ptr
  %t3975 = load i64, ptr %t3974
  %t3976 = inttoptr i64 %t3975 to ptr
  %t3977 = call fastcc i64%t3976(i64 %t3972, i64 1, i64 %t3971, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3978 = or i64 %t3970, %t3977
  %t3979 = and i64 %t3978, 7
  %t3980 = icmp eq i64 %t3979, 0
  br i1 %t3980, label %fixfast914, label %fixslow915
fixfast914:
  %t3981 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t3970, i64 %t3977)
  %t3982 = extractvalue {i64, i1} %t3981, 0
  %t3983 = extractvalue {i64, i1} %t3981, 1
  br i1 %t3983, label %fixslow915, label %fixmerge916
fixslow915:
  %t3984 = call i64 @rt_add(i64 %t3970, i64 %t3977)
  br label %fixmerge916
fixmerge916:
  %t3985 = phi i64 [ %t3982, %fixfast914 ], [ %t3984, %fixslow915 ]
  ret i64 %t3985
}

define fastcc i64 @"scheme.base:code_892"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3990 = icmp eq i64 %argc, 1
  br i1 %t3990, label %argok918, label %arityerr917
arityerr917:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.305)
  unreachable
argok918:
  %t3991 = and i64 %self, -8
  %t3992 = inttoptr i64 %t3991 to ptr
  %t3993 = getelementptr i64, ptr %t3992, i64 1
  %t3994 = load i64, ptr %t3993
  %t3995 = or i64 %a0, %t3994
  %t3996 = and i64 %t3995, 7
  %t3997 = icmp eq i64 %t3996, 0
  br i1 %t3997, label %fixfast919, label %fixslow920
fixfast919:
  %t3998 = icmp eq i64 %a0, %t3994
  %t3999 = select i1 %t3998, i64 257, i64 1
  br label %fixmerge921
fixslow920:
  %t4000 = call i64 @rt_num_eq(i64 %a0, i64 %t3994)
  br label %fixmerge921
fixmerge921:
  %t4001 = phi i64 [ %t3999, %fixfast919 ], [ %t4000, %fixslow920 ]
  %t4002 = icmp ne i64 %t4001, 1
  br i1 %t4002, label %then922, label %else923
then922:
  %t4003 = load i64, ptr @"emit.internal:void"
  %t4004 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4003, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4004
else923:
  %t4005 = and i64 %self, -8
  %t4006 = inttoptr i64 %t4005 to ptr
  %t4007 = getelementptr i64, ptr %t4006, i64 2
  %t4008 = load i64, ptr %t4007
  %t4009 = and i64 %self, -8
  %t4010 = inttoptr i64 %t4009 to ptr
  %t4011 = getelementptr i64, ptr %t4010, i64 3
  %t4012 = load i64, ptr %t4011
  %t4013 = call i64 @rt_vector_set(i64 %t4008, i64 %a0, i64 %t4012)
  %t4014 = or i64 %a0, 8
  %t4015 = and i64 %t4014, 7
  %t4016 = icmp eq i64 %t4015, 0
  br i1 %t4016, label %fixfast924, label %fixslow925
fixfast924:
  %t4017 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4018 = extractvalue {i64, i1} %t4017, 0
  %t4019 = extractvalue {i64, i1} %t4017, 1
  br i1 %t4019, label %fixslow925, label %fixmerge926
fixslow925:
  %t4020 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge926
fixmerge926:
  %t4021 = phi i64 [ %t4018, %fixfast924 ], [ %t4020, %fixslow925 ]
  %t4022 = musttail call fastcc i64 @"scheme.base:code_892"(i64 %self, i64 1, i64 %t4021, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4022
}

define fastcc i64 @"scheme.base:code:vector-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4023 = icmp sge i64 %argc, 2
  br i1 %t4023, label %argok928, label %arityerr927
arityerr927:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.307)
  unreachable
argok928:
  %t4024 = call ptr @rt_alloc_words(i64 8)
  %t4025 = getelementptr i64, ptr %t4024, i64 0
  store i64 %a0, ptr %t4025
  %t4026 = getelementptr i64, ptr %t4024, i64 1
  store i64 %a1, ptr %t4026
  %t4027 = getelementptr i64, ptr %t4024, i64 2
  store i64 %a2, ptr %t4027
  %t4028 = getelementptr i64, ptr %t4024, i64 3
  store i64 %a3, ptr %t4028
  %t4029 = getelementptr i64, ptr %t4024, i64 4
  store i64 %a4, ptr %t4029
  %t4030 = getelementptr i64, ptr %t4024, i64 5
  store i64 %a5, ptr %t4030
  %t4031 = getelementptr i64, ptr %t4024, i64 6
  store i64 %a6, ptr %t4031
  %t4032 = getelementptr i64, ptr %t4024, i64 7
  store i64 %a7, ptr %t4032
  %t4033 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t4024, ptr %overflow)
  %t4034 = call i64 @rt_vector_length(i64 %a0)
  %t4035 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4035)
  %t4036 = and i64 %t4035, -8
  %t4037 = inttoptr i64 %t4036 to ptr
  %t4038 = load i64, ptr %t4037
  %t4039 = inttoptr i64 %t4038 to ptr
  %t4040 = call fastcc i64%t4039(i64 %t4035, i64 1, i64 %t4033, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4041 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4041)
  %t4042 = and i64 %t4041, -8
  %t4043 = inttoptr i64 %t4042 to ptr
  %t4044 = load i64, ptr %t4043
  %t4045 = inttoptr i64 %t4044 to ptr
  %t4046 = call fastcc i64%t4045(i64 %t4041, i64 2, i64 %t4033, i64 %t4034, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4047 = call i64 @rt_intern(ptr @.str.sym.308)
  %t4048 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4048)
  %t4049 = and i64 %t4048, -8
  %t4050 = inttoptr i64 %t4049 to ptr
  %t4051 = load i64, ptr %t4050
  %t4052 = inttoptr i64 %t4051 to ptr
  %t4053 = call fastcc i64%t4052(i64 %t4048, i64 4, i64 %t4047, i64 %t4040, i64 %t4046, i64 %t4034, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4054 = call ptr @rt_alloc_words(i64 5)
  %t4055 = ptrtoint ptr %t4054 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_892" to i64), ptr %t4054
  %t4056 = or i64 %t4055, 4
  %t4057 = getelementptr i64, ptr %t4054, i64 1
  store i64 %t4046, ptr %t4057
  %t4058 = getelementptr i64, ptr %t4054, i64 2
  store i64 %a0, ptr %t4058
  %t4059 = getelementptr i64, ptr %t4054, i64 3
  store i64 %a1, ptr %t4059
  %t4060 = getelementptr i64, ptr %t4054, i64 4
  store i64 %t4056, ptr %t4060
  %t4061 = musttail call fastcc i64 @"scheme.base:code_892"(i64 %t4056, i64 1, i64 %t4040, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4061
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4062 = call i64 @rt_vector_length(i64 %a0)
  %t4063 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4063)
  %t4064 = and i64 %t4063, -8
  %t4065 = inttoptr i64 %t4064 to ptr
  %t4066 = load i64, ptr %t4065
  %t4067 = inttoptr i64 %t4066 to ptr
  %t4068 = call fastcc i64%t4067(i64 %t4063, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4069 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4069)
  %t4070 = and i64 %t4069, -8
  %t4071 = inttoptr i64 %t4070 to ptr
  %t4072 = load i64, ptr %t4071
  %t4073 = inttoptr i64 %t4072 to ptr
  %t4074 = call fastcc i64%t4073(i64 %t4069, i64 2, i64 2, i64 %t4062, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4075 = call i64 @rt_intern(ptr @.str.sym.308)
  %t4076 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4076)
  %t4077 = and i64 %t4076, -8
  %t4078 = inttoptr i64 %t4077 to ptr
  %t4079 = load i64, ptr %t4078
  %t4080 = inttoptr i64 %t4079 to ptr
  %t4081 = call fastcc i64%t4080(i64 %t4076, i64 4, i64 %t4075, i64 %t4068, i64 %t4074, i64 %t4062, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4082 = call ptr @rt_alloc_words(i64 5)
  %t4083 = ptrtoint ptr %t4082 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_892" to i64), ptr %t4082
  %t4084 = or i64 %t4083, 4
  %t4085 = getelementptr i64, ptr %t4082, i64 1
  store i64 %t4074, ptr %t4085
  %t4086 = getelementptr i64, ptr %t4082, i64 2
  store i64 %a0, ptr %t4086
  %t4087 = getelementptr i64, ptr %t4082, i64 3
  store i64 %a1, ptr %t4087
  %t4088 = getelementptr i64, ptr %t4082, i64 4
  store i64 %t4084, ptr %t4088
  %t4089 = musttail call fastcc i64 @"scheme.base:code_892"(i64 %t4084, i64 1, i64 %t4068, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4089
}

define fastcc i64 @"scheme.base:code_912"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4094 = icmp eq i64 %argc, 1
  br i1 %t4094, label %argok930, label %arityerr929
arityerr929:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.310)
  unreachable
argok930:
  %t4095 = or i64 %a0, 0
  %t4096 = and i64 %t4095, 7
  %t4097 = icmp eq i64 %t4096, 0
  br i1 %t4097, label %fixfast931, label %fixslow932
fixfast931:
  %t4098 = icmp slt i64 %a0, 0
  %t4099 = select i1 %t4098, i64 257, i64 1
  br label %fixmerge933
fixslow932:
  %t4100 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge933
fixmerge933:
  %t4101 = phi i64 [ %t4099, %fixfast931 ], [ %t4100, %fixslow932 ]
  %t4102 = icmp ne i64 %t4101, 1
  br i1 %t4102, label %then934, label %else935
then934:
  %t4103 = load i64, ptr @"emit.internal:void"
  %t4104 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4103, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4104
else935:
  %t4105 = and i64 %self, -8
  %t4106 = inttoptr i64 %t4105 to ptr
  %t4107 = getelementptr i64, ptr %t4106, i64 1
  %t4108 = load i64, ptr %t4107
  %t4109 = and i64 %self, -8
  %t4110 = inttoptr i64 %t4109 to ptr
  %t4111 = getelementptr i64, ptr %t4110, i64 2
  %t4112 = load i64, ptr %t4111
  %t4113 = or i64 %t4112, %a0
  %t4114 = and i64 %t4113, 7
  %t4115 = icmp eq i64 %t4114, 0
  br i1 %t4115, label %fixfast936, label %fixslow937
fixfast936:
  %t4116 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4112, i64 %a0)
  %t4117 = extractvalue {i64, i1} %t4116, 0
  %t4118 = extractvalue {i64, i1} %t4116, 1
  br i1 %t4118, label %fixslow937, label %fixmerge938
fixslow937:
  %t4119 = call i64 @rt_add(i64 %t4112, i64 %a0)
  br label %fixmerge938
fixmerge938:
  %t4120 = phi i64 [ %t4117, %fixfast936 ], [ %t4119, %fixslow937 ]
  %t4121 = and i64 %self, -8
  %t4122 = inttoptr i64 %t4121 to ptr
  %t4123 = getelementptr i64, ptr %t4122, i64 3
  %t4124 = load i64, ptr %t4123
  %t4125 = and i64 %self, -8
  %t4126 = inttoptr i64 %t4125 to ptr
  %t4127 = getelementptr i64, ptr %t4126, i64 4
  %t4128 = load i64, ptr %t4127
  %t4129 = or i64 %t4128, %a0
  %t4130 = and i64 %t4129, 7
  %t4131 = icmp eq i64 %t4130, 0
  br i1 %t4131, label %fixfast939, label %fixslow940
fixfast939:
  %t4132 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4128, i64 %a0)
  %t4133 = extractvalue {i64, i1} %t4132, 0
  %t4134 = extractvalue {i64, i1} %t4132, 1
  br i1 %t4134, label %fixslow940, label %fixmerge941
fixslow940:
  %t4135 = call i64 @rt_add(i64 %t4128, i64 %a0)
  br label %fixmerge941
fixmerge941:
  %t4136 = phi i64 [ %t4133, %fixfast939 ], [ %t4135, %fixslow940 ]
  %t4137 = call i64 @rt_vector_ref(i64 %t4124, i64 %t4136)
  %t4138 = call i64 @rt_vector_set(i64 %t4108, i64 %t4120, i64 %t4137)
  %t4139 = or i64 %a0, 8
  %t4140 = and i64 %t4139, 7
  %t4141 = icmp eq i64 %t4140, 0
  br i1 %t4141, label %fixfast942, label %fixslow943
fixfast942:
  %t4142 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t4143 = extractvalue {i64, i1} %t4142, 0
  %t4144 = extractvalue {i64, i1} %t4142, 1
  br i1 %t4144, label %fixslow943, label %fixmerge944
fixslow943:
  %t4145 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge944
fixmerge944:
  %t4146 = phi i64 [ %t4143, %fixfast942 ], [ %t4145, %fixslow943 ]
  %t4147 = musttail call fastcc i64 @"scheme.base:code_912"(i64 %self, i64 1, i64 %t4146, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4147
}

define fastcc i64 @"scheme.base:code_914"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4148 = icmp eq i64 %argc, 1
  br i1 %t4148, label %argok946, label %arityerr945
arityerr945:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.312)
  unreachable
argok946:
  %t4149 = and i64 %self, -8
  %t4150 = inttoptr i64 %t4149 to ptr
  %t4151 = getelementptr i64, ptr %t4150, i64 1
  %t4152 = load i64, ptr %t4151
  %t4153 = and i64 %self, -8
  %t4154 = inttoptr i64 %t4153 to ptr
  %t4155 = getelementptr i64, ptr %t4154, i64 2
  %t4156 = load i64, ptr %t4155
  %t4157 = or i64 %t4152, %t4156
  %t4158 = and i64 %t4157, 7
  %t4159 = icmp eq i64 %t4158, 0
  br i1 %t4159, label %fixfast947, label %fixslow948
fixfast947:
  %t4160 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4152, i64 %t4156)
  %t4161 = extractvalue {i64, i1} %t4160, 0
  %t4162 = extractvalue {i64, i1} %t4160, 1
  br i1 %t4162, label %fixslow948, label %fixmerge949
fixslow948:
  %t4163 = call i64 @rt_sub(i64 %t4152, i64 %t4156)
  br label %fixmerge949
fixmerge949:
  %t4164 = phi i64 [ %t4161, %fixfast947 ], [ %t4163, %fixslow948 ]
  %t4165 = or i64 %a0, %t4164
  %t4166 = and i64 %t4165, 7
  %t4167 = icmp eq i64 %t4166, 0
  br i1 %t4167, label %fixfast950, label %fixslow951
fixfast950:
  %t4168 = icmp eq i64 %a0, %t4164
  %t4169 = select i1 %t4168, i64 257, i64 1
  br label %fixmerge952
fixslow951:
  %t4170 = call i64 @rt_num_eq(i64 %a0, i64 %t4164)
  br label %fixmerge952
fixmerge952:
  %t4171 = phi i64 [ %t4169, %fixfast950 ], [ %t4170, %fixslow951 ]
  %t4172 = icmp ne i64 %t4171, 1
  br i1 %t4172, label %then953, label %else954
then953:
  %t4173 = load i64, ptr @"emit.internal:void"
  %t4174 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4173, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4174
else954:
  %t4175 = and i64 %self, -8
  %t4176 = inttoptr i64 %t4175 to ptr
  %t4177 = getelementptr i64, ptr %t4176, i64 3
  %t4178 = load i64, ptr %t4177
  %t4179 = and i64 %self, -8
  %t4180 = inttoptr i64 %t4179 to ptr
  %t4181 = getelementptr i64, ptr %t4180, i64 4
  %t4182 = load i64, ptr %t4181
  %t4183 = or i64 %t4182, %a0
  %t4184 = and i64 %t4183, 7
  %t4185 = icmp eq i64 %t4184, 0
  br i1 %t4185, label %fixfast955, label %fixslow956
fixfast955:
  %t4186 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4182, i64 %a0)
  %t4187 = extractvalue {i64, i1} %t4186, 0
  %t4188 = extractvalue {i64, i1} %t4186, 1
  br i1 %t4188, label %fixslow956, label %fixmerge957
fixslow956:
  %t4189 = call i64 @rt_add(i64 %t4182, i64 %a0)
  br label %fixmerge957
fixmerge957:
  %t4190 = phi i64 [ %t4187, %fixfast955 ], [ %t4189, %fixslow956 ]
  %t4191 = and i64 %self, -8
  %t4192 = inttoptr i64 %t4191 to ptr
  %t4193 = getelementptr i64, ptr %t4192, i64 5
  %t4194 = load i64, ptr %t4193
  %t4195 = and i64 %self, -8
  %t4196 = inttoptr i64 %t4195 to ptr
  %t4197 = getelementptr i64, ptr %t4196, i64 2
  %t4198 = load i64, ptr %t4197
  %t4199 = or i64 %t4198, %a0
  %t4200 = and i64 %t4199, 7
  %t4201 = icmp eq i64 %t4200, 0
  br i1 %t4201, label %fixfast958, label %fixslow959
fixfast958:
  %t4202 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4198, i64 %a0)
  %t4203 = extractvalue {i64, i1} %t4202, 0
  %t4204 = extractvalue {i64, i1} %t4202, 1
  br i1 %t4204, label %fixslow959, label %fixmerge960
fixslow959:
  %t4205 = call i64 @rt_add(i64 %t4198, i64 %a0)
  br label %fixmerge960
fixmerge960:
  %t4206 = phi i64 [ %t4203, %fixfast958 ], [ %t4205, %fixslow959 ]
  %t4207 = call i64 @rt_vector_ref(i64 %t4194, i64 %t4206)
  %t4208 = call i64 @rt_vector_set(i64 %t4178, i64 %t4190, i64 %t4207)
  %t4209 = or i64 %a0, 8
  %t4210 = and i64 %t4209, 7
  %t4211 = icmp eq i64 %t4210, 0
  br i1 %t4211, label %fixfast961, label %fixslow962
fixfast961:
  %t4212 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4213 = extractvalue {i64, i1} %t4212, 0
  %t4214 = extractvalue {i64, i1} %t4212, 1
  br i1 %t4214, label %fixslow962, label %fixmerge963
fixslow962:
  %t4215 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge963
fixmerge963:
  %t4216 = phi i64 [ %t4213, %fixfast961 ], [ %t4215, %fixslow962 ]
  %t4217 = musttail call fastcc i64 @"scheme.base:code_914"(i64 %self, i64 1, i64 %t4216, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4217
}

define fastcc i64 @"scheme.base:code:vector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4218 = icmp sge i64 %argc, 3
  br i1 %t4218, label %argok965, label %arityerr964
arityerr964:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.314)
  unreachable
argok965:
  %t4219 = call ptr @rt_alloc_words(i64 8)
  %t4220 = getelementptr i64, ptr %t4219, i64 0
  store i64 %a0, ptr %t4220
  %t4221 = getelementptr i64, ptr %t4219, i64 1
  store i64 %a1, ptr %t4221
  %t4222 = getelementptr i64, ptr %t4219, i64 2
  store i64 %a2, ptr %t4222
  %t4223 = getelementptr i64, ptr %t4219, i64 3
  store i64 %a3, ptr %t4223
  %t4224 = getelementptr i64, ptr %t4219, i64 4
  store i64 %a4, ptr %t4224
  %t4225 = getelementptr i64, ptr %t4219, i64 5
  store i64 %a5, ptr %t4225
  %t4226 = getelementptr i64, ptr %t4219, i64 6
  store i64 %a6, ptr %t4226
  %t4227 = getelementptr i64, ptr %t4219, i64 7
  store i64 %a7, ptr %t4227
  %t4228 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %t4219, ptr %overflow)
  %t4229 = call i64 @rt_vector_length(i64 %a2)
  %t4230 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4230)
  %t4231 = and i64 %t4230, -8
  %t4232 = inttoptr i64 %t4231 to ptr
  %t4233 = load i64, ptr %t4232
  %t4234 = inttoptr i64 %t4233 to ptr
  %t4235 = call fastcc i64%t4234(i64 %t4230, i64 1, i64 %t4228, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4236 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4236)
  %t4237 = and i64 %t4236, -8
  %t4238 = inttoptr i64 %t4237 to ptr
  %t4239 = load i64, ptr %t4238
  %t4240 = inttoptr i64 %t4239 to ptr
  %t4241 = call fastcc i64%t4240(i64 %t4236, i64 2, i64 %t4228, i64 %t4229, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4242 = call i64 @rt_intern(ptr @.str.sym.315)
  %t4243 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4243)
  %t4244 = and i64 %t4243, -8
  %t4245 = inttoptr i64 %t4244 to ptr
  %t4246 = load i64, ptr %t4245
  %t4247 = inttoptr i64 %t4246 to ptr
  %t4248 = call fastcc i64%t4247(i64 %t4243, i64 4, i64 %t4242, i64 %t4235, i64 %t4241, i64 %t4229, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4249 = call i64 @rt_intern(ptr @.str.sym.315)
  %t4250 = or i64 %t4241, %t4235
  %t4251 = and i64 %t4250, 7
  %t4252 = icmp eq i64 %t4251, 0
  br i1 %t4252, label %fixfast966, label %fixslow967
fixfast966:
  %t4253 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4241, i64 %t4235)
  %t4254 = extractvalue {i64, i1} %t4253, 0
  %t4255 = extractvalue {i64, i1} %t4253, 1
  br i1 %t4255, label %fixslow967, label %fixmerge968
fixslow967:
  %t4256 = call i64 @rt_sub(i64 %t4241, i64 %t4235)
  br label %fixmerge968
fixmerge968:
  %t4257 = phi i64 [ %t4254, %fixfast966 ], [ %t4256, %fixslow967 ]
  %t4258 = or i64 %a1, %t4257
  %t4259 = and i64 %t4258, 7
  %t4260 = icmp eq i64 %t4259, 0
  br i1 %t4260, label %fixfast969, label %fixslow970
fixfast969:
  %t4261 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t4257)
  %t4262 = extractvalue {i64, i1} %t4261, 0
  %t4263 = extractvalue {i64, i1} %t4261, 1
  br i1 %t4263, label %fixslow970, label %fixmerge971
fixslow970:
  %t4264 = call i64 @rt_add(i64 %a1, i64 %t4257)
  br label %fixmerge971
fixmerge971:
  %t4265 = phi i64 [ %t4262, %fixfast969 ], [ %t4264, %fixslow970 ]
  %t4266 = call i64 @rt_vector_length(i64 %a0)
  %t4267 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4267)
  %t4268 = and i64 %t4267, -8
  %t4269 = inttoptr i64 %t4268 to ptr
  %t4270 = load i64, ptr %t4269
  %t4271 = inttoptr i64 %t4270 to ptr
  %t4272 = call fastcc i64%t4271(i64 %t4267, i64 4, i64 %t4249, i64 %a1, i64 %t4265, i64 %t4266, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4273 = or i64 %t4235, %a1
  %t4274 = and i64 %t4273, 7
  %t4275 = icmp eq i64 %t4274, 0
  br i1 %t4275, label %fixfast972, label %fixslow973
fixfast972:
  %t4276 = icmp slt i64 %t4235, %a1
  %t4277 = select i1 %t4276, i64 257, i64 1
  br label %fixmerge974
fixslow973:
  %t4278 = call i64 @rt_lt(i64 %t4235, i64 %a1)
  br label %fixmerge974
fixmerge974:
  %t4279 = phi i64 [ %t4277, %fixfast972 ], [ %t4278, %fixslow973 ]
  %t4280 = icmp ne i64 %t4279, 1
  br i1 %t4280, label %then975, label %else976
then975:
  %t4281 = call ptr @rt_alloc_words(i64 6)
  %t4282 = ptrtoint ptr %t4281 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_912" to i64), ptr %t4281
  %t4283 = or i64 %t4282, 4
  %t4284 = getelementptr i64, ptr %t4281, i64 1
  store i64 %a0, ptr %t4284
  %t4285 = getelementptr i64, ptr %t4281, i64 2
  store i64 %a1, ptr %t4285
  %t4286 = getelementptr i64, ptr %t4281, i64 3
  store i64 %a2, ptr %t4286
  %t4287 = getelementptr i64, ptr %t4281, i64 4
  store i64 %t4235, ptr %t4287
  %t4288 = getelementptr i64, ptr %t4281, i64 5
  store i64 %t4283, ptr %t4288
  %t4289 = or i64 %t4241, %t4235
  %t4290 = and i64 %t4289, 7
  %t4291 = icmp eq i64 %t4290, 0
  br i1 %t4291, label %fixfast977, label %fixslow978
fixfast977:
  %t4292 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4241, i64 %t4235)
  %t4293 = extractvalue {i64, i1} %t4292, 0
  %t4294 = extractvalue {i64, i1} %t4292, 1
  br i1 %t4294, label %fixslow978, label %fixmerge979
fixslow978:
  %t4295 = call i64 @rt_sub(i64 %t4241, i64 %t4235)
  br label %fixmerge979
fixmerge979:
  %t4296 = phi i64 [ %t4293, %fixfast977 ], [ %t4295, %fixslow978 ]
  %t4297 = or i64 %t4296, 8
  %t4298 = and i64 %t4297, 7
  %t4299 = icmp eq i64 %t4298, 0
  br i1 %t4299, label %fixfast980, label %fixslow981
fixfast980:
  %t4300 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4296, i64 8)
  %t4301 = extractvalue {i64, i1} %t4300, 0
  %t4302 = extractvalue {i64, i1} %t4300, 1
  br i1 %t4302, label %fixslow981, label %fixmerge982
fixslow981:
  %t4303 = call i64 @rt_sub(i64 %t4296, i64 8)
  br label %fixmerge982
fixmerge982:
  %t4304 = phi i64 [ %t4301, %fixfast980 ], [ %t4303, %fixslow981 ]
  %t4305 = musttail call fastcc i64 @"scheme.base:code_912"(i64 %t4283, i64 1, i64 %t4304, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4305
else976:
  %t4306 = call ptr @rt_alloc_words(i64 7)
  %t4307 = ptrtoint ptr %t4306 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_914" to i64), ptr %t4306
  %t4308 = or i64 %t4307, 4
  %t4309 = getelementptr i64, ptr %t4306, i64 1
  store i64 %t4241, ptr %t4309
  %t4310 = getelementptr i64, ptr %t4306, i64 2
  store i64 %t4235, ptr %t4310
  %t4311 = getelementptr i64, ptr %t4306, i64 3
  store i64 %a0, ptr %t4311
  %t4312 = getelementptr i64, ptr %t4306, i64 4
  store i64 %a1, ptr %t4312
  %t4313 = getelementptr i64, ptr %t4306, i64 5
  store i64 %a2, ptr %t4313
  %t4314 = getelementptr i64, ptr %t4306, i64 6
  store i64 %t4308, ptr %t4314
  %t4315 = musttail call fastcc i64 @"scheme.base:code_914"(i64 %t4308, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4315
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4316 = call i64 @rt_vector_length(i64 %a2)
  %t4317 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4317)
  %t4318 = and i64 %t4317, -8
  %t4319 = inttoptr i64 %t4318 to ptr
  %t4320 = load i64, ptr %t4319
  %t4321 = inttoptr i64 %t4320 to ptr
  %t4322 = call fastcc i64%t4321(i64 %t4317, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4323 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4323)
  %t4324 = and i64 %t4323, -8
  %t4325 = inttoptr i64 %t4324 to ptr
  %t4326 = load i64, ptr %t4325
  %t4327 = inttoptr i64 %t4326 to ptr
  %t4328 = call fastcc i64%t4327(i64 %t4323, i64 2, i64 2, i64 %t4316, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4329 = call i64 @rt_intern(ptr @.str.sym.315)
  %t4330 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4330)
  %t4331 = and i64 %t4330, -8
  %t4332 = inttoptr i64 %t4331 to ptr
  %t4333 = load i64, ptr %t4332
  %t4334 = inttoptr i64 %t4333 to ptr
  %t4335 = call fastcc i64%t4334(i64 %t4330, i64 4, i64 %t4329, i64 %t4322, i64 %t4328, i64 %t4316, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4336 = call i64 @rt_intern(ptr @.str.sym.315)
  %t4337 = or i64 %t4328, %t4322
  %t4338 = and i64 %t4337, 7
  %t4339 = icmp eq i64 %t4338, 0
  br i1 %t4339, label %fixfast983, label %fixslow984
fixfast983:
  %t4340 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4328, i64 %t4322)
  %t4341 = extractvalue {i64, i1} %t4340, 0
  %t4342 = extractvalue {i64, i1} %t4340, 1
  br i1 %t4342, label %fixslow984, label %fixmerge985
fixslow984:
  %t4343 = call i64 @rt_sub(i64 %t4328, i64 %t4322)
  br label %fixmerge985
fixmerge985:
  %t4344 = phi i64 [ %t4341, %fixfast983 ], [ %t4343, %fixslow984 ]
  %t4345 = or i64 %a1, %t4344
  %t4346 = and i64 %t4345, 7
  %t4347 = icmp eq i64 %t4346, 0
  br i1 %t4347, label %fixfast986, label %fixslow987
fixfast986:
  %t4348 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t4344)
  %t4349 = extractvalue {i64, i1} %t4348, 0
  %t4350 = extractvalue {i64, i1} %t4348, 1
  br i1 %t4350, label %fixslow987, label %fixmerge988
fixslow987:
  %t4351 = call i64 @rt_add(i64 %a1, i64 %t4344)
  br label %fixmerge988
fixmerge988:
  %t4352 = phi i64 [ %t4349, %fixfast986 ], [ %t4351, %fixslow987 ]
  %t4353 = call i64 @rt_vector_length(i64 %a0)
  %t4354 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4354)
  %t4355 = and i64 %t4354, -8
  %t4356 = inttoptr i64 %t4355 to ptr
  %t4357 = load i64, ptr %t4356
  %t4358 = inttoptr i64 %t4357 to ptr
  %t4359 = call fastcc i64%t4358(i64 %t4354, i64 4, i64 %t4336, i64 %a1, i64 %t4352, i64 %t4353, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4360 = or i64 %t4322, %a1
  %t4361 = and i64 %t4360, 7
  %t4362 = icmp eq i64 %t4361, 0
  br i1 %t4362, label %fixfast989, label %fixslow990
fixfast989:
  %t4363 = icmp slt i64 %t4322, %a1
  %t4364 = select i1 %t4363, i64 257, i64 1
  br label %fixmerge991
fixslow990:
  %t4365 = call i64 @rt_lt(i64 %t4322, i64 %a1)
  br label %fixmerge991
fixmerge991:
  %t4366 = phi i64 [ %t4364, %fixfast989 ], [ %t4365, %fixslow990 ]
  %t4367 = icmp ne i64 %t4366, 1
  br i1 %t4367, label %then992, label %else993
then992:
  %t4368 = call ptr @rt_alloc_words(i64 6)
  %t4369 = ptrtoint ptr %t4368 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_912" to i64), ptr %t4368
  %t4370 = or i64 %t4369, 4
  %t4371 = getelementptr i64, ptr %t4368, i64 1
  store i64 %a0, ptr %t4371
  %t4372 = getelementptr i64, ptr %t4368, i64 2
  store i64 %a1, ptr %t4372
  %t4373 = getelementptr i64, ptr %t4368, i64 3
  store i64 %a2, ptr %t4373
  %t4374 = getelementptr i64, ptr %t4368, i64 4
  store i64 %t4322, ptr %t4374
  %t4375 = getelementptr i64, ptr %t4368, i64 5
  store i64 %t4370, ptr %t4375
  %t4376 = or i64 %t4328, %t4322
  %t4377 = and i64 %t4376, 7
  %t4378 = icmp eq i64 %t4377, 0
  br i1 %t4378, label %fixfast994, label %fixslow995
fixfast994:
  %t4379 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4328, i64 %t4322)
  %t4380 = extractvalue {i64, i1} %t4379, 0
  %t4381 = extractvalue {i64, i1} %t4379, 1
  br i1 %t4381, label %fixslow995, label %fixmerge996
fixslow995:
  %t4382 = call i64 @rt_sub(i64 %t4328, i64 %t4322)
  br label %fixmerge996
fixmerge996:
  %t4383 = phi i64 [ %t4380, %fixfast994 ], [ %t4382, %fixslow995 ]
  %t4384 = or i64 %t4383, 8
  %t4385 = and i64 %t4384, 7
  %t4386 = icmp eq i64 %t4385, 0
  br i1 %t4386, label %fixfast997, label %fixslow998
fixfast997:
  %t4387 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4383, i64 8)
  %t4388 = extractvalue {i64, i1} %t4387, 0
  %t4389 = extractvalue {i64, i1} %t4387, 1
  br i1 %t4389, label %fixslow998, label %fixmerge999
fixslow998:
  %t4390 = call i64 @rt_sub(i64 %t4383, i64 8)
  br label %fixmerge999
fixmerge999:
  %t4391 = phi i64 [ %t4388, %fixfast997 ], [ %t4390, %fixslow998 ]
  %t4392 = musttail call fastcc i64 @"scheme.base:code_912"(i64 %t4370, i64 1, i64 %t4391, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4392
else993:
  %t4393 = call ptr @rt_alloc_words(i64 7)
  %t4394 = ptrtoint ptr %t4393 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_914" to i64), ptr %t4393
  %t4395 = or i64 %t4394, 4
  %t4396 = getelementptr i64, ptr %t4393, i64 1
  store i64 %t4328, ptr %t4396
  %t4397 = getelementptr i64, ptr %t4393, i64 2
  store i64 %t4322, ptr %t4397
  %t4398 = getelementptr i64, ptr %t4393, i64 3
  store i64 %a0, ptr %t4398
  %t4399 = getelementptr i64, ptr %t4393, i64 4
  store i64 %a1, ptr %t4399
  %t4400 = getelementptr i64, ptr %t4393, i64 5
  store i64 %a2, ptr %t4400
  %t4401 = getelementptr i64, ptr %t4393, i64 6
  store i64 %t4395, ptr %t4401
  %t4402 = musttail call fastcc i64 @"scheme.base:code_914"(i64 %t4395, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4402
}

define fastcc i64 @"scheme.base:code_933"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4407 = icmp eq i64 %argc, 1
  br i1 %t4407, label %argok1001, label %arityerr1000
arityerr1000:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.317)
  unreachable
argok1001:
  %t4408 = and i64 %self, -8
  %t4409 = inttoptr i64 %t4408 to ptr
  %t4410 = getelementptr i64, ptr %t4409, i64 1
  %t4411 = load i64, ptr %t4410
  %t4412 = or i64 %a0, %t4411
  %t4413 = and i64 %t4412, 7
  %t4414 = icmp eq i64 %t4413, 0
  br i1 %t4414, label %fixfast1002, label %fixslow1003
fixfast1002:
  %t4415 = icmp eq i64 %a0, %t4411
  %t4416 = select i1 %t4415, i64 257, i64 1
  br label %fixmerge1004
fixslow1003:
  %t4417 = call i64 @rt_num_eq(i64 %a0, i64 %t4411)
  br label %fixmerge1004
fixmerge1004:
  %t4418 = phi i64 [ %t4416, %fixfast1002 ], [ %t4417, %fixslow1003 ]
  %t4419 = icmp ne i64 %t4418, 1
  br i1 %t4419, label %then1005, label %else1006
then1005:
  %t4420 = and i64 %self, -8
  %t4421 = inttoptr i64 %t4420 to ptr
  %t4422 = getelementptr i64, ptr %t4421, i64 2
  %t4423 = load i64, ptr %t4422
  ret i64 %t4423
else1006:
  %t4424 = and i64 %self, -8
  %t4425 = inttoptr i64 %t4424 to ptr
  %t4426 = getelementptr i64, ptr %t4425, i64 2
  %t4427 = load i64, ptr %t4426
  %t4428 = and i64 %self, -8
  %t4429 = inttoptr i64 %t4428 to ptr
  %t4430 = getelementptr i64, ptr %t4429, i64 4
  %t4431 = load i64, ptr %t4430
  %t4432 = call i64 @rt_vector_ref(i64 %t4431, i64 %a0)
  %t4433 = and i64 %self, -8
  %t4434 = inttoptr i64 %t4433 to ptr
  %t4435 = getelementptr i64, ptr %t4434, i64 3
  %t4436 = load i64, ptr %t4435
  call void @rt_check_callable(i64 %t4436)
  %t4437 = and i64 %t4436, -8
  %t4438 = inttoptr i64 %t4437 to ptr
  %t4439 = load i64, ptr %t4438
  %t4440 = inttoptr i64 %t4439 to ptr
  %t4441 = call fastcc i64%t4440(i64 %t4436, i64 1, i64 %t4432, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4442 = call i64 @rt_vector_set(i64 %t4427, i64 %a0, i64 %t4441)
  %t4443 = or i64 %a0, 8
  %t4444 = and i64 %t4443, 7
  %t4445 = icmp eq i64 %t4444, 0
  br i1 %t4445, label %fixfast1007, label %fixslow1008
fixfast1007:
  %t4446 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4447 = extractvalue {i64, i1} %t4446, 0
  %t4448 = extractvalue {i64, i1} %t4446, 1
  br i1 %t4448, label %fixslow1008, label %fixmerge1009
fixslow1008:
  %t4449 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1009
fixmerge1009:
  %t4450 = phi i64 [ %t4447, %fixfast1007 ], [ %t4449, %fixslow1008 ]
  %t4451 = musttail call fastcc i64 @"scheme.base:code_933"(i64 %self, i64 1, i64 %t4450, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4451
}

define fastcc i64 @"scheme.base:code_935"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4452 = icmp eq i64 %argc, 1
  br i1 %t4452, label %argok1011, label %arityerr1010
arityerr1010:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.319)
  unreachable
argok1011:
  %t4453 = and i64 %self, -8
  %t4454 = inttoptr i64 %t4453 to ptr
  %t4455 = getelementptr i64, ptr %t4454, i64 1
  %t4456 = load i64, ptr %t4455
  %t4457 = or i64 %a0, %t4456
  %t4458 = and i64 %t4457, 7
  %t4459 = icmp eq i64 %t4458, 0
  br i1 %t4459, label %fixfast1012, label %fixslow1013
fixfast1012:
  %t4460 = icmp eq i64 %a0, %t4456
  %t4461 = select i1 %t4460, i64 257, i64 1
  br label %fixmerge1014
fixslow1013:
  %t4462 = call i64 @rt_num_eq(i64 %a0, i64 %t4456)
  br label %fixmerge1014
fixmerge1014:
  %t4463 = phi i64 [ %t4461, %fixfast1012 ], [ %t4462, %fixslow1013 ]
  %t4464 = icmp ne i64 %t4463, 1
  br i1 %t4464, label %then1015, label %else1016
then1015:
  %t4465 = and i64 %self, -8
  %t4466 = inttoptr i64 %t4465 to ptr
  %t4467 = getelementptr i64, ptr %t4466, i64 2
  %t4468 = load i64, ptr %t4467
  ret i64 %t4468
else1016:
  %t4469 = and i64 %self, -8
  %t4470 = inttoptr i64 %t4469 to ptr
  %t4471 = getelementptr i64, ptr %t4470, i64 2
  %t4472 = load i64, ptr %t4471
  %t4473 = and i64 %self, -8
  %t4474 = inttoptr i64 %t4473 to ptr
  %t4475 = getelementptr i64, ptr %t4474, i64 4
  %t4476 = load i64, ptr %t4475
  %t4477 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4477)
  %t4478 = and i64 %t4477, -8
  %t4479 = inttoptr i64 %t4478 to ptr
  %t4480 = load i64, ptr %t4479
  %t4481 = inttoptr i64 %t4480 to ptr
  %t4482 = call fastcc i64%t4481(i64 %t4477, i64 2, i64 %t4476, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4483 = and i64 %self, -8
  %t4484 = inttoptr i64 %t4483 to ptr
  %t4485 = getelementptr i64, ptr %t4484, i64 3
  %t4486 = load i64, ptr %t4485
  call void @rt_check_callable(i64 %t4486)
  %t4487 = and i64 %t4486, -8
  %t4488 = inttoptr i64 %t4487 to ptr
  %t4489 = load i64, ptr %t4488
  %t4490 = inttoptr i64 %t4489 to ptr
  %t4491 = call i64 @rt_list_length(i64 %t4482)
  %t4492 = add i64 0, %t4491
  %t4493 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t4482, i64 8)
  %t4505 = getelementptr i64, ptr %t4493, i64 0
  %t4497 = load i64, ptr %t4505
  %t4506 = getelementptr i64, ptr %t4493, i64 1
  %t4498 = load i64, ptr %t4506
  %t4507 = getelementptr i64, ptr %t4493, i64 2
  %t4499 = load i64, ptr %t4507
  %t4508 = getelementptr i64, ptr %t4493, i64 3
  %t4500 = load i64, ptr %t4508
  %t4509 = getelementptr i64, ptr %t4493, i64 4
  %t4501 = load i64, ptr %t4509
  %t4510 = getelementptr i64, ptr %t4493, i64 5
  %t4502 = load i64, ptr %t4510
  %t4511 = getelementptr i64, ptr %t4493, i64 6
  %t4503 = load i64, ptr %t4511
  %t4512 = getelementptr i64, ptr %t4493, i64 7
  %t4504 = load i64, ptr %t4512
  %t4494 = icmp sgt i64 %t4492, 8
  %t4495 = getelementptr i64, ptr %t4493, i64 8
  %t4496 = select i1 %t4494, ptr %t4495, ptr null
  %t4513 = call fastcc i64%t4490(i64 %t4486, i64 %t4492, i64 %t4497, i64 %t4498, i64 %t4499, i64 %t4500, i64 %t4501, i64 %t4502, i64 %t4503, i64 %t4504, ptr %t4496)
  %t4514 = call i64 @rt_vector_set(i64 %t4472, i64 %a0, i64 %t4513)
  %t4515 = or i64 %a0, 8
  %t4516 = and i64 %t4515, 7
  %t4517 = icmp eq i64 %t4516, 0
  br i1 %t4517, label %fixfast1017, label %fixslow1018
fixfast1017:
  %t4518 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4519 = extractvalue {i64, i1} %t4518, 0
  %t4520 = extractvalue {i64, i1} %t4518, 1
  br i1 %t4520, label %fixslow1018, label %fixmerge1019
fixslow1018:
  %t4521 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1019
fixmerge1019:
  %t4522 = phi i64 [ %t4519, %fixfast1017 ], [ %t4521, %fixslow1018 ]
  %t4523 = musttail call fastcc i64 @"scheme.base:code_935"(i64 %self, i64 1, i64 %t4522, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4523
}

define fastcc i64 @"scheme.base:code:vector-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4524 = icmp sge i64 %argc, 2
  br i1 %t4524, label %argok1021, label %arityerr1020
arityerr1020:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.321)
  unreachable
argok1021:
  %t4525 = call ptr @rt_alloc_words(i64 8)
  %t4526 = getelementptr i64, ptr %t4525, i64 0
  store i64 %a0, ptr %t4526
  %t4527 = getelementptr i64, ptr %t4525, i64 1
  store i64 %a1, ptr %t4527
  %t4528 = getelementptr i64, ptr %t4525, i64 2
  store i64 %a2, ptr %t4528
  %t4529 = getelementptr i64, ptr %t4525, i64 3
  store i64 %a3, ptr %t4529
  %t4530 = getelementptr i64, ptr %t4525, i64 4
  store i64 %a4, ptr %t4530
  %t4531 = getelementptr i64, ptr %t4525, i64 5
  store i64 %a5, ptr %t4531
  %t4532 = getelementptr i64, ptr %t4525, i64 6
  store i64 %a6, ptr %t4532
  %t4533 = getelementptr i64, ptr %t4525, i64 7
  store i64 %a7, ptr %t4533
  %t4534 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t4525, ptr %overflow)
  %t4535 = call i64 @rt_null_p(i64 %t4534)
  %t4536 = icmp ne i64 %t4535, 1
  br i1 %t4536, label %then1022, label %else1023
then1022:
  %t4537 = call i64 @rt_vector_length(i64 %a1)
  %t4538 = call i64 @rt_make_vector(i64 %t4537, i64 0)
  %t4539 = call ptr @rt_alloc_words(i64 6)
  %t4540 = ptrtoint ptr %t4539 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_933" to i64), ptr %t4539
  %t4541 = or i64 %t4540, 4
  %t4542 = getelementptr i64, ptr %t4539, i64 1
  store i64 %t4537, ptr %t4542
  %t4543 = getelementptr i64, ptr %t4539, i64 2
  store i64 %t4538, ptr %t4543
  %t4544 = getelementptr i64, ptr %t4539, i64 3
  store i64 %a0, ptr %t4544
  %t4545 = getelementptr i64, ptr %t4539, i64 4
  store i64 %a1, ptr %t4545
  %t4546 = getelementptr i64, ptr %t4539, i64 5
  store i64 %t4541, ptr %t4546
  %t4547 = musttail call fastcc i64 @"scheme.base:code_933"(i64 %t4541, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4547
else1023:
  %t4548 = call i64 @rt_cons(i64 %a1, i64 %t4534)
  %t4549 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4549)
  %t4550 = and i64 %t4549, -8
  %t4551 = inttoptr i64 %t4550 to ptr
  %t4552 = load i64, ptr %t4551
  %t4553 = inttoptr i64 %t4552 to ptr
  %t4554 = call fastcc i64%t4553(i64 %t4549, i64 1, i64 %t4548, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4555 = call i64 @rt_make_vector(i64 %t4554, i64 0)
  %t4556 = call ptr @rt_alloc_words(i64 6)
  %t4557 = ptrtoint ptr %t4556 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_935" to i64), ptr %t4556
  %t4558 = or i64 %t4557, 4
  %t4559 = getelementptr i64, ptr %t4556, i64 1
  store i64 %t4554, ptr %t4559
  %t4560 = getelementptr i64, ptr %t4556, i64 2
  store i64 %t4555, ptr %t4560
  %t4561 = getelementptr i64, ptr %t4556, i64 3
  store i64 %a0, ptr %t4561
  %t4562 = getelementptr i64, ptr %t4556, i64 4
  store i64 %t4548, ptr %t4562
  %t4563 = getelementptr i64, ptr %t4556, i64 5
  store i64 %t4558, ptr %t4563
  %t4564 = musttail call fastcc i64 @"scheme.base:code_935"(i64 %t4558, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4564
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4565 = call i64 @rt_null_p(i64 2)
  %t4566 = icmp ne i64 %t4565, 1
  br i1 %t4566, label %then1024, label %else1025
then1024:
  %t4567 = call i64 @rt_vector_length(i64 %a1)
  %t4568 = call i64 @rt_make_vector(i64 %t4567, i64 0)
  %t4569 = call ptr @rt_alloc_words(i64 6)
  %t4570 = ptrtoint ptr %t4569 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_933" to i64), ptr %t4569
  %t4571 = or i64 %t4570, 4
  %t4572 = getelementptr i64, ptr %t4569, i64 1
  store i64 %t4567, ptr %t4572
  %t4573 = getelementptr i64, ptr %t4569, i64 2
  store i64 %t4568, ptr %t4573
  %t4574 = getelementptr i64, ptr %t4569, i64 3
  store i64 %a0, ptr %t4574
  %t4575 = getelementptr i64, ptr %t4569, i64 4
  store i64 %a1, ptr %t4575
  %t4576 = getelementptr i64, ptr %t4569, i64 5
  store i64 %t4571, ptr %t4576
  %t4577 = musttail call fastcc i64 @"scheme.base:code_933"(i64 %t4571, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4577
else1025:
  %t4578 = call i64 @rt_cons(i64 %a1, i64 2)
  %t4579 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4579)
  %t4580 = and i64 %t4579, -8
  %t4581 = inttoptr i64 %t4580 to ptr
  %t4582 = load i64, ptr %t4581
  %t4583 = inttoptr i64 %t4582 to ptr
  %t4584 = call fastcc i64%t4583(i64 %t4579, i64 1, i64 %t4578, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4585 = call i64 @rt_make_vector(i64 %t4584, i64 0)
  %t4586 = call ptr @rt_alloc_words(i64 6)
  %t4587 = ptrtoint ptr %t4586 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_935" to i64), ptr %t4586
  %t4588 = or i64 %t4587, 4
  %t4589 = getelementptr i64, ptr %t4586, i64 1
  store i64 %t4584, ptr %t4589
  %t4590 = getelementptr i64, ptr %t4586, i64 2
  store i64 %t4585, ptr %t4590
  %t4591 = getelementptr i64, ptr %t4586, i64 3
  store i64 %a0, ptr %t4591
  %t4592 = getelementptr i64, ptr %t4586, i64 4
  store i64 %t4578, ptr %t4592
  %t4593 = getelementptr i64, ptr %t4586, i64 5
  store i64 %t4588, ptr %t4593
  %t4594 = musttail call fastcc i64 @"scheme.base:code_935"(i64 %t4588, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4594
}

define fastcc i64 @"scheme.base:code_952"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4599 = icmp eq i64 %argc, 1
  br i1 %t4599, label %argok1027, label %arityerr1026
arityerr1026:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.323)
  unreachable
argok1027:
  %t4600 = and i64 %self, -8
  %t4601 = inttoptr i64 %t4600 to ptr
  %t4602 = getelementptr i64, ptr %t4601, i64 1
  %t4603 = load i64, ptr %t4602
  %t4604 = or i64 %a0, %t4603
  %t4605 = and i64 %t4604, 7
  %t4606 = icmp eq i64 %t4605, 0
  br i1 %t4606, label %fixfast1028, label %fixslow1029
fixfast1028:
  %t4607 = icmp eq i64 %a0, %t4603
  %t4608 = select i1 %t4607, i64 257, i64 1
  br label %fixmerge1030
fixslow1029:
  %t4609 = call i64 @rt_num_eq(i64 %a0, i64 %t4603)
  br label %fixmerge1030
fixmerge1030:
  %t4610 = phi i64 [ %t4608, %fixfast1028 ], [ %t4609, %fixslow1029 ]
  %t4611 = icmp ne i64 %t4610, 1
  br i1 %t4611, label %then1031, label %else1032
then1031:
  %t4612 = load i64, ptr @"emit.internal:void"
  %t4613 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4612, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4613
else1032:
  %t4614 = and i64 %self, -8
  %t4615 = inttoptr i64 %t4614 to ptr
  %t4616 = getelementptr i64, ptr %t4615, i64 3
  %t4617 = load i64, ptr %t4616
  %t4618 = call i64 @rt_vector_ref(i64 %t4617, i64 %a0)
  %t4619 = and i64 %self, -8
  %t4620 = inttoptr i64 %t4619 to ptr
  %t4621 = getelementptr i64, ptr %t4620, i64 2
  %t4622 = load i64, ptr %t4621
  call void @rt_check_callable(i64 %t4622)
  %t4623 = and i64 %t4622, -8
  %t4624 = inttoptr i64 %t4623 to ptr
  %t4625 = load i64, ptr %t4624
  %t4626 = inttoptr i64 %t4625 to ptr
  %t4627 = call fastcc i64%t4626(i64 %t4622, i64 1, i64 %t4618, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4628 = or i64 %a0, 8
  %t4629 = and i64 %t4628, 7
  %t4630 = icmp eq i64 %t4629, 0
  br i1 %t4630, label %fixfast1033, label %fixslow1034
fixfast1033:
  %t4631 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4632 = extractvalue {i64, i1} %t4631, 0
  %t4633 = extractvalue {i64, i1} %t4631, 1
  br i1 %t4633, label %fixslow1034, label %fixmerge1035
fixslow1034:
  %t4634 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1035
fixmerge1035:
  %t4635 = phi i64 [ %t4632, %fixfast1033 ], [ %t4634, %fixslow1034 ]
  %t4636 = musttail call fastcc i64 @"scheme.base:code_952"(i64 %self, i64 1, i64 %t4635, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4636
}

define fastcc i64 @"scheme.base:code_954"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4637 = icmp eq i64 %argc, 1
  br i1 %t4637, label %argok1037, label %arityerr1036
arityerr1036:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.325)
  unreachable
argok1037:
  %t4638 = and i64 %self, -8
  %t4639 = inttoptr i64 %t4638 to ptr
  %t4640 = getelementptr i64, ptr %t4639, i64 1
  %t4641 = load i64, ptr %t4640
  %t4642 = or i64 %a0, %t4641
  %t4643 = and i64 %t4642, 7
  %t4644 = icmp eq i64 %t4643, 0
  br i1 %t4644, label %fixfast1038, label %fixslow1039
fixfast1038:
  %t4645 = icmp eq i64 %a0, %t4641
  %t4646 = select i1 %t4645, i64 257, i64 1
  br label %fixmerge1040
fixslow1039:
  %t4647 = call i64 @rt_num_eq(i64 %a0, i64 %t4641)
  br label %fixmerge1040
fixmerge1040:
  %t4648 = phi i64 [ %t4646, %fixfast1038 ], [ %t4647, %fixslow1039 ]
  %t4649 = icmp ne i64 %t4648, 1
  br i1 %t4649, label %then1041, label %else1042
then1041:
  %t4650 = load i64, ptr @"emit.internal:void"
  %t4651 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t4650, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4651
else1042:
  %t4652 = and i64 %self, -8
  %t4653 = inttoptr i64 %t4652 to ptr
  %t4654 = getelementptr i64, ptr %t4653, i64 3
  %t4655 = load i64, ptr %t4654
  %t4656 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4656)
  %t4657 = and i64 %t4656, -8
  %t4658 = inttoptr i64 %t4657 to ptr
  %t4659 = load i64, ptr %t4658
  %t4660 = inttoptr i64 %t4659 to ptr
  %t4661 = call fastcc i64%t4660(i64 %t4656, i64 2, i64 %t4655, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4662 = and i64 %self, -8
  %t4663 = inttoptr i64 %t4662 to ptr
  %t4664 = getelementptr i64, ptr %t4663, i64 2
  %t4665 = load i64, ptr %t4664
  call void @rt_check_callable(i64 %t4665)
  %t4666 = and i64 %t4665, -8
  %t4667 = inttoptr i64 %t4666 to ptr
  %t4668 = load i64, ptr %t4667
  %t4669 = inttoptr i64 %t4668 to ptr
  %t4670 = call i64 @rt_list_length(i64 %t4661)
  %t4671 = add i64 0, %t4670
  %t4672 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t4661, i64 8)
  %t4684 = getelementptr i64, ptr %t4672, i64 0
  %t4676 = load i64, ptr %t4684
  %t4685 = getelementptr i64, ptr %t4672, i64 1
  %t4677 = load i64, ptr %t4685
  %t4686 = getelementptr i64, ptr %t4672, i64 2
  %t4678 = load i64, ptr %t4686
  %t4687 = getelementptr i64, ptr %t4672, i64 3
  %t4679 = load i64, ptr %t4687
  %t4688 = getelementptr i64, ptr %t4672, i64 4
  %t4680 = load i64, ptr %t4688
  %t4689 = getelementptr i64, ptr %t4672, i64 5
  %t4681 = load i64, ptr %t4689
  %t4690 = getelementptr i64, ptr %t4672, i64 6
  %t4682 = load i64, ptr %t4690
  %t4691 = getelementptr i64, ptr %t4672, i64 7
  %t4683 = load i64, ptr %t4691
  %t4673 = icmp sgt i64 %t4671, 8
  %t4674 = getelementptr i64, ptr %t4672, i64 8
  %t4675 = select i1 %t4673, ptr %t4674, ptr null
  %t4692 = call fastcc i64%t4669(i64 %t4665, i64 %t4671, i64 %t4676, i64 %t4677, i64 %t4678, i64 %t4679, i64 %t4680, i64 %t4681, i64 %t4682, i64 %t4683, ptr %t4675)
  %t4693 = or i64 %a0, 8
  %t4694 = and i64 %t4693, 7
  %t4695 = icmp eq i64 %t4694, 0
  br i1 %t4695, label %fixfast1043, label %fixslow1044
fixfast1043:
  %t4696 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4697 = extractvalue {i64, i1} %t4696, 0
  %t4698 = extractvalue {i64, i1} %t4696, 1
  br i1 %t4698, label %fixslow1044, label %fixmerge1045
fixslow1044:
  %t4699 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1045
fixmerge1045:
  %t4700 = phi i64 [ %t4697, %fixfast1043 ], [ %t4699, %fixslow1044 ]
  %t4701 = musttail call fastcc i64 @"scheme.base:code_954"(i64 %self, i64 1, i64 %t4700, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4701
}

define fastcc i64 @"scheme.base:code:vector-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4702 = icmp sge i64 %argc, 2
  br i1 %t4702, label %argok1047, label %arityerr1046
arityerr1046:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.327)
  unreachable
argok1047:
  %t4703 = call ptr @rt_alloc_words(i64 8)
  %t4704 = getelementptr i64, ptr %t4703, i64 0
  store i64 %a0, ptr %t4704
  %t4705 = getelementptr i64, ptr %t4703, i64 1
  store i64 %a1, ptr %t4705
  %t4706 = getelementptr i64, ptr %t4703, i64 2
  store i64 %a2, ptr %t4706
  %t4707 = getelementptr i64, ptr %t4703, i64 3
  store i64 %a3, ptr %t4707
  %t4708 = getelementptr i64, ptr %t4703, i64 4
  store i64 %a4, ptr %t4708
  %t4709 = getelementptr i64, ptr %t4703, i64 5
  store i64 %a5, ptr %t4709
  %t4710 = getelementptr i64, ptr %t4703, i64 6
  store i64 %a6, ptr %t4710
  %t4711 = getelementptr i64, ptr %t4703, i64 7
  store i64 %a7, ptr %t4711
  %t4712 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t4703, ptr %overflow)
  %t4713 = call i64 @rt_null_p(i64 %t4712)
  %t4714 = icmp ne i64 %t4713, 1
  br i1 %t4714, label %then1048, label %else1049
then1048:
  %t4715 = call i64 @rt_vector_length(i64 %a1)
  %t4716 = call ptr @rt_alloc_words(i64 5)
  %t4717 = ptrtoint ptr %t4716 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_952" to i64), ptr %t4716
  %t4718 = or i64 %t4717, 4
  %t4719 = getelementptr i64, ptr %t4716, i64 1
  store i64 %t4715, ptr %t4719
  %t4720 = getelementptr i64, ptr %t4716, i64 2
  store i64 %a0, ptr %t4720
  %t4721 = getelementptr i64, ptr %t4716, i64 3
  store i64 %a1, ptr %t4721
  %t4722 = getelementptr i64, ptr %t4716, i64 4
  store i64 %t4718, ptr %t4722
  %t4723 = musttail call fastcc i64 @"scheme.base:code_952"(i64 %t4718, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4723
else1049:
  %t4724 = call i64 @rt_cons(i64 %a1, i64 %t4712)
  %t4725 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4725)
  %t4726 = and i64 %t4725, -8
  %t4727 = inttoptr i64 %t4726 to ptr
  %t4728 = load i64, ptr %t4727
  %t4729 = inttoptr i64 %t4728 to ptr
  %t4730 = call fastcc i64%t4729(i64 %t4725, i64 1, i64 %t4724, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4731 = call ptr @rt_alloc_words(i64 5)
  %t4732 = ptrtoint ptr %t4731 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_954" to i64), ptr %t4731
  %t4733 = or i64 %t4732, 4
  %t4734 = getelementptr i64, ptr %t4731, i64 1
  store i64 %t4730, ptr %t4734
  %t4735 = getelementptr i64, ptr %t4731, i64 2
  store i64 %a0, ptr %t4735
  %t4736 = getelementptr i64, ptr %t4731, i64 3
  store i64 %t4724, ptr %t4736
  %t4737 = getelementptr i64, ptr %t4731, i64 4
  store i64 %t4733, ptr %t4737
  %t4738 = musttail call fastcc i64 @"scheme.base:code_954"(i64 %t4733, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4738
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4739 = call i64 @rt_null_p(i64 2)
  %t4740 = icmp ne i64 %t4739, 1
  br i1 %t4740, label %then1050, label %else1051
then1050:
  %t4741 = call i64 @rt_vector_length(i64 %a1)
  %t4742 = call ptr @rt_alloc_words(i64 5)
  %t4743 = ptrtoint ptr %t4742 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_952" to i64), ptr %t4742
  %t4744 = or i64 %t4743, 4
  %t4745 = getelementptr i64, ptr %t4742, i64 1
  store i64 %t4741, ptr %t4745
  %t4746 = getelementptr i64, ptr %t4742, i64 2
  store i64 %a0, ptr %t4746
  %t4747 = getelementptr i64, ptr %t4742, i64 3
  store i64 %a1, ptr %t4747
  %t4748 = getelementptr i64, ptr %t4742, i64 4
  store i64 %t4744, ptr %t4748
  %t4749 = musttail call fastcc i64 @"scheme.base:code_952"(i64 %t4744, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4749
else1051:
  %t4750 = call i64 @rt_cons(i64 %a1, i64 2)
  %t4751 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4751)
  %t4752 = and i64 %t4751, -8
  %t4753 = inttoptr i64 %t4752 to ptr
  %t4754 = load i64, ptr %t4753
  %t4755 = inttoptr i64 %t4754 to ptr
  %t4756 = call fastcc i64%t4755(i64 %t4751, i64 1, i64 %t4750, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4757 = call ptr @rt_alloc_words(i64 5)
  %t4758 = ptrtoint ptr %t4757 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_954" to i64), ptr %t4757
  %t4759 = or i64 %t4758, 4
  %t4760 = getelementptr i64, ptr %t4757, i64 1
  store i64 %t4756, ptr %t4760
  %t4761 = getelementptr i64, ptr %t4757, i64 2
  store i64 %a0, ptr %t4761
  %t4762 = getelementptr i64, ptr %t4757, i64 3
  store i64 %t4750, ptr %t4762
  %t4763 = getelementptr i64, ptr %t4757, i64 4
  store i64 %t4759, ptr %t4763
  %t4764 = musttail call fastcc i64 @"scheme.base:code_954"(i64 %t4759, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4764
}

define fastcc i64 @"scheme.base:code:vec-min-len"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4769 = icmp eq i64 %argc, 1
  br i1 %t4769, label %argok1053, label %arityerr1052
arityerr1052:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.329)
  unreachable
argok1053:
  %t4770 = call i64 @rt_cdr(i64 %a0)
  %t4771 = call i64 @rt_null_p(i64 %t4770)
  %t4772 = icmp ne i64 %t4771, 1
  br i1 %t4772, label %then1054, label %else1055
then1054:
  %t4773 = call i64 @rt_car(i64 %a0)
  %t4774 = call i64 @rt_vector_length(i64 %t4773)
  ret i64 %t4774
else1055:
  %t4775 = call i64 @rt_car(i64 %a0)
  %t4776 = call i64 @rt_vector_length(i64 %t4775)
  %t4777 = call i64 @rt_cdr(i64 %a0)
  %t4778 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4778)
  %t4779 = and i64 %t4778, -8
  %t4780 = inttoptr i64 %t4779 to ptr
  %t4781 = load i64, ptr %t4780
  %t4782 = inttoptr i64 %t4781 to ptr
  %t4783 = call fastcc i64%t4782(i64 %t4778, i64 1, i64 %t4777, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4784 = or i64 %t4776, %t4783
  %t4785 = and i64 %t4784, 7
  %t4786 = icmp eq i64 %t4785, 0
  br i1 %t4786, label %fixfast1056, label %fixslow1057
fixfast1056:
  %t4787 = icmp slt i64 %t4776, %t4783
  %t4788 = select i1 %t4787, i64 257, i64 1
  br label %fixmerge1058
fixslow1057:
  %t4789 = call i64 @rt_lt(i64 %t4776, i64 %t4783)
  br label %fixmerge1058
fixmerge1058:
  %t4790 = phi i64 [ %t4788, %fixfast1056 ], [ %t4789, %fixslow1057 ]
  %t4791 = icmp ne i64 %t4790, 1
  br i1 %t4791, label %then1059, label %else1060
then1059:
  ret i64 %t4776
else1060:
  ret i64 %t4783
}

define fastcc i64 @"scheme.base:code:vec-nth"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4796 = icmp eq i64 %argc, 2
  br i1 %t4796, label %argok1062, label %arityerr1061
arityerr1061:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.331)
  unreachable
argok1062:
  %t4797 = call i64 @rt_null_p(i64 %a0)
  %t4798 = icmp ne i64 %t4797, 1
  br i1 %t4798, label %then1063, label %else1064
then1063:
  ret i64 2
else1064:
  %t4799 = call i64 @rt_car(i64 %a0)
  %t4800 = call i64 @rt_vector_ref(i64 %t4799, i64 %a1)
  %t4801 = call i64 @rt_cdr(i64 %a0)
  %t4802 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4802)
  %t4803 = and i64 %t4802, -8
  %t4804 = inttoptr i64 %t4803 to ptr
  %t4805 = load i64, ptr %t4804
  %t4806 = inttoptr i64 %t4805 to ptr
  %t4807 = call fastcc i64%t4806(i64 %t4802, i64 2, i64 %t4801, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4808 = call i64 @rt_cons(i64 %t4800, i64 %t4807)
  ret i64 %t4808
}

define fastcc i64 @"scheme.base:code_976"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4813 = icmp eq i64 %argc, 1
  br i1 %t4813, label %argok1066, label %arityerr1065
arityerr1065:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.333)
  unreachable
argok1066:
  %t4814 = and i64 %self, -8
  %t4815 = inttoptr i64 %t4814 to ptr
  %t4816 = getelementptr i64, ptr %t4815, i64 1
  %t4817 = load i64, ptr %t4816
  %t4818 = or i64 %a0, %t4817
  %t4819 = and i64 %t4818, 7
  %t4820 = icmp eq i64 %t4819, 0
  br i1 %t4820, label %fixfast1067, label %fixslow1068
fixfast1067:
  %t4821 = icmp eq i64 %a0, %t4817
  %t4822 = select i1 %t4821, i64 257, i64 1
  br label %fixmerge1069
fixslow1068:
  %t4823 = call i64 @rt_num_eq(i64 %a0, i64 %t4817)
  br label %fixmerge1069
fixmerge1069:
  %t4824 = phi i64 [ %t4822, %fixfast1067 ], [ %t4823, %fixslow1068 ]
  %t4825 = icmp ne i64 %t4824, 1
  br i1 %t4825, label %then1070, label %else1071
then1070:
  %t4826 = and i64 %self, -8
  %t4827 = inttoptr i64 %t4826 to ptr
  %t4828 = getelementptr i64, ptr %t4827, i64 2
  %t4829 = load i64, ptr %t4828
  ret i64 %t4829
else1071:
  %t4830 = and i64 %self, -8
  %t4831 = inttoptr i64 %t4830 to ptr
  %t4832 = getelementptr i64, ptr %t4831, i64 2
  %t4833 = load i64, ptr %t4832
  %t4834 = and i64 %self, -8
  %t4835 = inttoptr i64 %t4834 to ptr
  %t4836 = getelementptr i64, ptr %t4835, i64 3
  %t4837 = load i64, ptr %t4836
  %t4838 = or i64 %a0, %t4837
  %t4839 = and i64 %t4838, 7
  %t4840 = icmp eq i64 %t4839, 0
  br i1 %t4840, label %fixfast1072, label %fixslow1073
fixfast1072:
  %t4841 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t4837)
  %t4842 = extractvalue {i64, i1} %t4841, 0
  %t4843 = extractvalue {i64, i1} %t4841, 1
  br i1 %t4843, label %fixslow1073, label %fixmerge1074
fixslow1073:
  %t4844 = call i64 @rt_sub(i64 %a0, i64 %t4837)
  br label %fixmerge1074
fixmerge1074:
  %t4845 = phi i64 [ %t4842, %fixfast1072 ], [ %t4844, %fixslow1073 ]
  %t4846 = and i64 %self, -8
  %t4847 = inttoptr i64 %t4846 to ptr
  %t4848 = getelementptr i64, ptr %t4847, i64 4
  %t4849 = load i64, ptr %t4848
  %t4850 = call i64 @rt_string_ref(i64 %t4849, i64 %a0)
  %t4851 = call i64 @rt_vector_set(i64 %t4833, i64 %t4845, i64 %t4850)
  %t4852 = or i64 %a0, 8
  %t4853 = and i64 %t4852, 7
  %t4854 = icmp eq i64 %t4853, 0
  br i1 %t4854, label %fixfast1075, label %fixslow1076
fixfast1075:
  %t4855 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4856 = extractvalue {i64, i1} %t4855, 0
  %t4857 = extractvalue {i64, i1} %t4855, 1
  br i1 %t4857, label %fixslow1076, label %fixmerge1077
fixslow1076:
  %t4858 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1077
fixmerge1077:
  %t4859 = phi i64 [ %t4856, %fixfast1075 ], [ %t4858, %fixslow1076 ]
  %t4860 = musttail call fastcc i64 @"scheme.base:code_976"(i64 %self, i64 1, i64 %t4859, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4860
}

define fastcc i64 @"scheme.base:code:string->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4861 = icmp sge i64 %argc, 1
  br i1 %t4861, label %argok1079, label %arityerr1078
arityerr1078:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.335)
  unreachable
argok1079:
  %t4862 = call ptr @rt_alloc_words(i64 8)
  %t4863 = getelementptr i64, ptr %t4862, i64 0
  store i64 %a0, ptr %t4863
  %t4864 = getelementptr i64, ptr %t4862, i64 1
  store i64 %a1, ptr %t4864
  %t4865 = getelementptr i64, ptr %t4862, i64 2
  store i64 %a2, ptr %t4865
  %t4866 = getelementptr i64, ptr %t4862, i64 3
  store i64 %a3, ptr %t4866
  %t4867 = getelementptr i64, ptr %t4862, i64 4
  store i64 %a4, ptr %t4867
  %t4868 = getelementptr i64, ptr %t4862, i64 5
  store i64 %a5, ptr %t4868
  %t4869 = getelementptr i64, ptr %t4862, i64 6
  store i64 %a6, ptr %t4869
  %t4870 = getelementptr i64, ptr %t4862, i64 7
  store i64 %a7, ptr %t4870
  %t4871 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t4862, ptr %overflow)
  %t4872 = call i64 @rt_string_length(i64 %a0)
  %t4873 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4873)
  %t4874 = and i64 %t4873, -8
  %t4875 = inttoptr i64 %t4874 to ptr
  %t4876 = load i64, ptr %t4875
  %t4877 = inttoptr i64 %t4876 to ptr
  %t4878 = call fastcc i64%t4877(i64 %t4873, i64 1, i64 %t4871, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4879 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4879)
  %t4880 = and i64 %t4879, -8
  %t4881 = inttoptr i64 %t4880 to ptr
  %t4882 = load i64, ptr %t4881
  %t4883 = inttoptr i64 %t4882 to ptr
  %t4884 = call fastcc i64%t4883(i64 %t4879, i64 2, i64 %t4871, i64 %t4872, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4885 = call i64 @rt_intern(ptr @.str.sym.336)
  %t4886 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4886)
  %t4887 = and i64 %t4886, -8
  %t4888 = inttoptr i64 %t4887 to ptr
  %t4889 = load i64, ptr %t4888
  %t4890 = inttoptr i64 %t4889 to ptr
  %t4891 = call fastcc i64%t4890(i64 %t4886, i64 4, i64 %t4885, i64 %t4878, i64 %t4884, i64 %t4872, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4892 = or i64 %t4884, %t4878
  %t4893 = and i64 %t4892, 7
  %t4894 = icmp eq i64 %t4893, 0
  br i1 %t4894, label %fixfast1080, label %fixslow1081
fixfast1080:
  %t4895 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4884, i64 %t4878)
  %t4896 = extractvalue {i64, i1} %t4895, 0
  %t4897 = extractvalue {i64, i1} %t4895, 1
  br i1 %t4897, label %fixslow1081, label %fixmerge1082
fixslow1081:
  %t4898 = call i64 @rt_sub(i64 %t4884, i64 %t4878)
  br label %fixmerge1082
fixmerge1082:
  %t4899 = phi i64 [ %t4896, %fixfast1080 ], [ %t4898, %fixslow1081 ]
  %t4900 = call i64 @rt_make_vector(i64 %t4899, i64 0)
  %t4901 = call ptr @rt_alloc_words(i64 6)
  %t4902 = ptrtoint ptr %t4901 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_976" to i64), ptr %t4901
  %t4903 = or i64 %t4902, 4
  %t4904 = getelementptr i64, ptr %t4901, i64 1
  store i64 %t4884, ptr %t4904
  %t4905 = getelementptr i64, ptr %t4901, i64 2
  store i64 %t4900, ptr %t4905
  %t4906 = getelementptr i64, ptr %t4901, i64 3
  store i64 %t4878, ptr %t4906
  %t4907 = getelementptr i64, ptr %t4901, i64 4
  store i64 %a0, ptr %t4907
  %t4908 = getelementptr i64, ptr %t4901, i64 5
  store i64 %t4903, ptr %t4908
  %t4909 = musttail call fastcc i64 @"scheme.base:code_976"(i64 %t4903, i64 1, i64 %t4878, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4909
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4910 = call i64 @rt_string_length(i64 %a0)
  %t4911 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4911)
  %t4912 = and i64 %t4911, -8
  %t4913 = inttoptr i64 %t4912 to ptr
  %t4914 = load i64, ptr %t4913
  %t4915 = inttoptr i64 %t4914 to ptr
  %t4916 = call fastcc i64%t4915(i64 %t4911, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4917 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4917)
  %t4918 = and i64 %t4917, -8
  %t4919 = inttoptr i64 %t4918 to ptr
  %t4920 = load i64, ptr %t4919
  %t4921 = inttoptr i64 %t4920 to ptr
  %t4922 = call fastcc i64%t4921(i64 %t4917, i64 2, i64 2, i64 %t4910, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4923 = call i64 @rt_intern(ptr @.str.sym.336)
  %t4924 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4924)
  %t4925 = and i64 %t4924, -8
  %t4926 = inttoptr i64 %t4925 to ptr
  %t4927 = load i64, ptr %t4926
  %t4928 = inttoptr i64 %t4927 to ptr
  %t4929 = call fastcc i64%t4928(i64 %t4924, i64 4, i64 %t4923, i64 %t4916, i64 %t4922, i64 %t4910, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4930 = or i64 %t4922, %t4916
  %t4931 = and i64 %t4930, 7
  %t4932 = icmp eq i64 %t4931, 0
  br i1 %t4932, label %fixfast1083, label %fixslow1084
fixfast1083:
  %t4933 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4922, i64 %t4916)
  %t4934 = extractvalue {i64, i1} %t4933, 0
  %t4935 = extractvalue {i64, i1} %t4933, 1
  br i1 %t4935, label %fixslow1084, label %fixmerge1085
fixslow1084:
  %t4936 = call i64 @rt_sub(i64 %t4922, i64 %t4916)
  br label %fixmerge1085
fixmerge1085:
  %t4937 = phi i64 [ %t4934, %fixfast1083 ], [ %t4936, %fixslow1084 ]
  %t4938 = call i64 @rt_make_vector(i64 %t4937, i64 0)
  %t4939 = call ptr @rt_alloc_words(i64 6)
  %t4940 = ptrtoint ptr %t4939 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_976" to i64), ptr %t4939
  %t4941 = or i64 %t4940, 4
  %t4942 = getelementptr i64, ptr %t4939, i64 1
  store i64 %t4922, ptr %t4942
  %t4943 = getelementptr i64, ptr %t4939, i64 2
  store i64 %t4938, ptr %t4943
  %t4944 = getelementptr i64, ptr %t4939, i64 3
  store i64 %t4916, ptr %t4944
  %t4945 = getelementptr i64, ptr %t4939, i64 4
  store i64 %a0, ptr %t4945
  %t4946 = getelementptr i64, ptr %t4939, i64 5
  store i64 %t4941, ptr %t4946
  %t4947 = musttail call fastcc i64 @"scheme.base:code_976"(i64 %t4941, i64 1, i64 %t4916, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4947
}

define fastcc i64 @"scheme.base:code:vector->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4952 = icmp sge i64 %argc, 1
  br i1 %t4952, label %argok1087, label %arityerr1086
arityerr1086:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.338)
  unreachable
argok1087:
  %t4953 = call ptr @rt_alloc_words(i64 8)
  %t4954 = getelementptr i64, ptr %t4953, i64 0
  store i64 %a0, ptr %t4954
  %t4955 = getelementptr i64, ptr %t4953, i64 1
  store i64 %a1, ptr %t4955
  %t4956 = getelementptr i64, ptr %t4953, i64 2
  store i64 %a2, ptr %t4956
  %t4957 = getelementptr i64, ptr %t4953, i64 3
  store i64 %a3, ptr %t4957
  %t4958 = getelementptr i64, ptr %t4953, i64 4
  store i64 %a4, ptr %t4958
  %t4959 = getelementptr i64, ptr %t4953, i64 5
  store i64 %a5, ptr %t4959
  %t4960 = getelementptr i64, ptr %t4953, i64 6
  store i64 %a6, ptr %t4960
  %t4961 = getelementptr i64, ptr %t4953, i64 7
  store i64 %a7, ptr %t4961
  %t4962 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t4953, ptr %overflow)
  %t4963 = call i64 @rt_vector_length(i64 %a0)
  %t4964 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4964)
  %t4965 = and i64 %t4964, -8
  %t4966 = inttoptr i64 %t4965 to ptr
  %t4967 = load i64, ptr %t4966
  %t4968 = inttoptr i64 %t4967 to ptr
  %t4969 = call fastcc i64%t4968(i64 %t4964, i64 1, i64 %t4962, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4970 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4970)
  %t4971 = and i64 %t4970, -8
  %t4972 = inttoptr i64 %t4971 to ptr
  %t4973 = load i64, ptr %t4972
  %t4974 = inttoptr i64 %t4973 to ptr
  %t4975 = call fastcc i64%t4974(i64 %t4970, i64 2, i64 %t4962, i64 %t4963, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4976 = call i64 @rt_intern(ptr @.str.sym.339)
  %t4977 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4977)
  %t4978 = and i64 %t4977, -8
  %t4979 = inttoptr i64 %t4978 to ptr
  %t4980 = load i64, ptr %t4979
  %t4981 = inttoptr i64 %t4980 to ptr
  %t4982 = call fastcc i64%t4981(i64 %t4977, i64 4, i64 %t4976, i64 %t4969, i64 %t4975, i64 %t4963, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4983 = load i64, ptr @"scheme.base:vector->list"
  call void @rt_check_callable(i64 %t4983)
  %t4984 = and i64 %t4983, -8
  %t4985 = inttoptr i64 %t4984 to ptr
  %t4986 = load i64, ptr %t4985
  %t4987 = inttoptr i64 %t4986 to ptr
  %t4988 = call fastcc i64%t4987(i64 %t4983, i64 3, i64 %a0, i64 %t4969, i64 %t4975, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4989 = call i64 @rt_list_to_string(i64 %t4988)
  ret i64 %t4989
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4990 = call i64 @rt_vector_length(i64 %a0)
  %t4991 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4991)
  %t4992 = and i64 %t4991, -8
  %t4993 = inttoptr i64 %t4992 to ptr
  %t4994 = load i64, ptr %t4993
  %t4995 = inttoptr i64 %t4994 to ptr
  %t4996 = call fastcc i64%t4995(i64 %t4991, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4997 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4997)
  %t4998 = and i64 %t4997, -8
  %t4999 = inttoptr i64 %t4998 to ptr
  %t5000 = load i64, ptr %t4999
  %t5001 = inttoptr i64 %t5000 to ptr
  %t5002 = call fastcc i64%t5001(i64 %t4997, i64 2, i64 2, i64 %t4990, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5003 = call i64 @rt_intern(ptr @.str.sym.339)
  %t5004 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5004)
  %t5005 = and i64 %t5004, -8
  %t5006 = inttoptr i64 %t5005 to ptr
  %t5007 = load i64, ptr %t5006
  %t5008 = inttoptr i64 %t5007 to ptr
  %t5009 = call fastcc i64%t5008(i64 %t5004, i64 4, i64 %t5003, i64 %t4996, i64 %t5002, i64 %t4990, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5010 = load i64, ptr @"scheme.base:vector->list"
  call void @rt_check_callable(i64 %t5010)
  %t5011 = and i64 %t5010, -8
  %t5012 = inttoptr i64 %t5011 to ptr
  %t5013 = load i64, ptr %t5012
  %t5014 = inttoptr i64 %t5013 to ptr
  %t5015 = call fastcc i64%t5014(i64 %t5010, i64 3, i64 %a0, i64 %t4996, i64 %t5002, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5016 = call i64 @rt_list_to_string(i64 %t5015)
  ret i64 %t5016
}

define fastcc i64 @"scheme.base:code_996"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5021 = icmp eq i64 %argc, 1
  br i1 %t5021, label %argok1089, label %arityerr1088
arityerr1088:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.341)
  unreachable
argok1089:
  %t5022 = and i64 %self, -8
  %t5023 = inttoptr i64 %t5022 to ptr
  %t5024 = getelementptr i64, ptr %t5023, i64 1
  %t5025 = load i64, ptr %t5024
  %t5026 = or i64 %a0, %t5025
  %t5027 = and i64 %t5026, 7
  %t5028 = icmp eq i64 %t5027, 0
  br i1 %t5028, label %fixfast1090, label %fixslow1091
fixfast1090:
  %t5029 = icmp eq i64 %a0, %t5025
  %t5030 = select i1 %t5029, i64 257, i64 1
  br label %fixmerge1092
fixslow1091:
  %t5031 = call i64 @rt_num_eq(i64 %a0, i64 %t5025)
  br label %fixmerge1092
fixmerge1092:
  %t5032 = phi i64 [ %t5030, %fixfast1090 ], [ %t5031, %fixslow1091 ]
  %t5033 = icmp ne i64 %t5032, 1
  br i1 %t5033, label %then1093, label %else1094
then1093:
  %t5034 = and i64 %self, -8
  %t5035 = inttoptr i64 %t5034 to ptr
  %t5036 = getelementptr i64, ptr %t5035, i64 2
  %t5037 = load i64, ptr %t5036
  ret i64 %t5037
else1094:
  %t5038 = and i64 %self, -8
  %t5039 = inttoptr i64 %t5038 to ptr
  %t5040 = getelementptr i64, ptr %t5039, i64 3
  %t5041 = load i64, ptr %t5040
  %t5042 = and i64 %self, -8
  %t5043 = inttoptr i64 %t5042 to ptr
  %t5044 = getelementptr i64, ptr %t5043, i64 4
  %t5045 = load i64, ptr %t5044
  %t5046 = and i64 %self, -8
  %t5047 = inttoptr i64 %t5046 to ptr
  %t5048 = getelementptr i64, ptr %t5047, i64 5
  %t5049 = load i64, ptr %t5048
  %t5050 = and i64 %self, -8
  %t5051 = inttoptr i64 %t5050 to ptr
  %t5052 = getelementptr i64, ptr %t5051, i64 6
  %t5053 = load i64, ptr %t5052
  %t5054 = load i64, ptr @"scheme.base:str-map-call"
  call void @rt_check_callable(i64 %t5054)
  %t5055 = and i64 %t5054, -8
  %t5056 = inttoptr i64 %t5055 to ptr
  %t5057 = load i64, ptr %t5056
  %t5058 = inttoptr i64 %t5057 to ptr
  %t5059 = call fastcc i64%t5058(i64 %t5054, i64 5, i64 %t5041, i64 %t5045, i64 %t5049, i64 %t5053, i64 %a0, i64 0, i64 0, i64 0, ptr null)
  %t5060 = call i64 @rt_char_p(i64 %t5059)
  %t5061 = icmp ne i64 %t5060, 1
  br i1 %t5061, label %then1095, label %else1096
then1095:
  %t5062 = and i64 %self, -8
  %t5063 = inttoptr i64 %t5062 to ptr
  %t5064 = getelementptr i64, ptr %t5063, i64 2
  %t5065 = load i64, ptr %t5064
  %t5066 = call i64 @rt_string_set(i64 %t5065, i64 %a0, i64 %t5059)
  %t5067 = or i64 %a0, 8
  %t5068 = and i64 %t5067, 7
  %t5069 = icmp eq i64 %t5068, 0
  br i1 %t5069, label %fixfast1097, label %fixslow1098
fixfast1097:
  %t5070 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5071 = extractvalue {i64, i1} %t5070, 0
  %t5072 = extractvalue {i64, i1} %t5070, 1
  br i1 %t5072, label %fixslow1098, label %fixmerge1099
fixslow1098:
  %t5073 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1099
fixmerge1099:
  %t5074 = phi i64 [ %t5071, %fixfast1097 ], [ %t5073, %fixslow1098 ]
  %t5075 = musttail call fastcc i64 @"scheme.base:code_996"(i64 %self, i64 1, i64 %t5074, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5075
else1096:
  %t5076 = and i64 %self, -8
  %t5077 = inttoptr i64 %t5076 to ptr
  %t5078 = getelementptr i64, ptr %t5077, i64 3
  %t5079 = load i64, ptr %t5078
  %t5080 = and i64 %self, -8
  %t5081 = inttoptr i64 %t5080 to ptr
  %t5082 = getelementptr i64, ptr %t5081, i64 4
  %t5083 = load i64, ptr %t5082
  %t5084 = and i64 %self, -8
  %t5085 = inttoptr i64 %t5084 to ptr
  %t5086 = getelementptr i64, ptr %t5085, i64 5
  %t5087 = load i64, ptr %t5086
  %t5088 = and i64 %self, -8
  %t5089 = inttoptr i64 %t5088 to ptr
  %t5090 = getelementptr i64, ptr %t5089, i64 6
  %t5091 = load i64, ptr %t5090
  %t5092 = and i64 %self, -8
  %t5093 = inttoptr i64 %t5092 to ptr
  %t5094 = getelementptr i64, ptr %t5093, i64 1
  %t5095 = load i64, ptr %t5094
  %t5096 = or i64 %a0, 8
  %t5097 = and i64 %t5096, 7
  %t5098 = icmp eq i64 %t5097, 0
  br i1 %t5098, label %fixfast1100, label %fixslow1101
fixfast1100:
  %t5099 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5100 = extractvalue {i64, i1} %t5099, 0
  %t5101 = extractvalue {i64, i1} %t5099, 1
  br i1 %t5101, label %fixslow1101, label %fixmerge1102
fixslow1101:
  %t5102 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1102
fixmerge1102:
  %t5103 = phi i64 [ %t5100, %fixfast1100 ], [ %t5102, %fixslow1101 ]
  %t5104 = load i64, ptr @"scheme.base:str-map-piece"
  call void @rt_check_callable(i64 %t5104)
  %t5105 = and i64 %t5104, -8
  %t5106 = inttoptr i64 %t5105 to ptr
  %t5107 = load i64, ptr %t5106
  %t5108 = inttoptr i64 %t5107 to ptr
  %t5109 = call fastcc i64%t5108(i64 %t5104, i64 1, i64 %t5059, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5110 = and i64 %self, -8
  %t5111 = inttoptr i64 %t5110 to ptr
  %t5112 = getelementptr i64, ptr %t5111, i64 2
  %t5113 = load i64, ptr %t5112
  %t5114 = call i64 @rt_substring(i64 %t5113, i64 0, i64 %a0)
  %t5115 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t5115)
  %t5116 = and i64 %t5115, -8
  %t5117 = inttoptr i64 %t5116 to ptr
  %t5118 = load i64, ptr %t5117
  %t5119 = inttoptr i64 %t5118 to ptr
  %t5120 = call fastcc i64%t5119(i64 %t5115, i64 2, i64 %t5109, i64 %t5114, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5121 = load i64, ptr @"scheme.base:str-map-rest"
  call void @rt_check_callable(i64 %t5121)
  %t5122 = and i64 %t5121, -8
  %t5123 = inttoptr i64 %t5122 to ptr
  %t5124 = load i64, ptr %t5123
  %t5125 = inttoptr i64 %t5124 to ptr
  %t5126 = musttail call fastcc i64 %t5125(i64 %t5121, i64 7, i64 %t5079, i64 %t5083, i64 %t5087, i64 %t5091, i64 %t5095, i64 %t5103, i64 %t5120, i64 0, ptr null)
  ret i64 %t5126
}

define fastcc i64 @"scheme.base:code:string-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5127 = icmp sge i64 %argc, 2
  br i1 %t5127, label %argok1104, label %arityerr1103
arityerr1103:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.343)
  unreachable
argok1104:
  %t5128 = call ptr @rt_alloc_words(i64 8)
  %t5129 = getelementptr i64, ptr %t5128, i64 0
  store i64 %a0, ptr %t5129
  %t5130 = getelementptr i64, ptr %t5128, i64 1
  store i64 %a1, ptr %t5130
  %t5131 = getelementptr i64, ptr %t5128, i64 2
  store i64 %a2, ptr %t5131
  %t5132 = getelementptr i64, ptr %t5128, i64 3
  store i64 %a3, ptr %t5132
  %t5133 = getelementptr i64, ptr %t5128, i64 4
  store i64 %a4, ptr %t5133
  %t5134 = getelementptr i64, ptr %t5128, i64 5
  store i64 %a5, ptr %t5134
  %t5135 = getelementptr i64, ptr %t5128, i64 6
  store i64 %a6, ptr %t5135
  %t5136 = getelementptr i64, ptr %t5128, i64 7
  store i64 %a7, ptr %t5136
  %t5137 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t5128, ptr %overflow)
  %t5138 = call i64 @rt_cons(i64 %a1, i64 %t5137)
  %t5139 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5139)
  %t5140 = and i64 %t5139, -8
  %t5141 = inttoptr i64 %t5140 to ptr
  %t5142 = load i64, ptr %t5141
  %t5143 = inttoptr i64 %t5142 to ptr
  %t5144 = call fastcc i64%t5143(i64 %t5139, i64 1, i64 %t5138, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5145 = call i64 @rt_make_string_fill(i64 %t5144, i64 8201)
  %t5146 = call ptr @rt_alloc_words(i64 8)
  %t5147 = ptrtoint ptr %t5146 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_996" to i64), ptr %t5146
  %t5148 = or i64 %t5147, 4
  %t5149 = getelementptr i64, ptr %t5146, i64 1
  store i64 %t5144, ptr %t5149
  %t5150 = getelementptr i64, ptr %t5146, i64 2
  store i64 %t5145, ptr %t5150
  %t5151 = getelementptr i64, ptr %t5146, i64 3
  store i64 %a0, ptr %t5151
  %t5152 = getelementptr i64, ptr %t5146, i64 4
  store i64 %a1, ptr %t5152
  %t5153 = getelementptr i64, ptr %t5146, i64 5
  store i64 %t5137, ptr %t5153
  %t5154 = getelementptr i64, ptr %t5146, i64 6
  store i64 %t5138, ptr %t5154
  %t5155 = getelementptr i64, ptr %t5146, i64 7
  store i64 %t5148, ptr %t5155
  %t5156 = musttail call fastcc i64 @"scheme.base:code_996"(i64 %t5148, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5156
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5157 = call i64 @rt_cons(i64 %a1, i64 2)
  %t5158 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5158)
  %t5159 = and i64 %t5158, -8
  %t5160 = inttoptr i64 %t5159 to ptr
  %t5161 = load i64, ptr %t5160
  %t5162 = inttoptr i64 %t5161 to ptr
  %t5163 = call fastcc i64%t5162(i64 %t5158, i64 1, i64 %t5157, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5164 = call i64 @rt_make_string_fill(i64 %t5163, i64 8201)
  %t5165 = call ptr @rt_alloc_words(i64 8)
  %t5166 = ptrtoint ptr %t5165 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_996" to i64), ptr %t5165
  %t5167 = or i64 %t5166, 4
  %t5168 = getelementptr i64, ptr %t5165, i64 1
  store i64 %t5163, ptr %t5168
  %t5169 = getelementptr i64, ptr %t5165, i64 2
  store i64 %t5164, ptr %t5169
  %t5170 = getelementptr i64, ptr %t5165, i64 3
  store i64 %a0, ptr %t5170
  %t5171 = getelementptr i64, ptr %t5165, i64 4
  store i64 %a1, ptr %t5171
  %t5172 = getelementptr i64, ptr %t5165, i64 5
  store i64 2, ptr %t5172
  %t5173 = getelementptr i64, ptr %t5165, i64 6
  store i64 %t5157, ptr %t5173
  %t5174 = getelementptr i64, ptr %t5165, i64 7
  store i64 %t5167, ptr %t5174
  %t5175 = musttail call fastcc i64 @"scheme.base:code_996"(i64 %t5167, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5175
}

define fastcc i64 @"scheme.base:code:str-map-call"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5180 = icmp eq i64 %argc, 5
  br i1 %t5180, label %argok1106, label %arityerr1105
arityerr1105:
  call void @rt_arity_error(i64 5, i64 %argc, ptr @.proc.345)
  unreachable
argok1106:
  %t5181 = call i64 @rt_null_p(i64 %a2)
  %t5182 = icmp ne i64 %t5181, 1
  br i1 %t5182, label %then1107, label %else1108
then1107:
  %t5183 = call i64 @rt_string_ref(i64 %a1, i64 %a4)
  call void @rt_check_callable(i64 %a0)
  %t5184 = and i64 %a0, -8
  %t5185 = inttoptr i64 %t5184 to ptr
  %t5186 = load i64, ptr %t5185
  %t5187 = inttoptr i64 %t5186 to ptr
  %t5188 = musttail call fastcc i64 %t5187(i64 %a0, i64 1, i64 %t5183, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5188
else1108:
  %t5189 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5189)
  %t5190 = and i64 %t5189, -8
  %t5191 = inttoptr i64 %t5190 to ptr
  %t5192 = load i64, ptr %t5191
  %t5193 = inttoptr i64 %t5192 to ptr
  %t5194 = call fastcc i64%t5193(i64 %t5189, i64 2, i64 %a3, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  call void @rt_check_callable(i64 %a0)
  %t5195 = and i64 %a0, -8
  %t5196 = inttoptr i64 %t5195 to ptr
  %t5197 = load i64, ptr %t5196
  %t5198 = inttoptr i64 %t5197 to ptr
  %t5199 = call i64 @rt_list_length(i64 %t5194)
  %t5200 = add i64 0, %t5199
  %t5201 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t5194, i64 8)
  %t5213 = getelementptr i64, ptr %t5201, i64 0
  %t5205 = load i64, ptr %t5213
  %t5214 = getelementptr i64, ptr %t5201, i64 1
  %t5206 = load i64, ptr %t5214
  %t5215 = getelementptr i64, ptr %t5201, i64 2
  %t5207 = load i64, ptr %t5215
  %t5216 = getelementptr i64, ptr %t5201, i64 3
  %t5208 = load i64, ptr %t5216
  %t5217 = getelementptr i64, ptr %t5201, i64 4
  %t5209 = load i64, ptr %t5217
  %t5218 = getelementptr i64, ptr %t5201, i64 5
  %t5210 = load i64, ptr %t5218
  %t5219 = getelementptr i64, ptr %t5201, i64 6
  %t5211 = load i64, ptr %t5219
  %t5220 = getelementptr i64, ptr %t5201, i64 7
  %t5212 = load i64, ptr %t5220
  %t5202 = icmp sgt i64 %t5200, 8
  %t5203 = getelementptr i64, ptr %t5201, i64 8
  %t5204 = select i1 %t5202, ptr %t5203, ptr null
  %t5221 = musttail call fastcc i64 %t5198(i64 %a0, i64 %t5200, i64 %t5205, i64 %t5206, i64 %t5207, i64 %t5208, i64 %t5209, i64 %t5210, i64 %t5211, i64 %t5212, ptr %t5204)
  ret i64 %t5221
}

define fastcc i64 @"scheme.base:code:str-map-piece"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5226 = icmp eq i64 %argc, 1
  br i1 %t5226, label %argok1110, label %arityerr1109
arityerr1109:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.347)
  unreachable
argok1110:
  %t5227 = call i64 @rt_char_p(i64 %a0)
  %t5228 = icmp ne i64 %t5227, 1
  br i1 %t5228, label %then1111, label %else1112
then1111:
  %t5229 = load i64, ptr @"scheme.base:string"
  call void @rt_check_callable(i64 %t5229)
  %t5230 = and i64 %t5229, -8
  %t5231 = inttoptr i64 %t5230 to ptr
  %t5232 = load i64, ptr %t5231
  %t5233 = inttoptr i64 %t5232 to ptr
  %t5234 = musttail call fastcc i64 %t5233(i64 %t5229, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5234
else1112:
  %t5235 = call i64 @rt_string_p(i64 %a0)
  %t5236 = icmp ne i64 %t5235, 1
  br i1 %t5236, label %then1113, label %else1114
then1113:
  ret i64 %a0
else1114:
  %t5237 = call i64 @rt_make_string(ptr @.str.lit.348, i64 64)
  %t5238 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t5238)
  %t5239 = and i64 %t5238, -8
  %t5240 = inttoptr i64 %t5239 to ptr
  %t5241 = load i64, ptr %t5240
  %t5242 = inttoptr i64 %t5241 to ptr
  %t5243 = musttail call fastcc i64 %t5242(i64 %t5238, i64 2, i64 %t5237, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5243
}

define fastcc i64 @"scheme.base:code:str-map-rest"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5248 = icmp eq i64 %argc, 7
  br i1 %t5248, label %argok1116, label %arityerr1115
arityerr1115:
  call void @rt_arity_error(i64 7, i64 %argc, ptr @.proc.350)
  unreachable
argok1116:
  %t5249 = or i64 %a5, %a4
  %t5250 = and i64 %t5249, 7
  %t5251 = icmp eq i64 %t5250, 0
  br i1 %t5251, label %fixfast1117, label %fixslow1118
fixfast1117:
  %t5252 = icmp eq i64 %a5, %a4
  %t5253 = select i1 %t5252, i64 257, i64 1
  br label %fixmerge1119
fixslow1118:
  %t5254 = call i64 @rt_num_eq(i64 %a5, i64 %a4)
  br label %fixmerge1119
fixmerge1119:
  %t5255 = phi i64 [ %t5253, %fixfast1117 ], [ %t5254, %fixslow1118 ]
  %t5256 = icmp ne i64 %t5255, 1
  br i1 %t5256, label %then1120, label %else1121
then1120:
  %t5257 = load i64, ptr @"scheme.base:str-concat-reverse"
  call void @rt_check_callable(i64 %t5257)
  %t5258 = and i64 %t5257, -8
  %t5259 = inttoptr i64 %t5258 to ptr
  %t5260 = load i64, ptr %t5259
  %t5261 = inttoptr i64 %t5260 to ptr
  %t5262 = musttail call fastcc i64 %t5261(i64 %t5257, i64 1, i64 %a6, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5262
else1121:
  %t5263 = or i64 %a5, 8
  %t5264 = and i64 %t5263, 7
  %t5265 = icmp eq i64 %t5264, 0
  br i1 %t5265, label %fixfast1122, label %fixslow1123
fixfast1122:
  %t5266 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a5, i64 8)
  %t5267 = extractvalue {i64, i1} %t5266, 0
  %t5268 = extractvalue {i64, i1} %t5266, 1
  br i1 %t5268, label %fixslow1123, label %fixmerge1124
fixslow1123:
  %t5269 = call i64 @rt_add(i64 %a5, i64 8)
  br label %fixmerge1124
fixmerge1124:
  %t5270 = phi i64 [ %t5267, %fixfast1122 ], [ %t5269, %fixslow1123 ]
  %t5271 = load i64, ptr @"scheme.base:str-map-call"
  call void @rt_check_callable(i64 %t5271)
  %t5272 = and i64 %t5271, -8
  %t5273 = inttoptr i64 %t5272 to ptr
  %t5274 = load i64, ptr %t5273
  %t5275 = inttoptr i64 %t5274 to ptr
  %t5276 = call fastcc i64%t5275(i64 %t5271, i64 5, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a5, i64 0, i64 0, i64 0, ptr null)
  %t5277 = load i64, ptr @"scheme.base:str-map-piece"
  call void @rt_check_callable(i64 %t5277)
  %t5278 = and i64 %t5277, -8
  %t5279 = inttoptr i64 %t5278 to ptr
  %t5280 = load i64, ptr %t5279
  %t5281 = inttoptr i64 %t5280 to ptr
  %t5282 = call fastcc i64%t5281(i64 %t5277, i64 1, i64 %t5276, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5283 = call i64 @rt_cons(i64 %t5282, i64 %a6)
  %t5284 = load i64, ptr @"scheme.base:str-map-rest"
  call void @rt_check_callable(i64 %t5284)
  %t5285 = and i64 %t5284, -8
  %t5286 = inttoptr i64 %t5285 to ptr
  %t5287 = load i64, ptr %t5286
  %t5288 = inttoptr i64 %t5287 to ptr
  %t5289 = musttail call fastcc i64 %t5288(i64 %t5284, i64 7, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %t5270, i64 %t5283, i64 0, ptr null)
  ret i64 %t5289
}

define fastcc i64 @"scheme.base:code_1031"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5294 = icmp eq i64 %argc, 1
  br i1 %t5294, label %argok1126, label %arityerr1125
arityerr1125:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.352)
  unreachable
argok1126:
  %t5295 = and i64 %self, -8
  %t5296 = inttoptr i64 %t5295 to ptr
  %t5297 = getelementptr i64, ptr %t5296, i64 1
  %t5298 = load i64, ptr %t5297
  %t5299 = or i64 %a0, %t5298
  %t5300 = and i64 %t5299, 7
  %t5301 = icmp eq i64 %t5300, 0
  br i1 %t5301, label %fixfast1127, label %fixslow1128
fixfast1127:
  %t5302 = icmp eq i64 %a0, %t5298
  %t5303 = select i1 %t5302, i64 257, i64 1
  br label %fixmerge1129
fixslow1128:
  %t5304 = call i64 @rt_num_eq(i64 %a0, i64 %t5298)
  br label %fixmerge1129
fixmerge1129:
  %t5305 = phi i64 [ %t5303, %fixfast1127 ], [ %t5304, %fixslow1128 ]
  %t5306 = icmp ne i64 %t5305, 1
  br i1 %t5306, label %then1130, label %else1131
then1130:
  %t5307 = and i64 %self, -8
  %t5308 = inttoptr i64 %t5307 to ptr
  %t5309 = getelementptr i64, ptr %t5308, i64 3
  %t5310 = load i64, ptr %t5309
  %t5311 = call i64 @rt_cdr(i64 %t5310)
  %t5312 = and i64 %self, -8
  %t5313 = inttoptr i64 %t5312 to ptr
  %t5314 = getelementptr i64, ptr %t5313, i64 4
  %t5315 = load i64, ptr %t5314
  %t5316 = and i64 %self, -8
  %t5317 = inttoptr i64 %t5316 to ptr
  %t5318 = getelementptr i64, ptr %t5317, i64 2
  %t5319 = load i64, ptr %t5318
  %t5320 = musttail call fastcc i64 @"scheme.base:code_1029"(i64 %t5319, i64 2, i64 %t5311, i64 %t5315, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5320
else1131:
  %t5321 = and i64 %self, -8
  %t5322 = inttoptr i64 %t5321 to ptr
  %t5323 = getelementptr i64, ptr %t5322, i64 5
  %t5324 = load i64, ptr %t5323
  %t5325 = and i64 %self, -8
  %t5326 = inttoptr i64 %t5325 to ptr
  %t5327 = getelementptr i64, ptr %t5326, i64 4
  %t5328 = load i64, ptr %t5327
  %t5329 = or i64 %t5328, %a0
  %t5330 = and i64 %t5329, 7
  %t5331 = icmp eq i64 %t5330, 0
  br i1 %t5331, label %fixfast1132, label %fixslow1133
fixfast1132:
  %t5332 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5328, i64 %a0)
  %t5333 = extractvalue {i64, i1} %t5332, 0
  %t5334 = extractvalue {i64, i1} %t5332, 1
  br i1 %t5334, label %fixslow1133, label %fixmerge1134
fixslow1133:
  %t5335 = call i64 @rt_add(i64 %t5328, i64 %a0)
  br label %fixmerge1134
fixmerge1134:
  %t5336 = phi i64 [ %t5333, %fixfast1132 ], [ %t5335, %fixslow1133 ]
  %t5337 = and i64 %self, -8
  %t5338 = inttoptr i64 %t5337 to ptr
  %t5339 = getelementptr i64, ptr %t5338, i64 6
  %t5340 = load i64, ptr %t5339
  %t5341 = call i64 @rt_string_ref(i64 %t5340, i64 %a0)
  %t5342 = call i64 @rt_string_set(i64 %t5324, i64 %t5336, i64 %t5341)
  %t5343 = or i64 %a0, 8
  %t5344 = and i64 %t5343, 7
  %t5345 = icmp eq i64 %t5344, 0
  br i1 %t5345, label %fixfast1135, label %fixslow1136
fixfast1135:
  %t5346 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5347 = extractvalue {i64, i1} %t5346, 0
  %t5348 = extractvalue {i64, i1} %t5346, 1
  br i1 %t5348, label %fixslow1136, label %fixmerge1137
fixslow1136:
  %t5349 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1137
fixmerge1137:
  %t5350 = phi i64 [ %t5347, %fixfast1135 ], [ %t5349, %fixslow1136 ]
  %t5351 = musttail call fastcc i64 @"scheme.base:code_1031"(i64 %self, i64 1, i64 %t5350, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5351
}

define fastcc i64 @"scheme.base:code_1029"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5352 = icmp eq i64 %argc, 2
  br i1 %t5352, label %argok1139, label %arityerr1138
arityerr1138:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.354)
  unreachable
argok1139:
  %t5353 = call i64 @rt_null_p(i64 %a0)
  %t5354 = icmp ne i64 %t5353, 1
  br i1 %t5354, label %then1140, label %else1141
then1140:
  %t5355 = and i64 %self, -8
  %t5356 = inttoptr i64 %t5355 to ptr
  %t5357 = getelementptr i64, ptr %t5356, i64 1
  %t5358 = load i64, ptr %t5357
  ret i64 %t5358
else1141:
  %t5359 = call i64 @rt_car(i64 %a0)
  %t5360 = call i64 @rt_string_length(i64 %t5359)
  %t5361 = or i64 %a1, %t5360
  %t5362 = and i64 %t5361, 7
  %t5363 = icmp eq i64 %t5362, 0
  br i1 %t5363, label %fixfast1142, label %fixslow1143
fixfast1142:
  %t5364 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a1, i64 %t5360)
  %t5365 = extractvalue {i64, i1} %t5364, 0
  %t5366 = extractvalue {i64, i1} %t5364, 1
  br i1 %t5366, label %fixslow1143, label %fixmerge1144
fixslow1143:
  %t5367 = call i64 @rt_sub(i64 %a1, i64 %t5360)
  br label %fixmerge1144
fixmerge1144:
  %t5368 = phi i64 [ %t5365, %fixfast1142 ], [ %t5367, %fixslow1143 ]
  %t5369 = call ptr @rt_alloc_words(i64 8)
  %t5370 = ptrtoint ptr %t5369 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1031" to i64), ptr %t5369
  %t5371 = or i64 %t5370, 4
  %t5372 = getelementptr i64, ptr %t5369, i64 1
  store i64 %t5360, ptr %t5372
  %t5373 = and i64 %self, -8
  %t5374 = inttoptr i64 %t5373 to ptr
  %t5375 = getelementptr i64, ptr %t5374, i64 2
  %t5376 = load i64, ptr %t5375
  %t5377 = getelementptr i64, ptr %t5369, i64 2
  store i64 %t5376, ptr %t5377
  %t5378 = getelementptr i64, ptr %t5369, i64 3
  store i64 %a0, ptr %t5378
  %t5379 = getelementptr i64, ptr %t5369, i64 4
  store i64 %t5368, ptr %t5379
  %t5380 = and i64 %self, -8
  %t5381 = inttoptr i64 %t5380 to ptr
  %t5382 = getelementptr i64, ptr %t5381, i64 1
  %t5383 = load i64, ptr %t5382
  %t5384 = getelementptr i64, ptr %t5369, i64 5
  store i64 %t5383, ptr %t5384
  %t5385 = getelementptr i64, ptr %t5369, i64 6
  store i64 %t5359, ptr %t5385
  %t5386 = getelementptr i64, ptr %t5369, i64 7
  store i64 %t5371, ptr %t5386
  %t5387 = musttail call fastcc i64 @"scheme.base:code_1031"(i64 %t5371, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5387
}

define fastcc i64 @"scheme.base:code:str-concat-reverse"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5388 = icmp eq i64 %argc, 1
  br i1 %t5388, label %argok1146, label %arityerr1145
arityerr1145:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.356)
  unreachable
argok1146:
  %t5389 = load i64, ptr @"scheme.base:str-total-length"
  call void @rt_check_callable(i64 %t5389)
  %t5390 = and i64 %t5389, -8
  %t5391 = inttoptr i64 %t5390 to ptr
  %t5392 = load i64, ptr %t5391
  %t5393 = inttoptr i64 %t5392 to ptr
  %t5394 = call fastcc i64%t5393(i64 %t5389, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5395 = call i64 @rt_make_string_fill(i64 %t5394, i64 8201)
  %t5396 = call ptr @rt_alloc_words(i64 3)
  %t5397 = ptrtoint ptr %t5396 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1029" to i64), ptr %t5396
  %t5398 = or i64 %t5397, 4
  %t5399 = getelementptr i64, ptr %t5396, i64 1
  store i64 %t5395, ptr %t5399
  %t5400 = getelementptr i64, ptr %t5396, i64 2
  store i64 %t5398, ptr %t5400
  %t5401 = call i64 @rt_string_length(i64 %t5395)
  %t5402 = musttail call fastcc i64 @"scheme.base:code_1029"(i64 %t5398, i64 2, i64 %a0, i64 %t5401, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5402
}

define fastcc i64 @"scheme.base:code:str-total-length"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5407 = icmp eq i64 %argc, 2
  br i1 %t5407, label %argok1148, label %arityerr1147
arityerr1147:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.358)
  unreachable
argok1148:
  %t5408 = call i64 @rt_null_p(i64 %a0)
  %t5409 = icmp ne i64 %t5408, 1
  br i1 %t5409, label %then1149, label %else1150
then1149:
  ret i64 %a1
else1150:
  %t5410 = call i64 @rt_cdr(i64 %a0)
  %t5411 = call i64 @rt_car(i64 %a0)
  %t5412 = call i64 @rt_string_length(i64 %t5411)
  %t5413 = or i64 %a1, %t5412
  %t5414 = and i64 %t5413, 7
  %t5415 = icmp eq i64 %t5414, 0
  br i1 %t5415, label %fixfast1151, label %fixslow1152
fixfast1151:
  %t5416 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t5412)
  %t5417 = extractvalue {i64, i1} %t5416, 0
  %t5418 = extractvalue {i64, i1} %t5416, 1
  br i1 %t5418, label %fixslow1152, label %fixmerge1153
fixslow1152:
  %t5419 = call i64 @rt_add(i64 %a1, i64 %t5412)
  br label %fixmerge1153
fixmerge1153:
  %t5420 = phi i64 [ %t5417, %fixfast1151 ], [ %t5419, %fixslow1152 ]
  %t5421 = load i64, ptr @"scheme.base:str-total-length"
  call void @rt_check_callable(i64 %t5421)
  %t5422 = and i64 %t5421, -8
  %t5423 = inttoptr i64 %t5422 to ptr
  %t5424 = load i64, ptr %t5423
  %t5425 = inttoptr i64 %t5424 to ptr
  %t5426 = musttail call fastcc i64 %t5425(i64 %t5421, i64 2, i64 %t5410, i64 %t5420, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5426
}

define fastcc i64 @"scheme.base:code_1051"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5431 = icmp eq i64 %argc, 1
  br i1 %t5431, label %argok1155, label %arityerr1154
arityerr1154:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.360)
  unreachable
argok1155:
  %t5432 = and i64 %self, -8
  %t5433 = inttoptr i64 %t5432 to ptr
  %t5434 = getelementptr i64, ptr %t5433, i64 1
  %t5435 = load i64, ptr %t5434
  %t5436 = or i64 %a0, %t5435
  %t5437 = and i64 %t5436, 7
  %t5438 = icmp eq i64 %t5437, 0
  br i1 %t5438, label %fixfast1156, label %fixslow1157
fixfast1156:
  %t5439 = icmp eq i64 %a0, %t5435
  %t5440 = select i1 %t5439, i64 257, i64 1
  br label %fixmerge1158
fixslow1157:
  %t5441 = call i64 @rt_num_eq(i64 %a0, i64 %t5435)
  br label %fixmerge1158
fixmerge1158:
  %t5442 = phi i64 [ %t5440, %fixfast1156 ], [ %t5441, %fixslow1157 ]
  %t5443 = icmp ne i64 %t5442, 1
  br i1 %t5443, label %then1159, label %else1160
then1159:
  %t5444 = load i64, ptr @"emit.internal:void"
  %t5445 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5444, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5445
else1160:
  %t5446 = and i64 %self, -8
  %t5447 = inttoptr i64 %t5446 to ptr
  %t5448 = getelementptr i64, ptr %t5447, i64 3
  %t5449 = load i64, ptr %t5448
  %t5450 = call i64 @rt_string_ref(i64 %t5449, i64 %a0)
  %t5451 = and i64 %self, -8
  %t5452 = inttoptr i64 %t5451 to ptr
  %t5453 = getelementptr i64, ptr %t5452, i64 2
  %t5454 = load i64, ptr %t5453
  call void @rt_check_callable(i64 %t5454)
  %t5455 = and i64 %t5454, -8
  %t5456 = inttoptr i64 %t5455 to ptr
  %t5457 = load i64, ptr %t5456
  %t5458 = inttoptr i64 %t5457 to ptr
  %t5459 = call fastcc i64%t5458(i64 %t5454, i64 1, i64 %t5450, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5460 = or i64 %a0, 8
  %t5461 = and i64 %t5460, 7
  %t5462 = icmp eq i64 %t5461, 0
  br i1 %t5462, label %fixfast1161, label %fixslow1162
fixfast1161:
  %t5463 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5464 = extractvalue {i64, i1} %t5463, 0
  %t5465 = extractvalue {i64, i1} %t5463, 1
  br i1 %t5465, label %fixslow1162, label %fixmerge1163
fixslow1162:
  %t5466 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1163
fixmerge1163:
  %t5467 = phi i64 [ %t5464, %fixfast1161 ], [ %t5466, %fixslow1162 ]
  %t5468 = musttail call fastcc i64 @"scheme.base:code_1051"(i64 %self, i64 1, i64 %t5467, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5468
}

define fastcc i64 @"scheme.base:code_1053"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5469 = icmp eq i64 %argc, 1
  br i1 %t5469, label %argok1165, label %arityerr1164
arityerr1164:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.362)
  unreachable
argok1165:
  %t5470 = and i64 %self, -8
  %t5471 = inttoptr i64 %t5470 to ptr
  %t5472 = getelementptr i64, ptr %t5471, i64 1
  %t5473 = load i64, ptr %t5472
  %t5474 = or i64 %a0, %t5473
  %t5475 = and i64 %t5474, 7
  %t5476 = icmp eq i64 %t5475, 0
  br i1 %t5476, label %fixfast1166, label %fixslow1167
fixfast1166:
  %t5477 = icmp eq i64 %a0, %t5473
  %t5478 = select i1 %t5477, i64 257, i64 1
  br label %fixmerge1168
fixslow1167:
  %t5479 = call i64 @rt_num_eq(i64 %a0, i64 %t5473)
  br label %fixmerge1168
fixmerge1168:
  %t5480 = phi i64 [ %t5478, %fixfast1166 ], [ %t5479, %fixslow1167 ]
  %t5481 = icmp ne i64 %t5480, 1
  br i1 %t5481, label %then1169, label %else1170
then1169:
  %t5482 = load i64, ptr @"emit.internal:void"
  %t5483 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5482, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5483
else1170:
  %t5484 = and i64 %self, -8
  %t5485 = inttoptr i64 %t5484 to ptr
  %t5486 = getelementptr i64, ptr %t5485, i64 3
  %t5487 = load i64, ptr %t5486
  %t5488 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5488)
  %t5489 = and i64 %t5488, -8
  %t5490 = inttoptr i64 %t5489 to ptr
  %t5491 = load i64, ptr %t5490
  %t5492 = inttoptr i64 %t5491 to ptr
  %t5493 = call fastcc i64%t5492(i64 %t5488, i64 2, i64 %t5487, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5494 = and i64 %self, -8
  %t5495 = inttoptr i64 %t5494 to ptr
  %t5496 = getelementptr i64, ptr %t5495, i64 2
  %t5497 = load i64, ptr %t5496
  call void @rt_check_callable(i64 %t5497)
  %t5498 = and i64 %t5497, -8
  %t5499 = inttoptr i64 %t5498 to ptr
  %t5500 = load i64, ptr %t5499
  %t5501 = inttoptr i64 %t5500 to ptr
  %t5502 = call i64 @rt_list_length(i64 %t5493)
  %t5503 = add i64 0, %t5502
  %t5504 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t5493, i64 8)
  %t5516 = getelementptr i64, ptr %t5504, i64 0
  %t5508 = load i64, ptr %t5516
  %t5517 = getelementptr i64, ptr %t5504, i64 1
  %t5509 = load i64, ptr %t5517
  %t5518 = getelementptr i64, ptr %t5504, i64 2
  %t5510 = load i64, ptr %t5518
  %t5519 = getelementptr i64, ptr %t5504, i64 3
  %t5511 = load i64, ptr %t5519
  %t5520 = getelementptr i64, ptr %t5504, i64 4
  %t5512 = load i64, ptr %t5520
  %t5521 = getelementptr i64, ptr %t5504, i64 5
  %t5513 = load i64, ptr %t5521
  %t5522 = getelementptr i64, ptr %t5504, i64 6
  %t5514 = load i64, ptr %t5522
  %t5523 = getelementptr i64, ptr %t5504, i64 7
  %t5515 = load i64, ptr %t5523
  %t5505 = icmp sgt i64 %t5503, 8
  %t5506 = getelementptr i64, ptr %t5504, i64 8
  %t5507 = select i1 %t5505, ptr %t5506, ptr null
  %t5524 = call fastcc i64%t5501(i64 %t5497, i64 %t5503, i64 %t5508, i64 %t5509, i64 %t5510, i64 %t5511, i64 %t5512, i64 %t5513, i64 %t5514, i64 %t5515, ptr %t5507)
  %t5525 = or i64 %a0, 8
  %t5526 = and i64 %t5525, 7
  %t5527 = icmp eq i64 %t5526, 0
  br i1 %t5527, label %fixfast1171, label %fixslow1172
fixfast1171:
  %t5528 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5529 = extractvalue {i64, i1} %t5528, 0
  %t5530 = extractvalue {i64, i1} %t5528, 1
  br i1 %t5530, label %fixslow1172, label %fixmerge1173
fixslow1172:
  %t5531 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1173
fixmerge1173:
  %t5532 = phi i64 [ %t5529, %fixfast1171 ], [ %t5531, %fixslow1172 ]
  %t5533 = musttail call fastcc i64 @"scheme.base:code_1053"(i64 %self, i64 1, i64 %t5532, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5533
}

define fastcc i64 @"scheme.base:code:string-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5534 = icmp sge i64 %argc, 2
  br i1 %t5534, label %argok1175, label %arityerr1174
arityerr1174:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.364)
  unreachable
argok1175:
  %t5535 = call ptr @rt_alloc_words(i64 8)
  %t5536 = getelementptr i64, ptr %t5535, i64 0
  store i64 %a0, ptr %t5536
  %t5537 = getelementptr i64, ptr %t5535, i64 1
  store i64 %a1, ptr %t5537
  %t5538 = getelementptr i64, ptr %t5535, i64 2
  store i64 %a2, ptr %t5538
  %t5539 = getelementptr i64, ptr %t5535, i64 3
  store i64 %a3, ptr %t5539
  %t5540 = getelementptr i64, ptr %t5535, i64 4
  store i64 %a4, ptr %t5540
  %t5541 = getelementptr i64, ptr %t5535, i64 5
  store i64 %a5, ptr %t5541
  %t5542 = getelementptr i64, ptr %t5535, i64 6
  store i64 %a6, ptr %t5542
  %t5543 = getelementptr i64, ptr %t5535, i64 7
  store i64 %a7, ptr %t5543
  %t5544 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t5535, ptr %overflow)
  %t5545 = call i64 @rt_null_p(i64 %t5544)
  %t5546 = icmp ne i64 %t5545, 1
  br i1 %t5546, label %then1176, label %else1177
then1176:
  %t5547 = call i64 @rt_string_length(i64 %a1)
  %t5548 = call ptr @rt_alloc_words(i64 5)
  %t5549 = ptrtoint ptr %t5548 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1051" to i64), ptr %t5548
  %t5550 = or i64 %t5549, 4
  %t5551 = getelementptr i64, ptr %t5548, i64 1
  store i64 %t5547, ptr %t5551
  %t5552 = getelementptr i64, ptr %t5548, i64 2
  store i64 %a0, ptr %t5552
  %t5553 = getelementptr i64, ptr %t5548, i64 3
  store i64 %a1, ptr %t5553
  %t5554 = getelementptr i64, ptr %t5548, i64 4
  store i64 %t5550, ptr %t5554
  %t5555 = musttail call fastcc i64 @"scheme.base:code_1051"(i64 %t5550, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5555
else1177:
  %t5556 = call i64 @rt_cons(i64 %a1, i64 %t5544)
  %t5557 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5557)
  %t5558 = and i64 %t5557, -8
  %t5559 = inttoptr i64 %t5558 to ptr
  %t5560 = load i64, ptr %t5559
  %t5561 = inttoptr i64 %t5560 to ptr
  %t5562 = call fastcc i64%t5561(i64 %t5557, i64 1, i64 %t5556, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5563 = call ptr @rt_alloc_words(i64 5)
  %t5564 = ptrtoint ptr %t5563 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1053" to i64), ptr %t5563
  %t5565 = or i64 %t5564, 4
  %t5566 = getelementptr i64, ptr %t5563, i64 1
  store i64 %t5562, ptr %t5566
  %t5567 = getelementptr i64, ptr %t5563, i64 2
  store i64 %a0, ptr %t5567
  %t5568 = getelementptr i64, ptr %t5563, i64 3
  store i64 %t5556, ptr %t5568
  %t5569 = getelementptr i64, ptr %t5563, i64 4
  store i64 %t5565, ptr %t5569
  %t5570 = musttail call fastcc i64 @"scheme.base:code_1053"(i64 %t5565, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5570
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5571 = call i64 @rt_null_p(i64 2)
  %t5572 = icmp ne i64 %t5571, 1
  br i1 %t5572, label %then1178, label %else1179
then1178:
  %t5573 = call i64 @rt_string_length(i64 %a1)
  %t5574 = call ptr @rt_alloc_words(i64 5)
  %t5575 = ptrtoint ptr %t5574 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1051" to i64), ptr %t5574
  %t5576 = or i64 %t5575, 4
  %t5577 = getelementptr i64, ptr %t5574, i64 1
  store i64 %t5573, ptr %t5577
  %t5578 = getelementptr i64, ptr %t5574, i64 2
  store i64 %a0, ptr %t5578
  %t5579 = getelementptr i64, ptr %t5574, i64 3
  store i64 %a1, ptr %t5579
  %t5580 = getelementptr i64, ptr %t5574, i64 4
  store i64 %t5576, ptr %t5580
  %t5581 = musttail call fastcc i64 @"scheme.base:code_1051"(i64 %t5576, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5581
else1179:
  %t5582 = call i64 @rt_cons(i64 %a1, i64 2)
  %t5583 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5583)
  %t5584 = and i64 %t5583, -8
  %t5585 = inttoptr i64 %t5584 to ptr
  %t5586 = load i64, ptr %t5585
  %t5587 = inttoptr i64 %t5586 to ptr
  %t5588 = call fastcc i64%t5587(i64 %t5583, i64 1, i64 %t5582, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5589 = call ptr @rt_alloc_words(i64 5)
  %t5590 = ptrtoint ptr %t5589 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1053" to i64), ptr %t5589
  %t5591 = or i64 %t5590, 4
  %t5592 = getelementptr i64, ptr %t5589, i64 1
  store i64 %t5588, ptr %t5592
  %t5593 = getelementptr i64, ptr %t5589, i64 2
  store i64 %a0, ptr %t5593
  %t5594 = getelementptr i64, ptr %t5589, i64 3
  store i64 %t5582, ptr %t5594
  %t5595 = getelementptr i64, ptr %t5589, i64 4
  store i64 %t5591, ptr %t5595
  %t5596 = musttail call fastcc i64 @"scheme.base:code_1053"(i64 %t5591, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5596
}

define fastcc i64 @"scheme.base:code:str-min-len"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5601 = icmp eq i64 %argc, 1
  br i1 %t5601, label %argok1181, label %arityerr1180
arityerr1180:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.366)
  unreachable
argok1181:
  %t5602 = call i64 @rt_cdr(i64 %a0)
  %t5603 = call i64 @rt_null_p(i64 %t5602)
  %t5604 = icmp ne i64 %t5603, 1
  br i1 %t5604, label %then1182, label %else1183
then1182:
  %t5605 = call i64 @rt_car(i64 %a0)
  %t5606 = call i64 @rt_string_length(i64 %t5605)
  ret i64 %t5606
else1183:
  %t5607 = call i64 @rt_car(i64 %a0)
  %t5608 = call i64 @rt_string_length(i64 %t5607)
  %t5609 = call i64 @rt_cdr(i64 %a0)
  %t5610 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5610)
  %t5611 = and i64 %t5610, -8
  %t5612 = inttoptr i64 %t5611 to ptr
  %t5613 = load i64, ptr %t5612
  %t5614 = inttoptr i64 %t5613 to ptr
  %t5615 = call fastcc i64%t5614(i64 %t5610, i64 1, i64 %t5609, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5616 = or i64 %t5608, %t5615
  %t5617 = and i64 %t5616, 7
  %t5618 = icmp eq i64 %t5617, 0
  br i1 %t5618, label %fixfast1184, label %fixslow1185
fixfast1184:
  %t5619 = icmp slt i64 %t5608, %t5615
  %t5620 = select i1 %t5619, i64 257, i64 1
  br label %fixmerge1186
fixslow1185:
  %t5621 = call i64 @rt_lt(i64 %t5608, i64 %t5615)
  br label %fixmerge1186
fixmerge1186:
  %t5622 = phi i64 [ %t5620, %fixfast1184 ], [ %t5621, %fixslow1185 ]
  %t5623 = icmp ne i64 %t5622, 1
  br i1 %t5623, label %then1187, label %else1188
then1187:
  ret i64 %t5608
else1188:
  ret i64 %t5615
}

define fastcc i64 @"scheme.base:code:str-nth"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5628 = icmp eq i64 %argc, 2
  br i1 %t5628, label %argok1190, label %arityerr1189
arityerr1189:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.368)
  unreachable
argok1190:
  %t5629 = call i64 @rt_null_p(i64 %a0)
  %t5630 = icmp ne i64 %t5629, 1
  br i1 %t5630, label %then1191, label %else1192
then1191:
  ret i64 2
else1192:
  %t5631 = call i64 @rt_car(i64 %a0)
  %t5632 = call i64 @rt_string_ref(i64 %t5631, i64 %a1)
  %t5633 = call i64 @rt_cdr(i64 %a0)
  %t5634 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5634)
  %t5635 = and i64 %t5634, -8
  %t5636 = inttoptr i64 %t5635 to ptr
  %t5637 = load i64, ptr %t5636
  %t5638 = inttoptr i64 %t5637 to ptr
  %t5639 = call fastcc i64%t5638(i64 %t5634, i64 2, i64 %t5633, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5640 = call i64 @rt_cons(i64 %t5632, i64 %t5639)
  ret i64 %t5640
}

define fastcc i64 @"scheme.base:code_1075"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5645 = icmp eq i64 %argc, 1
  br i1 %t5645, label %argok1194, label %arityerr1193
arityerr1193:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.370)
  unreachable
argok1194:
  %t5646 = and i64 %self, -8
  %t5647 = inttoptr i64 %t5646 to ptr
  %t5648 = getelementptr i64, ptr %t5647, i64 1
  %t5649 = load i64, ptr %t5648
  %t5650 = or i64 %a0, %t5649
  %t5651 = and i64 %t5650, 7
  %t5652 = icmp eq i64 %t5651, 0
  br i1 %t5652, label %fixfast1195, label %fixslow1196
fixfast1195:
  %t5653 = icmp eq i64 %a0, %t5649
  %t5654 = select i1 %t5653, i64 257, i64 1
  br label %fixmerge1197
fixslow1196:
  %t5655 = call i64 @rt_num_eq(i64 %a0, i64 %t5649)
  br label %fixmerge1197
fixmerge1197:
  %t5656 = phi i64 [ %t5654, %fixfast1195 ], [ %t5655, %fixslow1196 ]
  %t5657 = icmp ne i64 %t5656, 1
  br i1 %t5657, label %then1198, label %else1199
then1198:
  %t5658 = load i64, ptr @"emit.internal:void"
  %t5659 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5658, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5659
else1199:
  %t5660 = and i64 %self, -8
  %t5661 = inttoptr i64 %t5660 to ptr
  %t5662 = getelementptr i64, ptr %t5661, i64 2
  %t5663 = load i64, ptr %t5662
  %t5664 = and i64 %self, -8
  %t5665 = inttoptr i64 %t5664 to ptr
  %t5666 = getelementptr i64, ptr %t5665, i64 3
  %t5667 = load i64, ptr %t5666
  %t5668 = call i64 @rt_string_set(i64 %t5663, i64 %a0, i64 %t5667)
  %t5669 = or i64 %a0, 8
  %t5670 = and i64 %t5669, 7
  %t5671 = icmp eq i64 %t5670, 0
  br i1 %t5671, label %fixfast1200, label %fixslow1201
fixfast1200:
  %t5672 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5673 = extractvalue {i64, i1} %t5672, 0
  %t5674 = extractvalue {i64, i1} %t5672, 1
  br i1 %t5674, label %fixslow1201, label %fixmerge1202
fixslow1201:
  %t5675 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1202
fixmerge1202:
  %t5676 = phi i64 [ %t5673, %fixfast1200 ], [ %t5675, %fixslow1201 ]
  %t5677 = musttail call fastcc i64 @"scheme.base:code_1075"(i64 %self, i64 1, i64 %t5676, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5677
}

define fastcc i64 @"scheme.base:code:string-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5678 = icmp sge i64 %argc, 2
  br i1 %t5678, label %argok1204, label %arityerr1203
arityerr1203:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.372)
  unreachable
argok1204:
  %t5679 = call ptr @rt_alloc_words(i64 8)
  %t5680 = getelementptr i64, ptr %t5679, i64 0
  store i64 %a0, ptr %t5680
  %t5681 = getelementptr i64, ptr %t5679, i64 1
  store i64 %a1, ptr %t5681
  %t5682 = getelementptr i64, ptr %t5679, i64 2
  store i64 %a2, ptr %t5682
  %t5683 = getelementptr i64, ptr %t5679, i64 3
  store i64 %a3, ptr %t5683
  %t5684 = getelementptr i64, ptr %t5679, i64 4
  store i64 %a4, ptr %t5684
  %t5685 = getelementptr i64, ptr %t5679, i64 5
  store i64 %a5, ptr %t5685
  %t5686 = getelementptr i64, ptr %t5679, i64 6
  store i64 %a6, ptr %t5686
  %t5687 = getelementptr i64, ptr %t5679, i64 7
  store i64 %a7, ptr %t5687
  %t5688 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t5679, ptr %overflow)
  %t5689 = call i64 @rt_string_length(i64 %a0)
  %t5690 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5690)
  %t5691 = and i64 %t5690, -8
  %t5692 = inttoptr i64 %t5691 to ptr
  %t5693 = load i64, ptr %t5692
  %t5694 = inttoptr i64 %t5693 to ptr
  %t5695 = call fastcc i64%t5694(i64 %t5690, i64 1, i64 %t5688, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5696 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5696)
  %t5697 = and i64 %t5696, -8
  %t5698 = inttoptr i64 %t5697 to ptr
  %t5699 = load i64, ptr %t5698
  %t5700 = inttoptr i64 %t5699 to ptr
  %t5701 = call fastcc i64%t5700(i64 %t5696, i64 2, i64 %t5688, i64 %t5689, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5702 = call i64 @rt_intern(ptr @.str.sym.373)
  %t5703 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5703)
  %t5704 = and i64 %t5703, -8
  %t5705 = inttoptr i64 %t5704 to ptr
  %t5706 = load i64, ptr %t5705
  %t5707 = inttoptr i64 %t5706 to ptr
  %t5708 = call fastcc i64%t5707(i64 %t5703, i64 4, i64 %t5702, i64 %t5695, i64 %t5701, i64 %t5689, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5709 = call ptr @rt_alloc_words(i64 5)
  %t5710 = ptrtoint ptr %t5709 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1075" to i64), ptr %t5709
  %t5711 = or i64 %t5710, 4
  %t5712 = getelementptr i64, ptr %t5709, i64 1
  store i64 %t5701, ptr %t5712
  %t5713 = getelementptr i64, ptr %t5709, i64 2
  store i64 %a0, ptr %t5713
  %t5714 = getelementptr i64, ptr %t5709, i64 3
  store i64 %a1, ptr %t5714
  %t5715 = getelementptr i64, ptr %t5709, i64 4
  store i64 %t5711, ptr %t5715
  %t5716 = musttail call fastcc i64 @"scheme.base:code_1075"(i64 %t5711, i64 1, i64 %t5695, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5716
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5717 = call i64 @rt_string_length(i64 %a0)
  %t5718 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5718)
  %t5719 = and i64 %t5718, -8
  %t5720 = inttoptr i64 %t5719 to ptr
  %t5721 = load i64, ptr %t5720
  %t5722 = inttoptr i64 %t5721 to ptr
  %t5723 = call fastcc i64%t5722(i64 %t5718, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5724 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5724)
  %t5725 = and i64 %t5724, -8
  %t5726 = inttoptr i64 %t5725 to ptr
  %t5727 = load i64, ptr %t5726
  %t5728 = inttoptr i64 %t5727 to ptr
  %t5729 = call fastcc i64%t5728(i64 %t5724, i64 2, i64 2, i64 %t5717, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5730 = call i64 @rt_intern(ptr @.str.sym.373)
  %t5731 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5731)
  %t5732 = and i64 %t5731, -8
  %t5733 = inttoptr i64 %t5732 to ptr
  %t5734 = load i64, ptr %t5733
  %t5735 = inttoptr i64 %t5734 to ptr
  %t5736 = call fastcc i64%t5735(i64 %t5731, i64 4, i64 %t5730, i64 %t5723, i64 %t5729, i64 %t5717, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5737 = call ptr @rt_alloc_words(i64 5)
  %t5738 = ptrtoint ptr %t5737 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1075" to i64), ptr %t5737
  %t5739 = or i64 %t5738, 4
  %t5740 = getelementptr i64, ptr %t5737, i64 1
  store i64 %t5729, ptr %t5740
  %t5741 = getelementptr i64, ptr %t5737, i64 2
  store i64 %a0, ptr %t5741
  %t5742 = getelementptr i64, ptr %t5737, i64 3
  store i64 %a1, ptr %t5742
  %t5743 = getelementptr i64, ptr %t5737, i64 4
  store i64 %t5739, ptr %t5743
  %t5744 = musttail call fastcc i64 @"scheme.base:code_1075"(i64 %t5739, i64 1, i64 %t5723, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5744
}

define fastcc i64 @"scheme.base:code_1095"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5749 = icmp eq i64 %argc, 1
  br i1 %t5749, label %argok1206, label %arityerr1205
arityerr1205:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.375)
  unreachable
argok1206:
  %t5750 = or i64 %a0, 0
  %t5751 = and i64 %t5750, 7
  %t5752 = icmp eq i64 %t5751, 0
  br i1 %t5752, label %fixfast1207, label %fixslow1208
fixfast1207:
  %t5753 = icmp slt i64 %a0, 0
  %t5754 = select i1 %t5753, i64 257, i64 1
  br label %fixmerge1209
fixslow1208:
  %t5755 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1209
fixmerge1209:
  %t5756 = phi i64 [ %t5754, %fixfast1207 ], [ %t5755, %fixslow1208 ]
  %t5757 = icmp ne i64 %t5756, 1
  br i1 %t5757, label %then1210, label %else1211
then1210:
  %t5758 = load i64, ptr @"emit.internal:void"
  %t5759 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5758, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5759
else1211:
  %t5760 = and i64 %self, -8
  %t5761 = inttoptr i64 %t5760 to ptr
  %t5762 = getelementptr i64, ptr %t5761, i64 1
  %t5763 = load i64, ptr %t5762
  %t5764 = and i64 %self, -8
  %t5765 = inttoptr i64 %t5764 to ptr
  %t5766 = getelementptr i64, ptr %t5765, i64 2
  %t5767 = load i64, ptr %t5766
  %t5768 = or i64 %t5767, %a0
  %t5769 = and i64 %t5768, 7
  %t5770 = icmp eq i64 %t5769, 0
  br i1 %t5770, label %fixfast1212, label %fixslow1213
fixfast1212:
  %t5771 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5767, i64 %a0)
  %t5772 = extractvalue {i64, i1} %t5771, 0
  %t5773 = extractvalue {i64, i1} %t5771, 1
  br i1 %t5773, label %fixslow1213, label %fixmerge1214
fixslow1213:
  %t5774 = call i64 @rt_add(i64 %t5767, i64 %a0)
  br label %fixmerge1214
fixmerge1214:
  %t5775 = phi i64 [ %t5772, %fixfast1212 ], [ %t5774, %fixslow1213 ]
  %t5776 = and i64 %self, -8
  %t5777 = inttoptr i64 %t5776 to ptr
  %t5778 = getelementptr i64, ptr %t5777, i64 3
  %t5779 = load i64, ptr %t5778
  %t5780 = and i64 %self, -8
  %t5781 = inttoptr i64 %t5780 to ptr
  %t5782 = getelementptr i64, ptr %t5781, i64 4
  %t5783 = load i64, ptr %t5782
  %t5784 = or i64 %t5783, %a0
  %t5785 = and i64 %t5784, 7
  %t5786 = icmp eq i64 %t5785, 0
  br i1 %t5786, label %fixfast1215, label %fixslow1216
fixfast1215:
  %t5787 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5783, i64 %a0)
  %t5788 = extractvalue {i64, i1} %t5787, 0
  %t5789 = extractvalue {i64, i1} %t5787, 1
  br i1 %t5789, label %fixslow1216, label %fixmerge1217
fixslow1216:
  %t5790 = call i64 @rt_add(i64 %t5783, i64 %a0)
  br label %fixmerge1217
fixmerge1217:
  %t5791 = phi i64 [ %t5788, %fixfast1215 ], [ %t5790, %fixslow1216 ]
  %t5792 = call i64 @rt_string_ref(i64 %t5779, i64 %t5791)
  %t5793 = call i64 @rt_string_set(i64 %t5763, i64 %t5775, i64 %t5792)
  %t5794 = or i64 %a0, 8
  %t5795 = and i64 %t5794, 7
  %t5796 = icmp eq i64 %t5795, 0
  br i1 %t5796, label %fixfast1218, label %fixslow1219
fixfast1218:
  %t5797 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t5798 = extractvalue {i64, i1} %t5797, 0
  %t5799 = extractvalue {i64, i1} %t5797, 1
  br i1 %t5799, label %fixslow1219, label %fixmerge1220
fixslow1219:
  %t5800 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1220
fixmerge1220:
  %t5801 = phi i64 [ %t5798, %fixfast1218 ], [ %t5800, %fixslow1219 ]
  %t5802 = musttail call fastcc i64 @"scheme.base:code_1095"(i64 %self, i64 1, i64 %t5801, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5802
}

define fastcc i64 @"scheme.base:code_1097"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5803 = icmp eq i64 %argc, 1
  br i1 %t5803, label %argok1222, label %arityerr1221
arityerr1221:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.377)
  unreachable
argok1222:
  %t5804 = and i64 %self, -8
  %t5805 = inttoptr i64 %t5804 to ptr
  %t5806 = getelementptr i64, ptr %t5805, i64 1
  %t5807 = load i64, ptr %t5806
  %t5808 = and i64 %self, -8
  %t5809 = inttoptr i64 %t5808 to ptr
  %t5810 = getelementptr i64, ptr %t5809, i64 2
  %t5811 = load i64, ptr %t5810
  %t5812 = or i64 %t5807, %t5811
  %t5813 = and i64 %t5812, 7
  %t5814 = icmp eq i64 %t5813, 0
  br i1 %t5814, label %fixfast1223, label %fixslow1224
fixfast1223:
  %t5815 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5807, i64 %t5811)
  %t5816 = extractvalue {i64, i1} %t5815, 0
  %t5817 = extractvalue {i64, i1} %t5815, 1
  br i1 %t5817, label %fixslow1224, label %fixmerge1225
fixslow1224:
  %t5818 = call i64 @rt_sub(i64 %t5807, i64 %t5811)
  br label %fixmerge1225
fixmerge1225:
  %t5819 = phi i64 [ %t5816, %fixfast1223 ], [ %t5818, %fixslow1224 ]
  %t5820 = or i64 %a0, %t5819
  %t5821 = and i64 %t5820, 7
  %t5822 = icmp eq i64 %t5821, 0
  br i1 %t5822, label %fixfast1226, label %fixslow1227
fixfast1226:
  %t5823 = icmp eq i64 %a0, %t5819
  %t5824 = select i1 %t5823, i64 257, i64 1
  br label %fixmerge1228
fixslow1227:
  %t5825 = call i64 @rt_num_eq(i64 %a0, i64 %t5819)
  br label %fixmerge1228
fixmerge1228:
  %t5826 = phi i64 [ %t5824, %fixfast1226 ], [ %t5825, %fixslow1227 ]
  %t5827 = icmp ne i64 %t5826, 1
  br i1 %t5827, label %then1229, label %else1230
then1229:
  %t5828 = load i64, ptr @"emit.internal:void"
  %t5829 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t5828, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5829
else1230:
  %t5830 = and i64 %self, -8
  %t5831 = inttoptr i64 %t5830 to ptr
  %t5832 = getelementptr i64, ptr %t5831, i64 3
  %t5833 = load i64, ptr %t5832
  %t5834 = and i64 %self, -8
  %t5835 = inttoptr i64 %t5834 to ptr
  %t5836 = getelementptr i64, ptr %t5835, i64 4
  %t5837 = load i64, ptr %t5836
  %t5838 = or i64 %t5837, %a0
  %t5839 = and i64 %t5838, 7
  %t5840 = icmp eq i64 %t5839, 0
  br i1 %t5840, label %fixfast1231, label %fixslow1232
fixfast1231:
  %t5841 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5837, i64 %a0)
  %t5842 = extractvalue {i64, i1} %t5841, 0
  %t5843 = extractvalue {i64, i1} %t5841, 1
  br i1 %t5843, label %fixslow1232, label %fixmerge1233
fixslow1232:
  %t5844 = call i64 @rt_add(i64 %t5837, i64 %a0)
  br label %fixmerge1233
fixmerge1233:
  %t5845 = phi i64 [ %t5842, %fixfast1231 ], [ %t5844, %fixslow1232 ]
  %t5846 = and i64 %self, -8
  %t5847 = inttoptr i64 %t5846 to ptr
  %t5848 = getelementptr i64, ptr %t5847, i64 5
  %t5849 = load i64, ptr %t5848
  %t5850 = and i64 %self, -8
  %t5851 = inttoptr i64 %t5850 to ptr
  %t5852 = getelementptr i64, ptr %t5851, i64 2
  %t5853 = load i64, ptr %t5852
  %t5854 = or i64 %t5853, %a0
  %t5855 = and i64 %t5854, 7
  %t5856 = icmp eq i64 %t5855, 0
  br i1 %t5856, label %fixfast1234, label %fixslow1235
fixfast1234:
  %t5857 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5853, i64 %a0)
  %t5858 = extractvalue {i64, i1} %t5857, 0
  %t5859 = extractvalue {i64, i1} %t5857, 1
  br i1 %t5859, label %fixslow1235, label %fixmerge1236
fixslow1235:
  %t5860 = call i64 @rt_add(i64 %t5853, i64 %a0)
  br label %fixmerge1236
fixmerge1236:
  %t5861 = phi i64 [ %t5858, %fixfast1234 ], [ %t5860, %fixslow1235 ]
  %t5862 = call i64 @rt_string_ref(i64 %t5849, i64 %t5861)
  %t5863 = call i64 @rt_string_set(i64 %t5833, i64 %t5845, i64 %t5862)
  %t5864 = or i64 %a0, 8
  %t5865 = and i64 %t5864, 7
  %t5866 = icmp eq i64 %t5865, 0
  br i1 %t5866, label %fixfast1237, label %fixslow1238
fixfast1237:
  %t5867 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5868 = extractvalue {i64, i1} %t5867, 0
  %t5869 = extractvalue {i64, i1} %t5867, 1
  br i1 %t5869, label %fixslow1238, label %fixmerge1239
fixslow1238:
  %t5870 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1239
fixmerge1239:
  %t5871 = phi i64 [ %t5868, %fixfast1237 ], [ %t5870, %fixslow1238 ]
  %t5872 = musttail call fastcc i64 @"scheme.base:code_1097"(i64 %self, i64 1, i64 %t5871, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5872
}

define fastcc i64 @"scheme.base:code:string-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5873 = icmp sge i64 %argc, 3
  br i1 %t5873, label %argok1241, label %arityerr1240
arityerr1240:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.379)
  unreachable
argok1241:
  %t5874 = call ptr @rt_alloc_words(i64 8)
  %t5875 = getelementptr i64, ptr %t5874, i64 0
  store i64 %a0, ptr %t5875
  %t5876 = getelementptr i64, ptr %t5874, i64 1
  store i64 %a1, ptr %t5876
  %t5877 = getelementptr i64, ptr %t5874, i64 2
  store i64 %a2, ptr %t5877
  %t5878 = getelementptr i64, ptr %t5874, i64 3
  store i64 %a3, ptr %t5878
  %t5879 = getelementptr i64, ptr %t5874, i64 4
  store i64 %a4, ptr %t5879
  %t5880 = getelementptr i64, ptr %t5874, i64 5
  store i64 %a5, ptr %t5880
  %t5881 = getelementptr i64, ptr %t5874, i64 6
  store i64 %a6, ptr %t5881
  %t5882 = getelementptr i64, ptr %t5874, i64 7
  store i64 %a7, ptr %t5882
  %t5883 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %t5874, ptr %overflow)
  %t5884 = call i64 @rt_string_length(i64 %a2)
  %t5885 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5885)
  %t5886 = and i64 %t5885, -8
  %t5887 = inttoptr i64 %t5886 to ptr
  %t5888 = load i64, ptr %t5887
  %t5889 = inttoptr i64 %t5888 to ptr
  %t5890 = call fastcc i64%t5889(i64 %t5885, i64 1, i64 %t5883, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5891 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5891)
  %t5892 = and i64 %t5891, -8
  %t5893 = inttoptr i64 %t5892 to ptr
  %t5894 = load i64, ptr %t5893
  %t5895 = inttoptr i64 %t5894 to ptr
  %t5896 = call fastcc i64%t5895(i64 %t5891, i64 2, i64 %t5883, i64 %t5884, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5897 = call i64 @rt_intern(ptr @.str.sym.380)
  %t5898 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5898)
  %t5899 = and i64 %t5898, -8
  %t5900 = inttoptr i64 %t5899 to ptr
  %t5901 = load i64, ptr %t5900
  %t5902 = inttoptr i64 %t5901 to ptr
  %t5903 = call fastcc i64%t5902(i64 %t5898, i64 4, i64 %t5897, i64 %t5890, i64 %t5896, i64 %t5884, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5904 = call i64 @rt_intern(ptr @.str.sym.380)
  %t5905 = or i64 %t5896, %t5890
  %t5906 = and i64 %t5905, 7
  %t5907 = icmp eq i64 %t5906, 0
  br i1 %t5907, label %fixfast1242, label %fixslow1243
fixfast1242:
  %t5908 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5896, i64 %t5890)
  %t5909 = extractvalue {i64, i1} %t5908, 0
  %t5910 = extractvalue {i64, i1} %t5908, 1
  br i1 %t5910, label %fixslow1243, label %fixmerge1244
fixslow1243:
  %t5911 = call i64 @rt_sub(i64 %t5896, i64 %t5890)
  br label %fixmerge1244
fixmerge1244:
  %t5912 = phi i64 [ %t5909, %fixfast1242 ], [ %t5911, %fixslow1243 ]
  %t5913 = or i64 %a1, %t5912
  %t5914 = and i64 %t5913, 7
  %t5915 = icmp eq i64 %t5914, 0
  br i1 %t5915, label %fixfast1245, label %fixslow1246
fixfast1245:
  %t5916 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t5912)
  %t5917 = extractvalue {i64, i1} %t5916, 0
  %t5918 = extractvalue {i64, i1} %t5916, 1
  br i1 %t5918, label %fixslow1246, label %fixmerge1247
fixslow1246:
  %t5919 = call i64 @rt_add(i64 %a1, i64 %t5912)
  br label %fixmerge1247
fixmerge1247:
  %t5920 = phi i64 [ %t5917, %fixfast1245 ], [ %t5919, %fixslow1246 ]
  %t5921 = call i64 @rt_string_length(i64 %a0)
  %t5922 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5922)
  %t5923 = and i64 %t5922, -8
  %t5924 = inttoptr i64 %t5923 to ptr
  %t5925 = load i64, ptr %t5924
  %t5926 = inttoptr i64 %t5925 to ptr
  %t5927 = call fastcc i64%t5926(i64 %t5922, i64 4, i64 %t5904, i64 %a1, i64 %t5920, i64 %t5921, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5928 = or i64 %t5890, %a1
  %t5929 = and i64 %t5928, 7
  %t5930 = icmp eq i64 %t5929, 0
  br i1 %t5930, label %fixfast1248, label %fixslow1249
fixfast1248:
  %t5931 = icmp slt i64 %t5890, %a1
  %t5932 = select i1 %t5931, i64 257, i64 1
  br label %fixmerge1250
fixslow1249:
  %t5933 = call i64 @rt_lt(i64 %t5890, i64 %a1)
  br label %fixmerge1250
fixmerge1250:
  %t5934 = phi i64 [ %t5932, %fixfast1248 ], [ %t5933, %fixslow1249 ]
  %t5935 = icmp ne i64 %t5934, 1
  br i1 %t5935, label %then1251, label %else1252
then1251:
  %t5936 = call ptr @rt_alloc_words(i64 6)
  %t5937 = ptrtoint ptr %t5936 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1095" to i64), ptr %t5936
  %t5938 = or i64 %t5937, 4
  %t5939 = getelementptr i64, ptr %t5936, i64 1
  store i64 %a0, ptr %t5939
  %t5940 = getelementptr i64, ptr %t5936, i64 2
  store i64 %a1, ptr %t5940
  %t5941 = getelementptr i64, ptr %t5936, i64 3
  store i64 %a2, ptr %t5941
  %t5942 = getelementptr i64, ptr %t5936, i64 4
  store i64 %t5890, ptr %t5942
  %t5943 = getelementptr i64, ptr %t5936, i64 5
  store i64 %t5938, ptr %t5943
  %t5944 = or i64 %t5896, %t5890
  %t5945 = and i64 %t5944, 7
  %t5946 = icmp eq i64 %t5945, 0
  br i1 %t5946, label %fixfast1253, label %fixslow1254
fixfast1253:
  %t5947 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5896, i64 %t5890)
  %t5948 = extractvalue {i64, i1} %t5947, 0
  %t5949 = extractvalue {i64, i1} %t5947, 1
  br i1 %t5949, label %fixslow1254, label %fixmerge1255
fixslow1254:
  %t5950 = call i64 @rt_sub(i64 %t5896, i64 %t5890)
  br label %fixmerge1255
fixmerge1255:
  %t5951 = phi i64 [ %t5948, %fixfast1253 ], [ %t5950, %fixslow1254 ]
  %t5952 = or i64 %t5951, 8
  %t5953 = and i64 %t5952, 7
  %t5954 = icmp eq i64 %t5953, 0
  br i1 %t5954, label %fixfast1256, label %fixslow1257
fixfast1256:
  %t5955 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5951, i64 8)
  %t5956 = extractvalue {i64, i1} %t5955, 0
  %t5957 = extractvalue {i64, i1} %t5955, 1
  br i1 %t5957, label %fixslow1257, label %fixmerge1258
fixslow1257:
  %t5958 = call i64 @rt_sub(i64 %t5951, i64 8)
  br label %fixmerge1258
fixmerge1258:
  %t5959 = phi i64 [ %t5956, %fixfast1256 ], [ %t5958, %fixslow1257 ]
  %t5960 = musttail call fastcc i64 @"scheme.base:code_1095"(i64 %t5938, i64 1, i64 %t5959, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5960
else1252:
  %t5961 = call ptr @rt_alloc_words(i64 7)
  %t5962 = ptrtoint ptr %t5961 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1097" to i64), ptr %t5961
  %t5963 = or i64 %t5962, 4
  %t5964 = getelementptr i64, ptr %t5961, i64 1
  store i64 %t5896, ptr %t5964
  %t5965 = getelementptr i64, ptr %t5961, i64 2
  store i64 %t5890, ptr %t5965
  %t5966 = getelementptr i64, ptr %t5961, i64 3
  store i64 %a0, ptr %t5966
  %t5967 = getelementptr i64, ptr %t5961, i64 4
  store i64 %a1, ptr %t5967
  %t5968 = getelementptr i64, ptr %t5961, i64 5
  store i64 %a2, ptr %t5968
  %t5969 = getelementptr i64, ptr %t5961, i64 6
  store i64 %t5963, ptr %t5969
  %t5970 = musttail call fastcc i64 @"scheme.base:code_1097"(i64 %t5963, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5970
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5971 = call i64 @rt_string_length(i64 %a2)
  %t5972 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5972)
  %t5973 = and i64 %t5972, -8
  %t5974 = inttoptr i64 %t5973 to ptr
  %t5975 = load i64, ptr %t5974
  %t5976 = inttoptr i64 %t5975 to ptr
  %t5977 = call fastcc i64%t5976(i64 %t5972, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5978 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5978)
  %t5979 = and i64 %t5978, -8
  %t5980 = inttoptr i64 %t5979 to ptr
  %t5981 = load i64, ptr %t5980
  %t5982 = inttoptr i64 %t5981 to ptr
  %t5983 = call fastcc i64%t5982(i64 %t5978, i64 2, i64 2, i64 %t5971, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5984 = call i64 @rt_intern(ptr @.str.sym.380)
  %t5985 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5985)
  %t5986 = and i64 %t5985, -8
  %t5987 = inttoptr i64 %t5986 to ptr
  %t5988 = load i64, ptr %t5987
  %t5989 = inttoptr i64 %t5988 to ptr
  %t5990 = call fastcc i64%t5989(i64 %t5985, i64 4, i64 %t5984, i64 %t5977, i64 %t5983, i64 %t5971, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5991 = call i64 @rt_intern(ptr @.str.sym.380)
  %t5992 = or i64 %t5983, %t5977
  %t5993 = and i64 %t5992, 7
  %t5994 = icmp eq i64 %t5993, 0
  br i1 %t5994, label %fixfast1259, label %fixslow1260
fixfast1259:
  %t5995 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5983, i64 %t5977)
  %t5996 = extractvalue {i64, i1} %t5995, 0
  %t5997 = extractvalue {i64, i1} %t5995, 1
  br i1 %t5997, label %fixslow1260, label %fixmerge1261
fixslow1260:
  %t5998 = call i64 @rt_sub(i64 %t5983, i64 %t5977)
  br label %fixmerge1261
fixmerge1261:
  %t5999 = phi i64 [ %t5996, %fixfast1259 ], [ %t5998, %fixslow1260 ]
  %t6000 = or i64 %a1, %t5999
  %t6001 = and i64 %t6000, 7
  %t6002 = icmp eq i64 %t6001, 0
  br i1 %t6002, label %fixfast1262, label %fixslow1263
fixfast1262:
  %t6003 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t5999)
  %t6004 = extractvalue {i64, i1} %t6003, 0
  %t6005 = extractvalue {i64, i1} %t6003, 1
  br i1 %t6005, label %fixslow1263, label %fixmerge1264
fixslow1263:
  %t6006 = call i64 @rt_add(i64 %a1, i64 %t5999)
  br label %fixmerge1264
fixmerge1264:
  %t6007 = phi i64 [ %t6004, %fixfast1262 ], [ %t6006, %fixslow1263 ]
  %t6008 = call i64 @rt_string_length(i64 %a0)
  %t6009 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6009)
  %t6010 = and i64 %t6009, -8
  %t6011 = inttoptr i64 %t6010 to ptr
  %t6012 = load i64, ptr %t6011
  %t6013 = inttoptr i64 %t6012 to ptr
  %t6014 = call fastcc i64%t6013(i64 %t6009, i64 4, i64 %t5991, i64 %a1, i64 %t6007, i64 %t6008, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6015 = or i64 %t5977, %a1
  %t6016 = and i64 %t6015, 7
  %t6017 = icmp eq i64 %t6016, 0
  br i1 %t6017, label %fixfast1265, label %fixslow1266
fixfast1265:
  %t6018 = icmp slt i64 %t5977, %a1
  %t6019 = select i1 %t6018, i64 257, i64 1
  br label %fixmerge1267
fixslow1266:
  %t6020 = call i64 @rt_lt(i64 %t5977, i64 %a1)
  br label %fixmerge1267
fixmerge1267:
  %t6021 = phi i64 [ %t6019, %fixfast1265 ], [ %t6020, %fixslow1266 ]
  %t6022 = icmp ne i64 %t6021, 1
  br i1 %t6022, label %then1268, label %else1269
then1268:
  %t6023 = call ptr @rt_alloc_words(i64 6)
  %t6024 = ptrtoint ptr %t6023 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1095" to i64), ptr %t6023
  %t6025 = or i64 %t6024, 4
  %t6026 = getelementptr i64, ptr %t6023, i64 1
  store i64 %a0, ptr %t6026
  %t6027 = getelementptr i64, ptr %t6023, i64 2
  store i64 %a1, ptr %t6027
  %t6028 = getelementptr i64, ptr %t6023, i64 3
  store i64 %a2, ptr %t6028
  %t6029 = getelementptr i64, ptr %t6023, i64 4
  store i64 %t5977, ptr %t6029
  %t6030 = getelementptr i64, ptr %t6023, i64 5
  store i64 %t6025, ptr %t6030
  %t6031 = or i64 %t5983, %t5977
  %t6032 = and i64 %t6031, 7
  %t6033 = icmp eq i64 %t6032, 0
  br i1 %t6033, label %fixfast1270, label %fixslow1271
fixfast1270:
  %t6034 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5983, i64 %t5977)
  %t6035 = extractvalue {i64, i1} %t6034, 0
  %t6036 = extractvalue {i64, i1} %t6034, 1
  br i1 %t6036, label %fixslow1271, label %fixmerge1272
fixslow1271:
  %t6037 = call i64 @rt_sub(i64 %t5983, i64 %t5977)
  br label %fixmerge1272
fixmerge1272:
  %t6038 = phi i64 [ %t6035, %fixfast1270 ], [ %t6037, %fixslow1271 ]
  %t6039 = or i64 %t6038, 8
  %t6040 = and i64 %t6039, 7
  %t6041 = icmp eq i64 %t6040, 0
  br i1 %t6041, label %fixfast1273, label %fixslow1274
fixfast1273:
  %t6042 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6038, i64 8)
  %t6043 = extractvalue {i64, i1} %t6042, 0
  %t6044 = extractvalue {i64, i1} %t6042, 1
  br i1 %t6044, label %fixslow1274, label %fixmerge1275
fixslow1274:
  %t6045 = call i64 @rt_sub(i64 %t6038, i64 8)
  br label %fixmerge1275
fixmerge1275:
  %t6046 = phi i64 [ %t6043, %fixfast1273 ], [ %t6045, %fixslow1274 ]
  %t6047 = musttail call fastcc i64 @"scheme.base:code_1095"(i64 %t6025, i64 1, i64 %t6046, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6047
else1269:
  %t6048 = call ptr @rt_alloc_words(i64 7)
  %t6049 = ptrtoint ptr %t6048 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1097" to i64), ptr %t6048
  %t6050 = or i64 %t6049, 4
  %t6051 = getelementptr i64, ptr %t6048, i64 1
  store i64 %t5983, ptr %t6051
  %t6052 = getelementptr i64, ptr %t6048, i64 2
  store i64 %t5977, ptr %t6052
  %t6053 = getelementptr i64, ptr %t6048, i64 3
  store i64 %a0, ptr %t6053
  %t6054 = getelementptr i64, ptr %t6048, i64 4
  store i64 %a1, ptr %t6054
  %t6055 = getelementptr i64, ptr %t6048, i64 5
  store i64 %a2, ptr %t6055
  %t6056 = getelementptr i64, ptr %t6048, i64 6
  store i64 %t6050, ptr %t6056
  %t6057 = musttail call fastcc i64 @"scheme.base:code_1097"(i64 %t6050, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6057
}

define fastcc i64 @"scheme.base:code_1110"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6062 = icmp eq i64 %argc, 1
  br i1 %t6062, label %argok1277, label %arityerr1276
arityerr1276:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.382)
  unreachable
argok1277:
  %t6063 = and i64 %self, -8
  %t6064 = inttoptr i64 %t6063 to ptr
  %t6065 = getelementptr i64, ptr %t6064, i64 1
  %t6066 = load i64, ptr %t6065
  %t6067 = or i64 %a0, %t6066
  %t6068 = and i64 %t6067, 7
  %t6069 = icmp eq i64 %t6068, 0
  br i1 %t6069, label %fixfast1278, label %fixslow1279
fixfast1278:
  %t6070 = icmp eq i64 %a0, %t6066
  %t6071 = select i1 %t6070, i64 257, i64 1
  br label %fixmerge1280
fixslow1279:
  %t6072 = call i64 @rt_num_eq(i64 %a0, i64 %t6066)
  br label %fixmerge1280
fixmerge1280:
  %t6073 = phi i64 [ %t6071, %fixfast1278 ], [ %t6072, %fixslow1279 ]
  %t6074 = icmp ne i64 %t6073, 1
  br i1 %t6074, label %then1281, label %else1282
then1281:
  %t6075 = and i64 %self, -8
  %t6076 = inttoptr i64 %t6075 to ptr
  %t6077 = getelementptr i64, ptr %t6076, i64 2
  %t6078 = load i64, ptr %t6077
  ret i64 %t6078
else1282:
  %t6079 = and i64 %self, -8
  %t6080 = inttoptr i64 %t6079 to ptr
  %t6081 = getelementptr i64, ptr %t6080, i64 2
  %t6082 = load i64, ptr %t6081
  %t6083 = and i64 %self, -8
  %t6084 = inttoptr i64 %t6083 to ptr
  %t6085 = getelementptr i64, ptr %t6084, i64 3
  %t6086 = load i64, ptr %t6085
  %t6087 = or i64 %a0, %t6086
  %t6088 = and i64 %t6087, 7
  %t6089 = icmp eq i64 %t6088, 0
  br i1 %t6089, label %fixfast1283, label %fixslow1284
fixfast1283:
  %t6090 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t6086)
  %t6091 = extractvalue {i64, i1} %t6090, 0
  %t6092 = extractvalue {i64, i1} %t6090, 1
  br i1 %t6092, label %fixslow1284, label %fixmerge1285
fixslow1284:
  %t6093 = call i64 @rt_sub(i64 %a0, i64 %t6086)
  br label %fixmerge1285
fixmerge1285:
  %t6094 = phi i64 [ %t6091, %fixfast1283 ], [ %t6093, %fixslow1284 ]
  %t6095 = and i64 %self, -8
  %t6096 = inttoptr i64 %t6095 to ptr
  %t6097 = getelementptr i64, ptr %t6096, i64 4
  %t6098 = load i64, ptr %t6097
  %t6099 = call i64 @rt_bytevector_u8_ref(i64 %t6098, i64 %a0)
  %t6100 = call i64 @rt_bytevector_u8_set(i64 %t6082, i64 %t6094, i64 %t6099)
  %t6101 = or i64 %a0, 8
  %t6102 = and i64 %t6101, 7
  %t6103 = icmp eq i64 %t6102, 0
  br i1 %t6103, label %fixfast1286, label %fixslow1287
fixfast1286:
  %t6104 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6105 = extractvalue {i64, i1} %t6104, 0
  %t6106 = extractvalue {i64, i1} %t6104, 1
  br i1 %t6106, label %fixslow1287, label %fixmerge1288
fixslow1287:
  %t6107 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1288
fixmerge1288:
  %t6108 = phi i64 [ %t6105, %fixfast1286 ], [ %t6107, %fixslow1287 ]
  %t6109 = musttail call fastcc i64 @"scheme.base:code_1110"(i64 %self, i64 1, i64 %t6108, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6109
}

define fastcc i64 @"scheme.base:code:bytevector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6110 = icmp sge i64 %argc, 1
  br i1 %t6110, label %argok1290, label %arityerr1289
arityerr1289:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.384)
  unreachable
argok1290:
  %t6111 = call ptr @rt_alloc_words(i64 8)
  %t6112 = getelementptr i64, ptr %t6111, i64 0
  store i64 %a0, ptr %t6112
  %t6113 = getelementptr i64, ptr %t6111, i64 1
  store i64 %a1, ptr %t6113
  %t6114 = getelementptr i64, ptr %t6111, i64 2
  store i64 %a2, ptr %t6114
  %t6115 = getelementptr i64, ptr %t6111, i64 3
  store i64 %a3, ptr %t6115
  %t6116 = getelementptr i64, ptr %t6111, i64 4
  store i64 %a4, ptr %t6116
  %t6117 = getelementptr i64, ptr %t6111, i64 5
  store i64 %a5, ptr %t6117
  %t6118 = getelementptr i64, ptr %t6111, i64 6
  store i64 %a6, ptr %t6118
  %t6119 = getelementptr i64, ptr %t6111, i64 7
  store i64 %a7, ptr %t6119
  %t6120 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t6111, ptr %overflow)
  %t6121 = call i64 @rt_bytevector_length(i64 %a0)
  %t6122 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6122)
  %t6123 = and i64 %t6122, -8
  %t6124 = inttoptr i64 %t6123 to ptr
  %t6125 = load i64, ptr %t6124
  %t6126 = inttoptr i64 %t6125 to ptr
  %t6127 = call fastcc i64%t6126(i64 %t6122, i64 1, i64 %t6120, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6128 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6128)
  %t6129 = and i64 %t6128, -8
  %t6130 = inttoptr i64 %t6129 to ptr
  %t6131 = load i64, ptr %t6130
  %t6132 = inttoptr i64 %t6131 to ptr
  %t6133 = call fastcc i64%t6132(i64 %t6128, i64 2, i64 %t6120, i64 %t6121, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6134 = call i64 @rt_intern(ptr @.str.sym.385)
  %t6135 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6135)
  %t6136 = and i64 %t6135, -8
  %t6137 = inttoptr i64 %t6136 to ptr
  %t6138 = load i64, ptr %t6137
  %t6139 = inttoptr i64 %t6138 to ptr
  %t6140 = call fastcc i64%t6139(i64 %t6135, i64 4, i64 %t6134, i64 %t6127, i64 %t6133, i64 %t6121, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6141 = or i64 %t6133, %t6127
  %t6142 = and i64 %t6141, 7
  %t6143 = icmp eq i64 %t6142, 0
  br i1 %t6143, label %fixfast1291, label %fixslow1292
fixfast1291:
  %t6144 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6133, i64 %t6127)
  %t6145 = extractvalue {i64, i1} %t6144, 0
  %t6146 = extractvalue {i64, i1} %t6144, 1
  br i1 %t6146, label %fixslow1292, label %fixmerge1293
fixslow1292:
  %t6147 = call i64 @rt_sub(i64 %t6133, i64 %t6127)
  br label %fixmerge1293
fixmerge1293:
  %t6148 = phi i64 [ %t6145, %fixfast1291 ], [ %t6147, %fixslow1292 ]
  %t6149 = call i64 @rt_make_bytevector(i64 %t6148, i64 0)
  %t6150 = call ptr @rt_alloc_words(i64 6)
  %t6151 = ptrtoint ptr %t6150 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1110" to i64), ptr %t6150
  %t6152 = or i64 %t6151, 4
  %t6153 = getelementptr i64, ptr %t6150, i64 1
  store i64 %t6133, ptr %t6153
  %t6154 = getelementptr i64, ptr %t6150, i64 2
  store i64 %t6149, ptr %t6154
  %t6155 = getelementptr i64, ptr %t6150, i64 3
  store i64 %t6127, ptr %t6155
  %t6156 = getelementptr i64, ptr %t6150, i64 4
  store i64 %a0, ptr %t6156
  %t6157 = getelementptr i64, ptr %t6150, i64 5
  store i64 %t6152, ptr %t6157
  %t6158 = musttail call fastcc i64 @"scheme.base:code_1110"(i64 %t6152, i64 1, i64 %t6127, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6158
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6159 = call i64 @rt_bytevector_length(i64 %a0)
  %t6160 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6160)
  %t6161 = and i64 %t6160, -8
  %t6162 = inttoptr i64 %t6161 to ptr
  %t6163 = load i64, ptr %t6162
  %t6164 = inttoptr i64 %t6163 to ptr
  %t6165 = call fastcc i64%t6164(i64 %t6160, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6166 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6166)
  %t6167 = and i64 %t6166, -8
  %t6168 = inttoptr i64 %t6167 to ptr
  %t6169 = load i64, ptr %t6168
  %t6170 = inttoptr i64 %t6169 to ptr
  %t6171 = call fastcc i64%t6170(i64 %t6166, i64 2, i64 2, i64 %t6159, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6172 = call i64 @rt_intern(ptr @.str.sym.385)
  %t6173 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6173)
  %t6174 = and i64 %t6173, -8
  %t6175 = inttoptr i64 %t6174 to ptr
  %t6176 = load i64, ptr %t6175
  %t6177 = inttoptr i64 %t6176 to ptr
  %t6178 = call fastcc i64%t6177(i64 %t6173, i64 4, i64 %t6172, i64 %t6165, i64 %t6171, i64 %t6159, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6179 = or i64 %t6171, %t6165
  %t6180 = and i64 %t6179, 7
  %t6181 = icmp eq i64 %t6180, 0
  br i1 %t6181, label %fixfast1294, label %fixslow1295
fixfast1294:
  %t6182 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6171, i64 %t6165)
  %t6183 = extractvalue {i64, i1} %t6182, 0
  %t6184 = extractvalue {i64, i1} %t6182, 1
  br i1 %t6184, label %fixslow1295, label %fixmerge1296
fixslow1295:
  %t6185 = call i64 @rt_sub(i64 %t6171, i64 %t6165)
  br label %fixmerge1296
fixmerge1296:
  %t6186 = phi i64 [ %t6183, %fixfast1294 ], [ %t6185, %fixslow1295 ]
  %t6187 = call i64 @rt_make_bytevector(i64 %t6186, i64 0)
  %t6188 = call ptr @rt_alloc_words(i64 6)
  %t6189 = ptrtoint ptr %t6188 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1110" to i64), ptr %t6188
  %t6190 = or i64 %t6189, 4
  %t6191 = getelementptr i64, ptr %t6188, i64 1
  store i64 %t6171, ptr %t6191
  %t6192 = getelementptr i64, ptr %t6188, i64 2
  store i64 %t6187, ptr %t6192
  %t6193 = getelementptr i64, ptr %t6188, i64 3
  store i64 %t6165, ptr %t6193
  %t6194 = getelementptr i64, ptr %t6188, i64 4
  store i64 %a0, ptr %t6194
  %t6195 = getelementptr i64, ptr %t6188, i64 5
  store i64 %t6190, ptr %t6195
  %t6196 = musttail call fastcc i64 @"scheme.base:code_1110"(i64 %t6190, i64 1, i64 %t6165, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6196
}

define fastcc i64 @"scheme.base:code_1130"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6201 = icmp eq i64 %argc, 1
  br i1 %t6201, label %argok1298, label %arityerr1297
arityerr1297:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.387)
  unreachable
argok1298:
  %t6202 = or i64 %a0, 0
  %t6203 = and i64 %t6202, 7
  %t6204 = icmp eq i64 %t6203, 0
  br i1 %t6204, label %fixfast1299, label %fixslow1300
fixfast1299:
  %t6205 = icmp slt i64 %a0, 0
  %t6206 = select i1 %t6205, i64 257, i64 1
  br label %fixmerge1301
fixslow1300:
  %t6207 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1301
fixmerge1301:
  %t6208 = phi i64 [ %t6206, %fixfast1299 ], [ %t6207, %fixslow1300 ]
  %t6209 = icmp ne i64 %t6208, 1
  br i1 %t6209, label %then1302, label %else1303
then1302:
  %t6210 = load i64, ptr @"emit.internal:void"
  %t6211 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t6210, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6211
else1303:
  %t6212 = and i64 %self, -8
  %t6213 = inttoptr i64 %t6212 to ptr
  %t6214 = getelementptr i64, ptr %t6213, i64 1
  %t6215 = load i64, ptr %t6214
  %t6216 = and i64 %self, -8
  %t6217 = inttoptr i64 %t6216 to ptr
  %t6218 = getelementptr i64, ptr %t6217, i64 2
  %t6219 = load i64, ptr %t6218
  %t6220 = or i64 %t6219, %a0
  %t6221 = and i64 %t6220, 7
  %t6222 = icmp eq i64 %t6221, 0
  br i1 %t6222, label %fixfast1304, label %fixslow1305
fixfast1304:
  %t6223 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6219, i64 %a0)
  %t6224 = extractvalue {i64, i1} %t6223, 0
  %t6225 = extractvalue {i64, i1} %t6223, 1
  br i1 %t6225, label %fixslow1305, label %fixmerge1306
fixslow1305:
  %t6226 = call i64 @rt_add(i64 %t6219, i64 %a0)
  br label %fixmerge1306
fixmerge1306:
  %t6227 = phi i64 [ %t6224, %fixfast1304 ], [ %t6226, %fixslow1305 ]
  %t6228 = and i64 %self, -8
  %t6229 = inttoptr i64 %t6228 to ptr
  %t6230 = getelementptr i64, ptr %t6229, i64 3
  %t6231 = load i64, ptr %t6230
  %t6232 = and i64 %self, -8
  %t6233 = inttoptr i64 %t6232 to ptr
  %t6234 = getelementptr i64, ptr %t6233, i64 4
  %t6235 = load i64, ptr %t6234
  %t6236 = or i64 %t6235, %a0
  %t6237 = and i64 %t6236, 7
  %t6238 = icmp eq i64 %t6237, 0
  br i1 %t6238, label %fixfast1307, label %fixslow1308
fixfast1307:
  %t6239 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6235, i64 %a0)
  %t6240 = extractvalue {i64, i1} %t6239, 0
  %t6241 = extractvalue {i64, i1} %t6239, 1
  br i1 %t6241, label %fixslow1308, label %fixmerge1309
fixslow1308:
  %t6242 = call i64 @rt_add(i64 %t6235, i64 %a0)
  br label %fixmerge1309
fixmerge1309:
  %t6243 = phi i64 [ %t6240, %fixfast1307 ], [ %t6242, %fixslow1308 ]
  %t6244 = call i64 @rt_bytevector_u8_ref(i64 %t6231, i64 %t6243)
  %t6245 = call i64 @rt_bytevector_u8_set(i64 %t6215, i64 %t6227, i64 %t6244)
  %t6246 = or i64 %a0, 8
  %t6247 = and i64 %t6246, 7
  %t6248 = icmp eq i64 %t6247, 0
  br i1 %t6248, label %fixfast1310, label %fixslow1311
fixfast1310:
  %t6249 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t6250 = extractvalue {i64, i1} %t6249, 0
  %t6251 = extractvalue {i64, i1} %t6249, 1
  br i1 %t6251, label %fixslow1311, label %fixmerge1312
fixslow1311:
  %t6252 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1312
fixmerge1312:
  %t6253 = phi i64 [ %t6250, %fixfast1310 ], [ %t6252, %fixslow1311 ]
  %t6254 = musttail call fastcc i64 @"scheme.base:code_1130"(i64 %self, i64 1, i64 %t6253, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6254
}

define fastcc i64 @"scheme.base:code_1132"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6255 = icmp eq i64 %argc, 1
  br i1 %t6255, label %argok1314, label %arityerr1313
arityerr1313:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.389)
  unreachable
argok1314:
  %t6256 = and i64 %self, -8
  %t6257 = inttoptr i64 %t6256 to ptr
  %t6258 = getelementptr i64, ptr %t6257, i64 1
  %t6259 = load i64, ptr %t6258
  %t6260 = and i64 %self, -8
  %t6261 = inttoptr i64 %t6260 to ptr
  %t6262 = getelementptr i64, ptr %t6261, i64 2
  %t6263 = load i64, ptr %t6262
  %t6264 = or i64 %t6259, %t6263
  %t6265 = and i64 %t6264, 7
  %t6266 = icmp eq i64 %t6265, 0
  br i1 %t6266, label %fixfast1315, label %fixslow1316
fixfast1315:
  %t6267 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6259, i64 %t6263)
  %t6268 = extractvalue {i64, i1} %t6267, 0
  %t6269 = extractvalue {i64, i1} %t6267, 1
  br i1 %t6269, label %fixslow1316, label %fixmerge1317
fixslow1316:
  %t6270 = call i64 @rt_sub(i64 %t6259, i64 %t6263)
  br label %fixmerge1317
fixmerge1317:
  %t6271 = phi i64 [ %t6268, %fixfast1315 ], [ %t6270, %fixslow1316 ]
  %t6272 = or i64 %a0, %t6271
  %t6273 = and i64 %t6272, 7
  %t6274 = icmp eq i64 %t6273, 0
  br i1 %t6274, label %fixfast1318, label %fixslow1319
fixfast1318:
  %t6275 = icmp eq i64 %a0, %t6271
  %t6276 = select i1 %t6275, i64 257, i64 1
  br label %fixmerge1320
fixslow1319:
  %t6277 = call i64 @rt_num_eq(i64 %a0, i64 %t6271)
  br label %fixmerge1320
fixmerge1320:
  %t6278 = phi i64 [ %t6276, %fixfast1318 ], [ %t6277, %fixslow1319 ]
  %t6279 = icmp ne i64 %t6278, 1
  br i1 %t6279, label %then1321, label %else1322
then1321:
  %t6280 = load i64, ptr @"emit.internal:void"
  %t6281 = musttail call fastcc i64 @"emit.internal:code:void"(i64 %t6280, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6281
else1322:
  %t6282 = and i64 %self, -8
  %t6283 = inttoptr i64 %t6282 to ptr
  %t6284 = getelementptr i64, ptr %t6283, i64 3
  %t6285 = load i64, ptr %t6284
  %t6286 = and i64 %self, -8
  %t6287 = inttoptr i64 %t6286 to ptr
  %t6288 = getelementptr i64, ptr %t6287, i64 4
  %t6289 = load i64, ptr %t6288
  %t6290 = or i64 %t6289, %a0
  %t6291 = and i64 %t6290, 7
  %t6292 = icmp eq i64 %t6291, 0
  br i1 %t6292, label %fixfast1323, label %fixslow1324
fixfast1323:
  %t6293 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6289, i64 %a0)
  %t6294 = extractvalue {i64, i1} %t6293, 0
  %t6295 = extractvalue {i64, i1} %t6293, 1
  br i1 %t6295, label %fixslow1324, label %fixmerge1325
fixslow1324:
  %t6296 = call i64 @rt_add(i64 %t6289, i64 %a0)
  br label %fixmerge1325
fixmerge1325:
  %t6297 = phi i64 [ %t6294, %fixfast1323 ], [ %t6296, %fixslow1324 ]
  %t6298 = and i64 %self, -8
  %t6299 = inttoptr i64 %t6298 to ptr
  %t6300 = getelementptr i64, ptr %t6299, i64 5
  %t6301 = load i64, ptr %t6300
  %t6302 = and i64 %self, -8
  %t6303 = inttoptr i64 %t6302 to ptr
  %t6304 = getelementptr i64, ptr %t6303, i64 2
  %t6305 = load i64, ptr %t6304
  %t6306 = or i64 %t6305, %a0
  %t6307 = and i64 %t6306, 7
  %t6308 = icmp eq i64 %t6307, 0
  br i1 %t6308, label %fixfast1326, label %fixslow1327
fixfast1326:
  %t6309 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6305, i64 %a0)
  %t6310 = extractvalue {i64, i1} %t6309, 0
  %t6311 = extractvalue {i64, i1} %t6309, 1
  br i1 %t6311, label %fixslow1327, label %fixmerge1328
fixslow1327:
  %t6312 = call i64 @rt_add(i64 %t6305, i64 %a0)
  br label %fixmerge1328
fixmerge1328:
  %t6313 = phi i64 [ %t6310, %fixfast1326 ], [ %t6312, %fixslow1327 ]
  %t6314 = call i64 @rt_bytevector_u8_ref(i64 %t6301, i64 %t6313)
  %t6315 = call i64 @rt_bytevector_u8_set(i64 %t6285, i64 %t6297, i64 %t6314)
  %t6316 = or i64 %a0, 8
  %t6317 = and i64 %t6316, 7
  %t6318 = icmp eq i64 %t6317, 0
  br i1 %t6318, label %fixfast1329, label %fixslow1330
fixfast1329:
  %t6319 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6320 = extractvalue {i64, i1} %t6319, 0
  %t6321 = extractvalue {i64, i1} %t6319, 1
  br i1 %t6321, label %fixslow1330, label %fixmerge1331
fixslow1330:
  %t6322 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1331
fixmerge1331:
  %t6323 = phi i64 [ %t6320, %fixfast1329 ], [ %t6322, %fixslow1330 ]
  %t6324 = musttail call fastcc i64 @"scheme.base:code_1132"(i64 %self, i64 1, i64 %t6323, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6324
}

define fastcc i64 @"scheme.base:code:bytevector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6325 = icmp sge i64 %argc, 3
  br i1 %t6325, label %argok1333, label %arityerr1332
arityerr1332:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.391)
  unreachable
argok1333:
  %t6326 = call ptr @rt_alloc_words(i64 8)
  %t6327 = getelementptr i64, ptr %t6326, i64 0
  store i64 %a0, ptr %t6327
  %t6328 = getelementptr i64, ptr %t6326, i64 1
  store i64 %a1, ptr %t6328
  %t6329 = getelementptr i64, ptr %t6326, i64 2
  store i64 %a2, ptr %t6329
  %t6330 = getelementptr i64, ptr %t6326, i64 3
  store i64 %a3, ptr %t6330
  %t6331 = getelementptr i64, ptr %t6326, i64 4
  store i64 %a4, ptr %t6331
  %t6332 = getelementptr i64, ptr %t6326, i64 5
  store i64 %a5, ptr %t6332
  %t6333 = getelementptr i64, ptr %t6326, i64 6
  store i64 %a6, ptr %t6333
  %t6334 = getelementptr i64, ptr %t6326, i64 7
  store i64 %a7, ptr %t6334
  %t6335 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %t6326, ptr %overflow)
  %t6336 = call i64 @rt_bytevector_length(i64 %a2)
  %t6337 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6337)
  %t6338 = and i64 %t6337, -8
  %t6339 = inttoptr i64 %t6338 to ptr
  %t6340 = load i64, ptr %t6339
  %t6341 = inttoptr i64 %t6340 to ptr
  %t6342 = call fastcc i64%t6341(i64 %t6337, i64 1, i64 %t6335, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6343 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6343)
  %t6344 = and i64 %t6343, -8
  %t6345 = inttoptr i64 %t6344 to ptr
  %t6346 = load i64, ptr %t6345
  %t6347 = inttoptr i64 %t6346 to ptr
  %t6348 = call fastcc i64%t6347(i64 %t6343, i64 2, i64 %t6335, i64 %t6336, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6349 = call i64 @rt_intern(ptr @.str.sym.392)
  %t6350 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6350)
  %t6351 = and i64 %t6350, -8
  %t6352 = inttoptr i64 %t6351 to ptr
  %t6353 = load i64, ptr %t6352
  %t6354 = inttoptr i64 %t6353 to ptr
  %t6355 = call fastcc i64%t6354(i64 %t6350, i64 4, i64 %t6349, i64 %t6342, i64 %t6348, i64 %t6336, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6356 = call i64 @rt_intern(ptr @.str.sym.392)
  %t6357 = or i64 %t6348, %t6342
  %t6358 = and i64 %t6357, 7
  %t6359 = icmp eq i64 %t6358, 0
  br i1 %t6359, label %fixfast1334, label %fixslow1335
fixfast1334:
  %t6360 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6348, i64 %t6342)
  %t6361 = extractvalue {i64, i1} %t6360, 0
  %t6362 = extractvalue {i64, i1} %t6360, 1
  br i1 %t6362, label %fixslow1335, label %fixmerge1336
fixslow1335:
  %t6363 = call i64 @rt_sub(i64 %t6348, i64 %t6342)
  br label %fixmerge1336
fixmerge1336:
  %t6364 = phi i64 [ %t6361, %fixfast1334 ], [ %t6363, %fixslow1335 ]
  %t6365 = or i64 %a1, %t6364
  %t6366 = and i64 %t6365, 7
  %t6367 = icmp eq i64 %t6366, 0
  br i1 %t6367, label %fixfast1337, label %fixslow1338
fixfast1337:
  %t6368 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6364)
  %t6369 = extractvalue {i64, i1} %t6368, 0
  %t6370 = extractvalue {i64, i1} %t6368, 1
  br i1 %t6370, label %fixslow1338, label %fixmerge1339
fixslow1338:
  %t6371 = call i64 @rt_add(i64 %a1, i64 %t6364)
  br label %fixmerge1339
fixmerge1339:
  %t6372 = phi i64 [ %t6369, %fixfast1337 ], [ %t6371, %fixslow1338 ]
  %t6373 = call i64 @rt_bytevector_length(i64 %a0)
  %t6374 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6374)
  %t6375 = and i64 %t6374, -8
  %t6376 = inttoptr i64 %t6375 to ptr
  %t6377 = load i64, ptr %t6376
  %t6378 = inttoptr i64 %t6377 to ptr
  %t6379 = call fastcc i64%t6378(i64 %t6374, i64 4, i64 %t6356, i64 %a1, i64 %t6372, i64 %t6373, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6380 = or i64 %t6342, %a1
  %t6381 = and i64 %t6380, 7
  %t6382 = icmp eq i64 %t6381, 0
  br i1 %t6382, label %fixfast1340, label %fixslow1341
fixfast1340:
  %t6383 = icmp slt i64 %t6342, %a1
  %t6384 = select i1 %t6383, i64 257, i64 1
  br label %fixmerge1342
fixslow1341:
  %t6385 = call i64 @rt_lt(i64 %t6342, i64 %a1)
  br label %fixmerge1342
fixmerge1342:
  %t6386 = phi i64 [ %t6384, %fixfast1340 ], [ %t6385, %fixslow1341 ]
  %t6387 = icmp ne i64 %t6386, 1
  br i1 %t6387, label %then1343, label %else1344
then1343:
  %t6388 = call ptr @rt_alloc_words(i64 6)
  %t6389 = ptrtoint ptr %t6388 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1130" to i64), ptr %t6388
  %t6390 = or i64 %t6389, 4
  %t6391 = getelementptr i64, ptr %t6388, i64 1
  store i64 %a0, ptr %t6391
  %t6392 = getelementptr i64, ptr %t6388, i64 2
  store i64 %a1, ptr %t6392
  %t6393 = getelementptr i64, ptr %t6388, i64 3
  store i64 %a2, ptr %t6393
  %t6394 = getelementptr i64, ptr %t6388, i64 4
  store i64 %t6342, ptr %t6394
  %t6395 = getelementptr i64, ptr %t6388, i64 5
  store i64 %t6390, ptr %t6395
  %t6396 = or i64 %t6348, %t6342
  %t6397 = and i64 %t6396, 7
  %t6398 = icmp eq i64 %t6397, 0
  br i1 %t6398, label %fixfast1345, label %fixslow1346
fixfast1345:
  %t6399 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6348, i64 %t6342)
  %t6400 = extractvalue {i64, i1} %t6399, 0
  %t6401 = extractvalue {i64, i1} %t6399, 1
  br i1 %t6401, label %fixslow1346, label %fixmerge1347
fixslow1346:
  %t6402 = call i64 @rt_sub(i64 %t6348, i64 %t6342)
  br label %fixmerge1347
fixmerge1347:
  %t6403 = phi i64 [ %t6400, %fixfast1345 ], [ %t6402, %fixslow1346 ]
  %t6404 = or i64 %t6403, 8
  %t6405 = and i64 %t6404, 7
  %t6406 = icmp eq i64 %t6405, 0
  br i1 %t6406, label %fixfast1348, label %fixslow1349
fixfast1348:
  %t6407 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6403, i64 8)
  %t6408 = extractvalue {i64, i1} %t6407, 0
  %t6409 = extractvalue {i64, i1} %t6407, 1
  br i1 %t6409, label %fixslow1349, label %fixmerge1350
fixslow1349:
  %t6410 = call i64 @rt_sub(i64 %t6403, i64 8)
  br label %fixmerge1350
fixmerge1350:
  %t6411 = phi i64 [ %t6408, %fixfast1348 ], [ %t6410, %fixslow1349 ]
  %t6412 = musttail call fastcc i64 @"scheme.base:code_1130"(i64 %t6390, i64 1, i64 %t6411, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6412
else1344:
  %t6413 = call ptr @rt_alloc_words(i64 7)
  %t6414 = ptrtoint ptr %t6413 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1132" to i64), ptr %t6413
  %t6415 = or i64 %t6414, 4
  %t6416 = getelementptr i64, ptr %t6413, i64 1
  store i64 %t6348, ptr %t6416
  %t6417 = getelementptr i64, ptr %t6413, i64 2
  store i64 %t6342, ptr %t6417
  %t6418 = getelementptr i64, ptr %t6413, i64 3
  store i64 %a0, ptr %t6418
  %t6419 = getelementptr i64, ptr %t6413, i64 4
  store i64 %a1, ptr %t6419
  %t6420 = getelementptr i64, ptr %t6413, i64 5
  store i64 %a2, ptr %t6420
  %t6421 = getelementptr i64, ptr %t6413, i64 6
  store i64 %t6415, ptr %t6421
  %t6422 = musttail call fastcc i64 @"scheme.base:code_1132"(i64 %t6415, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6422
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6423 = call i64 @rt_bytevector_length(i64 %a2)
  %t6424 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6424)
  %t6425 = and i64 %t6424, -8
  %t6426 = inttoptr i64 %t6425 to ptr
  %t6427 = load i64, ptr %t6426
  %t6428 = inttoptr i64 %t6427 to ptr
  %t6429 = call fastcc i64%t6428(i64 %t6424, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6430 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6430)
  %t6431 = and i64 %t6430, -8
  %t6432 = inttoptr i64 %t6431 to ptr
  %t6433 = load i64, ptr %t6432
  %t6434 = inttoptr i64 %t6433 to ptr
  %t6435 = call fastcc i64%t6434(i64 %t6430, i64 2, i64 2, i64 %t6423, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6436 = call i64 @rt_intern(ptr @.str.sym.392)
  %t6437 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6437)
  %t6438 = and i64 %t6437, -8
  %t6439 = inttoptr i64 %t6438 to ptr
  %t6440 = load i64, ptr %t6439
  %t6441 = inttoptr i64 %t6440 to ptr
  %t6442 = call fastcc i64%t6441(i64 %t6437, i64 4, i64 %t6436, i64 %t6429, i64 %t6435, i64 %t6423, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6443 = call i64 @rt_intern(ptr @.str.sym.392)
  %t6444 = or i64 %t6435, %t6429
  %t6445 = and i64 %t6444, 7
  %t6446 = icmp eq i64 %t6445, 0
  br i1 %t6446, label %fixfast1351, label %fixslow1352
fixfast1351:
  %t6447 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6435, i64 %t6429)
  %t6448 = extractvalue {i64, i1} %t6447, 0
  %t6449 = extractvalue {i64, i1} %t6447, 1
  br i1 %t6449, label %fixslow1352, label %fixmerge1353
fixslow1352:
  %t6450 = call i64 @rt_sub(i64 %t6435, i64 %t6429)
  br label %fixmerge1353
fixmerge1353:
  %t6451 = phi i64 [ %t6448, %fixfast1351 ], [ %t6450, %fixslow1352 ]
  %t6452 = or i64 %a1, %t6451
  %t6453 = and i64 %t6452, 7
  %t6454 = icmp eq i64 %t6453, 0
  br i1 %t6454, label %fixfast1354, label %fixslow1355
fixfast1354:
  %t6455 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6451)
  %t6456 = extractvalue {i64, i1} %t6455, 0
  %t6457 = extractvalue {i64, i1} %t6455, 1
  br i1 %t6457, label %fixslow1355, label %fixmerge1356
fixslow1355:
  %t6458 = call i64 @rt_add(i64 %a1, i64 %t6451)
  br label %fixmerge1356
fixmerge1356:
  %t6459 = phi i64 [ %t6456, %fixfast1354 ], [ %t6458, %fixslow1355 ]
  %t6460 = call i64 @rt_bytevector_length(i64 %a0)
  %t6461 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6461)
  %t6462 = and i64 %t6461, -8
  %t6463 = inttoptr i64 %t6462 to ptr
  %t6464 = load i64, ptr %t6463
  %t6465 = inttoptr i64 %t6464 to ptr
  %t6466 = call fastcc i64%t6465(i64 %t6461, i64 4, i64 %t6443, i64 %a1, i64 %t6459, i64 %t6460, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6467 = or i64 %t6429, %a1
  %t6468 = and i64 %t6467, 7
  %t6469 = icmp eq i64 %t6468, 0
  br i1 %t6469, label %fixfast1357, label %fixslow1358
fixfast1357:
  %t6470 = icmp slt i64 %t6429, %a1
  %t6471 = select i1 %t6470, i64 257, i64 1
  br label %fixmerge1359
fixslow1358:
  %t6472 = call i64 @rt_lt(i64 %t6429, i64 %a1)
  br label %fixmerge1359
fixmerge1359:
  %t6473 = phi i64 [ %t6471, %fixfast1357 ], [ %t6472, %fixslow1358 ]
  %t6474 = icmp ne i64 %t6473, 1
  br i1 %t6474, label %then1360, label %else1361
then1360:
  %t6475 = call ptr @rt_alloc_words(i64 6)
  %t6476 = ptrtoint ptr %t6475 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1130" to i64), ptr %t6475
  %t6477 = or i64 %t6476, 4
  %t6478 = getelementptr i64, ptr %t6475, i64 1
  store i64 %a0, ptr %t6478
  %t6479 = getelementptr i64, ptr %t6475, i64 2
  store i64 %a1, ptr %t6479
  %t6480 = getelementptr i64, ptr %t6475, i64 3
  store i64 %a2, ptr %t6480
  %t6481 = getelementptr i64, ptr %t6475, i64 4
  store i64 %t6429, ptr %t6481
  %t6482 = getelementptr i64, ptr %t6475, i64 5
  store i64 %t6477, ptr %t6482
  %t6483 = or i64 %t6435, %t6429
  %t6484 = and i64 %t6483, 7
  %t6485 = icmp eq i64 %t6484, 0
  br i1 %t6485, label %fixfast1362, label %fixslow1363
fixfast1362:
  %t6486 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6435, i64 %t6429)
  %t6487 = extractvalue {i64, i1} %t6486, 0
  %t6488 = extractvalue {i64, i1} %t6486, 1
  br i1 %t6488, label %fixslow1363, label %fixmerge1364
fixslow1363:
  %t6489 = call i64 @rt_sub(i64 %t6435, i64 %t6429)
  br label %fixmerge1364
fixmerge1364:
  %t6490 = phi i64 [ %t6487, %fixfast1362 ], [ %t6489, %fixslow1363 ]
  %t6491 = or i64 %t6490, 8
  %t6492 = and i64 %t6491, 7
  %t6493 = icmp eq i64 %t6492, 0
  br i1 %t6493, label %fixfast1365, label %fixslow1366
fixfast1365:
  %t6494 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6490, i64 8)
  %t6495 = extractvalue {i64, i1} %t6494, 0
  %t6496 = extractvalue {i64, i1} %t6494, 1
  br i1 %t6496, label %fixslow1366, label %fixmerge1367
fixslow1366:
  %t6497 = call i64 @rt_sub(i64 %t6490, i64 8)
  br label %fixmerge1367
fixmerge1367:
  %t6498 = phi i64 [ %t6495, %fixfast1365 ], [ %t6497, %fixslow1366 ]
  %t6499 = musttail call fastcc i64 @"scheme.base:code_1130"(i64 %t6477, i64 1, i64 %t6498, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6499
else1361:
  %t6500 = call ptr @rt_alloc_words(i64 7)
  %t6501 = ptrtoint ptr %t6500 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1132" to i64), ptr %t6500
  %t6502 = or i64 %t6501, 4
  %t6503 = getelementptr i64, ptr %t6500, i64 1
  store i64 %t6435, ptr %t6503
  %t6504 = getelementptr i64, ptr %t6500, i64 2
  store i64 %t6429, ptr %t6504
  %t6505 = getelementptr i64, ptr %t6500, i64 3
  store i64 %a0, ptr %t6505
  %t6506 = getelementptr i64, ptr %t6500, i64 4
  store i64 %a1, ptr %t6506
  %t6507 = getelementptr i64, ptr %t6500, i64 5
  store i64 %a2, ptr %t6507
  %t6508 = getelementptr i64, ptr %t6500, i64 6
  store i64 %t6502, ptr %t6508
  %t6509 = musttail call fastcc i64 @"scheme.base:code_1132"(i64 %t6502, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6509
}

define fastcc i64 @"scheme.base:code_1148"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6514 = icmp eq i64 %argc, 1
  br i1 %t6514, label %argok1369, label %arityerr1368
arityerr1368:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.394)
  unreachable
argok1369:
  %t6515 = and i64 %self, -8
  %t6516 = inttoptr i64 %t6515 to ptr
  %t6517 = getelementptr i64, ptr %t6516, i64 1
  %t6518 = load i64, ptr %t6517
  %t6519 = or i64 %a0, %t6518
  %t6520 = and i64 %t6519, 7
  %t6521 = icmp eq i64 %t6520, 0
  br i1 %t6521, label %fixfast1370, label %fixslow1371
fixfast1370:
  %t6522 = icmp eq i64 %a0, %t6518
  %t6523 = select i1 %t6522, i64 257, i64 1
  br label %fixmerge1372
fixslow1371:
  %t6524 = call i64 @rt_num_eq(i64 %a0, i64 %t6518)
  br label %fixmerge1372
fixmerge1372:
  %t6525 = phi i64 [ %t6523, %fixfast1370 ], [ %t6524, %fixslow1371 ]
  %t6526 = icmp ne i64 %t6525, 1
  br i1 %t6526, label %then1373, label %else1374
then1373:
  %t6527 = and i64 %self, -8
  %t6528 = inttoptr i64 %t6527 to ptr
  %t6529 = getelementptr i64, ptr %t6528, i64 3
  %t6530 = load i64, ptr %t6529
  %t6531 = call i64 @rt_cdr(i64 %t6530)
  %t6532 = and i64 %self, -8
  %t6533 = inttoptr i64 %t6532 to ptr
  %t6534 = getelementptr i64, ptr %t6533, i64 4
  %t6535 = load i64, ptr %t6534
  %t6536 = and i64 %self, -8
  %t6537 = inttoptr i64 %t6536 to ptr
  %t6538 = getelementptr i64, ptr %t6537, i64 1
  %t6539 = load i64, ptr %t6538
  %t6540 = or i64 %t6535, %t6539
  %t6541 = and i64 %t6540, 7
  %t6542 = icmp eq i64 %t6541, 0
  br i1 %t6542, label %fixfast1375, label %fixslow1376
fixfast1375:
  %t6543 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6535, i64 %t6539)
  %t6544 = extractvalue {i64, i1} %t6543, 0
  %t6545 = extractvalue {i64, i1} %t6543, 1
  br i1 %t6545, label %fixslow1376, label %fixmerge1377
fixslow1376:
  %t6546 = call i64 @rt_add(i64 %t6535, i64 %t6539)
  br label %fixmerge1377
fixmerge1377:
  %t6547 = phi i64 [ %t6544, %fixfast1375 ], [ %t6546, %fixslow1376 ]
  %t6548 = and i64 %self, -8
  %t6549 = inttoptr i64 %t6548 to ptr
  %t6550 = getelementptr i64, ptr %t6549, i64 2
  %t6551 = load i64, ptr %t6550
  %t6552 = musttail call fastcc i64 @"scheme.base:code_1146"(i64 %t6551, i64 2, i64 %t6531, i64 %t6547, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6552
else1374:
  %t6553 = and i64 %self, -8
  %t6554 = inttoptr i64 %t6553 to ptr
  %t6555 = getelementptr i64, ptr %t6554, i64 5
  %t6556 = load i64, ptr %t6555
  %t6557 = and i64 %self, -8
  %t6558 = inttoptr i64 %t6557 to ptr
  %t6559 = getelementptr i64, ptr %t6558, i64 4
  %t6560 = load i64, ptr %t6559
  %t6561 = or i64 %t6560, %a0
  %t6562 = and i64 %t6561, 7
  %t6563 = icmp eq i64 %t6562, 0
  br i1 %t6563, label %fixfast1378, label %fixslow1379
fixfast1378:
  %t6564 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6560, i64 %a0)
  %t6565 = extractvalue {i64, i1} %t6564, 0
  %t6566 = extractvalue {i64, i1} %t6564, 1
  br i1 %t6566, label %fixslow1379, label %fixmerge1380
fixslow1379:
  %t6567 = call i64 @rt_add(i64 %t6560, i64 %a0)
  br label %fixmerge1380
fixmerge1380:
  %t6568 = phi i64 [ %t6565, %fixfast1378 ], [ %t6567, %fixslow1379 ]
  %t6569 = and i64 %self, -8
  %t6570 = inttoptr i64 %t6569 to ptr
  %t6571 = getelementptr i64, ptr %t6570, i64 6
  %t6572 = load i64, ptr %t6571
  %t6573 = call i64 @rt_bytevector_u8_ref(i64 %t6572, i64 %a0)
  %t6574 = call i64 @rt_bytevector_u8_set(i64 %t6556, i64 %t6568, i64 %t6573)
  %t6575 = or i64 %a0, 8
  %t6576 = and i64 %t6575, 7
  %t6577 = icmp eq i64 %t6576, 0
  br i1 %t6577, label %fixfast1381, label %fixslow1382
fixfast1381:
  %t6578 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6579 = extractvalue {i64, i1} %t6578, 0
  %t6580 = extractvalue {i64, i1} %t6578, 1
  br i1 %t6580, label %fixslow1382, label %fixmerge1383
fixslow1382:
  %t6581 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1383
fixmerge1383:
  %t6582 = phi i64 [ %t6579, %fixfast1381 ], [ %t6581, %fixslow1382 ]
  %t6583 = musttail call fastcc i64 @"scheme.base:code_1148"(i64 %self, i64 1, i64 %t6582, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6583
}

define fastcc i64 @"scheme.base:code_1146"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6584 = icmp eq i64 %argc, 2
  br i1 %t6584, label %argok1385, label %arityerr1384
arityerr1384:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.396)
  unreachable
argok1385:
  %t6585 = call i64 @rt_null_p(i64 %a0)
  %t6586 = icmp ne i64 %t6585, 1
  br i1 %t6586, label %then1386, label %else1387
then1386:
  %t6587 = and i64 %self, -8
  %t6588 = inttoptr i64 %t6587 to ptr
  %t6589 = getelementptr i64, ptr %t6588, i64 1
  %t6590 = load i64, ptr %t6589
  ret i64 %t6590
else1387:
  %t6591 = call i64 @rt_car(i64 %a0)
  %t6592 = call i64 @rt_bytevector_length(i64 %t6591)
  %t6593 = call ptr @rt_alloc_words(i64 8)
  %t6594 = ptrtoint ptr %t6593 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1148" to i64), ptr %t6593
  %t6595 = or i64 %t6594, 4
  %t6596 = getelementptr i64, ptr %t6593, i64 1
  store i64 %t6592, ptr %t6596
  %t6597 = and i64 %self, -8
  %t6598 = inttoptr i64 %t6597 to ptr
  %t6599 = getelementptr i64, ptr %t6598, i64 2
  %t6600 = load i64, ptr %t6599
  %t6601 = getelementptr i64, ptr %t6593, i64 2
  store i64 %t6600, ptr %t6601
  %t6602 = getelementptr i64, ptr %t6593, i64 3
  store i64 %a0, ptr %t6602
  %t6603 = getelementptr i64, ptr %t6593, i64 4
  store i64 %a1, ptr %t6603
  %t6604 = and i64 %self, -8
  %t6605 = inttoptr i64 %t6604 to ptr
  %t6606 = getelementptr i64, ptr %t6605, i64 1
  %t6607 = load i64, ptr %t6606
  %t6608 = getelementptr i64, ptr %t6593, i64 5
  store i64 %t6607, ptr %t6608
  %t6609 = getelementptr i64, ptr %t6593, i64 6
  store i64 %t6591, ptr %t6609
  %t6610 = getelementptr i64, ptr %t6593, i64 7
  store i64 %t6595, ptr %t6610
  %t6611 = musttail call fastcc i64 @"scheme.base:code_1148"(i64 %t6595, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6611
}

define fastcc i64 @"scheme.base:code:bytevector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6612 = icmp sge i64 %argc, 0
  br i1 %t6612, label %argok1389, label %arityerr1388
arityerr1388:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.398)
  unreachable
argok1389:
  %t6613 = call ptr @rt_alloc_words(i64 8)
  %t6614 = getelementptr i64, ptr %t6613, i64 0
  store i64 %a0, ptr %t6614
  %t6615 = getelementptr i64, ptr %t6613, i64 1
  store i64 %a1, ptr %t6615
  %t6616 = getelementptr i64, ptr %t6613, i64 2
  store i64 %a2, ptr %t6616
  %t6617 = getelementptr i64, ptr %t6613, i64 3
  store i64 %a3, ptr %t6617
  %t6618 = getelementptr i64, ptr %t6613, i64 4
  store i64 %a4, ptr %t6618
  %t6619 = getelementptr i64, ptr %t6613, i64 5
  store i64 %a5, ptr %t6619
  %t6620 = getelementptr i64, ptr %t6613, i64 6
  store i64 %a6, ptr %t6620
  %t6621 = getelementptr i64, ptr %t6613, i64 7
  store i64 %a7, ptr %t6621
  %t6622 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t6613, ptr %overflow)
  %t6623 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6623)
  %t6624 = and i64 %t6623, -8
  %t6625 = inttoptr i64 %t6624 to ptr
  %t6626 = load i64, ptr %t6625
  %t6627 = inttoptr i64 %t6626 to ptr
  %t6628 = call fastcc i64%t6627(i64 %t6623, i64 1, i64 %t6622, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6629 = call i64 @rt_make_bytevector(i64 %t6628, i64 0)
  %t6630 = call ptr @rt_alloc_words(i64 3)
  %t6631 = ptrtoint ptr %t6630 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1146" to i64), ptr %t6630
  %t6632 = or i64 %t6631, 4
  %t6633 = getelementptr i64, ptr %t6630, i64 1
  store i64 %t6629, ptr %t6633
  %t6634 = getelementptr i64, ptr %t6630, i64 2
  store i64 %t6632, ptr %t6634
  %t6635 = musttail call fastcc i64 @"scheme.base:code_1146"(i64 %t6632, i64 2, i64 %t6622, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6635
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6636 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6636)
  %t6637 = and i64 %t6636, -8
  %t6638 = inttoptr i64 %t6637 to ptr
  %t6639 = load i64, ptr %t6638
  %t6640 = inttoptr i64 %t6639 to ptr
  %t6641 = call fastcc i64%t6640(i64 %t6636, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6642 = call i64 @rt_make_bytevector(i64 %t6641, i64 0)
  %t6643 = call ptr @rt_alloc_words(i64 3)
  %t6644 = ptrtoint ptr %t6643 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1146" to i64), ptr %t6643
  %t6645 = or i64 %t6644, 4
  %t6646 = getelementptr i64, ptr %t6643, i64 1
  store i64 %t6642, ptr %t6646
  %t6647 = getelementptr i64, ptr %t6643, i64 2
  store i64 %t6645, ptr %t6647
  %t6648 = musttail call fastcc i64 @"scheme.base:code_1146"(i64 %t6645, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6648
}

define fastcc i64 @"scheme.base:code:bv-total"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6653 = icmp eq i64 %argc, 1
  br i1 %t6653, label %argok1391, label %arityerr1390
arityerr1390:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.400)
  unreachable
argok1391:
  %t6654 = call i64 @rt_null_p(i64 %a0)
  %t6655 = icmp ne i64 %t6654, 1
  br i1 %t6655, label %then1392, label %else1393
then1392:
  ret i64 0
else1393:
  %t6656 = call i64 @rt_car(i64 %a0)
  %t6657 = call i64 @rt_bytevector_length(i64 %t6656)
  %t6658 = call i64 @rt_cdr(i64 %a0)
  %t6659 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6659)
  %t6660 = and i64 %t6659, -8
  %t6661 = inttoptr i64 %t6660 to ptr
  %t6662 = load i64, ptr %t6661
  %t6663 = inttoptr i64 %t6662 to ptr
  %t6664 = call fastcc i64%t6663(i64 %t6659, i64 1, i64 %t6658, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6665 = or i64 %t6657, %t6664
  %t6666 = and i64 %t6665, 7
  %t6667 = icmp eq i64 %t6666, 0
  br i1 %t6667, label %fixfast1394, label %fixslow1395
fixfast1394:
  %t6668 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6657, i64 %t6664)
  %t6669 = extractvalue {i64, i1} %t6668, 0
  %t6670 = extractvalue {i64, i1} %t6668, 1
  br i1 %t6670, label %fixslow1395, label %fixmerge1396
fixslow1395:
  %t6671 = call i64 @rt_add(i64 %t6657, i64 %t6664)
  br label %fixmerge1396
fixmerge1396:
  %t6672 = phi i64 [ %t6669, %fixfast1394 ], [ %t6671, %fixslow1395 ]
  ret i64 %t6672
}

define fastcc i64 @"scheme.base:code:rationalize"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6678 = icmp eq i64 %argc, 2
  br i1 %t6678, label %argok1398, label %arityerr1397
arityerr1397:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.402)
  unreachable
argok1398:
  %t6679 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t6679)
  %t6680 = and i64 %t6679, -8
  %t6681 = inttoptr i64 %t6680 to ptr
  %t6682 = load i64, ptr %t6681
  %t6683 = inttoptr i64 %t6682 to ptr
  %t6684 = call fastcc i64%t6683(i64 %t6679, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6685 = or i64 %a0, %t6684
  %t6686 = and i64 %t6685, 7
  %t6687 = icmp eq i64 %t6686, 0
  br i1 %t6687, label %fixfast1399, label %fixslow1400
fixfast1399:
  %t6688 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t6684)
  %t6689 = extractvalue {i64, i1} %t6688, 0
  %t6690 = extractvalue {i64, i1} %t6688, 1
  br i1 %t6690, label %fixslow1400, label %fixmerge1401
fixslow1400:
  %t6691 = call i64 @rt_sub(i64 %a0, i64 %t6684)
  br label %fixmerge1401
fixmerge1401:
  %t6692 = phi i64 [ %t6689, %fixfast1399 ], [ %t6691, %fixslow1400 ]
  %t6693 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t6693)
  %t6694 = and i64 %t6693, -8
  %t6695 = inttoptr i64 %t6694 to ptr
  %t6696 = load i64, ptr %t6695
  %t6697 = inttoptr i64 %t6696 to ptr
  %t6698 = call fastcc i64%t6697(i64 %t6693, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6699 = or i64 %a0, %t6698
  %t6700 = and i64 %t6699, 7
  %t6701 = icmp eq i64 %t6700, 0
  br i1 %t6701, label %fixfast1402, label %fixslow1403
fixfast1402:
  %t6702 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 %t6698)
  %t6703 = extractvalue {i64, i1} %t6702, 0
  %t6704 = extractvalue {i64, i1} %t6702, 1
  br i1 %t6704, label %fixslow1403, label %fixmerge1404
fixslow1403:
  %t6705 = call i64 @rt_add(i64 %a0, i64 %t6698)
  br label %fixmerge1404
fixmerge1404:
  %t6706 = phi i64 [ %t6703, %fixfast1402 ], [ %t6705, %fixslow1403 ]
  %t6707 = call i64 @rt_exact_p(i64 %a0)
  %t6708 = icmp ne i64 %t6707, 1
  br i1 %t6708, label %then1405, label %else1406
then1405:
  %t6709 = call i64 @rt_exact_p(i64 %a1)
  br label %merge1407
else1406:
  br label %merge1407
merge1407:
  %t6710 = phi i64 [ %t6709, %then1405 ], [ 1, %else1406 ]
  %t6711 = icmp ne i64 %t6710, 1
  br i1 %t6711, label %then1408, label %else1409
then1408:
  %t6712 = load i64, ptr @"scheme.base:rat-exact"
  call void @rt_check_callable(i64 %t6712)
  %t6713 = and i64 %t6712, -8
  %t6714 = inttoptr i64 %t6713 to ptr
  %t6715 = load i64, ptr %t6714
  %t6716 = inttoptr i64 %t6715 to ptr
  %t6717 = musttail call fastcc i64 %t6716(i64 %t6712, i64 2, i64 %t6692, i64 %t6706, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6717
else1409:
  %t6718 = call i64 @rt_exact_to_inexact(i64 %t6692)
  %t6719 = call i64 @rt_exact_to_inexact(i64 %t6706)
  %t6720 = load i64, ptr @"scheme.base:rat-inexact"
  call void @rt_check_callable(i64 %t6720)
  %t6721 = and i64 %t6720, -8
  %t6722 = inttoptr i64 %t6721 to ptr
  %t6723 = load i64, ptr %t6722
  %t6724 = inttoptr i64 %t6723 to ptr
  %t6725 = musttail call fastcc i64 %t6724(i64 %t6720, i64 2, i64 %t6718, i64 %t6719, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6725
}

define fastcc i64 @"scheme.base:code:rat-exact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6730 = icmp eq i64 %argc, 2
  br i1 %t6730, label %argok1411, label %arityerr1410
arityerr1410:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.404)
  unreachable
argok1411:
  %t6731 = or i64 %a0, 0
  %t6732 = and i64 %t6731, 7
  %t6733 = icmp eq i64 %t6732, 0
  br i1 %t6733, label %fixfast1412, label %fixslow1413
fixfast1412:
  %t6734 = icmp slt i64 %a0, 0
  %t6735 = select i1 %t6734, i64 257, i64 1
  br label %fixmerge1414
fixslow1413:
  %t6736 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1414
fixmerge1414:
  %t6737 = phi i64 [ %t6735, %fixfast1412 ], [ %t6736, %fixslow1413 ]
  %t6738 = icmp ne i64 %t6737, 1
  br i1 %t6738, label %then1415, label %else1416
then1415:
  br label %merge1417
else1416:
  %t6739 = or i64 %a0, 0
  %t6740 = and i64 %t6739, 7
  %t6741 = icmp eq i64 %t6740, 0
  br i1 %t6741, label %fixfast1418, label %fixslow1419
fixfast1418:
  %t6742 = icmp eq i64 %a0, 0
  %t6743 = select i1 %t6742, i64 257, i64 1
  br label %fixmerge1420
fixslow1419:
  %t6744 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge1420
fixmerge1420:
  %t6745 = phi i64 [ %t6743, %fixfast1418 ], [ %t6744, %fixslow1419 ]
  br label %merge1417
merge1417:
  %t6746 = phi i64 [ 257, %then1415 ], [ %t6745, %fixmerge1420 ]
  %t6747 = icmp ne i64 %t6746, 1
  br i1 %t6747, label %then1421, label %else1422
then1421:
  %t6748 = or i64 0, %a1
  %t6749 = and i64 %t6748, 7
  %t6750 = icmp eq i64 %t6749, 0
  br i1 %t6750, label %fixfast1424, label %fixslow1425
fixfast1424:
  %t6751 = icmp slt i64 0, %a1
  %t6752 = select i1 %t6751, i64 257, i64 1
  br label %fixmerge1426
fixslow1425:
  %t6753 = call i64 @rt_lt(i64 0, i64 %a1)
  br label %fixmerge1426
fixmerge1426:
  %t6754 = phi i64 [ %t6752, %fixfast1424 ], [ %t6753, %fixslow1425 ]
  %t6755 = icmp ne i64 %t6754, 1
  br i1 %t6755, label %then1427, label %else1428
then1427:
  br label %merge1429
else1428:
  %t6756 = or i64 0, %a1
  %t6757 = and i64 %t6756, 7
  %t6758 = icmp eq i64 %t6757, 0
  br i1 %t6758, label %fixfast1430, label %fixslow1431
fixfast1430:
  %t6759 = icmp eq i64 0, %a1
  %t6760 = select i1 %t6759, i64 257, i64 1
  br label %fixmerge1432
fixslow1431:
  %t6761 = call i64 @rt_num_eq(i64 0, i64 %a1)
  br label %fixmerge1432
fixmerge1432:
  %t6762 = phi i64 [ %t6760, %fixfast1430 ], [ %t6761, %fixslow1431 ]
  br label %merge1429
merge1429:
  %t6763 = phi i64 [ 257, %then1427 ], [ %t6762, %fixmerge1432 ]
  br label %merge1423
else1422:
  br label %merge1423
merge1423:
  %t6764 = phi i64 [ %t6763, %merge1429 ], [ 1, %else1422 ]
  %t6765 = icmp ne i64 %t6764, 1
  br i1 %t6765, label %then1433, label %else1434
then1433:
  ret i64 0
else1434:
  %t6766 = or i64 0, %a0
  %t6767 = and i64 %t6766, 7
  %t6768 = icmp eq i64 %t6767, 0
  br i1 %t6768, label %fixfast1435, label %fixslow1436
fixfast1435:
  %t6769 = icmp slt i64 0, %a0
  %t6770 = select i1 %t6769, i64 257, i64 1
  br label %fixmerge1437
fixslow1436:
  %t6771 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge1437
fixmerge1437:
  %t6772 = phi i64 [ %t6770, %fixfast1435 ], [ %t6771, %fixslow1436 ]
  %t6773 = icmp ne i64 %t6772, 1
  br i1 %t6773, label %then1438, label %else1439
then1438:
  %t6774 = load i64, ptr @"scheme.base:rat-ceil"
  call void @rt_check_callable(i64 %t6774)
  %t6775 = and i64 %t6774, -8
  %t6776 = inttoptr i64 %t6775 to ptr
  %t6777 = load i64, ptr %t6776
  %t6778 = inttoptr i64 %t6777 to ptr
  %t6779 = call fastcc i64%t6778(i64 %t6774, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6780 = or i64 %t6779, %a1
  %t6781 = and i64 %t6780, 7
  %t6782 = icmp eq i64 %t6781, 0
  br i1 %t6782, label %fixfast1440, label %fixslow1441
fixfast1440:
  %t6783 = icmp slt i64 %t6779, %a1
  %t6784 = select i1 %t6783, i64 257, i64 1
  br label %fixmerge1442
fixslow1441:
  %t6785 = call i64 @rt_lt(i64 %t6779, i64 %a1)
  br label %fixmerge1442
fixmerge1442:
  %t6786 = phi i64 [ %t6784, %fixfast1440 ], [ %t6785, %fixslow1441 ]
  %t6787 = icmp ne i64 %t6786, 1
  br i1 %t6787, label %then1443, label %else1444
then1443:
  br label %merge1445
else1444:
  %t6788 = or i64 %t6779, %a1
  %t6789 = and i64 %t6788, 7
  %t6790 = icmp eq i64 %t6789, 0
  br i1 %t6790, label %fixfast1446, label %fixslow1447
fixfast1446:
  %t6791 = icmp eq i64 %t6779, %a1
  %t6792 = select i1 %t6791, i64 257, i64 1
  br label %fixmerge1448
fixslow1447:
  %t6793 = call i64 @rt_num_eq(i64 %t6779, i64 %a1)
  br label %fixmerge1448
fixmerge1448:
  %t6794 = phi i64 [ %t6792, %fixfast1446 ], [ %t6793, %fixslow1447 ]
  br label %merge1445
merge1445:
  %t6795 = phi i64 [ 257, %then1443 ], [ %t6794, %fixmerge1448 ]
  %t6796 = icmp ne i64 %t6795, 1
  br i1 %t6796, label %then1449, label %else1450
then1449:
  %t6797 = load i64, ptr @"scheme.base:rat-ceil"
  call void @rt_check_callable(i64 %t6797)
  %t6798 = and i64 %t6797, -8
  %t6799 = inttoptr i64 %t6798 to ptr
  %t6800 = load i64, ptr %t6799
  %t6801 = inttoptr i64 %t6800 to ptr
  %t6802 = musttail call fastcc i64 %t6801(i64 %t6797, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6802
else1450:
  %t6803 = call i64 @rt_make_string(ptr @.str.lit.405, i64 69)
  %t6804 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t6804)
  %t6805 = and i64 %t6804, -8
  %t6806 = inttoptr i64 %t6805 to ptr
  %t6807 = load i64, ptr %t6806
  %t6808 = inttoptr i64 %t6807 to ptr
  %t6809 = musttail call fastcc i64 %t6808(i64 %t6804, i64 3, i64 %t6803, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6809
else1439:
  %t6810 = load i64, ptr @"scheme.base:rat-floor"
  call void @rt_check_callable(i64 %t6810)
  %t6811 = and i64 %t6810, -8
  %t6812 = inttoptr i64 %t6811 to ptr
  %t6813 = load i64, ptr %t6812
  %t6814 = inttoptr i64 %t6813 to ptr
  %t6815 = call fastcc i64%t6814(i64 %t6810, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6816 = or i64 %a0, %t6815
  %t6817 = and i64 %t6816, 7
  %t6818 = icmp eq i64 %t6817, 0
  br i1 %t6818, label %fixfast1451, label %fixslow1452
fixfast1451:
  %t6819 = icmp slt i64 %a0, %t6815
  %t6820 = select i1 %t6819, i64 257, i64 1
  br label %fixmerge1453
fixslow1452:
  %t6821 = call i64 @rt_lt(i64 %a0, i64 %t6815)
  br label %fixmerge1453
fixmerge1453:
  %t6822 = phi i64 [ %t6820, %fixfast1451 ], [ %t6821, %fixslow1452 ]
  %t6823 = icmp ne i64 %t6822, 1
  br i1 %t6823, label %then1454, label %else1455
then1454:
  br label %merge1456
else1455:
  %t6824 = or i64 %a0, %t6815
  %t6825 = and i64 %t6824, 7
  %t6826 = icmp eq i64 %t6825, 0
  br i1 %t6826, label %fixfast1457, label %fixslow1458
fixfast1457:
  %t6827 = icmp eq i64 %a0, %t6815
  %t6828 = select i1 %t6827, i64 257, i64 1
  br label %fixmerge1459
fixslow1458:
  %t6829 = call i64 @rt_num_eq(i64 %a0, i64 %t6815)
  br label %fixmerge1459
fixmerge1459:
  %t6830 = phi i64 [ %t6828, %fixfast1457 ], [ %t6829, %fixslow1458 ]
  br label %merge1456
merge1456:
  %t6831 = phi i64 [ 257, %then1454 ], [ %t6830, %fixmerge1459 ]
  %t6832 = icmp ne i64 %t6831, 1
  br i1 %t6832, label %then1460, label %else1461
then1460:
  %t6833 = load i64, ptr @"scheme.base:rat-floor"
  call void @rt_check_callable(i64 %t6833)
  %t6834 = and i64 %t6833, -8
  %t6835 = inttoptr i64 %t6834 to ptr
  %t6836 = load i64, ptr %t6835
  %t6837 = inttoptr i64 %t6836 to ptr
  %t6838 = musttail call fastcc i64 %t6837(i64 %t6833, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6838
else1461:
  %t6839 = call i64 @rt_make_string(ptr @.str.lit.406, i64 69)
  %t6840 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t6840)
  %t6841 = and i64 %t6840, -8
  %t6842 = inttoptr i64 %t6841 to ptr
  %t6843 = load i64, ptr %t6842
  %t6844 = inttoptr i64 %t6843 to ptr
  %t6845 = musttail call fastcc i64 %t6844(i64 %t6840, i64 3, i64 %t6839, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6845
}

define fastcc i64 @"scheme.base:code:rat-ceil"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6850 = icmp eq i64 %argc, 1
  br i1 %t6850, label %argok1463, label %arityerr1462
arityerr1462:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.408)
  unreachable
argok1463:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:rat-floor"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6855 = icmp eq i64 %argc, 1
  br i1 %t6855, label %argok1465, label %arityerr1464
arityerr1464:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.410)
  unreachable
argok1465:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_1186"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6860 = icmp eq i64 %argc, 1
  br i1 %t6860, label %argok1467, label %arityerr1466
arityerr1466:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.412)
  unreachable
argok1467:
  %t6861 = load i64, ptr @"scheme.base:rat-max-denom"
  %t6862 = or i64 %t6861, %a0
  %t6863 = and i64 %t6862, 7
  %t6864 = icmp eq i64 %t6863, 0
  br i1 %t6864, label %fixfast1468, label %fixslow1469
fixfast1468:
  %t6865 = icmp slt i64 %t6861, %a0
  %t6866 = select i1 %t6865, i64 257, i64 1
  br label %fixmerge1470
fixslow1469:
  %t6867 = call i64 @rt_lt(i64 %t6861, i64 %a0)
  br label %fixmerge1470
fixmerge1470:
  %t6868 = phi i64 [ %t6866, %fixfast1468 ], [ %t6867, %fixslow1469 ]
  %t6869 = icmp ne i64 %t6868, 1
  br i1 %t6869, label %then1471, label %else1472
then1471:
  %t6870 = call i64 @rt_make_string(ptr @.str.lit.413, i64 59)
  %t6871 = and i64 %self, -8
  %t6872 = inttoptr i64 %t6871 to ptr
  %t6873 = getelementptr i64, ptr %t6872, i64 1
  %t6874 = load i64, ptr %t6873
  %t6875 = and i64 %self, -8
  %t6876 = inttoptr i64 %t6875 to ptr
  %t6877 = getelementptr i64, ptr %t6876, i64 2
  %t6878 = load i64, ptr %t6877
  %t6879 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t6879)
  %t6880 = and i64 %t6879, -8
  %t6881 = inttoptr i64 %t6880 to ptr
  %t6882 = load i64, ptr %t6881
  %t6883 = inttoptr i64 %t6882 to ptr
  %t6884 = musttail call fastcc i64 %t6883(i64 %t6879, i64 3, i64 %t6870, i64 %t6874, i64 %t6878, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6884
else1472:
  %t6885 = and i64 %self, -8
  %t6886 = inttoptr i64 %t6885 to ptr
  %t6887 = getelementptr i64, ptr %t6886, i64 1
  %t6888 = load i64, ptr %t6887
  %t6889 = or i64 %t6888, %a0
  %t6890 = and i64 %t6889, 7
  %t6891 = icmp eq i64 %t6890, 0
  br i1 %t6891, label %fixfast1473, label %fixslow1474
fixfast1473:
  %t6892 = ashr i64 %t6888, 3
  %t6893 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t6892, i64 %a0)
  %t6894 = extractvalue {i64, i1} %t6893, 0
  %t6895 = extractvalue {i64, i1} %t6893, 1
  br i1 %t6895, label %fixslow1474, label %fixmerge1475
fixslow1474:
  %t6896 = call i64 @rt_mul(i64 %t6888, i64 %a0)
  br label %fixmerge1475
fixmerge1475:
  %t6897 = phi i64 [ %t6894, %fixfast1473 ], [ %t6896, %fixslow1474 ]
  %t6898 = and i64 %self, -8
  %t6899 = inttoptr i64 %t6898 to ptr
  %t6900 = getelementptr i64, ptr %t6899, i64 2
  %t6901 = load i64, ptr %t6900
  %t6902 = or i64 %t6901, %a0
  %t6903 = and i64 %t6902, 7
  %t6904 = icmp eq i64 %t6903, 0
  br i1 %t6904, label %fixfast1476, label %fixslow1477
fixfast1476:
  %t6905 = ashr i64 %t6901, 3
  %t6906 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t6905, i64 %a0)
  %t6907 = extractvalue {i64, i1} %t6906, 0
  %t6908 = extractvalue {i64, i1} %t6906, 1
  br i1 %t6908, label %fixslow1477, label %fixmerge1478
fixslow1477:
  %t6909 = call i64 @rt_mul(i64 %t6901, i64 %a0)
  br label %fixmerge1478
fixmerge1478:
  %t6910 = phi i64 [ %t6907, %fixfast1476 ], [ %t6909, %fixslow1477 ]
  %t6911 = load i64, ptr @"scheme.base:rat-num-in"
  call void @rt_check_callable(i64 %t6911)
  %t6912 = and i64 %t6911, -8
  %t6913 = inttoptr i64 %t6912 to ptr
  %t6914 = load i64, ptr %t6913
  %t6915 = inttoptr i64 %t6914 to ptr
  %t6916 = call fastcc i64%t6915(i64 %t6911, i64 2, i64 %t6897, i64 %t6910, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6917 = icmp ne i64 %t6916, 1
  br i1 %t6917, label %then1479, label %else1480
then1479:
  %t6918 = call i64 @rt_exact_to_inexact(i64 %t6916)
  %t6919 = call i64 @rt_exact_to_inexact(i64 %a0)
  %t6920 = call i64 @rt_div(i64 %t6918, i64 %t6919)
  ret i64 %t6920
else1480:
  %t6921 = or i64 %a0, 8
  %t6922 = and i64 %t6921, 7
  %t6923 = icmp eq i64 %t6922, 0
  br i1 %t6923, label %fixfast1481, label %fixslow1482
fixfast1481:
  %t6924 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6925 = extractvalue {i64, i1} %t6924, 0
  %t6926 = extractvalue {i64, i1} %t6924, 1
  br i1 %t6926, label %fixslow1482, label %fixmerge1483
fixslow1482:
  %t6927 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1483
fixmerge1483:
  %t6928 = phi i64 [ %t6925, %fixfast1481 ], [ %t6927, %fixslow1482 ]
  %t6929 = musttail call fastcc i64 @"scheme.base:code_1186"(i64 %self, i64 1, i64 %t6928, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6929
}

define fastcc i64 @"scheme.base:code:rat-inexact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6930 = icmp eq i64 %argc, 2
  br i1 %t6930, label %argok1485, label %arityerr1484
arityerr1484:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.415)
  unreachable
argok1485:
  %t6931 = call i64 @rt_flonum_lit(ptr @.flo.lit.416)
  %t6932 = or i64 %a0, %t6931
  %t6933 = and i64 %t6932, 7
  %t6934 = icmp eq i64 %t6933, 0
  br i1 %t6934, label %fixfast1486, label %fixslow1487
fixfast1486:
  %t6935 = icmp slt i64 %a0, %t6931
  %t6936 = select i1 %t6935, i64 257, i64 1
  br label %fixmerge1488
fixslow1487:
  %t6937 = call i64 @rt_lt(i64 %a0, i64 %t6931)
  br label %fixmerge1488
fixmerge1488:
  %t6938 = phi i64 [ %t6936, %fixfast1486 ], [ %t6937, %fixslow1487 ]
  %t6939 = icmp ne i64 %t6938, 1
  br i1 %t6939, label %then1489, label %else1490
then1489:
  br label %merge1491
else1490:
  %t6940 = or i64 %a0, %t6931
  %t6941 = and i64 %t6940, 7
  %t6942 = icmp eq i64 %t6941, 0
  br i1 %t6942, label %fixfast1492, label %fixslow1493
fixfast1492:
  %t6943 = icmp eq i64 %a0, %t6931
  %t6944 = select i1 %t6943, i64 257, i64 1
  br label %fixmerge1494
fixslow1493:
  %t6945 = call i64 @rt_num_eq(i64 %a0, i64 %t6931)
  br label %fixmerge1494
fixmerge1494:
  %t6946 = phi i64 [ %t6944, %fixfast1492 ], [ %t6945, %fixslow1493 ]
  br label %merge1491
merge1491:
  %t6947 = phi i64 [ 257, %then1489 ], [ %t6946, %fixmerge1494 ]
  %t6948 = icmp ne i64 %t6947, 1
  br i1 %t6948, label %then1495, label %else1496
then1495:
  %t6949 = call i64 @rt_flonum_lit(ptr @.flo.lit.417)
  %t6950 = or i64 %t6949, %a1
  %t6951 = and i64 %t6950, 7
  %t6952 = icmp eq i64 %t6951, 0
  br i1 %t6952, label %fixfast1498, label %fixslow1499
fixfast1498:
  %t6953 = icmp slt i64 %t6949, %a1
  %t6954 = select i1 %t6953, i64 257, i64 1
  br label %fixmerge1500
fixslow1499:
  %t6955 = call i64 @rt_lt(i64 %t6949, i64 %a1)
  br label %fixmerge1500
fixmerge1500:
  %t6956 = phi i64 [ %t6954, %fixfast1498 ], [ %t6955, %fixslow1499 ]
  %t6957 = icmp ne i64 %t6956, 1
  br i1 %t6957, label %then1501, label %else1502
then1501:
  br label %merge1503
else1502:
  %t6958 = or i64 %t6949, %a1
  %t6959 = and i64 %t6958, 7
  %t6960 = icmp eq i64 %t6959, 0
  br i1 %t6960, label %fixfast1504, label %fixslow1505
fixfast1504:
  %t6961 = icmp eq i64 %t6949, %a1
  %t6962 = select i1 %t6961, i64 257, i64 1
  br label %fixmerge1506
fixslow1505:
  %t6963 = call i64 @rt_num_eq(i64 %t6949, i64 %a1)
  br label %fixmerge1506
fixmerge1506:
  %t6964 = phi i64 [ %t6962, %fixfast1504 ], [ %t6963, %fixslow1505 ]
  br label %merge1503
merge1503:
  %t6965 = phi i64 [ 257, %then1501 ], [ %t6964, %fixmerge1506 ]
  br label %merge1497
else1496:
  br label %merge1497
merge1497:
  %t6966 = phi i64 [ %t6965, %merge1503 ], [ 1, %else1496 ]
  %t6967 = icmp ne i64 %t6966, 1
  br i1 %t6967, label %then1507, label %else1508
then1507:
  %t6968 = call i64 @rt_flonum_lit(ptr @.flo.lit.418)
  ret i64 %t6968
else1508:
  %t6969 = call ptr @rt_alloc_words(i64 4)
  %t6970 = ptrtoint ptr %t6969 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1186" to i64), ptr %t6969
  %t6971 = or i64 %t6970, 4
  %t6972 = getelementptr i64, ptr %t6969, i64 1
  store i64 %a0, ptr %t6972
  %t6973 = getelementptr i64, ptr %t6969, i64 2
  store i64 %a1, ptr %t6973
  %t6974 = getelementptr i64, ptr %t6969, i64 3
  store i64 %t6971, ptr %t6974
  %t6975 = musttail call fastcc i64 @"scheme.base:code_1186"(i64 %t6971, i64 1, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6975
}

define fastcc i64 @"scheme.base:code:rat-num-in"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6980 = icmp eq i64 %argc, 2
  br i1 %t6980, label %argok1510, label %arityerr1509
arityerr1509:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.420)
  unreachable
argok1510:
  %t6981 = load i64, ptr @"scheme.base:rat-ceil-flo"
  call void @rt_check_callable(i64 %t6981)
  %t6982 = and i64 %t6981, -8
  %t6983 = inttoptr i64 %t6982 to ptr
  %t6984 = load i64, ptr %t6983
  %t6985 = inttoptr i64 %t6984 to ptr
  %t6986 = call fastcc i64%t6985(i64 %t6981, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6987 = call i64 @rt_exact_to_inexact(i64 %t6986)
  %t6988 = or i64 %t6987, %a1
  %t6989 = and i64 %t6988, 7
  %t6990 = icmp eq i64 %t6989, 0
  br i1 %t6990, label %fixfast1511, label %fixslow1512
fixfast1511:
  %t6991 = icmp slt i64 %t6987, %a1
  %t6992 = select i1 %t6991, i64 257, i64 1
  br label %fixmerge1513
fixslow1512:
  %t6993 = call i64 @rt_lt(i64 %t6987, i64 %a1)
  br label %fixmerge1513
fixmerge1513:
  %t6994 = phi i64 [ %t6992, %fixfast1511 ], [ %t6993, %fixslow1512 ]
  %t6995 = icmp ne i64 %t6994, 1
  br i1 %t6995, label %then1514, label %else1515
then1514:
  br label %merge1516
else1515:
  %t6996 = or i64 %t6987, %a1
  %t6997 = and i64 %t6996, 7
  %t6998 = icmp eq i64 %t6997, 0
  br i1 %t6998, label %fixfast1517, label %fixslow1518
fixfast1517:
  %t6999 = icmp eq i64 %t6987, %a1
  %t7000 = select i1 %t6999, i64 257, i64 1
  br label %fixmerge1519
fixslow1518:
  %t7001 = call i64 @rt_num_eq(i64 %t6987, i64 %a1)
  br label %fixmerge1519
fixmerge1519:
  %t7002 = phi i64 [ %t7000, %fixfast1517 ], [ %t7001, %fixslow1518 ]
  br label %merge1516
merge1516:
  %t7003 = phi i64 [ 257, %then1514 ], [ %t7002, %fixmerge1519 ]
  %t7004 = icmp ne i64 %t7003, 1
  br i1 %t7004, label %then1520, label %else1521
then1520:
  ret i64 %t6986
else1521:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:rat-ceil-flo"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7009 = icmp eq i64 %argc, 1
  br i1 %t7009, label %argok1523, label %arityerr1522
arityerr1522:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.422)
  unreachable
argok1523:
  %t7010 = load i64, ptr @"scheme.base:floor"
  call void @rt_check_callable(i64 %t7010)
  %t7011 = and i64 %t7010, -8
  %t7012 = inttoptr i64 %t7011 to ptr
  %t7013 = load i64, ptr %t7012
  %t7014 = inttoptr i64 %t7013 to ptr
  %t7015 = call fastcc i64%t7014(i64 %t7010, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7016 = call i64 @rt_inexact_to_exact(i64 %t7015)
  %t7017 = call i64 @rt_exact_to_inexact(i64 %t7016)
  %t7018 = or i64 %t7017, %a0
  %t7019 = and i64 %t7018, 7
  %t7020 = icmp eq i64 %t7019, 0
  br i1 %t7020, label %fixfast1524, label %fixslow1525
fixfast1524:
  %t7021 = icmp slt i64 %t7017, %a0
  %t7022 = select i1 %t7021, i64 257, i64 1
  br label %fixmerge1526
fixslow1525:
  %t7023 = call i64 @rt_lt(i64 %t7017, i64 %a0)
  br label %fixmerge1526
fixmerge1526:
  %t7024 = phi i64 [ %t7022, %fixfast1524 ], [ %t7023, %fixslow1525 ]
  %t7025 = icmp ne i64 %t7024, 1
  br i1 %t7025, label %then1527, label %else1528
then1527:
  %t7026 = or i64 %t7016, 8
  %t7027 = and i64 %t7026, 7
  %t7028 = icmp eq i64 %t7027, 0
  br i1 %t7028, label %fixfast1529, label %fixslow1530
fixfast1529:
  %t7029 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7016, i64 8)
  %t7030 = extractvalue {i64, i1} %t7029, 0
  %t7031 = extractvalue {i64, i1} %t7029, 1
  br i1 %t7031, label %fixslow1530, label %fixmerge1531
fixslow1530:
  %t7032 = call i64 @rt_add(i64 %t7016, i64 8)
  br label %fixmerge1531
fixmerge1531:
  %t7033 = phi i64 [ %t7030, %fixfast1529 ], [ %t7032, %fixslow1530 ]
  ret i64 %t7033
else1528:
  ret i64 %t7016
}

define fastcc i64 @"scheme.base:code:values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7038 = icmp sge i64 %argc, 0
  br i1 %t7038, label %argok1533, label %arityerr1532
arityerr1532:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.424)
  unreachable
argok1533:
  %t7039 = call ptr @rt_alloc_words(i64 8)
  %t7040 = getelementptr i64, ptr %t7039, i64 0
  store i64 %a0, ptr %t7040
  %t7041 = getelementptr i64, ptr %t7039, i64 1
  store i64 %a1, ptr %t7041
  %t7042 = getelementptr i64, ptr %t7039, i64 2
  store i64 %a2, ptr %t7042
  %t7043 = getelementptr i64, ptr %t7039, i64 3
  store i64 %a3, ptr %t7043
  %t7044 = getelementptr i64, ptr %t7039, i64 4
  store i64 %a4, ptr %t7044
  %t7045 = getelementptr i64, ptr %t7039, i64 5
  store i64 %a5, ptr %t7045
  %t7046 = getelementptr i64, ptr %t7039, i64 6
  store i64 %a6, ptr %t7046
  %t7047 = getelementptr i64, ptr %t7039, i64 7
  store i64 %a7, ptr %t7047
  %t7048 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t7039, ptr %overflow)
  %t7049 = call i64 @rt_pair_p(i64 %t7048)
  %t7050 = icmp ne i64 %t7049, 1
  br i1 %t7050, label %then1534, label %else1535
then1534:
  %t7051 = call i64 @rt_cdr(i64 %t7048)
  %t7052 = call i64 @rt_null_p(i64 %t7051)
  br label %merge1536
else1535:
  br label %merge1536
merge1536:
  %t7053 = phi i64 [ %t7052, %then1534 ], [ 1, %else1535 ]
  %t7054 = icmp ne i64 %t7053, 1
  br i1 %t7054, label %then1537, label %else1538
then1537:
  %t7055 = call i64 @rt_car(i64 %t7048)
  ret i64 %t7055
else1538:
  %t7056 = call i64 @rt_list_to_mv(i64 %t7048)
  ret i64 %t7056
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvalues"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7057 = call i64 @rt_pair_p(i64 2)
  %t7058 = icmp ne i64 %t7057, 1
  br i1 %t7058, label %then1539, label %else1540
then1539:
  %t7059 = call i64 @rt_cdr(i64 2)
  %t7060 = call i64 @rt_null_p(i64 %t7059)
  br label %merge1541
else1540:
  br label %merge1541
merge1541:
  %t7061 = phi i64 [ %t7060, %then1539 ], [ 1, %else1540 ]
  %t7062 = icmp ne i64 %t7061, 1
  br i1 %t7062, label %then1542, label %else1543
then1542:
  %t7063 = call i64 @rt_car(i64 2)
  ret i64 %t7063
else1543:
  %t7064 = call i64 @rt_list_to_mv(i64 2)
  ret i64 %t7064
}

define fastcc i64 @"scheme.base:code:call-with-values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7069 = icmp eq i64 %argc, 2
  br i1 %t7069, label %argok1545, label %arityerr1544
arityerr1544:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.426)
  unreachable
argok1545:
  call void @rt_check_callable(i64 %a0)
  %t7070 = and i64 %a0, -8
  %t7071 = inttoptr i64 %t7070 to ptr
  %t7072 = load i64, ptr %t7071
  %t7073 = inttoptr i64 %t7072 to ptr
  %t7074 = call fastcc i64%t7073(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7075 = call i64 @rt_mv_p(i64 %t7074)
  %t7076 = icmp ne i64 %t7075, 1
  br i1 %t7076, label %then1546, label %else1547
then1546:
  %t7077 = call i64 @rt_mv_to_list(i64 %t7074)
  call void @rt_check_callable(i64 %a1)
  %t7078 = and i64 %a1, -8
  %t7079 = inttoptr i64 %t7078 to ptr
  %t7080 = load i64, ptr %t7079
  %t7081 = inttoptr i64 %t7080 to ptr
  %t7082 = call i64 @rt_list_length(i64 %t7077)
  %t7083 = add i64 0, %t7082
  %t7084 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t7077, i64 8)
  %t7096 = getelementptr i64, ptr %t7084, i64 0
  %t7088 = load i64, ptr %t7096
  %t7097 = getelementptr i64, ptr %t7084, i64 1
  %t7089 = load i64, ptr %t7097
  %t7098 = getelementptr i64, ptr %t7084, i64 2
  %t7090 = load i64, ptr %t7098
  %t7099 = getelementptr i64, ptr %t7084, i64 3
  %t7091 = load i64, ptr %t7099
  %t7100 = getelementptr i64, ptr %t7084, i64 4
  %t7092 = load i64, ptr %t7100
  %t7101 = getelementptr i64, ptr %t7084, i64 5
  %t7093 = load i64, ptr %t7101
  %t7102 = getelementptr i64, ptr %t7084, i64 6
  %t7094 = load i64, ptr %t7102
  %t7103 = getelementptr i64, ptr %t7084, i64 7
  %t7095 = load i64, ptr %t7103
  %t7085 = icmp sgt i64 %t7083, 8
  %t7086 = getelementptr i64, ptr %t7084, i64 8
  %t7087 = select i1 %t7085, ptr %t7086, ptr null
  %t7104 = musttail call fastcc i64 %t7081(i64 %a1, i64 %t7083, i64 %t7088, i64 %t7089, i64 %t7090, i64 %t7091, i64 %t7092, i64 %t7093, i64 %t7094, i64 %t7095, ptr %t7087)
  ret i64 %t7104
else1547:
  call void @rt_check_callable(i64 %a1)
  %t7105 = and i64 %a1, -8
  %t7106 = inttoptr i64 %t7105 to ptr
  %t7107 = load i64, ptr %t7106
  %t7108 = inttoptr i64 %t7107 to ptr
  %t7109 = musttail call fastcc i64 %t7108(i64 %a1, i64 1, i64 %t7074, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7109
}

define fastcc i64 @"scheme.base:code_1259"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7114 = icmp eq i64 %argc, 3
  br i1 %t7114, label %argok1549, label %arityerr1548
arityerr1548:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.428)
  unreachable
argok1549:
  %t7115 = and i64 %self, -8
  %t7116 = inttoptr i64 %t7115 to ptr
  %t7117 = getelementptr i64, ptr %t7116, i64 1
  %t7118 = load i64, ptr %t7117
  %t7119 = or i64 %t7118, %a0
  %t7120 = and i64 %t7119, 7
  %t7121 = icmp eq i64 %t7120, 0
  br i1 %t7121, label %fixfast1550, label %fixslow1551
fixfast1550:
  %t7122 = icmp slt i64 %t7118, %a0
  %t7123 = select i1 %t7122, i64 257, i64 1
  br label %fixmerge1552
fixslow1551:
  %t7124 = call i64 @rt_lt(i64 %t7118, i64 %a0)
  br label %fixmerge1552
fixmerge1552:
  %t7125 = phi i64 [ %t7123, %fixfast1550 ], [ %t7124, %fixslow1551 ]
  %t7126 = icmp ne i64 %t7125, 1
  br i1 %t7126, label %then1553, label %else1554
then1553:
  br label %merge1555
else1554:
  %t7127 = or i64 %a0, %t7118
  %t7128 = and i64 %t7127, 7
  %t7129 = icmp eq i64 %t7128, 0
  br i1 %t7129, label %fixfast1556, label %fixslow1557
fixfast1556:
  %t7130 = icmp eq i64 %a0, %t7118
  %t7131 = select i1 %t7130, i64 257, i64 1
  br label %fixmerge1558
fixslow1557:
  %t7132 = call i64 @rt_num_eq(i64 %a0, i64 %t7118)
  br label %fixmerge1558
fixmerge1558:
  %t7133 = phi i64 [ %t7131, %fixfast1556 ], [ %t7132, %fixslow1557 ]
  br label %merge1555
merge1555:
  %t7134 = phi i64 [ 257, %then1553 ], [ %t7133, %fixmerge1558 ]
  %t7135 = icmp ne i64 %t7134, 1
  br i1 %t7135, label %then1559, label %else1560
then1559:
  %t7136 = and i64 %self, -8
  %t7137 = inttoptr i64 %t7136 to ptr
  %t7138 = getelementptr i64, ptr %t7137, i64 2
  %t7139 = load i64, ptr %t7138
  %t7140 = call i64 @rt_make_string(ptr @.str.lit.429, i64 1)
  %t7141 = call i64 @rt_string_append(i64 %t7139, i64 %t7140)
  %t7142 = load i64, ptr @"scheme.base:number->string"
  call void @rt_check_callable(i64 %t7142)
  %t7143 = and i64 %t7142, -8
  %t7144 = inttoptr i64 %t7143 to ptr
  %t7145 = load i64, ptr %t7144
  %t7146 = inttoptr i64 %t7145 to ptr
  %t7147 = call fastcc i64%t7146(i64 %t7142, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7148 = call i64 @rt_string_append(i64 %t7141, i64 %t7147)
  %t7149 = call i64 @rt_make_string(ptr @.str.lit.430, i64 1)
  %t7150 = call i64 @rt_string_append(i64 %t7148, i64 %t7149)
  %t7151 = and i64 %self, -8
  %t7152 = inttoptr i64 %t7151 to ptr
  %t7153 = getelementptr i64, ptr %t7152, i64 1
  %t7154 = load i64, ptr %t7153
  %t7155 = or i64 %t7154, %a2
  %t7156 = and i64 %t7155, 7
  %t7157 = icmp eq i64 %t7156, 0
  br i1 %t7157, label %fixfast1561, label %fixslow1562
fixfast1561:
  %t7158 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t7154, i64 %a2)
  %t7159 = extractvalue {i64, i1} %t7158, 0
  %t7160 = extractvalue {i64, i1} %t7158, 1
  br i1 %t7160, label %fixslow1562, label %fixmerge1563
fixslow1562:
  %t7161 = call i64 @rt_sub(i64 %t7154, i64 %a2)
  br label %fixmerge1563
fixmerge1563:
  %t7162 = phi i64 [ %t7159, %fixfast1561 ], [ %t7161, %fixslow1562 ]
  %t7163 = or i64 %t7162, 8
  %t7164 = and i64 %t7163, 7
  %t7165 = icmp eq i64 %t7164, 0
  br i1 %t7165, label %fixfast1564, label %fixslow1565
fixfast1564:
  %t7166 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7162, i64 8)
  %t7167 = extractvalue {i64, i1} %t7166, 0
  %t7168 = extractvalue {i64, i1} %t7166, 1
  br i1 %t7168, label %fixslow1565, label %fixmerge1566
fixslow1565:
  %t7169 = call i64 @rt_add(i64 %t7162, i64 8)
  br label %fixmerge1566
fixmerge1566:
  %t7170 = phi i64 [ %t7167, %fixfast1564 ], [ %t7169, %fixslow1565 ]
  %t7171 = load i64, ptr @"scheme.base:number->string"
  call void @rt_check_callable(i64 %t7171)
  %t7172 = and i64 %t7171, -8
  %t7173 = inttoptr i64 %t7172 to ptr
  %t7174 = load i64, ptr %t7173
  %t7175 = inttoptr i64 %t7174 to ptr
  %t7176 = call fastcc i64%t7175(i64 %t7171, i64 1, i64 %t7170, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7177 = call i64 @rt_string_append(i64 %t7150, i64 %t7176)
  %t7178 = call i64 @rt_make_string(ptr @.str.lit.431, i64 8)
  %t7179 = call i64 @rt_string_append(i64 %t7177, i64 %t7178)
  ret i64 %t7179
else1560:
  %t7180 = and i64 %self, -8
  %t7181 = inttoptr i64 %t7180 to ptr
  %t7182 = getelementptr i64, ptr %t7181, i64 3
  %t7183 = load i64, ptr %t7182
  %t7184 = call i64 @rt_string_ref(i64 %t7183, i64 %a0)
  %t7185 = load i64, ptr @"scheme.base:char=?"
  call void @rt_check_callable(i64 %t7185)
  %t7186 = and i64 %t7185, -8
  %t7187 = inttoptr i64 %t7186 to ptr
  %t7188 = load i64, ptr %t7187
  %t7189 = inttoptr i64 %t7188 to ptr
  %t7190 = call fastcc i64%t7189(i64 %t7185, i64 2, i64 %t7184, i64 2569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7191 = icmp ne i64 %t7190, 1
  br i1 %t7191, label %then1567, label %else1568
then1567:
  %t7192 = or i64 %a0, 8
  %t7193 = and i64 %t7192, 7
  %t7194 = icmp eq i64 %t7193, 0
  br i1 %t7194, label %fixfast1569, label %fixslow1570
fixfast1569:
  %t7195 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7196 = extractvalue {i64, i1} %t7195, 0
  %t7197 = extractvalue {i64, i1} %t7195, 1
  br i1 %t7197, label %fixslow1570, label %fixmerge1571
fixslow1570:
  %t7198 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1571
fixmerge1571:
  %t7199 = phi i64 [ %t7196, %fixfast1569 ], [ %t7198, %fixslow1570 ]
  %t7200 = or i64 %a1, 8
  %t7201 = and i64 %t7200, 7
  %t7202 = icmp eq i64 %t7201, 0
  br i1 %t7202, label %fixfast1572, label %fixslow1573
fixfast1572:
  %t7203 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t7204 = extractvalue {i64, i1} %t7203, 0
  %t7205 = extractvalue {i64, i1} %t7203, 1
  br i1 %t7205, label %fixslow1573, label %fixmerge1574
fixslow1573:
  %t7206 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge1574
fixmerge1574:
  %t7207 = phi i64 [ %t7204, %fixfast1572 ], [ %t7206, %fixslow1573 ]
  %t7208 = or i64 %a0, 8
  %t7209 = and i64 %t7208, 7
  %t7210 = icmp eq i64 %t7209, 0
  br i1 %t7210, label %fixfast1575, label %fixslow1576
fixfast1575:
  %t7211 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7212 = extractvalue {i64, i1} %t7211, 0
  %t7213 = extractvalue {i64, i1} %t7211, 1
  br i1 %t7213, label %fixslow1576, label %fixmerge1577
fixslow1576:
  %t7214 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1577
fixmerge1577:
  %t7215 = phi i64 [ %t7212, %fixfast1575 ], [ %t7214, %fixslow1576 ]
  %t7216 = musttail call fastcc i64 @"scheme.base:code_1259"(i64 %self, i64 3, i64 %t7199, i64 %t7207, i64 %t7215, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7216
else1568:
  %t7217 = or i64 %a0, 8
  %t7218 = and i64 %t7217, 7
  %t7219 = icmp eq i64 %t7218, 0
  br i1 %t7219, label %fixfast1578, label %fixslow1579
fixfast1578:
  %t7220 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7221 = extractvalue {i64, i1} %t7220, 0
  %t7222 = extractvalue {i64, i1} %t7220, 1
  br i1 %t7222, label %fixslow1579, label %fixmerge1580
fixslow1579:
  %t7223 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1580
fixmerge1580:
  %t7224 = phi i64 [ %t7221, %fixfast1578 ], [ %t7223, %fixslow1579 ]
  %t7225 = musttail call fastcc i64 @"scheme.base:code_1259"(i64 %self, i64 3, i64 %t7224, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7225
}

define fastcc i64 @"scheme.base:code:rd-report"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7226 = icmp eq i64 %argc, 4
  br i1 %t7226, label %argok1582, label %arityerr1581
arityerr1581:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.433)
  unreachable
argok1582:
  %t7227 = call i64 @rt_car(i64 %a2)
  %t7228 = call i64 @rt_cdr(i64 %a2)
  %t7229 = load i64, ptr @"emit.internal:rd-fail-pos"
  %t7230 = call fastcc i64 @"emit.internal:code:rd-fail-pos"(i64 %t7229, i64 1, i64 %t7228, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7231 = call i64 @rt_intern(ptr @.str.sym.434)
  %t7232 = call i64 @rt_eq_p(i64 %t7227, i64 %t7231)
  %t7233 = icmp ne i64 %t7232, 1
  br i1 %t7233, label %then1583, label %else1584
then1583:
  %t7234 = call i64 @rt_make_string(ptr @.str.lit.435, i64 29)
  %t7235 = call i64 @rt_make_string(ptr @.str.lit.436, i64 16)
  %t7236 = call i64 @rt_cons(i64 %t7234, i64 %t7235)
  br label %merge1585
else1584:
  %t7237 = call i64 @rt_intern(ptr @.str.sym.437)
  %t7238 = call i64 @rt_eq_p(i64 %t7227, i64 %t7237)
  %t7239 = icmp ne i64 %t7238, 1
  br i1 %t7239, label %then1586, label %else1587
then1586:
  %t7240 = call i64 @rt_make_string(ptr @.str.lit.438, i64 25)
  %t7241 = call i64 @rt_make_string(ptr @.str.lit.439, i64 16)
  %t7242 = call i64 @rt_cons(i64 %t7240, i64 %t7241)
  br label %merge1588
else1587:
  %t7243 = call i64 @rt_intern(ptr @.str.sym.440)
  %t7244 = call i64 @rt_eq_p(i64 %t7227, i64 %t7243)
  %t7245 = icmp ne i64 %t7244, 1
  br i1 %t7245, label %then1589, label %else1590
then1589:
  %t7246 = call i64 @rt_make_string(ptr @.str.lit.441, i64 13)
  %t7247 = call i64 @rt_string_ref(i64 %a0, i64 %t7230)
  %t7248 = call i64 @rt_char_to_integer(i64 %t7247)
  %t7249 = or i64 %t7248, 728
  %t7250 = and i64 %t7249, 7
  %t7251 = icmp eq i64 %t7250, 0
  br i1 %t7251, label %fixfast1592, label %fixslow1593
fixfast1592:
  %t7252 = icmp eq i64 %t7248, 728
  %t7253 = select i1 %t7252, i64 257, i64 1
  br label %fixmerge1594
fixslow1593:
  %t7254 = call i64 @rt_num_eq(i64 %t7248, i64 728)
  br label %fixmerge1594
fixmerge1594:
  %t7255 = phi i64 [ %t7253, %fixfast1592 ], [ %t7254, %fixslow1593 ]
  %t7256 = icmp ne i64 %t7255, 1
  br i1 %t7256, label %then1595, label %else1596
then1595:
  %t7257 = call i64 @rt_make_string(ptr @.str.lit.442, i64 6)
  br label %merge1597
else1596:
  %t7258 = or i64 %t7248, 280
  %t7259 = and i64 %t7258, 7
  %t7260 = icmp eq i64 %t7259, 0
  br i1 %t7260, label %fixfast1598, label %fixslow1599
fixfast1598:
  %t7261 = icmp eq i64 %t7248, 280
  %t7262 = select i1 %t7261, i64 257, i64 1
  br label %fixmerge1600
fixslow1599:
  %t7263 = call i64 @rt_num_eq(i64 %t7248, i64 280)
  br label %fixmerge1600
fixmerge1600:
  %t7264 = phi i64 [ %t7262, %fixfast1598 ], [ %t7263, %fixslow1599 ]
  %t7265 = icmp ne i64 %t7264, 1
  br i1 %t7265, label %then1601, label %else1602
then1601:
  %t7266 = or i64 %t7230, 8
  %t7267 = and i64 %t7266, 7
  %t7268 = icmp eq i64 %t7267, 0
  br i1 %t7268, label %fixfast1604, label %fixslow1605
fixfast1604:
  %t7269 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7230, i64 8)
  %t7270 = extractvalue {i64, i1} %t7269, 0
  %t7271 = extractvalue {i64, i1} %t7269, 1
  br i1 %t7271, label %fixslow1605, label %fixmerge1606
fixslow1605:
  %t7272 = call i64 @rt_add(i64 %t7230, i64 8)
  br label %fixmerge1606
fixmerge1606:
  %t7273 = phi i64 [ %t7270, %fixfast1604 ], [ %t7272, %fixslow1605 ]
  %t7274 = or i64 %t7273, %a1
  %t7275 = and i64 %t7274, 7
  %t7276 = icmp eq i64 %t7275, 0
  br i1 %t7276, label %fixfast1607, label %fixslow1608
fixfast1607:
  %t7277 = icmp slt i64 %t7273, %a1
  %t7278 = select i1 %t7277, i64 257, i64 1
  br label %fixmerge1609
fixslow1608:
  %t7279 = call i64 @rt_lt(i64 %t7273, i64 %a1)
  br label %fixmerge1609
fixmerge1609:
  %t7280 = phi i64 [ %t7278, %fixfast1607 ], [ %t7279, %fixslow1608 ]
  %t7281 = icmp ne i64 %t7280, 1
  br i1 %t7281, label %then1610, label %else1611
then1610:
  %t7282 = or i64 %t7230, 8
  %t7283 = and i64 %t7282, 7
  %t7284 = icmp eq i64 %t7283, 0
  br i1 %t7284, label %fixfast1613, label %fixslow1614
fixfast1613:
  %t7285 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7230, i64 8)
  %t7286 = extractvalue {i64, i1} %t7285, 0
  %t7287 = extractvalue {i64, i1} %t7285, 1
  br i1 %t7287, label %fixslow1614, label %fixmerge1615
fixslow1614:
  %t7288 = call i64 @rt_add(i64 %t7230, i64 8)
  br label %fixmerge1615
fixmerge1615:
  %t7289 = phi i64 [ %t7286, %fixfast1613 ], [ %t7288, %fixslow1614 ]
  %t7290 = call i64 @rt_string_ref(i64 %a0, i64 %t7289)
  %t7291 = call i64 @rt_char_to_integer(i64 %t7290)
  %t7292 = or i64 %t7291, 936
  %t7293 = and i64 %t7292, 7
  %t7294 = icmp eq i64 %t7293, 0
  br i1 %t7294, label %fixfast1616, label %fixslow1617
fixfast1616:
  %t7295 = icmp eq i64 %t7291, 936
  %t7296 = select i1 %t7295, i64 257, i64 1
  br label %fixmerge1618
fixslow1617:
  %t7297 = call i64 @rt_num_eq(i64 %t7291, i64 936)
  br label %fixmerge1618
fixmerge1618:
  %t7298 = phi i64 [ %t7296, %fixfast1616 ], [ %t7297, %fixslow1617 ]
  br label %merge1612
else1611:
  br label %merge1612
merge1612:
  %t7299 = phi i64 [ %t7298, %fixmerge1618 ], [ 1, %else1611 ]
  br label %merge1603
else1602:
  br label %merge1603
merge1603:
  %t7300 = phi i64 [ %t7299, %merge1612 ], [ 1, %else1602 ]
  %t7301 = icmp ne i64 %t7300, 1
  br i1 %t7301, label %then1619, label %else1620
then1619:
  %t7302 = call i64 @rt_make_string(ptr @.str.lit.443, i64 15)
  br label %merge1621
else1620:
  %t7303 = or i64 %t7248, 280
  %t7304 = and i64 %t7303, 7
  %t7305 = icmp eq i64 %t7304, 0
  br i1 %t7305, label %fixfast1622, label %fixslow1623
fixfast1622:
  %t7306 = icmp eq i64 %t7248, 280
  %t7307 = select i1 %t7306, i64 257, i64 1
  br label %fixmerge1624
fixslow1623:
  %t7308 = call i64 @rt_num_eq(i64 %t7248, i64 280)
  br label %fixmerge1624
fixmerge1624:
  %t7309 = phi i64 [ %t7307, %fixfast1622 ], [ %t7308, %fixslow1623 ]
  %t7310 = icmp ne i64 %t7309, 1
  br i1 %t7310, label %then1625, label %else1626
then1625:
  %t7311 = call i64 @rt_make_string(ptr @.str.lit.444, i64 9)
  br label %merge1627
else1626:
  %t7312 = call i64 @rt_make_string(ptr @.str.lit.445, i64 6)
  br label %merge1627
merge1627:
  %t7313 = phi i64 [ %t7311, %then1625 ], [ %t7312, %else1626 ]
  br label %merge1621
merge1621:
  %t7314 = phi i64 [ %t7302, %then1619 ], [ %t7313, %merge1627 ]
  br label %merge1597
merge1597:
  %t7315 = phi i64 [ %t7257, %then1595 ], [ %t7314, %merge1621 ]
  %t7316 = call i64 @rt_string_append(i64 %t7246, i64 %t7315)
  %t7317 = call i64 @rt_make_string(ptr @.str.lit.446, i64 16)
  %t7318 = call i64 @rt_cons(i64 %t7316, i64 %t7317)
  br label %merge1591
else1590:
  %t7319 = call i64 @rt_intern(ptr @.str.sym.447)
  %t7320 = call i64 @rt_eq_p(i64 %t7227, i64 %t7319)
  %t7321 = icmp ne i64 %t7320, 1
  br i1 %t7321, label %then1628, label %else1629
then1628:
  %t7322 = call i64 @rt_make_string(ptr @.str.lit.448, i64 21)
  %t7323 = call i64 @rt_make_string(ptr @.str.lit.449, i64 16)
  %t7324 = call i64 @rt_cons(i64 %t7322, i64 %t7323)
  br label %merge1630
else1629:
  %t7325 = call i64 @rt_intern(ptr @.str.sym.450)
  %t7326 = call i64 @rt_eq_p(i64 %t7227, i64 %t7325)
  %t7327 = icmp ne i64 %t7326, 1
  br i1 %t7327, label %then1631, label %else1632
then1631:
  %t7328 = call i64 @rt_make_string(ptr @.str.lit.451, i64 22)
  %t7329 = call i64 @rt_cons(i64 %t7328, i64 1)
  br label %merge1633
else1632:
  %t7330 = call i64 @rt_intern(ptr @.str.sym.452)
  %t7331 = call i64 @rt_eq_p(i64 %t7227, i64 %t7330)
  %t7332 = icmp ne i64 %t7331, 1
  br i1 %t7332, label %then1634, label %else1635
then1634:
  %t7333 = call i64 @rt_make_string(ptr @.str.lit.453, i64 44)
  %t7334 = call i64 @rt_cons(i64 %t7333, i64 1)
  br label %merge1636
else1635:
  %t7335 = call i64 @rt_intern(ptr @.str.sym.454)
  %t7336 = call i64 @rt_eq_p(i64 %t7227, i64 %t7335)
  %t7337 = icmp ne i64 %t7336, 1
  br i1 %t7337, label %then1637, label %else1638
then1637:
  %t7338 = call i64 @rt_make_string(ptr @.str.lit.455, i64 21)
  %t7339 = call i64 @rt_cons(i64 %t7338, i64 1)
  br label %merge1639
else1638:
  %t7340 = call i64 @rt_intern(ptr @.str.sym.456)
  %t7341 = call i64 @rt_eq_p(i64 %t7227, i64 %t7340)
  %t7342 = icmp ne i64 %t7341, 1
  br i1 %t7342, label %then1640, label %else1641
then1640:
  %t7343 = call i64 @rt_make_string(ptr @.str.lit.457, i64 47)
  %t7344 = call i64 @rt_cons(i64 %t7343, i64 1)
  br label %merge1642
else1641:
  %t7345 = call i64 @rt_intern(ptr @.str.sym.458)
  %t7346 = call i64 @rt_eq_p(i64 %t7227, i64 %t7345)
  %t7347 = icmp ne i64 %t7346, 1
  br i1 %t7347, label %then1643, label %else1644
then1643:
  %t7348 = call i64 @rt_make_string(ptr @.str.lit.459, i64 55)
  %t7349 = call i64 @rt_cons(i64 %t7348, i64 1)
  br label %merge1645
else1644:
  %t7350 = call i64 @rt_intern(ptr @.str.sym.460)
  %t7351 = call i64 @rt_eq_p(i64 %t7227, i64 %t7350)
  %t7352 = icmp ne i64 %t7351, 1
  br i1 %t7352, label %then1646, label %else1647
then1646:
  %t7353 = call i64 @rt_make_string(ptr @.str.lit.461, i64 21)
  %t7354 = call i64 @rt_cons(i64 %t7353, i64 1)
  br label %merge1648
else1647:
  %t7355 = call i64 @rt_intern(ptr @.str.sym.462)
  %t7356 = call i64 @rt_eq_p(i64 %t7227, i64 %t7355)
  %t7357 = icmp ne i64 %t7356, 1
  br i1 %t7357, label %then1649, label %else1650
then1649:
  %t7358 = call i64 @rt_make_string(ptr @.str.lit.463, i64 39)
  %t7359 = call i64 @rt_make_string(ptr @.str.lit.464, i64 10)
  %t7360 = call i64 @rt_cons(i64 %t7358, i64 %t7359)
  br label %merge1651
else1650:
  %t7361 = call i64 @rt_intern(ptr @.str.sym.465)
  %t7362 = call i64 @rt_eq_p(i64 %t7227, i64 %t7361)
  %t7363 = icmp ne i64 %t7362, 1
  br i1 %t7363, label %then1652, label %else1653
then1652:
  %t7364 = call i64 @rt_make_string(ptr @.str.lit.466, i64 13)
  %t7365 = call i64 @rt_make_string(ptr @.str.lit.467, i64 10)
  %t7366 = call i64 @rt_cons(i64 %t7364, i64 %t7365)
  br label %merge1654
else1653:
  %t7367 = call i64 @rt_intern(ptr @.str.sym.468)
  %t7368 = call i64 @rt_eq_p(i64 %t7227, i64 %t7367)
  %t7369 = icmp ne i64 %t7368, 1
  br i1 %t7369, label %then1655, label %else1656
then1655:
  %t7370 = call i64 @rt_make_string(ptr @.str.lit.469, i64 56)
  %t7371 = call i64 @rt_make_string(ptr @.str.lit.470, i64 38)
  %t7372 = call i64 @rt_string_append(i64 %t7370, i64 %t7371)
  %t7373 = call i64 @rt_cons(i64 %t7372, i64 1)
  br label %merge1657
else1656:
  %t7374 = call i64 @rt_make_string(ptr @.str.lit.471, i64 19)
  %t7375 = call i64 @rt_cons(i64 %t7374, i64 1)
  br label %merge1657
merge1657:
  %t7376 = phi i64 [ %t7373, %then1655 ], [ %t7375, %else1656 ]
  br label %merge1654
merge1654:
  %t7377 = phi i64 [ %t7366, %then1652 ], [ %t7376, %merge1657 ]
  br label %merge1651
merge1651:
  %t7378 = phi i64 [ %t7360, %then1649 ], [ %t7377, %merge1654 ]
  br label %merge1648
merge1648:
  %t7379 = phi i64 [ %t7354, %then1646 ], [ %t7378, %merge1651 ]
  br label %merge1645
merge1645:
  %t7380 = phi i64 [ %t7349, %then1643 ], [ %t7379, %merge1648 ]
  br label %merge1642
merge1642:
  %t7381 = phi i64 [ %t7344, %then1640 ], [ %t7380, %merge1645 ]
  br label %merge1639
merge1639:
  %t7382 = phi i64 [ %t7339, %then1637 ], [ %t7381, %merge1642 ]
  br label %merge1636
merge1636:
  %t7383 = phi i64 [ %t7334, %then1634 ], [ %t7382, %merge1639 ]
  br label %merge1633
merge1633:
  %t7384 = phi i64 [ %t7329, %then1631 ], [ %t7383, %merge1636 ]
  br label %merge1630
merge1630:
  %t7385 = phi i64 [ %t7324, %then1628 ], [ %t7384, %merge1633 ]
  br label %merge1591
merge1591:
  %t7386 = phi i64 [ %t7318, %merge1597 ], [ %t7385, %merge1630 ]
  br label %merge1588
merge1588:
  %t7387 = phi i64 [ %t7242, %then1586 ], [ %t7386, %merge1591 ]
  br label %merge1585
merge1585:
  %t7388 = phi i64 [ %t7236, %then1583 ], [ %t7387, %merge1588 ]
  %t7389 = call i64 @rt_car(i64 %t7388)
  %t7390 = call i64 @rt_cdr(i64 %t7388)
  %t7391 = icmp ne i64 %a3, 1
  br i1 %t7391, label %then1658, label %else1659
then1658:
  %t7392 = call ptr @rt_alloc_words(i64 5)
  %t7393 = ptrtoint ptr %t7392 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1259" to i64), ptr %t7392
  %t7394 = or i64 %t7393, 4
  %t7395 = getelementptr i64, ptr %t7392, i64 1
  store i64 %t7230, ptr %t7395
  %t7396 = getelementptr i64, ptr %t7392, i64 2
  store i64 %a3, ptr %t7396
  %t7397 = getelementptr i64, ptr %t7392, i64 3
  store i64 %a0, ptr %t7397
  %t7398 = getelementptr i64, ptr %t7392, i64 4
  store i64 %t7394, ptr %t7398
  %t7399 = call fastcc i64 @"scheme.base:code_1259"(i64 %t7394, i64 3, i64 0, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7400 = icmp ne i64 %t7390, 1
  br i1 %t7400, label %then1660, label %else1661
then1660:
  %t7401 = call i64 @rt_string_append(i64 %t7399, i64 %t7389)
  %t7402 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7402)
  %t7403 = and i64 %t7402, -8
  %t7404 = inttoptr i64 %t7403 to ptr
  %t7405 = load i64, ptr %t7404
  %t7406 = inttoptr i64 %t7405 to ptr
  %t7407 = musttail call fastcc i64 %t7406(i64 %t7402, i64 1, i64 %t7401, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7407
else1661:
  %t7408 = call i64 @rt_string_append(i64 %t7399, i64 %t7389)
  %t7409 = load i64, ptr @"emit.internal:rd-token-at"
  %t7410 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t7409, i64 3, i64 %a0, i64 %a1, i64 %t7230, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7411 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7411)
  %t7412 = and i64 %t7411, -8
  %t7413 = inttoptr i64 %t7412 to ptr
  %t7414 = load i64, ptr %t7413
  %t7415 = inttoptr i64 %t7414 to ptr
  %t7416 = musttail call fastcc i64 %t7415(i64 %t7411, i64 2, i64 %t7408, i64 %t7410, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7416
else1659:
  %t7417 = icmp ne i64 %t7390, 1
  br i1 %t7417, label %then1662, label %else1663
then1662:
  %t7418 = call i64 @rt_intern(ptr @.str.sym.198)
  %t7419 = call i64 @rt_string_append(i64 %t7389, i64 %t7390)
  %t7420 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7420)
  %t7421 = and i64 %t7420, -8
  %t7422 = inttoptr i64 %t7421 to ptr
  %t7423 = load i64, ptr %t7422
  %t7424 = inttoptr i64 %t7423 to ptr
  %t7425 = musttail call fastcc i64 %t7424(i64 %t7420, i64 3, i64 %t7418, i64 %t7419, i64 %t7230, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7425
else1663:
  %t7426 = call i64 @rt_intern(ptr @.str.sym.198)
  %t7427 = load i64, ptr @"emit.internal:rd-token-at"
  %t7428 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t7427, i64 3, i64 %a0, i64 %a1, i64 %t7230, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7429 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t7429)
  %t7430 = and i64 %t7429, -8
  %t7431 = inttoptr i64 %t7430 to ptr
  %t7432 = load i64, ptr %t7431
  %t7433 = inttoptr i64 %t7432 to ptr
  %t7434 = musttail call fastcc i64 %t7433(i64 %t7429, i64 3, i64 %t7426, i64 %t7389, i64 %t7428, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7434
}

define fastcc i64 @"scheme.base:code:port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7439 = icmp eq i64 %argc, 1
  br i1 %t7439, label %argok1665, label %arityerr1664
arityerr1664:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.473)
  unreachable
argok1665:
  %t7440 = load i64, ptr @"emit.internal:%port-rtd"
  %t7441 = call fastcc i64 @"emit.internal:code:%port-rtd"(i64 %t7440, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7442 = call i64 @rt_record_of_type_p(i64 %a0, i64 %t7441)
  ret i64 %t7442
}

define fastcc i64 @"scheme.base:code:input-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7447 = icmp eq i64 %argc, 1
  br i1 %t7447, label %argok1667, label %arityerr1666
arityerr1666:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.475)
  unreachable
argok1667:
  %t7448 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t7448)
  %t7449 = and i64 %t7448, -8
  %t7450 = inttoptr i64 %t7449 to ptr
  %t7451 = load i64, ptr %t7450
  %t7452 = inttoptr i64 %t7451 to ptr
  %t7453 = call fastcc i64%t7452(i64 %t7448, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7454 = icmp ne i64 %t7453, 1
  br i1 %t7454, label %then1668, label %else1669
then1668:
  %t7455 = call i64 @rt_record_ref(i64 %a0, i64 8)
  ret i64 %t7455
else1669:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:output-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7460 = icmp eq i64 %argc, 1
  br i1 %t7460, label %argok1671, label %arityerr1670
arityerr1670:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.477)
  unreachable
argok1671:
  %t7461 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t7461)
  %t7462 = and i64 %t7461, -8
  %t7463 = inttoptr i64 %t7462 to ptr
  %t7464 = load i64, ptr %t7463
  %t7465 = inttoptr i64 %t7464 to ptr
  %t7466 = call fastcc i64%t7465(i64 %t7461, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7467 = icmp ne i64 %t7466, 1
  br i1 %t7467, label %then1672, label %else1673
then1672:
  %t7468 = call i64 @rt_record_ref(i64 %a0, i64 8)
  %t7469 = call i64 @rt_not(i64 %t7468)
  ret i64 %t7469
else1673:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:textual-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7474 = icmp eq i64 %argc, 1
  br i1 %t7474, label %argok1675, label %arityerr1674
arityerr1674:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.479)
  unreachable
argok1675:
  %t7475 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t7475)
  %t7476 = and i64 %t7475, -8
  %t7477 = inttoptr i64 %t7476 to ptr
  %t7478 = load i64, ptr %t7477
  %t7479 = inttoptr i64 %t7478 to ptr
  %t7480 = call fastcc i64%t7479(i64 %t7475, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7481 = icmp ne i64 %t7480, 1
  br i1 %t7481, label %then1676, label %else1677
then1676:
  %t7482 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t7483 = call i64 @rt_not(i64 %t7482)
  ret i64 %t7483
else1677:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:binary-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7488 = icmp eq i64 %argc, 1
  br i1 %t7488, label %argok1679, label %arityerr1678
arityerr1678:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.481)
  unreachable
argok1679:
  %t7489 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t7489)
  %t7490 = and i64 %t7489, -8
  %t7491 = inttoptr i64 %t7490 to ptr
  %t7492 = load i64, ptr %t7491
  %t7493 = inttoptr i64 %t7492 to ptr
  %t7494 = call fastcc i64%t7493(i64 %t7489, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7495 = icmp ne i64 %t7494, 1
  br i1 %t7495, label %then1680, label %else1681
then1680:
  %t7496 = call i64 @rt_record_ref(i64 %a0, i64 56)
  ret i64 %t7496
else1681:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:input-port-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7501 = icmp eq i64 %argc, 1
  br i1 %t7501, label %argok1683, label %arityerr1682
arityerr1682:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.483)
  unreachable
argok1683:
  %t7502 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t7502)
  %t7503 = and i64 %t7502, -8
  %t7504 = inttoptr i64 %t7503 to ptr
  %t7505 = load i64, ptr %t7504
  %t7506 = inttoptr i64 %t7505 to ptr
  %t7507 = call fastcc i64%t7506(i64 %t7502, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7508 = icmp ne i64 %t7507, 1
  br i1 %t7508, label %then1684, label %else1685
then1684:
  %t7509 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t7510 = call i64 @rt_not(i64 %t7509)
  ret i64 %t7510
else1685:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:output-port-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7515 = icmp eq i64 %argc, 1
  br i1 %t7515, label %argok1687, label %arityerr1686
arityerr1686:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.485)
  unreachable
argok1687:
  %t7516 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t7516)
  %t7517 = and i64 %t7516, -8
  %t7518 = inttoptr i64 %t7517 to ptr
  %t7519 = load i64, ptr %t7518
  %t7520 = inttoptr i64 %t7519 to ptr
  %t7521 = call fastcc i64%t7520(i64 %t7516, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7522 = icmp ne i64 %t7521, 1
  br i1 %t7522, label %then1688, label %else1689
then1688:
  %t7523 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t7524 = call i64 @rt_not(i64 %t7523)
  ret i64 %t7524
else1689:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:%check-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7529 = icmp eq i64 %argc, 2
  br i1 %t7529, label %argok1691, label %arityerr1690
arityerr1690:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.487)
  unreachable
argok1691:
  %t7530 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t7530)
  %t7531 = and i64 %t7530, -8
  %t7532 = inttoptr i64 %t7531 to ptr
  %t7533 = load i64, ptr %t7532
  %t7534 = inttoptr i64 %t7533 to ptr
  %t7535 = call fastcc i64%t7534(i64 %t7530, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7536 = call i64 @rt_not(i64 %t7535)
  %t7537 = icmp ne i64 %t7536, 1
  br i1 %t7537, label %then1692, label %else1693
then1692:
  %t7538 = call i64 @rt_make_string(ptr @.str.lit.488, i64 17)
  %t7539 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7539)
  %t7540 = and i64 %t7539, -8
  %t7541 = inttoptr i64 %t7540 to ptr
  %t7542 = load i64, ptr %t7541
  %t7543 = inttoptr i64 %t7542 to ptr
  %t7544 = musttail call fastcc i64 %t7543(i64 %t7539, i64 3, i64 %a1, i64 %t7538, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7544
else1693:
  %t7545 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t7546 = icmp ne i64 %t7545, 1
  br i1 %t7546, label %then1694, label %else1695
then1694:
  %t7547 = call i64 @rt_make_string(ptr @.str.lit.489, i64 14)
  %t7548 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7548)
  %t7549 = and i64 %t7548, -8
  %t7550 = inttoptr i64 %t7549 to ptr
  %t7551 = load i64, ptr %t7550
  %t7552 = inttoptr i64 %t7551 to ptr
  %t7553 = musttail call fastcc i64 %t7552(i64 %t7548, i64 3, i64 %a1, i64 %t7547, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7553
else1695:
  %t7554 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t7555 = icmp ne i64 %t7554, 1
  br i1 %t7555, label %then1696, label %else1697
then1696:
  %t7556 = call i64 @rt_make_string(ptr @.str.lit.490, i64 44)
  %t7557 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7557)
  %t7558 = and i64 %t7557, -8
  %t7559 = inttoptr i64 %t7558 to ptr
  %t7560 = load i64, ptr %t7559
  %t7561 = inttoptr i64 %t7560 to ptr
  %t7562 = musttail call fastcc i64 %t7561(i64 %t7557, i64 3, i64 %a1, i64 %t7556, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7562
else1697:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:%input-port-arg"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7567 = icmp eq i64 %argc, 2
  br i1 %t7567, label %argok1699, label %arityerr1698
arityerr1698:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.492)
  unreachable
argok1699:
  %t7568 = call i64 @rt_null_p(i64 %a0)
  %t7569 = icmp ne i64 %t7568, 1
  br i1 %t7569, label %then1700, label %else1701
then1700:
  %t7570 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t7570)
  %t7571 = and i64 %t7570, -8
  %t7572 = inttoptr i64 %t7571 to ptr
  %t7573 = load i64, ptr %t7572
  %t7574 = inttoptr i64 %t7573 to ptr
  %t7575 = call fastcc i64%t7574(i64 %t7570, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7576 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t7576)
  %t7577 = and i64 %t7576, -8
  %t7578 = inttoptr i64 %t7577 to ptr
  %t7579 = load i64, ptr %t7578
  %t7580 = inttoptr i64 %t7579 to ptr
  %t7581 = musttail call fastcc i64 %t7580(i64 %t7576, i64 2, i64 %t7575, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7581
else1701:
  %t7582 = call i64 @rt_cdr(i64 %a0)
  %t7583 = call i64 @rt_null_p(i64 %t7582)
  %t7584 = icmp ne i64 %t7583, 1
  br i1 %t7584, label %then1702, label %else1703
then1702:
  %t7585 = call i64 @rt_car(i64 %a0)
  %t7586 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t7586)
  %t7587 = and i64 %t7586, -8
  %t7588 = inttoptr i64 %t7587 to ptr
  %t7589 = load i64, ptr %t7588
  %t7590 = inttoptr i64 %t7589 to ptr
  %t7591 = musttail call fastcc i64 %t7590(i64 %t7586, i64 2, i64 %t7585, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7591
else1703:
  %t7592 = call i64 @rt_make_string(ptr @.str.lit.493, i64 18)
  %t7593 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7593)
  %t7594 = and i64 %t7593, -8
  %t7595 = inttoptr i64 %t7594 to ptr
  %t7596 = load i64, ptr %t7595
  %t7597 = inttoptr i64 %t7596 to ptr
  %t7598 = musttail call fastcc i64 %t7597(i64 %t7593, i64 3, i64 %a1, i64 %t7592, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7598
}

define fastcc i64 @"scheme.base:code:%check-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7603 = icmp eq i64 %argc, 2
  br i1 %t7603, label %argok1705, label %arityerr1704
arityerr1704:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.495)
  unreachable
argok1705:
  %t7604 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t7604)
  %t7605 = and i64 %t7604, -8
  %t7606 = inttoptr i64 %t7605 to ptr
  %t7607 = load i64, ptr %t7606
  %t7608 = inttoptr i64 %t7607 to ptr
  %t7609 = call fastcc i64%t7608(i64 %t7604, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7610 = call i64 @rt_not(i64 %t7609)
  %t7611 = icmp ne i64 %t7610, 1
  br i1 %t7611, label %then1706, label %else1707
then1706:
  %t7612 = call i64 @rt_make_string(ptr @.str.lit.496, i64 18)
  %t7613 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7613)
  %t7614 = and i64 %t7613, -8
  %t7615 = inttoptr i64 %t7614 to ptr
  %t7616 = load i64, ptr %t7615
  %t7617 = inttoptr i64 %t7616 to ptr
  %t7618 = musttail call fastcc i64 %t7617(i64 %t7613, i64 3, i64 %a1, i64 %t7612, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7618
else1707:
  %t7619 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t7620 = icmp ne i64 %t7619, 1
  br i1 %t7620, label %then1708, label %else1709
then1708:
  %t7621 = call i64 @rt_make_string(ptr @.str.lit.497, i64 14)
  %t7622 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7622)
  %t7623 = and i64 %t7622, -8
  %t7624 = inttoptr i64 %t7623 to ptr
  %t7625 = load i64, ptr %t7624
  %t7626 = inttoptr i64 %t7625 to ptr
  %t7627 = musttail call fastcc i64 %t7626(i64 %t7622, i64 3, i64 %a1, i64 %t7621, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7627
else1709:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:open-input-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7632 = icmp eq i64 %argc, 1
  br i1 %t7632, label %argok1711, label %arityerr1710
arityerr1710:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.499)
  unreachable
argok1711:
  %t7633 = load i64, ptr @"emit.internal:%make-port"
  %t7634 = musttail call fastcc i64 @"emit.internal:code:%make-port"(i64 %t7633, i64 6, i64 1, i64 257, i64 %a0, i64 0, i64 257, i64 1, i64 0, i64 0, ptr null)
  ret i64 %t7634
}

define fastcc i64 @"scheme.base:code:%port-at-eof?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7639 = icmp eq i64 %argc, 1
  br i1 %t7639, label %argok1713, label %arityerr1712
arityerr1712:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.501)
  unreachable
argok1713:
  %t7640 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t7641 = load i64, ptr @"emit.internal:%port-buf"
  %t7642 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7641, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7643 = call i64 @rt_string_length(i64 %t7642)
  %t7644 = or i64 %t7643, %t7640
  %t7645 = and i64 %t7644, 7
  %t7646 = icmp eq i64 %t7645, 0
  br i1 %t7646, label %fixfast1714, label %fixslow1715
fixfast1714:
  %t7647 = icmp slt i64 %t7643, %t7640
  %t7648 = select i1 %t7647, i64 257, i64 1
  br label %fixmerge1716
fixslow1715:
  %t7649 = call i64 @rt_lt(i64 %t7643, i64 %t7640)
  br label %fixmerge1716
fixmerge1716:
  %t7650 = phi i64 [ %t7648, %fixfast1714 ], [ %t7649, %fixslow1715 ]
  %t7651 = icmp ne i64 %t7650, 1
  br i1 %t7651, label %then1717, label %else1718
then1717:
  ret i64 257
else1718:
  %t7652 = or i64 %t7640, %t7643
  %t7653 = and i64 %t7652, 7
  %t7654 = icmp eq i64 %t7653, 0
  br i1 %t7654, label %fixfast1719, label %fixslow1720
fixfast1719:
  %t7655 = icmp eq i64 %t7640, %t7643
  %t7656 = select i1 %t7655, i64 257, i64 1
  br label %fixmerge1721
fixslow1720:
  %t7657 = call i64 @rt_num_eq(i64 %t7640, i64 %t7643)
  br label %fixmerge1721
fixmerge1721:
  %t7658 = phi i64 [ %t7656, %fixfast1719 ], [ %t7657, %fixslow1720 ]
  ret i64 %t7658
}

define fastcc i64 @"scheme.base:code:read-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7663 = icmp sge i64 %argc, 0
  br i1 %t7663, label %argok1723, label %arityerr1722
arityerr1722:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.503)
  unreachable
argok1723:
  %t7664 = call ptr @rt_alloc_words(i64 8)
  %t7665 = getelementptr i64, ptr %t7664, i64 0
  store i64 %a0, ptr %t7665
  %t7666 = getelementptr i64, ptr %t7664, i64 1
  store i64 %a1, ptr %t7666
  %t7667 = getelementptr i64, ptr %t7664, i64 2
  store i64 %a2, ptr %t7667
  %t7668 = getelementptr i64, ptr %t7664, i64 3
  store i64 %a3, ptr %t7668
  %t7669 = getelementptr i64, ptr %t7664, i64 4
  store i64 %a4, ptr %t7669
  %t7670 = getelementptr i64, ptr %t7664, i64 5
  store i64 %a5, ptr %t7670
  %t7671 = getelementptr i64, ptr %t7664, i64 6
  store i64 %a6, ptr %t7671
  %t7672 = getelementptr i64, ptr %t7664, i64 7
  store i64 %a7, ptr %t7672
  %t7673 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t7664, ptr %overflow)
  %t7674 = call i64 @rt_intern(ptr @.str.sym.504)
  %t7675 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t7675)
  %t7676 = and i64 %t7675, -8
  %t7677 = inttoptr i64 %t7676 to ptr
  %t7678 = load i64, ptr %t7677
  %t7679 = inttoptr i64 %t7678 to ptr
  %t7680 = call fastcc i64%t7679(i64 %t7675, i64 2, i64 %t7673, i64 %t7674, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7681 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7681)
  %t7682 = and i64 %t7681, -8
  %t7683 = inttoptr i64 %t7682 to ptr
  %t7684 = load i64, ptr %t7683
  %t7685 = inttoptr i64 %t7684 to ptr
  %t7686 = call fastcc i64%t7685(i64 %t7681, i64 1, i64 %t7680, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7687 = icmp ne i64 %t7686, 1
  br i1 %t7687, label %then1724, label %else1725
then1724:
  %t7688 = call i64 @rt_eof_object()
  ret i64 %t7688
else1725:
  %t7689 = call i64 @rt_record_ref(i64 %t7680, i64 24)
  %t7690 = or i64 %t7689, 8
  %t7691 = and i64 %t7690, 7
  %t7692 = icmp eq i64 %t7691, 0
  br i1 %t7692, label %fixfast1726, label %fixslow1727
fixfast1726:
  %t7693 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7689, i64 8)
  %t7694 = extractvalue {i64, i1} %t7693, 0
  %t7695 = extractvalue {i64, i1} %t7693, 1
  br i1 %t7695, label %fixslow1727, label %fixmerge1728
fixslow1727:
  %t7696 = call i64 @rt_add(i64 %t7689, i64 8)
  br label %fixmerge1728
fixmerge1728:
  %t7697 = phi i64 [ %t7694, %fixfast1726 ], [ %t7696, %fixslow1727 ]
  %t7698 = call i64 @rt_record_set(i64 %t7680, i64 24, i64 %t7697)
  %t7699 = load i64, ptr @"emit.internal:%port-buf"
  %t7700 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7699, i64 1, i64 %t7680, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7701 = call i64 @rt_string_ref(i64 %t7700, i64 %t7689)
  ret i64 %t7701
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7702 = call i64 @rt_intern(ptr @.str.sym.504)
  %t7703 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t7703)
  %t7704 = and i64 %t7703, -8
  %t7705 = inttoptr i64 %t7704 to ptr
  %t7706 = load i64, ptr %t7705
  %t7707 = inttoptr i64 %t7706 to ptr
  %t7708 = call fastcc i64%t7707(i64 %t7703, i64 2, i64 2, i64 %t7702, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7709 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7709)
  %t7710 = and i64 %t7709, -8
  %t7711 = inttoptr i64 %t7710 to ptr
  %t7712 = load i64, ptr %t7711
  %t7713 = inttoptr i64 %t7712 to ptr
  %t7714 = call fastcc i64%t7713(i64 %t7709, i64 1, i64 %t7708, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7715 = icmp ne i64 %t7714, 1
  br i1 %t7715, label %then1729, label %else1730
then1729:
  %t7716 = call i64 @rt_eof_object()
  ret i64 %t7716
else1730:
  %t7717 = call i64 @rt_record_ref(i64 %t7708, i64 24)
  %t7718 = or i64 %t7717, 8
  %t7719 = and i64 %t7718, 7
  %t7720 = icmp eq i64 %t7719, 0
  br i1 %t7720, label %fixfast1731, label %fixslow1732
fixfast1731:
  %t7721 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7717, i64 8)
  %t7722 = extractvalue {i64, i1} %t7721, 0
  %t7723 = extractvalue {i64, i1} %t7721, 1
  br i1 %t7723, label %fixslow1732, label %fixmerge1733
fixslow1732:
  %t7724 = call i64 @rt_add(i64 %t7717, i64 8)
  br label %fixmerge1733
fixmerge1733:
  %t7725 = phi i64 [ %t7722, %fixfast1731 ], [ %t7724, %fixslow1732 ]
  %t7726 = call i64 @rt_record_set(i64 %t7708, i64 24, i64 %t7725)
  %t7727 = load i64, ptr @"emit.internal:%port-buf"
  %t7728 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7727, i64 1, i64 %t7708, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7729 = call i64 @rt_string_ref(i64 %t7728, i64 %t7717)
  ret i64 %t7729
}

define fastcc i64 @"scheme.base:code:peek-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7734 = icmp sge i64 %argc, 0
  br i1 %t7734, label %argok1735, label %arityerr1734
arityerr1734:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.506)
  unreachable
argok1735:
  %t7735 = call ptr @rt_alloc_words(i64 8)
  %t7736 = getelementptr i64, ptr %t7735, i64 0
  store i64 %a0, ptr %t7736
  %t7737 = getelementptr i64, ptr %t7735, i64 1
  store i64 %a1, ptr %t7737
  %t7738 = getelementptr i64, ptr %t7735, i64 2
  store i64 %a2, ptr %t7738
  %t7739 = getelementptr i64, ptr %t7735, i64 3
  store i64 %a3, ptr %t7739
  %t7740 = getelementptr i64, ptr %t7735, i64 4
  store i64 %a4, ptr %t7740
  %t7741 = getelementptr i64, ptr %t7735, i64 5
  store i64 %a5, ptr %t7741
  %t7742 = getelementptr i64, ptr %t7735, i64 6
  store i64 %a6, ptr %t7742
  %t7743 = getelementptr i64, ptr %t7735, i64 7
  store i64 %a7, ptr %t7743
  %t7744 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t7735, ptr %overflow)
  %t7745 = call i64 @rt_intern(ptr @.str.sym.507)
  %t7746 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t7746)
  %t7747 = and i64 %t7746, -8
  %t7748 = inttoptr i64 %t7747 to ptr
  %t7749 = load i64, ptr %t7748
  %t7750 = inttoptr i64 %t7749 to ptr
  %t7751 = call fastcc i64%t7750(i64 %t7746, i64 2, i64 %t7744, i64 %t7745, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7752 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7752)
  %t7753 = and i64 %t7752, -8
  %t7754 = inttoptr i64 %t7753 to ptr
  %t7755 = load i64, ptr %t7754
  %t7756 = inttoptr i64 %t7755 to ptr
  %t7757 = call fastcc i64%t7756(i64 %t7752, i64 1, i64 %t7751, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7758 = icmp ne i64 %t7757, 1
  br i1 %t7758, label %then1736, label %else1737
then1736:
  %t7759 = call i64 @rt_eof_object()
  ret i64 %t7759
else1737:
  %t7760 = load i64, ptr @"emit.internal:%port-buf"
  %t7761 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7760, i64 1, i64 %t7751, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7762 = call i64 @rt_record_ref(i64 %t7751, i64 24)
  %t7763 = call i64 @rt_string_ref(i64 %t7761, i64 %t7762)
  ret i64 %t7763
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cpeek-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7764 = call i64 @rt_intern(ptr @.str.sym.507)
  %t7765 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t7765)
  %t7766 = and i64 %t7765, -8
  %t7767 = inttoptr i64 %t7766 to ptr
  %t7768 = load i64, ptr %t7767
  %t7769 = inttoptr i64 %t7768 to ptr
  %t7770 = call fastcc i64%t7769(i64 %t7765, i64 2, i64 2, i64 %t7764, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7771 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7771)
  %t7772 = and i64 %t7771, -8
  %t7773 = inttoptr i64 %t7772 to ptr
  %t7774 = load i64, ptr %t7773
  %t7775 = inttoptr i64 %t7774 to ptr
  %t7776 = call fastcc i64%t7775(i64 %t7771, i64 1, i64 %t7770, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7777 = icmp ne i64 %t7776, 1
  br i1 %t7777, label %then1738, label %else1739
then1738:
  %t7778 = call i64 @rt_eof_object()
  ret i64 %t7778
else1739:
  %t7779 = load i64, ptr @"emit.internal:%port-buf"
  %t7780 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7779, i64 1, i64 %t7770, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7781 = call i64 @rt_record_ref(i64 %t7770, i64 24)
  %t7782 = call i64 @rt_string_ref(i64 %t7780, i64 %t7781)
  ret i64 %t7782
}

define fastcc i64 @"scheme.base:code_1308"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7787 = icmp eq i64 %argc, 1
  br i1 %t7787, label %argok1741, label %arityerr1740
arityerr1740:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.509)
  unreachable
argok1741:
  %t7788 = and i64 %self, -8
  %t7789 = inttoptr i64 %t7788 to ptr
  %t7790 = getelementptr i64, ptr %t7789, i64 1
  %t7791 = load i64, ptr %t7790
  %t7792 = or i64 %t7791, %a0
  %t7793 = and i64 %t7792, 7
  %t7794 = icmp eq i64 %t7793, 0
  br i1 %t7794, label %fixfast1742, label %fixslow1743
fixfast1742:
  %t7795 = icmp slt i64 %t7791, %a0
  %t7796 = select i1 %t7795, i64 257, i64 1
  br label %fixmerge1744
fixslow1743:
  %t7797 = call i64 @rt_lt(i64 %t7791, i64 %a0)
  br label %fixmerge1744
fixmerge1744:
  %t7798 = phi i64 [ %t7796, %fixfast1742 ], [ %t7797, %fixslow1743 ]
  %t7799 = icmp ne i64 %t7798, 1
  br i1 %t7799, label %then1745, label %else1746
then1745:
  br label %merge1747
else1746:
  %t7800 = or i64 %a0, %t7791
  %t7801 = and i64 %t7800, 7
  %t7802 = icmp eq i64 %t7801, 0
  br i1 %t7802, label %fixfast1748, label %fixslow1749
fixfast1748:
  %t7803 = icmp eq i64 %a0, %t7791
  %t7804 = select i1 %t7803, i64 257, i64 1
  br label %fixmerge1750
fixslow1749:
  %t7805 = call i64 @rt_num_eq(i64 %a0, i64 %t7791)
  br label %fixmerge1750
fixmerge1750:
  %t7806 = phi i64 [ %t7804, %fixfast1748 ], [ %t7805, %fixslow1749 ]
  br label %merge1747
merge1747:
  %t7807 = phi i64 [ 257, %then1745 ], [ %t7806, %fixmerge1750 ]
  %t7808 = icmp ne i64 %t7807, 1
  br i1 %t7808, label %then1751, label %else1752
then1751:
  %t7809 = and i64 %self, -8
  %t7810 = inttoptr i64 %t7809 to ptr
  %t7811 = getelementptr i64, ptr %t7810, i64 2
  %t7812 = load i64, ptr %t7811
  %t7813 = call i64 @rt_record_ref(i64 %t7812, i64 24)
  %t7814 = and i64 %self, -8
  %t7815 = inttoptr i64 %t7814 to ptr
  %t7816 = getelementptr i64, ptr %t7815, i64 2
  %t7817 = load i64, ptr %t7816
  %t7818 = and i64 %self, -8
  %t7819 = inttoptr i64 %t7818 to ptr
  %t7820 = getelementptr i64, ptr %t7819, i64 1
  %t7821 = load i64, ptr %t7820
  %t7822 = call i64 @rt_record_set(i64 %t7817, i64 24, i64 %t7821)
  %t7823 = and i64 %self, -8
  %t7824 = inttoptr i64 %t7823 to ptr
  %t7825 = getelementptr i64, ptr %t7824, i64 3
  %t7826 = load i64, ptr %t7825
  %t7827 = and i64 %self, -8
  %t7828 = inttoptr i64 %t7827 to ptr
  %t7829 = getelementptr i64, ptr %t7828, i64 1
  %t7830 = load i64, ptr %t7829
  %t7831 = call i64 @rt_substring(i64 %t7826, i64 %t7813, i64 %t7830)
  ret i64 %t7831
else1752:
  %t7832 = and i64 %self, -8
  %t7833 = inttoptr i64 %t7832 to ptr
  %t7834 = getelementptr i64, ptr %t7833, i64 3
  %t7835 = load i64, ptr %t7834
  %t7836 = call i64 @rt_string_ref(i64 %t7835, i64 %a0)
  %t7837 = load i64, ptr @"scheme.base:char=?"
  call void @rt_check_callable(i64 %t7837)
  %t7838 = and i64 %t7837, -8
  %t7839 = inttoptr i64 %t7838 to ptr
  %t7840 = load i64, ptr %t7839
  %t7841 = inttoptr i64 %t7840 to ptr
  %t7842 = call fastcc i64%t7841(i64 %t7837, i64 2, i64 %t7836, i64 2569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7843 = icmp ne i64 %t7842, 1
  br i1 %t7843, label %then1753, label %else1754
then1753:
  %t7844 = and i64 %self, -8
  %t7845 = inttoptr i64 %t7844 to ptr
  %t7846 = getelementptr i64, ptr %t7845, i64 2
  %t7847 = load i64, ptr %t7846
  %t7848 = call i64 @rt_record_ref(i64 %t7847, i64 24)
  %t7849 = and i64 %self, -8
  %t7850 = inttoptr i64 %t7849 to ptr
  %t7851 = getelementptr i64, ptr %t7850, i64 2
  %t7852 = load i64, ptr %t7851
  %t7853 = or i64 %a0, 8
  %t7854 = and i64 %t7853, 7
  %t7855 = icmp eq i64 %t7854, 0
  br i1 %t7855, label %fixfast1755, label %fixslow1756
fixfast1755:
  %t7856 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7857 = extractvalue {i64, i1} %t7856, 0
  %t7858 = extractvalue {i64, i1} %t7856, 1
  br i1 %t7858, label %fixslow1756, label %fixmerge1757
fixslow1756:
  %t7859 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1757
fixmerge1757:
  %t7860 = phi i64 [ %t7857, %fixfast1755 ], [ %t7859, %fixslow1756 ]
  %t7861 = call i64 @rt_record_set(i64 %t7852, i64 24, i64 %t7860)
  %t7862 = and i64 %self, -8
  %t7863 = inttoptr i64 %t7862 to ptr
  %t7864 = getelementptr i64, ptr %t7863, i64 3
  %t7865 = load i64, ptr %t7864
  %t7866 = call i64 @rt_substring(i64 %t7865, i64 %t7848, i64 %a0)
  ret i64 %t7866
else1754:
  %t7867 = or i64 %a0, 8
  %t7868 = and i64 %t7867, 7
  %t7869 = icmp eq i64 %t7868, 0
  br i1 %t7869, label %fixfast1758, label %fixslow1759
fixfast1758:
  %t7870 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7871 = extractvalue {i64, i1} %t7870, 0
  %t7872 = extractvalue {i64, i1} %t7870, 1
  br i1 %t7872, label %fixslow1759, label %fixmerge1760
fixslow1759:
  %t7873 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1760
fixmerge1760:
  %t7874 = phi i64 [ %t7871, %fixfast1758 ], [ %t7873, %fixslow1759 ]
  %t7875 = musttail call fastcc i64 @"scheme.base:code_1308"(i64 %self, i64 1, i64 %t7874, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7875
}

define fastcc i64 @"scheme.base:code:read-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7876 = icmp sge i64 %argc, 0
  br i1 %t7876, label %argok1762, label %arityerr1761
arityerr1761:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.511)
  unreachable
argok1762:
  %t7877 = call ptr @rt_alloc_words(i64 8)
  %t7878 = getelementptr i64, ptr %t7877, i64 0
  store i64 %a0, ptr %t7878
  %t7879 = getelementptr i64, ptr %t7877, i64 1
  store i64 %a1, ptr %t7879
  %t7880 = getelementptr i64, ptr %t7877, i64 2
  store i64 %a2, ptr %t7880
  %t7881 = getelementptr i64, ptr %t7877, i64 3
  store i64 %a3, ptr %t7881
  %t7882 = getelementptr i64, ptr %t7877, i64 4
  store i64 %a4, ptr %t7882
  %t7883 = getelementptr i64, ptr %t7877, i64 5
  store i64 %a5, ptr %t7883
  %t7884 = getelementptr i64, ptr %t7877, i64 6
  store i64 %a6, ptr %t7884
  %t7885 = getelementptr i64, ptr %t7877, i64 7
  store i64 %a7, ptr %t7885
  %t7886 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t7877, ptr %overflow)
  %t7887 = call i64 @rt_intern(ptr @.str.sym.512)
  %t7888 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t7888)
  %t7889 = and i64 %t7888, -8
  %t7890 = inttoptr i64 %t7889 to ptr
  %t7891 = load i64, ptr %t7890
  %t7892 = inttoptr i64 %t7891 to ptr
  %t7893 = call fastcc i64%t7892(i64 %t7888, i64 2, i64 %t7886, i64 %t7887, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7894 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7894)
  %t7895 = and i64 %t7894, -8
  %t7896 = inttoptr i64 %t7895 to ptr
  %t7897 = load i64, ptr %t7896
  %t7898 = inttoptr i64 %t7897 to ptr
  %t7899 = call fastcc i64%t7898(i64 %t7894, i64 1, i64 %t7893, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7900 = icmp ne i64 %t7899, 1
  br i1 %t7900, label %then1763, label %else1764
then1763:
  %t7901 = call i64 @rt_eof_object()
  ret i64 %t7901
else1764:
  %t7902 = load i64, ptr @"emit.internal:%port-buf"
  %t7903 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7902, i64 1, i64 %t7893, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7904 = call i64 @rt_string_length(i64 %t7903)
  %t7905 = call ptr @rt_alloc_words(i64 5)
  %t7906 = ptrtoint ptr %t7905 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1308" to i64), ptr %t7905
  %t7907 = or i64 %t7906, 4
  %t7908 = getelementptr i64, ptr %t7905, i64 1
  store i64 %t7904, ptr %t7908
  %t7909 = getelementptr i64, ptr %t7905, i64 2
  store i64 %t7893, ptr %t7909
  %t7910 = getelementptr i64, ptr %t7905, i64 3
  store i64 %t7903, ptr %t7910
  %t7911 = getelementptr i64, ptr %t7905, i64 4
  store i64 %t7907, ptr %t7911
  %t7912 = call i64 @rt_record_ref(i64 %t7893, i64 24)
  %t7913 = musttail call fastcc i64 @"scheme.base:code_1308"(i64 %t7907, i64 1, i64 %t7912, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7913
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7914 = call i64 @rt_intern(ptr @.str.sym.512)
  %t7915 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t7915)
  %t7916 = and i64 %t7915, -8
  %t7917 = inttoptr i64 %t7916 to ptr
  %t7918 = load i64, ptr %t7917
  %t7919 = inttoptr i64 %t7918 to ptr
  %t7920 = call fastcc i64%t7919(i64 %t7915, i64 2, i64 2, i64 %t7914, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7921 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7921)
  %t7922 = and i64 %t7921, -8
  %t7923 = inttoptr i64 %t7922 to ptr
  %t7924 = load i64, ptr %t7923
  %t7925 = inttoptr i64 %t7924 to ptr
  %t7926 = call fastcc i64%t7925(i64 %t7921, i64 1, i64 %t7920, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7927 = icmp ne i64 %t7926, 1
  br i1 %t7927, label %then1765, label %else1766
then1765:
  %t7928 = call i64 @rt_eof_object()
  ret i64 %t7928
else1766:
  %t7929 = load i64, ptr @"emit.internal:%port-buf"
  %t7930 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7929, i64 1, i64 %t7920, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7931 = call i64 @rt_string_length(i64 %t7930)
  %t7932 = call ptr @rt_alloc_words(i64 5)
  %t7933 = ptrtoint ptr %t7932 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1308" to i64), ptr %t7932
  %t7934 = or i64 %t7933, 4
  %t7935 = getelementptr i64, ptr %t7932, i64 1
  store i64 %t7931, ptr %t7935
  %t7936 = getelementptr i64, ptr %t7932, i64 2
  store i64 %t7920, ptr %t7936
  %t7937 = getelementptr i64, ptr %t7932, i64 3
  store i64 %t7930, ptr %t7937
  %t7938 = getelementptr i64, ptr %t7932, i64 4
  store i64 %t7934, ptr %t7938
  %t7939 = call i64 @rt_record_ref(i64 %t7920, i64 24)
  %t7940 = musttail call fastcc i64 @"scheme.base:code_1308"(i64 %t7934, i64 1, i64 %t7939, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7940
}

define fastcc i64 @"scheme.base:code:read-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7945 = icmp sge i64 %argc, 1
  br i1 %t7945, label %argok1768, label %arityerr1767
arityerr1767:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.514)
  unreachable
argok1768:
  %t7946 = call ptr @rt_alloc_words(i64 8)
  %t7947 = getelementptr i64, ptr %t7946, i64 0
  store i64 %a0, ptr %t7947
  %t7948 = getelementptr i64, ptr %t7946, i64 1
  store i64 %a1, ptr %t7948
  %t7949 = getelementptr i64, ptr %t7946, i64 2
  store i64 %a2, ptr %t7949
  %t7950 = getelementptr i64, ptr %t7946, i64 3
  store i64 %a3, ptr %t7950
  %t7951 = getelementptr i64, ptr %t7946, i64 4
  store i64 %a4, ptr %t7951
  %t7952 = getelementptr i64, ptr %t7946, i64 5
  store i64 %a5, ptr %t7952
  %t7953 = getelementptr i64, ptr %t7946, i64 6
  store i64 %a6, ptr %t7953
  %t7954 = getelementptr i64, ptr %t7946, i64 7
  store i64 %a7, ptr %t7954
  %t7955 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t7946, ptr %overflow)
  %t7956 = call i64 @rt_intern(ptr @.str.sym.515)
  %t7957 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t7957)
  %t7958 = and i64 %t7957, -8
  %t7959 = inttoptr i64 %t7958 to ptr
  %t7960 = load i64, ptr %t7959
  %t7961 = inttoptr i64 %t7960 to ptr
  %t7962 = call fastcc i64%t7961(i64 %t7957, i64 2, i64 %t7955, i64 %t7956, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7963 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t7963)
  %t7964 = and i64 %t7963, -8
  %t7965 = inttoptr i64 %t7964 to ptr
  %t7966 = load i64, ptr %t7965
  %t7967 = inttoptr i64 %t7966 to ptr
  %t7968 = call fastcc i64%t7967(i64 %t7963, i64 1, i64 %t7962, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7969 = icmp ne i64 %t7968, 1
  br i1 %t7969, label %then1769, label %else1770
then1769:
  %t7970 = call i64 @rt_eof_object()
  ret i64 %t7970
else1770:
  %t7971 = load i64, ptr @"emit.internal:%port-buf"
  %t7972 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t7971, i64 1, i64 %t7962, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7973 = call i64 @rt_string_length(i64 %t7972)
  %t7974 = call i64 @rt_record_ref(i64 %t7962, i64 24)
  %t7975 = or i64 %t7974, %a0
  %t7976 = and i64 %t7975, 7
  %t7977 = icmp eq i64 %t7976, 0
  br i1 %t7977, label %fixfast1771, label %fixslow1772
fixfast1771:
  %t7978 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7974, i64 %a0)
  %t7979 = extractvalue {i64, i1} %t7978, 0
  %t7980 = extractvalue {i64, i1} %t7978, 1
  br i1 %t7980, label %fixslow1772, label %fixmerge1773
fixslow1772:
  %t7981 = call i64 @rt_add(i64 %t7974, i64 %a0)
  br label %fixmerge1773
fixmerge1773:
  %t7982 = phi i64 [ %t7979, %fixfast1771 ], [ %t7981, %fixslow1772 ]
  %t7983 = or i64 %t7973, %t7982
  %t7984 = and i64 %t7983, 7
  %t7985 = icmp eq i64 %t7984, 0
  br i1 %t7985, label %fixfast1774, label %fixslow1775
fixfast1774:
  %t7986 = icmp slt i64 %t7973, %t7982
  %t7987 = select i1 %t7986, i64 257, i64 1
  br label %fixmerge1776
fixslow1775:
  %t7988 = call i64 @rt_lt(i64 %t7973, i64 %t7982)
  br label %fixmerge1776
fixmerge1776:
  %t7989 = phi i64 [ %t7987, %fixfast1774 ], [ %t7988, %fixslow1775 ]
  %t7990 = icmp ne i64 %t7989, 1
  br i1 %t7990, label %then1777, label %else1778
then1777:
  br label %merge1779
else1778:
  %t7991 = or i64 %t7974, %a0
  %t7992 = and i64 %t7991, 7
  %t7993 = icmp eq i64 %t7992, 0
  br i1 %t7993, label %fixfast1780, label %fixslow1781
fixfast1780:
  %t7994 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7974, i64 %a0)
  %t7995 = extractvalue {i64, i1} %t7994, 0
  %t7996 = extractvalue {i64, i1} %t7994, 1
  br i1 %t7996, label %fixslow1781, label %fixmerge1782
fixslow1781:
  %t7997 = call i64 @rt_add(i64 %t7974, i64 %a0)
  br label %fixmerge1782
fixmerge1782:
  %t7998 = phi i64 [ %t7995, %fixfast1780 ], [ %t7997, %fixslow1781 ]
  br label %merge1779
merge1779:
  %t7999 = phi i64 [ %t7973, %then1777 ], [ %t7998, %fixmerge1782 ]
  %t8000 = call i64 @rt_record_set(i64 %t7962, i64 24, i64 %t7999)
  %t8001 = call i64 @rt_substring(i64 %t7972, i64 %t7974, i64 %t7999)
  ret i64 %t8001
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8002 = call i64 @rt_intern(ptr @.str.sym.515)
  %t8003 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8003)
  %t8004 = and i64 %t8003, -8
  %t8005 = inttoptr i64 %t8004 to ptr
  %t8006 = load i64, ptr %t8005
  %t8007 = inttoptr i64 %t8006 to ptr
  %t8008 = call fastcc i64%t8007(i64 %t8003, i64 2, i64 2, i64 %t8002, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8009 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8009)
  %t8010 = and i64 %t8009, -8
  %t8011 = inttoptr i64 %t8010 to ptr
  %t8012 = load i64, ptr %t8011
  %t8013 = inttoptr i64 %t8012 to ptr
  %t8014 = call fastcc i64%t8013(i64 %t8009, i64 1, i64 %t8008, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8015 = icmp ne i64 %t8014, 1
  br i1 %t8015, label %then1783, label %else1784
then1783:
  %t8016 = call i64 @rt_eof_object()
  ret i64 %t8016
else1784:
  %t8017 = load i64, ptr @"emit.internal:%port-buf"
  %t8018 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8017, i64 1, i64 %t8008, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8019 = call i64 @rt_string_length(i64 %t8018)
  %t8020 = call i64 @rt_record_ref(i64 %t8008, i64 24)
  %t8021 = or i64 %t8020, %a0
  %t8022 = and i64 %t8021, 7
  %t8023 = icmp eq i64 %t8022, 0
  br i1 %t8023, label %fixfast1785, label %fixslow1786
fixfast1785:
  %t8024 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8020, i64 %a0)
  %t8025 = extractvalue {i64, i1} %t8024, 0
  %t8026 = extractvalue {i64, i1} %t8024, 1
  br i1 %t8026, label %fixslow1786, label %fixmerge1787
fixslow1786:
  %t8027 = call i64 @rt_add(i64 %t8020, i64 %a0)
  br label %fixmerge1787
fixmerge1787:
  %t8028 = phi i64 [ %t8025, %fixfast1785 ], [ %t8027, %fixslow1786 ]
  %t8029 = or i64 %t8019, %t8028
  %t8030 = and i64 %t8029, 7
  %t8031 = icmp eq i64 %t8030, 0
  br i1 %t8031, label %fixfast1788, label %fixslow1789
fixfast1788:
  %t8032 = icmp slt i64 %t8019, %t8028
  %t8033 = select i1 %t8032, i64 257, i64 1
  br label %fixmerge1790
fixslow1789:
  %t8034 = call i64 @rt_lt(i64 %t8019, i64 %t8028)
  br label %fixmerge1790
fixmerge1790:
  %t8035 = phi i64 [ %t8033, %fixfast1788 ], [ %t8034, %fixslow1789 ]
  %t8036 = icmp ne i64 %t8035, 1
  br i1 %t8036, label %then1791, label %else1792
then1791:
  br label %merge1793
else1792:
  %t8037 = or i64 %t8020, %a0
  %t8038 = and i64 %t8037, 7
  %t8039 = icmp eq i64 %t8038, 0
  br i1 %t8039, label %fixfast1794, label %fixslow1795
fixfast1794:
  %t8040 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8020, i64 %a0)
  %t8041 = extractvalue {i64, i1} %t8040, 0
  %t8042 = extractvalue {i64, i1} %t8040, 1
  br i1 %t8042, label %fixslow1795, label %fixmerge1796
fixslow1795:
  %t8043 = call i64 @rt_add(i64 %t8020, i64 %a0)
  br label %fixmerge1796
fixmerge1796:
  %t8044 = phi i64 [ %t8041, %fixfast1794 ], [ %t8043, %fixslow1795 ]
  br label %merge1793
merge1793:
  %t8045 = phi i64 [ %t8019, %then1791 ], [ %t8044, %fixmerge1796 ]
  %t8046 = call i64 @rt_record_set(i64 %t8008, i64 24, i64 %t8045)
  %t8047 = call i64 @rt_substring(i64 %t8018, i64 %t8020, i64 %t8045)
  ret i64 %t8047
}

define fastcc i64 @"scheme.base:code:open-output-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8052 = icmp eq i64 %argc, 0
  br i1 %t8052, label %argok1798, label %arityerr1797
arityerr1797:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.517)
  unreachable
argok1798:
  %t8053 = call i64 @rt_port_open_output_string()
  %t8054 = icmp ne i64 %t8053, 1
  br i1 %t8054, label %then1799, label %else1800
then1799:
  %t8055 = load i64, ptr @"emit.internal:%make-port"
  %t8056 = musttail call fastcc i64 @"emit.internal:code:%make-port"(i64 %t8055, i64 6, i64 %t8053, i64 1, i64 1, i64 0, i64 257, i64 1, i64 0, i64 0, ptr null)
  ret i64 %t8056
else1800:
  %t8057 = call i64 @rt_intern(ptr @.str.sym.518)
  %t8058 = call i64 @rt_make_string(ptr @.str.lit.519, i64 33)
  %t8059 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8059)
  %t8060 = and i64 %t8059, -8
  %t8061 = inttoptr i64 %t8060 to ptr
  %t8062 = load i64, ptr %t8061
  %t8063 = inttoptr i64 %t8062 to ptr
  %t8064 = musttail call fastcc i64 %t8063(i64 %t8059, i64 2, i64 %t8057, i64 %t8058, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8064
}

define fastcc i64 @"scheme.base:code:get-output-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8069 = icmp eq i64 %argc, 1
  br i1 %t8069, label %argok1802, label %arityerr1801
arityerr1801:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.521)
  unreachable
argok1802:
  %t8070 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8070)
  %t8071 = and i64 %t8070, -8
  %t8072 = inttoptr i64 %t8071 to ptr
  %t8073 = load i64, ptr %t8072
  %t8074 = inttoptr i64 %t8073 to ptr
  %t8075 = call fastcc i64%t8074(i64 %t8070, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8076 = call i64 @rt_not(i64 %t8075)
  %t8077 = icmp ne i64 %t8076, 1
  br i1 %t8077, label %then1803, label %else1804
then1803:
  %t8078 = call i64 @rt_intern(ptr @.str.sym.522)
  %t8079 = call i64 @rt_make_string(ptr @.str.lit.523, i64 18)
  %t8080 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8080)
  %t8081 = and i64 %t8080, -8
  %t8082 = inttoptr i64 %t8081 to ptr
  %t8083 = load i64, ptr %t8082
  %t8084 = inttoptr i64 %t8083 to ptr
  %t8085 = musttail call fastcc i64 %t8084(i64 %t8080, i64 3, i64 %t8078, i64 %t8079, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8085
else1804:
  %t8086 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t8087 = call i64 @rt_not(i64 %t8086)
  %t8088 = icmp ne i64 %t8087, 1
  br i1 %t8088, label %then1805, label %else1806
then1805:
  %t8089 = call i64 @rt_intern(ptr @.str.sym.522)
  %t8090 = call i64 @rt_make_string(ptr @.str.lit.524, i64 17)
  %t8091 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8091)
  %t8092 = and i64 %t8091, -8
  %t8093 = inttoptr i64 %t8092 to ptr
  %t8094 = load i64, ptr %t8093
  %t8095 = inttoptr i64 %t8094 to ptr
  %t8096 = musttail call fastcc i64 %t8095(i64 %t8091, i64 3, i64 %t8089, i64 %t8090, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8096
else1806:
  %t8097 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t8098 = call i64 @rt_port_get_output_string(i64 %t8097)
  ret i64 %t8098
}

define fastcc i64 @"scheme.base:code:flush-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8103 = icmp sge i64 %argc, 0
  br i1 %t8103, label %argok1808, label %arityerr1807
arityerr1807:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.526)
  unreachable
argok1808:
  %t8104 = call ptr @rt_alloc_words(i64 8)
  %t8105 = getelementptr i64, ptr %t8104, i64 0
  store i64 %a0, ptr %t8105
  %t8106 = getelementptr i64, ptr %t8104, i64 1
  store i64 %a1, ptr %t8106
  %t8107 = getelementptr i64, ptr %t8104, i64 2
  store i64 %a2, ptr %t8107
  %t8108 = getelementptr i64, ptr %t8104, i64 3
  store i64 %a3, ptr %t8108
  %t8109 = getelementptr i64, ptr %t8104, i64 4
  store i64 %a4, ptr %t8109
  %t8110 = getelementptr i64, ptr %t8104, i64 5
  store i64 %a5, ptr %t8110
  %t8111 = getelementptr i64, ptr %t8104, i64 6
  store i64 %a6, ptr %t8111
  %t8112 = getelementptr i64, ptr %t8104, i64 7
  store i64 %a7, ptr %t8112
  %t8113 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t8104, ptr %overflow)
  %t8114 = call i64 @rt_null_p(i64 %t8113)
  %t8115 = icmp ne i64 %t8114, 1
  br i1 %t8115, label %then1809, label %else1810
then1809:
  %t8116 = load i64, ptr @"scheme.base:current-output-port"
  call void @rt_check_callable(i64 %t8116)
  %t8117 = and i64 %t8116, -8
  %t8118 = inttoptr i64 %t8117 to ptr
  %t8119 = load i64, ptr %t8118
  %t8120 = inttoptr i64 %t8119 to ptr
  %t8121 = call fastcc i64%t8120(i64 %t8116, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1811
else1810:
  %t8122 = call i64 @rt_car(i64 %t8113)
  br label %merge1811
merge1811:
  %t8123 = phi i64 [ %t8121, %then1809 ], [ %t8122, %else1810 ]
  %t8124 = call i64 @rt_intern(ptr @.str.sym.527)
  %t8125 = load i64, ptr @"scheme.base:%check-output-port"
  call void @rt_check_callable(i64 %t8125)
  %t8126 = and i64 %t8125, -8
  %t8127 = inttoptr i64 %t8126 to ptr
  %t8128 = load i64, ptr %t8127
  %t8129 = inttoptr i64 %t8128 to ptr
  %t8130 = call fastcc i64%t8129(i64 %t8125, i64 2, i64 %t8123, i64 %t8124, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8131 = call i64 @rt_record_ref(i64 %t8130, i64 56)
  %t8132 = icmp ne i64 %t8131, 1
  br i1 %t8132, label %then1812, label %else1813
then1812:
  %t8133 = load i64, ptr @"scheme.base:%flush-binary-file"
  call void @rt_check_callable(i64 %t8133)
  %t8134 = and i64 %t8133, -8
  %t8135 = inttoptr i64 %t8134 to ptr
  %t8136 = load i64, ptr %t8135
  %t8137 = inttoptr i64 %t8136 to ptr
  %t8138 = musttail call fastcc i64 %t8137(i64 %t8133, i64 1, i64 %t8130, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8138
else1813:
  %t8139 = call i64 @rt_record_ref(i64 %t8130, i64 0)
  %t8140 = call i64 @rt_port_flush(i64 %t8139)
  ret i64 %t8140
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cflush-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8141 = call i64 @rt_null_p(i64 2)
  %t8142 = icmp ne i64 %t8141, 1
  br i1 %t8142, label %then1814, label %else1815
then1814:
  %t8143 = load i64, ptr @"scheme.base:current-output-port"
  call void @rt_check_callable(i64 %t8143)
  %t8144 = and i64 %t8143, -8
  %t8145 = inttoptr i64 %t8144 to ptr
  %t8146 = load i64, ptr %t8145
  %t8147 = inttoptr i64 %t8146 to ptr
  %t8148 = call fastcc i64%t8147(i64 %t8143, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1816
else1815:
  %t8149 = call i64 @rt_car(i64 2)
  br label %merge1816
merge1816:
  %t8150 = phi i64 [ %t8148, %then1814 ], [ %t8149, %else1815 ]
  %t8151 = call i64 @rt_intern(ptr @.str.sym.527)
  %t8152 = load i64, ptr @"scheme.base:%check-output-port"
  call void @rt_check_callable(i64 %t8152)
  %t8153 = and i64 %t8152, -8
  %t8154 = inttoptr i64 %t8153 to ptr
  %t8155 = load i64, ptr %t8154
  %t8156 = inttoptr i64 %t8155 to ptr
  %t8157 = call fastcc i64%t8156(i64 %t8152, i64 2, i64 %t8150, i64 %t8151, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8158 = call i64 @rt_record_ref(i64 %t8157, i64 56)
  %t8159 = icmp ne i64 %t8158, 1
  br i1 %t8159, label %then1817, label %else1818
then1817:
  %t8160 = load i64, ptr @"scheme.base:%flush-binary-file"
  call void @rt_check_callable(i64 %t8160)
  %t8161 = and i64 %t8160, -8
  %t8162 = inttoptr i64 %t8161 to ptr
  %t8163 = load i64, ptr %t8162
  %t8164 = inttoptr i64 %t8163 to ptr
  %t8165 = musttail call fastcc i64 %t8164(i64 %t8160, i64 1, i64 %t8157, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8165
else1818:
  %t8166 = call i64 @rt_record_ref(i64 %t8157, i64 0)
  %t8167 = call i64 @rt_port_flush(i64 %t8166)
  ret i64 %t8167
}

define fastcc i64 @"scheme.base:code:close-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8172 = icmp eq i64 %argc, 1
  br i1 %t8172, label %argok1820, label %arityerr1819
arityerr1819:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.529)
  unreachable
argok1820:
  %t8173 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t8173)
  %t8174 = and i64 %t8173, -8
  %t8175 = inttoptr i64 %t8174 to ptr
  %t8176 = load i64, ptr %t8175
  %t8177 = inttoptr i64 %t8176 to ptr
  %t8178 = call fastcc i64%t8177(i64 %t8173, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8179 = call i64 @rt_not(i64 %t8178)
  %t8180 = icmp ne i64 %t8179, 1
  br i1 %t8180, label %then1821, label %else1822
then1821:
  %t8181 = call i64 @rt_intern(ptr @.str.sym.530)
  %t8182 = call i64 @rt_make_string(ptr @.str.lit.531, i64 10)
  %t8183 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8183)
  %t8184 = and i64 %t8183, -8
  %t8185 = inttoptr i64 %t8184 to ptr
  %t8186 = load i64, ptr %t8185
  %t8187 = inttoptr i64 %t8186 to ptr
  %t8188 = musttail call fastcc i64 %t8187(i64 %t8183, i64 3, i64 %t8181, i64 %t8182, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8188
else1822:
  %t8189 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8190 = icmp ne i64 %t8189, 1
  br i1 %t8190, label %then1823, label %else1824
then1823:
  %t8191 = icmp ne i64 1, 1
  br i1 %t8191, label %then1825, label %else1826
then1825:
  ret i64 1
else1826:
  ret i64 17
else1824:
  %t8192 = call i64 @rt_record_ref(i64 %a0, i64 8)
  %t8193 = call i64 @rt_not(i64 %t8192)
  %t8194 = icmp ne i64 %t8193, 1
  br i1 %t8194, label %then1827, label %else1828
then1827:
  %t8195 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t8196 = icmp ne i64 %t8195, 1
  br i1 %t8196, label %then1830, label %else1831
then1830:
  %t8197 = load i64, ptr @"scheme.base:%flush-binary-file"
  call void @rt_check_callable(i64 %t8197)
  %t8198 = and i64 %t8197, -8
  %t8199 = inttoptr i64 %t8198 to ptr
  %t8200 = load i64, ptr %t8199
  %t8201 = inttoptr i64 %t8200 to ptr
  %t8202 = call fastcc i64%t8201(i64 %t8197, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1832
else1831:
  %t8203 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t8204 = call i64 @rt_port_close(i64 %t8203)
  br label %merge1832
merge1832:
  %t8205 = phi i64 [ %t8202, %then1830 ], [ %t8204, %else1831 ]
  br label %merge1829
else1828:
  br label %merge1829
merge1829:
  %t8206 = phi i64 [ %t8205, %merge1832 ], [ 17, %else1828 ]
  %t8207 = call i64 @rt_record_set(i64 %a0, i64 40, i64 257)
  %t8208 = icmp ne i64 1, 1
  br i1 %t8208, label %then1833, label %else1834
then1833:
  ret i64 1
else1834:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:close-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8213 = icmp eq i64 %argc, 1
  br i1 %t8213, label %argok1836, label %arityerr1835
arityerr1835:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.533)
  unreachable
argok1836:
  %t8214 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t8214)
  %t8215 = and i64 %t8214, -8
  %t8216 = inttoptr i64 %t8215 to ptr
  %t8217 = load i64, ptr %t8216
  %t8218 = inttoptr i64 %t8217 to ptr
  %t8219 = call fastcc i64%t8218(i64 %t8214, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8220 = icmp ne i64 %t8219, 1
  br i1 %t8220, label %then1837, label %else1838
then1837:
  %t8221 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t8221)
  %t8222 = and i64 %t8221, -8
  %t8223 = inttoptr i64 %t8222 to ptr
  %t8224 = load i64, ptr %t8223
  %t8225 = inttoptr i64 %t8224 to ptr
  %t8226 = musttail call fastcc i64 %t8225(i64 %t8221, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8226
else1838:
  %t8227 = call i64 @rt_intern(ptr @.str.sym.534)
  %t8228 = call i64 @rt_make_string(ptr @.str.lit.535, i64 17)
  %t8229 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8229)
  %t8230 = and i64 %t8229, -8
  %t8231 = inttoptr i64 %t8230 to ptr
  %t8232 = load i64, ptr %t8231
  %t8233 = inttoptr i64 %t8232 to ptr
  %t8234 = musttail call fastcc i64 %t8233(i64 %t8229, i64 3, i64 %t8227, i64 %t8228, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8234
}

define fastcc i64 @"scheme.base:code:close-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8239 = icmp eq i64 %argc, 1
  br i1 %t8239, label %argok1840, label %arityerr1839
arityerr1839:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.537)
  unreachable
argok1840:
  %t8240 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8240)
  %t8241 = and i64 %t8240, -8
  %t8242 = inttoptr i64 %t8241 to ptr
  %t8243 = load i64, ptr %t8242
  %t8244 = inttoptr i64 %t8243 to ptr
  %t8245 = call fastcc i64%t8244(i64 %t8240, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8246 = icmp ne i64 %t8245, 1
  br i1 %t8246, label %then1841, label %else1842
then1841:
  %t8247 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t8247)
  %t8248 = and i64 %t8247, -8
  %t8249 = inttoptr i64 %t8248 to ptr
  %t8250 = load i64, ptr %t8249
  %t8251 = inttoptr i64 %t8250 to ptr
  %t8252 = musttail call fastcc i64 %t8251(i64 %t8247, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8252
else1842:
  %t8253 = call i64 @rt_intern(ptr @.str.sym.538)
  %t8254 = call i64 @rt_make_string(ptr @.str.lit.539, i64 18)
  %t8255 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8255)
  %t8256 = and i64 %t8255, -8
  %t8257 = inttoptr i64 %t8256 to ptr
  %t8258 = load i64, ptr %t8257
  %t8259 = inttoptr i64 %t8258 to ptr
  %t8260 = musttail call fastcc i64 %t8259(i64 %t8255, i64 3, i64 %t8253, i64 %t8254, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8260
}

define fastcc i64 @"scheme.base:code:char-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8265 = icmp sge i64 %argc, 0
  br i1 %t8265, label %argok1844, label %arityerr1843
arityerr1843:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.541)
  unreachable
argok1844:
  %t8266 = call ptr @rt_alloc_words(i64 8)
  %t8267 = getelementptr i64, ptr %t8266, i64 0
  store i64 %a0, ptr %t8267
  %t8268 = getelementptr i64, ptr %t8266, i64 1
  store i64 %a1, ptr %t8268
  %t8269 = getelementptr i64, ptr %t8266, i64 2
  store i64 %a2, ptr %t8269
  %t8270 = getelementptr i64, ptr %t8266, i64 3
  store i64 %a3, ptr %t8270
  %t8271 = getelementptr i64, ptr %t8266, i64 4
  store i64 %a4, ptr %t8271
  %t8272 = getelementptr i64, ptr %t8266, i64 5
  store i64 %a5, ptr %t8272
  %t8273 = getelementptr i64, ptr %t8266, i64 6
  store i64 %a6, ptr %t8273
  %t8274 = getelementptr i64, ptr %t8266, i64 7
  store i64 %a7, ptr %t8274
  %t8275 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t8266, ptr %overflow)
  %t8276 = call i64 @rt_intern(ptr @.str.sym.542)
  %t8277 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8277)
  %t8278 = and i64 %t8277, -8
  %t8279 = inttoptr i64 %t8278 to ptr
  %t8280 = load i64, ptr %t8279
  %t8281 = inttoptr i64 %t8280 to ptr
  %t8282 = call fastcc i64%t8281(i64 %t8277, i64 2, i64 %t8275, i64 %t8276, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 257
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8283 = call i64 @rt_intern(ptr @.str.sym.542)
  %t8284 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8284)
  %t8285 = and i64 %t8284, -8
  %t8286 = inttoptr i64 %t8285 to ptr
  %t8287 = load i64, ptr %t8286
  %t8288 = inttoptr i64 %t8287 to ptr
  %t8289 = call fastcc i64%t8288(i64 %t8284, i64 2, i64 2, i64 %t8283, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 257
}

define fastcc i64 @"scheme.base:code:u8-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8294 = icmp sge i64 %argc, 0
  br i1 %t8294, label %argok1846, label %arityerr1845
arityerr1845:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.544)
  unreachable
argok1846:
  %t8295 = call ptr @rt_alloc_words(i64 8)
  %t8296 = getelementptr i64, ptr %t8295, i64 0
  store i64 %a0, ptr %t8296
  %t8297 = getelementptr i64, ptr %t8295, i64 1
  store i64 %a1, ptr %t8297
  %t8298 = getelementptr i64, ptr %t8295, i64 2
  store i64 %a2, ptr %t8298
  %t8299 = getelementptr i64, ptr %t8295, i64 3
  store i64 %a3, ptr %t8299
  %t8300 = getelementptr i64, ptr %t8295, i64 4
  store i64 %a4, ptr %t8300
  %t8301 = getelementptr i64, ptr %t8295, i64 5
  store i64 %a5, ptr %t8301
  %t8302 = getelementptr i64, ptr %t8295, i64 6
  store i64 %a6, ptr %t8302
  %t8303 = getelementptr i64, ptr %t8295, i64 7
  store i64 %a7, ptr %t8303
  %t8304 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t8295, ptr %overflow)
  %t8305 = call i64 @rt_intern(ptr @.str.sym.545)
  %t8306 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8306)
  %t8307 = and i64 %t8306, -8
  %t8308 = inttoptr i64 %t8307 to ptr
  %t8309 = load i64, ptr %t8308
  %t8310 = inttoptr i64 %t8309 to ptr
  %t8311 = call fastcc i64%t8310(i64 %t8306, i64 2, i64 %t8304, i64 %t8305, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 257
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cu8-ready?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8312 = call i64 @rt_intern(ptr @.str.sym.545)
  %t8313 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8313)
  %t8314 = and i64 %t8313, -8
  %t8315 = inttoptr i64 %t8314 to ptr
  %t8316 = load i64, ptr %t8315
  %t8317 = inttoptr i64 %t8316 to ptr
  %t8318 = call fastcc i64%t8317(i64 %t8313, i64 2, i64 2, i64 %t8312, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 257
}

define fastcc i64 @"scheme.base:code:%check-binary-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8323 = icmp eq i64 %argc, 3
  br i1 %t8323, label %argok1848, label %arityerr1847
arityerr1847:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.547)
  unreachable
argok1848:
  %t8324 = icmp ne i64 %a1, 1
  br i1 %t8324, label %then1849, label %else1850
then1849:
  %t8325 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t8325)
  %t8326 = and i64 %t8325, -8
  %t8327 = inttoptr i64 %t8326 to ptr
  %t8328 = load i64, ptr %t8327
  %t8329 = inttoptr i64 %t8328 to ptr
  %t8330 = call fastcc i64%t8329(i64 %t8325, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1851
else1850:
  %t8331 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8331)
  %t8332 = and i64 %t8331, -8
  %t8333 = inttoptr i64 %t8332 to ptr
  %t8334 = load i64, ptr %t8333
  %t8335 = inttoptr i64 %t8334 to ptr
  %t8336 = call fastcc i64%t8335(i64 %t8331, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1851
merge1851:
  %t8337 = phi i64 [ %t8330, %then1849 ], [ %t8336, %else1850 ]
  %t8338 = call i64 @rt_not(i64 %t8337)
  %t8339 = icmp ne i64 %t8338, 1
  br i1 %t8339, label %then1852, label %else1853
then1852:
  %t8340 = icmp ne i64 %a1, 1
  br i1 %t8340, label %then1854, label %else1855
then1854:
  %t8341 = call i64 @rt_make_string(ptr @.str.lit.548, i64 17)
  br label %merge1856
else1855:
  %t8342 = call i64 @rt_make_string(ptr @.str.lit.549, i64 18)
  br label %merge1856
merge1856:
  %t8343 = phi i64 [ %t8341, %then1854 ], [ %t8342, %else1855 ]
  %t8344 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8344)
  %t8345 = and i64 %t8344, -8
  %t8346 = inttoptr i64 %t8345 to ptr
  %t8347 = load i64, ptr %t8346
  %t8348 = inttoptr i64 %t8347 to ptr
  %t8349 = musttail call fastcc i64 %t8348(i64 %t8344, i64 3, i64 %a2, i64 %t8343, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8349
else1853:
  %t8350 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8351 = icmp ne i64 %t8350, 1
  br i1 %t8351, label %then1857, label %else1858
then1857:
  %t8352 = call i64 @rt_make_string(ptr @.str.lit.550, i64 14)
  %t8353 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8353)
  %t8354 = and i64 %t8353, -8
  %t8355 = inttoptr i64 %t8354 to ptr
  %t8356 = load i64, ptr %t8355
  %t8357 = inttoptr i64 %t8356 to ptr
  %t8358 = musttail call fastcc i64 %t8357(i64 %t8353, i64 3, i64 %a2, i64 %t8352, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8358
else1858:
  %t8359 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t8360 = icmp ne i64 %t8359, 1
  br i1 %t8360, label %then1859, label %else1860
then1859:
  ret i64 %a0
else1860:
  %t8361 = call i64 @rt_make_string(ptr @.str.lit.551, i64 44)
  %t8362 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8362)
  %t8363 = and i64 %t8362, -8
  %t8364 = inttoptr i64 %t8363 to ptr
  %t8365 = load i64, ptr %t8364
  %t8366 = inttoptr i64 %t8365 to ptr
  %t8367 = musttail call fastcc i64 %t8366(i64 %t8362, i64 3, i64 %a2, i64 %t8361, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8367
}

define fastcc i64 @"scheme.base:code:%binary-input-arg"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8372 = icmp eq i64 %argc, 2
  br i1 %t8372, label %argok1862, label %arityerr1861
arityerr1861:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.553)
  unreachable
argok1862:
  %t8373 = call i64 @rt_null_p(i64 %a0)
  %t8374 = icmp ne i64 %t8373, 1
  br i1 %t8374, label %then1863, label %else1864
then1863:
  %t8375 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8375)
  %t8376 = and i64 %t8375, -8
  %t8377 = inttoptr i64 %t8376 to ptr
  %t8378 = load i64, ptr %t8377
  %t8379 = inttoptr i64 %t8378 to ptr
  %t8380 = call fastcc i64%t8379(i64 %t8375, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1865
else1864:
  %t8381 = call i64 @rt_car(i64 %a0)
  br label %merge1865
merge1865:
  %t8382 = phi i64 [ %t8380, %then1863 ], [ %t8381, %else1864 ]
  %t8383 = load i64, ptr @"scheme.base:%check-binary-port"
  call void @rt_check_callable(i64 %t8383)
  %t8384 = and i64 %t8383, -8
  %t8385 = inttoptr i64 %t8384 to ptr
  %t8386 = load i64, ptr %t8385
  %t8387 = inttoptr i64 %t8386 to ptr
  %t8388 = musttail call fastcc i64 %t8387(i64 %t8383, i64 3, i64 %t8382, i64 257, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8388
}

define fastcc i64 @"scheme.base:code:%binary-output-arg"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8393 = icmp eq i64 %argc, 2
  br i1 %t8393, label %argok1867, label %arityerr1866
arityerr1866:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.555)
  unreachable
argok1867:
  %t8394 = call i64 @rt_null_p(i64 %a0)
  %t8395 = icmp ne i64 %t8394, 1
  br i1 %t8395, label %then1868, label %else1869
then1868:
  %t8396 = load i64, ptr @"scheme.base:current-output-port"
  call void @rt_check_callable(i64 %t8396)
  %t8397 = and i64 %t8396, -8
  %t8398 = inttoptr i64 %t8397 to ptr
  %t8399 = load i64, ptr %t8398
  %t8400 = inttoptr i64 %t8399 to ptr
  %t8401 = call fastcc i64%t8400(i64 %t8396, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1870
else1869:
  %t8402 = call i64 @rt_car(i64 %a0)
  br label %merge1870
merge1870:
  %t8403 = phi i64 [ %t8401, %then1868 ], [ %t8402, %else1869 ]
  %t8404 = load i64, ptr @"scheme.base:%check-binary-port"
  call void @rt_check_callable(i64 %t8404)
  %t8405 = and i64 %t8404, -8
  %t8406 = inttoptr i64 %t8405 to ptr
  %t8407 = load i64, ptr %t8406
  %t8408 = inttoptr i64 %t8407 to ptr
  %t8409 = musttail call fastcc i64 %t8408(i64 %t8404, i64 3, i64 %t8403, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8409
}

define fastcc i64 @"scheme.base:code:%byte-range"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8414 = icmp eq i64 %argc, 3
  br i1 %t8414, label %argok1872, label %arityerr1871
arityerr1871:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.557)
  unreachable
argok1872:
  %t8415 = call i64 @rt_bytevector_length(i64 %a1)
  %t8416 = call i64 @rt_pair_p(i64 %a2)
  %t8417 = icmp ne i64 %t8416, 1
  br i1 %t8417, label %then1873, label %else1874
then1873:
  %t8418 = call i64 @rt_cdr(i64 %a2)
  %t8419 = call i64 @rt_pair_p(i64 %t8418)
  br label %merge1875
else1874:
  br label %merge1875
merge1875:
  %t8420 = phi i64 [ %t8419, %then1873 ], [ 1, %else1874 ]
  %t8421 = icmp ne i64 %t8420, 1
  br i1 %t8421, label %then1876, label %else1877
then1876:
  %t8422 = load i64, ptr @"scheme.base:cadr"
  call void @rt_check_callable(i64 %t8422)
  %t8423 = and i64 %t8422, -8
  %t8424 = inttoptr i64 %t8423 to ptr
  %t8425 = load i64, ptr %t8424
  %t8426 = inttoptr i64 %t8425 to ptr
  %t8427 = call fastcc i64%t8426(i64 %t8422, i64 1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1878
else1877:
  br label %merge1878
merge1878:
  %t8428 = phi i64 [ %t8427, %then1876 ], [ 0, %else1877 ]
  %t8429 = call i64 @rt_pair_p(i64 %a2)
  %t8430 = icmp ne i64 %t8429, 1
  br i1 %t8430, label %then1879, label %else1880
then1879:
  %t8431 = call i64 @rt_cdr(i64 %a2)
  %t8432 = call i64 @rt_pair_p(i64 %t8431)
  %t8433 = icmp ne i64 %t8432, 1
  br i1 %t8433, label %then1882, label %else1883
then1882:
  %t8434 = load i64, ptr @"scheme.base:cddr"
  call void @rt_check_callable(i64 %t8434)
  %t8435 = and i64 %t8434, -8
  %t8436 = inttoptr i64 %t8435 to ptr
  %t8437 = load i64, ptr %t8436
  %t8438 = inttoptr i64 %t8437 to ptr
  %t8439 = call fastcc i64%t8438(i64 %t8434, i64 1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8440 = call i64 @rt_pair_p(i64 %t8439)
  br label %merge1884
else1883:
  br label %merge1884
merge1884:
  %t8441 = phi i64 [ %t8440, %then1882 ], [ 1, %else1883 ]
  br label %merge1881
else1880:
  br label %merge1881
merge1881:
  %t8442 = phi i64 [ %t8441, %merge1884 ], [ 1, %else1880 ]
  %t8443 = icmp ne i64 %t8442, 1
  br i1 %t8443, label %then1885, label %else1886
then1885:
  %t8444 = load i64, ptr @"emit.internal:caddr"
  %t8445 = call fastcc i64 @"emit.internal:code:caddr"(i64 %t8444, i64 1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1887
else1886:
  br label %merge1887
merge1887:
  %t8446 = phi i64 [ %t8445, %then1885 ], [ %t8415, %else1886 ]
  %t8447 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t8447)
  %t8448 = and i64 %t8447, -8
  %t8449 = inttoptr i64 %t8448 to ptr
  %t8450 = load i64, ptr %t8449
  %t8451 = inttoptr i64 %t8450 to ptr
  %t8452 = call fastcc i64%t8451(i64 %t8447, i64 1, i64 %t8428, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8453 = icmp ne i64 %t8452, 1
  br i1 %t8453, label %then1888, label %else1889
then1888:
  %t8454 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t8454)
  %t8455 = and i64 %t8454, -8
  %t8456 = inttoptr i64 %t8455 to ptr
  %t8457 = load i64, ptr %t8456
  %t8458 = inttoptr i64 %t8457 to ptr
  %t8459 = call fastcc i64%t8458(i64 %t8454, i64 1, i64 %t8446, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8460 = icmp ne i64 %t8459, 1
  br i1 %t8460, label %then1891, label %else1892
then1891:
  %t8461 = or i64 0, %t8428
  %t8462 = and i64 %t8461, 7
  %t8463 = icmp eq i64 %t8462, 0
  br i1 %t8463, label %fixfast1894, label %fixslow1895
fixfast1894:
  %t8464 = icmp slt i64 0, %t8428
  %t8465 = select i1 %t8464, i64 257, i64 1
  br label %fixmerge1896
fixslow1895:
  %t8466 = call i64 @rt_lt(i64 0, i64 %t8428)
  br label %fixmerge1896
fixmerge1896:
  %t8467 = phi i64 [ %t8465, %fixfast1894 ], [ %t8466, %fixslow1895 ]
  %t8468 = icmp ne i64 %t8467, 1
  br i1 %t8468, label %then1897, label %else1898
then1897:
  br label %merge1899
else1898:
  %t8469 = or i64 0, %t8428
  %t8470 = and i64 %t8469, 7
  %t8471 = icmp eq i64 %t8470, 0
  br i1 %t8471, label %fixfast1900, label %fixslow1901
fixfast1900:
  %t8472 = icmp eq i64 0, %t8428
  %t8473 = select i1 %t8472, i64 257, i64 1
  br label %fixmerge1902
fixslow1901:
  %t8474 = call i64 @rt_num_eq(i64 0, i64 %t8428)
  br label %fixmerge1902
fixmerge1902:
  %t8475 = phi i64 [ %t8473, %fixfast1900 ], [ %t8474, %fixslow1901 ]
  br label %merge1899
merge1899:
  %t8476 = phi i64 [ 257, %then1897 ], [ %t8475, %fixmerge1902 ]
  %t8477 = icmp ne i64 %t8476, 1
  br i1 %t8477, label %then1903, label %else1904
then1903:
  %t8478 = or i64 %t8428, %t8446
  %t8479 = and i64 %t8478, 7
  %t8480 = icmp eq i64 %t8479, 0
  br i1 %t8480, label %fixfast1906, label %fixslow1907
fixfast1906:
  %t8481 = icmp slt i64 %t8428, %t8446
  %t8482 = select i1 %t8481, i64 257, i64 1
  br label %fixmerge1908
fixslow1907:
  %t8483 = call i64 @rt_lt(i64 %t8428, i64 %t8446)
  br label %fixmerge1908
fixmerge1908:
  %t8484 = phi i64 [ %t8482, %fixfast1906 ], [ %t8483, %fixslow1907 ]
  %t8485 = icmp ne i64 %t8484, 1
  br i1 %t8485, label %then1909, label %else1910
then1909:
  br label %merge1911
else1910:
  %t8486 = or i64 %t8428, %t8446
  %t8487 = and i64 %t8486, 7
  %t8488 = icmp eq i64 %t8487, 0
  br i1 %t8488, label %fixfast1912, label %fixslow1913
fixfast1912:
  %t8489 = icmp eq i64 %t8428, %t8446
  %t8490 = select i1 %t8489, i64 257, i64 1
  br label %fixmerge1914
fixslow1913:
  %t8491 = call i64 @rt_num_eq(i64 %t8428, i64 %t8446)
  br label %fixmerge1914
fixmerge1914:
  %t8492 = phi i64 [ %t8490, %fixfast1912 ], [ %t8491, %fixslow1913 ]
  br label %merge1911
merge1911:
  %t8493 = phi i64 [ 257, %then1909 ], [ %t8492, %fixmerge1914 ]
  %t8494 = icmp ne i64 %t8493, 1
  br i1 %t8494, label %then1915, label %else1916
then1915:
  %t8495 = or i64 %t8446, %t8415
  %t8496 = and i64 %t8495, 7
  %t8497 = icmp eq i64 %t8496, 0
  br i1 %t8497, label %fixfast1918, label %fixslow1919
fixfast1918:
  %t8498 = icmp slt i64 %t8446, %t8415
  %t8499 = select i1 %t8498, i64 257, i64 1
  br label %fixmerge1920
fixslow1919:
  %t8500 = call i64 @rt_lt(i64 %t8446, i64 %t8415)
  br label %fixmerge1920
fixmerge1920:
  %t8501 = phi i64 [ %t8499, %fixfast1918 ], [ %t8500, %fixslow1919 ]
  %t8502 = icmp ne i64 %t8501, 1
  br i1 %t8502, label %then1921, label %else1922
then1921:
  br label %merge1923
else1922:
  %t8503 = or i64 %t8446, %t8415
  %t8504 = and i64 %t8503, 7
  %t8505 = icmp eq i64 %t8504, 0
  br i1 %t8505, label %fixfast1924, label %fixslow1925
fixfast1924:
  %t8506 = icmp eq i64 %t8446, %t8415
  %t8507 = select i1 %t8506, i64 257, i64 1
  br label %fixmerge1926
fixslow1925:
  %t8508 = call i64 @rt_num_eq(i64 %t8446, i64 %t8415)
  br label %fixmerge1926
fixmerge1926:
  %t8509 = phi i64 [ %t8507, %fixfast1924 ], [ %t8508, %fixslow1925 ]
  br label %merge1923
merge1923:
  %t8510 = phi i64 [ 257, %then1921 ], [ %t8509, %fixmerge1926 ]
  br label %merge1917
else1916:
  br label %merge1917
merge1917:
  %t8511 = phi i64 [ %t8510, %merge1923 ], [ 1, %else1916 ]
  br label %merge1905
else1904:
  br label %merge1905
merge1905:
  %t8512 = phi i64 [ %t8511, %merge1917 ], [ 1, %else1904 ]
  br label %merge1893
else1892:
  br label %merge1893
merge1893:
  %t8513 = phi i64 [ %t8512, %merge1905 ], [ 1, %else1892 ]
  br label %merge1890
else1889:
  br label %merge1890
merge1890:
  %t8514 = phi i64 [ %t8513, %merge1893 ], [ 1, %else1889 ]
  %t8515 = icmp ne i64 %t8514, 1
  br i1 %t8515, label %then1927, label %else1928
then1927:
  %t8516 = call i64 @rt_cons(i64 %t8428, i64 %t8446)
  ret i64 %t8516
else1928:
  %t8517 = call i64 @rt_make_string(ptr @.str.lit.558, i64 19)
  %t8518 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8518)
  %t8519 = and i64 %t8518, -8
  %t8520 = inttoptr i64 %t8519 to ptr
  %t8521 = load i64, ptr %t8520
  %t8522 = inttoptr i64 %t8521 to ptr
  %t8523 = musttail call fastcc i64 %t8522(i64 %t8518, i64 5, i64 %a0, i64 %t8517, i64 %t8428, i64 %t8446, i64 %t8415, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8523
}

define fastcc i64 @"scheme.base:code:open-input-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8528 = icmp eq i64 %argc, 1
  br i1 %t8528, label %argok1930, label %arityerr1929
arityerr1929:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.560)
  unreachable
argok1930:
  %t8529 = call i64 @rt_bytevector_p(i64 %a0)
  %t8530 = icmp ne i64 %t8529, 1
  br i1 %t8530, label %then1931, label %else1932
then1931:
  %t8531 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t8531)
  %t8532 = and i64 %t8531, -8
  %t8533 = inttoptr i64 %t8532 to ptr
  %t8534 = load i64, ptr %t8533
  %t8535 = inttoptr i64 %t8534 to ptr
  %t8536 = call fastcc i64%t8535(i64 %t8531, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8537 = load i64, ptr @"emit.internal:%make-binary-port"
  %t8538 = musttail call fastcc i64 @"emit.internal:code:%make-binary-port"(i64 %t8537, i64 4, i64 257, i64 %t8536, i64 0, i64 257, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8538
else1932:
  %t8539 = call i64 @rt_intern(ptr @.str.sym.561)
  %t8540 = call i64 @rt_make_string(ptr @.str.lit.562, i64 16)
  %t8541 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8541)
  %t8542 = and i64 %t8541, -8
  %t8543 = inttoptr i64 %t8542 to ptr
  %t8544 = load i64, ptr %t8543
  %t8545 = inttoptr i64 %t8544 to ptr
  %t8546 = musttail call fastcc i64 %t8545(i64 %t8541, i64 3, i64 %t8539, i64 %t8540, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8546
}

define fastcc i64 @"scheme.base:code:open-output-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8551 = icmp eq i64 %argc, 0
  br i1 %t8551, label %argok1934, label %arityerr1933
arityerr1933:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.564)
  unreachable
argok1934:
  %t8552 = call i64 @rt_make_bytevector(i64 128, i64 0)
  %t8553 = load i64, ptr @"emit.internal:%make-binary-port"
  %t8554 = musttail call fastcc i64 @"emit.internal:code:%make-binary-port"(i64 %t8553, i64 4, i64 1, i64 %t8552, i64 0, i64 257, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8554
}

define fastcc i64 @"scheme.base:code:get-output-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8559 = icmp eq i64 %argc, 1
  br i1 %t8559, label %argok1936, label %arityerr1935
arityerr1935:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.566)
  unreachable
argok1936:
  %t8560 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8560)
  %t8561 = and i64 %t8560, -8
  %t8562 = inttoptr i64 %t8561 to ptr
  %t8563 = load i64, ptr %t8562
  %t8564 = inttoptr i64 %t8563 to ptr
  %t8565 = call fastcc i64%t8564(i64 %t8560, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8566 = icmp ne i64 %t8565, 1
  br i1 %t8566, label %then1937, label %else1938
then1937:
  %t8567 = call i64 @rt_record_ref(i64 %a0, i64 56)
  %t8568 = icmp ne i64 %t8567, 1
  br i1 %t8568, label %then1940, label %else1941
then1940:
  %t8569 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t8570 = call i64 @rt_eq_p(i64 %t8569, i64 257)
  br label %merge1942
else1941:
  br label %merge1942
merge1942:
  %t8571 = phi i64 [ %t8570, %then1940 ], [ 1, %else1941 ]
  br label %merge1939
else1938:
  br label %merge1939
merge1939:
  %t8572 = phi i64 [ %t8571, %merge1942 ], [ 1, %else1938 ]
  %t8573 = icmp ne i64 %t8572, 1
  br i1 %t8573, label %then1943, label %else1944
then1943:
  %t8574 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t8575 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t8576 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t8576)
  %t8577 = and i64 %t8576, -8
  %t8578 = inttoptr i64 %t8577 to ptr
  %t8579 = load i64, ptr %t8578
  %t8580 = inttoptr i64 %t8579 to ptr
  %t8581 = musttail call fastcc i64 %t8580(i64 %t8576, i64 3, i64 %t8574, i64 0, i64 %t8575, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8581
else1944:
  %t8582 = call i64 @rt_intern(ptr @.str.sym.567)
  %t8583 = call i64 @rt_make_string(ptr @.str.lit.568, i64 29)
  %t8584 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8584)
  %t8585 = and i64 %t8584, -8
  %t8586 = inttoptr i64 %t8585 to ptr
  %t8587 = load i64, ptr %t8586
  %t8588 = inttoptr i64 %t8587 to ptr
  %t8589 = musttail call fastcc i64 %t8588(i64 %t8584, i64 3, i64 %t8582, i64 %t8583, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8589
}

define fastcc i64 @"scheme.base:code:%byte-at-eof?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8594 = icmp eq i64 %argc, 1
  br i1 %t8594, label %argok1946, label %arityerr1945
arityerr1945:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.570)
  unreachable
argok1946:
  %t8595 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t8596 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t8597 = call i64 @rt_bytevector_length(i64 %t8596)
  %t8598 = or i64 %t8597, %t8595
  %t8599 = and i64 %t8598, 7
  %t8600 = icmp eq i64 %t8599, 0
  br i1 %t8600, label %fixfast1947, label %fixslow1948
fixfast1947:
  %t8601 = icmp slt i64 %t8597, %t8595
  %t8602 = select i1 %t8601, i64 257, i64 1
  br label %fixmerge1949
fixslow1948:
  %t8603 = call i64 @rt_lt(i64 %t8597, i64 %t8595)
  br label %fixmerge1949
fixmerge1949:
  %t8604 = phi i64 [ %t8602, %fixfast1947 ], [ %t8603, %fixslow1948 ]
  %t8605 = icmp ne i64 %t8604, 1
  br i1 %t8605, label %then1950, label %else1951
then1950:
  ret i64 257
else1951:
  %t8606 = or i64 %t8595, %t8597
  %t8607 = and i64 %t8606, 7
  %t8608 = icmp eq i64 %t8607, 0
  br i1 %t8608, label %fixfast1952, label %fixslow1953
fixfast1952:
  %t8609 = icmp eq i64 %t8595, %t8597
  %t8610 = select i1 %t8609, i64 257, i64 1
  br label %fixmerge1954
fixslow1953:
  %t8611 = call i64 @rt_num_eq(i64 %t8595, i64 %t8597)
  br label %fixmerge1954
fixmerge1954:
  %t8612 = phi i64 [ %t8610, %fixfast1952 ], [ %t8611, %fixslow1953 ]
  ret i64 %t8612
}

define fastcc i64 @"scheme.base:code:read-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8617 = icmp sge i64 %argc, 0
  br i1 %t8617, label %argok1956, label %arityerr1955
arityerr1955:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.572)
  unreachable
argok1956:
  %t8618 = call ptr @rt_alloc_words(i64 8)
  %t8619 = getelementptr i64, ptr %t8618, i64 0
  store i64 %a0, ptr %t8619
  %t8620 = getelementptr i64, ptr %t8618, i64 1
  store i64 %a1, ptr %t8620
  %t8621 = getelementptr i64, ptr %t8618, i64 2
  store i64 %a2, ptr %t8621
  %t8622 = getelementptr i64, ptr %t8618, i64 3
  store i64 %a3, ptr %t8622
  %t8623 = getelementptr i64, ptr %t8618, i64 4
  store i64 %a4, ptr %t8623
  %t8624 = getelementptr i64, ptr %t8618, i64 5
  store i64 %a5, ptr %t8624
  %t8625 = getelementptr i64, ptr %t8618, i64 6
  store i64 %a6, ptr %t8625
  %t8626 = getelementptr i64, ptr %t8618, i64 7
  store i64 %a7, ptr %t8626
  %t8627 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t8618, ptr %overflow)
  %t8628 = call i64 @rt_intern(ptr @.str.sym.573)
  %t8629 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8629)
  %t8630 = and i64 %t8629, -8
  %t8631 = inttoptr i64 %t8630 to ptr
  %t8632 = load i64, ptr %t8631
  %t8633 = inttoptr i64 %t8632 to ptr
  %t8634 = call fastcc i64%t8633(i64 %t8629, i64 2, i64 %t8627, i64 %t8628, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8635 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8635)
  %t8636 = and i64 %t8635, -8
  %t8637 = inttoptr i64 %t8636 to ptr
  %t8638 = load i64, ptr %t8637
  %t8639 = inttoptr i64 %t8638 to ptr
  %t8640 = call fastcc i64%t8639(i64 %t8635, i64 1, i64 %t8634, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8641 = icmp ne i64 %t8640, 1
  br i1 %t8641, label %then1957, label %else1958
then1957:
  %t8642 = call i64 @rt_eof_object()
  ret i64 %t8642
else1958:
  %t8643 = call i64 @rt_record_ref(i64 %t8634, i64 24)
  %t8644 = or i64 %t8643, 8
  %t8645 = and i64 %t8644, 7
  %t8646 = icmp eq i64 %t8645, 0
  br i1 %t8646, label %fixfast1959, label %fixslow1960
fixfast1959:
  %t8647 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8643, i64 8)
  %t8648 = extractvalue {i64, i1} %t8647, 0
  %t8649 = extractvalue {i64, i1} %t8647, 1
  br i1 %t8649, label %fixslow1960, label %fixmerge1961
fixslow1960:
  %t8650 = call i64 @rt_add(i64 %t8643, i64 8)
  br label %fixmerge1961
fixmerge1961:
  %t8651 = phi i64 [ %t8648, %fixfast1959 ], [ %t8650, %fixslow1960 ]
  %t8652 = call i64 @rt_record_set(i64 %t8634, i64 24, i64 %t8651)
  %t8653 = call i64 @rt_record_ref(i64 %t8634, i64 16)
  %t8654 = call i64 @rt_bytevector_u8_ref(i64 %t8653, i64 %t8643)
  ret i64 %t8654
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8655 = call i64 @rt_intern(ptr @.str.sym.573)
  %t8656 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8656)
  %t8657 = and i64 %t8656, -8
  %t8658 = inttoptr i64 %t8657 to ptr
  %t8659 = load i64, ptr %t8658
  %t8660 = inttoptr i64 %t8659 to ptr
  %t8661 = call fastcc i64%t8660(i64 %t8656, i64 2, i64 2, i64 %t8655, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8662 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8662)
  %t8663 = and i64 %t8662, -8
  %t8664 = inttoptr i64 %t8663 to ptr
  %t8665 = load i64, ptr %t8664
  %t8666 = inttoptr i64 %t8665 to ptr
  %t8667 = call fastcc i64%t8666(i64 %t8662, i64 1, i64 %t8661, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8668 = icmp ne i64 %t8667, 1
  br i1 %t8668, label %then1962, label %else1963
then1962:
  %t8669 = call i64 @rt_eof_object()
  ret i64 %t8669
else1963:
  %t8670 = call i64 @rt_record_ref(i64 %t8661, i64 24)
  %t8671 = or i64 %t8670, 8
  %t8672 = and i64 %t8671, 7
  %t8673 = icmp eq i64 %t8672, 0
  br i1 %t8673, label %fixfast1964, label %fixslow1965
fixfast1964:
  %t8674 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8670, i64 8)
  %t8675 = extractvalue {i64, i1} %t8674, 0
  %t8676 = extractvalue {i64, i1} %t8674, 1
  br i1 %t8676, label %fixslow1965, label %fixmerge1966
fixslow1965:
  %t8677 = call i64 @rt_add(i64 %t8670, i64 8)
  br label %fixmerge1966
fixmerge1966:
  %t8678 = phi i64 [ %t8675, %fixfast1964 ], [ %t8677, %fixslow1965 ]
  %t8679 = call i64 @rt_record_set(i64 %t8661, i64 24, i64 %t8678)
  %t8680 = call i64 @rt_record_ref(i64 %t8661, i64 16)
  %t8681 = call i64 @rt_bytevector_u8_ref(i64 %t8680, i64 %t8670)
  ret i64 %t8681
}

define fastcc i64 @"scheme.base:code:peek-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8686 = icmp sge i64 %argc, 0
  br i1 %t8686, label %argok1968, label %arityerr1967
arityerr1967:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.575)
  unreachable
argok1968:
  %t8687 = call ptr @rt_alloc_words(i64 8)
  %t8688 = getelementptr i64, ptr %t8687, i64 0
  store i64 %a0, ptr %t8688
  %t8689 = getelementptr i64, ptr %t8687, i64 1
  store i64 %a1, ptr %t8689
  %t8690 = getelementptr i64, ptr %t8687, i64 2
  store i64 %a2, ptr %t8690
  %t8691 = getelementptr i64, ptr %t8687, i64 3
  store i64 %a3, ptr %t8691
  %t8692 = getelementptr i64, ptr %t8687, i64 4
  store i64 %a4, ptr %t8692
  %t8693 = getelementptr i64, ptr %t8687, i64 5
  store i64 %a5, ptr %t8693
  %t8694 = getelementptr i64, ptr %t8687, i64 6
  store i64 %a6, ptr %t8694
  %t8695 = getelementptr i64, ptr %t8687, i64 7
  store i64 %a7, ptr %t8695
  %t8696 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t8687, ptr %overflow)
  %t8697 = call i64 @rt_intern(ptr @.str.sym.576)
  %t8698 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8698)
  %t8699 = and i64 %t8698, -8
  %t8700 = inttoptr i64 %t8699 to ptr
  %t8701 = load i64, ptr %t8700
  %t8702 = inttoptr i64 %t8701 to ptr
  %t8703 = call fastcc i64%t8702(i64 %t8698, i64 2, i64 %t8696, i64 %t8697, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8704 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8704)
  %t8705 = and i64 %t8704, -8
  %t8706 = inttoptr i64 %t8705 to ptr
  %t8707 = load i64, ptr %t8706
  %t8708 = inttoptr i64 %t8707 to ptr
  %t8709 = call fastcc i64%t8708(i64 %t8704, i64 1, i64 %t8703, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8710 = icmp ne i64 %t8709, 1
  br i1 %t8710, label %then1969, label %else1970
then1969:
  %t8711 = call i64 @rt_eof_object()
  ret i64 %t8711
else1970:
  %t8712 = call i64 @rt_record_ref(i64 %t8703, i64 16)
  %t8713 = call i64 @rt_record_ref(i64 %t8703, i64 24)
  %t8714 = call i64 @rt_bytevector_u8_ref(i64 %t8712, i64 %t8713)
  ret i64 %t8714
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cpeek-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8715 = call i64 @rt_intern(ptr @.str.sym.576)
  %t8716 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8716)
  %t8717 = and i64 %t8716, -8
  %t8718 = inttoptr i64 %t8717 to ptr
  %t8719 = load i64, ptr %t8718
  %t8720 = inttoptr i64 %t8719 to ptr
  %t8721 = call fastcc i64%t8720(i64 %t8716, i64 2, i64 2, i64 %t8715, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8722 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8722)
  %t8723 = and i64 %t8722, -8
  %t8724 = inttoptr i64 %t8723 to ptr
  %t8725 = load i64, ptr %t8724
  %t8726 = inttoptr i64 %t8725 to ptr
  %t8727 = call fastcc i64%t8726(i64 %t8722, i64 1, i64 %t8721, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8728 = icmp ne i64 %t8727, 1
  br i1 %t8728, label %then1971, label %else1972
then1971:
  %t8729 = call i64 @rt_eof_object()
  ret i64 %t8729
else1972:
  %t8730 = call i64 @rt_record_ref(i64 %t8721, i64 16)
  %t8731 = call i64 @rt_record_ref(i64 %t8721, i64 24)
  %t8732 = call i64 @rt_bytevector_u8_ref(i64 %t8730, i64 %t8731)
  ret i64 %t8732
}

define fastcc i64 @"scheme.base:code:read-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8737 = icmp sge i64 %argc, 1
  br i1 %t8737, label %argok1974, label %arityerr1973
arityerr1973:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.578)
  unreachable
argok1974:
  %t8738 = call ptr @rt_alloc_words(i64 8)
  %t8739 = getelementptr i64, ptr %t8738, i64 0
  store i64 %a0, ptr %t8739
  %t8740 = getelementptr i64, ptr %t8738, i64 1
  store i64 %a1, ptr %t8740
  %t8741 = getelementptr i64, ptr %t8738, i64 2
  store i64 %a2, ptr %t8741
  %t8742 = getelementptr i64, ptr %t8738, i64 3
  store i64 %a3, ptr %t8742
  %t8743 = getelementptr i64, ptr %t8738, i64 4
  store i64 %a4, ptr %t8743
  %t8744 = getelementptr i64, ptr %t8738, i64 5
  store i64 %a5, ptr %t8744
  %t8745 = getelementptr i64, ptr %t8738, i64 6
  store i64 %a6, ptr %t8745
  %t8746 = getelementptr i64, ptr %t8738, i64 7
  store i64 %a7, ptr %t8746
  %t8747 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t8738, ptr %overflow)
  %t8748 = call i64 @rt_intern(ptr @.str.sym.579)
  %t8749 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8749)
  %t8750 = and i64 %t8749, -8
  %t8751 = inttoptr i64 %t8750 to ptr
  %t8752 = load i64, ptr %t8751
  %t8753 = inttoptr i64 %t8752 to ptr
  %t8754 = call fastcc i64%t8753(i64 %t8749, i64 2, i64 %t8747, i64 %t8748, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8755 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8755)
  %t8756 = and i64 %t8755, -8
  %t8757 = inttoptr i64 %t8756 to ptr
  %t8758 = load i64, ptr %t8757
  %t8759 = inttoptr i64 %t8758 to ptr
  %t8760 = call fastcc i64%t8759(i64 %t8755, i64 1, i64 %t8754, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8761 = icmp ne i64 %t8760, 1
  br i1 %t8761, label %then1975, label %else1976
then1975:
  %t8762 = call i64 @rt_eof_object()
  ret i64 %t8762
else1976:
  %t8763 = call i64 @rt_record_ref(i64 %t8754, i64 16)
  %t8764 = call i64 @rt_record_ref(i64 %t8754, i64 24)
  %t8765 = or i64 %t8764, %a0
  %t8766 = and i64 %t8765, 7
  %t8767 = icmp eq i64 %t8766, 0
  br i1 %t8767, label %fixfast1977, label %fixslow1978
fixfast1977:
  %t8768 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8764, i64 %a0)
  %t8769 = extractvalue {i64, i1} %t8768, 0
  %t8770 = extractvalue {i64, i1} %t8768, 1
  br i1 %t8770, label %fixslow1978, label %fixmerge1979
fixslow1978:
  %t8771 = call i64 @rt_add(i64 %t8764, i64 %a0)
  br label %fixmerge1979
fixmerge1979:
  %t8772 = phi i64 [ %t8769, %fixfast1977 ], [ %t8771, %fixslow1978 ]
  %t8773 = call i64 @rt_bytevector_length(i64 %t8763)
  %t8774 = load i64, ptr @"scheme.base:min"
  call void @rt_check_callable(i64 %t8774)
  %t8775 = and i64 %t8774, -8
  %t8776 = inttoptr i64 %t8775 to ptr
  %t8777 = load i64, ptr %t8776
  %t8778 = inttoptr i64 %t8777 to ptr
  %t8779 = call fastcc i64%t8778(i64 %t8774, i64 2, i64 %t8772, i64 %t8773, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8780 = call i64 @rt_record_set(i64 %t8754, i64 24, i64 %t8779)
  %t8781 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t8781)
  %t8782 = and i64 %t8781, -8
  %t8783 = inttoptr i64 %t8782 to ptr
  %t8784 = load i64, ptr %t8783
  %t8785 = inttoptr i64 %t8784 to ptr
  %t8786 = musttail call fastcc i64 %t8785(i64 %t8781, i64 3, i64 %t8763, i64 %t8764, i64 %t8779, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8786
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8787 = call i64 @rt_intern(ptr @.str.sym.579)
  %t8788 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8788)
  %t8789 = and i64 %t8788, -8
  %t8790 = inttoptr i64 %t8789 to ptr
  %t8791 = load i64, ptr %t8790
  %t8792 = inttoptr i64 %t8791 to ptr
  %t8793 = call fastcc i64%t8792(i64 %t8788, i64 2, i64 2, i64 %t8787, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8794 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8794)
  %t8795 = and i64 %t8794, -8
  %t8796 = inttoptr i64 %t8795 to ptr
  %t8797 = load i64, ptr %t8796
  %t8798 = inttoptr i64 %t8797 to ptr
  %t8799 = call fastcc i64%t8798(i64 %t8794, i64 1, i64 %t8793, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8800 = icmp ne i64 %t8799, 1
  br i1 %t8800, label %then1980, label %else1981
then1980:
  %t8801 = call i64 @rt_eof_object()
  ret i64 %t8801
else1981:
  %t8802 = call i64 @rt_record_ref(i64 %t8793, i64 16)
  %t8803 = call i64 @rt_record_ref(i64 %t8793, i64 24)
  %t8804 = or i64 %t8803, %a0
  %t8805 = and i64 %t8804, 7
  %t8806 = icmp eq i64 %t8805, 0
  br i1 %t8806, label %fixfast1982, label %fixslow1983
fixfast1982:
  %t8807 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8803, i64 %a0)
  %t8808 = extractvalue {i64, i1} %t8807, 0
  %t8809 = extractvalue {i64, i1} %t8807, 1
  br i1 %t8809, label %fixslow1983, label %fixmerge1984
fixslow1983:
  %t8810 = call i64 @rt_add(i64 %t8803, i64 %a0)
  br label %fixmerge1984
fixmerge1984:
  %t8811 = phi i64 [ %t8808, %fixfast1982 ], [ %t8810, %fixslow1983 ]
  %t8812 = call i64 @rt_bytevector_length(i64 %t8802)
  %t8813 = load i64, ptr @"scheme.base:min"
  call void @rt_check_callable(i64 %t8813)
  %t8814 = and i64 %t8813, -8
  %t8815 = inttoptr i64 %t8814 to ptr
  %t8816 = load i64, ptr %t8815
  %t8817 = inttoptr i64 %t8816 to ptr
  %t8818 = call fastcc i64%t8817(i64 %t8813, i64 2, i64 %t8811, i64 %t8812, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8819 = call i64 @rt_record_set(i64 %t8793, i64 24, i64 %t8818)
  %t8820 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t8820)
  %t8821 = and i64 %t8820, -8
  %t8822 = inttoptr i64 %t8821 to ptr
  %t8823 = load i64, ptr %t8822
  %t8824 = inttoptr i64 %t8823 to ptr
  %t8825 = musttail call fastcc i64 %t8824(i64 %t8820, i64 3, i64 %t8802, i64 %t8803, i64 %t8818, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8825
}

define fastcc i64 @"scheme.base:code:read-bytevector!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8830 = icmp sge i64 %argc, 1
  br i1 %t8830, label %argok1986, label %arityerr1985
arityerr1985:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.581)
  unreachable
argok1986:
  %t8831 = call ptr @rt_alloc_words(i64 8)
  %t8832 = getelementptr i64, ptr %t8831, i64 0
  store i64 %a0, ptr %t8832
  %t8833 = getelementptr i64, ptr %t8831, i64 1
  store i64 %a1, ptr %t8833
  %t8834 = getelementptr i64, ptr %t8831, i64 2
  store i64 %a2, ptr %t8834
  %t8835 = getelementptr i64, ptr %t8831, i64 3
  store i64 %a3, ptr %t8835
  %t8836 = getelementptr i64, ptr %t8831, i64 4
  store i64 %a4, ptr %t8836
  %t8837 = getelementptr i64, ptr %t8831, i64 5
  store i64 %a5, ptr %t8837
  %t8838 = getelementptr i64, ptr %t8831, i64 6
  store i64 %a6, ptr %t8838
  %t8839 = getelementptr i64, ptr %t8831, i64 7
  store i64 %a7, ptr %t8839
  %t8840 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t8831, ptr %overflow)
  %t8841 = call i64 @rt_pair_p(i64 %t8840)
  %t8842 = icmp ne i64 %t8841, 1
  br i1 %t8842, label %then1987, label %else1988
then1987:
  %t8843 = call i64 @rt_car(i64 %t8840)
  %t8844 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t8844)
  %t8845 = and i64 %t8844, -8
  %t8846 = inttoptr i64 %t8845 to ptr
  %t8847 = load i64, ptr %t8846
  %t8848 = inttoptr i64 %t8847 to ptr
  %t8849 = call fastcc i64%t8848(i64 %t8844, i64 1, i64 %t8843, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1989
else1988:
  br label %merge1989
merge1989:
  %t8850 = phi i64 [ %t8849, %then1987 ], [ 2, %else1988 ]
  %t8851 = call i64 @rt_intern(ptr @.str.sym.582)
  %t8852 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8852)
  %t8853 = and i64 %t8852, -8
  %t8854 = inttoptr i64 %t8853 to ptr
  %t8855 = load i64, ptr %t8854
  %t8856 = inttoptr i64 %t8855 to ptr
  %t8857 = call fastcc i64%t8856(i64 %t8852, i64 2, i64 %t8850, i64 %t8851, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8858 = call i64 @rt_intern(ptr @.str.sym.582)
  %t8859 = load i64, ptr @"scheme.base:%byte-range"
  call void @rt_check_callable(i64 %t8859)
  %t8860 = and i64 %t8859, -8
  %t8861 = inttoptr i64 %t8860 to ptr
  %t8862 = load i64, ptr %t8861
  %t8863 = inttoptr i64 %t8862 to ptr
  %t8864 = call fastcc i64%t8863(i64 %t8859, i64 3, i64 %t8858, i64 %a0, i64 %t8840, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8865 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8865)
  %t8866 = and i64 %t8865, -8
  %t8867 = inttoptr i64 %t8866 to ptr
  %t8868 = load i64, ptr %t8867
  %t8869 = inttoptr i64 %t8868 to ptr
  %t8870 = call fastcc i64%t8869(i64 %t8865, i64 1, i64 %t8857, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8871 = icmp ne i64 %t8870, 1
  br i1 %t8871, label %then1990, label %else1991
then1990:
  %t8872 = call i64 @rt_car(i64 %t8864)
  %t8873 = call i64 @rt_cdr(i64 %t8864)
  %t8874 = or i64 %t8872, %t8873
  %t8875 = and i64 %t8874, 7
  %t8876 = icmp eq i64 %t8875, 0
  br i1 %t8876, label %fixfast1993, label %fixslow1994
fixfast1993:
  %t8877 = icmp slt i64 %t8872, %t8873
  %t8878 = select i1 %t8877, i64 257, i64 1
  br label %fixmerge1995
fixslow1994:
  %t8879 = call i64 @rt_lt(i64 %t8872, i64 %t8873)
  br label %fixmerge1995
fixmerge1995:
  %t8880 = phi i64 [ %t8878, %fixfast1993 ], [ %t8879, %fixslow1994 ]
  br label %merge1992
else1991:
  br label %merge1992
merge1992:
  %t8881 = phi i64 [ %t8880, %fixmerge1995 ], [ 1, %else1991 ]
  %t8882 = icmp ne i64 %t8881, 1
  br i1 %t8882, label %then1996, label %else1997
then1996:
  %t8883 = call i64 @rt_eof_object()
  ret i64 %t8883
else1997:
  %t8884 = call i64 @rt_record_ref(i64 %t8857, i64 16)
  %t8885 = call i64 @rt_record_ref(i64 %t8857, i64 24)
  %t8886 = call i64 @rt_cdr(i64 %t8864)
  %t8887 = call i64 @rt_car(i64 %t8864)
  %t8888 = or i64 %t8886, %t8887
  %t8889 = and i64 %t8888, 7
  %t8890 = icmp eq i64 %t8889, 0
  br i1 %t8890, label %fixfast1998, label %fixslow1999
fixfast1998:
  %t8891 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t8886, i64 %t8887)
  %t8892 = extractvalue {i64, i1} %t8891, 0
  %t8893 = extractvalue {i64, i1} %t8891, 1
  br i1 %t8893, label %fixslow1999, label %fixmerge2000
fixslow1999:
  %t8894 = call i64 @rt_sub(i64 %t8886, i64 %t8887)
  br label %fixmerge2000
fixmerge2000:
  %t8895 = phi i64 [ %t8892, %fixfast1998 ], [ %t8894, %fixslow1999 ]
  %t8896 = call i64 @rt_bytevector_length(i64 %t8884)
  %t8897 = or i64 %t8896, %t8885
  %t8898 = and i64 %t8897, 7
  %t8899 = icmp eq i64 %t8898, 0
  br i1 %t8899, label %fixfast2001, label %fixslow2002
fixfast2001:
  %t8900 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t8896, i64 %t8885)
  %t8901 = extractvalue {i64, i1} %t8900, 0
  %t8902 = extractvalue {i64, i1} %t8900, 1
  br i1 %t8902, label %fixslow2002, label %fixmerge2003
fixslow2002:
  %t8903 = call i64 @rt_sub(i64 %t8896, i64 %t8885)
  br label %fixmerge2003
fixmerge2003:
  %t8904 = phi i64 [ %t8901, %fixfast2001 ], [ %t8903, %fixslow2002 ]
  %t8905 = load i64, ptr @"scheme.base:min"
  call void @rt_check_callable(i64 %t8905)
  %t8906 = and i64 %t8905, -8
  %t8907 = inttoptr i64 %t8906 to ptr
  %t8908 = load i64, ptr %t8907
  %t8909 = inttoptr i64 %t8908 to ptr
  %t8910 = call fastcc i64%t8909(i64 %t8905, i64 2, i64 %t8895, i64 %t8904, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8911 = call i64 @rt_car(i64 %t8864)
  %t8912 = or i64 %t8885, %t8910
  %t8913 = and i64 %t8912, 7
  %t8914 = icmp eq i64 %t8913, 0
  br i1 %t8914, label %fixfast2004, label %fixslow2005
fixfast2004:
  %t8915 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8885, i64 %t8910)
  %t8916 = extractvalue {i64, i1} %t8915, 0
  %t8917 = extractvalue {i64, i1} %t8915, 1
  br i1 %t8917, label %fixslow2005, label %fixmerge2006
fixslow2005:
  %t8918 = call i64 @rt_add(i64 %t8885, i64 %t8910)
  br label %fixmerge2006
fixmerge2006:
  %t8919 = phi i64 [ %t8916, %fixfast2004 ], [ %t8918, %fixslow2005 ]
  %t8920 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t8920)
  %t8921 = and i64 %t8920, -8
  %t8922 = inttoptr i64 %t8921 to ptr
  %t8923 = load i64, ptr %t8922
  %t8924 = inttoptr i64 %t8923 to ptr
  %t8925 = call fastcc i64%t8924(i64 %t8920, i64 5, i64 %a0, i64 %t8911, i64 %t8884, i64 %t8885, i64 %t8919, i64 0, i64 0, i64 0, ptr null)
  %t8926 = or i64 %t8885, %t8910
  %t8927 = and i64 %t8926, 7
  %t8928 = icmp eq i64 %t8927, 0
  br i1 %t8928, label %fixfast2007, label %fixslow2008
fixfast2007:
  %t8929 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8885, i64 %t8910)
  %t8930 = extractvalue {i64, i1} %t8929, 0
  %t8931 = extractvalue {i64, i1} %t8929, 1
  br i1 %t8931, label %fixslow2008, label %fixmerge2009
fixslow2008:
  %t8932 = call i64 @rt_add(i64 %t8885, i64 %t8910)
  br label %fixmerge2009
fixmerge2009:
  %t8933 = phi i64 [ %t8930, %fixfast2007 ], [ %t8932, %fixslow2008 ]
  %t8934 = call i64 @rt_record_set(i64 %t8857, i64 24, i64 %t8933)
  ret i64 %t8910
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-bytevector!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8935 = call i64 @rt_pair_p(i64 2)
  %t8936 = icmp ne i64 %t8935, 1
  br i1 %t8936, label %then2010, label %else2011
then2010:
  %t8937 = call i64 @rt_car(i64 2)
  %t8938 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t8938)
  %t8939 = and i64 %t8938, -8
  %t8940 = inttoptr i64 %t8939 to ptr
  %t8941 = load i64, ptr %t8940
  %t8942 = inttoptr i64 %t8941 to ptr
  %t8943 = call fastcc i64%t8942(i64 %t8938, i64 1, i64 %t8937, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2012
else2011:
  br label %merge2012
merge2012:
  %t8944 = phi i64 [ %t8943, %then2010 ], [ 2, %else2011 ]
  %t8945 = call i64 @rt_intern(ptr @.str.sym.582)
  %t8946 = load i64, ptr @"scheme.base:%binary-input-arg"
  call void @rt_check_callable(i64 %t8946)
  %t8947 = and i64 %t8946, -8
  %t8948 = inttoptr i64 %t8947 to ptr
  %t8949 = load i64, ptr %t8948
  %t8950 = inttoptr i64 %t8949 to ptr
  %t8951 = call fastcc i64%t8950(i64 %t8946, i64 2, i64 %t8944, i64 %t8945, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8952 = call i64 @rt_intern(ptr @.str.sym.582)
  %t8953 = load i64, ptr @"scheme.base:%byte-range"
  call void @rt_check_callable(i64 %t8953)
  %t8954 = and i64 %t8953, -8
  %t8955 = inttoptr i64 %t8954 to ptr
  %t8956 = load i64, ptr %t8955
  %t8957 = inttoptr i64 %t8956 to ptr
  %t8958 = call fastcc i64%t8957(i64 %t8953, i64 3, i64 %t8952, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8959 = load i64, ptr @"scheme.base:%byte-at-eof?"
  call void @rt_check_callable(i64 %t8959)
  %t8960 = and i64 %t8959, -8
  %t8961 = inttoptr i64 %t8960 to ptr
  %t8962 = load i64, ptr %t8961
  %t8963 = inttoptr i64 %t8962 to ptr
  %t8964 = call fastcc i64%t8963(i64 %t8959, i64 1, i64 %t8951, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8965 = icmp ne i64 %t8964, 1
  br i1 %t8965, label %then2013, label %else2014
then2013:
  %t8966 = call i64 @rt_car(i64 %t8958)
  %t8967 = call i64 @rt_cdr(i64 %t8958)
  %t8968 = or i64 %t8966, %t8967
  %t8969 = and i64 %t8968, 7
  %t8970 = icmp eq i64 %t8969, 0
  br i1 %t8970, label %fixfast2016, label %fixslow2017
fixfast2016:
  %t8971 = icmp slt i64 %t8966, %t8967
  %t8972 = select i1 %t8971, i64 257, i64 1
  br label %fixmerge2018
fixslow2017:
  %t8973 = call i64 @rt_lt(i64 %t8966, i64 %t8967)
  br label %fixmerge2018
fixmerge2018:
  %t8974 = phi i64 [ %t8972, %fixfast2016 ], [ %t8973, %fixslow2017 ]
  br label %merge2015
else2014:
  br label %merge2015
merge2015:
  %t8975 = phi i64 [ %t8974, %fixmerge2018 ], [ 1, %else2014 ]
  %t8976 = icmp ne i64 %t8975, 1
  br i1 %t8976, label %then2019, label %else2020
then2019:
  %t8977 = call i64 @rt_eof_object()
  ret i64 %t8977
else2020:
  %t8978 = call i64 @rt_record_ref(i64 %t8951, i64 16)
  %t8979 = call i64 @rt_record_ref(i64 %t8951, i64 24)
  %t8980 = call i64 @rt_cdr(i64 %t8958)
  %t8981 = call i64 @rt_car(i64 %t8958)
  %t8982 = or i64 %t8980, %t8981
  %t8983 = and i64 %t8982, 7
  %t8984 = icmp eq i64 %t8983, 0
  br i1 %t8984, label %fixfast2021, label %fixslow2022
fixfast2021:
  %t8985 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t8980, i64 %t8981)
  %t8986 = extractvalue {i64, i1} %t8985, 0
  %t8987 = extractvalue {i64, i1} %t8985, 1
  br i1 %t8987, label %fixslow2022, label %fixmerge2023
fixslow2022:
  %t8988 = call i64 @rt_sub(i64 %t8980, i64 %t8981)
  br label %fixmerge2023
fixmerge2023:
  %t8989 = phi i64 [ %t8986, %fixfast2021 ], [ %t8988, %fixslow2022 ]
  %t8990 = call i64 @rt_bytevector_length(i64 %t8978)
  %t8991 = or i64 %t8990, %t8979
  %t8992 = and i64 %t8991, 7
  %t8993 = icmp eq i64 %t8992, 0
  br i1 %t8993, label %fixfast2024, label %fixslow2025
fixfast2024:
  %t8994 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t8990, i64 %t8979)
  %t8995 = extractvalue {i64, i1} %t8994, 0
  %t8996 = extractvalue {i64, i1} %t8994, 1
  br i1 %t8996, label %fixslow2025, label %fixmerge2026
fixslow2025:
  %t8997 = call i64 @rt_sub(i64 %t8990, i64 %t8979)
  br label %fixmerge2026
fixmerge2026:
  %t8998 = phi i64 [ %t8995, %fixfast2024 ], [ %t8997, %fixslow2025 ]
  %t8999 = load i64, ptr @"scheme.base:min"
  call void @rt_check_callable(i64 %t8999)
  %t9000 = and i64 %t8999, -8
  %t9001 = inttoptr i64 %t9000 to ptr
  %t9002 = load i64, ptr %t9001
  %t9003 = inttoptr i64 %t9002 to ptr
  %t9004 = call fastcc i64%t9003(i64 %t8999, i64 2, i64 %t8989, i64 %t8998, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9005 = call i64 @rt_car(i64 %t8958)
  %t9006 = or i64 %t8979, %t9004
  %t9007 = and i64 %t9006, 7
  %t9008 = icmp eq i64 %t9007, 0
  br i1 %t9008, label %fixfast2027, label %fixslow2028
fixfast2027:
  %t9009 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8979, i64 %t9004)
  %t9010 = extractvalue {i64, i1} %t9009, 0
  %t9011 = extractvalue {i64, i1} %t9009, 1
  br i1 %t9011, label %fixslow2028, label %fixmerge2029
fixslow2028:
  %t9012 = call i64 @rt_add(i64 %t8979, i64 %t9004)
  br label %fixmerge2029
fixmerge2029:
  %t9013 = phi i64 [ %t9010, %fixfast2027 ], [ %t9012, %fixslow2028 ]
  %t9014 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t9014)
  %t9015 = and i64 %t9014, -8
  %t9016 = inttoptr i64 %t9015 to ptr
  %t9017 = load i64, ptr %t9016
  %t9018 = inttoptr i64 %t9017 to ptr
  %t9019 = call fastcc i64%t9018(i64 %t9014, i64 5, i64 %a0, i64 %t9005, i64 %t8978, i64 %t8979, i64 %t9013, i64 0, i64 0, i64 0, ptr null)
  %t9020 = or i64 %t8979, %t9004
  %t9021 = and i64 %t9020, 7
  %t9022 = icmp eq i64 %t9021, 0
  br i1 %t9022, label %fixfast2030, label %fixslow2031
fixfast2030:
  %t9023 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8979, i64 %t9004)
  %t9024 = extractvalue {i64, i1} %t9023, 0
  %t9025 = extractvalue {i64, i1} %t9023, 1
  br i1 %t9025, label %fixslow2031, label %fixmerge2032
fixslow2031:
  %t9026 = call i64 @rt_add(i64 %t8979, i64 %t9004)
  br label %fixmerge2032
fixmerge2032:
  %t9027 = phi i64 [ %t9024, %fixfast2030 ], [ %t9026, %fixslow2031 ]
  %t9028 = call i64 @rt_record_set(i64 %t8951, i64 24, i64 %t9027)
  ret i64 %t9004
}

define fastcc i64 @"scheme.base:code:%byte-reserve!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9033 = icmp eq i64 %argc, 2
  br i1 %t9033, label %argok2034, label %arityerr2033
arityerr2033:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.584)
  unreachable
argok2034:
  %t9034 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t9035 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t9036 = or i64 %t9035, %a1
  %t9037 = and i64 %t9036, 7
  %t9038 = icmp eq i64 %t9037, 0
  br i1 %t9038, label %fixfast2035, label %fixslow2036
fixfast2035:
  %t9039 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9035, i64 %a1)
  %t9040 = extractvalue {i64, i1} %t9039, 0
  %t9041 = extractvalue {i64, i1} %t9039, 1
  br i1 %t9041, label %fixslow2036, label %fixmerge2037
fixslow2036:
  %t9042 = call i64 @rt_add(i64 %t9035, i64 %a1)
  br label %fixmerge2037
fixmerge2037:
  %t9043 = phi i64 [ %t9040, %fixfast2035 ], [ %t9042, %fixslow2036 ]
  %t9044 = call i64 @rt_bytevector_length(i64 %t9034)
  %t9045 = or i64 %t9044, %t9043
  %t9046 = and i64 %t9045, 7
  %t9047 = icmp eq i64 %t9046, 0
  br i1 %t9047, label %fixfast2038, label %fixslow2039
fixfast2038:
  %t9048 = icmp slt i64 %t9044, %t9043
  %t9049 = select i1 %t9048, i64 257, i64 1
  br label %fixmerge2040
fixslow2039:
  %t9050 = call i64 @rt_lt(i64 %t9044, i64 %t9043)
  br label %fixmerge2040
fixmerge2040:
  %t9051 = phi i64 [ %t9049, %fixfast2038 ], [ %t9050, %fixslow2039 ]
  %t9052 = icmp ne i64 %t9051, 1
  br i1 %t9052, label %then2041, label %else2042
then2041:
  %t9053 = call i64 @rt_bytevector_length(i64 %t9034)
  %t9054 = or i64 16, %t9053
  %t9055 = and i64 %t9054, 7
  %t9056 = icmp eq i64 %t9055, 0
  br i1 %t9056, label %fixfast2043, label %fixslow2044
fixfast2043:
  %t9057 = ashr i64 16, 3
  %t9058 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t9057, i64 %t9053)
  %t9059 = extractvalue {i64, i1} %t9058, 0
  %t9060 = extractvalue {i64, i1} %t9058, 1
  br i1 %t9060, label %fixslow2044, label %fixmerge2045
fixslow2044:
  %t9061 = call i64 @rt_mul(i64 16, i64 %t9053)
  br label %fixmerge2045
fixmerge2045:
  %t9062 = phi i64 [ %t9059, %fixfast2043 ], [ %t9061, %fixslow2044 ]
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
else2042:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:write-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9081 = icmp sge i64 %argc, 1
  br i1 %t9081, label %argok2047, label %arityerr2046
arityerr2046:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.586)
  unreachable
argok2047:
  %t9082 = call ptr @rt_alloc_words(i64 8)
  %t9083 = getelementptr i64, ptr %t9082, i64 0
  store i64 %a0, ptr %t9083
  %t9084 = getelementptr i64, ptr %t9082, i64 1
  store i64 %a1, ptr %t9084
  %t9085 = getelementptr i64, ptr %t9082, i64 2
  store i64 %a2, ptr %t9085
  %t9086 = getelementptr i64, ptr %t9082, i64 3
  store i64 %a3, ptr %t9086
  %t9087 = getelementptr i64, ptr %t9082, i64 4
  store i64 %a4, ptr %t9087
  %t9088 = getelementptr i64, ptr %t9082, i64 5
  store i64 %a5, ptr %t9088
  %t9089 = getelementptr i64, ptr %t9082, i64 6
  store i64 %a6, ptr %t9089
  %t9090 = getelementptr i64, ptr %t9082, i64 7
  store i64 %a7, ptr %t9090
  %t9091 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t9082, ptr %overflow)
  %t9092 = call i64 @rt_intern(ptr @.str.sym.587)
  %t9093 = load i64, ptr @"scheme.base:%binary-output-arg"
  call void @rt_check_callable(i64 %t9093)
  %t9094 = and i64 %t9093, -8
  %t9095 = inttoptr i64 %t9094 to ptr
  %t9096 = load i64, ptr %t9095
  %t9097 = inttoptr i64 %t9096 to ptr
  %t9098 = call fastcc i64%t9097(i64 %t9093, i64 2, i64 %t9091, i64 %t9092, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9099 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t9099)
  %t9100 = and i64 %t9099, -8
  %t9101 = inttoptr i64 %t9100 to ptr
  %t9102 = load i64, ptr %t9101
  %t9103 = inttoptr i64 %t9102 to ptr
  %t9104 = call fastcc i64%t9103(i64 %t9099, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9105 = icmp ne i64 %t9104, 1
  br i1 %t9105, label %then2048, label %else2049
then2048:
  %t9106 = or i64 0, %a0
  %t9107 = and i64 %t9106, 7
  %t9108 = icmp eq i64 %t9107, 0
  br i1 %t9108, label %fixfast2051, label %fixslow2052
fixfast2051:
  %t9109 = icmp slt i64 0, %a0
  %t9110 = select i1 %t9109, i64 257, i64 1
  br label %fixmerge2053
fixslow2052:
  %t9111 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge2053
fixmerge2053:
  %t9112 = phi i64 [ %t9110, %fixfast2051 ], [ %t9111, %fixslow2052 ]
  %t9113 = icmp ne i64 %t9112, 1
  br i1 %t9113, label %then2054, label %else2055
then2054:
  br label %merge2056
else2055:
  %t9114 = or i64 0, %a0
  %t9115 = and i64 %t9114, 7
  %t9116 = icmp eq i64 %t9115, 0
  br i1 %t9116, label %fixfast2057, label %fixslow2058
fixfast2057:
  %t9117 = icmp eq i64 0, %a0
  %t9118 = select i1 %t9117, i64 257, i64 1
  br label %fixmerge2059
fixslow2058:
  %t9119 = call i64 @rt_num_eq(i64 0, i64 %a0)
  br label %fixmerge2059
fixmerge2059:
  %t9120 = phi i64 [ %t9118, %fixfast2057 ], [ %t9119, %fixslow2058 ]
  br label %merge2056
merge2056:
  %t9121 = phi i64 [ 257, %then2054 ], [ %t9120, %fixmerge2059 ]
  %t9122 = icmp ne i64 %t9121, 1
  br i1 %t9122, label %then2060, label %else2061
then2060:
  %t9123 = or i64 %a0, 2040
  %t9124 = and i64 %t9123, 7
  %t9125 = icmp eq i64 %t9124, 0
  br i1 %t9125, label %fixfast2063, label %fixslow2064
fixfast2063:
  %t9126 = icmp slt i64 %a0, 2040
  %t9127 = select i1 %t9126, i64 257, i64 1
  br label %fixmerge2065
fixslow2064:
  %t9128 = call i64 @rt_lt(i64 %a0, i64 2040)
  br label %fixmerge2065
fixmerge2065:
  %t9129 = phi i64 [ %t9127, %fixfast2063 ], [ %t9128, %fixslow2064 ]
  %t9130 = icmp ne i64 %t9129, 1
  br i1 %t9130, label %then2066, label %else2067
then2066:
  br label %merge2068
else2067:
  %t9131 = or i64 %a0, 2040
  %t9132 = and i64 %t9131, 7
  %t9133 = icmp eq i64 %t9132, 0
  br i1 %t9133, label %fixfast2069, label %fixslow2070
fixfast2069:
  %t9134 = icmp eq i64 %a0, 2040
  %t9135 = select i1 %t9134, i64 257, i64 1
  br label %fixmerge2071
fixslow2070:
  %t9136 = call i64 @rt_num_eq(i64 %a0, i64 2040)
  br label %fixmerge2071
fixmerge2071:
  %t9137 = phi i64 [ %t9135, %fixfast2069 ], [ %t9136, %fixslow2070 ]
  br label %merge2068
merge2068:
  %t9138 = phi i64 [ 257, %then2066 ], [ %t9137, %fixmerge2071 ]
  br label %merge2062
else2061:
  br label %merge2062
merge2062:
  %t9139 = phi i64 [ %t9138, %merge2068 ], [ 1, %else2061 ]
  br label %merge2050
else2049:
  br label %merge2050
merge2050:
  %t9140 = phi i64 [ %t9139, %merge2062 ], [ 1, %else2049 ]
  %t9141 = call i64 @rt_not(i64 %t9140)
  %t9142 = icmp ne i64 %t9141, 1
  br i1 %t9142, label %then2072, label %else2073
then2072:
  %t9143 = call i64 @rt_intern(ptr @.str.sym.587)
  %t9144 = call i64 @rt_make_string(ptr @.str.lit.588, i64 10)
  %t9145 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9145)
  %t9146 = and i64 %t9145, -8
  %t9147 = inttoptr i64 %t9146 to ptr
  %t9148 = load i64, ptr %t9147
  %t9149 = inttoptr i64 %t9148 to ptr
  %t9150 = call fastcc i64%t9149(i64 %t9145, i64 3, i64 %t9143, i64 %t9144, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2074
else2073:
  br label %merge2074
merge2074:
  %t9151 = phi i64 [ %t9150, %then2072 ], [ 17, %else2073 ]
  %t9152 = load i64, ptr @"scheme.base:%byte-reserve!"
  call void @rt_check_callable(i64 %t9152)
  %t9153 = and i64 %t9152, -8
  %t9154 = inttoptr i64 %t9153 to ptr
  %t9155 = load i64, ptr %t9154
  %t9156 = inttoptr i64 %t9155 to ptr
  %t9157 = call fastcc i64%t9156(i64 %t9152, i64 2, i64 %t9098, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9158 = call i64 @rt_record_ref(i64 %t9098, i64 16)
  %t9159 = call i64 @rt_record_ref(i64 %t9098, i64 24)
  %t9160 = call i64 @rt_bytevector_u8_set(i64 %t9158, i64 %t9159, i64 %a0)
  %t9161 = call i64 @rt_record_ref(i64 %t9098, i64 24)
  %t9162 = or i64 %t9161, 8
  %t9163 = and i64 %t9162, 7
  %t9164 = icmp eq i64 %t9163, 0
  br i1 %t9164, label %fixfast2075, label %fixslow2076
fixfast2075:
  %t9165 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9161, i64 8)
  %t9166 = extractvalue {i64, i1} %t9165, 0
  %t9167 = extractvalue {i64, i1} %t9165, 1
  br i1 %t9167, label %fixslow2076, label %fixmerge2077
fixslow2076:
  %t9168 = call i64 @rt_add(i64 %t9161, i64 8)
  br label %fixmerge2077
fixmerge2077:
  %t9169 = phi i64 [ %t9166, %fixfast2075 ], [ %t9168, %fixslow2076 ]
  %t9170 = call i64 @rt_record_set(i64 %t9098, i64 24, i64 %t9169)
  ret i64 %t9170
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cwrite-u8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9171 = call i64 @rt_intern(ptr @.str.sym.587)
  %t9172 = load i64, ptr @"scheme.base:%binary-output-arg"
  call void @rt_check_callable(i64 %t9172)
  %t9173 = and i64 %t9172, -8
  %t9174 = inttoptr i64 %t9173 to ptr
  %t9175 = load i64, ptr %t9174
  %t9176 = inttoptr i64 %t9175 to ptr
  %t9177 = call fastcc i64%t9176(i64 %t9172, i64 2, i64 2, i64 %t9171, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9178 = load i64, ptr @"scheme.base:exact-integer?"
  call void @rt_check_callable(i64 %t9178)
  %t9179 = and i64 %t9178, -8
  %t9180 = inttoptr i64 %t9179 to ptr
  %t9181 = load i64, ptr %t9180
  %t9182 = inttoptr i64 %t9181 to ptr
  %t9183 = call fastcc i64%t9182(i64 %t9178, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9184 = icmp ne i64 %t9183, 1
  br i1 %t9184, label %then2078, label %else2079
then2078:
  %t9185 = or i64 0, %a0
  %t9186 = and i64 %t9185, 7
  %t9187 = icmp eq i64 %t9186, 0
  br i1 %t9187, label %fixfast2081, label %fixslow2082
fixfast2081:
  %t9188 = icmp slt i64 0, %a0
  %t9189 = select i1 %t9188, i64 257, i64 1
  br label %fixmerge2083
fixslow2082:
  %t9190 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge2083
fixmerge2083:
  %t9191 = phi i64 [ %t9189, %fixfast2081 ], [ %t9190, %fixslow2082 ]
  %t9192 = icmp ne i64 %t9191, 1
  br i1 %t9192, label %then2084, label %else2085
then2084:
  br label %merge2086
else2085:
  %t9193 = or i64 0, %a0
  %t9194 = and i64 %t9193, 7
  %t9195 = icmp eq i64 %t9194, 0
  br i1 %t9195, label %fixfast2087, label %fixslow2088
fixfast2087:
  %t9196 = icmp eq i64 0, %a0
  %t9197 = select i1 %t9196, i64 257, i64 1
  br label %fixmerge2089
fixslow2088:
  %t9198 = call i64 @rt_num_eq(i64 0, i64 %a0)
  br label %fixmerge2089
fixmerge2089:
  %t9199 = phi i64 [ %t9197, %fixfast2087 ], [ %t9198, %fixslow2088 ]
  br label %merge2086
merge2086:
  %t9200 = phi i64 [ 257, %then2084 ], [ %t9199, %fixmerge2089 ]
  %t9201 = icmp ne i64 %t9200, 1
  br i1 %t9201, label %then2090, label %else2091
then2090:
  %t9202 = or i64 %a0, 2040
  %t9203 = and i64 %t9202, 7
  %t9204 = icmp eq i64 %t9203, 0
  br i1 %t9204, label %fixfast2093, label %fixslow2094
fixfast2093:
  %t9205 = icmp slt i64 %a0, 2040
  %t9206 = select i1 %t9205, i64 257, i64 1
  br label %fixmerge2095
fixslow2094:
  %t9207 = call i64 @rt_lt(i64 %a0, i64 2040)
  br label %fixmerge2095
fixmerge2095:
  %t9208 = phi i64 [ %t9206, %fixfast2093 ], [ %t9207, %fixslow2094 ]
  %t9209 = icmp ne i64 %t9208, 1
  br i1 %t9209, label %then2096, label %else2097
then2096:
  br label %merge2098
else2097:
  %t9210 = or i64 %a0, 2040
  %t9211 = and i64 %t9210, 7
  %t9212 = icmp eq i64 %t9211, 0
  br i1 %t9212, label %fixfast2099, label %fixslow2100
fixfast2099:
  %t9213 = icmp eq i64 %a0, 2040
  %t9214 = select i1 %t9213, i64 257, i64 1
  br label %fixmerge2101
fixslow2100:
  %t9215 = call i64 @rt_num_eq(i64 %a0, i64 2040)
  br label %fixmerge2101
fixmerge2101:
  %t9216 = phi i64 [ %t9214, %fixfast2099 ], [ %t9215, %fixslow2100 ]
  br label %merge2098
merge2098:
  %t9217 = phi i64 [ 257, %then2096 ], [ %t9216, %fixmerge2101 ]
  br label %merge2092
else2091:
  br label %merge2092
merge2092:
  %t9218 = phi i64 [ %t9217, %merge2098 ], [ 1, %else2091 ]
  br label %merge2080
else2079:
  br label %merge2080
merge2080:
  %t9219 = phi i64 [ %t9218, %merge2092 ], [ 1, %else2079 ]
  %t9220 = call i64 @rt_not(i64 %t9219)
  %t9221 = icmp ne i64 %t9220, 1
  br i1 %t9221, label %then2102, label %else2103
then2102:
  %t9222 = call i64 @rt_intern(ptr @.str.sym.587)
  %t9223 = call i64 @rt_make_string(ptr @.str.lit.589, i64 10)
  %t9224 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9224)
  %t9225 = and i64 %t9224, -8
  %t9226 = inttoptr i64 %t9225 to ptr
  %t9227 = load i64, ptr %t9226
  %t9228 = inttoptr i64 %t9227 to ptr
  %t9229 = call fastcc i64%t9228(i64 %t9224, i64 3, i64 %t9222, i64 %t9223, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2104
else2103:
  br label %merge2104
merge2104:
  %t9230 = phi i64 [ %t9229, %then2102 ], [ 17, %else2103 ]
  %t9231 = load i64, ptr @"scheme.base:%byte-reserve!"
  call void @rt_check_callable(i64 %t9231)
  %t9232 = and i64 %t9231, -8
  %t9233 = inttoptr i64 %t9232 to ptr
  %t9234 = load i64, ptr %t9233
  %t9235 = inttoptr i64 %t9234 to ptr
  %t9236 = call fastcc i64%t9235(i64 %t9231, i64 2, i64 %t9177, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9237 = call i64 @rt_record_ref(i64 %t9177, i64 16)
  %t9238 = call i64 @rt_record_ref(i64 %t9177, i64 24)
  %t9239 = call i64 @rt_bytevector_u8_set(i64 %t9237, i64 %t9238, i64 %a0)
  %t9240 = call i64 @rt_record_ref(i64 %t9177, i64 24)
  %t9241 = or i64 %t9240, 8
  %t9242 = and i64 %t9241, 7
  %t9243 = icmp eq i64 %t9242, 0
  br i1 %t9243, label %fixfast2105, label %fixslow2106
fixfast2105:
  %t9244 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9240, i64 8)
  %t9245 = extractvalue {i64, i1} %t9244, 0
  %t9246 = extractvalue {i64, i1} %t9244, 1
  br i1 %t9246, label %fixslow2106, label %fixmerge2107
fixslow2106:
  %t9247 = call i64 @rt_add(i64 %t9240, i64 8)
  br label %fixmerge2107
fixmerge2107:
  %t9248 = phi i64 [ %t9245, %fixfast2105 ], [ %t9247, %fixslow2106 ]
  %t9249 = call i64 @rt_record_set(i64 %t9177, i64 24, i64 %t9248)
  ret i64 %t9249
}

define fastcc i64 @"scheme.base:code:write-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9254 = icmp sge i64 %argc, 1
  br i1 %t9254, label %argok2109, label %arityerr2108
arityerr2108:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.591)
  unreachable
argok2109:
  %t9255 = call ptr @rt_alloc_words(i64 8)
  %t9256 = getelementptr i64, ptr %t9255, i64 0
  store i64 %a0, ptr %t9256
  %t9257 = getelementptr i64, ptr %t9255, i64 1
  store i64 %a1, ptr %t9257
  %t9258 = getelementptr i64, ptr %t9255, i64 2
  store i64 %a2, ptr %t9258
  %t9259 = getelementptr i64, ptr %t9255, i64 3
  store i64 %a3, ptr %t9259
  %t9260 = getelementptr i64, ptr %t9255, i64 4
  store i64 %a4, ptr %t9260
  %t9261 = getelementptr i64, ptr %t9255, i64 5
  store i64 %a5, ptr %t9261
  %t9262 = getelementptr i64, ptr %t9255, i64 6
  store i64 %a6, ptr %t9262
  %t9263 = getelementptr i64, ptr %t9255, i64 7
  store i64 %a7, ptr %t9263
  %t9264 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t9255, ptr %overflow)
  %t9265 = call i64 @rt_pair_p(i64 %t9264)
  %t9266 = icmp ne i64 %t9265, 1
  br i1 %t9266, label %then2110, label %else2111
then2110:
  %t9267 = call i64 @rt_car(i64 %t9264)
  %t9268 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t9268)
  %t9269 = and i64 %t9268, -8
  %t9270 = inttoptr i64 %t9269 to ptr
  %t9271 = load i64, ptr %t9270
  %t9272 = inttoptr i64 %t9271 to ptr
  %t9273 = call fastcc i64%t9272(i64 %t9268, i64 1, i64 %t9267, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2112
else2111:
  br label %merge2112
merge2112:
  %t9274 = phi i64 [ %t9273, %then2110 ], [ 2, %else2111 ]
  %t9275 = call i64 @rt_intern(ptr @.str.sym.592)
  %t9276 = load i64, ptr @"scheme.base:%binary-output-arg"
  call void @rt_check_callable(i64 %t9276)
  %t9277 = and i64 %t9276, -8
  %t9278 = inttoptr i64 %t9277 to ptr
  %t9279 = load i64, ptr %t9278
  %t9280 = inttoptr i64 %t9279 to ptr
  %t9281 = call fastcc i64%t9280(i64 %t9276, i64 2, i64 %t9274, i64 %t9275, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9282 = call i64 @rt_intern(ptr @.str.sym.592)
  %t9283 = load i64, ptr @"scheme.base:%byte-range"
  call void @rt_check_callable(i64 %t9283)
  %t9284 = and i64 %t9283, -8
  %t9285 = inttoptr i64 %t9284 to ptr
  %t9286 = load i64, ptr %t9285
  %t9287 = inttoptr i64 %t9286 to ptr
  %t9288 = call fastcc i64%t9287(i64 %t9283, i64 3, i64 %t9282, i64 %a0, i64 %t9264, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9289 = call i64 @rt_cdr(i64 %t9288)
  %t9290 = call i64 @rt_car(i64 %t9288)
  %t9291 = or i64 %t9289, %t9290
  %t9292 = and i64 %t9291, 7
  %t9293 = icmp eq i64 %t9292, 0
  br i1 %t9293, label %fixfast2113, label %fixslow2114
fixfast2113:
  %t9294 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t9289, i64 %t9290)
  %t9295 = extractvalue {i64, i1} %t9294, 0
  %t9296 = extractvalue {i64, i1} %t9294, 1
  br i1 %t9296, label %fixslow2114, label %fixmerge2115
fixslow2114:
  %t9297 = call i64 @rt_sub(i64 %t9289, i64 %t9290)
  br label %fixmerge2115
fixmerge2115:
  %t9298 = phi i64 [ %t9295, %fixfast2113 ], [ %t9297, %fixslow2114 ]
  %t9299 = load i64, ptr @"scheme.base:%byte-reserve!"
  call void @rt_check_callable(i64 %t9299)
  %t9300 = and i64 %t9299, -8
  %t9301 = inttoptr i64 %t9300 to ptr
  %t9302 = load i64, ptr %t9301
  %t9303 = inttoptr i64 %t9302 to ptr
  %t9304 = call fastcc i64%t9303(i64 %t9299, i64 2, i64 %t9281, i64 %t9298, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9305 = call i64 @rt_record_ref(i64 %t9281, i64 16)
  %t9306 = call i64 @rt_record_ref(i64 %t9281, i64 24)
  %t9307 = call i64 @rt_car(i64 %t9288)
  %t9308 = call i64 @rt_cdr(i64 %t9288)
  %t9309 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t9309)
  %t9310 = and i64 %t9309, -8
  %t9311 = inttoptr i64 %t9310 to ptr
  %t9312 = load i64, ptr %t9311
  %t9313 = inttoptr i64 %t9312 to ptr
  %t9314 = call fastcc i64%t9313(i64 %t9309, i64 5, i64 %t9305, i64 %t9306, i64 %a0, i64 %t9307, i64 %t9308, i64 0, i64 0, i64 0, ptr null)
  %t9315 = call i64 @rt_record_ref(i64 %t9281, i64 24)
  %t9316 = or i64 %t9315, %t9298
  %t9317 = and i64 %t9316, 7
  %t9318 = icmp eq i64 %t9317, 0
  br i1 %t9318, label %fixfast2116, label %fixslow2117
fixfast2116:
  %t9319 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9315, i64 %t9298)
  %t9320 = extractvalue {i64, i1} %t9319, 0
  %t9321 = extractvalue {i64, i1} %t9319, 1
  br i1 %t9321, label %fixslow2117, label %fixmerge2118
fixslow2117:
  %t9322 = call i64 @rt_add(i64 %t9315, i64 %t9298)
  br label %fixmerge2118
fixmerge2118:
  %t9323 = phi i64 [ %t9320, %fixfast2116 ], [ %t9322, %fixslow2117 ]
  %t9324 = call i64 @rt_record_set(i64 %t9281, i64 24, i64 %t9323)
  ret i64 %t9324
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cwrite-bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9325 = call i64 @rt_pair_p(i64 2)
  %t9326 = icmp ne i64 %t9325, 1
  br i1 %t9326, label %then2119, label %else2120
then2119:
  %t9327 = call i64 @rt_car(i64 2)
  %t9328 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t9328)
  %t9329 = and i64 %t9328, -8
  %t9330 = inttoptr i64 %t9329 to ptr
  %t9331 = load i64, ptr %t9330
  %t9332 = inttoptr i64 %t9331 to ptr
  %t9333 = call fastcc i64%t9332(i64 %t9328, i64 1, i64 %t9327, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2121
else2120:
  br label %merge2121
merge2121:
  %t9334 = phi i64 [ %t9333, %then2119 ], [ 2, %else2120 ]
  %t9335 = call i64 @rt_intern(ptr @.str.sym.592)
  %t9336 = load i64, ptr @"scheme.base:%binary-output-arg"
  call void @rt_check_callable(i64 %t9336)
  %t9337 = and i64 %t9336, -8
  %t9338 = inttoptr i64 %t9337 to ptr
  %t9339 = load i64, ptr %t9338
  %t9340 = inttoptr i64 %t9339 to ptr
  %t9341 = call fastcc i64%t9340(i64 %t9336, i64 2, i64 %t9334, i64 %t9335, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9342 = call i64 @rt_intern(ptr @.str.sym.592)
  %t9343 = load i64, ptr @"scheme.base:%byte-range"
  call void @rt_check_callable(i64 %t9343)
  %t9344 = and i64 %t9343, -8
  %t9345 = inttoptr i64 %t9344 to ptr
  %t9346 = load i64, ptr %t9345
  %t9347 = inttoptr i64 %t9346 to ptr
  %t9348 = call fastcc i64%t9347(i64 %t9343, i64 3, i64 %t9342, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9349 = call i64 @rt_cdr(i64 %t9348)
  %t9350 = call i64 @rt_car(i64 %t9348)
  %t9351 = or i64 %t9349, %t9350
  %t9352 = and i64 %t9351, 7
  %t9353 = icmp eq i64 %t9352, 0
  br i1 %t9353, label %fixfast2122, label %fixslow2123
fixfast2122:
  %t9354 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t9349, i64 %t9350)
  %t9355 = extractvalue {i64, i1} %t9354, 0
  %t9356 = extractvalue {i64, i1} %t9354, 1
  br i1 %t9356, label %fixslow2123, label %fixmerge2124
fixslow2123:
  %t9357 = call i64 @rt_sub(i64 %t9349, i64 %t9350)
  br label %fixmerge2124
fixmerge2124:
  %t9358 = phi i64 [ %t9355, %fixfast2122 ], [ %t9357, %fixslow2123 ]
  %t9359 = load i64, ptr @"scheme.base:%byte-reserve!"
  call void @rt_check_callable(i64 %t9359)
  %t9360 = and i64 %t9359, -8
  %t9361 = inttoptr i64 %t9360 to ptr
  %t9362 = load i64, ptr %t9361
  %t9363 = inttoptr i64 %t9362 to ptr
  %t9364 = call fastcc i64%t9363(i64 %t9359, i64 2, i64 %t9341, i64 %t9358, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9365 = call i64 @rt_record_ref(i64 %t9341, i64 16)
  %t9366 = call i64 @rt_record_ref(i64 %t9341, i64 24)
  %t9367 = call i64 @rt_car(i64 %t9348)
  %t9368 = call i64 @rt_cdr(i64 %t9348)
  %t9369 = load i64, ptr @"scheme.base:bytevector-copy!"
  call void @rt_check_callable(i64 %t9369)
  %t9370 = and i64 %t9369, -8
  %t9371 = inttoptr i64 %t9370 to ptr
  %t9372 = load i64, ptr %t9371
  %t9373 = inttoptr i64 %t9372 to ptr
  %t9374 = call fastcc i64%t9373(i64 %t9369, i64 5, i64 %t9365, i64 %t9366, i64 %a0, i64 %t9367, i64 %t9368, i64 0, i64 0, i64 0, ptr null)
  %t9375 = call i64 @rt_record_ref(i64 %t9341, i64 24)
  %t9376 = or i64 %t9375, %t9358
  %t9377 = and i64 %t9376, 7
  %t9378 = icmp eq i64 %t9377, 0
  br i1 %t9378, label %fixfast2125, label %fixslow2126
fixfast2125:
  %t9379 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9375, i64 %t9358)
  %t9380 = extractvalue {i64, i1} %t9379, 0
  %t9381 = extractvalue {i64, i1} %t9379, 1
  br i1 %t9381, label %fixslow2126, label %fixmerge2127
fixslow2126:
  %t9382 = call i64 @rt_add(i64 %t9375, i64 %t9358)
  br label %fixmerge2127
fixmerge2127:
  %t9383 = phi i64 [ %t9380, %fixfast2125 ], [ %t9382, %fixslow2126 ]
  %t9384 = call i64 @rt_record_set(i64 %t9341, i64 24, i64 %t9383)
  ret i64 %t9384
}

define fastcc i64 @"scheme.base:code:%flush-binary-file"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9389 = icmp eq i64 %argc, 1
  br i1 %t9389, label %argok2129, label %arityerr2128
arityerr2128:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.594)
  unreachable
argok2129:
  %t9390 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t9391 = call i64 @rt_string_p(i64 %t9390)
  %t9392 = icmp ne i64 %t9391, 1
  br i1 %t9392, label %then2130, label %else2131
then2130:
  %t9393 = call i64 @rt_record_ref(i64 %a0, i64 16)
  %t9394 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t9395 = call i64 @rt_write_file_bytes(i64 %t9390, i64 %t9393, i64 %t9394)
  %t9396 = call i64 @rt_not(i64 %t9395)
  %t9397 = icmp ne i64 %t9396, 1
  br i1 %t9397, label %then2132, label %else2133
then2132:
  %t9398 = call i64 @rt_intern(ptr @.str.sym.527)
  %t9399 = call i64 @rt_make_string(ptr @.str.lit.595, i64 17)
  %t9400 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9400)
  %t9401 = and i64 %t9400, -8
  %t9402 = inttoptr i64 %t9401 to ptr
  %t9403 = load i64, ptr %t9402
  %t9404 = inttoptr i64 %t9403 to ptr
  %t9405 = musttail call fastcc i64 %t9404(i64 %t9400, i64 3, i64 %t9398, i64 %t9399, i64 %t9390, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9405
else2133:
  ret i64 17
else2131:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:string->utf8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9410 = icmp sge i64 %argc, 1
  br i1 %t9410, label %argok2135, label %arityerr2134
arityerr2134:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.597)
  unreachable
argok2135:
  %t9411 = call ptr @rt_alloc_words(i64 8)
  %t9412 = getelementptr i64, ptr %t9411, i64 0
  store i64 %a0, ptr %t9412
  %t9413 = getelementptr i64, ptr %t9411, i64 1
  store i64 %a1, ptr %t9413
  %t9414 = getelementptr i64, ptr %t9411, i64 2
  store i64 %a2, ptr %t9414
  %t9415 = getelementptr i64, ptr %t9411, i64 3
  store i64 %a3, ptr %t9415
  %t9416 = getelementptr i64, ptr %t9411, i64 4
  store i64 %a4, ptr %t9416
  %t9417 = getelementptr i64, ptr %t9411, i64 5
  store i64 %a5, ptr %t9417
  %t9418 = getelementptr i64, ptr %t9411, i64 6
  store i64 %a6, ptr %t9418
  %t9419 = getelementptr i64, ptr %t9411, i64 7
  store i64 %a7, ptr %t9419
  %t9420 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t9411, ptr %overflow)
  %t9421 = call i64 @rt_null_p(i64 %t9420)
  %t9422 = icmp ne i64 %t9421, 1
  br i1 %t9422, label %then2136, label %else2137
then2136:
  br label %merge2138
else2137:
  %t9423 = call i64 @rt_car(i64 %t9420)
  %t9424 = call i64 @rt_cdr(i64 %t9420)
  %t9425 = call i64 @rt_pair_p(i64 %t9424)
  %t9426 = icmp ne i64 %t9425, 1
  br i1 %t9426, label %then2139, label %else2140
then2139:
  %t9427 = load i64, ptr @"scheme.base:cadr"
  call void @rt_check_callable(i64 %t9427)
  %t9428 = and i64 %t9427, -8
  %t9429 = inttoptr i64 %t9428 to ptr
  %t9430 = load i64, ptr %t9429
  %t9431 = inttoptr i64 %t9430 to ptr
  %t9432 = call fastcc i64%t9431(i64 %t9427, i64 1, i64 %t9420, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2141
else2140:
  %t9433 = call i64 @rt_string_length(i64 %a0)
  br label %merge2141
merge2141:
  %t9434 = phi i64 [ %t9432, %then2139 ], [ %t9433, %else2140 ]
  %t9435 = call i64 @rt_substring(i64 %a0, i64 %t9423, i64 %t9434)
  br label %merge2138
merge2138:
  %t9436 = phi i64 [ %a0, %then2136 ], [ %t9435, %merge2141 ]
  %t9437 = call i64 @rt_string_to_utf8(i64 %t9436)
  ret i64 %t9437
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->utf8"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9438 = call i64 @rt_null_p(i64 2)
  %t9439 = icmp ne i64 %t9438, 1
  br i1 %t9439, label %then2142, label %else2143
then2142:
  br label %merge2144
else2143:
  %t9440 = call i64 @rt_car(i64 2)
  %t9441 = call i64 @rt_cdr(i64 2)
  %t9442 = call i64 @rt_pair_p(i64 %t9441)
  %t9443 = icmp ne i64 %t9442, 1
  br i1 %t9443, label %then2145, label %else2146
then2145:
  %t9444 = load i64, ptr @"scheme.base:cadr"
  call void @rt_check_callable(i64 %t9444)
  %t9445 = and i64 %t9444, -8
  %t9446 = inttoptr i64 %t9445 to ptr
  %t9447 = load i64, ptr %t9446
  %t9448 = inttoptr i64 %t9447 to ptr
  %t9449 = call fastcc i64%t9448(i64 %t9444, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge2147
else2146:
  %t9450 = call i64 @rt_string_length(i64 %a0)
  br label %merge2147
merge2147:
  %t9451 = phi i64 [ %t9449, %then2145 ], [ %t9450, %else2146 ]
  %t9452 = call i64 @rt_substring(i64 %a0, i64 %t9440, i64 %t9451)
  br label %merge2144
merge2144:
  %t9453 = phi i64 [ %a0, %then2142 ], [ %t9452, %merge2147 ]
  %t9454 = call i64 @rt_string_to_utf8(i64 %t9453)
  ret i64 %t9454
}

define fastcc i64 @"scheme.base:code:utf8->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9459 = icmp sge i64 %argc, 1
  br i1 %t9459, label %argok2149, label %arityerr2148
arityerr2148:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.599)
  unreachable
argok2149:
  %t9460 = call ptr @rt_alloc_words(i64 8)
  %t9461 = getelementptr i64, ptr %t9460, i64 0
  store i64 %a0, ptr %t9461
  %t9462 = getelementptr i64, ptr %t9460, i64 1
  store i64 %a1, ptr %t9462
  %t9463 = getelementptr i64, ptr %t9460, i64 2
  store i64 %a2, ptr %t9463
  %t9464 = getelementptr i64, ptr %t9460, i64 3
  store i64 %a3, ptr %t9464
  %t9465 = getelementptr i64, ptr %t9460, i64 4
  store i64 %a4, ptr %t9465
  %t9466 = getelementptr i64, ptr %t9460, i64 5
  store i64 %a5, ptr %t9466
  %t9467 = getelementptr i64, ptr %t9460, i64 6
  store i64 %a6, ptr %t9467
  %t9468 = getelementptr i64, ptr %t9460, i64 7
  store i64 %a7, ptr %t9468
  %t9469 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t9460, ptr %overflow)
  %t9470 = call i64 @rt_null_p(i64 %t9469)
  %t9471 = icmp ne i64 %t9470, 1
  br i1 %t9471, label %then2150, label %else2151
then2150:
  br label %merge2152
else2151:
  %t9472 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t9472)
  %t9473 = and i64 %t9472, -8
  %t9474 = inttoptr i64 %t9473 to ptr
  %t9475 = load i64, ptr %t9474
  %t9476 = inttoptr i64 %t9475 to ptr
  %t9477 = call ptr @rt_alloc_words(i64 1)
  %t9478 = getelementptr i64, ptr %t9477, i64 0
  store i64 %a0, ptr %t9478
  %t9479 = call i64 @rt_list_length(i64 %t9469)
  %t9480 = add i64 1, %t9479
  %t9481 = call ptr @rt_apply_argv(i64 1, ptr %t9477, i64 %t9469, i64 8)
  %t9493 = getelementptr i64, ptr %t9481, i64 0
  %t9485 = load i64, ptr %t9493
  %t9494 = getelementptr i64, ptr %t9481, i64 1
  %t9486 = load i64, ptr %t9494
  %t9495 = getelementptr i64, ptr %t9481, i64 2
  %t9487 = load i64, ptr %t9495
  %t9496 = getelementptr i64, ptr %t9481, i64 3
  %t9488 = load i64, ptr %t9496
  %t9497 = getelementptr i64, ptr %t9481, i64 4
  %t9489 = load i64, ptr %t9497
  %t9498 = getelementptr i64, ptr %t9481, i64 5
  %t9490 = load i64, ptr %t9498
  %t9499 = getelementptr i64, ptr %t9481, i64 6
  %t9491 = load i64, ptr %t9499
  %t9500 = getelementptr i64, ptr %t9481, i64 7
  %t9492 = load i64, ptr %t9500
  %t9482 = icmp sgt i64 %t9480, 8
  %t9483 = getelementptr i64, ptr %t9481, i64 8
  %t9484 = select i1 %t9482, ptr %t9483, ptr null
  %t9501 = call fastcc i64%t9476(i64 %t9472, i64 %t9480, i64 %t9485, i64 %t9486, i64 %t9487, i64 %t9488, i64 %t9489, i64 %t9490, i64 %t9491, i64 %t9492, ptr %t9484)
  br label %merge2152
merge2152:
  %t9502 = phi i64 [ %a0, %then2150 ], [ %t9501, %else2151 ]
  %t9503 = call i64 @rt_utf8_to_string(i64 %t9502)
  ret i64 %t9503
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cutf8->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9504 = call i64 @rt_null_p(i64 2)
  %t9505 = icmp ne i64 %t9504, 1
  br i1 %t9505, label %then2153, label %else2154
then2153:
  br label %merge2155
else2154:
  %t9506 = load i64, ptr @"scheme.base:bytevector-copy"
  call void @rt_check_callable(i64 %t9506)
  %t9507 = and i64 %t9506, -8
  %t9508 = inttoptr i64 %t9507 to ptr
  %t9509 = load i64, ptr %t9508
  %t9510 = inttoptr i64 %t9509 to ptr
  %t9511 = call ptr @rt_alloc_words(i64 1)
  %t9512 = getelementptr i64, ptr %t9511, i64 0
  store i64 %a0, ptr %t9512
  %t9513 = call i64 @rt_list_length(i64 2)
  %t9514 = add i64 1, %t9513
  %t9515 = call ptr @rt_apply_argv(i64 1, ptr %t9511, i64 2, i64 8)
  %t9527 = getelementptr i64, ptr %t9515, i64 0
  %t9519 = load i64, ptr %t9527
  %t9528 = getelementptr i64, ptr %t9515, i64 1
  %t9520 = load i64, ptr %t9528
  %t9529 = getelementptr i64, ptr %t9515, i64 2
  %t9521 = load i64, ptr %t9529
  %t9530 = getelementptr i64, ptr %t9515, i64 3
  %t9522 = load i64, ptr %t9530
  %t9531 = getelementptr i64, ptr %t9515, i64 4
  %t9523 = load i64, ptr %t9531
  %t9532 = getelementptr i64, ptr %t9515, i64 5
  %t9524 = load i64, ptr %t9532
  %t9533 = getelementptr i64, ptr %t9515, i64 6
  %t9525 = load i64, ptr %t9533
  %t9534 = getelementptr i64, ptr %t9515, i64 7
  %t9526 = load i64, ptr %t9534
  %t9516 = icmp sgt i64 %t9514, 8
  %t9517 = getelementptr i64, ptr %t9515, i64 8
  %t9518 = select i1 %t9516, ptr %t9517, ptr null
  %t9535 = call fastcc i64%t9510(i64 %t9506, i64 %t9514, i64 %t9519, i64 %t9520, i64 %t9521, i64 %t9522, i64 %t9523, i64 %t9524, i64 %t9525, i64 %t9526, ptr %t9518)
  br label %merge2155
merge2155:
  %t9536 = phi i64 [ %a0, %then2153 ], [ %t9535, %else2154 ]
  %t9537 = call i64 @rt_utf8_to_string(i64 %t9536)
  ret i64 %t9537
}

define fastcc i64 @"scheme.base:code:current-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9545 = icmp sge i64 %argc, 0
  br i1 %t9545, label %argok2157, label %arityerr2156
arityerr2156:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.601)
  unreachable
argok2157:
  %t9546 = call ptr @rt_alloc_words(i64 8)
  %t9547 = getelementptr i64, ptr %t9546, i64 0
  store i64 %a0, ptr %t9547
  %t9548 = getelementptr i64, ptr %t9546, i64 1
  store i64 %a1, ptr %t9548
  %t9549 = getelementptr i64, ptr %t9546, i64 2
  store i64 %a2, ptr %t9549
  %t9550 = getelementptr i64, ptr %t9546, i64 3
  store i64 %a3, ptr %t9550
  %t9551 = getelementptr i64, ptr %t9546, i64 4
  store i64 %a4, ptr %t9551
  %t9552 = getelementptr i64, ptr %t9546, i64 5
  store i64 %a5, ptr %t9552
  %t9553 = getelementptr i64, ptr %t9546, i64 6
  store i64 %a6, ptr %t9553
  %t9554 = getelementptr i64, ptr %t9546, i64 7
  store i64 %a7, ptr %t9554
  %t9555 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t9546, ptr %overflow)
  %t9556 = call i64 @rt_null_p(i64 %t9555)
  %t9557 = icmp ne i64 %t9556, 1
  br i1 %t9557, label %then2158, label %else2159
then2158:
  %t9558 = load i64, ptr @"scheme.base:%stdout-port"
  %t9559 = call i64 @rt_not(i64 %t9558)
  %t9560 = icmp ne i64 %t9559, 1
  br i1 %t9560, label %then2160, label %else2161
then2160:
  %t9561 = load i64, ptr @"emit.internal:%make-port"
  %t9562 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9561, i64 6, i64 0, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9563 = call i64 @rt_root(i64 %t9562)
  store i64 %t9563, ptr @"scheme.base:%stdout-port"
  %t9564 = call i64 @rt_set_current_output(i64 0)
  br label %merge2162
else2161:
  br label %merge2162
merge2162:
  %t9565 = phi i64 [ %t9564, %then2160 ], [ 17, %else2161 ]
  %t9566 = load i64, ptr @"scheme.base:%stdout-port"
  ret i64 %t9566
else2159:
  %t9567 = call i64 @rt_car(i64 %t9555)
  %t9568 = call i64 @rt_root(i64 %t9567)
  store i64 %t9568, ptr @"scheme.base:%stdout-port"
  %t9569 = call i64 @rt_record_ref(i64 %t9567, i64 0)
  %t9570 = call i64 @rt_set_current_output(i64 %t9569)
  %t9571 = icmp ne i64 1, 1
  br i1 %t9571, label %then2163, label %else2164
then2163:
  ret i64 1
else2164:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9572 = call i64 @rt_null_p(i64 2)
  %t9573 = icmp ne i64 %t9572, 1
  br i1 %t9573, label %then2165, label %else2166
then2165:
  %t9574 = load i64, ptr @"scheme.base:%stdout-port"
  %t9575 = call i64 @rt_not(i64 %t9574)
  %t9576 = icmp ne i64 %t9575, 1
  br i1 %t9576, label %then2167, label %else2168
then2167:
  %t9577 = load i64, ptr @"emit.internal:%make-port"
  %t9578 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9577, i64 6, i64 0, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9579 = call i64 @rt_root(i64 %t9578)
  store i64 %t9579, ptr @"scheme.base:%stdout-port"
  %t9580 = call i64 @rt_set_current_output(i64 0)
  br label %merge2169
else2168:
  br label %merge2169
merge2169:
  %t9581 = phi i64 [ %t9580, %then2167 ], [ 17, %else2168 ]
  %t9582 = load i64, ptr @"scheme.base:%stdout-port"
  ret i64 %t9582
else2166:
  %t9583 = call i64 @rt_car(i64 2)
  %t9584 = call i64 @rt_root(i64 %t9583)
  store i64 %t9584, ptr @"scheme.base:%stdout-port"
  %t9585 = call i64 @rt_record_ref(i64 %t9583, i64 0)
  %t9586 = call i64 @rt_set_current_output(i64 %t9585)
  %t9587 = icmp ne i64 1, 1
  br i1 %t9587, label %then2170, label %else2171
then2170:
  ret i64 1
else2171:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:current-error-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9592 = icmp sge i64 %argc, 0
  br i1 %t9592, label %argok2173, label %arityerr2172
arityerr2172:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.603)
  unreachable
argok2173:
  %t9593 = call ptr @rt_alloc_words(i64 8)
  %t9594 = getelementptr i64, ptr %t9593, i64 0
  store i64 %a0, ptr %t9594
  %t9595 = getelementptr i64, ptr %t9593, i64 1
  store i64 %a1, ptr %t9595
  %t9596 = getelementptr i64, ptr %t9593, i64 2
  store i64 %a2, ptr %t9596
  %t9597 = getelementptr i64, ptr %t9593, i64 3
  store i64 %a3, ptr %t9597
  %t9598 = getelementptr i64, ptr %t9593, i64 4
  store i64 %a4, ptr %t9598
  %t9599 = getelementptr i64, ptr %t9593, i64 5
  store i64 %a5, ptr %t9599
  %t9600 = getelementptr i64, ptr %t9593, i64 6
  store i64 %a6, ptr %t9600
  %t9601 = getelementptr i64, ptr %t9593, i64 7
  store i64 %a7, ptr %t9601
  %t9602 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t9593, ptr %overflow)
  %t9603 = call i64 @rt_null_p(i64 %t9602)
  %t9604 = icmp ne i64 %t9603, 1
  br i1 %t9604, label %then2174, label %else2175
then2174:
  %t9605 = load i64, ptr @"scheme.base:%stderr-port"
  %t9606 = call i64 @rt_not(i64 %t9605)
  %t9607 = icmp ne i64 %t9606, 1
  br i1 %t9607, label %then2176, label %else2177
then2176:
  %t9608 = load i64, ptr @"emit.internal:%make-port"
  %t9609 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9608, i64 6, i64 8, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9610 = call i64 @rt_root(i64 %t9609)
  store i64 %t9610, ptr @"scheme.base:%stderr-port"
  br label %merge2178
else2177:
  br label %merge2178
merge2178:
  %t9611 = phi i64 [ 17, %then2176 ], [ 17, %else2177 ]
  %t9612 = load i64, ptr @"scheme.base:%stderr-port"
  ret i64 %t9612
else2175:
  %t9613 = call i64 @rt_car(i64 %t9602)
  %t9614 = call i64 @rt_root(i64 %t9613)
  store i64 %t9614, ptr @"scheme.base:%stderr-port"
  %t9615 = icmp ne i64 1, 1
  br i1 %t9615, label %then2179, label %else2180
then2179:
  ret i64 1
else2180:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-error-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9616 = call i64 @rt_null_p(i64 2)
  %t9617 = icmp ne i64 %t9616, 1
  br i1 %t9617, label %then2181, label %else2182
then2181:
  %t9618 = load i64, ptr @"scheme.base:%stderr-port"
  %t9619 = call i64 @rt_not(i64 %t9618)
  %t9620 = icmp ne i64 %t9619, 1
  br i1 %t9620, label %then2183, label %else2184
then2183:
  %t9621 = load i64, ptr @"emit.internal:%make-port"
  %t9622 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9621, i64 6, i64 8, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9623 = call i64 @rt_root(i64 %t9622)
  store i64 %t9623, ptr @"scheme.base:%stderr-port"
  br label %merge2185
else2184:
  br label %merge2185
merge2185:
  %t9624 = phi i64 [ 17, %then2183 ], [ 17, %else2184 ]
  %t9625 = load i64, ptr @"scheme.base:%stderr-port"
  ret i64 %t9625
else2182:
  %t9626 = call i64 @rt_car(i64 2)
  %t9627 = call i64 @rt_root(i64 %t9626)
  store i64 %t9627, ptr @"scheme.base:%stderr-port"
  %t9628 = icmp ne i64 1, 1
  br i1 %t9628, label %then2186, label %else2187
then2186:
  ret i64 1
else2187:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:current-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9633 = icmp sge i64 %argc, 0
  br i1 %t9633, label %argok2189, label %arityerr2188
arityerr2188:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.605)
  unreachable
argok2189:
  %t9634 = call ptr @rt_alloc_words(i64 8)
  %t9635 = getelementptr i64, ptr %t9634, i64 0
  store i64 %a0, ptr %t9635
  %t9636 = getelementptr i64, ptr %t9634, i64 1
  store i64 %a1, ptr %t9636
  %t9637 = getelementptr i64, ptr %t9634, i64 2
  store i64 %a2, ptr %t9637
  %t9638 = getelementptr i64, ptr %t9634, i64 3
  store i64 %a3, ptr %t9638
  %t9639 = getelementptr i64, ptr %t9634, i64 4
  store i64 %a4, ptr %t9639
  %t9640 = getelementptr i64, ptr %t9634, i64 5
  store i64 %a5, ptr %t9640
  %t9641 = getelementptr i64, ptr %t9634, i64 6
  store i64 %a6, ptr %t9641
  %t9642 = getelementptr i64, ptr %t9634, i64 7
  store i64 %a7, ptr %t9642
  %t9643 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t9634, ptr %overflow)
  %t9644 = call i64 @rt_null_p(i64 %t9643)
  %t9645 = icmp ne i64 %t9644, 1
  br i1 %t9645, label %then2190, label %else2191
then2190:
  %t9646 = load i64, ptr @"scheme.base:%stdin-port"
  %t9647 = call i64 @rt_not(i64 %t9646)
  %t9648 = icmp ne i64 %t9647, 1
  br i1 %t9648, label %then2192, label %else2193
then2192:
  %t9649 = load i64, ptr @"emit.internal:%make-port"
  %t9650 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9649, i64 6, i64 1, i64 257, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9651 = call i64 @rt_root(i64 %t9650)
  store i64 %t9651, ptr @"scheme.base:%stdin-port"
  br label %merge2194
else2193:
  br label %merge2194
merge2194:
  %t9652 = phi i64 [ 17, %then2192 ], [ 17, %else2193 ]
  %t9653 = load i64, ptr @"scheme.base:%stdin-port"
  ret i64 %t9653
else2191:
  %t9654 = call i64 @rt_car(i64 %t9643)
  %t9655 = call i64 @rt_root(i64 %t9654)
  store i64 %t9655, ptr @"scheme.base:%stdin-port"
  %t9656 = icmp ne i64 1, 1
  br i1 %t9656, label %then2195, label %else2196
then2195:
  ret i64 1
else2196:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9657 = call i64 @rt_null_p(i64 2)
  %t9658 = icmp ne i64 %t9657, 1
  br i1 %t9658, label %then2197, label %else2198
then2197:
  %t9659 = load i64, ptr @"scheme.base:%stdin-port"
  %t9660 = call i64 @rt_not(i64 %t9659)
  %t9661 = icmp ne i64 %t9660, 1
  br i1 %t9661, label %then2199, label %else2200
then2199:
  %t9662 = load i64, ptr @"emit.internal:%make-port"
  %t9663 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9662, i64 6, i64 1, i64 257, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9664 = call i64 @rt_root(i64 %t9663)
  store i64 %t9664, ptr @"scheme.base:%stdin-port"
  br label %merge2201
else2200:
  br label %merge2201
merge2201:
  %t9665 = phi i64 [ 17, %then2199 ], [ 17, %else2200 ]
  %t9666 = load i64, ptr @"scheme.base:%stdin-port"
  ret i64 %t9666
else2198:
  %t9667 = call i64 @rt_car(i64 2)
  %t9668 = call i64 @rt_root(i64 %t9667)
  store i64 %t9668, ptr @"scheme.base:%stdin-port"
  %t9669 = icmp ne i64 1, 1
  br i1 %t9669, label %then2202, label %else2203
then2202:
  ret i64 1
else2203:
  ret i64 17
}

define fastcc i64 @"scheme.base:code_1434"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9674 = icmp eq i64 %argc, 0
  br i1 %t9674, label %argok2205, label %arityerr2204
arityerr2204:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok2205:
  %t9675 = icmp ne i64 1, 1
  br i1 %t9675, label %then2206, label %else2207
then2206:
  ret i64 1
else2207:
  ret i64 17
}

define fastcc i64 @"scheme.base:code_1436"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9676 = icmp eq i64 %argc, 0
  br i1 %t9676, label %argok2209, label %arityerr2208
arityerr2208:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok2209:
  %t9677 = and i64 %self, -8
  %t9678 = inttoptr i64 %t9677 to ptr
  %t9679 = getelementptr i64, ptr %t9678, i64 2
  %t9680 = load i64, ptr %t9679
  %t9681 = and i64 %self, -8
  %t9682 = inttoptr i64 %t9681 to ptr
  %t9683 = getelementptr i64, ptr %t9682, i64 1
  %t9684 = load i64, ptr %t9683
  call void @rt_check_callable(i64 %t9684)
  %t9685 = and i64 %t9684, -8
  %t9686 = inttoptr i64 %t9685 to ptr
  %t9687 = load i64, ptr %t9686
  %t9688 = inttoptr i64 %t9687 to ptr
  %t9689 = musttail call fastcc i64 %t9688(i64 %t9684, i64 1, i64 %t9680, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9689
}

define fastcc i64 @"scheme.base:code_1438"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9690 = icmp eq i64 %argc, 0
  br i1 %t9690, label %argok2211, label %arityerr2210
arityerr2210:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok2211:
  %t9691 = and i64 %self, -8
  %t9692 = inttoptr i64 %t9691 to ptr
  %t9693 = getelementptr i64, ptr %t9692, i64 1
  %t9694 = load i64, ptr %t9693
  %t9695 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t9695)
  %t9696 = and i64 %t9695, -8
  %t9697 = inttoptr i64 %t9696 to ptr
  %t9698 = load i64, ptr %t9697
  %t9699 = inttoptr i64 %t9698 to ptr
  %t9700 = musttail call fastcc i64 %t9699(i64 %t9695, i64 1, i64 %t9694, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9700
}

define fastcc i64 @"scheme.base:code:call-with-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9701 = icmp eq i64 %argc, 2
  br i1 %t9701, label %argok2213, label %arityerr2212
arityerr2212:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.607)
  unreachable
argok2213:
  %t9702 = call ptr @rt_alloc_words(i64 1)
  %t9703 = ptrtoint ptr %t9702 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1434" to i64), ptr %t9702
  %t9704 = or i64 %t9703, 4
  %t9705 = call ptr @rt_alloc_words(i64 3)
  %t9706 = ptrtoint ptr %t9705 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1436" to i64), ptr %t9705
  %t9707 = getelementptr i64, ptr %t9705, i64 1
  store i64 %a1, ptr %t9707
  %t9708 = getelementptr i64, ptr %t9705, i64 2
  store i64 %a0, ptr %t9708
  %t9709 = or i64 %t9706, 4
  %t9710 = call ptr @rt_alloc_words(i64 2)
  %t9711 = ptrtoint ptr %t9710 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1438" to i64), ptr %t9710
  %t9712 = getelementptr i64, ptr %t9710, i64 1
  store i64 %a0, ptr %t9712
  %t9713 = or i64 %t9711, 4
  %t9714 = load i64, ptr @"emit.internal:dynamic-wind"
  %t9715 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t9714, i64 3, i64 %t9704, i64 %t9709, i64 %t9713, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9715
}

define i64 @"scheme.base:__init_1"() {
entry:
  %t12 = call ptr @rt_alloc_words(i64 1)
  %t13 = ptrtoint ptr %t12 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:list" to i64), ptr %t12
  %t14 = or i64 %t13, 4
  %t15 = call i64 @rt_root(i64 %t14)
  store i64 %t15, ptr @"scheme.base:list"
  ret i64 17
}

define i64 @"scheme.base:__init_2"() {
entry:
  %t19 = call ptr @rt_alloc_words(i64 1)
  %t20 = ptrtoint ptr %t19 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:caar" to i64), ptr %t19
  %t21 = or i64 %t20, 4
  %t22 = call i64 @rt_root(i64 %t21)
  store i64 %t22, ptr @"scheme.base:caar"
  ret i64 17
}

define i64 @"scheme.base:__init_3"() {
entry:
  %t26 = call ptr @rt_alloc_words(i64 1)
  %t27 = ptrtoint ptr %t26 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:cadr" to i64), ptr %t26
  %t28 = or i64 %t27, 4
  %t29 = call i64 @rt_root(i64 %t28)
  store i64 %t29, ptr @"scheme.base:cadr"
  ret i64 17
}

define i64 @"scheme.base:__init_4"() {
entry:
  %t33 = call ptr @rt_alloc_words(i64 1)
  %t34 = ptrtoint ptr %t33 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:cdar" to i64), ptr %t33
  %t35 = or i64 %t34, 4
  %t36 = call i64 @rt_root(i64 %t35)
  store i64 %t36, ptr @"scheme.base:cdar"
  ret i64 17
}

define i64 @"scheme.base:__init_5"() {
entry:
  %t40 = call ptr @rt_alloc_words(i64 1)
  %t41 = ptrtoint ptr %t40 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:cddr" to i64), ptr %t40
  %t42 = or i64 %t41, 4
  %t43 = call i64 @rt_root(i64 %t42)
  store i64 %t43, ptr @"scheme.base:cddr"
  ret i64 17
}

define i64 @"scheme.base:__init_6"() {
entry:
  %t63 = call ptr @rt_alloc_words(i64 1)
  %t64 = ptrtoint ptr %t63 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:length" to i64), ptr %t63
  %t65 = or i64 %t64, 4
  %t66 = call i64 @rt_root(i64 %t65)
  store i64 %t66, ptr @"scheme.base:length"
  ret i64 17
}

define i64 @"scheme.base:__init_7"() {
entry:
  %t80 = call ptr @rt_alloc_words(i64 1)
  %t81 = ptrtoint ptr %t80 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:reverse" to i64), ptr %t80
  %t82 = or i64 %t81, 4
  %t83 = call i64 @rt_root(i64 %t82)
  store i64 %t83, ptr @"scheme.base:reverse"
  ret i64 17
}

define i64 @"scheme.base:__init_8"() {
entry:
  %t113 = call ptr @rt_alloc_words(i64 1)
  %t114 = ptrtoint ptr %t113 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%append2" to i64), ptr %t113
  %t115 = or i64 %t114, 4
  %t116 = call i64 @rt_root(i64 %t115)
  store i64 %t116, ptr @"scheme.base:%append2"
  ret i64 17
}

define i64 @"scheme.base:__init_9"() {
entry:
  %t170 = call ptr @rt_alloc_words(i64 1)
  %t171 = ptrtoint ptr %t170 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:append" to i64), ptr %t170
  %t172 = or i64 %t171, 4
  %t173 = call i64 @rt_root(i64 %t172)
  store i64 %t173, ptr @"scheme.base:append"
  ret i64 17
}

define i64 @"scheme.base:__init_10"() {
entry:
  %t191 = call ptr @rt_alloc_words(i64 1)
  %t192 = ptrtoint ptr %t191 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%map1" to i64), ptr %t191
  %t193 = or i64 %t192, 4
  %t194 = call i64 @rt_root(i64 %t193)
  store i64 %t194, ptr @"scheme.base:%map1"
  ret i64 17
}

define i64 @"scheme.base:__init_11"() {
entry:
  %t208 = call ptr @rt_alloc_words(i64 1)
  %t209 = ptrtoint ptr %t208 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%any-null?" to i64), ptr %t208
  %t210 = or i64 %t209, 4
  %t211 = call i64 @rt_root(i64 %t210)
  store i64 %t211, ptr @"scheme.base:%any-null?"
  ret i64 17
}

define i64 @"scheme.base:__init_12"() {
entry:
  %t276 = call ptr @rt_alloc_words(i64 1)
  %t277 = ptrtoint ptr %t276 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%mapn" to i64), ptr %t276
  %t278 = or i64 %t277, 4
  %t279 = call i64 @rt_root(i64 %t278)
  store i64 %t279, ptr @"scheme.base:%mapn"
  ret i64 17
}

define i64 @"scheme.base:__init_13"() {
entry:
  %t321 = call ptr @rt_alloc_words(i64 1)
  %t322 = ptrtoint ptr %t321 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:map" to i64), ptr %t321
  %t323 = or i64 %t322, 4
  %t324 = call i64 @rt_root(i64 %t323)
  store i64 %t324, ptr @"scheme.base:map"
  ret i64 17
}

define i64 @"scheme.base:__init_14"() {
entry:
  %t338 = call ptr @rt_alloc_words(i64 1)
  %t339 = ptrtoint ptr %t338 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:memq" to i64), ptr %t338
  %t340 = or i64 %t339, 4
  %t341 = call i64 @rt_root(i64 %t340)
  store i64 %t341, ptr @"scheme.base:memq"
  ret i64 17
}

define i64 @"scheme.base:__init_15"() {
entry:
  %t355 = call ptr @rt_alloc_words(i64 1)
  %t356 = ptrtoint ptr %t355 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:memv" to i64), ptr %t355
  %t357 = or i64 %t356, 4
  %t358 = call i64 @rt_root(i64 %t357)
  store i64 %t358, ptr @"scheme.base:memv"
  ret i64 17
}

define i64 @"scheme.base:__init_16"() {
entry:
  %t374 = call ptr @rt_alloc_words(i64 1)
  %t375 = ptrtoint ptr %t374 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:assq" to i64), ptr %t374
  %t376 = or i64 %t375, 4
  %t377 = call i64 @rt_root(i64 %t376)
  store i64 %t377, ptr @"scheme.base:assq"
  ret i64 17
}

define i64 @"scheme.base:__init_17"() {
entry:
  %t431 = call ptr @rt_alloc_words(i64 1)
  %t432 = ptrtoint ptr %t431 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:member" to i64), ptr %t431
  %t433 = or i64 %t432, 4
  %t434 = call i64 @rt_root(i64 %t433)
  store i64 %t434, ptr @"scheme.base:member"
  ret i64 17
}

define i64 @"scheme.base:__init_18"() {
entry:
  %t452 = call ptr @rt_alloc_words(i64 1)
  %t453 = ptrtoint ptr %t452 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:member-by" to i64), ptr %t452
  %t454 = or i64 %t453, 4
  %t455 = call i64 @rt_root(i64 %t454)
  store i64 %t455, ptr @"scheme.base:member-by"
  ret i64 17
}

define i64 @"scheme.base:__init_19"() {
entry:
  %t513 = call ptr @rt_alloc_words(i64 1)
  %t514 = ptrtoint ptr %t513 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:assoc" to i64), ptr %t513
  %t515 = or i64 %t514, 4
  %t516 = call i64 @rt_root(i64 %t515)
  store i64 %t516, ptr @"scheme.base:assoc"
  ret i64 17
}

define i64 @"scheme.base:__init_20"() {
entry:
  %t536 = call ptr @rt_alloc_words(i64 1)
  %t537 = ptrtoint ptr %t536 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:assoc-by" to i64), ptr %t536
  %t538 = or i64 %t537, 4
  %t539 = call i64 @rt_root(i64 %t538)
  store i64 %t539, ptr @"scheme.base:assoc-by"
  ret i64 17
}

define i64 @"scheme.base:__init_21"() {
entry:
  %t557 = call ptr @rt_alloc_words(i64 1)
  %t558 = ptrtoint ptr %t557 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%for-each1" to i64), ptr %t557
  %t559 = or i64 %t558, 4
  %t560 = call i64 @rt_root(i64 %t559)
  store i64 %t560, ptr @"scheme.base:%for-each1"
  ret i64 17
}

define i64 @"scheme.base:__init_22"() {
entry:
  %t625 = call ptr @rt_alloc_words(i64 1)
  %t626 = ptrtoint ptr %t625 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%for-eachn" to i64), ptr %t625
  %t627 = or i64 %t626, 4
  %t628 = call i64 @rt_root(i64 %t627)
  store i64 %t628, ptr @"scheme.base:%for-eachn"
  ret i64 17
}

define i64 @"scheme.base:__init_23"() {
entry:
  %t670 = call ptr @rt_alloc_words(i64 1)
  %t671 = ptrtoint ptr %t670 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:for-each" to i64), ptr %t670
  %t672 = or i64 %t671, 4
  %t673 = call i64 @rt_root(i64 %t672)
  store i64 %t673, ptr @"scheme.base:for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_24"() {
entry:
  %t697 = call ptr @rt_alloc_words(i64 1)
  %t698 = ptrtoint ptr %t697 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:list?" to i64), ptr %t697
  %t699 = or i64 %t698, 4
  %t700 = call i64 @rt_root(i64 %t699)
  store i64 %t700, ptr @"scheme.base:list?"
  ret i64 17
}

define i64 @"scheme.base:__init_25"() {
entry:
  %t709 = call ptr @rt_alloc_words(i64 1)
  %t710 = ptrtoint ptr %t709 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:zero?" to i64), ptr %t709
  %t711 = or i64 %t710, 4
  %t712 = call i64 @rt_root(i64 %t711)
  store i64 %t712, ptr @"scheme.base:zero?"
  ret i64 17
}

define i64 @"scheme.base:__init_26"() {
entry:
  %t736 = call ptr @rt_alloc_words(i64 1)
  %t737 = ptrtoint ptr %t736 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:list-tail" to i64), ptr %t736
  %t738 = or i64 %t737, 4
  %t739 = call i64 @rt_root(i64 %t738)
  store i64 %t739, ptr @"scheme.base:list-tail"
  ret i64 17
}

define i64 @"scheme.base:__init_27"() {
entry:
  %t748 = call ptr @rt_alloc_words(i64 1)
  %t749 = ptrtoint ptr %t748 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:list-ref" to i64), ptr %t748
  %t750 = or i64 %t749, 4
  %t751 = call i64 @rt_root(i64 %t750)
  store i64 %t751, ptr @"scheme.base:list-ref"
  ret i64 17
}

define i64 @"scheme.base:__init_28"() {
entry:
  %t760 = call ptr @rt_alloc_words(i64 1)
  %t761 = ptrtoint ptr %t760 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:list-set!" to i64), ptr %t760
  %t762 = or i64 %t761, 4
  %t763 = call i64 @rt_root(i64 %t762)
  store i64 %t763, ptr @"scheme.base:list-set!"
  ret i64 17
}

define i64 @"scheme.base:__init_29"() {
entry:
  %t817 = call ptr @rt_alloc_words(i64 1)
  %t818 = ptrtoint ptr %t817 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:make-list" to i64), ptr %t817
  %t819 = or i64 %t818, 4
  %t820 = call i64 @rt_root(i64 %t819)
  store i64 %t820, ptr @"scheme.base:make-list"
  ret i64 17
}

define i64 @"scheme.base:__init_30"() {
entry:
  %t843 = call ptr @rt_alloc_words(i64 1)
  %t844 = ptrtoint ptr %t843 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%minmax-fold" to i64), ptr %t843
  %t845 = or i64 %t844, 4
  %t846 = call i64 @rt_root(i64 %t845)
  store i64 %t846, ptr @"scheme.base:%minmax-fold"
  ret i64 17
}

define i64 @"scheme.base:__init_31"() {
entry:
  %t855 = call ptr @rt_alloc_words(i64 1)
  %t856 = ptrtoint ptr %t855 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%minmax" to i64), ptr %t855
  %t857 = or i64 %t856, 4
  %t858 = call i64 @rt_root(i64 %t857)
  store i64 %t858, ptr @"scheme.base:%minmax"
  ret i64 17
}

define i64 @"scheme.base:__init_32"() {
entry:
  %t897 = call ptr @rt_alloc_words(i64 1)
  %t898 = ptrtoint ptr %t897 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:max" to i64), ptr %t897
  %t899 = or i64 %t898, 4
  %t900 = call i64 @rt_root(i64 %t899)
  store i64 %t900, ptr @"scheme.base:max"
  ret i64 17
}

define i64 @"scheme.base:__init_33"() {
entry:
  %t939 = call ptr @rt_alloc_words(i64 1)
  %t940 = ptrtoint ptr %t939 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:min" to i64), ptr %t939
  %t941 = or i64 %t940, 4
  %t942 = call i64 @rt_root(i64 %t941)
  store i64 %t942, ptr @"scheme.base:min"
  ret i64 17
}

define i64 @"scheme.base:__init_34"() {
entry:
  %t945 = call ptr @rt_alloc_words(i64 1)
  %t946 = ptrtoint ptr %t945 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:complex?" to i64), ptr %t945
  %t947 = or i64 %t946, 4
  %t948 = call i64 @rt_root(i64 %t947)
  store i64 %t948, ptr @"scheme.base:complex?"
  ret i64 17
}

define i64 @"scheme.base:__init_35"() {
entry:
  %t953 = call ptr @rt_alloc_words(i64 1)
  %t954 = ptrtoint ptr %t953 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:exact-integer?" to i64), ptr %t953
  %t955 = or i64 %t954, 4
  %t956 = call i64 @rt_root(i64 %t955)
  store i64 %t956, ptr @"scheme.base:exact-integer?"
  ret i64 17
}

define i64 @"scheme.base:__init_36"() {
entry:
  %t961 = call ptr @rt_alloc_words(i64 1)
  %t962 = ptrtoint ptr %t961 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rational?" to i64), ptr %t961
  %t963 = or i64 %t962, 4
  %t964 = call i64 @rt_root(i64 %t963)
  store i64 %t964, ptr @"scheme.base:rational?"
  ret i64 17
}

define i64 @"scheme.base:__init_37"() {
entry:
  %t973 = call ptr @rt_alloc_words(i64 1)
  %t974 = ptrtoint ptr %t973 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:positive?" to i64), ptr %t973
  %t975 = or i64 %t974, 4
  %t976 = call i64 @rt_root(i64 %t975)
  store i64 %t976, ptr @"scheme.base:positive?"
  ret i64 17
}

define i64 @"scheme.base:__init_38"() {
entry:
  %t985 = call ptr @rt_alloc_words(i64 1)
  %t986 = ptrtoint ptr %t985 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:negative?" to i64), ptr %t985
  %t987 = or i64 %t986, 4
  %t988 = call i64 @rt_root(i64 %t987)
  store i64 %t988, ptr @"scheme.base:negative?"
  ret i64 17
}

define i64 @"scheme.base:__init_39"() {
entry:
  %t998 = call ptr @rt_alloc_words(i64 1)
  %t999 = ptrtoint ptr %t998 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:even?" to i64), ptr %t998
  %t1000 = or i64 %t999, 4
  %t1001 = call i64 @rt_root(i64 %t1000)
  store i64 %t1001, ptr @"scheme.base:even?"
  ret i64 17
}

define i64 @"scheme.base:__init_40"() {
entry:
  %t1012 = call ptr @rt_alloc_words(i64 1)
  %t1013 = ptrtoint ptr %t1012 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:odd?" to i64), ptr %t1012
  %t1014 = or i64 %t1013, 4
  %t1015 = call i64 @rt_root(i64 %t1014)
  store i64 %t1015, ptr @"scheme.base:odd?"
  ret i64 17
}

define i64 @"scheme.base:__init_41"() {
entry:
  %t1033 = call ptr @rt_alloc_words(i64 1)
  %t1034 = ptrtoint ptr %t1033 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:abs" to i64), ptr %t1033
  %t1035 = or i64 %t1034, 4
  %t1036 = call i64 @rt_root(i64 %t1035)
  store i64 %t1036, ptr @"scheme.base:abs"
  ret i64 17
}

define i64 @"scheme.base:__init_42"() {
entry:
  %t1047 = call ptr @rt_alloc_words(i64 1)
  %t1048 = ptrtoint ptr %t1047 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:square" to i64), ptr %t1047
  %t1049 = or i64 %t1048, 4
  %t1050 = call i64 @rt_root(i64 %t1049)
  store i64 %t1050, ptr @"scheme.base:square"
  ret i64 17
}

define i64 @"scheme.base:__init_43"() {
entry:
  %t1067 = call ptr @rt_alloc_words(i64 1)
  %t1068 = ptrtoint ptr %t1067 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%gcd2" to i64), ptr %t1067
  %t1069 = or i64 %t1068, 4
  %t1070 = call i64 @rt_root(i64 %t1069)
  store i64 %t1070, ptr @"scheme.base:%gcd2"
  ret i64 17
}

define i64 @"scheme.base:__init_44"() {
entry:
  %t1100 = call ptr @rt_alloc_words(i64 1)
  %t1101 = ptrtoint ptr %t1100 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%gcd-fold" to i64), ptr %t1100
  %t1102 = or i64 %t1101, 4
  %t1103 = call i64 @rt_root(i64 %t1102)
  store i64 %t1103, ptr @"scheme.base:%gcd-fold"
  ret i64 17
}

define i64 @"scheme.base:__init_45"() {
entry:
  %t1145 = call ptr @rt_alloc_words(i64 1)
  %t1146 = ptrtoint ptr %t1145 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%lcm-fold" to i64), ptr %t1145
  %t1147 = or i64 %t1146, 4
  %t1148 = call i64 @rt_root(i64 %t1147)
  store i64 %t1148, ptr @"scheme.base:%lcm-fold"
  ret i64 17
}

define i64 @"scheme.base:__init_46"() {
entry:
  %t1172 = call ptr @rt_alloc_words(i64 1)
  %t1173 = ptrtoint ptr %t1172 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:gcd" to i64), ptr %t1172
  %t1174 = or i64 %t1173, 4
  %t1175 = call i64 @rt_root(i64 %t1174)
  store i64 %t1175, ptr @"scheme.base:gcd"
  ret i64 17
}

define i64 @"scheme.base:__init_47"() {
entry:
  %t1199 = call ptr @rt_alloc_words(i64 1)
  %t1200 = ptrtoint ptr %t1199 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:lcm" to i64), ptr %t1199
  %t1201 = or i64 %t1200, 4
  %t1202 = call i64 @rt_root(i64 %t1201)
  store i64 %t1202, ptr @"scheme.base:lcm"
  ret i64 17
}

define i64 @"scheme.base:__init_48"() {
entry:
  %t1253 = call ptr @rt_alloc_words(i64 1)
  %t1254 = ptrtoint ptr %t1253 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%expt-exact" to i64), ptr %t1253
  %t1255 = or i64 %t1254, 4
  %t1256 = call i64 @rt_root(i64 %t1255)
  store i64 %t1256, ptr @"scheme.base:%expt-exact"
  ret i64 17
}

define i64 @"scheme.base:__init_49"() {
entry:
  %t1285 = call ptr @rt_alloc_words(i64 1)
  %t1286 = ptrtoint ptr %t1285 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:expt" to i64), ptr %t1285
  %t1287 = or i64 %t1286, 4
  %t1288 = call i64 @rt_root(i64 %t1287)
  store i64 %t1288, ptr @"scheme.base:expt"
  ret i64 17
}

define i64 @"scheme.base:__init_50"() {
entry:
  %t1314 = call ptr @rt_alloc_words(i64 1)
  %t1315 = ptrtoint ptr %t1314 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%isqrt-loop" to i64), ptr %t1314
  %t1316 = or i64 %t1315, 4
  %t1317 = call i64 @rt_root(i64 %t1316)
  store i64 %t1317, ptr @"scheme.base:%isqrt-loop"
  ret i64 17
}

define i64 @"scheme.base:__init_51"() {
entry:
  %t1333 = call ptr @rt_alloc_words(i64 1)
  %t1334 = ptrtoint ptr %t1333 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%isqrt" to i64), ptr %t1333
  %t1335 = or i64 %t1334, 4
  %t1336 = call i64 @rt_root(i64 %t1335)
  store i64 %t1336, ptr @"scheme.base:%isqrt"
  ret i64 17
}

define i64 @"scheme.base:__init_52"() {
entry:
  %t1367 = call ptr @rt_alloc_words(i64 1)
  %t1368 = ptrtoint ptr %t1367 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:exact-integer-sqrt" to i64), ptr %t1367
  %t1369 = or i64 %t1368, 4
  %t1370 = call i64 @rt_root(i64 %t1369)
  store i64 %t1370, ptr @"scheme.base:exact-integer-sqrt"
  ret i64 17
}

define i64 @"scheme.base:__init_53"() {
entry:
  %t1375 = call ptr @rt_alloc_words(i64 1)
  %t1376 = ptrtoint ptr %t1375 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:floor" to i64), ptr %t1375
  %t1377 = or i64 %t1376, 4
  %t1378 = call i64 @rt_root(i64 %t1377)
  store i64 %t1378, ptr @"scheme.base:floor"
  ret i64 17
}

define i64 @"scheme.base:__init_54"() {
entry:
  %t1383 = call ptr @rt_alloc_words(i64 1)
  %t1384 = ptrtoint ptr %t1383 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:ceiling" to i64), ptr %t1383
  %t1385 = or i64 %t1384, 4
  %t1386 = call i64 @rt_root(i64 %t1385)
  store i64 %t1386, ptr @"scheme.base:ceiling"
  ret i64 17
}

define i64 @"scheme.base:__init_55"() {
entry:
  %t1391 = call ptr @rt_alloc_words(i64 1)
  %t1392 = ptrtoint ptr %t1391 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:truncate" to i64), ptr %t1391
  %t1393 = or i64 %t1392, 4
  %t1394 = call i64 @rt_root(i64 %t1393)
  store i64 %t1394, ptr @"scheme.base:truncate"
  ret i64 17
}

define i64 @"scheme.base:__init_56"() {
entry:
  %t1399 = call ptr @rt_alloc_words(i64 1)
  %t1400 = ptrtoint ptr %t1399 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:round" to i64), ptr %t1399
  %t1401 = or i64 %t1400, 4
  %t1402 = call i64 @rt_root(i64 %t1401)
  store i64 %t1402, ptr @"scheme.base:round"
  ret i64 17
}

define i64 @"scheme.base:__init_57"() {
entry:
  %t1405 = call ptr @rt_alloc_words(i64 1)
  %t1406 = ptrtoint ptr %t1405 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:truncate-quotient" to i64), ptr %t1405
  %t1407 = or i64 %t1406, 4
  %t1408 = call i64 @rt_root(i64 %t1407)
  store i64 %t1408, ptr @"scheme.base:truncate-quotient"
  ret i64 17
}

define i64 @"scheme.base:__init_58"() {
entry:
  %t1411 = call ptr @rt_alloc_words(i64 1)
  %t1412 = ptrtoint ptr %t1411 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:truncate-remainder" to i64), ptr %t1411
  %t1413 = or i64 %t1412, 4
  %t1414 = call i64 @rt_root(i64 %t1413)
  store i64 %t1414, ptr @"scheme.base:truncate-remainder"
  ret i64 17
}

define i64 @"scheme.base:__init_59"() {
entry:
  %t1417 = call ptr @rt_alloc_words(i64 1)
  %t1418 = ptrtoint ptr %t1417 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:floor-remainder" to i64), ptr %t1417
  %t1419 = or i64 %t1418, 4
  %t1420 = call i64 @rt_root(i64 %t1419)
  store i64 %t1420, ptr @"scheme.base:floor-remainder"
  ret i64 17
}

define i64 @"scheme.base:__init_60"() {
entry:
  %t1432 = call ptr @rt_alloc_words(i64 1)
  %t1433 = ptrtoint ptr %t1432 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:floor-quotient" to i64), ptr %t1432
  %t1434 = or i64 %t1433, 4
  %t1435 = call i64 @rt_root(i64 %t1434)
  store i64 %t1435, ptr @"scheme.base:floor-quotient"
  ret i64 17
}

define i64 @"scheme.base:__init_61"() {
entry:
  %t1445 = call ptr @rt_alloc_words(i64 1)
  %t1446 = ptrtoint ptr %t1445 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:truncate/" to i64), ptr %t1445
  %t1447 = or i64 %t1446, 4
  %t1448 = call i64 @rt_root(i64 %t1447)
  store i64 %t1448, ptr @"scheme.base:truncate/"
  ret i64 17
}

define i64 @"scheme.base:__init_62"() {
entry:
  %t1463 = call ptr @rt_alloc_words(i64 1)
  %t1464 = ptrtoint ptr %t1463 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:floor/" to i64), ptr %t1463
  %t1465 = or i64 %t1464, 4
  %t1466 = call i64 @rt_root(i64 %t1465)
  store i64 %t1466, ptr @"scheme.base:floor/"
  ret i64 17
}

define i64 @"scheme.base:__init_63"() {
entry:
  %t1477 = call ptr @rt_alloc_words(i64 1)
  %t1478 = ptrtoint ptr %t1477 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:numerator" to i64), ptr %t1477
  %t1479 = or i64 %t1478, 4
  %t1480 = call i64 @rt_root(i64 %t1479)
  store i64 %t1480, ptr @"scheme.base:numerator"
  ret i64 17
}

define i64 @"scheme.base:__init_64"() {
entry:
  %t1494 = call ptr @rt_alloc_words(i64 1)
  %t1495 = ptrtoint ptr %t1494 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:denominator" to i64), ptr %t1494
  %t1496 = or i64 %t1495, 4
  %t1497 = call i64 @rt_root(i64 %t1496)
  store i64 %t1497, ptr @"scheme.base:denominator"
  ret i64 17
}

define i64 @"scheme.base:__init_65"() {
entry:
  %t1500 = call ptr @rt_alloc_words(i64 1)
  %t1501 = ptrtoint ptr %t1500 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:inexact" to i64), ptr %t1500
  %t1502 = or i64 %t1501, 4
  %t1503 = call i64 @rt_root(i64 %t1502)
  store i64 %t1503, ptr @"scheme.base:inexact"
  ret i64 17
}

define i64 @"scheme.base:__init_66"() {
entry:
  %t1506 = call ptr @rt_alloc_words(i64 1)
  %t1507 = ptrtoint ptr %t1506 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:exact" to i64), ptr %t1506
  %t1508 = or i64 %t1507, 4
  %t1509 = call i64 @rt_root(i64 %t1508)
  store i64 %t1509, ptr @"scheme.base:exact"
  ret i64 17
}

define i64 @"scheme.base:__init_67"() {
entry:
  %t1523 = call ptr @rt_alloc_words(i64 1)
  %t1524 = ptrtoint ptr %t1523 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string" to i64), ptr %t1523
  %t1525 = or i64 %t1524, 4
  %t1526 = call i64 @rt_root(i64 %t1525)
  store i64 %t1526, ptr @"scheme.base:string"
  ret i64 17
}

define i64 @"scheme.base:__init_68"() {
entry:
  %t1540 = call ptr @rt_alloc_words(i64 1)
  %t1541 = ptrtoint ptr %t1540 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%str-concat" to i64), ptr %t1540
  %t1542 = or i64 %t1541, 4
  %t1543 = call i64 @rt_root(i64 %t1542)
  store i64 %t1543, ptr @"scheme.base:%str-concat"
  ret i64 17
}

define i64 @"scheme.base:__init_69"() {
entry:
  %t1563 = call ptr @rt_alloc_words(i64 1)
  %t1564 = ptrtoint ptr %t1563 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:chr-cmp" to i64), ptr %t1563
  %t1565 = or i64 %t1564, 4
  %t1566 = call i64 @rt_root(i64 %t1565)
  store i64 %t1566, ptr @"scheme.base:chr-cmp"
  ret i64 17
}

define i64 @"scheme.base:__init_70"() {
entry:
  %t1604 = call ptr @rt_alloc_words(i64 1)
  %t1605 = ptrtoint ptr %t1604 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:char=?" to i64), ptr %t1604
  %t1606 = or i64 %t1605, 4
  %t1607 = call i64 @rt_root(i64 %t1606)
  store i64 %t1607, ptr @"scheme.base:char=?"
  ret i64 17
}

define i64 @"scheme.base:__init_71"() {
entry:
  %t1645 = call ptr @rt_alloc_words(i64 1)
  %t1646 = ptrtoint ptr %t1645 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:char<?" to i64), ptr %t1645
  %t1647 = or i64 %t1646, 4
  %t1648 = call i64 @rt_root(i64 %t1647)
  store i64 %t1648, ptr @"scheme.base:char<?"
  ret i64 17
}

define i64 @"scheme.base:__init_72"() {
entry:
  %t1686 = call ptr @rt_alloc_words(i64 1)
  %t1687 = ptrtoint ptr %t1686 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:char>?" to i64), ptr %t1686
  %t1688 = or i64 %t1687, 4
  %t1689 = call i64 @rt_root(i64 %t1688)
  store i64 %t1689, ptr @"scheme.base:char>?"
  ret i64 17
}

define i64 @"scheme.base:__init_73"() {
entry:
  %t1735 = call ptr @rt_alloc_words(i64 1)
  %t1736 = ptrtoint ptr %t1735 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:char<=?" to i64), ptr %t1735
  %t1737 = or i64 %t1736, 4
  %t1738 = call i64 @rt_root(i64 %t1737)
  store i64 %t1738, ptr @"scheme.base:char<=?"
  ret i64 17
}

define i64 @"scheme.base:__init_74"() {
entry:
  %t1784 = call ptr @rt_alloc_words(i64 1)
  %t1785 = ptrtoint ptr %t1784 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:char>=?" to i64), ptr %t1784
  %t1786 = or i64 %t1785, 4
  %t1787 = call i64 @rt_root(i64 %t1786)
  store i64 %t1787, ptr @"scheme.base:char>=?"
  ret i64 17
}

define i64 @"scheme.base:__init_75"() {
entry:
  %t1897 = call ptr @rt_alloc_words(i64 1)
  %t1898 = ptrtoint ptr %t1897 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string->list" to i64), ptr %t1897
  %t1899 = or i64 %t1898, 4
  %t1900 = call i64 @rt_root(i64 %t1899)
  store i64 %t1900, ptr @"scheme.base:string->list"
  ret i64 17
}

define i64 @"scheme.base:__init_76"() {
entry:
  %t1908 = call ptr @rt_alloc_words(i64 1)
  %t1909 = ptrtoint ptr %t1908 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:ns-digits" to i64), ptr %t1908
  %t1910 = or i64 %t1909, 4
  %t1911 = call i64 @rt_root(i64 %t1910)
  store i64 %t1911, ptr @"scheme.base:ns-digits"
  ret i64 17
}

define i64 @"scheme.base:__init_77"() {
entry:
  %t1939 = call ptr @rt_alloc_words(i64 1)
  %t1940 = ptrtoint ptr %t1939 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ns-digit-char" to i64), ptr %t1939
  %t1941 = or i64 %t1940, 4
  %t1942 = call i64 @rt_root(i64 %t1941)
  store i64 %t1942, ptr @"scheme.base:%ns-digit-char"
  ret i64 17
}

define i64 @"scheme.base:__init_78"() {
entry:
  %t1976 = call ptr @rt_alloc_words(i64 1)
  %t1977 = ptrtoint ptr %t1976 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:ns-digits-radix" to i64), ptr %t1976
  %t1978 = or i64 %t1977, 4
  %t1979 = call i64 @rt_root(i64 %t1978)
  store i64 %t1979, ptr @"scheme.base:ns-digits-radix"
  ret i64 17
}

define i64 @"scheme.base:__init_79"() {
entry:
  %t2012 = call ptr @rt_alloc_words(i64 1)
  %t2013 = ptrtoint ptr %t2012 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%radix-ok?" to i64), ptr %t2012
  %t2014 = or i64 %t2013, 4
  %t2015 = call i64 @rt_root(i64 %t2014)
  store i64 %t2015, ptr @"scheme.base:%radix-ok?"
  ret i64 17
}

define i64 @"scheme.base:__init_80"() {
entry:
  %t2179 = call ptr @rt_alloc_words(i64 1)
  %t2180 = ptrtoint ptr %t2179 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:number->string" to i64), ptr %t2179
  %t2181 = or i64 %t2180, 4
  %t2182 = call i64 @rt_root(i64 %t2181)
  store i64 %t2182, ptr @"scheme.base:number->string"
  ret i64 17
}

define i64 @"scheme.base:__init_81"() {
entry:
  %t2238 = call ptr @rt_alloc_words(i64 1)
  %t2239 = ptrtoint ptr %t2238 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string->number" to i64), ptr %t2238
  %t2240 = or i64 %t2239, 4
  %t2241 = call i64 @rt_root(i64 %t2240)
  store i64 %t2241, ptr @"scheme.base:string->number"
  ret i64 17
}

define i64 @"scheme.base:__init_82"() {
entry:
  %t2265 = call ptr @rt_alloc_words(i64 1)
  %t2266 = ptrtoint ptr %t2265 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%raise-kinded" to i64), ptr %t2265
  %t2267 = or i64 %t2266, 4
  %t2268 = call i64 @rt_root(i64 %t2267)
  store i64 %t2268, ptr @"scheme.base:%raise-kinded"
  ret i64 17
}

define i64 @"scheme.base:__init_83"() {
entry:
  %t2294 = call ptr @rt_alloc_words(i64 1)
  %t2295 = ptrtoint ptr %t2294 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:error" to i64), ptr %t2294
  %t2296 = or i64 %t2295, 4
  %t2297 = call i64 @rt_root(i64 %t2296)
  store i64 %t2297, ptr @"scheme.base:error"
  ret i64 17
}

define i64 @"scheme.base:__init_84"() {
entry:
  %t2323 = call ptr @rt_alloc_words(i64 1)
  %t2324 = ptrtoint ptr %t2323 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%read-error" to i64), ptr %t2323
  %t2325 = or i64 %t2324, 4
  %t2326 = call i64 @rt_root(i64 %t2325)
  store i64 %t2326, ptr @"scheme.base:%read-error"
  ret i64 17
}

define i64 @"scheme.base:__init_85"() {
entry:
  %t2335 = call ptr @rt_alloc_words(i64 1)
  %t2336 = ptrtoint ptr %t2335 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_636" to i64), ptr %t2335
  %t2337 = or i64 %t2336, 4
  %t2338 = call i64 @rt_set_trap_raiser(ptr @__apply0, i64 %t2337)
  %t2339 = call i64 @rt_root(i64 2)
  store i64 %t2339, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define i64 @"scheme.base:__init_86"() {
entry:
  %t2488 = call ptr @rt_alloc_words(i64 1)
  %t2489 = ptrtoint ptr %t2488 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:call-with-current-continuation" to i64), ptr %t2488
  %t2490 = or i64 %t2489, 4
  %t2491 = call i64 @rt_root(i64 %t2490)
  store i64 %t2491, ptr @"scheme.base:call-with-current-continuation"
  ret i64 17
}

define i64 @"scheme.base:__init_87"() {
entry:
  %t2499 = call ptr @rt_alloc_words(i64 1)
  %t2500 = ptrtoint ptr %t2499 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:call/cc" to i64), ptr %t2499
  %t2501 = or i64 %t2500, 4
  %t2502 = call i64 @rt_root(i64 %t2501)
  store i64 %t2502, ptr @"scheme.base:call/cc"
  ret i64 17
}

define i64 @"scheme.base:__init_88"() {
entry:
  %t2533 = call ptr @rt_alloc_words(i64 1)
  %t2534 = ptrtoint ptr %t2533 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:with-exception-handler" to i64), ptr %t2533
  %t2535 = or i64 %t2534, 4
  %t2536 = call i64 @rt_root(i64 %t2535)
  store i64 %t2536, ptr @"scheme.base:with-exception-handler"
  ret i64 17
}

define i64 @"scheme.base:__init_89"() {
entry:
  %t2565 = call ptr @rt_alloc_words(i64 1)
  %t2566 = ptrtoint ptr %t2565 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:raise" to i64), ptr %t2565
  %t2567 = or i64 %t2566, 4
  %t2568 = call i64 @rt_root(i64 %t2567)
  store i64 %t2568, ptr @"scheme.base:raise"
  ret i64 17
}

define i64 @"scheme.base:__init_90"() {
entry:
  %t2619 = call ptr @rt_alloc_words(i64 1)
  %t2620 = ptrtoint ptr %t2619 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:raise-continuable" to i64), ptr %t2619
  %t2621 = or i64 %t2620, 4
  %t2622 = call i64 @rt_root(i64 %t2621)
  store i64 %t2622, ptr @"scheme.base:raise-continuable"
  ret i64 17
}

define i64 @"scheme.base:__init_91"() {
entry:
  %t2683 = call ptr @rt_alloc_words(i64 1)
  %t2684 = ptrtoint ptr %t2683 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:features" to i64), ptr %t2683
  %t2685 = or i64 %t2684, 4
  %t2686 = call i64 @rt_root(i64 %t2685)
  store i64 %t2686, ptr @"scheme.base:features"
  ret i64 17
}

define i64 @"scheme.base:__init_92"() {
entry:
  %t2689 = call ptr @rt_alloc_words(i64 1)
  %t2690 = ptrtoint ptr %t2689 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:error-object?" to i64), ptr %t2689
  %t2691 = or i64 %t2690, 4
  %t2692 = call i64 @rt_root(i64 %t2691)
  store i64 %t2692, ptr @"scheme.base:error-object?"
  ret i64 17
}

define i64 @"scheme.base:__init_93"() {
entry:
  %t2695 = call ptr @rt_alloc_words(i64 1)
  %t2696 = ptrtoint ptr %t2695 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:error-object-message" to i64), ptr %t2695
  %t2697 = or i64 %t2696, 4
  %t2698 = call i64 @rt_root(i64 %t2697)
  store i64 %t2698, ptr @"scheme.base:error-object-message"
  ret i64 17
}

define i64 @"scheme.base:__init_94"() {
entry:
  %t2701 = call ptr @rt_alloc_words(i64 1)
  %t2702 = ptrtoint ptr %t2701 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:error-object-irritants" to i64), ptr %t2701
  %t2703 = or i64 %t2702, 4
  %t2704 = call i64 @rt_root(i64 %t2703)
  store i64 %t2704, ptr @"scheme.base:error-object-irritants"
  ret i64 17
}

define i64 @"scheme.base:__init_95"() {
entry:
  %t2711 = call ptr @rt_alloc_words(i64 1)
  %t2712 = ptrtoint ptr %t2711 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-error?" to i64), ptr %t2711
  %t2713 = or i64 %t2712, 4
  %t2714 = call i64 @rt_root(i64 %t2713)
  store i64 %t2714, ptr @"scheme.base:read-error?"
  ret i64 17
}

define i64 @"scheme.base:__init_96"() {
entry:
  %t2721 = call ptr @rt_alloc_words(i64 1)
  %t2722 = ptrtoint ptr %t2721 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:file-error?" to i64), ptr %t2721
  %t2723 = or i64 %t2722, 4
  %t2724 = call i64 @rt_root(i64 %t2723)
  store i64 %t2724, ptr @"scheme.base:file-error?"
  ret i64 17
}

define i64 @"scheme.base:__init_97"() {
entry:
  %t2863 = call ptr @rt_alloc_words(i64 1)
  %t2864 = ptrtoint ptr %t2863 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:make-parameter" to i64), ptr %t2863
  %t2865 = or i64 %t2864, 4
  %t2866 = call i64 @rt_root(i64 %t2865)
  store i64 %t2866, ptr @"scheme.base:make-parameter"
  ret i64 17
}

define i64 @"scheme.base:__init_98"() {
entry:
  %t2943 = call ptr @rt_alloc_words(i64 1)
  %t2944 = ptrtoint ptr %t2943 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:with-parameters" to i64), ptr %t2943
  %t2945 = or i64 %t2944, 4
  %t2946 = call i64 @rt_root(i64 %t2945)
  store i64 %t2946, ptr @"scheme.base:with-parameters"
  ret i64 17
}

define i64 @"scheme.base:__init_99"() {
entry:
  %t2984 = call ptr @rt_alloc_words(i64 1)
  %t2985 = ptrtoint ptr %t2984 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:list->vector" to i64), ptr %t2984
  %t2986 = or i64 %t2985, 4
  %t2987 = call i64 @rt_root(i64 %t2986)
  store i64 %t2987, ptr @"scheme.base:list->vector"
  ret i64 17
}

define i64 @"scheme.base:__init_100"() {
entry:
  %t3011 = call ptr @rt_alloc_words(i64 1)
  %t3012 = ptrtoint ptr %t3011 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector" to i64), ptr %t3011
  %t3013 = or i64 %t3012, 4
  %t3014 = call i64 @rt_root(i64 %t3013)
  store i64 %t3014, ptr @"scheme.base:vector"
  ret i64 17
}

define i64 @"scheme.base:__init_101"() {
entry:
  %t3030 = call ptr @rt_alloc_words(i64 1)
  %t3031 = ptrtoint ptr %t3030 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:bytevector" to i64), ptr %t3030
  %t3032 = or i64 %t3031, 4
  %t3033 = call i64 @rt_root(i64 %t3032)
  store i64 %t3033, ptr @"scheme.base:bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_102"() {
entry:
  %t3038 = call ptr @rt_alloc_words(i64 1)
  %t3039 = ptrtoint ptr %t3038 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rng-start" to i64), ptr %t3038
  %t3040 = or i64 %t3039, 4
  %t3041 = call i64 @rt_root(i64 %t3040)
  store i64 %t3041, ptr @"scheme.base:rng-start"
  ret i64 17
}

define i64 @"scheme.base:__init_103"() {
entry:
  %t3051 = call ptr @rt_alloc_words(i64 1)
  %t3052 = ptrtoint ptr %t3051 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rng-end" to i64), ptr %t3051
  %t3053 = or i64 %t3052, 4
  %t3054 = call i64 @rt_root(i64 %t3053)
  store i64 %t3054, ptr @"scheme.base:rng-end"
  ret i64 17
}

define i64 @"scheme.base:__init_104"() {
entry:
  %t3116 = call ptr @rt_alloc_words(i64 1)
  %t3117 = ptrtoint ptr %t3116 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rng-check" to i64), ptr %t3116
  %t3118 = or i64 %t3117, 4
  %t3119 = call i64 @rt_root(i64 %t3118)
  store i64 %t3119, ptr @"scheme.base:rng-check"
  ret i64 17
}

define i64 @"scheme.base:__init_105"() {
entry:
  %t3135 = call ptr @rt_alloc_words(i64 1)
  %t3136 = ptrtoint ptr %t3135 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:assv" to i64), ptr %t3135
  %t3137 = or i64 %t3136, 4
  %t3138 = call i64 @rt_root(i64 %t3137)
  store i64 %t3138, ptr @"scheme.base:assv"
  ret i64 17
}

define i64 @"scheme.base:__init_106"() {
entry:
  %t3165 = call ptr @rt_alloc_words(i64 1)
  %t3166 = ptrtoint ptr %t3165 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:list-copy" to i64), ptr %t3165
  %t3167 = or i64 %t3166, 4
  %t3168 = call i64 @rt_root(i64 %t3167)
  store i64 %t3168, ptr @"scheme.base:list-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_107"() {
entry:
  %t3194 = call ptr @rt_alloc_words(i64 1)
  %t3195 = ptrtoint ptr %t3194 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:boolean=?" to i64), ptr %t3194
  %t3196 = or i64 %t3195, 4
  %t3197 = call i64 @rt_root(i64 %t3196)
  store i64 %t3197, ptr @"scheme.base:boolean=?"
  ret i64 17
}

define i64 @"scheme.base:__init_108"() {
entry:
  %t3223 = call ptr @rt_alloc_words(i64 1)
  %t3224 = ptrtoint ptr %t3223 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:symbol=?" to i64), ptr %t3223
  %t3225 = or i64 %t3224, 4
  %t3226 = call i64 @rt_root(i64 %t3225)
  store i64 %t3226, ptr @"scheme.base:symbol=?"
  ret i64 17
}

define i64 @"scheme.base:__init_109"() {
entry:
  %t3241 = call ptr @rt_alloc_words(i64 1)
  %t3242 = ptrtoint ptr %t3241 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:eqv-chain?" to i64), ptr %t3241
  %t3243 = or i64 %t3242, 4
  %t3244 = call i64 @rt_root(i64 %t3243)
  store i64 %t3244, ptr @"scheme.base:eqv-chain?"
  ret i64 17
}

define i64 @"scheme.base:__init_110"() {
entry:
  %t3344 = call ptr @rt_alloc_words(i64 1)
  %t3345 = ptrtoint ptr %t3344 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-cmp" to i64), ptr %t3344
  %t3346 = or i64 %t3345, 4
  %t3347 = call i64 @rt_root(i64 %t3346)
  store i64 %t3347, ptr @"scheme.base:str-cmp"
  ret i64 17
}

define i64 @"scheme.base:__init_111"() {
entry:
  %t3366 = call ptr @rt_alloc_words(i64 1)
  %t3367 = ptrtoint ptr %t3366 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-chain?" to i64), ptr %t3366
  %t3368 = or i64 %t3367, 4
  %t3369 = call i64 @rt_root(i64 %t3368)
  store i64 %t3369, ptr @"scheme.base:str-chain?"
  ret i64 17
}

define i64 @"scheme.base:__init_112"() {
entry:
  %t3381 = call ptr @rt_alloc_words(i64 1)
  %t3382 = ptrtoint ptr %t3381 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-chain-list?" to i64), ptr %t3381
  %t3383 = or i64 %t3382, 4
  %t3384 = call i64 @rt_root(i64 %t3383)
  store i64 %t3384, ptr @"scheme.base:str-chain-list?"
  ret i64 17
}

define i64 @"scheme.base:__init_113"() {
entry:
  %t3428 = call ptr @rt_alloc_words(i64 1)
  %t3429 = ptrtoint ptr %t3428 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string<?" to i64), ptr %t3428
  %t3430 = or i64 %t3429, 4
  %t3431 = call i64 @rt_root(i64 %t3430)
  store i64 %t3431, ptr @"scheme.base:string<?"
  ret i64 17
}

define i64 @"scheme.base:__init_114"() {
entry:
  %t3475 = call ptr @rt_alloc_words(i64 1)
  %t3476 = ptrtoint ptr %t3475 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string>?" to i64), ptr %t3475
  %t3477 = or i64 %t3476, 4
  %t3478 = call i64 @rt_root(i64 %t3477)
  store i64 %t3478, ptr @"scheme.base:string>?"
  ret i64 17
}

define i64 @"scheme.base:__init_115"() {
entry:
  %t3523 = call ptr @rt_alloc_words(i64 1)
  %t3524 = ptrtoint ptr %t3523 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string<=?" to i64), ptr %t3523
  %t3525 = or i64 %t3524, 4
  %t3526 = call i64 @rt_root(i64 %t3525)
  store i64 %t3526, ptr @"scheme.base:string<=?"
  ret i64 17
}

define i64 @"scheme.base:__init_116"() {
entry:
  %t3571 = call ptr @rt_alloc_words(i64 1)
  %t3572 = ptrtoint ptr %t3571 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string>=?" to i64), ptr %t3571
  %t3573 = or i64 %t3572, 4
  %t3574 = call i64 @rt_root(i64 %t3573)
  store i64 %t3574, ptr @"scheme.base:string>=?"
  ret i64 17
}

define i64 @"scheme.base:__init_117"() {
entry:
  %t3684 = call ptr @rt_alloc_words(i64 1)
  %t3685 = ptrtoint ptr %t3684 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector->list" to i64), ptr %t3684
  %t3686 = or i64 %t3685, 4
  %t3687 = call i64 @rt_root(i64 %t3686)
  store i64 %t3687, ptr @"scheme.base:vector->list"
  ret i64 17
}

define i64 @"scheme.base:__init_118"() {
entry:
  %t3823 = call ptr @rt_alloc_words(i64 1)
  %t3824 = ptrtoint ptr %t3823 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-copy" to i64), ptr %t3823
  %t3825 = or i64 %t3824, 4
  %t3826 = call i64 @rt_root(i64 %t3825)
  store i64 %t3826, ptr @"scheme.base:vector-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_119"() {
entry:
  %t3962 = call ptr @rt_alloc_words(i64 1)
  %t3963 = ptrtoint ptr %t3962 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-append" to i64), ptr %t3962
  %t3964 = or i64 %t3963, 4
  %t3965 = call i64 @rt_root(i64 %t3964)
  store i64 %t3965, ptr @"scheme.base:vector-append"
  ret i64 17
}

define i64 @"scheme.base:__init_120"() {
entry:
  %t3986 = call ptr @rt_alloc_words(i64 1)
  %t3987 = ptrtoint ptr %t3986 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vec-total" to i64), ptr %t3986
  %t3988 = or i64 %t3987, 4
  %t3989 = call i64 @rt_root(i64 %t3988)
  store i64 %t3989, ptr @"scheme.base:vec-total"
  ret i64 17
}

define i64 @"scheme.base:__init_121"() {
entry:
  %t4090 = call ptr @rt_alloc_words(i64 1)
  %t4091 = ptrtoint ptr %t4090 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-fill!" to i64), ptr %t4090
  %t4092 = or i64 %t4091, 4
  %t4093 = call i64 @rt_root(i64 %t4092)
  store i64 %t4093, ptr @"scheme.base:vector-fill!"
  ret i64 17
}

define i64 @"scheme.base:__init_122"() {
entry:
  %t4403 = call ptr @rt_alloc_words(i64 1)
  %t4404 = ptrtoint ptr %t4403 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-copy!" to i64), ptr %t4403
  %t4405 = or i64 %t4404, 4
  %t4406 = call i64 @rt_root(i64 %t4405)
  store i64 %t4406, ptr @"scheme.base:vector-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_123"() {
entry:
  %t4595 = call ptr @rt_alloc_words(i64 1)
  %t4596 = ptrtoint ptr %t4595 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-map" to i64), ptr %t4595
  %t4597 = or i64 %t4596, 4
  %t4598 = call i64 @rt_root(i64 %t4597)
  store i64 %t4598, ptr @"scheme.base:vector-map"
  ret i64 17
}

define i64 @"scheme.base:__init_124"() {
entry:
  %t4765 = call ptr @rt_alloc_words(i64 1)
  %t4766 = ptrtoint ptr %t4765 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-for-each" to i64), ptr %t4765
  %t4767 = or i64 %t4766, 4
  %t4768 = call i64 @rt_root(i64 %t4767)
  store i64 %t4768, ptr @"scheme.base:vector-for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_125"() {
entry:
  %t4792 = call ptr @rt_alloc_words(i64 1)
  %t4793 = ptrtoint ptr %t4792 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vec-min-len" to i64), ptr %t4792
  %t4794 = or i64 %t4793, 4
  %t4795 = call i64 @rt_root(i64 %t4794)
  store i64 %t4795, ptr @"scheme.base:vec-min-len"
  ret i64 17
}

define i64 @"scheme.base:__init_126"() {
entry:
  %t4809 = call ptr @rt_alloc_words(i64 1)
  %t4810 = ptrtoint ptr %t4809 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vec-nth" to i64), ptr %t4809
  %t4811 = or i64 %t4810, 4
  %t4812 = call i64 @rt_root(i64 %t4811)
  store i64 %t4812, ptr @"scheme.base:vec-nth"
  ret i64 17
}

define i64 @"scheme.base:__init_127"() {
entry:
  %t4948 = call ptr @rt_alloc_words(i64 1)
  %t4949 = ptrtoint ptr %t4948 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string->vector" to i64), ptr %t4948
  %t4950 = or i64 %t4949, 4
  %t4951 = call i64 @rt_root(i64 %t4950)
  store i64 %t4951, ptr @"scheme.base:string->vector"
  ret i64 17
}

define i64 @"scheme.base:__init_128"() {
entry:
  %t5017 = call ptr @rt_alloc_words(i64 1)
  %t5018 = ptrtoint ptr %t5017 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector->string" to i64), ptr %t5017
  %t5019 = or i64 %t5018, 4
  %t5020 = call i64 @rt_root(i64 %t5019)
  store i64 %t5020, ptr @"scheme.base:vector->string"
  ret i64 17
}

define i64 @"scheme.base:__init_129"() {
entry:
  %t5176 = call ptr @rt_alloc_words(i64 1)
  %t5177 = ptrtoint ptr %t5176 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string-map" to i64), ptr %t5176
  %t5178 = or i64 %t5177, 4
  %t5179 = call i64 @rt_root(i64 %t5178)
  store i64 %t5179, ptr @"scheme.base:string-map"
  ret i64 17
}

define i64 @"scheme.base:__init_130"() {
entry:
  %t5222 = call ptr @rt_alloc_words(i64 1)
  %t5223 = ptrtoint ptr %t5222 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-map-call" to i64), ptr %t5222
  %t5224 = or i64 %t5223, 4
  %t5225 = call i64 @rt_root(i64 %t5224)
  store i64 %t5225, ptr @"scheme.base:str-map-call"
  ret i64 17
}

define i64 @"scheme.base:__init_131"() {
entry:
  %t5244 = call ptr @rt_alloc_words(i64 1)
  %t5245 = ptrtoint ptr %t5244 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-map-piece" to i64), ptr %t5244
  %t5246 = or i64 %t5245, 4
  %t5247 = call i64 @rt_root(i64 %t5246)
  store i64 %t5247, ptr @"scheme.base:str-map-piece"
  ret i64 17
}

define i64 @"scheme.base:__init_132"() {
entry:
  %t5290 = call ptr @rt_alloc_words(i64 1)
  %t5291 = ptrtoint ptr %t5290 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-map-rest" to i64), ptr %t5290
  %t5292 = or i64 %t5291, 4
  %t5293 = call i64 @rt_root(i64 %t5292)
  store i64 %t5293, ptr @"scheme.base:str-map-rest"
  ret i64 17
}

define i64 @"scheme.base:__init_133"() {
entry:
  %t5403 = call ptr @rt_alloc_words(i64 1)
  %t5404 = ptrtoint ptr %t5403 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-concat-reverse" to i64), ptr %t5403
  %t5405 = or i64 %t5404, 4
  %t5406 = call i64 @rt_root(i64 %t5405)
  store i64 %t5406, ptr @"scheme.base:str-concat-reverse"
  ret i64 17
}

define i64 @"scheme.base:__init_134"() {
entry:
  %t5427 = call ptr @rt_alloc_words(i64 1)
  %t5428 = ptrtoint ptr %t5427 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-total-length" to i64), ptr %t5427
  %t5429 = or i64 %t5428, 4
  %t5430 = call i64 @rt_root(i64 %t5429)
  store i64 %t5430, ptr @"scheme.base:str-total-length"
  ret i64 17
}

define i64 @"scheme.base:__init_135"() {
entry:
  %t5597 = call ptr @rt_alloc_words(i64 1)
  %t5598 = ptrtoint ptr %t5597 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string-for-each" to i64), ptr %t5597
  %t5599 = or i64 %t5598, 4
  %t5600 = call i64 @rt_root(i64 %t5599)
  store i64 %t5600, ptr @"scheme.base:string-for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_136"() {
entry:
  %t5624 = call ptr @rt_alloc_words(i64 1)
  %t5625 = ptrtoint ptr %t5624 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-min-len" to i64), ptr %t5624
  %t5626 = or i64 %t5625, 4
  %t5627 = call i64 @rt_root(i64 %t5626)
  store i64 %t5627, ptr @"scheme.base:str-min-len"
  ret i64 17
}

define i64 @"scheme.base:__init_137"() {
entry:
  %t5641 = call ptr @rt_alloc_words(i64 1)
  %t5642 = ptrtoint ptr %t5641 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-nth" to i64), ptr %t5641
  %t5643 = or i64 %t5642, 4
  %t5644 = call i64 @rt_root(i64 %t5643)
  store i64 %t5644, ptr @"scheme.base:str-nth"
  ret i64 17
}

define i64 @"scheme.base:__init_138"() {
entry:
  %t5745 = call ptr @rt_alloc_words(i64 1)
  %t5746 = ptrtoint ptr %t5745 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string-fill!" to i64), ptr %t5745
  %t5747 = or i64 %t5746, 4
  %t5748 = call i64 @rt_root(i64 %t5747)
  store i64 %t5748, ptr @"scheme.base:string-fill!"
  ret i64 17
}

define i64 @"scheme.base:__init_139"() {
entry:
  %t6058 = call ptr @rt_alloc_words(i64 1)
  %t6059 = ptrtoint ptr %t6058 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string-copy!" to i64), ptr %t6058
  %t6060 = or i64 %t6059, 4
  %t6061 = call i64 @rt_root(i64 %t6060)
  store i64 %t6061, ptr @"scheme.base:string-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_140"() {
entry:
  %t6197 = call ptr @rt_alloc_words(i64 1)
  %t6198 = ptrtoint ptr %t6197 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:bytevector-copy" to i64), ptr %t6197
  %t6199 = or i64 %t6198, 4
  %t6200 = call i64 @rt_root(i64 %t6199)
  store i64 %t6200, ptr @"scheme.base:bytevector-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_141"() {
entry:
  %t6510 = call ptr @rt_alloc_words(i64 1)
  %t6511 = ptrtoint ptr %t6510 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:bytevector-copy!" to i64), ptr %t6510
  %t6512 = or i64 %t6511, 4
  %t6513 = call i64 @rt_root(i64 %t6512)
  store i64 %t6513, ptr @"scheme.base:bytevector-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_142"() {
entry:
  %t6649 = call ptr @rt_alloc_words(i64 1)
  %t6650 = ptrtoint ptr %t6649 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:bytevector-append" to i64), ptr %t6649
  %t6651 = or i64 %t6650, 4
  %t6652 = call i64 @rt_root(i64 %t6651)
  store i64 %t6652, ptr @"scheme.base:bytevector-append"
  ret i64 17
}

define i64 @"scheme.base:__init_143"() {
entry:
  %t6673 = call ptr @rt_alloc_words(i64 1)
  %t6674 = ptrtoint ptr %t6673 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:bv-total" to i64), ptr %t6673
  %t6675 = or i64 %t6674, 4
  %t6676 = call i64 @rt_root(i64 %t6675)
  store i64 %t6676, ptr @"scheme.base:bv-total"
  ret i64 17
}

define i64 @"scheme.base:__init_144"() {
entry:
  %t6677 = call i64 @rt_root(i64 8000000)
  store i64 %t6677, ptr @"scheme.base:rat-max-denom"
  ret i64 17
}

define i64 @"scheme.base:__init_145"() {
entry:
  %t6726 = call ptr @rt_alloc_words(i64 1)
  %t6727 = ptrtoint ptr %t6726 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rationalize" to i64), ptr %t6726
  %t6728 = or i64 %t6727, 4
  %t6729 = call i64 @rt_root(i64 %t6728)
  store i64 %t6729, ptr @"scheme.base:rationalize"
  ret i64 17
}

define i64 @"scheme.base:__init_146"() {
entry:
  %t6846 = call ptr @rt_alloc_words(i64 1)
  %t6847 = ptrtoint ptr %t6846 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-exact" to i64), ptr %t6846
  %t6848 = or i64 %t6847, 4
  %t6849 = call i64 @rt_root(i64 %t6848)
  store i64 %t6849, ptr @"scheme.base:rat-exact"
  ret i64 17
}

define i64 @"scheme.base:__init_147"() {
entry:
  %t6851 = call ptr @rt_alloc_words(i64 1)
  %t6852 = ptrtoint ptr %t6851 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-ceil" to i64), ptr %t6851
  %t6853 = or i64 %t6852, 4
  %t6854 = call i64 @rt_root(i64 %t6853)
  store i64 %t6854, ptr @"scheme.base:rat-ceil"
  ret i64 17
}

define i64 @"scheme.base:__init_148"() {
entry:
  %t6856 = call ptr @rt_alloc_words(i64 1)
  %t6857 = ptrtoint ptr %t6856 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-floor" to i64), ptr %t6856
  %t6858 = or i64 %t6857, 4
  %t6859 = call i64 @rt_root(i64 %t6858)
  store i64 %t6859, ptr @"scheme.base:rat-floor"
  ret i64 17
}

define i64 @"scheme.base:__init_149"() {
entry:
  %t6976 = call ptr @rt_alloc_words(i64 1)
  %t6977 = ptrtoint ptr %t6976 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-inexact" to i64), ptr %t6976
  %t6978 = or i64 %t6977, 4
  %t6979 = call i64 @rt_root(i64 %t6978)
  store i64 %t6979, ptr @"scheme.base:rat-inexact"
  ret i64 17
}

define i64 @"scheme.base:__init_150"() {
entry:
  %t7005 = call ptr @rt_alloc_words(i64 1)
  %t7006 = ptrtoint ptr %t7005 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-num-in" to i64), ptr %t7005
  %t7007 = or i64 %t7006, 4
  %t7008 = call i64 @rt_root(i64 %t7007)
  store i64 %t7008, ptr @"scheme.base:rat-num-in"
  ret i64 17
}

define i64 @"scheme.base:__init_151"() {
entry:
  %t7034 = call ptr @rt_alloc_words(i64 1)
  %t7035 = ptrtoint ptr %t7034 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-ceil-flo" to i64), ptr %t7034
  %t7036 = or i64 %t7035, 4
  %t7037 = call i64 @rt_root(i64 %t7036)
  store i64 %t7037, ptr @"scheme.base:rat-ceil-flo"
  ret i64 17
}

define i64 @"scheme.base:__init_152"() {
entry:
  %t7065 = call ptr @rt_alloc_words(i64 1)
  %t7066 = ptrtoint ptr %t7065 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:values" to i64), ptr %t7065
  %t7067 = or i64 %t7066, 4
  %t7068 = call i64 @rt_root(i64 %t7067)
  store i64 %t7068, ptr @"scheme.base:values"
  ret i64 17
}

define i64 @"scheme.base:__init_153"() {
entry:
  %t7110 = call ptr @rt_alloc_words(i64 1)
  %t7111 = ptrtoint ptr %t7110 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:call-with-values" to i64), ptr %t7110
  %t7112 = or i64 %t7111, 4
  %t7113 = call i64 @rt_root(i64 %t7112)
  store i64 %t7113, ptr @"scheme.base:call-with-values"
  ret i64 17
}

define i64 @"scheme.base:__init_154"() {
entry:
  %t7435 = call ptr @rt_alloc_words(i64 1)
  %t7436 = ptrtoint ptr %t7435 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rd-report" to i64), ptr %t7435
  %t7437 = or i64 %t7436, 4
  %t7438 = call i64 @rt_root(i64 %t7437)
  store i64 %t7438, ptr @"scheme.base:rd-report"
  ret i64 17
}

define i64 @"scheme.base:__init_155"() {
entry:
  %t7443 = call ptr @rt_alloc_words(i64 1)
  %t7444 = ptrtoint ptr %t7443 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:port?" to i64), ptr %t7443
  %t7445 = or i64 %t7444, 4
  %t7446 = call i64 @rt_root(i64 %t7445)
  store i64 %t7446, ptr @"scheme.base:port?"
  ret i64 17
}

define i64 @"scheme.base:__init_156"() {
entry:
  %t7456 = call ptr @rt_alloc_words(i64 1)
  %t7457 = ptrtoint ptr %t7456 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:input-port?" to i64), ptr %t7456
  %t7458 = or i64 %t7457, 4
  %t7459 = call i64 @rt_root(i64 %t7458)
  store i64 %t7459, ptr @"scheme.base:input-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_157"() {
entry:
  %t7470 = call ptr @rt_alloc_words(i64 1)
  %t7471 = ptrtoint ptr %t7470 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:output-port?" to i64), ptr %t7470
  %t7472 = or i64 %t7471, 4
  %t7473 = call i64 @rt_root(i64 %t7472)
  store i64 %t7473, ptr @"scheme.base:output-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_158"() {
entry:
  %t7484 = call ptr @rt_alloc_words(i64 1)
  %t7485 = ptrtoint ptr %t7484 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:textual-port?" to i64), ptr %t7484
  %t7486 = or i64 %t7485, 4
  %t7487 = call i64 @rt_root(i64 %t7486)
  store i64 %t7487, ptr @"scheme.base:textual-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_159"() {
entry:
  %t7497 = call ptr @rt_alloc_words(i64 1)
  %t7498 = ptrtoint ptr %t7497 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:binary-port?" to i64), ptr %t7497
  %t7499 = or i64 %t7498, 4
  %t7500 = call i64 @rt_root(i64 %t7499)
  store i64 %t7500, ptr @"scheme.base:binary-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_160"() {
entry:
  %t7511 = call ptr @rt_alloc_words(i64 1)
  %t7512 = ptrtoint ptr %t7511 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:input-port-open?" to i64), ptr %t7511
  %t7513 = or i64 %t7512, 4
  %t7514 = call i64 @rt_root(i64 %t7513)
  store i64 %t7514, ptr @"scheme.base:input-port-open?"
  ret i64 17
}

define i64 @"scheme.base:__init_161"() {
entry:
  %t7525 = call ptr @rt_alloc_words(i64 1)
  %t7526 = ptrtoint ptr %t7525 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:output-port-open?" to i64), ptr %t7525
  %t7527 = or i64 %t7526, 4
  %t7528 = call i64 @rt_root(i64 %t7527)
  store i64 %t7528, ptr @"scheme.base:output-port-open?"
  ret i64 17
}

define i64 @"scheme.base:__init_162"() {
entry:
  %t7563 = call ptr @rt_alloc_words(i64 1)
  %t7564 = ptrtoint ptr %t7563 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%check-input-port" to i64), ptr %t7563
  %t7565 = or i64 %t7564, 4
  %t7566 = call i64 @rt_root(i64 %t7565)
  store i64 %t7566, ptr @"scheme.base:%check-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_163"() {
entry:
  %t7599 = call ptr @rt_alloc_words(i64 1)
  %t7600 = ptrtoint ptr %t7599 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%input-port-arg" to i64), ptr %t7599
  %t7601 = or i64 %t7600, 4
  %t7602 = call i64 @rt_root(i64 %t7601)
  store i64 %t7602, ptr @"scheme.base:%input-port-arg"
  ret i64 17
}

define i64 @"scheme.base:__init_164"() {
entry:
  %t7628 = call ptr @rt_alloc_words(i64 1)
  %t7629 = ptrtoint ptr %t7628 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%check-output-port" to i64), ptr %t7628
  %t7630 = or i64 %t7629, 4
  %t7631 = call i64 @rt_root(i64 %t7630)
  store i64 %t7631, ptr @"scheme.base:%check-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_165"() {
entry:
  %t7635 = call ptr @rt_alloc_words(i64 1)
  %t7636 = ptrtoint ptr %t7635 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:open-input-string" to i64), ptr %t7635
  %t7637 = or i64 %t7636, 4
  %t7638 = call i64 @rt_root(i64 %t7637)
  store i64 %t7638, ptr @"scheme.base:open-input-string"
  ret i64 17
}

define i64 @"scheme.base:__init_166"() {
entry:
  %t7659 = call ptr @rt_alloc_words(i64 1)
  %t7660 = ptrtoint ptr %t7659 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%port-at-eof?" to i64), ptr %t7659
  %t7661 = or i64 %t7660, 4
  %t7662 = call i64 @rt_root(i64 %t7661)
  store i64 %t7662, ptr @"scheme.base:%port-at-eof?"
  ret i64 17
}

define i64 @"scheme.base:__init_167"() {
entry:
  %t7730 = call ptr @rt_alloc_words(i64 1)
  %t7731 = ptrtoint ptr %t7730 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-char" to i64), ptr %t7730
  %t7732 = or i64 %t7731, 4
  %t7733 = call i64 @rt_root(i64 %t7732)
  store i64 %t7733, ptr @"scheme.base:read-char"
  ret i64 17
}

define i64 @"scheme.base:__init_168"() {
entry:
  %t7783 = call ptr @rt_alloc_words(i64 1)
  %t7784 = ptrtoint ptr %t7783 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:peek-char" to i64), ptr %t7783
  %t7785 = or i64 %t7784, 4
  %t7786 = call i64 @rt_root(i64 %t7785)
  store i64 %t7786, ptr @"scheme.base:peek-char"
  ret i64 17
}

define i64 @"scheme.base:__init_169"() {
entry:
  %t7941 = call ptr @rt_alloc_words(i64 1)
  %t7942 = ptrtoint ptr %t7941 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-line" to i64), ptr %t7941
  %t7943 = or i64 %t7942, 4
  %t7944 = call i64 @rt_root(i64 %t7943)
  store i64 %t7944, ptr @"scheme.base:read-line"
  ret i64 17
}

define i64 @"scheme.base:__init_170"() {
entry:
  %t8048 = call ptr @rt_alloc_words(i64 1)
  %t8049 = ptrtoint ptr %t8048 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-string" to i64), ptr %t8048
  %t8050 = or i64 %t8049, 4
  %t8051 = call i64 @rt_root(i64 %t8050)
  store i64 %t8051, ptr @"scheme.base:read-string"
  ret i64 17
}

define i64 @"scheme.base:__init_171"() {
entry:
  %t8065 = call ptr @rt_alloc_words(i64 1)
  %t8066 = ptrtoint ptr %t8065 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:open-output-string" to i64), ptr %t8065
  %t8067 = or i64 %t8066, 4
  %t8068 = call i64 @rt_root(i64 %t8067)
  store i64 %t8068, ptr @"scheme.base:open-output-string"
  ret i64 17
}

define i64 @"scheme.base:__init_172"() {
entry:
  %t8099 = call ptr @rt_alloc_words(i64 1)
  %t8100 = ptrtoint ptr %t8099 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:get-output-string" to i64), ptr %t8099
  %t8101 = or i64 %t8100, 4
  %t8102 = call i64 @rt_root(i64 %t8101)
  store i64 %t8102, ptr @"scheme.base:get-output-string"
  ret i64 17
}

define i64 @"scheme.base:__init_173"() {
entry:
  %t8168 = call ptr @rt_alloc_words(i64 1)
  %t8169 = ptrtoint ptr %t8168 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:flush-output-port" to i64), ptr %t8168
  %t8170 = or i64 %t8169, 4
  %t8171 = call i64 @rt_root(i64 %t8170)
  store i64 %t8171, ptr @"scheme.base:flush-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_174"() {
entry:
  %t8209 = call ptr @rt_alloc_words(i64 1)
  %t8210 = ptrtoint ptr %t8209 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:close-port" to i64), ptr %t8209
  %t8211 = or i64 %t8210, 4
  %t8212 = call i64 @rt_root(i64 %t8211)
  store i64 %t8212, ptr @"scheme.base:close-port"
  ret i64 17
}

define i64 @"scheme.base:__init_175"() {
entry:
  %t8235 = call ptr @rt_alloc_words(i64 1)
  %t8236 = ptrtoint ptr %t8235 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:close-input-port" to i64), ptr %t8235
  %t8237 = or i64 %t8236, 4
  %t8238 = call i64 @rt_root(i64 %t8237)
  store i64 %t8238, ptr @"scheme.base:close-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_176"() {
entry:
  %t8261 = call ptr @rt_alloc_words(i64 1)
  %t8262 = ptrtoint ptr %t8261 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:close-output-port" to i64), ptr %t8261
  %t8263 = or i64 %t8262, 4
  %t8264 = call i64 @rt_root(i64 %t8263)
  store i64 %t8264, ptr @"scheme.base:close-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_177"() {
entry:
  %t8290 = call ptr @rt_alloc_words(i64 1)
  %t8291 = ptrtoint ptr %t8290 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:char-ready?" to i64), ptr %t8290
  %t8292 = or i64 %t8291, 4
  %t8293 = call i64 @rt_root(i64 %t8292)
  store i64 %t8293, ptr @"scheme.base:char-ready?"
  ret i64 17
}

define i64 @"scheme.base:__init_178"() {
entry:
  %t8319 = call ptr @rt_alloc_words(i64 1)
  %t8320 = ptrtoint ptr %t8319 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:u8-ready?" to i64), ptr %t8319
  %t8321 = or i64 %t8320, 4
  %t8322 = call i64 @rt_root(i64 %t8321)
  store i64 %t8322, ptr @"scheme.base:u8-ready?"
  ret i64 17
}

define i64 @"scheme.base:__init_179"() {
entry:
  %t8368 = call ptr @rt_alloc_words(i64 1)
  %t8369 = ptrtoint ptr %t8368 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%check-binary-port" to i64), ptr %t8368
  %t8370 = or i64 %t8369, 4
  %t8371 = call i64 @rt_root(i64 %t8370)
  store i64 %t8371, ptr @"scheme.base:%check-binary-port"
  ret i64 17
}

define i64 @"scheme.base:__init_180"() {
entry:
  %t8389 = call ptr @rt_alloc_words(i64 1)
  %t8390 = ptrtoint ptr %t8389 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%binary-input-arg" to i64), ptr %t8389
  %t8391 = or i64 %t8390, 4
  %t8392 = call i64 @rt_root(i64 %t8391)
  store i64 %t8392, ptr @"scheme.base:%binary-input-arg"
  ret i64 17
}

define i64 @"scheme.base:__init_181"() {
entry:
  %t8410 = call ptr @rt_alloc_words(i64 1)
  %t8411 = ptrtoint ptr %t8410 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%binary-output-arg" to i64), ptr %t8410
  %t8412 = or i64 %t8411, 4
  %t8413 = call i64 @rt_root(i64 %t8412)
  store i64 %t8413, ptr @"scheme.base:%binary-output-arg"
  ret i64 17
}

define i64 @"scheme.base:__init_182"() {
entry:
  %t8524 = call ptr @rt_alloc_words(i64 1)
  %t8525 = ptrtoint ptr %t8524 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%byte-range" to i64), ptr %t8524
  %t8526 = or i64 %t8525, 4
  %t8527 = call i64 @rt_root(i64 %t8526)
  store i64 %t8527, ptr @"scheme.base:%byte-range"
  ret i64 17
}

define i64 @"scheme.base:__init_183"() {
entry:
  %t8547 = call ptr @rt_alloc_words(i64 1)
  %t8548 = ptrtoint ptr %t8547 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:open-input-bytevector" to i64), ptr %t8547
  %t8549 = or i64 %t8548, 4
  %t8550 = call i64 @rt_root(i64 %t8549)
  store i64 %t8550, ptr @"scheme.base:open-input-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_184"() {
entry:
  %t8555 = call ptr @rt_alloc_words(i64 1)
  %t8556 = ptrtoint ptr %t8555 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:open-output-bytevector" to i64), ptr %t8555
  %t8557 = or i64 %t8556, 4
  %t8558 = call i64 @rt_root(i64 %t8557)
  store i64 %t8558, ptr @"scheme.base:open-output-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_185"() {
entry:
  %t8590 = call ptr @rt_alloc_words(i64 1)
  %t8591 = ptrtoint ptr %t8590 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:get-output-bytevector" to i64), ptr %t8590
  %t8592 = or i64 %t8591, 4
  %t8593 = call i64 @rt_root(i64 %t8592)
  store i64 %t8593, ptr @"scheme.base:get-output-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_186"() {
entry:
  %t8613 = call ptr @rt_alloc_words(i64 1)
  %t8614 = ptrtoint ptr %t8613 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%byte-at-eof?" to i64), ptr %t8613
  %t8615 = or i64 %t8614, 4
  %t8616 = call i64 @rt_root(i64 %t8615)
  store i64 %t8616, ptr @"scheme.base:%byte-at-eof?"
  ret i64 17
}

define i64 @"scheme.base:__init_187"() {
entry:
  %t8682 = call ptr @rt_alloc_words(i64 1)
  %t8683 = ptrtoint ptr %t8682 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-u8" to i64), ptr %t8682
  %t8684 = or i64 %t8683, 4
  %t8685 = call i64 @rt_root(i64 %t8684)
  store i64 %t8685, ptr @"scheme.base:read-u8"
  ret i64 17
}

define i64 @"scheme.base:__init_188"() {
entry:
  %t8733 = call ptr @rt_alloc_words(i64 1)
  %t8734 = ptrtoint ptr %t8733 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:peek-u8" to i64), ptr %t8733
  %t8735 = or i64 %t8734, 4
  %t8736 = call i64 @rt_root(i64 %t8735)
  store i64 %t8736, ptr @"scheme.base:peek-u8"
  ret i64 17
}

define i64 @"scheme.base:__init_189"() {
entry:
  %t8826 = call ptr @rt_alloc_words(i64 1)
  %t8827 = ptrtoint ptr %t8826 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-bytevector" to i64), ptr %t8826
  %t8828 = or i64 %t8827, 4
  %t8829 = call i64 @rt_root(i64 %t8828)
  store i64 %t8829, ptr @"scheme.base:read-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_190"() {
entry:
  %t9029 = call ptr @rt_alloc_words(i64 1)
  %t9030 = ptrtoint ptr %t9029 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-bytevector!" to i64), ptr %t9029
  %t9031 = or i64 %t9030, 4
  %t9032 = call i64 @rt_root(i64 %t9031)
  store i64 %t9032, ptr @"scheme.base:read-bytevector!"
  ret i64 17
}

define i64 @"scheme.base:__init_191"() {
entry:
  %t9077 = call ptr @rt_alloc_words(i64 1)
  %t9078 = ptrtoint ptr %t9077 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%byte-reserve!" to i64), ptr %t9077
  %t9079 = or i64 %t9078, 4
  %t9080 = call i64 @rt_root(i64 %t9079)
  store i64 %t9080, ptr @"scheme.base:%byte-reserve!"
  ret i64 17
}

define i64 @"scheme.base:__init_192"() {
entry:
  %t9250 = call ptr @rt_alloc_words(i64 1)
  %t9251 = ptrtoint ptr %t9250 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:write-u8" to i64), ptr %t9250
  %t9252 = or i64 %t9251, 4
  %t9253 = call i64 @rt_root(i64 %t9252)
  store i64 %t9253, ptr @"scheme.base:write-u8"
  ret i64 17
}

define i64 @"scheme.base:__init_193"() {
entry:
  %t9385 = call ptr @rt_alloc_words(i64 1)
  %t9386 = ptrtoint ptr %t9385 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:write-bytevector" to i64), ptr %t9385
  %t9387 = or i64 %t9386, 4
  %t9388 = call i64 @rt_root(i64 %t9387)
  store i64 %t9388, ptr @"scheme.base:write-bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_194"() {
entry:
  %t9406 = call ptr @rt_alloc_words(i64 1)
  %t9407 = ptrtoint ptr %t9406 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%flush-binary-file" to i64), ptr %t9406
  %t9408 = or i64 %t9407, 4
  %t9409 = call i64 @rt_root(i64 %t9408)
  store i64 %t9409, ptr @"scheme.base:%flush-binary-file"
  ret i64 17
}

define i64 @"scheme.base:__init_195"() {
entry:
  %t9455 = call ptr @rt_alloc_words(i64 1)
  %t9456 = ptrtoint ptr %t9455 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string->utf8" to i64), ptr %t9455
  %t9457 = or i64 %t9456, 4
  %t9458 = call i64 @rt_root(i64 %t9457)
  store i64 %t9458, ptr @"scheme.base:string->utf8"
  ret i64 17
}

define i64 @"scheme.base:__init_196"() {
entry:
  %t9538 = call ptr @rt_alloc_words(i64 1)
  %t9539 = ptrtoint ptr %t9538 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:utf8->string" to i64), ptr %t9538
  %t9540 = or i64 %t9539, 4
  %t9541 = call i64 @rt_root(i64 %t9540)
  store i64 %t9541, ptr @"scheme.base:utf8->string"
  ret i64 17
}

define i64 @"scheme.base:__init_197"() {
entry:
  %t9542 = call i64 @rt_root(i64 1)
  store i64 %t9542, ptr @"scheme.base:%stdout-port"
  ret i64 17
}

define i64 @"scheme.base:__init_198"() {
entry:
  %t9543 = call i64 @rt_root(i64 1)
  store i64 %t9543, ptr @"scheme.base:%stderr-port"
  ret i64 17
}

define i64 @"scheme.base:__init_199"() {
entry:
  %t9544 = call i64 @rt_root(i64 1)
  store i64 %t9544, ptr @"scheme.base:%stdin-port"
  ret i64 17
}

define i64 @"scheme.base:__init_200"() {
entry:
  %t9588 = call ptr @rt_alloc_words(i64 1)
  %t9589 = ptrtoint ptr %t9588 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:current-output-port" to i64), ptr %t9588
  %t9590 = or i64 %t9589, 4
  %t9591 = call i64 @rt_root(i64 %t9590)
  store i64 %t9591, ptr @"scheme.base:current-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_201"() {
entry:
  %t9629 = call ptr @rt_alloc_words(i64 1)
  %t9630 = ptrtoint ptr %t9629 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:current-error-port" to i64), ptr %t9629
  %t9631 = or i64 %t9630, 4
  %t9632 = call i64 @rt_root(i64 %t9631)
  store i64 %t9632, ptr @"scheme.base:current-error-port"
  ret i64 17
}

define i64 @"scheme.base:__init_202"() {
entry:
  %t9670 = call ptr @rt_alloc_words(i64 1)
  %t9671 = ptrtoint ptr %t9670 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:current-input-port" to i64), ptr %t9670
  %t9672 = or i64 %t9671, 4
  %t9673 = call i64 @rt_root(i64 %t9672)
  store i64 %t9673, ptr @"scheme.base:current-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_203"() {
entry:
  %t9716 = call ptr @rt_alloc_words(i64 1)
  %t9717 = ptrtoint ptr %t9716 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:call-with-port" to i64), ptr %t9716
  %t9718 = or i64 %t9717, 4
  %t9719 = call i64 @rt_root(i64 %t9718)
  store i64 %t9719, ptr @"scheme.base:call-with-port"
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

