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

@.str.proc.0 = private unnamed_addr constant [10 x i8] c"fold-left\00"
@.proc.1 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.0, ptr null, i64 0 }
@.str.proc.2 = private unnamed_addr constant [7 x i8] c"andmap\00"
@.proc.3 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.2, ptr null, i64 0 }
@.str.proc.4 = private unnamed_addr constant [5 x i8] c"memp\00"
@.proc.5 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.4, ptr null, i64 0 }
@.str.proc.6 = private unnamed_addr constant [10 x i8] c"list-head\00"
@.proc.7 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.6, ptr null, i64 0 }
@.str.proc.8 = private unnamed_addr constant [14 x i8] c"%raise-kinded\00"
@.proc.9 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.8, ptr null, i64 0 }
@.str.lit.10 = private unnamed_addr constant [3 x i8] c": \00"
@.str.proc.11 = private unnamed_addr constant [12 x i8] c"%read-error\00"
@.proc.12 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.11, ptr null, i64 0 }
@.str.sym.13 = private unnamed_addr constant [5 x i8] c"read\00"
@.str.proc.14 = private unnamed_addr constant [16 x i8] c"with-parameters\00"
@.proc.15 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.14, ptr null, i64 0 }
@.str.proc.16 = private unnamed_addr constant [16 x i8] c"make-hash-table\00"
@.proc.17 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.16, ptr null, i64 0 }
@.str.proc.18 = private unnamed_addr constant [19 x i8] c"make-eq-hash-table\00"
@.proc.19 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.18, ptr null, i64 0 }
@.str.proc.20 = private unnamed_addr constant [12 x i8] c"hash-table?\00"
@.proc.21 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.20, ptr null, i64 0 }
@.str.proc.22 = private unnamed_addr constant [10 x i8] c"%ht-count\00"
@.proc.23 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.22, ptr null, i64 0 }
@.str.proc.24 = private unnamed_addr constant [12 x i8] c"%ht-buckets\00"
@.proc.25 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.24, ptr null, i64 0 }
@.str.proc.26 = private unnamed_addr constant [14 x i8] c"%ht-identity?\00"
@.proc.27 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.26, ptr null, i64 0 }
@.str.proc.28 = private unnamed_addr constant [15 x i8] c"%ht-set-count!\00"
@.proc.29 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.28, ptr null, i64 0 }
@.str.proc.30 = private unnamed_addr constant [17 x i8] c"%ht-set-buckets!\00"
@.proc.31 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.30, ptr null, i64 0 }
@.str.proc.32 = private unnamed_addr constant [9 x i8] c"%ht-hash\00"
@.proc.33 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.32, ptr null, i64 0 }
@.str.proc.34 = private unnamed_addr constant [10 x i8] c"%ht-key=?\00"
@.proc.35 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.34, ptr null, i64 0 }
@.str.proc.36 = private unnamed_addr constant [10 x i8] c"%ht-index\00"
@.proc.37 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.36, ptr null, i64 0 }
@.str.proc.38 = private unnamed_addr constant [10 x i8] c"%ht-assoc\00"
@.proc.39 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.38, ptr null, i64 0 }
@.str.proc.40 = private unnamed_addr constant [11 x i8] c"%ht-remove\00"
@.proc.41 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.40, ptr null, i64 0 }
@.str.proc.42 = private unnamed_addr constant [23 x i8] c"hash-table-ref/default\00"
@.proc.43 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.42, ptr null, i64 0 }
@.str.proc.44 = private unnamed_addr constant [21 x i8] c"hash-table-contains?\00"
@.proc.45 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.44, ptr null, i64 0 }
@.str.proc.46 = private unnamed_addr constant [15 x i8] c"hash-table-ref\00"
@.proc.47 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.46, ptr null, i64 0 }
@.str.lit.48 = private unnamed_addr constant [30 x i8] c"hash-table-ref: key not found\00"
@.str.proc.49 = private unnamed_addr constant [16 x i8] c"hash-table-set!\00"
@.proc.50 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.49, ptr null, i64 0 }
@.str.proc.51 = private unnamed_addr constant [19 x i8] c"hash-table-delete!\00"
@.proc.52 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.51, ptr null, i64 0 }
@.str.proc.53 = private unnamed_addr constant [6 x i8] c"bloop\00"
@.proc.54 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.53, ptr null, i64 0 }
@.str.proc.55 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.56 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.55, ptr null, i64 0 }
@.str.proc.57 = private unnamed_addr constant [10 x i8] c"%ht-grow!\00"
@.proc.58 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.57, ptr null, i64 0 }
@.str.proc.59 = private unnamed_addr constant [16 x i8] c"hash-table-size\00"
@.proc.60 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.59, ptr null, i64 0 }
@.str.proc.61 = private unnamed_addr constant [17 x i8] c"%ht-fold-buckets\00"
@.proc.62 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.61, ptr null, i64 0 }
@.str.proc.63 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.64 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.63, ptr null, i64 0 }
@.str.proc.65 = private unnamed_addr constant [18 x i8] c"hash-table->alist\00"
@.proc.66 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.65, ptr null, i64 0 }
@.str.proc.67 = private unnamed_addr constant [16 x i8] c"hash-table-keys\00"
@.proc.68 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.67, ptr null, i64 0 }
@.str.proc.69 = private unnamed_addr constant [18 x i8] c"hash-table-values\00"
@.proc.70 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.69, ptr null, i64 0 }
@.str.proc.71 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.72 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.71, ptr null, i64 0 }
@.str.lit.73 = private unnamed_addr constant [2 x i8] c":\00"
@.str.lit.74 = private unnamed_addr constant [2 x i8] c":\00"
@.str.lit.75 = private unnamed_addr constant [9 x i8] c": read: \00"
@.str.proc.76 = private unnamed_addr constant [10 x i8] c"rd-report\00"
@.proc.77 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.76, ptr null, i64 0 }
@.str.sym.78 = private unnamed_addr constant [17 x i8] c"rd-block-comment\00"
@.str.lit.79 = private unnamed_addr constant [30 x i8] c"unterminated block comment #|\00"
@.str.lit.80 = private unnamed_addr constant [17 x i8] c" opened at index\00"
@.str.sym.81 = private unnamed_addr constant [7 x i8] c"rd-bar\00"
@.str.lit.82 = private unnamed_addr constant [26 x i8] c"unterminated |identifier|\00"
@.str.lit.83 = private unnamed_addr constant [17 x i8] c" opened at index\00"
@.str.sym.84 = private unnamed_addr constant [21 x i8] c"rd-unterminated-list\00"
@.str.lit.85 = private unnamed_addr constant [14 x i8] c"unterminated \00"
@.str.lit.86 = private unnamed_addr constant [7 x i8] c"list [\00"
@.str.lit.87 = private unnamed_addr constant [16 x i8] c"bytevector #u8(\00"
@.str.lit.88 = private unnamed_addr constant [10 x i8] c"vector #(\00"
@.str.lit.89 = private unnamed_addr constant [7 x i8] c"list (\00"
@.str.lit.90 = private unnamed_addr constant [17 x i8] c" opened at index\00"
@.str.sym.91 = private unnamed_addr constant [23 x i8] c"rd-unterminated-string\00"
@.str.lit.92 = private unnamed_addr constant [22 x i8] c"unterminated string \22\00"
@.str.lit.93 = private unnamed_addr constant [17 x i8] c" opened at index\00"
@.str.sym.94 = private unnamed_addr constant [13 x i8] c"rd-char-name\00"
@.str.lit.95 = private unnamed_addr constant [23 x i8] c"unknown character name\00"
@.str.sym.96 = private unnamed_addr constant [14 x i8] c"rd-hash-token\00"
@.str.lit.97 = private unnamed_addr constant [45 x i8] c"not a boolean; write #t, #true, #f or #false\00"
@.str.sym.98 = private unnamed_addr constant [19 x i8] c"rd-label-duplicate\00"
@.str.lit.99 = private unnamed_addr constant [22 x i8] c"duplicate datum label\00"
@.str.sym.100 = private unnamed_addr constant [20 x i8] c"rd-label-unresolved\00"
@.str.lit.101 = private unnamed_addr constant [48 x i8] c"datum label reference has no earlier definition\00"
@.str.sym.102 = private unnamed_addr constant [14 x i8] c"rd-label-self\00"
@.str.lit.103 = private unnamed_addr constant [56 x i8] c"datum label cannot be defined as only its own reference\00"
@.str.sym.104 = private unnamed_addr constant [9 x i8] c"rd-label\00"
@.str.lit.105 = private unnamed_addr constant [22 x i8] c"malformed datum label\00"
@.str.sym.106 = private unnamed_addr constant [7 x i8] c"rd-eof\00"
@.str.lit.107 = private unnamed_addr constant [40 x i8] c"end of input where a datum was expected\00"
@.str.lit.108 = private unnamed_addr constant [11 x i8] c", at index\00"
@.str.sym.109 = private unnamed_addr constant [14 x i8] c"rd-unexpected\00"
@.str.lit.110 = private unnamed_addr constant [14 x i8] c"no datum here\00"
@.str.lit.111 = private unnamed_addr constant [11 x i8] c", at index\00"
@.str.sym.112 = private unnamed_addr constant [12 x i8] c"rd-rational\00"
@.str.lit.113 = private unnamed_addr constant [57 x i8] c"rational literal syntax is not supported -- Emit has no \00"
@.str.lit.114 = private unnamed_addr constant [39 x i8] c"exact rationals; write 0.5, or (/ 1 2)\00"
@.str.lit.115 = private unnamed_addr constant [20 x i8] c"unrecognized syntax\00"
@.str.proc.116 = private unnamed_addr constant [17 x i8] c"read-from-string\00"
@.proc.117 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.116, ptr null, i64 0 }
@.str.proc.118 = private unnamed_addr constant [21 x i8] c"read-all-from-string\00"
@.proc.119 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.118, ptr null, i64 0 }
@.str.proc.120 = private unnamed_addr constant [24 x i8] c"read-all-from-string-ci\00"
@.proc.121 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.120, ptr null, i64 0 }
@.str.proc.122 = private unnamed_addr constant [21 x i8] c"read-all-from-source\00"
@.proc.123 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.122, ptr null, i64 0 }
@.str.proc.124 = private unnamed_addr constant [24 x i8] c"read-all-from-source-ci\00"
@.proc.125 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.124, ptr null, i64 0 }
@.str.proc.126 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.127 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.126, ptr null, i64 0 }
@.str.proc.128 = private unnamed_addr constant [7 x i8] c"rd-all\00"
@.proc.129 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.128, ptr null, i64 0 }
@.str.proc.130 = private unnamed_addr constant [13 x i8] c"port-closed?\00"
@.proc.131 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.130, ptr null, i64 0 }
@"scheme.base:zero?" = external global i64
@"scheme.base:raise" = external global i64
@"scheme.base:for-each" = external global i64
@"scheme.base:map" = external global i64
@"emit.internal:dynamic-wind" = external global i64
@"scheme.base:vector" = external global i64
@"scheme.base:error" = external global i64
@"scheme.base:number->string" = external global i64
@"scheme.base:char=?" = external global i64
@"emit.internal:rd-fail-pos" = external global i64
@"emit.internal:rd-token-at" = external global i64
@"emit.internal:rd-state" = external global i64
@"emit.internal:rd-finish" = external global i64
@"emit.internal:rd-datum" = external global i64
@"emit.internal:rd-skip-ws" = external global i64
@"emit.internal:rd-fail?" = external global i64
@"emit.internal:rd-state-child" = external global i64
@"scheme.base:reverse" = external global i64
declare fastcc i64 @"scheme.base:code:zero?"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"scheme.base:code:raise"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"scheme.base:code:for-each"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"min-entry:$scheme.base$ccode$cmap"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:dynamic-wind"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"scheme.base:code:vector"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"scheme.base:code:error"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"min-entry:$scheme.base$ccode$cnumber->string"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"min-entry:$scheme.base$ccode$cchar=?"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:rd-fail-pos"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:rd-token-at"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:rd-state"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:rd-finish"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:rd-datum"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:rd-skip-ws"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:rd-fail?"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:rd-state-child"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"scheme.base:code:reverse"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
@"emit.base:__inited" = global i64 0
@"emit.base:fold-left" = global i64 0
@"emit.base:andmap" = global i64 0
@"emit.base:memp" = global i64 0
@"emit.base:list-head" = global i64 0
@"emit.base:%raise-kinded" = global i64 0
@"emit.base:%read-error" = global i64 0
@"emit.base:with-parameters" = global i64 0
@"emit.base:%ht-initial-buckets" = global i64 0
@"emit.base:%ht-load-factor" = global i64 0
@"emit.base:make-hash-table" = global i64 0
@"emit.base:make-eq-hash-table" = global i64 0
@"emit.base:hash-table?" = global i64 0
@"emit.base:%ht-count" = global i64 0
@"emit.base:%ht-buckets" = global i64 0
@"emit.base:%ht-identity?" = global i64 0
@"emit.base:%ht-set-count!" = global i64 0
@"emit.base:%ht-set-buckets!" = global i64 0
@"emit.base:%ht-hash" = global i64 0
@"emit.base:%ht-key=?" = global i64 0
@"emit.base:%ht-index" = global i64 0
@"emit.base:%ht-assoc" = global i64 0
@"emit.base:%ht-remove" = global i64 0
@"emit.base:hash-table-ref/default" = global i64 0
@"emit.base:hash-table-contains?" = global i64 0
@"emit.base:hash-table-ref" = global i64 0
@"emit.base:hash-table-set!" = global i64 0
@"emit.base:hash-table-delete!" = global i64 0
@"emit.base:%ht-grow!" = global i64 0
@"emit.base:hash-table-size" = global i64 0
@"emit.base:%ht-fold-buckets" = global i64 0
@"emit.base:hash-table->alist" = global i64 0
@"emit.base:hash-table-keys" = global i64 0
@"emit.base:hash-table-values" = global i64 0
@"emit.base:rd-report" = global i64 0
@"emit.base:read-from-string" = global i64 0
@"emit.base:read-all-from-string" = global i64 0
@"emit.base:read-all-from-string-ci" = global i64 0
@"emit.base:read-all-from-source" = global i64 0
@"emit.base:read-all-from-source-ci" = global i64 0
@"emit.base:rd-all" = global i64 0
@"emit.base:port-closed?" = global i64 0
define fastcc i64 @"emit.base:code:fold-left"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1 = icmp eq i64 %argc, 3
  br i1 %t1, label %argok2, label %arityerr1
arityerr1:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.1)
  unreachable
argok2:
  %t2 = call i64 @rt_null_p(i64 %a2)
  %t3 = icmp ne i64 %t2, 1
  br i1 %t3, label %then3, label %else4
then3:
  ret i64 %a1
else4:
  %t4 = call i64 @rt_car(i64 %a2)
  call void @rt_check_callable(i64 %a0)
  %t5 = and i64 %a0, -8
  %t6 = inttoptr i64 %t5 to ptr
  %t7 = load i64, ptr %t6
  %t8 = inttoptr i64 %t7 to ptr
  %t9 = call fastcc i64%t8(i64 %a0, i64 2, i64 %a1, i64 %t4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10 = call i64 @rt_cdr(i64 %a2)
  %t11 = load i64, ptr @"emit.base:fold-left"
  call void @rt_check_callable(i64 %t11)
  %t12 = and i64 %t11, -8
  %t13 = inttoptr i64 %t12 to ptr
  %t14 = load i64, ptr %t13
  %t15 = inttoptr i64 %t14 to ptr
  %t16 = musttail call fastcc i64 %t15(i64 %t11, i64 3, i64 %a0, i64 %t9, i64 %t10, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t16
}

define fastcc i64 @"emit.base:code:andmap"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t21 = icmp eq i64 %argc, 2
  br i1 %t21, label %argok6, label %arityerr5
arityerr5:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.3)
  unreachable
argok6:
  %t22 = call i64 @rt_null_p(i64 %a1)
  %t23 = icmp ne i64 %t22, 1
  br i1 %t23, label %then7, label %else8
then7:
  ret i64 257
else8:
  %t24 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t25 = and i64 %a0, -8
  %t26 = inttoptr i64 %t25 to ptr
  %t27 = load i64, ptr %t26
  %t28 = inttoptr i64 %t27 to ptr
  %t29 = call fastcc i64%t28(i64 %a0, i64 1, i64 %t24, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t30 = icmp ne i64 %t29, 1
  br i1 %t30, label %then9, label %else10
then9:
  %t31 = call i64 @rt_cdr(i64 %a1)
  %t32 = load i64, ptr @"emit.base:andmap"
  call void @rt_check_callable(i64 %t32)
  %t33 = and i64 %t32, -8
  %t34 = inttoptr i64 %t33 to ptr
  %t35 = load i64, ptr %t34
  %t36 = inttoptr i64 %t35 to ptr
  %t37 = musttail call fastcc i64 %t36(i64 %t32, i64 2, i64 %a0, i64 %t31, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t37
else10:
  ret i64 1
}

define fastcc i64 @"emit.base:code:memp"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t42 = icmp eq i64 %argc, 2
  br i1 %t42, label %argok12, label %arityerr11
arityerr11:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.5)
  unreachable
argok12:
  %t43 = call i64 @rt_null_p(i64 %a1)
  %t44 = icmp ne i64 %t43, 1
  br i1 %t44, label %then13, label %else14
then13:
  ret i64 1
else14:
  %t45 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t46 = and i64 %a0, -8
  %t47 = inttoptr i64 %t46 to ptr
  %t48 = load i64, ptr %t47
  %t49 = inttoptr i64 %t48 to ptr
  %t50 = call fastcc i64%t49(i64 %a0, i64 1, i64 %t45, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t51 = icmp ne i64 %t50, 1
  br i1 %t51, label %then15, label %else16
then15:
  ret i64 %a1
else16:
  %t52 = call i64 @rt_cdr(i64 %a1)
  %t53 = load i64, ptr @"emit.base:memp"
  call void @rt_check_callable(i64 %t53)
  %t54 = and i64 %t53, -8
  %t55 = inttoptr i64 %t54 to ptr
  %t56 = load i64, ptr %t55
  %t57 = inttoptr i64 %t56 to ptr
  %t58 = musttail call fastcc i64 %t57(i64 %t53, i64 2, i64 %a0, i64 %t52, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t58
}

define fastcc i64 @"emit.base:code:list-head"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t63 = icmp eq i64 %argc, 2
  br i1 %t63, label %argok18, label %arityerr17
arityerr17:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.7)
  unreachable
argok18:
  %t64 = load i64, ptr @"scheme.base:zero?"
  %t65 = call fastcc i64 @"scheme.base:code:zero?"(i64 %t64, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t66 = icmp ne i64 %t65, 1
  br i1 %t66, label %then19, label %else20
then19:
  ret i64 2
else20:
  %t67 = call i64 @rt_car(i64 %a0)
  %t68 = call i64 @rt_cdr(i64 %a0)
  %t69 = or i64 %a1, 8
  %t70 = and i64 %t69, 7
  %t71 = icmp eq i64 %t70, 0
  br i1 %t71, label %fixfast21, label %fixslow22
fixfast21:
  %t72 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a1, i64 8)
  %t73 = extractvalue {i64, i1} %t72, 0
  %t74 = extractvalue {i64, i1} %t72, 1
  br i1 %t74, label %fixslow22, label %fixmerge23
fixslow22:
  %t75 = call i64 @rt_sub(i64 %a1, i64 8)
  br label %fixmerge23
fixmerge23:
  %t76 = phi i64 [ %t73, %fixfast21 ], [ %t75, %fixslow22 ]
  %t77 = load i64, ptr @"emit.base:list-head"
  call void @rt_check_callable(i64 %t77)
  %t78 = and i64 %t77, -8
  %t79 = inttoptr i64 %t78 to ptr
  %t80 = load i64, ptr %t79
  %t81 = inttoptr i64 %t80 to ptr
  %t82 = call fastcc i64%t81(i64 %t77, i64 2, i64 %t68, i64 %t76, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t83 = call i64 @rt_cons(i64 %t67, i64 %t82)
  ret i64 %t83
}

define fastcc i64 @"emit.base:code:%raise-kinded"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t88 = icmp eq i64 %argc, 3
  br i1 %t88, label %argok25, label %arityerr24
arityerr24:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.9)
  unreachable
argok25:
  %t89 = call i64 @rt_string_p(i64 %a1)
  %t90 = icmp ne i64 %t89, 1
  br i1 %t90, label %then26, label %else27
then26:
  %t91 = call i64 @rt_make_error_object_kind(i64 %a1, i64 %a2, i64 %a0)
  %t92 = load i64, ptr @"scheme.base:raise"
  %t93 = musttail call fastcc i64 @"scheme.base:code:raise"(i64 %t92, i64 1, i64 %t91, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t93
else27:
  %t94 = call i64 @rt_symbol_to_string(i64 %a1)
  %t95 = call i64 @rt_make_string(ptr @.str.lit.10, i64 2)
  %t96 = call i64 @rt_car(i64 %a2)
  %t97 = call i64 @rt_string_append(i64 %t95, i64 %t96)
  %t98 = call i64 @rt_string_append(i64 %t94, i64 %t97)
  %t99 = call i64 @rt_cdr(i64 %a2)
  %t100 = call i64 @rt_make_error_object_kind(i64 %t98, i64 %t99, i64 %a0)
  %t101 = load i64, ptr @"scheme.base:raise"
  %t102 = musttail call fastcc i64 @"scheme.base:code:raise"(i64 %t101, i64 1, i64 %t100, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t102
}

define fastcc i64 @"emit.base:code:%read-error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t107 = icmp sge i64 %argc, 1
  br i1 %t107, label %argok29, label %arityerr28
arityerr28:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.12)
  unreachable
argok29:
  %t108 = call ptr @rt_alloc_words(i64 8)
  %t109 = getelementptr i64, ptr %t108, i64 0
  store i64 %a0, ptr %t109
  %t110 = getelementptr i64, ptr %t108, i64 1
  store i64 %a1, ptr %t110
  %t111 = getelementptr i64, ptr %t108, i64 2
  store i64 %a2, ptr %t111
  %t112 = getelementptr i64, ptr %t108, i64 3
  store i64 %a3, ptr %t112
  %t113 = getelementptr i64, ptr %t108, i64 4
  store i64 %a4, ptr %t113
  %t114 = getelementptr i64, ptr %t108, i64 5
  store i64 %a5, ptr %t114
  %t115 = getelementptr i64, ptr %t108, i64 6
  store i64 %a6, ptr %t115
  %t116 = getelementptr i64, ptr %t108, i64 7
  store i64 %a7, ptr %t116
  %t117 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t108, ptr %overflow)
  %t118 = call i64 @rt_intern(ptr @.str.sym.13)
  %t119 = load i64, ptr @"emit.base:%raise-kinded"
  call void @rt_check_callable(i64 %t119)
  %t120 = and i64 %t119, -8
  %t121 = inttoptr i64 %t120 to ptr
  %t122 = load i64, ptr %t121
  %t123 = inttoptr i64 %t122 to ptr
  %t124 = musttail call fastcc i64 %t123(i64 %t119, i64 3, i64 %t118, i64 %a0, i64 %t117, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t124
}

define fastcc i64 @"min-entry:$emit.base$ccode$c%read-error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t125 = call i64 @rt_intern(ptr @.str.sym.13)
  %t126 = load i64, ptr @"emit.base:%raise-kinded"
  call void @rt_check_callable(i64 %t126)
  %t127 = and i64 %t126, -8
  %t128 = inttoptr i64 %t127 to ptr
  %t129 = load i64, ptr %t128
  %t130 = inttoptr i64 %t129 to ptr
  %t131 = musttail call fastcc i64 %t130(i64 %t126, i64 3, i64 %t125, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t131
}

define fastcc i64 @"emit.base:code_78"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t136 = icmp eq i64 %argc, 1
  br i1 %t136, label %argok31, label %arityerr30
arityerr30:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok31:
  call void @rt_check_callable(i64 %a0)
  %t137 = and i64 %a0, -8
  %t138 = inttoptr i64 %t137 to ptr
  %t139 = load i64, ptr %t138
  %t140 = inttoptr i64 %t139 to ptr
  %t141 = musttail call fastcc i64 %t140(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t141
}

define fastcc i64 @"emit.base:code_82"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t142 = icmp eq i64 %argc, 2
  br i1 %t142, label %argok33, label %arityerr32
arityerr32:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok33:
  call void @rt_check_callable(i64 %a0)
  %t143 = and i64 %a0, -8
  %t144 = inttoptr i64 %t143 to ptr
  %t145 = load i64, ptr %t144
  %t146 = inttoptr i64 %t145 to ptr
  %t147 = musttail call fastcc i64 %t146(i64 %a0, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t147
}

define fastcc i64 @"emit.base:code_80"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t148 = icmp eq i64 %argc, 0
  br i1 %t148, label %argok35, label %arityerr34
arityerr34:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok35:
  %t149 = call ptr @rt_alloc_words(i64 1)
  %t150 = ptrtoint ptr %t149 to i64
  store i64 ptrtoint (ptr @"emit.base:code_82" to i64), ptr %t149
  %t151 = or i64 %t150, 4
  %t152 = and i64 %self, -8
  %t153 = inttoptr i64 %t152 to ptr
  %t154 = getelementptr i64, ptr %t153, i64 1
  %t155 = load i64, ptr %t154
  %t156 = and i64 %self, -8
  %t157 = inttoptr i64 %t156 to ptr
  %t158 = getelementptr i64, ptr %t157, i64 2
  %t159 = load i64, ptr %t158
  %t160 = load i64, ptr @"scheme.base:for-each"
  %t161 = musttail call fastcc i64 @"scheme.base:code:for-each"(i64 %t160, i64 3, i64 %t151, i64 %t155, i64 %t159, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t161
}

define fastcc i64 @"emit.base:code_86"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t162 = icmp eq i64 %argc, 2
  br i1 %t162, label %argok37, label %arityerr36
arityerr36:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok37:
  call void @rt_check_callable(i64 %a0)
  %t163 = and i64 %a0, -8
  %t164 = inttoptr i64 %t163 to ptr
  %t165 = load i64, ptr %t164
  %t166 = inttoptr i64 %t165 to ptr
  %t167 = musttail call fastcc i64 %t166(i64 %a0, i64 2, i64 %a1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t167
}

define fastcc i64 @"emit.base:code_84"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t168 = icmp eq i64 %argc, 0
  br i1 %t168, label %argok39, label %arityerr38
arityerr38:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok39:
  %t169 = call ptr @rt_alloc_words(i64 1)
  %t170 = ptrtoint ptr %t169 to i64
  store i64 ptrtoint (ptr @"emit.base:code_86" to i64), ptr %t169
  %t171 = or i64 %t170, 4
  %t172 = and i64 %self, -8
  %t173 = inttoptr i64 %t172 to ptr
  %t174 = getelementptr i64, ptr %t173, i64 1
  %t175 = load i64, ptr %t174
  %t176 = and i64 %self, -8
  %t177 = inttoptr i64 %t176 to ptr
  %t178 = getelementptr i64, ptr %t177, i64 2
  %t179 = load i64, ptr %t178
  %t180 = load i64, ptr @"scheme.base:for-each"
  %t181 = musttail call fastcc i64 @"scheme.base:code:for-each"(i64 %t180, i64 3, i64 %t171, i64 %t175, i64 %t179, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t181
}

define fastcc i64 @"emit.base:code:with-parameters"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t182 = icmp eq i64 %argc, 3
  br i1 %t182, label %argok41, label %arityerr40
arityerr40:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.15)
  unreachable
argok41:
  %t183 = call ptr @rt_alloc_words(i64 1)
  %t184 = ptrtoint ptr %t183 to i64
  store i64 ptrtoint (ptr @"emit.base:code_78" to i64), ptr %t183
  %t185 = or i64 %t184, 4
  %t186 = load i64, ptr @"scheme.base:map"
  %t187 = call fastcc i64 @"min-entry:$scheme.base$ccode$cmap"(i64 %t186, i64 2, i64 %t185, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t188 = call ptr @rt_alloc_words(i64 3)
  %t189 = ptrtoint ptr %t188 to i64
  store i64 ptrtoint (ptr @"emit.base:code_80" to i64), ptr %t188
  %t190 = getelementptr i64, ptr %t188, i64 1
  store i64 %a0, ptr %t190
  %t191 = getelementptr i64, ptr %t188, i64 2
  store i64 %a1, ptr %t191
  %t192 = or i64 %t189, 4
  %t193 = call ptr @rt_alloc_words(i64 3)
  %t194 = ptrtoint ptr %t193 to i64
  store i64 ptrtoint (ptr @"emit.base:code_84" to i64), ptr %t193
  %t195 = getelementptr i64, ptr %t193, i64 1
  store i64 %a0, ptr %t195
  %t196 = getelementptr i64, ptr %t193, i64 2
  store i64 %t187, ptr %t196
  %t197 = or i64 %t194, 4
  %t198 = load i64, ptr @"emit.internal:dynamic-wind"
  %t199 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t198, i64 3, i64 %t192, i64 %a2, i64 %t197, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t199
}

define fastcc i64 @"emit.base:code:make-hash-table"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t206 = icmp eq i64 %argc, 0
  br i1 %t206, label %argok43, label %arityerr42
arityerr42:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.17)
  unreachable
argok43:
  %t207 = load i64, ptr @"emit.base:%ht-initial-buckets"
  %t208 = call i64 @rt_make_vector(i64 %t207, i64 2)
  %t209 = load i64, ptr @"scheme.base:vector"
  %t210 = call fastcc i64 @"scheme.base:code:vector"(i64 %t209, i64 3, i64 0, i64 %t208, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t211 = call i64 @rt_make_hash_table(i64 %t210)
  ret i64 %t211
}

define fastcc i64 @"emit.base:code:make-eq-hash-table"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t216 = icmp eq i64 %argc, 0
  br i1 %t216, label %argok45, label %arityerr44
arityerr44:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.19)
  unreachable
argok45:
  %t217 = load i64, ptr @"emit.base:%ht-initial-buckets"
  %t218 = call i64 @rt_make_vector(i64 %t217, i64 2)
  %t219 = load i64, ptr @"scheme.base:vector"
  %t220 = call fastcc i64 @"scheme.base:code:vector"(i64 %t219, i64 3, i64 0, i64 %t218, i64 257, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t221 = call i64 @rt_make_hash_table(i64 %t220)
  ret i64 %t221
}

define fastcc i64 @"emit.base:code:hash-table?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t226 = icmp eq i64 %argc, 1
  br i1 %t226, label %argok47, label %arityerr46
arityerr46:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.21)
  unreachable
argok47:
  %t227 = call i64 @rt_hash_table_p(i64 %a0)
  ret i64 %t227
}

define fastcc i64 @"emit.base:code:%ht-count"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t232 = icmp eq i64 %argc, 1
  br i1 %t232, label %argok49, label %arityerr48
arityerr48:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.23)
  unreachable
argok49:
  %t233 = call i64 @rt_hash_table_spine(i64 %a0)
  %t234 = call i64 @rt_vector_ref(i64 %t233, i64 0)
  ret i64 %t234
}

define fastcc i64 @"emit.base:code:%ht-buckets"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t239 = icmp eq i64 %argc, 1
  br i1 %t239, label %argok51, label %arityerr50
arityerr50:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.25)
  unreachable
argok51:
  %t240 = call i64 @rt_hash_table_spine(i64 %a0)
  %t241 = call i64 @rt_vector_ref(i64 %t240, i64 8)
  ret i64 %t241
}

define fastcc i64 @"emit.base:code:%ht-identity?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t246 = icmp eq i64 %argc, 1
  br i1 %t246, label %argok53, label %arityerr52
arityerr52:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.27)
  unreachable
argok53:
  %t247 = call i64 @rt_hash_table_spine(i64 %a0)
  %t248 = call i64 @rt_vector_ref(i64 %t247, i64 16)
  ret i64 %t248
}

define fastcc i64 @"emit.base:code:%ht-set-count!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t253 = icmp eq i64 %argc, 2
  br i1 %t253, label %argok55, label %arityerr54
arityerr54:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.29)
  unreachable
argok55:
  %t254 = call i64 @rt_hash_table_spine(i64 %a0)
  %t255 = call i64 @rt_vector_set(i64 %t254, i64 0, i64 %a1)
  ret i64 %t255
}

define fastcc i64 @"emit.base:code:%ht-set-buckets!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t260 = icmp eq i64 %argc, 2
  br i1 %t260, label %argok57, label %arityerr56
arityerr56:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.31)
  unreachable
argok57:
  %t261 = call i64 @rt_hash_table_spine(i64 %a0)
  %t262 = call i64 @rt_vector_set(i64 %t261, i64 8, i64 %a1)
  ret i64 %t262
}

define fastcc i64 @"emit.base:code:%ht-hash"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t267 = icmp eq i64 %argc, 2
  br i1 %t267, label %argok59, label %arityerr58
arityerr58:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.33)
  unreachable
argok59:
  %t268 = load i64, ptr @"emit.base:%ht-identity?"
  call void @rt_check_callable(i64 %t268)
  %t269 = and i64 %t268, -8
  %t270 = inttoptr i64 %t269 to ptr
  %t271 = load i64, ptr %t270
  %t272 = inttoptr i64 %t271 to ptr
  %t273 = call fastcc i64%t272(i64 %t268, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t274 = icmp ne i64 %t273, 1
  br i1 %t274, label %then60, label %else61
then60:
  %t275 = call i64 @rt_eq_hash(i64 %a1)
  ret i64 %t275
else61:
  %t276 = call i64 @rt_hash(i64 %a1)
  ret i64 %t276
}

define fastcc i64 @"emit.base:code:%ht-key=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t281 = icmp eq i64 %argc, 3
  br i1 %t281, label %argok63, label %arityerr62
arityerr62:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.35)
  unreachable
argok63:
  %t282 = load i64, ptr @"emit.base:%ht-identity?"
  call void @rt_check_callable(i64 %t282)
  %t283 = and i64 %t282, -8
  %t284 = inttoptr i64 %t283 to ptr
  %t285 = load i64, ptr %t284
  %t286 = inttoptr i64 %t285 to ptr
  %t287 = call fastcc i64%t286(i64 %t282, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t288 = icmp ne i64 %t287, 1
  br i1 %t288, label %then64, label %else65
then64:
  %t289 = call i64 @rt_eq_p(i64 %a1, i64 %a2)
  ret i64 %t289
else65:
  %t290 = call i64 @rt_equal(i64 %a1, i64 %a2)
  ret i64 %t290
}

define fastcc i64 @"emit.base:code:%ht-index"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t295 = icmp eq i64 %argc, 3
  br i1 %t295, label %argok67, label %arityerr66
arityerr66:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.37)
  unreachable
argok67:
  %t296 = load i64, ptr @"emit.base:%ht-hash"
  call void @rt_check_callable(i64 %t296)
  %t297 = and i64 %t296, -8
  %t298 = inttoptr i64 %t297 to ptr
  %t299 = load i64, ptr %t298
  %t300 = inttoptr i64 %t299 to ptr
  %t301 = call fastcc i64%t300(i64 %t296, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t302 = call i64 @rt_remainder(i64 %t301, i64 %a2)
  ret i64 %t302
}

define fastcc i64 @"emit.base:code:%ht-assoc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t307 = icmp eq i64 %argc, 3
  br i1 %t307, label %argok69, label %arityerr68
arityerr68:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.39)
  unreachable
argok69:
  %t308 = call i64 @rt_null_p(i64 %a2)
  %t309 = icmp ne i64 %t308, 1
  br i1 %t309, label %then70, label %else71
then70:
  ret i64 1
else71:
  %t310 = call i64 @rt_car(i64 %a2)
  %t311 = call i64 @rt_car(i64 %t310)
  %t312 = load i64, ptr @"emit.base:%ht-key=?"
  call void @rt_check_callable(i64 %t312)
  %t313 = and i64 %t312, -8
  %t314 = inttoptr i64 %t313 to ptr
  %t315 = load i64, ptr %t314
  %t316 = inttoptr i64 %t315 to ptr
  %t317 = call fastcc i64%t316(i64 %t312, i64 3, i64 %a0, i64 %a1, i64 %t311, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t318 = icmp ne i64 %t317, 1
  br i1 %t318, label %then72, label %else73
then72:
  %t319 = call i64 @rt_car(i64 %a2)
  ret i64 %t319
else73:
  %t320 = call i64 @rt_cdr(i64 %a2)
  %t321 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t321)
  %t322 = and i64 %t321, -8
  %t323 = inttoptr i64 %t322 to ptr
  %t324 = load i64, ptr %t323
  %t325 = inttoptr i64 %t324 to ptr
  %t326 = musttail call fastcc i64 %t325(i64 %t321, i64 3, i64 %a0, i64 %a1, i64 %t320, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t326
}

define fastcc i64 @"emit.base:code:%ht-remove"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t331 = icmp eq i64 %argc, 3
  br i1 %t331, label %argok75, label %arityerr74
arityerr74:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.41)
  unreachable
argok75:
  %t332 = call i64 @rt_null_p(i64 %a2)
  %t333 = icmp ne i64 %t332, 1
  br i1 %t333, label %then76, label %else77
then76:
  ret i64 2
else77:
  %t334 = call i64 @rt_car(i64 %a2)
  %t335 = call i64 @rt_car(i64 %t334)
  %t336 = load i64, ptr @"emit.base:%ht-key=?"
  call void @rt_check_callable(i64 %t336)
  %t337 = and i64 %t336, -8
  %t338 = inttoptr i64 %t337 to ptr
  %t339 = load i64, ptr %t338
  %t340 = inttoptr i64 %t339 to ptr
  %t341 = call fastcc i64%t340(i64 %t336, i64 3, i64 %a0, i64 %a1, i64 %t335, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t342 = icmp ne i64 %t341, 1
  br i1 %t342, label %then78, label %else79
then78:
  %t343 = call i64 @rt_cdr(i64 %a2)
  ret i64 %t343
else79:
  %t344 = call i64 @rt_car(i64 %a2)
  %t345 = call i64 @rt_cdr(i64 %a2)
  %t346 = load i64, ptr @"emit.base:%ht-remove"
  call void @rt_check_callable(i64 %t346)
  %t347 = and i64 %t346, -8
  %t348 = inttoptr i64 %t347 to ptr
  %t349 = load i64, ptr %t348
  %t350 = inttoptr i64 %t349 to ptr
  %t351 = call fastcc i64%t350(i64 %t346, i64 3, i64 %a0, i64 %a1, i64 %t345, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t352 = call i64 @rt_cons(i64 %t344, i64 %t351)
  ret i64 %t352
}

define fastcc i64 @"emit.base:code:hash-table-ref/default"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t357 = icmp eq i64 %argc, 3
  br i1 %t357, label %argok81, label %arityerr80
arityerr80:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.43)
  unreachable
argok81:
  %t358 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t358)
  %t359 = and i64 %t358, -8
  %t360 = inttoptr i64 %t359 to ptr
  %t361 = load i64, ptr %t360
  %t362 = inttoptr i64 %t361 to ptr
  %t363 = call fastcc i64%t362(i64 %t358, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t364 = call i64 @rt_vector_length(i64 %t363)
  %t365 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t365)
  %t366 = and i64 %t365, -8
  %t367 = inttoptr i64 %t366 to ptr
  %t368 = load i64, ptr %t367
  %t369 = inttoptr i64 %t368 to ptr
  %t370 = call fastcc i64%t369(i64 %t365, i64 3, i64 %a0, i64 %a1, i64 %t364, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t371 = call i64 @rt_vector_ref(i64 %t363, i64 %t370)
  %t372 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t372)
  %t373 = and i64 %t372, -8
  %t374 = inttoptr i64 %t373 to ptr
  %t375 = load i64, ptr %t374
  %t376 = inttoptr i64 %t375 to ptr
  %t377 = call fastcc i64%t376(i64 %t372, i64 3, i64 %a0, i64 %a1, i64 %t371, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t378 = icmp ne i64 %t377, 1
  br i1 %t378, label %then82, label %else83
then82:
  %t379 = call i64 @rt_cdr(i64 %t377)
  ret i64 %t379
else83:
  ret i64 %a2
}

define fastcc i64 @"emit.base:code:hash-table-contains?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t384 = icmp eq i64 %argc, 2
  br i1 %t384, label %argok85, label %arityerr84
arityerr84:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.45)
  unreachable
argok85:
  %t385 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t385)
  %t386 = and i64 %t385, -8
  %t387 = inttoptr i64 %t386 to ptr
  %t388 = load i64, ptr %t387
  %t389 = inttoptr i64 %t388 to ptr
  %t390 = call fastcc i64%t389(i64 %t385, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t391 = call i64 @rt_vector_length(i64 %t390)
  %t392 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t392)
  %t393 = and i64 %t392, -8
  %t394 = inttoptr i64 %t393 to ptr
  %t395 = load i64, ptr %t394
  %t396 = inttoptr i64 %t395 to ptr
  %t397 = call fastcc i64%t396(i64 %t392, i64 3, i64 %a0, i64 %a1, i64 %t391, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t398 = call i64 @rt_vector_ref(i64 %t390, i64 %t397)
  %t399 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t399)
  %t400 = and i64 %t399, -8
  %t401 = inttoptr i64 %t400 to ptr
  %t402 = load i64, ptr %t401
  %t403 = inttoptr i64 %t402 to ptr
  %t404 = call fastcc i64%t403(i64 %t399, i64 3, i64 %a0, i64 %a1, i64 %t398, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t405 = icmp ne i64 %t404, 1
  br i1 %t405, label %then86, label %else87
then86:
  ret i64 257
else87:
  ret i64 1
}

define fastcc i64 @"emit.base:code:hash-table-ref"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t410 = icmp eq i64 %argc, 2
  br i1 %t410, label %argok89, label %arityerr88
arityerr88:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.47)
  unreachable
argok89:
  %t411 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t411)
  %t412 = and i64 %t411, -8
  %t413 = inttoptr i64 %t412 to ptr
  %t414 = load i64, ptr %t413
  %t415 = inttoptr i64 %t414 to ptr
  %t416 = call fastcc i64%t415(i64 %t411, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t417 = call i64 @rt_vector_length(i64 %t416)
  %t418 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t418)
  %t419 = and i64 %t418, -8
  %t420 = inttoptr i64 %t419 to ptr
  %t421 = load i64, ptr %t420
  %t422 = inttoptr i64 %t421 to ptr
  %t423 = call fastcc i64%t422(i64 %t418, i64 3, i64 %a0, i64 %a1, i64 %t417, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t424 = call i64 @rt_vector_ref(i64 %t416, i64 %t423)
  %t425 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t425)
  %t426 = and i64 %t425, -8
  %t427 = inttoptr i64 %t426 to ptr
  %t428 = load i64, ptr %t427
  %t429 = inttoptr i64 %t428 to ptr
  %t430 = call fastcc i64%t429(i64 %t425, i64 3, i64 %a0, i64 %a1, i64 %t424, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t431 = icmp ne i64 %t430, 1
  br i1 %t431, label %then90, label %else91
then90:
  %t432 = call i64 @rt_cdr(i64 %t430)
  ret i64 %t432
else91:
  %t433 = call i64 @rt_make_string(ptr @.str.lit.48, i64 29)
  %t434 = load i64, ptr @"scheme.base:error"
  %t435 = musttail call fastcc i64 @"scheme.base:code:error"(i64 %t434, i64 2, i64 %t433, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t435
}

define fastcc i64 @"emit.base:code:hash-table-set!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t440 = icmp eq i64 %argc, 3
  br i1 %t440, label %argok93, label %arityerr92
arityerr92:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.50)
  unreachable
argok93:
  %t441 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t441)
  %t442 = and i64 %t441, -8
  %t443 = inttoptr i64 %t442 to ptr
  %t444 = load i64, ptr %t443
  %t445 = inttoptr i64 %t444 to ptr
  %t446 = call fastcc i64%t445(i64 %t441, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t447 = call i64 @rt_vector_length(i64 %t446)
  %t448 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t448)
  %t449 = and i64 %t448, -8
  %t450 = inttoptr i64 %t449 to ptr
  %t451 = load i64, ptr %t450
  %t452 = inttoptr i64 %t451 to ptr
  %t453 = call fastcc i64%t452(i64 %t448, i64 3, i64 %a0, i64 %a1, i64 %t447, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t454 = call i64 @rt_vector_ref(i64 %t446, i64 %t453)
  %t455 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t455)
  %t456 = and i64 %t455, -8
  %t457 = inttoptr i64 %t456 to ptr
  %t458 = load i64, ptr %t457
  %t459 = inttoptr i64 %t458 to ptr
  %t460 = call fastcc i64%t459(i64 %t455, i64 3, i64 %a0, i64 %a1, i64 %t454, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t461 = call i64 @rt_cons(i64 %a1, i64 %a2)
  %t462 = icmp ne i64 %t460, 1
  br i1 %t462, label %then94, label %else95
then94:
  %t463 = load i64, ptr @"emit.base:%ht-remove"
  call void @rt_check_callable(i64 %t463)
  %t464 = and i64 %t463, -8
  %t465 = inttoptr i64 %t464 to ptr
  %t466 = load i64, ptr %t465
  %t467 = inttoptr i64 %t466 to ptr
  %t468 = call fastcc i64%t467(i64 %t463, i64 3, i64 %a0, i64 %a1, i64 %t454, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge96
else95:
  br label %merge96
merge96:
  %t469 = phi i64 [ %t468, %then94 ], [ %t454, %else95 ]
  %t470 = call i64 @rt_cons(i64 %t461, i64 %t469)
  %t471 = call i64 @rt_vector_set(i64 %t446, i64 %t453, i64 %t470)
  %t472 = icmp ne i64 %t460, 1
  br i1 %t472, label %then97, label %else98
then97:
  ret i64 1
else98:
  %t473 = load i64, ptr @"emit.base:%ht-count"
  call void @rt_check_callable(i64 %t473)
  %t474 = and i64 %t473, -8
  %t475 = inttoptr i64 %t474 to ptr
  %t476 = load i64, ptr %t475
  %t477 = inttoptr i64 %t476 to ptr
  %t478 = call fastcc i64%t477(i64 %t473, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t479 = or i64 %t478, 8
  %t480 = and i64 %t479, 7
  %t481 = icmp eq i64 %t480, 0
  br i1 %t481, label %fixfast99, label %fixslow100
fixfast99:
  %t482 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t478, i64 8)
  %t483 = extractvalue {i64, i1} %t482, 0
  %t484 = extractvalue {i64, i1} %t482, 1
  br i1 %t484, label %fixslow100, label %fixmerge101
fixslow100:
  %t485 = call i64 @rt_add(i64 %t478, i64 8)
  br label %fixmerge101
fixmerge101:
  %t486 = phi i64 [ %t483, %fixfast99 ], [ %t485, %fixslow100 ]
  %t487 = load i64, ptr @"emit.base:%ht-set-count!"
  call void @rt_check_callable(i64 %t487)
  %t488 = and i64 %t487, -8
  %t489 = inttoptr i64 %t488 to ptr
  %t490 = load i64, ptr %t489
  %t491 = inttoptr i64 %t490 to ptr
  %t492 = call fastcc i64%t491(i64 %t487, i64 2, i64 %a0, i64 %t486, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t493 = load i64, ptr @"emit.base:%ht-count"
  call void @rt_check_callable(i64 %t493)
  %t494 = and i64 %t493, -8
  %t495 = inttoptr i64 %t494 to ptr
  %t496 = load i64, ptr %t495
  %t497 = inttoptr i64 %t496 to ptr
  %t498 = call fastcc i64%t497(i64 %t493, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t499 = load i64, ptr @"emit.base:%ht-load-factor"
  %t500 = or i64 %t499, %t447
  %t501 = and i64 %t500, 7
  %t502 = icmp eq i64 %t501, 0
  br i1 %t502, label %fixfast102, label %fixslow103
fixfast102:
  %t503 = ashr i64 %t499, 3
  %t504 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t503, i64 %t447)
  %t505 = extractvalue {i64, i1} %t504, 0
  %t506 = extractvalue {i64, i1} %t504, 1
  br i1 %t506, label %fixslow103, label %fixmerge104
fixslow103:
  %t507 = call i64 @rt_mul(i64 %t499, i64 %t447)
  br label %fixmerge104
fixmerge104:
  %t508 = phi i64 [ %t505, %fixfast102 ], [ %t507, %fixslow103 ]
  %t509 = or i64 %t508, %t498
  %t510 = and i64 %t509, 7
  %t511 = icmp eq i64 %t510, 0
  br i1 %t511, label %fixfast105, label %fixslow106
fixfast105:
  %t512 = icmp slt i64 %t508, %t498
  %t513 = select i1 %t512, i64 257, i64 1
  br label %fixmerge107
fixslow106:
  %t514 = call i64 @rt_lt(i64 %t508, i64 %t498)
  br label %fixmerge107
fixmerge107:
  %t515 = phi i64 [ %t513, %fixfast105 ], [ %t514, %fixslow106 ]
  %t516 = icmp ne i64 %t515, 1
  br i1 %t516, label %then108, label %else109
then108:
  %t517 = load i64, ptr @"emit.base:%ht-grow!"
  call void @rt_check_callable(i64 %t517)
  %t518 = and i64 %t517, -8
  %t519 = inttoptr i64 %t518 to ptr
  %t520 = load i64, ptr %t519
  %t521 = inttoptr i64 %t520 to ptr
  %t522 = musttail call fastcc i64 %t521(i64 %t517, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t522
else109:
  ret i64 1
}

define fastcc i64 @"emit.base:code:hash-table-delete!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t527 = icmp eq i64 %argc, 2
  br i1 %t527, label %argok111, label %arityerr110
arityerr110:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.52)
  unreachable
argok111:
  %t528 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t528)
  %t529 = and i64 %t528, -8
  %t530 = inttoptr i64 %t529 to ptr
  %t531 = load i64, ptr %t530
  %t532 = inttoptr i64 %t531 to ptr
  %t533 = call fastcc i64%t532(i64 %t528, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t534 = call i64 @rt_vector_length(i64 %t533)
  %t535 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t535)
  %t536 = and i64 %t535, -8
  %t537 = inttoptr i64 %t536 to ptr
  %t538 = load i64, ptr %t537
  %t539 = inttoptr i64 %t538 to ptr
  %t540 = call fastcc i64%t539(i64 %t535, i64 3, i64 %a0, i64 %a1, i64 %t534, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t541 = call i64 @rt_vector_ref(i64 %t533, i64 %t540)
  %t542 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t542)
  %t543 = and i64 %t542, -8
  %t544 = inttoptr i64 %t543 to ptr
  %t545 = load i64, ptr %t544
  %t546 = inttoptr i64 %t545 to ptr
  %t547 = call fastcc i64%t546(i64 %t542, i64 3, i64 %a0, i64 %a1, i64 %t541, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t548 = icmp ne i64 %t547, 1
  br i1 %t548, label %then112, label %else113
then112:
  %t549 = load i64, ptr @"emit.base:%ht-remove"
  call void @rt_check_callable(i64 %t549)
  %t550 = and i64 %t549, -8
  %t551 = inttoptr i64 %t550 to ptr
  %t552 = load i64, ptr %t551
  %t553 = inttoptr i64 %t552 to ptr
  %t554 = call fastcc i64%t553(i64 %t549, i64 3, i64 %a0, i64 %a1, i64 %t541, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t555 = call i64 @rt_vector_set(i64 %t533, i64 %t540, i64 %t554)
  %t556 = load i64, ptr @"emit.base:%ht-count"
  call void @rt_check_callable(i64 %t556)
  %t557 = and i64 %t556, -8
  %t558 = inttoptr i64 %t557 to ptr
  %t559 = load i64, ptr %t558
  %t560 = inttoptr i64 %t559 to ptr
  %t561 = call fastcc i64%t560(i64 %t556, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t562 = or i64 %t561, 8
  %t563 = and i64 %t562, 7
  %t564 = icmp eq i64 %t563, 0
  br i1 %t564, label %fixfast114, label %fixslow115
fixfast114:
  %t565 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t561, i64 8)
  %t566 = extractvalue {i64, i1} %t565, 0
  %t567 = extractvalue {i64, i1} %t565, 1
  br i1 %t567, label %fixslow115, label %fixmerge116
fixslow115:
  %t568 = call i64 @rt_sub(i64 %t561, i64 8)
  br label %fixmerge116
fixmerge116:
  %t569 = phi i64 [ %t566, %fixfast114 ], [ %t568, %fixslow115 ]
  %t570 = load i64, ptr @"emit.base:%ht-set-count!"
  call void @rt_check_callable(i64 %t570)
  %t571 = and i64 %t570, -8
  %t572 = inttoptr i64 %t571 to ptr
  %t573 = load i64, ptr %t572
  %t574 = inttoptr i64 %t573 to ptr
  %t575 = musttail call fastcc i64 %t574(i64 %t570, i64 2, i64 %a0, i64 %t569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t575
else113:
  ret i64 1
}

define fastcc i64 @"emit.base:code_172"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t580 = icmp eq i64 %argc, 1
  br i1 %t580, label %argok118, label %arityerr117
arityerr117:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.54)
  unreachable
argok118:
  %t581 = call i64 @rt_null_p(i64 %a0)
  %t582 = icmp ne i64 %t581, 1
  br i1 %t582, label %then119, label %else120
then119:
  ret i64 1
else120:
  %t583 = call i64 @rt_car(i64 %a0)
  %t584 = and i64 %self, -8
  %t585 = inttoptr i64 %t584 to ptr
  %t586 = getelementptr i64, ptr %t585, i64 1
  %t587 = load i64, ptr %t586
  %t588 = call i64 @rt_car(i64 %t583)
  %t589 = and i64 %self, -8
  %t590 = inttoptr i64 %t589 to ptr
  %t591 = getelementptr i64, ptr %t590, i64 2
  %t592 = load i64, ptr %t591
  %t593 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t593)
  %t594 = and i64 %t593, -8
  %t595 = inttoptr i64 %t594 to ptr
  %t596 = load i64, ptr %t595
  %t597 = inttoptr i64 %t596 to ptr
  %t598 = call fastcc i64%t597(i64 %t593, i64 3, i64 %t587, i64 %t588, i64 %t592, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t599 = and i64 %self, -8
  %t600 = inttoptr i64 %t599 to ptr
  %t601 = getelementptr i64, ptr %t600, i64 3
  %t602 = load i64, ptr %t601
  %t603 = and i64 %self, -8
  %t604 = inttoptr i64 %t603 to ptr
  %t605 = getelementptr i64, ptr %t604, i64 3
  %t606 = load i64, ptr %t605
  %t607 = call i64 @rt_vector_ref(i64 %t606, i64 %t598)
  %t608 = call i64 @rt_cons(i64 %t583, i64 %t607)
  %t609 = call i64 @rt_vector_set(i64 %t602, i64 %t598, i64 %t608)
  %t610 = call i64 @rt_cdr(i64 %a0)
  %t611 = musttail call fastcc i64 @"emit.base:code_172"(i64 %self, i64 1, i64 %t610, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t611
}

define fastcc i64 @"emit.base:code_170"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t612 = icmp eq i64 %argc, 1
  br i1 %t612, label %argok122, label %arityerr121
arityerr121:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.56)
  unreachable
argok122:
  %t613 = and i64 %self, -8
  %t614 = inttoptr i64 %t613 to ptr
  %t615 = getelementptr i64, ptr %t614, i64 1
  %t616 = load i64, ptr %t615
  %t617 = call i64 @rt_vector_length(i64 %t616)
  %t618 = or i64 %a0, %t617
  %t619 = and i64 %t618, 7
  %t620 = icmp eq i64 %t619, 0
  br i1 %t620, label %fixfast123, label %fixslow124
fixfast123:
  %t621 = icmp slt i64 %a0, %t617
  %t622 = select i1 %t621, i64 257, i64 1
  br label %fixmerge125
fixslow124:
  %t623 = call i64 @rt_lt(i64 %a0, i64 %t617)
  br label %fixmerge125
fixmerge125:
  %t624 = phi i64 [ %t622, %fixfast123 ], [ %t623, %fixslow124 ]
  %t625 = icmp ne i64 %t624, 1
  br i1 %t625, label %then126, label %else127
then126:
  %t626 = call ptr @rt_alloc_words(i64 5)
  %t627 = ptrtoint ptr %t626 to i64
  store i64 ptrtoint (ptr @"emit.base:code_172" to i64), ptr %t626
  %t628 = or i64 %t627, 4
  %t629 = and i64 %self, -8
  %t630 = inttoptr i64 %t629 to ptr
  %t631 = getelementptr i64, ptr %t630, i64 2
  %t632 = load i64, ptr %t631
  %t633 = getelementptr i64, ptr %t626, i64 1
  store i64 %t632, ptr %t633
  %t634 = and i64 %self, -8
  %t635 = inttoptr i64 %t634 to ptr
  %t636 = getelementptr i64, ptr %t635, i64 3
  %t637 = load i64, ptr %t636
  %t638 = getelementptr i64, ptr %t626, i64 2
  store i64 %t637, ptr %t638
  %t639 = and i64 %self, -8
  %t640 = inttoptr i64 %t639 to ptr
  %t641 = getelementptr i64, ptr %t640, i64 4
  %t642 = load i64, ptr %t641
  %t643 = getelementptr i64, ptr %t626, i64 3
  store i64 %t642, ptr %t643
  %t644 = getelementptr i64, ptr %t626, i64 4
  store i64 %t628, ptr %t644
  %t645 = and i64 %self, -8
  %t646 = inttoptr i64 %t645 to ptr
  %t647 = getelementptr i64, ptr %t646, i64 1
  %t648 = load i64, ptr %t647
  %t649 = call i64 @rt_vector_ref(i64 %t648, i64 %a0)
  %t650 = call fastcc i64 @"emit.base:code_172"(i64 %t628, i64 1, i64 %t649, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t651 = or i64 %a0, 8
  %t652 = and i64 %t651, 7
  %t653 = icmp eq i64 %t652, 0
  br i1 %t653, label %fixfast128, label %fixslow129
fixfast128:
  %t654 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t655 = extractvalue {i64, i1} %t654, 0
  %t656 = extractvalue {i64, i1} %t654, 1
  br i1 %t656, label %fixslow129, label %fixmerge130
fixslow129:
  %t657 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge130
fixmerge130:
  %t658 = phi i64 [ %t655, %fixfast128 ], [ %t657, %fixslow129 ]
  %t659 = musttail call fastcc i64 @"emit.base:code_170"(i64 %self, i64 1, i64 %t658, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t659
else127:
  ret i64 1
}

define fastcc i64 @"emit.base:code:%ht-grow!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t660 = icmp eq i64 %argc, 1
  br i1 %t660, label %argok132, label %arityerr131
arityerr131:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.58)
  unreachable
argok132:
  %t661 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t661)
  %t662 = and i64 %t661, -8
  %t663 = inttoptr i64 %t662 to ptr
  %t664 = load i64, ptr %t663
  %t665 = inttoptr i64 %t664 to ptr
  %t666 = call fastcc i64%t665(i64 %t661, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t667 = call i64 @rt_vector_length(i64 %t666)
  %t668 = or i64 16, %t667
  %t669 = and i64 %t668, 7
  %t670 = icmp eq i64 %t669, 0
  br i1 %t670, label %fixfast133, label %fixslow134
fixfast133:
  %t671 = ashr i64 16, 3
  %t672 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t671, i64 %t667)
  %t673 = extractvalue {i64, i1} %t672, 0
  %t674 = extractvalue {i64, i1} %t672, 1
  br i1 %t674, label %fixslow134, label %fixmerge135
fixslow134:
  %t675 = call i64 @rt_mul(i64 16, i64 %t667)
  br label %fixmerge135
fixmerge135:
  %t676 = phi i64 [ %t673, %fixfast133 ], [ %t675, %fixslow134 ]
  %t677 = call i64 @rt_make_vector(i64 %t676, i64 2)
  %t678 = call ptr @rt_alloc_words(i64 6)
  %t679 = ptrtoint ptr %t678 to i64
  store i64 ptrtoint (ptr @"emit.base:code_170" to i64), ptr %t678
  %t680 = or i64 %t679, 4
  %t681 = getelementptr i64, ptr %t678, i64 1
  store i64 %t666, ptr %t681
  %t682 = getelementptr i64, ptr %t678, i64 2
  store i64 %a0, ptr %t682
  %t683 = getelementptr i64, ptr %t678, i64 3
  store i64 %t676, ptr %t683
  %t684 = getelementptr i64, ptr %t678, i64 4
  store i64 %t677, ptr %t684
  %t685 = getelementptr i64, ptr %t678, i64 5
  store i64 %t680, ptr %t685
  %t686 = call fastcc i64 @"emit.base:code_170"(i64 %t680, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t687 = load i64, ptr @"emit.base:%ht-set-buckets!"
  call void @rt_check_callable(i64 %t687)
  %t688 = and i64 %t687, -8
  %t689 = inttoptr i64 %t688 to ptr
  %t690 = load i64, ptr %t689
  %t691 = inttoptr i64 %t690 to ptr
  %t692 = musttail call fastcc i64 %t691(i64 %t687, i64 2, i64 %a0, i64 %t677, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t692
}

define fastcc i64 @"emit.base:code:hash-table-size"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t697 = icmp eq i64 %argc, 1
  br i1 %t697, label %argok137, label %arityerr136
arityerr136:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.60)
  unreachable
argok137:
  %t698 = load i64, ptr @"emit.base:%ht-count"
  call void @rt_check_callable(i64 %t698)
  %t699 = and i64 %t698, -8
  %t700 = inttoptr i64 %t699 to ptr
  %t701 = load i64, ptr %t700
  %t702 = inttoptr i64 %t701 to ptr
  %t703 = musttail call fastcc i64 %t702(i64 %t698, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t703
}

define fastcc i64 @"emit.base:code:%ht-fold-buckets"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t708 = icmp eq i64 %argc, 2
  br i1 %t708, label %argok139, label %arityerr138
arityerr138:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.62)
  unreachable
argok139:
  %t709 = call i64 @rt_null_p(i64 %a0)
  %t710 = icmp ne i64 %t709, 1
  br i1 %t710, label %then140, label %else141
then140:
  ret i64 %a1
else141:
  %t711 = call i64 @rt_car(i64 %a0)
  %t712 = call i64 @rt_car(i64 %t711)
  %t713 = call i64 @rt_car(i64 %a0)
  %t714 = call i64 @rt_cdr(i64 %t713)
  %t715 = call i64 @rt_cons(i64 %t712, i64 %t714)
  %t716 = call i64 @rt_cdr(i64 %a0)
  %t717 = load i64, ptr @"emit.base:%ht-fold-buckets"
  call void @rt_check_callable(i64 %t717)
  %t718 = and i64 %t717, -8
  %t719 = inttoptr i64 %t718 to ptr
  %t720 = load i64, ptr %t719
  %t721 = inttoptr i64 %t720 to ptr
  %t722 = call fastcc i64%t721(i64 %t717, i64 2, i64 %t716, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t723 = call i64 @rt_cons(i64 %t715, i64 %t722)
  ret i64 %t723
}

define fastcc i64 @"emit.base:code_187"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t728 = icmp eq i64 %argc, 2
  br i1 %t728, label %argok143, label %arityerr142
arityerr142:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.64)
  unreachable
argok143:
  %t729 = and i64 %self, -8
  %t730 = inttoptr i64 %t729 to ptr
  %t731 = getelementptr i64, ptr %t730, i64 1
  %t732 = load i64, ptr %t731
  %t733 = call i64 @rt_vector_length(i64 %t732)
  %t734 = or i64 %a0, %t733
  %t735 = and i64 %t734, 7
  %t736 = icmp eq i64 %t735, 0
  br i1 %t736, label %fixfast144, label %fixslow145
fixfast144:
  %t737 = icmp slt i64 %a0, %t733
  %t738 = select i1 %t737, i64 257, i64 1
  br label %fixmerge146
fixslow145:
  %t739 = call i64 @rt_lt(i64 %a0, i64 %t733)
  br label %fixmerge146
fixmerge146:
  %t740 = phi i64 [ %t738, %fixfast144 ], [ %t739, %fixslow145 ]
  %t741 = icmp ne i64 %t740, 1
  br i1 %t741, label %then147, label %else148
then147:
  %t742 = or i64 %a0, 8
  %t743 = and i64 %t742, 7
  %t744 = icmp eq i64 %t743, 0
  br i1 %t744, label %fixfast149, label %fixslow150
fixfast149:
  %t745 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t746 = extractvalue {i64, i1} %t745, 0
  %t747 = extractvalue {i64, i1} %t745, 1
  br i1 %t747, label %fixslow150, label %fixmerge151
fixslow150:
  %t748 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge151
fixmerge151:
  %t749 = phi i64 [ %t746, %fixfast149 ], [ %t748, %fixslow150 ]
  %t750 = and i64 %self, -8
  %t751 = inttoptr i64 %t750 to ptr
  %t752 = getelementptr i64, ptr %t751, i64 1
  %t753 = load i64, ptr %t752
  %t754 = call i64 @rt_vector_ref(i64 %t753, i64 %a0)
  %t755 = load i64, ptr @"emit.base:%ht-fold-buckets"
  call void @rt_check_callable(i64 %t755)
  %t756 = and i64 %t755, -8
  %t757 = inttoptr i64 %t756 to ptr
  %t758 = load i64, ptr %t757
  %t759 = inttoptr i64 %t758 to ptr
  %t760 = call fastcc i64%t759(i64 %t755, i64 2, i64 %t754, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t761 = musttail call fastcc i64 @"emit.base:code_187"(i64 %self, i64 2, i64 %t749, i64 %t760, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t761
else148:
  ret i64 %a1
}

define fastcc i64 @"emit.base:code:hash-table->alist"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t762 = icmp eq i64 %argc, 1
  br i1 %t762, label %argok153, label %arityerr152
arityerr152:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.66)
  unreachable
argok153:
  %t763 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t763)
  %t764 = and i64 %t763, -8
  %t765 = inttoptr i64 %t764 to ptr
  %t766 = load i64, ptr %t765
  %t767 = inttoptr i64 %t766 to ptr
  %t768 = call fastcc i64%t767(i64 %t763, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t769 = call ptr @rt_alloc_words(i64 3)
  %t770 = ptrtoint ptr %t769 to i64
  store i64 ptrtoint (ptr @"emit.base:code_187" to i64), ptr %t769
  %t771 = or i64 %t770, 4
  %t772 = getelementptr i64, ptr %t769, i64 1
  store i64 %t768, ptr %t772
  %t773 = getelementptr i64, ptr %t769, i64 2
  store i64 %t771, ptr %t773
  %t774 = musttail call fastcc i64 @"emit.base:code_187"(i64 %t771, i64 2, i64 0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t774
}

define fastcc i64 @"emit.base:code_192"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t779 = icmp eq i64 %argc, 1
  br i1 %t779, label %argok155, label %arityerr154
arityerr154:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok155:
  %t780 = call i64 @rt_car(i64 %a0)
  ret i64 %t780
}

define fastcc i64 @"emit.base:code:hash-table-keys"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t781 = icmp eq i64 %argc, 1
  br i1 %t781, label %argok157, label %arityerr156
arityerr156:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.68)
  unreachable
argok157:
  %t782 = call ptr @rt_alloc_words(i64 1)
  %t783 = ptrtoint ptr %t782 to i64
  store i64 ptrtoint (ptr @"emit.base:code_192" to i64), ptr %t782
  %t784 = or i64 %t783, 4
  %t785 = load i64, ptr @"emit.base:hash-table->alist"
  call void @rt_check_callable(i64 %t785)
  %t786 = and i64 %t785, -8
  %t787 = inttoptr i64 %t786 to ptr
  %t788 = load i64, ptr %t787
  %t789 = inttoptr i64 %t788 to ptr
  %t790 = call fastcc i64%t789(i64 %t785, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t791 = load i64, ptr @"scheme.base:map"
  %t792 = musttail call fastcc i64 @"min-entry:$scheme.base$ccode$cmap"(i64 %t791, i64 2, i64 %t784, i64 %t790, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t792
}

define fastcc i64 @"emit.base:code_197"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t797 = icmp eq i64 %argc, 1
  br i1 %t797, label %argok159, label %arityerr158
arityerr158:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok159:
  %t798 = call i64 @rt_cdr(i64 %a0)
  ret i64 %t798
}

define fastcc i64 @"emit.base:code:hash-table-values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t799 = icmp eq i64 %argc, 1
  br i1 %t799, label %argok161, label %arityerr160
arityerr160:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.70)
  unreachable
argok161:
  %t800 = call ptr @rt_alloc_words(i64 1)
  %t801 = ptrtoint ptr %t800 to i64
  store i64 ptrtoint (ptr @"emit.base:code_197" to i64), ptr %t800
  %t802 = or i64 %t801, 4
  %t803 = load i64, ptr @"emit.base:hash-table->alist"
  call void @rt_check_callable(i64 %t803)
  %t804 = and i64 %t803, -8
  %t805 = inttoptr i64 %t804 to ptr
  %t806 = load i64, ptr %t805
  %t807 = inttoptr i64 %t806 to ptr
  %t808 = call fastcc i64%t807(i64 %t803, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t809 = load i64, ptr @"scheme.base:map"
  %t810 = musttail call fastcc i64 @"min-entry:$scheme.base$ccode$cmap"(i64 %t809, i64 2, i64 %t802, i64 %t808, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t810
}

define fastcc i64 @"emit.base:code_253"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t815 = icmp eq i64 %argc, 3
  br i1 %t815, label %argok163, label %arityerr162
arityerr162:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.72)
  unreachable
argok163:
  %t816 = and i64 %self, -8
  %t817 = inttoptr i64 %t816 to ptr
  %t818 = getelementptr i64, ptr %t817, i64 1
  %t819 = load i64, ptr %t818
  %t820 = or i64 %t819, %a0
  %t821 = and i64 %t820, 7
  %t822 = icmp eq i64 %t821, 0
  br i1 %t822, label %fixfast164, label %fixslow165
fixfast164:
  %t823 = icmp slt i64 %t819, %a0
  %t824 = select i1 %t823, i64 257, i64 1
  br label %fixmerge166
fixslow165:
  %t825 = call i64 @rt_lt(i64 %t819, i64 %a0)
  br label %fixmerge166
fixmerge166:
  %t826 = phi i64 [ %t824, %fixfast164 ], [ %t825, %fixslow165 ]
  %t827 = icmp ne i64 %t826, 1
  br i1 %t827, label %then167, label %else168
then167:
  br label %merge169
else168:
  %t828 = or i64 %a0, %t819
  %t829 = and i64 %t828, 7
  %t830 = icmp eq i64 %t829, 0
  br i1 %t830, label %fixfast170, label %fixslow171
fixfast170:
  %t831 = icmp eq i64 %a0, %t819
  %t832 = select i1 %t831, i64 257, i64 1
  br label %fixmerge172
fixslow171:
  %t833 = call i64 @rt_num_eq(i64 %a0, i64 %t819)
  br label %fixmerge172
fixmerge172:
  %t834 = phi i64 [ %t832, %fixfast170 ], [ %t833, %fixslow171 ]
  br label %merge169
merge169:
  %t835 = phi i64 [ 257, %then167 ], [ %t834, %fixmerge172 ]
  %t836 = icmp ne i64 %t835, 1
  br i1 %t836, label %then173, label %else174
then173:
  %t837 = and i64 %self, -8
  %t838 = inttoptr i64 %t837 to ptr
  %t839 = getelementptr i64, ptr %t838, i64 2
  %t840 = load i64, ptr %t839
  %t841 = call i64 @rt_make_string(ptr @.str.lit.73, i64 1)
  %t842 = call i64 @rt_string_append(i64 %t840, i64 %t841)
  %t843 = load i64, ptr @"scheme.base:number->string"
  %t844 = call fastcc i64 @"min-entry:$scheme.base$ccode$cnumber->string"(i64 %t843, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t845 = call i64 @rt_string_append(i64 %t842, i64 %t844)
  %t846 = call i64 @rt_make_string(ptr @.str.lit.74, i64 1)
  %t847 = call i64 @rt_string_append(i64 %t845, i64 %t846)
  %t848 = and i64 %self, -8
  %t849 = inttoptr i64 %t848 to ptr
  %t850 = getelementptr i64, ptr %t849, i64 1
  %t851 = load i64, ptr %t850
  %t852 = or i64 %t851, %a2
  %t853 = and i64 %t852, 7
  %t854 = icmp eq i64 %t853, 0
  br i1 %t854, label %fixfast175, label %fixslow176
fixfast175:
  %t855 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t851, i64 %a2)
  %t856 = extractvalue {i64, i1} %t855, 0
  %t857 = extractvalue {i64, i1} %t855, 1
  br i1 %t857, label %fixslow176, label %fixmerge177
fixslow176:
  %t858 = call i64 @rt_sub(i64 %t851, i64 %a2)
  br label %fixmerge177
fixmerge177:
  %t859 = phi i64 [ %t856, %fixfast175 ], [ %t858, %fixslow176 ]
  %t860 = or i64 %t859, 8
  %t861 = and i64 %t860, 7
  %t862 = icmp eq i64 %t861, 0
  br i1 %t862, label %fixfast178, label %fixslow179
fixfast178:
  %t863 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t859, i64 8)
  %t864 = extractvalue {i64, i1} %t863, 0
  %t865 = extractvalue {i64, i1} %t863, 1
  br i1 %t865, label %fixslow179, label %fixmerge180
fixslow179:
  %t866 = call i64 @rt_add(i64 %t859, i64 8)
  br label %fixmerge180
fixmerge180:
  %t867 = phi i64 [ %t864, %fixfast178 ], [ %t866, %fixslow179 ]
  %t868 = load i64, ptr @"scheme.base:number->string"
  %t869 = call fastcc i64 @"min-entry:$scheme.base$ccode$cnumber->string"(i64 %t868, i64 1, i64 %t867, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t870 = call i64 @rt_string_append(i64 %t847, i64 %t869)
  %t871 = call i64 @rt_make_string(ptr @.str.lit.75, i64 8)
  %t872 = call i64 @rt_string_append(i64 %t870, i64 %t871)
  ret i64 %t872
else174:
  %t873 = and i64 %self, -8
  %t874 = inttoptr i64 %t873 to ptr
  %t875 = getelementptr i64, ptr %t874, i64 3
  %t876 = load i64, ptr %t875
  %t877 = call i64 @rt_string_ref(i64 %t876, i64 %a0)
  %t878 = load i64, ptr @"scheme.base:char=?"
  %t879 = call fastcc i64 @"min-entry:$scheme.base$ccode$cchar=?"(i64 %t878, i64 2, i64 %t877, i64 2569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t880 = icmp ne i64 %t879, 1
  br i1 %t880, label %then181, label %else182
then181:
  %t881 = or i64 %a0, 8
  %t882 = and i64 %t881, 7
  %t883 = icmp eq i64 %t882, 0
  br i1 %t883, label %fixfast183, label %fixslow184
fixfast183:
  %t884 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t885 = extractvalue {i64, i1} %t884, 0
  %t886 = extractvalue {i64, i1} %t884, 1
  br i1 %t886, label %fixslow184, label %fixmerge185
fixslow184:
  %t887 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge185
fixmerge185:
  %t888 = phi i64 [ %t885, %fixfast183 ], [ %t887, %fixslow184 ]
  %t889 = or i64 %a1, 8
  %t890 = and i64 %t889, 7
  %t891 = icmp eq i64 %t890, 0
  br i1 %t891, label %fixfast186, label %fixslow187
fixfast186:
  %t892 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t893 = extractvalue {i64, i1} %t892, 0
  %t894 = extractvalue {i64, i1} %t892, 1
  br i1 %t894, label %fixslow187, label %fixmerge188
fixslow187:
  %t895 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge188
fixmerge188:
  %t896 = phi i64 [ %t893, %fixfast186 ], [ %t895, %fixslow187 ]
  %t897 = or i64 %a0, 8
  %t898 = and i64 %t897, 7
  %t899 = icmp eq i64 %t898, 0
  br i1 %t899, label %fixfast189, label %fixslow190
fixfast189:
  %t900 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t901 = extractvalue {i64, i1} %t900, 0
  %t902 = extractvalue {i64, i1} %t900, 1
  br i1 %t902, label %fixslow190, label %fixmerge191
fixslow190:
  %t903 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge191
fixmerge191:
  %t904 = phi i64 [ %t901, %fixfast189 ], [ %t903, %fixslow190 ]
  %t905 = musttail call fastcc i64 @"emit.base:code_253"(i64 %self, i64 3, i64 %t888, i64 %t896, i64 %t904, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t905
else182:
  %t906 = or i64 %a0, 8
  %t907 = and i64 %t906, 7
  %t908 = icmp eq i64 %t907, 0
  br i1 %t908, label %fixfast192, label %fixslow193
fixfast192:
  %t909 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t910 = extractvalue {i64, i1} %t909, 0
  %t911 = extractvalue {i64, i1} %t909, 1
  br i1 %t911, label %fixslow193, label %fixmerge194
fixslow193:
  %t912 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge194
fixmerge194:
  %t913 = phi i64 [ %t910, %fixfast192 ], [ %t912, %fixslow193 ]
  %t914 = musttail call fastcc i64 @"emit.base:code_253"(i64 %self, i64 3, i64 %t913, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t914
}

define fastcc i64 @"emit.base:code:rd-report"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t915 = icmp eq i64 %argc, 4
  br i1 %t915, label %argok196, label %arityerr195
arityerr195:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.77)
  unreachable
argok196:
  %t916 = call i64 @rt_car(i64 %a2)
  %t917 = call i64 @rt_cdr(i64 %a2)
  %t918 = load i64, ptr @"emit.internal:rd-fail-pos"
  %t919 = call fastcc i64 @"emit.internal:code:rd-fail-pos"(i64 %t918, i64 1, i64 %t917, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t920 = call i64 @rt_intern(ptr @.str.sym.78)
  %t921 = call i64 @rt_eq_p(i64 %t916, i64 %t920)
  %t922 = icmp ne i64 %t921, 1
  br i1 %t922, label %then197, label %else198
then197:
  %t923 = call i64 @rt_make_string(ptr @.str.lit.79, i64 29)
  %t924 = call i64 @rt_make_string(ptr @.str.lit.80, i64 16)
  %t925 = call i64 @rt_cons(i64 %t923, i64 %t924)
  br label %merge199
else198:
  %t926 = call i64 @rt_intern(ptr @.str.sym.81)
  %t927 = call i64 @rt_eq_p(i64 %t916, i64 %t926)
  %t928 = icmp ne i64 %t927, 1
  br i1 %t928, label %then200, label %else201
then200:
  %t929 = call i64 @rt_make_string(ptr @.str.lit.82, i64 25)
  %t930 = call i64 @rt_make_string(ptr @.str.lit.83, i64 16)
  %t931 = call i64 @rt_cons(i64 %t929, i64 %t930)
  br label %merge202
else201:
  %t932 = call i64 @rt_intern(ptr @.str.sym.84)
  %t933 = call i64 @rt_eq_p(i64 %t916, i64 %t932)
  %t934 = icmp ne i64 %t933, 1
  br i1 %t934, label %then203, label %else204
then203:
  %t935 = call i64 @rt_make_string(ptr @.str.lit.85, i64 13)
  %t936 = call i64 @rt_string_ref(i64 %a0, i64 %t919)
  %t937 = call i64 @rt_char_to_integer(i64 %t936)
  %t938 = or i64 %t937, 728
  %t939 = and i64 %t938, 7
  %t940 = icmp eq i64 %t939, 0
  br i1 %t940, label %fixfast206, label %fixslow207
fixfast206:
  %t941 = icmp eq i64 %t937, 728
  %t942 = select i1 %t941, i64 257, i64 1
  br label %fixmerge208
fixslow207:
  %t943 = call i64 @rt_num_eq(i64 %t937, i64 728)
  br label %fixmerge208
fixmerge208:
  %t944 = phi i64 [ %t942, %fixfast206 ], [ %t943, %fixslow207 ]
  %t945 = icmp ne i64 %t944, 1
  br i1 %t945, label %then209, label %else210
then209:
  %t946 = call i64 @rt_make_string(ptr @.str.lit.86, i64 6)
  br label %merge211
else210:
  %t947 = or i64 %t937, 280
  %t948 = and i64 %t947, 7
  %t949 = icmp eq i64 %t948, 0
  br i1 %t949, label %fixfast212, label %fixslow213
fixfast212:
  %t950 = icmp eq i64 %t937, 280
  %t951 = select i1 %t950, i64 257, i64 1
  br label %fixmerge214
fixslow213:
  %t952 = call i64 @rt_num_eq(i64 %t937, i64 280)
  br label %fixmerge214
fixmerge214:
  %t953 = phi i64 [ %t951, %fixfast212 ], [ %t952, %fixslow213 ]
  %t954 = icmp ne i64 %t953, 1
  br i1 %t954, label %then215, label %else216
then215:
  %t955 = or i64 %t919, 8
  %t956 = and i64 %t955, 7
  %t957 = icmp eq i64 %t956, 0
  br i1 %t957, label %fixfast218, label %fixslow219
fixfast218:
  %t958 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t919, i64 8)
  %t959 = extractvalue {i64, i1} %t958, 0
  %t960 = extractvalue {i64, i1} %t958, 1
  br i1 %t960, label %fixslow219, label %fixmerge220
fixslow219:
  %t961 = call i64 @rt_add(i64 %t919, i64 8)
  br label %fixmerge220
fixmerge220:
  %t962 = phi i64 [ %t959, %fixfast218 ], [ %t961, %fixslow219 ]
  %t963 = or i64 %t962, %a1
  %t964 = and i64 %t963, 7
  %t965 = icmp eq i64 %t964, 0
  br i1 %t965, label %fixfast221, label %fixslow222
fixfast221:
  %t966 = icmp slt i64 %t962, %a1
  %t967 = select i1 %t966, i64 257, i64 1
  br label %fixmerge223
fixslow222:
  %t968 = call i64 @rt_lt(i64 %t962, i64 %a1)
  br label %fixmerge223
fixmerge223:
  %t969 = phi i64 [ %t967, %fixfast221 ], [ %t968, %fixslow222 ]
  %t970 = icmp ne i64 %t969, 1
  br i1 %t970, label %then224, label %else225
then224:
  %t971 = or i64 %t919, 8
  %t972 = and i64 %t971, 7
  %t973 = icmp eq i64 %t972, 0
  br i1 %t973, label %fixfast227, label %fixslow228
fixfast227:
  %t974 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t919, i64 8)
  %t975 = extractvalue {i64, i1} %t974, 0
  %t976 = extractvalue {i64, i1} %t974, 1
  br i1 %t976, label %fixslow228, label %fixmerge229
fixslow228:
  %t977 = call i64 @rt_add(i64 %t919, i64 8)
  br label %fixmerge229
fixmerge229:
  %t978 = phi i64 [ %t975, %fixfast227 ], [ %t977, %fixslow228 ]
  %t979 = call i64 @rt_string_ref(i64 %a0, i64 %t978)
  %t980 = call i64 @rt_char_to_integer(i64 %t979)
  %t981 = or i64 %t980, 936
  %t982 = and i64 %t981, 7
  %t983 = icmp eq i64 %t982, 0
  br i1 %t983, label %fixfast230, label %fixslow231
fixfast230:
  %t984 = icmp eq i64 %t980, 936
  %t985 = select i1 %t984, i64 257, i64 1
  br label %fixmerge232
fixslow231:
  %t986 = call i64 @rt_num_eq(i64 %t980, i64 936)
  br label %fixmerge232
fixmerge232:
  %t987 = phi i64 [ %t985, %fixfast230 ], [ %t986, %fixslow231 ]
  br label %merge226
else225:
  br label %merge226
merge226:
  %t988 = phi i64 [ %t987, %fixmerge232 ], [ 1, %else225 ]
  br label %merge217
else216:
  br label %merge217
merge217:
  %t989 = phi i64 [ %t988, %merge226 ], [ 1, %else216 ]
  %t990 = icmp ne i64 %t989, 1
  br i1 %t990, label %then233, label %else234
then233:
  %t991 = call i64 @rt_make_string(ptr @.str.lit.87, i64 15)
  br label %merge235
else234:
  %t992 = or i64 %t937, 280
  %t993 = and i64 %t992, 7
  %t994 = icmp eq i64 %t993, 0
  br i1 %t994, label %fixfast236, label %fixslow237
fixfast236:
  %t995 = icmp eq i64 %t937, 280
  %t996 = select i1 %t995, i64 257, i64 1
  br label %fixmerge238
fixslow237:
  %t997 = call i64 @rt_num_eq(i64 %t937, i64 280)
  br label %fixmerge238
fixmerge238:
  %t998 = phi i64 [ %t996, %fixfast236 ], [ %t997, %fixslow237 ]
  %t999 = icmp ne i64 %t998, 1
  br i1 %t999, label %then239, label %else240
then239:
  %t1000 = call i64 @rt_make_string(ptr @.str.lit.88, i64 9)
  br label %merge241
else240:
  %t1001 = call i64 @rt_make_string(ptr @.str.lit.89, i64 6)
  br label %merge241
merge241:
  %t1002 = phi i64 [ %t1000, %then239 ], [ %t1001, %else240 ]
  br label %merge235
merge235:
  %t1003 = phi i64 [ %t991, %then233 ], [ %t1002, %merge241 ]
  br label %merge211
merge211:
  %t1004 = phi i64 [ %t946, %then209 ], [ %t1003, %merge235 ]
  %t1005 = call i64 @rt_string_append(i64 %t935, i64 %t1004)
  %t1006 = call i64 @rt_make_string(ptr @.str.lit.90, i64 16)
  %t1007 = call i64 @rt_cons(i64 %t1005, i64 %t1006)
  br label %merge205
else204:
  %t1008 = call i64 @rt_intern(ptr @.str.sym.91)
  %t1009 = call i64 @rt_eq_p(i64 %t916, i64 %t1008)
  %t1010 = icmp ne i64 %t1009, 1
  br i1 %t1010, label %then242, label %else243
then242:
  %t1011 = call i64 @rt_make_string(ptr @.str.lit.92, i64 21)
  %t1012 = call i64 @rt_make_string(ptr @.str.lit.93, i64 16)
  %t1013 = call i64 @rt_cons(i64 %t1011, i64 %t1012)
  br label %merge244
else243:
  %t1014 = call i64 @rt_intern(ptr @.str.sym.94)
  %t1015 = call i64 @rt_eq_p(i64 %t916, i64 %t1014)
  %t1016 = icmp ne i64 %t1015, 1
  br i1 %t1016, label %then245, label %else246
then245:
  %t1017 = call i64 @rt_make_string(ptr @.str.lit.95, i64 22)
  %t1018 = call i64 @rt_cons(i64 %t1017, i64 1)
  br label %merge247
else246:
  %t1019 = call i64 @rt_intern(ptr @.str.sym.96)
  %t1020 = call i64 @rt_eq_p(i64 %t916, i64 %t1019)
  %t1021 = icmp ne i64 %t1020, 1
  br i1 %t1021, label %then248, label %else249
then248:
  %t1022 = call i64 @rt_make_string(ptr @.str.lit.97, i64 44)
  %t1023 = call i64 @rt_cons(i64 %t1022, i64 1)
  br label %merge250
else249:
  %t1024 = call i64 @rt_intern(ptr @.str.sym.98)
  %t1025 = call i64 @rt_eq_p(i64 %t916, i64 %t1024)
  %t1026 = icmp ne i64 %t1025, 1
  br i1 %t1026, label %then251, label %else252
then251:
  %t1027 = call i64 @rt_make_string(ptr @.str.lit.99, i64 21)
  %t1028 = call i64 @rt_cons(i64 %t1027, i64 1)
  br label %merge253
else252:
  %t1029 = call i64 @rt_intern(ptr @.str.sym.100)
  %t1030 = call i64 @rt_eq_p(i64 %t916, i64 %t1029)
  %t1031 = icmp ne i64 %t1030, 1
  br i1 %t1031, label %then254, label %else255
then254:
  %t1032 = call i64 @rt_make_string(ptr @.str.lit.101, i64 47)
  %t1033 = call i64 @rt_cons(i64 %t1032, i64 1)
  br label %merge256
else255:
  %t1034 = call i64 @rt_intern(ptr @.str.sym.102)
  %t1035 = call i64 @rt_eq_p(i64 %t916, i64 %t1034)
  %t1036 = icmp ne i64 %t1035, 1
  br i1 %t1036, label %then257, label %else258
then257:
  %t1037 = call i64 @rt_make_string(ptr @.str.lit.103, i64 55)
  %t1038 = call i64 @rt_cons(i64 %t1037, i64 1)
  br label %merge259
else258:
  %t1039 = call i64 @rt_intern(ptr @.str.sym.104)
  %t1040 = call i64 @rt_eq_p(i64 %t916, i64 %t1039)
  %t1041 = icmp ne i64 %t1040, 1
  br i1 %t1041, label %then260, label %else261
then260:
  %t1042 = call i64 @rt_make_string(ptr @.str.lit.105, i64 21)
  %t1043 = call i64 @rt_cons(i64 %t1042, i64 1)
  br label %merge262
else261:
  %t1044 = call i64 @rt_intern(ptr @.str.sym.106)
  %t1045 = call i64 @rt_eq_p(i64 %t916, i64 %t1044)
  %t1046 = icmp ne i64 %t1045, 1
  br i1 %t1046, label %then263, label %else264
then263:
  %t1047 = call i64 @rt_make_string(ptr @.str.lit.107, i64 39)
  %t1048 = call i64 @rt_make_string(ptr @.str.lit.108, i64 10)
  %t1049 = call i64 @rt_cons(i64 %t1047, i64 %t1048)
  br label %merge265
else264:
  %t1050 = call i64 @rt_intern(ptr @.str.sym.109)
  %t1051 = call i64 @rt_eq_p(i64 %t916, i64 %t1050)
  %t1052 = icmp ne i64 %t1051, 1
  br i1 %t1052, label %then266, label %else267
then266:
  %t1053 = call i64 @rt_make_string(ptr @.str.lit.110, i64 13)
  %t1054 = call i64 @rt_make_string(ptr @.str.lit.111, i64 10)
  %t1055 = call i64 @rt_cons(i64 %t1053, i64 %t1054)
  br label %merge268
else267:
  %t1056 = call i64 @rt_intern(ptr @.str.sym.112)
  %t1057 = call i64 @rt_eq_p(i64 %t916, i64 %t1056)
  %t1058 = icmp ne i64 %t1057, 1
  br i1 %t1058, label %then269, label %else270
then269:
  %t1059 = call i64 @rt_make_string(ptr @.str.lit.113, i64 56)
  %t1060 = call i64 @rt_make_string(ptr @.str.lit.114, i64 38)
  %t1061 = call i64 @rt_string_append(i64 %t1059, i64 %t1060)
  %t1062 = call i64 @rt_cons(i64 %t1061, i64 1)
  br label %merge271
else270:
  %t1063 = call i64 @rt_make_string(ptr @.str.lit.115, i64 19)
  %t1064 = call i64 @rt_cons(i64 %t1063, i64 1)
  br label %merge271
merge271:
  %t1065 = phi i64 [ %t1062, %then269 ], [ %t1064, %else270 ]
  br label %merge268
merge268:
  %t1066 = phi i64 [ %t1055, %then266 ], [ %t1065, %merge271 ]
  br label %merge265
merge265:
  %t1067 = phi i64 [ %t1049, %then263 ], [ %t1066, %merge268 ]
  br label %merge262
merge262:
  %t1068 = phi i64 [ %t1043, %then260 ], [ %t1067, %merge265 ]
  br label %merge259
merge259:
  %t1069 = phi i64 [ %t1038, %then257 ], [ %t1068, %merge262 ]
  br label %merge256
merge256:
  %t1070 = phi i64 [ %t1033, %then254 ], [ %t1069, %merge259 ]
  br label %merge253
merge253:
  %t1071 = phi i64 [ %t1028, %then251 ], [ %t1070, %merge256 ]
  br label %merge250
merge250:
  %t1072 = phi i64 [ %t1023, %then248 ], [ %t1071, %merge253 ]
  br label %merge247
merge247:
  %t1073 = phi i64 [ %t1018, %then245 ], [ %t1072, %merge250 ]
  br label %merge244
merge244:
  %t1074 = phi i64 [ %t1013, %then242 ], [ %t1073, %merge247 ]
  br label %merge205
merge205:
  %t1075 = phi i64 [ %t1007, %merge211 ], [ %t1074, %merge244 ]
  br label %merge202
merge202:
  %t1076 = phi i64 [ %t931, %then200 ], [ %t1075, %merge205 ]
  br label %merge199
merge199:
  %t1077 = phi i64 [ %t925, %then197 ], [ %t1076, %merge202 ]
  %t1078 = call i64 @rt_car(i64 %t1077)
  %t1079 = call i64 @rt_cdr(i64 %t1077)
  %t1080 = icmp ne i64 %a3, 1
  br i1 %t1080, label %then272, label %else273
then272:
  %t1081 = call ptr @rt_alloc_words(i64 5)
  %t1082 = ptrtoint ptr %t1081 to i64
  store i64 ptrtoint (ptr @"emit.base:code_253" to i64), ptr %t1081
  %t1083 = or i64 %t1082, 4
  %t1084 = getelementptr i64, ptr %t1081, i64 1
  store i64 %t919, ptr %t1084
  %t1085 = getelementptr i64, ptr %t1081, i64 2
  store i64 %a3, ptr %t1085
  %t1086 = getelementptr i64, ptr %t1081, i64 3
  store i64 %a0, ptr %t1086
  %t1087 = getelementptr i64, ptr %t1081, i64 4
  store i64 %t1083, ptr %t1087
  %t1088 = call fastcc i64 @"emit.base:code_253"(i64 %t1083, i64 3, i64 0, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1089 = icmp ne i64 %t1079, 1
  br i1 %t1089, label %then274, label %else275
then274:
  %t1090 = call i64 @rt_string_append(i64 %t1088, i64 %t1078)
  %t1091 = load i64, ptr @"emit.base:%read-error"
  call void @rt_check_callable(i64 %t1091)
  %t1092 = and i64 %t1091, -8
  %t1093 = inttoptr i64 %t1092 to ptr
  %t1094 = load i64, ptr %t1093
  %t1095 = inttoptr i64 %t1094 to ptr
  %t1096 = musttail call fastcc i64 %t1095(i64 %t1091, i64 1, i64 %t1090, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1096
else275:
  %t1097 = call i64 @rt_string_append(i64 %t1088, i64 %t1078)
  %t1098 = load i64, ptr @"emit.internal:rd-token-at"
  %t1099 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t1098, i64 3, i64 %a0, i64 %a1, i64 %t919, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1100 = load i64, ptr @"emit.base:%read-error"
  call void @rt_check_callable(i64 %t1100)
  %t1101 = and i64 %t1100, -8
  %t1102 = inttoptr i64 %t1101 to ptr
  %t1103 = load i64, ptr %t1102
  %t1104 = inttoptr i64 %t1103 to ptr
  %t1105 = musttail call fastcc i64 %t1104(i64 %t1100, i64 2, i64 %t1097, i64 %t1099, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1105
else273:
  %t1106 = icmp ne i64 %t1079, 1
  br i1 %t1106, label %then276, label %else277
then276:
  %t1107 = call i64 @rt_intern(ptr @.str.sym.13)
  %t1108 = call i64 @rt_string_append(i64 %t1078, i64 %t1079)
  %t1109 = load i64, ptr @"emit.base:%read-error"
  call void @rt_check_callable(i64 %t1109)
  %t1110 = and i64 %t1109, -8
  %t1111 = inttoptr i64 %t1110 to ptr
  %t1112 = load i64, ptr %t1111
  %t1113 = inttoptr i64 %t1112 to ptr
  %t1114 = musttail call fastcc i64 %t1113(i64 %t1109, i64 3, i64 %t1107, i64 %t1108, i64 %t919, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1114
else277:
  %t1115 = call i64 @rt_intern(ptr @.str.sym.13)
  %t1116 = load i64, ptr @"emit.internal:rd-token-at"
  %t1117 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t1116, i64 3, i64 %a0, i64 %a1, i64 %t919, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1118 = load i64, ptr @"emit.base:%read-error"
  call void @rt_check_callable(i64 %t1118)
  %t1119 = and i64 %t1118, -8
  %t1120 = inttoptr i64 %t1119 to ptr
  %t1121 = load i64, ptr %t1120
  %t1122 = inttoptr i64 %t1121 to ptr
  %t1123 = musttail call fastcc i64 %t1122(i64 %t1118, i64 3, i64 %t1115, i64 %t1078, i64 %t1117, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1123
}

define fastcc i64 @"emit.base:code:read-from-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1128 = icmp eq i64 %argc, 1
  br i1 %t1128, label %argok279, label %arityerr278
arityerr278:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.117)
  unreachable
argok279:
  %t1129 = call i64 @rt_string_length(i64 %a0)
  %t1130 = load i64, ptr @"emit.internal:rd-state"
  %t1131 = call fastcc i64 @"emit.internal:code:rd-state"(i64 %t1130, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1132 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t1133 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t1132, i64 4, i64 %a0, i64 %t1129, i64 0, i64 %t1131, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1134 = load i64, ptr @"emit.internal:rd-datum"
  %t1135 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t1134, i64 4, i64 %a0, i64 %t1129, i64 %t1133, i64 %t1131, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1136 = load i64, ptr @"emit.internal:rd-finish"
  %t1137 = call fastcc i64 @"emit.internal:code:rd-finish"(i64 %t1136, i64 2, i64 %t1131, i64 %t1135, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1138 = call i64 @rt_cdr(i64 %t1137)
  %t1139 = load i64, ptr @"emit.internal:rd-fail?"
  %t1140 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t1139, i64 1, i64 %t1138, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1141 = icmp ne i64 %t1140, 1
  br i1 %t1141, label %then280, label %else281
then280:
  %t1142 = load i64, ptr @"emit.base:rd-report"
  call void @rt_check_callable(i64 %t1142)
  %t1143 = and i64 %t1142, -8
  %t1144 = inttoptr i64 %t1143 to ptr
  %t1145 = load i64, ptr %t1144
  %t1146 = inttoptr i64 %t1145 to ptr
  %t1147 = musttail call fastcc i64 %t1146(i64 %t1142, i64 4, i64 %a0, i64 %t1129, i64 %t1137, i64 1, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1147
else281:
  %t1148 = call i64 @rt_car(i64 %t1137)
  ret i64 %t1148
}

define fastcc i64 @"emit.base:code:read-all-from-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1153 = icmp eq i64 %argc, 1
  br i1 %t1153, label %argok283, label %arityerr282
arityerr282:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.119)
  unreachable
argok283:
  %t1154 = load i64, ptr @"emit.base:rd-all"
  call void @rt_check_callable(i64 %t1154)
  %t1155 = and i64 %t1154, -8
  %t1156 = inttoptr i64 %t1155 to ptr
  %t1157 = load i64, ptr %t1156
  %t1158 = inttoptr i64 %t1157 to ptr
  %t1159 = musttail call fastcc i64 %t1158(i64 %t1154, i64 3, i64 %a0, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1159
}

define fastcc i64 @"emit.base:code:read-all-from-string-ci"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1164 = icmp eq i64 %argc, 1
  br i1 %t1164, label %argok285, label %arityerr284
arityerr284:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.121)
  unreachable
argok285:
  %t1165 = load i64, ptr @"emit.base:rd-all"
  call void @rt_check_callable(i64 %t1165)
  %t1166 = and i64 %t1165, -8
  %t1167 = inttoptr i64 %t1166 to ptr
  %t1168 = load i64, ptr %t1167
  %t1169 = inttoptr i64 %t1168 to ptr
  %t1170 = musttail call fastcc i64 %t1169(i64 %t1165, i64 3, i64 %a0, i64 257, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1170
}

define fastcc i64 @"emit.base:code:read-all-from-source"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1175 = icmp eq i64 %argc, 2
  br i1 %t1175, label %argok287, label %arityerr286
arityerr286:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.123)
  unreachable
argok287:
  %t1176 = load i64, ptr @"emit.base:rd-all"
  call void @rt_check_callable(i64 %t1176)
  %t1177 = and i64 %t1176, -8
  %t1178 = inttoptr i64 %t1177 to ptr
  %t1179 = load i64, ptr %t1178
  %t1180 = inttoptr i64 %t1179 to ptr
  %t1181 = musttail call fastcc i64 %t1180(i64 %t1176, i64 3, i64 %a0, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1181
}

define fastcc i64 @"emit.base:code:read-all-from-source-ci"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1186 = icmp eq i64 %argc, 2
  br i1 %t1186, label %argok289, label %arityerr288
arityerr288:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.125)
  unreachable
argok289:
  %t1187 = load i64, ptr @"emit.base:rd-all"
  call void @rt_check_callable(i64 %t1187)
  %t1188 = and i64 %t1187, -8
  %t1189 = inttoptr i64 %t1188 to ptr
  %t1190 = load i64, ptr %t1189
  %t1191 = inttoptr i64 %t1190 to ptr
  %t1192 = musttail call fastcc i64 %t1191(i64 %t1187, i64 3, i64 %a0, i64 257, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1192
}

define fastcc i64 @"emit.base:code_283"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1197 = icmp eq i64 %argc, 2
  br i1 %t1197, label %argok291, label %arityerr290
arityerr290:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.127)
  unreachable
argok291:
  %t1198 = load i64, ptr @"emit.internal:rd-fail?"
  %t1199 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t1198, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1200 = icmp ne i64 %t1199, 1
  br i1 %t1200, label %then292, label %else293
then292:
  %t1201 = and i64 %self, -8
  %t1202 = inttoptr i64 %t1201 to ptr
  %t1203 = getelementptr i64, ptr %t1202, i64 1
  %t1204 = load i64, ptr %t1203
  %t1205 = and i64 %self, -8
  %t1206 = inttoptr i64 %t1205 to ptr
  %t1207 = getelementptr i64, ptr %t1206, i64 2
  %t1208 = load i64, ptr %t1207
  %t1209 = call i64 @rt_intern(ptr @.str.sym.78)
  %t1210 = call i64 @rt_cons(i64 %t1209, i64 %a0)
  %t1211 = and i64 %self, -8
  %t1212 = inttoptr i64 %t1211 to ptr
  %t1213 = getelementptr i64, ptr %t1212, i64 3
  %t1214 = load i64, ptr %t1213
  %t1215 = load i64, ptr @"emit.base:rd-report"
  call void @rt_check_callable(i64 %t1215)
  %t1216 = and i64 %t1215, -8
  %t1217 = inttoptr i64 %t1216 to ptr
  %t1218 = load i64, ptr %t1217
  %t1219 = inttoptr i64 %t1218 to ptr
  %t1220 = musttail call fastcc i64 %t1219(i64 %t1215, i64 4, i64 %t1204, i64 %t1208, i64 %t1210, i64 %t1214, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1220
else293:
  %t1221 = and i64 %self, -8
  %t1222 = inttoptr i64 %t1221 to ptr
  %t1223 = getelementptr i64, ptr %t1222, i64 2
  %t1224 = load i64, ptr %t1223
  %t1225 = or i64 %a0, %t1224
  %t1226 = and i64 %t1225, 7
  %t1227 = icmp eq i64 %t1226, 0
  br i1 %t1227, label %fixfast294, label %fixslow295
fixfast294:
  %t1228 = icmp slt i64 %a0, %t1224
  %t1229 = select i1 %t1228, i64 257, i64 1
  br label %fixmerge296
fixslow295:
  %t1230 = call i64 @rt_lt(i64 %a0, i64 %t1224)
  br label %fixmerge296
fixmerge296:
  %t1231 = phi i64 [ %t1229, %fixfast294 ], [ %t1230, %fixslow295 ]
  %t1232 = icmp ne i64 %t1231, 1
  br i1 %t1232, label %then297, label %else298
then297:
  %t1233 = and i64 %self, -8
  %t1234 = inttoptr i64 %t1233 to ptr
  %t1235 = getelementptr i64, ptr %t1234, i64 4
  %t1236 = load i64, ptr %t1235
  %t1237 = load i64, ptr @"emit.internal:rd-state-child"
  %t1238 = call fastcc i64 @"emit.internal:code:rd-state-child"(i64 %t1237, i64 1, i64 %t1236, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1239 = and i64 %self, -8
  %t1240 = inttoptr i64 %t1239 to ptr
  %t1241 = getelementptr i64, ptr %t1240, i64 1
  %t1242 = load i64, ptr %t1241
  %t1243 = and i64 %self, -8
  %t1244 = inttoptr i64 %t1243 to ptr
  %t1245 = getelementptr i64, ptr %t1244, i64 2
  %t1246 = load i64, ptr %t1245
  %t1247 = load i64, ptr @"emit.internal:rd-datum"
  %t1248 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t1247, i64 4, i64 %t1242, i64 %t1246, i64 %a0, i64 %t1238, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1249 = load i64, ptr @"emit.internal:rd-finish"
  %t1250 = call fastcc i64 @"emit.internal:code:rd-finish"(i64 %t1249, i64 2, i64 %t1238, i64 %t1248, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1251 = call i64 @rt_cdr(i64 %t1250)
  %t1252 = load i64, ptr @"emit.internal:rd-fail?"
  %t1253 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t1252, i64 1, i64 %t1251, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1254 = icmp ne i64 %t1253, 1
  br i1 %t1254, label %then299, label %else300
then299:
  %t1255 = and i64 %self, -8
  %t1256 = inttoptr i64 %t1255 to ptr
  %t1257 = getelementptr i64, ptr %t1256, i64 1
  %t1258 = load i64, ptr %t1257
  %t1259 = and i64 %self, -8
  %t1260 = inttoptr i64 %t1259 to ptr
  %t1261 = getelementptr i64, ptr %t1260, i64 2
  %t1262 = load i64, ptr %t1261
  %t1263 = and i64 %self, -8
  %t1264 = inttoptr i64 %t1263 to ptr
  %t1265 = getelementptr i64, ptr %t1264, i64 3
  %t1266 = load i64, ptr %t1265
  %t1267 = load i64, ptr @"emit.base:rd-report"
  call void @rt_check_callable(i64 %t1267)
  %t1268 = and i64 %t1267, -8
  %t1269 = inttoptr i64 %t1268 to ptr
  %t1270 = load i64, ptr %t1269
  %t1271 = inttoptr i64 %t1270 to ptr
  %t1272 = musttail call fastcc i64 %t1271(i64 %t1267, i64 4, i64 %t1258, i64 %t1262, i64 %t1250, i64 %t1266, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1272
else300:
  %t1273 = and i64 %self, -8
  %t1274 = inttoptr i64 %t1273 to ptr
  %t1275 = getelementptr i64, ptr %t1274, i64 1
  %t1276 = load i64, ptr %t1275
  %t1277 = and i64 %self, -8
  %t1278 = inttoptr i64 %t1277 to ptr
  %t1279 = getelementptr i64, ptr %t1278, i64 2
  %t1280 = load i64, ptr %t1279
  %t1281 = call i64 @rt_cdr(i64 %t1250)
  %t1282 = and i64 %self, -8
  %t1283 = inttoptr i64 %t1282 to ptr
  %t1284 = getelementptr i64, ptr %t1283, i64 4
  %t1285 = load i64, ptr %t1284
  %t1286 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t1287 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t1286, i64 4, i64 %t1276, i64 %t1280, i64 %t1281, i64 %t1285, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1288 = call i64 @rt_car(i64 %t1250)
  %t1289 = call i64 @rt_cons(i64 %t1288, i64 %a1)
  %t1290 = musttail call fastcc i64 @"emit.base:code_283"(i64 %self, i64 2, i64 %t1287, i64 %t1289, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1290
else298:
  %t1291 = load i64, ptr @"scheme.base:reverse"
  %t1292 = musttail call fastcc i64 @"scheme.base:code:reverse"(i64 %t1291, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1292
}

define fastcc i64 @"emit.base:code:rd-all"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1293 = icmp eq i64 %argc, 3
  br i1 %t1293, label %argok302, label %arityerr301
arityerr301:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.129)
  unreachable
argok302:
  %t1294 = call i64 @rt_string_length(i64 %a0)
  %t1295 = load i64, ptr @"emit.internal:rd-state"
  %t1296 = call fastcc i64 @"emit.internal:code:rd-state"(i64 %t1295, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1297 = call ptr @rt_alloc_words(i64 6)
  %t1298 = ptrtoint ptr %t1297 to i64
  store i64 ptrtoint (ptr @"emit.base:code_283" to i64), ptr %t1297
  %t1299 = or i64 %t1298, 4
  %t1300 = getelementptr i64, ptr %t1297, i64 1
  store i64 %a0, ptr %t1300
  %t1301 = getelementptr i64, ptr %t1297, i64 2
  store i64 %t1294, ptr %t1301
  %t1302 = getelementptr i64, ptr %t1297, i64 3
  store i64 %a2, ptr %t1302
  %t1303 = getelementptr i64, ptr %t1297, i64 4
  store i64 %t1296, ptr %t1303
  %t1304 = getelementptr i64, ptr %t1297, i64 5
  store i64 %t1299, ptr %t1304
  %t1305 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t1306 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t1305, i64 4, i64 %a0, i64 %t1294, i64 0, i64 %t1296, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1307 = musttail call fastcc i64 @"emit.base:code_283"(i64 %t1299, i64 2, i64 %t1306, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1307
}

define fastcc i64 @"emit.base:code:port-closed?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1312 = icmp eq i64 %argc, 1
  br i1 %t1312, label %argok304, label %arityerr303
arityerr303:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.131)
  unreachable
argok304:
  %t1313 = call i64 @rt_record_ref(i64 %a0, i64 40)
  ret i64 %t1313
}

define i64 @"emit.base:__init_1"() {
entry:
  %t17 = call ptr @rt_alloc_words(i64 1)
  %t18 = ptrtoint ptr %t17 to i64
  store i64 ptrtoint (ptr @"emit.base:code:fold-left" to i64), ptr %t17
  %t19 = or i64 %t18, 4
  %t20 = call i64 @rt_root(i64 %t19)
  store i64 %t20, ptr @"emit.base:fold-left"
  ret i64 17
}

define i64 @"emit.base:__init_2"() {
entry:
  %t38 = call ptr @rt_alloc_words(i64 1)
  %t39 = ptrtoint ptr %t38 to i64
  store i64 ptrtoint (ptr @"emit.base:code:andmap" to i64), ptr %t38
  %t40 = or i64 %t39, 4
  %t41 = call i64 @rt_root(i64 %t40)
  store i64 %t41, ptr @"emit.base:andmap"
  ret i64 17
}

define i64 @"emit.base:__init_3"() {
entry:
  %t59 = call ptr @rt_alloc_words(i64 1)
  %t60 = ptrtoint ptr %t59 to i64
  store i64 ptrtoint (ptr @"emit.base:code:memp" to i64), ptr %t59
  %t61 = or i64 %t60, 4
  %t62 = call i64 @rt_root(i64 %t61)
  store i64 %t62, ptr @"emit.base:memp"
  ret i64 17
}

define i64 @"emit.base:__init_4"() {
entry:
  %t84 = call ptr @rt_alloc_words(i64 1)
  %t85 = ptrtoint ptr %t84 to i64
  store i64 ptrtoint (ptr @"emit.base:code:list-head" to i64), ptr %t84
  %t86 = or i64 %t85, 4
  %t87 = call i64 @rt_root(i64 %t86)
  store i64 %t87, ptr @"emit.base:list-head"
  ret i64 17
}

define i64 @"emit.base:__init_5"() {
entry:
  %t103 = call ptr @rt_alloc_words(i64 1)
  %t104 = ptrtoint ptr %t103 to i64
  store i64 ptrtoint (ptr @"emit.base:code:%raise-kinded" to i64), ptr %t103
  %t105 = or i64 %t104, 4
  %t106 = call i64 @rt_root(i64 %t105)
  store i64 %t106, ptr @"emit.base:%raise-kinded"
  ret i64 17
}

define i64 @"emit.base:__init_6"() {
entry:
  %t132 = call ptr @rt_alloc_words(i64 1)
  %t133 = ptrtoint ptr %t132 to i64
  store i64 ptrtoint (ptr @"emit.base:code:%read-error" to i64), ptr %t132
  %t134 = or i64 %t133, 4
  %t135 = call i64 @rt_root(i64 %t134)
  store i64 %t135, ptr @"emit.base:%read-error"
  ret i64 17
}

define i64 @"emit.base:__init_7"() {
entry:
  %t200 = call ptr @rt_alloc_words(i64 1)
  %t201 = ptrtoint ptr %t200 to i64
  store i64 ptrtoint (ptr @"emit.base:code:with-parameters" to i64), ptr %t200
  %t202 = or i64 %t201, 4
  %t203 = call i64 @rt_root(i64 %t202)
  store i64 %t203, ptr @"emit.base:with-parameters"
  ret i64 17
}

define i64 @"emit.base:__init_8"() {
entry:
  %t204 = call i64 @rt_root(i64 64)
  store i64 %t204, ptr @"emit.base:%ht-initial-buckets"
  ret i64 17
}

define i64 @"emit.base:__init_9"() {
entry:
  %t205 = call i64 @rt_root(i64 24)
  store i64 %t205, ptr @"emit.base:%ht-load-factor"
  ret i64 17
}

define i64 @"emit.base:__init_10"() {
entry:
  %t212 = call ptr @rt_alloc_words(i64 1)
  %t213 = ptrtoint ptr %t212 to i64
  store i64 ptrtoint (ptr @"emit.base:code:make-hash-table" to i64), ptr %t212
  %t214 = or i64 %t213, 4
  %t215 = call i64 @rt_root(i64 %t214)
  store i64 %t215, ptr @"emit.base:make-hash-table"
  ret i64 17
}

define i64 @"emit.base:__init_11"() {
entry:
  %t222 = call ptr @rt_alloc_words(i64 1)
  %t223 = ptrtoint ptr %t222 to i64
  store i64 ptrtoint (ptr @"emit.base:code:make-eq-hash-table" to i64), ptr %t222
  %t224 = or i64 %t223, 4
  %t225 = call i64 @rt_root(i64 %t224)
  store i64 %t225, ptr @"emit.base:make-eq-hash-table"
  ret i64 17
}

define i64 @"emit.base:__init_12"() {
entry:
  %t228 = call ptr @rt_alloc_words(i64 1)
  %t229 = ptrtoint ptr %t228 to i64
  store i64 ptrtoint (ptr @"emit.base:code:hash-table?" to i64), ptr %t228
  %t230 = or i64 %t229, 4
  %t231 = call i64 @rt_root(i64 %t230)
  store i64 %t231, ptr @"emit.base:hash-table?"
  ret i64 17
}

define i64 @"emit.base:__init_13"() {
entry:
  %t235 = call ptr @rt_alloc_words(i64 1)
  %t236 = ptrtoint ptr %t235 to i64
  store i64 ptrtoint (ptr @"emit.base:code:%ht-count" to i64), ptr %t235
  %t237 = or i64 %t236, 4
  %t238 = call i64 @rt_root(i64 %t237)
  store i64 %t238, ptr @"emit.base:%ht-count"
  ret i64 17
}

define i64 @"emit.base:__init_14"() {
entry:
  %t242 = call ptr @rt_alloc_words(i64 1)
  %t243 = ptrtoint ptr %t242 to i64
  store i64 ptrtoint (ptr @"emit.base:code:%ht-buckets" to i64), ptr %t242
  %t244 = or i64 %t243, 4
  %t245 = call i64 @rt_root(i64 %t244)
  store i64 %t245, ptr @"emit.base:%ht-buckets"
  ret i64 17
}

define i64 @"emit.base:__init_15"() {
entry:
  %t249 = call ptr @rt_alloc_words(i64 1)
  %t250 = ptrtoint ptr %t249 to i64
  store i64 ptrtoint (ptr @"emit.base:code:%ht-identity?" to i64), ptr %t249
  %t251 = or i64 %t250, 4
  %t252 = call i64 @rt_root(i64 %t251)
  store i64 %t252, ptr @"emit.base:%ht-identity?"
  ret i64 17
}

define i64 @"emit.base:__init_16"() {
entry:
  %t256 = call ptr @rt_alloc_words(i64 1)
  %t257 = ptrtoint ptr %t256 to i64
  store i64 ptrtoint (ptr @"emit.base:code:%ht-set-count!" to i64), ptr %t256
  %t258 = or i64 %t257, 4
  %t259 = call i64 @rt_root(i64 %t258)
  store i64 %t259, ptr @"emit.base:%ht-set-count!"
  ret i64 17
}

define i64 @"emit.base:__init_17"() {
entry:
  %t263 = call ptr @rt_alloc_words(i64 1)
  %t264 = ptrtoint ptr %t263 to i64
  store i64 ptrtoint (ptr @"emit.base:code:%ht-set-buckets!" to i64), ptr %t263
  %t265 = or i64 %t264, 4
  %t266 = call i64 @rt_root(i64 %t265)
  store i64 %t266, ptr @"emit.base:%ht-set-buckets!"
  ret i64 17
}

define i64 @"emit.base:__init_18"() {
entry:
  %t277 = call ptr @rt_alloc_words(i64 1)
  %t278 = ptrtoint ptr %t277 to i64
  store i64 ptrtoint (ptr @"emit.base:code:%ht-hash" to i64), ptr %t277
  %t279 = or i64 %t278, 4
  %t280 = call i64 @rt_root(i64 %t279)
  store i64 %t280, ptr @"emit.base:%ht-hash"
  ret i64 17
}

define i64 @"emit.base:__init_19"() {
entry:
  %t291 = call ptr @rt_alloc_words(i64 1)
  %t292 = ptrtoint ptr %t291 to i64
  store i64 ptrtoint (ptr @"emit.base:code:%ht-key=?" to i64), ptr %t291
  %t293 = or i64 %t292, 4
  %t294 = call i64 @rt_root(i64 %t293)
  store i64 %t294, ptr @"emit.base:%ht-key=?"
  ret i64 17
}

define i64 @"emit.base:__init_20"() {
entry:
  %t303 = call ptr @rt_alloc_words(i64 1)
  %t304 = ptrtoint ptr %t303 to i64
  store i64 ptrtoint (ptr @"emit.base:code:%ht-index" to i64), ptr %t303
  %t305 = or i64 %t304, 4
  %t306 = call i64 @rt_root(i64 %t305)
  store i64 %t306, ptr @"emit.base:%ht-index"
  ret i64 17
}

define i64 @"emit.base:__init_21"() {
entry:
  %t327 = call ptr @rt_alloc_words(i64 1)
  %t328 = ptrtoint ptr %t327 to i64
  store i64 ptrtoint (ptr @"emit.base:code:%ht-assoc" to i64), ptr %t327
  %t329 = or i64 %t328, 4
  %t330 = call i64 @rt_root(i64 %t329)
  store i64 %t330, ptr @"emit.base:%ht-assoc"
  ret i64 17
}

define i64 @"emit.base:__init_22"() {
entry:
  %t353 = call ptr @rt_alloc_words(i64 1)
  %t354 = ptrtoint ptr %t353 to i64
  store i64 ptrtoint (ptr @"emit.base:code:%ht-remove" to i64), ptr %t353
  %t355 = or i64 %t354, 4
  %t356 = call i64 @rt_root(i64 %t355)
  store i64 %t356, ptr @"emit.base:%ht-remove"
  ret i64 17
}

define i64 @"emit.base:__init_23"() {
entry:
  %t380 = call ptr @rt_alloc_words(i64 1)
  %t381 = ptrtoint ptr %t380 to i64
  store i64 ptrtoint (ptr @"emit.base:code:hash-table-ref/default" to i64), ptr %t380
  %t382 = or i64 %t381, 4
  %t383 = call i64 @rt_root(i64 %t382)
  store i64 %t383, ptr @"emit.base:hash-table-ref/default"
  ret i64 17
}

define i64 @"emit.base:__init_24"() {
entry:
  %t406 = call ptr @rt_alloc_words(i64 1)
  %t407 = ptrtoint ptr %t406 to i64
  store i64 ptrtoint (ptr @"emit.base:code:hash-table-contains?" to i64), ptr %t406
  %t408 = or i64 %t407, 4
  %t409 = call i64 @rt_root(i64 %t408)
  store i64 %t409, ptr @"emit.base:hash-table-contains?"
  ret i64 17
}

define i64 @"emit.base:__init_25"() {
entry:
  %t436 = call ptr @rt_alloc_words(i64 1)
  %t437 = ptrtoint ptr %t436 to i64
  store i64 ptrtoint (ptr @"emit.base:code:hash-table-ref" to i64), ptr %t436
  %t438 = or i64 %t437, 4
  %t439 = call i64 @rt_root(i64 %t438)
  store i64 %t439, ptr @"emit.base:hash-table-ref"
  ret i64 17
}

define i64 @"emit.base:__init_26"() {
entry:
  %t523 = call ptr @rt_alloc_words(i64 1)
  %t524 = ptrtoint ptr %t523 to i64
  store i64 ptrtoint (ptr @"emit.base:code:hash-table-set!" to i64), ptr %t523
  %t525 = or i64 %t524, 4
  %t526 = call i64 @rt_root(i64 %t525)
  store i64 %t526, ptr @"emit.base:hash-table-set!"
  ret i64 17
}

define i64 @"emit.base:__init_27"() {
entry:
  %t576 = call ptr @rt_alloc_words(i64 1)
  %t577 = ptrtoint ptr %t576 to i64
  store i64 ptrtoint (ptr @"emit.base:code:hash-table-delete!" to i64), ptr %t576
  %t578 = or i64 %t577, 4
  %t579 = call i64 @rt_root(i64 %t578)
  store i64 %t579, ptr @"emit.base:hash-table-delete!"
  ret i64 17
}

define i64 @"emit.base:__init_28"() {
entry:
  %t693 = call ptr @rt_alloc_words(i64 1)
  %t694 = ptrtoint ptr %t693 to i64
  store i64 ptrtoint (ptr @"emit.base:code:%ht-grow!" to i64), ptr %t693
  %t695 = or i64 %t694, 4
  %t696 = call i64 @rt_root(i64 %t695)
  store i64 %t696, ptr @"emit.base:%ht-grow!"
  ret i64 17
}

define i64 @"emit.base:__init_29"() {
entry:
  %t704 = call ptr @rt_alloc_words(i64 1)
  %t705 = ptrtoint ptr %t704 to i64
  store i64 ptrtoint (ptr @"emit.base:code:hash-table-size" to i64), ptr %t704
  %t706 = or i64 %t705, 4
  %t707 = call i64 @rt_root(i64 %t706)
  store i64 %t707, ptr @"emit.base:hash-table-size"
  ret i64 17
}

define i64 @"emit.base:__init_30"() {
entry:
  %t724 = call ptr @rt_alloc_words(i64 1)
  %t725 = ptrtoint ptr %t724 to i64
  store i64 ptrtoint (ptr @"emit.base:code:%ht-fold-buckets" to i64), ptr %t724
  %t726 = or i64 %t725, 4
  %t727 = call i64 @rt_root(i64 %t726)
  store i64 %t727, ptr @"emit.base:%ht-fold-buckets"
  ret i64 17
}

define i64 @"emit.base:__init_31"() {
entry:
  %t775 = call ptr @rt_alloc_words(i64 1)
  %t776 = ptrtoint ptr %t775 to i64
  store i64 ptrtoint (ptr @"emit.base:code:hash-table->alist" to i64), ptr %t775
  %t777 = or i64 %t776, 4
  %t778 = call i64 @rt_root(i64 %t777)
  store i64 %t778, ptr @"emit.base:hash-table->alist"
  ret i64 17
}

define i64 @"emit.base:__init_32"() {
entry:
  %t793 = call ptr @rt_alloc_words(i64 1)
  %t794 = ptrtoint ptr %t793 to i64
  store i64 ptrtoint (ptr @"emit.base:code:hash-table-keys" to i64), ptr %t793
  %t795 = or i64 %t794, 4
  %t796 = call i64 @rt_root(i64 %t795)
  store i64 %t796, ptr @"emit.base:hash-table-keys"
  ret i64 17
}

define i64 @"emit.base:__init_33"() {
entry:
  %t811 = call ptr @rt_alloc_words(i64 1)
  %t812 = ptrtoint ptr %t811 to i64
  store i64 ptrtoint (ptr @"emit.base:code:hash-table-values" to i64), ptr %t811
  %t813 = or i64 %t812, 4
  %t814 = call i64 @rt_root(i64 %t813)
  store i64 %t814, ptr @"emit.base:hash-table-values"
  ret i64 17
}

define i64 @"emit.base:__init_34"() {
entry:
  %t1124 = call ptr @rt_alloc_words(i64 1)
  %t1125 = ptrtoint ptr %t1124 to i64
  store i64 ptrtoint (ptr @"emit.base:code:rd-report" to i64), ptr %t1124
  %t1126 = or i64 %t1125, 4
  %t1127 = call i64 @rt_root(i64 %t1126)
  store i64 %t1127, ptr @"emit.base:rd-report"
  ret i64 17
}

define i64 @"emit.base:__init_35"() {
entry:
  %t1149 = call ptr @rt_alloc_words(i64 1)
  %t1150 = ptrtoint ptr %t1149 to i64
  store i64 ptrtoint (ptr @"emit.base:code:read-from-string" to i64), ptr %t1149
  %t1151 = or i64 %t1150, 4
  %t1152 = call i64 @rt_root(i64 %t1151)
  store i64 %t1152, ptr @"emit.base:read-from-string"
  ret i64 17
}

define i64 @"emit.base:__init_36"() {
entry:
  %t1160 = call ptr @rt_alloc_words(i64 1)
  %t1161 = ptrtoint ptr %t1160 to i64
  store i64 ptrtoint (ptr @"emit.base:code:read-all-from-string" to i64), ptr %t1160
  %t1162 = or i64 %t1161, 4
  %t1163 = call i64 @rt_root(i64 %t1162)
  store i64 %t1163, ptr @"emit.base:read-all-from-string"
  ret i64 17
}

define i64 @"emit.base:__init_37"() {
entry:
  %t1171 = call ptr @rt_alloc_words(i64 1)
  %t1172 = ptrtoint ptr %t1171 to i64
  store i64 ptrtoint (ptr @"emit.base:code:read-all-from-string-ci" to i64), ptr %t1171
  %t1173 = or i64 %t1172, 4
  %t1174 = call i64 @rt_root(i64 %t1173)
  store i64 %t1174, ptr @"emit.base:read-all-from-string-ci"
  ret i64 17
}

define i64 @"emit.base:__init_38"() {
entry:
  %t1182 = call ptr @rt_alloc_words(i64 1)
  %t1183 = ptrtoint ptr %t1182 to i64
  store i64 ptrtoint (ptr @"emit.base:code:read-all-from-source" to i64), ptr %t1182
  %t1184 = or i64 %t1183, 4
  %t1185 = call i64 @rt_root(i64 %t1184)
  store i64 %t1185, ptr @"emit.base:read-all-from-source"
  ret i64 17
}

define i64 @"emit.base:__init_39"() {
entry:
  %t1193 = call ptr @rt_alloc_words(i64 1)
  %t1194 = ptrtoint ptr %t1193 to i64
  store i64 ptrtoint (ptr @"emit.base:code:read-all-from-source-ci" to i64), ptr %t1193
  %t1195 = or i64 %t1194, 4
  %t1196 = call i64 @rt_root(i64 %t1195)
  store i64 %t1196, ptr @"emit.base:read-all-from-source-ci"
  ret i64 17
}

define i64 @"emit.base:__init_40"() {
entry:
  %t1308 = call ptr @rt_alloc_words(i64 1)
  %t1309 = ptrtoint ptr %t1308 to i64
  store i64 ptrtoint (ptr @"emit.base:code:rd-all" to i64), ptr %t1308
  %t1310 = or i64 %t1309, 4
  %t1311 = call i64 @rt_root(i64 %t1310)
  store i64 %t1311, ptr @"emit.base:rd-all"
  ret i64 17
}

define i64 @"emit.base:__init_41"() {
entry:
  %t1314 = call ptr @rt_alloc_words(i64 1)
  %t1315 = ptrtoint ptr %t1314 to i64
  store i64 ptrtoint (ptr @"emit.base:code:port-closed?" to i64), ptr %t1314
  %t1316 = or i64 %t1315, 4
  %t1317 = call i64 @rt_root(i64 %t1316)
  store i64 %t1317, ptr @"emit.base:port-closed?"
  ret i64 17
}

define i64 @"emit.base:__init"() {
entry:
  %f = load i64, ptr @"emit.base:__inited"
  %c = icmp ne i64 %f, 0
  br i1 %c, label %already, label %run
already:
  ret i64 2
run:
  store i64 8, ptr @"emit.base:__inited"
  call i64 @"emit.base:__init_1"()
  call i64 @"emit.base:__init_2"()
  call i64 @"emit.base:__init_3"()
  call i64 @"emit.base:__init_4"()
  call i64 @"emit.base:__init_5"()
  call i64 @"emit.base:__init_6"()
  call i64 @"emit.base:__init_7"()
  call i64 @"emit.base:__init_8"()
  call i64 @"emit.base:__init_9"()
  call i64 @"emit.base:__init_10"()
  call i64 @"emit.base:__init_11"()
  call i64 @"emit.base:__init_12"()
  call i64 @"emit.base:__init_13"()
  call i64 @"emit.base:__init_14"()
  call i64 @"emit.base:__init_15"()
  call i64 @"emit.base:__init_16"()
  call i64 @"emit.base:__init_17"()
  call i64 @"emit.base:__init_18"()
  call i64 @"emit.base:__init_19"()
  call i64 @"emit.base:__init_20"()
  call i64 @"emit.base:__init_21"()
  call i64 @"emit.base:__init_22"()
  call i64 @"emit.base:__init_23"()
  call i64 @"emit.base:__init_24"()
  call i64 @"emit.base:__init_25"()
  call i64 @"emit.base:__init_26"()
  call i64 @"emit.base:__init_27"()
  call i64 @"emit.base:__init_28"()
  call i64 @"emit.base:__init_29"()
  call i64 @"emit.base:__init_30"()
  call i64 @"emit.base:__init_31"()
  call i64 @"emit.base:__init_32"()
  call i64 @"emit.base:__init_33"()
  call i64 @"emit.base:__init_34"()
  call i64 @"emit.base:__init_35"()
  call i64 @"emit.base:__init_36"()
  call i64 @"emit.base:__init_37"()
  call i64 @"emit.base:__init_38"()
  call i64 @"emit.base:__init_39"()
  call i64 @"emit.base:__init_40"()
  call i64 @"emit.base:__init_41"()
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

