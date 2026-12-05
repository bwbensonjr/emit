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
declare i64 @rt_get_environment_variable(i64)
declare i64 @rt_get_environment_variables()
declare i64 @rt_current_jiffy()
declare i64 @rt_current_second()
declare i64 @rt_process_exit(i64)
declare i64 @rt_process_emergency_exit(i64)
declare i64 @rt_list_length(i64)
declare i64 @rt_build_rest(i64, i64, i64, ptr, ptr)
declare ptr @rt_apply_argv(i64, ptr, i64, i64)
declare void @rt_arity_error(i64, i64)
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

@.flo.lit.0 = private unnamed_addr constant [4 x i8] c"1.0\00"
@.str.lit.1 = private unnamed_addr constant [26 x i8] c"numerator: not an integer\00"
@.flo.lit.2 = private unnamed_addr constant [4 x i8] c"1.0\00"
@.str.lit.3 = private unnamed_addr constant [28 x i8] c"denominator: not an integer\00"
@.str.lit.4 = private unnamed_addr constant [1 x i8] c"\00"
@.str.sym.5 = private unnamed_addr constant [13 x i8] c"string->list\00"
@.str.lit.6 = private unnamed_addr constant [2 x i8] c"0\00"
@.str.lit.7 = private unnamed_addr constant [55 x i8] c"number->string: radix must be 10 for an inexact number\00"
@.str.lit.8 = private unnamed_addr constant [34 x i8] c"number->string: unsupported radix\00"
@.str.lit.9 = private unnamed_addr constant [2 x i8] c"0\00"
@.str.lit.10 = private unnamed_addr constant [55 x i8] c"number->string: radix must be 10 for an inexact number\00"
@.str.lit.11 = private unnamed_addr constant [34 x i8] c"number->string: unsupported radix\00"
@.str.lit.12 = private unnamed_addr constant [34 x i8] c"string->number: unsupported radix\00"
@.str.lit.13 = private unnamed_addr constant [34 x i8] c"string->number: unsupported radix\00"
@.str.lit.14 = private unnamed_addr constant [3 x i8] c": \00"
@.str.sym.15 = private unnamed_addr constant [6 x i8] c"error\00"
@.str.sym.16 = private unnamed_addr constant [5 x i8] c"read\00"
@.str.sym.17 = private unnamed_addr constant [8 x i8] c"call/cc\00"
@.str.lit.18 = private unnamed_addr constant [40 x i8] c"continuation invoked outside its extent\00"
@.str.lit.19 = private unnamed_addr constant [40 x i8] c"continuation invoked outside its extent\00"
@.str.lit.20 = private unnamed_addr constant [44 x i8] c"handler returned from non-continuable raise\00"
@.str.sym.21 = private unnamed_addr constant [5 x i8] c"r7rs\00"
@.str.sym.22 = private unnamed_addr constant [5 x i8] c"emit\00"
@.str.sym.23 = private unnamed_addr constant [11 x i8] c"ieee-float\00"
@.str.sym.24 = private unnamed_addr constant [7 x i8] c"srfi-0\00"
@.str.sym.25 = private unnamed_addr constant [7 x i8] c"srfi-6\00"
@.str.sym.26 = private unnamed_addr constant [7 x i8] c"srfi-9\00"
@.str.sym.27 = private unnamed_addr constant [8 x i8] c"srfi-16\00"
@.str.sym.28 = private unnamed_addr constant [8 x i8] c"srfi-23\00"
@.str.sym.29 = private unnamed_addr constant [8 x i8] c"srfi-30\00"
@.str.sym.30 = private unnamed_addr constant [8 x i8] c"srfi-39\00"
@.str.sym.31 = private unnamed_addr constant [8 x i8] c"srfi-62\00"
@.str.sym.32 = private unnamed_addr constant [8 x i8] c"srfi-87\00"
@.str.sym.33 = private unnamed_addr constant [5 x i8] c"file\00"
@.str.lit.34 = private unnamed_addr constant [20 x i8] c"range out of bounds\00"
@.str.sym.35 = private unnamed_addr constant [13 x i8] c"vector->list\00"
@.str.sym.36 = private unnamed_addr constant [12 x i8] c"vector-copy\00"
@.str.sym.37 = private unnamed_addr constant [13 x i8] c"vector-fill!\00"
@.str.sym.38 = private unnamed_addr constant [13 x i8] c"vector-copy!\00"
@.str.sym.39 = private unnamed_addr constant [15 x i8] c"string->vector\00"
@.str.sym.40 = private unnamed_addr constant [15 x i8] c"vector->string\00"
@.str.lit.41 = private unnamed_addr constant [65 x i8] c"string-map: procedure returned a non-character, non-string value\00"
@.str.sym.42 = private unnamed_addr constant [13 x i8] c"string-fill!\00"
@.str.sym.43 = private unnamed_addr constant [13 x i8] c"string-copy!\00"
@.str.sym.44 = private unnamed_addr constant [16 x i8] c"bytevector-copy\00"
@.str.sym.45 = private unnamed_addr constant [17 x i8] c"bytevector-copy!\00"
@.str.lit.46 = private unnamed_addr constant [70 x i8] c"rationalize: no exact rational in range (Emit has no exact rationals)\00"
@.str.lit.47 = private unnamed_addr constant [70 x i8] c"rationalize: no exact rational in range (Emit has no exact rationals)\00"
@.str.lit.48 = private unnamed_addr constant [60 x i8] c"rationalize: no rational found within the denominator limit\00"
@.flo.lit.49 = private unnamed_addr constant [4 x i8] c"0.0\00"
@.flo.lit.50 = private unnamed_addr constant [4 x i8] c"0.0\00"
@.flo.lit.51 = private unnamed_addr constant [4 x i8] c"0.0\00"
@.str.lit.52 = private unnamed_addr constant [30 x i8] c"hash-table-ref: key not found\00"
@.str.sym.53 = private unnamed_addr constant [17 x i8] c"rd-block-comment\00"
@.str.lit.54 = private unnamed_addr constant [46 x i8] c"unterminated block comment #| opened at index\00"
@.str.sym.55 = private unnamed_addr constant [7 x i8] c"rd-bar\00"
@.str.lit.56 = private unnamed_addr constant [42 x i8] c"unterminated |identifier| opened at index\00"
@.str.sym.57 = private unnamed_addr constant [21 x i8] c"rd-unterminated-list\00"
@.str.lit.58 = private unnamed_addr constant [14 x i8] c"unterminated \00"
@.str.lit.59 = private unnamed_addr constant [7 x i8] c"list [\00"
@.str.lit.60 = private unnamed_addr constant [16 x i8] c"bytevector #u8(\00"
@.str.lit.61 = private unnamed_addr constant [10 x i8] c"vector #(\00"
@.str.lit.62 = private unnamed_addr constant [7 x i8] c"list (\00"
@.str.lit.63 = private unnamed_addr constant [17 x i8] c" opened at index\00"
@.str.sym.64 = private unnamed_addr constant [23 x i8] c"rd-unterminated-string\00"
@.str.lit.65 = private unnamed_addr constant [38 x i8] c"unterminated string \22 opened at index\00"
@.str.sym.66 = private unnamed_addr constant [13 x i8] c"rd-char-name\00"
@.str.lit.67 = private unnamed_addr constant [23 x i8] c"unknown character name\00"
@.str.sym.68 = private unnamed_addr constant [14 x i8] c"rd-hash-token\00"
@.str.lit.69 = private unnamed_addr constant [45 x i8] c"not a boolean; write #t, #true, #f or #false\00"
@.str.sym.70 = private unnamed_addr constant [19 x i8] c"rd-label-duplicate\00"
@.str.lit.71 = private unnamed_addr constant [22 x i8] c"duplicate datum label\00"
@.str.sym.72 = private unnamed_addr constant [20 x i8] c"rd-label-unresolved\00"
@.str.lit.73 = private unnamed_addr constant [48 x i8] c"datum label reference has no earlier definition\00"
@.str.sym.74 = private unnamed_addr constant [14 x i8] c"rd-label-self\00"
@.str.lit.75 = private unnamed_addr constant [56 x i8] c"datum label cannot be defined as only its own reference\00"
@.str.sym.76 = private unnamed_addr constant [9 x i8] c"rd-label\00"
@.str.lit.77 = private unnamed_addr constant [22 x i8] c"malformed datum label\00"
@.str.sym.78 = private unnamed_addr constant [7 x i8] c"rd-eof\00"
@.str.lit.79 = private unnamed_addr constant [50 x i8] c"end of input where a datum was expected, at index\00"
@.str.sym.80 = private unnamed_addr constant [14 x i8] c"rd-unexpected\00"
@.str.lit.81 = private unnamed_addr constant [24 x i8] c"no datum here, at index\00"
@.str.sym.82 = private unnamed_addr constant [12 x i8] c"rd-rational\00"
@.str.lit.83 = private unnamed_addr constant [57 x i8] c"rational literal syntax is not supported -- Emit has no \00"
@.str.lit.84 = private unnamed_addr constant [39 x i8] c"exact rationals; write 0.5, or (/ 1 2)\00"
@.str.lit.85 = private unnamed_addr constant [20 x i8] c"unrecognized syntax\00"
@.str.lit.86 = private unnamed_addr constant [18 x i8] c"not an input port\00"
@.str.lit.87 = private unnamed_addr constant [15 x i8] c"port is closed\00"
@.str.lit.88 = private unnamed_addr constant [19 x i8] c"too many arguments\00"
@.str.lit.89 = private unnamed_addr constant [19 x i8] c"not an output port\00"
@.str.lit.90 = private unnamed_addr constant [15 x i8] c"port is closed\00"
@.str.sym.91 = private unnamed_addr constant [10 x i8] c"read-char\00"
@.str.sym.92 = private unnamed_addr constant [10 x i8] c"peek-char\00"
@.str.sym.93 = private unnamed_addr constant [10 x i8] c"read-line\00"
@.str.sym.94 = private unnamed_addr constant [12 x i8] c"read-string\00"
@.str.sym.95 = private unnamed_addr constant [19 x i8] c"open-output-string\00"
@.str.lit.96 = private unnamed_addr constant [34 x i8] c"cannot open an output string port\00"
@.str.sym.97 = private unnamed_addr constant [18 x i8] c"get-output-string\00"
@.str.lit.98 = private unnamed_addr constant [19 x i8] c"not an output port\00"
@.str.lit.99 = private unnamed_addr constant [18 x i8] c"not a string port\00"
@.str.sym.100 = private unnamed_addr constant [18 x i8] c"flush-output-port\00"
@.str.sym.101 = private unnamed_addr constant [11 x i8] c"close-port\00"
@.str.lit.102 = private unnamed_addr constant [11 x i8] c"not a port\00"
@.str.sym.103 = private unnamed_addr constant [17 x i8] c"close-input-port\00"
@.str.lit.104 = private unnamed_addr constant [18 x i8] c"not an input port\00"
@.str.sym.105 = private unnamed_addr constant [18 x i8] c"close-output-port\00"
@.str.lit.106 = private unnamed_addr constant [19 x i8] c"not an output port\00"
@"emit.internal:rd-number" = external global i64
@"emit.internal:rd-fail-pos" = external global i64
@"emit.internal:rd-token-at" = external global i64
@"emit.internal:rd-state" = external global i64
@"emit.internal:rd-finish" = external global i64
@"emit.internal:rd-datum" = external global i64
@"emit.internal:rd-skip-ws" = external global i64
@"emit.internal:rd-fail?" = external global i64
@"emit.internal:rd-state-child" = external global i64
@"emit.internal:%port-rtd" = external global i64
@"emit.internal:%make-port" = external global i64
@"emit.internal:%port-buf" = external global i64
declare fastcc i64 @"emit.internal:code:rd-number"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:rd-fail-pos"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:rd-token-at"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:rd-state"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:rd-finish"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:rd-datum"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:rd-skip-ws"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:rd-fail?"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:rd-state-child"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:%port-rtd"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:%make-port"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:%port-buf"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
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
@"scheme.base:fold-left" = global i64 0
@"scheme.base:%for-each1" = global i64 0
@"scheme.base:%for-eachn" = global i64 0
@"scheme.base:for-each" = global i64 0
@"scheme.base:andmap" = global i64 0
@"scheme.base:memp" = global i64 0
@"scheme.base:list?" = global i64 0
@"scheme.base:zero?" = global i64 0
@"scheme.base:list-tail" = global i64 0
@"scheme.base:list-ref" = global i64 0
@"scheme.base:list-set!" = global i64 0
@"scheme.base:list-head" = global i64 0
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
@"scheme.base:void" = global i64 0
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
@"scheme.base:*winds*" = global i64 0
@"scheme.base:*handlers*" = global i64 0
@"scheme.base:%unwind-to" = global i64 0
@"scheme.base:unwind-all!" = global i64 0
@"scheme.base:dynamic-wind" = global i64 0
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
@"scheme.base:list->bytevector" = global i64 0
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
@"scheme.base:%ht-initial-buckets" = global i64 0
@"scheme.base:%ht-load-factor" = global i64 0
@"scheme.base:make-hash-table" = global i64 0
@"scheme.base:make-eq-hash-table" = global i64 0
@"scheme.base:hash-table?" = global i64 0
@"scheme.base:%ht-count" = global i64 0
@"scheme.base:%ht-buckets" = global i64 0
@"scheme.base:%ht-identity?" = global i64 0
@"scheme.base:%ht-set-count!" = global i64 0
@"scheme.base:%ht-set-buckets!" = global i64 0
@"scheme.base:%ht-hash" = global i64 0
@"scheme.base:%ht-key=?" = global i64 0
@"scheme.base:%ht-index" = global i64 0
@"scheme.base:%ht-assoc" = global i64 0
@"scheme.base:%ht-remove" = global i64 0
@"scheme.base:hash-table-ref/default" = global i64 0
@"scheme.base:hash-table-contains?" = global i64 0
@"scheme.base:hash-table-ref" = global i64 0
@"scheme.base:hash-table-set!" = global i64 0
@"scheme.base:hash-table-delete!" = global i64 0
@"scheme.base:%ht-grow!" = global i64 0
@"scheme.base:hash-table-size" = global i64 0
@"scheme.base:%ht-fold-buckets" = global i64 0
@"scheme.base:hash-table->alist" = global i64 0
@"scheme.base:hash-table-keys" = global i64 0
@"scheme.base:hash-table-values" = global i64 0
@"scheme.base:rd-report" = global i64 0
@"scheme.base:read-from-string" = global i64 0
@"scheme.base:read-all-from-string" = global i64 0
@"scheme.base:read-all-from-string-ci" = global i64 0
@"scheme.base:rd-all" = global i64 0
@"scheme.base:port?" = global i64 0
@"scheme.base:input-port?" = global i64 0
@"scheme.base:output-port?" = global i64 0
@"scheme.base:textual-port?" = global i64 0
@"scheme.base:port-closed?" = global i64 0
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
  call void @rt_arity_error(i64 0, i64 %argc)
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
  call void @rt_arity_error(i64 1, i64 %argc)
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
  call void @rt_arity_error(i64 1, i64 %argc)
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
  call void @rt_arity_error(i64 1, i64 %argc)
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
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok10:
  %t38 = call i64 @rt_cdr(i64 %a0)
  %t39 = call i64 @rt_cdr(i64 %t38)
  ret i64 %t39
}

define fastcc i64 @"scheme.base:code_247"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t44 = icmp eq i64 %argc, 2
  br i1 %t44, label %argok12, label %arityerr11
arityerr11:
  call void @rt_arity_error(i64 2, i64 %argc)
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
  %t56 = musttail call fastcc i64 @"scheme.base:code_247"(i64 %self, i64 2, i64 %t47, i64 %t55, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t56
}

define fastcc i64 @"scheme.base:code:length"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t57 = icmp eq i64 %argc, 1
  br i1 %t57, label %argok19, label %arityerr18
arityerr18:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok19:
  %t58 = call ptr @rt_alloc_words(i64 2)
  %t59 = ptrtoint ptr %t58 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_247" to i64), ptr %t58
  %t60 = or i64 %t59, 4
  %t61 = getelementptr i64, ptr %t58, i64 1
  store i64 %t60, ptr %t61
  %t62 = musttail call fastcc i64 @"scheme.base:code_247"(i64 %t60, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t62
}

define fastcc i64 @"scheme.base:code_254"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t67 = icmp eq i64 %argc, 2
  br i1 %t67, label %argok21, label %arityerr20
arityerr20:
  call void @rt_arity_error(i64 2, i64 %argc)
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
  %t73 = musttail call fastcc i64 @"scheme.base:code_254"(i64 %self, i64 2, i64 %t70, i64 %t72, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t73
}

define fastcc i64 @"scheme.base:code:reverse"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t74 = icmp eq i64 %argc, 1
  br i1 %t74, label %argok25, label %arityerr24
arityerr24:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok25:
  %t75 = call ptr @rt_alloc_words(i64 2)
  %t76 = ptrtoint ptr %t75 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_254" to i64), ptr %t75
  %t77 = or i64 %t76, 4
  %t78 = getelementptr i64, ptr %t75, i64 1
  store i64 %t77, ptr %t78
  %t79 = musttail call fastcc i64 @"scheme.base:code_254"(i64 %t77, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t79
}

define fastcc i64 @"scheme.base:code_264"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t84 = icmp eq i64 %argc, 2
  br i1 %t84, label %argok27, label %arityerr26
arityerr26:
  call void @rt_arity_error(i64 2, i64 %argc)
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
  %t99 = musttail call fastcc i64 @"scheme.base:code_264"(i64 %self, i64 2, i64 %t96, i64 %t98, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t99
}

define fastcc i64 @"scheme.base:code:%append2"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t100 = icmp eq i64 %argc, 2
  br i1 %t100, label %argok31, label %arityerr30
arityerr30:
  call void @rt_arity_error(i64 2, i64 %argc)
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
  store i64 ptrtoint (ptr @"scheme.base:code_264" to i64), ptr %t105
  %t107 = or i64 %t106, 4
  %t108 = getelementptr i64, ptr %t105, i64 1
  store i64 %t104, ptr %t108
  %t109 = getelementptr i64, ptr %t105, i64 2
  store i64 %a1, ptr %t109
  %t110 = getelementptr i64, ptr %t105, i64 3
  store i64 %t107, ptr %t110
  %t111 = call i64 @rt_cdr(i64 %a0)
  %t112 = musttail call fastcc i64 @"scheme.base:code_264"(i64 %t107, i64 2, i64 %t104, i64 %t111, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t112
}

define fastcc i64 @"scheme.base:code_272"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t117 = icmp eq i64 %argc, 2
  br i1 %t117, label %argok35, label %arityerr34
arityerr34:
  call void @rt_arity_error(i64 2, i64 %argc)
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
  %t128 = musttail call fastcc i64 @"scheme.base:code_272"(i64 %self, i64 2, i64 %t126, i64 %t127, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t128
}

define fastcc i64 @"scheme.base:code:append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t129 = icmp sge i64 %argc, 0
  br i1 %t129, label %argok39, label %arityerr38
arityerr38:
  call void @rt_arity_error(i64 0, i64 %argc)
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
  store i64 ptrtoint (ptr @"scheme.base:code_272" to i64), ptr %t148
  %t150 = or i64 %t149, 4
  %t151 = getelementptr i64, ptr %t148, i64 1
  store i64 %t150, ptr %t151
  %t152 = call i64 @rt_car(i64 %t147)
  %t153 = call i64 @rt_cdr(i64 %t147)
  %t154 = musttail call fastcc i64 @"scheme.base:code_272"(i64 %t150, i64 2, i64 %t152, i64 %t153, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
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
  store i64 ptrtoint (ptr @"scheme.base:code_272" to i64), ptr %t163
  %t165 = or i64 %t164, 4
  %t166 = getelementptr i64, ptr %t163, i64 1
  store i64 %t165, ptr %t166
  %t167 = call i64 @rt_car(i64 %t162)
  %t168 = call i64 @rt_cdr(i64 %t162)
  %t169 = musttail call fastcc i64 @"scheme.base:code_272"(i64 %t165, i64 2, i64 %t167, i64 %t168, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t169
}

define fastcc i64 @"scheme.base:code:%map1"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t174 = icmp eq i64 %argc, 2
  br i1 %t174, label %argok45, label %arityerr44
arityerr44:
  call void @rt_arity_error(i64 2, i64 %argc)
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
  call void @rt_arity_error(i64 1, i64 %argc)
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

define fastcc i64 @"scheme.base:code_284"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t212 = icmp eq i64 %argc, 1
  br i1 %t212, label %argok55, label %arityerr54
arityerr54:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok55:
  %t213 = call i64 @rt_car(i64 %a0)
  ret i64 %t213
}

define fastcc i64 @"scheme.base:code_286"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t214 = icmp eq i64 %argc, 1
  br i1 %t214, label %argok57, label %arityerr56
arityerr56:
  call void @rt_arity_error(i64 1, i64 %argc)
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
  call void @rt_arity_error(i64 2, i64 %argc)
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
  store i64 ptrtoint (ptr @"scheme.base:code_284" to i64), ptr %t224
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
  store i64 ptrtoint (ptr @"scheme.base:code_286" to i64), ptr %t260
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
  call void @rt_arity_error(i64 2, i64 %argc)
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
  call void @rt_arity_error(i64 2, i64 %argc)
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
  call void @rt_arity_error(i64 2, i64 %argc)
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
  call void @rt_arity_error(i64 2, i64 %argc)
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
  call void @rt_arity_error(i64 2, i64 %argc)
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
  call void @rt_arity_error(i64 3, i64 %argc)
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
  call void @rt_arity_error(i64 2, i64 %argc)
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
  call void @rt_arity_error(i64 3, i64 %argc)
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

define fastcc i64 @"scheme.base:code:fold-left"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t540 = icmp eq i64 %argc, 3
  br i1 %t540, label %argok127, label %arityerr126
arityerr126:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok127:
  %t541 = call i64 @rt_null_p(i64 %a2)
  %t542 = icmp ne i64 %t541, 1
  br i1 %t542, label %then128, label %else129
then128:
  ret i64 %a1
else129:
  %t543 = call i64 @rt_car(i64 %a2)
  call void @rt_check_callable(i64 %a0)
  %t544 = and i64 %a0, -8
  %t545 = inttoptr i64 %t544 to ptr
  %t546 = load i64, ptr %t545
  %t547 = inttoptr i64 %t546 to ptr
  %t548 = call fastcc i64%t547(i64 %a0, i64 2, i64 %a1, i64 %t543, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t549 = call i64 @rt_cdr(i64 %a2)
  %t550 = load i64, ptr @"scheme.base:fold-left"
  call void @rt_check_callable(i64 %t550)
  %t551 = and i64 %t550, -8
  %t552 = inttoptr i64 %t551 to ptr
  %t553 = load i64, ptr %t552
  %t554 = inttoptr i64 %t553 to ptr
  %t555 = musttail call fastcc i64 %t554(i64 %t550, i64 3, i64 %a0, i64 %t548, i64 %t549, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t555
}

define fastcc i64 @"scheme.base:code:%for-each1"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t560 = icmp eq i64 %argc, 2
  br i1 %t560, label %argok131, label %arityerr130
arityerr130:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok131:
  %t561 = call i64 @rt_null_p(i64 %a1)
  %t562 = icmp ne i64 %t561, 1
  br i1 %t562, label %then132, label %else133
then132:
  %t563 = icmp ne i64 1, 1
  br i1 %t563, label %then134, label %else135
then134:
  ret i64 1
else135:
  ret i64 17
else133:
  %t564 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t565 = and i64 %a0, -8
  %t566 = inttoptr i64 %t565 to ptr
  %t567 = load i64, ptr %t566
  %t568 = inttoptr i64 %t567 to ptr
  %t569 = call fastcc i64%t568(i64 %a0, i64 1, i64 %t564, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t570 = call i64 @rt_cdr(i64 %a1)
  %t571 = load i64, ptr @"scheme.base:%for-each1"
  call void @rt_check_callable(i64 %t571)
  %t572 = and i64 %t571, -8
  %t573 = inttoptr i64 %t572 to ptr
  %t574 = load i64, ptr %t573
  %t575 = inttoptr i64 %t574 to ptr
  %t576 = musttail call fastcc i64 %t575(i64 %t571, i64 2, i64 %a0, i64 %t570, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t576
}

define fastcc i64 @"scheme.base:code_335"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t581 = icmp eq i64 %argc, 1
  br i1 %t581, label %argok137, label %arityerr136
arityerr136:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok137:
  %t582 = call i64 @rt_car(i64 %a0)
  ret i64 %t582
}

define fastcc i64 @"scheme.base:code_337"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t583 = icmp eq i64 %argc, 1
  br i1 %t583, label %argok139, label %arityerr138
arityerr138:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok139:
  %t584 = call i64 @rt_cdr(i64 %a0)
  ret i64 %t584
}

define fastcc i64 @"scheme.base:code:%for-eachn"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t585 = icmp eq i64 %argc, 2
  br i1 %t585, label %argok141, label %arityerr140
arityerr140:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok141:
  %t586 = load i64, ptr @"scheme.base:%any-null?"
  call void @rt_check_callable(i64 %t586)
  %t587 = and i64 %t586, -8
  %t588 = inttoptr i64 %t587 to ptr
  %t589 = load i64, ptr %t588
  %t590 = inttoptr i64 %t589 to ptr
  %t591 = call fastcc i64%t590(i64 %t586, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t592 = icmp ne i64 %t591, 1
  br i1 %t592, label %then142, label %else143
then142:
  %t593 = icmp ne i64 1, 1
  br i1 %t593, label %then144, label %else145
then144:
  ret i64 1
else145:
  ret i64 17
else143:
  %t594 = call ptr @rt_alloc_words(i64 1)
  %t595 = ptrtoint ptr %t594 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_335" to i64), ptr %t594
  %t596 = or i64 %t595, 4
  %t597 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t597)
  %t598 = and i64 %t597, -8
  %t599 = inttoptr i64 %t598 to ptr
  %t600 = load i64, ptr %t599
  %t601 = inttoptr i64 %t600 to ptr
  %t602 = call fastcc i64%t601(i64 %t597, i64 2, i64 %t596, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  call void @rt_check_callable(i64 %a0)
  %t603 = and i64 %a0, -8
  %t604 = inttoptr i64 %t603 to ptr
  %t605 = load i64, ptr %t604
  %t606 = inttoptr i64 %t605 to ptr
  %t607 = call i64 @rt_list_length(i64 %t602)
  %t608 = add i64 0, %t607
  %t609 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t602, i64 8)
  %t621 = getelementptr i64, ptr %t609, i64 0
  %t613 = load i64, ptr %t621
  %t622 = getelementptr i64, ptr %t609, i64 1
  %t614 = load i64, ptr %t622
  %t623 = getelementptr i64, ptr %t609, i64 2
  %t615 = load i64, ptr %t623
  %t624 = getelementptr i64, ptr %t609, i64 3
  %t616 = load i64, ptr %t624
  %t625 = getelementptr i64, ptr %t609, i64 4
  %t617 = load i64, ptr %t625
  %t626 = getelementptr i64, ptr %t609, i64 5
  %t618 = load i64, ptr %t626
  %t627 = getelementptr i64, ptr %t609, i64 6
  %t619 = load i64, ptr %t627
  %t628 = getelementptr i64, ptr %t609, i64 7
  %t620 = load i64, ptr %t628
  %t610 = icmp sgt i64 %t608, 8
  %t611 = getelementptr i64, ptr %t609, i64 8
  %t612 = select i1 %t610, ptr %t611, ptr null
  %t629 = call fastcc i64%t606(i64 %a0, i64 %t608, i64 %t613, i64 %t614, i64 %t615, i64 %t616, i64 %t617, i64 %t618, i64 %t619, i64 %t620, ptr %t612)
  %t630 = call ptr @rt_alloc_words(i64 1)
  %t631 = ptrtoint ptr %t630 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_337" to i64), ptr %t630
  %t632 = or i64 %t631, 4
  %t633 = load i64, ptr @"scheme.base:%map1"
  call void @rt_check_callable(i64 %t633)
  %t634 = and i64 %t633, -8
  %t635 = inttoptr i64 %t634 to ptr
  %t636 = load i64, ptr %t635
  %t637 = inttoptr i64 %t636 to ptr
  %t638 = call fastcc i64%t637(i64 %t633, i64 2, i64 %t632, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t639 = load i64, ptr @"scheme.base:%for-eachn"
  call void @rt_check_callable(i64 %t639)
  %t640 = and i64 %t639, -8
  %t641 = inttoptr i64 %t640 to ptr
  %t642 = load i64, ptr %t641
  %t643 = inttoptr i64 %t642 to ptr
  %t644 = musttail call fastcc i64 %t643(i64 %t639, i64 2, i64 %a0, i64 %t638, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t644
}

define fastcc i64 @"scheme.base:code:for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t649 = icmp sge i64 %argc, 2
  br i1 %t649, label %argok147, label %arityerr146
arityerr146:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok147:
  %t650 = call ptr @rt_alloc_words(i64 8)
  %t651 = getelementptr i64, ptr %t650, i64 0
  store i64 %a0, ptr %t651
  %t652 = getelementptr i64, ptr %t650, i64 1
  store i64 %a1, ptr %t652
  %t653 = getelementptr i64, ptr %t650, i64 2
  store i64 %a2, ptr %t653
  %t654 = getelementptr i64, ptr %t650, i64 3
  store i64 %a3, ptr %t654
  %t655 = getelementptr i64, ptr %t650, i64 4
  store i64 %a4, ptr %t655
  %t656 = getelementptr i64, ptr %t650, i64 5
  store i64 %a5, ptr %t656
  %t657 = getelementptr i64, ptr %t650, i64 6
  store i64 %a6, ptr %t657
  %t658 = getelementptr i64, ptr %t650, i64 7
  store i64 %a7, ptr %t658
  %t659 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t650, ptr %overflow)
  %t660 = call i64 @rt_null_p(i64 %t659)
  %t661 = icmp ne i64 %t660, 1
  br i1 %t661, label %then148, label %else149
then148:
  %t662 = load i64, ptr @"scheme.base:%for-each1"
  call void @rt_check_callable(i64 %t662)
  %t663 = and i64 %t662, -8
  %t664 = inttoptr i64 %t663 to ptr
  %t665 = load i64, ptr %t664
  %t666 = inttoptr i64 %t665 to ptr
  %t667 = musttail call fastcc i64 %t666(i64 %t662, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t667
else149:
  %t668 = call i64 @rt_cons(i64 %a1, i64 %t659)
  %t669 = load i64, ptr @"scheme.base:%for-eachn"
  call void @rt_check_callable(i64 %t669)
  %t670 = and i64 %t669, -8
  %t671 = inttoptr i64 %t670 to ptr
  %t672 = load i64, ptr %t671
  %t673 = inttoptr i64 %t672 to ptr
  %t674 = musttail call fastcc i64 %t673(i64 %t669, i64 2, i64 %a0, i64 %t668, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t674
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cfor-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t675 = call i64 @rt_null_p(i64 2)
  %t676 = icmp ne i64 %t675, 1
  br i1 %t676, label %then150, label %else151
then150:
  %t677 = load i64, ptr @"scheme.base:%for-each1"
  call void @rt_check_callable(i64 %t677)
  %t678 = and i64 %t677, -8
  %t679 = inttoptr i64 %t678 to ptr
  %t680 = load i64, ptr %t679
  %t681 = inttoptr i64 %t680 to ptr
  %t682 = musttail call fastcc i64 %t681(i64 %t677, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t682
else151:
  %t683 = call i64 @rt_cons(i64 %a1, i64 2)
  %t684 = load i64, ptr @"scheme.base:%for-eachn"
  call void @rt_check_callable(i64 %t684)
  %t685 = and i64 %t684, -8
  %t686 = inttoptr i64 %t685 to ptr
  %t687 = load i64, ptr %t686
  %t688 = inttoptr i64 %t687 to ptr
  %t689 = musttail call fastcc i64 %t688(i64 %t684, i64 2, i64 %a0, i64 %t683, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t689
}

define fastcc i64 @"scheme.base:code:andmap"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t694 = icmp eq i64 %argc, 2
  br i1 %t694, label %argok153, label %arityerr152
arityerr152:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok153:
  %t695 = call i64 @rt_null_p(i64 %a1)
  %t696 = icmp ne i64 %t695, 1
  br i1 %t696, label %then154, label %else155
then154:
  ret i64 257
else155:
  %t697 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t698 = and i64 %a0, -8
  %t699 = inttoptr i64 %t698 to ptr
  %t700 = load i64, ptr %t699
  %t701 = inttoptr i64 %t700 to ptr
  %t702 = call fastcc i64%t701(i64 %a0, i64 1, i64 %t697, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t703 = icmp ne i64 %t702, 1
  br i1 %t703, label %then156, label %else157
then156:
  %t704 = call i64 @rt_cdr(i64 %a1)
  %t705 = load i64, ptr @"scheme.base:andmap"
  call void @rt_check_callable(i64 %t705)
  %t706 = and i64 %t705, -8
  %t707 = inttoptr i64 %t706 to ptr
  %t708 = load i64, ptr %t707
  %t709 = inttoptr i64 %t708 to ptr
  %t710 = musttail call fastcc i64 %t709(i64 %t705, i64 2, i64 %a0, i64 %t704, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t710
else157:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:memp"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t715 = icmp eq i64 %argc, 2
  br i1 %t715, label %argok159, label %arityerr158
arityerr158:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok159:
  %t716 = call i64 @rt_null_p(i64 %a1)
  %t717 = icmp ne i64 %t716, 1
  br i1 %t717, label %then160, label %else161
then160:
  ret i64 1
else161:
  %t718 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t719 = and i64 %a0, -8
  %t720 = inttoptr i64 %t719 to ptr
  %t721 = load i64, ptr %t720
  %t722 = inttoptr i64 %t721 to ptr
  %t723 = call fastcc i64%t722(i64 %a0, i64 1, i64 %t718, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t724 = icmp ne i64 %t723, 1
  br i1 %t724, label %then162, label %else163
then162:
  ret i64 %a1
else163:
  %t725 = call i64 @rt_cdr(i64 %a1)
  %t726 = load i64, ptr @"scheme.base:memp"
  call void @rt_check_callable(i64 %t726)
  %t727 = and i64 %t726, -8
  %t728 = inttoptr i64 %t727 to ptr
  %t729 = load i64, ptr %t728
  %t730 = inttoptr i64 %t729 to ptr
  %t731 = musttail call fastcc i64 %t730(i64 %t726, i64 2, i64 %a0, i64 %t725, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t731
}

define fastcc i64 @"scheme.base:code_359"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t736 = icmp eq i64 %argc, 2
  br i1 %t736, label %argok165, label %arityerr164
arityerr164:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok165:
  %t737 = call i64 @rt_null_p(i64 %a1)
  %t738 = icmp ne i64 %t737, 1
  br i1 %t738, label %then166, label %else167
then166:
  ret i64 257
else167:
  %t739 = call i64 @rt_pair_p(i64 %a1)
  %t740 = call i64 @rt_not(i64 %t739)
  %t741 = icmp ne i64 %t740, 1
  br i1 %t741, label %then168, label %else169
then168:
  ret i64 1
else169:
  %t742 = call i64 @rt_cdr(i64 %a1)
  %t743 = call i64 @rt_null_p(i64 %t742)
  %t744 = icmp ne i64 %t743, 1
  br i1 %t744, label %then170, label %else171
then170:
  ret i64 257
else171:
  %t745 = call i64 @rt_pair_p(i64 %t742)
  %t746 = call i64 @rt_not(i64 %t745)
  %t747 = icmp ne i64 %t746, 1
  br i1 %t747, label %then172, label %else173
then172:
  ret i64 1
else173:
  %t748 = call i64 @rt_cdr(i64 %a0)
  %t749 = call i64 @rt_cdr(i64 %t742)
  %t750 = call i64 @rt_eq_p(i64 %t748, i64 %t749)
  %t751 = icmp ne i64 %t750, 1
  br i1 %t751, label %then174, label %else175
then174:
  ret i64 1
else175:
  %t752 = musttail call fastcc i64 @"scheme.base:code_359"(i64 %self, i64 2, i64 %t748, i64 %t749, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t752
}

define fastcc i64 @"scheme.base:code:list?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t753 = icmp eq i64 %argc, 1
  br i1 %t753, label %argok177, label %arityerr176
arityerr176:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok177:
  %t754 = call ptr @rt_alloc_words(i64 2)
  %t755 = ptrtoint ptr %t754 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_359" to i64), ptr %t754
  %t756 = or i64 %t755, 4
  %t757 = getelementptr i64, ptr %t754, i64 1
  store i64 %t756, ptr %t757
  %t758 = musttail call fastcc i64 @"scheme.base:code_359"(i64 %t756, i64 2, i64 %a0, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t758
}

define fastcc i64 @"scheme.base:code:zero?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t763 = icmp eq i64 %argc, 1
  br i1 %t763, label %argok179, label %arityerr178
arityerr178:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok179:
  %t764 = or i64 %a0, 0
  %t765 = and i64 %t764, 7
  %t766 = icmp eq i64 %t765, 0
  br i1 %t766, label %fixfast180, label %fixslow181
fixfast180:
  %t767 = icmp eq i64 %a0, 0
  %t768 = select i1 %t767, i64 257, i64 1
  br label %fixmerge182
fixslow181:
  %t769 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge182
fixmerge182:
  %t770 = phi i64 [ %t768, %fixfast180 ], [ %t769, %fixslow181 ]
  ret i64 %t770
}

define fastcc i64 @"scheme.base:code:list-tail"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t775 = icmp eq i64 %argc, 2
  br i1 %t775, label %argok184, label %arityerr183
arityerr183:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok184:
  %t776 = load i64, ptr @"scheme.base:zero?"
  call void @rt_check_callable(i64 %t776)
  %t777 = and i64 %t776, -8
  %t778 = inttoptr i64 %t777 to ptr
  %t779 = load i64, ptr %t778
  %t780 = inttoptr i64 %t779 to ptr
  %t781 = call fastcc i64%t780(i64 %t776, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t782 = icmp ne i64 %t781, 1
  br i1 %t782, label %then185, label %else186
then185:
  ret i64 %a0
else186:
  %t783 = call i64 @rt_cdr(i64 %a0)
  %t784 = or i64 %a1, 8
  %t785 = and i64 %t784, 7
  %t786 = icmp eq i64 %t785, 0
  br i1 %t786, label %fixfast187, label %fixslow188
fixfast187:
  %t787 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a1, i64 8)
  %t788 = extractvalue {i64, i1} %t787, 0
  %t789 = extractvalue {i64, i1} %t787, 1
  br i1 %t789, label %fixslow188, label %fixmerge189
fixslow188:
  %t790 = call i64 @rt_sub(i64 %a1, i64 8)
  br label %fixmerge189
fixmerge189:
  %t791 = phi i64 [ %t788, %fixfast187 ], [ %t790, %fixslow188 ]
  %t792 = load i64, ptr @"scheme.base:list-tail"
  call void @rt_check_callable(i64 %t792)
  %t793 = and i64 %t792, -8
  %t794 = inttoptr i64 %t793 to ptr
  %t795 = load i64, ptr %t794
  %t796 = inttoptr i64 %t795 to ptr
  %t797 = musttail call fastcc i64 %t796(i64 %t792, i64 2, i64 %t783, i64 %t791, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t797
}

define fastcc i64 @"scheme.base:code:list-ref"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t802 = icmp eq i64 %argc, 2
  br i1 %t802, label %argok191, label %arityerr190
arityerr190:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok191:
  %t803 = load i64, ptr @"scheme.base:list-tail"
  call void @rt_check_callable(i64 %t803)
  %t804 = and i64 %t803, -8
  %t805 = inttoptr i64 %t804 to ptr
  %t806 = load i64, ptr %t805
  %t807 = inttoptr i64 %t806 to ptr
  %t808 = call fastcc i64%t807(i64 %t803, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t809 = call i64 @rt_car(i64 %t808)
  ret i64 %t809
}

define fastcc i64 @"scheme.base:code:list-set!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t814 = icmp eq i64 %argc, 3
  br i1 %t814, label %argok193, label %arityerr192
arityerr192:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok193:
  %t815 = load i64, ptr @"scheme.base:list-tail"
  call void @rt_check_callable(i64 %t815)
  %t816 = and i64 %t815, -8
  %t817 = inttoptr i64 %t816 to ptr
  %t818 = load i64, ptr %t817
  %t819 = inttoptr i64 %t818 to ptr
  %t820 = call fastcc i64%t819(i64 %t815, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t821 = call i64 @rt_set_car(i64 %t820, i64 %a2)
  ret i64 %t821
}

define fastcc i64 @"scheme.base:code:list-head"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t826 = icmp eq i64 %argc, 2
  br i1 %t826, label %argok195, label %arityerr194
arityerr194:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok195:
  %t827 = load i64, ptr @"scheme.base:zero?"
  call void @rt_check_callable(i64 %t827)
  %t828 = and i64 %t827, -8
  %t829 = inttoptr i64 %t828 to ptr
  %t830 = load i64, ptr %t829
  %t831 = inttoptr i64 %t830 to ptr
  %t832 = call fastcc i64%t831(i64 %t827, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t833 = icmp ne i64 %t832, 1
  br i1 %t833, label %then196, label %else197
then196:
  ret i64 2
else197:
  %t834 = call i64 @rt_car(i64 %a0)
  %t835 = call i64 @rt_cdr(i64 %a0)
  %t836 = or i64 %a1, 8
  %t837 = and i64 %t836, 7
  %t838 = icmp eq i64 %t837, 0
  br i1 %t838, label %fixfast198, label %fixslow199
fixfast198:
  %t839 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a1, i64 8)
  %t840 = extractvalue {i64, i1} %t839, 0
  %t841 = extractvalue {i64, i1} %t839, 1
  br i1 %t841, label %fixslow199, label %fixmerge200
fixslow199:
  %t842 = call i64 @rt_sub(i64 %a1, i64 8)
  br label %fixmerge200
fixmerge200:
  %t843 = phi i64 [ %t840, %fixfast198 ], [ %t842, %fixslow199 ]
  %t844 = load i64, ptr @"scheme.base:list-head"
  call void @rt_check_callable(i64 %t844)
  %t845 = and i64 %t844, -8
  %t846 = inttoptr i64 %t845 to ptr
  %t847 = load i64, ptr %t846
  %t848 = inttoptr i64 %t847 to ptr
  %t849 = call fastcc i64%t848(i64 %t844, i64 2, i64 %t835, i64 %t843, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t850 = call i64 @rt_cons(i64 %t834, i64 %t849)
  ret i64 %t850
}

define fastcc i64 @"scheme.base:code_385"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t855 = icmp eq i64 %argc, 2
  br i1 %t855, label %argok202, label %arityerr201
arityerr201:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok202:
  %t856 = load i64, ptr @"scheme.base:zero?"
  call void @rt_check_callable(i64 %t856)
  %t857 = and i64 %t856, -8
  %t858 = inttoptr i64 %t857 to ptr
  %t859 = load i64, ptr %t858
  %t860 = inttoptr i64 %t859 to ptr
  %t861 = call fastcc i64%t860(i64 %t856, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t862 = icmp ne i64 %t861, 1
  br i1 %t862, label %then203, label %else204
then203:
  ret i64 %a1
else204:
  %t863 = or i64 %a0, 8
  %t864 = and i64 %t863, 7
  %t865 = icmp eq i64 %t864, 0
  br i1 %t865, label %fixfast205, label %fixslow206
fixfast205:
  %t866 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t867 = extractvalue {i64, i1} %t866, 0
  %t868 = extractvalue {i64, i1} %t866, 1
  br i1 %t868, label %fixslow206, label %fixmerge207
fixslow206:
  %t869 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge207
fixmerge207:
  %t870 = phi i64 [ %t867, %fixfast205 ], [ %t869, %fixslow206 ]
  %t871 = and i64 %self, -8
  %t872 = inttoptr i64 %t871 to ptr
  %t873 = getelementptr i64, ptr %t872, i64 2
  %t874 = load i64, ptr %t873
  %t875 = call i64 @rt_cons(i64 %t874, i64 %a1)
  %t876 = musttail call fastcc i64 @"scheme.base:code_385"(i64 %self, i64 2, i64 %t870, i64 %t875, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t876
}

define fastcc i64 @"scheme.base:code:make-list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t877 = icmp sge i64 %argc, 1
  br i1 %t877, label %argok209, label %arityerr208
arityerr208:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok209:
  %t878 = call ptr @rt_alloc_words(i64 8)
  %t879 = getelementptr i64, ptr %t878, i64 0
  store i64 %a0, ptr %t879
  %t880 = getelementptr i64, ptr %t878, i64 1
  store i64 %a1, ptr %t880
  %t881 = getelementptr i64, ptr %t878, i64 2
  store i64 %a2, ptr %t881
  %t882 = getelementptr i64, ptr %t878, i64 3
  store i64 %a3, ptr %t882
  %t883 = getelementptr i64, ptr %t878, i64 4
  store i64 %a4, ptr %t883
  %t884 = getelementptr i64, ptr %t878, i64 5
  store i64 %a5, ptr %t884
  %t885 = getelementptr i64, ptr %t878, i64 6
  store i64 %a6, ptr %t885
  %t886 = getelementptr i64, ptr %t878, i64 7
  store i64 %a7, ptr %t886
  %t887 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t878, ptr %overflow)
  %t888 = call i64 @rt_pair_p(i64 %t887)
  %t889 = icmp ne i64 %t888, 1
  br i1 %t889, label %then210, label %else211
then210:
  %t890 = call i64 @rt_car(i64 %t887)
  br label %merge212
else211:
  br label %merge212
merge212:
  %t891 = phi i64 [ %t890, %then210 ], [ 0, %else211 ]
  %t892 = call ptr @rt_alloc_words(i64 3)
  %t893 = ptrtoint ptr %t892 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_385" to i64), ptr %t892
  %t894 = or i64 %t893, 4
  %t895 = getelementptr i64, ptr %t892, i64 1
  store i64 %t894, ptr %t895
  %t896 = getelementptr i64, ptr %t892, i64 2
  store i64 %t891, ptr %t896
  %t897 = musttail call fastcc i64 @"scheme.base:code_385"(i64 %t894, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t897
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmake-list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t898 = call i64 @rt_pair_p(i64 2)
  %t899 = icmp ne i64 %t898, 1
  br i1 %t899, label %then213, label %else214
then213:
  %t900 = call i64 @rt_car(i64 2)
  br label %merge215
else214:
  br label %merge215
merge215:
  %t901 = phi i64 [ %t900, %then213 ], [ 0, %else214 ]
  %t902 = call ptr @rt_alloc_words(i64 3)
  %t903 = ptrtoint ptr %t902 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_385" to i64), ptr %t902
  %t904 = or i64 %t903, 4
  %t905 = getelementptr i64, ptr %t902, i64 1
  store i64 %t904, ptr %t905
  %t906 = getelementptr i64, ptr %t902, i64 2
  store i64 %t901, ptr %t906
  %t907 = musttail call fastcc i64 @"scheme.base:code_385"(i64 %t904, i64 2, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t907
}

define fastcc i64 @"scheme.base:code:%minmax-fold"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t912 = icmp eq i64 %argc, 4
  br i1 %t912, label %argok217, label %arityerr216
arityerr216:
  call void @rt_arity_error(i64 4, i64 %argc)
  unreachable
argok217:
  %t913 = call i64 @rt_null_p(i64 %a1)
  %t914 = icmp ne i64 %t913, 1
  br i1 %t914, label %then218, label %else219
then218:
  %t915 = icmp ne i64 %a3, 1
  br i1 %t915, label %then220, label %else221
then220:
  %t916 = call i64 @rt_exact_to_inexact(i64 %a2)
  ret i64 %t916
else221:
  ret i64 %a2
else219:
  %t917 = call i64 @rt_cdr(i64 %a1)
  %t918 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t919 = and i64 %a0, -8
  %t920 = inttoptr i64 %t919 to ptr
  %t921 = load i64, ptr %t920
  %t922 = inttoptr i64 %t921 to ptr
  %t923 = call fastcc i64%t922(i64 %a0, i64 2, i64 %a2, i64 %t918, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t924 = icmp ne i64 %a3, 1
  br i1 %t924, label %then222, label %else223
then222:
  br label %merge224
else223:
  %t925 = call i64 @rt_car(i64 %a1)
  %t926 = call i64 @rt_inexact_p(i64 %t925)
  br label %merge224
merge224:
  %t927 = phi i64 [ 257, %then222 ], [ %t926, %else223 ]
  %t928 = load i64, ptr @"scheme.base:%minmax-fold"
  call void @rt_check_callable(i64 %t928)
  %t929 = and i64 %t928, -8
  %t930 = inttoptr i64 %t929 to ptr
  %t931 = load i64, ptr %t930
  %t932 = inttoptr i64 %t931 to ptr
  %t933 = musttail call fastcc i64 %t932(i64 %t928, i64 4, i64 %a0, i64 %t917, i64 %t923, i64 %t927, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t933
}

define fastcc i64 @"scheme.base:code:%minmax"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t938 = icmp eq i64 %argc, 3
  br i1 %t938, label %argok226, label %arityerr225
arityerr225:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok226:
  %t939 = call i64 @rt_inexact_p(i64 %a1)
  %t940 = load i64, ptr @"scheme.base:%minmax-fold"
  call void @rt_check_callable(i64 %t940)
  %t941 = and i64 %t940, -8
  %t942 = inttoptr i64 %t941 to ptr
  %t943 = load i64, ptr %t942
  %t944 = inttoptr i64 %t943 to ptr
  %t945 = musttail call fastcc i64 %t944(i64 %t940, i64 4, i64 %a0, i64 %a2, i64 %a1, i64 %t939, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t945
}

define fastcc i64 @"scheme.base:code_403"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t950 = icmp eq i64 %argc, 2
  br i1 %t950, label %argok228, label %arityerr227
arityerr227:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok228:
  %t951 = or i64 %a0, %a1
  %t952 = and i64 %t951, 7
  %t953 = icmp eq i64 %t952, 0
  br i1 %t953, label %fixfast229, label %fixslow230
fixfast229:
  %t954 = icmp slt i64 %a0, %a1
  %t955 = select i1 %t954, i64 257, i64 1
  br label %fixmerge231
fixslow230:
  %t956 = call i64 @rt_lt(i64 %a0, i64 %a1)
  br label %fixmerge231
fixmerge231:
  %t957 = phi i64 [ %t955, %fixfast229 ], [ %t956, %fixslow230 ]
  %t958 = icmp ne i64 %t957, 1
  br i1 %t958, label %then232, label %else233
then232:
  ret i64 %a1
else233:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:max"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t959 = icmp sge i64 %argc, 1
  br i1 %t959, label %argok235, label %arityerr234
arityerr234:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok235:
  %t960 = call ptr @rt_alloc_words(i64 8)
  %t961 = getelementptr i64, ptr %t960, i64 0
  store i64 %a0, ptr %t961
  %t962 = getelementptr i64, ptr %t960, i64 1
  store i64 %a1, ptr %t962
  %t963 = getelementptr i64, ptr %t960, i64 2
  store i64 %a2, ptr %t963
  %t964 = getelementptr i64, ptr %t960, i64 3
  store i64 %a3, ptr %t964
  %t965 = getelementptr i64, ptr %t960, i64 4
  store i64 %a4, ptr %t965
  %t966 = getelementptr i64, ptr %t960, i64 5
  store i64 %a5, ptr %t966
  %t967 = getelementptr i64, ptr %t960, i64 6
  store i64 %a6, ptr %t967
  %t968 = getelementptr i64, ptr %t960, i64 7
  store i64 %a7, ptr %t968
  %t969 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t960, ptr %overflow)
  %t970 = call ptr @rt_alloc_words(i64 1)
  %t971 = ptrtoint ptr %t970 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_403" to i64), ptr %t970
  %t972 = or i64 %t971, 4
  %t973 = load i64, ptr @"scheme.base:%minmax"
  call void @rt_check_callable(i64 %t973)
  %t974 = and i64 %t973, -8
  %t975 = inttoptr i64 %t974 to ptr
  %t976 = load i64, ptr %t975
  %t977 = inttoptr i64 %t976 to ptr
  %t978 = musttail call fastcc i64 %t977(i64 %t973, i64 3, i64 %t972, i64 %a0, i64 %t969, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t978
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmax"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t979 = call ptr @rt_alloc_words(i64 1)
  %t980 = ptrtoint ptr %t979 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_403" to i64), ptr %t979
  %t981 = or i64 %t980, 4
  %t982 = load i64, ptr @"scheme.base:%minmax"
  call void @rt_check_callable(i64 %t982)
  %t983 = and i64 %t982, -8
  %t984 = inttoptr i64 %t983 to ptr
  %t985 = load i64, ptr %t984
  %t986 = inttoptr i64 %t985 to ptr
  %t987 = musttail call fastcc i64 %t986(i64 %t982, i64 3, i64 %t981, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t987
}

define fastcc i64 @"scheme.base:code_412"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t992 = icmp eq i64 %argc, 2
  br i1 %t992, label %argok237, label %arityerr236
arityerr236:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok237:
  %t993 = or i64 %a1, %a0
  %t994 = and i64 %t993, 7
  %t995 = icmp eq i64 %t994, 0
  br i1 %t995, label %fixfast238, label %fixslow239
fixfast238:
  %t996 = icmp slt i64 %a1, %a0
  %t997 = select i1 %t996, i64 257, i64 1
  br label %fixmerge240
fixslow239:
  %t998 = call i64 @rt_lt(i64 %a1, i64 %a0)
  br label %fixmerge240
fixmerge240:
  %t999 = phi i64 [ %t997, %fixfast238 ], [ %t998, %fixslow239 ]
  %t1000 = icmp ne i64 %t999, 1
  br i1 %t1000, label %then241, label %else242
then241:
  ret i64 %a1
else242:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:min"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1001 = icmp sge i64 %argc, 1
  br i1 %t1001, label %argok244, label %arityerr243
arityerr243:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok244:
  %t1002 = call ptr @rt_alloc_words(i64 8)
  %t1003 = getelementptr i64, ptr %t1002, i64 0
  store i64 %a0, ptr %t1003
  %t1004 = getelementptr i64, ptr %t1002, i64 1
  store i64 %a1, ptr %t1004
  %t1005 = getelementptr i64, ptr %t1002, i64 2
  store i64 %a2, ptr %t1005
  %t1006 = getelementptr i64, ptr %t1002, i64 3
  store i64 %a3, ptr %t1006
  %t1007 = getelementptr i64, ptr %t1002, i64 4
  store i64 %a4, ptr %t1007
  %t1008 = getelementptr i64, ptr %t1002, i64 5
  store i64 %a5, ptr %t1008
  %t1009 = getelementptr i64, ptr %t1002, i64 6
  store i64 %a6, ptr %t1009
  %t1010 = getelementptr i64, ptr %t1002, i64 7
  store i64 %a7, ptr %t1010
  %t1011 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t1002, ptr %overflow)
  %t1012 = call ptr @rt_alloc_words(i64 1)
  %t1013 = ptrtoint ptr %t1012 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_412" to i64), ptr %t1012
  %t1014 = or i64 %t1013, 4
  %t1015 = load i64, ptr @"scheme.base:%minmax"
  call void @rt_check_callable(i64 %t1015)
  %t1016 = and i64 %t1015, -8
  %t1017 = inttoptr i64 %t1016 to ptr
  %t1018 = load i64, ptr %t1017
  %t1019 = inttoptr i64 %t1018 to ptr
  %t1020 = musttail call fastcc i64 %t1019(i64 %t1015, i64 3, i64 %t1014, i64 %a0, i64 %t1011, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1020
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmin"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1021 = call ptr @rt_alloc_words(i64 1)
  %t1022 = ptrtoint ptr %t1021 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_412" to i64), ptr %t1021
  %t1023 = or i64 %t1022, 4
  %t1024 = load i64, ptr @"scheme.base:%minmax"
  call void @rt_check_callable(i64 %t1024)
  %t1025 = and i64 %t1024, -8
  %t1026 = inttoptr i64 %t1025 to ptr
  %t1027 = load i64, ptr %t1026
  %t1028 = inttoptr i64 %t1027 to ptr
  %t1029 = musttail call fastcc i64 %t1028(i64 %t1024, i64 3, i64 %t1023, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1029
}

define fastcc i64 @"scheme.base:code:complex?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1034 = icmp eq i64 %argc, 1
  br i1 %t1034, label %argok246, label %arityerr245
arityerr245:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok246:
  %t1035 = call i64 @rt_number_p(i64 %a0)
  ret i64 %t1035
}

define fastcc i64 @"scheme.base:code:exact-integer?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1040 = icmp eq i64 %argc, 1
  br i1 %t1040, label %argok248, label %arityerr247
arityerr247:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok248:
  %t1041 = call i64 @rt_exact_p(i64 %a0)
  %t1042 = icmp ne i64 %t1041, 1
  br i1 %t1042, label %then249, label %else250
then249:
  %t1043 = call i64 @rt_integer_p(i64 %a0)
  ret i64 %t1043
else250:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:rational?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1048 = icmp eq i64 %argc, 1
  br i1 %t1048, label %argok252, label %arityerr251
arityerr251:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok252:
  %t1049 = call i64 @rt_number_p(i64 %a0)
  %t1050 = icmp ne i64 %t1049, 1
  br i1 %t1050, label %then253, label %else254
then253:
  %t1051 = call i64 @rt_finite_p(i64 %a0)
  ret i64 %t1051
else254:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:positive?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1056 = icmp eq i64 %argc, 1
  br i1 %t1056, label %argok256, label %arityerr255
arityerr255:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok256:
  %t1057 = or i64 0, %a0
  %t1058 = and i64 %t1057, 7
  %t1059 = icmp eq i64 %t1058, 0
  br i1 %t1059, label %fixfast257, label %fixslow258
fixfast257:
  %t1060 = icmp slt i64 0, %a0
  %t1061 = select i1 %t1060, i64 257, i64 1
  br label %fixmerge259
fixslow258:
  %t1062 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge259
fixmerge259:
  %t1063 = phi i64 [ %t1061, %fixfast257 ], [ %t1062, %fixslow258 ]
  ret i64 %t1063
}

define fastcc i64 @"scheme.base:code:negative?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1068 = icmp eq i64 %argc, 1
  br i1 %t1068, label %argok261, label %arityerr260
arityerr260:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok261:
  %t1069 = or i64 %a0, 0
  %t1070 = and i64 %t1069, 7
  %t1071 = icmp eq i64 %t1070, 0
  br i1 %t1071, label %fixfast262, label %fixslow263
fixfast262:
  %t1072 = icmp slt i64 %a0, 0
  %t1073 = select i1 %t1072, i64 257, i64 1
  br label %fixmerge264
fixslow263:
  %t1074 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge264
fixmerge264:
  %t1075 = phi i64 [ %t1073, %fixfast262 ], [ %t1074, %fixslow263 ]
  ret i64 %t1075
}

define fastcc i64 @"scheme.base:code:even?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1080 = icmp eq i64 %argc, 1
  br i1 %t1080, label %argok266, label %arityerr265
arityerr265:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok266:
  %t1081 = call i64 @rt_remainder(i64 %a0, i64 16)
  %t1082 = or i64 0, %t1081
  %t1083 = and i64 %t1082, 7
  %t1084 = icmp eq i64 %t1083, 0
  br i1 %t1084, label %fixfast267, label %fixslow268
fixfast267:
  %t1085 = icmp eq i64 0, %t1081
  %t1086 = select i1 %t1085, i64 257, i64 1
  br label %fixmerge269
fixslow268:
  %t1087 = call i64 @rt_num_eq(i64 0, i64 %t1081)
  br label %fixmerge269
fixmerge269:
  %t1088 = phi i64 [ %t1086, %fixfast267 ], [ %t1087, %fixslow268 ]
  ret i64 %t1088
}

define fastcc i64 @"scheme.base:code:odd?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1093 = icmp eq i64 %argc, 1
  br i1 %t1093, label %argok271, label %arityerr270
arityerr270:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok271:
  %t1094 = call i64 @rt_remainder(i64 %a0, i64 16)
  %t1095 = or i64 0, %t1094
  %t1096 = and i64 %t1095, 7
  %t1097 = icmp eq i64 %t1096, 0
  br i1 %t1097, label %fixfast272, label %fixslow273
fixfast272:
  %t1098 = icmp eq i64 0, %t1094
  %t1099 = select i1 %t1098, i64 257, i64 1
  br label %fixmerge274
fixslow273:
  %t1100 = call i64 @rt_num_eq(i64 0, i64 %t1094)
  br label %fixmerge274
fixmerge274:
  %t1101 = phi i64 [ %t1099, %fixfast272 ], [ %t1100, %fixslow273 ]
  %t1102 = icmp ne i64 %t1101, 1
  br i1 %t1102, label %then275, label %else276
then275:
  ret i64 1
else276:
  ret i64 257
}

define fastcc i64 @"scheme.base:code:abs"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1107 = icmp eq i64 %argc, 1
  br i1 %t1107, label %argok278, label %arityerr277
arityerr277:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok278:
  %t1108 = or i64 %a0, 0
  %t1109 = and i64 %t1108, 7
  %t1110 = icmp eq i64 %t1109, 0
  br i1 %t1110, label %fixfast279, label %fixslow280
fixfast279:
  %t1111 = icmp slt i64 %a0, 0
  %t1112 = select i1 %t1111, i64 257, i64 1
  br label %fixmerge281
fixslow280:
  %t1113 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge281
fixmerge281:
  %t1114 = phi i64 [ %t1112, %fixfast279 ], [ %t1113, %fixslow280 ]
  %t1115 = icmp ne i64 %t1114, 1
  br i1 %t1115, label %then282, label %else283
then282:
  %t1116 = or i64 0, %a0
  %t1117 = and i64 %t1116, 7
  %t1118 = icmp eq i64 %t1117, 0
  br i1 %t1118, label %fixfast284, label %fixslow285
fixfast284:
  %t1119 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t1120 = extractvalue {i64, i1} %t1119, 0
  %t1121 = extractvalue {i64, i1} %t1119, 1
  br i1 %t1121, label %fixslow285, label %fixmerge286
fixslow285:
  %t1122 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge286
fixmerge286:
  %t1123 = phi i64 [ %t1120, %fixfast284 ], [ %t1122, %fixslow285 ]
  ret i64 %t1123
else283:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:square"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1128 = icmp eq i64 %argc, 1
  br i1 %t1128, label %argok288, label %arityerr287
arityerr287:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok288:
  %t1129 = or i64 %a0, %a0
  %t1130 = and i64 %t1129, 7
  %t1131 = icmp eq i64 %t1130, 0
  br i1 %t1131, label %fixfast289, label %fixslow290
fixfast289:
  %t1132 = ashr i64 %a0, 3
  %t1133 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1132, i64 %a0)
  %t1134 = extractvalue {i64, i1} %t1133, 0
  %t1135 = extractvalue {i64, i1} %t1133, 1
  br i1 %t1135, label %fixslow290, label %fixmerge291
fixslow290:
  %t1136 = call i64 @rt_mul(i64 %a0, i64 %a0)
  br label %fixmerge291
fixmerge291:
  %t1137 = phi i64 [ %t1134, %fixfast289 ], [ %t1136, %fixslow290 ]
  ret i64 %t1137
}

define fastcc i64 @"scheme.base:code:%gcd2"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1142 = icmp eq i64 %argc, 2
  br i1 %t1142, label %argok293, label %arityerr292
arityerr292:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok293:
  %t1143 = or i64 %a1, 0
  %t1144 = and i64 %t1143, 7
  %t1145 = icmp eq i64 %t1144, 0
  br i1 %t1145, label %fixfast294, label %fixslow295
fixfast294:
  %t1146 = icmp eq i64 %a1, 0
  %t1147 = select i1 %t1146, i64 257, i64 1
  br label %fixmerge296
fixslow295:
  %t1148 = call i64 @rt_num_eq(i64 %a1, i64 0)
  br label %fixmerge296
fixmerge296:
  %t1149 = phi i64 [ %t1147, %fixfast294 ], [ %t1148, %fixslow295 ]
  %t1150 = icmp ne i64 %t1149, 1
  br i1 %t1150, label %then297, label %else298
then297:
  ret i64 %a0
else298:
  %t1151 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  %t1152 = load i64, ptr @"scheme.base:%gcd2"
  call void @rt_check_callable(i64 %t1152)
  %t1153 = and i64 %t1152, -8
  %t1154 = inttoptr i64 %t1153 to ptr
  %t1155 = load i64, ptr %t1154
  %t1156 = inttoptr i64 %t1155 to ptr
  %t1157 = musttail call fastcc i64 %t1156(i64 %t1152, i64 2, i64 %a1, i64 %t1151, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1157
}

define fastcc i64 @"scheme.base:code:%gcd-fold"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1162 = icmp eq i64 %argc, 2
  br i1 %t1162, label %argok300, label %arityerr299
arityerr299:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok300:
  %t1163 = call i64 @rt_null_p(i64 %a0)
  %t1164 = icmp ne i64 %t1163, 1
  br i1 %t1164, label %then301, label %else302
then301:
  ret i64 %a1
else302:
  %t1165 = call i64 @rt_cdr(i64 %a0)
  %t1166 = call i64 @rt_car(i64 %a0)
  %t1167 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t1167)
  %t1168 = and i64 %t1167, -8
  %t1169 = inttoptr i64 %t1168 to ptr
  %t1170 = load i64, ptr %t1169
  %t1171 = inttoptr i64 %t1170 to ptr
  %t1172 = call fastcc i64%t1171(i64 %t1167, i64 1, i64 %t1166, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1173 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t1173)
  %t1174 = and i64 %t1173, -8
  %t1175 = inttoptr i64 %t1174 to ptr
  %t1176 = load i64, ptr %t1175
  %t1177 = inttoptr i64 %t1176 to ptr
  %t1178 = call fastcc i64%t1177(i64 %t1173, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1179 = load i64, ptr @"scheme.base:%gcd2"
  call void @rt_check_callable(i64 %t1179)
  %t1180 = and i64 %t1179, -8
  %t1181 = inttoptr i64 %t1180 to ptr
  %t1182 = load i64, ptr %t1181
  %t1183 = inttoptr i64 %t1182 to ptr
  %t1184 = call fastcc i64%t1183(i64 %t1179, i64 2, i64 %t1172, i64 %t1178, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1185 = load i64, ptr @"scheme.base:%gcd-fold"
  call void @rt_check_callable(i64 %t1185)
  %t1186 = and i64 %t1185, -8
  %t1187 = inttoptr i64 %t1186 to ptr
  %t1188 = load i64, ptr %t1187
  %t1189 = inttoptr i64 %t1188 to ptr
  %t1190 = musttail call fastcc i64 %t1189(i64 %t1185, i64 2, i64 %t1165, i64 %t1184, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1190
}

define fastcc i64 @"scheme.base:code:%lcm-fold"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1195 = icmp eq i64 %argc, 2
  br i1 %t1195, label %argok304, label %arityerr303
arityerr303:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok304:
  %t1196 = call i64 @rt_null_p(i64 %a0)
  %t1197 = icmp ne i64 %t1196, 1
  br i1 %t1197, label %then305, label %else306
then305:
  ret i64 %a1
else306:
  %t1198 = call i64 @rt_car(i64 %a0)
  %t1199 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t1199)
  %t1200 = and i64 %t1199, -8
  %t1201 = inttoptr i64 %t1200 to ptr
  %t1202 = load i64, ptr %t1201
  %t1203 = inttoptr i64 %t1202 to ptr
  %t1204 = call fastcc i64%t1203(i64 %t1199, i64 1, i64 %t1198, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1205 = or i64 %t1204, 0
  %t1206 = and i64 %t1205, 7
  %t1207 = icmp eq i64 %t1206, 0
  br i1 %t1207, label %fixfast307, label %fixslow308
fixfast307:
  %t1208 = icmp eq i64 %t1204, 0
  %t1209 = select i1 %t1208, i64 257, i64 1
  br label %fixmerge309
fixslow308:
  %t1210 = call i64 @rt_num_eq(i64 %t1204, i64 0)
  br label %fixmerge309
fixmerge309:
  %t1211 = phi i64 [ %t1209, %fixfast307 ], [ %t1210, %fixslow308 ]
  %t1212 = icmp ne i64 %t1211, 1
  br i1 %t1212, label %then310, label %else311
then310:
  ret i64 0
else311:
  %t1213 = call i64 @rt_cdr(i64 %a0)
  %t1214 = or i64 %a1, %t1204
  %t1215 = and i64 %t1214, 7
  %t1216 = icmp eq i64 %t1215, 0
  br i1 %t1216, label %fixfast312, label %fixslow313
fixfast312:
  %t1217 = ashr i64 %a1, 3
  %t1218 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1217, i64 %t1204)
  %t1219 = extractvalue {i64, i1} %t1218, 0
  %t1220 = extractvalue {i64, i1} %t1218, 1
  br i1 %t1220, label %fixslow313, label %fixmerge314
fixslow313:
  %t1221 = call i64 @rt_mul(i64 %a1, i64 %t1204)
  br label %fixmerge314
fixmerge314:
  %t1222 = phi i64 [ %t1219, %fixfast312 ], [ %t1221, %fixslow313 ]
  %t1223 = load i64, ptr @"scheme.base:%gcd2"
  call void @rt_check_callable(i64 %t1223)
  %t1224 = and i64 %t1223, -8
  %t1225 = inttoptr i64 %t1224 to ptr
  %t1226 = load i64, ptr %t1225
  %t1227 = inttoptr i64 %t1226 to ptr
  %t1228 = call fastcc i64%t1227(i64 %t1223, i64 2, i64 %a1, i64 %t1204, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1229 = call i64 @rt_quotient(i64 %t1222, i64 %t1228)
  %t1230 = load i64, ptr @"scheme.base:%lcm-fold"
  call void @rt_check_callable(i64 %t1230)
  %t1231 = and i64 %t1230, -8
  %t1232 = inttoptr i64 %t1231 to ptr
  %t1233 = load i64, ptr %t1232
  %t1234 = inttoptr i64 %t1233 to ptr
  %t1235 = musttail call fastcc i64 %t1234(i64 %t1230, i64 2, i64 %t1213, i64 %t1229, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1235
}

define fastcc i64 @"scheme.base:code:gcd"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1240 = icmp sge i64 %argc, 0
  br i1 %t1240, label %argok316, label %arityerr315
arityerr315:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok316:
  %t1241 = call ptr @rt_alloc_words(i64 8)
  %t1242 = getelementptr i64, ptr %t1241, i64 0
  store i64 %a0, ptr %t1242
  %t1243 = getelementptr i64, ptr %t1241, i64 1
  store i64 %a1, ptr %t1243
  %t1244 = getelementptr i64, ptr %t1241, i64 2
  store i64 %a2, ptr %t1244
  %t1245 = getelementptr i64, ptr %t1241, i64 3
  store i64 %a3, ptr %t1245
  %t1246 = getelementptr i64, ptr %t1241, i64 4
  store i64 %a4, ptr %t1246
  %t1247 = getelementptr i64, ptr %t1241, i64 5
  store i64 %a5, ptr %t1247
  %t1248 = getelementptr i64, ptr %t1241, i64 6
  store i64 %a6, ptr %t1248
  %t1249 = getelementptr i64, ptr %t1241, i64 7
  store i64 %a7, ptr %t1249
  %t1250 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t1241, ptr %overflow)
  %t1251 = load i64, ptr @"scheme.base:%gcd-fold"
  call void @rt_check_callable(i64 %t1251)
  %t1252 = and i64 %t1251, -8
  %t1253 = inttoptr i64 %t1252 to ptr
  %t1254 = load i64, ptr %t1253
  %t1255 = inttoptr i64 %t1254 to ptr
  %t1256 = musttail call fastcc i64 %t1255(i64 %t1251, i64 2, i64 %t1250, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1256
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cgcd"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1257 = load i64, ptr @"scheme.base:%gcd-fold"
  call void @rt_check_callable(i64 %t1257)
  %t1258 = and i64 %t1257, -8
  %t1259 = inttoptr i64 %t1258 to ptr
  %t1260 = load i64, ptr %t1259
  %t1261 = inttoptr i64 %t1260 to ptr
  %t1262 = musttail call fastcc i64 %t1261(i64 %t1257, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1262
}

define fastcc i64 @"scheme.base:code:lcm"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1267 = icmp sge i64 %argc, 0
  br i1 %t1267, label %argok318, label %arityerr317
arityerr317:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok318:
  %t1268 = call ptr @rt_alloc_words(i64 8)
  %t1269 = getelementptr i64, ptr %t1268, i64 0
  store i64 %a0, ptr %t1269
  %t1270 = getelementptr i64, ptr %t1268, i64 1
  store i64 %a1, ptr %t1270
  %t1271 = getelementptr i64, ptr %t1268, i64 2
  store i64 %a2, ptr %t1271
  %t1272 = getelementptr i64, ptr %t1268, i64 3
  store i64 %a3, ptr %t1272
  %t1273 = getelementptr i64, ptr %t1268, i64 4
  store i64 %a4, ptr %t1273
  %t1274 = getelementptr i64, ptr %t1268, i64 5
  store i64 %a5, ptr %t1274
  %t1275 = getelementptr i64, ptr %t1268, i64 6
  store i64 %a6, ptr %t1275
  %t1276 = getelementptr i64, ptr %t1268, i64 7
  store i64 %a7, ptr %t1276
  %t1277 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t1268, ptr %overflow)
  %t1278 = load i64, ptr @"scheme.base:%lcm-fold"
  call void @rt_check_callable(i64 %t1278)
  %t1279 = and i64 %t1278, -8
  %t1280 = inttoptr i64 %t1279 to ptr
  %t1281 = load i64, ptr %t1280
  %t1282 = inttoptr i64 %t1281 to ptr
  %t1283 = musttail call fastcc i64 %t1282(i64 %t1278, i64 2, i64 %t1277, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1283
}

define fastcc i64 @"min-entry:$scheme.base$ccode$clcm"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1284 = load i64, ptr @"scheme.base:%lcm-fold"
  call void @rt_check_callable(i64 %t1284)
  %t1285 = and i64 %t1284, -8
  %t1286 = inttoptr i64 %t1285 to ptr
  %t1287 = load i64, ptr %t1286
  %t1288 = inttoptr i64 %t1287 to ptr
  %t1289 = musttail call fastcc i64 %t1288(i64 %t1284, i64 2, i64 2, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1289
}

define fastcc i64 @"scheme.base:code:%expt-exact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1294 = icmp eq i64 %argc, 3
  br i1 %t1294, label %argok320, label %arityerr319
arityerr319:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok320:
  %t1295 = or i64 %a1, 0
  %t1296 = and i64 %t1295, 7
  %t1297 = icmp eq i64 %t1296, 0
  br i1 %t1297, label %fixfast321, label %fixslow322
fixfast321:
  %t1298 = icmp eq i64 %a1, 0
  %t1299 = select i1 %t1298, i64 257, i64 1
  br label %fixmerge323
fixslow322:
  %t1300 = call i64 @rt_num_eq(i64 %a1, i64 0)
  br label %fixmerge323
fixmerge323:
  %t1301 = phi i64 [ %t1299, %fixfast321 ], [ %t1300, %fixslow322 ]
  %t1302 = icmp ne i64 %t1301, 1
  br i1 %t1302, label %then324, label %else325
then324:
  ret i64 %a2
else325:
  %t1303 = load i64, ptr @"scheme.base:odd?"
  call void @rt_check_callable(i64 %t1303)
  %t1304 = and i64 %t1303, -8
  %t1305 = inttoptr i64 %t1304 to ptr
  %t1306 = load i64, ptr %t1305
  %t1307 = inttoptr i64 %t1306 to ptr
  %t1308 = call fastcc i64%t1307(i64 %t1303, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1309 = icmp ne i64 %t1308, 1
  br i1 %t1309, label %then326, label %else327
then326:
  %t1310 = or i64 %a2, %a0
  %t1311 = and i64 %t1310, 7
  %t1312 = icmp eq i64 %t1311, 0
  br i1 %t1312, label %fixfast329, label %fixslow330
fixfast329:
  %t1313 = ashr i64 %a2, 3
  %t1314 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1313, i64 %a0)
  %t1315 = extractvalue {i64, i1} %t1314, 0
  %t1316 = extractvalue {i64, i1} %t1314, 1
  br i1 %t1316, label %fixslow330, label %fixmerge331
fixslow330:
  %t1317 = call i64 @rt_mul(i64 %a2, i64 %a0)
  br label %fixmerge331
fixmerge331:
  %t1318 = phi i64 [ %t1315, %fixfast329 ], [ %t1317, %fixslow330 ]
  br label %merge328
else327:
  br label %merge328
merge328:
  %t1319 = phi i64 [ %t1318, %fixmerge331 ], [ %a2, %else327 ]
  %t1320 = call i64 @rt_quotient(i64 %a1, i64 16)
  %t1321 = or i64 %t1320, 0
  %t1322 = and i64 %t1321, 7
  %t1323 = icmp eq i64 %t1322, 0
  br i1 %t1323, label %fixfast332, label %fixslow333
fixfast332:
  %t1324 = icmp eq i64 %t1320, 0
  %t1325 = select i1 %t1324, i64 257, i64 1
  br label %fixmerge334
fixslow333:
  %t1326 = call i64 @rt_num_eq(i64 %t1320, i64 0)
  br label %fixmerge334
fixmerge334:
  %t1327 = phi i64 [ %t1325, %fixfast332 ], [ %t1326, %fixslow333 ]
  %t1328 = icmp ne i64 %t1327, 1
  br i1 %t1328, label %then335, label %else336
then335:
  ret i64 %t1319
else336:
  %t1329 = or i64 %a0, %a0
  %t1330 = and i64 %t1329, 7
  %t1331 = icmp eq i64 %t1330, 0
  br i1 %t1331, label %fixfast337, label %fixslow338
fixfast337:
  %t1332 = ashr i64 %a0, 3
  %t1333 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1332, i64 %a0)
  %t1334 = extractvalue {i64, i1} %t1333, 0
  %t1335 = extractvalue {i64, i1} %t1333, 1
  br i1 %t1335, label %fixslow338, label %fixmerge339
fixslow338:
  %t1336 = call i64 @rt_mul(i64 %a0, i64 %a0)
  br label %fixmerge339
fixmerge339:
  %t1337 = phi i64 [ %t1334, %fixfast337 ], [ %t1336, %fixslow338 ]
  %t1338 = load i64, ptr @"scheme.base:%expt-exact"
  call void @rt_check_callable(i64 %t1338)
  %t1339 = and i64 %t1338, -8
  %t1340 = inttoptr i64 %t1339 to ptr
  %t1341 = load i64, ptr %t1340
  %t1342 = inttoptr i64 %t1341 to ptr
  %t1343 = musttail call fastcc i64 %t1342(i64 %t1338, i64 3, i64 %t1337, i64 %t1320, i64 %t1319, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1343
}

define fastcc i64 @"scheme.base:code:expt"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1348 = icmp eq i64 %argc, 2
  br i1 %t1348, label %argok341, label %arityerr340
arityerr340:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok341:
  %t1349 = call i64 @rt_exact_p(i64 %a1)
  %t1350 = icmp ne i64 %t1349, 1
  br i1 %t1350, label %then342, label %else343
then342:
  %t1351 = or i64 %a1, 0
  %t1352 = and i64 %t1351, 7
  %t1353 = icmp eq i64 %t1352, 0
  br i1 %t1353, label %fixfast344, label %fixslow345
fixfast344:
  %t1354 = icmp slt i64 %a1, 0
  %t1355 = select i1 %t1354, i64 257, i64 1
  br label %fixmerge346
fixslow345:
  %t1356 = call i64 @rt_lt(i64 %a1, i64 0)
  br label %fixmerge346
fixmerge346:
  %t1357 = phi i64 [ %t1355, %fixfast344 ], [ %t1356, %fixslow345 ]
  %t1358 = icmp ne i64 %t1357, 1
  br i1 %t1358, label %then347, label %else348
then347:
  %t1359 = call i64 @rt_pow(i64 %a0, i64 %a1)
  ret i64 %t1359
else348:
  %t1360 = call i64 @rt_exact_p(i64 %a0)
  %t1361 = icmp ne i64 %t1360, 1
  br i1 %t1361, label %then349, label %else350
then349:
  %t1362 = load i64, ptr @"scheme.base:%expt-exact"
  call void @rt_check_callable(i64 %t1362)
  %t1363 = and i64 %t1362, -8
  %t1364 = inttoptr i64 %t1363 to ptr
  %t1365 = load i64, ptr %t1364
  %t1366 = inttoptr i64 %t1365 to ptr
  %t1367 = musttail call fastcc i64 %t1366(i64 %t1362, i64 3, i64 %a0, i64 %a1, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1367
else350:
  %t1368 = call i64 @rt_flonum_lit(ptr @.flo.lit.0)
  %t1369 = load i64, ptr @"scheme.base:%expt-exact"
  call void @rt_check_callable(i64 %t1369)
  %t1370 = and i64 %t1369, -8
  %t1371 = inttoptr i64 %t1370 to ptr
  %t1372 = load i64, ptr %t1371
  %t1373 = inttoptr i64 %t1372 to ptr
  %t1374 = musttail call fastcc i64 %t1373(i64 %t1369, i64 3, i64 %a0, i64 %a1, i64 %t1368, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1374
else343:
  %t1375 = call i64 @rt_pow(i64 %a0, i64 %a1)
  ret i64 %t1375
}

define fastcc i64 @"scheme.base:code:%isqrt-loop"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1380 = icmp eq i64 %argc, 2
  br i1 %t1380, label %argok352, label %arityerr351
arityerr351:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok352:
  %t1381 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  %t1382 = or i64 %a1, %t1381
  %t1383 = and i64 %t1382, 7
  %t1384 = icmp eq i64 %t1383, 0
  br i1 %t1384, label %fixfast353, label %fixslow354
fixfast353:
  %t1385 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t1381)
  %t1386 = extractvalue {i64, i1} %t1385, 0
  %t1387 = extractvalue {i64, i1} %t1385, 1
  br i1 %t1387, label %fixslow354, label %fixmerge355
fixslow354:
  %t1388 = call i64 @rt_add(i64 %a1, i64 %t1381)
  br label %fixmerge355
fixmerge355:
  %t1389 = phi i64 [ %t1386, %fixfast353 ], [ %t1388, %fixslow354 ]
  %t1390 = call i64 @rt_quotient(i64 %t1389, i64 16)
  %t1391 = or i64 %t1390, %a1
  %t1392 = and i64 %t1391, 7
  %t1393 = icmp eq i64 %t1392, 0
  br i1 %t1393, label %fixfast356, label %fixslow357
fixfast356:
  %t1394 = icmp slt i64 %t1390, %a1
  %t1395 = select i1 %t1394, i64 257, i64 1
  br label %fixmerge358
fixslow357:
  %t1396 = call i64 @rt_lt(i64 %t1390, i64 %a1)
  br label %fixmerge358
fixmerge358:
  %t1397 = phi i64 [ %t1395, %fixfast356 ], [ %t1396, %fixslow357 ]
  %t1398 = icmp ne i64 %t1397, 1
  br i1 %t1398, label %then359, label %else360
then359:
  %t1399 = load i64, ptr @"scheme.base:%isqrt-loop"
  call void @rt_check_callable(i64 %t1399)
  %t1400 = and i64 %t1399, -8
  %t1401 = inttoptr i64 %t1400 to ptr
  %t1402 = load i64, ptr %t1401
  %t1403 = inttoptr i64 %t1402 to ptr
  %t1404 = musttail call fastcc i64 %t1403(i64 %t1399, i64 2, i64 %a0, i64 %t1390, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1404
else360:
  ret i64 %a1
}

define fastcc i64 @"scheme.base:code:%isqrt"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1409 = icmp eq i64 %argc, 1
  br i1 %t1409, label %argok362, label %arityerr361
arityerr361:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok362:
  %t1410 = or i64 %a0, 0
  %t1411 = and i64 %t1410, 7
  %t1412 = icmp eq i64 %t1411, 0
  br i1 %t1412, label %fixfast363, label %fixslow364
fixfast363:
  %t1413 = icmp eq i64 %a0, 0
  %t1414 = select i1 %t1413, i64 257, i64 1
  br label %fixmerge365
fixslow364:
  %t1415 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge365
fixmerge365:
  %t1416 = phi i64 [ %t1414, %fixfast363 ], [ %t1415, %fixslow364 ]
  %t1417 = icmp ne i64 %t1416, 1
  br i1 %t1417, label %then366, label %else367
then366:
  ret i64 0
else367:
  %t1418 = load i64, ptr @"scheme.base:%isqrt-loop"
  call void @rt_check_callable(i64 %t1418)
  %t1419 = and i64 %t1418, -8
  %t1420 = inttoptr i64 %t1419 to ptr
  %t1421 = load i64, ptr %t1420
  %t1422 = inttoptr i64 %t1421 to ptr
  %t1423 = musttail call fastcc i64 %t1422(i64 %t1418, i64 2, i64 %a0, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1423
}

define fastcc i64 @"scheme.base:code:exact-integer-sqrt"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1428 = icmp eq i64 %argc, 1
  br i1 %t1428, label %argok369, label %arityerr368
arityerr368:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok369:
  %t1429 = load i64, ptr @"scheme.base:%isqrt"
  call void @rt_check_callable(i64 %t1429)
  %t1430 = and i64 %t1429, -8
  %t1431 = inttoptr i64 %t1430 to ptr
  %t1432 = load i64, ptr %t1431
  %t1433 = inttoptr i64 %t1432 to ptr
  %t1434 = call fastcc i64%t1433(i64 %t1429, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1435 = or i64 %t1434, %t1434
  %t1436 = and i64 %t1435, 7
  %t1437 = icmp eq i64 %t1436, 0
  br i1 %t1437, label %fixfast370, label %fixslow371
fixfast370:
  %t1438 = ashr i64 %t1434, 3
  %t1439 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t1438, i64 %t1434)
  %t1440 = extractvalue {i64, i1} %t1439, 0
  %t1441 = extractvalue {i64, i1} %t1439, 1
  br i1 %t1441, label %fixslow371, label %fixmerge372
fixslow371:
  %t1442 = call i64 @rt_mul(i64 %t1434, i64 %t1434)
  br label %fixmerge372
fixmerge372:
  %t1443 = phi i64 [ %t1440, %fixfast370 ], [ %t1442, %fixslow371 ]
  %t1444 = or i64 %a0, %t1443
  %t1445 = and i64 %t1444, 7
  %t1446 = icmp eq i64 %t1445, 0
  br i1 %t1446, label %fixfast373, label %fixslow374
fixfast373:
  %t1447 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t1443)
  %t1448 = extractvalue {i64, i1} %t1447, 0
  %t1449 = extractvalue {i64, i1} %t1447, 1
  br i1 %t1449, label %fixslow374, label %fixmerge375
fixslow374:
  %t1450 = call i64 @rt_sub(i64 %a0, i64 %t1443)
  br label %fixmerge375
fixmerge375:
  %t1451 = phi i64 [ %t1448, %fixfast373 ], [ %t1450, %fixslow374 ]
  %t1452 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t1452)
  %t1453 = and i64 %t1452, -8
  %t1454 = inttoptr i64 %t1453 to ptr
  %t1455 = load i64, ptr %t1454
  %t1456 = inttoptr i64 %t1455 to ptr
  %t1457 = musttail call fastcc i64 %t1456(i64 %t1452, i64 2, i64 %t1434, i64 %t1451, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1457
}

define fastcc i64 @"scheme.base:code:floor"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1462 = icmp eq i64 %argc, 1
  br i1 %t1462, label %argok377, label %arityerr376
arityerr376:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok377:
  %t1463 = call i64 @rt_exact_p(i64 %a0)
  %t1464 = icmp ne i64 %t1463, 1
  br i1 %t1464, label %then378, label %else379
then378:
  ret i64 %a0
else379:
  %t1465 = call i64 @rt_flo_floor(i64 %a0)
  ret i64 %t1465
}

define fastcc i64 @"scheme.base:code:ceiling"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1470 = icmp eq i64 %argc, 1
  br i1 %t1470, label %argok381, label %arityerr380
arityerr380:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok381:
  %t1471 = call i64 @rt_exact_p(i64 %a0)
  %t1472 = icmp ne i64 %t1471, 1
  br i1 %t1472, label %then382, label %else383
then382:
  ret i64 %a0
else383:
  %t1473 = call i64 @rt_flo_ceiling(i64 %a0)
  ret i64 %t1473
}

define fastcc i64 @"scheme.base:code:truncate"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1478 = icmp eq i64 %argc, 1
  br i1 %t1478, label %argok385, label %arityerr384
arityerr384:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok385:
  %t1479 = call i64 @rt_exact_p(i64 %a0)
  %t1480 = icmp ne i64 %t1479, 1
  br i1 %t1480, label %then386, label %else387
then386:
  ret i64 %a0
else387:
  %t1481 = call i64 @rt_flo_truncate(i64 %a0)
  ret i64 %t1481
}

define fastcc i64 @"scheme.base:code:round"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1486 = icmp eq i64 %argc, 1
  br i1 %t1486, label %argok389, label %arityerr388
arityerr388:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok389:
  %t1487 = call i64 @rt_exact_p(i64 %a0)
  %t1488 = icmp ne i64 %t1487, 1
  br i1 %t1488, label %then390, label %else391
then390:
  ret i64 %a0
else391:
  %t1489 = call i64 @rt_flo_round(i64 %a0)
  ret i64 %t1489
}

define fastcc i64 @"scheme.base:code:truncate-quotient"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1494 = icmp eq i64 %argc, 2
  br i1 %t1494, label %argok393, label %arityerr392
arityerr392:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok393:
  %t1495 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  ret i64 %t1495
}

define fastcc i64 @"scheme.base:code:truncate-remainder"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1500 = icmp eq i64 %argc, 2
  br i1 %t1500, label %argok395, label %arityerr394
arityerr394:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok395:
  %t1501 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  ret i64 %t1501
}

define fastcc i64 @"scheme.base:code:floor-remainder"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1506 = icmp eq i64 %argc, 2
  br i1 %t1506, label %argok397, label %arityerr396
arityerr396:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok397:
  %t1507 = call i64 @rt_modulo(i64 %a0, i64 %a1)
  ret i64 %t1507
}

define fastcc i64 @"scheme.base:code:floor-quotient"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1512 = icmp eq i64 %argc, 2
  br i1 %t1512, label %argok399, label %arityerr398
arityerr398:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok399:
  %t1513 = call i64 @rt_modulo(i64 %a0, i64 %a1)
  %t1514 = or i64 %a0, %t1513
  %t1515 = and i64 %t1514, 7
  %t1516 = icmp eq i64 %t1515, 0
  br i1 %t1516, label %fixfast400, label %fixslow401
fixfast400:
  %t1517 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t1513)
  %t1518 = extractvalue {i64, i1} %t1517, 0
  %t1519 = extractvalue {i64, i1} %t1517, 1
  br i1 %t1519, label %fixslow401, label %fixmerge402
fixslow401:
  %t1520 = call i64 @rt_sub(i64 %a0, i64 %t1513)
  br label %fixmerge402
fixmerge402:
  %t1521 = phi i64 [ %t1518, %fixfast400 ], [ %t1520, %fixslow401 ]
  %t1522 = call i64 @rt_quotient(i64 %t1521, i64 %a1)
  ret i64 %t1522
}

define fastcc i64 @"scheme.base:code:truncate/"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1527 = icmp eq i64 %argc, 2
  br i1 %t1527, label %argok404, label %arityerr403
arityerr403:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok404:
  %t1528 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  %t1529 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  %t1530 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t1530)
  %t1531 = and i64 %t1530, -8
  %t1532 = inttoptr i64 %t1531 to ptr
  %t1533 = load i64, ptr %t1532
  %t1534 = inttoptr i64 %t1533 to ptr
  %t1535 = musttail call fastcc i64 %t1534(i64 %t1530, i64 2, i64 %t1528, i64 %t1529, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1535
}

define fastcc i64 @"scheme.base:code:floor/"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1540 = icmp eq i64 %argc, 2
  br i1 %t1540, label %argok406, label %arityerr405
arityerr405:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok406:
  %t1541 = load i64, ptr @"scheme.base:floor-quotient"
  call void @rt_check_callable(i64 %t1541)
  %t1542 = and i64 %t1541, -8
  %t1543 = inttoptr i64 %t1542 to ptr
  %t1544 = load i64, ptr %t1543
  %t1545 = inttoptr i64 %t1544 to ptr
  %t1546 = call fastcc i64%t1545(i64 %t1541, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1547 = call i64 @rt_modulo(i64 %a0, i64 %a1)
  %t1548 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t1548)
  %t1549 = and i64 %t1548, -8
  %t1550 = inttoptr i64 %t1549 to ptr
  %t1551 = load i64, ptr %t1550
  %t1552 = inttoptr i64 %t1551 to ptr
  %t1553 = musttail call fastcc i64 %t1552(i64 %t1548, i64 2, i64 %t1546, i64 %t1547, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1553
}

define fastcc i64 @"scheme.base:code:numerator"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1558 = icmp eq i64 %argc, 1
  br i1 %t1558, label %argok408, label %arityerr407
arityerr407:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok408:
  %t1559 = call i64 @rt_integer_p(i64 %a0)
  %t1560 = icmp ne i64 %t1559, 1
  br i1 %t1560, label %then409, label %else410
then409:
  ret i64 %a0
else410:
  %t1561 = call i64 @rt_make_string(ptr @.str.lit.1, i64 25)
  %t1562 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1562)
  %t1563 = and i64 %t1562, -8
  %t1564 = inttoptr i64 %t1563 to ptr
  %t1565 = load i64, ptr %t1564
  %t1566 = inttoptr i64 %t1565 to ptr
  %t1567 = musttail call fastcc i64 %t1566(i64 %t1562, i64 2, i64 %t1561, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1567
}

define fastcc i64 @"scheme.base:code:denominator"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1572 = icmp eq i64 %argc, 1
  br i1 %t1572, label %argok412, label %arityerr411
arityerr411:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok412:
  %t1573 = call i64 @rt_integer_p(i64 %a0)
  %t1574 = icmp ne i64 %t1573, 1
  br i1 %t1574, label %then413, label %else414
then413:
  %t1575 = call i64 @rt_exact_p(i64 %a0)
  %t1576 = icmp ne i64 %t1575, 1
  br i1 %t1576, label %then415, label %else416
then415:
  ret i64 8
else416:
  %t1577 = call i64 @rt_flonum_lit(ptr @.flo.lit.2)
  ret i64 %t1577
else414:
  %t1578 = call i64 @rt_make_string(ptr @.str.lit.3, i64 27)
  %t1579 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t1579)
  %t1580 = and i64 %t1579, -8
  %t1581 = inttoptr i64 %t1580 to ptr
  %t1582 = load i64, ptr %t1581
  %t1583 = inttoptr i64 %t1582 to ptr
  %t1584 = musttail call fastcc i64 %t1583(i64 %t1579, i64 2, i64 %t1578, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1584
}

define fastcc i64 @"scheme.base:code:inexact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1589 = icmp eq i64 %argc, 1
  br i1 %t1589, label %argok418, label %arityerr417
arityerr417:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok418:
  %t1590 = call i64 @rt_exact_to_inexact(i64 %a0)
  ret i64 %t1590
}

define fastcc i64 @"scheme.base:code:exact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1595 = icmp eq i64 %argc, 1
  br i1 %t1595, label %argok420, label %arityerr419
arityerr419:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok420:
  %t1596 = call i64 @rt_inexact_to_exact(i64 %a0)
  ret i64 %t1596
}

define fastcc i64 @"scheme.base:code:void"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1601 = icmp eq i64 %argc, 0
  br i1 %t1601, label %argok422, label %arityerr421
arityerr421:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok422:
  %t1602 = icmp ne i64 1, 1
  br i1 %t1602, label %then423, label %else424
then423:
  ret i64 1
else424:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1607 = icmp sge i64 %argc, 0
  br i1 %t1607, label %argok426, label %arityerr425
arityerr425:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok426:
  %t1608 = call ptr @rt_alloc_words(i64 8)
  %t1609 = getelementptr i64, ptr %t1608, i64 0
  store i64 %a0, ptr %t1609
  %t1610 = getelementptr i64, ptr %t1608, i64 1
  store i64 %a1, ptr %t1610
  %t1611 = getelementptr i64, ptr %t1608, i64 2
  store i64 %a2, ptr %t1611
  %t1612 = getelementptr i64, ptr %t1608, i64 3
  store i64 %a3, ptr %t1612
  %t1613 = getelementptr i64, ptr %t1608, i64 4
  store i64 %a4, ptr %t1613
  %t1614 = getelementptr i64, ptr %t1608, i64 5
  store i64 %a5, ptr %t1614
  %t1615 = getelementptr i64, ptr %t1608, i64 6
  store i64 %a6, ptr %t1615
  %t1616 = getelementptr i64, ptr %t1608, i64 7
  store i64 %a7, ptr %t1616
  %t1617 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t1608, ptr %overflow)
  %t1618 = call i64 @rt_list_to_string(i64 %t1617)
  ret i64 %t1618
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1619 = call i64 @rt_list_to_string(i64 2)
  ret i64 %t1619
}

define fastcc i64 @"scheme.base:code:%str-concat"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1624 = icmp eq i64 %argc, 1
  br i1 %t1624, label %argok428, label %arityerr427
arityerr427:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok428:
  %t1625 = call i64 @rt_null_p(i64 %a0)
  %t1626 = icmp ne i64 %t1625, 1
  br i1 %t1626, label %then429, label %else430
then429:
  %t1627 = call i64 @rt_make_string(ptr @.str.lit.4, i64 0)
  ret i64 %t1627
else430:
  %t1628 = call i64 @rt_car(i64 %a0)
  %t1629 = call i64 @rt_cdr(i64 %a0)
  %t1630 = load i64, ptr @"scheme.base:%str-concat"
  call void @rt_check_callable(i64 %t1630)
  %t1631 = and i64 %t1630, -8
  %t1632 = inttoptr i64 %t1631 to ptr
  %t1633 = load i64, ptr %t1632
  %t1634 = inttoptr i64 %t1633 to ptr
  %t1635 = call fastcc i64%t1634(i64 %t1630, i64 1, i64 %t1629, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1636 = call i64 @rt_string_append(i64 %t1628, i64 %t1635)
  ret i64 %t1636
}

define fastcc i64 @"scheme.base:code:chr-cmp"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1641 = icmp eq i64 %argc, 4
  br i1 %t1641, label %argok432, label %arityerr431
arityerr431:
  call void @rt_arity_error(i64 4, i64 %argc)
  unreachable
argok432:
  %t1642 = call i64 @rt_char_to_integer(i64 %a1)
  %t1643 = call i64 @rt_char_to_integer(i64 %a2)
  call void @rt_check_callable(i64 %a0)
  %t1644 = and i64 %a0, -8
  %t1645 = inttoptr i64 %t1644 to ptr
  %t1646 = load i64, ptr %t1645
  %t1647 = inttoptr i64 %t1646 to ptr
  %t1648 = call fastcc i64%t1647(i64 %a0, i64 2, i64 %t1642, i64 %t1643, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1649 = icmp ne i64 %t1648, 1
  br i1 %t1649, label %then433, label %else434
then433:
  %t1650 = call i64 @rt_null_p(i64 %a3)
  %t1651 = icmp ne i64 %t1650, 1
  br i1 %t1651, label %then435, label %else436
then435:
  ret i64 257
else436:
  %t1652 = call i64 @rt_car(i64 %a3)
  %t1653 = call i64 @rt_cdr(i64 %a3)
  %t1654 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1654)
  %t1655 = and i64 %t1654, -8
  %t1656 = inttoptr i64 %t1655 to ptr
  %t1657 = load i64, ptr %t1656
  %t1658 = inttoptr i64 %t1657 to ptr
  %t1659 = musttail call fastcc i64 %t1658(i64 %t1654, i64 4, i64 %a0, i64 %a2, i64 %t1652, i64 %t1653, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1659
else434:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_540"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1664 = icmp eq i64 %argc, 2
  br i1 %t1664, label %argok438, label %arityerr437
arityerr437:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok438:
  %t1665 = or i64 %a0, %a1
  %t1666 = and i64 %t1665, 7
  %t1667 = icmp eq i64 %t1666, 0
  br i1 %t1667, label %fixfast439, label %fixslow440
fixfast439:
  %t1668 = icmp eq i64 %a0, %a1
  %t1669 = select i1 %t1668, i64 257, i64 1
  br label %fixmerge441
fixslow440:
  %t1670 = call i64 @rt_num_eq(i64 %a0, i64 %a1)
  br label %fixmerge441
fixmerge441:
  %t1671 = phi i64 [ %t1669, %fixfast439 ], [ %t1670, %fixslow440 ]
  ret i64 %t1671
}

define fastcc i64 @"scheme.base:code:char=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1672 = icmp sge i64 %argc, 2
  br i1 %t1672, label %argok443, label %arityerr442
arityerr442:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok443:
  %t1673 = call ptr @rt_alloc_words(i64 8)
  %t1674 = getelementptr i64, ptr %t1673, i64 0
  store i64 %a0, ptr %t1674
  %t1675 = getelementptr i64, ptr %t1673, i64 1
  store i64 %a1, ptr %t1675
  %t1676 = getelementptr i64, ptr %t1673, i64 2
  store i64 %a2, ptr %t1676
  %t1677 = getelementptr i64, ptr %t1673, i64 3
  store i64 %a3, ptr %t1677
  %t1678 = getelementptr i64, ptr %t1673, i64 4
  store i64 %a4, ptr %t1678
  %t1679 = getelementptr i64, ptr %t1673, i64 5
  store i64 %a5, ptr %t1679
  %t1680 = getelementptr i64, ptr %t1673, i64 6
  store i64 %a6, ptr %t1680
  %t1681 = getelementptr i64, ptr %t1673, i64 7
  store i64 %a7, ptr %t1681
  %t1682 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t1673, ptr %overflow)
  %t1683 = call ptr @rt_alloc_words(i64 1)
  %t1684 = ptrtoint ptr %t1683 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_540" to i64), ptr %t1683
  %t1685 = or i64 %t1684, 4
  %t1686 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1686)
  %t1687 = and i64 %t1686, -8
  %t1688 = inttoptr i64 %t1687 to ptr
  %t1689 = load i64, ptr %t1688
  %t1690 = inttoptr i64 %t1689 to ptr
  %t1691 = musttail call fastcc i64 %t1690(i64 %t1686, i64 4, i64 %t1685, i64 %a0, i64 %a1, i64 %t1682, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1691
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1692 = call ptr @rt_alloc_words(i64 1)
  %t1693 = ptrtoint ptr %t1692 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_540" to i64), ptr %t1692
  %t1694 = or i64 %t1693, 4
  %t1695 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1695)
  %t1696 = and i64 %t1695, -8
  %t1697 = inttoptr i64 %t1696 to ptr
  %t1698 = load i64, ptr %t1697
  %t1699 = inttoptr i64 %t1698 to ptr
  %t1700 = musttail call fastcc i64 %t1699(i64 %t1695, i64 4, i64 %t1694, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1700
}

define fastcc i64 @"scheme.base:code_550"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1705 = icmp eq i64 %argc, 2
  br i1 %t1705, label %argok445, label %arityerr444
arityerr444:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok445:
  %t1706 = or i64 %a0, %a1
  %t1707 = and i64 %t1706, 7
  %t1708 = icmp eq i64 %t1707, 0
  br i1 %t1708, label %fixfast446, label %fixslow447
fixfast446:
  %t1709 = icmp slt i64 %a0, %a1
  %t1710 = select i1 %t1709, i64 257, i64 1
  br label %fixmerge448
fixslow447:
  %t1711 = call i64 @rt_lt(i64 %a0, i64 %a1)
  br label %fixmerge448
fixmerge448:
  %t1712 = phi i64 [ %t1710, %fixfast446 ], [ %t1711, %fixslow447 ]
  ret i64 %t1712
}

define fastcc i64 @"scheme.base:code:char<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1713 = icmp sge i64 %argc, 2
  br i1 %t1713, label %argok450, label %arityerr449
arityerr449:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok450:
  %t1714 = call ptr @rt_alloc_words(i64 8)
  %t1715 = getelementptr i64, ptr %t1714, i64 0
  store i64 %a0, ptr %t1715
  %t1716 = getelementptr i64, ptr %t1714, i64 1
  store i64 %a1, ptr %t1716
  %t1717 = getelementptr i64, ptr %t1714, i64 2
  store i64 %a2, ptr %t1717
  %t1718 = getelementptr i64, ptr %t1714, i64 3
  store i64 %a3, ptr %t1718
  %t1719 = getelementptr i64, ptr %t1714, i64 4
  store i64 %a4, ptr %t1719
  %t1720 = getelementptr i64, ptr %t1714, i64 5
  store i64 %a5, ptr %t1720
  %t1721 = getelementptr i64, ptr %t1714, i64 6
  store i64 %a6, ptr %t1721
  %t1722 = getelementptr i64, ptr %t1714, i64 7
  store i64 %a7, ptr %t1722
  %t1723 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t1714, ptr %overflow)
  %t1724 = call ptr @rt_alloc_words(i64 1)
  %t1725 = ptrtoint ptr %t1724 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_550" to i64), ptr %t1724
  %t1726 = or i64 %t1725, 4
  %t1727 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1727)
  %t1728 = and i64 %t1727, -8
  %t1729 = inttoptr i64 %t1728 to ptr
  %t1730 = load i64, ptr %t1729
  %t1731 = inttoptr i64 %t1730 to ptr
  %t1732 = musttail call fastcc i64 %t1731(i64 %t1727, i64 4, i64 %t1726, i64 %a0, i64 %a1, i64 %t1723, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1732
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1733 = call ptr @rt_alloc_words(i64 1)
  %t1734 = ptrtoint ptr %t1733 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_550" to i64), ptr %t1733
  %t1735 = or i64 %t1734, 4
  %t1736 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1736)
  %t1737 = and i64 %t1736, -8
  %t1738 = inttoptr i64 %t1737 to ptr
  %t1739 = load i64, ptr %t1738
  %t1740 = inttoptr i64 %t1739 to ptr
  %t1741 = musttail call fastcc i64 %t1740(i64 %t1736, i64 4, i64 %t1735, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1741
}

define fastcc i64 @"scheme.base:code_560"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1746 = icmp eq i64 %argc, 2
  br i1 %t1746, label %argok452, label %arityerr451
arityerr451:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok452:
  %t1747 = or i64 %a1, %a0
  %t1748 = and i64 %t1747, 7
  %t1749 = icmp eq i64 %t1748, 0
  br i1 %t1749, label %fixfast453, label %fixslow454
fixfast453:
  %t1750 = icmp slt i64 %a1, %a0
  %t1751 = select i1 %t1750, i64 257, i64 1
  br label %fixmerge455
fixslow454:
  %t1752 = call i64 @rt_lt(i64 %a1, i64 %a0)
  br label %fixmerge455
fixmerge455:
  %t1753 = phi i64 [ %t1751, %fixfast453 ], [ %t1752, %fixslow454 ]
  ret i64 %t1753
}

define fastcc i64 @"scheme.base:code:char>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1754 = icmp sge i64 %argc, 2
  br i1 %t1754, label %argok457, label %arityerr456
arityerr456:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok457:
  %t1755 = call ptr @rt_alloc_words(i64 8)
  %t1756 = getelementptr i64, ptr %t1755, i64 0
  store i64 %a0, ptr %t1756
  %t1757 = getelementptr i64, ptr %t1755, i64 1
  store i64 %a1, ptr %t1757
  %t1758 = getelementptr i64, ptr %t1755, i64 2
  store i64 %a2, ptr %t1758
  %t1759 = getelementptr i64, ptr %t1755, i64 3
  store i64 %a3, ptr %t1759
  %t1760 = getelementptr i64, ptr %t1755, i64 4
  store i64 %a4, ptr %t1760
  %t1761 = getelementptr i64, ptr %t1755, i64 5
  store i64 %a5, ptr %t1761
  %t1762 = getelementptr i64, ptr %t1755, i64 6
  store i64 %a6, ptr %t1762
  %t1763 = getelementptr i64, ptr %t1755, i64 7
  store i64 %a7, ptr %t1763
  %t1764 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t1755, ptr %overflow)
  %t1765 = call ptr @rt_alloc_words(i64 1)
  %t1766 = ptrtoint ptr %t1765 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_560" to i64), ptr %t1765
  %t1767 = or i64 %t1766, 4
  %t1768 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1768)
  %t1769 = and i64 %t1768, -8
  %t1770 = inttoptr i64 %t1769 to ptr
  %t1771 = load i64, ptr %t1770
  %t1772 = inttoptr i64 %t1771 to ptr
  %t1773 = musttail call fastcc i64 %t1772(i64 %t1768, i64 4, i64 %t1767, i64 %a0, i64 %a1, i64 %t1764, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1773
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1774 = call ptr @rt_alloc_words(i64 1)
  %t1775 = ptrtoint ptr %t1774 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_560" to i64), ptr %t1774
  %t1776 = or i64 %t1775, 4
  %t1777 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1777)
  %t1778 = and i64 %t1777, -8
  %t1779 = inttoptr i64 %t1778 to ptr
  %t1780 = load i64, ptr %t1779
  %t1781 = inttoptr i64 %t1780 to ptr
  %t1782 = musttail call fastcc i64 %t1781(i64 %t1777, i64 4, i64 %t1776, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1782
}

define fastcc i64 @"scheme.base:code_570"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1787 = icmp eq i64 %argc, 2
  br i1 %t1787, label %argok459, label %arityerr458
arityerr458:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok459:
  %t1788 = or i64 %a0, %a1
  %t1789 = and i64 %t1788, 7
  %t1790 = icmp eq i64 %t1789, 0
  br i1 %t1790, label %fixfast460, label %fixslow461
fixfast460:
  %t1791 = icmp slt i64 %a0, %a1
  %t1792 = select i1 %t1791, i64 257, i64 1
  br label %fixmerge462
fixslow461:
  %t1793 = call i64 @rt_lt(i64 %a0, i64 %a1)
  br label %fixmerge462
fixmerge462:
  %t1794 = phi i64 [ %t1792, %fixfast460 ], [ %t1793, %fixslow461 ]
  %t1795 = icmp ne i64 %t1794, 1
  br i1 %t1795, label %then463, label %else464
then463:
  ret i64 257
else464:
  %t1796 = or i64 %a0, %a1
  %t1797 = and i64 %t1796, 7
  %t1798 = icmp eq i64 %t1797, 0
  br i1 %t1798, label %fixfast465, label %fixslow466
fixfast465:
  %t1799 = icmp eq i64 %a0, %a1
  %t1800 = select i1 %t1799, i64 257, i64 1
  br label %fixmerge467
fixslow466:
  %t1801 = call i64 @rt_num_eq(i64 %a0, i64 %a1)
  br label %fixmerge467
fixmerge467:
  %t1802 = phi i64 [ %t1800, %fixfast465 ], [ %t1801, %fixslow466 ]
  ret i64 %t1802
}

define fastcc i64 @"scheme.base:code:char<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1803 = icmp sge i64 %argc, 2
  br i1 %t1803, label %argok469, label %arityerr468
arityerr468:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok469:
  %t1804 = call ptr @rt_alloc_words(i64 8)
  %t1805 = getelementptr i64, ptr %t1804, i64 0
  store i64 %a0, ptr %t1805
  %t1806 = getelementptr i64, ptr %t1804, i64 1
  store i64 %a1, ptr %t1806
  %t1807 = getelementptr i64, ptr %t1804, i64 2
  store i64 %a2, ptr %t1807
  %t1808 = getelementptr i64, ptr %t1804, i64 3
  store i64 %a3, ptr %t1808
  %t1809 = getelementptr i64, ptr %t1804, i64 4
  store i64 %a4, ptr %t1809
  %t1810 = getelementptr i64, ptr %t1804, i64 5
  store i64 %a5, ptr %t1810
  %t1811 = getelementptr i64, ptr %t1804, i64 6
  store i64 %a6, ptr %t1811
  %t1812 = getelementptr i64, ptr %t1804, i64 7
  store i64 %a7, ptr %t1812
  %t1813 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t1804, ptr %overflow)
  %t1814 = call ptr @rt_alloc_words(i64 1)
  %t1815 = ptrtoint ptr %t1814 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_570" to i64), ptr %t1814
  %t1816 = or i64 %t1815, 4
  %t1817 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1817)
  %t1818 = and i64 %t1817, -8
  %t1819 = inttoptr i64 %t1818 to ptr
  %t1820 = load i64, ptr %t1819
  %t1821 = inttoptr i64 %t1820 to ptr
  %t1822 = musttail call fastcc i64 %t1821(i64 %t1817, i64 4, i64 %t1816, i64 %a0, i64 %a1, i64 %t1813, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1822
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1823 = call ptr @rt_alloc_words(i64 1)
  %t1824 = ptrtoint ptr %t1823 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_570" to i64), ptr %t1823
  %t1825 = or i64 %t1824, 4
  %t1826 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1826)
  %t1827 = and i64 %t1826, -8
  %t1828 = inttoptr i64 %t1827 to ptr
  %t1829 = load i64, ptr %t1828
  %t1830 = inttoptr i64 %t1829 to ptr
  %t1831 = musttail call fastcc i64 %t1830(i64 %t1826, i64 4, i64 %t1825, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1831
}

define fastcc i64 @"scheme.base:code_580"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1836 = icmp eq i64 %argc, 2
  br i1 %t1836, label %argok471, label %arityerr470
arityerr470:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok471:
  %t1837 = or i64 %a1, %a0
  %t1838 = and i64 %t1837, 7
  %t1839 = icmp eq i64 %t1838, 0
  br i1 %t1839, label %fixfast472, label %fixslow473
fixfast472:
  %t1840 = icmp slt i64 %a1, %a0
  %t1841 = select i1 %t1840, i64 257, i64 1
  br label %fixmerge474
fixslow473:
  %t1842 = call i64 @rt_lt(i64 %a1, i64 %a0)
  br label %fixmerge474
fixmerge474:
  %t1843 = phi i64 [ %t1841, %fixfast472 ], [ %t1842, %fixslow473 ]
  %t1844 = icmp ne i64 %t1843, 1
  br i1 %t1844, label %then475, label %else476
then475:
  ret i64 257
else476:
  %t1845 = or i64 %a0, %a1
  %t1846 = and i64 %t1845, 7
  %t1847 = icmp eq i64 %t1846, 0
  br i1 %t1847, label %fixfast477, label %fixslow478
fixfast477:
  %t1848 = icmp eq i64 %a0, %a1
  %t1849 = select i1 %t1848, i64 257, i64 1
  br label %fixmerge479
fixslow478:
  %t1850 = call i64 @rt_num_eq(i64 %a0, i64 %a1)
  br label %fixmerge479
fixmerge479:
  %t1851 = phi i64 [ %t1849, %fixfast477 ], [ %t1850, %fixslow478 ]
  ret i64 %t1851
}

define fastcc i64 @"scheme.base:code:char>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1852 = icmp sge i64 %argc, 2
  br i1 %t1852, label %argok481, label %arityerr480
arityerr480:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok481:
  %t1853 = call ptr @rt_alloc_words(i64 8)
  %t1854 = getelementptr i64, ptr %t1853, i64 0
  store i64 %a0, ptr %t1854
  %t1855 = getelementptr i64, ptr %t1853, i64 1
  store i64 %a1, ptr %t1855
  %t1856 = getelementptr i64, ptr %t1853, i64 2
  store i64 %a2, ptr %t1856
  %t1857 = getelementptr i64, ptr %t1853, i64 3
  store i64 %a3, ptr %t1857
  %t1858 = getelementptr i64, ptr %t1853, i64 4
  store i64 %a4, ptr %t1858
  %t1859 = getelementptr i64, ptr %t1853, i64 5
  store i64 %a5, ptr %t1859
  %t1860 = getelementptr i64, ptr %t1853, i64 6
  store i64 %a6, ptr %t1860
  %t1861 = getelementptr i64, ptr %t1853, i64 7
  store i64 %a7, ptr %t1861
  %t1862 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t1853, ptr %overflow)
  %t1863 = call ptr @rt_alloc_words(i64 1)
  %t1864 = ptrtoint ptr %t1863 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_580" to i64), ptr %t1863
  %t1865 = or i64 %t1864, 4
  %t1866 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1866)
  %t1867 = and i64 %t1866, -8
  %t1868 = inttoptr i64 %t1867 to ptr
  %t1869 = load i64, ptr %t1868
  %t1870 = inttoptr i64 %t1869 to ptr
  %t1871 = musttail call fastcc i64 %t1870(i64 %t1866, i64 4, i64 %t1865, i64 %a0, i64 %a1, i64 %t1862, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1871
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cchar>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1872 = call ptr @rt_alloc_words(i64 1)
  %t1873 = ptrtoint ptr %t1872 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_580" to i64), ptr %t1872
  %t1874 = or i64 %t1873, 4
  %t1875 = load i64, ptr @"scheme.base:chr-cmp"
  call void @rt_check_callable(i64 %t1875)
  %t1876 = and i64 %t1875, -8
  %t1877 = inttoptr i64 %t1876 to ptr
  %t1878 = load i64, ptr %t1877
  %t1879 = inttoptr i64 %t1878 to ptr
  %t1880 = musttail call fastcc i64 %t1879(i64 %t1875, i64 4, i64 %t1874, i64 %a0, i64 %a1, i64 2, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1880
}

define fastcc i64 @"scheme.base:code_593"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1885 = icmp eq i64 %argc, 2
  br i1 %t1885, label %argok483, label %arityerr482
arityerr482:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok483:
  %t1886 = and i64 %self, -8
  %t1887 = inttoptr i64 %t1886 to ptr
  %t1888 = getelementptr i64, ptr %t1887, i64 1
  %t1889 = load i64, ptr %t1888
  %t1890 = or i64 %a0, %t1889
  %t1891 = and i64 %t1890, 7
  %t1892 = icmp eq i64 %t1891, 0
  br i1 %t1892, label %fixfast484, label %fixslow485
fixfast484:
  %t1893 = icmp slt i64 %a0, %t1889
  %t1894 = select i1 %t1893, i64 257, i64 1
  br label %fixmerge486
fixslow485:
  %t1895 = call i64 @rt_lt(i64 %a0, i64 %t1889)
  br label %fixmerge486
fixmerge486:
  %t1896 = phi i64 [ %t1894, %fixfast484 ], [ %t1895, %fixslow485 ]
  %t1897 = icmp ne i64 %t1896, 1
  br i1 %t1897, label %then487, label %else488
then487:
  ret i64 %a1
else488:
  %t1898 = or i64 %a0, 8
  %t1899 = and i64 %t1898, 7
  %t1900 = icmp eq i64 %t1899, 0
  br i1 %t1900, label %fixfast489, label %fixslow490
fixfast489:
  %t1901 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t1902 = extractvalue {i64, i1} %t1901, 0
  %t1903 = extractvalue {i64, i1} %t1901, 1
  br i1 %t1903, label %fixslow490, label %fixmerge491
fixslow490:
  %t1904 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge491
fixmerge491:
  %t1905 = phi i64 [ %t1902, %fixfast489 ], [ %t1904, %fixslow490 ]
  %t1906 = and i64 %self, -8
  %t1907 = inttoptr i64 %t1906 to ptr
  %t1908 = getelementptr i64, ptr %t1907, i64 3
  %t1909 = load i64, ptr %t1908
  %t1910 = call i64 @rt_string_ref(i64 %t1909, i64 %a0)
  %t1911 = call i64 @rt_cons(i64 %t1910, i64 %a1)
  %t1912 = musttail call fastcc i64 @"scheme.base:code_593"(i64 %self, i64 2, i64 %t1905, i64 %t1911, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1912
}

define fastcc i64 @"scheme.base:code:string->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1913 = icmp sge i64 %argc, 1
  br i1 %t1913, label %argok493, label %arityerr492
arityerr492:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok493:
  %t1914 = call ptr @rt_alloc_words(i64 8)
  %t1915 = getelementptr i64, ptr %t1914, i64 0
  store i64 %a0, ptr %t1915
  %t1916 = getelementptr i64, ptr %t1914, i64 1
  store i64 %a1, ptr %t1916
  %t1917 = getelementptr i64, ptr %t1914, i64 2
  store i64 %a2, ptr %t1917
  %t1918 = getelementptr i64, ptr %t1914, i64 3
  store i64 %a3, ptr %t1918
  %t1919 = getelementptr i64, ptr %t1914, i64 4
  store i64 %a4, ptr %t1919
  %t1920 = getelementptr i64, ptr %t1914, i64 5
  store i64 %a5, ptr %t1920
  %t1921 = getelementptr i64, ptr %t1914, i64 6
  store i64 %a6, ptr %t1921
  %t1922 = getelementptr i64, ptr %t1914, i64 7
  store i64 %a7, ptr %t1922
  %t1923 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t1914, ptr %overflow)
  %t1924 = call i64 @rt_string_length(i64 %a0)
  %t1925 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t1925)
  %t1926 = and i64 %t1925, -8
  %t1927 = inttoptr i64 %t1926 to ptr
  %t1928 = load i64, ptr %t1927
  %t1929 = inttoptr i64 %t1928 to ptr
  %t1930 = call fastcc i64%t1929(i64 %t1925, i64 1, i64 %t1923, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1931 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t1931)
  %t1932 = and i64 %t1931, -8
  %t1933 = inttoptr i64 %t1932 to ptr
  %t1934 = load i64, ptr %t1933
  %t1935 = inttoptr i64 %t1934 to ptr
  %t1936 = call fastcc i64%t1935(i64 %t1931, i64 2, i64 %t1923, i64 %t1924, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1937 = call i64 @rt_intern(ptr @.str.sym.5)
  %t1938 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t1938)
  %t1939 = and i64 %t1938, -8
  %t1940 = inttoptr i64 %t1939 to ptr
  %t1941 = load i64, ptr %t1940
  %t1942 = inttoptr i64 %t1941 to ptr
  %t1943 = call fastcc i64%t1942(i64 %t1938, i64 4, i64 %t1937, i64 %t1930, i64 %t1936, i64 %t1924, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1944 = call ptr @rt_alloc_words(i64 4)
  %t1945 = ptrtoint ptr %t1944 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_593" to i64), ptr %t1944
  %t1946 = or i64 %t1945, 4
  %t1947 = getelementptr i64, ptr %t1944, i64 1
  store i64 %t1930, ptr %t1947
  %t1948 = getelementptr i64, ptr %t1944, i64 2
  store i64 %t1946, ptr %t1948
  %t1949 = getelementptr i64, ptr %t1944, i64 3
  store i64 %a0, ptr %t1949
  %t1950 = or i64 %t1936, 8
  %t1951 = and i64 %t1950, 7
  %t1952 = icmp eq i64 %t1951, 0
  br i1 %t1952, label %fixfast494, label %fixslow495
fixfast494:
  %t1953 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1936, i64 8)
  %t1954 = extractvalue {i64, i1} %t1953, 0
  %t1955 = extractvalue {i64, i1} %t1953, 1
  br i1 %t1955, label %fixslow495, label %fixmerge496
fixslow495:
  %t1956 = call i64 @rt_sub(i64 %t1936, i64 8)
  br label %fixmerge496
fixmerge496:
  %t1957 = phi i64 [ %t1954, %fixfast494 ], [ %t1956, %fixslow495 ]
  %t1958 = musttail call fastcc i64 @"scheme.base:code_593"(i64 %t1946, i64 2, i64 %t1957, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1958
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1959 = call i64 @rt_string_length(i64 %a0)
  %t1960 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t1960)
  %t1961 = and i64 %t1960, -8
  %t1962 = inttoptr i64 %t1961 to ptr
  %t1963 = load i64, ptr %t1962
  %t1964 = inttoptr i64 %t1963 to ptr
  %t1965 = call fastcc i64%t1964(i64 %t1960, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1966 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t1966)
  %t1967 = and i64 %t1966, -8
  %t1968 = inttoptr i64 %t1967 to ptr
  %t1969 = load i64, ptr %t1968
  %t1970 = inttoptr i64 %t1969 to ptr
  %t1971 = call fastcc i64%t1970(i64 %t1966, i64 2, i64 2, i64 %t1959, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1972 = call i64 @rt_intern(ptr @.str.sym.5)
  %t1973 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t1973)
  %t1974 = and i64 %t1973, -8
  %t1975 = inttoptr i64 %t1974 to ptr
  %t1976 = load i64, ptr %t1975
  %t1977 = inttoptr i64 %t1976 to ptr
  %t1978 = call fastcc i64%t1977(i64 %t1973, i64 4, i64 %t1972, i64 %t1965, i64 %t1971, i64 %t1959, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1979 = call ptr @rt_alloc_words(i64 4)
  %t1980 = ptrtoint ptr %t1979 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_593" to i64), ptr %t1979
  %t1981 = or i64 %t1980, 4
  %t1982 = getelementptr i64, ptr %t1979, i64 1
  store i64 %t1965, ptr %t1982
  %t1983 = getelementptr i64, ptr %t1979, i64 2
  store i64 %t1981, ptr %t1983
  %t1984 = getelementptr i64, ptr %t1979, i64 3
  store i64 %a0, ptr %t1984
  %t1985 = or i64 %t1971, 8
  %t1986 = and i64 %t1985, 7
  %t1987 = icmp eq i64 %t1986, 0
  br i1 %t1987, label %fixfast497, label %fixslow498
fixfast497:
  %t1988 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t1971, i64 8)
  %t1989 = extractvalue {i64, i1} %t1988, 0
  %t1990 = extractvalue {i64, i1} %t1988, 1
  br i1 %t1990, label %fixslow498, label %fixmerge499
fixslow498:
  %t1991 = call i64 @rt_sub(i64 %t1971, i64 8)
  br label %fixmerge499
fixmerge499:
  %t1992 = phi i64 [ %t1989, %fixfast497 ], [ %t1991, %fixslow498 ]
  %t1993 = musttail call fastcc i64 @"scheme.base:code_593"(i64 %t1981, i64 2, i64 %t1992, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1993
}

define fastcc i64 @"scheme.base:code:ns-digits"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1998 = icmp eq i64 %argc, 2
  br i1 %t1998, label %argok501, label %arityerr500
arityerr500:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok501:
  %t1999 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t1999)
  %t2000 = and i64 %t1999, -8
  %t2001 = inttoptr i64 %t2000 to ptr
  %t2002 = load i64, ptr %t2001
  %t2003 = inttoptr i64 %t2002 to ptr
  %t2004 = musttail call fastcc i64 %t2003(i64 %t1999, i64 3, i64 %a0, i64 80, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2004
}

define fastcc i64 @"scheme.base:code:%ns-digit-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2009 = icmp eq i64 %argc, 1
  br i1 %t2009, label %argok503, label %arityerr502
arityerr502:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok503:
  %t2010 = or i64 %a0, 80
  %t2011 = and i64 %t2010, 7
  %t2012 = icmp eq i64 %t2011, 0
  br i1 %t2012, label %fixfast504, label %fixslow505
fixfast504:
  %t2013 = icmp slt i64 %a0, 80
  %t2014 = select i1 %t2013, i64 257, i64 1
  br label %fixmerge506
fixslow505:
  %t2015 = call i64 @rt_lt(i64 %a0, i64 80)
  br label %fixmerge506
fixmerge506:
  %t2016 = phi i64 [ %t2014, %fixfast504 ], [ %t2015, %fixslow505 ]
  %t2017 = icmp ne i64 %t2016, 1
  br i1 %t2017, label %then507, label %else508
then507:
  %t2018 = or i64 384, %a0
  %t2019 = and i64 %t2018, 7
  %t2020 = icmp eq i64 %t2019, 0
  br i1 %t2020, label %fixfast509, label %fixslow510
fixfast509:
  %t2021 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 384, i64 %a0)
  %t2022 = extractvalue {i64, i1} %t2021, 0
  %t2023 = extractvalue {i64, i1} %t2021, 1
  br i1 %t2023, label %fixslow510, label %fixmerge511
fixslow510:
  %t2024 = call i64 @rt_add(i64 384, i64 %a0)
  br label %fixmerge511
fixmerge511:
  %t2025 = phi i64 [ %t2022, %fixfast509 ], [ %t2024, %fixslow510 ]
  %t2026 = call i64 @rt_integer_to_char(i64 %t2025)
  ret i64 %t2026
else508:
  %t2027 = or i64 696, %a0
  %t2028 = and i64 %t2027, 7
  %t2029 = icmp eq i64 %t2028, 0
  br i1 %t2029, label %fixfast512, label %fixslow513
fixfast512:
  %t2030 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 696, i64 %a0)
  %t2031 = extractvalue {i64, i1} %t2030, 0
  %t2032 = extractvalue {i64, i1} %t2030, 1
  br i1 %t2032, label %fixslow513, label %fixmerge514
fixslow513:
  %t2033 = call i64 @rt_add(i64 696, i64 %a0)
  br label %fixmerge514
fixmerge514:
  %t2034 = phi i64 [ %t2031, %fixfast512 ], [ %t2033, %fixslow513 ]
  %t2035 = call i64 @rt_integer_to_char(i64 %t2034)
  ret i64 %t2035
}

define fastcc i64 @"scheme.base:code:ns-digits-radix"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2040 = icmp eq i64 %argc, 3
  br i1 %t2040, label %argok516, label %arityerr515
arityerr515:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok516:
  %t2041 = call i64 @rt_remainder(i64 %a0, i64 %a1)
  %t2042 = or i64 0, %t2041
  %t2043 = and i64 %t2042, 7
  %t2044 = icmp eq i64 %t2043, 0
  br i1 %t2044, label %fixfast517, label %fixslow518
fixfast517:
  %t2045 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %t2041)
  %t2046 = extractvalue {i64, i1} %t2045, 0
  %t2047 = extractvalue {i64, i1} %t2045, 1
  br i1 %t2047, label %fixslow518, label %fixmerge519
fixslow518:
  %t2048 = call i64 @rt_sub(i64 0, i64 %t2041)
  br label %fixmerge519
fixmerge519:
  %t2049 = phi i64 [ %t2046, %fixfast517 ], [ %t2048, %fixslow518 ]
  %t2050 = load i64, ptr @"scheme.base:%ns-digit-char"
  call void @rt_check_callable(i64 %t2050)
  %t2051 = and i64 %t2050, -8
  %t2052 = inttoptr i64 %t2051 to ptr
  %t2053 = load i64, ptr %t2052
  %t2054 = inttoptr i64 %t2053 to ptr
  %t2055 = call fastcc i64%t2054(i64 %t2050, i64 1, i64 %t2049, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2056 = call i64 @rt_quotient(i64 %a0, i64 %a1)
  %t2057 = or i64 %t2056, 0
  %t2058 = and i64 %t2057, 7
  %t2059 = icmp eq i64 %t2058, 0
  br i1 %t2059, label %fixfast520, label %fixslow521
fixfast520:
  %t2060 = icmp eq i64 %t2056, 0
  %t2061 = select i1 %t2060, i64 257, i64 1
  br label %fixmerge522
fixslow521:
  %t2062 = call i64 @rt_num_eq(i64 %t2056, i64 0)
  br label %fixmerge522
fixmerge522:
  %t2063 = phi i64 [ %t2061, %fixfast520 ], [ %t2062, %fixslow521 ]
  %t2064 = icmp ne i64 %t2063, 1
  br i1 %t2064, label %then523, label %else524
then523:
  %t2065 = call i64 @rt_cons(i64 %t2055, i64 %a2)
  ret i64 %t2065
else524:
  %t2066 = call i64 @rt_cons(i64 %t2055, i64 %a2)
  %t2067 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2067)
  %t2068 = and i64 %t2067, -8
  %t2069 = inttoptr i64 %t2068 to ptr
  %t2070 = load i64, ptr %t2069
  %t2071 = inttoptr i64 %t2070 to ptr
  %t2072 = musttail call fastcc i64 %t2071(i64 %t2067, i64 3, i64 %t2056, i64 %a1, i64 %t2066, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2072
}

define fastcc i64 @"scheme.base:code:%radix-ok?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2077 = icmp eq i64 %argc, 1
  br i1 %t2077, label %argok526, label %arityerr525
arityerr525:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok526:
  %t2078 = or i64 %a0, 80
  %t2079 = and i64 %t2078, 7
  %t2080 = icmp eq i64 %t2079, 0
  br i1 %t2080, label %fixfast527, label %fixslow528
fixfast527:
  %t2081 = icmp eq i64 %a0, 80
  %t2082 = select i1 %t2081, i64 257, i64 1
  br label %fixmerge529
fixslow528:
  %t2083 = call i64 @rt_num_eq(i64 %a0, i64 80)
  br label %fixmerge529
fixmerge529:
  %t2084 = phi i64 [ %t2082, %fixfast527 ], [ %t2083, %fixslow528 ]
  %t2085 = icmp ne i64 %t2084, 1
  br i1 %t2085, label %then530, label %else531
then530:
  ret i64 257
else531:
  %t2086 = or i64 %a0, 128
  %t2087 = and i64 %t2086, 7
  %t2088 = icmp eq i64 %t2087, 0
  br i1 %t2088, label %fixfast532, label %fixslow533
fixfast532:
  %t2089 = icmp eq i64 %a0, 128
  %t2090 = select i1 %t2089, i64 257, i64 1
  br label %fixmerge534
fixslow533:
  %t2091 = call i64 @rt_num_eq(i64 %a0, i64 128)
  br label %fixmerge534
fixmerge534:
  %t2092 = phi i64 [ %t2090, %fixfast532 ], [ %t2091, %fixslow533 ]
  %t2093 = icmp ne i64 %t2092, 1
  br i1 %t2093, label %then535, label %else536
then535:
  ret i64 257
else536:
  %t2094 = or i64 %a0, 64
  %t2095 = and i64 %t2094, 7
  %t2096 = icmp eq i64 %t2095, 0
  br i1 %t2096, label %fixfast537, label %fixslow538
fixfast537:
  %t2097 = icmp eq i64 %a0, 64
  %t2098 = select i1 %t2097, i64 257, i64 1
  br label %fixmerge539
fixslow538:
  %t2099 = call i64 @rt_num_eq(i64 %a0, i64 64)
  br label %fixmerge539
fixmerge539:
  %t2100 = phi i64 [ %t2098, %fixfast537 ], [ %t2099, %fixslow538 ]
  %t2101 = icmp ne i64 %t2100, 1
  br i1 %t2101, label %then540, label %else541
then540:
  ret i64 257
else541:
  %t2102 = or i64 %a0, 16
  %t2103 = and i64 %t2102, 7
  %t2104 = icmp eq i64 %t2103, 0
  br i1 %t2104, label %fixfast542, label %fixslow543
fixfast542:
  %t2105 = icmp eq i64 %a0, 16
  %t2106 = select i1 %t2105, i64 257, i64 1
  br label %fixmerge544
fixslow543:
  %t2107 = call i64 @rt_num_eq(i64 %a0, i64 16)
  br label %fixmerge544
fixmerge544:
  %t2108 = phi i64 [ %t2106, %fixfast542 ], [ %t2107, %fixslow543 ]
  ret i64 %t2108
}

define fastcc i64 @"scheme.base:code:number->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2113 = icmp sge i64 %argc, 1
  br i1 %t2113, label %argok546, label %arityerr545
arityerr545:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok546:
  %t2114 = call ptr @rt_alloc_words(i64 8)
  %t2115 = getelementptr i64, ptr %t2114, i64 0
  store i64 %a0, ptr %t2115
  %t2116 = getelementptr i64, ptr %t2114, i64 1
  store i64 %a1, ptr %t2116
  %t2117 = getelementptr i64, ptr %t2114, i64 2
  store i64 %a2, ptr %t2117
  %t2118 = getelementptr i64, ptr %t2114, i64 3
  store i64 %a3, ptr %t2118
  %t2119 = getelementptr i64, ptr %t2114, i64 4
  store i64 %a4, ptr %t2119
  %t2120 = getelementptr i64, ptr %t2114, i64 5
  store i64 %a5, ptr %t2120
  %t2121 = getelementptr i64, ptr %t2114, i64 6
  store i64 %a6, ptr %t2121
  %t2122 = getelementptr i64, ptr %t2114, i64 7
  store i64 %a7, ptr %t2122
  %t2123 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t2114, ptr %overflow)
  %t2124 = call i64 @rt_null_p(i64 %t2123)
  %t2125 = icmp ne i64 %t2124, 1
  br i1 %t2125, label %then547, label %else548
then547:
  br label %merge549
else548:
  %t2126 = call i64 @rt_car(i64 %t2123)
  br label %merge549
merge549:
  %t2127 = phi i64 [ 80, %then547 ], [ %t2126, %else548 ]
  %t2128 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2128)
  %t2129 = and i64 %t2128, -8
  %t2130 = inttoptr i64 %t2129 to ptr
  %t2131 = load i64, ptr %t2130
  %t2132 = inttoptr i64 %t2131 to ptr
  %t2133 = call fastcc i64%t2132(i64 %t2128, i64 1, i64 %t2127, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2134 = icmp ne i64 %t2133, 1
  br i1 %t2134, label %then550, label %else551
then550:
  %t2135 = call i64 @rt_exact_p(i64 %a0)
  %t2136 = icmp ne i64 %t2135, 1
  br i1 %t2136, label %then552, label %else553
then552:
  %t2137 = or i64 %a0, 0
  %t2138 = and i64 %t2137, 7
  %t2139 = icmp eq i64 %t2138, 0
  br i1 %t2139, label %fixfast554, label %fixslow555
fixfast554:
  %t2140 = icmp eq i64 %a0, 0
  %t2141 = select i1 %t2140, i64 257, i64 1
  br label %fixmerge556
fixslow555:
  %t2142 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge556
fixmerge556:
  %t2143 = phi i64 [ %t2141, %fixfast554 ], [ %t2142, %fixslow555 ]
  %t2144 = icmp ne i64 %t2143, 1
  br i1 %t2144, label %then557, label %else558
then557:
  %t2145 = call i64 @rt_make_string(ptr @.str.lit.6, i64 1)
  ret i64 %t2145
else558:
  %t2146 = or i64 %a0, 0
  %t2147 = and i64 %t2146, 7
  %t2148 = icmp eq i64 %t2147, 0
  br i1 %t2148, label %fixfast559, label %fixslow560
fixfast559:
  %t2149 = icmp slt i64 %a0, 0
  %t2150 = select i1 %t2149, i64 257, i64 1
  br label %fixmerge561
fixslow560:
  %t2151 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge561
fixmerge561:
  %t2152 = phi i64 [ %t2150, %fixfast559 ], [ %t2151, %fixslow560 ]
  %t2153 = icmp ne i64 %t2152, 1
  br i1 %t2153, label %then562, label %else563
then562:
  %t2154 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2154)
  %t2155 = and i64 %t2154, -8
  %t2156 = inttoptr i64 %t2155 to ptr
  %t2157 = load i64, ptr %t2156
  %t2158 = inttoptr i64 %t2157 to ptr
  %t2159 = call fastcc i64%t2158(i64 %t2154, i64 3, i64 %a0, i64 %t2127, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2160 = call i64 @rt_cons(i64 11529, i64 %t2159)
  %t2161 = call i64 @rt_list_to_string(i64 %t2160)
  ret i64 %t2161
else563:
  %t2162 = or i64 0, %a0
  %t2163 = and i64 %t2162, 7
  %t2164 = icmp eq i64 %t2163, 0
  br i1 %t2164, label %fixfast564, label %fixslow565
fixfast564:
  %t2165 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t2166 = extractvalue {i64, i1} %t2165, 0
  %t2167 = extractvalue {i64, i1} %t2165, 1
  br i1 %t2167, label %fixslow565, label %fixmerge566
fixslow565:
  %t2168 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge566
fixmerge566:
  %t2169 = phi i64 [ %t2166, %fixfast564 ], [ %t2168, %fixslow565 ]
  %t2170 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2170)
  %t2171 = and i64 %t2170, -8
  %t2172 = inttoptr i64 %t2171 to ptr
  %t2173 = load i64, ptr %t2172
  %t2174 = inttoptr i64 %t2173 to ptr
  %t2175 = call fastcc i64%t2174(i64 %t2170, i64 3, i64 %t2169, i64 %t2127, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2176 = call i64 @rt_list_to_string(i64 %t2175)
  ret i64 %t2176
else553:
  %t2177 = or i64 %t2127, 80
  %t2178 = and i64 %t2177, 7
  %t2179 = icmp eq i64 %t2178, 0
  br i1 %t2179, label %fixfast567, label %fixslow568
fixfast567:
  %t2180 = icmp eq i64 %t2127, 80
  %t2181 = select i1 %t2180, i64 257, i64 1
  br label %fixmerge569
fixslow568:
  %t2182 = call i64 @rt_num_eq(i64 %t2127, i64 80)
  br label %fixmerge569
fixmerge569:
  %t2183 = phi i64 [ %t2181, %fixfast567 ], [ %t2182, %fixslow568 ]
  %t2184 = icmp ne i64 %t2183, 1
  br i1 %t2184, label %then570, label %else571
then570:
  %t2185 = call i64 @rt_flonum_to_string(i64 %a0)
  ret i64 %t2185
else571:
  %t2186 = call i64 @rt_make_string(ptr @.str.lit.7, i64 54)
  %t2187 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2187)
  %t2188 = and i64 %t2187, -8
  %t2189 = inttoptr i64 %t2188 to ptr
  %t2190 = load i64, ptr %t2189
  %t2191 = inttoptr i64 %t2190 to ptr
  %t2192 = musttail call fastcc i64 %t2191(i64 %t2187, i64 2, i64 %t2186, i64 %t2127, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2192
else551:
  %t2193 = call i64 @rt_make_string(ptr @.str.lit.8, i64 33)
  %t2194 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2194)
  %t2195 = and i64 %t2194, -8
  %t2196 = inttoptr i64 %t2195 to ptr
  %t2197 = load i64, ptr %t2196
  %t2198 = inttoptr i64 %t2197 to ptr
  %t2199 = musttail call fastcc i64 %t2198(i64 %t2194, i64 2, i64 %t2193, i64 %t2127, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2199
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cnumber->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2200 = call i64 @rt_null_p(i64 2)
  %t2201 = icmp ne i64 %t2200, 1
  br i1 %t2201, label %then572, label %else573
then572:
  br label %merge574
else573:
  %t2202 = call i64 @rt_car(i64 2)
  br label %merge574
merge574:
  %t2203 = phi i64 [ 80, %then572 ], [ %t2202, %else573 ]
  %t2204 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2204)
  %t2205 = and i64 %t2204, -8
  %t2206 = inttoptr i64 %t2205 to ptr
  %t2207 = load i64, ptr %t2206
  %t2208 = inttoptr i64 %t2207 to ptr
  %t2209 = call fastcc i64%t2208(i64 %t2204, i64 1, i64 %t2203, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2210 = icmp ne i64 %t2209, 1
  br i1 %t2210, label %then575, label %else576
then575:
  %t2211 = call i64 @rt_exact_p(i64 %a0)
  %t2212 = icmp ne i64 %t2211, 1
  br i1 %t2212, label %then577, label %else578
then577:
  %t2213 = or i64 %a0, 0
  %t2214 = and i64 %t2213, 7
  %t2215 = icmp eq i64 %t2214, 0
  br i1 %t2215, label %fixfast579, label %fixslow580
fixfast579:
  %t2216 = icmp eq i64 %a0, 0
  %t2217 = select i1 %t2216, i64 257, i64 1
  br label %fixmerge581
fixslow580:
  %t2218 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge581
fixmerge581:
  %t2219 = phi i64 [ %t2217, %fixfast579 ], [ %t2218, %fixslow580 ]
  %t2220 = icmp ne i64 %t2219, 1
  br i1 %t2220, label %then582, label %else583
then582:
  %t2221 = call i64 @rt_make_string(ptr @.str.lit.9, i64 1)
  ret i64 %t2221
else583:
  %t2222 = or i64 %a0, 0
  %t2223 = and i64 %t2222, 7
  %t2224 = icmp eq i64 %t2223, 0
  br i1 %t2224, label %fixfast584, label %fixslow585
fixfast584:
  %t2225 = icmp slt i64 %a0, 0
  %t2226 = select i1 %t2225, i64 257, i64 1
  br label %fixmerge586
fixslow585:
  %t2227 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge586
fixmerge586:
  %t2228 = phi i64 [ %t2226, %fixfast584 ], [ %t2227, %fixslow585 ]
  %t2229 = icmp ne i64 %t2228, 1
  br i1 %t2229, label %then587, label %else588
then587:
  %t2230 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2230)
  %t2231 = and i64 %t2230, -8
  %t2232 = inttoptr i64 %t2231 to ptr
  %t2233 = load i64, ptr %t2232
  %t2234 = inttoptr i64 %t2233 to ptr
  %t2235 = call fastcc i64%t2234(i64 %t2230, i64 3, i64 %a0, i64 %t2203, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2236 = call i64 @rt_cons(i64 11529, i64 %t2235)
  %t2237 = call i64 @rt_list_to_string(i64 %t2236)
  ret i64 %t2237
else588:
  %t2238 = or i64 0, %a0
  %t2239 = and i64 %t2238, 7
  %t2240 = icmp eq i64 %t2239, 0
  br i1 %t2240, label %fixfast589, label %fixslow590
fixfast589:
  %t2241 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 0, i64 %a0)
  %t2242 = extractvalue {i64, i1} %t2241, 0
  %t2243 = extractvalue {i64, i1} %t2241, 1
  br i1 %t2243, label %fixslow590, label %fixmerge591
fixslow590:
  %t2244 = call i64 @rt_sub(i64 0, i64 %a0)
  br label %fixmerge591
fixmerge591:
  %t2245 = phi i64 [ %t2242, %fixfast589 ], [ %t2244, %fixslow590 ]
  %t2246 = load i64, ptr @"scheme.base:ns-digits-radix"
  call void @rt_check_callable(i64 %t2246)
  %t2247 = and i64 %t2246, -8
  %t2248 = inttoptr i64 %t2247 to ptr
  %t2249 = load i64, ptr %t2248
  %t2250 = inttoptr i64 %t2249 to ptr
  %t2251 = call fastcc i64%t2250(i64 %t2246, i64 3, i64 %t2245, i64 %t2203, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2252 = call i64 @rt_list_to_string(i64 %t2251)
  ret i64 %t2252
else578:
  %t2253 = or i64 %t2203, 80
  %t2254 = and i64 %t2253, 7
  %t2255 = icmp eq i64 %t2254, 0
  br i1 %t2255, label %fixfast592, label %fixslow593
fixfast592:
  %t2256 = icmp eq i64 %t2203, 80
  %t2257 = select i1 %t2256, i64 257, i64 1
  br label %fixmerge594
fixslow593:
  %t2258 = call i64 @rt_num_eq(i64 %t2203, i64 80)
  br label %fixmerge594
fixmerge594:
  %t2259 = phi i64 [ %t2257, %fixfast592 ], [ %t2258, %fixslow593 ]
  %t2260 = icmp ne i64 %t2259, 1
  br i1 %t2260, label %then595, label %else596
then595:
  %t2261 = call i64 @rt_flonum_to_string(i64 %a0)
  ret i64 %t2261
else596:
  %t2262 = call i64 @rt_make_string(ptr @.str.lit.10, i64 54)
  %t2263 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2263)
  %t2264 = and i64 %t2263, -8
  %t2265 = inttoptr i64 %t2264 to ptr
  %t2266 = load i64, ptr %t2265
  %t2267 = inttoptr i64 %t2266 to ptr
  %t2268 = musttail call fastcc i64 %t2267(i64 %t2263, i64 2, i64 %t2262, i64 %t2203, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2268
else576:
  %t2269 = call i64 @rt_make_string(ptr @.str.lit.11, i64 33)
  %t2270 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2270)
  %t2271 = and i64 %t2270, -8
  %t2272 = inttoptr i64 %t2271 to ptr
  %t2273 = load i64, ptr %t2272
  %t2274 = inttoptr i64 %t2273 to ptr
  %t2275 = musttail call fastcc i64 %t2274(i64 %t2270, i64 2, i64 %t2269, i64 %t2203, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2275
}

define fastcc i64 @"scheme.base:code:string->number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2280 = icmp sge i64 %argc, 1
  br i1 %t2280, label %argok598, label %arityerr597
arityerr597:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok598:
  %t2281 = call ptr @rt_alloc_words(i64 8)
  %t2282 = getelementptr i64, ptr %t2281, i64 0
  store i64 %a0, ptr %t2282
  %t2283 = getelementptr i64, ptr %t2281, i64 1
  store i64 %a1, ptr %t2283
  %t2284 = getelementptr i64, ptr %t2281, i64 2
  store i64 %a2, ptr %t2284
  %t2285 = getelementptr i64, ptr %t2281, i64 3
  store i64 %a3, ptr %t2285
  %t2286 = getelementptr i64, ptr %t2281, i64 4
  store i64 %a4, ptr %t2286
  %t2287 = getelementptr i64, ptr %t2281, i64 5
  store i64 %a5, ptr %t2287
  %t2288 = getelementptr i64, ptr %t2281, i64 6
  store i64 %a6, ptr %t2288
  %t2289 = getelementptr i64, ptr %t2281, i64 7
  store i64 %a7, ptr %t2289
  %t2290 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t2281, ptr %overflow)
  %t2291 = call i64 @rt_null_p(i64 %t2290)
  %t2292 = icmp ne i64 %t2291, 1
  br i1 %t2292, label %then599, label %else600
then599:
  br label %merge601
else600:
  %t2293 = call i64 @rt_car(i64 %t2290)
  br label %merge601
merge601:
  %t2294 = phi i64 [ 80, %then599 ], [ %t2293, %else600 ]
  %t2295 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2295)
  %t2296 = and i64 %t2295, -8
  %t2297 = inttoptr i64 %t2296 to ptr
  %t2298 = load i64, ptr %t2297
  %t2299 = inttoptr i64 %t2298 to ptr
  %t2300 = call fastcc i64%t2299(i64 %t2295, i64 1, i64 %t2294, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2301 = icmp ne i64 %t2300, 1
  br i1 %t2301, label %then602, label %else603
then602:
  %t2302 = load i64, ptr @"emit.internal:rd-number"
  %t2303 = call fastcc i64 @"emit.internal:code:rd-number"(i64 %t2302, i64 2, i64 %a0, i64 %t2294, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2304 = call i64 @rt_symbol_p(i64 %t2303)
  %t2305 = icmp ne i64 %t2304, 1
  br i1 %t2305, label %then604, label %else605
then604:
  ret i64 1
else605:
  ret i64 %t2303
else603:
  %t2306 = call i64 @rt_make_string(ptr @.str.lit.12, i64 33)
  %t2307 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2307)
  %t2308 = and i64 %t2307, -8
  %t2309 = inttoptr i64 %t2308 to ptr
  %t2310 = load i64, ptr %t2309
  %t2311 = inttoptr i64 %t2310 to ptr
  %t2312 = musttail call fastcc i64 %t2311(i64 %t2307, i64 2, i64 %t2306, i64 %t2294, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2312
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->number"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2313 = call i64 @rt_null_p(i64 2)
  %t2314 = icmp ne i64 %t2313, 1
  br i1 %t2314, label %then606, label %else607
then606:
  br label %merge608
else607:
  %t2315 = call i64 @rt_car(i64 2)
  br label %merge608
merge608:
  %t2316 = phi i64 [ 80, %then606 ], [ %t2315, %else607 ]
  %t2317 = load i64, ptr @"scheme.base:%radix-ok?"
  call void @rt_check_callable(i64 %t2317)
  %t2318 = and i64 %t2317, -8
  %t2319 = inttoptr i64 %t2318 to ptr
  %t2320 = load i64, ptr %t2319
  %t2321 = inttoptr i64 %t2320 to ptr
  %t2322 = call fastcc i64%t2321(i64 %t2317, i64 1, i64 %t2316, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2323 = icmp ne i64 %t2322, 1
  br i1 %t2323, label %then609, label %else610
then609:
  %t2324 = load i64, ptr @"emit.internal:rd-number"
  %t2325 = call fastcc i64 @"emit.internal:code:rd-number"(i64 %t2324, i64 2, i64 %a0, i64 %t2316, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2326 = call i64 @rt_symbol_p(i64 %t2325)
  %t2327 = icmp ne i64 %t2326, 1
  br i1 %t2327, label %then611, label %else612
then611:
  ret i64 1
else612:
  ret i64 %t2325
else610:
  %t2328 = call i64 @rt_make_string(ptr @.str.lit.13, i64 33)
  %t2329 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2329)
  %t2330 = and i64 %t2329, -8
  %t2331 = inttoptr i64 %t2330 to ptr
  %t2332 = load i64, ptr %t2331
  %t2333 = inttoptr i64 %t2332 to ptr
  %t2334 = musttail call fastcc i64 %t2333(i64 %t2329, i64 2, i64 %t2328, i64 %t2316, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2334
}

define fastcc i64 @"scheme.base:code:%raise-kinded"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2339 = icmp eq i64 %argc, 3
  br i1 %t2339, label %argok614, label %arityerr613
arityerr613:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok614:
  %t2340 = call i64 @rt_string_p(i64 %a1)
  %t2341 = icmp ne i64 %t2340, 1
  br i1 %t2341, label %then615, label %else616
then615:
  %t2342 = call i64 @rt_make_error_object_kind(i64 %a1, i64 %a2, i64 %a0)
  %t2343 = load i64, ptr @"scheme.base:raise"
  call void @rt_check_callable(i64 %t2343)
  %t2344 = and i64 %t2343, -8
  %t2345 = inttoptr i64 %t2344 to ptr
  %t2346 = load i64, ptr %t2345
  %t2347 = inttoptr i64 %t2346 to ptr
  %t2348 = musttail call fastcc i64 %t2347(i64 %t2343, i64 1, i64 %t2342, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2348
else616:
  %t2349 = call i64 @rt_symbol_to_string(i64 %a1)
  %t2350 = call i64 @rt_make_string(ptr @.str.lit.14, i64 2)
  %t2351 = call i64 @rt_car(i64 %a2)
  %t2352 = call i64 @rt_string_append(i64 %t2350, i64 %t2351)
  %t2353 = call i64 @rt_string_append(i64 %t2349, i64 %t2352)
  %t2354 = call i64 @rt_cdr(i64 %a2)
  %t2355 = call i64 @rt_make_error_object_kind(i64 %t2353, i64 %t2354, i64 %a0)
  %t2356 = load i64, ptr @"scheme.base:raise"
  call void @rt_check_callable(i64 %t2356)
  %t2357 = and i64 %t2356, -8
  %t2358 = inttoptr i64 %t2357 to ptr
  %t2359 = load i64, ptr %t2358
  %t2360 = inttoptr i64 %t2359 to ptr
  %t2361 = musttail call fastcc i64 %t2360(i64 %t2356, i64 1, i64 %t2355, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2361
}

define fastcc i64 @"scheme.base:code:error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2366 = icmp sge i64 %argc, 1
  br i1 %t2366, label %argok618, label %arityerr617
arityerr617:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok618:
  %t2367 = call ptr @rt_alloc_words(i64 8)
  %t2368 = getelementptr i64, ptr %t2367, i64 0
  store i64 %a0, ptr %t2368
  %t2369 = getelementptr i64, ptr %t2367, i64 1
  store i64 %a1, ptr %t2369
  %t2370 = getelementptr i64, ptr %t2367, i64 2
  store i64 %a2, ptr %t2370
  %t2371 = getelementptr i64, ptr %t2367, i64 3
  store i64 %a3, ptr %t2371
  %t2372 = getelementptr i64, ptr %t2367, i64 4
  store i64 %a4, ptr %t2372
  %t2373 = getelementptr i64, ptr %t2367, i64 5
  store i64 %a5, ptr %t2373
  %t2374 = getelementptr i64, ptr %t2367, i64 6
  store i64 %a6, ptr %t2374
  %t2375 = getelementptr i64, ptr %t2367, i64 7
  store i64 %a7, ptr %t2375
  %t2376 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t2367, ptr %overflow)
  %t2377 = call i64 @rt_intern(ptr @.str.sym.15)
  %t2378 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2378)
  %t2379 = and i64 %t2378, -8
  %t2380 = inttoptr i64 %t2379 to ptr
  %t2381 = load i64, ptr %t2380
  %t2382 = inttoptr i64 %t2381 to ptr
  %t2383 = musttail call fastcc i64 %t2382(i64 %t2378, i64 3, i64 %t2377, i64 %a0, i64 %t2376, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2383
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cerror"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2384 = call i64 @rt_intern(ptr @.str.sym.15)
  %t2385 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2385)
  %t2386 = and i64 %t2385, -8
  %t2387 = inttoptr i64 %t2386 to ptr
  %t2388 = load i64, ptr %t2387
  %t2389 = inttoptr i64 %t2388 to ptr
  %t2390 = musttail call fastcc i64 %t2389(i64 %t2385, i64 3, i64 %t2384, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2390
}

define fastcc i64 @"scheme.base:code:%read-error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2395 = icmp sge i64 %argc, 1
  br i1 %t2395, label %argok620, label %arityerr619
arityerr619:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok620:
  %t2396 = call ptr @rt_alloc_words(i64 8)
  %t2397 = getelementptr i64, ptr %t2396, i64 0
  store i64 %a0, ptr %t2397
  %t2398 = getelementptr i64, ptr %t2396, i64 1
  store i64 %a1, ptr %t2398
  %t2399 = getelementptr i64, ptr %t2396, i64 2
  store i64 %a2, ptr %t2399
  %t2400 = getelementptr i64, ptr %t2396, i64 3
  store i64 %a3, ptr %t2400
  %t2401 = getelementptr i64, ptr %t2396, i64 4
  store i64 %a4, ptr %t2401
  %t2402 = getelementptr i64, ptr %t2396, i64 5
  store i64 %a5, ptr %t2402
  %t2403 = getelementptr i64, ptr %t2396, i64 6
  store i64 %a6, ptr %t2403
  %t2404 = getelementptr i64, ptr %t2396, i64 7
  store i64 %a7, ptr %t2404
  %t2405 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t2396, ptr %overflow)
  %t2406 = call i64 @rt_intern(ptr @.str.sym.16)
  %t2407 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2407)
  %t2408 = and i64 %t2407, -8
  %t2409 = inttoptr i64 %t2408 to ptr
  %t2410 = load i64, ptr %t2409
  %t2411 = inttoptr i64 %t2410 to ptr
  %t2412 = musttail call fastcc i64 %t2411(i64 %t2407, i64 3, i64 %t2406, i64 %a0, i64 %t2405, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2412
}

define fastcc i64 @"min-entry:$scheme.base$ccode$c%read-error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2413 = call i64 @rt_intern(ptr @.str.sym.16)
  %t2414 = load i64, ptr @"scheme.base:%raise-kinded"
  call void @rt_check_callable(i64 %t2414)
  %t2415 = and i64 %t2414, -8
  %t2416 = inttoptr i64 %t2415 to ptr
  %t2417 = load i64, ptr %t2416
  %t2418 = inttoptr i64 %t2417 to ptr
  %t2419 = musttail call fastcc i64 %t2418(i64 %t2414, i64 3, i64 %t2413, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2419
}

define fastcc i64 @"scheme.base:code_645"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2425 = icmp eq i64 %argc, 0
  br i1 %t2425, label %argok622, label %arityerr621
arityerr621:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok622:
  %t2426 = call i64 @rt_trap_object()
  %t2427 = load i64, ptr @"scheme.base:raise"
  call void @rt_check_callable(i64 %t2427)
  %t2428 = and i64 %t2427, -8
  %t2429 = inttoptr i64 %t2428 to ptr
  %t2430 = load i64, ptr %t2429
  %t2431 = inttoptr i64 %t2430 to ptr
  %t2432 = musttail call fastcc i64 %t2431(i64 %t2427, i64 1, i64 %t2426, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2432
}

define fastcc i64 @"scheme.base:code:%unwind-to"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2438 = icmp eq i64 %argc, 1
  br i1 %t2438, label %argok624, label %arityerr623
arityerr623:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok624:
  %t2439 = load i64, ptr @"scheme.base:*winds*"
  %t2440 = call i64 @rt_eq_p(i64 %t2439, i64 %a0)
  %t2441 = icmp ne i64 %t2440, 1
  br i1 %t2441, label %then625, label %else626
then625:
  ret i64 257
else626:
  %t2442 = load i64, ptr @"scheme.base:*winds*"
  %t2443 = call i64 @rt_null_p(i64 %t2442)
  %t2444 = icmp ne i64 %t2443, 1
  br i1 %t2444, label %then627, label %else628
then627:
  ret i64 257
else628:
  %t2445 = load i64, ptr @"scheme.base:*winds*"
  %t2446 = call i64 @rt_car(i64 %t2445)
  %t2447 = load i64, ptr @"scheme.base:*winds*"
  %t2448 = call i64 @rt_cdr(i64 %t2447)
  %t2449 = call i64 @rt_root(i64 %t2448)
  store i64 %t2449, ptr @"scheme.base:*winds*"
  %t2450 = call i64 @rt_cdr(i64 %t2446)
  call void @rt_check_callable(i64 %t2450)
  %t2451 = and i64 %t2450, -8
  %t2452 = inttoptr i64 %t2451 to ptr
  %t2453 = load i64, ptr %t2452
  %t2454 = inttoptr i64 %t2453 to ptr
  %t2455 = call fastcc i64%t2454(i64 %t2450, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2456 = load i64, ptr @"scheme.base:%unwind-to"
  call void @rt_check_callable(i64 %t2456)
  %t2457 = and i64 %t2456, -8
  %t2458 = inttoptr i64 %t2457 to ptr
  %t2459 = load i64, ptr %t2458
  %t2460 = inttoptr i64 %t2459 to ptr
  %t2461 = musttail call fastcc i64 %t2460(i64 %t2456, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2461
}

define fastcc i64 @"scheme.base:code:unwind-all!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2466 = icmp eq i64 %argc, 0
  br i1 %t2466, label %argok630, label %arityerr629
arityerr629:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok630:
  %t2467 = load i64, ptr @"scheme.base:%unwind-to"
  call void @rt_check_callable(i64 %t2467)
  %t2468 = and i64 %t2467, -8
  %t2469 = inttoptr i64 %t2468 to ptr
  %t2470 = load i64, ptr %t2469
  %t2471 = inttoptr i64 %t2470 to ptr
  %t2472 = musttail call fastcc i64 %t2471(i64 %t2467, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2472
}

define fastcc i64 @"scheme.base:code_658"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2477 = icmp sge i64 %argc, 0
  br i1 %t2477, label %argok632, label %arityerr631
arityerr631:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok632:
  %t2478 = call ptr @rt_alloc_words(i64 8)
  %t2479 = getelementptr i64, ptr %t2478, i64 0
  store i64 %a0, ptr %t2479
  %t2480 = getelementptr i64, ptr %t2478, i64 1
  store i64 %a1, ptr %t2480
  %t2481 = getelementptr i64, ptr %t2478, i64 2
  store i64 %a2, ptr %t2481
  %t2482 = getelementptr i64, ptr %t2478, i64 3
  store i64 %a3, ptr %t2482
  %t2483 = getelementptr i64, ptr %t2478, i64 4
  store i64 %a4, ptr %t2483
  %t2484 = getelementptr i64, ptr %t2478, i64 5
  store i64 %a5, ptr %t2484
  %t2485 = getelementptr i64, ptr %t2478, i64 6
  store i64 %a6, ptr %t2485
  %t2486 = getelementptr i64, ptr %t2478, i64 7
  store i64 %a7, ptr %t2486
  %t2487 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t2478, ptr %overflow)
  %t2488 = load i64, ptr @"scheme.base:*winds*"
  %t2489 = call i64 @rt_cdr(i64 %t2488)
  %t2490 = call i64 @rt_root(i64 %t2489)
  store i64 %t2490, ptr @"scheme.base:*winds*"
  %t2491 = and i64 %self, -8
  %t2492 = inttoptr i64 %t2491 to ptr
  %t2493 = getelementptr i64, ptr %t2492, i64 1
  %t2494 = load i64, ptr %t2493
  call void @rt_check_callable(i64 %t2494)
  %t2495 = and i64 %t2494, -8
  %t2496 = inttoptr i64 %t2495 to ptr
  %t2497 = load i64, ptr %t2496
  %t2498 = inttoptr i64 %t2497 to ptr
  %t2499 = call fastcc i64%t2498(i64 %t2494, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2500 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t2500)
  %t2501 = and i64 %t2500, -8
  %t2502 = inttoptr i64 %t2501 to ptr
  %t2503 = load i64, ptr %t2502
  %t2504 = inttoptr i64 %t2503 to ptr
  %t2505 = call i64 @rt_list_length(i64 %t2487)
  %t2506 = add i64 0, %t2505
  %t2507 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t2487, i64 8)
  %t2519 = getelementptr i64, ptr %t2507, i64 0
  %t2511 = load i64, ptr %t2519
  %t2520 = getelementptr i64, ptr %t2507, i64 1
  %t2512 = load i64, ptr %t2520
  %t2521 = getelementptr i64, ptr %t2507, i64 2
  %t2513 = load i64, ptr %t2521
  %t2522 = getelementptr i64, ptr %t2507, i64 3
  %t2514 = load i64, ptr %t2522
  %t2523 = getelementptr i64, ptr %t2507, i64 4
  %t2515 = load i64, ptr %t2523
  %t2524 = getelementptr i64, ptr %t2507, i64 5
  %t2516 = load i64, ptr %t2524
  %t2525 = getelementptr i64, ptr %t2507, i64 6
  %t2517 = load i64, ptr %t2525
  %t2526 = getelementptr i64, ptr %t2507, i64 7
  %t2518 = load i64, ptr %t2526
  %t2508 = icmp sgt i64 %t2506, 8
  %t2509 = getelementptr i64, ptr %t2507, i64 8
  %t2510 = select i1 %t2508, ptr %t2509, ptr null
  %t2527 = musttail call fastcc i64 %t2504(i64 %t2500, i64 %t2506, i64 %t2511, i64 %t2512, i64 %t2513, i64 %t2514, i64 %t2515, i64 %t2516, i64 %t2517, i64 %t2518, ptr %t2510)
  ret i64 %t2527
}

define fastcc i64 @"min-entry:$scheme.base$ccode_658"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2528 = load i64, ptr @"scheme.base:*winds*"
  %t2529 = call i64 @rt_cdr(i64 %t2528)
  %t2530 = call i64 @rt_root(i64 %t2529)
  store i64 %t2530, ptr @"scheme.base:*winds*"
  %t2531 = and i64 %self, -8
  %t2532 = inttoptr i64 %t2531 to ptr
  %t2533 = getelementptr i64, ptr %t2532, i64 1
  %t2534 = load i64, ptr %t2533
  call void @rt_check_callable(i64 %t2534)
  %t2535 = and i64 %t2534, -8
  %t2536 = inttoptr i64 %t2535 to ptr
  %t2537 = load i64, ptr %t2536
  %t2538 = inttoptr i64 %t2537 to ptr
  %t2539 = call fastcc i64%t2538(i64 %t2534, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2540 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t2540)
  %t2541 = and i64 %t2540, -8
  %t2542 = inttoptr i64 %t2541 to ptr
  %t2543 = load i64, ptr %t2542
  %t2544 = inttoptr i64 %t2543 to ptr
  %t2545 = call i64 @rt_list_length(i64 2)
  %t2546 = add i64 0, %t2545
  %t2547 = call ptr @rt_apply_argv(i64 0, ptr null, i64 2, i64 8)
  %t2559 = getelementptr i64, ptr %t2547, i64 0
  %t2551 = load i64, ptr %t2559
  %t2560 = getelementptr i64, ptr %t2547, i64 1
  %t2552 = load i64, ptr %t2560
  %t2561 = getelementptr i64, ptr %t2547, i64 2
  %t2553 = load i64, ptr %t2561
  %t2562 = getelementptr i64, ptr %t2547, i64 3
  %t2554 = load i64, ptr %t2562
  %t2563 = getelementptr i64, ptr %t2547, i64 4
  %t2555 = load i64, ptr %t2563
  %t2564 = getelementptr i64, ptr %t2547, i64 5
  %t2556 = load i64, ptr %t2564
  %t2565 = getelementptr i64, ptr %t2547, i64 6
  %t2557 = load i64, ptr %t2565
  %t2566 = getelementptr i64, ptr %t2547, i64 7
  %t2558 = load i64, ptr %t2566
  %t2548 = icmp sgt i64 %t2546, 8
  %t2549 = getelementptr i64, ptr %t2547, i64 8
  %t2550 = select i1 %t2548, ptr %t2549, ptr null
  %t2567 = musttail call fastcc i64 %t2544(i64 %t2540, i64 %t2546, i64 %t2551, i64 %t2552, i64 %t2553, i64 %t2554, i64 %t2555, i64 %t2556, i64 %t2557, i64 %t2558, ptr %t2550)
  ret i64 %t2567
}

define fastcc i64 @"scheme.base:code:dynamic-wind"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2568 = icmp eq i64 %argc, 3
  br i1 %t2568, label %argok634, label %arityerr633
arityerr633:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok634:
  call void @rt_check_callable(i64 %a0)
  %t2569 = and i64 %a0, -8
  %t2570 = inttoptr i64 %t2569 to ptr
  %t2571 = load i64, ptr %t2570
  %t2572 = inttoptr i64 %t2571 to ptr
  %t2573 = call fastcc i64%t2572(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2574 = call i64 @rt_cons(i64 %a0, i64 %a2)
  %t2575 = load i64, ptr @"scheme.base:*winds*"
  %t2576 = call i64 @rt_cons(i64 %t2574, i64 %t2575)
  %t2577 = call i64 @rt_root(i64 %t2576)
  store i64 %t2577, ptr @"scheme.base:*winds*"
  %t2578 = call ptr @rt_alloc_words(i64 2)
  %t2579 = ptrtoint ptr %t2578 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_658" to i64), ptr %t2578
  %t2580 = getelementptr i64, ptr %t2578, i64 1
  store i64 %a2, ptr %t2580
  %t2581 = or i64 %t2579, 4
  %t2582 = load i64, ptr @"scheme.base:call-with-values"
  call void @rt_check_callable(i64 %t2582)
  %t2583 = and i64 %t2582, -8
  %t2584 = inttoptr i64 %t2583 to ptr
  %t2585 = load i64, ptr %t2584
  %t2586 = inttoptr i64 %t2585 to ptr
  %t2587 = musttail call fastcc i64 %t2586(i64 %t2582, i64 2, i64 %a1, i64 %t2581, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2587
}

define fastcc i64 @"scheme.base:code_667"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2592 = icmp sge i64 %argc, 0
  br i1 %t2592, label %argok636, label %arityerr635
arityerr635:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok636:
  %t2593 = call ptr @rt_alloc_words(i64 8)
  %t2594 = getelementptr i64, ptr %t2593, i64 0
  store i64 %a0, ptr %t2594
  %t2595 = getelementptr i64, ptr %t2593, i64 1
  store i64 %a1, ptr %t2595
  %t2596 = getelementptr i64, ptr %t2593, i64 2
  store i64 %a2, ptr %t2596
  %t2597 = getelementptr i64, ptr %t2593, i64 3
  store i64 %a3, ptr %t2597
  %t2598 = getelementptr i64, ptr %t2593, i64 4
  store i64 %a4, ptr %t2598
  %t2599 = getelementptr i64, ptr %t2593, i64 5
  store i64 %a5, ptr %t2599
  %t2600 = getelementptr i64, ptr %t2593, i64 6
  store i64 %a6, ptr %t2600
  %t2601 = getelementptr i64, ptr %t2593, i64 7
  store i64 %a7, ptr %t2601
  %t2602 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t2593, ptr %overflow)
  %t2603 = and i64 %self, -8
  %t2604 = inttoptr i64 %t2603 to ptr
  %t2605 = getelementptr i64, ptr %t2604, i64 1
  %t2606 = load i64, ptr %t2605
  %t2607 = call i64 @rt_escape_live_p(i64 %t2606)
  %t2608 = icmp ne i64 %t2607, 1
  br i1 %t2608, label %then637, label %else638
then637:
  %t2609 = and i64 %self, -8
  %t2610 = inttoptr i64 %t2609 to ptr
  %t2611 = getelementptr i64, ptr %t2610, i64 2
  %t2612 = load i64, ptr %t2611
  %t2613 = load i64, ptr @"scheme.base:%unwind-to"
  call void @rt_check_callable(i64 %t2613)
  %t2614 = and i64 %t2613, -8
  %t2615 = inttoptr i64 %t2614 to ptr
  %t2616 = load i64, ptr %t2615
  %t2617 = inttoptr i64 %t2616 to ptr
  %t2618 = call fastcc i64%t2617(i64 %t2613, i64 1, i64 %t2612, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2619 = and i64 %self, -8
  %t2620 = inttoptr i64 %t2619 to ptr
  %t2621 = getelementptr i64, ptr %t2620, i64 1
  %t2622 = load i64, ptr %t2621
  %t2623 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t2623)
  %t2624 = and i64 %t2623, -8
  %t2625 = inttoptr i64 %t2624 to ptr
  %t2626 = load i64, ptr %t2625
  %t2627 = inttoptr i64 %t2626 to ptr
  %t2628 = call i64 @rt_list_length(i64 %t2602)
  %t2629 = add i64 0, %t2628
  %t2630 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t2602, i64 8)
  %t2642 = getelementptr i64, ptr %t2630, i64 0
  %t2634 = load i64, ptr %t2642
  %t2643 = getelementptr i64, ptr %t2630, i64 1
  %t2635 = load i64, ptr %t2643
  %t2644 = getelementptr i64, ptr %t2630, i64 2
  %t2636 = load i64, ptr %t2644
  %t2645 = getelementptr i64, ptr %t2630, i64 3
  %t2637 = load i64, ptr %t2645
  %t2646 = getelementptr i64, ptr %t2630, i64 4
  %t2638 = load i64, ptr %t2646
  %t2647 = getelementptr i64, ptr %t2630, i64 5
  %t2639 = load i64, ptr %t2647
  %t2648 = getelementptr i64, ptr %t2630, i64 6
  %t2640 = load i64, ptr %t2648
  %t2649 = getelementptr i64, ptr %t2630, i64 7
  %t2641 = load i64, ptr %t2649
  %t2631 = icmp sgt i64 %t2629, 8
  %t2632 = getelementptr i64, ptr %t2630, i64 8
  %t2633 = select i1 %t2631, ptr %t2632, ptr null
  %t2650 = call fastcc i64%t2627(i64 %t2623, i64 %t2629, i64 %t2634, i64 %t2635, i64 %t2636, i64 %t2637, i64 %t2638, i64 %t2639, i64 %t2640, i64 %t2641, ptr %t2633)
  %t2651 = call i64 @rt_escape_to(i64 %t2622, i64 %t2650)
  br label %merge639
else638:
  br label %merge639
merge639:
  %t2652 = phi i64 [ %t2651, %then637 ], [ 1, %else638 ]
  %t2653 = call i64 @rt_intern(ptr @.str.sym.17)
  %t2654 = call i64 @rt_make_string(ptr @.str.lit.18, i64 39)
  %t2655 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2655)
  %t2656 = and i64 %t2655, -8
  %t2657 = inttoptr i64 %t2656 to ptr
  %t2658 = load i64, ptr %t2657
  %t2659 = inttoptr i64 %t2658 to ptr
  %t2660 = musttail call fastcc i64 %t2659(i64 %t2655, i64 2, i64 %t2653, i64 %t2654, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2660
}

define fastcc i64 @"min-entry:$scheme.base$ccode_667"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2661 = and i64 %self, -8
  %t2662 = inttoptr i64 %t2661 to ptr
  %t2663 = getelementptr i64, ptr %t2662, i64 1
  %t2664 = load i64, ptr %t2663
  %t2665 = call i64 @rt_escape_live_p(i64 %t2664)
  %t2666 = icmp ne i64 %t2665, 1
  br i1 %t2666, label %then640, label %else641
then640:
  %t2667 = and i64 %self, -8
  %t2668 = inttoptr i64 %t2667 to ptr
  %t2669 = getelementptr i64, ptr %t2668, i64 2
  %t2670 = load i64, ptr %t2669
  %t2671 = load i64, ptr @"scheme.base:%unwind-to"
  call void @rt_check_callable(i64 %t2671)
  %t2672 = and i64 %t2671, -8
  %t2673 = inttoptr i64 %t2672 to ptr
  %t2674 = load i64, ptr %t2673
  %t2675 = inttoptr i64 %t2674 to ptr
  %t2676 = call fastcc i64%t2675(i64 %t2671, i64 1, i64 %t2670, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2677 = and i64 %self, -8
  %t2678 = inttoptr i64 %t2677 to ptr
  %t2679 = getelementptr i64, ptr %t2678, i64 1
  %t2680 = load i64, ptr %t2679
  %t2681 = load i64, ptr @"scheme.base:values"
  call void @rt_check_callable(i64 %t2681)
  %t2682 = and i64 %t2681, -8
  %t2683 = inttoptr i64 %t2682 to ptr
  %t2684 = load i64, ptr %t2683
  %t2685 = inttoptr i64 %t2684 to ptr
  %t2686 = call i64 @rt_list_length(i64 2)
  %t2687 = add i64 0, %t2686
  %t2688 = call ptr @rt_apply_argv(i64 0, ptr null, i64 2, i64 8)
  %t2700 = getelementptr i64, ptr %t2688, i64 0
  %t2692 = load i64, ptr %t2700
  %t2701 = getelementptr i64, ptr %t2688, i64 1
  %t2693 = load i64, ptr %t2701
  %t2702 = getelementptr i64, ptr %t2688, i64 2
  %t2694 = load i64, ptr %t2702
  %t2703 = getelementptr i64, ptr %t2688, i64 3
  %t2695 = load i64, ptr %t2703
  %t2704 = getelementptr i64, ptr %t2688, i64 4
  %t2696 = load i64, ptr %t2704
  %t2705 = getelementptr i64, ptr %t2688, i64 5
  %t2697 = load i64, ptr %t2705
  %t2706 = getelementptr i64, ptr %t2688, i64 6
  %t2698 = load i64, ptr %t2706
  %t2707 = getelementptr i64, ptr %t2688, i64 7
  %t2699 = load i64, ptr %t2707
  %t2689 = icmp sgt i64 %t2687, 8
  %t2690 = getelementptr i64, ptr %t2688, i64 8
  %t2691 = select i1 %t2689, ptr %t2690, ptr null
  %t2708 = call fastcc i64%t2685(i64 %t2681, i64 %t2687, i64 %t2692, i64 %t2693, i64 %t2694, i64 %t2695, i64 %t2696, i64 %t2697, i64 %t2698, i64 %t2699, ptr %t2691)
  %t2709 = call i64 @rt_escape_to(i64 %t2680, i64 %t2708)
  br label %merge642
else641:
  br label %merge642
merge642:
  %t2710 = phi i64 [ %t2709, %then640 ], [ 1, %else641 ]
  %t2711 = call i64 @rt_intern(ptr @.str.sym.17)
  %t2712 = call i64 @rt_make_string(ptr @.str.lit.19, i64 39)
  %t2713 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2713)
  %t2714 = and i64 %t2713, -8
  %t2715 = inttoptr i64 %t2714 to ptr
  %t2716 = load i64, ptr %t2715
  %t2717 = inttoptr i64 %t2716 to ptr
  %t2718 = musttail call fastcc i64 %t2717(i64 %t2713, i64 2, i64 %t2711, i64 %t2712, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2718
}

define fastcc i64 @"scheme.base:code_665"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2719 = icmp eq i64 %argc, 0
  br i1 %t2719, label %argok644, label %arityerr643
arityerr643:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok644:
  %t2720 = call i64 @rt_escape_frame()
  %t2721 = and i64 %self, -8
  %t2722 = inttoptr i64 %t2721 to ptr
  %t2723 = getelementptr i64, ptr %t2722, i64 2
  %t2724 = load i64, ptr %t2723
  %t2725 = call ptr @rt_alloc_words(i64 3)
  %t2726 = ptrtoint ptr %t2725 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_667" to i64), ptr %t2725
  %t2727 = getelementptr i64, ptr %t2725, i64 1
  store i64 %t2720, ptr %t2727
  %t2728 = getelementptr i64, ptr %t2725, i64 2
  store i64 %t2724, ptr %t2728
  %t2729 = or i64 %t2726, 4
  %t2730 = and i64 %self, -8
  %t2731 = inttoptr i64 %t2730 to ptr
  %t2732 = getelementptr i64, ptr %t2731, i64 1
  %t2733 = load i64, ptr %t2732
  call void @rt_check_callable(i64 %t2733)
  %t2734 = and i64 %t2733, -8
  %t2735 = inttoptr i64 %t2734 to ptr
  %t2736 = load i64, ptr %t2735
  %t2737 = inttoptr i64 %t2736 to ptr
  %t2738 = musttail call fastcc i64 %t2737(i64 %t2733, i64 1, i64 %t2729, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2738
}

define fastcc i64 @"scheme.base:code:call-with-current-continuation"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2739 = icmp eq i64 %argc, 1
  br i1 %t2739, label %argok646, label %arityerr645
arityerr645:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok646:
  %t2740 = load i64, ptr @"scheme.base:*winds*"
  %t2741 = call ptr @rt_alloc_words(i64 3)
  %t2742 = ptrtoint ptr %t2741 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_665" to i64), ptr %t2741
  %t2743 = getelementptr i64, ptr %t2741, i64 1
  store i64 %a0, ptr %t2743
  %t2744 = getelementptr i64, ptr %t2741, i64 2
  store i64 %t2740, ptr %t2744
  %t2745 = or i64 %t2742, 4
  %t2746 = call i64 @rt_run_guarded(ptr @__apply0, i64 %t2745)
  %t2747 = call i64 @rt_cdr(i64 %t2746)
  ret i64 %t2747
}

define fastcc i64 @"scheme.base:code:call/cc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2752 = icmp eq i64 %argc, 1
  br i1 %t2752, label %argok648, label %arityerr647
arityerr647:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok648:
  %t2753 = load i64, ptr @"scheme.base:call-with-current-continuation"
  call void @rt_check_callable(i64 %t2753)
  %t2754 = and i64 %t2753, -8
  %t2755 = inttoptr i64 %t2754 to ptr
  %t2756 = load i64, ptr %t2755
  %t2757 = inttoptr i64 %t2756 to ptr
  %t2758 = musttail call fastcc i64 %t2757(i64 %t2753, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2758
}

define fastcc i64 @"scheme.base:code_675"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2763 = icmp eq i64 %argc, 0
  br i1 %t2763, label %argok650, label %arityerr649
arityerr649:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok650:
  %t2764 = and i64 %self, -8
  %t2765 = inttoptr i64 %t2764 to ptr
  %t2766 = getelementptr i64, ptr %t2765, i64 1
  %t2767 = load i64, ptr %t2766
  %t2768 = and i64 %self, -8
  %t2769 = inttoptr i64 %t2768 to ptr
  %t2770 = getelementptr i64, ptr %t2769, i64 2
  %t2771 = load i64, ptr %t2770
  %t2772 = call i64 @rt_cons(i64 %t2767, i64 %t2771)
  %t2773 = call i64 @rt_root(i64 %t2772)
  store i64 %t2773, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code_677"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2774 = icmp eq i64 %argc, 0
  br i1 %t2774, label %argok652, label %arityerr651
arityerr651:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok652:
  %t2775 = and i64 %self, -8
  %t2776 = inttoptr i64 %t2775 to ptr
  %t2777 = getelementptr i64, ptr %t2776, i64 1
  %t2778 = load i64, ptr %t2777
  %t2779 = call i64 @rt_root(i64 %t2778)
  store i64 %t2779, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code:with-exception-handler"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2780 = icmp eq i64 %argc, 2
  br i1 %t2780, label %argok654, label %arityerr653
arityerr653:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok654:
  %t2781 = load i64, ptr @"scheme.base:*handlers*"
  %t2782 = call ptr @rt_alloc_words(i64 3)
  %t2783 = ptrtoint ptr %t2782 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_675" to i64), ptr %t2782
  %t2784 = getelementptr i64, ptr %t2782, i64 1
  store i64 %a0, ptr %t2784
  %t2785 = getelementptr i64, ptr %t2782, i64 2
  store i64 %t2781, ptr %t2785
  %t2786 = or i64 %t2783, 4
  %t2787 = call ptr @rt_alloc_words(i64 2)
  %t2788 = ptrtoint ptr %t2787 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_677" to i64), ptr %t2787
  %t2789 = getelementptr i64, ptr %t2787, i64 1
  store i64 %t2781, ptr %t2789
  %t2790 = or i64 %t2788, 4
  %t2791 = load i64, ptr @"scheme.base:dynamic-wind"
  call void @rt_check_callable(i64 %t2791)
  %t2792 = and i64 %t2791, -8
  %t2793 = inttoptr i64 %t2792 to ptr
  %t2794 = load i64, ptr %t2793
  %t2795 = inttoptr i64 %t2794 to ptr
  %t2796 = musttail call fastcc i64 %t2795(i64 %t2791, i64 3, i64 %t2786, i64 %a1, i64 %t2790, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2796
}

define fastcc i64 @"scheme.base:code:raise"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2801 = icmp eq i64 %argc, 1
  br i1 %t2801, label %argok656, label %arityerr655
arityerr655:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok656:
  %t2802 = load i64, ptr @"scheme.base:*handlers*"
  %t2803 = call i64 @rt_null_p(i64 %t2802)
  %t2804 = icmp ne i64 %t2803, 1
  br i1 %t2804, label %then657, label %else658
then657:
  %t2805 = call i64 @rt_raise(i64 %a0)
  ret i64 %t2805
else658:
  %t2806 = load i64, ptr @"scheme.base:*handlers*"
  %t2807 = call i64 @rt_car(i64 %t2806)
  %t2808 = load i64, ptr @"scheme.base:*handlers*"
  %t2809 = load i64, ptr @"scheme.base:*handlers*"
  %t2810 = call i64 @rt_cdr(i64 %t2809)
  %t2811 = call i64 @rt_root(i64 %t2810)
  store i64 %t2811, ptr @"scheme.base:*handlers*"
  call void @rt_check_callable(i64 %t2807)
  %t2812 = and i64 %t2807, -8
  %t2813 = inttoptr i64 %t2812 to ptr
  %t2814 = load i64, ptr %t2813
  %t2815 = inttoptr i64 %t2814 to ptr
  %t2816 = call fastcc i64%t2815(i64 %t2807, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t2817 = load i64, ptr @"scheme.base:*handlers*"
  %t2818 = call i64 @rt_null_p(i64 %t2817)
  %t2819 = icmp ne i64 %t2818, 1
  br i1 %t2819, label %then659, label %else660
then659:
  %t2820 = call i64 @rt_root(i64 %t2808)
  store i64 %t2820, ptr @"scheme.base:*handlers*"
  %t2821 = call i64 @rt_raise(i64 %a0)
  ret i64 %t2821
else660:
  %t2822 = call i64 @rt_make_string(ptr @.str.lit.20, i64 43)
  %t2823 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t2823)
  %t2824 = and i64 %t2823, -8
  %t2825 = inttoptr i64 %t2824 to ptr
  %t2826 = load i64, ptr %t2825
  %t2827 = inttoptr i64 %t2826 to ptr
  %t2828 = musttail call fastcc i64 %t2827(i64 %t2823, i64 2, i64 %t2822, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2828
}

define fastcc i64 @"scheme.base:code_687"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2833 = icmp eq i64 %argc, 0
  br i1 %t2833, label %argok662, label %arityerr661
arityerr661:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok662:
  %t2834 = and i64 %self, -8
  %t2835 = inttoptr i64 %t2834 to ptr
  %t2836 = getelementptr i64, ptr %t2835, i64 1
  %t2837 = load i64, ptr %t2836
  %t2838 = call i64 @rt_cdr(i64 %t2837)
  %t2839 = call i64 @rt_root(i64 %t2838)
  store i64 %t2839, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code_689"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2840 = icmp eq i64 %argc, 0
  br i1 %t2840, label %argok664, label %arityerr663
arityerr663:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok664:
  %t2841 = and i64 %self, -8
  %t2842 = inttoptr i64 %t2841 to ptr
  %t2843 = getelementptr i64, ptr %t2842, i64 2
  %t2844 = load i64, ptr %t2843
  %t2845 = and i64 %self, -8
  %t2846 = inttoptr i64 %t2845 to ptr
  %t2847 = getelementptr i64, ptr %t2846, i64 1
  %t2848 = load i64, ptr %t2847
  call void @rt_check_callable(i64 %t2848)
  %t2849 = and i64 %t2848, -8
  %t2850 = inttoptr i64 %t2849 to ptr
  %t2851 = load i64, ptr %t2850
  %t2852 = inttoptr i64 %t2851 to ptr
  %t2853 = musttail call fastcc i64 %t2852(i64 %t2848, i64 1, i64 %t2844, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2853
}

define fastcc i64 @"scheme.base:code_691"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2854 = icmp eq i64 %argc, 0
  br i1 %t2854, label %argok666, label %arityerr665
arityerr665:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok666:
  %t2855 = and i64 %self, -8
  %t2856 = inttoptr i64 %t2855 to ptr
  %t2857 = getelementptr i64, ptr %t2856, i64 1
  %t2858 = load i64, ptr %t2857
  %t2859 = call i64 @rt_root(i64 %t2858)
  store i64 %t2859, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define fastcc i64 @"scheme.base:code:raise-continuable"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2860 = icmp eq i64 %argc, 1
  br i1 %t2860, label %argok668, label %arityerr667
arityerr667:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok668:
  %t2861 = load i64, ptr @"scheme.base:*handlers*"
  %t2862 = call i64 @rt_null_p(i64 %t2861)
  %t2863 = icmp ne i64 %t2862, 1
  br i1 %t2863, label %then669, label %else670
then669:
  %t2864 = call i64 @rt_raise(i64 %a0)
  ret i64 %t2864
else670:
  %t2865 = load i64, ptr @"scheme.base:*handlers*"
  %t2866 = call i64 @rt_car(i64 %t2865)
  %t2867 = load i64, ptr @"scheme.base:*handlers*"
  %t2868 = call ptr @rt_alloc_words(i64 2)
  %t2869 = ptrtoint ptr %t2868 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_687" to i64), ptr %t2868
  %t2870 = getelementptr i64, ptr %t2868, i64 1
  store i64 %t2867, ptr %t2870
  %t2871 = or i64 %t2869, 4
  %t2872 = call ptr @rt_alloc_words(i64 3)
  %t2873 = ptrtoint ptr %t2872 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_689" to i64), ptr %t2872
  %t2874 = getelementptr i64, ptr %t2872, i64 1
  store i64 %t2866, ptr %t2874
  %t2875 = getelementptr i64, ptr %t2872, i64 2
  store i64 %a0, ptr %t2875
  %t2876 = or i64 %t2873, 4
  %t2877 = call ptr @rt_alloc_words(i64 2)
  %t2878 = ptrtoint ptr %t2877 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_691" to i64), ptr %t2877
  %t2879 = getelementptr i64, ptr %t2877, i64 1
  store i64 %t2867, ptr %t2879
  %t2880 = or i64 %t2878, 4
  %t2881 = load i64, ptr @"scheme.base:dynamic-wind"
  call void @rt_check_callable(i64 %t2881)
  %t2882 = and i64 %t2881, -8
  %t2883 = inttoptr i64 %t2882 to ptr
  %t2884 = load i64, ptr %t2883
  %t2885 = inttoptr i64 %t2884 to ptr
  %t2886 = musttail call fastcc i64 %t2885(i64 %t2881, i64 3, i64 %t2871, i64 %t2876, i64 %t2880, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2886
}

define fastcc i64 @"scheme.base:code:features"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2891 = icmp eq i64 %argc, 0
  br i1 %t2891, label %argok672, label %arityerr671
arityerr671:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok672:
  %t2892 = call i64 @rt_cons(i64 17, i64 17)
  %t2893 = call i64 @rt_intern(ptr @.str.sym.21)
  %t2894 = call i64 @rt_set_car(i64 %t2892, i64 %t2893)
  %t2895 = call i64 @rt_cons(i64 17, i64 17)
  %t2896 = call i64 @rt_intern(ptr @.str.sym.22)
  %t2897 = call i64 @rt_set_car(i64 %t2895, i64 %t2896)
  %t2898 = call i64 @rt_cons(i64 17, i64 17)
  %t2899 = call i64 @rt_intern(ptr @.str.sym.23)
  %t2900 = call i64 @rt_set_car(i64 %t2898, i64 %t2899)
  %t2901 = call i64 @rt_cons(i64 17, i64 17)
  %t2902 = call i64 @rt_intern(ptr @.str.sym.24)
  %t2903 = call i64 @rt_set_car(i64 %t2901, i64 %t2902)
  %t2904 = call i64 @rt_cons(i64 17, i64 17)
  %t2905 = call i64 @rt_intern(ptr @.str.sym.25)
  %t2906 = call i64 @rt_set_car(i64 %t2904, i64 %t2905)
  %t2907 = call i64 @rt_cons(i64 17, i64 17)
  %t2908 = call i64 @rt_intern(ptr @.str.sym.26)
  %t2909 = call i64 @rt_set_car(i64 %t2907, i64 %t2908)
  %t2910 = call i64 @rt_cons(i64 17, i64 17)
  %t2911 = call i64 @rt_intern(ptr @.str.sym.27)
  %t2912 = call i64 @rt_set_car(i64 %t2910, i64 %t2911)
  %t2913 = call i64 @rt_cons(i64 17, i64 17)
  %t2914 = call i64 @rt_intern(ptr @.str.sym.28)
  %t2915 = call i64 @rt_set_car(i64 %t2913, i64 %t2914)
  %t2916 = call i64 @rt_cons(i64 17, i64 17)
  %t2917 = call i64 @rt_intern(ptr @.str.sym.29)
  %t2918 = call i64 @rt_set_car(i64 %t2916, i64 %t2917)
  %t2919 = call i64 @rt_cons(i64 17, i64 17)
  %t2920 = call i64 @rt_intern(ptr @.str.sym.30)
  %t2921 = call i64 @rt_set_car(i64 %t2919, i64 %t2920)
  %t2922 = call i64 @rt_cons(i64 17, i64 17)
  %t2923 = call i64 @rt_intern(ptr @.str.sym.31)
  %t2924 = call i64 @rt_set_car(i64 %t2922, i64 %t2923)
  %t2925 = call i64 @rt_cons(i64 17, i64 17)
  %t2926 = call i64 @rt_intern(ptr @.str.sym.32)
  %t2927 = call i64 @rt_set_car(i64 %t2925, i64 %t2926)
  %t2928 = call i64 @rt_set_cdr(i64 %t2925, i64 2)
  %t2929 = call i64 @rt_set_cdr(i64 %t2922, i64 %t2925)
  %t2930 = call i64 @rt_set_cdr(i64 %t2919, i64 %t2922)
  %t2931 = call i64 @rt_set_cdr(i64 %t2916, i64 %t2919)
  %t2932 = call i64 @rt_set_cdr(i64 %t2913, i64 %t2916)
  %t2933 = call i64 @rt_set_cdr(i64 %t2910, i64 %t2913)
  %t2934 = call i64 @rt_set_cdr(i64 %t2907, i64 %t2910)
  %t2935 = call i64 @rt_set_cdr(i64 %t2904, i64 %t2907)
  %t2936 = call i64 @rt_set_cdr(i64 %t2901, i64 %t2904)
  %t2937 = call i64 @rt_set_cdr(i64 %t2898, i64 %t2901)
  %t2938 = call i64 @rt_set_cdr(i64 %t2895, i64 %t2898)
  %t2939 = call i64 @rt_set_cdr(i64 %t2892, i64 %t2895)
  %t2940 = load i64, ptr @"scheme.base:list-copy"
  call void @rt_check_callable(i64 %t2940)
  %t2941 = and i64 %t2940, -8
  %t2942 = inttoptr i64 %t2941 to ptr
  %t2943 = load i64, ptr %t2942
  %t2944 = inttoptr i64 %t2943 to ptr
  %t2945 = musttail call fastcc i64 %t2944(i64 %t2940, i64 1, i64 %t2892, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t2945
}

define fastcc i64 @"scheme.base:code:error-object?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2950 = icmp eq i64 %argc, 1
  br i1 %t2950, label %argok674, label %arityerr673
arityerr673:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok674:
  %t2951 = call i64 @rt_error_object_p(i64 %a0)
  ret i64 %t2951
}

define fastcc i64 @"scheme.base:code:error-object-message"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2956 = icmp eq i64 %argc, 1
  br i1 %t2956, label %argok676, label %arityerr675
arityerr675:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok676:
  %t2957 = call i64 @rt_error_object_message(i64 %a0)
  ret i64 %t2957
}

define fastcc i64 @"scheme.base:code:error-object-irritants"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2962 = icmp eq i64 %argc, 1
  br i1 %t2962, label %argok678, label %arityerr677
arityerr677:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok678:
  %t2963 = call i64 @rt_error_object_irritants(i64 %a0)
  ret i64 %t2963
}

define fastcc i64 @"scheme.base:code:read-error?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2968 = icmp eq i64 %argc, 1
  br i1 %t2968, label %argok680, label %arityerr679
arityerr679:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok680:
  %t2969 = call i64 @rt_error_object_p(i64 %a0)
  %t2970 = icmp ne i64 %t2969, 1
  br i1 %t2970, label %then681, label %else682
then681:
  %t2971 = call i64 @rt_error_object_kind(i64 %a0)
  %t2972 = call i64 @rt_intern(ptr @.str.sym.16)
  %t2973 = call i64 @rt_eq_p(i64 %t2971, i64 %t2972)
  ret i64 %t2973
else682:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:file-error?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2978 = icmp eq i64 %argc, 1
  br i1 %t2978, label %argok684, label %arityerr683
arityerr683:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok684:
  %t2979 = call i64 @rt_error_object_p(i64 %a0)
  %t2980 = icmp ne i64 %t2979, 1
  br i1 %t2980, label %then685, label %else686
then685:
  %t2981 = call i64 @rt_error_object_kind(i64 %a0)
  %t2982 = call i64 @rt_intern(ptr @.str.sym.33)
  %t2983 = call i64 @rt_eq_p(i64 %t2981, i64 %t2982)
  ret i64 %t2983
else686:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_716"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2988 = icmp eq i64 %argc, 1
  br i1 %t2988, label %argok688, label %arityerr687
arityerr687:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok688:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_718"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2989 = icmp eq i64 %argc, 1
  br i1 %t2989, label %argok690, label %arityerr689
arityerr689:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok690:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_720"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t2990 = icmp sge i64 %argc, 0
  br i1 %t2990, label %argok692, label %arityerr691
arityerr691:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok692:
  %t2991 = call ptr @rt_alloc_words(i64 8)
  %t2992 = getelementptr i64, ptr %t2991, i64 0
  store i64 %a0, ptr %t2992
  %t2993 = getelementptr i64, ptr %t2991, i64 1
  store i64 %a1, ptr %t2993
  %t2994 = getelementptr i64, ptr %t2991, i64 2
  store i64 %a2, ptr %t2994
  %t2995 = getelementptr i64, ptr %t2991, i64 3
  store i64 %a3, ptr %t2995
  %t2996 = getelementptr i64, ptr %t2991, i64 4
  store i64 %a4, ptr %t2996
  %t2997 = getelementptr i64, ptr %t2991, i64 5
  store i64 %a5, ptr %t2997
  %t2998 = getelementptr i64, ptr %t2991, i64 6
  store i64 %a6, ptr %t2998
  %t2999 = getelementptr i64, ptr %t2991, i64 7
  store i64 %a7, ptr %t2999
  %t3000 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t2991, ptr %overflow)
  %t3001 = call i64 @rt_null_p(i64 %t3000)
  %t3002 = icmp ne i64 %t3001, 1
  br i1 %t3002, label %then693, label %else694
then693:
  %t3003 = and i64 %self, -8
  %t3004 = inttoptr i64 %t3003 to ptr
  %t3005 = getelementptr i64, ptr %t3004, i64 1
  %t3006 = load i64, ptr %t3005
  %t3007 = call i64 @rt_vector_ref(i64 %t3006, i64 0)
  ret i64 %t3007
else694:
  %t3008 = call i64 @rt_cdr(i64 %t3000)
  %t3009 = call i64 @rt_null_p(i64 %t3008)
  %t3010 = icmp ne i64 %t3009, 1
  br i1 %t3010, label %then695, label %else696
then695:
  %t3011 = and i64 %self, -8
  %t3012 = inttoptr i64 %t3011 to ptr
  %t3013 = getelementptr i64, ptr %t3012, i64 1
  %t3014 = load i64, ptr %t3013
  %t3015 = call i64 @rt_car(i64 %t3000)
  %t3016 = and i64 %self, -8
  %t3017 = inttoptr i64 %t3016 to ptr
  %t3018 = getelementptr i64, ptr %t3017, i64 2
  %t3019 = load i64, ptr %t3018
  call void @rt_check_callable(i64 %t3019)
  %t3020 = and i64 %t3019, -8
  %t3021 = inttoptr i64 %t3020 to ptr
  %t3022 = load i64, ptr %t3021
  %t3023 = inttoptr i64 %t3022 to ptr
  %t3024 = call fastcc i64%t3023(i64 %t3019, i64 1, i64 %t3015, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3025 = call i64 @rt_vector_set(i64 %t3014, i64 0, i64 %t3024)
  ret i64 %t3025
else696:
  %t3026 = and i64 %self, -8
  %t3027 = inttoptr i64 %t3026 to ptr
  %t3028 = getelementptr i64, ptr %t3027, i64 1
  %t3029 = load i64, ptr %t3028
  %t3030 = call i64 @rt_car(i64 %t3000)
  %t3031 = call i64 @rt_vector_set(i64 %t3029, i64 0, i64 %t3030)
  ret i64 %t3031
}

define fastcc i64 @"min-entry:$scheme.base$ccode_720"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3032 = call i64 @rt_null_p(i64 2)
  %t3033 = icmp ne i64 %t3032, 1
  br i1 %t3033, label %then697, label %else698
then697:
  %t3034 = and i64 %self, -8
  %t3035 = inttoptr i64 %t3034 to ptr
  %t3036 = getelementptr i64, ptr %t3035, i64 1
  %t3037 = load i64, ptr %t3036
  %t3038 = call i64 @rt_vector_ref(i64 %t3037, i64 0)
  ret i64 %t3038
else698:
  %t3039 = call i64 @rt_cdr(i64 2)
  %t3040 = call i64 @rt_null_p(i64 %t3039)
  %t3041 = icmp ne i64 %t3040, 1
  br i1 %t3041, label %then699, label %else700
then699:
  %t3042 = and i64 %self, -8
  %t3043 = inttoptr i64 %t3042 to ptr
  %t3044 = getelementptr i64, ptr %t3043, i64 1
  %t3045 = load i64, ptr %t3044
  %t3046 = call i64 @rt_car(i64 2)
  %t3047 = and i64 %self, -8
  %t3048 = inttoptr i64 %t3047 to ptr
  %t3049 = getelementptr i64, ptr %t3048, i64 2
  %t3050 = load i64, ptr %t3049
  call void @rt_check_callable(i64 %t3050)
  %t3051 = and i64 %t3050, -8
  %t3052 = inttoptr i64 %t3051 to ptr
  %t3053 = load i64, ptr %t3052
  %t3054 = inttoptr i64 %t3053 to ptr
  %t3055 = call fastcc i64%t3054(i64 %t3050, i64 1, i64 %t3046, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3056 = call i64 @rt_vector_set(i64 %t3045, i64 0, i64 %t3055)
  ret i64 %t3056
else700:
  %t3057 = and i64 %self, -8
  %t3058 = inttoptr i64 %t3057 to ptr
  %t3059 = getelementptr i64, ptr %t3058, i64 1
  %t3060 = load i64, ptr %t3059
  %t3061 = call i64 @rt_car(i64 2)
  %t3062 = call i64 @rt_vector_set(i64 %t3060, i64 0, i64 %t3061)
  ret i64 %t3062
}

define fastcc i64 @"scheme.base:code:make-parameter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3063 = icmp sge i64 %argc, 1
  br i1 %t3063, label %argok702, label %arityerr701
arityerr701:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok702:
  %t3064 = call ptr @rt_alloc_words(i64 8)
  %t3065 = getelementptr i64, ptr %t3064, i64 0
  store i64 %a0, ptr %t3065
  %t3066 = getelementptr i64, ptr %t3064, i64 1
  store i64 %a1, ptr %t3066
  %t3067 = getelementptr i64, ptr %t3064, i64 2
  store i64 %a2, ptr %t3067
  %t3068 = getelementptr i64, ptr %t3064, i64 3
  store i64 %a3, ptr %t3068
  %t3069 = getelementptr i64, ptr %t3064, i64 4
  store i64 %a4, ptr %t3069
  %t3070 = getelementptr i64, ptr %t3064, i64 5
  store i64 %a5, ptr %t3070
  %t3071 = getelementptr i64, ptr %t3064, i64 6
  store i64 %a6, ptr %t3071
  %t3072 = getelementptr i64, ptr %t3064, i64 7
  store i64 %a7, ptr %t3072
  %t3073 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t3064, ptr %overflow)
  %t3074 = call i64 @rt_null_p(i64 %t3073)
  %t3075 = icmp ne i64 %t3074, 1
  br i1 %t3075, label %then703, label %else704
then703:
  %t3076 = call ptr @rt_alloc_words(i64 1)
  %t3077 = ptrtoint ptr %t3076 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_716" to i64), ptr %t3076
  %t3078 = or i64 %t3077, 4
  br label %merge705
else704:
  %t3079 = call i64 @rt_car(i64 %t3073)
  br label %merge705
merge705:
  %t3080 = phi i64 [ %t3078, %then703 ], [ %t3079, %else704 ]
  %t3081 = call i64 @rt_make_vector(i64 8, i64 0)
  %t3082 = call i64 @rt_null_p(i64 %t3073)
  %t3083 = icmp ne i64 %t3082, 1
  br i1 %t3083, label %then706, label %else707
then706:
  %t3084 = call ptr @rt_alloc_words(i64 1)
  %t3085 = ptrtoint ptr %t3084 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_718" to i64), ptr %t3084
  %t3086 = or i64 %t3085, 4
  br label %merge708
else707:
  %t3087 = call i64 @rt_car(i64 %t3073)
  br label %merge708
merge708:
  %t3088 = phi i64 [ %t3086, %then706 ], [ %t3087, %else707 ]
  call void @rt_check_callable(i64 %t3088)
  %t3089 = and i64 %t3088, -8
  %t3090 = inttoptr i64 %t3089 to ptr
  %t3091 = load i64, ptr %t3090
  %t3092 = inttoptr i64 %t3091 to ptr
  %t3093 = call fastcc i64%t3092(i64 %t3088, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3094 = call i64 @rt_vector_set(i64 %t3081, i64 0, i64 %t3093)
  %t3095 = call ptr @rt_alloc_words(i64 3)
  %t3096 = ptrtoint ptr %t3095 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_720" to i64), ptr %t3095
  %t3097 = getelementptr i64, ptr %t3095, i64 1
  store i64 %t3081, ptr %t3097
  %t3098 = getelementptr i64, ptr %t3095, i64 2
  store i64 %t3080, ptr %t3098
  %t3099 = or i64 %t3096, 4
  ret i64 %t3099
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cmake-parameter"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3100 = call i64 @rt_null_p(i64 2)
  %t3101 = icmp ne i64 %t3100, 1
  br i1 %t3101, label %then709, label %else710
then709:
  %t3102 = call ptr @rt_alloc_words(i64 1)
  %t3103 = ptrtoint ptr %t3102 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_716" to i64), ptr %t3102
  %t3104 = or i64 %t3103, 4
  br label %merge711
else710:
  %t3105 = call i64 @rt_car(i64 2)
  br label %merge711
merge711:
  %t3106 = phi i64 [ %t3104, %then709 ], [ %t3105, %else710 ]
  %t3107 = call i64 @rt_make_vector(i64 8, i64 0)
  %t3108 = call i64 @rt_null_p(i64 2)
  %t3109 = icmp ne i64 %t3108, 1
  br i1 %t3109, label %then712, label %else713
then712:
  %t3110 = call ptr @rt_alloc_words(i64 1)
  %t3111 = ptrtoint ptr %t3110 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_718" to i64), ptr %t3110
  %t3112 = or i64 %t3111, 4
  br label %merge714
else713:
  %t3113 = call i64 @rt_car(i64 2)
  br label %merge714
merge714:
  %t3114 = phi i64 [ %t3112, %then712 ], [ %t3113, %else713 ]
  call void @rt_check_callable(i64 %t3114)
  %t3115 = and i64 %t3114, -8
  %t3116 = inttoptr i64 %t3115 to ptr
  %t3117 = load i64, ptr %t3116
  %t3118 = inttoptr i64 %t3117 to ptr
  %t3119 = call fastcc i64%t3118(i64 %t3114, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3120 = call i64 @rt_vector_set(i64 %t3107, i64 0, i64 %t3119)
  %t3121 = call ptr @rt_alloc_words(i64 3)
  %t3122 = ptrtoint ptr %t3121 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_720" to i64), ptr %t3121
  %t3123 = getelementptr i64, ptr %t3121, i64 1
  store i64 %t3107, ptr %t3123
  %t3124 = getelementptr i64, ptr %t3121, i64 2
  store i64 %t3106, ptr %t3124
  %t3125 = or i64 %t3122, 4
  ret i64 %t3125
}

define fastcc i64 @"scheme.base:code_732"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3130 = icmp eq i64 %argc, 1
  br i1 %t3130, label %argok716, label %arityerr715
arityerr715:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok716:
  call void @rt_check_callable(i64 %a0)
  %t3131 = and i64 %a0, -8
  %t3132 = inttoptr i64 %t3131 to ptr
  %t3133 = load i64, ptr %t3132
  %t3134 = inttoptr i64 %t3133 to ptr
  %t3135 = musttail call fastcc i64 %t3134(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3135
}

define fastcc i64 @"scheme.base:code_736"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3136 = icmp eq i64 %argc, 2
  br i1 %t3136, label %argok718, label %arityerr717
arityerr717:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok718:
  call void @rt_check_callable(i64 %a0)
  %t3137 = and i64 %a0, -8
  %t3138 = inttoptr i64 %t3137 to ptr
  %t3139 = load i64, ptr %t3138
  %t3140 = inttoptr i64 %t3139 to ptr
  %t3141 = musttail call fastcc i64 %t3140(i64 %a0, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3141
}

define fastcc i64 @"scheme.base:code_734"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3142 = icmp eq i64 %argc, 0
  br i1 %t3142, label %argok720, label %arityerr719
arityerr719:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok720:
  %t3143 = call ptr @rt_alloc_words(i64 1)
  %t3144 = ptrtoint ptr %t3143 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_736" to i64), ptr %t3143
  %t3145 = or i64 %t3144, 4
  %t3146 = and i64 %self, -8
  %t3147 = inttoptr i64 %t3146 to ptr
  %t3148 = getelementptr i64, ptr %t3147, i64 1
  %t3149 = load i64, ptr %t3148
  %t3150 = and i64 %self, -8
  %t3151 = inttoptr i64 %t3150 to ptr
  %t3152 = getelementptr i64, ptr %t3151, i64 2
  %t3153 = load i64, ptr %t3152
  %t3154 = load i64, ptr @"scheme.base:for-each"
  call void @rt_check_callable(i64 %t3154)
  %t3155 = and i64 %t3154, -8
  %t3156 = inttoptr i64 %t3155 to ptr
  %t3157 = load i64, ptr %t3156
  %t3158 = inttoptr i64 %t3157 to ptr
  %t3159 = musttail call fastcc i64 %t3158(i64 %t3154, i64 3, i64 %t3145, i64 %t3149, i64 %t3153, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3159
}

define fastcc i64 @"scheme.base:code_740"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3160 = icmp eq i64 %argc, 2
  br i1 %t3160, label %argok722, label %arityerr721
arityerr721:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok722:
  call void @rt_check_callable(i64 %a0)
  %t3161 = and i64 %a0, -8
  %t3162 = inttoptr i64 %t3161 to ptr
  %t3163 = load i64, ptr %t3162
  %t3164 = inttoptr i64 %t3163 to ptr
  %t3165 = musttail call fastcc i64 %t3164(i64 %a0, i64 2, i64 %a1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3165
}

define fastcc i64 @"scheme.base:code_738"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3166 = icmp eq i64 %argc, 0
  br i1 %t3166, label %argok724, label %arityerr723
arityerr723:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok724:
  %t3167 = call ptr @rt_alloc_words(i64 1)
  %t3168 = ptrtoint ptr %t3167 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_740" to i64), ptr %t3167
  %t3169 = or i64 %t3168, 4
  %t3170 = and i64 %self, -8
  %t3171 = inttoptr i64 %t3170 to ptr
  %t3172 = getelementptr i64, ptr %t3171, i64 1
  %t3173 = load i64, ptr %t3172
  %t3174 = and i64 %self, -8
  %t3175 = inttoptr i64 %t3174 to ptr
  %t3176 = getelementptr i64, ptr %t3175, i64 2
  %t3177 = load i64, ptr %t3176
  %t3178 = load i64, ptr @"scheme.base:for-each"
  call void @rt_check_callable(i64 %t3178)
  %t3179 = and i64 %t3178, -8
  %t3180 = inttoptr i64 %t3179 to ptr
  %t3181 = load i64, ptr %t3180
  %t3182 = inttoptr i64 %t3181 to ptr
  %t3183 = musttail call fastcc i64 %t3182(i64 %t3178, i64 3, i64 %t3169, i64 %t3173, i64 %t3177, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3183
}

define fastcc i64 @"scheme.base:code:with-parameters"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3184 = icmp eq i64 %argc, 3
  br i1 %t3184, label %argok726, label %arityerr725
arityerr725:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok726:
  %t3185 = call ptr @rt_alloc_words(i64 1)
  %t3186 = ptrtoint ptr %t3185 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_732" to i64), ptr %t3185
  %t3187 = or i64 %t3186, 4
  %t3188 = load i64, ptr @"scheme.base:map"
  call void @rt_check_callable(i64 %t3188)
  %t3189 = and i64 %t3188, -8
  %t3190 = inttoptr i64 %t3189 to ptr
  %t3191 = load i64, ptr %t3190
  %t3192 = inttoptr i64 %t3191 to ptr
  %t3193 = call fastcc i64%t3192(i64 %t3188, i64 2, i64 %t3187, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3194 = call ptr @rt_alloc_words(i64 3)
  %t3195 = ptrtoint ptr %t3194 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_734" to i64), ptr %t3194
  %t3196 = getelementptr i64, ptr %t3194, i64 1
  store i64 %a0, ptr %t3196
  %t3197 = getelementptr i64, ptr %t3194, i64 2
  store i64 %a1, ptr %t3197
  %t3198 = or i64 %t3195, 4
  %t3199 = call ptr @rt_alloc_words(i64 3)
  %t3200 = ptrtoint ptr %t3199 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_738" to i64), ptr %t3199
  %t3201 = getelementptr i64, ptr %t3199, i64 1
  store i64 %a0, ptr %t3201
  %t3202 = getelementptr i64, ptr %t3199, i64 2
  store i64 %t3193, ptr %t3202
  %t3203 = or i64 %t3200, 4
  %t3204 = load i64, ptr @"scheme.base:dynamic-wind"
  call void @rt_check_callable(i64 %t3204)
  %t3205 = and i64 %t3204, -8
  %t3206 = inttoptr i64 %t3205 to ptr
  %t3207 = load i64, ptr %t3206
  %t3208 = inttoptr i64 %t3207 to ptr
  %t3209 = musttail call fastcc i64 %t3208(i64 %t3204, i64 3, i64 %t3198, i64 %a2, i64 %t3203, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3209
}

define fastcc i64 @"scheme.base:code_748"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3214 = icmp eq i64 %argc, 2
  br i1 %t3214, label %argok728, label %arityerr727
arityerr727:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok728:
  %t3215 = call i64 @rt_null_p(i64 %a0)
  %t3216 = icmp ne i64 %t3215, 1
  br i1 %t3216, label %then729, label %else730
then729:
  %t3217 = and i64 %self, -8
  %t3218 = inttoptr i64 %t3217 to ptr
  %t3219 = getelementptr i64, ptr %t3218, i64 1
  %t3220 = load i64, ptr %t3219
  ret i64 %t3220
else730:
  %t3221 = and i64 %self, -8
  %t3222 = inttoptr i64 %t3221 to ptr
  %t3223 = getelementptr i64, ptr %t3222, i64 1
  %t3224 = load i64, ptr %t3223
  %t3225 = call i64 @rt_car(i64 %a0)
  %t3226 = call i64 @rt_vector_set(i64 %t3224, i64 %a1, i64 %t3225)
  %t3227 = call i64 @rt_cdr(i64 %a0)
  %t3228 = or i64 %a1, 8
  %t3229 = and i64 %t3228, 7
  %t3230 = icmp eq i64 %t3229, 0
  br i1 %t3230, label %fixfast731, label %fixslow732
fixfast731:
  %t3231 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t3232 = extractvalue {i64, i1} %t3231, 0
  %t3233 = extractvalue {i64, i1} %t3231, 1
  br i1 %t3233, label %fixslow732, label %fixmerge733
fixslow732:
  %t3234 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge733
fixmerge733:
  %t3235 = phi i64 [ %t3232, %fixfast731 ], [ %t3234, %fixslow732 ]
  %t3236 = musttail call fastcc i64 @"scheme.base:code_748"(i64 %self, i64 2, i64 %t3227, i64 %t3235, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3236
}

define fastcc i64 @"scheme.base:code:list->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3237 = icmp eq i64 %argc, 1
  br i1 %t3237, label %argok735, label %arityerr734
arityerr734:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok735:
  %t3238 = load i64, ptr @"scheme.base:length"
  call void @rt_check_callable(i64 %t3238)
  %t3239 = and i64 %t3238, -8
  %t3240 = inttoptr i64 %t3239 to ptr
  %t3241 = load i64, ptr %t3240
  %t3242 = inttoptr i64 %t3241 to ptr
  %t3243 = call fastcc i64%t3242(i64 %t3238, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3244 = call i64 @rt_make_vector(i64 %t3243, i64 0)
  %t3245 = call ptr @rt_alloc_words(i64 3)
  %t3246 = ptrtoint ptr %t3245 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_748" to i64), ptr %t3245
  %t3247 = or i64 %t3246, 4
  %t3248 = getelementptr i64, ptr %t3245, i64 1
  store i64 %t3244, ptr %t3248
  %t3249 = getelementptr i64, ptr %t3245, i64 2
  store i64 %t3247, ptr %t3249
  %t3250 = musttail call fastcc i64 @"scheme.base:code_748"(i64 %t3247, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3250
}

define fastcc i64 @"scheme.base:code:vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3255 = icmp sge i64 %argc, 0
  br i1 %t3255, label %argok737, label %arityerr736
arityerr736:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok737:
  %t3256 = call ptr @rt_alloc_words(i64 8)
  %t3257 = getelementptr i64, ptr %t3256, i64 0
  store i64 %a0, ptr %t3257
  %t3258 = getelementptr i64, ptr %t3256, i64 1
  store i64 %a1, ptr %t3258
  %t3259 = getelementptr i64, ptr %t3256, i64 2
  store i64 %a2, ptr %t3259
  %t3260 = getelementptr i64, ptr %t3256, i64 3
  store i64 %a3, ptr %t3260
  %t3261 = getelementptr i64, ptr %t3256, i64 4
  store i64 %a4, ptr %t3261
  %t3262 = getelementptr i64, ptr %t3256, i64 5
  store i64 %a5, ptr %t3262
  %t3263 = getelementptr i64, ptr %t3256, i64 6
  store i64 %a6, ptr %t3263
  %t3264 = getelementptr i64, ptr %t3256, i64 7
  store i64 %a7, ptr %t3264
  %t3265 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t3256, ptr %overflow)
  %t3266 = load i64, ptr @"scheme.base:list->vector"
  call void @rt_check_callable(i64 %t3266)
  %t3267 = and i64 %t3266, -8
  %t3268 = inttoptr i64 %t3267 to ptr
  %t3269 = load i64, ptr %t3268
  %t3270 = inttoptr i64 %t3269 to ptr
  %t3271 = musttail call fastcc i64 %t3270(i64 %t3266, i64 1, i64 %t3265, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3271
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3272 = load i64, ptr @"scheme.base:list->vector"
  call void @rt_check_callable(i64 %t3272)
  %t3273 = and i64 %t3272, -8
  %t3274 = inttoptr i64 %t3273 to ptr
  %t3275 = load i64, ptr %t3274
  %t3276 = inttoptr i64 %t3275 to ptr
  %t3277 = musttail call fastcc i64 %t3276(i64 %t3272, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3277
}

define fastcc i64 @"scheme.base:code_758"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3282 = icmp eq i64 %argc, 2
  br i1 %t3282, label %argok739, label %arityerr738
arityerr738:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok739:
  %t3283 = call i64 @rt_null_p(i64 %a0)
  %t3284 = icmp ne i64 %t3283, 1
  br i1 %t3284, label %then740, label %else741
then740:
  %t3285 = and i64 %self, -8
  %t3286 = inttoptr i64 %t3285 to ptr
  %t3287 = getelementptr i64, ptr %t3286, i64 1
  %t3288 = load i64, ptr %t3287
  ret i64 %t3288
else741:
  %t3289 = and i64 %self, -8
  %t3290 = inttoptr i64 %t3289 to ptr
  %t3291 = getelementptr i64, ptr %t3290, i64 1
  %t3292 = load i64, ptr %t3291
  %t3293 = call i64 @rt_car(i64 %a0)
  %t3294 = call i64 @rt_bytevector_u8_set(i64 %t3292, i64 %a1, i64 %t3293)
  %t3295 = call i64 @rt_cdr(i64 %a0)
  %t3296 = or i64 %a1, 8
  %t3297 = and i64 %t3296, 7
  %t3298 = icmp eq i64 %t3297, 0
  br i1 %t3298, label %fixfast742, label %fixslow743
fixfast742:
  %t3299 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t3300 = extractvalue {i64, i1} %t3299, 0
  %t3301 = extractvalue {i64, i1} %t3299, 1
  br i1 %t3301, label %fixslow743, label %fixmerge744
fixslow743:
  %t3302 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge744
fixmerge744:
  %t3303 = phi i64 [ %t3300, %fixfast742 ], [ %t3302, %fixslow743 ]
  %t3304 = musttail call fastcc i64 @"scheme.base:code_758"(i64 %self, i64 2, i64 %t3295, i64 %t3303, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3304
}

define fastcc i64 @"scheme.base:code:list->bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3305 = icmp eq i64 %argc, 1
  br i1 %t3305, label %argok746, label %arityerr745
arityerr745:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok746:
  %t3306 = load i64, ptr @"scheme.base:length"
  call void @rt_check_callable(i64 %t3306)
  %t3307 = and i64 %t3306, -8
  %t3308 = inttoptr i64 %t3307 to ptr
  %t3309 = load i64, ptr %t3308
  %t3310 = inttoptr i64 %t3309 to ptr
  %t3311 = call fastcc i64%t3310(i64 %t3306, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3312 = call i64 @rt_make_bytevector(i64 %t3311, i64 0)
  %t3313 = call ptr @rt_alloc_words(i64 3)
  %t3314 = ptrtoint ptr %t3313 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_758" to i64), ptr %t3313
  %t3315 = or i64 %t3314, 4
  %t3316 = getelementptr i64, ptr %t3313, i64 1
  store i64 %t3312, ptr %t3316
  %t3317 = getelementptr i64, ptr %t3313, i64 2
  store i64 %t3315, ptr %t3317
  %t3318 = musttail call fastcc i64 @"scheme.base:code_758"(i64 %t3315, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3318
}

define fastcc i64 @"scheme.base:code:bytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3323 = icmp sge i64 %argc, 0
  br i1 %t3323, label %argok748, label %arityerr747
arityerr747:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok748:
  %t3324 = call ptr @rt_alloc_words(i64 8)
  %t3325 = getelementptr i64, ptr %t3324, i64 0
  store i64 %a0, ptr %t3325
  %t3326 = getelementptr i64, ptr %t3324, i64 1
  store i64 %a1, ptr %t3326
  %t3327 = getelementptr i64, ptr %t3324, i64 2
  store i64 %a2, ptr %t3327
  %t3328 = getelementptr i64, ptr %t3324, i64 3
  store i64 %a3, ptr %t3328
  %t3329 = getelementptr i64, ptr %t3324, i64 4
  store i64 %a4, ptr %t3329
  %t3330 = getelementptr i64, ptr %t3324, i64 5
  store i64 %a5, ptr %t3330
  %t3331 = getelementptr i64, ptr %t3324, i64 6
  store i64 %a6, ptr %t3331
  %t3332 = getelementptr i64, ptr %t3324, i64 7
  store i64 %a7, ptr %t3332
  %t3333 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t3324, ptr %overflow)
  %t3334 = load i64, ptr @"scheme.base:list->bytevector"
  call void @rt_check_callable(i64 %t3334)
  %t3335 = and i64 %t3334, -8
  %t3336 = inttoptr i64 %t3335 to ptr
  %t3337 = load i64, ptr %t3336
  %t3338 = inttoptr i64 %t3337 to ptr
  %t3339 = musttail call fastcc i64 %t3338(i64 %t3334, i64 1, i64 %t3333, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3339
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3340 = load i64, ptr @"scheme.base:list->bytevector"
  call void @rt_check_callable(i64 %t3340)
  %t3341 = and i64 %t3340, -8
  %t3342 = inttoptr i64 %t3341 to ptr
  %t3343 = load i64, ptr %t3342
  %t3344 = inttoptr i64 %t3343 to ptr
  %t3345 = musttail call fastcc i64 %t3344(i64 %t3340, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3345
}

define fastcc i64 @"scheme.base:code:rng-start"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3350 = icmp eq i64 %argc, 1
  br i1 %t3350, label %argok750, label %arityerr749
arityerr749:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok750:
  %t3351 = call i64 @rt_pair_p(i64 %a0)
  %t3352 = icmp ne i64 %t3351, 1
  br i1 %t3352, label %then751, label %else752
then751:
  %t3353 = call i64 @rt_car(i64 %a0)
  ret i64 %t3353
else752:
  ret i64 0
}

define fastcc i64 @"scheme.base:code:rng-end"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3358 = icmp eq i64 %argc, 2
  br i1 %t3358, label %argok754, label %arityerr753
arityerr753:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok754:
  %t3359 = call i64 @rt_pair_p(i64 %a0)
  %t3360 = icmp ne i64 %t3359, 1
  br i1 %t3360, label %then755, label %else756
then755:
  %t3361 = call i64 @rt_cdr(i64 %a0)
  %t3362 = call i64 @rt_pair_p(i64 %t3361)
  br label %merge757
else756:
  br label %merge757
merge757:
  %t3363 = phi i64 [ %t3362, %then755 ], [ 1, %else756 ]
  %t3364 = icmp ne i64 %t3363, 1
  br i1 %t3364, label %then758, label %else759
then758:
  %t3365 = call i64 @rt_cdr(i64 %a0)
  %t3366 = call i64 @rt_car(i64 %t3365)
  ret i64 %t3366
else759:
  ret i64 %a1
}

define fastcc i64 @"scheme.base:code:rng-check"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3371 = icmp eq i64 %argc, 4
  br i1 %t3371, label %argok761, label %arityerr760
arityerr760:
  call void @rt_arity_error(i64 4, i64 %argc)
  unreachable
argok761:
  %t3372 = or i64 0, %a1
  %t3373 = and i64 %t3372, 7
  %t3374 = icmp eq i64 %t3373, 0
  br i1 %t3374, label %fixfast762, label %fixslow763
fixfast762:
  %t3375 = icmp slt i64 0, %a1
  %t3376 = select i1 %t3375, i64 257, i64 1
  br label %fixmerge764
fixslow763:
  %t3377 = call i64 @rt_lt(i64 0, i64 %a1)
  br label %fixmerge764
fixmerge764:
  %t3378 = phi i64 [ %t3376, %fixfast762 ], [ %t3377, %fixslow763 ]
  %t3379 = icmp ne i64 %t3378, 1
  br i1 %t3379, label %then765, label %else766
then765:
  br label %merge767
else766:
  %t3380 = or i64 0, %a1
  %t3381 = and i64 %t3380, 7
  %t3382 = icmp eq i64 %t3381, 0
  br i1 %t3382, label %fixfast768, label %fixslow769
fixfast768:
  %t3383 = icmp eq i64 0, %a1
  %t3384 = select i1 %t3383, i64 257, i64 1
  br label %fixmerge770
fixslow769:
  %t3385 = call i64 @rt_num_eq(i64 0, i64 %a1)
  br label %fixmerge770
fixmerge770:
  %t3386 = phi i64 [ %t3384, %fixfast768 ], [ %t3385, %fixslow769 ]
  br label %merge767
merge767:
  %t3387 = phi i64 [ 257, %then765 ], [ %t3386, %fixmerge770 ]
  %t3388 = icmp ne i64 %t3387, 1
  br i1 %t3388, label %then771, label %else772
then771:
  %t3389 = or i64 %a1, %a2
  %t3390 = and i64 %t3389, 7
  %t3391 = icmp eq i64 %t3390, 0
  br i1 %t3391, label %fixfast774, label %fixslow775
fixfast774:
  %t3392 = icmp slt i64 %a1, %a2
  %t3393 = select i1 %t3392, i64 257, i64 1
  br label %fixmerge776
fixslow775:
  %t3394 = call i64 @rt_lt(i64 %a1, i64 %a2)
  br label %fixmerge776
fixmerge776:
  %t3395 = phi i64 [ %t3393, %fixfast774 ], [ %t3394, %fixslow775 ]
  %t3396 = icmp ne i64 %t3395, 1
  br i1 %t3396, label %then777, label %else778
then777:
  br label %merge779
else778:
  %t3397 = or i64 %a1, %a2
  %t3398 = and i64 %t3397, 7
  %t3399 = icmp eq i64 %t3398, 0
  br i1 %t3399, label %fixfast780, label %fixslow781
fixfast780:
  %t3400 = icmp eq i64 %a1, %a2
  %t3401 = select i1 %t3400, i64 257, i64 1
  br label %fixmerge782
fixslow781:
  %t3402 = call i64 @rt_num_eq(i64 %a1, i64 %a2)
  br label %fixmerge782
fixmerge782:
  %t3403 = phi i64 [ %t3401, %fixfast780 ], [ %t3402, %fixslow781 ]
  br label %merge779
merge779:
  %t3404 = phi i64 [ 257, %then777 ], [ %t3403, %fixmerge782 ]
  %t3405 = icmp ne i64 %t3404, 1
  br i1 %t3405, label %then783, label %else784
then783:
  %t3406 = or i64 %a2, %a3
  %t3407 = and i64 %t3406, 7
  %t3408 = icmp eq i64 %t3407, 0
  br i1 %t3408, label %fixfast786, label %fixslow787
fixfast786:
  %t3409 = icmp slt i64 %a2, %a3
  %t3410 = select i1 %t3409, i64 257, i64 1
  br label %fixmerge788
fixslow787:
  %t3411 = call i64 @rt_lt(i64 %a2, i64 %a3)
  br label %fixmerge788
fixmerge788:
  %t3412 = phi i64 [ %t3410, %fixfast786 ], [ %t3411, %fixslow787 ]
  %t3413 = icmp ne i64 %t3412, 1
  br i1 %t3413, label %then789, label %else790
then789:
  br label %merge791
else790:
  %t3414 = or i64 %a2, %a3
  %t3415 = and i64 %t3414, 7
  %t3416 = icmp eq i64 %t3415, 0
  br i1 %t3416, label %fixfast792, label %fixslow793
fixfast792:
  %t3417 = icmp eq i64 %a2, %a3
  %t3418 = select i1 %t3417, i64 257, i64 1
  br label %fixmerge794
fixslow793:
  %t3419 = call i64 @rt_num_eq(i64 %a2, i64 %a3)
  br label %fixmerge794
fixmerge794:
  %t3420 = phi i64 [ %t3418, %fixfast792 ], [ %t3419, %fixslow793 ]
  br label %merge791
merge791:
  %t3421 = phi i64 [ 257, %then789 ], [ %t3420, %fixmerge794 ]
  br label %merge785
else784:
  br label %merge785
merge785:
  %t3422 = phi i64 [ %t3421, %merge791 ], [ 1, %else784 ]
  br label %merge773
else772:
  br label %merge773
merge773:
  %t3423 = phi i64 [ %t3422, %merge785 ], [ 1, %else772 ]
  %t3424 = icmp ne i64 %t3423, 1
  br i1 %t3424, label %then795, label %else796
then795:
  ret i64 257
else796:
  %t3425 = call i64 @rt_make_string(ptr @.str.lit.34, i64 19)
  %t3426 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t3426)
  %t3427 = and i64 %t3426, -8
  %t3428 = inttoptr i64 %t3427 to ptr
  %t3429 = load i64, ptr %t3428
  %t3430 = inttoptr i64 %t3429 to ptr
  %t3431 = musttail call fastcc i64 %t3430(i64 %t3426, i64 5, i64 %t3425, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3431
}

define fastcc i64 @"scheme.base:code:assv"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3436 = icmp eq i64 %argc, 2
  br i1 %t3436, label %argok798, label %arityerr797
arityerr797:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok798:
  %t3437 = call i64 @rt_null_p(i64 %a1)
  %t3438 = icmp ne i64 %t3437, 1
  br i1 %t3438, label %then799, label %else800
then799:
  ret i64 1
else800:
  %t3439 = call i64 @rt_car(i64 %a1)
  %t3440 = call i64 @rt_car(i64 %t3439)
  %t3441 = call i64 @rt_eqv_p(i64 %a0, i64 %t3440)
  %t3442 = icmp ne i64 %t3441, 1
  br i1 %t3442, label %then801, label %else802
then801:
  %t3443 = call i64 @rt_car(i64 %a1)
  ret i64 %t3443
else802:
  %t3444 = call i64 @rt_cdr(i64 %a1)
  %t3445 = load i64, ptr @"scheme.base:assv"
  call void @rt_check_callable(i64 %t3445)
  %t3446 = and i64 %t3445, -8
  %t3447 = inttoptr i64 %t3446 to ptr
  %t3448 = load i64, ptr %t3447
  %t3449 = inttoptr i64 %t3448 to ptr
  %t3450 = musttail call fastcc i64 %t3449(i64 %t3445, i64 2, i64 %a0, i64 %t3444, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3450
}

define fastcc i64 @"scheme.base:code_790"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3455 = icmp eq i64 %argc, 2
  br i1 %t3455, label %argok804, label %arityerr803
arityerr803:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok804:
  %t3456 = call i64 @rt_pair_p(i64 %a1)
  %t3457 = icmp ne i64 %t3456, 1
  br i1 %t3457, label %then805, label %else806
then805:
  %t3458 = call i64 @rt_car(i64 %a1)
  %t3459 = call i64 @rt_cdr(i64 %a1)
  %t3460 = call i64 @rt_cons(i64 %t3458, i64 %t3459)
  %t3461 = call i64 @rt_set_cdr(i64 %a0, i64 %t3460)
  %t3462 = call i64 @rt_cdr(i64 %a1)
  %t3463 = musttail call fastcc i64 @"scheme.base:code_790"(i64 %self, i64 2, i64 %t3460, i64 %t3462, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3463
else806:
  %t3464 = and i64 %self, -8
  %t3465 = inttoptr i64 %t3464 to ptr
  %t3466 = getelementptr i64, ptr %t3465, i64 2
  %t3467 = load i64, ptr %t3466
  ret i64 %t3467
}

define fastcc i64 @"scheme.base:code:list-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3468 = icmp eq i64 %argc, 1
  br i1 %t3468, label %argok808, label %arityerr807
arityerr807:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok808:
  %t3469 = call i64 @rt_pair_p(i64 %a0)
  %t3470 = icmp ne i64 %t3469, 1
  br i1 %t3470, label %then809, label %else810
then809:
  %t3471 = call i64 @rt_car(i64 %a0)
  %t3472 = call i64 @rt_cdr(i64 %a0)
  %t3473 = call i64 @rt_cons(i64 %t3471, i64 %t3472)
  %t3474 = call ptr @rt_alloc_words(i64 3)
  %t3475 = ptrtoint ptr %t3474 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_790" to i64), ptr %t3474
  %t3476 = or i64 %t3475, 4
  %t3477 = getelementptr i64, ptr %t3474, i64 1
  store i64 %t3476, ptr %t3477
  %t3478 = getelementptr i64, ptr %t3474, i64 2
  store i64 %t3473, ptr %t3478
  %t3479 = call i64 @rt_cdr(i64 %a0)
  %t3480 = musttail call fastcc i64 @"scheme.base:code_790"(i64 %t3476, i64 2, i64 %t3473, i64 %t3479, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3480
else810:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:boolean=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3485 = icmp sge i64 %argc, 2
  br i1 %t3485, label %argok812, label %arityerr811
arityerr811:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok812:
  %t3486 = call ptr @rt_alloc_words(i64 8)
  %t3487 = getelementptr i64, ptr %t3486, i64 0
  store i64 %a0, ptr %t3487
  %t3488 = getelementptr i64, ptr %t3486, i64 1
  store i64 %a1, ptr %t3488
  %t3489 = getelementptr i64, ptr %t3486, i64 2
  store i64 %a2, ptr %t3489
  %t3490 = getelementptr i64, ptr %t3486, i64 3
  store i64 %a3, ptr %t3490
  %t3491 = getelementptr i64, ptr %t3486, i64 4
  store i64 %a4, ptr %t3491
  %t3492 = getelementptr i64, ptr %t3486, i64 5
  store i64 %a5, ptr %t3492
  %t3493 = getelementptr i64, ptr %t3486, i64 6
  store i64 %a6, ptr %t3493
  %t3494 = getelementptr i64, ptr %t3486, i64 7
  store i64 %a7, ptr %t3494
  %t3495 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t3486, ptr %overflow)
  %t3496 = call i64 @rt_cons(i64 %a1, i64 %t3495)
  %t3497 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3497)
  %t3498 = and i64 %t3497, -8
  %t3499 = inttoptr i64 %t3498 to ptr
  %t3500 = load i64, ptr %t3499
  %t3501 = inttoptr i64 %t3500 to ptr
  %t3502 = musttail call fastcc i64 %t3501(i64 %t3497, i64 2, i64 %a0, i64 %t3496, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3502
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cboolean=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3503 = call i64 @rt_cons(i64 %a1, i64 2)
  %t3504 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3504)
  %t3505 = and i64 %t3504, -8
  %t3506 = inttoptr i64 %t3505 to ptr
  %t3507 = load i64, ptr %t3506
  %t3508 = inttoptr i64 %t3507 to ptr
  %t3509 = musttail call fastcc i64 %t3508(i64 %t3504, i64 2, i64 %a0, i64 %t3503, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3509
}

define fastcc i64 @"scheme.base:code:symbol=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3514 = icmp sge i64 %argc, 2
  br i1 %t3514, label %argok814, label %arityerr813
arityerr813:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok814:
  %t3515 = call ptr @rt_alloc_words(i64 8)
  %t3516 = getelementptr i64, ptr %t3515, i64 0
  store i64 %a0, ptr %t3516
  %t3517 = getelementptr i64, ptr %t3515, i64 1
  store i64 %a1, ptr %t3517
  %t3518 = getelementptr i64, ptr %t3515, i64 2
  store i64 %a2, ptr %t3518
  %t3519 = getelementptr i64, ptr %t3515, i64 3
  store i64 %a3, ptr %t3519
  %t3520 = getelementptr i64, ptr %t3515, i64 4
  store i64 %a4, ptr %t3520
  %t3521 = getelementptr i64, ptr %t3515, i64 5
  store i64 %a5, ptr %t3521
  %t3522 = getelementptr i64, ptr %t3515, i64 6
  store i64 %a6, ptr %t3522
  %t3523 = getelementptr i64, ptr %t3515, i64 7
  store i64 %a7, ptr %t3523
  %t3524 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t3515, ptr %overflow)
  %t3525 = call i64 @rt_cons(i64 %a1, i64 %t3524)
  %t3526 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3526)
  %t3527 = and i64 %t3526, -8
  %t3528 = inttoptr i64 %t3527 to ptr
  %t3529 = load i64, ptr %t3528
  %t3530 = inttoptr i64 %t3529 to ptr
  %t3531 = musttail call fastcc i64 %t3530(i64 %t3526, i64 2, i64 %a0, i64 %t3525, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3531
}

define fastcc i64 @"min-entry:$scheme.base$ccode$csymbol=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3532 = call i64 @rt_cons(i64 %a1, i64 2)
  %t3533 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3533)
  %t3534 = and i64 %t3533, -8
  %t3535 = inttoptr i64 %t3534 to ptr
  %t3536 = load i64, ptr %t3535
  %t3537 = inttoptr i64 %t3536 to ptr
  %t3538 = musttail call fastcc i64 %t3537(i64 %t3533, i64 2, i64 %a0, i64 %t3532, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3538
}

define fastcc i64 @"scheme.base:code:eqv-chain?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3543 = icmp eq i64 %argc, 2
  br i1 %t3543, label %argok816, label %arityerr815
arityerr815:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok816:
  %t3544 = call i64 @rt_null_p(i64 %a1)
  %t3545 = icmp ne i64 %t3544, 1
  br i1 %t3545, label %then817, label %else818
then817:
  ret i64 257
else818:
  %t3546 = call i64 @rt_car(i64 %a1)
  %t3547 = call i64 @rt_eqv_p(i64 %a0, i64 %t3546)
  %t3548 = icmp ne i64 %t3547, 1
  br i1 %t3548, label %then819, label %else820
then819:
  %t3549 = call i64 @rt_car(i64 %a1)
  %t3550 = call i64 @rt_cdr(i64 %a1)
  %t3551 = load i64, ptr @"scheme.base:eqv-chain?"
  call void @rt_check_callable(i64 %t3551)
  %t3552 = and i64 %t3551, -8
  %t3553 = inttoptr i64 %t3552 to ptr
  %t3554 = load i64, ptr %t3553
  %t3555 = inttoptr i64 %t3554 to ptr
  %t3556 = musttail call fastcc i64 %t3555(i64 %t3551, i64 2, i64 %t3549, i64 %t3550, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3556
else820:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_826"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3561 = icmp eq i64 %argc, 1
  br i1 %t3561, label %argok822, label %arityerr821
arityerr821:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok822:
  %t3562 = and i64 %self, -8
  %t3563 = inttoptr i64 %t3562 to ptr
  %t3564 = getelementptr i64, ptr %t3563, i64 1
  %t3565 = load i64, ptr %t3564
  %t3566 = or i64 %a0, %t3565
  %t3567 = and i64 %t3566, 7
  %t3568 = icmp eq i64 %t3567, 0
  br i1 %t3568, label %fixfast823, label %fixslow824
fixfast823:
  %t3569 = icmp eq i64 %a0, %t3565
  %t3570 = select i1 %t3569, i64 257, i64 1
  br label %fixmerge825
fixslow824:
  %t3571 = call i64 @rt_num_eq(i64 %a0, i64 %t3565)
  br label %fixmerge825
fixmerge825:
  %t3572 = phi i64 [ %t3570, %fixfast823 ], [ %t3571, %fixslow824 ]
  %t3573 = icmp ne i64 %t3572, 1
  br i1 %t3573, label %then826, label %else827
then826:
  %t3574 = and i64 %self, -8
  %t3575 = inttoptr i64 %t3574 to ptr
  %t3576 = getelementptr i64, ptr %t3575, i64 2
  %t3577 = load i64, ptr %t3576
  %t3578 = or i64 %a0, %t3577
  %t3579 = and i64 %t3578, 7
  %t3580 = icmp eq i64 %t3579, 0
  br i1 %t3580, label %fixfast829, label %fixslow830
fixfast829:
  %t3581 = icmp eq i64 %a0, %t3577
  %t3582 = select i1 %t3581, i64 257, i64 1
  br label %fixmerge831
fixslow830:
  %t3583 = call i64 @rt_num_eq(i64 %a0, i64 %t3577)
  br label %fixmerge831
fixmerge831:
  %t3584 = phi i64 [ %t3582, %fixfast829 ], [ %t3583, %fixslow830 ]
  br label %merge828
else827:
  br label %merge828
merge828:
  %t3585 = phi i64 [ %t3584, %fixmerge831 ], [ 1, %else827 ]
  %t3586 = icmp ne i64 %t3585, 1
  br i1 %t3586, label %then832, label %else833
then832:
  ret i64 0
else833:
  %t3587 = and i64 %self, -8
  %t3588 = inttoptr i64 %t3587 to ptr
  %t3589 = getelementptr i64, ptr %t3588, i64 1
  %t3590 = load i64, ptr %t3589
  %t3591 = or i64 %a0, %t3590
  %t3592 = and i64 %t3591, 7
  %t3593 = icmp eq i64 %t3592, 0
  br i1 %t3593, label %fixfast834, label %fixslow835
fixfast834:
  %t3594 = icmp eq i64 %a0, %t3590
  %t3595 = select i1 %t3594, i64 257, i64 1
  br label %fixmerge836
fixslow835:
  %t3596 = call i64 @rt_num_eq(i64 %a0, i64 %t3590)
  br label %fixmerge836
fixmerge836:
  %t3597 = phi i64 [ %t3595, %fixfast834 ], [ %t3596, %fixslow835 ]
  %t3598 = icmp ne i64 %t3597, 1
  br i1 %t3598, label %then837, label %else838
then837:
  ret i64 -8
else838:
  %t3599 = and i64 %self, -8
  %t3600 = inttoptr i64 %t3599 to ptr
  %t3601 = getelementptr i64, ptr %t3600, i64 2
  %t3602 = load i64, ptr %t3601
  %t3603 = or i64 %a0, %t3602
  %t3604 = and i64 %t3603, 7
  %t3605 = icmp eq i64 %t3604, 0
  br i1 %t3605, label %fixfast839, label %fixslow840
fixfast839:
  %t3606 = icmp eq i64 %a0, %t3602
  %t3607 = select i1 %t3606, i64 257, i64 1
  br label %fixmerge841
fixslow840:
  %t3608 = call i64 @rt_num_eq(i64 %a0, i64 %t3602)
  br label %fixmerge841
fixmerge841:
  %t3609 = phi i64 [ %t3607, %fixfast839 ], [ %t3608, %fixslow840 ]
  %t3610 = icmp ne i64 %t3609, 1
  br i1 %t3610, label %then842, label %else843
then842:
  ret i64 8
else843:
  %t3611 = and i64 %self, -8
  %t3612 = inttoptr i64 %t3611 to ptr
  %t3613 = getelementptr i64, ptr %t3612, i64 3
  %t3614 = load i64, ptr %t3613
  %t3615 = call i64 @rt_string_ref(i64 %t3614, i64 %a0)
  %t3616 = call i64 @rt_char_to_integer(i64 %t3615)
  %t3617 = and i64 %self, -8
  %t3618 = inttoptr i64 %t3617 to ptr
  %t3619 = getelementptr i64, ptr %t3618, i64 4
  %t3620 = load i64, ptr %t3619
  %t3621 = call i64 @rt_string_ref(i64 %t3620, i64 %a0)
  %t3622 = call i64 @rt_char_to_integer(i64 %t3621)
  %t3623 = or i64 %t3616, %t3622
  %t3624 = and i64 %t3623, 7
  %t3625 = icmp eq i64 %t3624, 0
  br i1 %t3625, label %fixfast844, label %fixslow845
fixfast844:
  %t3626 = icmp slt i64 %t3616, %t3622
  %t3627 = select i1 %t3626, i64 257, i64 1
  br label %fixmerge846
fixslow845:
  %t3628 = call i64 @rt_lt(i64 %t3616, i64 %t3622)
  br label %fixmerge846
fixmerge846:
  %t3629 = phi i64 [ %t3627, %fixfast844 ], [ %t3628, %fixslow845 ]
  %t3630 = icmp ne i64 %t3629, 1
  br i1 %t3630, label %then847, label %else848
then847:
  ret i64 -8
else848:
  %t3631 = or i64 %t3622, %t3616
  %t3632 = and i64 %t3631, 7
  %t3633 = icmp eq i64 %t3632, 0
  br i1 %t3633, label %fixfast849, label %fixslow850
fixfast849:
  %t3634 = icmp slt i64 %t3622, %t3616
  %t3635 = select i1 %t3634, i64 257, i64 1
  br label %fixmerge851
fixslow850:
  %t3636 = call i64 @rt_lt(i64 %t3622, i64 %t3616)
  br label %fixmerge851
fixmerge851:
  %t3637 = phi i64 [ %t3635, %fixfast849 ], [ %t3636, %fixslow850 ]
  %t3638 = icmp ne i64 %t3637, 1
  br i1 %t3638, label %then852, label %else853
then852:
  ret i64 8
else853:
  %t3639 = or i64 %a0, 8
  %t3640 = and i64 %t3639, 7
  %t3641 = icmp eq i64 %t3640, 0
  br i1 %t3641, label %fixfast854, label %fixslow855
fixfast854:
  %t3642 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t3643 = extractvalue {i64, i1} %t3642, 0
  %t3644 = extractvalue {i64, i1} %t3642, 1
  br i1 %t3644, label %fixslow855, label %fixmerge856
fixslow855:
  %t3645 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge856
fixmerge856:
  %t3646 = phi i64 [ %t3643, %fixfast854 ], [ %t3645, %fixslow855 ]
  %t3647 = musttail call fastcc i64 @"scheme.base:code_826"(i64 %self, i64 1, i64 %t3646, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3647
}

define fastcc i64 @"scheme.base:code:str-cmp"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3648 = icmp eq i64 %argc, 2
  br i1 %t3648, label %argok858, label %arityerr857
arityerr857:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok858:
  %t3649 = call i64 @rt_string_length(i64 %a0)
  %t3650 = call i64 @rt_string_length(i64 %a1)
  %t3651 = call ptr @rt_alloc_words(i64 6)
  %t3652 = ptrtoint ptr %t3651 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_826" to i64), ptr %t3651
  %t3653 = or i64 %t3652, 4
  %t3654 = getelementptr i64, ptr %t3651, i64 1
  store i64 %t3649, ptr %t3654
  %t3655 = getelementptr i64, ptr %t3651, i64 2
  store i64 %t3650, ptr %t3655
  %t3656 = getelementptr i64, ptr %t3651, i64 3
  store i64 %a0, ptr %t3656
  %t3657 = getelementptr i64, ptr %t3651, i64 4
  store i64 %a1, ptr %t3657
  %t3658 = getelementptr i64, ptr %t3651, i64 5
  store i64 %t3653, ptr %t3658
  %t3659 = musttail call fastcc i64 @"scheme.base:code_826"(i64 %t3653, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3659
}

define fastcc i64 @"scheme.base:code:str-chain?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3664 = icmp eq i64 %argc, 3
  br i1 %t3664, label %argok860, label %arityerr859
arityerr859:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok860:
  %t3665 = call i64 @rt_null_p(i64 %a2)
  %t3666 = icmp ne i64 %t3665, 1
  br i1 %t3666, label %then861, label %else862
then861:
  ret i64 257
else862:
  %t3667 = call i64 @rt_car(i64 %a2)
  call void @rt_check_callable(i64 %a0)
  %t3668 = and i64 %a0, -8
  %t3669 = inttoptr i64 %t3668 to ptr
  %t3670 = load i64, ptr %t3669
  %t3671 = inttoptr i64 %t3670 to ptr
  %t3672 = call fastcc i64%t3671(i64 %a0, i64 2, i64 %a1, i64 %t3667, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3673 = icmp ne i64 %t3672, 1
  br i1 %t3673, label %then863, label %else864
then863:
  %t3674 = call i64 @rt_car(i64 %a2)
  %t3675 = call i64 @rt_cdr(i64 %a2)
  %t3676 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3676)
  %t3677 = and i64 %t3676, -8
  %t3678 = inttoptr i64 %t3677 to ptr
  %t3679 = load i64, ptr %t3678
  %t3680 = inttoptr i64 %t3679 to ptr
  %t3681 = musttail call fastcc i64 %t3680(i64 %t3676, i64 3, i64 %a0, i64 %t3674, i64 %t3675, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3681
else864:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:str-chain-list?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3686 = icmp eq i64 %argc, 2
  br i1 %t3686, label %argok866, label %arityerr865
arityerr865:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok866:
  %t3687 = call i64 @rt_null_p(i64 %a1)
  %t3688 = icmp ne i64 %t3687, 1
  br i1 %t3688, label %then867, label %else868
then867:
  ret i64 257
else868:
  %t3689 = call i64 @rt_car(i64 %a1)
  %t3690 = call i64 @rt_cdr(i64 %a1)
  %t3691 = load i64, ptr @"scheme.base:str-chain?"
  call void @rt_check_callable(i64 %t3691)
  %t3692 = and i64 %t3691, -8
  %t3693 = inttoptr i64 %t3692 to ptr
  %t3694 = load i64, ptr %t3693
  %t3695 = inttoptr i64 %t3694 to ptr
  %t3696 = musttail call fastcc i64 %t3695(i64 %t3691, i64 3, i64 %a0, i64 %t3689, i64 %t3690, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3696
}

define fastcc i64 @"scheme.base:code_841"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3701 = icmp eq i64 %argc, 2
  br i1 %t3701, label %argok870, label %arityerr869
arityerr869:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok870:
  %t3702 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3702)
  %t3703 = and i64 %t3702, -8
  %t3704 = inttoptr i64 %t3703 to ptr
  %t3705 = load i64, ptr %t3704
  %t3706 = inttoptr i64 %t3705 to ptr
  %t3707 = call fastcc i64%t3706(i64 %t3702, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3708 = or i64 %t3707, 0
  %t3709 = and i64 %t3708, 7
  %t3710 = icmp eq i64 %t3709, 0
  br i1 %t3710, label %fixfast871, label %fixslow872
fixfast871:
  %t3711 = icmp slt i64 %t3707, 0
  %t3712 = select i1 %t3711, i64 257, i64 1
  br label %fixmerge873
fixslow872:
  %t3713 = call i64 @rt_lt(i64 %t3707, i64 0)
  br label %fixmerge873
fixmerge873:
  %t3714 = phi i64 [ %t3712, %fixfast871 ], [ %t3713, %fixslow872 ]
  ret i64 %t3714
}

define fastcc i64 @"scheme.base:code:string<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3715 = icmp sge i64 %argc, 0
  br i1 %t3715, label %argok875, label %arityerr874
arityerr874:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok875:
  %t3716 = call ptr @rt_alloc_words(i64 8)
  %t3717 = getelementptr i64, ptr %t3716, i64 0
  store i64 %a0, ptr %t3717
  %t3718 = getelementptr i64, ptr %t3716, i64 1
  store i64 %a1, ptr %t3718
  %t3719 = getelementptr i64, ptr %t3716, i64 2
  store i64 %a2, ptr %t3719
  %t3720 = getelementptr i64, ptr %t3716, i64 3
  store i64 %a3, ptr %t3720
  %t3721 = getelementptr i64, ptr %t3716, i64 4
  store i64 %a4, ptr %t3721
  %t3722 = getelementptr i64, ptr %t3716, i64 5
  store i64 %a5, ptr %t3722
  %t3723 = getelementptr i64, ptr %t3716, i64 6
  store i64 %a6, ptr %t3723
  %t3724 = getelementptr i64, ptr %t3716, i64 7
  store i64 %a7, ptr %t3724
  %t3725 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t3716, ptr %overflow)
  %t3726 = call ptr @rt_alloc_words(i64 1)
  %t3727 = ptrtoint ptr %t3726 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_841" to i64), ptr %t3726
  %t3728 = or i64 %t3727, 4
  %t3729 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3729)
  %t3730 = and i64 %t3729, -8
  %t3731 = inttoptr i64 %t3730 to ptr
  %t3732 = load i64, ptr %t3731
  %t3733 = inttoptr i64 %t3732 to ptr
  %t3734 = musttail call fastcc i64 %t3733(i64 %t3729, i64 2, i64 %t3728, i64 %t3725, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3734
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring<?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3735 = call ptr @rt_alloc_words(i64 1)
  %t3736 = ptrtoint ptr %t3735 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_841" to i64), ptr %t3735
  %t3737 = or i64 %t3736, 4
  %t3738 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3738)
  %t3739 = and i64 %t3738, -8
  %t3740 = inttoptr i64 %t3739 to ptr
  %t3741 = load i64, ptr %t3740
  %t3742 = inttoptr i64 %t3741 to ptr
  %t3743 = musttail call fastcc i64 %t3742(i64 %t3738, i64 2, i64 %t3737, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3743
}

define fastcc i64 @"scheme.base:code_849"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3748 = icmp eq i64 %argc, 2
  br i1 %t3748, label %argok877, label %arityerr876
arityerr876:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok877:
  %t3749 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3749)
  %t3750 = and i64 %t3749, -8
  %t3751 = inttoptr i64 %t3750 to ptr
  %t3752 = load i64, ptr %t3751
  %t3753 = inttoptr i64 %t3752 to ptr
  %t3754 = call fastcc i64%t3753(i64 %t3749, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3755 = or i64 0, %t3754
  %t3756 = and i64 %t3755, 7
  %t3757 = icmp eq i64 %t3756, 0
  br i1 %t3757, label %fixfast878, label %fixslow879
fixfast878:
  %t3758 = icmp slt i64 0, %t3754
  %t3759 = select i1 %t3758, i64 257, i64 1
  br label %fixmerge880
fixslow879:
  %t3760 = call i64 @rt_lt(i64 0, i64 %t3754)
  br label %fixmerge880
fixmerge880:
  %t3761 = phi i64 [ %t3759, %fixfast878 ], [ %t3760, %fixslow879 ]
  ret i64 %t3761
}

define fastcc i64 @"scheme.base:code:string>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3762 = icmp sge i64 %argc, 0
  br i1 %t3762, label %argok882, label %arityerr881
arityerr881:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok882:
  %t3763 = call ptr @rt_alloc_words(i64 8)
  %t3764 = getelementptr i64, ptr %t3763, i64 0
  store i64 %a0, ptr %t3764
  %t3765 = getelementptr i64, ptr %t3763, i64 1
  store i64 %a1, ptr %t3765
  %t3766 = getelementptr i64, ptr %t3763, i64 2
  store i64 %a2, ptr %t3766
  %t3767 = getelementptr i64, ptr %t3763, i64 3
  store i64 %a3, ptr %t3767
  %t3768 = getelementptr i64, ptr %t3763, i64 4
  store i64 %a4, ptr %t3768
  %t3769 = getelementptr i64, ptr %t3763, i64 5
  store i64 %a5, ptr %t3769
  %t3770 = getelementptr i64, ptr %t3763, i64 6
  store i64 %a6, ptr %t3770
  %t3771 = getelementptr i64, ptr %t3763, i64 7
  store i64 %a7, ptr %t3771
  %t3772 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t3763, ptr %overflow)
  %t3773 = call ptr @rt_alloc_words(i64 1)
  %t3774 = ptrtoint ptr %t3773 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_849" to i64), ptr %t3773
  %t3775 = or i64 %t3774, 4
  %t3776 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3776)
  %t3777 = and i64 %t3776, -8
  %t3778 = inttoptr i64 %t3777 to ptr
  %t3779 = load i64, ptr %t3778
  %t3780 = inttoptr i64 %t3779 to ptr
  %t3781 = musttail call fastcc i64 %t3780(i64 %t3776, i64 2, i64 %t3775, i64 %t3772, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3781
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring>?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3782 = call ptr @rt_alloc_words(i64 1)
  %t3783 = ptrtoint ptr %t3782 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_849" to i64), ptr %t3782
  %t3784 = or i64 %t3783, 4
  %t3785 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3785)
  %t3786 = and i64 %t3785, -8
  %t3787 = inttoptr i64 %t3786 to ptr
  %t3788 = load i64, ptr %t3787
  %t3789 = inttoptr i64 %t3788 to ptr
  %t3790 = musttail call fastcc i64 %t3789(i64 %t3785, i64 2, i64 %t3784, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3790
}

define fastcc i64 @"scheme.base:code_857"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3795 = icmp eq i64 %argc, 2
  br i1 %t3795, label %argok884, label %arityerr883
arityerr883:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok884:
  %t3796 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3796)
  %t3797 = and i64 %t3796, -8
  %t3798 = inttoptr i64 %t3797 to ptr
  %t3799 = load i64, ptr %t3798
  %t3800 = inttoptr i64 %t3799 to ptr
  %t3801 = call fastcc i64%t3800(i64 %t3796, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3802 = or i64 0, %t3801
  %t3803 = and i64 %t3802, 7
  %t3804 = icmp eq i64 %t3803, 0
  br i1 %t3804, label %fixfast885, label %fixslow886
fixfast885:
  %t3805 = icmp slt i64 0, %t3801
  %t3806 = select i1 %t3805, i64 257, i64 1
  br label %fixmerge887
fixslow886:
  %t3807 = call i64 @rt_lt(i64 0, i64 %t3801)
  br label %fixmerge887
fixmerge887:
  %t3808 = phi i64 [ %t3806, %fixfast885 ], [ %t3807, %fixslow886 ]
  %t3809 = call i64 @rt_not(i64 %t3808)
  ret i64 %t3809
}

define fastcc i64 @"scheme.base:code:string<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3810 = icmp sge i64 %argc, 0
  br i1 %t3810, label %argok889, label %arityerr888
arityerr888:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok889:
  %t3811 = call ptr @rt_alloc_words(i64 8)
  %t3812 = getelementptr i64, ptr %t3811, i64 0
  store i64 %a0, ptr %t3812
  %t3813 = getelementptr i64, ptr %t3811, i64 1
  store i64 %a1, ptr %t3813
  %t3814 = getelementptr i64, ptr %t3811, i64 2
  store i64 %a2, ptr %t3814
  %t3815 = getelementptr i64, ptr %t3811, i64 3
  store i64 %a3, ptr %t3815
  %t3816 = getelementptr i64, ptr %t3811, i64 4
  store i64 %a4, ptr %t3816
  %t3817 = getelementptr i64, ptr %t3811, i64 5
  store i64 %a5, ptr %t3817
  %t3818 = getelementptr i64, ptr %t3811, i64 6
  store i64 %a6, ptr %t3818
  %t3819 = getelementptr i64, ptr %t3811, i64 7
  store i64 %a7, ptr %t3819
  %t3820 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t3811, ptr %overflow)
  %t3821 = call ptr @rt_alloc_words(i64 1)
  %t3822 = ptrtoint ptr %t3821 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_857" to i64), ptr %t3821
  %t3823 = or i64 %t3822, 4
  %t3824 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3824)
  %t3825 = and i64 %t3824, -8
  %t3826 = inttoptr i64 %t3825 to ptr
  %t3827 = load i64, ptr %t3826
  %t3828 = inttoptr i64 %t3827 to ptr
  %t3829 = musttail call fastcc i64 %t3828(i64 %t3824, i64 2, i64 %t3823, i64 %t3820, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3829
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring<=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3830 = call ptr @rt_alloc_words(i64 1)
  %t3831 = ptrtoint ptr %t3830 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_857" to i64), ptr %t3830
  %t3832 = or i64 %t3831, 4
  %t3833 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3833)
  %t3834 = and i64 %t3833, -8
  %t3835 = inttoptr i64 %t3834 to ptr
  %t3836 = load i64, ptr %t3835
  %t3837 = inttoptr i64 %t3836 to ptr
  %t3838 = musttail call fastcc i64 %t3837(i64 %t3833, i64 2, i64 %t3832, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3838
}

define fastcc i64 @"scheme.base:code_865"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3843 = icmp eq i64 %argc, 2
  br i1 %t3843, label %argok891, label %arityerr890
arityerr890:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok891:
  %t3844 = load i64, ptr @"scheme.base:str-cmp"
  call void @rt_check_callable(i64 %t3844)
  %t3845 = and i64 %t3844, -8
  %t3846 = inttoptr i64 %t3845 to ptr
  %t3847 = load i64, ptr %t3846
  %t3848 = inttoptr i64 %t3847 to ptr
  %t3849 = call fastcc i64%t3848(i64 %t3844, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3850 = or i64 %t3849, 0
  %t3851 = and i64 %t3850, 7
  %t3852 = icmp eq i64 %t3851, 0
  br i1 %t3852, label %fixfast892, label %fixslow893
fixfast892:
  %t3853 = icmp slt i64 %t3849, 0
  %t3854 = select i1 %t3853, i64 257, i64 1
  br label %fixmerge894
fixslow893:
  %t3855 = call i64 @rt_lt(i64 %t3849, i64 0)
  br label %fixmerge894
fixmerge894:
  %t3856 = phi i64 [ %t3854, %fixfast892 ], [ %t3855, %fixslow893 ]
  %t3857 = call i64 @rt_not(i64 %t3856)
  ret i64 %t3857
}

define fastcc i64 @"scheme.base:code:string>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3858 = icmp sge i64 %argc, 0
  br i1 %t3858, label %argok896, label %arityerr895
arityerr895:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok896:
  %t3859 = call ptr @rt_alloc_words(i64 8)
  %t3860 = getelementptr i64, ptr %t3859, i64 0
  store i64 %a0, ptr %t3860
  %t3861 = getelementptr i64, ptr %t3859, i64 1
  store i64 %a1, ptr %t3861
  %t3862 = getelementptr i64, ptr %t3859, i64 2
  store i64 %a2, ptr %t3862
  %t3863 = getelementptr i64, ptr %t3859, i64 3
  store i64 %a3, ptr %t3863
  %t3864 = getelementptr i64, ptr %t3859, i64 4
  store i64 %a4, ptr %t3864
  %t3865 = getelementptr i64, ptr %t3859, i64 5
  store i64 %a5, ptr %t3865
  %t3866 = getelementptr i64, ptr %t3859, i64 6
  store i64 %a6, ptr %t3866
  %t3867 = getelementptr i64, ptr %t3859, i64 7
  store i64 %a7, ptr %t3867
  %t3868 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t3859, ptr %overflow)
  %t3869 = call ptr @rt_alloc_words(i64 1)
  %t3870 = ptrtoint ptr %t3869 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_865" to i64), ptr %t3869
  %t3871 = or i64 %t3870, 4
  %t3872 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3872)
  %t3873 = and i64 %t3872, -8
  %t3874 = inttoptr i64 %t3873 to ptr
  %t3875 = load i64, ptr %t3874
  %t3876 = inttoptr i64 %t3875 to ptr
  %t3877 = musttail call fastcc i64 %t3876(i64 %t3872, i64 2, i64 %t3871, i64 %t3868, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3877
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring>=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3878 = call ptr @rt_alloc_words(i64 1)
  %t3879 = ptrtoint ptr %t3878 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_865" to i64), ptr %t3878
  %t3880 = or i64 %t3879, 4
  %t3881 = load i64, ptr @"scheme.base:str-chain-list?"
  call void @rt_check_callable(i64 %t3881)
  %t3882 = and i64 %t3881, -8
  %t3883 = inttoptr i64 %t3882 to ptr
  %t3884 = load i64, ptr %t3883
  %t3885 = inttoptr i64 %t3884 to ptr
  %t3886 = musttail call fastcc i64 %t3885(i64 %t3881, i64 2, i64 %t3880, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3886
}

define fastcc i64 @"scheme.base:code_878"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3891 = icmp eq i64 %argc, 2
  br i1 %t3891, label %argok898, label %arityerr897
arityerr897:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok898:
  %t3892 = and i64 %self, -8
  %t3893 = inttoptr i64 %t3892 to ptr
  %t3894 = getelementptr i64, ptr %t3893, i64 1
  %t3895 = load i64, ptr %t3894
  %t3896 = or i64 %a0, %t3895
  %t3897 = and i64 %t3896, 7
  %t3898 = icmp eq i64 %t3897, 0
  br i1 %t3898, label %fixfast899, label %fixslow900
fixfast899:
  %t3899 = icmp slt i64 %a0, %t3895
  %t3900 = select i1 %t3899, i64 257, i64 1
  br label %fixmerge901
fixslow900:
  %t3901 = call i64 @rt_lt(i64 %a0, i64 %t3895)
  br label %fixmerge901
fixmerge901:
  %t3902 = phi i64 [ %t3900, %fixfast899 ], [ %t3901, %fixslow900 ]
  %t3903 = icmp ne i64 %t3902, 1
  br i1 %t3903, label %then902, label %else903
then902:
  ret i64 %a1
else903:
  %t3904 = or i64 %a0, 8
  %t3905 = and i64 %t3904, 7
  %t3906 = icmp eq i64 %t3905, 0
  br i1 %t3906, label %fixfast904, label %fixslow905
fixfast904:
  %t3907 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t3908 = extractvalue {i64, i1} %t3907, 0
  %t3909 = extractvalue {i64, i1} %t3907, 1
  br i1 %t3909, label %fixslow905, label %fixmerge906
fixslow905:
  %t3910 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge906
fixmerge906:
  %t3911 = phi i64 [ %t3908, %fixfast904 ], [ %t3910, %fixslow905 ]
  %t3912 = and i64 %self, -8
  %t3913 = inttoptr i64 %t3912 to ptr
  %t3914 = getelementptr i64, ptr %t3913, i64 3
  %t3915 = load i64, ptr %t3914
  %t3916 = call i64 @rt_vector_ref(i64 %t3915, i64 %a0)
  %t3917 = call i64 @rt_cons(i64 %t3916, i64 %a1)
  %t3918 = musttail call fastcc i64 @"scheme.base:code_878"(i64 %self, i64 2, i64 %t3911, i64 %t3917, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3918
}

define fastcc i64 @"scheme.base:code:vector->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3919 = icmp sge i64 %argc, 1
  br i1 %t3919, label %argok908, label %arityerr907
arityerr907:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok908:
  %t3920 = call ptr @rt_alloc_words(i64 8)
  %t3921 = getelementptr i64, ptr %t3920, i64 0
  store i64 %a0, ptr %t3921
  %t3922 = getelementptr i64, ptr %t3920, i64 1
  store i64 %a1, ptr %t3922
  %t3923 = getelementptr i64, ptr %t3920, i64 2
  store i64 %a2, ptr %t3923
  %t3924 = getelementptr i64, ptr %t3920, i64 3
  store i64 %a3, ptr %t3924
  %t3925 = getelementptr i64, ptr %t3920, i64 4
  store i64 %a4, ptr %t3925
  %t3926 = getelementptr i64, ptr %t3920, i64 5
  store i64 %a5, ptr %t3926
  %t3927 = getelementptr i64, ptr %t3920, i64 6
  store i64 %a6, ptr %t3927
  %t3928 = getelementptr i64, ptr %t3920, i64 7
  store i64 %a7, ptr %t3928
  %t3929 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t3920, ptr %overflow)
  %t3930 = call i64 @rt_vector_length(i64 %a0)
  %t3931 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3931)
  %t3932 = and i64 %t3931, -8
  %t3933 = inttoptr i64 %t3932 to ptr
  %t3934 = load i64, ptr %t3933
  %t3935 = inttoptr i64 %t3934 to ptr
  %t3936 = call fastcc i64%t3935(i64 %t3931, i64 1, i64 %t3929, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3937 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3937)
  %t3938 = and i64 %t3937, -8
  %t3939 = inttoptr i64 %t3938 to ptr
  %t3940 = load i64, ptr %t3939
  %t3941 = inttoptr i64 %t3940 to ptr
  %t3942 = call fastcc i64%t3941(i64 %t3937, i64 2, i64 %t3929, i64 %t3930, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3943 = call i64 @rt_intern(ptr @.str.sym.35)
  %t3944 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3944)
  %t3945 = and i64 %t3944, -8
  %t3946 = inttoptr i64 %t3945 to ptr
  %t3947 = load i64, ptr %t3946
  %t3948 = inttoptr i64 %t3947 to ptr
  %t3949 = call fastcc i64%t3948(i64 %t3944, i64 4, i64 %t3943, i64 %t3936, i64 %t3942, i64 %t3930, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3950 = call ptr @rt_alloc_words(i64 4)
  %t3951 = ptrtoint ptr %t3950 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_878" to i64), ptr %t3950
  %t3952 = or i64 %t3951, 4
  %t3953 = getelementptr i64, ptr %t3950, i64 1
  store i64 %t3936, ptr %t3953
  %t3954 = getelementptr i64, ptr %t3950, i64 2
  store i64 %t3952, ptr %t3954
  %t3955 = getelementptr i64, ptr %t3950, i64 3
  store i64 %a0, ptr %t3955
  %t3956 = or i64 %t3942, 8
  %t3957 = and i64 %t3956, 7
  %t3958 = icmp eq i64 %t3957, 0
  br i1 %t3958, label %fixfast909, label %fixslow910
fixfast909:
  %t3959 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3942, i64 8)
  %t3960 = extractvalue {i64, i1} %t3959, 0
  %t3961 = extractvalue {i64, i1} %t3959, 1
  br i1 %t3961, label %fixslow910, label %fixmerge911
fixslow910:
  %t3962 = call i64 @rt_sub(i64 %t3942, i64 8)
  br label %fixmerge911
fixmerge911:
  %t3963 = phi i64 [ %t3960, %fixfast909 ], [ %t3962, %fixslow910 ]
  %t3964 = musttail call fastcc i64 @"scheme.base:code_878"(i64 %t3952, i64 2, i64 %t3963, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3964
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector->list"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t3965 = call i64 @rt_vector_length(i64 %a0)
  %t3966 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t3966)
  %t3967 = and i64 %t3966, -8
  %t3968 = inttoptr i64 %t3967 to ptr
  %t3969 = load i64, ptr %t3968
  %t3970 = inttoptr i64 %t3969 to ptr
  %t3971 = call fastcc i64%t3970(i64 %t3966, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3972 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t3972)
  %t3973 = and i64 %t3972, -8
  %t3974 = inttoptr i64 %t3973 to ptr
  %t3975 = load i64, ptr %t3974
  %t3976 = inttoptr i64 %t3975 to ptr
  %t3977 = call fastcc i64%t3976(i64 %t3972, i64 2, i64 2, i64 %t3965, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3978 = call i64 @rt_intern(ptr @.str.sym.35)
  %t3979 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t3979)
  %t3980 = and i64 %t3979, -8
  %t3981 = inttoptr i64 %t3980 to ptr
  %t3982 = load i64, ptr %t3981
  %t3983 = inttoptr i64 %t3982 to ptr
  %t3984 = call fastcc i64%t3983(i64 %t3979, i64 4, i64 %t3978, i64 %t3971, i64 %t3977, i64 %t3965, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t3985 = call ptr @rt_alloc_words(i64 4)
  %t3986 = ptrtoint ptr %t3985 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_878" to i64), ptr %t3985
  %t3987 = or i64 %t3986, 4
  %t3988 = getelementptr i64, ptr %t3985, i64 1
  store i64 %t3971, ptr %t3988
  %t3989 = getelementptr i64, ptr %t3985, i64 2
  store i64 %t3987, ptr %t3989
  %t3990 = getelementptr i64, ptr %t3985, i64 3
  store i64 %a0, ptr %t3990
  %t3991 = or i64 %t3977, 8
  %t3992 = and i64 %t3991, 7
  %t3993 = icmp eq i64 %t3992, 0
  br i1 %t3993, label %fixfast912, label %fixslow913
fixfast912:
  %t3994 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t3977, i64 8)
  %t3995 = extractvalue {i64, i1} %t3994, 0
  %t3996 = extractvalue {i64, i1} %t3994, 1
  br i1 %t3996, label %fixslow913, label %fixmerge914
fixslow913:
  %t3997 = call i64 @rt_sub(i64 %t3977, i64 8)
  br label %fixmerge914
fixmerge914:
  %t3998 = phi i64 [ %t3995, %fixfast912 ], [ %t3997, %fixslow913 ]
  %t3999 = musttail call fastcc i64 @"scheme.base:code_878"(i64 %t3987, i64 2, i64 %t3998, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t3999
}

define fastcc i64 @"scheme.base:code_891"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4004 = icmp eq i64 %argc, 1
  br i1 %t4004, label %argok916, label %arityerr915
arityerr915:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok916:
  %t4005 = and i64 %self, -8
  %t4006 = inttoptr i64 %t4005 to ptr
  %t4007 = getelementptr i64, ptr %t4006, i64 1
  %t4008 = load i64, ptr %t4007
  %t4009 = or i64 %a0, %t4008
  %t4010 = and i64 %t4009, 7
  %t4011 = icmp eq i64 %t4010, 0
  br i1 %t4011, label %fixfast917, label %fixslow918
fixfast917:
  %t4012 = icmp eq i64 %a0, %t4008
  %t4013 = select i1 %t4012, i64 257, i64 1
  br label %fixmerge919
fixslow918:
  %t4014 = call i64 @rt_num_eq(i64 %a0, i64 %t4008)
  br label %fixmerge919
fixmerge919:
  %t4015 = phi i64 [ %t4013, %fixfast917 ], [ %t4014, %fixslow918 ]
  %t4016 = icmp ne i64 %t4015, 1
  br i1 %t4016, label %then920, label %else921
then920:
  %t4017 = and i64 %self, -8
  %t4018 = inttoptr i64 %t4017 to ptr
  %t4019 = getelementptr i64, ptr %t4018, i64 2
  %t4020 = load i64, ptr %t4019
  ret i64 %t4020
else921:
  %t4021 = and i64 %self, -8
  %t4022 = inttoptr i64 %t4021 to ptr
  %t4023 = getelementptr i64, ptr %t4022, i64 2
  %t4024 = load i64, ptr %t4023
  %t4025 = and i64 %self, -8
  %t4026 = inttoptr i64 %t4025 to ptr
  %t4027 = getelementptr i64, ptr %t4026, i64 3
  %t4028 = load i64, ptr %t4027
  %t4029 = or i64 %a0, %t4028
  %t4030 = and i64 %t4029, 7
  %t4031 = icmp eq i64 %t4030, 0
  br i1 %t4031, label %fixfast922, label %fixslow923
fixfast922:
  %t4032 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t4028)
  %t4033 = extractvalue {i64, i1} %t4032, 0
  %t4034 = extractvalue {i64, i1} %t4032, 1
  br i1 %t4034, label %fixslow923, label %fixmerge924
fixslow923:
  %t4035 = call i64 @rt_sub(i64 %a0, i64 %t4028)
  br label %fixmerge924
fixmerge924:
  %t4036 = phi i64 [ %t4033, %fixfast922 ], [ %t4035, %fixslow923 ]
  %t4037 = and i64 %self, -8
  %t4038 = inttoptr i64 %t4037 to ptr
  %t4039 = getelementptr i64, ptr %t4038, i64 4
  %t4040 = load i64, ptr %t4039
  %t4041 = call i64 @rt_vector_ref(i64 %t4040, i64 %a0)
  %t4042 = call i64 @rt_vector_set(i64 %t4024, i64 %t4036, i64 %t4041)
  %t4043 = or i64 %a0, 8
  %t4044 = and i64 %t4043, 7
  %t4045 = icmp eq i64 %t4044, 0
  br i1 %t4045, label %fixfast925, label %fixslow926
fixfast925:
  %t4046 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4047 = extractvalue {i64, i1} %t4046, 0
  %t4048 = extractvalue {i64, i1} %t4046, 1
  br i1 %t4048, label %fixslow926, label %fixmerge927
fixslow926:
  %t4049 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge927
fixmerge927:
  %t4050 = phi i64 [ %t4047, %fixfast925 ], [ %t4049, %fixslow926 ]
  %t4051 = musttail call fastcc i64 @"scheme.base:code_891"(i64 %self, i64 1, i64 %t4050, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4051
}

define fastcc i64 @"scheme.base:code:vector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4052 = icmp sge i64 %argc, 1
  br i1 %t4052, label %argok929, label %arityerr928
arityerr928:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok929:
  %t4053 = call ptr @rt_alloc_words(i64 8)
  %t4054 = getelementptr i64, ptr %t4053, i64 0
  store i64 %a0, ptr %t4054
  %t4055 = getelementptr i64, ptr %t4053, i64 1
  store i64 %a1, ptr %t4055
  %t4056 = getelementptr i64, ptr %t4053, i64 2
  store i64 %a2, ptr %t4056
  %t4057 = getelementptr i64, ptr %t4053, i64 3
  store i64 %a3, ptr %t4057
  %t4058 = getelementptr i64, ptr %t4053, i64 4
  store i64 %a4, ptr %t4058
  %t4059 = getelementptr i64, ptr %t4053, i64 5
  store i64 %a5, ptr %t4059
  %t4060 = getelementptr i64, ptr %t4053, i64 6
  store i64 %a6, ptr %t4060
  %t4061 = getelementptr i64, ptr %t4053, i64 7
  store i64 %a7, ptr %t4061
  %t4062 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t4053, ptr %overflow)
  %t4063 = call i64 @rt_vector_length(i64 %a0)
  %t4064 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4064)
  %t4065 = and i64 %t4064, -8
  %t4066 = inttoptr i64 %t4065 to ptr
  %t4067 = load i64, ptr %t4066
  %t4068 = inttoptr i64 %t4067 to ptr
  %t4069 = call fastcc i64%t4068(i64 %t4064, i64 1, i64 %t4062, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4070 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4070)
  %t4071 = and i64 %t4070, -8
  %t4072 = inttoptr i64 %t4071 to ptr
  %t4073 = load i64, ptr %t4072
  %t4074 = inttoptr i64 %t4073 to ptr
  %t4075 = call fastcc i64%t4074(i64 %t4070, i64 2, i64 %t4062, i64 %t4063, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4076 = call i64 @rt_intern(ptr @.str.sym.36)
  %t4077 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4077)
  %t4078 = and i64 %t4077, -8
  %t4079 = inttoptr i64 %t4078 to ptr
  %t4080 = load i64, ptr %t4079
  %t4081 = inttoptr i64 %t4080 to ptr
  %t4082 = call fastcc i64%t4081(i64 %t4077, i64 4, i64 %t4076, i64 %t4069, i64 %t4075, i64 %t4063, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4083 = or i64 %t4075, %t4069
  %t4084 = and i64 %t4083, 7
  %t4085 = icmp eq i64 %t4084, 0
  br i1 %t4085, label %fixfast930, label %fixslow931
fixfast930:
  %t4086 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4075, i64 %t4069)
  %t4087 = extractvalue {i64, i1} %t4086, 0
  %t4088 = extractvalue {i64, i1} %t4086, 1
  br i1 %t4088, label %fixslow931, label %fixmerge932
fixslow931:
  %t4089 = call i64 @rt_sub(i64 %t4075, i64 %t4069)
  br label %fixmerge932
fixmerge932:
  %t4090 = phi i64 [ %t4087, %fixfast930 ], [ %t4089, %fixslow931 ]
  %t4091 = call i64 @rt_make_vector(i64 %t4090, i64 0)
  %t4092 = call ptr @rt_alloc_words(i64 6)
  %t4093 = ptrtoint ptr %t4092 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_891" to i64), ptr %t4092
  %t4094 = or i64 %t4093, 4
  %t4095 = getelementptr i64, ptr %t4092, i64 1
  store i64 %t4075, ptr %t4095
  %t4096 = getelementptr i64, ptr %t4092, i64 2
  store i64 %t4091, ptr %t4096
  %t4097 = getelementptr i64, ptr %t4092, i64 3
  store i64 %t4069, ptr %t4097
  %t4098 = getelementptr i64, ptr %t4092, i64 4
  store i64 %a0, ptr %t4098
  %t4099 = getelementptr i64, ptr %t4092, i64 5
  store i64 %t4094, ptr %t4099
  %t4100 = musttail call fastcc i64 @"scheme.base:code_891"(i64 %t4094, i64 1, i64 %t4069, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4100
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4101 = call i64 @rt_vector_length(i64 %a0)
  %t4102 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4102)
  %t4103 = and i64 %t4102, -8
  %t4104 = inttoptr i64 %t4103 to ptr
  %t4105 = load i64, ptr %t4104
  %t4106 = inttoptr i64 %t4105 to ptr
  %t4107 = call fastcc i64%t4106(i64 %t4102, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4108 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4108)
  %t4109 = and i64 %t4108, -8
  %t4110 = inttoptr i64 %t4109 to ptr
  %t4111 = load i64, ptr %t4110
  %t4112 = inttoptr i64 %t4111 to ptr
  %t4113 = call fastcc i64%t4112(i64 %t4108, i64 2, i64 2, i64 %t4101, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4114 = call i64 @rt_intern(ptr @.str.sym.36)
  %t4115 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4115)
  %t4116 = and i64 %t4115, -8
  %t4117 = inttoptr i64 %t4116 to ptr
  %t4118 = load i64, ptr %t4117
  %t4119 = inttoptr i64 %t4118 to ptr
  %t4120 = call fastcc i64%t4119(i64 %t4115, i64 4, i64 %t4114, i64 %t4107, i64 %t4113, i64 %t4101, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4121 = or i64 %t4113, %t4107
  %t4122 = and i64 %t4121, 7
  %t4123 = icmp eq i64 %t4122, 0
  br i1 %t4123, label %fixfast933, label %fixslow934
fixfast933:
  %t4124 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4113, i64 %t4107)
  %t4125 = extractvalue {i64, i1} %t4124, 0
  %t4126 = extractvalue {i64, i1} %t4124, 1
  br i1 %t4126, label %fixslow934, label %fixmerge935
fixslow934:
  %t4127 = call i64 @rt_sub(i64 %t4113, i64 %t4107)
  br label %fixmerge935
fixmerge935:
  %t4128 = phi i64 [ %t4125, %fixfast933 ], [ %t4127, %fixslow934 ]
  %t4129 = call i64 @rt_make_vector(i64 %t4128, i64 0)
  %t4130 = call ptr @rt_alloc_words(i64 6)
  %t4131 = ptrtoint ptr %t4130 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_891" to i64), ptr %t4130
  %t4132 = or i64 %t4131, 4
  %t4133 = getelementptr i64, ptr %t4130, i64 1
  store i64 %t4113, ptr %t4133
  %t4134 = getelementptr i64, ptr %t4130, i64 2
  store i64 %t4129, ptr %t4134
  %t4135 = getelementptr i64, ptr %t4130, i64 3
  store i64 %t4107, ptr %t4135
  %t4136 = getelementptr i64, ptr %t4130, i64 4
  store i64 %a0, ptr %t4136
  %t4137 = getelementptr i64, ptr %t4130, i64 5
  store i64 %t4132, ptr %t4137
  %t4138 = musttail call fastcc i64 @"scheme.base:code_891"(i64 %t4132, i64 1, i64 %t4107, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4138
}

define fastcc i64 @"scheme.base:code_907"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4143 = icmp eq i64 %argc, 1
  br i1 %t4143, label %argok937, label %arityerr936
arityerr936:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok937:
  %t4144 = and i64 %self, -8
  %t4145 = inttoptr i64 %t4144 to ptr
  %t4146 = getelementptr i64, ptr %t4145, i64 1
  %t4147 = load i64, ptr %t4146
  %t4148 = or i64 %a0, %t4147
  %t4149 = and i64 %t4148, 7
  %t4150 = icmp eq i64 %t4149, 0
  br i1 %t4150, label %fixfast938, label %fixslow939
fixfast938:
  %t4151 = icmp eq i64 %a0, %t4147
  %t4152 = select i1 %t4151, i64 257, i64 1
  br label %fixmerge940
fixslow939:
  %t4153 = call i64 @rt_num_eq(i64 %a0, i64 %t4147)
  br label %fixmerge940
fixmerge940:
  %t4154 = phi i64 [ %t4152, %fixfast938 ], [ %t4153, %fixslow939 ]
  %t4155 = icmp ne i64 %t4154, 1
  br i1 %t4155, label %then941, label %else942
then941:
  %t4156 = and i64 %self, -8
  %t4157 = inttoptr i64 %t4156 to ptr
  %t4158 = getelementptr i64, ptr %t4157, i64 3
  %t4159 = load i64, ptr %t4158
  %t4160 = call i64 @rt_cdr(i64 %t4159)
  %t4161 = and i64 %self, -8
  %t4162 = inttoptr i64 %t4161 to ptr
  %t4163 = getelementptr i64, ptr %t4162, i64 4
  %t4164 = load i64, ptr %t4163
  %t4165 = and i64 %self, -8
  %t4166 = inttoptr i64 %t4165 to ptr
  %t4167 = getelementptr i64, ptr %t4166, i64 1
  %t4168 = load i64, ptr %t4167
  %t4169 = or i64 %t4164, %t4168
  %t4170 = and i64 %t4169, 7
  %t4171 = icmp eq i64 %t4170, 0
  br i1 %t4171, label %fixfast943, label %fixslow944
fixfast943:
  %t4172 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4164, i64 %t4168)
  %t4173 = extractvalue {i64, i1} %t4172, 0
  %t4174 = extractvalue {i64, i1} %t4172, 1
  br i1 %t4174, label %fixslow944, label %fixmerge945
fixslow944:
  %t4175 = call i64 @rt_add(i64 %t4164, i64 %t4168)
  br label %fixmerge945
fixmerge945:
  %t4176 = phi i64 [ %t4173, %fixfast943 ], [ %t4175, %fixslow944 ]
  %t4177 = and i64 %self, -8
  %t4178 = inttoptr i64 %t4177 to ptr
  %t4179 = getelementptr i64, ptr %t4178, i64 2
  %t4180 = load i64, ptr %t4179
  %t4181 = musttail call fastcc i64 @"scheme.base:code_905"(i64 %t4180, i64 2, i64 %t4160, i64 %t4176, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4181
else942:
  %t4182 = and i64 %self, -8
  %t4183 = inttoptr i64 %t4182 to ptr
  %t4184 = getelementptr i64, ptr %t4183, i64 5
  %t4185 = load i64, ptr %t4184
  %t4186 = and i64 %self, -8
  %t4187 = inttoptr i64 %t4186 to ptr
  %t4188 = getelementptr i64, ptr %t4187, i64 4
  %t4189 = load i64, ptr %t4188
  %t4190 = or i64 %t4189, %a0
  %t4191 = and i64 %t4190, 7
  %t4192 = icmp eq i64 %t4191, 0
  br i1 %t4192, label %fixfast946, label %fixslow947
fixfast946:
  %t4193 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4189, i64 %a0)
  %t4194 = extractvalue {i64, i1} %t4193, 0
  %t4195 = extractvalue {i64, i1} %t4193, 1
  br i1 %t4195, label %fixslow947, label %fixmerge948
fixslow947:
  %t4196 = call i64 @rt_add(i64 %t4189, i64 %a0)
  br label %fixmerge948
fixmerge948:
  %t4197 = phi i64 [ %t4194, %fixfast946 ], [ %t4196, %fixslow947 ]
  %t4198 = and i64 %self, -8
  %t4199 = inttoptr i64 %t4198 to ptr
  %t4200 = getelementptr i64, ptr %t4199, i64 6
  %t4201 = load i64, ptr %t4200
  %t4202 = call i64 @rt_vector_ref(i64 %t4201, i64 %a0)
  %t4203 = call i64 @rt_vector_set(i64 %t4185, i64 %t4197, i64 %t4202)
  %t4204 = or i64 %a0, 8
  %t4205 = and i64 %t4204, 7
  %t4206 = icmp eq i64 %t4205, 0
  br i1 %t4206, label %fixfast949, label %fixslow950
fixfast949:
  %t4207 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4208 = extractvalue {i64, i1} %t4207, 0
  %t4209 = extractvalue {i64, i1} %t4207, 1
  br i1 %t4209, label %fixslow950, label %fixmerge951
fixslow950:
  %t4210 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge951
fixmerge951:
  %t4211 = phi i64 [ %t4208, %fixfast949 ], [ %t4210, %fixslow950 ]
  %t4212 = musttail call fastcc i64 @"scheme.base:code_907"(i64 %self, i64 1, i64 %t4211, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4212
}

define fastcc i64 @"scheme.base:code_905"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4213 = icmp eq i64 %argc, 2
  br i1 %t4213, label %argok953, label %arityerr952
arityerr952:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok953:
  %t4214 = call i64 @rt_null_p(i64 %a0)
  %t4215 = icmp ne i64 %t4214, 1
  br i1 %t4215, label %then954, label %else955
then954:
  %t4216 = and i64 %self, -8
  %t4217 = inttoptr i64 %t4216 to ptr
  %t4218 = getelementptr i64, ptr %t4217, i64 1
  %t4219 = load i64, ptr %t4218
  ret i64 %t4219
else955:
  %t4220 = call i64 @rt_car(i64 %a0)
  %t4221 = call i64 @rt_vector_length(i64 %t4220)
  %t4222 = call ptr @rt_alloc_words(i64 8)
  %t4223 = ptrtoint ptr %t4222 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_907" to i64), ptr %t4222
  %t4224 = or i64 %t4223, 4
  %t4225 = getelementptr i64, ptr %t4222, i64 1
  store i64 %t4221, ptr %t4225
  %t4226 = and i64 %self, -8
  %t4227 = inttoptr i64 %t4226 to ptr
  %t4228 = getelementptr i64, ptr %t4227, i64 2
  %t4229 = load i64, ptr %t4228
  %t4230 = getelementptr i64, ptr %t4222, i64 2
  store i64 %t4229, ptr %t4230
  %t4231 = getelementptr i64, ptr %t4222, i64 3
  store i64 %a0, ptr %t4231
  %t4232 = getelementptr i64, ptr %t4222, i64 4
  store i64 %a1, ptr %t4232
  %t4233 = and i64 %self, -8
  %t4234 = inttoptr i64 %t4233 to ptr
  %t4235 = getelementptr i64, ptr %t4234, i64 1
  %t4236 = load i64, ptr %t4235
  %t4237 = getelementptr i64, ptr %t4222, i64 5
  store i64 %t4236, ptr %t4237
  %t4238 = getelementptr i64, ptr %t4222, i64 6
  store i64 %t4220, ptr %t4238
  %t4239 = getelementptr i64, ptr %t4222, i64 7
  store i64 %t4224, ptr %t4239
  %t4240 = musttail call fastcc i64 @"scheme.base:code_907"(i64 %t4224, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4240
}

define fastcc i64 @"scheme.base:code:vector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4241 = icmp sge i64 %argc, 0
  br i1 %t4241, label %argok957, label %arityerr956
arityerr956:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok957:
  %t4242 = call ptr @rt_alloc_words(i64 8)
  %t4243 = getelementptr i64, ptr %t4242, i64 0
  store i64 %a0, ptr %t4243
  %t4244 = getelementptr i64, ptr %t4242, i64 1
  store i64 %a1, ptr %t4244
  %t4245 = getelementptr i64, ptr %t4242, i64 2
  store i64 %a2, ptr %t4245
  %t4246 = getelementptr i64, ptr %t4242, i64 3
  store i64 %a3, ptr %t4246
  %t4247 = getelementptr i64, ptr %t4242, i64 4
  store i64 %a4, ptr %t4247
  %t4248 = getelementptr i64, ptr %t4242, i64 5
  store i64 %a5, ptr %t4248
  %t4249 = getelementptr i64, ptr %t4242, i64 6
  store i64 %a6, ptr %t4249
  %t4250 = getelementptr i64, ptr %t4242, i64 7
  store i64 %a7, ptr %t4250
  %t4251 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t4242, ptr %overflow)
  %t4252 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t4252)
  %t4253 = and i64 %t4252, -8
  %t4254 = inttoptr i64 %t4253 to ptr
  %t4255 = load i64, ptr %t4254
  %t4256 = inttoptr i64 %t4255 to ptr
  %t4257 = call fastcc i64%t4256(i64 %t4252, i64 1, i64 %t4251, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4258 = call i64 @rt_make_vector(i64 %t4257, i64 0)
  %t4259 = call ptr @rt_alloc_words(i64 3)
  %t4260 = ptrtoint ptr %t4259 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_905" to i64), ptr %t4259
  %t4261 = or i64 %t4260, 4
  %t4262 = getelementptr i64, ptr %t4259, i64 1
  store i64 %t4258, ptr %t4262
  %t4263 = getelementptr i64, ptr %t4259, i64 2
  store i64 %t4261, ptr %t4263
  %t4264 = musttail call fastcc i64 @"scheme.base:code_905"(i64 %t4261, i64 2, i64 %t4251, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4264
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4265 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t4265)
  %t4266 = and i64 %t4265, -8
  %t4267 = inttoptr i64 %t4266 to ptr
  %t4268 = load i64, ptr %t4267
  %t4269 = inttoptr i64 %t4268 to ptr
  %t4270 = call fastcc i64%t4269(i64 %t4265, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4271 = call i64 @rt_make_vector(i64 %t4270, i64 0)
  %t4272 = call ptr @rt_alloc_words(i64 3)
  %t4273 = ptrtoint ptr %t4272 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_905" to i64), ptr %t4272
  %t4274 = or i64 %t4273, 4
  %t4275 = getelementptr i64, ptr %t4272, i64 1
  store i64 %t4271, ptr %t4275
  %t4276 = getelementptr i64, ptr %t4272, i64 2
  store i64 %t4274, ptr %t4276
  %t4277 = musttail call fastcc i64 @"scheme.base:code_905"(i64 %t4274, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4277
}

define fastcc i64 @"scheme.base:code:vec-total"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4282 = icmp eq i64 %argc, 1
  br i1 %t4282, label %argok959, label %arityerr958
arityerr958:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok959:
  %t4283 = call i64 @rt_null_p(i64 %a0)
  %t4284 = icmp ne i64 %t4283, 1
  br i1 %t4284, label %then960, label %else961
then960:
  ret i64 0
else961:
  %t4285 = call i64 @rt_car(i64 %a0)
  %t4286 = call i64 @rt_vector_length(i64 %t4285)
  %t4287 = call i64 @rt_cdr(i64 %a0)
  %t4288 = load i64, ptr @"scheme.base:vec-total"
  call void @rt_check_callable(i64 %t4288)
  %t4289 = and i64 %t4288, -8
  %t4290 = inttoptr i64 %t4289 to ptr
  %t4291 = load i64, ptr %t4290
  %t4292 = inttoptr i64 %t4291 to ptr
  %t4293 = call fastcc i64%t4292(i64 %t4288, i64 1, i64 %t4287, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4294 = or i64 %t4286, %t4293
  %t4295 = and i64 %t4294, 7
  %t4296 = icmp eq i64 %t4295, 0
  br i1 %t4296, label %fixfast962, label %fixslow963
fixfast962:
  %t4297 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4286, i64 %t4293)
  %t4298 = extractvalue {i64, i1} %t4297, 0
  %t4299 = extractvalue {i64, i1} %t4297, 1
  br i1 %t4299, label %fixslow963, label %fixmerge964
fixslow963:
  %t4300 = call i64 @rt_add(i64 %t4286, i64 %t4293)
  br label %fixmerge964
fixmerge964:
  %t4301 = phi i64 [ %t4298, %fixfast962 ], [ %t4300, %fixslow963 ]
  ret i64 %t4301
}

define fastcc i64 @"scheme.base:code_922"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4306 = icmp eq i64 %argc, 1
  br i1 %t4306, label %argok966, label %arityerr965
arityerr965:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok966:
  %t4307 = and i64 %self, -8
  %t4308 = inttoptr i64 %t4307 to ptr
  %t4309 = getelementptr i64, ptr %t4308, i64 1
  %t4310 = load i64, ptr %t4309
  %t4311 = or i64 %a0, %t4310
  %t4312 = and i64 %t4311, 7
  %t4313 = icmp eq i64 %t4312, 0
  br i1 %t4313, label %fixfast967, label %fixslow968
fixfast967:
  %t4314 = icmp eq i64 %a0, %t4310
  %t4315 = select i1 %t4314, i64 257, i64 1
  br label %fixmerge969
fixslow968:
  %t4316 = call i64 @rt_num_eq(i64 %a0, i64 %t4310)
  br label %fixmerge969
fixmerge969:
  %t4317 = phi i64 [ %t4315, %fixfast967 ], [ %t4316, %fixslow968 ]
  %t4318 = icmp ne i64 %t4317, 1
  br i1 %t4318, label %then970, label %else971
then970:
  %t4319 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t4319)
  %t4320 = and i64 %t4319, -8
  %t4321 = inttoptr i64 %t4320 to ptr
  %t4322 = load i64, ptr %t4321
  %t4323 = inttoptr i64 %t4322 to ptr
  %t4324 = musttail call fastcc i64 %t4323(i64 %t4319, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4324
else971:
  %t4325 = and i64 %self, -8
  %t4326 = inttoptr i64 %t4325 to ptr
  %t4327 = getelementptr i64, ptr %t4326, i64 2
  %t4328 = load i64, ptr %t4327
  %t4329 = and i64 %self, -8
  %t4330 = inttoptr i64 %t4329 to ptr
  %t4331 = getelementptr i64, ptr %t4330, i64 3
  %t4332 = load i64, ptr %t4331
  %t4333 = call i64 @rt_vector_set(i64 %t4328, i64 %a0, i64 %t4332)
  %t4334 = or i64 %a0, 8
  %t4335 = and i64 %t4334, 7
  %t4336 = icmp eq i64 %t4335, 0
  br i1 %t4336, label %fixfast972, label %fixslow973
fixfast972:
  %t4337 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4338 = extractvalue {i64, i1} %t4337, 0
  %t4339 = extractvalue {i64, i1} %t4337, 1
  br i1 %t4339, label %fixslow973, label %fixmerge974
fixslow973:
  %t4340 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge974
fixmerge974:
  %t4341 = phi i64 [ %t4338, %fixfast972 ], [ %t4340, %fixslow973 ]
  %t4342 = musttail call fastcc i64 @"scheme.base:code_922"(i64 %self, i64 1, i64 %t4341, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4342
}

define fastcc i64 @"scheme.base:code:vector-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4343 = icmp sge i64 %argc, 2
  br i1 %t4343, label %argok976, label %arityerr975
arityerr975:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok976:
  %t4344 = call ptr @rt_alloc_words(i64 8)
  %t4345 = getelementptr i64, ptr %t4344, i64 0
  store i64 %a0, ptr %t4345
  %t4346 = getelementptr i64, ptr %t4344, i64 1
  store i64 %a1, ptr %t4346
  %t4347 = getelementptr i64, ptr %t4344, i64 2
  store i64 %a2, ptr %t4347
  %t4348 = getelementptr i64, ptr %t4344, i64 3
  store i64 %a3, ptr %t4348
  %t4349 = getelementptr i64, ptr %t4344, i64 4
  store i64 %a4, ptr %t4349
  %t4350 = getelementptr i64, ptr %t4344, i64 5
  store i64 %a5, ptr %t4350
  %t4351 = getelementptr i64, ptr %t4344, i64 6
  store i64 %a6, ptr %t4351
  %t4352 = getelementptr i64, ptr %t4344, i64 7
  store i64 %a7, ptr %t4352
  %t4353 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t4344, ptr %overflow)
  %t4354 = call i64 @rt_vector_length(i64 %a0)
  %t4355 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4355)
  %t4356 = and i64 %t4355, -8
  %t4357 = inttoptr i64 %t4356 to ptr
  %t4358 = load i64, ptr %t4357
  %t4359 = inttoptr i64 %t4358 to ptr
  %t4360 = call fastcc i64%t4359(i64 %t4355, i64 1, i64 %t4353, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4361 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4361)
  %t4362 = and i64 %t4361, -8
  %t4363 = inttoptr i64 %t4362 to ptr
  %t4364 = load i64, ptr %t4363
  %t4365 = inttoptr i64 %t4364 to ptr
  %t4366 = call fastcc i64%t4365(i64 %t4361, i64 2, i64 %t4353, i64 %t4354, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4367 = call i64 @rt_intern(ptr @.str.sym.37)
  %t4368 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4368)
  %t4369 = and i64 %t4368, -8
  %t4370 = inttoptr i64 %t4369 to ptr
  %t4371 = load i64, ptr %t4370
  %t4372 = inttoptr i64 %t4371 to ptr
  %t4373 = call fastcc i64%t4372(i64 %t4368, i64 4, i64 %t4367, i64 %t4360, i64 %t4366, i64 %t4354, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4374 = call ptr @rt_alloc_words(i64 5)
  %t4375 = ptrtoint ptr %t4374 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_922" to i64), ptr %t4374
  %t4376 = or i64 %t4375, 4
  %t4377 = getelementptr i64, ptr %t4374, i64 1
  store i64 %t4366, ptr %t4377
  %t4378 = getelementptr i64, ptr %t4374, i64 2
  store i64 %a0, ptr %t4378
  %t4379 = getelementptr i64, ptr %t4374, i64 3
  store i64 %a1, ptr %t4379
  %t4380 = getelementptr i64, ptr %t4374, i64 4
  store i64 %t4376, ptr %t4380
  %t4381 = musttail call fastcc i64 @"scheme.base:code_922"(i64 %t4376, i64 1, i64 %t4360, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4381
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4382 = call i64 @rt_vector_length(i64 %a0)
  %t4383 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4383)
  %t4384 = and i64 %t4383, -8
  %t4385 = inttoptr i64 %t4384 to ptr
  %t4386 = load i64, ptr %t4385
  %t4387 = inttoptr i64 %t4386 to ptr
  %t4388 = call fastcc i64%t4387(i64 %t4383, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4389 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4389)
  %t4390 = and i64 %t4389, -8
  %t4391 = inttoptr i64 %t4390 to ptr
  %t4392 = load i64, ptr %t4391
  %t4393 = inttoptr i64 %t4392 to ptr
  %t4394 = call fastcc i64%t4393(i64 %t4389, i64 2, i64 2, i64 %t4382, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4395 = call i64 @rt_intern(ptr @.str.sym.37)
  %t4396 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4396)
  %t4397 = and i64 %t4396, -8
  %t4398 = inttoptr i64 %t4397 to ptr
  %t4399 = load i64, ptr %t4398
  %t4400 = inttoptr i64 %t4399 to ptr
  %t4401 = call fastcc i64%t4400(i64 %t4396, i64 4, i64 %t4395, i64 %t4388, i64 %t4394, i64 %t4382, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4402 = call ptr @rt_alloc_words(i64 5)
  %t4403 = ptrtoint ptr %t4402 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_922" to i64), ptr %t4402
  %t4404 = or i64 %t4403, 4
  %t4405 = getelementptr i64, ptr %t4402, i64 1
  store i64 %t4394, ptr %t4405
  %t4406 = getelementptr i64, ptr %t4402, i64 2
  store i64 %a0, ptr %t4406
  %t4407 = getelementptr i64, ptr %t4402, i64 3
  store i64 %a1, ptr %t4407
  %t4408 = getelementptr i64, ptr %t4402, i64 4
  store i64 %t4404, ptr %t4408
  %t4409 = musttail call fastcc i64 @"scheme.base:code_922"(i64 %t4404, i64 1, i64 %t4388, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4409
}

define fastcc i64 @"scheme.base:code_942"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4414 = icmp eq i64 %argc, 1
  br i1 %t4414, label %argok978, label %arityerr977
arityerr977:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok978:
  %t4415 = or i64 %a0, 0
  %t4416 = and i64 %t4415, 7
  %t4417 = icmp eq i64 %t4416, 0
  br i1 %t4417, label %fixfast979, label %fixslow980
fixfast979:
  %t4418 = icmp slt i64 %a0, 0
  %t4419 = select i1 %t4418, i64 257, i64 1
  br label %fixmerge981
fixslow980:
  %t4420 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge981
fixmerge981:
  %t4421 = phi i64 [ %t4419, %fixfast979 ], [ %t4420, %fixslow980 ]
  %t4422 = icmp ne i64 %t4421, 1
  br i1 %t4422, label %then982, label %else983
then982:
  %t4423 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t4423)
  %t4424 = and i64 %t4423, -8
  %t4425 = inttoptr i64 %t4424 to ptr
  %t4426 = load i64, ptr %t4425
  %t4427 = inttoptr i64 %t4426 to ptr
  %t4428 = musttail call fastcc i64 %t4427(i64 %t4423, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4428
else983:
  %t4429 = and i64 %self, -8
  %t4430 = inttoptr i64 %t4429 to ptr
  %t4431 = getelementptr i64, ptr %t4430, i64 1
  %t4432 = load i64, ptr %t4431
  %t4433 = and i64 %self, -8
  %t4434 = inttoptr i64 %t4433 to ptr
  %t4435 = getelementptr i64, ptr %t4434, i64 2
  %t4436 = load i64, ptr %t4435
  %t4437 = or i64 %t4436, %a0
  %t4438 = and i64 %t4437, 7
  %t4439 = icmp eq i64 %t4438, 0
  br i1 %t4439, label %fixfast984, label %fixslow985
fixfast984:
  %t4440 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4436, i64 %a0)
  %t4441 = extractvalue {i64, i1} %t4440, 0
  %t4442 = extractvalue {i64, i1} %t4440, 1
  br i1 %t4442, label %fixslow985, label %fixmerge986
fixslow985:
  %t4443 = call i64 @rt_add(i64 %t4436, i64 %a0)
  br label %fixmerge986
fixmerge986:
  %t4444 = phi i64 [ %t4441, %fixfast984 ], [ %t4443, %fixslow985 ]
  %t4445 = and i64 %self, -8
  %t4446 = inttoptr i64 %t4445 to ptr
  %t4447 = getelementptr i64, ptr %t4446, i64 3
  %t4448 = load i64, ptr %t4447
  %t4449 = and i64 %self, -8
  %t4450 = inttoptr i64 %t4449 to ptr
  %t4451 = getelementptr i64, ptr %t4450, i64 4
  %t4452 = load i64, ptr %t4451
  %t4453 = or i64 %t4452, %a0
  %t4454 = and i64 %t4453, 7
  %t4455 = icmp eq i64 %t4454, 0
  br i1 %t4455, label %fixfast987, label %fixslow988
fixfast987:
  %t4456 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4452, i64 %a0)
  %t4457 = extractvalue {i64, i1} %t4456, 0
  %t4458 = extractvalue {i64, i1} %t4456, 1
  br i1 %t4458, label %fixslow988, label %fixmerge989
fixslow988:
  %t4459 = call i64 @rt_add(i64 %t4452, i64 %a0)
  br label %fixmerge989
fixmerge989:
  %t4460 = phi i64 [ %t4457, %fixfast987 ], [ %t4459, %fixslow988 ]
  %t4461 = call i64 @rt_vector_ref(i64 %t4448, i64 %t4460)
  %t4462 = call i64 @rt_vector_set(i64 %t4432, i64 %t4444, i64 %t4461)
  %t4463 = or i64 %a0, 8
  %t4464 = and i64 %t4463, 7
  %t4465 = icmp eq i64 %t4464, 0
  br i1 %t4465, label %fixfast990, label %fixslow991
fixfast990:
  %t4466 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t4467 = extractvalue {i64, i1} %t4466, 0
  %t4468 = extractvalue {i64, i1} %t4466, 1
  br i1 %t4468, label %fixslow991, label %fixmerge992
fixslow991:
  %t4469 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge992
fixmerge992:
  %t4470 = phi i64 [ %t4467, %fixfast990 ], [ %t4469, %fixslow991 ]
  %t4471 = musttail call fastcc i64 @"scheme.base:code_942"(i64 %self, i64 1, i64 %t4470, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4471
}

define fastcc i64 @"scheme.base:code_944"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4472 = icmp eq i64 %argc, 1
  br i1 %t4472, label %argok994, label %arityerr993
arityerr993:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok994:
  %t4473 = and i64 %self, -8
  %t4474 = inttoptr i64 %t4473 to ptr
  %t4475 = getelementptr i64, ptr %t4474, i64 1
  %t4476 = load i64, ptr %t4475
  %t4477 = and i64 %self, -8
  %t4478 = inttoptr i64 %t4477 to ptr
  %t4479 = getelementptr i64, ptr %t4478, i64 2
  %t4480 = load i64, ptr %t4479
  %t4481 = or i64 %t4476, %t4480
  %t4482 = and i64 %t4481, 7
  %t4483 = icmp eq i64 %t4482, 0
  br i1 %t4483, label %fixfast995, label %fixslow996
fixfast995:
  %t4484 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4476, i64 %t4480)
  %t4485 = extractvalue {i64, i1} %t4484, 0
  %t4486 = extractvalue {i64, i1} %t4484, 1
  br i1 %t4486, label %fixslow996, label %fixmerge997
fixslow996:
  %t4487 = call i64 @rt_sub(i64 %t4476, i64 %t4480)
  br label %fixmerge997
fixmerge997:
  %t4488 = phi i64 [ %t4485, %fixfast995 ], [ %t4487, %fixslow996 ]
  %t4489 = or i64 %a0, %t4488
  %t4490 = and i64 %t4489, 7
  %t4491 = icmp eq i64 %t4490, 0
  br i1 %t4491, label %fixfast998, label %fixslow999
fixfast998:
  %t4492 = icmp eq i64 %a0, %t4488
  %t4493 = select i1 %t4492, i64 257, i64 1
  br label %fixmerge1000
fixslow999:
  %t4494 = call i64 @rt_num_eq(i64 %a0, i64 %t4488)
  br label %fixmerge1000
fixmerge1000:
  %t4495 = phi i64 [ %t4493, %fixfast998 ], [ %t4494, %fixslow999 ]
  %t4496 = icmp ne i64 %t4495, 1
  br i1 %t4496, label %then1001, label %else1002
then1001:
  %t4497 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t4497)
  %t4498 = and i64 %t4497, -8
  %t4499 = inttoptr i64 %t4498 to ptr
  %t4500 = load i64, ptr %t4499
  %t4501 = inttoptr i64 %t4500 to ptr
  %t4502 = musttail call fastcc i64 %t4501(i64 %t4497, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4502
else1002:
  %t4503 = and i64 %self, -8
  %t4504 = inttoptr i64 %t4503 to ptr
  %t4505 = getelementptr i64, ptr %t4504, i64 3
  %t4506 = load i64, ptr %t4505
  %t4507 = and i64 %self, -8
  %t4508 = inttoptr i64 %t4507 to ptr
  %t4509 = getelementptr i64, ptr %t4508, i64 4
  %t4510 = load i64, ptr %t4509
  %t4511 = or i64 %t4510, %a0
  %t4512 = and i64 %t4511, 7
  %t4513 = icmp eq i64 %t4512, 0
  br i1 %t4513, label %fixfast1003, label %fixslow1004
fixfast1003:
  %t4514 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4510, i64 %a0)
  %t4515 = extractvalue {i64, i1} %t4514, 0
  %t4516 = extractvalue {i64, i1} %t4514, 1
  br i1 %t4516, label %fixslow1004, label %fixmerge1005
fixslow1004:
  %t4517 = call i64 @rt_add(i64 %t4510, i64 %a0)
  br label %fixmerge1005
fixmerge1005:
  %t4518 = phi i64 [ %t4515, %fixfast1003 ], [ %t4517, %fixslow1004 ]
  %t4519 = and i64 %self, -8
  %t4520 = inttoptr i64 %t4519 to ptr
  %t4521 = getelementptr i64, ptr %t4520, i64 5
  %t4522 = load i64, ptr %t4521
  %t4523 = and i64 %self, -8
  %t4524 = inttoptr i64 %t4523 to ptr
  %t4525 = getelementptr i64, ptr %t4524, i64 2
  %t4526 = load i64, ptr %t4525
  %t4527 = or i64 %t4526, %a0
  %t4528 = and i64 %t4527, 7
  %t4529 = icmp eq i64 %t4528, 0
  br i1 %t4529, label %fixfast1006, label %fixslow1007
fixfast1006:
  %t4530 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t4526, i64 %a0)
  %t4531 = extractvalue {i64, i1} %t4530, 0
  %t4532 = extractvalue {i64, i1} %t4530, 1
  br i1 %t4532, label %fixslow1007, label %fixmerge1008
fixslow1007:
  %t4533 = call i64 @rt_add(i64 %t4526, i64 %a0)
  br label %fixmerge1008
fixmerge1008:
  %t4534 = phi i64 [ %t4531, %fixfast1006 ], [ %t4533, %fixslow1007 ]
  %t4535 = call i64 @rt_vector_ref(i64 %t4522, i64 %t4534)
  %t4536 = call i64 @rt_vector_set(i64 %t4506, i64 %t4518, i64 %t4535)
  %t4537 = or i64 %a0, 8
  %t4538 = and i64 %t4537, 7
  %t4539 = icmp eq i64 %t4538, 0
  br i1 %t4539, label %fixfast1009, label %fixslow1010
fixfast1009:
  %t4540 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4541 = extractvalue {i64, i1} %t4540, 0
  %t4542 = extractvalue {i64, i1} %t4540, 1
  br i1 %t4542, label %fixslow1010, label %fixmerge1011
fixslow1010:
  %t4543 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1011
fixmerge1011:
  %t4544 = phi i64 [ %t4541, %fixfast1009 ], [ %t4543, %fixslow1010 ]
  %t4545 = musttail call fastcc i64 @"scheme.base:code_944"(i64 %self, i64 1, i64 %t4544, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4545
}

define fastcc i64 @"scheme.base:code:vector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4546 = icmp sge i64 %argc, 3
  br i1 %t4546, label %argok1013, label %arityerr1012
arityerr1012:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1013:
  %t4547 = call ptr @rt_alloc_words(i64 8)
  %t4548 = getelementptr i64, ptr %t4547, i64 0
  store i64 %a0, ptr %t4548
  %t4549 = getelementptr i64, ptr %t4547, i64 1
  store i64 %a1, ptr %t4549
  %t4550 = getelementptr i64, ptr %t4547, i64 2
  store i64 %a2, ptr %t4550
  %t4551 = getelementptr i64, ptr %t4547, i64 3
  store i64 %a3, ptr %t4551
  %t4552 = getelementptr i64, ptr %t4547, i64 4
  store i64 %a4, ptr %t4552
  %t4553 = getelementptr i64, ptr %t4547, i64 5
  store i64 %a5, ptr %t4553
  %t4554 = getelementptr i64, ptr %t4547, i64 6
  store i64 %a6, ptr %t4554
  %t4555 = getelementptr i64, ptr %t4547, i64 7
  store i64 %a7, ptr %t4555
  %t4556 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %t4547, ptr %overflow)
  %t4557 = call i64 @rt_vector_length(i64 %a2)
  %t4558 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4558)
  %t4559 = and i64 %t4558, -8
  %t4560 = inttoptr i64 %t4559 to ptr
  %t4561 = load i64, ptr %t4560
  %t4562 = inttoptr i64 %t4561 to ptr
  %t4563 = call fastcc i64%t4562(i64 %t4558, i64 1, i64 %t4556, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4564 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4564)
  %t4565 = and i64 %t4564, -8
  %t4566 = inttoptr i64 %t4565 to ptr
  %t4567 = load i64, ptr %t4566
  %t4568 = inttoptr i64 %t4567 to ptr
  %t4569 = call fastcc i64%t4568(i64 %t4564, i64 2, i64 %t4556, i64 %t4557, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4570 = call i64 @rt_intern(ptr @.str.sym.38)
  %t4571 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4571)
  %t4572 = and i64 %t4571, -8
  %t4573 = inttoptr i64 %t4572 to ptr
  %t4574 = load i64, ptr %t4573
  %t4575 = inttoptr i64 %t4574 to ptr
  %t4576 = call fastcc i64%t4575(i64 %t4571, i64 4, i64 %t4570, i64 %t4563, i64 %t4569, i64 %t4557, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4577 = call i64 @rt_intern(ptr @.str.sym.38)
  %t4578 = or i64 %t4569, %t4563
  %t4579 = and i64 %t4578, 7
  %t4580 = icmp eq i64 %t4579, 0
  br i1 %t4580, label %fixfast1014, label %fixslow1015
fixfast1014:
  %t4581 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4569, i64 %t4563)
  %t4582 = extractvalue {i64, i1} %t4581, 0
  %t4583 = extractvalue {i64, i1} %t4581, 1
  br i1 %t4583, label %fixslow1015, label %fixmerge1016
fixslow1015:
  %t4584 = call i64 @rt_sub(i64 %t4569, i64 %t4563)
  br label %fixmerge1016
fixmerge1016:
  %t4585 = phi i64 [ %t4582, %fixfast1014 ], [ %t4584, %fixslow1015 ]
  %t4586 = or i64 %a1, %t4585
  %t4587 = and i64 %t4586, 7
  %t4588 = icmp eq i64 %t4587, 0
  br i1 %t4588, label %fixfast1017, label %fixslow1018
fixfast1017:
  %t4589 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t4585)
  %t4590 = extractvalue {i64, i1} %t4589, 0
  %t4591 = extractvalue {i64, i1} %t4589, 1
  br i1 %t4591, label %fixslow1018, label %fixmerge1019
fixslow1018:
  %t4592 = call i64 @rt_add(i64 %a1, i64 %t4585)
  br label %fixmerge1019
fixmerge1019:
  %t4593 = phi i64 [ %t4590, %fixfast1017 ], [ %t4592, %fixslow1018 ]
  %t4594 = call i64 @rt_vector_length(i64 %a0)
  %t4595 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4595)
  %t4596 = and i64 %t4595, -8
  %t4597 = inttoptr i64 %t4596 to ptr
  %t4598 = load i64, ptr %t4597
  %t4599 = inttoptr i64 %t4598 to ptr
  %t4600 = call fastcc i64%t4599(i64 %t4595, i64 4, i64 %t4577, i64 %a1, i64 %t4593, i64 %t4594, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4601 = or i64 %t4563, %a1
  %t4602 = and i64 %t4601, 7
  %t4603 = icmp eq i64 %t4602, 0
  br i1 %t4603, label %fixfast1020, label %fixslow1021
fixfast1020:
  %t4604 = icmp slt i64 %t4563, %a1
  %t4605 = select i1 %t4604, i64 257, i64 1
  br label %fixmerge1022
fixslow1021:
  %t4606 = call i64 @rt_lt(i64 %t4563, i64 %a1)
  br label %fixmerge1022
fixmerge1022:
  %t4607 = phi i64 [ %t4605, %fixfast1020 ], [ %t4606, %fixslow1021 ]
  %t4608 = icmp ne i64 %t4607, 1
  br i1 %t4608, label %then1023, label %else1024
then1023:
  %t4609 = call ptr @rt_alloc_words(i64 6)
  %t4610 = ptrtoint ptr %t4609 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_942" to i64), ptr %t4609
  %t4611 = or i64 %t4610, 4
  %t4612 = getelementptr i64, ptr %t4609, i64 1
  store i64 %a0, ptr %t4612
  %t4613 = getelementptr i64, ptr %t4609, i64 2
  store i64 %a1, ptr %t4613
  %t4614 = getelementptr i64, ptr %t4609, i64 3
  store i64 %a2, ptr %t4614
  %t4615 = getelementptr i64, ptr %t4609, i64 4
  store i64 %t4563, ptr %t4615
  %t4616 = getelementptr i64, ptr %t4609, i64 5
  store i64 %t4611, ptr %t4616
  %t4617 = or i64 %t4569, %t4563
  %t4618 = and i64 %t4617, 7
  %t4619 = icmp eq i64 %t4618, 0
  br i1 %t4619, label %fixfast1025, label %fixslow1026
fixfast1025:
  %t4620 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4569, i64 %t4563)
  %t4621 = extractvalue {i64, i1} %t4620, 0
  %t4622 = extractvalue {i64, i1} %t4620, 1
  br i1 %t4622, label %fixslow1026, label %fixmerge1027
fixslow1026:
  %t4623 = call i64 @rt_sub(i64 %t4569, i64 %t4563)
  br label %fixmerge1027
fixmerge1027:
  %t4624 = phi i64 [ %t4621, %fixfast1025 ], [ %t4623, %fixslow1026 ]
  %t4625 = or i64 %t4624, 8
  %t4626 = and i64 %t4625, 7
  %t4627 = icmp eq i64 %t4626, 0
  br i1 %t4627, label %fixfast1028, label %fixslow1029
fixfast1028:
  %t4628 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4624, i64 8)
  %t4629 = extractvalue {i64, i1} %t4628, 0
  %t4630 = extractvalue {i64, i1} %t4628, 1
  br i1 %t4630, label %fixslow1029, label %fixmerge1030
fixslow1029:
  %t4631 = call i64 @rt_sub(i64 %t4624, i64 8)
  br label %fixmerge1030
fixmerge1030:
  %t4632 = phi i64 [ %t4629, %fixfast1028 ], [ %t4631, %fixslow1029 ]
  %t4633 = musttail call fastcc i64 @"scheme.base:code_942"(i64 %t4611, i64 1, i64 %t4632, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4633
else1024:
  %t4634 = call ptr @rt_alloc_words(i64 7)
  %t4635 = ptrtoint ptr %t4634 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_944" to i64), ptr %t4634
  %t4636 = or i64 %t4635, 4
  %t4637 = getelementptr i64, ptr %t4634, i64 1
  store i64 %t4569, ptr %t4637
  %t4638 = getelementptr i64, ptr %t4634, i64 2
  store i64 %t4563, ptr %t4638
  %t4639 = getelementptr i64, ptr %t4634, i64 3
  store i64 %a0, ptr %t4639
  %t4640 = getelementptr i64, ptr %t4634, i64 4
  store i64 %a1, ptr %t4640
  %t4641 = getelementptr i64, ptr %t4634, i64 5
  store i64 %a2, ptr %t4641
  %t4642 = getelementptr i64, ptr %t4634, i64 6
  store i64 %t4636, ptr %t4642
  %t4643 = musttail call fastcc i64 @"scheme.base:code_944"(i64 %t4636, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4643
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4644 = call i64 @rt_vector_length(i64 %a2)
  %t4645 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t4645)
  %t4646 = and i64 %t4645, -8
  %t4647 = inttoptr i64 %t4646 to ptr
  %t4648 = load i64, ptr %t4647
  %t4649 = inttoptr i64 %t4648 to ptr
  %t4650 = call fastcc i64%t4649(i64 %t4645, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4651 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t4651)
  %t4652 = and i64 %t4651, -8
  %t4653 = inttoptr i64 %t4652 to ptr
  %t4654 = load i64, ptr %t4653
  %t4655 = inttoptr i64 %t4654 to ptr
  %t4656 = call fastcc i64%t4655(i64 %t4651, i64 2, i64 2, i64 %t4644, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4657 = call i64 @rt_intern(ptr @.str.sym.38)
  %t4658 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4658)
  %t4659 = and i64 %t4658, -8
  %t4660 = inttoptr i64 %t4659 to ptr
  %t4661 = load i64, ptr %t4660
  %t4662 = inttoptr i64 %t4661 to ptr
  %t4663 = call fastcc i64%t4662(i64 %t4658, i64 4, i64 %t4657, i64 %t4650, i64 %t4656, i64 %t4644, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4664 = call i64 @rt_intern(ptr @.str.sym.38)
  %t4665 = or i64 %t4656, %t4650
  %t4666 = and i64 %t4665, 7
  %t4667 = icmp eq i64 %t4666, 0
  br i1 %t4667, label %fixfast1031, label %fixslow1032
fixfast1031:
  %t4668 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4656, i64 %t4650)
  %t4669 = extractvalue {i64, i1} %t4668, 0
  %t4670 = extractvalue {i64, i1} %t4668, 1
  br i1 %t4670, label %fixslow1032, label %fixmerge1033
fixslow1032:
  %t4671 = call i64 @rt_sub(i64 %t4656, i64 %t4650)
  br label %fixmerge1033
fixmerge1033:
  %t4672 = phi i64 [ %t4669, %fixfast1031 ], [ %t4671, %fixslow1032 ]
  %t4673 = or i64 %a1, %t4672
  %t4674 = and i64 %t4673, 7
  %t4675 = icmp eq i64 %t4674, 0
  br i1 %t4675, label %fixfast1034, label %fixslow1035
fixfast1034:
  %t4676 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t4672)
  %t4677 = extractvalue {i64, i1} %t4676, 0
  %t4678 = extractvalue {i64, i1} %t4676, 1
  br i1 %t4678, label %fixslow1035, label %fixmerge1036
fixslow1035:
  %t4679 = call i64 @rt_add(i64 %a1, i64 %t4672)
  br label %fixmerge1036
fixmerge1036:
  %t4680 = phi i64 [ %t4677, %fixfast1034 ], [ %t4679, %fixslow1035 ]
  %t4681 = call i64 @rt_vector_length(i64 %a0)
  %t4682 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t4682)
  %t4683 = and i64 %t4682, -8
  %t4684 = inttoptr i64 %t4683 to ptr
  %t4685 = load i64, ptr %t4684
  %t4686 = inttoptr i64 %t4685 to ptr
  %t4687 = call fastcc i64%t4686(i64 %t4682, i64 4, i64 %t4664, i64 %a1, i64 %t4680, i64 %t4681, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4688 = or i64 %t4650, %a1
  %t4689 = and i64 %t4688, 7
  %t4690 = icmp eq i64 %t4689, 0
  br i1 %t4690, label %fixfast1037, label %fixslow1038
fixfast1037:
  %t4691 = icmp slt i64 %t4650, %a1
  %t4692 = select i1 %t4691, i64 257, i64 1
  br label %fixmerge1039
fixslow1038:
  %t4693 = call i64 @rt_lt(i64 %t4650, i64 %a1)
  br label %fixmerge1039
fixmerge1039:
  %t4694 = phi i64 [ %t4692, %fixfast1037 ], [ %t4693, %fixslow1038 ]
  %t4695 = icmp ne i64 %t4694, 1
  br i1 %t4695, label %then1040, label %else1041
then1040:
  %t4696 = call ptr @rt_alloc_words(i64 6)
  %t4697 = ptrtoint ptr %t4696 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_942" to i64), ptr %t4696
  %t4698 = or i64 %t4697, 4
  %t4699 = getelementptr i64, ptr %t4696, i64 1
  store i64 %a0, ptr %t4699
  %t4700 = getelementptr i64, ptr %t4696, i64 2
  store i64 %a1, ptr %t4700
  %t4701 = getelementptr i64, ptr %t4696, i64 3
  store i64 %a2, ptr %t4701
  %t4702 = getelementptr i64, ptr %t4696, i64 4
  store i64 %t4650, ptr %t4702
  %t4703 = getelementptr i64, ptr %t4696, i64 5
  store i64 %t4698, ptr %t4703
  %t4704 = or i64 %t4656, %t4650
  %t4705 = and i64 %t4704, 7
  %t4706 = icmp eq i64 %t4705, 0
  br i1 %t4706, label %fixfast1042, label %fixslow1043
fixfast1042:
  %t4707 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4656, i64 %t4650)
  %t4708 = extractvalue {i64, i1} %t4707, 0
  %t4709 = extractvalue {i64, i1} %t4707, 1
  br i1 %t4709, label %fixslow1043, label %fixmerge1044
fixslow1043:
  %t4710 = call i64 @rt_sub(i64 %t4656, i64 %t4650)
  br label %fixmerge1044
fixmerge1044:
  %t4711 = phi i64 [ %t4708, %fixfast1042 ], [ %t4710, %fixslow1043 ]
  %t4712 = or i64 %t4711, 8
  %t4713 = and i64 %t4712, 7
  %t4714 = icmp eq i64 %t4713, 0
  br i1 %t4714, label %fixfast1045, label %fixslow1046
fixfast1045:
  %t4715 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t4711, i64 8)
  %t4716 = extractvalue {i64, i1} %t4715, 0
  %t4717 = extractvalue {i64, i1} %t4715, 1
  br i1 %t4717, label %fixslow1046, label %fixmerge1047
fixslow1046:
  %t4718 = call i64 @rt_sub(i64 %t4711, i64 8)
  br label %fixmerge1047
fixmerge1047:
  %t4719 = phi i64 [ %t4716, %fixfast1045 ], [ %t4718, %fixslow1046 ]
  %t4720 = musttail call fastcc i64 @"scheme.base:code_942"(i64 %t4698, i64 1, i64 %t4719, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4720
else1041:
  %t4721 = call ptr @rt_alloc_words(i64 7)
  %t4722 = ptrtoint ptr %t4721 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_944" to i64), ptr %t4721
  %t4723 = or i64 %t4722, 4
  %t4724 = getelementptr i64, ptr %t4721, i64 1
  store i64 %t4656, ptr %t4724
  %t4725 = getelementptr i64, ptr %t4721, i64 2
  store i64 %t4650, ptr %t4725
  %t4726 = getelementptr i64, ptr %t4721, i64 3
  store i64 %a0, ptr %t4726
  %t4727 = getelementptr i64, ptr %t4721, i64 4
  store i64 %a1, ptr %t4727
  %t4728 = getelementptr i64, ptr %t4721, i64 5
  store i64 %a2, ptr %t4728
  %t4729 = getelementptr i64, ptr %t4721, i64 6
  store i64 %t4723, ptr %t4729
  %t4730 = musttail call fastcc i64 @"scheme.base:code_944"(i64 %t4723, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4730
}

define fastcc i64 @"scheme.base:code_963"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4735 = icmp eq i64 %argc, 1
  br i1 %t4735, label %argok1049, label %arityerr1048
arityerr1048:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1049:
  %t4736 = and i64 %self, -8
  %t4737 = inttoptr i64 %t4736 to ptr
  %t4738 = getelementptr i64, ptr %t4737, i64 1
  %t4739 = load i64, ptr %t4738
  %t4740 = or i64 %a0, %t4739
  %t4741 = and i64 %t4740, 7
  %t4742 = icmp eq i64 %t4741, 0
  br i1 %t4742, label %fixfast1050, label %fixslow1051
fixfast1050:
  %t4743 = icmp eq i64 %a0, %t4739
  %t4744 = select i1 %t4743, i64 257, i64 1
  br label %fixmerge1052
fixslow1051:
  %t4745 = call i64 @rt_num_eq(i64 %a0, i64 %t4739)
  br label %fixmerge1052
fixmerge1052:
  %t4746 = phi i64 [ %t4744, %fixfast1050 ], [ %t4745, %fixslow1051 ]
  %t4747 = icmp ne i64 %t4746, 1
  br i1 %t4747, label %then1053, label %else1054
then1053:
  %t4748 = and i64 %self, -8
  %t4749 = inttoptr i64 %t4748 to ptr
  %t4750 = getelementptr i64, ptr %t4749, i64 2
  %t4751 = load i64, ptr %t4750
  ret i64 %t4751
else1054:
  %t4752 = and i64 %self, -8
  %t4753 = inttoptr i64 %t4752 to ptr
  %t4754 = getelementptr i64, ptr %t4753, i64 2
  %t4755 = load i64, ptr %t4754
  %t4756 = and i64 %self, -8
  %t4757 = inttoptr i64 %t4756 to ptr
  %t4758 = getelementptr i64, ptr %t4757, i64 4
  %t4759 = load i64, ptr %t4758
  %t4760 = call i64 @rt_vector_ref(i64 %t4759, i64 %a0)
  %t4761 = and i64 %self, -8
  %t4762 = inttoptr i64 %t4761 to ptr
  %t4763 = getelementptr i64, ptr %t4762, i64 3
  %t4764 = load i64, ptr %t4763
  call void @rt_check_callable(i64 %t4764)
  %t4765 = and i64 %t4764, -8
  %t4766 = inttoptr i64 %t4765 to ptr
  %t4767 = load i64, ptr %t4766
  %t4768 = inttoptr i64 %t4767 to ptr
  %t4769 = call fastcc i64%t4768(i64 %t4764, i64 1, i64 %t4760, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4770 = call i64 @rt_vector_set(i64 %t4755, i64 %a0, i64 %t4769)
  %t4771 = or i64 %a0, 8
  %t4772 = and i64 %t4771, 7
  %t4773 = icmp eq i64 %t4772, 0
  br i1 %t4773, label %fixfast1055, label %fixslow1056
fixfast1055:
  %t4774 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4775 = extractvalue {i64, i1} %t4774, 0
  %t4776 = extractvalue {i64, i1} %t4774, 1
  br i1 %t4776, label %fixslow1056, label %fixmerge1057
fixslow1056:
  %t4777 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1057
fixmerge1057:
  %t4778 = phi i64 [ %t4775, %fixfast1055 ], [ %t4777, %fixslow1056 ]
  %t4779 = musttail call fastcc i64 @"scheme.base:code_963"(i64 %self, i64 1, i64 %t4778, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4779
}

define fastcc i64 @"scheme.base:code_965"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4780 = icmp eq i64 %argc, 1
  br i1 %t4780, label %argok1059, label %arityerr1058
arityerr1058:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1059:
  %t4781 = and i64 %self, -8
  %t4782 = inttoptr i64 %t4781 to ptr
  %t4783 = getelementptr i64, ptr %t4782, i64 1
  %t4784 = load i64, ptr %t4783
  %t4785 = or i64 %a0, %t4784
  %t4786 = and i64 %t4785, 7
  %t4787 = icmp eq i64 %t4786, 0
  br i1 %t4787, label %fixfast1060, label %fixslow1061
fixfast1060:
  %t4788 = icmp eq i64 %a0, %t4784
  %t4789 = select i1 %t4788, i64 257, i64 1
  br label %fixmerge1062
fixslow1061:
  %t4790 = call i64 @rt_num_eq(i64 %a0, i64 %t4784)
  br label %fixmerge1062
fixmerge1062:
  %t4791 = phi i64 [ %t4789, %fixfast1060 ], [ %t4790, %fixslow1061 ]
  %t4792 = icmp ne i64 %t4791, 1
  br i1 %t4792, label %then1063, label %else1064
then1063:
  %t4793 = and i64 %self, -8
  %t4794 = inttoptr i64 %t4793 to ptr
  %t4795 = getelementptr i64, ptr %t4794, i64 2
  %t4796 = load i64, ptr %t4795
  ret i64 %t4796
else1064:
  %t4797 = and i64 %self, -8
  %t4798 = inttoptr i64 %t4797 to ptr
  %t4799 = getelementptr i64, ptr %t4798, i64 2
  %t4800 = load i64, ptr %t4799
  %t4801 = and i64 %self, -8
  %t4802 = inttoptr i64 %t4801 to ptr
  %t4803 = getelementptr i64, ptr %t4802, i64 4
  %t4804 = load i64, ptr %t4803
  %t4805 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4805)
  %t4806 = and i64 %t4805, -8
  %t4807 = inttoptr i64 %t4806 to ptr
  %t4808 = load i64, ptr %t4807
  %t4809 = inttoptr i64 %t4808 to ptr
  %t4810 = call fastcc i64%t4809(i64 %t4805, i64 2, i64 %t4804, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4811 = and i64 %self, -8
  %t4812 = inttoptr i64 %t4811 to ptr
  %t4813 = getelementptr i64, ptr %t4812, i64 3
  %t4814 = load i64, ptr %t4813
  call void @rt_check_callable(i64 %t4814)
  %t4815 = and i64 %t4814, -8
  %t4816 = inttoptr i64 %t4815 to ptr
  %t4817 = load i64, ptr %t4816
  %t4818 = inttoptr i64 %t4817 to ptr
  %t4819 = call i64 @rt_list_length(i64 %t4810)
  %t4820 = add i64 0, %t4819
  %t4821 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t4810, i64 8)
  %t4833 = getelementptr i64, ptr %t4821, i64 0
  %t4825 = load i64, ptr %t4833
  %t4834 = getelementptr i64, ptr %t4821, i64 1
  %t4826 = load i64, ptr %t4834
  %t4835 = getelementptr i64, ptr %t4821, i64 2
  %t4827 = load i64, ptr %t4835
  %t4836 = getelementptr i64, ptr %t4821, i64 3
  %t4828 = load i64, ptr %t4836
  %t4837 = getelementptr i64, ptr %t4821, i64 4
  %t4829 = load i64, ptr %t4837
  %t4838 = getelementptr i64, ptr %t4821, i64 5
  %t4830 = load i64, ptr %t4838
  %t4839 = getelementptr i64, ptr %t4821, i64 6
  %t4831 = load i64, ptr %t4839
  %t4840 = getelementptr i64, ptr %t4821, i64 7
  %t4832 = load i64, ptr %t4840
  %t4822 = icmp sgt i64 %t4820, 8
  %t4823 = getelementptr i64, ptr %t4821, i64 8
  %t4824 = select i1 %t4822, ptr %t4823, ptr null
  %t4841 = call fastcc i64%t4818(i64 %t4814, i64 %t4820, i64 %t4825, i64 %t4826, i64 %t4827, i64 %t4828, i64 %t4829, i64 %t4830, i64 %t4831, i64 %t4832, ptr %t4824)
  %t4842 = call i64 @rt_vector_set(i64 %t4800, i64 %a0, i64 %t4841)
  %t4843 = or i64 %a0, 8
  %t4844 = and i64 %t4843, 7
  %t4845 = icmp eq i64 %t4844, 0
  br i1 %t4845, label %fixfast1065, label %fixslow1066
fixfast1065:
  %t4846 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4847 = extractvalue {i64, i1} %t4846, 0
  %t4848 = extractvalue {i64, i1} %t4846, 1
  br i1 %t4848, label %fixslow1066, label %fixmerge1067
fixslow1066:
  %t4849 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1067
fixmerge1067:
  %t4850 = phi i64 [ %t4847, %fixfast1065 ], [ %t4849, %fixslow1066 ]
  %t4851 = musttail call fastcc i64 @"scheme.base:code_965"(i64 %self, i64 1, i64 %t4850, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4851
}

define fastcc i64 @"scheme.base:code:vector-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4852 = icmp sge i64 %argc, 2
  br i1 %t4852, label %argok1069, label %arityerr1068
arityerr1068:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1069:
  %t4853 = call ptr @rt_alloc_words(i64 8)
  %t4854 = getelementptr i64, ptr %t4853, i64 0
  store i64 %a0, ptr %t4854
  %t4855 = getelementptr i64, ptr %t4853, i64 1
  store i64 %a1, ptr %t4855
  %t4856 = getelementptr i64, ptr %t4853, i64 2
  store i64 %a2, ptr %t4856
  %t4857 = getelementptr i64, ptr %t4853, i64 3
  store i64 %a3, ptr %t4857
  %t4858 = getelementptr i64, ptr %t4853, i64 4
  store i64 %a4, ptr %t4858
  %t4859 = getelementptr i64, ptr %t4853, i64 5
  store i64 %a5, ptr %t4859
  %t4860 = getelementptr i64, ptr %t4853, i64 6
  store i64 %a6, ptr %t4860
  %t4861 = getelementptr i64, ptr %t4853, i64 7
  store i64 %a7, ptr %t4861
  %t4862 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t4853, ptr %overflow)
  %t4863 = call i64 @rt_null_p(i64 %t4862)
  %t4864 = icmp ne i64 %t4863, 1
  br i1 %t4864, label %then1070, label %else1071
then1070:
  %t4865 = call i64 @rt_vector_length(i64 %a1)
  %t4866 = call i64 @rt_make_vector(i64 %t4865, i64 0)
  %t4867 = call ptr @rt_alloc_words(i64 6)
  %t4868 = ptrtoint ptr %t4867 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_963" to i64), ptr %t4867
  %t4869 = or i64 %t4868, 4
  %t4870 = getelementptr i64, ptr %t4867, i64 1
  store i64 %t4865, ptr %t4870
  %t4871 = getelementptr i64, ptr %t4867, i64 2
  store i64 %t4866, ptr %t4871
  %t4872 = getelementptr i64, ptr %t4867, i64 3
  store i64 %a0, ptr %t4872
  %t4873 = getelementptr i64, ptr %t4867, i64 4
  store i64 %a1, ptr %t4873
  %t4874 = getelementptr i64, ptr %t4867, i64 5
  store i64 %t4869, ptr %t4874
  %t4875 = musttail call fastcc i64 @"scheme.base:code_963"(i64 %t4869, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4875
else1071:
  %t4876 = call i64 @rt_cons(i64 %a1, i64 %t4862)
  %t4877 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4877)
  %t4878 = and i64 %t4877, -8
  %t4879 = inttoptr i64 %t4878 to ptr
  %t4880 = load i64, ptr %t4879
  %t4881 = inttoptr i64 %t4880 to ptr
  %t4882 = call fastcc i64%t4881(i64 %t4877, i64 1, i64 %t4876, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4883 = call i64 @rt_make_vector(i64 %t4882, i64 0)
  %t4884 = call ptr @rt_alloc_words(i64 6)
  %t4885 = ptrtoint ptr %t4884 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_965" to i64), ptr %t4884
  %t4886 = or i64 %t4885, 4
  %t4887 = getelementptr i64, ptr %t4884, i64 1
  store i64 %t4882, ptr %t4887
  %t4888 = getelementptr i64, ptr %t4884, i64 2
  store i64 %t4883, ptr %t4888
  %t4889 = getelementptr i64, ptr %t4884, i64 3
  store i64 %a0, ptr %t4889
  %t4890 = getelementptr i64, ptr %t4884, i64 4
  store i64 %t4876, ptr %t4890
  %t4891 = getelementptr i64, ptr %t4884, i64 5
  store i64 %t4886, ptr %t4891
  %t4892 = musttail call fastcc i64 @"scheme.base:code_965"(i64 %t4886, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4892
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4893 = call i64 @rt_null_p(i64 2)
  %t4894 = icmp ne i64 %t4893, 1
  br i1 %t4894, label %then1072, label %else1073
then1072:
  %t4895 = call i64 @rt_vector_length(i64 %a1)
  %t4896 = call i64 @rt_make_vector(i64 %t4895, i64 0)
  %t4897 = call ptr @rt_alloc_words(i64 6)
  %t4898 = ptrtoint ptr %t4897 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_963" to i64), ptr %t4897
  %t4899 = or i64 %t4898, 4
  %t4900 = getelementptr i64, ptr %t4897, i64 1
  store i64 %t4895, ptr %t4900
  %t4901 = getelementptr i64, ptr %t4897, i64 2
  store i64 %t4896, ptr %t4901
  %t4902 = getelementptr i64, ptr %t4897, i64 3
  store i64 %a0, ptr %t4902
  %t4903 = getelementptr i64, ptr %t4897, i64 4
  store i64 %a1, ptr %t4903
  %t4904 = getelementptr i64, ptr %t4897, i64 5
  store i64 %t4899, ptr %t4904
  %t4905 = musttail call fastcc i64 @"scheme.base:code_963"(i64 %t4899, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4905
else1073:
  %t4906 = call i64 @rt_cons(i64 %a1, i64 2)
  %t4907 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t4907)
  %t4908 = and i64 %t4907, -8
  %t4909 = inttoptr i64 %t4908 to ptr
  %t4910 = load i64, ptr %t4909
  %t4911 = inttoptr i64 %t4910 to ptr
  %t4912 = call fastcc i64%t4911(i64 %t4907, i64 1, i64 %t4906, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4913 = call i64 @rt_make_vector(i64 %t4912, i64 0)
  %t4914 = call ptr @rt_alloc_words(i64 6)
  %t4915 = ptrtoint ptr %t4914 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_965" to i64), ptr %t4914
  %t4916 = or i64 %t4915, 4
  %t4917 = getelementptr i64, ptr %t4914, i64 1
  store i64 %t4912, ptr %t4917
  %t4918 = getelementptr i64, ptr %t4914, i64 2
  store i64 %t4913, ptr %t4918
  %t4919 = getelementptr i64, ptr %t4914, i64 3
  store i64 %a0, ptr %t4919
  %t4920 = getelementptr i64, ptr %t4914, i64 4
  store i64 %t4906, ptr %t4920
  %t4921 = getelementptr i64, ptr %t4914, i64 5
  store i64 %t4916, ptr %t4921
  %t4922 = musttail call fastcc i64 @"scheme.base:code_965"(i64 %t4916, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4922
}

define fastcc i64 @"scheme.base:code_982"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4927 = icmp eq i64 %argc, 1
  br i1 %t4927, label %argok1075, label %arityerr1074
arityerr1074:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1075:
  %t4928 = and i64 %self, -8
  %t4929 = inttoptr i64 %t4928 to ptr
  %t4930 = getelementptr i64, ptr %t4929, i64 1
  %t4931 = load i64, ptr %t4930
  %t4932 = or i64 %a0, %t4931
  %t4933 = and i64 %t4932, 7
  %t4934 = icmp eq i64 %t4933, 0
  br i1 %t4934, label %fixfast1076, label %fixslow1077
fixfast1076:
  %t4935 = icmp eq i64 %a0, %t4931
  %t4936 = select i1 %t4935, i64 257, i64 1
  br label %fixmerge1078
fixslow1077:
  %t4937 = call i64 @rt_num_eq(i64 %a0, i64 %t4931)
  br label %fixmerge1078
fixmerge1078:
  %t4938 = phi i64 [ %t4936, %fixfast1076 ], [ %t4937, %fixslow1077 ]
  %t4939 = icmp ne i64 %t4938, 1
  br i1 %t4939, label %then1079, label %else1080
then1079:
  %t4940 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t4940)
  %t4941 = and i64 %t4940, -8
  %t4942 = inttoptr i64 %t4941 to ptr
  %t4943 = load i64, ptr %t4942
  %t4944 = inttoptr i64 %t4943 to ptr
  %t4945 = musttail call fastcc i64 %t4944(i64 %t4940, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4945
else1080:
  %t4946 = and i64 %self, -8
  %t4947 = inttoptr i64 %t4946 to ptr
  %t4948 = getelementptr i64, ptr %t4947, i64 3
  %t4949 = load i64, ptr %t4948
  %t4950 = call i64 @rt_vector_ref(i64 %t4949, i64 %a0)
  %t4951 = and i64 %self, -8
  %t4952 = inttoptr i64 %t4951 to ptr
  %t4953 = getelementptr i64, ptr %t4952, i64 2
  %t4954 = load i64, ptr %t4953
  call void @rt_check_callable(i64 %t4954)
  %t4955 = and i64 %t4954, -8
  %t4956 = inttoptr i64 %t4955 to ptr
  %t4957 = load i64, ptr %t4956
  %t4958 = inttoptr i64 %t4957 to ptr
  %t4959 = call fastcc i64%t4958(i64 %t4954, i64 1, i64 %t4950, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4960 = or i64 %a0, 8
  %t4961 = and i64 %t4960, 7
  %t4962 = icmp eq i64 %t4961, 0
  br i1 %t4962, label %fixfast1081, label %fixslow1082
fixfast1081:
  %t4963 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t4964 = extractvalue {i64, i1} %t4963, 0
  %t4965 = extractvalue {i64, i1} %t4963, 1
  br i1 %t4965, label %fixslow1082, label %fixmerge1083
fixslow1082:
  %t4966 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1083
fixmerge1083:
  %t4967 = phi i64 [ %t4964, %fixfast1081 ], [ %t4966, %fixslow1082 ]
  %t4968 = musttail call fastcc i64 @"scheme.base:code_982"(i64 %self, i64 1, i64 %t4967, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4968
}

define fastcc i64 @"scheme.base:code_984"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t4969 = icmp eq i64 %argc, 1
  br i1 %t4969, label %argok1085, label %arityerr1084
arityerr1084:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1085:
  %t4970 = and i64 %self, -8
  %t4971 = inttoptr i64 %t4970 to ptr
  %t4972 = getelementptr i64, ptr %t4971, i64 1
  %t4973 = load i64, ptr %t4972
  %t4974 = or i64 %a0, %t4973
  %t4975 = and i64 %t4974, 7
  %t4976 = icmp eq i64 %t4975, 0
  br i1 %t4976, label %fixfast1086, label %fixslow1087
fixfast1086:
  %t4977 = icmp eq i64 %a0, %t4973
  %t4978 = select i1 %t4977, i64 257, i64 1
  br label %fixmerge1088
fixslow1087:
  %t4979 = call i64 @rt_num_eq(i64 %a0, i64 %t4973)
  br label %fixmerge1088
fixmerge1088:
  %t4980 = phi i64 [ %t4978, %fixfast1086 ], [ %t4979, %fixslow1087 ]
  %t4981 = icmp ne i64 %t4980, 1
  br i1 %t4981, label %then1089, label %else1090
then1089:
  %t4982 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t4982)
  %t4983 = and i64 %t4982, -8
  %t4984 = inttoptr i64 %t4983 to ptr
  %t4985 = load i64, ptr %t4984
  %t4986 = inttoptr i64 %t4985 to ptr
  %t4987 = musttail call fastcc i64 %t4986(i64 %t4982, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t4987
else1090:
  %t4988 = and i64 %self, -8
  %t4989 = inttoptr i64 %t4988 to ptr
  %t4990 = getelementptr i64, ptr %t4989, i64 3
  %t4991 = load i64, ptr %t4990
  %t4992 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t4992)
  %t4993 = and i64 %t4992, -8
  %t4994 = inttoptr i64 %t4993 to ptr
  %t4995 = load i64, ptr %t4994
  %t4996 = inttoptr i64 %t4995 to ptr
  %t4997 = call fastcc i64%t4996(i64 %t4992, i64 2, i64 %t4991, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t4998 = and i64 %self, -8
  %t4999 = inttoptr i64 %t4998 to ptr
  %t5000 = getelementptr i64, ptr %t4999, i64 2
  %t5001 = load i64, ptr %t5000
  call void @rt_check_callable(i64 %t5001)
  %t5002 = and i64 %t5001, -8
  %t5003 = inttoptr i64 %t5002 to ptr
  %t5004 = load i64, ptr %t5003
  %t5005 = inttoptr i64 %t5004 to ptr
  %t5006 = call i64 @rt_list_length(i64 %t4997)
  %t5007 = add i64 0, %t5006
  %t5008 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t4997, i64 8)
  %t5020 = getelementptr i64, ptr %t5008, i64 0
  %t5012 = load i64, ptr %t5020
  %t5021 = getelementptr i64, ptr %t5008, i64 1
  %t5013 = load i64, ptr %t5021
  %t5022 = getelementptr i64, ptr %t5008, i64 2
  %t5014 = load i64, ptr %t5022
  %t5023 = getelementptr i64, ptr %t5008, i64 3
  %t5015 = load i64, ptr %t5023
  %t5024 = getelementptr i64, ptr %t5008, i64 4
  %t5016 = load i64, ptr %t5024
  %t5025 = getelementptr i64, ptr %t5008, i64 5
  %t5017 = load i64, ptr %t5025
  %t5026 = getelementptr i64, ptr %t5008, i64 6
  %t5018 = load i64, ptr %t5026
  %t5027 = getelementptr i64, ptr %t5008, i64 7
  %t5019 = load i64, ptr %t5027
  %t5009 = icmp sgt i64 %t5007, 8
  %t5010 = getelementptr i64, ptr %t5008, i64 8
  %t5011 = select i1 %t5009, ptr %t5010, ptr null
  %t5028 = call fastcc i64%t5005(i64 %t5001, i64 %t5007, i64 %t5012, i64 %t5013, i64 %t5014, i64 %t5015, i64 %t5016, i64 %t5017, i64 %t5018, i64 %t5019, ptr %t5011)
  %t5029 = or i64 %a0, 8
  %t5030 = and i64 %t5029, 7
  %t5031 = icmp eq i64 %t5030, 0
  br i1 %t5031, label %fixfast1091, label %fixslow1092
fixfast1091:
  %t5032 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5033 = extractvalue {i64, i1} %t5032, 0
  %t5034 = extractvalue {i64, i1} %t5032, 1
  br i1 %t5034, label %fixslow1092, label %fixmerge1093
fixslow1092:
  %t5035 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1093
fixmerge1093:
  %t5036 = phi i64 [ %t5033, %fixfast1091 ], [ %t5035, %fixslow1092 ]
  %t5037 = musttail call fastcc i64 @"scheme.base:code_984"(i64 %self, i64 1, i64 %t5036, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5037
}

define fastcc i64 @"scheme.base:code:vector-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5038 = icmp sge i64 %argc, 2
  br i1 %t5038, label %argok1095, label %arityerr1094
arityerr1094:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1095:
  %t5039 = call ptr @rt_alloc_words(i64 8)
  %t5040 = getelementptr i64, ptr %t5039, i64 0
  store i64 %a0, ptr %t5040
  %t5041 = getelementptr i64, ptr %t5039, i64 1
  store i64 %a1, ptr %t5041
  %t5042 = getelementptr i64, ptr %t5039, i64 2
  store i64 %a2, ptr %t5042
  %t5043 = getelementptr i64, ptr %t5039, i64 3
  store i64 %a3, ptr %t5043
  %t5044 = getelementptr i64, ptr %t5039, i64 4
  store i64 %a4, ptr %t5044
  %t5045 = getelementptr i64, ptr %t5039, i64 5
  store i64 %a5, ptr %t5045
  %t5046 = getelementptr i64, ptr %t5039, i64 6
  store i64 %a6, ptr %t5046
  %t5047 = getelementptr i64, ptr %t5039, i64 7
  store i64 %a7, ptr %t5047
  %t5048 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t5039, ptr %overflow)
  %t5049 = call i64 @rt_null_p(i64 %t5048)
  %t5050 = icmp ne i64 %t5049, 1
  br i1 %t5050, label %then1096, label %else1097
then1096:
  %t5051 = call i64 @rt_vector_length(i64 %a1)
  %t5052 = call ptr @rt_alloc_words(i64 5)
  %t5053 = ptrtoint ptr %t5052 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_982" to i64), ptr %t5052
  %t5054 = or i64 %t5053, 4
  %t5055 = getelementptr i64, ptr %t5052, i64 1
  store i64 %t5051, ptr %t5055
  %t5056 = getelementptr i64, ptr %t5052, i64 2
  store i64 %a0, ptr %t5056
  %t5057 = getelementptr i64, ptr %t5052, i64 3
  store i64 %a1, ptr %t5057
  %t5058 = getelementptr i64, ptr %t5052, i64 4
  store i64 %t5054, ptr %t5058
  %t5059 = musttail call fastcc i64 @"scheme.base:code_982"(i64 %t5054, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5059
else1097:
  %t5060 = call i64 @rt_cons(i64 %a1, i64 %t5048)
  %t5061 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t5061)
  %t5062 = and i64 %t5061, -8
  %t5063 = inttoptr i64 %t5062 to ptr
  %t5064 = load i64, ptr %t5063
  %t5065 = inttoptr i64 %t5064 to ptr
  %t5066 = call fastcc i64%t5065(i64 %t5061, i64 1, i64 %t5060, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5067 = call ptr @rt_alloc_words(i64 5)
  %t5068 = ptrtoint ptr %t5067 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_984" to i64), ptr %t5067
  %t5069 = or i64 %t5068, 4
  %t5070 = getelementptr i64, ptr %t5067, i64 1
  store i64 %t5066, ptr %t5070
  %t5071 = getelementptr i64, ptr %t5067, i64 2
  store i64 %a0, ptr %t5071
  %t5072 = getelementptr i64, ptr %t5067, i64 3
  store i64 %t5060, ptr %t5072
  %t5073 = getelementptr i64, ptr %t5067, i64 4
  store i64 %t5069, ptr %t5073
  %t5074 = musttail call fastcc i64 @"scheme.base:code_984"(i64 %t5069, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5074
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5075 = call i64 @rt_null_p(i64 2)
  %t5076 = icmp ne i64 %t5075, 1
  br i1 %t5076, label %then1098, label %else1099
then1098:
  %t5077 = call i64 @rt_vector_length(i64 %a1)
  %t5078 = call ptr @rt_alloc_words(i64 5)
  %t5079 = ptrtoint ptr %t5078 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_982" to i64), ptr %t5078
  %t5080 = or i64 %t5079, 4
  %t5081 = getelementptr i64, ptr %t5078, i64 1
  store i64 %t5077, ptr %t5081
  %t5082 = getelementptr i64, ptr %t5078, i64 2
  store i64 %a0, ptr %t5082
  %t5083 = getelementptr i64, ptr %t5078, i64 3
  store i64 %a1, ptr %t5083
  %t5084 = getelementptr i64, ptr %t5078, i64 4
  store i64 %t5080, ptr %t5084
  %t5085 = musttail call fastcc i64 @"scheme.base:code_982"(i64 %t5080, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5085
else1099:
  %t5086 = call i64 @rt_cons(i64 %a1, i64 2)
  %t5087 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t5087)
  %t5088 = and i64 %t5087, -8
  %t5089 = inttoptr i64 %t5088 to ptr
  %t5090 = load i64, ptr %t5089
  %t5091 = inttoptr i64 %t5090 to ptr
  %t5092 = call fastcc i64%t5091(i64 %t5087, i64 1, i64 %t5086, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5093 = call ptr @rt_alloc_words(i64 5)
  %t5094 = ptrtoint ptr %t5093 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_984" to i64), ptr %t5093
  %t5095 = or i64 %t5094, 4
  %t5096 = getelementptr i64, ptr %t5093, i64 1
  store i64 %t5092, ptr %t5096
  %t5097 = getelementptr i64, ptr %t5093, i64 2
  store i64 %a0, ptr %t5097
  %t5098 = getelementptr i64, ptr %t5093, i64 3
  store i64 %t5086, ptr %t5098
  %t5099 = getelementptr i64, ptr %t5093, i64 4
  store i64 %t5095, ptr %t5099
  %t5100 = musttail call fastcc i64 @"scheme.base:code_984"(i64 %t5095, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5100
}

define fastcc i64 @"scheme.base:code:vec-min-len"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5105 = icmp eq i64 %argc, 1
  br i1 %t5105, label %argok1101, label %arityerr1100
arityerr1100:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1101:
  %t5106 = call i64 @rt_cdr(i64 %a0)
  %t5107 = call i64 @rt_null_p(i64 %t5106)
  %t5108 = icmp ne i64 %t5107, 1
  br i1 %t5108, label %then1102, label %else1103
then1102:
  %t5109 = call i64 @rt_car(i64 %a0)
  %t5110 = call i64 @rt_vector_length(i64 %t5109)
  ret i64 %t5110
else1103:
  %t5111 = call i64 @rt_car(i64 %a0)
  %t5112 = call i64 @rt_vector_length(i64 %t5111)
  %t5113 = call i64 @rt_cdr(i64 %a0)
  %t5114 = load i64, ptr @"scheme.base:vec-min-len"
  call void @rt_check_callable(i64 %t5114)
  %t5115 = and i64 %t5114, -8
  %t5116 = inttoptr i64 %t5115 to ptr
  %t5117 = load i64, ptr %t5116
  %t5118 = inttoptr i64 %t5117 to ptr
  %t5119 = call fastcc i64%t5118(i64 %t5114, i64 1, i64 %t5113, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5120 = or i64 %t5112, %t5119
  %t5121 = and i64 %t5120, 7
  %t5122 = icmp eq i64 %t5121, 0
  br i1 %t5122, label %fixfast1104, label %fixslow1105
fixfast1104:
  %t5123 = icmp slt i64 %t5112, %t5119
  %t5124 = select i1 %t5123, i64 257, i64 1
  br label %fixmerge1106
fixslow1105:
  %t5125 = call i64 @rt_lt(i64 %t5112, i64 %t5119)
  br label %fixmerge1106
fixmerge1106:
  %t5126 = phi i64 [ %t5124, %fixfast1104 ], [ %t5125, %fixslow1105 ]
  %t5127 = icmp ne i64 %t5126, 1
  br i1 %t5127, label %then1107, label %else1108
then1107:
  ret i64 %t5112
else1108:
  ret i64 %t5119
}

define fastcc i64 @"scheme.base:code:vec-nth"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5132 = icmp eq i64 %argc, 2
  br i1 %t5132, label %argok1110, label %arityerr1109
arityerr1109:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1110:
  %t5133 = call i64 @rt_null_p(i64 %a0)
  %t5134 = icmp ne i64 %t5133, 1
  br i1 %t5134, label %then1111, label %else1112
then1111:
  ret i64 2
else1112:
  %t5135 = call i64 @rt_car(i64 %a0)
  %t5136 = call i64 @rt_vector_ref(i64 %t5135, i64 %a1)
  %t5137 = call i64 @rt_cdr(i64 %a0)
  %t5138 = load i64, ptr @"scheme.base:vec-nth"
  call void @rt_check_callable(i64 %t5138)
  %t5139 = and i64 %t5138, -8
  %t5140 = inttoptr i64 %t5139 to ptr
  %t5141 = load i64, ptr %t5140
  %t5142 = inttoptr i64 %t5141 to ptr
  %t5143 = call fastcc i64%t5142(i64 %t5138, i64 2, i64 %t5137, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5144 = call i64 @rt_cons(i64 %t5136, i64 %t5143)
  ret i64 %t5144
}

define fastcc i64 @"scheme.base:code_1006"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5149 = icmp eq i64 %argc, 1
  br i1 %t5149, label %argok1114, label %arityerr1113
arityerr1113:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1114:
  %t5150 = and i64 %self, -8
  %t5151 = inttoptr i64 %t5150 to ptr
  %t5152 = getelementptr i64, ptr %t5151, i64 1
  %t5153 = load i64, ptr %t5152
  %t5154 = or i64 %a0, %t5153
  %t5155 = and i64 %t5154, 7
  %t5156 = icmp eq i64 %t5155, 0
  br i1 %t5156, label %fixfast1115, label %fixslow1116
fixfast1115:
  %t5157 = icmp eq i64 %a0, %t5153
  %t5158 = select i1 %t5157, i64 257, i64 1
  br label %fixmerge1117
fixslow1116:
  %t5159 = call i64 @rt_num_eq(i64 %a0, i64 %t5153)
  br label %fixmerge1117
fixmerge1117:
  %t5160 = phi i64 [ %t5158, %fixfast1115 ], [ %t5159, %fixslow1116 ]
  %t5161 = icmp ne i64 %t5160, 1
  br i1 %t5161, label %then1118, label %else1119
then1118:
  %t5162 = and i64 %self, -8
  %t5163 = inttoptr i64 %t5162 to ptr
  %t5164 = getelementptr i64, ptr %t5163, i64 2
  %t5165 = load i64, ptr %t5164
  ret i64 %t5165
else1119:
  %t5166 = and i64 %self, -8
  %t5167 = inttoptr i64 %t5166 to ptr
  %t5168 = getelementptr i64, ptr %t5167, i64 2
  %t5169 = load i64, ptr %t5168
  %t5170 = and i64 %self, -8
  %t5171 = inttoptr i64 %t5170 to ptr
  %t5172 = getelementptr i64, ptr %t5171, i64 3
  %t5173 = load i64, ptr %t5172
  %t5174 = or i64 %a0, %t5173
  %t5175 = and i64 %t5174, 7
  %t5176 = icmp eq i64 %t5175, 0
  br i1 %t5176, label %fixfast1120, label %fixslow1121
fixfast1120:
  %t5177 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t5173)
  %t5178 = extractvalue {i64, i1} %t5177, 0
  %t5179 = extractvalue {i64, i1} %t5177, 1
  br i1 %t5179, label %fixslow1121, label %fixmerge1122
fixslow1121:
  %t5180 = call i64 @rt_sub(i64 %a0, i64 %t5173)
  br label %fixmerge1122
fixmerge1122:
  %t5181 = phi i64 [ %t5178, %fixfast1120 ], [ %t5180, %fixslow1121 ]
  %t5182 = and i64 %self, -8
  %t5183 = inttoptr i64 %t5182 to ptr
  %t5184 = getelementptr i64, ptr %t5183, i64 4
  %t5185 = load i64, ptr %t5184
  %t5186 = call i64 @rt_string_ref(i64 %t5185, i64 %a0)
  %t5187 = call i64 @rt_vector_set(i64 %t5169, i64 %t5181, i64 %t5186)
  %t5188 = or i64 %a0, 8
  %t5189 = and i64 %t5188, 7
  %t5190 = icmp eq i64 %t5189, 0
  br i1 %t5190, label %fixfast1123, label %fixslow1124
fixfast1123:
  %t5191 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5192 = extractvalue {i64, i1} %t5191, 0
  %t5193 = extractvalue {i64, i1} %t5191, 1
  br i1 %t5193, label %fixslow1124, label %fixmerge1125
fixslow1124:
  %t5194 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1125
fixmerge1125:
  %t5195 = phi i64 [ %t5192, %fixfast1123 ], [ %t5194, %fixslow1124 ]
  %t5196 = musttail call fastcc i64 @"scheme.base:code_1006"(i64 %self, i64 1, i64 %t5195, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5196
}

define fastcc i64 @"scheme.base:code:string->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5197 = icmp sge i64 %argc, 1
  br i1 %t5197, label %argok1127, label %arityerr1126
arityerr1126:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1127:
  %t5198 = call ptr @rt_alloc_words(i64 8)
  %t5199 = getelementptr i64, ptr %t5198, i64 0
  store i64 %a0, ptr %t5199
  %t5200 = getelementptr i64, ptr %t5198, i64 1
  store i64 %a1, ptr %t5200
  %t5201 = getelementptr i64, ptr %t5198, i64 2
  store i64 %a2, ptr %t5201
  %t5202 = getelementptr i64, ptr %t5198, i64 3
  store i64 %a3, ptr %t5202
  %t5203 = getelementptr i64, ptr %t5198, i64 4
  store i64 %a4, ptr %t5203
  %t5204 = getelementptr i64, ptr %t5198, i64 5
  store i64 %a5, ptr %t5204
  %t5205 = getelementptr i64, ptr %t5198, i64 6
  store i64 %a6, ptr %t5205
  %t5206 = getelementptr i64, ptr %t5198, i64 7
  store i64 %a7, ptr %t5206
  %t5207 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t5198, ptr %overflow)
  %t5208 = call i64 @rt_string_length(i64 %a0)
  %t5209 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5209)
  %t5210 = and i64 %t5209, -8
  %t5211 = inttoptr i64 %t5210 to ptr
  %t5212 = load i64, ptr %t5211
  %t5213 = inttoptr i64 %t5212 to ptr
  %t5214 = call fastcc i64%t5213(i64 %t5209, i64 1, i64 %t5207, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5215 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5215)
  %t5216 = and i64 %t5215, -8
  %t5217 = inttoptr i64 %t5216 to ptr
  %t5218 = load i64, ptr %t5217
  %t5219 = inttoptr i64 %t5218 to ptr
  %t5220 = call fastcc i64%t5219(i64 %t5215, i64 2, i64 %t5207, i64 %t5208, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5221 = call i64 @rt_intern(ptr @.str.sym.39)
  %t5222 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5222)
  %t5223 = and i64 %t5222, -8
  %t5224 = inttoptr i64 %t5223 to ptr
  %t5225 = load i64, ptr %t5224
  %t5226 = inttoptr i64 %t5225 to ptr
  %t5227 = call fastcc i64%t5226(i64 %t5222, i64 4, i64 %t5221, i64 %t5214, i64 %t5220, i64 %t5208, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5228 = or i64 %t5220, %t5214
  %t5229 = and i64 %t5228, 7
  %t5230 = icmp eq i64 %t5229, 0
  br i1 %t5230, label %fixfast1128, label %fixslow1129
fixfast1128:
  %t5231 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5220, i64 %t5214)
  %t5232 = extractvalue {i64, i1} %t5231, 0
  %t5233 = extractvalue {i64, i1} %t5231, 1
  br i1 %t5233, label %fixslow1129, label %fixmerge1130
fixslow1129:
  %t5234 = call i64 @rt_sub(i64 %t5220, i64 %t5214)
  br label %fixmerge1130
fixmerge1130:
  %t5235 = phi i64 [ %t5232, %fixfast1128 ], [ %t5234, %fixslow1129 ]
  %t5236 = call i64 @rt_make_vector(i64 %t5235, i64 0)
  %t5237 = call ptr @rt_alloc_words(i64 6)
  %t5238 = ptrtoint ptr %t5237 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1006" to i64), ptr %t5237
  %t5239 = or i64 %t5238, 4
  %t5240 = getelementptr i64, ptr %t5237, i64 1
  store i64 %t5220, ptr %t5240
  %t5241 = getelementptr i64, ptr %t5237, i64 2
  store i64 %t5236, ptr %t5241
  %t5242 = getelementptr i64, ptr %t5237, i64 3
  store i64 %t5214, ptr %t5242
  %t5243 = getelementptr i64, ptr %t5237, i64 4
  store i64 %a0, ptr %t5243
  %t5244 = getelementptr i64, ptr %t5237, i64 5
  store i64 %t5239, ptr %t5244
  %t5245 = musttail call fastcc i64 @"scheme.base:code_1006"(i64 %t5239, i64 1, i64 %t5214, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5245
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring->vector"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5246 = call i64 @rt_string_length(i64 %a0)
  %t5247 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5247)
  %t5248 = and i64 %t5247, -8
  %t5249 = inttoptr i64 %t5248 to ptr
  %t5250 = load i64, ptr %t5249
  %t5251 = inttoptr i64 %t5250 to ptr
  %t5252 = call fastcc i64%t5251(i64 %t5247, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5253 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5253)
  %t5254 = and i64 %t5253, -8
  %t5255 = inttoptr i64 %t5254 to ptr
  %t5256 = load i64, ptr %t5255
  %t5257 = inttoptr i64 %t5256 to ptr
  %t5258 = call fastcc i64%t5257(i64 %t5253, i64 2, i64 2, i64 %t5246, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5259 = call i64 @rt_intern(ptr @.str.sym.39)
  %t5260 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5260)
  %t5261 = and i64 %t5260, -8
  %t5262 = inttoptr i64 %t5261 to ptr
  %t5263 = load i64, ptr %t5262
  %t5264 = inttoptr i64 %t5263 to ptr
  %t5265 = call fastcc i64%t5264(i64 %t5260, i64 4, i64 %t5259, i64 %t5252, i64 %t5258, i64 %t5246, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5266 = or i64 %t5258, %t5252
  %t5267 = and i64 %t5266, 7
  %t5268 = icmp eq i64 %t5267, 0
  br i1 %t5268, label %fixfast1131, label %fixslow1132
fixfast1131:
  %t5269 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t5258, i64 %t5252)
  %t5270 = extractvalue {i64, i1} %t5269, 0
  %t5271 = extractvalue {i64, i1} %t5269, 1
  br i1 %t5271, label %fixslow1132, label %fixmerge1133
fixslow1132:
  %t5272 = call i64 @rt_sub(i64 %t5258, i64 %t5252)
  br label %fixmerge1133
fixmerge1133:
  %t5273 = phi i64 [ %t5270, %fixfast1131 ], [ %t5272, %fixslow1132 ]
  %t5274 = call i64 @rt_make_vector(i64 %t5273, i64 0)
  %t5275 = call ptr @rt_alloc_words(i64 6)
  %t5276 = ptrtoint ptr %t5275 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1006" to i64), ptr %t5275
  %t5277 = or i64 %t5276, 4
  %t5278 = getelementptr i64, ptr %t5275, i64 1
  store i64 %t5258, ptr %t5278
  %t5279 = getelementptr i64, ptr %t5275, i64 2
  store i64 %t5274, ptr %t5279
  %t5280 = getelementptr i64, ptr %t5275, i64 3
  store i64 %t5252, ptr %t5280
  %t5281 = getelementptr i64, ptr %t5275, i64 4
  store i64 %a0, ptr %t5281
  %t5282 = getelementptr i64, ptr %t5275, i64 5
  store i64 %t5277, ptr %t5282
  %t5283 = musttail call fastcc i64 @"scheme.base:code_1006"(i64 %t5277, i64 1, i64 %t5252, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5283
}

define fastcc i64 @"scheme.base:code:vector->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5288 = icmp sge i64 %argc, 1
  br i1 %t5288, label %argok1135, label %arityerr1134
arityerr1134:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1135:
  %t5289 = call ptr @rt_alloc_words(i64 8)
  %t5290 = getelementptr i64, ptr %t5289, i64 0
  store i64 %a0, ptr %t5290
  %t5291 = getelementptr i64, ptr %t5289, i64 1
  store i64 %a1, ptr %t5291
  %t5292 = getelementptr i64, ptr %t5289, i64 2
  store i64 %a2, ptr %t5292
  %t5293 = getelementptr i64, ptr %t5289, i64 3
  store i64 %a3, ptr %t5293
  %t5294 = getelementptr i64, ptr %t5289, i64 4
  store i64 %a4, ptr %t5294
  %t5295 = getelementptr i64, ptr %t5289, i64 5
  store i64 %a5, ptr %t5295
  %t5296 = getelementptr i64, ptr %t5289, i64 6
  store i64 %a6, ptr %t5296
  %t5297 = getelementptr i64, ptr %t5289, i64 7
  store i64 %a7, ptr %t5297
  %t5298 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t5289, ptr %overflow)
  %t5299 = call i64 @rt_vector_length(i64 %a0)
  %t5300 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5300)
  %t5301 = and i64 %t5300, -8
  %t5302 = inttoptr i64 %t5301 to ptr
  %t5303 = load i64, ptr %t5302
  %t5304 = inttoptr i64 %t5303 to ptr
  %t5305 = call fastcc i64%t5304(i64 %t5300, i64 1, i64 %t5298, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5306 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5306)
  %t5307 = and i64 %t5306, -8
  %t5308 = inttoptr i64 %t5307 to ptr
  %t5309 = load i64, ptr %t5308
  %t5310 = inttoptr i64 %t5309 to ptr
  %t5311 = call fastcc i64%t5310(i64 %t5306, i64 2, i64 %t5298, i64 %t5299, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5312 = call i64 @rt_intern(ptr @.str.sym.40)
  %t5313 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5313)
  %t5314 = and i64 %t5313, -8
  %t5315 = inttoptr i64 %t5314 to ptr
  %t5316 = load i64, ptr %t5315
  %t5317 = inttoptr i64 %t5316 to ptr
  %t5318 = call fastcc i64%t5317(i64 %t5313, i64 4, i64 %t5312, i64 %t5305, i64 %t5311, i64 %t5299, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5319 = load i64, ptr @"scheme.base:vector->list"
  call void @rt_check_callable(i64 %t5319)
  %t5320 = and i64 %t5319, -8
  %t5321 = inttoptr i64 %t5320 to ptr
  %t5322 = load i64, ptr %t5321
  %t5323 = inttoptr i64 %t5322 to ptr
  %t5324 = call fastcc i64%t5323(i64 %t5319, i64 3, i64 %a0, i64 %t5305, i64 %t5311, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5325 = call i64 @rt_list_to_string(i64 %t5324)
  ret i64 %t5325
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvector->string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5326 = call i64 @rt_vector_length(i64 %a0)
  %t5327 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t5327)
  %t5328 = and i64 %t5327, -8
  %t5329 = inttoptr i64 %t5328 to ptr
  %t5330 = load i64, ptr %t5329
  %t5331 = inttoptr i64 %t5330 to ptr
  %t5332 = call fastcc i64%t5331(i64 %t5327, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5333 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t5333)
  %t5334 = and i64 %t5333, -8
  %t5335 = inttoptr i64 %t5334 to ptr
  %t5336 = load i64, ptr %t5335
  %t5337 = inttoptr i64 %t5336 to ptr
  %t5338 = call fastcc i64%t5337(i64 %t5333, i64 2, i64 2, i64 %t5326, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5339 = call i64 @rt_intern(ptr @.str.sym.40)
  %t5340 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t5340)
  %t5341 = and i64 %t5340, -8
  %t5342 = inttoptr i64 %t5341 to ptr
  %t5343 = load i64, ptr %t5342
  %t5344 = inttoptr i64 %t5343 to ptr
  %t5345 = call fastcc i64%t5344(i64 %t5340, i64 4, i64 %t5339, i64 %t5332, i64 %t5338, i64 %t5326, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5346 = load i64, ptr @"scheme.base:vector->list"
  call void @rt_check_callable(i64 %t5346)
  %t5347 = and i64 %t5346, -8
  %t5348 = inttoptr i64 %t5347 to ptr
  %t5349 = load i64, ptr %t5348
  %t5350 = inttoptr i64 %t5349 to ptr
  %t5351 = call fastcc i64%t5350(i64 %t5346, i64 3, i64 %a0, i64 %t5332, i64 %t5338, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5352 = call i64 @rt_list_to_string(i64 %t5351)
  ret i64 %t5352
}

define fastcc i64 @"scheme.base:code_1026"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5357 = icmp eq i64 %argc, 1
  br i1 %t5357, label %argok1137, label %arityerr1136
arityerr1136:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1137:
  %t5358 = and i64 %self, -8
  %t5359 = inttoptr i64 %t5358 to ptr
  %t5360 = getelementptr i64, ptr %t5359, i64 1
  %t5361 = load i64, ptr %t5360
  %t5362 = or i64 %a0, %t5361
  %t5363 = and i64 %t5362, 7
  %t5364 = icmp eq i64 %t5363, 0
  br i1 %t5364, label %fixfast1138, label %fixslow1139
fixfast1138:
  %t5365 = icmp eq i64 %a0, %t5361
  %t5366 = select i1 %t5365, i64 257, i64 1
  br label %fixmerge1140
fixslow1139:
  %t5367 = call i64 @rt_num_eq(i64 %a0, i64 %t5361)
  br label %fixmerge1140
fixmerge1140:
  %t5368 = phi i64 [ %t5366, %fixfast1138 ], [ %t5367, %fixslow1139 ]
  %t5369 = icmp ne i64 %t5368, 1
  br i1 %t5369, label %then1141, label %else1142
then1141:
  %t5370 = and i64 %self, -8
  %t5371 = inttoptr i64 %t5370 to ptr
  %t5372 = getelementptr i64, ptr %t5371, i64 2
  %t5373 = load i64, ptr %t5372
  ret i64 %t5373
else1142:
  %t5374 = and i64 %self, -8
  %t5375 = inttoptr i64 %t5374 to ptr
  %t5376 = getelementptr i64, ptr %t5375, i64 3
  %t5377 = load i64, ptr %t5376
  %t5378 = and i64 %self, -8
  %t5379 = inttoptr i64 %t5378 to ptr
  %t5380 = getelementptr i64, ptr %t5379, i64 4
  %t5381 = load i64, ptr %t5380
  %t5382 = and i64 %self, -8
  %t5383 = inttoptr i64 %t5382 to ptr
  %t5384 = getelementptr i64, ptr %t5383, i64 5
  %t5385 = load i64, ptr %t5384
  %t5386 = and i64 %self, -8
  %t5387 = inttoptr i64 %t5386 to ptr
  %t5388 = getelementptr i64, ptr %t5387, i64 6
  %t5389 = load i64, ptr %t5388
  %t5390 = load i64, ptr @"scheme.base:str-map-call"
  call void @rt_check_callable(i64 %t5390)
  %t5391 = and i64 %t5390, -8
  %t5392 = inttoptr i64 %t5391 to ptr
  %t5393 = load i64, ptr %t5392
  %t5394 = inttoptr i64 %t5393 to ptr
  %t5395 = call fastcc i64%t5394(i64 %t5390, i64 5, i64 %t5377, i64 %t5381, i64 %t5385, i64 %t5389, i64 %a0, i64 0, i64 0, i64 0, ptr null)
  %t5396 = call i64 @rt_char_p(i64 %t5395)
  %t5397 = icmp ne i64 %t5396, 1
  br i1 %t5397, label %then1143, label %else1144
then1143:
  %t5398 = and i64 %self, -8
  %t5399 = inttoptr i64 %t5398 to ptr
  %t5400 = getelementptr i64, ptr %t5399, i64 2
  %t5401 = load i64, ptr %t5400
  %t5402 = call i64 @rt_string_set(i64 %t5401, i64 %a0, i64 %t5395)
  %t5403 = or i64 %a0, 8
  %t5404 = and i64 %t5403, 7
  %t5405 = icmp eq i64 %t5404, 0
  br i1 %t5405, label %fixfast1145, label %fixslow1146
fixfast1145:
  %t5406 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5407 = extractvalue {i64, i1} %t5406, 0
  %t5408 = extractvalue {i64, i1} %t5406, 1
  br i1 %t5408, label %fixslow1146, label %fixmerge1147
fixslow1146:
  %t5409 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1147
fixmerge1147:
  %t5410 = phi i64 [ %t5407, %fixfast1145 ], [ %t5409, %fixslow1146 ]
  %t5411 = musttail call fastcc i64 @"scheme.base:code_1026"(i64 %self, i64 1, i64 %t5410, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5411
else1144:
  %t5412 = and i64 %self, -8
  %t5413 = inttoptr i64 %t5412 to ptr
  %t5414 = getelementptr i64, ptr %t5413, i64 3
  %t5415 = load i64, ptr %t5414
  %t5416 = and i64 %self, -8
  %t5417 = inttoptr i64 %t5416 to ptr
  %t5418 = getelementptr i64, ptr %t5417, i64 4
  %t5419 = load i64, ptr %t5418
  %t5420 = and i64 %self, -8
  %t5421 = inttoptr i64 %t5420 to ptr
  %t5422 = getelementptr i64, ptr %t5421, i64 5
  %t5423 = load i64, ptr %t5422
  %t5424 = and i64 %self, -8
  %t5425 = inttoptr i64 %t5424 to ptr
  %t5426 = getelementptr i64, ptr %t5425, i64 6
  %t5427 = load i64, ptr %t5426
  %t5428 = and i64 %self, -8
  %t5429 = inttoptr i64 %t5428 to ptr
  %t5430 = getelementptr i64, ptr %t5429, i64 1
  %t5431 = load i64, ptr %t5430
  %t5432 = or i64 %a0, 8
  %t5433 = and i64 %t5432, 7
  %t5434 = icmp eq i64 %t5433, 0
  br i1 %t5434, label %fixfast1148, label %fixslow1149
fixfast1148:
  %t5435 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5436 = extractvalue {i64, i1} %t5435, 0
  %t5437 = extractvalue {i64, i1} %t5435, 1
  br i1 %t5437, label %fixslow1149, label %fixmerge1150
fixslow1149:
  %t5438 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1150
fixmerge1150:
  %t5439 = phi i64 [ %t5436, %fixfast1148 ], [ %t5438, %fixslow1149 ]
  %t5440 = load i64, ptr @"scheme.base:str-map-piece"
  call void @rt_check_callable(i64 %t5440)
  %t5441 = and i64 %t5440, -8
  %t5442 = inttoptr i64 %t5441 to ptr
  %t5443 = load i64, ptr %t5442
  %t5444 = inttoptr i64 %t5443 to ptr
  %t5445 = call fastcc i64%t5444(i64 %t5440, i64 1, i64 %t5395, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5446 = and i64 %self, -8
  %t5447 = inttoptr i64 %t5446 to ptr
  %t5448 = getelementptr i64, ptr %t5447, i64 2
  %t5449 = load i64, ptr %t5448
  %t5450 = call i64 @rt_substring(i64 %t5449, i64 0, i64 %a0)
  %t5451 = load i64, ptr @"scheme.base:list"
  call void @rt_check_callable(i64 %t5451)
  %t5452 = and i64 %t5451, -8
  %t5453 = inttoptr i64 %t5452 to ptr
  %t5454 = load i64, ptr %t5453
  %t5455 = inttoptr i64 %t5454 to ptr
  %t5456 = call fastcc i64%t5455(i64 %t5451, i64 2, i64 %t5445, i64 %t5450, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5457 = load i64, ptr @"scheme.base:str-map-rest"
  call void @rt_check_callable(i64 %t5457)
  %t5458 = and i64 %t5457, -8
  %t5459 = inttoptr i64 %t5458 to ptr
  %t5460 = load i64, ptr %t5459
  %t5461 = inttoptr i64 %t5460 to ptr
  %t5462 = musttail call fastcc i64 %t5461(i64 %t5457, i64 7, i64 %t5415, i64 %t5419, i64 %t5423, i64 %t5427, i64 %t5431, i64 %t5439, i64 %t5456, i64 0, ptr null)
  ret i64 %t5462
}

define fastcc i64 @"scheme.base:code:string-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5463 = icmp sge i64 %argc, 2
  br i1 %t5463, label %argok1152, label %arityerr1151
arityerr1151:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1152:
  %t5464 = call ptr @rt_alloc_words(i64 8)
  %t5465 = getelementptr i64, ptr %t5464, i64 0
  store i64 %a0, ptr %t5465
  %t5466 = getelementptr i64, ptr %t5464, i64 1
  store i64 %a1, ptr %t5466
  %t5467 = getelementptr i64, ptr %t5464, i64 2
  store i64 %a2, ptr %t5467
  %t5468 = getelementptr i64, ptr %t5464, i64 3
  store i64 %a3, ptr %t5468
  %t5469 = getelementptr i64, ptr %t5464, i64 4
  store i64 %a4, ptr %t5469
  %t5470 = getelementptr i64, ptr %t5464, i64 5
  store i64 %a5, ptr %t5470
  %t5471 = getelementptr i64, ptr %t5464, i64 6
  store i64 %a6, ptr %t5471
  %t5472 = getelementptr i64, ptr %t5464, i64 7
  store i64 %a7, ptr %t5472
  %t5473 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t5464, ptr %overflow)
  %t5474 = call i64 @rt_cons(i64 %a1, i64 %t5473)
  %t5475 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5475)
  %t5476 = and i64 %t5475, -8
  %t5477 = inttoptr i64 %t5476 to ptr
  %t5478 = load i64, ptr %t5477
  %t5479 = inttoptr i64 %t5478 to ptr
  %t5480 = call fastcc i64%t5479(i64 %t5475, i64 1, i64 %t5474, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5481 = call i64 @rt_make_string_fill(i64 %t5480, i64 8201)
  %t5482 = call ptr @rt_alloc_words(i64 8)
  %t5483 = ptrtoint ptr %t5482 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1026" to i64), ptr %t5482
  %t5484 = or i64 %t5483, 4
  %t5485 = getelementptr i64, ptr %t5482, i64 1
  store i64 %t5480, ptr %t5485
  %t5486 = getelementptr i64, ptr %t5482, i64 2
  store i64 %t5481, ptr %t5486
  %t5487 = getelementptr i64, ptr %t5482, i64 3
  store i64 %a0, ptr %t5487
  %t5488 = getelementptr i64, ptr %t5482, i64 4
  store i64 %a1, ptr %t5488
  %t5489 = getelementptr i64, ptr %t5482, i64 5
  store i64 %t5473, ptr %t5489
  %t5490 = getelementptr i64, ptr %t5482, i64 6
  store i64 %t5474, ptr %t5490
  %t5491 = getelementptr i64, ptr %t5482, i64 7
  store i64 %t5484, ptr %t5491
  %t5492 = musttail call fastcc i64 @"scheme.base:code_1026"(i64 %t5484, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5492
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-map"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5493 = call i64 @rt_cons(i64 %a1, i64 2)
  %t5494 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5494)
  %t5495 = and i64 %t5494, -8
  %t5496 = inttoptr i64 %t5495 to ptr
  %t5497 = load i64, ptr %t5496
  %t5498 = inttoptr i64 %t5497 to ptr
  %t5499 = call fastcc i64%t5498(i64 %t5494, i64 1, i64 %t5493, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5500 = call i64 @rt_make_string_fill(i64 %t5499, i64 8201)
  %t5501 = call ptr @rt_alloc_words(i64 8)
  %t5502 = ptrtoint ptr %t5501 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1026" to i64), ptr %t5501
  %t5503 = or i64 %t5502, 4
  %t5504 = getelementptr i64, ptr %t5501, i64 1
  store i64 %t5499, ptr %t5504
  %t5505 = getelementptr i64, ptr %t5501, i64 2
  store i64 %t5500, ptr %t5505
  %t5506 = getelementptr i64, ptr %t5501, i64 3
  store i64 %a0, ptr %t5506
  %t5507 = getelementptr i64, ptr %t5501, i64 4
  store i64 %a1, ptr %t5507
  %t5508 = getelementptr i64, ptr %t5501, i64 5
  store i64 2, ptr %t5508
  %t5509 = getelementptr i64, ptr %t5501, i64 6
  store i64 %t5493, ptr %t5509
  %t5510 = getelementptr i64, ptr %t5501, i64 7
  store i64 %t5503, ptr %t5510
  %t5511 = musttail call fastcc i64 @"scheme.base:code_1026"(i64 %t5503, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5511
}

define fastcc i64 @"scheme.base:code:str-map-call"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5516 = icmp eq i64 %argc, 5
  br i1 %t5516, label %argok1154, label %arityerr1153
arityerr1153:
  call void @rt_arity_error(i64 5, i64 %argc)
  unreachable
argok1154:
  %t5517 = call i64 @rt_null_p(i64 %a2)
  %t5518 = icmp ne i64 %t5517, 1
  br i1 %t5518, label %then1155, label %else1156
then1155:
  %t5519 = call i64 @rt_string_ref(i64 %a1, i64 %a4)
  call void @rt_check_callable(i64 %a0)
  %t5520 = and i64 %a0, -8
  %t5521 = inttoptr i64 %t5520 to ptr
  %t5522 = load i64, ptr %t5521
  %t5523 = inttoptr i64 %t5522 to ptr
  %t5524 = musttail call fastcc i64 %t5523(i64 %a0, i64 1, i64 %t5519, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5524
else1156:
  %t5525 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5525)
  %t5526 = and i64 %t5525, -8
  %t5527 = inttoptr i64 %t5526 to ptr
  %t5528 = load i64, ptr %t5527
  %t5529 = inttoptr i64 %t5528 to ptr
  %t5530 = call fastcc i64%t5529(i64 %t5525, i64 2, i64 %a3, i64 %a4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  call void @rt_check_callable(i64 %a0)
  %t5531 = and i64 %a0, -8
  %t5532 = inttoptr i64 %t5531 to ptr
  %t5533 = load i64, ptr %t5532
  %t5534 = inttoptr i64 %t5533 to ptr
  %t5535 = call i64 @rt_list_length(i64 %t5530)
  %t5536 = add i64 0, %t5535
  %t5537 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t5530, i64 8)
  %t5549 = getelementptr i64, ptr %t5537, i64 0
  %t5541 = load i64, ptr %t5549
  %t5550 = getelementptr i64, ptr %t5537, i64 1
  %t5542 = load i64, ptr %t5550
  %t5551 = getelementptr i64, ptr %t5537, i64 2
  %t5543 = load i64, ptr %t5551
  %t5552 = getelementptr i64, ptr %t5537, i64 3
  %t5544 = load i64, ptr %t5552
  %t5553 = getelementptr i64, ptr %t5537, i64 4
  %t5545 = load i64, ptr %t5553
  %t5554 = getelementptr i64, ptr %t5537, i64 5
  %t5546 = load i64, ptr %t5554
  %t5555 = getelementptr i64, ptr %t5537, i64 6
  %t5547 = load i64, ptr %t5555
  %t5556 = getelementptr i64, ptr %t5537, i64 7
  %t5548 = load i64, ptr %t5556
  %t5538 = icmp sgt i64 %t5536, 8
  %t5539 = getelementptr i64, ptr %t5537, i64 8
  %t5540 = select i1 %t5538, ptr %t5539, ptr null
  %t5557 = musttail call fastcc i64 %t5534(i64 %a0, i64 %t5536, i64 %t5541, i64 %t5542, i64 %t5543, i64 %t5544, i64 %t5545, i64 %t5546, i64 %t5547, i64 %t5548, ptr %t5540)
  ret i64 %t5557
}

define fastcc i64 @"scheme.base:code:str-map-piece"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5562 = icmp eq i64 %argc, 1
  br i1 %t5562, label %argok1158, label %arityerr1157
arityerr1157:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1158:
  %t5563 = call i64 @rt_char_p(i64 %a0)
  %t5564 = icmp ne i64 %t5563, 1
  br i1 %t5564, label %then1159, label %else1160
then1159:
  %t5565 = load i64, ptr @"scheme.base:string"
  call void @rt_check_callable(i64 %t5565)
  %t5566 = and i64 %t5565, -8
  %t5567 = inttoptr i64 %t5566 to ptr
  %t5568 = load i64, ptr %t5567
  %t5569 = inttoptr i64 %t5568 to ptr
  %t5570 = musttail call fastcc i64 %t5569(i64 %t5565, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5570
else1160:
  %t5571 = call i64 @rt_string_p(i64 %a0)
  %t5572 = icmp ne i64 %t5571, 1
  br i1 %t5572, label %then1161, label %else1162
then1161:
  ret i64 %a0
else1162:
  %t5573 = call i64 @rt_make_string(ptr @.str.lit.41, i64 64)
  %t5574 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t5574)
  %t5575 = and i64 %t5574, -8
  %t5576 = inttoptr i64 %t5575 to ptr
  %t5577 = load i64, ptr %t5576
  %t5578 = inttoptr i64 %t5577 to ptr
  %t5579 = musttail call fastcc i64 %t5578(i64 %t5574, i64 2, i64 %t5573, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5579
}

define fastcc i64 @"scheme.base:code:str-map-rest"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5584 = icmp eq i64 %argc, 7
  br i1 %t5584, label %argok1164, label %arityerr1163
arityerr1163:
  call void @rt_arity_error(i64 7, i64 %argc)
  unreachable
argok1164:
  %t5585 = or i64 %a5, %a4
  %t5586 = and i64 %t5585, 7
  %t5587 = icmp eq i64 %t5586, 0
  br i1 %t5587, label %fixfast1165, label %fixslow1166
fixfast1165:
  %t5588 = icmp eq i64 %a5, %a4
  %t5589 = select i1 %t5588, i64 257, i64 1
  br label %fixmerge1167
fixslow1166:
  %t5590 = call i64 @rt_num_eq(i64 %a5, i64 %a4)
  br label %fixmerge1167
fixmerge1167:
  %t5591 = phi i64 [ %t5589, %fixfast1165 ], [ %t5590, %fixslow1166 ]
  %t5592 = icmp ne i64 %t5591, 1
  br i1 %t5592, label %then1168, label %else1169
then1168:
  %t5593 = load i64, ptr @"scheme.base:str-concat-reverse"
  call void @rt_check_callable(i64 %t5593)
  %t5594 = and i64 %t5593, -8
  %t5595 = inttoptr i64 %t5594 to ptr
  %t5596 = load i64, ptr %t5595
  %t5597 = inttoptr i64 %t5596 to ptr
  %t5598 = musttail call fastcc i64 %t5597(i64 %t5593, i64 1, i64 %a6, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5598
else1169:
  %t5599 = or i64 %a5, 8
  %t5600 = and i64 %t5599, 7
  %t5601 = icmp eq i64 %t5600, 0
  br i1 %t5601, label %fixfast1170, label %fixslow1171
fixfast1170:
  %t5602 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a5, i64 8)
  %t5603 = extractvalue {i64, i1} %t5602, 0
  %t5604 = extractvalue {i64, i1} %t5602, 1
  br i1 %t5604, label %fixslow1171, label %fixmerge1172
fixslow1171:
  %t5605 = call i64 @rt_add(i64 %a5, i64 8)
  br label %fixmerge1172
fixmerge1172:
  %t5606 = phi i64 [ %t5603, %fixfast1170 ], [ %t5605, %fixslow1171 ]
  %t5607 = load i64, ptr @"scheme.base:str-map-call"
  call void @rt_check_callable(i64 %t5607)
  %t5608 = and i64 %t5607, -8
  %t5609 = inttoptr i64 %t5608 to ptr
  %t5610 = load i64, ptr %t5609
  %t5611 = inttoptr i64 %t5610 to ptr
  %t5612 = call fastcc i64%t5611(i64 %t5607, i64 5, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a5, i64 0, i64 0, i64 0, ptr null)
  %t5613 = load i64, ptr @"scheme.base:str-map-piece"
  call void @rt_check_callable(i64 %t5613)
  %t5614 = and i64 %t5613, -8
  %t5615 = inttoptr i64 %t5614 to ptr
  %t5616 = load i64, ptr %t5615
  %t5617 = inttoptr i64 %t5616 to ptr
  %t5618 = call fastcc i64%t5617(i64 %t5613, i64 1, i64 %t5612, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5619 = call i64 @rt_cons(i64 %t5618, i64 %a6)
  %t5620 = load i64, ptr @"scheme.base:str-map-rest"
  call void @rt_check_callable(i64 %t5620)
  %t5621 = and i64 %t5620, -8
  %t5622 = inttoptr i64 %t5621 to ptr
  %t5623 = load i64, ptr %t5622
  %t5624 = inttoptr i64 %t5623 to ptr
  %t5625 = musttail call fastcc i64 %t5624(i64 %t5620, i64 7, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %t5606, i64 %t5619, i64 0, ptr null)
  ret i64 %t5625
}

define fastcc i64 @"scheme.base:code_1061"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5630 = icmp eq i64 %argc, 1
  br i1 %t5630, label %argok1174, label %arityerr1173
arityerr1173:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1174:
  %t5631 = and i64 %self, -8
  %t5632 = inttoptr i64 %t5631 to ptr
  %t5633 = getelementptr i64, ptr %t5632, i64 1
  %t5634 = load i64, ptr %t5633
  %t5635 = or i64 %a0, %t5634
  %t5636 = and i64 %t5635, 7
  %t5637 = icmp eq i64 %t5636, 0
  br i1 %t5637, label %fixfast1175, label %fixslow1176
fixfast1175:
  %t5638 = icmp eq i64 %a0, %t5634
  %t5639 = select i1 %t5638, i64 257, i64 1
  br label %fixmerge1177
fixslow1176:
  %t5640 = call i64 @rt_num_eq(i64 %a0, i64 %t5634)
  br label %fixmerge1177
fixmerge1177:
  %t5641 = phi i64 [ %t5639, %fixfast1175 ], [ %t5640, %fixslow1176 ]
  %t5642 = icmp ne i64 %t5641, 1
  br i1 %t5642, label %then1178, label %else1179
then1178:
  %t5643 = and i64 %self, -8
  %t5644 = inttoptr i64 %t5643 to ptr
  %t5645 = getelementptr i64, ptr %t5644, i64 3
  %t5646 = load i64, ptr %t5645
  %t5647 = call i64 @rt_cdr(i64 %t5646)
  %t5648 = and i64 %self, -8
  %t5649 = inttoptr i64 %t5648 to ptr
  %t5650 = getelementptr i64, ptr %t5649, i64 4
  %t5651 = load i64, ptr %t5650
  %t5652 = and i64 %self, -8
  %t5653 = inttoptr i64 %t5652 to ptr
  %t5654 = getelementptr i64, ptr %t5653, i64 2
  %t5655 = load i64, ptr %t5654
  %t5656 = musttail call fastcc i64 @"scheme.base:code_1059"(i64 %t5655, i64 2, i64 %t5647, i64 %t5651, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5656
else1179:
  %t5657 = and i64 %self, -8
  %t5658 = inttoptr i64 %t5657 to ptr
  %t5659 = getelementptr i64, ptr %t5658, i64 5
  %t5660 = load i64, ptr %t5659
  %t5661 = and i64 %self, -8
  %t5662 = inttoptr i64 %t5661 to ptr
  %t5663 = getelementptr i64, ptr %t5662, i64 4
  %t5664 = load i64, ptr %t5663
  %t5665 = or i64 %t5664, %a0
  %t5666 = and i64 %t5665, 7
  %t5667 = icmp eq i64 %t5666, 0
  br i1 %t5667, label %fixfast1180, label %fixslow1181
fixfast1180:
  %t5668 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t5664, i64 %a0)
  %t5669 = extractvalue {i64, i1} %t5668, 0
  %t5670 = extractvalue {i64, i1} %t5668, 1
  br i1 %t5670, label %fixslow1181, label %fixmerge1182
fixslow1181:
  %t5671 = call i64 @rt_add(i64 %t5664, i64 %a0)
  br label %fixmerge1182
fixmerge1182:
  %t5672 = phi i64 [ %t5669, %fixfast1180 ], [ %t5671, %fixslow1181 ]
  %t5673 = and i64 %self, -8
  %t5674 = inttoptr i64 %t5673 to ptr
  %t5675 = getelementptr i64, ptr %t5674, i64 6
  %t5676 = load i64, ptr %t5675
  %t5677 = call i64 @rt_string_ref(i64 %t5676, i64 %a0)
  %t5678 = call i64 @rt_string_set(i64 %t5660, i64 %t5672, i64 %t5677)
  %t5679 = or i64 %a0, 8
  %t5680 = and i64 %t5679, 7
  %t5681 = icmp eq i64 %t5680, 0
  br i1 %t5681, label %fixfast1183, label %fixslow1184
fixfast1183:
  %t5682 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5683 = extractvalue {i64, i1} %t5682, 0
  %t5684 = extractvalue {i64, i1} %t5682, 1
  br i1 %t5684, label %fixslow1184, label %fixmerge1185
fixslow1184:
  %t5685 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1185
fixmerge1185:
  %t5686 = phi i64 [ %t5683, %fixfast1183 ], [ %t5685, %fixslow1184 ]
  %t5687 = musttail call fastcc i64 @"scheme.base:code_1061"(i64 %self, i64 1, i64 %t5686, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5687
}

define fastcc i64 @"scheme.base:code_1059"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5688 = icmp eq i64 %argc, 2
  br i1 %t5688, label %argok1187, label %arityerr1186
arityerr1186:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1187:
  %t5689 = call i64 @rt_null_p(i64 %a0)
  %t5690 = icmp ne i64 %t5689, 1
  br i1 %t5690, label %then1188, label %else1189
then1188:
  %t5691 = and i64 %self, -8
  %t5692 = inttoptr i64 %t5691 to ptr
  %t5693 = getelementptr i64, ptr %t5692, i64 1
  %t5694 = load i64, ptr %t5693
  ret i64 %t5694
else1189:
  %t5695 = call i64 @rt_car(i64 %a0)
  %t5696 = call i64 @rt_string_length(i64 %t5695)
  %t5697 = or i64 %a1, %t5696
  %t5698 = and i64 %t5697, 7
  %t5699 = icmp eq i64 %t5698, 0
  br i1 %t5699, label %fixfast1190, label %fixslow1191
fixfast1190:
  %t5700 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a1, i64 %t5696)
  %t5701 = extractvalue {i64, i1} %t5700, 0
  %t5702 = extractvalue {i64, i1} %t5700, 1
  br i1 %t5702, label %fixslow1191, label %fixmerge1192
fixslow1191:
  %t5703 = call i64 @rt_sub(i64 %a1, i64 %t5696)
  br label %fixmerge1192
fixmerge1192:
  %t5704 = phi i64 [ %t5701, %fixfast1190 ], [ %t5703, %fixslow1191 ]
  %t5705 = call ptr @rt_alloc_words(i64 8)
  %t5706 = ptrtoint ptr %t5705 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1061" to i64), ptr %t5705
  %t5707 = or i64 %t5706, 4
  %t5708 = getelementptr i64, ptr %t5705, i64 1
  store i64 %t5696, ptr %t5708
  %t5709 = and i64 %self, -8
  %t5710 = inttoptr i64 %t5709 to ptr
  %t5711 = getelementptr i64, ptr %t5710, i64 2
  %t5712 = load i64, ptr %t5711
  %t5713 = getelementptr i64, ptr %t5705, i64 2
  store i64 %t5712, ptr %t5713
  %t5714 = getelementptr i64, ptr %t5705, i64 3
  store i64 %a0, ptr %t5714
  %t5715 = getelementptr i64, ptr %t5705, i64 4
  store i64 %t5704, ptr %t5715
  %t5716 = and i64 %self, -8
  %t5717 = inttoptr i64 %t5716 to ptr
  %t5718 = getelementptr i64, ptr %t5717, i64 1
  %t5719 = load i64, ptr %t5718
  %t5720 = getelementptr i64, ptr %t5705, i64 5
  store i64 %t5719, ptr %t5720
  %t5721 = getelementptr i64, ptr %t5705, i64 6
  store i64 %t5695, ptr %t5721
  %t5722 = getelementptr i64, ptr %t5705, i64 7
  store i64 %t5707, ptr %t5722
  %t5723 = musttail call fastcc i64 @"scheme.base:code_1061"(i64 %t5707, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5723
}

define fastcc i64 @"scheme.base:code:str-concat-reverse"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5724 = icmp eq i64 %argc, 1
  br i1 %t5724, label %argok1194, label %arityerr1193
arityerr1193:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1194:
  %t5725 = load i64, ptr @"scheme.base:str-total-length"
  call void @rt_check_callable(i64 %t5725)
  %t5726 = and i64 %t5725, -8
  %t5727 = inttoptr i64 %t5726 to ptr
  %t5728 = load i64, ptr %t5727
  %t5729 = inttoptr i64 %t5728 to ptr
  %t5730 = call fastcc i64%t5729(i64 %t5725, i64 2, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5731 = call i64 @rt_make_string_fill(i64 %t5730, i64 8201)
  %t5732 = call ptr @rt_alloc_words(i64 3)
  %t5733 = ptrtoint ptr %t5732 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1059" to i64), ptr %t5732
  %t5734 = or i64 %t5733, 4
  %t5735 = getelementptr i64, ptr %t5732, i64 1
  store i64 %t5731, ptr %t5735
  %t5736 = getelementptr i64, ptr %t5732, i64 2
  store i64 %t5734, ptr %t5736
  %t5737 = call i64 @rt_string_length(i64 %t5731)
  %t5738 = musttail call fastcc i64 @"scheme.base:code_1059"(i64 %t5734, i64 2, i64 %a0, i64 %t5737, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5738
}

define fastcc i64 @"scheme.base:code:str-total-length"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5743 = icmp eq i64 %argc, 2
  br i1 %t5743, label %argok1196, label %arityerr1195
arityerr1195:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1196:
  %t5744 = call i64 @rt_null_p(i64 %a0)
  %t5745 = icmp ne i64 %t5744, 1
  br i1 %t5745, label %then1197, label %else1198
then1197:
  ret i64 %a1
else1198:
  %t5746 = call i64 @rt_cdr(i64 %a0)
  %t5747 = call i64 @rt_car(i64 %a0)
  %t5748 = call i64 @rt_string_length(i64 %t5747)
  %t5749 = or i64 %a1, %t5748
  %t5750 = and i64 %t5749, 7
  %t5751 = icmp eq i64 %t5750, 0
  br i1 %t5751, label %fixfast1199, label %fixslow1200
fixfast1199:
  %t5752 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t5748)
  %t5753 = extractvalue {i64, i1} %t5752, 0
  %t5754 = extractvalue {i64, i1} %t5752, 1
  br i1 %t5754, label %fixslow1200, label %fixmerge1201
fixslow1200:
  %t5755 = call i64 @rt_add(i64 %a1, i64 %t5748)
  br label %fixmerge1201
fixmerge1201:
  %t5756 = phi i64 [ %t5753, %fixfast1199 ], [ %t5755, %fixslow1200 ]
  %t5757 = load i64, ptr @"scheme.base:str-total-length"
  call void @rt_check_callable(i64 %t5757)
  %t5758 = and i64 %t5757, -8
  %t5759 = inttoptr i64 %t5758 to ptr
  %t5760 = load i64, ptr %t5759
  %t5761 = inttoptr i64 %t5760 to ptr
  %t5762 = musttail call fastcc i64 %t5761(i64 %t5757, i64 2, i64 %t5746, i64 %t5756, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5762
}

define fastcc i64 @"scheme.base:code_1081"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5767 = icmp eq i64 %argc, 1
  br i1 %t5767, label %argok1203, label %arityerr1202
arityerr1202:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1203:
  %t5768 = and i64 %self, -8
  %t5769 = inttoptr i64 %t5768 to ptr
  %t5770 = getelementptr i64, ptr %t5769, i64 1
  %t5771 = load i64, ptr %t5770
  %t5772 = or i64 %a0, %t5771
  %t5773 = and i64 %t5772, 7
  %t5774 = icmp eq i64 %t5773, 0
  br i1 %t5774, label %fixfast1204, label %fixslow1205
fixfast1204:
  %t5775 = icmp eq i64 %a0, %t5771
  %t5776 = select i1 %t5775, i64 257, i64 1
  br label %fixmerge1206
fixslow1205:
  %t5777 = call i64 @rt_num_eq(i64 %a0, i64 %t5771)
  br label %fixmerge1206
fixmerge1206:
  %t5778 = phi i64 [ %t5776, %fixfast1204 ], [ %t5777, %fixslow1205 ]
  %t5779 = icmp ne i64 %t5778, 1
  br i1 %t5779, label %then1207, label %else1208
then1207:
  %t5780 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t5780)
  %t5781 = and i64 %t5780, -8
  %t5782 = inttoptr i64 %t5781 to ptr
  %t5783 = load i64, ptr %t5782
  %t5784 = inttoptr i64 %t5783 to ptr
  %t5785 = musttail call fastcc i64 %t5784(i64 %t5780, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5785
else1208:
  %t5786 = and i64 %self, -8
  %t5787 = inttoptr i64 %t5786 to ptr
  %t5788 = getelementptr i64, ptr %t5787, i64 3
  %t5789 = load i64, ptr %t5788
  %t5790 = call i64 @rt_string_ref(i64 %t5789, i64 %a0)
  %t5791 = and i64 %self, -8
  %t5792 = inttoptr i64 %t5791 to ptr
  %t5793 = getelementptr i64, ptr %t5792, i64 2
  %t5794 = load i64, ptr %t5793
  call void @rt_check_callable(i64 %t5794)
  %t5795 = and i64 %t5794, -8
  %t5796 = inttoptr i64 %t5795 to ptr
  %t5797 = load i64, ptr %t5796
  %t5798 = inttoptr i64 %t5797 to ptr
  %t5799 = call fastcc i64%t5798(i64 %t5794, i64 1, i64 %t5790, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5800 = or i64 %a0, 8
  %t5801 = and i64 %t5800, 7
  %t5802 = icmp eq i64 %t5801, 0
  br i1 %t5802, label %fixfast1209, label %fixslow1210
fixfast1209:
  %t5803 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5804 = extractvalue {i64, i1} %t5803, 0
  %t5805 = extractvalue {i64, i1} %t5803, 1
  br i1 %t5805, label %fixslow1210, label %fixmerge1211
fixslow1210:
  %t5806 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1211
fixmerge1211:
  %t5807 = phi i64 [ %t5804, %fixfast1209 ], [ %t5806, %fixslow1210 ]
  %t5808 = musttail call fastcc i64 @"scheme.base:code_1081"(i64 %self, i64 1, i64 %t5807, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5808
}

define fastcc i64 @"scheme.base:code_1083"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5809 = icmp eq i64 %argc, 1
  br i1 %t5809, label %argok1213, label %arityerr1212
arityerr1212:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1213:
  %t5810 = and i64 %self, -8
  %t5811 = inttoptr i64 %t5810 to ptr
  %t5812 = getelementptr i64, ptr %t5811, i64 1
  %t5813 = load i64, ptr %t5812
  %t5814 = or i64 %a0, %t5813
  %t5815 = and i64 %t5814, 7
  %t5816 = icmp eq i64 %t5815, 0
  br i1 %t5816, label %fixfast1214, label %fixslow1215
fixfast1214:
  %t5817 = icmp eq i64 %a0, %t5813
  %t5818 = select i1 %t5817, i64 257, i64 1
  br label %fixmerge1216
fixslow1215:
  %t5819 = call i64 @rt_num_eq(i64 %a0, i64 %t5813)
  br label %fixmerge1216
fixmerge1216:
  %t5820 = phi i64 [ %t5818, %fixfast1214 ], [ %t5819, %fixslow1215 ]
  %t5821 = icmp ne i64 %t5820, 1
  br i1 %t5821, label %then1217, label %else1218
then1217:
  %t5822 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t5822)
  %t5823 = and i64 %t5822, -8
  %t5824 = inttoptr i64 %t5823 to ptr
  %t5825 = load i64, ptr %t5824
  %t5826 = inttoptr i64 %t5825 to ptr
  %t5827 = musttail call fastcc i64 %t5826(i64 %t5822, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5827
else1218:
  %t5828 = and i64 %self, -8
  %t5829 = inttoptr i64 %t5828 to ptr
  %t5830 = getelementptr i64, ptr %t5829, i64 3
  %t5831 = load i64, ptr %t5830
  %t5832 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5832)
  %t5833 = and i64 %t5832, -8
  %t5834 = inttoptr i64 %t5833 to ptr
  %t5835 = load i64, ptr %t5834
  %t5836 = inttoptr i64 %t5835 to ptr
  %t5837 = call fastcc i64%t5836(i64 %t5832, i64 2, i64 %t5831, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5838 = and i64 %self, -8
  %t5839 = inttoptr i64 %t5838 to ptr
  %t5840 = getelementptr i64, ptr %t5839, i64 2
  %t5841 = load i64, ptr %t5840
  call void @rt_check_callable(i64 %t5841)
  %t5842 = and i64 %t5841, -8
  %t5843 = inttoptr i64 %t5842 to ptr
  %t5844 = load i64, ptr %t5843
  %t5845 = inttoptr i64 %t5844 to ptr
  %t5846 = call i64 @rt_list_length(i64 %t5837)
  %t5847 = add i64 0, %t5846
  %t5848 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t5837, i64 8)
  %t5860 = getelementptr i64, ptr %t5848, i64 0
  %t5852 = load i64, ptr %t5860
  %t5861 = getelementptr i64, ptr %t5848, i64 1
  %t5853 = load i64, ptr %t5861
  %t5862 = getelementptr i64, ptr %t5848, i64 2
  %t5854 = load i64, ptr %t5862
  %t5863 = getelementptr i64, ptr %t5848, i64 3
  %t5855 = load i64, ptr %t5863
  %t5864 = getelementptr i64, ptr %t5848, i64 4
  %t5856 = load i64, ptr %t5864
  %t5865 = getelementptr i64, ptr %t5848, i64 5
  %t5857 = load i64, ptr %t5865
  %t5866 = getelementptr i64, ptr %t5848, i64 6
  %t5858 = load i64, ptr %t5866
  %t5867 = getelementptr i64, ptr %t5848, i64 7
  %t5859 = load i64, ptr %t5867
  %t5849 = icmp sgt i64 %t5847, 8
  %t5850 = getelementptr i64, ptr %t5848, i64 8
  %t5851 = select i1 %t5849, ptr %t5850, ptr null
  %t5868 = call fastcc i64%t5845(i64 %t5841, i64 %t5847, i64 %t5852, i64 %t5853, i64 %t5854, i64 %t5855, i64 %t5856, i64 %t5857, i64 %t5858, i64 %t5859, ptr %t5851)
  %t5869 = or i64 %a0, 8
  %t5870 = and i64 %t5869, 7
  %t5871 = icmp eq i64 %t5870, 0
  br i1 %t5871, label %fixfast1219, label %fixslow1220
fixfast1219:
  %t5872 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t5873 = extractvalue {i64, i1} %t5872, 0
  %t5874 = extractvalue {i64, i1} %t5872, 1
  br i1 %t5874, label %fixslow1220, label %fixmerge1221
fixslow1220:
  %t5875 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1221
fixmerge1221:
  %t5876 = phi i64 [ %t5873, %fixfast1219 ], [ %t5875, %fixslow1220 ]
  %t5877 = musttail call fastcc i64 @"scheme.base:code_1083"(i64 %self, i64 1, i64 %t5876, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5877
}

define fastcc i64 @"scheme.base:code:string-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5878 = icmp sge i64 %argc, 2
  br i1 %t5878, label %argok1223, label %arityerr1222
arityerr1222:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1223:
  %t5879 = call ptr @rt_alloc_words(i64 8)
  %t5880 = getelementptr i64, ptr %t5879, i64 0
  store i64 %a0, ptr %t5880
  %t5881 = getelementptr i64, ptr %t5879, i64 1
  store i64 %a1, ptr %t5881
  %t5882 = getelementptr i64, ptr %t5879, i64 2
  store i64 %a2, ptr %t5882
  %t5883 = getelementptr i64, ptr %t5879, i64 3
  store i64 %a3, ptr %t5883
  %t5884 = getelementptr i64, ptr %t5879, i64 4
  store i64 %a4, ptr %t5884
  %t5885 = getelementptr i64, ptr %t5879, i64 5
  store i64 %a5, ptr %t5885
  %t5886 = getelementptr i64, ptr %t5879, i64 6
  store i64 %a6, ptr %t5886
  %t5887 = getelementptr i64, ptr %t5879, i64 7
  store i64 %a7, ptr %t5887
  %t5888 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t5879, ptr %overflow)
  %t5889 = call i64 @rt_null_p(i64 %t5888)
  %t5890 = icmp ne i64 %t5889, 1
  br i1 %t5890, label %then1224, label %else1225
then1224:
  %t5891 = call i64 @rt_string_length(i64 %a1)
  %t5892 = call ptr @rt_alloc_words(i64 5)
  %t5893 = ptrtoint ptr %t5892 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1081" to i64), ptr %t5892
  %t5894 = or i64 %t5893, 4
  %t5895 = getelementptr i64, ptr %t5892, i64 1
  store i64 %t5891, ptr %t5895
  %t5896 = getelementptr i64, ptr %t5892, i64 2
  store i64 %a0, ptr %t5896
  %t5897 = getelementptr i64, ptr %t5892, i64 3
  store i64 %a1, ptr %t5897
  %t5898 = getelementptr i64, ptr %t5892, i64 4
  store i64 %t5894, ptr %t5898
  %t5899 = musttail call fastcc i64 @"scheme.base:code_1081"(i64 %t5894, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5899
else1225:
  %t5900 = call i64 @rt_cons(i64 %a1, i64 %t5888)
  %t5901 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5901)
  %t5902 = and i64 %t5901, -8
  %t5903 = inttoptr i64 %t5902 to ptr
  %t5904 = load i64, ptr %t5903
  %t5905 = inttoptr i64 %t5904 to ptr
  %t5906 = call fastcc i64%t5905(i64 %t5901, i64 1, i64 %t5900, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5907 = call ptr @rt_alloc_words(i64 5)
  %t5908 = ptrtoint ptr %t5907 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1083" to i64), ptr %t5907
  %t5909 = or i64 %t5908, 4
  %t5910 = getelementptr i64, ptr %t5907, i64 1
  store i64 %t5906, ptr %t5910
  %t5911 = getelementptr i64, ptr %t5907, i64 2
  store i64 %a0, ptr %t5911
  %t5912 = getelementptr i64, ptr %t5907, i64 3
  store i64 %t5900, ptr %t5912
  %t5913 = getelementptr i64, ptr %t5907, i64 4
  store i64 %t5909, ptr %t5913
  %t5914 = musttail call fastcc i64 @"scheme.base:code_1083"(i64 %t5909, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5914
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-for-each"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5915 = call i64 @rt_null_p(i64 2)
  %t5916 = icmp ne i64 %t5915, 1
  br i1 %t5916, label %then1226, label %else1227
then1226:
  %t5917 = call i64 @rt_string_length(i64 %a1)
  %t5918 = call ptr @rt_alloc_words(i64 5)
  %t5919 = ptrtoint ptr %t5918 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1081" to i64), ptr %t5918
  %t5920 = or i64 %t5919, 4
  %t5921 = getelementptr i64, ptr %t5918, i64 1
  store i64 %t5917, ptr %t5921
  %t5922 = getelementptr i64, ptr %t5918, i64 2
  store i64 %a0, ptr %t5922
  %t5923 = getelementptr i64, ptr %t5918, i64 3
  store i64 %a1, ptr %t5923
  %t5924 = getelementptr i64, ptr %t5918, i64 4
  store i64 %t5920, ptr %t5924
  %t5925 = musttail call fastcc i64 @"scheme.base:code_1081"(i64 %t5920, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5925
else1227:
  %t5926 = call i64 @rt_cons(i64 %a1, i64 2)
  %t5927 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5927)
  %t5928 = and i64 %t5927, -8
  %t5929 = inttoptr i64 %t5928 to ptr
  %t5930 = load i64, ptr %t5929
  %t5931 = inttoptr i64 %t5930 to ptr
  %t5932 = call fastcc i64%t5931(i64 %t5927, i64 1, i64 %t5926, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5933 = call ptr @rt_alloc_words(i64 5)
  %t5934 = ptrtoint ptr %t5933 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1083" to i64), ptr %t5933
  %t5935 = or i64 %t5934, 4
  %t5936 = getelementptr i64, ptr %t5933, i64 1
  store i64 %t5932, ptr %t5936
  %t5937 = getelementptr i64, ptr %t5933, i64 2
  store i64 %a0, ptr %t5937
  %t5938 = getelementptr i64, ptr %t5933, i64 3
  store i64 %t5926, ptr %t5938
  %t5939 = getelementptr i64, ptr %t5933, i64 4
  store i64 %t5935, ptr %t5939
  %t5940 = musttail call fastcc i64 @"scheme.base:code_1083"(i64 %t5935, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t5940
}

define fastcc i64 @"scheme.base:code:str-min-len"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5945 = icmp eq i64 %argc, 1
  br i1 %t5945, label %argok1229, label %arityerr1228
arityerr1228:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1229:
  %t5946 = call i64 @rt_cdr(i64 %a0)
  %t5947 = call i64 @rt_null_p(i64 %t5946)
  %t5948 = icmp ne i64 %t5947, 1
  br i1 %t5948, label %then1230, label %else1231
then1230:
  %t5949 = call i64 @rt_car(i64 %a0)
  %t5950 = call i64 @rt_string_length(i64 %t5949)
  ret i64 %t5950
else1231:
  %t5951 = call i64 @rt_car(i64 %a0)
  %t5952 = call i64 @rt_string_length(i64 %t5951)
  %t5953 = call i64 @rt_cdr(i64 %a0)
  %t5954 = load i64, ptr @"scheme.base:str-min-len"
  call void @rt_check_callable(i64 %t5954)
  %t5955 = and i64 %t5954, -8
  %t5956 = inttoptr i64 %t5955 to ptr
  %t5957 = load i64, ptr %t5956
  %t5958 = inttoptr i64 %t5957 to ptr
  %t5959 = call fastcc i64%t5958(i64 %t5954, i64 1, i64 %t5953, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5960 = or i64 %t5952, %t5959
  %t5961 = and i64 %t5960, 7
  %t5962 = icmp eq i64 %t5961, 0
  br i1 %t5962, label %fixfast1232, label %fixslow1233
fixfast1232:
  %t5963 = icmp slt i64 %t5952, %t5959
  %t5964 = select i1 %t5963, i64 257, i64 1
  br label %fixmerge1234
fixslow1233:
  %t5965 = call i64 @rt_lt(i64 %t5952, i64 %t5959)
  br label %fixmerge1234
fixmerge1234:
  %t5966 = phi i64 [ %t5964, %fixfast1232 ], [ %t5965, %fixslow1233 ]
  %t5967 = icmp ne i64 %t5966, 1
  br i1 %t5967, label %then1235, label %else1236
then1235:
  ret i64 %t5952
else1236:
  ret i64 %t5959
}

define fastcc i64 @"scheme.base:code:str-nth"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5972 = icmp eq i64 %argc, 2
  br i1 %t5972, label %argok1238, label %arityerr1237
arityerr1237:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1238:
  %t5973 = call i64 @rt_null_p(i64 %a0)
  %t5974 = icmp ne i64 %t5973, 1
  br i1 %t5974, label %then1239, label %else1240
then1239:
  ret i64 2
else1240:
  %t5975 = call i64 @rt_car(i64 %a0)
  %t5976 = call i64 @rt_string_ref(i64 %t5975, i64 %a1)
  %t5977 = call i64 @rt_cdr(i64 %a0)
  %t5978 = load i64, ptr @"scheme.base:str-nth"
  call void @rt_check_callable(i64 %t5978)
  %t5979 = and i64 %t5978, -8
  %t5980 = inttoptr i64 %t5979 to ptr
  %t5981 = load i64, ptr %t5980
  %t5982 = inttoptr i64 %t5981 to ptr
  %t5983 = call fastcc i64%t5982(i64 %t5978, i64 2, i64 %t5977, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t5984 = call i64 @rt_cons(i64 %t5976, i64 %t5983)
  ret i64 %t5984
}

define fastcc i64 @"scheme.base:code_1105"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t5989 = icmp eq i64 %argc, 1
  br i1 %t5989, label %argok1242, label %arityerr1241
arityerr1241:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1242:
  %t5990 = and i64 %self, -8
  %t5991 = inttoptr i64 %t5990 to ptr
  %t5992 = getelementptr i64, ptr %t5991, i64 1
  %t5993 = load i64, ptr %t5992
  %t5994 = or i64 %a0, %t5993
  %t5995 = and i64 %t5994, 7
  %t5996 = icmp eq i64 %t5995, 0
  br i1 %t5996, label %fixfast1243, label %fixslow1244
fixfast1243:
  %t5997 = icmp eq i64 %a0, %t5993
  %t5998 = select i1 %t5997, i64 257, i64 1
  br label %fixmerge1245
fixslow1244:
  %t5999 = call i64 @rt_num_eq(i64 %a0, i64 %t5993)
  br label %fixmerge1245
fixmerge1245:
  %t6000 = phi i64 [ %t5998, %fixfast1243 ], [ %t5999, %fixslow1244 ]
  %t6001 = icmp ne i64 %t6000, 1
  br i1 %t6001, label %then1246, label %else1247
then1246:
  %t6002 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t6002)
  %t6003 = and i64 %t6002, -8
  %t6004 = inttoptr i64 %t6003 to ptr
  %t6005 = load i64, ptr %t6004
  %t6006 = inttoptr i64 %t6005 to ptr
  %t6007 = musttail call fastcc i64 %t6006(i64 %t6002, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6007
else1247:
  %t6008 = and i64 %self, -8
  %t6009 = inttoptr i64 %t6008 to ptr
  %t6010 = getelementptr i64, ptr %t6009, i64 2
  %t6011 = load i64, ptr %t6010
  %t6012 = and i64 %self, -8
  %t6013 = inttoptr i64 %t6012 to ptr
  %t6014 = getelementptr i64, ptr %t6013, i64 3
  %t6015 = load i64, ptr %t6014
  %t6016 = call i64 @rt_string_set(i64 %t6011, i64 %a0, i64 %t6015)
  %t6017 = or i64 %a0, 8
  %t6018 = and i64 %t6017, 7
  %t6019 = icmp eq i64 %t6018, 0
  br i1 %t6019, label %fixfast1248, label %fixslow1249
fixfast1248:
  %t6020 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6021 = extractvalue {i64, i1} %t6020, 0
  %t6022 = extractvalue {i64, i1} %t6020, 1
  br i1 %t6022, label %fixslow1249, label %fixmerge1250
fixslow1249:
  %t6023 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1250
fixmerge1250:
  %t6024 = phi i64 [ %t6021, %fixfast1248 ], [ %t6023, %fixslow1249 ]
  %t6025 = musttail call fastcc i64 @"scheme.base:code_1105"(i64 %self, i64 1, i64 %t6024, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6025
}

define fastcc i64 @"scheme.base:code:string-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6026 = icmp sge i64 %argc, 2
  br i1 %t6026, label %argok1252, label %arityerr1251
arityerr1251:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1252:
  %t6027 = call ptr @rt_alloc_words(i64 8)
  %t6028 = getelementptr i64, ptr %t6027, i64 0
  store i64 %a0, ptr %t6028
  %t6029 = getelementptr i64, ptr %t6027, i64 1
  store i64 %a1, ptr %t6029
  %t6030 = getelementptr i64, ptr %t6027, i64 2
  store i64 %a2, ptr %t6030
  %t6031 = getelementptr i64, ptr %t6027, i64 3
  store i64 %a3, ptr %t6031
  %t6032 = getelementptr i64, ptr %t6027, i64 4
  store i64 %a4, ptr %t6032
  %t6033 = getelementptr i64, ptr %t6027, i64 5
  store i64 %a5, ptr %t6033
  %t6034 = getelementptr i64, ptr %t6027, i64 6
  store i64 %a6, ptr %t6034
  %t6035 = getelementptr i64, ptr %t6027, i64 7
  store i64 %a7, ptr %t6035
  %t6036 = call i64 @rt_build_rest(i64 %argc, i64 2, i64 8, ptr %t6027, ptr %overflow)
  %t6037 = call i64 @rt_string_length(i64 %a0)
  %t6038 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6038)
  %t6039 = and i64 %t6038, -8
  %t6040 = inttoptr i64 %t6039 to ptr
  %t6041 = load i64, ptr %t6040
  %t6042 = inttoptr i64 %t6041 to ptr
  %t6043 = call fastcc i64%t6042(i64 %t6038, i64 1, i64 %t6036, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6044 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6044)
  %t6045 = and i64 %t6044, -8
  %t6046 = inttoptr i64 %t6045 to ptr
  %t6047 = load i64, ptr %t6046
  %t6048 = inttoptr i64 %t6047 to ptr
  %t6049 = call fastcc i64%t6048(i64 %t6044, i64 2, i64 %t6036, i64 %t6037, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6050 = call i64 @rt_intern(ptr @.str.sym.42)
  %t6051 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6051)
  %t6052 = and i64 %t6051, -8
  %t6053 = inttoptr i64 %t6052 to ptr
  %t6054 = load i64, ptr %t6053
  %t6055 = inttoptr i64 %t6054 to ptr
  %t6056 = call fastcc i64%t6055(i64 %t6051, i64 4, i64 %t6050, i64 %t6043, i64 %t6049, i64 %t6037, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6057 = call ptr @rt_alloc_words(i64 5)
  %t6058 = ptrtoint ptr %t6057 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1105" to i64), ptr %t6057
  %t6059 = or i64 %t6058, 4
  %t6060 = getelementptr i64, ptr %t6057, i64 1
  store i64 %t6049, ptr %t6060
  %t6061 = getelementptr i64, ptr %t6057, i64 2
  store i64 %a0, ptr %t6061
  %t6062 = getelementptr i64, ptr %t6057, i64 3
  store i64 %a1, ptr %t6062
  %t6063 = getelementptr i64, ptr %t6057, i64 4
  store i64 %t6059, ptr %t6063
  %t6064 = musttail call fastcc i64 @"scheme.base:code_1105"(i64 %t6059, i64 1, i64 %t6043, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6064
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-fill!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6065 = call i64 @rt_string_length(i64 %a0)
  %t6066 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6066)
  %t6067 = and i64 %t6066, -8
  %t6068 = inttoptr i64 %t6067 to ptr
  %t6069 = load i64, ptr %t6068
  %t6070 = inttoptr i64 %t6069 to ptr
  %t6071 = call fastcc i64%t6070(i64 %t6066, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6072 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6072)
  %t6073 = and i64 %t6072, -8
  %t6074 = inttoptr i64 %t6073 to ptr
  %t6075 = load i64, ptr %t6074
  %t6076 = inttoptr i64 %t6075 to ptr
  %t6077 = call fastcc i64%t6076(i64 %t6072, i64 2, i64 2, i64 %t6065, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6078 = call i64 @rt_intern(ptr @.str.sym.42)
  %t6079 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6079)
  %t6080 = and i64 %t6079, -8
  %t6081 = inttoptr i64 %t6080 to ptr
  %t6082 = load i64, ptr %t6081
  %t6083 = inttoptr i64 %t6082 to ptr
  %t6084 = call fastcc i64%t6083(i64 %t6079, i64 4, i64 %t6078, i64 %t6071, i64 %t6077, i64 %t6065, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6085 = call ptr @rt_alloc_words(i64 5)
  %t6086 = ptrtoint ptr %t6085 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1105" to i64), ptr %t6085
  %t6087 = or i64 %t6086, 4
  %t6088 = getelementptr i64, ptr %t6085, i64 1
  store i64 %t6077, ptr %t6088
  %t6089 = getelementptr i64, ptr %t6085, i64 2
  store i64 %a0, ptr %t6089
  %t6090 = getelementptr i64, ptr %t6085, i64 3
  store i64 %a1, ptr %t6090
  %t6091 = getelementptr i64, ptr %t6085, i64 4
  store i64 %t6087, ptr %t6091
  %t6092 = musttail call fastcc i64 @"scheme.base:code_1105"(i64 %t6087, i64 1, i64 %t6071, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6092
}

define fastcc i64 @"scheme.base:code_1125"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6097 = icmp eq i64 %argc, 1
  br i1 %t6097, label %argok1254, label %arityerr1253
arityerr1253:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1254:
  %t6098 = or i64 %a0, 0
  %t6099 = and i64 %t6098, 7
  %t6100 = icmp eq i64 %t6099, 0
  br i1 %t6100, label %fixfast1255, label %fixslow1256
fixfast1255:
  %t6101 = icmp slt i64 %a0, 0
  %t6102 = select i1 %t6101, i64 257, i64 1
  br label %fixmerge1257
fixslow1256:
  %t6103 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1257
fixmerge1257:
  %t6104 = phi i64 [ %t6102, %fixfast1255 ], [ %t6103, %fixslow1256 ]
  %t6105 = icmp ne i64 %t6104, 1
  br i1 %t6105, label %then1258, label %else1259
then1258:
  %t6106 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t6106)
  %t6107 = and i64 %t6106, -8
  %t6108 = inttoptr i64 %t6107 to ptr
  %t6109 = load i64, ptr %t6108
  %t6110 = inttoptr i64 %t6109 to ptr
  %t6111 = musttail call fastcc i64 %t6110(i64 %t6106, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6111
else1259:
  %t6112 = and i64 %self, -8
  %t6113 = inttoptr i64 %t6112 to ptr
  %t6114 = getelementptr i64, ptr %t6113, i64 1
  %t6115 = load i64, ptr %t6114
  %t6116 = and i64 %self, -8
  %t6117 = inttoptr i64 %t6116 to ptr
  %t6118 = getelementptr i64, ptr %t6117, i64 2
  %t6119 = load i64, ptr %t6118
  %t6120 = or i64 %t6119, %a0
  %t6121 = and i64 %t6120, 7
  %t6122 = icmp eq i64 %t6121, 0
  br i1 %t6122, label %fixfast1260, label %fixslow1261
fixfast1260:
  %t6123 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6119, i64 %a0)
  %t6124 = extractvalue {i64, i1} %t6123, 0
  %t6125 = extractvalue {i64, i1} %t6123, 1
  br i1 %t6125, label %fixslow1261, label %fixmerge1262
fixslow1261:
  %t6126 = call i64 @rt_add(i64 %t6119, i64 %a0)
  br label %fixmerge1262
fixmerge1262:
  %t6127 = phi i64 [ %t6124, %fixfast1260 ], [ %t6126, %fixslow1261 ]
  %t6128 = and i64 %self, -8
  %t6129 = inttoptr i64 %t6128 to ptr
  %t6130 = getelementptr i64, ptr %t6129, i64 3
  %t6131 = load i64, ptr %t6130
  %t6132 = and i64 %self, -8
  %t6133 = inttoptr i64 %t6132 to ptr
  %t6134 = getelementptr i64, ptr %t6133, i64 4
  %t6135 = load i64, ptr %t6134
  %t6136 = or i64 %t6135, %a0
  %t6137 = and i64 %t6136, 7
  %t6138 = icmp eq i64 %t6137, 0
  br i1 %t6138, label %fixfast1263, label %fixslow1264
fixfast1263:
  %t6139 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6135, i64 %a0)
  %t6140 = extractvalue {i64, i1} %t6139, 0
  %t6141 = extractvalue {i64, i1} %t6139, 1
  br i1 %t6141, label %fixslow1264, label %fixmerge1265
fixslow1264:
  %t6142 = call i64 @rt_add(i64 %t6135, i64 %a0)
  br label %fixmerge1265
fixmerge1265:
  %t6143 = phi i64 [ %t6140, %fixfast1263 ], [ %t6142, %fixslow1264 ]
  %t6144 = call i64 @rt_string_ref(i64 %t6131, i64 %t6143)
  %t6145 = call i64 @rt_string_set(i64 %t6115, i64 %t6127, i64 %t6144)
  %t6146 = or i64 %a0, 8
  %t6147 = and i64 %t6146, 7
  %t6148 = icmp eq i64 %t6147, 0
  br i1 %t6148, label %fixfast1266, label %fixslow1267
fixfast1266:
  %t6149 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t6150 = extractvalue {i64, i1} %t6149, 0
  %t6151 = extractvalue {i64, i1} %t6149, 1
  br i1 %t6151, label %fixslow1267, label %fixmerge1268
fixslow1267:
  %t6152 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1268
fixmerge1268:
  %t6153 = phi i64 [ %t6150, %fixfast1266 ], [ %t6152, %fixslow1267 ]
  %t6154 = musttail call fastcc i64 @"scheme.base:code_1125"(i64 %self, i64 1, i64 %t6153, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6154
}

define fastcc i64 @"scheme.base:code_1127"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6155 = icmp eq i64 %argc, 1
  br i1 %t6155, label %argok1270, label %arityerr1269
arityerr1269:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1270:
  %t6156 = and i64 %self, -8
  %t6157 = inttoptr i64 %t6156 to ptr
  %t6158 = getelementptr i64, ptr %t6157, i64 1
  %t6159 = load i64, ptr %t6158
  %t6160 = and i64 %self, -8
  %t6161 = inttoptr i64 %t6160 to ptr
  %t6162 = getelementptr i64, ptr %t6161, i64 2
  %t6163 = load i64, ptr %t6162
  %t6164 = or i64 %t6159, %t6163
  %t6165 = and i64 %t6164, 7
  %t6166 = icmp eq i64 %t6165, 0
  br i1 %t6166, label %fixfast1271, label %fixslow1272
fixfast1271:
  %t6167 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6159, i64 %t6163)
  %t6168 = extractvalue {i64, i1} %t6167, 0
  %t6169 = extractvalue {i64, i1} %t6167, 1
  br i1 %t6169, label %fixslow1272, label %fixmerge1273
fixslow1272:
  %t6170 = call i64 @rt_sub(i64 %t6159, i64 %t6163)
  br label %fixmerge1273
fixmerge1273:
  %t6171 = phi i64 [ %t6168, %fixfast1271 ], [ %t6170, %fixslow1272 ]
  %t6172 = or i64 %a0, %t6171
  %t6173 = and i64 %t6172, 7
  %t6174 = icmp eq i64 %t6173, 0
  br i1 %t6174, label %fixfast1274, label %fixslow1275
fixfast1274:
  %t6175 = icmp eq i64 %a0, %t6171
  %t6176 = select i1 %t6175, i64 257, i64 1
  br label %fixmerge1276
fixslow1275:
  %t6177 = call i64 @rt_num_eq(i64 %a0, i64 %t6171)
  br label %fixmerge1276
fixmerge1276:
  %t6178 = phi i64 [ %t6176, %fixfast1274 ], [ %t6177, %fixslow1275 ]
  %t6179 = icmp ne i64 %t6178, 1
  br i1 %t6179, label %then1277, label %else1278
then1277:
  %t6180 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t6180)
  %t6181 = and i64 %t6180, -8
  %t6182 = inttoptr i64 %t6181 to ptr
  %t6183 = load i64, ptr %t6182
  %t6184 = inttoptr i64 %t6183 to ptr
  %t6185 = musttail call fastcc i64 %t6184(i64 %t6180, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6185
else1278:
  %t6186 = and i64 %self, -8
  %t6187 = inttoptr i64 %t6186 to ptr
  %t6188 = getelementptr i64, ptr %t6187, i64 3
  %t6189 = load i64, ptr %t6188
  %t6190 = and i64 %self, -8
  %t6191 = inttoptr i64 %t6190 to ptr
  %t6192 = getelementptr i64, ptr %t6191, i64 4
  %t6193 = load i64, ptr %t6192
  %t6194 = or i64 %t6193, %a0
  %t6195 = and i64 %t6194, 7
  %t6196 = icmp eq i64 %t6195, 0
  br i1 %t6196, label %fixfast1279, label %fixslow1280
fixfast1279:
  %t6197 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6193, i64 %a0)
  %t6198 = extractvalue {i64, i1} %t6197, 0
  %t6199 = extractvalue {i64, i1} %t6197, 1
  br i1 %t6199, label %fixslow1280, label %fixmerge1281
fixslow1280:
  %t6200 = call i64 @rt_add(i64 %t6193, i64 %a0)
  br label %fixmerge1281
fixmerge1281:
  %t6201 = phi i64 [ %t6198, %fixfast1279 ], [ %t6200, %fixslow1280 ]
  %t6202 = and i64 %self, -8
  %t6203 = inttoptr i64 %t6202 to ptr
  %t6204 = getelementptr i64, ptr %t6203, i64 5
  %t6205 = load i64, ptr %t6204
  %t6206 = and i64 %self, -8
  %t6207 = inttoptr i64 %t6206 to ptr
  %t6208 = getelementptr i64, ptr %t6207, i64 2
  %t6209 = load i64, ptr %t6208
  %t6210 = or i64 %t6209, %a0
  %t6211 = and i64 %t6210, 7
  %t6212 = icmp eq i64 %t6211, 0
  br i1 %t6212, label %fixfast1282, label %fixslow1283
fixfast1282:
  %t6213 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6209, i64 %a0)
  %t6214 = extractvalue {i64, i1} %t6213, 0
  %t6215 = extractvalue {i64, i1} %t6213, 1
  br i1 %t6215, label %fixslow1283, label %fixmerge1284
fixslow1283:
  %t6216 = call i64 @rt_add(i64 %t6209, i64 %a0)
  br label %fixmerge1284
fixmerge1284:
  %t6217 = phi i64 [ %t6214, %fixfast1282 ], [ %t6216, %fixslow1283 ]
  %t6218 = call i64 @rt_string_ref(i64 %t6205, i64 %t6217)
  %t6219 = call i64 @rt_string_set(i64 %t6189, i64 %t6201, i64 %t6218)
  %t6220 = or i64 %a0, 8
  %t6221 = and i64 %t6220, 7
  %t6222 = icmp eq i64 %t6221, 0
  br i1 %t6222, label %fixfast1285, label %fixslow1286
fixfast1285:
  %t6223 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6224 = extractvalue {i64, i1} %t6223, 0
  %t6225 = extractvalue {i64, i1} %t6223, 1
  br i1 %t6225, label %fixslow1286, label %fixmerge1287
fixslow1286:
  %t6226 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1287
fixmerge1287:
  %t6227 = phi i64 [ %t6224, %fixfast1285 ], [ %t6226, %fixslow1286 ]
  %t6228 = musttail call fastcc i64 @"scheme.base:code_1127"(i64 %self, i64 1, i64 %t6227, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6228
}

define fastcc i64 @"scheme.base:code:string-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6229 = icmp sge i64 %argc, 3
  br i1 %t6229, label %argok1289, label %arityerr1288
arityerr1288:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1289:
  %t6230 = call ptr @rt_alloc_words(i64 8)
  %t6231 = getelementptr i64, ptr %t6230, i64 0
  store i64 %a0, ptr %t6231
  %t6232 = getelementptr i64, ptr %t6230, i64 1
  store i64 %a1, ptr %t6232
  %t6233 = getelementptr i64, ptr %t6230, i64 2
  store i64 %a2, ptr %t6233
  %t6234 = getelementptr i64, ptr %t6230, i64 3
  store i64 %a3, ptr %t6234
  %t6235 = getelementptr i64, ptr %t6230, i64 4
  store i64 %a4, ptr %t6235
  %t6236 = getelementptr i64, ptr %t6230, i64 5
  store i64 %a5, ptr %t6236
  %t6237 = getelementptr i64, ptr %t6230, i64 6
  store i64 %a6, ptr %t6237
  %t6238 = getelementptr i64, ptr %t6230, i64 7
  store i64 %a7, ptr %t6238
  %t6239 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %t6230, ptr %overflow)
  %t6240 = call i64 @rt_string_length(i64 %a2)
  %t6241 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6241)
  %t6242 = and i64 %t6241, -8
  %t6243 = inttoptr i64 %t6242 to ptr
  %t6244 = load i64, ptr %t6243
  %t6245 = inttoptr i64 %t6244 to ptr
  %t6246 = call fastcc i64%t6245(i64 %t6241, i64 1, i64 %t6239, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6247 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6247)
  %t6248 = and i64 %t6247, -8
  %t6249 = inttoptr i64 %t6248 to ptr
  %t6250 = load i64, ptr %t6249
  %t6251 = inttoptr i64 %t6250 to ptr
  %t6252 = call fastcc i64%t6251(i64 %t6247, i64 2, i64 %t6239, i64 %t6240, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6253 = call i64 @rt_intern(ptr @.str.sym.43)
  %t6254 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6254)
  %t6255 = and i64 %t6254, -8
  %t6256 = inttoptr i64 %t6255 to ptr
  %t6257 = load i64, ptr %t6256
  %t6258 = inttoptr i64 %t6257 to ptr
  %t6259 = call fastcc i64%t6258(i64 %t6254, i64 4, i64 %t6253, i64 %t6246, i64 %t6252, i64 %t6240, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6260 = call i64 @rt_intern(ptr @.str.sym.43)
  %t6261 = or i64 %t6252, %t6246
  %t6262 = and i64 %t6261, 7
  %t6263 = icmp eq i64 %t6262, 0
  br i1 %t6263, label %fixfast1290, label %fixslow1291
fixfast1290:
  %t6264 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6252, i64 %t6246)
  %t6265 = extractvalue {i64, i1} %t6264, 0
  %t6266 = extractvalue {i64, i1} %t6264, 1
  br i1 %t6266, label %fixslow1291, label %fixmerge1292
fixslow1291:
  %t6267 = call i64 @rt_sub(i64 %t6252, i64 %t6246)
  br label %fixmerge1292
fixmerge1292:
  %t6268 = phi i64 [ %t6265, %fixfast1290 ], [ %t6267, %fixslow1291 ]
  %t6269 = or i64 %a1, %t6268
  %t6270 = and i64 %t6269, 7
  %t6271 = icmp eq i64 %t6270, 0
  br i1 %t6271, label %fixfast1293, label %fixslow1294
fixfast1293:
  %t6272 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6268)
  %t6273 = extractvalue {i64, i1} %t6272, 0
  %t6274 = extractvalue {i64, i1} %t6272, 1
  br i1 %t6274, label %fixslow1294, label %fixmerge1295
fixslow1294:
  %t6275 = call i64 @rt_add(i64 %a1, i64 %t6268)
  br label %fixmerge1295
fixmerge1295:
  %t6276 = phi i64 [ %t6273, %fixfast1293 ], [ %t6275, %fixslow1294 ]
  %t6277 = call i64 @rt_string_length(i64 %a0)
  %t6278 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6278)
  %t6279 = and i64 %t6278, -8
  %t6280 = inttoptr i64 %t6279 to ptr
  %t6281 = load i64, ptr %t6280
  %t6282 = inttoptr i64 %t6281 to ptr
  %t6283 = call fastcc i64%t6282(i64 %t6278, i64 4, i64 %t6260, i64 %a1, i64 %t6276, i64 %t6277, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6284 = or i64 %t6246, %a1
  %t6285 = and i64 %t6284, 7
  %t6286 = icmp eq i64 %t6285, 0
  br i1 %t6286, label %fixfast1296, label %fixslow1297
fixfast1296:
  %t6287 = icmp slt i64 %t6246, %a1
  %t6288 = select i1 %t6287, i64 257, i64 1
  br label %fixmerge1298
fixslow1297:
  %t6289 = call i64 @rt_lt(i64 %t6246, i64 %a1)
  br label %fixmerge1298
fixmerge1298:
  %t6290 = phi i64 [ %t6288, %fixfast1296 ], [ %t6289, %fixslow1297 ]
  %t6291 = icmp ne i64 %t6290, 1
  br i1 %t6291, label %then1299, label %else1300
then1299:
  %t6292 = call ptr @rt_alloc_words(i64 6)
  %t6293 = ptrtoint ptr %t6292 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1125" to i64), ptr %t6292
  %t6294 = or i64 %t6293, 4
  %t6295 = getelementptr i64, ptr %t6292, i64 1
  store i64 %a0, ptr %t6295
  %t6296 = getelementptr i64, ptr %t6292, i64 2
  store i64 %a1, ptr %t6296
  %t6297 = getelementptr i64, ptr %t6292, i64 3
  store i64 %a2, ptr %t6297
  %t6298 = getelementptr i64, ptr %t6292, i64 4
  store i64 %t6246, ptr %t6298
  %t6299 = getelementptr i64, ptr %t6292, i64 5
  store i64 %t6294, ptr %t6299
  %t6300 = or i64 %t6252, %t6246
  %t6301 = and i64 %t6300, 7
  %t6302 = icmp eq i64 %t6301, 0
  br i1 %t6302, label %fixfast1301, label %fixslow1302
fixfast1301:
  %t6303 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6252, i64 %t6246)
  %t6304 = extractvalue {i64, i1} %t6303, 0
  %t6305 = extractvalue {i64, i1} %t6303, 1
  br i1 %t6305, label %fixslow1302, label %fixmerge1303
fixslow1302:
  %t6306 = call i64 @rt_sub(i64 %t6252, i64 %t6246)
  br label %fixmerge1303
fixmerge1303:
  %t6307 = phi i64 [ %t6304, %fixfast1301 ], [ %t6306, %fixslow1302 ]
  %t6308 = or i64 %t6307, 8
  %t6309 = and i64 %t6308, 7
  %t6310 = icmp eq i64 %t6309, 0
  br i1 %t6310, label %fixfast1304, label %fixslow1305
fixfast1304:
  %t6311 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6307, i64 8)
  %t6312 = extractvalue {i64, i1} %t6311, 0
  %t6313 = extractvalue {i64, i1} %t6311, 1
  br i1 %t6313, label %fixslow1305, label %fixmerge1306
fixslow1305:
  %t6314 = call i64 @rt_sub(i64 %t6307, i64 8)
  br label %fixmerge1306
fixmerge1306:
  %t6315 = phi i64 [ %t6312, %fixfast1304 ], [ %t6314, %fixslow1305 ]
  %t6316 = musttail call fastcc i64 @"scheme.base:code_1125"(i64 %t6294, i64 1, i64 %t6315, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6316
else1300:
  %t6317 = call ptr @rt_alloc_words(i64 7)
  %t6318 = ptrtoint ptr %t6317 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1127" to i64), ptr %t6317
  %t6319 = or i64 %t6318, 4
  %t6320 = getelementptr i64, ptr %t6317, i64 1
  store i64 %t6252, ptr %t6320
  %t6321 = getelementptr i64, ptr %t6317, i64 2
  store i64 %t6246, ptr %t6321
  %t6322 = getelementptr i64, ptr %t6317, i64 3
  store i64 %a0, ptr %t6322
  %t6323 = getelementptr i64, ptr %t6317, i64 4
  store i64 %a1, ptr %t6323
  %t6324 = getelementptr i64, ptr %t6317, i64 5
  store i64 %a2, ptr %t6324
  %t6325 = getelementptr i64, ptr %t6317, i64 6
  store i64 %t6319, ptr %t6325
  %t6326 = musttail call fastcc i64 @"scheme.base:code_1127"(i64 %t6319, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6326
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cstring-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6327 = call i64 @rt_string_length(i64 %a2)
  %t6328 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6328)
  %t6329 = and i64 %t6328, -8
  %t6330 = inttoptr i64 %t6329 to ptr
  %t6331 = load i64, ptr %t6330
  %t6332 = inttoptr i64 %t6331 to ptr
  %t6333 = call fastcc i64%t6332(i64 %t6328, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6334 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6334)
  %t6335 = and i64 %t6334, -8
  %t6336 = inttoptr i64 %t6335 to ptr
  %t6337 = load i64, ptr %t6336
  %t6338 = inttoptr i64 %t6337 to ptr
  %t6339 = call fastcc i64%t6338(i64 %t6334, i64 2, i64 2, i64 %t6327, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6340 = call i64 @rt_intern(ptr @.str.sym.43)
  %t6341 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6341)
  %t6342 = and i64 %t6341, -8
  %t6343 = inttoptr i64 %t6342 to ptr
  %t6344 = load i64, ptr %t6343
  %t6345 = inttoptr i64 %t6344 to ptr
  %t6346 = call fastcc i64%t6345(i64 %t6341, i64 4, i64 %t6340, i64 %t6333, i64 %t6339, i64 %t6327, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6347 = call i64 @rt_intern(ptr @.str.sym.43)
  %t6348 = or i64 %t6339, %t6333
  %t6349 = and i64 %t6348, 7
  %t6350 = icmp eq i64 %t6349, 0
  br i1 %t6350, label %fixfast1307, label %fixslow1308
fixfast1307:
  %t6351 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6339, i64 %t6333)
  %t6352 = extractvalue {i64, i1} %t6351, 0
  %t6353 = extractvalue {i64, i1} %t6351, 1
  br i1 %t6353, label %fixslow1308, label %fixmerge1309
fixslow1308:
  %t6354 = call i64 @rt_sub(i64 %t6339, i64 %t6333)
  br label %fixmerge1309
fixmerge1309:
  %t6355 = phi i64 [ %t6352, %fixfast1307 ], [ %t6354, %fixslow1308 ]
  %t6356 = or i64 %a1, %t6355
  %t6357 = and i64 %t6356, 7
  %t6358 = icmp eq i64 %t6357, 0
  br i1 %t6358, label %fixfast1310, label %fixslow1311
fixfast1310:
  %t6359 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6355)
  %t6360 = extractvalue {i64, i1} %t6359, 0
  %t6361 = extractvalue {i64, i1} %t6359, 1
  br i1 %t6361, label %fixslow1311, label %fixmerge1312
fixslow1311:
  %t6362 = call i64 @rt_add(i64 %a1, i64 %t6355)
  br label %fixmerge1312
fixmerge1312:
  %t6363 = phi i64 [ %t6360, %fixfast1310 ], [ %t6362, %fixslow1311 ]
  %t6364 = call i64 @rt_string_length(i64 %a0)
  %t6365 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6365)
  %t6366 = and i64 %t6365, -8
  %t6367 = inttoptr i64 %t6366 to ptr
  %t6368 = load i64, ptr %t6367
  %t6369 = inttoptr i64 %t6368 to ptr
  %t6370 = call fastcc i64%t6369(i64 %t6365, i64 4, i64 %t6347, i64 %a1, i64 %t6363, i64 %t6364, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6371 = or i64 %t6333, %a1
  %t6372 = and i64 %t6371, 7
  %t6373 = icmp eq i64 %t6372, 0
  br i1 %t6373, label %fixfast1313, label %fixslow1314
fixfast1313:
  %t6374 = icmp slt i64 %t6333, %a1
  %t6375 = select i1 %t6374, i64 257, i64 1
  br label %fixmerge1315
fixslow1314:
  %t6376 = call i64 @rt_lt(i64 %t6333, i64 %a1)
  br label %fixmerge1315
fixmerge1315:
  %t6377 = phi i64 [ %t6375, %fixfast1313 ], [ %t6376, %fixslow1314 ]
  %t6378 = icmp ne i64 %t6377, 1
  br i1 %t6378, label %then1316, label %else1317
then1316:
  %t6379 = call ptr @rt_alloc_words(i64 6)
  %t6380 = ptrtoint ptr %t6379 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1125" to i64), ptr %t6379
  %t6381 = or i64 %t6380, 4
  %t6382 = getelementptr i64, ptr %t6379, i64 1
  store i64 %a0, ptr %t6382
  %t6383 = getelementptr i64, ptr %t6379, i64 2
  store i64 %a1, ptr %t6383
  %t6384 = getelementptr i64, ptr %t6379, i64 3
  store i64 %a2, ptr %t6384
  %t6385 = getelementptr i64, ptr %t6379, i64 4
  store i64 %t6333, ptr %t6385
  %t6386 = getelementptr i64, ptr %t6379, i64 5
  store i64 %t6381, ptr %t6386
  %t6387 = or i64 %t6339, %t6333
  %t6388 = and i64 %t6387, 7
  %t6389 = icmp eq i64 %t6388, 0
  br i1 %t6389, label %fixfast1318, label %fixslow1319
fixfast1318:
  %t6390 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6339, i64 %t6333)
  %t6391 = extractvalue {i64, i1} %t6390, 0
  %t6392 = extractvalue {i64, i1} %t6390, 1
  br i1 %t6392, label %fixslow1319, label %fixmerge1320
fixslow1319:
  %t6393 = call i64 @rt_sub(i64 %t6339, i64 %t6333)
  br label %fixmerge1320
fixmerge1320:
  %t6394 = phi i64 [ %t6391, %fixfast1318 ], [ %t6393, %fixslow1319 ]
  %t6395 = or i64 %t6394, 8
  %t6396 = and i64 %t6395, 7
  %t6397 = icmp eq i64 %t6396, 0
  br i1 %t6397, label %fixfast1321, label %fixslow1322
fixfast1321:
  %t6398 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6394, i64 8)
  %t6399 = extractvalue {i64, i1} %t6398, 0
  %t6400 = extractvalue {i64, i1} %t6398, 1
  br i1 %t6400, label %fixslow1322, label %fixmerge1323
fixslow1322:
  %t6401 = call i64 @rt_sub(i64 %t6394, i64 8)
  br label %fixmerge1323
fixmerge1323:
  %t6402 = phi i64 [ %t6399, %fixfast1321 ], [ %t6401, %fixslow1322 ]
  %t6403 = musttail call fastcc i64 @"scheme.base:code_1125"(i64 %t6381, i64 1, i64 %t6402, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6403
else1317:
  %t6404 = call ptr @rt_alloc_words(i64 7)
  %t6405 = ptrtoint ptr %t6404 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1127" to i64), ptr %t6404
  %t6406 = or i64 %t6405, 4
  %t6407 = getelementptr i64, ptr %t6404, i64 1
  store i64 %t6339, ptr %t6407
  %t6408 = getelementptr i64, ptr %t6404, i64 2
  store i64 %t6333, ptr %t6408
  %t6409 = getelementptr i64, ptr %t6404, i64 3
  store i64 %a0, ptr %t6409
  %t6410 = getelementptr i64, ptr %t6404, i64 4
  store i64 %a1, ptr %t6410
  %t6411 = getelementptr i64, ptr %t6404, i64 5
  store i64 %a2, ptr %t6411
  %t6412 = getelementptr i64, ptr %t6404, i64 6
  store i64 %t6406, ptr %t6412
  %t6413 = musttail call fastcc i64 @"scheme.base:code_1127"(i64 %t6406, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6413
}

define fastcc i64 @"scheme.base:code_1140"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6418 = icmp eq i64 %argc, 1
  br i1 %t6418, label %argok1325, label %arityerr1324
arityerr1324:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1325:
  %t6419 = and i64 %self, -8
  %t6420 = inttoptr i64 %t6419 to ptr
  %t6421 = getelementptr i64, ptr %t6420, i64 1
  %t6422 = load i64, ptr %t6421
  %t6423 = or i64 %a0, %t6422
  %t6424 = and i64 %t6423, 7
  %t6425 = icmp eq i64 %t6424, 0
  br i1 %t6425, label %fixfast1326, label %fixslow1327
fixfast1326:
  %t6426 = icmp eq i64 %a0, %t6422
  %t6427 = select i1 %t6426, i64 257, i64 1
  br label %fixmerge1328
fixslow1327:
  %t6428 = call i64 @rt_num_eq(i64 %a0, i64 %t6422)
  br label %fixmerge1328
fixmerge1328:
  %t6429 = phi i64 [ %t6427, %fixfast1326 ], [ %t6428, %fixslow1327 ]
  %t6430 = icmp ne i64 %t6429, 1
  br i1 %t6430, label %then1329, label %else1330
then1329:
  %t6431 = and i64 %self, -8
  %t6432 = inttoptr i64 %t6431 to ptr
  %t6433 = getelementptr i64, ptr %t6432, i64 2
  %t6434 = load i64, ptr %t6433
  ret i64 %t6434
else1330:
  %t6435 = and i64 %self, -8
  %t6436 = inttoptr i64 %t6435 to ptr
  %t6437 = getelementptr i64, ptr %t6436, i64 2
  %t6438 = load i64, ptr %t6437
  %t6439 = and i64 %self, -8
  %t6440 = inttoptr i64 %t6439 to ptr
  %t6441 = getelementptr i64, ptr %t6440, i64 3
  %t6442 = load i64, ptr %t6441
  %t6443 = or i64 %a0, %t6442
  %t6444 = and i64 %t6443, 7
  %t6445 = icmp eq i64 %t6444, 0
  br i1 %t6445, label %fixfast1331, label %fixslow1332
fixfast1331:
  %t6446 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t6442)
  %t6447 = extractvalue {i64, i1} %t6446, 0
  %t6448 = extractvalue {i64, i1} %t6446, 1
  br i1 %t6448, label %fixslow1332, label %fixmerge1333
fixslow1332:
  %t6449 = call i64 @rt_sub(i64 %a0, i64 %t6442)
  br label %fixmerge1333
fixmerge1333:
  %t6450 = phi i64 [ %t6447, %fixfast1331 ], [ %t6449, %fixslow1332 ]
  %t6451 = and i64 %self, -8
  %t6452 = inttoptr i64 %t6451 to ptr
  %t6453 = getelementptr i64, ptr %t6452, i64 4
  %t6454 = load i64, ptr %t6453
  %t6455 = call i64 @rt_bytevector_u8_ref(i64 %t6454, i64 %a0)
  %t6456 = call i64 @rt_bytevector_u8_set(i64 %t6438, i64 %t6450, i64 %t6455)
  %t6457 = or i64 %a0, 8
  %t6458 = and i64 %t6457, 7
  %t6459 = icmp eq i64 %t6458, 0
  br i1 %t6459, label %fixfast1334, label %fixslow1335
fixfast1334:
  %t6460 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6461 = extractvalue {i64, i1} %t6460, 0
  %t6462 = extractvalue {i64, i1} %t6460, 1
  br i1 %t6462, label %fixslow1335, label %fixmerge1336
fixslow1335:
  %t6463 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1336
fixmerge1336:
  %t6464 = phi i64 [ %t6461, %fixfast1334 ], [ %t6463, %fixslow1335 ]
  %t6465 = musttail call fastcc i64 @"scheme.base:code_1140"(i64 %self, i64 1, i64 %t6464, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6465
}

define fastcc i64 @"scheme.base:code:bytevector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6466 = icmp sge i64 %argc, 1
  br i1 %t6466, label %argok1338, label %arityerr1337
arityerr1337:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1338:
  %t6467 = call ptr @rt_alloc_words(i64 8)
  %t6468 = getelementptr i64, ptr %t6467, i64 0
  store i64 %a0, ptr %t6468
  %t6469 = getelementptr i64, ptr %t6467, i64 1
  store i64 %a1, ptr %t6469
  %t6470 = getelementptr i64, ptr %t6467, i64 2
  store i64 %a2, ptr %t6470
  %t6471 = getelementptr i64, ptr %t6467, i64 3
  store i64 %a3, ptr %t6471
  %t6472 = getelementptr i64, ptr %t6467, i64 4
  store i64 %a4, ptr %t6472
  %t6473 = getelementptr i64, ptr %t6467, i64 5
  store i64 %a5, ptr %t6473
  %t6474 = getelementptr i64, ptr %t6467, i64 6
  store i64 %a6, ptr %t6474
  %t6475 = getelementptr i64, ptr %t6467, i64 7
  store i64 %a7, ptr %t6475
  %t6476 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t6467, ptr %overflow)
  %t6477 = call i64 @rt_bytevector_length(i64 %a0)
  %t6478 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6478)
  %t6479 = and i64 %t6478, -8
  %t6480 = inttoptr i64 %t6479 to ptr
  %t6481 = load i64, ptr %t6480
  %t6482 = inttoptr i64 %t6481 to ptr
  %t6483 = call fastcc i64%t6482(i64 %t6478, i64 1, i64 %t6476, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6484 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6484)
  %t6485 = and i64 %t6484, -8
  %t6486 = inttoptr i64 %t6485 to ptr
  %t6487 = load i64, ptr %t6486
  %t6488 = inttoptr i64 %t6487 to ptr
  %t6489 = call fastcc i64%t6488(i64 %t6484, i64 2, i64 %t6476, i64 %t6477, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6490 = call i64 @rt_intern(ptr @.str.sym.44)
  %t6491 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6491)
  %t6492 = and i64 %t6491, -8
  %t6493 = inttoptr i64 %t6492 to ptr
  %t6494 = load i64, ptr %t6493
  %t6495 = inttoptr i64 %t6494 to ptr
  %t6496 = call fastcc i64%t6495(i64 %t6491, i64 4, i64 %t6490, i64 %t6483, i64 %t6489, i64 %t6477, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6497 = or i64 %t6489, %t6483
  %t6498 = and i64 %t6497, 7
  %t6499 = icmp eq i64 %t6498, 0
  br i1 %t6499, label %fixfast1339, label %fixslow1340
fixfast1339:
  %t6500 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6489, i64 %t6483)
  %t6501 = extractvalue {i64, i1} %t6500, 0
  %t6502 = extractvalue {i64, i1} %t6500, 1
  br i1 %t6502, label %fixslow1340, label %fixmerge1341
fixslow1340:
  %t6503 = call i64 @rt_sub(i64 %t6489, i64 %t6483)
  br label %fixmerge1341
fixmerge1341:
  %t6504 = phi i64 [ %t6501, %fixfast1339 ], [ %t6503, %fixslow1340 ]
  %t6505 = call i64 @rt_make_bytevector(i64 %t6504, i64 0)
  %t6506 = call ptr @rt_alloc_words(i64 6)
  %t6507 = ptrtoint ptr %t6506 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1140" to i64), ptr %t6506
  %t6508 = or i64 %t6507, 4
  %t6509 = getelementptr i64, ptr %t6506, i64 1
  store i64 %t6489, ptr %t6509
  %t6510 = getelementptr i64, ptr %t6506, i64 2
  store i64 %t6505, ptr %t6510
  %t6511 = getelementptr i64, ptr %t6506, i64 3
  store i64 %t6483, ptr %t6511
  %t6512 = getelementptr i64, ptr %t6506, i64 4
  store i64 %a0, ptr %t6512
  %t6513 = getelementptr i64, ptr %t6506, i64 5
  store i64 %t6508, ptr %t6513
  %t6514 = musttail call fastcc i64 @"scheme.base:code_1140"(i64 %t6508, i64 1, i64 %t6483, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6514
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-copy"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6515 = call i64 @rt_bytevector_length(i64 %a0)
  %t6516 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6516)
  %t6517 = and i64 %t6516, -8
  %t6518 = inttoptr i64 %t6517 to ptr
  %t6519 = load i64, ptr %t6518
  %t6520 = inttoptr i64 %t6519 to ptr
  %t6521 = call fastcc i64%t6520(i64 %t6516, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6522 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6522)
  %t6523 = and i64 %t6522, -8
  %t6524 = inttoptr i64 %t6523 to ptr
  %t6525 = load i64, ptr %t6524
  %t6526 = inttoptr i64 %t6525 to ptr
  %t6527 = call fastcc i64%t6526(i64 %t6522, i64 2, i64 2, i64 %t6515, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6528 = call i64 @rt_intern(ptr @.str.sym.44)
  %t6529 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6529)
  %t6530 = and i64 %t6529, -8
  %t6531 = inttoptr i64 %t6530 to ptr
  %t6532 = load i64, ptr %t6531
  %t6533 = inttoptr i64 %t6532 to ptr
  %t6534 = call fastcc i64%t6533(i64 %t6529, i64 4, i64 %t6528, i64 %t6521, i64 %t6527, i64 %t6515, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6535 = or i64 %t6527, %t6521
  %t6536 = and i64 %t6535, 7
  %t6537 = icmp eq i64 %t6536, 0
  br i1 %t6537, label %fixfast1342, label %fixslow1343
fixfast1342:
  %t6538 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6527, i64 %t6521)
  %t6539 = extractvalue {i64, i1} %t6538, 0
  %t6540 = extractvalue {i64, i1} %t6538, 1
  br i1 %t6540, label %fixslow1343, label %fixmerge1344
fixslow1343:
  %t6541 = call i64 @rt_sub(i64 %t6527, i64 %t6521)
  br label %fixmerge1344
fixmerge1344:
  %t6542 = phi i64 [ %t6539, %fixfast1342 ], [ %t6541, %fixslow1343 ]
  %t6543 = call i64 @rt_make_bytevector(i64 %t6542, i64 0)
  %t6544 = call ptr @rt_alloc_words(i64 6)
  %t6545 = ptrtoint ptr %t6544 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1140" to i64), ptr %t6544
  %t6546 = or i64 %t6545, 4
  %t6547 = getelementptr i64, ptr %t6544, i64 1
  store i64 %t6527, ptr %t6547
  %t6548 = getelementptr i64, ptr %t6544, i64 2
  store i64 %t6543, ptr %t6548
  %t6549 = getelementptr i64, ptr %t6544, i64 3
  store i64 %t6521, ptr %t6549
  %t6550 = getelementptr i64, ptr %t6544, i64 4
  store i64 %a0, ptr %t6550
  %t6551 = getelementptr i64, ptr %t6544, i64 5
  store i64 %t6546, ptr %t6551
  %t6552 = musttail call fastcc i64 @"scheme.base:code_1140"(i64 %t6546, i64 1, i64 %t6521, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6552
}

define fastcc i64 @"scheme.base:code_1160"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6557 = icmp eq i64 %argc, 1
  br i1 %t6557, label %argok1346, label %arityerr1345
arityerr1345:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1346:
  %t6558 = or i64 %a0, 0
  %t6559 = and i64 %t6558, 7
  %t6560 = icmp eq i64 %t6559, 0
  br i1 %t6560, label %fixfast1347, label %fixslow1348
fixfast1347:
  %t6561 = icmp slt i64 %a0, 0
  %t6562 = select i1 %t6561, i64 257, i64 1
  br label %fixmerge1349
fixslow1348:
  %t6563 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1349
fixmerge1349:
  %t6564 = phi i64 [ %t6562, %fixfast1347 ], [ %t6563, %fixslow1348 ]
  %t6565 = icmp ne i64 %t6564, 1
  br i1 %t6565, label %then1350, label %else1351
then1350:
  %t6566 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t6566)
  %t6567 = and i64 %t6566, -8
  %t6568 = inttoptr i64 %t6567 to ptr
  %t6569 = load i64, ptr %t6568
  %t6570 = inttoptr i64 %t6569 to ptr
  %t6571 = musttail call fastcc i64 %t6570(i64 %t6566, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6571
else1351:
  %t6572 = and i64 %self, -8
  %t6573 = inttoptr i64 %t6572 to ptr
  %t6574 = getelementptr i64, ptr %t6573, i64 1
  %t6575 = load i64, ptr %t6574
  %t6576 = and i64 %self, -8
  %t6577 = inttoptr i64 %t6576 to ptr
  %t6578 = getelementptr i64, ptr %t6577, i64 2
  %t6579 = load i64, ptr %t6578
  %t6580 = or i64 %t6579, %a0
  %t6581 = and i64 %t6580, 7
  %t6582 = icmp eq i64 %t6581, 0
  br i1 %t6582, label %fixfast1352, label %fixslow1353
fixfast1352:
  %t6583 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6579, i64 %a0)
  %t6584 = extractvalue {i64, i1} %t6583, 0
  %t6585 = extractvalue {i64, i1} %t6583, 1
  br i1 %t6585, label %fixslow1353, label %fixmerge1354
fixslow1353:
  %t6586 = call i64 @rt_add(i64 %t6579, i64 %a0)
  br label %fixmerge1354
fixmerge1354:
  %t6587 = phi i64 [ %t6584, %fixfast1352 ], [ %t6586, %fixslow1353 ]
  %t6588 = and i64 %self, -8
  %t6589 = inttoptr i64 %t6588 to ptr
  %t6590 = getelementptr i64, ptr %t6589, i64 3
  %t6591 = load i64, ptr %t6590
  %t6592 = and i64 %self, -8
  %t6593 = inttoptr i64 %t6592 to ptr
  %t6594 = getelementptr i64, ptr %t6593, i64 4
  %t6595 = load i64, ptr %t6594
  %t6596 = or i64 %t6595, %a0
  %t6597 = and i64 %t6596, 7
  %t6598 = icmp eq i64 %t6597, 0
  br i1 %t6598, label %fixfast1355, label %fixslow1356
fixfast1355:
  %t6599 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6595, i64 %a0)
  %t6600 = extractvalue {i64, i1} %t6599, 0
  %t6601 = extractvalue {i64, i1} %t6599, 1
  br i1 %t6601, label %fixslow1356, label %fixmerge1357
fixslow1356:
  %t6602 = call i64 @rt_add(i64 %t6595, i64 %a0)
  br label %fixmerge1357
fixmerge1357:
  %t6603 = phi i64 [ %t6600, %fixfast1355 ], [ %t6602, %fixslow1356 ]
  %t6604 = call i64 @rt_bytevector_u8_ref(i64 %t6591, i64 %t6603)
  %t6605 = call i64 @rt_bytevector_u8_set(i64 %t6575, i64 %t6587, i64 %t6604)
  %t6606 = or i64 %a0, 8
  %t6607 = and i64 %t6606, 7
  %t6608 = icmp eq i64 %t6607, 0
  br i1 %t6608, label %fixfast1358, label %fixslow1359
fixfast1358:
  %t6609 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 8)
  %t6610 = extractvalue {i64, i1} %t6609, 0
  %t6611 = extractvalue {i64, i1} %t6609, 1
  br i1 %t6611, label %fixslow1359, label %fixmerge1360
fixslow1359:
  %t6612 = call i64 @rt_sub(i64 %a0, i64 8)
  br label %fixmerge1360
fixmerge1360:
  %t6613 = phi i64 [ %t6610, %fixfast1358 ], [ %t6612, %fixslow1359 ]
  %t6614 = musttail call fastcc i64 @"scheme.base:code_1160"(i64 %self, i64 1, i64 %t6613, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6614
}

define fastcc i64 @"scheme.base:code_1162"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6615 = icmp eq i64 %argc, 1
  br i1 %t6615, label %argok1362, label %arityerr1361
arityerr1361:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1362:
  %t6616 = and i64 %self, -8
  %t6617 = inttoptr i64 %t6616 to ptr
  %t6618 = getelementptr i64, ptr %t6617, i64 1
  %t6619 = load i64, ptr %t6618
  %t6620 = and i64 %self, -8
  %t6621 = inttoptr i64 %t6620 to ptr
  %t6622 = getelementptr i64, ptr %t6621, i64 2
  %t6623 = load i64, ptr %t6622
  %t6624 = or i64 %t6619, %t6623
  %t6625 = and i64 %t6624, 7
  %t6626 = icmp eq i64 %t6625, 0
  br i1 %t6626, label %fixfast1363, label %fixslow1364
fixfast1363:
  %t6627 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6619, i64 %t6623)
  %t6628 = extractvalue {i64, i1} %t6627, 0
  %t6629 = extractvalue {i64, i1} %t6627, 1
  br i1 %t6629, label %fixslow1364, label %fixmerge1365
fixslow1364:
  %t6630 = call i64 @rt_sub(i64 %t6619, i64 %t6623)
  br label %fixmerge1365
fixmerge1365:
  %t6631 = phi i64 [ %t6628, %fixfast1363 ], [ %t6630, %fixslow1364 ]
  %t6632 = or i64 %a0, %t6631
  %t6633 = and i64 %t6632, 7
  %t6634 = icmp eq i64 %t6633, 0
  br i1 %t6634, label %fixfast1366, label %fixslow1367
fixfast1366:
  %t6635 = icmp eq i64 %a0, %t6631
  %t6636 = select i1 %t6635, i64 257, i64 1
  br label %fixmerge1368
fixslow1367:
  %t6637 = call i64 @rt_num_eq(i64 %a0, i64 %t6631)
  br label %fixmerge1368
fixmerge1368:
  %t6638 = phi i64 [ %t6636, %fixfast1366 ], [ %t6637, %fixslow1367 ]
  %t6639 = icmp ne i64 %t6638, 1
  br i1 %t6639, label %then1369, label %else1370
then1369:
  %t6640 = load i64, ptr @"scheme.base:void"
  call void @rt_check_callable(i64 %t6640)
  %t6641 = and i64 %t6640, -8
  %t6642 = inttoptr i64 %t6641 to ptr
  %t6643 = load i64, ptr %t6642
  %t6644 = inttoptr i64 %t6643 to ptr
  %t6645 = musttail call fastcc i64 %t6644(i64 %t6640, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6645
else1370:
  %t6646 = and i64 %self, -8
  %t6647 = inttoptr i64 %t6646 to ptr
  %t6648 = getelementptr i64, ptr %t6647, i64 3
  %t6649 = load i64, ptr %t6648
  %t6650 = and i64 %self, -8
  %t6651 = inttoptr i64 %t6650 to ptr
  %t6652 = getelementptr i64, ptr %t6651, i64 4
  %t6653 = load i64, ptr %t6652
  %t6654 = or i64 %t6653, %a0
  %t6655 = and i64 %t6654, 7
  %t6656 = icmp eq i64 %t6655, 0
  br i1 %t6656, label %fixfast1371, label %fixslow1372
fixfast1371:
  %t6657 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6653, i64 %a0)
  %t6658 = extractvalue {i64, i1} %t6657, 0
  %t6659 = extractvalue {i64, i1} %t6657, 1
  br i1 %t6659, label %fixslow1372, label %fixmerge1373
fixslow1372:
  %t6660 = call i64 @rt_add(i64 %t6653, i64 %a0)
  br label %fixmerge1373
fixmerge1373:
  %t6661 = phi i64 [ %t6658, %fixfast1371 ], [ %t6660, %fixslow1372 ]
  %t6662 = and i64 %self, -8
  %t6663 = inttoptr i64 %t6662 to ptr
  %t6664 = getelementptr i64, ptr %t6663, i64 5
  %t6665 = load i64, ptr %t6664
  %t6666 = and i64 %self, -8
  %t6667 = inttoptr i64 %t6666 to ptr
  %t6668 = getelementptr i64, ptr %t6667, i64 2
  %t6669 = load i64, ptr %t6668
  %t6670 = or i64 %t6669, %a0
  %t6671 = and i64 %t6670, 7
  %t6672 = icmp eq i64 %t6671, 0
  br i1 %t6672, label %fixfast1374, label %fixslow1375
fixfast1374:
  %t6673 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6669, i64 %a0)
  %t6674 = extractvalue {i64, i1} %t6673, 0
  %t6675 = extractvalue {i64, i1} %t6673, 1
  br i1 %t6675, label %fixslow1375, label %fixmerge1376
fixslow1375:
  %t6676 = call i64 @rt_add(i64 %t6669, i64 %a0)
  br label %fixmerge1376
fixmerge1376:
  %t6677 = phi i64 [ %t6674, %fixfast1374 ], [ %t6676, %fixslow1375 ]
  %t6678 = call i64 @rt_bytevector_u8_ref(i64 %t6665, i64 %t6677)
  %t6679 = call i64 @rt_bytevector_u8_set(i64 %t6649, i64 %t6661, i64 %t6678)
  %t6680 = or i64 %a0, 8
  %t6681 = and i64 %t6680, 7
  %t6682 = icmp eq i64 %t6681, 0
  br i1 %t6682, label %fixfast1377, label %fixslow1378
fixfast1377:
  %t6683 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6684 = extractvalue {i64, i1} %t6683, 0
  %t6685 = extractvalue {i64, i1} %t6683, 1
  br i1 %t6685, label %fixslow1378, label %fixmerge1379
fixslow1378:
  %t6686 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1379
fixmerge1379:
  %t6687 = phi i64 [ %t6684, %fixfast1377 ], [ %t6686, %fixslow1378 ]
  %t6688 = musttail call fastcc i64 @"scheme.base:code_1162"(i64 %self, i64 1, i64 %t6687, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6688
}

define fastcc i64 @"scheme.base:code:bytevector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6689 = icmp sge i64 %argc, 3
  br i1 %t6689, label %argok1381, label %arityerr1380
arityerr1380:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1381:
  %t6690 = call ptr @rt_alloc_words(i64 8)
  %t6691 = getelementptr i64, ptr %t6690, i64 0
  store i64 %a0, ptr %t6691
  %t6692 = getelementptr i64, ptr %t6690, i64 1
  store i64 %a1, ptr %t6692
  %t6693 = getelementptr i64, ptr %t6690, i64 2
  store i64 %a2, ptr %t6693
  %t6694 = getelementptr i64, ptr %t6690, i64 3
  store i64 %a3, ptr %t6694
  %t6695 = getelementptr i64, ptr %t6690, i64 4
  store i64 %a4, ptr %t6695
  %t6696 = getelementptr i64, ptr %t6690, i64 5
  store i64 %a5, ptr %t6696
  %t6697 = getelementptr i64, ptr %t6690, i64 6
  store i64 %a6, ptr %t6697
  %t6698 = getelementptr i64, ptr %t6690, i64 7
  store i64 %a7, ptr %t6698
  %t6699 = call i64 @rt_build_rest(i64 %argc, i64 3, i64 8, ptr %t6690, ptr %overflow)
  %t6700 = call i64 @rt_bytevector_length(i64 %a2)
  %t6701 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6701)
  %t6702 = and i64 %t6701, -8
  %t6703 = inttoptr i64 %t6702 to ptr
  %t6704 = load i64, ptr %t6703
  %t6705 = inttoptr i64 %t6704 to ptr
  %t6706 = call fastcc i64%t6705(i64 %t6701, i64 1, i64 %t6699, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6707 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6707)
  %t6708 = and i64 %t6707, -8
  %t6709 = inttoptr i64 %t6708 to ptr
  %t6710 = load i64, ptr %t6709
  %t6711 = inttoptr i64 %t6710 to ptr
  %t6712 = call fastcc i64%t6711(i64 %t6707, i64 2, i64 %t6699, i64 %t6700, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6713 = call i64 @rt_intern(ptr @.str.sym.45)
  %t6714 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6714)
  %t6715 = and i64 %t6714, -8
  %t6716 = inttoptr i64 %t6715 to ptr
  %t6717 = load i64, ptr %t6716
  %t6718 = inttoptr i64 %t6717 to ptr
  %t6719 = call fastcc i64%t6718(i64 %t6714, i64 4, i64 %t6713, i64 %t6706, i64 %t6712, i64 %t6700, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6720 = call i64 @rt_intern(ptr @.str.sym.45)
  %t6721 = or i64 %t6712, %t6706
  %t6722 = and i64 %t6721, 7
  %t6723 = icmp eq i64 %t6722, 0
  br i1 %t6723, label %fixfast1382, label %fixslow1383
fixfast1382:
  %t6724 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6712, i64 %t6706)
  %t6725 = extractvalue {i64, i1} %t6724, 0
  %t6726 = extractvalue {i64, i1} %t6724, 1
  br i1 %t6726, label %fixslow1383, label %fixmerge1384
fixslow1383:
  %t6727 = call i64 @rt_sub(i64 %t6712, i64 %t6706)
  br label %fixmerge1384
fixmerge1384:
  %t6728 = phi i64 [ %t6725, %fixfast1382 ], [ %t6727, %fixslow1383 ]
  %t6729 = or i64 %a1, %t6728
  %t6730 = and i64 %t6729, 7
  %t6731 = icmp eq i64 %t6730, 0
  br i1 %t6731, label %fixfast1385, label %fixslow1386
fixfast1385:
  %t6732 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6728)
  %t6733 = extractvalue {i64, i1} %t6732, 0
  %t6734 = extractvalue {i64, i1} %t6732, 1
  br i1 %t6734, label %fixslow1386, label %fixmerge1387
fixslow1386:
  %t6735 = call i64 @rt_add(i64 %a1, i64 %t6728)
  br label %fixmerge1387
fixmerge1387:
  %t6736 = phi i64 [ %t6733, %fixfast1385 ], [ %t6735, %fixslow1386 ]
  %t6737 = call i64 @rt_bytevector_length(i64 %a0)
  %t6738 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6738)
  %t6739 = and i64 %t6738, -8
  %t6740 = inttoptr i64 %t6739 to ptr
  %t6741 = load i64, ptr %t6740
  %t6742 = inttoptr i64 %t6741 to ptr
  %t6743 = call fastcc i64%t6742(i64 %t6738, i64 4, i64 %t6720, i64 %a1, i64 %t6736, i64 %t6737, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6744 = or i64 %t6706, %a1
  %t6745 = and i64 %t6744, 7
  %t6746 = icmp eq i64 %t6745, 0
  br i1 %t6746, label %fixfast1388, label %fixslow1389
fixfast1388:
  %t6747 = icmp slt i64 %t6706, %a1
  %t6748 = select i1 %t6747, i64 257, i64 1
  br label %fixmerge1390
fixslow1389:
  %t6749 = call i64 @rt_lt(i64 %t6706, i64 %a1)
  br label %fixmerge1390
fixmerge1390:
  %t6750 = phi i64 [ %t6748, %fixfast1388 ], [ %t6749, %fixslow1389 ]
  %t6751 = icmp ne i64 %t6750, 1
  br i1 %t6751, label %then1391, label %else1392
then1391:
  %t6752 = call ptr @rt_alloc_words(i64 6)
  %t6753 = ptrtoint ptr %t6752 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1160" to i64), ptr %t6752
  %t6754 = or i64 %t6753, 4
  %t6755 = getelementptr i64, ptr %t6752, i64 1
  store i64 %a0, ptr %t6755
  %t6756 = getelementptr i64, ptr %t6752, i64 2
  store i64 %a1, ptr %t6756
  %t6757 = getelementptr i64, ptr %t6752, i64 3
  store i64 %a2, ptr %t6757
  %t6758 = getelementptr i64, ptr %t6752, i64 4
  store i64 %t6706, ptr %t6758
  %t6759 = getelementptr i64, ptr %t6752, i64 5
  store i64 %t6754, ptr %t6759
  %t6760 = or i64 %t6712, %t6706
  %t6761 = and i64 %t6760, 7
  %t6762 = icmp eq i64 %t6761, 0
  br i1 %t6762, label %fixfast1393, label %fixslow1394
fixfast1393:
  %t6763 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6712, i64 %t6706)
  %t6764 = extractvalue {i64, i1} %t6763, 0
  %t6765 = extractvalue {i64, i1} %t6763, 1
  br i1 %t6765, label %fixslow1394, label %fixmerge1395
fixslow1394:
  %t6766 = call i64 @rt_sub(i64 %t6712, i64 %t6706)
  br label %fixmerge1395
fixmerge1395:
  %t6767 = phi i64 [ %t6764, %fixfast1393 ], [ %t6766, %fixslow1394 ]
  %t6768 = or i64 %t6767, 8
  %t6769 = and i64 %t6768, 7
  %t6770 = icmp eq i64 %t6769, 0
  br i1 %t6770, label %fixfast1396, label %fixslow1397
fixfast1396:
  %t6771 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6767, i64 8)
  %t6772 = extractvalue {i64, i1} %t6771, 0
  %t6773 = extractvalue {i64, i1} %t6771, 1
  br i1 %t6773, label %fixslow1397, label %fixmerge1398
fixslow1397:
  %t6774 = call i64 @rt_sub(i64 %t6767, i64 8)
  br label %fixmerge1398
fixmerge1398:
  %t6775 = phi i64 [ %t6772, %fixfast1396 ], [ %t6774, %fixslow1397 ]
  %t6776 = musttail call fastcc i64 @"scheme.base:code_1160"(i64 %t6754, i64 1, i64 %t6775, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6776
else1392:
  %t6777 = call ptr @rt_alloc_words(i64 7)
  %t6778 = ptrtoint ptr %t6777 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1162" to i64), ptr %t6777
  %t6779 = or i64 %t6778, 4
  %t6780 = getelementptr i64, ptr %t6777, i64 1
  store i64 %t6712, ptr %t6780
  %t6781 = getelementptr i64, ptr %t6777, i64 2
  store i64 %t6706, ptr %t6781
  %t6782 = getelementptr i64, ptr %t6777, i64 3
  store i64 %a0, ptr %t6782
  %t6783 = getelementptr i64, ptr %t6777, i64 4
  store i64 %a1, ptr %t6783
  %t6784 = getelementptr i64, ptr %t6777, i64 5
  store i64 %a2, ptr %t6784
  %t6785 = getelementptr i64, ptr %t6777, i64 6
  store i64 %t6779, ptr %t6785
  %t6786 = musttail call fastcc i64 @"scheme.base:code_1162"(i64 %t6779, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6786
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-copy!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6787 = call i64 @rt_bytevector_length(i64 %a2)
  %t6788 = load i64, ptr @"scheme.base:rng-start"
  call void @rt_check_callable(i64 %t6788)
  %t6789 = and i64 %t6788, -8
  %t6790 = inttoptr i64 %t6789 to ptr
  %t6791 = load i64, ptr %t6790
  %t6792 = inttoptr i64 %t6791 to ptr
  %t6793 = call fastcc i64%t6792(i64 %t6788, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6794 = load i64, ptr @"scheme.base:rng-end"
  call void @rt_check_callable(i64 %t6794)
  %t6795 = and i64 %t6794, -8
  %t6796 = inttoptr i64 %t6795 to ptr
  %t6797 = load i64, ptr %t6796
  %t6798 = inttoptr i64 %t6797 to ptr
  %t6799 = call fastcc i64%t6798(i64 %t6794, i64 2, i64 2, i64 %t6787, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6800 = call i64 @rt_intern(ptr @.str.sym.45)
  %t6801 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6801)
  %t6802 = and i64 %t6801, -8
  %t6803 = inttoptr i64 %t6802 to ptr
  %t6804 = load i64, ptr %t6803
  %t6805 = inttoptr i64 %t6804 to ptr
  %t6806 = call fastcc i64%t6805(i64 %t6801, i64 4, i64 %t6800, i64 %t6793, i64 %t6799, i64 %t6787, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6807 = call i64 @rt_intern(ptr @.str.sym.45)
  %t6808 = or i64 %t6799, %t6793
  %t6809 = and i64 %t6808, 7
  %t6810 = icmp eq i64 %t6809, 0
  br i1 %t6810, label %fixfast1399, label %fixslow1400
fixfast1399:
  %t6811 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6799, i64 %t6793)
  %t6812 = extractvalue {i64, i1} %t6811, 0
  %t6813 = extractvalue {i64, i1} %t6811, 1
  br i1 %t6813, label %fixslow1400, label %fixmerge1401
fixslow1400:
  %t6814 = call i64 @rt_sub(i64 %t6799, i64 %t6793)
  br label %fixmerge1401
fixmerge1401:
  %t6815 = phi i64 [ %t6812, %fixfast1399 ], [ %t6814, %fixslow1400 ]
  %t6816 = or i64 %a1, %t6815
  %t6817 = and i64 %t6816, 7
  %t6818 = icmp eq i64 %t6817, 0
  br i1 %t6818, label %fixfast1402, label %fixslow1403
fixfast1402:
  %t6819 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 %t6815)
  %t6820 = extractvalue {i64, i1} %t6819, 0
  %t6821 = extractvalue {i64, i1} %t6819, 1
  br i1 %t6821, label %fixslow1403, label %fixmerge1404
fixslow1403:
  %t6822 = call i64 @rt_add(i64 %a1, i64 %t6815)
  br label %fixmerge1404
fixmerge1404:
  %t6823 = phi i64 [ %t6820, %fixfast1402 ], [ %t6822, %fixslow1403 ]
  %t6824 = call i64 @rt_bytevector_length(i64 %a0)
  %t6825 = load i64, ptr @"scheme.base:rng-check"
  call void @rt_check_callable(i64 %t6825)
  %t6826 = and i64 %t6825, -8
  %t6827 = inttoptr i64 %t6826 to ptr
  %t6828 = load i64, ptr %t6827
  %t6829 = inttoptr i64 %t6828 to ptr
  %t6830 = call fastcc i64%t6829(i64 %t6825, i64 4, i64 %t6807, i64 %a1, i64 %t6823, i64 %t6824, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6831 = or i64 %t6793, %a1
  %t6832 = and i64 %t6831, 7
  %t6833 = icmp eq i64 %t6832, 0
  br i1 %t6833, label %fixfast1405, label %fixslow1406
fixfast1405:
  %t6834 = icmp slt i64 %t6793, %a1
  %t6835 = select i1 %t6834, i64 257, i64 1
  br label %fixmerge1407
fixslow1406:
  %t6836 = call i64 @rt_lt(i64 %t6793, i64 %a1)
  br label %fixmerge1407
fixmerge1407:
  %t6837 = phi i64 [ %t6835, %fixfast1405 ], [ %t6836, %fixslow1406 ]
  %t6838 = icmp ne i64 %t6837, 1
  br i1 %t6838, label %then1408, label %else1409
then1408:
  %t6839 = call ptr @rt_alloc_words(i64 6)
  %t6840 = ptrtoint ptr %t6839 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1160" to i64), ptr %t6839
  %t6841 = or i64 %t6840, 4
  %t6842 = getelementptr i64, ptr %t6839, i64 1
  store i64 %a0, ptr %t6842
  %t6843 = getelementptr i64, ptr %t6839, i64 2
  store i64 %a1, ptr %t6843
  %t6844 = getelementptr i64, ptr %t6839, i64 3
  store i64 %a2, ptr %t6844
  %t6845 = getelementptr i64, ptr %t6839, i64 4
  store i64 %t6793, ptr %t6845
  %t6846 = getelementptr i64, ptr %t6839, i64 5
  store i64 %t6841, ptr %t6846
  %t6847 = or i64 %t6799, %t6793
  %t6848 = and i64 %t6847, 7
  %t6849 = icmp eq i64 %t6848, 0
  br i1 %t6849, label %fixfast1410, label %fixslow1411
fixfast1410:
  %t6850 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6799, i64 %t6793)
  %t6851 = extractvalue {i64, i1} %t6850, 0
  %t6852 = extractvalue {i64, i1} %t6850, 1
  br i1 %t6852, label %fixslow1411, label %fixmerge1412
fixslow1411:
  %t6853 = call i64 @rt_sub(i64 %t6799, i64 %t6793)
  br label %fixmerge1412
fixmerge1412:
  %t6854 = phi i64 [ %t6851, %fixfast1410 ], [ %t6853, %fixslow1411 ]
  %t6855 = or i64 %t6854, 8
  %t6856 = and i64 %t6855, 7
  %t6857 = icmp eq i64 %t6856, 0
  br i1 %t6857, label %fixfast1413, label %fixslow1414
fixfast1413:
  %t6858 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t6854, i64 8)
  %t6859 = extractvalue {i64, i1} %t6858, 0
  %t6860 = extractvalue {i64, i1} %t6858, 1
  br i1 %t6860, label %fixslow1414, label %fixmerge1415
fixslow1414:
  %t6861 = call i64 @rt_sub(i64 %t6854, i64 8)
  br label %fixmerge1415
fixmerge1415:
  %t6862 = phi i64 [ %t6859, %fixfast1413 ], [ %t6861, %fixslow1414 ]
  %t6863 = musttail call fastcc i64 @"scheme.base:code_1160"(i64 %t6841, i64 1, i64 %t6862, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6863
else1409:
  %t6864 = call ptr @rt_alloc_words(i64 7)
  %t6865 = ptrtoint ptr %t6864 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1162" to i64), ptr %t6864
  %t6866 = or i64 %t6865, 4
  %t6867 = getelementptr i64, ptr %t6864, i64 1
  store i64 %t6799, ptr %t6867
  %t6868 = getelementptr i64, ptr %t6864, i64 2
  store i64 %t6793, ptr %t6868
  %t6869 = getelementptr i64, ptr %t6864, i64 3
  store i64 %a0, ptr %t6869
  %t6870 = getelementptr i64, ptr %t6864, i64 4
  store i64 %a1, ptr %t6870
  %t6871 = getelementptr i64, ptr %t6864, i64 5
  store i64 %a2, ptr %t6871
  %t6872 = getelementptr i64, ptr %t6864, i64 6
  store i64 %t6866, ptr %t6872
  %t6873 = musttail call fastcc i64 @"scheme.base:code_1162"(i64 %t6866, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6873
}

define fastcc i64 @"scheme.base:code_1178"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6878 = icmp eq i64 %argc, 1
  br i1 %t6878, label %argok1417, label %arityerr1416
arityerr1416:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1417:
  %t6879 = and i64 %self, -8
  %t6880 = inttoptr i64 %t6879 to ptr
  %t6881 = getelementptr i64, ptr %t6880, i64 1
  %t6882 = load i64, ptr %t6881
  %t6883 = or i64 %a0, %t6882
  %t6884 = and i64 %t6883, 7
  %t6885 = icmp eq i64 %t6884, 0
  br i1 %t6885, label %fixfast1418, label %fixslow1419
fixfast1418:
  %t6886 = icmp eq i64 %a0, %t6882
  %t6887 = select i1 %t6886, i64 257, i64 1
  br label %fixmerge1420
fixslow1419:
  %t6888 = call i64 @rt_num_eq(i64 %a0, i64 %t6882)
  br label %fixmerge1420
fixmerge1420:
  %t6889 = phi i64 [ %t6887, %fixfast1418 ], [ %t6888, %fixslow1419 ]
  %t6890 = icmp ne i64 %t6889, 1
  br i1 %t6890, label %then1421, label %else1422
then1421:
  %t6891 = and i64 %self, -8
  %t6892 = inttoptr i64 %t6891 to ptr
  %t6893 = getelementptr i64, ptr %t6892, i64 3
  %t6894 = load i64, ptr %t6893
  %t6895 = call i64 @rt_cdr(i64 %t6894)
  %t6896 = and i64 %self, -8
  %t6897 = inttoptr i64 %t6896 to ptr
  %t6898 = getelementptr i64, ptr %t6897, i64 4
  %t6899 = load i64, ptr %t6898
  %t6900 = and i64 %self, -8
  %t6901 = inttoptr i64 %t6900 to ptr
  %t6902 = getelementptr i64, ptr %t6901, i64 1
  %t6903 = load i64, ptr %t6902
  %t6904 = or i64 %t6899, %t6903
  %t6905 = and i64 %t6904, 7
  %t6906 = icmp eq i64 %t6905, 0
  br i1 %t6906, label %fixfast1423, label %fixslow1424
fixfast1423:
  %t6907 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6899, i64 %t6903)
  %t6908 = extractvalue {i64, i1} %t6907, 0
  %t6909 = extractvalue {i64, i1} %t6907, 1
  br i1 %t6909, label %fixslow1424, label %fixmerge1425
fixslow1424:
  %t6910 = call i64 @rt_add(i64 %t6899, i64 %t6903)
  br label %fixmerge1425
fixmerge1425:
  %t6911 = phi i64 [ %t6908, %fixfast1423 ], [ %t6910, %fixslow1424 ]
  %t6912 = and i64 %self, -8
  %t6913 = inttoptr i64 %t6912 to ptr
  %t6914 = getelementptr i64, ptr %t6913, i64 2
  %t6915 = load i64, ptr %t6914
  %t6916 = musttail call fastcc i64 @"scheme.base:code_1176"(i64 %t6915, i64 2, i64 %t6895, i64 %t6911, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6916
else1422:
  %t6917 = and i64 %self, -8
  %t6918 = inttoptr i64 %t6917 to ptr
  %t6919 = getelementptr i64, ptr %t6918, i64 5
  %t6920 = load i64, ptr %t6919
  %t6921 = and i64 %self, -8
  %t6922 = inttoptr i64 %t6921 to ptr
  %t6923 = getelementptr i64, ptr %t6922, i64 4
  %t6924 = load i64, ptr %t6923
  %t6925 = or i64 %t6924, %a0
  %t6926 = and i64 %t6925, 7
  %t6927 = icmp eq i64 %t6926, 0
  br i1 %t6927, label %fixfast1426, label %fixslow1427
fixfast1426:
  %t6928 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t6924, i64 %a0)
  %t6929 = extractvalue {i64, i1} %t6928, 0
  %t6930 = extractvalue {i64, i1} %t6928, 1
  br i1 %t6930, label %fixslow1427, label %fixmerge1428
fixslow1427:
  %t6931 = call i64 @rt_add(i64 %t6924, i64 %a0)
  br label %fixmerge1428
fixmerge1428:
  %t6932 = phi i64 [ %t6929, %fixfast1426 ], [ %t6931, %fixslow1427 ]
  %t6933 = and i64 %self, -8
  %t6934 = inttoptr i64 %t6933 to ptr
  %t6935 = getelementptr i64, ptr %t6934, i64 6
  %t6936 = load i64, ptr %t6935
  %t6937 = call i64 @rt_bytevector_u8_ref(i64 %t6936, i64 %a0)
  %t6938 = call i64 @rt_bytevector_u8_set(i64 %t6920, i64 %t6932, i64 %t6937)
  %t6939 = or i64 %a0, 8
  %t6940 = and i64 %t6939, 7
  %t6941 = icmp eq i64 %t6940, 0
  br i1 %t6941, label %fixfast1429, label %fixslow1430
fixfast1429:
  %t6942 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t6943 = extractvalue {i64, i1} %t6942, 0
  %t6944 = extractvalue {i64, i1} %t6942, 1
  br i1 %t6944, label %fixslow1430, label %fixmerge1431
fixslow1430:
  %t6945 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1431
fixmerge1431:
  %t6946 = phi i64 [ %t6943, %fixfast1429 ], [ %t6945, %fixslow1430 ]
  %t6947 = musttail call fastcc i64 @"scheme.base:code_1178"(i64 %self, i64 1, i64 %t6946, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6947
}

define fastcc i64 @"scheme.base:code_1176"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6948 = icmp eq i64 %argc, 2
  br i1 %t6948, label %argok1433, label %arityerr1432
arityerr1432:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1433:
  %t6949 = call i64 @rt_null_p(i64 %a0)
  %t6950 = icmp ne i64 %t6949, 1
  br i1 %t6950, label %then1434, label %else1435
then1434:
  %t6951 = and i64 %self, -8
  %t6952 = inttoptr i64 %t6951 to ptr
  %t6953 = getelementptr i64, ptr %t6952, i64 1
  %t6954 = load i64, ptr %t6953
  ret i64 %t6954
else1435:
  %t6955 = call i64 @rt_car(i64 %a0)
  %t6956 = call i64 @rt_bytevector_length(i64 %t6955)
  %t6957 = call ptr @rt_alloc_words(i64 8)
  %t6958 = ptrtoint ptr %t6957 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1178" to i64), ptr %t6957
  %t6959 = or i64 %t6958, 4
  %t6960 = getelementptr i64, ptr %t6957, i64 1
  store i64 %t6956, ptr %t6960
  %t6961 = and i64 %self, -8
  %t6962 = inttoptr i64 %t6961 to ptr
  %t6963 = getelementptr i64, ptr %t6962, i64 2
  %t6964 = load i64, ptr %t6963
  %t6965 = getelementptr i64, ptr %t6957, i64 2
  store i64 %t6964, ptr %t6965
  %t6966 = getelementptr i64, ptr %t6957, i64 3
  store i64 %a0, ptr %t6966
  %t6967 = getelementptr i64, ptr %t6957, i64 4
  store i64 %a1, ptr %t6967
  %t6968 = and i64 %self, -8
  %t6969 = inttoptr i64 %t6968 to ptr
  %t6970 = getelementptr i64, ptr %t6969, i64 1
  %t6971 = load i64, ptr %t6970
  %t6972 = getelementptr i64, ptr %t6957, i64 5
  store i64 %t6971, ptr %t6972
  %t6973 = getelementptr i64, ptr %t6957, i64 6
  store i64 %t6955, ptr %t6973
  %t6974 = getelementptr i64, ptr %t6957, i64 7
  store i64 %t6959, ptr %t6974
  %t6975 = musttail call fastcc i64 @"scheme.base:code_1178"(i64 %t6959, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6975
}

define fastcc i64 @"scheme.base:code:bytevector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t6976 = icmp sge i64 %argc, 0
  br i1 %t6976, label %argok1437, label %arityerr1436
arityerr1436:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1437:
  %t6977 = call ptr @rt_alloc_words(i64 8)
  %t6978 = getelementptr i64, ptr %t6977, i64 0
  store i64 %a0, ptr %t6978
  %t6979 = getelementptr i64, ptr %t6977, i64 1
  store i64 %a1, ptr %t6979
  %t6980 = getelementptr i64, ptr %t6977, i64 2
  store i64 %a2, ptr %t6980
  %t6981 = getelementptr i64, ptr %t6977, i64 3
  store i64 %a3, ptr %t6981
  %t6982 = getelementptr i64, ptr %t6977, i64 4
  store i64 %a4, ptr %t6982
  %t6983 = getelementptr i64, ptr %t6977, i64 5
  store i64 %a5, ptr %t6983
  %t6984 = getelementptr i64, ptr %t6977, i64 6
  store i64 %a6, ptr %t6984
  %t6985 = getelementptr i64, ptr %t6977, i64 7
  store i64 %a7, ptr %t6985
  %t6986 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t6977, ptr %overflow)
  %t6987 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t6987)
  %t6988 = and i64 %t6987, -8
  %t6989 = inttoptr i64 %t6988 to ptr
  %t6990 = load i64, ptr %t6989
  %t6991 = inttoptr i64 %t6990 to ptr
  %t6992 = call fastcc i64%t6991(i64 %t6987, i64 1, i64 %t6986, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t6993 = call i64 @rt_make_bytevector(i64 %t6992, i64 0)
  %t6994 = call ptr @rt_alloc_words(i64 3)
  %t6995 = ptrtoint ptr %t6994 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1176" to i64), ptr %t6994
  %t6996 = or i64 %t6995, 4
  %t6997 = getelementptr i64, ptr %t6994, i64 1
  store i64 %t6993, ptr %t6997
  %t6998 = getelementptr i64, ptr %t6994, i64 2
  store i64 %t6996, ptr %t6998
  %t6999 = musttail call fastcc i64 @"scheme.base:code_1176"(i64 %t6996, i64 2, i64 %t6986, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t6999
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cbytevector-append"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7000 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t7000)
  %t7001 = and i64 %t7000, -8
  %t7002 = inttoptr i64 %t7001 to ptr
  %t7003 = load i64, ptr %t7002
  %t7004 = inttoptr i64 %t7003 to ptr
  %t7005 = call fastcc i64%t7004(i64 %t7000, i64 1, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7006 = call i64 @rt_make_bytevector(i64 %t7005, i64 0)
  %t7007 = call ptr @rt_alloc_words(i64 3)
  %t7008 = ptrtoint ptr %t7007 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1176" to i64), ptr %t7007
  %t7009 = or i64 %t7008, 4
  %t7010 = getelementptr i64, ptr %t7007, i64 1
  store i64 %t7006, ptr %t7010
  %t7011 = getelementptr i64, ptr %t7007, i64 2
  store i64 %t7009, ptr %t7011
  %t7012 = musttail call fastcc i64 @"scheme.base:code_1176"(i64 %t7009, i64 2, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7012
}

define fastcc i64 @"scheme.base:code:bv-total"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7017 = icmp eq i64 %argc, 1
  br i1 %t7017, label %argok1439, label %arityerr1438
arityerr1438:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1439:
  %t7018 = call i64 @rt_null_p(i64 %a0)
  %t7019 = icmp ne i64 %t7018, 1
  br i1 %t7019, label %then1440, label %else1441
then1440:
  ret i64 0
else1441:
  %t7020 = call i64 @rt_car(i64 %a0)
  %t7021 = call i64 @rt_bytevector_length(i64 %t7020)
  %t7022 = call i64 @rt_cdr(i64 %a0)
  %t7023 = load i64, ptr @"scheme.base:bv-total"
  call void @rt_check_callable(i64 %t7023)
  %t7024 = and i64 %t7023, -8
  %t7025 = inttoptr i64 %t7024 to ptr
  %t7026 = load i64, ptr %t7025
  %t7027 = inttoptr i64 %t7026 to ptr
  %t7028 = call fastcc i64%t7027(i64 %t7023, i64 1, i64 %t7022, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7029 = or i64 %t7021, %t7028
  %t7030 = and i64 %t7029, 7
  %t7031 = icmp eq i64 %t7030, 0
  br i1 %t7031, label %fixfast1442, label %fixslow1443
fixfast1442:
  %t7032 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7021, i64 %t7028)
  %t7033 = extractvalue {i64, i1} %t7032, 0
  %t7034 = extractvalue {i64, i1} %t7032, 1
  br i1 %t7034, label %fixslow1443, label %fixmerge1444
fixslow1443:
  %t7035 = call i64 @rt_add(i64 %t7021, i64 %t7028)
  br label %fixmerge1444
fixmerge1444:
  %t7036 = phi i64 [ %t7033, %fixfast1442 ], [ %t7035, %fixslow1443 ]
  ret i64 %t7036
}

define fastcc i64 @"scheme.base:code:rationalize"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7042 = icmp eq i64 %argc, 2
  br i1 %t7042, label %argok1446, label %arityerr1445
arityerr1445:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1446:
  %t7043 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t7043)
  %t7044 = and i64 %t7043, -8
  %t7045 = inttoptr i64 %t7044 to ptr
  %t7046 = load i64, ptr %t7045
  %t7047 = inttoptr i64 %t7046 to ptr
  %t7048 = call fastcc i64%t7047(i64 %t7043, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7049 = or i64 %a0, %t7048
  %t7050 = and i64 %t7049, 7
  %t7051 = icmp eq i64 %t7050, 0
  br i1 %t7051, label %fixfast1447, label %fixslow1448
fixfast1447:
  %t7052 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a0, i64 %t7048)
  %t7053 = extractvalue {i64, i1} %t7052, 0
  %t7054 = extractvalue {i64, i1} %t7052, 1
  br i1 %t7054, label %fixslow1448, label %fixmerge1449
fixslow1448:
  %t7055 = call i64 @rt_sub(i64 %a0, i64 %t7048)
  br label %fixmerge1449
fixmerge1449:
  %t7056 = phi i64 [ %t7053, %fixfast1447 ], [ %t7055, %fixslow1448 ]
  %t7057 = load i64, ptr @"scheme.base:abs"
  call void @rt_check_callable(i64 %t7057)
  %t7058 = and i64 %t7057, -8
  %t7059 = inttoptr i64 %t7058 to ptr
  %t7060 = load i64, ptr %t7059
  %t7061 = inttoptr i64 %t7060 to ptr
  %t7062 = call fastcc i64%t7061(i64 %t7057, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7063 = or i64 %a0, %t7062
  %t7064 = and i64 %t7063, 7
  %t7065 = icmp eq i64 %t7064, 0
  br i1 %t7065, label %fixfast1450, label %fixslow1451
fixfast1450:
  %t7066 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 %t7062)
  %t7067 = extractvalue {i64, i1} %t7066, 0
  %t7068 = extractvalue {i64, i1} %t7066, 1
  br i1 %t7068, label %fixslow1451, label %fixmerge1452
fixslow1451:
  %t7069 = call i64 @rt_add(i64 %a0, i64 %t7062)
  br label %fixmerge1452
fixmerge1452:
  %t7070 = phi i64 [ %t7067, %fixfast1450 ], [ %t7069, %fixslow1451 ]
  %t7071 = call i64 @rt_exact_p(i64 %a0)
  %t7072 = icmp ne i64 %t7071, 1
  br i1 %t7072, label %then1453, label %else1454
then1453:
  %t7073 = call i64 @rt_exact_p(i64 %a1)
  br label %merge1455
else1454:
  br label %merge1455
merge1455:
  %t7074 = phi i64 [ %t7073, %then1453 ], [ 1, %else1454 ]
  %t7075 = icmp ne i64 %t7074, 1
  br i1 %t7075, label %then1456, label %else1457
then1456:
  %t7076 = load i64, ptr @"scheme.base:rat-exact"
  call void @rt_check_callable(i64 %t7076)
  %t7077 = and i64 %t7076, -8
  %t7078 = inttoptr i64 %t7077 to ptr
  %t7079 = load i64, ptr %t7078
  %t7080 = inttoptr i64 %t7079 to ptr
  %t7081 = musttail call fastcc i64 %t7080(i64 %t7076, i64 2, i64 %t7056, i64 %t7070, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7081
else1457:
  %t7082 = call i64 @rt_exact_to_inexact(i64 %t7056)
  %t7083 = call i64 @rt_exact_to_inexact(i64 %t7070)
  %t7084 = load i64, ptr @"scheme.base:rat-inexact"
  call void @rt_check_callable(i64 %t7084)
  %t7085 = and i64 %t7084, -8
  %t7086 = inttoptr i64 %t7085 to ptr
  %t7087 = load i64, ptr %t7086
  %t7088 = inttoptr i64 %t7087 to ptr
  %t7089 = musttail call fastcc i64 %t7088(i64 %t7084, i64 2, i64 %t7082, i64 %t7083, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7089
}

define fastcc i64 @"scheme.base:code:rat-exact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7094 = icmp eq i64 %argc, 2
  br i1 %t7094, label %argok1459, label %arityerr1458
arityerr1458:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1459:
  %t7095 = or i64 %a0, 0
  %t7096 = and i64 %t7095, 7
  %t7097 = icmp eq i64 %t7096, 0
  br i1 %t7097, label %fixfast1460, label %fixslow1461
fixfast1460:
  %t7098 = icmp slt i64 %a0, 0
  %t7099 = select i1 %t7098, i64 257, i64 1
  br label %fixmerge1462
fixslow1461:
  %t7100 = call i64 @rt_lt(i64 %a0, i64 0)
  br label %fixmerge1462
fixmerge1462:
  %t7101 = phi i64 [ %t7099, %fixfast1460 ], [ %t7100, %fixslow1461 ]
  %t7102 = icmp ne i64 %t7101, 1
  br i1 %t7102, label %then1463, label %else1464
then1463:
  br label %merge1465
else1464:
  %t7103 = or i64 %a0, 0
  %t7104 = and i64 %t7103, 7
  %t7105 = icmp eq i64 %t7104, 0
  br i1 %t7105, label %fixfast1466, label %fixslow1467
fixfast1466:
  %t7106 = icmp eq i64 %a0, 0
  %t7107 = select i1 %t7106, i64 257, i64 1
  br label %fixmerge1468
fixslow1467:
  %t7108 = call i64 @rt_num_eq(i64 %a0, i64 0)
  br label %fixmerge1468
fixmerge1468:
  %t7109 = phi i64 [ %t7107, %fixfast1466 ], [ %t7108, %fixslow1467 ]
  br label %merge1465
merge1465:
  %t7110 = phi i64 [ 257, %then1463 ], [ %t7109, %fixmerge1468 ]
  %t7111 = icmp ne i64 %t7110, 1
  br i1 %t7111, label %then1469, label %else1470
then1469:
  %t7112 = or i64 0, %a1
  %t7113 = and i64 %t7112, 7
  %t7114 = icmp eq i64 %t7113, 0
  br i1 %t7114, label %fixfast1472, label %fixslow1473
fixfast1472:
  %t7115 = icmp slt i64 0, %a1
  %t7116 = select i1 %t7115, i64 257, i64 1
  br label %fixmerge1474
fixslow1473:
  %t7117 = call i64 @rt_lt(i64 0, i64 %a1)
  br label %fixmerge1474
fixmerge1474:
  %t7118 = phi i64 [ %t7116, %fixfast1472 ], [ %t7117, %fixslow1473 ]
  %t7119 = icmp ne i64 %t7118, 1
  br i1 %t7119, label %then1475, label %else1476
then1475:
  br label %merge1477
else1476:
  %t7120 = or i64 0, %a1
  %t7121 = and i64 %t7120, 7
  %t7122 = icmp eq i64 %t7121, 0
  br i1 %t7122, label %fixfast1478, label %fixslow1479
fixfast1478:
  %t7123 = icmp eq i64 0, %a1
  %t7124 = select i1 %t7123, i64 257, i64 1
  br label %fixmerge1480
fixslow1479:
  %t7125 = call i64 @rt_num_eq(i64 0, i64 %a1)
  br label %fixmerge1480
fixmerge1480:
  %t7126 = phi i64 [ %t7124, %fixfast1478 ], [ %t7125, %fixslow1479 ]
  br label %merge1477
merge1477:
  %t7127 = phi i64 [ 257, %then1475 ], [ %t7126, %fixmerge1480 ]
  br label %merge1471
else1470:
  br label %merge1471
merge1471:
  %t7128 = phi i64 [ %t7127, %merge1477 ], [ 1, %else1470 ]
  %t7129 = icmp ne i64 %t7128, 1
  br i1 %t7129, label %then1481, label %else1482
then1481:
  ret i64 0
else1482:
  %t7130 = or i64 0, %a0
  %t7131 = and i64 %t7130, 7
  %t7132 = icmp eq i64 %t7131, 0
  br i1 %t7132, label %fixfast1483, label %fixslow1484
fixfast1483:
  %t7133 = icmp slt i64 0, %a0
  %t7134 = select i1 %t7133, i64 257, i64 1
  br label %fixmerge1485
fixslow1484:
  %t7135 = call i64 @rt_lt(i64 0, i64 %a0)
  br label %fixmerge1485
fixmerge1485:
  %t7136 = phi i64 [ %t7134, %fixfast1483 ], [ %t7135, %fixslow1484 ]
  %t7137 = icmp ne i64 %t7136, 1
  br i1 %t7137, label %then1486, label %else1487
then1486:
  %t7138 = load i64, ptr @"scheme.base:rat-ceil"
  call void @rt_check_callable(i64 %t7138)
  %t7139 = and i64 %t7138, -8
  %t7140 = inttoptr i64 %t7139 to ptr
  %t7141 = load i64, ptr %t7140
  %t7142 = inttoptr i64 %t7141 to ptr
  %t7143 = call fastcc i64%t7142(i64 %t7138, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7144 = or i64 %t7143, %a1
  %t7145 = and i64 %t7144, 7
  %t7146 = icmp eq i64 %t7145, 0
  br i1 %t7146, label %fixfast1488, label %fixslow1489
fixfast1488:
  %t7147 = icmp slt i64 %t7143, %a1
  %t7148 = select i1 %t7147, i64 257, i64 1
  br label %fixmerge1490
fixslow1489:
  %t7149 = call i64 @rt_lt(i64 %t7143, i64 %a1)
  br label %fixmerge1490
fixmerge1490:
  %t7150 = phi i64 [ %t7148, %fixfast1488 ], [ %t7149, %fixslow1489 ]
  %t7151 = icmp ne i64 %t7150, 1
  br i1 %t7151, label %then1491, label %else1492
then1491:
  br label %merge1493
else1492:
  %t7152 = or i64 %t7143, %a1
  %t7153 = and i64 %t7152, 7
  %t7154 = icmp eq i64 %t7153, 0
  br i1 %t7154, label %fixfast1494, label %fixslow1495
fixfast1494:
  %t7155 = icmp eq i64 %t7143, %a1
  %t7156 = select i1 %t7155, i64 257, i64 1
  br label %fixmerge1496
fixslow1495:
  %t7157 = call i64 @rt_num_eq(i64 %t7143, i64 %a1)
  br label %fixmerge1496
fixmerge1496:
  %t7158 = phi i64 [ %t7156, %fixfast1494 ], [ %t7157, %fixslow1495 ]
  br label %merge1493
merge1493:
  %t7159 = phi i64 [ 257, %then1491 ], [ %t7158, %fixmerge1496 ]
  %t7160 = icmp ne i64 %t7159, 1
  br i1 %t7160, label %then1497, label %else1498
then1497:
  %t7161 = load i64, ptr @"scheme.base:rat-ceil"
  call void @rt_check_callable(i64 %t7161)
  %t7162 = and i64 %t7161, -8
  %t7163 = inttoptr i64 %t7162 to ptr
  %t7164 = load i64, ptr %t7163
  %t7165 = inttoptr i64 %t7164 to ptr
  %t7166 = musttail call fastcc i64 %t7165(i64 %t7161, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7166
else1498:
  %t7167 = call i64 @rt_make_string(ptr @.str.lit.46, i64 69)
  %t7168 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7168)
  %t7169 = and i64 %t7168, -8
  %t7170 = inttoptr i64 %t7169 to ptr
  %t7171 = load i64, ptr %t7170
  %t7172 = inttoptr i64 %t7171 to ptr
  %t7173 = musttail call fastcc i64 %t7172(i64 %t7168, i64 3, i64 %t7167, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7173
else1487:
  %t7174 = load i64, ptr @"scheme.base:rat-floor"
  call void @rt_check_callable(i64 %t7174)
  %t7175 = and i64 %t7174, -8
  %t7176 = inttoptr i64 %t7175 to ptr
  %t7177 = load i64, ptr %t7176
  %t7178 = inttoptr i64 %t7177 to ptr
  %t7179 = call fastcc i64%t7178(i64 %t7174, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7180 = or i64 %a0, %t7179
  %t7181 = and i64 %t7180, 7
  %t7182 = icmp eq i64 %t7181, 0
  br i1 %t7182, label %fixfast1499, label %fixslow1500
fixfast1499:
  %t7183 = icmp slt i64 %a0, %t7179
  %t7184 = select i1 %t7183, i64 257, i64 1
  br label %fixmerge1501
fixslow1500:
  %t7185 = call i64 @rt_lt(i64 %a0, i64 %t7179)
  br label %fixmerge1501
fixmerge1501:
  %t7186 = phi i64 [ %t7184, %fixfast1499 ], [ %t7185, %fixslow1500 ]
  %t7187 = icmp ne i64 %t7186, 1
  br i1 %t7187, label %then1502, label %else1503
then1502:
  br label %merge1504
else1503:
  %t7188 = or i64 %a0, %t7179
  %t7189 = and i64 %t7188, 7
  %t7190 = icmp eq i64 %t7189, 0
  br i1 %t7190, label %fixfast1505, label %fixslow1506
fixfast1505:
  %t7191 = icmp eq i64 %a0, %t7179
  %t7192 = select i1 %t7191, i64 257, i64 1
  br label %fixmerge1507
fixslow1506:
  %t7193 = call i64 @rt_num_eq(i64 %a0, i64 %t7179)
  br label %fixmerge1507
fixmerge1507:
  %t7194 = phi i64 [ %t7192, %fixfast1505 ], [ %t7193, %fixslow1506 ]
  br label %merge1504
merge1504:
  %t7195 = phi i64 [ 257, %then1502 ], [ %t7194, %fixmerge1507 ]
  %t7196 = icmp ne i64 %t7195, 1
  br i1 %t7196, label %then1508, label %else1509
then1508:
  %t7197 = load i64, ptr @"scheme.base:rat-floor"
  call void @rt_check_callable(i64 %t7197)
  %t7198 = and i64 %t7197, -8
  %t7199 = inttoptr i64 %t7198 to ptr
  %t7200 = load i64, ptr %t7199
  %t7201 = inttoptr i64 %t7200 to ptr
  %t7202 = musttail call fastcc i64 %t7201(i64 %t7197, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7202
else1509:
  %t7203 = call i64 @rt_make_string(ptr @.str.lit.47, i64 69)
  %t7204 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7204)
  %t7205 = and i64 %t7204, -8
  %t7206 = inttoptr i64 %t7205 to ptr
  %t7207 = load i64, ptr %t7206
  %t7208 = inttoptr i64 %t7207 to ptr
  %t7209 = musttail call fastcc i64 %t7208(i64 %t7204, i64 3, i64 %t7203, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7209
}

define fastcc i64 @"scheme.base:code:rat-ceil"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7214 = icmp eq i64 %argc, 1
  br i1 %t7214, label %argok1511, label %arityerr1510
arityerr1510:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1511:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:rat-floor"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7219 = icmp eq i64 %argc, 1
  br i1 %t7219, label %argok1513, label %arityerr1512
arityerr1512:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1513:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code_1216"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7224 = icmp eq i64 %argc, 1
  br i1 %t7224, label %argok1515, label %arityerr1514
arityerr1514:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1515:
  %t7225 = load i64, ptr @"scheme.base:rat-max-denom"
  %t7226 = or i64 %t7225, %a0
  %t7227 = and i64 %t7226, 7
  %t7228 = icmp eq i64 %t7227, 0
  br i1 %t7228, label %fixfast1516, label %fixslow1517
fixfast1516:
  %t7229 = icmp slt i64 %t7225, %a0
  %t7230 = select i1 %t7229, i64 257, i64 1
  br label %fixmerge1518
fixslow1517:
  %t7231 = call i64 @rt_lt(i64 %t7225, i64 %a0)
  br label %fixmerge1518
fixmerge1518:
  %t7232 = phi i64 [ %t7230, %fixfast1516 ], [ %t7231, %fixslow1517 ]
  %t7233 = icmp ne i64 %t7232, 1
  br i1 %t7233, label %then1519, label %else1520
then1519:
  %t7234 = call i64 @rt_make_string(ptr @.str.lit.48, i64 59)
  %t7235 = and i64 %self, -8
  %t7236 = inttoptr i64 %t7235 to ptr
  %t7237 = getelementptr i64, ptr %t7236, i64 1
  %t7238 = load i64, ptr %t7237
  %t7239 = and i64 %self, -8
  %t7240 = inttoptr i64 %t7239 to ptr
  %t7241 = getelementptr i64, ptr %t7240, i64 2
  %t7242 = load i64, ptr %t7241
  %t7243 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7243)
  %t7244 = and i64 %t7243, -8
  %t7245 = inttoptr i64 %t7244 to ptr
  %t7246 = load i64, ptr %t7245
  %t7247 = inttoptr i64 %t7246 to ptr
  %t7248 = musttail call fastcc i64 %t7247(i64 %t7243, i64 3, i64 %t7234, i64 %t7238, i64 %t7242, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7248
else1520:
  %t7249 = and i64 %self, -8
  %t7250 = inttoptr i64 %t7249 to ptr
  %t7251 = getelementptr i64, ptr %t7250, i64 1
  %t7252 = load i64, ptr %t7251
  %t7253 = or i64 %t7252, %a0
  %t7254 = and i64 %t7253, 7
  %t7255 = icmp eq i64 %t7254, 0
  br i1 %t7255, label %fixfast1521, label %fixslow1522
fixfast1521:
  %t7256 = ashr i64 %t7252, 3
  %t7257 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t7256, i64 %a0)
  %t7258 = extractvalue {i64, i1} %t7257, 0
  %t7259 = extractvalue {i64, i1} %t7257, 1
  br i1 %t7259, label %fixslow1522, label %fixmerge1523
fixslow1522:
  %t7260 = call i64 @rt_mul(i64 %t7252, i64 %a0)
  br label %fixmerge1523
fixmerge1523:
  %t7261 = phi i64 [ %t7258, %fixfast1521 ], [ %t7260, %fixslow1522 ]
  %t7262 = and i64 %self, -8
  %t7263 = inttoptr i64 %t7262 to ptr
  %t7264 = getelementptr i64, ptr %t7263, i64 2
  %t7265 = load i64, ptr %t7264
  %t7266 = or i64 %t7265, %a0
  %t7267 = and i64 %t7266, 7
  %t7268 = icmp eq i64 %t7267, 0
  br i1 %t7268, label %fixfast1524, label %fixslow1525
fixfast1524:
  %t7269 = ashr i64 %t7265, 3
  %t7270 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t7269, i64 %a0)
  %t7271 = extractvalue {i64, i1} %t7270, 0
  %t7272 = extractvalue {i64, i1} %t7270, 1
  br i1 %t7272, label %fixslow1525, label %fixmerge1526
fixslow1525:
  %t7273 = call i64 @rt_mul(i64 %t7265, i64 %a0)
  br label %fixmerge1526
fixmerge1526:
  %t7274 = phi i64 [ %t7271, %fixfast1524 ], [ %t7273, %fixslow1525 ]
  %t7275 = load i64, ptr @"scheme.base:rat-num-in"
  call void @rt_check_callable(i64 %t7275)
  %t7276 = and i64 %t7275, -8
  %t7277 = inttoptr i64 %t7276 to ptr
  %t7278 = load i64, ptr %t7277
  %t7279 = inttoptr i64 %t7278 to ptr
  %t7280 = call fastcc i64%t7279(i64 %t7275, i64 2, i64 %t7261, i64 %t7274, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7281 = icmp ne i64 %t7280, 1
  br i1 %t7281, label %then1527, label %else1528
then1527:
  %t7282 = call i64 @rt_exact_to_inexact(i64 %t7280)
  %t7283 = call i64 @rt_exact_to_inexact(i64 %a0)
  %t7284 = call i64 @rt_div(i64 %t7282, i64 %t7283)
  ret i64 %t7284
else1528:
  %t7285 = or i64 %a0, 8
  %t7286 = and i64 %t7285, 7
  %t7287 = icmp eq i64 %t7286, 0
  br i1 %t7287, label %fixfast1529, label %fixslow1530
fixfast1529:
  %t7288 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7289 = extractvalue {i64, i1} %t7288, 0
  %t7290 = extractvalue {i64, i1} %t7288, 1
  br i1 %t7290, label %fixslow1530, label %fixmerge1531
fixslow1530:
  %t7291 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1531
fixmerge1531:
  %t7292 = phi i64 [ %t7289, %fixfast1529 ], [ %t7291, %fixslow1530 ]
  %t7293 = musttail call fastcc i64 @"scheme.base:code_1216"(i64 %self, i64 1, i64 %t7292, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7293
}

define fastcc i64 @"scheme.base:code:rat-inexact"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7294 = icmp eq i64 %argc, 2
  br i1 %t7294, label %argok1533, label %arityerr1532
arityerr1532:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1533:
  %t7295 = call i64 @rt_flonum_lit(ptr @.flo.lit.49)
  %t7296 = or i64 %a0, %t7295
  %t7297 = and i64 %t7296, 7
  %t7298 = icmp eq i64 %t7297, 0
  br i1 %t7298, label %fixfast1534, label %fixslow1535
fixfast1534:
  %t7299 = icmp slt i64 %a0, %t7295
  %t7300 = select i1 %t7299, i64 257, i64 1
  br label %fixmerge1536
fixslow1535:
  %t7301 = call i64 @rt_lt(i64 %a0, i64 %t7295)
  br label %fixmerge1536
fixmerge1536:
  %t7302 = phi i64 [ %t7300, %fixfast1534 ], [ %t7301, %fixslow1535 ]
  %t7303 = icmp ne i64 %t7302, 1
  br i1 %t7303, label %then1537, label %else1538
then1537:
  br label %merge1539
else1538:
  %t7304 = or i64 %a0, %t7295
  %t7305 = and i64 %t7304, 7
  %t7306 = icmp eq i64 %t7305, 0
  br i1 %t7306, label %fixfast1540, label %fixslow1541
fixfast1540:
  %t7307 = icmp eq i64 %a0, %t7295
  %t7308 = select i1 %t7307, i64 257, i64 1
  br label %fixmerge1542
fixslow1541:
  %t7309 = call i64 @rt_num_eq(i64 %a0, i64 %t7295)
  br label %fixmerge1542
fixmerge1542:
  %t7310 = phi i64 [ %t7308, %fixfast1540 ], [ %t7309, %fixslow1541 ]
  br label %merge1539
merge1539:
  %t7311 = phi i64 [ 257, %then1537 ], [ %t7310, %fixmerge1542 ]
  %t7312 = icmp ne i64 %t7311, 1
  br i1 %t7312, label %then1543, label %else1544
then1543:
  %t7313 = call i64 @rt_flonum_lit(ptr @.flo.lit.50)
  %t7314 = or i64 %t7313, %a1
  %t7315 = and i64 %t7314, 7
  %t7316 = icmp eq i64 %t7315, 0
  br i1 %t7316, label %fixfast1546, label %fixslow1547
fixfast1546:
  %t7317 = icmp slt i64 %t7313, %a1
  %t7318 = select i1 %t7317, i64 257, i64 1
  br label %fixmerge1548
fixslow1547:
  %t7319 = call i64 @rt_lt(i64 %t7313, i64 %a1)
  br label %fixmerge1548
fixmerge1548:
  %t7320 = phi i64 [ %t7318, %fixfast1546 ], [ %t7319, %fixslow1547 ]
  %t7321 = icmp ne i64 %t7320, 1
  br i1 %t7321, label %then1549, label %else1550
then1549:
  br label %merge1551
else1550:
  %t7322 = or i64 %t7313, %a1
  %t7323 = and i64 %t7322, 7
  %t7324 = icmp eq i64 %t7323, 0
  br i1 %t7324, label %fixfast1552, label %fixslow1553
fixfast1552:
  %t7325 = icmp eq i64 %t7313, %a1
  %t7326 = select i1 %t7325, i64 257, i64 1
  br label %fixmerge1554
fixslow1553:
  %t7327 = call i64 @rt_num_eq(i64 %t7313, i64 %a1)
  br label %fixmerge1554
fixmerge1554:
  %t7328 = phi i64 [ %t7326, %fixfast1552 ], [ %t7327, %fixslow1553 ]
  br label %merge1551
merge1551:
  %t7329 = phi i64 [ 257, %then1549 ], [ %t7328, %fixmerge1554 ]
  br label %merge1545
else1544:
  br label %merge1545
merge1545:
  %t7330 = phi i64 [ %t7329, %merge1551 ], [ 1, %else1544 ]
  %t7331 = icmp ne i64 %t7330, 1
  br i1 %t7331, label %then1555, label %else1556
then1555:
  %t7332 = call i64 @rt_flonum_lit(ptr @.flo.lit.51)
  ret i64 %t7332
else1556:
  %t7333 = call ptr @rt_alloc_words(i64 4)
  %t7334 = ptrtoint ptr %t7333 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1216" to i64), ptr %t7333
  %t7335 = or i64 %t7334, 4
  %t7336 = getelementptr i64, ptr %t7333, i64 1
  store i64 %a0, ptr %t7336
  %t7337 = getelementptr i64, ptr %t7333, i64 2
  store i64 %a1, ptr %t7337
  %t7338 = getelementptr i64, ptr %t7333, i64 3
  store i64 %t7335, ptr %t7338
  %t7339 = musttail call fastcc i64 @"scheme.base:code_1216"(i64 %t7335, i64 1, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7339
}

define fastcc i64 @"scheme.base:code:rat-num-in"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7344 = icmp eq i64 %argc, 2
  br i1 %t7344, label %argok1558, label %arityerr1557
arityerr1557:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1558:
  %t7345 = load i64, ptr @"scheme.base:rat-ceil-flo"
  call void @rt_check_callable(i64 %t7345)
  %t7346 = and i64 %t7345, -8
  %t7347 = inttoptr i64 %t7346 to ptr
  %t7348 = load i64, ptr %t7347
  %t7349 = inttoptr i64 %t7348 to ptr
  %t7350 = call fastcc i64%t7349(i64 %t7345, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7351 = call i64 @rt_exact_to_inexact(i64 %t7350)
  %t7352 = or i64 %t7351, %a1
  %t7353 = and i64 %t7352, 7
  %t7354 = icmp eq i64 %t7353, 0
  br i1 %t7354, label %fixfast1559, label %fixslow1560
fixfast1559:
  %t7355 = icmp slt i64 %t7351, %a1
  %t7356 = select i1 %t7355, i64 257, i64 1
  br label %fixmerge1561
fixslow1560:
  %t7357 = call i64 @rt_lt(i64 %t7351, i64 %a1)
  br label %fixmerge1561
fixmerge1561:
  %t7358 = phi i64 [ %t7356, %fixfast1559 ], [ %t7357, %fixslow1560 ]
  %t7359 = icmp ne i64 %t7358, 1
  br i1 %t7359, label %then1562, label %else1563
then1562:
  br label %merge1564
else1563:
  %t7360 = or i64 %t7351, %a1
  %t7361 = and i64 %t7360, 7
  %t7362 = icmp eq i64 %t7361, 0
  br i1 %t7362, label %fixfast1565, label %fixslow1566
fixfast1565:
  %t7363 = icmp eq i64 %t7351, %a1
  %t7364 = select i1 %t7363, i64 257, i64 1
  br label %fixmerge1567
fixslow1566:
  %t7365 = call i64 @rt_num_eq(i64 %t7351, i64 %a1)
  br label %fixmerge1567
fixmerge1567:
  %t7366 = phi i64 [ %t7364, %fixfast1565 ], [ %t7365, %fixslow1566 ]
  br label %merge1564
merge1564:
  %t7367 = phi i64 [ 257, %then1562 ], [ %t7366, %fixmerge1567 ]
  %t7368 = icmp ne i64 %t7367, 1
  br i1 %t7368, label %then1568, label %else1569
then1568:
  ret i64 %t7350
else1569:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:rat-ceil-flo"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7373 = icmp eq i64 %argc, 1
  br i1 %t7373, label %argok1571, label %arityerr1570
arityerr1570:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1571:
  %t7374 = load i64, ptr @"scheme.base:floor"
  call void @rt_check_callable(i64 %t7374)
  %t7375 = and i64 %t7374, -8
  %t7376 = inttoptr i64 %t7375 to ptr
  %t7377 = load i64, ptr %t7376
  %t7378 = inttoptr i64 %t7377 to ptr
  %t7379 = call fastcc i64%t7378(i64 %t7374, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7380 = call i64 @rt_inexact_to_exact(i64 %t7379)
  %t7381 = call i64 @rt_exact_to_inexact(i64 %t7380)
  %t7382 = or i64 %t7381, %a0
  %t7383 = and i64 %t7382, 7
  %t7384 = icmp eq i64 %t7383, 0
  br i1 %t7384, label %fixfast1572, label %fixslow1573
fixfast1572:
  %t7385 = icmp slt i64 %t7381, %a0
  %t7386 = select i1 %t7385, i64 257, i64 1
  br label %fixmerge1574
fixslow1573:
  %t7387 = call i64 @rt_lt(i64 %t7381, i64 %a0)
  br label %fixmerge1574
fixmerge1574:
  %t7388 = phi i64 [ %t7386, %fixfast1572 ], [ %t7387, %fixslow1573 ]
  %t7389 = icmp ne i64 %t7388, 1
  br i1 %t7389, label %then1575, label %else1576
then1575:
  %t7390 = or i64 %t7380, 8
  %t7391 = and i64 %t7390, 7
  %t7392 = icmp eq i64 %t7391, 0
  br i1 %t7392, label %fixfast1577, label %fixslow1578
fixfast1577:
  %t7393 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7380, i64 8)
  %t7394 = extractvalue {i64, i1} %t7393, 0
  %t7395 = extractvalue {i64, i1} %t7393, 1
  br i1 %t7395, label %fixslow1578, label %fixmerge1579
fixslow1578:
  %t7396 = call i64 @rt_add(i64 %t7380, i64 8)
  br label %fixmerge1579
fixmerge1579:
  %t7397 = phi i64 [ %t7394, %fixfast1577 ], [ %t7396, %fixslow1578 ]
  ret i64 %t7397
else1576:
  ret i64 %t7380
}

define fastcc i64 @"scheme.base:code:values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7402 = icmp sge i64 %argc, 0
  br i1 %t7402, label %argok1581, label %arityerr1580
arityerr1580:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1581:
  %t7403 = call ptr @rt_alloc_words(i64 8)
  %t7404 = getelementptr i64, ptr %t7403, i64 0
  store i64 %a0, ptr %t7404
  %t7405 = getelementptr i64, ptr %t7403, i64 1
  store i64 %a1, ptr %t7405
  %t7406 = getelementptr i64, ptr %t7403, i64 2
  store i64 %a2, ptr %t7406
  %t7407 = getelementptr i64, ptr %t7403, i64 3
  store i64 %a3, ptr %t7407
  %t7408 = getelementptr i64, ptr %t7403, i64 4
  store i64 %a4, ptr %t7408
  %t7409 = getelementptr i64, ptr %t7403, i64 5
  store i64 %a5, ptr %t7409
  %t7410 = getelementptr i64, ptr %t7403, i64 6
  store i64 %a6, ptr %t7410
  %t7411 = getelementptr i64, ptr %t7403, i64 7
  store i64 %a7, ptr %t7411
  %t7412 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t7403, ptr %overflow)
  %t7413 = call i64 @rt_pair_p(i64 %t7412)
  %t7414 = icmp ne i64 %t7413, 1
  br i1 %t7414, label %then1582, label %else1583
then1582:
  %t7415 = call i64 @rt_cdr(i64 %t7412)
  %t7416 = call i64 @rt_null_p(i64 %t7415)
  br label %merge1584
else1583:
  br label %merge1584
merge1584:
  %t7417 = phi i64 [ %t7416, %then1582 ], [ 1, %else1583 ]
  %t7418 = icmp ne i64 %t7417, 1
  br i1 %t7418, label %then1585, label %else1586
then1585:
  %t7419 = call i64 @rt_car(i64 %t7412)
  ret i64 %t7419
else1586:
  %t7420 = call i64 @rt_list_to_mv(i64 %t7412)
  ret i64 %t7420
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cvalues"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7421 = call i64 @rt_pair_p(i64 2)
  %t7422 = icmp ne i64 %t7421, 1
  br i1 %t7422, label %then1587, label %else1588
then1587:
  %t7423 = call i64 @rt_cdr(i64 2)
  %t7424 = call i64 @rt_null_p(i64 %t7423)
  br label %merge1589
else1588:
  br label %merge1589
merge1589:
  %t7425 = phi i64 [ %t7424, %then1587 ], [ 1, %else1588 ]
  %t7426 = icmp ne i64 %t7425, 1
  br i1 %t7426, label %then1590, label %else1591
then1590:
  %t7427 = call i64 @rt_car(i64 2)
  ret i64 %t7427
else1591:
  %t7428 = call i64 @rt_list_to_mv(i64 2)
  ret i64 %t7428
}

define fastcc i64 @"scheme.base:code:call-with-values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7433 = icmp eq i64 %argc, 2
  br i1 %t7433, label %argok1593, label %arityerr1592
arityerr1592:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1593:
  call void @rt_check_callable(i64 %a0)
  %t7434 = and i64 %a0, -8
  %t7435 = inttoptr i64 %t7434 to ptr
  %t7436 = load i64, ptr %t7435
  %t7437 = inttoptr i64 %t7436 to ptr
  %t7438 = call fastcc i64%t7437(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7439 = call i64 @rt_mv_p(i64 %t7438)
  %t7440 = icmp ne i64 %t7439, 1
  br i1 %t7440, label %then1594, label %else1595
then1594:
  %t7441 = call i64 @rt_mv_to_list(i64 %t7438)
  call void @rt_check_callable(i64 %a1)
  %t7442 = and i64 %a1, -8
  %t7443 = inttoptr i64 %t7442 to ptr
  %t7444 = load i64, ptr %t7443
  %t7445 = inttoptr i64 %t7444 to ptr
  %t7446 = call i64 @rt_list_length(i64 %t7441)
  %t7447 = add i64 0, %t7446
  %t7448 = call ptr @rt_apply_argv(i64 0, ptr null, i64 %t7441, i64 8)
  %t7460 = getelementptr i64, ptr %t7448, i64 0
  %t7452 = load i64, ptr %t7460
  %t7461 = getelementptr i64, ptr %t7448, i64 1
  %t7453 = load i64, ptr %t7461
  %t7462 = getelementptr i64, ptr %t7448, i64 2
  %t7454 = load i64, ptr %t7462
  %t7463 = getelementptr i64, ptr %t7448, i64 3
  %t7455 = load i64, ptr %t7463
  %t7464 = getelementptr i64, ptr %t7448, i64 4
  %t7456 = load i64, ptr %t7464
  %t7465 = getelementptr i64, ptr %t7448, i64 5
  %t7457 = load i64, ptr %t7465
  %t7466 = getelementptr i64, ptr %t7448, i64 6
  %t7458 = load i64, ptr %t7466
  %t7467 = getelementptr i64, ptr %t7448, i64 7
  %t7459 = load i64, ptr %t7467
  %t7449 = icmp sgt i64 %t7447, 8
  %t7450 = getelementptr i64, ptr %t7448, i64 8
  %t7451 = select i1 %t7449, ptr %t7450, ptr null
  %t7468 = musttail call fastcc i64 %t7445(i64 %a1, i64 %t7447, i64 %t7452, i64 %t7453, i64 %t7454, i64 %t7455, i64 %t7456, i64 %t7457, i64 %t7458, i64 %t7459, ptr %t7451)
  ret i64 %t7468
else1595:
  call void @rt_check_callable(i64 %a1)
  %t7469 = and i64 %a1, -8
  %t7470 = inttoptr i64 %t7469 to ptr
  %t7471 = load i64, ptr %t7470
  %t7472 = inttoptr i64 %t7471 to ptr
  %t7473 = musttail call fastcc i64 %t7472(i64 %a1, i64 1, i64 %t7438, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7473
}

define fastcc i64 @"scheme.base:code:make-hash-table"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7480 = icmp eq i64 %argc, 0
  br i1 %t7480, label %argok1597, label %arityerr1596
arityerr1596:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1597:
  %t7481 = load i64, ptr @"scheme.base:%ht-initial-buckets"
  %t7482 = call i64 @rt_make_vector(i64 %t7481, i64 2)
  %t7483 = load i64, ptr @"scheme.base:vector"
  call void @rt_check_callable(i64 %t7483)
  %t7484 = and i64 %t7483, -8
  %t7485 = inttoptr i64 %t7484 to ptr
  %t7486 = load i64, ptr %t7485
  %t7487 = inttoptr i64 %t7486 to ptr
  %t7488 = call fastcc i64%t7487(i64 %t7483, i64 3, i64 0, i64 %t7482, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7489 = call i64 @rt_make_hash_table(i64 %t7488)
  ret i64 %t7489
}

define fastcc i64 @"scheme.base:code:make-eq-hash-table"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7494 = icmp eq i64 %argc, 0
  br i1 %t7494, label %argok1599, label %arityerr1598
arityerr1598:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1599:
  %t7495 = load i64, ptr @"scheme.base:%ht-initial-buckets"
  %t7496 = call i64 @rt_make_vector(i64 %t7495, i64 2)
  %t7497 = load i64, ptr @"scheme.base:vector"
  call void @rt_check_callable(i64 %t7497)
  %t7498 = and i64 %t7497, -8
  %t7499 = inttoptr i64 %t7498 to ptr
  %t7500 = load i64, ptr %t7499
  %t7501 = inttoptr i64 %t7500 to ptr
  %t7502 = call fastcc i64%t7501(i64 %t7497, i64 3, i64 0, i64 %t7496, i64 257, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7503 = call i64 @rt_make_hash_table(i64 %t7502)
  ret i64 %t7503
}

define fastcc i64 @"scheme.base:code:hash-table?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7508 = icmp eq i64 %argc, 1
  br i1 %t7508, label %argok1601, label %arityerr1600
arityerr1600:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1601:
  %t7509 = call i64 @rt_hash_table_p(i64 %a0)
  ret i64 %t7509
}

define fastcc i64 @"scheme.base:code:%ht-count"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7514 = icmp eq i64 %argc, 1
  br i1 %t7514, label %argok1603, label %arityerr1602
arityerr1602:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1603:
  %t7515 = call i64 @rt_hash_table_spine(i64 %a0)
  %t7516 = call i64 @rt_vector_ref(i64 %t7515, i64 0)
  ret i64 %t7516
}

define fastcc i64 @"scheme.base:code:%ht-buckets"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7521 = icmp eq i64 %argc, 1
  br i1 %t7521, label %argok1605, label %arityerr1604
arityerr1604:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1605:
  %t7522 = call i64 @rt_hash_table_spine(i64 %a0)
  %t7523 = call i64 @rt_vector_ref(i64 %t7522, i64 8)
  ret i64 %t7523
}

define fastcc i64 @"scheme.base:code:%ht-identity?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7528 = icmp eq i64 %argc, 1
  br i1 %t7528, label %argok1607, label %arityerr1606
arityerr1606:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1607:
  %t7529 = call i64 @rt_hash_table_spine(i64 %a0)
  %t7530 = call i64 @rt_vector_ref(i64 %t7529, i64 16)
  ret i64 %t7530
}

define fastcc i64 @"scheme.base:code:%ht-set-count!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7535 = icmp eq i64 %argc, 2
  br i1 %t7535, label %argok1609, label %arityerr1608
arityerr1608:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1609:
  %t7536 = call i64 @rt_hash_table_spine(i64 %a0)
  %t7537 = call i64 @rt_vector_set(i64 %t7536, i64 0, i64 %a1)
  ret i64 %t7537
}

define fastcc i64 @"scheme.base:code:%ht-set-buckets!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7542 = icmp eq i64 %argc, 2
  br i1 %t7542, label %argok1611, label %arityerr1610
arityerr1610:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1611:
  %t7543 = call i64 @rt_hash_table_spine(i64 %a0)
  %t7544 = call i64 @rt_vector_set(i64 %t7543, i64 8, i64 %a1)
  ret i64 %t7544
}

define fastcc i64 @"scheme.base:code:%ht-hash"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7549 = icmp eq i64 %argc, 2
  br i1 %t7549, label %argok1613, label %arityerr1612
arityerr1612:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1613:
  %t7550 = load i64, ptr @"scheme.base:%ht-identity?"
  call void @rt_check_callable(i64 %t7550)
  %t7551 = and i64 %t7550, -8
  %t7552 = inttoptr i64 %t7551 to ptr
  %t7553 = load i64, ptr %t7552
  %t7554 = inttoptr i64 %t7553 to ptr
  %t7555 = call fastcc i64%t7554(i64 %t7550, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7556 = icmp ne i64 %t7555, 1
  br i1 %t7556, label %then1614, label %else1615
then1614:
  %t7557 = call i64 @rt_eq_hash(i64 %a1)
  ret i64 %t7557
else1615:
  %t7558 = call i64 @rt_hash(i64 %a1)
  ret i64 %t7558
}

define fastcc i64 @"scheme.base:code:%ht-key=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7563 = icmp eq i64 %argc, 3
  br i1 %t7563, label %argok1617, label %arityerr1616
arityerr1616:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1617:
  %t7564 = load i64, ptr @"scheme.base:%ht-identity?"
  call void @rt_check_callable(i64 %t7564)
  %t7565 = and i64 %t7564, -8
  %t7566 = inttoptr i64 %t7565 to ptr
  %t7567 = load i64, ptr %t7566
  %t7568 = inttoptr i64 %t7567 to ptr
  %t7569 = call fastcc i64%t7568(i64 %t7564, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7570 = icmp ne i64 %t7569, 1
  br i1 %t7570, label %then1618, label %else1619
then1618:
  %t7571 = call i64 @rt_eq_p(i64 %a1, i64 %a2)
  ret i64 %t7571
else1619:
  %t7572 = call i64 @rt_equal(i64 %a1, i64 %a2)
  ret i64 %t7572
}

define fastcc i64 @"scheme.base:code:%ht-index"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7577 = icmp eq i64 %argc, 3
  br i1 %t7577, label %argok1621, label %arityerr1620
arityerr1620:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1621:
  %t7578 = load i64, ptr @"scheme.base:%ht-hash"
  call void @rt_check_callable(i64 %t7578)
  %t7579 = and i64 %t7578, -8
  %t7580 = inttoptr i64 %t7579 to ptr
  %t7581 = load i64, ptr %t7580
  %t7582 = inttoptr i64 %t7581 to ptr
  %t7583 = call fastcc i64%t7582(i64 %t7578, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7584 = call i64 @rt_remainder(i64 %t7583, i64 %a2)
  ret i64 %t7584
}

define fastcc i64 @"scheme.base:code:%ht-assoc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7589 = icmp eq i64 %argc, 3
  br i1 %t7589, label %argok1623, label %arityerr1622
arityerr1622:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1623:
  %t7590 = call i64 @rt_null_p(i64 %a2)
  %t7591 = icmp ne i64 %t7590, 1
  br i1 %t7591, label %then1624, label %else1625
then1624:
  ret i64 1
else1625:
  %t7592 = call i64 @rt_car(i64 %a2)
  %t7593 = call i64 @rt_car(i64 %t7592)
  %t7594 = load i64, ptr @"scheme.base:%ht-key=?"
  call void @rt_check_callable(i64 %t7594)
  %t7595 = and i64 %t7594, -8
  %t7596 = inttoptr i64 %t7595 to ptr
  %t7597 = load i64, ptr %t7596
  %t7598 = inttoptr i64 %t7597 to ptr
  %t7599 = call fastcc i64%t7598(i64 %t7594, i64 3, i64 %a0, i64 %a1, i64 %t7593, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7600 = icmp ne i64 %t7599, 1
  br i1 %t7600, label %then1626, label %else1627
then1626:
  %t7601 = call i64 @rt_car(i64 %a2)
  ret i64 %t7601
else1627:
  %t7602 = call i64 @rt_cdr(i64 %a2)
  %t7603 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7603)
  %t7604 = and i64 %t7603, -8
  %t7605 = inttoptr i64 %t7604 to ptr
  %t7606 = load i64, ptr %t7605
  %t7607 = inttoptr i64 %t7606 to ptr
  %t7608 = musttail call fastcc i64 %t7607(i64 %t7603, i64 3, i64 %a0, i64 %a1, i64 %t7602, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7608
}

define fastcc i64 @"scheme.base:code:%ht-remove"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7613 = icmp eq i64 %argc, 3
  br i1 %t7613, label %argok1629, label %arityerr1628
arityerr1628:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1629:
  %t7614 = call i64 @rt_null_p(i64 %a2)
  %t7615 = icmp ne i64 %t7614, 1
  br i1 %t7615, label %then1630, label %else1631
then1630:
  ret i64 2
else1631:
  %t7616 = call i64 @rt_car(i64 %a2)
  %t7617 = call i64 @rt_car(i64 %t7616)
  %t7618 = load i64, ptr @"scheme.base:%ht-key=?"
  call void @rt_check_callable(i64 %t7618)
  %t7619 = and i64 %t7618, -8
  %t7620 = inttoptr i64 %t7619 to ptr
  %t7621 = load i64, ptr %t7620
  %t7622 = inttoptr i64 %t7621 to ptr
  %t7623 = call fastcc i64%t7622(i64 %t7618, i64 3, i64 %a0, i64 %a1, i64 %t7617, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7624 = icmp ne i64 %t7623, 1
  br i1 %t7624, label %then1632, label %else1633
then1632:
  %t7625 = call i64 @rt_cdr(i64 %a2)
  ret i64 %t7625
else1633:
  %t7626 = call i64 @rt_car(i64 %a2)
  %t7627 = call i64 @rt_cdr(i64 %a2)
  %t7628 = load i64, ptr @"scheme.base:%ht-remove"
  call void @rt_check_callable(i64 %t7628)
  %t7629 = and i64 %t7628, -8
  %t7630 = inttoptr i64 %t7629 to ptr
  %t7631 = load i64, ptr %t7630
  %t7632 = inttoptr i64 %t7631 to ptr
  %t7633 = call fastcc i64%t7632(i64 %t7628, i64 3, i64 %a0, i64 %a1, i64 %t7627, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7634 = call i64 @rt_cons(i64 %t7626, i64 %t7633)
  ret i64 %t7634
}

define fastcc i64 @"scheme.base:code:hash-table-ref/default"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7639 = icmp eq i64 %argc, 3
  br i1 %t7639, label %argok1635, label %arityerr1634
arityerr1634:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1635:
  %t7640 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7640)
  %t7641 = and i64 %t7640, -8
  %t7642 = inttoptr i64 %t7641 to ptr
  %t7643 = load i64, ptr %t7642
  %t7644 = inttoptr i64 %t7643 to ptr
  %t7645 = call fastcc i64%t7644(i64 %t7640, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7646 = call i64 @rt_vector_length(i64 %t7645)
  %t7647 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7647)
  %t7648 = and i64 %t7647, -8
  %t7649 = inttoptr i64 %t7648 to ptr
  %t7650 = load i64, ptr %t7649
  %t7651 = inttoptr i64 %t7650 to ptr
  %t7652 = call fastcc i64%t7651(i64 %t7647, i64 3, i64 %a0, i64 %a1, i64 %t7646, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7653 = call i64 @rt_vector_ref(i64 %t7645, i64 %t7652)
  %t7654 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7654)
  %t7655 = and i64 %t7654, -8
  %t7656 = inttoptr i64 %t7655 to ptr
  %t7657 = load i64, ptr %t7656
  %t7658 = inttoptr i64 %t7657 to ptr
  %t7659 = call fastcc i64%t7658(i64 %t7654, i64 3, i64 %a0, i64 %a1, i64 %t7653, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7660 = icmp ne i64 %t7659, 1
  br i1 %t7660, label %then1636, label %else1637
then1636:
  %t7661 = call i64 @rt_cdr(i64 %t7659)
  ret i64 %t7661
else1637:
  ret i64 %a2
}

define fastcc i64 @"scheme.base:code:hash-table-contains?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7666 = icmp eq i64 %argc, 2
  br i1 %t7666, label %argok1639, label %arityerr1638
arityerr1638:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1639:
  %t7667 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7667)
  %t7668 = and i64 %t7667, -8
  %t7669 = inttoptr i64 %t7668 to ptr
  %t7670 = load i64, ptr %t7669
  %t7671 = inttoptr i64 %t7670 to ptr
  %t7672 = call fastcc i64%t7671(i64 %t7667, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7673 = call i64 @rt_vector_length(i64 %t7672)
  %t7674 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7674)
  %t7675 = and i64 %t7674, -8
  %t7676 = inttoptr i64 %t7675 to ptr
  %t7677 = load i64, ptr %t7676
  %t7678 = inttoptr i64 %t7677 to ptr
  %t7679 = call fastcc i64%t7678(i64 %t7674, i64 3, i64 %a0, i64 %a1, i64 %t7673, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7680 = call i64 @rt_vector_ref(i64 %t7672, i64 %t7679)
  %t7681 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7681)
  %t7682 = and i64 %t7681, -8
  %t7683 = inttoptr i64 %t7682 to ptr
  %t7684 = load i64, ptr %t7683
  %t7685 = inttoptr i64 %t7684 to ptr
  %t7686 = call fastcc i64%t7685(i64 %t7681, i64 3, i64 %a0, i64 %a1, i64 %t7680, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7687 = icmp ne i64 %t7686, 1
  br i1 %t7687, label %then1640, label %else1641
then1640:
  ret i64 257
else1641:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:hash-table-ref"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7692 = icmp eq i64 %argc, 2
  br i1 %t7692, label %argok1643, label %arityerr1642
arityerr1642:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1643:
  %t7693 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7693)
  %t7694 = and i64 %t7693, -8
  %t7695 = inttoptr i64 %t7694 to ptr
  %t7696 = load i64, ptr %t7695
  %t7697 = inttoptr i64 %t7696 to ptr
  %t7698 = call fastcc i64%t7697(i64 %t7693, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7699 = call i64 @rt_vector_length(i64 %t7698)
  %t7700 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7700)
  %t7701 = and i64 %t7700, -8
  %t7702 = inttoptr i64 %t7701 to ptr
  %t7703 = load i64, ptr %t7702
  %t7704 = inttoptr i64 %t7703 to ptr
  %t7705 = call fastcc i64%t7704(i64 %t7700, i64 3, i64 %a0, i64 %a1, i64 %t7699, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7706 = call i64 @rt_vector_ref(i64 %t7698, i64 %t7705)
  %t7707 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7707)
  %t7708 = and i64 %t7707, -8
  %t7709 = inttoptr i64 %t7708 to ptr
  %t7710 = load i64, ptr %t7709
  %t7711 = inttoptr i64 %t7710 to ptr
  %t7712 = call fastcc i64%t7711(i64 %t7707, i64 3, i64 %a0, i64 %a1, i64 %t7706, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7713 = icmp ne i64 %t7712, 1
  br i1 %t7713, label %then1644, label %else1645
then1644:
  %t7714 = call i64 @rt_cdr(i64 %t7712)
  ret i64 %t7714
else1645:
  %t7715 = call i64 @rt_make_string(ptr @.str.lit.52, i64 29)
  %t7716 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t7716)
  %t7717 = and i64 %t7716, -8
  %t7718 = inttoptr i64 %t7717 to ptr
  %t7719 = load i64, ptr %t7718
  %t7720 = inttoptr i64 %t7719 to ptr
  %t7721 = musttail call fastcc i64 %t7720(i64 %t7716, i64 2, i64 %t7715, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7721
}

define fastcc i64 @"scheme.base:code:hash-table-set!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7726 = icmp eq i64 %argc, 3
  br i1 %t7726, label %argok1647, label %arityerr1646
arityerr1646:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1647:
  %t7727 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7727)
  %t7728 = and i64 %t7727, -8
  %t7729 = inttoptr i64 %t7728 to ptr
  %t7730 = load i64, ptr %t7729
  %t7731 = inttoptr i64 %t7730 to ptr
  %t7732 = call fastcc i64%t7731(i64 %t7727, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7733 = call i64 @rt_vector_length(i64 %t7732)
  %t7734 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7734)
  %t7735 = and i64 %t7734, -8
  %t7736 = inttoptr i64 %t7735 to ptr
  %t7737 = load i64, ptr %t7736
  %t7738 = inttoptr i64 %t7737 to ptr
  %t7739 = call fastcc i64%t7738(i64 %t7734, i64 3, i64 %a0, i64 %a1, i64 %t7733, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7740 = call i64 @rt_vector_ref(i64 %t7732, i64 %t7739)
  %t7741 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7741)
  %t7742 = and i64 %t7741, -8
  %t7743 = inttoptr i64 %t7742 to ptr
  %t7744 = load i64, ptr %t7743
  %t7745 = inttoptr i64 %t7744 to ptr
  %t7746 = call fastcc i64%t7745(i64 %t7741, i64 3, i64 %a0, i64 %a1, i64 %t7740, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7747 = call i64 @rt_cons(i64 %a1, i64 %a2)
  %t7748 = icmp ne i64 %t7746, 1
  br i1 %t7748, label %then1648, label %else1649
then1648:
  %t7749 = load i64, ptr @"scheme.base:%ht-remove"
  call void @rt_check_callable(i64 %t7749)
  %t7750 = and i64 %t7749, -8
  %t7751 = inttoptr i64 %t7750 to ptr
  %t7752 = load i64, ptr %t7751
  %t7753 = inttoptr i64 %t7752 to ptr
  %t7754 = call fastcc i64%t7753(i64 %t7749, i64 3, i64 %a0, i64 %a1, i64 %t7740, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge1650
else1649:
  br label %merge1650
merge1650:
  %t7755 = phi i64 [ %t7754, %then1648 ], [ %t7740, %else1649 ]
  %t7756 = call i64 @rt_cons(i64 %t7747, i64 %t7755)
  %t7757 = call i64 @rt_vector_set(i64 %t7732, i64 %t7739, i64 %t7756)
  %t7758 = icmp ne i64 %t7746, 1
  br i1 %t7758, label %then1651, label %else1652
then1651:
  ret i64 1
else1652:
  %t7759 = load i64, ptr @"scheme.base:%ht-count"
  call void @rt_check_callable(i64 %t7759)
  %t7760 = and i64 %t7759, -8
  %t7761 = inttoptr i64 %t7760 to ptr
  %t7762 = load i64, ptr %t7761
  %t7763 = inttoptr i64 %t7762 to ptr
  %t7764 = call fastcc i64%t7763(i64 %t7759, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7765 = or i64 %t7764, 8
  %t7766 = and i64 %t7765, 7
  %t7767 = icmp eq i64 %t7766, 0
  br i1 %t7767, label %fixfast1653, label %fixslow1654
fixfast1653:
  %t7768 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t7764, i64 8)
  %t7769 = extractvalue {i64, i1} %t7768, 0
  %t7770 = extractvalue {i64, i1} %t7768, 1
  br i1 %t7770, label %fixslow1654, label %fixmerge1655
fixslow1654:
  %t7771 = call i64 @rt_add(i64 %t7764, i64 8)
  br label %fixmerge1655
fixmerge1655:
  %t7772 = phi i64 [ %t7769, %fixfast1653 ], [ %t7771, %fixslow1654 ]
  %t7773 = load i64, ptr @"scheme.base:%ht-set-count!"
  call void @rt_check_callable(i64 %t7773)
  %t7774 = and i64 %t7773, -8
  %t7775 = inttoptr i64 %t7774 to ptr
  %t7776 = load i64, ptr %t7775
  %t7777 = inttoptr i64 %t7776 to ptr
  %t7778 = call fastcc i64%t7777(i64 %t7773, i64 2, i64 %a0, i64 %t7772, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7779 = load i64, ptr @"scheme.base:%ht-count"
  call void @rt_check_callable(i64 %t7779)
  %t7780 = and i64 %t7779, -8
  %t7781 = inttoptr i64 %t7780 to ptr
  %t7782 = load i64, ptr %t7781
  %t7783 = inttoptr i64 %t7782 to ptr
  %t7784 = call fastcc i64%t7783(i64 %t7779, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7785 = load i64, ptr @"scheme.base:%ht-load-factor"
  %t7786 = or i64 %t7785, %t7733
  %t7787 = and i64 %t7786, 7
  %t7788 = icmp eq i64 %t7787, 0
  br i1 %t7788, label %fixfast1656, label %fixslow1657
fixfast1656:
  %t7789 = ashr i64 %t7785, 3
  %t7790 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t7789, i64 %t7733)
  %t7791 = extractvalue {i64, i1} %t7790, 0
  %t7792 = extractvalue {i64, i1} %t7790, 1
  br i1 %t7792, label %fixslow1657, label %fixmerge1658
fixslow1657:
  %t7793 = call i64 @rt_mul(i64 %t7785, i64 %t7733)
  br label %fixmerge1658
fixmerge1658:
  %t7794 = phi i64 [ %t7791, %fixfast1656 ], [ %t7793, %fixslow1657 ]
  %t7795 = or i64 %t7794, %t7784
  %t7796 = and i64 %t7795, 7
  %t7797 = icmp eq i64 %t7796, 0
  br i1 %t7797, label %fixfast1659, label %fixslow1660
fixfast1659:
  %t7798 = icmp slt i64 %t7794, %t7784
  %t7799 = select i1 %t7798, i64 257, i64 1
  br label %fixmerge1661
fixslow1660:
  %t7800 = call i64 @rt_lt(i64 %t7794, i64 %t7784)
  br label %fixmerge1661
fixmerge1661:
  %t7801 = phi i64 [ %t7799, %fixfast1659 ], [ %t7800, %fixslow1660 ]
  %t7802 = icmp ne i64 %t7801, 1
  br i1 %t7802, label %then1662, label %else1663
then1662:
  %t7803 = load i64, ptr @"scheme.base:%ht-grow!"
  call void @rt_check_callable(i64 %t7803)
  %t7804 = and i64 %t7803, -8
  %t7805 = inttoptr i64 %t7804 to ptr
  %t7806 = load i64, ptr %t7805
  %t7807 = inttoptr i64 %t7806 to ptr
  %t7808 = musttail call fastcc i64 %t7807(i64 %t7803, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7808
else1663:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:hash-table-delete!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7813 = icmp eq i64 %argc, 2
  br i1 %t7813, label %argok1665, label %arityerr1664
arityerr1664:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1665:
  %t7814 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7814)
  %t7815 = and i64 %t7814, -8
  %t7816 = inttoptr i64 %t7815 to ptr
  %t7817 = load i64, ptr %t7816
  %t7818 = inttoptr i64 %t7817 to ptr
  %t7819 = call fastcc i64%t7818(i64 %t7814, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7820 = call i64 @rt_vector_length(i64 %t7819)
  %t7821 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7821)
  %t7822 = and i64 %t7821, -8
  %t7823 = inttoptr i64 %t7822 to ptr
  %t7824 = load i64, ptr %t7823
  %t7825 = inttoptr i64 %t7824 to ptr
  %t7826 = call fastcc i64%t7825(i64 %t7821, i64 3, i64 %a0, i64 %a1, i64 %t7820, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7827 = call i64 @rt_vector_ref(i64 %t7819, i64 %t7826)
  %t7828 = load i64, ptr @"scheme.base:%ht-assoc"
  call void @rt_check_callable(i64 %t7828)
  %t7829 = and i64 %t7828, -8
  %t7830 = inttoptr i64 %t7829 to ptr
  %t7831 = load i64, ptr %t7830
  %t7832 = inttoptr i64 %t7831 to ptr
  %t7833 = call fastcc i64%t7832(i64 %t7828, i64 3, i64 %a0, i64 %a1, i64 %t7827, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7834 = icmp ne i64 %t7833, 1
  br i1 %t7834, label %then1666, label %else1667
then1666:
  %t7835 = load i64, ptr @"scheme.base:%ht-remove"
  call void @rt_check_callable(i64 %t7835)
  %t7836 = and i64 %t7835, -8
  %t7837 = inttoptr i64 %t7836 to ptr
  %t7838 = load i64, ptr %t7837
  %t7839 = inttoptr i64 %t7838 to ptr
  %t7840 = call fastcc i64%t7839(i64 %t7835, i64 3, i64 %a0, i64 %a1, i64 %t7827, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7841 = call i64 @rt_vector_set(i64 %t7819, i64 %t7826, i64 %t7840)
  %t7842 = load i64, ptr @"scheme.base:%ht-count"
  call void @rt_check_callable(i64 %t7842)
  %t7843 = and i64 %t7842, -8
  %t7844 = inttoptr i64 %t7843 to ptr
  %t7845 = load i64, ptr %t7844
  %t7846 = inttoptr i64 %t7845 to ptr
  %t7847 = call fastcc i64%t7846(i64 %t7842, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7848 = or i64 %t7847, 8
  %t7849 = and i64 %t7848, 7
  %t7850 = icmp eq i64 %t7849, 0
  br i1 %t7850, label %fixfast1668, label %fixslow1669
fixfast1668:
  %t7851 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t7847, i64 8)
  %t7852 = extractvalue {i64, i1} %t7851, 0
  %t7853 = extractvalue {i64, i1} %t7851, 1
  br i1 %t7853, label %fixslow1669, label %fixmerge1670
fixslow1669:
  %t7854 = call i64 @rt_sub(i64 %t7847, i64 8)
  br label %fixmerge1670
fixmerge1670:
  %t7855 = phi i64 [ %t7852, %fixfast1668 ], [ %t7854, %fixslow1669 ]
  %t7856 = load i64, ptr @"scheme.base:%ht-set-count!"
  call void @rt_check_callable(i64 %t7856)
  %t7857 = and i64 %t7856, -8
  %t7858 = inttoptr i64 %t7857 to ptr
  %t7859 = load i64, ptr %t7858
  %t7860 = inttoptr i64 %t7859 to ptr
  %t7861 = musttail call fastcc i64 %t7860(i64 %t7856, i64 2, i64 %a0, i64 %t7855, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7861
else1667:
  ret i64 1
}

define fastcc i64 @"scheme.base:code_1319"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7866 = icmp eq i64 %argc, 1
  br i1 %t7866, label %argok1672, label %arityerr1671
arityerr1671:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1672:
  %t7867 = call i64 @rt_null_p(i64 %a0)
  %t7868 = icmp ne i64 %t7867, 1
  br i1 %t7868, label %then1673, label %else1674
then1673:
  ret i64 1
else1674:
  %t7869 = call i64 @rt_car(i64 %a0)
  %t7870 = and i64 %self, -8
  %t7871 = inttoptr i64 %t7870 to ptr
  %t7872 = getelementptr i64, ptr %t7871, i64 1
  %t7873 = load i64, ptr %t7872
  %t7874 = call i64 @rt_car(i64 %t7869)
  %t7875 = and i64 %self, -8
  %t7876 = inttoptr i64 %t7875 to ptr
  %t7877 = getelementptr i64, ptr %t7876, i64 2
  %t7878 = load i64, ptr %t7877
  %t7879 = load i64, ptr @"scheme.base:%ht-index"
  call void @rt_check_callable(i64 %t7879)
  %t7880 = and i64 %t7879, -8
  %t7881 = inttoptr i64 %t7880 to ptr
  %t7882 = load i64, ptr %t7881
  %t7883 = inttoptr i64 %t7882 to ptr
  %t7884 = call fastcc i64%t7883(i64 %t7879, i64 3, i64 %t7873, i64 %t7874, i64 %t7878, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7885 = and i64 %self, -8
  %t7886 = inttoptr i64 %t7885 to ptr
  %t7887 = getelementptr i64, ptr %t7886, i64 3
  %t7888 = load i64, ptr %t7887
  %t7889 = and i64 %self, -8
  %t7890 = inttoptr i64 %t7889 to ptr
  %t7891 = getelementptr i64, ptr %t7890, i64 3
  %t7892 = load i64, ptr %t7891
  %t7893 = call i64 @rt_vector_ref(i64 %t7892, i64 %t7884)
  %t7894 = call i64 @rt_cons(i64 %t7869, i64 %t7893)
  %t7895 = call i64 @rt_vector_set(i64 %t7888, i64 %t7884, i64 %t7894)
  %t7896 = call i64 @rt_cdr(i64 %a0)
  %t7897 = musttail call fastcc i64 @"scheme.base:code_1319"(i64 %self, i64 1, i64 %t7896, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7897
}

define fastcc i64 @"scheme.base:code_1317"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7898 = icmp eq i64 %argc, 1
  br i1 %t7898, label %argok1676, label %arityerr1675
arityerr1675:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1676:
  %t7899 = and i64 %self, -8
  %t7900 = inttoptr i64 %t7899 to ptr
  %t7901 = getelementptr i64, ptr %t7900, i64 1
  %t7902 = load i64, ptr %t7901
  %t7903 = call i64 @rt_vector_length(i64 %t7902)
  %t7904 = or i64 %a0, %t7903
  %t7905 = and i64 %t7904, 7
  %t7906 = icmp eq i64 %t7905, 0
  br i1 %t7906, label %fixfast1677, label %fixslow1678
fixfast1677:
  %t7907 = icmp slt i64 %a0, %t7903
  %t7908 = select i1 %t7907, i64 257, i64 1
  br label %fixmerge1679
fixslow1678:
  %t7909 = call i64 @rt_lt(i64 %a0, i64 %t7903)
  br label %fixmerge1679
fixmerge1679:
  %t7910 = phi i64 [ %t7908, %fixfast1677 ], [ %t7909, %fixslow1678 ]
  %t7911 = icmp ne i64 %t7910, 1
  br i1 %t7911, label %then1680, label %else1681
then1680:
  %t7912 = call ptr @rt_alloc_words(i64 5)
  %t7913 = ptrtoint ptr %t7912 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1319" to i64), ptr %t7912
  %t7914 = or i64 %t7913, 4
  %t7915 = and i64 %self, -8
  %t7916 = inttoptr i64 %t7915 to ptr
  %t7917 = getelementptr i64, ptr %t7916, i64 2
  %t7918 = load i64, ptr %t7917
  %t7919 = getelementptr i64, ptr %t7912, i64 1
  store i64 %t7918, ptr %t7919
  %t7920 = and i64 %self, -8
  %t7921 = inttoptr i64 %t7920 to ptr
  %t7922 = getelementptr i64, ptr %t7921, i64 3
  %t7923 = load i64, ptr %t7922
  %t7924 = getelementptr i64, ptr %t7912, i64 2
  store i64 %t7923, ptr %t7924
  %t7925 = and i64 %self, -8
  %t7926 = inttoptr i64 %t7925 to ptr
  %t7927 = getelementptr i64, ptr %t7926, i64 4
  %t7928 = load i64, ptr %t7927
  %t7929 = getelementptr i64, ptr %t7912, i64 3
  store i64 %t7928, ptr %t7929
  %t7930 = getelementptr i64, ptr %t7912, i64 4
  store i64 %t7914, ptr %t7930
  %t7931 = and i64 %self, -8
  %t7932 = inttoptr i64 %t7931 to ptr
  %t7933 = getelementptr i64, ptr %t7932, i64 1
  %t7934 = load i64, ptr %t7933
  %t7935 = call i64 @rt_vector_ref(i64 %t7934, i64 %a0)
  %t7936 = call fastcc i64 @"scheme.base:code_1319"(i64 %t7914, i64 1, i64 %t7935, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7937 = or i64 %a0, 8
  %t7938 = and i64 %t7937, 7
  %t7939 = icmp eq i64 %t7938, 0
  br i1 %t7939, label %fixfast1682, label %fixslow1683
fixfast1682:
  %t7940 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t7941 = extractvalue {i64, i1} %t7940, 0
  %t7942 = extractvalue {i64, i1} %t7940, 1
  br i1 %t7942, label %fixslow1683, label %fixmerge1684
fixslow1683:
  %t7943 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1684
fixmerge1684:
  %t7944 = phi i64 [ %t7941, %fixfast1682 ], [ %t7943, %fixslow1683 ]
  %t7945 = musttail call fastcc i64 @"scheme.base:code_1317"(i64 %self, i64 1, i64 %t7944, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7945
else1681:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:%ht-grow!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7946 = icmp eq i64 %argc, 1
  br i1 %t7946, label %argok1686, label %arityerr1685
arityerr1685:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1686:
  %t7947 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t7947)
  %t7948 = and i64 %t7947, -8
  %t7949 = inttoptr i64 %t7948 to ptr
  %t7950 = load i64, ptr %t7949
  %t7951 = inttoptr i64 %t7950 to ptr
  %t7952 = call fastcc i64%t7951(i64 %t7947, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7953 = call i64 @rt_vector_length(i64 %t7952)
  %t7954 = or i64 16, %t7953
  %t7955 = and i64 %t7954, 7
  %t7956 = icmp eq i64 %t7955, 0
  br i1 %t7956, label %fixfast1687, label %fixslow1688
fixfast1687:
  %t7957 = ashr i64 16, 3
  %t7958 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t7957, i64 %t7953)
  %t7959 = extractvalue {i64, i1} %t7958, 0
  %t7960 = extractvalue {i64, i1} %t7958, 1
  br i1 %t7960, label %fixslow1688, label %fixmerge1689
fixslow1688:
  %t7961 = call i64 @rt_mul(i64 16, i64 %t7953)
  br label %fixmerge1689
fixmerge1689:
  %t7962 = phi i64 [ %t7959, %fixfast1687 ], [ %t7961, %fixslow1688 ]
  %t7963 = call i64 @rt_make_vector(i64 %t7962, i64 2)
  %t7964 = call ptr @rt_alloc_words(i64 6)
  %t7965 = ptrtoint ptr %t7964 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1317" to i64), ptr %t7964
  %t7966 = or i64 %t7965, 4
  %t7967 = getelementptr i64, ptr %t7964, i64 1
  store i64 %t7952, ptr %t7967
  %t7968 = getelementptr i64, ptr %t7964, i64 2
  store i64 %a0, ptr %t7968
  %t7969 = getelementptr i64, ptr %t7964, i64 3
  store i64 %t7962, ptr %t7969
  %t7970 = getelementptr i64, ptr %t7964, i64 4
  store i64 %t7963, ptr %t7970
  %t7971 = getelementptr i64, ptr %t7964, i64 5
  store i64 %t7966, ptr %t7971
  %t7972 = call fastcc i64 @"scheme.base:code_1317"(i64 %t7966, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t7973 = load i64, ptr @"scheme.base:%ht-set-buckets!"
  call void @rt_check_callable(i64 %t7973)
  %t7974 = and i64 %t7973, -8
  %t7975 = inttoptr i64 %t7974 to ptr
  %t7976 = load i64, ptr %t7975
  %t7977 = inttoptr i64 %t7976 to ptr
  %t7978 = musttail call fastcc i64 %t7977(i64 %t7973, i64 2, i64 %a0, i64 %t7963, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7978
}

define fastcc i64 @"scheme.base:code:hash-table-size"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7983 = icmp eq i64 %argc, 1
  br i1 %t7983, label %argok1691, label %arityerr1690
arityerr1690:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1691:
  %t7984 = load i64, ptr @"scheme.base:%ht-count"
  call void @rt_check_callable(i64 %t7984)
  %t7985 = and i64 %t7984, -8
  %t7986 = inttoptr i64 %t7985 to ptr
  %t7987 = load i64, ptr %t7986
  %t7988 = inttoptr i64 %t7987 to ptr
  %t7989 = musttail call fastcc i64 %t7988(i64 %t7984, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t7989
}

define fastcc i64 @"scheme.base:code:%ht-fold-buckets"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t7994 = icmp eq i64 %argc, 2
  br i1 %t7994, label %argok1693, label %arityerr1692
arityerr1692:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1693:
  %t7995 = call i64 @rt_null_p(i64 %a0)
  %t7996 = icmp ne i64 %t7995, 1
  br i1 %t7996, label %then1694, label %else1695
then1694:
  ret i64 %a1
else1695:
  %t7997 = call i64 @rt_car(i64 %a0)
  %t7998 = call i64 @rt_car(i64 %t7997)
  %t7999 = call i64 @rt_car(i64 %a0)
  %t8000 = call i64 @rt_cdr(i64 %t7999)
  %t8001 = call i64 @rt_cons(i64 %t7998, i64 %t8000)
  %t8002 = call i64 @rt_cdr(i64 %a0)
  %t8003 = load i64, ptr @"scheme.base:%ht-fold-buckets"
  call void @rt_check_callable(i64 %t8003)
  %t8004 = and i64 %t8003, -8
  %t8005 = inttoptr i64 %t8004 to ptr
  %t8006 = load i64, ptr %t8005
  %t8007 = inttoptr i64 %t8006 to ptr
  %t8008 = call fastcc i64%t8007(i64 %t8003, i64 2, i64 %t8002, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8009 = call i64 @rt_cons(i64 %t8001, i64 %t8008)
  ret i64 %t8009
}

define fastcc i64 @"scheme.base:code_1334"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8014 = icmp eq i64 %argc, 2
  br i1 %t8014, label %argok1697, label %arityerr1696
arityerr1696:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1697:
  %t8015 = and i64 %self, -8
  %t8016 = inttoptr i64 %t8015 to ptr
  %t8017 = getelementptr i64, ptr %t8016, i64 1
  %t8018 = load i64, ptr %t8017
  %t8019 = call i64 @rt_vector_length(i64 %t8018)
  %t8020 = or i64 %a0, %t8019
  %t8021 = and i64 %t8020, 7
  %t8022 = icmp eq i64 %t8021, 0
  br i1 %t8022, label %fixfast1698, label %fixslow1699
fixfast1698:
  %t8023 = icmp slt i64 %a0, %t8019
  %t8024 = select i1 %t8023, i64 257, i64 1
  br label %fixmerge1700
fixslow1699:
  %t8025 = call i64 @rt_lt(i64 %a0, i64 %t8019)
  br label %fixmerge1700
fixmerge1700:
  %t8026 = phi i64 [ %t8024, %fixfast1698 ], [ %t8025, %fixslow1699 ]
  %t8027 = icmp ne i64 %t8026, 1
  br i1 %t8027, label %then1701, label %else1702
then1701:
  %t8028 = or i64 %a0, 8
  %t8029 = and i64 %t8028, 7
  %t8030 = icmp eq i64 %t8029, 0
  br i1 %t8030, label %fixfast1703, label %fixslow1704
fixfast1703:
  %t8031 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t8032 = extractvalue {i64, i1} %t8031, 0
  %t8033 = extractvalue {i64, i1} %t8031, 1
  br i1 %t8033, label %fixslow1704, label %fixmerge1705
fixslow1704:
  %t8034 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1705
fixmerge1705:
  %t8035 = phi i64 [ %t8032, %fixfast1703 ], [ %t8034, %fixslow1704 ]
  %t8036 = and i64 %self, -8
  %t8037 = inttoptr i64 %t8036 to ptr
  %t8038 = getelementptr i64, ptr %t8037, i64 1
  %t8039 = load i64, ptr %t8038
  %t8040 = call i64 @rt_vector_ref(i64 %t8039, i64 %a0)
  %t8041 = load i64, ptr @"scheme.base:%ht-fold-buckets"
  call void @rt_check_callable(i64 %t8041)
  %t8042 = and i64 %t8041, -8
  %t8043 = inttoptr i64 %t8042 to ptr
  %t8044 = load i64, ptr %t8043
  %t8045 = inttoptr i64 %t8044 to ptr
  %t8046 = call fastcc i64%t8045(i64 %t8041, i64 2, i64 %t8040, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8047 = musttail call fastcc i64 @"scheme.base:code_1334"(i64 %self, i64 2, i64 %t8035, i64 %t8046, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8047
else1702:
  ret i64 %a1
}

define fastcc i64 @"scheme.base:code:hash-table->alist"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8048 = icmp eq i64 %argc, 1
  br i1 %t8048, label %argok1707, label %arityerr1706
arityerr1706:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1707:
  %t8049 = load i64, ptr @"scheme.base:%ht-buckets"
  call void @rt_check_callable(i64 %t8049)
  %t8050 = and i64 %t8049, -8
  %t8051 = inttoptr i64 %t8050 to ptr
  %t8052 = load i64, ptr %t8051
  %t8053 = inttoptr i64 %t8052 to ptr
  %t8054 = call fastcc i64%t8053(i64 %t8049, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8055 = call ptr @rt_alloc_words(i64 3)
  %t8056 = ptrtoint ptr %t8055 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1334" to i64), ptr %t8055
  %t8057 = or i64 %t8056, 4
  %t8058 = getelementptr i64, ptr %t8055, i64 1
  store i64 %t8054, ptr %t8058
  %t8059 = getelementptr i64, ptr %t8055, i64 2
  store i64 %t8057, ptr %t8059
  %t8060 = musttail call fastcc i64 @"scheme.base:code_1334"(i64 %t8057, i64 2, i64 0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8060
}

define fastcc i64 @"scheme.base:code_1339"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8065 = icmp eq i64 %argc, 1
  br i1 %t8065, label %argok1709, label %arityerr1708
arityerr1708:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1709:
  %t8066 = call i64 @rt_car(i64 %a0)
  ret i64 %t8066
}

define fastcc i64 @"scheme.base:code:hash-table-keys"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8067 = icmp eq i64 %argc, 1
  br i1 %t8067, label %argok1711, label %arityerr1710
arityerr1710:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1711:
  %t8068 = call ptr @rt_alloc_words(i64 1)
  %t8069 = ptrtoint ptr %t8068 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1339" to i64), ptr %t8068
  %t8070 = or i64 %t8069, 4
  %t8071 = load i64, ptr @"scheme.base:hash-table->alist"
  call void @rt_check_callable(i64 %t8071)
  %t8072 = and i64 %t8071, -8
  %t8073 = inttoptr i64 %t8072 to ptr
  %t8074 = load i64, ptr %t8073
  %t8075 = inttoptr i64 %t8074 to ptr
  %t8076 = call fastcc i64%t8075(i64 %t8071, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8077 = load i64, ptr @"scheme.base:map"
  call void @rt_check_callable(i64 %t8077)
  %t8078 = and i64 %t8077, -8
  %t8079 = inttoptr i64 %t8078 to ptr
  %t8080 = load i64, ptr %t8079
  %t8081 = inttoptr i64 %t8080 to ptr
  %t8082 = musttail call fastcc i64 %t8081(i64 %t8077, i64 2, i64 %t8070, i64 %t8076, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8082
}

define fastcc i64 @"scheme.base:code_1344"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8087 = icmp eq i64 %argc, 1
  br i1 %t8087, label %argok1713, label %arityerr1712
arityerr1712:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1713:
  %t8088 = call i64 @rt_cdr(i64 %a0)
  ret i64 %t8088
}

define fastcc i64 @"scheme.base:code:hash-table-values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8089 = icmp eq i64 %argc, 1
  br i1 %t8089, label %argok1715, label %arityerr1714
arityerr1714:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1715:
  %t8090 = call ptr @rt_alloc_words(i64 1)
  %t8091 = ptrtoint ptr %t8090 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1344" to i64), ptr %t8090
  %t8092 = or i64 %t8091, 4
  %t8093 = load i64, ptr @"scheme.base:hash-table->alist"
  call void @rt_check_callable(i64 %t8093)
  %t8094 = and i64 %t8093, -8
  %t8095 = inttoptr i64 %t8094 to ptr
  %t8096 = load i64, ptr %t8095
  %t8097 = inttoptr i64 %t8096 to ptr
  %t8098 = call fastcc i64%t8097(i64 %t8093, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8099 = load i64, ptr @"scheme.base:map"
  call void @rt_check_callable(i64 %t8099)
  %t8100 = and i64 %t8099, -8
  %t8101 = inttoptr i64 %t8100 to ptr
  %t8102 = load i64, ptr %t8101
  %t8103 = inttoptr i64 %t8102 to ptr
  %t8104 = musttail call fastcc i64 %t8103(i64 %t8099, i64 2, i64 %t8092, i64 %t8098, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8104
}

define fastcc i64 @"scheme.base:code:rd-report"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8109 = icmp eq i64 %argc, 3
  br i1 %t8109, label %argok1717, label %arityerr1716
arityerr1716:
  call void @rt_arity_error(i64 3, i64 %argc)
  unreachable
argok1717:
  %t8110 = call i64 @rt_car(i64 %a2)
  %t8111 = call i64 @rt_cdr(i64 %a2)
  %t8112 = load i64, ptr @"emit.internal:rd-fail-pos"
  %t8113 = call fastcc i64 @"emit.internal:code:rd-fail-pos"(i64 %t8112, i64 1, i64 %t8111, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8114 = call i64 @rt_intern(ptr @.str.sym.53)
  %t8115 = call i64 @rt_eq_p(i64 %t8110, i64 %t8114)
  %t8116 = icmp ne i64 %t8115, 1
  br i1 %t8116, label %then1718, label %else1719
then1718:
  %t8117 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8118 = call i64 @rt_make_string(ptr @.str.lit.54, i64 45)
  %t8119 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8119)
  %t8120 = and i64 %t8119, -8
  %t8121 = inttoptr i64 %t8120 to ptr
  %t8122 = load i64, ptr %t8121
  %t8123 = inttoptr i64 %t8122 to ptr
  %t8124 = musttail call fastcc i64 %t8123(i64 %t8119, i64 3, i64 %t8117, i64 %t8118, i64 %t8113, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8124
else1719:
  %t8125 = call i64 @rt_intern(ptr @.str.sym.55)
  %t8126 = call i64 @rt_eq_p(i64 %t8110, i64 %t8125)
  %t8127 = icmp ne i64 %t8126, 1
  br i1 %t8127, label %then1720, label %else1721
then1720:
  %t8128 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8129 = call i64 @rt_make_string(ptr @.str.lit.56, i64 41)
  %t8130 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8130)
  %t8131 = and i64 %t8130, -8
  %t8132 = inttoptr i64 %t8131 to ptr
  %t8133 = load i64, ptr %t8132
  %t8134 = inttoptr i64 %t8133 to ptr
  %t8135 = musttail call fastcc i64 %t8134(i64 %t8130, i64 3, i64 %t8128, i64 %t8129, i64 %t8113, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8135
else1721:
  %t8136 = call i64 @rt_intern(ptr @.str.sym.57)
  %t8137 = call i64 @rt_eq_p(i64 %t8110, i64 %t8136)
  %t8138 = icmp ne i64 %t8137, 1
  br i1 %t8138, label %then1722, label %else1723
then1722:
  %t8139 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8140 = call i64 @rt_make_string(ptr @.str.lit.58, i64 13)
  %t8141 = call i64 @rt_string_ref(i64 %a0, i64 %t8113)
  %t8142 = call i64 @rt_char_to_integer(i64 %t8141)
  %t8143 = or i64 %t8142, 728
  %t8144 = and i64 %t8143, 7
  %t8145 = icmp eq i64 %t8144, 0
  br i1 %t8145, label %fixfast1724, label %fixslow1725
fixfast1724:
  %t8146 = icmp eq i64 %t8142, 728
  %t8147 = select i1 %t8146, i64 257, i64 1
  br label %fixmerge1726
fixslow1725:
  %t8148 = call i64 @rt_num_eq(i64 %t8142, i64 728)
  br label %fixmerge1726
fixmerge1726:
  %t8149 = phi i64 [ %t8147, %fixfast1724 ], [ %t8148, %fixslow1725 ]
  %t8150 = icmp ne i64 %t8149, 1
  br i1 %t8150, label %then1727, label %else1728
then1727:
  %t8151 = call i64 @rt_make_string(ptr @.str.lit.59, i64 6)
  br label %merge1729
else1728:
  %t8152 = or i64 %t8142, 280
  %t8153 = and i64 %t8152, 7
  %t8154 = icmp eq i64 %t8153, 0
  br i1 %t8154, label %fixfast1730, label %fixslow1731
fixfast1730:
  %t8155 = icmp eq i64 %t8142, 280
  %t8156 = select i1 %t8155, i64 257, i64 1
  br label %fixmerge1732
fixslow1731:
  %t8157 = call i64 @rt_num_eq(i64 %t8142, i64 280)
  br label %fixmerge1732
fixmerge1732:
  %t8158 = phi i64 [ %t8156, %fixfast1730 ], [ %t8157, %fixslow1731 ]
  %t8159 = icmp ne i64 %t8158, 1
  br i1 %t8159, label %then1733, label %else1734
then1733:
  %t8160 = or i64 %t8113, 8
  %t8161 = and i64 %t8160, 7
  %t8162 = icmp eq i64 %t8161, 0
  br i1 %t8162, label %fixfast1736, label %fixslow1737
fixfast1736:
  %t8163 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8113, i64 8)
  %t8164 = extractvalue {i64, i1} %t8163, 0
  %t8165 = extractvalue {i64, i1} %t8163, 1
  br i1 %t8165, label %fixslow1737, label %fixmerge1738
fixslow1737:
  %t8166 = call i64 @rt_add(i64 %t8113, i64 8)
  br label %fixmerge1738
fixmerge1738:
  %t8167 = phi i64 [ %t8164, %fixfast1736 ], [ %t8166, %fixslow1737 ]
  %t8168 = or i64 %t8167, %a1
  %t8169 = and i64 %t8168, 7
  %t8170 = icmp eq i64 %t8169, 0
  br i1 %t8170, label %fixfast1739, label %fixslow1740
fixfast1739:
  %t8171 = icmp slt i64 %t8167, %a1
  %t8172 = select i1 %t8171, i64 257, i64 1
  br label %fixmerge1741
fixslow1740:
  %t8173 = call i64 @rt_lt(i64 %t8167, i64 %a1)
  br label %fixmerge1741
fixmerge1741:
  %t8174 = phi i64 [ %t8172, %fixfast1739 ], [ %t8173, %fixslow1740 ]
  %t8175 = icmp ne i64 %t8174, 1
  br i1 %t8175, label %then1742, label %else1743
then1742:
  %t8176 = or i64 %t8113, 8
  %t8177 = and i64 %t8176, 7
  %t8178 = icmp eq i64 %t8177, 0
  br i1 %t8178, label %fixfast1745, label %fixslow1746
fixfast1745:
  %t8179 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8113, i64 8)
  %t8180 = extractvalue {i64, i1} %t8179, 0
  %t8181 = extractvalue {i64, i1} %t8179, 1
  br i1 %t8181, label %fixslow1746, label %fixmerge1747
fixslow1746:
  %t8182 = call i64 @rt_add(i64 %t8113, i64 8)
  br label %fixmerge1747
fixmerge1747:
  %t8183 = phi i64 [ %t8180, %fixfast1745 ], [ %t8182, %fixslow1746 ]
  %t8184 = call i64 @rt_string_ref(i64 %a0, i64 %t8183)
  %t8185 = call i64 @rt_char_to_integer(i64 %t8184)
  %t8186 = or i64 %t8185, 936
  %t8187 = and i64 %t8186, 7
  %t8188 = icmp eq i64 %t8187, 0
  br i1 %t8188, label %fixfast1748, label %fixslow1749
fixfast1748:
  %t8189 = icmp eq i64 %t8185, 936
  %t8190 = select i1 %t8189, i64 257, i64 1
  br label %fixmerge1750
fixslow1749:
  %t8191 = call i64 @rt_num_eq(i64 %t8185, i64 936)
  br label %fixmerge1750
fixmerge1750:
  %t8192 = phi i64 [ %t8190, %fixfast1748 ], [ %t8191, %fixslow1749 ]
  br label %merge1744
else1743:
  br label %merge1744
merge1744:
  %t8193 = phi i64 [ %t8192, %fixmerge1750 ], [ 1, %else1743 ]
  br label %merge1735
else1734:
  br label %merge1735
merge1735:
  %t8194 = phi i64 [ %t8193, %merge1744 ], [ 1, %else1734 ]
  %t8195 = icmp ne i64 %t8194, 1
  br i1 %t8195, label %then1751, label %else1752
then1751:
  %t8196 = call i64 @rt_make_string(ptr @.str.lit.60, i64 15)
  br label %merge1753
else1752:
  %t8197 = or i64 %t8142, 280
  %t8198 = and i64 %t8197, 7
  %t8199 = icmp eq i64 %t8198, 0
  br i1 %t8199, label %fixfast1754, label %fixslow1755
fixfast1754:
  %t8200 = icmp eq i64 %t8142, 280
  %t8201 = select i1 %t8200, i64 257, i64 1
  br label %fixmerge1756
fixslow1755:
  %t8202 = call i64 @rt_num_eq(i64 %t8142, i64 280)
  br label %fixmerge1756
fixmerge1756:
  %t8203 = phi i64 [ %t8201, %fixfast1754 ], [ %t8202, %fixslow1755 ]
  %t8204 = icmp ne i64 %t8203, 1
  br i1 %t8204, label %then1757, label %else1758
then1757:
  %t8205 = call i64 @rt_make_string(ptr @.str.lit.61, i64 9)
  br label %merge1759
else1758:
  %t8206 = call i64 @rt_make_string(ptr @.str.lit.62, i64 6)
  br label %merge1759
merge1759:
  %t8207 = phi i64 [ %t8205, %then1757 ], [ %t8206, %else1758 ]
  br label %merge1753
merge1753:
  %t8208 = phi i64 [ %t8196, %then1751 ], [ %t8207, %merge1759 ]
  br label %merge1729
merge1729:
  %t8209 = phi i64 [ %t8151, %then1727 ], [ %t8208, %merge1753 ]
  %t8210 = call i64 @rt_string_append(i64 %t8140, i64 %t8209)
  %t8211 = call i64 @rt_make_string(ptr @.str.lit.63, i64 16)
  %t8212 = call i64 @rt_string_append(i64 %t8210, i64 %t8211)
  %t8213 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8213)
  %t8214 = and i64 %t8213, -8
  %t8215 = inttoptr i64 %t8214 to ptr
  %t8216 = load i64, ptr %t8215
  %t8217 = inttoptr i64 %t8216 to ptr
  %t8218 = musttail call fastcc i64 %t8217(i64 %t8213, i64 3, i64 %t8139, i64 %t8212, i64 %t8113, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8218
else1723:
  %t8219 = call i64 @rt_intern(ptr @.str.sym.64)
  %t8220 = call i64 @rt_eq_p(i64 %t8110, i64 %t8219)
  %t8221 = icmp ne i64 %t8220, 1
  br i1 %t8221, label %then1760, label %else1761
then1760:
  %t8222 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8223 = call i64 @rt_make_string(ptr @.str.lit.65, i64 37)
  %t8224 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8224)
  %t8225 = and i64 %t8224, -8
  %t8226 = inttoptr i64 %t8225 to ptr
  %t8227 = load i64, ptr %t8226
  %t8228 = inttoptr i64 %t8227 to ptr
  %t8229 = musttail call fastcc i64 %t8228(i64 %t8224, i64 3, i64 %t8222, i64 %t8223, i64 %t8113, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8229
else1761:
  %t8230 = call i64 @rt_intern(ptr @.str.sym.66)
  %t8231 = call i64 @rt_eq_p(i64 %t8110, i64 %t8230)
  %t8232 = icmp ne i64 %t8231, 1
  br i1 %t8232, label %then1762, label %else1763
then1762:
  %t8233 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8234 = call i64 @rt_make_string(ptr @.str.lit.67, i64 22)
  %t8235 = load i64, ptr @"emit.internal:rd-token-at"
  %t8236 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8235, i64 3, i64 %a0, i64 %a1, i64 %t8113, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8237 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8237)
  %t8238 = and i64 %t8237, -8
  %t8239 = inttoptr i64 %t8238 to ptr
  %t8240 = load i64, ptr %t8239
  %t8241 = inttoptr i64 %t8240 to ptr
  %t8242 = musttail call fastcc i64 %t8241(i64 %t8237, i64 3, i64 %t8233, i64 %t8234, i64 %t8236, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8242
else1763:
  %t8243 = call i64 @rt_intern(ptr @.str.sym.68)
  %t8244 = call i64 @rt_eq_p(i64 %t8110, i64 %t8243)
  %t8245 = icmp ne i64 %t8244, 1
  br i1 %t8245, label %then1764, label %else1765
then1764:
  %t8246 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8247 = call i64 @rt_make_string(ptr @.str.lit.69, i64 44)
  %t8248 = load i64, ptr @"emit.internal:rd-token-at"
  %t8249 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8248, i64 3, i64 %a0, i64 %a1, i64 %t8113, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8250 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8250)
  %t8251 = and i64 %t8250, -8
  %t8252 = inttoptr i64 %t8251 to ptr
  %t8253 = load i64, ptr %t8252
  %t8254 = inttoptr i64 %t8253 to ptr
  %t8255 = musttail call fastcc i64 %t8254(i64 %t8250, i64 3, i64 %t8246, i64 %t8247, i64 %t8249, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8255
else1765:
  %t8256 = call i64 @rt_intern(ptr @.str.sym.70)
  %t8257 = call i64 @rt_eq_p(i64 %t8110, i64 %t8256)
  %t8258 = icmp ne i64 %t8257, 1
  br i1 %t8258, label %then1766, label %else1767
then1766:
  %t8259 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8260 = call i64 @rt_make_string(ptr @.str.lit.71, i64 21)
  %t8261 = load i64, ptr @"emit.internal:rd-token-at"
  %t8262 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8261, i64 3, i64 %a0, i64 %a1, i64 %t8113, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8263 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8263)
  %t8264 = and i64 %t8263, -8
  %t8265 = inttoptr i64 %t8264 to ptr
  %t8266 = load i64, ptr %t8265
  %t8267 = inttoptr i64 %t8266 to ptr
  %t8268 = musttail call fastcc i64 %t8267(i64 %t8263, i64 3, i64 %t8259, i64 %t8260, i64 %t8262, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8268
else1767:
  %t8269 = call i64 @rt_intern(ptr @.str.sym.72)
  %t8270 = call i64 @rt_eq_p(i64 %t8110, i64 %t8269)
  %t8271 = icmp ne i64 %t8270, 1
  br i1 %t8271, label %then1768, label %else1769
then1768:
  %t8272 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8273 = call i64 @rt_make_string(ptr @.str.lit.73, i64 47)
  %t8274 = load i64, ptr @"emit.internal:rd-token-at"
  %t8275 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8274, i64 3, i64 %a0, i64 %a1, i64 %t8113, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8276 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8276)
  %t8277 = and i64 %t8276, -8
  %t8278 = inttoptr i64 %t8277 to ptr
  %t8279 = load i64, ptr %t8278
  %t8280 = inttoptr i64 %t8279 to ptr
  %t8281 = musttail call fastcc i64 %t8280(i64 %t8276, i64 3, i64 %t8272, i64 %t8273, i64 %t8275, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8281
else1769:
  %t8282 = call i64 @rt_intern(ptr @.str.sym.74)
  %t8283 = call i64 @rt_eq_p(i64 %t8110, i64 %t8282)
  %t8284 = icmp ne i64 %t8283, 1
  br i1 %t8284, label %then1770, label %else1771
then1770:
  %t8285 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8286 = call i64 @rt_make_string(ptr @.str.lit.75, i64 55)
  %t8287 = load i64, ptr @"emit.internal:rd-token-at"
  %t8288 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8287, i64 3, i64 %a0, i64 %a1, i64 %t8113, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8289 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8289)
  %t8290 = and i64 %t8289, -8
  %t8291 = inttoptr i64 %t8290 to ptr
  %t8292 = load i64, ptr %t8291
  %t8293 = inttoptr i64 %t8292 to ptr
  %t8294 = musttail call fastcc i64 %t8293(i64 %t8289, i64 3, i64 %t8285, i64 %t8286, i64 %t8288, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8294
else1771:
  %t8295 = call i64 @rt_intern(ptr @.str.sym.76)
  %t8296 = call i64 @rt_eq_p(i64 %t8110, i64 %t8295)
  %t8297 = icmp ne i64 %t8296, 1
  br i1 %t8297, label %then1772, label %else1773
then1772:
  %t8298 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8299 = call i64 @rt_make_string(ptr @.str.lit.77, i64 21)
  %t8300 = load i64, ptr @"emit.internal:rd-token-at"
  %t8301 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8300, i64 3, i64 %a0, i64 %a1, i64 %t8113, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8302 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8302)
  %t8303 = and i64 %t8302, -8
  %t8304 = inttoptr i64 %t8303 to ptr
  %t8305 = load i64, ptr %t8304
  %t8306 = inttoptr i64 %t8305 to ptr
  %t8307 = musttail call fastcc i64 %t8306(i64 %t8302, i64 3, i64 %t8298, i64 %t8299, i64 %t8301, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8307
else1773:
  %t8308 = call i64 @rt_intern(ptr @.str.sym.78)
  %t8309 = call i64 @rt_eq_p(i64 %t8110, i64 %t8308)
  %t8310 = icmp ne i64 %t8309, 1
  br i1 %t8310, label %then1774, label %else1775
then1774:
  %t8311 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8312 = call i64 @rt_make_string(ptr @.str.lit.79, i64 49)
  %t8313 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8313)
  %t8314 = and i64 %t8313, -8
  %t8315 = inttoptr i64 %t8314 to ptr
  %t8316 = load i64, ptr %t8315
  %t8317 = inttoptr i64 %t8316 to ptr
  %t8318 = musttail call fastcc i64 %t8317(i64 %t8313, i64 3, i64 %t8311, i64 %t8312, i64 %t8113, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8318
else1775:
  %t8319 = call i64 @rt_intern(ptr @.str.sym.80)
  %t8320 = call i64 @rt_eq_p(i64 %t8110, i64 %t8319)
  %t8321 = icmp ne i64 %t8320, 1
  br i1 %t8321, label %then1776, label %else1777
then1776:
  %t8322 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8323 = call i64 @rt_make_string(ptr @.str.lit.81, i64 23)
  %t8324 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8324)
  %t8325 = and i64 %t8324, -8
  %t8326 = inttoptr i64 %t8325 to ptr
  %t8327 = load i64, ptr %t8326
  %t8328 = inttoptr i64 %t8327 to ptr
  %t8329 = musttail call fastcc i64 %t8328(i64 %t8324, i64 3, i64 %t8322, i64 %t8323, i64 %t8113, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8329
else1777:
  %t8330 = call i64 @rt_intern(ptr @.str.sym.82)
  %t8331 = call i64 @rt_eq_p(i64 %t8110, i64 %t8330)
  %t8332 = icmp ne i64 %t8331, 1
  br i1 %t8332, label %then1778, label %else1779
then1778:
  %t8333 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8334 = call i64 @rt_make_string(ptr @.str.lit.83, i64 56)
  %t8335 = call i64 @rt_make_string(ptr @.str.lit.84, i64 38)
  %t8336 = call i64 @rt_string_append(i64 %t8334, i64 %t8335)
  %t8337 = load i64, ptr @"emit.internal:rd-token-at"
  %t8338 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8337, i64 3, i64 %a0, i64 %a1, i64 %t8113, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8339 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8339)
  %t8340 = and i64 %t8339, -8
  %t8341 = inttoptr i64 %t8340 to ptr
  %t8342 = load i64, ptr %t8341
  %t8343 = inttoptr i64 %t8342 to ptr
  %t8344 = musttail call fastcc i64 %t8343(i64 %t8339, i64 3, i64 %t8333, i64 %t8336, i64 %t8338, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8344
else1779:
  %t8345 = call i64 @rt_intern(ptr @.str.sym.16)
  %t8346 = call i64 @rt_make_string(ptr @.str.lit.85, i64 19)
  %t8347 = load i64, ptr @"emit.internal:rd-token-at"
  %t8348 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t8347, i64 3, i64 %a0, i64 %a1, i64 %t8113, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8349 = load i64, ptr @"scheme.base:%read-error"
  call void @rt_check_callable(i64 %t8349)
  %t8350 = and i64 %t8349, -8
  %t8351 = inttoptr i64 %t8350 to ptr
  %t8352 = load i64, ptr %t8351
  %t8353 = inttoptr i64 %t8352 to ptr
  %t8354 = musttail call fastcc i64 %t8353(i64 %t8349, i64 3, i64 %t8345, i64 %t8346, i64 %t8348, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8354
}

define fastcc i64 @"scheme.base:code:read-from-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8359 = icmp eq i64 %argc, 1
  br i1 %t8359, label %argok1781, label %arityerr1780
arityerr1780:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1781:
  %t8360 = call i64 @rt_string_length(i64 %a0)
  %t8361 = load i64, ptr @"emit.internal:rd-state"
  %t8362 = call fastcc i64 @"emit.internal:code:rd-state"(i64 %t8361, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8363 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t8364 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t8363, i64 4, i64 %a0, i64 %t8360, i64 0, i64 %t8362, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8365 = load i64, ptr @"emit.internal:rd-datum"
  %t8366 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t8365, i64 4, i64 %a0, i64 %t8360, i64 %t8364, i64 %t8362, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8367 = load i64, ptr @"emit.internal:rd-finish"
  %t8368 = call fastcc i64 @"emit.internal:code:rd-finish"(i64 %t8367, i64 2, i64 %t8362, i64 %t8366, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8369 = call i64 @rt_cdr(i64 %t8368)
  %t8370 = load i64, ptr @"emit.internal:rd-fail?"
  %t8371 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t8370, i64 1, i64 %t8369, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8372 = icmp ne i64 %t8371, 1
  br i1 %t8372, label %then1782, label %else1783
then1782:
  %t8373 = load i64, ptr @"scheme.base:rd-report"
  call void @rt_check_callable(i64 %t8373)
  %t8374 = and i64 %t8373, -8
  %t8375 = inttoptr i64 %t8374 to ptr
  %t8376 = load i64, ptr %t8375
  %t8377 = inttoptr i64 %t8376 to ptr
  %t8378 = musttail call fastcc i64 %t8377(i64 %t8373, i64 3, i64 %a0, i64 %t8360, i64 %t8368, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8378
else1783:
  %t8379 = call i64 @rt_car(i64 %t8368)
  ret i64 %t8379
}

define fastcc i64 @"scheme.base:code:read-all-from-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8384 = icmp eq i64 %argc, 1
  br i1 %t8384, label %argok1785, label %arityerr1784
arityerr1784:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1785:
  %t8385 = load i64, ptr @"scheme.base:rd-all"
  call void @rt_check_callable(i64 %t8385)
  %t8386 = and i64 %t8385, -8
  %t8387 = inttoptr i64 %t8386 to ptr
  %t8388 = load i64, ptr %t8387
  %t8389 = inttoptr i64 %t8388 to ptr
  %t8390 = musttail call fastcc i64 %t8389(i64 %t8385, i64 2, i64 %a0, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8390
}

define fastcc i64 @"scheme.base:code:read-all-from-string-ci"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8395 = icmp eq i64 %argc, 1
  br i1 %t8395, label %argok1787, label %arityerr1786
arityerr1786:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1787:
  %t8396 = load i64, ptr @"scheme.base:rd-all"
  call void @rt_check_callable(i64 %t8396)
  %t8397 = and i64 %t8396, -8
  %t8398 = inttoptr i64 %t8397 to ptr
  %t8399 = load i64, ptr %t8398
  %t8400 = inttoptr i64 %t8399 to ptr
  %t8401 = musttail call fastcc i64 %t8400(i64 %t8396, i64 2, i64 %a0, i64 257, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8401
}

define fastcc i64 @"scheme.base:code_1410"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8406 = icmp eq i64 %argc, 2
  br i1 %t8406, label %argok1789, label %arityerr1788
arityerr1788:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1789:
  %t8407 = load i64, ptr @"emit.internal:rd-fail?"
  %t8408 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t8407, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8409 = icmp ne i64 %t8408, 1
  br i1 %t8409, label %then1790, label %else1791
then1790:
  %t8410 = and i64 %self, -8
  %t8411 = inttoptr i64 %t8410 to ptr
  %t8412 = getelementptr i64, ptr %t8411, i64 1
  %t8413 = load i64, ptr %t8412
  %t8414 = and i64 %self, -8
  %t8415 = inttoptr i64 %t8414 to ptr
  %t8416 = getelementptr i64, ptr %t8415, i64 2
  %t8417 = load i64, ptr %t8416
  %t8418 = call i64 @rt_intern(ptr @.str.sym.53)
  %t8419 = call i64 @rt_cons(i64 %t8418, i64 %a0)
  %t8420 = load i64, ptr @"scheme.base:rd-report"
  call void @rt_check_callable(i64 %t8420)
  %t8421 = and i64 %t8420, -8
  %t8422 = inttoptr i64 %t8421 to ptr
  %t8423 = load i64, ptr %t8422
  %t8424 = inttoptr i64 %t8423 to ptr
  %t8425 = musttail call fastcc i64 %t8424(i64 %t8420, i64 3, i64 %t8413, i64 %t8417, i64 %t8419, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8425
else1791:
  %t8426 = and i64 %self, -8
  %t8427 = inttoptr i64 %t8426 to ptr
  %t8428 = getelementptr i64, ptr %t8427, i64 2
  %t8429 = load i64, ptr %t8428
  %t8430 = or i64 %a0, %t8429
  %t8431 = and i64 %t8430, 7
  %t8432 = icmp eq i64 %t8431, 0
  br i1 %t8432, label %fixfast1792, label %fixslow1793
fixfast1792:
  %t8433 = icmp slt i64 %a0, %t8429
  %t8434 = select i1 %t8433, i64 257, i64 1
  br label %fixmerge1794
fixslow1793:
  %t8435 = call i64 @rt_lt(i64 %a0, i64 %t8429)
  br label %fixmerge1794
fixmerge1794:
  %t8436 = phi i64 [ %t8434, %fixfast1792 ], [ %t8435, %fixslow1793 ]
  %t8437 = icmp ne i64 %t8436, 1
  br i1 %t8437, label %then1795, label %else1796
then1795:
  %t8438 = and i64 %self, -8
  %t8439 = inttoptr i64 %t8438 to ptr
  %t8440 = getelementptr i64, ptr %t8439, i64 3
  %t8441 = load i64, ptr %t8440
  %t8442 = load i64, ptr @"emit.internal:rd-state-child"
  %t8443 = call fastcc i64 @"emit.internal:code:rd-state-child"(i64 %t8442, i64 1, i64 %t8441, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8444 = and i64 %self, -8
  %t8445 = inttoptr i64 %t8444 to ptr
  %t8446 = getelementptr i64, ptr %t8445, i64 1
  %t8447 = load i64, ptr %t8446
  %t8448 = and i64 %self, -8
  %t8449 = inttoptr i64 %t8448 to ptr
  %t8450 = getelementptr i64, ptr %t8449, i64 2
  %t8451 = load i64, ptr %t8450
  %t8452 = load i64, ptr @"emit.internal:rd-datum"
  %t8453 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t8452, i64 4, i64 %t8447, i64 %t8451, i64 %a0, i64 %t8443, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8454 = load i64, ptr @"emit.internal:rd-finish"
  %t8455 = call fastcc i64 @"emit.internal:code:rd-finish"(i64 %t8454, i64 2, i64 %t8443, i64 %t8453, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8456 = call i64 @rt_cdr(i64 %t8455)
  %t8457 = load i64, ptr @"emit.internal:rd-fail?"
  %t8458 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t8457, i64 1, i64 %t8456, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8459 = icmp ne i64 %t8458, 1
  br i1 %t8459, label %then1797, label %else1798
then1797:
  %t8460 = and i64 %self, -8
  %t8461 = inttoptr i64 %t8460 to ptr
  %t8462 = getelementptr i64, ptr %t8461, i64 1
  %t8463 = load i64, ptr %t8462
  %t8464 = and i64 %self, -8
  %t8465 = inttoptr i64 %t8464 to ptr
  %t8466 = getelementptr i64, ptr %t8465, i64 2
  %t8467 = load i64, ptr %t8466
  %t8468 = load i64, ptr @"scheme.base:rd-report"
  call void @rt_check_callable(i64 %t8468)
  %t8469 = and i64 %t8468, -8
  %t8470 = inttoptr i64 %t8469 to ptr
  %t8471 = load i64, ptr %t8470
  %t8472 = inttoptr i64 %t8471 to ptr
  %t8473 = musttail call fastcc i64 %t8472(i64 %t8468, i64 3, i64 %t8463, i64 %t8467, i64 %t8455, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8473
else1798:
  %t8474 = and i64 %self, -8
  %t8475 = inttoptr i64 %t8474 to ptr
  %t8476 = getelementptr i64, ptr %t8475, i64 1
  %t8477 = load i64, ptr %t8476
  %t8478 = and i64 %self, -8
  %t8479 = inttoptr i64 %t8478 to ptr
  %t8480 = getelementptr i64, ptr %t8479, i64 2
  %t8481 = load i64, ptr %t8480
  %t8482 = call i64 @rt_cdr(i64 %t8455)
  %t8483 = and i64 %self, -8
  %t8484 = inttoptr i64 %t8483 to ptr
  %t8485 = getelementptr i64, ptr %t8484, i64 3
  %t8486 = load i64, ptr %t8485
  %t8487 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t8488 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t8487, i64 4, i64 %t8477, i64 %t8481, i64 %t8482, i64 %t8486, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8489 = call i64 @rt_car(i64 %t8455)
  %t8490 = call i64 @rt_cons(i64 %t8489, i64 %a1)
  %t8491 = musttail call fastcc i64 @"scheme.base:code_1410"(i64 %self, i64 2, i64 %t8488, i64 %t8490, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8491
else1796:
  %t8492 = load i64, ptr @"scheme.base:reverse"
  call void @rt_check_callable(i64 %t8492)
  %t8493 = and i64 %t8492, -8
  %t8494 = inttoptr i64 %t8493 to ptr
  %t8495 = load i64, ptr %t8494
  %t8496 = inttoptr i64 %t8495 to ptr
  %t8497 = musttail call fastcc i64 %t8496(i64 %t8492, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8497
}

define fastcc i64 @"scheme.base:code:rd-all"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8498 = icmp eq i64 %argc, 2
  br i1 %t8498, label %argok1800, label %arityerr1799
arityerr1799:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1800:
  %t8499 = call i64 @rt_string_length(i64 %a0)
  %t8500 = load i64, ptr @"emit.internal:rd-state"
  %t8501 = call fastcc i64 @"emit.internal:code:rd-state"(i64 %t8500, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8502 = call ptr @rt_alloc_words(i64 5)
  %t8503 = ptrtoint ptr %t8502 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1410" to i64), ptr %t8502
  %t8504 = or i64 %t8503, 4
  %t8505 = getelementptr i64, ptr %t8502, i64 1
  store i64 %a0, ptr %t8505
  %t8506 = getelementptr i64, ptr %t8502, i64 2
  store i64 %t8499, ptr %t8506
  %t8507 = getelementptr i64, ptr %t8502, i64 3
  store i64 %t8501, ptr %t8507
  %t8508 = getelementptr i64, ptr %t8502, i64 4
  store i64 %t8504, ptr %t8508
  %t8509 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t8510 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t8509, i64 4, i64 %a0, i64 %t8499, i64 0, i64 %t8501, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8511 = musttail call fastcc i64 @"scheme.base:code_1410"(i64 %t8504, i64 2, i64 %t8510, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8511
}

define fastcc i64 @"scheme.base:code:port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8516 = icmp eq i64 %argc, 1
  br i1 %t8516, label %argok1802, label %arityerr1801
arityerr1801:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1802:
  %t8517 = load i64, ptr @"emit.internal:%port-rtd"
  %t8518 = call fastcc i64 @"emit.internal:code:%port-rtd"(i64 %t8517, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8519 = call i64 @rt_record_of_type_p(i64 %a0, i64 %t8518)
  ret i64 %t8519
}

define fastcc i64 @"scheme.base:code:input-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8524 = icmp eq i64 %argc, 1
  br i1 %t8524, label %argok1804, label %arityerr1803
arityerr1803:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1804:
  %t8525 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t8525)
  %t8526 = and i64 %t8525, -8
  %t8527 = inttoptr i64 %t8526 to ptr
  %t8528 = load i64, ptr %t8527
  %t8529 = inttoptr i64 %t8528 to ptr
  %t8530 = call fastcc i64%t8529(i64 %t8525, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8531 = icmp ne i64 %t8530, 1
  br i1 %t8531, label %then1805, label %else1806
then1805:
  %t8532 = call i64 @rt_record_ref(i64 %a0, i64 8)
  ret i64 %t8532
else1806:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:output-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8537 = icmp eq i64 %argc, 1
  br i1 %t8537, label %argok1808, label %arityerr1807
arityerr1807:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1808:
  %t8538 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t8538)
  %t8539 = and i64 %t8538, -8
  %t8540 = inttoptr i64 %t8539 to ptr
  %t8541 = load i64, ptr %t8540
  %t8542 = inttoptr i64 %t8541 to ptr
  %t8543 = call fastcc i64%t8542(i64 %t8538, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8544 = icmp ne i64 %t8543, 1
  br i1 %t8544, label %then1809, label %else1810
then1809:
  %t8545 = call i64 @rt_record_ref(i64 %a0, i64 8)
  %t8546 = call i64 @rt_not(i64 %t8545)
  ret i64 %t8546
else1810:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:textual-port?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8551 = icmp eq i64 %argc, 1
  br i1 %t8551, label %argok1812, label %arityerr1811
arityerr1811:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1812:
  %t8552 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t8552)
  %t8553 = and i64 %t8552, -8
  %t8554 = inttoptr i64 %t8553 to ptr
  %t8555 = load i64, ptr %t8554
  %t8556 = inttoptr i64 %t8555 to ptr
  %t8557 = musttail call fastcc i64 %t8556(i64 %t8552, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8557
}

define fastcc i64 @"scheme.base:code:port-closed?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8562 = icmp eq i64 %argc, 1
  br i1 %t8562, label %argok1814, label %arityerr1813
arityerr1813:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1814:
  %t8563 = call i64 @rt_record_ref(i64 %a0, i64 40)
  ret i64 %t8563
}

define fastcc i64 @"scheme.base:code:input-port-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8568 = icmp eq i64 %argc, 1
  br i1 %t8568, label %argok1816, label %arityerr1815
arityerr1815:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1816:
  %t8569 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t8569)
  %t8570 = and i64 %t8569, -8
  %t8571 = inttoptr i64 %t8570 to ptr
  %t8572 = load i64, ptr %t8571
  %t8573 = inttoptr i64 %t8572 to ptr
  %t8574 = call fastcc i64%t8573(i64 %t8569, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8575 = icmp ne i64 %t8574, 1
  br i1 %t8575, label %then1817, label %else1818
then1817:
  %t8576 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8577 = call i64 @rt_not(i64 %t8576)
  ret i64 %t8577
else1818:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:output-port-open?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8582 = icmp eq i64 %argc, 1
  br i1 %t8582, label %argok1820, label %arityerr1819
arityerr1819:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1820:
  %t8583 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8583)
  %t8584 = and i64 %t8583, -8
  %t8585 = inttoptr i64 %t8584 to ptr
  %t8586 = load i64, ptr %t8585
  %t8587 = inttoptr i64 %t8586 to ptr
  %t8588 = call fastcc i64%t8587(i64 %t8583, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8589 = icmp ne i64 %t8588, 1
  br i1 %t8589, label %then1821, label %else1822
then1821:
  %t8590 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8591 = call i64 @rt_not(i64 %t8590)
  ret i64 %t8591
else1822:
  ret i64 1
}

define fastcc i64 @"scheme.base:code:%check-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8596 = icmp eq i64 %argc, 2
  br i1 %t8596, label %argok1824, label %arityerr1823
arityerr1823:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1824:
  %t8597 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t8597)
  %t8598 = and i64 %t8597, -8
  %t8599 = inttoptr i64 %t8598 to ptr
  %t8600 = load i64, ptr %t8599
  %t8601 = inttoptr i64 %t8600 to ptr
  %t8602 = call fastcc i64%t8601(i64 %t8597, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8603 = call i64 @rt_not(i64 %t8602)
  %t8604 = icmp ne i64 %t8603, 1
  br i1 %t8604, label %then1825, label %else1826
then1825:
  %t8605 = call i64 @rt_make_string(ptr @.str.lit.86, i64 17)
  %t8606 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8606)
  %t8607 = and i64 %t8606, -8
  %t8608 = inttoptr i64 %t8607 to ptr
  %t8609 = load i64, ptr %t8608
  %t8610 = inttoptr i64 %t8609 to ptr
  %t8611 = musttail call fastcc i64 %t8610(i64 %t8606, i64 3, i64 %a1, i64 %t8605, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8611
else1826:
  %t8612 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8613 = icmp ne i64 %t8612, 1
  br i1 %t8613, label %then1827, label %else1828
then1827:
  %t8614 = call i64 @rt_make_string(ptr @.str.lit.87, i64 14)
  %t8615 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8615)
  %t8616 = and i64 %t8615, -8
  %t8617 = inttoptr i64 %t8616 to ptr
  %t8618 = load i64, ptr %t8617
  %t8619 = inttoptr i64 %t8618 to ptr
  %t8620 = musttail call fastcc i64 %t8619(i64 %t8615, i64 3, i64 %a1, i64 %t8614, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8620
else1828:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:%input-port-arg"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8625 = icmp eq i64 %argc, 2
  br i1 %t8625, label %argok1830, label %arityerr1829
arityerr1829:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1830:
  %t8626 = call i64 @rt_null_p(i64 %a0)
  %t8627 = icmp ne i64 %t8626, 1
  br i1 %t8627, label %then1831, label %else1832
then1831:
  %t8628 = load i64, ptr @"scheme.base:current-input-port"
  call void @rt_check_callable(i64 %t8628)
  %t8629 = and i64 %t8628, -8
  %t8630 = inttoptr i64 %t8629 to ptr
  %t8631 = load i64, ptr %t8630
  %t8632 = inttoptr i64 %t8631 to ptr
  %t8633 = call fastcc i64%t8632(i64 %t8628, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8634 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8634)
  %t8635 = and i64 %t8634, -8
  %t8636 = inttoptr i64 %t8635 to ptr
  %t8637 = load i64, ptr %t8636
  %t8638 = inttoptr i64 %t8637 to ptr
  %t8639 = musttail call fastcc i64 %t8638(i64 %t8634, i64 2, i64 %t8633, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8639
else1832:
  %t8640 = call i64 @rt_cdr(i64 %a0)
  %t8641 = call i64 @rt_null_p(i64 %t8640)
  %t8642 = icmp ne i64 %t8641, 1
  br i1 %t8642, label %then1833, label %else1834
then1833:
  %t8643 = call i64 @rt_car(i64 %a0)
  %t8644 = load i64, ptr @"scheme.base:%check-input-port"
  call void @rt_check_callable(i64 %t8644)
  %t8645 = and i64 %t8644, -8
  %t8646 = inttoptr i64 %t8645 to ptr
  %t8647 = load i64, ptr %t8646
  %t8648 = inttoptr i64 %t8647 to ptr
  %t8649 = musttail call fastcc i64 %t8648(i64 %t8644, i64 2, i64 %t8643, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8649
else1834:
  %t8650 = call i64 @rt_make_string(ptr @.str.lit.88, i64 18)
  %t8651 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8651)
  %t8652 = and i64 %t8651, -8
  %t8653 = inttoptr i64 %t8652 to ptr
  %t8654 = load i64, ptr %t8653
  %t8655 = inttoptr i64 %t8654 to ptr
  %t8656 = musttail call fastcc i64 %t8655(i64 %t8651, i64 3, i64 %a1, i64 %t8650, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8656
}

define fastcc i64 @"scheme.base:code:%check-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8661 = icmp eq i64 %argc, 2
  br i1 %t8661, label %argok1836, label %arityerr1835
arityerr1835:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok1836:
  %t8662 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t8662)
  %t8663 = and i64 %t8662, -8
  %t8664 = inttoptr i64 %t8663 to ptr
  %t8665 = load i64, ptr %t8664
  %t8666 = inttoptr i64 %t8665 to ptr
  %t8667 = call fastcc i64%t8666(i64 %t8662, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8668 = call i64 @rt_not(i64 %t8667)
  %t8669 = icmp ne i64 %t8668, 1
  br i1 %t8669, label %then1837, label %else1838
then1837:
  %t8670 = call i64 @rt_make_string(ptr @.str.lit.89, i64 18)
  %t8671 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8671)
  %t8672 = and i64 %t8671, -8
  %t8673 = inttoptr i64 %t8672 to ptr
  %t8674 = load i64, ptr %t8673
  %t8675 = inttoptr i64 %t8674 to ptr
  %t8676 = musttail call fastcc i64 %t8675(i64 %t8671, i64 3, i64 %a1, i64 %t8670, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8676
else1838:
  %t8677 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t8678 = icmp ne i64 %t8677, 1
  br i1 %t8678, label %then1839, label %else1840
then1839:
  %t8679 = call i64 @rt_make_string(ptr @.str.lit.90, i64 14)
  %t8680 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t8680)
  %t8681 = and i64 %t8680, -8
  %t8682 = inttoptr i64 %t8681 to ptr
  %t8683 = load i64, ptr %t8682
  %t8684 = inttoptr i64 %t8683 to ptr
  %t8685 = musttail call fastcc i64 %t8684(i64 %t8680, i64 3, i64 %a1, i64 %t8679, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8685
else1840:
  ret i64 %a0
}

define fastcc i64 @"scheme.base:code:open-input-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8690 = icmp eq i64 %argc, 1
  br i1 %t8690, label %argok1842, label %arityerr1841
arityerr1841:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1842:
  %t8691 = load i64, ptr @"emit.internal:%make-port"
  %t8692 = musttail call fastcc i64 @"emit.internal:code:%make-port"(i64 %t8691, i64 6, i64 1, i64 257, i64 %a0, i64 0, i64 257, i64 1, i64 0, i64 0, ptr null)
  ret i64 %t8692
}

define fastcc i64 @"scheme.base:code:%port-at-eof?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8697 = icmp eq i64 %argc, 1
  br i1 %t8697, label %argok1844, label %arityerr1843
arityerr1843:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1844:
  %t8698 = call i64 @rt_record_ref(i64 %a0, i64 24)
  %t8699 = load i64, ptr @"emit.internal:%port-buf"
  %t8700 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8699, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8701 = call i64 @rt_string_length(i64 %t8700)
  %t8702 = or i64 %t8701, %t8698
  %t8703 = and i64 %t8702, 7
  %t8704 = icmp eq i64 %t8703, 0
  br i1 %t8704, label %fixfast1845, label %fixslow1846
fixfast1845:
  %t8705 = icmp slt i64 %t8701, %t8698
  %t8706 = select i1 %t8705, i64 257, i64 1
  br label %fixmerge1847
fixslow1846:
  %t8707 = call i64 @rt_lt(i64 %t8701, i64 %t8698)
  br label %fixmerge1847
fixmerge1847:
  %t8708 = phi i64 [ %t8706, %fixfast1845 ], [ %t8707, %fixslow1846 ]
  %t8709 = icmp ne i64 %t8708, 1
  br i1 %t8709, label %then1848, label %else1849
then1848:
  ret i64 257
else1849:
  %t8710 = or i64 %t8698, %t8701
  %t8711 = and i64 %t8710, 7
  %t8712 = icmp eq i64 %t8711, 0
  br i1 %t8712, label %fixfast1850, label %fixslow1851
fixfast1850:
  %t8713 = icmp eq i64 %t8698, %t8701
  %t8714 = select i1 %t8713, i64 257, i64 1
  br label %fixmerge1852
fixslow1851:
  %t8715 = call i64 @rt_num_eq(i64 %t8698, i64 %t8701)
  br label %fixmerge1852
fixmerge1852:
  %t8716 = phi i64 [ %t8714, %fixfast1850 ], [ %t8715, %fixslow1851 ]
  ret i64 %t8716
}

define fastcc i64 @"scheme.base:code:read-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8721 = icmp sge i64 %argc, 0
  br i1 %t8721, label %argok1854, label %arityerr1853
arityerr1853:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1854:
  %t8722 = call ptr @rt_alloc_words(i64 8)
  %t8723 = getelementptr i64, ptr %t8722, i64 0
  store i64 %a0, ptr %t8723
  %t8724 = getelementptr i64, ptr %t8722, i64 1
  store i64 %a1, ptr %t8724
  %t8725 = getelementptr i64, ptr %t8722, i64 2
  store i64 %a2, ptr %t8725
  %t8726 = getelementptr i64, ptr %t8722, i64 3
  store i64 %a3, ptr %t8726
  %t8727 = getelementptr i64, ptr %t8722, i64 4
  store i64 %a4, ptr %t8727
  %t8728 = getelementptr i64, ptr %t8722, i64 5
  store i64 %a5, ptr %t8728
  %t8729 = getelementptr i64, ptr %t8722, i64 6
  store i64 %a6, ptr %t8729
  %t8730 = getelementptr i64, ptr %t8722, i64 7
  store i64 %a7, ptr %t8730
  %t8731 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t8722, ptr %overflow)
  %t8732 = call i64 @rt_intern(ptr @.str.sym.91)
  %t8733 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8733)
  %t8734 = and i64 %t8733, -8
  %t8735 = inttoptr i64 %t8734 to ptr
  %t8736 = load i64, ptr %t8735
  %t8737 = inttoptr i64 %t8736 to ptr
  %t8738 = call fastcc i64%t8737(i64 %t8733, i64 2, i64 %t8731, i64 %t8732, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8739 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8739)
  %t8740 = and i64 %t8739, -8
  %t8741 = inttoptr i64 %t8740 to ptr
  %t8742 = load i64, ptr %t8741
  %t8743 = inttoptr i64 %t8742 to ptr
  %t8744 = call fastcc i64%t8743(i64 %t8739, i64 1, i64 %t8738, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8745 = icmp ne i64 %t8744, 1
  br i1 %t8745, label %then1855, label %else1856
then1855:
  %t8746 = call i64 @rt_eof_object()
  ret i64 %t8746
else1856:
  %t8747 = call i64 @rt_record_ref(i64 %t8738, i64 24)
  %t8748 = or i64 %t8747, 8
  %t8749 = and i64 %t8748, 7
  %t8750 = icmp eq i64 %t8749, 0
  br i1 %t8750, label %fixfast1857, label %fixslow1858
fixfast1857:
  %t8751 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8747, i64 8)
  %t8752 = extractvalue {i64, i1} %t8751, 0
  %t8753 = extractvalue {i64, i1} %t8751, 1
  br i1 %t8753, label %fixslow1858, label %fixmerge1859
fixslow1858:
  %t8754 = call i64 @rt_add(i64 %t8747, i64 8)
  br label %fixmerge1859
fixmerge1859:
  %t8755 = phi i64 [ %t8752, %fixfast1857 ], [ %t8754, %fixslow1858 ]
  %t8756 = call i64 @rt_record_set(i64 %t8738, i64 24, i64 %t8755)
  %t8757 = load i64, ptr @"emit.internal:%port-buf"
  %t8758 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8757, i64 1, i64 %t8738, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8759 = call i64 @rt_string_ref(i64 %t8758, i64 %t8747)
  ret i64 %t8759
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8760 = call i64 @rt_intern(ptr @.str.sym.91)
  %t8761 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8761)
  %t8762 = and i64 %t8761, -8
  %t8763 = inttoptr i64 %t8762 to ptr
  %t8764 = load i64, ptr %t8763
  %t8765 = inttoptr i64 %t8764 to ptr
  %t8766 = call fastcc i64%t8765(i64 %t8761, i64 2, i64 2, i64 %t8760, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8767 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8767)
  %t8768 = and i64 %t8767, -8
  %t8769 = inttoptr i64 %t8768 to ptr
  %t8770 = load i64, ptr %t8769
  %t8771 = inttoptr i64 %t8770 to ptr
  %t8772 = call fastcc i64%t8771(i64 %t8767, i64 1, i64 %t8766, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8773 = icmp ne i64 %t8772, 1
  br i1 %t8773, label %then1860, label %else1861
then1860:
  %t8774 = call i64 @rt_eof_object()
  ret i64 %t8774
else1861:
  %t8775 = call i64 @rt_record_ref(i64 %t8766, i64 24)
  %t8776 = or i64 %t8775, 8
  %t8777 = and i64 %t8776, 7
  %t8778 = icmp eq i64 %t8777, 0
  br i1 %t8778, label %fixfast1862, label %fixslow1863
fixfast1862:
  %t8779 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t8775, i64 8)
  %t8780 = extractvalue {i64, i1} %t8779, 0
  %t8781 = extractvalue {i64, i1} %t8779, 1
  br i1 %t8781, label %fixslow1863, label %fixmerge1864
fixslow1863:
  %t8782 = call i64 @rt_add(i64 %t8775, i64 8)
  br label %fixmerge1864
fixmerge1864:
  %t8783 = phi i64 [ %t8780, %fixfast1862 ], [ %t8782, %fixslow1863 ]
  %t8784 = call i64 @rt_record_set(i64 %t8766, i64 24, i64 %t8783)
  %t8785 = load i64, ptr @"emit.internal:%port-buf"
  %t8786 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8785, i64 1, i64 %t8766, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8787 = call i64 @rt_string_ref(i64 %t8786, i64 %t8775)
  ret i64 %t8787
}

define fastcc i64 @"scheme.base:code:peek-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8792 = icmp sge i64 %argc, 0
  br i1 %t8792, label %argok1866, label %arityerr1865
arityerr1865:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1866:
  %t8793 = call ptr @rt_alloc_words(i64 8)
  %t8794 = getelementptr i64, ptr %t8793, i64 0
  store i64 %a0, ptr %t8794
  %t8795 = getelementptr i64, ptr %t8793, i64 1
  store i64 %a1, ptr %t8795
  %t8796 = getelementptr i64, ptr %t8793, i64 2
  store i64 %a2, ptr %t8796
  %t8797 = getelementptr i64, ptr %t8793, i64 3
  store i64 %a3, ptr %t8797
  %t8798 = getelementptr i64, ptr %t8793, i64 4
  store i64 %a4, ptr %t8798
  %t8799 = getelementptr i64, ptr %t8793, i64 5
  store i64 %a5, ptr %t8799
  %t8800 = getelementptr i64, ptr %t8793, i64 6
  store i64 %a6, ptr %t8800
  %t8801 = getelementptr i64, ptr %t8793, i64 7
  store i64 %a7, ptr %t8801
  %t8802 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t8793, ptr %overflow)
  %t8803 = call i64 @rt_intern(ptr @.str.sym.92)
  %t8804 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8804)
  %t8805 = and i64 %t8804, -8
  %t8806 = inttoptr i64 %t8805 to ptr
  %t8807 = load i64, ptr %t8806
  %t8808 = inttoptr i64 %t8807 to ptr
  %t8809 = call fastcc i64%t8808(i64 %t8804, i64 2, i64 %t8802, i64 %t8803, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8810 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8810)
  %t8811 = and i64 %t8810, -8
  %t8812 = inttoptr i64 %t8811 to ptr
  %t8813 = load i64, ptr %t8812
  %t8814 = inttoptr i64 %t8813 to ptr
  %t8815 = call fastcc i64%t8814(i64 %t8810, i64 1, i64 %t8809, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8816 = icmp ne i64 %t8815, 1
  br i1 %t8816, label %then1867, label %else1868
then1867:
  %t8817 = call i64 @rt_eof_object()
  ret i64 %t8817
else1868:
  %t8818 = load i64, ptr @"emit.internal:%port-buf"
  %t8819 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8818, i64 1, i64 %t8809, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8820 = call i64 @rt_record_ref(i64 %t8809, i64 24)
  %t8821 = call i64 @rt_string_ref(i64 %t8819, i64 %t8820)
  ret i64 %t8821
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cpeek-char"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8822 = call i64 @rt_intern(ptr @.str.sym.92)
  %t8823 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8823)
  %t8824 = and i64 %t8823, -8
  %t8825 = inttoptr i64 %t8824 to ptr
  %t8826 = load i64, ptr %t8825
  %t8827 = inttoptr i64 %t8826 to ptr
  %t8828 = call fastcc i64%t8827(i64 %t8823, i64 2, i64 2, i64 %t8822, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8829 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8829)
  %t8830 = and i64 %t8829, -8
  %t8831 = inttoptr i64 %t8830 to ptr
  %t8832 = load i64, ptr %t8831
  %t8833 = inttoptr i64 %t8832 to ptr
  %t8834 = call fastcc i64%t8833(i64 %t8829, i64 1, i64 %t8828, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8835 = icmp ne i64 %t8834, 1
  br i1 %t8835, label %then1869, label %else1870
then1869:
  %t8836 = call i64 @rt_eof_object()
  ret i64 %t8836
else1870:
  %t8837 = load i64, ptr @"emit.internal:%port-buf"
  %t8838 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8837, i64 1, i64 %t8828, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8839 = call i64 @rt_record_ref(i64 %t8828, i64 24)
  %t8840 = call i64 @rt_string_ref(i64 %t8838, i64 %t8839)
  ret i64 %t8840
}

define fastcc i64 @"scheme.base:code_1459"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8845 = icmp eq i64 %argc, 1
  br i1 %t8845, label %argok1872, label %arityerr1871
arityerr1871:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1872:
  %t8846 = and i64 %self, -8
  %t8847 = inttoptr i64 %t8846 to ptr
  %t8848 = getelementptr i64, ptr %t8847, i64 1
  %t8849 = load i64, ptr %t8848
  %t8850 = or i64 %t8849, %a0
  %t8851 = and i64 %t8850, 7
  %t8852 = icmp eq i64 %t8851, 0
  br i1 %t8852, label %fixfast1873, label %fixslow1874
fixfast1873:
  %t8853 = icmp slt i64 %t8849, %a0
  %t8854 = select i1 %t8853, i64 257, i64 1
  br label %fixmerge1875
fixslow1874:
  %t8855 = call i64 @rt_lt(i64 %t8849, i64 %a0)
  br label %fixmerge1875
fixmerge1875:
  %t8856 = phi i64 [ %t8854, %fixfast1873 ], [ %t8855, %fixslow1874 ]
  %t8857 = icmp ne i64 %t8856, 1
  br i1 %t8857, label %then1876, label %else1877
then1876:
  br label %merge1878
else1877:
  %t8858 = or i64 %a0, %t8849
  %t8859 = and i64 %t8858, 7
  %t8860 = icmp eq i64 %t8859, 0
  br i1 %t8860, label %fixfast1879, label %fixslow1880
fixfast1879:
  %t8861 = icmp eq i64 %a0, %t8849
  %t8862 = select i1 %t8861, i64 257, i64 1
  br label %fixmerge1881
fixslow1880:
  %t8863 = call i64 @rt_num_eq(i64 %a0, i64 %t8849)
  br label %fixmerge1881
fixmerge1881:
  %t8864 = phi i64 [ %t8862, %fixfast1879 ], [ %t8863, %fixslow1880 ]
  br label %merge1878
merge1878:
  %t8865 = phi i64 [ 257, %then1876 ], [ %t8864, %fixmerge1881 ]
  %t8866 = icmp ne i64 %t8865, 1
  br i1 %t8866, label %then1882, label %else1883
then1882:
  %t8867 = and i64 %self, -8
  %t8868 = inttoptr i64 %t8867 to ptr
  %t8869 = getelementptr i64, ptr %t8868, i64 2
  %t8870 = load i64, ptr %t8869
  %t8871 = call i64 @rt_record_ref(i64 %t8870, i64 24)
  %t8872 = and i64 %self, -8
  %t8873 = inttoptr i64 %t8872 to ptr
  %t8874 = getelementptr i64, ptr %t8873, i64 2
  %t8875 = load i64, ptr %t8874
  %t8876 = and i64 %self, -8
  %t8877 = inttoptr i64 %t8876 to ptr
  %t8878 = getelementptr i64, ptr %t8877, i64 1
  %t8879 = load i64, ptr %t8878
  %t8880 = call i64 @rt_record_set(i64 %t8875, i64 24, i64 %t8879)
  %t8881 = and i64 %self, -8
  %t8882 = inttoptr i64 %t8881 to ptr
  %t8883 = getelementptr i64, ptr %t8882, i64 3
  %t8884 = load i64, ptr %t8883
  %t8885 = and i64 %self, -8
  %t8886 = inttoptr i64 %t8885 to ptr
  %t8887 = getelementptr i64, ptr %t8886, i64 1
  %t8888 = load i64, ptr %t8887
  %t8889 = call i64 @rt_substring(i64 %t8884, i64 %t8871, i64 %t8888)
  ret i64 %t8889
else1883:
  %t8890 = and i64 %self, -8
  %t8891 = inttoptr i64 %t8890 to ptr
  %t8892 = getelementptr i64, ptr %t8891, i64 3
  %t8893 = load i64, ptr %t8892
  %t8894 = call i64 @rt_string_ref(i64 %t8893, i64 %a0)
  %t8895 = load i64, ptr @"scheme.base:char=?"
  call void @rt_check_callable(i64 %t8895)
  %t8896 = and i64 %t8895, -8
  %t8897 = inttoptr i64 %t8896 to ptr
  %t8898 = load i64, ptr %t8897
  %t8899 = inttoptr i64 %t8898 to ptr
  %t8900 = call fastcc i64%t8899(i64 %t8895, i64 2, i64 %t8894, i64 2569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8901 = icmp ne i64 %t8900, 1
  br i1 %t8901, label %then1884, label %else1885
then1884:
  %t8902 = and i64 %self, -8
  %t8903 = inttoptr i64 %t8902 to ptr
  %t8904 = getelementptr i64, ptr %t8903, i64 2
  %t8905 = load i64, ptr %t8904
  %t8906 = call i64 @rt_record_ref(i64 %t8905, i64 24)
  %t8907 = and i64 %self, -8
  %t8908 = inttoptr i64 %t8907 to ptr
  %t8909 = getelementptr i64, ptr %t8908, i64 2
  %t8910 = load i64, ptr %t8909
  %t8911 = or i64 %a0, 8
  %t8912 = and i64 %t8911, 7
  %t8913 = icmp eq i64 %t8912, 0
  br i1 %t8913, label %fixfast1886, label %fixslow1887
fixfast1886:
  %t8914 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t8915 = extractvalue {i64, i1} %t8914, 0
  %t8916 = extractvalue {i64, i1} %t8914, 1
  br i1 %t8916, label %fixslow1887, label %fixmerge1888
fixslow1887:
  %t8917 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1888
fixmerge1888:
  %t8918 = phi i64 [ %t8915, %fixfast1886 ], [ %t8917, %fixslow1887 ]
  %t8919 = call i64 @rt_record_set(i64 %t8910, i64 24, i64 %t8918)
  %t8920 = and i64 %self, -8
  %t8921 = inttoptr i64 %t8920 to ptr
  %t8922 = getelementptr i64, ptr %t8921, i64 3
  %t8923 = load i64, ptr %t8922
  %t8924 = call i64 @rt_substring(i64 %t8923, i64 %t8906, i64 %a0)
  ret i64 %t8924
else1885:
  %t8925 = or i64 %a0, 8
  %t8926 = and i64 %t8925, 7
  %t8927 = icmp eq i64 %t8926, 0
  br i1 %t8927, label %fixfast1889, label %fixslow1890
fixfast1889:
  %t8928 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t8929 = extractvalue {i64, i1} %t8928, 0
  %t8930 = extractvalue {i64, i1} %t8928, 1
  br i1 %t8930, label %fixslow1890, label %fixmerge1891
fixslow1890:
  %t8931 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge1891
fixmerge1891:
  %t8932 = phi i64 [ %t8929, %fixfast1889 ], [ %t8931, %fixslow1890 ]
  %t8933 = musttail call fastcc i64 @"scheme.base:code_1459"(i64 %self, i64 1, i64 %t8932, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8933
}

define fastcc i64 @"scheme.base:code:read-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8934 = icmp sge i64 %argc, 0
  br i1 %t8934, label %argok1893, label %arityerr1892
arityerr1892:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1893:
  %t8935 = call ptr @rt_alloc_words(i64 8)
  %t8936 = getelementptr i64, ptr %t8935, i64 0
  store i64 %a0, ptr %t8936
  %t8937 = getelementptr i64, ptr %t8935, i64 1
  store i64 %a1, ptr %t8937
  %t8938 = getelementptr i64, ptr %t8935, i64 2
  store i64 %a2, ptr %t8938
  %t8939 = getelementptr i64, ptr %t8935, i64 3
  store i64 %a3, ptr %t8939
  %t8940 = getelementptr i64, ptr %t8935, i64 4
  store i64 %a4, ptr %t8940
  %t8941 = getelementptr i64, ptr %t8935, i64 5
  store i64 %a5, ptr %t8941
  %t8942 = getelementptr i64, ptr %t8935, i64 6
  store i64 %a6, ptr %t8942
  %t8943 = getelementptr i64, ptr %t8935, i64 7
  store i64 %a7, ptr %t8943
  %t8944 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t8935, ptr %overflow)
  %t8945 = call i64 @rt_intern(ptr @.str.sym.93)
  %t8946 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8946)
  %t8947 = and i64 %t8946, -8
  %t8948 = inttoptr i64 %t8947 to ptr
  %t8949 = load i64, ptr %t8948
  %t8950 = inttoptr i64 %t8949 to ptr
  %t8951 = call fastcc i64%t8950(i64 %t8946, i64 2, i64 %t8944, i64 %t8945, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8952 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8952)
  %t8953 = and i64 %t8952, -8
  %t8954 = inttoptr i64 %t8953 to ptr
  %t8955 = load i64, ptr %t8954
  %t8956 = inttoptr i64 %t8955 to ptr
  %t8957 = call fastcc i64%t8956(i64 %t8952, i64 1, i64 %t8951, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8958 = icmp ne i64 %t8957, 1
  br i1 %t8958, label %then1894, label %else1895
then1894:
  %t8959 = call i64 @rt_eof_object()
  ret i64 %t8959
else1895:
  %t8960 = load i64, ptr @"emit.internal:%port-buf"
  %t8961 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8960, i64 1, i64 %t8951, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8962 = call i64 @rt_string_length(i64 %t8961)
  %t8963 = call ptr @rt_alloc_words(i64 5)
  %t8964 = ptrtoint ptr %t8963 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1459" to i64), ptr %t8963
  %t8965 = or i64 %t8964, 4
  %t8966 = getelementptr i64, ptr %t8963, i64 1
  store i64 %t8962, ptr %t8966
  %t8967 = getelementptr i64, ptr %t8963, i64 2
  store i64 %t8951, ptr %t8967
  %t8968 = getelementptr i64, ptr %t8963, i64 3
  store i64 %t8961, ptr %t8968
  %t8969 = getelementptr i64, ptr %t8963, i64 4
  store i64 %t8965, ptr %t8969
  %t8970 = call i64 @rt_record_ref(i64 %t8951, i64 24)
  %t8971 = musttail call fastcc i64 @"scheme.base:code_1459"(i64 %t8965, i64 1, i64 %t8970, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8971
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-line"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t8972 = call i64 @rt_intern(ptr @.str.sym.93)
  %t8973 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t8973)
  %t8974 = and i64 %t8973, -8
  %t8975 = inttoptr i64 %t8974 to ptr
  %t8976 = load i64, ptr %t8975
  %t8977 = inttoptr i64 %t8976 to ptr
  %t8978 = call fastcc i64%t8977(i64 %t8973, i64 2, i64 2, i64 %t8972, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8979 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t8979)
  %t8980 = and i64 %t8979, -8
  %t8981 = inttoptr i64 %t8980 to ptr
  %t8982 = load i64, ptr %t8981
  %t8983 = inttoptr i64 %t8982 to ptr
  %t8984 = call fastcc i64%t8983(i64 %t8979, i64 1, i64 %t8978, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8985 = icmp ne i64 %t8984, 1
  br i1 %t8985, label %then1896, label %else1897
then1896:
  %t8986 = call i64 @rt_eof_object()
  ret i64 %t8986
else1897:
  %t8987 = load i64, ptr @"emit.internal:%port-buf"
  %t8988 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t8987, i64 1, i64 %t8978, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t8989 = call i64 @rt_string_length(i64 %t8988)
  %t8990 = call ptr @rt_alloc_words(i64 5)
  %t8991 = ptrtoint ptr %t8990 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1459" to i64), ptr %t8990
  %t8992 = or i64 %t8991, 4
  %t8993 = getelementptr i64, ptr %t8990, i64 1
  store i64 %t8989, ptr %t8993
  %t8994 = getelementptr i64, ptr %t8990, i64 2
  store i64 %t8978, ptr %t8994
  %t8995 = getelementptr i64, ptr %t8990, i64 3
  store i64 %t8988, ptr %t8995
  %t8996 = getelementptr i64, ptr %t8990, i64 4
  store i64 %t8992, ptr %t8996
  %t8997 = call i64 @rt_record_ref(i64 %t8978, i64 24)
  %t8998 = musttail call fastcc i64 @"scheme.base:code_1459"(i64 %t8992, i64 1, i64 %t8997, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t8998
}

define fastcc i64 @"scheme.base:code:read-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9003 = icmp sge i64 %argc, 1
  br i1 %t9003, label %argok1899, label %arityerr1898
arityerr1898:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1899:
  %t9004 = call ptr @rt_alloc_words(i64 8)
  %t9005 = getelementptr i64, ptr %t9004, i64 0
  store i64 %a0, ptr %t9005
  %t9006 = getelementptr i64, ptr %t9004, i64 1
  store i64 %a1, ptr %t9006
  %t9007 = getelementptr i64, ptr %t9004, i64 2
  store i64 %a2, ptr %t9007
  %t9008 = getelementptr i64, ptr %t9004, i64 3
  store i64 %a3, ptr %t9008
  %t9009 = getelementptr i64, ptr %t9004, i64 4
  store i64 %a4, ptr %t9009
  %t9010 = getelementptr i64, ptr %t9004, i64 5
  store i64 %a5, ptr %t9010
  %t9011 = getelementptr i64, ptr %t9004, i64 6
  store i64 %a6, ptr %t9011
  %t9012 = getelementptr i64, ptr %t9004, i64 7
  store i64 %a7, ptr %t9012
  %t9013 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %t9004, ptr %overflow)
  %t9014 = call i64 @rt_intern(ptr @.str.sym.94)
  %t9015 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t9015)
  %t9016 = and i64 %t9015, -8
  %t9017 = inttoptr i64 %t9016 to ptr
  %t9018 = load i64, ptr %t9017
  %t9019 = inttoptr i64 %t9018 to ptr
  %t9020 = call fastcc i64%t9019(i64 %t9015, i64 2, i64 %t9013, i64 %t9014, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9021 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t9021)
  %t9022 = and i64 %t9021, -8
  %t9023 = inttoptr i64 %t9022 to ptr
  %t9024 = load i64, ptr %t9023
  %t9025 = inttoptr i64 %t9024 to ptr
  %t9026 = call fastcc i64%t9025(i64 %t9021, i64 1, i64 %t9020, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9027 = icmp ne i64 %t9026, 1
  br i1 %t9027, label %then1900, label %else1901
then1900:
  %t9028 = call i64 @rt_eof_object()
  ret i64 %t9028
else1901:
  %t9029 = load i64, ptr @"emit.internal:%port-buf"
  %t9030 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t9029, i64 1, i64 %t9020, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9031 = call i64 @rt_string_length(i64 %t9030)
  %t9032 = call i64 @rt_record_ref(i64 %t9020, i64 24)
  %t9033 = or i64 %t9032, %a0
  %t9034 = and i64 %t9033, 7
  %t9035 = icmp eq i64 %t9034, 0
  br i1 %t9035, label %fixfast1902, label %fixslow1903
fixfast1902:
  %t9036 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9032, i64 %a0)
  %t9037 = extractvalue {i64, i1} %t9036, 0
  %t9038 = extractvalue {i64, i1} %t9036, 1
  br i1 %t9038, label %fixslow1903, label %fixmerge1904
fixslow1903:
  %t9039 = call i64 @rt_add(i64 %t9032, i64 %a0)
  br label %fixmerge1904
fixmerge1904:
  %t9040 = phi i64 [ %t9037, %fixfast1902 ], [ %t9039, %fixslow1903 ]
  %t9041 = or i64 %t9031, %t9040
  %t9042 = and i64 %t9041, 7
  %t9043 = icmp eq i64 %t9042, 0
  br i1 %t9043, label %fixfast1905, label %fixslow1906
fixfast1905:
  %t9044 = icmp slt i64 %t9031, %t9040
  %t9045 = select i1 %t9044, i64 257, i64 1
  br label %fixmerge1907
fixslow1906:
  %t9046 = call i64 @rt_lt(i64 %t9031, i64 %t9040)
  br label %fixmerge1907
fixmerge1907:
  %t9047 = phi i64 [ %t9045, %fixfast1905 ], [ %t9046, %fixslow1906 ]
  %t9048 = icmp ne i64 %t9047, 1
  br i1 %t9048, label %then1908, label %else1909
then1908:
  br label %merge1910
else1909:
  %t9049 = or i64 %t9032, %a0
  %t9050 = and i64 %t9049, 7
  %t9051 = icmp eq i64 %t9050, 0
  br i1 %t9051, label %fixfast1911, label %fixslow1912
fixfast1911:
  %t9052 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9032, i64 %a0)
  %t9053 = extractvalue {i64, i1} %t9052, 0
  %t9054 = extractvalue {i64, i1} %t9052, 1
  br i1 %t9054, label %fixslow1912, label %fixmerge1913
fixslow1912:
  %t9055 = call i64 @rt_add(i64 %t9032, i64 %a0)
  br label %fixmerge1913
fixmerge1913:
  %t9056 = phi i64 [ %t9053, %fixfast1911 ], [ %t9055, %fixslow1912 ]
  br label %merge1910
merge1910:
  %t9057 = phi i64 [ %t9031, %then1908 ], [ %t9056, %fixmerge1913 ]
  %t9058 = call i64 @rt_record_set(i64 %t9020, i64 24, i64 %t9057)
  %t9059 = call i64 @rt_substring(i64 %t9030, i64 %t9032, i64 %t9057)
  ret i64 %t9059
}

define fastcc i64 @"min-entry:$scheme.base$ccode$cread-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9060 = call i64 @rt_intern(ptr @.str.sym.94)
  %t9061 = load i64, ptr @"scheme.base:%input-port-arg"
  call void @rt_check_callable(i64 %t9061)
  %t9062 = and i64 %t9061, -8
  %t9063 = inttoptr i64 %t9062 to ptr
  %t9064 = load i64, ptr %t9063
  %t9065 = inttoptr i64 %t9064 to ptr
  %t9066 = call fastcc i64%t9065(i64 %t9061, i64 2, i64 2, i64 %t9060, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9067 = load i64, ptr @"scheme.base:%port-at-eof?"
  call void @rt_check_callable(i64 %t9067)
  %t9068 = and i64 %t9067, -8
  %t9069 = inttoptr i64 %t9068 to ptr
  %t9070 = load i64, ptr %t9069
  %t9071 = inttoptr i64 %t9070 to ptr
  %t9072 = call fastcc i64%t9071(i64 %t9067, i64 1, i64 %t9066, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9073 = icmp ne i64 %t9072, 1
  br i1 %t9073, label %then1914, label %else1915
then1914:
  %t9074 = call i64 @rt_eof_object()
  ret i64 %t9074
else1915:
  %t9075 = load i64, ptr @"emit.internal:%port-buf"
  %t9076 = call fastcc i64 @"emit.internal:code:%port-buf"(i64 %t9075, i64 1, i64 %t9066, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9077 = call i64 @rt_string_length(i64 %t9076)
  %t9078 = call i64 @rt_record_ref(i64 %t9066, i64 24)
  %t9079 = or i64 %t9078, %a0
  %t9080 = and i64 %t9079, 7
  %t9081 = icmp eq i64 %t9080, 0
  br i1 %t9081, label %fixfast1916, label %fixslow1917
fixfast1916:
  %t9082 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9078, i64 %a0)
  %t9083 = extractvalue {i64, i1} %t9082, 0
  %t9084 = extractvalue {i64, i1} %t9082, 1
  br i1 %t9084, label %fixslow1917, label %fixmerge1918
fixslow1917:
  %t9085 = call i64 @rt_add(i64 %t9078, i64 %a0)
  br label %fixmerge1918
fixmerge1918:
  %t9086 = phi i64 [ %t9083, %fixfast1916 ], [ %t9085, %fixslow1917 ]
  %t9087 = or i64 %t9077, %t9086
  %t9088 = and i64 %t9087, 7
  %t9089 = icmp eq i64 %t9088, 0
  br i1 %t9089, label %fixfast1919, label %fixslow1920
fixfast1919:
  %t9090 = icmp slt i64 %t9077, %t9086
  %t9091 = select i1 %t9090, i64 257, i64 1
  br label %fixmerge1921
fixslow1920:
  %t9092 = call i64 @rt_lt(i64 %t9077, i64 %t9086)
  br label %fixmerge1921
fixmerge1921:
  %t9093 = phi i64 [ %t9091, %fixfast1919 ], [ %t9092, %fixslow1920 ]
  %t9094 = icmp ne i64 %t9093, 1
  br i1 %t9094, label %then1922, label %else1923
then1922:
  br label %merge1924
else1923:
  %t9095 = or i64 %t9078, %a0
  %t9096 = and i64 %t9095, 7
  %t9097 = icmp eq i64 %t9096, 0
  br i1 %t9097, label %fixfast1925, label %fixslow1926
fixfast1925:
  %t9098 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t9078, i64 %a0)
  %t9099 = extractvalue {i64, i1} %t9098, 0
  %t9100 = extractvalue {i64, i1} %t9098, 1
  br i1 %t9100, label %fixslow1926, label %fixmerge1927
fixslow1926:
  %t9101 = call i64 @rt_add(i64 %t9078, i64 %a0)
  br label %fixmerge1927
fixmerge1927:
  %t9102 = phi i64 [ %t9099, %fixfast1925 ], [ %t9101, %fixslow1926 ]
  br label %merge1924
merge1924:
  %t9103 = phi i64 [ %t9077, %then1922 ], [ %t9102, %fixmerge1927 ]
  %t9104 = call i64 @rt_record_set(i64 %t9066, i64 24, i64 %t9103)
  %t9105 = call i64 @rt_substring(i64 %t9076, i64 %t9078, i64 %t9103)
  ret i64 %t9105
}

define fastcc i64 @"scheme.base:code:open-output-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9110 = icmp eq i64 %argc, 0
  br i1 %t9110, label %argok1929, label %arityerr1928
arityerr1928:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1929:
  %t9111 = call i64 @rt_port_open_output_string()
  %t9112 = icmp ne i64 %t9111, 1
  br i1 %t9112, label %then1930, label %else1931
then1930:
  %t9113 = load i64, ptr @"emit.internal:%make-port"
  %t9114 = musttail call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9113, i64 6, i64 %t9111, i64 1, i64 1, i64 0, i64 257, i64 1, i64 0, i64 0, ptr null)
  ret i64 %t9114
else1931:
  %t9115 = call i64 @rt_intern(ptr @.str.sym.95)
  %t9116 = call i64 @rt_make_string(ptr @.str.lit.96, i64 33)
  %t9117 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9117)
  %t9118 = and i64 %t9117, -8
  %t9119 = inttoptr i64 %t9118 to ptr
  %t9120 = load i64, ptr %t9119
  %t9121 = inttoptr i64 %t9120 to ptr
  %t9122 = musttail call fastcc i64 %t9121(i64 %t9117, i64 2, i64 %t9115, i64 %t9116, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9122
}

define fastcc i64 @"scheme.base:code:get-output-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9127 = icmp eq i64 %argc, 1
  br i1 %t9127, label %argok1933, label %arityerr1932
arityerr1932:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1933:
  %t9128 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t9128)
  %t9129 = and i64 %t9128, -8
  %t9130 = inttoptr i64 %t9129 to ptr
  %t9131 = load i64, ptr %t9130
  %t9132 = inttoptr i64 %t9131 to ptr
  %t9133 = call fastcc i64%t9132(i64 %t9128, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9134 = call i64 @rt_not(i64 %t9133)
  %t9135 = icmp ne i64 %t9134, 1
  br i1 %t9135, label %then1934, label %else1935
then1934:
  %t9136 = call i64 @rt_intern(ptr @.str.sym.97)
  %t9137 = call i64 @rt_make_string(ptr @.str.lit.98, i64 18)
  %t9138 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9138)
  %t9139 = and i64 %t9138, -8
  %t9140 = inttoptr i64 %t9139 to ptr
  %t9141 = load i64, ptr %t9140
  %t9142 = inttoptr i64 %t9141 to ptr
  %t9143 = musttail call fastcc i64 %t9142(i64 %t9138, i64 3, i64 %t9136, i64 %t9137, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9143
else1935:
  %t9144 = call i64 @rt_record_ref(i64 %a0, i64 32)
  %t9145 = call i64 @rt_not(i64 %t9144)
  %t9146 = icmp ne i64 %t9145, 1
  br i1 %t9146, label %then1936, label %else1937
then1936:
  %t9147 = call i64 @rt_intern(ptr @.str.sym.97)
  %t9148 = call i64 @rt_make_string(ptr @.str.lit.99, i64 17)
  %t9149 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9149)
  %t9150 = and i64 %t9149, -8
  %t9151 = inttoptr i64 %t9150 to ptr
  %t9152 = load i64, ptr %t9151
  %t9153 = inttoptr i64 %t9152 to ptr
  %t9154 = musttail call fastcc i64 %t9153(i64 %t9149, i64 3, i64 %t9147, i64 %t9148, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9154
else1937:
  %t9155 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t9156 = call i64 @rt_port_get_output_string(i64 %t9155)
  ret i64 %t9156
}

define fastcc i64 @"scheme.base:code:flush-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9161 = icmp eq i64 %argc, 1
  br i1 %t9161, label %argok1939, label %arityerr1938
arityerr1938:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1939:
  %t9162 = call i64 @rt_intern(ptr @.str.sym.100)
  %t9163 = load i64, ptr @"scheme.base:%check-output-port"
  call void @rt_check_callable(i64 %t9163)
  %t9164 = and i64 %t9163, -8
  %t9165 = inttoptr i64 %t9164 to ptr
  %t9166 = load i64, ptr %t9165
  %t9167 = inttoptr i64 %t9166 to ptr
  %t9168 = call fastcc i64%t9167(i64 %t9163, i64 2, i64 %a0, i64 %t9162, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9169 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t9170 = call i64 @rt_port_flush(i64 %t9169)
  ret i64 %t9170
}

define fastcc i64 @"scheme.base:code:close-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9175 = icmp eq i64 %argc, 1
  br i1 %t9175, label %argok1941, label %arityerr1940
arityerr1940:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1941:
  %t9176 = load i64, ptr @"scheme.base:port?"
  call void @rt_check_callable(i64 %t9176)
  %t9177 = and i64 %t9176, -8
  %t9178 = inttoptr i64 %t9177 to ptr
  %t9179 = load i64, ptr %t9178
  %t9180 = inttoptr i64 %t9179 to ptr
  %t9181 = call fastcc i64%t9180(i64 %t9176, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9182 = call i64 @rt_not(i64 %t9181)
  %t9183 = icmp ne i64 %t9182, 1
  br i1 %t9183, label %then1942, label %else1943
then1942:
  %t9184 = call i64 @rt_intern(ptr @.str.sym.101)
  %t9185 = call i64 @rt_make_string(ptr @.str.lit.102, i64 10)
  %t9186 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9186)
  %t9187 = and i64 %t9186, -8
  %t9188 = inttoptr i64 %t9187 to ptr
  %t9189 = load i64, ptr %t9188
  %t9190 = inttoptr i64 %t9189 to ptr
  %t9191 = musttail call fastcc i64 %t9190(i64 %t9186, i64 3, i64 %t9184, i64 %t9185, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9191
else1943:
  %t9192 = call i64 @rt_record_ref(i64 %a0, i64 40)
  %t9193 = icmp ne i64 %t9192, 1
  br i1 %t9193, label %then1944, label %else1945
then1944:
  %t9194 = icmp ne i64 1, 1
  br i1 %t9194, label %then1946, label %else1947
then1946:
  ret i64 1
else1947:
  ret i64 17
else1945:
  %t9195 = call i64 @rt_record_ref(i64 %a0, i64 8)
  %t9196 = call i64 @rt_not(i64 %t9195)
  %t9197 = icmp ne i64 %t9196, 1
  br i1 %t9197, label %then1948, label %else1949
then1948:
  %t9198 = call i64 @rt_record_ref(i64 %a0, i64 0)
  %t9199 = call i64 @rt_port_close(i64 %t9198)
  br label %merge1950
else1949:
  br label %merge1950
merge1950:
  %t9200 = phi i64 [ %t9199, %then1948 ], [ 17, %else1949 ]
  %t9201 = call i64 @rt_record_set(i64 %a0, i64 40, i64 257)
  %t9202 = icmp ne i64 1, 1
  br i1 %t9202, label %then1951, label %else1952
then1951:
  ret i64 1
else1952:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:close-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9207 = icmp eq i64 %argc, 1
  br i1 %t9207, label %argok1954, label %arityerr1953
arityerr1953:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1954:
  %t9208 = load i64, ptr @"scheme.base:input-port?"
  call void @rt_check_callable(i64 %t9208)
  %t9209 = and i64 %t9208, -8
  %t9210 = inttoptr i64 %t9209 to ptr
  %t9211 = load i64, ptr %t9210
  %t9212 = inttoptr i64 %t9211 to ptr
  %t9213 = call fastcc i64%t9212(i64 %t9208, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9214 = icmp ne i64 %t9213, 1
  br i1 %t9214, label %then1955, label %else1956
then1955:
  %t9215 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t9215)
  %t9216 = and i64 %t9215, -8
  %t9217 = inttoptr i64 %t9216 to ptr
  %t9218 = load i64, ptr %t9217
  %t9219 = inttoptr i64 %t9218 to ptr
  %t9220 = musttail call fastcc i64 %t9219(i64 %t9215, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9220
else1956:
  %t9221 = call i64 @rt_intern(ptr @.str.sym.103)
  %t9222 = call i64 @rt_make_string(ptr @.str.lit.104, i64 17)
  %t9223 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9223)
  %t9224 = and i64 %t9223, -8
  %t9225 = inttoptr i64 %t9224 to ptr
  %t9226 = load i64, ptr %t9225
  %t9227 = inttoptr i64 %t9226 to ptr
  %t9228 = musttail call fastcc i64 %t9227(i64 %t9223, i64 3, i64 %t9221, i64 %t9222, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9228
}

define fastcc i64 @"scheme.base:code:close-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9233 = icmp eq i64 %argc, 1
  br i1 %t9233, label %argok1958, label %arityerr1957
arityerr1957:
  call void @rt_arity_error(i64 1, i64 %argc)
  unreachable
argok1958:
  %t9234 = load i64, ptr @"scheme.base:output-port?"
  call void @rt_check_callable(i64 %t9234)
  %t9235 = and i64 %t9234, -8
  %t9236 = inttoptr i64 %t9235 to ptr
  %t9237 = load i64, ptr %t9236
  %t9238 = inttoptr i64 %t9237 to ptr
  %t9239 = call fastcc i64%t9238(i64 %t9234, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t9240 = icmp ne i64 %t9239, 1
  br i1 %t9240, label %then1959, label %else1960
then1959:
  %t9241 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t9241)
  %t9242 = and i64 %t9241, -8
  %t9243 = inttoptr i64 %t9242 to ptr
  %t9244 = load i64, ptr %t9243
  %t9245 = inttoptr i64 %t9244 to ptr
  %t9246 = musttail call fastcc i64 %t9245(i64 %t9241, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9246
else1960:
  %t9247 = call i64 @rt_intern(ptr @.str.sym.105)
  %t9248 = call i64 @rt_make_string(ptr @.str.lit.106, i64 18)
  %t9249 = load i64, ptr @"scheme.base:error"
  call void @rt_check_callable(i64 %t9249)
  %t9250 = and i64 %t9249, -8
  %t9251 = inttoptr i64 %t9250 to ptr
  %t9252 = load i64, ptr %t9251
  %t9253 = inttoptr i64 %t9252 to ptr
  %t9254 = musttail call fastcc i64 %t9253(i64 %t9249, i64 3, i64 %t9247, i64 %t9248, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9254
}

define fastcc i64 @"scheme.base:code:current-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9262 = icmp sge i64 %argc, 0
  br i1 %t9262, label %argok1962, label %arityerr1961
arityerr1961:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1962:
  %t9263 = call ptr @rt_alloc_words(i64 8)
  %t9264 = getelementptr i64, ptr %t9263, i64 0
  store i64 %a0, ptr %t9264
  %t9265 = getelementptr i64, ptr %t9263, i64 1
  store i64 %a1, ptr %t9265
  %t9266 = getelementptr i64, ptr %t9263, i64 2
  store i64 %a2, ptr %t9266
  %t9267 = getelementptr i64, ptr %t9263, i64 3
  store i64 %a3, ptr %t9267
  %t9268 = getelementptr i64, ptr %t9263, i64 4
  store i64 %a4, ptr %t9268
  %t9269 = getelementptr i64, ptr %t9263, i64 5
  store i64 %a5, ptr %t9269
  %t9270 = getelementptr i64, ptr %t9263, i64 6
  store i64 %a6, ptr %t9270
  %t9271 = getelementptr i64, ptr %t9263, i64 7
  store i64 %a7, ptr %t9271
  %t9272 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t9263, ptr %overflow)
  %t9273 = call i64 @rt_null_p(i64 %t9272)
  %t9274 = icmp ne i64 %t9273, 1
  br i1 %t9274, label %then1963, label %else1964
then1963:
  %t9275 = load i64, ptr @"scheme.base:%stdout-port"
  %t9276 = call i64 @rt_not(i64 %t9275)
  %t9277 = icmp ne i64 %t9276, 1
  br i1 %t9277, label %then1965, label %else1966
then1965:
  %t9278 = load i64, ptr @"emit.internal:%make-port"
  %t9279 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9278, i64 6, i64 0, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9280 = call i64 @rt_root(i64 %t9279)
  store i64 %t9280, ptr @"scheme.base:%stdout-port"
  %t9281 = call i64 @rt_set_current_output(i64 0)
  br label %merge1967
else1966:
  br label %merge1967
merge1967:
  %t9282 = phi i64 [ %t9281, %then1965 ], [ 17, %else1966 ]
  %t9283 = load i64, ptr @"scheme.base:%stdout-port"
  ret i64 %t9283
else1964:
  %t9284 = call i64 @rt_car(i64 %t9272)
  %t9285 = call i64 @rt_root(i64 %t9284)
  store i64 %t9285, ptr @"scheme.base:%stdout-port"
  %t9286 = call i64 @rt_record_ref(i64 %t9284, i64 0)
  %t9287 = call i64 @rt_set_current_output(i64 %t9286)
  %t9288 = icmp ne i64 1, 1
  br i1 %t9288, label %then1968, label %else1969
then1968:
  ret i64 1
else1969:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-output-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9289 = call i64 @rt_null_p(i64 2)
  %t9290 = icmp ne i64 %t9289, 1
  br i1 %t9290, label %then1970, label %else1971
then1970:
  %t9291 = load i64, ptr @"scheme.base:%stdout-port"
  %t9292 = call i64 @rt_not(i64 %t9291)
  %t9293 = icmp ne i64 %t9292, 1
  br i1 %t9293, label %then1972, label %else1973
then1972:
  %t9294 = load i64, ptr @"emit.internal:%make-port"
  %t9295 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9294, i64 6, i64 0, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9296 = call i64 @rt_root(i64 %t9295)
  store i64 %t9296, ptr @"scheme.base:%stdout-port"
  %t9297 = call i64 @rt_set_current_output(i64 0)
  br label %merge1974
else1973:
  br label %merge1974
merge1974:
  %t9298 = phi i64 [ %t9297, %then1972 ], [ 17, %else1973 ]
  %t9299 = load i64, ptr @"scheme.base:%stdout-port"
  ret i64 %t9299
else1971:
  %t9300 = call i64 @rt_car(i64 2)
  %t9301 = call i64 @rt_root(i64 %t9300)
  store i64 %t9301, ptr @"scheme.base:%stdout-port"
  %t9302 = call i64 @rt_record_ref(i64 %t9300, i64 0)
  %t9303 = call i64 @rt_set_current_output(i64 %t9302)
  %t9304 = icmp ne i64 1, 1
  br i1 %t9304, label %then1975, label %else1976
then1975:
  ret i64 1
else1976:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:current-error-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9309 = icmp sge i64 %argc, 0
  br i1 %t9309, label %argok1978, label %arityerr1977
arityerr1977:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1978:
  %t9310 = call ptr @rt_alloc_words(i64 8)
  %t9311 = getelementptr i64, ptr %t9310, i64 0
  store i64 %a0, ptr %t9311
  %t9312 = getelementptr i64, ptr %t9310, i64 1
  store i64 %a1, ptr %t9312
  %t9313 = getelementptr i64, ptr %t9310, i64 2
  store i64 %a2, ptr %t9313
  %t9314 = getelementptr i64, ptr %t9310, i64 3
  store i64 %a3, ptr %t9314
  %t9315 = getelementptr i64, ptr %t9310, i64 4
  store i64 %a4, ptr %t9315
  %t9316 = getelementptr i64, ptr %t9310, i64 5
  store i64 %a5, ptr %t9316
  %t9317 = getelementptr i64, ptr %t9310, i64 6
  store i64 %a6, ptr %t9317
  %t9318 = getelementptr i64, ptr %t9310, i64 7
  store i64 %a7, ptr %t9318
  %t9319 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t9310, ptr %overflow)
  %t9320 = call i64 @rt_null_p(i64 %t9319)
  %t9321 = icmp ne i64 %t9320, 1
  br i1 %t9321, label %then1979, label %else1980
then1979:
  %t9322 = load i64, ptr @"scheme.base:%stderr-port"
  %t9323 = call i64 @rt_not(i64 %t9322)
  %t9324 = icmp ne i64 %t9323, 1
  br i1 %t9324, label %then1981, label %else1982
then1981:
  %t9325 = load i64, ptr @"emit.internal:%make-port"
  %t9326 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9325, i64 6, i64 8, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9327 = call i64 @rt_root(i64 %t9326)
  store i64 %t9327, ptr @"scheme.base:%stderr-port"
  br label %merge1983
else1982:
  br label %merge1983
merge1983:
  %t9328 = phi i64 [ 17, %then1981 ], [ 17, %else1982 ]
  %t9329 = load i64, ptr @"scheme.base:%stderr-port"
  ret i64 %t9329
else1980:
  %t9330 = call i64 @rt_car(i64 %t9319)
  %t9331 = call i64 @rt_root(i64 %t9330)
  store i64 %t9331, ptr @"scheme.base:%stderr-port"
  %t9332 = icmp ne i64 1, 1
  br i1 %t9332, label %then1984, label %else1985
then1984:
  ret i64 1
else1985:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-error-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9333 = call i64 @rt_null_p(i64 2)
  %t9334 = icmp ne i64 %t9333, 1
  br i1 %t9334, label %then1986, label %else1987
then1986:
  %t9335 = load i64, ptr @"scheme.base:%stderr-port"
  %t9336 = call i64 @rt_not(i64 %t9335)
  %t9337 = icmp ne i64 %t9336, 1
  br i1 %t9337, label %then1988, label %else1989
then1988:
  %t9338 = load i64, ptr @"emit.internal:%make-port"
  %t9339 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9338, i64 6, i64 8, i64 1, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9340 = call i64 @rt_root(i64 %t9339)
  store i64 %t9340, ptr @"scheme.base:%stderr-port"
  br label %merge1990
else1989:
  br label %merge1990
merge1990:
  %t9341 = phi i64 [ 17, %then1988 ], [ 17, %else1989 ]
  %t9342 = load i64, ptr @"scheme.base:%stderr-port"
  ret i64 %t9342
else1987:
  %t9343 = call i64 @rt_car(i64 2)
  %t9344 = call i64 @rt_root(i64 %t9343)
  store i64 %t9344, ptr @"scheme.base:%stderr-port"
  %t9345 = icmp ne i64 1, 1
  br i1 %t9345, label %then1991, label %else1992
then1991:
  ret i64 1
else1992:
  ret i64 17
}

define fastcc i64 @"scheme.base:code:current-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9350 = icmp sge i64 %argc, 0
  br i1 %t9350, label %argok1994, label %arityerr1993
arityerr1993:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok1994:
  %t9351 = call ptr @rt_alloc_words(i64 8)
  %t9352 = getelementptr i64, ptr %t9351, i64 0
  store i64 %a0, ptr %t9352
  %t9353 = getelementptr i64, ptr %t9351, i64 1
  store i64 %a1, ptr %t9353
  %t9354 = getelementptr i64, ptr %t9351, i64 2
  store i64 %a2, ptr %t9354
  %t9355 = getelementptr i64, ptr %t9351, i64 3
  store i64 %a3, ptr %t9355
  %t9356 = getelementptr i64, ptr %t9351, i64 4
  store i64 %a4, ptr %t9356
  %t9357 = getelementptr i64, ptr %t9351, i64 5
  store i64 %a5, ptr %t9357
  %t9358 = getelementptr i64, ptr %t9351, i64 6
  store i64 %a6, ptr %t9358
  %t9359 = getelementptr i64, ptr %t9351, i64 7
  store i64 %a7, ptr %t9359
  %t9360 = call i64 @rt_build_rest(i64 %argc, i64 0, i64 8, ptr %t9351, ptr %overflow)
  %t9361 = call i64 @rt_null_p(i64 %t9360)
  %t9362 = icmp ne i64 %t9361, 1
  br i1 %t9362, label %then1995, label %else1996
then1995:
  %t9363 = load i64, ptr @"scheme.base:%stdin-port"
  %t9364 = call i64 @rt_not(i64 %t9363)
  %t9365 = icmp ne i64 %t9364, 1
  br i1 %t9365, label %then1997, label %else1998
then1997:
  %t9366 = load i64, ptr @"emit.internal:%make-port"
  %t9367 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9366, i64 6, i64 1, i64 257, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9368 = call i64 @rt_root(i64 %t9367)
  store i64 %t9368, ptr @"scheme.base:%stdin-port"
  br label %merge1999
else1998:
  br label %merge1999
merge1999:
  %t9369 = phi i64 [ 17, %then1997 ], [ 17, %else1998 ]
  %t9370 = load i64, ptr @"scheme.base:%stdin-port"
  ret i64 %t9370
else1996:
  %t9371 = call i64 @rt_car(i64 %t9360)
  %t9372 = call i64 @rt_root(i64 %t9371)
  store i64 %t9372, ptr @"scheme.base:%stdin-port"
  %t9373 = icmp ne i64 1, 1
  br i1 %t9373, label %then2000, label %else2001
then2000:
  ret i64 1
else2001:
  ret i64 17
}

define fastcc i64 @"min-entry:$scheme.base$ccode$ccurrent-input-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9374 = call i64 @rt_null_p(i64 2)
  %t9375 = icmp ne i64 %t9374, 1
  br i1 %t9375, label %then2002, label %else2003
then2002:
  %t9376 = load i64, ptr @"scheme.base:%stdin-port"
  %t9377 = call i64 @rt_not(i64 %t9376)
  %t9378 = icmp ne i64 %t9377, 1
  br i1 %t9378, label %then2004, label %else2005
then2004:
  %t9379 = load i64, ptr @"emit.internal:%make-port"
  %t9380 = call fastcc i64 @"emit.internal:code:%make-port"(i64 %t9379, i64 6, i64 1, i64 257, i64 1, i64 0, i64 1, i64 1, i64 0, i64 0, ptr null)
  %t9381 = call i64 @rt_root(i64 %t9380)
  store i64 %t9381, ptr @"scheme.base:%stdin-port"
  br label %merge2006
else2005:
  br label %merge2006
merge2006:
  %t9382 = phi i64 [ 17, %then2004 ], [ 17, %else2005 ]
  %t9383 = load i64, ptr @"scheme.base:%stdin-port"
  ret i64 %t9383
else2003:
  %t9384 = call i64 @rt_car(i64 2)
  %t9385 = call i64 @rt_root(i64 %t9384)
  store i64 %t9385, ptr @"scheme.base:%stdin-port"
  %t9386 = icmp ne i64 1, 1
  br i1 %t9386, label %then2007, label %else2008
then2007:
  ret i64 1
else2008:
  ret i64 17
}

define fastcc i64 @"scheme.base:code_1493"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9391 = icmp eq i64 %argc, 0
  br i1 %t9391, label %argok2010, label %arityerr2009
arityerr2009:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok2010:
  %t9392 = icmp ne i64 1, 1
  br i1 %t9392, label %then2011, label %else2012
then2011:
  ret i64 1
else2012:
  ret i64 17
}

define fastcc i64 @"scheme.base:code_1495"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9393 = icmp eq i64 %argc, 0
  br i1 %t9393, label %argok2014, label %arityerr2013
arityerr2013:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok2014:
  %t9394 = and i64 %self, -8
  %t9395 = inttoptr i64 %t9394 to ptr
  %t9396 = getelementptr i64, ptr %t9395, i64 2
  %t9397 = load i64, ptr %t9396
  %t9398 = and i64 %self, -8
  %t9399 = inttoptr i64 %t9398 to ptr
  %t9400 = getelementptr i64, ptr %t9399, i64 1
  %t9401 = load i64, ptr %t9400
  call void @rt_check_callable(i64 %t9401)
  %t9402 = and i64 %t9401, -8
  %t9403 = inttoptr i64 %t9402 to ptr
  %t9404 = load i64, ptr %t9403
  %t9405 = inttoptr i64 %t9404 to ptr
  %t9406 = musttail call fastcc i64 %t9405(i64 %t9401, i64 1, i64 %t9397, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9406
}

define fastcc i64 @"scheme.base:code_1497"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9407 = icmp eq i64 %argc, 0
  br i1 %t9407, label %argok2016, label %arityerr2015
arityerr2015:
  call void @rt_arity_error(i64 0, i64 %argc)
  unreachable
argok2016:
  %t9408 = and i64 %self, -8
  %t9409 = inttoptr i64 %t9408 to ptr
  %t9410 = getelementptr i64, ptr %t9409, i64 1
  %t9411 = load i64, ptr %t9410
  %t9412 = load i64, ptr @"scheme.base:close-port"
  call void @rt_check_callable(i64 %t9412)
  %t9413 = and i64 %t9412, -8
  %t9414 = inttoptr i64 %t9413 to ptr
  %t9415 = load i64, ptr %t9414
  %t9416 = inttoptr i64 %t9415 to ptr
  %t9417 = musttail call fastcc i64 %t9416(i64 %t9412, i64 1, i64 %t9411, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9417
}

define fastcc i64 @"scheme.base:code:call-with-port"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t9418 = icmp eq i64 %argc, 2
  br i1 %t9418, label %argok2018, label %arityerr2017
arityerr2017:
  call void @rt_arity_error(i64 2, i64 %argc)
  unreachable
argok2018:
  %t9419 = call ptr @rt_alloc_words(i64 1)
  %t9420 = ptrtoint ptr %t9419 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1493" to i64), ptr %t9419
  %t9421 = or i64 %t9420, 4
  %t9422 = call ptr @rt_alloc_words(i64 3)
  %t9423 = ptrtoint ptr %t9422 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1495" to i64), ptr %t9422
  %t9424 = getelementptr i64, ptr %t9422, i64 1
  store i64 %a1, ptr %t9424
  %t9425 = getelementptr i64, ptr %t9422, i64 2
  store i64 %a0, ptr %t9425
  %t9426 = or i64 %t9423, 4
  %t9427 = call ptr @rt_alloc_words(i64 2)
  %t9428 = ptrtoint ptr %t9427 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_1497" to i64), ptr %t9427
  %t9429 = getelementptr i64, ptr %t9427, i64 1
  store i64 %a0, ptr %t9429
  %t9430 = or i64 %t9428, 4
  %t9431 = load i64, ptr @"scheme.base:dynamic-wind"
  call void @rt_check_callable(i64 %t9431)
  %t9432 = and i64 %t9431, -8
  %t9433 = inttoptr i64 %t9432 to ptr
  %t9434 = load i64, ptr %t9433
  %t9435 = inttoptr i64 %t9434 to ptr
  %t9436 = musttail call fastcc i64 %t9435(i64 %t9431, i64 3, i64 %t9421, i64 %t9426, i64 %t9430, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t9436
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
  %t556 = call ptr @rt_alloc_words(i64 1)
  %t557 = ptrtoint ptr %t556 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:fold-left" to i64), ptr %t556
  %t558 = or i64 %t557, 4
  %t559 = call i64 @rt_root(i64 %t558)
  store i64 %t559, ptr @"scheme.base:fold-left"
  ret i64 17
}

define i64 @"scheme.base:__init_22"() {
entry:
  %t577 = call ptr @rt_alloc_words(i64 1)
  %t578 = ptrtoint ptr %t577 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%for-each1" to i64), ptr %t577
  %t579 = or i64 %t578, 4
  %t580 = call i64 @rt_root(i64 %t579)
  store i64 %t580, ptr @"scheme.base:%for-each1"
  ret i64 17
}

define i64 @"scheme.base:__init_23"() {
entry:
  %t645 = call ptr @rt_alloc_words(i64 1)
  %t646 = ptrtoint ptr %t645 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%for-eachn" to i64), ptr %t645
  %t647 = or i64 %t646, 4
  %t648 = call i64 @rt_root(i64 %t647)
  store i64 %t648, ptr @"scheme.base:%for-eachn"
  ret i64 17
}

define i64 @"scheme.base:__init_24"() {
entry:
  %t690 = call ptr @rt_alloc_words(i64 1)
  %t691 = ptrtoint ptr %t690 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:for-each" to i64), ptr %t690
  %t692 = or i64 %t691, 4
  %t693 = call i64 @rt_root(i64 %t692)
  store i64 %t693, ptr @"scheme.base:for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_25"() {
entry:
  %t711 = call ptr @rt_alloc_words(i64 1)
  %t712 = ptrtoint ptr %t711 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:andmap" to i64), ptr %t711
  %t713 = or i64 %t712, 4
  %t714 = call i64 @rt_root(i64 %t713)
  store i64 %t714, ptr @"scheme.base:andmap"
  ret i64 17
}

define i64 @"scheme.base:__init_26"() {
entry:
  %t732 = call ptr @rt_alloc_words(i64 1)
  %t733 = ptrtoint ptr %t732 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:memp" to i64), ptr %t732
  %t734 = or i64 %t733, 4
  %t735 = call i64 @rt_root(i64 %t734)
  store i64 %t735, ptr @"scheme.base:memp"
  ret i64 17
}

define i64 @"scheme.base:__init_27"() {
entry:
  %t759 = call ptr @rt_alloc_words(i64 1)
  %t760 = ptrtoint ptr %t759 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:list?" to i64), ptr %t759
  %t761 = or i64 %t760, 4
  %t762 = call i64 @rt_root(i64 %t761)
  store i64 %t762, ptr @"scheme.base:list?"
  ret i64 17
}

define i64 @"scheme.base:__init_28"() {
entry:
  %t771 = call ptr @rt_alloc_words(i64 1)
  %t772 = ptrtoint ptr %t771 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:zero?" to i64), ptr %t771
  %t773 = or i64 %t772, 4
  %t774 = call i64 @rt_root(i64 %t773)
  store i64 %t774, ptr @"scheme.base:zero?"
  ret i64 17
}

define i64 @"scheme.base:__init_29"() {
entry:
  %t798 = call ptr @rt_alloc_words(i64 1)
  %t799 = ptrtoint ptr %t798 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:list-tail" to i64), ptr %t798
  %t800 = or i64 %t799, 4
  %t801 = call i64 @rt_root(i64 %t800)
  store i64 %t801, ptr @"scheme.base:list-tail"
  ret i64 17
}

define i64 @"scheme.base:__init_30"() {
entry:
  %t810 = call ptr @rt_alloc_words(i64 1)
  %t811 = ptrtoint ptr %t810 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:list-ref" to i64), ptr %t810
  %t812 = or i64 %t811, 4
  %t813 = call i64 @rt_root(i64 %t812)
  store i64 %t813, ptr @"scheme.base:list-ref"
  ret i64 17
}

define i64 @"scheme.base:__init_31"() {
entry:
  %t822 = call ptr @rt_alloc_words(i64 1)
  %t823 = ptrtoint ptr %t822 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:list-set!" to i64), ptr %t822
  %t824 = or i64 %t823, 4
  %t825 = call i64 @rt_root(i64 %t824)
  store i64 %t825, ptr @"scheme.base:list-set!"
  ret i64 17
}

define i64 @"scheme.base:__init_32"() {
entry:
  %t851 = call ptr @rt_alloc_words(i64 1)
  %t852 = ptrtoint ptr %t851 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:list-head" to i64), ptr %t851
  %t853 = or i64 %t852, 4
  %t854 = call i64 @rt_root(i64 %t853)
  store i64 %t854, ptr @"scheme.base:list-head"
  ret i64 17
}

define i64 @"scheme.base:__init_33"() {
entry:
  %t908 = call ptr @rt_alloc_words(i64 1)
  %t909 = ptrtoint ptr %t908 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:make-list" to i64), ptr %t908
  %t910 = or i64 %t909, 4
  %t911 = call i64 @rt_root(i64 %t910)
  store i64 %t911, ptr @"scheme.base:make-list"
  ret i64 17
}

define i64 @"scheme.base:__init_34"() {
entry:
  %t934 = call ptr @rt_alloc_words(i64 1)
  %t935 = ptrtoint ptr %t934 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%minmax-fold" to i64), ptr %t934
  %t936 = or i64 %t935, 4
  %t937 = call i64 @rt_root(i64 %t936)
  store i64 %t937, ptr @"scheme.base:%minmax-fold"
  ret i64 17
}

define i64 @"scheme.base:__init_35"() {
entry:
  %t946 = call ptr @rt_alloc_words(i64 1)
  %t947 = ptrtoint ptr %t946 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%minmax" to i64), ptr %t946
  %t948 = or i64 %t947, 4
  %t949 = call i64 @rt_root(i64 %t948)
  store i64 %t949, ptr @"scheme.base:%minmax"
  ret i64 17
}

define i64 @"scheme.base:__init_36"() {
entry:
  %t988 = call ptr @rt_alloc_words(i64 1)
  %t989 = ptrtoint ptr %t988 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:max" to i64), ptr %t988
  %t990 = or i64 %t989, 4
  %t991 = call i64 @rt_root(i64 %t990)
  store i64 %t991, ptr @"scheme.base:max"
  ret i64 17
}

define i64 @"scheme.base:__init_37"() {
entry:
  %t1030 = call ptr @rt_alloc_words(i64 1)
  %t1031 = ptrtoint ptr %t1030 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:min" to i64), ptr %t1030
  %t1032 = or i64 %t1031, 4
  %t1033 = call i64 @rt_root(i64 %t1032)
  store i64 %t1033, ptr @"scheme.base:min"
  ret i64 17
}

define i64 @"scheme.base:__init_38"() {
entry:
  %t1036 = call ptr @rt_alloc_words(i64 1)
  %t1037 = ptrtoint ptr %t1036 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:complex?" to i64), ptr %t1036
  %t1038 = or i64 %t1037, 4
  %t1039 = call i64 @rt_root(i64 %t1038)
  store i64 %t1039, ptr @"scheme.base:complex?"
  ret i64 17
}

define i64 @"scheme.base:__init_39"() {
entry:
  %t1044 = call ptr @rt_alloc_words(i64 1)
  %t1045 = ptrtoint ptr %t1044 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:exact-integer?" to i64), ptr %t1044
  %t1046 = or i64 %t1045, 4
  %t1047 = call i64 @rt_root(i64 %t1046)
  store i64 %t1047, ptr @"scheme.base:exact-integer?"
  ret i64 17
}

define i64 @"scheme.base:__init_40"() {
entry:
  %t1052 = call ptr @rt_alloc_words(i64 1)
  %t1053 = ptrtoint ptr %t1052 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rational?" to i64), ptr %t1052
  %t1054 = or i64 %t1053, 4
  %t1055 = call i64 @rt_root(i64 %t1054)
  store i64 %t1055, ptr @"scheme.base:rational?"
  ret i64 17
}

define i64 @"scheme.base:__init_41"() {
entry:
  %t1064 = call ptr @rt_alloc_words(i64 1)
  %t1065 = ptrtoint ptr %t1064 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:positive?" to i64), ptr %t1064
  %t1066 = or i64 %t1065, 4
  %t1067 = call i64 @rt_root(i64 %t1066)
  store i64 %t1067, ptr @"scheme.base:positive?"
  ret i64 17
}

define i64 @"scheme.base:__init_42"() {
entry:
  %t1076 = call ptr @rt_alloc_words(i64 1)
  %t1077 = ptrtoint ptr %t1076 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:negative?" to i64), ptr %t1076
  %t1078 = or i64 %t1077, 4
  %t1079 = call i64 @rt_root(i64 %t1078)
  store i64 %t1079, ptr @"scheme.base:negative?"
  ret i64 17
}

define i64 @"scheme.base:__init_43"() {
entry:
  %t1089 = call ptr @rt_alloc_words(i64 1)
  %t1090 = ptrtoint ptr %t1089 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:even?" to i64), ptr %t1089
  %t1091 = or i64 %t1090, 4
  %t1092 = call i64 @rt_root(i64 %t1091)
  store i64 %t1092, ptr @"scheme.base:even?"
  ret i64 17
}

define i64 @"scheme.base:__init_44"() {
entry:
  %t1103 = call ptr @rt_alloc_words(i64 1)
  %t1104 = ptrtoint ptr %t1103 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:odd?" to i64), ptr %t1103
  %t1105 = or i64 %t1104, 4
  %t1106 = call i64 @rt_root(i64 %t1105)
  store i64 %t1106, ptr @"scheme.base:odd?"
  ret i64 17
}

define i64 @"scheme.base:__init_45"() {
entry:
  %t1124 = call ptr @rt_alloc_words(i64 1)
  %t1125 = ptrtoint ptr %t1124 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:abs" to i64), ptr %t1124
  %t1126 = or i64 %t1125, 4
  %t1127 = call i64 @rt_root(i64 %t1126)
  store i64 %t1127, ptr @"scheme.base:abs"
  ret i64 17
}

define i64 @"scheme.base:__init_46"() {
entry:
  %t1138 = call ptr @rt_alloc_words(i64 1)
  %t1139 = ptrtoint ptr %t1138 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:square" to i64), ptr %t1138
  %t1140 = or i64 %t1139, 4
  %t1141 = call i64 @rt_root(i64 %t1140)
  store i64 %t1141, ptr @"scheme.base:square"
  ret i64 17
}

define i64 @"scheme.base:__init_47"() {
entry:
  %t1158 = call ptr @rt_alloc_words(i64 1)
  %t1159 = ptrtoint ptr %t1158 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%gcd2" to i64), ptr %t1158
  %t1160 = or i64 %t1159, 4
  %t1161 = call i64 @rt_root(i64 %t1160)
  store i64 %t1161, ptr @"scheme.base:%gcd2"
  ret i64 17
}

define i64 @"scheme.base:__init_48"() {
entry:
  %t1191 = call ptr @rt_alloc_words(i64 1)
  %t1192 = ptrtoint ptr %t1191 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%gcd-fold" to i64), ptr %t1191
  %t1193 = or i64 %t1192, 4
  %t1194 = call i64 @rt_root(i64 %t1193)
  store i64 %t1194, ptr @"scheme.base:%gcd-fold"
  ret i64 17
}

define i64 @"scheme.base:__init_49"() {
entry:
  %t1236 = call ptr @rt_alloc_words(i64 1)
  %t1237 = ptrtoint ptr %t1236 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%lcm-fold" to i64), ptr %t1236
  %t1238 = or i64 %t1237, 4
  %t1239 = call i64 @rt_root(i64 %t1238)
  store i64 %t1239, ptr @"scheme.base:%lcm-fold"
  ret i64 17
}

define i64 @"scheme.base:__init_50"() {
entry:
  %t1263 = call ptr @rt_alloc_words(i64 1)
  %t1264 = ptrtoint ptr %t1263 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:gcd" to i64), ptr %t1263
  %t1265 = or i64 %t1264, 4
  %t1266 = call i64 @rt_root(i64 %t1265)
  store i64 %t1266, ptr @"scheme.base:gcd"
  ret i64 17
}

define i64 @"scheme.base:__init_51"() {
entry:
  %t1290 = call ptr @rt_alloc_words(i64 1)
  %t1291 = ptrtoint ptr %t1290 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:lcm" to i64), ptr %t1290
  %t1292 = or i64 %t1291, 4
  %t1293 = call i64 @rt_root(i64 %t1292)
  store i64 %t1293, ptr @"scheme.base:lcm"
  ret i64 17
}

define i64 @"scheme.base:__init_52"() {
entry:
  %t1344 = call ptr @rt_alloc_words(i64 1)
  %t1345 = ptrtoint ptr %t1344 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%expt-exact" to i64), ptr %t1344
  %t1346 = or i64 %t1345, 4
  %t1347 = call i64 @rt_root(i64 %t1346)
  store i64 %t1347, ptr @"scheme.base:%expt-exact"
  ret i64 17
}

define i64 @"scheme.base:__init_53"() {
entry:
  %t1376 = call ptr @rt_alloc_words(i64 1)
  %t1377 = ptrtoint ptr %t1376 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:expt" to i64), ptr %t1376
  %t1378 = or i64 %t1377, 4
  %t1379 = call i64 @rt_root(i64 %t1378)
  store i64 %t1379, ptr @"scheme.base:expt"
  ret i64 17
}

define i64 @"scheme.base:__init_54"() {
entry:
  %t1405 = call ptr @rt_alloc_words(i64 1)
  %t1406 = ptrtoint ptr %t1405 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%isqrt-loop" to i64), ptr %t1405
  %t1407 = or i64 %t1406, 4
  %t1408 = call i64 @rt_root(i64 %t1407)
  store i64 %t1408, ptr @"scheme.base:%isqrt-loop"
  ret i64 17
}

define i64 @"scheme.base:__init_55"() {
entry:
  %t1424 = call ptr @rt_alloc_words(i64 1)
  %t1425 = ptrtoint ptr %t1424 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%isqrt" to i64), ptr %t1424
  %t1426 = or i64 %t1425, 4
  %t1427 = call i64 @rt_root(i64 %t1426)
  store i64 %t1427, ptr @"scheme.base:%isqrt"
  ret i64 17
}

define i64 @"scheme.base:__init_56"() {
entry:
  %t1458 = call ptr @rt_alloc_words(i64 1)
  %t1459 = ptrtoint ptr %t1458 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:exact-integer-sqrt" to i64), ptr %t1458
  %t1460 = or i64 %t1459, 4
  %t1461 = call i64 @rt_root(i64 %t1460)
  store i64 %t1461, ptr @"scheme.base:exact-integer-sqrt"
  ret i64 17
}

define i64 @"scheme.base:__init_57"() {
entry:
  %t1466 = call ptr @rt_alloc_words(i64 1)
  %t1467 = ptrtoint ptr %t1466 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:floor" to i64), ptr %t1466
  %t1468 = or i64 %t1467, 4
  %t1469 = call i64 @rt_root(i64 %t1468)
  store i64 %t1469, ptr @"scheme.base:floor"
  ret i64 17
}

define i64 @"scheme.base:__init_58"() {
entry:
  %t1474 = call ptr @rt_alloc_words(i64 1)
  %t1475 = ptrtoint ptr %t1474 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:ceiling" to i64), ptr %t1474
  %t1476 = or i64 %t1475, 4
  %t1477 = call i64 @rt_root(i64 %t1476)
  store i64 %t1477, ptr @"scheme.base:ceiling"
  ret i64 17
}

define i64 @"scheme.base:__init_59"() {
entry:
  %t1482 = call ptr @rt_alloc_words(i64 1)
  %t1483 = ptrtoint ptr %t1482 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:truncate" to i64), ptr %t1482
  %t1484 = or i64 %t1483, 4
  %t1485 = call i64 @rt_root(i64 %t1484)
  store i64 %t1485, ptr @"scheme.base:truncate"
  ret i64 17
}

define i64 @"scheme.base:__init_60"() {
entry:
  %t1490 = call ptr @rt_alloc_words(i64 1)
  %t1491 = ptrtoint ptr %t1490 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:round" to i64), ptr %t1490
  %t1492 = or i64 %t1491, 4
  %t1493 = call i64 @rt_root(i64 %t1492)
  store i64 %t1493, ptr @"scheme.base:round"
  ret i64 17
}

define i64 @"scheme.base:__init_61"() {
entry:
  %t1496 = call ptr @rt_alloc_words(i64 1)
  %t1497 = ptrtoint ptr %t1496 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:truncate-quotient" to i64), ptr %t1496
  %t1498 = or i64 %t1497, 4
  %t1499 = call i64 @rt_root(i64 %t1498)
  store i64 %t1499, ptr @"scheme.base:truncate-quotient"
  ret i64 17
}

define i64 @"scheme.base:__init_62"() {
entry:
  %t1502 = call ptr @rt_alloc_words(i64 1)
  %t1503 = ptrtoint ptr %t1502 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:truncate-remainder" to i64), ptr %t1502
  %t1504 = or i64 %t1503, 4
  %t1505 = call i64 @rt_root(i64 %t1504)
  store i64 %t1505, ptr @"scheme.base:truncate-remainder"
  ret i64 17
}

define i64 @"scheme.base:__init_63"() {
entry:
  %t1508 = call ptr @rt_alloc_words(i64 1)
  %t1509 = ptrtoint ptr %t1508 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:floor-remainder" to i64), ptr %t1508
  %t1510 = or i64 %t1509, 4
  %t1511 = call i64 @rt_root(i64 %t1510)
  store i64 %t1511, ptr @"scheme.base:floor-remainder"
  ret i64 17
}

define i64 @"scheme.base:__init_64"() {
entry:
  %t1523 = call ptr @rt_alloc_words(i64 1)
  %t1524 = ptrtoint ptr %t1523 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:floor-quotient" to i64), ptr %t1523
  %t1525 = or i64 %t1524, 4
  %t1526 = call i64 @rt_root(i64 %t1525)
  store i64 %t1526, ptr @"scheme.base:floor-quotient"
  ret i64 17
}

define i64 @"scheme.base:__init_65"() {
entry:
  %t1536 = call ptr @rt_alloc_words(i64 1)
  %t1537 = ptrtoint ptr %t1536 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:truncate/" to i64), ptr %t1536
  %t1538 = or i64 %t1537, 4
  %t1539 = call i64 @rt_root(i64 %t1538)
  store i64 %t1539, ptr @"scheme.base:truncate/"
  ret i64 17
}

define i64 @"scheme.base:__init_66"() {
entry:
  %t1554 = call ptr @rt_alloc_words(i64 1)
  %t1555 = ptrtoint ptr %t1554 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:floor/" to i64), ptr %t1554
  %t1556 = or i64 %t1555, 4
  %t1557 = call i64 @rt_root(i64 %t1556)
  store i64 %t1557, ptr @"scheme.base:floor/"
  ret i64 17
}

define i64 @"scheme.base:__init_67"() {
entry:
  %t1568 = call ptr @rt_alloc_words(i64 1)
  %t1569 = ptrtoint ptr %t1568 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:numerator" to i64), ptr %t1568
  %t1570 = or i64 %t1569, 4
  %t1571 = call i64 @rt_root(i64 %t1570)
  store i64 %t1571, ptr @"scheme.base:numerator"
  ret i64 17
}

define i64 @"scheme.base:__init_68"() {
entry:
  %t1585 = call ptr @rt_alloc_words(i64 1)
  %t1586 = ptrtoint ptr %t1585 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:denominator" to i64), ptr %t1585
  %t1587 = or i64 %t1586, 4
  %t1588 = call i64 @rt_root(i64 %t1587)
  store i64 %t1588, ptr @"scheme.base:denominator"
  ret i64 17
}

define i64 @"scheme.base:__init_69"() {
entry:
  %t1591 = call ptr @rt_alloc_words(i64 1)
  %t1592 = ptrtoint ptr %t1591 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:inexact" to i64), ptr %t1591
  %t1593 = or i64 %t1592, 4
  %t1594 = call i64 @rt_root(i64 %t1593)
  store i64 %t1594, ptr @"scheme.base:inexact"
  ret i64 17
}

define i64 @"scheme.base:__init_70"() {
entry:
  %t1597 = call ptr @rt_alloc_words(i64 1)
  %t1598 = ptrtoint ptr %t1597 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:exact" to i64), ptr %t1597
  %t1599 = or i64 %t1598, 4
  %t1600 = call i64 @rt_root(i64 %t1599)
  store i64 %t1600, ptr @"scheme.base:exact"
  ret i64 17
}

define i64 @"scheme.base:__init_71"() {
entry:
  %t1603 = call ptr @rt_alloc_words(i64 1)
  %t1604 = ptrtoint ptr %t1603 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:void" to i64), ptr %t1603
  %t1605 = or i64 %t1604, 4
  %t1606 = call i64 @rt_root(i64 %t1605)
  store i64 %t1606, ptr @"scheme.base:void"
  ret i64 17
}

define i64 @"scheme.base:__init_72"() {
entry:
  %t1620 = call ptr @rt_alloc_words(i64 1)
  %t1621 = ptrtoint ptr %t1620 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string" to i64), ptr %t1620
  %t1622 = or i64 %t1621, 4
  %t1623 = call i64 @rt_root(i64 %t1622)
  store i64 %t1623, ptr @"scheme.base:string"
  ret i64 17
}

define i64 @"scheme.base:__init_73"() {
entry:
  %t1637 = call ptr @rt_alloc_words(i64 1)
  %t1638 = ptrtoint ptr %t1637 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%str-concat" to i64), ptr %t1637
  %t1639 = or i64 %t1638, 4
  %t1640 = call i64 @rt_root(i64 %t1639)
  store i64 %t1640, ptr @"scheme.base:%str-concat"
  ret i64 17
}

define i64 @"scheme.base:__init_74"() {
entry:
  %t1660 = call ptr @rt_alloc_words(i64 1)
  %t1661 = ptrtoint ptr %t1660 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:chr-cmp" to i64), ptr %t1660
  %t1662 = or i64 %t1661, 4
  %t1663 = call i64 @rt_root(i64 %t1662)
  store i64 %t1663, ptr @"scheme.base:chr-cmp"
  ret i64 17
}

define i64 @"scheme.base:__init_75"() {
entry:
  %t1701 = call ptr @rt_alloc_words(i64 1)
  %t1702 = ptrtoint ptr %t1701 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:char=?" to i64), ptr %t1701
  %t1703 = or i64 %t1702, 4
  %t1704 = call i64 @rt_root(i64 %t1703)
  store i64 %t1704, ptr @"scheme.base:char=?"
  ret i64 17
}

define i64 @"scheme.base:__init_76"() {
entry:
  %t1742 = call ptr @rt_alloc_words(i64 1)
  %t1743 = ptrtoint ptr %t1742 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:char<?" to i64), ptr %t1742
  %t1744 = or i64 %t1743, 4
  %t1745 = call i64 @rt_root(i64 %t1744)
  store i64 %t1745, ptr @"scheme.base:char<?"
  ret i64 17
}

define i64 @"scheme.base:__init_77"() {
entry:
  %t1783 = call ptr @rt_alloc_words(i64 1)
  %t1784 = ptrtoint ptr %t1783 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:char>?" to i64), ptr %t1783
  %t1785 = or i64 %t1784, 4
  %t1786 = call i64 @rt_root(i64 %t1785)
  store i64 %t1786, ptr @"scheme.base:char>?"
  ret i64 17
}

define i64 @"scheme.base:__init_78"() {
entry:
  %t1832 = call ptr @rt_alloc_words(i64 1)
  %t1833 = ptrtoint ptr %t1832 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:char<=?" to i64), ptr %t1832
  %t1834 = or i64 %t1833, 4
  %t1835 = call i64 @rt_root(i64 %t1834)
  store i64 %t1835, ptr @"scheme.base:char<=?"
  ret i64 17
}

define i64 @"scheme.base:__init_79"() {
entry:
  %t1881 = call ptr @rt_alloc_words(i64 1)
  %t1882 = ptrtoint ptr %t1881 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:char>=?" to i64), ptr %t1881
  %t1883 = or i64 %t1882, 4
  %t1884 = call i64 @rt_root(i64 %t1883)
  store i64 %t1884, ptr @"scheme.base:char>=?"
  ret i64 17
}

define i64 @"scheme.base:__init_80"() {
entry:
  %t1994 = call ptr @rt_alloc_words(i64 1)
  %t1995 = ptrtoint ptr %t1994 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string->list" to i64), ptr %t1994
  %t1996 = or i64 %t1995, 4
  %t1997 = call i64 @rt_root(i64 %t1996)
  store i64 %t1997, ptr @"scheme.base:string->list"
  ret i64 17
}

define i64 @"scheme.base:__init_81"() {
entry:
  %t2005 = call ptr @rt_alloc_words(i64 1)
  %t2006 = ptrtoint ptr %t2005 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:ns-digits" to i64), ptr %t2005
  %t2007 = or i64 %t2006, 4
  %t2008 = call i64 @rt_root(i64 %t2007)
  store i64 %t2008, ptr @"scheme.base:ns-digits"
  ret i64 17
}

define i64 @"scheme.base:__init_82"() {
entry:
  %t2036 = call ptr @rt_alloc_words(i64 1)
  %t2037 = ptrtoint ptr %t2036 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ns-digit-char" to i64), ptr %t2036
  %t2038 = or i64 %t2037, 4
  %t2039 = call i64 @rt_root(i64 %t2038)
  store i64 %t2039, ptr @"scheme.base:%ns-digit-char"
  ret i64 17
}

define i64 @"scheme.base:__init_83"() {
entry:
  %t2073 = call ptr @rt_alloc_words(i64 1)
  %t2074 = ptrtoint ptr %t2073 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:ns-digits-radix" to i64), ptr %t2073
  %t2075 = or i64 %t2074, 4
  %t2076 = call i64 @rt_root(i64 %t2075)
  store i64 %t2076, ptr @"scheme.base:ns-digits-radix"
  ret i64 17
}

define i64 @"scheme.base:__init_84"() {
entry:
  %t2109 = call ptr @rt_alloc_words(i64 1)
  %t2110 = ptrtoint ptr %t2109 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%radix-ok?" to i64), ptr %t2109
  %t2111 = or i64 %t2110, 4
  %t2112 = call i64 @rt_root(i64 %t2111)
  store i64 %t2112, ptr @"scheme.base:%radix-ok?"
  ret i64 17
}

define i64 @"scheme.base:__init_85"() {
entry:
  %t2276 = call ptr @rt_alloc_words(i64 1)
  %t2277 = ptrtoint ptr %t2276 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:number->string" to i64), ptr %t2276
  %t2278 = or i64 %t2277, 4
  %t2279 = call i64 @rt_root(i64 %t2278)
  store i64 %t2279, ptr @"scheme.base:number->string"
  ret i64 17
}

define i64 @"scheme.base:__init_86"() {
entry:
  %t2335 = call ptr @rt_alloc_words(i64 1)
  %t2336 = ptrtoint ptr %t2335 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string->number" to i64), ptr %t2335
  %t2337 = or i64 %t2336, 4
  %t2338 = call i64 @rt_root(i64 %t2337)
  store i64 %t2338, ptr @"scheme.base:string->number"
  ret i64 17
}

define i64 @"scheme.base:__init_87"() {
entry:
  %t2362 = call ptr @rt_alloc_words(i64 1)
  %t2363 = ptrtoint ptr %t2362 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%raise-kinded" to i64), ptr %t2362
  %t2364 = or i64 %t2363, 4
  %t2365 = call i64 @rt_root(i64 %t2364)
  store i64 %t2365, ptr @"scheme.base:%raise-kinded"
  ret i64 17
}

define i64 @"scheme.base:__init_88"() {
entry:
  %t2391 = call ptr @rt_alloc_words(i64 1)
  %t2392 = ptrtoint ptr %t2391 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:error" to i64), ptr %t2391
  %t2393 = or i64 %t2392, 4
  %t2394 = call i64 @rt_root(i64 %t2393)
  store i64 %t2394, ptr @"scheme.base:error"
  ret i64 17
}

define i64 @"scheme.base:__init_89"() {
entry:
  %t2420 = call ptr @rt_alloc_words(i64 1)
  %t2421 = ptrtoint ptr %t2420 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%read-error" to i64), ptr %t2420
  %t2422 = or i64 %t2421, 4
  %t2423 = call i64 @rt_root(i64 %t2422)
  store i64 %t2423, ptr @"scheme.base:%read-error"
  ret i64 17
}

define i64 @"scheme.base:__init_90"() {
entry:
  %t2424 = call i64 @rt_root(i64 2)
  store i64 %t2424, ptr @"scheme.base:*winds*"
  ret i64 17
}

define i64 @"scheme.base:__init_91"() {
entry:
  %t2433 = call ptr @rt_alloc_words(i64 1)
  %t2434 = ptrtoint ptr %t2433 to i64
  store i64 ptrtoint (ptr @"scheme.base:code_645" to i64), ptr %t2433
  %t2435 = or i64 %t2434, 4
  %t2436 = call i64 @rt_set_trap_raiser(ptr @__apply0, i64 %t2435)
  %t2437 = call i64 @rt_root(i64 2)
  store i64 %t2437, ptr @"scheme.base:*handlers*"
  ret i64 17
}

define i64 @"scheme.base:__init_92"() {
entry:
  %t2462 = call ptr @rt_alloc_words(i64 1)
  %t2463 = ptrtoint ptr %t2462 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%unwind-to" to i64), ptr %t2462
  %t2464 = or i64 %t2463, 4
  %t2465 = call i64 @rt_root(i64 %t2464)
  store i64 %t2465, ptr @"scheme.base:%unwind-to"
  ret i64 17
}

define i64 @"scheme.base:__init_93"() {
entry:
  %t2473 = call ptr @rt_alloc_words(i64 1)
  %t2474 = ptrtoint ptr %t2473 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:unwind-all!" to i64), ptr %t2473
  %t2475 = or i64 %t2474, 4
  %t2476 = call i64 @rt_root(i64 %t2475)
  store i64 %t2476, ptr @"scheme.base:unwind-all!"
  ret i64 17
}

define i64 @"scheme.base:__init_94"() {
entry:
  %t2588 = call ptr @rt_alloc_words(i64 1)
  %t2589 = ptrtoint ptr %t2588 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:dynamic-wind" to i64), ptr %t2588
  %t2590 = or i64 %t2589, 4
  %t2591 = call i64 @rt_root(i64 %t2590)
  store i64 %t2591, ptr @"scheme.base:dynamic-wind"
  ret i64 17
}

define i64 @"scheme.base:__init_95"() {
entry:
  %t2748 = call ptr @rt_alloc_words(i64 1)
  %t2749 = ptrtoint ptr %t2748 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:call-with-current-continuation" to i64), ptr %t2748
  %t2750 = or i64 %t2749, 4
  %t2751 = call i64 @rt_root(i64 %t2750)
  store i64 %t2751, ptr @"scheme.base:call-with-current-continuation"
  ret i64 17
}

define i64 @"scheme.base:__init_96"() {
entry:
  %t2759 = call ptr @rt_alloc_words(i64 1)
  %t2760 = ptrtoint ptr %t2759 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:call/cc" to i64), ptr %t2759
  %t2761 = or i64 %t2760, 4
  %t2762 = call i64 @rt_root(i64 %t2761)
  store i64 %t2762, ptr @"scheme.base:call/cc"
  ret i64 17
}

define i64 @"scheme.base:__init_97"() {
entry:
  %t2797 = call ptr @rt_alloc_words(i64 1)
  %t2798 = ptrtoint ptr %t2797 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:with-exception-handler" to i64), ptr %t2797
  %t2799 = or i64 %t2798, 4
  %t2800 = call i64 @rt_root(i64 %t2799)
  store i64 %t2800, ptr @"scheme.base:with-exception-handler"
  ret i64 17
}

define i64 @"scheme.base:__init_98"() {
entry:
  %t2829 = call ptr @rt_alloc_words(i64 1)
  %t2830 = ptrtoint ptr %t2829 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:raise" to i64), ptr %t2829
  %t2831 = or i64 %t2830, 4
  %t2832 = call i64 @rt_root(i64 %t2831)
  store i64 %t2832, ptr @"scheme.base:raise"
  ret i64 17
}

define i64 @"scheme.base:__init_99"() {
entry:
  %t2887 = call ptr @rt_alloc_words(i64 1)
  %t2888 = ptrtoint ptr %t2887 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:raise-continuable" to i64), ptr %t2887
  %t2889 = or i64 %t2888, 4
  %t2890 = call i64 @rt_root(i64 %t2889)
  store i64 %t2890, ptr @"scheme.base:raise-continuable"
  ret i64 17
}

define i64 @"scheme.base:__init_100"() {
entry:
  %t2946 = call ptr @rt_alloc_words(i64 1)
  %t2947 = ptrtoint ptr %t2946 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:features" to i64), ptr %t2946
  %t2948 = or i64 %t2947, 4
  %t2949 = call i64 @rt_root(i64 %t2948)
  store i64 %t2949, ptr @"scheme.base:features"
  ret i64 17
}

define i64 @"scheme.base:__init_101"() {
entry:
  %t2952 = call ptr @rt_alloc_words(i64 1)
  %t2953 = ptrtoint ptr %t2952 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:error-object?" to i64), ptr %t2952
  %t2954 = or i64 %t2953, 4
  %t2955 = call i64 @rt_root(i64 %t2954)
  store i64 %t2955, ptr @"scheme.base:error-object?"
  ret i64 17
}

define i64 @"scheme.base:__init_102"() {
entry:
  %t2958 = call ptr @rt_alloc_words(i64 1)
  %t2959 = ptrtoint ptr %t2958 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:error-object-message" to i64), ptr %t2958
  %t2960 = or i64 %t2959, 4
  %t2961 = call i64 @rt_root(i64 %t2960)
  store i64 %t2961, ptr @"scheme.base:error-object-message"
  ret i64 17
}

define i64 @"scheme.base:__init_103"() {
entry:
  %t2964 = call ptr @rt_alloc_words(i64 1)
  %t2965 = ptrtoint ptr %t2964 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:error-object-irritants" to i64), ptr %t2964
  %t2966 = or i64 %t2965, 4
  %t2967 = call i64 @rt_root(i64 %t2966)
  store i64 %t2967, ptr @"scheme.base:error-object-irritants"
  ret i64 17
}

define i64 @"scheme.base:__init_104"() {
entry:
  %t2974 = call ptr @rt_alloc_words(i64 1)
  %t2975 = ptrtoint ptr %t2974 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-error?" to i64), ptr %t2974
  %t2976 = or i64 %t2975, 4
  %t2977 = call i64 @rt_root(i64 %t2976)
  store i64 %t2977, ptr @"scheme.base:read-error?"
  ret i64 17
}

define i64 @"scheme.base:__init_105"() {
entry:
  %t2984 = call ptr @rt_alloc_words(i64 1)
  %t2985 = ptrtoint ptr %t2984 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:file-error?" to i64), ptr %t2984
  %t2986 = or i64 %t2985, 4
  %t2987 = call i64 @rt_root(i64 %t2986)
  store i64 %t2987, ptr @"scheme.base:file-error?"
  ret i64 17
}

define i64 @"scheme.base:__init_106"() {
entry:
  %t3126 = call ptr @rt_alloc_words(i64 1)
  %t3127 = ptrtoint ptr %t3126 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:make-parameter" to i64), ptr %t3126
  %t3128 = or i64 %t3127, 4
  %t3129 = call i64 @rt_root(i64 %t3128)
  store i64 %t3129, ptr @"scheme.base:make-parameter"
  ret i64 17
}

define i64 @"scheme.base:__init_107"() {
entry:
  %t3210 = call ptr @rt_alloc_words(i64 1)
  %t3211 = ptrtoint ptr %t3210 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:with-parameters" to i64), ptr %t3210
  %t3212 = or i64 %t3211, 4
  %t3213 = call i64 @rt_root(i64 %t3212)
  store i64 %t3213, ptr @"scheme.base:with-parameters"
  ret i64 17
}

define i64 @"scheme.base:__init_108"() {
entry:
  %t3251 = call ptr @rt_alloc_words(i64 1)
  %t3252 = ptrtoint ptr %t3251 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:list->vector" to i64), ptr %t3251
  %t3253 = or i64 %t3252, 4
  %t3254 = call i64 @rt_root(i64 %t3253)
  store i64 %t3254, ptr @"scheme.base:list->vector"
  ret i64 17
}

define i64 @"scheme.base:__init_109"() {
entry:
  %t3278 = call ptr @rt_alloc_words(i64 1)
  %t3279 = ptrtoint ptr %t3278 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector" to i64), ptr %t3278
  %t3280 = or i64 %t3279, 4
  %t3281 = call i64 @rt_root(i64 %t3280)
  store i64 %t3281, ptr @"scheme.base:vector"
  ret i64 17
}

define i64 @"scheme.base:__init_110"() {
entry:
  %t3319 = call ptr @rt_alloc_words(i64 1)
  %t3320 = ptrtoint ptr %t3319 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:list->bytevector" to i64), ptr %t3319
  %t3321 = or i64 %t3320, 4
  %t3322 = call i64 @rt_root(i64 %t3321)
  store i64 %t3322, ptr @"scheme.base:list->bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_111"() {
entry:
  %t3346 = call ptr @rt_alloc_words(i64 1)
  %t3347 = ptrtoint ptr %t3346 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:bytevector" to i64), ptr %t3346
  %t3348 = or i64 %t3347, 4
  %t3349 = call i64 @rt_root(i64 %t3348)
  store i64 %t3349, ptr @"scheme.base:bytevector"
  ret i64 17
}

define i64 @"scheme.base:__init_112"() {
entry:
  %t3354 = call ptr @rt_alloc_words(i64 1)
  %t3355 = ptrtoint ptr %t3354 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rng-start" to i64), ptr %t3354
  %t3356 = or i64 %t3355, 4
  %t3357 = call i64 @rt_root(i64 %t3356)
  store i64 %t3357, ptr @"scheme.base:rng-start"
  ret i64 17
}

define i64 @"scheme.base:__init_113"() {
entry:
  %t3367 = call ptr @rt_alloc_words(i64 1)
  %t3368 = ptrtoint ptr %t3367 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rng-end" to i64), ptr %t3367
  %t3369 = or i64 %t3368, 4
  %t3370 = call i64 @rt_root(i64 %t3369)
  store i64 %t3370, ptr @"scheme.base:rng-end"
  ret i64 17
}

define i64 @"scheme.base:__init_114"() {
entry:
  %t3432 = call ptr @rt_alloc_words(i64 1)
  %t3433 = ptrtoint ptr %t3432 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rng-check" to i64), ptr %t3432
  %t3434 = or i64 %t3433, 4
  %t3435 = call i64 @rt_root(i64 %t3434)
  store i64 %t3435, ptr @"scheme.base:rng-check"
  ret i64 17
}

define i64 @"scheme.base:__init_115"() {
entry:
  %t3451 = call ptr @rt_alloc_words(i64 1)
  %t3452 = ptrtoint ptr %t3451 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:assv" to i64), ptr %t3451
  %t3453 = or i64 %t3452, 4
  %t3454 = call i64 @rt_root(i64 %t3453)
  store i64 %t3454, ptr @"scheme.base:assv"
  ret i64 17
}

define i64 @"scheme.base:__init_116"() {
entry:
  %t3481 = call ptr @rt_alloc_words(i64 1)
  %t3482 = ptrtoint ptr %t3481 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:list-copy" to i64), ptr %t3481
  %t3483 = or i64 %t3482, 4
  %t3484 = call i64 @rt_root(i64 %t3483)
  store i64 %t3484, ptr @"scheme.base:list-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_117"() {
entry:
  %t3510 = call ptr @rt_alloc_words(i64 1)
  %t3511 = ptrtoint ptr %t3510 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:boolean=?" to i64), ptr %t3510
  %t3512 = or i64 %t3511, 4
  %t3513 = call i64 @rt_root(i64 %t3512)
  store i64 %t3513, ptr @"scheme.base:boolean=?"
  ret i64 17
}

define i64 @"scheme.base:__init_118"() {
entry:
  %t3539 = call ptr @rt_alloc_words(i64 1)
  %t3540 = ptrtoint ptr %t3539 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:symbol=?" to i64), ptr %t3539
  %t3541 = or i64 %t3540, 4
  %t3542 = call i64 @rt_root(i64 %t3541)
  store i64 %t3542, ptr @"scheme.base:symbol=?"
  ret i64 17
}

define i64 @"scheme.base:__init_119"() {
entry:
  %t3557 = call ptr @rt_alloc_words(i64 1)
  %t3558 = ptrtoint ptr %t3557 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:eqv-chain?" to i64), ptr %t3557
  %t3559 = or i64 %t3558, 4
  %t3560 = call i64 @rt_root(i64 %t3559)
  store i64 %t3560, ptr @"scheme.base:eqv-chain?"
  ret i64 17
}

define i64 @"scheme.base:__init_120"() {
entry:
  %t3660 = call ptr @rt_alloc_words(i64 1)
  %t3661 = ptrtoint ptr %t3660 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-cmp" to i64), ptr %t3660
  %t3662 = or i64 %t3661, 4
  %t3663 = call i64 @rt_root(i64 %t3662)
  store i64 %t3663, ptr @"scheme.base:str-cmp"
  ret i64 17
}

define i64 @"scheme.base:__init_121"() {
entry:
  %t3682 = call ptr @rt_alloc_words(i64 1)
  %t3683 = ptrtoint ptr %t3682 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-chain?" to i64), ptr %t3682
  %t3684 = or i64 %t3683, 4
  %t3685 = call i64 @rt_root(i64 %t3684)
  store i64 %t3685, ptr @"scheme.base:str-chain?"
  ret i64 17
}

define i64 @"scheme.base:__init_122"() {
entry:
  %t3697 = call ptr @rt_alloc_words(i64 1)
  %t3698 = ptrtoint ptr %t3697 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-chain-list?" to i64), ptr %t3697
  %t3699 = or i64 %t3698, 4
  %t3700 = call i64 @rt_root(i64 %t3699)
  store i64 %t3700, ptr @"scheme.base:str-chain-list?"
  ret i64 17
}

define i64 @"scheme.base:__init_123"() {
entry:
  %t3744 = call ptr @rt_alloc_words(i64 1)
  %t3745 = ptrtoint ptr %t3744 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string<?" to i64), ptr %t3744
  %t3746 = or i64 %t3745, 4
  %t3747 = call i64 @rt_root(i64 %t3746)
  store i64 %t3747, ptr @"scheme.base:string<?"
  ret i64 17
}

define i64 @"scheme.base:__init_124"() {
entry:
  %t3791 = call ptr @rt_alloc_words(i64 1)
  %t3792 = ptrtoint ptr %t3791 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string>?" to i64), ptr %t3791
  %t3793 = or i64 %t3792, 4
  %t3794 = call i64 @rt_root(i64 %t3793)
  store i64 %t3794, ptr @"scheme.base:string>?"
  ret i64 17
}

define i64 @"scheme.base:__init_125"() {
entry:
  %t3839 = call ptr @rt_alloc_words(i64 1)
  %t3840 = ptrtoint ptr %t3839 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string<=?" to i64), ptr %t3839
  %t3841 = or i64 %t3840, 4
  %t3842 = call i64 @rt_root(i64 %t3841)
  store i64 %t3842, ptr @"scheme.base:string<=?"
  ret i64 17
}

define i64 @"scheme.base:__init_126"() {
entry:
  %t3887 = call ptr @rt_alloc_words(i64 1)
  %t3888 = ptrtoint ptr %t3887 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string>=?" to i64), ptr %t3887
  %t3889 = or i64 %t3888, 4
  %t3890 = call i64 @rt_root(i64 %t3889)
  store i64 %t3890, ptr @"scheme.base:string>=?"
  ret i64 17
}

define i64 @"scheme.base:__init_127"() {
entry:
  %t4000 = call ptr @rt_alloc_words(i64 1)
  %t4001 = ptrtoint ptr %t4000 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector->list" to i64), ptr %t4000
  %t4002 = or i64 %t4001, 4
  %t4003 = call i64 @rt_root(i64 %t4002)
  store i64 %t4003, ptr @"scheme.base:vector->list"
  ret i64 17
}

define i64 @"scheme.base:__init_128"() {
entry:
  %t4139 = call ptr @rt_alloc_words(i64 1)
  %t4140 = ptrtoint ptr %t4139 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-copy" to i64), ptr %t4139
  %t4141 = or i64 %t4140, 4
  %t4142 = call i64 @rt_root(i64 %t4141)
  store i64 %t4142, ptr @"scheme.base:vector-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_129"() {
entry:
  %t4278 = call ptr @rt_alloc_words(i64 1)
  %t4279 = ptrtoint ptr %t4278 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-append" to i64), ptr %t4278
  %t4280 = or i64 %t4279, 4
  %t4281 = call i64 @rt_root(i64 %t4280)
  store i64 %t4281, ptr @"scheme.base:vector-append"
  ret i64 17
}

define i64 @"scheme.base:__init_130"() {
entry:
  %t4302 = call ptr @rt_alloc_words(i64 1)
  %t4303 = ptrtoint ptr %t4302 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vec-total" to i64), ptr %t4302
  %t4304 = or i64 %t4303, 4
  %t4305 = call i64 @rt_root(i64 %t4304)
  store i64 %t4305, ptr @"scheme.base:vec-total"
  ret i64 17
}

define i64 @"scheme.base:__init_131"() {
entry:
  %t4410 = call ptr @rt_alloc_words(i64 1)
  %t4411 = ptrtoint ptr %t4410 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-fill!" to i64), ptr %t4410
  %t4412 = or i64 %t4411, 4
  %t4413 = call i64 @rt_root(i64 %t4412)
  store i64 %t4413, ptr @"scheme.base:vector-fill!"
  ret i64 17
}

define i64 @"scheme.base:__init_132"() {
entry:
  %t4731 = call ptr @rt_alloc_words(i64 1)
  %t4732 = ptrtoint ptr %t4731 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-copy!" to i64), ptr %t4731
  %t4733 = or i64 %t4732, 4
  %t4734 = call i64 @rt_root(i64 %t4733)
  store i64 %t4734, ptr @"scheme.base:vector-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_133"() {
entry:
  %t4923 = call ptr @rt_alloc_words(i64 1)
  %t4924 = ptrtoint ptr %t4923 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-map" to i64), ptr %t4923
  %t4925 = or i64 %t4924, 4
  %t4926 = call i64 @rt_root(i64 %t4925)
  store i64 %t4926, ptr @"scheme.base:vector-map"
  ret i64 17
}

define i64 @"scheme.base:__init_134"() {
entry:
  %t5101 = call ptr @rt_alloc_words(i64 1)
  %t5102 = ptrtoint ptr %t5101 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector-for-each" to i64), ptr %t5101
  %t5103 = or i64 %t5102, 4
  %t5104 = call i64 @rt_root(i64 %t5103)
  store i64 %t5104, ptr @"scheme.base:vector-for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_135"() {
entry:
  %t5128 = call ptr @rt_alloc_words(i64 1)
  %t5129 = ptrtoint ptr %t5128 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vec-min-len" to i64), ptr %t5128
  %t5130 = or i64 %t5129, 4
  %t5131 = call i64 @rt_root(i64 %t5130)
  store i64 %t5131, ptr @"scheme.base:vec-min-len"
  ret i64 17
}

define i64 @"scheme.base:__init_136"() {
entry:
  %t5145 = call ptr @rt_alloc_words(i64 1)
  %t5146 = ptrtoint ptr %t5145 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vec-nth" to i64), ptr %t5145
  %t5147 = or i64 %t5146, 4
  %t5148 = call i64 @rt_root(i64 %t5147)
  store i64 %t5148, ptr @"scheme.base:vec-nth"
  ret i64 17
}

define i64 @"scheme.base:__init_137"() {
entry:
  %t5284 = call ptr @rt_alloc_words(i64 1)
  %t5285 = ptrtoint ptr %t5284 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string->vector" to i64), ptr %t5284
  %t5286 = or i64 %t5285, 4
  %t5287 = call i64 @rt_root(i64 %t5286)
  store i64 %t5287, ptr @"scheme.base:string->vector"
  ret i64 17
}

define i64 @"scheme.base:__init_138"() {
entry:
  %t5353 = call ptr @rt_alloc_words(i64 1)
  %t5354 = ptrtoint ptr %t5353 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:vector->string" to i64), ptr %t5353
  %t5355 = or i64 %t5354, 4
  %t5356 = call i64 @rt_root(i64 %t5355)
  store i64 %t5356, ptr @"scheme.base:vector->string"
  ret i64 17
}

define i64 @"scheme.base:__init_139"() {
entry:
  %t5512 = call ptr @rt_alloc_words(i64 1)
  %t5513 = ptrtoint ptr %t5512 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string-map" to i64), ptr %t5512
  %t5514 = or i64 %t5513, 4
  %t5515 = call i64 @rt_root(i64 %t5514)
  store i64 %t5515, ptr @"scheme.base:string-map"
  ret i64 17
}

define i64 @"scheme.base:__init_140"() {
entry:
  %t5558 = call ptr @rt_alloc_words(i64 1)
  %t5559 = ptrtoint ptr %t5558 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-map-call" to i64), ptr %t5558
  %t5560 = or i64 %t5559, 4
  %t5561 = call i64 @rt_root(i64 %t5560)
  store i64 %t5561, ptr @"scheme.base:str-map-call"
  ret i64 17
}

define i64 @"scheme.base:__init_141"() {
entry:
  %t5580 = call ptr @rt_alloc_words(i64 1)
  %t5581 = ptrtoint ptr %t5580 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-map-piece" to i64), ptr %t5580
  %t5582 = or i64 %t5581, 4
  %t5583 = call i64 @rt_root(i64 %t5582)
  store i64 %t5583, ptr @"scheme.base:str-map-piece"
  ret i64 17
}

define i64 @"scheme.base:__init_142"() {
entry:
  %t5626 = call ptr @rt_alloc_words(i64 1)
  %t5627 = ptrtoint ptr %t5626 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-map-rest" to i64), ptr %t5626
  %t5628 = or i64 %t5627, 4
  %t5629 = call i64 @rt_root(i64 %t5628)
  store i64 %t5629, ptr @"scheme.base:str-map-rest"
  ret i64 17
}

define i64 @"scheme.base:__init_143"() {
entry:
  %t5739 = call ptr @rt_alloc_words(i64 1)
  %t5740 = ptrtoint ptr %t5739 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-concat-reverse" to i64), ptr %t5739
  %t5741 = or i64 %t5740, 4
  %t5742 = call i64 @rt_root(i64 %t5741)
  store i64 %t5742, ptr @"scheme.base:str-concat-reverse"
  ret i64 17
}

define i64 @"scheme.base:__init_144"() {
entry:
  %t5763 = call ptr @rt_alloc_words(i64 1)
  %t5764 = ptrtoint ptr %t5763 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-total-length" to i64), ptr %t5763
  %t5765 = or i64 %t5764, 4
  %t5766 = call i64 @rt_root(i64 %t5765)
  store i64 %t5766, ptr @"scheme.base:str-total-length"
  ret i64 17
}

define i64 @"scheme.base:__init_145"() {
entry:
  %t5941 = call ptr @rt_alloc_words(i64 1)
  %t5942 = ptrtoint ptr %t5941 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string-for-each" to i64), ptr %t5941
  %t5943 = or i64 %t5942, 4
  %t5944 = call i64 @rt_root(i64 %t5943)
  store i64 %t5944, ptr @"scheme.base:string-for-each"
  ret i64 17
}

define i64 @"scheme.base:__init_146"() {
entry:
  %t5968 = call ptr @rt_alloc_words(i64 1)
  %t5969 = ptrtoint ptr %t5968 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-min-len" to i64), ptr %t5968
  %t5970 = or i64 %t5969, 4
  %t5971 = call i64 @rt_root(i64 %t5970)
  store i64 %t5971, ptr @"scheme.base:str-min-len"
  ret i64 17
}

define i64 @"scheme.base:__init_147"() {
entry:
  %t5985 = call ptr @rt_alloc_words(i64 1)
  %t5986 = ptrtoint ptr %t5985 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:str-nth" to i64), ptr %t5985
  %t5987 = or i64 %t5986, 4
  %t5988 = call i64 @rt_root(i64 %t5987)
  store i64 %t5988, ptr @"scheme.base:str-nth"
  ret i64 17
}

define i64 @"scheme.base:__init_148"() {
entry:
  %t6093 = call ptr @rt_alloc_words(i64 1)
  %t6094 = ptrtoint ptr %t6093 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string-fill!" to i64), ptr %t6093
  %t6095 = or i64 %t6094, 4
  %t6096 = call i64 @rt_root(i64 %t6095)
  store i64 %t6096, ptr @"scheme.base:string-fill!"
  ret i64 17
}

define i64 @"scheme.base:__init_149"() {
entry:
  %t6414 = call ptr @rt_alloc_words(i64 1)
  %t6415 = ptrtoint ptr %t6414 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:string-copy!" to i64), ptr %t6414
  %t6416 = or i64 %t6415, 4
  %t6417 = call i64 @rt_root(i64 %t6416)
  store i64 %t6417, ptr @"scheme.base:string-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_150"() {
entry:
  %t6553 = call ptr @rt_alloc_words(i64 1)
  %t6554 = ptrtoint ptr %t6553 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:bytevector-copy" to i64), ptr %t6553
  %t6555 = or i64 %t6554, 4
  %t6556 = call i64 @rt_root(i64 %t6555)
  store i64 %t6556, ptr @"scheme.base:bytevector-copy"
  ret i64 17
}

define i64 @"scheme.base:__init_151"() {
entry:
  %t6874 = call ptr @rt_alloc_words(i64 1)
  %t6875 = ptrtoint ptr %t6874 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:bytevector-copy!" to i64), ptr %t6874
  %t6876 = or i64 %t6875, 4
  %t6877 = call i64 @rt_root(i64 %t6876)
  store i64 %t6877, ptr @"scheme.base:bytevector-copy!"
  ret i64 17
}

define i64 @"scheme.base:__init_152"() {
entry:
  %t7013 = call ptr @rt_alloc_words(i64 1)
  %t7014 = ptrtoint ptr %t7013 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:bytevector-append" to i64), ptr %t7013
  %t7015 = or i64 %t7014, 4
  %t7016 = call i64 @rt_root(i64 %t7015)
  store i64 %t7016, ptr @"scheme.base:bytevector-append"
  ret i64 17
}

define i64 @"scheme.base:__init_153"() {
entry:
  %t7037 = call ptr @rt_alloc_words(i64 1)
  %t7038 = ptrtoint ptr %t7037 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:bv-total" to i64), ptr %t7037
  %t7039 = or i64 %t7038, 4
  %t7040 = call i64 @rt_root(i64 %t7039)
  store i64 %t7040, ptr @"scheme.base:bv-total"
  ret i64 17
}

define i64 @"scheme.base:__init_154"() {
entry:
  %t7041 = call i64 @rt_root(i64 8000000)
  store i64 %t7041, ptr @"scheme.base:rat-max-denom"
  ret i64 17
}

define i64 @"scheme.base:__init_155"() {
entry:
  %t7090 = call ptr @rt_alloc_words(i64 1)
  %t7091 = ptrtoint ptr %t7090 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rationalize" to i64), ptr %t7090
  %t7092 = or i64 %t7091, 4
  %t7093 = call i64 @rt_root(i64 %t7092)
  store i64 %t7093, ptr @"scheme.base:rationalize"
  ret i64 17
}

define i64 @"scheme.base:__init_156"() {
entry:
  %t7210 = call ptr @rt_alloc_words(i64 1)
  %t7211 = ptrtoint ptr %t7210 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-exact" to i64), ptr %t7210
  %t7212 = or i64 %t7211, 4
  %t7213 = call i64 @rt_root(i64 %t7212)
  store i64 %t7213, ptr @"scheme.base:rat-exact"
  ret i64 17
}

define i64 @"scheme.base:__init_157"() {
entry:
  %t7215 = call ptr @rt_alloc_words(i64 1)
  %t7216 = ptrtoint ptr %t7215 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-ceil" to i64), ptr %t7215
  %t7217 = or i64 %t7216, 4
  %t7218 = call i64 @rt_root(i64 %t7217)
  store i64 %t7218, ptr @"scheme.base:rat-ceil"
  ret i64 17
}

define i64 @"scheme.base:__init_158"() {
entry:
  %t7220 = call ptr @rt_alloc_words(i64 1)
  %t7221 = ptrtoint ptr %t7220 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-floor" to i64), ptr %t7220
  %t7222 = or i64 %t7221, 4
  %t7223 = call i64 @rt_root(i64 %t7222)
  store i64 %t7223, ptr @"scheme.base:rat-floor"
  ret i64 17
}

define i64 @"scheme.base:__init_159"() {
entry:
  %t7340 = call ptr @rt_alloc_words(i64 1)
  %t7341 = ptrtoint ptr %t7340 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-inexact" to i64), ptr %t7340
  %t7342 = or i64 %t7341, 4
  %t7343 = call i64 @rt_root(i64 %t7342)
  store i64 %t7343, ptr @"scheme.base:rat-inexact"
  ret i64 17
}

define i64 @"scheme.base:__init_160"() {
entry:
  %t7369 = call ptr @rt_alloc_words(i64 1)
  %t7370 = ptrtoint ptr %t7369 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-num-in" to i64), ptr %t7369
  %t7371 = or i64 %t7370, 4
  %t7372 = call i64 @rt_root(i64 %t7371)
  store i64 %t7372, ptr @"scheme.base:rat-num-in"
  ret i64 17
}

define i64 @"scheme.base:__init_161"() {
entry:
  %t7398 = call ptr @rt_alloc_words(i64 1)
  %t7399 = ptrtoint ptr %t7398 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rat-ceil-flo" to i64), ptr %t7398
  %t7400 = or i64 %t7399, 4
  %t7401 = call i64 @rt_root(i64 %t7400)
  store i64 %t7401, ptr @"scheme.base:rat-ceil-flo"
  ret i64 17
}

define i64 @"scheme.base:__init_162"() {
entry:
  %t7429 = call ptr @rt_alloc_words(i64 1)
  %t7430 = ptrtoint ptr %t7429 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:values" to i64), ptr %t7429
  %t7431 = or i64 %t7430, 4
  %t7432 = call i64 @rt_root(i64 %t7431)
  store i64 %t7432, ptr @"scheme.base:values"
  ret i64 17
}

define i64 @"scheme.base:__init_163"() {
entry:
  %t7474 = call ptr @rt_alloc_words(i64 1)
  %t7475 = ptrtoint ptr %t7474 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:call-with-values" to i64), ptr %t7474
  %t7476 = or i64 %t7475, 4
  %t7477 = call i64 @rt_root(i64 %t7476)
  store i64 %t7477, ptr @"scheme.base:call-with-values"
  ret i64 17
}

define i64 @"scheme.base:__init_164"() {
entry:
  %t7478 = call i64 @rt_root(i64 64)
  store i64 %t7478, ptr @"scheme.base:%ht-initial-buckets"
  ret i64 17
}

define i64 @"scheme.base:__init_165"() {
entry:
  %t7479 = call i64 @rt_root(i64 24)
  store i64 %t7479, ptr @"scheme.base:%ht-load-factor"
  ret i64 17
}

define i64 @"scheme.base:__init_166"() {
entry:
  %t7490 = call ptr @rt_alloc_words(i64 1)
  %t7491 = ptrtoint ptr %t7490 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:make-hash-table" to i64), ptr %t7490
  %t7492 = or i64 %t7491, 4
  %t7493 = call i64 @rt_root(i64 %t7492)
  store i64 %t7493, ptr @"scheme.base:make-hash-table"
  ret i64 17
}

define i64 @"scheme.base:__init_167"() {
entry:
  %t7504 = call ptr @rt_alloc_words(i64 1)
  %t7505 = ptrtoint ptr %t7504 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:make-eq-hash-table" to i64), ptr %t7504
  %t7506 = or i64 %t7505, 4
  %t7507 = call i64 @rt_root(i64 %t7506)
  store i64 %t7507, ptr @"scheme.base:make-eq-hash-table"
  ret i64 17
}

define i64 @"scheme.base:__init_168"() {
entry:
  %t7510 = call ptr @rt_alloc_words(i64 1)
  %t7511 = ptrtoint ptr %t7510 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table?" to i64), ptr %t7510
  %t7512 = or i64 %t7511, 4
  %t7513 = call i64 @rt_root(i64 %t7512)
  store i64 %t7513, ptr @"scheme.base:hash-table?"
  ret i64 17
}

define i64 @"scheme.base:__init_169"() {
entry:
  %t7517 = call ptr @rt_alloc_words(i64 1)
  %t7518 = ptrtoint ptr %t7517 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-count" to i64), ptr %t7517
  %t7519 = or i64 %t7518, 4
  %t7520 = call i64 @rt_root(i64 %t7519)
  store i64 %t7520, ptr @"scheme.base:%ht-count"
  ret i64 17
}

define i64 @"scheme.base:__init_170"() {
entry:
  %t7524 = call ptr @rt_alloc_words(i64 1)
  %t7525 = ptrtoint ptr %t7524 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-buckets" to i64), ptr %t7524
  %t7526 = or i64 %t7525, 4
  %t7527 = call i64 @rt_root(i64 %t7526)
  store i64 %t7527, ptr @"scheme.base:%ht-buckets"
  ret i64 17
}

define i64 @"scheme.base:__init_171"() {
entry:
  %t7531 = call ptr @rt_alloc_words(i64 1)
  %t7532 = ptrtoint ptr %t7531 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-identity?" to i64), ptr %t7531
  %t7533 = or i64 %t7532, 4
  %t7534 = call i64 @rt_root(i64 %t7533)
  store i64 %t7534, ptr @"scheme.base:%ht-identity?"
  ret i64 17
}

define i64 @"scheme.base:__init_172"() {
entry:
  %t7538 = call ptr @rt_alloc_words(i64 1)
  %t7539 = ptrtoint ptr %t7538 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-set-count!" to i64), ptr %t7538
  %t7540 = or i64 %t7539, 4
  %t7541 = call i64 @rt_root(i64 %t7540)
  store i64 %t7541, ptr @"scheme.base:%ht-set-count!"
  ret i64 17
}

define i64 @"scheme.base:__init_173"() {
entry:
  %t7545 = call ptr @rt_alloc_words(i64 1)
  %t7546 = ptrtoint ptr %t7545 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-set-buckets!" to i64), ptr %t7545
  %t7547 = or i64 %t7546, 4
  %t7548 = call i64 @rt_root(i64 %t7547)
  store i64 %t7548, ptr @"scheme.base:%ht-set-buckets!"
  ret i64 17
}

define i64 @"scheme.base:__init_174"() {
entry:
  %t7559 = call ptr @rt_alloc_words(i64 1)
  %t7560 = ptrtoint ptr %t7559 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-hash" to i64), ptr %t7559
  %t7561 = or i64 %t7560, 4
  %t7562 = call i64 @rt_root(i64 %t7561)
  store i64 %t7562, ptr @"scheme.base:%ht-hash"
  ret i64 17
}

define i64 @"scheme.base:__init_175"() {
entry:
  %t7573 = call ptr @rt_alloc_words(i64 1)
  %t7574 = ptrtoint ptr %t7573 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-key=?" to i64), ptr %t7573
  %t7575 = or i64 %t7574, 4
  %t7576 = call i64 @rt_root(i64 %t7575)
  store i64 %t7576, ptr @"scheme.base:%ht-key=?"
  ret i64 17
}

define i64 @"scheme.base:__init_176"() {
entry:
  %t7585 = call ptr @rt_alloc_words(i64 1)
  %t7586 = ptrtoint ptr %t7585 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-index" to i64), ptr %t7585
  %t7587 = or i64 %t7586, 4
  %t7588 = call i64 @rt_root(i64 %t7587)
  store i64 %t7588, ptr @"scheme.base:%ht-index"
  ret i64 17
}

define i64 @"scheme.base:__init_177"() {
entry:
  %t7609 = call ptr @rt_alloc_words(i64 1)
  %t7610 = ptrtoint ptr %t7609 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-assoc" to i64), ptr %t7609
  %t7611 = or i64 %t7610, 4
  %t7612 = call i64 @rt_root(i64 %t7611)
  store i64 %t7612, ptr @"scheme.base:%ht-assoc"
  ret i64 17
}

define i64 @"scheme.base:__init_178"() {
entry:
  %t7635 = call ptr @rt_alloc_words(i64 1)
  %t7636 = ptrtoint ptr %t7635 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-remove" to i64), ptr %t7635
  %t7637 = or i64 %t7636, 4
  %t7638 = call i64 @rt_root(i64 %t7637)
  store i64 %t7638, ptr @"scheme.base:%ht-remove"
  ret i64 17
}

define i64 @"scheme.base:__init_179"() {
entry:
  %t7662 = call ptr @rt_alloc_words(i64 1)
  %t7663 = ptrtoint ptr %t7662 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-ref/default" to i64), ptr %t7662
  %t7664 = or i64 %t7663, 4
  %t7665 = call i64 @rt_root(i64 %t7664)
  store i64 %t7665, ptr @"scheme.base:hash-table-ref/default"
  ret i64 17
}

define i64 @"scheme.base:__init_180"() {
entry:
  %t7688 = call ptr @rt_alloc_words(i64 1)
  %t7689 = ptrtoint ptr %t7688 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-contains?" to i64), ptr %t7688
  %t7690 = or i64 %t7689, 4
  %t7691 = call i64 @rt_root(i64 %t7690)
  store i64 %t7691, ptr @"scheme.base:hash-table-contains?"
  ret i64 17
}

define i64 @"scheme.base:__init_181"() {
entry:
  %t7722 = call ptr @rt_alloc_words(i64 1)
  %t7723 = ptrtoint ptr %t7722 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-ref" to i64), ptr %t7722
  %t7724 = or i64 %t7723, 4
  %t7725 = call i64 @rt_root(i64 %t7724)
  store i64 %t7725, ptr @"scheme.base:hash-table-ref"
  ret i64 17
}

define i64 @"scheme.base:__init_182"() {
entry:
  %t7809 = call ptr @rt_alloc_words(i64 1)
  %t7810 = ptrtoint ptr %t7809 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-set!" to i64), ptr %t7809
  %t7811 = or i64 %t7810, 4
  %t7812 = call i64 @rt_root(i64 %t7811)
  store i64 %t7812, ptr @"scheme.base:hash-table-set!"
  ret i64 17
}

define i64 @"scheme.base:__init_183"() {
entry:
  %t7862 = call ptr @rt_alloc_words(i64 1)
  %t7863 = ptrtoint ptr %t7862 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-delete!" to i64), ptr %t7862
  %t7864 = or i64 %t7863, 4
  %t7865 = call i64 @rt_root(i64 %t7864)
  store i64 %t7865, ptr @"scheme.base:hash-table-delete!"
  ret i64 17
}

define i64 @"scheme.base:__init_184"() {
entry:
  %t7979 = call ptr @rt_alloc_words(i64 1)
  %t7980 = ptrtoint ptr %t7979 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-grow!" to i64), ptr %t7979
  %t7981 = or i64 %t7980, 4
  %t7982 = call i64 @rt_root(i64 %t7981)
  store i64 %t7982, ptr @"scheme.base:%ht-grow!"
  ret i64 17
}

define i64 @"scheme.base:__init_185"() {
entry:
  %t7990 = call ptr @rt_alloc_words(i64 1)
  %t7991 = ptrtoint ptr %t7990 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-size" to i64), ptr %t7990
  %t7992 = or i64 %t7991, 4
  %t7993 = call i64 @rt_root(i64 %t7992)
  store i64 %t7993, ptr @"scheme.base:hash-table-size"
  ret i64 17
}

define i64 @"scheme.base:__init_186"() {
entry:
  %t8010 = call ptr @rt_alloc_words(i64 1)
  %t8011 = ptrtoint ptr %t8010 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%ht-fold-buckets" to i64), ptr %t8010
  %t8012 = or i64 %t8011, 4
  %t8013 = call i64 @rt_root(i64 %t8012)
  store i64 %t8013, ptr @"scheme.base:%ht-fold-buckets"
  ret i64 17
}

define i64 @"scheme.base:__init_187"() {
entry:
  %t8061 = call ptr @rt_alloc_words(i64 1)
  %t8062 = ptrtoint ptr %t8061 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table->alist" to i64), ptr %t8061
  %t8063 = or i64 %t8062, 4
  %t8064 = call i64 @rt_root(i64 %t8063)
  store i64 %t8064, ptr @"scheme.base:hash-table->alist"
  ret i64 17
}

define i64 @"scheme.base:__init_188"() {
entry:
  %t8083 = call ptr @rt_alloc_words(i64 1)
  %t8084 = ptrtoint ptr %t8083 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-keys" to i64), ptr %t8083
  %t8085 = or i64 %t8084, 4
  %t8086 = call i64 @rt_root(i64 %t8085)
  store i64 %t8086, ptr @"scheme.base:hash-table-keys"
  ret i64 17
}

define i64 @"scheme.base:__init_189"() {
entry:
  %t8105 = call ptr @rt_alloc_words(i64 1)
  %t8106 = ptrtoint ptr %t8105 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:hash-table-values" to i64), ptr %t8105
  %t8107 = or i64 %t8106, 4
  %t8108 = call i64 @rt_root(i64 %t8107)
  store i64 %t8108, ptr @"scheme.base:hash-table-values"
  ret i64 17
}

define i64 @"scheme.base:__init_190"() {
entry:
  %t8355 = call ptr @rt_alloc_words(i64 1)
  %t8356 = ptrtoint ptr %t8355 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rd-report" to i64), ptr %t8355
  %t8357 = or i64 %t8356, 4
  %t8358 = call i64 @rt_root(i64 %t8357)
  store i64 %t8358, ptr @"scheme.base:rd-report"
  ret i64 17
}

define i64 @"scheme.base:__init_191"() {
entry:
  %t8380 = call ptr @rt_alloc_words(i64 1)
  %t8381 = ptrtoint ptr %t8380 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-from-string" to i64), ptr %t8380
  %t8382 = or i64 %t8381, 4
  %t8383 = call i64 @rt_root(i64 %t8382)
  store i64 %t8383, ptr @"scheme.base:read-from-string"
  ret i64 17
}

define i64 @"scheme.base:__init_192"() {
entry:
  %t8391 = call ptr @rt_alloc_words(i64 1)
  %t8392 = ptrtoint ptr %t8391 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-all-from-string" to i64), ptr %t8391
  %t8393 = or i64 %t8392, 4
  %t8394 = call i64 @rt_root(i64 %t8393)
  store i64 %t8394, ptr @"scheme.base:read-all-from-string"
  ret i64 17
}

define i64 @"scheme.base:__init_193"() {
entry:
  %t8402 = call ptr @rt_alloc_words(i64 1)
  %t8403 = ptrtoint ptr %t8402 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-all-from-string-ci" to i64), ptr %t8402
  %t8404 = or i64 %t8403, 4
  %t8405 = call i64 @rt_root(i64 %t8404)
  store i64 %t8405, ptr @"scheme.base:read-all-from-string-ci"
  ret i64 17
}

define i64 @"scheme.base:__init_194"() {
entry:
  %t8512 = call ptr @rt_alloc_words(i64 1)
  %t8513 = ptrtoint ptr %t8512 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:rd-all" to i64), ptr %t8512
  %t8514 = or i64 %t8513, 4
  %t8515 = call i64 @rt_root(i64 %t8514)
  store i64 %t8515, ptr @"scheme.base:rd-all"
  ret i64 17
}

define i64 @"scheme.base:__init_195"() {
entry:
  %t8520 = call ptr @rt_alloc_words(i64 1)
  %t8521 = ptrtoint ptr %t8520 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:port?" to i64), ptr %t8520
  %t8522 = or i64 %t8521, 4
  %t8523 = call i64 @rt_root(i64 %t8522)
  store i64 %t8523, ptr @"scheme.base:port?"
  ret i64 17
}

define i64 @"scheme.base:__init_196"() {
entry:
  %t8533 = call ptr @rt_alloc_words(i64 1)
  %t8534 = ptrtoint ptr %t8533 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:input-port?" to i64), ptr %t8533
  %t8535 = or i64 %t8534, 4
  %t8536 = call i64 @rt_root(i64 %t8535)
  store i64 %t8536, ptr @"scheme.base:input-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_197"() {
entry:
  %t8547 = call ptr @rt_alloc_words(i64 1)
  %t8548 = ptrtoint ptr %t8547 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:output-port?" to i64), ptr %t8547
  %t8549 = or i64 %t8548, 4
  %t8550 = call i64 @rt_root(i64 %t8549)
  store i64 %t8550, ptr @"scheme.base:output-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_198"() {
entry:
  %t8558 = call ptr @rt_alloc_words(i64 1)
  %t8559 = ptrtoint ptr %t8558 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:textual-port?" to i64), ptr %t8558
  %t8560 = or i64 %t8559, 4
  %t8561 = call i64 @rt_root(i64 %t8560)
  store i64 %t8561, ptr @"scheme.base:textual-port?"
  ret i64 17
}

define i64 @"scheme.base:__init_199"() {
entry:
  %t8564 = call ptr @rt_alloc_words(i64 1)
  %t8565 = ptrtoint ptr %t8564 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:port-closed?" to i64), ptr %t8564
  %t8566 = or i64 %t8565, 4
  %t8567 = call i64 @rt_root(i64 %t8566)
  store i64 %t8567, ptr @"scheme.base:port-closed?"
  ret i64 17
}

define i64 @"scheme.base:__init_200"() {
entry:
  %t8578 = call ptr @rt_alloc_words(i64 1)
  %t8579 = ptrtoint ptr %t8578 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:input-port-open?" to i64), ptr %t8578
  %t8580 = or i64 %t8579, 4
  %t8581 = call i64 @rt_root(i64 %t8580)
  store i64 %t8581, ptr @"scheme.base:input-port-open?"
  ret i64 17
}

define i64 @"scheme.base:__init_201"() {
entry:
  %t8592 = call ptr @rt_alloc_words(i64 1)
  %t8593 = ptrtoint ptr %t8592 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:output-port-open?" to i64), ptr %t8592
  %t8594 = or i64 %t8593, 4
  %t8595 = call i64 @rt_root(i64 %t8594)
  store i64 %t8595, ptr @"scheme.base:output-port-open?"
  ret i64 17
}

define i64 @"scheme.base:__init_202"() {
entry:
  %t8621 = call ptr @rt_alloc_words(i64 1)
  %t8622 = ptrtoint ptr %t8621 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%check-input-port" to i64), ptr %t8621
  %t8623 = or i64 %t8622, 4
  %t8624 = call i64 @rt_root(i64 %t8623)
  store i64 %t8624, ptr @"scheme.base:%check-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_203"() {
entry:
  %t8657 = call ptr @rt_alloc_words(i64 1)
  %t8658 = ptrtoint ptr %t8657 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%input-port-arg" to i64), ptr %t8657
  %t8659 = or i64 %t8658, 4
  %t8660 = call i64 @rt_root(i64 %t8659)
  store i64 %t8660, ptr @"scheme.base:%input-port-arg"
  ret i64 17
}

define i64 @"scheme.base:__init_204"() {
entry:
  %t8686 = call ptr @rt_alloc_words(i64 1)
  %t8687 = ptrtoint ptr %t8686 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%check-output-port" to i64), ptr %t8686
  %t8688 = or i64 %t8687, 4
  %t8689 = call i64 @rt_root(i64 %t8688)
  store i64 %t8689, ptr @"scheme.base:%check-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_205"() {
entry:
  %t8693 = call ptr @rt_alloc_words(i64 1)
  %t8694 = ptrtoint ptr %t8693 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:open-input-string" to i64), ptr %t8693
  %t8695 = or i64 %t8694, 4
  %t8696 = call i64 @rt_root(i64 %t8695)
  store i64 %t8696, ptr @"scheme.base:open-input-string"
  ret i64 17
}

define i64 @"scheme.base:__init_206"() {
entry:
  %t8717 = call ptr @rt_alloc_words(i64 1)
  %t8718 = ptrtoint ptr %t8717 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:%port-at-eof?" to i64), ptr %t8717
  %t8719 = or i64 %t8718, 4
  %t8720 = call i64 @rt_root(i64 %t8719)
  store i64 %t8720, ptr @"scheme.base:%port-at-eof?"
  ret i64 17
}

define i64 @"scheme.base:__init_207"() {
entry:
  %t8788 = call ptr @rt_alloc_words(i64 1)
  %t8789 = ptrtoint ptr %t8788 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-char" to i64), ptr %t8788
  %t8790 = or i64 %t8789, 4
  %t8791 = call i64 @rt_root(i64 %t8790)
  store i64 %t8791, ptr @"scheme.base:read-char"
  ret i64 17
}

define i64 @"scheme.base:__init_208"() {
entry:
  %t8841 = call ptr @rt_alloc_words(i64 1)
  %t8842 = ptrtoint ptr %t8841 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:peek-char" to i64), ptr %t8841
  %t8843 = or i64 %t8842, 4
  %t8844 = call i64 @rt_root(i64 %t8843)
  store i64 %t8844, ptr @"scheme.base:peek-char"
  ret i64 17
}

define i64 @"scheme.base:__init_209"() {
entry:
  %t8999 = call ptr @rt_alloc_words(i64 1)
  %t9000 = ptrtoint ptr %t8999 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-line" to i64), ptr %t8999
  %t9001 = or i64 %t9000, 4
  %t9002 = call i64 @rt_root(i64 %t9001)
  store i64 %t9002, ptr @"scheme.base:read-line"
  ret i64 17
}

define i64 @"scheme.base:__init_210"() {
entry:
  %t9106 = call ptr @rt_alloc_words(i64 1)
  %t9107 = ptrtoint ptr %t9106 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:read-string" to i64), ptr %t9106
  %t9108 = or i64 %t9107, 4
  %t9109 = call i64 @rt_root(i64 %t9108)
  store i64 %t9109, ptr @"scheme.base:read-string"
  ret i64 17
}

define i64 @"scheme.base:__init_211"() {
entry:
  %t9123 = call ptr @rt_alloc_words(i64 1)
  %t9124 = ptrtoint ptr %t9123 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:open-output-string" to i64), ptr %t9123
  %t9125 = or i64 %t9124, 4
  %t9126 = call i64 @rt_root(i64 %t9125)
  store i64 %t9126, ptr @"scheme.base:open-output-string"
  ret i64 17
}

define i64 @"scheme.base:__init_212"() {
entry:
  %t9157 = call ptr @rt_alloc_words(i64 1)
  %t9158 = ptrtoint ptr %t9157 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:get-output-string" to i64), ptr %t9157
  %t9159 = or i64 %t9158, 4
  %t9160 = call i64 @rt_root(i64 %t9159)
  store i64 %t9160, ptr @"scheme.base:get-output-string"
  ret i64 17
}

define i64 @"scheme.base:__init_213"() {
entry:
  %t9171 = call ptr @rt_alloc_words(i64 1)
  %t9172 = ptrtoint ptr %t9171 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:flush-output-port" to i64), ptr %t9171
  %t9173 = or i64 %t9172, 4
  %t9174 = call i64 @rt_root(i64 %t9173)
  store i64 %t9174, ptr @"scheme.base:flush-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_214"() {
entry:
  %t9203 = call ptr @rt_alloc_words(i64 1)
  %t9204 = ptrtoint ptr %t9203 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:close-port" to i64), ptr %t9203
  %t9205 = or i64 %t9204, 4
  %t9206 = call i64 @rt_root(i64 %t9205)
  store i64 %t9206, ptr @"scheme.base:close-port"
  ret i64 17
}

define i64 @"scheme.base:__init_215"() {
entry:
  %t9229 = call ptr @rt_alloc_words(i64 1)
  %t9230 = ptrtoint ptr %t9229 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:close-input-port" to i64), ptr %t9229
  %t9231 = or i64 %t9230, 4
  %t9232 = call i64 @rt_root(i64 %t9231)
  store i64 %t9232, ptr @"scheme.base:close-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_216"() {
entry:
  %t9255 = call ptr @rt_alloc_words(i64 1)
  %t9256 = ptrtoint ptr %t9255 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:close-output-port" to i64), ptr %t9255
  %t9257 = or i64 %t9256, 4
  %t9258 = call i64 @rt_root(i64 %t9257)
  store i64 %t9258, ptr @"scheme.base:close-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_217"() {
entry:
  %t9259 = call i64 @rt_root(i64 1)
  store i64 %t9259, ptr @"scheme.base:%stdout-port"
  ret i64 17
}

define i64 @"scheme.base:__init_218"() {
entry:
  %t9260 = call i64 @rt_root(i64 1)
  store i64 %t9260, ptr @"scheme.base:%stderr-port"
  ret i64 17
}

define i64 @"scheme.base:__init_219"() {
entry:
  %t9261 = call i64 @rt_root(i64 1)
  store i64 %t9261, ptr @"scheme.base:%stdin-port"
  ret i64 17
}

define i64 @"scheme.base:__init_220"() {
entry:
  %t9305 = call ptr @rt_alloc_words(i64 1)
  %t9306 = ptrtoint ptr %t9305 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:current-output-port" to i64), ptr %t9305
  %t9307 = or i64 %t9306, 4
  %t9308 = call i64 @rt_root(i64 %t9307)
  store i64 %t9308, ptr @"scheme.base:current-output-port"
  ret i64 17
}

define i64 @"scheme.base:__init_221"() {
entry:
  %t9346 = call ptr @rt_alloc_words(i64 1)
  %t9347 = ptrtoint ptr %t9346 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:current-error-port" to i64), ptr %t9346
  %t9348 = or i64 %t9347, 4
  %t9349 = call i64 @rt_root(i64 %t9348)
  store i64 %t9349, ptr @"scheme.base:current-error-port"
  ret i64 17
}

define i64 @"scheme.base:__init_222"() {
entry:
  %t9387 = call ptr @rt_alloc_words(i64 1)
  %t9388 = ptrtoint ptr %t9387 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:current-input-port" to i64), ptr %t9387
  %t9389 = or i64 %t9388, 4
  %t9390 = call i64 @rt_root(i64 %t9389)
  store i64 %t9390, ptr @"scheme.base:current-input-port"
  ret i64 17
}

define i64 @"scheme.base:__init_223"() {
entry:
  %t9437 = call ptr @rt_alloc_words(i64 1)
  %t9438 = ptrtoint ptr %t9437 to i64
  store i64 ptrtoint (ptr @"scheme.base:code:call-with-port" to i64), ptr %t9437
  %t9439 = or i64 %t9438, 4
  %t9440 = call i64 @rt_root(i64 %t9439)
  store i64 %t9440, ptr @"scheme.base:call-with-port"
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
  call i64 @"scheme.base:__init_209"()
  call i64 @"scheme.base:__init_210"()
  call i64 @"scheme.base:__init_211"()
  call i64 @"scheme.base:__init_212"()
  call i64 @"scheme.base:__init_213"()
  call i64 @"scheme.base:__init_214"()
  call i64 @"scheme.base:__init_215"()
  call i64 @"scheme.base:__init_216"()
  call i64 @"scheme.base:__init_217"()
  call i64 @"scheme.base:__init_218"()
  call i64 @"scheme.base:__init_219"()
  call i64 @"scheme.base:__init_220"()
  call i64 @"scheme.base:__init_221"()
  call i64 @"scheme.base:__init_222"()
  call i64 @"scheme.base:__init_223"()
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

